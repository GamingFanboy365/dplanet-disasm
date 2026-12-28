#!/usr/bin/env python3
"""Put the ROM together from the linked core, the packed DLLs and bin/."""
import hashlib
import os
import re
import struct
import subprocess
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).parent))
from dino import elf  # noqa: E402
from dino.rom import BASEROM_SHA1, CORE_ROM, FS_BASE, FST_ROM, ROM_SIZE, ROOT, file_names  # noqa: E402

CROSS = os.environ.get("CROSS", "mips-linux-gnu-")


def import_table():
    """DLLSIMPORTTAB.bin, from the addresses in the linked core."""
    nm = subprocess.run([CROSS + "nm", "build/core.elf"], cwd=ROOT, capture_output=True, text=True, check=True)
    addr = {p[2]: int(p[0], 16) for p in map(str.split, nm.stdout.splitlines()) if len(p) == 3}
    out = []
    for m in re.finditer(r"^\.set IMPORT_(\w+), 0x([0-9A-F]+)$",
                         (ROOT / "include/imports.inc").read_text(), re.M):
        idx = int(m[2], 16)
        assert idx == len(out) + 1
        name = m[1] if m[1] in addr else m[1].removesuffix(f"_{idx}")
        out.append(addr[name])
    return struct.pack(f">{len(out)}I", *out)


def main():
    core = elf.sections((ROOT / "build/core.elf").read_bytes())[".core"][1]
    assert CORE_ROM + len(core) <= FST_ROM, "core grew past the file table"
    rebuilt = {
        "DLLS.bin": (ROOT / "build/DLLS.bin").read_bytes(),
        "DLLS.tab": (ROOT / "build/DLLS.tab").read_bytes(),
        "DLLSIMPORTTAB.bin": import_table(),
    }
    offsets, body = [0], b""
    parts = []
    for name, _ in file_names():
        data = rebuilt.get(name)
        if data is None:
            data = (ROOT / "bin/assets" / name).read_bytes()
        parts.append(data)
        offsets.append(offsets[-1] + len(data))
    body = b"".join(parts)
    rom = bytearray(b"\xff" * ROM_SIZE)

    def put(at, data):
        rom[at:at + len(data)] = data

    put(0, (ROOT / "bin/boot.bin").read_bytes())
    put(CORE_ROM, core.ljust(FST_ROM - CORE_ROM, b"\0"))
    put(FST_ROM, struct.pack(f">{len(offsets) + 1}I", len(parts), *offsets).ljust(FS_BASE - FST_ROM, b"\0"))
    put(FS_BASE, body)
    put(FS_BASE + len(body), (ROOT / "bin/leftovers.bin").read_bytes())
    assert len(rom) == ROM_SIZE
    (ROOT / "build/dino.z64").write_bytes(rom)
    sha = hashlib.sha1(rom).hexdigest()
    ok = sha == BASEROM_SHA1
    print(f"build/dino.z64: sha1 {sha}: {'OK, matches' if ok else 'DIFFERS from'} the original ROM")
    if not ok:
        base = ROOT / "baserom.z64"
        if base.exists():
            a = base.read_bytes()
            bad = [i for i in range(0, ROM_SIZE, 4) if a[i:i + 4] != rom[i:i + 4]]
            print(f"{len(bad)} words differ, first at " + ", ".join(f"0x{i:X}" for i in bad[:8]))
        sys.exit(1)


if __name__ == "__main__":
    main()
