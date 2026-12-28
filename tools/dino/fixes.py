"""Reads fixes/*.s and puts them into copies of the generated assembly.

A fix file is assembly with a few directives:

    # Fix: short name
    # Where: ...  # Bug: ...  # Now: ...  # Seen: ...     (docs/bugs.md is made from these)
    @dll 235 1520-1538      replace the instructions from 0x1520 up to, not including, 0x1538
    @core 800145AC-800145FC the same for the core, by address; the length may not change
    @dll 235 append         new code at the end of the text of a DLL

Places are the offsets and addresses in the comments of asm/, so names may change freely.
"""
import re

from .rom import ROOT

DLL_OP = re.compile(r"^/\* ([0-9A-F]{4,5}) \*/")
CORE_OP = re.compile(r"^\s*/\* [0-9A-F]+ (8[0-9A-F]{7}) [0-9A-F]{8} \*/")
LABEL = re.compile(r"^\s*(?:[agj]label\s+(?=[.\w$]+\s*$)|(?=[.\w$]+:\s*$))([.\w$]+):?\s*$")
FIELDS = ("Fix", "Where", "Bug", "Now", "Seen")


class Fix(dict):
    """The fields of the header, and .parts = [(target, start, end, lines)]"""
    def __init__(self, name, path):
        super().__init__(Fix=name)
        self.parts, self.path = [], path


def read(path):
    fixes, field = [], None
    for number, line in enumerate(path.read_text().splitlines(), 1):
        m = re.match(r"# (\w+): (.*)", line)
        if m and m[1] == "Fix":
            fixes.append(Fix(m[2], path))
            field = None
        elif m and m[1] in FIELDS:
            field = m[1]
            fixes[-1][field] = m[2]
        elif line.startswith("#   ") and field:
            fixes[-1][field] += " " + line[4:].strip()
        elif line.startswith("@"):
            kind, *rest = line[1:].split()
            if kind == "dll":
                number_of_dll, place = rest
                target = int(number_of_dll)
            elif kind == "core":
                target, place = "core", rest[0]
            else:
                raise SystemExit(f"{path}:{number}: unknown directive {line}")
            a, _, b = place.partition("-")
            fixes[-1].parts.append((target, *((None, None) if a == "append" else (int(a, 16), int(b, 16))), []))
        elif fixes and fixes[-1].parts and line.strip() and not line.startswith("#"):
            fixes[-1].parts[-1][3].append(line)
    return fixes


def read_all():
    return [f for p in sorted((ROOT / "fixes").glob("*.s")) for f in read(p)]


def splice(lines, start, end, new, pattern, where):
    """Replace the instructions with start <= offset < end; labels in front of the first one stay."""
    first = last = None
    for i, line in enumerate(lines):
        m = pattern.match(line)
        if m and start <= int(m[1], 16) < end:
            first = i if first is None else first
            last = i
    if first is None:
        raise SystemExit(f"{where}: no instruction there")
    old = lines[first:last + 1]
    lost = {m[1] for m in map(LABEL.match, old) if m}
    lost -= {m[1] for m in map(LABEL.match, new) if m}
    rest = "\n".join(lines[:first] + lines[last + 1:] + new)
    for name in lost:
        if re.search(rf"(?<![\w.]){re.escape(name)}(?!\w)", rest):
            raise SystemExit(f"{where}: label {name} is still used")
    count = sum(bool(pattern.match(x)) for x in old)
    return lines[:first] + ["    # fixed"] + new + ["    # end of the fix"] + lines[last + 1:], count


def size_of(lines):
    """Instructions in hand-written code; it uses no macros that become more than one."""
    return sum(1 for x in lines if x.split("#")[0].strip() and not LABEL.match(x.split("#")[0]) and not x.strip().startswith("."))


def apply(text, parts, pattern, name, fixed_length=False):
    lines = text.splitlines()
    for _, start, end, new in sorted(parts, key=lambda p: -1 if p[1] is None else p[1], reverse=True):
        if start is None:
            i = next(i for i, x in enumerate(lines) if x.strip() in ("dll_rodata", "dll_data", "dll_bss", "dll_end"))
            lines[i:i] = new
            continue
        where = f"{name} {start:X}-{end:X}"
        if fixed_length:
            room = (end - start) // 4
            if size_of(new) > room:
                raise SystemExit(f"{where}: {size_of(new)} instructions, room for {room}")
            new = new + ["    nop"] * (room - size_of(new))
        lines, count = splice(lines, start, end, new, pattern, where)
        if count != (end - start) // 4:
            raise SystemExit(f"{where}: {count} instructions instead of {(end - start) // 4}")
    return "\n".join(lines) + "\n"
