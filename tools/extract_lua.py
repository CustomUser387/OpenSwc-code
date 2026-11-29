#!/usr/bin/env python3
"""Recover embedded Lua source chunks from libmegacraftpe.so.

Native builds often keep Lua scripts as plain NUL-terminated strings. This
script scans the ELF image for printable runs, keeps the ones that look like
Lua source and writes them out as individual .lua files plus an index.

Usage:
    python tools/extract_lua.py <path-to-so> <output-dir>
"""

import hashlib
import json
import os
import re
import sys

# Printable bytes including UTF-8 (Lua sources contain Cyrillic messages).
# NUL and control bytes act as delimiters.
RUN = re.compile(rb"[\x09\x0a\x0d\x20-\xff]{120,}")

LUA_MARKERS = (
    b"function ",
    b"local ",
    b"require(",
    b"end",
    b"--",
)


def looks_like_lua(data: bytes) -> bool:
    score = sum(1 for marker in LUA_MARKERS if marker in data)
    lines = data.count(b"\n")
    return score >= 3 and lines >= 5 and b"function" in data


def main() -> int:
    if len(sys.argv) != 3:
        print(__doc__)
        return 2

    so_path, out_dir = sys.argv[1], sys.argv[2]
    os.makedirs(out_dir, exist_ok=True)

    # Drop results from an earlier run so stale chunks do not mix in.
    for name in os.listdir(out_dir):
        if name.endswith(".lua") or name == "index.json":
            os.remove(os.path.join(out_dir, name))

    with open(so_path, "rb") as fh:
        blob = fh.read()

    index = []
    for match in RUN.finditer(blob):
        data = match.group()
        if not looks_like_lua(data):
            continue

        text = data.decode("ascii", "replace").strip()
        digest = hashlib.sha256(data).hexdigest()[:12]
        name = f"{match.start():08x}_{digest}.lua"
        path = os.path.join(out_dir, name)
        with open(path, "w", encoding="utf-8", newline="\n") as out:
            out.write(text + "\n")

        first_line = next((ln for ln in text.splitlines() if ln.strip()), "")
        index.append(
            {
                "file": name,
                "offset": match.start(),
                "length": len(data),
                "sha256_12": digest,
                "first_line": first_line[:160],
            }
        )

    index.sort(key=lambda item: item["offset"])
    with open(os.path.join(out_dir, "index.json"), "w", encoding="utf-8") as out:
        json.dump(index, out, indent=2, ensure_ascii=False)

    total_lines = 0
    for item in index:
        with open(os.path.join(out_dir, item["file"]), encoding="utf-8") as fh:
            total_lines += sum(1 for _ in fh)

    print(f"Recovered {len(index)} Lua chunks, {total_lines} lines total")
    for item in index[:40]:
        line = item["first_line"][:100].encode("ascii", "backslashreplace").decode("ascii")
        print(f"  0x{item['offset']:08x} {item['length']:6d}  {line}")

    return 0


if __name__ == "__main__":
    raise SystemExit(main())
