#!/usr/bin/env python3
"""Refuse to publish game data or third-party reference material.

Looks at everything git tracks or has staged.  Run by 'make check' and by the
pre-push hook ('make hooks')."""
import hashlib
import subprocess
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).parent))
from dino.rom import ROOT  # noqa: E402

BAD_SUFFIX = {".z64", ".n64", ".v64", ".rom", ".7z", ".zip", ".iso", ".gcm", ".dol", ".bin", ".tab", ".html", ".htm",
              ".thp", ".h4m", ".mp3", ".wav"}
OK_SUFFIX = {".s", ".inc", ".ld", ".py", ".md", ".mediawiki", ".txt", ".yaml", ".json", ".svg", ""}
# Source code of the GameCube port, only in its own folder. Its translated game code stays in build/.
PORT_SUFFIX = {".c", ".h", ".sh"}
# Patches are differences to the user's own ROM. A big one would mean that game data slipped in.
PATCH_LIMIT = 1 << 20
# sha1 of lower-cased words that must not appear, so the list does not contain them itself
BAD_WORDS = {
    "dd807ebf3b6ebd172bd91eafe7243cff729b3b89",
    "9630bb73d1ae1b0d0bef813d10fdffeed4c8d429",
}


def main():
    out = subprocess.run(["git", "ls-files", "-z", "--cached", "--others", "--exclude-standard"],
                         cwd=ROOT, capture_output=True, check=True).stdout
    errors = []
    for name in filter(None, out.decode().split("\0")):
        p = ROOT / name
        if not p.is_file():
            continue
        if name.startswith("patches/") and p.suffix == ".bps":
            if p.stat().st_size > PATCH_LIMIT:
                errors.append(f"{name}: too big for a patch")
            continue
        ok = OK_SUFFIX | PORT_SUFFIX if name.startswith("gamecube/") else OK_SUFFIX
        if p.suffix.lower() in BAD_SUFFIX or p.suffix.lower() not in ok:
            errors.append(f"{name}: file type is not allowed in the repository")
            continue
        data = p.read_bytes()
        if b"\0" in data:
            errors.append(f"{name}: binary data")
        if p.suffix in (".s", ".inc"):
            continue
        words = "".join(c if c.isalnum() else " " for c in data.decode("utf-8").lower()).split()
        if any(hashlib.sha1(w.encode()).hexdigest() in BAD_WORDS for w in set(words)):
            errors.append(f"{name}: contains a blocked word")
    if errors:
        raise SystemExit("\n".join(errors))
    print("repository check: OK")


if __name__ == "__main__":
    main()
