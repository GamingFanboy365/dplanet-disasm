/* Sound: the RSP's sound program (audio.c) and the audio output (audio_out.c). */
#ifndef AUDIO_H
#define AUDIO_H
#include "recomp.h"

/* Looks at an OSTask of the game. Runs it and returns 1 if it is a sound task (type 2), else returns 0. */
int audio_task(u32 ostask);
/* Runs a list of sound commands. All results lie in game memory when it returns. */
void audio_run(u32 list, u32 bytes);

/* Starts the output. The first buffer of the game does it too. */
void audio_out_init(void);
/* Stops the output until audio_out_init is called again. SYS_ResetSystem does it by itself; a crash screen
   should call it, because the DMA repeats its last block for ever when interrupts are off. */
void audio_out_stop(void);
/* Bytes that are left of the buffer the N64 would be playing now (its register AI_LEN). */
u32 audio_out_left(void);

/* For tests: buffers that did not fit, times the output ran dry, time base ticks spent on sound tasks. */
extern u32 audio_dropped, audio_underruns;
extern u64 audio_ticks;
#endif
