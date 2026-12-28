"""Dinosaur Planet DLL container format.  See docs/dll_format.md."""
import re
import struct
from dataclasses import dataclass, field

from .rom import ROOT, u16, u32

NONE = 0xFFFFFFFF
END_GOT, END_GP, END_DATA = 0xFFFFFFFE, 0xFFFFFFFD, 0xFFFFFFFF
IMPORT_BIT = 0x80000000


@dataclass
class Dll:
    num: int
    raw: bytes
    bss_size: int
    header_size: int = 0
    exports: list = field(default_factory=list)  # [ctor, dtor, export 0, ...]
    got: list = field(default_factory=list)
    gp_relocs: list = field(default_factory=list)
    data_relocs: list = field(default_factory=list)
    code: bytes = b""
    rodata: bytes = b""
    data: bytes = b""
    has_rodata: bool = False
    has_data: bool = False
    padding: int = 0

    @property
    def id(self):
        return num_to_id(self.num)


def num_to_id(num):
    if num >= 0xD1:
        return 0x8000 + num - 0xD1
    if num > 0xB9:
        return 0x2000 + num - 0xBA
    if num > 0x67:
        return 0x1000 + num - 0x68
    return num


def id_to_num(ident):
    """Same arithmetic as dllLoad (core)."""
    if ident >= 0x8000:
        return ident - 0x8000 + 0xD1
    if ident >= 0x2000:
        return ident - 0x2000 + 0xB9 + 1
    if ident >= 0x1000:
        return ident - 0x1000 + 0x67 + 1
    return ident


def parse(num, raw, bss_size):
    d = Dll(num, raw, bss_size)
    d.header_size, data_off, ro_off = struct.unpack_from(">III", raw)
    count, zero = struct.unpack_from(">HH", raw, 0xC)
    assert zero == 0 and u32(raw, 0x18) == 0
    assert d.header_size == 0x20 + 4 * count
    d.exports = [u32(raw, 0x10), u32(raw, 0x14)]
    d.exports += [u32(raw, 0x1C + 4 * i) for i in range(count)]
    assert u32(raw, 0x1C + 4 * count) == 0
    d.has_rodata, d.has_data = ro_off != NONE, data_off != NONE
    end = len(raw)
    if d.has_rodata:
        p = ro_off
        for lst, stop in ((d.got, END_GOT), (d.gp_relocs, END_GP), (d.data_relocs, END_DATA)):
            while u32(raw, p) != stop:
                lst.append(u32(raw, p))
                p += 4
            p += 4
        d.code = raw[d.header_size:ro_off]
        assert d.got[0] == 0 and d.got[1] == p - d.header_size, num
        real_end = d.got[3] + d.header_size
        ro_end = data_off if d.has_data else real_end
        assert d.got[2] + d.header_size == ro_end
        d.rodata = raw[p:ro_end]
        d.data = raw[data_off:real_end] if d.has_data else b""
        d.padding = end - real_end
        assert 0 <= d.padding < 16 and not any(raw[real_end:]), (num, d.padding)
    else:
        assert not d.has_data
        d.code = raw[d.header_size:]
    return d


def parse_all(dlls_bin, dlls_tab):
    out = []
    i = 0
    while True:
        off, bss = struct.unpack_from(">II", dlls_tab, 0x10 + 8 * i)
        end = u32(dlls_tab, 0x18 + 8 * i)
        if end == NONE:
            break
        out.append(parse(i + 1, dlls_bin[off:end], bss))
        i += 1
    return out


@dataclass
class DllInfo:
    num: int
    name: str
    note: str = ""


def dll_infos():
    """config/dlls.txt -> {num: DllInfo}"""
    out = {}
    for line in (ROOT / "config/dlls.txt").read_text().splitlines():
        body, _, note = line.partition("#")
        body = body.split()
        if body:
            out[int(body[0])] = DllInfo(int(body[0]), body[2], note.strip())
    return out


def stem(num, infos):
    return f"{num:03d}_{infos[num].name}" if num in infos else f"{num:03d}"
