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
const LUA_TNUMBER: c_int = 3;
const LUA_TSTRING: c_int = 4;
const LUA_TTABLE: c_int = 5;

type LuaState = c_void;

#[link(name = "lua", kind = "static")]
extern "C" {
    fn lua_createtable(L: *mut LuaState, narr: c_int, nrec: c_int);
    fn lua_getfield(L: *mut LuaState, idx: c_int, k: *const c_char) -> c_int;
    fn lua_getglobal(L: *mut LuaState, name: *const c_char) -> c_int;
    fn lua_pushboolean(L: *mut LuaState, b: c_int);
    fn lua_pushcclosure(
        L: *mut LuaState,
        f: Option<unsafe extern "C" fn(*mut LuaState) -> c_int>,
        n: c_int,
    );
    fn lua_pushlstring(L: *mut LuaState, s: *const c_char, len: usize) -> *const c_char;
    fn lua_pushnumber(L: *mut LuaState, n: f64);
    fn lua_pushvalue(L: *mut LuaState, idx: c_int);
    fn lua_setfield(L: *mut LuaState, idx: c_int, k: *const c_char);
    fn lua_setglobal(L: *mut LuaState, name: *const c_char);
    fn lua_setmetatable(L: *mut LuaState, objindex: c_int) -> c_int;
    fn lua_settop(L: *mut LuaState, idx: c_int);
    fn lua_tolstring(L: *mut LuaState, idx: c_int, len: *mut usize) -> *const c_char;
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

fn is_boolean(name: &str) -> bool {
    name.starts_with("is")
        || name.starts_with("has")
        || name.starts_with("can")
        || name.ends_with("exists")
        || matches!(name, "resources.exists" | "world.canSeeSky")
}

fn is_number(name: &str) -> bool {
    name != "runtime.info"
        && (name.contains("getExp")
            || name.contains("getLevel")
            || name.contains("getTime")
            || name.contains("getBiomeId")
            || name.contains("getBlock")
            || name.contains("getLight")
            || name.ends_with("codepoint")
            || name.ends_with("getState"))
}

fn is_string(name: &str) -> bool {
    matches!(name, "resources.readText" | "world.getSignText" | "chat.print")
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
        }
        "worlds.register" => {
            let id = table_string(L, 1, "id")
                .or_else(|| table_string(L, 1, "name"))
                .unwrap_or_else(|| "local_world".to_owned());
            let name = table_string(L, 1, "name").unwrap_or_else(|| id.clone());
            let seed = table_number(L, 1, "seed").unwrap_or(403.0) as i64;
            crate::save::activate_world(&id);
            if let Ok(mut meta) = crate::save::metadata().lock() {
                meta.set("name", crate::json::Json::String(name));
                meta.set("seed", crate::json::Json::Number(seed as f64));
                if let Some(generator) = table_string(L, 1, "generator") {
                    meta.set("generator", crate::json::Json::String(generator));
                }
            }
            let bytes = id.as_bytes();
            lua_pushlstring(L, bytes.as_ptr() as *const c_char, bytes.len());
        }
        "worlds.enter" => {
            let raw = lua_tolstring(L, 1, ptr::null_mut());
            let mut local_id = None;
            if !raw.is_null() {
                if let Ok(address) = CStr::from_ptr(raw).to_str() {
                    if let Ok(session) = crate::network::parse_address(address) {
                        crate::network::set_target(session);
                    } else {
                        local_id = Some(address.to_owned());
                        crate::save::activate_world(address);
                    }
                }
            }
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
                let (id, data) = lock_world().block_parts(x, y, z);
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
                    let world = lock_world();
                    let index = crate::save::block_index(x, y, z);
                    world.sky_light.get(index).copied().unwrap_or(0)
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
                    let world = lock_world();
                    world.biomes[((z & 15) * 16 + (x & 15)) as usize]
                })
                .unwrap_or(0);
            lua_pushnumber(L, id as f64);
        }
        "storage.get" | "resources.readJson" | "effects.get" | "inventory.getEnchantments" => {
            lua_createtable(L, 0, 0);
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
}
