/* Picture output, graphics and sound tasks, and the part of the game's scheduler that watches for hung chips. */
#include <gccore.h>
#include "os.h"

#define LOCK u32 irq_ = PPCIrqLockByMsr()
#define UNLOCK PPCIrqUnlockByMsr(irq_)

__attribute__((weak)) void gfx_init(void) {}
__attribute__((weak)) void gfx_run(u32 list) { (void)list; }
__attribute__((weak)) void gfx_swap(u32 frame_buffer) { (void)frame_buffer; }
__attribute__((weak)) int audio_task(u32 ostask) { (void)ostask; return 0; }

extern F(g_osSendMesg);
extern F(g_osRecvMesg);

/* ---- Picture ---- */
vu32 os_fields;
#ifdef OS_TRACE
u32 gfx_count;
#endif
static vu32 shown, next;    /* frame buffers, addresses of the game */
static u32 queue, message, every, left;

/* interrupt, once per field; what was asked for with VIDEO_Flush before is now visible */
static void on_field(u32 count)
{
    (void)count;
    os_fields++;
    shown = next;
    rom_field();
    if (left && --left) return;
    left = every;
    if (queue) g_osSendMesg(queue, message, 0, 0, 0, 0, 0);
}

void os_vi_init(void)
{
    VIDEO_Init();
    GXRModeObj *mode = VIDEO_GetPreferredMode(NULL);
    if ((mode->viTVMode >> 2) == VI_PAL) mode = &TVEurgb60Hz480IntDf;   /* the game counts in 1/60 s */
    VIDEO_Configure(mode);
    VIDEO_SetBlack(TRUE);
    VIDEO_SetPostRetraceCallback(on_field);
    VIDEO_Flush();
}

F(g_osCreateViManager) { return 0; }
STUB(g_osViSetMode)
STUB(g_osViSetSpecialFeatures)

F(g_osViSetEvent)
{
    LOCK;
    queue = a0;
    message = a1;
    every = left = a2;
    UNLOCK;
    return 0;
}

F(g_osViBlack)
{
    VIDEO_SetBlack(a0 & 1);
    VIDEO_Flush();
    return 0;
}

F(g_osViSwapBuffer)
{
    LOCK;
    next = a0;
    gfx_swap(a0);
    VIDEO_Flush();
    UNLOCK;
    return 0;
}

F(g_osViGetCurrentFramebuffer) { return shown; }
F(g_osViGetNextFramebuffer) { return next; }

/* ---- Tasks ----
   Graphics are drawn in a thread of a low priority. When the scheduler wants the chip for sound it asks for a
   "yield": it is told that the chip is free, and the drawing thread, which never notices, just gets less time. */
#define TASK_GFX 1
static struct {
    KThread *thread;
    KThrQueue wait;
    u32 task;
    u8 start, busy, yielded, done;
} gfx;

static sptr gfx_thread(void *arg)
{
    (void)arg;
    GX_SetCurrentGXThread();
    for (;;) {
        LOCK;
        while (!gfx.start) KThrQueueBlock(&gfx.wait, 1);
        gfx.start = 0;
        UNLOCK;
#ifdef OS_TRACE
        gfx_count++;
#endif
        gfx_run(K0(L32(gfx.task + 0x30)));
        irq_ = PPCIrqLockByMsr();
        if (gfx.yielded) gfx.done = 1;      /* told when the scheduler starts the task again */
        else {
            gfx.busy = 0;
            os_event(EVENT_SP);
            os_event(EVENT_DP);
        }
        UNLOCK;
    }
    return 0;
}

STUB(g_osSpTaskLoad)

F(g_osSpTaskStartGo)
{
    if (L32(a0) != TASK_GFX) {
        audio_task(a0);
        os_event(EVENT_SP);
        return 0;
    }
    if (!gfx.thread) gfx.thread = os_thread(gfx_thread, 0, 0x10000, KPRIO_GFX);
    LOCK;
    if (gfx.yielded && gfx.task == a0) {
        gfx.yielded = 0;
        if (gfx.done) {
            gfx.done = gfx.busy = 0;
            os_event(EVENT_SP);
            os_event(EVENT_DP);
        }
    } else {
        gfx.task = a0;
        gfx.start = gfx.busy = 1;
        KThrQueueUnblockOneByValue(&gfx.wait, 1);
    }
    UNLOCK;
    return 0;
}

F(g_osSpTaskYield)
{
    LOCK;
    if (gfx.busy && !gfx.yielded) {
        gfx.yielded = 1;
        os_event(EVENT_SP);
    }
    UNLOCK;
    return 0;
}

F(g_osSpTaskYielded) { return gfx.yielded && gfx.task == a0; }

STUB(g___osSpSetStatus)
STUB(g_osDpSetStatus)
F(g_osDpSetNextBuffer)
{
    os_event(EVENT_DP);
    return 0;
}

/* ---- Scheduler ---- */
extern F(g___scAppendList);
extern F(g___scChooseTasks);
extern F(g___scExec);
extern F(g___scSchedule);

/* Once per field. The original also stops the game when a task takes longer than ten fields. */
F(g___scHandleRetrace)
{
    u32 sc = a0, task = sp - 0x30, rsp = sp - 0x34, rdp = sp - 0x38;
    sp -= 0x60;
    while (g_osRecvMesg(sc + 0x78, task, 0, 0, sp, 0, 0) != (u32)-1)
        g___scAppendList(sc, L32(task), 0, 0, sp, 0, 0);
    S32(rsp, 0);
    S32(rdp, 0);
    u32 idle = !L32(sc + 0x2F4) << 1 | !L32(sc + 0x2F8);
    if (g___scChooseTasks(sc, rsp, rdp, idle, sp, 0, 0) != idle)
        g___scExec(sc, L32(rsp), L32(rdp), 0, sp, 0, 0);
    u32 fields = N64(0x80091900);
    if (!++L32(fields + 4)) L32(fields)++;
    L32(N64(0x800918F0))++;
    /* the main program hears of a finished picture two fields after the one before */
    u32 done = L32(sc + 0x2FC);
    if (++L32(sc + 0x300) >= 2 && done) {
        u32 mesg = L32(done + 0x68) || L32(done + 0x54) ? L32(done + 0x54) : N64(0x800918D0);
        if (L32(done + 0x50)) g_osSendMesg(L32(done + 0x50), mesg, 1, 0, sp, 0, 0);
        S32(sc + 0x300, 0);
        S32(sc + 0x2FC, 0);
    }
    for (u32 c = L32(sc + 0x2E0); c; c = L32(c + 4)) {
        if (L8(c) == 1 && !(L32(fields + 4) & 1)) {         /* sound: every second field */
            g_osSendMesg(L32(c + 8), sc, 0, 0, sp, 0, 0);
            if (L32(sc + 0x2E4)) g___scSchedule(sc, 0, 0, 0, sp, 0, 0);
        } else if (L8(c) == 2)
            g_osSendMesg(L32(c + 8), sc, 0, 0, sp, 0, 0);
    }
    return 0;
}

/* ---- Crash screens: replaced by our own report in main.c ---- */
extern F(g_viInit);
F(g_crashInit) { return g_viInit(14, a0, 1, 0, sp - 32, 0, 0); }
F(g_diInit)
{
    for (int i = 0; i < 5; i++) S32(N64(0x800BFD40) + 4 * i, -1);
    return 0;
}

extern F(g_camSetPlace);
extern F(g_mtxfPerspective);
extern F(g_mtxfToMtx);

/* The original also looks at the bus of the cartridge and at a word of its boot code. */
F(g_camReset)
{
    u32 number = N64(0x800A66FC), m = N64(0x800A6AE8);
    sp -= 0x40;
    for (int i = 0; i < 12; i++) {
        S32(number, i);
        S32(sp + 0x10, 0);
        S32(sp + 0x14, 180);
        g_camSetPlace(200, 200, 200, 0, sp, 0, 0);
    }
    S8(N64(0x800A6728), 0);
    S8(N64(0x800A6729), 0);
    S32(number, 0);
    S32(N64(0x800A66F8), 0);
    S32(N64(0x800A6A54), 0);
    S32(N64(0x800A6A50), 0);
    S8(N64(0x800A7C20), 0);
    S32(N64(0x8008C514), L32(N64(0x8009837C)));
    S16(N64(0x8008C518), 0);
    S8(N64(0x8008C520), 0);
    S32(N64(0x800A6724), L32(N64(0x80098380)));
    SF(N64(0x800A6720), 60.0f);
    S32(sp + 0x10, L32(N64(0x8008C510)));
    S32(sp + 0x14, L32(N64(0x8008C514)));
    SF(sp + 0x18, 1.0f);
    g_mtxfPerspective(m, N64(0x800A6A58), L32(N64(0x800A6720)), L32(N64(0x800A6724)), sp, 0, 0);
    g_mtxfToMtx(m, N64(0x800A6BA8), 0, 0, sp, 0, 0);
    S32(N64(0x8008C52C), L32(m));
    S16(N64(0x8008C524), 0);
    S16(N64(0x8008C528), 0);
    return 0;
}
