# DLL 192 (id 0x2006): projgfx06 (effect script for projgfx (DLL 15))
# text 0x650, rodata 0x10, data 0x10, bss 0x0
.include "dll.inc"

dll_header 1, 1, 1
dll_ctor   projgfx06_ctor
dll_dtor   projgfx06_dtor
dll_export projgfx06_createCloudBolt  # 0
dll_header_end

dll_got
got_import mathRnd, 0x10
got_import gDLL_projgfx, 0x14
dll_gp_relocs
    .word projgfx06_createCloudBolt
dll_data_relocs
dll_got_end

dll_text

glabel projgfx06_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel projgfx06_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# lightning of newclouds: type 1 from 390 units down, type 2 a branch from the same start, type 0 from 100 down
# export 0
glabel projgfx06_createCloudBolt
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x1B8
/* 0028 */ sw     $s2, 0x1C($sp)
/* 002C */ sw     $s0, 0x14($sp)
/* 0030 */ or     $s0, $a2, $zero
/* 0034 */ or     $s2, $a0, $zero
/* 0038 */ sw     $ra, 0x24($sp)
/* 003C */ sw     $gp, 0x20($sp)
/* 0040 */ sw     $s1, 0x18($sp)
/* 0044 */ sw     $a1, 0x1BC($sp)
/* 0048 */ lw     $t8, 0x1BC($sp)
/* 004C */ ori    $t6, $a3, 0x40
/* 0050 */ addiu  $t7, $zero, 0x1
/* 0054 */ addiu  $at, $zero, 0x1
/* 0058 */ addiu  $s1, $zero, 0x14
/* 005C */ sw     $t6, 0x84($sp)
/* 0060 */ bne    $t8, $at, .L124
/* 0064 */ sw     $t7, 0x88($sp)
/* 0068 */ lw     $t9, GOT_mathRnd($gp)
/* 006C */ addiu  $a0, $zero, -0x28
/* 0070 */ addiu  $a1, $zero, 0x28
/* 0074 */ jalr   $t9
/* 0078 */ nop
/* 007C */ mtc1   $v0, $f4
/* 0080 */ lw     $gp, 0x20($sp)
/* 0084 */ lwc1   $f8, 0xC($s0)
/* 0088 */ cvt.s.w $f6, $f4
/* 008C */ lw     $t9, GOT_mathRnd($gp)
/* 0090 */ lui    $at, 0x43C3
/* 0094 */ mtc1   $at, $f4
/* 0098 */ addiu  $a0, $zero, -0x28
/* 009C */ addiu  $a1, $zero, 0x28
/* 00A0 */ add.s  $f10, $f6, $f8
/* 00A4 */ swc1   $f4, 0xD4($sp)
/* 00A8 */ jalr   $t9
/* 00AC */ swc1   $f10, 0xBC($sp)
/* 00B0 */ mtc1   $v0, $f6
/* 00B4 */ lwc1   $f10, 0x14($s0)
/* 00B8 */ lw     $gp, 0x20($sp)
/* 00BC */ cvt.s.w $f8, $f6
/* 00C0 */ lwc1   $f6, 0xBC($sp)
/* 00C4 */ lw     $at, GOT_data($gp)
/* 00C8 */ sw     $s2, 0x3C($sp)
/* 00CC */ add.s  $f4, $f8, $f10
/* 00D0 */ lwc1   $f10, 0xD4($sp)
/* 00D4 */ trunc.w.s $f8, $f6
/* 00D8 */ swc1   $f4, 0xEC($sp)
/* 00DC */ trunc.w.s $f6, $f10
/* 00E0 */ mfc1   $t0, $f8
/* 00E4 */ trunc.w.s $f8, $f4
/* 00E8 */ sw     $t0, %lo(data_0)($at)
/* 00EC */ mfc1   $t2, $f6
/* 00F0 */ lw     $at, GOT_data($gp)
/* 00F4 */ mfc1   $t4, $f8
/* 00F8 */ sw     $t2, %lo(data_4)($at)
/* 00FC */ lw     $at, GOT_data($gp)
/* 0100 */ sw     $t4, %lo(data_8)($at)
/* 0104 */ lui    $at, 0x42C8
/* 0108 */ lwc1   $f10, 0xC($s0)
/* 010C */ mtc1   $at, $f6
/* 0110 */ swc1   $f10, 0xC8($sp)
/* 0114 */ swc1   $f6, 0xE0($sp)
/* 0118 */ lwc1   $f4, 0x14($s0)
/* 011C */ b      .L2C4
/* 0120 */ swc1   $f4, 0xF8($sp)
.L124:
/* 0124 */ lw     $t5, 0x1BC($sp)
/* 0128 */ addiu  $a0, $zero, -0x14
/* 012C */ lw     $t6, 0x1BC($sp)
/* 0130 */ bnez   $t5, .L1D8
/* 0134 */ addiu  $at, $zero, 0x2
/* 0138 */ lui    $at, 0x42C8
/* 013C */ lwc1   $f8, 0xC($s0)
/* 0140 */ mtc1   $at, $f10
/* 0144 */ lw     $t9, GOT_mathRnd($gp)
/* 0148 */ swc1   $f8, 0xBC($sp)
/* 014C */ swc1   $f10, 0xD4($sp)
/* 0150 */ lwc1   $f6, 0x14($s0)
/* 0154 */ addiu  $a1, $zero, 0x14
/* 0158 */ jalr   $t9
/* 015C */ swc1   $f6, 0xEC($sp)
/* 0160 */ mtc1   $v0, $f4
/* 0164 */ lw     $gp, 0x20($sp)
/* 0168 */ lwc1   $f10, 0xC($s0)
/* 016C */ cvt.s.w $f8, $f4
/* 0170 */ lw     $t9, GOT_mathRnd($gp)
/* 0174 */ addiu  $a0, $zero, -0xA
/* 0178 */ addiu  $a1, $zero, 0xA
/* 017C */ add.s  $f6, $f8, $f10
/* 0180 */ jalr   $t9
/* 0184 */ swc1   $f6, 0xC8($sp)
/* 0188 */ mtc1   $v0, $f4
/* 018C */ lui    $at, 0x41A0
/* 0190 */ mtc1   $at, $f10
/* 0194 */ cvt.s.w $f8, $f4
/* 0198 */ lw     $gp, 0x20($sp)
/* 019C */ addiu  $a0, $zero, -0x14
/* 01A0 */ addiu  $a1, $zero, 0x14
/* 01A4 */ lw     $t9, GOT_mathRnd($gp)
/* 01A8 */ add.s  $f6, $f8, $f10
/* 01AC */ jalr   $t9
/* 01B0 */ swc1   $f6, 0xE0($sp)
/* 01B4 */ mtc1   $v0, $f4
/* 01B8 */ lwc1   $f10, 0x14($s0)
/* 01BC */ lw     $gp, 0x20($sp)
/* 01C0 */ cvt.s.w $f8, $f4
/* 01C4 */ addiu  $s1, $zero, 0x6
/* 01C8 */ sw     $s2, 0x3C($sp)
/* 01CC */ add.s  $f6, $f8, $f10
/* 01D0 */ b      .L2C4
/* 01D4 */ swc1   $f6, 0xF8($sp)
.L1D8:
/* 01D8 */ bne    $t6, $at, .L2C4
/* 01DC */ nop
/* 01E0 */ lw     $s0, GOT_data($gp)
/* 01E4 */ lw     $t8, GOT_data($gp)
/* 01E8 */ lw     $t9, GOT_data($gp)
/* 01EC */ addiu  $s0, $s0, %lo(data_0)
/* 01F0 */ lw     $t7, 0x0($s0)
/* 01F4 */ lw     $t8, %lo(data_4)($t8)
/* 01F8 */ lw     $t9, %lo(data_8)($t9)
/* 01FC */ mtc1   $t7, $f4
/* 0200 */ mtc1   $t8, $f8
/* 0204 */ mtc1   $t9, $f10
/* 0208 */ cvt.s.w $f12, $f4
/* 020C */ lw     $t9, GOT_mathRnd($gp)
/* 0210 */ addiu  $a0, $zero, -0x14A
/* 0214 */ addiu  $a1, $zero, 0x14A
/* 0218 */ cvt.s.w $f14, $f8
/* 021C */ swc1   $f12, 0xBC($sp)
/* 0220 */ cvt.s.w $f2, $f10
/* 0224 */ swc1   $f14, 0xD4($sp)
/* 0228 */ jalr   $t9
/* 022C */ swc1   $f2, 0xEC($sp)
/* 0230 */ lw     $t0, 0x0($s0)
/* 0234 */ mtc1   $v0, $f6
/* 0238 */ lw     $gp, 0x20($sp)
/* 023C */ mtc1   $t0, $f8
/* 0240 */ cvt.s.w $f4, $f6
/* 0244 */ lw     $t9, GOT_mathRnd($gp)
/* 0248 */ addiu  $a0, $zero, -0x14A
/* 024C */ addiu  $a1, $zero, -0x64
/* 0250 */ cvt.s.w $f10, $f8
/* 0254 */ add.s  $f6, $f4, $f10
/* 0258 */ jalr   $t9
/* 025C */ swc1   $f6, 0xC8($sp)
/* 0260 */ lw     $gp, 0x20($sp)
/* 0264 */ mtc1   $v0, $f8
/* 0268 */ addiu  $a0, $zero, -0x14A
/* 026C */ lw     $t1, GOT_data($gp)
/* 0270 */ cvt.s.w $f4, $f8
/* 0274 */ lw     $t9, GOT_mathRnd($gp)
/* 0278 */ lw     $t1, %lo(data_4)($t1)
/* 027C */ addiu  $a1, $zero, 0x14A
/* 0280 */ mtc1   $t1, $f10
/* 0284 */ nop
/* 0288 */ cvt.s.w $f6, $f10
/* 028C */ add.s  $f8, $f4, $f6
/* 0290 */ jalr   $t9
/* 0294 */ swc1   $f8, 0xE0($sp)
/* 0298 */ lw     $gp, 0x20($sp)
/* 029C */ mtc1   $v0, $f10
/* 02A0 */ sw     $s2, 0x3C($sp)
/* 02A4 */ lw     $t2, GOT_data($gp)
/* 02A8 */ cvt.s.w $f4, $f10
/* 02AC */ lw     $t2, %lo(data_8)($t2)
/* 02B0 */ mtc1   $t2, $f6
/* 02B4 */ nop
/* 02B8 */ cvt.s.w $f8, $f6
/* 02BC */ add.s  $f16, $f4, $f8
/* 02C0 */ swc1   $f16, 0xF8($sp)
.L2C4:
/* 02C4 */ lw     $t9, GOT_mathRnd($gp)
/* 02C8 */ negu   $s0, $s1
/* 02CC */ or     $a0, $s0, $zero
/* 02D0 */ jalr   $t9
/* 02D4 */ or     $a1, $s1, $zero
/* 02D8 */ lw     $gp, 0x20($sp)
/* 02DC */ lwc1   $f12, 0xBC($sp)
/* 02E0 */ lwc1   $f10, 0xC8($sp)
/* 02E4 */ mtc1   $v0, $f8
/* 02E8 */ lw     $at, GOT_ro($gp)
/* 02EC */ sub.s  $f6, $f10, $f12
/* 02F0 */ lwc1   $f14, 0xD4($sp)
/* 02F4 */ lwc1   $f2, %lo(ro_0)($at)
/* 02F8 */ cvt.s.w $f10, $f8
/* 02FC */ lw     $t9, GOT_mathRnd($gp)
/* 0300 */ mul.s  $f4, $f6, $f2
/* 0304 */ or     $a0, $s0, $zero
/* 0308 */ or     $a1, $s1, $zero
/* 030C */ add.s  $f6, $f10, $f12
/* 0310 */ mtc1   $s1, $f10
/* 0314 */ add.s  $f8, $f4, $f6
/* 0318 */ lwc1   $f4, 0xE0($sp)
/* 031C */ cvt.s.w $f0, $f10
/* 0320 */ swc1   $f8, 0xC0($sp)
/* 0324 */ sub.s  $f6, $f4, $f14
/* 0328 */ swc1   $f0, 0x2C($sp)
/* 032C */ add.s  $f10, $f0, $f14
/* 0330 */ mul.s  $f8, $f6, $f2
/* 0334 */ add.s  $f4, $f8, $f10
/* 0338 */ jalr   $t9
/* 033C */ swc1   $f4, 0xD8($sp)
/* 0340 */ lw     $gp, 0x20($sp)
/* 0344 */ lui    $at, 0xBF80
/* 0348 */ mtc1   $at, $f0
/* 034C */ lwc1   $f2, 0xEC($sp)
/* 0350 */ lwc1   $f16, 0xF8($sp)
/* 0354 */ lw     $at, GOT_ro($gp)
/* 0358 */ mtc1   $v0, $f4
/* 035C */ sub.s  $f6, $f16, $f2
/* 0360 */ lwc1   $f8, %lo(ro_4)($at)
/* 0364 */ lwc1   $f12, 0xBC($sp)
/* 0368 */ lwc1   $f14, 0xD4($sp)
/* 036C */ mul.s  $f10, $f6, $f8
/* 0370 */ lw     $t9, GOT_mathRnd($gp)
/* 0374 */ or     $a0, $s0, $zero
/* 0378 */ or     $a1, $s1, $zero
/* 037C */ cvt.s.w $f6, $f4
/* 0380 */ lwc1   $f4, 0xC0($sp)
/* 0384 */ add.s  $f8, $f6, $f2
/* 0388 */ sub.s  $f6, $f4, $f12
/* 038C */ lwc1   $f4, 0xD8($sp)
/* 0390 */ add.s  $f18, $f10, $f8
/* 0394 */ mul.s  $f10, $f6, $f0
/* 0398 */ sub.s  $f6, $f4, $f14
/* 039C */ swc1   $f18, 0xF0($sp)
/* 03A0 */ sub.s  $f4, $f18, $f2
/* 03A4 */ add.s  $f8, $f10, $f12
/* 03A8 */ mul.s  $f10, $f6, $f0
/* 03AC */ nop
/* 03B0 */ mul.s  $f6, $f4, $f0
/* 03B4 */ swc1   $f8, 0xB8($sp)
/* 03B8 */ add.s  $f8, $f10, $f14
/* 03BC */ add.s  $f10, $f6, $f2
/* 03C0 */ swc1   $f8, 0xD0($sp)
/* 03C4 */ jalr   $t9
/* 03C8 */ swc1   $f10, 0xE8($sp)
/* 03CC */ lw     $gp, 0x20($sp)
/* 03D0 */ lwc1   $f12, 0xBC($sp)
/* 03D4 */ lwc1   $f8, 0xC8($sp)
/* 03D8 */ mtc1   $v0, $f10
/* 03DC */ lw     $at, GOT_ro($gp)
/* 03E0 */ sub.s  $f4, $f8, $f12
/* 03E4 */ lwc1   $f14, 0xD4($sp)
/* 03E8 */ lwc1   $f2, %lo(ro_8)($at)
/* 03EC */ cvt.s.w $f8, $f10
/* 03F0 */ lw     $t9, GOT_mathRnd($gp)
/* 03F4 */ mul.s  $f6, $f4, $f2
/* 03F8 */ or     $a0, $s0, $zero
/* 03FC */ or     $a1, $s1, $zero
/* 0400 */ add.s  $f4, $f8, $f12
/* 0404 */ lwc1   $f8, 0xE0($sp)
/* 0408 */ add.s  $f10, $f6, $f4
/* 040C */ sub.s  $f6, $f8, $f14
/* 0410 */ swc1   $f10, 0xC4($sp)
/* 0414 */ lwc1   $f10, 0x2C($sp)
/* 0418 */ mul.s  $f4, $f6, $f2
/* 041C */ add.s  $f8, $f10, $f14
/* 0420 */ add.s  $f6, $f4, $f8
/* 0424 */ jalr   $t9
/* 0428 */ swc1   $f6, 0xDC($sp)
/* 042C */ lw     $gp, 0x20($sp)
/* 0430 */ lui    $at, 0xBF80
/* 0434 */ mtc1   $at, $f0
/* 0438 */ lwc1   $f2, 0xEC($sp)
/* 043C */ lwc1   $f16, 0xF8($sp)
/* 0440 */ lw     $at, GOT_ro($gp)
/* 0444 */ mtc1   $v0, $f6
/* 0448 */ sub.s  $f10, $f16, $f2
/* 044C */ lwc1   $f4, %lo(ro_C)($at)
/* 0450 */ lwc1   $f14, 0xC8($sp)
/* 0454 */ lwc1   $f18, 0xE0($sp)
/* 0458 */ mul.s  $f8, $f10, $f4
/* 045C */ lw     $t3, 0x3C($sp)
/* 0460 */ lui    $at, 0x3F80
/* 0464 */ sb     $zero, 0x9E($sp)
/* 0468 */ addiu  $t4, $zero, 0x6
/* 046C */ addiu  $t5, $zero, 0x1
/* 0470 */ cvt.s.w $f10, $f6
/* 0474 */ lwc1   $f6, 0xC4($sp)
/* 0478 */ addiu  $t7, $zero, 0x3
/* 047C */ addiu  $t8, $zero, 0x3
/* 0480 */ addiu  $t9, $zero, -0x1
/* 0484 */ addiu  $t0, $zero, 0x6
/* 0488 */ add.s  $f4, $f10, $f2
/* 048C */ mtc1   $at, $f2
/* 0490 */ addiu  $at, $zero, 0x1
/* 0494 */ sub.s  $f10, $f6, $f14
/* 0498 */ lwc1   $f6, 0xDC($sp)
/* 049C */ addiu  $t1, $sp, 0xB8
/* 04A0 */ add.s  $f12, $f8, $f4
/* 04A4 */ mul.s  $f8, $f10, $f0
/* 04A8 */ addiu  $t2, $zero, 0x3
/* 04AC */ sub.s  $f10, $f6, $f18
/* 04B0 */ swc1   $f12, 0xF4($sp)
/* 04B4 */ sub.s  $f6, $f12, $f16
/* 04B8 */ add.s  $f4, $f8, $f14
/* 04BC */ mul.s  $f8, $f10, $f0
/* 04C0 */ nop
/* 04C4 */ mul.s  $f10, $f6, $f0
/* 04C8 */ swc1   $f4, 0xCC($sp)
/* 04CC */ add.s  $f4, $f8, $f18
/* 04D0 */ add.s  $f8, $f10, $f16
/* 04D4 */ swc1   $f4, 0xE4($sp)
/* 04D8 */ beqz   $t3, .L500
/* 04DC */ swc1   $f8, 0xFC($sp)
/* 04E0 */ lwc1   $f4, 0x18($s2)
/* 04E4 */ mtc1   $zero, $f0
/* 04E8 */ swc1   $f4, 0x4C($sp)
/* 04EC */ lwc1   $f6, 0x1C($s2)
/* 04F0 */ swc1   $f6, 0x50($sp)
/* 04F4 */ lwc1   $f10, 0x20($s2)
/* 04F8 */ b      .L514
/* 04FC */ swc1   $f10, 0x54($sp)
.L500:
/* 0500 */ mtc1   $zero, $f0
/* 0504 */ nop
/* 0508 */ swc1   $f0, 0x4C($sp)
/* 050C */ swc1   $f0, 0x50($sp)
/* 0510 */ swc1   $f0, 0x54($sp)
.L514:
/* 0514 */ lw     $t6, 0x1BC($sp)
/* 0518 */ swc1   $f2, 0x48($sp)
/* 051C */ sh     $zero, 0x44($sp)
/* 0520 */ sh     $zero, 0x42($sp)
/* 0524 */ sh     $zero, 0x40($sp)
/* 0528 */ sb     $t4, 0xA2($sp)
/* 052C */ swc1   $f0, 0x5C($sp)
/* 0530 */ swc1   $f0, 0x60($sp)
/* 0534 */ swc1   $f0, 0x64($sp)
/* 0538 */ swc1   $f2, 0x74($sp)
/* 053C */ bne    $t6, $at, .L54C
/* 0540 */ sb     $t5, 0x9F($sp)
/* 0544 */ b      .L550
/* 0548 */ sw     $t7, 0x80($sp)
.L54C:
/* 054C */ sw     $t8, 0x80($sp)
.L550:
/* 0550 */ addiu  $t8, $zero, 0xFF
/* 0554 */ sb     $t8, 0xAE($sp)
/* 0558 */ lw     $t8, GOT_gDLL_projgfx($gp)
/* 055C */ lui    $at, 0x4000
/* 0560 */ mtc1   $at, $f8
/* 0564 */ addiu  $t3, $zero, 0x1
/* 0568 */ addiu  $t4, $zero, 0xFF
/* 056C */ addiu  $t5, $zero, 0x8
/* 0570 */ addiu  $t6, $zero, 0xF8
/* 0574 */ addiu  $t7, $zero, 0xDC
/* 0578 */ lw     $t8, 0x0($t8)
/* 057C */ sb     $t9, 0xA4($sp)
/* 0580 */ sb     $t0, 0xA6($sp)
/* 0584 */ sw     $t1, 0x58($sp)
/* 0588 */ sb     $t2, 0xA7($sp)
/* 058C */ sw     $t3, 0x8C($sp)
/* 0590 */ sb     $t4, 0xA0($sp)
/* 0594 */ sb     $t5, 0xA1($sp)
/* 0598 */ sb     $t6, 0xAC($sp)
/* 059C */ sb     $t7, 0xAD($sp)
/* 05A0 */ addiu  $t9, $zero, 0xFF
/* 05A4 */ addiu  $t0, $zero, 0xF8
/* 05A8 */ addiu  $t1, $zero, 0xDC
/* 05AC */ addiu  $t2, $zero, 0xFF
/* 05B0 */ addiu  $t3, $zero, 0xFF
/* 05B4 */ addiu  $t4, $zero, 0x6
/* 05B8 */ addiu  $t5, $zero, 0x1
/* 05BC */ addiu  $t6, $zero, 0x2E
/* 05C0 */ addiu  $t7, $zero, 0x78
/* 05C4 */ sb     $zero, 0xA3($sp)
/* 05C8 */ sb     $zero, 0xA5($sp)
/* 05CC */ sh     $zero, 0x90($sp)
/* 05D0 */ sh     $zero, 0x92($sp)
/* 05D4 */ sh     $zero, 0x94($sp)
/* 05D8 */ sb     $t9, 0xAF($sp)
/* 05DC */ sb     $t0, 0xB0($sp)
/* 05E0 */ sb     $t1, 0xB1($sp)
/* 05E4 */ sb     $t2, 0xB2($sp)
/* 05E8 */ sb     $t3, 0xB3($sp)
/* 05EC */ sh     $zero, 0x96($sp)
/* 05F0 */ sh     $zero, 0x98($sp)
/* 05F4 */ sb     $zero, 0xA8($sp)
/* 05F8 */ sb     $zero, 0xA9($sp)
/* 05FC */ sb     $t4, 0xAA($sp)
/* 0600 */ sb     $t5, 0xAB($sp)
/* 0604 */ sh     $t6, 0x9A($sp)
/* 0608 */ sh     $t7, 0x9C($sp)
/* 060C */ swc1   $f8, 0x7C($sp)
/* 0610 */ lw     $t9, 0x0($t8)
/* 0614 */ addiu  $a0, $sp, 0x3C
/* 0618 */ or     $a1, $s2, $zero
/* 061C */ lw     $t9, 0x8($t9)  # gDLL_projgfx[1]
/* 0620 */ or     $a2, $zero, $zero
/* 0624 */ jalr   $t9
/* 0628 */ nop
/* 062C */ lw     $gp, 0x20($sp)
/* 0630 */ or     $v0, $zero, $zero
/* 0634 */ lw     $ra, 0x24($sp)
/* 0638 */ lw     $s0, 0x14($sp)
/* 063C */ lw     $s1, 0x18($sp)
/* 0640 */ lw     $s2, 0x1C($sp)
/* 0644 */ jr     $ra
/* 0648 */ addiu  $sp, $sp, 0x1B8
/* 064C */ nop

dll_rodata
ro_0:
    .word 0x3EA8F5C3  # 0.33f
ro_4:
    .word 0x3EA8F5C3  # 0.33f
ro_8:
    .word 0x3F28F5C3  # 0.66f
ro_C:
    .word 0x3F28F5C3  # 0.66f

dll_data
data_0:
    .word 0x00000000
data_4:
    .word 0x00000000
data_8:
    .word 0x00000000
    .word 0x00000000
