/* Where the sound gets its samples and speech from. The cartridge of the N64 answers at once, a disc does not:
   what is not in the cache yet is silent for now, and speech waits for it. */
#include "audio.h"
#include "os.h"

/* A buffer of the game with 2 KB of the cartridge */
#define B_NEXT(b) L32(b)
#define B_PREV(b) L32((b) + 4)
#define B_FROM(b) L32((b) + 8)
#define B_USED(b) L32((b) + 0xC)    /* number of the sound frame; amClearDma frees old ones */
#define B_DATA(b) L32((b) + 0x10)
#define B_SIZE 0x800
#define LIST N64(0x800AAA28)
#define FIRST L32(LIST + 4)         /* in use, sorted by address */
#define FREE L32(LIST + 8)
#define FRAME L32(N64(0x8008C8CC))

static const u8 silence[B_SIZE + 16] __attribute__((aligned(32)));

/* The buffer that holds these bytes of the cartridge. 0: they have to come from the disc first, which is asked for. */
static u32 find(u32 from, u32 size)
{
    u32 before = 0;
    for (u32 b = FIRST; b && B_FROM(b) <= from; b = B_NEXT(b)) {
        before = b;
        if (from + size <= B_FROM(b) + B_SIZE) {
            B_USED(b) = FRAME;
            return b;
        }
    }
    u32 b = FREE;
    /* The original starts the transfer without a look at the result. Here a buffer is taken only when it is
       filled, or it would go on to give silence for as long as it is asked for. */
    if (!b || !rom_read_cached((void *)B_DATA(b), from & ~1, B_SIZE)) return 0;
    FREE = B_NEXT(b);
    if (FREE) B_PREV(FREE) = 0;
    u32 next = before ? B_NEXT(before) : FIRST;
    B_NEXT(b) = next;
    B_PREV(b) = before;
    if (next) B_PREV(next) = b;
    if (before) B_NEXT(before) = b;
    else FIRST = b;
    B_FROM(b) = from & ~1;
    B_USED(b) = FRAME;
    return b;
}

/* address in the cartridge, size; returns a "physical" address */
F(g_amDmaCallback)
{
    u32 b = find(a0, a1);
    return (b ? B_DATA(b) + (a0 - B_FROM(b)) : (u32)silence + (a0 & 1)) & 0x1FFFFFFF;
}

/* ---- Speech ---- */
#define TRACK L32(N64(0x800BFF00))
#define TRACK_SIZE L32(N64(0x800BFF30))
#define TRACK_AT L32(N64(0x800BFF34))
#define STATE L32(N64(0x800BFF50))
#define WAIT L8(N64(0x800BFF60))
enum { PLAYS = 1, STARTS = 4, GOES_ON = 5 };
#define LONGEST 1200        /* calls, 120 a second: then the track ends as if it were broken */

/* Asks for the next 1024 bytes. mpegPull calls it 5 times before it decodes the first ones, and all the time while
   it plays. In the states 4 and 5 it counts WAIT down to 0. */
F(g_mpegReadAhead)
{
    static u32 waited;
    if (find(TRACK + TRACK_AT, 0x400)) waited = 0;
    else if (STATE == STARTS || STATE == GOES_ON) {
        if (!WAIT && ++waited < LONGEST) WAIT = 1;
    } else if (STATE == PLAYS && TRACK_AT < TRACK_SIZE) {
        STATE = GOES_ON;    /* a pause instead of zeros, in which the decoder would look for the next frame */
        WAIT = 1;
    }
    return 0;
}
