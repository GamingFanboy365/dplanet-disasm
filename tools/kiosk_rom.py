#!/usr/bin/env python3
"""Make a playable Dinosaur Planet ROM with the newer Nintendo 64 data of the
Star Fox Adventures demo disc of E3 2002.  See docs/kiosk_rom.md.

    tools/kiosk_rom.py DISC                     your ROM with the newer data of the disc
    tools/kiosk_rom.py DISC --build disc        all that the disc has for the Nintendo 64
    tools/kiosk_rom.py DISC --build converted   a trial: also landscapes turned back from the GameCube format
    tools/kiosk_rom.py DISC --check             compare what the disc gives back with your ROM
    tools/kiosk_rom.py DISC --list              only show what would come from where

DISC is your own image of the disc (game id GSAJ01), the ROM your own copy of
Dinosaur Planet.  The result is a mix of the two, made today.  It is not a
prototype that was found somewhere.
"""
import argparse
import difflib
import hashlib
import math
import struct
import sys
import time
import zlib
from collections import Counter
from pathlib import Path

sys.path.insert(0, str(Path(__file__).parent))
from dino.assets import unpack  # noqa: E402
from dino.rom import CORE_ROM, FS_BASE, FST_ROM, ROM_SIZE, ROOT, FileSystem, load_baserom, u32  # noqa: E402
from dino.dll import dll_infos  # noqa: E402

DISC_ID = b"GSAJ01"
END = 0xFFFFFFFF


class Disc:
    """The files in the root folder of a GameCube disc image."""

    def __init__(self, path):
        self.f = open(path, "rb")
        head = self.at(0, 0x440)
        if head[:6] != DISC_ID or head[0x1C:0x20] != b"\xC2\x33\x9F\x3D":
            raise SystemExit(f"{path}: not an image of the E3 2002 demo disc (game id {head[:6].decode('latin-1')!r}, "
                             f"wanted {DISC_ID.decode()})")
        start, size = struct.unpack_from(">II", head, 0x424)
        fst = self.at(start, size)
        count = u32(fst, 8)
        self.files = {}
        i = 1
        while i < count:
            kind, offset, length = struct.unpack_from(">III", fst, 12 * i)
            if kind >> 24:  # a folder: `length` is the first entry behind it
                i = length
                continue
            name = fst[12 * count + (kind & 0xFFFFFF):].split(b"\0", 1)[0].decode("latin-1")
            self.files[name] = offset, length
            i += 1

    def at(self, offset, size):
        self.f.seek(offset)
        return self.f.read(size)

    def read(self, name):
        if name not in self.files:
            raise SystemExit(f"the disc has no file {name}: not the demo disc of E3 2002")
        return self.at(*self.files[name])


# ---- Data files

def cut_table(data):
    """Files on the disc are filled up with zeros. A table of offsets ends with -1."""
    for i in range(0, len(data) - 3, 4):
        if u32(data, i) == END:
            return data[:i + 4]
    raise ValueError("no end mark")


def speech_table(rom, disc):
    """MPEG.tab has no end mark: the last offset is the highest."""
    values = struct.unpack(f">{len(disc) // 4}I", disc)
    return struct.pack(f">{values.index(max(values)) + 1}I", *values[:values.index(max(values)) + 1])


def plain(rom, disc):
    return disc


def table(rom, disc):
    return cut_table(disc)


def filled_records(size, start, length):
    """Takes the records of the disc, but keeps those of the ROM that are blank on the disc."""
    def merge(rom, disc):
        out = bytearray(rom)
        for i in range(0, len(rom), size):
            if any(disc[i + start:i + start + length]):
                out[i:i + size] = disc[i:i + size]
        return bytes(out)
    return merge


def read_texts(tab, data):
    """GAMETEXT -> [[text, ...] per language]"""
    languages, count = struct.unpack_from(">2H", tab)
    out = []
    for n in range(languages):
        p = 4 + n * (4 + 5 * count)
        base = u32(tab, p)
        lines = tab[p + 4:p + 4 + count]
        sizes = struct.unpack_from(f">{count}H", tab, p + 4 + count)
        starts = struct.unpack_from(f">{count}H", tab, p + 4 + 3 * count)
        out.append([(k, data[base + 2 * s:base + 2 * s + size]) for k, size, s in zip(lines, sizes, starts)])
    return out


def write_texts(languages):
    count = len(languages[0])
    tab, data = struct.pack(">2H", len(languages), count), b""
    for texts in languages:
        base, starts = len(data), []
        for _, text in texts:
            assert len(text) % 2 == 0
            starts.append((len(data) - base) // 2)
            data += text
        tab += struct.pack(f">I{count}B{count}H{count}H", base, *[k for k, _ in texts], *[len(t) for _, t in texts], *starts)
    return tab, data


def lines_of(text):
    """The lines without the filling behind them (0 in the ROM, often 0xCD on the disc)."""
    count, data = text
    return data[2 * count:].split(b"\0")[:count]


def read_fonts(data):
    """FONTS.bin -> for each font the set of the letters it has"""
    out = []
    for p in range(4, 4 + 0x8C0 * u32(data, 0), 0x8C0):
        out.append({0x20 + i for i in range(224) if data[p + 0x1C0 + 8 * i] != 0xFF} | {0x20})
    return out


def merge_texts(rom, disc, fonts):
    """The disc's wording of a text, if it is the same text with the same number of lines and can be shown: each
    font of the ROM that has all letters of the old text must have those of the new one. The disc uses { and }
    for the buttons of the GameCube, and a letter that is missing in the font crashes the game.
    English only, the other languages hold the same few menu texts in both."""
    old, new = read_texts(*rom), read_texts(*disc)

    def fits(a, b):
        able = [font for font in fonts if set(a) <= font]
        return able and all(set(b) <= font for font in able)

    changed = 0
    for i, (text, other) in enumerate(zip(old[0], new[0])):
        a, b = b" ".join(lines_of(text)), b" ".join(lines_of(other))
        if text[0] == other[0] and a != b and fits(a, b) \
                and difflib.SequenceMatcher(None, a, b, autojunk=False).ratio() >= 0.5:
            data = other[1][:2 * other[0]] + b"".join(line + b"\0" for line in lines_of(other))
            old[0][i] = text[0], data + b"\0" * (len(data) % 2)
            changed += 1
    return write_texts(old), f"{changed} of {len(old[0])} texts are the disc's newer wording"


# name, what is new, {file of the ROM: (file of the disc, how to take it over)}
GROUPS = [
    ("sounds and speech", "10 new sound effects, 4 new speech clips and 23 changed sound settings", {
        "AUDIO.tab": ("AUDIO.tab", table), "AUDIO.bin": ("AUDIO.bin", plain),
        "SFX.tab": ("SFX.tab", table), "SFX.bin": ("SFX.bin", plain),
        "MPEG.tab": ("MPEG.tab", speech_table), "MPEG.bin": ("MPEG.bin", plain)}),
    ("music actions", "2 new records", {"MUSICACTIONS.bin": ("MUSICACT.bin", plain)}),
    ("camera actions", "10 changed or new records", {"CAMACTIONS.bin": ("CAMACTIO.bin", plain)}),
    ("sky effects", "6 changed records", {"ENVFXACT.bin": ("ENVFXACTIONS.bin", filled_records(0x60, 0x58, 5))}),
]
TEXTS = ("GAMETEXT.tab", "GAMETEXT.bin")


def new_data(fs, disc):
    """-> {file of the ROM: (contents, name of the group)}, notes"""
    out, notes = {}, []
    for group, note, files in GROUPS:
        for name, (source, take) in files.items():
            out[name] = take(fs.read(name), disc.read(source)), group
        notes.append((group, note))
    texts, note = merge_texts([fs.read(n) for n in TEXTS], [disc.read(n) for n in TEXTS],
                              read_fonts(fs.read("FONTS.bin")))
    out.update({n: (t, "texts") for n, t in zip(TEXTS, texts)})
    notes.append(("texts", note))
    return out, notes


# ---- More data, only for --build disc

# The disc has the same contents, apart from zeros at the end
SAME = ("AMBIENT.tab", "AMBIENT.bin", "MUSIC.tab", "MUSIC.bin", "LACTIONS.bin", "SCREENS.tab", "SKYANIM.bin", "SKYANIM.tab",
        "VOXOBJ.tab", "SAVEGAME.tab")
CURVES = ("OBJSEQ.tab", "OBJSEQ2CURVE.tab", "ANIMCURVES.tab", "ANIMCURVES.bin")


def halves(data):
    return struct.unpack(f">{len(data) // 2}H", data[:len(data) & ~1])


def merge_curves(fs, disc):
    """The movements of the cutscenes, one list of curves for each scene.  A list of the disc is taken when it has as many
    curves as the ROM's, no other scene shares them, and it is not just the template of an empty scene.
    -> ANIMCURVES.tab, ANIMCURVES.bin, number of scenes per kind, bytes from the disc, bytes that are the same in the ROM"""
    actors, rom_first, rom_tab, rom_bin = (fs.read(n) for n in CURVES)
    _, disc_first, disc_tab, disc_bin = (disc.read(n) for n in CURVES)
    actors, rom_first, disc_first = halves(actors), halves(rom_first), halves(disc_first)

    def curve(tab, data, i):
        size, _, at = struct.unpack_from(">HHI", tab, 8 * i)
        return tab[8 * i:8 * i + 4], data[at:at + size]

    scenes = actors.index(0xFFFF) - 1
    shared = {i for i in range(scenes) if rom_first[i + 1] - rom_first[i] < actors[i + 1] - actors[i]}
    empty = [curve(disc_tab, disc_bin, k) for k in range(len(disc_tab) // 8 - 8, len(disc_tab) // 8)]
    empty = {c for c in empty if disc_bin.count(c[1]) > 1000}  # the table ends with many copies of the template
    count = {"same": 0, "disc": 0, "ROM": 0}
    new, taken, equal = {}, 0, 0
    for i in range(scenes):
        own = [curve(rom_tab, rom_bin, k) for k in range(rom_first[i], rom_first[i + 1])]
        its = [curve(disc_tab, disc_bin, k) for k in range(disc_first[i], disc_first[i + 1])]
        if own == its:
            count["same"] += 1
            taken += sum(len(c) for _, c in own)
            equal += sum(len(c) for _, c in own)
        elif len(own) == len(its) and not {i, i - 1} & shared and not empty.issuperset(its):
            count["disc"] += 1
            taken += sum(len(c) for _, c in its)
            new.update({rom_first[i] + k: c for k, c in enumerate(its)})
        else:
            count["ROM"] += 1
    tab, data = bytearray(rom_tab), bytearray(rom_bin)
    for k, (head, c) in new.items():  # behind the others, unless the old place is large enough
        size, _, at = struct.unpack_from(">HHI", tab, 8 * k)
        if len(c) > size:
            data += b"\0" * (-len(data) % 4)
            at = len(data)
            data += c
        else:
            data[at:at + len(c)] = c
        tab[8 * k:8 * k + 8] = head + struct.pack(">I", at)
    return bytes(tab), bytes(data), count, taken, equal


# ---- Code modules (DLLs), only for --build disc

# The modules of the disc follow in the order of the ROM, with four new ones between them.
NEW_MODULES = (186, 530, 552, 695)
# The table of the disc is only a header. Its modules need as much bss as those of the ROM, but for these.
BSS = {1: 0xCB0, 14: 0xB40, 688: 0x80}
# Runs of import numbers: (first on the disc, how many, first in the ROM)
IMPORTS = ((1, 1, 13), (2, 12, 1), (14, 93, 14), (107, 1, 482), (108, 1, 107), (110, 130, 108), (241, 206, 238), (448, 31, 444),
           (479, 1, 511), (480, 7, 475), (487, 15, 483), (502, 1, 501), (503, 2, 504), (505, 1, 500), (506, 1, 503), (507, 1, 502),
           (508, 2, 498), (510, 5, 506), (515, 7, 512))
# Two functions that print a warning and an error: the ROM has one, diPrintf, which does nothing.
PRINT_IMPORTS, DIPRINTF = (109, 240), 204
# A function that creates an object from a placement, in the room of another: the ROM's modules call objSetupObject for it.
CREATE_IMPORT = 447
CREATE = bytes.fromhex("27bdffe0 afbf001c"  # addiu sp, -0x20;  sw ra, 0x1c(sp)
                       "8c880030 00a02025"  # lw t0, 0x30(a0);  move a0, a1
                       "24050005 2406ffff"  # li a1, 5;         li a2, -1
                       "2407ffff 0c0084fb"  # li a3, -1;        jal objSetupObject
                       "afa80010 8fbf001c"  # sw t0, 0x10(sp);  lw ra, 0x1c(sp)
                       "03e00008 27bd0020")  # jr ra;           addiu sp, 0x20
# The player (210) has four new functions, numbers 40 to 43. The core calls the ones behind them by number.
PLAYER, PLAYER_NEW, PLAYER_EXPORTS, PLAYER_CALLS = 210, 40, 84, 124
# Object groups from 0x3E on have a number one higher: places in the code of these modules
GROUPS_MOVED = {210: (110060,), 215: (732, 2460), 282: (84, 1940), 290: (96, 1448), 463: (60, 560), 464: (244, 400), 498: (64, 196),
                499: (64, 180, 420, 608)}
# The HUD (1) puts what stands at the right and at the bottom as far from there as the screen is larger than 320 x 240. It asks
# for the size once, when it is loaded. With the core of the ROM that is during the logos, which are 640 wide, and so the item
# buttons and the item list were outside of the picture. The ROM's HUD is made for 320 x 240, and so is this now: both distances are 0.
HUD, HUD_OFFSETS = 1, {0xB0: (0xAC790000, 0xAC600000), 0xB4: (0xACA90000, 0xACA00000)}  # sw t9/t1 -> sw zero
EFFECT_ID = 0x1052  # the id of new module 186; it gets number 797 here, the first free one


def disc_number(number):
    """Number of a ROM module -> its place on the disc, both from 1"""
    for new in NEW_MODULES:
        number += number >= new
    return number


def import_number(number):
    for first, count, rom in IMPORTS:
        if first <= number < first + count:
            return rom + number - first
    if number in PRINT_IMPORTS:
        return DIPRINTF
    raise ValueError(f"import {number} is not known")


def split_modules(data):
    """The images in DLLS.bin of the disc, found by their headers"""
    def header(p):
        if p + 0x24 > len(data):
            return False
        size, data_at, tables_at, count, zero, first = struct.unpack_from(">IIIHHI", data, p)
        return (zero == 0 and count < 200 and size == 0x20 + 4 * count and first < 0x40000 and first % 4 == 0
                and all(at == END or size <= at < 0x40000 for at in (data_at, tables_at))
                and u32(data, p + 0x18) == 0 and u32(data, p + 0x1C + 4 * count) == 0)
    starts = [p for p in range(0, len(data), 16) if header(p)]
    if len(starts) != 800:
        raise SystemExit(f"DLLS.bin of the disc has {len(starts)} modules instead of 800: another version?")
    images = [bytearray(data[a:b]) for a, b in zip(starts, starts[1:] + [len(data)])]
    last = images[-1]  # the file is filled up behind it; the fourth word of its address table is its end
    del last[(u32(last, u32(last, 8) + 12) + u32(last, 0) + 15) & ~15:]
    return images


def player_calls(words):
    """Places where the table of functions of another object (at 0x68) is used for a number of 40 or more. Only the player has so many."""
    def source(k, register):
        for q in range(k - 1, max(-1, k - 60), -1):
            w = words[q]
            op, target = w >> 26, w >> 16 & 31
            if w == 0x03E00008:  # another function begins
                return None
            if (op == 0x23 or 8 <= op <= 15 or 0x20 <= op < 0x28) and target == register:
                return (q, w) if op == 0x23 else None
            if op == 0 and w >> 11 & 31 == register and w & 63 not in (8, 9, 17, 19, 24, 25, 26, 27):
                return None
        return None
    for k, w in enumerate(words):
        if w >> 26 == 0x23 and w >> 16 & 31 == 25 and 4 * (PLAYER_NEW + 1) <= w & 0xFFFF < 4 * (PLAYER_EXPORTS + 1):
            table = source(k, w >> 21 & 31)
            handle = table and table[1] & 0xFFFF == 0 and source(table[0], table[1] >> 21 & 31)
            if handle and handle[1] & 0xFFFF == 0x68:
                yield k


def translate(number, raw):
    """Makes a module of the disc fit the core of the ROM."""
    header, _, tables = struct.unpack_from(">III", raw)
    code_end = tables if tables != END else len(raw)
    calls = 0
    if tables != END:
        slot = tables
        while u32(raw, slot) != 0xFFFFFFFE:
            value = u32(raw, slot)
            if value == 0x80000000 | CREATE_IMPORT:
                struct.pack_into(">I", raw, slot, code_end - header)  # a function of our own behind the code
                raw[code_end:code_end] = CREATE
                for at in (4, 8):
                    if u32(raw, at) != END:
                        struct.pack_into(">I", raw, at, u32(raw, at) + len(CREATE))
                slot, code_end, tables = (v + len(CREATE) for v in (slot, code_end, tables))
                for i in range(1, 4):
                    struct.pack_into(">I", raw, tables + 4 * i, u32(raw, tables + 4 * i) + len(CREATE))
            elif value >> 31:
                struct.pack_into(">I", raw, slot, 0x80000000 | import_number(value & 0x7FFFFFFF))
            slot += 4
    words = list(struct.unpack_from(f">{(code_end - header) // 4}I", raw, header))
    for k in player_calls(words):
        offset = words[k] & 0xFFFF
        words[k] -= 0x10 if offset > 4 * (PLAYER_NEW + 4) else 0  # none calls the new ones
        calls += 1
    for at in GROUPS_MOVED.get(number, ()):
        assert 0x3E <= words[at // 4] & 0xFFFF <= 0x41
        words[at // 4] -= 1
    for at, (old, new) in HUD_OFFSETS.items() if number == HUD else ():
        assert words[at // 4] == old
        words[at // 4] = new
    words = [0x34040000 | 0x8000 + 797 - 209 if w == 0x24040000 | EFFECT_ID else w for w in words]
    struct.pack_into(f">{len(words)}I", raw, header, *words)
    if number == PLAYER:  # the ROM's order, then the new functions
        table = list(struct.unpack_from(f">{PLAYER_EXPORTS}I", raw, 0x1C))
        moved = table[PLAYER_NEW:PLAYER_NEW + 4]
        table[PLAYER_NEW:PLAYER_NEW + 4] = []
        struct.pack_into(f">{PLAYER_EXPORTS}I", raw, 0x1C, *table, *moved)
    return calls


def new_modules(fs, disc, keep):
    """-> DLLS.bin, DLLS.tab, {number: size} of the modules from the disc, {numbers that are the same in both}"""
    old, tab = fs.read("DLLS.bin"), fs.read("DLLS.tab")
    images = split_modules(disc.read("DLLS.bin"))
    count = (len(tab) - 0x20) // 8
    out, table, taken, same, calls = b"", tab[:0x10], {}, set(), 0
    for number in range(1, count + 5):
        own = None
        if number <= count:
            start, bss, end = struct.unpack_from(">III", tab, 8 + 8 * number)
            own = old[start:end]
            image = images[disc_number(number) - 1]
        else:
            image, bss = images[NEW_MODULES[number - count - 1] - 1], 0
        calls += translate(number, image)
        if own is not None and bytes(image).rstrip(b"\0") == own.rstrip(b"\0"):
            same.add(number)
        if number in keep:
            image = own
        else:
            bss = BSS.get(number, bss)
            taken[number] = len(image)
        table += struct.pack(">II", len(out), bss)
        out += image + b"\0" * (-len(image) % 16)
    if calls != PLAYER_CALLS:
        raise SystemExit(f"{calls} calls of the player's functions instead of {PLAYER_CALLS}: another version of the disc?")
    return out, table + struct.pack(">IIII", len(out), 0, END, END), taken, same


def more_flags(rom):
    """The modules of the disc use 14 more game flags (2336 to 2349). They get free bits of bank 2, which has room for 2,048."""
    count, last = len(rom) // 4, 0
    for i in range(count):
        first, kind, _ = struct.unpack_from(">HBB", rom, 4 * i)
        if kind >> 6 == 2:
            last = max(last, first + (kind & 31) + 1)
    return rom + b"".join(struct.pack(">HBB", last + i, 0x80, 0) for i in range(14))


# ---- What comes from where

GAMECUBE = "only in a GameCube format on the disc"
MODEL = "belongs to the models, which are in a GameCube format"
WORLD = "the disc's belongs to its own, later world, whose models and terrain are in GameCube formats"
OBJECTS = "the disc's belongs to its own object definitions, which have the GameCube layout"
WHY_ROM = {
    "OBJSEQ2CURVE.tab": "positions in ANIMCURVES of the ROM", "FONTS.bin": "the disc's names pictures of its own TEX0.bin",
    "CACHEFON.bin": "empty in both", "CACHEFON2.bin": "empty in both", "VOXOBJ.bin": "empty in both",
    "globalma.bin": WORLD, "TABLES.bin": "older on the disc, with picture numbers of its own TEX1.bin", "TABLES.tab": "belongs to TABLES.bin",
    "SCREENS.bin": "the same two pictures, but in a GameCube format", "VOXMAP.tab": "belongs to VOXMAP.bin",
    "VOXMAP.bin": "empty on the disc", "WARPTAB.bin": WORLD, "MAPS.bin": WORLD, "MAPS.tab": WORLD, "MAPINFO.bin": WORLD,
    "MAPSETUP.ind": WORLD, "MAPSETUP.tab": WORLD, "TEX1.bin": GAMECUBE, "TEX1.tab": GAMECUBE, "TEXTABLE.bin": "numbers of TEX0 and TEX1",
    "TEX0.bin": GAMECUBE, "TEX0.tab": GAMECUBE, "BLOCKS.bin": GAMECUBE, "BLOCKS.tab": GAMECUBE, "TRKBLK.tab": WORLD, "HITS.bin": WORLD,
    "HITS.tab": WORLD, "MODELS.tab": GAMECUBE, "MODELS.bin": GAMECUBE, "MODELIND.bin": MODEL, "MODANIM.tab": MODEL, "MODANIM.bin": MODEL,
    "ANIM.tab": GAMECUBE, "ANIM.bin": GAMECUBE, "AMAP.tab": MODEL, "AMAP.bin": MODEL,
    "BITTABLE.bin": "other places for the game flags on the disc; the savegames need those of the ROM",
    "WEAPONDATA.bin": "the disc has all lists of the ROM, but in the order of its own objects",
    "MODLINES.bin": "three of the 40 lists differ on the disc, probably for its own models", "MODLINES.tab": "belongs to MODLINES.bin",
    "SAVEGAME.bin": "belongs to the game flags", "OBJSEQ.bin": OBJECTS, "OBJSEQ.tab": OBJECTS, "OBJECTS.tab": OBJECTS, "OBJECTS.bin": OBJECTS,
    "OBJINDEX.bin": OBJECTS, "OBJEVENT.bin": "the disc has all lists of the ROM, but in the order of its own objects", "OBJHITS.bin": OBJECTS,
    "DLLSIMPORTTAB.bin": "addresses in the core; the disc's belong to another core program",
}


def show_sources(fs, files, taken, modules, same, every):
    """The table of all files, and with `every` that of the code modules. `taken`: {file: bytes that came from the disc}"""
    total, from_disc = FS_BASE, 0
    if every:
        print(f"\n{'file':18}{'bytes':>11}{'from the disc':>15}  source")
        print(f"{'(core program)':18}{FS_BASE:11,}{0:15,}  ROM: the disc has only the GameCube program")
    for name in fs.names:
        size = len(files.get(name) or fs.read(name))
        part = taken.get(name, 0)
        if every:
            if name not in files:
                source = "ROM: " + WHY_ROM.get(name, "not changed in this build")
            elif name in ("BLOCKS.bin", "BLOCKS.tab"):
                source = "both: converted, not counted"
            elif name in ("DLLS.tab", "BITTABLE.bin"):
                source = "made here" if name == "DLLS.tab" else "ROM, and 14 more flags for the disc's modules"
            elif part == size:
                source = "disc" + (", the same in the ROM" if files[name] == fs.read(name) else "")
            else:
                source = "both"
            print(f"{name:18}{size:11,}{part:15,}  {source}")
        total += size
        from_disc += part
    if every and modules:
        infos = dll_infos()
        print("\nmodule  on the disc  bytes from the disc  name")
        for number in range(1, 801):
            place = disc_number(number) if number <= 796 else NEW_MODULES[number - 797]
            kind = "new" if number > 796 else "ROM's own" if number not in modules else "same in both" if number in same else "newer"
            print(f"{number:6}{place:13}{modules.get(number, 0):21,}  {infos[number].name if number in infos else '-'} ({kind})")
    print(f"from the disc: {from_disc:,} of {total:,} bytes ({100 * from_disc / total:.1f} %)")


# ---- Landscapes, back from the GameCube format

BLOCK_HEAD = 0x50
SHADER = 0x3C


def read_rom_block(d):
    """Triangles of a block of the ROM: (shape, number, three vertices)."""
    at_vertices, at_triangles, at_shapes = struct.unpack_from(">3I", d, 4)
    vertices, triangles, shapes = struct.unpack_from(">3h", d, 0x32)
    v = list(struct.iter_unpack(">3hH2h4B", d[at_vertices:at_vertices + 16 * vertices]))
    first = [struct.unpack_from(">2h", d, at_shapes + 24 * i + 4) for i in range(shapes)] + [(vertices, triangles)]
    return [(i, n, [v[first[i][0] + c] for c in d[at_triangles + 8 * n + 1:at_triangles + 8 * n + 4]])
            for i in range(shapes) for n in range(first[i][1], first[i + 1][1])]


def read_disc_blocks(data):
    """The blocks of the disc's BLOCKS.bin: one behind the other, each with its size at 8."""
    at = 0
    while at + 12 <= len(data):
        size = u32(data, at + 8)
        if not 0xC0 <= size <= len(data) - at:
            break
        yield data[at:at + size]
        at += size


def read_disc_block(d):
    """Triangles of a GameCube block: (material, three corners), a corner is (x, y, z), colour, (u, v)."""
    def array(pointer, count, form):
        start, count = u32(d, pointer), struct.unpack_from(">H", d, count)[0]
        return list(struct.iter_unpack(form, d[start:start + count * struct.calcsize(form)]))

    def bits(count):
        nonlocal at
        value = stream >> at & (1 << count) - 1
        at += count
        return value

    points, colours, coords = array(0x5C, 0x86, ">3h"), array(0x60, 0x8A, ">H"), array(0x64, 0x8C, ">2h")
    shaders, lists, sizes = (u32(d, p) for p in (0x68, 0x6C, 0x70))
    start, size = u32(d, 0x7C), struct.unpack_from(">H", d, 0x80)[0]
    stream, at, material, row, out = int.from_bytes(d[start:start + size], "little"), 0, 0, None, []
    while at < 8 * size:
        command = bits(4)  # the drawing commands are a stream of bits
        if command == 1:
            material = bits(6)
        elif command == 3:  # how long the numbers of a vertex are
            shader = shaders + SHADER * material
            row = "BH"[bits(1)] + "B" * bool(d[shader + 0x38] & 0x20)
            colour = len(row)
            row += "BH"[bits(1)]
            row += "BH"[bits(1)] * d[shader + 0x3A]
        elif command == 4:
            bits(8 * bits(4))  # matrices
        elif command == 2:
            number = bits(6)
            place = u32(d, lists + 4 * number)
            end = place + struct.unpack_from(">H", d, sizes + 2 * number)[0]
            form = struct.Struct(">" + row)
            while place < end:
                kind = d[place]
                place += 1
                if not kind:
                    continue
                count = struct.unpack_from(">H", d, place)[0]
                rows = list(form.iter_unpack(d[place + 2:place + 2 + count * form.size]))
                place += 2 + count * form.size
                if kind & 0xF8 == 0x90:
                    corners = [(i, i + 2, i + 1) for i in range(0, count - 2, 3)]
                elif kind & 0xF8 == 0x98:
                    corners = [(i, i + 1, i + 2) if i & 1 else (i, i + 2, i + 1) for i in range(count - 2)]
                else:
                    raise ValueError(f"drawing command {kind:#x}")
                for three in corners:
                    t = [(points[r[0]], colours[r[colour]][0], coords[r[colour + 1]] if len(r) > colour + 1 else (0, 0))
                         for r in (rows[c] for c in three)]
                    if len({c[0] for c in t}) == 3:
                        out.append((material, t))
        elif command == 5:
            break
        else:
            raise ValueError(f"command {command}")
    return out


def side_vectors(p):
    """For the collision: per side of a triangle a unit vector in its plane that points outwards."""
    def cross(a, b):
        return a[1] * b[2] - a[2] * b[1], a[2] * b[0] - a[0] * b[2], a[0] * b[1] - a[1] * b[0]

    def unit(v):
        length = math.sqrt(sum(x * x for x in v))
        return [x / length for x in v] if length else [0, 0, 0]

    side = [[b - a for a, b in zip(p[i], p[(i + 1) % 3])] for i in range(3)]
    normal = unit(cross(side[0], [b - a for a, b in zip(p[0], p[2])]))
    return struct.pack(">9h", *[round(-32767 * x) for s in side for x in unit(cross(normal, s))])


def corner_key(triangle):
    return tuple(sorted(c[:3] for c in triangle))


def convert_block(old, triangles, count):
    """An N64 block with the disc's shape, colours and texture coordinates. Which texture, the drawing settings and the unknown
    fields are not in the disc's block in a usable form; they come from the ROM's triangle with the same corners.
    `count` gets how well the two agree."""
    partner = {}
    for shape, n, t in read_rom_block(old):
        partner.setdefault(corner_key(t), []).append((shape, n, {v[:3]: v for v in t}))
    at_textures, _, at_triangles, at_shapes = struct.unpack_from(">4I", old)
    found, usual = [], {}
    for material, t in triangles:
        rest = partner.get(corner_key(c[0] for c in t))
        mate = rest.pop(0) if rest else None
        found.append((material, t, mate))
        if mate:
            usual.setdefault(material, Counter())[mate[0]] += 1
    parts = {}
    for material, t, mate in found:
        if not mate and material not in usual:
            return None  # nothing tells how to draw this surface
        parts.setdefault(mate[0] if mate else usual[material].most_common(1)[0][0], []).append((t, mate))
    vertices, faces, sides, shapes = [], [], [], []
    for shape in sorted(parts):
        record = old[at_shapes + 24 * shape:at_shapes + 24 * shape + 24]
        width, height = (32, 32) if record[0x12] == 0xFF else old[at_textures + 12 * record[0x12] + 8:][:2]
        numbers = None
        for t, mate in parts[shape]:
            corners = []
            for place, colour, uv in t:
                theirs = mate[2][place] if mate else None
                v = (*place, theirs[3] if theirs else 0, *(max(-0x8000, min(0x7FFF, round(c * size / 8))) for c, size in
                                                           zip(uv, (width, height))), *((colour >> s & 15) * 17 for s in (12, 8, 4, 0)))
                corners.append(v)
                if theirs:
                    count["corners"] += 1
                    count["colours"] += all(abs(a - b) <= 17 for a, b in zip(v[6:], theirs[6:]))
                    count["places"] += all(abs(a - b) <= size / 8 for a, b, size in zip(v[4:6], theirs[4:6], (width, height)))
            if numbers is None or len(numbers) + len(set(corners) - set(numbers)) > 32:
                numbers = {}
                shapes.append((record, len(vertices), len(faces), []))
            for v in corners:
                if v not in numbers:
                    numbers[v] = len(numbers)
                    vertices.append(v)
                shapes[-1][3].append(v[:3])
            faces.append(bytes([old[at_triangles + 8 * mate[1]] if mate else 0, *(numbers[v] for v in corners)]) + bytes(4))
            sides.append(side_vectors([v[:3] for v in corners]))
            count["triangles"] += 1
            count["same triangles"] += bool(mate)
    records = b""
    for record, v, f, p in shapes:
        low, high = (tuple(pick(c) for c in zip(*p)) for pick in (min, max))
        box = (max(0, min(255, c >> 2)) for c in (low[0], high[0], low[2], high[2]))
        records += record[:4] + struct.pack(">4h4B", v, f, low[1], high[1], *box) + record[16:]
    last = at_shapes + 24 * struct.unpack_from(">h", old, 0x36)[0]
    records += old[last:last + 4] + struct.pack(">2h", len(vertices), len(faces)) + old[last + 8:last + 24]
    body = [b"".join(struct.pack(">3hH2h4B", *v) for v in vertices), b"".join(faces), records,
            old[at_textures:at_textures + 12 * old[0x4A]], b"".join(sides)]
    at = [BLOCK_HEAD]
    for part in body:
        at.append(at[-1] + len(part))
    size = at[-1] + -at[-1] % 8
    head = bytearray(old[:BLOCK_HEAD])
    struct.pack_into(">5I", head, 0, at[3], at[0], at[1], at[2], at[4])
    struct.pack_into(">3h", head, 0x32, len(vertices), len(faces), len(shapes))
    heights = [v[1] for v in vertices]
    struct.pack_into(">2hH", head, 0x40, min(heights), max(heights), size)
    memory = size + 2 * len(faces) + 24 * len(shapes) + (32 * len(vertices) + 16 if head[0x31] & 8 else 0)
    return memory, (bytes(head) + b"".join(body)).ljust(size, b"\0")


def converted_blocks(fs, disc):
    """BLOCKS.bin and BLOCKS.tab with the blocks of the disc that are in the ROM too, and how well they agree."""
    tab, data = fs.read("BLOCKS.tab"), fs.read("BLOCKS.bin")
    offsets = [u32(tab, i) for i in range(0, len(tab), 4)]
    blocks = offsets.index(END) - 1
    packed = [data[a:b] for a, b in zip(offsets, offsets[1:blocks + 1])]
    rom = [unpack(p, 4) for p in packed]
    places = {}
    for i, d in enumerate(rom):
        for _, _, t in read_rom_block(d):
            places.setdefault(corner_key(t), set()).add(i)
    count, best = Counter(), {}
    for d in read_disc_blocks(disc.read("BLOCKS.bin")):
        count["on the disc"] += 1
        triangles = read_disc_block(d)
        votes = Counter(i for _, t in triangles for i in places.get(corner_key(c[0] for c in t), ()))
        if votes:
            number, same = max(votes.items(), key=lambda v: (v[1], -v[0]))
            if same > best.get(number, (0,))[0]:
                best[number] = same, triangles
    for number, (same, triangles) in sorted(best.items()):
        theirs = struct.unpack_from(">h", rom[number], 0x34)[0]
        if same < 0.9 * max(len(triangles), theirs):
            count["too different"] += 1
            continue
        block = convert_block(rom[number], triangles, count)
        if not block:
            count["too different"] += 1
            continue
        memory, d = block
        press = zlib.compressobj(9, zlib.DEFLATED, -15)
        packed[number] = struct.pack(">I", memory) + struct.pack("<IB", len(d), 9) + press.compress(d) + press.flush()
        count["blocks"] += 1
        count["whole"] += same == len(triangles) == theirs
    out, starts = bytearray(), [0]
    for p in packed:
        out += p + b"\0" * (-len(p) % 2)
        starts.append(len(out))
    return bytes(out), struct.pack(f">{len(starts)}I", *starts) + tab[4 * len(starts):], count


# ---- Cross-check with the ROM

def common_runs(old, new, least=32):
    """How many bytes of `old` stand in `new` too, in runs of at least `least` bytes. A run of one repeated byte does not count."""
    found = i = 0
    near = 0  # the place in `new` that belongs to old[i], if nothing was inserted
    while i + least <= len(old):
        piece = old[i:i + least]
        at = -1
        if piece.count(piece[0]) < least:
            at = near if new[near:near + least] == piece else new.find(piece)
        if at < 0:
            i += 4
            near += 4
            continue
        length, step = least, 1 << 16
        while step:
            if old[i + length:i + length + step] == new[at + length:at + length + step] and i + length + step <= len(old):
                length += step
            else:
                step >>= 1
        found += length
        i += length
        near = at + length
    return found


def equal_records(old, new, size):
    return sum(size for i in range(0, len(old) - size + 1, size) if old[i:i + size] == new[i:i + size])


# How each file is compared: size of a record that must stand in the same place, or None for runs in any place
RECORDS = {"AUDIO.tab": 4, "SFX.tab": 4, "MPEG.tab": 4, "MUSICACTIONS.bin": 32, "CAMACTIONS.bin": 16, "ENVFXACT.bin": 0x60}


def cross_check(fs, disc, files, taken, modules, same):
    """Compares the finished build with the ROM. Only what comes from the disc counts, so files or parts that were copied
    from the ROM give nothing."""
    print(f"\n{'file':18}{'bytes in ROM':>13}{'given back':>12}{'':8}  what differs")
    total = back = 0
    details = []

    def line(name, size, equal, note):
        print(f"{name:18}{size:13,}{equal:12,}{100 * equal / max(size, 1):7.1f}%  {note}")

    line("(core program)", FS_BASE, 0, "on the disc in no form")
    for name in fs.names:
        old, new = fs.read(name), files.get(name)
        note, equal = "", 0
        if not taken.get(name) and name not in ("GAMETEXT.tab", "ANIMCURVES.tab"):
            note = "missing: " + ("sizes of the working memory and places in the ROM's order" if name == "DLLS.tab" else WHY_ROM[name])
        elif name == "DLLS.bin":
            tab = fs.read("DLLS.tab")
            new_tab = files["DLLS.tab"]
            alike = 0
            for number in range(1, 797):
                at, _, end = struct.unpack_from(">III", tab, 8 + 8 * number)
                new_at, _, new_end = struct.unpack_from(">III", new_tab, 8 + 8 * number)
                if number not in modules:
                    continue
                if number in same:
                    equal += end - at
                    continue
                runs = common_runs(old[at:end], new[new_at:new_end], 16)
                alike += runs
                details.append((number, end - at, new_end - new_at, runs))
            note = (f"{len(same & set(modules))} modules equal ({equal:,} bytes), {len(details)} newer ({alike:,} bytes of them the same), "
                    f"{len([n for n in modules if n > 796])} new")
            equal += alike
        elif name in ("GAMETEXT.bin", "GAMETEXT.tab"):
            if name == "GAMETEXT.bin":
                ours, its = (read_texts(*[src.read(n) for n in TEXTS]) for src in (fs, disc))
                pairs = [(t, u) for a, b in zip(ours, its) for t, u in zip(a, b)]
                equal = sum(len(t[1]) for t, u in pairs if t[0] == u[0] and t[1][:2 * t[0]] == u[1][:2 * u[0]]
                            and lines_of(t) == lines_of(u))
                count = sum(lines_of(t) == lines_of(u) for t, u in zip(ours[0], its[0]))
                note = f"newer: {count} of {len(ours[0])} English texts are the same"
            else:
                note = "places in GAMETEXT.bin"
        elif name in CURVES:
            if name == "ANIMCURVES.bin":
                equal, scenes = taken["same curves"]
                note = f"older: {scenes['same']} of {sum(scenes.values())} scenes are the same"
            else:
                note = "places in ANIMCURVES.bin"
        elif new == old:
            equal, note = len(old), "equal"
        elif RECORDS.get(name):
            source = {n: src for _, _, group in GROUPS for n, (src, _) in group.items()}[name]
            equal = equal_records(old, disc.read(source), RECORDS[name])
            note = "newer"
        else:
            equal, note = common_runs(old, new), "newer"
        line(name, len(old), equal, note)
        total += len(old)
        back += equal
    if details:
        print("\nnewer module           bytes in ROM  on the disc  the same")
        infos = dll_infos()
        for number, a, b, runs in details:
            print(f"{number:6} {infos[number].name:16}{a:12,}{b:13,}{100 * runs / a:9.1f}%")
    print(f"\nThe disc gives back {back:,} of {total:,} bytes of the ROM's files ({100 * back / total:.1f} %), "
          f"or {100 * back / (total + FS_BASE):.1f} % with the core program.")


# ---- The ROM

def header_checksum(rom):
    """The two words at 0x10 that the boot code (CIC-6102) verifies."""
    mask = END
    a1 = a2 = a3 = t1 = t2 = t3 = 0xF8CA4DDC
    for (d,) in struct.iter_unpack(">I", rom[0x1000:0x101000]):
        if t1 + d > mask:
            t2 = (t2 + 1) & mask
        t1 = (t1 + d) & mask
        t3 ^= d
        r = ((d << (d & 31)) | (d >> (32 - (d & 31)))) & mask
        a1 = (a1 + r) & mask
        a2 ^= r if a2 > d else t1 ^ d
        a3 = (a3 + (a1 ^ d)) & mask
    return struct.pack(">II", t1 ^ t2 ^ t3, a1 ^ a2 ^ a3)


# The check for a development cartridge, see docs/emulator.md: lh X, 0(Y) ... lh Z, 2(W) of address 0xBC000000
CORE_CHECK = {0x151B0: "34024C53", 0x151B8: "34194653", 0x151E0: "00" * 28}
DLL_CHECK = {3: {0x6504: "34024C53", 0x650C: "34084653"}, 210: {0xA7D4: "34024C53", 0xA7DC: "340D4653"}}


def build(rom, fs, files):
    """The ROM with the given files instead of its own."""
    parts = [files.get(name, None) or fs.read(name) for name in fs.names]
    parts = [p + b"\0" * (-len(p) % 2) for p in parts]  # the cartridge is read in steps of 2 bytes
    offsets = [0]
    for p in parts:
        offsets.append(offsets[-1] + len(p))
    out = bytearray(b"\xff" * ROM_SIZE)
    out[:FST_ROM] = rom[:FST_ROM]
    head = struct.pack(f">{len(offsets) + 1}I", len(parts), *offsets).ljust(FS_BASE - FST_ROM, b"\0")
    body = b"".join(parts)
    if len(head) != FS_BASE - FST_ROM or FS_BASE + len(body) > ROM_SIZE:
        raise SystemExit("the files do not fit into the ROM")
    out[FST_ROM:FS_BASE + len(body)] = head + body
    return out, FS_BASE + len(body)


def allow_boot(out, own_dlls):
    """Answers the cartridge check in the core and in those of the two DLLs that are the ROM's own."""
    fs = FileSystem(out)
    dlls, tab = fs.span("DLLS.bin")[0], fs.read("DLLS.tab")
    todo = dict(CORE_CHECK)  # the disc's versions of the two DLLs have no such check
    for number in own_dlls:
        todo.update({dlls + u32(tab, 8 + 8 * number) + at: code for at, code in DLL_CHECK[number].items()})
    for at, code in todo.items():
        code = bytes.fromhex(code)
        out[at:at + len(code)] = code


def main():
    p = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    p.add_argument("disc", type=Path, metavar="DISC", help="image of the disc (.iso or .gcm)")
    p.add_argument("--build", choices=("update", "disc", "converted"), default="update",
                   help="update: your ROM with the newer data (default); disc: with the code modules of the disc too; "
                        "converted: also with landscapes turned back from the GameCube format (a trial)")
    p.add_argument("--rom", type=Path, default=ROOT / "baserom.z64", help="your Dinosaur Planet ROM (default: baserom.z64)")
    p.add_argument("--out", type=Path, help="where to write the ROM")
    p.add_argument("--only", choices=("data", "code"), help="take only the data files or only the code modules from the disc")
    p.add_argument("--keep", default="", metavar="GROUP,...", help="leave these groups of files as they are in the ROM")
    p.add_argument("--keep-modules", default="", metavar="NUMBER,...",
                   help="leave these code modules as they are in the ROM (also ranges, 1-100)")
    p.add_argument("--no-boot-fix", action="store_true", help="leave the cartridge check in: emulators then show nothing")
    p.add_argument("--check", action="store_true",
                   help="compare the build `disc` with your ROM, show how much the disc gives back, and write nothing")
    p.add_argument("--list", action="store_true", help="show the source of every file and module, and write nothing")
    args = p.parse_args()
    if args.check and args.build != "converted":
        args.build = "disc"
    if args.only == "code" and args.build == "update":
        raise SystemExit("--only code needs --build disc: the code of the other build is the ROM's")
    start = time.monotonic()
    rom = load_baserom(args.rom)
    fs, disc = FileSystem(rom), Disc(args.disc)
    data, notes = new_data(fs, disc)
    if args.build != "update":
        data.update({name: (disc.read(name)[:len(fs.read(name))], "same files") for name in SAME})
        *curves, count, curve_bytes, curve_same = merge_curves(fs, disc)
        data.update({name: (d, "cutscenes") for name, d in zip(CURVES[2:], curves)})
        notes += [("same files", f"{len(SAME)} files that are the same in both"),
                  ("cutscenes", f"movements of {count['same'] + count['disc']} scenes, {count['disc']} of them older versions than the "
                                f"ROM's; {count['ROM']} scenes stay")]
    if args.build == "converted":
        blocks, blocks_tab, seen = converted_blocks(fs, disc)
        data.update({"BLOCKS.bin": (blocks, "landscapes"), "BLOCKS.tab": (blocks_tab, "landscapes")})
        notes.append(("landscapes", f"{seen['blocks']} of the ROM's 1,102 pieces made from the GameCube data, {seen['whole']} of them with "
                                    f"exactly the same triangles; {seen['same triangles']:,} of {seen['triangles']:,} triangles, "
                                    f"{100 * seen['colours'] / seen['corners']:.1f} % of the colours and {100 * seen['places'] / seen['corners']:.1f} "
                                    f"% of the texture coordinates agree within the disc's rounding"))
    groups = [g for g, _ in notes]
    keep = set(groups if args.only == "code" else filter(None, args.keep.split(",")))
    if keep - set(groups):
        raise SystemExit("--keep: use names of " + ", ".join(groups))
    files = {n: d for n, (d, group) in data.items() if group not in keep}
    for group, note in notes:
        print(f"{'ROM ' if group in keep else 'disc'}  {group}: {note}")
    taken = {name: len(d) for name, d in files.items() if name not in ("BLOCKS.bin", "BLOCKS.tab")}  # converted is not counted
    if "ENVFXACT.bin" in files:
        taken["ENVFXACT.bin"] -= 2 * 0x60  # two records that are blank on the disc
    if "ANIMCURVES.bin" in files:
        taken["ANIMCURVES.tab"], taken["ANIMCURVES.bin"] = 0, curve_bytes
    modules, same = {}, set()
    if args.build != "update" and args.only != "data":
        own = set()
        for n in filter(None, args.keep_modules.split(",")):
            own.update(range(int(n.split("-")[0]), int(n.split("-")[-1]) + 1))
        files["DLLS.bin"], files["DLLS.tab"], modules, same = new_modules(fs, disc, own)
        files["BITTABLE.bin"] = more_flags(fs.read("BITTABLE.bin"))
        taken["DLLS.bin"] = sum(modules.values())
        print(f"disc  code modules: {len(modules)} of 800; {len(same & set(modules))} are the same in both, "
              f"{len([n for n in modules if n <= 796 and n not in same])} newer, {len([n for n in modules if n > 796])} new")
    if "GAMETEXT.bin" in files:
        texts, its = (read_texts(files[TEXTS[0]], files[TEXTS[1]]), read_texts(*[disc.read(n) for n in TEXTS]))
        taken["GAMETEXT.tab"] = 0
        taken["GAMETEXT.bin"] = sum(len(t[1]) for a, b in zip(texts, its) for t, u in zip(a, b) if lines_of(t) == lines_of(u))
    show_sources(fs, files, taken, modules, same, args.list)
    if args.list:
        return
    out, end = build(rom, fs, files)
    if args.check:
        built = FileSystem(out)  # from the finished image, before the boot fix
        if "ANIMCURVES.bin" in files:
            taken["same curves"] = curve_same, count
        cross_check(fs, disc, {name: built.read(name) for name in files}, taken, modules, same)
        return
    if not args.no_boot_fix:
        allow_boot(out, [n for n in DLL_CHECK if n not in modules])
    out[0x10:0x18] = header_checksum(out)
    path = args.out or ROOT / f"build/dino_{args.build}.z64"
    path.parent.mkdir(parents=True, exist_ok=True)
    path.write_bytes(out)
    print(f"{path}: sha1 {hashlib.sha1(out).hexdigest()}, {ROM_SIZE - end} bytes free, {time.monotonic() - start:.0f} s")


if __name__ == "__main__":
    main()
