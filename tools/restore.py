#!/usr/bin/env python3
"""Restore the generated numerical Lean modules for a single verified prefix.

Only the GitHub release named here is used. Check both the archive and each
original .lean file. No file outside the selected source closure is extracted.
"""
import argparse
import hashlib
import json
from pathlib import Path
import re
import shutil
import urllib.error
import urllib.request
import tarfile
import tempfile
import time

HERE = Path(__file__).resolve().parent.parent
REPO = "Jackn0/melissen"
TAG = "melissen-through-10-lean-4.34.1"
LABEL = {7: "Seven", 8: "Eight", 9: "NineGlobal", 10: "Ten"}
PAGE = re.compile(r"T/Tab(7|8|9|10)/(?:C[0-9]+/)?(?:Cell|Page)[0-9]+\.lean")


def require(ok, message):
    if not ok:
        raise SystemExit(message)


def digest(path):
    h = hashlib.sha256()
    with path.open("rb") as f:
        for block in iter(lambda: f.read(1024 * 1024), b""):
            h.update(block)
    return h.hexdigest()


def source_manifest(n):
    out = {}
    for row in (HERE / "logs" / ("T-" + LABEL[n] + ".sha256")).read_text().splitlines():
        sha, name = row.split("  ")
        require(re.fullmatch(r"T/(?:\w+/)*\w+\.lean", name) and name not in out, name)
        require(re.fullmatch(r"[0-9a-f]{64}", sha), name)
        out[name] = sha
    return out


def groups(n, manifest):
    records = json.loads((HERE / "assets.json").read_text())
    for k in range(7, n + 1):
        # The packaging order is numeric by chapter and then by cell/page.
        files = sorted((p for p in manifest if PAGE.fullmatch(p) and p.startswith(f"T/Tab{k}/")),
                       key=lambda p: list(map(int, re.findall(r"\d+", p))))
        part = 0
        for rec in (row for row in records if row["n"] == k):
            part += 1
            require(rec["asset"] == f"cells-{k:02d}-{part:03d}.tar.xz", "Invalid part order")
            count = rec["modules"]
            require(0 < count <= len(files), "Invalid module count")
            yield rec, files[:count]
            files = files[count:]
        require(not files, f"Missing asset index entries for N={k}")


def archive(rec, cache, offline):
    name = rec["asset"]
    path = cache / name
    if not path.exists():
        require(not offline, f"Offline cache is missing {name}")
        cache.mkdir(parents=True, exist_ok=True)
        with tempfile.TemporaryDirectory(dir=cache) as work:
            temp = Path(work) / name
            for attempt in range(3):
                print(f"Downloading {name} ({rec['bytes']:,} bytes)", flush=True)
                temp.unlink(missing_ok=True)
                url = f"https://github.com/{REPO}/releases/download/{TAG}/{name}"
                try:
                    with urllib.request.urlopen(url, timeout=120) as stream, temp.open("xb") as output:
                        shutil.copyfileobj(stream, output, 1024 * 1024)
                except (OSError, urllib.error.URLError) as error:
                    print(f"Download error for {name}: {error}", flush=True)
                if temp.is_file() and temp.stat().st_size == rec["bytes"] and digest(temp) == rec["sha256"]:
                    temp.rename(path)
                    break
                if attempt < 2:
                    time.sleep(3 * (attempt + 1))
            require(path.is_file(), f"Download failed: {name}. Check network access or supply --cache with --offline.")
    require(path.is_file() and path.stat().st_size == rec["bytes"] and digest(path) == rec["sha256"],
            f"Invalid cached archive: {path}. Move it aside before retrying.")
    return path


def source(name):
    path = HERE / name
    require(path.resolve() == path, f"Refusing symbolic link in {name}")
    return path


def expand(path, expected, manifest):
    missing = set(expected)
    with tarfile.open(path, mode="r|xz", bufsize=256 * 1024) as archive_file:
        for entry in archive_file:
            name = entry.name
            require(entry.isfile() and name in missing and 0 < entry.size <= 4 * 1024**2,
                    f"Unexpected tar member: {name}")
            data = archive_file.extractfile(entry).read()
            require(hashlib.sha256(data).hexdigest() == manifest[name], f"Wrong source SHA-256: {name}")
            dest = source(name)
            if dest.exists():
                require(digest(dest) == manifest[name], f"Local file differs, refusing to replace: {name}")
            else:
                dest.parent.mkdir(parents=True, exist_ok=True)
                with dest.open("xb") as f:
                    f.write(data)
            missing.remove(name)
    require(not missing, f"Incomplete archive: {path}")


def main():
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument("n", type=int, choices=LABEL, nargs="?", default=10)
    p.add_argument("--cache", type=Path, default=HERE / ".assets")
    p.add_argument("--offline", action="store_true", help="use only files in the local cache")
    p.add_argument("--check", action="store_true", help="check expanded source hashes without downloading or writing")
    a = p.parse_args()
    files = source_manifest(a.n)
    if not a.check:
        for rec, names in groups(a.n, files):
            if all(source(f).is_file() for f in names):
                continue
            path = archive(rec, a.cache.resolve(), a.offline)
            print(f"Checking {path.name}: {len(names)} modules", flush=True)
            expand(path, names, files)
    for name, sha in files.items():
        f = source(name)
        require(f.is_file() and digest(f) == sha, f"Missing or modified source: {name}")
    print(f"SHA-256 OK: {len(files)} T modules for T.{LABEL[a.n]}. This did not run Lean.")


if __name__ == "__main__":
    main()
