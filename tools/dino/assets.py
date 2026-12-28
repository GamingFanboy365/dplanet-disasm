"""Decoders for the data files, used to generate the documentation tables."""
import struct
import zlib
from collections import namedtuple

from .rom import FileSystem, file_names, load_baserom

NO_BLOCK = 0xFFF   # empty grid cell
Text = namedtuple("Text", "codes lines")
Obj = namedtuple("Obj", "id name dll scale models raw")
Map = namedtuple("Map", "id name kind width height origin grid objects")
Texture = namedtuple("Texture", "format width height data palette raw")
Anim = namedtuple("Anim", "loops joints frames frame_size tracks data root")

BITS = (32, 16, 8, 4, 16, 8, 4, 4)   # bits per pixel of texture formats 0-7


def unpack(b, o=0):
    """Rare's compression: little-endian size, byte 9, raw deflate."""
    size = struct.unpack_from("<I", b, o)[0]
    if b[o + 4] != 9:
        raise ValueError("not compressed data")
    out = zlib.decompressobj(-15).decompress(b[o + 5:], size + 1)
    if len(out) != size:
        raise ValueError(f"unpacked size {len(out)}, expected {size}")
    return out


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
            cells = min(w * h, (o[2] - o[1]) // 4)          # maps 91 and 95 have a size but no grid
            grid = [(c >> 17) & 0xFFF for c in struct.unpack_from(f">{cells}I", b, o[1])]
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

    # Everything below: see docs/file_formats.md.
    def records(self, name, fmt):
        """Files that are plain arrays."""
        b, n = self.f[name], struct.calcsize(fmt)
        return list(struct.iter_unpack(fmt, b[: len(b) // n * n]))

    def entries(self, name):
        """NAME.bin cut up by a NAME.tab of 32-bit offsets."""
        t, b = self.tab32(name + ".tab"), self.f[name + ".bin"]
        t = t[: t.index(0xFFFFFFFF)] if 0xFFFFFFFF in t else t
        for a, c in zip(t, t[1:]):
            yield b[a:c]

    # TEX0, TEX1: yields the frames of each texture, unpacked
    def textures(self, name):
        t, b = self.tab32(name + ".tab"), self.f[name + ".bin"]
        for a, c in zip(t, t[1:t.index(0xFFFFFFFF)]):
            n, r = a >> 24, b[a & 0xFFFFFF:c & 0xFFFFFF]
            starts = [struct.unpack_from(">I", r, 8 * k)[0] for k in range(n)] if n > 1 else [0]
            yield [unpack(r, o) for o in starts]

    @staticmethod
    def texture(raw):
        """One unpacked frame; pixels keep their odd-line word swap.
        The 233 with mipmaps (32x44) hold 2736 bytes: 32x32 down to 2x2."""
        w, h, f = raw[0] | (raw[0x1B] >> 4) << 8, raw[1] | (raw[0x1B] & 15) << 8, raw[2] & 15
        end = 0x20 + w * h * BITS[f] // 8
        return Texture(f, w, h, raw[0x20:end], raw[end:end + 32] if f == 7 else b"", raw)

    # MODELS.bin: ((animations, largest animation, streamed), unpacked model)
    def models(self):
        for r in self.entries("MODELS"):
            yield struct.unpack_from(">3H", r), unpack(r, 8)

    # BLOCKS.bin: (memory needed, unpacked block)
    def blocks(self):
        for r in self.entries("BLOCKS"):
            yield struct.unpack_from(">I", r)[0], unpack(r, 4)

    def voxmaps(self):
        return [unpack(r) if r else None for r in self.entries("VOXMAP")]

    # HITS.bin, MODLINES.bin: x1 x2 y1 y2 z1 z2, height 1, height 2, two flags, id
    def lines(self, name="HITS"):
        return [list(struct.iter_unpack(">6h4B2h", r[: len(r) // 20 * 20])) for r in self.entries(name)]

    # ANIM.bin: tracks = 3 rotations per joint, each (value, bits[, value, bits]...)
    def anims(self):
        for r in self.entries("ANIM"):
            data, root = struct.unpack_from(">2h", r, 2)
            joints, frames, size = r[6:9]
            words = struct.unpack_from(f">{(data - 10) // 2}H", r, 10)
            p, tracks = 0, []
            for _ in range(joints * 3):
                part = [words[p]]
                more = words[p] & 0x10
                p += 1
                if more:
                    if words[p] & 0x10:
                        more = words[p] & 0x20
                        part.append(words[p])
                        p += 1
                    if more:
                        part.append(words[p])
                        p += 1
                tracks.append(part)
            yield Anim(bool(r[1] >> 4), joints, frames, size, tracks, r[data:data + frames * size], r[root:] if root else b"")

    # MODANIM.bin: animation numbers per model, -1 between banks
    def model_anims(self):
        t, b = self.tab16("MODANIM.tab"), self.f["MODANIM.bin"]
        return [struct.unpack_from(f">{(c - a) // 2}h", b, a) for a, c in zip(t, t[1:])]

    # OBJSEQ.bin: per actor of a sequence (placement id, flags, object id)
    def sequences(self):
        t, r = self.tab16("OBJSEQ.tab"), self.records("OBJSEQ.bin", ">IHH")
        return [r[a:c] for a, c in zip(t, t[1:t.index(0xFFFF)])]

    # ANIMCURVES.bin: per actor (commands, keys)
    def curves(self):
        b = self.f["ANIMCURVES.bin"]
        for size, n, o in self.records("ANIMCURVES.tab", ">HHI"):
            if o != 0xFFFFFFFF:
                keys = o + 4 * n
                yield (list(struct.iter_unpack(">BBh", b[o:keys])), list(struct.iter_unpack(">fBBh", b[keys:o + size])))

    # BITTABLE.bin: (bank, first bit, bits, task number or None)
    def flags(self):
        return [(k >> 6, bit, (k & 31) + 1, task if k & 32 else None)
                for bit, k, task in self.records("BITTABLE.bin", ">HBB")]

    # AUDIO.bin part 0: sample or speech, volume, minimum volume, pitch in %, pan,
    # reverb, 3D, unknown, inner and outer distance
    def sounds(self):
        end = self.tab32("AUDIO.tab")[1]
        return list(struct.iter_unpack(">H6B3H", self.f["AUDIO.bin"][:end // 14 * 14]))
