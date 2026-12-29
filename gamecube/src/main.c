/* Start of the program: brings up the console, puts the game's memory in order and starts its first thread. */
#include <gccore.h>
#include <stdio.h>
#include <string.h>
#include "os.h"
#include "audio.h"
#include <tuxedo/ppc/exception.h>

extern F(g_mainproc);
extern void game_load_image(void);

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
    SYS_Report("stack:");
    for (int i = 0; i < 24 && sp > 0x80003000 && sp < 0x81800000 && !(sp & 3); i++) {
        SYS_Report(" %08x", (unsigned)L32(sp + 4));
        sp = L32(sp);
    }
    SYS_Report("\n");
    audio_out_stop();           /* or the last sound repeats for ever */
    libogc_panic(kind, c);
}

#ifdef OS_TRACE
/* Every second: where the game is, and the time used per picture. All threads if there are no new pictures. */
static void trace(void)
{
    static u32 last, pictures, waited, still;
    static u64 ticks[4], sound;
    if (os_fields - last < 60) return;
    u32 fields = os_fields - last, n = gfx_count - pictures;
    last = os_fields;
    pictures = gfx_count;
    u32 us[4], snd = (audio_ticks - sound) * 2 / 81;
    sound = audio_ticks;
    for (int i = 0; i < 4; i++) {
        us[i] = (os_ticks[i] - ticks[i]) * 2 / 81 / (n ? n : 1);
        ticks[i] = os_ticks[i];
    }
    if (n) snd /= n;
    SYS_Report("f%u: %u pictures in %u fields; us for each: game %u sound %u drawing %u other %u idle %u; rom: %u hits %u misses %u disc reads, waited %u ms\n",
               (unsigned)last, (unsigned)n, (unsigned)fields, (unsigned)(us[0] - snd), (unsigned)snd, (unsigned)us[1], (unsigned)us[2], (unsigned)us[3],
               (unsigned)rom_hits, (unsigned)rom_misses, (unsigned)rom_disc_reads, (unsigned)(rom_waited - waited));
    waited = rom_waited;
    if (n) still = 0;
    else if (++still % 10 == 3) os_report();
}
#endif

static void find_file(void)
{
    static char text[1400];
    while (!file_find()) {
        snprintf(text, sizeof text,
            "%s%s\n%s\n"
            "  Copy the disc image (dino.gcm, 70 MB) to an SD card (FAT32),\n"
            "  into its first folder or the folder dinosaur_planet. The fixed\n"
            "  ROM of the game (dino.z64, 64 MB) is good, too.\n"
            "  The adapter can be in slot B, slot A or serial port 2.\n\n"
            "  A: try again     Reset button: leave\n",
            *file_others ? "  These ROM files do not belong to this program:\n" : "  The game file is missing.\n", file_others, file_seen);
        os_message(text);
    }
}

int main(void)
{
    /* The game's 8 MB lie between our program and the heap. Before main the library has already taken memory for itself
       right behind the program, so what is free up to the game's memory (for os_rom.c) starts here, not at the end of
       the program. */
    u32 lo = (u32)SYS_GetArena1Lo();
    os_start_bar(2);
    free_low = lo;
    if (lo < N64_RAM_END) SYS_SetArena1Lo((void *)N64_RAM_END);
    else SYS_Report("main: the heap was used too early: %x\n", (unsigned)lo);
    libogc_panic = PPCExcptCurPanicFn;
    PPCExcptCurPanicFn = panic;

    game_load_image();
    /* what the boot code of the cartridge leaves behind */
    memset((void *)N64_RAM, 0, 0x400);
    S32(N64(0x80000300), 1);            /* osTvType: NTSC */
    S32(N64(0x80000308), 0xB0000000);   /* osRomBase */
    S32(N64(0x80000318), 0x800000);     /* osMemSize */
    memset((void *)N64(0x800A3D70), 0, 0x30600);

    SYS_Report("Dinosaur Planet for the GameCube\n");
    os_start_bar(3);
    os_init();
    os_start_bar(4);
    os_vi_init();
    os_message_only("  Looking for the game file on the SD card and the disc ...");
    find_file();
    os_start_bar(5);
    gfx_init();
    VIDEO_SetBlack(FALSE);              /* gfx_init shows an empty picture, so that the bars can be seen */
    VIDEO_Flush();
    os_start_bar(6);
    save_init();
    os_start_bar(7);
    rom_init();
    os_start_bar(8);

    g_mainproc(0, 0, 0, 0, N64(0x800A3D70) + 0x100, 0, 0);

    /* The rest of this thread's life: the memory card and the reset button */
    KThreadSetPrio(KThreadGetSelf(), KPRIO_SAVE);
    for (;;) {
        KThreadSleepMs(50);
        save_tick();
#ifdef OS_TRACE
        trace();
#endif
        if (SYS_ResetButtonDown()) {
            save_now();
            os_leave();
        }
    }
}
