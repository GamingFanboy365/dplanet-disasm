/* The sound program of the RSP in C: runs the command lists of the game's audio library.
   Results are the same as those of the original program, bit by bit.
   Its 4 KB of work memory are kept as an array with the same layout, because commands use
   one another's leftovers there. Both machines are big-endian, so samples need no conversion.

   The busy commands use floats and still give exact results. While a list runs, the processor rounds towards
   minus infinity. A multiply-add is rounded once, and rounding down never passes a whole number, so adding
   MAGIC (it leaves no bits for a fraction) then gives the exact floor. Storing with GQR6 limits to 16 bits. */
#include "audio.h"
#include <ogc/lwp_watchdog.h>
#include <string.h>

#ifndef AUDIO_RAM_LOW
#define AUDIO_RAM_LOW N64_RAM
#endif

#define SAMPLES 184 /* every command works on this many samples */
#define BUF 0x500   /* sample buffers start here; addresses in commands count from here */
#define DRY_L 0x9E0
#define DRY_R 0xB50
#define WET_L 0xCC0
#define WET_R 0xE30
#define BOOK 0x400  /* predictors for ADPCM and the filter */
#define SCRATCH 0xFA0
#define SPEECH_STATE 0xFF4
#define LOOP_STATE 0xFFC

/* Offsets in the data of the sound program. The game brings them along, see audio_task. */
#define RESAMPLE_TABLE 0x0C0
#define SPEECH_TABLE 0x2C0

typedef s16 __attribute__((may_alias)) m16s;

/* Twice the size it had: a bad command must not write into something else. */
static u8 dmem[0x2000] __attribute__((aligned(32)));
static u32 ucode_data = N64(0x800A2E00);

#define DM16(a) ((m16s *)(dmem + (a)))
#define DM32(a) (*(m32 *)(dmem + (a)))

static inline s32 sat16(s32 x)
{
    if ((u32)(x + 0x8000) > 0xFFFF) x = x < 0 ? -0x8000 : 0x7FFF;
    return x;
}

#define MAGIC 12582912.0f   /* 1.5 * 2^23 */
static const f32 numbers[4] __attribute__((aligned(8))) = {0.5f, 1 / 32768.0f, MAGIC, 0};

/* GQR6: 16 bits with sign. GQR7: the same, loads divide by 2048. Nobody else uses the two. Interrupts and
   other threads do not disturb this: the kernel keeps the registers, and the rounding belongs to the thread. */
static inline void float_mode(void)
{
    __asm__ volatile("mtspr 918,%0\n mtspr 919,%1\n isync\n mtfsb1 30\n mtfsb1 31" :: "r"(0x00070007), "r"(0x0B070007));
}
static inline void float_mode_end(void) { __asm__ volatile("mtfsb0 30\n mtfsb0 31"); }

/* one sample to a float register and back */
#define LOAD(r, p, i) __asm__("psq_l %0,%1(%2),1,6" : "=f"(r) : "n"(2 * (i)), "b"(p), "m"((p)[i]))
#define LOAD_2048(r, p, i) __asm__("psq_l %0,%1(%2),1,7" : "=f"(r) : "n"(2 * (i)), "b"(p), "m"((p)[i]))
#define STORE_FLOOR(p, i, v) do { \
    f32 t_; \
    __asm__("fadds %0,%2,%3\n fsubs %0,%0,%3\n psq_st %0,%4(%5),1,6" \
            : "=&f"(t_), "=m"((p)[i]) : "f"((f64)(v)), "f"(magic), "n"(2 * (i)), "b"(p)); \
} while (0)
#define FMA __builtin_fma

/* Product of two fractions, rounded. */
static inline s32 mulr(s32 a, s32 b) { return (a * b + 0x4000) >> 15; }

/* The RSP's DMA moves multiples of 8 bytes. */
static inline int dma_range(u32 *ram, u32 *mem, u32 *n)
{
    *ram = K0(*ram & 0xFFFFF8);
    *mem &= 0xFF8;
    *n = (*n + 7) & ~7;
    if (*mem + *n > 0x1000) *n = 0x1000 - *mem;
    return *ram >= AUDIO_RAM_LOW && *ram + *n <= N64_RAM_END;
}

static inline void copy8(u32 to, u32 from, u32 n)
{
    mf64 *d = (mf64 *)to;
    const mf64 *s = (const mf64 *)from;
    for (; n >= 32; n -= 32, d += 4, s += 4) {
        __asm__ volatile("dcbt 0,%0" :: "r"(s + 8));
        f64 a = s[0], b = s[1], c = s[2], e = s[3];
        d[0] = a;
        d[1] = b;
        d[2] = c;
        d[3] = e;
    }
    for (; n; n -= 8) *d++ = *s++;
}

static void dma_read(u32 mem, u32 ram, u32 n)
{
    if (dma_range(&ram, &mem, &n)) copy8((u32)dmem + mem, ram, n);
    else memset(dmem + mem, 0, n);
}

static void dma_write(u32 mem, u32 ram, u32 n)
{
    if (!dma_range(&ram, &mem, &n)) return;
    u32 from = (u32)dmem + mem, head = -ram & 31;
    if (n >= head + 32) {
        copy8(ram, from, head);
        ram += head;
        from += head;
        n -= head;
        /* whole cache lines need not be read before they are written */
        for (; n >= 32; ram += 32, from += 32, n -= 32) {
            __asm__ volatile("dcbz 0,%0" :: "r"(ram) : "memory");
            copy8(ram, from, 32);
        }
    }
    copy8(ram, from, n);
}

/* Opcode 0: a loudness of 16.16 bits for one buffer. */
static void cmd_gain(u32 w0, u32 w1)
{
    m16s *p = DM16((w0 + BUF) & 0xFFF);
    s32 whole = (s16)w1, part = w1 >> 16;
    for (int i = 0; i < SAMPLES; i++) p[i] = (sat16(p[i] * whole) * part) >> 16;
}

/* Opcode 1: ADPCM, 9 bytes for 16 samples. The first 32 bytes of the output are the samples before it.
   All sums are whole numbers of less than 53 bits, so doubles hold them exactly. */
static f32 nibbles[13][16];         /* value of 4 bits for each shift */

static void cmd_adpcm(u32 w0, u32 w1)
{
    const u8 *in = dmem + BUF + (w1 >> 12 & 15);
    u32 at = BUF + (w1 & 0xFFF), state = w0 & 0xFFFFFF;
    s32 left = w1 >> 16 & 0xFFF;
    m16s *out = DM16(at);
    const f32 magic = MAGIC;
    if (w1 >> 28 & 1) memset(out, 0, 32);
    else dma_read(at, w1 >> 28 & 2 ? DM32(LOOP_STATE) : state, 32);
    f64 l1, l2;
    LOAD(l1, out, 14);
    LOAD(l2, out, 15);
    out += 16;
    for (; left > 0; left -= 32) {
        s32 head = *in++, shift = 12 - (head >> 4);
        const m16s *b1 = DM16(BOOK + (head & 15) * 32), *b2 = b1 + 8;
        const f32 *value = nibbles[shift < 0 ? 0 : shift];
        f64 a0, a1, a2, a3, a4, a5, a6, a7, b0, b1_, b2_, b3, b4, b5, b6, b7;
        LOAD_2048(a0, b1, 0); LOAD_2048(a1, b1, 1); LOAD_2048(a2, b1, 2); LOAD_2048(a3, b1, 3);
        LOAD_2048(a4, b1, 4); LOAD_2048(a5, b1, 5); LOAD_2048(a6, b1, 6); LOAD_2048(a7, b1, 7);
        LOAD_2048(b0, b2, 0); LOAD_2048(b1_, b2, 1); LOAD_2048(b2_, b2, 2); LOAD_2048(b3, b2, 3);
        LOAD_2048(b4, b2, 4); LOAD_2048(b5, b2, 5); LOAD_2048(b6, b2, 6); LOAD_2048(b7, b2, 7);
        for (int half = 0; half < 2; half++, out += 8, in += 4) {
            u32 bits = L32(in);
            f64 s0 = a0 * l1, s1 = a1 * l1, s2 = a2 * l1, s3 = a3 * l1, s4 = a4 * l1, s5 = a5 * l1, s6 = a6 * l1, s7 = a7 * l1;
            s0 = FMA(b0, l2, s0); s1 = FMA(b1_, l2, s1); s2 = FMA(b2_, l2, s2); s3 = FMA(b3, l2, s3);
            s4 = FMA(b4, l2, s4); s5 = FMA(b5, l2, s5); s6 = FMA(b6, l2, s6); s7 = FMA(b7, l2, s7);
            if (bits) { /* silence is common */
#define NIBBLE(n) value[bits >> (28 - 4 * (n)) & 15]
                f64 e = NIBBLE(0);
                s0 += e; s1 = FMA(b0, e, s1); s2 = FMA(b1_, e, s2); s3 = FMA(b2_, e, s3);
                s4 = FMA(b3, e, s4); s5 = FMA(b4, e, s5); s6 = FMA(b5, e, s6); s7 = FMA(b6, e, s7);
                e = NIBBLE(1);
                s1 += e; s2 = FMA(b0, e, s2); s3 = FMA(b1_, e, s3); s4 = FMA(b2_, e, s4);
                s5 = FMA(b3, e, s5); s6 = FMA(b4, e, s6); s7 = FMA(b5, e, s7);
                e = NIBBLE(2);
                s2 += e; s3 = FMA(b0, e, s3); s4 = FMA(b1_, e, s4); s5 = FMA(b2_, e, s5); s6 = FMA(b3, e, s6); s7 = FMA(b4, e, s7);
                e = NIBBLE(3);
                s3 += e; s4 = FMA(b0, e, s4); s5 = FMA(b1_, e, s5); s6 = FMA(b2_, e, s6); s7 = FMA(b3, e, s7);
                e = NIBBLE(4);
                s4 += e; s5 = FMA(b0, e, s5); s6 = FMA(b1_, e, s6); s7 = FMA(b2_, e, s7);
                e = NIBBLE(5);
                s5 += e; s6 = FMA(b0, e, s6); s7 = FMA(b1_, e, s7);
                e = NIBBLE(6);
                s6 += e; s7 = FMA(b0, e, s7);
                s7 += NIBBLE(7);
            }
            STORE_FLOOR(out, 0, s0); STORE_FLOOR(out, 1, s1); STORE_FLOOR(out, 2, s2); STORE_FLOOR(out, 3, s3);
            STORE_FLOOR(out, 4, s4); STORE_FLOOR(out, 5, s5); STORE_FLOOR(out, 6, s6); STORE_FLOOR(out, 7, s7);
            LOAD(l1, out, 6); /* again, now limited */
            LOAD(l2, out, 7);
        }
    }
    dma_write((u32)(out - 16) - (u32)dmem, state, 32);
}

/* Opcode 2 */
static void cmd_clear(u32 w0, u32 w1)
{
    memset(dmem + (((w0 & 0xFFFF) + BUF) & 0xFFF), 0, w1 & 0xFFF ? ((w1 & 0xFFF) + 15) & ~15 : 16);
}

/* Volume of 8 samples. It moves by the rate each 8 samples and stops at the target. */
static void ramp(m16s *hi, m16s *lo, u32 rate, s32 target)
{
    for (int i = 0; i < 8; i++) {
        s32 v = (hi[i] << 16 | (u16)lo[i]) + rate, h = v >> 16;
        /* the limit of the sum: 16 bits */
        if ((s32)rate >= 0) { if (v < 0 && hi[i] >= 0) h = 0x7FFF; if (h > target) h = target; }
        else { if (v >= 0 && hi[i] < 0) h = -0x8000; if (h < target) h = target; }
        hi[i] = h;
        lo[i] = v;
    }
}

/* The same without the limit of the sum, for volumes that cannot reach it. Returns 0 if all are at the target. */
static inline int ramp_fast(m16s *hi, s32 *v, u32 rate, s32 target)
{
    s32 moving = 0;
    if ((s32)rate >= 0)
        for (int i = 0; i < 8; i++) {
            s32 x = v[i] + rate, h = x >> 16;
            if (h > target) { h = target; x = h << 16 | (x & 0xFFFF); }
            v[i] = x;
            hi[i] = h;
            moving |= h ^ target;
        }
    else
        for (int i = 0; i < 8; i++) {
            s32 x = v[i] + rate, h = x >> 16;
            if (h < target) { h = target; x = h << 16 | (x & 0xFFFF); }
            v[i] = x;
            hi[i] = h;
            moving |= h ^ target;
        }
    return moving;
}

/* Start of a ramp: the 8 samples go from vol to vol + rate. */
static void ramp_start(m16s *hi, m16s *lo, s32 vol, u32 rate, s32 target)
{
    for (int i = 0; i < 8; i++) {
        u32 part = i == 7 ? 0xFFFF : 0x2000 * (i + 1);
        s64 v = ((s64)vol << 16) + (s64)((s32)rate >> 16) * part + (part * (rate & 0xFFFF) >> 16);
        s32 h = v >> 16;
        lo[i] = h < -0x8000 ? 0 : h > 0x7FFF ? -1 : (s32)v;
        h = sat16(h);
        if ((s32)rate >= 0) { if (h > target) h = target; }
        else if (h < target) h = target;
        hi[i] = h;
    }
}

/* out = (out * 0x7FFF + in * gain) / 0x8000, rounded. In floats:
   out + floor(in * gain + (half - out / 0x8000)). n: a multiple of 4. flip: use the bits of "in" turned over. */
static void mix(m16s *out, const m16s *in, s32 gain, s32 flip, int n)
{
    f32 g = gain * (1 / 32768.0f), half = 0.5f;
    if (flip) { /* ~x = -x - 1 */
        half -= g;
        g = -g;
    }
    f32 pair[4] __attribute__((aligned(8))) = {g, half, 1 / 32768.0f, MAGIC};
    u32 loops = n / 4;
    out -= 2;
    in -= 2;
    m16s *to = out;
    __asm__ volatile(
        "mtctr %3\n psq_l 4,0(%4),0,0\n psq_l 6,8(%4),0,0\n ps_merge11 5,4,4\n ps_merge00 4,4,4\n"
        "ps_merge11 7,6,6\n ps_merge00 6,6,6\n"
        "1: psq_l 0,4(%0),0,6\n psq_l 1,4(%2),0,6\n psq_lu 2,8(%0),0,6\n psq_lu 3,8(%2),0,6\n"
        "ps_nmsub 8,0,6,5\n ps_nmsub 9,2,6,5\n ps_add 0,0,7\n ps_add 2,2,7\n"
        "ps_madd 8,1,4,8\n ps_madd 9,3,4,9\n ps_add 8,8,0\n ps_add 9,9,2\n"
        "ps_sub 8,8,7\n ps_sub 9,9,7\n psq_st 8,4(%1),0,6\n psq_stu 9,8(%1),0,6\n bdnz 1b"
        : "+b"(out), "+b"(to), "+b"(in) : "r"(loops), "b"(pair)
        : "ctr", "fr0", "fr1", "fr2", "fr3", "fr4", "fr5", "fr6", "fr7", "fr8", "fr9", "memory");
}

/* The same for 8 samples to a dry and a wet output, each sample with a volume of its own. */
static void mix_ramp(m16s *dry, m16s *wet, const m16s *in, const m16s *vol, const f32 *par)
{
    /* fr4 dry gain, fr5 wet gain, fr6 1 or -1 / 32768, fr7 0 or -1 / 32768, fr10 half, fr11 1 / 32768, fr12 magic */
    __asm__ volatile(
        "li 0,4\n mtctr 0\n psq_l 4,0(%4),1,0\n psq_l 5,4(%4),1,0\n psq_l 6,8(%4),1,0\n psq_l 7,12(%4),1,0\n"
        "psq_l 10,0(%5),1,0\n psq_l 11,4(%5),1,0\n psq_l 12,8(%5),1,0\n"
        "ps_merge00 4,4,4\n ps_merge00 5,5,5\n ps_merge00 6,6,6\n ps_merge00 7,7,7\n"
        "ps_merge00 10,10,10\n ps_merge00 11,11,11\n ps_merge00 12,12,12\n"
        "1: psq_lu 0,4(%2),0,6\n psq_lu 1,4(%3),0,6\n psq_lu 2,4(%0),0,6\n psq_lu 3,4(%1),0,6\n"
        "ps_madd 0,0,6,7\n ps_madd 8,1,4,10\n ps_madd 9,1,5,10\n"
        "ps_nmsub 1,2,11,10\n ps_nmsub 13,3,11,10\n ps_add 8,8,12\n ps_add 9,9,12\n"
        "ps_add 2,2,12\n ps_add 3,3,12\n ps_sub 8,8,12\n ps_sub 9,9,12\n"
        "ps_madd 8,0,8,1\n ps_madd 9,0,9,13\n ps_add 8,8,2\n ps_add 9,9,3\n"
        "ps_sub 8,8,12\n ps_sub 9,9,12\n psq_st 8,0(%0),0,6\n psq_st 9,0(%1),0,6\n bdnz 1b"
        : "+b"(dry), "+b"(wet), "+b"(in), "+b"(vol) : "b"(par), "b"(numbers)
        : "r0", "ctr", "fr0", "fr1", "fr2", "fr3", "fr4", "fr5", "fr6", "fr7", "fr8", "fr9", "fr10", "fr11", "fr12", "fr13", "memory");
}

/* One side of opcode 3 */
static void env_side(m16s *d, m16s *w, m16s *hi, m16s *lo, u32 rate, s32 target, s32 dry, s32 wet, s32 flip, int started)
{
    const m16s *in = DM16(BUF);
    f32 par[4] __attribute__((aligned(8))) = {dry * (1 / 32768.0f), wet * (1 / 32768.0f), flip ? -1 / 32768.0f : 1 / 32768.0f, flip ? -1 / 32768.0f : 0};
    s32 v[8];
    for (int k = 0; k < 8; k++) v[k] = hi[k] << 16 | (u16)lo[k];
    /* far from the ends of 16 bits: then a sum needs no limit */
    int fast = (s32)rate < 0x10000000 && (s32)rate > -0x10000000 && target >= 0 && target < 0x6000;
    for (int k = 0; k < 8; k++) fast &= (u32)v[k] < 0x60000000;
    for (int i = 0; i < SAMPLES; i += 8) {
        int moving = 0;
        if (i || !started) {
            if (fast) moving = ramp_fast(hi, v, rate, target);
            else ramp(hi, lo, rate, target);
        }
        if (!fast || !(i || !started))
            for (int k = 0; k < 8; k++) moving |= hi[k] ^ target;
        if (!moving) {
            /* a volume that has reached its target stays there; only the fraction goes on */
            for (int k = 0; k < 8; k++) lo[k] = (fast ? v[k] : lo[k]) + (SAMPLES - 8 - i) / 8 * rate;
            mix(d + i, in + i, sat16(mulr(target, dry)), flip, SAMPLES - i);
            mix(w + i, in + i, sat16(mulr(target, wet)), flip, SAMPLES - i);
            return;
        }
        mix_ramp(d + i - 2, w + i - 2, in + i - 2, hi - 2, par);
    }
    if (fast)
        for (int k = 0; k < 8; k++) lo[k] = v[k];
}

/* Opcode 3: adds a voice to the two dry and the two wet (echo) buffers with moving volume. */
static void cmd_envmix(u32 w0, u32 w1)
{
    m16s *s = DM16(SCRATCH), *hl = s, *ll = s + 8, *hr = s + 16, *lr = s + 24, *par = s + 32;
    int start = w0 >> 16 & 1;
    if (!start) dma_read(SCRATCH, w1, 0x50);
    s32 tl = par[0], tr = par[3], dry = par[6], wet = par[7];
    u32 rl = DM32(SCRATCH + 0x42), rr = DM32(SCRATCH + 0x48);
    if (start) {
        ramp_start(hl, ll, s[40], rl, tl);
        ramp_start(hr, lr, (s16)w0, rr, tr);
    }
    /* the lowest bit of a gain turns the wave of one side over, for surround sound */
    env_side(DM16(DRY_L), DM16(WET_L), hl, ll, rl, tl, dry, wet, dry & 1, start);
    env_side(DM16(DRY_R), DM16(WET_R), hr, lr, rr, tr, dry, wet, wet & 1, start);
    dma_write(SCRATCH, w1, 0x50);
}

/* Opcode 5: changes the pitch, with 4 weights per sample in 64 steps. */
static f32 weights[64][4] __attribute__((aligned(32)));
static f32 plain[2 * SAMPLES + 10] __attribute__((aligned(32)));

static void cmd_resample(u32 w0, u32 w1)
{
    u32 step = (w1 >> 14 & 0xFFFF) * 2, at = BUF - 8 + (w1 >> 2 & 0xFFE);
    m16s *out = DM16(w1 & 3 ? 0x670 : BUF);
    m32 *s = (m32 *)(dmem + SCRATCH), *before = (m32 *)(dmem + at);
    u32 pos = 0;
    if (w1 >> 30) before[0] = before[1] = 0;
    else {
        dma_read(SCRATCH, w0, 16);
        before[0] = s[0];
        before[1] = s[1];
        pos = *(m16 *)(s + 2);
    }
    /* the input as floats, from an address that is a multiple of 4. The end of the output may lie on its start. */
    const m16s *from = (const m16s *)(((u32)before & ~3) - 8);
    u32 to = (u32)plain - 8;
    u32 loops = (((pos + (SAMPLES - 1) * step) >> 16) + 5 + 3) / 4;
    __asm__ volatile(
        "mtctr %2\n 1: psq_lu 0,8(%0),0,6\n psq_l 1,4(%0),0,6\n psq_stu 0,8(%1),0,0\n psq_stu 1,8(%1),0,0\n bdnz 1b"
        : "+b"(from), "+b"(to) : "r"(loops) : "ctr", "fr0", "fr1", "memory");

    u32 a, b;
    m16s *o = out - 1;
    __asm__ volatile(
        "mtctr %4\n psq_l 6,0(%8),1,0\n psq_l 7,8(%8),1,0\n ps_merge00 6,6,6\n ps_merge00 7,7,7\n"
        "1: rlwinm %2,%0,18,14,29\n rlwinm %3,%0,26,22,27\n add %2,%2,%5\n add %3,%3,%6\n"
        "psq_l 0,0(%2),0,0\n psq_l 1,0(%3),0,0\n psq_l 2,8(%2),0,0\n psq_l 3,8(%3),0,0\n"
        "ps_madd 0,0,1,6\n add %0,%0,%7\n ps_madd 2,2,3,6\n ps_add 0,0,7\n ps_sub 2,2,7\n"
        "ps_add 0,0,2\n ps_sum0 0,0,0,0\n psq_stu 0,2(%1),1,6\n bdnz 1b"
        : "+r"(pos), "+b"(o), "=&b"(a), "=&b"(b)
        : "r"(SAMPLES), "b"((u32)plain + ((u32)before & 2) * 2), "b"(weights), "r"(step), "b"(numbers)
        : "ctr", "fr0", "fr1", "fr2", "fr3", "fr6", "fr7", "memory");

    before = (m32 *)((m16s *)before + (pos >> 16));
    s[0] = before[0];
    s[1] = before[1];
    *(m16 *)(s + 2) = pos;
    dma_write(SCRATCH, w0, 16);
}

/* Opcode 9: volume, targets, rates and gains for the next opcode 3. */
static void cmd_setvol(u32 w0, u32 w1)
{
    m16s *s = DM16(SCRATCH);
    if (w0 >> 16 & 4) {
        if (w0 >> 16 & 2) {
            s[40] = w0;
            s[38] = w1 >> 16;
            s[39] = w1;
        }
        s[35] = w0;
        s[36] = w1 >> 16;
        s[37] = w1;
    }
    s[32] = w0;
    s[33] = w1 >> 16;
    s[34] = w1;
}

/* Opcode 10. Blocks of 16 bytes, each read before it is written. */
static void cmd_move(u32 w0, u32 w1)
{
    u32 from = (u32)dmem + (((w0 & 0xFFFF) + BUF) & 0xFFF), to = (u32)dmem + (((w1 >> 16) + BUF) & 0xFFF);
    s32 n = w1 & 0xFFF;
    do {
        u32 a = L32(from), b = L32(from + 4), c = L32(from + 8), d = L32(from + 12);
        S32(to, a);
        S32(to + 4, b);
        S32(to + 8, c);
        S32(to + 12, d);
        from += 16;
        to += 16;
        n -= 16;
    } while (n > 0);
}

/* Opcode 12 */
static void cmd_mixer(u32 w0, u32 w1)
{
    mix(DM16((w1 + BUF) & 0xFFC), DM16(((w1 >> 16) + BUF) & 0xFFC), (s16)w0, 0, SAMPLES);
}

/* Opcode 13: left and right buffer to pairs of samples. */
static void cmd_interleave(void)
{
    const m16 *l = (m16 *)(dmem + DRY_L), *r = (m16 *)(dmem + DRY_R);
    m32 *out = (m32 *)(dmem + BUF);
    for (int i = 0; i < SAMPLES; i++) out[i] = l[i] << 16 | r[i];
}

static inline s32 twice(s32 x) { return sat16(x * 2); }

/* Opcode 14 with a filled first half of the table: resonant low-pass filter of a voice.
   y0 = b0 * (x0 + x2) + b1 * x1 + 2 * (a1 * y1 + a2 * y2) */
static void resonant_filter(u32 w0, u32 w1)
{
    m16s *p = DM16((w0 + BUF) & 0xFFF), *hist = DM16(SCRATCH);
    const m16s *t = DM16(BOOK);
    s32 b0 = t[0], b1 = t[1], a1 = t[8], a2 = t[9];
    s32 x1 = 0, x2 = 0, y1 = 0, y2 = 0;
    if (!(w0 >> 16 & 1)) {
        dma_read(SCRATCH, w1, 8);
        x2 = hist[0];
        x1 = hist[1];
        y2 = hist[2];
        y1 = hist[3];
    }
    for (int i = 0; i < SAMPLES; i++) {
        s32 x0 = p[i];
        s32 x = sat16(sat16(sat16(mulr(x0, b0)) + sat16(mulr(x1, b1))) + sat16(mulr(x2, b0)));
        s32 y0 = sat16(sat16(twice(mulr(y2, a2)) + x) + twice(mulr(y1, a1)));
        x2 = x1;
        x1 = x0;
        y2 = y1;
        y1 = y0;
        p[i] = y0;
    }
    hist[0] = x2;
    hist[1] = x1;
    hist[2] = y2;
    hist[3] = y1;
    dma_write(SCRATCH, w1, 8);
}

/* Opcode 14 for the echo: simple low-pass filter. The table holds the powers of its factor, so that 8 samples go at once. */
static void cmd_filter(u32 w0, u32 w1)
{
    if (DM32(BOOK)) {
        resonant_filter(w0, w1);
        return;
    }
    m16s *p = DM16(w1 >> 24 ? 0x670 : BUF), *power = DM16(BOOK + 16), *hist = DM16(SCRATCH);
    const f32 magic = MAGIC;
    const f64 part = 1 / 16384.0;
    s32 old[8];
    f64 c[8], f[8], gain = (s16)w0 * part, last;
    u32 scale = w0 << 2 & 0xFFFF;
    for (int i = 0; i < 8; i++) {
        old[i] = power[i];
        power[i] = old[i] * (s32)scale >> 16;
        c[i] = old[i] * part;
        f[i] = power[i] * part;
    }
    /* bit 14 of the gain means start, not the flag in bit 16: the original program shifts first */
    if (w0 >> 14 & 1) last = 0;
    else {
        dma_read(SCRATCH, w1, 8);
        last = hist[3];
    }
    const f64 f0 = f[0], f1 = f[1], f2 = f[2], f3 = f[3], f4 = f[4], f5 = f[5], f6 = f[6];
    const f64 c0 = c[0], c1 = c[1], c2 = c[2], c3 = c[3], c4 = c[4], c5 = c[5], c6 = c[6], c7 = c[7];
    for (int i = 0; i < SAMPLES; i += 8, p += 8) {
        f64 x, s0 = c0 * last, s1 = c1 * last, s2 = c2 * last, s3 = c3 * last, s4 = c4 * last, s5 = c5 * last, s6 = c6 * last, s7 = c7 * last;
        LOAD(x, p, 0);
        s0 = FMA(x, gain, s0); s1 = FMA(x, f0, s1); s2 = FMA(x, f1, s2); s3 = FMA(x, f2, s3);
        s4 = FMA(x, f3, s4); s5 = FMA(x, f4, s5); s6 = FMA(x, f5, s6); s7 = FMA(x, f6, s7);
        LOAD(x, p, 1);
        STORE_FLOOR(p, 0, s0);
        s1 = FMA(x, gain, s1); s2 = FMA(x, f0, s2); s3 = FMA(x, f1, s3); s4 = FMA(x, f2, s4);
        s5 = FMA(x, f3, s5); s6 = FMA(x, f4, s6); s7 = FMA(x, f5, s7);
        LOAD(x, p, 2);
        STORE_FLOOR(p, 1, s1);
        s2 = FMA(x, gain, s2); s3 = FMA(x, f0, s3); s4 = FMA(x, f1, s4); s5 = FMA(x, f2, s5); s6 = FMA(x, f3, s6); s7 = FMA(x, f4, s7);
        LOAD(x, p, 3);
        STORE_FLOOR(p, 2, s2);
        s3 = FMA(x, gain, s3); s4 = FMA(x, f0, s4); s5 = FMA(x, f1, s5); s6 = FMA(x, f2, s6); s7 = FMA(x, f3, s7);
        LOAD(x, p, 4);
        STORE_FLOOR(p, 3, s3);
        s4 = FMA(x, gain, s4); s5 = FMA(x, f0, s5); s6 = FMA(x, f1, s6); s7 = FMA(x, f2, s7);
        LOAD(x, p, 5);
        STORE_FLOOR(p, 4, s4);
        s5 = FMA(x, gain, s5); s6 = FMA(x, f0, s6); s7 = FMA(x, f1, s7);
        LOAD(x, p, 6);
        STORE_FLOOR(p, 5, s5);
        s6 = FMA(x, gain, s6); s7 = FMA(x, f0, s7);
        LOAD(x, p, 7);
        STORE_FLOOR(p, 6, s6);
        s7 = FMA(x, gain, s7);
        STORE_FLOOR(p, 7, s7);
        LOAD(last, p, 7); /* again, now limited */
    }
    dma_write((u32)(p - 4) - (u32)dmem, w1, 8);
}

/* ---- Opcode 7: the last step of the speech decoder (MPEG layer III): the filter bank that makes
   32 samples from 32 bands. The other steps are done by the game's own code before. ---- */

static inline s32 add(s32 a, s32 b) { return sat16(a + b); }
static inline s32 sub(s32 a, s32 b) { return sat16(a - b); }
static inline s32 frac(s32 a, u32 c) { return a * (s32)c >> 16; } /* c: 0 to 1 */
static inline s32 mul(s32 a, const m16 *c) { return sat16(a * (s16)c[0] + (a * (s32)c[1] >> 16)); } /* c: 16.16 */

/* Three rounds of sums and weighted differences of a cosine transform. */
static void cos_rounds(s32 *x, const m16 *t)
{
    static const u8 weight[3][8] = {{0, 2, 6, 4, 13, 11, 7, 9}, {1, 5, 12, 8}, {3, 10}};
    int round = 0;
    for (int half = 8; half > 1; half >>= 1, round++)
        for (int g = 0; g < 16; g += 2 * half)
            for (int i = g; i < g + half; i++) {
                s32 a = x[i], b = x[i + half];
                x[i] = add(a, b);
                x[i + half] = frac(sub(a, b), t[weight[round][i - g]]);
            }
}

/* One time slot: 32 bands to one column in each of the two ring buffers a and b (17 rows of 16). */
static void bands_to_rings(const m16s *in, m16s *a, m16s *b, const m16 *t)
{
    /* order in which the rounds above want the bands: each half is the mirror of the one before */
    static const u8 order[16] = {0, 1, 3, 2, 7, 6, 4, 5, 15, 14, 12, 13, 8, 9, 11, 10};
    const m16 *k = t + 32, *k1 = k + 2, *k2 = k + 4, *k3 = k + 6;
    s32 x[16], y[16];
    for (int i = 0; i < 16; i++) {
        int j = order[i];
        s32 lo = in[j], hi = in[31 - j], d = frac(sub(lo, hi), t[16 + j]);
        x[i] = add(lo, hi);
        y[i] = j < 11 ? add(d, d) : d; /* weights above 1 are stored as halves */
    }
#define A(row) a[(row) * 16]
#define B(row) b[(row) * 16]
    cos_rounds(x, t); /* even rows */
    {
        s32 p = frac(sub(x[0], x[1]), k[0]);
        A(0) = p;
        B(0) = sub(0, p);
        B(16) = sub(0, add(x[0], x[1]));
        s32 q = sub(0, add(x[2], x[3]));
        B(8) = q;
        A(8) = add(mul(sub(x[2], x[3]), k1), q);

        s32 r = sub(0, add(x[4], x[5])), v = sub(mul(sub(x[4], x[5]), k1), r), u = add(x[6], x[7]);
        B(12) = r;
        r = sub(0, r);
        u = add(u, u);
        A(12) = sub(mul(sub(x[6], x[7]), k2), v);
        B(4) = sub(r, u);
        A(4) = sub(v, u);

        s32 s8 = add(x[8], x[9]), d8 = mul(sub(x[8], x[9]), k1), t8 = add(s8, d8);
        s32 s10 = add(x[10], x[11]), d10 = add(mul(sub(x[10], x[11]), k2), t8);
        s32 s12 = add(x[12], x[13]), d12 = sub(mul(sub(x[12], x[13]), k2), t8);
        s32 s14 = add(x[14], x[15]);
        s10 = add(s10, s10);
        s12 = add(s12, s12);
        d12 = add(d12, s12);
        s14 = add(s14, s14);
        s14 = sub(0, sub(add(s14, s14), add(s8, s10)));
        A(14) = sub(mul(sub(x[14], x[15]), k3), d10);
        A(2) = add(d8, s14);
        B(2) = s14;
        A(6) = sub(d12, s10);
        A(10) = sub(sub(d10, t8), d12);
        s12 = sub(s8, s12);
        B(10) = s12;
        B(14) = sub(0, s8);
        B(6) = sub(sub(0, s10), s12);
    }
    cos_rounds(y, t); /* odd rows */
    {
        s32 half = (y[0] + y[1]) >> 1;
        s32 p = sat16(((s64)(s32)(y[0] * (s32)k[0]) + (s64)y[1] * (s16)k[1] * 2) >> 16);
        s32 q = sub(0, add(y[2], y[3])), r = mul(sub(y[2], y[3]), k1);
        s32 s4 = add(add(y[4], y[5]), half), d4 = add(mul(sub(y[4], y[5]), k1), p);
        s32 s6 = add(y[6], y[7]), d6 = add(mul(sub(y[6], y[7]), k2), half);
        s6 = sub(add(add(s6, s6), half), q);
        d6 = add(add(d6, p), r);
        half = sub(0, half);
        B(15) = half;
        half = sub(0, half);
        s32 s8 = add(y[8], y[9]), d8 = mul(sub(y[8], y[9]), k1);
        s32 s10 = add(y[10], y[11]), d10 = add(add(mul(sub(y[10], y[11]), k2), s8), d8);
        s10 = add(add(s10, s10), s8);
        s32 s12 = add(y[12], y[13]), d12 = mul(sub(y[12], y[13]), k2);
        s12 = sub(s4, add(s12, s12));
        B(9) = s12;
        d12 = sub(sub(d12, s12), d4);
        s32 s14 = add(y[14], y[15]);
        s14 = add(s14, s14);
        s14 = sub(s6, add(s14, s14));
        B(1) = s14;
        A(1) = add(s14, p);
        A(15) = sub(mul(sub(y[14], y[15]), k3), d6);
        d8 = add(d8, s10);
        A(3) = sub(d8, add(p, s6));
        B(3) = sub(s10, s6);
        B(5) = sub(s4, add(s10, q));
        B(7) = sub(q, s12);
        d4 = add(s4, d4);
        B(11) = sub(s8, s4);
        B(13) = sub(half, s8);
        A(13) = sub(d6, d10);
        A(11) = sub(sub(d10, r), d4);
        A(9) = sub(r, d12);
        A(7) = add(d12, q);
        A(5) = sub(sub(d4, q), d8);
    }
}

/* 16 products of a ring with the window. The order of the sums matters only when one is too large. */
static inline s32 window(const m16s *x, const m16s *w, int odd_sign)
{
    s32 part[4];
    for (int i = 0; i < 4; i++, x += 4, w += 4) {
        s32 even = add(mulr(x[0], w[0]), mulr(x[2], w[2])), odd = add(mulr(x[1], w[1]), mulr(x[3], w[3]));
        part[i] = odd_sign > 0 ? add(even, odd) : sub(even, odd);
    }
    return add(add(part[0], part[2]), add(part[1], part[3]));
}

/* The middle sample takes every second product only. */
static s32 window_middle(const m16s *x, const m16s *w)
{
    s32 part[4];
    for (int i = 0; i < 4; i++, x += 4, w += 4) part[i] = add(mulr(x[0], w[0]), mulr(x[2], w[2]));
    return add(add(part[0], part[2]), add(part[1], part[3]));
}

static void cmd_speech(u32 w0, u32 w1)
{
    u32 state = K0(DM32(SPEECH_STATE) & 0xFFFFF8), data = K0(w1 & 0xFFFFF8);
    if (state < AUDIO_RAM_LOW || data < AUDIO_RAM_LOW || data + 0x488 > N64_RAM_END) return;
    const m16 *table = (const m16 *)(ucode_data + SPEECH_TABLE);
    u32 windows = ucode_data + SPEECH_TABLE + 0x70;
    m16s *a = (m16s *)state, *b = a + 17 * 16, *out = (m16s *)data;
    const m16 *gain = (const m16 *)data;
    u32 phase = w0 & 0x1E;
    m16 gains[4] __attribute__((aligned(4))) = {gain[0], gain[1], gain[2], gain[3]};
    const m16s *in = (const m16s *)(data + 8);
    for (int slot = 0; slot < 18; slot++, in += 32, out += 32) {
        /* the output takes the place of the input: all bands of the slot are read before it is written */
        bands_to_rings(in, a + phase / 2, b + phase / 2, table);
        const m16 *g0 = gains, *g1 = phase & 2 ? gains + 2 : gains;
        u32 w = windows - phase;
        for (int i = 0; i < 16; i++) out[i] = mul(window(a + i * 16, (m16s *)(w + i * 64), 1), g0);
        out[16] = mul(window_middle(a + 256 + (phase & 2 ? 0 : 1), (m16s *)(w + 16 * 64) + (phase & 2 ? 0 : 1)), g0);
        w += 0x43E;
        for (int i = 0; i < 15; i++) out[17 + i] = mul(window(a + (15 - i) * 16, (m16s *)(w + i * 64), -1), g1);
        m16s *swap = a;
        a = b;
        b = swap;
        phase = (phase - 2) & 0x1E;
    }
    /* what the original leaves in the memory it shares with the other commands */
    memcpy(dmem + SCRATCH, (void *)(data + 0x430), 0x50);
    DM32(0xFF0) = *(m32 *)gains;
}

/* Floats made of the game's table of weights, once. */
static u32 tables_from;
static void make_tables(void)
{
    const m16s *t = (const m16s *)(ucode_data + RESAMPLE_TABLE);
    for (int i = 0; i < 256; i++) weights[i / 4][i % 4] = t[i] * (1 / 32768.0f);
    for (int shift = 0; shift < 13; shift++)
        for (int i = 0; i < 16; i++) nibbles[shift][i] = (i < 8 ? i : i - 16) * (4096 >> shift);
    tables_from = ucode_data;
}

void audio_run(u32 list, u32 bytes)
{
    const m32 *p = (const m32 *)K0(list), *end = p + bytes / 4;
    if (tables_from != ucode_data) make_tables();
    float_mode();
    while (p < end) {
        u32 w0 = p[0], w1 = p[1];
        p += 2;
        switch (w0 >> 24) {
        case 0: cmd_gain(w0, w1); break;
        case 1: cmd_adpcm(w0, w1); break;
        case 2: cmd_clear(w0, w1); break;
        case 3: cmd_envmix(w0, w1); break;
        case 4: if (w0 >> 12 & 0xFFF) dma_read((w0 & 0xFFF) + BUF, w1, w0 >> 12 & 0xFFF); break;
        case 5: cmd_resample(w0, w1); break;
        case 6: if (w0 >> 12 & 0xFFF) dma_write((w0 & 0xFFF) + BUF, w1, w0 >> 12 & 0xFFF); break;
        case 7: cmd_speech(w0, w1); break;
        case 8: DM32(SPEECH_STATE) = w1 & 0xFFFFFF; DM32(0xFF0) = w0 & 0xFFFFFF; break;
        case 9: cmd_setvol(w0, w1); break;
        case 10: cmd_move(w0, w1); break;
        case 11: dma_read(BOOK, w1, w0 & 0xFFF); break;
        case 12: cmd_mixer(w0, w1); break;
        case 13: cmd_interleave(); break;
        case 14: cmd_filter(w0, w1); break;
        case 15: DM32(LOOP_STATE) = w1 & 0xFFFFFF; break;
        }
    }
    float_mode_end();
}

u64 audio_ticks;

int audio_task(u32 ostask)
{
    ostask = K0(ostask);
    if (L32(ostask) != 2) return 0;
    ucode_data = K0(L32(ostask + 0x18));
    u64 start = gettime();
    audio_run(L32(ostask + 0x30), L32(ostask + 0x34));
    audio_ticks += gettime() - start;
    return 1;
}
