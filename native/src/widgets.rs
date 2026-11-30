//! Native backing store for Lua-defined HUD widgets and windows.
//!
//! The recovered `pocketmine.ui` module is declarative: `g.hud.widget`,
//! `g.ui.button`, `g.windows.register` and `g.containers.*` only need to keep
//! definitions and publish actions back through `window_action` /
//! `container_close`. Keeping that state here lets the renderer draw Lua-owned
//! screens without giving Lua direct access to raylib or the Android UI thread.

#![allow(dead_code)] // several accessors are used only from Lua dispatch

use std::collections::BTreeMap;
use std::sync::atomic::{AtomicU64, Ordering};
use std::sync::Mutex;

use crate::json::Json;

#[derive(Debug, Clone, PartialEq)]
pub struct Widget {
    pub id: String,
    pub kind: String,
    pub text: String,
    pub x: f32,
    pub y: f32,
    pub width: f32,
    pub height: f32,
    pub color: [u8; 4],
    pub visible: bool,
    pub enabled: bool,
    pub value: f32,
    pub min: f32,
    pub max: f32,
}

impl Widget {
    fn from_json(value: &Json, hint: Option<String>) -> Self {
        let kind = string_field(value, "type").unwrap_or_else(|| "text".to_owned());
        let color = color_field(value).unwrap_or_else(|| default_color(&kind));
        let mut widget = Self {
            id: string_field(value, "id")
                .or(hint)
                .unwrap_or_else(|| format!("widget_{}", next_id())),
            kind,
            text: string_field(value, "text")
                .or_else(|| string_field(value, "label"))
                .unwrap_or_default(),
            x: number_field(value, "x").unwrap_or(0.0),
            y: number_field(value, "y").unwrap_or(0.0),
            width: number_field(value, "width").unwrap_or(80.0),
            height: number_field(value, "height").unwrap_or(24.0),
            color,
            visible: bool_field(value, "visible").unwrap_or(true),
            enabled: bool_field(value, "enabled").unwrap_or(true),
            value: number_field(value, "value").unwrap_or(0.0),
            min: number_field(value, "min").unwrap_or(0.0),
            max: number_field(value, "max").unwrap_or(1.0),
        };
        if string_field(value, "texture").is_some() {
            widget.kind = "image".to_owned();
        }
        widget
    }

    fn apply(&mut self, patch: &Json) {
        if let Some(text) = string_field(patch, "text").or_else(|| string_field(patch, "label")) {
            self.text = text;
        }
        if let Some(x) = number_field(patch, "x") {
            self.x = x;
        }
        if let Some(y) = number_field(patch, "y") {
            self.y = y;
        }
        if let Some(width) = number_field(patch, "width") {
            self.width = width;
        }
        if let Some(height) = number_field(patch, "height") {
            self.height = height;
        }
        if let Some(value) = number_field(patch, "value") {
            self.value = value;
        }
        if let Some(visible) = bool_field(patch, "visible") {
            self.visible = visible;
        }
        if let Some(enabled) = bool_field(patch, "enabled") {
            self.enabled = enabled;
        }
        if let Some(color) = color_field(patch) {
            self.color = color;
        }
    }

    pub fn interactive(&self) -> bool {
        self.visible
            && self.enabled
            && matches!(self.kind.as_str(), "button" | "toggle" | "slider" | "progress")
    }
}

#[derive(Debug, Clone, PartialEq)]
pub struct WindowDef {
    pub id: String,
    pub title: String,
    pub width: f32,
    pub height: f32,
    pub elements: Vec<Widget>,
}

impl WindowDef {
    fn from_json(value: &Json) -> Self {
        let elements = value
            .get("elements")
            .and_then(Json::as_array)
            .map(|items| items.iter().map(|item| Widget::from_json(item, None)).collect())
            .unwrap_or_default();
        Self {
            id: string_field(value, "id").unwrap_or_else(|| format!("window_{}", next_id())),
            title: string_field(value, "title").unwrap_or_default(),
            width: number_field(value, "width").unwrap_or(320.0),
            height: number_field(value, "height").unwrap_or(220.0),
            elements,
        }
    }
}

#[derive(Debug, Clone, PartialEq)]
pub struct Container {
    pub id: String,
    pub window: String,
    pub title: String,
    pub open: bool,
    pub items: Vec<Json>,
}

impl Container {
    fn from_json(value: &Json) -> Self {
        Self {
            id: string_field(value, "id").unwrap_or_else(|| format!("container_{}", next_id())),
            window: string_field(value, "window").unwrap_or_default(),
            title: string_field(value, "title").unwrap_or_default(),
            open: bool_field(value, "open").unwrap_or(false),
            items: value
                .get("items")
                .and_then(Json::as_array)
                .map(|items| items.to_vec())
                .unwrap_or_default(),
        }
    }

    fn as_json(&self) -> Json {
        Json::Object(BTreeMap::from([
            ("id".to_owned(), Json::String(self.id.clone())),
            ("title".to_owned(), Json::String(self.title.clone())),
            ("open".to_owned(), Json::Bool(self.open)),
            ("items".to_owned(), Json::Array(self.items.clone())),
        ]))
    }
}

static NEXT_ID: AtomicU64 = AtomicU64::new(1);
static HUD: Mutex<BTreeMap<String, Widget>> = Mutex::new(BTreeMap::new());
static WINDOWS: Mutex<BTreeMap<String, WindowDef>> = Mutex::new(BTreeMap::new());
static CONTAINERS: Mutex<BTreeMap<String, Container>> = Mutex::new(BTreeMap::new());
static OPEN_CONTAINER: Mutex<Option<String>> = Mutex::new(None);
static SELECTION: Mutex<usize> = Mutex::new(0);
static HUD_SELECTION: Mutex<usize> = Mutex::new(0);

/// The native stores are process-global; tests that drive them must not run in
/// parallel with each other or with the Lua binding test.
#[cfg(test)]
pub static WIDGET_TEST_LOCK: Mutex<()> = Mutex::new(());

fn next_id() -> u64 {
    NEXT_ID.fetch_add(1, Ordering::SeqCst)
}

fn string_field(value: &Json, key: &str) -> Option<String> {
    value.get(key).and_then(Json::as_str).map(str::to_owned)
}

fn number_field(value: &Json, key: &str) -> Option<f32> {
    value.get(key).and_then(Json::as_f64).map(|value| value as f32)
}

fn bool_field(value: &Json, key: &str) -> Option<bool> {
    match value.get(key) {
        Some(Json::Bool(value)) => Some(*value),
        _ => None,
    }
}

fn color_field(value: &Json) -> Option<[u8; 4]> {
    match value.get("color").or_else(|| value.get("background")) {
        Some(Json::Array(items)) if items.len() >= 3 => {
            let channel = |index: usize| items[index].as_f64().unwrap_or(0.0).clamp(0.0, 255.0) as u8;
            Some([channel(0), channel(1), channel(2), {
                if items.len() > 3 {
                    items[3].as_f64().unwrap_or(255.0).clamp(0.0, 255.0) as u8
                } else {
                    255
                }
            }])
        }
        Some(Json::String(text)) => {
            let hex = text.trim_start_matches('#');
            if hex.len() >= 6 {
                let channel = |start: usize| u8::from_str_radix(&hex[start..start + 2], 16).ok();
                Some([
                    channel(0)?,
                    channel(2)?,
                    channel(4)?,
                    if hex.len() >= 8 { channel(6)? } else { 255 },
                ])
            } else {
                None
            }
        }
        _ => None,
    }
}

fn default_color(kind: &str) -> [u8; 4] {
    match kind {
        "panel" | "rect" => [18, 18, 22, 210],
        "button" => [64, 96, 148, 255],
        "progress" | "bar" => [54, 142, 92, 255],
        "text" | "label" => [245, 245, 245, 255],
        _ => [200, 200, 200, 255],
    }
}

pub fn register_hud_widget(value: &Json) -> String {
    let widget = Widget::from_json(value, None);
    let id = widget.id.clone();
    if let Ok(mut hud) = HUD.lock() {
        hud.insert(id.clone(), widget);
    }
    id
}

pub fn update_hud_widget(id: &str, patch: &Json) -> bool {
    if let Ok(mut hud) = HUD.lock() {
        if let Some(widget) = hud.get_mut(id) {
            widget.apply(patch);
            return true;
        }
    }
    false
}

pub fn remove_hud_widget(id: &str) -> bool {
    HUD.lock().map(|mut hud| hud.remove(id).is_some()).unwrap_or(false)
}

pub fn register_window(value: &Json) -> String {
    let window = WindowDef::from_json(value);
    let id = window.id.clone();
    if let Ok(mut windows) = WINDOWS.lock() {
        windows.insert(id.clone(), window);
    }
    id
}

pub fn update_window(id: &str, patch: &Json) -> bool {
    let Some(object) = patch.as_object() else { return false };
    let mut found = false;
    if let Ok(mut windows) = WINDOWS.lock() {
        if let Some(window) = windows.get_mut(id) {
            for element in &mut window.elements {
                if let Some(change) = object.get(&element.id) {
                    element.apply(change);
                    found = true;
                }
            }
            if let Some(title) = string_field(patch, "title") {
                window.title = title;
                found = true;
            }
        }
    }
    let instance = if let Ok(containers) = CONTAINERS.lock() {
        containers.get(id).map(|container| container.window.clone())
    } else {
        None
    };
    if let Some(window_id) = instance {
        if let Ok(mut windows) = WINDOWS.lock() {
            if let Some(window) = windows.get_mut(&window_id) {
                for element in &mut window.elements {
                    if let Some(change) = object.get(&element.id) {
                        element.apply(change);
                        found = true;
                    }
                }
            }
        }
    }
    found
}

pub fn register_container(value: &Json) -> String {
    let container = Container::from_json(value);
    let id = container.id.clone();
    if let Ok(mut containers) = CONTAINERS.lock() {
        containers.insert(id.clone(), container);
    }
    id
}

pub fn open_container(id: &str) -> bool {
    let exists = CONTAINERS
        .lock()
        .map(|mut containers| {
            if let Some(container) = containers.get_mut(id) {
                container.open = true;
                true
            } else {
                false
            }
        })
        .unwrap_or(false);
    if exists {
        if let Ok(mut open) = OPEN_CONTAINER.lock() {
            *open = Some(id.to_owned());
        }
        if let Ok(mut selection) = SELECTION.lock() {
            *selection = 0;
        }
    }
    exists
}

/// Close the active container and return its id so the caller can emit the
/// `container_close` Lua event on the VM-owning thread.
pub fn close_open_container() -> Option<String> {
    let id = OPEN_CONTAINER.lock().ok()?.clone();
    if let Some(ref id) = id {
        if let Ok(mut containers) = CONTAINERS.lock() {
            if let Some(container) = containers.get_mut(id) {
                container.open = false;
            }
        }
        if let Ok(mut open) = OPEN_CONTAINER.lock() {
            *open = None;
        }
    }
    id
}

pub fn close_container(id: &str) -> bool {
    let changed = CONTAINERS
        .lock()
        .map(|mut containers| {
            if let Some(container) = containers.get_mut(id) {
                container.open = false;
                true
            } else {
                false
            }
        })
        .unwrap_or(false);
    if changed && OPEN_CONTAINER.lock().map(|open| open.as_deref() == Some(id)).unwrap_or(false) {
        if let Ok(mut open) = OPEN_CONTAINER.lock() {
            *open = None;
        }
    }
    changed
}

pub fn container_json(id: &str) -> Json {
    CONTAINERS
        .lock()
        .ok()
        .and_then(|containers| containers.get(id).cloned())
        .map(|container| container.as_json())
        .unwrap_or_else(|| Json::Object(BTreeMap::new()))
}

pub fn set_container(id: &str, items: &[Json]) -> bool {
    CONTAINERS
        .lock()
        .map(|mut containers| {
            if let Some(container) = containers.get_mut(id) {
                container.items = items.to_vec();
                true
            } else {
                false
            }
        })
        .unwrap_or(false)
}

pub fn take_container_item(id: &str, slot: usize, count: i32) -> i32 {
    CONTAINERS
        .lock()
        .ok()
        .and_then(|mut containers| {
            let container = containers.get_mut(id)?;
            if slot >= container.items.len() {
                return None;
            }
            let available = container.items[slot]
                .get("count")
                .and_then(Json::as_f64)
                .unwrap_or(1.0) as i32;
            let taken = available.min(count.max(0));
            if let Json::Object(map) = &mut container.items[slot] {
                map.insert("count".to_owned(), Json::Number((available - taken) as f64));
            }
            Some(taken)
        })
        .unwrap_or(0)
}

pub fn hud_snapshot() -> Vec<Widget> {
    HUD.lock()
        .map(|hud| hud.values().filter(|widget| widget.visible).cloned().collect())
        .unwrap_or_default()
}

/// Move the highlight across visible, enabled HUD buttons.
pub fn move_hud_selection(delta: isize) {
    let count = hud_snapshot().iter().filter(|widget| widget.interactive()).count();
    if count == 0 {
        return;
    }
    if let Ok(mut selection) = HUD_SELECTION.lock() {
        *selection = (*selection as isize + delta).rem_euclid(count as isize) as usize;
    }
}

pub fn select_hud_button(id: &str) -> bool {
    let buttons: Vec<Widget> = hud_snapshot()
        .into_iter()
        .filter(|widget| widget.interactive())
        .collect();
    if let Some(index) = buttons.iter().position(|widget| widget.id == id) {
        if let Ok(mut selection) = HUD_SELECTION.lock() {
            *selection = index;
        }
        return true;
    }
    false
}

pub fn selected_hud_button_id() -> Option<String> {
    let buttons: Vec<Widget> = hud_snapshot()
        .into_iter()
        .filter(|widget| widget.interactive())
        .collect();
    let selection = *HUD_SELECTION.lock().ok()?;
    buttons.get(selection).map(|widget| widget.id.clone())
}

/// Activate the highlighted HUD button and return its id so the caller can
/// emit the matching `ui_button_press.<id>` event on the Lua-owning thread.
pub fn activate_hud_button() -> Option<String> {
    selected_hud_button_id()
}

pub fn activate_hud_button_by_id(id: &str) -> Option<String> {
    if select_hud_button(id) {
        activate_hud_button()
    } else {
        None
    }
}

pub struct WindowSnapshot {
    pub title: String,
    pub width: f32,
    pub height: f32,
    pub elements: Vec<Widget>,
    pub selection: usize,
}

pub fn open_window_snapshot() -> Option<WindowSnapshot> {
    let id = OPEN_CONTAINER.lock().ok()?.clone()?;
    let (container, window) = {
        let containers = CONTAINERS.lock().ok()?;
        let container = containers.get(&id)?.clone();
        let windows = WINDOWS.lock().ok()?;
        let window = windows.get(&container.window)?.clone();
        (container, window)
    };
    if !container.open {
        return None;
    }
    let selection = SELECTION.lock().map(|value| *value).unwrap_or(0);
    Some(WindowSnapshot {
        title: if container.title.is_empty() { window.title } else { container.title },
        width: window.width,
        height: window.height,
        elements: window.elements,
        selection,
    })
}

pub fn open_window_id() -> Option<String> {
    OPEN_CONTAINER.lock().ok()?.clone()
}

pub fn select_window_element(id: &str) -> bool {
    let Some(snapshot) = open_window_snapshot() else { return false };
    let interactive: Vec<&Widget> = snapshot
        .elements
        .iter()
        .filter(|element| element.interactive())
        .collect();
    if let Some(index) = interactive.iter().position(|element| element.id == id) {
        if let Ok(mut selection) = SELECTION.lock() {
            *selection = index;
        }
        return true;
    }
    false
}

pub fn activate_window_element(id: &str) -> Option<(String, String, f32)> {
    if select_window_element(id) {
        activate_selection()
    } else {
        None
    }
}

pub fn move_selection(delta: isize) {
    let Some(snapshot) = open_window_snapshot() else { return };
    let count = snapshot.elements.iter().filter(|element| element.interactive()).count();
    if count == 0 {
        return;
    }
    if let Ok(mut selection) = SELECTION.lock() {
        *selection = (*selection as isize + delta).rem_euclid(count as isize) as usize;
    }
}

/// Fire the currently selected Lua widget and return the event fields the
/// renderer must publish from the VM-owning thread.
pub fn activate_selection() -> Option<(String, String, f32)> {
    let snapshot = open_window_snapshot()?;
    let interactive: Vec<&Widget> = snapshot
        .elements
        .iter()
        .filter(|element| element.interactive())
        .collect();
    let element = interactive.get(snapshot.selection).copied()?;
    let value = match element.kind.as_str() {
        "toggle" => if element.value > 0.5 { 0.0 } else { 1.0 },
        "slider" => ((element.min + element.max) * 0.5).clamp(element.min, element.max),
        _ => 1.0,
    };
    if let Some(container_id) = OPEN_CONTAINER.lock().ok()?.clone() {
        if let Ok(mut containers) = CONTAINERS.lock() {
            if let Some(container) = containers.get_mut(&container_id) {
                let window_id = container.window.clone();
                if let Ok(mut windows) = WINDOWS.lock() {
                    if let Some(window) = windows.get_mut(&window_id) {
                        if let Some(target) = window.elements.iter_mut().find(|item| item.id == element.id) {
                            target.value = value;
                        }
                    }
                }
            }
        }
        Some((container_id, element.id.clone(), value))
    } else {
        None
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    fn object(fields: Vec<(&str, Json)>) -> Json {
        Json::Object(fields.into_iter().map(|(key, value)| (key.to_owned(), value)).collect())
    }

    #[test]
    fn hud_widgets_register_patch_and_remove() {
        let _guard = WIDGET_TEST_LOCK.lock().unwrap_or_else(|e| e.into_inner());
        let widget = object(vec![
            ("id", Json::String("probe_hud_health".to_owned())),
            ("type", Json::String("bar".to_owned())),
            ("x", Json::Number(0.25)),
            ("value", Json::Number(0.5)),
        ]);
        assert_eq!(register_hud_widget(&widget), "probe_hud_health");
        let snapshot = hud_snapshot();
        let health = snapshot.iter().find(|item| item.id == "probe_hud_health").expect("bar widget");
        assert_eq!(health.kind, "bar");
        let patch = object(vec![("value", Json::Number(0.8)), ("visible", Json::Bool(false))]);
        assert!(update_hud_widget("probe_hud_health", &patch));
        assert!(!hud_snapshot().iter().any(|item| item.id == "probe_hud_health"));
        assert!(remove_hud_widget("probe_hud_health"));
        assert!(!remove_hud_widget("probe_hud_health"));
    }

    #[test]
    fn windows_and_containers_publish_actions() {
        let _guard = WIDGET_TEST_LOCK.lock().unwrap_or_else(|e| e.into_inner());
        let button = object(vec![
            ("id", Json::String("ok".to_owned())),
            ("type", Json::String("button".to_owned())),
            ("text", Json::String("OK".to_owned())),
        ]);
        let definition = object(vec![
            ("id", Json::String("probe_window".to_owned())),
            ("title", Json::String("Probe".to_owned())),
            ("width", Json::Number(240.0)),
            ("height", Json::Number(160.0)),
            ("elements", Json::Array(vec![button])),
        ]);
        assert_eq!(register_window(&definition), "probe_window");
        let container = object(vec![
            ("id", Json::String("probe_instance".to_owned())),
            ("window", Json::String("probe_window".to_owned())),
        ]);
        assert_eq!(register_container(&container), "probe_instance");
        assert!(open_container("probe_instance"));
        let snapshot = open_window_snapshot().expect("open window");
        assert_eq!(snapshot.title, "Probe");
        assert_eq!(snapshot.elements[0].text, "OK");
        let (id, element, value) = activate_selection().expect("action");
        assert_eq!(id, "probe_instance");
        assert_eq!(element, "ok");
        assert_eq!(value, 1.0);
        assert_eq!(close_open_container().as_deref(), Some("probe_instance"));
        assert!(open_window_snapshot().is_none());
        let patch = object(vec![(
            "ok",
            object(vec![("text", Json::String("Changed".to_owned()))]),
        )]);
        assert!(update_window("probe_window", &patch));
        assert!(open_container("probe_instance"));
        assert_eq!(open_window_snapshot().expect("window").elements[0].text, "Changed");
        assert!(close_container("probe_instance"));
    }
}
