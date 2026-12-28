"""Writers for common formats: PNG, WAV, MIDI.  Only the standard library is used."""
import math
import struct
import wave
import zlib

from .assets import BITS


# ---- pictures

def png(path, width, height, rgba):
    def chunk(kind, data):
        return struct.pack(">I", len(data)) + kind + data + struct.pack(">I", zlib.crc32(kind + data))
    row = width * 4
    lines = b"".join(b"\0" + rgba[y * row:(y + 1) * row] for y in range(height))
    path.write_bytes(b"\x89PNG\r\n\x1a\n" + chunk(b"IHDR", struct.pack(">IIBBBBB", width, height, 8, 6, 0, 0, 0))
                     + chunk(b"IDAT", zlib.compress(lines, 6)) + chunk(b"IEND", b""))


def _rgba16(v):
    r, g, b = v >> 11, v >> 6 & 31, v >> 1 & 31
    return bytes((r << 3 | r >> 2, g << 3 | g >> 2, b << 3 | b >> 2, 255 * (v & 1)))


RGBA16 = None


def rgba16(data):
    global RGBA16
    if RGBA16 is None:
        RGBA16 = [_rgba16(v) for v in range(0x10000)]
    return b"".join([RGBA16[v] for v in struct.unpack(f">{len(data) // 2}H", data)])


def unswap(data, row, half):
    """Odd lines are stored with the two halves of every 2 * half bytes swapped."""
    out = bytearray(data)
    for start in range(row, len(data) - row + 1, 2 * row):
        for i in range(start, start + row - half, 2 * half):
            out[i:i + 2 * half] = data[i + half:i + 2 * half] + data[i:i + half]
    return bytes(out)


GREY8 = [bytes((i, i, i, 255)) for i in range(256)]
GREY4 = [bytes((i * 17,) * 3 + (255,)) for i in range(16)]
IA8 = [bytes(((i >> 4) * 17,) * 3 + ((i & 15) * 17,)) for i in range(256)]
IA4 = [bytes(((i >> 1) * 255 // 7,) * 3 + (255 * (i & 1),)) for i in range(16)]


def texture_rgba(tex):
    """Texture (see Assets.texture) -> (width, height, RGBA bytes)."""
    w, h, f = tex.width, tex.height, tex.format
    row = w * BITS[f] // 8
    if len(tex.raw) == 0x20 + 2736 and w == 32 and h == 44:
        h = 32                                   # the rest are the smaller mipmaps
    data = unswap(tex.data[:row * h], row, 8 if f == 0 else 4)
    data += bytes(row * h - len(data))
    if f == 0:
        return w, h, data
    if f == 1:
        return w, h, rgba16(data)
    if f == 4:
        return w, h, b"".join([bytes((data[i],) * 3 + (data[i + 1],)) for i in range(0, len(data), 2)])
    if f in (2, 5):
        table = GREY8 if f == 2 else IA8
        return w, h, b"".join([table[v] for v in data])
    if f == 7:
        colours = rgba16(tex.palette)
        table = [colours[i:i + 4] for i in range(0, 64, 4)]
    else:
        table = GREY4 if f == 3 else IA4
    return w, h, b"".join([table[v >> 4] + table[v & 15] for v in data])


def mirrored(w, h, rgba, x, y):
    """The picture followed by its mirror image, for textures that repeat mirrored."""
    rows = [rgba[i * w * 4:(i + 1) * w * 4] for i in range(h)]
    if x:
        rows = [r + b"".join([r[i:i + 4] for i in range(len(r) - 4, -1, -4)]) for r in rows]
    if y:
        rows += rows[::-1]
    return w * (1 + x), h * (1 + y), b"".join(rows)


# ---- samples

def adpcm(data, book, order, predictors):
    """N64 ADPCM: 9 bytes hold 16 values.  book: s16 numbers, 8 per order and predictor."""
    vectors = [book[i * 8:i * 8 + 8] for i in range(order * predictors)]
    out, a, b = [], 0, 0
    if order != 2:
        raise ValueError(f"order {order}")
    for p in range(0, len(data) // 9 * 9, 9):
        head = data[p]
        scale = head >> 4
        index = (head & 15) * 2
        v, w = vectors[index], vectors[index + 1]
        w0, w1, w2, w3, w4, w5, w6 = w[:7]
        r = []
        for byte in data[p + 1:p + 9]:
            hi, lo = byte >> 4, byte & 15
            r.append((hi - 16 if hi > 7 else hi) << scale)
            r.append((lo - 16 if lo > 7 else lo) << scale)
        for k in (0, 8):
            r0, r1, r2, r3, r4, r5, r6, r7 = r[k:k + 8]
            s = (
                (v[0] * a + w0 * b >> 11) + r0,
                (v[1] * a + w1 * b + w0 * r0 >> 11) + r1,
                (v[2] * a + w2 * b + w1 * r0 + w0 * r1 >> 11) + r2,
                (v[3] * a + w3 * b + w2 * r0 + w1 * r1 + w0 * r2 >> 11) + r3,
                (v[4] * a + w4 * b + w3 * r0 + w2 * r1 + w1 * r2 + w0 * r3 >> 11) + r4,
                (v[5] * a + w5 * b + w4 * r0 + w3 * r1 + w2 * r2 + w1 * r3 + w0 * r4 >> 11) + r5,
                (v[6] * a + w6 * b + w5 * r0 + w4 * r1 + w3 * r2 + w2 * r3 + w1 * r4 + w0 * r5 >> 11) + r6,
                (v[7] * a + w[7] * b + w6 * r0 + w5 * r1 + w4 * r2 + w3 * r3 + w2 * r4 + w1 * r5 + w0 * r6 >> 11) + r7,
            )
            if max(s) > 32767 or min(s) < -32768:
                s = [max(-32768, min(32767, x)) for x in s]
            out += s
            a, b = s[6], s[7]
    return out


def wav(path, samples, rate):
    with wave.open(str(path), "wb") as f:
        f.setnchannels(1)
        f.setsampwidth(2)
        f.setframerate(rate)
        f.writeframes(struct.pack(f"<{len(samples)}h", *samples))


# ---- music

class _Track:
    """Bytes of one track of a compact sequence.  FE hh ll n repeats n bytes from
    hhll bytes before the FE; FE FE is a plain FE (__n_alCSeqGetByte)."""

    def __init__(self, data, pos):
        self.data, self.pos, self.copy, self.left = data, pos, 0, 0

    def byte(self):
        if self.left:
            self.left -= 1
            self.copy += 1
            return self.data[self.copy - 1]
        v = self.data[self.pos]
        self.pos += 1
        if v == 0xFE:
            hi = self.data[self.pos]
            self.pos += 1
            if hi != 0xFE:
                lo, count = self.data[self.pos], self.data[self.pos + 1]
                self.pos += 2
                self.copy, self.left = self.pos - 4 - (hi << 8 | lo), count
                return self.byte()
        return v

    def number(self):
        v = 0
        while True:
            b = self.byte()
            v = v << 7 | b & 0x7F
            if not b & 0x80:
                return v


def _varlen(v):
    out = bytes((v & 0x7F,))
    while v > 0x7F:
        v >>= 7
        out = bytes((v & 0x7F | 0x80,)) + out
    return out


def midi(seq):
    """Compact sequence of the N64 audio library -> standard MIDI file, type 1.
    Loops become the markers loopStart and loopEnd; notes get a real note-off."""
    offsets = struct.unpack_from(">16I", seq)
    division = struct.unpack_from(">I", seq, 64)[0]
    tracks = []
    for channel, start in enumerate(offsets):
        if not start:
            continue
        t, now, status, events = _Track(seq, start), 0, 0, []    # (time, order, bytes)
        while True:
            now += t.number()
            v = t.byte()
            if v == 0xFF:
                kind = t.byte()
                status = 0
                if kind == 0x51:
                    events.append((now, 1, b"\xff\x51\x03" + bytes((t.byte(), t.byte(), t.byte()))))
                elif kind == 0x2F:
                    break
                elif kind == 0x2E:
                    t.byte(), t.byte()
                    events.append((now, 1, b"\xff\x06\x09loopStart"))
                elif kind == 0x2D:               # u8 times (255 = for ever), u8 counter, u32 way back
                    times = t.data[t.pos]
                    t.pos += 6
                    text = b"loopEnd" + (b" %d" % times if times != 255 else b"")
                    events.append((now, 1, b"\xff\x06" + bytes((len(text),)) + text))
                else:
                    raise ValueError(f"unknown event FF {kind:02X}")
                continue
            if v & 0x80:
                status, first = v & 0xF0 | channel, t.byte()
            else:
                first = v
            if not status:
                raise ValueError("event without a status")
            if status & 0xF0 in (0xC0, 0xD0):
                events.append((now, 1, bytes((status, first))))
                continue
            second = t.byte()
            events.append((now, 2, bytes((status, first, second))))
            if status & 0xF0 == 0x90:
                events.append((now + t.number(), 0, bytes((0x80 | channel, first, 0))))
        events.sort(key=lambda e: e[:2])
        body, last = b"", 0
        for when, _, data in events:
            body += _varlen(when - last) + data
            last = when
        body += _varlen(max(0, now - last)) + b"\xff\x2f\x00"
        tracks.append(b"MTrk" + struct.pack(">I", len(body)) + body)
    return b"MThd" + struct.pack(">IHHH", 6, 1, len(tracks), division) + b"".join(tracks)


def extent(values):
    """Lowest and highest value, without a few that lie far away from all others."""
    n = len(values) // 50
    low, high = values[n], values[-1 - n]
    room = (high - low) / 2
    return max(values[0], low - room), min(values[-1], high + room)


def draw(triangles, size, yaw, pitch, background=(58, 52, 74)):
    """Picture of a model.  triangles: (texture as (w, h, rgba) or None, 3 x (x, y, z, u, v, r, g, b))"""
    cy, sy, cp, sp = math.cos(yaw), math.sin(yaw), math.cos(pitch), math.sin(pitch)
    points = []
    for _, corners in triangles:
        for x, y, z, *_ in corners:
            z, x = z * cy - x * sy, x * cy + z * sy
            points.append((x, y * cp - z * sp, y * sp + z * cp))
    out = bytearray(bytes((*background, 255)) * (size * size))
    if not points:
        return bytes(out)
    (x0, x1), (y0, y1) = (extent(sorted(p[k] for p in points)) for k in (0, 1))
    k = size * 0.94 / max(x1 - x0, y1 - y0, 1e-6)
    ox, oy = size / 2 - (x0 + x1) / 2 * k, size / 2 + (y0 + y1) / 2 * k
    depth = [-1e30] * (size * size)
    for n, (texture, corners) in enumerate(triangles):
        (ax, ay, az), (bx, by, bz), (cx, cy_, cz) = ((x * k + ox, oy - y * k, z) for x, y, z in points[3 * n:3 * n + 3])
        area = (bx - ax) * (cy_ - ay) - (cx - ax) * (by - ay)
        if abs(area) < 1e-9:
            continue
        tw, th, texels = texture or (1, 1, b"\xff\xff\xff\xff")
        rows = [(z, c[3] * tw, c[4] * th, *c[5:]) for z, c in zip((az, bz, cz), corners)]
        # every value v(x, y) = v0 + x * dx + y * dy
        steps = []
        for p, q, r in zip(*rows):
            dx = ((q - p) * (cy_ - ay) - (r - p) * (by - ay)) / area
            dy = ((r - p) * (bx - ax) - (q - p) * (cx - ax)) / area
            steps.append((p + (0.5 - ax) * dx + (0.5 - ay) * dy, dx, dy))
        edges = ((ax, ay, bx, by), (bx, by, cx, cy_), (cx, cy_, ax, ay))
        for y in range(max(0, math.ceil(min(ay, by, cy_) - 0.5)), min(size, math.ceil(max(ay, by, cy_) - 0.5))):
            cross = [px + (y + 0.5 - py) * (qx - px) / (qy - py) for px, py, qx, qy in edges if (py <= y + 0.5) != (qy <= y + 0.5)]
            if len(cross) < 2:
                continue
            left, right = max(0, math.ceil(min(cross) - 0.5)), min(size, math.ceil(max(cross) - 0.5))
            if left >= right:
                continue
            (z, u, v, r, g, b), (dz, du, dv, dr, dg, db) = zip(*((s + left * dx + y * dy, dx) for s, dx, dy in steps))
            for i in range(y * size + left, y * size + right):
                if z > depth[i]:
                    t = 4 * (math.floor(v) % th * tw + math.floor(u) % tw)
                    alpha = texels[t + 3]
                    if alpha > 250:
                        depth[i] = z
                        out[4 * i:4 * i + 3] = (int(texels[t] * r) // 255, int(texels[t + 1] * g) // 255, int(texels[t + 2] * b) // 255)
                    elif alpha > 8:
                        if alpha > 127:
                            depth[i] = z
                        for c, light in ((0, r), (1, g), (2, b)):
                            p = 4 * i + c
                            out[p] += int((texels[t + c] * light / 255 - out[p]) * alpha / 255)
                z += dz
                u += du
                v += dv
                r += dr
                g += dg
                b += db
    return bytes(out)
