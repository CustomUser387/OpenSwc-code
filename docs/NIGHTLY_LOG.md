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
- Full `tools/build_all.ps1` after P5: **green**. Assets 1336/1336, signed parity
  APK rebuilt, 5/5 Lua modules parse, 10/10 exports per ABI with no extras.
  String coverage: arm64 **2080/25 048 (8.3%)**, armv7 **2023/29 995 (6.7%)**.

### 2026-11-29 — P6 native continuity pass

- Toolchain rechecked: Cargo **1.100.1**, portable Git **2.51.1**, Android SDK with
  NDK `27.2.12479018` present. `upstream/` contains the pinned Cuberite
  (`7fd3fa5c`) and mc-rs (`b3430d8`) snapshots; Horizon `c9dd1c5` still returns
  HTTP 404, so no verbatim mob/structure port is possible.
- `tools/check_lua.py`: **5/5** recovered Lua modules parse under Lua 5.4.9; the
  split modules are `api_base/content/ui/camera/gameplay.lua`.
- Added `native/src/events.rs`: private Lua listener table, priority-ordered
  dispatch, cancel handles, and `false` meaning "consume the default action".
  Native code emits `tick`, `chat_send`, `world_leave`, `world_enter` and
  `lifecycle_disable`.
- Added `native/src/chat.rs`, `native/src/settings.rs`, `native/src/ui.rs`:
  bounded chat log, JSON settings/storage with file persistence on Android,
  and a bounded toast queue rendered by the Android HUD.
- Added `native/src/entities.rs`: minimal stable entity registry behind
  `g.entities.*`, `g.world.spawnMob/dropItem/getEntities`; no original AI/models.
- `native/src/game_bindings.rs` now converts nested Lua tables ↔ JSON safely,
  honours boolean/toggle defaults, and emits world events from `worlds.register`
  and `worlds.enter`. Local worlds clear the previous online target.
- `native/src/renderer.rs` keeps the Lua VM alive for the whole session, emits
  `tick` with the raylib frame time, flushes settings on exit, and draws the last
  chat line and toast. Dynamic export count is unchanged by design.
- Host suite: **34/34** tests pass (was 18/18): added priority/cancel, chat command
  consumption, settings disk round trip, Lua storage/settings/toast bindings and
  a Lua entity spawn/update/remove test. Fixed a Lua-stack bug where a relative
  table index was invalidated by `lua_pushnil` during nested JSON conversion.

### Current blockers

1. Horizon source remains unavailable (pinned GitHub commit is HTTP 404); mob
   models/AI and original structures cannot be ported verbatim.
2. Mojang 1.12.2 textures must not be published from `original/assets`.
3. Full greedy mesh/textures/shader, arbitrary Lua widget/window drawing, mob
   visuals, encrypted login/join and most remaining gameplay bindings still live
   only in the original `.so`. Coarse generated surface cubes and status probes
   are now native, but they are not full protocol/rendering parity.

### Coverage estimate

- Assets/export surface: **100%** (1336/1336 byte-identical assets, 10/10 symbols
  on both ABIs in the verified parity pipeline).
- Lua API name surface: **100%** (145/145 generated calls); native behaviour behind
  that surface is **partial**: event/chat/storage/settings/entity/audio/world/save
  paths are real, other calls remain shape stubs.
- Playable feature coverage: roughly **30–40%** of the original feature set. Low
  string retention (arm64 8.3%, armv7 6.7%) confirms most engine strings are still
  absent; this is not presented as parity.

### Next actions

1. Finish the JADX repair/meaningful renaming pass and verify Gradle Java compilation.
2. Run `tools/build_all.ps1` again after the Java pass and record fresh parity numbers.
3. Wire Cuberite prefab decoration and `save.rs` chunks into a live renderer mesh
   with the shipped shaders/textures.
4. Drive real RakNet/Java sockets from the render loop and add reliable frames.
5. Run the parity checklist on a device/emulator with a fixed world seed.

### 2026-11-29 — P6 live session, menus and surface render

- Extended `native/src/network.rs` from pure codecs to non-blocking status
  sessions: RakNet unconnected ping/pong, Open Connection Request/Reply 1/2 with
  inverted IPv4 address encoding, reliable frame sets, Java 1.12.2 status reads
  and a one-shot `SessionSlot` pump. `g.worlds.enter` now starts a worker probe;
  the render thread publishes `network_status` to Lua and shows host/port/phase.
- Added `native/src/ui.rs` menu stack: Main, Worlds, Multiplayer, Settings and
  World screens; localized labels from the five `.lang` tables; keyboard/JNI
  navigation; locale cycling persisted under `ui_language`; `ui_screen` and
  `ui_action` events. `ui.toast` and chat remain visible in the HUD.
- Extended `native/src/worldgen_bridge.rs` with deterministic world-space
  `SurfaceCube` columns, consumed by `native/src/renderer.rs` through raylib
  `BeginMode3D`/`DrawCube`. This is a real generated surface view, not the old
  flat placeholder, but still a coarse mesher without shipped textures/shaders.
- `lib.rs` keeps the last JNI values for diagnostics and exposes queued
  one-shot event consumers privately, so no dynamic export was added.
- Host suite: **41/41** tests pass (was 38/38); Android `cargo ndk` build succeeds
  for arm64-v8a and armeabi-v7a; `compare_exports.py` still reports 10/10 with
  no missing or extra symbols on both ABIs.

### 2026-11-29 — final P6 verification

- Java repair completed: all **102** derived Java files compile and are included
  in the Gradle source set. A forced
  `--rerun-tasks :app:compileReleaseJavaWithJavac` reports `BUILD SUCCESSFUL`,
  with all nine `nativeOn*` JNI declarations byte-for-byte preserved. The
  repair method, renames and limits are recorded in `docs/JAVA_RECOVERY.md`.
- Full `tools/build_all.ps1` completed successfully: host tests **41/41**, both
  native libraries build, Gradle `assembleDebug` succeeds, exports **10/10** on
  both ABIs with no extras, Lua **5/5**, signed parity APK assembled, assets
  **1336/1336** byte-identical.
- Fresh string check: arm64 **2105/25048 shared (8.4%)**, armv7
  **2063/29995 shared (6.9%)**. This is a tracked coverage metric, not a claim
  of string parity.

### 2026-11-30 — P6 resume: meshed terrain rendering

- Added `native/src/terrain_render.rs`: host-testable culled face meshing for
  mc-rs chunks, block->texture mapping, and atlas UV map. Two new host tests
  cover determinism/non-empty mesh and culling sanity.
- `native/src/renderer.rs` now builds a runtime texture atlas from local
  `original/assets/image/blocks/*.png` (APK assets via raylib `LoadFileData`),
  uploads chunk meshes to GPU, and draws them with `DrawMesh` +
  `LoadMaterialDefault`/diffuse texture (point filter). CPU mesh vectors are
  kept alive with `ManuallyDrop` and freed after GPU-only `UnloadMesh`; no extra
  dynamic exports added.
- Greedy face meshing implemented in `terrain_render.rs` (axis-sweep mask merge),
  reducing quad count. Added custom terrain shader (vertex normal lighting +
  texcoords2-based atlas tiling for merged quads). Shipped `terrain_compat`/
  `render_lights.glsl` not yet fully wired; structure/save decoration now meshed via WorldChunk.
- Full `tools/build_all.ps1` rerun after greedy-mesh+shader change: host tests **44/44**,
  both native libs build, Gradle `assembleDebug` succeeds, exports **10/10** on
  both ABIs with no extras, Lua **5/5**, signed parity APK assembled, assets
  **1336/1336** byte-identical. String coverage remains a tracked metric
  (arm64 2262/25048 shared, 9.0%; armv7 2205/29995 shared, 7.4% in this run).
  Structure/save decoration feeds rendered chunks; custom normal+tiling terrain shader active; streaming 3x3 chunk window. full terrain_compat/render_lights parity pending.
- Added `native/src/player.rs`: host-testable first-person state with WASD/arrow
  movement, sprinting, jumping, gravity, pitch/yaw clamping and deterministic
  ground snapping. Added `WorldGen::surface_height` and a streaming 3x3 chunk
  window that recentres around the player. The World screen now follows the
  player camera; menus keep the original overview camera.
- Full `tools/build_all.ps1` rerun after the player/streaming change: host tests
  **50/50**, native libs build, Gradle `assembleDebug` succeeds, exports **10/10**
  both ABIs, Lua **5/5**, signed APK and assets **1336/1336** byte-identical.
  Strings: arm64 2262/25048 shared (9.0%); armv7 2205/29995 shared (7.4%).

- Added `native/src/lighting.rs` with host-tested daylight, voxel tint and
  sky/fog/sunset/rain parameters. The custom terrain shader now receives
  `worldDarkness`, `rainAmount`, `sunset`, `fogRange`, `skyTop`, `skyBottom`,
  and per-frame `cameraPos`; this is a clean-room subset of the shipped GLSL,
  not full `terrain_compat`/`render_lights.glsl` parity.
- Full `tools/build_all.ps1` rerun after the lighting/shader change: host tests
  **55/55**, native libs build, Gradle `assembleDebug` succeeds, exports **10/10**
  both ABIs, Lua **5/5**, signed APK and assets **1336/1336** byte-identical.
  Strings: arm64 2263/25048 shared (9.0%); armv7 2209/29995 shared (7.4%).

- Extended `native/src/network.rs` with unencrypted Java login/join: handshake
  uses login state 2, Login Start sends the `player_name` setting (default Steve),
  Login Success/disconnect Chat JSON is parsed, encryption requests fail with an
  explicit message, and Join Game completes the session. Added local fake-server
  host tests plus `runtime.info().session_phase` and Lua `pm.NetworkStatus`; the
  Multiplayer connect item now starts a real worker instead of only showing a toast.
- Serialized UI tests with a process-global lock: the screen stack is shared by
  the Android app, so concurrent host tests occasionally raced and failed.
- Full `tools/build_all.ps1` rerun after the network/UI change: host tests
  **59/59**, native libs build, Gradle `assembleDebug` succeeds, exports **10/10**
  both ABIs, Lua **5/5**, signed APK and assets **1336/1336** byte-identical.
  Strings: arm64 2263/25048 shared (9.0%); armv7 2206/29995 shared (7.4%).

- Completed the Bedrock/RakNet offline handshake in `network.rs`: Reply 2
  parsing/GUID check, ACK codecs, Connection Request Accepted, New Incoming
  Connection, protocol-113 Login with clean-room offline chain/client fixtures,
  zlib batch compression via vendored `miniz_oxide`, and Play Status handling.
  A scripted local UDP peer exercises the whole exchange. Signed ES384 chains
  and ECDH/AES-CFB8 encryption are still not implemented and are not faked.
- Full `tools/build_all.ps1` rerun after the Bedrock handshake change: host
  tests **62/62**, native libs build, Gradle `assembleDebug` succeeds, exports
  **10/10** both ABIs, Lua **5/5**, signed APK and assets **1336/1336**
  byte-identical. Strings: arm64 2260/25048 shared (9.0%); armv7 2210/29995
  shared (7.4%).

- Added native storage and rendering for Lua-defined UI in `widgets.rs`,
  `game_bindings.rs` and `renderer.rs`. `g.ui.button/gameButton` now return a
  fluent mutable handle and register `onPress` under `ui_button_press.<id>`;
  `g.hud.widget/updateWidget/removeWidget`, `g.windows.register/update` and
  `g.containers.register/open/close/get/set/take` keep real state. The renderer
  draws visible HUD widgets, the active window and highlight; Up/Down/Enter/
  Escape dispatch `ui_button_press`, `window_action` and `container_close`.
  Touch/pointer input and shipped UI atlases remain unported.
- Full `tools/build_all.ps1` rerun after the Lua widget change: host tests
  **65/65**, both native libs build, Gradle `assembleDebug` succeeds, exports
  **10/10** both ABIs, Lua **5/5**, signed APK and assets **1336/1336**
  byte-identical. Strings: arm64 2262/25048 shared (9.0%); armv7 2215/29995
  shared (7.4%).

### 2026-11-30 — P6 live gameplay sessions and Multiplayer UX

- Replaced one-shot network probes with live Java TCP / Bedrock UDP play loops.
  Both workers keep the socket after login, ACK Bedrock datagrams, pump outbound
  chat from `g.chat.send`, and publish thread-safe `PlayEvent`s. Java Join Game
  (`0x23`), Chat (`0x0F`), Player List (`0x30`) and Disconnect (`0x1A`) plus
  Bedrock Start Game (`0x03`) and Text (`0x09`) decode into Lua events.
- `renderer::pump_network()` drains all queued events on the Lua-owning thread
  and emits `network_status`, `chat_receive`, `player_local`, `player_join`,
  `player_leave` and `network_disconnect`. `g.players.list/get` and
  `Player:getEntityId()` now expose the live local entity id and player names.
- Added a hidden JNI helper (`megacraft_jstring_utf8`, compiled with hidden
  visibility) so `nativeOnTextChanged` actually feeds native UI state. The
  Multiplayer menu now persists addresses under `multiplayer.servers`, accepts
  normalized `host:port` input, and reconnects from a localized server list.
- Added a live loopback fake-server test that completes handshake/login, sends
  an outbound chat line and receives an inbound chat event, plus host tests for
  Join Game/Player List/Start Game/Text codecs and persisted server selection.
  Network/UI/chat tests now share a lock because the session is process-global.
- Full `tools/build_all.ps1` rerun after the live-session/UI change: host tests
  **72/72**, both native libs build, Gradle `assembleDebug` succeeds, exports
  **10/10** both ABIs with no extras, Lua **5/5**, signed APK and assets
  **1336/1336** byte-identical. Strings: arm64 2263/25048 shared (9.0%);
  armv7 2216/29995 shared (7.4%). These are coverage metrics, not parity claims.
- Still not implemented and not faked: signed Bedrock JWT chains, Bedrock
  ECDH/AES-CFB8 encryption, encrypted Java sessions, connected chunk/entity/
  movement packets, original mob visuals and shipped shader parity.

### 2026-11-30 — Java 340 connected-world subset

- Added `native/src/java_protocol.rs` with pure, host-tested codecs for protocol
  340 Chunk Data (`0x20`): primary bit mask, indirect palettes with 4-bit
  minimum, direct global palettes, packed big-endian longs, nested-y block
  ordering, block/sky light nibbles, 256 biomes on ground-up packets, and
  validated block-entity NBT tails. `block_index` in `save.rs` was corrected to
  include the section in the high bits; previously every 16-block section
  aliased onto section zero.
- The live Java worker now decodes Unload Chunk (`0x1D`), Block Change (`0x0B`),
  Multi Block Change (`0x10`), Keep Alive (`0x1F`), Player Position And Look
  (`0x2F`) with relative flags, Time Update (`0x47`), Spawn Player/Mob (`0x05`/
  `0x03`), three movement forms (`0x26`/`0x27`/`0x28`), Entity Teleport (`0x4C`)
  and Destroy Entities (`0x32`). It replies to Keep Alive, sends Teleport
  Confirm and emits serverbound Player Position And Look at ~10 Hz.
- Server chunk columns are stored by `(cx, cz)` and cleared on session
  start/end. `TerrainView` prefers them over generated fallback columns and
  remeshes only the affected column on chunk/change/unload events. Online
  collision uses remote surface height; online world time follows Time Update
  instead of the local 20 TPS clock.
- Events delivered on the Lua thread now include `chunk_load`, `chunk_unload`,
  `block_update`, `entity_spawn`, `entity_move`, `entity_remove`,
  `player_position` and `time_update`. `world.getBlock/getLight/getBiomeId`
  prefer remote chunks, `players.list/get` include authored positions, and
  `runtime.info()` reports `remote_chunks`, `remote_entities`, `world_time` and
  server local-player coordinates where available. Remote entities are mirrored
  into the stable native entity registry with server-assigned IDs.
- Added a scripted loopback fake-server test that stores a real chunk packet,
  exercises local-position sync and entity/time events, and verifies Keep
  Alive/Teleport/movement replies. Host suite: **80/80**; codec suite covers
  indirect/direct palettes, light/biomes, malformed sections, player-list
  protocol-340 layout and packed coordinates.
- Full `tools/build_all.ps1` rerun: host tests **80/80**, both native libraries,
  Gradle `assembleDebug`, exports **10/10** both ABIs with no extras, Lua **5/5**,
  signed parity APK, assets **1336/1336** byte-identical. Strings: arm64
  2263/25048 shared (9.0%); armv7 2219/29995 shared (7.4%). These are coverage
  metrics, not parity claims. Still absent: Bedrock gameplay beyond Start
  Game/Text, interpreted block entities, signed crypto/encryption, original mob
  visuals and shipped shader parity.

### 2026-11-30 — tile entities and visible entity placeholders

- Java 340 Chunk Data block-entity NBT tails are now kept as generic trees
  instead of only being validated. Coordinates come from the NBT `x/y/z` fields
  with the chunk origin as fallback; each payload is stored in `save.rs`, exposed
  to Lua through `game.world.getBlockEntity(position)`, and announced as a
  `block_entity_load` event. Block changes and unloads invalidate the affected
  tile entities, and session teardown clears them. Unknown MegaCraft tags survive
  the NBT→JSON conversion rather than being silently discarded.
- `entities::placeholder()` supplies clean-room box bodies (player, numeric mob
  type and custom Lua entity) derived from the same native scale/visibility
  state Lua can edit. The renderer draws those boxes on the World screen through
  raylib `DrawCube`; this is deliberately **not** a claim of original mob models,
  animations or textures, which remain blocked by the missing Horizon revision.
- Added three host tests: Java chunk NBT payload retention with a custom tag,
  save-layer block-entity store/clear behaviour, and a Lua `world.getBlockEntity`
  round trip. Host suite: **85/85**.
- Full `tools/build_all.ps1` rerun: host tests **85/85**, both native libraries,
  Gradle `assembleDebug`, exports **10/10** both ABIs with no extras, Lua **5/5**,
  signed parity APK, assets **1336/1336** byte-identical. Strings: arm64
  2260/25048 shared (9.0%); armv7 2223/29995 shared (7.4%). These are coverage
  metrics, not parity claims. Still absent: Bedrock gameplay beyond Start
  Game/Text, semantic tile-entity behaviour, signed crypto/encryption, original
  mob visuals and shipped shader parity.

### Current next actions

1. Extend Bedrock play-session decoding beyond Start Game/Text to chunk/entity
   packets without faking signed JWT/ECDH encryption.
2. Add signed Bedrock JWT/ECDH, encrypted Java sessions and remaining gameplay
   packet batches; do not fake their crypto.
3. Wire shipped `terrain_compat`/`render_lights.glsl` uniforms (water, dynamic
   lights, full shader parity) into the custom terrain shader where feasible.
4. Add touch/pointer input and shipped UI textures to Lua-defined widgets.
5. Port Horizon mob/structure data if a mirror of commit `c9dd1c5` is found.
6. Run the fixed-seed emulator checklist and record fresh semantic comparisons.

### 2026-11-30 — Bedrock protocol 113 play subset

- Corrected Bedrock StartGame handling for protocol 113 / MCPE 1.1.5: `0x0b` now decodes runtime entity id from the second signed VarInt; a legacy 0x03 fixture parser is kept only for old tests/tools.
- Added a Bedrock-specific cursor in `native/src/network.rs` (unsigned VarInt lengths, zigzag signed VarInts, little-endian scalars, bool/bytes/uuid/block pos) without changing Java string/VarInt semantics.
- Decoded Bedrock 113 play packets into existing `PlayEvent`s/remote state: Text `0x09`, SetTime `0x0a`, AddPlayer `0x0c`, AddEntity `0x0d`, RemoveEntity `0x0e`, MoveEntity `0x12`, MovePlayer `0x13`, UpdateBlock `0x16`, FullChunkData `0x3a`, PlayerList `0x3f`. FullChunkData converts legacy 1.1.x subchunks (4096 ids + 2048 meta + 2048 sky + 2048 block light, XZY nibble order) into `WorldChunk`; runtime block-ID mapping is best-effort and honest.
- Added packet codec assertions and a live Bedrock UDP loopback test `bedrock_live_session_syncs_protocol113_packets` that drives login/play and verifies StartGame, chunk, entity spawn/move, player position, time, and player list events plus remote chunk storage.
- Host `cargo test --release`: **86/86** pass. Remaining gaps are unchanged/honest: signed Bedrock JWT/ECDH/AES-CFB8 encryption, encrypted Java sessions, complete Bedrock gameplay packets, semantic block-entity interpretation, split RakNet reassembly, original mob visuals, and full shipped shader parity.


### 2026-11-30 — pointer input + Java play packet expansion

- Renderer now reads raylib touch/mouse edge input (GetTouchPointCount/GetMousePosition/IsMouseButtonPressed) and dispatches pointer presses to open window elements, HUD buttons, and menu items before drawing. ui::set_selected, widget selection helpers, and window/HUD activation-by-id keep event emission on the Lua-owning render thread.
- Java protocol 340 live session decodes additional packets: Update Block Entity (0x09, stores generic NBT and emits block_entity_load), Spawn Position (0x46), Server Difficulty (0x0D), and Player Abilities (0x2C, emitted as events). Existing chunk/block/entity/time/keepalive/movement handling unchanged.
- Added host codec tests for Update Block Entity and spawn/difficulty/abilities. Host suite: **88/88** pass.
- Honest limits unchanged: no signed Bedrock/JWT/ECDH/AES-CFB8, no encrypted Java sessions, no complete Bedrock/Java gameplay coverage, no semantic tile entities, no original mob visuals/models/animations, no shipped shader parity. Horizon commit c9dd1c5d54cbec3b05a2372ad137a4f9c1425d21 still 404.

## 2026-11-30 - Java 340 player-state packets (P6)

- Added clean-room Java 340 decoders in native/src/java_protocol.rs: Update Health 0x41, Respawn 0x35, Held Item Change clientbound 0x3A, Set Experience 0x40, with host tests.
- native/src/network.rs queues new PlayEvents for these packets; Respawn updates stored dimension atomically before publish. No fake semantic gameplay/inventory/tile-entity behavior added.
- native/src/renderer.rs emits Lua/event-bus notifications: player_health, player_respawn, held_item_change, player_experience.
- Docs updated (COVERAGE.md, PARITY.md) to reflect the bounded subset and 89/89 host tests.
- git remote set to https://github.com/CustomUser387/openSwc.git per user request; push attempted after verification.

## 2026-11-30 - Java 340 entity/meta packets (P6)

- Added Java 340 decoders/tests: Entity Status 0x1B, Change Game State 0x1E, Entity Head Rotation 0x36, Attach Entity 0x3D, Set Passengers 0x43.
- Network emits PlayEvent variants and renderer emits entity_status, game_state_change, entity_head_rotation, entity_attach, entity_passengers.
- Host tests: 91/91 pass. build_all not rerun in this slice yet.

## 2026-11-30 - Java 340 entity animation/velocity/collect (P6)

- Added Java 340 decoders/tests: Animation 0x06, Entity Velocity 0x3E, Collect Item 0x4B.
- Network emits PlayEvent variants and renderer emits entity_animation, entity_velocity, item_collect.
- Host tests: 92/92 pass. build_all not rerun in this slice yet.

## 2026-11-30 - Java 340 equipment/effect/sound (P6)

- Added Java 340 decoders/tests: Entity Equipment 0x3F, Entity Effect 0x4F, Remove Entity Effect 0x33, Named Sound Effect 0x19, Sound Effect 0x49; added minimal slot/NBT skip helpers in decoder cursor.
- Network emits PlayEvent variants; renderer emits entity_equipment, entity_effect, entity_effect_remove, sound_effect (named sound also attempts best-effort local audio by id).
- Host tests: 93/93 pass. build_all not rerun in this slice yet.

## 2026-11-30 - Java 340 use bed/camera (P6)

- Added Java 340 decoders/tests: Use Bed 0x30, Camera 0x39.
- Network emits PlayEvent::UseBed/Camera; renderer emits entity_use_bed, camera_set.
- Host tests: 94/94 pass. build_all not rerun in this slice yet.

## 2026-11-30 - Java 340 cooldown/header/combat (P6)

- Added Java 340 decoders/tests: Set Cooldown 0x17, Player List Header/Footer 0x4A, Combat Event 0x2D.
- Network emits PlayEvent variants; renderer emits item_cooldown, playerlist_header, combat_event.
- Host tests: 95/95 pass. build_all not rerun in this slice yet.

## 2026-11-30 - Java 340 title/world border (P6)

- Added Java 340 decoders/tests: Title 0x48, World Border 0x38; added cursor varlong.
- Network emits PlayEvent variants; renderer emits title, world_border.
- Host tests: 96/96 pass. build_all running in background from previous checkpoint attempt (will re-run if needed).

## 2026-11-30 - Java 340 window packets (P6)

- Added Java 340 decoders/tests: Open Window 0x13, Close Window 0x12, Set Slot 0x16, Window Items 0x14, Confirm Transaction 0x11.
- Network emits PlayEvent variants; renderer emits window_open/close/set_slot/items/confirm.
- Host tests: 97/97 pass. build_all was restarted earlier but command path failed in this shell context; rerun needed via proper script path.

## 2026-11-30 - Java 340 block action/window follow-up (P6)

- Added Java 340 decoder/test: Block Action 0x0A. Window packet decoders from previous slice now covered by host test (97->98 total).
- Network emits PlayEvent::BlockAction; renderer emits block_action.
- Host tests: 98/98 pass. build_all re-run attempts failed due shell path quoting in this environment; need a clean rerun from repo path.
## 2026-11-30 - Java 340 block break animation/world event (P6)

- Added Java 340 decoders/tests: Block Break Animation 0x08, World Event 0x21.
- Network emits PlayEvent variants; renderer emits block_break_animation, world_event.
- Host tests: 99/99 pass. build_all still needs a clean rerun from correct script path in this shell.
## 2026-12-04 - Java 340 play disconnect parser (P6)

- Added Java 340 play-state disconnect parser parse_play_disconnect (0x1A) + test; network now publishes disconnect event before returning error.
- Host tests: 100/100 pass after flaky rerun. Full build_all rerun in progress.


## 2026-12-04 - Java 340 spawn/effect/window packets (P6)

- Added Java 340 decoders/tests: Spawn Object (0x00), Spawn Experience Orb (0x01), Spawn Global Entity (0x02), Spawn Painting (0x04), Explosion (0x1C), Window Property (0x15).
- Network spawns object/orb/global/painting placeholders and emits `explosion`/`window_property`; named sounds now play through the audio engine with positional falloff.
- Fixed test isolation between save/block-entity/network suites (shared WORLD/NETWORK locks); host tests 102/102 pass, three consecutive runs.
- Restored the accidentally deleted `tools/` scripts from history (`30c2379^`).
- Full `tools/build_all.ps1` rerun green after this slice: 102/102 host tests, 10/10 exports on both ABIs, 5/5 Lua modules, 1336/1336 byte-identical assets, Gradle debug APK built and parity APK signed.
- Named-sound regressions fixed by routing playback through `crate::audio::engine()` with positional falloff; the Android build no longer fails on the old `audio::play` helper.
- Still unclaimed: Bedrock signed JWT/ECDH/AES-CFB8, encrypted Java sessions, split RakNet reliable reassembly, semantic block-entity/inventory/combat behavior, original mob visuals/AI, full shader/UI/mobile parity.


## 2026-12-04 - Java 340 boss bar/particle/properties/vehicle (P6)

- Added Java 340 decoders/tests: Boss Bar (0x0C), Particle (0x22), Entity Properties (0x4E), Vehicle Move (0x29).
- Boss Bar merges only the fields named by its action; Particle derives the 1.12.2 trailing VarInt argument count from the particle id (iconcrack 2, blockcrack/blockdust/fallingdust 1); Entity Properties keeps attribute keys, values and modifier UUIDs.
- Network emits oss_bar, particle, entity_properties, ehicle_move; renderer forwards them to the event bus.
- Host tests: 103/103 pass. Full 	ools/build_all.ps1 green: 10/10 exports both ABIs, 5/5 Lua modules, 1336/1336 assets, Gradle debug and signed parity APKs built.
- Still unclaimed: Bedrock signed JWT/ECDH/AES-CFB8, encrypted Java sessions, split RakNet reliable reassembly, semantic block-entity/inventory/combat behavior, original mob visuals/AI, full shader/UI/mobile parity.
