/* Sound output. The game hands over a buffer of 22 kHz every second field, as to the sound chip of the N64.
   It is resampled at once into a ring of 48 kHz, and the DMA interrupt only passes on blocks of that ring. */
#include <gccore.h>
#include <math.h>
#include <string.h>
#include "audio.h"

/* The 48 kHz of the GameCube are 54 MHz / 1124 = 48043 Hz. */
#define OUT_RATE (54000000.0 / 1124)

#define RING 8192           /* frames of 4 bytes, a power of 2 */
#define BLOCK 256           /* frames per interrupt: 5.3 ms. A later interrupt would play a block twice. */
#define LEAD 1280           /* frames kept in the ring besides what the N64 would have in store */
#define FADE 64
#define TAPS 16
#define MAX_PHASES 48
#define CHUNK 512           /* frames of the game resampled at once */

static u32 ring[RING] __attribute__((aligned(32)));
static u32 silence[BLOCK] __attribute__((aligned(32)));
/* Counters of frames since the start; the place in the ring is the counter modulo RING. */
static vu32 written, given;
static vu8 dry = 1;                 /* nothing left: the next buffer starts with LEAD */
static vu8 busy;                    /* a thread is writing behind "written" */
static vu8 now_silent = 1, next_silent = 1;
static u8 running, off;             /* off: stopped for good, buffers of the game are swallowed */
static u32 fade;                    /* frames that are still to be faded in */

static f32 weights[MAX_PHASES][TAPS] __attribute__((aligned(32)));
static u32 phases, step, phase;     /* step / phases = frames of the game per frame of output */
static u32 work[TAPS + CHUNK + 1];  /* the last frames of the buffer before, then new ones */
static f64 game_rate;

u32 audio_dropped, audio_underruns;

/* Ends the sound without a click. In the interrupt. */
static void run_dry(void)
{
    u32 w = written, end = given + BLOCK;
    s32 l = 0, r = 0;
    if (w) {
        u32 last = ring[(w - 1) % RING];
        l = (s16)(last >> 16);
        r = (s16)last;
    }
    if (end - w < FADE) end += BLOCK;
    u32 from = w;
    for (s32 v = FADE - 1; w != end; w++) {
        ring[w % RING] = (u32)(l * v / FADE) << 16 | (u16)(r * v / FADE);
        if (v) v--;
    }
    for (; from != end; from = (from & ~7) + 8) DCFlushRange(&ring[from % RING & ~7], 32);
    written = end;
    dry = 1;
    audio_underruns++;
}

/* Interrupt: the block set the last time starts to play, the one after it is wanted. */
static void on_block(void)
{
    now_silent = next_silent;
    if (written - given < BLOCK && !dry && !busy) run_dry();
    if (written - given >= BLOCK) {
        AUDIO_InitDMA((u32)&ring[given % RING], BLOCK * 4);
        given += BLOCK;
        next_silent = 0;
    } else {
        AUDIO_InitDMA((u32)silence, BLOCK * 4);
        next_silent = 1;
    }
}

static f64 bessel(f64 x)
{
    f64 sum = 1, t = 1;
    for (int k = 1; k < 30; k++) sum += t *= x * x / (4.0 * k * k);
    return sum;
}

/* Weights of a windowed sinc for each place between two frames of the game. */
static void make_weights(void)
{
    /* the ratio of the rates as a fraction; for the game's 22018 Hz it is 11 / 24, off by 0.008 % */
    f64 ratio = game_rate / OUT_RATE, best = 1;
    for (u32 q = 1; q <= MAX_PHASES; q++) {
        u32 p = (u32)(ratio * q + 0.5);
        f64 off = fabs(p / (ratio * q) - 1);
        if (p && off < best * 0.5) {
            best = off;
            phases = q;
            step = p;
        }
    }
    f64 cut = ratio > 1 ? 0.92 / ratio : 0.92, beta = 6.5;
    for (u32 i = 0; i < phases; i++) {
        f64 sum = 0, h[TAPS];
        for (int k = 0; k < TAPS; k++) {
            f64 t = k - (TAPS / 2 - 1) - (f64)i / phases, x = M_PI * t * cut, w = t / (TAPS / 2);
            h[k] = (fabs(x) < 1e-9 ? 1 : sin(x) / x) * (fabs(w) < 1 ? bessel(beta * sqrt(1 - w * w)) : 0);
            sum += h[k];
        }
        for (int k = 0; k < TAPS; k++) weights[i][k] = h[k] / sum;
    }
    phase = 0;
}

/* One frame of output: 16 frames of the game times 16 weights, both sides together. The GameCube wants the
   right sample first.
   GQR6 is set to signed 16 bits by the caller; storing limits the values to that. */
static inline void fir(u32 *out, const u32 *in, const f32 *w)
{
    static const f32 round[2] = {12582912.0f, 12582912.0f}; /* 1.5 * 2^23: adding it leaves no fraction */
    __asm__ volatile(
        "psq_l 0,0(%1),0,6\n psq_l 8,0(%2),0,0\n psq_l 1,4(%1),0,6\n ps_muls0 10,0,8\n"
        "psq_l 2,8(%1),0,6\n psq_l 9,8(%2),0,0\n ps_muls1 11,1,8\n psq_l 3,12(%1),0,6\n"
        "ps_madds0 10,2,9,10\n psq_l 0,16(%1),0,6\n psq_l 8,16(%2),0,0\n ps_madds1 11,3,9,11\n"
        "psq_l 1,20(%1),0,6\n ps_madds0 10,0,8,10\n psq_l 2,24(%1),0,6\n psq_l 9,24(%2),0,0\n"
        "ps_madds1 11,1,8,11\n psq_l 3,28(%1),0,6\n ps_madds0 10,2,9,10\n psq_l 0,32(%1),0,6\n"
        "psq_l 8,32(%2),0,0\n ps_madds1 11,3,9,11\n psq_l 1,36(%1),0,6\n ps_madds0 10,0,8,10\n"
        "psq_l 2,40(%1),0,6\n psq_l 9,40(%2),0,0\n ps_madds1 11,1,8,11\n psq_l 3,44(%1),0,6\n"
        "ps_madds0 10,2,9,10\n psq_l 0,48(%1),0,6\n psq_l 8,48(%2),0,0\n ps_madds1 11,3,9,11\n"
        "psq_l 1,52(%1),0,6\n ps_madds0 10,0,8,10\n psq_l 2,56(%1),0,6\n psq_l 9,56(%2),0,0\n"
        "ps_madds1 11,1,8,11\n psq_l 3,60(%1),0,6\n ps_madds0 10,2,9,10\n psq_l 0,0(%3),0,0\n"
        "ps_madds1 11,3,9,11\n ps_add 10,10,11\n ps_add 10,10,0\n ps_sub 10,10,0\n ps_merge10 10,10,10\n psq_st 10,0(%0),0,6\n"
        :: "b"(out), "b"(in), "b"(w), "b"(round)
        : "fr0", "fr1", "fr2", "fr3", "fr8", "fr9", "fr10", "fr11", "memory");
}

/* n frames of the game, at most CHUNK. Returns the new end of the ring. */
static u32 resample(u32 w, const u32 *in, u32 n)
{
    memcpy(work + TAPS, in, n * 4);
    u32 at = 0;
    while (at < n) {
        u32 *out = &ring[w++ % RING];
        fir(out, work + 1 + at, weights[phase]);
        if (fade) {
            s32 v = FADE - fade--;
            *out = (u32)((s16)(*out >> 16) * v / FADE) << 16 | (u16)((s16)*out * v / FADE);
        }
        for (phase += step; phase >= phases; phase -= phases) at++;
    }
    /* a step of more than 1 may end behind the buffer: the few frames are let go */
    memmove(work, work + n, TAPS * 4);
    return w;
}

/* The DMA would go on through a reset and play whatever is in the memory then. */
static s32 on_reset(s32 final)
{
    (void)final;
    audio_out_stop();
    return 1;
}

void audio_out_init(void)
{
    static sys_resetinfo reset = {{0, 0}, on_reset, 127};
    static u8 known;
    off = 0;
    if (running) return;
    running = 1;
    now_silent = next_silent = 1;
    if (!known) SYS_RegisterResetFunc(&reset);
    known = 1;
    if (!game_rate) game_rate = 22018;
    make_weights();
    DCFlushRange(silence, sizeof silence);
    AUDIO_Init(NULL);
    AUDIO_SetDSPSampleRate(AI_SAMPLERATE_48KHZ);
    AUDIO_RegisterDMACallback(on_block);
    AUDIO_InitDMA((u32)silence, BLOCK * 4);
    AUDIO_StartDMA();
}

void audio_out_stop(void)
{
    off = 1;
    if (!running) return;
    AUDIO_StopDMA();
    AUDIO_RegisterDMACallback(NULL);
    running = 0;
}

/* Frames of output that are still to be played */
static u32 stored(void)
{
    u32 level = IRQ_Disable();
    u32 n = written - given;
    if (!next_silent) n += BLOCK;
    if (!now_silent) n += AUDIO_GetDMABytesLeft() / 4;
    IRQ_Restore(level);
    return n;
}

u32 audio_out_left(void)
{
    s32 n = running ? (s32)stored() - LEAD : 0;
    return n > 0 ? (u32)n * step / phases * 4 : 0;
}

/* Takes a buffer of the game, returns 0 if there is no room. */
static int submit(u32 buffer, u32 bytes)
{
    u32 n = bytes / 4;
    const u32 *in = (const u32 *)K0(buffer);
    if (off) return 1;
    audio_out_init();
    if (!n || n * phases / step + LEAD + 4 * BLOCK > RING - (written - given)) {
        audio_dropped += n != 0;
        return n == 0;
    }
    u32 gqr6 = 0x70007;
    __asm__ volatile("mtspr 918,%0" :: "r"(gqr6));
    busy = 1;
    u32 from = written, w = from;
    if (dry) {
        for (int i = 0; i < LEAD; i++) ring[w++ % RING] = 0;
        fade = FADE;
        dry = 0;
    }
    while (n) {
        u32 part = n < CHUNK ? n : CHUNK;
        w = resample(w, in, part);
        in += part;
        n -= part;
    }
    u32 a = from % RING, b = w % RING;
    if (b > a) DCFlushRange(&ring[a], (b - a) * 4);
    else {
        DCFlushRange(&ring[a], (RING - a) * 4);
        DCFlushRange(ring, b * 4);
    }
    u32 level = IRQ_Disable();
    written = w;
    busy = 0;
    IRQ_Restore(level);
    return 1;
}

/* ---- Functions of libultra ---- */

/* Returns the rate the N64 would really have: its clock divided by a whole number. */
F(g_osAiSetFrequency)
{
    u32 clock = L32(N64(0x80096C48));
    if (!clock) clock = 48681812;
    u32 divisor = (u32)((f64)clock / a0 + 0.5);
    if (divisor < 132) return -1;
    f64 rate = (f64)clock / divisor;
    if (rate != game_rate) {
        game_rate = rate;
        if (running) make_weights();
    }
    return clock / divisor;
}

F(g_osAiSetNextBuffer) { return submit(a0, a1) ? 0 : -1; }

F(g___osAiDeviceBusy) { return running && written - given > RING / 2; }

/* ---- The game's function for each sound frame (30 times a second). By hand because the original reads the
   register AI_LEN itself. It sends off the buffer of the frame before the last one and starts the next. ---- */
#define LIST_NUMBER N64(0x8008C8C0)     /* 0-1: list to fill */
#define BUF_NUMBER N64(0x8008C8C4)      /* 0-2: buffer to fill */
#define BUF_BEFORE N64(0x8008C8C8)
#define SCHEDULER N64(0x800A8690)
#define TASK N64(0x800A88D8)
#define LISTS N64(0x800AA998)
#define BUFFERS N64(0x800AA9A0)
#define LENGTHS N64(0x800AA9AC)         /* s16, frames */
#define DONE_QUEUE N64(0x800AA9D0)
#define FRAMES_LONG N64(0x800AB078)     /* a little more than is played in a frame */
#define FRAMES_SHORT N64(0x800AB07C)    /* for once when too much is in store */
#define SHORT_WAIT N64(0x800AB084)

extern F(g_amClearDma);
extern F(g_n_alAudioFrame);
extern F(g_osScGetAudioQueue);
extern F(g_osSendMesg);

F(g_amHandleFrame)
{
    u32 length = sp - 0xC;
    sp -= 0x40;
    g_amClearDma(0, 0, 0, 0, sp, 0, 0);
    u32 now = L32(BUF_NUMBER), before = L32(BUF_BEFORE), left = audio_out_left() / 4;
    submit(L32(BUFFERS + 4 * before), (s16)L16(LENGTHS + 2 * before) * 4);
    u32 frames = L32(FRAMES_LONG);
    if (left > 248 && !L32(SHORT_WAIT)) {
        frames = L32(FRAMES_SHORT);
        S32(SHORT_WAIT, 2);
    } else if (L32(SHORT_WAIT)) L32(SHORT_WAIT)--;
    S16(LENGTHS + 2 * now, frames);

    u32 number = L32(LIST_NUMBER), list = L32(LISTS + 4 * number);
    u32 end = g_n_alAudioFrame(list, length, L32(BUFFERS + 4 * now) & 0x1FFFFFFF, frames, sp, 0, 0);
    u32 t = TASK;
    S32(t, 0);
    S32(t + 8, 2);
    S32(t + 0x10, 2);                   /* OSTask from here: type, flags */
    S32(t + 0x14, 2);
    S32(t + 0x18, N64(0x8008B090));     /* boot program */
    S32(t + 0x1C, 0xD0);
    S32(t + 0x20, N64(0x80089750));     /* program */
    S32(t + 0x28, N64(0x800A2E00));     /* its data */
    S32(t + 0x2C, 0x800);
    S32(t + 0x40, list);
    S32(t + 0x44, (end - list) & ~7);
    S32(t + 0x48, 0);
    S32(t + 0x4C, 0x400);
    S32(t + 0x50, DONE_QUEUE);
    S32(t + 0x54, 0);
    S32(t + 0x58, -1);
    S32(t + 0x5C, 0);
    S32(t + 0x60, 0xFF);
    S32(t + 0x64, 0);
    S32(t + 0x6C, 1);
    u32 queue = g_osScGetAudioQueue(L32(SCHEDULER), 0, 0, 0, sp, 0, 0);
    g_osSendMesg(queue, t, 0, 0, sp, 0, 0);
    S32(LIST_NUMBER, number ^ 1);
    S32(BUF_BEFORE, now);
    S32(BUF_NUMBER, (now + 1) % 3);
    return 0;
}
