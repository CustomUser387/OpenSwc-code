#!/usr/bin/env python3
"""Download the upstream commits recorded in original/assets/licenses/.

Sources are kept as pristine extracted snapshots in `upstream/` so the provenance
of every copied file stays auditable. Horizon's pinned commit is currently
unavailable on GitHub; the script records that fact instead of guessing a source.
"""

import io
import json
import os
import tarfile
import urllib.request

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
TARGET = os.path.join(ROOT, "upstream")

PINS = {
    "mc-rs-b3430d8": (
        "haunterdev/mc-rs",
        "b3430d827639224ccd60210ac14d4be694fa0568",
    ),
    "cuberite-7fd3fa5c": (
        "cuberite/cuberite",
        "7fd3fa5c9345a3f1b949c0988c4849db00a68486",
    ),
}


def download(name: str, repo: str, sha: str) -> dict:
    url = f"https://codeload.github.com/{repo}/tar.gz/{sha}"
    dest = os.path.join(TARGET, name)
    archive = os.path.join(TARGET, name + ".tar.gz")
    if os.path.isdir(dest) and os.listdir(dest):
        return {"name": name, "status": "already-present", "path": dest}

    print(f"downloading {repo}@{sha[:8]}", flush=True)
    request = urllib.request.Request(url, headers={"User-Agent": "opencode-recovery"})
    with urllib.request.urlopen(request, timeout=300) as response, open(archive, "wb") as fh:
        while chunk := response.read(1024 * 1024):
            fh.write(chunk)
    size = os.path.getsize(archive)
    print(f"  archive {size / 1e6:.1f} MB; extracting", flush=True)

    os.makedirs(dest, exist_ok=True)
    with tarfile.open(archive, "r:gz") as tar:
        members = []
        for member in tar.getmembers():
            parts = member.name.split("/")
            if len(parts) < 2 or parts[0] == "":
                continue
            member.name = "/".join(parts[1:])
            if member.name and not member.name.startswith("/") and ".." not in member.name:
                members.append(member)
        tar.extractall(dest, members=members)
    os.remove(archive)
    return {"name": name, "status": "downloaded", "bytes": size, "path": dest}


def main() -> int:
    os.makedirs(TARGET, exist_ok=True)
    results = []
    for name, (repo, sha) in PINS.items():
        try:
            results.append(download(name, repo, sha))
        except Exception as exc:  # noqa: BLE001 - keep going, record failure
            results.append({"name": name, "status": "failed", "error": str(exc)})
            print(f"  FAILED: {exc}", flush=True)

    horizon = os.path.join(TARGET, "horizon-c9dd1c5")
    if not os.path.isdir(horizon):
        results.append({
            "name": "horizon-c9dd1c5",
            "status": "unavailable",
            "reason": "https://github.com/horizon-rust/horizon and codeload return HTTP 404 "
                      "for pinned commit c9dd1c5d54cbec3b05a2372ad137a4f9c1425d21",
        })

    with open(os.path.join(TARGET, "manifest.json"), "w", encoding="utf-8") as fh:
        json.dump(results, fh, indent=2, ensure_ascii=False)
    print(json.dumps(results, indent=2, ensure_ascii=False), flush=True)
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
