#!/usr/bin/env python3
"""Vendor the pinned mc-rs worldgen crate as a self-contained dependency.

The upstream crate uses workspace inheritance (`edition.workspace = true`,
`version.workspace = true`), which cannot be resolved from our standalone native
crate. This script copies only `src/` and rewrites those two fields into literals.
Tests/examples are intentionally skipped: they need flate2/serde_json fixtures.

After running, add to `native/Cargo.toml`:

    [dependencies]
    megacraft-worldgen = { path = "vendor/worldgen" }

Usage:
    python tools/vendor_worldgen.py
"""

import os
import shutil

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
SOURCE = os.path.join(ROOT, "native", "vendor", "mc-rs", "crates", "worldgen")
TARGET = os.path.join(ROOT, "native", "vendor", "worldgen")

CARGO_TOML = """[package]
name = "megacraft-worldgen"
version = "0.4.2"
edition = "2021"
description = "Bit-exact Minecraft 1.12.2 overworld generation, vendored from mc-rs b3430d8"
license = "GPL-3.0-or-later"

[dependencies]
"""

NOTICE = """# Vendored mc-rs worldgen

Source: mc-rs commit `b3430d827639224ccd60210ac14d4be694fa0568`,
crate `crates/worldgen` (`https://github.com/haunterdev/mc-rs`).
License: GPL-3.0-or-later (verbatim `LICENSE` in `native/vendor/mc-rs/LICENSE`).

Only `src/` is copied. The crate manifest had its workspace-inherited `edition`
and `version` replaced with literals so it builds as a path dependency of the
MegaCraft native crate. Upstream tests and fixtures are not vendored.
"""


def main() -> int:
    if not os.path.isdir(os.path.join(SOURCE, "src")):
        print(f"missing source crate: {SOURCE}")
        return 2

    if os.path.isdir(TARGET):
        shutil.rmtree(TARGET)
    os.makedirs(TARGET)
    shutil.copytree(os.path.join(SOURCE, "src"), os.path.join(TARGET, "src"))

    with open(os.path.join(TARGET, "Cargo.toml"), "w", encoding="utf-8") as fh:
        fh.write(CARGO_TOML)
    with open(os.path.join(TARGET, "NOTICE.md"), "w", encoding="utf-8") as fh:
        fh.write(NOTICE)

    files = [
        os.path.relpath(os.path.join(base, name), TARGET)
        for base, _, names in os.walk(TARGET)
        for name in names
    ]
    print(f"vendored {len(files)} files -> {TARGET}")
    print("next: add megacraft-worldgen = { path = \"vendor/worldgen\" } to native/Cargo.toml")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
