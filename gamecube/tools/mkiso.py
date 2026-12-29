#!/usr/bin/env python3
"""Make a bootable GameCube disc image: mkiso.py [--e3] [--garbage] [--full] OUT.gcm PROGRAM.dol [ROM.z64] [NAME=FILE ...]

The disc has the 74 files of the ROM under their names in config/files.txt, not the ROM itself. NAME=FILE puts another file in
the place of one of them, or adds one: TEX1.bin=my_textures.bin. Every file starts at a multiple of 8 KiB, the block size of
src/os_rom.c, so that neighbours can be read in one go. --e3 is for the ROM with the files of the E3 2002 disc: another id and
name, so that loaders keep the two apart. --garbage makes a disc for tests that fills the memory with
random numbers first, because emulators start with zeros and the console does not. --full adds the
empty rest of the disc; loaders and the emulator Dolphin do not need it."""
import hashlib
import itertools
import os
import struct
import subprocess
import sys
import tempfile
from pathlib import Path

HERE = Path(__file__).resolve().parent.parent
TITLES = {False: (b"DPLE01", b"Dinosaur Planet", b"fixed version"),        # os_file.c knows these ids, too
          True: (b"DPEE01", b"Dinosaur Planet (E3 2002)", b"fixed version with files of 2002")}
DISC_SIZE = 1459978240
sys.path.insert(0, str(HERE.parent / "tools"))
from dino.rom import FileSystem, file_names  # noqa: E402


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


def files_of(rom):
    fs = FileSystem(rom)
    return {name: fs.read(i) for i, (name, _) in enumerate(file_names())}


def build_id(rom):
    """BUILD.id: a program and a disc of different builds do not fit together. Changed files do not change it."""
    return hashlib.sha256(rom).digest()


def logo(files):
    """The logo of the title screen (texture 705 of TEX0) -> rows of (r, g, b, a), without its empty and nearly empty edges: then the
    part one can see is exactly in the middle of the banner"""
    from dino import media
    from dino.assets import Assets
    assets = Assets({n: files[n] for n in ("TEX0.bin", "TEX0.tab")})
    raw = next(itertools.islice(assets.textures("TEX0"), 705, None))[0]
    w, h, data = media.texture_rgba(assets.texture(raw))
    rows = [[tuple(data[4 * (y * w + x):4 * (y * w + x) + 4]) for x in range(w)] for y in range(h)]
    ys = [y for y in range(h) if sum(p[3] > 64 for p in rows[y]) > 7]
    xs = [x for x in range(w) if sum(row[x][3] > 64 for row in rows) > 5]
    return [row[xs[0]:xs[-1] + 1] for row in rows[ys[0]:ys[-1] + 1]]


def banner(picture, title, version):
    """opening.bnr, which loaders show in their menus: 96 x 32 pixels (RGB5A3, tiles of 4 x 4) and texts"""
    h, w = len(picture), len(picture[0])
    scale = max(w / 94, h / 30)                 # source pixels for each pixel
    wide, high = (2 * round(n / scale / 2) for n in (w, h))     # even, so that the edges on both sides are the same
    left, top = (96 - wide) // 2, (32 - high) // 2

    def pixel(x, y):
        """the average of 4 x 4 points, on a blue gradient"""
        total = [0, 0, 0]
        for k in range(16):
            u, v = (x + (k % 4 + 0.5) / 4 - left) * w / wide, (y + (k // 4 + 0.5) / 4 - top) * h / high
            r, g, b, a = picture[int(v)][int(u)] if 0 <= u < w and 0 <= v < h else (0, 0, 0, 0)
            for i, (c, back) in enumerate(((r, 70 - 2 * y), (g, 150 - 4 * y), (b, 235 - 4 * y))):
                total[i] += (c * a + back * (255 - a)) / 255
        r, g, b = (min(31, int(t / 16 / 8 + 0.5)) for t in total)
        return 0x8000 | r << 10 | g << 5 | b

    image = b"".join(struct.pack(">H", pixel(t % 24 * 4 + k % 4, t // 24 * 4 + k // 4)) for t in range(192) for k in range(16))
    texts = ((title, 0x20), (b"", 0x20), (title, 0x40), (b"", 0x40), (b"The Nintendo 64 game of 2000 on the GameCube,\n" + version, 0x80))
    return b"BNR1".ljust(0x20, b"\0") + image + b"".join(t.ljust(n, b"\0") for t, n in texts)


def build(out, dol, rom=None, changes=(), garbage=False, full=False, e3=False):
    game_id, title, version = TITLES[e3]
    program = Path(dol).read_bytes()
    files = {}
    if rom:
        files = files_of(rom)
        files = {"opening.bnr": banner(logo(files), title, version), "BUILD.id": build_id(rom)} | files
    files = list((files | {name: Path(path).read_bytes() for name, path in changes}).items())
    names, entries = bytearray(), []
    dol_at = 0x10000
    fst_at = align(dol_at + len(program), 0x800)
    size = 12 * (len(files) + 1) + sum(len(n) + 1 for n, _ in files)
    pos = align(fst_at + size, 0x2000)
    for name, data in files:
        entries.append((len(names), pos, len(data)))
        names += name.encode() + b"\0"
        pos = align(pos + entries[-1][2], 0x2000)
    fst = struct.pack(">3I", 0x01000000, 0, len(files) + 1) + b"".join(struct.pack(">3I", *e) for e in entries) + names
    offsets, addresses, sizes = (struct.unpack_from(">18I", program, a) for a in (0, 0x48, 0x90))
    entry = struct.unpack_from(">I", program, 0xE0)[0]
    fst_ram = 0x81700000 - align(len(fst), 32)
    table = struct.pack(">3I", fst_ram, align(len(fst), 32), entry)
    table += b"".join(struct.pack(">3I", a, align(s, 32), dol_at + o) for o, a, s in zip(offsets, addresses, sizes) if s)
    table += struct.pack(">3I", fst_ram, align(len(fst), 32), fst_at) + bytes(12)
    loader = apploader(table, garbage)
    head = bytearray(0x440)
    head[:6] = game_id
    struct.pack_into(">I", head, 0x1C, 0xC2339F3D)
    head[0x20:0x20 + len(title)] = title
    struct.pack_into(">7I", head, 0x420, dol_at, fst_at, len(fst), len(fst), fst_ram, entries[0][1], pos - entries[0][1])
    with open(out, "wb") as f:
        f.write(head)
        f.write(struct.pack(">II16xI", 0, 0x1800000, 1))    # memory size, region: USA
        f.seek(0x2440)
        f.write(b"2026/01/01".ljust(16, b"\0") + struct.pack(">3I4x", 0x81200000, len(loader), 0) + loader)
        f.seek(dol_at)
        f.write(program)
        f.seek(fst_at)
        f.write(fst)
        for (_, data), (_, at, _) in zip(files, entries):
            f.seek(at)
            f.write(data)
        f.truncate(DISC_SIZE if full else pos)


if __name__ == "__main__":
    garbage = "--garbage" in sys.argv
    full = "--full" in sys.argv
    e3 = "--e3" in sys.argv
    args = [a for a in sys.argv[1:] if a not in ("--garbage", "--full", "--e3")]
    if len(args) < 2:
        raise SystemExit(__doc__)
    roms = [a for a in args[2:] if "=" not in a]
    build(args[0], args[1], Path(roms[0]).read_bytes() if roms else None, [a.split("=", 1) for a in args[2:] if "=" in a],
          garbage, full, e3)
