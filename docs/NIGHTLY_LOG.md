# Nightly recovery log

## 2026-11-29 — session start

- APK located: `C:\Users\Swc\Documents\MegaCraft_0.4.2.apk`, 19 189 648 bytes.
- Identified as native engine + thin Java launcher, **not Unity**.
- Java layer: `classes.dex` 157 052 B, package `com.lituty.megacraftpe`, ~100 R8-obfuscated classes.
- Native core: `libmegacraftpe.so` (arm64 9 780 904 B, armv7 7 394 952 B), stripped.
- Embedded Lua API recovered: 5 blobs, 1 181 lines, Lua 5.4.9.
- 1 358 files / 28 380 377 bytes extracted to `original/` with SHA-256 manifest.
- Upstream pins identified from in-APK license files (cuberite, mc-rs, Horizon).
- Mojang 1.12.2 mob textures flagged as non-redistributable.
- Toolchain: Java 17, Python 3.14, JADX 1.5.7, Git portable, Rust 1.100.1 installed;
  Android SDK/NDK and MinGW linker still installing.
- Permissions: allow-all written to `opencode.jsonc`.
- Nightly automation created: `0 23 * * *`, target session `ses_dd7baad68ffe1O3ajbbmZvH2gW`.

### Next actions

1. Finish JADX decompile of `classes.dex`.
2. Rename obfuscated classes and build the Gradle module.
3. Split Lua blobs into modules.
4. Fetch pinned upstream sources and implement the JNI bridge.
5. Build and run parity checks.

## 2026-11-29 — first working session (continued)

- JADX CLI decompile finished: 102 Java files in `recovered/java`.
- apktool 3.0.3 decoded manifest, resources and smali into `recovered/apktool`.
- Toolchain complete: Java 17, Gradle 8.9, AGP 8.7.3, Android SDK 35 / NDK 27.2,
  Rust 1.100.1 GNU + android targets, cargo-ndk 4.1.2, MinGW, portable Git.
- Gradle needed `android.overridePathCheck=true` because the workspace path is Cyrillic.
- Gradle initially failed on JADX output: 11 `??` placeholders repaired by
  `tools/repair_java.py`, then ~100 javac errors remained in 4 complex classes.
  Decision: keep JADX output as reference; compile a clean-room launcher scaffold
  instead; add `tools/rebuild_parity_apk.py` for a runnable APK from original smali.
- Rust native stub builds for both ABIs; `tools/compare_exports.py` confirms 9/9
  JNI exports match. Added an `ANativeActivity_onCreate` C shim because the
  original also exports it (first attempt used wrong NDK callback names; fixed).
- Five Lua blobs split into `native/lua/api_*.lua` by `tools/prepare_lua.py`.
- Pinned upstream: `mc-rs` b3430d8 (1.5 MB) and `cuberite` 7fd3fa5c (3.7 MB)
  downloaded to `upstream/`. Horizon c9dd1c5 is confirmed HTTP 404 via web,
  GitHub API, codeload and `git ls-remote` — repo deleted or made private.
- Added `tools/compare_assets.py` and `tools/compare_exports.py` for parity checks.
- Gradle scaffold now builds successfully (`BUILD SUCCESSFUL`, 54s) after removing the
  duplicate `jniLibs` source directory; `app-debug.apk` produced.
- `tools/compare_assets.py --assets-only` on the built APK: **1336/1336 assets
  byte-identical (100%)**.
- Built Lua 5.4.9 `luac` with MinGW; all five `native/lua/api_*.lua` modules pass
  `luac -p` (syntax valid under the original Lua version).
- Vendored pinned `mc-rs` (413 files, 4.8 MB) in `native/vendor/mc-rs`, then extracted
  a self-contained `native/vendor/worldgen` crate (37 files) with literal edition/version.
  Added `megacraft-worldgen` as a path dependency and a `worldgen_bridge` module with
  deterministic chunk tests. Host `cargo test --release` passes.
- Staged Cuberite prefabs (15 files, 0.73 MB) in `native/vendor/cuberite` with LICENSE.
- Export check found the first C-glue build did not export `ANativeActivity_onCreate`
  (the static archive was dropped by the linker). A `#[used]` reference was not enough;
  the C function was renamed to `megacraft_native_activity_on_create` and Rust now owns
  the `#[no_mangle] ANativeActivity_onCreate` export. Final check: **exactly 10 dynamic
  exports** on each ABI (9 JNI + NativeActivity), no extras.
- Compared the nine JNI declarations in `recovered/apktool/smali/.../MainActivity.smali`
  with the clean-room Java scaffold: all descriptors match exactly
  (`(I)V`, `(ZZ)V`, `(FFLjava/lang/String;)V`, `(Z)V`, `(IIZ)V`, `(I)V`,
  `(Ljava/lang/String;)V`, `([III)V`, `(Ljava/lang/String;I)V`).
- First parity-APK build failed because aapt2 cannot open the Cyrillic workspace path.
  `tools/rebuild_parity_apk.py` now stages in `C:\Temp\opencode\megacraft-parity`
  (ASCII only) and produces a signed APK: 1361 entries (same as original),
  1336/1336 assets byte-identical; `classes.dex` differs as expected after smali
  reassembly.
- Added `tools/compare_strings.py` (parity layer 3). Lua source was initially optimized
  away; after `#[used]` retention: arm64 **1326/25 048 (4.6%, was 0.5%)**, armv7
  **1066/29 995 (3.5%, was 0.1%)**. Remaining strings are engine/UI/commands.
- Added `tools/check_lua.py` (5/5 modules parse), `tools/vendor_worldgen.py` and
  `tools/build_all.ps1` for the full reproducible pipeline.
- Added `.gitignore` excluding build outputs and `original/` binary assets while
  keeping `manifest.json`, so Mojang textures are not committed.
- Vendored Lua 5.4.9 (32 C files, 0.84 MB) into `native/vendor/lua`, compiled with
  `-fvisibility=hidden` so the ten-symbol export table is unchanged. Added
  `native/src/lua_vm.rs`: a real Lua state with `package.preload` entries for the
  four extension modules and a minimal `game` table. `api_base.lua` executes and
  reports `API_VERSION = 1.6.0`. Host suite: **3/3 tests pass** (Lua VM + 2 worldgen).
- Full `tools/build_all.ps1` pipeline is green after Lua linking: both `.so` files,
  Gradle APK, 10/10 exports with no extras, 5/5 Lua syntax checks, signed parity APK,
  1336/1336 assets, string metric unchanged (hidden Lua symbols add no exports).

- Analysed native strings for the technical stack: the client uses **raylib/rlgl**
  (renderer), **raudio/miniaudio/OpenSL|ES** (sound), **RakNet + a Java Edition bridge**
  (0.15/1.1.5/1.7.3/1.8.8/1.12.2), **mc-rs** worldgen and **Lua 5.4.9**. Added
  `docs/ENGINE_PLAN.md` with a clean-room priority order (Lua bindings → renderer →
  network → audio → saves → mobs/UI). Assets are never decompiled; only glue and
  protocol constants are inspected.

- P1 complete: added `tools/gen_game_bindings.py`; it generated 29 modules / 136
  functions from the recovered Lua sources into `game_bindings_generated.rs`.
  `native/src/game_bindings.rs` registers every `g.*` call with shape-correct return
  values (tables, booleans, numbers, strings, callable handles with `cancel`).
  The five modules now execute together and a plugin can be constructed in a host
  test. `cargo test --release`: **5/5** pass.

- P2 started: vendored raylib 5.5 (`native/vendor/raylib`, 63 files, 10.7 MB) and
  native_app_glue. `build.rs` compiles both with hidden visibility; the glue's export
  is renamed and the hidden C `main()` calls a private Rust callback, so the export
  table remains exactly 10 symbols on both ABIs. `native/src/renderer.rs` opens an
  Android window, executes the Lua API and draws placeholder sky/ground plus a status
  line. Both `.so` files and host tests (5/5) pass.

- Full `tools/build_all.ps1` after raylib: **green**. Host 5/5, both libraries,
  Gradle, exactly 10/10 exports with no extras, 5/5 Lua syntax, signed parity APK,
  1336/1336 assets. String coverage rose to arm64 **2246/25 048 (7.3%)** and armv7
  **2226/29 995 (5.9%)**.

- P3 started: added `native/src/network.rs` with RakNet magic/unconnected ping/pong,
  open-connection request, connection request, Java VarInt/string/handshake/login
  (protocols 4, 47, 340), Bedrock batch framing/parsing and target-address parsing.
  `g.worlds.enter` now stores the selected server; `g.runtime.info()` reports it.
  Host suite: **10/10** pass.

- P4 started: added `native/src/audio.rs` (minimal JSON parser for `sounds.json`,
  sound registry, `g.audio.register/play/stop`, distance falloff and stereo pan) and
  hidden `native/src/audio_bridge.c` (AssetManager + raudio OGG/WAV loading). The Lua
  API now registers and plays sounds in host tests. `gen_game_bindings.py` learned the
  dynamic `g[kind].register` call sites, so the surface grew to 32 modules / 145
  functions. Host suite: **13/13** pass; both Android libraries build and keep exactly
  10 dynamic exports.

- P5 started: added `native/src/save.rs` with generic NBT, 4 KiB Anvil region
  sectors, zlib/gzip payloads via vendored `miniz_oxide`/`adler2`, generated-chunk
  conversion, `level.json`/`player.json` metadata, and Lua bindings for local
  world registration, block read/write, light/biome queries and world dimension.
  Host suite: **18/18** pass; both Android libraries build with exactly 10 exports.

### Current blockers

1. Horizon source remains unavailable; mobs/structures cannot be ported verbatim.
2. Mojang 1.12.2 textures must not be published.
3. Renderer mesh/shader wiring, mobs, live socket sessions and the remaining Lua
   gameplay bindings still live only in the original `.so`.

### Next actions

1. Replace the stub `game` table with native bindings and route engine events into Lua.
2. Port Cuberite prefabs / Horizon structures once a mirror of the deleted commit is found.
3. Repair the four JADX-broken Java classes from smali, beginning with `MainActivity`.
4. Run the parity checklist on a device/emulator with a fixed world seed.
