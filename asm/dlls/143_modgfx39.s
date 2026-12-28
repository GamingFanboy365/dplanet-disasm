# DLL 143 (id 0x1027): modgfx39 (effect script for modgfx (DLL 14))
# text 0x570, rodata 0x20, data 0x120, bss 0x0
.include "dll.inc"

dll_header 1, 1, 1
dll_ctor   modgfx39_ctor
dll_dtor   modgfx39_dtor
dll_export modgfx39_start  # 0
dll_header_end

dll_got
got_import gDLL_modgfx, 0x10
dll_gp_relocs
    .word modgfx39_start
dll_data_relocs
dll_got_end

dll_text

glabel modgfx39_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel modgfx39_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# cone of blue lightning that grows threefold and fades (90 ticks), lights surroundings; 2 other variants
# export 0
glabel modgfx39_start
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ lw     $at, GOT_ro($gp)
/* 0028 */ addiu  $sp, $sp, -0x3A8
/* 002C */ sw     $s0, 0x24($sp)
/* 0030 */ lwc1   $f12, %lo(ro_0)($at)
/* 0034 */ lui    $at, 0x42BC
/* 0038 */ mtc1   $at, $f14
/* 003C */ lui    $at, 0x42BE
/* 0040 */ mtc1   $at, $f16
/* 0044 */ or     $s0, $a1, $zero
/* 0048 */ sw     $ra, 0x2C($sp)
/* 004C */ sw     $gp, 0x28($sp)
/* 0050 */ sw     $a0, 0x3A8($sp)
/* 0054 */ sw     $a2, 0x3B0($sp)
/* 0058 */ sw     $a3, 0x3B4($sp)
/* 005C */ addiu  $v1, $zero, 0x2
/* 0060 */ lui    $t1, 0x2000
/* 0064 */ addiu  $t6, $zero, 0x8C
/* 0068 */ sb     $zero, 0x5E($sp)
/* 006C */ sh     $t6, 0x5C($sp)
/* 0070 */ sw     $zero, 0x58($sp)
/* 0074 */ sw     $t1, 0x48($sp)
/* 0078 */ swc1   $f12, 0x4C($sp)
/* 007C */ swc1   $f14, 0x50($sp)
/* 0080 */ swc1   $f16, 0x54($sp)
/* 0084 */ beq    $s0, $v1, .LC8
/* 0088 */ addiu  $v0, $sp, 0x60
/* 008C */ lw     $at, GOT_ro($gp)
/* 0090 */ lw     $a0, GOT_data($gp)
/* 0094 */ mtc1   $zero, $f0
/* 0098 */ lwc1   $f4, %lo(ro_4)($at)
/* 009C */ addiu  $t7, $zero, 0x9
/* 00A0 */ addiu  $t8, $zero, 0x80
/* 00A4 */ addiu  $a0, $a0, %lo(data_E8)
/* 00A8 */ sb     $zero, 0x76($sp)
/* 00AC */ sh     $t7, 0x74($sp)
/* 00B0 */ sw     $a0, 0x70($sp)
/* 00B4 */ sw     $t8, 0x60($sp)
/* 00B8 */ addiu  $v0, $sp, 0x78
/* 00BC */ swc1   $f0, 0x64($sp)
/* 00C0 */ swc1   $f0, 0x68($sp)
/* 00C4 */ swc1   $f4, 0x6C($sp)
.LC8:
/* 00C8 */ lw     $a0, GOT_data($gp)
/* 00CC */ mtc1   $zero, $f0
/* 00D0 */ bnez   $s0, .L118
/* 00D4 */ addiu  $a0, $a0, %lo(data_E8)
/* 00D8 */ lw     $at, GOT_ro($gp)
/* 00DC */ lw     $t9, GOT_data($gp)
/* 00E0 */ addiu  $a1, $zero, 0x8
/* 00E4 */ lwc1   $f2, %lo(ro_8)($at)
/* 00E8 */ lw     $at, GOT_ro($gp)
/* 00EC */ addiu  $t9, $t9, %lo(data_100)
/* 00F0 */ sb     $zero, 0x16($v0)
/* 00F4 */ sh     $a1, 0x14($v0)
/* 00F8 */ sw     $t9, 0x10($v0)
/* 00FC */ sw     $v1, 0x0($v0)
/* 0100 */ swc1   $f2, 0x4($v0)
/* 0104 */ swc1   $f2, 0x8($v0)
/* 0108 */ lwc1   $f6, %lo(ro_C)($at)
/* 010C */ addiu  $v0, $v0, 0x18
/* 0110 */ b      .L154
/* 0114 */ swc1   $f6, -0xC($v0)
.L118:
/* 0118 */ lw     $at, GOT_ro($gp)
/* 011C */ lw     $t2, GOT_data($gp)
/* 0120 */ addiu  $a1, $zero, 0x8
/* 0124 */ lwc1   $f2, %lo(ro_10)($at)
/* 0128 */ lui    $at, 0x40A0
/* 012C */ mtc1   $at, $f8
/* 0130 */ addiu  $t2, $t2, %lo(data_100)
/* 0134 */ sb     $zero, 0x16($v0)
/* 0138 */ sh     $a1, 0x14($v0)
/* 013C */ sw     $t2, 0x10($v0)
/* 0140 */ sw     $v1, 0x0($v0)
/* 0144 */ addiu  $v0, $v0, 0x18
/* 0148 */ swc1   $f2, -0x14($v0)
/* 014C */ swc1   $f2, -0x10($v0)
/* 0150 */ swc1   $f8, -0xC($v0)
.L154:
/* 0154 */ bnez   $s0, .L18C
/* 0158 */ addiu  $t7, $zero, 0x4
/* 015C */ lui    $at, 0x4040
/* 0160 */ mtc1   $at, $f2
/* 0164 */ addiu  $a2, $zero, 0x1
/* 0168 */ sb     $a2, 0x16($v0)
/* 016C */ sh     $a1, 0x14($v0)
/* 0170 */ sw     $a0, 0x10($v0)
/* 0174 */ sw     $v1, 0x0($v0)
/* 0178 */ addiu  $v0, $v0, 0x18
/* 017C */ swc1   $f2, -0x14($v0)
/* 0180 */ swc1   $f2, -0x10($v0)
/* 0184 */ b      .L1B8
/* 0188 */ swc1   $f2, -0xC($v0)
.L18C:
/* 018C */ lui    $at, 0x4040
/* 0190 */ mtc1   $at, $f2
/* 0194 */ addiu  $a2, $zero, 0x1
/* 0198 */ sb     $a2, 0x16($v0)
/* 019C */ sh     $a1, 0x14($v0)
/* 01A0 */ sw     $a0, 0x10($v0)
/* 01A4 */ sw     $v1, 0x0($v0)
/* 01A8 */ addiu  $v0, $v0, 0x18
/* 01AC */ swc1   $f2, -0x14($v0)
/* 01B0 */ swc1   $f2, -0x10($v0)
/* 01B4 */ swc1   $f2, -0xC($v0)
.L1B8:
/* 01B8 */ bnez   $s0, .L228
/* 01BC */ sltiu  $v1, $s0, 0x1
/* 01C0 */ lui    $at, 0xC080
/* 01C4 */ mtc1   $at, $f2
/* 01C8 */ lw     $t3, GOT_data($gp)
/* 01CC */ lui    $at, 0xC3C8
/* 01D0 */ mtc1   $at, $f10
/* 01D4 */ addiu  $a1, $zero, 0x9
/* 01D8 */ addiu  $a3, $zero, 0x1
/* 01DC */ addiu  $t0, $zero, 0x100
/* 01E0 */ addiu  $v0, $v0, 0x18
/* 01E4 */ addiu  $t4, $zero, 0x4000
/* 01E8 */ addiu  $t3, $t3, %lo(data_FC)
/* 01EC */ sb     $a2, -0x2($v0)
/* 01F0 */ sh     $a1, -0x4($v0)
/* 01F4 */ sw     $a0, -0x8($v0)
/* 01F8 */ sw     $t0, -0x18($v0)
/* 01FC */ swc1   $f0, -0x10($v0)
/* 0200 */ swc1   $f0, -0xC($v0)
/* 0204 */ sb     $a2, 0x16($v0)
/* 0208 */ sh     $a3, 0x14($v0)
/* 020C */ sw     $t3, 0x10($v0)
/* 0210 */ sw     $t4, 0x0($v0)
/* 0214 */ swc1   $f0, 0xC($v0)
/* 0218 */ swc1   $f2, 0x4($v0)
/* 021C */ swc1   $f2, 0x8($v0)
/* 0220 */ b      .L260
/* 0224 */ swc1   $f10, -0x14($v0)
.L228:
/* 0228 */ addiu  $a3, $zero, 0x1
/* 022C */ bne    $s0, $a3, .L260
/* 0230 */ addiu  $a1, $zero, 0x9
/* 0234 */ lui    $at, 0x43C8
/* 0238 */ mtc1   $at, $f18
/* 023C */ addiu  $t0, $zero, 0x100
/* 0240 */ sb     $a2, 0x16($v0)
/* 0244 */ sh     $a1, 0x14($v0)
/* 0248 */ sw     $a0, 0x10($v0)
/* 024C */ sw     $t0, 0x0($v0)
/* 0250 */ swc1   $f0, 0x8($v0)
/* 0254 */ swc1   $f0, 0xC($v0)
/* 0258 */ addiu  $v0, $v0, 0x18
/* 025C */ swc1   $f18, -0x14($v0)
.L260:
/* 0260 */ lui    $at, 0xC080
/* 0264 */ mtc1   $at, $f2
/* 0268 */ addiu  $a1, $zero, 0x9
/* 026C */ addiu  $t0, $zero, 0x100
/* 0270 */ beqz   $v1, .L2CC
/* 0274 */ swc1   $f0, 0xC($v0)
/* 0278 */ lw     $t5, GOT_data($gp)
/* 027C */ lui    $at, 0xC3C8
/* 0280 */ mtc1   $at, $f4
/* 0284 */ addiu  $v1, $zero, 0x2
/* 0288 */ addiu  $v0, $v0, 0x18
/* 028C */ addiu  $t6, $zero, 0x4000
/* 0290 */ addiu  $t5, $t5, %lo(data_FC)
/* 0294 */ sb     $v1, -0x2($v0)
/* 0298 */ sh     $a1, -0x4($v0)
/* 029C */ sw     $a0, -0x8($v0)
/* 02A0 */ sw     $t0, -0x18($v0)
/* 02A4 */ swc1   $f0, -0x10($v0)
/* 02A8 */ sb     $v1, 0x16($v0)
/* 02AC */ sh     $a3, 0x14($v0)
/* 02B0 */ sw     $t5, 0x10($v0)
/* 02B4 */ sw     $t6, 0x0($v0)
/* 02B8 */ swc1   $f2, 0x4($v0)
/* 02BC */ swc1   $f2, 0x8($v0)
/* 02C0 */ swc1   $f0, 0xC($v0)
/* 02C4 */ b      .L2FC
/* 02C8 */ swc1   $f4, -0x14($v0)
.L2CC:
/* 02CC */ bne    $s0, $a3, .L2FC
/* 02D0 */ addiu  $v1, $zero, 0x2
/* 02D4 */ lui    $at, 0x43C8
/* 02D8 */ mtc1   $at, $f6
/* 02DC */ sb     $v1, 0x16($v0)
/* 02E0 */ sh     $a1, 0x14($v0)
/* 02E4 */ sw     $a0, 0x10($v0)
/* 02E8 */ sw     $t0, 0x0($v0)
/* 02EC */ swc1   $f0, 0x8($v0)
/* 02F0 */ addiu  $v0, $v0, 0x18
/* 02F4 */ swc1   $f0, 0xC($v0)
/* 02F8 */ swc1   $f6, -0x14($v0)
.L2FC:
/* 02FC */ lui    $at, 0x3F80
/* 0300 */ mtc1   $at, $f8
/* 0304 */ addiu  $a2, $sp, 0x48
/* 0308 */ addiu  $v0, $v0, 0x30
/* 030C */ subu   $t5, $v0, $a2
/* 0310 */ addiu  $at, $zero, 0x18
/* 0314 */ div    $zero, $t5, $at
/* 0318 */ addiu  $v1, $zero, 0x2
/* 031C */ addiu  $t8, $zero, 0x3
/* 0320 */ sb     $v1, -0x1A($v0)
/* 0324 */ sh     $a1, -0x1C($v0)
/* 0328 */ sw     $a0, -0x20($v0)
/* 032C */ sw     $t7, -0x30($v0)
/* 0330 */ sb     $t8, -0x2($v0)
/* 0334 */ swc1   $f0, -0x2C($v0)
/* 0338 */ swc1   $f0, -0x28($v0)
/* 033C */ sh     $zero, -0x4($v0)
/* 0340 */ sw     $zero, -0x8($v0)
/* 0344 */ sw     $t1, -0x18($v0)
/* 0348 */ swc1   $f12, -0x14($v0)
/* 034C */ swc1   $f14, -0x10($v0)
/* 0350 */ swc1   $f16, -0xC($v0)
/* 0354 */ lw     $t9, 0x3A8($sp)
/* 0358 */ addiu  $t3, $zero, 0x9
/* 035C */ sb     $t3, 0x3A1($sp)
/* 0360 */ lw     $t3, GOT_data($gp)
/* 0364 */ lw     $t7, GOT_data($gp)
/* 0368 */ sw     $t9, 0x34C($sp)
/* 036C */ lw     $t9, GOT_data($gp)
/* 0370 */ lw     $t8, GOT_data($gp)
/* 0374 */ addiu  $a1, $zero, 0x3
/* 0378 */ lh     $t7, %lo(data_110)($t7)
/* 037C */ sll    $a0, $a1, 1
/* 0380 */ addiu  $t3, $t3, %lo(data_110)
/* 0384 */ lh     $t9, %lo(data_114)($t9)
/* 0388 */ lh     $t8, %lo(data_110+2)($t8)
/* 038C */ addiu  $t2, $zero, 0x1
/* 0390 */ addu   $v1, $a0, $t3
/* 0394 */ sw     $t2, 0x388($sp)
/* 0398 */ addiu  $t4, $zero, 0x20
/* 039C */ mflo   $t6
/* 03A0 */ sb     $t4, 0x3A3($sp)
/* 03A4 */ sb     $t6, 0x3A5($sp)
/* 03A8 */ addiu  $t2, $sp, 0x348
/* 03AC */ sh     $t7, 0x38E($sp)
/* 03B0 */ sh     $s0, 0x38C($sp)
/* 03B4 */ swc1   $f0, 0x374($sp)
/* 03B8 */ swc1   $f0, 0x378($sp)
/* 03BC */ swc1   $f0, 0x37C($sp)
/* 03C0 */ swc1   $f0, 0x368($sp)
/* 03C4 */ swc1   $f0, 0x36C($sp)
/* 03C8 */ swc1   $f0, 0x370($sp)
/* 03CC */ sw     $zero, 0x384($sp)
/* 03D0 */ sb     $zero, 0x3A2($sp)
/* 03D4 */ addu   $v0, $a0, $t2
/* 03D8 */ swc1   $f8, 0x380($sp)
/* 03DC */ sh     $t9, 0x392($sp)
/* 03E0 */ sh     $t8, 0x390($sp)
/* 03E4 */ lh     $t7, 0x6($v1)
/* 03E8 */ lh     $t6, 0x4($v1)
/* 03EC */ lh     $t4, 0x0($v1)
/* 03F0 */ lh     $t5, 0x2($v1)
/* 03F4 */ sh     $t7, 0x4C($v0)
/* 03F8 */ sh     $t6, 0x4A($v0)
/* 03FC */ sh     $t4, 0x46($v0)
/* 0400 */ sh     $t5, 0x48($v0)
/* 0404 */ lw     $v0, 0x3B4($sp)
/* 0408 */ lui    $at, 0x400
/* 040C */ sw     $a2, 0x348($sp)
/* 0410 */ or     $t8, $v0, $at
/* 0414 */ andi   $t9, $t8, 0x1
/* 0418 */ beqz   $t9, .L494
/* 041C */ sw     $t8, 0x39C($sp)
/* 0420 */ lw     $t2, 0x34C($sp)
/* 0424 */ lwc1   $f10, 0x374($sp)
/* 0428 */ lw     $t3, 0x3B0($sp)
/* 042C */ beql   $t2, $zero, .L468
/* 0430 */ lwc1   $f8, 0x374($sp)
/* 0434 */ lwc1   $f18, 0x18($t2)
/* 0438 */ lwc1   $f6, 0x378($sp)
/* 043C */ add.s  $f4, $f10, $f18
/* 0440 */ lwc1   $f18, 0x37C($sp)
/* 0444 */ swc1   $f4, 0x374($sp)
/* 0448 */ lwc1   $f8, 0x1C($t2)
/* 044C */ add.s  $f10, $f6, $f8
/* 0450 */ swc1   $f10, 0x378($sp)
/* 0454 */ lwc1   $f4, 0x20($t2)
/* 0458 */ add.s  $f6, $f18, $f4
/* 045C */ b      .L494
/* 0460 */ swc1   $f6, 0x37C($sp)
/* 0464 */ lwc1   $f8, 0x374($sp)
.L468:
/* 0468 */ lwc1   $f10, 0xC($t3)
/* 046C */ lwc1   $f4, 0x378($sp)
/* 0470 */ add.s  $f18, $f8, $f10
/* 0474 */ lwc1   $f10, 0x37C($sp)
/* 0478 */ swc1   $f18, 0x374($sp)
/* 047C */ lwc1   $f6, 0x10($t3)
/* 0480 */ add.s  $f8, $f4, $f6
/* 0484 */ swc1   $f8, 0x378($sp)
/* 0488 */ lwc1   $f18, 0x14($t3)
/* 048C */ add.s  $f4, $f10, $f18
/* 0490 */ swc1   $f4, 0x37C($sp)
.L494:
/* 0494 */ bnez   $s0, .L4FC
/* 0498 */ addiu  $t3, $zero, 0x8
/* 049C */ lw     $t7, GOT_gDLL_modgfx($gp)
/* 04A0 */ lw     $t5, GOT_data($gp)
/* 04A4 */ addiu  $t4, $zero, 0x8
/* 04A8 */ lw     $t7, 0x0($t7)
/* 04AC */ addiu  $t6, $zero, 0x156
/* 04B0 */ addiu  $t5, $t5, %lo(data_B8)
/* 04B4 */ sb     $zero, 0x3A0($sp)
/* 04B8 */ sw     $t5, 0x14($sp)
/* 04BC */ sw     $t6, 0x18($sp)
/* 04C0 */ sw     $t4, 0x10($sp)
/* 04C4 */ sw     $zero, 0x1C($sp)
/* 04C8 */ lw     $t8, 0x0($t7)
/* 04CC */ lw     $a3, GOT_data($gp)
/* 04D0 */ addiu  $a0, $sp, 0x348
/* 04D4 */ lw     $t9, 0x8($t8)  # gDLL_modgfx[1]
/* 04D8 */ or     $a1, $zero, $zero
/* 04DC */ addiu  $a2, $zero, 0x9
/* 04E0 */ jalr   $t9
/* 04E4 */ addiu  $a3, $a3, %lo(data_0)
/* 04E8 */ sll    $v1, $v0, 16
/* 04EC */ sra    $t2, $v1, 16
/* 04F0 */ or     $v1, $t2, $zero
/* 04F4 */ b      .L554
/* 04F8 */ lw     $gp, 0x28($sp)
.L4FC:
/* 04FC */ lw     $t6, GOT_gDLL_modgfx($gp)
/* 0500 */ lw     $t4, GOT_data($gp)
/* 0504 */ addiu  $t5, $zero, 0x8A
/* 0508 */ lw     $t6, 0x0($t6)
/* 050C */ addiu  $t4, $t4, %lo(data_B8)
/* 0510 */ sb     $zero, 0x3A0($sp)
/* 0514 */ sw     $t4, 0x14($sp)
/* 0518 */ sw     $t5, 0x18($sp)
/* 051C */ sw     $t3, 0x10($sp)
/* 0520 */ sw     $zero, 0x1C($sp)
/* 0524 */ lw     $t7, 0x0($t6)
/* 0528 */ lw     $a3, GOT_data($gp)
/* 052C */ addiu  $a0, $sp, 0x348
/* 0530 */ lw     $t9, 0x8($t7)  # gDLL_modgfx[1]
/* 0534 */ or     $a1, $zero, $zero
/* 0538 */ addiu  $a2, $zero, 0x9
/* 053C */ jalr   $t9
/* 0540 */ addiu  $a3, $a3, %lo(data_5C)
/* 0544 */ sll    $v1, $v0, 16
/* 0548 */ sra    $t8, $v1, 16
/* 054C */ or     $v1, $t8, $zero
/* 0550 */ lw     $gp, 0x28($sp)
.L554:
/* 0554 */ or     $v0, $v1, $zero
/* 0558 */ lw     $ra, 0x2C($sp)
/* 055C */ lw     $s0, 0x24($sp)
/* 0560 */ addiu  $sp, $sp, 0x3A8
/* 0564 */ jr     $ra
/* 0568 */ nop
/* 056C */ nop

dll_rodata
ro_0:
    .word 0x4479C000  # 999f
ro_4:
    .word 0x467FFC00  # 16383f
ro_8:
    .word 0x3F333333  # 0.7f
ro_C:
    .word 0x40555555  # 3.33333f
ro_10:
    .word 0x3EBBBBBC  # 0.366667f
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000

dll_data
data_0:
    .word 0x01900000
    .word 0x0190001F
    .word 0x001F0453
    .word 0xFBAD0190
    .word 0x0000001F
    .word 0x0000FE70
    .word 0x0190001F
    .word 0x001FFBAD
    .word 0xFBAD0190
    .word 0x0000001F
    .word 0xFE700000
    .word 0x0190001F
    .word 0x001FFBAD
    .word 0x04530190
    .word 0x0000001F
    .word 0x00000190
    .word 0x0190001F
    .word 0x001F0453
    .word 0x04530190
    .word 0x0000001F
    .word 0x00000000
    .word 0x0000000F
    .word 0x00000000
data_5C:
    .word 0x03E80000
    .word 0x0190001F
    .word 0x001F02C3
    .word 0xFD3D0190
    .word 0x0000001F
    .word 0x0000FC18
    .word 0x0190001F
    .word 0x001FFD3D
    .word 0xFD3D0190
    .word 0x0000001F
    .word 0xFC180000
    .word 0x0190001F
    .word 0x001FFD3D
    .word 0x02C30190
    .word 0x0000001F
    .word 0x000003E8
    .word 0x0190001F
    .word 0x001F02C3
    .word 0x02C30190
    .word 0x0000001F
    .word 0x00000000
    .word 0x0000000F
    .word 0x00000000
data_B8:
    .word 0x00000001
    .word 0x00080001
    .word 0x00020008
    .word 0x00020003
    .word 0x00080003
    .word 0x00040008
    .word 0x00040005
    .word 0x00080005
    .word 0x00060008
    .word 0x00060007
    .word 0x00080007
    .word 0x00000008
data_E8:
    .word 0x00000001
    .word 0x00020003
    .word 0x00040005
    .word 0x00060007
    .word 0x00080000
data_FC:
    .word 0x00080000
data_100:
    .word 0x00000001
    .word 0x00020003
    .word 0x00040005
    .word 0x00060007
data_110:
    .word 0x0000003C
data_114:
    .word 0x001E0001
    .word 0x00010000
    .word 0x00000000
