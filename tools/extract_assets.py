#!/usr/bin/env python3
"""Copy everything that is not disassembled out of baserom.z64 into bin/.

bin/ is git-ignored: game data never goes into the repository."""
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).parent))
from dino.rom import CORE_ROM, FS_BASE, FST_ROM, ROM_SIZE, ROOT, FileSystem, load_baserom  # noqa: E402

REBUILT = {"DLLS.bin", "DLLS.tab", "DLLSIMPORTTAB.bin"}


def main():
    rom = load_baserom()
    fs = FileSystem(rom)
    out = ROOT / "bin"
    (out / "assets").mkdir(parents=True, exist_ok=True)
    (out / "boot.bin").write_bytes(rom[:CORE_ROM])
    for i, name in enumerate(fs.names):
        # originals of the rebuilt files are kept too, for comparison
        (out / "assets" / name).write_bytes(fs.read(i))
    end = FS_BASE + fs.offsets[-1]
    tail = rom[end:ROM_SIZE].rstrip(b"\xff")
    tail += b"\xff" * (-(end + len(tail)) % 16)
    (out / "leftovers.bin").write_bytes(tail)
    gap = rom[FST_ROM + 4 * (fs.count + 2):FS_BASE]
    assert not any(gap), "unexpected data between the file table and the files"
    print(f"bin/: {fs.count} files, 0x{len(tail):X} bytes after the last file")


if __name__ == "__main__":
    main()
