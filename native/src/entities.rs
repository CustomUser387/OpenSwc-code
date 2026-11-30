//! Minimal entity registry behind `g.entities.*` and `g.world.spawnMob`.
//!
//! The original mobile engine stores actors in its own native world. This slice
//! keeps the Lua-visible identity, transform and health without pretending to
//! have the missing mob AI or models: registrations and entities live in a
//! deterministic in-memory table that the renderer can read each frame.

use std::collections::BTreeMap;
use std::sync::{Mutex, OnceLock};

use crate::json::Json;

pub type Vec3 = [f32; 3];

#[derive(Clone, Debug)]
pub struct Entity {
    pub id: u64,
    pub kind: String,
    pub position: Vec3,
    pub rotation: Vec3,
    pub scale: Vec3,
    pub health: f32,
    pub name: String,
    pub visible: bool,
    pub options: Json,
}

#[derive(Default)]
struct State {
    next: u64,
    entities: BTreeMap<u64, Entity>,
    definitions: BTreeMap<String, Json>,
}

static STATE: OnceLock<Mutex<State>> = OnceLock::new();

fn state() -> &'static Mutex<State> {
    STATE.get_or_init(|| Mutex::new(State::default()))
}

fn number(value: Option<&Json>, fallback: f64) -> f32 {
    value.and_then(Json::as_f64).unwrap_or(fallback) as f32
}

fn boolean(value: Option<&Json>, fallback: bool) -> bool {
    match value {
        Some(Json::Bool(value)) => *value,
        _ => fallback,
    }
}

fn text(value: Option<&Json>) -> String {
    value.and_then(Json::as_str).unwrap_or_default().to_owned()
}

fn vec3(value: Option<&Json>) -> Option<Vec3> {
    match value {
        Some(Json::Array(items)) if items.len() >= 3 => {
            Some([number(items.first(), 0.0), number(items.get(1), 0.0), number(items.get(2), 0.0)])
        }
        Some(Json::Object(map)) => Some([
            number(map.get("x"), 0.0),
            number(map.get("y"), 0.0),
            number(map.get("z"), 0.0),
        ]),
        _ => None,
    }
}

fn as_map(value: &Json) -> BTreeMap<String, Json> {
    value.as_object().cloned().unwrap_or_default()
}

/// Store an entity definition so Lua asset IDs resolve to a stable type.
pub fn register(kind: &str, definition: Json) -> String {
    let id = if kind.is_empty() { "entity".to_owned() } else { kind.to_owned() };
    state()
        .lock()
        .unwrap_or_else(|e| e.into_inner())
        .definitions
        .insert(id.clone(), definition);
    id
}

/// Create a live entity and return its numeric handle.
pub fn spawn(kind: &str, position: Vec3, options: Json) -> u64 {
    let map = as_map(&options);
    let entity = Entity {
        id: 0, // assigned while holding the lock
        kind: if kind.is_empty() { "entity".to_owned() } else { kind.to_owned() },
        position,
        rotation: vec3(map.get("rotation")).unwrap_or([0.0, 0.0, 0.0]),
        scale: vec3(map.get("scale")).unwrap_or([1.0, 1.0, 1.0]),
        health: number(map.get("health"), 20.0),
        name: text(map.get("name").or_else(|| map.get("name_tag"))),
        visible: boolean(map.get("visible"), true),
        options,
    };

    let mut guard = state().lock().unwrap_or_else(|e| e.into_inner());
    guard.next += 1;
    let mut entity = entity;
    entity.id = guard.next;
    let id = entity.id;
    guard.entities.insert(id, entity);
    id
}

/// Insert or update an entity with an identity assigned by a remote server.
/// Local Lua spawns keep using `spawn`, whose ids are generated from `next`.
pub fn upsert(id: u64, kind: &str, position: Vec3) -> Entity {
    let entity = Entity {
        id,
        kind: if kind.is_empty() { "entity".to_owned() } else { kind.to_owned() },
        position,
        rotation: [0.0, 0.0, 0.0],
        scale: [1.0, 1.0, 1.0],
        health: 20.0,
        name: String::new(),
        visible: true,
        options: Json::Object(BTreeMap::new()),
    };
    let mut guard = state().lock().unwrap_or_else(|e| e.into_inner());
    guard.next = guard.next.max(id.saturating_add(1));
    guard.entities.insert(id, entity.clone());
    entity
}

pub fn get(id: u64) -> Option<Entity> {
    state().lock().unwrap_or_else(|e| e.into_inner()).entities.get(&id).cloned()
}

pub fn all() -> Vec<Entity> {
    let guard = state().lock().unwrap_or_else(|e| e.into_inner());
    guard.entities.values().cloned().collect()
}

pub fn remove(id: u64) -> bool {
    state().lock().unwrap_or_else(|e| e.into_inner()).entities.remove(&id).is_some()
}

pub fn set_position(id: u64, position: Vec3) -> bool {
    if let Some(entity) = state().lock().unwrap_or_else(|e| e.into_inner()).entities.get_mut(&id) {
        entity.position = position;
        return true;
    }
    false
}

pub fn set_rotation(id: u64, rotation: Vec3) -> bool {
    if let Some(entity) = state().lock().unwrap_or_else(|e| e.into_inner()).entities.get_mut(&id) {
        entity.rotation = rotation;
        return true;
    }
    false
}

pub fn set_scale(id: u64, scale: Vec3) -> bool {
    if let Some(entity) = state().lock().unwrap_or_else(|e| e.into_inner()).entities.get_mut(&id) {
        entity.scale = scale;
        return true;
    }
    false
}

pub fn set_name(id: u64, name: &str) -> bool {
    if let Some(entity) = state().lock().unwrap_or_else(|e| e.into_inner()).entities.get_mut(&id) {
        entity.name = name.to_owned();
        return true;
    }
    false
}

pub fn set_visible(id: u64, visible: bool) -> bool {
    if let Some(entity) = state().lock().unwrap_or_else(|e| e.into_inner()).entities.get_mut(&id) {
        entity.visible = visible;
        return true;
    }
    false
}

/// Store one native option (pose, material, uniform, animation, ...) on the
/// entity. Unknown keys survive so the renderer can consume them later.
pub fn set_option(id: u64, key: &str, value: Json) -> bool {
    if let Some(entity) = state().lock().unwrap_or_else(|e| e.into_inner()).entities.get_mut(&id) {
        let map = as_map(&entity.options);
        let mut next = BTreeMap::new();
        for (name, item) in map {
            if name != key {
                next.insert(name, item);
            }
        }
        next.insert(key.to_owned(), value);
        entity.options = Json::Object(next);
        return true;
    }
    false
}

pub fn damage(id: u64, amount: f32) -> Option<f32> {
    let mut guard = state().lock().unwrap_or_else(|e| e.into_inner());
    let entity = guard.entities.get_mut(&id)?;
    entity.health -= amount;
    Some(entity.health)
}

pub fn clear() {
    let mut guard = state().lock().unwrap_or_else(|e| e.into_inner());
    guard.entities.clear();
    guard.definitions.clear();
    guard.next = 0;
}

/// Clean-room placeholder body for renderer output. Original mob models and
/// animations are unavailable, so this only distinguishes players, numeric mob
/// registry types and Lua-defined entities without claiming visual parity.
#[derive(Debug, Clone, Copy, PartialEq)]
pub struct Placeholder {
    pub size: [f32; 3],
    pub color: [u8; 4],
}

pub fn placeholder(kind: &str, scale: [f32; 3]) -> Placeholder {
    let (base, color) = if kind == "player" {
        ([0.6, 1.8, 0.6], [64, 116, 196, 255])
    } else if kind.starts_with("mob:") {
        ([0.8, 0.9, 0.8], [96, 168, 96, 255])
    } else {
        ([0.6, 0.6, 0.6], [168, 168, 176, 255])
    };
    Placeholder {
        size: [
            base[0] * scale[0].max(0.1),
            base[1] * scale[1].max(0.1),
            base[2] * scale[2].max(0.1),
        ],
        color,
    }
}

#[cfg(test)]
pub static TEST_LOCK: Mutex<()> = Mutex::new(());

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn registry_keeps_identity_transform_and_health() {
        let _guard = TEST_LOCK.lock().unwrap_or_else(|e| e.into_inner());
        clear();
        register("test_pig", Json::Object(BTreeMap::from([(
            "model".to_owned(),
            Json::String("pig".to_owned()),
        )])));
        let id = spawn("test_pig", [1.0, 64.0, 2.0], Json::Object(BTreeMap::from([
            ("health".to_owned(), Json::Number(12.0)),
            ("name".to_owned(), Json::String("Piggy".to_owned())),
        ])));
        let entity = get(id).expect("spawned entity");
        assert_eq!(entity.kind, "test_pig");
        assert_eq!(entity.position, [1.0, 64.0, 2.0]);
        assert_eq!(entity.health, 12.0);
        assert_eq!(entity.name, "Piggy");
        assert_eq!(entity.scale, [1.0, 1.0, 1.0]);

        assert!(set_position(id, [3.0, 4.0, 5.0]));
        assert!(set_scale(id, [2.0, 2.0, 2.0]));
        assert!(set_option(id, "pose", Json::String("standing".to_owned())));
        assert_eq!(damage(id, 3.0), Some(9.0));
        let updated = get(id).expect("entity still present");
        assert_eq!(updated.position, [3.0, 4.0, 5.0]);
        assert_eq!(updated.scale, [2.0, 2.0, 2.0]);
        assert_eq!(updated.options.get("pose"), Some(&Json::String("standing".to_owned())));

        assert!(remove(id));
        assert!(get(id).is_none());
        assert!(all().is_empty());
    }

    #[test]
    fn placeholder_bodies_distinguish_players_mobs_and_custom_entities() {
        let player = placeholder("player", [1.0, 1.0, 1.0]);
        let mob = placeholder("mob:54", [1.0, 1.0, 1.0]);
        let custom = placeholder("item", [1.0, 1.0, 1.0]);
        assert_eq!(player.size, [0.6, 1.8, 0.6]);
        assert_eq!(mob.size, [0.8, 0.9, 0.8]);
        assert_eq!(custom.size, [0.6, 0.6, 0.6]);
        assert_ne!(player.color, mob.color);
        assert_ne!(mob.color, custom.color);
    }

    #[test]
    fn placeholder_bodies_scale_with_a_degenerate_guard() {
        let scaled = placeholder("player", [0.5, 2.0, 0.5]);
        for (actual, expected) in scaled.size.iter().zip([0.3, 3.6, 0.3]) {
            assert!((actual - expected).abs() < 1e-5, "{actual} != {expected}");
        }
        let floor = placeholder("mob:0", [0.0, 0.0, 0.0]);
        for (actual, expected) in floor.size.iter().zip([0.08, 0.09, 0.08]) {
            assert!((actual - expected).abs() < 1e-5, "{actual} != {expected}");
        }
    }
}
