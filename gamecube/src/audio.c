/* The sound program of the RSP in C: runs the command lists of the game's audio library.
   Results are the same as those of the original program, bit by bit.
   Its 4 KB of work memory are kept as an array with the same layout, because commands use
   one another's leftovers there. Both machines are big-endian, so samples need no conversion. */
#include "audio.h"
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

/* Product of two fractions, rounded. */
static inline s32 mulr(s32 a, s32 b) { return (a * b + 0x4000) >> 15; }

/* out * 0x7FFF + in * gain, rounded, before the limit. */
static inline s32 mix(s32 out, s32 product) { return out + ((product + 0x4000 - out) >> 15); }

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
    m32 *d = (m32 *)to - 1;
    const m32 *s = (const m32 *)from - 1;
    for (n >>= 3; n; n--) {
        u32 a = s[1], b = *(s += 2);
        d[1] = a;
        *(d += 2) = b;
    }
}

static void dma_read(u32 mem, u32 ram, u32 n)
{
    if (dma_range(&ram, &mem, &n)) copy8((u32)dmem + mem, ram, n);
    else memset(dmem + mem, 0, n);
}

static void dma_write(u32 mem, u32 ram, u32 n)
{
    if (dma_range(&ram, &mem, &n)) copy8(ram, (u32)dmem + mem, n);
}

/* Opcode 0: a loudness of 16.16 bits for one buffer. */
static void cmd_gain(u32 w0, u32 w1)
{
    m16s *p = DM16((w0 + BUF) & 0xFFF);
    s32 whole = (s16)w1, part = w1 >> 16;
    for (int i = 0; i < SAMPLES; i++) p[i] = (sat16(p[i] * whole) * part) >> 16;
}

/* Opcode 1: ADPCM, 9 bytes for 16 samples. The first 32 bytes of the output are the samples before it. */
static void cmd_adpcm(u32 w0, u32 w1)
{
    const u8 *in = dmem + BUF + (w1 >> 12 & 15);
    u32 at = BUF + (w1 & 0xFFF), state = w0 & 0xFFFFFF;
    s32 left = w1 >> 16 & 0xFFF;
    m16s *out = DM16(at);
    if (w1 >> 28 & 1) memset(out, 0, 32);
    else dma_read(at, w1 >> 28 & 2 ? DM32(LOOP_STATE) : state, 32);
    s32 l1 = out[14], l2 = out[15];
    out += 16;
    for (; left > 0; left -= 32) {
        s32 head = *in++, shift = 12 - (head >> 4);
        const m16s *b1 = DM16(BOOK + (head & 15) * 32), *b2 = b1 + 8;
        if (shift < 0) shift = 0;
        for (int half = 0; half < 2; half++, out += 8, in += 4) {
            u32 bits = L32(in);
            s32 b20 = b2[0], b21 = b2[1], b22 = b2[2], b23 = b2[3];
            s32 s0 = b1[0] * l1 + b20 * l2, s1 = b1[1] * l1 + b21 * l2, s2 = b1[2] * l1 + b22 * l2, s3 = b1[3] * l1 + b23 * l2;
            s32 b24 = b2[4], b25 = b2[5], b26 = b2[6], b27 = b2[7];
            s32 s4 = b1[4] * l1 + b24 * l2, s5 = b1[5] * l1 + b25 * l2, s6 = b1[6] * l1 + b26 * l2, s7 = b1[7] * l1 + b27 * l2;
            if (bits) { /* silence is common */
#define NIBBLE(n) ((s32)(bits << (4 * (n))) >> 28 << 12 >> shift)
                s32 e = NIBBLE(0);
                s0 += e << 11; s1 += b20 * e; s2 += b21 * e; s3 += b22 * e; s4 += b23 * e; s5 += b24 * e; s6 += b25 * e; s7 += b26 * e;
                e = NIBBLE(1);
                s1 += e << 11; s2 += b20 * e; s3 += b21 * e; s4 += b22 * e; s5 += b23 * e; s6 += b24 * e; s7 += b25 * e;
                e = NIBBLE(2);
                s2 += e << 11; s3 += b20 * e; s4 += b21 * e; s5 += b22 * e; s6 += b23 * e; s7 += b24 * e;
                e = NIBBLE(3);
                s3 += e << 11; s4 += b20 * e; s5 += b21 * e; s6 += b22 * e; s7 += b23 * e;
                e = NIBBLE(4);
                s4 += e << 11; s5 += b20 * e; s6 += b21 * e; s7 += b22 * e;
                e = NIBBLE(5);
                s5 += e << 11; s6 += b20 * e; s7 += b21 * e;
                e = NIBBLE(6);
                s6 += e << 11; s7 += b20 * e;
                s7 += NIBBLE(7) << 11;
            }
            out[0] = sat16(s0 >> 11);
            out[1] = sat16(s1 >> 11);
            out[2] = sat16(s2 >> 11);
            out[3] = sat16(s3 >> 11);
            out[4] = sat16(s4 >> 11);
            out[5] = sat16(s5 >> 11);
            out[6] = l1 = sat16(s6 >> 11);
            out[7] = l2 = sat16(s7 >> 11);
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
static inline void ramp(m16s *hi, m16s *lo, u32 rate, s32 target)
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

/* Adds 8 samples to a dry and a wet output. */
static inline void env_side(const m16s *in, s32 flip, const m16s *vol, s32 dry, s32 wet, m16s *d, m16s *w)
{
    for (int i = 0; i < 8; i++) {
        s32 x = in[i] ^ flip, v = vol[i], o = d[i], p = w[i];
        d[i] = sat16(mix(o, x * mulr(v, dry)));
        w[i] = sat16(mix(p, x * mulr(v, wet)));
    }
}

/* Opcode 3: adds a voice to the two dry and the two wet (echo) buffers with moving volume. */
static void cmd_envmix(u32 w0, u32 w1)
{
    m16s *s = DM16(SCRATCH), *hl = s, *ll = s + 8, *hr = s + 16, *lr = s + 24, *par = s + 32;
    int start = w0 >> 16 & 1;
    if (!start) dma_read(SCRATCH, w1, 0x50);
    s32 tl = par[0], tr = par[3], dry = par[6], wet = par[7];
    u32 rl = DM32(SCRATCH + 0x42), rr = DM32(SCRATCH + 0x48);
    /* the lowest bit of a gain turns the wave of one side over, for surround sound */
    s32 fl = -(dry & 1), fr = -(wet & 1);
    const m16s *in = DM16(BUF);
    m16s *dl = DM16(DRY_L), *dr = DM16(DRY_R), *wl = DM16(WET_L), *wr = DM16(WET_R);
    if (start) {
        ramp_start(hl, ll, s[40], rl, tl);
        ramp_start(hr, lr, (s16)w0, rr, tr);
    }
    for (int i = 0; i < SAMPLES; i += 8) {
        if (i || !start) {
            ramp(hl, ll, rl, tl);
            ramp(hr, lr, rr, tr);
        }
        env_side(in + i, fl, hl, dry, wet, dl + i, wl + i);
        env_side(in + i, fr, hr, dry, wet, dr + i, wr + i);
    }
    dma_write(SCRATCH, w1, 0x50);
}

/* Opcode 5: changes the pitch, with 4 weights per sample in 64 steps. */
static void cmd_resample(u32 w0, u32 w1)
{
    u32 step = (w1 >> 14 & 0xFFFF) * 2, at = BUF - 8 + (w1 >> 2 & 0xFFF);
    m16s *out = DM16(w1 & 3 ? 0x670 : BUF);
    m32 *s = (m32 *)(dmem + SCRATCH), *before = (m32 *)(dmem + at);
    const m16s *table = (const m16s *)(ucode_data + RESAMPLE_TABLE);
    u32 pos = 0;
    if (w1 >> 30) before[0] = before[1] = 0;
    else {
        dma_read(SCRATCH, w0, 16);
        before[0] = s[0];
        before[1] = s[1];
        pos = *(m16 *)(s + 2);
    }
    const m16s *in = (const m16s *)before;
    s16 last[8];
    m16s *to = out;
    for (int i = 0; i < SAMPLES; i++, pos += step) {
        const m16s *x = in + (pos >> 16), *c = table + (pos >> 10 & 63) * 4;
        /* the end of the output may lie on the start of the input */
        if (i == SAMPLES - 8) to = last - i;
        to[i] = sat16(mulr(x[0], c[0]) + mulr(x[1], c[1]) + mulr(x[2], c[2]) + mulr(x[3], c[3]));
    }
    for (int i = 0; i < 8; i++) out[SAMPLES - 8 + i] = last[i];
    before = (m32 *)(in + (pos >> 16));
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
    const m16s *in = DM16(((w1 >> 16) + BUF) & 0xFFF);
    m16s *out = DM16((w1 + BUF) & 0xFFF);
    s32 gain = (s16)w0;
    for (int i = 0; i < SAMPLES; i++) {
        s32 o = out[i];
        out[i] = sat16(mix(o, in[i] * gain));
    }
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
    s32 gain = (s16)w0, c[8], f[8], last;
    u32 scale = w0 << 2 & 0xFFFF;
    for (int i = 0; i < 8; i++) {
        c[i] = power[i];
        power[i] = f[i] = c[i] * (s32)scale >> 16;
    }
    if (w0 >> 14 & 1) last = 0; /* bit 14 of the gain, not the flag in bit 16: the program shifts first */
    else {
        dma_read(SCRATCH, w1, 8);
        last = hist[3];
    }
    s32 f0 = f[0], f1 = f[1], f2 = f[2], f3 = f[3], f4 = f[4], f5 = f[5], f6 = f[6];
    for (int i = 0; i < SAMPLES; i += 8, p += 8) {
        s32 x0 = p[0], x1 = p[1], x2 = p[2], x3 = p[3], x4 = p[4], x5 = p[5], x6 = p[6], x7 = p[7];
        p[0] = sat16((c[0] * last + x0 * gain) >> 14);
        p[1] = sat16((c[1] * last + x0 * f0 + x1 * gain) >> 14);
        p[2] = sat16((c[2] * last + x0 * f1 + x1 * f0 + x2 * gain) >> 14);
        p[3] = sat16((c[3] * last + x0 * f2 + x1 * f1 + x2 * f0 + x3 * gain) >> 14);
        p[4] = sat16((c[4] * last + x0 * f3 + x1 * f2 + x2 * f1 + x3 * f0 + x4 * gain) >> 14);
        p[5] = sat16((c[5] * last + x0 * f4 + x1 * f3 + x2 * f2 + x3 * f1 + x4 * f0 + x5 * gain) >> 14);
        p[6] = sat16((c[6] * last + x0 * f5 + x1 * f4 + x2 * f3 + x3 * f2 + x4 * f1 + x5 * f0 + x6 * gain) >> 14);
        p[7] = last = sat16((c[7] * last + x0 * f6 + x1 * f5 + x2 * f4 + x3 * f3 + x4 * f2 + x5 * f1 + x6 * f0 + x7 * gain) >> 14);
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

void audio_run(u32 list, u32 bytes)
{
    const m32 *p = (const m32 *)K0(list), *end = p + bytes / 4;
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
}

int audio_task(u32 ostask)
{
    ostask = K0(ostask);
    if (L32(ostask) != 2) return 0;
    ucode_data = K0(L32(ostask + 0x18));
    audio_run(L32(ostask + 0x30), L32(ostask + 0x34));
    return 1;
}
