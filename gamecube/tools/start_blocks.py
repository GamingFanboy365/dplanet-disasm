#!/usr/bin/env python3
"""Makes start_blocks.txt, the list of what START.bin holds: start_blocks.py DISC.gcm LOG PICTURE [E3_DISC.gcm LOG PICTURE]

LOG is what a program built with DINO_GC_FLAGS=-DOS_BLOCKS writes with SYS_Report from its start until the title screen
has been there for some seconds: "block PICTURE NUMBER" for each block of 8 KiB that the game uses. PICTURE is the number of
the first picture that is not black. The list only saves time: a disc with other blocks, or none, works as well."""
import re
import struct
import sys
from pathlib import Path

import mkiso


def table(disc):
    """The first block of each file as the game counts them (src/os_file.c)"""
    with open(disc, "rb") as f:
        f.seek(0x424)
        at, size = struct.unpack(">2I", f.read(8))
        f.seek(at)
        fst = f.read(size)
    n = struct.unpack_from(">I", fst, 8)[0]
    sizes = {}
    for i in range(1, n):
        name, _, length = struct.unpack_from(">3I", fst, 12 * i)
        name = 12 * n + (name & 0xFFFFFF)
        sizes[fst[name:fst.index(b"\0", name)].decode()] = length
    block, out = 1, []
    for name, _ in mkiso.file_names():
        out.append((block, name))
        block += -(-sizes[name] // mkiso.BLOCK)
    return out


def ranges(numbers):
    out = []
    for n in sorted(numbers):
        if out and out[-1][1] == n - 1:
            out[-1][1] = n
        else:
            out.append([n, n])
    return " ".join(f"{a}-{b}" if b > a else f"{a}" for a, b in out)


def main():
    args = sys.argv[1:]
    if len(args) not in (3, 6):
        raise SystemExit(__doc__)
    text = "# Made by tools/start_blocks.py: the blocks of 8 KiB that the game uses until the title screen, by file\n"
    for e3, (disc, log, picture) in enumerate(zip(args[::3], args[1::3], args[2::3])):
        files, parts = table(disc), ({}, {})
        for m in re.finditer(r"block (\d+) (\d+)", Path(log).read_text(errors="replace")):
            block = int(m[2])
            start, name = [x for x in files if x[0] <= block][-1]
            parts[int(m[1]) >= int(picture)].setdefault(name, set()).add(block - start)
        for part, title in zip(parts, ("first picture", "title screen")):
            text += f"\n[{'e3 ' * e3}{title}]\n" + "".join(f"{name} {ranges(part[name])}\n" for _, name in files if name in part)
    (mkiso.HERE / "start_blocks.txt").write_text(text)


if __name__ == "__main__":
    main()
