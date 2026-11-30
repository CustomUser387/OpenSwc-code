//! Native bridge for MegaCraft 0.4.2.
//!
//! The nine exports below are the complete JNI surface used by the recovered
//! Java launcher (`MainActivity`). Bodies are intentionally minimal: the
//! original engine lives in a stripped 9.7 MB `.so` and is being replaced
//! subsystem by subsystem from the pinned upstream sources documented in
//! `docs/ANALYSIS.md`.
//!
//! Build for Android with:
//!   cargo ndk -t arm64-v8a -t armeabi-v7a -o ../android/app/src/main/jniLibs build --release

#![allow(non_snake_case, non_camel_case_types)]

mod audio;
mod chat;
mod entities;
mod events;
mod game_bindings;
mod game_bindings_generated;
mod java_protocol;
mod json;
mod lighting;
mod localization;
mod settings;
mod terrain_render;
mod ui;
mod widgets;
#[cfg(target_os = "android")]
mod renderer;
mod lua_vm;
mod network;
mod player;
mod save;
mod structures;
mod worldgen_bridge;

use std::ffi::c_void;
#[cfg(target_os = "android")]
use std::ffi::c_int;
use std::sync::atomic::{AtomicI32, Ordering};

pub type JNIEnv = *mut c_void;
pub type JClass = *mut c_void;
pub type JObject = *mut c_void;
pub type JString = *mut c_void;
pub type JIntArray = *mut c_void;

pub type jboolean = u8;
pub type jint = i32;
pub type jfloat = f32;

// The lifecycle callbacks are implemented in `native_activity.c`; Rust owns the
// exported symbol so the linker cannot drop the static C archive.
#[cfg(target_os = "android")]
extern "C" {
    fn megacraft_native_activity_on_create(
        activity: *mut c_void,
        saved_state: *mut c_void,
        saved_state_size: usize,
    );
    fn megacraft_set_engine_main(callback: Option<unsafe extern "C" fn() -> c_int>);
    fn megacraft_jstring_utf8(
        env: JNIEnv,
        value: JString,
        out: *mut std::ffi::c_char,
        capacity: usize,
    ) -> usize;
}

#[cfg(target_os = "android")]
#[no_mangle]
pub extern "C" fn ANativeActivity_onCreate(
    activity: *mut c_void,
    saved_state: *mut c_void,
    saved_state_size: usize,
) {
    unsafe {
        // Install the private Rust callback before native_app_glue spawns the
        // thread that reaches raylib's main(). `main` itself lives in hidden
        // C glue, so no extra dynamic symbol is added.
        megacraft_set_engine_main(Some(engine_main));
        megacraft_native_activity_on_create(activity, saved_state, saved_state_size)
    }
}

/// Engine entry point called by the hidden C `main` symbol.
#[cfg(target_os = "android")]
unsafe extern "C" fn engine_main() -> c_int {
    renderer::run()
}

/// Last back-press mode reported by Java. -1 means "no event yet".
static LAST_BACK: AtomicI32 = AtomicI32::new(-1);
/// Last input action reported by Java.
static LAST_INPUT_DONE: AtomicI32 = AtomicI32::new(-1);
/// Queued values consumed once per rendered frame by the native menu.
static PENDING_BACK: AtomicI32 = AtomicI32::new(-1);
static PENDING_INPUT: AtomicI32 = AtomicI32::new(-1);

pub(crate) fn take_back_event() -> Option<i32> {
    match PENDING_BACK.swap(-1, Ordering::SeqCst) {
        -1 => None,
        value => Some(value),
    }
}

pub(crate) fn take_input_done() -> Option<i32> {
    match PENDING_INPUT.swap(-1, Ordering::SeqCst) {
        -1 => None,
        value => Some(value),
    }
}

/// Lua mod API recovered verbatim from the original native image.
/// Splitting these blobs into modules is tracked in `docs/NIGHTLY_LOG.md`.
pub const LUA_API_BASE: &str = include_str!("../lua/api_base.lua");
pub const LUA_API_CONTENT: &str = include_str!("../lua/api_content.lua");
pub const LUA_API_UI: &str = include_str!("../lua/api_ui.lua");
pub const LUA_API_CAMERA: &str = include_str!("../lua/api_camera.lua");
pub const LUA_API_GAMEPLAY: &str = include_str!("../lua/api_gameplay.lua");

// `pub const` values that are never read are discarded by LTO. These `#[used]`
// statics keep the recovered Lua source in the binary so the string table stays
// closer to the original until the Lua VM bridge calls the modules directly.
#[used]
static KEEP_LUA_API_BASE: &[u8] = LUA_API_BASE.as_bytes();
#[used]
static KEEP_LUA_API_CONTENT: &[u8] = LUA_API_CONTENT.as_bytes();
#[used]
static KEEP_LUA_API_UI: &[u8] = LUA_API_UI.as_bytes();
#[used]
static KEEP_LUA_API_CAMERA: &[u8] = LUA_API_CAMERA.as_bytes();
#[used]
static KEEP_LUA_API_GAMEPLAY: &[u8] = LUA_API_GAMEPLAY.as_bytes();

#[no_mangle]
pub extern "C" fn Java_com_lituty_megacraftpe_MainActivity_nativeOnBackPressed(
    _env: JNIEnv,
    _class: JClass,
    mode: jint,
) {
    LAST_BACK.store(mode, Ordering::SeqCst);
    PENDING_BACK.store(mode, Ordering::SeqCst);
}

#[no_mangle]
pub extern "C" fn Java_com_lituty_megacraftpe_MainActivity_nativeOnButtonAudioFocus(
    _env: JNIEnv,
    _class: JClass,
    _focused: jboolean,
    _transient: jboolean,
) {
}

#[no_mangle]
pub extern "C" fn Java_com_lituty_megacraftpe_MainActivity_nativeOnDisplayInfo(
    _env: JNIEnv,
    _class: JClass,
    _width_dp: jfloat,
    _height_dp: jfloat,
    _density: JString,
) {
}

#[no_mangle]
pub extern "C" fn Java_com_lituty_megacraftpe_MainActivity_nativeOnHardwareKeyboard(
    _env: JNIEnv,
    _class: JClass,
    _connected: jboolean,
) {
}

#[no_mangle]
pub extern "C" fn Java_com_lituty_megacraftpe_MainActivity_nativeOnImeGeometry(
    _env: JNIEnv,
    _class: JClass,
    _height: jint,
    _offset: jint,
    _visible: jboolean,
) {
}

#[no_mangle]
pub extern "C" fn Java_com_lituty_megacraftpe_MainActivity_nativeOnInputDone(
    _env: JNIEnv,
    _class: JClass,
    action: jint,
) {
    LAST_INPUT_DONE.store(action, Ordering::SeqCst);
    PENDING_INPUT.store(action, Ordering::SeqCst);
}

#[no_mangle]
pub extern "C" fn Java_com_lituty_megacraftpe_MainActivity_nativeOnSkinPicked(
    _env: JNIEnv,
    _class: JClass,
    _path: JString,
) {
}

#[no_mangle]
pub extern "C" fn Java_com_lituty_megacraftpe_MainActivity_nativeOnSkinPixels(
    _env: JNIEnv,
    _class: JClass,
    _pixels: JIntArray,
    _width: jint,
    _height: jint,
) {
}

#[no_mangle]
pub extern "C" fn Java_com_lituty_megacraftpe_MainActivity_nativeOnTextChanged(
    _env: JNIEnv,
    _class: JClass,
    _text: JString,
    _action: jint,
) {
    #[cfg(target_os = "android")]
    {
        let mut buffer = [0u8; 256];
        let length = unsafe {
            megacraft_jstring_utf8(
                _env,
                _text,
                buffer.as_mut_ptr() as *mut std::ffi::c_char,
                buffer.len(),
            )
        };
        if length > 0 {
            crate::ui::set_text_input(&String::from_utf8_lossy(&buffer[..length]));
        }
    }
}

/// Internal diagnostic: returns -1 when no back event was received.
/// Deliberately not `#[no_mangle]` so the dynamic export table stays exactly
/// the same as the original library (9 JNI methods + ANativeActivity_onCreate).
pub extern "C" fn megacraft_last_back_pressed() -> jint {
    LAST_BACK.load(Ordering::SeqCst)
}
