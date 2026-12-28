"""ROM layout knowledge shared by every tool.

Everything here was read out of the ROM itself; see docs/rom_layout.md.
"""
import hashlib
import struct
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
BASEROM = ROOT / "baserom.z64"
BASEROM_SHA1 = "cb9760b49198f7b754593a01c8ed642211caacde"

ROM_SIZE = 0x4000000

# Core executable (loaded by IPL3 at boot).
CORE_ROM = 0x1000
CORE_VRAM = 0x80000400
CORE_TEXT_END = 0x8A350  # end of CPU code, RSP microcode text follows
CORE_DATA = 0x8D100
CORE_RODATA = 0x98E10
CORE_END = 0xA4970
BSS_VRAM = 0x800A3D70
BSS_SIZE = 0x30600

# "File system": a count, then count + 1 offsets relative to FS_BASE.
FST_ROM = 0xA4970
FS_BASE = 0xA4AA0


def u32(b, o):
    return struct.unpack_from(">I", b, o)[0]


def u16(b, o):
    return struct.unpack_from(">H", b, o)[0]


def s32(v):
    return v - (1 << 32) if v & 0x80000000 else v


def core_vram(rom):
    return rom - CORE_ROM + CORE_VRAM


def core_rom(vram):
    return vram - CORE_VRAM + CORE_ROM


def load_baserom(path=None):
    path = Path(path) if path else BASEROM
    if not path.exists():
        raise SystemExit(
            f"{path} not found.\nPut an unmodified dump there (sha1 {BASEROM_SHA1})."
        )
    data = path.read_bytes()
    sha = hashlib.sha1(data).hexdigest()
    if sha != BASEROM_SHA1:
        raise SystemExit(
            f"{path}: wrong ROM (sha1 {sha}, wanted {BASEROM_SHA1}).\n"
            "Use the original 'rom' file, not 'rom_crack.z64'."
        )
    return data


def file_names():
    """config/files.txt -> list of (name, description), indexed by file id."""
    out = []
    for line in (ROOT / "config/files.txt").read_text().splitlines():
        line = line.split("#", 1)
        body = line[0].split()
        if len(body) != 2:
            continue
        idx, name = int(body[0], 16), body[1]
        assert idx == len(out), f"config/files.txt: ids out of order at {name}"
        out.append((name, line[1].strip() if len(line) > 1 else ""))
    return out


class FileSystem:
    def __init__(self, rom):
        self.rom = rom
        self.count = u32(rom, FST_ROM)
        self.offsets = [u32(rom, FST_ROM + 4 + 4 * i) for i in range(self.count + 1)]
        self.names = [n for n, _ in file_names()]
        assert len(self.names) == self.count

    def span(self, ident):
        i = self.names.index(ident) if isinstance(ident, str) else ident
        return FS_BASE + self.offsets[i], FS_BASE + self.offsets[i + 1]

    def read(self, ident):
        a, b = self.span(ident)
        return self.rom[a:b]
