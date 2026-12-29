/* Where the game file (the ROM image, 64 MB) comes from: an SD card in a memory card slot or at serial port 2, or the
   disc. On a card it can also lie in our own disc image (.gcm): a loader that starts such an image from a card redirects only
   the disc functions of Nintendo's library, so we read the image ourselves. Until the reading thread of os_rom.c runs, the main thread calls these functions, after that only that thread. */
#include <gccore.h>
#include <dirent.h>
#include <fat.h>
#include <fcntl.h>
#include <stdio.h>
#include <string.h>
#include <strings.h>
#include <sys/stat.h>
#include <unistd.h>
#include <ogc/dvd.h>
#include <ogc/exi.h>
#include <sdcard/card_cmn.h>
#include <sdcard/card_io.h>
#include <sdcard/gcsd.h>
#include "os.h"

#define FOLDER "/dinosaur_planet"
#define IS_OURS(disc) (!memcmp(disc, "DPLE01", 6) || !memcmp(disc, "DPEE01", 6))    /* see tools/mkiso.py */
#define CARD_SAVE FOLDER "/save.bin"
#define CARD_NEW FOLDER "/save.new"

/* 16 bytes of the header of the ROM this program was made from */
extern const u8 game_rom_id[16] __attribute__((weak));
extern const u32 game_rom_id_at __attribute__((weak));

static struct {
    const DISC_INTERFACE *io;
    const char *name;           /* of the volume */
    int slot;                   /* 0, 1: takes the place of a memory card */
    u8 mounted;
    const char *where;
} sd[] = {
    { &__io_gcsdb, "sdb", 1, 0, "Slot B" },
    { &__io_gcsda, "sda", 0, 0, "Slot A" },
    { &__io_gcsd2, "sdc", -1, 0, "Serial port 2" },
};
#define SDS ((int)(sizeof sd / sizeof sd[0]))

static int source = -1;         /* number in sd[], or DISC */
#define DISC 100
static int handle = -1;
static s64 on_disc;
static u32 inside;              /* where the ROM begins in the file on the card: not 0 in a disc image */
static u32 swap;                /* bytes to exchange: 0 (.z64), 1 (.v64), 3 (little endian) */
char file_others[512];          /* names of ROM files that do not fit */
char file_seen[400];            /* what was found in each place, for the screen */

/* ---- Starting a card ----
   A slot counts as ready 0.3 s after the first look at it. The driver of the library does not wait: it asks once which
   device is there, gets no answer and says that there is no card. So we wait, and ask first. */
#define NOTHING 0               /* what a slot can hold; other numbers are the ids of devices */
#define SD_ID 0xFFFFFFFF        /* an SD card does not know the question, and the line stays high */
#define IS_MEMORY_CARD(id) ((id) && !((id) & 0xFFFF0003))

static u32 device(int channel)
{
    u32 id = NOTHING;
    s32 ready = 1;
    if (channel < 2)
        for (int ms = 0; !(ready = EXI_ProbeEx(channel)) && ms < 1000; ms += 10) KThreadSleepMs(10);
    return ready == 1 && EXI_GetID(channel, EXI_DEVICE_0, &id) ? id : NOTHING;
}

/* A card in the middle of a transfer, left by an error or by the program before us, hears nothing but the command to stop. */
static void calm(int channel)
{
    u8 stop[6] = { 0x4C, 0, 0, 0, 0, 0x61 }, in[32];
    if (!EXI_LockSync(channel, EXI_DEVICE_0)) return;
    if (EXI_Select(channel, EXI_DEVICE_0, EXI_SPEED16MHZ)) {
        for (int i = 0; i < 20; i++) EXI_ImmEx(channel, in, sizeof in, EXI_READ);
        EXI_ImmEx(channel, stop, sizeof stop, EXI_WRITE);
        for (int i = 0; i < 20; i++) EXI_ImmEx(channel, in, sizeof in, EXI_READ);
        EXI_Deselect(channel);
    }
    EXI_Unlock(channel);
    EXI_ProbeReset();           /* the library keeps the first answer */
}

static int channel_of(const DISC_INTERFACE *io) { return io == &__io_gcsda ? 0 : io == &__io_gcsdb ? 1 : 2; }

/* 0 when the card is ready, or an error of the driver; id: what is there */
static s32 start(const DISC_INTERFACE *io, u32 *id)
{
    int channel = channel_of(io);
    s32 error = CARDIO_ERROR_NOCARD;
    for (int i = 0; i < 3 && error; i++) {
        *id = device(channel);
        if (*id == NOTHING || IS_MEMORY_CARD(*id)) break;
        if (*id != SD_ID) calm(channel);
        else if (io->startup()) error = io->isInserted() ? 0 : CARDIO_ERROR_IOERROR;
        else error = sdgecko_preIO(channel);
        if (error) io->shutdown();
    }
    return error;
}

/* ---- The places of the file on the card ----
   Finding a place in a file means to follow its chain of clusters from the start, which takes seconds on a card with
   small clusters. So we ask the file system once for the whole file and only write down which sectors it would read.
   Later we read these ourselves, whatever file system it is. */
#define MAX_PARTS 4096
static struct { u32 in_file, on_card; } parts[MAX_PARTS];   /* in sectors */
static int num_parts;           /* 0: not known, -1: too many; then the slow way */
static const DISC_INTERFACE *real;
static u8 target[0x8000] ATTRIBUTE_ALIGN(32);
static u32 mapped;
static u8 mapping;

/* After an error the card starts from the beginning. */
static bool again(void)
{
    u32 id;
    real->shutdown();
    if (device(channel_of(real)) == SD_ID) calm(channel_of(real));
    return !start(real, &id);
}

static bool read_card(sec_t sector, sec_t n, void *to)
{
    for (int i = 0; i < 3; i++)
        if (real->readSectors(sector, n, to)) return 1;
        else {
            bool ok = again();
#ifdef OS_TRACE
            SYS_Report("file: sector %x+%x cannot be read, the card is started again: %d\n", (unsigned)sector, (unsigned)n, ok);
#endif
            if (!ok) break;
        }
    return 0;
}

static bool proxy_read(sec_t sector, sec_t n, void *to)
{
    u8 *p = to;
    if (!mapping || p < target || p >= target + sizeof target) return read_card(sector, n, to);
    if (num_parts >= 0 && (!num_parts || parts[num_parts - 1].on_card + (mapped - parts[num_parts - 1].in_file) != sector)) {
        if (num_parts == MAX_PARTS) num_parts = -1;
        else {
            parts[num_parts].in_file = mapped;
            parts[num_parts++].on_card = sector;
        }
    }
    mapped += n;
    return 1;
}
static bool proxy_write(sec_t sector, sec_t n, const void *from) { return real->writeSectors(sector, n, from) || (again() && real->writeSectors(sector, n, from)); }
static bool proxy_start(void) { return 1; }
static bool proxy_inserted(void) { return real->isInserted(); }
static bool proxy_clear(void) { return real->clearStatus(); }

static char file_path[512];
static void find_parts(void)
{
    num_parts = mapped = 0;
    mapping = 1;
    int ok = lseek(handle, inside, SEEK_SET) == inside;
    for (u32 done = 0; ok && done < FILE_ROM_SIZE; done += sizeof target)
        ok = read(handle, target, sizeof target) == sizeof target;
    mapping = 0;
    if (!ok || mapped != FILE_ROM_SIZE / 512) num_parts = 0;
    SYS_Report("file: in %d parts\n", num_parts);
}

static int read_parts(u8 *to, u32 at, u32 size)
{
    int lo = 0, hi = num_parts;
    u32 sector = at / 512, n = size / 512;
    while (hi - lo > 1) {
        int mid = (lo + hi) / 2;
        if (parts[mid].in_file <= sector) lo = mid;
        else hi = mid;
    }
    for (; n; lo++) {
        u32 skip = sector - parts[lo].in_file, run = (lo + 1 < num_parts ? parts[lo + 1].in_file : FILE_ROM_SIZE / 512) - sector;
        if (run > n) run = n;
        if (!read_card(parts[lo].on_card + skip, run, to)) return 0;
        sector += run;
        n -= run;
        to += run * 512;
    }
    return 1;
}

static void seen(const char *where, const char *what)
{
    u32 have = strlen(file_seen);
    snprintf(file_seen + have, sizeof file_seen - have, "    %s: %s\n", where, what);
}

static DISC_INTERFACE proxy[SDS];
static int mount(int i)
{
    if (sd[i].mounted) return 1;
    real = sd[i].io;
    u32 id;
    s32 error = start(real, &id);
    if (error) {
        char what[64];
        if (IS_MEMORY_CARD(id)) strcpy(what, "a memory card");
        else if (id == NOTHING || (id == SD_ID && sd[i].slot < 0)) strcpy(what, "empty");
        else if (id == SD_ID) snprintf(what, sizeof what, "an SD card that does not answer (error %d)", (int)error);
        else snprintf(what, sizeof what, "an unknown device (%08X)", (unsigned)id);
        seen(sd[i].where, what);
        return 0;
    }
    proxy[i] = (DISC_INTERFACE){ real->ioType, real->features, proxy_start, proxy_inserted, proxy_read, proxy_write, proxy_clear, proxy_clear };
    sd[i].mounted = fatMount(sd[i].name, &proxy[i], 0, 0, 0);
    if (!sd[i].mounted) seen(sd[i].where, "an SD card that cannot be read (not FAT32?)");
    return sd[i].mounted;
}

int file_slot_has_sd(int slot)
{
    for (int i = 0; i < SDS; i++)
        if (sd[i].slot == slot && sd[i].mounted) return 1;
    return 0;
}

static int right_file(void)
{
    static u8 head[64] ATTRIBUTE_ALIGN(32);
    swap = 0;
    if (!file_read(head, 0, 64)) return 0;
    u32 first = L32(head);
    swap = first == 0x37804012 ? 1 : first == 0x40123780 ? 3 : 0;
    if (swap && !file_read(head, 0, 64)) return 0;
    return L32(head) == 0x80371240 && (!&game_rom_id_at || !memcmp(head + game_rom_id_at, game_rom_id, 16));
}

static u8 list[0x2000] ATTRIBUTE_ALIGN(32);     /* start of a disc, then its list of files */

/* The place of the ROM on a disc whose list of files is in "list"; 0: not there */
static u32 rom_in_list(u32 size)
{
    const u32 *fst = (const u32 *)list;
    const char *names = (const char *)(fst + 3 * fst[2]);
    if (fst[2] > size / 12) return 0;
    for (u32 i = 1; i < fst[2]; i++)
        if (!(fst[3 * i] >> 24) && !strcmp(names + (fst[3 * i] & 0xFFFFFF), "dino.z64"))
            return fst[3 * i + 2] >= FILE_ROM_SIZE ? fst[3 * i + 1] : 0;
    return 0;
}

static int has_ending(const char *path, const char *a, const char *b)
{
    const char *dot = strrchr(path, '.');
    return dot && (!strcasecmp(dot, a) || !strcasecmp(dot, b));
}
#define IS_IMAGE(path) has_ending(path, ".gcm", ".iso")

static int try_file(int i, const char *path)
{
    struct stat st;
    handle = open(path, O_RDONLY);
    if (handle < 0) return 0;
    source = i;
    real = sd[i].io;
    num_parts = 0;
    inside = swap = 0;
    int ours = 1, good = !fstat(handle, &st);
    if (good && IS_IMAGE(path)) {
        ours = st.st_size > FILE_ROM_SIZE && file_read(list, 0, 0x440) && IS_OURS(list);
        u32 at = L32(list + 0x424), size = L32(list + 0x428);
        good = ours && size <= sizeof list && file_read(list, at, (size + 31) & ~31u) && (inside = rom_in_list(size)) && !(inside & 511);
    }
    good = good && st.st_size >= inside + FILE_ROM_SIZE && right_file();
    SYS_Report("file: %s %s\n", path, good ? "is used" : "does not fit");
    if (good) {
        snprintf(file_path, sizeof file_path, "%s", path);
        find_parts();
        return 1;
    }
    close(handle);
    handle = source = -1;
    u32 have = strlen(file_others);
    if (ours && !strstr(file_others, path)) snprintf(file_others + have, sizeof file_others - have, "    %s\n", path);
    return 0;
}

/* First the file with our name, then all that look like a ROM */
static int try_folder(int i, const char *folder, int len)
{
    char path[512];
    if (len > 200) return 0;
    snprintf(path, sizeof path, "%s:%.*s/dino.z64", sd[i].name, len, folder);
    if (try_file(i, path)) return 1;
    snprintf(path, sizeof path, "%s:%.*s/", sd[i].name, len, folder);
    DIR *dir = opendir(path);
    if (!dir) return 0;
    int found = 0;
    struct dirent *e;
    while (!found && (e = readdir(dir))) {
        if (e->d_name[0] == '.' || !strcasecmp(e->d_name, "dino.z64")) continue;
        if (!has_ending(e->d_name, ".z64", ".n64") && !has_ending(e->d_name, ".v64", ".v64") && !IS_IMAGE(e->d_name)) continue;
        snprintf(path, sizeof path, "%s:%.*s/%s", sd[i].name, len, folder, e->d_name);
        found = try_file(i, path);
    }
    closedir(dir);
    return found;
}

/* The loader may tell where the program lies: in the disc image with that name, or the file can be next to it. */
static int try_sd(int i)
{
    if (!mount(i)) return 0;
    seen(sd[i].where, "SD card");
    const char *me = __system_argv && __system_argv->argvMagic == ARGV_MAGIC && __system_argv->argc > 0 ? __system_argv->argv[0] : NULL;
    if (me && (me = strchr(me, ':'))) {
        const char *end = strrchr(++me, '/');
        char path[512];
        if (IS_IMAGE(me) && strlen(me) < 400) {
            snprintf(path, sizeof path, "%s:%s", sd[i].name, me);
            if (try_file(i, path)) return 1;
        }
        if (end && end > me && try_folder(i, me, end - me)) return 1;
    }
    return try_folder(i, "", 0) || try_folder(i, FOLDER, sizeof FOLDER - 1);
}

/* ---- Disc ---- */
static dvdcmdblk dvd;
static vs32 dvd_result;         /* 0 while a command runs, then 1 or -1. The state in the block is not enough: starting the
                                   drive is a chain of commands with the same block. */
static u8 dvd_used;

static void dvd_done(s32 result, dvdcmdblk *block)
{
    (void)block;
    dvd_result = result < 0 ? -1 : 1;
}

/* ms: how long at most; 0: until it is done, in the game. With an open cover the drive goes on by itself later. */
static int dvd_wait(int ms)
{
    for (int t = 0; !dvd_result; t += 2) {
        s32 cover = DVD_GetCmdBlockStatus(&dvd);
        if (ms && (t >= ms || cover == DVD_STATE_NO_DISK || cover == DVD_STATE_COVER_OPEN || cover == DVD_STATE_WRONG_DISK)) return 0;
        KThreadSleepMs(2);
    }
    return dvd_result > 0;
}

/* Only once: starting a running drive again brings nothing. */
static int dvd_start(int ms)
{
    if (!dvd_used) {
        dvd_used = 1;
        DVD_Init();
        if (!DVD_MountAsync(&dvd, dvd_done)) dvd_result = -1;
    }
    return dvd_wait(ms);        /* it may still try since the last time */
}

static int dvd_read(void *to, s64 at, u32 size, int ms)
{
    DCInvalidateRange(to, size);
    dvd_result = 0;
    if (DVD_ReadAbsAsyncPrio(&dvd, to, size, at, dvd_done, 2)) return dvd_wait(ms);
    dvd_result = -1;
    return 0;
}

/* Reads the list of files of the disc: what the loader left in memory may belong to another one. */
static int try_disc(void)
{
    if (!dvd_start(15000) || !dvd_read(list, 0, 0x440, 10000)) {
        seen("Disc", dvd_result || DVD_GetCmdBlockStatus(&dvd) != DVD_STATE_WRONG_DISK ? "none, or it cannot be read"
                     : "changed, please start the program again");
        return 0;
    }
    if (!IS_OURS(list)) {
        seen("Disc", "another one");
        return 0;
    }
    u32 at = L32(list + 0x424), size = L32(list + 0x428);
    if (size <= sizeof list && dvd_read(list, at, (size + 31) & ~31u, 10000) && (on_disc = rom_in_list(size))) {
        source = DISC;
        if (right_file()) return 1;
        source = -1;
        strcat(file_others, "    dino.z64 on the disc\n");
    }
    seen("Disc", "without the right file");
    return 0;
}

int file_find(void)
{
    file_others[0] = file_seen[0] = 0;
    for (int i = 0; i < SDS; i++)
        if (try_sd(i)) return 1;
    return try_disc();
}

int file_sd_found(void)
{
    for (int i = 0; i < SDS; i++)
        if (sd[i].mounted) return 1;
    return 0;
}

int file_on_disc(void) { return source == DISC; }

/* ---- Reading: addresses and sizes are multiples of 32 ---- */
int file_read(void *to, u32 at, u32 size)
{
    if (source == DISC) {
        if (!dvd_read(to, on_disc + at, size, 0)) return 0;
    } else if (source >= 0 && num_parts > 0 && !(at & 511) && !(size & 511)) {
        if (!read_parts(to, at, size)) return 0;
    } else {
        if (source < 0 || lseek(handle, inside + at, SEEK_SET) != inside + at) return 0;
        for (u32 done = 0; done < size;) {
            int n = read(handle, (u8 *)to + done, size - done);
            if (n <= 0) return 0;
            done += n;
        }
    }
    u32 *p = to;
    if (swap == 1)
        for (u32 i = 0; i < size / 4; i++) p[i] = (p[i] & 0x00FF00FF) << 8 | (p[i] >> 8 & 0x00FF00FF);
    if (swap == 3)
        for (u32 i = 0; i < size / 4; i++) p[i] = __builtin_bswap32(p[i]);
    return 1;
}

/* After an error. The SD card has been started again already (read_card), and somebody may put it back. For the disc the
   library has tried everything (and waited while the cover was open), and after such an error it does not read any more: 0. */
int file_again(void)
{
    if (source == DISC) return 0;
    if (num_parts <= 0) {       /* the library never reads again from a file that had an error */
        int h = open(file_path, O_RDONLY);
        if (h < 0) return 1;
        close(handle);
        handle = h;
        if (!num_parts) find_parts();
    }
    return 1;
}

/* ---- Saves on the SD card ---- */
static int save_volume(void)
{
    if (source >= 0 && source < SDS) return source;
    for (int i = 0; i < SDS; i++)
        if (sd[i].mounted) return i;
    return -1;
}

int file_load_save(void *to, u32 size, int newer)
{
    char path[64];
    int i = save_volume();
    if (i < 0) return 0;
    snprintf(path, sizeof path, "%s:%s", sd[i].name, newer ? CARD_NEW : CARD_SAVE);
    int h = open(path, O_RDONLY);
    if (h < 0) return 0;
    int ok = read(h, to, size) == size;
    close(h);
    return ok;
}

/* Written step by step, so that the game can read in between. The old file goes when the new one is complete.
   Returns 1 while there is more to do, 0 at the end, -1 for an error. */
int file_save_step(const u8 *from, u32 size)
{
    static int h = -1;
    static u32 done;
    char to[64], old[64];
    int i = save_volume();
    if (i < 0) return -1;
    snprintf(to, sizeof to, "%s:" CARD_NEW, sd[i].name);
    if (h < 0) {
        snprintf(old, sizeof old, "%s:" FOLDER, sd[i].name);
        mkdir(old, 0777);
        h = open(to, O_WRONLY | O_CREAT | O_TRUNC, 0666);
        done = 0;
        return h < 0 ? -1 : 1;
    }
    if (done < size) {
        u32 n = size - done < 4096 ? size - done : 4096;
        if (write(h, from + done, n) == n) {
            done += n;
            return 1;
        }
        close(h);
        h = -1;
        return -1;
    }
    int bad = close(h);
    h = -1;
    if (bad) return -1;
    snprintf(old, sizeof old, "%s:" CARD_SAVE, sd[i].name);
    unlink(old);
    return rename(to, old) ? -1 : 0;
}
