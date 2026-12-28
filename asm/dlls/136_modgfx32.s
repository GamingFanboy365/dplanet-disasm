# DLL 136 (id 0x1020): modgfx32 (effect script for modgfx (DLL 14))
# text 0x4D0, rodata 0x10, data 0x120, bss 0x0
.include "dll.inc"

dll_header 1, 1, 1
dll_ctor   modgfx32_ctor
dll_dtor   modgfx32_dtor
dll_export modgfx32_start  # 0
dll_header_end

dll_got
got_import gDLL_modgfx, 0x10
dll_gp_relocs
    .word modgfx32_start
dll_data_relocs
dll_got_end

dll_text

glabel modgfx32_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel modgfx32_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# smoke puff: funnel sinks to the ground and spreads as a flat ring (60 ticks); particles 200, sound
# export 0
glabel modgfx32_start
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x3A8
/* 0028 */ lw     $t0, GOT_data($gp)
/* 002C */ lui    $at, 0x3F80
/* 0030 */ mtc1   $at, $f14
/* 0034 */ mtc1   $zero, $f0
/* 0038 */ sw     $ra, 0x2C($sp)
/* 003C */ sw     $gp, 0x28($sp)
/* 0040 */ sw     $a0, 0x3A8($sp)
/* 0044 */ sw     $a1, 0x3AC($sp)
/* 0048 */ sw     $a3, 0x3B4($sp)
/* 004C */ addiu  $t0, $t0, %lo(data_D4)
/* 0050 */ addiu  $t6, $zero, 0xC8
/* 0054 */ lui    $t7, 0x80
/* 0058 */ addiu  $t8, $zero, 0xE
/* 005C */ addiu  $t9, $zero, 0x80
/* 0060 */ sb     $zero, 0x5E($sp)
/* 0064 */ sh     $t6, 0x5C($sp)
/* 0068 */ sw     $zero, 0x58($sp)
/* 006C */ sw     $t7, 0x48($sp)
/* 0070 */ swc1   $f14, 0x4C($sp)
/* 0074 */ swc1   $f0, 0x50($sp)
/* 0078 */ swc1   $f0, 0x54($sp)
/* 007C */ sb     $zero, 0x76($sp)
/* 0080 */ sh     $t8, 0x74($sp)
/* 0084 */ sw     $t0, 0x70($sp)
/* 0088 */ sw     $t9, 0x60($sp)
/* 008C */ swc1   $f0, 0x64($sp)
/* 0090 */ beqz   $a2, .LB0
/* 0094 */ swc1   $f0, 0x68($sp)
/* 0098 */ lh     $t4, 0x0($a2)
/* 009C */ mtc1   $t4, $f4
/* 00A0 */ nop
/* 00A4 */ cvt.s.w $f6, $f4
/* 00A8 */ b      .LB4
/* 00AC */ swc1   $f6, 0x6C($sp)
.LB0:
/* 00B0 */ swc1   $f0, 0x6C($sp)
.LB4:
/* 00B4 */ lw     $at, GOT_ro($gp)
/* 00B8 */ or     $v0, $sp, $zero
/* 00BC */ lw     $a1, GOT_data($gp)
/* 00C0 */ lwc1   $f2, %lo(ro_0)($at)
/* 00C4 */ lw     $t2, GOT_data($gp)
/* 00C8 */ lw     $at, GOT_ro($gp)
/* 00CC */ addiu  $a0, $zero, 0x7
/* 00D0 */ addiu  $a3, $zero, 0x2
/* 00D4 */ addiu  $t1, $zero, 0x4
/* 00D8 */ addiu  $a1, $a1, %lo(data_100)
/* 00DC */ addiu  $t2, $t2, %lo(data_F0)
/* 00E0 */ sb     $zero, 0x8E($v0)
/* 00E4 */ sh     $a0, 0x8C($v0)
/* 00E8 */ sw     $a1, 0x88($v0)
/* 00EC */ sw     $t1, 0x78($v0)
/* 00F0 */ swc1   $f0, 0x7C($v0)
/* 00F4 */ swc1   $f0, 0x80($v0)
/* 00F8 */ swc1   $f0, 0x84($v0)
/* 00FC */ sb     $zero, 0xA6($v0)
/* 0100 */ sh     $a0, 0xA4($v0)
/* 0104 */ sw     $t2, 0xA0($v0)
/* 0108 */ sw     $a3, 0x90($v0)
/* 010C */ swc1   $f2, 0x94($v0)
/* 0110 */ lwc1   $f8, %lo(ro_4)($at)
/* 0114 */ addiu  $v0, $v0, 0xA8
/* 0118 */ sb     $zero, 0x16($v0)
/* 011C */ sh     $a0, 0x14($v0)
/* 0120 */ sw     $a1, 0x10($v0)
/* 0124 */ sw     $a3, 0x0($v0)
/* 0128 */ swc1   $f2, -0xC($v0)
/* 012C */ beqz   $a2, .L14C
/* 0130 */ swc1   $f8, -0x10($v0)
/* 0134 */ lui    $at, 0x3F00
/* 0138 */ mtc1   $at, $f10
/* 013C */ swc1   $f14, 0x4($v0)
/* 0140 */ swc1   $f14, 0xC($v0)
/* 0144 */ b      .L160
/* 0148 */ swc1   $f10, 0x8($v0)
.L14C:
/* 014C */ lui    $at, 0x3F00
/* 0150 */ mtc1   $at, $f18
/* 0154 */ swc1   $f14, 0x4($v0)
/* 0158 */ swc1   $f14, 0xC($v0)
/* 015C */ swc1   $f18, 0x8($v0)
.L160:
/* 0160 */ addiu  $v1, $zero, 0x1
/* 0164 */ addiu  $v0, $v0, 0x18
/* 0168 */ sb     $v1, 0x16($v0)
/* 016C */ sh     $a0, 0x14($v0)
/* 0170 */ sw     $a1, 0x10($v0)
/* 0174 */ beqz   $a2, .L1EC
/* 0178 */ sw     $a3, 0x0($v0)
/* 017C */ lh     $t5, 0x4($a2)
/* 0180 */ lw     $at, GOT_ro($gp)
/* 0184 */ mtc1   $t5, $f4
/* 0188 */ lwc1   $f12, %lo(ro_8)($at)
/* 018C */ lui    $at, 0x4060
/* 0190 */ cvt.s.w $f6, $f4
/* 0194 */ mtc1   $at, $f16
/* 0198 */ nop
/* 019C */ mul.s  $f8, $f6, $f16
/* 01A0 */ nop
/* 01A4 */ mul.s  $f10, $f8, $f12
/* 01A8 */ swc1   $f10, 0x4($v0)
/* 01AC */ lh     $t6, 0x4($a2)
/* 01B0 */ mtc1   $t6, $f18
/* 01B4 */ nop
/* 01B8 */ cvt.s.w $f2, $f18
/* 01BC */ add.s  $f4, $f2, $f2
/* 01C0 */ mul.s  $f6, $f4, $f12
/* 01C4 */ swc1   $f6, 0x8($v0)
/* 01C8 */ lh     $t7, 0x4($a2)
/* 01CC */ mtc1   $t7, $f8
/* 01D0 */ nop
/* 01D4 */ cvt.s.w $f10, $f8
/* 01D8 */ mul.s  $f18, $f10, $f16
/* 01DC */ nop
/* 01E0 */ mul.s  $f4, $f18, $f12
/* 01E4 */ b      .L208
/* 01E8 */ swc1   $f4, 0xC($v0)
.L1EC:
/* 01EC */ lui    $at, 0x4060
/* 01F0 */ mtc1   $at, $f16
/* 01F4 */ lui    $at, 0x4000
/* 01F8 */ mtc1   $at, $f6
/* 01FC */ swc1   $f16, 0x4($v0)
/* 0200 */ swc1   $f16, 0xC($v0)
/* 0204 */ swc1   $f6, 0x8($v0)
.L208:
/* 0208 */ lui    $at, 0xBFC0
/* 020C */ mtc1   $at, $f8
/* 0210 */ lui    $at, 0x4040
/* 0214 */ mtc1   $at, $f2
/* 0218 */ lui    $at, 0x437F
/* 021C */ mtc1   $at, $f10
/* 0220 */ lw     $at, GOT_ro($gp)
/* 0224 */ addiu  $a1, $zero, 0xE
/* 0228 */ sb     $v1, 0x2E($v0)
/* 022C */ sb     $v1, 0x46($v0)
/* 0230 */ sb     $v1, 0x5E($v0)
/* 0234 */ addiu  $t3, $zero, 0x4000
/* 0238 */ addiu  $t8, $zero, 0x58
/* 023C */ lui    $t9, 0x1
/* 0240 */ addiu  $v1, $zero, 0x2
/* 0244 */ sh     $t8, 0x2C($v0)
/* 0248 */ sw     $zero, 0x28($v0)
/* 024C */ sw     $t9, 0x18($v0)
/* 0250 */ swc1   $f0, 0x1C($v0)
/* 0254 */ swc1   $f0, 0x20($v0)
/* 0258 */ swc1   $f0, 0x24($v0)
/* 025C */ sh     $a1, 0x44($v0)
/* 0260 */ sw     $t0, 0x40($v0)
/* 0264 */ sw     $t3, 0x30($v0)
/* 0268 */ swc1   $f0, 0x34($v0)
/* 026C */ swc1   $f0, 0x3C($v0)
/* 0270 */ sh     $a0, 0x5C($v0)
/* 0274 */ sw     $t2, 0x58($v0)
/* 0278 */ sw     $t1, 0x48($v0)
/* 027C */ swc1   $f0, 0x50($v0)
/* 0280 */ swc1   $f0, 0x54($v0)
/* 0284 */ sb     $v1, 0x76($v0)
/* 0288 */ sh     $a1, 0x74($v0)
/* 028C */ sw     $t0, 0x70($v0)
/* 0290 */ sw     $a3, 0x60($v0)
/* 0294 */ swc1   $f8, 0x38($v0)
/* 0298 */ swc1   $f2, 0x64($v0)
/* 029C */ swc1   $f10, 0x4C($v0)
/* 02A0 */ lwc1   $f18, %lo(ro_C)($at)
/* 02A4 */ lui    $at, 0xC040
/* 02A8 */ mtc1   $at, $f4
/* 02AC */ sb     $v1, 0x8E($v0)
/* 02B0 */ sh     $a1, 0x8C($v0)
/* 02B4 */ sw     $t0, 0x88($v0)
/* 02B8 */ sw     $t3, 0x78($v0)
/* 02BC */ swc1   $f0, 0x7C($v0)
/* 02C0 */ swc1   $f0, 0x84($v0)
/* 02C4 */ sb     $v1, 0xA6($v0)
/* 02C8 */ sh     $a0, 0xA4($v0)
/* 02CC */ sw     $t2, 0xA0($v0)
/* 02D0 */ sw     $t1, 0x90($v0)
/* 02D4 */ swc1   $f0, 0x94($v0)
/* 02D8 */ swc1   $f0, 0x98($v0)
/* 02DC */ swc1   $f0, 0x9C($v0)
/* 02E0 */ swc1   $f2, 0x6C($v0)
/* 02E4 */ swc1   $f18, 0x68($v0)
/* 02E8 */ swc1   $f4, 0x80($v0)
/* 02EC */ lw     $t4, 0x3A8($sp)
/* 02F0 */ lw     $t5, 0x3AC($sp)
/* 02F4 */ addiu  $v0, $v0, 0x90
/* 02F8 */ sb     $zero, 0x3A0($sp)
/* 02FC */ sw     $t4, 0x34C($sp)
/* 0300 */ beqz   $a2, .L324
/* 0304 */ sh     $t5, 0x38C($sp)
/* 0308 */ lwc1   $f6, 0xC($a2)
/* 030C */ swc1   $f6, 0x374($sp)
/* 0310 */ lwc1   $f8, 0x10($a2)
/* 0314 */ swc1   $f8, 0x378($sp)
/* 0318 */ lwc1   $f10, 0x14($a2)
/* 031C */ b      .L330
/* 0320 */ swc1   $f10, 0x37C($sp)
.L324:
/* 0324 */ swc1   $f0, 0x374($sp)
/* 0328 */ swc1   $f0, 0x378($sp)
/* 032C */ swc1   $f0, 0x37C($sp)
.L330:
/* 0330 */ addiu  $a3, $sp, 0x48
/* 0334 */ subu   $t9, $v0, $a3
/* 0338 */ addiu  $at, $zero, 0x18
/* 033C */ div    $zero, $t9, $at
/* 0340 */ addiu  $t6, $zero, 0x1
/* 0344 */ addiu  $t7, $zero, 0xE
/* 0348 */ sw     $t6, 0x388($sp)
/* 034C */ sb     $t7, 0x3A1($sp)
/* 0350 */ lw     $t7, GOT_data($gp)
/* 0354 */ lw     $t6, GOT_data($gp)
/* 0358 */ lw     $t9, GOT_data($gp)
/* 035C */ lw     $t5, GOT_data($gp)
/* 0360 */ addiu  $a1, $zero, 0x3
/* 0364 */ lh     $t7, %lo(data_114)($t7)
/* 0368 */ lh     $t6, %lo(data_110+2)($t6)
/* 036C */ lh     $t5, %lo(data_110)($t5)
/* 0370 */ sll    $a0, $a1, 1
/* 0374 */ addiu  $t9, $t9, %lo(data_110)
/* 0378 */ addiu  $t8, $zero, 0x10
/* 037C */ addu   $v1, $a0, $t9
/* 0380 */ sb     $t8, 0x3A3($sp)
/* 0384 */ mflo   $t4
/* 0388 */ sb     $t4, 0x3A5($sp)
/* 038C */ addiu  $t8, $sp, 0x348
/* 0390 */ sh     $t7, 0x392($sp)
/* 0394 */ sh     $t6, 0x390($sp)
/* 0398 */ sh     $t5, 0x38E($sp)
/* 039C */ swc1   $f0, 0x368($sp)
/* 03A0 */ swc1   $f0, 0x36C($sp)
/* 03A4 */ swc1   $f0, 0x370($sp)
/* 03A8 */ swc1   $f14, 0x380($sp)
/* 03AC */ sw     $zero, 0x384($sp)
/* 03B0 */ sb     $zero, 0x3A2($sp)
/* 03B4 */ addu   $v0, $a0, $t8
/* 03B8 */ lh     $t5, 0x2($v1)
/* 03BC */ lh     $t6, 0x4($v1)
/* 03C0 */ lh     $t7, 0x6($v1)
/* 03C4 */ lh     $t4, 0x0($v1)
/* 03C8 */ sh     $t5, 0x48($v0)
/* 03CC */ sh     $t6, 0x4A($v0)
/* 03D0 */ sh     $t7, 0x4C($v0)
/* 03D4 */ sh     $t4, 0x46($v0)
/* 03D8 */ lw     $v0, 0x3B4($sp)
/* 03DC */ lui    $at, 0x400
/* 03E0 */ ori    $at, $at, 0x400
/* 03E4 */ or     $t8, $v0, $at
/* 03E8 */ andi   $t9, $t8, 0x1
/* 03EC */ sw     $a3, 0x348($sp)
/* 03F0 */ beqz   $t9, .L468
/* 03F4 */ sw     $t8, 0x39C($sp)
/* 03F8 */ lw     $t4, 0x34C($sp)
/* 03FC */ lwc1   $f18, 0x374($sp)
/* 0400 */ lwc1   $f10, 0x374($sp)
/* 0404 */ beql   $t4, $zero, .L440
/* 0408 */ lwc1   $f18, 0xC($a2)
/* 040C */ lwc1   $f4, 0x18($t4)
/* 0410 */ lwc1   $f8, 0x378($sp)
/* 0414 */ add.s  $f6, $f18, $f4
/* 0418 */ lwc1   $f4, 0x37C($sp)
/* 041C */ swc1   $f6, 0x374($sp)
/* 0420 */ lwc1   $f10, 0x1C($t4)
/* 0424 */ add.s  $f18, $f8, $f10
/* 0428 */ swc1   $f18, 0x378($sp)
/* 042C */ lwc1   $f6, 0x20($t4)
/* 0430 */ add.s  $f8, $f4, $f6
/* 0434 */ b      .L468
/* 0438 */ swc1   $f8, 0x37C($sp)
/* 043C */ lwc1   $f18, 0xC($a2)
.L440:
/* 0440 */ lwc1   $f6, 0x378($sp)
/* 0444 */ add.s  $f4, $f10, $f18
/* 0448 */ lwc1   $f18, 0x37C($sp)
/* 044C */ swc1   $f4, 0x374($sp)
/* 0450 */ lwc1   $f8, 0x10($a2)
/* 0454 */ add.s  $f10, $f6, $f8
/* 0458 */ swc1   $f10, 0x378($sp)
/* 045C */ lwc1   $f4, 0x14($a2)
/* 0460 */ add.s  $f6, $f18, $f4
/* 0464 */ swc1   $f6, 0x37C($sp)
.L468:
/* 0468 */ lw     $t8, GOT_gDLL_modgfx($gp)
/* 046C */ lw     $t6, GOT_data($gp)
/* 0470 */ addiu  $t5, $zero, 0xC
/* 0474 */ lw     $t8, 0x0($t8)
/* 0478 */ addiu  $t7, $zero, 0x34
/* 047C */ addiu  $t6, $t6, %lo(data_8C)
/* 0480 */ sw     $t6, 0x14($sp)
/* 0484 */ sw     $t7, 0x18($sp)
/* 0488 */ sw     $t5, 0x10($sp)
/* 048C */ sw     $zero, 0x1C($sp)
/* 0490 */ lw     $t9, 0x0($t8)
/* 0494 */ lw     $a3, GOT_data($gp)
/* 0498 */ addiu  $a0, $sp, 0x348
/* 049C */ lw     $t9, 0x8($t9)  # gDLL_modgfx[1]
/* 04A0 */ or     $a1, $zero, $zero
/* 04A4 */ addiu  $a2, $zero, 0xE
/* 04A8 */ jalr   $t9
/* 04AC */ addiu  $a3, $a3, %lo(data_0)
/* 04B0 */ lw     $gp, 0x28($sp)
/* 04B4 */ lw     $ra, 0x2C($sp)
/* 04B8 */ addiu  $sp, $sp, 0x3A8
/* 04BC */ jr     $ra
/* 04C0 */ nop
/* 04C4 */ nop
/* 04C8 */ nop
/* 04CC */ nop

dll_rodata
ro_0:
    .word 0x3E99999A  # 0.3f
ro_4:
    .word 0x3F333333  # 0.7f
ro_8:
    .word 0x3C23D70A  # 0.01f
ro_C:
    .word 0x3DCCCCCD  # 0.1f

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
    .word 0xFE0C002A
    .word 0x0000FC9E
    .word 0x000001F4
    .word 0x00350000
    .word 0x00000000
    .word 0x03E80040
    .word 0x00000000
    .word 0x177003E8
    .word 0x0000001F
    .word 0x03621770
    .word 0x01F4000B
    .word 0x001F0362
    .word 0x1770FE0C
    .word 0x0016001F
    .word 0x00001770
    .word 0xFC180020
    .word 0x001FFC9E
    .word 0x1770FE0C
    .word 0x002A001F
    .word 0xFC9E1770
    .word 0x01F40035
    .word 0x001F0000
    .word 0x177003E8
    .word 0x0040001F
data_8C:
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
data_D4:
    .word 0x00000001
    .word 0x00020003
    .word 0x00040005
    .word 0x00060007
    .word 0x00080009
    .word 0x000A000B
    .word 0x000C000D
data_F0:
    .word 0x00000001
    .word 0x00020003
    .word 0x00040005
    .word 0x00060000
data_100:
    .word 0x00070008
    .word 0x0009000A
    .word 0x000B000C
    .word 0x000D0000
data_110:
    .word 0x00000014
data_114:
    .word 0x00280000
    .word 0x00000000
    .word 0x00000000
