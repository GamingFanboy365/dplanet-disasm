"""Pack a program (.dol): it becomes half as large and unpacks itself (asm/unpack.s, asm/unpack.c). pack.py IN.dol OUT.dol"""
import os
import struct
import subprocess
import sys
import tempfile
import zlib
from pathlib import Path

ASM = Path(__file__).resolve().parents[1] / "asm"
PLACE = 0x80A00000                      # behind the program, below everything that loaders use for themselves
LIMIT = 0x81200000


def pack(dol):
    cc = os.environ["DEVKITPPC"] + "/bin/powerpc-eabi-"
    offsets, addresses, sizes = (struct.unpack_from(">18I", dol, a) for a in (0, 0x48, 0x90))
    bss, bss_size, entry = struct.unpack_from(">3I", dol, 0xD8)
    parts = [(a, dol[o:o + s]) for o, a, s in zip(offsets, addresses, sizes) if s]
    start = min(a for a, _ in parts) & ~31
    image = bytearray((max(a + len(d) for a, d in parts) - start + 31) & ~31)
    for a, d in parts:
        image[a - start:a - start + len(d)] = d
    assert max(start + len(image), bss + bss_size) <= PLACE
    squeeze = zlib.compressobj(9, zlib.DEFLATED, -15, 9)
    packed = squeeze.compress(bytes(image)) + squeeze.flush()
    with tempfile.TemporaryDirectory() as d:
        Path(d, "packed").write_bytes(struct.pack(">3I", start, len(image), entry) + packed + bytes(8))
        for name in ("unpack", "start"):
            subprocess.run([cc + "as", "-mgekko", "-mregnames", "-o", f"{d}/{name}.o", "-"], check=True, text=True,
                           input=(ASM / f"{name}.s").read_text().replace("PACKED", f'"{d}/packed"'))
        subprocess.run([cc + "gcc", "-O2", "-mcpu=750", "-meabi", "-msoft-float", "-msdata=none", "-ffreestanding", "-fno-builtin", "-Wall",
                        "-fno-tree-loop-distribute-patterns", "-c", "-o", f"{d}/code.o", str(ASM / "unpack.c")], check=True)
        Path(d, "ld").write_text("ENTRY(_start) SECTIONS { . = %#x; .text : { *(.first) *(.text*) *(.rodata*) *(.data*) . = ALIGN(32); }"
                                 " .bss : { bss = .; *(.bss*) *(COMMON) . = ALIGN(32); end = .; } /DISCARD/ : { *(*) } }" % PLACE)
        subprocess.run([cc + "ld", "-T", f"{d}/ld", "-o", f"{d}/elf", f"{d}/unpack.o", f"{d}/start.o", f"{d}/code.o"], check=True)
        subprocess.run([cc + "objcopy", "-O", "binary", "-j", ".text", f"{d}/elf", f"{d}/bin"], check=True)
        names = {n: int(a, 16) for a, _, n in (line.split() for line in subprocess.run(
            [cc + "nm", f"{d}/elf"], check=True, capture_output=True, text=True).stdout.splitlines())}
        code = Path(d, "bin").read_bytes()
    assert names["end"] <= LIMIT and len(code) % 32 == 0 and names["_start"] == PLACE
    head = bytearray(0x100)
    struct.pack_into(">I", head, 0, 0x100)
    struct.pack_into(">I", head, 0x48, PLACE)
    struct.pack_into(">I", head, 0x90, len(code))
    struct.pack_into(">3I", head, 0xD8, names["bss"], names["end"] - names["bss"], PLACE)
    return bytes(head) + code


if __name__ == "__main__":
    if len(sys.argv) != 3:
        raise SystemExit(__doc__)
    Path(sys.argv[2]).write_bytes(pack(Path(sys.argv[1]).read_bytes()))
