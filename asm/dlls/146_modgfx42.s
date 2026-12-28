# DLL 146 (id 0x102A): modgfx42 (effect script for modgfx (DLL 14))
# text 0x530, rodata 0x10, data 0x210, bss 0x0
.include "dll.inc"

dll_header 1, 1, 1
dll_ctor   modgfx42_ctor
dll_dtor   modgfx42_dtor
dll_export modgfx42_start  # 0
dll_header_end

dll_got
got_import gDLL_modgfx, 0x10
dll_gp_relocs
    .word modgfx42_start
dll_data_relocs
dll_got_end

dll_text

glabel modgfx42_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel modgfx42_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# object appears: wall of energy rings, 48 high, that widens (80-150 ticks); 0-2 blue, 3-4 yellow
# export 0
glabel modgfx42_start
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x3A8
/* 0028 */ sw     $s0, 0x24($sp)
/* 002C */ or     $s0, $a1, $zero
/* 0030 */ sw     $ra, 0x2C($sp)
/* 0034 */ sw     $gp, 0x28($sp)
/* 0038 */ sw     $a0, 0x3A8($sp)
/* 003C */ sw     $a2, 0x3B0($sp)
/* 0040 */ sw     $a3, 0x3B4($sp)
/* 0044 */ addiu  $at, $zero, 0x1
/* 0048 */ beq    $s0, $at, .L5C
/* 004C */ lui    $a1, 0x2
/* 0050 */ addiu  $at, $zero, 0x4
/* 0054 */ bne    $s0, $at, .L6C
/* 0058 */ nop
.L5C:
/* 005C */ lw     $a2, GOT_data($gp)
/* 0060 */ addiu  $t6, $zero, 0x50
/* 0064 */ addiu  $a2, $a2, %lo(data_1F8)
/* 0068 */ sh     $t6, 0x4($a2)
.L6C:
/* 006C */ lw     $a2, GOT_data($gp)
/* 0070 */ addiu  $at, $zero, 0x2
/* 0074 */ bne    $s0, $at, .L84
/* 0078 */ addiu  $a2, $a2, %lo(data_1F8)
/* 007C */ addiu  $t7, $zero, 0x6E
/* 0080 */ sh     $t7, 0x4($a2)
.L84:
/* 0084 */ lui    $at, 0x3F80
/* 0088 */ mtc1   $at, $f2
/* 008C */ lui    $at, 0x4000
/* 0090 */ mtc1   $at, $f12
/* 0094 */ lui    $at, 0x4080
/* 0098 */ mtc1   $at, $f14
/* 009C */ lw     $at, GOT_ro($gp)
/* 00A0 */ addiu  $t1, $zero, 0x2
/* 00A4 */ sw     $t1, 0x60($sp)
/* 00A8 */ lwc1   $f16, %lo(ro_0)($at)
/* 00AC */ lw     $at, GOT_ro($gp)
/* 00B0 */ addiu  $t2, $zero, 0x1
/* 00B4 */ sb     $t2, 0x8E($sp)
/* 00B8 */ lwc1   $f4, %lo(ro_4)($at)
/* 00BC */ addiu  $t1, $zero, 0x1
/* 00C0 */ lui    $at, 0x4120
/* 00C4 */ sb     $t1, 0xD6($sp)
/* 00C8 */ addiu  $t2, $zero, 0x15
/* 00CC */ mtc1   $at, $f6
/* 00D0 */ sh     $t2, 0xD4($sp)
/* 00D4 */ addiu  $t1, $zero, 0x4000
/* 00D8 */ lui    $at, 0x437F
/* 00DC */ sw     $t1, 0x108($sp)
/* 00E0 */ addiu  $t2, $zero, 0x3
/* 00E4 */ mtc1   $at, $f8
/* 00E8 */ sb     $t2, 0x136($sp)
/* 00EC */ addiu  $t1, $zero, 0x3
/* 00F0 */ addiu  $a3, $sp, 0x48
/* 00F4 */ lui    $at, 0x425C
/* 00F8 */ sb     $t1, 0x17E($sp)
/* 00FC */ addiu  $t2, $zero, 0x7
/* 0100 */ mtc1   $at, $f10
/* 0104 */ sh     $t2, 0x17C($sp)
/* 0108 */ subu   $t1, $a3, $a3
/* 010C */ addiu  $t2, $t1, 0x150
/* 0110 */ addiu  $at, $zero, 0x18
/* 0114 */ div    $zero, $t2, $at
/* 0118 */ mtc1   $zero, $f0
/* 011C */ addiu  $t6, $zero, 0x7
/* 0120 */ sh     $t6, 0xA4($sp)
/* 0124 */ addiu  $t5, $zero, 0x1
/* 0128 */ addiu  $t6, $zero, 0x2
/* 012C */ sb     $t5, 0xA6($sp)
/* 0130 */ sb     $t6, 0x106($sp)
/* 0134 */ lw     $v0, GOT_data($gp)
/* 0138 */ addiu  $t4, $zero, 0x2
/* 013C */ addiu  $t5, $zero, 0x1E
/* 0140 */ addiu  $t6, $zero, 0x15
/* 0144 */ sh     $t5, 0xEC($sp)
/* 0148 */ sh     $t6, 0x14C($sp)
/* 014C */ lw     $a0, GOT_data($gp)
/* 0150 */ lw     $t6, 0x3A8($sp)
/* 0154 */ addiu  $t8, $zero, 0x15
/* 0158 */ addiu  $t9, $zero, 0x4
/* 015C */ addiu  $t0, $zero, 0x15
/* 0160 */ addiu  $t5, $zero, 0x3
/* 0164 */ lw     $v1, GOT_data($gp)
/* 0168 */ sh     $t8, 0x5C($sp)
/* 016C */ sw     $t9, 0x48($sp)
/* 0170 */ sh     $t0, 0x74($sp)
/* 0174 */ addiu  $t3, $zero, 0x15
/* 0178 */ sw     $t4, 0x78($sp)
/* 017C */ addiu  $t7, $zero, 0x4
/* 0180 */ sb     $t4, 0xEE($sp)
/* 0184 */ sw     $t4, 0x120($sp)
/* 0188 */ sb     $t5, 0x14E($sp)
/* 018C */ addiu  $v0, $v0, %lo(data_1B0)
/* 0190 */ sh     $t3, 0x8C($sp)
/* 0194 */ sw     $t7, 0x90($sp)
/* 0198 */ addiu  $t8, $zero, 0x1
/* 019C */ addiu  $t9, $zero, 0x7
/* 01A0 */ addiu  $t0, $zero, 0x4
/* 01A4 */ addiu  $t4, $zero, 0x3
/* 01A8 */ addiu  $t5, $zero, 0x1E
/* 01AC */ sb     $t8, 0xBE($sp)
/* 01B0 */ sh     $t9, 0xBC($sp)
/* 01B4 */ sw     $t0, 0xA8($sp)
/* 01B8 */ addiu  $t3, $zero, 0x4000
/* 01BC */ addiu  $t7, $zero, 0x15
/* 01C0 */ sb     $t4, 0x196($sp)
/* 01C4 */ sh     $t5, 0x194($sp)
/* 01C8 */ addiu  $a0, $a0, %lo(data_174)
/* 01CC */ sw     $t6, 0x34C($sp)
/* 01D0 */ lw     $t6, GOT_data($gp)
/* 01D4 */ lw     $t5, GOT_data($gp)
/* 01D8 */ lw     $t4, GOT_data($gp)
/* 01DC */ sw     $t3, 0xC0($sp)
/* 01E0 */ sw     $a1, 0xD8($sp)
/* 01E4 */ sh     $t7, 0x104($sp)
/* 01E8 */ addiu  $t8, $zero, 0x2
/* 01EC */ addiu  $t9, $zero, 0x2
/* 01F0 */ addiu  $t0, $zero, 0x15
/* 01F4 */ sw     $a1, 0x180($sp)
/* 01F8 */ addiu  $v1, $v1, %lo(data_164)
/* 01FC */ sw     $a0, 0xB8($sp)
/* 0200 */ sw     $t8, 0xF0($sp)
/* 0204 */ sb     $t9, 0x11E($sp)
/* 0208 */ sh     $t0, 0x11C($sp)
/* 020C */ addiu  $t3, $zero, 0x15
/* 0210 */ addiu  $t7, $zero, 0x4000
/* 0214 */ sw     $a0, 0x178($sp)
/* 0218 */ addiu  $a1, $zero, 0x3
/* 021C */ sw     $v1, 0xA0($sp)
/* 0220 */ sh     $t3, 0x134($sp)
/* 0224 */ sw     $t7, 0x138($sp)
/* 0228 */ addiu  $t8, $zero, 0x3
/* 022C */ addiu  $t9, $zero, 0x7
/* 0230 */ sw     $v1, 0x160($sp)
/* 0234 */ addiu  $t0, $zero, 0x4
/* 0238 */ sll    $a0, $a1, 1
/* 023C */ lh     $t6, %lo(data_1FC)($t6)
/* 0240 */ lh     $t5, %lo(data_1F8+2)($t5)
/* 0244 */ lh     $t4, %lo(data_1F8)($t4)
/* 0248 */ sb     $t8, 0x166($sp)
/* 024C */ sh     $t9, 0x164($sp)
/* 0250 */ sw     $t0, 0x150($sp)
/* 0254 */ addiu  $t3, $zero, 0x4
/* 0258 */ addiu  $t7, $zero, 0x2
/* 025C */ addu   $v1, $a2, $a0
/* 0260 */ sw     $t3, 0x168($sp)
/* 0264 */ sw     $t7, 0x388($sp)
/* 0268 */ addiu  $t8, $zero, 0x7
/* 026C */ addiu  $t9, $zero, 0xE
/* 0270 */ addiu  $t0, $zero, 0xA
/* 0274 */ sw     $v0, 0x58($sp)
/* 0278 */ sw     $v0, 0x70($sp)
/* 027C */ sw     $v0, 0x88($sp)
/* 0280 */ sw     $v0, 0xD0($sp)
/* 0284 */ sw     $v0, 0x100($sp)
/* 0288 */ sw     $v0, 0x118($sp)
/* 028C */ sw     $v0, 0x130($sp)
/* 0290 */ sw     $v0, 0x148($sp)
/* 0294 */ sw     $t8, 0x384($sp)
/* 0298 */ sb     $t9, 0x3A1($sp)
/* 029C */ sb     $t0, 0x3A3($sp)
/* 02A0 */ mflo   $t3
/* 02A4 */ addiu  $t7, $sp, 0x348
/* 02A8 */ sb     $zero, 0x5E($sp)
/* 02AC */ sb     $zero, 0x76($sp)
/* 02B0 */ sw     $zero, 0xE8($sp)
/* 02B4 */ sw     $zero, 0x190($sp)
/* 02B8 */ sb     $zero, 0x3A0($sp)
/* 02BC */ sh     $s0, 0x38C($sp)
/* 02C0 */ sb     $zero, 0x3A2($sp)
/* 02C4 */ sb     $t3, 0x3A5($sp)
/* 02C8 */ addu   $v0, $a0, $t7
/* 02CC */ swc1   $f2, 0x7C($sp)
/* 02D0 */ swc1   $f2, 0x84($sp)
/* 02D4 */ swc1   $f2, 0xDC($sp)
/* 02D8 */ swc1   $f2, 0xF8($sp)
/* 02DC */ swc1   $f2, 0x128($sp)
/* 02E0 */ swc1   $f2, 0x184($sp)
/* 02E4 */ swc1   $f2, 0x380($sp)
/* 02E8 */ swc1   $f12, 0xC8($sp)
/* 02EC */ swc1   $f12, 0xF4($sp)
/* 02F0 */ swc1   $f12, 0xFC($sp)
/* 02F4 */ swc1   $f12, 0x110($sp)
/* 02F8 */ swc1   $f12, 0x124($sp)
/* 02FC */ swc1   $f12, 0x12C($sp)
/* 0300 */ swc1   $f12, 0x140($sp)
/* 0304 */ swc1   $f14, 0xC4($sp)
/* 0308 */ swc1   $f14, 0x10C($sp)
/* 030C */ swc1   $f14, 0x13C($sp)
/* 0310 */ swc1   $f16, 0x64($sp)
/* 0314 */ swc1   $f16, 0x6C($sp)
/* 0318 */ swc1   $f4, 0x68($sp)
/* 031C */ swc1   $f6, 0x80($sp)
/* 0320 */ swc1   $f8, 0x94($sp)
/* 0324 */ swc1   $f10, 0xAC($sp)
/* 0328 */ swc1   $f0, 0x4C($sp)
/* 032C */ swc1   $f0, 0x50($sp)
/* 0330 */ swc1   $f0, 0x54($sp)
/* 0334 */ swc1   $f0, 0x98($sp)
/* 0338 */ swc1   $f0, 0x9C($sp)
/* 033C */ swc1   $f0, 0xB0($sp)
/* 0340 */ swc1   $f0, 0xB4($sp)
/* 0344 */ swc1   $f0, 0xCC($sp)
/* 0348 */ swc1   $f0, 0xE0($sp)
/* 034C */ swc1   $f0, 0xE4($sp)
/* 0350 */ swc1   $f0, 0x114($sp)
/* 0354 */ swc1   $f0, 0x144($sp)
/* 0358 */ swc1   $f0, 0x154($sp)
/* 035C */ swc1   $f0, 0x158($sp)
/* 0360 */ swc1   $f0, 0x15C($sp)
/* 0364 */ swc1   $f0, 0x16C($sp)
/* 0368 */ swc1   $f0, 0x170($sp)
/* 036C */ swc1   $f0, 0x174($sp)
/* 0370 */ swc1   $f0, 0x188($sp)
/* 0374 */ swc1   $f0, 0x18C($sp)
/* 0378 */ swc1   $f0, 0x374($sp)
/* 037C */ swc1   $f0, 0x378($sp)
/* 0380 */ swc1   $f0, 0x37C($sp)
/* 0384 */ swc1   $f0, 0x368($sp)
/* 0388 */ swc1   $f0, 0x36C($sp)
/* 038C */ swc1   $f0, 0x370($sp)
/* 0390 */ sh     $t6, 0x392($sp)
/* 0394 */ sh     $t5, 0x390($sp)
/* 0398 */ sh     $t4, 0x38E($sp)
/* 039C */ lh     $t0, 0x4($v1)
/* 03A0 */ lh     $t9, 0x2($v1)
/* 03A4 */ lh     $t8, 0x0($v1)
/* 03A8 */ lh     $t1, 0x6($v1)
/* 03AC */ sh     $t0, 0x4A($v0)
/* 03B0 */ sh     $t9, 0x48($v0)
/* 03B4 */ sh     $t8, 0x46($v0)
/* 03B8 */ sh     $t1, 0x4C($v0)
/* 03BC */ lw     $v0, 0x3B4($sp)
/* 03C0 */ lui    $at, 0xC01
/* 03C4 */ ori    $at, $at, 0x480
/* 03C8 */ or     $t2, $v0, $at
/* 03CC */ andi   $t3, $t2, 0x1
/* 03D0 */ sw     $a3, 0x348($sp)
/* 03D4 */ beqz   $t3, .L450
/* 03D8 */ sw     $t2, 0x39C($sp)
/* 03DC */ lw     $t4, 0x34C($sp)
/* 03E0 */ lwc1   $f18, 0x374($sp)
/* 03E4 */ lw     $t5, 0x3B0($sp)
/* 03E8 */ beql   $t4, $zero, .L424
/* 03EC */ lwc1   $f10, 0x374($sp)
/* 03F0 */ lwc1   $f4, 0x18($t4)
/* 03F4 */ lwc1   $f8, 0x378($sp)
/* 03F8 */ add.s  $f6, $f18, $f4
/* 03FC */ lwc1   $f4, 0x37C($sp)
/* 0400 */ swc1   $f6, 0x374($sp)
/* 0404 */ lwc1   $f10, 0x1C($t4)
/* 0408 */ add.s  $f18, $f8, $f10
/* 040C */ swc1   $f18, 0x378($sp)
/* 0410 */ lwc1   $f6, 0x20($t4)
/* 0414 */ add.s  $f8, $f4, $f6
/* 0418 */ b      .L450
/* 041C */ swc1   $f8, 0x37C($sp)
/* 0420 */ lwc1   $f10, 0x374($sp)
.L424:
/* 0424 */ lwc1   $f18, 0xC($t5)
/* 0428 */ lwc1   $f6, 0x378($sp)
/* 042C */ add.s  $f4, $f10, $f18
/* 0430 */ lwc1   $f18, 0x37C($sp)
/* 0434 */ swc1   $f4, 0x374($sp)
/* 0438 */ lwc1   $f8, 0x10($t5)
/* 043C */ add.s  $f10, $f6, $f8
/* 0440 */ swc1   $f10, 0x378($sp)
/* 0444 */ lwc1   $f4, 0x14($t5)
/* 0448 */ add.s  $f6, $f18, $f4
/* 044C */ swc1   $f6, 0x37C($sp)
.L450:
/* 0450 */ addiu  $at, $zero, 0x3
/* 0454 */ beq    $s0, $at, .L468
/* 0458 */ addiu  $t6, $zero, 0x18
/* 045C */ addiu  $at, $zero, 0x4
/* 0460 */ bne    $s0, $at, .L4C0
/* 0464 */ addiu  $t2, $zero, 0x18
.L468:
/* 0468 */ lw     $t9, GOT_gDLL_modgfx($gp)
/* 046C */ lw     $t7, GOT_data($gp)
/* 0470 */ addiu  $t8, $zero, 0xD9
/* 0474 */ lw     $t9, 0x0($t9)
/* 0478 */ addiu  $t7, $t7, %lo(data_D4)
/* 047C */ sw     $t7, 0x14($sp)
/* 0480 */ sw     $t8, 0x18($sp)
/* 0484 */ sw     $t6, 0x10($sp)
/* 0488 */ sw     $zero, 0x1C($sp)
/* 048C */ lw     $t0, 0x0($t9)
/* 0490 */ lw     $a3, GOT_data($gp)
/* 0494 */ addiu  $a0, $sp, 0x348
/* 0498 */ lw     $t9, 0x8($t0)  # gDLL_modgfx[1]
/* 049C */ or     $a1, $zero, $zero
/* 04A0 */ addiu  $a2, $zero, 0x15
/* 04A4 */ jalr   $t9
/* 04A8 */ addiu  $a3, $a3, %lo(data_0)
/* 04AC */ sll    $v1, $v0, 16
/* 04B0 */ sra    $t1, $v1, 16
/* 04B4 */ or     $v1, $t1, $zero
/* 04B8 */ b      .L514
/* 04BC */ lw     $gp, 0x28($sp)
.L4C0:
/* 04C0 */ lw     $t5, GOT_gDLL_modgfx($gp)
/* 04C4 */ lw     $t3, GOT_data($gp)
/* 04C8 */ addiu  $t4, $zero, 0x2E
/* 04CC */ lw     $t5, 0x0($t5)
/* 04D0 */ addiu  $t3, $t3, %lo(data_D4)
/* 04D4 */ sw     $t3, 0x14($sp)
/* 04D8 */ sw     $t4, 0x18($sp)
/* 04DC */ sw     $t2, 0x10($sp)
/* 04E0 */ sw     $zero, 0x1C($sp)
/* 04E4 */ lw     $t6, 0x0($t5)
/* 04E8 */ lw     $a3, GOT_data($gp)
/* 04EC */ addiu  $a0, $sp, 0x348
/* 04F0 */ lw     $t9, 0x8($t6)  # gDLL_modgfx[1]
/* 04F4 */ or     $a1, $zero, $zero
/* 04F8 */ addiu  $a2, $zero, 0x15
/* 04FC */ jalr   $t9
/* 0500 */ addiu  $a3, $a3, %lo(data_0)
/* 0504 */ sll    $v1, $v0, 16
/* 0508 */ sra    $t7, $v1, 16
/* 050C */ or     $v1, $t7, $zero
/* 0510 */ lw     $gp, 0x28($sp)
.L514:
/* 0514 */ or     $v0, $v1, $zero
/* 0518 */ lw     $ra, 0x2C($sp)
/* 051C */ lw     $s0, 0x24($sp)
/* 0520 */ addiu  $sp, $sp, 0x3A8
/* 0524 */ jr     $ra
/* 0528 */ nop
/* 052C */ nop

dll_rodata
ro_0:
    .word 0x3F59999A  # 0.85f
ro_4:
    .word 0x3DA3D70A  # 0.08f
    .word 0x00000000
    .word 0x00000000

dll_data
data_0:
    .word 0x00000000
    .word 0x03E80000
    .word 0x00000362
    .word 0x000001F4
    .word 0x000B0000
    .word 0x03620000
    .word 0xFE0C0016
    .word 0x00000000
    .word 0x0000FC18
    .word 0x00200000
    .word 0xFC9E0000
    .word 0xFE0C0016
    .word 0x0000FC9E
    .word 0x000001F4
    .word 0x000B0000
    .word 0x00000000
    .word 0x03E80000
    .word 0x00000000
    .word 0x01F403E8
    .word 0x0000000F
    .word 0x036201F4
    .word 0x01F4000B
    .word 0x000F0362
    .word 0x01F4FE0C
    .word 0x0016000F
    .word 0x000001F4
    .word 0xFC180020
    .word 0x000FFC9E
    .word 0x01F4FE0C
    .word 0x0016000F
    .word 0xFC9E01F4
    .word 0x01F4000B
    .word 0x000F0000
    .word 0x01F403E8
    .word 0x0000000F
    .word 0x00001770
    .word 0x03E80000
    .word 0x007F0362
    .word 0x177001F4
    .word 0x000B007F
    .word 0x03621770
    .word 0xFE0C0016
    .word 0x007F0000
    .word 0x1770FC18
    .word 0x0020007F
    .word 0xFC9E1770
    .word 0xFE0C0016
    .word 0x007FFC9E
    .word 0x177001F4
    .word 0x000B007F
    .word 0x00001770
    .word 0x03E80000
    .word 0x007F0000
data_D4:
    .word 0x00000001
    .word 0x00080000
    .word 0x00080007
    .word 0x00010002
    .word 0x00090001
    .word 0x00090008
    .word 0x00020003
    .word 0x000A0002
    .word 0x000A0009
    .word 0x00030004
    .word 0x000B0003
    .word 0x000B000A
    .word 0x00040005
    .word 0x000C0004
    .word 0x000C000B
    .word 0x00050006
    .word 0x000D0005
    .word 0x000D000C
    .word 0x00070008
    .word 0x000F0007
    .word 0x000F000E
    .word 0x00080009
    .word 0x00100008
    .word 0x0010000F
    .word 0x0009000A
    .word 0x00110009
    .word 0x00110010
    .word 0x000A000B
    .word 0x0012000A
    .word 0x00120011
    .word 0x000B000C
    .word 0x0013000B
    .word 0x00130012
    .word 0x000C000D
    .word 0x0014000C
    .word 0x00140013
data_164:
    .word 0x00000001
    .word 0x00020003
    .word 0x00040005
    .word 0x00060000
data_174:
    .word 0x00070008
    .word 0x0009000A
    .word 0x000B000C
    .word 0x000D0000
    .word 0x000E000F
    .word 0x00100011
    .word 0x00120013
    .word 0x00140000
    .word 0x00000001
    .word 0x00020003
    .word 0x00040005
    .word 0x0006000E
    .word 0x000F0010
    .word 0x00110012
    .word 0x00130014
data_1B0:
    .word 0x00000001
    .word 0x00020003
    .word 0x00040005
    .word 0x00060007
    .word 0x00080009
    .word 0x000A000B
    .word 0x000C000D
    .word 0x000E000F
    .word 0x00100011
    .word 0x00120013
    .word 0x00140000
    .word 0x00070008
    .word 0x0009000A
    .word 0x000B000C
    .word 0x000D000E
    .word 0x000F0010
    .word 0x00110012
    .word 0x00130014
data_1F8:
    .word 0x00000014
data_1FC:
    .word 0x00280014
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
