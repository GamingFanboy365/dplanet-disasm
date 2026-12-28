#!/usr/bin/env python3
"""Assemble asm/dlls/*.s, link each one and pack DLLS.bin / DLLS.tab."""
import os
import struct
import subprocess
import sys
from concurrent.futures import ThreadPoolExecutor
from pathlib import Path

sys.path.insert(0, str(Path(__file__).parent))
from dino import dll, elf  # noqa: E402
from dino.rom import ROOT  # noqa: E402

CROSS = os.environ.get("CROSS", "mips-linux-gnu-")
AS = [CROSS + "as", "-EB", "-mips3", "-mabi=32", "-G0", "-no-pad-sections", "-I", "include"]
LD = [CROSS + "ld", "-EB", "-T", "tools/dll.ld", "--no-check-sections", "--no-warn-mismatch"]
BANKS = 0x67, 0xB9, 0, 0xD1
INC = [ROOT / "include/dll.inc", ROOT / "include/imports.inc", ROOT / "tools/dll.ld"]


def build(src, folder=ROOT / "build/dlls"):
    obj = folder / (src.stem + ".o")
    out = obj.with_suffix(".elf")
    if not out.exists() or out.stat().st_mtime < max(p.stat().st_mtime for p in [src, *INC]):
        for cmd in ([*AS, "-o", obj, src], [*LD, "-o", out, obj]):
            r = subprocess.run(cmd, cwd=ROOT, capture_output=True, text=True)
            if r.returncode:
                out.unlink(missing_ok=True)
                return src, None, 0, r.stderr
    sec = elf.sections(out.read_bytes())
    blob = b"".join(sec[n][1] for n in (".hdr", ".code", ".gotrel", ".ro", ".dat") if n in sec)
    blob += bytes(-len(blob) % 16)
    return src, blob, sec.get(".zero", (0, b""))[0], None


def build_all():
    (ROOT / "build/dlls").mkdir(parents=True, exist_ok=True)
    srcs = sorted((ROOT / "asm/dlls").glob("*.s"))
    with ThreadPoolExecutor(os.cpu_count()) as pool:
        res = list(pool.map(build, srcs))
    bad = [(s.name, e) for s, b, _, e in res if b is None]
    for name, err in bad[:20]:
        print(f"{name}:\n{err[:1500]}", file=sys.stderr)
    if bad:
        raise SystemExit(f"{len(bad)} DLLs failed to build")
    return res


def pack(res, tab_size, banks):
    """DLLS.tab: bank bases, then (offset, bss size) per DLL, -1 terminated."""
    data, tab = b"", list(banks)
    for k, (src, blob, bss, _) in enumerate(res):
        assert int(src.name[:3]) == k + 1, f"DLL {k + 1} is missing"
        tab += [len(data), bss]
        data += blob
    tab += [len(data), 0]
    tab += [dll.NONE] * (tab_size // 4 - len(tab))
    return data, struct.pack(f">{len(tab)}I", *tab)


def main():
    res = build_all()
    data, tab = pack(res, 0x1900, BANKS)
    (ROOT / "build/DLLS.bin").write_bytes(data)
    (ROOT / "build/DLLS.tab").write_bytes(tab)
    print(f"build/DLLS.bin: {len(res)} DLLs, 0x{len(data):X} bytes")


if __name__ == "__main__":
    main()
