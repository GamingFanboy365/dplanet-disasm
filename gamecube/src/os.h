/* The system layer: what replaces libultra. Interface for the graphics, the sound and main.c. */
#ifndef OS_H
#define OS_H
#include <tuxedo/thread.h>
#include "recomp.h"

/* Threads. The game's have the priorities 0-31 and 128-255; the kernel of libogc counts from 0 (first) to 127.
   Ours lie between them. Main program 10, loader 11, pads 12, scheduler 13, sound 14. */
#define KPRIO(p) ((p) < 32 ? 100 - 2 * (p) : 30 - (p) / 16)
#define KPRIO_GFX 79    /* draws before the main program goes on, but behind the loader */
#define KPRIO_DISC 75   /* reads for a thread that waits, at most between the scheduler and the pads */
#define KPRIO_SAVE 98

/* A function of the game that is not needed here */
#define STUB(name) F(name) { return 0; }

void os_init(void);
extern u32 free_low;
KThread *os_thread(KThreadFn fn, void *arg, u32 stack, int prio);   /* started at once */

/* With -DOS_TRACE the game prints where it is, with the time used per picture. */
#ifdef OS_TRACE
void os_report(void);       /* all threads */
extern u64 os_ticks[4];     /* time base ticks used by the threads of the game, the drawing thread, the rest, nobody */
extern u32 gfx_count;       /* pictures drawn */
#endif
void os_event(int event);   /* sends the message of osSetEventMesg; also from interrupts */
enum { EVENT_AI = 6, EVENT_SI = 5, EVENT_SP = 4, EVENT_DP = 9 };

void os_vi_init(void);      /* VIDEO_Init with a mode of 60 fields, black */
extern vu32 os_fields;      /* fields shown since the start */

/* Written by the graphics and the sound (gfx.h, audio.h); empty ones here until they exist. */
void gfx_init(void);
void gfx_run(u32 list);             /* the whole display list; in a thread of its own */
void gfx_swap(u32 frame_buffer);    /* osViSwapBuffer: call VIDEO_SetNextFramebuffer, not VIDEO_Flush */
int audio_task(u32 ostask);         /* in the scheduler's thread */

/* A text on the screen instead of a picture (os_screen.c) */
void os_fatal(const char *text) __attribute__((noreturn));  /* only the reset button helps; any thread */
void os_notice(const char *text);       /* over the picture of the game; any thread */
void os_warning(const char *text, int seconds);     /* the same while the game goes on, two or three lines */
void os_draw_warning(void *fb, u32 width);          /* for the graphics: puts it on a finished picture */
void os_message(const char *text);      /* returns when A is pressed; before the game runs */
void os_message_later(const char *text);    /* seen only if the step takes long */
void os_start_step(int n);              /* 2 to 8, 0 when there is a picture: shows where the start stops */
void os_leave(void);                    /* back to the loader, or a reset */

/* The data of the game: 74 files (config/files.txt) on the disc or in our image of it on an SD card (os_file.c). Blocks of
   them stay in ARAM (all 16 MB belong to this cache) and behind our program (os_rom.c). The game knows the files by number
   and calculates with addresses as in the cartridge, so the files get addresses one behind the other, each from a new block on. */
#define FILES 74
#define FILE_BLOCK 0x2000u
#define FILE_SPACE_MAX 0x8000000u                   /* 128 MB; the game's files have 62 */
u32 file_address(u32 file);
u32 file_size(u32 file);
u32 file_space(void);                               /* the first address behind all files */
int file_find(void);                                /* 1: found; can be called again */
extern char file_others[], file_seen[];             /* for the screen: images that do not fit, what is where */
int file_sd_found(void);
int file_on_disc(void);
int file_slot_has_sd(int slot);                     /* never use such a slot as a memory card */
int file_read(void *to, u32 at, u32 size);          /* multiples of FILE_BLOCK; 0: error */
int file_start_count(void);                         /* blocks in START.bin, the ones the game needs first; 0 without it */
int file_start_part(void);                          /* so many of them come before the first picture */
int file_start_read(void *to, u32 first, u32 n, u32 *at);   /* at: the address of each, 0: do not use it; 0: error */
int file_again(void);                              /* after an error; 0: it is no use */
int file_load_save(void *to, u32 size, int newer);  /* newer: the file that was not finished */
int file_save_step(const u8 *from, u32 size);

void rom_init(void);        /* after file_find */
void rom_field(void);       /* once per field, in the interrupt */
void rom_read(void *to, u32 at, u32 size);          /* waits; any thread */
int rom_read_cached(void *to, u32 at, u32 size);    /* only if it is in the cache; else asks for it and returns 0 */
int rom_save_to_sd(const u8 *from, u32 size);       /* waits; the thread that reads the card also writes it */
extern u32 rom_hits, rom_misses, rom_disc_reads, rom_waited;     /* waited: ms */

/* The save chip (128 KB of flash memory), kept on a memory card. */
void save_init(void);       /* reads the card; before rom_init */
void save_tick(void);       /* writes it, some time after the last change; may take long */
void save_now(void);        /* the same, at once */
void flash_command(u32 at, u32 value);
u32 flash_status(void);
void flash_dma(u32 at, u32 ram, u32 size, int write);
#endif
