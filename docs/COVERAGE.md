# Recovery coverage

Honest status per subsystem. "Recovered" means source text exists in this repository;
"ported" means it compiles into the replacement build; "stubbed" means only the
interface exists; "missing" means it still lives only inside the original `.so`.

| Subsystem | Source available | Ported | Notes |
|---|---|---|---|
| Android launcher (`MainActivity` + 101 classes) | JADX reference (102 files) + smali | Compiles | All 102 derived Java files are included; JADX artifacts were repaired and meaningfully renamed, `:app:compileReleaseJavaWithJavac` succeeds with 0 errors, and all nine JNI descriptors are unchanged. `docs/JAVA_RECOVERY.md` records the method and limits. |
| Android manifest / resources | Yes (apktool) | Yes | package, permissions, theme, mipmaps reproduced |
| Assets (textures, sounds, shaders, fonts) | Yes (verbatim) | Yes | 1 358 files, SHA-256 manifest; Mojang textures need replacement before publishing |
| Lua mod API | Yes (~1 180 lines) | VM + `g.*` surface | Five modules run in a statically linked Lua 5.4.9 VM; all **145** `g.*` functions (including dynamic `g[kind].register`) are generated into `native/src/game_bindings_generated.rs`. Audio, network, saves, events, chat, settings/storage, toasts and a minimal entity registry now have real behaviour behind that surface. `g.players.list/get` and `Player:getEntityId()` reflect the live session's local entity id, player list and authored positions; `world.getBlock/getLight/getBiomeId` prefer server chunk columns during online play; `world.getBlockEntity` reads generic tile-entity NBT from server chunks; remaining calls are shape-correct stubs. |
| JNI surface | Yes (9 signatures) | Yes | 10/10 dynamic exports (9 JNI + NativeActivity), no extras, both ABIs |
| NativeActivity entry point | Yes (NDK header) | Yes | Rust-owned `ANativeActivity_onCreate`, C lifecycle shim with no-op callbacks |
| Renderer (GLES) | raylib 5.5 identified from strings | Window + meshed chunk render | `native/vendor/raylib` (zlib) statically linked with hidden visibility; Android `android_main` в†’ Rust engine callback builds a runtime block atlas from local assets, greedy-meshes a streaming 3x3 WorldChunk window (including structure/save decoration), draws it with a custom terrain shader (normal lighting + texcoords2 atlas tiling), and follows a first-person player with WASD/arrow keys, jump, gravity and deterministic ground collision. Localized menu/chat/toast HUD remains. Shader now applies daylight/fog/sunset/rain parameters from host-tested `lighting::Environment`; full shipped `terrain_compat`/`render_lights.glsl` parity and original mob visuals still pending; registry entities are drawn as clean-room placeholder boxes. |
| World generation | Upstream pin vendored | Compiled + rendered | `native/vendor/worldgen` (mc-rs b3430d8) is a path dependency; `worldgen_bridge` now exposes deterministic world-space surface cubes consumed by the renderer and tested on the host. |
| Structures / prefabs | Upstream pins vendored | Loader compiled | Cuberite 7fd3fa5c prefabs staged in `native/vendor/cuberite`; `structures.rs` parses 14 cubesets / 191 pieces and decorates generated chunks deterministically. Horizon c9dd1c5 returns HTTP 404. |
| Mobs / gameplay | Upstream pin unavailable | Minimal registry | `entities.rs` keeps stable IDs, position/rotation/scale, health, visibility, names and arbitrary options for `g.entities.*`, `g.world.spawnMob/dropItem/getEntities`. No Horizon AI, animations or models were recovered; `entities::placeholder` supplies clean-room box bodies for Lua/server entities; `HORIZON_MOBS_UPSTREAM.txt` was in the missing ZIP. |
| Localization / UI | Clean-room `.lang` tables + recovered UI Lua | Localized menus + HUD + Lua widgets + pointer input | Five authored locale tables and `native/src/localization.rs` format `%s`/`%1$s` keys; `ui.rs` drives Main/Worlds/Multiplayer/Settings/World screens, keyboard/JNI navigation, locale cycling persisted in settings, `ui_screen`/`ui_action` events, and the renderer draws localized labels plus chat/toasts. `widgets.rs` now backs Lua `g.hud.widget/updateWidget/removeWidget`, `g.ui.button/gameButton`, `g.windows.register/update`, and `g.containers.*`; the renderer draws visible HUD widgets and the active window, with Up/Down/Enter/Escape selection and raylib touch/mouse pointer press dispatching `ui_button_press.<id>`, `window_action` and `container_close`. Shipped UI texture atlases, full mobile control layout, and original touch semantics are still not ported. `nativeOnTextChanged` now feeds a hidden JNI string decoder into native UI state; Multiplayer addresses are persisted under `multiplayer.servers`, selectable, and reconnectable from a localized menu. |
| Networking / LAN | RakNet + Java bridge identified | Offline Bedrock + unencrypted Java login + partial Java 340/Bedrock 113 play | `native/src/network.rs` implements RakNet magic/ping/pong, Open Connection Request/Reply 1/2 with inverted IPv4 addresses, reliable frame sets, Java VarInt/handshake/status (protocols 4/47/340), Bedrock batches, and an unencrypted Java login worker that sends Login Start and waits for Login Success/Join Game. `g.worlds.enter` and the Multiplayer connect item start it; `runtime.info()` exposes `session_phase`, Lua `pm.NetworkStatus` records `network_status`, and the renderer shows host/port/phase. Bedrock completes Reply 2, ACKs, Connection Request Accepted, New Incoming Connection and a protocol-113 Login batch (zlib) to Play Status using clean-room offline JWT fixtures. After login the worker stays alive. Java Join Game supplies local `entity_id`; Java Chat/Player List/Disconnect, Update Block Entity (0x09), Spawn Object (0x00), Spawn Experience Orb (0x01), Spawn Global Entity (0x02), Spawn Painting (0x04), Spawn Position (0x46), Server Difficulty (0x0D), Player Abilities (0x2C), Update Health (0x41), Respawn (0x35), Held Item Change (0x3A), Set Experience (0x40), Entity Status (0x1B), Change Game State (0x1E), Entity Head Rotation (0x36), Attach Entity (0x3D), Set Passengers (0x43), Animation (0x06), Entity Velocity (0x3E), Collect Item (0x4B), Entity Equipment (0x3F), Entity Effect (0x4F), Remove Entity Effect (0x33), Named/Sound Effect (0x19/0x49), Use Bed (0x30), Camera (0x39), Set Cooldown (0x17), Player List Header/Footer (0x4A), Combat Event (0x2D), Title (0x48), World Border (0x38), Open/Close Window (0x13/0x12), Set Slot (0x16), Window Items (0x14), Confirm Transaction (0x11), Block Action (0x0A), Block Break Animation (0x08), World Event (0x21), Boss Bar (0x0C), Particle (0x22), Entity Properties (0x4E), Vehicle Move (0x29), play Disconnect (0x1A) and Bedrock protocol-113 StartGame(0x0b)/Text(0x09)/SetTime(0x0a)/FullChunkData(0x3a)/MovePlayer(0x13)/MoveEntity(0x12)/AddPlayer(0x0c)/AddEntity(0x0d)/RemoveEntity(0x0e)/UpdateBlock(0x16)/PlayerList(0x3f) decode into queued `PlayEvent`s/event emissions; `g.chat.send` writes serverbound Java Chat 0x01 or Bedrock Text 0x09. Renderer drains events on Lua thread into `chat_receive`, `player_local/join/leave`, `network_disconnect`, chunk/entity/time/block/player_health/player_respawn/held_item_change/player_experience/entity_status/game_state_change/entity_head_rotation/entity_attach/entity_passengers/entity_animation/entity_velocity/item_collect/entity_equipment/entity_effect/entity_effect_remove/sound_effect/entity_use_bed/camera_set/item_cooldown/playerlist_header/combat_event/title/world_border/window_open/window_close/window_set_slot/window_items/window_property/window_confirm/block_action/block_break_animation/world_event/explosion updates; play disconnect uses dedicated parser. A clean-room protocol-340 Java codec decodes Chunk Data (indirect/direct palettes, packed block states, block/sky light, biomes, parsed generic block-entity NBT exposed through `world.getBlockEntity`), Unload Chunk, Block Change, Multi Block Change, Keep Alive, Time Update, Spawn Player/Mob, Spawn Object, Spawn Experience Orb, Spawn Global Entity, Spawn Painting, Explosion, Window Property, relative/look/teleport moves and Destroy Entities. Server chunks are stored by `(cx, cz)`, preferred over generated fallback terrain, remeshed per column on arrival/change/unload; online collision uses remote column and client sends Keep Alive replies, Teleport Confirm and ~10 Hz movement packets. Bedrock FullChunkData uses legacy 1.1.x subchunk layout converted into `WorldChunk`; runtime block-ID mapping remains honest/best-effort. Bedrock signed JWT/ECDH/AES-CFB8 encryption, encrypted Java sessions, complete Bedrock gameplay packets, semantic block-entity interpretation, and split RakNet reassembly are still not implemented or faked. |
| Save format | Anvil/NBT identified from strings and Cuberite tools | NBT + region + JSON | `native/src/save.rs` parses/writes generic NBT, reads/writes 4 KiB Anvil region sectors with zlib/gzip, preserves unknown MegaCraft NBT tags, converts generated chunks to/from mc-rs `PopChunk`, and saves `level.json`/`player.json`; Lua world bindings use the in-memory chunk |
| Sound system | `raudio`/miniaudio identified | Loader + playback | `native/src/audio.rs` parses `sounds.json`, registers Lua `SoundDefinition`s and applies distance/pan; hidden `native/src/audio_bridge.c` loads OGG/WAV from `assets/sound/**` via `AAssetManager` and calls raylib. |

## Buildability (verified 2026-11-30)

- `cargo ndk -P 24 -t arm64-v8a -t armeabi-v7a ... build --release`: both libraries build.
- `tools/compare_exports.py`: **10/10** dynamic exports match on both ABIs, no extras
  even after linking raylib, Lua and native_app_glue (all compiled hidden).
- Gradle scaffold: all 102 repaired JADX-derived Java files compile; a forced
  `--rerun-tasks :app:compileReleaseJavaWithJavac` reports `BUILD SUCCESSFUL`,
  and `assembleDebug` succeeds in the full pipeline. The pristine JADX tree in
  `recovered/java` is kept only as reference.
- `tools/rebuild_parity_apk.py`: assembles a signed, runnable APK from original smali
  with replacement native libraries; assets are 1336/1336 byte-identical.
- `tools/check_lua.py`: 5/5 Lua modules parse under Lua 5.4.9.
- `tools/gen_game_bindings.py`: regenerates the exhaustive 32-module / 145-function
  native binding list from `native/lua/api_*.lua`, including dynamic `register` calls.
- `cargo test --release`: **103/103** host tests pass (Lua VM + generated `g.*` surface,
  RakNet offline handshake/reliable frames, Java login/join/chat codecs with a live
  loopback session, Bedrock reply2/ACK/login/zlib handshake with a local UDP peer,
  Start Game/Text codecs, protocol-340 chunk/entity/movement/time codecs and a live
  loopback session that stores a server chunk and replies to Keep Alive/Teleport,
  sounds.json/positional audio, NBT/Anvil/JSON save layer, Cuberite prefabs, worldgen
  surface cubes, player movement/ground collision/look clamping, lighting/fog
  parameters and baked voxel light, event priority/cancel, chat commands,
  settings/storage round trips, localized menu navigation, persisted Multiplayer
  server list, serialized UI tests, Lua widget/window/container bindings, live
  session event queue, entity registry, block-entity NBT storage with Lua reads,
  and clean-room entity placeholder shapes).

## What would move the needle most

1. Wire shipped `terrain_compat.fragment`/`render_lights.glsl` uniforms where feasible; improve fog/daylight/water. Mob visuals remain blocked by missing Horizon/assets.
2. Finish signed Bedrock JWT/ECDH, encrypted Java sessions and Bedrock
   gameplay packets (Java 340 chunk/entity sync is only a minimal subset).
3. Finish the JADX repair pass using the smali as ground truth and verify Gradle
   Java compilation with the recovered classes included.
4. Port Horizon mob/structure definitions only if a mirror of commit `c9dd1c5`
   is found; the pinned GitHub URL is 404.
5. Use IDA 9.2 Hex-Rays on `libmegacraftpe.so` only for small C ABI adapters and
   lifecycle glue, never for assets or bulk engine code.






