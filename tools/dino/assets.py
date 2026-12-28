"""Decoders for the data files, used to generate the documentation tables."""
import struct
from collections import namedtuple

from .rom import FileSystem, file_names, load_baserom

NO_BLOCK = 0xFFF   # empty grid cell
Text = namedtuple("Text", "codes lines")
Obj = namedtuple("Obj", "id name dll scale models raw")
Map = namedtuple("Map", "id name kind width height origin grid objects")


class Assets:
    def __init__(self, files=None):
        """files: {name: bytes}; default is the ROM."""
        if files is None:
            fs = FileSystem(load_baserom())
            files = {n: fs.read(i) for i, (n, _) in enumerate(file_names())}
        self.f = files

    def tab32(self, name):
        b = self.f[name]
        return struct.unpack(f">{len(b) // 4}I", b[: len(b) // 4 * 4])

    def tab16(self, name):
        b = self.f[name]
        return struct.unpack(f">{len(b) // 2}H", b[: len(b) // 2 * 2])

    # OBJECTS.bin / OBJECTS.tab
    def objects(self):
        b, t, out = self.f["OBJECTS.bin"], self.tab32("OBJECTS.tab"), []
        for i, (a, c) in enumerate(zip(t, t[1:])):
            if c == 0xFFFFFFFF or c > len(b):
                break
            r = b[a:c]
            mods = struct.unpack_from(">I", r, 8)[0]
            n = r[0x5D]
            models = struct.unpack_from(f">{n}I", r, mods) if mods and mods + 4 * n <= len(r) else ()
            out.append(Obj(i, r[0x5F:0x6F].split(b"\0")[0].decode("latin1"),
                           struct.unpack_from(">H", r, 0x58)[0], struct.unpack_from(">f", r, 4)[0], models, r))
        return out

    # OBJINDEX.bin: id used in maps -> OBJECTS.bin number
    def object_index(self):
        return self.tab16("OBJINDEX.bin")

    # MAPINFO.bin: 28-character name, kind, flag, player object
    def map_names(self):
        b = self.f["MAPINFO.bin"]
        return [(b[i:i + 28].split(b"\0")[0].decode("latin1"), b[i + 28]) for i in range(0, len(b) - 31, 32)]

    # MAPS.bin / MAPS.tab: seven parts per map.  The header also has the size and
    # length of the object list, but both are out of date in a few maps.
    def maps(self):
        b, t, names = self.f["MAPS.bin"], self.tab32("MAPS.tab"), self.map_names()
        out = []
        for m in range((len(t) - 1) // 7):
            o = t[m * 7:m * 7 + 8]
            if o[6] == 0xFFFFFFFF:
                break
            w, h, ox, oz = struct.unpack_from(">4h", b, o[0])
            grid = [(c >> 17) & 0xFFF for c in struct.unpack_from(f">{w * h}I", b, o[1])]
            objs, p, end = [], o[4], o[5]
            while p + 24 <= end:
                oid, words = struct.unpack_from(">HB", b, p)
                if words == 0:
                    break
                objs.append((oid, struct.unpack_from(">3f", b, p + 8), b[p:p + 4 * words]))
                p += 4 * words
            name, kind = names[m] if m < len(names) else ("", 0)
            out.append(Map(m, name, kind, w, h, (ox, oz), grid, objs))
        return out

    def blocks_used(self, cells):
        """Grid cells -> BLOCKS.bin numbers."""
        trk, out = self.tab16("TRKBLK.tab"), set()
        for c in cells:
            if c != NO_BLOCK:
                out.add(trk[c >> 6] + (c & 63))
        return out

    # globalma.bin: x, z, layer, map, two linked maps
    def world(self):
        v = struct.iter_unpack(">6h", self.f["globalma.bin"])
        out = []
        for e in v:
            if e[3] < 0:
                break
            out.append(e)
        return out

    # GAMETEXT.bin / GAMETEXT.tab
    def texts(self, language=0):
        b, t = self.f["GAMETEXT.bin"], self.f["GAMETEXT.tab"]
        langs, n = struct.unpack_from(">HH", t)
        o = 4 + language * (5 * n + 4)
        p = struct.unpack_from(">I", t, o)[0]
        count = t[o + 4:o + 4 + n]
        size = struct.unpack_from(f">{n}H", t, o + 4 + n)
        out = []
        for i in range(n):
            r = b[p:p + size[i]]
            p += size[i]
            codes = struct.unpack_from(f">{count[i]}H", r) if len(r) >= 2 * count[i] else ()
            out.append(Text(codes, [x.decode("latin1") for x in r[2 * count[i]:].split(b"\0")[:count[i]]]))
        return out
