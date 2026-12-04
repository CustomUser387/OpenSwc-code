# How "matches the original" will be measured

A rebuilt APK will never be byte-identical to the original:

- the signing key will differ (currently `META-INF/ANDROIDD.RSA`),
- ZIP entry timestamps and compression choices differ,
- build-tools / NDK versions differ,
- R8 output differs even from identical Java sources.

So parity is measured on four independent layers.

## 1. Assets (strongest check)

`original/manifest.json` stores SHA-256 for every extracted file. If the rebuilt project
copies the original assets, the comparison is exact:

```powershell
python tools/compare_assets.py original <rebuilt-assets>
```

Target: 100% of PNG/OGG/WAV/shader/font files byte-identical.

## 2. Native exports (exact check)

The rebuilt `.so` should export the same JNI surface:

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
ANativeActivity_onCreate
```

Target: exact match of symbol names and signatures. The last one is required by
`android.app.NativeActivity`; without it the app cannot launch. Check both ABIs with:

```powershell
python tools/compare_exports.py
```

## 3. Strings and Lua API

Compare printable-string sets of both `.so` files, with special attention to:

- version string `MegaCraft 0.4.2 build403`,
- localized UI strings,
- the 5 recovered Lua blobs and their `pm.*` definitions.

Target: no missing user-visible strings; Lua API functions all present.

## 4. Behaviour (the real test)

Manual/automated checklist on a device or emulator:

- launch, main menu, new world creation with a fixed seed,
- terrain and structure generation for that seed (compare screenshots),
- block place/break, inventory, crafting,
- mob spawning/behaviour,
- LAN game discovery (the APK uses `WifiManager.MulticastLock`),
- skin pick / skin pixels, text input / IME, on-screen keyboard,
- resource-pack loading and Lua mod loading from `/mods/` and `/local/mods/`.

A deterministic seed makes screenshots directly comparable. Differences in renderer
implementation will still cause pixel-level noise; compare semantically, not per pixel.

## Coverage reporting

`docs/COVERAGE.md` lists each recovered subsystem with a status:
`recovered / ported / stubbed / missing`. That gives an honest percentage instead of a
vague claim of "identical". `docs/NIGHTLY_LOG.md` records what was actually verified
each session.

## Measured results (2026-11-30)

| Check | Result |
|---|---|
| Gradle scaffold APK assets | **1336/1336 byte-identical (100%)** |
| Signed parity APK assets | **1336/1336 byte-identical (100%)** |
| APK entry count | 1361 original, 1361 parity |
| `classes.dex` SHA-256 | differs (`68584320вЂ¦` vs `ccbda917вЂ¦`) вЂ” apktool reassembles smali, expected |
| Dynamic exports, arm64-v8a | **10/10** (9 JNI + `ANativeActivity_onCreate`), no extras |
| Dynamic exports, armeabi-v7a | **10/10**, no extras |
| Lua 5.4.9 `luac -p` | **5/5** modules parse |
| Host unit tests | **103/103** pass: Lua VM + 145-function `g.*` surface, RakNet offline handshake/reliable frames, Java login/join/chat codecs with live loopback sessions, Bedrock reply2/ACK/login/zlib handshake, Bedrock protocol-113 StartGame/Text/SetTime/FullChunkData/MovePlayer/MoveEntity/AddPlayer/AddEntity/RemoveEntity/UpdateBlock/PlayerList codecs and a live Bedrock play loopback session, protocol-340 Java chunk/entity/movement/time/health/respawn/held-item/experience/status/game-state/head-rotation/attach/passengers/spawn-object/xp-orb/global-entity/painting/explosion/window-property/boss-bar/particle/entity-properties/vehicle-move codecs, sounds.json/positional audio, NBT/Anvil/JSON saves, Cuberite prefabs, worldgen, terrain/lighting/player, events/chat/storage/settings/entities, block-entity NBT, placeholders, localized menus, persisted Multiplayer list, and Lua widgets/windows/containers |
| Printable strings, arm64 stub | 2260 of 25 048 (9.0%); rebuilt side contains 13 158 strings |
| Printable strings, armv7 stub | 2223 of 29 995 (7.4%); rebuilt side contains 13 481 strings |

The low string retention is expected: only the launcher, JNI surface, lifecycle
glue, worldgen and Lua source are present; engine strings, localized UI text and
command help still live only in the original `.so`. It is tracked as a coverage
metric by `tools/compare_strings.py`, not presented as parity.

Behaviour parity for connected play is deliberately bounded: Java protocol 340
chunk columns, light/biomes, parsed generic tile-entity NBT, block changes,
Update Block Entity, unloads, keep-alive, time, spawn position, server
difficulty, player abilities, update health, respawn, held item change, set
experience, entity status, change game state, entity head rotation, attach
entity, set passengers, spawn object/experience orb/global entity/painting, window
property, explosion, boss bar, particle, entity properties, vehicle move and basic
entity identity/movement are decoded and rendered/emitted as a live subset. Bedrock protocol 113 play now also decodes a bounded
subset: StartGame, Text, SetTime, FullChunkData (legacy 1.1.x subchunk layout),
MovePlayer, MoveEntity, AddPlayer, AddEntity, RemoveEntity, UpdateBlock and
PlayerList. Menus/HUD/windows also accept raylib touch/mouse pointer presses.
Bedrock signed JWT/ECDH/AES-CFB8 crypto, encrypted Java sessions, complete
Bedrock gameplay packets, semantic tile-entity behaviour, split RakNet
reassembly, original mob visuals and shipped shader parity are **not** claimed.






