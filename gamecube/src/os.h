/* The system layer: what replaces libultra. Interface for the graphics, the sound and main.c. */
#ifndef OS_H
#define OS_H
#include <tuxedo/thread.h>
#include "recomp.h"

/* Threads. The game's have the priorities 0-31 and 128-255; the kernel of libogc counts from 0 (first) to 127.
   Ours lie between them. Main program 10, loader 11, pads 12, scheduler 13, sound 14. */
#define KPRIO(p) ((p) < 32 ? 100 - 2 * (p) : 30 - (p) / 16)
#define KPRIO_GFX 79    /* draws before the main program goes on, but behind the loader */
#define KPRIO_DISC 73   /* between the scheduler and the sound */
#define KPRIO_SAVE 98

/* A function of the game that is not needed here */
#define STUB(name) F(name) { return 0; }

void os_init(void);
KThread *os_thread(KThreadFn fn, void *arg, u32 stack, int prio);   /* started at once */
void os_report(void);        /* prints the threads, for tests */
void os_event(int event);   /* sends the message of osSetEventMesg; also from interrupts */
enum { EVENT_AI = 6, EVENT_SI = 5, EVENT_SP = 4, EVENT_DP = 9 };

void os_vi_init(void);      /* VIDEO_Init with a mode of 60 fields, black */
extern vu32 os_fields;      /* fields shown since the start */

/* Written by the graphics and the sound (gfx.h, audio.h); empty ones here until they exist. */
void gfx_init(void);
void gfx_run(u32 list);             /* the whole display list; in a thread of its own */
void gfx_swap(u32 frame_buffer);    /* osViSwapBuffer: call VIDEO_SetNextFramebuffer, not VIDEO_Flush */
int audio_task(u32 ostask);         /* in the scheduler's thread */

/* The ROM: file dino.z64 on the disc, blocks of it in ARAM (all 16 MB belong to this cache). */
void rom_init(void);
void rom_field(void);        /* once per field, in the interrupt */
void rom_read(void *to, u32 at, u32 size);          /* waits; any thread */
int rom_read_cached(void *to, u32 at, u32 size);    /* only if it is in the cache; else asks for it and returns 0 */
extern u32 rom_hits, rom_misses, rom_disc_reads;

/* The save chip (128 KB of flash memory), kept on a memory card. */
void save_init(void);       /* reads the card */
void save_tick(void);       /* writes it, some time after the last change; may take long */
void flash_command(u32 at, u32 value);
u32 flash_status(void);
void flash_dma(u32 at, u32 ram, u32 size, int write);
#endif
