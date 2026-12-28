# DLL 89 (id 0x59): cam_path ("PATHCAM error")
# text 0x2370, rodata 0x50, data 0x0, bss 0x10
.include "dll.inc"

dll_header 4, 1, 0
dll_ctor   cam_path_ctor
dll_dtor   cam_path_dtor
dll_export camPathStart  # 0
dll_export camPathUpdate  # 1
dll_export camPathEnd  # 2
dll_export camPathEmptySetValues  # 3
dll_header_end

dll_got
got_import mmAlloc, 0x10
got_import bzero, 0x14
got_import gDLL_curves, 0x18
got_import curveEvalBSpline, 0x1C
got_import arctan2f, 0x20
got_import curveEvalCatmullRom, 0x24
got_import sqrtf, 0x28
got_import gDLL_camcontrol, 0x2C
got_import joyGetPressed, 0x30
got_import D_8008C950, 0x34
got_import mmFree, 0x38
got_import curveEvalHermite, 0x3C
got_import D_8008C958, 0x40
got_import curveEvalLinear, 0x44
dll_gp_relocs
    .word camPathStart
    .word camPathUpdate
    .word camPathEnd
    .word camPathStartFlight
    .word camPathFly
    .word camPathProject
    .word camPathGetNeighbours
    .word camPathGetSplines
    .word camPathFindStart
    .word camPathFindPoints
dll_data_relocs
dll_got_end

dll_text

glabel cam_path_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel cam_path_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# Finds the point on the path next to the player.
# export 0
glabel camPathStart
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x148
/* 0028 */ sw     $ra, 0x3C($sp)
/* 002C */ sw     $gp, 0x38($sp)
/* 0030 */ sw     $s1, 0x34($sp)
/* 0034 */ sw     $s0, 0x30($sp)
/* 0038 */ sdc1   $f20, 0x28($sp)
/* 003C */ sw     $a0, 0x148($sp)
/* 0040 */ sw     $a1, 0x14C($sp)
/* 0044 */ sw     $a2, 0x150($sp)
/* 0048 */ lw     $t9, GOT_mmAlloc($gp)
/* 004C */ lw     $t6, 0x148($sp)
/* 0050 */ addiu  $a0, $zero, 0x68
/* 0054 */ addiu  $a1, $zero, 0xF
/* 0058 */ or     $a2, $zero, $zero
/* 005C */ jalr   $t9
/* 0060 */ lw     $s0, 0xA0($t6)
/* 0064 */ lw     $gp, 0x38($sp)
/* 0068 */ or     $a0, $v0, $zero
/* 006C */ addiu  $a1, $zero, 0x68
/* 0070 */ lw     $s1, GOT_bss($gp)
/* 0074 */ addiu  $s1, $s1, %lo(bss_0)
/* 0078 */ sw     $v0, 0x0($s1)
/* 007C */ lw     $t9, GOT_bzero($gp)
/* 0080 */ jalr   $t9
/* 0084 */ nop
/* 0088 */ lw     $t7, 0x150($sp)
/* 008C */ lw     $t9, 0x0($s1)
/* 0090 */ lw     $gp, 0x38($sp)
/* 0094 */ lw     $t8, 0x0($t7)
/* 0098 */ addiu  $t0, $zero, 0x1
/* 009C */ addiu  $t2, $zero, 0x9
/* 00A0 */ sw     $t8, 0x4($t9)
/* 00A4 */ lw     $t1, 0x0($s1)
/* 00A8 */ addiu  $t3, $zero, 0x1B
/* 00AC */ lw     $t7, GOT_gDLL_curves($gp)
/* 00B0 */ sb     $t0, 0x64($t1)
/* 00B4 */ sw     $t2, 0xE0($sp)
/* 00B8 */ sw     $t3, 0xE4($sp)
/* 00BC */ lw     $t5, 0x0($s1)
/* 00C0 */ lw     $a2, 0x14($s0)
/* 00C4 */ lwc1   $f14, 0x10($s0)
/* 00C8 */ lwc1   $f12, 0xC($s0)
/* 00CC */ addiu  $t4, $zero, 0x2
/* 00D0 */ sw     $t4, 0x10($sp)
/* 00D4 */ lw     $t6, 0x4($t5)
/* 00D8 */ lw     $t7, 0x0($t7)
/* 00DC */ addiu  $a3, $sp, 0xE0
/* 00E0 */ sw     $t6, 0x14($sp)
/* 00E4 */ lw     $t8, 0x0($t7)
/* 00E8 */ lw     $t9, 0x14($t8)  # gDLL_curves[4]
/* 00EC */ jalr   $t9
/* 00F0 */ nop
/* 00F4 */ lw     $t0, 0x0($s1)
/* 00F8 */ lw     $gp, 0x38($sp)
/* 00FC */ addiu  $t1, $zero, 0x8
/* 0100 */ sw     $v0, 0xC($t0)
/* 0104 */ addiu  $t2, $zero, 0x1A
/* 0108 */ sw     $t1, 0xE0($sp)
/* 010C */ sw     $t2, 0xE4($sp)
/* 0110 */ lw     $t4, 0x0($s1)
/* 0114 */ lw     $t6, GOT_gDLL_curves($gp)
/* 0118 */ lw     $a2, 0x14($s0)
/* 011C */ lwc1   $f14, 0x10($s0)
/* 0120 */ lwc1   $f12, 0xC($s0)
/* 0124 */ addiu  $t3, $zero, 0x2
/* 0128 */ sw     $t3, 0x10($sp)
/* 012C */ lw     $t5, 0x4($t4)
/* 0130 */ lw     $t6, 0x0($t6)
/* 0134 */ addiu  $a3, $sp, 0xE0
/* 0138 */ sw     $t5, 0x14($sp)
/* 013C */ lw     $t7, 0x0($t6)
/* 0140 */ lw     $t9, 0x14($t7)  # gDLL_curves[4]
/* 0144 */ jalr   $t9
/* 0148 */ nop
/* 014C */ lw     $t8, 0x0($s1)
/* 0150 */ lw     $gp, 0x38($sp)
/* 0154 */ sw     $v0, 0x8($t8)
/* 0158 */ lwc1   $f4, 0x14($s0)
/* 015C */ lw     $v1, 0x0($s1)
/* 0160 */ lw     $t9, GOT_text($gp)
/* 0164 */ lw     $a3, 0x10($s0)
/* 0168 */ lw     $a2, 0xC($s0)
/* 016C */ swc1   $f4, 0x10($sp)
/* 0170 */ lw     $t0, 0x4($v1)
/* 0174 */ addiu  $t9, $t9, %lo(camPathFindPoints)
/* 0178 */ addiu  $a0, $v1, 0xC
/* 017C */ addiu  $a1, $v1, 0x8
/* 0180 */ jalr   $t9
/* 0184 */ sw     $t0, 0x14($sp)
/* 0188 */ lw     $gp, 0x38($sp)
/* 018C */ lw     $t1, 0x0($s1)
/* 0190 */ lw     $t2, GOT_gDLL_curves($gp)
/* 0194 */ lw     $a0, 0x8($t1)
/* 0198 */ lw     $t2, 0x0($t2)
/* 019C */ lw     $t3, 0x0($t2)
/* 01A0 */ lw     $t9, 0x1C($t3)  # gDLL_curves[6]
/* 01A4 */ jalr   $t9
/* 01A8 */ nop
/* 01AC */ lw     $gp, 0x38($sp)
/* 01B0 */ sw     $v0, 0x118($sp)
/* 01B4 */ lw     $t4, 0x0($s1)
/* 01B8 */ lw     $t5, GOT_gDLL_curves($gp)
/* 01BC */ lw     $a0, 0xC($t4)
/* 01C0 */ lw     $t5, 0x0($t5)
/* 01C4 */ lw     $t6, 0x0($t5)
/* 01C8 */ lw     $t9, 0x1C($t6)  # gDLL_curves[6]
/* 01CC */ jalr   $t9
/* 01D0 */ nop
/* 01D4 */ lw     $gp, 0x38($sp)
/* 01D8 */ lw     $t7, 0x0($s1)
/* 01DC */ sw     $v0, 0x114($sp)
/* 01E0 */ lw     $t9, GOT_text($gp)
/* 01E4 */ lw     $a0, 0x118($sp)
/* 01E8 */ addiu  $a1, $sp, 0xE8
/* 01EC */ addiu  $t9, $t9, %lo(camPathGetNeighbours)
/* 01F0 */ jalr   $t9
/* 01F4 */ lw     $a2, 0x4($t7)
/* 01F8 */ lw     $gp, 0x38($sp)
/* 01FC */ lw     $t8, 0x0($s1)
/* 0200 */ lw     $a0, 0x114($sp)
/* 0204 */ lw     $t9, GOT_text($gp)
/* 0208 */ addiu  $a1, $sp, 0xF8
/* 020C */ lw     $a2, 0x4($t8)
/* 0210 */ addiu  $t9, $t9, %lo(camPathGetNeighbours)
/* 0214 */ jalr   $t9
/* 0218 */ nop
/* 021C */ lw     $gp, 0x38($sp)
/* 0220 */ addiu  $t0, $sp, 0xD0
/* 0224 */ addiu  $t1, $sp, 0xC0
/* 0228 */ lw     $t9, GOT_text($gp)
/* 022C */ addiu  $t2, $sp, 0xB0
/* 0230 */ addiu  $t3, $sp, 0xA0
/* 0234 */ addiu  $t9, $t9, %lo(camPathGetSplines)
/* 0238 */ sw     $t3, 0x1C($sp)
/* 023C */ sw     $t2, 0x18($sp)
/* 0240 */ sw     $t1, 0x14($sp)
/* 0244 */ sw     $t0, 0x10($sp)
/* 0248 */ addiu  $a0, $sp, 0xE8
/* 024C */ addiu  $a1, $sp, 0x90
/* 0250 */ addiu  $a2, $sp, 0x80
/* 0254 */ jalr   $t9
/* 0258 */ addiu  $a3, $sp, 0x70
/* 025C */ lw     $gp, 0x38($sp)
/* 0260 */ lwc1   $f12, 0xC($s0)
/* 0264 */ lwc1   $f14, 0x10($s0)
/* 0268 */ lw     $t9, GOT_text($gp)
/* 026C */ lw     $a2, 0x14($s0)
/* 0270 */ addiu  $a3, $sp, 0xF8
/* 0274 */ addiu  $t9, $t9, %lo(camPathProject)
/* 0278 */ jalr   $t9
/* 027C */ nop
/* 0280 */ mtc1   $zero, $f2
/* 0284 */ lw     $gp, 0x38($sp)
/* 0288 */ mov.s  $f20, $f0
/* 028C */ c.lt.s $f0, $f2
/* 0290 */ lui    $at, 0x3F80
/* 0294 */ bc1fl  .L2A8
/* 0298 */ mtc1   $at, $f2
/* 029C */ b      .L2C0
/* 02A0 */ mov.s  $f20, $f2
/* 02A4 */ mtc1   $at, $f2
.L2A8:
/* 02A8 */ nop
/* 02AC */ c.lt.s $f2, $f0
/* 02B0 */ nop
/* 02B4 */ bc1f   .L2C0
/* 02B8 */ nop
/* 02BC */ mov.s  $f20, $f2
.L2C0:
/* 02C0 */ lw     $t9, GOT_curveEvalBSpline($gp)
/* 02C4 */ mfc1   $a1, $f20
/* 02C8 */ addiu  $a0, $sp, 0x90
/* 02CC */ jalr   $t9
/* 02D0 */ or     $a2, $zero, $zero
/* 02D4 */ lw     $gp, 0x38($sp)
/* 02D8 */ mfc1   $a1, $f20
/* 02DC */ swc1   $f0, 0x140($sp)
/* 02E0 */ lw     $t9, GOT_curveEvalBSpline($gp)
/* 02E4 */ addiu  $a0, $sp, 0x80
/* 02E8 */ or     $a2, $zero, $zero
/* 02EC */ jalr   $t9
/* 02F0 */ nop
/* 02F4 */ lw     $gp, 0x38($sp)
/* 02F8 */ mfc1   $a1, $f20
/* 02FC */ swc1   $f0, 0x13C($sp)
/* 0300 */ lw     $t9, GOT_curveEvalBSpline($gp)
/* 0304 */ addiu  $a0, $sp, 0x70
/* 0308 */ or     $a2, $zero, $zero
/* 030C */ jalr   $t9
/* 0310 */ nop
/* 0314 */ swc1   $f0, 0x138($sp)
/* 0318 */ lwc1   $f8, 0xC($s0)
/* 031C */ lwc1   $f6, 0x140($sp)
/* 0320 */ lwc1   $f16, 0x13C($sp)
/* 0324 */ lw     $t4, 0x118($sp)
/* 0328 */ sub.s  $f10, $f6, $f8
/* 032C */ lw     $gp, 0x38($sp)
/* 0330 */ swc1   $f10, 0x134($sp)
/* 0334 */ lwc1   $f18, 0x10($s0)
/* 0338 */ sub.s  $f4, $f16, $f18
/* 033C */ swc1   $f4, 0x130($sp)
/* 0340 */ lwc1   $f6, 0x14($s0)
/* 0344 */ sub.s  $f8, $f0, $f6
/* 0348 */ swc1   $f8, 0x12C($sp)
/* 034C */ lbu    $t5, 0x3B($t4)
/* 0350 */ andi   $t6, $t5, 0x1
/* 0354 */ beqz   $t6, .L384
/* 0358 */ nop
/* 035C */ lw     $t9, GOT_arctan2f($gp)
/* 0360 */ mov.s  $f12, $f10
/* 0364 */ lwc1   $f14, 0x12C($sp)
/* 0368 */ jalr   $t9
/* 036C */ nop
/* 0370 */ ori    $t9, $zero, 0x8000
/* 0374 */ subu   $t7, $t9, $v0
/* 0378 */ sh     $t7, 0x126($sp)
/* 037C */ b      .L3B4
/* 0380 */ lw     $gp, 0x38($sp)
.L384:
/* 0384 */ lw     $t9, GOT_curveEvalCatmullRom($gp)
/* 0388 */ mfc1   $a1, $f20
/* 038C */ addiu  $a0, $sp, 0xD0
/* 0390 */ jalr   $t9
/* 0394 */ or     $a2, $zero, $zero
/* 0398 */ trunc.w.s $f16, $f0
/* 039C */ ori    $at, $zero, 0x8000
/* 03A0 */ lw     $gp, 0x38($sp)
/* 03A4 */ mfc1   $t2, $f16
/* 03A8 */ nop
/* 03AC */ addu   $t3, $t2, $at
/* 03B0 */ sh     $t3, 0x126($sp)
.L3B4:
/* 03B4 */ lw     $t4, 0x118($sp)
/* 03B8 */ lbu    $v0, 0x3B($t4)
/* 03BC */ andi   $t5, $v0, 0x4
/* 03C0 */ beqz   $t5, .L3D4
/* 03C4 */ nop
/* 03C8 */ lh     $t6, 0x4($s0)
/* 03CC */ b      .L404
/* 03D0 */ sh     $t6, 0x122($sp)
.L3D4:
/* 03D4 */ lw     $t9, GOT_curveEvalCatmullRom($gp)
/* 03D8 */ mfc1   $a1, $f20
/* 03DC */ addiu  $a0, $sp, 0xB0
/* 03E0 */ jalr   $t9
/* 03E4 */ or     $a2, $zero, $zero
/* 03E8 */ trunc.w.s $f18, $f0
/* 03EC */ lw     $t8, 0x118($sp)
/* 03F0 */ lw     $gp, 0x38($sp)
/* 03F4 */ mfc1   $t7, $f18
/* 03F8 */ nop
/* 03FC */ sh     $t7, 0x122($sp)
/* 0400 */ lbu    $v0, 0x3B($t8)
.L404:
/* 0404 */ andi   $t0, $v0, 0x2
/* 0408 */ beqz   $t0, .L48C
/* 040C */ lwc1   $f4, 0x134($sp)
/* 0410 */ mul.s  $f6, $f4, $f4
/* 0414 */ lwc1   $f8, 0x12C($sp)
/* 0418 */ lw     $t9, GOT_sqrtf($gp)
/* 041C */ mul.s  $f10, $f8, $f8
/* 0420 */ jalr   $t9
/* 0424 */ add.s  $f12, $f6, $f10
/* 0428 */ lw     $gp, 0x38($sp)
/* 042C */ lwc1   $f12, 0x130($sp)
/* 0430 */ mov.s  $f14, $f0
/* 0434 */ lw     $t9, GOT_arctan2f($gp)
/* 0438 */ jalr   $t9
/* 043C */ nop
/* 0440 */ lw     $gp, 0x38($sp)
/* 0444 */ sll    $s0, $v0, 16
/* 0448 */ sra    $t1, $s0, 16
/* 044C */ lw     $t9, GOT_curveEvalCatmullRom($gp)
/* 0450 */ mfc1   $a1, $f20
/* 0454 */ or     $s0, $t1, $zero
/* 0458 */ addiu  $a0, $sp, 0xC0
/* 045C */ jalr   $t9
/* 0460 */ or     $a2, $zero, $zero
/* 0464 */ mtc1   $s0, $f16
/* 0468 */ lw     $gp, 0x38($sp)
/* 046C */ cvt.s.w $f18, $f16
/* 0470 */ sub.s  $f4, $f18, $f0
/* 0474 */ trunc.w.s $f8, $f4
/* 0478 */ mfc1   $s0, $f8
/* 047C */ nop
/* 0480 */ sll    $t3, $s0, 16
/* 0484 */ b      .L4B8
/* 0488 */ sra    $s0, $t3, 16
.L48C:
/* 048C */ lw     $t9, GOT_curveEvalCatmullRom($gp)
/* 0490 */ mfc1   $a1, $f20
/* 0494 */ addiu  $a0, $sp, 0xC0
/* 0498 */ jalr   $t9
/* 049C */ or     $a2, $zero, $zero
/* 04A0 */ trunc.w.s $f6, $f0
/* 04A4 */ lw     $gp, 0x38($sp)
/* 04A8 */ mfc1   $s0, $f6
/* 04AC */ nop
/* 04B0 */ sll    $t6, $s0, 16
/* 04B4 */ sra    $s0, $t6, 16
.L4B8:
/* 04B8 */ lw     $t9, GOT_curveEvalBSpline($gp)
/* 04BC */ mfc1   $a1, $f20
/* 04C0 */ addiu  $a0, $sp, 0xA0
/* 04C4 */ jalr   $t9
/* 04C8 */ or     $a2, $zero, $zero
/* 04CC */ lwc1   $f10, 0x140($sp)
/* 04D0 */ lwc1   $f16, 0x13C($sp)
/* 04D4 */ lwc1   $f18, 0x138($sp)
/* 04D8 */ lw     $t7, 0x150($sp)
/* 04DC */ swc1   $f10, 0x108($sp)
/* 04E0 */ swc1   $f16, 0x10C($sp)
/* 04E4 */ swc1   $f18, 0x110($sp)
/* 04E8 */ lbu    $t8, 0x4($t7)
/* 04EC */ lw     $gp, 0x38($sp)
/* 04F0 */ mov.s  $f2, $f0
/* 04F4 */ bnez   $t8, .L534
/* 04F8 */ lw     $t0, 0x14C($sp)
/* 04FC */ addiu  $at, $zero, 0x3
/* 0500 */ beq    $t0, $at, .L534
/* 0504 */ lw     $a0, 0x148($sp)
/* 0508 */ lw     $t9, GOT_text($gp)
/* 050C */ lh     $t1, 0x122($sp)
/* 0510 */ addiu  $a1, $sp, 0x108
/* 0514 */ addiu  $t9, $t9, %lo(camPathStartFlight)
/* 0518 */ lh     $a2, 0x126($sp)
/* 051C */ or     $a3, $s0, $zero
/* 0520 */ swc1   $f2, 0x14($sp)
/* 0524 */ jalr   $t9
/* 0528 */ sw     $t1, 0x10($sp)
/* 052C */ b      .L568
/* 0530 */ lw     $gp, 0x38($sp)
.L534:
/* 0534 */ lw     $v0, 0x148($sp)
/* 0538 */ lwc1   $f4, 0x140($sp)
/* 053C */ swc1   $f4, 0xC($v0)
/* 0540 */ lwc1   $f8, 0x13C($sp)
/* 0544 */ swc1   $f8, 0x10($v0)
/* 0548 */ lwc1   $f6, 0x138($sp)
/* 054C */ swc1   $f6, 0x14($v0)
/* 0550 */ lh     $t2, 0x126($sp)
/* 0554 */ sh     $s0, 0x2($v0)
/* 0558 */ sh     $t2, 0x0($v0)
/* 055C */ lh     $t3, 0x122($sp)
/* 0560 */ swc1   $f0, 0xB0($v0)
/* 0564 */ sh     $t3, 0x4($v0)
.L568:
/* 0568 */ lw     $t4, 0x0($s1)
/* 056C */ swc1   $f20, 0x58($t4)
/* 0570 */ lw     $ra, 0x3C($sp)
/* 0574 */ ldc1   $f20, 0x28($sp)
/* 0578 */ lw     $s0, 0x30($sp)
/* 057C */ lw     $s1, 0x34($sp)
/* 0580 */ jr     $ra
/* 0584 */ addiu  $sp, $sp, 0x148

# Per frame: place and angles on the camera path for the player's place on the other path.
# export 1
glabel camPathUpdate
/* 0588 */ lui    $gp, 0x0
/* 058C */ ori    $gp, $gp, 0x0
/* 0590 */ nop
/* 0594 */ addiu  $sp, $sp, -0x108
/* 0598 */ sw     $s0, 0x28($sp)
/* 059C */ lw     $s0, GOT_bss($gp)
/* 05A0 */ sw     $s1, 0x2C($sp)
/* 05A4 */ or     $s1, $a0, $zero
/* 05A8 */ sw     $ra, 0x34($sp)
/* 05AC */ sw     $gp, 0x30($sp)
/* 05B0 */ addiu  $s0, $s0, %lo(bss_0)
/* 05B4 */ lw     $t6, 0x0($s0)
/* 05B8 */ lbu    $t7, 0x65($t6)
/* 05BC */ beqz   $t7, .L604
/* 05C0 */ nop
/* 05C4 */ lw     $t9, GOT_gDLL_camcontrol($gp)
/* 05C8 */ addiu  $t8, $zero, 0xFF
/* 05CC */ sw     $t8, 0x18($sp)
/* 05D0 */ lw     $t9, 0x0($t9)
/* 05D4 */ sw     $zero, 0x10($sp)
/* 05D8 */ sw     $zero, 0x14($sp)
/* 05DC */ lw     $t0, 0x0($t9)
/* 05E0 */ addiu  $a0, $zero, 0x54
/* 05E4 */ or     $a1, $zero, $zero
/* 05E8 */ lw     $t9, 0x1C($t0)  # gDLL_camcontrol[6]
/* 05EC */ addiu  $a2, $zero, 0x1
/* 05F0 */ or     $a3, $zero, $zero
/* 05F4 */ jalr   $t9
/* 05F8 */ nop
/* 05FC */ b      .LDDC
/* 0600 */ lw     $gp, 0x30($sp)
.L604:
/* 0604 */ lw     $t9, GOT_joyGetPressed($gp)
/* 0608 */ lw     $t1, 0xA0($s1)
/* 060C */ or     $a0, $zero, $zero
/* 0610 */ jalr   $t9
/* 0614 */ sw     $t1, 0x4C($sp)
/* 0618 */ lw     $gp, 0x30($sp)
/* 061C */ sw     $v0, 0x50($sp)
/* 0620 */ lw     $t2, 0x0($s0)
/* 0624 */ lw     $t3, GOT_gDLL_curves($gp)
/* 0628 */ lw     $a0, 0xC($t2)
/* 062C */ lw     $t3, 0x0($t3)
/* 0630 */ lw     $t4, 0x0($t3)
/* 0634 */ lw     $t9, 0x1C($t4)  # gDLL_curves[6]
/* 0638 */ jalr   $t9
/* 063C */ nop
/* 0640 */ lw     $gp, 0x30($sp)
/* 0644 */ sw     $v0, 0xD4($sp)
/* 0648 */ lw     $t5, 0x0($s0)
/* 064C */ lw     $t6, GOT_gDLL_curves($gp)
/* 0650 */ lw     $a0, 0x8($t5)
/* 0654 */ lw     $t6, 0x0($t6)
/* 0658 */ lw     $t7, 0x0($t6)
/* 065C */ lw     $t9, 0x1C($t7)  # gDLL_curves[6]
/* 0660 */ jalr   $t9
/* 0664 */ nop
/* 0668 */ lw     $gp, 0x30($sp)
/* 066C */ lw     $t8, 0x0($s0)
/* 0670 */ or     $a0, $v0, $zero
/* 0674 */ lw     $t9, GOT_text($gp)
/* 0678 */ addiu  $a1, $sp, 0xD8
/* 067C */ lw     $a2, 0x4($t8)
/* 0680 */ addiu  $t9, $t9, %lo(camPathGetNeighbours)
/* 0684 */ jalr   $t9
/* 0688 */ nop
/* 068C */ lw     $gp, 0x30($sp)
/* 0690 */ lw     $t0, 0x0($s0)
/* 0694 */ lw     $a0, 0xD4($sp)
/* 0698 */ lw     $t9, GOT_text($gp)
/* 069C */ addiu  $a1, $sp, 0xE8
/* 06A0 */ lw     $a2, 0x4($t0)
/* 06A4 */ addiu  $t9, $t9, %lo(camPathGetNeighbours)
/* 06A8 */ jalr   $t9
/* 06AC */ nop
/* 06B0 */ lw     $gp, 0x30($sp)
/* 06B4 */ addiu  $t1, $sp, 0x88
/* 06B8 */ addiu  $t2, $sp, 0x78
/* 06BC */ lw     $t9, GOT_text($gp)
/* 06C0 */ addiu  $t3, $sp, 0x68
/* 06C4 */ addiu  $t4, $sp, 0x58
/* 06C8 */ addiu  $t9, $t9, %lo(camPathGetSplines)
/* 06CC */ sw     $t4, 0x1C($sp)
/* 06D0 */ sw     $t3, 0x18($sp)
/* 06D4 */ sw     $t2, 0x14($sp)
/* 06D8 */ sw     $t1, 0x10($sp)
/* 06DC */ addiu  $a0, $sp, 0xD8
/* 06E0 */ addiu  $a1, $sp, 0xB8
/* 06E4 */ addiu  $a2, $sp, 0xA8
/* 06E8 */ jalr   $t9
/* 06EC */ addiu  $a3, $sp, 0x98
/* 06F0 */ lw     $gp, 0x30($sp)
/* 06F4 */ lw     $v0, 0x4C($sp)
/* 06F8 */ addiu  $a3, $sp, 0xE8
/* 06FC */ lw     $t9, GOT_text($gp)
/* 0700 */ lwc1   $f12, 0xC($v0)
/* 0704 */ lwc1   $f14, 0x10($v0)
/* 0708 */ addiu  $t9, $t9, %lo(camPathProject)
/* 070C */ jalr   $t9
/* 0710 */ lw     $a2, 0x14($v0)
/* 0714 */ mtc1   $zero, $f12
/* 0718 */ lw     $gp, 0x30($sp)
/* 071C */ mov.s  $f2, $f0
/* 0720 */ c.lt.s $f0, $f12
/* 0724 */ nop
/* 0728 */ bc1fl  .L888
/* 072C */ lui    $at, 0x3F80
/* 0730 */ lw     $t5, 0xE8($sp)
/* 0734 */ bltzl  $t5, .L87C
/* 0738 */ swc1   $f12, 0x104($sp)
/* 073C */ lw     $t6, 0x0($s0)
/* 0740 */ lw     $t9, GOT_gDLL_curves($gp)
/* 0744 */ sw     $t5, 0xC($t6)
/* 0748 */ lw     $t9, 0x0($t9)
/* 074C */ lw     $t7, 0x0($s0)
/* 0750 */ lw     $t8, 0x0($t9)
/* 0754 */ lw     $a0, 0xC($t7)
/* 0758 */ lw     $t9, 0x1C($t8)  # gDLL_curves[6]
/* 075C */ jalr   $t9
/* 0760 */ nop
/* 0764 */ lw     $gp, 0x30($sp)
/* 0768 */ lw     $t0, 0x0($s0)
/* 076C */ or     $a0, $v0, $zero
/* 0770 */ lw     $t9, GOT_text($gp)
/* 0774 */ addiu  $a1, $sp, 0xE8
/* 0778 */ lw     $a2, 0x4($t0)
/* 077C */ addiu  $t9, $t9, %lo(camPathGetNeighbours)
/* 0780 */ jalr   $t9
/* 0784 */ nop
/* 0788 */ lw     $t1, 0xD8($sp)
/* 078C */ lw     $gp, 0x30($sp)
/* 0790 */ bltzl  $t1, .L870
/* 0794 */ mtc1   $zero, $f10
/* 0798 */ lw     $t2, 0x0($s0)
/* 079C */ lw     $t4, GOT_gDLL_curves($gp)
/* 07A0 */ sw     $t1, 0x8($t2)
/* 07A4 */ lw     $t4, 0x0($t4)
/* 07A8 */ lw     $t3, 0x0($s0)
/* 07AC */ lw     $t5, 0x0($t4)
/* 07B0 */ lw     $a0, 0x8($t3)
/* 07B4 */ lw     $t9, 0x1C($t5)  # gDLL_curves[6]
/* 07B8 */ jalr   $t9
/* 07BC */ nop
/* 07C0 */ lw     $gp, 0x30($sp)
/* 07C4 */ lw     $t6, 0x0($s0)
/* 07C8 */ or     $a0, $v0, $zero
/* 07CC */ lw     $t9, GOT_text($gp)
/* 07D0 */ addiu  $a1, $sp, 0xD8
/* 07D4 */ lw     $a2, 0x4($t6)
/* 07D8 */ addiu  $t9, $t9, %lo(camPathGetNeighbours)
/* 07DC */ jalr   $t9
/* 07E0 */ nop
/* 07E4 */ lw     $gp, 0x30($sp)
/* 07E8 */ addiu  $t7, $sp, 0x88
/* 07EC */ addiu  $t8, $sp, 0x78
/* 07F0 */ lw     $t9, GOT_text($gp)
/* 07F4 */ addiu  $t0, $sp, 0x68
/* 07F8 */ addiu  $t1, $sp, 0x58
/* 07FC */ addiu  $t9, $t9, %lo(camPathGetSplines)
/* 0800 */ sw     $t1, 0x1C($sp)
/* 0804 */ sw     $t0, 0x18($sp)
/* 0808 */ sw     $t8, 0x14($sp)
/* 080C */ sw     $t7, 0x10($sp)
/* 0810 */ addiu  $a0, $sp, 0xD8
/* 0814 */ addiu  $a1, $sp, 0xB8
/* 0818 */ addiu  $a2, $sp, 0xA8
/* 081C */ jalr   $t9
/* 0820 */ addiu  $a3, $sp, 0x98
/* 0824 */ lw     $gp, 0x30($sp)
/* 0828 */ lw     $v0, 0x4C($sp)
/* 082C */ addiu  $a3, $sp, 0xE8
/* 0830 */ lw     $t9, GOT_text($gp)
/* 0834 */ lwc1   $f12, 0xC($v0)
/* 0838 */ lwc1   $f14, 0x10($v0)
/* 083C */ addiu  $t9, $t9, %lo(camPathProject)
/* 0840 */ jalr   $t9
/* 0844 */ lw     $a2, 0x14($v0)
/* 0848 */ lw     $v0, 0x0($s0)
/* 084C */ swc1   $f0, 0x104($sp)
/* 0850 */ lui    $at, 0x3F80
/* 0854 */ mtc1   $at, $f6
/* 0858 */ lwc1   $f4, 0x58($v0)
/* 085C */ lw     $gp, 0x30($sp)
/* 0860 */ add.s  $f8, $f4, $f6
/* 0864 */ b      .L87C
/* 0868 */ swc1   $f8, 0x58($v0)
/* 086C */ mtc1   $zero, $f10
.L870:
/* 0870 */ b      .L87C
/* 0874 */ swc1   $f10, 0x104($sp)
/* 0878 */ swc1   $f12, 0x104($sp)
.L87C:
/* 087C */ b      .LA14
/* 0880 */ lwc1   $f2, 0x104($sp)
/* 0884 */ lui    $at, 0x3F80
.L888:
/* 0888 */ mtc1   $at, $f12
/* 088C */ nop
/* 0890 */ c.lt.s $f12, $f0
/* 0894 */ nop
/* 0898 */ bc1fl  .LA18
/* 089C */ lw     $v0, 0x0($s0)
/* 08A0 */ lw     $t2, 0xF0($sp)
/* 08A4 */ swc1   $f2, 0x104($sp)
/* 08A8 */ lw     $t3, 0xF4($sp)
/* 08AC */ bltzl  $t2, .LA10
/* 08B0 */ swc1   $f12, 0x104($sp)
/* 08B4 */ bltzl  $t3, .LA10
/* 08B8 */ swc1   $f12, 0x104($sp)
/* 08BC */ lw     $t4, 0x0($s0)
/* 08C0 */ lw     $t9, GOT_gDLL_curves($gp)
/* 08C4 */ sw     $t2, 0xC($t4)
/* 08C8 */ lw     $t9, 0x0($t9)
/* 08CC */ lw     $t5, 0x0($s0)
/* 08D0 */ lw     $t6, 0x0($t9)
/* 08D4 */ lw     $a0, 0xC($t5)
/* 08D8 */ lw     $t9, 0x1C($t6)  # gDLL_curves[6]
/* 08DC */ jalr   $t9
/* 08E0 */ nop
/* 08E4 */ lw     $gp, 0x30($sp)
/* 08E8 */ lw     $t7, 0x0($s0)
/* 08EC */ or     $a0, $v0, $zero
/* 08F0 */ lw     $t9, GOT_text($gp)
/* 08F4 */ addiu  $a1, $sp, 0xE8
/* 08F8 */ lw     $a2, 0x4($t7)
/* 08FC */ addiu  $t9, $t9, %lo(camPathGetNeighbours)
/* 0900 */ jalr   $t9
/* 0904 */ nop
/* 0908 */ lw     $t8, 0xE0($sp)
/* 090C */ lw     $gp, 0x30($sp)
/* 0910 */ lw     $t0, 0xE4($sp)
/* 0914 */ bltz   $t8, .L9F8
/* 0918 */ lui    $at, 0x3F80
/* 091C */ bltzl  $t0, .L9FC
/* 0920 */ mtc1   $at, $f6
/* 0924 */ lw     $t1, 0x0($s0)
/* 0928 */ lw     $t2, GOT_gDLL_curves($gp)
/* 092C */ sw     $t8, 0x8($t1)
/* 0930 */ lw     $t2, 0x0($t2)
/* 0934 */ lw     $t3, 0x0($s0)
/* 0938 */ lw     $t4, 0x0($t2)
/* 093C */ lw     $a0, 0x8($t3)
/* 0940 */ lw     $t9, 0x1C($t4)  # gDLL_curves[6]
/* 0944 */ jalr   $t9
/* 0948 */ nop
/* 094C */ lw     $gp, 0x30($sp)
/* 0950 */ lw     $t5, 0x0($s0)
/* 0954 */ or     $a0, $v0, $zero
/* 0958 */ lw     $t9, GOT_text($gp)
/* 095C */ addiu  $a1, $sp, 0xD8
/* 0960 */ lw     $a2, 0x4($t5)
/* 0964 */ addiu  $t9, $t9, %lo(camPathGetNeighbours)
/* 0968 */ jalr   $t9
/* 096C */ nop
/* 0970 */ lw     $gp, 0x30($sp)
/* 0974 */ addiu  $t6, $sp, 0x88
/* 0978 */ addiu  $t7, $sp, 0x78
/* 097C */ lw     $t9, GOT_text($gp)
/* 0980 */ addiu  $t0, $sp, 0x68
/* 0984 */ addiu  $t8, $sp, 0x58
/* 0988 */ addiu  $t9, $t9, %lo(camPathGetSplines)
/* 098C */ sw     $t8, 0x1C($sp)
/* 0990 */ sw     $t0, 0x18($sp)
/* 0994 */ sw     $t7, 0x14($sp)
/* 0998 */ sw     $t6, 0x10($sp)
/* 099C */ addiu  $a0, $sp, 0xD8
/* 09A0 */ addiu  $a1, $sp, 0xB8
/* 09A4 */ addiu  $a2, $sp, 0xA8
/* 09A8 */ jalr   $t9
/* 09AC */ addiu  $a3, $sp, 0x98
/* 09B0 */ lw     $gp, 0x30($sp)
/* 09B4 */ lw     $t1, 0x4C($sp)
/* 09B8 */ addiu  $a3, $sp, 0xE8
/* 09BC */ lw     $t9, GOT_text($gp)
/* 09C0 */ lwc1   $f12, 0xC($t1)
/* 09C4 */ lwc1   $f14, 0x10($t1)
/* 09C8 */ addiu  $t9, $t9, %lo(camPathProject)
/* 09CC */ jalr   $t9
/* 09D0 */ lw     $a2, 0x14($t1)
/* 09D4 */ lw     $v0, 0x0($s0)
/* 09D8 */ swc1   $f0, 0x104($sp)
/* 09DC */ lui    $at, 0x3F80
/* 09E0 */ mtc1   $at, $f18
/* 09E4 */ lwc1   $f16, 0x58($v0)
/* 09E8 */ lw     $gp, 0x30($sp)
/* 09EC */ sub.s  $f4, $f16, $f18
/* 09F0 */ b      .LA04
/* 09F4 */ swc1   $f4, 0x58($v0)
.L9F8:
/* 09F8 */ mtc1   $at, $f6
.L9FC:
/* 09FC */ nop
/* 0A00 */ swc1   $f6, 0x104($sp)
.LA04:
/* 0A04 */ b      .LA14
/* 0A08 */ lwc1   $f2, 0x104($sp)
/* 0A0C */ swc1   $f12, 0x104($sp)
.LA10:
/* 0A10 */ lwc1   $f2, 0x104($sp)
.LA14:
/* 0A14 */ lw     $v0, 0x0($s0)
.LA18:
/* 0A18 */ lw     $at, GOT_ro($gp)
/* 0A1C */ addiu  $a0, $sp, 0xB8
/* 0A20 */ lwc1   $f0, 0x58($v0)
/* 0A24 */ lwc1   $f10, %lo(ro_34)($at)
/* 0A28 */ or     $a2, $zero, $zero
/* 0A2C */ sub.s  $f8, $f2, $f0
/* 0A30 */ mul.s  $f16, $f8, $f10
/* 0A34 */ add.s  $f2, $f0, $f16
/* 0A38 */ swc1   $f2, 0x58($v0)
/* 0A3C */ lw     $t9, GOT_curveEvalBSpline($gp)
/* 0A40 */ mfc1   $a1, $f2
/* 0A44 */ swc1   $f2, 0x104($sp)
/* 0A48 */ jalr   $t9
/* 0A4C */ nop
/* 0A50 */ lw     $gp, 0x30($sp)
/* 0A54 */ swc1   $f0, 0xC($s1)
/* 0A58 */ lw     $a1, 0x104($sp)
/* 0A5C */ lw     $t9, GOT_curveEvalBSpline($gp)
/* 0A60 */ addiu  $a0, $sp, 0xA8
/* 0A64 */ or     $a2, $zero, $zero
/* 0A68 */ jalr   $t9
/* 0A6C */ nop
/* 0A70 */ lw     $gp, 0x30($sp)
/* 0A74 */ swc1   $f0, 0x10($s1)
/* 0A78 */ lw     $a1, 0x104($sp)
/* 0A7C */ lw     $t9, GOT_curveEvalBSpline($gp)
/* 0A80 */ addiu  $a0, $sp, 0x98
/* 0A84 */ or     $a2, $zero, $zero
/* 0A88 */ jalr   $t9
/* 0A8C */ nop
/* 0A90 */ lw     $gp, 0x30($sp)
/* 0A94 */ swc1   $f0, 0x14($s1)
/* 0A98 */ lw     $t3, 0x0($s0)
/* 0A9C */ lw     $t2, GOT_gDLL_curves($gp)
/* 0AA0 */ lw     $a0, 0x8($t3)
/* 0AA4 */ lw     $t2, 0x0($t2)
/* 0AA8 */ lw     $t4, 0x0($t2)
/* 0AAC */ lw     $t9, 0x1C($t4)  # gDLL_curves[6]
/* 0AB0 */ jalr   $t9
/* 0AB4 */ nop
/* 0AB8 */ lbu    $t5, 0x3B($v0)
/* 0ABC */ lw     $gp, 0x30($sp)
/* 0AC0 */ addiu  $a0, $sp, 0x88
/* 0AC4 */ andi   $v1, $t5, 0xFF
/* 0AC8 */ andi   $t6, $v1, 0x1
/* 0ACC */ sw     $t6, 0x40($sp)
/* 0AD0 */ bnez   $t6, .LB0C
/* 0AD4 */ sb     $t5, 0xCB($sp)
/* 0AD8 */ lw     $t9, GOT_curveEvalCatmullRom($gp)
/* 0ADC */ lw     $a1, 0x104($sp)
/* 0AE0 */ or     $a2, $zero, $zero
/* 0AE4 */ jalr   $t9
/* 0AE8 */ sw     $v1, 0x44($sp)
/* 0AEC */ trunc.w.s $f18, $f0
/* 0AF0 */ ori    $at, $zero, 0x8000
/* 0AF4 */ lw     $gp, 0x30($sp)
/* 0AF8 */ lw     $v1, 0x44($sp)
/* 0AFC */ mfc1   $t3, $f18
/* 0B00 */ nop
/* 0B04 */ addu   $t2, $t3, $at
/* 0B08 */ sh     $t2, 0x0($s1)
.LB0C:
/* 0B0C */ andi   $t4, $v1, 0x2
/* 0B10 */ bnez   $t4, .LB48
/* 0B14 */ sw     $t4, 0x3C($sp)
/* 0B18 */ lw     $t9, GOT_curveEvalCatmullRom($gp)
/* 0B1C */ addiu  $a0, $sp, 0x78
/* 0B20 */ lw     $a1, 0x104($sp)
/* 0B24 */ or     $a2, $zero, $zero
/* 0B28 */ jalr   $t9
/* 0B2C */ sw     $v1, 0x44($sp)
/* 0B30 */ trunc.w.s $f4, $f0
/* 0B34 */ lw     $gp, 0x30($sp)
/* 0B38 */ lw     $v1, 0x44($sp)
/* 0B3C */ mfc1   $t6, $f4
/* 0B40 */ nop
/* 0B44 */ sh     $t6, 0x2($s1)
.LB48:
/* 0B48 */ andi   $t7, $v1, 0x4
/* 0B4C */ bnez   $t7, .LB7C
/* 0B50 */ sw     $t7, 0x38($sp)
/* 0B54 */ lw     $t9, GOT_curveEvalCatmullRom($gp)
/* 0B58 */ addiu  $a0, $sp, 0x68
/* 0B5C */ lw     $a1, 0x104($sp)
/* 0B60 */ jalr   $t9
/* 0B64 */ or     $a2, $zero, $zero
/* 0B68 */ trunc.w.s $f6, $f0
/* 0B6C */ lw     $gp, 0x30($sp)
/* 0B70 */ mfc1   $t1, $f6
/* 0B74 */ nop
/* 0B78 */ sh     $t1, 0x4($s1)
.LB7C:
/* 0B7C */ lw     $t9, GOT_curveEvalBSpline($gp)
/* 0B80 */ addiu  $a0, $sp, 0x58
/* 0B84 */ lw     $a1, 0x104($sp)
/* 0B88 */ jalr   $t9
/* 0B8C */ or     $a2, $zero, $zero
/* 0B90 */ lw     $gp, 0x30($sp)
/* 0B94 */ swc1   $f0, 0xB0($s1)
/* 0B98 */ lw     $t3, 0x0($s0)
/* 0B9C */ lbu    $t2, 0x64($t3)
/* 0BA0 */ bnel   $t2, $zero, .LBD8
/* 0BA4 */ lw     $a0, 0x4C($sp)
/* 0BA8 */ lw     $t9, GOT_text($gp)
/* 0BAC */ or     $a0, $s1, $zero
/* 0BB0 */ lbu    $a1, 0xCB($sp)
/* 0BB4 */ addiu  $t9, $t9, %lo(camPathFly)
/* 0BB8 */ jalr   $t9
/* 0BBC */ nop
/* 0BC0 */ beqz   $v0, .LBD4
/* 0BC4 */ lw     $gp, 0x30($sp)
/* 0BC8 */ lw     $t9, 0x0($s0)
/* 0BCC */ addiu  $t4, $zero, 0x1
/* 0BD0 */ sb     $t4, 0x64($t9)
.LBD4:
/* 0BD4 */ lw     $a0, 0x4C($sp)
.LBD8:
/* 0BD8 */ lwc1   $f8, 0xC($s1)
/* 0BDC */ lw     $t5, 0x40($sp)
/* 0BE0 */ lwc1   $f10, 0xC($a0)
/* 0BE4 */ sub.s  $f16, $f8, $f10
/* 0BE8 */ swc1   $f16, 0x100($sp)
/* 0BEC */ lwc1   $f18, 0x10($s1)
/* 0BF0 */ lwc1   $f4, 0x10($a0)
/* 0BF4 */ sub.s  $f6, $f18, $f4
/* 0BF8 */ swc1   $f6, 0xFC($sp)
/* 0BFC */ lwc1   $f8, 0x14($s1)
/* 0C00 */ lwc1   $f10, 0x14($a0)
/* 0C04 */ beqz   $t5, .LC38
/* 0C08 */ sub.s  $f14, $f8, $f10
/* 0C0C */ lw     $t9, GOT_arctan2f($gp)
/* 0C10 */ lwc1   $f12, 0x100($sp)
/* 0C14 */ swc1   $f14, 0xF8($sp)
/* 0C18 */ jalr   $t9
/* 0C1C */ nop
/* 0C20 */ ori    $t6, $zero, 0x8000
/* 0C24 */ subu   $t7, $t6, $v0
/* 0C28 */ lw     $gp, 0x30($sp)
/* 0C2C */ lwc1   $f14, 0xF8($sp)
/* 0C30 */ sh     $t7, 0x0($s1)
/* 0C34 */ lw     $a0, 0x4C($sp)
.LC38:
/* 0C38 */ lw     $t0, 0x3C($sp)
/* 0C3C */ lwc1   $f16, 0x100($sp)
/* 0C40 */ beql   $t0, $zero, .LD14
/* 0C44 */ lw     $t5, 0x38($sp)
/* 0C48 */ mul.s  $f18, $f16, $f16
/* 0C4C */ lw     $t9, GOT_sqrtf($gp)
/* 0C50 */ mul.s  $f4, $f14, $f14
/* 0C54 */ jalr   $t9
/* 0C58 */ add.s  $f12, $f18, $f4
/* 0C5C */ lw     $gp, 0x30($sp)
/* 0C60 */ lwc1   $f12, 0xFC($sp)
/* 0C64 */ mov.s  $f14, $f0
/* 0C68 */ lw     $t9, GOT_arctan2f($gp)
/* 0C6C */ jalr   $t9
/* 0C70 */ nop
/* 0C74 */ lw     $gp, 0x30($sp)
/* 0C78 */ addiu  $a0, $sp, 0x78
/* 0C7C */ lw     $a1, 0x104($sp)
/* 0C80 */ lw     $t9, GOT_curveEvalCatmullRom($gp)
/* 0C84 */ or     $a2, $zero, $zero
/* 0C88 */ sw     $v0, 0x54($sp)
/* 0C8C */ jalr   $t9
/* 0C90 */ nop
/* 0C94 */ lw     $v1, 0x54($sp)
/* 0C98 */ lh     $v0, 0x2($s1)
/* 0C9C */ ori    $at, $zero, 0x8001
/* 0CA0 */ mtc1   $v1, $f6
/* 0CA4 */ andi   $t8, $v0, 0xFFFF
/* 0CA8 */ mtc1   $t8, $f16
/* 0CAC */ cvt.s.w $f8, $f6
/* 0CB0 */ lw     $gp, 0x30($sp)
/* 0CB4 */ cvt.s.w $f18, $f16
/* 0CB8 */ sub.s  $f10, $f8, $f0
/* 0CBC */ sub.s  $f4, $f10, $f18
/* 0CC0 */ trunc.w.s $f6, $f4
/* 0CC4 */ mfc1   $v1, $f6
/* 0CC8 */ nop
/* 0CCC */ slt    $at, $v1, $at
/* 0CD0 */ bnez   $at, .LCE0
/* 0CD4 */ lui    $at, 0xFFFF
/* 0CD8 */ ori    $at, $at, 0x1
/* 0CDC */ addu   $v1, $v1, $at
.LCE0:
/* 0CE0 */ slti   $at, $v1, -0x8000
/* 0CE4 */ beqz   $at, .LCF0
/* 0CE8 */ ori    $at, $zero, 0xFFFF
/* 0CEC */ addu   $v1, $v1, $at
.LCF0:
/* 0CF0 */ lw     $t3, GOT_D_8008C950($gp)
/* 0CF4 */ lbu    $t3, 0x0($t3)
/* 0CF8 */ multu  $v1, $t3
/* 0CFC */ mflo   $t2
/* 0D00 */ sra    $t4, $t2, 3
/* 0D04 */ addu   $t9, $v0, $t4
/* 0D08 */ sh     $t9, 0x2($s1)
/* 0D0C */ lw     $a0, 0x4C($sp)
/* 0D10 */ lw     $t5, 0x38($sp)
.LD14:
/* 0D14 */ beql   $t5, $zero, .LD74
/* 0D18 */ lw     $t2, 0x50($sp)
/* 0D1C */ lh     $t6, 0x4($a0)
/* 0D20 */ lh     $v0, 0x4($s1)
/* 0D24 */ ori    $at, $zero, 0x8001
/* 0D28 */ andi   $t7, $t6, 0xFFFF
/* 0D2C */ subu   $v1, $v0, $t7
/* 0D30 */ slt    $at, $v1, $at
/* 0D34 */ bnez   $at, .LD44
/* 0D38 */ lui    $at, 0xFFFF
/* 0D3C */ ori    $at, $at, 0x1
/* 0D40 */ addu   $v1, $v1, $at
.LD44:
/* 0D44 */ slti   $at, $v1, -0x8000
/* 0D48 */ beqz   $at, .LD54
/* 0D4C */ ori    $at, $zero, 0xFFFF
/* 0D50 */ addu   $v1, $v1, $at
.LD54:
/* 0D54 */ lw     $t0, GOT_D_8008C950($gp)
/* 0D58 */ lbu    $t0, 0x0($t0)
/* 0D5C */ multu  $v1, $t0
/* 0D60 */ mflo   $t8
/* 0D64 */ sra    $t1, $t8, 3
/* 0D68 */ addu   $t3, $v0, $t1
/* 0D6C */ sh     $t3, 0x4($s1)
/* 0D70 */ lw     $t2, 0x50($sp)
.LD74:
/* 0D74 */ andi   $t4, $t2, 0x2000
/* 0D78 */ beql   $t4, $zero, .LDA8
/* 0D7C */ lw     $t5, 0x0($s0)
/* 0D80 */ lw     $v0, 0x110($s1)
/* 0D84 */ beql   $v0, $zero, .LDA8
/* 0D88 */ lw     $t5, 0x0($s0)
/* 0D8C */ lw     $t9, 0x10C($s1)
/* 0D90 */ bnel   $t9, $zero, .LDA4
/* 0D94 */ sw     $zero, 0x10C($s1)
/* 0D98 */ b      .LDA4
/* 0D9C */ sw     $v0, 0x10C($s1)
/* 0DA0 */ sw     $zero, 0x10C($s1)
.LDA4:
/* 0DA4 */ lw     $t5, 0x0($s0)
.LDA8:
/* 0DA8 */ lw     $v0, 0x0($t5)
/* 0DAC */ beql   $v0, $zero, .LDE0
/* 0DB0 */ lw     $ra, 0x34($sp)
/* 0DB4 */ lwc1   $f8, 0xC($s1)
/* 0DB8 */ swc1   $f8, 0xC($v0)
/* 0DBC */ lw     $t6, 0x0($s0)
/* 0DC0 */ lwc1   $f16, 0x10($s1)
/* 0DC4 */ lw     $t7, 0x0($t6)
/* 0DC8 */ swc1   $f16, 0x10($t7)
/* 0DCC */ lw     $t0, 0x0($s0)
/* 0DD0 */ lwc1   $f10, 0x14($s1)
/* 0DD4 */ lw     $t8, 0x0($t0)
/* 0DD8 */ swc1   $f10, 0x14($t8)
.LDDC:
/* 0DDC */ lw     $ra, 0x34($sp)
.LDE0:
/* 0DE0 */ lw     $s0, 0x28($sp)
/* 0DE4 */ lw     $s1, 0x2C($sp)
/* 0DE8 */ jr     $ra
/* 0DEC */ addiu  $sp, $sp, 0x108

# Frees the record.
# export 2
glabel camPathEnd
/* 0DF0 */ lui    $gp, 0x0
/* 0DF4 */ ori    $gp, $gp, 0x0
/* 0DF8 */ nop
/* 0DFC */ addiu  $sp, $sp, -0x20
/* 0E00 */ sw     $ra, 0x1C($sp)
/* 0E04 */ sw     $gp, 0x18($sp)
/* 0E08 */ sw     $a0, 0x20($sp)
/* 0E0C */ lw     $t9, GOT_mmFree($gp)
/* 0E10 */ lw     $a0, GOT_bss($gp)
/* 0E14 */ jalr   $t9
/* 0E18 */ lw     $a0, %lo(bss_0)($a0)
/* 0E1C */ lw     $gp, 0x18($sp)
/* 0E20 */ lw     $ra, 0x1C($sp)
/* 0E24 */ addiu  $sp, $sp, 0x20
/* 0E28 */ jr     $ra
/* 0E2C */ nop

# export 3 (values from camcontrolCallExport3): does nothing
# export 3
glabel camPathEmptySetValues
/* 0E30 */ sw     $a0, 0x0($sp)
/* 0E34 */ sw     $a1, 0x4($sp)
/* 0E38 */ jr     $ra
/* 0E3C */ nop

# Starts a flight from the present place to the path.
glabel camPathStartFlight
/* 0E40 */ lui    $gp, 0x0
/* 0E44 */ ori    $gp, $gp, 0x0
/* 0E48 */ nop
/* 0E4C */ lw     $v0, GOT_bss($gp)
/* 0E50 */ addiu  $sp, $sp, -0x28
/* 0E54 */ sw     $ra, 0x24($sp)
/* 0E58 */ sw     $gp, 0x20($sp)
/* 0E5C */ addiu  $v0, $v0, %lo(bss_0)
/* 0E60 */ lw     $t6, 0x0($v0)
/* 0E64 */ sb     $zero, 0x64($t6)
/* 0E68 */ lw     $t7, 0x0($v0)
/* 0E6C */ lwc1   $f4, 0xC($a0)
/* 0E70 */ swc1   $f4, 0x10($t7)
/* 0E74 */ lw     $t8, 0x0($v0)
/* 0E78 */ lwc1   $f6, 0x10($a0)
/* 0E7C */ swc1   $f6, 0x18($t8)
/* 0E80 */ lw     $t9, 0x0($v0)
/* 0E84 */ lwc1   $f8, 0x14($a0)
/* 0E88 */ swc1   $f8, 0x20($t9)
/* 0E8C */ lh     $t0, 0x0($a0)
/* 0E90 */ lw     $t1, 0x0($v0)
/* 0E94 */ mtc1   $t0, $f10
/* 0E98 */ nop
/* 0E9C */ cvt.s.w $f16, $f10
/* 0EA0 */ swc1   $f16, 0x28($t1)
/* 0EA4 */ lh     $t2, 0x2($a0)
/* 0EA8 */ lw     $t3, 0x0($v0)
/* 0EAC */ mtc1   $t2, $f18
/* 0EB0 */ nop
/* 0EB4 */ cvt.s.w $f4, $f18
/* 0EB8 */ swc1   $f4, 0x30($t3)
/* 0EBC */ lh     $t4, 0x4($a0)
/* 0EC0 */ lw     $t5, 0x0($v0)
/* 0EC4 */ mtc1   $t4, $f6
/* 0EC8 */ nop
/* 0ECC */ cvt.s.w $f8, $f6
/* 0ED0 */ mtc1   $a2, $f6
/* 0ED4 */ swc1   $f8, 0x38($t5)
/* 0ED8 */ lw     $t6, 0x0($v0)
/* 0EDC */ lwc1   $f10, 0xB0($a0)
/* 0EE0 */ cvt.s.w $f8, $f6
/* 0EE4 */ swc1   $f10, 0x40($t6)
/* 0EE8 */ lw     $t7, 0x0($v0)
/* 0EEC */ lwc1   $f16, 0x0($a1)
/* 0EF0 */ mtc1   $a3, $f10
/* 0EF4 */ swc1   $f16, 0x14($t7)
/* 0EF8 */ lw     $t8, 0x0($v0)
/* 0EFC */ lwc1   $f18, 0x4($a1)
/* 0F00 */ cvt.s.w $f16, $f10
/* 0F04 */ swc1   $f18, 0x1C($t8)
/* 0F08 */ lw     $t9, 0x0($v0)
/* 0F0C */ lwc1   $f4, 0x8($a1)
/* 0F10 */ swc1   $f4, 0x24($t9)
/* 0F14 */ lw     $t0, 0x0($v0)
/* 0F18 */ swc1   $f8, 0x2C($t0)
/* 0F1C */ lw     $t1, 0x0($v0)
/* 0F20 */ mtc1   $zero, $f8
/* 0F24 */ swc1   $f16, 0x34($t1)
/* 0F28 */ lw     $t2, 0x38($sp)
/* 0F2C */ lw     $t3, 0x0($v0)
/* 0F30 */ mtc1   $t2, $f18
/* 0F34 */ nop
/* 0F38 */ cvt.s.w $f4, $f18
/* 0F3C */ swc1   $f4, 0x3C($t3)
/* 0F40 */ lw     $t4, 0x0($v0)
/* 0F44 */ lwc1   $f6, 0x3C($sp)
/* 0F48 */ swc1   $f6, 0x44($t4)
/* 0F4C */ lw     $t5, 0x0($v0)
/* 0F50 */ swc1   $f8, 0x5C($t5)
/* 0F54 */ lw     $v1, 0x0($v0)
/* 0F58 */ lw     $t9, GOT_sqrtf($gp)
/* 0F5C */ lwc1   $f10, 0x14($v1)
/* 0F60 */ lwc1   $f16, 0x10($v1)
/* 0F64 */ lwc1   $f18, 0x1C($v1)
/* 0F68 */ lwc1   $f4, 0x18($v1)
/* 0F6C */ sub.s  $f0, $f10, $f16
/* 0F70 */ lwc1   $f6, 0x24($v1)
/* 0F74 */ lwc1   $f8, 0x20($v1)
/* 0F78 */ sub.s  $f2, $f18, $f4
/* 0F7C */ mul.s  $f10, $f0, $f0
/* 0F80 */ sub.s  $f14, $f6, $f8
/* 0F84 */ mul.s  $f16, $f2, $f2
/* 0F88 */ add.s  $f18, $f10, $f16
/* 0F8C */ mul.s  $f4, $f14, $f14
/* 0F90 */ jalr   $t9
/* 0F94 */ add.s  $f12, $f18, $f4
/* 0F98 */ lw     $gp, 0x20($sp)
/* 0F9C */ lui    $a2, 0x42C8
/* 0FA0 */ lw     $v0, GOT_bss($gp)
/* 0FA4 */ lw     $at, GOT_ro($gp)
/* 0FA8 */ lw     $t7, GOT_gDLL_camcontrol($gp)
/* 0FAC */ addiu  $v0, $v0, %lo(bss_0)
/* 0FB0 */ lw     $t6, 0x0($v0)
/* 0FB4 */ lwc1   $f2, %lo(ro_38)($at)
/* 0FB8 */ lui    $at, 0xC0A0
/* 0FBC */ swc1   $f0, 0x60($t6)
/* 0FC0 */ lw     $v1, 0x0($v0)
/* 0FC4 */ mtc1   $at, $f6
/* 0FC8 */ lw     $t7, 0x0($t7)
/* 0FCC */ lwc1   $f12, 0x60($v1)
/* 0FD0 */ swc1   $f2, 0x10($sp)
/* 0FD4 */ swc1   $f6, 0x14($sp)
/* 0FD8 */ lw     $t8, 0x0($t7)
/* 0FDC */ mfc1   $a3, $f2
/* 0FE0 */ addiu  $a1, $v1, 0x48
/* 0FE4 */ lw     $t9, 0x34($t8)  # gDLL_camcontrol[12]
/* 0FE8 */ jalr   $t9
/* 0FEC */ nop
/* 0FF0 */ lw     $gp, 0x20($sp)
/* 0FF4 */ lw     $ra, 0x24($sp)
/* 0FF8 */ addiu  $sp, $sp, 0x28
/* 0FFC */ jr     $ra
/* 1000 */ nop

# Step of this flight.
glabel camPathFly
/* 1004 */ lui    $gp, 0x0
/* 1008 */ ori    $gp, $gp, 0x0
/* 100C */ nop
/* 1010 */ addiu  $sp, $sp, -0x38
/* 1014 */ lw     $v1, GOT_bss($gp)
/* 1018 */ mtc1   $zero, $f16
/* 101C */ sw     $ra, 0x24($sp)
/* 1020 */ sw     $gp, 0x20($sp)
/* 1024 */ sdc1   $f20, 0x18($sp)
/* 1028 */ sw     $a1, 0x3C($sp)
/* 102C */ or     $a3, $a0, $zero
/* 1030 */ addiu  $v1, $v1, %lo(bss_0)
/* 1034 */ lwc1   $f4, 0xC($a3)
/* 1038 */ lw     $t6, 0x0($v1)
/* 103C */ lui    $at, 0x3F80
/* 1040 */ swc1   $f4, 0x14($t6)
/* 1044 */ lw     $t7, 0x0($v1)
/* 1048 */ lwc1   $f6, 0x10($a3)
/* 104C */ swc1   $f6, 0x1C($t7)
/* 1050 */ lw     $t8, 0x0($v1)
/* 1054 */ lwc1   $f8, 0x14($a3)
/* 1058 */ swc1   $f8, 0x24($t8)
/* 105C */ lh     $t9, 0x0($a3)
/* 1060 */ lw     $t0, 0x0($v1)
/* 1064 */ mtc1   $t9, $f10
/* 1068 */ nop
/* 106C */ cvt.s.w $f4, $f10
/* 1070 */ swc1   $f4, 0x2C($t0)
/* 1074 */ lh     $t1, 0x2($a3)
/* 1078 */ lw     $t2, 0x0($v1)
/* 107C */ mtc1   $t1, $f6
/* 1080 */ nop
/* 1084 */ cvt.s.w $f8, $f6
/* 1088 */ swc1   $f8, 0x34($t2)
/* 108C */ lh     $t3, 0x4($a3)
/* 1090 */ lw     $t4, 0x0($v1)
/* 1094 */ mtc1   $t3, $f10
/* 1098 */ nop
/* 109C */ cvt.s.w $f4, $f10
/* 10A0 */ swc1   $f4, 0x3C($t4)
/* 10A4 */ lw     $t5, 0x0($v1)
/* 10A8 */ lwc1   $f6, 0xB0($a3)
/* 10AC */ swc1   $f6, 0x44($t5)
/* 10B0 */ lw     $v0, 0x0($v1)
/* 10B4 */ lwc1   $f0, 0x60($v0)
/* 10B8 */ addiu  $a0, $v0, 0x48
/* 10BC */ c.eq.s $f16, $f0
/* 10C0 */ nop
/* 10C4 */ bc1tl  .L10DC
/* 10C8 */ mov.s  $f20, $f16
/* 10CC */ lwc1   $f8, 0x5C($v0)
/* 10D0 */ b      .L10DC
/* 10D4 */ div.s  $f20, $f8, $f0
/* 10D8 */ mov.s  $f20, $f16
.L10DC:
/* 10DC */ mtc1   $at, $f0
/* 10E0 */ nop
/* 10E4 */ c.lt.s $f0, $f20
/* 10E8 */ nop
/* 10EC */ bc1f   .L10F8
/* 10F0 */ nop
/* 10F4 */ mov.s  $f20, $f0
.L10F8:
/* 10F8 */ lw     $t9, GOT_curveEvalHermite($gp)
/* 10FC */ mfc1   $a1, $f20
/* 1100 */ or     $a2, $zero, $zero
/* 1104 */ jalr   $t9
/* 1108 */ sw     $a3, 0x38($sp)
/* 110C */ lw     $gp, 0x20($sp)
/* 1110 */ mtc1   $zero, $f16
/* 1114 */ lw     $a3, 0x38($sp)
/* 1118 */ lw     $at, GOT_ro($gp)
/* 111C */ lw     $v1, GOT_bss($gp)
/* 1120 */ mov.s  $f2, $f0
/* 1124 */ lwc1   $f12, %lo(ro_3C)($at)
/* 1128 */ or     $a2, $zero, $zero
/* 112C */ addiu  $v1, $v1, %lo(bss_0)
/* 1130 */ c.lt.s $f0, $f12
/* 1134 */ nop
/* 1138 */ bc1f   .L1144
/* 113C */ nop
/* 1140 */ mov.s  $f2, $f12
.L1144:
/* 1144 */ lw     $at, GOT_D_8008C958($gp)
/* 1148 */ lw     $v0, 0x0($v1)
/* 114C */ lwc1   $f4, 0x0($at)
/* 1150 */ lwc1   $f10, 0x5C($v0)
/* 1154 */ lui    $at, 0x3F80
/* 1158 */ mul.s  $f6, $f2, $f4
/* 115C */ add.s  $f8, $f10, $f6
/* 1160 */ swc1   $f8, 0x5C($v0)
/* 1164 */ lw     $v0, 0x0($v1)
/* 1168 */ lwc1   $f0, 0x60($v0)
/* 116C */ c.eq.s $f16, $f0
/* 1170 */ nop
/* 1174 */ bc1tl  .L118C
/* 1178 */ mov.s  $f20, $f16
/* 117C */ lwc1   $f4, 0x5C($v0)
/* 1180 */ b      .L118C
/* 1184 */ div.s  $f20, $f4, $f0
/* 1188 */ mov.s  $f20, $f16
.L118C:
/* 118C */ mtc1   $at, $f0
/* 1190 */ nop
/* 1194 */ c.lt.s $f0, $f20
/* 1198 */ nop
/* 119C */ bc1f   .L11A8
/* 11A0 */ nop
/* 11A4 */ mov.s  $f20, $f0
.L11A8:
/* 11A8 */ lw     $t9, GOT_curveEvalLinear($gp)
/* 11AC */ mfc1   $a1, $f20
/* 11B0 */ addiu  $a0, $v0, 0x10
/* 11B4 */ jalr   $t9
/* 11B8 */ sw     $a3, 0x38($sp)
/* 11BC */ lw     $gp, 0x20($sp)
/* 11C0 */ lw     $a3, 0x38($sp)
/* 11C4 */ mfc1   $a1, $f20
/* 11C8 */ lw     $v1, GOT_bss($gp)
/* 11CC */ swc1   $f0, 0xC($a3)
/* 11D0 */ lw     $t9, GOT_curveEvalLinear($gp)
/* 11D4 */ addiu  $v1, $v1, %lo(bss_0)
/* 11D8 */ lw     $a0, 0x0($v1)
/* 11DC */ or     $a2, $zero, $zero
/* 11E0 */ jalr   $t9
/* 11E4 */ addiu  $a0, $a0, 0x18
/* 11E8 */ lw     $gp, 0x20($sp)
/* 11EC */ lw     $a3, 0x38($sp)
/* 11F0 */ mfc1   $a1, $f20
/* 11F4 */ lw     $v1, GOT_bss($gp)
/* 11F8 */ swc1   $f0, 0x10($a3)
/* 11FC */ lw     $t9, GOT_curveEvalLinear($gp)
/* 1200 */ addiu  $v1, $v1, %lo(bss_0)
/* 1204 */ lw     $a0, 0x0($v1)
/* 1208 */ or     $a2, $zero, $zero
/* 120C */ jalr   $t9
/* 1210 */ addiu  $a0, $a0, 0x20
/* 1214 */ lw     $gp, 0x20($sp)
/* 1218 */ lw     $a3, 0x38($sp)
/* 121C */ mfc1   $a1, $f20
/* 1220 */ lw     $v1, GOT_bss($gp)
/* 1224 */ swc1   $f0, 0x14($a3)
/* 1228 */ lw     $t9, GOT_curveEvalLinear($gp)
/* 122C */ addiu  $v1, $v1, %lo(bss_0)
/* 1230 */ lw     $a0, 0x0($v1)
/* 1234 */ or     $a2, $zero, $zero
/* 1238 */ jalr   $t9
/* 123C */ addiu  $a0, $a0, 0x40
/* 1240 */ lw     $gp, 0x20($sp)
/* 1244 */ lw     $a3, 0x38($sp)
/* 1248 */ lui    $at, 0x4700
/* 124C */ lw     $v1, GOT_bss($gp)
/* 1250 */ swc1   $f0, 0xB0($a3)
/* 1254 */ mtc1   $at, $f10
/* 1258 */ addiu  $v1, $v1, %lo(bss_0)
/* 125C */ lw     $v0, 0x0($v1)
/* 1260 */ mtc1   $zero, $f16
/* 1264 */ lui    $at, 0xC700
/* 1268 */ lwc1   $f2, 0x28($v0)
/* 126C */ lwc1   $f14, 0x2C($v0)
/* 1270 */ sub.s  $f12, $f2, $f14
/* 1274 */ c.lt.s $f10, $f12
/* 1278 */ nop
/* 127C */ bc1tl  .L12A0
/* 1280 */ c.lt.s $f2, $f16
/* 1284 */ mtc1   $at, $f6
/* 1288 */ nop
/* 128C */ c.lt.s $f12, $f6
/* 1290 */ nop
/* 1294 */ bc1fl  .L12EC
/* 1298 */ lwc1   $f0, 0x30($v0)
/* 129C */ c.lt.s $f2, $f16
.L12A0:
/* 12A0 */ nop
/* 12A4 */ bc1fl  .L12C8
/* 12A8 */ c.lt.s $f14, $f16
/* 12AC */ lw     $at, GOT_ro($gp)
/* 12B0 */ lwc1   $f18, %lo(ro_40)($at)
/* 12B4 */ add.s  $f8, $f2, $f18
/* 12B8 */ swc1   $f8, 0x28($v0)
/* 12BC */ b      .L12E8
/* 12C0 */ lw     $v0, 0x0($v1)
/* 12C4 */ c.lt.s $f14, $f16
.L12C8:
/* 12C8 */ nop
/* 12CC */ bc1fl  .L12EC
/* 12D0 */ lwc1   $f0, 0x30($v0)
/* 12D4 */ lw     $at, GOT_ro($gp)
/* 12D8 */ lwc1   $f18, %lo(ro_44)($at)
/* 12DC */ add.s  $f4, $f14, $f18
/* 12E0 */ swc1   $f4, 0x2C($v0)
/* 12E4 */ lw     $v0, 0x0($v1)
.L12E8:
/* 12E8 */ lwc1   $f0, 0x30($v0)
.L12EC:
/* 12EC */ lwc1   $f12, 0x34($v0)
/* 12F0 */ lui    $at, 0x4700
/* 12F4 */ mtc1   $at, $f14
/* 12F8 */ sub.s  $f2, $f0, $f12
/* 12FC */ lw     $at, GOT_ro($gp)
/* 1300 */ or     $a2, $zero, $zero
/* 1304 */ c.lt.s $f14, $f2
/* 1308 */ lwc1   $f18, %lo(ro_48)($at)
/* 130C */ lui    $at, 0xC700
/* 1310 */ bc1tl  .L1334
/* 1314 */ c.lt.s $f0, $f16
/* 1318 */ mtc1   $at, $f10
/* 131C */ nop
/* 1320 */ c.lt.s $f2, $f10
/* 1324 */ nop
/* 1328 */ bc1fl  .L1370
/* 132C */ lwc1   $f0, 0x38($v0)
/* 1330 */ c.lt.s $f0, $f16
.L1334:
/* 1334 */ nop
/* 1338 */ bc1fl  .L1354
/* 133C */ c.lt.s $f12, $f16
/* 1340 */ add.s  $f6, $f0, $f18
/* 1344 */ swc1   $f6, 0x30($v0)
/* 1348 */ b      .L136C
/* 134C */ lw     $v0, 0x0($v1)
/* 1350 */ c.lt.s $f12, $f16
.L1354:
/* 1354 */ nop
/* 1358 */ bc1fl  .L1370
/* 135C */ lwc1   $f0, 0x38($v0)
/* 1360 */ add.s  $f8, $f12, $f18
/* 1364 */ swc1   $f8, 0x34($v0)
/* 1368 */ lw     $v0, 0x0($v1)
.L136C:
/* 136C */ lwc1   $f0, 0x38($v0)
.L1370:
/* 1370 */ lwc1   $f12, 0x3C($v0)
/* 1374 */ lui    $at, 0xC700
/* 1378 */ sub.s  $f2, $f0, $f12
/* 137C */ c.lt.s $f14, $f2
/* 1380 */ nop
/* 1384 */ bc1tl  .L13A8
/* 1388 */ c.lt.s $f0, $f16
/* 138C */ mtc1   $at, $f4
/* 1390 */ nop
/* 1394 */ c.lt.s $f2, $f4
/* 1398 */ nop
/* 139C */ bc1fl  .L13DC
/* 13A0 */ lbu    $v0, 0x3F($sp)
/* 13A4 */ c.lt.s $f0, $f16
.L13A8:
/* 13A8 */ nop
/* 13AC */ bc1fl  .L13C4
/* 13B0 */ c.lt.s $f12, $f16
/* 13B4 */ add.s  $f10, $f0, $f18
/* 13B8 */ b      .L13D8
/* 13BC */ swc1   $f10, 0x38($v0)
/* 13C0 */ c.lt.s $f12, $f16
.L13C4:
/* 13C4 */ nop
/* 13C8 */ bc1fl  .L13DC
/* 13CC */ lbu    $v0, 0x3F($sp)
/* 13D0 */ add.s  $f6, $f12, $f18
/* 13D4 */ swc1   $f6, 0x3C($v0)
.L13D8:
/* 13D8 */ lbu    $v0, 0x3F($sp)
.L13DC:
/* 13DC */ andi   $t6, $v0, 0x1
/* 13E0 */ bnel   $t6, $zero, .L1428
/* 13E4 */ andi   $t9, $v0, 0x2
/* 13E8 */ lw     $t9, GOT_curveEvalLinear($gp)
/* 13EC */ lw     $a0, 0x0($v1)
/* 13F0 */ mfc1   $a1, $f20
/* 13F4 */ sw     $v0, 0x2C($sp)
/* 13F8 */ sw     $a3, 0x38($sp)
/* 13FC */ jalr   $t9
/* 1400 */ addiu  $a0, $a0, 0x28
/* 1404 */ trunc.w.s $f8, $f0
/* 1408 */ lw     $gp, 0x20($sp)
/* 140C */ lw     $a3, 0x38($sp)
/* 1410 */ lw     $v0, 0x2C($sp)
/* 1414 */ mfc1   $t8, $f8
/* 1418 */ lw     $v1, GOT_bss($gp)
/* 141C */ sh     $t8, 0x0($a3)
/* 1420 */ addiu  $v1, $v1, %lo(bss_0)
/* 1424 */ andi   $t9, $v0, 0x2
.L1428:
/* 1428 */ bnez   $t9, .L146C
/* 142C */ or     $a2, $zero, $zero
/* 1430 */ lw     $t9, GOT_curveEvalLinear($gp)
/* 1434 */ lw     $a0, 0x0($v1)
/* 1438 */ mfc1   $a1, $f20
/* 143C */ sw     $v0, 0x2C($sp)
/* 1440 */ sw     $a3, 0x38($sp)
/* 1444 */ jalr   $t9
/* 1448 */ addiu  $a0, $a0, 0x30
/* 144C */ trunc.w.s $f4, $f0
/* 1450 */ lw     $gp, 0x20($sp)
/* 1454 */ lw     $a3, 0x38($sp)
/* 1458 */ lw     $v0, 0x2C($sp)
/* 145C */ mfc1   $t1, $f4
/* 1460 */ lw     $v1, GOT_bss($gp)
/* 1464 */ sh     $t1, 0x2($a3)
/* 1468 */ addiu  $v1, $v1, %lo(bss_0)
.L146C:
/* 146C */ andi   $t2, $v0, 0x4
/* 1470 */ bnez   $t2, .L14A8
/* 1474 */ or     $a2, $zero, $zero
/* 1478 */ lw     $t9, GOT_curveEvalLinear($gp)
/* 147C */ lw     $a0, 0x0($v1)
/* 1480 */ mfc1   $a1, $f20
/* 1484 */ sw     $a3, 0x38($sp)
/* 1488 */ jalr   $t9
/* 148C */ addiu  $a0, $a0, 0x38
/* 1490 */ trunc.w.s $f10, $f0
/* 1494 */ lw     $a3, 0x38($sp)
/* 1498 */ lw     $gp, 0x20($sp)
/* 149C */ mfc1   $t4, $f10
/* 14A0 */ nop
/* 14A4 */ sh     $t4, 0x4($a3)
.L14A8:
/* 14A8 */ lui    $at, 0x3F80
/* 14AC */ mtc1   $at, $f6
/* 14B0 */ or     $v0, $zero, $zero
/* 14B4 */ lw     $ra, 0x24($sp)
/* 14B8 */ c.le.s $f6, $f20
/* 14BC */ nop
/* 14C0 */ bc1fl  .L14D0
/* 14C4 */ ldc1   $f20, 0x18($sp)
/* 14C8 */ addiu  $v0, $zero, 0x1
/* 14CC */ ldc1   $f20, 0x18($sp)
.L14D0:
/* 14D0 */ jr     $ra
/* 14D4 */ addiu  $sp, $sp, 0x38

# Part of the way between two points for a place.
glabel camPathProject
/* 14D8 */ lui    $gp, 0x0
/* 14DC */ ori    $gp, $gp, 0x0
/* 14E0 */ nop
/* 14E4 */ addiu  $sp, $sp, -0x90
/* 14E8 */ sw     $ra, 0x34($sp)
/* 14EC */ sw     $gp, 0x30($sp)
/* 14F0 */ sw     $s3, 0x2C($sp)
/* 14F4 */ sw     $s2, 0x28($sp)
/* 14F8 */ sw     $s1, 0x24($sp)
/* 14FC */ sw     $s0, 0x20($sp)
/* 1500 */ sdc1   $f20, 0x18($sp)
/* 1504 */ swc1   $f12, 0x90($sp)
/* 1508 */ swc1   $f14, 0x94($sp)
/* 150C */ sw     $a2, 0x98($sp)
/* 1510 */ or     $s1, $a3, $zero
/* 1514 */ addiu  $s0, $sp, 0x4C
/* 1518 */ addiu  $s3, $sp, 0x5C
/* 151C */ lw     $s2, GOT_gDLL_curves($gp)
.L1520:
/* 1520 */ lw     $t6, 0x0($s2)
/* 1524 */ lw     $a0, 0x0($s1)
/* 1528 */ lw     $t7, 0x0($t6)
/* 152C */ lw     $t9, 0x1C($t7)  # gDLL_curves[6]
/* 1530 */ jalr   $t9
/* 1534 */ nop
/* 1538 */ lw     $gp, 0x30($sp)
/* 153C */ addiu  $s0, $s0, 0x4
/* 1540 */ sw     $v0, -0x4($s0)
/* 1544 */ bne    $s0, $s3, .L1520
/* 1548 */ addiu  $s1, $s1, 0x4
/* 154C */ lw     $t8, 0x50($sp)
/* 1550 */ lw     $t0, 0x54($sp)
/* 1554 */ lw     $t1, 0x4C($sp)
/* 1558 */ lwc1   $f0, 0x8($t8)
/* 155C */ lwc1   $f4, 0x8($t0)
/* 1560 */ lui    $at, 0x3F00
/* 1564 */ sub.s  $f16, $f4, $f0
/* 1568 */ swc1   $f16, 0x7C($sp)
/* 156C */ lwc1   $f12, 0x10($t8)
/* 1570 */ lwc1   $f6, 0x10($t0)
/* 1574 */ sub.s  $f18, $f6, $f12
/* 1578 */ beqz   $t1, .L1594
/* 157C */ swc1   $f18, 0x78($sp)
/* 1580 */ lwc1   $f8, 0x8($t1)
/* 1584 */ lwc1   $f10, 0x10($t1)
/* 1588 */ sub.s  $f2, $f0, $f8
/* 158C */ b      .L159C
/* 1590 */ sub.s  $f14, $f12, $f10
.L1594:
/* 1594 */ mov.s  $f2, $f16
/* 1598 */ mov.s  $f14, $f18
.L159C:
/* 159C */ add.s  $f4, $f2, $f16
/* 15A0 */ mtc1   $at, $f0
/* 15A4 */ lw     $t9, GOT_sqrtf($gp)
/* 15A8 */ add.s  $f6, $f14, $f18
/* 15AC */ mul.s  $f2, $f4, $f0
/* 15B0 */ swc1   $f16, 0x84($sp)
/* 15B4 */ swc1   $f18, 0x80($sp)
/* 15B8 */ mul.s  $f14, $f6, $f0
/* 15BC */ nop
/* 15C0 */ mul.s  $f8, $f2, $f2
/* 15C4 */ swc1   $f2, 0x8C($sp)
/* 15C8 */ mul.s  $f10, $f14, $f14
/* 15CC */ swc1   $f14, 0x88($sp)
/* 15D0 */ jalr   $t9
/* 15D4 */ add.s  $f12, $f8, $f10
/* 15D8 */ mtc1   $zero, $f4
/* 15DC */ lw     $gp, 0x30($sp)
/* 15E0 */ lwc1   $f2, 0x8C($sp)
/* 15E4 */ c.eq.s $f0, $f4
/* 15E8 */ lwc1   $f14, 0x88($sp)
/* 15EC */ lwc1   $f16, 0x84($sp)
/* 15F0 */ lwc1   $f18, 0x80($sp)
/* 15F4 */ bc1t   .L1604
/* 15F8 */ lw     $t2, 0x50($sp)
/* 15FC */ div.s  $f2, $f2, $f0
/* 1600 */ div.s  $f14, $f14, $f0
.L1604:
/* 1604 */ lwc1   $f12, 0x10($t2)
/* 1608 */ lwc1   $f0, 0x8($t2)
/* 160C */ lw     $t3, 0x54($sp)
/* 1610 */ mul.s  $f6, $f12, $f14
/* 1614 */ lui    $at, 0x3F00
/* 1618 */ mul.s  $f8, $f2, $f0
/* 161C */ add.s  $f10, $f6, $f8
/* 1620 */ mul.s  $f6, $f2, $f16
/* 1624 */ nop
/* 1628 */ mul.s  $f8, $f14, $f18
/* 162C */ neg.s  $f4, $f10
/* 1630 */ swc1   $f4, 0x68($sp)
/* 1634 */ add.s  $f4, $f6, $f8
/* 1638 */ mtc1   $zero, $f6
/* 163C */ lwc1   $f8, 0x90($sp)
/* 1640 */ c.eq.s $f6, $f4
/* 1644 */ swc1   $f4, 0x44($sp)
/* 1648 */ mov.s  $f20, $f4
/* 164C */ bc1t   .L1670
/* 1650 */ nop
/* 1654 */ mul.s  $f6, $f2, $f8
/* 1658 */ lwc1   $f8, 0x98($sp)
/* 165C */ mul.s  $f8, $f14, $f8
/* 1660 */ add.s  $f6, $f6, $f8
/* 1664 */ sub.s  $f8, $f6, $f10
/* 1668 */ neg.s  $f6, $f8
/* 166C */ div.s  $f20, $f6, $f4
.L1670:
/* 1670 */ lwc1   $f2, 0x8($t3)
/* 1674 */ lwc1   $f14, 0x10($t3)
/* 1678 */ lw     $t4, 0x58($sp)
/* 167C */ sub.s  $f16, $f2, $f0
/* 1680 */ swc1   $f2, 0x44($sp)
/* 1684 */ swc1   $f14, 0x3C($sp)
/* 1688 */ beqz   $t4, .L16AC
/* 168C */ sub.s  $f18, $f14, $f12
/* 1690 */ lwc1   $f10, 0x8($t4)
/* 1694 */ lwc1   $f8, 0x44($sp)
/* 1698 */ lwc1   $f6, 0x10($t4)
/* 169C */ lwc1   $f4, 0x3C($sp)
/* 16A0 */ sub.s  $f2, $f10, $f8
/* 16A4 */ b      .L16B4
/* 16A8 */ sub.s  $f14, $f6, $f4
.L16AC:
/* 16AC */ mov.s  $f2, $f16
/* 16B0 */ mov.s  $f14, $f18
.L16B4:
/* 16B4 */ add.s  $f10, $f2, $f16
/* 16B8 */ mtc1   $at, $f0
/* 16BC */ lw     $t9, GOT_sqrtf($gp)
/* 16C0 */ add.s  $f8, $f14, $f18
/* 16C4 */ mul.s  $f2, $f10, $f0
/* 16C8 */ nop
/* 16CC */ mul.s  $f14, $f8, $f0
/* 16D0 */ nop
/* 16D4 */ mul.s  $f6, $f2, $f2
/* 16D8 */ swc1   $f2, 0x8C($sp)
/* 16DC */ mul.s  $f4, $f14, $f14
/* 16E0 */ swc1   $f14, 0x88($sp)
/* 16E4 */ jalr   $t9
/* 16E8 */ add.s  $f12, $f6, $f4
/* 16EC */ mtc1   $zero, $f10
/* 16F0 */ lw     $gp, 0x30($sp)
/* 16F4 */ lwc1   $f2, 0x8C($sp)
/* 16F8 */ c.eq.s $f0, $f10
/* 16FC */ lwc1   $f14, 0x88($sp)
/* 1700 */ lw     $t5, 0x54($sp)
/* 1704 */ lw     $s0, 0x20($sp)
/* 1708 */ bc1t   .L1718
/* 170C */ lw     $s1, 0x24($sp)
/* 1710 */ div.s  $f2, $f2, $f0
/* 1714 */ div.s  $f14, $f14, $f0
.L1718:
/* 1718 */ lwc1   $f8, 0x10($t5)
/* 171C */ lwc1   $f4, 0x8($t5)
/* 1720 */ lw     $s2, 0x28($sp)
/* 1724 */ mul.s  $f6, $f8, $f14
/* 1728 */ lwc1   $f8, 0x7C($sp)
/* 172C */ lw     $ra, 0x34($sp)
/* 1730 */ mul.s  $f10, $f2, $f4
/* 1734 */ add.s  $f16, $f6, $f10
/* 1738 */ mul.s  $f4, $f2, $f8
/* 173C */ lwc1   $f6, 0x78($sp)
/* 1740 */ mtc1   $zero, $f8
/* 1744 */ neg.s  $f16, $f16
/* 1748 */ mul.s  $f10, $f14, $f6
/* 174C */ lwc1   $f6, 0x90($sp)
/* 1750 */ add.s  $f0, $f4, $f10
/* 1754 */ lwc1   $f10, 0x98($sp)
/* 1758 */ c.eq.s $f8, $f0
/* 175C */ mov.s  $f12, $f0
/* 1760 */ bc1tl  .L1788
/* 1764 */ sub.s  $f6, $f12, $f20
/* 1768 */ mul.s  $f4, $f2, $f6
/* 176C */ nop
/* 1770 */ mul.s  $f8, $f14, $f10
/* 1774 */ add.s  $f6, $f4, $f8
/* 1778 */ add.s  $f10, $f6, $f16
/* 177C */ neg.s  $f4, $f10
/* 1780 */ div.s  $f12, $f4, $f0
/* 1784 */ sub.s  $f6, $f12, $f20
.L1788:
/* 1788 */ lw     $s3, 0x2C($sp)
/* 178C */ neg.s  $f8, $f20
/* 1790 */ ldc1   $f20, 0x18($sp)
/* 1794 */ div.s  $f0, $f8, $f6
/* 1798 */ jr     $ra
/* 179C */ addiu  $sp, $sp, 0x90

# Points before and after with the same value 0x31-0x33.
glabel camPathGetNeighbours
/* 17A0 */ lui    $gp, 0x0
/* 17A4 */ ori    $gp, $gp, 0x0
/* 17A8 */ nop
/* 17AC */ addiu  $sp, $sp, -0x40
/* 17B0 */ sw     $s2, 0x20($sp)
/* 17B4 */ sw     $s1, 0x1C($sp)
/* 17B8 */ or     $s1, $a2, $zero
/* 17BC */ or     $s2, $a1, $zero
/* 17C0 */ sw     $ra, 0x2C($sp)
/* 17C4 */ sw     $gp, 0x28($sp)
/* 17C8 */ sw     $s3, 0x24($sp)
/* 17CC */ sw     $s0, 0x18($sp)
/* 17D0 */ or     $a3, $a0, $zero
/* 17D4 */ addiu  $v0, $zero, -0x1
/* 17D8 */ sw     $v0, 0x0($s2)
/* 17DC */ sw     $v0, 0x4($s2)
/* 17E0 */ sw     $v0, 0x8($s2)
/* 17E4 */ beqz   $a3, .L1990
/* 17E8 */ sw     $v0, 0xC($s2)
/* 17EC */ lw     $t6, 0x14($a3)
/* 17F0 */ or     $s0, $zero, $zero
/* 17F4 */ or     $v1, $a3, $zero
/* 17F8 */ lw     $s3, GOT_gDLL_curves($gp)
/* 17FC */ sw     $t6, 0x4($s2)
.L1800:
/* 1800 */ lw     $a0, 0x1C($v1)
/* 1804 */ bltzl  $a0, .L1894
/* 1808 */ addiu  $s0, $s0, 0x1
/* 180C */ lw     $t7, 0x0($s3)
/* 1810 */ sw     $v1, 0x30($sp)
/* 1814 */ sw     $a3, 0x40($sp)
/* 1818 */ lw     $t8, 0x0($t7)
/* 181C */ lw     $t9, 0x1C($t8)  # gDLL_curves[6]
/* 1820 */ jalr   $t9
/* 1824 */ nop
/* 1828 */ lw     $gp, 0x28($sp)
/* 182C */ lw     $v1, 0x30($sp)
/* 1830 */ beqz   $v0, .L1890
/* 1834 */ lw     $a3, 0x40($sp)
/* 1838 */ lbu    $t0, 0x31($v0)
/* 183C */ beql   $s1, $t0, .L1860
/* 1840 */ lb     $t3, 0x1B($a3)
/* 1844 */ lbu    $t1, 0x32($v0)
/* 1848 */ beql   $s1, $t1, .L1860
/* 184C */ lb     $t3, 0x1B($a3)
/* 1850 */ lbu    $t2, 0x33($v0)
/* 1854 */ bnel   $s1, $t2, .L1894
/* 1858 */ addiu  $s0, $s0, 0x1
/* 185C */ lb     $t3, 0x1B($a3)
.L1860:
/* 1860 */ addiu  $t4, $zero, 0x1
/* 1864 */ sllv   $t5, $t4, $s0
/* 1868 */ and    $v0, $t3, $t5
/* 186C */ beqz   $v0, .L1880
/* 1870 */ nop
/* 1874 */ lw     $t6, 0x1C($v1)
/* 1878 */ b      .L1890
/* 187C */ sw     $t6, 0x0($s2)
.L1880:
/* 1880 */ bnel   $v0, $zero, .L1894
/* 1884 */ addiu  $s0, $s0, 0x1
/* 1888 */ lw     $t7, 0x1C($v1)
/* 188C */ sw     $t7, 0x8($s2)
.L1890:
/* 1890 */ addiu  $s0, $s0, 0x1
.L1894:
/* 1894 */ slti   $at, $s0, 0x5
/* 1898 */ bnez   $at, .L1800
/* 189C */ addiu  $v1, $v1, 0x4
/* 18A0 */ lw     $a0, 0x8($s2)
/* 18A4 */ bltzl  $a0, .L1988
/* 18A8 */ lw     $t4, 0x4($s2)
/* 18AC */ lw     $t8, 0x0($s3)
/* 18B0 */ lw     $t9, 0x0($t8)
/* 18B4 */ lw     $t9, 0x1C($t9)  # gDLL_curves[6]
/* 18B8 */ jalr   $t9
/* 18BC */ nop
/* 18C0 */ lw     $gp, 0x28($sp)
/* 18C4 */ beqz   $v0, .L1984
/* 18C8 */ or     $a1, $v0, $zero
/* 18CC */ lbu    $t0, 0x31($v0)
/* 18D0 */ or     $s0, $zero, $zero
/* 18D4 */ or     $v1, $a1, $zero
/* 18D8 */ beq    $s1, $t0, .L18F8
/* 18DC */ nop
/* 18E0 */ lbu    $t1, 0x32($v0)
/* 18E4 */ beq    $s1, $t1, .L18F8
/* 18E8 */ nop
/* 18EC */ lbu    $t2, 0x33($v0)
/* 18F0 */ bnel   $s1, $t2, .L1988
/* 18F4 */ lw     $t4, 0x4($s2)
.L18F8:
/* 18F8 */ lw     $a0, 0x1C($v1)
/* 18FC */ bltzl  $a0, .L1978
/* 1900 */ addiu  $s0, $s0, 0x1
/* 1904 */ lb     $t4, 0x1B($a1)
/* 1908 */ addiu  $t3, $zero, 0x1
/* 190C */ sllv   $t5, $t3, $s0
/* 1910 */ and    $t6, $t4, $t5
/* 1914 */ bnel   $t6, $zero, .L1978
/* 1918 */ addiu  $s0, $s0, 0x1
/* 191C */ lw     $t7, 0x0($s3)
/* 1920 */ sw     $v1, 0x30($sp)
/* 1924 */ sw     $a1, 0x38($sp)
/* 1928 */ lw     $t8, 0x0($t7)
/* 192C */ lw     $t9, 0x1C($t8)  # gDLL_curves[6]
/* 1930 */ jalr   $t9
/* 1934 */ nop
/* 1938 */ lw     $gp, 0x28($sp)
/* 193C */ lw     $v1, 0x30($sp)
/* 1940 */ beqz   $v0, .L1974
/* 1944 */ lw     $a1, 0x38($sp)
/* 1948 */ lbu    $t0, 0x31($v0)
/* 194C */ beql   $s1, $t0, .L1970
/* 1950 */ lw     $t3, 0x1C($v1)
/* 1954 */ lbu    $t1, 0x32($v0)
/* 1958 */ beql   $s1, $t1, .L1970
/* 195C */ lw     $t3, 0x1C($v1)
/* 1960 */ lbu    $t2, 0x33($v0)
/* 1964 */ bnel   $s1, $t2, .L1978
/* 1968 */ addiu  $s0, $s0, 0x1
/* 196C */ lw     $t3, 0x1C($v1)
.L1970:
/* 1970 */ sw     $t3, 0xC($s2)
.L1974:
/* 1974 */ addiu  $s0, $s0, 0x1
.L1978:
/* 1978 */ addiu  $at, $zero, 0x5
/* 197C */ bne    $s0, $at, .L18F8
/* 1980 */ addiu  $v1, $v1, 0x4
.L1984:
/* 1984 */ lw     $t4, 0x4($s2)
.L1988:
/* 1988 */ bltzl  $t4, .L1994
/* 198C */ lw     $ra, 0x2C($sp)
.L1990:
/* 1990 */ lw     $ra, 0x2C($sp)
.L1994:
/* 1994 */ lw     $s0, 0x18($sp)
/* 1998 */ lw     $s1, 0x1C($sp)
/* 199C */ lw     $s2, 0x20($sp)
/* 19A0 */ lw     $s3, 0x24($sp)
/* 19A4 */ jr     $ra
/* 19A8 */ addiu  $sp, $sp, 0x40

# Positions, angles and view angle of four points.
glabel camPathGetSplines
/* 19AC */ lui    $gp, 0x0
/* 19B0 */ ori    $gp, $gp, 0x0
/* 19B4 */ nop
/* 19B8 */ addiu  $sp, $sp, -0x78
/* 19BC */ sw     $s5, 0x30($sp)
/* 19C0 */ sw     $s4, 0x2C($sp)
/* 19C4 */ sw     $s3, 0x28($sp)
/* 19C8 */ or     $s3, $a1, $zero
/* 19CC */ or     $s4, $a2, $zero
/* 19D0 */ or     $s5, $a3, $zero
/* 19D4 */ sw     $ra, 0x44($sp)
/* 19D8 */ sw     $fp, 0x40($sp)
/* 19DC */ sw     $gp, 0x3C($sp)
/* 19E0 */ sw     $s7, 0x38($sp)
/* 19E4 */ sw     $s6, 0x34($sp)
/* 19E8 */ sw     $s2, 0x24($sp)
/* 19EC */ sw     $s1, 0x20($sp)
/* 19F0 */ sw     $s0, 0x1C($sp)
/* 19F4 */ sdc1   $f20, 0x10($sp)
/* 19F8 */ or     $s0, $zero, $zero
/* 19FC */ or     $s2, $a0, $zero
/* 1A00 */ addiu  $s1, $sp, 0x5C
/* 1A04 */ addiu  $fp, $sp, 0x6C
/* 1A08 */ lw     $s7, GOT_gDLL_curves($gp)
/* 1A0C */ lw     $s6, 0x94($sp)
.L1A10:
/* 1A10 */ lw     $t6, 0x0($s7)
/* 1A14 */ lw     $a0, 0x0($s2)
/* 1A18 */ lw     $t7, 0x0($t6)
/* 1A1C */ lw     $t9, 0x1C($t7)  # gDLL_curves[6]
/* 1A20 */ jalr   $t9
/* 1A24 */ nop
/* 1A28 */ lw     $gp, 0x3C($sp)
/* 1A2C */ lw     $a2, 0x88($sp)
/* 1A30 */ lw     $a3, 0x8C($sp)
/* 1A34 */ lw     $t1, 0x90($sp)
/* 1A38 */ beqz   $v0, .L1ADC
/* 1A3C */ sw     $v0, 0x0($s1)
/* 1A40 */ lwc1   $f4, 0x8($v0)
/* 1A44 */ addu   $t4, $s3, $s0
/* 1A48 */ addu   $t6, $s4, $s0
/* 1A4C */ swc1   $f4, 0x0($t4)
/* 1A50 */ lw     $t5, 0x0($s1)
/* 1A54 */ addu   $t9, $s5, $s0
/* 1A58 */ lwc1   $f6, 0xC($t5)
/* 1A5C */ addu   $t5, $a2, $s0
/* 1A60 */ swc1   $f6, 0x0($t6)
/* 1A64 */ lw     $t7, 0x0($s1)
/* 1A68 */ lwc1   $f8, 0x10($t7)
/* 1A6C */ swc1   $f8, 0x0($t9)
/* 1A70 */ lw     $t8, 0x0($s1)
/* 1A74 */ addu   $t9, $a3, $s0
/* 1A78 */ lh     $t4, 0x34($t8)
/* 1A7C */ mtc1   $t4, $f10
/* 1A80 */ nop
/* 1A84 */ cvt.s.w $f4, $f10
/* 1A88 */ swc1   $f4, 0x0($t5)
/* 1A8C */ lw     $t6, 0x0($s1)
/* 1A90 */ addu   $t5, $t1, $s0
/* 1A94 */ lh     $t7, 0x36($t6)
/* 1A98 */ mtc1   $t7, $f6
/* 1A9C */ nop
/* 1AA0 */ cvt.s.w $f8, $f6
/* 1AA4 */ swc1   $f8, 0x0($t9)
/* 1AA8 */ lw     $t8, 0x0($s1)
/* 1AAC */ addu   $t9, $s6, $s0
/* 1AB0 */ lh     $t4, 0x38($t8)
/* 1AB4 */ mtc1   $t4, $f10
/* 1AB8 */ nop
/* 1ABC */ cvt.s.w $f4, $f10
/* 1AC0 */ swc1   $f4, 0x0($t5)
/* 1AC4 */ lw     $t6, 0x0($s1)
/* 1AC8 */ lb     $t7, 0x3A($t6)
/* 1ACC */ mtc1   $t7, $f6
/* 1AD0 */ nop
/* 1AD4 */ cvt.s.w $f8, $f6
/* 1AD8 */ swc1   $f8, 0x0($t9)
.L1ADC:
/* 1ADC */ addiu  $s1, $s1, 0x4
/* 1AE0 */ sltu   $at, $s1, $fp
/* 1AE4 */ addiu  $s0, $s0, 0x4
/* 1AE8 */ bnez   $at, .L1A10
/* 1AEC */ addiu  $s2, $s2, 0x4
/* 1AF0 */ lw     $t8, 0x60($sp)
/* 1AF4 */ lw     $t4, 0x64($sp)
/* 1AF8 */ beql   $t8, $zero, .L1E2C
/* 1AFC */ lw     $ra, 0x44($sp)
/* 1B00 */ beqz   $t4, .L1E28
/* 1B04 */ or     $s0, $zero, $zero
/* 1B08 */ addiu  $s1, $sp, 0x5C
/* 1B0C */ addiu  $t2, $sp, 0x68
/* 1B10 */ addiu  $t0, $sp, 0x6C
/* 1B14 */ addiu  $a1, $sp, 0x5C
.L1B18:
/* 1B18 */ lw     $t5, 0x0($s1)
/* 1B1C */ bnel   $t5, $zero, .L1D54
/* 1B20 */ addiu  $s1, $s1, 0x4
/* 1B24 */ bne    $s1, $a1, .L1C3C
/* 1B28 */ lw     $t6, 0x60($sp)
/* 1B2C */ lw     $t7, 0x64($sp)
/* 1B30 */ lwc1   $f0, 0x8($t6)
/* 1B34 */ addu   $t9, $s3, $s0
/* 1B38 */ lwc1   $f10, 0x8($t7)
/* 1B3C */ addu   $t5, $s4, $s0
/* 1B40 */ sub.s  $f4, $f0, $f10
/* 1B44 */ add.s  $f6, $f4, $f0
/* 1B48 */ swc1   $f6, 0x0($t9)
/* 1B4C */ lw     $t4, 0x64($sp)
/* 1B50 */ lw     $t8, 0x60($sp)
/* 1B54 */ addu   $t9, $s5, $s0
/* 1B58 */ lwc1   $f8, 0xC($t4)
/* 1B5C */ lwc1   $f2, 0xC($t8)
/* 1B60 */ sub.s  $f10, $f2, $f8
/* 1B64 */ add.s  $f4, $f10, $f2
/* 1B68 */ swc1   $f4, 0x0($t5)
/* 1B6C */ lw     $t7, 0x64($sp)
/* 1B70 */ lw     $t6, 0x60($sp)
/* 1B74 */ lwc1   $f6, 0x10($t7)
/* 1B78 */ lwc1   $f12, 0x10($t6)
/* 1B7C */ sub.s  $f8, $f12, $f6
/* 1B80 */ add.s  $f10, $f8, $f12
/* 1B84 */ swc1   $f10, 0x0($t9)
/* 1B88 */ lw     $t4, 0x64($sp)
/* 1B8C */ lw     $t8, 0x60($sp)
/* 1B90 */ addu   $t9, $a2, $s0
/* 1B94 */ lh     $t5, 0x34($t4)
/* 1B98 */ lh     $v0, 0x34($t8)
/* 1B9C */ subu   $t6, $v0, $t5
/* 1BA0 */ addu   $t7, $t6, $v0
/* 1BA4 */ mtc1   $t7, $f4
/* 1BA8 */ nop
/* 1BAC */ cvt.s.w $f6, $f4
/* 1BB0 */ swc1   $f6, 0x0($t9)
/* 1BB4 */ lw     $t4, 0x64($sp)
/* 1BB8 */ lw     $t8, 0x60($sp)
/* 1BBC */ addu   $t9, $a3, $s0
/* 1BC0 */ lh     $t5, 0x36($t4)
/* 1BC4 */ lh     $v1, 0x36($t8)
/* 1BC8 */ subu   $t6, $v1, $t5
/* 1BCC */ addu   $t7, $t6, $v1
/* 1BD0 */ mtc1   $t7, $f8
/* 1BD4 */ nop
/* 1BD8 */ cvt.s.w $f10, $f8
/* 1BDC */ swc1   $f10, 0x0($t9)
/* 1BE0 */ lw     $t4, 0x64($sp)
/* 1BE4 */ lw     $t8, 0x60($sp)
/* 1BE8 */ addu   $t9, $t1, $s0
/* 1BEC */ lh     $t5, 0x38($t4)
/* 1BF0 */ lh     $a0, 0x38($t8)
/* 1BF4 */ subu   $t6, $a0, $t5
/* 1BF8 */ addu   $t7, $t6, $a0
/* 1BFC */ mtc1   $t7, $f4
/* 1C00 */ addu   $t7, $s6, $s0
/* 1C04 */ cvt.s.w $f6, $f4
/* 1C08 */ swc1   $f6, 0x0($t9)
/* 1C0C */ lw     $t5, 0x64($sp)
/* 1C10 */ lw     $t8, 0x60($sp)
/* 1C14 */ lb     $t6, 0x3A($t5)
/* 1C18 */ lb     $t4, 0x3A($t8)
/* 1C1C */ mtc1   $t6, $f10
/* 1C20 */ mtc1   $t4, $f8
/* 1C24 */ cvt.s.w $f4, $f10
/* 1C28 */ cvt.s.w $f14, $f8
/* 1C2C */ sub.s  $f6, $f14, $f4
/* 1C30 */ add.s  $f8, $f6, $f14
/* 1C34 */ b      .L1D50
/* 1C38 */ swc1   $f8, 0x0($t7)
.L1C3C:
/* 1C3C */ bne    $s1, $t2, .L1D50
/* 1C40 */ lw     $t8, 0x60($sp)
/* 1C44 */ lw     $t9, 0x64($sp)
/* 1C48 */ lwc1   $f10, 0x8($t8)
/* 1C4C */ addu   $t4, $s3, $s0
/* 1C50 */ lwc1   $f0, 0x8($t9)
/* 1C54 */ addu   $t7, $s4, $s0
/* 1C58 */ sub.s  $f4, $f0, $f10
/* 1C5C */ add.s  $f6, $f4, $f0
/* 1C60 */ swc1   $f6, 0x0($t4)
/* 1C64 */ lw     $t6, 0x60($sp)
/* 1C68 */ lw     $t5, 0x64($sp)
/* 1C6C */ addu   $t4, $s5, $s0
/* 1C70 */ lwc1   $f8, 0xC($t6)
/* 1C74 */ lwc1   $f2, 0xC($t5)
/* 1C78 */ sub.s  $f10, $f2, $f8
/* 1C7C */ add.s  $f4, $f10, $f2
/* 1C80 */ swc1   $f4, 0x0($t7)
/* 1C84 */ lw     $t8, 0x60($sp)
/* 1C88 */ lw     $t9, 0x64($sp)
/* 1C8C */ lwc1   $f6, 0x10($t8)
/* 1C90 */ lwc1   $f12, 0x10($t9)
/* 1C94 */ sub.s  $f8, $f12, $f6
/* 1C98 */ add.s  $f10, $f8, $f12
/* 1C9C */ swc1   $f10, 0x0($t4)
/* 1CA0 */ lw     $t6, 0x60($sp)
/* 1CA4 */ lw     $t5, 0x64($sp)
/* 1CA8 */ addu   $t4, $a2, $s0
/* 1CAC */ lh     $t7, 0x34($t6)
/* 1CB0 */ lh     $v0, 0x34($t5)
/* 1CB4 */ subu   $t9, $v0, $t7
/* 1CB8 */ addu   $t8, $t9, $v0
/* 1CBC */ mtc1   $t8, $f4
/* 1CC0 */ nop
/* 1CC4 */ cvt.s.w $f6, $f4
/* 1CC8 */ swc1   $f6, 0x0($t4)
/* 1CCC */ lw     $t6, 0x60($sp)
/* 1CD0 */ lw     $t5, 0x64($sp)
/* 1CD4 */ addu   $t4, $a3, $s0
/* 1CD8 */ lh     $t7, 0x36($t6)
/* 1CDC */ lh     $v1, 0x36($t5)
/* 1CE0 */ subu   $t9, $v1, $t7
/* 1CE4 */ addu   $t8, $t9, $v1
/* 1CE8 */ mtc1   $t8, $f8
/* 1CEC */ nop
/* 1CF0 */ cvt.s.w $f10, $f8
/* 1CF4 */ swc1   $f10, 0x0($t4)
/* 1CF8 */ lw     $t6, 0x60($sp)
/* 1CFC */ lw     $t5, 0x64($sp)
/* 1D00 */ addu   $t4, $t1, $s0
/* 1D04 */ lh     $t7, 0x38($t6)
/* 1D08 */ lh     $a0, 0x38($t5)
/* 1D0C */ subu   $t9, $a0, $t7
/* 1D10 */ addu   $t8, $t9, $a0
/* 1D14 */ mtc1   $t8, $f4
/* 1D18 */ addu   $t8, $s6, $s0
/* 1D1C */ cvt.s.w $f6, $f4
/* 1D20 */ swc1   $f6, 0x0($t4)
/* 1D24 */ lw     $t7, 0x60($sp)
/* 1D28 */ lw     $t5, 0x64($sp)
/* 1D2C */ lb     $t9, 0x3A($t7)
/* 1D30 */ lb     $t6, 0x3A($t5)
/* 1D34 */ mtc1   $t9, $f10
/* 1D38 */ mtc1   $t6, $f8
/* 1D3C */ cvt.s.w $f4, $f10
/* 1D40 */ cvt.s.w $f14, $f8
/* 1D44 */ sub.s  $f6, $f14, $f4
/* 1D48 */ add.s  $f8, $f6, $f14
/* 1D4C */ swc1   $f8, 0x0($t8)
.L1D50:
/* 1D50 */ addiu  $s1, $s1, 0x4
.L1D54:
/* 1D54 */ bne    $s1, $t0, .L1B18
/* 1D58 */ addiu  $s0, $s0, 0x4
/* 1D5C */ lui    $at, 0xC700
/* 1D60 */ mtc1   $at, $f20
/* 1D64 */ lui    $at, 0x4700
/* 1D68 */ mtc1   $at, $f18
/* 1D6C */ lw     $at, GOT_ro($gp)
/* 1D70 */ mtc1   $zero, $f14
/* 1D74 */ or     $a1, $zero, $zero
/* 1D78 */ addiu  $t3, $zero, 0x1
/* 1D7C */ addiu  $t2, $zero, 0x3
/* 1D80 */ addiu  $a0, $zero, 0xC
/* 1D84 */ lwc1   $f16, %lo(ro_4C)($at)
.L1D88:
/* 1D88 */ bnez   $a1, .L1D98
/* 1D8C */ or     $s0, $zero, $zero
/* 1D90 */ b      .L1DA8
/* 1D94 */ or     $v1, $a2, $zero
.L1D98:
/* 1D98 */ bne    $a1, $t3, .L1DA8
/* 1D9C */ or     $v1, $t1, $zero
/* 1DA0 */ b      .L1DA8
/* 1DA4 */ or     $v1, $a3, $zero
.L1DA8:
/* 1DA8 */ beqz   $v1, .L1E20
/* 1DAC */ addiu  $a1, $a1, 0x1
/* 1DB0 */ or     $v0, $v1, $zero
.L1DB4:
/* 1DB4 */ lwc1   $f0, 0x0($v0)
/* 1DB8 */ lwc1   $f12, 0x4($v0)
/* 1DBC */ addiu  $s0, $s0, 0x4
/* 1DC0 */ sub.s  $f2, $f0, $f12
/* 1DC4 */ c.lt.s $f18, $f2
/* 1DC8 */ nop
/* 1DCC */ bc1tl  .L1DE8
/* 1DD0 */ c.lt.s $f0, $f14
/* 1DD4 */ c.lt.s $f2, $f20
/* 1DD8 */ nop
/* 1DDC */ bc1f   .L1E18
/* 1DE0 */ nop
/* 1DE4 */ c.lt.s $f0, $f14
.L1DE8:
/* 1DE8 */ nop
/* 1DEC */ bc1fl  .L1E04
/* 1DF0 */ c.lt.s $f12, $f14
/* 1DF4 */ add.s  $f10, $f0, $f16
/* 1DF8 */ b      .L1E18
/* 1DFC */ swc1   $f10, 0x0($v0)
/* 1E00 */ c.lt.s $f12, $f14
.L1E04:
/* 1E04 */ nop
/* 1E08 */ bc1f   .L1E18
/* 1E0C */ nop
/* 1E10 */ add.s  $f4, $f12, $f16
/* 1E14 */ swc1   $f4, 0x4($v0)
.L1E18:
/* 1E18 */ bne    $s0, $a0, .L1DB4
/* 1E1C */ addiu  $v0, $v0, 0x4
.L1E20:
/* 1E20 */ bne    $a1, $t2, .L1D88
/* 1E24 */ nop
.L1E28:
/* 1E28 */ lw     $ra, 0x44($sp)
.L1E2C:
/* 1E2C */ ldc1   $f20, 0x10($sp)
/* 1E30 */ lw     $s0, 0x1C($sp)
/* 1E34 */ lw     $s1, 0x20($sp)
/* 1E38 */ lw     $s2, 0x24($sp)
/* 1E3C */ lw     $s3, 0x28($sp)
/* 1E40 */ lw     $s4, 0x2C($sp)
/* 1E44 */ lw     $s5, 0x30($sp)
/* 1E48 */ lw     $s6, 0x34($sp)
/* 1E4C */ lw     $s7, 0x38($sp)
/* 1E50 */ lw     $fp, 0x40($sp)
/* 1E54 */ jr     $ra
/* 1E58 */ addiu  $sp, $sp, 0x78

# Goes back to the first point of a path and counts the steps.
glabel camPathFindStart
/* 1E5C */ lui    $gp, 0x0
/* 1E60 */ ori    $gp, $gp, 0x0
/* 1E64 */ nop
/* 1E68 */ addiu  $sp, $sp, -0x40
/* 1E6C */ sw     $s5, 0x2C($sp)
/* 1E70 */ sw     $s2, 0x20($sp)
/* 1E74 */ sw     $s1, 0x1C($sp)
/* 1E78 */ or     $s1, $a0, $zero
/* 1E7C */ or     $s2, $a2, $zero
/* 1E80 */ or     $s5, $a1, $zero
/* 1E84 */ sw     $ra, 0x3C($sp)
/* 1E88 */ sw     $gp, 0x38($sp)
/* 1E8C */ sw     $s7, 0x34($sp)
/* 1E90 */ sw     $s6, 0x30($sp)
/* 1E94 */ sw     $s4, 0x28($sp)
/* 1E98 */ sw     $s3, 0x24($sp)
/* 1E9C */ sw     $s0, 0x18($sp)
/* 1EA0 */ sw     $zero, 0x0($s5)
/* 1EA4 */ addiu  $s7, $zero, 0x1A
/* 1EA8 */ addiu  $s6, $zero, 0x1B
/* 1EAC */ lw     $s4, GOT_gDLL_curves($gp)
/* 1EB0 */ lb     $v0, 0x19($s1)
.L1EB4:
/* 1EB4 */ addiu  $s3, $zero, 0x1
/* 1EB8 */ beq    $s6, $v0, .L1F50
/* 1EBC */ nop
/* 1EC0 */ beq    $s7, $v0, .L1F50
/* 1EC4 */ or     $s0, $zero, $zero
/* 1EC8 */ sll    $t6, $s0, 2
.L1ECC:
/* 1ECC */ addu   $t7, $s1, $t6
/* 1ED0 */ lw     $a0, 0x1C($t7)
/* 1ED4 */ bltzl  $a0, .L1F44
/* 1ED8 */ addiu  $s0, $s0, 0x1
/* 1EDC */ lb     $t8, 0x1B($s1)
/* 1EE0 */ addiu  $t9, $zero, 0x1
/* 1EE4 */ sllv   $t0, $t9, $s0
/* 1EE8 */ and    $t1, $t8, $t0
/* 1EEC */ beql   $t1, $zero, .L1F44
/* 1EF0 */ addiu  $s0, $s0, 0x1
/* 1EF4 */ lw     $t2, 0x0($s4)
/* 1EF8 */ lw     $t3, 0x0($t2)
/* 1EFC */ lw     $t9, 0x1C($t3)  # gDLL_curves[6]
/* 1F00 */ jalr   $t9
/* 1F04 */ nop
/* 1F08 */ beqz   $v0, .L1F40
/* 1F0C */ lw     $gp, 0x38($sp)
/* 1F10 */ lbu    $t4, 0x31($v0)
/* 1F14 */ beql   $s2, $t4, .L1F38
/* 1F18 */ or     $s1, $v0, $zero
/* 1F1C */ lbu    $t5, 0x32($v0)
/* 1F20 */ beql   $s2, $t5, .L1F38
/* 1F24 */ or     $s1, $v0, $zero
/* 1F28 */ lbu    $t6, 0x33($v0)
/* 1F2C */ bnel   $s2, $t6, .L1F44
/* 1F30 */ addiu  $s0, $s0, 0x1
/* 1F34 */ or     $s1, $v0, $zero
.L1F38:
/* 1F38 */ or     $s3, $zero, $zero
/* 1F3C */ addiu  $s0, $zero, 0x5
.L1F40:
/* 1F40 */ addiu  $s0, $s0, 0x1
.L1F44:
/* 1F44 */ slti   $at, $s0, 0x5
/* 1F48 */ bnel   $at, $zero, .L1ECC
/* 1F4C */ sll    $t6, $s0, 2
.L1F50:
/* 1F50 */ bnez   $s3, .L1F64
/* 1F54 */ nop
/* 1F58 */ lw     $t7, 0x0($s5)
/* 1F5C */ addiu  $t8, $t7, 0x1
/* 1F60 */ sw     $t8, 0x0($s5)
.L1F64:
/* 1F64 */ beql   $s3, $zero, .L1EB4
/* 1F68 */ lb     $v0, 0x19($s1)
/* 1F6C */ or     $v0, $s1, $zero
/* 1F70 */ lw     $ra, 0x3C($sp)
/* 1F74 */ lw     $s0, 0x18($sp)
/* 1F78 */ lw     $s1, 0x1C($sp)
/* 1F7C */ lw     $s2, 0x20($sp)
/* 1F80 */ lw     $s3, 0x24($sp)
/* 1F84 */ lw     $s4, 0x28($sp)
/* 1F88 */ lw     $s5, 0x2C($sp)
/* 1F8C */ lw     $s6, 0x30($sp)
/* 1F90 */ lw     $s7, 0x34($sp)
/* 1F94 */ jr     $ra
/* 1F98 */ addiu  $sp, $sp, 0x40

# Point of the player's path and the matching one of the camera path.
glabel camPathFindPoints
/* 1F9C */ lui    $gp, 0x0
/* 1FA0 */ ori    $gp, $gp, 0x0
/* 1FA4 */ nop
/* 1FA8 */ addiu  $sp, $sp, -0x78
/* 1FAC */ sw     $s6, 0x2C($sp)
/* 1FB0 */ sw     $s5, 0x28($sp)
/* 1FB4 */ sw     $s2, 0x1C($sp)
/* 1FB8 */ or     $s2, $a0, $zero
/* 1FBC */ lw     $s5, GOT_gDLL_curves($gp)
/* 1FC0 */ or     $s6, $a1, $zero
/* 1FC4 */ sw     $ra, 0x34($sp)
/* 1FC8 */ sw     $gp, 0x30($sp)
/* 1FCC */ sw     $s4, 0x24($sp)
/* 1FD0 */ sw     $s3, 0x20($sp)
/* 1FD4 */ sw     $s1, 0x18($sp)
/* 1FD8 */ sw     $s0, 0x14($sp)
/* 1FDC */ sw     $a2, 0x80($sp)
/* 1FE0 */ sw     $a3, 0x84($sp)
/* 1FE4 */ lw     $t6, 0x0($s5)
/* 1FE8 */ lw     $a0, 0x0($s2)
/* 1FEC */ lw     $t7, 0x0($t6)
/* 1FF0 */ lw     $t9, 0x1C($t7)  # gDLL_curves[6]
/* 1FF4 */ jalr   $t9
/* 1FF8 */ nop
/* 1FFC */ lw     $gp, 0x30($sp)
/* 2000 */ or     $s1, $v0, $zero
/* 2004 */ addiu  $s0, $zero, 0x1
/* 2008 */ or     $s4, $zero, $zero
/* 200C */ lw     $s3, 0x8C($sp)
/* 2010 */ sll    $t8, $s4, 2
.L2014:
/* 2014 */ addu   $t0, $s1, $t8
/* 2018 */ lw     $a0, 0x1C($t0)
/* 201C */ bltzl  $a0, .L2088
/* 2020 */ addiu  $s4, $s4, 0x1
/* 2024 */ lb     $t1, 0x1B($s1)
/* 2028 */ addiu  $t2, $zero, 0x1
/* 202C */ sllv   $t3, $t2, $s4
/* 2030 */ and    $t4, $t1, $t3
/* 2034 */ bnel   $t4, $zero, .L2088
/* 2038 */ addiu  $s4, $s4, 0x1
/* 203C */ lw     $t5, 0x0($s5)
/* 2040 */ lw     $t6, 0x0($t5)
/* 2044 */ lw     $t9, 0x1C($t6)  # gDLL_curves[6]
/* 2048 */ jalr   $t9
/* 204C */ nop
/* 2050 */ beqz   $v0, .L2084
/* 2054 */ lw     $gp, 0x30($sp)
/* 2058 */ lbu    $t7, 0x31($v0)
/* 205C */ beql   $s3, $t7, .L2080
/* 2060 */ or     $s0, $zero, $zero
/* 2064 */ lbu    $t8, 0x32($v0)
/* 2068 */ beql   $s3, $t8, .L2080
/* 206C */ or     $s0, $zero, $zero
/* 2070 */ lbu    $t0, 0x33($v0)
/* 2074 */ bnel   $s3, $t0, .L2088
/* 2078 */ addiu  $s4, $s4, 0x1
/* 207C */ or     $s0, $zero, $zero
.L2080:
/* 2080 */ addiu  $s4, $zero, 0x5
.L2084:
/* 2084 */ addiu  $s4, $s4, 0x1
.L2088:
/* 2088 */ slti   $at, $s4, 0x5
/* 208C */ bnel   $at, $zero, .L2014
/* 2090 */ sll    $t8, $s4, 2
/* 2094 */ beqz   $s0, .L2124
/* 2098 */ or     $s4, $zero, $zero
/* 209C */ sll    $t2, $s4, 2
.L20A0:
/* 20A0 */ addu   $s0, $s1, $t2
/* 20A4 */ lw     $a0, 0x1C($s0)
/* 20A8 */ bltzl  $a0, .L2118
/* 20AC */ addiu  $s4, $s4, 0x1
/* 20B0 */ lb     $t1, 0x1B($s1)
/* 20B4 */ addiu  $t3, $zero, 0x1
/* 20B8 */ sllv   $t4, $t3, $s4
/* 20BC */ and    $t5, $t1, $t4
/* 20C0 */ beql   $t5, $zero, .L2118
/* 20C4 */ addiu  $s4, $s4, 0x1
/* 20C8 */ lw     $t6, 0x0($s5)
/* 20CC */ lw     $t9, 0x0($t6)
/* 20D0 */ lw     $t9, 0x1C($t9)  # gDLL_curves[6]
/* 20D4 */ jalr   $t9
/* 20D8 */ nop
/* 20DC */ beqz   $v0, .L2114
/* 20E0 */ lw     $gp, 0x30($sp)
/* 20E4 */ lbu    $t7, 0x31($v0)
/* 20E8 */ beql   $s3, $t7, .L210C
/* 20EC */ lw     $t2, 0x1C($s0)
/* 20F0 */ lbu    $t8, 0x32($v0)
/* 20F4 */ beql   $s3, $t8, .L210C
/* 20F8 */ lw     $t2, 0x1C($s0)
/* 20FC */ lbu    $t0, 0x33($v0)
/* 2100 */ bnel   $s3, $t0, .L2118
/* 2104 */ addiu  $s4, $s4, 0x1
/* 2108 */ lw     $t2, 0x1C($s0)
.L210C:
/* 210C */ addiu  $s4, $zero, 0x5
/* 2110 */ sw     $t2, 0x0($s2)
.L2114:
/* 2114 */ addiu  $s4, $s4, 0x1
.L2118:
/* 2118 */ slti   $at, $s4, 0x5
/* 211C */ bnel   $at, $zero, .L20A0
/* 2120 */ sll    $t2, $s4, 2
.L2124:
/* 2124 */ addiu  $s1, $sp, 0x50
/* 2128 */ lw     $t3, 0x0($s5)
.L212C:
/* 212C */ addiu  $s0, $zero, 0x1
/* 2130 */ lw     $a0, 0x0($s2)
/* 2134 */ lw     $t1, 0x0($t3)
/* 2138 */ lw     $t9, 0x1C($t1)  # gDLL_curves[6]
/* 213C */ jalr   $t9
/* 2140 */ nop
/* 2144 */ lw     $gp, 0x30($sp)
/* 2148 */ or     $a0, $v0, $zero
/* 214C */ or     $a1, $s1, $zero
/* 2150 */ lw     $t9, GOT_text($gp)
/* 2154 */ or     $a2, $s3, $zero
/* 2158 */ addiu  $t9, $t9, %lo(camPathGetNeighbours)
/* 215C */ jalr   $t9
/* 2160 */ nop
/* 2164 */ lw     $gp, 0x30($sp)
/* 2168 */ lwc1   $f12, 0x80($sp)
/* 216C */ lwc1   $f14, 0x84($sp)
/* 2170 */ lw     $t9, GOT_text($gp)
/* 2174 */ lw     $a2, 0x88($sp)
/* 2178 */ or     $a3, $s1, $zero
/* 217C */ addiu  $t9, $t9, %lo(camPathProject)
/* 2180 */ jalr   $t9
/* 2184 */ nop
/* 2188 */ mtc1   $zero, $f4
/* 218C */ lw     $gp, 0x30($sp)
/* 2190 */ lw     $t4, 0x50($sp)
/* 2194 */ c.lt.s $f0, $f4
/* 2198 */ lui    $at, 0x3F80
/* 219C */ bc1fl  .L21BC
/* 21A0 */ mtc1   $at, $f6
/* 21A4 */ bltz   $t4, .L21E8
/* 21A8 */ nop
/* 21AC */ sw     $t4, 0x0($s2)
/* 21B0 */ b      .L21E8
/* 21B4 */ or     $s0, $zero, $zero
/* 21B8 */ mtc1   $at, $f6
.L21BC:
/* 21BC */ lw     $t5, 0x58($sp)
/* 21C0 */ c.lt.s $f6, $f0
/* 21C4 */ nop
/* 21C8 */ bc1f   .L21E8
/* 21CC */ nop
/* 21D0 */ bltz   $t5, .L21E8
/* 21D4 */ lw     $t6, 0x5C($sp)
/* 21D8 */ bltz   $t6, .L21E8
/* 21DC */ nop
/* 21E0 */ sw     $t5, 0x0($s2)
/* 21E4 */ or     $s0, $zero, $zero
.L21E8:
/* 21E8 */ beql   $s0, $zero, .L212C
/* 21EC */ lw     $t3, 0x0($s5)
/* 21F0 */ lw     $t7, 0x0($s5)
/* 21F4 */ lw     $a0, 0x0($s2)
/* 21F8 */ lw     $t8, 0x0($t7)
/* 21FC */ lw     $t9, 0x1C($t8)  # gDLL_curves[6]
/* 2200 */ jalr   $t9
/* 2204 */ nop
/* 2208 */ lw     $gp, 0x30($sp)
/* 220C */ or     $a0, $v0, $zero
/* 2210 */ addiu  $a1, $sp, 0x68
/* 2214 */ lw     $t9, GOT_text($gp)
/* 2218 */ or     $a2, $s3, $zero
/* 221C */ addiu  $t9, $t9, %lo(camPathFindStart)
/* 2220 */ jalr   $t9
/* 2224 */ nop
/* 2228 */ lw     $t0, 0x0($s5)
/* 222C */ lw     $gp, 0x30($sp)
/* 2230 */ lw     $a0, 0x0($s6)
/* 2234 */ lw     $t2, 0x0($t0)
/* 2238 */ lw     $t9, 0x1C($t2)  # gDLL_curves[6]
/* 223C */ jalr   $t9
/* 2240 */ nop
/* 2244 */ lw     $gp, 0x30($sp)
/* 2248 */ or     $a0, $v0, $zero
/* 224C */ addiu  $a1, $sp, 0x64
/* 2250 */ lw     $t9, GOT_text($gp)
/* 2254 */ or     $a2, $s3, $zero
/* 2258 */ addiu  $t9, $t9, %lo(camPathFindStart)
/* 225C */ jalr   $t9
/* 2260 */ nop
/* 2264 */ lw     $t3, 0x14($v0)
/* 2268 */ lw     $gp, 0x30($sp)
/* 226C */ or     $s4, $zero, $zero
/* 2270 */ sw     $t3, 0x0($s6)
/* 2274 */ lw     $t1, 0x68($sp)
/* 2278 */ blezl  $t1, .L2344
/* 227C */ lw     $ra, 0x34($sp)
/* 2280 */ lw     $t4, 0x0($s5)
.L2284:
/* 2284 */ lw     $a0, 0x0($s6)
/* 2288 */ lw     $t6, 0x0($t4)
/* 228C */ lw     $t9, 0x1C($t6)  # gDLL_curves[6]
/* 2290 */ jalr   $t9
/* 2294 */ nop
/* 2298 */ lw     $gp, 0x30($sp)
/* 229C */ or     $s2, $v0, $zero
/* 22A0 */ or     $s0, $zero, $zero
/* 22A4 */ sll    $t5, $s0, 2
.L22A8:
/* 22A8 */ addu   $s1, $s2, $t5
/* 22AC */ lw     $a0, 0x1C($s1)
/* 22B0 */ bltzl  $a0, .L2320
/* 22B4 */ addiu  $s0, $s0, 0x1
/* 22B8 */ lb     $t7, 0x1B($s2)
/* 22BC */ addiu  $t8, $zero, 0x1
/* 22C0 */ sllv   $t0, $t8, $s0
/* 22C4 */ and    $t2, $t7, $t0
/* 22C8 */ bnel   $t2, $zero, .L2320
/* 22CC */ addiu  $s0, $s0, 0x1
/* 22D0 */ lw     $t3, 0x0($s5)
/* 22D4 */ lw     $t1, 0x0($t3)
/* 22D8 */ lw     $t9, 0x1C($t1)  # gDLL_curves[6]
/* 22DC */ jalr   $t9
/* 22E0 */ nop
/* 22E4 */ beqz   $v0, .L231C
/* 22E8 */ lw     $gp, 0x30($sp)
/* 22EC */ lbu    $t4, 0x31($v0)
/* 22F0 */ beql   $s3, $t4, .L2314
/* 22F4 */ lw     $t8, 0x1C($s1)
/* 22F8 */ lbu    $t6, 0x32($v0)
/* 22FC */ beql   $s3, $t6, .L2314
/* 2300 */ lw     $t8, 0x1C($s1)
/* 2304 */ lbu    $t5, 0x33($v0)
/* 2308 */ bnel   $s3, $t5, .L2320
/* 230C */ addiu  $s0, $s0, 0x1
/* 2310 */ lw     $t8, 0x1C($s1)
.L2314:
/* 2314 */ addiu  $s0, $zero, 0x5
/* 2318 */ sw     $t8, 0x0($s6)
.L231C:
/* 231C */ addiu  $s0, $s0, 0x1
.L2320:
/* 2320 */ slti   $at, $s0, 0x5
/* 2324 */ bnel   $at, $zero, .L22A8
/* 2328 */ sll    $t5, $s0, 2
/* 232C */ lw     $t7, 0x68($sp)
/* 2330 */ addiu  $s4, $s4, 0x1
/* 2334 */ slt    $at, $s4, $t7
/* 2338 */ bnel   $at, $zero, .L2284
/* 233C */ lw     $t4, 0x0($s5)
/* 2340 */ lw     $ra, 0x34($sp)
.L2344:
/* 2344 */ lw     $s0, 0x14($sp)
/* 2348 */ lw     $s1, 0x18($sp)
/* 234C */ lw     $s2, 0x1C($sp)
/* 2350 */ lw     $s3, 0x20($sp)
/* 2354 */ lw     $s4, 0x24($sp)
/* 2358 */ lw     $s5, 0x28($sp)
/* 235C */ lw     $s6, 0x2C($sp)
/* 2360 */ jr     $ra
/* 2364 */ addiu  $sp, $sp, 0x78
/* 2368 */ nop
/* 236C */ nop

dll_rodata
ro_0:
    .asciz "PATHCAM error: need at least two control points\n"
    .balign 4
ro_34:
    .word 0x3E99999A  # 0.3f
ro_38:
    .word 0x3DCCCCCD  # 0.1f
ro_3C:
    .word 0x3E4CCCCD  # 0.2f
ro_40:
    .word 0x477FFF00  # 65535f
ro_44:
    .word 0x477FFF00  # 65535f
ro_48:
    .word 0x477FFF00  # 65535f
ro_4C:
    .word 0x477FFF00  # 65535f

dll_bss
bss_0: .space 0x10
