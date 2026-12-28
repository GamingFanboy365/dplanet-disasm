# File formats

The ROM holds 74 files behind the core code. It stores no names, only numbers;
the names used here and in `config/files.txt` are explained there. `make
extract` writes the files to `bin/assets/`.

Every layout below was read from the file itself and from the code that loads
it, and checked by decoding all entries: offsets in range, sizes adding up,
unpacked lengths matching. [`tools/dino/assets.py`](../tools/dino/assets.py)
has decoders for most of them. "Unknown" and "probably" mean what they say.

* [Common rules](#common-rules)
* [Code](#code), [objects](#objects), [maps](#maps), [textures and pictures](#textures-and-pictures),
  [models and animation](#models-and-animation), [cutscenes](#cutscenes),
  [actions](#actions), [sound](#sound), [text and game state](#text-and-game-state)
* [Tables and empty files](#tables-and-empty-files)

## Common rules

* All numbers are big-endian, except the size in front of compressed data.
* **Offset tables.** Most `.tab` files are a list of offsets into the `.bin`
  file of the same name. Entry *n* runs from offset *n* to offset *n* + 1. The
  list ends with the end of the data and then -1, so the number of entries is
  the number of values minus 2.
* **Compression.** u32 unpacked size, *little*-endian; byte 0x09; a raw deflate
  stream. `rzipReadFileSize` reads the size from the ROM and `rzipUncompress`
  unpacks. Files are unpacked in place: the packed data is read to the end of
  the buffer and unpacked to its start.
* **Loading.** Files are read with these core functions. A file number is a
  constant in the code, which is how the loaders below were found.

| Function | Purpose |
|---|---|
| `queueLoadFile(out, file)` | Whole file into new memory, through the asset thread |
| `romLoadFile(file)`, `romLoadFileTo(file, dest)` | Whole file, directly |
| `queueReadFilePart(dest, file, offset, size)` | Part of a file, through the asset thread |
| `romReadFilePart(file, dest, offset, size)` | Part of a file, directly |
| `romFileAddress(file, offset)` | ROM address |
| `romFileSize(file)` | Size |
| `assetQueueAsync` | Loads a map block, texture, object or voxel map in the background |

## Code

### `DLLS.bin` and `DLLS.tab`

796 code overlays. The format has its own page: [DLLs](dll_format.md). The table
starts with four words (0x67, 0xB9, 0, 0xD1), then {u32 offset, u32 size of
bss} per DLL, then the end offset with 0, then -1, -1. Loaded by `dllInit` and
`dllReadImage`. Checked: offsets rise, and in all 796 images the first word is
0x20 + 4 × number of exports.

### `DLLSIMPORTTAB.bin`

518 u32 addresses of core functions and variables that DLLs may use. A DLL names
them by 1-based index. Loaded by `dllInit`.

## Objects

### `OBJECTS.bin` and `OBJECTS.tab`

1,269 object definitions of 176 to 1,424 bytes, not compressed. Loaded by
`objDefLoad`, which turns the offsets into pointers. See also
[objects](objects.md).

| Offset | Type | Meaning |
|---|---|---|
| 0x04 | f32 | Scale |
| 0x08 | offset | u32[]: models, numbers in `MODELS.bin` |
| 0x0C | offset | Textures the code moves, such as eyes: per entry u8 number the code asks for, u8 unknown (probably which texture) |
| 0x10 | offset | Joints the code turns, such as the head: per entry u8 number the code asks for, then the joint in each model (0xFF = none) |
| 0x18 | offset | Unknown (57 objects) |
| 0x1C | offset | u16[]: the sequences of `OBJSEQ.bin` this object can start |
| 0x20 | offset | List of animation events in `OBJEVENT.bin` |
| 0x24 | offset | List of hit data in `OBJHITS.bin` |
| 0x28 | offset | List of weapon data in `WEAPONDATA.bin` |
| 0x2C | offset | Attachment points, 0x18 bytes: f32 x, y, z; s16[3] rotation; s8[] joint per model |
| 0x30 | u32 | RAM: lines from `MODLINES.bin` |
| 0x40 | offset | Unknown (262 objects) |
| 0x44 | u32 | Flags |
| 0x58 | u16 | DLL id, 0 = none |
| 0x5A | s16 | Copied to object + 0x44. The control number: says how the settings of a placement record, from 0x18 on, are laid out |
| 0x5D | u8 | Number of models |
| 0x5F | char[16] | Name, at most 15 characters |
| 0x70 | u8 | Number of attachment points |
| 0x71 | u8 | Number of entries at 0x0C |
| 0x72 | u8 | Number of entries at 0x10 |
| 0x78 | s16 | Entry of `MODLINES.bin`, or -1 |
| 0x7A | s16 | Number of sequences |

The offsets at 0x0C, 0x10 and 0x2C hold garbage when the matching count is 0. The
other bytes are not worked out.

The three lists at 0x20, 0x24 and 0x28 have the same form: {s16 animation, s16
offset, s16 length} until -1. The animation is (bank << 8) | index, see
[`MODANIM.bin`](#modanimbin-and-modanimtab).

### `OBJINDEX.bin`

1,467 u16: the object id used in maps and sequences → number in `OBJECTS.bin`.
0xFFFF (198 times) means the object was removed. Loaded by `objInit`.

### `OBJEVENT.bin`

Events tied to moments of an animation, such as footsteps. `objLoadEvents` loads
the part the object definition names (offset 0x20 there), at most 0x50 bytes. A
part is a list of u16:

| Bits | Meaning |
|---|---|
| 9-15 | Event number, 0x7F = none |
| 0-8 | Time, in 1/512 of the animation |

`objAdvanceAnim` compares the times with the position before and after each step
and hands the events to the object. Checked: 509 lists in 44 objects, all inside
the 4,376 bytes. What each event number does is up to the DLL of the object.

### `OBJHITS.bin`

Which hit spheres are switched on at which moment of an attack. `objLoadHitEvents`
loads the part named by the object definition (0x24), at most 300 bytes. One u32
per step; the step is the progress of the animation × the number of steps.

| Bits | Meaning |
|---|---|
| 0-3 | Groups of hit spheres of the object that is held, for example a sword |
| 4-31 | Groups of hit spheres of the object itself |

The group of a sphere is byte 0xD of its record in the [model](#modelsbin-and-modelstab).
Read by `modelUpdateHitSpheres` and `hitCheckAttack`. Checked: 165 lists in 28 objects, all
in range.

### `WEAPONDATA.bin`

The path of a weapon through an attack, for the trail behind the blade. Only Sabre,
Krystal and `ClubSharpClaw` have any. `objLoadWeaponData` loads the part named by the
object definition (0x28), at most 0x400 bytes.

| Offset | Type | Meaning |
|---|---|---|
| 0x0 | s16[3] | One end of the weapon in this frame |
| 0x6 | s16[3] | The other end |

12 bytes per animation frame. The sword (DLL 251, `sword_addTrailPoints`) draws a
smooth curve through four frames. Checked: all 42 lists are in range, and in 31 of
them the two points keep the same distance to within 1 unit. The other 11 belong
to an older version with one point (6 bytes) per frame: Krystal's animations 29,
30, 31, 38, 57, 58 and 60, and `ClubSharpClaw`'s 16, 21 and 23 among them.

## Maps

The world is a grid of cells of 640 × 640 units. A map is a rectangle of cells;
each cell shows one block of geometry.

### `MAPS.bin` and `MAPS.tab`

98 maps, not compressed. The table has seven u32 offsets per map, one per part.
Loaded by `mapLoadRecords`.

| Part | Contents |
|---|---|
| 0 | Header, 0x38 bytes |
| 1 | Grid: one u32 per cell |
| 2, 3 | Visibility: 8 bytes per cell each. Two versions; `trackGetBlockLinks` picks one |
| 4 | Object list |
| 5 | Visibility of the other layers: 16 bytes per group |
| 6 | Padding; not used by the loader |

Header:

| Offset | Type | Meaning |
|---|---|---|
| 0x00 | s16, s16 | Width and height in cells |
| 0x04 | s16, s16 | Cell of the map's origin |
| 0x08 | u16 | Size of the object list in bytes |
| 0x0C-0x18 | | RAM pointers, 0 in the file |
| 0x1C | s16 | Number of objects |
| 0x1E | s16 | Number of 16-byte groups in part 5 |

Grid cell:

| Bits | Meaning |
|---|---|
| 0-6 | Group in part 5, 0x7F = none |
| 17-22 | Block within the track group |
| 23-28 | Track group, index into `TRKBLK.tab`. 0x3F: the cell is empty |

The other bits are 0 except in 10 cells; no use was found.

Visibility is made of 4-bit numbers; 7 is subtracted from each. Four of them make
a rectangle around the cell: x from, z from, x to, z to, in cells (in this order:
bits 12-15, 4-7, 8-11, 0-3). The 8 bytes of parts 2 and 3 hold four rectangles.
Part 5 holds two rectangles for each of the four other layers.

Object placement (13,870 in all):

| Offset | Type | Meaning |
|---|---|---|
| 0x00 | u16 | Object id, see `OBJINDEX.bin` |
| 0x02 | u8 | Length of this record in words |
| 0x03 | u8 | One bit per act, 1 to 8. Set: the object is **not** there in that act |
| 0x04 | u8 | When it loads. 1 always, 2 never by itself, 4 by the distance to the player, 8 to the camera, 0x10 with an object group (byte 6 is its number), 0x20 with its block |
| 0x05 | u8 | 0x80, 0x40, 0x20: the same for acts 9, 10 and 11. 1: no fading by distance; 2 and 4: fades by the distance to the player or the camera |
| 0x06 | u8 | Distance at which it loads, in units of 8 |
| 0x07 | u8 | Distance at which it can be seen |
| 0x08 | f32[3] | Position |
| 0x14 | u32 | Placement number; sequences use it to find the object |
| 0x18 | | Settings, different for each kind of object |

Checked: the parts of all maps have exactly the size the header asks for, except
`bossdrakorrock` (91) and `kameriancolumn` (95), whose grid is empty. All ids exist
in `OBJINDEX.bin`. The size of the object list in the header is wrong in seven maps
(6, 9, 17, 60, 83, 91, 95), and maps 91 and 95 count one object but hold none.

### `MAPINFO.bin`

98 records of 32 bytes. Read by `mapFindStart` and `mapReadType`.

| Offset | Type | Meaning |
|---|---|---|
| 0x00 | char[28] | Name of the map |
| 0x1C | u8 | Kind: 0 level, 1 map that moves like an object, 3 front end |
| 0x1D | u8 | 0x45 in all records |
| 0x1E | s16 | Object to create for maps of kind 1 |

### `globalma.bin`

Where the maps lie in the world. 48 records of six s16 and one end record. Loaded
by `mapInitWorld`.

| Offset | Meaning |
|---|---|
| 0, 2 | Cell x and z |
| 4 | Layer, -2 to 2 |
| 6 | Map number; negative ends the list |
| 8, 10 | Two more maps to keep loaded, or -1 |

### `TRKBLK.tab`

55 u16: first block of each track group, then 0xFFFF. The last value, 1102, is the
number of blocks. Block = value of the group + block within the group
(`mapOpenAt`).

### `BLOCKS.bin` and `BLOCKS.tab`

1,102 pieces of landscape of 640 × 640 units. An entry is a u32 with the memory
needed and then compressed data. Loaded by `blockLoad`.

| Offset | Type | Meaning |
|---|---|---|
| 0x00 | offset | Textures, 12 bytes each |
| 0x04 | offset | Vertices, 16 bytes each. Always 0x50, the size of this header |
| 0x08 | offset | Triangles, 8 bytes each |
| 0x0C | offset | Shapes, 0x18 bytes each, plus one end record |
| 0x10 | offset | Edges for collision, 18 bytes per triangle |
| 0x30 | u16 | Flags: 0x10 or 0x18. 8 = the vertices are animated, so two more copies are made |
| 0x32 | s16 | Number of vertices |
| 0x34 | s16 | Number of triangles |
| 0x36 | s16 | Number of shapes |
| 0x3A, 0x3E | s16 | Unknown |
| 0x40, 0x42 | s16 | Lowest and highest y |
| 0x44 | u16 | Size of the unpacked block |
| 0x4A | u8 | Number of textures |

The rest of the header is filled in at run time and holds leftovers of the tool that
wrote the file, mostly pieces of text.

| Part | Layout |
|---|---|
| Texture | u32 `TEX1.bin` number; u32 0; u8 width, u8 height, u8[2] flags |
| Vertex | The N64 vertex: s16 x, y, z; u16 0, 1 or 2 (unknown); s16 u, v; u8 red, green, blue, alpha |
| Triangle | u8 0 or 128 (unknown), u8[3] vertices counted from the first vertex of the shape, u32 leftovers. On loading the leftovers are replaced by the normal |
| Edges | Three unit vectors (s16[3], 0x7FFF = 1), one per side of the triangle |

Shape:

| Offset | Type | Meaning |
|---|---|---|
| 0x00 | u32 | Flags for the renderer. 0x20000000: water surface that the loader moves. 0x200000: never drawn, only there for collision (`trackCullShapes` skips it) |
| 0x04 | s16 | First vertex |
| 0x06 | s16 | First triangle |
| 0x08, 0x0A | s16 | Lowest and highest y |
| 0x0C, 0x0E | s16 | Leftovers |
| 0x10 | s16 | -1 |
| 0x12 | u8 | Texture, 0xFF = none |
| 0x13 | u8 | 0, 254 or 255, unknown |
| 0x14 | u8 | Group number, used to animate or hide shapes together |
| 0x15 | u8 | Unknown |
| 0x16 | u8 | RAM |

Checked in all blocks: the parts follow each other without gaps, first vertices and
triangles rise to the counts in the header, all 209,136 triangles stay inside their
shape, and the lowest and highest y are right.

### `HITS.bin` and `HITS.tab`

Invisible walls and edges on the ground, 8,235 lines. The table has an entry for
each of the 1,102 blocks; 653 blocks have lines. Loaded with the block by
`blockLoadHitLines`; `hitLinesRebuild` collects the lines around the player.

| Offset | Type | Meaning |
|---|---|---|
| 0x00 | s16, s16 | x of both ends, 0-640 |
| 0x04 | s16, s16 | y of both ends |
| 0x08 | s16, s16 | z of both ends, 0-640 |
| 0x0C | u8, u8 | Height at both ends (mostly 40) |
| 0x0E | u8 | Bits 0-3: ignored for the player, sidekick, enemies, others. Bits 4-6: surface (0 stone, 1 vines, 2 blank). Bit 7: 0x0C is one s16 height. For a wall, bits 1-3: neither, top or bottom, none = both |
| 0x0F | u8 | Bits 0-5: type, 1-17 in the file. Bit 6: switched off, set by the loader when an end lies outside the block. Bit 7: only reported, does not block |
| 0x10 | s16 | Identity number, or -1 |
| 0x12 | s16 | 0 |

An entry is padded to 8 bytes. The types, with the number of lines in the ROM:

| Type | Name | Type | Name | Type | Name |
|---:|---|---:|---|---:|---|
| 1 | Norm (5,069) | 6 | Ledge (742) | 14 | Crawl (18) |
| 2 | Drop (1,098) | 8 | Cold Water (4) | 15 | Hop (11) |
| 3 | Wall (139) | 10 | Ladder (29) | 16 | Water Ledge (105) |
| 4 | Jump (245) | 12 | Steps (10) | 17 | Drop2 (78) |
| 5 | Jump Drop (609) | 13 | Boundary (78) | 11, 18 | Push Pull, Push Shove: none |

These names, those of the acts and distances in [placement records](#mapsbin-and-mapstab) and of the commands in sequences come from the level editor
in [an older program on the demo disc](kiosk_leftovers.md#defaultdol); each was compared with the code of the ROM (`hitLinesTest`, `mapIsInAct`, `mapShouldCreate`, `objCalcOpacity`).

### `MODLINES.bin` and `MODLINES.tab`

The same 20-byte lines for objects, such as doors and platforms that can be climbed.
40 entries, 5 of them empty, 323 lines. The object definition (0x78) names the entry.
Loaded by `modLinesLoad`.

### `VOXMAP.bin` and `VOXMAP.tab`

Where enemies and other characters can go. 1,102 entries, one per block; 416 are
filled. Compressed. Loaded by `voxLoadMap`, read by `voxLineOfSight`. A cell is 10
× 10 × 10 units, so a layer of a block has 64 × 64 cells.

| Offset | Type | Meaning |
|---|---|---|
| 0x04 | s32 | Lowest layer: y / 10 |
| 0x0C | s32 | Highest layer + 1 |
| 0x14 | offset | Tiles |
| 0x1C | offset | Index |
| 0x24 | offset | Bitmap (always 0x2C) |

The offsets at 0x18, 0x20 and 0x28 belong to a second level that is not in the files.

| Part | Layout |
|---|---|
| Bitmap | 32 bytes per layer: one bit for each tile of 4 × 4 cells, low bits first. 0 = the tile is empty |
| Tiles | 4 bytes for each bit that is set: 2 bits per cell, 0 = free, 1-3 = kinds of obstacle |
| Index | 3 bytes per layer: two 12-bit numbers, the number of tiles before the first and the second half of the layer |

Checked: in all entries the size of each part follows exactly from the number of
layers and set bits. Entry 37 unpacks to 26,327 bytes. The loader refuses anything above
0x5000, so this one can never be used.

### `WARPTAB.bin`

96 records of 16 bytes: f32 x, y, z; s32 layer (-2 to 2). 54 are filled.
`mapWarp` reads one, `mapWarpUpdate` moves the player there. Triggers and
sequences start warps. Checked against the world grid: all but numbers 0 and 68 end
up inside a map.

### `MAPSETUP.ind` and `MAPSETUP.tab`

A list of start positions. No code loads either file.

* `MAPSETUP.ind`: 100 u16. Map *m* owns the positions from value *m* to value *m* + 1.
* `MAPSETUP.tab`: 281 positions, f32 x, y, z, in world coordinates.

Checked: the last value of the index is 281. Map 0 has the position the ready-made
save in `SAVEGAME.bin` uses for Sabre. Many moving maps share the placeholder (3.6, 7,
28.9).

### `SKYANIM.bin` and `SKYANIM.tab`

Sky colours. The first file holds 2,816 RGB triples (3 bytes), which form 11 rows of
256 colours: a smooth run from the horizon to the top of the sky for 11 moments of the
day, from night over sunrise and noon to night. The second is the u16 list 0, 11, -1:
one set of 11 rows. No code loads either file, so the use is concluded from the contents.

## Textures and pictures

### `TEX0.bin` and `TEX0.tab`

1,045 textures (1,699 frames) for the interface, fonts and effects. Loaded by
`texLoadActual`; the tables are read by `texInit`.

The top byte of a value in the table is the number of frames, the rest the offset. An
entry with one frame is just compressed data. An entry with *n* > 1 frames starts with
*n* + 1 pairs {u32 offset, u32 unpacked size}; the last pair holds the size of the entry
and 0. Every frame is compressed on its own. An unpacked frame:

| Offset | Type | Meaning |
|---|---|---|
| 0x00, 0x01 | u8 | Width and height, low 8 bits |
| 0x02 | u8 | Low half: format. High half: kind of blending |
| 0x03, 0x04 | s8 | Offset when drawn as a picture |
| 0x05 | u8 | RAM: users |
| 0x06 | u16 | Flags: 4 transparent, 0x100 mipmaps, 0xC000 special tile set-up; 1, 0x40 and 0x80 unknown |
| 0x08 | u32 | RAM: display list |
| 0x0C | u8 | Number of frames, only in the first |
| 0x0E | u16 | Probably speed of the animation |
| 0x10-0x17 | | RAM |
| 0x18 | u16 | Size of the pixels, low 16 bits |
| 0x1B | u8 | High half: width, bits 8-11. Low half: height, bits 8-11 |
| 0x1C, 0x1D | u8 | Horizontal wrap mode (0 repeat, 1 mirror, 2 clamp) and mask |
| 0x1E, 0x1F | u8 | The same, vertical |
| 0x20 | | Pixels |

| Format | Pixels |
|---:|---|
| 0 | RGBA, 32 bits |
| 1 | RGBA, 16 bits |
| 2, 3 | Grey, 8 and 4 bits |
| 4, 5, 6 | Grey with alpha, 16, 8 and 4 bits |
| 7 | 16 colours; the RGBA16 palette follows the pixels |

Odd lines are stored the way texture memory wants them: the two halves of every 64 bits
are swapped (128 bits for format 0).

Checked: all 5,863 frames of both files unpack to the exact size, and the size of the
pixels fits format, width and height. Exceptions: 233 textures of `TEX1.bin` with
mipmaps (32 × 32 down to 2 × 2 in 2,736 bytes, height given as 44), and one texture in
each file with 8 spare bytes. Several hundred were looked at and are right.

### `TEX1.bin` and `TEX1.tab`

3,652 textures (4,164 frames) for models and maps, in the same format. Models and
blocks name them by number.

### `TEXTABLE.bin`

1,415 u16 and 0xFFFF: texture id used by code → number in `TEX0.bin`. Bit 15 would
select `TEX1.bin`, but no entry has it. 413 entries are 0; the other 1,002 differ. A
negative id passed to `texLoadActual` skips this table.

### `FONTS.bin`

A u32 with the number of fonts (6), then 0x8C0 bytes per font. Loaded by `fontLoadAll`.

| Offset | Type | Meaning |
|---|---|---|
| 0x00 | char[32] | Name |
| 0x20 | s16[4] | Fixed width (0 = proportional), line height, width of a space, width of a tab |
| 0x28 | u8 | RAM: users |
| 0x40 | s16[64] | Textures: numbers in `TEX0.bin`, ended by -1 |
| 0xC0 | u32[64] | RAM: loaded textures |
| 0x1C0 | 224 × 8 | Characters 0x20-0xFF: u8 texture (0xFF = no such character), u8 advance, s8 x, s8 y, u8 left, top, width and height in the texture |

| Font | Textures | Characters |
|---|---:|---:|
| `FunFont` | 4 | 69 |
| `DinoSubtitleFont1` | 3 | 94 |
| `DinoSubtitleFont2` | 5 | 115 |
| `SubtitleFont` | 3 | 71 |
| `DinoMediumFontIn` | 61 | 68 |
| `DinoMediumFontOut` | 61 | 68 |

Checked: all characters lie inside their texture, except `^ _ { | } ~` in
`DinoSubtitleFont2`.

### `SCREENS.bin` and `SCREENS.tab`

Two full pictures, not compressed: the title cards "Sabre's Adventure..." and
"Krystal's Adventure...". Loaded by the screen DLL (`screenLoad`).

| Offset | Type | Meaning |
|---|---|---|
| 0x00 | u16, u16 | Width 320, height 240 |
| 0x04 | | 12 zero bytes |
| 0x10 | u16[] | RGBA16 pixels, odd lines swapped as in textures |

## Models and animation

### `MODELS.bin` and `MODELS.tab`

1,028 models. An entry has 8 bytes in front of the compressed data: s16 number of
animations, s16 size of the largest one, s16 1 = stream the animations instead of loading
all of them (39 models), s16 0. Loaded by `modelLoadActual`.

| Offset | Type | Meaning |
|---|---|---|
| 0x00 | offset | Textures: u32 `TEX1.bin` number, u8 width, height, u8[2] flags |
| 0x04 | offset | Vertices, as in blocks (always 0x80) |
| 0x08 | offset | Shapes, 16 bytes each, plus one end record |
| 0x0C | offset | F3DEX2 display list |
| 0x14 | offset | u16 per vertex: offset of its record in the lighting data, or 0 |
| 0x18 | offset | Lighting data |
| 0x1C | offset | Morph targets (24 models) |
| 0x20 | offset | Joints, 16 bytes each |
| 0x28 | offset | Hit spheres, 14 bytes each; garbage when there are none |
| 0x2C | offset | Three unit vectors per triangle, as in blocks (288 models) |
| 0x34 | offset | Bounding box per shape: s16 highest and lowest x, y, z. Room for one per triangle |
| 0x38 | offset | Changes to the display list for fading, 0x18 bytes each |
| 0x3C | offset | List of shapes, 12 bytes each: u32 0, s16 -1 or a number near a display list command, u16 0, u32 shape number. Probably shapes whose vertices or texture coordinates change while the game runs: `createModelInstance` copies the vertices when there are any |
| 0x50, 0x54 | offset | Two blocks with 4 bytes per joint each (30 models), probably sizes for collision |
| 0x58 | u32 | Size of the model |
| 0x60 | s16 | Unknown |
| 0x62 | s16 | Number of vertices |
| 0x64 | s16 | Number of triangles |
| 0x6C | s16 | Number of display list commands |
| 0x6E | u8 | Number of hit spheres |
| 0x6F | u8 | Number of joints |
| 0x70 | u8 | Number of shapes |
| 0x71 | u8 | Flags. 0x40: streamed, set by the loader. 1: morph targets 1-14 are blended separately from the others. 4 and 8 unknown |
| 0x73 | u8 | Number of textures |
| 0x74 | u8 | Not 0: the model needs its own copy of the vertices |
| 0x75 | u8 | Number of display list changes |
| 0x76 | u8 | Number of entries at 0x3C |

Offset 0x10, 0x24, 0x30, 0x40, 0x5C, 0x66 and 0x68-0x6A are filled in at run time.

Shape:

| Offset | Type | Meaning |
|---|---|---|
| 0x0 | u8 | Texture, 0xFF = none |
| 0x1 | u8[3] | Up to three joints that move it, 0xFF = none |
| 0x4 | u8 | Probably number of different positions |
| 0x5 | u8 | Number of vertices |
| 0x6 | u16 | First vertex |
| 0x8 | u16 | Display list command of the first triangle |
| 0xA | u16 | Unknown, mostly 0 |
| 0xC | u32 | Low 11 bits: first triangle. The rest: flags for the renderer. 0x200000: never drawn, only there for collision |

Lighting data: groups of {u16 number of records, u8 joint, records}, ended by a 0 word. A
record is a normal shared by up to eight vertices:

| Part | Meaning |
|---|---|
| s8[3] | Normal |
| u8[3] | F9 F9 F9 or another value, probably a second normal or colour |
| 3 bits | Number of further vertices |
| 12 bits each | Vertex numbers; the record is filled up to a full byte |

Other records:

| Part | Layout |
|---|---|
| Joint | s8 parent (-1 = root), u8 matrix, u8[2] animation data (RAM), f32 x, y, z from the parent |
| Hit sphere | s16 joint, s16 radius, s16 x, y, z, two bytes unknown, u8 unknown, u8 group |
| Morph targets | s16 number of points, s16 offset of the moves, s16 number of targets, u16[] points (record numbers in the lighting data) and 0xFFFF; then per target one u32 per point: signed 10-bit moves, x in the lowest bits, then y and z |
| Display list change | u32[2] normal command, u32[2] see-through command, s16 command number |

The display list uses texture numbers instead of addresses; `modelLinkTextures` puts the
addresses in. Vertices are addressed through segment 5, matrices through segment 3.

Checked in all 1,028 models: every part has the size its count asks for, the display
list draws exactly the number of triangles in the header and never loads a vertex or matrix
that does not exist, the shapes cover every triangle once, and no vertex appears twice in
the lighting data. The triangles of the 21 shapes that are never
drawn (in 17 models) stand behind the end of the list. They have no command that loads their vertices; their numbers count
from the first vertex of the shape. Model 590, a head on a neck, loads only one matrix although it has three joints; the joints of its vertices are
in the lighting data.

### `MODELIND.bin`

1,418 u16 and 0xFFFF: model id → number in `MODELS.bin`. All 1,028 models are listed. 391
entries are 0. `modelLoadActual` uses it for ids from 0 up; a negative id is a `MODELS.bin`
number with the sign changed. Objects are loaded that second way (0x8002171C, 0x80021784),
so only DLL 325, which asks for a model by id, needs this table.

### `MODANIM.bin` and `MODANIM.tab`

The animations of each model. The table has 1,029 u16 offsets, without an end mark. The
data are s16 numbers in `ANIM.bin`; -1 starts a new bank. Loaded by `modelLoadAnimTable`. 188
models have animations.

### `ANIM.bin` and `ANIM.tab`

2,295 animations, not compressed. Loaded by `modLoadAnimActual`, decoded by `animDecodeFrame`.

| Offset | Type | Meaning |
|---|---|---|
| 0x0 | u8 | RAM: users |
| 0x1 | u8 | High half: 1 = loops. Low half: speed of blending into it |
| 0x2 | s16 | Offset of the frames |
| 0x4 | s16 | Offset of the root movement, 0 = none |
| 0x6 | u8 | Number of tracks |
| 0x7 | u8 | Number of frames |
| 0x8 | u8 | Size of a frame in bytes |
| 0x9 | u8 | 0 |
| 0xA | u16[] | Channels, three rotations per track |

A channel word holds a base value in its upper bits and in bits 0-3 the number of bits the
channel has in each frame. The frames are bit strings, first channel first. The game
interpolates between two frames.

| Word | Value in a frame |
|---|---|
| First: rotation | (word & 0xFFE0) + bits × 32; 65,536 = 360 degrees. Bit 4 set: another word follows |
| Next, bit 4 set: scale | (word & 0xFFC0) + bits × 2; 1,024 = 1. Bit 5 set: a position word follows |
| Next, otherwise: position | (word & 0xFFF0) + bits, or the whole word when it has 0 bits; in 1/32, added to the joint's own offset |

A joint turns around x first, then y, then z (`animAnglesToQuat`), then its parent moves it. Of the
502 animations whose frames have an odd total size, 91 lack their last byte in the ROM.

Root movement: f32, probably scale; s16 number of points *n*; then for x, y, z and three
rotations either 0 or a mark followed by *n* s16.

Checked in all animations: the channel list ends exactly where the frames begin, and the
bits of all channels, rounded up, give the size of a frame.

### `AMAP.bin` and `AMAP.tab`

Which track of an animation moves which joint. The table has one u32 offset per model. An
entry has one row per animation of the model: one byte per joint, the number of the track,
padded to 8 bytes. Loaded by `modelLoadAnimTable` and `modLoadAnimActual`. Checked: for all models the
size is animations × padded joints, and all 5,440 rows name tracks that exist.

## Cutscenes

Run by the animation DLL (3, `animseq`).

### `OBJSEQ.bin` and `OBJSEQ.tab`

1,104 sequences, 238 of them empty. The table holds u16 offsets in units of 8 bytes, ended
by 0xFFFF. A sequence is a list of up to 15 actors; 3,089 in all. Loaded by
`animseqPlay`.

| Offset | Type | Meaning |
|---|---|---|
| 0x0 | u32 | 0, or the number of an object placed in the map (its offset 0x14), which plays this part |
| 0x4 | u16 | Flags. 0x4000: the actor is played by the object `Override` (id 6), which stands in for the object with this id. 0x8000, 0x80 and 0x3F00 change how the actor is set up; not worked out one by one. Low 7 bits: a number used together with 0x80 |
| 0x6 | u16 | Object id. 0xFFFF = the object that starts the sequence, 0xFFFE = the camera |

Checked: all ids exist, and the 44 placement numbers all belong to placed objects.

### `OBJSEQ2CURVE.tab`

2,048 u16 and 0xFFFF: number of the first curve of each sequence. Actor *k* uses curve
first + *k* (`animseqLoadActor`). Only the first 1,104 belong to sequences. In 67 sequences
the next one starts too early for the number of actors.

### `ANIMCURVES.bin` and `ANIMCURVES.tab`

What each actor does. The table has 7,802 records {u16 size, u16 number of commands, u32
offset}, ended by -1. The first 4,026 belong to sequences; the remaining 3,776 are 944
copies of the same four template curves. Loaded by `animseqLoadActor`.

A curve starts with commands of 4 bytes: u8 command, u8 frames until the next command, s16
value.

| Command | Meaning |
|---:|---|
| 0 | Set the time (value) |
| 255 | Length of the sequence |
| 1 | Move the feet at the speed of the walk, on or off |
| 2 | Start an animation |
| 3 | Take over the real object |
| 4 | Face: morph target (low byte) and its speed |
| 6 | Sound; low 12 bits number - 1, high 4 bits volume |
| 7 | Ground mode: whether the actor is set on the ground |
| 9 | Marks the time from which a sequence is played through when it is started part-way |
| 11 | The next *value* words are conditions and jumps (low 6 bits operation) |
| 13 | Action; high 4 bits kind (0 music, 2 environment, 6 warp, 7 sound, 8, 14 and 15 eye textures, others unknown), low 12 bits number |
| 14 | Show a text. Rare's name: storyboard |
| 15 | Sound, with a value from the next command word; not worked out further |
| 5, 127 | Unknown |

Then keys of 8 bytes: f32 value, u8 shape of the curve up to the next key (bits 0-1:
0 smooth, 1 straight, 2 and 3 a jump; bits 2-7: slope of a smooth curve in 1/16), u8 channel (low 5 bits), s16 frame. Keys are sorted by channel and time.

| Channel | Meaning |
|---:|---|
| 0, 1, 2 | Turn the first joint the object definition names (probably the head), in degrees |
| 3 | Opacity |
| 4 | Time of day |
| 5 | Scale |
| 6, 7, 8 | Rotation in degrees: around z, y, x |
| 9 | Speed of the animation |
| 10 | Frames to blend animations |
| 11, 12, 13 | z, y, x |
| 14 | Field of view when the actor is the camera, kept between 35 and 125 |
| 15, 16 | Move the textures numbered 0 and 1 in the object definition (probably the eyes) sideways and up or down |
| 17 | Turns the second joint the object definition names (probably the jaw) |
| 18 | Volume of the running sound |

Checked: sizes and offsets of all curves follow each other without gaps, and all 144,990
keys have a channel from 0 to 18 in rising order.

## Actions

Four files with numbered records. Triggers, sequences and object DLLs start them by number.

### `MUSICACTIONS.bin`

512 records of 32 bytes, 256 filled. Action *n* is record *n* - 1. Read by `amSeqPlay`.

| Offset | Type | Meaning |
|---|---|---|
| 0x02 | u8 | Fall-off with distance; 2 = square |
| 0x03 | u8 | 0 distance in space, 1 ignore height, 2 height only |
| 0x04, 0x06 | u16 | Full volume up to this distance, silent from this distance |
| 0x10 | u8 | Player: 0 and 1 play ambient sequences, 2 and 3 music |
| 0x11 | u8 | Sequence + 1, 0 = stop |
| 0x12 | u8 | Volume |
| 0x13 | u8 | Tempo, 0 = keep |
| 0x14 | u8 | Unknown |
| 0x15 | u8 | Fade time in steps of 6 frames |
| 0x16, 0x18, 0x1A | u16 | One bit per channel of the sequence: start again, off, on |

The rest is 0. The exact roles of the masks at 0x16 and 0x18 are not proven.

### `CAMACTIONS.bin`

128 records of 16 bytes, 99 filled. Action *n* is record *n* - 1. Read by
`camcontrolLoadAction`.

| Offset | Type | Type 0 (96 records, DLL 84) | Type 1 (3 records, DLL 93) |
|---|---|---|---|
| 0x0 | u8 | 0 | 1 |
| 0x1 | u8 | Frames for the change | The same |
| 0x2 | u8 | Field of view | Probably distance |
| 0x3 | u8 | Nearest distance | Angle in degrees |
| 0x4 | u8 | Farthest distance | Unknown |
| 0x5 | s8 | Height to look at | Unknown |
| 0x6, 0x8 | u8 | Lowest and highest camera position | |
| 0x7 | s8 | Flag | |
| 0x9, 0xA | u8 | Limits, unknown | |
| 0xB, 0xC | u8 | Smoothing in 1/255 | |

### `LACTIONS.bin`

Light actions: 1,024 records of 0x28 bytes, 605 filled. Read by `envLightFxStart`,
`envLightFxStartForced`, the effects DLL and seven objects.

| Offset | Type | Meaning |
|---|---|---|
| 0x00 | u16 | Fade time |
| 0x04 | s16[3] | Position relative to the object |
| 0x0A, 0x0C | s16 | Direction |
| 0x0E | u16 | Number of this record + 1 |
| 0x10 | u16 | Slot, so that another action can switch the light off; 0xFFFE = any |
| 0x12 | u8 | 1 on, 2 off, 0x10 follows the object, 0x20 surrounding light, 0x40 belongs to another object |
| 0x13 | u8 | More flags, unknown |
| 0x15 | u8[3] | Colour |
| 0x18 | u8[3] | Second colour |
| 0x1B | u8 | Kind: 2 and 5 are handled by DLLs 57 and 58, the others by `newlfx` |
| 0x1D, 0x1E | u8 | Range of a random value |
| 0x22 | u8 | Flicker: 0 at random, otherwise speed |

The other bytes are 0 or unknown. Checked: the number at 0x0E is right in all 605 records.

### `ENVFXACT.bin`

Sky, clouds, fog and weather: 1,024 records of 0x60 bytes, 445 filled. Read by
`envFxActionStart` and `envFxActionStartNoFade`, which pass the record to the DLL for its kind.

| Kind (0x5C) | Records | DLL |
|---:|---:|---|
| 0, 1, 2, 4 | 139 | `newclouds` |
| 3 | 143 | `newfog` |
| 5 | 93 | `newday` |
| 6 | 70 | `minic` (sky) |

| Offset | Type | Meaning |
|---|---|---|
| 0x04, 0x08 | f32 | Depends on the kind |
| 0x0C, 0x14, 0x1C | u8[8] | Red, green and blue at 8 times of the day |
| 0x24 | u16 | Number of this record + 1 |
| 0x26 | u16 | Slot |
| 0x2A, 0x2C | u16 | Durations |
| 0x2E, 0x3E | u16[8] | Fog: near and far at 8 times of the day. Day: texture ids |
| 0x4E, 0x50 | u16 | Hour and minute |
| 0x58 | u8 | Flags: 1 on, 2 off, others unknown |
| 0x59 | u8 | More flags |
| 0x5C | u8 | Kind |

Fields not listed depend on the kind and are not worked out. Checked: the number at 0x24 is
right in all 445 records.

## Sound

### `AUDIO.bin` and `AUDIO.tab`

25 parts, loaded by `amInit`, the music DLL (`amseq_ctor`) and the sound DLL
(`amsfx_ctor`).

| Part | Contents |
|---|---|
| 0 | 3,072 sound effects of 14 bytes, 2,760 filled |
| 1 | 111 music sequences |
| 2 | 38 ambient sequences |
| 3-23 | 21 reverb settings of 0x18C bytes: s32 number of sections, s32 length, then 8 s32 per section, as in the N64 audio library |
| 24 | u32 4, the reverb setting to use |

Sound *n* is record *n* - 1 (`amSfxGetDef`):

| Offset | Type | Meaning |
|---|---|---|
| 0x0 | u16 | Sample in `SFX.bin` counted from 1. With bit 15: speech in `MPEG.bin` counted from 1 |
| 0x2 | u8 | Volume, 0 means 63 |
| 0x3 | u8 | Lowest volume with distance |
| 0x4 | u8 | Pitch in percent, 0 means 100 |
| 0x5 | u8 | Pan, 0 means 64, the middle |
| 0x6 | u8 | Reverb |
| 0x7 | u8 | Bits 0-1 not 0: volume depends on distance |
| 0x8 | u16 | Unknown, mostly 0 |
| 0xA, 0xC | u16 | Full volume up to this distance, silent from this distance |

Parts 1 and 2 are "S1" files of the N64 audio library: "S1", u16 number, then {u32 offset,
u32 length} each. A sequence has 16 u32 track offsets (0 = none) and u32 384 ticks per beat,
then the tracks in the library's compact form. Checked: all sequences and all track offsets
are in range. 23 music and 2 ambient sequences are empty (97 bytes). The notes were not
decoded.

### `SFX.bin` and `SFX.tab`

### `AMBIENT.bin` and `AMBIENT.tab`

### `MUSIC.bin` and `MUSIC.tab`

Three sound banks in the format of the N64 audio library. Part 0 is the bank file ("B1",
u16 number of banks, u32 offsets), part 1 the samples. A bank lists instruments, an
instrument lists sounds, a sound points to envelope, key range and wave table; all offsets
count from the start of the file. The structures are `ALBankFile`, `ALBank`, `ALInstrument`,
`ALSound` and `ALWaveTable` of the library.

| File | Rate | Instruments | Sounds | Samples |
|---|---:|---:|---:|---:|
| `SFX.bin` | 44,100 | 1 | 977 | 940 |
| `AMBIENT.bin` | 22,050 | 38 | 126 | 124 |
| `MUSIC.bin` | 22,050 | 128 | 608 | 571 |

All samples are ADPCM, 9 bytes per 16 values; each has its own code book. Checked: every
sample lies inside part 1, none overlap, and the gaps between them are at most 6 bytes of
padding.

### `MPEG.bin` and `MPEG.tab`

1,033 recordings: the speech. The table has 1,034 u32 offsets; the last is the size of the
file, and there is no end mark. Each recording is a run of plain MPEG layer III frames,
22,050 Hz, mono, 24 kbit/s (997 recordings) or 40 kbit/s (36), then 8 or 10 bytes of 0xFF.
One of the 24 kbit/s recordings, 512, is different: MPEG 2.5, 11,025 Hz, joint stereo. Played
by `mpegPlayTrack`, decoded on the RSP. All together 79 minutes. Checked: the frames of every
recording end exactly at the filling. `tools/dino/speech.py` takes the frames apart and puts them
together again.

## Text and game state

### `GAMETEXT.bin` and `GAMETEXT.tab`

610 texts in 6 languages. Loaded by DLL 21 (`gametext`). The table starts with u16 6 and u16
610, then per language:

| Part | Meaning |
|---|---|
| u32 | Start of the language in `GAMETEXT.bin` |
| u8[610] | Number of lines |
| u16[610] | Size in bytes |
| u16[610] | Offset within the language, in units of 2 bytes |

A text is one u16 per line (a time or a code), then the lines, each
ended by 0. `|` separates the parts of a line. Languages: English, French, German, Spanish,
Italian and Japanese. Only English is complete; the next four have a handful of menu texts,
Japanese has none. Checked: the sizes of all languages add up to the size of the file.

### `BITTABLE.bin`

2,336 game flags: small numbers in the save data that remember what has happened. Loaded by
`bitTableInit`; `bitTableGet` reads a flag and `bitTableSet` sets it.

| Offset | Type | Meaning |
|---|---|---|
| 0x0 | u16 | First bit |
| 0x2 | u8 | Bits 0-4: length - 1. Bit 5: setting it also announces a task. Bits 6-7: bank |
| 0x3 | u8 | Task number |

| Bank | Place in the save data | Bytes | Entries |
|---:|---:|---:|---:|
| 0 | 0x17AC | 0x80 | 509 |
| 1 | 0x13D4 | 0x200 | 1,351 |
| 2 | 0x12D4 | 0x100 | 279 |
| 3 | 0x15D4 | 0x100 | 44 |

153 entries are all 0 and not counted above. Bank 0 is cleared when a game is loaded. Flag
0x95 always reads 1, flag 0x96 always 0. Checked: no two flags of a bank share a bit.

### `SAVEGAME.bin` and `SAVEGAME.tab`

One ready-made save of 0x1800 bytes; the table is 0, 0x1800, -1 and is not loaded.
`gameplayLoadSlot` uses it for save slots from 4 up. Real saves go to flash memory in the same
layout. Known parts:

| Offset | Meaning |
|---|---|
| 0x0000 | Krystal, then Sabre, 12 bytes each: health at 1, highest health at 2 |
| 0x0020 | 2 × 0xB4 bytes of settings per character |
| 0x02F7 | Current character |
| 0x02F8 | Counter of saves |
| 0x02FC | f32 time played |
| 0x0300 | Name |
| 0x12D4-0x16D3 | Flag banks 2, 1 and 3 |
| 0x16D4 | Position per character, 16 bytes: f32 x, y, z, s8 rotation, s8 layer |
| 0x17AC | Flag bank 0 |
| 0x17F0 | Checksum, 8 bytes, stored twice |

The checksum is the exclusive or of the first 0x2F5 u64 and of (their sum + 3); worked out by
hand it gives the stored value. The parts not listed are not worked out.

## Tables and empty files

### `TABLES.bin` and `TABLES.tab`

15 small tables, 195 words, not compressed. The offsets in `TABLES.tab` count u32
words, not bytes; the list ends with -1. `objInit` loads both files whole, and
`tablesGet(n)` (0x800213A0) returns the address of table *n*. For a number
outside the list it returns the start of the file, which is table 0.

Only three DLLs call `tablesGet`, and nothing else touches the two files:

| Caller | Table | Use |
|---|---:|---|
| `texscroll` (DLL 348), `texscroll2` (DLL 347) | 14 | Finds the texture that an object of this kind sets in motion |
| `Trigger_loadTextures`, `Trigger_freeTextures` (DLL 325, commands 21 and 22) | 2 + the number in the command | Loads or frees a list of textures ahead of time |

The placed triggers hold just one command of each of these two kinds. Both sit in one trigger in
`CloudRunner - Dungeon` and name table 2, which is empty. Their flags
(4 and 8, without 1 or 2) also keep them from ever running. So table 14 is the only one
the game makes use of.

| Table | Words | Contents | Read by |
|---:|---:|---|---|
| 0 | 18 | u32 list, ended by -1: 17 numbers from 2,283 to 4,233, two of them twice. Probably textures of an older build | Nothing |
| 1 | 1 | Only -1: an empty list | Nothing |
| 2 | 1 | Only -1: an empty texture list | A trigger command that never runs |
| 3 | 8 | u32 list, ended by -1: 4586, 4587, 4597, 4108, 4112, 4232, 3910 | Nothing. Trigger list 1, but no trigger names it |
| 4 | 2 | u32 list, ended by -1: 5220 | Nothing. Trigger list 2, but no trigger names it |
| 5 | 2 | Four u16: 35, 105, 51, 29 | Nothing |
| 6 | 32 | f32: 120 everywhere, only number 1 is 320 | Nothing |
| 7 | 32 | f32: 120 everywhere, only number 0 is 640 | Nothing |
| 8 | 2 | u8: 3, 5, 7, 10, 12, 15, 20 and a filler byte | Nothing |
| 9 | 2 | u8: 0, 0, 10, 20, 35, 50, 75, 100 | Nothing |
| 10 | 2 | u8: 0, 10, 20, 30, 40 and three filler bytes | Nothing |
| 11 | 30 | 15 pairs of f32: (0.075, 1.13), (0.085, 1.11), (0.1, 1.07), (0.11, 1.04), (0.12, 1.0), then ten times (0.07, 1.0) | Nothing |
| 12 | 3 | u8: 0, 80, 180, 220, 255, then zeros | Nothing |
| 13 | 2 | u8: 80, 100, 100, 60, 80, 100 and two filler bytes | Nothing |
| 14 | 58 | u32: 0x8000 + number in `TEX1.bin`, 0 = none; 47 are filled | `texscroll`, `texscroll2` |

Tables 3 and 4 have the form the trigger commands expect, but their numbers cannot be right for
this ROM: the commands take them as texture ids, and `TEXTABLE.bin` ends at 1,414. `TEX1.bin` is too
short for them as well, with 3,653 entries at most. What the numbers in tables 5 to 13 were for is not known. They do not
occur a second time anywhere in the ROM, so no code holds a copy of them.

The s16 at 0x18 of a placed `texscroll` or `texscroll2` is the entry of table 14, and
the s16 at 0x20 of a `texscroll2` a second one (-1 = none).
Checked: all 47 numbers exist in `TEX1.bin`, and all 343 placed objects have a first entry inside the
table. 22 objects in six shrines (`MMShrine`, `ECShrine`, `GPShrine`, `CCShrine`, `WGShrine`, `NWShrine`)
give 300 as the second, far behind the end of the file: the game reads whatever is in memory there.

### `VOXOBJ.bin` and `VOXOBJ.tab`

Meant for voxel maps of moving objects, so that characters could find their way on a ship
or a lift. The feature is complete in the code but has no data: `VOXOBJ.bin` has 0 bytes, and
`VOXOBJ.tab` is 0, -1, a list with no entries.

| Function | What it does |
|---|---|
| `voxInit` (0x80006F50) | Loads `VOXOBJ.tab` next to `VOXMAP.tab` and counts its entries: 0 |
| `voxSetObject` | Sets the object whose own map is used. `camcontrolUpdate` passes the parent of the followed object in every frame |
| `voxFindMap` | Goes to `voxFindObjectMap` when such an object is set |
| `voxFindObjectMap` | Works out the map number from the object definition and looks for it in the cache |
| `voxQueueObjectMap`, `voxLoadObjectMap` | Load it from `VOXOBJ.bin` through the asset thread (job type 6) |

The loader is the same as for [`VOXMAP.bin`](#voxmapbin-and-voxmaptab), with the same limit of 0x5000 bytes, so the
format would be the same: compressed, one entry per block of 64 × 64 cells. The object definition
has these fields for it:

| Offset | Type | Meaning |
|---|---|---|
| 0x7E | s8 | First entry of the object in `VOXOBJ`, -1 = none |
| 0x7F | u8 | Bits 0-3: blocks per row |
| 0x80, 0x82 | s16 | Cell where the object's first block starts, x and z |

Checked: 0x7E is -1 in all 1,269 objects. `voxSetObject` drops such an object at
once, so `voxFindObjectMap` and the two loaders never run.

### `CACHEFON.bin` and `CACHEFON2.bin`

Empty, 0 bytes each. In full the names are CACHEFONTSTAB and CACHEFONTSTEX, so they were
probably a table and pictures for ready-drawn letters.

No code can load them. Their numbers are 0x11 and 0x12. Every call of a function that reads files
(`queueLoadFile`, `romLoadFile`, `romLoadFileTo`, `queueReadFilePart`, `romReadFilePart`,
`romFileAddress`, `romFileSize`, `rzipReadFileSize`) in the core and in all DLLs gives the file number as a
constant, and none of them is 0x11 or 0x12. There are two exceptions: `texLoadActual` chooses between `TEX0.bin` and `TEX1.bin`, and the
asset thread passes on the number from the request it was sent. The font code
reads only `FONTS.bin` (0x10) and takes its letters from `TEX0.bin`.
