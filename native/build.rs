use std::env;
use std::fs;

fn main() {
    println!("cargo:rerun-if-changed=src/native_activity.c");
    println!("cargo:rerun-if-changed=vendor/lua");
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

    // The NativeActivity glue needs android/native_activity.h, which is only
    // available when cargo-ndk sets the Android NDK sysroot. Host tests skip it.
    if env::var("CARGO_CFG_TARGET_OS").as_deref() == Ok("android") {
        cc::Build::new()
            .flag_if_supported("-fvisibility=hidden")
            .file("src/native_activity.c")
            .compile("native_activity");
    }
}
