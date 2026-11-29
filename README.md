# MegaCraft 0.4.2 — open-source recovery

> Status: **buildable scaffold, non-functional engine**. The Java launcher scaffold,
> assets and a native JNI stub build; gameplay is still inside the original `.so`.
> See `docs/COVERAGE.md` for an honest subsystem-by-subsystem status.

Source binary: `C:\Users\Swc\Documents\MegaCraft_0.4.2.apk` (19 189 648 bytes)
Version string found in the native library: `MegaCraft 0.4.2 build403`.
License of the recovery project: **GPL-3.0-or-later**.

## What the APK actually is

It is **not Unity**. It is a native Minecraft-PE-style engine with a thin Android launcher:

| Layer | Evidence | Size |
|---|---|---|
| Java launcher | `classes.dex`, package `com.lituty.megacraftpe`, `MainActivity` + ~100 R8-obfuscated classes (`A`..`Z`, `a`..`z`, `A0`..`Z0`, `a0`..`z0`) | 157 052 B |
| Native core | `lib/arm64-v8a/libmegacraftpe.so`, `lib/armeabi-v7a/libmegacraftpe.so`, stripped; exports 9 `Java_com_lituty_megacraftpe_MainActivity_nativeOn*` methods plus `ANativeActivity_onCreate` | 9 780 904 / 7 394 952 B |
| Lua mod API | Plain Lua source embedded in `.so` (PocketMine-style API, Lua 5.4.9) | 5 blobs, ~1 180 lines |
| Assets | Textures, sounds, shaders, fonts, third-party licenses | 1 358 files, 28.4 MB |

IDA is useful for the `.so`, but **not** for the Java layer and **not** for the Lua scripts — those are already text.

## Directory layout

```
MegaCraft-OpenSource/
├── docs/                       # ANALYSIS, PARITY, COVERAGE, THIRD_PARTY_NOTICES, NIGHTLY_LOG
├── tools/                      # extraction, Lua split, upstream fetch, build/check scripts
├── original/                   # verbatim APK contents + SHA-256 manifest
├── recovered/
│   ├── java/                   # JADX 1.5.7 reference output (102 files, not javac-clean)
│   ├── apktool/                # decoded manifest, resources, smali
│   └── lua/                    # recovered Lua blobs
├── upstream/
│   ├── mc-rs-b3430d8/          # pinned GPL-3 worldgen source (downloaded)
│   ├── cuberite-7fd3fa5c/      # pinned Apache-2 prefabs (downloaded)
│   └── manifest.json           # records the unavailable Horizon pin
├── native/                     # Rust crate: 9 JNI exports + ANativeActivity_onCreate
├── android/                    # Gradle project (AGP 8.7.3 / Gradle 8.9)
└── build/                      # generated parity APKs
```

## Reproducible commands

Everything (native build, Gradle, parity checks, Lua checks) in one shot:

```powershell
powershell -ExecutionPolicy Bypass -File tools\build_all.ps1
```

Individual steps:

```powershell
python tools/extract_apk.py ..\MegaCraft_0.4.2.apk original
python tools/extract_lua.py original\lib\arm64-v8a\libmegacraftpe.so recovered\lua
python tools/prepare_lua.py
python tools/check_lua.py
python tools/fetch_upstream.py
python tools/vendor_worldgen.py

# Native stub, both ABIs (requires cargo-ndk + Android NDK 27):
powershell -File tools\build_native.ps1
python tools/compare_exports.py
python tools/compare_strings.py

# Gradle scaffold APK:
gradle -p android :app:assembleDebug

# Parity APK from the original DEX (smali) and resources:
python tools/rebuild_parity_apk.py --stub-native --sign
python tools/compare_assets.py original <extracted-apk-dir>
```

JADX 1.5.7 CLI: `java -classpath <jadx-all.jar> jadx.cli.JadxCLI -d <out> <apk>`.
The all-in-one jar's default entry point is the GUI.

## Why the Java layer is not compiled from JADX output

R8 obfuscation plus heavy register reuse makes JADX 1.5.7 emit non-Java constructs
(`??` placeholders, wrong variable types, broken exception locals). After repairing
the 11 `??` placeholders (`tools/repair_java.py`), javac still reports ~100 errors
in 4 complex classes. Those sources are preserved unmodified in `recovered/java` as
a behavioural reference, while:

- `android/app/src/main/java/.../MainActivity.java` is a clean-room bridge with the
  same class name, library load and all nine native signatures;
- `tools/rebuild_parity_apk.py` builds a runnable APK from `recovered/apktool/smali`,
  i.e. the original DEX, with no decompilation accuracy loss.

## Roadmap

1. **Phase 0 — recon** (done): extract assets, Lua, DEX; identify upstream pins.
2. **Phase 1 — Java layer** (scaffold done): Gradle module builds; high-level Java
   source still needs manual rewriting class by class.
3. **Phase 2 — Lua API** (loading works): five blobs split into `native/lua/api_*.lua`,
   compiled into a statically linked Lua 5.4.9 VM and executed by `api_base.lua`
   (`API_VERSION = 1.6.0`). Native `game` bindings are still stubs.
4. **Phase 3 — native core** (interface + worldgen done): Rust crate exports exactly
   10 symbols (9 JNI methods + `ANativeActivity_onCreate`) on both ABIs. Pinned mc-rs
   worldgen is vendored as a path dependency with passing bridge tests; Cuberite
   prefabs are staged. Renderer, mobs and save format remain stubbed.
5. **Phase 4 — parity**: asset hashes, export list, string tables, behavioral tests.

Honest expectation: a byte-for-byte identical APK is impossible (signing key, timestamps, build tools).
Behavioural parity is the realistic target. See `docs/PARITY.md`.

## Legal note before publishing

The APK ships Minecraft Java Edition 1.12.2 mob textures taken unchanged from the official client.
Those are Mojang/Microsoft copyrighted assets and are **not** covered by the project's own license.
They must be replaced or removed before the repository is published. See `docs/THIRD_PARTY_NOTICES.md`.
`original/`, `recovered/apktool/assets/`, `recovered/apktool/lib/`, `recovered/apktool/original/`
and `recovered/java/resources/` are excluded from git by `.gitignore`; they stay on disk
for local parity builds and can be regenerated from the private APK with
`tools/extract_apk.py` + apktool.
