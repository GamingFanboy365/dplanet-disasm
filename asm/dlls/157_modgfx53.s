# DLL 157 (id 0x1035): modgfx53 (effect script for modgfx (DLL 14))
# text 0xA70, rodata 0x20, data 0xD0, bss 0x0
.include "dll.inc"

dll_header 1, 1, 1
dll_ctor   modgfx53_ctor
dll_dtor   modgfx53_dtor
dll_export modgfx53_start  # 0
dll_header_end

dll_got
got_import mathRnd, 0x10
got_import gDLL_modgfx, 0x14
dll_gp_relocs
    .word modgfx53_start
dll_data_relocs
dll_got_end

dll_text

glabel modgfx53_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel modgfx53_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# fireball tail: cone of blue lightning; variants 1 fire, 2 yellow flame with particles; gives light
# export 0
glabel modgfx53_start
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x3B0
/* 0028 */ sw     $s0, 0x24($sp)
/* 002C */ or     $s0, $a1, $zero
/* 0030 */ sw     $ra, 0x2C($sp)
/* 0034 */ sw     $gp, 0x28($sp)
/* 0038 */ sw     $a0, 0x3B0($sp)
/* 003C */ sw     $a2, 0x3B8($sp)
/* 0040 */ sw     $a3, 0x3BC($sp)
/* 0044 */ addiu  $t4, $sp, 0x50
/* 0048 */ or     $t1, $zero, $zero
/* 004C */ bnez   $s0, .L140
/* 0050 */ or     $v1, $t4, $zero
/* 0054 */ lw     $at, GOT_ro($gp)
/* 0058 */ lui    $t3, 0x2000
/* 005C */ addiu  $t6, $zero, 0x8C
/* 0060 */ lwc1   $f14, %lo(ro_0)($at)
/* 0064 */ lui    $at, 0x42BC
/* 0068 */ mtc1   $at, $f4
/* 006C */ lui    $at, 0x42BE
/* 0070 */ mtc1   $at, $f6
/* 0074 */ lw     $a2, GOT_data($gp)
/* 0078 */ sb     $zero, 0x66($sp)
/* 007C */ sh     $t6, 0x64($sp)
/* 0080 */ sw     $zero, 0x60($sp)
/* 0084 */ sw     $t3, 0x50($sp)
/* 0088 */ addiu  $v1, $sp, 0x68
/* 008C */ swc1   $f14, 0x54($sp)
/* 0090 */ swc1   $f4, 0x58($sp)
/* 0094 */ swc1   $f6, 0x5C($sp)
/* 0098 */ addiu  $a1, $zero, 0x9
/* 009C */ addiu  $t7, $zero, 0x80
/* 00A0 */ addiu  $a2, $a2, %lo(data_8C)
/* 00A4 */ sb     $zero, 0x16($v1)
/* 00A8 */ sh     $a1, 0x14($v1)
/* 00AC */ sw     $a2, 0x10($v1)
/* 00B0 */ sw     $t7, 0x0($v1)
/* 00B4 */ lw     $t8, 0x3B8($sp)
/* 00B8 */ lui    $at, 0x46FF
/* 00BC */ addiu  $t0, $zero, 0x2
/* 00C0 */ beqz   $t8, .LF0
/* 00C4 */ addiu  $t6, $zero, 0x8
/* 00C8 */ lwc1   $f8, 0xC($t8)
/* 00CC */ addiu  $v1, $v1, 0x18
/* 00D0 */ swc1   $f8, -0x14($v1)
/* 00D4 */ lw     $t9, 0x3B8($sp)
/* 00D8 */ lwc1   $f10, 0x10($t9)
/* 00DC */ swc1   $f10, -0x10($v1)
/* 00E0 */ lw     $t5, 0x3B8($sp)
/* 00E4 */ lwc1   $f4, 0x14($t5)
/* 00E8 */ b      .L108
/* 00EC */ swc1   $f4, -0xC($v1)
.LF0:
/* 00F0 */ mtc1   $zero, $f0
/* 00F4 */ mtc1   $at, $f6
/* 00F8 */ addiu  $v1, $v1, 0x18
/* 00FC */ swc1   $f0, -0x14($v1)
/* 0100 */ swc1   $f0, -0xC($v1)
/* 0104 */ swc1   $f6, -0x10($v1)
.L108:
/* 0108 */ lw     $at, GOT_ro($gp)
/* 010C */ addiu  $v1, $v1, 0x18
/* 0110 */ addiu  $t2, $zero, 0x1
/* 0114 */ lwc1   $f2, %lo(ro_4)($at)
/* 0118 */ lui    $at, 0x41F0
/* 011C */ mtc1   $at, $f8
/* 0120 */ sb     $zero, -0x2($v1)
/* 0124 */ sh     $t6, -0x4($v1)
/* 0128 */ sw     $a2, -0x8($v1)
/* 012C */ sw     $t0, -0x18($v1)
/* 0130 */ swc1   $f2, -0x14($v1)
/* 0134 */ swc1   $f2, -0x10($v1)
/* 0138 */ b      .L468
/* 013C */ swc1   $f8, -0xC($v1)
.L140:
/* 0140 */ addiu  $t2, $zero, 0x1
/* 0144 */ bne    $s0, $t2, .L2E8
/* 0148 */ addiu  $v0, $zero, 0x50
/* 014C */ mtc1   $zero, $f0
/* 0150 */ lw     $a3, GOT_data($gp)
/* 0154 */ lui    $at, 0x3F80
/* 0158 */ mtc1   $at, $f10
/* 015C */ mtc1   $at, $f4
/* 0160 */ addiu  $a3, $a3, %lo(data_B4)
/* 0164 */ addiu  $t0, $zero, 0x2
/* 0168 */ lui    $t7, 0x180
/* 016C */ addiu  $t8, $zero, 0x69
/* 0170 */ lui    $t9, 0x180
/* 0174 */ lw     $a2, GOT_data($gp)
/* 0178 */ sh     $v0, 0x2($a3)
/* 017C */ sh     $v0, 0x4($a3)
/* 0180 */ sb     $zero, 0x66($sp)
/* 0184 */ sh     $t0, 0x64($sp)
/* 0188 */ sw     $zero, 0x60($sp)
/* 018C */ sw     $t7, 0x50($sp)
/* 0190 */ sb     $zero, 0x7E($sp)
/* 0194 */ sh     $t8, 0x7C($sp)
/* 0198 */ sw     $zero, 0x78($sp)
/* 019C */ sw     $t9, 0x68($sp)
/* 01A0 */ addiu  $v1, $sp, 0x80
/* 01A4 */ swc1   $f0, 0x58($sp)
/* 01A8 */ swc1   $f0, 0x5C($sp)
/* 01AC */ swc1   $f0, 0x70($sp)
/* 01B0 */ swc1   $f0, 0x74($sp)
/* 01B4 */ swc1   $f10, 0x54($sp)
/* 01B8 */ swc1   $f4, 0x6C($sp)
/* 01BC */ addiu  $t5, $zero, 0x8
/* 01C0 */ addiu  $a2, $a2, %lo(data_8C)
/* 01C4 */ sb     $zero, 0x16($v1)
/* 01C8 */ sh     $t5, 0x14($v1)
/* 01CC */ sw     $a2, 0x10($v1)
/* 01D0 */ sw     $t0, 0x0($v1)
/* 01D4 */ lw     $t9, GOT_mathRnd($gp)
/* 01D8 */ sh     $t1, 0x46($sp)
/* 01DC */ sw     $v1, 0x4C($sp)
/* 01E0 */ or     $a0, $zero, $zero
/* 01E4 */ jalr   $t9
/* 01E8 */ addiu  $a1, $zero, 0xC
/* 01EC */ lw     $gp, 0x28($sp)
/* 01F0 */ mtc1   $v0, $f6
/* 01F4 */ lw     $v1, 0x4C($sp)
/* 01F8 */ lw     $at, GOT_ro($gp)
/* 01FC */ cvt.s.w $f8, $f6
/* 0200 */ lw     $a0, 0x3B8($sp)
/* 0204 */ lwc1   $f14, %lo(ro_8)($at)
/* 0208 */ lui    $at, 0x42C0
/* 020C */ mtc1   $at, $f16
/* 0210 */ lui    $at, 0x42C2
/* 0214 */ mtc1   $at, $f18
/* 0218 */ lw     $at, GOT_ro($gp)
/* 021C */ lh     $t1, 0x46($sp)
/* 0220 */ lw     $a2, GOT_data($gp)
/* 0224 */ lwc1   $f10, %lo(ro_C)($at)
/* 0228 */ lui    $at, 0x40A0
/* 022C */ mtc1   $at, $f4
/* 0230 */ mul.s  $f2, $f8, $f10
/* 0234 */ lui    $at, 0x41E0
/* 0238 */ mtc1   $at, $f6
/* 023C */ addiu  $a1, $zero, 0x9
/* 0240 */ lui    $t3, 0x2000
/* 0244 */ mtc1   $zero, $f0
/* 0248 */ addiu  $t6, $zero, 0x8C
/* 024C */ add.s  $f12, $f4, $f2
/* 0250 */ addiu  $t7, $zero, 0x80
/* 0254 */ addiu  $a2, $a2, %lo(data_8C)
/* 0258 */ add.s  $f8, $f6, $f2
/* 025C */ addiu  $t0, $zero, 0x2
/* 0260 */ addiu  $t2, $zero, 0x1
/* 0264 */ swc1   $f12, 0x4($v1)
/* 0268 */ swc1   $f12, 0x8($v1)
/* 026C */ swc1   $f8, 0xC($v1)
/* 0270 */ sb     $zero, 0x2E($v1)
/* 0274 */ sh     $t6, 0x2C($v1)
/* 0278 */ sw     $zero, 0x28($v1)
/* 027C */ sw     $t3, 0x18($v1)
/* 0280 */ addiu  $v1, $v1, 0x30
/* 0284 */ sb     $zero, 0x16($v1)
/* 0288 */ sh     $a1, 0x14($v1)
/* 028C */ sw     $a2, 0x10($v1)
/* 0290 */ sw     $t7, 0x0($v1)
/* 0294 */ swc1   $f14, -0x14($v1)
/* 0298 */ swc1   $f16, -0x10($v1)
/* 029C */ beqz   $a0, .L2C8
/* 02A0 */ swc1   $f18, -0xC($v1)
/* 02A4 */ lwc1   $f10, 0xC($a0)
/* 02A8 */ addiu  $v1, $v1, 0x18
/* 02AC */ addiu  $t4, $sp, 0x50
/* 02B0 */ swc1   $f10, -0x14($v1)
/* 02B4 */ lwc1   $f4, 0x10($a0)
/* 02B8 */ swc1   $f4, -0x10($v1)
/* 02BC */ lwc1   $f6, 0x14($a0)
/* 02C0 */ b      .L468
/* 02C4 */ swc1   $f6, -0xC($v1)
.L2C8:
/* 02C8 */ lui    $at, 0x46FF
/* 02CC */ mtc1   $at, $f8
/* 02D0 */ swc1   $f0, 0x4($v1)
/* 02D4 */ swc1   $f0, 0xC($v1)
/* 02D8 */ addiu  $v1, $v1, 0x18
/* 02DC */ swc1   $f8, -0x10($v1)
/* 02E0 */ b      .L468
/* 02E4 */ addiu  $t4, $sp, 0x50
.L2E8:
/* 02E8 */ addiu  $t0, $zero, 0x2
/* 02EC */ bne    $s0, $t0, .L468
/* 02F0 */ nop
/* 02F4 */ lw     $a3, GOT_data($gp)
/* 02F8 */ mtc1   $zero, $f0
/* 02FC */ lui    $at, 0x3F80
/* 0300 */ mtc1   $at, $f10
/* 0304 */ addiu  $v0, $zero, 0x50
/* 0308 */ addiu  $a3, $a3, %lo(data_B4)
/* 030C */ addiu  $t8, $zero, 0x1FC
/* 0310 */ lui    $t9, 0x180
/* 0314 */ lw     $a2, GOT_data($gp)
/* 0318 */ sh     $v0, 0x2($a3)
/* 031C */ sh     $v0, 0x4($a3)
/* 0320 */ sb     $zero, 0x66($sp)
/* 0324 */ sh     $t8, 0x64($sp)
/* 0328 */ sw     $zero, 0x60($sp)
/* 032C */ sw     $t9, 0x50($sp)
/* 0330 */ addiu  $v1, $sp, 0x68
/* 0334 */ swc1   $f0, 0x58($sp)
/* 0338 */ swc1   $f0, 0x5C($sp)
/* 033C */ swc1   $f10, 0x54($sp)
/* 0340 */ addiu  $t5, $zero, 0x8
/* 0344 */ addiu  $a2, $a2, %lo(data_8C)
/* 0348 */ sb     $zero, 0x16($v1)
/* 034C */ sh     $t5, 0x14($v1)
/* 0350 */ sw     $a2, 0x10($v1)
/* 0354 */ sw     $t0, 0x0($v1)
/* 0358 */ lw     $t9, GOT_mathRnd($gp)
/* 035C */ sh     $t1, 0x46($sp)
/* 0360 */ sw     $v1, 0x4C($sp)
/* 0364 */ or     $a0, $zero, $zero
/* 0368 */ jalr   $t9
/* 036C */ addiu  $a1, $zero, 0xC
/* 0370 */ lw     $gp, 0x28($sp)
/* 0374 */ mtc1   $v0, $f4
/* 0378 */ lw     $v1, 0x4C($sp)
/* 037C */ lw     $at, GOT_ro($gp)
/* 0380 */ cvt.s.w $f6, $f4
/* 0384 */ lw     $a0, 0x3B8($sp)
/* 0388 */ lwc1   $f14, %lo(ro_10)($at)
/* 038C */ lui    $at, 0x42C0
/* 0390 */ mtc1   $at, $f16
/* 0394 */ lui    $at, 0x42C2
/* 0398 */ mtc1   $at, $f18
/* 039C */ lw     $at, GOT_ro($gp)
/* 03A0 */ lh     $t1, 0x46($sp)
/* 03A4 */ lw     $a2, GOT_data($gp)
/* 03A8 */ lwc1   $f8, %lo(ro_14)($at)
/* 03AC */ lw     $at, GOT_ro($gp)
/* 03B0 */ addiu  $a1, $zero, 0x9
/* 03B4 */ mul.s  $f2, $f6, $f8
/* 03B8 */ lwc1   $f10, %lo(ro_18)($at)
/* 03BC */ lui    $at, 0x4140
/* 03C0 */ mtc1   $at, $f4
/* 03C4 */ lui    $t3, 0x2000
/* 03C8 */ mtc1   $zero, $f0
/* 03CC */ addiu  $t6, $zero, 0x8C
/* 03D0 */ add.s  $f12, $f10, $f2
/* 03D4 */ addiu  $t7, $zero, 0x80
/* 03D8 */ addiu  $a2, $a2, %lo(data_8C)
/* 03DC */ add.s  $f6, $f4, $f2
/* 03E0 */ addiu  $t0, $zero, 0x2
/* 03E4 */ addiu  $t2, $zero, 0x1
/* 03E8 */ swc1   $f12, 0x4($v1)
/* 03EC */ swc1   $f12, 0x8($v1)
/* 03F0 */ swc1   $f6, 0xC($v1)
/* 03F4 */ sb     $zero, 0x2E($v1)
/* 03F8 */ sh     $t6, 0x2C($v1)
/* 03FC */ sw     $zero, 0x28($v1)
/* 0400 */ sw     $t3, 0x18($v1)
/* 0404 */ addiu  $v1, $v1, 0x30
/* 0408 */ sb     $zero, 0x16($v1)
/* 040C */ sh     $a1, 0x14($v1)
/* 0410 */ sw     $a2, 0x10($v1)
/* 0414 */ sw     $t7, 0x0($v1)
/* 0418 */ swc1   $f14, -0x14($v1)
/* 041C */ swc1   $f16, -0x10($v1)
/* 0420 */ beqz   $a0, .L44C
/* 0424 */ swc1   $f18, -0xC($v1)
/* 0428 */ lwc1   $f8, 0xC($a0)
/* 042C */ addiu  $v1, $v1, 0x18
/* 0430 */ addiu  $t4, $sp, 0x50
/* 0434 */ swc1   $f8, -0x14($v1)
/* 0438 */ lwc1   $f10, 0x10($a0)
/* 043C */ swc1   $f10, -0x10($v1)
/* 0440 */ lwc1   $f4, 0x14($a0)
/* 0444 */ b      .L468
/* 0448 */ swc1   $f4, -0xC($v1)
.L44C:
/* 044C */ lui    $at, 0x46FF
/* 0450 */ mtc1   $at, $f6
/* 0454 */ swc1   $f0, 0x4($v1)
/* 0458 */ swc1   $f0, 0xC($v1)
/* 045C */ addiu  $v1, $v1, 0x18
/* 0460 */ addiu  $t4, $sp, 0x50
/* 0464 */ swc1   $f6, -0x10($v1)
.L468:
/* 0468 */ lw     $at, GOT_ro($gp)
/* 046C */ lw     $a2, GOT_data($gp)
/* 0470 */ lw     $a3, GOT_data($gp)
/* 0474 */ lwc1   $f14, %lo(ro_1C)($at)
/* 0478 */ lui    $at, 0x42C0
/* 047C */ mtc1   $at, $f16
/* 0480 */ lui    $at, 0x42C2
/* 0484 */ mtc1   $at, $f18
/* 0488 */ mtc1   $zero, $f0
/* 048C */ addiu  $a1, $zero, 0x9
/* 0490 */ lui    $t3, 0x2000
/* 0494 */ addiu  $a2, $a2, %lo(data_8C)
/* 0498 */ bnez   $s0, .L520
/* 049C */ addiu  $a3, $a3, %lo(data_B4)
/* 04A0 */ lui    $at, 0x3F80
/* 04A4 */ mtc1   $at, $f8
/* 04A8 */ lui    $at, 0x3F00
/* 04AC */ mtc1   $at, $f2
/* 04B0 */ addiu  $v0, $zero, 0x1
/* 04B4 */ addiu  $t8, $zero, 0x4000
/* 04B8 */ addiu  $t9, $zero, 0x68
/* 04BC */ lui    $t5, 0x80
/* 04C0 */ addiu  $t6, $zero, 0x8
/* 04C4 */ sb     $v0, 0x16($v1)
/* 04C8 */ sh     $a1, 0x14($v1)
/* 04CC */ sw     $a2, 0x10($v1)
/* 04D0 */ sw     $t8, 0x0($v1)
/* 04D4 */ swc1   $f0, 0x4($v1)
/* 04D8 */ swc1   $f0, 0x8($v1)
/* 04DC */ swc1   $f0, 0xC($v1)
/* 04E0 */ sb     $v0, 0x2E($v1)
/* 04E4 */ sh     $t9, 0x2C($v1)
/* 04E8 */ sw     $zero, 0x28($v1)
/* 04EC */ sw     $t5, 0x18($v1)
/* 04F0 */ swc1   $f0, 0x20($v1)
/* 04F4 */ swc1   $f0, 0x24($v1)
/* 04F8 */ sb     $v0, 0x46($v1)
/* 04FC */ sh     $t6, 0x44($v1)
/* 0500 */ sw     $a2, 0x40($v1)
/* 0504 */ sw     $t0, 0x30($v1)
/* 0508 */ addiu  $v1, $v1, 0x48
/* 050C */ swc1   $f8, -0x2C($v1)
/* 0510 */ swc1   $f2, -0x14($v1)
/* 0514 */ swc1   $f2, -0x10($v1)
/* 0518 */ b      .L5D4
/* 051C */ swc1   $f2, -0xC($v1)
.L520:
/* 0520 */ bne    $s0, $t2, .L57C
/* 0524 */ addiu  $v0, $zero, 0x1
/* 0528 */ lui    $at, 0x4000
/* 052C */ mtc1   $at, $f10
/* 0530 */ addiu  $t7, $zero, 0x4000
/* 0534 */ addiu  $t8, $zero, 0x8F
/* 0538 */ lui    $t9, 0x180
/* 053C */ sb     $v0, 0x16($v1)
/* 0540 */ sh     $a1, 0x14($v1)
/* 0544 */ sw     $a2, 0x10($v1)
/* 0548 */ sw     $t7, 0x0($v1)
/* 054C */ swc1   $f0, 0x4($v1)
/* 0550 */ swc1   $f0, 0x8($v1)
/* 0554 */ swc1   $f0, 0xC($v1)
/* 0558 */ sb     $v0, 0x2E($v1)
/* 055C */ sh     $t8, 0x2C($v1)
/* 0560 */ sw     $zero, 0x28($v1)
/* 0564 */ sw     $t9, 0x18($v1)
/* 0568 */ swc1   $f0, 0x20($v1)
/* 056C */ swc1   $f0, 0x24($v1)
/* 0570 */ addiu  $v1, $v1, 0x30
/* 0574 */ b      .L5D4
/* 0578 */ swc1   $f10, -0x14($v1)
.L57C:
/* 057C */ bne    $s0, $t0, .L5D4
/* 0580 */ addiu  $v0, $zero, 0x1
/* 0584 */ lui    $at, 0x4000
/* 0588 */ mtc1   $at, $f4
/* 058C */ addiu  $t5, $zero, 0x4000
/* 0590 */ addiu  $t6, $zero, 0x1FD
/* 0594 */ lui    $t7, 0x180
/* 0598 */ sb     $v0, 0x16($v1)
/* 059C */ sh     $a1, 0x14($v1)
/* 05A0 */ sw     $a2, 0x10($v1)
/* 05A4 */ sw     $t5, 0x0($v1)
/* 05A8 */ swc1   $f0, 0x4($v1)
/* 05AC */ swc1   $f0, 0x8($v1)
/* 05B0 */ swc1   $f0, 0xC($v1)
/* 05B4 */ sb     $v0, 0x2E($v1)
/* 05B8 */ sh     $t6, 0x2C($v1)
/* 05BC */ sw     $zero, 0x28($v1)
/* 05C0 */ sw     $t7, 0x18($v1)
/* 05C4 */ swc1   $f0, 0x20($v1)
/* 05C8 */ swc1   $f0, 0x24($v1)
/* 05CC */ addiu  $v1, $v1, 0x30
/* 05D0 */ swc1   $f4, -0x14($v1)
.L5D4:
/* 05D4 */ bnez   $s0, .L60C
/* 05D8 */ addiu  $v0, $zero, 0x1
/* 05DC */ lui    $at, 0x43C8
/* 05E0 */ mtc1   $at, $f6
/* 05E4 */ addiu  $a0, $zero, 0x100
/* 05E8 */ sb     $v0, 0x16($v1)
/* 05EC */ sh     $a1, 0x14($v1)
/* 05F0 */ sw     $a2, 0x10($v1)
/* 05F4 */ sw     $a0, 0x0($v1)
/* 05F8 */ swc1   $f0, 0x8($v1)
/* 05FC */ swc1   $f0, 0xC($v1)
/* 0600 */ addiu  $v1, $v1, 0x18
/* 0604 */ b      .L670
/* 0608 */ swc1   $f6, -0x14($v1)
.L60C:
/* 060C */ bne    $s0, $t2, .L640
/* 0610 */ addiu  $a0, $zero, 0x100
/* 0614 */ lui    $at, 0x4448
/* 0618 */ mtc1   $at, $f2
/* 061C */ sb     $v0, 0x16($v1)
/* 0620 */ sh     $a1, 0x14($v1)
/* 0624 */ sw     $a2, 0x10($v1)
/* 0628 */ sw     $a0, 0x0($v1)
/* 062C */ swc1   $f0, 0x8($v1)
/* 0630 */ swc1   $f0, 0xC($v1)
/* 0634 */ addiu  $v1, $v1, 0x18
/* 0638 */ b      .L670
/* 063C */ swc1   $f2, -0x14($v1)
.L640:
/* 0640 */ bne    $s0, $t0, .L670
/* 0644 */ addiu  $a0, $zero, 0x100
/* 0648 */ lui    $at, 0x4448
/* 064C */ mtc1   $at, $f2
/* 0650 */ sb     $v0, 0x16($v1)
/* 0654 */ sh     $a1, 0x14($v1)
/* 0658 */ sw     $a2, 0x10($v1)
/* 065C */ sw     $a0, 0x0($v1)
/* 0660 */ swc1   $f0, 0x8($v1)
/* 0664 */ swc1   $f0, 0xC($v1)
/* 0668 */ addiu  $v1, $v1, 0x18
/* 066C */ swc1   $f2, -0x14($v1)
.L670:
/* 0670 */ lui    $at, 0x4448
/* 0674 */ mtc1   $at, $f2
/* 0678 */ bnez   $s0, .L6B0
/* 067C */ addiu  $a0, $zero, 0x100
/* 0680 */ lui    $at, 0x43C8
/* 0684 */ mtc1   $at, $f8
/* 0688 */ addiu  $t8, $zero, 0x2
/* 068C */ sb     $t8, 0x16($v1)
/* 0690 */ sh     $a1, 0x14($v1)
/* 0694 */ sw     $a2, 0x10($v1)
/* 0698 */ sw     $a0, 0x0($v1)
/* 069C */ swc1   $f0, 0x8($v1)
/* 06A0 */ swc1   $f0, 0xC($v1)
/* 06A4 */ addiu  $v1, $v1, 0x18
/* 06A8 */ b      .L704
/* 06AC */ swc1   $f8, -0x14($v1)
.L6B0:
/* 06B0 */ bne    $s0, $t2, .L6DC
/* 06B4 */ addiu  $t9, $zero, 0x2
/* 06B8 */ sb     $t9, 0x16($v1)
/* 06BC */ sh     $a1, 0x14($v1)
/* 06C0 */ sw     $a2, 0x10($v1)
/* 06C4 */ sw     $a0, 0x0($v1)
/* 06C8 */ swc1   $f2, 0x4($v1)
/* 06CC */ swc1   $f0, 0x8($v1)
/* 06D0 */ swc1   $f0, 0xC($v1)
/* 06D4 */ b      .L704
/* 06D8 */ addiu  $v1, $v1, 0x18
.L6DC:
/* 06DC */ bne    $s0, $t0, .L704
/* 06E0 */ addiu  $t5, $zero, 0x2
/* 06E4 */ sb     $t5, 0x16($v1)
/* 06E8 */ sh     $a1, 0x14($v1)
/* 06EC */ sw     $a2, 0x10($v1)
/* 06F0 */ sw     $a0, 0x0($v1)
/* 06F4 */ swc1   $f2, 0x4($v1)
/* 06F8 */ swc1   $f0, 0x8($v1)
/* 06FC */ swc1   $f0, 0xC($v1)
/* 0700 */ addiu  $v1, $v1, 0x18
.L704:
/* 0704 */ addiu  $t6, $zero, 0x2
/* 0708 */ addiu  $t7, $zero, 0x4
/* 070C */ sb     $t6, 0x16($v1)
/* 0710 */ sh     $a1, 0x14($v1)
/* 0714 */ sw     $a2, 0x10($v1)
/* 0718 */ sw     $t7, 0x0($v1)
/* 071C */ swc1   $f0, 0x4($v1)
/* 0720 */ swc1   $f0, 0x8($v1)
/* 0724 */ swc1   $f0, 0xC($v1)
/* 0728 */ bnez   $s0, .L768
/* 072C */ addiu  $v1, $v1, 0x18
/* 0730 */ lui    $at, 0x42BC
/* 0734 */ mtc1   $at, $f10
/* 0738 */ lui    $at, 0x42BE
/* 073C */ mtc1   $at, $f4
/* 0740 */ addiu  $t8, $zero, 0x3
/* 0744 */ sb     $t8, 0x16($v1)
/* 0748 */ sh     $zero, 0x14($v1)
/* 074C */ sw     $zero, 0x10($v1)
/* 0750 */ sw     $t3, 0x0($v1)
/* 0754 */ swc1   $f14, 0x4($v1)
/* 0758 */ addiu  $v1, $v1, 0x18
/* 075C */ swc1   $f10, -0x10($v1)
/* 0760 */ b      .L7BC
/* 0764 */ swc1   $f4, -0xC($v1)
.L768:
/* 0768 */ bne    $s0, $t2, .L794
/* 076C */ addiu  $t9, $zero, 0x3
/* 0770 */ sb     $t9, 0x16($v1)
/* 0774 */ sh     $zero, 0x14($v1)
/* 0778 */ sw     $zero, 0x10($v1)
/* 077C */ sw     $t3, 0x0($v1)
/* 0780 */ swc1   $f14, 0x4($v1)
/* 0784 */ swc1   $f16, 0x8($v1)
/* 0788 */ swc1   $f18, 0xC($v1)
/* 078C */ b      .L7BC
/* 0790 */ addiu  $v1, $v1, 0x18
.L794:
/* 0794 */ bne    $s0, $t0, .L7BC
/* 0798 */ addiu  $t5, $zero, 0x3
/* 079C */ sb     $t5, 0x16($v1)
/* 07A0 */ sh     $zero, 0x14($v1)
/* 07A4 */ sw     $zero, 0x10($v1)
/* 07A8 */ sw     $t3, 0x0($v1)
/* 07AC */ swc1   $f14, 0x4($v1)
/* 07B0 */ swc1   $f16, 0x8($v1)
/* 07B4 */ swc1   $f18, 0xC($v1)
/* 07B8 */ addiu  $v1, $v1, 0x18
.L7BC:
/* 07BC */ lw     $t6, 0x3B0($sp)
/* 07C0 */ sh     $s0, 0x394($sp)
/* 07C4 */ bnez   $s0, .L7DC
/* 07C8 */ sw     $t6, 0x354($sp)
/* 07CC */ swc1   $f0, 0x37C($sp)
/* 07D0 */ swc1   $f0, 0x380($sp)
/* 07D4 */ b      .L7E8
/* 07D8 */ swc1   $f0, 0x384($sp)
.L7DC:
/* 07DC */ swc1   $f0, 0x37C($sp)
/* 07E0 */ swc1   $f0, 0x380($sp)
/* 07E4 */ swc1   $f0, 0x384($sp)
.L7E8:
/* 07E8 */ lui    $at, 0x3F80
/* 07EC */ mtc1   $at, $f6
/* 07F0 */ subu   $t8, $v1, $t4
/* 07F4 */ addiu  $at, $zero, 0x18
/* 07F8 */ div    $zero, $t8, $at
/* 07FC */ addiu  $t7, $zero, 0x9
/* 0800 */ sb     $t7, 0x3A9($sp)
/* 0804 */ lw     $t7, GOT_data($gp)
/* 0808 */ lw     $t5, GOT_data($gp)
/* 080C */ lw     $t6, GOT_data($gp)
/* 0810 */ addiu  $a1, $zero, 0x3
/* 0814 */ lh     $t7, %lo(data_B8)($t7)
/* 0818 */ lh     $t5, %lo(data_B4)($t5)
/* 081C */ lh     $t6, %lo(data_B4+2)($t6)
/* 0820 */ sll    $a0, $a1, 1
/* 0824 */ addu   $v1, $a3, $a0
/* 0828 */ mflo   $t9
/* 082C */ sb     $t9, 0x3AD($sp)
/* 0830 */ addiu  $t8, $sp, 0x350
/* 0834 */ sh     $t7, 0x39A($sp)
/* 0838 */ sh     $t5, 0x396($sp)
/* 083C */ sh     $t6, 0x398($sp)
/* 0840 */ swc1   $f0, 0x370($sp)
/* 0844 */ swc1   $f0, 0x374($sp)
/* 0848 */ swc1   $f0, 0x378($sp)
/* 084C */ sw     $t2, 0x390($sp)
/* 0850 */ sw     $zero, 0x38C($sp)
/* 0854 */ sb     $zero, 0x3AA($sp)
/* 0858 */ sb     $zero, 0x3AB($sp)
/* 085C */ addu   $v0, $a0, $t8
/* 0860 */ swc1   $f6, 0x388($sp)
/* 0864 */ lh     $t6, 0x4($v1)
/* 0868 */ lh     $t5, 0x2($v1)
/* 086C */ lh     $t7, 0x6($v1)
/* 0870 */ lh     $t9, 0x0($v1)
/* 0874 */ sh     $t6, 0x4A($v0)
/* 0878 */ sh     $t5, 0x48($v0)
/* 087C */ sh     $t7, 0x4C($v0)
/* 0880 */ sh     $t9, 0x46($v0)
/* 0884 */ lw     $v0, 0x3BC($sp)
/* 0888 */ lui    $at, 0x400
/* 088C */ sw     $t4, 0x350($sp)
/* 0890 */ or     $t8, $v0, $at
/* 0894 */ andi   $t9, $t8, 0x1
/* 0898 */ beqz   $t9, .L914
/* 089C */ sw     $t8, 0x3A4($sp)
/* 08A0 */ lw     $t5, 0x354($sp)
/* 08A4 */ lwc1   $f8, 0x37C($sp)
/* 08A8 */ lw     $t6, 0x3B8($sp)
/* 08AC */ beql   $t5, $zero, .L8E8
/* 08B0 */ lwc1   $f10, 0x37C($sp)
/* 08B4 */ lwc1   $f10, 0x18($t5)
/* 08B8 */ lwc1   $f6, 0x380($sp)
/* 08BC */ add.s  $f4, $f8, $f10
/* 08C0 */ swc1   $f4, 0x37C($sp)
/* 08C4 */ lwc1   $f8, 0x1C($t5)
/* 08C8 */ lwc1   $f4, 0x384($sp)
/* 08CC */ add.s  $f10, $f6, $f8
/* 08D0 */ swc1   $f10, 0x380($sp)
/* 08D4 */ lwc1   $f6, 0x20($t5)
/* 08D8 */ add.s  $f8, $f4, $f6
/* 08DC */ b      .L914
/* 08E0 */ swc1   $f8, 0x384($sp)
/* 08E4 */ lwc1   $f10, 0x37C($sp)
.L8E8:
/* 08E8 */ lwc1   $f4, 0xC($t6)
/* 08EC */ lwc1   $f8, 0x380($sp)
/* 08F0 */ add.s  $f6, $f10, $f4
/* 08F4 */ swc1   $f6, 0x37C($sp)
/* 08F8 */ lwc1   $f10, 0x10($t6)
/* 08FC */ lwc1   $f6, 0x384($sp)
/* 0900 */ add.s  $f4, $f8, $f10
/* 0904 */ swc1   $f4, 0x380($sp)
/* 0908 */ lwc1   $f8, 0x14($t6)
/* 090C */ add.s  $f10, $f6, $f8
/* 0910 */ swc1   $f10, 0x384($sp)
.L914:
/* 0914 */ bnez   $s0, .L978
/* 0918 */ addiu  $t7, $zero, 0x8
/* 091C */ lw     $t5, GOT_gDLL_modgfx($gp)
/* 0920 */ lw     $t8, GOT_data($gp)
/* 0924 */ addiu  $t9, $zero, 0x156
/* 0928 */ lw     $t5, 0x0($t5)
/* 092C */ addiu  $t8, $t8, %lo(data_5C)
/* 0930 */ sb     $zero, 0x3A8($sp)
/* 0934 */ sw     $t8, 0x14($sp)
/* 0938 */ sw     $t9, 0x18($sp)
/* 093C */ sw     $t7, 0x10($sp)
/* 0940 */ sw     $zero, 0x1C($sp)
/* 0944 */ lw     $t6, 0x0($t5)
/* 0948 */ lw     $a3, GOT_data($gp)
/* 094C */ addiu  $a0, $sp, 0x350
/* 0950 */ lw     $t9, 0x8($t6)  # gDLL_modgfx[1]
/* 0954 */ or     $a1, $zero, $zero
/* 0958 */ addiu  $a2, $zero, 0x9
/* 095C */ jalr   $t9
/* 0960 */ addiu  $a3, $a3, %lo(data_0)
/* 0964 */ sll    $t1, $v0, 16
/* 0968 */ sra    $t7, $t1, 16
/* 096C */ or     $t1, $t7, $zero
/* 0970 */ b      .LA54
/* 0974 */ lw     $gp, 0x28($sp)
.L978:
/* 0978 */ bne    $s0, $t2, .L9E8
/* 097C */ addiu  $t6, $zero, 0x8
/* 0980 */ lw     $t8, 0x3A4($sp)
/* 0984 */ lw     $t9, GOT_data($gp)
/* 0988 */ addiu  $t7, $zero, 0x47
/* 098C */ ori    $t5, $t8, 0x4
/* 0990 */ lw     $t8, GOT_gDLL_modgfx($gp)
/* 0994 */ addiu  $t9, $t9, %lo(data_5C)
/* 0998 */ sb     $zero, 0x3A8($sp)
/* 099C */ lw     $t8, 0x0($t8)
/* 09A0 */ sw     $t5, 0x3A4($sp)
/* 09A4 */ sw     $t9, 0x14($sp)
/* 09A8 */ sw     $t7, 0x18($sp)
/* 09AC */ sw     $t6, 0x10($sp)
/* 09B0 */ sw     $zero, 0x1C($sp)
/* 09B4 */ lw     $t5, 0x0($t8)
/* 09B8 */ lw     $a3, GOT_data($gp)
/* 09BC */ addiu  $a0, $sp, 0x350
/* 09C0 */ lw     $t9, 0x8($t5)  # gDLL_modgfx[1]
/* 09C4 */ or     $a1, $zero, $zero
/* 09C8 */ addiu  $a2, $zero, 0x9
/* 09CC */ jalr   $t9
/* 09D0 */ addiu  $a3, $a3, %lo(data_0)
/* 09D4 */ sll    $t1, $v0, 16
/* 09D8 */ sra    $t6, $t1, 16
/* 09DC */ or     $t1, $t6, $zero
/* 09E0 */ b      .LA54
/* 09E4 */ lw     $gp, 0x28($sp)
.L9E8:
/* 09E8 */ bne    $s0, $t0, .LA54
/* 09EC */ addiu  $t5, $zero, 0x8
/* 09F0 */ lw     $t7, 0x3A4($sp)
/* 09F4 */ lw     $t9, GOT_data($gp)
/* 09F8 */ addiu  $t6, $zero, 0x23B
/* 09FC */ ori    $t8, $t7, 0x4
/* 0A00 */ lw     $t7, GOT_gDLL_modgfx($gp)
/* 0A04 */ addiu  $t9, $t9, %lo(data_5C)
/* 0A08 */ sb     $zero, 0x3A8($sp)
/* 0A0C */ lw     $t7, 0x0($t7)
/* 0A10 */ sw     $t8, 0x3A4($sp)
/* 0A14 */ sw     $t9, 0x14($sp)
/* 0A18 */ sw     $t6, 0x18($sp)
/* 0A1C */ sw     $t5, 0x10($sp)
/* 0A20 */ sw     $zero, 0x1C($sp)
/* 0A24 */ lw     $t8, 0x0($t7)
/* 0A28 */ lw     $a3, GOT_data($gp)
/* 0A2C */ addiu  $a0, $sp, 0x350
/* 0A30 */ lw     $t9, 0x8($t8)  # gDLL_modgfx[1]
/* 0A34 */ or     $a1, $zero, $zero
/* 0A38 */ addiu  $a2, $zero, 0x9
/* 0A3C */ jalr   $t9
/* 0A40 */ addiu  $a3, $a3, %lo(data_0)
/* 0A44 */ sll    $t1, $v0, 16
/* 0A48 */ sra    $t5, $t1, 16
/* 0A4C */ or     $t1, $t5, $zero
/* 0A50 */ lw     $gp, 0x28($sp)
.LA54:
/* 0A54 */ or     $v0, $t1, $zero
/* 0A58 */ lw     $ra, 0x2C($sp)
/* 0A5C */ lw     $s0, 0x24($sp)
/* 0A60 */ addiu  $sp, $sp, 0x3B0
/* 0A64 */ jr     $ra
/* 0A68 */ nop
/* 0A6C */ nop

dll_rodata
ro_0:
    .word 0x4479C000  # 999f
ro_4:
    .word 0x404CCCCD  # 3.2f
ro_8:
    .word 0x4479C000  # 999f
ro_C:
    .word 0x3D4CCCCD  # 0.05f
ro_10:
    .word 0x4479C000  # 999f
ro_14:
    .word 0x3D4CCCCD  # 0.05f
ro_18:
    .word 0x3F99999A  # 1.2f
ro_1C:
    .word 0x4479C000  # 999f

dll_data
data_0:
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
    .word 0xFBB4000F
    .word 0x00000000
data_5C:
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
data_8C:
    .word 0x00000001
    .word 0x00020003
    .word 0x00040005
    .word 0x00060007
    .word 0x00080000
    .word 0x00080000
    .word 0x00000001
    .word 0x00020003
    .word 0x00040005
    .word 0x00060007
data_B4:
    .word 0x00000032
data_B8:
    .word 0x001E0001
    .word 0x00010000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
