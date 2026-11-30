//! Native menu state shared by Android input, Lua events and the renderer HUD.
//!
//! The original launcher exposes only a handful of JNI callbacks, so the
//! rebuilt engine keeps a small deterministic screen stack here. Every label is
//! resolved through [`crate::localization`], and navigation publishes `ui_screen`
//! / `ui_action` events so recovered Lua mods can observe or cancel it.

use std::sync::{Mutex, OnceLock};

use crate::events::Field;
use crate::json::Json;

const LOCALES: [&str; 5] = ["en_US", "fr_FR", "es_ES", "pl_PL", "tr_TR"];

static TOASTS: OnceLock<Mutex<Vec<String>>> = OnceLock::new();
static SCREEN: OnceLock<Mutex<ScreenState>> = OnceLock::new();
static TEXT_INPUT: OnceLock<Mutex<String>> = OnceLock::new();
static PENDING_TEXT: OnceLock<Mutex<Option<String>>> = OnceLock::new();

fn text_input_store() -> &'static Mutex<String> {
    TEXT_INPUT.get_or_init(|| Mutex::new(String::new()))
}

fn pending_text() -> &'static Mutex<Option<String>> {
    PENDING_TEXT.get_or_init(|| Mutex::new(None))
}

fn toasts() -> &'static Mutex<Vec<String>> {
    TOASTS.get_or_init(|| Mutex::new(Vec::new()))
}

#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub enum Screen {
    MainMenu,
    Worlds,
    Multiplayer,
    Settings,
    World,
}

impl Screen {
    fn title_key(self) -> &'static str {
        match self {
            Screen::MainMenu => "MegaCraft 0.4.2",
            Screen::Worlds => "ui.worlds",
            Screen::Multiplayer => "ui.multiplayer",
            Screen::Settings => "ui.settings",
            Screen::World => "ui.play",
        }
    }
}

#[derive(Clone, Debug, PartialEq, Eq)]
pub struct MenuItem {
    /// Localization key used to build `label`; kept for event payloads.
    pub key: String,
    pub label: String,
    pub action: String,
}

#[derive(Debug)]
struct ScreenState {
    screen: Screen,
    selected: usize,
}

impl Default for ScreenState {
    fn default() -> Self {
        Self { screen: Screen::MainMenu, selected: 0 }
    }
}

fn state() -> &'static Mutex<ScreenState> {
    SCREEN.get_or_init(|| Mutex::new(ScreenState::default()))
}

fn lock_state() -> std::sync::MutexGuard<'static, ScreenState> {
    state().lock().unwrap_or_else(|poisoned| poisoned.into_inner())
}

pub fn toast(text: &str) {
    // Missing keys fall back to the input, so ordinary messages are unchanged
    // while `ui.*`/`chat.*` keys follow the active locale.
    let localized = crate::localization::format_key(text, &[]);
    let mut guard = toasts().lock().unwrap_or_else(|e| e.into_inner());
    guard.push(localized);
    if guard.len() > 16 {
        guard.remove(0);
    }
}

pub fn recent() -> Vec<String> {
    toasts().lock().unwrap_or_else(|e| e.into_inner()).clone()
}

pub fn clear() {
    toasts().lock().unwrap_or_else(|e| e.into_inner()).clear();
}

/// Reset to the title screen. Called once when the Android renderer starts and
/// by tests; no Lua API is available before the VM exists.
pub fn reset() {
    *lock_state() = ScreenState::default();
}

/// Load the locale chosen in a previous session from JSON settings.
pub fn apply_saved_locale() {
    if let Some(code) = crate::settings::get("ui_language").and_then(|value| value.as_str().map(str::to_owned)) {
        crate::localization::set_locale(&code);
    }
}

pub fn current_screen() -> Screen {
    lock_state().screen
}

pub fn screen_title() -> String {
    let title = Screen::title_key(current_screen());
    if title.starts_with("ui.") {
        crate::localization::translate(title)
    } else {
        title.to_owned()
    }
}

fn item(key: &str, action: &str) -> MenuItem {
    MenuItem {
        key: key.to_owned(),
        label: crate::localization::format_key(key, &[]),
        action: action.to_owned(),
    }
}

fn normalize_address(value: &str) -> Result<String, String> {
    let session = crate::network::parse_address(value).map_err(|error| error.to_string())?;
    Ok(format!("{}:{}", session.host, session.port))
}

/// Persisted multiplayer addresses. Objects with an `address`/`host` field are
/// accepted so the list can be extended by Lua mods without breaking old saves.
pub fn server_list() -> Vec<String> {
    match crate::settings::get("multiplayer.servers") {
        Some(Json::Array(values)) => values
            .iter()
            .filter_map(|value| match value {
                Json::String(address) => Some(address.clone()),
                Json::Object(map) => map
                    .get("address")
                    .or_else(|| map.get("host"))
                    .and_then(Json::as_str)
                    .map(str::to_owned),
                _ => None,
            })
            .collect(),
        _ => Vec::new(),
    }
}

/// Current text reported by the Android IME. Multiplayer uses it as the new
/// server address; other screens simply ignore it.
pub fn set_text_input(text: &str) {
    let clean = text.trim().to_owned();
    if let Ok(mut pending) = pending_text().lock() {
        *pending = Some(clean.clone());
    }
    if let Ok(mut current) = text_input_store().lock() {
        *current = clean;
    }
}

pub fn text_input() -> String {
    text_input_store().lock().map(|guard| guard.clone()).unwrap_or_default()
}

pub fn take_text_input() -> Option<String> {
    pending_text().lock().ok().and_then(|mut guard| guard.take())
}

/// Store the current IME text as a server and select it for the next connect.
/// Invalid addresses are rejected without changing the persisted list.
pub fn add_server_from_input() -> bool {
    let text = text_input();
    let Ok(address) = normalize_address(&text) else {
        toast("ui.add_server");
        return false;
    };
    let mut servers = server_list();
    servers.retain(|value| value != &address);
    servers.push(address.clone());
    crate::settings::set("multiplayer.servers", Json::Array(servers.into_iter().map(Json::String).collect()));
    if let Ok(session) = crate::network::parse_address(&address) {
        crate::network::set_target(session);
    }
    set_text_input(&address);
    toast("ui.add_server");
    true
}

/// Labels of the active screen, already localized. Worlds and server entries
/// depend on native state, so this is recomputed on every draw and activation.
pub fn menu_items() -> Vec<MenuItem> {
    match current_screen() {
        Screen::MainMenu => vec![
            item("ui.play", "play"),
            item("ui.multiplayer", "multiplayer"),
            item("ui.settings", "settings"),
        ],
        Screen::Worlds => {
            let mut items = if crate::save::active_world().is_some() {
                vec![item("ui.play", "continue_world"), item("ui.edit_world", "edit_world")]
            } else {
                vec![item("ui.play", "new_world")]
            };
            items.push(item("ui.delete_world", "delete_world"));
            items
        }
        Screen::Multiplayer => {
            let current = crate::network::current_target()
                .map(|session| format!("{}:{}", session.host, session.port));
            let mut addresses = server_list();
            if let Some(ref address) = current {
                if !addresses.contains(address) {
                    addresses.push(address.clone());
                }
            }
            let mut items: Vec<MenuItem> = addresses
                .into_iter()
                .map(|address| MenuItem {
                    key: "multiplayer.connect".to_owned(),
                    label: crate::localization::format_key("multiplayer.connect", &[&address]),
                    action: format!("server:{address}"),
                })
                .collect();
            items.push(item("ui.add_server", "add_server"));
            items
        }
        Screen::Settings => vec![
            item("ui.language", "language"),
            item("ui.video", "video"),
            item("ui.controls", "controls"),
            item("ui.general", "general"),
        ],
        Screen::World => vec![item("ui.settings", "pause_settings"), item("ui.cancel", "leave_world")],
    }
}

fn clamp_selection(items: &[MenuItem]) {
    let mut guard = lock_state();
    if items.is_empty() {
        guard.selected = 0;
    } else if guard.selected >= items.len() {
        guard.selected = items.len() - 1;
    }
}

pub fn selected() -> usize {
    let items = menu_items();
    clamp_selection(&items);
    lock_state().selected
}

pub fn set_selected(index: usize) {
    let items = menu_items();
    if items.is_empty() {
        return;
    }
    let mut guard = lock_state();
    guard.selected = index.min(items.len().saturating_sub(1));
}

pub fn move_selection(delta: isize) {
    let items = menu_items();
    if items.is_empty() {
        return;
    }
    clamp_selection(&items);
    let mut guard = lock_state();
    let len = items.len() as isize;
    guard.selected = (guard.selected as isize + delta).rem_euclid(len) as usize;
}

pub fn navigate(screen: Screen) {
    {
        let mut guard = lock_state();
        guard.screen = screen;
        guard.selected = 0;
    }
    crate::events::emit(
        "ui_screen",
        &[
            ("screen", Field::from(screen_name(screen))),
            ("title", Field::from(screen_title().as_str())),
        ],
    );
}

pub fn screen_name(screen: Screen) -> &'static str {
    match screen {
        Screen::MainMenu => "main",
        Screen::Worlds => "worlds",
        Screen::Multiplayer => "multiplayer",
        Screen::Settings => "settings",
        Screen::World => "world",
    }
}

/// Handle one back press. Returns `true` when the screen actually changed.
pub fn back() -> bool {
    let from = current_screen();
    let to = match from {
        Screen::MainMenu => None,
        Screen::World => {
            crate::events::emit("world_leave", &[("reason", Field::from("menu"))]);
            crate::network::clear_target();
            crate::network::clear_session();
            Some(Screen::MainMenu)
        }
        _ => Some(Screen::MainMenu),
    };
    if let Some(screen) = to {
        navigate(screen);
        true
    } else {
        false
    }
}

fn cycle_locale() {
    let current = crate::localization::engine()
        .lock()
        .unwrap_or_else(|poisoned| poisoned.into_inner())
        .locale()
        .to_owned();
    let index = LOCALES.iter().position(|code| *code == current).unwrap_or(0);
    let next = LOCALES[(index + 1) % LOCALES.len()];
    crate::localization::set_locale(next);
    crate::settings::set("ui_language", Json::String(next.to_owned()));
    toast("ui.language");
}

/// Activate the highlighted item. Returns the action name for callers that
/// need to cancel or defer the default transition.
pub fn activate() -> Option<String> {
    let items = menu_items();
    clamp_selection(&items);
    let index = lock_state().selected;
    let item = items.get(index)?.clone();
    crate::events::emit(
        "ui_action",
        &[
            ("action", Field::from(item.action.as_str())),
            ("label", Field::from(item.label.as_str())),
        ],
    );
    match item.action.as_str() {
        "play" => navigate(Screen::Worlds),
        "multiplayer" => navigate(Screen::Multiplayer),
        "settings" | "pause_settings" => navigate(Screen::Settings),
        "new_world" | "continue_world" => {
            navigate(Screen::World);
            crate::events::emit("world_enter", &[("source", Field::from("menu"))]);
        }
        "connect" => {
            // Kept for older Lua callers; the menu now emits `server:<address>`.
            if let Some(session) = crate::network::current_target() {
                crate::network::start_session(&session);
                navigate(Screen::World);
                crate::events::emit(
                    "world_enter",
                    &[("online", Field::Bool(true))],
                );
            } else {
                toast("ui.add_server");
            }
        }
        action if action.starts_with("server:") => {
            let address = &action["server:".len()..];
            if let Ok(session) = crate::network::parse_address(address) {
                crate::network::set_target(session.clone());
                set_text_input(address);
                crate::network::start_session(&session);
                navigate(Screen::World);
                crate::events::emit(
                    "world_enter",
                    &[("online", Field::Bool(true))],
                );
            }
        }
        "add_server" => {
            add_server_from_input();
        }
        "language" => cycle_locale(),
        "video" | "controls" | "general" => toast(&item.key),
        "edit_world" => toast("ui.edit_world"),
        "delete_world" => toast("ui.delete_world"),
        "leave_world" => {
            crate::events::emit("world_leave", &[("reason", Field::from("menu"))]);
            crate::network::clear_target();
            crate::network::clear_session();
            navigate(Screen::MainMenu);
        }
        _ => {}
    }
    Some(item.action)
}

/// Consume queued JNI input once per rendered frame. Editor action `2` means
/// "next field" in Android and is reused to move the menu selection; other
/// positive actions confirm, while `0` is a cancel.
pub fn poll_input() {
    if crate::take_back_event().is_some() {
        back();
    }
    match crate::take_input_done() {
        Some(0) => {
            back();
        }
        Some(2) => move_selection(1),
        Some(_) => {
            activate();
        }
        None => {}
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    // The screen stack is process-global because the Android entry point owns
    // one UI state for the whole application; tests must not race on it.
    static UI_TEST_LOCK: Mutex<()> = Mutex::new(());

    #[test]
    fn main_menu_navigation_and_back() {
        let _guard = UI_TEST_LOCK.lock().unwrap_or_else(|e| e.into_inner());
        let _network_guard = crate::network::NETWORK_TEST_LOCK.lock().unwrap_or_else(|e| e.into_inner());
        crate::localization::set_locale("en_US");
        reset();
        assert_eq!(current_screen(), Screen::MainMenu);
        let items = menu_items();
        assert_eq!(items[0].label, "Play");
        assert_eq!(items[0].action, "play");
        assert_eq!(activate(), Some("play".to_owned()));
        assert_eq!(current_screen(), Screen::Worlds);
        assert!(back());
        assert_eq!(current_screen(), Screen::MainMenu);
        assert!(!back());
    }

    #[test]
    fn settings_cycle_persists_locale() {
        let _guard = UI_TEST_LOCK.lock().unwrap_or_else(|e| e.into_inner());
        let _network_guard = crate::network::NETWORK_TEST_LOCK.lock().unwrap_or_else(|e| e.into_inner());
        reset();
        crate::localization::set_locale("en_US");
        navigate(Screen::Settings);
        assert_eq!(menu_items()[0].action, "language");
        activate();
        assert_eq!(crate::localization::engine().lock().unwrap().locale(), "fr_FR");
        assert_eq!(crate::settings::get("ui_language"), Some(Json::String("fr_FR".to_owned())));
        crate::localization::set_locale("en_US");
        crate::settings::set("ui_language", Json::String("en_US".to_owned()));
    }

    #[test]
    fn multiplayer_servers_are_persisted_and_selectable() {
        let _guard = UI_TEST_LOCK.lock().unwrap_or_else(|e| e.into_inner());
        let _network_guard = crate::network::NETWORK_TEST_LOCK.lock().unwrap_or_else(|e| e.into_inner());
        let previous = crate::settings::get("multiplayer.servers");
        crate::settings::set("multiplayer.servers", Json::Array(Vec::new()));
        crate::network::clear_target();

        set_text_input("mc.example.net:25565");
        assert_eq!(take_text_input().as_deref(), Some("mc.example.net:25565"));
        assert!(add_server_from_input());
        assert_eq!(server_list(), vec!["mc.example.net:25565".to_owned()]);
        assert_eq!(
            crate::network::current_target().map(|session| (session.host, session.port, session.java)),
            Some(("mc.example.net".to_owned(), 25565, true))
        );

        reset();
        navigate(Screen::Multiplayer);
        let items = menu_items();
        assert_eq!(items[0].action, "server:mc.example.net:25565");
        assert_eq!(items.last().map(|item| item.action.as_str()), Some("add_server"));
        assert_eq!(activate(), Some("server:mc.example.net:25565".to_owned()));
        assert_eq!(current_screen(), Screen::World);
        crate::network::clear_session();

        match previous {
            Some(value) => crate::settings::set("multiplayer.servers", value),
            None => crate::settings::set("multiplayer.servers", Json::Array(Vec::new())),
        }
    }
}
