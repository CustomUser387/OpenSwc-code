#!/usr/bin/env python3
"""Extract an APK into a source tree and record hashes for parity checks.

Usage:
    python tools/extract_apk.py <apk> <output-dir>
"""

import hashlib
import json
import os
import sys
import zipfile

WANTED_PREFIXES = ("assets/", "res/", "lib/")
WANTED_EXACT = ("AndroidManifest.xml", "resources.arsc", "classes.dex")


def main() -> int:
    if len(sys.argv) != 3:
        print(__doc__)
        return 2

    apk_path, out_dir = sys.argv[1], sys.argv[2]
    os.makedirs(out_dir, exist_ok=True)

    manifest = []
    with zipfile.ZipFile(apk_path) as zf:
        for info in zf.infolist():
            if info.is_dir():
                continue
            if not (info.filename.startswith(WANTED_PREFIXES) or info.filename in WANTED_EXACT):
                continue

            data = zf.read(info.filename)
            target = os.path.join(out_dir, *info.filename.split("/"))
            os.makedirs(os.path.dirname(target), exist_ok=True)
            with open(target, "wb") as out:
                out.write(data)

            manifest.append(
                {
                    "path": info.filename,
                    "size": len(data),
                    "sha256": hashlib.sha256(data).hexdigest(),
                }
            )

    manifest.sort(key=lambda item: item["path"])
    with open(os.path.join(out_dir, "manifest.json"), "w", encoding="utf-8") as out:
        json.dump(manifest, out, indent=2)

    print(f"Extracted {len(manifest)} files, {sum(i['size'] for i in manifest)} bytes")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
