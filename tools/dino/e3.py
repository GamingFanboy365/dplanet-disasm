"""The fixed version with the newer files of the E3 2002 disc (tools/fix_rom.py --disc).

tools/kiosk_rom.py makes the files and modules of the disc fit the ROM's core. Here the fixes are carried over to
the modules that Rare changed: the code around each fix is looked up in the disc's module by comparing both. A fix
whose place changed there needs a part of its own in fixes/*.s (@disc); without one the build stops."""
import difflib
import re
import struct
from pathlib import Path

import kiosk_rom

from . import dll, dlldis, fixes
from .rom import FileSystem
from .symbols import core_symbols, dll_symbols

# These texts of the disc are not taken. They are not corrected but renamed for Star Fox Adventures ("Krazoa Palace",
# "ThornTail", staff for sword), have a new mistake, or are replaced for Sabre anyway (56).
ROM_TEXTS = 40, 42, 56, 153, 235, 557, 561, 583, 584
OP = re.compile(r"^/\* ([0-9A-F]{4,5}) \*/ (.*?)(?:  #.*)?$")
NAME = re.compile(r"\.L\w+|%lo\(\w+\)|GOT_\w+")


def clip(i):
    """Number on the disc of recording i of the ROM: two pairs of new ones stand in between."""
    return i + 2 * (i >= 669) + 2 * (i >= 746)


def data_files(fs, disc):
    """The newer data. The movements of the scenes stay the ROM's: the disc's are older drafts."""
    new, _ = kiosk_rom.new_data(fs, disc)
    files = {name: contents for name, (contents, _) in new.items()}
    a, b = kiosk_rom.TEXTS
    old, texts = kiosk_rom.read_texts(fs.read(a), fs.read(b)), kiosk_rom.read_texts(files[a], files[b])
    changed = sum(kiosk_rom.lines_of(x) != kiosk_rom.lines_of(y) for x, y in zip(old[0], texts[0]))
    for i in ROM_TEXTS:
        changed -= kiosk_rom.lines_of(old[0][i]) != kiosk_rom.lines_of(texts[0][i])
        texts[0][i] = old[0][i]
    files[a], files[b] = kiosk_rom.write_texts(texts)
    files["BITTABLE.bin"] = kiosk_rom.more_flags(fs.read("BITTABLE.bin"))
    old_tab, new_tab = (struct.unpack(f">{len(t) // 4}I", t) for t in (fs.read("MPEG.tab"), files["MPEG.tab"]))
    old_data, new_data = fs.read("MPEG.bin"), files["MPEG.bin"]
    for i in range(len(old_tab) - 1):
        j = clip(i)
        if old_data[old_tab[i]:old_tab[i + 1]].rstrip(b"\xFF\0") != new_data[new_tab[j]:new_tab[j + 1]].rstrip(b"\xFF\0"):
            raise SystemExit(f"recording {i} is not number {j} on the disc")
    return files, changed


def code(text):
    out = []
    for line in text.splitlines():
        m = OP.match(line)
        if m:
            out.append((int(m[1], 16), " ".join(m[2].split())))
    return out


def shape(op):
    return re.sub(r"\.L\w+", ".L", re.sub(r"%lo\(\w+\)", "%lo", re.sub(r"GOT_\w+", "GOT", op)))


class Twin:
    """Which place and which name of the ROM's module is which in the disc's."""
    def __init__(self, old, new):
        self.old, self.new, self.places, self.names = code(old), code(new), {}, {}
        self.have = set(re.findall(r"(?:\.set |got_\w+ +)(GOT_)?(\w+)", new))
        a, b = [shape(x) for _, x in self.old], [shape(x) for _, x in self.new]
        seen = {}
        for i, j, n in difflib.SequenceMatcher(None, a, b, autojunk=False).get_matching_blocks():
            for k in range(n):
                (p, x), (q, y) = self.old[i + k], self.new[j + k]
                self.places[p] = q
                for s, t in zip(NAME.findall(x), NAME.findall(y)):
                    seen.setdefault(s, {}).setdefault(t, 0)
                    seen[s][t] += 1
        for s, some in seen.items():
            best = max(some, key=some.get)
            if 2 * some[best] > sum(some.values()):
                self.names[s] = best

    def port(self, part, where, added=()):
        """The part of a fix for the disc's module. added: functions that the fixes put at the end of it"""
        number, start, end, lines = part
        if start is None:
            return part
        old = {p: i for i, (p, _) in enumerate(self.old)}
        first, last = old[start], old.get(end, len(self.old))
        around = [p for p, _ in self.old[max(0, first - 2):last + 2]]
        places = [self.places.get(p) for p in around]
        if None in places or any(b - a != d - c for a, b, c, d in zip(around, around[1:], places, places[1:])):
            raise SystemExit(f"{where}: DLL {number} {start:X} is different on the disc, the fix needs an @disc part")
        a = self.places[start]
        own = set(re.findall(r"^(\.L\w+):", "\n".join(lines), re.M))
        known = set(NAME.findall("\n".join(x for _, x in self.old)))

        def other(m):
            name = m[0]
            if any(name in (x, f"%lo({x})") for x in added):
                return name
            if name in own or name not in known and name.startswith(".L"):
                return name
            if name in self.names:
                return self.names[name]
            if name.startswith("GOT_") and ("", name[4:]) in self.have:
                return name
            raise SystemExit(f"{where}: DLL {number}: {name} was not found in the disc's module")
        return number, a, a + end - start, [NAME.sub(other, x) for x in lines]


def modules(rom, disc, code_fixes, result, build, folder):
    """The modules for the combined version.

    result: the ROM's fixed modules (source, contents, bss, None); it is changed in place. build: build_dlls.build.
    -> numbers that come from the disc, numbers of those with fixes"""
    fs = FileSystem(rom)
    data, tab, taken, same = kiosk_rom.new_modules(fs, disc, set())
    imports = fs.read("DLLSIMPORTTAB.bin")
    imports = struct.unpack(f">{len(imports) // 4}I", imports)
    core, names, infos = core_symbols(), dll_symbols(), dll.dll_infos()
    parts, stay = {}, set()
    folder.mkdir(parents=True, exist_ok=True)
    for f in code_fixes:
        for number, start, end, lines in f.disc:
            if start == "rom":
                stay.add(number)
        for part in f.parts:
            if part[0] != "core" and not any(d[0] == part[0] for d in f.disc):
                parts.setdefault(part[0], []).append((f["Fix"], part))
        for part in f.disc:
            if part[1] not in ("rom", "none"):
                parts.setdefault(part[0], []).append((None, part))
    used, fixed = set(), set()
    for m in dll.parse_all(data, tab):
        if m.num in same or m.num in stay:
            continue
        used.add(m.num)
        a = struct.unpack_from(">I", tab, 8 + 8 * m.num)[0]
        blob = data[a:a + len(m.raw)]
        src, bss = Path(f"{m.num:03d}.s"), struct.unpack_from(">I", tab, 12 + 8 * m.num)[0]
        if m.num in parts:
            info = infos.get(m.num)
            prefix = info.name if info and info.name not in ("unk", "unused") else None
            text = dlldis.DllDisassembler(m, core, imports, None, prefix).emit("")
            twin = Twin(result[m.num - 1][0].read_text(), text)
            added = [x for _, part in parts[m.num] if part[1] is None for x in re.findall(r"^glabel (\w+)", "\n".join(part[3]), re.M)]
            some = [part if fix is None else twin.port(part, fix, added) for fix, part in parts[m.num]]
            src = folder / f"{m.num:03d}_disc.s"
            src.write_text(fixes.apply(text, some, fixes.DLL_OP, src.stem))
            _, blob, bss, error = build(src, folder)
            if blob is None:
                raise SystemExit(f"{src}\n{error[:3000]}")
            fixed.add(m.num)
        entry = src, blob, bss, None
        if m.num <= len(result):
            result[m.num - 1] = entry
        else:
            assert m.num == len(result) + 1
            result.append(entry)
    return used, fixed, same


def moved(old, new, step=16):
    """Hints for bps.create: which runs of new stand elsewhere in old."""
    index = {}
    for i in range(0, len(old) - step + 1, step):
        index.setdefault(old[i:i + step], i)
    out, at, end = [], 0, len(new) - step
    empty = {bytes(step), b"\xFF" * step}
    while at <= end:
        block = new[at:at + step]
        if old[at:at + step] == block or block in empty:
            at += step
            continue
        i = index.get(block)
        if i is None:
            at += 1
            continue
        a, b = at, at + step
        low = out[-1][1] if out else 0
        while a > low and i > 0 and new[a - 1] == old[i - 1]:
            a, i = a - 1, i - 1
        size = b - a
        while b < len(new) and i + size < len(old) and new[b:b + 256] == old[i + size:i + size + 256] and len(new) - b >= 256:
            b, size = b + 256, size + 256
        while b < len(new) and i + size < len(old) and new[b] == old[i + size]:
            b, size = b + 1, size + 1
        out.append((a, b, i))
        at = b
    return out
