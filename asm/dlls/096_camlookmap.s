# DLL 96 (id 0x60): camlookmap (near copy of camlook, through the player's eyes; DBmap asks for it when the player holds the map up)
# text 0x1430, rodata 0x50, data 0x0, bss 0x10
.include "dll.inc"

dll_header 4, 1, 0
dll_ctor   camlookmap_ctor
dll_dtor   camlookmap_dtor
dll_export camlookmapStart  # 0
dll_export camlookmapUpdate  # 1
dll_export camlookmapEnd  # 2
dll_export camlookmapRequestReturn  # 3
dll_header_end

dll_got
got_import mmAlloc, 0x10
got_import gDLL_camcontrol, 0x14
got_import curveEvalHermite, 0x18
got_import curveCoefHermite, 0x1C
got_import sqrtf, 0x20
got_import sinCosF_A, 0x24
got_import sinCosF_B, 0x28
got_import curveMoveInit, 0x2C
got_import arctan2f, 0x30
got_import curveMoveAdvance, 0x34
got_import objGetPlayer, 0x38
got_import mmFree, 0x3C
got_import joyClampStickX, 0x40
got_import joyClampStickY, 0x44
got_import D_8008C950, 0x48
got_import geomBoxOfSpheres, 0x4C
got_import hitTrackCollect, 0x50
got_import hitTrackMoveSpheres, 0x54
dll_gp_relocs
    .word camlookmapStart
    .word camlookmapUpdate
    .word camlookmapEnd
    .word camlookmapRequestReturn
    .word camlookmapFlyIn
    .word camlookmapTurn
    .word camlookmapStartReturn
    .word camlookmapStartFlyBack
dll_data_relocs
dll_got_end

dll_text

glabel camlookmap_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel camlookmap_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# Works out a flight to the eyes of the player.
# export 0
glabel camlookmapStart
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x70
/* 0028 */ sw     $s2, 0x24($sp)
/* 002C */ or     $s2, $a0, $zero
/* 0030 */ sw     $ra, 0x2C($sp)
/* 0034 */ sw     $gp, 0x28($sp)
/* 0038 */ sw     $s1, 0x20($sp)
/* 003C */ sw     $s0, 0x1C($sp)
/* 0040 */ sw     $a1, 0x74($sp)
/* 0044 */ sw     $a2, 0x78($sp)
/* 0048 */ lw     $t9, GOT_mmAlloc($gp)
/* 004C */ lw     $s1, 0xA0($s2)
/* 0050 */ addiu  $a0, $zero, 0x120
/* 0054 */ addiu  $a1, $zero, 0xF
/* 0058 */ jalr   $t9
/* 005C */ or     $a2, $zero, $zero
/* 0060 */ lw     $gp, 0x28($sp)
/* 0064 */ lw     $s0, GOT_bss($gp)
/* 0068 */ lw     $t6, GOT_gDLL_camcontrol($gp)
/* 006C */ addiu  $s0, $s0, %lo(bss_0)
/* 0070 */ sw     $v0, 0x0($s0)
/* 0074 */ lw     $t6, 0x0($t6)
/* 0078 */ lw     $t7, 0x0($t6)
/* 007C */ lw     $t9, 0x18($t7)  # gDLL_camcontrol[5]
/* 0080 */ jalr   $t9
/* 0084 */ nop
/* 0088 */ lw     $a1, 0x0($s0)
/* 008C */ lw     $gp, 0x28($sp)
/* 0090 */ addiu  $a0, $sp, 0x50
/* 0094 */ addiu  $t8, $a1, 0x114
/* 0098 */ sw     $t8, 0x10($sp)
/* 009C */ lw     $t0, 0x4($v0)
/* 00A0 */ or     $a3, $zero, $zero
/* 00A4 */ addiu  $a2, $a1, 0x4
/* 00A8 */ lw     $t1, 0x0($t0)
/* 00AC */ lw     $t9, 0x20($t1)
/* 00B0 */ jalr   $t9
/* 00B4 */ nop
/* 00B8 */ lh     $t2, 0x0($s2)
/* 00BC */ lh     $t4, 0x0($s1)
/* 00C0 */ ori    $at, $zero, 0x8000
/* 00C4 */ negu   $t3, $t2
/* 00C8 */ subu   $v1, $t3, $t4
/* 00CC */ addu   $v1, $v1, $at
/* 00D0 */ sll    $t5, $v1, 16
/* 00D4 */ sra    $t6, $t5, 16
/* 00D8 */ lw     $gp, 0x28($sp)
/* 00DC */ bgez   $t6, .LF0
/* 00E0 */ or     $v1, $t6, $zero
/* 00E4 */ negu   $t7, $t6
/* 00E8 */ b      .LF4
/* 00EC */ sh     $t7, 0x4C($sp)
.LF0:
/* 00F0 */ sh     $v1, 0x4C($sp)
.LF4:
/* 00F4 */ mtc1   $v1, $f4
/* 00F8 */ lui    $at, 0x4248
/* 00FC */ mtc1   $at, $f8
/* 0100 */ cvt.s.w $f6, $f4
/* 0104 */ lw     $a1, 0x0($s0)
/* 0108 */ addiu  $t9, $zero, 0x4
/* 010C */ lw     $t4, GOT_curveEvalHermite($gp)
/* 0110 */ addiu  $t8, $a1, 0x10
/* 0114 */ lw     $t6, GOT_curveCoefHermite($gp)
/* 0118 */ div.s  $f10, $f6, $f8
/* 011C */ swc1   $f10, 0x58($sp)
/* 0120 */ sw     $t8, 0xFC($a1)
/* 0124 */ lw     $a1, 0x0($s0)
/* 0128 */ addiu  $t0, $a1, 0x20
/* 012C */ sw     $t0, 0x100($a1)
/* 0130 */ lw     $a1, 0x0($s0)
/* 0134 */ addiu  $t1, $a1, 0x30
/* 0138 */ sw     $t1, 0x104($a1)
/* 013C */ lw     $t2, 0x0($s0)
/* 0140 */ sw     $t9, 0x108($t2)
/* 0144 */ lw     $t3, 0x0($s0)
/* 0148 */ sw     $zero, 0xF8($t3)
/* 014C */ lw     $t5, 0x0($s0)
/* 0150 */ sw     $t4, 0x10C($t5)
/* 0154 */ lw     $t7, 0x0($s0)
/* 0158 */ sw     $t6, 0x110($t7)
/* 015C */ lwc1   $f6, 0xC($s1)
/* 0160 */ lwc1   $f4, 0xC($s2)
/* 0164 */ lwc1   $f10, 0x14($s1)
/* 0168 */ lwc1   $f8, 0x14($s2)
/* 016C */ sub.s  $f14, $f4, $f6
/* 0170 */ lw     $t9, GOT_sqrtf($gp)
/* 0174 */ sub.s  $f16, $f8, $f10
/* 0178 */ mul.s  $f4, $f14, $f14
/* 017C */ swc1   $f14, 0x6C($sp)
/* 0180 */ mul.s  $f6, $f16, $f16
/* 0184 */ swc1   $f16, 0x68($sp)
/* 0188 */ jalr   $t9
/* 018C */ add.s  $f12, $f4, $f6
/* 0190 */ lwc1   $f14, 0x6C($sp)
/* 0194 */ lwc1   $f16, 0x68($sp)
/* 0198 */ lw     $gp, 0x28($sp)
/* 019C */ div.s  $f14, $f14, $f0
/* 01A0 */ lh     $a0, 0x0($s1)
/* 01A4 */ lw     $t9, GOT_sinCosF_A($gp)
/* 01A8 */ div.s  $f16, $f16, $f0
/* 01AC */ swc1   $f14, 0x6C($sp)
/* 01B0 */ jalr   $t9
/* 01B4 */ swc1   $f16, 0x68($sp)
/* 01B8 */ lw     $gp, 0x28($sp)
/* 01BC */ neg.s  $f12, $f0
/* 01C0 */ lh     $a0, 0x0($s1)
/* 01C4 */ lw     $t9, GOT_sinCosF_B($gp)
/* 01C8 */ swc1   $f12, 0x60($sp)
/* 01CC */ jalr   $t9
/* 01D0 */ nop
/* 01D4 */ lwc1   $f8, 0xC($s2)
/* 01D8 */ lw     $t8, 0x0($s0)
/* 01DC */ lw     $gp, 0x28($sp)
/* 01E0 */ lwc1   $f12, 0x60($sp)
/* 01E4 */ lwc1   $f14, 0x6C($sp)
/* 01E8 */ lwc1   $f16, 0x68($sp)
/* 01EC */ swc1   $f8, 0x10($t8)
/* 01F0 */ lw     $t0, 0x0($s0)
/* 01F4 */ lwc1   $f10, 0xC($s1)
/* 01F8 */ neg.s  $f4, $f16
/* 01FC */ lui    $at, 0x42B4
/* 0200 */ swc1   $f10, 0x14($t0)
/* 0204 */ lwc1   $f6, 0x58($sp)
/* 0208 */ lw     $t1, 0x0($s0)
/* 020C */ mtc1   $zero, $f18
/* 0210 */ mul.s  $f8, $f4, $f6
/* 0214 */ mtc1   $at, $f6
/* 0218 */ lui    $at, 0x41D8
/* 021C */ swc1   $f8, 0x18($t1)
/* 0220 */ lh     $t9, 0x4C($sp)
/* 0224 */ lw     $t2, 0x0($s0)
/* 0228 */ mtc1   $t9, $f10
/* 022C */ nop
/* 0230 */ cvt.s.w $f4, $f10
/* 0234 */ div.s  $f2, $f4, $f6
/* 0238 */ mtc1   $at, $f6
/* 023C */ lui    $at, 0x40A0
/* 0240 */ mul.s  $f8, $f12, $f2
/* 0244 */ swc1   $f8, 0x1C($t2)
/* 0248 */ lw     $t3, 0x0($s0)
/* 024C */ lwc1   $f10, 0x10($s2)
/* 0250 */ swc1   $f10, 0x20($t3)
/* 0254 */ lwc1   $f4, 0x10($s1)
/* 0258 */ lw     $t4, 0x0($s0)
/* 025C */ add.s  $f8, $f4, $f6
/* 0260 */ swc1   $f8, 0x24($t4)
/* 0264 */ lw     $t5, 0x0($s0)
/* 0268 */ swc1   $f18, 0x28($t5)
/* 026C */ lw     $t6, 0x0($s0)
/* 0270 */ swc1   $f18, 0x2C($t6)
/* 0274 */ lw     $t7, 0x0($s0)
/* 0278 */ lwc1   $f10, 0x14($s2)
/* 027C */ swc1   $f10, 0x30($t7)
/* 0280 */ lw     $t8, 0x0($s0)
/* 0284 */ lwc1   $f4, 0x14($s1)
/* 0288 */ neg.s  $f10, $f0
/* 028C */ mtc1   $at, $f0
/* 0290 */ swc1   $f4, 0x34($t8)
/* 0294 */ lwc1   $f6, 0x58($sp)
/* 0298 */ lw     $t0, 0x0($s0)
/* 029C */ mul.s  $f8, $f14, $f6
/* 02A0 */ swc1   $f8, 0x38($t0)
/* 02A4 */ swc1   $f10, 0x40($sp)
/* 02A8 */ lwc1   $f4, 0x40($sp)
/* 02AC */ lw     $t1, 0x0($s0)
/* 02B0 */ mul.s  $f6, $f4, $f2
/* 02B4 */ swc1   $f6, 0x3C($t1)
/* 02B8 */ lw     $t9, 0x0($s0)
/* 02BC */ mul.s  $f10, $f12, $f0
/* 02C0 */ swc1   $f18, 0x18($t9)
/* 02C4 */ lw     $t2, 0x0($s0)
/* 02C8 */ swc1   $f18, 0x1C($t2)
/* 02CC */ lw     $t3, 0x0($s0)
/* 02D0 */ swc1   $f18, 0x28($t3)
/* 02D4 */ lw     $t4, 0x0($s0)
/* 02D8 */ swc1   $f18, 0x2C($t4)
/* 02DC */ lw     $t5, 0x0($s0)
/* 02E0 */ swc1   $f18, 0x38($t5)
/* 02E4 */ lw     $t6, 0x0($s0)
/* 02E8 */ swc1   $f18, 0x3C($t6)
/* 02EC */ lw     $a1, 0x0($s0)
/* 02F0 */ lwc1   $f8, 0x14($a1)
/* 02F4 */ add.s  $f4, $f8, $f10
/* 02F8 */ swc1   $f4, 0x14($a1)
/* 02FC */ lwc1   $f8, 0x40($sp)
/* 0300 */ lw     $a1, 0x0($s0)
/* 0304 */ mul.s  $f10, $f8, $f0
/* 0308 */ lwc1   $f6, 0x34($a1)
/* 030C */ add.s  $f4, $f6, $f10
/* 0310 */ swc1   $f4, 0x34($a1)
/* 0314 */ lw     $t9, GOT_curveMoveInit($gp)
/* 0318 */ lw     $a0, 0x0($s0)
/* 031C */ jalr   $t9
/* 0320 */ addiu  $a0, $a0, 0x78
/* 0324 */ lw     $gp, 0x28($sp)
/* 0328 */ lw     $a1, 0x0($s0)
/* 032C */ lwc1   $f8, 0xC($s2)
/* 0330 */ lw     $t9, GOT_arctan2f($gp)
/* 0334 */ lwc1   $f10, 0x14($s2)
/* 0338 */ lwc1   $f6, 0x14($a1)
/* 033C */ lwc1   $f4, 0x34($a1)
/* 0340 */ sub.s  $f12, $f8, $f6
/* 0344 */ jalr   $t9
/* 0348 */ sub.s  $f14, $f10, $f4
/* 034C */ lh     $t7, 0x0($s2)
/* 0350 */ ori    $t8, $zero, 0x8000
/* 0354 */ subu   $t1, $t8, $v0
/* 0358 */ subu   $v1, $t7, $t1
/* 035C */ sll    $t9, $v1, 16
/* 0360 */ sra    $t2, $t9, 16
/* 0364 */ ori    $at, $zero, 0x8001
/* 0368 */ slt    $at, $t2, $at
/* 036C */ mtc1   $zero, $f18
/* 0370 */ or     $v1, $t2, $zero
/* 0374 */ bnez   $at, .L390
/* 0378 */ lw     $gp, 0x28($sp)
/* 037C */ lui    $at, 0xFFFF
/* 0380 */ ori    $at, $at, 0x1
/* 0384 */ addu   $v1, $t2, $at
/* 0388 */ sll    $t3, $v1, 16
/* 038C */ sra    $v1, $t3, 16
.L390:
/* 0390 */ slti   $at, $v1, -0x8000
/* 0394 */ beqz   $at, .L3A8
/* 0398 */ ori    $at, $zero, 0xFFFF
/* 039C */ addu   $v1, $v1, $at
/* 03A0 */ sll    $t5, $v1, 16
/* 03A4 */ sra    $v1, $t5, 16
.L3A8:
/* 03A8 */ mtc1   $v1, $f8
/* 03AC */ lw     $t8, 0x0($s0)
/* 03B0 */ lui    $at, 0x4700
/* 03B4 */ cvt.s.w $f6, $f8
/* 03B8 */ mtc1   $at, $f10
/* 03BC */ lui    $at, 0xC700
/* 03C0 */ swc1   $f6, 0x40($t8)
/* 03C4 */ lw     $t0, 0x0($s0)
/* 03C8 */ swc1   $f18, 0x44($t0)
/* 03CC */ lw     $t7, 0x0($s0)
/* 03D0 */ swc1   $f18, 0x48($t7)
/* 03D4 */ lw     $t1, 0x0($s0)
/* 03D8 */ swc1   $f18, 0x4C($t1)
/* 03DC */ lw     $a1, 0x0($s0)
/* 03E0 */ lwc1   $f0, 0x40($a1)
/* 03E4 */ lwc1   $f12, 0x44($a1)
/* 03E8 */ sub.s  $f2, $f0, $f12
/* 03EC */ c.lt.s $f10, $f2
/* 03F0 */ nop
/* 03F4 */ bc1tl  .L418
/* 03F8 */ c.lt.s $f0, $f18
/* 03FC */ mtc1   $at, $f4
/* 0400 */ nop
/* 0404 */ c.lt.s $f2, $f4
/* 0408 */ nop
/* 040C */ bc1fl  .L464
/* 0410 */ lh     $t9, 0x2($s2)
/* 0414 */ c.lt.s $f0, $f18
.L418:
/* 0418 */ nop
/* 041C */ bc1fl  .L440
/* 0420 */ c.lt.s $f12, $f18
/* 0424 */ lw     $at, GOT_ro($gp)
/* 0428 */ lwc1   $f8, %lo(ro_C)($at)
/* 042C */ add.s  $f6, $f0, $f8
/* 0430 */ swc1   $f6, 0x40($a1)
/* 0434 */ b      .L460
/* 0438 */ lw     $a1, 0x0($s0)
/* 043C */ c.lt.s $f12, $f18
.L440:
/* 0440 */ nop
/* 0444 */ bc1fl  .L464
/* 0448 */ lh     $t9, 0x2($s2)
/* 044C */ lw     $at, GOT_ro($gp)
/* 0450 */ lwc1   $f10, %lo(ro_10)($at)
/* 0454 */ add.s  $f4, $f12, $f10
/* 0458 */ swc1   $f4, 0x44($a1)
/* 045C */ lw     $a1, 0x0($s0)
.L460:
/* 0460 */ lh     $t9, 0x2($s2)
.L464:
/* 0464 */ lw     $at, GOT_bss($gp)
/* 0468 */ addiu  $t6, $zero, 0x1
/* 046C */ mtc1   $t9, $f8
/* 0470 */ nop
/* 0474 */ cvt.s.w $f6, $f8
/* 0478 */ swc1   $f6, 0x50($a1)
/* 047C */ lw     $t2, 0x0($s0)
/* 0480 */ swc1   $f18, 0x54($t2)
/* 0484 */ lw     $t3, 0x0($s0)
/* 0488 */ swc1   $f18, 0x58($t3)
/* 048C */ lw     $t4, 0x0($s0)
/* 0490 */ swc1   $f18, 0x5C($t4)
/* 0494 */ lw     $t5, 0x0($s0)
/* 0498 */ sb     $zero, 0x11C($t5)
/* 049C */ sb     $t6, 0x118($s2)
/* 04A0 */ sb     $zero, %lo(bss_4)($at)
/* 04A4 */ lw     $ra, 0x2C($sp)
/* 04A8 */ lw     $s0, 0x1C($sp)
/* 04AC */ lw     $s1, 0x20($sp)
/* 04B0 */ lw     $s2, 0x24($sp)
/* 04B4 */ jr     $ra
/* 04B8 */ addiu  $sp, $sp, 0x70

# Per frame: like camLookUpdate.
# export 1
glabel camlookmapUpdate
/* 04BC */ lui    $gp, 0x0
/* 04C0 */ ori    $gp, $gp, 0x0
/* 04C4 */ nop
/* 04C8 */ addiu  $sp, $sp, -0x60
/* 04CC */ sw     $s1, 0x2C($sp)
/* 04D0 */ lw     $s1, GOT_bss($gp)
/* 04D4 */ sw     $s0, 0x28($sp)
/* 04D8 */ or     $s0, $a0, $zero
/* 04DC */ sw     $ra, 0x34($sp)
/* 04E0 */ sw     $gp, 0x30($sp)
/* 04E4 */ addiu  $s1, $s1, %lo(bss_0)
/* 04E8 */ lw     $v1, 0x0($s1)
/* 04EC */ lbu    $t6, 0x11C($v1)
/* 04F0 */ sltiu  $at, $t6, 0x5
/* 04F4 */ beqz   $at, .L870
/* 04F8 */ nop
/* 04FC */ lw     $at, GOT_ro($gp)
/* 0500 */ sll    $t6, $t6, 2
/* 0504 */ addu   $at, $at, $t6
/* 0508 */ lw     $t6, %lo(jtbl_14)($at)
/* 050C */ addu   $t6, $t6, $gp
/* 0510 */ jr     $t6
/* 0514 */ nop
.L518:
/* 0518 */ lw     $t9, GOT_text($gp)
/* 051C */ or     $a0, $s0, $zero
/* 0520 */ lw     $a1, 0xA0($s0)
/* 0524 */ addiu  $t9, $t9, %lo(camlookmapFlyIn)
/* 0528 */ jalr   $t9
/* 052C */ nop
/* 0530 */ lw     $t7, 0x0($s1)
/* 0534 */ lw     $gp, 0x30($sp)
/* 0538 */ addiu  $t8, $zero, 0x1
/* 053C */ sb     $v0, 0x11C($t7)
/* 0540 */ b      .L870
/* 0544 */ sb     $t8, 0x118($s0)
.L548:
/* 0548 */ lw     $t9, GOT_curveMoveAdvance($gp)
/* 054C */ addiu  $a0, $v1, 0x78
/* 0550 */ lui    $a1, 0x447A
/* 0554 */ jalr   $t9
/* 0558 */ nop
/* 055C */ beqz   $v0, .L5A0
/* 0560 */ lw     $gp, 0x30($sp)
/* 0564 */ lw     $t9, 0xA0($s0)
/* 0568 */ lwc1   $f4, 0xC($s0)
/* 056C */ lw     $t0, 0x0($s1)
/* 0570 */ lwc1   $f6, 0xC($t9)
/* 0574 */ addiu  $t3, $zero, 0x2
/* 0578 */ sub.s  $f8, $f4, $f6
/* 057C */ swc1   $f8, 0x8($t0)
/* 0580 */ lw     $t1, 0xA0($s0)
/* 0584 */ lwc1   $f10, 0x14($s0)
/* 0588 */ lw     $t2, 0x0($s1)
/* 058C */ lwc1   $f16, 0x14($t1)
/* 0590 */ sub.s  $f18, $f10, $f16
/* 0594 */ swc1   $f18, 0xC($t2)
/* 0598 */ lw     $t4, 0x0($s1)
/* 059C */ sb     $t3, 0x11C($t4)
.L5A0:
/* 05A0 */ lw     $t5, 0x0($s1)
/* 05A4 */ addiu  $t8, $zero, 0x1
/* 05A8 */ lwc1   $f4, 0xE0($t5)
/* 05AC */ sb     $t8, 0x118($s0)
/* 05B0 */ trunc.w.s $f6, $f4
/* 05B4 */ mfc1   $t7, $f6
/* 05B8 */ b      .L870
/* 05BC */ sh     $t7, 0x0($s0)
.L5C0:
/* 05C0 */ lw     $t9, GOT_text($gp)
/* 05C4 */ or     $a0, $s0, $zero
/* 05C8 */ addiu  $t9, $t9, %lo(camlookmapTurn)
/* 05CC */ jalr   $t9
/* 05D0 */ nop
/* 05D4 */ lw     $gp, 0x30($sp)
/* 05D8 */ lw     $t9, GOT_bss($gp)
/* 05DC */ lb     $t9, %lo(bss_4)($t9)
/* 05E0 */ beqz   $t9, .L60C
/* 05E4 */ nop
/* 05E8 */ lw     $t9, GOT_text($gp)
/* 05EC */ or     $a0, $s0, $zero
/* 05F0 */ addiu  $t9, $t9, %lo(camlookmapStartReturn)
/* 05F4 */ jalr   $t9
/* 05F8 */ nop
/* 05FC */ lw     $t1, 0x0($s1)
/* 0600 */ lw     $gp, 0x30($sp)
/* 0604 */ addiu  $t0, $zero, 0x3
/* 0608 */ sb     $t0, 0x11C($t1)
.L60C:
/* 060C */ b      .L870
/* 0610 */ sb     $zero, 0x118($s0)
.L614:
/* 0614 */ lw     $t9, GOT_curveMoveAdvance($gp)
/* 0618 */ addiu  $a0, $v1, 0x78
/* 061C */ lui    $a1, 0x447A
/* 0620 */ jalr   $t9
/* 0624 */ nop
/* 0628 */ lw     $t2, 0x0($s1)
/* 062C */ lw     $gp, 0x30($sp)
/* 0630 */ lwc1   $f8, 0xE0($t2)
/* 0634 */ trunc.w.s $f10, $f8
/* 0638 */ mfc1   $t4, $f10
/* 063C */ nop
/* 0640 */ sh     $t4, 0x0($s0)
/* 0644 */ lw     $t5, 0x0($s1)
/* 0648 */ lwc1   $f16, 0xE4($t5)
/* 064C */ trunc.w.s $f18, $f16
/* 0650 */ mfc1   $t7, $f18
/* 0654 */ beqz   $v0, .L684
/* 0658 */ sh     $t7, 0x2($s0)
/* 065C */ lw     $t9, GOT_text($gp)
/* 0660 */ or     $a0, $s0, $zero
/* 0664 */ lw     $a1, 0xA0($s0)
/* 0668 */ addiu  $t9, $t9, %lo(camlookmapStartFlyBack)
/* 066C */ jalr   $t9
/* 0670 */ nop
/* 0674 */ lw     $t9, 0x0($s1)
/* 0678 */ lw     $gp, 0x30($sp)
/* 067C */ addiu  $t8, $zero, 0x4
/* 0680 */ sb     $t8, 0x11C($t9)
.L684:
/* 0684 */ b      .L870
/* 0688 */ sb     $zero, 0x118($s0)
.L68C:
/* 068C */ lw     $at, GOT_ro($gp)
/* 0690 */ lwc1   $f4, 0x78($v1)
/* 0694 */ mtc1   $zero, $f2
/* 0698 */ lwc1   $f6, %lo(ro_28)($at)
/* 069C */ lui    $at, 0x3FA0
/* 06A0 */ mtc1   $at, $f8
/* 06A4 */ sub.s  $f0, $f4, $f6
/* 06A8 */ c.lt.s $f0, $f2
/* 06AC */ nop
/* 06B0 */ bc1f   .L6BC
/* 06B4 */ nop
/* 06B8 */ mov.s  $f0, $f2
.L6BC:
/* 06BC */ mul.s  $f0, $f0, $f8
/* 06C0 */ lui    $at, 0x437F
/* 06C4 */ mtc1   $at, $f10
/* 06C8 */ lw     $t2, 0xA0($s0)
/* 06CC */ lui    $a1, 0x40A0
/* 06D0 */ mul.s  $f16, $f0, $f10
/* 06D4 */ trunc.w.s $f18, $f16
/* 06D8 */ mfc1   $t1, $f18
/* 06DC */ nop
/* 06E0 */ sb     $t1, 0x36($t2)
/* 06E4 */ lw     $t9, GOT_curveMoveAdvance($gp)
/* 06E8 */ lw     $a0, 0x0($s1)
/* 06EC */ jalr   $t9
/* 06F0 */ addiu  $a0, $a0, 0x78
/* 06F4 */ beqz   $v0, .L744
/* 06F8 */ lw     $gp, 0x30($sp)
/* 06FC */ lw     $t4, GOT_gDLL_camcontrol($gp)
/* 0700 */ addiu  $t3, $zero, 0xFF
/* 0704 */ sw     $t3, 0x18($sp)
/* 0708 */ lw     $t4, 0x0($t4)
/* 070C */ sw     $zero, 0x10($sp)
/* 0710 */ sw     $zero, 0x14($sp)
/* 0714 */ lw     $t5, 0x0($t4)
/* 0718 */ addiu  $a0, $zero, 0x54
/* 071C */ or     $a1, $zero, $zero
/* 0720 */ lw     $t9, 0x1C($t5)  # gDLL_camcontrol[6]
/* 0724 */ addiu  $a2, $zero, 0x1
/* 0728 */ or     $a3, $zero, $zero
/* 072C */ jalr   $t9
/* 0730 */ nop
/* 0734 */ lw     $t7, 0xA0($s0)
/* 0738 */ lw     $gp, 0x30($sp)
/* 073C */ addiu  $t6, $zero, 0xFF
/* 0740 */ sb     $t6, 0x36($t7)
.L744:
/* 0744 */ lw     $t8, 0x0($s1)
/* 0748 */ lw     $t1, GOT_gDLL_camcontrol($gp)
/* 074C */ lwc1   $f4, 0xE0($t8)
/* 0750 */ swc1   $f4, 0xC($s0)
/* 0754 */ lw     $t0, 0x0($s1)
/* 0758 */ lwc1   $f6, 0xE8($t0)
/* 075C */ swc1   $f6, 0x14($s0)
/* 0760 */ lw     $t1, 0x0($t1)
/* 0764 */ lw     $t2, 0x0($t1)
/* 0768 */ lw     $t9, 0x18($t2)  # gDLL_camcontrol[5]
/* 076C */ jalr   $t9
/* 0770 */ nop
/* 0774 */ lw     $v1, 0x0($s1)
/* 0778 */ sw     $v0, 0x3C($sp)
/* 077C */ lw     $gp, 0x30($sp)
/* 0780 */ addiu  $t3, $v1, 0x74
/* 0784 */ sw     $t3, 0x10($sp)
/* 0788 */ lw     $t4, 0x4($v0)
/* 078C */ or     $a0, $s0, $zero
/* 0790 */ addiu  $a1, $zero, 0x2
/* 0794 */ lw     $t5, 0x0($t4)
/* 0798 */ or     $a2, $zero, $zero
/* 079C */ addiu  $a3, $v1, 0x70
/* 07A0 */ lw     $t9, 0x24($t5)
/* 07A4 */ jalr   $t9
/* 07A8 */ nop
/* 07AC */ lw     $t6, 0x3C($sp)
/* 07B0 */ lw     $v1, 0x0($s1)
/* 07B4 */ lw     $gp, 0x30($sp)
/* 07B8 */ lw     $t7, 0x4($t6)
/* 07BC */ or     $a0, $s0, $zero
/* 07C0 */ lw     $a1, 0xA0($s0)
/* 07C4 */ lw     $t8, 0x0($t7)
/* 07C8 */ lw     $a2, 0x70($v1)
/* 07CC */ lw     $a3, 0x74($v1)
/* 07D0 */ lw     $t9, 0x1C($t8)
/* 07D4 */ jalr   $t9
/* 07D8 */ nop
/* 07DC */ lw     $v0, 0xA0($s0)
/* 07E0 */ lwc1   $f8, 0xC($s0)
/* 07E4 */ lwc1   $f16, 0x14($s0)
/* 07E8 */ lwc1   $f10, 0xC($v0)
/* 07EC */ lwc1   $f18, 0x14($v0)
/* 07F0 */ lui    $at, 0x42C8
/* 07F4 */ sub.s  $f0, $f8, $f10
/* 07F8 */ mtc1   $at, $f8
/* 07FC */ lw     $gp, 0x30($sp)
/* 0800 */ sub.s  $f2, $f16, $f18
/* 0804 */ mul.s  $f4, $f0, $f0
/* 0808 */ nop
/* 080C */ mul.s  $f6, $f2, $f2
/* 0810 */ add.s  $f12, $f4, $f6
/* 0814 */ c.lt.s $f12, $f8
/* 0818 */ nop
/* 081C */ bc1f   .L82C
/* 0820 */ nop
/* 0824 */ b      .L868
/* 0828 */ sh     $zero, 0x2($s0)
.L82C:
/* 082C */ lw     $t9, GOT_sqrtf($gp)
/* 0830 */ jalr   $t9
/* 0834 */ nop
/* 0838 */ lw     $t1, 0x3C($sp)
/* 083C */ lw     $t0, 0xA0($s0)
/* 0840 */ mfc1   $a2, $f0
/* 0844 */ lw     $t2, 0x4($t1)
/* 0848 */ lw     $gp, 0x30($sp)
/* 084C */ or     $a0, $s0, $zero
/* 0850 */ lw     $t3, 0x0($t2)
/* 0854 */ lw     $a1, 0x10($t0)
/* 0858 */ lw     $t9, 0x18($t3)
/* 085C */ jalr   $t9
/* 0860 */ nop
/* 0864 */ lw     $gp, 0x30($sp)
.L868:
/* 0868 */ addiu  $t4, $zero, 0x1
/* 086C */ sb     $t4, 0x118($s0)
.L870:
/* 0870 */ lw     $t9, GOT_objGetPlayer($gp)
/* 0874 */ jalr   $t9
/* 0878 */ nop
/* 087C */ lw     $t5, 0x68($v0)
/* 0880 */ lw     $gp, 0x30($sp)
/* 0884 */ or     $a0, $v0, $zero
/* 0888 */ lw     $t6, 0x0($t5)
/* 088C */ lw     $t9, 0x20($t6)
/* 0890 */ jalr   $t9
/* 0894 */ nop
/* 0898 */ beqz   $v0, .L928
/* 089C */ lw     $gp, 0x30($sp)
/* 08A0 */ lh     $a1, 0x0($v0)
/* 08A4 */ lh     $t8, 0x0($s0)
/* 08A8 */ ori    $at, $zero, 0x8001
/* 08AC */ negu   $a1, $a1
/* 08B0 */ subu   $v1, $t8, $a1
/* 08B4 */ sll    $t1, $v1, 16
/* 08B8 */ sra    $t2, $t1, 16
/* 08BC */ slt    $at, $t2, $at
/* 08C0 */ bnez   $at, .L8DC
/* 08C4 */ or     $v1, $t2, $zero
/* 08C8 */ lui    $at, 0xFFFF
/* 08CC */ ori    $at, $at, 0x1
/* 08D0 */ addu   $v1, $t2, $at
/* 08D4 */ sll    $t3, $v1, 16
/* 08D8 */ sra    $v1, $t3, 16
.L8DC:
/* 08DC */ slti   $at, $v1, -0x8000
/* 08E0 */ beqz   $at, .L8F4
/* 08E4 */ ori    $at, $zero, 0xFFFF
/* 08E8 */ addu   $v1, $v1, $at
/* 08EC */ sll    $t5, $v1, 16
/* 08F0 */ sra    $v1, $t5, 16
.L8F4:
/* 08F4 */ bltz   $v1, .L904
/* 08F8 */ negu   $a0, $v1
/* 08FC */ b      .L904
/* 0900 */ or     $a0, $v1, $zero
.L904:
/* 0904 */ slti   $at, $a0, 0x3FFF
/* 0908 */ beql   $at, $zero, .L92C
/* 090C */ lw     $ra, 0x34($sp)
/* 0910 */ blez   $v1, .L920
/* 0914 */ addiu  $a0, $zero, -0x3FFF
/* 0918 */ b      .L920
/* 091C */ addiu  $a0, $zero, 0x3FFF
.L920:
/* 0920 */ addu   $t9, $a0, $a1
/* 0924 */ sh     $t9, 0x0($s0)
.L928:
/* 0928 */ lw     $ra, 0x34($sp)
.L92C:
/* 092C */ lw     $s0, 0x28($sp)
/* 0930 */ lw     $s1, 0x2C($sp)
/* 0934 */ jr     $ra
/* 0938 */ addiu  $sp, $sp, 0x60

# Frees the record.
# export 2
glabel camlookmapEnd
/* 093C */ lui    $gp, 0x0
/* 0940 */ ori    $gp, $gp, 0x0
/* 0944 */ nop
/* 0948 */ addiu  $sp, $sp, -0x20
/* 094C */ sw     $ra, 0x1C($sp)
/* 0950 */ sw     $gp, 0x18($sp)
/* 0954 */ or     $a1, $a0, $zero
/* 0958 */ lw     $v0, 0xA0($a1)
/* 095C */ lw     $a0, GOT_bss($gp)
/* 0960 */ lh     $t6, 0x6($v0)
/* 0964 */ andi   $t7, $t6, 0xBFFF
/* 0968 */ sh     $t7, 0x6($v0)
/* 096C */ lw     $t9, GOT_mmFree($gp)
/* 0970 */ lw     $a0, %lo(bss_0)($a0)
/* 0974 */ jalr   $t9
/* 0978 */ nop
/* 097C */ lw     $gp, 0x18($sp)
/* 0980 */ lw     $ra, 0x1C($sp)
/* 0984 */ addiu  $sp, $sp, 0x20
/* 0988 */ jr     $ra
/* 098C */ nop

# export 3: values of size 1 that hold a 1 set the flag that camlookmapUpdate waits for
# export 3
glabel camlookmapRequestReturn
/* 0990 */ lui    $gp, 0x0
/* 0994 */ ori    $gp, $gp, 0x0
/* 0998 */ nop
/* 099C */ addiu  $v0, $zero, 0x1
/* 09A0 */ bne    $a1, $v0, .L9BC
/* 09A4 */ nop
/* 09A8 */ lb     $t6, 0x0($a0)
/* 09AC */ bne    $v0, $t6, .L9BC
/* 09B0 */ nop
/* 09B4 */ lw     $at, GOT_bss($gp)
/* 09B8 */ sb     $v0, %lo(bss_4)($at)
.L9BC:
/* 09BC */ jr     $ra
/* 09C0 */ nop

# Like camLookFlyIn.
glabel camlookmapFlyIn
/* 09C4 */ lui    $gp, 0x0
/* 09C8 */ ori    $gp, $gp, 0x0
/* 09CC */ nop
/* 09D0 */ addiu  $sp, $sp, -0x30
/* 09D4 */ sw     $s0, 0x18($sp)
/* 09D8 */ lw     $s0, GOT_bss($gp)
/* 09DC */ sw     $s1, 0x1C($sp)
/* 09E0 */ or     $s1, $a0, $zero
/* 09E4 */ sw     $ra, 0x24($sp)
/* 09E8 */ sw     $gp, 0x20($sp)
/* 09EC */ sw     $a1, 0x34($sp)
/* 09F0 */ addiu  $s0, $s0, %lo(bss_0)
/* 09F4 */ lw     $t9, GOT_curveMoveAdvance($gp)
/* 09F8 */ lw     $a0, 0x0($s0)
/* 09FC */ lui    $a1, 0x40A0
/* 0A00 */ jalr   $t9
/* 0A04 */ addiu  $a0, $a0, 0x78
/* 0A08 */ lw     $t6, 0x0($s0)
/* 0A0C */ sw     $v0, 0x2C($sp)
/* 0A10 */ lw     $gp, 0x20($sp)
/* 0A14 */ lwc1   $f4, 0xE0($t6)
/* 0A18 */ or     $a2, $zero, $zero
/* 0A1C */ swc1   $f4, 0xC($s1)
/* 0A20 */ lw     $t7, 0x0($s0)
/* 0A24 */ lwc1   $f6, 0xE4($t7)
/* 0A28 */ swc1   $f6, 0x10($s1)
/* 0A2C */ lw     $t8, 0x0($s0)
/* 0A30 */ lwc1   $f8, 0xE8($t8)
/* 0A34 */ swc1   $f8, 0x14($s1)
/* 0A38 */ lw     $v1, 0x0($s0)
/* 0A3C */ lw     $t9, GOT_curveEvalHermite($gp)
/* 0A40 */ addiu  $a0, $v1, 0x50
/* 0A44 */ jalr   $t9
/* 0A48 */ lw     $a1, 0x78($v1)
/* 0A4C */ trunc.w.s $f10, $f0
/* 0A50 */ lw     $gp, 0x20($sp)
/* 0A54 */ or     $a2, $zero, $zero
/* 0A58 */ mfc1   $t0, $f10
/* 0A5C */ nop
/* 0A60 */ sh     $t0, 0x2($s1)
/* 0A64 */ lw     $v1, 0x0($s0)
/* 0A68 */ lw     $t9, GOT_curveEvalHermite($gp)
/* 0A6C */ addiu  $a0, $v1, 0x40
/* 0A70 */ jalr   $t9
/* 0A74 */ lw     $a1, 0x78($v1)
/* 0A78 */ lw     $gp, 0x20($sp)
/* 0A7C */ lw     $t4, 0x0($s0)
/* 0A80 */ trunc.w.s $f18, $f0
/* 0A84 */ lw     $at, GOT_ro($gp)
/* 0A88 */ lwc1   $f4, 0x78($t4)
/* 0A8C */ mtc1   $zero, $f16
/* 0A90 */ lwc1   $f6, %lo(ro_2C)($at)
/* 0A94 */ mfc1   $a0, $f18
/* 0A98 */ lui    $at, 0x3FA0
/* 0A9C */ sub.s  $f2, $f4, $f6
/* 0AA0 */ mtc1   $at, $f8
/* 0AA4 */ sll    $t2, $a0, 16
/* 0AA8 */ sra    $a0, $t2, 16
/* 0AAC */ c.lt.s $f2, $f16
/* 0AB0 */ nop
/* 0AB4 */ bc1f   .LAC0
/* 0AB8 */ nop
/* 0ABC */ mov.s  $f2, $f16
.LAC0:
/* 0AC0 */ mul.s  $f2, $f2, $f8
/* 0AC4 */ lui    $at, 0x437F
/* 0AC8 */ mtc1   $at, $f10
/* 0ACC */ lw     $t9, 0xA0($s1)
/* 0AD0 */ addiu  $t7, $zero, 0xFF
/* 0AD4 */ mul.s  $f18, $f2, $f10
/* 0AD8 */ trunc.w.s $f4, $f18
/* 0ADC */ mfc1   $t6, $f4
/* 0AE0 */ nop
/* 0AE4 */ subu   $t8, $t7, $t6
/* 0AE8 */ sb     $t8, 0x36($t9)
/* 0AEC */ lw     $t0, 0x2C($sp)
/* 0AF0 */ beql   $t0, $zero, .LC8C
/* 0AF4 */ lw     $v1, 0x0($s0)
/* 0AF8 */ lw     $v1, 0x0($s0)
/* 0AFC */ addiu  $t4, $zero, 0x4
/* 0B00 */ lw     $t7, GOT_curveEvalHermite($gp)
/* 0B04 */ addiu  $t1, $v1, 0x40
/* 0B08 */ sw     $t1, 0xFC($v1)
/* 0B0C */ lw     $t2, 0x0($s0)
/* 0B10 */ lw     $t8, GOT_curveCoefHermite($gp)
/* 0B14 */ lw     $at, GOT_ro($gp)
/* 0B18 */ sw     $zero, 0x100($t2)
/* 0B1C */ lw     $t3, 0x0($s0)
/* 0B20 */ sw     $zero, 0x104($t3)
/* 0B24 */ lw     $t5, 0x0($s0)
/* 0B28 */ sw     $t4, 0x108($t5)
/* 0B2C */ lw     $t6, 0x0($s0)
/* 0B30 */ ori    $t5, $zero, 0x8000
/* 0B34 */ sw     $t7, 0x10C($t6)
/* 0B38 */ lw     $t9, 0x0($s0)
/* 0B3C */ sw     $t8, 0x110($t9)
/* 0B40 */ lw     $t0, 0x0($s0)
/* 0B44 */ sw     $zero, 0xF8($t0)
/* 0B48 */ lh     $t1, 0x0($s1)
/* 0B4C */ lw     $t2, 0x0($s0)
/* 0B50 */ mtc1   $t1, $f6
/* 0B54 */ nop
/* 0B58 */ cvt.s.w $f8, $f6
/* 0B5C */ swc1   $f8, 0x40($t2)
/* 0B60 */ lw     $t3, 0x34($sp)
/* 0B64 */ lw     $t9, 0x0($s0)
/* 0B68 */ lh     $t4, 0x0($t3)
/* 0B6C */ subu   $t7, $t5, $t4
/* 0B70 */ sll    $t6, $t7, 16
/* 0B74 */ sra    $t8, $t6, 16
/* 0B78 */ mtc1   $t8, $f10
/* 0B7C */ nop
/* 0B80 */ cvt.s.w $f18, $f10
/* 0B84 */ swc1   $f18, 0x44($t9)
/* 0B88 */ lw     $v1, 0x0($s0)
/* 0B8C */ lwc1   $f4, %lo(ro_30)($at)
/* 0B90 */ lwc1   $f2, 0x40($v1)
/* 0B94 */ lwc1   $f14, 0x44($v1)
/* 0B98 */ sub.s  $f0, $f2, $f14
/* 0B9C */ c.lt.s $f0, $f4
/* 0BA0 */ mov.s  $f12, $f0
/* 0BA4 */ bc1fl  .LBD4
/* 0BA8 */ lui    $at, 0x4700
/* 0BAC */ lw     $at, GOT_ro($gp)
/* 0BB0 */ lwc1   $f6, %lo(ro_34)($at)
/* 0BB4 */ c.lt.s $f6, $f12
/* 0BB8 */ nop
/* 0BBC */ bc1fl  .LBD4
/* 0BC0 */ lui    $at, 0x4700
/* 0BC4 */ swc1   $f2, 0x44($v1)
/* 0BC8 */ b      .LC50
/* 0BCC */ lw     $v1, 0x0($s0)
/* 0BD0 */ lui    $at, 0x4700
.LBD4:
/* 0BD4 */ mtc1   $at, $f8
/* 0BD8 */ lui    $at, 0xC700
/* 0BDC */ c.lt.s $f8, $f0
/* 0BE0 */ nop
/* 0BE4 */ bc1tl  .LC08
/* 0BE8 */ c.lt.s $f2, $f16
/* 0BEC */ mtc1   $at, $f10
/* 0BF0 */ nop
/* 0BF4 */ c.lt.s $f0, $f10
/* 0BF8 */ nop
/* 0BFC */ bc1fl  .LC54
/* 0C00 */ swc1   $f16, 0x48($v1)
/* 0C04 */ c.lt.s $f2, $f16
.LC08:
/* 0C08 */ nop
/* 0C0C */ bc1fl  .LC30
/* 0C10 */ c.lt.s $f14, $f16
/* 0C14 */ lw     $at, GOT_ro($gp)
/* 0C18 */ lwc1   $f18, %lo(ro_38)($at)
/* 0C1C */ add.s  $f4, $f2, $f18
/* 0C20 */ swc1   $f4, 0x40($v1)
/* 0C24 */ b      .LC50
/* 0C28 */ lw     $v1, 0x0($s0)
/* 0C2C */ c.lt.s $f14, $f16
.LC30:
/* 0C30 */ nop
/* 0C34 */ bc1fl  .LC54
/* 0C38 */ swc1   $f16, 0x48($v1)
/* 0C3C */ lw     $at, GOT_ro($gp)
/* 0C40 */ lwc1   $f6, %lo(ro_3C)($at)
/* 0C44 */ add.s  $f8, $f14, $f6
/* 0C48 */ swc1   $f8, 0x44($v1)
/* 0C4C */ lw     $v1, 0x0($s0)
.LC50:
/* 0C50 */ swc1   $f16, 0x48($v1)
.LC54:
/* 0C54 */ lw     $t0, 0x0($s0)
/* 0C58 */ swc1   $f16, 0x4C($t0)
/* 0C5C */ lw     $t9, GOT_curveMoveInit($gp)
/* 0C60 */ lw     $a0, 0x0($s0)
/* 0C64 */ jalr   $t9
/* 0C68 */ addiu  $a0, $a0, 0x78
/* 0C6C */ lw     $v1, 0xA0($s1)
/* 0C70 */ lw     $gp, 0x20($sp)
/* 0C74 */ addiu  $v0, $zero, 0x1
/* 0C78 */ lh     $t1, 0x6($v1)
/* 0C7C */ ori    $t2, $t1, 0x4000
/* 0C80 */ b      .LCCC
/* 0C84 */ sh     $t2, 0x6($v1)
/* 0C88 */ lw     $v1, 0x0($s0)
.LC8C:
/* 0C8C */ lwc1   $f18, 0xC($s1)
/* 0C90 */ lw     $t9, GOT_arctan2f($gp)
/* 0C94 */ lwc1   $f16, 0x14($v1)
/* 0C98 */ lwc1   $f10, 0x14($s1)
/* 0C9C */ lwc1   $f8, 0x34($v1)
/* 0CA0 */ sub.s  $f12, $f18, $f16
/* 0CA4 */ sh     $a0, 0x2A($sp)
/* 0CA8 */ jalr   $t9
/* 0CAC */ sub.s  $f14, $f10, $f8
/* 0CB0 */ lh     $a0, 0x2A($sp)
/* 0CB4 */ ori    $at, $zero, 0x8000
/* 0CB8 */ lw     $gp, 0x20($sp)
/* 0CBC */ subu   $t3, $a0, $v0
/* 0CC0 */ addu   $t5, $t3, $at
/* 0CC4 */ sh     $t5, 0x0($s1)
/* 0CC8 */ or     $v0, $zero, $zero
.LCCC:
/* 0CCC */ lw     $ra, 0x24($sp)
/* 0CD0 */ lw     $s0, 0x18($sp)
/* 0CD4 */ lw     $s1, 0x1C($sp)
/* 0CD8 */ jr     $ra
/* 0CDC */ addiu  $sp, $sp, 0x30

# Turns camera and player with the stick.
glabel camlookmapTurn
/* 0CE0 */ lui    $gp, 0x0
/* 0CE4 */ ori    $gp, $gp, 0x0
/* 0CE8 */ nop
/* 0CEC */ addiu  $sp, $sp, -0x28
/* 0CF0 */ sw     $ra, 0x1C($sp)
/* 0CF4 */ sw     $gp, 0x18($sp)
/* 0CF8 */ or     $a1, $a0, $zero
/* 0CFC */ lw     $t9, GOT_joyClampStickX($gp)
/* 0D00 */ or     $a0, $zero, $zero
/* 0D04 */ sw     $a1, 0x28($sp)
/* 0D08 */ jalr   $t9
/* 0D0C */ nop
/* 0D10 */ lw     $gp, 0x18($sp)
/* 0D14 */ or     $a0, $zero, $zero
/* 0D18 */ sb     $v0, 0x27($sp)
/* 0D1C */ lw     $t9, GOT_joyClampStickY($gp)
/* 0D20 */ jalr   $t9
/* 0D24 */ nop
/* 0D28 */ lb     $v1, 0x27($sp)
/* 0D2C */ sll    $a0, $v0, 24
/* 0D30 */ sra    $t7, $a0, 24
/* 0D34 */ slti   $at, $v1, 0x8
/* 0D38 */ or     $a0, $t7, $zero
/* 0D3C */ lw     $gp, 0x18($sp)
/* 0D40 */ beqz   $at, .LD58
/* 0D44 */ lw     $a1, 0x28($sp)
/* 0D48 */ slti   $at, $v1, -0x7
/* 0D4C */ bnel   $at, $zero, .LD5C
/* 0D50 */ slti   $at, $v0, 0x8
/* 0D54 */ or     $v1, $zero, $zero
.LD58:
/* 0D58 */ slti   $at, $v0, 0x8
.LD5C:
/* 0D5C */ beqz   $at, .LD70
/* 0D60 */ slti   $at, $v0, -0x7
/* 0D64 */ bnez   $at, .LD70
/* 0D68 */ nop
/* 0D6C */ or     $a0, $zero, $zero
.LD70:
/* 0D70 */ lw     $a2, GOT_D_8008C950($gp)
/* 0D74 */ addiu  $a3, $zero, 0x5
/* 0D78 */ lh     $t8, 0x0($a1)
/* 0D7C */ lbu    $t9, 0x0($a2)
/* 0D80 */ lh     $t3, 0x2($a1)
/* 0D84 */ multu  $t9, $v1
/* 0D88 */ mflo   $t0
/* 0D8C */ nop
/* 0D90 */ nop
/* 0D94 */ multu  $t0, $a3
/* 0D98 */ addiu  $t0, $zero, -0x2800
/* 0D9C */ mflo   $t1
/* 0DA0 */ addu   $t2, $t8, $t1
/* 0DA4 */ sh     $t2, 0x0($a1)
/* 0DA8 */ lbu    $t4, 0x0($a2)
/* 0DAC */ ori    $t1, $zero, 0x8000
/* 0DB0 */ multu  $t4, $a0
/* 0DB4 */ mflo   $t5
/* 0DB8 */ nop
/* 0DBC */ nop
/* 0DC0 */ multu  $t5, $a3
/* 0DC4 */ mflo   $t6
/* 0DC8 */ addu   $t7, $t3, $t6
/* 0DCC */ sh     $t7, 0x2($a1)
/* 0DD0 */ lh     $v0, 0x2($a1)
/* 0DD4 */ slti   $at, $v0, 0x2001
/* 0DD8 */ bnel   $at, $zero, .LDF0
/* 0DDC */ slti   $at, $v0, -0x2800
/* 0DE0 */ addiu  $t9, $zero, 0x2000
/* 0DE4 */ sh     $t9, 0x2($a1)
/* 0DE8 */ lh     $v0, 0x2($a1)
/* 0DEC */ slti   $at, $v0, -0x2800
.LDF0:
/* 0DF0 */ beql   $at, $zero, .LE00
/* 0DF4 */ lh     $t8, 0x0($a1)
/* 0DF8 */ sh     $t0, 0x2($a1)
/* 0DFC */ lh     $t8, 0x0($a1)
.LE00:
/* 0E00 */ lw     $t4, 0xA0($a1)
/* 0E04 */ lw     $v1, GOT_bss($gp)
/* 0E08 */ subu   $t2, $t1, $t8
/* 0E0C */ sh     $t2, 0x0($t4)
/* 0E10 */ addiu  $v1, $v1, %lo(bss_0)
/* 0E14 */ lw     $v0, 0xA0($a1)
/* 0E18 */ lw     $t5, 0x0($v1)
/* 0E1C */ lui    $at, 0x41D8
/* 0E20 */ lwc1   $f4, 0xC($v0)
/* 0E24 */ lwc1   $f6, 0x8($t5)
/* 0E28 */ mtc1   $at, $f16
/* 0E2C */ add.s  $f8, $f4, $f6
/* 0E30 */ swc1   $f8, 0xC($a1)
/* 0E34 */ lwc1   $f10, 0x10($v0)
/* 0E38 */ add.s  $f18, $f10, $f16
/* 0E3C */ swc1   $f18, 0x10($a1)
/* 0E40 */ lw     $t3, 0x0($v1)
/* 0E44 */ lwc1   $f4, 0x14($v0)
/* 0E48 */ lwc1   $f6, 0xC($t3)
/* 0E4C */ add.s  $f8, $f4, $f6
/* 0E50 */ swc1   $f8, 0x14($a1)
/* 0E54 */ lw     $ra, 0x1C($sp)
/* 0E58 */ jr     $ra
/* 0E5C */ addiu  $sp, $sp, 0x28

# Like camLookStartReturn.
glabel camlookmapStartReturn
/* 0E60 */ lui    $gp, 0x0
/* 0E64 */ ori    $gp, $gp, 0x0
/* 0E68 */ nop
/* 0E6C */ addiu  $sp, $sp, -0x100
/* 0E70 */ sw     $s0, 0x28($sp)
/* 0E74 */ lw     $s0, GOT_bss($gp)
/* 0E78 */ sdc1   $f20, 0x20($sp)
/* 0E7C */ mtc1   $zero, $f20
/* 0E80 */ sw     $ra, 0x34($sp)
/* 0E84 */ sw     $gp, 0x30($sp)
/* 0E88 */ sw     $s1, 0x2C($sp)
/* 0E8C */ or     $a1, $a0, $zero
/* 0E90 */ addiu  $s0, $s0, %lo(bss_0)
/* 0E94 */ lwc1   $f4, 0xC($a1)
/* 0E98 */ lw     $t6, 0x0($s0)
/* 0E9C */ lw     $s1, 0xA0($a1)
/* 0EA0 */ swc1   $f4, 0x10($t6)
/* 0EA4 */ lw     $t7, 0x0($s0)
/* 0EA8 */ swc1   $f20, 0x18($t7)
/* 0EAC */ lw     $t8, 0x0($s0)
/* 0EB0 */ swc1   $f20, 0x1C($t8)
/* 0EB4 */ lw     $t9, 0x0($s0)
/* 0EB8 */ lwc1   $f6, 0x10($a1)
/* 0EBC */ swc1   $f6, 0x20($t9)
/* 0EC0 */ lw     $t0, 0x0($s0)
/* 0EC4 */ swc1   $f20, 0x28($t0)
/* 0EC8 */ lw     $t1, 0x0($s0)
/* 0ECC */ swc1   $f20, 0x2C($t1)
/* 0ED0 */ lw     $t2, 0x0($s0)
/* 0ED4 */ lwc1   $f8, 0x14($a1)
/* 0ED8 */ swc1   $f8, 0x30($t2)
/* 0EDC */ lw     $t3, 0x0($s0)
/* 0EE0 */ swc1   $f20, 0x38($t3)
/* 0EE4 */ lw     $t4, 0x0($s0)
/* 0EE8 */ swc1   $f20, 0x3C($t4)
/* 0EEC */ lw     $t9, GOT_sinCosF_A($gp)
/* 0EF0 */ lh     $a0, 0x0($s1)
/* 0EF4 */ sw     $a1, 0x100($sp)
/* 0EF8 */ jalr   $t9
/* 0EFC */ nop
/* 0F00 */ lw     $gp, 0x30($sp)
/* 0F04 */ swc1   $f0, 0xEC($sp)
/* 0F08 */ lh     $a0, 0x0($s1)
/* 0F0C */ lw     $t9, GOT_sinCosF_B($gp)
/* 0F10 */ jalr   $t9
/* 0F14 */ nop
/* 0F18 */ lw     $v1, 0x0($s0)
/* 0F1C */ swc1   $f0, 0xE8($sp)
/* 0F20 */ lw     $gp, 0x30($sp)
/* 0F24 */ lwc1   $f2, 0x0($v1)
/* 0F28 */ lwc1   $f14, 0x4($v1)
/* 0F2C */ lw     $t9, GOT_sqrtf($gp)
/* 0F30 */ mul.s  $f10, $f2, $f2
/* 0F34 */ nop
/* 0F38 */ mul.s  $f18, $f14, $f14
/* 0F3C */ jalr   $t9
/* 0F40 */ sub.s  $f12, $f10, $f18
/* 0F44 */ lwc1   $f6, 0xEC($sp)
/* 0F48 */ lwc1   $f4, 0x18($s1)
/* 0F4C */ lw     $t5, 0x0($s0)
/* 0F50 */ mul.s  $f8, $f6, $f0
/* 0F54 */ lw     $gp, 0x30($sp)
/* 0F58 */ add.s  $f10, $f4, $f8
/* 0F5C */ swc1   $f10, 0x14($t5)
/* 0F60 */ lw     $v1, 0x0($s0)
/* 0F64 */ lwc1   $f18, 0x1C($s1)
/* 0F68 */ lwc1   $f6, 0x114($v1)
/* 0F6C */ lwc1   $f8, 0x4($v1)
/* 0F70 */ add.s  $f4, $f18, $f6
/* 0F74 */ add.s  $f10, $f4, $f8
/* 0F78 */ swc1   $f10, 0x24($v1)
/* 0F7C */ lwc1   $f6, 0xE8($sp)
/* 0F80 */ lwc1   $f18, 0x20($s1)
/* 0F84 */ lw     $t6, 0x0($s0)
/* 0F88 */ mul.s  $f4, $f6, $f0
/* 0F8C */ add.s  $f8, $f18, $f4
/* 0F90 */ swc1   $f8, 0x34($t6)
/* 0F94 */ lw     $v1, 0x0($s0)
/* 0F98 */ lw     $t9, GOT_sqrtf($gp)
/* 0F9C */ lwc1   $f10, 0x14($v1)
/* 0FA0 */ lwc1   $f6, 0x10($v1)
/* 0FA4 */ lwc1   $f18, 0x24($v1)
/* 0FA8 */ lwc1   $f4, 0x20($v1)
/* 0FAC */ sub.s  $f2, $f10, $f6
/* 0FB0 */ lwc1   $f10, 0x30($v1)
/* 0FB4 */ lwc1   $f8, 0x34($v1)
/* 0FB8 */ sub.s  $f16, $f18, $f4
/* 0FBC */ mul.s  $f6, $f2, $f2
/* 0FC0 */ swc1   $f2, 0xF8($sp)
/* 0FC4 */ sub.s  $f14, $f8, $f10
/* 0FC8 */ mul.s  $f18, $f16, $f16
/* 0FCC */ swc1   $f14, 0xF0($sp)
/* 0FD0 */ mul.s  $f8, $f14, $f14
/* 0FD4 */ add.s  $f4, $f6, $f18
/* 0FD8 */ jalr   $t9
/* 0FDC */ add.s  $f12, $f4, $f8
/* 0FE0 */ c.eq.s $f0, $f20
/* 0FE4 */ lw     $gp, 0x30($sp)
/* 0FE8 */ lwc1   $f2, 0xF8($sp)
/* 0FEC */ lwc1   $f14, 0xF0($sp)
/* 0FF0 */ bc1t   .L1014
/* 0FF4 */ lui    $at, 0x3F80
/* 0FF8 */ mtc1   $at, $f10
/* 0FFC */ nop
/* 1000 */ div.s  $f12, $f10, $f0
/* 1004 */ mul.s  $f2, $f2, $f12
/* 1008 */ nop
/* 100C */ mul.s  $f14, $f14, $f12
/* 1010 */ nop
.L1014:
/* 1014 */ lw     $v1, 0x0($s0)
/* 1018 */ lui    $at, 0x41A0
/* 101C */ mtc1   $at, $f0
/* 1020 */ lwc1   $f6, 0x14($v1)
/* 1024 */ addiu  $t9, $zero, 0x1
/* 1028 */ mul.s  $f10, $f2, $f0
/* 102C */ swc1   $f6, 0xCC($sp)
/* 1030 */ lwc1   $f18, 0x24($v1)
/* 1034 */ lui    $at, 0x4090
/* 1038 */ addiu  $t7, $zero, -0x1
/* 103C */ swc1   $f18, 0xD0($sp)
/* 1040 */ lwc1   $f4, 0x34($v1)
/* 1044 */ addiu  $t8, $zero, 0x4
/* 1048 */ addiu  $a0, $sp, 0x48
/* 104C */ swc1   $f4, 0xD4($sp)
/* 1050 */ lwc1   $f8, 0x10($v1)
/* 1054 */ addiu  $a2, $sp, 0xCC
/* 1058 */ addiu  $a3, $sp, 0xA0
/* 105C */ sub.s  $f6, $f8, $f10
/* 1060 */ mul.s  $f8, $f14, $f0
/* 1064 */ addiu  $a1, $v1, 0x10
/* 1068 */ swc1   $f6, 0xD8($sp)
/* 106C */ lwc1   $f18, 0x24($v1)
/* 1070 */ mtc1   $at, $f6
/* 1074 */ swc1   $f18, 0xDC($sp)
/* 1078 */ lwc1   $f4, 0x30($v1)
/* 107C */ sw     $t9, 0x10($sp)
/* 1080 */ lw     $t9, GOT_geomBoxOfSpheres($gp)
/* 1084 */ sub.s  $f10, $f4, $f8
/* 1088 */ sb     $t7, 0xB0($sp)
/* 108C */ sb     $t8, 0xB4($sp)
/* 1090 */ swc1   $f6, 0xA0($sp)
/* 1094 */ jalr   $t9
/* 1098 */ swc1   $f10, 0xE0($sp)
/* 109C */ lw     $gp, 0x30($sp)
/* 10A0 */ or     $a0, $s1, $zero
/* 10A4 */ addiu  $a1, $sp, 0x48
/* 10A8 */ lw     $t9, GOT_hitTrackCollect($gp)
/* 10AC */ or     $a2, $zero, $zero
/* 10B0 */ jalr   $t9
/* 10B4 */ nop
/* 10B8 */ lw     $gp, 0x30($sp)
/* 10BC */ addiu  $t0, $sp, 0x60
/* 10C0 */ sw     $t0, 0x10($sp)
/* 10C4 */ lw     $t9, GOT_hitTrackMoveSpheres($gp)
/* 10C8 */ or     $a0, $s1, $zero
/* 10CC */ addiu  $a1, $sp, 0xD8
/* 10D0 */ addiu  $a2, $sp, 0xCC
/* 10D4 */ addiu  $a3, $zero, 0x1
/* 10D8 */ jalr   $t9
/* 10DC */ sw     $zero, 0x14($sp)
/* 10E0 */ lwc1   $f18, 0xCC($sp)
/* 10E4 */ lw     $t1, 0x0($s0)
/* 10E8 */ lw     $gp, 0x30($sp)
/* 10EC */ swc1   $f18, 0x14($t1)
/* 10F0 */ lw     $t2, 0x0($s0)
/* 10F4 */ lwc1   $f4, 0xD0($sp)
/* 10F8 */ swc1   $f4, 0x24($t2)
/* 10FC */ lw     $t3, 0x0($s0)
/* 1100 */ lwc1   $f8, 0xD4($sp)
/* 1104 */ swc1   $f8, 0x34($t3)
/* 1108 */ lw     $v1, 0x0($s0)
/* 110C */ lw     $t9, GOT_sqrtf($gp)
/* 1110 */ lwc1   $f10, 0x14($v1)
/* 1114 */ lwc1   $f6, 0x10($v1)
/* 1118 */ lwc1   $f18, 0x34($v1)
/* 111C */ lwc1   $f4, 0x30($v1)
/* 1120 */ sub.s  $f2, $f10, $f6
/* 1124 */ sub.s  $f14, $f18, $f4
/* 1128 */ mul.s  $f8, $f2, $f2
/* 112C */ nop
/* 1130 */ mul.s  $f10, $f14, $f14
/* 1134 */ jalr   $t9
/* 1138 */ add.s  $f12, $f8, $f10
/* 113C */ lw     $t4, 0x0($s0)
/* 1140 */ lw     $gp, 0x30($sp)
/* 1144 */ addiu  $t8, $zero, 0x4
/* 1148 */ swc1   $f0, 0x118($t4)
/* 114C */ lw     $v1, 0x0($s0)
/* 1150 */ lw     $t1, GOT_curveEvalHermite($gp)
/* 1154 */ lw     $t3, GOT_curveCoefHermite($gp)
/* 1158 */ addiu  $t5, $v1, 0x40
/* 115C */ sw     $t5, 0xFC($v1)
/* 1160 */ lw     $v1, 0x0($s0)
/* 1164 */ addiu  $t6, $v1, 0x50
/* 1168 */ sw     $t6, 0x100($v1)
/* 116C */ lw     $t7, 0x0($s0)
/* 1170 */ sw     $zero, 0x104($t7)
/* 1174 */ lw     $t9, 0x0($s0)
/* 1178 */ sw     $t8, 0x108($t9)
/* 117C */ lw     $t0, 0x0($s0)
/* 1180 */ sw     $zero, 0xF8($t0)
/* 1184 */ lw     $t2, 0x0($s0)
/* 1188 */ sw     $t1, 0x10C($t2)
/* 118C */ lw     $t4, 0x0($s0)
/* 1190 */ sw     $t3, 0x110($t4)
/* 1194 */ lw     $t5, 0x100($sp)
/* 1198 */ lw     $t7, 0x0($s0)
/* 119C */ lh     $t6, 0x0($t5)
/* 11A0 */ mtc1   $t6, $f6
/* 11A4 */ nop
/* 11A8 */ cvt.s.w $f18, $f6
/* 11AC */ swc1   $f18, 0x40($t7)
/* 11B0 */ lw     $v1, 0x0($s0)
/* 11B4 */ lw     $t9, GOT_arctan2f($gp)
/* 11B8 */ lwc1   $f6, 0x20($s1)
/* 11BC */ lwc1   $f8, 0x18($s1)
/* 11C0 */ lwc1   $f4, 0x14($v1)
/* 11C4 */ lwc1   $f10, 0x34($v1)
/* 11C8 */ sub.s  $f12, $f4, $f8
/* 11CC */ jalr   $t9
/* 11D0 */ sub.s  $f14, $f10, $f6
/* 11D4 */ ori    $t8, $zero, 0x8000
/* 11D8 */ subu   $t9, $t8, $v0
/* 11DC */ sll    $t0, $t9, 16
/* 11E0 */ sra    $t1, $t0, 16
/* 11E4 */ mtc1   $t1, $f18
/* 11E8 */ lw     $t2, 0x0($s0)
/* 11EC */ lw     $gp, 0x30($sp)
/* 11F0 */ cvt.s.w $f4, $f18
/* 11F4 */ lui    $at, 0x4700
/* 11F8 */ mtc1   $at, $f14
/* 11FC */ lui    $at, 0xC700
/* 1200 */ swc1   $f4, 0x44($t2)
/* 1204 */ lw     $t3, 0x0($s0)
/* 1208 */ swc1   $f20, 0x48($t3)
/* 120C */ lw     $t4, 0x0($s0)
/* 1210 */ swc1   $f20, 0x4C($t4)
/* 1214 */ lw     $v1, 0x0($s0)
/* 1218 */ lwc1   $f0, 0x40($v1)
/* 121C */ lwc1   $f12, 0x44($v1)
/* 1220 */ sub.s  $f2, $f0, $f12
/* 1224 */ c.lt.s $f14, $f2
/* 1228 */ nop
/* 122C */ bc1tl  .L1250
/* 1230 */ c.lt.s $f0, $f20
/* 1234 */ mtc1   $at, $f8
/* 1238 */ nop
/* 123C */ c.lt.s $f2, $f8
/* 1240 */ nop
/* 1244 */ bc1fl  .L129C
/* 1248 */ lw     $t5, 0x100($sp)
/* 124C */ c.lt.s $f0, $f20
.L1250:
/* 1250 */ nop
/* 1254 */ bc1fl  .L1278
/* 1258 */ c.lt.s $f12, $f20
/* 125C */ lw     $at, GOT_ro($gp)
/* 1260 */ lwc1   $f16, %lo(ro_40)($at)
/* 1264 */ add.s  $f10, $f0, $f16
/* 1268 */ swc1   $f10, 0x40($v1)
/* 126C */ b      .L1298
/* 1270 */ lw     $v1, 0x0($s0)
/* 1274 */ c.lt.s $f12, $f20
.L1278:
/* 1278 */ nop
/* 127C */ bc1fl  .L129C
/* 1280 */ lw     $t5, 0x100($sp)
/* 1284 */ lw     $at, GOT_ro($gp)
/* 1288 */ lwc1   $f16, %lo(ro_44)($at)
/* 128C */ add.s  $f6, $f12, $f16
/* 1290 */ swc1   $f6, 0x44($v1)
/* 1294 */ lw     $v1, 0x0($s0)
.L1298:
/* 1298 */ lw     $t5, 0x100($sp)
.L129C:
/* 129C */ lw     $at, GOT_ro($gp)
/* 12A0 */ lh     $t6, 0x2($t5)
/* 12A4 */ lwc1   $f16, %lo(ro_48)($at)
/* 12A8 */ lui    $at, 0xC700
/* 12AC */ mtc1   $t6, $f18
/* 12B0 */ nop
/* 12B4 */ cvt.s.w $f4, $f18
/* 12B8 */ swc1   $f4, 0x50($v1)
/* 12BC */ lw     $t7, 0x0($s0)
/* 12C0 */ swc1   $f20, 0x54($t7)
/* 12C4 */ lw     $t8, 0x0($s0)
/* 12C8 */ swc1   $f20, 0x58($t8)
/* 12CC */ lw     $t9, 0x0($s0)
/* 12D0 */ swc1   $f20, 0x5C($t9)
/* 12D4 */ lw     $v1, 0x0($s0)
/* 12D8 */ lwc1   $f0, 0x50($v1)
/* 12DC */ lwc1   $f12, 0x54($v1)
/* 12E0 */ sub.s  $f2, $f0, $f12
/* 12E4 */ c.lt.s $f14, $f2
/* 12E8 */ nop
/* 12EC */ bc1tl  .L1310
/* 12F0 */ c.lt.s $f0, $f20
/* 12F4 */ mtc1   $at, $f8
/* 12F8 */ nop
/* 12FC */ c.lt.s $f2, $f8
/* 1300 */ nop
/* 1304 */ bc1f   .L1350
/* 1308 */ nop
/* 130C */ c.lt.s $f0, $f20
.L1310:
/* 1310 */ nop
/* 1314 */ bc1fl  .L1334
/* 1318 */ c.lt.s $f12, $f20
/* 131C */ add.s  $f10, $f0, $f16
/* 1320 */ swc1   $f10, 0x50($v1)
/* 1324 */ lw     $v1, GOT_bss($gp)
/* 1328 */ b      .L1350
/* 132C */ lw     $v1, %lo(bss_0)($v1)
/* 1330 */ c.lt.s $f12, $f20
.L1334:
/* 1334 */ nop
/* 1338 */ bc1f   .L1350
/* 133C */ nop
/* 1340 */ add.s  $f6, $f12, $f16
/* 1344 */ swc1   $f6, 0x54($v1)
/* 1348 */ lw     $v1, GOT_bss($gp)
/* 134C */ lw     $v1, %lo(bss_0)($v1)
.L1350:
/* 1350 */ lw     $t9, GOT_curveMoveInit($gp)
/* 1354 */ addiu  $a0, $v1, 0x78
/* 1358 */ jalr   $t9
/* 135C */ nop
/* 1360 */ lw     $gp, 0x30($sp)
/* 1364 */ lw     $ra, 0x34($sp)
/* 1368 */ ldc1   $f20, 0x20($sp)
/* 136C */ lw     $s0, 0x28($sp)
/* 1370 */ lw     $s1, 0x2C($sp)
/* 1374 */ jr     $ra
/* 1378 */ addiu  $sp, $sp, 0x100

# Like camLookStartFlyBack.
glabel camlookmapStartFlyBack
/* 137C */ lui    $gp, 0x0
/* 1380 */ ori    $gp, $gp, 0x0
/* 1384 */ nop
/* 1388 */ addiu  $sp, $sp, -0x20
/* 138C */ lw     $v1, GOT_bss($gp)
/* 1390 */ sw     $ra, 0x1C($sp)
/* 1394 */ sw     $gp, 0x18($sp)
/* 1398 */ sw     $a0, 0x20($sp)
/* 139C */ sw     $a1, 0x24($sp)
/* 13A0 */ addiu  $v1, $v1, %lo(bss_0)
/* 13A4 */ lw     $v0, 0x0($v1)
/* 13A8 */ addiu  $t9, $zero, 0x4
/* 13AC */ lw     $t2, GOT_curveEvalHermite($gp)
/* 13B0 */ addiu  $t6, $v0, 0x10
/* 13B4 */ sw     $t6, 0xFC($v0)
/* 13B8 */ lw     $v0, 0x0($v1)
/* 13BC */ lw     $t4, GOT_curveCoefHermite($gp)
/* 13C0 */ addiu  $t7, $v0, 0x20
/* 13C4 */ sw     $t7, 0x100($v0)
/* 13C8 */ lw     $v0, 0x0($v1)
/* 13CC */ addiu  $t8, $v0, 0x30
/* 13D0 */ sw     $t8, 0x104($v0)
/* 13D4 */ lw     $t0, 0x0($v1)
/* 13D8 */ sw     $t9, 0x108($t0)
/* 13DC */ lw     $t1, 0x0($v1)
/* 13E0 */ sw     $zero, 0xF8($t1)
/* 13E4 */ lw     $t3, 0x0($v1)
/* 13E8 */ sw     $t2, 0x10C($t3)
/* 13EC */ lw     $t5, 0x0($v1)
/* 13F0 */ sw     $t4, 0x110($t5)
/* 13F4 */ lw     $t9, GOT_curveMoveInit($gp)
/* 13F8 */ lw     $a0, 0x0($v1)
/* 13FC */ jalr   $t9
/* 1400 */ addiu  $a0, $a0, 0x78
/* 1404 */ lw     $t6, 0x20($sp)
/* 1408 */ lw     $gp, 0x18($sp)
/* 140C */ lw     $v0, 0xA0($t6)
/* 1410 */ lh     $t7, 0x6($v0)
/* 1414 */ andi   $t8, $t7, 0xBFFF
/* 1418 */ sh     $t8, 0x6($v0)
/* 141C */ lw     $ra, 0x1C($sp)
/* 1420 */ jr     $ra
/* 1424 */ addiu  $sp, $sp, 0x20
/* 1428 */ nop
/* 142C */ nop

dll_rodata
ro_0:
    .asciz " %x %i \n"
    .balign 4
ro_C:
    .word 0x477FFF00  # 65535f
ro_10:
    .word 0x477FFF00  # 65535f
jtbl_14:
    .gpword .L518
    .gpword .L548
    .gpword .L5C0
    .gpword .L614
    .gpword .L68C
ro_28:
    .word 0x3E4CCCCD  # 0.2f
ro_2C:
    .word 0x3E4CCCCD  # 0.2f
ro_30:
    .word 0x44E38000  # 1820f
ro_34:
    .word 0xC4E38000  # -1820f
ro_38:
    .word 0x477FFF00  # 65535f
ro_3C:
    .word 0x477FFF00  # 65535f
ro_40:
    .word 0x477FFF00  # 65535f
ro_44:
    .word 0x477FFF00  # 65535f
ro_48:
    .word 0x477FFF00  # 65535f
    .word 0x00000000

dll_bss
bss_0: .space 0x4
bss_4: .space 0xC
