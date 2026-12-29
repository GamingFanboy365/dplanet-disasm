/* Where the files of the game come from: the disc, or our own disc image (.gcm) on an SD card in a memory card slot or at
   serial port 2. A loader that starts such an image from a card redirects only the disc functions of Nintendo's library, so
   we read the image ourselves. Until the reading thread of os_rom.c runs, the main thread calls these functions, after that only that thread. */
#include <gccore.h>
#include <dirent.h>
#include <fat.h>
#include <fcntl.h>
#include <malloc.h>
#include <stdio.h>
#include <stdlib.h>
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
#define SAVE_PATH "%s:" FOLDER "/%s.%s"         /* volume, save_sd_name, "bin" or while it is written "new" */

/* From tools/build.py: the names of the files, one behind the other, and what BUILD.id on the disc has to hold */
extern const char game_file_names[];
extern const u8 game_build_id[32];
extern const char save_sd_name[];               /* each edition has a file of its own */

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
char file_others[512];          /* disc images that do not fit, and why */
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

/* The library reads with 16 MHz. The console and the card it was measured with also do 32 MHz, which is 1.7 times as fast
   (docs/gamecube_hardware.md). The driver checks each sector, so a card that is too slow for it shows as an error; after
   two of them it is 16 MHz for good. Writing was not measured, so it stays at 16 MHz. */
static u8 slow_card[3];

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
    if (!error && slow_card[channel] < 2) sdgecko_setSpeed(channel, EXI_SPEED32MHZ);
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
            if (slow_card[channel_of(real)] < 2) slow_card[channel_of(real)]++;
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
static bool proxy_write(sec_t sector, sec_t n, const void *from)
{
    int channel = channel_of(real);
    u32 speed = sdgecko_getSpeed(channel);
    sdgecko_setSpeed(channel, EXI_SPEED16MHZ);
    bool ok = real->writeSectors(sector, n, from);
    if (!ok && again()) {
        sdgecko_setSpeed(channel, EXI_SPEED16MHZ);
        ok = real->writeSectors(sector, n, from);
    }
    sdgecko_setSpeed(channel, speed);
    return ok;
}
static bool proxy_start(void) { return 1; }
static bool proxy_inserted(void) { return real->isInserted(); }
static bool proxy_clear(void) { return real->clearStatus(); }

static char file_path[512];
static u32 length, wanted;      /* of the image; up to the end of the last file we need */
static u32 known;               /* so far the places are written down */
static void find_parts(void)
{
    u32 end = (wanted + 511) & ~511u;
    if (end > length) end = length & ~511u;
    num_parts = mapped = 0;
    mapping = 1;
    int ok = lseek(handle, 0, SEEK_SET) == 0;
    for (u32 done = 0, n; ok && done < end; done += n) {
        n = end - done < sizeof target ? end - done : sizeof target;
        ok = read(handle, target, n) == n;
    }
    mapping = 0;
    known = end;
    if (!ok || mapped != end / 512) num_parts = 0;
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
        u32 skip = sector - parts[lo].in_file, run = (lo + 1 < num_parts ? parts[lo + 1].in_file : known / 512) - sector;
        if (run > n) run = n;
        if (!read_card(parts[lo].on_card + skip, run, to)) return 0;
        sector += run;
        n -= run;
        to += run * 512;
    }
    return 1;
}

/* From the image on the card, any place and size */
static int read_image(u8 *to, u32 at, u32 size)
{
    if (num_parts > 0 && at + size <= known) {
        if (!((at | size) & 511)) return read_parts(to, at, size);
        while (size) {
            u32 skip = at & 511, n = sizeof target - skip < size ? sizeof target - skip : size;
            if (!read_parts(target, at - skip, (skip + n + 511) & ~511u)) return 0;
            memcpy(to, target + skip, n);
            to += n;
            at += n;
            size -= n;
        }
        return 1;
    }
    if (lseek(handle, at, SEEK_SET) != at) return 0;
    while (size) {
        int n = read(handle, to, size);
        if (n <= 0) {
            if (at < length) return 0;
            memset(to, 0, size);        /* an image may stop at its last byte */
            return 1;
        }
        to += n;
        at += n;
        size -= n;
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

/* ---- The files ---- */
static struct { u32 at, size, pos; const u32 *sums; u8 told; } files[FILES];    /* address for the game, size, place in the image,
                                   the right checksum of each block (or NULL), if the player knows that it is damaged */
static u32 space;
static int dvd_read(void *to, u32 at, u32 size);

/* at: multiple of 4, size and "to": multiples of 32 */
static int image_read(void *to, u32 at, u32 size)
{
    if (source == DISC) return dvd_read(to, at, size);
    return source >= 0 && read_image(to, at, size);
}

static u8 list[0x2000] ATTRIBUTE_ALIGN(32);     /* start of a disc, then its list of files */

static const u32 *find_file(const char *name)
{
    const u32 *fst = (const u32 *)list;
    const char *names = (const char *)(fst + 3 * fst[2]);
    for (u32 i = 1; i < fst[2]; i++)
        if (!(fst[3 * i] >> 24) && !strcasecmp(names + (fst[3 * i] & 0xFFFFFF), name)) return fst + 3 * i;
    return NULL;
}

/* ---- Damaged copies ----
   SUMS.bin on the disc (tools/mkiso.py) has the CRC-32 of each block of each file, checked when a block is loaded: checking all
   at the start would take half a minute from an SD card. */
static u32 crc_table[4][256];
static void *sums;

static u32 crc32(const void *data, u32 size)
{
    const u32 *w = data;
    u32 c = 0xFFFFFFFF;
    for (; size >= 4; size -= 4) {
        c ^= __builtin_bswap32(*w++);
        c = crc_table[3][c & 255] ^ crc_table[2][c >> 8 & 255] ^ crc_table[1][c >> 16 & 255] ^ crc_table[0][c >> 24];
    }
    for (const u8 *p = (const u8 *)w; size; size--) c = c >> 8 ^ crc_table[0][(c ^ *p++) & 255];
    return ~c;
}

/* After the table of files. Without SUMS.bin nothing is checked, and neither is a file that somebody has exchanged for one of another
   size. */
static void find_sums(void)
{
    for (u32 i = 0; i < 256; i++) {
        u32 c = i;
        for (int k = 0; k < 8; k++) c = c >> 1 ^ (c & 1 ? 0xEDB88320 : 0);
        crc_table[0][i] = c;
    }
    for (int t = 1; t < 4; t++)
        for (u32 i = 0; i < 256; i++) crc_table[t][i] = crc_table[t - 1][i] >> 8 ^ crc_table[0][crc_table[t - 1][i] & 255];
    free(sums);
    sums = NULL;
    const u32 *f = find_file("SUMS.bin");
    u32 size = f ? f[2] : 0, checked = 0;
    if (size >= 4 * (2 + FILES) && size <= 4 * (2 + FILES + FILE_SPACE_MAX / FILE_BLOCK) && !(f[1] & 3)) {
        sums = memalign(32, (size + 31) & ~31u);
        if (sums && image_read(sums, f[1], (size + 31) & ~31u)) {
            const u32 *head = sums, *next = head + 2 + FILES, *end = head + size / 4;
            if (head[0] == FILE_BLOCK && head[1] == FILES)
                for (int i = 0; i < FILES; i++) {
                    u32 n = head[2 + i] / FILE_BLOCK + (head[2 + i] % FILE_BLOCK != 0);
                    if (n > end - next) break;
                    if (head[2 + i] == files[i].size) files[i].sums = next, checked++;
                    next += n;
                }
        }
    }
    SYS_Report("file: checksums for %u files\n", (unsigned)checked);
}

/* The file with the first wrong block, or -1. "at" and "size" are multiples of FILE_BLOCK. */
static int wrong_file(const u8 *data, u32 at, u32 size)
{
    int i = 0;
    for (u32 end = at + size; at < end; at += FILE_BLOCK, data += FILE_BLOCK) {
        while (i + 1 < FILES && files[i + 1].at <= at) i++;
        u32 in = at - files[i].at;
        if (!files[i].sums || in >= files[i].size) continue;
        u32 n = files[i].size - in < FILE_BLOCK ? files[i].size - in : FILE_BLOCK;
        if (crc32(data, n) != files[i].sums[in / FILE_BLOCK]) return i;
    }
    return -1;
}

/* ---- START.bin ----
   Copies of the blocks that the game needs first (tools/mkiso.py), in one piece. Its first block has a mark, the number of blocks,
   how many of them come before the first picture, and for each the number of its file and its place there in blocks. A copy is only
   used if it has the checksum of the block in the file itself, so with exchanged files this file does no harm. */
static struct { u32 mark, count, first; struct { u16 file, block; } of[(FILE_BLOCK - 12) / 4]; } start_list ATTRIBUTE_ALIGN(32);
static u32 start_pos;

static void find_start(void)
{
    const u32 *f = find_file("START.bin");
    start_pos = 0;
    if (!f || (f[1] & 3) || f[2] < FILE_BLOCK || f[1] > length || f[2] > length - f[1]) return;
    if (!image_read(&start_list, f[1], sizeof start_list) || start_list.mark != 0x53545254 || start_list.first > start_list.count
        || start_list.count > f[2] / FILE_BLOCK - 1 || start_list.count > sizeof start_list.of / 4) return;
    start_pos = f[1] + FILE_BLOCK;
    if (f[1] + f[2] > wanted) wanted = f[1] + f[2];
    SYS_Report("file: %u blocks for the start\n", (unsigned)start_list.count);
}

int file_start_count(void) { return start_pos ? start_list.count : 0; }
int file_start_part(void) { return start_pos ? start_list.first : 0; }

int file_start_read(void *to, u32 first, u32 n, u32 *at)
{
    if (!image_read(to, start_pos + first * FILE_BLOCK, n * FILE_BLOCK)) return 0;
    for (u32 i = 0; i < n; i++) {
        u32 file = start_list.of[first + i].file, in = start_list.of[first + i].block * FILE_BLOCK;
        at[i] = 0;
        if (file >= FILES || in >= files[file].size || !files[file].sums) continue;
        if (wrong_file((const u8 *)to + i * FILE_BLOCK, files[file].at + in, FILE_BLOCK) < 0) at[i] = files[file].at + in;
    }
    return 1;
}

static const char *file_name(int file)
{
    const char *name = game_file_names;
    while (file--) name += strlen(name) + 1;
    return name;
}

/* Fills the table from the list of files of the disc or the image. Returns what is wrong: "" for another game, NULL if
   everything is there. The files may lie in any order and have any size, so a disc with changed files is good, too. */
static const char *find_files(void)
{
    static char text[64];
    static u8 id[32] ATTRIBUTE_ALIGN(32);
    if (!image_read(list, 0, 0x440)) return "cannot be read";
    if (!IS_OURS(list)) return "";
    u32 at = L32(list + 0x424), size = L32(list + 0x428);
    if (size < 24 || size >= sizeof list || !image_read(list, at, (size + 31) & ~31u)) return "the list of files cannot be read";
    list[size] = 0;
    if (L32(list + 8) > size / 12) return "the list of files is broken";
    const u32 *f = find_file("BUILD.id");
    if (f && f[2] >= sizeof id && !(f[1] & 3) && !image_read(id, f[1], sizeof id)) return "cannot be read";
    if (!f || f[2] < sizeof id || memcmp(id, game_build_id, sizeof id)) return "for another program";
    const char *name = game_file_names;
    space = FILE_BLOCK;                 /* no file has the address 0 */
    wanted = 0;
    for (int i = 0; i < FILES; i++, name += strlen(name) + 1) {
        f = find_file(name);
        if (!f || (f[1] & 3) || f[1] > length || f[2] > length - f[1]) {
            snprintf(text, sizeof text, "%s is missing", name);
            return text;
        }
        if (f[2] > FILE_SPACE_MAX - 2 * FILE_BLOCK - space) return "too large";
        files[i].at = space;
        files[i].pos = f[1];
        files[i].size = f[2];
        files[i].sums = NULL;
        files[i].told = 0;
        if (f[2] && f[1] + f[2] > wanted) wanted = f[1] + f[2];
        space += (f[2] + FILE_BLOCK - 1) & -FILE_BLOCK;
    }
    space += FILE_BLOCK;                /* the sound reads a little too far */
    find_sums();
    find_start();
    return NULL;
}

u32 file_address(u32 file) { return files[file].at; }
u32 file_size(u32 file) { return files[file].size; }
u32 file_space(void) { return space; }

static int has_ending(const char *path, const char *a, const char *b)
{
    const char *dot = strrchr(path, '.');
    return dot && (!strcasecmp(dot, a) || !strcasecmp(dot, b));
}
#define IS_IMAGE(path) has_ending(path, ".gcm", ".iso")

static void does_not_fit(const char *path, const char *why)
{
    u32 have = strlen(file_others);
    if (*why && !strstr(file_others, path)) snprintf(file_others + have, sizeof file_others - have, "    %s: %s\n", path, why);
}

static int try_file(int i, const char *path)
{
    struct stat st;
    handle = open(path, O_RDONLY);
    if (handle < 0) return 0;
    source = i;
    real = sd[i].io;
    num_parts = 0;
    length = fstat(handle, &st) ? 0 : st.st_size;
    const char *why = find_files();
    SYS_Report("file: %s %s %s\n", path, why ? "does not fit" : "is used", why ? why : "");
    if (!why) {
        snprintf(file_path, sizeof file_path, "%s", path);
        find_parts();
        return 1;
    }
    close(handle);
    handle = source = -1;
    does_not_fit(path, why);
    return 0;
}

static int try_folder(int i, const char *folder, int len)
{
    char path[512];
    if (len > 200) return 0;
    snprintf(path, sizeof path, "%s:%.*s/", sd[i].name, len, folder);
    DIR *dir = opendir(path);
    if (!dir) return 0;
    int found = 0;
    struct dirent *e;
    while (!found && (e = readdir(dir))) {
        if (e->d_name[0] == '.' || !IS_IMAGE(e->d_name)) continue;
        snprintf(path, sizeof path, "%s:%.*s/%s", sd[i].name, len, folder, e->d_name);
        found = try_file(i, path);
    }
    closedir(dir);
    return found;
}

/* The loader may tell where the program lies: in the image with that name, or the image can be next to it. */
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
static int dvd_ms;              /* how long a read may take; 0 in the game */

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

static int dvd_read(void *to, u32 at, u32 size)
{
    DCInvalidateRange(to, size);
    dvd_result = 0;
    if (DVD_ReadAbsAsyncPrio(&dvd, to, size, at, dvd_done, 2)) return dvd_wait(dvd_ms);
    dvd_result = -1;
    return 0;
}

/* Reads the list of files of the disc: what the loader left in memory may belong to another one. */
static int try_disc(void)
{
    const char *why = NULL;
    if (dvd_start(15000)) {
        source = DISC;
        length = 0x7FFFFFFF;
        dvd_ms = 10000;
        why = find_files();
        dvd_ms = 0;
        if (!why) return 1;
        source = -1;
    }
    if (!dvd_result || dvd_result < 0)
        seen("Disc", dvd_result || DVD_GetCmdBlockStatus(&dvd) != DVD_STATE_WRONG_DISK ? "none, or it cannot be read"
                     : "changed, please start the program again");
    else if (!*why) seen("Disc", "another one");
    else {
        seen("Disc", "without the right files");
        does_not_fit("the disc", why);
    }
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

/* ---- Reading ----
   Addresses and sizes are multiples of FILE_BLOCK, and one read can go over several files. Our own images have them one
   behind the other as in the game's addresses; then the drive does not have to search. Behind the end of a file are zeros. */
static int read_files(void *to, u32 at, u32 size)
{
    u32 end = at + size, base = (u32)to - at;
    if (source == -1 || at < files[0].at || end > space) return 0;
    while (at < end) {
        int first = 0, hi = FILES;
        while (hi - first > 1) {
            int mid = (first + hi) / 2;
            if (files[mid].at <= at) first = mid;
            else hi = mid;
        }
        u32 shift = files[first].pos - files[first].at, last = at;
        int next = first;
        for (; next < FILES && files[next].at < end && (!files[next].size || files[next].pos - files[next].at == shift); next++)
            if (files[next].size && files[next].at + files[next].size > last) last = files[next].at + files[next].size;
        u32 stop = next < FILES && files[next].at < end ? files[next].at : end;
        if (last > stop) last = stop;
        if (last > at && !image_read((void *)(base + at), at + shift, (last - at + 31) & ~31u)) return 0;
        for (int i = first; i < next; i++) {
            u32 a = files[i].at + files[i].size, b = i + 1 < next ? files[i + 1].at : stop;
            if (a < at) a = at;
            if (a < b) memset((void *)(base + a), 0, b - a);
        }
        at = stop;
    }
    return 1;
}

/* The same with a look at the checksums. If they are wrong, it is read again. The same wrong data twice means that the copy itself is
   damaged (or a file was exchanged for one of the same size): then the player is told, and the game goes on with it. */
int file_read(void *to, u32 at, u32 size)
{
    u32 before = 0;
    for (int tries = 0; tries < 4; tries++) {
        if (!read_files(to, at, size)) return 0;
        int bad = wrong_file(to, at, size);
        if (bad < 0) return 1;
        u32 now = crc32(to, size);
        SYS_Report("file: wrong data in %s, read at %x\n", file_name(bad), (unsigned)at);
        if (tries && now == before) {
            if (!files[bad].told) {
                char text[160];
                files[bad].told = 1;
                snprintf(text, sizeof text, "%s in this copy of the game is damaged.\n"
                         "The game can look wrong or stop. Please copy the disc\nimage again.", file_name(bad));
                os_warning(text, 20);
            }
            return 1;
        }
        before = now;
        if (source != DISC) again();
    }
    return 0;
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
    snprintf(path, sizeof path, SAVE_PATH, sd[i].name, save_sd_name, newer ? "new" : "bin");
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
    snprintf(to, sizeof to, SAVE_PATH, sd[i].name, save_sd_name, "new");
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
    snprintf(old, sizeof old, SAVE_PATH, sd[i].name, save_sd_name, "bin");
    unlink(old);
    return rename(to, old) ? -1 : 0;
}
