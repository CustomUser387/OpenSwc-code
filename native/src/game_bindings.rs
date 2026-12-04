//! Native bindings for the `g.*` table used by the recovered Lua API.
//!
//! Every function named in `native/lua/api_*.lua` is registered. The first
//! implementation is a typed shape stub: it returns the value kind the Lua
//! layer expects (table, boolean, number, string or callable handle) so every
//! module can be loaded and exercised. Real engine behaviour is added module by
//! module in `docs/ENGINE_PLAN.md` without changing the Lua-visible surface.

use std::ffi::{c_char, c_int, c_void, CStr, CString};
use std::ptr;

use crate::game_bindings_generated::{GAME_FUNCTIONS, GAME_MODULES};

// lua_upvalueindex(1) == LUA_REGISTRYINDEX - 1, with LUAI_MAXSTACK = 1_000_000.
const UPVALUE_1: c_int = -1_001_001;
const LUA_TBOOLEAN: c_int = 1;
const LUA_TNUMBER: c_int = 3;
const LUA_TSTRING: c_int = 4;
const LUA_TTABLE: c_int = 5;
const LUA_TFUNCTION: c_int = 6;

type LuaState = c_void;

#[link(name = "lua", kind = "static")]
extern "C" {
    fn lua_absindex(L: *mut LuaState, idx: c_int) -> c_int;
    fn lua_createtable(L: *mut LuaState, narr: c_int, nrec: c_int);
    fn lua_gettop(L: *mut LuaState) -> c_int;
    fn lua_getfield(L: *mut LuaState, idx: c_int, k: *const c_char) -> c_int;
    fn lua_getglobal(L: *mut LuaState, name: *const c_char) -> c_int;
    fn lua_pushboolean(L: *mut LuaState, b: c_int);
    fn lua_pushnil(L: *mut LuaState);
    fn lua_pushcclosure(
        L: *mut LuaState,
        f: Option<unsafe extern "C" fn(*mut LuaState) -> c_int>,
        n: c_int,
    );
    fn lua_pushlstring(L: *mut LuaState, s: *const c_char, len: usize) -> *const c_char;
    fn lua_pushnumber(L: *mut LuaState, n: f64);
    fn lua_pushvalue(L: *mut LuaState, idx: c_int);
    fn lua_next(L: *mut LuaState, idx: c_int) -> c_int;
    fn lua_rawseti(L: *mut LuaState, idx: c_int, n: i64);
    fn lua_setfield(L: *mut LuaState, idx: c_int, k: *const c_char);
    fn lua_setglobal(L: *mut LuaState, name: *const c_char);
    fn lua_setmetatable(L: *mut LuaState, objindex: c_int) -> c_int;
    fn lua_settop(L: *mut LuaState, idx: c_int);
    fn lua_tolstring(L: *mut LuaState, idx: c_int, len: *mut usize) -> *const c_char;
    fn lua_toboolean(L: *mut LuaState, idx: c_int) -> c_int;
    fn lua_tointegerx(L: *mut LuaState, idx: c_int, isnum: *mut c_int) -> i64;
    // Lua 5.4 exposes lua_tonumber as a macro over lua_tonumberx.
    fn lua_tonumberx(L: *mut LuaState, idx: c_int, isnum: *mut c_int) -> f64;
    fn lua_type(L: *mut LuaState, idx: c_int) -> c_int;
}

fn cstr(text: &str) -> CString {
    CString::new(text).expect("Lua name contains a NUL byte")
}

unsafe fn set_string(L: *mut LuaState, key: &str, value: &str) {
    let key = cstr(key);
    lua_pushlstring(L, value.as_ptr() as *const c_char, value.len());
    lua_setfield(L, -2, key.as_ptr());
}

unsafe fn set_number(L: *mut LuaState, key: &str, value: f64) {
    let key = cstr(key);
    lua_pushnumber(L, value);
    lua_setfield(L, -2, key.as_ptr());
}

unsafe fn set_bool(L: *mut LuaState, key: &str, value: bool) {
    let key = cstr(key);
    lua_pushboolean(L, value as c_int);
    lua_setfield(L, -2, key.as_ptr());
}

unsafe fn value_string(L: *mut LuaState, idx: c_int) -> Option<String> {
    let raw = lua_tolstring(L, idx, ptr::null_mut());
    if raw.is_null() {
        return None;
    }
    CStr::from_ptr(raw).to_str().ok().map(str::to_owned)
}

unsafe fn field_type(L: *mut LuaState, idx: c_int, key: &str) -> c_int {
    let key = cstr(key);
    lua_getfield(L, idx, key.as_ptr());
    let kind = lua_type(L, -1);
    lua_settop(L, -2);
    kind
}

unsafe fn table_string(L: *mut LuaState, idx: c_int, key: &str) -> Option<String> {
    if field_type(L, idx, key) != LUA_TSTRING {
        return None;
    }
    let key = cstr(key);
    lua_getfield(L, idx, key.as_ptr());
    let value = value_string(L, -1);
    lua_settop(L, -2);
    value
}

unsafe fn table_bool(L: *mut LuaState, idx: c_int, key: &str) -> Option<bool> {
    if field_type(L, idx, key) != LUA_TBOOLEAN {
        return None;
    }
    let key = cstr(key);
    lua_getfield(L, idx, key.as_ptr());
    let value = lua_toboolean(L, -1) != 0;
    lua_settop(L, -2);
    Some(value)
}

unsafe fn table_number(L: *mut LuaState, idx: c_int, key: &str) -> Option<f64> {
    if field_type(L, idx, key) != LUA_TNUMBER {
        return None;
    }
    let key = cstr(key);
    lua_getfield(L, idx, key.as_ptr());
    let value = lua_tonumberx(L, -1, ptr::null_mut());
    lua_settop(L, -2);
    Some(value)
}

unsafe fn value_position(L: *mut LuaState, idx: c_int) -> Option<[f32; 3]> {
    if lua_type(L, idx) != LUA_TTABLE {
        return None;
    }
    Some([
        table_number(L, idx, "x").unwrap_or(0.0) as f32,
        table_number(L, idx, "y").unwrap_or(0.0) as f32,
        table_number(L, idx, "z").unwrap_or(0.0) as f32,
    ])
}

unsafe fn table_position(L: *mut LuaState, idx: c_int, key: &str) -> Option<[f32; 3]> {
    if field_type(L, idx, key) != LUA_TTABLE {
        return None;
    }
    let key = cstr(key);
    lua_getfield(L, idx, key.as_ptr());
    let x = table_number(L, -1, "x").unwrap_or(0.0) as f32;
    let y = table_number(L, -1, "y").unwrap_or(0.0) as f32;
    let z = table_number(L, -1, "z").unwrap_or(0.0) as f32;
    lua_settop(L, -2);
    Some([x, y, z])
}

/// Convert a shared JSON value into the Lua value expected by `g.storage`.
unsafe fn push_json(L: *mut LuaState, value: &crate::json::Json) {
    use crate::json::Json;
    match value {
        Json::Null => {
            lua_pushboolean(L, 0);
        }
        Json::Bool(boolean) => lua_pushboolean(L, *boolean as c_int),
        Json::Number(number) => lua_pushnumber(L, *number),
        Json::String(text) => {
            lua_pushlstring(L, text.as_ptr() as *const c_char, text.len());
        }
        Json::Array(items) => {
            lua_createtable(L, items.len() as c_int, 0);
            let table = lua_gettop(L);
            for (index, item) in items.iter().enumerate() {
                push_json(L, item);
                lua_rawseti(L, table, index as i64 + 1);
            }
        }
        Json::Object(map) => {
            lua_createtable(L, 0, map.len() as c_int);
            let table = lua_gettop(L);
            for (key, item) in map {
                push_json(L, item);
                lua_setfield(L, table, cstr(key).as_ptr());
            }
        }
    }
}

/// Convert a Lua table/scalar into the shared JSON tree.
unsafe fn lua_json(L: *mut LuaState, idx: c_int) -> crate::json::Json {
    use crate::json::Json;
    match lua_type(L, idx) {
        LUA_TBOOLEAN => Json::Bool(lua_toboolean(L, idx) != 0),
        LUA_TNUMBER => Json::Number(lua_tonumberx(L, idx, ptr::null_mut())),
        LUA_TSTRING => Json::String(value_string(L, idx).unwrap_or_default()),
        LUA_TTABLE => {
            // `lua_next` needs a stable index: pushing the first key would
            // otherwise turn a relative `idx` into the key itself.
            let table = lua_absindex(L, idx);
            let mut array: Vec<(i64, Json)> = Vec::new();
            let mut object = std::collections::BTreeMap::new();
            lua_pushnil(L);
            while lua_next(L, table) != 0 {
                let value = lua_json(L, -1);
                if lua_type(L, -2) == LUA_TNUMBER {
                    array.push((lua_tointegerx(L, -2, ptr::null_mut()), value));
                } else if let Some(key) = value_string(L, -2) {
                    object.insert(key, value);
                }
                lua_settop(L, -2); // pop value, leave key for lua_next
            }
            if object.is_empty() {
                array.sort_by_key(|&(index, _)| index);
                Json::Array(array.into_iter().map(|(_, value)| value).collect())
            } else {
                Json::Object(object)
            }
        }
        _ => Json::Null,
    }
}

unsafe fn push_vec3(L: *mut LuaState, values: [f32; 3]) {
    lua_createtable(L, 3, 0);
    set_number(L, "x", values[0] as f64);
    set_number(L, "y", values[1] as f64);
    set_number(L, "z", values[2] as f64);
}

unsafe fn push_entity(L: *mut LuaState, entity: &crate::entities::Entity) {
    lua_createtable(L, 0, 10);
    let table = lua_gettop(L);
    set_number(L, "id", entity.id as f64);
    set_string(L, "type", &entity.kind);
    set_string(L, "name", &entity.name);
    set_number(L, "health", entity.health as f64);
    set_bool(L, "visible", entity.visible);
    push_vec3(L, entity.position);
    lua_setfield(L, table, cstr("position").as_ptr());
    push_vec3(L, entity.rotation);
    lua_setfield(L, table, cstr("rotation").as_ptr());
    push_vec3(L, entity.scale);
    lua_setfield(L, table, cstr("scale").as_ptr());
    push_json(L, &entity.options);
    lua_setfield(L, table, cstr("options").as_ptr());
}

unsafe fn local_player_name() -> String {
    crate::network::current_target()
        .map(|session| session.username)
        .or_else(|| crate::settings::get("player_name").and_then(|value| value.as_str().map(str::to_owned)))
        .filter(|name| !name.is_empty())
        .unwrap_or_else(|| "Steve".to_owned())
}

unsafe fn push_player(
    L: *mut LuaState,
    id: &str,
    name: &str,
    entity_id: Option<i64>,
    position: Option<[f32; 3]>,
) {
    lua_createtable(L, 0, 8);
    let table = lua_gettop(L);
    set_string(L, "id", id);
    set_string(L, "name", name);
    if let Some(entity_id) = entity_id {
        set_number(L, "entity_id", entity_id as f64);
    }
    set_number(L, "health", 20.0);
    set_number(L, "max_health", 20.0);
    set_number(L, "food", 20.0);
    set_bool(L, "creative", false);
    push_vec3(L, position.unwrap_or([0.0, 0.0, 0.0]));
    lua_setfield(L, table, cstr("position").as_ptr());
}

unsafe fn player_position(entity_id: Option<i64>) -> Option<[f32; 3]> {
    if entity_id.is_none() {
        return crate::network::local_position().map(|(x, y, z, _, _)| [x as f32, y as f32, z as f32]);
    }
    crate::network::remote_entities()
        .into_iter()
        .find(|entity| Some(entity.id) == entity_id)
        .map(|entity| [entity.x as f32, entity.y as f32, entity.z as f32])
}

unsafe fn make_settings_handle(L: *mut LuaState, id: &str, name: &str, value: &crate::json::Json) {
    make_handle(L);
    let handle = lua_gettop(L);
    set_string(L, "id", id);
    set_string(L, "name", name);
    push_json(L, value);
    lua_setfield(L, handle, cstr("value").as_ptr());
    let get = cstr("getValue");
    lua_pushcclosure(L, Some(settings_get_value), 0);
    lua_setfield(L, handle, get.as_ptr());
    let set = cstr("setValue");
    lua_pushcclosure(L, Some(settings_set_value), 0);
    lua_setfield(L, handle, set.as_ptr());
}

unsafe extern "C" fn settings_get_value(L: *mut LuaState) -> c_int {
    lua_getfield(L, 1, cstr("value").as_ptr());
    1
}

unsafe extern "C" fn settings_set_value(L: *mut LuaState) -> c_int {
    let id = table_string(L, 1, "id").unwrap_or_default();
    if !id.is_empty() {
        let value = lua_json(L, 2);
        crate::settings::set(&crate::settings::setting_id(&id), value.clone());
        push_json(L, &value);
        lua_setfield(L, 1, cstr("value").as_ptr());
    }
    lua_pushvalue(L, 1);
    1
}

unsafe fn lua_block_position(L: *mut LuaState, idx: c_int) -> Option<(i32, i32, i32)> {
    if lua_type(L, idx) != LUA_TTABLE {
        return None;
    }
    Some((
        table_number(L, idx, "x").unwrap_or(0.0).floor() as i32,
        table_number(L, idx, "y").unwrap_or(0.0).floor() as i32,
        table_number(L, idx, "z").unwrap_or(0.0).floor() as i32,
    ))
}

fn lock_world() -> std::sync::MutexGuard<'static, crate::save::WorldChunk> {
    crate::save::world()
        .lock()
        .unwrap_or_else(|poisoned| poisoned.into_inner())
}

/// `handle:anything()` returns the handle itself, which keeps chained Lua
/// builders working before the real widget/timer implementations are wired.
unsafe extern "C" fn universal_method(L: *mut LuaState) -> c_int {
    lua_pushvalue(L, 1);
    1
}

unsafe extern "C" fn universal_index(L: *mut LuaState) -> c_int {
    lua_pushcclosure(L, Some(universal_method), 0);
    1
}

unsafe fn make_handle(L: *mut LuaState) {
    lua_createtable(L, 0, 0); // handle
    lua_createtable(L, 0, 0); // metatable
    let index = cstr("__index");
    lua_pushcclosure(L, Some(universal_index), 0);
    lua_setfield(L, -2, index.as_ptr());
    lua_setmetatable(L, -2);
}

unsafe fn push_text(L: *mut LuaState, value: &str) {
    lua_pushlstring(L, value.as_ptr() as *const c_char, value.len());
}

/// Mutable handle returned by `g.ui.button`/`g.ui.gameButton`. The methods
/// mirror the fluent setters used by `pocketmine.ui`; unknown methods simply
/// return the handle so chained Lua builders keep working.
unsafe extern "C" fn button_handle_method(L: *mut LuaState) -> c_int {
    use crate::json::Json;

    let method = value_string(L, UPVALUE_1).unwrap_or_default();
    let id = table_string(L, 1, "id").unwrap_or_default();
    let mut patch = std::collections::BTreeMap::new();
    match method.as_str() {
        "setVisible" | "setEnabled" => {
            let key = if method == "setVisible" { "visible" } else { "enabled" };
            patch.insert(key.to_owned(), Json::Bool(lua_toboolean(L, 2) != 0));
        }
        "setLabel" => {
            patch.insert("text".to_owned(), Json::String(value_string(L, 2).unwrap_or_default()));
        }
        "setTexture" => {
            patch.insert("texture".to_owned(), Json::String(value_string(L, 2).unwrap_or_default()));
        }
        "setPressedTexture" => {
            patch.insert("pressed_texture".to_owned(), Json::String(value_string(L, 2).unwrap_or_default()));
        }
        "setStyle" => {
            patch.insert("style".to_owned(), Json::String(value_string(L, 2).unwrap_or_default()));
        }
        "setFontSize" => {
            patch.insert("font_size".to_owned(), Json::Number(lua_tonumberx(L, 2, ptr::null_mut())));
        }
        "setPosition" => {
            patch.insert("x".to_owned(), Json::Number(lua_tonumberx(L, 2, ptr::null_mut())));
            patch.insert("y".to_owned(), Json::Number(lua_tonumberx(L, 3, ptr::null_mut())));
        }
        "setSize" => {
            patch.insert("width".to_owned(), Json::Number(lua_tonumberx(L, 2, ptr::null_mut())));
            patch.insert("height".to_owned(), Json::Number(lua_tonumberx(L, 3, ptr::null_mut())));
        }
        _ => {}
    }
    if !patch.is_empty() {
        crate::widgets::update_hud_widget(&id, &Json::Object(patch));
    }
    lua_pushvalue(L, 1);
    1
}

unsafe fn make_button_handle(L: *mut LuaState, id: &str) {
    lua_createtable(L, 0, 0);
    let handle = lua_gettop(L);
    set_string(L, "id", id);
    for method in [
        "setVisible", "setEnabled", "setLabel", "setTexture", "setPressedTexture",
        "setStyle", "setFontSize", "setPosition", "setSize",
    ] {
        let name = cstr(method);
        lua_pushlstring(L, name.as_ptr(), method.len());
        lua_pushcclosure(L, Some(button_handle_method), 1);
        lua_setfield(L, handle, name.as_ptr());
    }
}

fn is_boolean(name: &str) -> bool {
    name.starts_with("is")
        || name.starts_with("has")
        || name.starts_with("can")
        || name.ends_with("exists")
        || matches!(name, "resources.exists" | "world.canSeeSky")
}

fn is_number(name: &str) -> bool {
    matches!(
        name,
        "player.getExp"
            | "player.getLevel"
            | "world.getTime"
            | "world.getBiomeId"
            | "world.getBlock"
            | "world.getLight"
            | "fonts.codepoint"
    ) || name.ends_with("getState")
}

fn is_string(name: &str) -> bool {
    matches!(name, "resources.readText" | "world.getSignText")
}

fn is_handle(name: &str) -> bool {
    matches!(
        name,
        "events.on"
            | "timers.after"
            | "timers.every"
            | "camera.openSession"
            | "ui.button"
            | "ui.gameButton"
            | "hud.widget"
            | "windows.register"
            | "containers.open"
            | "entities.attachCamera"
            | "entities.detachCamera"
    ) || name.ends_with("Session")
}

unsafe extern "C" fn dispatch(L: *mut LuaState) -> c_int {
    let raw = lua_tolstring(L, UPVALUE_1, ptr::null_mut());
    let full_name = if raw.is_null() {
        ""
    } else {
        CStr::from_ptr(raw).to_str().unwrap_or("")
    };

    match full_name {
        "events.on" => {
            let name = value_string(L, 1).unwrap_or_default();
            crate::events::register_listener(L, &name, 2, 3);
        }
        "lifecycle.onWorldLeave" => {
            crate::events::register_listener(L, "world_leave", 2, 0);
        }
        "lifecycle.onDisable" => {
            crate::events::register_listener(L, "lifecycle_disable", 2, 0);
        }
        "chat.print" => {
            let text = value_string(L, 1).unwrap_or_default();
            crate::chat::print(&text);
            lua_pushboolean(L, 1);
        }
        "chat.send" => {
            let text = value_string(L, 1).unwrap_or_default();
            lua_pushboolean(L, crate::chat::send(&text) as c_int);
        }
        "ui.toast" => {
            let text = value_string(L, 1).unwrap_or_default();
            crate::ui::toast(&text);
            lua_pushboolean(L, 1);
        }
        "storage.get" => {
            let key = value_string(L, 1).unwrap_or_default();
            match crate::settings::get(&key) {
                Some(value) => push_json(L, &value),
                None if lua_type(L, 2) > 0 => lua_pushvalue(L, 2),
                None => lua_createtable(L, 0, 0),
            }
        }
        "storage.set" => {
            let key = value_string(L, 1).unwrap_or_default();
            if !key.is_empty() {
                crate::settings::set(&key, lua_json(L, 2));
                lua_pushboolean(L, 1);
            } else {
                lua_pushboolean(L, 0);
            }
        }
        "settings.toggle" | "settings.text" | "settings.slider" => {
            let id = table_string(L, 1, "id")
                .or_else(|| table_string(L, 1, "name"))
                .unwrap_or_else(|| "setting".to_owned());
            let name = table_string(L, 1, "name").unwrap_or_else(|| id.clone());
            let default = table_string(L, 1, "default")
                .map(crate::json::Json::String)
                .or_else(|| table_bool(L, 1, "default").map(crate::json::Json::Bool))
                .or_else(|| table_number(L, 1, "default").map(crate::json::Json::Number))
                .or_else(|| table_bool(L, 1, "value").map(crate::json::Json::Bool))
                .or_else(|| table_number(L, 1, "value").map(crate::json::Json::Number))
                .unwrap_or_else(|| crate::json::Json::Bool(full_name == "settings.toggle"));
            let key = crate::settings::setting_id(&id);
            let value = crate::settings::get(&key).unwrap_or(default);
            make_settings_handle(L, &id, &name, &value);
        }
        "runtime.info" => {
            lua_createtable(L, 0, 0);
            set_string(L, "id", "megacraft-pe");
            set_string(L, "name", "MegaCraft");
            set_string(L, "version", "0.4.2");
            set_string(L, "edition", "pe");
            set_string(L, "lua_api", "1.6.0");
            set_number(L, "build", 403.0);
            let local_world = crate::save::active_world();
            set_bool(L, "in_world", local_world.is_some() || crate::network::current_target().is_some());
            if let Some(ref id) = local_world {
                set_string(L, "world", id);
            }
            if let Some(seed) = crate::save::metadata()
                .lock()
                .ok()
                .and_then(|meta| meta.get("seed").and_then(crate::json::Json::as_f64))
            {
                set_number(L, "seed", seed);
            }
            if let Some(target) = crate::network::current_target() {
                set_string(L, "target", &target.host);
                set_number(L, "target_port", target.port as f64);
                set_number(L, "java_protocol", target.protocol as f64);
            }
            if let Some(entity_id) = crate::network::entity_id() {
                set_number(L, "entity_id", entity_id as f64);
            }
            if let Some(info) = crate::network::session_info() {
                let phase = match info.phase {
                    crate::network::SessionPhase::Idle => "idle",
                    crate::network::SessionPhase::Connecting => "connecting",
                    crate::network::SessionPhase::Online => "online",
                    crate::network::SessionPhase::Failed => "failed",
                };
                set_string(L, "session_phase", phase);
                if !info.server_id.is_empty() {
                    set_string(L, "session_server", &info.server_id);
                }
                if !info.error.is_empty() {
                    set_string(L, "session_error", &info.error);
                }
            }
            let online = crate::network::session_info()
                .map(|info| info.phase == crate::network::SessionPhase::Online)
                .unwrap_or(false);
            if online {
                set_number(L, "remote_chunks", crate::network::remote_chunk_count() as f64);
                set_number(L, "remote_entities", crate::network::remote_entities().len() as f64);
                if let Some((x, y, z, yaw, pitch)) = crate::network::local_position() {
                    set_number(L, "player_x", x);
                    set_number(L, "player_y", y);
                    set_number(L, "player_z", z);
                    set_number(L, "player_yaw", yaw as f64);
                    set_number(L, "player_pitch", pitch as f64);
                }
            }
            set_number(L, "world_time", crate::save::world_time() as f64);
        }
        "worlds.register" => {
            let previous = crate::save::active_world();
            let was_online = crate::network::current_target().is_some();
            let id = table_string(L, 1, "id")
                .or_else(|| table_string(L, 1, "name"))
                .unwrap_or_else(|| "local_world".to_owned());
            let name = table_string(L, 1, "name").unwrap_or_else(|| id.clone());
            let seed = table_number(L, 1, "seed").unwrap_or(403.0) as i64;
            crate::network::clear_target();
            crate::network::clear_session();
            crate::save::activate_world(&id);
            if let Ok(mut meta) = crate::save::metadata().lock() {
                meta.set("name", crate::json::Json::String(name));
                meta.set("seed", crate::json::Json::Number(seed as f64));
                if let Some(generator) = table_string(L, 1, "generator") {
                    meta.set("generator", crate::json::Json::String(generator));
                }
            }
            if previous.as_deref() != Some(id.as_str()) || was_online {
                let old = previous.unwrap_or_default();
                crate::events::emit(
                    "world_leave",
                    &[
                        ("id", crate::events::Field::from(old.as_str())),
                        ("online", crate::events::Field::Bool(was_online)),
                    ],
                );
            }
            crate::events::emit(
                "world_enter",
                &[
                    ("id", crate::events::Field::from(id.as_str())),
                    ("online", crate::events::Field::Bool(false)),
                ],
            );
            let bytes = id.as_bytes();
            lua_pushlstring(L, bytes.as_ptr() as *const c_char, bytes.len());
        }
        "worlds.enter" => {
            let previous = crate::save::active_world();
            let was_online = crate::network::current_target().is_some();
            if previous.is_some() || was_online {
                let old = previous.unwrap_or_default();
                crate::events::emit(
                    "world_leave",
                    &[
                        ("id", crate::events::Field::from(old.as_str())),
                        ("online", crate::events::Field::Bool(was_online)),
                    ],
                );
            }

            let raw = lua_tolstring(L, 1, ptr::null_mut());
            let mut local_id = None;
            let mut online_id = None;
            if !raw.is_null() {
                if let Ok(address) = CStr::from_ptr(raw).to_str() {
                    match crate::network::parse_address(address) {
                        Ok(session) => {
                            online_id = Some(format!("{}:{}", session.host, session.port));
                            crate::network::set_target(session.clone());
                            crate::network::start_session(&session);
                        }
                        Err(_) => {
                            local_id = Some(address.to_owned());
                            crate::network::clear_target();
                            crate::network::clear_session();
                            crate::save::activate_world(address);
                        }
                    }
                }
            }
            let entered = local_id.clone().or(online_id.clone()).unwrap_or_default();
            crate::events::emit(
                "world_enter",
                &[
                    ("id", crate::events::Field::from(entered.as_str())),
                    ("online", crate::events::Field::Bool(online_id.is_some())),
                ],
            );
            if let Some(id) = local_id {
                let bytes = id.as_bytes();
                lua_pushlstring(L, bytes.as_ptr() as *const c_char, bytes.len());
            } else {
                make_handle(L)
            }
        }
        "audio.register" => {
            let id = table_string(L, 1, "id")
                .or_else(|| table_string(L, 1, "name"))
                .unwrap_or_default();
            let path = table_string(L, 1, "path")
                .or_else(|| table_string(L, 1, "file"))
                .or_else(|| table_string(L, 1, "sound"))
                .unwrap_or_else(|| id.clone());
            let volume = table_number(L, 1, "volume").unwrap_or(1.0) as f32;
            let pitch = table_number(L, 1, "pitch").unwrap_or(1.0) as f32;
            let mut engine = crate::audio::engine()
                .lock()
                .unwrap_or_else(|poisoned| poisoned.into_inner());
            let index = engine.register(&id, &path, volume, pitch);
            let registered = if id.is_empty() { format!("sound_{index}") } else { id };
            let bytes = registered.as_bytes();
            lua_pushlstring(L, bytes.as_ptr() as *const c_char, bytes.len());
        }
        "audio.play" | "audio.stop" => {
            let id = value_string(L, 1).unwrap_or_default();
            let mut options = crate::audio::PlayOptions::new();
            if full_name == "audio.play" && lua_type(L, 2) == LUA_TTABLE {
                options.volume = table_number(L, 2, "volume").unwrap_or(1.0) as f32;
                options.pitch = table_number(L, 2, "pitch").unwrap_or(1.0) as f32;
                options.max_distance = table_number(L, 2, "max_distance").unwrap_or(0.0) as f32;
                options.position = table_position(L, 2, "position");
                options.listener = table_position(L, 2, "listener");
            }
            let mut engine = crate::audio::engine()
                .lock()
                .unwrap_or_else(|poisoned| poisoned.into_inner());
            let ok = if full_name == "audio.play" {
                engine.play(&id, &options)
            } else {
                engine.stop(&id)
            };
            lua_pushboolean(L, ok as c_int);
        }
        "world.getTime" => {
            lua_pushnumber(L, crate::save::world_time() as f64);
        }
        "world.setTime" => {
            let value = lua_tonumberx(L, 1, ptr::null_mut()) as i64;
            crate::save::set_world_time(value);
            lua_pushboolean(L, 1);
        }
        "world.setWeather" => {
            let raining = match lua_type(L, 1) {
                LUA_TSTRING => {
                    let text = value_string(L, 1).unwrap_or_default();
                    text.eq_ignore_ascii_case("rain") || text.eq_ignore_ascii_case("storm")
                }
                _ => lua_toboolean(L, 1) != 0,
            };
            crate::save::set_raining(raining);
            lua_pushboolean(L, 1);
        }
        "world.setEnvironment" => {
            use crate::json::Json;

            let value = lua_json(L, 1);
            let mut time = crate::save::world_time();
            let mut raining = crate::save::is_raining();
            let mut clock_changed = false;
            if let Some(next) = value.get("time").and_then(Json::as_f64) {
                time = next as i64;
                clock_changed = true;
            }
            if let Some(Json::Bool(next)) = value.get("raining") {
                raining = *next;
                clock_changed = true;
            }
            if clock_changed {
                crate::save::set_world_time(time);
                crate::save::set_raining(raining);
            }
            if matches!(value.get("reset"), Some(Json::Bool(true))) {
                crate::lighting::set_override(None);
                lua_pushboolean(L, 1);
            } else {
                let mut env = if clock_changed {
                    crate::lighting::Environment::for_world_time(time, raining)
                } else {
                    crate::lighting::Environment::current()
                };
                let number = |key: &str| -> Option<f64> { value.get(key).and_then(Json::as_f64) };
                let rgb = |key: &str| -> Option<[f32; 3]> {
                    match value.get(key) {
                        Some(Json::Array(items)) if items.len() >= 3 => {
                            let channel = |index: usize| items[index].as_f64().unwrap_or(0.0) as f32;
                            Some([channel(0), channel(1), channel(2)])
                        }
                        _ => None,
                    }
                };
                for (key, slot) in [
                    ("worldDarkness", &mut env.world_darkness),
                    ("rainAmount", &mut env.rain_amount),
                    ("sunset", &mut env.sunset),
                    ("fogStart", &mut env.fog_start),
                    ("fogEnd", &mut env.fog_end),
                ] {
                    if let Some(next) = number(key) {
                        *slot = next as f32;
                    }
                }
                if let Some(next) = rgb("skyTop") { env.sky_top = next; }
                if let Some(next) = rgb("skyBottom") { env.sky_bottom = next; }
                crate::lighting::set_override(Some(env));
                lua_pushboolean(L, 1);
            }
        }
        "world.getDimension" => {
            let online = crate::network::current_target().is_some();
            let local = crate::save::active_world();
            lua_createtable(L, 0, 0);
            set_bool(L, "in_world", online || local.is_some());
            set_bool(L, "online", online);
            set_number(L, "id", 0.0);
            set_string(L, "name", local.as_deref().unwrap_or("overworld"));
            set_string(L, "type", "overworld");
        }
        "world.getBlock" => {
            if let Some((x, y, z)) = lua_block_position(L, 1) {
                // In a live session the server column is authoritative; saved
                // terrain is the fallback for columns we have not received.
                let (id, data) = crate::network::remote_block_parts(x, y, z)
                    .unwrap_or_else(|| lock_world().block_parts(x, y, z));
                lua_createtable(L, 0, 0);
                set_number(L, "id", id as f64);
                set_number(L, "data", data as f64);
                set_bool(L, "loaded", true);
                set_number(L, "x", x as f64);
                set_number(L, "y", y as f64);
                set_number(L, "z", z as f64);
            } else {
                lua_createtable(L, 0, 0);
            }
        }
        "world.getBlockEntity" => {
            let entity = lua_block_position(L, 1)
                .and_then(|(x, y, z)| crate::save::block_entity(x, y, z));
            match entity {
                Some(value) => push_json(L, &crate::save::nbt_to_json(&value)),
                None => lua_createtable(L, 0, 0),
            }
        }
        "world.setBlock" => {
            let mut ok = false;
            if let Some((x, y, z)) = lua_block_position(L, 1) {
                let id = if lua_type(L, 2) == LUA_TTABLE {
                    table_number(L, 2, "id").unwrap_or(0.0)
                } else if lua_type(L, 2) == LUA_TNUMBER {
                    lua_tonumberx(L, 2, ptr::null_mut())
                } else {
                    0.0
                } as u16;
                let damage = if lua_type(L, 3) == LUA_TNUMBER {
                    lua_tonumberx(L, 3, ptr::null_mut()) as u16
                } else {
                    0
                };
                lock_world().set_block_parts(x, y, z, id, damage);
                ok = true;
            }
            lua_pushboolean(L, ok as c_int);
        }
        "world.getLight" | "world.canSeeSky" => {
            let value = lua_block_position(L, 1)
                .map(|(x, y, z)| {
                    crate::network::remote_light(x, y, z)
                        .map(|(sky, _block)| sky)
                        .unwrap_or_else(|| {
                            let world = lock_world();
                            let index = crate::save::block_index(x, y, z);
                            world.sky_light.get(index).copied().unwrap_or(0)
                        })
                })
                .unwrap_or(0);
            if full_name == "world.canSeeSky" {
                lua_pushboolean(L, (value >= 15) as c_int);
            } else {
                lua_pushnumber(L, value as f64);
            }
        }
        "world.getBiomeId" => {
            let id = lua_block_position(L, 1)
                .map(|(x, _, z)| {
                    if let Some(chunk) = crate::network::remote_chunk(x.div_euclid(16), z.div_euclid(16)) {
                        return chunk.biomes[(z.rem_euclid(16) as usize) * 16 + x.rem_euclid(16) as usize];
                    }
                    let world = lock_world();
                    world.biomes[((z & 15) * 16 + (x & 15)) as usize]
                })
                .unwrap_or(0);
            lua_pushnumber(L, id as f64);
        }
        "entities.register" => {
            let id = table_string(L, 1, "id")
                .or_else(|| table_string(L, 1, "type"))
                .or_else(|| table_string(L, 1, "name"))
                .unwrap_or_else(|| "entity".to_owned());
            let registered = crate::entities::register(&id, lua_json(L, 1));
            let bytes = registered.as_bytes();
            lua_pushlstring(L, bytes.as_ptr() as *const c_char, bytes.len());
        }
        "entities.spawn" => {
            let kind = table_string(L, 1, "type")
                .or_else(|| table_string(L, 1, "id"))
                .unwrap_or_default();
            let position = table_position(L, 1, "position")
                .or_else(|| value_position(L, 1))
                .unwrap_or([0.0, 0.0, 0.0]);
            let id = crate::entities::spawn(&kind, position, lua_json(L, 1));
            lua_pushnumber(L, id as f64);
        }
        "entities.get" => {
            let id = lua_tonumberx(L, 1, ptr::null_mut()) as u64;
            match crate::entities::get(id) {
                Some(entity) => push_entity(L, &entity),
                None => lua_pushnil(L),
            }
        }
        "entities.remove" => {
            let id = lua_tonumberx(L, 1, ptr::null_mut()) as u64;
            lua_pushboolean(L, crate::entities::remove(id) as c_int);
        }
        "entities.setPosition" => {
            let id = lua_tonumberx(L, 1, ptr::null_mut()) as u64;
            let position = value_position(L, 2).or_else(|| table_position(L, 2, "position"));
            lua_pushboolean(L, match position {
                Some(position) => crate::entities::set_position(id, position) as c_int,
                None => 0,
            });
        }
        "entities.setRotation" | "entities.setScale" => {
            let id = lua_tonumberx(L, 1, ptr::null_mut()) as u64;
            let value = value_position(L, 2).unwrap_or([0.0, 0.0, 0.0]);
            let ok = if full_name == "entities.setRotation" {
                crate::entities::set_rotation(id, value)
            } else {
                crate::entities::set_scale(id, value)
            };
            lua_pushboolean(L, ok as c_int);
        }
        "entities.setName" => {
            let id = lua_tonumberx(L, 1, ptr::null_mut()) as u64;
            let name = value_string(L, 2).unwrap_or_default();
            lua_pushboolean(L, crate::entities::set_name(id, &name) as c_int);
        }
        "entities.setVisible" => {
            let id = lua_tonumberx(L, 1, ptr::null_mut()) as u64;
            let visible = lua_toboolean(L, 2) != 0;
            lua_pushboolean(L, crate::entities::set_visible(id, visible) as c_int);
        }
        "entities.setPose" | "entities.setMaterial" | "entities.setCollision" => {
            let id = lua_tonumberx(L, 1, ptr::null_mut()) as u64;
            let key = match full_name {
                "entities.setPose" => "pose",
                "entities.setMaterial" => "material",
                _ => "collision",
            };
            lua_pushboolean(L, crate::entities::set_option(id, key, lua_json(L, 2)) as c_int);
        }
        "entities.setUniform" => {
            let id = lua_tonumberx(L, 1, ptr::null_mut()) as u64;
            let name = value_string(L, 2).unwrap_or_default();
            let key = format!("uniform.{name}");
            lua_pushboolean(L, crate::entities::set_option(id, &key, lua_json(L, 3)) as c_int);
        }
        "entities.playAnimation" => {
            let id = lua_tonumberx(L, 1, ptr::null_mut()) as u64;
            let animation = value_string(L, 2).unwrap_or_default();
            lua_pushboolean(L, crate::entities::set_option(id, "animation", crate::json::Json::String(animation)) as c_int);
        }
        "entities.stopAnimation" => {
            let id = lua_tonumberx(L, 1, ptr::null_mut()) as u64;
            lua_pushboolean(L, crate::entities::set_option(id, "animation", crate::json::Json::Null) as c_int);
        }
        "entities.attachCamera" | "entities.detachCamera" => {
            let id = lua_tonumberx(L, 1, ptr::null_mut()) as u64;
            let attached = full_name == "entities.attachCamera";
            let options = if attached { lua_json(L, 2) } else { crate::json::Json::Null };
            lua_pushboolean(L, crate::entities::set_option(id, "camera", options) as c_int);
        }
        "entities.damage" => {
            let id = lua_tonumberx(L, 1, ptr::null_mut()) as u64;
            let amount = lua_tonumberx(L, 2, ptr::null_mut()) as f32;
            lua_pushnumber(L, crate::entities::damage(id, amount).unwrap_or(-1.0) as f64);
        }
        "world.spawnMob" => {
            let kind = value_string(L, 1)
                .or_else(|| table_string(L, 1, "type"))
                .unwrap_or_default();
            let position = value_position(L, 2).unwrap_or([0.0, 0.0, 0.0]);
            let id = crate::entities::spawn(&kind, position, lua_json(L, 3));
            lua_pushnumber(L, id as f64);
        }
        "world.dropItem" => {
            let position = value_position(L, 1).unwrap_or([0.0, 0.0, 0.0]);
            let id = crate::entities::spawn("item", position, lua_json(L, 2));
            lua_pushnumber(L, id as f64);
        }
        "world.getEntities" => {
            lua_createtable(L, 0, 0);
            let table = lua_gettop(L);
            for (index, entity) in crate::entities::all().iter().enumerate() {
                push_entity(L, entity);
                lua_rawseti(L, table, index as i64 + 1);
            }
        }
        "resources.readJson" | "effects.get" | "inventory.getEnchantments" => {
            lua_createtable(L, 0, 0);
        }
        "ui.button" | "ui.gameButton" => {
            let mut value = lua_json(L, 1);
            if let crate::json::Json::Object(ref mut map) = value {
                map.insert(
                    "type".to_owned(),
                    crate::json::Json::String("button".to_owned()),
                );
            }
            let id = crate::widgets::register_hud_widget(&value);
            let base = lua_gettop(L);
            let on_press = cstr("onPress");
            lua_getfield(L, 1, on_press.as_ptr());
            if lua_type(L, -1) == LUA_TFUNCTION {
                crate::events::register_listener(
                    L,
                    &format!("ui_button_press.{id}"),
                    -1,
                    0,
                );
            }
            lua_settop(L, base);
            make_button_handle(L, &id);
        }
        "hud.widget" => {
            let id = crate::widgets::register_hud_widget(&lua_json(L, 1));
            push_text(L, &id);
        }
        "hud.updateWidget" => {
            let id = value_string(L, 1).unwrap_or_default();
            lua_pushboolean(L, crate::widgets::update_hud_widget(&id, &lua_json(L, 2)) as c_int);
        }
        "hud.removeWidget" => {
            let id = value_string(L, 1).unwrap_or_default();
            lua_pushboolean(L, crate::widgets::remove_hud_widget(&id) as c_int);
        }
        "windows.register" => {
            let id = crate::widgets::register_window(&lua_json(L, 1));
            push_text(L, &id);
        }
        "windows.update" => {
            let id = value_string(L, 1).unwrap_or_default();
            lua_pushboolean(L, crate::widgets::update_window(&id, &lua_json(L, 2)) as c_int);
        }
        "containers.register" => {
            let id = crate::widgets::register_container(&lua_json(L, 1));
            push_text(L, &id);
        }
        "containers.open" => {
            let id = value_string(L, 1).unwrap_or_default();
            lua_pushboolean(L, crate::widgets::open_container(&id) as c_int);
        }
        "containers.close" => {
            let id = value_string(L, 1).unwrap_or_default();
            let closed = crate::widgets::close_container(&id);
            if closed {
                crate::events::emit(
                    "container_close",
                    &[("id", crate::events::Field::from(id.as_str()))],
                );
            }
            lua_pushboolean(L, closed as c_int);
        }
        "containers.get" => {
            let id = value_string(L, 1).unwrap_or_default();
            push_json(L, &crate::widgets::container_json(&id));
        }
        "containers.set" => {
            let id = value_string(L, 1).unwrap_or_default();
            let items = match lua_json(L, 2) {
                crate::json::Json::Array(items) => items,
                value => vec![value],
            };
            lua_pushboolean(L, crate::widgets::set_container(&id, &items) as c_int);
        }
        "containers.take" => {
            let id = value_string(L, 1).unwrap_or_default();
            let slot = lua_tonumberx(L, 2, ptr::null_mut()).max(0.0) as usize;
            let count = lua_tonumberx(L, 3, ptr::null_mut()) as i32;
            lua_pushnumber(L, crate::widgets::take_container_item(&id, slot, count) as f64);
        }
        "players.list" => {
            lua_createtable(L, 0, 0);
            let table = lua_gettop(L);
            let local_name = local_player_name();
            push_player(L, "local", &local_name, crate::network::entity_id(), player_position(None));
            lua_rawseti(L, table, 1);
            for (index, (name, entity_id)) in crate::network::online_players().into_iter().enumerate() {
                push_player(
                    L,
                    &format!("remote:{name}"),
                    &name,
                    Some(entity_id),
                    player_position(Some(entity_id)),
                );
                lua_rawseti(L, table, index as i64 + 2);
            }
        }
        "players.get" => {
            let id = value_string(L, 1).unwrap_or_default();
            let local_name = local_player_name();
            if id.is_empty() || id == "local" {
                push_player(L, "local", &local_name, crate::network::entity_id(), player_position(None));
            } else if let Some(name) = id.strip_prefix("remote:") {
                match crate::network::online_players().into_iter().find(|(player, _)| player == name) {
                    Some((name, entity_id)) => push_player(
                        L,
                        &id,
                        &name,
                        Some(entity_id),
                        player_position(Some(entity_id)),
                    ),
                    None => lua_pushnil(L),
                }
            } else if let Some((name, entity_id)) = crate::network::online_players()
                .into_iter()
                .find(|(player, _)| player.eq_ignore_ascii_case(&id))
            {
                push_player(
                    L,
                    &format!("remote:{name}"),
                    &name,
                    Some(entity_id),
                    player_position(Some(entity_id)),
                );
            } else {
                lua_pushnil(L);
            }
        }
        _ if is_handle(full_name) => make_handle(L),
        _ if is_boolean(full_name) => lua_pushboolean(L, 0),
        _ if is_number(full_name) => lua_pushnumber(L, 0.0),
        _ if is_string(full_name) => {
            let empty = cstr("");
            lua_pushlstring(L, empty.as_ptr(), 0);
        }
        _ => lua_createtable(L, 0, 0),
    }
    1
}

/// Install the complete `game` table into the given Lua state.
pub unsafe fn register_game(L: *mut LuaState) {
    lua_createtable(L, 0, GAME_MODULES.len() as c_int); // game
    let game = cstr("game");
    lua_pushvalue(L, -1);
    lua_setglobal(L, game.as_ptr());

    for &module in GAME_MODULES {
        lua_createtable(L, 0, 0); // module table
        let module_name = cstr(module);
        lua_setfield(L, -2, module_name.as_ptr());
    }

    lua_getglobal(L, game.as_ptr()); // game (duplicate, kept at -1)
    for &(module, function) in GAME_FUNCTIONS {
        lua_getfield(L, -1, cstr(module).as_ptr()); // module table
        let full_name = format!("{module}.{function}");
        let name = cstr(&full_name);
        lua_pushlstring(L, name.as_ptr(), full_name.len()); // upvalue
        lua_pushcclosure(L, Some(dispatch), 1);
        lua_setfield(L, -2, cstr(function).as_ptr());
        lua_settop(L, -2); // pop module table, keep game
    }
    lua_settop(L, -1); // pop game
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn generated_surface_covers_all_modules() {
        assert!(GAME_MODULES.len() >= 29);
        assert!(GAME_FUNCTIONS.len() >= 136);
        assert!(GAME_FUNCTIONS.iter().any(|&(m, f)| m == "world" && f == "getDimension"));
    }

    #[test]
    fn lua_storage_settings_and_toast_use_native_state() {
        use crate::lua_vm::LuaVm;

        let vm = LuaVm::new().expect("Lua state");
        vm.exec(
            r#"
            game.storage.set("lua.test.nested", {a = 1, b = {true, "x"}})
            local value = game.storage.get("lua.test.nested")
            assert(value.a == 1 and value.b[1] == true and value.b[2] == "x")
            local handle = game.settings.toggle{id = "lua_probe", name = "Lua probe", default = false}
            assert(handle:getValue() == false)
            handle:setValue(true)
            assert(handle:getValue() == true)
            assert(game.storage.get("settings.lua_probe") == true)
            game.ui.toast("lua toast")
            "#,
        )
        .unwrap();
        assert!(crate::ui::recent().iter().any(|line| line == "lua toast"));
    }

    #[test]
    fn recovered_plugin_commands_consume_chat() {
        use crate::lua_vm::LuaVm;

        let _network_guard = crate::network::NETWORK_TEST_LOCK.lock().unwrap_or_else(|e| e.into_inner());
        let vm = LuaVm::new().expect("Lua state");
        vm.load_api().expect("recovered API loads");
        vm.exec(
            r#"
            local pm = require("pocketmine")
            plugin_probe = pm.PluginBase("command-probe")
            plugin_probe:registerCommand("probe", function(_, args)
                command_args = args
            end)
            "#,
        )
        .unwrap();
        assert!(!crate::chat::send("/probe alpha"));
        vm.exec("assert(command_args[1] == 'alpha')").unwrap();
    }

    #[test]
    fn lua_ui_definitions_drive_native_widgets_and_windows() {
        use crate::lua_vm::LuaVm;

        let _guard = crate::widgets::WIDGET_TEST_LOCK
            .lock()
            .unwrap_or_else(|e| e.into_inner());
        let _world_guard = crate::save::WORLD_TEST_LOCK
            .lock()
            .unwrap_or_else(|e| e.into_inner());
        let _network_guard = crate::network::NETWORK_TEST_LOCK.lock().unwrap_or_else(|e| e.into_inner());
        crate::save::clear_active_world();
        let vm = LuaVm::new().expect("Lua state");
        vm.load_api().expect("recovered API loads");
        vm.exec(
            r#"
            local pm = require("pocketmine")
            ui_probe = pm.PluginBase("ui-probe")
            ui_probe:__megacraft_bootstrap()
            local ui = ui_probe:getUi()
            game.worlds.register{id = "ui_probe_world", name = "UI Probe", seed = 403}
            local label = ui:add(pm.Label("ui_probe_label", "Health"):setPosition(.5, .6))
            assert(label:getText() == "Health")
            local button = ui:addButton(pm.Button("ui_probe_button", "Press"):onClick(function()
                hud_clicked = true
            end))
            assert(button:setVisible(false):isVisible() == false)
            button:setVisible(true)
            local definition = pm.WindowDefinition("ui_probe_window", "Inventory", 220, 140)
            definition:add(pm.Button("ui_probe_ok", "OK"):onClick(function()
                window_clicked = true
            end))
            local window = ui:createWindow(definition)
            assert(window:open() == true and window:isOpen() == true)
            "#,
        )
        .expect("recovered UI API drives native widgets");

        let hud = crate::widgets::hud_snapshot();
        assert!(hud.iter().any(|widget| widget.id == "ui_probe_label" && widget.text == "Health"));
        assert!(hud.iter().any(|widget| widget.id == "ui_probe_button" && widget.visible));
        let snapshot = crate::widgets::open_window_snapshot().expect("open Lua window");
        assert_eq!(snapshot.title, "Inventory");
        assert!(snapshot.elements.iter().any(|widget| widget.id == "ui_probe_ok"));
        let (container, element, value) = crate::widgets::activate_selection().expect("window action");
        assert_eq!(container, "ui_probe_window_instance");
        assert_eq!(element, "ui_probe_ok");
        assert_eq!(value, 1.0);
        crate::events::emit(
            "window_action",
            &[
                ("id", crate::events::Field::from(container.as_str())),
                ("element", crate::events::Field::from(element.as_str())),
                ("value", crate::events::Field::Number(value as f64)),
            ],
        );
        vm.exec("assert(window_clicked == true)").unwrap();

        let button = crate::widgets::activate_hud_button().expect("HUD button");
        assert_eq!(button, "ui_probe_button");
        crate::events::emit(&format!("ui_button_press.{button}"), &[]);
        vm.exec("assert(hud_clicked == true)").unwrap();

        assert!(crate::widgets::close_container(&container));
        assert!(crate::widgets::open_window_snapshot().is_none());
    }

    #[test]
    fn lua_time_and_environment_bindings_reach_renderer_state() {
        use crate::lua_vm::LuaVm;

        let vm = LuaVm::new().expect("Lua state");
        vm.load_api().expect("recovered API loads");
        vm.exec(
            r#"
            game.world.setTime(6000)
            assert(game.world.getTime() == 6000)
            game.world.setWeather(true)
            game.world.setEnvironment{
                worldDarkness = 0.25, rainAmount = 0.5, sunset = 0.75,
                fogStart = 32, fogEnd = 128, skyTop = {0.2, 0.3, 0.4}
            }
            "#,
        )
        .expect("time/weather environment bindings");
        assert!(crate::save::is_raining());
        let env = crate::lighting::Environment::current();
        assert_eq!(env.world_darkness, 0.25);
        assert_eq!(env.rain_amount, 0.5);
        assert_eq!(env.fog_end, 128.0);
        assert_eq!(env.sky_top, [0.2, 0.3, 0.4]);

        vm.exec("game.world.setEnvironment{reset = true}").unwrap();
        let env = crate::lighting::Environment::current();
        // Noon is darkened by rain, which remains active after the override is
        // cleared; the override itself must no longer pin darkness to 0.25.
        assert_eq!(env.world_darkness, 0.58);
        assert_eq!(env.rain_amount, 1.0);
        crate::save::set_raining(false);
        crate::save::set_world_time(1_000);
    }

    #[test]
    fn lua_world_block_entity_reads_saved_nbt() {
        use crate::lua_vm::LuaVm;
        use std::collections::BTreeMap;

        let _world_guard = crate::save::WORLD_TEST_LOCK
            .lock()
            .unwrap_or_else(|e| e.into_inner());
        let _network_guard = crate::network::NETWORK_TEST_LOCK
            .lock()
            .unwrap_or_else(|e| e.into_inner());
        crate::save::clear_block_entities();
        crate::save::set_block_entity(
            4,
            70,
            9,
            crate::save::Nbt::Compound(BTreeMap::from([
                ("id".to_owned(), crate::save::Nbt::String("minecraft:chest".to_owned())),
                ("locked".to_owned(), crate::save::Nbt::Byte(1)),
            ])),
        );
        let vm = LuaVm::new().expect("Lua state");
        vm.load_api().expect("recovered API loads");
        vm.exec(
            r#"
            local entity = game.world.getBlockEntity({x = 4, y = 70, z = 9})
            assert(entity.id == "minecraft:chest")
            assert(entity.locked == 1)
            local missing = game.world.getBlockEntity({x = 0, y = 0, z = 0})
            assert(next(missing) == nil)
            "#,
        )
        .expect("world.getBlockEntity binding");
        crate::save::clear_block_entities();
    }

    #[test]
    fn lua_entity_api_spawns_and_updates_mobs() {
        use crate::lua_vm::LuaVm;

        let _guard = crate::entities::TEST_LOCK.lock().unwrap_or_else(|e| e.into_inner());
        crate::entities::clear();
        let vm = LuaVm::new().expect("Lua state");
        vm.exec(
            r#"
            local id = game.world.spawnMob("pig", {x = 1, y = 64, z = 2}, {health = 10})
            local snapshot = game.entities.get(id)
            assert(snapshot.type == "pig" and snapshot.health == 10)
            assert(snapshot.position.x == 1 and snapshot.position.y == 64)
            assert(game.entities.setPosition(id, {x = 3, y = 4, z = 5}))
            snapshot = game.entities.get(id)
            assert(snapshot.position.x == 3 and snapshot.position.z == 5)
            assert(game.entities.setName(id, "Piggy") and game.entities.setVisible(id, false))
            assert(game.entities.damage(id, 2) == 8)
            local definition = game.entities.register{id = "test_pig", type = "pig"}
            assert(definition == "test_pig")
            assert(#game.world.getEntities() == 1)
            assert(game.entities.remove(id) and game.entities.get(id) == nil)
            "#,
        )
        .unwrap();
        crate::entities::clear();
    }
}
