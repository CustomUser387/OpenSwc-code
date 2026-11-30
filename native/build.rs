use std::env;
use std::fs;
use std::path::Path;

fn main() {
    println!("cargo:rerun-if-changed=src/native_activity.c");
    println!("cargo:rerun-if-changed=src/audio_bridge.c");
    println!("cargo:rerun-if-changed=vendor/lua");
    println!("cargo:rerun-if-changed=vendor/raylib");
    println!("cargo:rerun-if-env-changed=CARGO_CFG_TARGET_OS");

    // Lua 5.4.9, vendored verbatim. Everything is compiled with hidden
    // visibility so the original ten-symbol dynamic export table is preserved;
    // Rust calls the library internally through static linking.
    let mut lua = cc::Build::new();
    lua.include("vendor/lua");
    lua.flag_if_supported("-fvisibility=hidden");
    for entry in fs::read_dir("vendor/lua").expect("vendor/lua missing") {
        let path = entry.expect("bad vendor/lua entry").path();
        if path.extension().and_then(|s| s.to_str()) != Some("c") {
            continue;
        }
        let name = path.file_name().and_then(|s| s.to_str()).unwrap_or("");
        if name == "lua.c" || name == "luac.c" || name == "ltests.c" {
            continue;
        }
        lua.file(&path);
    }
    lua.compile("lua");

    if env::var("CARGO_CFG_TARGET_OS").as_deref() != Ok("android") {
        return;
    }

    // Android: native_app_glue drives the ANativeActivity lifecycle and calls
    // raylib's android_main, which in turn calls the Rust `main` entry point.
    // The glue's own export is renamed so Rust keeps the single
    // ANativeActivity_onCreate symbol required by the original APK.
    let ndk = env::var("ANDROID_NDK_HOME")
        .or_else(|_| env::var("NDK_HOME"))
        .expect("ANDROID_NDK_HOME or NDK_HOME must be set for Android builds");
    let glue_dir = Path::new(&ndk).join("sources/android/native_app_glue");
    cc::Build::new()
        .include(&glue_dir)
        .define("ANativeActivity_onCreate", "megacraft_glue_onCreate")
        .flag_if_supported("-fvisibility=hidden")
        .file(glue_dir.join("android_native_app_glue.c"))
        .compile("megacraft_app_glue");

    // raylib 5.5: rcore.c includes the Android platform backend, which provides
    // android_main and expects the application to define main(). Hidden
    // visibility keeps all raylib functions out of the dynamic export table.
    let raylib_src = Path::new("vendor/raylib/src");
    let mut raylib = cc::Build::new();
    raylib
        .include(raylib_src)
        .include(raylib_src.join("platforms"))
        .include(&glue_dir)
        // Do NOT add src/external as an include directory: rcore.c includes
        // <dirent.h>, and the vendored Win32 copy would shadow the Android one.
        .define("PLATFORM_ANDROID", None)
        .define("GRAPHICS_API_OPENGL_ES2", None)
        .flag_if_supported("-fvisibility=hidden");
    for name in [
        "raudio.c",
        "rcore.c",
        "rmodels.c",
        "rshapes.c",
        "rtext.c",
        "rtextures.c",
        "utils.c",
    ] {
        raylib.file(raylib_src.join(name));
    }
    // The audio C bridge is part of the same hidden archive: it calls raudio
    // directly and Rust calls it through `native/src/audio.rs`.
    raylib.file("src/audio_bridge.c");
    raylib.compile("raylib");

    for library in ["EGL", "GLESv2", "OpenSLES", "android", "log", "atomic"] {
        println!("cargo:rustc-link-lib={library}");
    }

    cc::Build::new()
        .include(&glue_dir)
        .include(Path::new(&ndk).join("sysroot/usr/include"))
        .flag_if_supported("-fvisibility=hidden")
        .file("src/native_activity.c")
        .compile("native_activity");
}
