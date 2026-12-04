## Что перенесено/сделано

- **Java APK**: полный 1:1 декомпиль dex через JADX в `recovered/jadx_1to1` и `recovered/java_full/sources` (102 файла); apktool smali/resources; 102 компилируемых Java-класса в `android/app/src/main/java`.
- **Assets/Lua**: 1336 ассетов байт-в-байт из APK; 5 Lua-модулей восстановлены, парсятся Lua 5.4.9; 145 `g.*` биндингов сгенерированы.
- **Native ABI**: 10/10 экспортов совпадают на arm64-v8a/armeabi-v7a (`nativeOn*` + `ANativeActivity_onCreate`).
- **Оригинальный .so**: только статический анализ (ELF headers/sections/dynamic symbols/strings) в `recovered/native_analysis/` — полной декомпиляции C++ движка нет.
- **Clean-room порт (Rust+Lua+raylib)**: окно/рендер, greedy-mesh terrain, 3x3 чанки, день/туман/дождь, движение/коллизии игрока, save/NBT/Anvil/JSON, UI/widgets/windows/pointer input, аудио через `sounds.json`, registry сущностей + placeholder-боксы.
- **Сеть (частично)**: RakNet offline/reliable/batch; Java 340 handshake/login/status и play-подмножество (join/chat/player list/chunks/block changes/update block entity/keepalive/teleport/time/spawn pos/difficulty/abilities/health/respawn/held item/xp/entity status/game state/spawn object/xp orb/global entity/mob/player/painting/boss bar/particle/entity properties/vehicle move/move/destroy/head rotation/attach/passengers/animation/velocity/collect/equipment/effects/named+sound effect/use bed/camera/cooldown/playerlist header/combat event/title/world border/windows/window property/block action/block break/world event/explosion/play disconnect). Bedrock 113 — ограниченный play subset. Host tests 103/103, `build_all` зелёный; экспорт 10/10, assets 1336/1336.

## Что осталось

- Полный C++ движок/3D/RakNet из `libmegacraftpe.so` не декомпилирован и не перенесён 1:1.
- Крипто/шифрование: Bedrock signed JWT/ECDH/AES-CFB8, encrypted Java, split RakNet reliable reassembly.
- Полный геймплей протоколов: остальная масса Java/Bedrock пакетов, семантика инвентаря/окон/tile entities/combat/respawn-state.
- Мобы/модели/анимации/AI: оригиналы заблокированы (Horizon `c9dd1c5...` 404), сейчас только placeholder.
- Паритет: полный shader/UI/mobile controls/touch, поведение оригинала; byte-for-byte APK невозможен.
