# DLL 734 (id 0x820D): DR_PushCart (objects: DR_PushCart)
# text 0x26E0, rodata 0x170, data 0x50, bss 0x0
.include "dll.inc"

dll_header 8, 1, 1
dll_ctor   DR_PushCart_ctor
dll_dtor   DR_PushCart_dtor
dll_export DR_PushCart_setup  # 0
dll_export DR_PushCart_control  # 1
dll_export DR_PushCart_update  # 2
dll_export DR_PushCart_print  # 3
dll_export DR_PushCart_free  # 4
dll_export DR_PushCart_getModelFlags  # 5
dll_export DR_PushCart_getStateSize  # 6
dll_export DR_PushCart_push  # 7
dll_header_end

dll_got
got_import bitTableGet, 0x10
got_import bitTableSet, 0x14
got_import objGetPlayer, 0x18
got_import diPrintf, 0x1C
got_import sqrtf, 0x20
got_import arctan2f, 0x24
got_import mathCosF, 0x28
got_import mathSinF, 0x2C
got_import gDLL_curves, 0x30
got_import objSetAttack, 0x34
got_import hitLinesEnable, 0x38
got_import curveMoveAdvance, 0x3C
got_import gDLL_amsfx, 0x40
got_import mapSaveObjectPosition, 0x44
got_import objClearAttack, 0x48
got_import objGetHit, 0x4C
got_import objDrawModel, 0x50
got_import gDLL_partfx, 0x54
got_import mathRnd, 0x58
got_import objGetAttachPoint, 0x5C
got_import objFreeObject, 0x60
got_import objNewPlacement, 0x64
got_import objSetupObject, 0x68
got_import camEnableShakeOffset, 0x6C
got_import camSetShake, 0x70
got_import objGetGroup, 0x74
got_import memcpy, 0x78
got_import curveMoveMeasure, 0x7C
got_import curveEvalHermite, 0x80
got_import curveCoefHermite, 0x84
got_import curveMoveInit, 0x88
dll_gp_relocs
    .word DR_PushCart_setup
    .word DR_PushCart_control
    .word DR_PushCart_update
    .word DR_PushCart_print
    .word DR_PushCart_free
    .word DR_PushCart_push
    .word DR_PushCart_createLight
    .word DR_PushCart_trackCommand
    .word DR_PushCart_bounce
    .word DR_PushCart_countRiders
    .word DR_PushCart_createLoads
    .word DR_PushCart_createLoad
    .word DR_PushCart_checkSwitches
    .word DR_PushCart_nextTrackPoint
    .word DR_PushCart_chooseNextPoint
    .word DR_PushCart_choosePreviousPoint
    .word DR_PushCart_startTrackAt
    .word DR_PushCart_placeOnTrack
dll_data_relocs
dll_got_end

dll_text

glabel DR_PushCart_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel DR_PushCart_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel DR_PushCart_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x28
/* 0028 */ sw     $ra, 0x1C($sp)
/* 002C */ sw     $gp, 0x18($sp)
/* 0030 */ sw     $a2, 0x30($sp)
/* 0034 */ or     $a3, $a0, $zero
/* 0038 */ lb     $t6, 0x18($a1)
/* 003C */ lw     $v1, 0xB8($a3)
/* 0040 */ mtc1   $zero, $f8
/* 0044 */ sll    $t7, $t6, 8
/* 0048 */ sh     $t7, 0x0($a3)
/* 004C */ lh     $t8, 0x1A($a1)
/* 0050 */ swc1   $f8, 0x10C($v1)
/* 0054 */ mtc1   $t8, $f4
/* 0058 */ nop
/* 005C */ cvt.s.w $f6, $f4
/* 0060 */ swc1   $f6, 0x114($v1)
/* 0064 */ lw     $t9, GOT_bitTableGet($gp)
/* 0068 */ lh     $a0, 0x20($a1)
/* 006C */ sw     $a3, 0x28($sp)
/* 0070 */ jalr   $t9
/* 0074 */ sw     $v1, 0x24($sp)
/* 0078 */ lw     $v1, 0x24($sp)
/* 007C */ or     $t9, $v0, $zero
/* 0080 */ sll    $t0, $t9, 5
/* 0084 */ lbu    $t2, 0x15C($v1)
/* 0088 */ lbu    $t9, 0x15D($v1)
/* 008C */ andi   $t1, $t0, 0x20
/* 0090 */ andi   $t3, $t2, 0xFFDF
/* 0094 */ lw     $gp, 0x18($sp)
/* 0098 */ or     $t6, $t1, $t3
/* 009C */ ori    $t7, $t6, 0x20
/* 00A0 */ sb     $t6, 0x15C($v1)
/* 00A4 */ ori    $t0, $t9, 0x20
/* 00A8 */ sb     $t7, 0x15C($v1)
/* 00AC */ sb     $t0, 0x15D($v1)
/* 00B0 */ lw     $t9, GOT_bitTableSet($gp)
/* 00B4 */ addiu  $a0, $zero, 0x649
/* 00B8 */ addiu  $a1, $zero, 0x1
/* 00BC */ jalr   $t9
/* 00C0 */ nop
/* 00C4 */ lw     $t2, 0x30($sp)
/* 00C8 */ lw     $gp, 0x18($sp)
/* 00CC */ bnel   $t2, $zero, .L108
/* 00D0 */ lw     $ra, 0x1C($sp)
/* 00D4 */ lw     $t9, GOT_bitTableGet($gp)
/* 00D8 */ addiu  $a0, $zero, 0x683
/* 00DC */ jalr   $t9
/* 00E0 */ nop
/* 00E4 */ lw     $gp, 0x18($sp)
/* 00E8 */ lw     $a0, 0x28($sp)
/* 00EC */ or     $a1, $v0, $zero
/* 00F0 */ lw     $t9, GOT_text($gp)
/* 00F4 */ addiu  $t9, $t9, %lo(DR_PushCart_createLoads)
/* 00F8 */ jalr   $t9
/* 00FC */ nop
/* 0100 */ lw     $gp, 0x18($sp)
/* 0104 */ lw     $ra, 0x1C($sp)
.L108:
/* 0108 */ addiu  $sp, $sp, 0x28
/* 010C */ jr     $ra
/* 0110 */ nop

# export 1
glabel DR_PushCart_control
/* 0114 */ lui    $gp, 0x0
/* 0118 */ ori    $gp, $gp, 0x0
/* 011C */ nop
/* 0120 */ addiu  $sp, $sp, -0x78
/* 0124 */ sw     $s1, 0x2C($sp)
/* 0128 */ or     $s1, $a0, $zero
/* 012C */ sw     $ra, 0x34($sp)
/* 0130 */ sw     $gp, 0x30($sp)
/* 0134 */ sw     $s0, 0x28($sp)
/* 0138 */ lw     $t9, GOT_objGetPlayer($gp)
/* 013C */ lw     $t6, 0x4C($s1)
/* 0140 */ lw     $s0, 0xB8($s1)
/* 0144 */ jalr   $t9
/* 0148 */ sw     $t6, 0x70($sp)
/* 014C */ sw     $v0, 0x54($sp)
/* 0150 */ lw     $t7, 0x15C($s0)
/* 0154 */ lw     $gp, 0x30($sp)
/* 0158 */ sll    $t9, $t7, 10
/* 015C */ bgez   $t9, .L18C
/* 0160 */ nop
/* 0164 */ lw     $t9, GOT_text($gp)
/* 0168 */ or     $a0, $s1, $zero
/* 016C */ or     $a1, $s0, $zero
/* 0170 */ addiu  $t9, $t9, %lo(DR_PushCart_placeOnTrack)
/* 0174 */ jalr   $t9
/* 0178 */ nop
/* 017C */ lbu    $t0, 0x15D($s0)
/* 0180 */ lw     $gp, 0x30($sp)
/* 0184 */ andi   $t1, $t0, 0xFFDF
/* 0188 */ sb     $t1, 0x15D($s0)
.L18C:
/* 018C */ lw     $t9, GOT_diPrintf($gp)
/* 0190 */ lw     $a0, GOT_ro($gp)
/* 0194 */ jalr   $t9
/* 0198 */ addiu  $a0, $a0, %lo(ro_1C)
/* 019C */ lb     $t3, 0x15D($s0)
/* 01A0 */ lw     $gp, 0x30($sp)
/* 01A4 */ bltz   $t3, .L1F0
/* 01A8 */ nop
/* 01AC */ lw     $t9, GOT_text($gp)
/* 01B0 */ or     $a0, $s1, $zero
/* 01B4 */ addiu  $a1, $zero, 0x23B
/* 01B8 */ addiu  $t9, $t9, %lo(DR_PushCart_createLight)
/* 01BC */ jalr   $t9
/* 01C0 */ nop
/* 01C4 */ mtc1   $zero, $f0
/* 01C8 */ lw     $gp, 0x30($sp)
/* 01CC */ sw     $v0, 0x108($s0)
/* 01D0 */ swc1   $f0, 0x24($v0)
/* 01D4 */ lw     $t4, 0x108($s0)
/* 01D8 */ swc1   $f0, 0x28($t4)
/* 01DC */ lw     $t5, 0x108($s0)
/* 01E0 */ swc1   $f0, 0x2C($t5)
/* 01E4 */ lbu    $t7, 0x15D($s0)
/* 01E8 */ ori    $t8, $t7, 0x80
/* 01EC */ sb     $t8, 0x15D($s0)
.L1F0:
/* 01F0 */ lw     $t9, GOT_text($gp)
/* 01F4 */ or     $a0, $s1, $zero
/* 01F8 */ addiu  $t9, $t9, %lo(DR_PushCart_checkSwitches)
/* 01FC */ jalr   $t9
/* 0200 */ nop
/* 0204 */ bnez   $v0, .L7CC
/* 0208 */ lw     $gp, 0x30($sp)
/* 020C */ lw     $t9, GOT_text($gp)
/* 0210 */ or     $a0, $s1, $zero
/* 0214 */ addiu  $a1, $s0, 0x14C
/* 0218 */ addiu  $t9, $t9, %lo(DR_PushCart_countRiders)
/* 021C */ jalr   $t9
/* 0220 */ nop
/* 0224 */ lw     $t9, 0x15C($s0)
/* 0228 */ lw     $gp, 0x30($sp)
/* 022C */ sll    $t1, $t9, 2
/* 0230 */ bltzl  $t1, .L274
/* 0234 */ lwc1   $f0, 0x74($s0)
/* 0238 */ lw     $t9, GOT_bitTableGet($gp)
/* 023C */ lw     $t2, 0x70($sp)
/* 0240 */ jalr   $t9
/* 0244 */ lh     $a0, 0x20($t2)
/* 0248 */ lbu    $t6, 0x15C($s0)
/* 024C */ sll    $t4, $v0, 5
/* 0250 */ mtc1   $zero, $f4
/* 0254 */ andi   $t5, $t4, 0x20
/* 0258 */ andi   $t7, $t6, 0xFFDF
/* 025C */ or     $t8, $t5, $t7
/* 0260 */ lw     $gp, 0x30($sp)
/* 0264 */ sb     $t8, 0x15C($s0)
/* 0268 */ b      .L7CC
/* 026C */ swc1   $f4, 0x110($s0)
/* 0270 */ lwc1   $f0, 0x74($s0)
.L274:
/* 0274 */ lwc1   $f2, 0x7C($s0)
/* 0278 */ lw     $t9, GOT_sqrtf($gp)
/* 027C */ mul.s  $f6, $f0, $f0
/* 0280 */ nop
/* 0284 */ mul.s  $f8, $f2, $f2
/* 0288 */ jalr   $t9
/* 028C */ add.s  $f12, $f6, $f8
/* 0290 */ lw     $gp, 0x30($sp)
/* 0294 */ mov.s  $f12, $f0
/* 0298 */ lwc1   $f14, 0x78($s0)
/* 029C */ lw     $t9, GOT_arctan2f($gp)
/* 02A0 */ jalr   $t9
/* 02A4 */ nop
/* 02A8 */ lw     $gp, 0x30($sp)
/* 02AC */ sll    $a0, $v0, 16
/* 02B0 */ sra    $t9, $a0, 16
/* 02B4 */ or     $a0, $t9, $zero
/* 02B8 */ lw     $t9, GOT_mathCosF($gp)
/* 02BC */ sh     $v0, 0x5A($sp)
/* 02C0 */ jalr   $t9
/* 02C4 */ nop
/* 02C8 */ lw     $gp, 0x30($sp)
/* 02CC */ lh     $a0, 0x5A($sp)
/* 02D0 */ lw     $at, GOT_ro($gp)
/* 02D4 */ lw     $t9, GOT_mathSinF($gp)
/* 02D8 */ lwc1   $f10, %lo(ro_10C)($at)
/* 02DC */ mul.s  $f18, $f0, $f10
/* 02E0 */ jalr   $t9
/* 02E4 */ swc1   $f18, 0x68($sp)
/* 02E8 */ lw     $gp, 0x30($sp)
/* 02EC */ lw     $v0, 0x15C($s0)
/* 02F0 */ lw     $at, GOT_ro($gp)
/* 02F4 */ sll    $t1, $v0, 1
/* 02F8 */ sll    $t2, $v0, 3
/* 02FC */ lwc1   $f4, %lo(ro_110)($at)
/* 0300 */ lw     $at, GOT_ro($gp)
/* 0304 */ srl    $t3, $t2, 28
/* 0308 */ mul.s  $f6, $f0, $f4
/* 030C */ lwc1   $f8, %lo(ro_114)($at)
/* 0310 */ lui    $at, 0x4000
/* 0314 */ lwc1   $f4, 0x68($sp)
/* 0318 */ mul.s  $f14, $f6, $f8
/* 031C */ bgez   $t1, .L35C
/* 0320 */ mov.s  $f12, $f14
/* 0324 */ mtc1   $at, $f16
/* 0328 */ lwc1   $f0, 0x118($s0)
/* 032C */ lwc1   $f2, 0x10C($s0)
/* 0330 */ add.s  $f10, $f0, $f16
/* 0334 */ c.lt.s $f10, $f2
/* 0338 */ nop
/* 033C */ bc1tl  .L35C
/* 0340 */ add.s  $f12, $f14, $f16
/* 0344 */ sub.s  $f18, $f0, $f16
/* 0348 */ c.lt.s $f2, $f18
/* 034C */ nop
/* 0350 */ bc1fl  .L360
/* 0354 */ lui    $at, 0x4000
/* 0358 */ add.s  $f12, $f14, $f16
.L35C:
/* 035C */ lui    $at, 0x4000
.L360:
/* 0360 */ mtc1   $at, $f16
/* 0364 */ beqz   $t3, .L370
/* 0368 */ lwc1   $f2, 0x10C($s0)
/* 036C */ add.s  $f12, $f12, $f16
.L370:
/* 0370 */ add.s  $f6, $f2, $f4
/* 0374 */ lwc1   $f8, 0x110($s0)
/* 0378 */ mtc1   $zero, $f18
/* 037C */ add.s  $f10, $f6, $f8
/* 0380 */ swc1   $f10, 0x10C($s0)
/* 0384 */ lwc1   $f2, 0x10C($s0)
/* 0388 */ c.le.s $f18, $f2
/* 038C */ mtc1   $zero, $f18
/* 0390 */ bc1fl  .L3A4
/* 0394 */ neg.s  $f0, $f2
/* 0398 */ b      .L3A4
/* 039C */ mov.s  $f0, $f2
/* 03A0 */ neg.s  $f0, $f2
.L3A4:
/* 03A4 */ c.lt.s $f0, $f12
/* 03A8 */ nop
/* 03AC */ bc1fl  .L3C4
/* 03B0 */ lwc1   $f6, 0x118($s0)
/* 03B4 */ lwc1   $f4, 0x118($s0)
/* 03B8 */ b      .L3E8
/* 03BC */ swc1   $f4, 0x10C($s0)
/* 03C0 */ lwc1   $f6, 0x118($s0)
.L3C4:
/* 03C4 */ c.lt.s $f6, $f2
/* 03C8 */ nop
/* 03CC */ bc1fl  .L3E0
/* 03D0 */ mov.s  $f0, $f12
/* 03D4 */ b      .L3E0
/* 03D8 */ neg.s  $f0, $f12
/* 03DC */ mov.s  $f0, $f12
.L3E0:
/* 03E0 */ add.s  $f8, $f2, $f0
/* 03E4 */ swc1   $f8, 0x10C($s0)
.L3E8:
/* 03E8 */ lwc1   $f10, 0x10C($s0)
/* 03EC */ c.lt.s $f10, $f18
/* 03F0 */ nop
/* 03F4 */ bc1f   .L424
/* 03F8 */ nop
/* 03FC */ lw     $t4, GOT_gDLL_curves($gp)
/* 0400 */ or     $a0, $s0, $zero
/* 0404 */ addiu  $a1, $zero, 0x1
/* 0408 */ lw     $t4, 0x0($t4)
/* 040C */ lw     $t6, 0x0($t4)
/* 0410 */ lw     $t9, 0x94($t6)  # gDLL_curves[36]
/* 0414 */ jalr   $t9
/* 0418 */ nop
/* 041C */ b      .L448
/* 0420 */ lw     $gp, 0x30($sp)
.L424:
/* 0424 */ lw     $t5, GOT_gDLL_curves($gp)
/* 0428 */ or     $a0, $s0, $zero
/* 042C */ or     $a1, $zero, $zero
/* 0430 */ lw     $t5, 0x0($t5)
/* 0434 */ lw     $t7, 0x0($t5)
/* 0438 */ lw     $t9, 0x94($t7)  # gDLL_curves[36]
/* 043C */ jalr   $t9
/* 0440 */ nop
/* 0444 */ lw     $gp, 0x30($sp)
.L448:
/* 0448 */ lwc1   $f2, 0x10C($s0)
/* 044C */ mtc1   $zero, $f6
/* 0450 */ mtc1   $zero, $f4
/* 0454 */ c.eq.s $f6, $f2
/* 0458 */ swc1   $f4, 0x110($s0)
/* 045C */ bc1t   .L770
/* 0460 */ nop
/* 0464 */ mtc1   $zero, $f8
/* 0468 */ nop
/* 046C */ c.le.s $f8, $f2
/* 0470 */ nop
/* 0474 */ bc1fl  .L488
/* 0478 */ neg.s  $f0, $f2
/* 047C */ b      .L488
/* 0480 */ mov.s  $f0, $f2
/* 0484 */ neg.s  $f0, $f2
.L488:
/* 0488 */ lw     $at, GOT_ro($gp)
/* 048C */ lwc1   $f10, %lo(ro_118)($at)
/* 0490 */ c.lt.s $f10, $f0
/* 0494 */ nop
/* 0498 */ bc1f   .L514
/* 049C */ nop
/* 04A0 */ lw     $t8, 0x54($sp)
/* 04A4 */ lw     $t0, 0x30($t8)
/* 04A8 */ beq    $s1, $t0, .L514
/* 04AC */ nop
/* 04B0 */ lw     $t1, 0x15C($s0)
/* 04B4 */ or     $a0, $s1, $zero
/* 04B8 */ sll    $t3, $t1, 1
/* 04BC */ bgez   $t3, .L530
/* 04C0 */ nop
/* 04C4 */ lw     $t9, GOT_objSetAttack($gp)
/* 04C8 */ addiu  $a1, $zero, 0xB
/* 04CC */ addiu  $a2, $zero, 0x1
/* 04D0 */ jalr   $t9
/* 04D4 */ addiu  $a3, $zero, -0x1
/* 04D8 */ lw     $gp, 0x30($sp)
/* 04DC */ addiu  $a0, $zero, 0x14
/* 04E0 */ lw     $a1, 0x30($s1)
/* 04E4 */ lw     $t9, GOT_hitLinesEnable($gp)
/* 04E8 */ or     $a2, $zero, $zero
/* 04EC */ jalr   $t9
/* 04F0 */ nop
/* 04F4 */ lw     $t4, 0x54($s1)
/* 04F8 */ lw     $gp, 0x30($sp)
/* 04FC */ addiu  $v0, $zero, 0x2F0
/* 0500 */ sw     $v0, 0x40($t4)
/* 0504 */ lw     $t6, 0x54($s1)
/* 0508 */ sw     $v0, 0x44($t6)
/* 050C */ b      .L530
/* 0510 */ lwc1   $f2, 0x10C($s0)
.L514:
/* 0514 */ lw     $t9, GOT_hitLinesEnable($gp)
/* 0518 */ addiu  $a0, $zero, 0x14
/* 051C */ lw     $a1, 0x30($s1)
/* 0520 */ jalr   $t9
/* 0524 */ addiu  $a2, $zero, 0x1
/* 0528 */ lw     $gp, 0x30($sp)
/* 052C */ lwc1   $f2, 0x10C($s0)
.L530:
/* 0530 */ lw     $t9, GOT_curveMoveAdvance($gp)
/* 0534 */ mfc1   $a1, $f2
/* 0538 */ or     $a0, $s0, $zero
/* 053C */ jalr   $t9
/* 0540 */ nop
/* 0544 */ lw     $v1, 0x80($s0)
/* 0548 */ lw     $gp, 0x30($sp)
/* 054C */ bnez   $v1, .L560
/* 0550 */ nop
/* 0554 */ lw     $t5, 0x10($s0)
/* 0558 */ bnel   $t5, $zero, .L578
/* 055C */ lw     $t9, 0xA0($s0)
.L560:
/* 0560 */ beql   $v1, $zero, .L5C4
/* 0564 */ lwc1   $f0, 0x74($s0)
/* 0568 */ lw     $t7, 0x10($s0)
/* 056C */ bnel   $t7, $zero, .L5C4
/* 0570 */ lwc1   $f0, 0x74($s0)
/* 0574 */ lw     $t9, 0xA0($s0)
.L578:
/* 0578 */ lw     $t8, 0xA4($s0)
/* 057C */ or     $a0, $s1, $zero
/* 0580 */ lbu    $a1, 0x18($t9)
/* 0584 */ lw     $t9, GOT_text($gp)
/* 0588 */ addiu  $a3, $sp, 0x50
/* 058C */ lbu    $a2, 0x18($t8)
/* 0590 */ addiu  $t9, $t9, %lo(DR_PushCart_trackCommand)
/* 0594 */ jalr   $t9
/* 0598 */ nop
/* 059C */ beqz   $v0, .L5C0
/* 05A0 */ lw     $gp, 0x30($sp)
/* 05A4 */ lw     $t9, GOT_text($gp)
/* 05A8 */ or     $a0, $s0, $zero
/* 05AC */ lw     $a1, 0x50($sp)
/* 05B0 */ addiu  $t9, $t9, %lo(DR_PushCart_nextTrackPoint)
/* 05B4 */ jalr   $t9
/* 05B8 */ nop
/* 05BC */ lw     $gp, 0x30($sp)
.L5C0:
/* 05C0 */ lwc1   $f0, 0x74($s0)
.L5C4:
/* 05C4 */ lwc1   $f2, 0x7C($s0)
/* 05C8 */ lw     $t9, GOT_sqrtf($gp)
/* 05CC */ mul.s  $f18, $f0, $f0
/* 05D0 */ nop
/* 05D4 */ mul.s  $f4, $f2, $f2
/* 05D8 */ jalr   $t9
/* 05DC */ add.s  $f12, $f18, $f4
/* 05E0 */ lw     $gp, 0x30($sp)
/* 05E4 */ lwc1   $f12, 0x74($s0)
/* 05E8 */ lwc1   $f14, 0x7C($s0)
/* 05EC */ lw     $t9, GOT_arctan2f($gp)
/* 05F0 */ jalr   $t9
/* 05F4 */ nop
/* 05F8 */ lw     $gp, 0x30($sp)
/* 05FC */ sh     $v0, 0x0($s1)
/* 0600 */ sh     $zero, 0x2($s1)
/* 0604 */ lwc1   $f6, 0x68($s0)
/* 0608 */ lui    $at, 0x4040
/* 060C */ mtc1   $at, $f4
/* 0610 */ swc1   $f6, 0xC($s1)
/* 0614 */ lwc1   $f8, 0x6C($s0)
/* 0618 */ lw     $a0, GOT_ro($gp)
/* 061C */ addiu  $a1, $s0, 0x10C
/* 0620 */ swc1   $f8, 0x10($s1)
/* 0624 */ lwc1   $f18, 0x10($s1)
/* 0628 */ lwc1   $f10, 0x70($s0)
/* 062C */ addiu  $a0, $a0, %lo(ro_30)
/* 0630 */ add.s  $f6, $f18, $f4
/* 0634 */ swc1   $f10, 0x14($s1)
/* 0638 */ swc1   $f6, 0x10($s1)
/* 063C */ lw     $t9, GOT_diPrintf($gp)
/* 0640 */ jalr   $t9
/* 0644 */ nop
/* 0648 */ lw     $gp, 0x30($sp)
/* 064C */ lw     $a0, 0x158($s0)
/* 0650 */ lw     $t0, GOT_gDLL_amsfx($gp)
/* 0654 */ lw     $t0, 0x0($t0)
/* 0658 */ lw     $t1, 0x0($t0)
/* 065C */ lw     $t9, 0x24($t1)  # gDLL_amsfx[8]
/* 0660 */ jalr   $t9
/* 0664 */ nop
/* 0668 */ bnez   $v0, .L6A8
/* 066C */ lw     $gp, 0x30($sp)
/* 0670 */ lw     $t2, GOT_gDLL_amsfx($gp)
/* 0674 */ sw     $zero, 0x10($sp)
/* 0678 */ sw     $zero, 0x14($sp)
/* 067C */ lw     $t2, 0x0($t2)
/* 0680 */ sw     $zero, 0x18($sp)
/* 0684 */ or     $a0, $s1, $zero
/* 0688 */ lw     $t3, 0x0($t2)
/* 068C */ addiu  $a1, $zero, 0x859
/* 0690 */ addiu  $a2, $zero, 0x7F
/* 0694 */ lw     $t9, 0xC($t3)  # gDLL_amsfx[2]
/* 0698 */ addiu  $a3, $s0, 0x158
/* 069C */ jalr   $t9
/* 06A0 */ nop
/* 06A4 */ lw     $gp, 0x30($sp)
.L6A8:
/* 06A8 */ lwc1   $f2, 0x10C($s0)
/* 06AC */ mtc1   $zero, $f8
/* 06B0 */ lui    $at, 0x40A0
/* 06B4 */ mtc1   $at, $f10
/* 06B8 */ c.le.s $f8, $f2
/* 06BC */ nop
/* 06C0 */ bc1fl  .L6D4
/* 06C4 */ neg.s  $f0, $f2
/* 06C8 */ b      .L6D4
/* 06CC */ mov.s  $f0, $f2
/* 06D0 */ neg.s  $f0, $f2
.L6D4:
/* 06D4 */ div.s  $f2, $f0, $f10
/* 06D8 */ lw     $at, GOT_ro($gp)
/* 06DC */ lwc1   $f18, %lo(ro_11C)($at)
/* 06E0 */ c.lt.s $f2, $f18
/* 06E4 */ mov.s  $f12, $f2
/* 06E8 */ bc1f   .L6FC
/* 06EC */ nop
/* 06F0 */ lw     $at, GOT_ro($gp)
/* 06F4 */ b      .L724
/* 06F8 */ lwc1   $f12, %lo(ro_120)($at)
.L6FC:
/* 06FC */ lw     $at, GOT_ro($gp)
/* 0700 */ lwc1   $f14, %lo(ro_124)($at)
/* 0704 */ c.lt.s $f14, $f2
/* 0708 */ nop
/* 070C */ bc1fl  .L720
/* 0710 */ mov.s  $f0, $f12
/* 0714 */ b      .L720
/* 0718 */ mov.s  $f0, $f14
/* 071C */ mov.s  $f0, $f12
.L720:
/* 0720 */ mov.s  $f12, $f0
.L724:
/* 0724 */ lw     $t4, GOT_gDLL_amsfx($gp)
/* 0728 */ mfc1   $a1, $f12
/* 072C */ lw     $a0, 0x158($s0)
/* 0730 */ lw     $t4, 0x0($t4)
/* 0734 */ lw     $t6, 0x0($t4)
/* 0738 */ lw     $t9, 0x18($t6)  # gDLL_amsfx[5]
/* 073C */ jalr   $t9
/* 0740 */ nop
/* 0744 */ lw     $gp, 0x30($sp)
/* 0748 */ lwc1   $f4, 0x14($s1)
/* 074C */ lw     $a0, 0x4C($s1)
/* 0750 */ lw     $t9, GOT_mapSaveObjectPosition($gp)
/* 0754 */ lb     $a1, 0xAC($s1)
/* 0758 */ lw     $a2, 0xC($s1)
/* 075C */ lw     $a3, 0x10($s1)
/* 0760 */ jalr   $t9
/* 0764 */ swc1   $f4, 0x10($sp)
/* 0768 */ b      .L7CC
/* 076C */ lw     $gp, 0x30($sp)
.L770:
/* 0770 */ lw     $t9, GOT_objClearAttack($gp)
/* 0774 */ or     $a0, $s1, $zero
/* 0778 */ jalr   $t9
/* 077C */ nop
/* 0780 */ lw     $gp, 0x30($sp)
/* 0784 */ lw     $a0, 0x158($s0)
/* 0788 */ lw     $t5, GOT_gDLL_amsfx($gp)
/* 078C */ lw     $t5, 0x0($t5)
/* 0790 */ lw     $t7, 0x0($t5)
/* 0794 */ lw     $t9, 0x24($t7)  # gDLL_amsfx[8]
/* 0798 */ jalr   $t9
/* 079C */ nop
/* 07A0 */ beqz   $v0, .L7C8
/* 07A4 */ lw     $gp, 0x30($sp)
/* 07A8 */ lw     $t8, GOT_gDLL_amsfx($gp)
/* 07AC */ lw     $a0, 0x158($s0)
/* 07B0 */ lw     $t8, 0x0($t8)
/* 07B4 */ lw     $t0, 0x0($t8)
/* 07B8 */ lw     $t9, 0x1C($t0)  # gDLL_amsfx[6]
/* 07BC */ jalr   $t9
/* 07C0 */ nop
/* 07C4 */ lw     $gp, 0x30($sp)
.L7C8:
/* 07C8 */ sw     $zero, 0x158($s0)
.L7CC:
/* 07CC */ lw     $ra, 0x34($sp)
/* 07D0 */ lw     $s0, 0x28($sp)
/* 07D4 */ lw     $s1, 0x2C($sp)
/* 07D8 */ jr     $ra
/* 07DC */ addiu  $sp, $sp, 0x78

# export 2
glabel DR_PushCart_update
/* 07E0 */ lui    $gp, 0x0
/* 07E4 */ ori    $gp, $gp, 0x0
/* 07E8 */ nop
/* 07EC */ addiu  $sp, $sp, -0x20
/* 07F0 */ sw     $ra, 0x1C($sp)
/* 07F4 */ sw     $gp, 0x18($sp)
/* 07F8 */ lw     $t9, GOT_objGetHit($gp)
/* 07FC */ or     $a1, $zero, $zero
/* 0800 */ or     $a2, $zero, $zero
/* 0804 */ jalr   $t9
/* 0808 */ or     $a3, $zero, $zero
/* 080C */ addiu  $at, $zero, 0x5
/* 0810 */ bne    $v0, $at, .L8A8
/* 0814 */ lw     $gp, 0x18($sp)
/* 0818 */ lw     $t9, GOT_bitTableSet($gp)
/* 081C */ addiu  $a0, $zero, 0x822
/* 0820 */ or     $a1, $zero, $zero
/* 0824 */ jalr   $t9
/* 0828 */ nop
/* 082C */ lw     $gp, 0x18($sp)
/* 0830 */ addiu  $a0, $zero, 0x823
/* 0834 */ or     $a1, $zero, $zero
/* 0838 */ lw     $t9, GOT_bitTableSet($gp)
/* 083C */ jalr   $t9
/* 0840 */ nop
/* 0844 */ lw     $gp, 0x18($sp)
/* 0848 */ addiu  $a0, $zero, 0x824
/* 084C */ or     $a1, $zero, $zero
/* 0850 */ lw     $t9, GOT_bitTableSet($gp)
/* 0854 */ jalr   $t9
/* 0858 */ nop
/* 085C */ lw     $gp, 0x18($sp)
/* 0860 */ addiu  $a0, $zero, 0x825
/* 0864 */ or     $a1, $zero, $zero
/* 0868 */ lw     $t9, GOT_bitTableSet($gp)
/* 086C */ jalr   $t9
/* 0870 */ nop
/* 0874 */ lw     $gp, 0x18($sp)
/* 0878 */ addiu  $a0, $zero, 0x826
/* 087C */ or     $a1, $zero, $zero
/* 0880 */ lw     $t9, GOT_bitTableSet($gp)
/* 0884 */ jalr   $t9
/* 0888 */ nop
/* 088C */ lw     $gp, 0x18($sp)
/* 0890 */ addiu  $a0, $zero, 0x827
/* 0894 */ or     $a1, $zero, $zero
/* 0898 */ lw     $t9, GOT_bitTableSet($gp)
/* 089C */ jalr   $t9
/* 08A0 */ nop
/* 08A4 */ lw     $gp, 0x18($sp)
.L8A8:
/* 08A8 */ lw     $ra, 0x1C($sp)
/* 08AC */ addiu  $sp, $sp, 0x20
/* 08B0 */ jr     $ra
/* 08B4 */ nop

# export 3
glabel DR_PushCart_print
/* 08B8 */ lui    $gp, 0x0
/* 08BC */ ori    $gp, $gp, 0x0
/* 08C0 */ nop
/* 08C4 */ addiu  $sp, $sp, -0x78
/* 08C8 */ sw     $s1, 0x20($sp)
/* 08CC */ or     $s1, $a0, $zero
/* 08D0 */ sw     $ra, 0x44($sp)
/* 08D4 */ sw     $fp, 0x40($sp)
/* 08D8 */ sw     $gp, 0x3C($sp)
/* 08DC */ sw     $s7, 0x38($sp)
/* 08E0 */ sw     $s6, 0x34($sp)
/* 08E4 */ sw     $s5, 0x30($sp)
/* 08E8 */ sw     $s4, 0x2C($sp)
/* 08EC */ sw     $s3, 0x28($sp)
/* 08F0 */ sw     $s2, 0x24($sp)
/* 08F4 */ sw     $s0, 0x1C($sp)
/* 08F8 */ lb     $t6, 0x8F($sp)
/* 08FC */ lw     $fp, 0xB8($s1)
/* 0900 */ lw     $t7, 0x88($sp)
/* 0904 */ beqz   $t6, .LB30
/* 0908 */ lui    $at, 0x3F80
/* 090C */ lw     $t9, GOT_objDrawModel($gp)
/* 0910 */ mtc1   $at, $f4
/* 0914 */ or     $a0, $s1, $zero
/* 0918 */ sw     $t7, 0x10($sp)
/* 091C */ jalr   $t9
/* 0920 */ swc1   $f4, 0x14($sp)
/* 0924 */ lw     $t8, 0x15C($fp)
/* 0928 */ lw     $gp, 0x3C($sp)
/* 092C */ lui    $at, 0x4100
/* 0930 */ sll    $t9, $t8, 2
/* 0934 */ bgezl  $t9, .LB60
/* 0938 */ lw     $ra, 0x44($sp)
/* 093C */ mtc1   $at, $f6
/* 0940 */ lw     $at, GOT_ro($gp)
/* 0944 */ mtc1   $zero, $f16
/* 0948 */ swc1   $f6, 0x68($sp)
/* 094C */ lwc1   $f8, 0x10C($fp)
/* 0950 */ lwc1   $f10, %lo(ro_128)($at)
/* 0954 */ addiu  $s5, $sp, 0x60
/* 0958 */ addiu  $s4, $sp, 0x74
/* 095C */ div.s  $f0, $f8, $f10
/* 0960 */ addiu  $s3, $sp, 0x70
/* 0964 */ addiu  $s2, $sp, 0x6C
/* 0968 */ c.le.s $f16, $f0
/* 096C */ nop
/* 0970 */ bc1fl  .L98C
/* 0974 */ neg.s  $f4, $f0
/* 0978 */ trunc.w.s $f18, $f0
/* 097C */ mfc1   $s7, $f18
/* 0980 */ b      .L998
/* 0984 */ nop
/* 0988 */ neg.s  $f4, $f0
.L98C:
/* 098C */ trunc.w.s $f6, $f4
/* 0990 */ mfc1   $s7, $f6
/* 0994 */ nop
.L998:
/* 0998 */ bgez   $s7, .L9A8
/* 099C */ slti   $at, $s7, 0x7
/* 09A0 */ b      .L9BC
/* 09A4 */ or     $s7, $zero, $zero
.L9A8:
/* 09A8 */ bnez   $at, .L9B8
/* 09AC */ or     $v0, $s7, $zero
/* 09B0 */ b      .L9B8
/* 09B4 */ addiu  $v0, $zero, 0x6
.L9B8:
/* 09B8 */ or     $s7, $v0, $zero
.L9BC:
/* 09BC */ blez   $s7, .LA70
/* 09C0 */ or     $s0, $zero, $zero
/* 09C4 */ lw     $s6, GOT_gDLL_partfx($gp)
.L9C8:
/* 09C8 */ lw     $t9, GOT_mathRnd($gp)
/* 09CC */ or     $a0, $zero, $zero
/* 09D0 */ addiu  $a1, $zero, 0x3
/* 09D4 */ jalr   $t9
/* 09D8 */ nop
/* 09DC */ lw     $gp, 0x3C($sp)
/* 09E0 */ or     $a0, $s1, $zero
/* 09E4 */ or     $a1, $v0, $zero
/* 09E8 */ lw     $t9, GOT_objGetAttachPoint($gp)
/* 09EC */ or     $a2, $s2, $zero
/* 09F0 */ or     $a3, $s3, $zero
/* 09F4 */ sw     $s4, 0x10($sp)
/* 09F8 */ jalr   $t9
/* 09FC */ sw     $zero, 0x14($sp)
/* 0A00 */ lwc1   $f8, 0x6C($sp)
/* 0A04 */ lwc1   $f10, 0xC($s1)
/* 0A08 */ lwc1   $f18, 0x70($sp)
/* 0A0C */ lw     $t4, 0x0($s6)
/* 0A10 */ sub.s  $f16, $f8, $f10
/* 0A14 */ lwc1   $f8, 0x74($sp)
/* 0A18 */ addiu  $t3, $zero, -0x1
/* 0A1C */ lw     $gp, 0x3C($sp)
/* 0A20 */ swc1   $f16, 0x6C($sp)
/* 0A24 */ lwc1   $f4, 0x10($s1)
/* 0A28 */ or     $a0, $s1, $zero
/* 0A2C */ addiu  $a1, $zero, 0x678
/* 0A30 */ sub.s  $f6, $f18, $f4
/* 0A34 */ or     $a2, $s5, $zero
/* 0A38 */ addiu  $a3, $zero, 0x2
/* 0A3C */ swc1   $f6, 0x70($sp)
/* 0A40 */ lwc1   $f10, 0x14($s1)
/* 0A44 */ sw     $zero, 0x14($sp)
/* 0A48 */ sw     $t3, 0x10($sp)
/* 0A4C */ sub.s  $f16, $f8, $f10
/* 0A50 */ swc1   $f16, 0x74($sp)
/* 0A54 */ lw     $t5, 0x0($t4)
/* 0A58 */ lw     $t9, 0x8($t5)  # gDLL_partfx[1]
/* 0A5C */ jalr   $t9
/* 0A60 */ nop
/* 0A64 */ addiu  $s0, $s0, 0x1
/* 0A68 */ bne    $s0, $s7, .L9C8
/* 0A6C */ lw     $gp, 0x3C($sp)
.LA70:
/* 0A70 */ lw     $a0, 0x108($fp)
/* 0A74 */ beql   $a0, $zero, .LB60
/* 0A78 */ lw     $ra, 0x44($sp)
/* 0A7C */ mtc1   $s7, $f18
/* 0A80 */ lui    $at, 0x41F0
/* 0A84 */ mtc1   $at, $f6
/* 0A88 */ cvt.s.w $f4, $f18
/* 0A8C */ lw     $t6, 0x68($a0)
/* 0A90 */ lw     $t7, 0x0($t6)
/* 0A94 */ mul.s  $f8, $f4, $f6
/* 0A98 */ lw     $t9, 0x24($t7)
/* 0A9C */ mfc1   $a1, $f8
/* 0AA0 */ jalr   $t9
/* 0AA4 */ nop
/* 0AA8 */ beqz   $s7, .LB08
/* 0AAC */ lw     $gp, 0x3C($sp)
/* 0AB0 */ lwc1   $f10, 0xC($s1)
/* 0AB4 */ lwc1   $f16, 0x6C($sp)
/* 0AB8 */ lwc1   $f6, 0x70($sp)
/* 0ABC */ add.s  $f18, $f10, $f16
/* 0AC0 */ lwc1   $f16, 0x74($sp)
/* 0AC4 */ swc1   $f18, 0x6C($sp)
/* 0AC8 */ lwc1   $f4, 0x10($s1)
/* 0ACC */ add.s  $f8, $f4, $f6
/* 0AD0 */ lwc1   $f4, 0x6C($sp)
/* 0AD4 */ swc1   $f8, 0x70($sp)
/* 0AD8 */ lwc1   $f10, 0x14($s1)
/* 0ADC */ add.s  $f18, $f10, $f16
/* 0AE0 */ swc1   $f18, 0x74($sp)
/* 0AE4 */ lw     $t8, 0x108($fp)
/* 0AE8 */ swc1   $f4, 0xC($t8)
/* 0AEC */ lw     $t0, 0x108($fp)
/* 0AF0 */ lwc1   $f6, 0x70($sp)
/* 0AF4 */ swc1   $f6, 0x10($t0)
/* 0AF8 */ lw     $t1, 0x108($fp)
/* 0AFC */ lwc1   $f8, 0x74($sp)
/* 0B00 */ b      .LB5C
/* 0B04 */ swc1   $f8, 0x14($t1)
.LB08:
/* 0B08 */ lwc1   $f10, 0xC($s1)
/* 0B0C */ lw     $t2, 0x108($fp)
/* 0B10 */ swc1   $f10, 0xC($t2)
/* 0B14 */ lw     $t3, 0x108($fp)
/* 0B18 */ lwc1   $f16, 0x10($s1)
/* 0B1C */ swc1   $f16, 0x10($t3)
/* 0B20 */ lw     $t4, 0x108($fp)
/* 0B24 */ lwc1   $f18, 0x14($s1)
/* 0B28 */ b      .LB5C
/* 0B2C */ swc1   $f18, 0x14($t4)
.LB30:
/* 0B30 */ lw     $a0, 0x108($fp)
/* 0B34 */ beql   $a0, $zero, .LB60
/* 0B38 */ lw     $ra, 0x44($sp)
/* 0B3C */ lwc1   $f4, 0xC($s1)
/* 0B40 */ swc1   $f4, 0xC($a0)
/* 0B44 */ lw     $t5, 0x108($fp)
/* 0B48 */ lwc1   $f6, 0x10($s1)
/* 0B4C */ swc1   $f6, 0x10($t5)
/* 0B50 */ lw     $t6, 0x108($fp)
/* 0B54 */ lwc1   $f8, 0x14($s1)
/* 0B58 */ swc1   $f8, 0x14($t6)
.LB5C:
/* 0B5C */ lw     $ra, 0x44($sp)
.LB60:
/* 0B60 */ lw     $s0, 0x1C($sp)
/* 0B64 */ lw     $s1, 0x20($sp)
/* 0B68 */ lw     $s2, 0x24($sp)
/* 0B6C */ lw     $s3, 0x28($sp)
/* 0B70 */ lw     $s4, 0x2C($sp)
/* 0B74 */ lw     $s5, 0x30($sp)
/* 0B78 */ lw     $s6, 0x34($sp)
/* 0B7C */ lw     $s7, 0x38($sp)
/* 0B80 */ lw     $fp, 0x40($sp)
/* 0B84 */ jr     $ra
/* 0B88 */ addiu  $sp, $sp, 0x78

# export 4
glabel DR_PushCart_free
/* 0B8C */ lui    $gp, 0x0
/* 0B90 */ ori    $gp, $gp, 0x0
/* 0B94 */ nop
/* 0B98 */ addiu  $sp, $sp, -0x28
/* 0B9C */ sw     $ra, 0x1C($sp)
/* 0BA0 */ sw     $gp, 0x18($sp)
/* 0BA4 */ sw     $a1, 0x2C($sp)
/* 0BA8 */ or     $a2, $a0, $zero
/* 0BAC */ lw     $v0, 0xB8($a2)
/* 0BB0 */ lw     $t9, GOT_bitTableSet($gp)
/* 0BB4 */ addiu  $a0, $zero, 0x683
/* 0BB8 */ lbu    $a1, 0x14C($v0)
/* 0BBC */ jalr   $t9
/* 0BC0 */ sw     $v0, 0x24($sp)
/* 0BC4 */ lw     $t6, 0x2C($sp)
/* 0BC8 */ lw     $gp, 0x18($sp)
/* 0BCC */ lw     $v0, 0x24($sp)
/* 0BD0 */ bnel   $t6, $zero, .LC04
/* 0BD4 */ lw     $ra, 0x1C($sp)
/* 0BD8 */ lw     $a0, 0x108($v0)
/* 0BDC */ beql   $a0, $zero, .LC04
/* 0BE0 */ lw     $ra, 0x1C($sp)
/* 0BE4 */ lw     $t9, GOT_objFreeObject($gp)
/* 0BE8 */ sw     $v0, 0x24($sp)
/* 0BEC */ jalr   $t9
/* 0BF0 */ nop
/* 0BF4 */ lw     $v0, 0x24($sp)
/* 0BF8 */ lw     $gp, 0x18($sp)
/* 0BFC */ sw     $zero, 0x108($v0)
/* 0C00 */ lw     $ra, 0x1C($sp)
.LC04:
/* 0C04 */ addiu  $sp, $sp, 0x28
/* 0C08 */ jr     $ra
/* 0C0C */ nop

# export 5
glabel DR_PushCart_getModelFlags
/* 0C10 */ sw     $a0, 0x0($sp)
/* 0C14 */ or     $v0, $zero, $zero
/* 0C18 */ jr     $ra
/* 0C1C */ nop

# export 6
glabel DR_PushCart_getStateSize
/* 0C20 */ sw     $a0, 0x0($sp)
/* 0C24 */ sw     $a1, 0x4($sp)
/* 0C28 */ addiu  $v0, $zero, 0x160
/* 0C2C */ jr     $ra
/* 0C30 */ nop

# gives the cart speed force/weight in the direction of the pusher; returns its speed
# export 7
glabel DR_PushCart_push
/* 0C34 */ lui    $gp, 0x0
/* 0C38 */ ori    $gp, $gp, 0x0
/* 0C3C */ nop
/* 0C40 */ addiu  $sp, $sp, -0x30
/* 0C44 */ mtc1   $a2, $f12
/* 0C48 */ or     $a2, $a0, $zero
/* 0C4C */ sw     $ra, 0x1C($sp)
/* 0C50 */ sw     $gp, 0x18($sp)
/* 0C54 */ sw     $a0, 0x30($sp)
/* 0C58 */ lw     $v0, 0xB8($a2)
/* 0C5C */ mtc1   $zero, $f4
/* 0C60 */ lwc1   $f0, 0x114($v0)
/* 0C64 */ c.eq.s $f4, $f0
/* 0C68 */ nop
/* 0C6C */ bc1tl  .LC80
/* 0C70 */ lh     $t6, 0x0($a2)
/* 0C74 */ div.s  $f6, $f12, $f0
/* 0C78 */ swc1   $f6, 0x24($sp)
/* 0C7C */ lh     $t6, 0x0($a2)
.LC80:
/* 0C80 */ lh     $t8, 0x0($a1)
/* 0C84 */ ori    $at, $zero, 0x8001
/* 0C88 */ subu   $a0, $t6, $t8
/* 0C8C */ sll    $t9, $a0, 16
/* 0C90 */ sra    $t0, $t9, 16
/* 0C94 */ slt    $at, $t0, $at
/* 0C98 */ bnez   $at, .LCB4
/* 0C9C */ or     $a0, $t0, $zero
/* 0CA0 */ lui    $at, 0xFFFF
/* 0CA4 */ ori    $at, $at, 0x1
/* 0CA8 */ addu   $a0, $t0, $at
/* 0CAC */ sll    $t1, $a0, 16
/* 0CB0 */ sra    $a0, $t1, 16
.LCB4:
/* 0CB4 */ slti   $at, $a0, -0x8000
/* 0CB8 */ beqz   $at, .LCCC
/* 0CBC */ ori    $at, $zero, 0xFFFF
/* 0CC0 */ addu   $a0, $a0, $at
/* 0CC4 */ sll    $t3, $a0, 16
/* 0CC8 */ sra    $a0, $t3, 16
.LCCC:
/* 0CCC */ lw     $t9, GOT_mathCosF($gp)
/* 0CD0 */ sw     $v0, 0x2C($sp)
/* 0CD4 */ jalr   $t9
/* 0CD8 */ nop
/* 0CDC */ mtc1   $zero, $f10
/* 0CE0 */ neg.s  $f8, $f0
/* 0CE4 */ lw     $gp, 0x18($sp)
/* 0CE8 */ c.lt.s $f8, $f10
/* 0CEC */ lw     $v0, 0x2C($sp)
/* 0CF0 */ lui    $at, 0x3F80
/* 0CF4 */ lwc1   $f16, 0x24($sp)
/* 0CF8 */ bc1fl  .LD14
/* 0CFC */ mtc1   $at, $f2
/* 0D00 */ lui    $at, 0xBF80
/* 0D04 */ mtc1   $at, $f2
/* 0D08 */ b      .LD18
/* 0D0C */ nop
/* 0D10 */ mtc1   $at, $f2
.LD14:
/* 0D14 */ nop
.LD18:
/* 0D18 */ mul.s  $f18, $f16, $f2
/* 0D1C */ lwc1   $f0, 0x10C($v0)
/* 0D20 */ swc1   $f18, 0x110($v0)
/* 0D24 */ lw     $ra, 0x1C($sp)
/* 0D28 */ jr     $ra
/* 0D2C */ addiu  $sp, $sp, 0x30

# same code as DBbullet_createLight: creates an LFXEmitter (0x263)
glabel DR_PushCart_createLight
/* 0D30 */ lui    $gp, 0x0
/* 0D34 */ ori    $gp, $gp, 0x0
/* 0D38 */ nop
/* 0D3C */ addiu  $sp, $sp, -0x28
/* 0D40 */ sw     $s0, 0x1C($sp)
/* 0D44 */ or     $s0, $a0, $zero
/* 0D48 */ sw     $ra, 0x24($sp)
/* 0D4C */ sw     $gp, 0x20($sp)
/* 0D50 */ sw     $a1, 0x2C($sp)
/* 0D54 */ lw     $t9, GOT_objNewPlacement($gp)
/* 0D58 */ addiu  $a0, $zero, 0x28
/* 0D5C */ addiu  $a1, $zero, 0x263
/* 0D60 */ jalr   $t9
/* 0D64 */ nop
/* 0D68 */ lw     $gp, 0x20($sp)
/* 0D6C */ addiu  $t6, $zero, 0x2
/* 0D70 */ sb     $t6, 0x4($v0)
/* 0D74 */ lwc1   $f4, 0xC($s0)
/* 0D78 */ addiu  $t8, $zero, -0x1
/* 0D7C */ or     $a0, $v0, $zero
/* 0D80 */ swc1   $f4, 0x8($v0)
/* 0D84 */ lwc1   $f6, 0x10($s0)
/* 0D88 */ addiu  $a1, $zero, 0x5
/* 0D8C */ addiu  $a3, $zero, -0x1
/* 0D90 */ swc1   $f6, 0xC($v0)
/* 0D94 */ lwc1   $f8, 0x14($s0)
/* 0D98 */ swc1   $f8, 0x10($v0)
/* 0D9C */ lw     $t7, 0x2C($sp)
/* 0DA0 */ sh     $t8, 0x22($v0)
/* 0DA4 */ sh     $t7, 0x1E($v0)
/* 0DA8 */ lw     $t9, 0x30($s0)
/* 0DAC */ lb     $a2, 0xAC($s0)
/* 0DB0 */ sw     $t9, 0x10($sp)
/* 0DB4 */ lw     $t9, GOT_objSetupObject($gp)
/* 0DB8 */ jalr   $t9
/* 0DBC */ nop
/* 0DC0 */ lw     $gp, 0x20($sp)
/* 0DC4 */ lw     $ra, 0x24($sp)
/* 0DC8 */ lw     $s0, 0x1C($sp)
/* 0DCC */ addiu  $sp, $sp, 0x28
/* 0DD0 */ jr     $ra
/* 0DD4 */ nop

# command of the track point just passed: buffers, stops, speed changes, game bits
glabel DR_PushCart_trackCommand
/* 0DD8 */ lui    $gp, 0x0
/* 0DDC */ ori    $gp, $gp, 0x0
/* 0DE0 */ nop
/* 0DE4 */ addiu  $sp, $sp, -0x20
/* 0DE8 */ sw     $ra, 0x1C($sp)
/* 0DEC */ sw     $gp, 0x18($sp)
/* 0DF0 */ sw     $s0, 0x14($sp)
/* 0DF4 */ sw     $a0, 0x20($sp)
/* 0DF8 */ sw     $a1, 0x24($sp)
/* 0DFC */ sw     $a2, 0x28($sp)
/* 0E00 */ sw     $a3, 0x2C($sp)
/* 0E04 */ lw     $t9, GOT_objGetPlayer($gp)
/* 0E08 */ lw     $t6, 0x20($sp)
/* 0E0C */ jalr   $t9
/* 0E10 */ lw     $s0, 0xB8($t6)
/* 0E14 */ lw     $t8, 0x2C($sp)
/* 0E18 */ lw     $gp, 0x18($sp)
/* 0E1C */ lw     $a2, 0x20($sp)
/* 0E20 */ addiu  $t7, $zero, -0x1
/* 0E24 */ sw     $t7, 0x0($t8)
/* 0E28 */ lbu    $t9, 0x27($sp)
/* 0E2C */ addiu  $t0, $t9, -0x1
/* 0E30 */ sltiu  $at, $t0, 0x10
/* 0E34 */ beql   $at, $zero, .L12C4
/* 0E38 */ lbu    $v0, 0x2B($sp)
/* 0E3C */ lw     $at, GOT_ro($gp)
/* 0E40 */ sll    $t0, $t0, 2
/* 0E44 */ addu   $at, $at, $t0
/* 0E48 */ lw     $t0, %lo(jtbl_12C)($at)
/* 0E4C */ addu   $t0, $t0, $gp
/* 0E50 */ jr     $t0
/* 0E54 */ nop
.LE58:
/* 0E58 */ lw     $t9, GOT_text($gp)
/* 0E5C */ or     $a0, $a2, $zero
/* 0E60 */ or     $a1, $s0, $zero
/* 0E64 */ addiu  $t9, $t9, %lo(DR_PushCart_bounce)
/* 0E68 */ jalr   $t9
/* 0E6C */ nop
/* 0E70 */ b      .L12C0
/* 0E74 */ lw     $gp, 0x18($sp)
.LE78:
/* 0E78 */ lw     $v0, 0x15C($s0)
/* 0E7C */ sll    $t2, $v0, 1
/* 0E80 */ bltzl  $t2, .L12C4
/* 0E84 */ lbu    $v0, 0x2B($sp)
/* 0E88 */ mtc1   $zero, $f0
/* 0E8C */ lwc1   $f4, 0x10C($s0)
/* 0E90 */ srl    $t3, $v0, 31
/* 0E94 */ c.le.s $f4, $f0
/* 0E98 */ nop
/* 0E9C */ bc1tl  .L12C4
/* 0EA0 */ lbu    $v0, 0x2B($sp)
/* 0EA4 */ bnel   $t3, $zero, .L12C4
/* 0EA8 */ lbu    $v0, 0x2B($sp)
/* 0EAC */ lw     $t9, GOT_text($gp)
/* 0EB0 */ or     $a0, $a2, $zero
/* 0EB4 */ or     $a1, $s0, $zero
/* 0EB8 */ addiu  $t9, $t9, %lo(DR_PushCart_bounce)
/* 0EBC */ jalr   $t9
/* 0EC0 */ nop
/* 0EC4 */ lw     $gp, 0x18($sp)
/* 0EC8 */ b      .L1328
/* 0ECC */ addiu  $v0, $zero, 0x1
.LED0:
/* 0ED0 */ mtc1   $zero, $f0
/* 0ED4 */ lwc1   $f6, 0x10C($s0)
/* 0ED8 */ c.le.s $f6, $f0
/* 0EDC */ nop
/* 0EE0 */ bc1tl  .L12C4
/* 0EE4 */ lbu    $v0, 0x2B($sp)
/* 0EE8 */ lw     $t4, 0x15C($s0)
/* 0EEC */ sll    $t6, $t4, 1
/* 0EF0 */ bgez   $t6, .LF14
/* 0EF4 */ nop
/* 0EF8 */ lw     $t9, GOT_bitTableSet($gp)
/* 0EFC */ addiu  $a0, $zero, 0x660
/* 0F00 */ addiu  $a1, $zero, 0x1
/* 0F04 */ jalr   $t9
/* 0F08 */ nop
/* 0F0C */ b      .L12C0
/* 0F10 */ lw     $gp, 0x18($sp)
.LF14:
/* 0F14 */ lw     $t9, GOT_bitTableGet($gp)
/* 0F18 */ addiu  $a0, $zero, 0x661
/* 0F1C */ jalr   $t9
/* 0F20 */ nop
/* 0F24 */ lw     $gp, 0x18($sp)
/* 0F28 */ addiu  $a0, $zero, 0x661
/* 0F2C */ lw     $t9, GOT_bitTableGet($gp)
/* 0F30 */ jalr   $t9
/* 0F34 */ nop
/* 0F38 */ mtc1   $zero, $f0
/* 0F3C */ bnez   $v0, .LF78
/* 0F40 */ lw     $gp, 0x18($sp)
/* 0F44 */ lw     $t9, GOT_bitTableSet($gp)
/* 0F48 */ addiu  $a0, $zero, 0x788
/* 0F4C */ addiu  $a1, $zero, 0x1
/* 0F50 */ jalr   $t9
/* 0F54 */ nop
/* 0F58 */ lbu    $t7, 0x15C($s0)
/* 0F5C */ mtc1   $zero, $f0
/* 0F60 */ lw     $gp, 0x18($sp)
/* 0F64 */ andi   $t8, $t7, 0xFFE1
/* 0F68 */ ori    $t9, $t8, 0x2
/* 0F6C */ sb     $t9, 0x15C($s0)
/* 0F70 */ b      .L12C0
/* 0F74 */ swc1   $f0, 0x118($s0)
.LF78:
/* 0F78 */ lwc1   $f8, 0x118($s0)
/* 0F7C */ lui    $at, 0x4000
/* 0F80 */ c.lt.s $f8, $f0
/* 0F84 */ nop
/* 0F88 */ bc1fl  .LFA4
/* 0F8C */ mtc1   $at, $f0
/* 0F90 */ lui    $at, 0xC000
/* 0F94 */ mtc1   $at, $f0
/* 0F98 */ b      .LFAC
/* 0F9C */ lwc1   $f10, 0x110($s0)
/* 0FA0 */ mtc1   $at, $f0
.LFA4:
/* 0FA4 */ nop
/* 0FA8 */ lwc1   $f10, 0x110($s0)
.LFAC:
/* 0FAC */ add.s  $f16, $f10, $f0
/* 0FB0 */ b      .L12C0
/* 0FB4 */ swc1   $f16, 0x110($s0)
.LFB8:
/* 0FB8 */ mtc1   $zero, $f0
/* 0FBC */ lwc1   $f18, 0x10C($s0)
/* 0FC0 */ c.le.s $f0, $f18
/* 0FC4 */ nop
/* 0FC8 */ bc1tl  .L12C4
/* 0FCC */ lbu    $v0, 0x2B($sp)
/* 0FD0 */ lw     $t9, GOT_bitTableGet($gp)
/* 0FD4 */ addiu  $a0, $zero, 0x661
/* 0FD8 */ jalr   $t9
/* 0FDC */ nop
/* 0FE0 */ mtc1   $zero, $f0
/* 0FE4 */ bnez   $v0, .L1004
/* 0FE8 */ lw     $gp, 0x18($sp)
/* 0FEC */ lbu    $t0, 0x15C($s0)
/* 0FF0 */ swc1   $f0, 0x118($s0)
/* 0FF4 */ andi   $t1, $t0, 0xFFE1
/* 0FF8 */ ori    $t2, $t1, 0x2
/* 0FFC */ b      .L12C0
/* 1000 */ sb     $t2, 0x15C($s0)
.L1004:
/* 1004 */ lwc1   $f4, 0x118($s0)
/* 1008 */ lui    $at, 0x4000
/* 100C */ c.lt.s $f4, $f0
/* 1010 */ nop
/* 1014 */ bc1fl  .L1030
/* 1018 */ mtc1   $at, $f0
/* 101C */ lui    $at, 0xC000
/* 1020 */ mtc1   $at, $f0
/* 1024 */ b      .L1038
/* 1028 */ lwc1   $f6, 0x110($s0)
/* 102C */ mtc1   $at, $f0
.L1030:
/* 1030 */ nop
/* 1034 */ lwc1   $f6, 0x110($s0)
.L1038:
/* 1038 */ add.s  $f8, $f6, $f0
/* 103C */ b      .L12C0
/* 1040 */ swc1   $f8, 0x110($s0)
.L1044:
/* 1044 */ lw     $t3, 0x15C($s0)
/* 1048 */ sll    $t5, $t3, 1
/* 104C */ bltzl  $t5, .L12C4
/* 1050 */ lbu    $v0, 0x2B($sp)
/* 1054 */ lbu    $t6, 0x15C($s0)
/* 1058 */ andi   $t7, $t6, 0xFFE1
/* 105C */ ori    $t8, $t7, 0x4
/* 1060 */ b      .L12C0
/* 1064 */ sb     $t8, 0x15C($s0)
.L1068:
/* 1068 */ lw     $t9, 0x15C($s0)
/* 106C */ sll    $t1, $t9, 1
/* 1070 */ bltzl  $t1, .L12C4
/* 1074 */ lbu    $v0, 0x2B($sp)
/* 1078 */ mtc1   $zero, $f0
/* 107C */ lwc1   $f10, 0x118($s0)
/* 1080 */ lui    $at, 0x4040
/* 1084 */ c.lt.s $f10, $f0
/* 1088 */ nop
/* 108C */ bc1fl  .L10A8
/* 1090 */ mtc1   $at, $f0
/* 1094 */ lui    $at, 0xC040
/* 1098 */ mtc1   $at, $f0
/* 109C */ b      .L10B0
/* 10A0 */ lwc1   $f16, 0x110($s0)
/* 10A4 */ mtc1   $at, $f0
.L10A8:
/* 10A8 */ nop
/* 10AC */ lwc1   $f16, 0x110($s0)
.L10B0:
/* 10B0 */ add.s  $f18, $f16, $f0
/* 10B4 */ b      .L12C0
/* 10B8 */ swc1   $f18, 0x110($s0)
.L10BC:
/* 10BC */ mtc1   $zero, $f0
/* 10C0 */ lwc1   $f4, 0x118($s0)
/* 10C4 */ c.le.s $f4, $f0
/* 10C8 */ nop
/* 10CC */ bc1fl  .L12C4
/* 10D0 */ lbu    $v0, 0x2B($sp)
/* 10D4 */ lbu    $t2, 0x15C($s0)
/* 10D8 */ swc1   $f0, 0x118($s0)
/* 10DC */ andi   $t3, $t2, 0xFFE1
/* 10E0 */ ori    $t4, $t3, 0x6
/* 10E4 */ b      .L12C0
/* 10E8 */ sb     $t4, 0x15C($s0)
.L10EC:
/* 10EC */ lw     $t5, 0x15C($s0)
/* 10F0 */ sll    $t7, $t5, 9
/* 10F4 */ bgezl  $t7, .L12C4
/* 10F8 */ lbu    $v0, 0x2B($sp)
/* 10FC */ lw     $t9, GOT_bitTableGet($gp)
/* 1100 */ addiu  $a0, $zero, 0x689
/* 1104 */ jalr   $t9
/* 1108 */ nop
/* 110C */ bnez   $v0, .L12C0
/* 1110 */ lw     $gp, 0x18($sp)
/* 1114 */ lw     $t9, GOT_bitTableSet($gp)
/* 1118 */ addiu  $a0, $zero, 0x689
/* 111C */ addiu  $a1, $zero, 0x1
/* 1120 */ jalr   $t9
/* 1124 */ nop
/* 1128 */ b      .L12C0
/* 112C */ lw     $gp, 0x18($sp)
.L1130:
/* 1130 */ lw     $t8, 0x15C($s0)
/* 1134 */ sll    $t9, $t8, 9
/* 1138 */ bgezl  $t9, .L12C4
/* 113C */ lbu    $v0, 0x2B($sp)
/* 1140 */ lw     $t1, 0x30($v0)
/* 1144 */ bnel   $a2, $t1, .L12C4
/* 1148 */ lbu    $v0, 0x2B($sp)
/* 114C */ lw     $t9, GOT_bitTableSet($gp)
/* 1150 */ addiu  $a0, $zero, 0x68A
/* 1154 */ addiu  $a1, $zero, 0x1
/* 1158 */ jalr   $t9
/* 115C */ nop
/* 1160 */ b      .L12C0
/* 1164 */ lw     $gp, 0x18($sp)
.L1168:
/* 1168 */ lw     $t2, 0x15C($s0)
/* 116C */ sll    $t4, $t2, 9
/* 1170 */ bgezl  $t4, .L12C4
/* 1174 */ lbu    $v0, 0x2B($sp)
/* 1178 */ lw     $t5, 0x30($v0)
/* 117C */ bnel   $a2, $t5, .L12C4
/* 1180 */ lbu    $v0, 0x2B($sp)
/* 1184 */ lw     $t9, GOT_bitTableSet($gp)
/* 1188 */ addiu  $a0, $zero, 0x68B
/* 118C */ addiu  $a1, $zero, 0x1
/* 1190 */ jalr   $t9
/* 1194 */ nop
/* 1198 */ b      .L12C0
/* 119C */ lw     $gp, 0x18($sp)
.L11A0:
/* 11A0 */ lw     $t9, GOT_bitTableGet($gp)
/* 11A4 */ addiu  $a0, $zero, 0x68A
/* 11A8 */ jalr   $t9
/* 11AC */ nop
/* 11B0 */ lw     $gp, 0x18($sp)
/* 11B4 */ beqz   $v0, .L12C0
/* 11B8 */ lw     $a2, 0x20($sp)
/* 11BC */ mtc1   $zero, $f0
/* 11C0 */ lwc1   $f6, 0x118($s0)
/* 11C4 */ c.le.s $f0, $f6
/* 11C8 */ nop
/* 11CC */ bc1fl  .L12C4
/* 11D0 */ lbu    $v0, 0x2B($sp)
/* 11D4 */ lw     $t9, GOT_text($gp)
/* 11D8 */ or     $a0, $a2, $zero
/* 11DC */ or     $a1, $s0, $zero
/* 11E0 */ addiu  $t9, $t9, %lo(DR_PushCart_bounce)
/* 11E4 */ jalr   $t9
/* 11E8 */ nop
/* 11EC */ b      .L12C0
/* 11F0 */ lw     $gp, 0x18($sp)
.L11F4:
/* 11F4 */ lw     $t6, 0x15C($s0)
/* 11F8 */ sll    $t8, $t6, 9
/* 11FC */ bgezl  $t8, .L12C4
/* 1200 */ lbu    $v0, 0x2B($sp)
/* 1204 */ mtc1   $zero, $f0
/* 1208 */ lwc1   $f8, 0x118($s0)
/* 120C */ c.le.s $f8, $f0
/* 1210 */ nop
/* 1214 */ bc1fl  .L12C4
/* 1218 */ lbu    $v0, 0x2B($sp)
/* 121C */ lw     $t9, GOT_text($gp)
/* 1220 */ or     $a0, $a2, $zero
/* 1224 */ or     $a1, $s0, $zero
/* 1228 */ addiu  $t9, $t9, %lo(DR_PushCart_bounce)
/* 122C */ jalr   $t9
/* 1230 */ nop
/* 1234 */ b      .L12C0
/* 1238 */ lw     $gp, 0x18($sp)
.L123C:
/* 123C */ lw     $t9, 0x15C($s0)
/* 1240 */ sll    $t1, $t9, 1
/* 1244 */ bltzl  $t1, .L12C4
/* 1248 */ lbu    $v0, 0x2B($sp)
/* 124C */ lw     $t9, GOT_bitTableSet($gp)
/* 1250 */ addiu  $a0, $zero, 0x788
/* 1254 */ addiu  $a1, $zero, 0x1
/* 1258 */ jalr   $t9
/* 125C */ nop
/* 1260 */ b      .L12C0
/* 1264 */ lw     $gp, 0x18($sp)
.L1268:
/* 1268 */ lwc1   $f2, 0x118($s0)
/* 126C */ mtc1   $zero, $f10
/* 1270 */ lui    $at, 0x4000
/* 1274 */ mtc1   $at, $f16
/* 1278 */ c.le.s $f10, $f2
/* 127C */ lui    $at, 0x3F00
/* 1280 */ bc1fl  .L1294
/* 1284 */ neg.s  $f0, $f2
/* 1288 */ b      .L1294
/* 128C */ mov.s  $f0, $f2
/* 1290 */ neg.s  $f0, $f2
.L1294:
/* 1294 */ c.eq.s $f0, $f16
/* 1298 */ nop
/* 129C */ bc1fl  .L12BC
/* 12A0 */ add.s  $f6, $f2, $f2
/* 12A4 */ mtc1   $at, $f18
/* 12A8 */ nop
/* 12AC */ mul.s  $f4, $f2, $f18
/* 12B0 */ b      .L12C0
/* 12B4 */ swc1   $f4, 0x118($s0)
/* 12B8 */ add.s  $f6, $f2, $f2
.L12BC:
/* 12BC */ swc1   $f6, 0x118($s0)
.L12C0:
/* 12C0 */ lbu    $v0, 0x2B($sp)
.L12C4:
/* 12C4 */ addiu  $at, $zero, 0x2
/* 12C8 */ beq    $v0, $at, .L130C
/* 12CC */ addiu  $at, $zero, 0x8
/* 12D0 */ bnel   $v0, $at, .L1328
/* 12D4 */ addiu  $v0, $zero, 0x1
/* 12D8 */ lw     $t9, GOT_bitTableGet($gp)
/* 12DC */ addiu  $a0, $zero, 0x67F
/* 12E0 */ jalr   $t9
/* 12E4 */ nop
/* 12E8 */ beqz   $v0, .L12FC
/* 12EC */ lw     $gp, 0x18($sp)
/* 12F0 */ lw     $t2, 0x2C($sp)
/* 12F4 */ b      .L1324
/* 12F8 */ sw     $zero, 0x0($t2)
.L12FC:
/* 12FC */ lw     $t4, 0x2C($sp)
/* 1300 */ addiu  $t3, $zero, 0x1
/* 1304 */ b      .L1324
/* 1308 */ sw     $t3, 0x0($t4)
.L130C:
/* 130C */ lw     $t9, GOT_bitTableSet($gp)
/* 1310 */ addiu  $a0, $zero, 0x7BA
/* 1314 */ addiu  $a1, $zero, 0x1
/* 1318 */ jalr   $t9
/* 131C */ nop
/* 1320 */ lw     $gp, 0x18($sp)
.L1324:
/* 1324 */ addiu  $v0, $zero, 0x1
.L1328:
/* 1328 */ lw     $ra, 0x1C($sp)
/* 132C */ lw     $s0, 0x14($sp)
/* 1330 */ addiu  $sp, $sp, 0x20
/* 1334 */ jr     $ra
/* 1338 */ nop

# reverses its speed with loss, shakes the camera if the player is on it, sound 0x856
glabel DR_PushCart_bounce
/* 133C */ lui    $gp, 0x0
/* 1340 */ ori    $gp, $gp, 0x0
/* 1344 */ nop
/* 1348 */ addiu  $sp, $sp, -0x30
/* 134C */ sw     $ra, 0x2C($sp)
/* 1350 */ sw     $gp, 0x28($sp)
/* 1354 */ sw     $a0, 0x30($sp)
/* 1358 */ lw     $t9, GOT_objGetPlayer($gp)
/* 135C */ sw     $a1, 0x34($sp)
/* 1360 */ jalr   $t9
/* 1364 */ nop
/* 1368 */ lw     $gp, 0x28($sp)
/* 136C */ lw     $a1, 0x34($sp)
/* 1370 */ mtc1   $zero, $f16
/* 1374 */ lw     $at, GOT_ro($gp)
/* 1378 */ lwc1   $f4, 0x10C($a1)
/* 137C */ lwc1   $f8, %lo(ro_16C)($at)
/* 1380 */ neg.s  $f6, $f4
/* 1384 */ swc1   $f16, 0x118($a1)
/* 1388 */ mul.s  $f10, $f6, $f8
/* 138C */ swc1   $f10, 0x10C($a1)
/* 1390 */ lw     $t7, 0x30($v0)
/* 1394 */ lw     $t6, 0x30($sp)
/* 1398 */ bne    $t6, $t7, .L13EC
/* 139C */ nop
/* 13A0 */ lw     $t9, GOT_camEnableShakeOffset($gp)
/* 13A4 */ sw     $a1, 0x34($sp)
/* 13A8 */ jalr   $t9
/* 13AC */ nop
/* 13B0 */ lw     $a1, 0x34($sp)
/* 13B4 */ mtc1   $zero, $f18
/* 13B8 */ lw     $gp, 0x28($sp)
/* 13BC */ lwc1   $f0, 0x10C($a1)
/* 13C0 */ c.le.s $f18, $f0
/* 13C4 */ nop
/* 13C8 */ bc1fl  .L13DC
/* 13CC */ neg.s  $f12, $f0
/* 13D0 */ b      .L13DC
/* 13D4 */ mov.s  $f12, $f0
/* 13D8 */ neg.s  $f12, $f0
.L13DC:
/* 13DC */ lw     $t9, GOT_camSetShake($gp)
/* 13E0 */ jalr   $t9
/* 13E4 */ nop
/* 13E8 */ lw     $gp, 0x28($sp)
.L13EC:
/* 13EC */ lw     $t8, GOT_gDLL_amsfx($gp)
/* 13F0 */ sw     $zero, 0x10($sp)
/* 13F4 */ sw     $zero, 0x14($sp)
/* 13F8 */ lw     $t8, 0x0($t8)
/* 13FC */ sw     $zero, 0x18($sp)
/* 1400 */ lw     $a0, 0x30($sp)
/* 1404 */ lw     $t9, 0x0($t8)
/* 1408 */ addiu  $a1, $zero, 0x856
/* 140C */ addiu  $a2, $zero, 0x7F
/* 1410 */ lw     $t9, 0xC($t9)  # gDLL_amsfx[2]
/* 1414 */ or     $a3, $zero, $zero
/* 1418 */ jalr   $t9
/* 141C */ nop
/* 1420 */ lw     $gp, 0x28($sp)
/* 1424 */ lw     $ra, 0x2C($sp)
/* 1428 */ addiu  $sp, $sp, 0x30
/* 142C */ jr     $ra
/* 1430 */ nop

# counts objects of group 0x1B standing on it, at most 6
glabel DR_PushCart_countRiders
/* 1434 */ lui    $gp, 0x0
/* 1438 */ ori    $gp, $gp, 0x0
/* 143C */ nop
/* 1440 */ addiu  $sp, $sp, -0x48
/* 1444 */ sw     $ra, 0x1C($sp)
/* 1448 */ sw     $gp, 0x18($sp)
/* 144C */ sw     $a1, 0x4C($sp)
/* 1450 */ or     $a3, $a0, $zero
/* 1454 */ lw     $t9, GOT_objGetGroup($gp)
/* 1458 */ addiu  $a0, $zero, 0x1B
/* 145C */ addiu  $a1, $sp, 0x44
/* 1460 */ sw     $zero, 0x3C($sp)
/* 1464 */ jalr   $t9
/* 1468 */ sw     $a3, 0x48($sp)
/* 146C */ lw     $t1, 0x4C($sp)
/* 1470 */ lw     $t6, 0x44($sp)
/* 1474 */ lw     $gp, 0x18($sp)
/* 1478 */ lbu    $v1, 0x0($t1)
/* 147C */ lw     $a2, 0x3C($sp)
/* 1480 */ lw     $a3, 0x48($sp)
/* 1484 */ bne    $t6, $v1, .L1494
/* 1488 */ lw     $t7, 0x44($sp)
/* 148C */ b      .L1578
/* 1490 */ or     $v0, $v1, $zero
.L1494:
/* 1494 */ blez   $t7, .L154C
/* 1498 */ or     $a0, $zero, $zero
/* 149C */ andi   $t0, $t7, 0x3
/* 14A0 */ beqz   $t0, .L14DC
/* 14A4 */ or     $a1, $t0, $zero
/* 14A8 */ sll    $t8, $zero, 2
/* 14AC */ addu   $v1, $v0, $t8
.L14B0:
/* 14B0 */ lw     $t9, 0x0($v1)
/* 14B4 */ addiu  $a0, $a0, 0x1
/* 14B8 */ lw     $t2, 0x30($t9)
/* 14BC */ bne    $a3, $t2, .L14C8
/* 14C0 */ nop
/* 14C4 */ addiu  $a2, $a2, 0x1
.L14C8:
/* 14C8 */ bne    $a1, $a0, .L14B0
/* 14CC */ addiu  $v1, $v1, 0x4
/* 14D0 */ lw     $t3, 0x44($sp)
/* 14D4 */ beq    $a0, $t3, .L154C
/* 14D8 */ nop
.L14DC:
/* 14DC */ lw     $t0, 0x44($sp)
/* 14E0 */ sll    $a1, $a0, 2
/* 14E4 */ addu   $v1, $v0, $a1
/* 14E8 */ sll    $t4, $t0, 2
/* 14EC */ or     $t0, $t4, $zero
.L14F0:
/* 14F0 */ lw     $t5, 0x0($v1)
/* 14F4 */ addiu  $a1, $a1, 0x10
/* 14F8 */ lw     $t6, 0x30($t5)
/* 14FC */ bnel   $a3, $t6, .L150C
/* 1500 */ lw     $t7, 0x4($v1)
/* 1504 */ addiu  $a2, $a2, 0x1
/* 1508 */ lw     $t7, 0x4($v1)
.L150C:
/* 150C */ lw     $t8, 0x30($t7)
/* 1510 */ bnel   $a3, $t8, .L1520
/* 1514 */ lw     $t9, 0x8($v1)
/* 1518 */ addiu  $a2, $a2, 0x1
/* 151C */ lw     $t9, 0x8($v1)
.L1520:
/* 1520 */ lw     $t2, 0x30($t9)
/* 1524 */ bnel   $a3, $t2, .L1534
/* 1528 */ lw     $t3, 0xC($v1)
/* 152C */ addiu  $a2, $a2, 0x1
/* 1530 */ lw     $t3, 0xC($v1)
.L1534:
/* 1534 */ lw     $t4, 0x30($t3)
/* 1538 */ bne    $a3, $t4, .L1544
/* 153C */ nop
/* 1540 */ addiu  $a2, $a2, 0x1
.L1544:
/* 1544 */ bne    $a1, $t0, .L14F0
/* 1548 */ addiu  $v1, $v1, 0x10
.L154C:
/* 154C */ bgez   $a2, .L155C
/* 1550 */ slti   $at, $a2, 0x7
/* 1554 */ b      .L1570
/* 1558 */ or     $a2, $zero, $zero
.L155C:
/* 155C */ bnez   $at, .L156C
/* 1560 */ or     $v0, $a2, $zero
/* 1564 */ b      .L156C
/* 1568 */ addiu  $v0, $zero, 0x6
.L156C:
/* 156C */ or     $a2, $v0, $zero
.L1570:
/* 1570 */ sb     $a2, 0x0($t1)
/* 1574 */ or     $v0, $a2, $zero
.L1578:
/* 1578 */ lw     $ra, 0x1C($sp)
/* 157C */ addiu  $sp, $sp, 0x48
/* 1580 */ jr     $ra
/* 1584 */ nop

# creates n loads at fixed places with the cart's angles
glabel DR_PushCart_createLoads
/* 1588 */ lui    $gp, 0x0
/* 158C */ ori    $gp, $gp, 0x0
/* 1590 */ nop
/* 1594 */ addiu  $sp, $sp, -0x30
/* 1598 */ sw     $s3, 0x24($sp)
/* 159C */ sw     $s0, 0x18($sp)
/* 15A0 */ or     $s0, $a0, $zero
/* 15A4 */ or     $s3, $a1, $zero
/* 15A8 */ sw     $ra, 0x2C($sp)
/* 15AC */ sw     $gp, 0x28($sp)
/* 15B0 */ sw     $s2, 0x20($sp)
/* 15B4 */ sw     $s1, 0x1C($sp)
/* 15B8 */ blez   $s3, .L1608
/* 15BC */ or     $s1, $zero, $zero
/* 15C0 */ lw     $s2, GOT_data($gp)
/* 15C4 */ addiu  $s2, $s2, %lo(data_0)
.L15C8:
/* 15C8 */ lw     $t9, GOT_text($gp)
/* 15CC */ or     $a0, $s0, $zero
/* 15D0 */ or     $a1, $s2, $zero
/* 15D4 */ addiu  $t9, $t9, %lo(DR_PushCart_createLoad)
/* 15D8 */ jalr   $t9
/* 15DC */ nop
/* 15E0 */ lh     $t6, 0x0($s0)
/* 15E4 */ lw     $gp, 0x28($sp)
/* 15E8 */ addiu  $s1, $s1, 0x1
/* 15EC */ sh     $t6, 0x0($v0)
/* 15F0 */ lh     $t7, 0x2($s0)
/* 15F4 */ addiu  $s2, $s2, 0xC
/* 15F8 */ sh     $t7, 0x2($v0)
/* 15FC */ lh     $t8, 0x4($s0)
/* 1600 */ bne    $s1, $s3, .L15C8
/* 1604 */ sh     $t8, 0x4($v0)
.L1608:
/* 1608 */ lw     $ra, 0x2C($sp)
/* 160C */ lw     $s0, 0x18($sp)
/* 1610 */ lw     $s1, 0x1C($sp)
/* 1614 */ lw     $s2, 0x20($sp)
/* 1618 */ lw     $s3, 0x24($sp)
/* 161C */ jr     $ra
/* 1620 */ addiu  $sp, $sp, 0x30

# creates object 0x6D as child of the cart
glabel DR_PushCart_createLoad
/* 1624 */ lui    $gp, 0x0
/* 1628 */ ori    $gp, $gp, 0x0
/* 162C */ nop
/* 1630 */ addiu  $sp, $sp, -0x30
/* 1634 */ sw     $ra, 0x24($sp)
/* 1638 */ sw     $gp, 0x20($sp)
/* 163C */ sw     $a0, 0x30($sp)
/* 1640 */ sw     $a1, 0x34($sp)
/* 1644 */ lw     $t6, 0x30($sp)
/* 1648 */ lw     $t9, GOT_objNewPlacement($gp)
/* 164C */ addiu  $a0, $zero, 0x24
/* 1650 */ lw     $v1, 0x4C($t6)
/* 1654 */ addiu  $a1, $zero, 0x6D
/* 1658 */ jalr   $t9
/* 165C */ sw     $v1, 0x28($sp)
/* 1660 */ lw     $v1, 0x28($sp)
/* 1664 */ lw     $gp, 0x20($sp)
/* 1668 */ lw     $t0, 0x30($sp)
/* 166C */ lbu    $t7, 0x4($v1)
/* 1670 */ lw     $t1, 0x34($sp)
/* 1674 */ addiu  $t4, $zero, 0x1
/* 1678 */ sb     $t7, 0x4($v0)
/* 167C */ lbu    $t8, 0x6($v1)
/* 1680 */ or     $a0, $v0, $zero
/* 1684 */ addiu  $a1, $zero, 0x5
/* 1688 */ sb     $t8, 0x6($v0)
/* 168C */ lbu    $t9, 0x5($v1)
/* 1690 */ addiu  $a3, $zero, -0x1
/* 1694 */ sb     $t9, 0x5($v0)
/* 1698 */ lbu    $t2, 0x7($v1)
/* 169C */ sb     $t2, 0x7($v0)
/* 16A0 */ lwc1   $f4, 0x0($t1)
/* 16A4 */ swc1   $f4, 0x8($v0)
/* 16A8 */ lwc1   $f6, 0x4($t1)
/* 16AC */ swc1   $f6, 0xC($v0)
/* 16B0 */ lwc1   $f8, 0x8($t1)
/* 16B4 */ swc1   $f8, 0x10($v0)
/* 16B8 */ lh     $t3, 0x0($t0)
/* 16BC */ sb     $t4, 0x19($v0)
/* 16C0 */ sb     $t3, 0x18($v0)
/* 16C4 */ lw     $t9, GOT_objSetupObject($gp)
/* 16C8 */ lb     $a2, 0xAC($t0)
/* 16CC */ sw     $t0, 0x10($sp)
/* 16D0 */ jalr   $t9
/* 16D4 */ nop
/* 16D8 */ lw     $gp, 0x20($sp)
/* 16DC */ lw     $ra, 0x24($sp)
/* 16E0 */ addiu  $sp, $sp, 0x30
/* 16E4 */ jr     $ra
/* 16E8 */ nop

# reacts to bits 0x661, 0x649, 0x676, 0x690: starts, stops and turns round
glabel DR_PushCart_checkSwitches
/* 16EC */ lui    $gp, 0x0
/* 16F0 */ ori    $gp, $gp, 0x0
/* 16F4 */ nop
/* 16F8 */ addiu  $sp, $sp, -0x28
/* 16FC */ sw     $ra, 0x1C($sp)
/* 1700 */ sw     $gp, 0x18($sp)
/* 1704 */ sw     $a0, 0x28($sp)
/* 1708 */ lw     $t6, 0x28($sp)
/* 170C */ addiu  $at, $zero, 0x1
/* 1710 */ lw     $a3, 0xB8($t6)
/* 1714 */ lw     $t7, 0x15C($a3)
/* 1718 */ sll    $t8, $t7, 3
/* 171C */ srl    $t9, $t8, 28
/* 1720 */ bnel   $t9, $at, .L17DC
/* 1724 */ lw     $t7, 0x15C($a3)
/* 1728 */ lw     $t9, GOT_bitTableGet($gp)
/* 172C */ addiu  $a0, $zero, 0x661
/* 1730 */ sw     $a3, 0x24($sp)
/* 1734 */ jalr   $t9
/* 1738 */ nop
/* 173C */ lw     $gp, 0x18($sp)
/* 1740 */ beqz   $v0, .L17D8
/* 1744 */ lw     $a3, 0x24($sp)
/* 1748 */ lw     $t9, GOT_bitTableSet($gp)
/* 174C */ addiu  $a0, $zero, 0x661
/* 1750 */ or     $a1, $zero, $zero
/* 1754 */ jalr   $t9
/* 1758 */ sw     $a3, 0x24($sp)
/* 175C */ lw     $gp, 0x18($sp)
/* 1760 */ addiu  $a0, $zero, 0x788
/* 1764 */ or     $a1, $zero, $zero
/* 1768 */ lw     $t9, GOT_bitTableSet($gp)
/* 176C */ jalr   $t9
/* 1770 */ nop
/* 1774 */ lw     $a3, 0x24($sp)
/* 1778 */ lw     $gp, 0x18($sp)
/* 177C */ lui    $at, 0x40A0
/* 1780 */ lw     $t0, 0x15C($a3)
/* 1784 */ sll    $t2, $t0, 1
/* 1788 */ bltzl  $t2, .L17A0
/* 178C */ lbu    $t3, 0x15C($a3)
/* 1790 */ mtc1   $at, $f4
/* 1794 */ b      .L17CC
/* 1798 */ swc1   $f4, 0x110($a3)
/* 179C */ lbu    $t3, 0x15C($a3)
.L17A0:
/* 17A0 */ lui    $at, 0x4000
/* 17A4 */ andi   $t4, $t3, 0x1
/* 17A8 */ beql   $t4, $zero, .L17C4
/* 17AC */ mtc1   $at, $f8
/* 17B0 */ lui    $at, 0xC000
/* 17B4 */ mtc1   $at, $f6
/* 17B8 */ b      .L17CC
/* 17BC */ swc1   $f6, 0x118($a3)
/* 17C0 */ mtc1   $at, $f8
.L17C4:
/* 17C4 */ nop
/* 17C8 */ swc1   $f8, 0x118($a3)
.L17CC:
/* 17CC */ lbu    $t5, 0x15C($a3)
/* 17D0 */ andi   $t6, $t5, 0xFFE1
/* 17D4 */ sb     $t6, 0x15C($a3)
.L17D8:
/* 17D8 */ lw     $t7, 0x15C($a3)
.L17DC:
/* 17DC */ sll    $t9, $t7, 1
/* 17E0 */ bltzl  $t9, .L1860
/* 17E4 */ lw     $v0, 0x15C($a3)
/* 17E8 */ lw     $t9, GOT_bitTableGet($gp)
/* 17EC */ addiu  $a0, $zero, 0x649
/* 17F0 */ sw     $a3, 0x24($sp)
/* 17F4 */ jalr   $t9
/* 17F8 */ nop
/* 17FC */ lw     $a3, 0x24($sp)
/* 1800 */ andi   $v1, $v0, 0x1
/* 1804 */ sll    $t0, $v1, 6
/* 1808 */ lbu    $t2, 0x15C($a3)
/* 180C */ andi   $t1, $t0, 0x40
/* 1810 */ lw     $gp, 0x18($sp)
/* 1814 */ andi   $t3, $t2, 0xFFBF
/* 1818 */ or     $t4, $t1, $t3
/* 181C */ beqz   $v1, .L185C
/* 1820 */ sb     $t4, 0x15C($a3)
/* 1824 */ lw     $t5, 0x15C($a3)
/* 1828 */ addiu  $at, $zero, 0x2
/* 182C */ andi   $t9, $t4, 0xE1
/* 1830 */ sll    $t6, $t5, 3
/* 1834 */ srl    $t7, $t6, 28
/* 1838 */ bnel   $t7, $at, .L1848
/* 183C */ lbu    $t2, 0x15C($a3)
/* 1840 */ sb     $t9, 0x15C($a3)
/* 1844 */ lbu    $t2, 0x15C($a3)
.L1848:
/* 1848 */ lui    $at, 0x4000
/* 184C */ mtc1   $at, $f10
/* 1850 */ ori    $t1, $t2, 0x40
/* 1854 */ sb     $t1, 0x15C($a3)
/* 1858 */ swc1   $f10, 0x118($a3)
.L185C:
/* 185C */ lw     $v0, 0x15C($a3)
.L1860:
/* 1860 */ addiu  $at, $zero, 0x3
/* 1864 */ sll    $t4, $v0, 1
/* 1868 */ bltz   $t4, .L18A0
/* 186C */ sll    $t5, $v0, 3
/* 1870 */ srl    $t6, $t5, 28
/* 1874 */ bne    $t6, $at, .L18A0
/* 1878 */ nop
/* 187C */ mtc1   $zero, $f16
/* 1880 */ lwc1   $f18, 0x10C($a3)
/* 1884 */ c.eq.s $f16, $f18
/* 1888 */ nop
/* 188C */ bc1f   .L18A0
/* 1890 */ nop
/* 1894 */ lbu    $t7, 0x15C($a3)
/* 1898 */ andi   $t8, $t7, 0xFFE1
/* 189C */ sb     $t8, 0x15C($a3)
.L18A0:
/* 18A0 */ lw     $t9, GOT_bitTableGet($gp)
/* 18A4 */ addiu  $a0, $zero, 0x676
/* 18A8 */ sw     $a3, 0x24($sp)
/* 18AC */ jalr   $t9
/* 18B0 */ nop
/* 18B4 */ lw     $a3, 0x24($sp)
/* 18B8 */ lw     $gp, 0x18($sp)
/* 18BC */ lbu    $v1, 0x15C($a3)
/* 18C0 */ andi   $a0, $v1, 0x1
/* 18C4 */ beq    $v0, $a0, .L196C
/* 18C8 */ xori   $t0, $a0, 0x1
/* 18CC */ andi   $t2, $t0, 0x1
/* 18D0 */ andi   $t1, $v1, 0xFFFE
/* 18D4 */ or     $t3, $t2, $t1
/* 18D8 */ sb     $t3, 0x15C($a3)
/* 18DC */ lw     $v0, 0x15C($a3)
/* 18E0 */ lwc1   $f4, 0x118($a3)
/* 18E4 */ addiu  $at, $zero, 0x3
/* 18E8 */ sll    $t4, $v0, 3
/* 18EC */ neg.s  $f6, $f4
/* 18F0 */ srl    $t5, $t4, 28
/* 18F4 */ bne    $t5, $at, .L1914
/* 18F8 */ swc1   $f6, 0x118($a3)
/* 18FC */ lui    $at, 0x4000
/* 1900 */ mtc1   $at, $f8
/* 1904 */ andi   $t7, $t3, 0xE1
/* 1908 */ sb     $t7, 0x15C($a3)
/* 190C */ lw     $v0, 0x15C($a3)
/* 1910 */ swc1   $f8, 0x118($a3)
.L1914:
/* 1914 */ sll    $t8, $v0, 1
/* 1918 */ srl    $t9, $t8, 31
/* 191C */ beql   $t9, $zero, .L1970
/* 1920 */ lw     $t1, 0x15C($a3)
/* 1924 */ mtc1   $zero, $f10
/* 1928 */ lwc1   $f16, 0x118($a3)
/* 192C */ c.eq.s $f10, $f16
/* 1930 */ nop
/* 1934 */ bc1fl  .L1970
/* 1938 */ lw     $t1, 0x15C($a3)
/* 193C */ lbu    $t0, 0x15C($a3)
/* 1940 */ lui    $at, 0x4000
/* 1944 */ andi   $t2, $t0, 0x1
/* 1948 */ beql   $t2, $zero, .L1964
/* 194C */ mtc1   $at, $f4
/* 1950 */ lui    $at, 0xC000
/* 1954 */ mtc1   $at, $f18
/* 1958 */ b      .L196C
/* 195C */ swc1   $f18, 0x118($a3)
/* 1960 */ mtc1   $at, $f4
.L1964:
/* 1964 */ nop
/* 1968 */ swc1   $f4, 0x118($a3)
.L196C:
/* 196C */ lw     $t1, 0x15C($a3)
.L1970:
/* 1970 */ sll    $t4, $t1, 9
/* 1974 */ bltzl  $t4, .L1A00
/* 1978 */ or     $v0, $zero, $zero
/* 197C */ lw     $t9, GOT_bitTableGet($gp)
/* 1980 */ addiu  $a0, $zero, 0x690
/* 1984 */ sw     $a3, 0x24($sp)
/* 1988 */ jalr   $t9
/* 198C */ nop
/* 1990 */ lw     $gp, 0x18($sp)
/* 1994 */ beqz   $v0, .L19FC
/* 1998 */ lw     $a3, 0x24($sp)
/* 199C */ lw     $t9, GOT_text($gp)
/* 19A0 */ lui    $a2, 0x3
/* 19A4 */ ori    $a2, $a2, 0x4BEF
/* 19A8 */ addiu  $t9, $t9, %lo(DR_PushCart_startTrackAt)
/* 19AC */ or     $a0, $a3, $zero
/* 19B0 */ lw     $a1, 0x28($sp)
/* 19B4 */ jalr   $t9
/* 19B8 */ sw     $a3, 0x24($sp)
/* 19BC */ lw     $a3, 0x24($sp)
/* 19C0 */ lui    $at, 0x4000
/* 19C4 */ mtc1   $at, $f6
/* 19C8 */ lbu    $t5, 0x15C($a3)
/* 19CC */ lbu    $t2, 0x15D($a3)
/* 19D0 */ lw     $gp, 0x18($sp)
/* 19D4 */ andi   $t7, $t5, 0xFFE1
/* 19D8 */ andi   $t8, $t7, 0xBF
/* 19DC */ ori    $t9, $t8, 0x40
/* 19E0 */ sb     $t7, 0x15C($a3)
/* 19E4 */ ori    $t1, $t2, 0x40
/* 19E8 */ addiu  $v0, $zero, 0x1
/* 19EC */ sb     $t9, 0x15C($a3)
/* 19F0 */ sb     $t1, 0x15D($a3)
/* 19F4 */ b      .L1A00
/* 19F8 */ swc1   $f6, 0x118($a3)
.L19FC:
/* 19FC */ or     $v0, $zero, $zero
.L1A00:
/* 1A00 */ lw     $ra, 0x1C($sp)
/* 1A04 */ addiu  $sp, $sp, 0x28
/* 1A08 */ jr     $ra
/* 1A0C */ nop

# shifts the curve segment one point on, taking the given branch, and rebuilds its coefficients
glabel DR_PushCart_nextTrackPoint
/* 1A10 */ lui    $gp, 0x0
/* 1A14 */ ori    $gp, $gp, 0x0
/* 1A18 */ nop
/* 1A1C */ addiu  $sp, $sp, -0x20
/* 1A20 */ sw     $s0, 0x14($sp)
/* 1A24 */ or     $s0, $a0, $zero
/* 1A28 */ sw     $ra, 0x1C($sp)
/* 1A2C */ sw     $gp, 0x18($sp)
/* 1A30 */ sw     $a1, 0x24($sp)
/* 1A34 */ bnel   $s0, $zero, .L1A48
/* 1A38 */ lw     $v0, 0xA0($s0)
/* 1A3C */ b      .L1FC4
/* 1A40 */ addiu  $v0, $zero, 0x1
/* 1A44 */ lw     $v0, 0xA0($s0)
.L1A48:
/* 1A48 */ beqz   $v0, .L1A5C
/* 1A4C */ nop
/* 1A50 */ lw     $v1, 0xA4($s0)
/* 1A54 */ bnel   $v1, $zero, .L1A68
/* 1A58 */ sw     $v0, 0x9C($s0)
.L1A5C:
/* 1A5C */ b      .L1FC4
/* 1A60 */ addiu  $v0, $zero, 0x1
/* 1A64 */ sw     $v0, 0x9C($s0)
.L1A68:
/* 1A68 */ sw     $v1, 0xA0($s0)
/* 1A6C */ lw     $t9, GOT_memcpy($gp)
/* 1A70 */ addiu  $a0, $s0, 0xA8
/* 1A74 */ addiu  $a1, $s0, 0xB8
/* 1A78 */ jalr   $t9
/* 1A7C */ addiu  $a2, $zero, 0x10
/* 1A80 */ lw     $gp, 0x18($sp)
/* 1A84 */ addiu  $a0, $s0, 0xC8
/* 1A88 */ addiu  $a1, $s0, 0xD8
/* 1A8C */ lw     $t9, GOT_memcpy($gp)
/* 1A90 */ addiu  $a2, $zero, 0x10
/* 1A94 */ jalr   $t9
/* 1A98 */ nop
/* 1A9C */ lw     $gp, 0x18($sp)
/* 1AA0 */ addiu  $a0, $s0, 0xE8
/* 1AA4 */ addiu  $a1, $s0, 0xF8
/* 1AA8 */ lw     $t9, GOT_memcpy($gp)
/* 1AAC */ addiu  $a2, $zero, 0x10
/* 1AB0 */ jalr   $t9
/* 1AB4 */ nop
/* 1AB8 */ lw     $t6, 0x80($s0)
/* 1ABC */ lw     $gp, 0x18($sp)
/* 1AC0 */ beqz   $t6, .L1AEC
/* 1AC4 */ nop
/* 1AC8 */ lw     $t9, GOT_text($gp)
/* 1ACC */ lw     $a0, 0xA0($s0)
/* 1AD0 */ addiu  $a1, $zero, -0x1
/* 1AD4 */ addiu  $t9, $t9, %lo(DR_PushCart_choosePreviousPoint)
/* 1AD8 */ jalr   $t9
/* 1ADC */ lw     $a2, 0x24($sp)
/* 1AE0 */ lw     $gp, 0x18($sp)
/* 1AE4 */ b      .L1B0C
/* 1AE8 */ or     $a0, $v0, $zero
.L1AEC:
/* 1AEC */ lw     $t9, GOT_text($gp)
/* 1AF0 */ lw     $a0, 0xA0($s0)
/* 1AF4 */ addiu  $a1, $zero, -0x1
/* 1AF8 */ addiu  $t9, $t9, %lo(DR_PushCart_chooseNextPoint)
/* 1AFC */ jalr   $t9
/* 1B00 */ lw     $a2, 0x24($sp)
/* 1B04 */ lw     $gp, 0x18($sp)
/* 1B08 */ or     $a0, $v0, $zero
.L1B0C:
/* 1B0C */ addiu  $at, $zero, -0x1
/* 1B10 */ beql   $v0, $at, .L1FC0
/* 1B14 */ sw     $zero, 0xA4($s0)
/* 1B18 */ lw     $t7, GOT_gDLL_curves($gp)
/* 1B1C */ lw     $t7, 0x0($t7)
/* 1B20 */ lw     $t8, 0x0($t7)
/* 1B24 */ lw     $t9, 0x1C($t8)  # gDLL_curves[6]
/* 1B28 */ jalr   $t9
/* 1B2C */ nop
/* 1B30 */ lw     $gp, 0x18($sp)
/* 1B34 */ beqz   $v0, .L1FC0
/* 1B38 */ sw     $v0, 0xA4($s0)
/* 1B3C */ lw     $t0, 0x80($s0)
/* 1B40 */ beql   $t0, $zero, .L1D58
/* 1B44 */ lw     $v0, 0xA0($s0)
/* 1B48 */ lw     $v0, 0xA0($s0)
/* 1B4C */ lw     $t1, 0x9C($s0)
/* 1B50 */ lwc1   $f4, 0x8($v0)
/* 1B54 */ swc1   $f4, 0xB8($s0)
/* 1B58 */ lwc1   $f6, 0x8($t1)
/* 1B5C */ swc1   $f6, 0xBC($s0)
/* 1B60 */ lb     $t2, 0x2C($v0)
/* 1B64 */ lw     $t9, GOT_mathSinF($gp)
/* 1B68 */ sll    $t3, $t2, 24
/* 1B6C */ jalr   $t9
/* 1B70 */ sra    $a0, $t3, 16
/* 1B74 */ lw     $t5, 0xA0($s0)
/* 1B78 */ lw     $gp, 0x18($sp)
/* 1B7C */ lbu    $t6, 0x2E($t5)
/* 1B80 */ mtc1   $t6, $f8
/* 1B84 */ bgez   $t6, .L1B9C
/* 1B88 */ cvt.s.w $f10, $f8
/* 1B8C */ lui    $at, 0x4F80
/* 1B90 */ mtc1   $at, $f16
/* 1B94 */ nop
/* 1B98 */ add.s  $f10, $f10, $f16
.L1B9C:
/* 1B9C */ mul.s  $f2, $f0, $f10
/* 1BA0 */ lw     $t7, 0x9C($s0)
/* 1BA4 */ add.s  $f18, $f2, $f2
/* 1BA8 */ swc1   $f18, 0xC0($s0)
/* 1BAC */ lb     $t8, 0x2C($t7)
/* 1BB0 */ sll    $t9, $t8, 24
/* 1BB4 */ sra    $a0, $t9, 16
/* 1BB8 */ lw     $t9, GOT_mathSinF($gp)
/* 1BBC */ jalr   $t9
/* 1BC0 */ nop
/* 1BC4 */ lw     $v1, 0x9C($s0)
/* 1BC8 */ lw     $gp, 0x18($sp)
/* 1BCC */ lui    $at, 0x4F80
/* 1BD0 */ lbu    $t1, 0x2E($v1)
/* 1BD4 */ mtc1   $t1, $f4
/* 1BD8 */ bgez   $t1, .L1BEC
/* 1BDC */ cvt.s.w $f6, $f4
/* 1BE0 */ mtc1   $at, $f8
/* 1BE4 */ nop
/* 1BE8 */ add.s  $f6, $f6, $f8
.L1BEC:
/* 1BEC */ mul.s  $f2, $f0, $f6
/* 1BF0 */ lw     $v0, 0xA0($s0)
/* 1BF4 */ add.s  $f16, $f2, $f2
/* 1BF8 */ swc1   $f16, 0xC4($s0)
/* 1BFC */ lwc1   $f10, 0xC($v0)
/* 1C00 */ swc1   $f10, 0xD8($s0)
/* 1C04 */ lwc1   $f18, 0xC($v1)
/* 1C08 */ swc1   $f18, 0xDC($s0)
/* 1C0C */ lb     $t2, 0x2D($v0)
/* 1C10 */ lw     $t9, GOT_mathSinF($gp)
/* 1C14 */ sll    $t3, $t2, 24
/* 1C18 */ jalr   $t9
/* 1C1C */ sra    $a0, $t3, 16
/* 1C20 */ lw     $t5, 0xA0($s0)
/* 1C24 */ lw     $gp, 0x18($sp)
/* 1C28 */ lui    $at, 0x4F80
/* 1C2C */ lbu    $t6, 0x2E($t5)
/* 1C30 */ mtc1   $t6, $f4
/* 1C34 */ bgez   $t6, .L1C48
/* 1C38 */ cvt.s.w $f8, $f4
/* 1C3C */ mtc1   $at, $f6
/* 1C40 */ nop
/* 1C44 */ add.s  $f8, $f8, $f6
.L1C48:
/* 1C48 */ mul.s  $f2, $f0, $f8
/* 1C4C */ lw     $t7, 0x9C($s0)
/* 1C50 */ add.s  $f16, $f2, $f2
/* 1C54 */ swc1   $f16, 0xE0($s0)
/* 1C58 */ lb     $t8, 0x2D($t7)
/* 1C5C */ sll    $t9, $t8, 24
/* 1C60 */ sra    $a0, $t9, 16
/* 1C64 */ lw     $t9, GOT_mathSinF($gp)
/* 1C68 */ jalr   $t9
/* 1C6C */ nop
/* 1C70 */ lw     $v1, 0x9C($s0)
/* 1C74 */ lw     $gp, 0x18($sp)
/* 1C78 */ lui    $at, 0x4F80
/* 1C7C */ lbu    $t1, 0x2E($v1)
/* 1C80 */ mtc1   $t1, $f10
/* 1C84 */ bgez   $t1, .L1C98
/* 1C88 */ cvt.s.w $f18, $f10
/* 1C8C */ mtc1   $at, $f4
/* 1C90 */ nop
/* 1C94 */ add.s  $f18, $f18, $f4
.L1C98:
/* 1C98 */ mul.s  $f2, $f0, $f18
/* 1C9C */ lw     $v0, 0xA0($s0)
/* 1CA0 */ add.s  $f6, $f2, $f2
/* 1CA4 */ swc1   $f6, 0xE4($s0)
/* 1CA8 */ lwc1   $f8, 0x10($v0)
/* 1CAC */ swc1   $f8, 0xF8($s0)
/* 1CB0 */ lwc1   $f16, 0x10($v1)
/* 1CB4 */ swc1   $f16, 0xFC($s0)
/* 1CB8 */ lb     $t2, 0x2C($v0)
/* 1CBC */ lw     $t9, GOT_mathCosF($gp)
/* 1CC0 */ sll    $t3, $t2, 24
/* 1CC4 */ jalr   $t9
/* 1CC8 */ sra    $a0, $t3, 16
/* 1CCC */ lw     $t5, 0xA0($s0)
/* 1CD0 */ lw     $gp, 0x18($sp)
/* 1CD4 */ lui    $at, 0x4F80
/* 1CD8 */ lbu    $t6, 0x2E($t5)
/* 1CDC */ mtc1   $t6, $f10
/* 1CE0 */ bgez   $t6, .L1CF4
/* 1CE4 */ cvt.s.w $f4, $f10
/* 1CE8 */ mtc1   $at, $f18
/* 1CEC */ nop
/* 1CF0 */ add.s  $f4, $f4, $f18
.L1CF4:
/* 1CF4 */ mul.s  $f2, $f0, $f4
/* 1CF8 */ lw     $t7, 0x9C($s0)
/* 1CFC */ add.s  $f6, $f2, $f2
/* 1D00 */ swc1   $f6, 0x100($s0)
/* 1D04 */ lb     $t8, 0x2C($t7)
/* 1D08 */ sll    $t9, $t8, 24
/* 1D0C */ sra    $a0, $t9, 16
/* 1D10 */ lw     $t9, GOT_mathCosF($gp)
/* 1D14 */ jalr   $t9
/* 1D18 */ nop
/* 1D1C */ lw     $t1, 0x9C($s0)
/* 1D20 */ lw     $gp, 0x18($sp)
/* 1D24 */ lui    $at, 0x4F80
/* 1D28 */ lbu    $t2, 0x2E($t1)
/* 1D2C */ mtc1   $t2, $f8
/* 1D30 */ bgez   $t2, .L1D44
/* 1D34 */ cvt.s.w $f16, $f8
/* 1D38 */ mtc1   $at, $f10
/* 1D3C */ nop
/* 1D40 */ add.s  $f16, $f16, $f10
.L1D44:
/* 1D44 */ mul.s  $f2, $f0, $f16
/* 1D48 */ add.s  $f18, $f2, $f2
/* 1D4C */ b      .L1F50
/* 1D50 */ swc1   $f18, 0x104($s0)
/* 1D54 */ lw     $v0, 0xA0($s0)
.L1D58:
/* 1D58 */ lw     $t3, 0xA4($s0)
/* 1D5C */ lwc1   $f4, 0x8($v0)
/* 1D60 */ swc1   $f4, 0xB8($s0)
/* 1D64 */ lwc1   $f6, 0x8($t3)
/* 1D68 */ swc1   $f6, 0xBC($s0)
/* 1D6C */ lb     $t4, 0x2C($v0)
/* 1D70 */ lw     $t9, GOT_mathSinF($gp)
/* 1D74 */ sll    $t5, $t4, 24
/* 1D78 */ jalr   $t9
/* 1D7C */ sra    $a0, $t5, 16
/* 1D80 */ lw     $t7, 0xA0($s0)
/* 1D84 */ lw     $gp, 0x18($sp)
/* 1D88 */ lbu    $t8, 0x2E($t7)
/* 1D8C */ mtc1   $t8, $f8
/* 1D90 */ bgez   $t8, .L1DA8
/* 1D94 */ cvt.s.w $f10, $f8
/* 1D98 */ lui    $at, 0x4F80
/* 1D9C */ mtc1   $at, $f16
/* 1DA0 */ nop
/* 1DA4 */ add.s  $f10, $f10, $f16
.L1DA8:
/* 1DA8 */ mul.s  $f2, $f0, $f10
/* 1DAC */ lw     $t9, 0xA4($s0)
/* 1DB0 */ add.s  $f18, $f2, $f2
/* 1DB4 */ swc1   $f18, 0xC0($s0)
/* 1DB8 */ lb     $t0, 0x2C($t9)
/* 1DBC */ lw     $t9, GOT_mathSinF($gp)
/* 1DC0 */ sll    $t1, $t0, 24
/* 1DC4 */ jalr   $t9
/* 1DC8 */ sra    $a0, $t1, 16
/* 1DCC */ lw     $v1, 0xA4($s0)
/* 1DD0 */ lw     $gp, 0x18($sp)
/* 1DD4 */ lui    $at, 0x4F80
/* 1DD8 */ lbu    $t3, 0x2E($v1)
/* 1DDC */ mtc1   $t3, $f4
/* 1DE0 */ bgez   $t3, .L1DF4
/* 1DE4 */ cvt.s.w $f6, $f4
/* 1DE8 */ mtc1   $at, $f8
/* 1DEC */ nop
/* 1DF0 */ add.s  $f6, $f6, $f8
.L1DF4:
/* 1DF4 */ mul.s  $f2, $f0, $f6
/* 1DF8 */ lw     $v0, 0xA0($s0)
/* 1DFC */ add.s  $f16, $f2, $f2
/* 1E00 */ swc1   $f16, 0xC4($s0)
/* 1E04 */ lwc1   $f10, 0xC($v0)
/* 1E08 */ swc1   $f10, 0xD8($s0)
/* 1E0C */ lwc1   $f18, 0xC($v1)
/* 1E10 */ swc1   $f18, 0xDC($s0)
/* 1E14 */ lb     $t4, 0x2D($v0)
/* 1E18 */ lw     $t9, GOT_mathSinF($gp)
/* 1E1C */ sll    $t5, $t4, 24
/* 1E20 */ jalr   $t9
/* 1E24 */ sra    $a0, $t5, 16
/* 1E28 */ lw     $t7, 0xA0($s0)
/* 1E2C */ lw     $gp, 0x18($sp)
/* 1E30 */ lui    $at, 0x4F80
/* 1E34 */ lbu    $t8, 0x2E($t7)
/* 1E38 */ mtc1   $t8, $f4
/* 1E3C */ bgez   $t8, .L1E50
/* 1E40 */ cvt.s.w $f8, $f4
/* 1E44 */ mtc1   $at, $f6
/* 1E48 */ nop
/* 1E4C */ add.s  $f8, $f8, $f6
.L1E50:
/* 1E50 */ mul.s  $f2, $f0, $f8
/* 1E54 */ lw     $t9, 0xA4($s0)
/* 1E58 */ add.s  $f16, $f2, $f2
/* 1E5C */ swc1   $f16, 0xE0($s0)
/* 1E60 */ lb     $t0, 0x2D($t9)
/* 1E64 */ lw     $t9, GOT_mathSinF($gp)
/* 1E68 */ sll    $t1, $t0, 24
/* 1E6C */ jalr   $t9
/* 1E70 */ sra    $a0, $t1, 16
/* 1E74 */ lw     $v1, 0xA4($s0)
/* 1E78 */ lw     $gp, 0x18($sp)
/* 1E7C */ lui    $at, 0x4F80
/* 1E80 */ lbu    $t3, 0x2E($v1)
/* 1E84 */ mtc1   $t3, $f10
/* 1E88 */ bgez   $t3, .L1E9C
/* 1E8C */ cvt.s.w $f18, $f10
/* 1E90 */ mtc1   $at, $f4
/* 1E94 */ nop
/* 1E98 */ add.s  $f18, $f18, $f4
.L1E9C:
/* 1E9C */ mul.s  $f2, $f0, $f18
/* 1EA0 */ lw     $v0, 0xA0($s0)
/* 1EA4 */ add.s  $f6, $f2, $f2
/* 1EA8 */ swc1   $f6, 0xE4($s0)
/* 1EAC */ lwc1   $f8, 0x10($v0)
/* 1EB0 */ swc1   $f8, 0xF8($s0)
/* 1EB4 */ lwc1   $f16, 0x10($v1)
/* 1EB8 */ swc1   $f16, 0xFC($s0)
/* 1EBC */ lb     $t4, 0x2C($v0)
/* 1EC0 */ lw     $t9, GOT_mathCosF($gp)
/* 1EC4 */ sll    $t5, $t4, 24
/* 1EC8 */ jalr   $t9
/* 1ECC */ sra    $a0, $t5, 16
/* 1ED0 */ lw     $t7, 0xA0($s0)
/* 1ED4 */ lw     $gp, 0x18($sp)
/* 1ED8 */ lui    $at, 0x4F80
/* 1EDC */ lbu    $t8, 0x2E($t7)
/* 1EE0 */ mtc1   $t8, $f10
/* 1EE4 */ bgez   $t8, .L1EF8
/* 1EE8 */ cvt.s.w $f4, $f10
/* 1EEC */ mtc1   $at, $f18
/* 1EF0 */ nop
/* 1EF4 */ add.s  $f4, $f4, $f18
.L1EF8:
/* 1EF8 */ mul.s  $f2, $f0, $f4
/* 1EFC */ lw     $t9, 0xA4($s0)
/* 1F00 */ add.s  $f6, $f2, $f2
/* 1F04 */ swc1   $f6, 0x100($s0)
/* 1F08 */ lb     $t0, 0x2C($t9)
/* 1F0C */ lw     $t9, GOT_mathCosF($gp)
/* 1F10 */ sll    $t1, $t0, 24
/* 1F14 */ jalr   $t9
/* 1F18 */ sra    $a0, $t1, 16
/* 1F1C */ lw     $t3, 0xA4($s0)
/* 1F20 */ lw     $gp, 0x18($sp)
/* 1F24 */ lui    $at, 0x4F80
/* 1F28 */ lbu    $t4, 0x2E($t3)
/* 1F2C */ mtc1   $t4, $f8
/* 1F30 */ bgez   $t4, .L1F44
/* 1F34 */ cvt.s.w $f16, $f8
/* 1F38 */ mtc1   $at, $f10
/* 1F3C */ nop
/* 1F40 */ add.s  $f16, $f16, $f10
.L1F44:
/* 1F44 */ mul.s  $f2, $f0, $f16
/* 1F48 */ add.s  $f18, $f2, $f2
/* 1F4C */ swc1   $f18, 0x104($s0)
.L1F50:
/* 1F50 */ lw     $t5, 0x90($s0)
/* 1F54 */ beql   $t5, $zero, .L1F74
/* 1F58 */ lw     $t6, 0x80($s0)
/* 1F5C */ lw     $t9, GOT_curveMoveMeasure($gp)
/* 1F60 */ or     $a0, $s0, $zero
/* 1F64 */ jalr   $t9
/* 1F68 */ nop
/* 1F6C */ lw     $gp, 0x18($sp)
/* 1F70 */ lw     $t6, 0x80($s0)
.L1F74:
/* 1F74 */ beqz   $t6, .L1F9C
/* 1F78 */ nop
/* 1F7C */ lw     $t9, GOT_curveMoveAdvance($gp)
/* 1F80 */ or     $a0, $s0, $zero
/* 1F84 */ lui    $a1, 0xBF80
/* 1F88 */ jalr   $t9
/* 1F8C */ nop
/* 1F90 */ lw     $gp, 0x18($sp)
/* 1F94 */ b      .L1FC4
/* 1F98 */ or     $v0, $zero, $zero
.L1F9C:
/* 1F9C */ lw     $t9, GOT_curveMoveAdvance($gp)
/* 1FA0 */ or     $a0, $s0, $zero
/* 1FA4 */ lui    $a1, 0x3F80
/* 1FA8 */ jalr   $t9
/* 1FAC */ nop
/* 1FB0 */ lw     $gp, 0x18($sp)
/* 1FB4 */ b      .L1FC4
/* 1FB8 */ or     $v0, $zero, $zero
/* 1FBC */ sw     $zero, 0xA4($s0)
.L1FC0:
/* 1FC0 */ addiu  $v0, $zero, 0x1
.L1FC4:
/* 1FC4 */ lw     $ra, 0x1C($sp)
/* 1FC8 */ lw     $s0, 0x14($sp)
/* 1FCC */ addiu  $sp, $sp, 0x20
/* 1FD0 */ jr     $ra
/* 1FD4 */ nop

# n-th (or random) neighbour of a track point reached forwards, except one
glabel DR_PushCart_chooseNextPoint
/* 1FD8 */ lui    $gp, 0x0
/* 1FDC */ ori    $gp, $gp, 0x0
/* 1FE0 */ nop
/* 1FE4 */ addiu  $sp, $sp, -0x50
/* 1FE8 */ sw     $s1, 0x1C($sp)
/* 1FEC */ sw     $s0, 0x18($sp)
/* 1FF0 */ or     $s0, $a0, $zero
/* 1FF4 */ or     $s1, $a2, $zero
/* 1FF8 */ sw     $ra, 0x24($sp)
/* 1FFC */ sw     $gp, 0x20($sp)
/* 2000 */ or     $t1, $zero, $zero
/* 2004 */ addiu  $v1, $zero, 0x1
/* 2008 */ or     $a3, $zero, $zero
/* 200C */ or     $t0, $s0, $zero
/* 2010 */ addiu  $a2, $sp, 0x40
/* 2014 */ addiu  $a0, $zero, 0x10
.L2018:
/* 2018 */ lw     $v0, 0x1C($t0)
/* 201C */ addiu  $a3, $a3, 0x4
/* 2020 */ addiu  $t0, $t0, 0x4
/* 2024 */ bltz   $v0, .L2050
/* 2028 */ sll    $t2, $v1, 1
/* 202C */ lb     $t6, 0x1B($s0)
/* 2030 */ and    $t7, $t6, $v1
/* 2034 */ bnez   $t7, .L2050
/* 2038 */ nop
/* 203C */ beq    $a1, $v0, .L2050
/* 2040 */ sll    $t8, $t1, 2
/* 2044 */ addu   $t9, $a2, $t8
/* 2048 */ sw     $v0, 0x0($t9)
/* 204C */ addiu  $t1, $t1, 0x1
.L2050:
/* 2050 */ bne    $a3, $a0, .L2018
/* 2054 */ or     $v1, $t2, $zero
/* 2058 */ beqz   $t1, .L20A4
/* 205C */ addiu  $a1, $t1, -0x1
/* 2060 */ slt    $at, $a1, $s1
/* 2064 */ beqz   $at, .L2070
/* 2068 */ addiu  $v0, $zero, -0x1
/* 206C */ or     $s1, $a1, $zero
.L2070:
/* 2070 */ bnel   $s1, $v0, .L2098
/* 2074 */ sll    $t3, $s1, 2
/* 2078 */ lw     $t9, GOT_mathRnd($gp)
/* 207C */ or     $a0, $zero, $zero
/* 2080 */ jalr   $t9
/* 2084 */ nop
/* 2088 */ lw     $gp, 0x20($sp)
/* 208C */ addiu  $a2, $sp, 0x40
/* 2090 */ or     $s1, $v0, $zero
/* 2094 */ sll    $t3, $s1, 2
.L2098:
/* 2098 */ addu   $t4, $a2, $t3
/* 209C */ b      .L20A8
/* 20A0 */ lw     $v0, 0x0($t4)
.L20A4:
/* 20A4 */ addiu  $v0, $zero, -0x1
.L20A8:
/* 20A8 */ lw     $ra, 0x24($sp)
/* 20AC */ lw     $s0, 0x18($sp)
/* 20B0 */ lw     $s1, 0x1C($sp)
/* 20B4 */ jr     $ra
/* 20B8 */ addiu  $sp, $sp, 0x50

# n-th (or random) neighbour of a track point reached backwards, except one
glabel DR_PushCart_choosePreviousPoint
/* 20BC */ lui    $gp, 0x0
/* 20C0 */ ori    $gp, $gp, 0x0
/* 20C4 */ nop
/* 20C8 */ addiu  $sp, $sp, -0x50
/* 20CC */ sw     $s1, 0x1C($sp)
/* 20D0 */ sw     $s0, 0x18($sp)
/* 20D4 */ or     $s0, $a0, $zero
/* 20D8 */ or     $s1, $a2, $zero
/* 20DC */ sw     $ra, 0x24($sp)
/* 20E0 */ sw     $gp, 0x20($sp)
/* 20E4 */ or     $t1, $zero, $zero
/* 20E8 */ addiu  $v1, $zero, 0x1
/* 20EC */ or     $a3, $zero, $zero
/* 20F0 */ or     $t0, $s0, $zero
/* 20F4 */ addiu  $a2, $sp, 0x40
/* 20F8 */ addiu  $a0, $zero, 0x10
.L20FC:
/* 20FC */ lw     $v0, 0x1C($t0)
/* 2100 */ addiu  $a3, $a3, 0x4
/* 2104 */ addiu  $t0, $t0, 0x4
/* 2108 */ bltz   $v0, .L2134
/* 210C */ sll    $t2, $v1, 1
/* 2110 */ lb     $t6, 0x1B($s0)
/* 2114 */ and    $t7, $t6, $v1
/* 2118 */ beqz   $t7, .L2134
/* 211C */ nop
/* 2120 */ beq    $a1, $v0, .L2134
/* 2124 */ sll    $t8, $t1, 2
/* 2128 */ addu   $t9, $a2, $t8
/* 212C */ sw     $v0, 0x0($t9)
/* 2130 */ addiu  $t1, $t1, 0x1
.L2134:
/* 2134 */ bne    $a3, $a0, .L20FC
/* 2138 */ or     $v1, $t2, $zero
/* 213C */ beqz   $t1, .L2188
/* 2140 */ addiu  $a1, $t1, -0x1
/* 2144 */ slt    $at, $a1, $s1
/* 2148 */ beqz   $at, .L2154
/* 214C */ addiu  $v0, $zero, -0x1
/* 2150 */ or     $s1, $a1, $zero
.L2154:
/* 2154 */ bnel   $s1, $v0, .L217C
/* 2158 */ sll    $t3, $s1, 2
/* 215C */ lw     $t9, GOT_mathRnd($gp)
/* 2160 */ or     $a0, $zero, $zero
/* 2164 */ jalr   $t9
/* 2168 */ nop
/* 216C */ lw     $gp, 0x20($sp)
/* 2170 */ addiu  $a2, $sp, 0x40
/* 2174 */ or     $s1, $v0, $zero
/* 2178 */ sll    $t3, $s1, 2
.L217C:
/* 217C */ addu   $t4, $a2, $t3
/* 2180 */ b      .L218C
/* 2184 */ lw     $v0, 0x0($t4)
.L2188:
/* 2188 */ addiu  $v0, $zero, -0x1
.L218C:
/* 218C */ lw     $ra, 0x24($sp)
/* 2190 */ lw     $s0, 0x18($sp)
/* 2194 */ lw     $s1, 0x1C($sp)
/* 2198 */ jr     $ra
/* 219C */ addiu  $sp, $sp, 0x50

# sets the curve movement up at the track point with the given id
glabel DR_PushCart_startTrackAt
/* 21A0 */ lui    $gp, 0x0
/* 21A4 */ ori    $gp, $gp, 0x0
/* 21A8 */ nop
/* 21AC */ addiu  $sp, $sp, -0x20
/* 21B0 */ sw     $s0, 0x14($sp)
/* 21B4 */ or     $s0, $a0, $zero
/* 21B8 */ sw     $ra, 0x1C($sp)
/* 21BC */ sw     $gp, 0x18($sp)
/* 21C0 */ sw     $a1, 0x24($sp)
/* 21C4 */ bnez   $s0, .L21D4
/* 21C8 */ addiu  $at, $zero, -0x1
/* 21CC */ b      .L2590
/* 21D0 */ addiu  $v0, $zero, 0x1
.L21D4:
/* 21D4 */ beq    $a2, $at, .L2590
/* 21D8 */ addiu  $v0, $zero, 0x1
/* 21DC */ lw     $t6, 0x80($s0)
/* 21E0 */ beqz   $t6, .L2244
/* 21E4 */ nop
/* 21E8 */ lw     $t7, GOT_gDLL_curves($gp)
/* 21EC */ or     $a0, $a2, $zero
/* 21F0 */ lw     $t7, 0x0($t7)
/* 21F4 */ lw     $t8, 0x0($t7)
/* 21F8 */ lw     $t9, 0x1C($t8)  # gDLL_curves[6]
/* 21FC */ jalr   $t9
/* 2200 */ nop
/* 2204 */ lw     $gp, 0x18($sp)
/* 2208 */ sw     $v0, 0xA0($s0)
/* 220C */ or     $a0, $v0, $zero
/* 2210 */ lw     $t0, GOT_gDLL_curves($gp)
/* 2214 */ addiu  $a1, $zero, -0x1
/* 2218 */ lw     $t0, 0x0($t0)
/* 221C */ lw     $t1, 0x0($t0)
/* 2220 */ lw     $t9, 0x54($t1)  # gDLL_curves[20]
/* 2224 */ jalr   $t9
/* 2228 */ nop
/* 222C */ addiu  $at, $zero, -0x1
/* 2230 */ lw     $gp, 0x18($sp)
/* 2234 */ bne    $v0, $at, .L2244
/* 2238 */ or     $a2, $v0, $zero
/* 223C */ b      .L2590
/* 2240 */ addiu  $v0, $zero, 0x1
.L2244:
/* 2244 */ lw     $t2, GOT_gDLL_curves($gp)
/* 2248 */ or     $a0, $a2, $zero
/* 224C */ lw     $t2, 0x0($t2)
/* 2250 */ lw     $t3, 0x0($t2)
/* 2254 */ lw     $t9, 0x1C($t3)  # gDLL_curves[6]
/* 2258 */ jalr   $t9
/* 225C */ nop
/* 2260 */ lw     $gp, 0x18($sp)
/* 2264 */ bnez   $v0, .L2278
/* 2268 */ sw     $v0, 0xA0($s0)
/* 226C */ sw     $zero, 0xA0($s0)
/* 2270 */ b      .L2590
/* 2274 */ addiu  $v0, $zero, 0x1
.L2278:
/* 2278 */ lw     $t4, 0x80($s0)
/* 227C */ beqz   $t4, .L22B0
/* 2280 */ nop
/* 2284 */ lw     $t5, GOT_gDLL_curves($gp)
/* 2288 */ lw     $a0, 0xA0($s0)
/* 228C */ addiu  $a1, $zero, -0x1
/* 2290 */ lw     $t5, 0x0($t5)
/* 2294 */ lw     $t6, 0x0($t5)
/* 2298 */ lw     $t9, 0x60($t6)  # gDLL_curves[23]
/* 229C */ jalr   $t9
/* 22A0 */ nop
/* 22A4 */ lw     $gp, 0x18($sp)
/* 22A8 */ b      .L22D8
/* 22AC */ or     $a0, $v0, $zero
.L22B0:
/* 22B0 */ lw     $t7, GOT_gDLL_curves($gp)
/* 22B4 */ lw     $a0, 0xA0($s0)
/* 22B8 */ addiu  $a1, $zero, -0x1
/* 22BC */ lw     $t7, 0x0($t7)
/* 22C0 */ lw     $t8, 0x0($t7)
/* 22C4 */ lw     $t9, 0x54($t8)  # gDLL_curves[20]
/* 22C8 */ jalr   $t9
/* 22CC */ nop
/* 22D0 */ lw     $gp, 0x18($sp)
/* 22D4 */ or     $a0, $v0, $zero
.L22D8:
/* 22D8 */ addiu  $at, $zero, -0x1
/* 22DC */ bne    $v0, $at, .L22EC
/* 22E0 */ nop
/* 22E4 */ b      .L2590
/* 22E8 */ addiu  $v0, $zero, 0x1
.L22EC:
/* 22EC */ lw     $t0, GOT_gDLL_curves($gp)
/* 22F0 */ lw     $t0, 0x0($t0)
/* 22F4 */ lw     $t1, 0x0($t0)
/* 22F8 */ lw     $t9, 0x1C($t1)  # gDLL_curves[6]
/* 22FC */ jalr   $t9
/* 2300 */ nop
/* 2304 */ lw     $gp, 0x18($sp)
/* 2308 */ bnez   $v0, .L231C
/* 230C */ sw     $v0, 0xA4($s0)
/* 2310 */ sw     $zero, 0xA4($s0)
/* 2314 */ b      .L2590
/* 2318 */ addiu  $v0, $zero, 0x1
.L231C:
/* 231C */ lw     $v0, 0xA0($s0)
/* 2320 */ lw     $t2, 0xA4($s0)
/* 2324 */ lwc1   $f4, 0x8($v0)
/* 2328 */ swc1   $f4, 0xB8($s0)
/* 232C */ lwc1   $f6, 0x8($t2)
/* 2330 */ swc1   $f6, 0xBC($s0)
/* 2334 */ lb     $t3, 0x2C($v0)
/* 2338 */ lw     $t9, GOT_mathSinF($gp)
/* 233C */ sll    $t4, $t3, 24
/* 2340 */ jalr   $t9
/* 2344 */ sra    $a0, $t4, 16
/* 2348 */ lw     $t6, 0xA0($s0)
/* 234C */ lw     $gp, 0x18($sp)
/* 2350 */ lbu    $t7, 0x2E($t6)
/* 2354 */ mtc1   $t7, $f8
/* 2358 */ bgez   $t7, .L2370
/* 235C */ cvt.s.w $f10, $f8
/* 2360 */ lui    $at, 0x4F80
/* 2364 */ mtc1   $at, $f16
/* 2368 */ nop
/* 236C */ add.s  $f10, $f10, $f16
.L2370:
/* 2370 */ mul.s  $f2, $f0, $f10
/* 2374 */ lw     $t8, 0xA4($s0)
/* 2378 */ add.s  $f18, $f2, $f2
/* 237C */ swc1   $f18, 0xC0($s0)
/* 2380 */ lb     $t0, 0x2C($t8)
/* 2384 */ lw     $t9, GOT_mathSinF($gp)
/* 2388 */ sll    $t1, $t0, 24
/* 238C */ jalr   $t9
/* 2390 */ sra    $a0, $t1, 16
/* 2394 */ lw     $v1, 0xA4($s0)
/* 2398 */ lw     $gp, 0x18($sp)
/* 239C */ lui    $at, 0x4F80
/* 23A0 */ lbu    $t2, 0x2E($v1)
/* 23A4 */ mtc1   $t2, $f4
/* 23A8 */ bgez   $t2, .L23BC
/* 23AC */ cvt.s.w $f6, $f4
/* 23B0 */ mtc1   $at, $f8
/* 23B4 */ nop
/* 23B8 */ add.s  $f6, $f6, $f8
.L23BC:
/* 23BC */ mul.s  $f2, $f0, $f6
/* 23C0 */ lw     $v0, 0xA0($s0)
/* 23C4 */ add.s  $f16, $f2, $f2
/* 23C8 */ swc1   $f16, 0xC4($s0)
/* 23CC */ lwc1   $f10, 0xC($v0)
/* 23D0 */ swc1   $f10, 0xD8($s0)
/* 23D4 */ lwc1   $f18, 0xC($v1)
/* 23D8 */ swc1   $f18, 0xDC($s0)
/* 23DC */ lb     $t3, 0x2D($v0)
/* 23E0 */ lw     $t9, GOT_mathSinF($gp)
/* 23E4 */ sll    $t4, $t3, 24
/* 23E8 */ jalr   $t9
/* 23EC */ sra    $a0, $t4, 16
/* 23F0 */ lw     $t6, 0xA0($s0)
/* 23F4 */ lw     $gp, 0x18($sp)
/* 23F8 */ lui    $at, 0x4F80
/* 23FC */ lbu    $t7, 0x2E($t6)
/* 2400 */ mtc1   $t7, $f4
/* 2404 */ bgez   $t7, .L2418
/* 2408 */ cvt.s.w $f8, $f4
/* 240C */ mtc1   $at, $f6
/* 2410 */ nop
/* 2414 */ add.s  $f8, $f8, $f6
.L2418:
/* 2418 */ mul.s  $f2, $f0, $f8
/* 241C */ lw     $t8, 0xA4($s0)
/* 2420 */ add.s  $f16, $f2, $f2
/* 2424 */ swc1   $f16, 0xE0($s0)
/* 2428 */ lb     $t0, 0x2D($t8)
/* 242C */ lw     $t9, GOT_mathSinF($gp)
/* 2430 */ sll    $t1, $t0, 24
/* 2434 */ jalr   $t9
/* 2438 */ sra    $a0, $t1, 16
/* 243C */ lw     $v1, 0xA4($s0)
/* 2440 */ lw     $gp, 0x18($sp)
/* 2444 */ lui    $at, 0x4F80
/* 2448 */ lbu    $t2, 0x2E($v1)
/* 244C */ mtc1   $t2, $f10
/* 2450 */ bgez   $t2, .L2464
/* 2454 */ cvt.s.w $f18, $f10
/* 2458 */ mtc1   $at, $f4
/* 245C */ nop
/* 2460 */ add.s  $f18, $f18, $f4
.L2464:
/* 2464 */ mul.s  $f2, $f0, $f18
/* 2468 */ lw     $v0, 0xA0($s0)
/* 246C */ add.s  $f6, $f2, $f2
/* 2470 */ swc1   $f6, 0xE4($s0)
/* 2474 */ lwc1   $f8, 0x10($v0)
/* 2478 */ swc1   $f8, 0xF8($s0)
/* 247C */ lwc1   $f16, 0x10($v1)
/* 2480 */ swc1   $f16, 0xFC($s0)
/* 2484 */ lb     $t3, 0x2C($v0)
/* 2488 */ lw     $t9, GOT_mathCosF($gp)
/* 248C */ sll    $t4, $t3, 24
/* 2490 */ jalr   $t9
/* 2494 */ sra    $a0, $t4, 16
/* 2498 */ lw     $t6, 0xA0($s0)
/* 249C */ lw     $gp, 0x18($sp)
/* 24A0 */ lui    $at, 0x4F80
/* 24A4 */ lbu    $t7, 0x2E($t6)
/* 24A8 */ mtc1   $t7, $f10
/* 24AC */ bgez   $t7, .L24C0
/* 24B0 */ cvt.s.w $f4, $f10
/* 24B4 */ mtc1   $at, $f18
/* 24B8 */ nop
/* 24BC */ add.s  $f4, $f4, $f18
.L24C0:
/* 24C0 */ mul.s  $f2, $f0, $f4
/* 24C4 */ lw     $t8, 0xA4($s0)
/* 24C8 */ add.s  $f6, $f2, $f2
/* 24CC */ swc1   $f6, 0x100($s0)
/* 24D0 */ lb     $t0, 0x2C($t8)
/* 24D4 */ lw     $t9, GOT_mathCosF($gp)
/* 24D8 */ sll    $t1, $t0, 24
/* 24DC */ jalr   $t9
/* 24E0 */ sra    $a0, $t1, 16
/* 24E4 */ lw     $t2, 0xA4($s0)
/* 24E8 */ lw     $gp, 0x18($sp)
/* 24EC */ lui    $at, 0x4F80
/* 24F0 */ lbu    $t3, 0x2E($t2)
/* 24F4 */ mtc1   $t3, $f8
/* 24F8 */ bgez   $t3, .L250C
/* 24FC */ cvt.s.w $f16, $f8
/* 2500 */ mtc1   $at, $f10
/* 2504 */ nop
/* 2508 */ add.s  $f16, $f16, $f10
.L250C:
/* 250C */ mul.s  $f2, $f0, $f16
/* 2510 */ lw     $t4, GOT_gDLL_curves($gp)
/* 2514 */ or     $a0, $s0, $zero
/* 2518 */ add.s  $f18, $f2, $f2
/* 251C */ swc1   $f18, 0x104($s0)
/* 2520 */ lw     $t4, 0x0($t4)
/* 2524 */ lw     $t5, 0x0($t4)
/* 2528 */ lw     $t9, 0x90($t5)  # gDLL_curves[35]
/* 252C */ jalr   $t9
/* 2530 */ nop
/* 2534 */ beqz   $v0, .L2544
/* 2538 */ lw     $gp, 0x18($sp)
/* 253C */ b      .L2590
/* 2540 */ addiu  $v0, $zero, 0x1
.L2544:
/* 2544 */ lw     $t6, GOT_curveEvalHermite($gp)
/* 2548 */ lw     $t7, GOT_curveCoefHermite($gp)
/* 254C */ addiu  $t8, $s0, 0xA8
/* 2550 */ addiu  $t0, $s0, 0xC8
/* 2554 */ addiu  $t1, $s0, 0xE8
/* 2558 */ addiu  $t2, $zero, 0x8
/* 255C */ sw     $t8, 0x84($s0)
/* 2560 */ sw     $t0, 0x88($s0)
/* 2564 */ sw     $t1, 0x8C($s0)
/* 2568 */ sw     $t2, 0x90($s0)
/* 256C */ sw     $t6, 0x94($s0)
/* 2570 */ sw     $t7, 0x98($s0)
/* 2574 */ lw     $t9, GOT_curveMoveInit($gp)
/* 2578 */ or     $a0, $s0, $zero
/* 257C */ jalr   $t9
/* 2580 */ nop
/* 2584 */ lw     $gp, 0x18($sp)
/* 2588 */ b      .L2590
/* 258C */ or     $v0, $zero, $zero
.L2590:
/* 2590 */ lw     $ra, 0x1C($sp)
/* 2594 */ lw     $s0, 0x14($sp)
/* 2598 */ addiu  $sp, $sp, 0x20
/* 259C */ jr     $ra
/* 25A0 */ nop

# first frame: start point by bit 0x788, or nearest track, 3 above it
glabel DR_PushCart_placeOnTrack
/* 25A4 */ lui    $gp, 0x0
/* 25A8 */ ori    $gp, $gp, 0x0
/* 25AC */ nop
/* 25B0 */ addiu  $sp, $sp, -0x38
/* 25B4 */ sw     $s1, 0x24($sp)
/* 25B8 */ sw     $s0, 0x20($sp)
/* 25BC */ or     $s0, $a1, $zero
/* 25C0 */ or     $s1, $a0, $zero
/* 25C4 */ sw     $ra, 0x2C($sp)
/* 25C8 */ sw     $gp, 0x28($sp)
/* 25CC */ lw     $t9, GOT_bitTableGet($gp)
/* 25D0 */ addiu  $t6, $zero, 0x1
/* 25D4 */ sw     $t6, 0x34($sp)
/* 25D8 */ jalr   $t9
/* 25DC */ addiu  $a0, $zero, 0x788
/* 25E0 */ beqz   $v0, .L261C
/* 25E4 */ lw     $gp, 0x28($sp)
/* 25E8 */ lw     $t9, GOT_text($gp)
/* 25EC */ lui    $a2, 0x3
/* 25F0 */ ori    $a2, $a2, 0x4BD4
/* 25F4 */ addiu  $t9, $t9, %lo(DR_PushCart_startTrackAt)
/* 25F8 */ or     $a0, $s0, $zero
/* 25FC */ jalr   $t9
/* 2600 */ or     $a1, $s1, $zero
/* 2604 */ lbu    $t7, 0x15C($s0)
/* 2608 */ lw     $gp, 0x28($sp)
/* 260C */ andi   $t8, $t7, 0xFFE1
/* 2610 */ ori    $t9, $t8, 0x2
/* 2614 */ b      .L2684
/* 2618 */ sb     $t9, 0x15C($s0)
.L261C:
/* 261C */ lw     $t0, 0x15C($s0)
/* 2620 */ or     $a0, $s0, $zero
/* 2624 */ sll    $t2, $t0, 2
/* 2628 */ bltz   $t2, .L2650
/* 262C */ nop
/* 2630 */ lw     $t9, GOT_text($gp)
/* 2634 */ lui    $a2, 0x3
/* 2638 */ ori    $a2, $a2, 0x3988
/* 263C */ addiu  $t9, $t9, %lo(DR_PushCart_startTrackAt)
/* 2640 */ jalr   $t9
/* 2644 */ or     $a1, $s1, $zero
/* 2648 */ b      .L2684
/* 264C */ lw     $gp, 0x28($sp)
.L2650:
/* 2650 */ lw     $t4, GOT_gDLL_curves($gp)
/* 2654 */ addiu  $t3, $zero, -0x1
/* 2658 */ sw     $t3, 0x10($sp)
/* 265C */ lw     $t4, 0x0($t4)
/* 2660 */ or     $a0, $s0, $zero
/* 2664 */ or     $a1, $s1, $zero
/* 2668 */ lw     $t5, 0x0($t4)
/* 266C */ lui    $a2, 0x4396
/* 2670 */ addiu  $a3, $sp, 0x34
/* 2674 */ lw     $t9, 0x8C($t5)  # gDLL_curves[34]
/* 2678 */ jalr   $t9
/* 267C */ nop
/* 2680 */ lw     $gp, 0x28($sp)
.L2684:
/* 2684 */ lw     $t9, GOT_curveMoveAdvance($gp)
/* 2688 */ lui    $a1, 0x3C23
/* 268C */ ori    $a1, $a1, 0xD70A
/* 2690 */ jalr   $t9
/* 2694 */ or     $a0, $s0, $zero
/* 2698 */ lwc1   $f4, 0x68($s0)
/* 269C */ lw     $gp, 0x28($sp)
/* 26A0 */ lui    $at, 0x4040
/* 26A4 */ swc1   $f4, 0xC($s1)
/* 26A8 */ lwc1   $f6, 0x6C($s0)
/* 26AC */ mtc1   $at, $f16
/* 26B0 */ swc1   $f6, 0x10($s1)
/* 26B4 */ lwc1   $f10, 0x10($s1)
/* 26B8 */ lwc1   $f8, 0x70($s0)
/* 26BC */ add.s  $f18, $f10, $f16
/* 26C0 */ swc1   $f8, 0x14($s1)
/* 26C4 */ swc1   $f18, 0x10($s1)
/* 26C8 */ lw     $ra, 0x2C($sp)
/* 26CC */ lw     $s0, 0x20($sp)
/* 26D0 */ lw     $s1, 0x24($sp)
/* 26D4 */ jr     $ra
/* 26D8 */ addiu  $sp, $sp, 0x38
/* 26DC */ nop

dll_rodata
ro_0:
    .asciz " HELLO I AM THE PUSHCART"
    .balign 4
ro_1C:
    .asciz " Mine Cart Loaded "
    .balign 4
ro_30:
    .asciz "speed %f "
    .balign 4
    .asciz "\n Brake Message %i \n\n"
    .balign 4
    .asciz " Mine Cart At Doors "
    .balign 4
    .asciz " COLLISION"
    .balign 4
    .asciz "Creating  BarrelCnt Is %i "
    .balign 4
    .asciz " TRACK DOORS OPENDED "
    .balign 4
    .asciz "SETTING POSITION TO NODE IDNY \n\n"
    .balign 4
    .asciz " list Branch No %i "
    .balign 4
    .asciz " list Branch %i Max %i Branch No %i "
    .balign 4
ro_10C:
    .word 0xBF333333  # -0.7f
ro_110:
    .word 0x3F333333  # 0.7f
ro_114:
    .word 0x3DCCCCCD  # 0.1f
ro_118:
    .word 0x3E4CCCCD  # 0.2f
ro_11C:
    .word 0x3DCCCCCD  # 0.1f
ro_120:
    .word 0x3DCCCCCD  # 0.1f
ro_124:
    .word 0x3FF33333  # 1.9f
ro_128:
    .word 0x3F4CCCCD  # 0.8f
jtbl_12C:
    .gpword .LE58
    .gpword .L12C0
    .gpword .LE78
    .gpword .LED0
    .gpword .L1044
    .gpword .L1068
    .gpword .L10BC
    .gpword .L12C0
    .gpword .LFB8
    .gpword .L10EC
    .gpword .L1130
    .gpword .L1168
    .gpword .L11A0
    .gpword .L11F4
    .gpword .L123C
    .gpword .L1268
ro_16C:
    .word 0x3F4CCCCD  # 0.8f

dll_data
data_0:
    .word 0x41200000  # 10f
    .word 0x41600000  # 14f
    .word 0x3F800000  # 1f
    .word 0x41200000  # 10f
    .word 0x41600000  # 14f
    .word 0xC1980000  # -19f
    .word 0x41200000  # 10f
    .word 0x41600000  # 14f
    .word 0xC1980000  # -19f
    .word 0xC1000000  # -8f
    .word 0x41600000  # 14f
    .word 0x3F800000  # 1f
    .word 0xC1000000  # -8f
    .word 0x41600000  # 14f
    .word 0xC1980000  # -19f
    .word 0xC1000000  # -8f
    .word 0x41600000  # 14f
    .word 0xC1980000  # -19f
    .word 0x00000000
    .word 0x00000000
