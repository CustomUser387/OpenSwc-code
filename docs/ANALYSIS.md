# Analysis of MegaCraft 0.4.2 (build403)

## APK structure

```
AndroidManifest.xml          3 324 B
resources.arsc               2 728 B
classes.dex                157 052 B
lib/arm64-v8a/libmegacraftpe.so    9 780 904 B
lib/armeabi-v7a/libmegacraftpe.so  7 394 952 B
assets/                    1 336 entries (PNG, OGG, WAV, shaders, fonts, licenses)
res/                          17 entries
META-INF/                      3 entries (APK signature)
```

Total 1 361 entries. After extraction of assets/res/lib/dex/manifest: 1 358 files, 28 380 377 bytes,
hashed in `original/manifest.json`.

## Java layer

- Package: `com.lituty.megacraftpe`
- `MainActivity` plus roughly 100 classes with single-character names (`A`..`Z`, `a`..`z`,
  `A0`..`Z0`, `a0`..`z0`) — classic R8/ProGuard single-letter dictionary.
- Uses `NativeActivity`, `SurfaceHolder`, `InputManager`, `InputMethodManager`, `MediaStore`,
  `WifiManager.MulticastLock`, `Vibrator`, `DisplayManager` — i.e. the Java side is a platform
  bridge (input, IME, display, files, vibrator, LAN), not the game logic.
- No `kotlin` metadata; plain Java bytecode.

## Native layer

`libmegacraftpe.so` is stripped. Markers found in the ARM64 image:

| Marker | Count | Meaning |
|---|---|---|
| `Java_com_lituty_megacraftpe_MainActivity_nativeOn*` | 9 | JNI callbacks from Java |
| `MegaCraft` | 55 | own strings / version info |
| `horizon` | 39 | Horizon-derived code paths |
| `RUST` | 3 | Rust provenance |
| `lua_` | 7 | embedded Lua runtime |
| `glDrawArrays` | 4 | GLES rendering |
| `libc++` | 1 | native C++ runtime |

Exported JNI symbols recovered from strings:

```
Java_com_lituty_megacraftpe_MainActivity_nativeOnBackPressed
Java_com_lituty_megacraftpe_MainActivity_nativeOnButtonAudioFocus
Java_com_lituty_megacraftpe_MainActivity_nativeOnDisplayInfo
Java_com_lituty_megacraftpe_MainActivity_nativeOnHardwareKeyboard
Java_com_lituty_megacraftpe_MainActivity_nativeOnImeGeometry
Java_com_lituty_megacraftpe_MainActivity_nativeOnInputDone
Java_com_lituty_megacraftpe_MainActivity_nativeOnSkinPicked
Java_com_lituty_megacraftpe_MainActivity_nativeOnSkinPixels
Java_com_lituty_megacraftpe_MainActivity_nativeOnTextChanged
```

IDA 9.2 Pro + Hex-Rays is the right tool for this layer, but a 9.7 MB stripped image cannot
be turned into a complete compiling source tree by decompilation alone. The strategy is to
recover upstream sources (below) and re-implement the glue, not to decompile the whole library.

## Embedded Lua

Five large printable runs contain **plain Lua source** (~1 180 lines). They are the
PocketMine-style mod API, not the core game:

| Blob offset | Lines | Section comment |
|---|---|---|
| `0x1d961e` | 361 | base API (`Block`, `Item`, `Player`, `TextFormat`, `Vector3`) |
| `0x1ded35` | 277 | "Object-oriented content API. Extends the base API; never installs a render loop." |
| `0x1eeb43` | 176 | "Small declarative builders; native widgets/windows handle drawing and gestures." |
| `0x1f1fa3` | 92 | "Thin readable camera/appearance objects; all paths and model animation run natively." |
| `0x1f37d1` | 275 | "Gameplay adapters for the native MegaCraft API introduced in build 388." |

Defined API surfaces seen: `Block`, `Item`, `Player`, `TextFormat`, `Vector3`, `Color`, `Effect`,
`Font`, `GlyphDefinition`, `Sounds`, `CameraPath`, `Skin`, `WindowDefinition`, `Definition`.

Lua-related paths present in the binary: `main.lua`, `async.lua`, `/mods/`, `/local/mods/`,
`/local/mods/import`, `/local/mods/install`, `/local/mods/prune`,
`community-mods/active.json`, `server-mods/community-mods/runtime/`.

Lua version: 5.4.9.

## Upstream provenance (from `assets/licenses/`)

The APK itself names the upstream projects and **exact pinned commits**:

| Component | Upstream | Pin | License |
|---|---|---|---|
| Classic prefabs (cubesets) | `github.com/cuberite/cuberite` | `7fd3fa5c9345a3f1b949c0988c4849db00a68486` | Apache-2.0 |
| Classic worldgen | `github.com/haunterdev/mc-rs` | `b3430d827639224ccd60210ac14d4be694fa0568` (0.5.0) | GPL-3.0-or-later |
| Fortress / mobs | Horizon (Ludovic Marie) | builds 307, 308, 333 | MIT |
| Classic structures | `github.com/horizon-rust/horizon` | `c9dd1c5d54cbec3b05a2372ad137a4f9c1425d21` | MIT |
| Lua runtime | `lua.org`, Lua 5.4.9 | — | MIT |
| Mob textures | Minecraft Java Edition 1.12.2 client | SHA1 `0f275bc1547d01fa5f56ba34bdc87d981ee12daf` | **Mojang — not open** |

Notes written by the original author and preserved in the APK:

- "MegaCraft changes: a C ABI adapter, bounded base-chunk cache and a deterministic
  four-origin population window. Renderer and network are not copied."
- "The upstream generator excludes map structures; MegaCraft places structures separately."
- "See HORIZON_MOBS_UPSTREAM.txt in the source ZIP."
- "Selection and per-file hashes: VANILLA_MOB_ASSETS_112.json in the source archive."

Those two attribution files are **not** inside the APK — they were in the original source ZIP.
If you still have that ZIP anywhere, it is the single most valuable artifact you can provide.

`haunterdev/mc-rs` is reachable and confirmed GPL-3.0, described as "Minecraft 1.12.2 rebuilt in
Rust (WIP)". `horizon-rust/horizon` currently returns 404 — the repo appears removed or renamed;
a mirror or the original source ZIP is needed.

## Consequences for the license of the rebuilt project

Including the pinned `mc-rs` worldgen code makes the combined work **GPL-3.0-or-later**.
The MIT/Apache parts can coexist with that. The Mojang textures cannot be shipped in an
open-source repository at all.

## Local toolchain status

Installed and verified (2026-11-29): Java 17 (Eclipse Adoptium), Python 3.14,
JADX 1.5.7, apktool 3.0.3, portable Git 2.51.1, Rust 1.100.1 (GNU host +
`aarch64-linux-android` / `armv7-linux-androideabi` targets), cargo-ndk 4.1.2,
MinGW-w64 GCC 16.2, Gradle 8.9, Android SDK platform 35 / build-tools 35.0.0 /
NDK 27.2.12479018 / CMake 3.31.1 / platform-tools (adb 37.0.3).
Everything staged under `C:\Temp\opencode\tools` to keep the Unicode workspace path
away from most tooling; AGP needs `android.overridePathCheck=true` in the project.

The Gradle scaffold and the native stub both build; see `docs/COVERAGE.md`.

## Filesystem and Lua hints from native strings

Printable strings in `libmegacraftpe.so` reveal the on-device layout the engine expects:

```
/mods/                  /local/mods/            /local/mods/import|install|prune
/main.lua               /manifest.json          megacraft.mod.json
/level.json             /player.json            /operators.json
/portals.json           /simulation.json        /sounds.json
/pack_manifest.json     /megacraft-export.json  /textures/
/world-                 /DIM-1                  /DIM1
/.megacraft-write-      /save-all [flush]       /save-on /save-off
/world list             /dimension overworld|nether|end (Java ids 0|-1|1)
```

The Lua API calls native `g.*` functions directly (`g.world.setBlock`,
`g.world.spawnMob`, `g.world.explode`, `g.world.setSignText`, `g.worlds.register`,
`g.worlds.enter`, `g.events.on("world_enter")`, `g.runtime.info`,
`g.textureAnimations.*`). This confirms the Lua layer is an API over a native
engine, not a scripted renderer. Command strings and UI text exist in English,
French, Polish, Spanish and Turkish, so localization is embedded in the `.so`.
Strings also reference HTTP endpoints (`/auth/login`, `/auth/register`,
`/auth/captcha`, `/comments`), indicating an online account/community backend.
