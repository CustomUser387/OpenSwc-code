#!/usr/bin/env python3
"""Give the five recovered Lua blobs stable names usable as Rust include_str! sources.

The extractor keeps original offsets in filenames. This script copies the five
large blobs into `native/lua/` with semantic names and strips any leading
binary garbage from the first blob.

Usage:
    python tools/prepare_lua.py
"""

import os

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
SOURCE = os.path.join(ROOT, "recovered", "lua")
TARGET = os.path.join(ROOT, "native", "lua")

NAMES = {
    "001d961e_21423aaec5f6.lua": "api_base.lua",
    "001ded35_c2c272f0ed4c.lua": "api_content.lua",
    "001eeb43_87c317b53e79.lua": "api_ui.lua",
    "001f1fa3_726dc4ede950.lua": "api_camera.lua",
    "001f37d1_9ba806934612.lua": "api_gameplay.lua",
}


def main() -> int:
    os.makedirs(TARGET, exist_ok=True)
    for old, new in NAMES.items():
        path = os.path.join(SOURCE, old)
        if not os.path.isfile(path):
            print(f"missing source blob: {old}")
            continue
        with open(path, encoding="utf-8") as fh:
            text = fh.read()
        # First blob starts with a few bytes of ELF noise before the Lua header.
        marker = "-- PocketMine-style conveniences"
        pos = text.find(marker)
        if pos > 0:
            text = text[pos:]
        with open(os.path.join(TARGET, new), "w", encoding="utf-8", newline="\n") as out:
            out.write(text)
        print(f"{old} -> {new} ({len(text.splitlines())} lines)")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
