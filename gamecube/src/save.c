/* The save chip: 128 KB of flash memory in 8 sectors of 16 KB. The game talks to it with commands, erases a sector and
   writes pages of 128 bytes; it uses at most the first 8 KB of a sector. These are kept in one file, on a memory card or
   the SD card. Without any card the game can save too, but only until the console is switched off.
   Each of the two editions has a file of its own, because their games differ a little. */
#include <gccore.h>
#include <malloc.h>
#include <string.h>
#include "os.h"

extern const char save_id[], save_title[], save_card_name[];     /* of this edition, from tools/build.py */

#define SECTORS 8
#define SECTOR 0x4000u
#define KEPT 0x2000u        /* also the size of a block of the card */
#define PAGE 128u

static u8 image[SECTORS * KEPT] ATTRIBUTE_ALIGN(32);
static u8 page[PAGE];
static u32 mode, status, erase;
static vu32 dirty, changed;     /* bits of changed sectors; time of the last change */
static u32 warned;              /* the change that the player was told is not saved */

/* The chip is seen at two addresses: commands at +0x10000, status and data at +0 */
void flash_command(u32 at, u32 value)
{
    u32 n = value & 0xFFFF;
    if (!(at & 0x10000)) {
        if (!value) status = 0;
        return;
    }
    mode = value >> 24;
    switch (mode) {
    case 0x4B:                  /* page in the sector to erase */
        erase = n / (SECTOR / PAGE);
        break;
    case 0x3C:                  /* everything */
        erase = SECTORS;
        break;
    case 0x78:
        if (erase == SECTORS) memset(image, 0xFF, sizeof image);
        else if (erase < SECTORS) memset(image + erase * KEPT, 0xFF, KEPT);
        dirty |= erase == SECTORS ? (1 << SECTORS) - 1 : 1 << erase;
        changed = os_fields;
        status = 8;
        break;
    case 0xA5: {                /* write the page sent before */
        u32 sector = n / (SECTOR / PAGE), in = n % (SECTOR / PAGE) * PAGE;
        if (sector < SECTORS && in < KEPT) {
            for (u32 i = 0; i < PAGE; i++) image[sector * KEPT + in + i] &= page[i];
            dirty |= 1 << sector;
            changed = os_fields;
        } else SYS_Report("save: page %u is not kept\n", (unsigned)n);
        status = 4;
        break;
    }
    }
}

u32 flash_status(void) { return status; }

void flash_dma(u32 at, u32 ram, u32 size, int write)
{
    if (write) {
        memcpy(page, (void *)ram, size < PAGE ? size : PAGE);
        return;
    }
    if (mode == 0xE1) {         /* number of the chip: the kind with addresses in bytes */
        S32(ram, 0x11118001);
        S32(ram + 4, 0x00C2001D);
        return;
    }
    at &= 0x1FFFF;
    for (u32 i = 0; i < size; i++, at = (at + 1) & 0x1FFFF)
        S8(ram + i, at % SECTOR < KEPT ? image[at / SECTOR * KEPT + at % SECTOR] : 0xFF);
}

/* ---- The file ----
   One block with a header, which is also what the memory card screen of the console shows (texts and pictures), then the
   sectors. The block with the pictures holds no saved game, so they can change without a risk for the saves. */
static u8 file[KEPT * (1 + SECTORS)] ATTRIBUTE_ALIGN(32);
typedef struct { char title[32], comment[32]; u32 magic, number, sum; } Header;
#define MAGIC 0x44504C31
#define HEADER ((Header *)file)
#define PICTURES 128u           /* where they begin; the library wants them in the first 512 bytes */
#define PICTURES_SIZE (CARD_BANNER_W * CARD_BANNER_H * 2 + CARD_ICON_W * CARD_ICON_H + 512)
_Static_assert(sizeof(Header) <= PICTURES && PICTURES + PICTURES_SIZE <= KEPT, "header");
extern const u8 save_pictures[PICTURES_SIZE];   /* tools/mkiso.py makes them from the logo in the ROM */
static u32 number;              /* counts the writes: the highest one is the latest file */

static u32 checksum(void)
{
    u32 sum = number;
    for (u32 i = KEPT; i < sizeof file; i += 4) sum = (sum << 1 | sum >> 31) + L32(file + i);
    return sum;
}

static void *work;

static int mount(int slot)
{
    s32 size, sector, r = CARD_ERROR_BUSY;
    if (file_slot_has_sd(slot)) return 0;
    for (int i = 0; i < 20 && (r = CARD_ProbeEx(slot, &size, &sector)) == CARD_ERROR_BUSY; i++) KThreadSleepMs(50);
    if (r == CARD_ERROR_NOCARD) return 0;
    if (r == CARD_ERROR_READY) {
        if (!work) work = memalign(32, CARD_WORKAREA_SIZE);
        if (!work) return 0;
        r = CARD_Mount(slot, work, NULL);
        if (r == CARD_ERROR_READY && sector == KEPT) return 1;
        CARD_Unmount(slot);
    }
    SYS_Report("save: card %c cannot be used (%d)\n", 'A' + slot, (int)r);
    return 0;
}

/* Tells the console where the texts and pictures are: once for a new file, or for one of an older version of the port. If it
   fails, only they are missing, and the next save tries again. */
static void describe(int slot, s32 number)
{
    card_stat st;
    if (CARD_GetStatus(slot, number, &st) != CARD_ERROR_READY) return;
    if (!st.comment_addr && st.icon_addr == PICTURES && st.banner_fmt == CARD_BANNER_RGB && st.icon_fmt == CARD_ICON_CI) return;
    st.comment_addr = 0;
    st.icon_addr = PICTURES;
    st.banner_fmt = CARD_BANNER_RGB;
    st.icon_fmt = CARD_ICON_CI;         /* one icon; the others have the format and the speed 0 */
    st.icon_speed = CARD_SPEED_SLOW;
    s32 r = CARD_SetStatus(slot, number, &st);
    SYS_Report("save: pictures for the card screen (%d)\n", (int)r);
}

/* Reads or writes the whole file; when writing only the sectors in "bits" and the header last. */
static int card_transfer(int slot, u32 bits, int write)
{
    card_file f;
    if (!mount(slot)) return 0;
    s32 r = CARD_Open(slot, save_card_name, &f);
    if (r == CARD_ERROR_READY && f.len != sizeof file) {
        CARD_Close(&f);
        r = CARD_ERROR_BROKEN;
    }
    if (r == CARD_ERROR_NOFILE && write) {
        r = CARD_Create(slot, save_card_name, sizeof file, &f);
        bits = (1 << SECTORS) - 1;
    }
    if (r == CARD_ERROR_READY) {
        for (int i = 1; i <= SECTORS + 1 && r == CARD_ERROR_READY; i++) {
            u32 at = i % (SECTORS + 1) * KEPT;
            if (at && !(bits >> (i - 1) & 1)) continue;
            r = write ? CARD_Write(&f, file + at, KEPT, at) : CARD_Read(&f, file + at, KEPT, at);
        }
        if (write && r == CARD_ERROR_READY) describe(slot, f.filenum);
        CARD_Close(&f);
    }
    CARD_Unmount(slot);
    if (r == CARD_ERROR_READY) return 1;
    if (r != CARD_ERROR_NOFILE) SYS_Report("save: card %c, error %d\n", 'A' + slot, (int)r);
    return 0;
}

/* Places: 0 and 1 the memory cards, 2 the SD card (when reading also 3, a file that was not finished) */
static int place;

static const char *const names[] = { "memory card A", "memory card B", "SD card", "SD card, unfinished file" };

static int store(int to, u32 bits)
{
    if (!(to < 2 ? card_transfer(to, bits, 1) : file_sd_found() && rom_save_to_sd(file, sizeof file))) return 0;
    SYS_Report("save: number %u to %s\n", (unsigned)number, names[to]);
    return 1;
}

void save_init(void)
{
    int best = -1;
    memset(image, 0xFF, sizeof image);
    CARD_Init(save_id, "01");
    for (int from = 0; from < 4; from++) {
        if (!(from < 2 ? card_transfer(from, (1 << SECTORS) - 1, 0) : file_load_save(file, sizeof file, from - 2))) continue;
        u32 was = number;
        number = HEADER->number;
        int whole = HEADER->magic == MAGIC && HEADER->sum == checksum();
        SYS_Report("save: %s, number %u%s\n", names[from], (unsigned)number, whole ? "" : ", damaged");
        /* a damaged one is better than nothing: the game itself checks each of its saves */
        if (best >= 0 && (!whole || (s32)(number - was) <= 0)) {
            number = was;
            continue;
        }
        if (!whole) number = 0;
        best = from;
        memcpy(image, file + KEPT, sizeof image);
    }
    place = best < 0 ? 0 : best > 2 ? 2 : best;
}

static void save(void)
{
    u32 irq = PPCIrqLockByMsr(), bits = dirty;
    dirty = 0;
    memcpy(file + KEPT, image, sizeof image);
    PPCIrqUnlockByMsr(irq);
    memset(file, 0, KEPT);
    strcpy(HEADER->title, save_title);
    strcpy(HEADER->comment, "Saved games");
    memcpy(file + PICTURES, save_pictures, PICTURES_SIZE);
    number++;
    HEADER->magic = MAGIC;
    HEADER->number = number;
    HEADER->sum = checksum();
    if (store(place, bits)) goto saved;
    for (int to = 0; to < 3; to++)
        if (to != place && store(to, (1 << SECTORS) - 1)) {
            place = to;
            goto saved;
        }
    /* The game itself has said by now that it is saved */
    if (warned != (changed | 1))
        os_warning("NOT SAVED: no memory card or SD card can be written.\n"
                   "Put a memory card in slot A. It is tried again every\n"
                   "5 seconds.", 10);
    warned = changed | 1;
    dirty |= (1 << SECTORS) - 1;        /* later, perhaps somebody puts in a card */
    return;
saved:
    if (warned) os_warning("The game is saved now.", 4);
    warned = 0;
}

void save_tick(void)
{
    static u32 tried;
    if (!dirty || os_fields - changed < 30 || (tried && os_fields - tried < 300)) return;
    save();
    tried = dirty ? os_fields | 1 : 0;
}

void save_now(void)
{
    if (dirty) save();
}
