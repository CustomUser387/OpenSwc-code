//! Lua event bus used by the recovered PocketMine-style API.
//!
//! `g.events.on(name, callback, options)` stores callbacks in a private Lua
//! table. Native subsystems call [`emit`] with a small event payload; a
//! callback returning `false` blocks the default engine action (used by chat
//! commands). Listener handles expose `cancel()`.

use std::cell::RefCell;
use std::ffi::{c_char, c_int, c_void, CString};
use std::ptr;

type LuaState = c_void;

const LUA_TBOOLEAN: c_int = 1;
const LUA_TTABLE: c_int = 5;
const LUA_TFUNCTION: c_int = 6;
/// `lua_upvalueindex(1)` with LUAI_MAXSTACK = 1_000_000.
const UPVALUE_1: c_int = -1_001_001;
const LISTENERS: &str = "_MEGACRAFT_EVENT_LISTENERS";

#[link(name = "lua", kind = "static")]
extern "C" {
    fn lua_absindex(L: *mut LuaState, idx: c_int) -> c_int;
    fn lua_gettop(L: *mut LuaState) -> c_int;
    fn lua_settop(L: *mut LuaState, idx: c_int);
    fn lua_createtable(L: *mut LuaState, narr: c_int, nrec: c_int);
    fn lua_getglobal(L: *mut LuaState, name: *const c_char) -> c_int;
    fn lua_getfield(L: *mut LuaState, idx: c_int, k: *const c_char) -> c_int;
    fn lua_setfield(L: *mut LuaState, idx: c_int, k: *const c_char);
    fn lua_setglobal(L: *mut LuaState, name: *const c_char);
    fn lua_pushboolean(L: *mut LuaState, b: c_int);
    fn lua_pushinteger(L: *mut LuaState, n: i64);
    fn lua_pushlstring(L: *mut LuaState, s: *const c_char, len: usize) -> *const c_char;
    fn lua_pushnumber(L: *mut LuaState, n: f64);
    fn lua_pushvalue(L: *mut LuaState, idx: c_int);
    fn lua_pushcclosure(
        L: *mut LuaState,
        f: Option<unsafe extern "C" fn(*mut LuaState) -> c_int>,
        n: c_int,
    );
    fn lua_pcallk(
        L: *mut LuaState,
        nargs: c_int,
        nresults: c_int,
        errfunc: c_int,
        ctx: isize,
        k: *const c_void,
    ) -> c_int;
    fn lua_rawgeti(L: *mut LuaState, idx: c_int, n: i64) -> c_int;
    fn lua_rawlen(L: *mut LuaState, idx: c_int) -> usize;
    fn lua_rawseti(L: *mut LuaState, idx: c_int, n: i64);
    fn lua_toboolean(L: *mut LuaState, idx: c_int) -> c_int;
    // Lua 5.4 exposes lua_tonumber as a macro over lua_tonumberx.
    fn lua_tonumberx(L: *mut LuaState, idx: c_int, isnum: *mut c_int) -> f64;
    fn lua_type(L: *mut LuaState, idx: c_int) -> c_int;
}

fn cstr(text: &str) -> CString {
    CString::new(text).expect("event name contains a NUL byte")
}

thread_local! {
    /// The engine drives Lua on the thread that created the VM; a thread-local
    /// active state keeps concurrent host tests from stealing each other's bus.
    static ACTIVE: RefCell<Option<usize>> = const { RefCell::new(None) };
}

/// Remember the VM that owns the listener table. Only one VM drives the engine.
pub fn register(L: *mut LuaState) {
    ACTIVE.with(|cell| *cell.borrow_mut() = Some(L as usize));
}

pub fn unregister(L: *mut LuaState) {
    ACTIVE.with(|cell| {
        let mut guard = cell.borrow_mut();
        if *guard == Some(L as usize) {
            *guard = None;
        }
    });
}

#[derive(Clone, Debug)]
pub enum Field {
    String(String),
    Number(f64),
    Bool(bool),
}

impl From<&str> for Field {
    fn from(value: &str) -> Self {
        Self::String(value.to_owned())
    }
}

impl From<String> for Field {
    fn from(value: String) -> Self {
        Self::String(value)
    }
}

impl From<f64> for Field {
    fn from(value: f64) -> Self {
        Self::Number(value)
    }
}

impl From<bool> for Field {
    fn from(value: bool) -> Self {
        Self::Bool(value)
    }
}

unsafe fn push_string(L: *mut LuaState, value: &str) {
    lua_pushlstring(L, value.as_ptr() as *const c_char, value.len());
}

unsafe fn ensure_table(L: *mut LuaState) -> c_int {
    let name = cstr(LISTENERS);
    lua_getglobal(L, name.as_ptr());
    if lua_type(L, -1) != LUA_TTABLE {
        lua_settop(L, -2);
        lua_createtable(L, 0, 0);
        lua_pushvalue(L, -1);
        lua_setglobal(L, name.as_ptr());
    }
    lua_gettop(L)
}

unsafe extern "C" fn cancel_listener(L: *mut LuaState) -> c_int {
    let listener = UPVALUE_1; // bound listener record
    if lua_type(L, listener) == LUA_TTABLE {
        let cancelled = cstr("cancelled");
        lua_pushboolean(L, 1);
        lua_setfield(L, listener, cancelled.as_ptr());
        lua_pushboolean(L, 1);
    } else {
        lua_pushboolean(L, 0);
    }
    1
}

/// Register a callback from `g.events.on(name, callback, options)`.
/// Leaves the returned handle on the stack and returns 1.
pub unsafe fn register_listener(
    L: *mut LuaState,
    name: &str,
    callback_index: c_int,
    options_index: c_int,
) -> c_int {
    if lua_type(L, callback_index) != LUA_TFUNCTION {
        lua_createtable(L, 0, 0);
        return 1;
    }
    let callback = lua_absindex(L, callback_index);
    let options = if options_index != 0 && lua_type(L, options_index) == LUA_TTABLE {
        lua_absindex(L, options_index)
    } else {
        0
    };

    let registry = ensure_table(L);
    let name_key = cstr(name);
    lua_getfield(L, registry, name_key.as_ptr());
    if lua_type(L, -1) != LUA_TTABLE {
        lua_settop(L, -2);
        lua_createtable(L, 0, 0);
        lua_pushvalue(L, -1);
        lua_setfield(L, registry, name_key.as_ptr());
    }
    let listeners = lua_gettop(L);
    let priority = if options != 0 {
        lua_getfield(L, options, cstr("priority").as_ptr());
        let value = lua_tonumberx(L, -1, ptr::null_mut());
        lua_settop(L, -2);
        value
    } else {
        0.0
    };

    lua_createtable(L, 0, 5); // listener record
    let listener = lua_gettop(L);
    let key_name = cstr("name");
    let key_fn = cstr("fn");
    let key_cancelled = cstr("cancelled");
    let key_options = cstr("options");
    let key_priority = cstr("priority");
    push_string(L, name);
    lua_setfield(L, listener, key_name.as_ptr());
    lua_pushvalue(L, callback);
    lua_setfield(L, listener, key_fn.as_ptr());
    lua_pushboolean(L, 0);
    lua_setfield(L, listener, key_cancelled.as_ptr());
    if options != 0 {
        lua_pushvalue(L, options);
    } else {
        lua_createtable(L, 0, 0);
    }
    lua_setfield(L, listener, key_options.as_ptr());
    lua_pushnumber(L, priority);
    lua_setfield(L, listener, key_priority.as_ptr());

    // Higher priority runs first; equal priorities keep registration order.
    let count = lua_rawlen(L, listeners) as i64;
    let mut index = count + 1;
    for candidate in 1..=count {
        lua_rawgeti(L, listeners, candidate);
        lua_getfield(L, -1, key_priority.as_ptr());
        let existing = lua_tonumberx(L, -1, ptr::null_mut());
        lua_settop(L, -3);
        if existing < priority {
            index = candidate;
            break;
        }
    }
    for candidate in (index..=count).rev() {
        lua_rawgeti(L, listeners, candidate);
        lua_rawseti(L, listeners, candidate + 1);
    }
    lua_pushvalue(L, listener);
    lua_rawseti(L, listeners, index);

    lua_createtable(L, 0, 4); // handle
    let handle = lua_gettop(L);
    push_string(L, name);
    lua_setfield(L, handle, key_name.as_ptr());
    lua_pushinteger(L, index);
    lua_setfield(L, handle, cstr("id").as_ptr());
    let key_cancel = cstr("cancel");
    lua_pushvalue(L, listener);
    lua_pushcclosure(L, Some(cancel_listener), 1);
    lua_setfield(L, handle, key_cancel.as_ptr());
    lua_settop(L, handle);
    handle
}

unsafe fn push_event(L: *mut LuaState, fields: &[(&str, Field)]) -> c_int {
    lua_createtable(L, 0, fields.len() as c_int);
    let table = lua_gettop(L);
    for &(key, ref value) in fields {
        match value {
            Field::String(text) => push_string(L, text),
            Field::Number(number) => lua_pushnumber(L, *number),
            Field::Bool(boolean) => lua_pushboolean(L, *boolean as c_int),
        }
        lua_setfield(L, table, cstr(key).as_ptr());
    }
    table
}

unsafe fn emit_locked(L: *mut LuaState, name: &str, fields: &[(&str, Field)]) -> bool {
    let registry = ensure_table(L);
    let name_key = cstr(name);
    lua_getfield(L, registry, name_key.as_ptr());
    if lua_type(L, -1) != LUA_TTABLE {
        lua_settop(L, registry - 1);
        return true;
    }
    let listeners = lua_gettop(L);
    let count = lua_rawlen(L, listeners);
    let key_fn = cstr("fn");
    let key_cancelled = cstr("cancelled");
    let mut allowed = true;

    // Snapshot the length so callbacks can register more listeners safely.
    for index in 1..=count as i64 {
        lua_rawgeti(L, listeners, index);
        let listener = lua_gettop(L);
        if lua_type(L, listener) != LUA_TTABLE {
            lua_settop(L, listener - 1);
            continue;
        }
        lua_getfield(L, listener, key_cancelled.as_ptr());
        let cancelled = lua_toboolean(L, -1) != 0;
        lua_settop(L, -2);
        if cancelled {
            lua_settop(L, listener - 1);
            continue;
        }
        lua_getfield(L, listener, key_fn.as_ptr());
        if lua_type(L, -1) == LUA_TFUNCTION {
            push_event(L, fields);
            if lua_pcallk(L, 1, 1, 0, 0, ptr::null()) != 0 {
                // Leave a bad listener registered; report nothing on Android.
                lua_settop(L, listener);
            } else {
                if lua_type(L, -1) == LUA_TBOOLEAN && lua_toboolean(L, -1) == 0 {
                    allowed = false;
                }
                lua_settop(L, listener);
            }
        } else {
            lua_settop(L, listener);
        }
        lua_settop(L, listener - 1);
    }
    lua_settop(L, registry - 1);
    allowed
}

/// Dispatch an event to all live Lua listeners. Returns `false` when a
/// listener explicitly cancelled the engine's default action.
pub fn emit(name: &str, fields: &[(&str, Field)]) -> bool {
    let state = match ACTIVE.with(|cell| *cell.borrow()) {
        Some(state) => state as *mut LuaState,
        None => return true,
    };
    unsafe { emit_locked(state, name, fields) }
}

#[cfg(test)]
mod tests {
    use super::*;
    use crate::lua_vm::LuaVm;

    #[test]
    fn dispatches_and_cancels_listeners() {
        let vm = LuaVm::new().expect("Lua state");
        vm.exec(
            r#"
            seen = {}
            probe_handle = game.events.on("probe", function(e)
                seen[#seen + 1] = e.value
                return false
            end, {priority = 1})
            assert(type(probe_handle.cancel) == "function")
            "#,
        )
        .unwrap();
        assert_eq!(emit("probe", &[("value", Field::Number(7.0))]), false);
        vm.exec("assert(seen[1] == 7 and #seen == 1)").unwrap();
        vm.exec("probe_handle:cancel()").unwrap();
        assert_eq!(emit("probe", &[("value", Field::Number(9.0))]), true);
        vm.exec("assert(#seen == 1)").unwrap();
    }

    #[test]
    fn higher_priority_listeners_run_first() {
        let vm = LuaVm::new().expect("Lua state");
        vm.exec(
            r#"
            order = {}
            game.events.on("priority_probe", function() order[#order + 1] = "low" end, {priority = 1})
            game.events.on("priority_probe", function() order[#order + 1] = "high" end, {priority = 5})
            game.events.on("priority_probe", function() order[#order + 1] = "mid" end, {priority = 3})
            "#,
        )
        .unwrap();
        assert!(emit("priority_probe", &[]));
        vm.exec("assert(table.concat(order, ',') == 'high,mid,low')").unwrap();
    }
}
