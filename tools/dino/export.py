"""Turns the files of the ROM into common formats.  Used by tools/extract.py.

One function per group; each gets (assets, out folder, part, parts) and does its
share of the work, so that groups with many files can run on several processors.
The layouts are described in docs/file_formats.md.
"""
import json
import math
import re
import struct

from . import media
from .assets import BITS, NO_BLOCK, unpack
from .dll import dll_infos, parse_all, stem

LANGUAGES = "english french german spanish italian japanese".split()


def save_json(path, data):
    path.parent.mkdir(parents=True, exist_ok=True)
    text = json.dumps(data, indent=1, ensure_ascii=False)
    # lists of plain numbers on one line
    text = re.sub(r"\[\s+(-?[\d.e+-]+(?:,\s+-?[\d.e+-]+)*)\s+\]", lambda m: "[" + re.sub(r"\s+", " ", m[1]) + "]", text)
    path.write_text(text + "\n", encoding="utf-8")


def safe(name):
    return re.sub(r"[^A-Za-z0-9]+", "_", name).strip("_")


def mine(items, part, parts):
    return ((i, x) for i, x in enumerate(items) if i % parts == part)


def fields(raw, layout):
    """layout: (name, offset, struct format) ..."""
    out = {}
    for name, offset, fmt in layout:
        v = struct.unpack_from(">" + fmt, raw, offset)
        out[name] = v[0] if len(v) == 1 else list(v)
    return out


def number(v):
    return round(v, 4)


# ---- code

def code(a, out, part, parts):
    (out / "code/dlls").mkdir(parents=True, exist_ok=True)
    infos = dll_infos()
    dlls = parse_all(a.f["DLLS.bin"], a.f["DLLS.tab"])
    t = a.tab32("DLLS.tab")[4:]
    listing = []
    for d in dlls:
        name = f"{stem(d.num, infos)}.bin"
        start, end = t[2 * d.num], t[2 * d.num + 2]
        (out / "code/dlls" / name).write_bytes(a.f["DLLS.bin"][start:end])
        listing.append({"number": d.num, "id": f"0x{d.id:04X}", "file": name, "size": end - start, "bss": t[2 * d.num + 1]})
    save_json(out / "code/dlls.json", listing)
    save_json(out / "code/imports.json", [f"0x{v:08X}" for v in a.tab32("DLLSIMPORTTAB.bin")])


# ---- objects

def objects(a, out, part, parts):
    objs, index = a.objects(), a.object_index()
    ids = {}
    for i, n in enumerate(index):
        ids.setdefault(n, []).append(i)
    ev, hits, weapon = a.f["OBJEVENT.bin"], a.f["OBJHITS.bin"], a.f["WEAPONDATA.bin"]
    (out / "objects/definitions").mkdir(parents=True, exist_ok=True)
    listing = []
    for o in objs:
        (out / "objects/definitions" / f"{o.id:04d}_{safe(o.name)}.bin").write_bytes(o.raw)
        listing.append({"number": o.id, "name": o.name, "ids": ids.get(o.id, []), "dll": f"0x{o.dll:04X}",
                        "scale": number(o.scale), "models": list(o.models)})
    save_json(out / "objects/objects.json", listing)
    save_json(out / "objects/ids.json", [None if n == 0xFFFF else n for n in index])
    # these three have no table of their own: the parts are named by the object definitions
    save_json(out / "objects/events.json", [{"offset": 2 * i, "event": v >> 9, "time": number((v & 511) / 512)}
                                            for i, v in enumerate(struct.unpack(f">{len(ev) // 2}H", ev[:len(ev) & ~1]))])
    save_json(out / "objects/hits.json", [{"offset": 4 * i, "held_object_groups": v & 15, "own_groups": v >> 4}
                                          for i, v in enumerate(struct.unpack(f">{len(hits) // 4}I", hits[:len(hits) & ~3]))])
    save_json(out / "objects/weapon_paths.json", [{"offset": 12 * i, "from": list(v[:3]), "to": list(v[3:])}
                                                  for i, v in enumerate(struct.iter_unpack(">6h", weapon[:len(weapon) // 12 * 12]))])


# ---- textures

def texture_sizes(a):
    """TEX1 number -> (width, height, wrap x, wrap y) as models need them."""
    if hasattr(a, "sizes"):
        return a.sizes
    out = a.sizes = {}
    for i, frames in enumerate(a.textures("TEX1")):
        t = a.texture(frames[0])
        h = 32 if len(frames[0]) == 0x20 + 2736 and (t.width, t.height) == (32, 44) else t.height
        out[i] = (t.width, h, frames[0][0x1C], frames[0][0x1E])
    return out


def texture_file(i, size):
    return f"{i:04d}_mirror.png" if 1 in size[2:] else f"{i:04d}.png"


def textures(a, out, part, parts):
    for bank in ("TEX0", "TEX1"):
        folder = out / "textures" / bank
        folder.mkdir(parents=True, exist_ok=True)
        for i, frames in mine(a.textures(bank), part, parts):
            for k, raw in enumerate(frames):
                w, h, rgba = media.texture_rgba(a.texture(raw))
                media.png(folder / (f"{i:04d}.png" if k == 0 else f"{i:04d}_frame{k}.png"), w, h, rgba)
                if k == 0 and 1 in (raw[0x1C], raw[0x1E]):
                    media.png(folder / f"{i:04d}_mirror.png", *media.mirrored(w, h, rgba, raw[0x1C] == 1, raw[0x1E] == 1))
    if part:
        return
    wrap = ("repeat", "mirror", "clamp")
    for bank in ("TEX0", "TEX1"):
        listing = []
        for i, frames in enumerate(a.textures(bank)):
            t, raw = a.texture(frames[0]), frames[0]
            listing.append({"number": i, "width": t.width, "height": t.height, "format": t.format, "bits": BITS[t.format],
                            "frames": len(frames), "blend": raw[2] >> 4, "flags": struct.unpack_from(">H", raw, 6)[0],
                            "offset": list(struct.unpack_from(">2b", raw, 3)), "speed": struct.unpack_from(">H", raw, 14)[0],
                            "wrap": [wrap[raw[0x1C]], wrap[raw[0x1E]]]})
        save_json(out / f"textures/{bank}.json", listing)
    save_json(out / "textures/ids.json", list(a.tab16("TEXTABLE.bin")[:-1]))


def pictures(a, out, part, parts):
    """Full-screen pictures, fonts and sky colours."""
    (out / "pictures").mkdir(parents=True, exist_ok=True)
    for i, r in enumerate(a.entries("SCREENS")):
        w, h = struct.unpack_from(">HH", r)
        px = bytearray(media.rgba16(media.unswap(r[16:16 + w * h * 2], w * 2, 4)))
        px[3::4] = b"\xff" * (w * h)                    # the alpha bit is not used and mostly 0
        media.png(out / f"pictures/screen{i}.png", w, h, bytes(px))
    sky = a.f["SKYANIM.bin"]
    media.png(out / "pictures/sky_colours.png", 256, len(sky) // 768,
              b"".join(sky[i:i + 3] + b"\xff" for i in range(0, len(sky) // 768 * 768, 3)))
    save_json(out / "pictures/sky_sets.json", list(struct.unpack(">3h", a.f["SKYANIM.tab"][:6])))
    # fonts: one picture with all characters and their measures
    frames = list(a.textures("TEX0"))
    b = a.f["FONTS.bin"]
    for n in range(struct.unpack_from(">I", b)[0]):
        r = b[4 + n * 0x8C0:4 + (n + 1) * 0x8C0]
        name = r[:32].split(b"\0")[0].decode("latin1")
        texs = [t for t in struct.unpack_from(">64h", r, 0x40)]
        texs = texs[:texs.index(-1)] if -1 in texs else texs
        images = [media.texture_rgba(a.texture(frames[t][0])) for t in texs]
        cells, chars = 16, []
        for c in range(224):
            tex, advance, dx, dy, left, top, w, h = struct.unpack_from(">2B2b4B", r, 0x1C0 + 8 * c)
            if tex != 0xFF:
                chars.append({"code": 32 + c, "character": chr(32 + c), "texture": texs[tex], "sheet": tex, "advance": advance,
                              "offset": [dx, dy], "box": [left, top, w, h]})
        cell = max([max(c["box"][2:]) for c in chars] + [1]) + 2
        width, height = cells * cell, 14 * cell
        sheet = bytearray(width * height * 4)
        for c in chars:
            (left, top, w, h), (iw, ih, px) = c["box"], images[c.pop("sheet")]
            x0, y0 = (c["code"] - 32) % cells * cell, (c["code"] - 32) // cells * cell
            for y in range(min(h, ih - top)):
                line = px[((top + y) * iw + left) * 4:((top + y) * iw + min(left + w, iw)) * 4]
                p = ((y0 + y) * width + x0) * 4
                sheet[p:p + len(line)] = line
        media.png(out / f"pictures/font{n}_{name}.png", width, height, bytes(sheet))
        fixed, line, space, tab = struct.unpack_from(">4h", r, 0x20)
        save_json(out / f"pictures/font{n}_{name}.json", {"name": name, "fixed_width": fixed, "line_height": line,
                  "space": space, "tab": tab, "cell_of_the_picture": cell, "textures": texs, "characters": chars})


# ---- models and maps

VERTEX = struct.Struct(">6h4B")


class Obj:
    """Wavefront OBJ with vertex colours (x y z r g b, which most programs read)."""

    def __init__(self, sizes, textures):
        self.sizes, self.textures = sizes, textures      # textures: path from the .obj to TEX1
        self.rows, self.name = [], "all"                 # (group, texture, 3 x (x, y, z, u, v, r, g, b))
        self.layers = {}

    def group(self, name):
        self.name = name

    def triangle(self, tex, corners):
        """corners: 3 x (x, y, z, s, t, r, g, b)"""
        # eyelids over eyes and the like: same triangle again, so lift it a little to keep them apart
        key = frozenset(tuple(round(v, 2) for v in c[:3]) for c in corners)
        layer = self.layers[key] = self.layers.get(key, -1) + 1
        if layer:
            corners = lifted(corners, 0.004 * layer)
        w, h, mx, my = self.sizes[tex] if tex is not None else (32, 32, 0, 0)
        w, h = 32 * w * (2 if mx == 1 else 1), 32 * h * (2 if my == 1 else 1)
        shapes = [[(x, y, z, s / w, t / h, r, g, b) for x, y, z, s, t, r, g, b in corners]]
        for axis, mode, size in ((3, mx, w), (4, my, h)):
            if mode == 2:
                shapes = [part for shape in shapes for part in clamp(shape, axis, 16 / size)]
        for shape in shapes:
            for k in range(1, len(shape) - 1):
                self.rows.append((self.name, tex, (shape[0], shape[k], shape[k + 1])))

    def write(self, path):
        lines, n, group, current = [f"mtllib {path.stem}.mtl"], 0, None, 0
        for name, tex, corners in self.rows:
            if name != group:
                lines.append(f"g {name}")
                group, current = name, 0
            if tex != current:
                lines.append("usemtl " + ("plain" if tex is None else f"tex{tex:04d}"))
                current = tex
            for x, y, z, u, v, r, g, b in corners:
                lines.append(f"v {x:.6g} {y:.6g} {z:.6g} {r / 255:.3g} {g / 255:.3g} {b / 255:.3g}")
                lines.append(f"vt {u:.5g} {1 - v:.5g}")
            lines.append(f"f {n + 1}/{n + 1} {n + 2}/{n + 2} {n + 3}/{n + 3}")
            n += 3
        path.write_text("\n".join(lines) + "\n")
        out = []
        for tex in sorted({r[1] for r in self.rows}, key=lambda t: -1 if t is None else t):
            out.append("newmtl plain\nKd 1 1 1\nillum 0" if tex is None else
                       f"newmtl tex{tex:04d}\nKd 1 1 1\nillum 0\n"
                       + "".join(f"{key} {self.textures}/{texture_file(tex, self.sizes[tex])}\n" for key in ("map_Kd", "map_d")))
        path.with_suffix(".mtl").write_text("\n".join(out) + "\n")

    def preview(self, a, path, size, yaw, pitch):
        """Draws the same triangles the .obj has."""
        cache = a.__dict__.setdefault("images", {})
        if not cache:
            cache["frames"] = [f[0] for f in a.textures("TEX1")]
        for tex in {r[1] for r in self.rows} - {None} - cache.keys():
            w, h, rgba = media.texture_rgba(a.texture(cache["frames"][tex]))
            _, _, mx, my = self.sizes[tex]
            cache[tex] = media.mirrored(w, h, rgba, mx == 1, my == 1) if 1 in (mx, my) else (w, h, rgba)
        media.png(path, size, size, media.draw([(cache[t] if t is not None else None, c) for _, t, c in self.rows], size, yaw, pitch))


def lifted(corners, share):
    """Moves a triangle outwards by a share of its own size."""
    (ax, ay, az), (bx, by, bz), (cx, cy, cz) = (c[:3] for c in corners)
    p, q = (bx - ax, by - ay, bz - az), (cx - ax, cy - ay, cz - az)
    n = (p[1] * q[2] - p[2] * q[1], p[2] * q[0] - p[0] * q[2], p[0] * q[1] - p[1] * q[0])
    size = math.sqrt(sum(v * v for v in n)) ** 0.5 or 1          # |n| = twice the area, so n / size**2 is one long
    return [(*(v + m * share / size for v, m in zip(c, n)), *c[3:]) for c in corners]


def clamp(shape, axis, half):
    """Cuts a polygon where the texture ends.  Outside of it the game repeats the last row of
    texels, but few programs can do that with an .obj, so the parts get that row as coordinate.
    half: half a texel."""
    values = [v[axis] for v in shape]
    if min(values) >= -0.05 and max(values) <= 1.05:
        return [[(*v[:axis], min(max(v[axis], 0), 1), *v[axis + 1:]) for v in shape]]

    def cut(points, edge, sign):
        out = []
        for p, q in zip(points, points[1:] + points[:1]):
            dp, dq = (p[axis] - edge) * sign, (q[axis] - edge) * sign
            if dp >= 0:
                out.append(p)
            if dp * dq < 0:
                k = dp / (dp - dq)
                out.append(tuple(x + (y - x) * k for x, y in zip(p, q)))
        return out if len(out) > 2 else []

    def flat(points, edge):
        return [(*v[:axis], edge, *v[axis + 1:]) for v in points]

    parts = flat(cut(shape, half, -1), half), cut(cut(shape, half, 1), 1 - half, -1), flat(cut(shape, 1 - half, 1), 1 - half)
    return [part for part in parts if part]


HIDDEN = 0x200000       # flag of a shape: not drawn, only collision


def model_parts(d):
    """Unpacked model -> joints, hit spheres, texture numbers, shapes (texture, first command, flags)."""
    o = struct.unpack_from(">16I", d)
    joints = [struct.unpack_from(">bB2x3f", d, o[8] + 16 * k) for k in range(d[0x6F])]
    spheres = [struct.unpack_from(">5h4B", d, o[10] + 14 * k) for k in range(d[0x6E])]
    tex = [struct.unpack_from(">I", d, o[0] + 8 * k)[0] for k in range(d[0x73])]
    shapes = [(d[o[2] + 16 * k], struct.unpack_from(">H", d, o[2] + 16 * k + 8)[0],
               struct.unpack_from(">I", d, o[2] + 16 * k + 12)[0]) for k in range(d[0x70])]
    return joints, spheres, tex, shapes


def place_joints(joints, pose=None):
    """Matrix number -> 3 x 4 matrix.  pose: per joint {"rotation", "scale", "position"} or None = rest pose."""
    done, out = [], {}
    for n, (parent, m, x, y, z) in enumerate(joints):
        p = pose[n] if pose else {}
        a, b, c = (v * math.pi / 32768 for v in p.get("rotation", (0, 0, 0)))
        dx, dy, dz = p.get("position", (0, 0, 0))
        sa, ca, sb, cb, sc, cc = math.sin(a), math.cos(a), math.sin(b), math.cos(b), math.sin(c), math.cos(c)
        # turned round x, then y, then z, as animAnglesToQuat and animBlendJoints do it
        rows = [(cb * cc, cb * sc, -sb), (sa * sb * cc - ca * sc, sa * sb * sc + ca * cc, sa * cb),
                (ca * sb * cc + sa * sc, ca * sb * sc - sa * cc, ca * cb)]
        rows = [tuple(v * (k or 1024) / 1024 for v in r) for r, k in zip(rows, p.get("scale", (0, 0, 0)))]
        rows.append((x + dx / 32, y + dy / 32, z + dz / 32))
        if parent >= 0:
            q = done[parent]
            rows = [tuple(sum(r[i] * q[i][k] for i in range(3)) + (q[3][k] if j == 3 else 0) for k in range(3))
                    for j, r in enumerate(rows)]
        done.append(rows)
        out[m & 0x7F] = rows
    return out


def standing_pose(a, i, joints):
    """First picture of the first animation of model i, which is how the game shows it at first; None = has none."""
    if not joints:
        return None
    if not hasattr(a, "animation_list"):
        a.animation_list, a.anim_rows = a.model_anims(), a.tab32("AMAP.tab")
        a.animations = list(a.anims())
    for k, n in enumerate(a.animation_list[i]):
        if n != -1:
            break
    else:
        return None
    tracks = a.f["AMAP.bin"][a.anim_rows[i] + k * ((len(joints) + 7) & ~7):][:len(joints)]
    first = frames_of(a.animations[n], 1)
    return [{kind: [v[0] for v in axes] for kind, axes in first[t].items()} if t < len(first) else {} for t in tracks]


def vertex_joints(d):
    """{vertex: joint} from the lighting data, which lists the vertices of each normal by joint."""
    at, out = struct.unpack_from(">I", d, 0x18)[0], {}
    while at and struct.unpack_from(">H", d, at)[0]:
        count, joint = struct.unpack_from(">HB", d, at)
        at += 3
        for _ in range(count):
            vertices = (d[at + 6] >> 5) + 1
            bits = 3 + 12 * vertices
            size = (bits + 7) // 8
            word = int.from_bytes(d[at + 6:at + 6 + size], "big") >> (size * 8 - bits)
            for k in range(vertices):
                out[word >> 12 * k & 0xFFF] = joint
            at += 6 + size
    return out


def model_triangles(d, pose=None):
    """Follows the display list: yields (shape, 3 x (x, y, z, s, t, r, g, b)). Shapes that are never drawn, only
    used for collision, come after the end of the list, so the order is not that of the shapes."""
    o = struct.unpack_from(">16I", d)
    joints, _, _, shapes = model_parts(d)
    matrix = place_joints(joints, pose)
    still = [(1, 0, 0), (0, 1, 0), (0, 0, 1), (0, 0, 0)]
    slots, at, shape, ended = [None] * 256, still, 0, False
    commands = [struct.unpack_from(">II", d, o[3] + 8 * c) for c in range(struct.unpack_from(">h", d, 0x6C)[0])]
    # ten models have several joints, but their list loads one matrix only
    own = vertex_joints(d) if len(joints) > 1 and len({b for a, b in commands if a >> 24 == 0xDA}) == 1 else {}

    def load(first, count, slot, at):
        for k in range(count):
            joint = own.get((first - o[1]) // 16 + k)
            if joint is not None and joint < len(joints):
                at = matrix[joints[joint][1] & 0x7F]
            x, y, z, _, s, t, r, g, b, _ = VERTEX.unpack_from(d, first + 16 * k)
            slots[slot + k] = (*(x * at[0][j] + y * at[1][j] + z * at[2][j] + at[3][j] for j in range(3)), s, t, r, g, b)

    starts = {command: k for k, (_, command, _) in enumerate(shapes)}
    for c, (a, b) in enumerate(commands):
        op, shape = a >> 24, starts.get(c, shape)
        if ended and c in starts:                        # these count from the first vertex of their shape
            record = o[2] + 16 * shape
            joint, count, first = d[record + 1], d[record + 5], struct.unpack_from(">H", d, record + 6)[0]
            load(o[1] + 16 * first, count, 0, matrix.get(joints[joint][1] & 0x7F, still) if joint < len(joints) else still)
        if op == 0xDA:                                   # matrix
            at = matrix.get((b & 0xFFFFFF) // 64, still)
        elif op == 0x01:                                 # vertices
            count, end = a >> 12 & 0xFF, a >> 1 & 0x7F
            load(o[1] + (b & 0xFFFFFF), count, end - count, at)
        elif op == 0xDF:
            ended = True
        elif op in (0x05, 0x06):                         # one or two triangles
            for word in (a, b)[:op - 4]:
                corners = [slots[(word >> s & 0xFF) // 2] for s in (16, 8, 0)]
                if None not in corners:
                    yield shape, corners


def model_names(a):
    out = {}
    for o in a.objects():
        for m in o.models:
            out.setdefault(m, safe(o.name))
    return out


def model_stem(i, names):
    return f"{i:04d}_{names[i]}" if i in names else f"{i:04d}"


def models(a, out, part, parts):
    folder, names, sizes = out / "models", model_names(a), texture_sizes(a)
    folder.mkdir(parents=True, exist_ok=True)
    anims, amap, rows = a.model_anims(), a.tab32("AMAP.tab"), a.f["AMAP.bin"]
    for i, (head, d) in mine(a.models(), part, parts):
        joints, spheres, tex, shapes = model_parts(d)
        name, pose = model_stem(i, names), standing_pose(a, i, joints)
        for suffix, p in ((("", pose), ("_rest", None)) if pose else (("", None),)):
            obj, hidden = Obj(sizes, "../textures/TEX1"), Obj(sizes, "../textures/TEX1")
            for shape, corners in model_triangles(d, p):
                t, _, flags = shapes[shape]
                target = hidden if flags & HIDDEN else obj
                target.group(f"shape{shape}")
                target.triangle(tex[t] if t != 0xFF else None, corners)
            obj.write(folder / f"{name}{suffix}.obj")
            if hidden.rows:
                hidden.write(folder / f"{name}{suffix}_hidden.obj")
            if not suffix:
                obj.preview(a, folder / f"{name}.png", 384, math.pi + 0.5, 0.2)
        width = (len(joints) + 7) & ~7
        save_json(folder / f"{name}.json", {
            "model": i, "vertices": struct.unpack_from(">h", d, 0x62)[0], "triangles": struct.unpack_from(">h", d, 0x64)[0],
            "textures": tex, "streams_animations": bool(head[2]),
            "joints": [{"parent": p, "matrix": m, "position": [number(x), number(y), number(z)]} for p, m, x, y, z in joints],
            "hit_spheres": [{"joint": s[0], "radius": s[1], "position": list(s[2:5]), "group": s[8]} for s in spheres],
            # track[n] = track of the animation that moves joint n
            "animations": [None if n == -1 else {"animation": n, "tracks": list(rows[amap[i] + k * width:][:len(joints)])}
                           for k, n in enumerate(anims[i])] if joints else []})
    if part == 0:
        ids = a.tab16("MODELIND.bin")
        save_json(folder / "ids.json", list(ids[:-1]))


def block_triangles(d, hidden=False):
    """Unpacked map block -> (texture or None, corners) of all shapes that are drawn, or of the others."""
    o = struct.unpack_from(">4I", d)
    nv, nt, ns = struct.unpack_from(">3h", d, 0x32)
    tex = [struct.unpack_from(">I", d, o[0] + 12 * k)[0] for k in range(d[0x4A])]
    verts = [VERTEX.unpack_from(d, o[1] + 16 * k) for k in range(nv)]
    shapes = [(*struct.unpack_from(">Ihh", d, o[3] + 0x18 * k), d[o[3] + 0x18 * k + 0x12]) for k in range(ns)]
    for k, (flags, v0, first, t) in enumerate(shapes):
        if bool(flags & HIDDEN) != hidden:
            continue
        end = shapes[k + 1][2] if k + 1 < ns else nt
        for n in range(first, end):
            i = d[o[2] + 8 * n + 1:o[2] + 8 * n + 4]
            yield tex[t] if t != 0xFF else None, [(v[0], v[1], v[2], v[4], v[5], v[6], v[7], v[8]) for v in (verts[v0 + j] for j in i)]


def blocks(a, out, part, parts):
    folder, sizes = out / "maps/blocks", texture_sizes(a)
    folder.mkdir(parents=True, exist_ok=True)
    lines = a.lines("HITS")
    for i, (_, d) in mine(a.blocks(), part, parts):
        obj = Obj(sizes, "../../textures/TEX1")
        for tex, corners in block_triangles(d):
            obj.triangle(tex, corners)
        obj.write(folder / f"{i:04d}.obj")
        obj = Obj(sizes, "../../textures/TEX1")
        for tex, corners in block_triangles(d, True):
            obj.triangle(tex, corners)
        if obj.rows:
            obj.write(folder / f"{i:04d}_hidden.obj")
    for i, (r, d) in mine(zip(a.entries("VOXMAP"), a.voxmaps()), part, parts):
        if d:
            voxel_picture(folder / f"{i:04d}_walk", d)
    if part == 0:
        save_json(out / "maps/hit_lines.json", {i: hit_lines(r) for i, r in enumerate(lines) if r})
        save_json(out / "maps/object_hit_lines.json", {i: hit_lines(r) for i, r in enumerate(a.lines("MODLINES")) if r})


def hit_lines(rows):
    return [{"from": [r[0], r[2], r[4]], "to": [r[1], r[3], r[5]], "height": [r[6], r[7]], "flags": r[8],
             "type": r[9] & 63, "bit7": r[9] >> 7, "id": r[10]} for r in rows]


def voxel_picture(path, d):
    """One 64 x 64 square per layer, lowest first; the shade is the kind of obstacle."""
    low, high = struct.unpack_from(">i", d, 4)[0], struct.unpack_from(">i", d, 12)[0]
    tiles, bits = struct.unpack_from(">I", d, 0x14)[0], struct.unpack_from(">I", d, 0x24)[0]
    shades = [bytes((v, v, v, 255)) for v in (0, 90, 170, 255)]
    layers, across = high - low, 8
    down = -(-layers // across)
    px = [shades[0]] * (across * 64 * down * 64)
    for layer in range(layers):
        x0, y0 = layer % across * 64, layer // across * 64
        for tz in range(16):
            for tx in range(16):
                if d[bits + layer * 32 + tz * 2 + (tx >> 3)] >> (tx & 7) & 1:
                    for z in range(4):
                        for x in range(4):
                            px[(y0 + tz * 4 + z) * across * 64 + x0 + tx * 4 + x] = shades[d[tiles + z] >> 2 * x & 3]
                    tiles += 4
    media.png(path.with_suffix(".png"), across * 64, down * 64, b"".join(px))
    save_json(path.with_suffix(".json"), {"lowest_y": low * 10, "layers": layers, "cell": 10, "layers_across": across})


def maps(a, out, part, parts):
    folder, sizes = out / "maps", texture_sizes(a)
    folder.mkdir(parents=True, exist_ok=True)
    trk, geometry, index = a.tab16("TRKBLK.tab"), {}, a.object_index()
    packed, defs = list(a.entries("BLOCKS")), a.objects()
    raw_maps = a.tab32("MAPS.tab")
    for i, m in mine(a.maps(), part, parts):
        name = f"{i:03d}_{safe(m.name)}"
        ox, oz = m.origin
        obj, cells = Obj(sizes, "../textures/TEX1"), []
        for n, c in enumerate(m.grid):
            if c == NO_BLOCK:
                cells.append(None)
                continue
            block = trk[c >> 6] + (c & 63)
            cells.append(block)
            if block not in geometry:
                geometry[block] = list(block_triangles(unpack(packed[block], 4)))
            x0, z0 = (n % m.width - ox) * 640, (n // m.width - oz) * 640
            obj.group(f"x{n % m.width}_z{n // m.width}_block{block}")
            for tex, corners in geometry[block]:
                obj.triangle(tex, [(x + x0, y, z + z0, *rest) for x, y, z, *rest in corners])
        if obj.rows:
            obj.write(folder / f"{name}.obj")
            obj.preview(a, folder / f"{name}.png", 768, 0.6, 0.8)
        placed = []
        for oid, pos, r in m.objects:
            d = index[oid] if oid < len(index) else 0xFFFF
            placed.append({"object": defs[d].name if d < len(defs) else None, "id": oid, "position": [number(v) for v in pos],
                           "placement": struct.unpack_from(">I", r, 0x14)[0], "flags": r[4], "load": [r[3], r[5], r[6], r[7]],
                           "settings": r[0x18:].hex()})
        o = raw_maps[7 * i:7 * i + 8]
        save_json(folder / f"{name}.json", {
            "map": i, "name": m.name, "kind": m.kind, "width": m.width, "height": m.height, "origin": [ox, oz],
            "blocks": [cells[k:k + m.width] for k in range(0, len(cells), m.width)] if m.width else [],
            "visibility": [a.f["MAPS.bin"][o[k]:o[k + 1]].hex() for k in (2, 3, 5)], "objects": placed})
    if part:
        return
    names = a.map_names()
    save_json(folder / "world.json", [{"cell": [x, z], "layer": y, "map": m, "name": names[m][0], "also_loaded": [p, q]}
                                      for x, z, y, m, p, q in a.world()])
    save_json(folder / "track_groups.json", list(trk[:-1]))
    save_json(folder / "warps.json", [{"warp": i, "position": [number(v) for v in r[:3]], "layer": r[3]}
                                      for i, r in enumerate(a.records("WARPTAB.bin", ">3fi")) if any(r)])
    first, points = a.records("MAPSETUP.ind", ">H"), a.records("MAPSETUP.tab", ">3f")
    save_json(folder / "start_positions.json", {i: [[number(v) for v in p] for p in points[s[0]:e[0]]]
                                                for i, (s, e) in enumerate(zip(first, first[1:]))})


# ---- animations and cutscenes

def animations(a, out, part, parts):
    folder = out / "animations"
    folder.mkdir(parents=True, exist_ok=True)
    for i, an in mine(a.anims(), part, parts):
        tracks = frames_of(an, an.frames)
        for tr in tracks:      # channels that never change: one number
            for kind, axis in tr.items():
                tr[kind] = [v[0] if v and len(set(v)) == 1 else v for v in axis]
        save_json(folder / f"{i:04d}.json", {"animation": i, "loops": an.loops, "frames": an.frames,
                                             "last_byte_missing": len(an.data) < an.frames * an.frame_size,
                                             "units": {"rotation": "65536 = 360 degrees", "position": "1/32, added to the joint's own",
                                                       "scale": "1024 = 1, 0 = not scaled"},
                                             "tracks": tracks, "root_movement": root_movement(an.root)})


def frames_of(an, count):
    """Values of the first frames of an animation, per track {"rotation" / "scale" / "position": 3 lists}."""
    channels = []              # (track, kind, base, bits, step), see animDecodeFrame
    for t, words in enumerate(an.tracks):
        for k, w in enumerate(words):
            kind = "rotation" if k == 0 else "scale" if words[0] & 0x10 and k == 1 and w & 0x10 else "position"
            mask, step = {"rotation": (0xFFE0, 32), "scale": (0xFFC0, 2), "position": (0xFFF0, 1)}[kind]
            bits = w & 15
            base = w & mask if bits or kind != "position" else w
            channels.append((t, kind, base if kind == "scale" else base - (base & 0x8000) * 2, bits, step))
    tracks = [{} for _ in range(an.joints)]
    for t, kind, *_ in channels:
        tracks[t // 3].setdefault(kind, [[0] * count for _ in range(3)])[t % 3] = []
    data = an.data + b"\0"     # some lack their last byte in the ROM
    for f in range(count):
        frame = data[f * an.frame_size:(f + 1) * an.frame_size]
        stream, left = int.from_bytes(frame, "big"), 8 * len(frame)
        for t, kind, base, bits, step in channels:
            left -= bits
            tracks[t // 3][kind][t % 3].append(base + (stream >> left & (1 << bits) - 1) * step)
    return tracks


def root_movement(r):
    if not r:
        return None
    scale, n = struct.unpack_from(">fh", r)
    p, out = 6, {"scale": number(scale), "points": n}
    for name in ("x", "y", "z", "rotation0", "rotation1", "rotation2"):
        if p + 2 > len(r):
            break
        mark = struct.unpack_from(">H", r, p)[0]
        p += 2
        if mark:
            out[name] = list(struct.unpack_from(f">{n}h", r, p))
            p += 2 * n
    return out


COMMANDS = {0: "time", 255: "length", 1: "feet", 2: "animation", 3: "take over object", 4: "face", 6: "sound", 7: "switch",
            9: "start part-way", 11: "conditions", 13: "action", 14: "text", 15: "sound with value"}
CHANNELS = ("head0", "head1", "head2", "opacity", "time of day", "scale", "rotation z", "rotation y", "rotation x", "animation speed",
            "animation blend", "z", "y", "x", "field of view", "eye x", "eye y", "jaw", "sound volume")


def cutscenes(a, out, part, parts):
    folder, objs, index = out / "cutscenes", a.objects(), a.object_index()
    first, curves, t = a.tab16("OBJSEQ2CURVE.tab"), list(a.curves()), a.records("ANIMCURVES.tab", ">HHI")
    # curves() skips the records without data, so number them again
    where, n = {}, 0
    for i, (_, _, o) in enumerate(t):
        if o != 0xFFFFFFFF:
            where[i] = n
            n += 1

    def curve(i):
        if i not in where:
            return None
        commands, keys, skip, cmds = *curves[where[i]], 0, []
        for cmd, frames, value in commands:
            if skip:       # conditions follow command 11 as plain words
                skip -= 1
                cmds.append({"word": struct.pack(">BBh", cmd, frames, value).hex()})
                continue
            cmds.append({"command": COMMANDS.get(cmd, cmd), "frames": frames, "value": value})
            skip = value if cmd == 11 else 0
        channels = {}
        for value, shape, channel, frame in keys:
            channels.setdefault(CHANNELS[channel & 31], []).append(
                {"frame": frame, "value": number(value), "curve": ("smooth", "straight", "jump", "jump")[shape & 3], "slope": shape >> 2})
        return {"curve": i, "commands": cmds, "channels": channels}

    for i, actors in enumerate(a.sequences()):
        if actors:
            save_json(folder / f"{i:04d}.json", {"sequence": i, "actors": [
                {"object": {0xFFFF: "starter", 0xFFFE: "camera"}.get(oid) or objs[index[oid]].name, "id": oid, "placement": place,
                 "flags": f"0x{flags:04X}", **(curve(first[i] + k) or {})} for k, (place, flags, oid) in enumerate(actors)]})
    used = max(first[i] + len(s) for i, s in enumerate(a.sequences()) if s)
    save_json(folder / "curves_without_a_sequence.json", [curve(i) for i in range(4026, min(4030, len(t)))])
    save_json(folder / "first_curve.json", {"of_sequence": list(first[:-1]), "last_used": used - 1})


# ---- actions

ACTIONS = {
    "MUSICACTIONS.bin": (32, "music", [
        ("falloff", 2, "B"), ("distance_kind", 3, "B"), ("near", 4, "H"), ("far", 6, "H"), ("player", 0x10, "B"),
        ("sequence_plus_1", 0x11, "B"), ("volume", 0x12, "B"), ("tempo", 0x13, "B"), ("byte14", 0x14, "B"), ("fade", 0x15, "B"),
        ("channels_restart", 0x16, "H"), ("channels_off", 0x18, "H"), ("channels_on", 0x1A, "H")]),
    "CAMACTIONS.bin": (16, "camera", [
        ("type", 0, "B"), ("frames", 1, "B"), ("field_of_view", 2, "B"), ("nearest", 3, "B"), ("farthest", 4, "B"),
        ("look_height", 5, "b"), ("lowest", 6, "B"), ("flag", 7, "b"), ("highest", 8, "B"), ("limits", 9, "2B"), ("smoothing", 11, "2B")]),
    "LACTIONS.bin": (0x28, "light", [
        ("fade", 0, "H"), ("position", 4, "3h"), ("direction", 0xA, "2h"), ("slot", 0x10, "H"), ("flags", 0x12, "2B"),
        ("colour", 0x15, "3B"), ("colour2", 0x18, "3B"), ("kind", 0x1B, "B"), ("random", 0x1D, "2B"), ("flicker", 0x22, "B")]),
    "ENVFXACT.bin": (0x60, "environment", [
        ("kind", 0x5C, "B"), ("float4", 4, "f"), ("float8", 8, "f"), ("red", 0xC, "8B"), ("green", 0x14, "8B"), ("blue", 0x1C, "8B"),
        ("slot", 0x26, "H"), ("durations", 0x2A, "2H"), ("near_or_texture", 0x2E, "8H"), ("far_or_texture", 0x3E, "8H"),
        ("time", 0x4E, "2H"), ("flags", 0x58, "2B")]),
}


def actions(a, out, part, parts):
    for name, (size, what, layout) in ACTIONS.items():
        b = a.f[name]
        rows = [(n // size + 1, b[n:n + size]) for n in range(0, len(b) - size + 1, size)]
        save_json(out / f"actions/{what}.json", [{"action": n, **fields(r, layout), "raw": r.hex()} for n, r in rows if any(r)])


# ---- sound

def bank_samples(a, name):
    """Sound bank -> (json, list of (wave table offset, base, length, book, order, predictors, loop))."""
    b, t = a.f[name + ".bin"], a.tab32(name + ".tab")
    waves, instruments, seen = [], [], {}
    bank = struct.unpack_from(">I", b, 4)[0]
    count, _, _, rate = struct.unpack_from(">hBBi", b, bank)
    for offset in struct.unpack_from(f">{count}I", b, bank + 12):
        if not offset:
            instruments.append(None)
            continue
        volume, pan, priority, _, *tremolo = struct.unpack_from(">12B", b, offset)
        bend, sounds = struct.unpack_from(">2h", b, offset + 12)
        rows = []
        for s in struct.unpack_from(f">{sounds}I", b, offset + 16):
            env, key, wave, span, level = struct.unpack_from(">3I2B", b, s)
            attack, decay, release, at_level, de_level = struct.unpack_from(">3i2B", b, env)
            if wave not in seen:
                seen[wave] = len(waves)
                base, length, kind, _, loop, book = struct.unpack_from(">2I2B2x2I", b, wave)
                order, predictors = struct.unpack_from(">2i", b, book)
                waves.append((t[1] + base, length, struct.unpack_from(f">{8 * order * predictors}h", b, book + 8), order, predictors,
                              struct.unpack_from(">3I", b, loop) if loop else None))
            rows.append({"sample": seen[wave], "pan": span, "volume": level,
                         "envelope": {"attack_us": attack, "decay_us": decay, "release_us": release, "attack_level": at_level,
                                      "decay_level": de_level},
                         "keys": dict(zip(("velocity_low", "velocity_high", "low", "high", "base", "detune"),
                                          struct.unpack_from(">5Bb", b, key)))})
        instruments.append({"volume": volume, "pan": pan, "priority": priority, "bend_range": bend, "sounds": rows})
    return {"rate": rate, "instruments": instruments}, waves


def samples(a, out, part, parts):
    for name in ("SFX", "AMBIENT", "MUSIC"):
        folder = out / "sound" / name.lower()
        folder.mkdir(parents=True, exist_ok=True)
        info, waves = bank_samples(a, name)
        b = a.f[name + ".bin"]
        for i, (start, length, book, order, predictors, _) in mine(waves, part, parts):
            media.wav(folder / f"{i:04d}.wav", media.adpcm(b[start:start + length], book, order, predictors), info["rate"])
        if part == 0:
            info["samples"] = [{"sample": i, "bytes": w[1], "loop": dict(zip(("start", "end", "count"), w[5])) if w[5] else None}
                               for i, w in enumerate(waves)]
            save_json(out / f"sound/{name.lower()}_bank.json", info)


def sound(a, out, part, parts):
    """Speech, music, sound effect table and reverb."""
    (out / "sound/speech").mkdir(parents=True, exist_ok=True)
    t, b = a.tab32("MPEG.tab"), a.f["MPEG.bin"]
    for i, (s, e) in enumerate(zip(t, t[1:])):
        (out / f"sound/speech/{i:04d}.mp3").write_bytes(b[s:e].rstrip(b"\xff"))
    t, b = a.tab32("AUDIO.tab"), a.f["AUDIO.bin"]
    for part_no, name in ((1, "music"), (2, "ambient")):
        folder = out / "sound/sequences" / name
        folder.mkdir(parents=True, exist_ok=True)
        f = b[t[part_no]:t[part_no + 1]]
        for i in range(struct.unpack_from(">H", f, 2)[0]):
            start, size = struct.unpack_from(">2I", f, 4 + 8 * i)
            (folder / f"{i:03d}.mid").write_bytes(media.midi(f[start:start + size]))
    effects = []
    for i, r in enumerate(a.sounds()):
        if any(r):
            speech = r[0] & 0x8000
            effects.append({"sound": i + 1, "file": (f"speech/{(r[0] & 0x7FFF) - 1:04d}.mp3" if speech else r[0] and r[0] - 1),
                            "volume": r[1] or 63, "lowest_volume": r[2], "pitch_percent": r[3] or 100, "pan": r[4] or 64, "reverb": r[5],
                            "fades_with_distance": bool(r[6] & 3), "field8": r[7], "near": r[8], "far": r[9]})
    # SFX.bin has one instrument; an effect names one of its sounds, not a sample
    order = [s["sample"] for s in bank_samples(a, "SFX")[0]["instruments"][0]["sounds"]]
    for e in effects:
        if isinstance(e["file"], int):
            e["file"] = f"sfx/{order[e['file']]:04d}.wav" if e["file"] < len(order) else None
    save_json(out / "sound/effects.json", effects)
    save_json(out / "sound/reverb.json", {"used": struct.unpack_from(">I", b, t[24])[0], "settings": [
        {"sections": n, "length": length, "values": [list(struct.unpack_from(">8i", b, t[k] + 8 + 32 * s)) for s in range(min(n, 12))]}
        for k in range(3, 24) for n, length in [struct.unpack_from(">2i", b, t[k])]]})


# ---- text and game state

def text(a, out, part, parts):
    for n, language in enumerate(LANGUAGES):
        rows = [{"text": i, "codes": list(x.codes), "lines": x.lines} for i, x in enumerate(a.texts(n)) if any(x.lines)]
        if rows:
            save_json(out / f"text/{language}.json", rows)
            (out / f"text/{language}.txt").write_text(
                "\n".join(f"[{r['text']}]\n" + "\n".join(r["lines"]) + "\n" for r in rows), encoding="utf-8")
    save_json(out / "game/flags.json", [{"flag": i, "bank": b, "bit": bit, "bits": n, "task": task}
                                        for i, (b, bit, n, task) in enumerate(a.flags())])
    s = a.f["SAVEGAME.bin"]
    hero = [fields(s[12 * k:], [("health", 1, "B"), ("highest_health", 2, "B")]) for k in (0, 1)]
    for k in (0, 1):
        hero[k].update(fields(s[0x16D4 + 16 * k:], [("position", 0, "3f"), ("rotation", 12, "b"), ("layer", 13, "b")]))
        hero[k]["settings"] = s[0x20 + 0xB4 * k:0x20 + 0xB4 * (k + 1)].hex()
    save_json(out / "game/ready_made_save.json", {
        "krystal": hero[0], "sabre": hero[1], **fields(s, [("character", 0x2F7, "B"), ("saves", 0x2F8, "I"), ("time", 0x2FC, "f")]),
        "name": s[0x300:0x310].split(b"\0")[0].decode("latin1"),
        "flags_set": [i for i, (bank, bit, n, _) in enumerate(a.flags()) if (s[(0x17AC, 0x13D4, 0x12D4, 0x15D4)[bank] + bit // 8] >> bit % 8 & 1)]})
    words = struct.unpack(f">{len(a.f['TABLES.bin']) // 4}I", a.f["TABLES.bin"])
    save_json(out / "game/tables.json", {i: [f"{w:08X}" for w in words[s:e]]
                                         for i, (s, e) in enumerate(zip(*(lambda t: (t, t[1:]))(a.tab32("TABLES.tab")[:16])))})


# group -> (function, may be split up, files it reads)
GROUPS = {
    "code": (code, False, "DLLS.bin DLLS.tab DLLSIMPORTTAB.bin"),
    "objects": (objects, False, "OBJECTS.bin OBJECTS.tab OBJINDEX.bin OBJEVENT.bin OBJHITS.bin WEAPONDATA.bin"),
    "textures": (textures, True, "TEX0.bin TEX0.tab TEX1.bin TEX1.tab TEXTABLE.bin"),
    "pictures": (pictures, False, "SCREENS.bin SCREENS.tab FONTS.bin SKYANIM.bin SKYANIM.tab"),
    "models": (models, True, "MODELS.bin MODELS.tab MODELIND.bin MODANIM.bin MODANIM.tab AMAP.bin AMAP.tab"),
    "maps": (maps, True, "MAPS.bin MAPS.tab MAPINFO.bin globalma.bin TRKBLK.tab WARPTAB.bin MAPSETUP.ind MAPSETUP.tab"),
    "blocks": (blocks, True, "BLOCKS.bin BLOCKS.tab HITS.bin HITS.tab MODLINES.bin MODLINES.tab VOXMAP.bin VOXMAP.tab"),
    "animations": (animations, True, "ANIM.bin ANIM.tab"),
    "cutscenes": (cutscenes, False, "OBJSEQ.bin OBJSEQ.tab OBJSEQ2CURVE.tab ANIMCURVES.bin ANIMCURVES.tab"),
    "actions": (actions, False, "MUSICACTIONS.bin CAMACTIONS.bin LACTIONS.bin ENVFXACT.bin"),
    "samples": (samples, True, "SFX.bin SFX.tab AMBIENT.bin AMBIENT.tab MUSIC.bin MUSIC.tab"),
    "sound": (sound, False, "AUDIO.bin AUDIO.tab MPEG.bin MPEG.tab"),
    "text": (text, False, "GAMETEXT.bin GAMETEXT.tab BITTABLE.bin SAVEGAME.bin SAVEGAME.tab TABLES.bin TABLES.tab"),
}
EMPTY = "CACHEFON.bin CACHEFON2.bin VOXOBJ.bin VOXOBJ.tab"
