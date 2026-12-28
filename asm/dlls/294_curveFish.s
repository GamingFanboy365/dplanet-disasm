# DLL 294 (id 0x8055): curveFish (objects: curveFish)
# text 0xA40, rodata 0x50, data 0x10, bss 0x0
.include "dll.inc"

dll_header 7, 1, 1
dll_ctor   curveFish_ctor
dll_dtor   curveFish_dtor
dll_export curveFish_setup  # 0
dll_export curveFish_control  # 1
dll_export curveFish_update  # 2
dll_export curveFish_print  # 3
dll_export curveFish_free  # 4
dll_export curveFish_getModelFlags  # 5
dll_export curveFish_getStateSize  # 6
dll_header_end

dll_got
got_import hitTrackHeightAbove, 0x10
got_import gDLL_curves, 0x14
got_import objSetHitRadius, 0x18
got_import objGetPlayer, 0x1C
got_import bitTableGet, 0x20
got_import objGetHit, 0x24
got_import D_8008C958, 0x28
got_import mathRnd, 0x2C
got_import curveMoveAdvance, 0x30
got_import arctan2f, 0x34
got_import objSetAnim, 0x38
got_import objSetBlendTime, 0x3C
got_import objAdvanceAnim, 0x40
got_import objDrawModel, 0x44
got_import bitTableSet, 0x48
dll_gp_relocs
    .word curveFish_setup
    .word curveFish_startCurve
    .word curveFish_control
    .word curveFish_print
    .word curveFish_caught
dll_data_relocs
dll_got_end

dll_text

glabel curveFish_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel curveFish_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel curveFish_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x20
/* 0028 */ sw     $ra, 0x1C($sp)
/* 002C */ sw     $gp, 0x18($sp)
/* 0030 */ sw     $a1, 0x24($sp)
/* 0034 */ sw     $a2, 0x28($sp)
/* 0038 */ lhu    $t6, 0xB0($a0)
/* 003C */ lw     $t9, GOT_text($gp)
/* 0040 */ lw     $v0, 0xB8($a0)
/* 0044 */ ori    $t7, $t6, 0x6000
/* 0048 */ sh     $t7, 0xB0($a0)
/* 004C */ addiu  $t9, $t9, %lo(curveFish_startCurve)
/* 0050 */ jalr   $t9
/* 0054 */ sb     $zero, 0x10D($v0)
/* 0058 */ lw     $gp, 0x18($sp)
/* 005C */ lw     $ra, 0x1C($sp)
/* 0060 */ addiu  $sp, $sp, 0x20
/* 0064 */ jr     $ra
/* 0068 */ nop

# finds the water height, starts on its curve and reads speeds and size from the placement
glabel curveFish_startCurve
/* 006C */ lui    $gp, 0x0
/* 0070 */ ori    $gp, $gp, 0x0
/* 0074 */ nop
/* 0078 */ addiu  $sp, $sp, -0x38
/* 007C */ sw     $s0, 0x1C($sp)
/* 0080 */ or     $s0, $a0, $zero
/* 0084 */ sw     $ra, 0x24($sp)
/* 0088 */ sw     $gp, 0x20($sp)
/* 008C */ lw     $t6, GOT_data($gp)
/* 0090 */ lw     $v1, 0xB8($s0)
/* 0094 */ lw     $t0, 0x4C($s0)
/* 0098 */ lw     $t6, %lo(data_0)($t6)
/* 009C */ lw     $t9, GOT_hitTrackHeightAbove($gp)
/* 00A0 */ or     $a0, $s0, $zero
/* 00A4 */ sw     $t6, 0x2C($sp)
/* 00A8 */ lw     $a3, 0x14($s0)
/* 00AC */ lw     $a2, 0x10($s0)
/* 00B0 */ lw     $a1, 0xC($s0)
/* 00B4 */ sw     $zero, 0x14($sp)
/* 00B8 */ sw     $v1, 0x34($sp)
/* 00BC */ sw     $v1, 0x10($sp)
/* 00C0 */ jalr   $t9
/* 00C4 */ sw     $t0, 0x30($sp)
/* 00C8 */ lw     $gp, 0x20($sp)
/* 00CC */ lw     $v1, 0x34($sp)
/* 00D0 */ beqz   $v0, .L26C
/* 00D4 */ lw     $t0, 0x30($sp)
/* 00D8 */ lbu    $t7, 0x23($t0)
/* 00DC */ lwc1   $f4, 0x10($s0)
/* 00E0 */ lwc1   $f6, 0x0($v1)
/* 00E4 */ mtc1   $t7, $f10
/* 00E8 */ lui    $at, 0x4F80
/* 00EC */ add.s  $f8, $f4, $f6
/* 00F0 */ bgez   $t7, .L104
/* 00F4 */ cvt.s.w $f16, $f10
/* 00F8 */ mtc1   $at, $f18
/* 00FC */ nop
/* 0100 */ add.s  $f16, $f16, $f18
.L104:
/* 0104 */ sub.s  $f4, $f8, $f16
/* 0108 */ lw     $t9, GOT_gDLL_curves($gp)
/* 010C */ addiu  $t8, $zero, -0x1
/* 0110 */ addiu  $a0, $v1, 0x4
/* 0114 */ swc1   $f4, 0x0($v1)
/* 0118 */ lw     $t9, 0x0($t9)
/* 011C */ sw     $t0, 0x30($sp)
/* 0120 */ sw     $v1, 0x34($sp)
/* 0124 */ sw     $t8, 0x10($sp)
/* 0128 */ lw     $t1, 0x0($t9)
/* 012C */ or     $a1, $s0, $zero
/* 0130 */ lui    $a2, 0x42C8
/* 0134 */ lw     $t9, 0x8C($t1)  # gDLL_curves[34]
/* 0138 */ addiu  $a3, $sp, 0x2C
/* 013C */ jalr   $t9
/* 0140 */ nop
/* 0144 */ lw     $v1, 0x34($sp)
/* 0148 */ lw     $t0, 0x30($sp)
/* 014C */ lw     $gp, 0x20($sp)
/* 0150 */ addiu  $a3, $zero, 0x1
/* 0154 */ sb     $a3, 0x10C($v1)
/* 0158 */ sb     $a3, 0x10D($v1)
/* 015C */ lw     $t2, 0x54($s0)
/* 0160 */ lui    $at, 0x447A
/* 0164 */ mtc1   $at, $f0
/* 0168 */ lh     $t3, 0x58($t2)
/* 016C */ lui    $at, 0x42C8
/* 0170 */ mtc1   $at, $f2
/* 0174 */ sh     $t3, 0x10E($v1)
/* 0178 */ lbu    $t4, 0x19($t0)
/* 017C */ lui    $at, 0x4F80
/* 0180 */ mtc1   $t4, $f6
/* 0184 */ bgez   $t4, .L198
/* 0188 */ cvt.s.w $f10, $f6
/* 018C */ mtc1   $at, $f18
/* 0190 */ nop
/* 0194 */ add.s  $f10, $f10, $f18
.L198:
/* 0198 */ div.s  $f8, $f10, $f2
/* 019C */ lui    $at, 0x4F80
/* 01A0 */ swc1   $f8, 0x110($v1)
/* 01A4 */ lbu    $t5, 0x1A($t0)
/* 01A8 */ mtc1   $t5, $f16
/* 01AC */ bgez   $t5, .L1C0
/* 01B0 */ cvt.s.w $f4, $f16
/* 01B4 */ mtc1   $at, $f6
/* 01B8 */ nop
/* 01BC */ add.s  $f4, $f4, $f6
.L1C0:
/* 01C0 */ div.s  $f18, $f4, $f0
/* 01C4 */ lui    $at, 0x4F80
/* 01C8 */ swc1   $f18, 0x114($v1)
/* 01CC */ lbu    $t6, 0x1B($t0)
/* 01D0 */ mtc1   $t6, $f10
/* 01D4 */ bgez   $t6, .L1E8
/* 01D8 */ cvt.s.w $f8, $f10
/* 01DC */ mtc1   $at, $f16
/* 01E0 */ nop
/* 01E4 */ add.s  $f8, $f8, $f16
.L1E8:
/* 01E8 */ div.s  $f6, $f8, $f0
/* 01EC */ mtc1   $zero, $f4
/* 01F0 */ lui    $at, 0x4F80
/* 01F4 */ swc1   $f4, 0x11C($v1)
/* 01F8 */ swc1   $f6, 0x118($v1)
/* 01FC */ lbu    $t7, 0x18($t0)
/* 0200 */ lw     $a2, 0x50($s0)
/* 0204 */ mtc1   $t7, $f10
/* 0208 */ lwc1   $f18, 0x4($a2)
/* 020C */ bgez   $t7, .L220
/* 0210 */ cvt.s.w $f16, $f10
/* 0214 */ mtc1   $at, $f8
/* 0218 */ nop
/* 021C */ add.s  $f16, $f16, $f8
.L220:
/* 0220 */ div.s  $f6, $f16, $f2
/* 0224 */ addiu  $at, $zero, 0x64
/* 0228 */ or     $a0, $s0, $zero
/* 022C */ mul.s  $f4, $f18, $f6
/* 0230 */ swc1   $f4, 0x8($s0)
/* 0234 */ lbu    $t1, 0x18($t0)
/* 0238 */ lbu    $t8, 0x90($a2)
/* 023C */ multu  $t8, $t1
/* 0240 */ mflo   $a1
/* 0244 */ nop
/* 0248 */ nop
/* 024C */ div    $zero, $a1, $at
/* 0250 */ mflo   $t9
/* 0254 */ sll    $t2, $t9, 16
/* 0258 */ lw     $t9, GOT_objSetHitRadius($gp)
/* 025C */ sra    $a1, $t2, 16
/* 0260 */ jalr   $t9
/* 0264 */ nop
/* 0268 */ lw     $gp, 0x20($sp)
.L26C:
/* 026C */ lw     $ra, 0x24($sp)
/* 0270 */ lw     $s0, 0x1C($sp)
/* 0274 */ addiu  $sp, $sp, 0x38
/* 0278 */ jr     $ra
/* 027C */ nop

# export 1
glabel curveFish_control
/* 0280 */ lui    $gp, 0x0
/* 0284 */ ori    $gp, $gp, 0x0
/* 0288 */ nop
/* 028C */ addiu  $sp, $sp, -0x48
/* 0290 */ sw     $s1, 0x1C($sp)
/* 0294 */ or     $s1, $a0, $zero
/* 0298 */ sw     $ra, 0x24($sp)
/* 029C */ sw     $gp, 0x20($sp)
/* 02A0 */ sw     $s0, 0x18($sp)
/* 02A4 */ lw     $t9, GOT_objGetPlayer($gp)
/* 02A8 */ lw     $t6, 0x4C($s1)
/* 02AC */ lw     $s0, 0xB8($s1)
/* 02B0 */ jalr   $t9
/* 02B4 */ sw     $t6, 0x40($sp)
/* 02B8 */ lbu    $v1, 0x10D($s0)
/* 02BC */ lw     $gp, 0x20($sp)
/* 02C0 */ or     $a1, $v0, $zero
/* 02C4 */ bnez   $v1, .L2F0
/* 02C8 */ nop
/* 02CC */ lw     $t9, GOT_text($gp)
/* 02D0 */ or     $a0, $s1, $zero
/* 02D4 */ sw     $v0, 0x3C($sp)
/* 02D8 */ addiu  $t9, $t9, %lo(curveFish_startCurve)
/* 02DC */ jalr   $t9
/* 02E0 */ nop
/* 02E4 */ lw     $gp, 0x20($sp)
/* 02E8 */ lw     $a1, 0x3C($sp)
/* 02EC */ lbu    $v1, 0x10D($s0)
.L2F0:
/* 02F0 */ beql   $v1, $zero, .L8B8
/* 02F4 */ lw     $ra, 0x24($sp)
/* 02F8 */ lh     $t7, 0x46($a1)
/* 02FC */ addiu  $at, $zero, 0x1F
/* 0300 */ bne    $t7, $at, .L340
/* 0304 */ nop
/* 0308 */ lw     $t9, GOT_bitTableGet($gp)
/* 030C */ addiu  $a0, $zero, 0x2EA
/* 0310 */ jalr   $t9
/* 0314 */ nop
/* 0318 */ bnez   $v0, .L330
/* 031C */ lw     $gp, 0x20($sp)
/* 0320 */ lbu    $t8, 0xAF($s1)
/* 0324 */ ori    $t9, $t8, 0x8
/* 0328 */ b      .L374
/* 032C */ sb     $t9, 0xAF($s1)
.L330:
/* 0330 */ lbu    $t0, 0xAF($s1)
/* 0334 */ andi   $t1, $t0, 0xFFF7
/* 0338 */ b      .L374
/* 033C */ sb     $t1, 0xAF($s1)
.L340:
/* 0340 */ lw     $t9, GOT_bitTableGet($gp)
/* 0344 */ addiu  $a0, $zero, 0x3E1
/* 0348 */ jalr   $t9
/* 034C */ nop
/* 0350 */ bnez   $v0, .L368
/* 0354 */ lw     $gp, 0x20($sp)
/* 0358 */ lbu    $t2, 0xAF($s1)
/* 035C */ ori    $t3, $t2, 0x8
/* 0360 */ b      .L374
/* 0364 */ sb     $t3, 0xAF($s1)
.L368:
/* 0368 */ lbu    $t4, 0xAF($s1)
/* 036C */ andi   $t5, $t4, 0xFFF7
/* 0370 */ sb     $t5, 0xAF($s1)
.L374:
/* 0374 */ lw     $t9, GOT_objGetHit($gp)
/* 0378 */ or     $a0, $s1, $zero
/* 037C */ or     $a1, $zero, $zero
/* 0380 */ or     $a2, $zero, $zero
/* 0384 */ jalr   $t9
/* 0388 */ or     $a3, $zero, $zero
/* 038C */ beqz   $v0, .L3BC
/* 0390 */ lw     $gp, 0x20($sp)
/* 0394 */ addiu  $at, $zero, 0x11
/* 0398 */ bne    $v0, $at, .L3BC
/* 039C */ nop
/* 03A0 */ lw     $t9, GOT_text($gp)
/* 03A4 */ or     $a0, $s1, $zero
/* 03A8 */ addiu  $t9, $t9, %lo(curveFish_caught)
/* 03AC */ jalr   $t9
/* 03B0 */ nop
/* 03B4 */ b      .L8B4
/* 03B8 */ lw     $gp, 0x20($sp)
.L3BC:
/* 03BC */ lw     $at, GOT_D_8008C958($gp)
/* 03C0 */ lwc1   $f4, 0x124($s0)
/* 03C4 */ addiu  $a0, $zero, -0x32
/* 03C8 */ lwc1   $f6, 0x0($at)
/* 03CC */ addiu  $a1, $zero, 0x64
/* 03D0 */ add.s  $f8, $f4, $f6
/* 03D4 */ swc1   $f8, 0x124($s0)
/* 03D8 */ lw     $t9, GOT_mathRnd($gp)
/* 03DC */ jalr   $t9
/* 03E0 */ nop
/* 03E4 */ sll    $t6, $v0, 24
/* 03E8 */ sra    $t7, $t6, 24
/* 03EC */ mtc1   $t7, $f10
/* 03F0 */ lwc1   $f2, 0x110($s0)
/* 03F4 */ lui    $at, 0x447A
/* 03F8 */ cvt.s.w $f18, $f10
/* 03FC */ mtc1   $at, $f6
/* 0400 */ lw     $gp, 0x20($sp)
/* 0404 */ lw     $at, GOT_D_8008C958($gp)
/* 0408 */ mul.s  $f4, $f2, $f18
/* 040C */ lwc1   $f10, 0x0($at)
/* 0410 */ lui    $at, 0x3F00
/* 0414 */ div.s  $f8, $f4, $f6
/* 0418 */ lwc1   $f4, 0x11C($s0)
/* 041C */ mul.s  $f18, $f8, $f10
/* 0420 */ mtc1   $zero, $f8
/* 0424 */ mtc1   $at, $f10
/* 0428 */ add.s  $f6, $f4, $f18
/* 042C */ swc1   $f6, 0x11C($s0)
/* 0430 */ lwc1   $f0, 0x11C($s0)
/* 0434 */ c.lt.s $f0, $f8
/* 0438 */ nop
/* 043C */ bc1fl  .L45C
/* 0440 */ c.lt.s $f2, $f0
/* 0444 */ mtc1   $zero, $f16
/* 0448 */ lwc1   $f2, 0x110($s0)
/* 044C */ swc1   $f16, 0x11C($s0)
/* 0450 */ b      .L470
/* 0454 */ lwc1   $f0, 0x11C($s0)
/* 0458 */ c.lt.s $f2, $f0
.L45C:
/* 045C */ nop
/* 0460 */ bc1f   .L470
/* 0464 */ nop
/* 0468 */ swc1   $f2, 0x11C($s0)
/* 046C */ lwc1   $f0, 0x11C($s0)
.L470:
/* 0470 */ mul.s  $f12, $f2, $f10
/* 0474 */ c.lt.s $f12, $f0
/* 0478 */ nop
/* 047C */ bc1fl  .L490
/* 0480 */ mov.s  $f14, $f0
/* 0484 */ b      .L490
/* 0488 */ sub.s  $f14, $f2, $f0
/* 048C */ mov.s  $f14, $f0
.L490:
/* 0490 */ lw     $at, GOT_ro($gp)
/* 0494 */ addiu  $a0, $s0, 0x4
/* 0498 */ mfc1   $a1, $f0
/* 049C */ lwc1   $f4, %lo(ro_28)($at)
/* 04A0 */ mul.s  $f18, $f14, $f4
/* 04A4 */ div.s  $f6, $f18, $f12
/* 04A8 */ swc1   $f6, 0x120($s0)
/* 04AC */ lw     $t9, GOT_curveMoveAdvance($gp)
/* 04B0 */ sw     $a0, 0x28($sp)
/* 04B4 */ jalr   $t9
/* 04B8 */ nop
/* 04BC */ lw     $t8, 0x14($s0)
/* 04C0 */ lw     $gp, 0x20($sp)
/* 04C4 */ lw     $a0, 0x28($sp)
/* 04C8 */ beql   $t8, $zero, .L510
/* 04CC */ lwc1   $f8, 0x6C($s0)
/* 04D0 */ lw     $t9, GOT_gDLL_curves($gp)
/* 04D4 */ lw     $t9, 0x0($t9)
/* 04D8 */ lw     $t0, 0x0($t9)
/* 04DC */ lw     $t9, 0x90($t0)  # gDLL_curves[35]
/* 04E0 */ jalr   $t9
/* 04E4 */ nop
/* 04E8 */ mtc1   $zero, $f16
/* 04EC */ beqz   $v0, .L50C
/* 04F0 */ lw     $gp, 0x20($sp)
/* 04F4 */ sb     $zero, 0x10C($s0)
/* 04F8 */ swc1   $f16, 0x124($s0)
/* 04FC */ lw     $t2, 0x54($s1)
/* 0500 */ addiu  $t1, $zero, 0x100
/* 0504 */ sh     $t1, 0x58($t2)
/* 0508 */ sb     $zero, 0x36($s1)
.L50C:
/* 050C */ lwc1   $f8, 0x6C($s0)
.L510:
/* 0510 */ swc1   $f8, 0xC($s1)
/* 0514 */ lwc1   $f10, 0x74($s0)
/* 0518 */ swc1   $f10, 0x14($s1)
/* 051C */ lw     $t9, GOT_arctan2f($gp)
/* 0520 */ lwc1   $f14, 0x80($s0)
/* 0524 */ lwc1   $f12, 0x78($s0)
/* 0528 */ jalr   $t9
/* 052C */ nop
/* 0530 */ lw     $gp, 0x20($sp)
/* 0534 */ addiu  $t3, $v0, 0x4000
/* 0538 */ sh     $t3, 0x0($s1)
/* 053C */ lbu    $t4, 0x10C($s0)
/* 0540 */ mtc1   $zero, $f16
/* 0544 */ sltiu  $at, $t4, 0x6
/* 0548 */ beqz   $at, .L894
/* 054C */ nop
/* 0550 */ lw     $at, GOT_ro($gp)
/* 0554 */ sll    $t4, $t4, 2
/* 0558 */ addu   $at, $at, $t4
/* 055C */ lw     $t4, %lo(jtbl_2C)($at)
/* 0560 */ addu   $t4, $t4, $gp
/* 0564 */ jr     $t4
/* 0568 */ nop
.L56C:
/* 056C */ lbu    $t5, 0xAF($s1)
/* 0570 */ lw     $v0, 0x40($sp)
/* 0574 */ lui    $at, 0x4F80
/* 0578 */ ori    $t6, $t5, 0x8
/* 057C */ sb     $t6, 0xAF($s1)
/* 0580 */ lhu    $t7, 0x20($v0)
/* 0584 */ lwc1   $f0, 0x124($s0)
/* 0588 */ addiu  $t8, $zero, 0x1
/* 058C */ mtc1   $t7, $f4
/* 0590 */ bgez   $t7, .L5A4
/* 0594 */ cvt.s.w $f18, $f4
/* 0598 */ mtc1   $at, $f6
/* 059C */ nop
/* 05A0 */ add.s  $f18, $f18, $f6
.L5A4:
/* 05A4 */ c.le.s $f18, $f0
/* 05A8 */ nop
/* 05AC */ bc1f   .L894
/* 05B0 */ nop
/* 05B4 */ sb     $t8, 0x10C($s0)
/* 05B8 */ lhu    $t0, 0x20($v0)
/* 05BC */ lui    $at, 0x4F80
/* 05C0 */ mtc1   $t0, $f8
/* 05C4 */ bgez   $t0, .L5D8
/* 05C8 */ cvt.s.w $f10, $f8
/* 05CC */ mtc1   $at, $f4
/* 05D0 */ nop
/* 05D4 */ add.s  $f10, $f10, $f4
.L5D8:
/* 05D8 */ sub.s  $f6, $f0, $f10
/* 05DC */ b      .L894
/* 05E0 */ swc1   $f6, 0x124($s0)
.L5E4:
/* 05E4 */ lui    $at, 0x4270
/* 05E8 */ mtc1   $at, $f0
/* 05EC */ lwc1   $f18, 0x124($s0)
/* 05F0 */ c.le.s $f18, $f0
/* 05F4 */ nop
/* 05F8 */ bc1fl  .L634
/* 05FC */ lh     $t4, 0x10E($s0)
/* 0600 */ lbu    $t9, 0xAF($s1)
/* 0604 */ lui    $at, 0x437F
/* 0608 */ mtc1   $at, $f10
/* 060C */ ori    $t1, $t9, 0x8
/* 0610 */ sb     $t1, 0xAF($s1)
/* 0614 */ lwc1   $f8, 0x124($s0)
/* 0618 */ div.s  $f4, $f8, $f0
/* 061C */ mul.s  $f6, $f4, $f10
/* 0620 */ trunc.w.s $f18, $f6
/* 0624 */ mfc1   $t3, $f18
/* 0628 */ b      .L894
/* 062C */ sb     $t3, 0x36($s1)
/* 0630 */ lh     $t4, 0x10E($s0)
.L634:
/* 0634 */ lw     $t5, 0x54($s1)
/* 0638 */ addiu  $t6, $zero, 0xFF
/* 063C */ addiu  $t7, $zero, 0x2
/* 0640 */ sh     $t4, 0x58($t5)
/* 0644 */ sb     $t6, 0x36($s1)
/* 0648 */ lwc1   $f8, 0x124($s0)
/* 064C */ sb     $t7, 0x10C($s0)
/* 0650 */ sub.s  $f4, $f8, $f0
/* 0654 */ b      .L894
/* 0658 */ swc1   $f4, 0x124($s0)
.L65C:
/* 065C */ lw     $v0, 0x40($sp)
/* 0660 */ lwc1   $f10, 0x70($s0)
/* 0664 */ lui    $at, 0x4F80
/* 0668 */ lbu    $t8, 0x22($v0)
/* 066C */ addiu  $t9, $zero, 0x3
/* 0670 */ or     $a0, $s1, $zero
/* 0674 */ mtc1   $t8, $f6
/* 0678 */ bgez   $t8, .L68C
/* 067C */ cvt.s.w $f18, $f6
/* 0680 */ mtc1   $at, $f8
/* 0684 */ nop
/* 0688 */ add.s  $f18, $f18, $f8
.L68C:
/* 068C */ add.s  $f4, $f10, $f18
/* 0690 */ lui    $at, 0x4F80
/* 0694 */ swc1   $f4, 0x10($s1)
/* 0698 */ lhu    $t0, 0x1C($v0)
/* 069C */ mtc1   $t0, $f6
/* 06A0 */ bgez   $t0, .L6B4
/* 06A4 */ cvt.s.w $f8, $f6
/* 06A8 */ mtc1   $at, $f10
/* 06AC */ nop
/* 06B0 */ add.s  $f8, $f8, $f10
.L6B4:
/* 06B4 */ lwc1   $f18, 0x124($s0)
/* 06B8 */ c.lt.s $f8, $f18
/* 06BC */ nop
/* 06C0 */ bc1f   .L894
/* 06C4 */ nop
/* 06C8 */ sb     $t9, 0x10C($s0)
/* 06CC */ lw     $t9, GOT_objSetAnim($gp)
/* 06D0 */ mfc1   $a2, $f16
/* 06D4 */ addiu  $a1, $zero, 0x2
/* 06D8 */ jalr   $t9
/* 06DC */ or     $a3, $zero, $zero
/* 06E0 */ lw     $gp, 0x20($sp)
/* 06E4 */ or     $a0, $s1, $zero
/* 06E8 */ addiu  $a1, $zero, 0x1E
/* 06EC */ lw     $t9, GOT_objSetBlendTime($gp)
/* 06F0 */ jalr   $t9
/* 06F4 */ nop
/* 06F8 */ b      .L894
/* 06FC */ lw     $gp, 0x20($sp)
.L700:
/* 0700 */ lw     $at, GOT_D_8008C958($gp)
/* 0704 */ lwc1   $f4, 0x114($s0)
/* 0708 */ lwc1   $f8, 0x10($s1)
/* 070C */ lwc1   $f6, 0x0($at)
/* 0710 */ addiu  $t1, $zero, 0x4
/* 0714 */ or     $a0, $s1, $zero
/* 0718 */ mul.s  $f10, $f4, $f6
/* 071C */ add.s  $f18, $f8, $f10
/* 0720 */ swc1   $f18, 0x10($s1)
/* 0724 */ lwc1   $f4, 0x10($s1)
/* 0728 */ lwc1   $f0, 0x0($s0)
/* 072C */ c.lt.s $f0, $f4
/* 0730 */ nop
/* 0734 */ bc1f   .L894
/* 0738 */ nop
/* 073C */ swc1   $f0, 0x10($s1)
/* 0740 */ sb     $t1, 0x10C($s0)
/* 0744 */ swc1   $f16, 0x124($s0)
/* 0748 */ lw     $t9, GOT_objSetAnim($gp)
/* 074C */ mfc1   $a2, $f16
/* 0750 */ or     $a1, $zero, $zero
/* 0754 */ jalr   $t9
/* 0758 */ or     $a3, $zero, $zero
/* 075C */ lw     $gp, 0x20($sp)
/* 0760 */ or     $a0, $s1, $zero
/* 0764 */ addiu  $a1, $zero, 0x1E
/* 0768 */ lw     $t9, GOT_objSetBlendTime($gp)
/* 076C */ jalr   $t9
/* 0770 */ nop
/* 0774 */ b      .L894
/* 0778 */ lw     $gp, 0x20($sp)
.L77C:
/* 077C */ lw     $t2, 0x40($sp)
/* 0780 */ lui    $at, 0x4F80
/* 0784 */ addiu  $t4, $zero, 0x5
/* 0788 */ lhu    $t3, 0x1E($t2)
/* 078C */ or     $a0, $s1, $zero
/* 0790 */ mtc1   $t3, $f6
/* 0794 */ bgez   $t3, .L7A8
/* 0798 */ cvt.s.w $f8, $f6
/* 079C */ mtc1   $at, $f10
/* 07A0 */ nop
/* 07A4 */ add.s  $f8, $f8, $f10
.L7A8:
/* 07A8 */ lwc1   $f18, 0x124($s0)
/* 07AC */ c.lt.s $f8, $f18
/* 07B0 */ nop
/* 07B4 */ bc1f   .L894
/* 07B8 */ nop
/* 07BC */ sb     $t4, 0x10C($s0)
/* 07C0 */ lw     $t9, GOT_objSetAnim($gp)
/* 07C4 */ mfc1   $a2, $f16
/* 07C8 */ addiu  $a1, $zero, 0x3
/* 07CC */ jalr   $t9
/* 07D0 */ or     $a3, $zero, $zero
/* 07D4 */ lw     $gp, 0x20($sp)
/* 07D8 */ or     $a0, $s1, $zero
/* 07DC */ addiu  $a1, $zero, 0x1E
/* 07E0 */ lw     $t9, GOT_objSetBlendTime($gp)
/* 07E4 */ jalr   $t9
/* 07E8 */ nop
/* 07EC */ b      .L894
/* 07F0 */ lw     $gp, 0x20($sp)
.L7F4:
/* 07F4 */ lw     $at, GOT_D_8008C958($gp)
/* 07F8 */ lwc1   $f4, 0x118($s0)
/* 07FC */ lwc1   $f8, 0x10($s1)
/* 0800 */ lwc1   $f6, 0x0($at)
/* 0804 */ lui    $at, 0x4F80
/* 0808 */ addiu  $t7, $zero, 0x2
/* 080C */ mul.s  $f10, $f4, $f6
/* 0810 */ or     $a0, $s1, $zero
/* 0814 */ sub.s  $f18, $f8, $f10
/* 0818 */ swc1   $f18, 0x10($s1)
/* 081C */ lw     $t5, 0x40($sp)
/* 0820 */ lwc1   $f4, 0x70($s0)
/* 0824 */ lbu    $t6, 0x22($t5)
/* 0828 */ mtc1   $t6, $f6
/* 082C */ bgez   $t6, .L840
/* 0830 */ cvt.s.w $f8, $f6
/* 0834 */ mtc1   $at, $f10
/* 0838 */ nop
/* 083C */ add.s  $f8, $f8, $f10
.L840:
/* 0840 */ add.s  $f0, $f4, $f8
/* 0844 */ lwc1   $f18, 0x10($s1)
/* 0848 */ c.lt.s $f18, $f0
/* 084C */ nop
/* 0850 */ bc1f   .L894
/* 0854 */ nop
/* 0858 */ swc1   $f0, 0x10($s1)
/* 085C */ sb     $t7, 0x10C($s0)
/* 0860 */ swc1   $f16, 0x124($s0)
/* 0864 */ lw     $t9, GOT_objSetAnim($gp)
/* 0868 */ mfc1   $a2, $f16
/* 086C */ or     $a1, $zero, $zero
/* 0870 */ jalr   $t9
/* 0874 */ or     $a3, $zero, $zero
/* 0878 */ lw     $gp, 0x20($sp)
/* 087C */ or     $a0, $s1, $zero
/* 0880 */ addiu  $a1, $zero, 0x1E
/* 0884 */ lw     $t9, GOT_objSetBlendTime($gp)
/* 0888 */ jalr   $t9
/* 088C */ nop
/* 0890 */ lw     $gp, 0x20($sp)
.L894:
/* 0894 */ lw     $t9, GOT_objAdvanceAnim($gp)
/* 0898 */ lw     $a2, GOT_D_8008C958($gp)
/* 089C */ or     $a0, $s1, $zero
/* 08A0 */ lw     $a1, 0x120($s0)
/* 08A4 */ or     $a3, $zero, $zero
/* 08A8 */ jalr   $t9
/* 08AC */ lw     $a2, 0x0($a2)
/* 08B0 */ lw     $gp, 0x20($sp)
.L8B4:
/* 08B4 */ lw     $ra, 0x24($sp)
.L8B8:
/* 08B8 */ lw     $s0, 0x18($sp)
/* 08BC */ lw     $s1, 0x1C($sp)
/* 08C0 */ jr     $ra
/* 08C4 */ addiu  $sp, $sp, 0x48

# export 2
glabel curveFish_update
/* 08C8 */ sw     $a0, 0x0($sp)
/* 08CC */ jr     $ra
/* 08D0 */ nop

# export 3
glabel curveFish_print
/* 08D4 */ lui    $gp, 0x0
/* 08D8 */ ori    $gp, $gp, 0x0
/* 08DC */ nop
/* 08E0 */ addiu  $sp, $sp, -0x28
/* 08E4 */ sw     $ra, 0x24($sp)
/* 08E8 */ sw     $gp, 0x20($sp)
/* 08EC */ lw     $v0, 0xB8($a0)
/* 08F0 */ lb     $t7, 0x3F($sp)
/* 08F4 */ lbu    $t6, 0x10C($v0)
/* 08F8 */ beql   $t6, $zero, .L928
/* 08FC */ lw     $ra, 0x24($sp)
/* 0900 */ beqz   $t7, .L924
/* 0904 */ lw     $t8, 0x38($sp)
/* 0908 */ lw     $t9, GOT_objDrawModel($gp)
/* 090C */ lui    $at, 0x3F80
/* 0910 */ mtc1   $at, $f18
/* 0914 */ sw     $t8, 0x10($sp)
/* 0918 */ jalr   $t9
/* 091C */ swc1   $f18, 0x14($sp)
/* 0920 */ lw     $gp, 0x20($sp)
.L924:
/* 0924 */ lw     $ra, 0x24($sp)
.L928:
/* 0928 */ addiu  $sp, $sp, 0x28
/* 092C */ jr     $ra
/* 0930 */ nop

# export 4
glabel curveFish_free
/* 0934 */ sw     $a0, 0x0($sp)
/* 0938 */ sw     $a1, 0x4($sp)
/* 093C */ jr     $ra
/* 0940 */ nop

# export 5
glabel curveFish_getModelFlags
/* 0944 */ sw     $a0, 0x0($sp)
/* 0948 */ or     $v0, $zero, $zero
/* 094C */ jr     $ra
/* 0950 */ nop

# export 6
glabel curveFish_getStateSize
/* 0954 */ sw     $a0, 0x0($sp)
/* 0958 */ sw     $a1, 0x4($sp)
/* 095C */ addiu  $v0, $zero, 0x128
/* 0960 */ jr     $ra
/* 0964 */ nop

# hit by the net: gives a fish (or sets bit 0x2B7 for object 0x280) and hides it
glabel curveFish_caught
/* 0968 */ lui    $gp, 0x0
/* 096C */ ori    $gp, $gp, 0x0
/* 0970 */ nop
/* 0974 */ addiu  $sp, $sp, -0x28
/* 0978 */ sw     $ra, 0x1C($sp)
/* 097C */ sw     $gp, 0x18($sp)
/* 0980 */ sw     $a0, 0x28($sp)
/* 0984 */ lw     $t6, 0x28($sp)
/* 0988 */ addiu  $at, $zero, 0x280
/* 098C */ lw     $t7, 0xB8($t6)
/* 0990 */ sw     $t7, 0x24($sp)
/* 0994 */ lh     $t8, 0x46($t6)
/* 0998 */ bne    $t8, $at, .L9BC
/* 099C */ nop
/* 09A0 */ lw     $t9, GOT_bitTableSet($gp)
/* 09A4 */ addiu  $a0, $zero, 0x2B7
/* 09A8 */ addiu  $a1, $zero, 0x1
/* 09AC */ jalr   $t9
/* 09B0 */ nop
/* 09B4 */ b      .LA0C
/* 09B8 */ lw     $gp, 0x18($sp)
.L9BC:
/* 09BC */ lw     $t9, GOT_objGetPlayer($gp)
/* 09C0 */ jalr   $t9
/* 09C4 */ nop
/* 09C8 */ lw     $t9, 0x68($v0)
/* 09CC */ lw     $gp, 0x18($sp)
/* 09D0 */ or     $a0, $v0, $zero
/* 09D4 */ lw     $t0, 0x0($t9)
/* 09D8 */ addiu  $a1, $zero, 0xF
/* 09DC */ lw     $t9, 0x10C($t0)
/* 09E0 */ jalr   $t9
/* 09E4 */ nop
/* 09E8 */ lw     $t1, 0x68($v0)
/* 09EC */ lw     $gp, 0x18($sp)
/* 09F0 */ or     $a0, $v0, $zero
/* 09F4 */ lw     $t2, 0x0($t1)
/* 09F8 */ addiu  $a1, $zero, 0x8
/* 09FC */ lw     $t9, 0x30($t2)
/* 0A00 */ jalr   $t9
/* 0A04 */ nop
/* 0A08 */ lw     $gp, 0x18($sp)
.LA0C:
/* 0A0C */ lw     $t3, 0x24($sp)
/* 0A10 */ mtc1   $zero, $f4
/* 0A14 */ addiu  $t4, $zero, 0x100
/* 0A18 */ sb     $zero, 0x10C($t3)
/* 0A1C */ swc1   $f4, 0x124($t3)
/* 0A20 */ lw     $t5, 0x28($sp)
/* 0A24 */ lw     $t7, 0x54($t5)
/* 0A28 */ sh     $t4, 0x58($t7)
/* 0A2C */ sb     $zero, 0x36($t5)
/* 0A30 */ lw     $ra, 0x1C($sp)
/* 0A34 */ jr     $ra
/* 0A38 */ addiu  $sp, $sp, 0x28
/* 0A3C */ nop

dll_rodata
ro_0:
    .asciz "fish has reached the end of it life\n"
    .balign 4
ro_28:
    .word 0x3D75C28F  # 0.06f
jtbl_2C:
    .gpword .L56C
    .gpword .L5E4
    .gpword .L65C
    .gpword .L700
    .gpword .L77C
    .gpword .L7F4
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000

dll_data
data_0:
    .word 0x00000023
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
