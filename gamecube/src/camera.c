/* The C stick moves the camera. On the Nintendo 64 the player could only put it behind the hero (Z) or look with the hero's eyes
   (C up). Here the place of the camera is turned around the hero before the game's own code for the normal view runs
   (DLL 84), and the heights it aims for are moved. So walls, floors, ceilings and distances are handled as ever.
   Right looks to the right and up looks up, that is, the camera goes the other way round. */
#include <gccore.h>
#include <math.h>
#include "recomp.h"

extern f32 pad_cx, pad_cy;
extern u32 gp_84;
extern const u32 bss_84;
u32 d084_camNormalStart_game(u32, u32, u32, u32, u32, f64, f64);
u32 d084_camNormalUpdate_game(u32, u32, u32, u32, u32, f64, f64);
u32 d084_camNormalKeepHeight_game(u32, u32, u32, u32, u32, f64, f64);

#define RECORD L32(gp_84 + bss_84)      /* bss_0 of the DLL: the values of the camera */
#define TIME LF(0x8088C958)             /* length of the last picture in 1/60 s */
#define TURN 480.0f                     /* in 1/65536 of a circle for each 1/60 s: a circle in 2.3 s */
#define RAISE 1.1f                      /* units */
#define HIGHEST 75.0f
#define LOWEST -30.0f

static f32 speed, lift;                 /* turning, smoothed; how much higher than the game wants it */

F(d084_camNormalStart)
{
    speed = lift = 0;
    return d084_camNormalStart_game(a0, a1, a2, a3, sp, F12, F14);
}

F(d084_camNormalUpdate)                 /* camera: place at 0xC, angles at 0, who it looks at at 0xA0 */
{
    u32 who = L32(a0 + 0xA0);
    f32 time = TIME;
    if (who && time > 0 && time < 20) {
        f32 part = time * 0.2f;
        speed += (pad_cx - speed) * (part < 1 ? part : 1);
        if (fabsf(speed) < 0.01f) speed = 0;
        lift -= pad_cy * RAISE * time;
        lift = lift > HIGHEST ? HIGHEST : lift < LOWEST ? LOWEST : lift;
        if (speed) {
            f32 angle = speed * TURN * time, s = sinf(angle * (f32)(M_PI / 32768)), c = cosf(angle * (f32)(M_PI / 32768));
            f32 x = LF(a0 + 0xC) - LF(who + 0xC), z = LF(a0 + 0x14) - LF(who + 0x14);
            SF(a0 + 0xC, LF(who + 0xC) + x * c - z * s);
            SF(a0 + 0x14, LF(who + 0x14) + x * s + z * c);
            S16(a0, L16(a0) - (s32)angle);
        }
    }
    return d084_camNormalUpdate_game(a0, a1, a2, a3, sp, F12, F14);
}

F(d084_camNormalKeepHeight)
{
    static const u8 heights[] = { 0x8, 0xC, 0x98, 0x9C };       /* lowest and highest now, and those they go back to */
    u32 record = RECORD;
    f32 now = lift;
    if (now) for (int i = 0; i < 4; i++) SF(record + heights[i], LF(record + heights[i]) + now);
    u32 r = d084_camNormalKeepHeight_game(a0, a1, a2, a3, sp, F12, F14);
    if (now) for (int i = 0; i < 4; i++) SF(record + heights[i], LF(record + heights[i]) - now);
    return r;
}
