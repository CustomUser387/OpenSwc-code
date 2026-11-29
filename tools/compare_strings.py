#!/usr/bin/env python3
"""Compare printable-string sets of the original and rebuilt native libraries.

Usage:
    python tools/compare_strings.py            # checks both ABIs
    python tools/compare_strings.py arm64-v8a  # one ABI

This quantifies layer 3 of docs/PARITY.md. A stubbed engine will legitimately
be missing most strings; the point is to track the gap shrinking over time.
"""

import os
import re
import sys

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
ABIS = ("arm64-v8a", "armeabi-v7a")
MIN_LEN = 6
INTERESTING = (
    "MegaCraft", "build403", "PocketMine", "pocketmine", "pm.",
    "Mojang", "minecraft", "assets/", "mods/", "Lua", "lua",
)


def strings(path: str) -> set[str]:
    with open(path, "rb") as fh:
        data = fh.read()
    return {
        match.decode("ascii")
        for match in re.findall(rb"[\x20-\x7e]{%d,}" % MIN_LEN, data)
    }


def main() -> int:
    abis = sys.argv[1:] or ABIS
    for abi in abis:
        original = os.path.join(ROOT, "original", "lib", abi, "libmegacraftpe.so")
        rebuilt = os.path.join(
            ROOT, "android", "app", "src", "main", "jniLibs", abi, "libmegacraftpe.so"
        )
        if not os.path.isfile(original) or not os.path.isfile(rebuilt):
            print(f"[{abi}] missing input library")
            continue

        a, b = strings(original), strings(rebuilt)
        missing = a - b
        extra = b - a
        retained = a & b
        print(f"[{abi}] original={len(a)} rebuilt={len(b)} shared={len(retained)}")
        print(f"  missing={len(missing)} extra={len(extra)} "
              f"retention={len(retained) / len(a) * 100:.1f}%")

        key_missing = sorted(
            s for s in missing if any(token in s for token in INTERESTING)
        )
        print(f"  interesting missing: {len(key_missing)}")
        for text in key_missing[:20]:
            print(f"    - {text[:120]}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
