# Engine restoration plan

## What the binary actually is

Printable strings in `original/lib/*/libmegacraftpe.so` identify the stack precisely:

| Subsystem | Evidence from the native binary | Consequence |
|---|---|---|
| Renderer | `Initializing raylib %s`, `RLGL: Default OpenGL state initialized successfully`, `rlgl`, `rmodels`, `rcore`, `Raylib Window` | The renderer is **raylib + rlgl**, not a proprietary engine. Reimplement with the same open-source library and the shipped `assets/shader/*.glsl`. |
| Audio | `Backend: miniaudio`, `raudio`, `OpenSL|ES`, `libOpenSLES.so`, `STREAM: ... audio buffer` | raylib's `raudio` on Android. Reuse raylib/miniaudio; no need to reverse-engineer sound mixing. |
| Network | `RakNet`, `MCPE`, `19132`, `LAN RakNet magic`, `Incompatible RakNet version`, `createProtocol015Login`, `Could not reassemble a reliable packet`, `25565`, `Logging in to Java server...`, `Java packet length`, `Java340 chunk packet length`, `Unsupported Java protocol` | Bedrock transport (RakNet) **plus a Java Edition bridge** (0.15 / 1.1.5 / 1.7.3 / 1.8.8 / 1.12.2). Both are documented protocols with existing open-source implementations. |
| Worldgen | `Anvil: supported numeric sections from Java1.8-1.12.2 only` + license files | `mc-rs` already vendored; save format is Anvil/NBT. |
| Scripting | `API_VERSION = 1.6.0`, ~1 180 lines in `native/lua/api_*.lua`, `g.world.*`, `g.events.on` | Lua 5.4 VM already runs the recovered API. The remaining work is the **native `g.*` binding layer**, not decompiling Lua. |
| Account/community | `/auth/login`, `/auth/register`, `/auth/captcha`, `/comments` | HTTP endpoints; only request shapes need recovery, not the whole engine. |

## Policy

1. **Do not decompile assets.** Sounds, textures, fonts and models are data. Keep them
   byte-identical locally for parity, but never publish Mojang 1.12.2 mob assets.
2. **Do not try to decompile the whole `.so`.** IDA is used only for small glue functions,
   protocol constants and error strings. A stripped C++ engine cannot be turned into a
   compilable tree this way.
3. **Reimplement technical subsystems clean-room** against the exact API/protocol strings
   recovered from the binary. "1:1" means wire-compatible and API-compatible, not the
   same machine code.
4. **No original binary in git.** The original `.so` and decoded APK assets stay local
   (see `.gitignore`), so the repository contains only source we can license and build.

## Priority order

| Phase | Deliverable | Source of truth | Open-source base | Rough time |
|---|---|---|---|---|
| P1 | Native `g.*` bindings for the recovered Lua modules | `native/lua/api_*.lua` call sites | Rust FFI into the Lua VM | 1–2 h for typed stubs, more for full behaviour |
| P2 | Renderer: draw a world chunk with the shipped shaders | `assets/shader/render_lights.glsl`, `rlgl` strings | raylib 5.x/6.x (zlib), vendored and hidden-linked | 2–4 h for a vertical slice |
| P3 | Network: RakNet ping/login, batch packets, Java bridge skeleton | RakNet handshake strings, `25565`, `createProtocol015Login` | `rust-raknet` / `raknet-rust` (Apache-2.0 / MIT) + documented MCPE & Java protocol | 3–6 h |
| P4 | Audio: `sounds.json` loader + positional playback | `/sounds.json`, `sound/` paths, `raudio` | raylib `raudio` / miniaudio | 2–4 h |
| P5 | Saves: Anvil chunk read/write + `level.json`/`player.json` | `/level.dat`, `/region/`, `/world-` | existing NBT/Anvil crates, mc-rs | 2–4 h |
| P6 | Mobs, structures, UI screens, localization | Horizon/Cuberite prefabs, UI strings | Cuberite prefabs (Apache-2.0); Horizon commit is 404, so rewrite needed | days |

**Playable vertical slice** (P1 + P2 + minimal P3): roughly **6–10 hours** of focused work.
Full feature parity is **days to weeks**, and byte-identical output is impossible.

## Verification at each phase

- `cargo test --release` (Lua API loads, worldgen deterministic, protocol unit tests).
- `tools/compare_exports.py` — must stay at exactly 10 dynamic exports per ABI.
- `tools/build_all.ps1` — both `.so` files, Gradle APK, parity APK, asset hashes, Lua checks.
- On-device/emulator run with a fixed seed for visual and network behaviour comparison.

## Current status

P1 done: Lua 5.4.9 is vendored, all five modules execute, and all **145** `g.*`
functions detected in the Lua sources (including dynamic `g[kind].register`) are
generated and registered (`native/src/game_bindings_generated.rs`).
P2 extended in P6: raylib 5.5 is vendored and statically linked for Android with hidden
visibility, native_app_glue calls raylib's `android_main`, and a private Rust callback
drives a window loop that draws culled face-meshed generated chunks with a runtime
block atlas, localized menus and the Lua status/HUD. Greedy meshing, shipped
terrain shaders/lights and mob visuals are not wired yet.
P3 extended in P6: `native/src/network.rs` implements RakNet magic/ping/pong,
Open Connection Request/Reply 1/2, reliable frame sets, Java VarInt/handshake/status
for protocols 4/47/340 and Bedrock batch framing. `g.worlds.enter` now runs an
unencrypted Java login/join worker (Login Start -> Login Success -> Join Game),
with the player name taken from the `player_name` setting. The Multiplayer
connect item restarts it, `runtime.info()` exposes `session_phase`, Lua
`pm.NetworkStatus` records `network_status`, and the renderer shows host/port/phase.
Bedrock login also reaches `Play Status` through Reply 2, ACKs, Connection
Request Accepted, New Incoming Connection and a zlib-compressed protocol-113
Login batch, but only with clean-room offline JWT fixtures. Signed ES384
chains, ECDH/AES-CFB8 encryption and gameplay packets are still pending.
P4 building: `native/src/audio.rs` parses `sounds.json`, registers Lua sound
definitions, computes distance falloff/stereo pan and calls a hidden C bridge into
raylib `raudio`; OGG/WAV files are read from the APK AssetManager. No live gameplay
listener updates or music streaming yet.
P5 done: `native/src/save.rs` implements generic NBT, Anvil region sectors,
zlib/gzip chunk payloads (vendored `miniz_oxide` + `adler2`), conversion to/from the
vendored mc-rs `PopChunk` layout, and `level.json`/`player.json` metadata. Lua
`g.worlds.register/enter`, `g.world.getBlock/setBlock/getLight/canSeeSky/getBiomeId`
and `g.runtime.info` now use the save layer, so a local world is editable in the
recovered API.

P6 in progress: `localization.rs` plus five clean-room `.lang` tables format the
visible UI strings; `structures.rs` parses Cuberite's 14 cubesets / 191 pieces and
decorates generated chunks; `events.rs`, `chat.rs`, `settings.rs`, `ui.rs` and
`entities.rs` give Lua listeners, chat commands, persisted settings/storage,
toasts and a minimal mob/entity registry native backends. The renderer keeps the
Lua VM alive, emits `tick` each frame, draws Main/Worlds/Multiplayer/Settings/World
menus with keyboard and JNI navigation, persists the chosen locale, and shows the
latest chat/toast line. World changes and app shutdown emit
`world_leave`/`world_enter`/`lifecycle_disable`; completed network probes emit
`network_status`. Lua-defined HUD widgets, windows and containers now have
native storage, fluent button handles, renderer drawing, keyboard selection and
Lua action events; touch/pointer input, shipped UI atlases, mob AI/models,
encrypted sessions and gameplay packets are still missing. Greedy meshes and a
clean-room subset of the shipped shader uniforms are wired. The repaired Java
launcher compiles all 102 derived sources with the original JNI descriptors.
Host suite: **65/65** tests pass; both ABIs keep exactly 10 dynamic exports;
full `tools/build_all.ps1` is green. See `docs/COVERAGE.md` and
`docs/JAVA_RECOVERY.md`.
