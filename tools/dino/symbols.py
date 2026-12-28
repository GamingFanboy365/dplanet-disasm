"""Symbol files.

config/core_symbols.txt   name = 0x80001234; // type:func desc:free text
config/dll_symbols.txt    <dll number>:<section>:<hex offset> name  # free text
"""
import re
from collections import namedtuple

from .rom import CORE_TEXT_END, CORE_VRAM, ROOT, core_vram

Sym = namedtuple("Sym", "name desc")

_CORE = re.compile(r"^\s*(\w+)\s*=\s*0x([0-9A-Fa-f]+);\s*(?://(.*))?$")


def core_symbols():
    out = {}
    names = set()
    for line in (ROOT / "config/core_symbols.txt").read_text().splitlines():
        m = _CORE.match(line)
        if not m:
            assert not line.strip() or line.lstrip().startswith("//"), line
            continue
        desc = m[3] or ""
        desc = desc.split("desc:", 1)[1].strip() if "desc:" in desc else ""
        addr = int(m[2], 16)
        assert addr not in out and m[1] not in names, f"duplicate symbol {line}"
        names.add(m[1])
        out[addr] = Sym(m[1], desc)
    return out


def core_name(addr, syms):
    if addr in syms:
        return syms[addr].name
    if CORE_VRAM <= addr < core_vram(CORE_TEXT_END):
        return f"func_{addr:08X}"
    return f"D_{addr:08X}"


def dll_symbols():
    """-> {num: {(section, offset): Sym}}"""
    out = {}
    for line in (ROOT / "config/dll_symbols.txt").read_text().splitlines():
        body, _, desc = line.partition("#")
        body = body.split()
        if not body:
            continue
        num, sec, off = body[0].split(":")
        key = (sec, int(off, 16))
        d = out.setdefault(int(num), {})
        assert key not in d, line
        d[key] = Sym(body[1], desc.strip())
    return out
