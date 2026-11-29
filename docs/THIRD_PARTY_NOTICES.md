# Third-party notices and licensing constraints

This file is a working inventory derived from `assets/licenses/*.txt` inside the APK.
It is not legal advice.

| Component in APK | Upstream | Pin / version | License | Can be redistributed in an open repo? |
|---|---|---|---|---|
| Cubesets / prefabs | Cuberite | `7fd3fa5c9345a3f1b949c0988c4849db00a68486` | Apache-2.0 | Yes, with NOTICE and attribution |
| World generator | mc-rs | `b3430d827639224ccd60210ac14d4be694fa0568` | GPL-3.0-or-later | Yes, but forces the combined work to GPL-3.0-or-later |
| Fortress, food, mobs, goals, models | Horizon | builds 307 / 308 / 333 | MIT | Yes, with copyright notice |
| Classic structures | Horizon | `c9dd1c5d54cbec3b05a2372ad137a4f9c1425d21` | MIT | Yes, with copyright notice |
| Lua runtime | Lua.org / PUC-Rio | 5.4.9 | MIT | Yes, with copyright notice |
| Renderer / audio backend | raysan5/raylib | 5.5 (`c1ab645`) | zlib/libpng | Yes, with LICENSE retained |
| Android lifecycle glue | Android NDK `native_app_glue` | NDK 27.2.12479018 | Apache-2.0 | Yes, via NDK redistribution terms |
| Embedded audio library | miniaudio (inside raylib) | bundled with raylib 5.5 | Public domain / MIT | Yes |
| Font `MinecraftDefault-Regular.ttf` | Minecraft | — | Mojang / Microsoft | **No — verify before publishing** |
| Mob textures | Minecraft Java Edition 1.12.2 | client SHA1 `0f275bc1547d01fa5f56ba34bdc87d981ee12daf` | Mojang / Microsoft | **No** |

## The Mojang asset problem

`assets/licenses/minecraft-mob-textures.txt` states that selected PNGs were extracted
**unchanged** from the official Minecraft Java Edition 1.12.2 client. Those images are
copyrighted by Mojang/Microsoft and are not offered under an open-source license.

Before this repository is made public:

1. Replace the affected mob textures with original art, or remove them.
2. Do the same for `assets/font/MinecraftDefault-Regular.ttf` unless its license is verified.
3. Keep the `assets/licenses/*.txt` files as provenance records.

## GPL consequence

Because the world generator comes from `mc-rs` under GPL-3.0-or-later, any distributed
combination containing it must also be GPL-3.0-or-later, and its source must be offered
under the same terms. If you want a permissive license (MIT/Apache), the worldgen must be
re-implemented independently instead of copied from upstream — that is a substantially
larger job.

## Missing attribution files

The license texts reference two files that are absent from the APK:

- `HORIZON_MOBS_UPSTREAM.txt`
- `VANILLA_MOB_ASSETS_112.json` (per-file hashes of the Mojang textures)

If the original source ZIP still exists, recover these first — they document exactly which
files are affected.
