#!/usr/bin/env python3
"""Compare extracted asset trees by SHA-256.

Usage:
    python tools/compare_assets.py original <rebuilt-assets-dir-or-apk>

`original` must contain manifest.json produced by extract_apk.py. The candidate
can be either an extracted directory or a built APK/ZIP; in the latter case
entries are read directly from the archive.
"""

import hashlib
import json
import os
import sys
import zipfile


def digest_file(path: str) -> str:
    with open(path, "rb") as fh:
        return hashlib.sha256(fh.read()).hexdigest()


def main() -> int:
    if len(sys.argv) < 3:
        print(__doc__)
        return 2

    reference_dir, candidate = sys.argv[1], sys.argv[2]
    assets_only = "--assets-only" in sys.argv[2:]
    candidate = next((a for a in sys.argv[2:] if not a.startswith("--")), candidate)
    with open(os.path.join(reference_dir, "manifest.json"), encoding="utf-8") as fh:
        manifest = json.load(fh)
    if assets_only:
        manifest = [item for item in manifest if item["path"].startswith("assets/")]

    archive = None
    if os.path.isfile(candidate) and zipfile.is_zipfile(candidate):
        archive = zipfile.ZipFile(candidate)
        names = set(archive.namelist())

    exact = missing = different = 0
    diffs = []
    for item in manifest:
        path = item["path"]
        if archive is not None:
            key = path if path in names else "assets/" + path
            if key not in names:
                missing += 1
                diffs.append(("MISSING", path))
                continue
            actual = hashlib.sha256(archive.read(key)).hexdigest()
        else:
            file_path = os.path.join(candidate, *path.split("/"))
            if not os.path.isfile(file_path):
                missing += 1
                diffs.append(("MISSING", path))
                continue
            actual = digest_file(file_path)

        if actual != item["sha256"]:
            different += 1
            diffs.append(("DIFFERENT", path))
        else:
            exact += 1

    if archive is not None:
        archive.close()

    total = len(manifest)
    print(f"Assets: {exact}/{total} byte-identical ({exact / total * 100:.2f}%)")
    print(f"missing={missing} different={different}")
    for kind, path in diffs[:40]:
        print(f"  {kind:10} {path}")
    if len(diffs) > 40:
        print(f"  ... and {len(diffs) - 40} more")

    return 0 if missing == 0 and different == 0 else 1


if __name__ == "__main__":
    raise SystemExit(main())
