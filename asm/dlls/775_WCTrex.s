# DLL 775 (id 0x8236): WCTrex (objects: WCTrex)
# text 0xA70, rodata 0x30, data 0x20, bss 0x20
.include "dll.inc"

dll_header 7, 1, 1
dll_ctor   WCTrex_ctor
dll_dtor   WCTrex_dtor
dll_export WCTrex_setup  # 0
dll_export WCTrex_control  # 1
dll_export WCTrex_update  # 2
dll_export WCTrex_print  # 3
dll_export WCTrex_free  # 4
dll_export WCTrex_getModelFlags  # 5
dll_export WCTrex_getStateSize  # 6
dll_header_end

dll_got
got_import menuSet, 0x10
got_import D_8008CA24, 0x14
got_import gDLL_curves, 0x18
got_import gDLL_objfsa, 0x1C
got_import objAddObjectType, 0x20
got_import objGetPlayer, 0x24
got_import vec3fDistanceXZ, 0x28
got_import D_8008C958, 0x2C
got_import objBlinkEyes, 0x30
got_import objDrawModel, 0x34
got_import objFreeObjectType, 0x38
got_import mtxfFromTransform, 0x3C
got_import mtxfTransformPoint, 0x40
got_import shadowSetPosition, 0x44
got_import objSetAnim, 0x48
got_import D_8008C960, 0x4C
got_import arctan2f, 0x50
got_import sqrtf, 0x54
got_import objCalcAnimSpeed, 0x58
got_import curveMoveAdvance, 0x5C
got_import mathRnd, 0x60
dll_gp_relocs
    .word WCTrex_fillStateTables
    .word WCTrex_ctor
    .word WCTrex_setup
    .word WCTrex_control
    .word WCTrex_print
    .word WCTrex_free
    .word WCTrex_placeShadow
    .word WCTrex_stateIdle
    .word WCTrex_stateWalkPath
    .word WCTrex_stateFacePlayer
    .word WCTrex_thinkPatrol
    .word WCTrex_thinkWatch
    .word WCTrex_thinkAttack
dll_data_relocs
dll_got_end

dll_text

# called by ctor: 4 body states and 4 behaviour states
glabel WCTrex_fillStateTables
/* 0000 */ lui    $gp, 0x0
/* 0004 */ ori    $gp, $gp, 0x0
/* 0008 */ nop
/* 000C */ lw     $v0, GOT_bss($gp)
/* 0010 */ lw     $v1, GOT_bss($gp)
/* 0014 */ addiu  $v0, $v0, %lo(bss_0)
/* 0018 */ addiu  $v1, $v1, %lo(bss_10)
/* 001C */ lw     $t6, GOT_text($gp)
/* 0020 */ lw     $t7, GOT_text($gp)
/* 0024 */ lw     $t8, GOT_text($gp)
/* 0028 */ lw     $t9, GOT_text($gp)
/* 002C */ lw     $t0, GOT_text($gp)
/* 0030 */ lw     $t1, GOT_text($gp)
/* 0034 */ lw     $t2, GOT_text($gp)
/* 0038 */ lw     $t3, GOT_text($gp)
/* 003C */ addiu  $t6, $t6, %lo(WCTrex_stateStart)
/* 0040 */ addiu  $t7, $t7, %lo(WCTrex_stateIdle)
/* 0044 */ addiu  $t8, $t8, %lo(WCTrex_stateWalkPath)
/* 0048 */ addiu  $t9, $t9, %lo(WCTrex_stateFacePlayer)
/* 004C */ addiu  $t0, $t0, %lo(WCTrex_thinkStart)
/* 0050 */ addiu  $t1, $t1, %lo(WCTrex_thinkPatrol)
/* 0054 */ addiu  $t2, $t2, %lo(WCTrex_thinkWatch)
/* 0058 */ addiu  $t3, $t3, %lo(WCTrex_thinkAttack)
/* 005C */ sw     $t6, 0x0($v0)
/* 0060 */ sw     $t7, 0x4($v0)
/* 0064 */ sw     $t8, 0x8($v0)
/* 0068 */ sw     $t9, 0xC($v0)
/* 006C */ sw     $t0, 0x0($v1)
/* 0070 */ sw     $t1, 0x4($v1)
/* 0074 */ sw     $t2, 0x8($v1)
/* 0078 */ sw     $t3, 0xC($v1)
/* 007C */ jr     $ra
/* 0080 */ nop

glabel WCTrex_ctor
/* 0084 */ lui    $gp, 0x0
/* 0088 */ ori    $gp, $gp, 0x0
/* 008C */ nop
/* 0090 */ addiu  $sp, $sp, -0x20
/* 0094 */ sw     $ra, 0x1C($sp)
/* 0098 */ sw     $gp, 0x18($sp)
/* 009C */ sw     $a0, 0x20($sp)
/* 00A0 */ lw     $t9, GOT_text($gp)
/* 00A4 */ addiu  $t9, $t9, %lo(WCTrex_fillStateTables)
/* 00A8 */ jalr   $t9
/* 00AC */ nop
/* 00B0 */ lw     $gp, 0x18($sp)
/* 00B4 */ lw     $ra, 0x1C($sp)
/* 00B8 */ addiu  $sp, $sp, 0x20
/* 00BC */ jr     $ra
/* 00C0 */ nop

glabel WCTrex_dtor
/* 00C4 */ sw     $a0, 0x0($sp)
/* 00C8 */ jr     $ra
/* 00CC */ nop

# export 0
glabel WCTrex_setup
/* 00D0 */ lui    $gp, 0x0
/* 00D4 */ ori    $gp, $gp, 0x0
/* 00D8 */ nop
/* 00DC */ addiu  $sp, $sp, -0x60
/* 00E0 */ sw     $s1, 0x24($sp)
/* 00E4 */ or     $s1, $a0, $zero
/* 00E8 */ sw     $ra, 0x2C($sp)
/* 00EC */ sw     $gp, 0x28($sp)
/* 00F0 */ sw     $s0, 0x20($sp)
/* 00F4 */ sw     $a1, 0x64($sp)
/* 00F8 */ sw     $a2, 0x68($sp)
/* 00FC */ lw     $t7, GOT_data($gp)
/* 0100 */ lw     $s0, 0xB8($s1)
/* 0104 */ addiu  $t6, $sp, 0x4C
/* 0108 */ addiu  $t7, $t7, %lo(data_0)
/* 010C */ lw     $at, 0x0($t7)
/* 0110 */ lw     $t0, 0x4($t7)
/* 0114 */ lw     $t2, GOT_data($gp)
/* 0118 */ sw     $at, 0x0($t6)
/* 011C */ sw     $t0, 0x4($t6)
/* 0120 */ lw     $t0, 0xC($t7)
/* 0124 */ lw     $at, 0x8($t7)
/* 0128 */ addiu  $t2, $t2, %lo(data_10)
/* 012C */ sw     $t0, 0xC($t6)
/* 0130 */ sw     $at, 0x8($t6)
/* 0134 */ lw     $t5, 0x4($t2)
/* 0138 */ lw     $at, 0x0($t2)
/* 013C */ addiu  $t1, $sp, 0x3C
/* 0140 */ sw     $t5, 0x4($t1)
/* 0144 */ sw     $at, 0x0($t1)
/* 0148 */ lw     $at, 0x8($t2)
/* 014C */ lw     $t5, 0xC($t2)
/* 0150 */ addiu  $t9, $zero, 0x2
/* 0154 */ sw     $at, 0x8($t1)
/* 0158 */ sw     $t5, 0xC($t1)
/* 015C */ sw     $t9, 0x38($sp)
/* 0160 */ lw     $t9, GOT_menuSet($gp)
/* 0164 */ addiu  $a0, $zero, 0x35
/* 0168 */ jalr   $t9
/* 016C */ nop
/* 0170 */ lw     $gp, 0x28($sp)
/* 0174 */ addiu  $a1, $s0, 0x34C
/* 0178 */ addiu  $t8, $zero, 0x8
/* 017C */ lw     $t6, GOT_D_8008CA24($gp)
/* 0180 */ sw     $t8, 0x10($sp)
/* 0184 */ sw     $a1, 0x34($sp)
/* 0188 */ lw     $t6, 0x4($t6)
/* 018C */ or     $a0, $s1, $zero
/* 0190 */ addiu  $a2, $zero, -0x2AAA
/* 0194 */ lw     $t7, 0x0($t6)
/* 0198 */ addiu  $a3, $zero, 0x638D
/* 019C */ lw     $t9, 0xC($t7)
/* 01A0 */ jalr   $t9
/* 01A4 */ nop
/* 01A8 */ lw     $gp, 0x28($sp)
/* 01AC */ lw     $a0, 0x34($sp)
/* 01B0 */ addiu  $a1, $sp, 0x3C
/* 01B4 */ lw     $t0, GOT_D_8008CA24($gp)
/* 01B8 */ addiu  $a2, $sp, 0x4C
/* 01BC */ addiu  $a3, $zero, 0x8
/* 01C0 */ lw     $t0, 0x4($t0)
/* 01C4 */ lw     $t4, 0x0($t0)
/* 01C8 */ lw     $t9, 0x1C($t4)
/* 01CC */ jalr   $t9
/* 01D0 */ nop
/* 01D4 */ lw     $gp, 0x28($sp)
/* 01D8 */ lbu    $t3, 0x7F5($s0)
/* 01DC */ addiu  $t2, $zero, -0x1
/* 01E0 */ lw     $t5, GOT_gDLL_curves($gp)
/* 01E4 */ ori    $t1, $t3, 0x22
/* 01E8 */ sb     $t1, 0x7F5($s0)
/* 01EC */ lw     $t5, 0x0($t5)
/* 01F0 */ sw     $t2, 0x10($sp)
/* 01F4 */ addiu  $a0, $s0, 0x828
/* 01F8 */ lw     $t8, 0x0($t5)
/* 01FC */ or     $a1, $s1, $zero
/* 0200 */ lui    $a2, 0x447A
/* 0204 */ lw     $t9, 0x8C($t8)  # gDLL_curves[34]
/* 0208 */ addiu  $a3, $sp, 0x38
/* 020C */ jalr   $t9
/* 0210 */ nop
/* 0214 */ lw     $gp, 0x28($sp)
/* 0218 */ or     $a0, $s1, $zero
/* 021C */ or     $a1, $s0, $zero
/* 0220 */ lw     $t6, GOT_gDLL_objfsa($gp)
/* 0224 */ addiu  $a2, $zero, 0x4
/* 0228 */ addiu  $a3, $zero, 0x4
/* 022C */ lw     $t6, 0x0($t6)
/* 0230 */ lw     $t7, 0x0($t6)
/* 0234 */ lw     $t9, 0x4($t7)  # gDLL_objfsa[0]
/* 0238 */ jalr   $t9
/* 023C */ nop
/* 0240 */ lw     $gp, 0x28($sp)
/* 0244 */ or     $a0, $s1, $zero
/* 0248 */ addiu  $a1, $zero, 0x4
/* 024C */ lw     $t9, GOT_objAddObjectType($gp)
/* 0250 */ jalr   $t9
/* 0254 */ nop
/* 0258 */ lw     $gp, 0x28($sp)
/* 025C */ lw     $ra, 0x2C($sp)
/* 0260 */ lw     $s0, 0x20($sp)
/* 0264 */ lw     $s1, 0x24($sp)
/* 0268 */ jr     $ra
/* 026C */ addiu  $sp, $sp, 0x60

# export 1
glabel WCTrex_control
/* 0270 */ lui    $gp, 0x0
/* 0274 */ ori    $gp, $gp, 0x0
/* 0278 */ nop
/* 027C */ addiu  $sp, $sp, -0x30
/* 0280 */ sw     $s1, 0x24($sp)
/* 0284 */ or     $s1, $a0, $zero
/* 0288 */ sw     $ra, 0x2C($sp)
/* 028C */ sw     $gp, 0x28($sp)
/* 0290 */ sw     $s0, 0x20($sp)
/* 0294 */ lw     $t9, GOT_objGetPlayer($gp)
/* 0298 */ lw     $s0, 0xB8($s1)
/* 029C */ jalr   $t9
/* 02A0 */ nop
/* 02A4 */ lw     $gp, 0x28($sp)
/* 02A8 */ addiu  $a0, $s1, 0x18
/* 02AC */ addiu  $a1, $v0, 0x18
/* 02B0 */ lw     $t9, GOT_vec3fDistanceXZ($gp)
/* 02B4 */ jalr   $t9
/* 02B8 */ nop
/* 02BC */ lw     $gp, 0x28($sp)
/* 02C0 */ lw     $t6, 0x0($s0)
/* 02C4 */ lui    $at, 0x200
/* 02C8 */ lw     $t0, GOT_gDLL_objfsa($gp)
/* 02CC */ lw     $t8, GOT_bss($gp)
/* 02D0 */ lw     $t9, GOT_bss($gp)
/* 02D4 */ or     $t7, $t6, $at
/* 02D8 */ swc1   $f0, 0x930($s0)
/* 02DC */ sw     $t7, 0x0($s0)
/* 02E0 */ lw     $t0, 0x0($t0)
/* 02E4 */ lw     $at, GOT_D_8008C958($gp)
/* 02E8 */ addiu  $t8, $t8, %lo(bss_0)
/* 02EC */ addiu  $t9, $t9, %lo(bss_10)
/* 02F0 */ sw     $t9, 0x14($sp)
/* 02F4 */ sw     $t8, 0x10($sp)
/* 02F8 */ lw     $t1, 0x0($t0)
/* 02FC */ lwc1   $f2, 0x0($at)
/* 0300 */ or     $a0, $s1, $zero
/* 0304 */ lw     $t9, 0x8($t1)  # gDLL_objfsa[1]
/* 0308 */ mfc1   $a2, $f2
/* 030C */ mfc1   $a3, $f2
/* 0310 */ jalr   $t9
/* 0314 */ or     $a1, $s0, $zero
/* 0318 */ lbu    $t2, 0x938($s0)
/* 031C */ lw     $gp, 0x28($sp)
/* 0320 */ andi   $t3, $t2, 0x1
/* 0324 */ beql   $t3, $zero, .L340
/* 0328 */ lbu    $t6, 0x7F5($s0)
/* 032C */ lbu    $t4, 0x7F5($s0)
/* 0330 */ andi   $t5, $t4, 0xFFFE
/* 0334 */ b      .L348
/* 0338 */ sb     $t5, 0x7F5($s0)
/* 033C */ lbu    $t6, 0x7F5($s0)
.L340:
/* 0340 */ ori    $t7, $t6, 0x1
/* 0344 */ sb     $t7, 0x7F5($s0)
.L348:
/* 0348 */ lw     $t8, GOT_D_8008CA24($gp)
/* 034C */ or     $a0, $s1, $zero
/* 0350 */ addiu  $a1, $s0, 0x34C
/* 0354 */ lw     $t8, 0x4($t8)
/* 0358 */ lw     $t0, 0x0($t8)
/* 035C */ lw     $t9, 0x4($t0)
/* 0360 */ jalr   $t9
/* 0364 */ nop
/* 0368 */ lw     $gp, 0x28($sp)
/* 036C */ or     $a0, $s1, $zero
/* 0370 */ addiu  $a1, $s0, 0x804
/* 0374 */ lw     $t9, GOT_objBlinkEyes($gp)
/* 0378 */ jalr   $t9
/* 037C */ nop
/* 0380 */ lw     $gp, 0x28($sp)
/* 0384 */ or     $a0, $s1, $zero
/* 0388 */ lw     $t9, GOT_text($gp)
/* 038C */ addiu  $t9, $t9, %lo(WCTrex_placeShadow)
/* 0390 */ jalr   $t9
/* 0394 */ nop
/* 0398 */ lw     $gp, 0x28($sp)
/* 039C */ lw     $ra, 0x2C($sp)
/* 03A0 */ lw     $s0, 0x20($sp)
/* 03A4 */ lw     $s1, 0x24($sp)
/* 03A8 */ jr     $ra
/* 03AC */ addiu  $sp, $sp, 0x30

# export 2
glabel WCTrex_update
/* 03B0 */ sw     $a0, 0x0($sp)
/* 03B4 */ jr     $ra
/* 03B8 */ nop

# export 3
glabel WCTrex_print
/* 03BC */ lui    $gp, 0x0
/* 03C0 */ ori    $gp, $gp, 0x0
/* 03C4 */ nop
/* 03C8 */ addiu  $sp, $sp, -0x30
/* 03CC */ sw     $ra, 0x24($sp)
/* 03D0 */ sw     $gp, 0x20($sp)
/* 03D4 */ lb     $t6, 0x47($sp)
/* 03D8 */ lw     $v0, 0xB8($a0)
/* 03DC */ lw     $t7, 0x40($sp)
/* 03E0 */ beqz   $t6, .L434
/* 03E4 */ lui    $at, 0x3F80
/* 03E8 */ lw     $t9, GOT_objDrawModel($gp)
/* 03EC */ mtc1   $at, $f4
/* 03F0 */ sw     $t7, 0x10($sp)
/* 03F4 */ sw     $v0, 0x2C($sp)
/* 03F8 */ sw     $a0, 0x30($sp)
/* 03FC */ jalr   $t9
/* 0400 */ swc1   $f4, 0x14($sp)
/* 0404 */ lw     $gp, 0x20($sp)
/* 0408 */ lw     $v0, 0x2C($sp)
/* 040C */ lw     $a0, 0x30($sp)
/* 0410 */ lw     $t8, GOT_D_8008CA24($gp)
/* 0414 */ or     $a2, $zero, $zero
/* 0418 */ addiu  $a1, $v0, 0x34C
/* 041C */ lw     $t8, 0x4($t8)
/* 0420 */ lw     $t9, 0x0($t8)
/* 0424 */ lw     $t9, 0x10($t9)
/* 0428 */ jalr   $t9
/* 042C */ nop
/* 0430 */ lw     $gp, 0x20($sp)
.L434:
/* 0434 */ lw     $ra, 0x24($sp)
/* 0438 */ addiu  $sp, $sp, 0x30
/* 043C */ jr     $ra
/* 0440 */ nop

# export 4
glabel WCTrex_free
/* 0444 */ lui    $gp, 0x0
/* 0448 */ ori    $gp, $gp, 0x0
/* 044C */ nop
/* 0450 */ addiu  $sp, $sp, -0x20
/* 0454 */ sw     $ra, 0x1C($sp)
/* 0458 */ sw     $gp, 0x18($sp)
/* 045C */ sw     $a1, 0x24($sp)
/* 0460 */ lw     $t9, GOT_objFreeObjectType($gp)
/* 0464 */ addiu  $a1, $zero, 0x4
/* 0468 */ jalr   $t9
/* 046C */ nop
/* 0470 */ lw     $gp, 0x18($sp)
/* 0474 */ lw     $ra, 0x1C($sp)
/* 0478 */ addiu  $sp, $sp, 0x20
/* 047C */ jr     $ra
/* 0480 */ nop

# export 5
glabel WCTrex_getModelFlags
/* 0484 */ sw     $a0, 0x0($sp)
/* 0488 */ or     $v0, $zero, $zero
/* 048C */ jr     $ra
/* 0490 */ nop

# export 6
glabel WCTrex_getStateSize
/* 0494 */ sw     $a0, 0x0($sp)
/* 0498 */ sw     $a1, 0x4($sp)
/* 049C */ addiu  $v0, $zero, 0x93C
/* 04A0 */ jr     $ra
/* 04A4 */ nop

# shadow at its own place
glabel WCTrex_placeShadow
/* 04A8 */ lui    $gp, 0x0
/* 04AC */ ori    $gp, $gp, 0x0
/* 04B0 */ nop
/* 04B4 */ addiu  $sp, $sp, -0x98
/* 04B8 */ sw     $s0, 0x24($sp)
/* 04BC */ or     $s0, $a0, $zero
/* 04C0 */ sw     $ra, 0x2C($sp)
/* 04C4 */ sw     $gp, 0x28($sp)
/* 04C8 */ lwc1   $f4, 0xC($s0)
/* 04CC */ lw     $t9, GOT_mtxfFromTransform($gp)
/* 04D0 */ lui    $at, 0x3F80
/* 04D4 */ swc1   $f4, 0x8C($sp)
/* 04D8 */ lwc1   $f6, 0x10($s0)
/* 04DC */ mtc1   $at, $f10
/* 04E0 */ addiu  $a0, $sp, 0x40
/* 04E4 */ swc1   $f6, 0x90($sp)
/* 04E8 */ lwc1   $f8, 0x14($s0)
/* 04EC */ addiu  $a1, $sp, 0x80
/* 04F0 */ swc1   $f8, 0x94($sp)
/* 04F4 */ lh     $t6, 0x0($s0)
/* 04F8 */ sh     $t6, 0x80($sp)
/* 04FC */ lh     $t7, 0x2($s0)
/* 0500 */ sh     $t7, 0x82($sp)
/* 0504 */ lh     $t8, 0x4($s0)
/* 0508 */ swc1   $f10, 0x88($sp)
/* 050C */ jalr   $t9
/* 0510 */ sh     $t8, 0x84($sp)
/* 0514 */ lw     $gp, 0x28($sp)
/* 0518 */ mtc1   $zero, $f0
/* 051C */ addiu  $t9, $sp, 0x3C
/* 0520 */ sw     $t9, 0x10($sp)
/* 0524 */ lw     $t9, GOT_mtxfTransformPoint($gp)
/* 0528 */ addiu  $t0, $sp, 0x38
/* 052C */ addiu  $t1, $sp, 0x34
/* 0530 */ mfc1   $a1, $f0
/* 0534 */ mfc1   $a2, $f0
/* 0538 */ mfc1   $a3, $f0
/* 053C */ sw     $t1, 0x18($sp)
/* 0540 */ sw     $t0, 0x14($sp)
/* 0544 */ jalr   $t9
/* 0548 */ addiu  $a0, $sp, 0x40
/* 054C */ lw     $gp, 0x28($sp)
/* 0550 */ or     $a0, $s0, $zero
/* 0554 */ lw     $a1, 0x3C($sp)
/* 0558 */ lw     $t9, GOT_shadowSetPosition($gp)
/* 055C */ lw     $a2, 0x38($sp)
/* 0560 */ lw     $a3, 0x34($sp)
/* 0564 */ jalr   $t9
/* 0568 */ nop
/* 056C */ lw     $gp, 0x28($sp)
/* 0570 */ lw     $ra, 0x2C($sp)
/* 0574 */ lw     $s0, 0x24($sp)
/* 0578 */ addiu  $sp, $sp, 0x98
/* 057C */ jr     $ra
/* 0580 */ nop

# body state 0: goes to state 1
glabel WCTrex_stateStart
/* 0584 */ sw     $a0, 0x0($sp)
/* 0588 */ sw     $a1, 0x4($sp)
/* 058C */ sw     $a2, 0x8($sp)
/* 0590 */ addiu  $v0, $zero, 0x2
/* 0594 */ jr     $ra
/* 0598 */ nop

# body state 1: standing animation
glabel WCTrex_stateIdle
/* 059C */ lui    $gp, 0x0
/* 05A0 */ ori    $gp, $gp, 0x0
/* 05A4 */ nop
/* 05A8 */ addiu  $sp, $sp, -0x20
/* 05AC */ sw     $ra, 0x1C($sp)
/* 05B0 */ sw     $gp, 0x18($sp)
/* 05B4 */ sw     $a1, 0x24($sp)
/* 05B8 */ sw     $a2, 0x28($sp)
/* 05BC */ lw     $t6, 0x24($sp)
/* 05C0 */ lb     $t7, 0x272($t6)
/* 05C4 */ beql   $t7, $zero, .L5F8
/* 05C8 */ or     $v0, $zero, $zero
/* 05CC */ lw     $t9, GOT_objSetAnim($gp)
/* 05D0 */ or     $a1, $zero, $zero
/* 05D4 */ addiu  $a2, $zero, 0x0
/* 05D8 */ jalr   $t9
/* 05DC */ or     $a3, $zero, $zero
/* 05E0 */ lw     $gp, 0x18($sp)
/* 05E4 */ lw     $t8, 0x24($sp)
/* 05E8 */ lw     $at, GOT_ro($gp)
/* 05EC */ lwc1   $f4, %lo(ro_20)($at)
/* 05F0 */ swc1   $f4, 0x298($t8)
/* 05F4 */ or     $v0, $zero, $zero
.L5F8:
/* 05F8 */ lw     $ra, 0x1C($sp)
/* 05FC */ addiu  $sp, $sp, 0x20
/* 0600 */ jr     $ra
/* 0604 */ nop

# body state 2: follows its curve, animation by speed
glabel WCTrex_stateWalkPath
/* 0608 */ lui    $gp, 0x0
/* 060C */ ori    $gp, $gp, 0x0
/* 0610 */ nop
/* 0614 */ addiu  $sp, $sp, -0x28
/* 0618 */ sw     $s0, 0x14($sp)
/* 061C */ or     $s0, $a0, $zero
/* 0620 */ sw     $ra, 0x1C($sp)
/* 0624 */ sw     $gp, 0x18($sp)
/* 0628 */ sw     $a1, 0x2C($sp)
/* 062C */ sw     $a2, 0x30($sp)
/* 0630 */ lw     $t6, 0x2C($sp)
/* 0634 */ lw     $v1, 0xB8($s0)
/* 0638 */ or     $a0, $s0, $zero
/* 063C */ lb     $t7, 0x272($t6)
/* 0640 */ addiu  $a1, $zero, 0x1
/* 0644 */ beql   $t7, $zero, .L66C
/* 0648 */ addiu  $v0, $v1, 0x828
/* 064C */ lw     $t9, GOT_objSetAnim($gp)
/* 0650 */ addiu  $a2, $zero, 0x0
/* 0654 */ or     $a3, $zero, $zero
/* 0658 */ jalr   $t9
/* 065C */ sw     $v1, 0x24($sp)
/* 0660 */ lw     $gp, 0x18($sp)
/* 0664 */ lw     $v1, 0x24($sp)
/* 0668 */ addiu  $v0, $v1, 0x828
.L66C:
/* 066C */ lwc1   $f4, 0x68($v0)
/* 0670 */ lwc1   $f6, 0xC($s0)
/* 0674 */ lw     $a0, GOT_D_8008C960($gp)
/* 0678 */ sub.s  $f8, $f4, $f6
/* 067C */ lwc1   $f10, 0x0($a0)
/* 0680 */ lwc1   $f4, 0x14($s0)
/* 0684 */ mul.s  $f16, $f8, $f10
/* 0688 */ swc1   $f16, 0x24($s0)
/* 068C */ lwc1   $f18, 0x70($v0)
/* 0690 */ lwc1   $f8, 0x0($a0)
/* 0694 */ sub.s  $f6, $f18, $f4
/* 0698 */ mul.s  $f10, $f6, $f8
/* 069C */ swc1   $f10, 0x2C($s0)
/* 06A0 */ lwc1   $f16, 0x68($v0)
/* 06A4 */ swc1   $f16, 0xC($s0)
/* 06A8 */ lwc1   $f18, 0x70($v0)
/* 06AC */ swc1   $f18, 0x14($s0)
/* 06B0 */ lw     $t9, GOT_arctan2f($gp)
/* 06B4 */ lwc1   $f14, 0x7C($v0)
/* 06B8 */ lwc1   $f12, 0x74($v0)
/* 06BC */ neg.s  $f14, $f14
/* 06C0 */ jalr   $t9
/* 06C4 */ neg.s  $f12, $f12
/* 06C8 */ lwc1   $f0, 0x24($s0)
/* 06CC */ lwc1   $f2, 0x2C($s0)
/* 06D0 */ lw     $gp, 0x18($sp)
/* 06D4 */ mul.s  $f4, $f0, $f0
/* 06D8 */ sh     $v0, 0x0($s0)
/* 06DC */ lw     $t9, GOT_sqrtf($gp)
/* 06E0 */ mul.s  $f6, $f2, $f2
/* 06E4 */ jalr   $t9
/* 06E8 */ add.s  $f12, $f4, $f6
/* 06EC */ lw     $gp, 0x18($sp)
/* 06F0 */ lw     $a2, 0x2C($sp)
/* 06F4 */ mfc1   $a1, $f0
/* 06F8 */ lw     $t9, GOT_objCalcAnimSpeed($gp)
/* 06FC */ or     $a0, $s0, $zero
/* 0700 */ addiu  $a2, $a2, 0x298
/* 0704 */ jalr   $t9
/* 0708 */ nop
/* 070C */ lw     $gp, 0x18($sp)
/* 0710 */ or     $v0, $zero, $zero
/* 0714 */ lw     $ra, 0x1C($sp)
/* 0718 */ lw     $s0, 0x14($sp)
/* 071C */ addiu  $sp, $sp, 0x28
/* 0720 */ jr     $ra
/* 0724 */ nop

# body state 3: computes the angle to the player, result is not used
glabel WCTrex_stateFacePlayer
/* 0728 */ lui    $gp, 0x0
/* 072C */ ori    $gp, $gp, 0x0
/* 0730 */ nop
/* 0734 */ addiu  $sp, $sp, -0x20
/* 0738 */ sw     $ra, 0x1C($sp)
/* 073C */ sw     $gp, 0x18($sp)
/* 0740 */ sw     $a0, 0x20($sp)
/* 0744 */ sw     $a1, 0x24($sp)
/* 0748 */ sw     $a2, 0x28($sp)
/* 074C */ lw     $t9, GOT_objGetPlayer($gp)
/* 0750 */ jalr   $t9
/* 0754 */ nop
/* 0758 */ lw     $a0, 0x24($sp)
/* 075C */ or     $v1, $v0, $zero
/* 0760 */ lw     $gp, 0x18($sp)
/* 0764 */ lb     $t6, 0x272($a0)
/* 0768 */ lw     $v0, 0x20($sp)
/* 076C */ beql   $t6, $zero, .L7D8
/* 0770 */ or     $v0, $zero, $zero
/* 0774 */ lw     $at, GOT_ro($gp)
/* 0778 */ lwc1   $f4, %lo(ro_24)($at)
/* 077C */ swc1   $f4, 0x298($a0)
/* 0780 */ lw     $t9, GOT_arctan2f($gp)
/* 0784 */ lwc1   $f8, 0xC($v1)
/* 0788 */ lwc1   $f6, 0xC($v0)
/* 078C */ lwc1   $f16, 0x14($v1)
/* 0790 */ lwc1   $f10, 0x14($v0)
/* 0794 */ sub.s  $f12, $f6, $f8
/* 0798 */ jalr   $t9
/* 079C */ sub.s  $f14, $f10, $f16
/* 07A0 */ lw     $t7, 0x20($sp)
/* 07A4 */ ori    $at, $zero, 0x8001
/* 07A8 */ lw     $gp, 0x18($sp)
/* 07AC */ lh     $t8, 0x0($t7)
/* 07B0 */ andi   $t9, $t8, 0xFFFF
/* 07B4 */ subu   $v1, $v0, $t9
/* 07B8 */ slt    $at, $v1, $at
/* 07BC */ bnez   $at, .L7CC
/* 07C0 */ lui    $at, 0xFFFF
/* 07C4 */ ori    $at, $at, 0x1
/* 07C8 */ addu   $v1, $v1, $at
.L7CC:
/* 07CC */ slti   $at, $v1, -0x8000
/* 07D0 */ beqz   $at, .L7D4
.L7D4:
/* 07D4 */ or     $v0, $zero, $zero
.L7D8:
/* 07D8 */ lw     $ra, 0x1C($sp)
/* 07DC */ addiu  $sp, $sp, 0x20
/* 07E0 */ jr     $ra
/* 07E4 */ nop

# behaviour 0: goes to behaviour 1
glabel WCTrex_thinkStart
/* 07E8 */ sw     $a0, 0x0($sp)
/* 07EC */ sw     $a1, 0x4($sp)
/* 07F0 */ sw     $a2, 0x8($sp)
/* 07F4 */ addiu  $v0, $zero, 0x2
/* 07F8 */ jr     $ra
/* 07FC */ nop

# behaviour 1: moves along the path until the player is nearer than 200
glabel WCTrex_thinkPatrol
/* 0800 */ lui    $gp, 0x0
/* 0804 */ ori    $gp, $gp, 0x0
/* 0808 */ nop
/* 080C */ addiu  $sp, $sp, -0x30
/* 0810 */ sw     $ra, 0x1C($sp)
/* 0814 */ sw     $gp, 0x18($sp)
/* 0818 */ sw     $s0, 0x14($sp)
/* 081C */ sw     $a2, 0x38($sp)
/* 0820 */ lb     $t6, 0x273($a1)
/* 0824 */ lw     $s0, 0xB8($a0)
/* 0828 */ beqz   $t6, .L85C
/* 082C */ nop
/* 0830 */ lbu    $t7, 0x938($s0)
/* 0834 */ lw     $t9, GOT_gDLL_objfsa($gp)
/* 0838 */ addiu  $a2, $zero, 0x2
/* 083C */ andi   $t8, $t7, 0xFFFE
/* 0840 */ sb     $t8, 0x938($s0)
/* 0844 */ lw     $t9, 0x0($t9)
/* 0848 */ lw     $t0, 0x0($t9)
/* 084C */ lw     $t9, 0x14($t0)  # gDLL_objfsa[4]
/* 0850 */ jalr   $t9
/* 0854 */ nop
/* 0858 */ lw     $gp, 0x18($sp)
.L85C:
/* 085C */ lw     $t9, GOT_curveMoveAdvance($gp)
/* 0860 */ addiu  $a0, $s0, 0x828
/* 0864 */ sw     $a0, 0x24($sp)
/* 0868 */ jalr   $t9
/* 086C */ lui    $a1, 0x3F00
/* 0870 */ lw     $gp, 0x18($sp)
/* 0874 */ bnez   $v0, .L888
/* 0878 */ lw     $a0, 0x24($sp)
/* 087C */ lw     $t1, 0x10($a0)
/* 0880 */ beql   $t1, $zero, .L8A8
/* 0884 */ lui    $at, 0x4348
.L888:
/* 0888 */ lw     $t2, GOT_gDLL_curves($gp)
/* 088C */ lw     $t2, 0x0($t2)
/* 0890 */ lw     $t3, 0x0($t2)
/* 0894 */ lw     $t9, 0x90($t3)  # gDLL_curves[35]
/* 0898 */ jalr   $t9
/* 089C */ nop
/* 08A0 */ lw     $gp, 0x18($sp)
/* 08A4 */ lui    $at, 0x4348
.L8A8:
/* 08A8 */ mtc1   $at, $f6
/* 08AC */ lwc1   $f4, 0x930($s0)
/* 08B0 */ lw     $ra, 0x1C($sp)
/* 08B4 */ or     $v0, $zero, $zero
/* 08B8 */ c.lt.s $f4, $f6
/* 08BC */ nop
/* 08C0 */ bc1f   .L8D0
/* 08C4 */ nop
/* 08C8 */ b      .L8D0
/* 08CC */ addiu  $v0, $zero, 0x3
.L8D0:
/* 08D0 */ lw     $s0, 0x14($sp)
/* 08D4 */ jr     $ra
/* 08D8 */ addiu  $sp, $sp, 0x30

# behaviour 2: stands; back to patrol beyond 220, attack (3) under 100
glabel WCTrex_thinkWatch
/* 08DC */ lui    $gp, 0x0
/* 08E0 */ ori    $gp, $gp, 0x0
/* 08E4 */ nop
/* 08E8 */ addiu  $sp, $sp, -0x28
/* 08EC */ sw     $ra, 0x1C($sp)
/* 08F0 */ sw     $gp, 0x18($sp)
/* 08F4 */ sw     $a2, 0x30($sp)
/* 08F8 */ lb     $t6, 0x273($a1)
/* 08FC */ lw     $v1, 0xB8($a0)
/* 0900 */ beqz   $t6, .L93C
/* 0904 */ nop
/* 0908 */ lbu    $t7, 0x938($v1)
/* 090C */ lw     $t9, GOT_gDLL_objfsa($gp)
/* 0910 */ addiu  $a2, $zero, 0x1
/* 0914 */ ori    $t8, $t7, 0x1
/* 0918 */ sb     $t8, 0x938($v1)
/* 091C */ lw     $t9, 0x0($t9)
/* 0920 */ sw     $v1, 0x24($sp)
/* 0924 */ lw     $t0, 0x0($t9)
/* 0928 */ lw     $t9, 0x14($t0)  # gDLL_objfsa[4]
/* 092C */ jalr   $t9
/* 0930 */ nop
/* 0934 */ lw     $gp, 0x18($sp)
/* 0938 */ lw     $v1, 0x24($sp)
.L93C:
/* 093C */ lw     $at, GOT_D_8008C958($gp)
/* 0940 */ lwc1   $f0, 0x930($v1)
/* 0944 */ lwc1   $f4, 0x934($v1)
/* 0948 */ lwc1   $f6, 0x0($at)
/* 094C */ lui    $at, 0x435C
/* 0950 */ mtc1   $at, $f10
/* 0954 */ sub.s  $f8, $f4, $f6
/* 0958 */ lui    $at, 0x42C8
/* 095C */ c.lt.s $f10, $f0
/* 0960 */ swc1   $f8, 0x934($v1)
/* 0964 */ bc1fl  .L978
/* 0968 */ mtc1   $at, $f16
/* 096C */ b      .L9D4
/* 0970 */ addiu  $v0, $zero, 0x2
/* 0974 */ mtc1   $at, $f16
.L978:
/* 0978 */ or     $v0, $zero, $zero
/* 097C */ c.lt.s $f0, $f16
/* 0980 */ nop
/* 0984 */ bc1f   .L9D4
/* 0988 */ nop
/* 098C */ mtc1   $zero, $f18
/* 0990 */ lwc1   $f4, 0x934($v1)
/* 0994 */ c.le.s $f4, $f18
/* 0998 */ nop
/* 099C */ bc1f   .L9D4
/* 09A0 */ nop
/* 09A4 */ lw     $t9, GOT_mathRnd($gp)
/* 09A8 */ addiu  $a0, $zero, 0x78
/* 09AC */ addiu  $a1, $zero, 0xFA
/* 09B0 */ jalr   $t9
/* 09B4 */ sw     $v1, 0x24($sp)
/* 09B8 */ mtc1   $v0, $f6
/* 09BC */ lw     $v1, 0x24($sp)
/* 09C0 */ lw     $gp, 0x18($sp)
/* 09C4 */ cvt.s.w $f8, $f6
/* 09C8 */ addiu  $v0, $zero, 0x4
/* 09CC */ b      .L9D4
/* 09D0 */ swc1   $f8, 0x934($v1)
.L9D4:
/* 09D4 */ lw     $ra, 0x1C($sp)
/* 09D8 */ addiu  $sp, $sp, 0x28
/* 09DC */ jr     $ra
/* 09E0 */ nop

# behaviour 3: body state 3 until its animation is over
glabel WCTrex_thinkAttack
/* 09E4 */ lui    $gp, 0x0
/* 09E8 */ ori    $gp, $gp, 0x0
/* 09EC */ nop
/* 09F0 */ addiu  $sp, $sp, -0x20
/* 09F4 */ sw     $ra, 0x1C($sp)
/* 09F8 */ sw     $gp, 0x18($sp)
/* 09FC */ sw     $a2, 0x28($sp)
/* 0A00 */ lb     $t6, 0x273($a1)
/* 0A04 */ lw     $v0, 0xB8($a0)
/* 0A08 */ beql   $t6, $zero, .LA44
/* 0A0C */ lb     $t1, 0x33A($a1)
/* 0A10 */ lbu    $t7, 0x938($v0)
/* 0A14 */ lw     $t9, GOT_gDLL_objfsa($gp)
/* 0A18 */ addiu  $a2, $zero, 0x3
/* 0A1C */ andi   $t8, $t7, 0xFFFE
/* 0A20 */ sb     $t8, 0x938($v0)
/* 0A24 */ lw     $t9, 0x0($t9)
/* 0A28 */ lw     $t0, 0x0($t9)
/* 0A2C */ lw     $t9, 0x14($t0)  # gDLL_objfsa[4]
/* 0A30 */ jalr   $t9
/* 0A34 */ nop
/* 0A38 */ b      .LA54
/* 0A3C */ lw     $gp, 0x18($sp)
/* 0A40 */ lb     $t1, 0x33A($a1)
.LA44:
/* 0A44 */ beql   $t1, $zero, .LA58
/* 0A48 */ or     $v0, $zero, $zero
/* 0A4C */ b      .LA58
/* 0A50 */ addiu  $v0, $zero, 0x3
.LA54:
/* 0A54 */ or     $v0, $zero, $zero
.LA58:
/* 0A58 */ lw     $ra, 0x1C($sp)
/* 0A5C */ addiu  $sp, $sp, 0x20
/* 0A60 */ jr     $ra
/* 0A64 */ nop
/* 0A68 */ nop
/* 0A6C */ nop

dll_rodata
ro_0:
    .asciz "ERROR: end of curve reached\n"
    .balign 4
ro_20:
    .word 0x3BA3D70A  # 0.005f
ro_24:
    .word 0x3C449BA6  # 0.012f
    .word 0x00000000
    .word 0x00000000

dll_data
data_0:
    .word 0x00050005
    .word 0x000A000A
    .word 0x000A000A
    .word 0x000A000A
data_10:
    .word 0x0005000A
    .word 0x00140014
    .word 0x00140014
    .word 0x00140014

dll_bss
bss_0: .space 0x10
bss_10: .space 0x10
