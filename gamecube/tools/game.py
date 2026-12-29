"""The game as the GameCube version needs it: the core linked 8 MB higher, and the DLLs of the fixed ROM.

The 8 MB of the Nintendo 64 lie at 0x80800000-0x81000000 here, so every address of the game is a
valid address of the GameCube and nothing has to be converted when the game runs.
"""
import os
import re
import struct
import subprocess
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
sys.path.insert(0, str(ROOT / "tools"))
sys.path.insert(0, str(Path(__file__).parent))
from dino import dll, elf  # noqa: E402
from dino.dlldis import DllDisassembler  # noqa: E402
from dino.rom import CORE_ROM, FileSystem  # noqa: E402
from dino.symbols import core_symbols, dll_symbols  # noqa: E402
from recomp import Unit, Unsupported  # noqa: E402

SHIFT = int(os.environ.get("DINO_GC_SHIFT", "0x800000"), 16)      # 0 only for tools/difftest.py
BASE = 0x80000400 + SHIFT
TEXT_END = 0x80089750 + SHIFT
CROSS = "mips-linux-gnu-"
OUT = Path(os.environ.get("DINO_GC_OUT") or ROOT / "build/gamecube").resolve()
LITERAL = re.compile(r"\b0x(800[0-9A-Fa-f]{5})\b")
# hand-written functions that pass values in registers of their own choice
INNER = """animDecodeFrame animDecodeFramePair animBlendJoints animAnglesToQuat animDecodeRoot animUnpackBits
    mpegHuffmanCode mpegHuffmanGetBits""".split()
# "lui" with an address that is a plain number in the game: frame buffers, copy of the threads after a crash, end of the
# RAM, a table
FIXED_ADDRESSES = [0x8005D920, 0x8005D964, 0x8005D994, 0x8005D9AC, 0x800376B0, 0x800376B4, 0x8003771C, 0x80060484, 0x800213AC]
# These may stay: the program has its own version of the function (mmInit), or it is never called (__osRdbSend, where a
# fix keeps a piece of the exception handler)
NOT_MOVED = [0x80016954, 0x80016958, 0x80016990, 0x800169AC, 0x80082808, 0x80082818]


def run(*cmd):
    r = subprocess.run([str(c) for c in cmd], cwd=ROOT, capture_output=True, text=True)
    if r.returncode:
        raise SystemExit(f"{' '.join(map(str, cmd))[:400]}\n{r.stderr[:3000]}")
    return r.stdout


def moved(value):
    return value + SHIFT if 0x80000000 <= value < 0x80800000 else value


def plain_addresses(code):
    """Pairs of "lui" and an instruction that completes the address, for addresses in the game's 8 MB -> [(offset, address)]"""
    words = struct.unpack(f">{len(code) // 4}I", code[:len(code) & ~3])
    for i, w in enumerate(words):
        if w >> 26 != 15 or not 0x8000 <= w & 0xFFFF < 0x8080:
            continue
        reg, high = w >> 16 & 31, (w & 0xFFFF) << 16
        for x in words[i + 1:i + 14]:
            op, low = x >> 26, x & 0xFFFF
            if x >> 21 & 31 == reg and (op in (9, 13) or op >= 32 and op != 47):
                yield 4 * i, high | low if op == 13 else high + low - (low >> 15 << 16)
                break
            if op == 15 and x >> 16 & 31 == reg or op == 0 and x >> 11 & 31 == reg:
                break


def move_plain_addresses(code):
    code = bytearray(code)
    for i, _ in plain_addresses(code):
        struct.pack_into(">I", code, i, struct.unpack_from(">I", code, i)[0] + (SHIFT >> 16))
    return bytes(code)


def dlls_with_plain_addresses():
    """The game's own DLLs have a table for addresses in the core. Fixes write them as numbers."""
    found, num = set(), None
    for p in sorted((ROOT / "fixes").glob("*.s")):
        for line in p.read_text().splitlines():
            if m := re.match(r"@(\w+)\s+(\w+)", line):
                num = int(m[2]) if m[1] == "dll" else None
            elif num is not None and re.search(r"\blui\b.*\b0x80(0[0-9A-Fa-f]|0[0-9A-Fa-f]{5})\b", line.split("#")[0]):
                found.add(num)
    return found


def link_core():
    """build/fixed holds the changed sources of the fixed version; the rest is in build/."""
    out = OUT / "core"
    out.mkdir(parents=True, exist_ok=True)
    objects = []
    for o in sorted((ROOT / "build/asm/core").rglob("*.o"), key=lambda p: str(p).split("asm/core/")[1]):
        src = (ROOT / "build/fixed" / o.relative_to(ROOT / "build")).with_suffix(".s")
        if not src.exists():
            objects.append(o)
            continue
        lines = []
        for line in src.read_text().splitlines():
            if "/*" not in line:            # lines of a fix name some addresses as numbers
                line = LITERAL.sub(lambda m: f"0x{int(m[1], 16) + SHIFT:08X}", line)
            lines.append(line)
        new = out / src.name
        new.write_text("\n".join(lines) + "\n")
        run(CROSS + "as", "-EB", "-march=vr4300", "-mabi=32", "-G0", "-I", "include", "-I", ".", "-o", new.with_suffix(".o"), new)
        objects.append(new.with_suffix(".o"))
    (out / "core.ld").write_text((ROOT / "tools/core.ld").read_text().replace("0x80000400", hex(BASE)))
    syms = ""
    for n in ("asm/core/undefined_syms.ld", "asm/core/undefined_funcs.ld", "tools/hardware_regs.ld"):
        for m in re.finditer(r"(\w+)\s*=\s*(0x\w+);", (ROOT / n).read_text()):
            syms += f"{m[1]} = {moved(int(m[2], 16)):#x};\n"
    (out / "syms.ld").write_text(syms)
    run(CROSS + "ld", "-EB", "-T", out / "core.ld", "-T", out / "syms.ld",
        "--no-warn-mismatch", "--emit-relocs", "-o", out / "core.elf", *objects)
    return out / "core.elf"


class Core:
    def __init__(self):
        raw = link_core().read_bytes()
        self.image = bytearray(elf.sections(raw)[".core"][1])
        old = (ROOT / "build/fixed/dino.z64").read_bytes()[CORE_ROM:CORE_ROM + len(self.image)]
        self.symbols, self.relocs = self.read(raw)
        self.check(old)
        for a in FIXED_ADDRESSES:
            i = a + SHIFT - BASE
            struct.pack_into(">I", self.image, i, struct.unpack_from(">I", self.image, i)[0] + (SHIFT >> 16))
        for i, target in plain_addresses(bytes(self.image[:TEXT_END - BASE])):
            if SHIFT and target >= BASE - SHIFT and BASE + i - SHIFT not in NOT_MOVED:
                raise SystemExit(f"{BASE + i - SHIFT:08X}: the address {target:08X} was not moved")
        # pointers into the middle of a string, which the disassembly writes as numbers
        for i in range(TEXT_END - BASE, len(self.image) - 3, 4):
            w = struct.unpack_from(">I", self.image, i)[0]
            if (BASE - SHIFT <= w < 0x800D4370) and struct.unpack_from(">I", old, i)[0] == w and w not in (0x80008000, 0x80007EBA):
                struct.pack_into(">I", self.image, i, w + SHIFT)
        names = {a: s.name for a, s in core_symbols().items()}
        self.funcs = {}
        for n, (value, size, kind) in self.symbols.items():
            if kind == 2 and BASE <= value < TEXT_END:
                self.funcs.setdefault(value, "g_" + n)
        self.names, self.plain_dlls = names, dlls_with_plain_addresses()
        # not functions, but places inside of one (hand-written code, code that a fix puts into an unused function)
        parts = re.findall(r"= (0x\w+);", (ROOT / "asm/core/undefined_funcs.ld").read_text())
        for a in [int(x, 16) + SHIFT for x in parts] + [self.symbols[n][0] for n in ("rdbPutString", "osMotorInit")]:
            self.funcs.pop(a, None)

    @staticmethod
    def read(raw):
        shoff = struct.unpack_from(">I", raw, 0x20)[0]
        num = struct.unpack_from(">H", raw, 0x30)[0]
        heads = [struct.unpack_from(">10I", raw, shoff + 40 * i) for i in range(num)]
        tab = next(h for h in heads if h[1] == 2)
        strs = heads[tab[6]][4]
        syms = []
        for i in range(tab[5] // 16):
            n, v, s, info, _, _ = struct.unpack_from(">IIIBBH", raw, tab[4] + 16 * i)
            syms.append((raw[strs + n:raw.index(b"\0", strs + n)].decode(), v, s, info & 15))
        relocs = {}
        for h in heads:
            if h[1] == 9:
                for i in range(h[5] // 8):
                    o, info = struct.unpack_from(">II", raw, h[4] + 8 * i)
                    relocs[o] = info & 0xFF, syms[info >> 8]
        return {n: (v, s, k) for n, v, s, k in syms if n}, relocs

    def check(self, old):
        """The moved core differs from the fixed ROM only by the distance."""
        assert len(old) == len(self.image)
        for i in range(0, len(old), 4):
            a, b = struct.unpack_from(">I", old, i)[0], struct.unpack_from(">I", self.image, i)[0]
            if a != b and (b - a) & 0xFFFFFFFF not in (SHIFT, SHIFT >> 16, SHIFT >> 2):
                raise SystemExit(f"core {BASE + i:X}: {a:08X} became {b:08X}")

    def tables(self):
        """Address of each jump through a table -> (table address, targets)"""
        out = {}
        words = struct.unpack_from(f">{(TEXT_END - BASE) // 4}I", self.image)
        for i, w in enumerate(words):
            if w >> 26 or w & 0x1FFFFF != 8 or w >> 21 & 31 == 31:
                continue
            reg = w >> 21 & 31
            for q in range(i - 1, max(i - 17, 0), -1):
                if words[q] >> 26 == 0x23 and words[q] >> 16 & 31 == reg:
                    break
            else:
                continue
            kind, sym = self.relocs.get(BASE + 4 * q, (0, None))
            if kind != 6 or not sym[0].startswith("jtbl_"):
                continue
            at = sym[1]
            n = sym[2] // 4
            t = [x for x in struct.unpack_from(f">{n}I", self.image, at - BASE)]
            while t and not BASE <= t[-1] < TEXT_END:
                t.pop()
            out[BASE + 4 * i] = f"{at:#x}u", t
        return out


class CoreUnit(Unit):
    def __init__(self, core):
        super().__init__(bytes(core.image[:TEXT_END - BASE]), BASE, core.funcs, core.tables(), None)
        self.inner = {core.symbols[n][0] for n in INNER}

    def default_name(self, t):
        return f"g_func_{t - SHIFT:08X}"


class DllUnit(Unit):
    def __init__(self, d, dis, core, imports):
        self.dll, self.dis, self.prefix = d, dis, f"d{d.num:03d}_"
        self.at = len(d.code)
        tables = {}
        for pc, off in dis.jumps.items():
            if off in dis.jtbls:
                tables[pc] = f"{self.gp_text(len(d.code) and self.ro_at() + off - self.at)}", dis.jtbls[off]
        code = move_plain_addresses(d.code) if d.num in core.plain_dlls else d.code
        super().__init__(code, 0, {a: self.fname(a) for a, _ in dis.funcs}, tables, None, "GP")
        # GOT entries by offset from $gp: (function name, value as C text). Everything is relative to the GOT's address.
        for slot, g in enumerate(d.got):
            if slot < 4 or not g >> 31:
                where = (0, self.ro_at(), self.ro_at() + len(d.rodata), self.ro_at() + len(d.rodata) + len(d.data))[slot] if slot < 4 else g
                if slot > 3 and g in dis.func_starts:
                    known = self.names.get(g)
                else:
                    known = g if slot > 3 else 0 if slot == 0 else None
                self.slots[4 * slot] = known, self.gp_text(where - self.at)
            else:
                a = imports[(g & 0x7FFFFFFF) - 1] + SHIFT
                self.slots[4 * slot] = core.funcs.get(a) if a < TEXT_END else None, f"{a:#x}u"

    def ro_at(self):
        d = self.dll
        return len(d.code) + 4 * (len(d.got) + len(d.gp_relocs) + len(d.data_relocs) + 3)

    @staticmethod
    def gp_text(n):
        return f"(GP + {n})" if n >= 0 else f"(GP - {-n})"

    def fname(self, a):
        return self.prefix + self.dis.sym("text", a)

    def default_name(self, t):
        return f"{self.prefix}at_{t:X}"


def load_dlls(rom, core):
    fs = FileSystem(rom)
    raw = fs.read("DLLSIMPORTTAB.bin")
    imports = list(struct.unpack(f">{len(raw) // 4}I", raw))
    dlls = dll.parse_all(fs.read("DLLS.bin"), fs.read("DLLS.tab"))
    infos, names, syms = dll.dll_infos(), dll_symbols(), core_symbols()
    return dlls, imports, infos, names, syms


def translate(unit, starts, native=()):
    """-> {address: C text}, {address: reason}"""
    done, failed, work = {}, {}, sorted(starts, reverse=True)
    while work:
        a = work.pop()
        if a in done or a in failed or unit.names.get(a) in native:
            continue
        unit.wanted = set()
        try:
            done[a] = unit.translate(a)
        except Unsupported as e:
            failed[a] = str(e)
            unit.names.setdefault(a, unit.default_name(a))
        work += [t for t in unit.wanted if t not in done]
    return done, failed

