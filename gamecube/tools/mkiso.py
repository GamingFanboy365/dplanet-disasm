#!/usr/bin/env python3
"""Make a bootable GameCube disc image: mkiso.py [--garbage] OUT.iso PROGRAM.dol [NAME=FILE ...]

Files are 32 KiB aligned, in the order given. --garbage makes a disc for tests that fills the memory with
random numbers first, because emulators start with zeros and the console does not."""
import os
import struct
import subprocess
import sys
import tempfile
from pathlib import Path

HERE = Path(__file__).resolve().parent.parent
GAME_ID, TITLE = b"DPLE01", b"Dinosaur Planet"
DISC_SIZE = 1459978240


def align(x, n):
    return (x + n - 1) & -n


def apploader(table, garbage):
    cross = os.environ.get("DEVKITPPC", "/opt/devkitpro/devkitPPC") + "/bin/powerpc-eabi-"
    with tempfile.TemporaryDirectory() as d:
        subprocess.run([cross + "as", "--defsym", f"GARBAGE={int(garbage)}", "-o", f"{d}/a.o", HERE / "asm/apploader.s"], check=True)
        subprocess.run([cross + "ld", "-Ttext", "0x81200000", "-o", f"{d}/a.elf", f"{d}/a.o"], check=True)
        subprocess.run([cross + "objcopy", "-O", "binary", "-j", ".text", f"{d}/a.elf", f"{d}/a.bin"], check=True)
        code = Path(f"{d}/a.bin").read_bytes()
    mark = struct.pack(">3I", 0x11111111, 0x22222222, 0x33333333)
    assert code.count(mark) == 1 and code.endswith(mark)
    return code[:-12] + table


def build(out, dol, files, garbage=False):
    program = Path(dol).read_bytes()
    names, entries = bytearray(), []
    dol_at = 0x10000
    fst_at = align(dol_at + len(program), 0x800)
    size = 12 * (len(files) + 1) + sum(len(n) + 1 for n, _ in files)
    pos = align(fst_at + size, 0x8000)
    for name, path in files:
        entries.append((len(names), pos, os.path.getsize(path)))
        names += name.encode() + b"\0"
        pos = align(pos + entries[-1][2], 0x8000)
    fst = struct.pack(">3I", 0x01000000, 0, len(files) + 1) + b"".join(struct.pack(">3I", *e) for e in entries) + names
    offsets, addresses, sizes = (struct.unpack_from(">18I", program, a) for a in (0, 0x48, 0x90))
    entry = struct.unpack_from(">I", program, 0xE0)[0]
    fst_ram = 0x81700000 - align(len(fst), 32)
    table = struct.pack(">3I", fst_ram, align(len(fst), 32), entry)
    table += b"".join(struct.pack(">3I", a, align(s, 32), dol_at + o) for o, a, s in zip(offsets, addresses, sizes) if s)
    table += struct.pack(">3I", fst_ram, align(len(fst), 32), fst_at) + bytes(12)
    loader = apploader(table, garbage)
    head = bytearray(0x440)
    head[:6] = GAME_ID
    struct.pack_into(">I", head, 0x1C, 0xC2339F3D)
    head[0x20:0x20 + len(TITLE)] = TITLE
    struct.pack_into(">5I", head, 0x420, dol_at, fst_at, len(fst), len(fst), fst_ram)
    with open(out, "wb") as f:
        f.write(head)
        f.write(struct.pack(">II16xI", 0, 0x1800000, 1))    # memory size, region: USA
        f.seek(0x2440)
        f.write(b"2026/01/01".ljust(16, b"\0") + struct.pack(">3I4x", 0x81200000, len(loader), 0) + loader)
        f.seek(dol_at)
        f.write(program)
        f.seek(fst_at)
        f.write(fst)
        for (_, path), (_, at, _) in zip(files, entries):
            f.seek(at)
            f.write(Path(path).read_bytes())
        f.truncate(DISC_SIZE)


if __name__ == "__main__":
    garbage = "--garbage" in sys.argv
    args = [a for a in sys.argv[1:] if a != "--garbage"]
    if len(args) < 2:
        raise SystemExit(__doc__)
    build(args[0], args[1], [a.split("=", 1) for a in args[2:]], garbage)
