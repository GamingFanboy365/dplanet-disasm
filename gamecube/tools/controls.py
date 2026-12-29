#!/usr/bin/env python3
"""Changes the pictures and texts of the game that show or name the controller, for the GameCube version.

mkiso.py calls port() while it builds the disc: new TEX0 and GAMETEXT files, made from those of your ROM.
The buttons and the sketch of the controller are drawn here; the logos come from art/. What each button does: src/os_pad.c.

    controls.py ROM.z64 FOLDER      saves the pictures as PNG, to look at them"""
import math
import re
import struct
import sys
import xml.etree.ElementTree as ElementTree
import zlib
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
sys.path.insert(0, str(ROOT / "tools"))
from dino import media  # noqa: E402
from dino.assets import Assets  # noqa: E402

ART = ROOT / "gamecube/art"

# ---- shapes: lists of contours, a contour is a list of points; together they cover everything they turn around


def oriented(points):
    area = sum(a[0] * b[1] - b[0] * a[1] for a, b in zip(points, points[1:] + points[:1]))
    return points if area > 0 else points[::-1]


def circle(x, y, r, corners=0, turn=0.0):
    n = corners or max(12, int(r * 3))
    return [(x + r * math.cos(turn + 2 * math.pi * i / n), y + r * math.sin(turn + 2 * math.pi * i / n)) for i in range(n)]


def stroke(points, width, closed=False):
    """A line with round ends and corners"""
    out = [circle(x, y, width / 2, 12) for x, y in points]
    for a, b in zip(points, points[1:] + (points[:1] if closed else [])):
        long = math.hypot(b[0] - a[0], b[1] - a[1])
        if long > 1e-6:
            u, v = (b[1] - a[1]) / long * width / 2, (a[0] - b[0]) / long * width / 2
            out.append(oriented([(a[0] + u, a[1] + v), (b[0] + u, b[1] + v), (b[0] - u, b[1] - v), (a[0] - u, a[1] - v)]))
    return out


def smooth(points, closed=False, steps=8):
    """A curve through the points (Catmull-Rom)"""
    n = len(points)
    get = (lambda i: points[i % n]) if closed else (lambda i: points[max(0, min(n - 1, i))])
    out = []
    for i in range(n if closed else n - 1):
        p, q, r, s = (get(i + k) for k in (-1, 0, 1, 2))
        for k in range(steps):
            t = k / steps
            out.append(tuple(0.5 * (2 * q[c] + (r[c] - p[c]) * t + (2 * p[c] - 5 * q[c] + 4 * r[c] - s[c]) * t * t
                                    + (3 * q[c] - p[c] - 3 * r[c] + s[c]) * t ** 3) for c in (0, 1)))
    return out if closed else out + [points[-1]]


def move(shape, scale=1.0, x=0.0, y=0.0, wide=1.0):
    return [[(px * scale * wide + x, py * scale + y) for px, py in c] for c in shape]


LETTERS = {     # lines in a box of 6 x 8 around 0, 0
    "A": [[(-3, 4), (0, -4), (3, 4)], [(-1.9, 1.5), (1.9, 1.5)]],
    "B": [[(-2.5, -4), (-2.5, 4), (1, 4), (2.6, 3), (2.6, 1), (1, 0), (-2.5, 0)], [(1, 0), (2.2, -1), (2.2, -3), (1, -4), (-2.5, -4)]],
    "C": [[(2.7, -2.4), (1.4, -3.8), (-1, -4), (-2.6, -2.4), (-2.6, 2.4), (-1, 4), (1.4, 3.8), (2.7, 2.4)]],
    "L": [[(-2.3, -4), (-2.3, 4), (2.7, 4)]],
    "X": [[(-2.8, -4), (2.8, 4)], [(2.8, -4), (-2.8, 4)]],
    "Y": [[(-3, -4), (0, 0), (3, -4)], [(0, 0), (0, 4)]],
    "Z": [[(-2.7, -4), (2.7, -4), (-2.7, 4), (2.7, 4)]],
}


def letter(name, x, y, scale, width):
    return [c for line in LETTERS[name] for c in stroke([(x + px * scale, y + py * scale) for px, py in line], width)]


# ---- pictures


class Picture:
    """Colours are multiplied by their alpha while drawing."""
    ROWS = 4                                    # lines looked at in each pixel; along x the edges are exact

    def __init__(self, width, height, rgba=None):
        self.w, self.h = width, height
        self.px = [[0.0] * 4 for _ in range(width * height)]
        if rgba:
            for i, p in enumerate(self.px):
                a = rgba[4 * i + 3] / 255
                p[:] = [rgba[4 * i] * a, rgba[4 * i + 1] * a, rgba[4 * i + 2] * a, a]

    def cover(self, shape):
        """How much of each pixel the shape covers -> {index: 0..1}"""
        out = {}
        edges = [(a, b) for c in shape for a, b in zip(c, c[1:] + c[:1]) if a[1] != b[1]]
        rows = {}
        for a, b in edges:
            low, high = sorted((a[1], b[1]))
            for k in range(max(0, math.ceil(low * self.ROWS - 0.5)), min(self.h * self.ROWS, math.ceil(high * self.ROWS - 0.5))):
                y = (k + 0.5) / self.ROWS
                rows.setdefault(k, []).append((a[0] + (y - a[1]) * (b[0] - a[0]) / (b[1] - a[1]), 1 if b[1] > a[1] else -1))
        for k, hits in rows.items():
            base, turns, hits = k // self.ROWS * self.w, 0, sorted(hits)
            for (x0, way), (x1, _) in zip(hits, hits[1:]):
                turns += way
                x0, x1 = max(0.0, x0), min(float(self.w), x1)
                if not turns or x1 <= x0:
                    continue
                for x in range(int(x0), min(self.w, math.ceil(x1))):
                    out[base + x] = out.get(base + x, 0) + (min(x1, x + 1) - max(x0, x)) / self.ROWS
        return out

    def paint(self, cover, colour, alpha=1.0):
        """colour: (r, g, b) or a function of x, y"""
        for i, part in cover.items():
            r, g, b = colour(i % self.w, i // self.w) if callable(colour) else colour
            a = min(1.0, part) * alpha
            p = self.px[i]
            p[0], p[1], p[2], p[3] = (r * a + p[0] * (1 - a), g * a + p[1] * (1 - a), b * a + p[2] * (1 - a), a + p[3] * (1 - a))

    def fill(self, shape, colour, alpha=1.0):
        self.paint(self.cover(shape), colour, alpha)

    def clear(self, x0, y0):
        for y in range(y0, self.h):
            for x in range(x0, self.w):
                self.px[y * self.w + x] = [0.0] * 4

    def erase(self, x, y):
        self.px[y * self.w + x] = [0.0] * 4

    def moved(self, dx, dy):
        out = Picture(self.w, self.h)
        for y in range(max(0, dy), min(self.h, self.h + dy)):
            for x in range(max(0, dx), min(self.w, self.w + dx)):
                out.px[y * self.w + x] = self.px[(y - dy) * self.w + x - dx]
        return out

    def rgba(self):
        out = bytearray()
        for r, g, b, a in self.px:
            out += bytes((*(max(0, min(255, round(c / a))) for c in (r, g, b)), round(min(1, a) * 255))) if a > 0.002 else bytes(4)
        return bytes(out)


def blurred(picture, radius):
    """How much of each pixel is covered after two box blurs"""
    w, h = picture.w, picture.h
    a = [p[3] for p in picture.px]
    for _ in range(2):
        for count, step, lines, jump in ((w, 1, h, w), (h, w, w, 1)):
            new = [0.0] * (w * h)
            for line in range(lines):
                row = [a[line * jump + i * step] for i in range(count)]
                for i in range(count):
                    part = row[max(0, i - radius):i + radius + 1]
                    new[line * jump + i * step] = sum(part) / (2 * radius + 1)
            a = new
    return {i: v for i, v in enumerate(a) if v > 0.003}


# ---- the buttons, in a square of 24 x 24

DARK, WHITE = (28, 26, 38), (250, 250, 252)
GREY, TEAL, RED, BLUE = (186, 190, 196), (0, 168, 150), (220, 24, 44), (58, 66, 214)


def button(picture, name, size=24.0, x=0.0, y=0.0, light=1.0, wide=1.0):
    ink = WHITE
    if name == "A":
        make, colour, at = (lambda d: [circle(12, 12, 10 + d)]), TEAL, (12, 12)
    elif name == "B":
        make, colour, at = (lambda d: [circle(12, 12, 9 + d)]), RED, (12, 12)
    elif name == "X":
        make, colour, at, ink = (lambda d: stroke(smooth([(11.2, 7.5), (13, 12), (11.2, 16.5)]), 12.5 + 2 * d)), GREY, (12.7, 12), DARK
    elif name == "Y":
        make, colour, at, ink = (lambda d: stroke(smooth([(7.5, 13), (12, 11.2), (16.5, 13)]), 12.5 + 2 * d)), GREY, (12, 11), DARK
    elif name == "Z":
        make, colour, at = (lambda d: stroke([(8, 12.8), (16, 11.2)], 12.5 + 2 * d)), BLUE, (12, 12)
    elif name == "L":
        top = [(5, 18), (5, 12), (8.5, 7.5), (13, 6), (17.5, 7), (19, 18)]
        make, colour, at, ink = (lambda d: [oriented(top)] + stroke(top, 3.6 + 2 * d, True)), GREY, (12, 12.5), DARK
    else:                                       # "up": the control pad with its upper arm marked
        cross = [(9, 3), (15, 3), (15, 9), (21, 9), (21, 15), (15, 15), (15, 21), (9, 21), (9, 15), (3, 15), (3, 9), (9, 9)]
        make, colour, at = (lambda d: [oriented(cross)] + stroke(cross, 1.4 + 2 * d, True)), GREY, None

    def place(shape):
        s = size / 24
        return move([[((px - 12) * wide + 12, py) for px, py in c] for c in shape], s, x, y)

    def shade(px, py):
        t = ((px + 0.5 - x) / size + 1.6 * (py + 0.5 - y) / size) / 2.6       # lighter at the upper left
        f = light * (1.22 - 0.5 * t)
        return tuple(min(255, c * f + 14 * light * (1 - t)) for c in colour)
    picture.fill(place(make(1.0)), DARK)
    picture.fill(place(make(0.0)), shade)
    if at:
        ink = tuple(c * (0.55 + 0.45 * light) for c in ink)
        picture.fill(place(letter(name, *at, 1.12 if name in "AB" else 1.0, 2.1)), ink)
    else:
        picture.fill(place([oriented([(12, 3.2), (15.6, 8.6), (8.4, 8.6)])]), (255, 196, 0))


def badge(picture, name, x, y):
    """A small letter next to a picture of the game"""
    picture.fill(letter(name, x, y, 0.85, 3.6), DARK)
    picture.fill(letter(name, x, y, 0.85, 1.6), (255, 236, 120))


# ---- logos

NUMBER = re.compile(r"[MmLlHhVvCcSsZz]|-?(?:\d+\.?\d*|\.\d+)")


def svg_path(text):
    """The commands that the two logos use -> contours"""
    parts, out, now, at, i, last = NUMBER.findall(text), [], [], (0.0, 0.0), 0, None
    command = ""
    counts = {"M": 2, "L": 2, "H": 1, "V": 1, "C": 6, "S": 4}
    while i < len(parts):
        if parts[i].isalpha():
            command = parts[i]
            i += 1
        kind = command.upper()
        if kind == "Z":
            if now:
                out.append(now)
                at, now = now[0], []
            command = "M"
            continue
        v = [float(n) for n in parts[i:i + counts[kind]]]
        i += counts[kind]
        if command.islower():
            v = [n + at[{"H": 0, "V": 1}.get(kind, k % 2)] for k, n in enumerate(v)]
        if kind == "M":
            if now:
                out.append(now)
            at = (v[0], v[1])
            now, command = [at], "l" if command == "m" else "L"
            continue
        if not now:
            now = [at]
        if kind in "CS":
            a = at
            if kind == "S":
                v = [2 * a[0] - last[0], 2 * a[1] - last[1], *v] if last else [*a, *v]
            for k in range(1, 9):
                t = k / 8
                now.append(tuple((1 - t) ** 3 * a[c] + 3 * (1 - t) ** 2 * t * v[c] + 3 * (1 - t) * t * t * v[2 + c] + t ** 3 * v[4 + c]
                                 for c in (0, 1)))
            last, at = (v[2], v[3]), (v[4], v[5])
            continue
        last = None
        at = {"L": lambda: (v[0], v[1]), "H": lambda: (v[0], at[1]), "V": lambda: (at[0], v[0])}[kind]()
        now.append(at)
    return out + ([now] if now else [])


def tag(element):
    return element.tag.rsplit("}", 1)[-1]


def draw_symbol(picture, x, y, height):
    """art/gamecube_symbol.svg: areas with one colour or a gradient"""
    root = ElementTree.parse(ART / "gamecube_symbol.svg").getroot()
    left, top, _, high = (float(n) for n in root.get("viewBox").split())
    scale, gradients = height / high, {}

    def rgb(text):
        text = text.lstrip("#")
        text = "".join(c * 2 for c in text) if len(text) == 3 else text
        return tuple(int(text[k:k + 2], 16) for k in (0, 2, 4))
    for e in root.iter():
        if tag(e) == "linearGradient":
            stops = [(float(s.get("offset", 0)), rgb(re.search(r"stop-color:(#\w+)", s.get("style"))[1])) for s in e if tag(s) == "stop"]
            gradients[e.get("id")] = [float(e.get(k)) for k in ("x1", "y1", "x2", "y2")], stops
        elif tag(e) == "path":
            paint = re.search(r"fill:([^;]+)", e.get("style"))[1]
            colour = rgb(paint) if paint[0] == "#" else None
            if not colour:
                (x1, y1, x2, y2), stops = gradients[paint[5:-1]]

                def colour(px, py, x1=x1, y1=y1, dx=x2 - x1, dy=y2 - y1, stops=stops):
                    u, v = (px + 0.5 - x) / scale + left, (py + 0.5 - y) / scale + top
                    t = ((u - x1) * dx + (v - y1) * dy) / (dx * dx + dy * dy)
                    if t <= stops[0][0]:
                        return stops[0][1]
                    for (a, c), (b, d) in zip(stops, stops[1:]):
                        if t <= b:
                            f = (t - a) / (b - a) if b > a else 1
                            return tuple(m + (n - m) * f for m, n in zip(c, d))
                    return stops[-1][1]
            picture.fill(move(svg_path(e.get("d")), scale, x - left * scale, y - top * scale), colour)


def wordmark():
    """The words of art/gamecube_wordmark.svg, without the symbol at their left"""
    root, out = ElementTree.parse(ART / "gamecube_wordmark.svg").getroot(), []
    for e in root.iter():
        shapes = []
        if tag(e) == "path":
            shapes = svg_path(e.get("d"))
        elif tag(e) == "polyline":
            v = [float(n) for n in re.split(r"[\s,]+", e.get("points").strip())]
            shapes = [list(zip(v[::2], v[1::2]))]
        elif tag(e) == "rect":
            x, y, w, h = (float(e.get(k)) for k in ("x", "y", "width", "height"))
            shapes = [[(x, y), (x + w, y), (x + w, y + h), (x, y + h)]]
        if shapes and min(p[0] for c in shapes for p in c) > 800:
            out.append(shapes)
    return out


def logo(width, height, words=True):
    """The picture that stands for the Nintendo 64 logo"""
    p = Picture(width, height)
    high = height - 10
    if not words:
        draw_symbol(p, (width - high * 104 / 120) / 2, 5, high)
        return p
    draw_symbol(p, 12, 5, high)
    words, left = wordmark(), 12 + high * 104 / 120 + 14
    scale = (width - 12 - left) / (3840 - 952)
    for shapes in words:                        # NINTENDO, then GAMECUBE
        big = max(q[1] for c in shapes for q in c) > 400
        shape = move(shapes, scale, left - 952 * scale, height / 2 - 418 * scale)
        cover = {}
        for c in shape:                         # letters with holes: areas covered twice are empty
            for i, part in p.cover([c]).items():
                a = cover.get(i, 0)
                cover[i] = a + part - 2 * a * part
        p.paint(cover, (214, 212, 238) if big else (170, 168, 214))
    return p


def glow(picture, texture):
    """The white shine behind it"""
    p = Picture(picture.w, picture.h)
    p.paint({i: min(1, 2.2 * v) for i, v in blurred(picture, 3).items()}, (255, 255, 255))
    return p


# ---- the logo as a model, in place of the one of the Nintendo 64: number 591, the marker of warp points and others

SIDE, INNER, THIN = 0.305, 0.463, 0.034    # of the length of the cube: bands, small cube, thickness of the bands
BOXES = [       # x to the right, y to the left, z down, from the corner in front; the areas are those of the symbol
    ((0, 1 - SIDE, 0), (1, 1, THIN)), ((1 - SIDE, 0.25, 0), (1, 1 - SIDE, THIN)),                       # top
    ((0, 1 - SIDE, THIN), (THIN, 1, 1)), ((0, 0, 1 - SIDE), (THIN, 1 - SIDE, 1)),                       # left
    ((THIN, 0, 1 - SIDE), (1, THIN, 1)), ((1 - SIDE, 0, 0), (1, THIN, 1 - SIDE)), ((INNER, 0, 0), (1 - SIDE, THIN, 0.334)),  # right
    ((0, 0, 0), (INNER, INNER, INNER))]


def cube_colour(axis, end, x, y, z):
    """The gradients of the symbol; what it does not show, the back, is dark"""
    def mix(a, b, t):
        t = max(0, min(1, t))
        return tuple(round(m + (n - m) * t) for m, n in zip(a, b))
    white, lilac = (252, 250, 251), (170, 172, 210)
    if end:
        return ((72, 66, 128), (60, 53, 110), (50, 44, 100))[axis]
    if axis == 2:                               # seen from above
        return mix(white, lilac, (x + y - 0.5) / 1.2) if z < 0.5 else mix(white, (137, 140, 191), (x - y + 0.7) / 1.4)
    if axis == 0:                               # from the left
        if z > 0.5:
            return mix((136, 142, 188), (102, 102, 153), y / 0.75)
        return mix((158, 165, 211), (118, 117, 174), 1 - y) if x > 0.5 else mix((167, 179, 217), (102, 102, 153), y / 0.75)
    if y > 0.2:                                 # from the right: the edges, then the big face
        return 69, 61, 118
    return mix((73, 84, 130), (135, 137, 188), ((51.5 * x - 9.7) * 42.8 + (59.4 * z - 29.7 * x - 4.6) * 28.1) / 2622)


MODEL, PLAIN = 591, 239                     # a white texture of the game


def cube():
    """-> [(four corners, their colours)] with the corners against the clock, seen from outside"""
    out = []
    for low, high in BOXES:
        for axis, end in ((0, 0), (0, 1), (1, 0), (1, 1), (2, 0), (2, 1)):
            b, c = (axis + 1) % 3, (axis + 2) % 3
            at = (high if end else low)[axis]
            corners = []
            for p, q in ((low[b], low[c]), (high[b], low[c]), (high[b], high[c]), (low[b], high[c])):
                v = [0.0] * 3
                v[axis], v[b], v[c] = at, p, q
                corners.append(tuple(v))
            out_side = [sum(v[k] for v in corners) / 4 + (0.001 if end else -0.001) * (k == axis) for k in range(3)]
            if any(all(lo[k] <= v[k] + (out_side[axis] - at) * (k == axis) <= hi[k] for v in corners for k in range(3))
                   for lo, hi in BOXES if (lo, hi) != (low, high)):
                continue                        # covered by another part
            if end:                             # x, y, z are a left-handed system
                corners.reverse()
            out.append((corners, [cube_colour(axis, end, *v) for v in corners]))
    return out


def cube_model(old):
    """A model with the parts of the old one that every model has -> data"""
    faces, d = cube(), bytearray(old[:0x80])
    vertices, triangles, commands, shapes, bounds = b"", 0, [], b"", b""
    start, dl = struct.unpack_from(">I", old, 0xC)[0], []
    dl = [old[k:k + 8] for k in range(start, start + 40, 8)]       # matrix, texture and settings
    for first in range(0, len(faces), 8):
        part = faces[first:first + 8]
        points = []
        for corners, colours in part:
            for (x, y, z), c in zip(corners, colours):
                p = tuple(round((v - 0.5) * 92) for v in (x, 1 - z, 1 - y))
                points.append(p)
                vertices += struct.pack(">3hH2h4B", *p, 0, 0, 0, *c, 255)
        shapes += struct.pack(">B3B2B3HI", 0, 255, 255, 255, len(set(points)), len(points), first * 4, len(dl), 0, triangles)
        n = len(points)
        dl.append(struct.pack(">2I", 0x01000000 | n << 12 | 2 * n, 0x05000000 | first * 64))
        for k in range(0, n, 4):
            a, b, c, e = (2 * (k + j) for j in range(4))
            dl.append(bytes((6, a, b, c, 0, a, c, e)))
            triangles += 2
        bounds += struct.pack(">6h", *(f(p[k] for p in points) for k in range(3) for f in (max, min)))
    count = len(shapes) // 16
    shapes += struct.pack(">B3B2B3HI", 0, 0, 0, 0, 1, 1, len(vertices) // 16, triangles, 0x600, 0x01010101)
    dl += [bytes.fromhex(x) for x in ("e700000000000000", "df00000000000000", "df00000000000000")]

    def add(offset, data):
        d.extend(b"\0" * (-len(d) % 8))
        struct.pack_into(">I", d, offset, len(d))
        d.extend(data)
    add(0x04, vertices)
    add(0x08, shapes)
    add(0x00, struct.pack(">I2B2B", PLAIN, 16, 16, 0x11, 0))
    add(0x18, bytes(8))                         # no lighting: the colours stay as they are
    add(0x14, bytes(len(vertices) // 8))
    add(0x34, bounds + bytes(12 * (triangles - count)))
    add(0x0C, b"".join(dl))
    change = struct.unpack_from(">I", old, 0x38)[0]
    add(0x38, old[change:change + 0x18])        # the same command as before, as the start of the list is the same
    struct.pack_into(">I", d, 0x58, len(d))
    struct.pack_into(">2h", d, 0x62, len(vertices) // 16, triangles)
    struct.pack_into(">h", d, 0x6C, len(dl))
    d[0x70], d[0x73] = count, 1
    return bytes(d)


def new_models(files):
    data, table = files["MODELS.bin"], files["MODELS.tab"]
    starts = [x for x in struct.unpack(f">{len(table) // 4}I", table)]
    a, b = starts[MODEL], starts[MODEL + 1]
    size = struct.unpack_from("<I", data, a + 8)[0]
    old = zlib.decompressobj(-15).decompress(data[a + 13:b], size)
    new = data[a:a + 8] + padded(pack(cube_model(old)))
    grow = len(new) - (b - a)                   # the others move
    starts = [x + grow if i > MODEL and x != 0xFFFFFFFF else x for i, x in enumerate(starts)]
    return data[:a] + new + data[b:], struct.pack(f">{len(starts)}I", *starts)


# ---- the page VIEW LAYOUT: a sketch of the controller on the game's paper

LINE = (250, 202, 128)
# The texts are part of the picture, because the game's own small ones cannot be read on a tube TV: name of the button and what it
# does, upper left corner, start of the line to the button, and the button in the numbers of the sketch.
LABELS = [
    ("L BUTTON", ["Lock on"], (50, 46), (142, 70), (290, 110)),
    ("CONTROL STICK", ["Move", "Aim"], (46, 116), (110, 150), (325, 410)),
    ("CONTROL PAD", ["Look around"], (96, 366), (162, 361), (535, 700)),
    ("START", ["Pause"], (284, 330), (307, 325), (768, 425)),
    ("R BUTTON", ["Status"], (318, 46), (374, 82), (1240, 118)),
    ("C STICK", ["Camera"], (434, 366), (448, 361), (1030, 745)),
    ("Z BUTTON", ["Sidekick"], (496, 48), (488, 66), (1290, 160)),
    ("Y BUTTON", ["Spells"], (496, 98), (488, 116), (1190, 256)),
    ("X BUTTON", ["Objects"], (496, 148), (488, 166), (1385, 390)),
    ("A BUTTON", ["Action", "Attack"], (496, 198), (488, 218), (1240, 425)),
    ("B BUTTON", ["Cancel", "Dodge"], (496, 268), (488, 290), (1060, 510))]


def letters(files, font=3):
    """The bold font of the game's subtitles -> function(text, x, y, height, page width) -> how much of each pixel of
    a page it covers. The letters are very narrow, so they get wider and further apart than they are."""
    d = files["FONTS.bin"][4 + 0x8C0 * font:][:0x8C0]
    assets = Assets({n: files[n] for n in ("TEX0.bin", "TEX0.tab")})
    old, numbers, sheets = list(assets.textures("TEX0")), struct.unpack_from(">64h", d, 0x40), {}

    def write(text, x, y, tall, width):
        out, wide = {}, tall * 1.25
        for c in text:
            t, advance, dx, dy, u, v, w, h = struct.unpack_from(">2B2b4B", d, 0x1C0 + 8 * (ord(c) - 32))
            if c == " " or t == 0xFF:
                x += struct.unpack_from(">H", d, 0x24)[0] * wide * 1.4
                continue
            if t not in sheets:
                sheets[t] = media.texture_rgba(assets.texture(old[numbers[t]][0]))
            sheet_w, _, rgba = sheets[t]

            def dot(i, j):
                return rgba[4 * ((v + j) * sheet_w + u + i) + 3] / 255 if 0 <= i < w and 0 <= j < h else 0.0
            left, top = x + dx * wide, y + dy * tall
            for py in range(int(top) - 1, int(top + h * tall) + 2):
                for px in range(int(left) - 1, int(left + w * wide) + 2):
                    a, b = (px + 0.5 - left) / wide - 0.5, (py + 0.5 - top) / tall - 0.5
                    i, j = math.floor(a), math.floor(b)
                    a, b = a - i, b - j
                    k = (dot(i, j) * (1 - a) + dot(i + 1, j) * a) * (1 - b) + (dot(i, j + 1) * (1 - a) + dot(i + 1, j + 1) * a) * b
                    k = min(1.0, max(0.0, (k - 0.5) * tall * 1.4 + 0.5))      # sharp edges again
                    if k > 0:
                        out[py * width + px] = max(out.get(py * width + px, 0), k)
            x += advance * wide + 1.5
        return out
    return write


def sketch(p, write):

    def at(points):
        return [(311 + (x - 768) * 0.185, 215 + (y - 600) * 0.185) for x, y in points]
    disc = [(1200 + 255 * math.sin(math.radians(a)), 422 - 255 * math.cos(math.radians(a))) for a in range(-10, 150, 15)]
    right = [(765, 57), (870, 62), (970, 76), (1080, 108), *disc[1:], (1262, 690), (1213, 742), (1180, 815), (1118, 880), (1000, 915),
             (893, 882), (833, 805), (820, 730), (848, 645), (900, 588), (940, 527), (860, 502), (765, 497)]
    body = right + [(1536 - x, y) for x, y in right[-2:0:-1]]
    grip = [(1452, 480), (1478, 650), (1485, 850), (1468, 1010), (1432, 1105), (1380, 1140), (1322, 1110), (1278, 1000), (1242, 850), (1213, 742)]
    seam = [(1200, 168), (1060, 205), (975, 300), (946, 420), (940, 527)]
    trigger = [(1140, 113), (1185, 84), (1250, 88), (1315, 130), (1345, 190)]
    z = [(1135, 116), (1180, 108), (1260, 134), (1335, 172), (1362, 214), (1245, 168)]

    def both(points):
        return [points, [(1536 - x, y) for x, y in points]]
    outline = at(smooth(body, True))
    grips = [at(smooth(g)) for g in both(grip)]
    triggers = [at(smooth(t)) for t in both(trigger)]
    whole = Picture(p.w, p.h)
    whole.fill([oriented(c) for c in [outline, *grips, *triggers]], (0, 0, 0))
    inside = {i: q[3] for i, q in enumerate(whole.px) if q[3] > 0}
    p.paint(blurred(whole, 9), (10, 5, 0), 0.6)
    p.paint(inside, (18, 10, 2), 0.5)

    def draw(points, closed=False, width=1.5, alpha=0.9):
        """Two lines that do not quite meet, as from a pencil"""
        for k in range(2):
            wobble = [(x + 0.3 * math.sin(0.31 * i + 2.1 * k + x), y + 0.3 * math.sin(0.37 * i + 1.7 * k + y)) for i, (x, y) in enumerate(points)]
            p.fill(stroke(wobble, width if not k else width * 0.6, closed), LINE, alpha if not k else alpha * 0.55)

    def hatch(shape, alpha, gap=4.2, slope=0.55):
        area = p.cover(shape)
        xs, ys = [q[0] for c in shape for q in c], [q[1] for c in shape for q in c]
        n = int((max(xs) - min(xs) + max(ys) - min(ys)) / gap) + 2
        for k in range(n):
            x = min(xs) + k * gap + 0.9 * math.sin(k * 2.7)
            line = p.cover(stroke([(x, min(ys)), (x - (max(ys) - min(ys)) * slope, max(ys))], 0.8))
            p.paint({i: v * area[i] for i, v in line.items() if i in area}, LINE, alpha * (0.75 + 0.25 * math.sin(k * 1.3)))
    body_shape = [oriented(outline)]
    hatch(body_shape, 0.2)
    for g in grips:
        hatch([oriented(g)], 0.42, 3.4)
    for t in triggers:
        draw(t)
    for g in grips:
        draw(g)
    draw(at(smooth(z, True)), True)
    hatch([oriented(at(smooth(z, True)))], 0.7, 2.6)
    draw(outline, True, 1.8)
    for s in both(seam):
        draw(at(smooth(s)), alpha=0.6)

    def round_(x, y, r, corners=0, turn=0.0, **how):
        draw(at(circle(x, y, r, corners or 28, turn)), True, **how)

    def empty(shape, alpha=0.55):
        p.fill([oriented(c) for c in shape], (14, 8, 2), alpha)
    for x, y, r, inner in ((325, 410, 118, 92), (1005, 735, 118, 62)):          # the two sticks
        empty([at(circle(x, y, r, 8, math.pi / 2))])
        round_(x, y, r, 8, math.pi / 2)
        round_(x, y, inner)
    round_(325, 410, 168, width=1.1, alpha=0.5)
    for r in (60, 40, 18):
        round_(325, 410, r, width=1.1)
    cross = [(503, 640), (567, 640), (567, 703), (632, 703), (632, 767), (567, 767), (567, 830), (503, 830), (503, 767), (438, 767), (438, 703), (503, 703)]
    empty([at(cross)])
    draw(at(cross), True)
    p.fill([oriented(at([(535, 655), (556, 692), (514, 692)]))], LINE)
    for name, x, y, r in (("A", 1207, 417, 85), ("B", 1043, 498, 55), ("", 768, 425, 33)):
        empty([at(circle(x, y, r))])
        hatch([at(circle(x, y, r))], 0.4, 3)
        round_(x, y, r)
        if name:
            p.fill(letter(name, *at([(x, y)])[0], 1.1 if name == "A" else 0.9, 1.6), LINE)
    for name, line, x, y in (("X", [(1346, 345), (1380, 385), (1368, 425)], 1366, 383), ("Y", [(1125, 282), (1160, 250), (1205, 252)], 1162, 262)):
        ends = smooth(line)
        shape = stroke(at(ends), 16.5)
        p.fill(shape, LINE, 0.9)
        p.fill(stroke(at(ends), 13.8), (40, 23, 7))
        p.fill(letter(name, *at([(x, y)])[0], 0.85, 1.5), LINE)
    p.fill(letter("C", *at([(1005, 735)])[0], 0.9, 1.6), LINE)
    p.fill(letter("Z", *at([(1258, 150)])[0], 0.5, 1.2), LINE)
    for name, does, (x, y), start, button_ in LABELS:
        ends = [start, *at([button_])]
        p.fill(stroke(ends, 4.6), (30, 16, 4), 0.6)
        p.fill(stroke(ends, 2.8), (255, 208, 144))
    for name, does, (x, y), start, button_ in LABELS:
        for text, down, scale, colour in ((name, 0, 0.92, (255, 176, 72)), *((t, 17 + 20 * k, 1.15, (255, 244, 214)) for k, t in enumerate(does))):
            cover = write(text, x, y + down, scale, p.w)
            for dx, dy in ((-1, 0), (1, 0), (0, -1), (0, 1), (1, 1), (2, 2)):
                p.paint({i + dy * p.w + dx: v for i, v in cover.items()}, (16, 8, 2), 0.8)
            p.paint(cover, colour)
    return p


# ---- the files


def pack(data):
    press = zlib.compressobj(9, zlib.DEFLATED, -15)
    return struct.pack("<IB", len(data), 9) + press.compress(data) + press.flush()


def padded(data):
    """The game unpacks in place: it reads this to the end of the buffer and writes from its start. So nothing useless may
    follow the packed data, or what is written overtakes what is still to be read. The game's own files need up to 17 bytes."""
    whole = data + b"\0" * (-len(data) % 8)
    size, unpacker, out = struct.unpack_from("<I", data)[0], zlib.decompressobj(-15), 0
    for k in range(5, len(data)):
        out += len(unpacker.decompress(data[k:k + 1]))
        assert out - (size - len(whole) + k + 1) <= 17, "the packed data would be overwritten before it is read"
    assert out == size and unpacker.eof
    return whole


def frame(picture, old):
    """Picture -> a frame like the old one, with its header, size and format (0: 32 bits, 1: 16 bits)"""
    t = Assets.texture(old)
    assert (t.width, t.height) == (picture.w, picture.h) and t.format in (0, 1)
    data = picture.rgba()
    if t.format == 1:
        solid = old[0x21] & 1                   # the big pages have 0 here and are drawn without it
        data = b"".join(struct.pack(">H", (r * 31 + 127) // 255 << 11 | (g * 31 + 127) // 255 << 6 | (b * 31 + 127) // 255 << 1 | solid)
                        for r, g, b in zip(*(data[k::4] for k in range(3))))
    row = len(data) // t.height
    return old[:0x20] + media.unswap(data, row, 8 if t.format == 0 else 4) + old[0x20 + len(data):]


def face(pair, book):
    """The sidekick alone, out of the picture where it covers the lower part of the book"""
    p, a, b = Picture(pair.w, pair.h, pair.rgba()), pair.rgba(), book.rgba()
    for y in range(26):
        for x in range(p.w):
            k = 4 * (y * p.w + x)
            yellow = min(a[k], a[k + 1]) > a[k + 2] + 60        # the edge of the button behind the book
            if a[k:k + 4] == b[k:k + 4] or yellow:
                p.erase(x, y)
    return p.moved(-4, -12)


def textures(files):
    """-> {number in TEX0.bin: [pictures]}"""
    assets = Assets({n: files[n] for n in ("TEX0.bin", "TEX0.tab")})
    old = list(assets.textures("TEX0"))

    def original(number):
        w, h, rgba = media.texture_rgba(assets.texture(old[number][0]))
        return Picture(w, h, rgba if number < 700 else b"".join(rgba[k:k + 3] + b"\xFF" for k in range(0, len(rgba), 4)))
    new = {}
    for number, name in ((546, "Y"), (547, "X"), (548, "Z")):      # src/hud.c puts them into a row
        p = Picture(*assets.texture(old[number][0])[1:3])
        button(p, name, 16, (p.w - 16) / 2 - (name == "X") / 2, (p.h - 16) / 2)
        new[number] = [p]
    for number, name in ((680, "A"), (681, "B"), (682, "Y"), (683, "X"), (684, "Z"), (685, "L")):
        new[number] = []
        for k in range(4):                      # turns and gets lighter
            p = Picture(24, 24)
            button(p, name, light=0.7 + 0.1 * k, wide=0.82 + 0.06 * k)
            new[number].append(p)
    pair, book = [original(number) for number in (551, 552)], original(554)     # book and sidekick, book and empty button
    for number, p in zip((551, 552), pair):
        new[number] = [face(p, book)]
    book.clear(0, 25)
    new[554] = [book.moved(5, 2)]               # src/hud.c knows where the round base of each picture is
    new[710] = [sketch(original(708), letters(files))]          # 708: the same paper, empty
    for number, words in ((713, True), (711, False)):
        p = logo(*assets.texture(old[number][0])[1:3], words)
        new[number], new[number + 1] = [p], [glow(p, number + 1)]
    new[719] = [Picture(*assets.texture(old[719][0])[1:3])]     # the Expansion Pak
    return old, new


def new_textures(files):
    old, new = textures(files)
    table = struct.unpack(f">{len(files['TEX0.tab']) // 4}I", files["TEX0.tab"])
    count, data = table.index(0xFFFFFFFF), files["TEX0.bin"]
    starts, out = [], bytearray()
    for i in range(count):
        starts.append(table[i] & 0xFF000000 | len(out))
        if i in new:
            frames = [frame(p, o) for p, o in zip(new[i], old[i])]
            assert len(frames) == len(old[i])
            packed = [padded(pack(f)) for f in frames]
            if len(frames) > 1:
                at = 8 * (len(frames) + 1)
                for f, z in zip(frames, packed):
                    out += struct.pack(">2I", at, len(f))
                    at += len(z)
                out += struct.pack(">2I", at, 0)
            out += b"".join(packed)
        elif i + 1 < count:
            out += data[table[i] & 0xFFFFFF:table[i + 1] & 0xFFFFFF]
    return bytes(out), struct.pack(f">{len(table)}I", *starts, *table[count:])


RULES = [(re.compile(a), b) for a, b in (
    (r"\bLEFT C BUTTON\b", "Y BUTTON"), (r"\bRIGHT C BUTTON\b", "X BUTTON"), (r"\bZ (BUTTON|LOCK|TRIGGER)\b", r"L \1"),
    (r"\b(BOUTON|BOTON|PULSANTE) Z\b", r"\1 L"), (r"\bjoystick\b", "Control Stick"))]


def new_text(number, lines):
    if number == 242:                           # the first screen; 243 says that the Expansion Pak is missing
        return ["" if "EXPANSION" in x else x for x in lines]
    if number == 243:
        return [""] * len(lines)
    if number == 501 and len(lines) == 27:      # the page VIEW LAYOUT: they are in the picture
        return [""] * len(lines)
    out = []
    for x in lines:
        for rule, by in RULES:
            x = rule.sub(by, x)
        out.append(x)
    return out


def new_texts(files, change=new_text):
    data, table = files["GAMETEXT.bin"], files["GAMETEXT.tab"]
    languages, n = struct.unpack_from(">2H", table)
    out, tab = bytearray(), bytearray(table[:4])
    for k in range(languages):
        o = 4 + k * (5 * n + 4)
        start = struct.unpack_from(">I", table, o)[0]
        counts = table[o + 4:o + 4 + n]
        sizes, places = (struct.unpack_from(f">{n}H", table, o + 4 + n * m) for m in (1, 3))
        begin, new_sizes, new_places = len(out), [], []
        for i in range(n):
            raw = data[start + 2 * places[i]:start + 2 * places[i] + sizes[i]]
            codes, lines = raw[:2 * counts[i]], raw[2 * counts[i]:].split(b"\0")[:counts[i]]
            changed = [x.encode("latin1") for x in change(i, [x.decode("latin1") for x in lines])]
            assert len(changed) == len(lines)
            if changed != lines:
                raw = codes + b"".join(x + b"\0" for x in changed)
                raw += b"\0" * (len(raw) % 2)
            new_places.append((len(out) - begin) // 2)
            new_sizes.append(len(raw))
            out += raw
        tab += struct.pack(">I", begin) + counts + struct.pack(f">{2 * n}H", *new_sizes, *new_places)
    return bytes(out), bytes(tab) + table[len(tab):]


def port(files):
    """-> the files that are different on the GameCube"""
    out = {}
    out["TEX0.bin"], out["TEX0.tab"] = new_textures(files)
    out["MODELS.bin"], out["MODELS.tab"] = new_models(files)
    out["GAMETEXT.bin"], out["GAMETEXT.tab"] = new_texts(files)
    return out


if __name__ == "__main__":
    if len(sys.argv) != 3:
        raise SystemExit(__doc__)
    import mkiso
    _, pictures = textures(mkiso.files_of(Path(sys.argv[1]).read_bytes()))
    folder = Path(sys.argv[2])
    folder.mkdir(parents=True, exist_ok=True)
    for number, frames in pictures.items():
        for k, p in enumerate(frames):
            media.png(folder / f"{number}_{k}.png", p.w, p.h, p.rgba())
    print(f"{sum(map(len, pictures.values()))} pictures in {folder}")
