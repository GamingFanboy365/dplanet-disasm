/* The ROM: 64 MB on the disc, of which the blocks used last stay in the 16 MB of ARAM.
   A thread of its own reads the disc. While there is nothing else to do it fills the rest of the ARAM with what the
   game needs again and again. */
#include <gccore.h>
#include <ogc/aram.h>
#include <ogc/dvd.h>
#include <string.h>
#include "os.h"

#define ROM_SIZE 0x4000000u
#define SHIFT 15
#define BLOCK (1u << SHIFT)
#define BLOCKS (ROM_SIZE >> SHIFT)
#define SLOTS 511           /* the first 16 KB of ARAM belong to the system */
#define PER_READ 4          /* blocks in one go: reading 128 KB takes no longer than finding them */
#define PIECE 4096u         /* copied with interrupts off: about 60 us */
#define NONE 0xFFFF

static u16 slot_of[BLOCKS];
static struct { u16 block; u32 used; } slots[SLOTS];
static u32 uses;
static u8 staging[BLOCK * PER_READ] ATTRIBUTE_ALIGN(32);
static u8 bounce[PIECE + 32] ATTRIBUTE_ALIGN(32);
static s64 on_disc;
u32 rom_hits, rom_misses, rom_disc_reads;

/* Somebody waits for the blocks first..last. Lies on the stack of the thread that waits. */
typedef struct Request { struct Request *next; u16 first, last; int prio; } Request;
static Request *requests;
static KThrQueue disc_queue, done_queue;
static u32 hints[16], hint_in, hint_out;    /* blocks wanted soon; nobody waits */

/* File numbers of the ROM (config/files.txt) that are read ahead, in this order */
static const u8 early[] = { 70, 1, 47, 52, 65, 66, 71, 72, 53, 54, 3 };
static u32 early_file, early_block, early_end;
static u32 last_request;

static u32 aram(u32 slot) { return (slot << SHIFT) + BLOCK; }

/* Interrupts are off, so nobody else can use the ARAM or change the table meanwhile. */
static void aram_copy(u32 dir, void *ram, u32 at, u32 size)
{
    AR_StartDMA(dir, (u32)ram, at, size);
    while (AR_GetDMAStatus()) ;
}

/* A piece out of one block; 0 if the block is not there */
static int copy_piece(u8 *to, u32 at, u32 size)
{
    u32 irq = PPCIrqLockByMsr(), slot = slot_of[at >> SHIFT];
    if (slot == NONE) {
        PPCIrqUnlockByMsr(irq);
        return 0;
    }
    slots[slot].used = ++uses;
    u32 from = aram(slot) + (at & (BLOCK - 1)), skip = from & 31, len = (skip + size + 31) & ~31u;
    if (!skip && !((u32)to & 31) && !(size & 31)) {
        DCInvalidateRange(to, size);
        aram_copy(AR_ARAMTOMRAM, to, from, size);
    } else {
        DCInvalidateRange(bounce, len);
        aram_copy(AR_ARAMTOMRAM, bounce, from - skip, len);
        memcpy(to, bounce + skip, size);
    }
    PPCIrqUnlockByMsr(irq);
    return 1;
}

static u32 piece(u32 at, u32 size)
{
    u32 n = PIECE - (at & (PIECE - 1));
    return n < size ? n : size;
}

void rom_read(void *to, u32 at, u32 size)
{
    u8 *p = to;
    if (at >= ROM_SIZE || size > ROM_SIZE - at) {
        SYS_Report("rom: %x + %x is outside\n", (unsigned)at, (unsigned)size);
        memset(to, 0, size);
        return;
    }
    int missed = 0;
    while (size) {
        u32 n = piece(at, size);
        if (copy_piece(p, at, n)) {
            p += n;
            at += n;
            size -= n;
            continue;
        }
        missed = 1;
        Request r = { 0, at >> SHIFT, (at + size - 1) >> SHIFT, KThreadGetSelf()->prio };
        u32 irq = PPCIrqLockByMsr();
        Request **q = &requests;
        while (*q && (*q)->prio <= r.prio) q = &(*q)->next;
        r.next = *q;
        *q = &r;
        KThrQueueUnblockOneByValue(&disc_queue, 1);
        KThrQueueBlock(&done_queue, (u32)&r);
        PPCIrqUnlockByMsr(irq);
    }
    if (missed) rom_misses++;
    else rom_hits++;
}

int rom_read_cached(void *to, u32 at, u32 size)
{
    if (at >= ROM_SIZE || size > ROM_SIZE - at) return 0;
    for (u32 b = at >> SHIFT; b <= (at + size - 1) >> SHIFT; b++)
        if (slot_of[b] == NONE) {
            u32 irq = PPCIrqLockByMsr();
            if (hint_in - hint_out < 16) hints[hint_in++ & 15] = b;
            KThrQueueUnblockOneByValue(&disc_queue, 1);
            PPCIrqUnlockByMsr(irq);
            return 0;
        }
    rom_read(to, at, size);
    return 1;
}

/* ---- Disc ---- */
static u32 find_file(const char *name)
{
    u32 *fst = *(u32 **)0x80000038;
    if (!fst) return 0;
    const char *names = (const char *)(fst + 3 * fst[2]);
    for (u32 i = 1; i < fst[2]; i++)
        if (!(fst[3 * i] >> 24) && !strcmp(names + (fst[3 * i] & 0xFFFFFF), name)) return fst[3 * i + 1];
    return 0;
}

static void disc_read(void *to, u32 at, u32 size)
{
    static dvdcmdblk cmd;
    for (int tries = 0;; tries++) {
        DCInvalidateRange(to, size);
        if (DVD_ReadPrio(&cmd, to, size, on_disc + at, 2) == (s32)size) return;
        if (!tries) SYS_Report("rom: cannot read the disc at %x\n", (unsigned)at);
        KThreadSleepMs(500);
        if (tries > 1) DVD_Mount();     /* the cover was open */
    }
}

/* A slot nobody uses, or the one that was not used for the longest time */
static u32 free_slot(void)
{
    u32 best = 0;
    for (u32 i = 0; i < SLOTS; i++) {
        if (slots[i].block == NONE) return i;
        if ((s32)(slots[i].used - slots[best].used) < 0) best = i;
    }
    return best;
}

static void load_blocks(u32 first, u32 n)
{
    disc_read(staging, first << SHIFT, n << SHIFT);
    rom_disc_reads++;
    for (u32 b = first; b < first + n; b++) {
        u8 *from = staging + ((b - first) << SHIFT);
        u32 irq = PPCIrqLockByMsr();
        if (slot_of[b] != NONE) {
            PPCIrqUnlockByMsr(irq);
            continue;
        }
        u32 slot = free_slot();
        if (slots[slot].block != NONE) slot_of[slots[slot].block] = NONE;
        slots[slot].block = NONE;
        slots[slot].used = ++uses;
        PPCIrqUnlockByMsr(irq);
        DCFlushRange(from, BLOCK);
        for (u32 i = 0; i < BLOCK; i += PIECE) {
            irq = PPCIrqLockByMsr();
            aram_copy(AR_MRAMTOARAM, from + i, aram(slot) + i, PIECE);
            PPCIrqUnlockByMsr(irq);
        }
        slots[slot].block = b;
        slot_of[b] = slot;
    }
}

/* Missing blocks from "first" on, not more than up to "last" and what fits */
static u32 missing_run(u32 first, u32 last)
{
    u32 n = 0;
    while (n < PER_READ && first + n <= last && slot_of[first + n] == NONE) n++;
    return n;
}

/* The next block that is read ahead, as long as there is unused ARAM */
static u32 early_next(void)
{
    if (slots[SLOTS - 1].block != NONE) return NONE;
    for (;;) {
        while (early_block < early_end) {
            if (slot_of[early_block] == NONE) return early_block;
            early_block++;
        }
        if (early_file == sizeof early) return NONE;
        u32 span[2], at = 0xA4970 + 4 + 4 * early[early_file];
        if (!copy_piece((u8 *)span, at, 8)) return at >> SHIFT;     /* the file table first */
        early_file++;
        early_block = (0xA4AA0 + span[0]) >> SHIFT;
        early_end = (0xA4AA0 + span[1] + BLOCK - 1) >> SHIFT;
    }
}

static sptr disc_thread(void *arg)
{
    (void)arg;
    for (;;) {
        u32 irq = PPCIrqLockByMsr();
        Request *r = requests;
        if (r) {
            u32 first = r->first, last = r->last;
            while (first <= last && slot_of[first] != NONE) first++;
            u32 n = missing_run(first, last);
            if (!n) {
                requests = r->next;
                KThrQueueUnblockOneByValue(&done_queue, (u32)r);
                PPCIrqUnlockByMsr(irq);
                continue;
            }
            PPCIrqUnlockByMsr(irq);
            last_request = os_fields;
            if (n < 2 && first + 1 < BLOCKS && slot_of[first + 1] == NONE) n = 2;   /* files are read from front to back */
            load_blocks(first, n);
            continue;
        }
        if (hint_in != hint_out) {
            u32 b = hints[hint_out++ & 15];
            PPCIrqUnlockByMsr(irq);
            if (slot_of[b] == NONE) load_blocks(b, b + 1 < BLOCKS && slot_of[b + 1] == NONE ? 2 : 1);
            continue;
        }
        if (slots[SLOTS - 1].block != NONE) {
            KThrQueueBlock(&disc_queue, 1);
            PPCIrqUnlockByMsr(irq);
            continue;
        }
        if (os_fields - last_request < 10) {
            KThrQueueBlock(&disc_queue, 1);     /* rom_field looks again */
            PPCIrqUnlockByMsr(irq);
            continue;
        }
        PPCIrqUnlockByMsr(irq);
        u32 b = early_next();
        if (b != NONE) load_blocks(b, b + 1 < BLOCKS && slot_of[b + 1] == NONE ? 2 : 1);
        else {
            irq = PPCIrqLockByMsr();
            if (!requests && hint_in == hint_out) KThrQueueBlock(&disc_queue, 1);
            PPCIrqUnlockByMsr(irq);
        }
    }
    return 0;
}

/* interrupt, once per field */
void rom_field(void)
{
    if (slots[SLOTS - 1].block == NONE) KThrQueueUnblockOneByValue(&disc_queue, 1);
}

void rom_init(void)
{
    memset(slot_of, 0xFF, sizeof slot_of);
    for (int i = 0; i < SLOTS; i++) slots[i].block = NONE;
    if (!AR_CheckInit()) AR_Init(NULL, 0);
    DVD_Init();
    DVD_Mount();
    on_disc = find_file("dino.z64");
    if (!on_disc) SYS_Report("rom: no dino.z64 on the disc\n");
    os_thread(disc_thread, 0, 0x4000, KPRIO_DISC);
}

/* ---- The functions of the game ---- */
extern F(g_osSendMesg);

STUB(g_osCreatePiManager)
STUB(g_osEPiLinkHandle)

/* from the cartridge, any size: the original waits for pieces of 20 KB */
F(g_fsReadRom)
{
    if ((s32)a2 > 0) rom_read((void *)a1, a0, a2);
    return 0;
}

/* block, priority, direction, address, ram, size, queue. Only the sound still comes here. It starts the transfer and
   goes on, so it must not wait for the disc: what is not in the cache is silent and there the next time. */
F(g_osPiStartDma)
{
    u32 ram = ARG(4), size = ARG(5), queue = ARG(6);
    if (!rom_read_cached((void *)ram, a3, size)) memset((void *)ram, 0, size);
    S32(a0 + 4, queue);
    S32(a0 + 8, ram);
    S32(a0 + 0xC, a3);
    S32(a0 + 0x10, size);
    return g_osSendMesg(queue, a0, 0, 0, sp - 32, 0, 0);
}

/* The save chip hangs on the same bus. */
F(g_osEPiStartDma)
{
    flash_dma(L32(a1 + 0xC), L32(a1 + 8), L32(a1 + 0x10), a2);
    return g_osSendMesg(L32(a1 + 4), a1, 0, 0, sp - 32, 0, 0);
}
F(g_osEPiWriteIo)
{
    flash_command(a1, a2);
    return 0;
}
F(g_osEPiReadIo)
{
    S32(a2, flash_status());
    return 0;
}
