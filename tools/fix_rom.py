#!/usr/bin/env python3
"""Build the fixed version: build/fixed/dino.z64 and patches/dinosaur_planet_fixed.bps

    python3 tools/fix_rom.py                 all fixes, and Sabre in place of Fox
    python3 tools/fix_rom.py --only TEXT     only fixes with TEXT in their name (for tests)
    python3 tools/fix_rom.py --list
    python3 tools/fix_rom.py --disc DISC     with the newer files of the E3 2002 disc on top (docs/kiosk_rom.md):
                                             build/fixed_disc/dino.z64 and build/fixed_disc/dinosaur_planet_fixed_e3.bps

Needs a finished 'make'. Code fixes are in fixes/*.s, changes to data in tools/dino/restore.py."""
import argparse
import struct
import subprocess
import sys
from functools import partial
from pathlib import Path

sys.path.insert(0, str(Path(__file__).parent))
import bps  # noqa: E402
import build_dlls  # noqa: E402
import build_rom  # noqa: E402
from dino import e3, elf, fixes, restore  # noqa: E402
from dino.rom import CORE_ROM, FS_BASE, FST_ROM, ROM_SIZE, ROOT, FileSystem, file_names, load_baserom  # noqa: E402
from emulator import header_crc  # noqa: E402
from kiosk_rom import Disc  # noqa: E402

OUT = ROOT / "build/fixed"
PATCH = ROOT / "patches/dinosaur_planet_fixed.bps"
OUT_DISC = ROOT / "build/fixed_disc"        # not in patches/: this patch holds newer code and data of Rare's


def run(*cmd):
    r = subprocess.run([str(c) for c in cmd], cwd=ROOT, capture_output=True, text=True)
    if r.returncode:
        raise SystemExit(f"{cmd[0]} failed for {cmd[-1]}\n{r.stderr[:3000]}")


def core(parts):
    """The core with its fixes. Nothing in it may move, so every fix keeps its length."""
    objects, changed = [], {}
    OUT.mkdir(parents=True, exist_ok=True)
    sources = sorted([*(ROOT / "asm/core").glob("*.s"), *(ROOT / "asm/core/data").glob("*.s")])
    texts = {}
    for part in parts:
        needle = f" {part[1]:08X} "
        for src in sources:
            if src not in texts:
                texts[src] = src.read_text()
            if needle in texts[src]:
                changed.setdefault(src, []).append(part)
                break
        else:
            raise SystemExit(f"core {part[1]:X}: no such address")
    for src in sources:
        name = src.relative_to(ROOT).with_suffix(".o")
        if src not in changed:
            objects.append(ROOT / "build" / name)
            continue
        new, obj = OUT / name.with_suffix(".s"), OUT / name
        new.parent.mkdir(parents=True, exist_ok=True)
        new.write_text(fixes.apply(texts[src], changed[src], fixes.CORE_OP, name, fixed_length=True))
        run(build_rom.CROSS + "as", "-EB", "-march=vr4300", "-mabi=32", "-G0", "-I", "include", "-I", ".", "-o", obj, new)
        objects.append(obj)
    out = OUT / "core.elf"
    scripts = ["tools/core.ld", "tools/hardware_regs.ld", "asm/core/undefined_syms.ld", "asm/core/undefined_funcs.ld"]
    run(build_rom.CROSS + "ld", "-EB", *(x for s in scripts for x in ("-T", s)), "--no-warn-mismatch", "-o", out,
        *sorted(objects, key=lambda p: str(p).split("asm/core/")[1]))
    data = elf.sections(out.read_bytes())[".core"][1]
    old = elf.sections((ROOT / "build/core.elf").read_bytes())[".core"][1]
    if len(data) != len(old):
        raise SystemExit("the core changed its length")
    return data


def dlls(parts, more=None):
    """DLLS.bin and DLLS.tab; returns the places of the unchanged DLLs too. more(result) may exchange modules."""
    by_dll = {}
    for part in parts:
        by_dll.setdefault(part[0], []).append(part)
    result = build_dlls.build_all()
    old = [len(blob) for _, blob, _, _ in result]
    folder = OUT / "dlls"
    folder.mkdir(parents=True, exist_ok=True)
    for number, some in by_dll.items():
        src = result[number - 1][0]
        new = folder / src.name
        new.write_text(fixes.apply(src.read_text(), some, fixes.DLL_OP, src.stem))
        _, blob, bss, error = build_dlls.build(new, folder)
        if blob is None:
            raise SystemExit(f"{new}\n{error[:3000]}")
        result[number - 1] = src, blob, bss, None
    if more:
        more(result)
    data, tab = build_dlls.pack(result, 0x1920 if more else 0x1900, build_dlls.BANKS)
    moves, a, b = [], 0, 0
    for (_, blob, _, _), size in zip(result, old):
        moves.append((b, b + len(blob), a))
        a, b = a + size, b + len(blob)
    return data, tab, moves


def main():
    p = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    p.add_argument("--only", help="use only the fixes whose name contains this text")
    p.add_argument("--list", action="store_true", help="show the names of all fixes")
    p.add_argument("--no-patch", action="store_true", help="do not write the BPS file")
    p.add_argument("--disc", type=Path, help="image of the E3 2002 disc (.iso or .gcm)")
    p.add_argument("--out", type=Path)
    args = p.parse_args()
    args.out = args.out or (OUT_DISC if args.disc else OUT) / "dino.z64"
    code = fixes.read_all()
    data = restore.ALL
    if args.list:
        print(*[f["Fix"] for f in code], *data, sep="\n")
        return
    if args.only is not None:
        always = "Starts on any cartridge"
        code = [f for f in code if args.only.lower() in f["Fix"].lower() or f["Fix"] == always]
        data = {k: v for k, v in data.items() if args.only.lower() in k.lower()}

    source = load_baserom()
    parts = [part for f in code for part in f.parts]
    new_core = core([x for x in parts if x[0] == "core"])
    disc = Disc(args.disc) if args.disc else None

    def newer(result):
        used, fixed, _ = e3.modules(source, disc, code, result, build_dlls.build, OUT_DISC / "dlls")
        print(f"disc: {len(used)} newer or new code modules, fixes carried over to {len(fixed)} of them")

    new_dlls, new_tab, moves = dlls([x for x in parts if x[0] != "core"], newer if disc else None)
    names = [n for n, _ in file_names()]
    files = {n: (ROOT / "bin/assets" / n).read_bytes() for n in names if (ROOT / "bin/assets" / n).exists()}
    old_dlls = (ROOT / "build/DLLS.bin").read_bytes()
    old = dict(files, **{"DLLS.bin": old_dlls, "DLLS.tab": (ROOT / "build/DLLS.tab").read_bytes(),
                         "DLLSIMPORTTAB.bin": build_rom.import_table()})
    files = dict(old, **{"DLLS.bin": new_dlls, "DLLS.tab": new_tab})
    inner = {"DLLS.bin": moves}
    if disc:
        from_disc, texts = e3.data_files(FileSystem(source), disc)
        files.update(from_disc)
        print(f"disc: {len(from_disc) - 1} newer data files, {texts} corrected texts")
        data = {k: partial(v, place=e3.clip) if v is restore.sabre_voices else v for k, v in data.items()}
    for change in data.values():
        change(files, inner)

    rom = bytearray(source)
    rom[CORE_ROM:CORE_ROM + len(new_core)] = new_core
    offsets, hints, a, body = [0], [], 0, bytearray()
    for n in names:
        start = len(body)
        body += files[n]
        body += bytes(-len(body) % 2)
        for x, y, was in inner.get(n, [(0, len(files[n]), 0)]):
            hints.append((FS_BASE + start + x, FS_BASE + start + y, FS_BASE + a + was))
        a += len(old[n])
        offsets.append(len(body))
    if FS_BASE + len(body) > ROM_SIZE:
        raise SystemExit("the files do not fit into the ROM")
    rom[FST_ROM + 4:FST_ROM + 4 + 4 * len(offsets)] = struct.pack(f">{len(offsets)}I", *offsets)
    rom[FS_BASE:FS_BASE + len(body)] = body
    assert len(rom) == ROM_SIZE
    rom[0x10:0x18] = header_crc(rom)
    args.out.parent.mkdir(parents=True, exist_ok=True)
    args.out.write_bytes(rom)
    print(f"{args.out}: {len(code)} fixes in code, {len(data)} changes to data")
    if args.only is None and not args.no_patch:
        path = PATCH
        if disc:
            path, hints = OUT_DISC / "dinosaur_planet_fixed_e3.bps", e3.moved(source, bytes(rom))
        patch = bps.create(source, bytes(rom), hints, periods=[78])     # a frame of speech
        if bps.apply(source, patch) != rom:
            raise SystemExit("the patch does not give the same ROM")
        path.parent.mkdir(exist_ok=True)
        path.write_bytes(patch)
        print(f"{path.relative_to(ROOT)}: {len(patch)} bytes")


if __name__ == "__main__":
    main()
