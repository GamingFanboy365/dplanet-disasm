/* Start of the program: brings up the console, puts the game's memory in order and starts its first thread. */
#include <gccore.h>
#include <string.h>
#include "os.h"
#include <tuxedo/ppc/exception.h>

extern F(g_mainproc);

/* A fault: a report with the functions that led there (addresses for addr2line), then libogc's screen */
static PPCExcptPanicFn libogc_panic;
static void panic(unsigned kind, PPCContext *c)
{
    KThread *k = KThreadGetSelf();
    SYS_Report("\nfault %u at %08x lr %08x dar %08x dsisr %08x msr %08x thread %08x (%d)\n", kind, (unsigned)c->pc, (unsigned)c->lr,
               (unsigned)PPCMfspr(19), (unsigned)PPCMfspr(18), (unsigned)c->msr, (unsigned)k->user, k->prio);
    for (int i = 0; i < 32; i += 8)
        SYS_Report("r%-2d %08x %08x %08x %08x %08x %08x %08x %08x\n", i, (unsigned)c->gpr[i], (unsigned)c->gpr[i + 1], (unsigned)c->gpr[i + 2],
                   (unsigned)c->gpr[i + 3], (unsigned)c->gpr[i + 4], (unsigned)c->gpr[i + 5], (unsigned)c->gpr[i + 6], (unsigned)c->gpr[i + 7]);
    u32 sp = c->gpr[1];
    SYS_Report("DBG %08x %08x %08x %08x\n", (unsigned)L32(0x808A7DB0), (unsigned)L32(0x808A7DB8), (unsigned)L32(0x808A7DBC), (unsigned)L32(0x808A7FA8));
    SYS_Report("stack:");
    for (int i = 0; i < 24 && sp > 0x80003000 && sp < 0x81800000 && !(sp & 3); i++) {
        SYS_Report(" %08x", (unsigned)L32(sp + 4));
        sp = L32(sp);
    }
    SYS_Report("\n");
    libogc_panic(kind, c);
}

#define OS_TRACE
extern u32 gfx_count;
int main(void)
{
    /* The game's 8 MB lie between our program and the heap. */
    u32 lo = (u32)SYS_GetArena1Lo();
    if (lo < N64_RAM_END) SYS_SetArena1Lo((void *)N64_RAM_END);
    else SYS_Report("main: the heap was used too early: %x\n", (unsigned)lo);
    libogc_panic = PPCExcptCurPanicFn;
    PPCExcptCurPanicFn = panic;

    /* what the boot code of the cartridge leaves behind */
    memset((void *)N64_RAM, 0, 0x400);
    S32(N64(0x80000300), 1);            /* osTvType: NTSC */
    S32(N64(0x80000308), 0xB0000000);   /* osRomBase */
    S32(N64(0x80000318), 0x800000);     /* osMemSize */
    memset((void *)N64(0x800A3D70), 0, 0x30600);

    SYS_Report("Dinosaur Planet for the GameCube\n");
    os_init();
    os_vi_init();
    rom_init();
    save_init();

    g_mainproc(0, 0, 0, 0, N64(0x800A3D70) + 0x100, 0, 0);

    /* The rest of this thread's life: the memory card and the reset button */
    KThreadSetPrio(KThreadGetSelf(), KPRIO_SAVE);
    for (;;) {
        KThreadSleepMs(100);
        save_tick();
#ifdef OS_TRACE
        static int tick;
        if (++tick % 50 == 0) {
            SYS_Report("\nfield %u, pictures %u, rom: %u hits %u misses %u disc reads\n", (unsigned)os_fields, (unsigned)gfx_count, (unsigned)rom_hits, (unsigned)rom_misses, (unsigned)rom_disc_reads);
            os_report();
        }
#endif
        if (SYS_ResetButtonDown()) SYS_ResetSystem(SYS_HOTRESET, 0, FALSE);
    }
}
