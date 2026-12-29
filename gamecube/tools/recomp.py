"""Translates the game's MIPS code to C.

Every function of the core and of the 796 DLLs becomes one C function

    u32 name(u32 a0, u32 a1, u32 a2, u32 a3, u32 sp, f64 f12, f64 f14)

v0 is the return value, f0 and v1 come back in two fixed processor registers
(see src/recomp.h). MIPS registers are local variables, so the compiler does
the register allocation. The Nintendo 64 stack stays in memory: sp points to it.
A function is all code that can be reached from its first instruction.
Some hand-written functions of the game pass values in registers of their own
choice. They are translated as a part of each function that calls them
("inner"): their return address is a variable then, and "jr" a switch.
Calls through pointers read the address of the translated function from the
first word of the original one, which tools/build.py puts there.
"""
import struct
from collections import defaultdict

R = ("zero at v0 v1 a0 a1 a2 a3 t0 t1 t2 t3 t4 t5 t6 t7 "
     "s0 s1 s2 s3 s4 s5 s6 s7 t8 t9 k0 k1 gp sp fp ra").split()
SAVED = set(range(16, 24)) | {30, 31, 28}
SAVED_F = set(range(20, 32))
LOADS = {0x20: "L8S", 0x21: "L16S", 0x23: "L32", 0x24: "L8", 0x25: "L16"}
STORES = {0x28: "S8", 0x29: "S16", 0x2B: "S32"}
WIDE_OPS = {0x18, 0x19, 0x1A, 0x1B, 0x2C, 0x2D, 0x37, 0x3F}
WIDE_FN = {0x14, 0x16, 0x17, 0x1C, 0x1D, 0x1E, 0x1F, 0x2C, 0x2D, 0x2E, 0x2F, 0x38, 0x3A, 0x3B, 0x3C, 0x3E, 0x3F}
CONDS = ["0", "0", "a == b", "a == b", "a < b", "a < b", "a <= b", "a <= b"] * 2


class Unsupported(Exception):
    pass


def s16(w):
    w &= 0xFFFF
    return w - 0x10000 if w & 0x8000 else w


def is_branch(w):
    op, rs, rt = w >> 26, w >> 21 & 31, w >> 16 & 31
    return 4 <= op <= 7 or 0x14 <= op <= 0x17 or op == 1 and rt in (0, 1, 2, 3, 16, 17, 18, 19) or op == 0x11 and rs == 8


class Unit:
    """A piece of code at a fixed base (core) or at base 0 (a DLL)."""

    def __init__(self, code, base, names, tables, call_name, gp=None):
        self.code, self.base = code, base
        self.words = struct.unpack(f">{len(code) // 4}I", code[:len(code) & ~3])
        self.names = names              # address -> C name of the function that starts there
        self.tables = tables            # address of "jr" -> (table address as C text, [targets])
        self.call_name = call_name      # (kind, value) of a GOT entry -> C name or None
        self.gp = gp                    # C text of the DLL's GOT address, slots: {offset: (kind, value, C text)}
        self.slots = {}
        self.entries = set(names)       # "j" to anything else goes on in the same function
        self.returns = set()
        self.wanted = set()             # further functions that are called
        self.inner = set()              # functions with their own calling convention
        self.report = defaultdict(list)

    def word(self, pc):
        i = (pc - self.base) >> 2
        if not 0 <= i < len(self.words):
            raise Unsupported(f"runs out of the code at {pc:X}")
        return self.words[i]

    @staticmethod
    def target(pc, w):
        return (pc & 0xF0000000) | (w & 0x3FFFFFF) << 2

    # -- control flow --------------------------------------------------------
    def reach(self, start):
        """All instructions of the function -> (sorted addresses, labels). Delay slots count only if jumped to."""
        seen, labels, work = set(), set(), [start]
        self.returns = set()
        while work:
            pc = work.pop()
            while pc not in seen:
                seen.add(pc)
                w = self.word(pc)
                op, fn = w >> 26, w & 0x3F
                if is_branch(w):
                    t = pc + 4 + 4 * s16(w)
                    link = op == 1 and w >> 16 & 16
                    if link:
                        self.wanted.add(t)
                        pc += 8
                        continue
                    labels.add(t)
                    work.append(t)
                    if op in (4, 0x14) and w >> 21 & 31 == w >> 16 & 31 or op == 1 and w >> 16 & 31 == 1 and not w >> 21 & 31:
                        break
                    pc += 8
                elif op == 0 and fn == 8:
                    if pc in self.tables:
                        for t in self.tables[pc][1]:
                            labels.add(t)
                            work.append(t)
                    break
                elif op == 2:
                    if self.target(pc, w) not in self.entries:
                        labels.add(self.target(pc, w))
                        work.append(self.target(pc, w))
                    break
                elif op == 3 and self.target(pc, w) in self.inner:
                    labels |= {self.target(pc, w), pc + 8}
                    self.returns.add(pc + 8)
                    work.append(self.target(pc, w))
                    pc += 8
                elif op == 3 or op == 0 and fn == 9:
                    pc += 8
                elif op == 0x10 and w == 0x42000018:
                    break
                else:
                    pc += 4
        return sorted(seen), labels

    # -- one function --------------------------------------------------------
    def function(self, start):
        order, labels = self.reach(start)
        inset = set(order)
        self.start = start
        ws = []
        for pc in order:
            ws.append(self.word(pc))
            w = ws[-1]
            if is_branch(w) or w >> 26 in (2, 3) or w >> 26 == 0 and w & 0x3F in (8, 9):
                ws.append(self.word(pc + 4))
        # the return address matters only with inner functions, but some functions use its register as a variable
        variable = any(31 in uses(w)[1] and not (w >> 26 in (0x23, 0x37) and w >> 21 & 31 == 29) and w >> 26 != 3
                       and not (w >> 26 == 0 and w & 0x3F == 9) and not is_branch(w) for w in ws)
        self.no_ra = -1 if self.returns or variable else 31
        self.wide = any(w >> 26 in WIDE_OPS or w >> 26 == 0 and w and w & 0x3F in WIDE_FN for w in ws)
        self.double = any(w >> 26 == 0x11 and (w >> 21 & 31 == 17 or (w >> 21 & 31 in (16, 20)) and w & 0x3F == 0x21)
                          or w >> 26 in (0x35, 0x3D) and not self.is_saved_f(w) for w in ws)
        self.used, self.fused, self.body = set(), set(), []
        self.fresh = set(SAVED) - ({31} if self.returns else set())     # registers that still hold the caller's value
        self.fresh_f = set(SAVED_F)
        self.known, self.ints = {}, {}
        out = self.body
        if order[0] != start:               # the code goes back behind its first instruction
            labels.add(start)
            out.append(f"goto L{start:X};")
        for k, pc in enumerate(order):
            if pc in labels or (k and pc not in self.falls):
                self.known.clear()
                self.ints.clear()
                self.fresh, self.fresh_f = set(), set()
            if pc in labels:
                out.append(f"L{pc:X}:;")
            self.falls = set()
            w = self.word(pc)
            ends = self.control(pc, w)
            if ends is None:
                self.plain(pc, w)
                nxt = pc + 4
            else:
                nxt = None if ends else pc + 8
            if nxt is not None:
                self.falls.add(nxt)
                if k + 1 == len(order) or order[k + 1] != nxt:
                    if nxt not in inset:
                        raise Unsupported(f"{pc:X} falls out")
                    out.append(f"goto L{nxt:X};")
                    labels.add(nxt)
        text = self.emit(start)
        missing = [t for t in labels if f"L{t:X}:;" not in text and f"goto L{t:X};" in text]
        if missing:                         # labels that became known too late
            return self.again(start, set(missing))
        return text

    falls = frozenset()

    def again(self, start, extra):
        old = self.reach
        self.reach = lambda s: (lambda o, l: (o, l | extra))(*old(s))
        try:
            return self.function(start)
        finally:
            del self.reach

    @staticmethod
    def is_saved_f(w):
        return w >> 26 in (0x35, 0x3D) and w >> 16 & 31 in SAVED_F and w >> 21 & 31 == 29

    def emit(self, start):
        name = self.names[start]
        params = {4: "A0", 5: "A1", 6: "A2", 7: "A3", 29: "SP"}
        if self.wide:
            o = [f"FW({name}) {{", "s64 " + ", ".join(
                f"{R[r]} = {'(s32)' + params[r] if r in params else 0}" for r in sorted(self.used | set(params))) + ";"]
        else:
            o = [f"F({name}) {{"]
            regs = sorted(self.used - set(params))
            if regs:
                o.append("u32 " + ", ".join(f"{R[r]} = 0" for r in regs) + ";")
        body = "\n".join(self.body)
        if self.double:
            pairs = sorted({r & ~1 for r in self.fused} | {0, 12, 14})
            o.append("FPR " + ", ".join(f"d{r} = {{0}}" for r in pairs) + ";")
            for n in (12, 14):              # a number is passed by its value, but a pair has another place for each kind
                o.append(f"d{n}.d = F{n};" if self.kind(start, n) else f"d{n}.f[1] = (f32)F{n};")
        else:
            regs = sorted(self.fused | {0, 12, 14})
            o.append("f32 " + ", ".join(f"f{r} = " + {12: "(f32)F12", 14: "(f32)F14"}.get(r, "0") for r in regs) + ";")
        for v, decl in (("hi", "s64 hi = 0;" if self.wide else "u32 hi = 0;"), ("lo", "s64 lo = 0;" if self.wide else "u32 lo = 0;"),
                        ("cc", "int cc = 0;"), ("fcr", "u32 fcr = 0;"), ("jt", "u32 jt = 0;")):
            if v in self.flags:
                o.append(decl)
        for r in sorted(self.intregs):
            o.append(f"s32 i{r} = 0;")
        return "\n".join(o) + "\n" + body + "\n}\n"

    # -- operands ------------------------------------------------------------
    def r(self, n):
        if n == 0:
            return "0"
        if n == 28 and self.gp:
            return self.gp
        self.used.add(n)
        return R[n]

    def u(self, n):
        return f"(u32){self.r(n)}" if self.wide and n else self.r(n)

    def s(self, n):
        return f"(s32){self.r(n)}" if n else "0"

    def set(self, n, expr):
        if n == 0:
            return
        if n == 28 and self.gp:
            return                          # always the same value in a DLL
        self.used.add(n)
        self.fresh.discard(n)
        self.known.pop(n, None)
        self.body.append(f"{R[n]} = {'(s32)(' + expr + ')' if self.wide else expr};")

    def set64(self, n, expr):
        if n == 0 or n == 28 and self.gp:
            return
        self.used.add(n)
        self.fresh.discard(n)
        self.known.pop(n, None)
        self.body.append(f"{R[n]} = {expr};")

    def f(self, n):
        self.fused.add(n)
        return f"d{n & ~1}.f[{1 - (n & 1)}]" if self.double else f"f{n}"

    def d(self, n):
        self.fused.add(n)
        return f"d{n}.d"

    def setf(self, n, expr):
        self.fresh_f.discard(n)
        self.ints.pop(n, None)
        self.last_double[n] = False
        self.body.append(f"{self.f(n)} = {expr};")

    def fbits(self, n):
        if n in self.ints:
            return f"i{n}"
        return f"F2B({self.f(n)})"

    def setfbits(self, n, expr):
        self.fresh_f.discard(n)
        self.fused.add(n)
        self.last_double[n] = False
        if self.double:
            self.body.append(f"d{n & ~1}.w[{1 - (n & 1)}] = {expr};")
            return
        self.intregs.add(n)
        self.ints[n] = True
        self.body.append(f"i{n} = {expr}; f{n} = B2F(i{n});")

    def ea(self, w):
        rs, o = w >> 21 & 31, s16(w)
        return f"{self.u(rs)} + {o}" if o > 0 else f"{self.u(rs)} - {-o}" if o else self.u(rs)

    # -- calls ---------------------------------------------------------------
    def kind(self, pc, n):
        """How the code from pc on uses the FPU register n first: True as a double, False as a float, None not at all"""
        seen, work = set(), [pc]
        while work:
            pc = work.pop(0)
            while pc not in seen:
                seen.add(pc)
                w = self.word(pc)
                op, fn = w >> 26, w & 63
                ctl = is_branch(w) or op in (2, 3) or not op and fn in (8, 9)
                over = False
                for q in [self.word(pc + 4), w] if ctl else [w]:
                    qop, fmt, two = q >> 26, q >> 21 & 31, q & 63 < 4 or q & 63 >= 0x30
                    if qop == 0x11 and fmt in (16, 17) and (q >> 11 & 31 == n or two and q >> 16 & 31 == n):
                        return fmt == 17
                    if qop in (0x39, 0x3D) and q >> 16 & 31 == n and q >> 21 & 31 != 29 or qop == 0x11 and fmt == 0 and q >> 11 & 31 == n:
                        return qop == 0x3D
                    over |= 100 + n in uses(q)[1]
                if over or ctl and (op == 3 or not op):
                    break                   # written, or a call or the end
                if ctl:
                    t = self.target(pc, w) if op == 2 else pc + 4 + 4 * s16(w)
                    if t not in self.entries:
                        work.append(t)
                    if op == 2 or op == 4 and not w >> 16 & 0x3FF:
                        break
                pc += 8 if ctl else 4
        return None

    def args(self):
        a = [self.u(n) for n in (4, 5, 6, 7, 29)]
        if self.double:
            return ", ".join(a) + ", " + ", ".join(
                (f"d{n}.d" if self.last_double.get(n) else f"d{n}.f[1]") for n in (12, 14))
        self.fused |= {12, 14}
        return ", ".join(a) + ", f12, f14"

    quiet = {}                  # C name of a function -> it never writes f0 (core functions, for all units)

    def keeps_f0(self, start, busy=()):
        """Hand-written code calls small functions (sins, coss) and counts on f0 staying as it is."""
        name = self.names.get(start)
        if name in self.quiet:
            return self.quiet[name]
        if start in busy:
            return True
        busy, good = (*busy, start), True
        mine = self.returns, self.wanted
        try:
            self.wanted = set()
            order, _ = Unit.reach(self, start)
            for pc in order:
                w = self.word(pc)
                op, fn = w >> 26, w & 0x3F
                jump = is_branch(w) or op in (2, 3) or op == 0 and fn in (8, 9)
                t = self.target(pc, w) if op in (2, 3) else pc + 4 + 4 * s16(w)
                call = op == 3 and t not in self.inner or op == 2 and t in self.entries or op == 1 and w >> 16 & 16
                if self.writes_f0(w) or jump and self.writes_f0(self.word(pc + 4)) or op == 0 and fn == 9 \
                        or call and not self.keeps_f0(t, busy):
                    good = False
                    break
        except Unsupported:
            good = False
        finally:
            self.returns, self.wanted = mine
        if name and (len(busy) == 1 or not good):
            self.quiet[name] = good
        return good

    def after_call(self, target="", pc=None):
        self.known.clear()
        self.ints.clear()
        self.used.add(2)
        self.used.add(3)
        self.fused.add(0)
        if target.startswith("CALL") or "_ll_" in target or "_ull_" in target or "Time" in target:
            self.body.append(f"v1 = {'(s32)' if self.wide else ''}RET_V1;")
        if target not in self.quiet:
            own = [a for a, n in self.names.items() if n == target]
            if own:
                self.keeps_f0(own[0])
        if not self.quiet.get(target):
            if self.double:
                self.last_double[0] = pc is not None and self.kind(pc + 8, 0) is True
            self.body.append("d0.d = RET_F0;" if self.double and self.last_double[0] else f"{self.f(0)} = (f32)RET_F0;")

    def function_in(self, reg):
        name = self.known.get(reg)
        return name if isinstance(name, str) else None

    def call(self, target, pc):
        """target: C expression of a function"""
        self.body.append(f"v0 = {'(s32)' if self.wide else ''}{target}({self.args()});")
        self.after_call(target, pc)

    def ret(self, value=None):
        self.used.add(2)
        self.fused.add(0)
        if 3 in self.wrote_v1:
            self.used.add(3)
            self.body.append("RET_V1 = v1;")
        if self.wrote_f0:
            self.body.append("RET_F0 = d0.d;" if self.double and self.last_double.get(0) else f"RET_F0 = {self.f(0)};")
        self.body.append("return v0;")

    def tail(self, target):
        self.body.append(f"return {target}({self.args()});")

    # -- control instructions -------------------------------------------------
    def control(self, pc, w):
        """None: not a control instruction; True: the flow ends here; False: goes on at pc + 8"""
        op, rs, rt, fn = w >> 26, w >> 21 & 31, w >> 16 & 31, w & 0x3F
        o = self.body
        if is_branch(w):
            t = pc + 4 + 4 * s16(w)
            if op == 1 and rt & 16:
                if rs:
                    raise Unsupported(f"conditional call at {pc:X}")
                self.plain(pc + 4, self.word(pc + 4))
                self.call(self.name(t), pc)
                return False
            if op in (4, 0x14):
                c = "1" if rs == rt else f"{self.r(rs)} == {self.r(rt)}"
            elif op in (5, 0x15):
                c = f"{self.r(rs)} != {self.r(rt)}"
            elif op in (6, 0x16):
                c = f"{self.s(rs)} <= 0"
            elif op in (7, 0x17):
                c = f"{self.s(rs)} > 0"
            elif op == 1:
                c = "1" if rs == 0 and rt & 1 else f"{self.s(rs)} {'>=' if rt & 1 else '<'} 0"
            else:
                self.flags.add("cc")
                c = "cc" if rt & 1 else "!cc"
            likely = op >= 0x14 or op == 1 and rt & 2 or op == 0x11 and rt & 2
            delay = self.word(pc + 4)
            if c == "1":
                self.plain(pc + 4, delay)
                o.append(f"goto L{t:X};")
                return True
            if delay == 0:
                o.append(f"if ({c}) goto L{t:X};")
            elif likely:
                known, ints, fresh, fresh_f = dict(self.known), dict(self.ints), set(self.fresh), set(self.fresh_f)
                o.append(f"if ({c}) {{")
                self.plain(pc + 4, delay)
                o.append(f"goto L{t:X}; }}")
                self.known, self.ints, self.fresh, self.fresh_f = known, ints, fresh, fresh_f
            else:
                o.append(f"{{ int c_ = {c};")
                self.plain(pc + 4, delay)
                o.append(f"if (c_) goto L{t:X}; }}")
            return False
        if op == 3:
            t = self.target(pc, w)
            self.plain(pc + 4, self.word(pc + 4))
            if t in self.inner:
                self.set(31, f"{pc + 8:#x}u")
                o.append(f"goto L{t:X};")
                return True
            self.call(self.name(t), pc)
            return False
        if op == 2:
            t = self.target(pc, w)
            self.plain(pc + 4, self.word(pc + 4))
            if t in self.entries:
                self.tail(self.name(t))
            else:
                o.append(f"goto L{t:X};")
            return True
        if op == 0 and fn == 9:
            known = self.function_in(rs)
            delay = self.word(pc + 4)
            if known:
                self.plain(pc + 4, delay)
                self.call(known, pc)
            else:
                o.append(f"{{ u32 t_ = {self.u(rs)};")
                self.plain(pc + 4, delay)
                self.call("CALL(t_)", pc)
                o.append("}")
            return False
        if op == 0 and fn == 8:
            if self.returns and pc not in self.tables:
                o.append(f"{{ u32 t_ = {self.u(rs)};")
                self.plain(pc + 4, self.word(pc + 4))
                o.append("switch (t_) {")
                for t in sorted(self.returns):
                    o.append(f"case {t:#x}u: goto L{t:X};")
                o.append("} }")
                self.ret()
                return True
            if rs == 31:
                self.plain(pc + 4, self.word(pc + 4))
                self.ret()
                return True
            if pc in self.tables:
                targets = self.tables[pc][1]
                self.plain(pc + 4, self.word(pc + 4))
                o.append("switch (jt) {")
                for k, t in enumerate(targets):
                    o.append(f"case {k}: goto L{t:X};")
                o.append("default: __builtin_unreachable(); }")
                return True
            known = self.function_in(rs)
            if known:
                self.plain(pc + 4, self.word(pc + 4))
                self.tail(known)
            else:
                o.append(f"{{ u32 t_ = {self.u(rs)};")
                self.plain(pc + 4, self.word(pc + 4))
                self.tail("CALL(t_)")
                o.append("}")
            return True
        return None

    def name(self, t):
        if t not in self.names:
            self.names[t] = self.default_name(t)
        self.wanted.add(t)
        return self.names[t]

    def default_name(self, t):
        return f"sub_{t:X}"

    # -- everything else -------------------------------------------------------
    def plain(self, pc, w):
        if w == 0:
            return
        op, rs, rt, rd, sa, fn = w >> 26, w >> 21 & 31, w >> 16 & 31, w >> 11 & 31, w >> 6 & 31, w & 0x3F
        o, r, u, s, wide = self.body, self.r, self.u, self.s, self.wide
        if op in LOADS:
            if rs == 28 and self.gp and op == 0x23 and s16(w) in self.slots:
                name, text = self.slots[s16(w)]
                self.set(rt, text)
                if name is not None:
                    self.known[rt] = name   # a function, or an offset in the code
                return
            if rt == 28 and self.gp:
                return
            ea = self.ea(w)
            if rt == self.no_ra or rt == 0:
                return
            if pc in self.jt_loads:
                self.flags.add("jt")
                o.append(f"jt = ({ea} - ({self.jt_loads[pc]})) >> 2;")
            self.set(rt, f"{LOADS[op]}({ea})")
        elif op in STORES:
            if rt in self.fresh and rs == 29:
                return
            if rt == self.no_ra or rt == 28 and self.gp:
                return
            o.append(f"{STORES[op]}({self.ea(w)}, {u(rt)});")
        elif op == 0x31:
            if rt in SAVED_F and rs == 29 and self.is_restore(pc):
                return
            self.setf(rt, f"LF({self.ea(w)})")
        elif op == 0x39:
            if rt in self.fresh_f and rs == 29:
                return
            if rt in self.ints:
                o.append(f"S32({self.ea(w)}, i{rt});")
            else:
                o.append(f"SF({self.ea(w)}, {self.f(rt)});")
        elif op == 0x35:                    # ldc1
            if rt in SAVED_F and rs == 29 and (not self.double or self.is_restore(pc)):
                return
            self.fresh_f -= {rt, rt + 1}
            self.last_double[rt] = True
            o.append(f"{self.d(rt)} = LD({self.ea(w)});")
        elif op == 0x3D:                    # sdc1
            if rt in self.fresh_f and rs == 29:
                return
            if not self.double:
                raise Unsupported(f"sdc1 at {pc:X}")
            o.append(f"SD({self.ea(w)}, {self.d(rt)});")
        elif op in (8, 9):
            code = self.known.get(rs)
            self.set(rt, f"{u(rs)} + {s16(w)}" if s16(w) >= 0 else f"{u(rs)} - {-s16(w)}")
            if isinstance(code, int) and rt and code + s16(w) in self.names:
                self.known[rt] = self.name(code + s16(w))
        elif op == 10:
            self.set(rt, f"{s(rs)} < {s16(w)}")
        elif op == 11:
            self.set(rt, f"{u(rs)} < {s16(w) & 0xFFFFFFFF}u")
        elif op == 12:
            self.set64(rt, f"{r(rs)} & {w & 0xFFFF:#x}")
        elif op == 13:
            self.set64(rt, f"{r(rs)} | {w & 0xFFFF:#x}")
        elif op == 14:
            self.set64(rt, f"{r(rs)} ^ {w & 0xFFFF:#x}")
        elif op == 15:
            self.set(rt, f"{(w & 0xFFFF) << 16:#x}u")
        elif op == 0:
            self.special(pc, w, rs, rt, rd, sa, fn)
        elif op == 0x11:
            self.fpu(pc, w, rs, rt, rd, sa, fn)
        elif op in (0x22, 0x26):
            self.set(rt, f"{'LWL' if op == 0x22 else 'LWR'}({self.ea(w)}, {u(rt)})")
        elif op in (0x2A, 0x2E):
            o.append(f"{'SWL' if op == 0x2A else 'SWR'}({self.ea(w)}, {u(rt)});")
        elif op == 0x37:
            if rt == self.no_ra:
                return
            self.set64(rt, f"L64({self.ea(w)})")
        elif op == 0x3F:
            if rt in self.fresh or rt == self.no_ra:
                return
            o.append(f"S64({self.ea(w)}, {r(rt)});")
        elif op in (0x1A, 0x1B):
            self.set64(rt, f"{'LDL' if op == 0x1A else 'LDR'}({self.ea(w)}, {r(rt)})")
        elif op in (0x2C, 0x2D):
            o.append(f"{'SDL' if op == 0x2C else 'SDR'}({self.ea(w)}, {r(rt)});")
        elif op in (0x18, 0x19):
            self.set64(rt, f"(s64)({r(rs)} + ({s16(w)}))")
        elif op == 0x27:
            self.set64(rt, f"(s64)(u64)L32({self.ea(w)})")
        elif op in (0x10, 0x2F):
            raise Unsupported(f"system instruction {w:08X}")
        else:
            raise Unsupported(f"instruction {w:08X} at {pc:X}")

    def is_restore(self, pc):
        return False

    def special(self, pc, w, rs, rt, rd, sa, fn):
        o, r, u, s = self.body, self.r, self.u, self.s
        if fn == 0x25 and rt == 0 or fn in (0x21, 0x2D) and rt == 0 or fn in (0x25, 0x21, 0x2D) and rs == 0:
            x = rs or rt
            name = self.known.get(x)
            (self.set if fn == 0x21 else self.set64)(rd, r(x))
            if name is not None and rd:
                self.known[rd] = name
        elif fn == 0:
            self.set(rd, f"{u(rt)} << {sa}")
        elif fn == 2:
            self.set(rd, f"{u(rt)} >> {sa}")
        elif fn == 3:
            self.set(rd, f"{s(rt)} >> {sa}")
        elif fn == 4:
            self.set(rd, f"{u(rt)} << ({r(rs)} & 31)")
        elif fn == 6:
            self.set(rd, f"{u(rt)} >> ({r(rs)} & 31)")
        elif fn == 7:
            self.set(rd, f"{s(rt)} >> ({r(rs)} & 31)")
        elif fn == 0xD:
            o.append("BREAK();")
        elif fn == 0xF:
            pass
        elif fn in (0x10, 0x12):
            v = "hi" if fn == 0x10 else "lo"
            self.flags.add(v)
            self.set64(rd, v)
        elif fn in (0x11, 0x13):
            v = "hi" if fn == 0x11 else "lo"
            self.flags.add(v)
            o.append(f"{v} = {r(rs)};")
        elif fn in (0x18, 0x19):
            self.flags |= {"hi", "lo"}
            x = "s" if self.wide else "u"
            if fn == 0x18:
                o.append(f"{{ s64 p_ = (s64)(s32){r(rs)} * (s32){r(rt)}; lo = ({x}32)p_; hi = ({x}32)(p_ >> 32); }}")
            else:
                o.append(f"{{ u64 p_ = (u64)(u32){r(rs)} * (u32){r(rt)}; lo = ({x}32)p_; hi = ({x}32)(p_ >> 32); }}")
        elif fn in (0x1A, 0x1B):
            self.flags |= {"hi", "lo"}
            c = "(s32)" if self.wide else ""
            t, n = ("s32", "DIVS") if fn == 0x1A else ("u32", "DIVU")
            o.append(f"{{ {t} x_ = {r(rs)}, y_ = {r(rt)}, q_ = {n}(x_, y_); lo = {c}q_; hi = {c}(x_ - q_ * y_); }}")
        elif fn in (0x20, 0x21):
            self.set(rd, f"{u(rs)} + {u(rt)}")
        elif fn in (0x22, 0x23):
            self.set(rd, f"{u(rs)} - {u(rt)}" if rs else f"-{u(rt)}")
        elif fn == 0x24:
            self.set64(rd, f"{r(rs)} & {r(rt)}")
        elif fn == 0x25:
            self.set64(rd, f"{r(rs)} | {r(rt)}")
        elif fn == 0x26:
            self.set64(rd, f"{r(rs)} ^ {r(rt)}")
        elif fn == 0x27:
            self.set64(rd, f"~({r(rs)} | {r(rt)})")
        elif fn == 0x2A:
            self.set(rd, f"{r(rs)} < {r(rt)}" if self.wide else f"{s(rs)} < {s(rt)}")
        elif fn == 0x2B:
            self.set(rd, f"(u64){r(rs)} < (u64){r(rt)}" if self.wide else f"(u32){r(rs)} < (u32){r(rt)}")
        elif fn in (0x2D, 0x2C):
            self.set64(rd, f"(s64)((u64){r(rs)} + (u64){r(rt)})")
        elif fn in (0x2F, 0x2E):
            self.set64(rd, f"(s64)((u64){r(rs)} - (u64){r(rt)})")
        elif fn in (0x14, 0x16, 0x17):
            c = {0x14: "(s64)((u64){} << {})", 0x16: "(s64)((u64){} >> {})", 0x17: "{} >> {}"}[fn]
            self.set64(rd, c.format(r(rt), f"({r(rs)} & 63)"))
        elif fn in (0x38, 0x3A, 0x3B, 0x3C, 0x3E, 0x3F):
            n = sa + (32 if fn & 4 else 0)
            c = {0: "(s64)((u64){} << {})", 2: "(s64)((u64){} >> {})", 3: "{} >> {}"}[fn & 3]
            self.set64(rd, c.format(r(rt), n))
        elif fn in (0x1C, 0x1D):
            self.flags |= {"hi", "lo"}
            o.append(f"lo = (s64)((u64){r(rs)} * (u64){r(rt)}); hi = {'MULHU' if fn & 1 else 'MULHS'}({r(rs)}, {r(rt)});")
        elif fn in (0x1E, 0x1F):
            self.flags |= {"hi", "lo"}
            t = "u64" if fn & 1 else "s64"
            o.append(f"{{ {t} x_ = {r(rs)}, y_ = {r(rt)}; if (y_) {{ lo = x_ / y_; hi = x_ % y_; }} }}")
        else:
            raise Unsupported(f"function {fn:X} at {pc:X}")

    def fpu(self, pc, w, fmt, ft, fs, fd, fn):
        o, f, d = self.body, self.f, self.d
        if fmt == 0:
            self.set(ft, self.fbits(fs) if not self.double else f"d{fs & ~1}.w[{1 - (fs & 1)}]")
            self.fused.add(fs)
        elif fmt == 4:
            self.setfbits(fs, self.u(ft))
        elif fmt == 2:
            self.flags.add("fcr")
            self.set(ft, "fcr")
        elif fmt == 6:
            self.flags.add("fcr")
            o.append(f"fcr = {self.u(ft)};")
        elif fmt == 16:
            two = {0: "+", 1: "-", 2: "*", 3: "/"}
            if fn in two:
                self.setf(fd, f"{f(fs)} {two[fn]} {f(ft)}")
            elif fn == 4:
                self.setf(fd, f"SQRTF({f(fs)})")
            elif fn == 5:
                self.setf(fd, f"__builtin_fabsf({f(fs)})")
            elif fn == 6:
                if fs in self.ints and not self.double:
                    self.fresh_f.discard(fd)
                    o.append(f"i{fd} = i{fs}; {f(fd)} = {f(fs)};")
                    self.intregs.add(fd)
                    self.ints[fd] = True
                else:
                    self.setf(fd, f(fs))
            elif fn == 7:
                self.setf(fd, f"-{f(fs)}")
            elif fn == 0xD:
                self.setfbits(fd, f"(s32){f(fs)}")
            elif fn in (0xC, 0xE, 0xF):
                self.setfbits(fd, f"{ {0xC: 'ROUNDW', 0xE: 'CEILW', 0xF: 'FLOORW'}[fn]}({f(fs)})")
            elif fn == 0x24:
                self.flags.add("fcr")
                self.setfbits(fd, f"CVTW({f(fs)}, &fcr)")
            elif fn == 0x21:
                self.last_double[fd] = True
                o.append(f"{{ f32 x_ = {f(fs)}; {d(fd)} = x_; }}")
            elif fn >= 0x30:
                self.flags.add("cc")
                o.append(f"{{ f32 a = {f(fs)}, b = {f(ft)}; cc = {CONDS[fn & 15]}; }}")
            else:
                raise Unsupported(f"float operation {fn:X} at {pc:X}")
        elif fmt == 17:
            two = {0: "+", 1: "-", 2: "*", 3: "/"}
            if fn in two:
                self.last_double[fd] = True
                o.append(f"{d(fd)} = {d(fs)} {two[fn]} {d(ft)};")
            elif fn in (4, 5, 6, 7):
                self.last_double[fd] = True
                o.append(f"{d(fd)} = " + {4: "sqrt({})", 5: "__builtin_fabs({})", 6: "{}", 7: "-{}"}[fn].format(d(fs)) + ";")
            elif fn == 0xD:
                o.append(f"{{ s32 x_ = (s32){d(fs)}; d{fd & ~1}.w[{1 - (fd & 1)}] = x_; }}")
                self.fused.add(fd)
            elif fn == 0x24:
                self.flags.add("fcr")
                self.fused.add(fd)
                o.append(f"{{ s32 x_ = CVTW({d(fs)}, &fcr); d{fd & ~1}.w[{1 - (fd & 1)}] = x_; }}")
            elif fn == 0x20:
                self.last_double[fd] = False
                o.append(f"{{ f32 x_ = (f32){d(fs)}; {f(fd)} = x_; }}")
            elif fn >= 0x30:
                self.flags.add("cc")
                o.append(f"{{ f64 a = {d(fs)}, b = {d(ft)}; cc = {CONDS[fn & 15]}; }}")
            else:
                raise Unsupported(f"double operation {fn:X} at {pc:X}")
        elif fmt == 20:
            if fn == 0x20:
                x = f"i{fs}" if fs in self.ints else (f"(s32)d{fs & ~1}.w[{1 - (fs & 1)}]" if self.double else f"(s32)F2B({f(fs)})")
                self.fused.add(fs)
                self.setf(fd, f"(f32){x}")
            elif fn == 0x21:
                self.last_double[fd] = True
                self.fused.add(fs)
                o.append(f"{{ s32 x_ = d{fs & ~1}.w[{1 - (fs & 1)}]; {d(fd)} = x_; }}")
            else:
                raise Unsupported(f"conversion {fn:X} at {pc:X}")
        else:
            raise Unsupported(f"FPU format {fmt} at {pc:X}")

    # -- driver ----------------------------------------------------------------
    def translate(self, start):
        self.flags, self.intregs, self.last_double, self.jt_loads = set(), set(), {}, {}
        order, _ = self.reach(start)
        for pc in order:                    # the load that each jump through a table belongs to
            if pc in self.tables and self.word(pc) & 0xFC1FFFFF == 8:
                q = pc - 4
                while self.word(q) >> 26 != 0x23 or self.word(q) >> 16 & 31 != self.word(pc) >> 21 & 31:
                    q -= 4
                    if pc - q > 64:
                        raise Unsupported(f"no load for the jump table at {pc:X}")
                self.jt_loads[q] = self.tables[pc][0]
        ws = [self.word(p) for p in order]
        ws += [self.word(p + 4) for p, w in zip(order, ws) if is_branch(w) or w >> 26 in (2, 3) or not w >> 26 and w & 63 in (8, 9)]
        self.wrote_v1 = {3} if self.returns_v1(start) else set()
        self.wrote_f0 = any(self.writes_f0(w) for w in ws)
        self.falls = {start}
        return self.function(start)

    def returns_v1(self, start):
        return "_ll_" in self.names[start] or "_ull_" in self.names[start]

    @staticmethod
    def writes_f0(w):
        op, fmt = w >> 26, w >> 21 & 31
        if op in (0x31, 0x35):
            return not w >> 16 & 31
        if op == 0x11:
            if fmt in (4, 5):
                return not w >> 11 & 31
            return fmt >= 16 and not w >> 6 & 31 and w & 0x3F < 0x30
        return False

    # -- which registers are read before they are written ------------------------
    def live(self, start, regs, fregs=()):
        """Registers out of regs / fregs whose value at start may be used."""
        found, seen, work = set(), set(), [(start, frozenset(regs), frozenset(100 + f for f in fregs))]
        while work:
            pc, left, fleft = work.pop()
            left = left | fleft
            while left and (pc, left) not in seen:
                seen.add((pc, left))
                w = self.word(pc)
                pcs, stop, nxt = [pc], False, []
                ctl = is_branch(w) or w >> 26 in (2, 3) or not w >> 26 and w & 63 in (8, 9)
                if ctl:
                    pcs.append(pc + 4)
                for q in pcs:
                    rd, wr = uses(self.word(q))
                    if q == pc and pc == start and False:
                        pass
                    if self.word(q) >> 26 in (0x2B, 0x3F, 0x39, 0x3D) and self.word(q) >> 21 & 31 == 29:
                        rd = {29}               # a register saved on the stack
                    found |= rd & left
                    left -= rd | wr
                if ctl:
                    op, fn = w >> 26, w & 63
                    call = op == 3 or op == 0 and fn == 9 or op == 1 and w >> 16 & 16
                    if call:
                        left -= frozenset(range(1, 16)) | {24, 25} | frozenset(range(100, 120))
                        pc += 8
                        continue
                    if op == 2 or op == 0:
                        if pc in self.tables:
                            work += [(t, left, frozenset()) for t in self.tables[pc][1]]
                        elif op == 2 and self.target(pc, w) not in self.entries:
                            work.append((self.target(pc, w), left, frozenset()))
                        break
                    work.append((pc + 4 + 4 * s16(w), left, frozenset()))
                    if op in (4, 0x14) and w >> 21 & 31 == w >> 16 & 31 or op == 1 and w >> 16 & 31 == 1 and not w >> 21 & 31:
                        break
                    pc += 8
                else:
                    pc += 4
        return found


def uses(w):
    """(registers read, registers written); FPU registers count from 100"""
    op, rs, rt, rd, sa, fn = w >> 26, w >> 21 & 31, w >> 16 & 31, w >> 11 & 31, w >> 6 & 31, w & 0x3F
    if w == 0:
        return set(), set()
    if op == 0:
        if fn == 8:
            return {rs}, set()
        if fn == 9:
            return {rs}, {rd}
        if fn < 4 or 0x38 <= fn:
            return {rt}, {rd}
        if fn in (0x10, 0x12):
            return set(), {rd}
        if fn in (0x11, 0x13):
            return {rs}, set()
        if 0x18 <= fn < 0x20:
            return {rs, rt}, set()
        if fn in (0xD, 0xF):
            return set(), set()
        return {rs, rt}, {rd}
    if op == 1:
        return {rs}, set()
    if op in (2, 3):
        return set(), set()
    if op in (4, 5, 0x14, 0x15):
        return {rs, rt}, set()
    if op in (6, 7, 0x16, 0x17):
        return {rs}, set()
    if op == 15:
        return set(), {rt}
    if 8 <= op < 15 or op in (0x18, 0x19):
        return {rs}, {rt}
    if op in (0x1A, 0x1B, 0x22, 0x26):
        return {rs, rt}, {rt}
    if op in (0x31, 0x35):
        return {rs}, {100 + rt}
    if op in (0x39, 0x3D):
        return {rs, 100 + rt}, set()
    if op in (0x20, 0x21, 0x23, 0x24, 0x25, 0x27, 0x37):
        return {rs}, {rt}
    if op >= 0x28:
        return {rs, rt}, set()
    if op == 0x11:
        if rs in (0, 1):
            return {100 + rd}, {rt}
        if rs == 2:
            return set(), {rt}
        if rs in (4, 5):
            return {rt}, {100 + rd}
        if rs in (6, 8):
            return set(), set()
        if fn >= 0x30:
            return {100 + rd, 100 + rt}, set()
        if fn < 4:
            return {100 + rd, 100 + rt}, {100 + sa}
        return {100 + rd}, {100 + sa}
    return set(), set()
