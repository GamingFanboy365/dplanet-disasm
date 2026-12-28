#!/usr/bin/env python3
"""Take the assets out of your own copy of the Dinosaur Planet ROM.

    python3 tools/extract.py my_rom.z64                 everything, into extracted/
    python3 tools/extract.py my_rom.z64 -o somewhere    into another folder
    python3 tools/extract.py my_rom.z64 --only models,textures
    python3 tools/extract.py --list                     what the groups contain

Bring your own ROM: none is included, and what this writes is game data that must
not be shared.  Needs Python 3.9 or newer and nothing else.  See docs/extracting.md.
"""
import argparse
import hashlib
import json
import os
import sys
import time
from concurrent.futures import ProcessPoolExecutor, as_completed
from pathlib import Path

sys.path.insert(0, str(Path(__file__).parent))
from dino.assets import Assets  # noqa: E402
from dino.export import EMPTY, GROUPS  # noqa: E402
from dino.rom import BASEROM, BASEROM_SHA1, CORE_END, CORE_ROM, FS_BASE, ROM_SIZE, ROOT, FileSystem, file_names  # noqa: E402


def read_rom(path, any_rom):
    """The ROM in its normal byte order, whatever order the dump has."""
    data = path.read_bytes()
    if data[:4] == b"\x37\x80\x40\x12":            # .v64: pairs swapped
        swapped = bytearray(len(data))
        swapped[0::2], swapped[1::2] = data[1::2], data[0::2]
        data = bytes(swapped)
    elif data[:4] == b"\x40\x12\x37\x80":          # .n64: groups of four reversed
        swapped = bytearray(len(data))
        for i in range(4):
            swapped[i::4] = data[3 - i::4]
        data = bytes(swapped)
    elif data[:4] != b"\x80\x37\x12\x40":
        raise SystemExit(f"{path} is not a Nintendo 64 ROM (unpack it first if it is an archive).")
    sha = hashlib.sha1(data).hexdigest()
    if sha != BASEROM_SHA1:
        message = f"{path} is not the unmodified ROM of 1 December 2000.\n  sha1 {sha}\n  want {BASEROM_SHA1}"
        if not any_rom:
            raise SystemExit(message + "\nA patched copy may still work: add --any-rom to try.")
        print("Warning: " + message)
        if len(data) != ROM_SIZE:
            raise SystemExit("The size is wrong too, so the files cannot be found.")
    return data


def work(rom_path, any_rom, out, group, part, parts):
    global ASSETS
    if "ASSETS" not in globals():
        fs = FileSystem(read_rom(rom_path, any_rom))
        ASSETS = Assets({n: fs.read(i) for i, n in enumerate(fs.names)})
    GROUPS[group][0](ASSETS, out, part, parts)
    return group


def main():
    p = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    p.add_argument("rom", nargs="?", type=Path, default=BASEROM, help="your ROM: .z64, .v64 or .n64 (default: baserom.z64)")
    p.add_argument("-o", "--out", type=Path, default=ROOT / "extracted", help="folder to write to (default: extracted)")
    p.add_argument("--only", default="", help="groups to extract, separated by commas (default: all)")
    p.add_argument("--jobs", type=int, default=os.cpu_count() or 1, help="processes to use")
    p.add_argument("--any-rom", action="store_true", help="also accept a patched ROM")
    p.add_argument("--list", action="store_true", help="show the groups and the ROM files each of them reads")
    args = p.parse_args()
    if args.list:
        for name, (_, _, files) in {"raw": (0, 0, "all 74 files as they are, and the parts outside them"), **GROUPS}.items():
            print(f"{name:11} {files}")
        print(f"{'(empty)':11} {EMPTY}")
        return
    groups = [g.strip() for g in args.only.split(",") if g.strip()] or ["raw", *GROUPS]
    unknown = set(groups) - {"raw", *GROUPS}
    if unknown:
        raise SystemExit(f"unknown group: {', '.join(sorted(unknown))}. --list shows them.")
    if not args.rom.exists():
        raise SystemExit(f"{args.rom} not found. Give the path of your own ROM.")
    start = time.monotonic()
    rom, out = read_rom(args.rom, args.any_rom), args.out.resolve()
    fs = FileSystem(rom)
    out.mkdir(parents=True, exist_ok=True)
    if "raw" in groups:
        (out / "raw").mkdir(exist_ok=True)
        for i, name in enumerate(fs.names):
            (out / "raw" / name).write_bytes(fs.read(i))
        (out / "raw/boot.bin").write_bytes(rom[:CORE_ROM])
        (out / "raw/core.bin").write_bytes(rom[CORE_ROM:CORE_END])
        (out / "raw/after_the_last_file.bin").write_bytes(rom[FS_BASE + fs.offsets[-1]:ROM_SIZE].rstrip(b"\xff"))
        print("raw", flush=True)
    jobs = max(1, args.jobs)
    tasks = [(g, k, n) for g in groups if g != "raw" for n in [2 * jobs if GROUPS[g][1] else 1] for k in range(n)]
    left = {g: sum(t[0] == g for t in tasks) for g in groups}
    with ProcessPoolExecutor(jobs) as pool:
        for f in as_completed([pool.submit(work, args.rom.resolve(), args.any_rom, out, *t) for t in tasks]):
            group = f.result()
            left[group] -= 1
            if not left[group]:
                print(group, flush=True)
    group_of = {name: g for g, (_, _, files) in GROUPS.items() for name in files.split()}
    save = [{"id": i, "file": name, "contents": what, "offset": f"0x{fs.span(i)[0]:X}", "size": len(fs.read(i)),
             "sha1": hashlib.sha1(fs.read(i)).hexdigest(), "group": group_of.get(name, "empty")}
            for i, (name, what) in enumerate(file_names())]
    (out / "rom_files.json").write_text(json.dumps(save, indent=1) + "\n")
    count = sum(1 for f in out.rglob("*") if f.is_file())
    print(f"{count} files in {out} after {time.monotonic() - start:.0f} s")


if __name__ == "__main__":
    main()
