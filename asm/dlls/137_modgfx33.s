# DLL 137 (id 0x1021): modgfx33 (effect script for modgfx (DLL 14))
# text 0x940, rodata 0x30, data 0xD0, bss 0x0
.include "dll.inc"

dll_header 1, 1, 1
dll_ctor   modgfx33_ctor
dll_dtor   modgfx33_dtor
dll_export modgfx33_start  # 0
dll_header_end

dll_got
got_import mathRnd, 0x10
got_import gDLL_modgfx, 0x14
dll_gp_relocs
    .word modgfx33_start
dll_data_relocs
dll_got_end

dll_text

glabel modgfx33_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel modgfx33_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# shot of a cannon: cone of blue lightning shrinking into the muzzle; variants 1 embers, 2 flames
# export 0
glabel modgfx33_start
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
/* 004C */ bnez   $s0, .LD0
/* 0050 */ or     $v1, $t4, $zero
/* 0054 */ lw     $at, GOT_ro($gp)
/* 0058 */ lw     $a2, GOT_data($gp)
/* 005C */ mtc1   $zero, $f0
/* 0060 */ lwc1   $f2, %lo(ro_0)($at)
/* 0064 */ lw     $at, GOT_ro($gp)
/* 0068 */ addiu  $t6, $zero, 0x9
/* 006C */ addiu  $t7, $zero, 0x80
/* 0070 */ lwc1   $f4, %lo(ro_4)($at)
/* 0074 */ or     $v1, $sp, $zero
/* 0078 */ addiu  $a2, $a2, %lo(data_8C)
/* 007C */ sb     $zero, 0x66($sp)
/* 0080 */ sh     $t6, 0x64($sp)
/* 0084 */ sw     $a2, 0x60($sp)
/* 0088 */ sw     $t7, 0x50($sp)
/* 008C */ swc1   $f0, 0x54($sp)
/* 0090 */ swc1   $f0, 0x58($sp)
/* 0094 */ swc1   $f4, 0x5C($sp)
/* 0098 */ lui    $at, 0x4220
/* 009C */ mtc1   $at, $f6
/* 00A0 */ addiu  $t0, $zero, 0x2
/* 00A4 */ addiu  $t8, $zero, 0x8
/* 00A8 */ sb     $zero, 0x7E($v1)
/* 00AC */ sh     $t8, 0x7C($v1)
/* 00B0 */ sw     $a2, 0x78($v1)
/* 00B4 */ sw     $t0, 0x68($v1)
/* 00B8 */ addiu  $v1, $v1, 0x80
/* 00BC */ addiu  $t3, $zero, 0x1
/* 00C0 */ swc1   $f2, -0x14($v1)
/* 00C4 */ swc1   $f2, -0x10($v1)
/* 00C8 */ b      .L370
/* 00CC */ swc1   $f6, -0xC($v1)
.LD0:
/* 00D0 */ addiu  $t3, $zero, 0x1
/* 00D4 */ bne    $s0, $t3, .L220
/* 00D8 */ addiu  $v0, $zero, 0x50
/* 00DC */ lw     $a3, GOT_data($gp)
/* 00E0 */ mtc1   $zero, $f0
/* 00E4 */ lui    $at, 0x3F80
/* 00E8 */ mtc1   $at, $f8
/* 00EC */ addiu  $a3, $a3, %lo(data_BC)
/* 00F0 */ addiu  $t9, $zero, 0x118
/* 00F4 */ addiu  $t5, $zero, 0x69
/* 00F8 */ lui    $t6, 0x180
/* 00FC */ lw     $a2, GOT_data($gp)
/* 0100 */ sh     $v0, 0x2($a3)
/* 0104 */ sh     $t9, 0x4($a3)
/* 0108 */ sb     $zero, 0x66($sp)
/* 010C */ sh     $t5, 0x64($sp)
/* 0110 */ sw     $zero, 0x60($sp)
/* 0114 */ sw     $t6, 0x50($sp)
/* 0118 */ addiu  $v1, $sp, 0x68
/* 011C */ swc1   $f0, 0x58($sp)
/* 0120 */ swc1   $f0, 0x5C($sp)
/* 0124 */ swc1   $f8, 0x54($sp)
/* 0128 */ addiu  $t0, $zero, 0x2
/* 012C */ addiu  $t7, $zero, 0x8
/* 0130 */ addiu  $a2, $a2, %lo(data_8C)
/* 0134 */ sb     $zero, 0x16($v1)
/* 0138 */ sh     $t7, 0x14($v1)
/* 013C */ sw     $a2, 0x10($v1)
/* 0140 */ sw     $t0, 0x0($v1)
/* 0144 */ lw     $t9, GOT_mathRnd($gp)
/* 0148 */ sh     $t1, 0x46($sp)
/* 014C */ sw     $v1, 0x4C($sp)
/* 0150 */ or     $a0, $zero, $zero
/* 0154 */ jalr   $t9
/* 0158 */ addiu  $a1, $zero, 0xC
/* 015C */ lw     $gp, 0x28($sp)
/* 0160 */ mtc1   $v0, $f10
/* 0164 */ lw     $v1, 0x4C($sp)
/* 0168 */ lw     $at, GOT_ro($gp)
/* 016C */ cvt.s.w $f16, $f10
/* 0170 */ lh     $t1, 0x46($sp)
/* 0174 */ lwc1   $f18, %lo(ro_8)($at)
/* 0178 */ lui    $at, 0x4060
/* 017C */ mtc1   $at, $f4
/* 0180 */ lui    $at, 0x41A0
/* 0184 */ mul.s  $f2, $f16, $f18
/* 0188 */ mtc1   $at, $f6
/* 018C */ mtc1   $zero, $f0
/* 0190 */ lw     $a2, GOT_data($gp)
/* 0194 */ lw     $at, GOT_ro($gp)
/* 0198 */ addiu  $a0, $zero, 0x9
/* 019C */ addiu  $t8, $zero, 0x80
/* 01A0 */ add.s  $f12, $f4, $f2
/* 01A4 */ addiu  $a2, $a2, %lo(data_8C)
/* 01A8 */ sb     $zero, 0x2E($v1)
/* 01AC */ add.s  $f8, $f6, $f2
/* 01B0 */ swc1   $f12, 0x4($v1)
/* 01B4 */ swc1   $f12, 0x8($v1)
/* 01B8 */ sh     $a0, 0x2C($v1)
/* 01BC */ swc1   $f8, 0xC($v1)
/* 01C0 */ sw     $a2, 0x28($v1)
/* 01C4 */ sw     $t8, 0x18($v1)
/* 01C8 */ swc1   $f0, 0x1C($v1)
/* 01CC */ swc1   $f0, 0x20($v1)
/* 01D0 */ lwc1   $f10, %lo(ro_C)($at)
/* 01D4 */ lw     $t5, GOT_data($gp)
/* 01D8 */ lui    $at, 0x42C8
/* 01DC */ mtc1   $at, $f16
/* 01E0 */ addiu  $t2, $zero, 0x4
/* 01E4 */ addiu  $t9, $zero, 0x8
/* 01E8 */ addiu  $t5, $t5, %lo(data_A4)
/* 01EC */ addiu  $t0, $zero, 0x2
/* 01F0 */ addiu  $t3, $zero, 0x1
/* 01F4 */ addiu  $t4, $sp, 0x50
/* 01F8 */ sb     $zero, 0x46($v1)
/* 01FC */ sh     $t9, 0x44($v1)
/* 0200 */ sw     $t5, 0x40($v1)
/* 0204 */ sw     $t2, 0x30($v1)
/* 0208 */ addiu  $v1, $v1, 0x48
/* 020C */ swc1   $f0, -0x10($v1)
/* 0210 */ swc1   $f0, -0xC($v1)
/* 0214 */ swc1   $f10, -0x24($v1)
/* 0218 */ b      .L370
/* 021C */ swc1   $f16, -0x14($v1)
.L220:
/* 0220 */ addiu  $t0, $zero, 0x2
/* 0224 */ bne    $s0, $t0, .L370
/* 0228 */ nop
/* 022C */ lw     $a3, GOT_data($gp)
/* 0230 */ mtc1   $zero, $f0
/* 0234 */ lui    $at, 0x3F80
/* 0238 */ mtc1   $at, $f18
/* 023C */ addiu  $v0, $zero, 0x50
/* 0240 */ addiu  $a3, $a3, %lo(data_BC)
/* 0244 */ addiu  $t6, $zero, 0x1FC
/* 0248 */ lui    $t7, 0x180
/* 024C */ lw     $a2, GOT_data($gp)
/* 0250 */ sh     $v0, 0x2($a3)
/* 0254 */ sh     $v0, 0x4($a3)
/* 0258 */ sb     $zero, 0x66($sp)
/* 025C */ sh     $t6, 0x64($sp)
/* 0260 */ sw     $zero, 0x60($sp)
/* 0264 */ sw     $t7, 0x50($sp)
/* 0268 */ addiu  $v1, $sp, 0x68
/* 026C */ swc1   $f0, 0x58($sp)
/* 0270 */ swc1   $f0, 0x5C($sp)
/* 0274 */ swc1   $f18, 0x54($sp)
/* 0278 */ addiu  $t8, $zero, 0x8
/* 027C */ addiu  $a2, $a2, %lo(data_8C)
/* 0280 */ sb     $zero, 0x16($v1)
/* 0284 */ sh     $t8, 0x14($v1)
/* 0288 */ sw     $a2, 0x10($v1)
/* 028C */ sw     $t0, 0x0($v1)
/* 0290 */ lw     $t9, GOT_mathRnd($gp)
/* 0294 */ sh     $t1, 0x46($sp)
/* 0298 */ sw     $v1, 0x4C($sp)
/* 029C */ or     $a0, $zero, $zero
/* 02A0 */ jalr   $t9
/* 02A4 */ addiu  $a1, $zero, 0xC
/* 02A8 */ lw     $gp, 0x28($sp)
/* 02AC */ mtc1   $v0, $f4
/* 02B0 */ lw     $v1, 0x4C($sp)
/* 02B4 */ lw     $at, GOT_ro($gp)
/* 02B8 */ cvt.s.w $f6, $f4
/* 02BC */ lh     $t1, 0x46($sp)
/* 02C0 */ lwc1   $f8, %lo(ro_10)($at)
/* 02C4 */ lw     $at, GOT_ro($gp)
/* 02C8 */ addiu  $t9, $zero, 0x8C
/* 02CC */ lui    $t5, 0x2000
/* 02D0 */ mul.s  $f2, $f6, $f8
/* 02D4 */ lwc1   $f10, %lo(ro_14)($at)
/* 02D8 */ lui    $at, 0x4140
/* 02DC */ mtc1   $at, $f16
/* 02E0 */ lw     $at, GOT_ro($gp)
/* 02E4 */ sb     $zero, 0x2E($v1)
/* 02E8 */ sh     $t9, 0x2C($v1)
/* 02EC */ add.s  $f12, $f10, $f2
/* 02F0 */ sw     $zero, 0x28($v1)
/* 02F4 */ sw     $t5, 0x18($v1)
/* 02F8 */ add.s  $f18, $f16, $f2
/* 02FC */ swc1   $f12, 0x4($v1)
/* 0300 */ swc1   $f12, 0x8($v1)
/* 0304 */ mtc1   $zero, $f0
/* 0308 */ swc1   $f18, 0xC($v1)
/* 030C */ lwc1   $f4, %lo(ro_18)($at)
/* 0310 */ lui    $at, 0x42C0
/* 0314 */ mtc1   $at, $f6
/* 0318 */ lui    $at, 0x42C2
/* 031C */ mtc1   $at, $f8
/* 0320 */ lw     $a2, GOT_data($gp)
/* 0324 */ lw     $at, GOT_ro($gp)
/* 0328 */ addiu  $a0, $zero, 0x9
/* 032C */ addiu  $t6, $zero, 0x80
/* 0330 */ addiu  $a2, $a2, %lo(data_8C)
/* 0334 */ sb     $zero, 0x46($v1)
/* 0338 */ sh     $a0, 0x44($v1)
/* 033C */ sw     $a2, 0x40($v1)
/* 0340 */ sw     $t6, 0x30($v1)
/* 0344 */ swc1   $f0, 0x34($v1)
/* 0348 */ swc1   $f0, 0x38($v1)
/* 034C */ swc1   $f4, 0x1C($v1)
/* 0350 */ swc1   $f6, 0x20($v1)
/* 0354 */ swc1   $f8, 0x24($v1)
/* 0358 */ lwc1   $f10, %lo(ro_1C)($at)
/* 035C */ addiu  $t0, $zero, 0x2
/* 0360 */ addiu  $t3, $zero, 0x1
/* 0364 */ addiu  $t4, $sp, 0x50
/* 0368 */ addiu  $v1, $v1, 0x48
/* 036C */ swc1   $f10, -0xC($v1)
.L370:
/* 0370 */ lw     $a2, GOT_data($gp)
/* 0374 */ lw     $a3, GOT_data($gp)
/* 0378 */ mtc1   $zero, $f0
/* 037C */ addiu  $a0, $zero, 0x9
/* 0380 */ addiu  $t2, $zero, 0x4
/* 0384 */ addiu  $a2, $a2, %lo(data_8C)
/* 0388 */ bnez   $s0, .L3E4
/* 038C */ addiu  $a3, $a3, %lo(data_BC)
/* 0390 */ lui    $at, 0x3F00
/* 0394 */ mtc1   $at, $f2
/* 0398 */ addiu  $v0, $zero, 0x1
/* 039C */ addiu  $t7, $zero, 0x4000
/* 03A0 */ addiu  $t8, $zero, 0x8
/* 03A4 */ sb     $v0, 0x16($v1)
/* 03A8 */ sh     $a0, 0x14($v1)
/* 03AC */ sw     $a2, 0x10($v1)
/* 03B0 */ sw     $t7, 0x0($v1)
/* 03B4 */ swc1   $f0, 0x4($v1)
/* 03B8 */ swc1   $f0, 0x8($v1)
/* 03BC */ swc1   $f0, 0xC($v1)
/* 03C0 */ sb     $v0, 0x2E($v1)
/* 03C4 */ sh     $t8, 0x2C($v1)
/* 03C8 */ sw     $a2, 0x28($v1)
/* 03CC */ sw     $t0, 0x18($v1)
/* 03D0 */ addiu  $v1, $v1, 0x30
/* 03D4 */ swc1   $f2, -0x14($v1)
/* 03D8 */ swc1   $f2, -0x10($v1)
/* 03DC */ b      .L4D8
/* 03E0 */ swc1   $f2, -0xC($v1)
.L3E4:
/* 03E4 */ bne    $s0, $t3, .L480
/* 03E8 */ addiu  $v0, $zero, 0x1
/* 03EC */ lui    $at, 0xC000
/* 03F0 */ mtc1   $at, $f16
/* 03F4 */ lui    $at, 0x4140
/* 03F8 */ mtc1   $at, $f18
/* 03FC */ lui    $at, 0x3F80
/* 0400 */ lw     $t7, GOT_data($gp)
/* 0404 */ mtc1   $at, $f4
/* 0408 */ mtc1   $at, $f6
/* 040C */ lui    $at, 0x4000
/* 0410 */ mtc1   $at, $f8
/* 0414 */ addiu  $t9, $zero, 0x4000
/* 0418 */ addiu  $t5, $zero, 0x8F
/* 041C */ lui    $t6, 0x180
/* 0420 */ addiu  $t7, $t7, %lo(data_B4)
/* 0424 */ sb     $v0, 0x16($v1)
/* 0428 */ sh     $a0, 0x14($v1)
/* 042C */ sw     $a2, 0x10($v1)
/* 0430 */ sw     $t9, 0x0($v1)
/* 0434 */ swc1   $f0, 0x4($v1)
/* 0438 */ swc1   $f0, 0xC($v1)
/* 043C */ sb     $v0, 0x2E($v1)
/* 0440 */ sh     $t5, 0x2C($v1)
/* 0444 */ sw     $zero, 0x28($v1)
/* 0448 */ sw     $t6, 0x18($v1)
/* 044C */ swc1   $f0, 0x20($v1)
/* 0450 */ swc1   $f0, 0x24($v1)
/* 0454 */ sb     $zero, 0x46($v1)
/* 0458 */ sh     $t2, 0x44($v1)
/* 045C */ sw     $t7, 0x40($v1)
/* 0460 */ sw     $t0, 0x30($v1)
/* 0464 */ addiu  $v1, $v1, 0x48
/* 0468 */ swc1   $f16, -0x40($v1)
/* 046C */ swc1   $f18, -0x2C($v1)
/* 0470 */ swc1   $f4, -0x14($v1)
/* 0474 */ swc1   $f6, -0x10($v1)
/* 0478 */ b      .L4D8
/* 047C */ swc1   $f8, -0xC($v1)
.L480:
/* 0480 */ bne    $s0, $t0, .L4D8
/* 0484 */ addiu  $v0, $zero, 0x1
/* 0488 */ lui    $at, 0x4000
/* 048C */ mtc1   $at, $f10
/* 0490 */ addiu  $t8, $zero, 0x4000
/* 0494 */ addiu  $t9, $zero, 0x1FD
/* 0498 */ lui    $t5, 0x180
/* 049C */ sb     $v0, 0x16($v1)
/* 04A0 */ sh     $a0, 0x14($v1)
/* 04A4 */ sw     $a2, 0x10($v1)
/* 04A8 */ sw     $t8, 0x0($v1)
/* 04AC */ swc1   $f0, 0x4($v1)
/* 04B0 */ swc1   $f0, 0x8($v1)
/* 04B4 */ swc1   $f0, 0xC($v1)
/* 04B8 */ sb     $v0, 0x2E($v1)
/* 04BC */ sh     $t9, 0x2C($v1)
/* 04C0 */ sw     $zero, 0x28($v1)
/* 04C4 */ sw     $t5, 0x18($v1)
/* 04C8 */ swc1   $f0, 0x20($v1)
/* 04CC */ swc1   $f0, 0x24($v1)
/* 04D0 */ addiu  $v1, $v1, 0x30
/* 04D4 */ swc1   $f10, -0x14($v1)
.L4D8:
/* 04D8 */ bnez   $s0, .L510
/* 04DC */ addiu  $v0, $zero, 0x1
/* 04E0 */ lui    $at, 0x43C8
/* 04E4 */ mtc1   $at, $f16
/* 04E8 */ addiu  $a1, $zero, 0x100
/* 04EC */ sb     $v0, 0x16($v1)
/* 04F0 */ sh     $a0, 0x14($v1)
/* 04F4 */ sw     $a2, 0x10($v1)
/* 04F8 */ sw     $a1, 0x0($v1)
/* 04FC */ swc1   $f0, 0x8($v1)
/* 0500 */ swc1   $f0, 0xC($v1)
/* 0504 */ addiu  $v1, $v1, 0x18
/* 0508 */ b      .L574
/* 050C */ swc1   $f16, -0x14($v1)
.L510:
/* 0510 */ bne    $s0, $t3, .L544
/* 0514 */ addiu  $a1, $zero, 0x100
/* 0518 */ lui    $at, 0x4448
/* 051C */ mtc1   $at, $f2
/* 0520 */ sb     $v0, 0x16($v1)
/* 0524 */ sh     $a0, 0x14($v1)
/* 0528 */ sw     $a2, 0x10($v1)
/* 052C */ sw     $a1, 0x0($v1)
/* 0530 */ swc1   $f0, 0x8($v1)
/* 0534 */ swc1   $f0, 0xC($v1)
/* 0538 */ addiu  $v1, $v1, 0x18
/* 053C */ b      .L574
/* 0540 */ swc1   $f2, -0x14($v1)
.L544:
/* 0544 */ bne    $s0, $t0, .L574
/* 0548 */ addiu  $a1, $zero, 0x100
/* 054C */ lui    $at, 0x4448
/* 0550 */ mtc1   $at, $f2
/* 0554 */ sb     $v0, 0x16($v1)
/* 0558 */ sh     $a0, 0x14($v1)
/* 055C */ sw     $a2, 0x10($v1)
/* 0560 */ sw     $a1, 0x0($v1)
/* 0564 */ swc1   $f0, 0x8($v1)
/* 0568 */ swc1   $f0, 0xC($v1)
/* 056C */ addiu  $v1, $v1, 0x18
/* 0570 */ swc1   $f2, -0x14($v1)
.L574:
/* 0574 */ lui    $at, 0x4448
/* 0578 */ mtc1   $at, $f2
/* 057C */ bnez   $s0, .L5D0
/* 0580 */ addiu  $a1, $zero, 0x100
/* 0584 */ lui    $at, 0x43C8
/* 0588 */ mtc1   $at, $f18
/* 058C */ addiu  $v0, $zero, 0x2
/* 0590 */ sb     $v0, 0x16($v1)
/* 0594 */ sh     $a0, 0x14($v1)
/* 0598 */ sw     $a2, 0x10($v1)
/* 059C */ sw     $a1, 0x0($v1)
/* 05A0 */ swc1   $f0, 0x8($v1)
/* 05A4 */ swc1   $f0, 0xC($v1)
/* 05A8 */ sb     $v0, 0x2E($v1)
/* 05AC */ sh     $a0, 0x2C($v1)
/* 05B0 */ sw     $a2, 0x28($v1)
/* 05B4 */ sw     $t2, 0x18($v1)
/* 05B8 */ swc1   $f0, 0x1C($v1)
/* 05BC */ swc1   $f0, 0x20($v1)
/* 05C0 */ swc1   $f0, 0x24($v1)
/* 05C4 */ addiu  $v1, $v1, 0x30
/* 05C8 */ b      .L640
/* 05CC */ swc1   $f18, -0x2C($v1)
.L5D0:
/* 05D0 */ bne    $s0, $t3, .L5FC
/* 05D4 */ addiu  $v0, $zero, 0x2
/* 05D8 */ sb     $v0, 0x16($v1)
/* 05DC */ sh     $a0, 0x14($v1)
/* 05E0 */ sw     $a2, 0x10($v1)
/* 05E4 */ sw     $a1, 0x0($v1)
/* 05E8 */ swc1   $f2, 0x4($v1)
/* 05EC */ swc1   $f0, 0x8($v1)
/* 05F0 */ swc1   $f0, 0xC($v1)
/* 05F4 */ b      .L640
/* 05F8 */ addiu  $v1, $v1, 0x18
.L5FC:
/* 05FC */ bne    $s0, $t0, .L640
/* 0600 */ addiu  $v0, $zero, 0x2
/* 0604 */ sb     $v0, 0x16($v1)
/* 0608 */ sh     $a0, 0x14($v1)
/* 060C */ sw     $a2, 0x10($v1)
/* 0610 */ sw     $a1, 0x0($v1)
/* 0614 */ swc1   $f2, 0x4($v1)
/* 0618 */ swc1   $f0, 0x8($v1)
/* 061C */ swc1   $f0, 0xC($v1)
/* 0620 */ sb     $v0, 0x2E($v1)
/* 0624 */ sh     $a0, 0x2C($v1)
/* 0628 */ sw     $a2, 0x28($v1)
/* 062C */ sw     $t2, 0x18($v1)
/* 0630 */ swc1   $f0, 0x1C($v1)
/* 0634 */ swc1   $f0, 0x20($v1)
/* 0638 */ swc1   $f0, 0x24($v1)
/* 063C */ addiu  $v1, $v1, 0x30
.L640:
/* 0640 */ bne    $s0, $t0, .L688
/* 0644 */ addiu  $t9, $zero, 0x9
/* 0648 */ lw     $at, GOT_ro($gp)
/* 064C */ addiu  $t6, $zero, 0x3
/* 0650 */ lui    $t7, 0x2000
/* 0654 */ sb     $t6, 0x16($v1)
/* 0658 */ sh     $zero, 0x14($v1)
/* 065C */ sw     $zero, 0x10($v1)
/* 0660 */ sw     $t7, 0x0($v1)
/* 0664 */ lwc1   $f4, %lo(ro_20)($at)
/* 0668 */ lui    $at, 0x42C0
/* 066C */ mtc1   $at, $f6
/* 0670 */ lui    $at, 0x42C2
/* 0674 */ mtc1   $at, $f8
/* 0678 */ addiu  $v1, $v1, 0x18
/* 067C */ swc1   $f4, -0x14($v1)
/* 0680 */ swc1   $f6, -0x10($v1)
/* 0684 */ swc1   $f8, -0xC($v1)
.L688:
/* 0688 */ lw     $t8, 0x3B0($sp)
/* 068C */ sh     $s0, 0x394($sp)
/* 0690 */ bnez   $s0, .L6A8
/* 0694 */ sw     $t8, 0x354($sp)
/* 0698 */ swc1   $f0, 0x37C($sp)
/* 069C */ swc1   $f0, 0x380($sp)
/* 06A0 */ b      .L6B4
/* 06A4 */ swc1   $f0, 0x384($sp)
.L6A8:
/* 06A8 */ swc1   $f0, 0x37C($sp)
/* 06AC */ swc1   $f0, 0x380($sp)
/* 06B0 */ swc1   $f0, 0x384($sp)
.L6B4:
/* 06B4 */ lui    $at, 0x3F80
/* 06B8 */ mtc1   $at, $f10
/* 06BC */ subu   $t5, $v1, $t4
/* 06C0 */ addiu  $at, $zero, 0x18
/* 06C4 */ div    $zero, $t5, $at
/* 06C8 */ sb     $t9, 0x3A9($sp)
/* 06CC */ lw     $t9, GOT_data($gp)
/* 06D0 */ lw     $t7, GOT_data($gp)
/* 06D4 */ lw     $t8, GOT_data($gp)
/* 06D8 */ addiu  $a1, $zero, 0x3
/* 06DC */ lh     $t9, %lo(data_C0)($t9)
/* 06E0 */ lh     $t7, %lo(data_BC)($t7)
/* 06E4 */ lh     $t8, %lo(data_BC+2)($t8)
/* 06E8 */ sll    $a0, $a1, 1
/* 06EC */ addu   $v1, $a3, $a0
/* 06F0 */ mflo   $t6
/* 06F4 */ sb     $t6, 0x3AD($sp)
/* 06F8 */ addiu  $t5, $sp, 0x350
/* 06FC */ sh     $t9, 0x39A($sp)
/* 0700 */ sh     $t7, 0x396($sp)
/* 0704 */ sh     $t8, 0x398($sp)
/* 0708 */ swc1   $f0, 0x370($sp)
/* 070C */ swc1   $f0, 0x374($sp)
/* 0710 */ swc1   $f0, 0x378($sp)
/* 0714 */ sw     $t3, 0x390($sp)
/* 0718 */ sw     $zero, 0x38C($sp)
/* 071C */ sb     $zero, 0x3AA($sp)
/* 0720 */ sb     $zero, 0x3AB($sp)
/* 0724 */ addu   $v0, $a0, $t5
/* 0728 */ swc1   $f10, 0x388($sp)
/* 072C */ lh     $t8, 0x4($v1)
/* 0730 */ lh     $t7, 0x2($v1)
/* 0734 */ lh     $t9, 0x6($v1)
/* 0738 */ lh     $t6, 0x0($v1)
/* 073C */ sh     $t8, 0x4A($v0)
/* 0740 */ sh     $t7, 0x48($v0)
/* 0744 */ sh     $t9, 0x4C($v0)
/* 0748 */ sh     $t6, 0x46($v0)
/* 074C */ lw     $v0, 0x3BC($sp)
/* 0750 */ lui    $at, 0x400
/* 0754 */ sw     $t4, 0x350($sp)
/* 0758 */ or     $t5, $v0, $at
/* 075C */ andi   $t6, $t5, 0x1
/* 0760 */ beqz   $t6, .L7DC
/* 0764 */ sw     $t5, 0x3A4($sp)
/* 0768 */ lw     $t7, 0x354($sp)
/* 076C */ lwc1   $f16, 0x37C($sp)
/* 0770 */ lw     $t8, 0x3B8($sp)
/* 0774 */ beql   $t7, $zero, .L7B0
/* 0778 */ lwc1   $f6, 0x37C($sp)
/* 077C */ lwc1   $f18, 0x18($t7)
/* 0780 */ lwc1   $f6, 0x380($sp)
/* 0784 */ add.s  $f4, $f16, $f18
/* 0788 */ lwc1   $f16, 0x384($sp)
/* 078C */ swc1   $f4, 0x37C($sp)
/* 0790 */ lwc1   $f8, 0x1C($t7)
/* 0794 */ add.s  $f10, $f6, $f8
/* 0798 */ swc1   $f10, 0x380($sp)
/* 079C */ lwc1   $f18, 0x20($t7)
/* 07A0 */ add.s  $f4, $f16, $f18
/* 07A4 */ b      .L7DC
/* 07A8 */ swc1   $f4, 0x384($sp)
/* 07AC */ lwc1   $f6, 0x37C($sp)
.L7B0:
/* 07B0 */ lwc1   $f8, 0xC($t8)
/* 07B4 */ lwc1   $f16, 0x380($sp)
/* 07B8 */ add.s  $f10, $f6, $f8
/* 07BC */ lwc1   $f6, 0x384($sp)
/* 07C0 */ swc1   $f10, 0x37C($sp)
/* 07C4 */ lwc1   $f18, 0x10($t8)
/* 07C8 */ add.s  $f4, $f16, $f18
/* 07CC */ swc1   $f4, 0x380($sp)
/* 07D0 */ lwc1   $f8, 0x14($t8)
/* 07D4 */ add.s  $f10, $f6, $f8
/* 07D8 */ swc1   $f10, 0x384($sp)
.L7DC:
/* 07DC */ bnez   $s0, .L844
/* 07E0 */ nop
/* 07E4 */ lw     $t7, GOT_gDLL_modgfx($gp)
/* 07E8 */ lw     $t5, GOT_data($gp)
/* 07EC */ addiu  $t9, $zero, 0x8
/* 07F0 */ lw     $t7, 0x0($t7)
/* 07F4 */ addiu  $t6, $zero, 0x156
/* 07F8 */ addiu  $t5, $t5, %lo(data_5C)
/* 07FC */ sb     $zero, 0x3A8($sp)
/* 0800 */ sw     $t5, 0x14($sp)
/* 0804 */ sw     $t6, 0x18($sp)
/* 0808 */ sw     $t9, 0x10($sp)
/* 080C */ sw     $zero, 0x1C($sp)
/* 0810 */ lw     $t8, 0x0($t7)
/* 0814 */ lw     $a3, GOT_data($gp)
/* 0818 */ addiu  $a0, $sp, 0x350
/* 081C */ lw     $t9, 0x8($t8)  # gDLL_modgfx[1]
/* 0820 */ or     $a1, $zero, $zero
/* 0824 */ addiu  $a2, $zero, 0x9
/* 0828 */ jalr   $t9
/* 082C */ addiu  $a3, $a3, %lo(data_0)
/* 0830 */ sll    $t1, $v0, 16
/* 0834 */ sra    $t5, $t1, 16
/* 0838 */ or     $t1, $t5, $zero
/* 083C */ b      .L920
/* 0840 */ lw     $gp, 0x28($sp)
.L844:
/* 0844 */ bne    $s0, $t3, .L8B4
/* 0848 */ addiu  $t8, $zero, 0x8
/* 084C */ lw     $t6, 0x3A4($sp)
/* 0850 */ lw     $t9, GOT_data($gp)
/* 0854 */ addiu  $t5, $zero, 0x89
/* 0858 */ ori    $t7, $t6, 0x4
/* 085C */ lw     $t6, GOT_gDLL_modgfx($gp)
/* 0860 */ addiu  $t9, $t9, %lo(data_5C)
/* 0864 */ sb     $zero, 0x3A8($sp)
/* 0868 */ lw     $t6, 0x0($t6)
/* 086C */ sw     $t7, 0x3A4($sp)
/* 0870 */ sw     $t9, 0x14($sp)
/* 0874 */ sw     $t5, 0x18($sp)
/* 0878 */ sw     $t8, 0x10($sp)
/* 087C */ sw     $zero, 0x1C($sp)
/* 0880 */ lw     $t7, 0x0($t6)
/* 0884 */ lw     $a3, GOT_data($gp)
/* 0888 */ addiu  $a0, $sp, 0x350
/* 088C */ lw     $t9, 0x8($t7)  # gDLL_modgfx[1]
/* 0890 */ or     $a1, $zero, $zero
/* 0894 */ addiu  $a2, $zero, 0x9
/* 0898 */ jalr   $t9
/* 089C */ addiu  $a3, $a3, %lo(data_0)
/* 08A0 */ sll    $t1, $v0, 16
/* 08A4 */ sra    $t8, $t1, 16
/* 08A8 */ or     $t1, $t8, $zero
/* 08AC */ b      .L920
/* 08B0 */ lw     $gp, 0x28($sp)
.L8B4:
/* 08B4 */ bne    $s0, $t0, .L920
/* 08B8 */ addiu  $t7, $zero, 0x8
/* 08BC */ lw     $t5, 0x3A4($sp)
/* 08C0 */ lw     $t9, GOT_data($gp)
/* 08C4 */ addiu  $t8, $zero, 0x23B
/* 08C8 */ ori    $t6, $t5, 0x4
/* 08CC */ lw     $t5, GOT_gDLL_modgfx($gp)
/* 08D0 */ addiu  $t9, $t9, %lo(data_5C)
/* 08D4 */ sb     $zero, 0x3A8($sp)
/* 08D8 */ lw     $t5, 0x0($t5)
/* 08DC */ sw     $t6, 0x3A4($sp)
/* 08E0 */ sw     $t9, 0x14($sp)
/* 08E4 */ sw     $t8, 0x18($sp)
/* 08E8 */ sw     $t7, 0x10($sp)
/* 08EC */ sw     $zero, 0x1C($sp)
/* 08F0 */ lw     $t6, 0x0($t5)
/* 08F4 */ lw     $a3, GOT_data($gp)
/* 08F8 */ addiu  $a0, $sp, 0x350
/* 08FC */ lw     $t9, 0x8($t6)  # gDLL_modgfx[1]
/* 0900 */ or     $a1, $zero, $zero
/* 0904 */ addiu  $a2, $zero, 0x9
/* 0908 */ jalr   $t9
/* 090C */ addiu  $a3, $a3, %lo(data_0)
/* 0910 */ sll    $t1, $v0, 16
/* 0914 */ sra    $t7, $t1, 16
/* 0918 */ or     $t1, $t7, $zero
/* 091C */ lw     $gp, 0x28($sp)
.L920:
/* 0920 */ or     $v0, $t1, $zero
/* 0924 */ lw     $ra, 0x2C($sp)
/* 0928 */ lw     $s0, 0x24($sp)
/* 092C */ addiu  $sp, $sp, 0x3B0
/* 0930 */ jr     $ra
/* 0934 */ nop
/* 0938 */ nop
/* 093C */ nop

dll_rodata
ro_0:
    .word 0x40A66666  # 5.2f
ro_4:
    .word 0x467FFC00  # 16383f
ro_8:
    .word 0x3D4CCCCD  # 0.05f
ro_C:
    .word 0x46FF4800  # 32676f
ro_10:
    .word 0x3D4CCCCD  # 0.05f
ro_14:
    .word 0x3F99999A  # 1.2f
ro_18:
    .word 0x4479C000  # 999f
ro_1C:
    .word 0x46FF4800  # 32676f
ro_20:
    .word 0x4479C000  # 999f
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000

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
data_A4:
    .word 0x00000001
    .word 0x00020003
    .word 0x00040005
    .word 0x00060007
data_B4:
    .word 0x00000002
    .word 0x00040006
data_BC:
    .word 0x00000032
data_C0:
    .word 0x001E0001
    .word 0x00010000
    .word 0x00000000
    .word 0x00000000
