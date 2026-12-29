/* Controllers. One always counts as connected, so that it can be plugged in later.
   A B Start and the control pad as they are; the C buttons on the C stick, also X (right) and Y (left);
   Z on the left trigger, R on the right one, L on the Z button. */
#include <gccore.h>
#include "os.h"

/* buttons of the Nintendo 64 */
enum {
    N_A = 0x8000, N_B = 0x4000, N_Z = 0x2000, N_START = 0x1000, N_DUP = 0x800, N_DDOWN = 0x400, N_DLEFT = 0x200, N_DRIGHT = 0x100,
    N_L = 0x20, N_R = 0x10, N_CUP = 8, N_CDOWN = 4, N_CLEFT = 2, N_CRIGHT = 1
};
static const struct { u16 gc, n64; } map[] = {
    { PAD_BUTTON_A, N_A }, { PAD_BUTTON_B, N_B }, { PAD_BUTTON_START, N_START }, { PAD_BUTTON_X, N_CRIGHT }, { PAD_BUTTON_Y, N_CLEFT },
    { PAD_TRIGGER_L, N_Z }, { PAD_TRIGGER_R, N_R }, { PAD_TRIGGER_Z, N_L },
    { PAD_BUTTON_UP, N_DUP }, { PAD_BUTTON_DOWN, N_DDOWN }, { PAD_BUTTON_LEFT, N_DLEFT }, { PAD_BUTTON_RIGHT, N_DRIGHT },
};
static u32 connected;

/* The stick reaches about 100 here and 80 there. */
static u32 stick(s32 v)
{
    v = v * 85 / 100;
    return v > 80 ? 80 : v < -80 ? -80 : v;
}

F(g_osContInit)         /* queue, bits of the connected ones, state of all four */
{
    PAD_Init();
    for (int i = 0; i < 12 && !PAD_ScanPads(); i++) VIDEO_WaitVSync();
    connected = 1;
    S8(a1, connected);
    for (int i = 0; i < 4; i++) {
        int on = connected >> i & 1;
        S16(a2 + 4 * i, on ? 5 : 0);        /* a normal controller */
        S8(a2 + 4 * i + 2, 0);              /* nothing in its slot */
        S8(a2 + 4 * i + 3, on ? 0 : 8);
    }
    return 0;
}

F(g_osContStartReadData)
{
    os_event(EVENT_SI);
    return 0;
}

/* The game has one player: his controller may be in any port, the first one counts. Without one everything is 0. */
F(g_osContGetReadData)
{
    u32 there = PAD_ScanPads();
    connected = 1;
    for (int i = 0, port = 0; i < 4; i++) {
        u32 at = a0 + 6 * i, out = 0, x = 0, y = 0;
        while (port < 4 && !(there >> port & 1)) port++;
        if (port < 4) {
            u32 held = PAD_ButtonsHeld(port);
            for (int k = 0; k < sizeof map / sizeof map[0]; k++)
                if (held & map[k].gc) out |= map[k].n64;
            if (PAD_TriggerL(port) > 100) out |= N_Z;       /* not only when it clicks */
            if (PAD_TriggerR(port) > 100) out |= N_R;
            s32 cx = PAD_SubStickX(port), cy = PAD_SubStickY(port);
            if (cx > 40) out |= N_CRIGHT;
            if (cx < -40) out |= N_CLEFT;
            if (cy > 40) out |= N_CUP;
            if (cy < -40) out |= N_CDOWN;
            x = stick(PAD_StickX(port));
            y = stick(PAD_StickY(port));
            connected |= 1 << i;
            port++;
        }
        S16(at, out);
        S8(at + 2, x);
        S8(at + 3, y);
        S8(at + 4, connected >> i & 1 ? 0 : 8);
    }
    return 0;
}
