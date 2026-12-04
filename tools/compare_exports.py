#!/usr/bin/env python3
"""Compare the JNI export surface of the original and rebuilt libraries.

Usage:
    python tools/compare_exports.py

Both ABIs are checked. The rebuilt libraries are produced by tools/build_native.ps1.
"""

import os
import re
import subprocess
import sys

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
NM = r"C:\Temp\opencode\tools\android-sdk\ndk\27.2.12479018\toolchains\llvm\prebuilt\windows-x86_64\bin\llvm-nm.exe"
PREFIX = "Java_com_lituty_megacraftpe_MainActivity_nativeOn"
REQUIRED = ("ANativeActivity_onCreate",)
ABIS = ("arm64-v8a", "armeabi-v7a")


def exports(path: str) -> set[str]:
    if not os.path.isfile(path):
        return set()
    result = subprocess.run(
        [NM, "-D", "--defined-only", path],
        capture_output=True, text=True, check=True,
    )
    names = set()
    for line in result.stdout.splitlines():
        parts = line.split()
        if len(parts) >= 3 and parts[1].upper() == "T":
            names.add(parts[2])
    return names


def main() -> int:
    failed = False
    for abi in ABIS:
        original = os.path.join(ROOT, "original", "lib", abi, "libmegacraftpe.so")
        rebuilt = os.path.join(ROOT, "android", "app", "src", "main", "jniLibs", abi, "libmegacraftpe.so")
        a, b = exports(original), exports(rebuilt)
        a_jni = {n for n in a if n.startswith(PREFIX) or n in REQUIRED}
        b_jni = {n for n in b if n.startswith(PREFIX) or n in REQUIRED}
        print(f"[{abi}]")
        print(f"  required exports: original {len(a_jni)}, rebuilt {len(b_jni)}")
        missing = sorted(a_jni - b_jni)
        extra = sorted(b_jni - a_jni)
        print(f"  missing: {missing or 'none'}")
        print(f"  extra:   {extra or 'none'}")
        print(f"  all dynamic exports: original {len(a)}, rebuilt {len(b)}")
        if missing or extra:
            failed = True
    return 1 if failed else 0


if __name__ == "__main__":
    raise SystemExit(main())
