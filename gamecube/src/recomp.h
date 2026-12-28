/* Shared by the translated code (build/gamecube/c) and the hand-written replacements in src/. */
#ifndef RECOMP_H
#define RECOMP_H
#include <gctypes.h>
#include <math.h>

/* Where the 8 MB of the Nintendo 64 lie. Game addresses are plain addresses of the GameCube.
   "Physical" addresses of the game (address & 0x1FFFFFFF) are 0x00800000-0x01000000: K0() makes them usable. */
#ifndef N64_RAM
#define N64_RAM 0x80800000u
#endif
#define N64_RAM_END (N64_RAM + 0x800000u)
#define N64(a) ((a) + (N64_RAM - 0x80000000u)) /* address in the Nintendo 64 ROM -> address here */
#define K0(p) (((u32)(p) & 0x1FFFFFFFu) | 0x80000000u)

/* f0 and v1 at the end of a function. They are never saved by the game's code, and every thread has its own. */
register f64 RET_F0 __asm__("fr31");
register u32 RET_V1 __asm__("r14");

/* Every function of the game: arguments in the MIPS registers, further ones at sp + 16, result v0. */
#define F(name) u32 name(u32 a0, u32 a1, u32 a2, u32 a3, u32 sp, f64 F12, f64 F14)
#define FW(name) u32 name(u32 A0, u32 A1, u32 A2, u32 A3, u32 SP, f64 F12, f64 F14)
typedef F(GameFunc);
/* A function pointer of the game: the first word at the address is the translated function. */
#define CALL(a) (*(GameFunc **)(a))
#define ARG(n) L32(sp + 4 * (n)) /* argument n, counted from 0, for n >= 4 */

typedef u8 __attribute__((may_alias)) m8;
typedef u16 __attribute__((may_alias)) m16;
typedef u32 __attribute__((may_alias)) m32;
typedef u64 __attribute__((may_alias)) m64;
typedef f32 __attribute__((may_alias)) mf32;
typedef f64 __attribute__((may_alias)) mf64;
#define L8(a) (*(m8 *)(u32)(a))
#define L8S(a) ((u32)(s32)(s8)L8(a))
#define L16(a) (*(m16 *)(u32)(a))
#define L16S(a) ((u32)(s32)(s16)L16(a))
#define L32(a) (*(m32 *)(u32)(a))
#define L64(a) ((s64)(((u64)L32(a) << 32) | L32((a) + 4)))
#define LF(a) (*(mf32 *)(u32)(a))
#define LD(a) (*(mf64 *)(u32)(a))
#define S8(a, v) (*(m8 *)(u32)(a) = (v))
#define S16(a, v) (*(m16 *)(u32)(a) = (v))
#define S32(a, v) (*(m32 *)(u32)(a) = (v))
#define S64(a, v) do { u32 a_ = (a); u64 v_ = (v); S32(a_, (u32)(v_ >> 32)); S32(a_ + 4, (u32)v_); } while (0)
#define SF(a, v) (*(mf32 *)(u32)(a) = (v))
#define SD(a, v) (*(mf64 *)(u32)(a) = (v))

static inline u32 F2B(f32 f) { union { f32 f; u32 u; } x = { f }; return x.u; }
static inline f32 B2F(u32 u) { union { u32 u; f32 f; } x = { u }; return x.f; }

/* -- the rest of the instruction set, for the translated code ------------------------------ */
typedef union { f64 d; f32 f[2]; u32 w[2]; } FPR; /* a pair of float registers: f[1] is the even one */
/* A float argument is passed as a double, so a double argument looks the same: f2.d if the callee wants a
   double, f2.f[1] if it wants a float. The translator does not know which; callers set both kinds as "double". */
#define SETARG(r, v) ((r).d = (v))
#define GETRET(r) ((r).d = RET_F0)
#define SETRET(r) (RET_F0 = (r).d)

/* unaligned access: the left part of the word from address a on, the right part up to a */
static inline u32 LWL(u32 a, u32 r) { u32 n = (a & 3) * 8, w = L32(a & ~3u); return n ? (w << n) | (r & ((1u << n) - 1)) : w; }
static inline u32 LWR(u32 a, u32 r) { u32 n = 24 - (a & 3) * 8, w = L32(a & ~3u); return n ? (w >> n) | (r & ~(0xFFFFFFFFu >> n)) : w; }
static inline void SWL(u32 a, u32 r) { u32 n = (a & 3) * 8, p = a & ~3u; S32(p, n ? (r >> n) | (L32(p) & ~(0xFFFFFFFFu >> n)) : r); }
static inline void SWR(u32 a, u32 r) { u32 n = 24 - (a & 3) * 8, p = a & ~3u; S32(p, n ? (r << n) | (L32(p) & ((1u << n) - 1)) : r); }
static inline s64 LDL(u32 a, s64 r) { u32 n = (a & 7) * 8; u64 w = L64(a & ~7u); return n ? (w << n) | (r & ((1ull << n) - 1)) : w; }
static inline s64 LDR(u32 a, s64 r) { u32 n = 56 - (a & 7) * 8; u64 w = L64(a & ~7u); return n ? (w >> n) | (r & ~(~0ull >> n)) : w; }
static inline void SDL(u32 a, s64 r) { u32 n = (a & 7) * 8, p = a & ~7u; S64(p, n ? ((u64)r >> n) | (L64(p) & ~(~0ull >> n)) : (u64)r); }
static inline void SDR(u32 a, s64 r) { u32 n = 56 - (a & 7) * 8, p = a & ~7u; S64(p, n ? ((u64)r << n) | (L64(p) & ((1ull << n) - 1)) : (u64)r); }

/* Division by zero gives any value, as on the MIPS, and nothing the compiler could draw conclusions from. */
static inline s32 DIVS(s32 a, s32 b) { s32 q; __asm__("divw %0,%1,%2" : "=r"(q) : "r"(a), "r"(b)); return q; }
static inline u32 DIVU(u32 a, u32 b) { u32 q; __asm__("divwu %0,%1,%2" : "=r"(q) : "r"(a), "r"(b)); return q; }
static inline s64 MULHU(u64 a, u64 b) {
    u64 al = (u32)a, ah = a >> 32, bl = (u32)b, bh = b >> 32, m = ah * bl + (al * bl >> 32), n = al * bh + (u32)m;
    return ah * bh + (m >> 32) + (n >> 32);
}
static inline s64 MULHS(s64 a, s64 b) { return MULHU(a, b) - (a < 0 ? b : 0) - (b < 0 ? a : 0); }

/* The processor has no square root, only an estimate of 1/sqrt(x) (5 bits): three Newton steps in double precision. */
static inline f32 SQRTF(f32 x) {
    if (!(x > 0)) return x == 0 ? x : __builtin_nanf("");
    f64 d = x, e;
    __asm__("frsqrte %0,%1" : "=f"(e) : "f"(d));
    e = 0.5 * e * (3.0 - d * e * e);
    e = 0.5 * e * (3.0 - d * e * e);
    e = 0.5 * e * (3.0 - d * e * e);
    e = 0.5 * e * (3.0 - d * e * e);
    return (f32)(d * e);
}
static inline s32 TRUNCD(f64 x) { union { f64 d; s32 w[2]; } u; __asm__("fctiwz %0,%1" : "=f"(u.d) : "f"(x)); return u.w[1]; }
static inline s32 FLOORW(f64 x) { s32 i = TRUNCD(x); return i > x ? i - 1 : i; }
static inline s32 CEILW(f64 x) { s32 i = TRUNCD(x); return i < x ? i + 1 : i; }
static inline s32 ROUNDW(f64 x) { union { f64 d; s32 w[2]; } u; __asm__("fctiw %0,%1" : "=f"(u.d) : "f"(x)); return u.w[1]; }
/* cvt.w with the rounding mode of the status register. Out of range it sets the flag for "invalid", which is
   how the compiler of the game converted to unsigned numbers. */
static inline s32 CVTW(f64 x, u32 *fcr) {
    if (!(x >= -2147483648.0 && x < 2147483648.0)) { *fcr |= 0x10040; return 0x7FFFFFFF; }
    switch (*fcr & 3) { case 0: return ROUNDW(x); case 1: return TRUNCD(x); case 2: return CEILW(x); default: return FLOORW(x); }
}
extern void game_break(void);
#define BREAK() game_break()
#endif
