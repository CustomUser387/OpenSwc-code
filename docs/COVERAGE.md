# Recovery coverage

Honest status per subsystem. "Recovered" means source text exists in this repository;
"ported" means it compiles into the replacement build; "stubbed" means only the
interface exists; "missing" means it still lives only inside the original `.so`.

| Subsystem | Source available | Ported | Notes |
|---|---|---|---|
| Android launcher (`MainActivity` + 101 classes) | JADX reference (102 files) + smali | Scaffold | JADX output has ~100 javac errors; parity APK keeps the original DEX |
| Android manifest / resources | Yes (apktool) | Yes | package, permissions, theme, mipmaps reproduced |
| Assets (textures, sounds, shaders, fonts) | Yes (verbatim) | Yes | 1 358 files, SHA-256 manifest; Mojang textures need replacement before publishing |
| Lua mod API | Yes (~1 180 lines) | VM + `g.*` surface | Five modules run in a statically linked Lua 5.4.9 VM; all **136** `g.*` functions found in the sources are generated into `native/src/game_bindings_generated.rs` and registered as shape stubs; `api_base.lua` executes, plugins can be constructed and timer handles cancelled in host tests |
| JNI surface | Yes (9 signatures) | Yes | 10/10 dynamic exports (9 JNI + NativeActivity), no extras, both ABIs |
| NativeActivity entry point | Yes (NDK header) | Yes | Rust-owned `ANativeActivity_onCreate`, C lifecycle shim with no-op callbacks |
| Renderer (GLES) | raylib 5.5 identified from strings | Window loop compiled | `native/vendor/raylib` (zlib) statically linked with hidden visibility; Android `android_main` → Rust engine callback; placeholder sky/ground + Lua status text renders, world mesh pending |
| World generation | Upstream pin vendored | Compiled | `native/vendor/worldgen` (mc-rs b3430d8) is a path dependency; `worldgen_bridge` tests pass for both ABIs; renderer/save consumer pending |
| Structures / prefabs | Upstream pins vendored | Data only | Cuberite 7fd3fa5c prefabs staged in `native/vendor/cuberite`; Horizon c9dd1c5 returns HTTP 404; no loader yet |
| Mobs / gameplay | Upstream pin unavailable | No | Horizon repo deleted/hidden; `HORIZON_MOBS_UPSTREAM.txt` was in the missing ZIP |
| Networking / LAN | RakNet + Java bridge identified | Codecs + address selection | `native/src/network.rs` implements RakNet magic/ping/pong/open-request, Java VarInt/handshake/login (protocols 4/47/340) and Bedrock batch framing; `g.worlds.enter` stores the target; live socket session not yet driven from the render loop |
| Save format | No | No | Not yet investigated |
| Sound system | `raudio`/miniaudio identified | Library linked | raylib `raudio.c` is compiled for Android; `sounds.json` loader and positional playback not written yet |

## Buildability (verified 2026-11-29)

- `cargo ndk -P 24 -t arm64-v8a -t armeabi-v7a ... build --release`: both libraries build.
- `tools/compare_exports.py`: **10/10** dynamic exports match on both ABIs, no extras
  even after linking raylib, Lua and native_app_glue (all compiled hidden).
- Gradle scaffold: `android/app` builds with a clean-room `MainActivity`; the
  JADX reference is intentionally excluded from compilation.
- `tools/rebuild_parity_apk.py`: assembles a signed, runnable APK from original smali
  with replacement native libraries; assets are 1336/1336 byte-identical.
- `tools/check_lua.py`: 5/5 Lua modules parse under Lua 5.4.9.
- `tools/gen_game_bindings.py`: regenerates the exhaustive 29-module / 136-function
  native binding list from `native/lua/api_*.lua`.
- `cargo test --release`: **10/10** host tests pass (Lua VM + generated `g.*` surface,
  RakNet/Java/batch codecs, 2 worldgen tests).

## What would move the needle most

1. Vendor `upstream/mc-rs-b3430d8/crates/worldgen` into the Rust crate — largest available win.
2. Port Cuberite prefabs / Horizon structures once a mirror of the deleted Horizon
   commit is found.
3. Repair the four JADX-broken Java classes by hand, one method at a time, using
   the smali as ground truth.
4. Use IDA 9.2 Hex-Rays on `libmegacraftpe.so` only for the small C ABI adapters
   and lifecycle glue, not for the whole engine.
5. Recover the two missing attribution files from any surviving source archive.
