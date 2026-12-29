/* The files of the game, 62 MB, of which the blocks used last stay in the 16 MB of ARAM and in the memory between our
   program and the game's (3 MB). A thread of its own reads the file. While there is nothing else to do it fills the
   rest of the cache with what the game needs again and again. */
#include <gccore.h>
#include <ogc/aram.h>
#include <string.h>
#include <ogc/lwp_watchdog.h>
#include "os.h"

#define SHIFT 13
#define BLOCK (1u << SHIFT)
#define BLOCKS (FILE_SPACE_MAX >> SHIFT)
#define ARAM_START 0x4000u          /* the first 16 KB of ARAM belong to the system */
#define IN_ARAM ((0x1000000u - ARAM_START) >> SHIFT)
#define SLOTS (IN_ARAM + 512)
#define PER_READ 16                 /* blocks in one go */
#define PIECE 4096u                 /* copied with interrupts off: about 60 us */
#define NONE 0xFFFF
#define KPRIO_IDLE 101              /* behind everything */

static u16 slot_of[BLOCKS];
static struct { u16 block; u32 used; } slots[SLOTS];
static u32 num_slots;
u32 free_low;                       /* main: the first byte that neither the program nor the library uses */
#define RAM_SLOTS ((u8 *)((free_low + 31) & ~31u))
static u32 uses;
static u8 staging[BLOCK * PER_READ] ATTRIBUTE_ALIGN(32);
static u8 bounce[PIECE + 32] ATTRIBUTE_ALIGN(32);
/* Finding a place on the disc takes 0.1 s, as long as reading 250 KB. An SD card finds everything at once, but the
   processor has to fetch every byte. */
static u32 ahead;
u32 rom_hits, rom_misses, rom_disc_reads, rom_waited;

/* Somebody waits for the blocks first..last. Lies on the stack of the thread that waits. */
typedef struct Request { struct Request *next; u16 first, last; int prio; vu8 done; } Request;
static Request *requests;
static KThread *reader;
static KThrQueue work_queue, done_queue;
static u32 hints[16], hint_in, hint_out;    /* blocks wanted soon; nobody waits */
static const u8 *save_from;
static u32 save_size;
static int save_result;

/* The numbers of the files (config/files.txt) that are read ahead, in this order */
static const u8 early[] = { 70, 1, 47, 52, 65, 66, 71, 72, 53, 54, 3 };
static u32 early_file, early_block, early_end;
static u32 last_request;

static u32 aram(u32 slot) { return (slot << SHIFT) + ARAM_START; }
static u8 *ram(u32 slot) { return RAM_SLOTS + ((slot - IN_ARAM) << SHIFT); }

/* Interrupts are off, so nobody else can use the ARAM or change the table meanwhile. */
static void aram_copy(u32 dir, void *mem, u32 at, u32 size)
{
    AR_StartDMA(dir, (u32)mem, at, size);
    for (u64 start = gettime(); AR_GetDMAStatus();)
        if (gettime() - start > PPCMsToTicks(1000)) {
            SYS_Report("rom: the sound memory does not answer\n");
            __builtin_trap();           /* the crash screen, instead of a picture that stands still for ever */
        }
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
    if (slot >= IN_ARAM) {
        memcpy(to, ram(slot) + (at & (BLOCK - 1)), size);
        PPCIrqUnlockByMsr(irq);
        return 1;
    }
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

/* The reader works for the first of those who wait: before them, but behind the scheduler and the sound. */
static void set_reader(void)
{
    int prio = requests ? requests->prio - 1 : KPRIO_IDLE;
    KThreadSetPrio(reader, prio < KPRIO_DISC ? KPRIO_DISC : prio);
}

/* For tools/start_blocks.py: each block that the game uses, once, with the number of the picture */
static void note_blocks(u32 at, u32 size)
{
#ifdef OS_BLOCKS
    static u8 noted[BLOCKS];
    for (u32 b = at >> SHIFT; size && b <= (at + size - 1) >> SHIFT; b++)
        if (!noted[b]) noted[b] = 1, SYS_Report("block %u %u\n", (unsigned)gfx_count, (unsigned)b);
#else
    (void)at; (void)size;
#endif
}

void rom_read(void *to, u32 at, u32 size)
{
    u8 *p = to;
    if (at < FILE_BLOCK || at >= file_space() || size > file_space() - at) {
        SYS_Report("rom: %x + %x is outside\n", (unsigned)at, (unsigned)size);
        memset(to, 0, size);
        return;
    }
    note_blocks(at, size);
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
        u64 start = PPCGetTickCount();
        Request r = { 0, at >> SHIFT, (at + size - 1) >> SHIFT, KThreadGetSelf()->prio, 0 };
        u32 irq = PPCIrqLockByMsr();
        Request **q = &requests;
        while (*q && (*q)->prio <= r.prio) q = &(*q)->next;
        r.next = *q;
        *q = &r;
        set_reader();
        KThrQueueUnblockOneByValue(&work_queue, 1);
        /* the reader goes first, and with an SD card it can be finished before it gives the processor back */
        while (!r.done) KThrQueueBlock(&done_queue, (u32)&r);
        PPCIrqUnlockByMsr(irq);
        rom_waited += (u32)(PPCGetTickCount() - start) / 40500;
    }
    if (missed) rom_misses++;
    else rom_hits++;
}

int rom_read_cached(void *to, u32 at, u32 size)
{
    if (at < FILE_BLOCK || at >= file_space() || size > file_space() - at) return 0;
    note_blocks(at, size);
    for (u32 b = at >> SHIFT; b <= (at + size - 1) >> SHIFT; b++)
        if (slot_of[b] == NONE) {
            u32 irq = PPCIrqLockByMsr();
            if (hint_in - hint_out < 16) hints[hint_in++ & 15] = b;
            KThrQueueUnblockOneByValue(&work_queue, 1);
            PPCIrqUnlockByMsr(irq);
            return 0;
        }
    rom_read(to, at, size);
    return 1;
}

int rom_save_to_sd(const u8 *from, u32 size)
{
    u32 irq = PPCIrqLockByMsr();
    save_from = from;
    save_size = size;
    KThrQueueUnblockOneByValue(&work_queue, 1);
    while (save_from) KThrQueueBlock(&done_queue, 1);
    PPCIrqUnlockByMsr(irq);
    return !save_result;
}

/* ---- The thread that reads ---- */

/* An empty slot, or the one that was not used for the longest time */
static u32 free_slot(void)
{
    u32 best = 0;
    for (u32 i = 0; i < num_slots; i++) {
        if (slots[i].block == NONE) return i;
        if ((s32)(slots[i].used - slots[best].used) < 0) best = i;
    }
    return best;
}

static void store_block(u32 b, const u8 *from)
{
    if (slot_of[b] != NONE) return;
    u32 slot = free_slot(), irq = PPCIrqLockByMsr();
    if (slots[slot].block != NONE) slot_of[slots[slot].block] = NONE;
    slots[slot].block = NONE;
    slots[slot].used = ++uses;
    PPCIrqUnlockByMsr(irq);
    if (slot >= IN_ARAM) memcpy(ram(slot), from, BLOCK);
    else {
        DCFlushRange((void *)from, BLOCK);
        for (u32 i = 0; i < BLOCK; i += PIECE) {
            irq = PPCIrqLockByMsr();
            aram_copy(AR_MRAMTOARAM, (void *)(from + i), aram(slot) + i, PIECE);
            PPCIrqUnlockByMsr(irq);
        }
    }
    irq = PPCIrqLockByMsr();
    slots[slot].block = b;
    slot_of[b] = slot;
    PPCIrqUnlockByMsr(irq);
}

/* START.bin on the disc has copies of the blocks that the game needs first, from many files, in one piece: reading them one by one
   takes the disc drive several seconds. Up to the first picture they are read before the game starts, the rest while
   the logos are shown. Whatever is missing or wrong there comes from the files themselves. */
static u32 start_next, start_count;
static void load_start(void)
{
    u32 at[PER_READ], n = start_count - start_next;
    if (n > PER_READ) n = PER_READ;
    if (!file_start_read(staging, start_next, n, at)) {
        start_next = start_count;
        return;
    }
    start_next += n;
    rom_disc_reads++;
    for (u32 i = 0; i < n; i++)
        if (at[i]) store_block(at[i] >> SHIFT, staging + (i << SHIFT));
}

static void load_blocks(u32 first, u32 n)
{
    for (int tries = 0; !file_read(staging, first << SHIFT, n << SHIFT); tries++) {
        if (!(tries & 15)) SYS_Report("rom: cannot read at %x\n", (unsigned)first << SHIFT);
        if (!file_again()) os_fatal("  The disc cannot be read any more.\n");
        if (requests && tries > 1 && !(tries & 3)) os_notice("The game cannot be read.\n  Is the SD card still in its slot?");
        KThreadSleepMs(300);
    }
    rom_disc_reads++;
    for (u32 i = 0; i < n; i++) store_block(first + i, staging + (i << SHIFT));
}

/* How many blocks from "first" on are missing, up to "last" */
static u32 missing_run(u32 first, u32 last)
{
    u32 n = 0;
    while (n < PER_READ && first + n <= last && first + n < file_space() >> SHIFT && slot_of[first + n] == NONE) n++;
    return n;
}

static u32 without_hurry(u32 b) { return missing_run(b, b + (ahead > 4 ? ahead : 4) - 1); }

static int full(void) { return slots[num_slots - 1].block != NONE; }

/* The next block that is read ahead, as long as there is unused space */
static u32 early_next(void)
{
    if (full()) return NONE;
    for (;;) {
        while (early_block < early_end) {
            if (slot_of[early_block] == NONE) return early_block;
            early_block++;
        }
        if (early_file == sizeof early) return NONE;
        u32 file = early[early_file++];
        early_block = file_address(file) >> SHIFT;
        early_end = (file_address(file) + file_size(file) + BLOCK - 1) >> SHIFT;
    }
}

/* What the first one in the queue waits for. Returns 0 if nobody waits. */
static int serve_request(void)
{
    u32 irq = PPCIrqLockByMsr();
    Request *r = requests;
    if (!r) {
        PPCIrqUnlockByMsr(irq);
        return 0;
    }
    u32 first = r->first, last = r->last;
    while (first <= last && slot_of[first] != NONE) first++;
    u32 n = missing_run(first, last);
    if (!n) {
        requests = r->next;
        r->done = 1;
        KThrQueueUnblockOneByValue(&done_queue, (u32)r);
        set_reader();
        PPCIrqUnlockByMsr(irq);
        return 1;
    }
    PPCIrqUnlockByMsr(irq);
    last_request = os_fields;
    if (n < ahead) n = missing_run(first, first + ahead - 1);       /* files are read from front to back */
    load_blocks(first, n);
    irq = PPCIrqLockByMsr();
    if (hint_in == hint_out && first + n < file_space() >> SHIFT) hints[hint_in++ & 15] = first + n;   /* what follows, without hurry */
    PPCIrqUnlockByMsr(irq);
    return 1;
}

static sptr reader_thread(void *arg)
{
    (void)arg;
    for (;;) {
        if (serve_request()) continue;
        if (hint_in != hint_out) {
            u32 b = hints[hint_out++ & 15], n = without_hurry(b);
            if (n) load_blocks(b, n);
            continue;
        }
        if (start_next < start_count) {
            load_start();
            continue;
        }
        if (save_from) {
            save_result = file_save_step(save_from, save_size);
            if (save_result != 1) {
                save_from = 0;
                KThrQueueUnblockOneByValue(&done_queue, 1);
            }
            continue;
        }
        if (os_fields - last_request >= 10) {
            u32 b = early_next();
            if (b != NONE) {
                load_blocks(b, without_hurry(b));
                continue;
            }
        }
        u32 irq = PPCIrqLockByMsr();
        if (!requests && hint_in == hint_out && !save_from) KThrQueueBlock(&work_queue, 1);     /* rom_field looks again */
        PPCIrqUnlockByMsr(irq);
    }
    return 0;
}

/* interrupt, once per field */
void rom_field(void)
{
    if (reader && !full()) KThrQueueUnblockOneByValue(&work_queue, 1);
}

void rom_init(void)
{
    memset(slot_of, 0xFF, sizeof slot_of);
    num_slots = IN_ARAM;
    if (free_low && (u32)RAM_SLOTS < N64_RAM) num_slots += (N64_RAM - (u32)RAM_SLOTS) >> SHIFT;
    if (num_slots > SLOTS) num_slots = SLOTS;
    for (int i = 0; i < SLOTS; i++) slots[i].block = NONE;
    if (!AR_CheckInit()) AR_Init(NULL, 0);
    ahead = file_on_disc() ? 8 : 1;
    start_count = file_start_count();
    while (start_next < start_count && start_next < file_start_part()) load_start();
    reader = os_thread(reader_thread, 0, 0x8000, KPRIO_IDLE);    /* set_reader raises it as long as somebody waits */
}

/* ---- The functions of the game ---- */
extern F(g_osSendMesg);

STUB(g_osCreatePiManager)
STUB(g_osEPiLinkHandle)

/* ---- Files: the table comes from the disc, not from the ROM ---- */
extern F(g_mmAlloc);

STUB(g_fsInit)
F(g_romFileAddress) { return a0 < FILES ? file_address(a0) + a1 : 0; }
F(g_romFileSize) { return a0 < FILES ? file_size(a0) : 0; }
F(g_romLoadFileTo)
{
    if (a0 >= FILES) return 0;
    rom_read((void *)a1, file_address(a0), file_size(a0));
    return file_size(a0);
}
F(g_romLoadFile)
{
    u32 to = a0 < FILES ? g_mmAlloc(file_size(a0), 0x7F7F7FFF, 0, 0, sp - 0x28, 0, 0) : 0;
    if (to) rom_read((void *)to, file_address(a0), file_size(a0));
    return to;
}
/* file, where to, from where in the file, size */
F(g_romReadFilePart)
{
    if (a0 >= FILES || !a3) return 0;
    if ((s32)a3 > 0) rom_read((void *)a1, file_address(a0) + a2, a3);
    return a3;
}

/* by address, any size: the original waits for pieces of 20 KB */
F(g_fsReadRom)
{
    if ((s32)a2 > 0) rom_read((void *)a1, a0, a2);
    return 0;
}

/* block, priority, direction, address, ram, size, queue. Only the sound still comes here. It starts the transfer and
   goes on, so it must not wait: what is not in the cache is silent and there the next time. */
F(g_osPiStartDma)
{
    u32 to = ARG(4), size = ARG(5), queue = ARG(6);
    if (!rom_read_cached((void *)to, a3, size)) memset((void *)to, 0, size);
    S32(a0 + 4, queue);
    S32(a0 + 8, to);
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
