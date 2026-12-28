"""Relocatable disassembler for DLLs.

The position independent code IDO generated for DLLs reaches everything through
a global offset table ($gp).  Slots 0-3 hold the .text/.rodata/.data/.bss base
addresses and the rest hold function addresses or pointers into the core.  A
small forward data-flow pass tracks which register holds which base so that
"0x9D8($s1)" can be written as "%lo(bss_9D8)($s1)".
"""
import struct
from collections import defaultdict

import rabbitizer

from .rom import s32
from .symbols import core_name

rabbitizer.config.pseudos_pseudoMove = False
rabbitizer.config.regNames_userFpcCsr = False
rabbitizer.config.regNames_vr4300Cop0NamedRegisters = False
rabbitizer.config.misc_unknownInstrComment = False
rabbitizer.config.misc_opcodeLJust = 6

SECTIONS = ("text", "ro", "data", "bss")
GP, RA, ZERO = 28, 31, 0
# Fixed interface of object DLLs (id 0x8000 and up), from the callers in the core.
FIRST_OBJECT_DLL = 0xD1
OBJECT_ROLES = ("setup", "control", "update", "print", "free", "getModelFlags", "getStateSize")
CALLER_SAVED = tuple(range(1, 16)) + (24, 25)


class Ins:
    __slots__ = ("off", "word", "op", "rs", "rt", "rd", "simm", "i",
                 "branch", "uncond", "likely", "target", "jr", "call", "dest", "mem")

    def __init__(self, off, word):
        self.off, self.word = off, word
        op = self.op = word >> 26
        self.rs, self.rt, self.rd = word >> 21 & 31, word >> 16 & 31, word >> 11 & 31
        imm = word & 0xFFFF
        self.simm = imm - 0x10000 if imm & 0x8000 else imm
        fn = word & 0x3F
        self.jr = op == 0 and fn == 8
        jalr = op == 0 and fn == 9
        cop1b = op == 0x11 and self.rs == 8
        regimm = op == 1 and self.rt in (0, 1, 2, 3, 16, 17, 18, 19)
        self.branch = regimm or 4 <= op <= 7 or 0x14 <= op <= 0x17 or cop1b
        self.likely = (0x14 <= op <= 0x17 or (regimm and self.rt & 2) or
                       (cop1b and self.rt & 2)) and self.branch
        bal = regimm and self.rt >= 16
        self.uncond = op in (4, 0x14) and self.rs == self.rt == 0
        self.target = off + 4 + self.simm * 4 if self.branch else None
        self.call = jalr or bal or op == 3
        self.mem = op >= 0x20
        if self.mem:
            self.dest = self.rt if op < 0x28 or op == 0x37 or op == 0x30 else None
        elif op == 0:
            self.dest = self.rd or None
        elif 8 <= op <= 15 or op in (0x18, 0x19):
            self.dest = self.rt
        elif op in (0x10, 0x11) and self.rs in (0, 1, 2):
            self.dest = self.rt
        else:
            self.dest = None


class DllDisassembler:
    def __init__(self, dll, core_syms, imports, names=None, prefix=None):
        self.d = dll
        self.prefix = prefix or f"dll{dll.num}"
        self.core_syms = core_syms
        self.imports = imports
        self.names = names or {}
        self.sizes = {"text": len(dll.code), "ro": len(dll.rodata),
                      "data": len(dll.data), "bss": dll.bss_size}
        self.refs = {s: set() for s in SECTIONS}
        self.access = {}      # (sec, off) -> set of access kinds
        self.lo = {}          # instr offset -> (section, offset)
        self.iface = {}       # instr offset -> (core pointer address, vtable slot)
        self.jtbls = {}       # rodata offset -> [targets]
        self.jumps = {}       # offset of a jump through a table -> rodata offset
        words = struct.unpack(f">{len(dll.code) // 4}I", dll.code)
        self.ins = [Ins(4 * i, w) for i, w in enumerate(words)]
        self.labels = set()
        self._functions()
        self._analyse()

    # -- function boundaries -------------------------------------------------
    def _functions(self):
        d, n = self.d, len(self.ins)
        known = set(d.exports) | {g for g in d.got[4:] if g < len(d.code) and not is_page(g)}
        known |= {i.target for i in self.ins if i.call and i.branch}
        self.exports_of = defaultdict(list)
        for k, e in enumerate(d.exports):
            self.exports_of[e].append(k)
        self.funcs = []
        self.pads = set()
        pos = 0
        while pos < n:
            if self.ins[pos].word == 0 and pos * 4 not in known:
                self.pads.add(pos * 4)
                pos += 1
                continue
            start, far = pos, pos
            while pos < n:
                i = self.ins[pos]
                if pos != start and i.off in known:
                    break
                if i.branch and not i.call:
                    far = max(far, i.target // 4)
                if (i.jr and i.rs == RA and pos + 1 >= far) or (i.uncond and i.target <= i.off
                                                                and pos + 1 >= far and
                                                                self._ends_after(pos + 2, known)):
                    pos += 2
                    # a branch from before may still target what follows
                    if far < pos:
                        break
                    continue
                pos += 1
            self.funcs.append((start * 4, min(pos, n) * 4))
        self.func_starts = {a for a, _ in self.funcs}

    def _ends_after(self, pos, known):
        """Endless loops: function really ends if the next one is known here."""
        while pos < len(self.ins) and self.ins[pos].word == 0:
            pos += 1
        return pos >= len(self.ins) or pos * 4 in known

    # -- data flow -----------------------------------------------------------
    def _analyse(self):
        for a, b in self.funcs:
            while self._flow(a, b):
                pass
        for t in self.jtbls.values():
            self.labels.update(t)
        for i in self.ins:
            if i.branch and not i.call and 0 <= i.target < len(self.d.code):
                self.labels.add(i.target)

    def _jtbl(self, off, a, b):
        """Read jump table entries: gp-relative (".gpword") code offsets."""
        gp, out = len(self.d.code), []
        while off + 4 <= len(self.d.rodata):
            if out and off in self.refs["ro"]:
                break
            t = gp + s32(struct.unpack_from(">I", self.d.rodata, off)[0])
            if not a <= t < b or t & 3:
                break
            out.append(t)
            off += 4
        return out

    def _flow(self, a, b):
        """One pass over [a, b); returns True if new jump tables showed up."""
        ins, new = self.ins, False
        state_in = {a: {}}
        work = [a]
        jumps = {}
        while work:
            pc = work.pop()
            st = dict(state_in[pc])
            while a <= pc < b:
                i = ins[pc >> 2]
                ctl = i.branch or i.jr or i.call
                if ctl:
                    succ = []
                    if i.call:
                        succ = [pc + 8]
                    elif i.jr:
                        s = st.get(i.rs)
                        if s and s[0] == "J":
                            jumps[pc] = s[1]
                            succ = self.jtbls.get(s[1], [])
                    elif i.uncond:
                        succ = [i.target]
                    else:
                        succ = [i.target, pc + 8]
                    skip = dict(st) if i.likely else None
                    if pc + 4 < b:
                        self._step(ins[(pc >> 2) + 1], st)
                    if i.call:
                        for r in CALLER_SAVED:
                            st.pop(r, None)
                        st.pop(2, None)
                    for k, t in enumerate(succ):
                        if not a <= t < b:
                            continue
                        s = skip if skip is not None and k == 1 else st
                        old = state_in.get(t)
                        if old is None:
                            state_in[t] = dict(s)
                            work.append(t)
                        else:
                            merged = {r: v for r, v in old.items() if s.get(r) == v}
                            if merged != old:
                                state_in[t] = merged
                                work.append(t)
                    break
                self._step(i, st)
                pc += 4
                if pc in state_in:
                    old = state_in[pc]
                    merged = {r: v for r, v in old.items() if st.get(r) == v}
                    if merged == old:
                        break
                    state_in[pc] = merged
                    st = dict(merged)
        # Forget speculative results that a merge disproved, then redo them.
        for off in [o for o in self.lo if a <= o < b]:
            del self.lo[off]
        for off in [o for o in self.iface if a <= o < b]:
            del self.iface[off]
        for pc0 in sorted(state_in):
            st, pc = dict(state_in[pc0]), pc0
            while a <= pc < b:
                i = ins[pc >> 2]
                self._step(i, st, True)
                if i.branch or i.jr or i.call:
                    if pc + 4 < b:
                        self._step(ins[(pc >> 2) + 1], st, True)
                    break
                pc += 4
                if pc in state_in:
                    break
        self.jumps.update(jumps)
        for pc, off in jumps.items():
            if off not in self.jtbls:
                t = self._jtbl(off, a, b)
                if t:
                    self.jtbls[off] = t
                    self.refs["ro"].add(off)
                    new = True
        return new

    def _use(self, i, sec, off, kind):
        if 0 <= off < self.sizes[sec] or (sec == "text" and off in self.func_starts):
            self.lo[i.off] = (sec, off)
            self.refs[sec].add(off)
            self.access.setdefault((sec, off), set()).add(kind)

    def _step(self, i, st, record=False):
        d, new = self.d, None
        if i.mem:
            s = st.get(i.rs)
            if i.rs == GP and i.op == 0x23 and i.simm >= 0 and i.simm >> 2 < len(d.got):
                slot = i.simm >> 2
                if slot < 4:
                    new = ("B", SECTIONS[slot], 0)
                elif d.got[slot] >> 31:
                    new = ("I", self.imports[(d.got[slot] & 0x7FFFFFFF) - 1])
                elif is_page(d.got[slot]):
                    new = ("B", "text", d.got[slot])
            elif s and s[0] == "B" and i.rs != GP:
                if record:
                    self._use(i, s[1], s[2] + i.simm, i.op)
                if s[1] == "ro" and i.op == 0x23:
                    new = ("T", i.simm)
            elif s and i.op == 0x23:
                if s[0] == "I" and i.simm == 0:
                    new = ("P", s[1])
                elif s[0] == "P" and i.simm == 0:
                    new = ("V", s[1])
                elif s[0] == "V" and i.simm >= 4 and record:
                    self.iface[i.off] = (s[1], i.simm // 4 - 1)
        elif i.op == 9:  # addiu
            s = st.get(i.rs)
            if s and s[0] == "B" and i.rs != GP:
                if record:
                    self._use(i, s[1], s[2] + i.simm, "a")
                new = ("A", s[1], s[2] + i.simm)
        elif i.op == 0 and i.word & 0x3F in (0x21, 0x25):  # addu / or (move)
            s, t = st.get(i.rs), st.get(i.rt)
            if i.word & 0x3F == 0x21 and GP in (i.rs, i.rt):
                o = t if i.rs == GP else s
                if o and o[0] == "T":
                    new = ("J", o[1])
            elif i.rt == ZERO:
                new = s
            elif i.rs == ZERO:
                new = t
            elif i.word & 0x3F == 0x21:
                if s and s[0] == "B" and not (t and t[0] == "B"):
                    new = s
                elif t and t[0] == "B" and not (s and s[0] == "B"):
                    new = t
        if i.dest is not None:
            st.pop(i.dest, None)
            if new and i.dest not in (ZERO, GP):
                st[i.dest] = new

    # -- names ---------------------------------------------------------------
    def role(self, k):
        """What the engine uses header entry k for (0 = ctor, 1 = dtor, 2.. = exports)."""
        if k < 2:
            return ("ctor", "dtor")[k]
        if self.d.num >= FIRST_OBJECT_DLL and len(self.d.exports) >= 2 + len(OBJECT_ROLES):
            return OBJECT_ROLES[k - 2] if k - 2 < len(OBJECT_ROLES) else None
        return None

    def sym(self, sec, off):
        if (sec, off) in self.names:
            return self.names[sec, off].name
        if sec == "text":
            e = self.exports_of.get(off, [])
            for k in e:
                role = self.role(k)
                if role and min(x for x in e if self.role(x) == role) == k:
                    return f"{self.prefix}_{role}"
            return f"{self.prefix}_func_{off:X}"
        if sec == "ro" and off in self.jtbls:
            return f"jtbl_{off:X}"
        return f"{sec}_{off:X}"

    def got_name(self, slot):
        g = self.d.got[slot]
        if slot < 4:
            return "GOT_" + SECTIONS[slot]
        if g >> 31:
            again = f"_{slot}" if g in self.d.got[4:slot] else ""     # only in modules of the E3 2002 disc
            return "GOT_" + import_name(g & 0x7FFFFFFF, self.imports, self.core_syms) + again
        if is_page(g):
            return f"GOT_page{g >> 16:X}"
        if g in self.func_starts:
            return "GOT_" + self.sym("text", g)
        return f"GOT_{slot}"

    def operand(self, sec, off):
        """Symbol for a reference; unaligned data is aligned label + n."""
        if sec in ("ro", "data") and off & 3:
            self.refs[sec].add(off & ~3)
            return f"{self.sym(sec, off & ~3)}+{off & 3}"
        return self.sym(sec, off)

    # -- output --------------------------------------------------------------
    def emit(self, title=""):
        d, o = self.d, []
        text = self._emit_text()  # first: may add references
        o.append(f"# DLL {d.num} (id 0x{d.id:X}){': ' + title if title else ''}")
        o.append(f"# text 0x{len(d.code):X}, rodata 0x{len(d.rodata):X}, "
                 f"data 0x{len(d.data):X}, bss 0x{d.bss_size:X}")
        o.append('.include "dll.inc"\n')
        o.append(f"dll_header {len(d.exports) - 2}, {int(d.has_rodata)}, {int(d.has_data)}")
        for k, e in enumerate(d.exports):
            macro = ("dll_ctor", "dll_dtor")[k] if k < 2 else "dll_export"
            o.append(f"{macro:<10} {self.sym('text', e)}" + (f"  # {k - 2}" if k > 1 else ""))
        o.append("dll_header_end\n")
        if d.has_rodata:
            seen = {}
            o.append("dll_got")
            for slot in range(4, len(d.got)):
                g, name = d.got[slot], self.got_name(slot)
                if name in seen:
                    raise ValueError(f"dll {d.num}: duplicate GOT entry {name}")
                seen[name] = slot
                if g >> 31 and g in d.got[4:slot]:
                    o.append(f".set {name}, 0x{4 * slot:X}\n    .word 0x{g:08X}")
                elif g >> 31:
                    o.append(f"got_import {name[4:]}, 0x{4 * slot:X}")
                elif is_page(g):
                    o.append(f"got_page   {g >> 16}, 0x{4 * slot:X}")
                elif g in self.func_starts:
                    o.append(f"got_func   {name[4:]}, 0x{4 * slot:X}")
                else:
                    raise ValueError(f"dll {d.num}: odd GOT entry {g:X}")
            o.append("dll_gp_relocs")
            for g in d.gp_relocs:
                base = max(a for a in self.func_starts if a <= g)
                o.append(f"    .word {self.sym('text', base)}" + (f"+0x{g - base:X}" if g != base else ""))
            o.append("dll_data_relocs")
            for r in d.data_relocs:
                self.refs["data"].add(r)
                self.refs["data"].add(struct.unpack_from(">I", d.data, r)[0])
                o.append(f"    .word {self.sym('data', r)}")
            o.append("dll_got_end\n")
        o += text
        if d.rodata:
            o.append("\ndll_rodata")
            o += self._emit_data("ro", d.rodata)
        if d.data:
            o.append("\ndll_data")
            o += self._emit_data("data", d.data)
        if d.bss_size:
            o.append("\ndll_bss")
            pts = sorted(self.refs["bss"] | {0} | {off for s, off in self.names if s == "bss"})
            for k, p in enumerate(pts):
                e = pts[k + 1] if k + 1 < len(pts) else d.bss_size
                o.append(f"{self.sym('bss', p)}: .space 0x{e - p:X}{self._note('bss', p)}")
        return "\n".join(o) + "\n"

    def _note(self, sec, off):
        s = self.names.get((sec, off))
        return f"  # {s.desc}" if s and s.desc else ""

    def _emit_text(self):
        d, o = self.d, ["dll_text"]
        starts, ends = dict(self.funcs), {b: a for a, b in self.funcs}
        got_slots = len(d.got)
        for i in self.ins:
            if i.off in starts:
                o.append("")
                n = self.names.get(("text", i.off))
                if n and n.desc:
                    o += ["# " + l for l in n.desc.split("\\n")]
                exp = [k - 2 for k in self.exports_of.get(i.off, []) if k > 1]
                if exp:
                    o.append("# export " + ", ".join(map(str, exp)))
                o.append(f"glabel {self.sym('text', i.off)}")
            elif i.off in self.labels:
                o.append(f".L{i.off:X}:")
            r = rabbitizer.Instruction(i.word, i.off)
            note = ""
            if not r.isValid():
                s = f".word  0x{i.word:08X}"
            elif i.branch and 0 <= i.target < len(d.code):
                t = self.sym("text", i.target) if i.target in self.func_starts and i.call else f".L{i.target:X}"
                if i.target in self.func_starts and not i.call:
                    t = self.sym("text", i.target)
                s = r.disassemble(immOverride=t)
            elif i.off in self.lo:
                s = r.disassemble(immOverride=f"%lo({self.operand(*self.lo[i.off])})")
            elif i.mem and i.rs == GP and i.op == 0x23 and 0 <= i.simm < 4 * got_slots:
                s = r.disassemble(immOverride=self.got_name(i.simm >> 2))
            else:
                s = r.disassemble()
            if i.off in self.iface:
                p, slot = self.iface[i.off]
                note = f"  # {core_name(p, self.core_syms)}[{slot}]"
            o.append(f"/* {i.off:04X} */ {s}{note}")
        return o

    def _emit_data(self, sec, blob):
        o, n = [], len(blob)
        rel = set(self.d.data_relocs) if sec == "data" else set()
        named = {off for s, off in self.names if s == sec}
        pts = sorted({p for p in self.refs[sec] | named if p < n and p % 4 == 0} | {0})
        jt = {}
        if sec == "ro":
            for off, t in self.jtbls.items():
                for k, x in enumerate(t):
                    jt[off + 4 * k] = x
        for k, p in enumerate(pts):
            e = pts[k + 1] if k + 1 < len(pts) else n
            if self._note(sec, p):
                o.append(self._note(sec, p).strip())
            o.append(f"{self.sym(sec, p)}:")
            q = p
            while q < e:
                if q + 4 > e:
                    o.append("    .byte " + ", ".join(f"0x{c:02X}" for c in blob[q:e]))
                    break
                w = struct.unpack_from(">I", blob, q)[0]
                if q in jt:
                    o.append(f"    .gpword .L{jt[q]:X}")
                    q += 4
                    continue
                if q in rel:
                    o.append(f"    .word {self.sym('data', w)}")
                    q += 4
                    continue
                s = as_string(blob, q, e)
                if s and not any(x in rel or x in jt for x in range(q, q + s[1], 4)):
                    o.append(f'    .asciz "{s[0]}"')
                    o.append("    .balign 4")
                    q += s[1]
                    continue
                kinds = self.access.get((sec, q), ())
                note = ""
                if 0x31 in kinds or 0x35 not in kinds and looks_float(w):
                    note = f"  # {struct.unpack('>f', struct.pack('>I', w))[0]:.6g}f"
                if 0x35 in kinds and q + 8 <= e:
                    v = struct.unpack_from(">d", blob, q)[0]
                    w2 = struct.unpack_from(">I", blob, q + 4)[0]
                    o.append(f"    .word 0x{w:08X}, 0x{w2:08X}  # {v:.12g}")
                    q += 8
                    continue
                o.append(f"    .word 0x{w:08X}{note}")
                q += 4
        return o


def import_name(index, imports, core_syms):
    """Imports the core does not provide all point to one crash stub, so they
    are told apart by index."""
    addr = imports[index - 1]
    name = core_name(addr, core_syms)
    return f"{name}_{index}" if imports.count(addr) > 1 else name


def is_page(g):
    """64K page of .text, paired with a signed %lo; needed past 0x8000."""
    return 0 < g < 0x80000000 and g & 0xFFFF == 0


def looks_float(w):
    e = w >> 23 & 0xFF
    return 0x70 <= e <= 0x90 and (w & 0xFFF == 0 or 0x75 <= e <= 0x8A)


def as_string(blob, off, end):
    """(escaped text, padded size) for a NUL terminated, 4-aligned string."""
    z = blob.find(b"\0", off, end)
    if z < 0 or z - off < 4:
        return None
    raw = blob[off:z]
    if any(c not in (9, 10, 13) and not 32 <= c < 127 for c in raw):
        return None
    if sum(chr(c).isalnum() or c in b" %.,:-_\n" for c in raw) < 0.7 * len(raw):
        return None
    size = (z - off + 4) & ~3
    if off + size > end or any(blob[z:off + size]):
        return None
    esc = raw.decode("ascii").replace("\\", "\\\\").replace('"', '\\"')
    esc = esc.replace("\n", "\\n").replace("\t", "\\t").replace("\r", "\\r")
    return esc, size
