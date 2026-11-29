#!/usr/bin/env python3
"""Syntax-check every recovered Lua module with Lua 5.4.9 `luac -p`.

Set LUAC to override the local binary path:
    LUAC=C:\\path\\to\\luac.exe python tools/check_lua.py
"""

import glob
import os
import subprocess
import sys

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
LUAC = os.environ.get("LUAC", r"C:\Temp\opencode\tools\luac.exe")


def main() -> int:
    if not os.path.isfile(LUAC):
        print(f"luac not found: {LUAC}", file=sys.stderr)
        return 2

    modules = sorted(glob.glob(os.path.join(ROOT, "native", "lua", "*.lua")))
    if not modules:
        print("no Lua modules found", file=sys.stderr)
        return 2

    failed = []
    for path in modules:
        result = subprocess.run(
            [LUAC, "-p", path], capture_output=True, text=True
        )
        status = "OK  " if result.returncode == 0 else "FAIL"
        print(f"{status} {os.path.basename(path)}")
        if result.returncode != 0:
            failed.append((path, (result.stderr or result.stdout).strip()))

    for path, message in failed:
        print(f"\n{path}:\n{message}", file=sys.stderr)
    print(f"\n{len(modules) - len(failed)}/{len(modules)} Lua modules parse cleanly")
    return 1 if failed else 0


if __name__ == "__main__":
    raise SystemExit(main())
