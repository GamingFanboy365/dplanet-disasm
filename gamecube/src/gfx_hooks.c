/* Where the CPU of the game looks into the picture or the depth buffer. On the GameCube both are in another place and
   another form, so they are brought into the game's RAM for these moments. */
#include <gccore.h>
#include "os.h"
#include "gfx.h"

#define PICTURE_NEW L32(N64(0x800BCCA8))        /* the finished frame */
#define PICTURE_SHOWN L32(N64(0x800BCCAC))      /* the one on the TV, next to be drawn into */

extern F(g_viGetSize); extern F(g_rcpWaitGfxTask); extern F(g_dlSetSegment);
extern F(g_pictureSetBits); extern F(g_pictureClearRandomBits); extern F(g_pictureMarkCentre); extern F(g_pictureMarkRandomLeft);
extern F(g_pictureMarkCorners); extern F(g_pictureWavyWipe); extern F(g_pictureFadeInto); extern F(g_pictureSmear);
extern F(g_pictureCopyColumns); extern F(g_pictureSpreadBits); extern F(g_pictureBlur);

/* viSwap sets state 2 just before it copies the frame as the background of the pause menu. */
F(g_mainSetPauseState)
{
    S8(N64(0x800B09C2), a0);
    if (a0 == 2) gfx_to_ram(PICTURE_NEW);
    return 0;
}

/* Answers the questions of the sun and the lamps: is something in front of me? */
F(g_viReadDepths)
{
    u32 now = L8(N64(0x800BCE20)), count = L8(N64(0x800BCE22) + now), p = L32(N64(0x800BCE18) + now * 4);
    s32 width = L32(N64(0x800BCDF0) + L32(N64(0x800BCE0C)) * 4);
    for (; count; count--, p += 12) {
        s32 at = L32(p + 4);
        S32(p, at >= 0 && width > 0 ? gfx_depth(at % width, at / width) >> 3 : 0);
    }
    now ^= 1;
    S8(N64(0x800BCE20), now);
    S8(N64(0x800BCE22) + now, 0);
    return 0;
}

/* The effects of the sequences (wipes, fades, blur), drawn by the CPU into the picture on the TV. The steps are those of
   the game; what is new is the way into its RAM and back, and that a step takes three fields, as long as the N64 needs
   (measured: 20 steps in 1.05 s). */
F(g_pictureEffectApply)
{
#define DO(name, a, b, c, d) name(a, b, c, d, sp, 0, 0)
    s32 steps = a1, kind = a2, first = steps - 12 > 0 ? steps - 12 : 0, dx = 0, dy = 0;
    u32 list = a0, bars = a3;
    sp -= 32;
    u32 size = DO(g_viGetSize, 0, 0, 0, 0), w = size & 0xFFFF, h = size >> 16;
    DO(g_rcpWaitGfxTask, 0, 0, 0, 0);
    u32 to = PICTURE_SHOWN, from = PICTURE_NEW;
    if (kind == 10) {                                   /* motion blur: goes on for many frames */
        gfx_mix(from, to);
        return 0;
    }
    if (steps <= 0) return 0;
    gfx_to_ram(to);
    gfx_to_ram(from);
    if (kind >= 6 && kind <= 9) DO(g_pictureSetBits, to, from, w, h);
    switch (kind) {
    case 6: DO(g_pictureClearRandomBits, to, w, h, 10); break;
    case 7: DO(g_pictureMarkCentre, to, w, h, 0); break;
    case 8: DO(g_pictureMarkRandomLeft, to, w, h, 4); break;
    case 9: DO(g_pictureMarkCorners, to, w, h, 0); break;
    case 11: dx = -1; break;
    case 12: dx = 1; break;
    case 13: dy = -1; break;
    case 14: dy = 1; break;
    }
    for (s32 i = 0; i < steps; i++) {
        u32 field = os_fields;
        s32 speed = (steps - i) / 3;
        DO(g_dlSetSegment, list, 1, to, 0);
        switch (kind) {
        case 1: DO(g_pictureWavyWipe, (w >> 1) - ((s32)(w * (i + 1)) / steps >> 1), w >> 4, 0, 0); break;
        case 3:
            if (speed >= 5) break;
            S32(sp + 16, speed);
            DO(g_pictureFadeInto, to, from, w, h);
            break;
        case 4:
            S32(sp + 16, (s32)(w * i) / steps);
            if (i & 1) DO(g_pictureSmear, to, w, h, (s32)(w * 2) / steps);
            else DO(g_pictureCopyColumns, to, from, w, h);
            break;
        case 6: case 7: case 8: case 9: DO(g_pictureSpreadBits, to, from, h, w); break;
        case 2: case 11: case 12: case 13: case 14:
            if (i < first) DO(g_pictureBlur, 0, dx, dy, bars);
            else {
                S32(sp + 16, 2);
                DO(g_pictureFadeInto, to, from, w, h);
            }
            break;
        case 15: DO(g_pictureBlur, 0, dx, dy, bars); break;
        }
        gfx_from_ram(to);
        while (os_fields - field < 3) VIDEO_WaitVSync();
    }
    return 0;
#undef DO
}
