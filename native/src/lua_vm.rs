//! Lua 5.4 VM that actually loads the recovered PocketMine-style API.
//!
//! Lua is statically linked from `vendor/lua` with hidden visibility, so no
//! extra dynamic symbols are added to `libmegacraftpe.so`. The five recovered
//! modules are registered in `package.preload`, a minimal `game` table is
//! installed, and `api_base.lua` is executed. Later work will replace the stub
//! `game` table with native engine bindings.

use std::ffi::{c_char, c_int, c_void, CStr, CString};
use std::ptr;

type LuaState = c_void;

#[link(name = "lua", kind = "static")]
extern "C" {
    fn luaL_newstate() -> *mut LuaState;
    fn lua_close(L: *mut LuaState);
    fn luaL_openlibs(L: *mut LuaState);
    fn luaL_loadbufferx(
        L: *mut LuaState,
        buff: *const c_char,
        size: usize,
        name: *const c_char,
        mode: *const c_char,
    ) -> c_int;
    fn lua_settop(L: *mut LuaState, idx: c_int);
    fn lua_pushlstring(L: *mut LuaState, s: *const c_char, len: usize) -> *const c_char;
    fn lua_pushcclosure(
        L: *mut LuaState,
        f: Option<unsafe extern "C" fn(*mut LuaState) -> c_int>,
        n: c_int,
    );
    fn lua_getglobal(L: *mut LuaState, name: *const c_char) -> c_int;
    fn lua_getfield(L: *mut LuaState, idx: c_int, k: *const c_char) -> c_int;
    fn lua_setfield(L: *mut LuaState, idx: c_int, k: *const c_char);
    fn lua_tolstring(L: *mut LuaState, idx: c_int, len: *mut usize) -> *const c_char;
    fn lua_error(L: *mut LuaState) -> c_int;
    fn lua_callk(L: *mut LuaState, nargs: c_int, nresults: c_int, ctx: isize, k: *const c_void);
    fn lua_pcallk(
        L: *mut LuaState,
        nargs: c_int,
        nresults: c_int,
        errfunc: c_int,
        ctx: isize,
        k: *const c_void,
    ) -> c_int;
}

fn cstr(text: &str) -> CString {
    CString::new(text).expect("Lua name contains a NUL byte")
}

unsafe fn take_error(L: *mut LuaState) -> String {
    let ptr = lua_tolstring(L, -1, ptr::null_mut());
    let message = if ptr.is_null() {
        "unknown Lua error".to_owned()
    } else {
        CStr::from_ptr(ptr).to_string_lossy().into_owned()
    };
    lua_settop(L, -2); // pop the error value
    message
}

/// `package.preload` callback for `require("pocketmine.<module>")`.
unsafe extern "C" fn preload_module(L: *mut LuaState) -> c_int {
    let raw = lua_tolstring(L, 1, ptr::null_mut());
    if raw.is_null() {
        return lua_error(L);
    }
    let name = match CStr::from_ptr(raw).to_str() {
        Ok(value) => value,
        Err(_) => return lua_error(L),
    };

    let (source, label) = match name {
        "pocketmine" => (crate::LUA_API_BASE, "api_base.lua"),
        "pocketmine.content" => (crate::LUA_API_CONTENT, "api_content.lua"),
        "pocketmine.ui" => (crate::LUA_API_UI, "api_ui.lua"),
        "pocketmine.camera" => (crate::LUA_API_CAMERA, "api_camera.lua"),
        "pocketmine.gameplay" => (crate::LUA_API_GAMEPLAY, "api_gameplay.lua"),
        _ => {
            let message = format!("no preloaded Lua module: {name}");
            lua_pushlstring(L, message.as_ptr() as *const c_char, message.len());
            return lua_error(L);
        }
    };

    let label = cstr(label);
    if luaL_loadbufferx(
        L,
        source.as_ptr() as *const c_char,
        source.len(),
        label.as_ptr(),
        ptr::null(),
    ) != 0
    {
        return lua_error(L);
    }
    lua_callk(L, 0, 1, 0, ptr::null());
    1
}

/// A live Lua state with the recovered API loaded.
pub struct LuaVm {
    state: *mut LuaState,
}

impl LuaVm {
    pub fn new() -> Result<Self, String> {
        unsafe {
            let state = luaL_newstate();
            if state.is_null() {
                return Err("luaL_newstate failed".to_owned());
            }
            luaL_openlibs(state);

            // Install the full `g.*` surface generated from the recovered Lua
            // sources. Shape stubs let every module load; real engine bindings
            // replace them subsystem by subsystem (docs/ENGINE_PLAN.md).
            crate::game_bindings::register_game(state);
            crate::events::register(state);

            lua_getglobal(state, cstr("package").as_ptr());
            lua_getfield(state, -1, cstr("preload").as_ptr());
            for name in [
                "pocketmine",
                "pocketmine.content",
                "pocketmine.ui",
                "pocketmine.camera",
                "pocketmine.gameplay",
            ] {
                lua_pushcclosure(state, Some(preload_module), 0);
                lua_setfield(state, -2, cstr(name).as_ptr());
            }
            lua_settop(state, -3); // pop package.preload and package

            Ok(Self { state })
        }
    }

    /// Execute the recovered base API. Returns the reported `API_VERSION`.
    pub fn load_api(&self) -> Result<String, String> {
        unsafe {
            let label = cstr("api_base.lua");
            if luaL_loadbufferx(
                self.state,
                crate::LUA_API_BASE.as_ptr() as *const c_char,
                crate::LUA_API_BASE.len(),
                label.as_ptr(),
                ptr::null(),
            ) != 0
            {
                return Err(take_error(self.state));
            }
            if lua_pcallk(self.state, 0, 1, 0, 0, ptr::null()) != 0 {
                return Err(take_error(self.state));
            }

            lua_getfield(self.state, -1, cstr("API_VERSION").as_ptr());
            let ptr = lua_tolstring(self.state, -1, ptr::null_mut());
            let version = if ptr.is_null() {
                String::new()
            } else {
                CStr::from_ptr(ptr).to_string_lossy().into_owned()
            };
            lua_settop(self.state, -3); // pop the field and the returned table
            Ok(version)
        }
    }

    /// Execute an arbitrary chunk in this VM. Used by the tests and later by
    /// the engine when loading mod entry points.
    pub fn exec(&self, code: &str) -> Result<(), String> {
        unsafe {
            let label = cstr("<engine>");
            if luaL_loadbufferx(
                self.state,
                code.as_ptr() as *const c_char,
                code.len(),
                label.as_ptr(),
                ptr::null(),
            ) != 0
            {
                return Err(take_error(self.state));
            }
            if lua_pcallk(self.state, 0, 0, 0, 0, ptr::null()) != 0 {
                return Err(take_error(self.state));
            }
            Ok(())
        }
    }
}

impl Drop for LuaVm {
    fn drop(&mut self) {
        crate::events::unregister(self.state);
        unsafe { lua_close(self.state) }
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn loads_recovered_api_with_lua_54() {
        let vm = LuaVm::new().expect("Lua state");
        assert_eq!(vm.load_api().expect("recovered API loads"), "1.6.0");
    }

    #[test]
    fn full_game_surface_keeps_modules_executable() {
        let _guard = crate::save::WORLD_TEST_LOCK.lock().unwrap_or_else(|e| e.into_inner());
        let _network_guard = crate::network::NETWORK_TEST_LOCK.lock().unwrap_or_else(|e| e.into_inner());
        crate::save::clear_active_world();
        let vm = LuaVm::new().expect("Lua state");
        vm.load_api().expect("recovered API loads");
        vm.exec(
            r#"
            local pm = require("pocketmine")
            local plugin = pm.PluginBase("parity-probe")
            assert(plugin:getServer(), "plugin server missing")
            local handle = game.timers.after(1, function() end)
            assert(handle and handle.cancel, "timer handle missing")
            handle:cancel()
            assert(game.runtime.info().id == "megacraft-pe")
            assert(game.world.getDimension().in_world == false)
            game.worlds.enter("mc.example.net:25565")
            assert(game.runtime.info().java_protocol == 340)
            assert(game.runtime.info().session_phase == "connecting")
            local pm = require("pocketmine")
            assert(type(pm.NetworkStatus)=="table")
            assert(pm.NetworkStatus.connected==false)
            local sound = game.audio.register({id="test_click",path="sound/click.wav",volume=0.5})
            assert(sound == "test_click")
            assert(game.audio.play(sound,{volume=0.75,position={x=4,y=0,z=0}}) == true)
            assert(game.audio.play("sound/step/stone1.wav") == true)
            assert(game.audio.stop(sound) == true)
            local world = game.worlds.register{id="flat_test",name="Flat Test",seed=403,generator="flat"}
            assert(world == "flat_test")
            assert(game.world.getDimension().in_world == true)
            assert(game.runtime.info().world == "flat_test")
            local before = game.world.getBlock({x=0,y=70,z=0})
            assert(before and type(before.id) == "number")
            assert(game.world.setBlock({x=0,y=70,z=0},1,0) == true)
            local edited = game.world.getBlock({x=0,y=70,z=0})
            assert(edited.id == 1 and edited.data == 0)
            assert(type(game.world.getLight({x=0,y=70,z=0})) == "number")
            "#,
        )
        .expect("recovered modules execute with native g.* bindings");
    }
}
