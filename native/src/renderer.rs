//! raylib-backed renderer, compiled only for Android.
//!
//! raylib 5.5 is vendored with hidden visibility and statically linked, matching
//! the engine backend identified from the original binary (`rlgl`, `rmodels`,
//! `raudio`). This first slice proves the window/event loop and executes the
//! recovered Lua API; world drawing replaces the placeholder rectangles next.

use std::ffi::{c_char, c_int, CString};

#[repr(C)]
#[derive(Clone, Copy)]
struct Color {
    r: u8,
    g: u8,
    b: u8,
    a: u8,
}

#[link(name = "raylib", kind = "static")]
extern "C" {
    fn InitWindow(width: c_int, height: c_int, title: *const c_char);
    fn CloseWindow();
    fn WindowShouldClose() -> c_int;
    fn BeginDrawing();
    fn EndDrawing();
    fn ClearBackground(color: Color);
    fn DrawRectangle(pos_x: c_int, pos_y: c_int, width: c_int, height: c_int, color: Color);
    fn DrawText(text: *const c_char, pos_x: c_int, pos_y: c_int, font_size: c_int, color: Color);
    fn GetScreenWidth() -> c_int;
    fn GetScreenHeight() -> c_int;
    fn SetTargetFPS(fps: c_int);
}

/// Application entry point called by raylib's `android_main`.
pub fn run() -> c_int {
    unsafe {
        let title = CString::new("MegaCraft 0.4.2").expect("title");
        InitWindow(0, 0, title.as_ptr());
        SetTargetFPS(60);
        crate::audio::init_for_android();

        let api_version = match crate::lua_vm::LuaVm::new() {
            Ok(vm) => vm.load_api().unwrap_or_else(|_| "unavailable".to_owned()),
            Err(_) => "unavailable".to_owned(),
        };

        let mut frame: u64 = 0;
        while WindowShouldClose() == 0 {
            let width = GetScreenWidth();
            let height = GetScreenHeight();
            BeginDrawing();
            ClearBackground(Color { r: 120, g: 170, b: 220, a: 255 });
            DrawRectangle(0, height / 2, width, height / 2, Color { r: 90, g: 130, b: 70, a: 255 });
            let status = CString::new(format!(
                "MegaCraft 0.4.2  Lua API {api_version}  frame {frame}"
            ))
            .expect("status text");
            DrawText(status.as_ptr(), 12, 12, 16, Color { r: 255, g: 255, b: 255, a: 255 });
            EndDrawing();
            frame += 1;
        }
        crate::audio::close_for_android();
        CloseWindow();
    }
    0
}
