# DLL 234 (id 0x8019): ScorpionRobot (objects: ScorpionRobot)
# text 0x1D20, rodata 0x40, data 0x30, bss 0x30
.include "dll.inc"

dll_header 8, 1, 1
dll_ctor   ScorpionRobot_ctor
dll_dtor   ScorpionRobot_dtor
dll_export ScorpionRobot_setup  # 0
dll_export ScorpionRobot_control  # 1
dll_export ScorpionRobot_update  # 2
dll_export ScorpionRobot_print  # 3
dll_export ScorpionRobot_free  # 4
dll_export ScorpionRobot_getModelFlags  # 5
dll_export ScorpionRobot_getStateSize  # 6
dll_export ScorpionRobot_getSpinAngle  # 7
dll_header_end

dll_got
got_import gDLL_baddiecontrol, 0x10
got_import bzero, 0x14
got_import objSetAnim, 0x18
got_import objHitsOff, 0x1C
got_import objGetPlayer, 0x20
got_import gDLL_animseq, 0x24
got_import D_8008C958, 0x28
got_import objAdvanceAnim, 0x2C
got_import D_8008C950, 0x30
got_import objHitsOn, 0x34
got_import sqrtf, 0x38
got_import gDLL_partfx, 0x3C
got_import mathRnd, 0x40
got_import gDLL_amsfx, 0x44
got_import gDLL_objfsa, 0x48
got_import objDrawModel, 0x4C
got_import objFreeObjectType, 0x50
got_import objFreeObject, 0x54
got_import gDLL_curves, 0x58
got_import curveMoveAdvance, 0x5C
got_import arctan2Table, 0x60
got_import objSetAttack, 0x64
got_import hitAddExtraObject, 0x68
got_import objMove, 0x6C
got_import arctan2f, 0x70
got_import angleDiff, 0x74
got_import bitTableSet, 0x78
got_import objSendMessageToAll, 0x7C
dll_gp_relocs
    .word ScorpionRobot_initStates
    .word ScorpionRobot_ctor
    .word ScorpionRobot_setup
    .word ScorpionRobot_control
    .word ScorpionRobot_print
    .word ScorpionRobot_free
    .word ScorpionRobot_spinUp
    .word ScorpionRobot_spinDown
    .word ScorpionRobot_moveStatePatrol
    .word ScorpionRobot_moveStateWait
    .word ScorpionRobot_moveStateOpen
    .word ScorpionRobot_moveStateFight
    .word ScorpionRobot_moveStateClose
    .word ScorpionRobot_moveStateHurt
    .word ScorpionRobot_moveStateDie
    .word ScorpionRobot_moveStateDead
dll_data_relocs
dll_got_end

dll_text

# fills the tables of 8 move states and 1 logic state
glabel ScorpionRobot_initStates
/* 0000 */ lui    $gp, 0x0
/* 0004 */ ori    $gp, $gp, 0x0
/* 0008 */ nop
/* 000C */ lw     $v0, GOT_bss($gp)
/* 0010 */ addiu  $v0, $v0, %lo(bss_0)
/* 0014 */ lw     $t6, GOT_text($gp)
/* 0018 */ lw     $t7, GOT_text($gp)
/* 001C */ lw     $t8, GOT_text($gp)
/* 0020 */ lw     $t9, GOT_text($gp)
/* 0024 */ lw     $t0, GOT_text($gp)
/* 0028 */ lw     $t1, GOT_text($gp)
/* 002C */ lw     $t2, GOT_text($gp)
/* 0030 */ lw     $t3, GOT_text($gp)
/* 0034 */ lw     $t4, GOT_text($gp)
/* 0038 */ lw     $at, GOT_bss($gp)
/* 003C */ addiu  $t6, $t6, %lo(ScorpionRobot_moveStatePatrol)
/* 0040 */ addiu  $t7, $t7, %lo(ScorpionRobot_moveStateWait)
/* 0044 */ addiu  $t8, $t8, %lo(ScorpionRobot_moveStateOpen)
/* 0048 */ addiu  $t9, $t9, %lo(ScorpionRobot_moveStateFight)
/* 004C */ addiu  $t0, $t0, %lo(ScorpionRobot_moveStateClose)
/* 0050 */ addiu  $t1, $t1, %lo(ScorpionRobot_moveStateHurt)
/* 0054 */ addiu  $t2, $t2, %lo(ScorpionRobot_moveStateDie)
/* 0058 */ addiu  $t3, $t3, %lo(ScorpionRobot_moveStateDead)
/* 005C */ sw     $t6, 0x0($v0)
/* 0060 */ sw     $t7, 0x4($v0)
/* 0064 */ sw     $t8, 0x8($v0)
/* 0068 */ sw     $t9, 0xC($v0)
/* 006C */ sw     $t0, 0x10($v0)
/* 0070 */ sw     $t1, 0x14($v0)
/* 0074 */ sw     $t2, 0x18($v0)
/* 0078 */ sw     $t3, 0x1C($v0)
/* 007C */ addiu  $t4, $t4, %lo(ScorpionRobot_stateEmpty)
/* 0080 */ sw     $t4, %lo(bss_20)($at)
/* 0084 */ jr     $ra
/* 0088 */ nop

glabel ScorpionRobot_ctor
/* 008C */ lui    $gp, 0x0
/* 0090 */ ori    $gp, $gp, 0x0
/* 0094 */ nop
/* 0098 */ addiu  $sp, $sp, -0x20
/* 009C */ sw     $ra, 0x1C($sp)
/* 00A0 */ sw     $gp, 0x18($sp)
/* 00A4 */ sw     $a0, 0x20($sp)
/* 00A8 */ lw     $t9, GOT_text($gp)
/* 00AC */ addiu  $t9, $t9, %lo(ScorpionRobot_initStates)
/* 00B0 */ jalr   $t9
/* 00B4 */ nop
/* 00B8 */ lw     $gp, 0x18($sp)
/* 00BC */ lw     $ra, 0x1C($sp)
/* 00C0 */ addiu  $sp, $sp, 0x20
/* 00C4 */ jr     $ra
/* 00C8 */ nop

glabel ScorpionRobot_dtor
/* 00CC */ sw     $a0, 0x0($sp)
/* 00D0 */ jr     $ra
/* 00D4 */ nop

# export 0
glabel ScorpionRobot_setup
/* 00D8 */ lui    $gp, 0x0
/* 00DC */ ori    $gp, $gp, 0x0
/* 00E0 */ nop
/* 00E4 */ addiu  $sp, $sp, -0x38
/* 00E8 */ sw     $s2, 0x2C($sp)
/* 00EC */ or     $s2, $a0, $zero
/* 00F0 */ sw     $ra, 0x34($sp)
/* 00F4 */ sw     $gp, 0x30($sp)
/* 00F8 */ sw     $s1, 0x28($sp)
/* 00FC */ sw     $s0, 0x24($sp)
/* 0100 */ lw     $s0, 0xB8($s2)
/* 0104 */ beqz   $a2, .L110
/* 0108 */ addiu  $v0, $zero, 0x16
/* 010C */ addiu  $v0, $zero, 0x17
.L110:
/* 0110 */ lbu    $t6, 0x2B($a1)
/* 0114 */ addiu  $t0, $zero, 0x1
/* 0118 */ addiu  $t1, $zero, 0x108
/* 011C */ andi   $t7, $t6, 0x20
/* 0120 */ bnez   $t7, .L130
/* 0124 */ lui    $at, 0x41A0
/* 0128 */ ori    $t8, $v0, 0x8
/* 012C */ andi   $v0, $t8, 0xFF
.L130:
/* 0130 */ lw     $t2, GOT_gDLL_baddiecontrol($gp)
/* 0134 */ mtc1   $at, $f4
/* 0138 */ sw     $t0, 0x10($sp)
/* 013C */ lw     $t2, 0x0($t2)
/* 0140 */ sw     $t1, 0x14($sp)
/* 0144 */ sw     $v0, 0x18($sp)
/* 0148 */ swc1   $f4, 0x1C($sp)
/* 014C */ lw     $t3, 0x0($t2)
/* 0150 */ or     $a0, $s2, $zero
/* 0154 */ or     $a2, $s0, $zero
/* 0158 */ lw     $t9, 0x58($t3)  # gDLL_baddiecontrol[21]
/* 015C */ addiu  $a3, $zero, 0x8
/* 0160 */ jalr   $t9
/* 0164 */ nop
/* 0168 */ lw     $gp, 0x30($sp)
/* 016C */ sw     $zero, 0xBC($s2)
/* 0170 */ lw     $s1, 0x3F4($s0)
/* 0174 */ lw     $t9, GOT_bzero($gp)
/* 0178 */ addiu  $a1, $zero, 0x10
/* 017C */ or     $a0, $s1, $zero
/* 0180 */ jalr   $t9
/* 0184 */ nop
/* 0188 */ lw     $gp, 0x30($sp)
/* 018C */ lbu    $t5, 0xE($s1)
/* 0190 */ addiu  $t7, $zero, 0x10E1
/* 0194 */ sh     $zero, 0x8($s1)
/* 0198 */ ori    $t6, $t5, 0x80
/* 019C */ sb     $t6, 0xE($s1)
/* 01A0 */ sh     $t7, 0xA($s1)
/* 01A4 */ lw     $t9, GOT_objSetAnim($gp)
/* 01A8 */ or     $a0, $s2, $zero
/* 01AC */ addiu  $a1, $zero, 0x2
/* 01B0 */ lui    $a2, 0x3F80
/* 01B4 */ jalr   $t9
/* 01B8 */ or     $a3, $zero, $zero
/* 01BC */ lw     $gp, 0x30($sp)
/* 01C0 */ lw     $t8, 0x0($s0)
/* 01C4 */ lui    $at, 0x100
/* 01C8 */ addiu  $t1, $zero, 0xC
/* 01CC */ or     $t0, $t8, $at
/* 01D0 */ sh     $zero, 0x26C($s0)
/* 01D4 */ sh     $zero, 0x268($s0)
/* 01D8 */ sw     $t0, 0x0($s0)
/* 01DC */ sb     $t1, 0x348($s0)
/* 01E0 */ sh     $zero, 0x3B6($s0)
/* 01E4 */ sb     $zero, 0x3B4($s0)
/* 01E8 */ sb     $zero, 0x25B($s0)
/* 01EC */ lw     $t9, GOT_objHitsOff($gp)
/* 01F0 */ or     $a0, $s2, $zero
/* 01F4 */ jalr   $t9
/* 01F8 */ nop
/* 01FC */ lw     $gp, 0x30($sp)
/* 0200 */ lw     $ra, 0x34($sp)
/* 0204 */ lw     $s0, 0x24($sp)
/* 0208 */ lw     $s1, 0x28($sp)
/* 020C */ lw     $s2, 0x2C($sp)
/* 0210 */ jr     $ra
/* 0214 */ addiu  $sp, $sp, 0x38

# export 1
glabel ScorpionRobot_control
/* 0218 */ lui    $gp, 0x0
/* 021C */ ori    $gp, $gp, 0x0
/* 0220 */ nop
/* 0224 */ addiu  $sp, $sp, -0x98
/* 0228 */ sw     $s0, 0x30($sp)
/* 022C */ or     $s0, $a0, $zero
/* 0230 */ sw     $ra, 0x3C($sp)
/* 0234 */ sw     $gp, 0x38($sp)
/* 0238 */ sw     $s1, 0x34($sp)
/* 023C */ lw     $t7, GOT_data($gp)
/* 0240 */ addiu  $t6, $sp, 0x90
/* 0244 */ addiu  $t7, $t7, %lo(data_28)
/* 0248 */ lw     $at, 0x0($t7)
/* 024C */ lw     $t2, 0x4($t7)
/* 0250 */ sw     $at, 0x0($t6)
/* 0254 */ sw     $t2, 0x4($t6)
/* 0258 */ lw     $s1, 0xB8($s0)
/* 025C */ lw     $t9, GOT_objGetPlayer($gp)
/* 0260 */ lw     $v1, 0x4C($s0)
/* 0264 */ lw     $t0, 0x3F4($s1)
/* 0268 */ sw     $v1, 0x8C($sp)
/* 026C */ jalr   $t9
/* 0270 */ sw     $t0, 0x84($sp)
/* 0274 */ sw     $v0, 0x7C($sp)
/* 0278 */ lw     $t3, 0xDC($s0)
/* 027C */ lw     $gp, 0x38($sp)
/* 0280 */ lw     $v1, 0x8C($sp)
/* 0284 */ bnez   $t3, .L848
/* 0288 */ lw     $t0, 0x84($sp)
/* 028C */ lw     $t4, 0xE0($s0)
/* 0290 */ bnez   $t4, .L2E4
/* 0294 */ nop
/* 0298 */ lwc1   $f4, 0x8($v1)
/* 029C */ lw     $t5, GOT_gDLL_animseq($gp)
/* 02A0 */ or     $a1, $s0, $zero
/* 02A4 */ swc1   $f4, 0xC($s0)
/* 02A8 */ lwc1   $f6, 0xC($v1)
/* 02AC */ addiu  $a2, $zero, -0x1
/* 02B0 */ swc1   $f6, 0x10($s0)
/* 02B4 */ lwc1   $f8, 0x10($v1)
/* 02B8 */ swc1   $f8, 0x14($s0)
/* 02BC */ lw     $t5, 0x0($t5)
/* 02C0 */ lb     $a0, 0x2E($v1)
/* 02C4 */ lw     $t9, 0x0($t5)
/* 02C8 */ lw     $t9, 0x48($t9)  # gDLL_animseq[17]
/* 02CC */ jalr   $t9
/* 02D0 */ nop
/* 02D4 */ lw     $gp, 0x38($sp)
/* 02D8 */ addiu  $t8, $zero, 0x1
/* 02DC */ b      .L848
/* 02E0 */ sw     $t8, 0xE0($s0)
.L2E4:
/* 02E4 */ lw     $t6, GOT_gDLL_baddiecontrol($gp)
/* 02E8 */ sw     $t0, 0x84($sp)
/* 02EC */ or     $a0, $s0, $zero
/* 02F0 */ lw     $t6, 0x0($t6)
/* 02F4 */ or     $a1, $s1, $zero
/* 02F8 */ or     $a2, $zero, $zero
/* 02FC */ lw     $t7, 0x0($t6)
/* 0300 */ lw     $t9, 0x30($t7)  # gDLL_baddiecontrol[11]
/* 0304 */ jalr   $t9
/* 0308 */ nop
/* 030C */ lw     $gp, 0x38($sp)
/* 0310 */ beqz   $v0, .L848
/* 0314 */ lw     $t0, 0x84($sp)
/* 0318 */ lh     $t2, 0x8($t0)
/* 031C */ lh     $t3, 0xA($t0)
/* 0320 */ lw     $a2, GOT_D_8008C958($gp)
/* 0324 */ lw     $a1, 0x0($t0)
/* 0328 */ addu   $t4, $t2, $t3
/* 032C */ sh     $t4, 0x8($t0)
/* 0330 */ lw     $t9, GOT_objAdvanceAnim($gp)
/* 0334 */ sw     $t0, 0x84($sp)
/* 0338 */ or     $a0, $s0, $zero
/* 033C */ or     $a3, $zero, $zero
/* 0340 */ jalr   $t9
/* 0344 */ lw     $a2, 0x0($a2)
/* 0348 */ lw     $t0, 0x84($sp)
/* 034C */ lw     $gp, 0x38($sp)
/* 0350 */ sll    $t8, $v0, 5
/* 0354 */ lbu    $t7, 0xE($t0)
/* 0358 */ lw     $v1, GOT_D_8008C950($gp)
/* 035C */ andi   $t6, $t8, 0x20
/* 0360 */ andi   $t9, $t7, 0xFFDF
/* 0364 */ or     $t2, $t6, $t9
/* 0368 */ sb     $t2, 0xE($t0)
/* 036C */ lhu    $a0, 0xC($t0)
/* 0370 */ lbu    $v1, 0x0($v1)
/* 0374 */ slt    $at, $v1, $a0
/* 0378 */ beqz   $at, .L388
/* 037C */ subu   $t3, $a0, $v1
/* 0380 */ b      .L38C
/* 0384 */ sh     $t3, 0xC($t0)
.L388:
/* 0388 */ sh     $zero, 0xC($t0)
.L38C:
/* 038C */ lw     $t4, 0xC($t0)
/* 0390 */ sll    $t8, $t4, 18
/* 0394 */ bgezl  $t8, .L3F4
/* 0398 */ lw     $v0, 0x2C8($s1)
/* 039C */ lh     $v0, 0xA0($s0)
/* 03A0 */ addiu  $at, $zero, 0x2
/* 03A4 */ bne    $v0, $at, .L3CC
/* 03A8 */ nop
/* 03AC */ lw     $t9, GOT_objHitsOff($gp)
/* 03B0 */ or     $a0, $s0, $zero
/* 03B4 */ sw     $t0, 0x84($sp)
/* 03B8 */ jalr   $t9
/* 03BC */ nop
/* 03C0 */ lw     $gp, 0x38($sp)
/* 03C4 */ b      .L3F0
/* 03C8 */ lw     $t0, 0x84($sp)
.L3CC:
/* 03CC */ bnel   $v0, $zero, .L3F4
/* 03D0 */ lw     $v0, 0x2C8($s1)
/* 03D4 */ lw     $t9, GOT_objHitsOn($gp)
/* 03D8 */ or     $a0, $s0, $zero
/* 03DC */ sw     $t0, 0x84($sp)
/* 03E0 */ jalr   $t9
/* 03E4 */ nop
/* 03E8 */ lw     $gp, 0x38($sp)
/* 03EC */ lw     $t0, 0x84($sp)
.L3F0:
/* 03F0 */ lw     $v0, 0x2C8($s1)
.L3F4:
/* 03F4 */ beql   $v0, $zero, .L470
/* 03F8 */ lbu    $t9, 0x3B0($s1)
/* 03FC */ lwc1   $f10, 0x18($v0)
/* 0400 */ lwc1   $f16, 0x18($s0)
/* 0404 */ lw     $t9, GOT_sqrtf($gp)
/* 0408 */ sub.s  $f18, $f10, $f16
/* 040C */ swc1   $f18, 0x70($sp)
/* 0410 */ lw     $t7, 0x2C8($s1)
/* 0414 */ lwc1   $f6, 0x1C($s0)
/* 0418 */ lwc1   $f4, 0x1C($t7)
/* 041C */ sub.s  $f8, $f4, $f6
/* 0420 */ lwc1   $f4, 0x70($sp)
/* 0424 */ swc1   $f8, 0x74($sp)
/* 0428 */ lw     $t6, 0x2C8($s1)
/* 042C */ lwc1   $f16, 0x20($s0)
/* 0430 */ mul.s  $f6, $f4, $f4
/* 0434 */ lwc1   $f10, 0x20($t6)
/* 0438 */ lwc1   $f8, 0x74($sp)
/* 043C */ sw     $t0, 0x84($sp)
/* 0440 */ sub.s  $f18, $f10, $f16
/* 0444 */ mul.s  $f10, $f8, $f8
/* 0448 */ swc1   $f18, 0x78($sp)
/* 044C */ lwc1   $f18, 0x78($sp)
/* 0450 */ mul.s  $f4, $f18, $f18
/* 0454 */ add.s  $f16, $f6, $f10
/* 0458 */ jalr   $t9
/* 045C */ add.s  $f12, $f4, $f16
/* 0460 */ lw     $gp, 0x38($sp)
/* 0464 */ lw     $t0, 0x84($sp)
/* 0468 */ swc1   $f0, 0x2B8($s1)
/* 046C */ lbu    $t9, 0x3B0($s1)
.L470:
/* 0470 */ addiu  $t3, $zero, -0x1
/* 0474 */ andi   $t2, $t9, 0x20
/* 0478 */ bnel   $t2, $zero, .L4CC
/* 047C */ lh     $a3, 0x39E($s1)
/* 0480 */ sw     $t3, 0x10($sp)
/* 0484 */ lh     $t4, 0x3A6($s1)
/* 0488 */ lw     $t8, GOT_gDLL_baddiecontrol($gp)
/* 048C */ or     $a0, $s0, $zero
/* 0490 */ sw     $t4, 0x14($sp)
/* 0494 */ lh     $t5, 0x3A4($s1)
/* 0498 */ lw     $t8, 0x0($t8)
/* 049C */ sw     $t0, 0x84($sp)
/* 04A0 */ sw     $t5, 0x18($sp)
/* 04A4 */ lw     $t7, 0x0($t8)
/* 04A8 */ or     $a1, $s1, $zero
/* 04AC */ addiu  $a2, $s1, 0x3B2
/* 04B0 */ lw     $t9, 0x3C($t7)  # gDLL_baddiecontrol[14]
/* 04B4 */ addiu  $a3, $zero, -0x1
/* 04B8 */ jalr   $t9
/* 04BC */ nop
/* 04C0 */ lw     $gp, 0x38($sp)
/* 04C4 */ lw     $t0, 0x84($sp)
/* 04C8 */ lh     $a3, 0x39E($s1)
.L4CC:
/* 04CC */ lw     $t6, GOT_gDLL_baddiecontrol($gp)
/* 04D0 */ addiu  $a2, $s1, 0x34C
/* 04D4 */ sw     $a2, 0x48($sp)
/* 04D8 */ lw     $t6, 0x0($t6)
/* 04DC */ sw     $t0, 0x84($sp)
/* 04E0 */ sw     $zero, 0x1C($sp)
/* 04E4 */ sw     $zero, 0x18($sp)
/* 04E8 */ sw     $zero, 0x14($sp)
/* 04EC */ sw     $zero, 0x10($sp)
/* 04F0 */ lw     $t2, 0x0($t6)
/* 04F4 */ or     $a0, $s0, $zero
/* 04F8 */ or     $a1, $s1, $zero
/* 04FC */ lw     $t9, 0x54($t2)  # gDLL_baddiecontrol[20]
/* 0500 */ jalr   $t9
/* 0504 */ nop
/* 0508 */ lb     $t3, 0x348($s1)
/* 050C */ lw     $gp, 0x38($sp)
/* 0510 */ lw     $a2, 0x48($sp)
/* 0514 */ blez   $t3, .L72C
/* 0518 */ lw     $t0, 0x84($sp)
/* 051C */ lw     $t7, GOT_gDLL_baddiecontrol($gp)
/* 0520 */ lh     $a3, 0x39E($s1)
/* 0524 */ lw     $t4, GOT_data($gp)
/* 0528 */ lw     $t7, 0x0($t7)
/* 052C */ addiu  $t5, $s1, 0x3A8
/* 0530 */ addiu  $t8, $sp, 0x58
/* 0534 */ addiu  $t4, $t4, %lo(data_0)
/* 0538 */ sw     $t4, 0x14($sp)
/* 053C */ sw     $t8, 0x20($sp)
/* 0540 */ sw     $t5, 0x1C($sp)
/* 0544 */ sw     $zero, 0x18($sp)
/* 0548 */ sw     $zero, 0x10($sp)
/* 054C */ lw     $t6, 0x0($t7)
/* 0550 */ or     $a0, $s0, $zero
/* 0554 */ or     $a1, $s1, $zero
/* 0558 */ lw     $t9, 0x50($t6)  # gDLL_baddiecontrol[19]
/* 055C */ jalr   $t9
/* 0560 */ nop
/* 0564 */ beqz   $v0, .L7BC
/* 0568 */ lw     $gp, 0x38($sp)
/* 056C */ lw     $t2, 0x7C($sp)
/* 0570 */ lw     $a0, 0xC8($t2)
/* 0574 */ lw     $t3, 0x68($a0)
/* 0578 */ lw     $t4, 0x0($t3)
/* 057C */ lw     $t9, 0x50($t4)
/* 0580 */ jalr   $t9
/* 0584 */ nop
/* 0588 */ slti   $at, $v0, 0x4
/* 058C */ lw     $gp, 0x38($sp)
/* 0590 */ bnez   $at, .L59C
/* 0594 */ or     $v1, $v0, $zero
/* 0598 */ addiu  $v1, $zero, 0x3
.L59C:
/* 059C */ sll    $t5, $v1, 1
/* 05A0 */ addiu  $t8, $sp, 0x90
/* 05A4 */ addu   $t1, $t5, $t8
/* 05A8 */ lh     $t7, 0x0($t1)
/* 05AC */ lw     $t2, GOT_gDLL_partfx($gp)
/* 05B0 */ addiu  $t6, $zero, -0x1
/* 05B4 */ mtc1   $t7, $f8
/* 05B8 */ lw     $t2, 0x0($t2)
/* 05BC */ sw     $t6, 0x10($sp)
/* 05C0 */ cvt.s.w $f6, $f8
/* 05C4 */ sw     $t1, 0x48($sp)
/* 05C8 */ sw     $zero, 0x14($sp)
/* 05CC */ lui    $a3, 0x20
/* 05D0 */ ori    $a3, $a3, 0x1
/* 05D4 */ or     $a0, $s0, $zero
/* 05D8 */ swc1   $f6, 0x60($sp)
/* 05DC */ lw     $t3, 0x0($t2)
/* 05E0 */ addiu  $a1, $zero, 0x323
/* 05E4 */ addiu  $a2, $sp, 0x58
/* 05E8 */ lw     $t9, 0x8($t3)  # gDLL_partfx[1]
/* 05EC */ jalr   $t9
/* 05F0 */ nop
/* 05F4 */ lwc1   $f10, 0x64($sp)
/* 05F8 */ lwc1   $f18, 0xC($s0)
/* 05FC */ lwc1   $f16, 0x68($sp)
/* 0600 */ lw     $t1, 0x48($sp)
/* 0604 */ sub.s  $f4, $f10, $f18
/* 0608 */ lwc1   $f10, 0x6C($sp)
/* 060C */ lw     $gp, 0x38($sp)
/* 0610 */ addiu  $t0, $zero, 0x3
/* 0614 */ swc1   $f4, 0x64($sp)
/* 0618 */ lwc1   $f8, 0x10($s0)
/* 061C */ sub.s  $f6, $f16, $f8
/* 0620 */ swc1   $f6, 0x68($sp)
/* 0624 */ lwc1   $f18, 0x14($s0)
/* 0628 */ sub.s  $f4, $f10, $f18
/* 062C */ swc1   $f4, 0x6C($sp)
/* 0630 */ lh     $t4, 0x0($t1)
/* 0634 */ mtc1   $t4, $f16
/* 0638 */ nop
/* 063C */ cvt.s.w $f8, $f16
/* 0640 */ swc1   $f8, 0x60($sp)
.L644:
/* 0644 */ lw     $t8, GOT_gDLL_partfx($gp)
/* 0648 */ addiu  $t5, $zero, -0x1
/* 064C */ sw     $t5, 0x10($sp)
/* 0650 */ lw     $t8, 0x0($t8)
/* 0654 */ sw     $zero, 0x14($sp)
/* 0658 */ sw     $t0, 0x54($sp)
/* 065C */ lw     $t7, 0x0($t8)
/* 0660 */ or     $a0, $s0, $zero
/* 0664 */ addiu  $a1, $zero, 0x324
/* 0668 */ lw     $t9, 0x8($t7)  # gDLL_partfx[1]
/* 066C */ addiu  $a2, $sp, 0x58
/* 0670 */ addiu  $a3, $zero, 0x2
/* 0674 */ jalr   $t9
/* 0678 */ nop
/* 067C */ lw     $t0, 0x54($sp)
/* 0680 */ lw     $gp, 0x38($sp)
/* 0684 */ or     $v1, $t0, $zero
/* 0688 */ bnez   $t0, .L644
/* 068C */ addiu  $t0, $t0, -0x1
/* 0690 */ lw     $t9, GOT_mathRnd($gp)
/* 0694 */ or     $a0, $zero, $zero
/* 0698 */ addiu  $a1, $zero, 0x3
/* 069C */ jalr   $t9
/* 06A0 */ nop
/* 06A4 */ lw     $gp, 0x38($sp)
/* 06A8 */ sll    $t6, $v0, 1
/* 06AC */ or     $a0, $s0, $zero
/* 06B0 */ lw     $t2, GOT_data($gp)
/* 06B4 */ lw     $t4, GOT_gDLL_amsfx($gp)
/* 06B8 */ addiu  $a2, $zero, 0x7F
/* 06BC */ addiu  $t2, $t2, %lo(data_1C)
/* 06C0 */ addu   $t3, $t6, $t2
/* 06C4 */ lhu    $a1, 0x0($t3)
/* 06C8 */ lw     $t4, 0x0($t4)
/* 06CC */ sw     $zero, 0x18($sp)
/* 06D0 */ sw     $zero, 0x14($sp)
/* 06D4 */ sw     $zero, 0x10($sp)
/* 06D8 */ lw     $t5, 0x0($t4)
/* 06DC */ or     $a3, $zero, $zero
/* 06E0 */ lw     $t9, 0xC($t5)  # gDLL_amsfx[2]
/* 06E4 */ jalr   $t9
/* 06E8 */ nop
/* 06EC */ lw     $gp, 0x38($sp)
/* 06F0 */ sw     $zero, 0x10($sp)
/* 06F4 */ sw     $zero, 0x14($sp)
/* 06F8 */ lw     $t8, GOT_gDLL_amsfx($gp)
/* 06FC */ sw     $zero, 0x18($sp)
/* 0700 */ or     $a0, $s0, $zero
/* 0704 */ lw     $t8, 0x0($t8)
/* 0708 */ addiu  $a1, $zero, 0x6E7
/* 070C */ addiu  $a2, $zero, 0x7F
/* 0710 */ lw     $t7, 0x0($t8)
/* 0714 */ or     $a3, $zero, $zero
/* 0718 */ lw     $t9, 0xC($t7)  # gDLL_amsfx[2]
/* 071C */ jalr   $t9
/* 0720 */ nop
/* 0724 */ b      .L7BC
/* 0728 */ lw     $gp, 0x38($sp)
.L72C:
/* 072C */ lh     $v0, 0x26C($s1)
/* 0730 */ addiu  $at, $zero, 0x7
/* 0734 */ beq    $v0, $at, .L7BC
/* 0738 */ addiu  $at, $zero, 0x6
/* 073C */ beq    $v0, $at, .L7BC
/* 0740 */ nop
/* 0744 */ lw     $t6, GOT_gDLL_amsfx($gp)
/* 0748 */ sw     $zero, 0x10($sp)
/* 074C */ sw     $zero, 0x14($sp)
/* 0750 */ lw     $t6, 0x0($t6)
/* 0754 */ sw     $zero, 0x18($sp)
/* 0758 */ sw     $t0, 0x84($sp)
/* 075C */ lw     $t2, 0x0($t6)
/* 0760 */ or     $a0, $s0, $zero
/* 0764 */ addiu  $a1, $zero, 0x6F8
/* 0768 */ lw     $t9, 0xC($t2)  # gDLL_amsfx[2]
/* 076C */ addiu  $a2, $zero, 0x7F
/* 0770 */ or     $a3, $zero, $zero
/* 0774 */ jalr   $t9
/* 0778 */ nop
/* 077C */ lw     $gp, 0x38($sp)
/* 0780 */ or     $a0, $s0, $zero
/* 0784 */ or     $a1, $s1, $zero
/* 0788 */ lw     $t3, GOT_gDLL_objfsa($gp)
/* 078C */ addiu  $a2, $zero, 0x6
/* 0790 */ lw     $t3, 0x0($t3)
/* 0794 */ lw     $t4, 0x0($t3)
/* 0798 */ lw     $t9, 0x14($t4)  # gDLL_objfsa[4]
/* 079C */ jalr   $t9
/* 07A0 */ nop
/* 07A4 */ lw     $t0, 0x84($sp)
/* 07A8 */ lw     $gp, 0x38($sp)
/* 07AC */ lbu    $t8, 0xE($t0)
/* 07B0 */ ori    $t7, $t8, 0x80
/* 07B4 */ sb     $t7, 0xE($t0)
/* 07B8 */ sw     $zero, 0x2C8($s1)
.L7BC:
/* 07BC */ lw     $t6, GOT_gDLL_baddiecontrol($gp)
/* 07C0 */ or     $a0, $s0, $zero
/* 07C4 */ or     $a1, $s1, $zero
/* 07C8 */ lw     $t6, 0x0($t6)
/* 07CC */ addiu  $a2, $zero, 0x0
/* 07D0 */ addiu  $a3, $zero, -0x1
/* 07D4 */ lw     $t2, 0x0($t6)
/* 07D8 */ lw     $t9, 0x2C($t2)  # gDLL_baddiecontrol[10]
/* 07DC */ jalr   $t9
/* 07E0 */ nop
/* 07E4 */ lw     $gp, 0x38($sp)
/* 07E8 */ lw     $t3, 0xC0($s0)
/* 07EC */ or     $a0, $s0, $zero
/* 07F0 */ lw     $t8, GOT_gDLL_objfsa($gp)
/* 07F4 */ lw     $t4, GOT_bss($gp)
/* 07F8 */ lw     $t5, GOT_bss($gp)
/* 07FC */ sw     $t3, 0x3AC($s1)
/* 0800 */ sw     $zero, 0xC0($s0)
/* 0804 */ lw     $t8, 0x0($t8)
/* 0808 */ lw     $at, GOT_D_8008C958($gp)
/* 080C */ addiu  $t4, $t4, %lo(bss_0)
/* 0810 */ addiu  $t5, $t5, %lo(bss_20)
/* 0814 */ sw     $t5, 0x14($sp)
/* 0818 */ sw     $t4, 0x10($sp)
/* 081C */ lw     $t7, 0x0($t8)
/* 0820 */ lwc1   $f0, 0x0($at)
/* 0824 */ or     $a1, $s1, $zero
/* 0828 */ lw     $t9, 0x8($t7)  # gDLL_objfsa[1]
/* 082C */ mfc1   $a2, $f0
/* 0830 */ mfc1   $a3, $f0
/* 0834 */ jalr   $t9
/* 0838 */ nop
/* 083C */ lw     $t6, 0x3AC($s1)
/* 0840 */ lw     $gp, 0x38($sp)
/* 0844 */ sw     $t6, 0xC0($s0)
.L848:
/* 0848 */ lw     $ra, 0x3C($sp)
/* 084C */ lw     $s0, 0x30($sp)
/* 0850 */ lw     $s1, 0x34($sp)
/* 0854 */ jr     $ra
/* 0858 */ addiu  $sp, $sp, 0x98

# export 2
glabel ScorpionRobot_update
/* 085C */ sw     $a0, 0x0($sp)
/* 0860 */ jr     $ra
/* 0864 */ nop

# export 3
glabel ScorpionRobot_print
/* 0868 */ lui    $gp, 0x0
/* 086C */ ori    $gp, $gp, 0x0
/* 0870 */ nop
/* 0874 */ addiu  $sp, $sp, -0x40
/* 0878 */ sw     $ra, 0x2C($sp)
/* 087C */ sw     $gp, 0x28($sp)
/* 0880 */ lb     $t6, 0x57($sp)
/* 0884 */ lw     $v0, 0xB8($a0)
/* 0888 */ beqz   $t6, .L938
/* 088C */ lw     $v1, 0x3F4($v0)
/* 0890 */ lw     $t7, 0xDC($a0)
/* 0894 */ lw     $t8, 0x50($sp)
/* 0898 */ lui    $at, 0x3F80
/* 089C */ bnel   $t7, $zero, .L93C
/* 08A0 */ lw     $ra, 0x2C($sp)
/* 08A4 */ lw     $t9, GOT_objDrawModel($gp)
/* 08A8 */ mtc1   $at, $f4
/* 08AC */ sw     $t8, 0x10($sp)
/* 08B0 */ sw     $v0, 0x3C($sp)
/* 08B4 */ sw     $v1, 0x34($sp)
/* 08B8 */ sw     $a0, 0x40($sp)
/* 08BC */ jalr   $t9
/* 08C0 */ swc1   $f4, 0x14($sp)
/* 08C4 */ lw     $v1, 0x34($sp)
/* 08C8 */ lw     $gp, 0x28($sp)
/* 08CC */ lw     $v0, 0x3C($sp)
/* 08D0 */ lw     $t9, 0xC($v1)
/* 08D4 */ lw     $a0, 0x40($sp)
/* 08D8 */ sll    $t1, $t9, 17
/* 08DC */ bgezl  $t1, .L930
/* 08E0 */ lbu    $t5, 0xE($v1)
/* 08E4 */ lw     $t2, 0x2C8($v0)
/* 08E8 */ beql   $t2, $zero, .L930
/* 08EC */ lbu    $t5, 0xE($v1)
/* 08F0 */ lw     $t3, GOT_gDLL_amsfx($gp)
/* 08F4 */ sw     $zero, 0x10($sp)
/* 08F8 */ sw     $zero, 0x14($sp)
/* 08FC */ lw     $t3, 0x0($t3)
/* 0900 */ sw     $zero, 0x18($sp)
/* 0904 */ sw     $v1, 0x34($sp)
/* 0908 */ lw     $t4, 0x0($t3)
/* 090C */ addiu  $a1, $zero, 0x115
/* 0910 */ addiu  $a2, $zero, 0x7F
/* 0914 */ lw     $t9, 0xC($t4)  # gDLL_amsfx[2]
/* 0918 */ or     $a3, $zero, $zero
/* 091C */ jalr   $t9
/* 0920 */ nop
/* 0924 */ lw     $gp, 0x28($sp)
/* 0928 */ lw     $v1, 0x34($sp)
/* 092C */ lbu    $t5, 0xE($v1)
.L930:
/* 0930 */ andi   $t6, $t5, 0xFFBF
/* 0934 */ sb     $t6, 0xE($v1)
.L938:
/* 0938 */ lw     $ra, 0x2C($sp)
.L93C:
/* 093C */ addiu  $sp, $sp, 0x40
/* 0940 */ jr     $ra
/* 0944 */ nop

# export 4
glabel ScorpionRobot_free
/* 0948 */ lui    $gp, 0x0
/* 094C */ ori    $gp, $gp, 0x0
/* 0950 */ nop
/* 0954 */ addiu  $sp, $sp, -0x28
/* 0958 */ sw     $ra, 0x1C($sp)
/* 095C */ sw     $gp, 0x18($sp)
/* 0960 */ sw     $a1, 0x2C($sp)
/* 0964 */ or     $a3, $a0, $zero
/* 0968 */ lw     $t9, GOT_objFreeObjectType($gp)
/* 096C */ lw     $t6, 0xB8($a3)
/* 0970 */ sw     $a3, 0x28($sp)
/* 0974 */ or     $a0, $a3, $zero
/* 0978 */ addiu  $a1, $zero, 0x4
/* 097C */ jalr   $t9
/* 0980 */ sw     $t6, 0x24($sp)
/* 0984 */ lw     $a3, 0x28($sp)
/* 0988 */ lw     $gp, 0x18($sp)
/* 098C */ lw     $a0, 0xC8($a3)
/* 0990 */ beqz   $a0, .L9B4
/* 0994 */ nop
/* 0998 */ lw     $t9, GOT_objFreeObject($gp)
/* 099C */ sw     $a3, 0x28($sp)
/* 09A0 */ jalr   $t9
/* 09A4 */ nop
/* 09A8 */ lw     $a3, 0x28($sp)
/* 09AC */ lw     $gp, 0x18($sp)
/* 09B0 */ sw     $zero, 0xC8($a3)
.L9B4:
/* 09B4 */ lw     $t7, GOT_gDLL_baddiecontrol($gp)
/* 09B8 */ or     $a0, $a3, $zero
/* 09BC */ lw     $a1, 0x24($sp)
/* 09C0 */ lw     $t7, 0x0($t7)
/* 09C4 */ addiu  $a2, $zero, 0x20
/* 09C8 */ lw     $t8, 0x0($t7)
/* 09CC */ lw     $t9, 0x40($t8)  # gDLL_baddiecontrol[15]
/* 09D0 */ jalr   $t9
/* 09D4 */ nop
/* 09D8 */ lw     $gp, 0x18($sp)
/* 09DC */ lw     $ra, 0x1C($sp)
/* 09E0 */ addiu  $sp, $sp, 0x28
/* 09E4 */ jr     $ra
/* 09E8 */ nop

# export 5
glabel ScorpionRobot_getModelFlags
/* 09EC */ sw     $a0, 0x0($sp)
/* 09F0 */ addiu  $v0, $zero, 0x9
/* 09F4 */ jr     $ra
/* 09F8 */ nop

# export 6
glabel ScorpionRobot_getStateSize
/* 09FC */ sw     $a0, 0x0($sp)
/* 0A00 */ sw     $a1, 0x4($sp)
/* 0A04 */ addiu  $v0, $zero, 0x40C
/* 0A08 */ jr     $ra
/* 0A0C */ nop

# same code as BigScorpionRobo_isInRange: 1 if two objects are not further apart than arg2
glabel ScorpionRobot_isInRange
/* 0A10 */ mtc1   $a2, $f14
/* 0A14 */ nop
/* 0A18 */ beqz   $a0, .LA28
/* 0A1C */ nop
/* 0A20 */ bnel   $a1, $zero, .LA34
/* 0A24 */ lwc1   $f4, 0xC($a0)
.LA28:
/* 0A28 */ jr     $ra
/* 0A2C */ or     $v0, $zero, $zero
/* 0A30 */ lwc1   $f4, 0xC($a0)
.LA34:
/* 0A34 */ lwc1   $f6, 0xC($a1)
/* 0A38 */ lwc1   $f8, 0x10($a0)
/* 0A3C */ lwc1   $f10, 0x10($a1)
/* 0A40 */ sub.s  $f0, $f4, $f6
/* 0A44 */ lwc1   $f16, 0x14($a0)
/* 0A48 */ lwc1   $f18, 0x14($a1)
/* 0A4C */ sub.s  $f2, $f8, $f10
/* 0A50 */ mul.s  $f4, $f0, $f0
/* 0A54 */ or     $v0, $zero, $zero
/* 0A58 */ sub.s  $f12, $f16, $f18
/* 0A5C */ mul.s  $f6, $f2, $f2
/* 0A60 */ add.s  $f8, $f4, $f6
/* 0A64 */ mul.s  $f10, $f12, $f12
/* 0A68 */ add.s  $f16, $f8, $f10
/* 0A6C */ mul.s  $f18, $f14, $f14
/* 0A70 */ c.le.s $f16, $f18
/* 0A74 */ nop
/* 0A78 */ bc1f   .LA84
/* 0A7C */ nop
/* 0A80 */ addiu  $v0, $zero, 0x1
.LA84:
/* 0A84 */ jr     $ra
/* 0A88 */ nop

# returns the angle the spin speed is added to every frame
# export 7
glabel ScorpionRobot_getSpinAngle
/* 0A8C */ lw     $v1, 0xB8($a0)
/* 0A90 */ lw     $a1, 0x3F4($v1)
/* 0A94 */ lh     $v0, 0x8($a1)
/* 0A98 */ jr     $ra
/* 0A9C */ nop

# same code as BigScorpionRobo_spinUp: raises the spin speed (added to an angle every frame) up to 0x10E1
glabel ScorpionRobot_spinUp
/* 0AA0 */ lui    $gp, 0x0
/* 0AA4 */ ori    $gp, $gp, 0x0
/* 0AA8 */ nop
/* 0AAC */ lh     $v0, 0xA($a0)
/* 0AB0 */ slti   $at, $v0, 0x10E1
/* 0AB4 */ beqz   $at, .LAF8
/* 0AB8 */ nop
/* 0ABC */ lw     $t6, GOT_D_8008C950($gp)
/* 0AC0 */ addiu  $t0, $zero, 0x10E1
/* 0AC4 */ lbu    $t6, 0x0($t6)
/* 0AC8 */ sll    $t7, $t6, 3
/* 0ACC */ addu   $t7, $t7, $t6
/* 0AD0 */ sll    $t7, $t7, 2
/* 0AD4 */ subu   $t7, $t7, $t6
/* 0AD8 */ sll    $t7, $t7, 1
/* 0ADC */ addu   $t8, $v0, $t7
/* 0AE0 */ sh     $t8, 0xA($a0)
/* 0AE4 */ lh     $t9, 0xA($a0)
/* 0AE8 */ slti   $at, $t9, 0x10E2
/* 0AEC */ bnez   $at, .LAF8
/* 0AF0 */ nop
/* 0AF4 */ sh     $t0, 0xA($a0)
.LAF8:
/* 0AF8 */ jr     $ra
/* 0AFC */ nop

# same code as BigScorpionRobo_spinDown: lowers the spin speed by 40 a frame down to 0
glabel ScorpionRobot_spinDown
/* 0B00 */ lui    $gp, 0x0
/* 0B04 */ ori    $gp, $gp, 0x0
/* 0B08 */ nop
/* 0B0C */ lw     $v1, GOT_D_8008C950($gp)
/* 0B10 */ lh     $v0, 0xA($a0)
/* 0B14 */ lbu    $v1, 0x0($v1)
/* 0B18 */ sll    $t6, $v1, 2
/* 0B1C */ addu   $t6, $t6, $v1
/* 0B20 */ sll    $t6, $t6, 3
/* 0B24 */ slt    $at, $v0, $t6
/* 0B28 */ bnez   $at, .LB38
/* 0B2C */ subu   $t7, $v0, $t6
/* 0B30 */ jr     $ra
/* 0B34 */ sh     $t7, 0xA($a0)
.LB38:
/* 0B38 */ sh     $zero, 0xA($a0)
/* 0B3C */ jr     $ra
/* 0B40 */ nop

# move state 0: rolls along a curve while spinning; player in range: state 2; no curve: state 1
glabel ScorpionRobot_moveStatePatrol
/* 0B44 */ lui    $gp, 0x0
/* 0B48 */ ori    $gp, $gp, 0x0
/* 0B4C */ nop
/* 0B50 */ addiu  $sp, $sp, -0x60
/* 0B54 */ sw     $s0, 0x24($sp)
/* 0B58 */ or     $s0, $a0, $zero
/* 0B5C */ sw     $ra, 0x34($sp)
/* 0B60 */ sw     $gp, 0x30($sp)
/* 0B64 */ sw     $s2, 0x2C($sp)
/* 0B68 */ sw     $s1, 0x28($sp)
/* 0B6C */ sdc1   $f20, 0x18($sp)
/* 0B70 */ sw     $a1, 0x64($sp)
/* 0B74 */ sw     $a2, 0x68($sp)
/* 0B78 */ lw     $s1, 0xB8($s0)
/* 0B7C */ lw     $t9, GOT_objGetPlayer($gp)
/* 0B80 */ lw     $t6, 0x3F8($s1)
/* 0B84 */ lw     $s2, 0x3F4($s1)
/* 0B88 */ sw     $t6, 0x54($sp)
/* 0B8C */ lwc1   $f4, 0x24($s0)
/* 0B90 */ swc1   $f4, 0x50($sp)
/* 0B94 */ lwc1   $f6, 0x2C($s0)
/* 0B98 */ jalr   $t9
/* 0B9C */ swc1   $f6, 0x4C($sp)
/* 0BA0 */ lw     $t7, 0x64($sp)
/* 0BA4 */ lw     $gp, 0x30($sp)
/* 0BA8 */ sw     $v0, 0x3C($sp)
/* 0BAC */ sb     $zero, 0x341($t7)
/* 0BB0 */ lh     $t9, 0xE($s2)
/* 0BB4 */ bgezl  $t9, .LC6C
/* 0BB8 */ lhu    $t5, 0x3B2($s1)
/* 0BBC */ lbu    $t0, 0xE($s2)
/* 0BC0 */ andi   $t1, $t0, 0xFF7F
/* 0BC4 */ sb     $t1, 0xE($s2)
/* 0BC8 */ lw     $a0, 0x3F8($s1)
/* 0BCC */ sb     $zero, 0x3B4($s1)
/* 0BD0 */ sh     $zero, 0x3B6($s1)
/* 0BD4 */ beql   $a0, $zero, .LC60
/* 0BD8 */ lhu    $t3, 0x3B2($s1)
/* 0BDC */ lw     $t3, GOT_gDLL_curves($gp)
/* 0BE0 */ addiu  $t2, $zero, -0x1
/* 0BE4 */ sw     $t2, 0x10($sp)
/* 0BE8 */ lw     $t3, 0x0($t3)
/* 0BEC */ lw     $a3, GOT_data($gp)
/* 0BF0 */ or     $a1, $s0, $zero
/* 0BF4 */ lw     $t4, 0x0($t3)
/* 0BF8 */ lui    $a2, 0x43FA
/* 0BFC */ addiu  $a3, $a3, %lo(data_24)
/* 0C00 */ lw     $t9, 0x8C($t4)  # gDLL_curves[34]
/* 0C04 */ jalr   $t9
/* 0C08 */ nop
/* 0C0C */ beqz   $v0, .LC5C
/* 0C10 */ lw     $gp, 0x30($sp)
/* 0C14 */ lhu    $t5, 0x3B2($s1)
/* 0C18 */ lw     $t7, GOT_gDLL_objfsa($gp)
/* 0C1C */ or     $a0, $s0, $zero
/* 0C20 */ andi   $t6, $t5, 0xFFF7
/* 0C24 */ sh     $t6, 0x3B2($s1)
/* 0C28 */ lw     $t7, 0x0($t7)
/* 0C2C */ lw     $a1, 0x64($sp)
/* 0C30 */ addiu  $a2, $zero, 0x1
/* 0C34 */ lw     $t8, 0x0($t7)
/* 0C38 */ lw     $t9, 0x14($t8)  # gDLL_objfsa[4]
/* 0C3C */ jalr   $t9
/* 0C40 */ nop
/* 0C44 */ lbu    $t1, 0xE($s2)
/* 0C48 */ lw     $gp, 0x30($sp)
/* 0C4C */ or     $v0, $zero, $zero
/* 0C50 */ ori    $t2, $t1, 0x80
/* 0C54 */ b      .LFF0
/* 0C58 */ sb     $t2, 0xE($s2)
.LC5C:
/* 0C5C */ lhu    $t3, 0x3B2($s1)
.LC60:
/* 0C60 */ ori    $t4, $t3, 0x8
/* 0C64 */ sh     $t4, 0x3B2($s1)
/* 0C68 */ lhu    $t5, 0x3B2($s1)
.LC6C:
/* 0C6C */ lw     $v0, 0x54($sp)
/* 0C70 */ andi   $t6, $t5, 0x8
/* 0C74 */ beqz   $t6, .LE48
/* 0C78 */ nop
/* 0C7C */ lwc1   $f8, 0x68($v0)
/* 0C80 */ lwc1   $f10, 0xC($s0)
/* 0C84 */ lwc1   $f16, 0x70($v0)
/* 0C88 */ lwc1   $f18, 0x14($s0)
/* 0C8C */ sub.s  $f20, $f8, $f10
/* 0C90 */ lw     $t9, GOT_sqrtf($gp)
/* 0C94 */ sub.s  $f14, $f16, $f18
/* 0C98 */ mul.s  $f4, $f20, $f20
/* 0C9C */ nop
/* 0CA0 */ mul.s  $f6, $f14, $f14
/* 0CA4 */ jalr   $t9
/* 0CA8 */ add.s  $f12, $f4, $f6
/* 0CAC */ lui    $at, 0x4120
/* 0CB0 */ mtc1   $at, $f8
/* 0CB4 */ lw     $gp, 0x30($sp)
/* 0CB8 */ lw     $a0, 0x54($sp)
/* 0CBC */ div.s  $f10, $f8, $f0
/* 0CC0 */ lw     $t9, GOT_curveMoveAdvance($gp)
/* 0CC4 */ mfc1   $a1, $f10
/* 0CC8 */ jalr   $t9
/* 0CCC */ nop
/* 0CD0 */ bnez   $v0, .LCE8
/* 0CD4 */ lw     $gp, 0x30($sp)
/* 0CD8 */ lw     $a0, 0x54($sp)
/* 0CDC */ lw     $t7, 0x10($a0)
/* 0CE0 */ beql   $t7, $zero, .LD94
/* 0CE4 */ lw     $a0, 0x54($sp)
.LCE8:
/* 0CE8 */ lw     $t8, GOT_gDLL_curves($gp)
/* 0CEC */ lw     $a0, 0x54($sp)
/* 0CF0 */ lw     $t8, 0x0($t8)
/* 0CF4 */ lw     $t9, 0x0($t8)
/* 0CF8 */ lw     $t9, 0x90($t9)  # gDLL_curves[35]
/* 0CFC */ jalr   $t9
/* 0D00 */ nop
/* 0D04 */ beqz   $v0, .LD90
/* 0D08 */ lw     $gp, 0x30($sp)
/* 0D0C */ lw     $t1, GOT_gDLL_curves($gp)
/* 0D10 */ lw     $a0, 0x3F8($s1)
/* 0D14 */ addiu  $t0, $zero, -0x1
/* 0D18 */ lw     $t1, 0x0($t1)
/* 0D1C */ sw     $t0, 0x10($sp)
/* 0D20 */ lw     $a3, GOT_data($gp)
/* 0D24 */ lw     $t2, 0x0($t1)
/* 0D28 */ or     $a1, $s0, $zero
/* 0D2C */ lui    $a2, 0x43FA
/* 0D30 */ lw     $t9, 0x8C($t2)  # gDLL_curves[34]
/* 0D34 */ addiu  $a3, $a3, %lo(data_24)
/* 0D38 */ jalr   $t9
/* 0D3C */ nop
/* 0D40 */ beqz   $v0, .LD90
/* 0D44 */ lw     $gp, 0x30($sp)
/* 0D48 */ lhu    $t3, 0x3B2($s1)
/* 0D4C */ lw     $t5, GOT_gDLL_objfsa($gp)
/* 0D50 */ or     $a0, $s0, $zero
/* 0D54 */ andi   $t4, $t3, 0xFFF7
/* 0D58 */ sh     $t4, 0x3B2($s1)
/* 0D5C */ lw     $t5, 0x0($t5)
/* 0D60 */ lw     $a1, 0x64($sp)
/* 0D64 */ addiu  $a2, $zero, 0x1
/* 0D68 */ lw     $t6, 0x0($t5)
/* 0D6C */ lw     $t9, 0x14($t6)  # gDLL_objfsa[4]
/* 0D70 */ jalr   $t9
/* 0D74 */ nop
/* 0D78 */ lbu    $t8, 0xE($s2)
/* 0D7C */ lw     $gp, 0x30($sp)
/* 0D80 */ or     $v0, $zero, $zero
/* 0D84 */ ori    $t0, $t8, 0x80
/* 0D88 */ b      .LFF0
/* 0D8C */ sb     $t0, 0xE($s2)
.LD90:
/* 0D90 */ lw     $a0, 0x54($sp)
.LD94:
/* 0D94 */ lwc1   $f18, 0xC($s0)
/* 0D98 */ lw     $at, GOT_ro($gp)
/* 0D9C */ lwc1   $f16, 0x68($a0)
/* 0DA0 */ lwc1   $f8, 0x14($s0)
/* 0DA4 */ lwc1   $f0, %lo(ro_0)($at)
/* 0DA8 */ sub.s  $f4, $f16, $f18
/* 0DAC */ lwc1   $f6, 0x70($a0)
/* 0DB0 */ lui    $at, 0x3E80
/* 0DB4 */ mtc1   $at, $f2
/* 0DB8 */ mul.s  $f20, $f4, $f0
/* 0DBC */ sub.s  $f10, $f6, $f8
/* 0DC0 */ lui    $at, 0xBE80
/* 0DC4 */ mul.s  $f14, $f10, $f0
/* 0DC8 */ c.lt.s $f2, $f20
/* 0DCC */ nop
/* 0DD0 */ bc1fl  .LDEC
/* 0DD4 */ mtc1   $at, $f0
/* 0DD8 */ lui    $at, 0xBE80
/* 0DDC */ mtc1   $at, $f0
/* 0DE0 */ b      .LE04
/* 0DE4 */ mov.s  $f20, $f2
/* 0DE8 */ mtc1   $at, $f0
.LDEC:
/* 0DEC */ nop
/* 0DF0 */ c.lt.s $f20, $f0
/* 0DF4 */ nop
/* 0DF8 */ bc1fl  .LE08
/* 0DFC */ c.lt.s $f2, $f14
/* 0E00 */ mov.s  $f20, $f0
.LE04:
/* 0E04 */ c.lt.s $f2, $f14
.LE08:
/* 0E08 */ nop
/* 0E0C */ bc1fl  .LE20
/* 0E10 */ c.lt.s $f14, $f0
/* 0E14 */ b      .LE30
/* 0E18 */ mov.s  $f14, $f2
/* 0E1C */ c.lt.s $f14, $f0
.LE20:
/* 0E20 */ nop
/* 0E24 */ bc1fl  .LE34
/* 0E28 */ lwc1   $f16, 0x24($s0)
/* 0E2C */ mov.s  $f14, $f0
.LE30:
/* 0E30 */ lwc1   $f16, 0x24($s0)
.LE34:
/* 0E34 */ lwc1   $f4, 0x2C($s0)
/* 0E38 */ add.s  $f18, $f16, $f20
/* 0E3C */ add.s  $f6, $f4, $f14
/* 0E40 */ swc1   $f18, 0x24($s0)
/* 0E44 */ swc1   $f6, 0x2C($s0)
.LE48:
/* 0E48 */ lw     $at, GOT_ro($gp)
/* 0E4C */ lwc1   $f8, 0x24($s0)
/* 0E50 */ lwc1   $f16, 0x2C($s0)
/* 0E54 */ lwc1   $f0, %lo(ro_4)($at)
/* 0E58 */ mul.s  $f10, $f8, $f0
/* 0E5C */ nop
/* 0E60 */ mul.s  $f18, $f16, $f0
/* 0E64 */ swc1   $f10, 0x24($s0)
/* 0E68 */ swc1   $f18, 0x2C($s0)
/* 0E6C */ lw     $t1, 0x64($sp)
/* 0E70 */ lw     $t2, 0x0($t1)
/* 0E74 */ ori    $t3, $t2, 0x4000
/* 0E78 */ sw     $t3, 0x0($t1)
/* 0E7C */ lwc1   $f6, 0x50($sp)
/* 0E80 */ lwc1   $f4, 0x24($s0)
/* 0E84 */ lwc1   $f10, 0x4C($sp)
/* 0E88 */ lwc1   $f8, 0x2C($s0)
/* 0E8C */ sub.s  $f20, $f4, $f6
/* 0E90 */ lw     $t9, GOT_arctan2Table($gp)
/* 0E94 */ sub.s  $f14, $f8, $f10
/* 0E98 */ mov.s  $f12, $f20
/* 0E9C */ jalr   $t9
/* 0EA0 */ swc1   $f14, 0x40($sp)
/* 0EA4 */ mul.s  $f16, $f20, $f20
/* 0EA8 */ lwc1   $f14, 0x40($sp)
/* 0EAC */ lw     $gp, 0x30($sp)
/* 0EB0 */ sh     $v0, 0x0($s0)
/* 0EB4 */ mul.s  $f18, $f14, $f14
/* 0EB8 */ lw     $t9, GOT_sqrtf($gp)
/* 0EBC */ jalr   $t9
/* 0EC0 */ add.s  $f12, $f16, $f18
/* 0EC4 */ lw     $gp, 0x30($sp)
/* 0EC8 */ or     $a0, $s0, $zero
/* 0ECC */ addiu  $a1, $zero, 0xA
/* 0ED0 */ lw     $at, GOT_ro($gp)
/* 0ED4 */ addiu  $a2, $zero, 0x1
/* 0ED8 */ addiu  $a3, $zero, -0x1
/* 0EDC */ lwc1   $f4, %lo(ro_8)($at)
/* 0EE0 */ mul.s  $f6, $f0, $f4
/* 0EE4 */ trunc.w.s $f8, $f6
/* 0EE8 */ mfc1   $t5, $f8
/* 0EEC */ nop
/* 0EF0 */ sh     $t5, 0x2($s0)
/* 0EF4 */ lw     $t9, GOT_objSetAttack($gp)
/* 0EF8 */ jalr   $t9
/* 0EFC */ nop
/* 0F00 */ lw     $t9, 0x54($s0)
/* 0F04 */ lw     $gp, 0x30($sp)
/* 0F08 */ addiu  $t6, $zero, 0xA
/* 0F0C */ sb     $t6, 0x5D($t9)
/* 0F10 */ lw     $t8, 0x54($s0)
/* 0F14 */ addiu  $t7, $zero, 0x1
/* 0F18 */ or     $a0, $s0, $zero
/* 0F1C */ sb     $t7, 0x5E($t8)
/* 0F20 */ lw     $t9, GOT_hitAddExtraObject($gp)
/* 0F24 */ jalr   $t9
/* 0F28 */ nop
/* 0F2C */ lw     $gp, 0x30($sp)
/* 0F30 */ or     $a0, $s0, $zero
/* 0F34 */ lw     $a1, 0x24($s0)
/* 0F38 */ lw     $t9, GOT_objMove($gp)
/* 0F3C */ lw     $a2, 0x28($s0)
/* 0F40 */ lw     $a3, 0x2C($s0)
/* 0F44 */ jalr   $t9
/* 0F48 */ nop
/* 0F4C */ lhu    $t0, 0x3E2($s1)
/* 0F50 */ lw     $gp, 0x30($sp)
/* 0F54 */ or     $a0, $s0, $zero
/* 0F58 */ mtc1   $t0, $f10
/* 0F5C */ lw     $a1, 0x3C($sp)
/* 0F60 */ bgez   $t0, .LF78
/* 0F64 */ cvt.s.w $f10, $f10
/* 0F68 */ lui    $at, 0x4F80
/* 0F6C */ mtc1   $at, $f16
/* 0F70 */ nop
/* 0F74 */ add.s  $f10, $f10, $f16
.LF78:
/* 0F78 */ lw     $t9, GOT_text($gp)
/* 0F7C */ mfc1   $a2, $f10
/* 0F80 */ addiu  $t9, $t9, %lo(ScorpionRobot_isInRange)
/* 0F84 */ jalr   $t9
/* 0F88 */ nop
/* 0F8C */ beqz   $v0, .LFD4
/* 0F90 */ lw     $gp, 0x30($sp)
/* 0F94 */ lw     $t2, GOT_gDLL_objfsa($gp)
/* 0F98 */ or     $a0, $s0, $zero
/* 0F9C */ lw     $a1, 0x64($sp)
/* 0FA0 */ lw     $t2, 0x0($t2)
/* 0FA4 */ addiu  $a2, $zero, 0x2
/* 0FA8 */ lw     $t3, 0x0($t2)
/* 0FAC */ lw     $t9, 0x14($t3)  # gDLL_objfsa[4]
/* 0FB0 */ jalr   $t9
/* 0FB4 */ nop
/* 0FB8 */ lbu    $t4, 0xE($s2)
/* 0FBC */ lw     $gp, 0x30($sp)
/* 0FC0 */ ori    $t5, $t4, 0x80
/* 0FC4 */ sb     $t5, 0xE($s2)
/* 0FC8 */ lw     $t7, 0x64($sp)
/* 0FCC */ lw     $t6, 0x3C($sp)
/* 0FD0 */ sw     $t6, 0x2C8($t7)
.LFD4:
/* 0FD4 */ lw     $t9, GOT_text($gp)
/* 0FD8 */ or     $a0, $s2, $zero
/* 0FDC */ addiu  $t9, $t9, %lo(ScorpionRobot_spinUp)
/* 0FE0 */ jalr   $t9
/* 0FE4 */ nop
/* 0FE8 */ lw     $gp, 0x30($sp)
/* 0FEC */ or     $v0, $zero, $zero
.LFF0:
/* 0FF0 */ lw     $ra, 0x34($sp)
/* 0FF4 */ ldc1   $f20, 0x18($sp)
/* 0FF8 */ lw     $s0, 0x24($sp)
/* 0FFC */ lw     $s1, 0x28($sp)
/* 1000 */ lw     $s2, 0x2C($sp)
/* 1004 */ jr     $ra
/* 1008 */ addiu  $sp, $sp, 0x60

# move state 1: stands still until the player is in range, then state 2
glabel ScorpionRobot_moveStateWait
/* 100C */ lui    $gp, 0x0
/* 1010 */ ori    $gp, $gp, 0x0
/* 1014 */ nop
/* 1018 */ addiu  $sp, $sp, -0x30
/* 101C */ sw     $ra, 0x1C($sp)
/* 1020 */ sw     $gp, 0x18($sp)
/* 1024 */ sw     $a0, 0x30($sp)
/* 1028 */ sw     $a1, 0x34($sp)
/* 102C */ sw     $a2, 0x38($sp)
/* 1030 */ lw     $t6, 0x30($sp)
/* 1034 */ lw     $t9, GOT_objGetPlayer($gp)
/* 1038 */ lw     $v1, 0xB8($t6)
/* 103C */ lw     $t7, 0x3F4($v1)
/* 1040 */ sw     $v1, 0x2C($sp)
/* 1044 */ jalr   $t9
/* 1048 */ sw     $t7, 0x28($sp)
/* 104C */ lw     $t8, 0x34($sp)
/* 1050 */ lw     $v1, 0x2C($sp)
/* 1054 */ lw     $gp, 0x18($sp)
/* 1058 */ sw     $v0, 0x24($sp)
/* 105C */ sb     $zero, 0x341($t8)
/* 1060 */ lhu    $t9, 0x3E2($v1)
/* 1064 */ lw     $a0, 0x30($sp)
/* 1068 */ or     $a1, $v0, $zero
/* 106C */ mtc1   $t9, $f4
/* 1070 */ lui    $at, 0x4F80
/* 1074 */ bgez   $t9, .L1088
/* 1078 */ cvt.s.w $f4, $f4
/* 107C */ mtc1   $at, $f6
/* 1080 */ nop
/* 1084 */ add.s  $f4, $f4, $f6
.L1088:
/* 1088 */ lw     $t9, GOT_text($gp)
/* 108C */ mfc1   $a2, $f4
/* 1090 */ addiu  $t9, $t9, %lo(ScorpionRobot_isInRange)
/* 1094 */ jalr   $t9
/* 1098 */ nop
/* 109C */ beqz   $v0, .L10E8
/* 10A0 */ lw     $gp, 0x18($sp)
/* 10A4 */ lw     $t0, GOT_gDLL_objfsa($gp)
/* 10A8 */ lw     $a0, 0x30($sp)
/* 10AC */ lw     $a1, 0x34($sp)
/* 10B0 */ lw     $t0, 0x0($t0)
/* 10B4 */ addiu  $a2, $zero, 0x2
/* 10B8 */ lw     $t1, 0x0($t0)
/* 10BC */ lw     $t9, 0x14($t1)  # gDLL_objfsa[4]
/* 10C0 */ jalr   $t9
/* 10C4 */ nop
/* 10C8 */ lw     $v1, 0x28($sp)
/* 10CC */ lw     $gp, 0x18($sp)
/* 10D0 */ lbu    $t3, 0xE($v1)
/* 10D4 */ ori    $t4, $t3, 0x80
/* 10D8 */ sb     $t4, 0xE($v1)
/* 10DC */ lw     $t6, 0x34($sp)
/* 10E0 */ lw     $t5, 0x24($sp)
/* 10E4 */ sw     $t5, 0x2C8($t6)
.L10E8:
/* 10E8 */ lw     $v1, 0x28($sp)
/* 10EC */ or     $v0, $zero, $zero
/* 10F0 */ sh     $zero, 0xA($v1)
/* 10F4 */ lw     $ra, 0x1C($sp)
/* 10F8 */ jr     $ra
/* 10FC */ addiu  $sp, $sp, 0x30

# move state 2: brakes, animation 0 with sound 0x6E4, then state 3
glabel ScorpionRobot_moveStateOpen
/* 1100 */ lui    $gp, 0x0
/* 1104 */ ori    $gp, $gp, 0x0
/* 1108 */ nop
/* 110C */ addiu  $sp, $sp, -0x38
/* 1110 */ sw     $s0, 0x28($sp)
/* 1114 */ or     $s0, $a0, $zero
/* 1118 */ sw     $ra, 0x34($sp)
/* 111C */ sw     $gp, 0x30($sp)
/* 1120 */ sw     $s1, 0x2C($sp)
/* 1124 */ sw     $a1, 0x3C($sp)
/* 1128 */ sw     $a2, 0x40($sp)
/* 112C */ lw     $v0, 0xB8($s0)
/* 1130 */ lw     $t7, 0x3C($sp)
/* 1134 */ addiu  $t6, $zero, 0x1
/* 1138 */ lw     $s1, 0x3F4($v0)
/* 113C */ sb     $t6, 0x341($t7)
/* 1140 */ lh     $t9, 0xE($s1)
/* 1144 */ bgez   $t9, .L11BC
/* 1148 */ nop
/* 114C */ lbu    $t0, 0xE($s1)
/* 1150 */ or     $a0, $s0, $zero
/* 1154 */ or     $a1, $zero, $zero
/* 1158 */ andi   $t1, $t0, 0xFF7F
/* 115C */ sb     $t1, 0xE($s1)
/* 1160 */ lw     $t9, GOT_objSetAnim($gp)
/* 1164 */ addiu  $a2, $zero, 0x0
/* 1168 */ or     $a3, $zero, $zero
/* 116C */ jalr   $t9
/* 1170 */ nop
/* 1174 */ lw     $gp, 0x30($sp)
/* 1178 */ or     $a0, $s0, $zero
/* 117C */ addiu  $a1, $zero, 0x6E4
/* 1180 */ lw     $at, GOT_ro($gp)
/* 1184 */ lw     $t2, GOT_gDLL_amsfx($gp)
/* 1188 */ addiu  $a2, $zero, 0x7F
/* 118C */ lwc1   $f4, %lo(ro_C)($at)
/* 1190 */ or     $a3, $zero, $zero
/* 1194 */ swc1   $f4, 0x0($s1)
/* 1198 */ lw     $t2, 0x0($t2)
/* 119C */ sw     $zero, 0x18($sp)
/* 11A0 */ sw     $zero, 0x14($sp)
/* 11A4 */ sw     $zero, 0x10($sp)
/* 11A8 */ lw     $t3, 0x0($t2)
/* 11AC */ lw     $t9, 0xC($t3)  # gDLL_amsfx[2]
/* 11B0 */ jalr   $t9
/* 11B4 */ nop
/* 11B8 */ lw     $gp, 0x30($sp)
.L11BC:
/* 11BC */ lw     $at, GOT_ro($gp)
/* 11C0 */ lwc1   $f6, 0x24($s0)
/* 11C4 */ lwc1   $f10, 0x2C($s0)
/* 11C8 */ lwc1   $f0, %lo(ro_10)($at)
/* 11CC */ or     $a0, $s0, $zero
/* 11D0 */ addiu  $a1, $zero, 0xA
/* 11D4 */ mul.s  $f8, $f6, $f0
/* 11D8 */ addiu  $a2, $zero, 0x1
/* 11DC */ addiu  $a3, $zero, -0x1
/* 11E0 */ mul.s  $f16, $f10, $f0
/* 11E4 */ swc1   $f8, 0x24($s0)
/* 11E8 */ swc1   $f16, 0x2C($s0)
/* 11EC */ lw     $t4, 0x3C($sp)
/* 11F0 */ lw     $t5, 0x0($t4)
/* 11F4 */ ori    $t6, $t5, 0x4000
/* 11F8 */ sw     $t6, 0x0($t4)
/* 11FC */ lh     $v0, 0x2($s0)
/* 1200 */ sra    $t7, $v0, 2
/* 1204 */ subu   $t8, $v0, $t7
/* 1208 */ sh     $t8, 0x2($s0)
/* 120C */ lw     $t9, GOT_objSetAttack($gp)
/* 1210 */ jalr   $t9
/* 1214 */ nop
/* 1218 */ lw     $t1, 0x54($s0)
/* 121C */ lw     $gp, 0x30($sp)
/* 1220 */ addiu  $t0, $zero, 0xA
/* 1224 */ sb     $t0, 0x5D($t1)
/* 1228 */ lw     $t3, 0x54($s0)
/* 122C */ addiu  $t2, $zero, 0x1
/* 1230 */ or     $a0, $s0, $zero
/* 1234 */ sb     $t2, 0x5E($t3)
/* 1238 */ lw     $t9, GOT_hitAddExtraObject($gp)
/* 123C */ jalr   $t9
/* 1240 */ nop
/* 1244 */ lw     $gp, 0x30($sp)
/* 1248 */ or     $a0, $s0, $zero
/* 124C */ lw     $a1, 0x24($s0)
/* 1250 */ lw     $t9, GOT_objMove($gp)
/* 1254 */ lw     $a2, 0x28($s0)
/* 1258 */ lw     $a3, 0x2C($s0)
/* 125C */ jalr   $t9
/* 1260 */ nop
/* 1264 */ lh     $t9, 0xA0($s0)
/* 1268 */ lw     $gp, 0x30($sp)
/* 126C */ lui    $at, 0x3F80
/* 1270 */ bnez   $t9, .L12C4
/* 1274 */ nop
/* 1278 */ mtc1   $at, $f18
/* 127C */ lwc1   $f4, 0x98($s0)
/* 1280 */ c.eq.s $f18, $f4
/* 1284 */ nop
/* 1288 */ bc1f   .L12C4
/* 128C */ nop
/* 1290 */ lw     $t5, GOT_gDLL_objfsa($gp)
/* 1294 */ or     $a0, $s0, $zero
/* 1298 */ lw     $a1, 0x3C($sp)
/* 129C */ lw     $t5, 0x0($t5)
/* 12A0 */ addiu  $a2, $zero, 0x3
/* 12A4 */ lw     $t6, 0x0($t5)
/* 12A8 */ lw     $t9, 0x14($t6)  # gDLL_objfsa[4]
/* 12AC */ jalr   $t9
/* 12B0 */ nop
/* 12B4 */ lbu    $t7, 0xE($s1)
/* 12B8 */ lw     $gp, 0x30($sp)
/* 12BC */ ori    $t8, $t7, 0x80
/* 12C0 */ sb     $t8, 0xE($s1)
.L12C4:
/* 12C4 */ lw     $t9, GOT_text($gp)
/* 12C8 */ or     $a0, $s1, $zero
/* 12CC */ addiu  $t9, $t9, %lo(ScorpionRobot_spinDown)
/* 12D0 */ jalr   $t9
/* 12D4 */ nop
/* 12D8 */ lw     $gp, 0x30($sp)
/* 12DC */ or     $v0, $zero, $zero
/* 12E0 */ lw     $ra, 0x34($sp)
/* 12E4 */ lw     $s0, 0x28($sp)
/* 12E8 */ lw     $s1, 0x2C($sp)
/* 12EC */ jr     $ra
/* 12F0 */ addiu  $sp, $sp, 0x38

# move state 3: turns to the target (animations 6, 7), now and then animation 3 and a shot (only a sound)
glabel ScorpionRobot_moveStateFight
/* 12F4 */ lui    $gp, 0x0
/* 12F8 */ ori    $gp, $gp, 0x0
/* 12FC */ nop
/* 1300 */ addiu  $sp, $sp, -0x40
/* 1304 */ sw     $s0, 0x28($sp)
/* 1308 */ or     $s0, $a0, $zero
/* 130C */ sw     $ra, 0x34($sp)
/* 1310 */ sw     $gp, 0x30($sp)
/* 1314 */ sw     $s1, 0x2C($sp)
/* 1318 */ sw     $a1, 0x44($sp)
/* 131C */ sw     $a2, 0x48($sp)
/* 1320 */ lw     $v1, 0xB8($s0)
/* 1324 */ lw     $t7, 0x44($sp)
/* 1328 */ addiu  $t6, $zero, 0x1
/* 132C */ lw     $s1, 0x3F4($v1)
/* 1330 */ sb     $t6, 0x341($t7)
/* 1334 */ lh     $t9, 0xE($s1)
/* 1338 */ bgez   $t9, .L134C
/* 133C */ nop
/* 1340 */ lbu    $t0, 0xE($s1)
/* 1344 */ andi   $t1, $t0, 0xFF7F
/* 1348 */ sb     $t1, 0xE($s1)
.L134C:
/* 134C */ lw     $at, GOT_ro($gp)
/* 1350 */ lwc1   $f4, 0x24($s0)
/* 1354 */ lwc1   $f8, 0x2C($s0)
/* 1358 */ lwc1   $f0, %lo(ro_14)($at)
/* 135C */ or     $a0, $s0, $zero
/* 1360 */ addiu  $a1, $zero, 0xA
/* 1364 */ mul.s  $f6, $f4, $f0
/* 1368 */ addiu  $a2, $zero, 0x1
/* 136C */ addiu  $a3, $zero, -0x1
/* 1370 */ mul.s  $f10, $f8, $f0
/* 1374 */ swc1   $f6, 0x24($s0)
/* 1378 */ swc1   $f10, 0x2C($s0)
/* 137C */ lw     $t2, 0x44($sp)
/* 1380 */ lw     $t3, 0x0($t2)
/* 1384 */ ori    $t4, $t3, 0x4000
/* 1388 */ sw     $t4, 0x0($t2)
/* 138C */ lh     $v0, 0x2($s0)
/* 1390 */ sra    $t5, $v0, 2
/* 1394 */ subu   $t6, $v0, $t5
/* 1398 */ sh     $t6, 0x2($s0)
/* 139C */ lw     $t9, GOT_objSetAttack($gp)
/* 13A0 */ sw     $v1, 0x3C($sp)
/* 13A4 */ jalr   $t9
/* 13A8 */ nop
/* 13AC */ lw     $t8, 0x54($s0)
/* 13B0 */ lw     $gp, 0x30($sp)
/* 13B4 */ addiu  $t7, $zero, 0xA
/* 13B8 */ sb     $t7, 0x5D($t8)
/* 13BC */ lw     $t0, 0x54($s0)
/* 13C0 */ addiu  $t9, $zero, 0x1
/* 13C4 */ or     $a0, $s0, $zero
/* 13C8 */ sb     $t9, 0x5E($t0)
/* 13CC */ lw     $t9, GOT_hitAddExtraObject($gp)
/* 13D0 */ jalr   $t9
/* 13D4 */ nop
/* 13D8 */ lw     $gp, 0x30($sp)
/* 13DC */ or     $a0, $s0, $zero
/* 13E0 */ lw     $a1, 0x24($s0)
/* 13E4 */ lw     $t9, GOT_objMove($gp)
/* 13E8 */ lw     $a2, 0x28($s0)
/* 13EC */ lw     $a3, 0x2C($s0)
/* 13F0 */ jalr   $t9
/* 13F4 */ nop
/* 13F8 */ lw     $t1, 0xC($s1)
/* 13FC */ lw     $gp, 0x30($sp)
/* 1400 */ or     $a0, $s0, $zero
/* 1404 */ sll    $t4, $t1, 18
/* 1408 */ bgezl  $t4, .L1434
/* 140C */ lh     $v0, 0xA0($s0)
/* 1410 */ lw     $t9, GOT_objSetAnim($gp)
/* 1414 */ or     $a1, $zero, $zero
/* 1418 */ lui    $a2, 0x3F80
/* 141C */ jalr   $t9
/* 1420 */ or     $a3, $zero, $zero
/* 1424 */ mtc1   $zero, $f16
/* 1428 */ lw     $gp, 0x30($sp)
/* 142C */ swc1   $f16, 0x0($s1)
/* 1430 */ lh     $v0, 0xA0($s0)
.L1434:
/* 1434 */ addiu  $at, $zero, 0x7
/* 1438 */ beq    $v0, $at, .L1448
/* 143C */ addiu  $at, $zero, 0x6
/* 1440 */ bne    $v0, $at, .L148C
/* 1444 */ nop
.L1448:
/* 1448 */ lh     $t2, 0x6($s1)
/* 144C */ lw     $at, GOT_ro($gp)
/* 1450 */ lh     $t5, 0x4($s1)
/* 1454 */ mtc1   $t2, $f4
/* 1458 */ lwc1   $f18, %lo(ro_18)($at)
/* 145C */ lwc1   $f10, 0x98($s0)
/* 1460 */ cvt.s.w $f6, $f4
/* 1464 */ mtc1   $t5, $f4
/* 1468 */ lh     $v0, 0xA0($s0)
/* 146C */ mul.s  $f8, $f18, $f6
/* 1470 */ cvt.s.w $f18, $f4
/* 1474 */ mul.s  $f16, $f8, $f10
/* 1478 */ add.s  $f6, $f18, $f16
/* 147C */ trunc.w.s $f8, $f6
/* 1480 */ mfc1   $t7, $f8
/* 1484 */ nop
/* 1488 */ sh     $t7, 0x0($s0)
.L148C:
/* 148C */ bnez   $v0, .L161C
/* 1490 */ lui    $at, 0x3F80
/* 1494 */ mtc1   $at, $f10
/* 1498 */ lwc1   $f4, 0x98($s0)
/* 149C */ lw     $t8, 0x44($sp)
/* 14A0 */ c.eq.s $f10, $f4
/* 14A4 */ nop
/* 14A8 */ bc1fl  .L1620
/* 14AC */ lw     $t2, 0x3C($sp)
/* 14B0 */ lw     $v0, 0x2C8($t8)
/* 14B4 */ beql   $v0, $zero, .L1620
/* 14B8 */ lw     $t2, 0x3C($sp)
/* 14BC */ lw     $t9, GOT_arctan2f($gp)
/* 14C0 */ lwc1   $f18, 0xC($s0)
/* 14C4 */ lwc1   $f16, 0xC($v0)
/* 14C8 */ lwc1   $f6, 0x14($s0)
/* 14CC */ lwc1   $f8, 0x14($v0)
/* 14D0 */ sub.s  $f12, $f18, $f16
/* 14D4 */ jalr   $t9
/* 14D8 */ sub.s  $f14, $f6, $f8
/* 14DC */ lw     $gp, 0x30($sp)
/* 14E0 */ sll    $a0, $v0, 16
/* 14E4 */ sra    $t9, $a0, 16
/* 14E8 */ or     $a0, $t9, $zero
/* 14EC */ lw     $t9, GOT_angleDiff($gp)
/* 14F0 */ lh     $t0, 0x0($s0)
/* 14F4 */ lh     $t1, 0x8($s1)
/* 14F8 */ jalr   $t9
/* 14FC */ addu   $a1, $t0, $t1
/* 1500 */ sll    $v1, $v0, 16
/* 1504 */ sra    $t3, $v1, 16
/* 1508 */ slti   $at, $t3, 0x2001
/* 150C */ lw     $gp, 0x30($sp)
/* 1510 */ bnez   $at, .L1528
/* 1514 */ or     $v1, $t3, $zero
/* 1518 */ addiu  $t4, $zero, -0x1
/* 151C */ addiu  $a1, $zero, 0x6
/* 1520 */ b      .L1544
/* 1524 */ sh     $t4, 0x6($s1)
.L1528:
/* 1528 */ slti   $at, $v1, -0x2000
/* 152C */ beqz   $at, .L1544
/* 1530 */ addiu  $a1, $zero, -0x1
/* 1534 */ addiu  $t2, $zero, 0x1
/* 1538 */ addiu  $a1, $zero, 0x7
/* 153C */ b      .L1544
/* 1540 */ sh     $t2, 0x6($s1)
.L1544:
/* 1544 */ addiu  $at, $zero, -0x1
/* 1548 */ beql   $a1, $at, .L15C0
/* 154C */ lhu    $t8, 0xC($s1)
/* 1550 */ lw     $at, GOT_ro($gp)
/* 1554 */ or     $a0, $s0, $zero
/* 1558 */ addiu  $a2, $zero, 0x0
/* 155C */ lwc1   $f10, %lo(ro_1C)($at)
/* 1560 */ or     $a3, $zero, $zero
/* 1564 */ swc1   $f10, 0x0($s1)
/* 1568 */ lh     $t5, 0x0($s0)
/* 156C */ sh     $t5, 0x4($s1)
/* 1570 */ lw     $t9, GOT_objSetAnim($gp)
/* 1574 */ jalr   $t9
/* 1578 */ nop
/* 157C */ lw     $gp, 0x30($sp)
/* 1580 */ sw     $zero, 0x10($sp)
/* 1584 */ sw     $zero, 0x14($sp)
/* 1588 */ lw     $t6, GOT_gDLL_amsfx($gp)
/* 158C */ sw     $zero, 0x18($sp)
/* 1590 */ or     $a0, $s0, $zero
/* 1594 */ lw     $t6, 0x0($t6)
/* 1598 */ addiu  $a1, $zero, 0x6E5
/* 159C */ addiu  $a2, $zero, 0x7F
/* 15A0 */ lw     $t7, 0x0($t6)
/* 15A4 */ or     $a3, $zero, $zero
/* 15A8 */ lw     $t9, 0xC($t7)  # gDLL_amsfx[2]
/* 15AC */ jalr   $t9
/* 15B0 */ nop
/* 15B4 */ b      .L161C
/* 15B8 */ lw     $gp, 0x30($sp)
/* 15BC */ lhu    $t8, 0xC($s1)
.L15C0:
/* 15C0 */ bnel   $t8, $zero, .L1620
/* 15C4 */ lw     $t2, 0x3C($sp)
/* 15C8 */ lw     $t9, GOT_mathRnd($gp)
/* 15CC */ addiu  $a0, $zero, 0x5A
/* 15D0 */ addiu  $a1, $zero, 0xD2
/* 15D4 */ jalr   $t9
/* 15D8 */ nop
/* 15DC */ lw     $gp, 0x30($sp)
/* 15E0 */ lbu    $t1, 0xE($s1)
/* 15E4 */ sh     $v0, 0xC($s1)
/* 15E8 */ lw     $at, GOT_ro($gp)
/* 15EC */ ori    $t3, $t1, 0x40
/* 15F0 */ sb     $t3, 0xE($s1)
/* 15F4 */ lwc1   $f4, %lo(ro_20)($at)
/* 15F8 */ or     $a0, $s0, $zero
/* 15FC */ addiu  $a1, $zero, 0x3
/* 1600 */ swc1   $f4, 0x0($s1)
/* 1604 */ lw     $t9, GOT_objSetAnim($gp)
/* 1608 */ addiu  $a2, $zero, 0x0
/* 160C */ or     $a3, $zero, $zero
/* 1610 */ jalr   $t9
/* 1614 */ nop
/* 1618 */ lw     $gp, 0x30($sp)
.L161C:
/* 161C */ lw     $t2, 0x3C($sp)
.L1620:
/* 1620 */ lw     $t4, 0x44($sp)
/* 1624 */ or     $a0, $s0, $zero
/* 1628 */ lhu    $t5, 0x3E2($t2)
/* 162C */ lui    $at, 0x4F80
/* 1630 */ lw     $a1, 0x2C8($t4)
/* 1634 */ mtc1   $t5, $f18
/* 1638 */ bgez   $t5, .L164C
/* 163C */ cvt.s.w $f16, $f18
/* 1640 */ mtc1   $at, $f6
/* 1644 */ nop
/* 1648 */ add.s  $f16, $f16, $f6
.L164C:
/* 164C */ lui    $at, 0x3FC0
/* 1650 */ mtc1   $at, $f8
/* 1654 */ lw     $t9, GOT_text($gp)
/* 1658 */ mul.s  $f10, $f16, $f8
/* 165C */ addiu  $t9, $t9, %lo(ScorpionRobot_isInRange)
/* 1660 */ mfc1   $a2, $f10
/* 1664 */ jalr   $t9
/* 1668 */ nop
/* 166C */ bnez   $v0, .L16B0
/* 1670 */ lw     $gp, 0x30($sp)
/* 1674 */ lw     $t6, GOT_gDLL_objfsa($gp)
/* 1678 */ or     $a0, $s0, $zero
/* 167C */ lw     $a1, 0x44($sp)
/* 1680 */ lw     $t6, 0x0($t6)
/* 1684 */ addiu  $a2, $zero, 0x4
/* 1688 */ lw     $t7, 0x0($t6)
/* 168C */ lw     $t9, 0x14($t7)  # gDLL_objfsa[4]
/* 1690 */ jalr   $t9
/* 1694 */ nop
/* 1698 */ lbu    $t0, 0xE($s1)
/* 169C */ lw     $gp, 0x30($sp)
/* 16A0 */ ori    $t1, $t0, 0x80
/* 16A4 */ sb     $t1, 0xE($s1)
/* 16A8 */ lw     $t3, 0x44($sp)
/* 16AC */ sw     $zero, 0x2C8($t3)
.L16B0:
/* 16B0 */ lw     $t9, GOT_text($gp)
/* 16B4 */ or     $a0, $s1, $zero
/* 16B8 */ addiu  $t9, $t9, %lo(ScorpionRobot_spinDown)
/* 16BC */ jalr   $t9
/* 16C0 */ nop
/* 16C4 */ lw     $gp, 0x30($sp)
/* 16C8 */ or     $v0, $zero, $zero
/* 16CC */ lw     $ra, 0x34($sp)
/* 16D0 */ lw     $s0, 0x28($sp)
/* 16D4 */ lw     $s1, 0x2C($sp)
/* 16D8 */ jr     $ra
/* 16DC */ addiu  $sp, $sp, 0x40

# move state 4: animation 2 with sound 0x6E4, then state 0
glabel ScorpionRobot_moveStateClose
/* 16E0 */ lui    $gp, 0x0
/* 16E4 */ ori    $gp, $gp, 0x0
/* 16E8 */ nop
/* 16EC */ addiu  $sp, $sp, -0x38
/* 16F0 */ sw     $s2, 0x2C($sp)
/* 16F4 */ sw     $s0, 0x24($sp)
/* 16F8 */ or     $s0, $a0, $zero
/* 16FC */ or     $s2, $a1, $zero
/* 1700 */ sw     $ra, 0x34($sp)
/* 1704 */ sw     $gp, 0x30($sp)
/* 1708 */ sw     $s1, 0x28($sp)
/* 170C */ sw     $a2, 0x40($sp)
/* 1710 */ lw     $v0, 0xB8($s0)
/* 1714 */ lw     $s1, 0x3F4($v0)
/* 1718 */ sb     $zero, 0x341($s2)
/* 171C */ lh     $t7, 0xE($s1)
/* 1720 */ bgez   $t7, .L1798
/* 1724 */ nop
/* 1728 */ lbu    $t8, 0xE($s1)
/* 172C */ or     $a0, $s0, $zero
/* 1730 */ addiu  $a1, $zero, 0x2
/* 1734 */ andi   $t9, $t8, 0xFF7F
/* 1738 */ sb     $t9, 0xE($s1)
/* 173C */ lw     $t9, GOT_objSetAnim($gp)
/* 1740 */ addiu  $a2, $zero, 0x0
/* 1744 */ or     $a3, $zero, $zero
/* 1748 */ jalr   $t9
/* 174C */ nop
/* 1750 */ lw     $gp, 0x30($sp)
/* 1754 */ or     $a0, $s0, $zero
/* 1758 */ addiu  $a1, $zero, 0x6E4
/* 175C */ lw     $at, GOT_ro($gp)
/* 1760 */ lw     $t0, GOT_gDLL_amsfx($gp)
/* 1764 */ addiu  $a2, $zero, 0x7F
/* 1768 */ lwc1   $f4, %lo(ro_24)($at)
/* 176C */ or     $a3, $zero, $zero
/* 1770 */ swc1   $f4, 0x0($s1)
/* 1774 */ lw     $t0, 0x0($t0)
/* 1778 */ sw     $zero, 0x18($sp)
/* 177C */ sw     $zero, 0x14($sp)
/* 1780 */ sw     $zero, 0x10($sp)
/* 1784 */ lw     $t1, 0x0($t0)
/* 1788 */ lw     $t9, 0xC($t1)  # gDLL_amsfx[2]
/* 178C */ jalr   $t9
/* 1790 */ nop
/* 1794 */ lw     $gp, 0x30($sp)
.L1798:
/* 1798 */ lw     $at, GOT_ro($gp)
/* 179C */ lwc1   $f6, 0x24($s0)
/* 17A0 */ lwc1   $f10, 0x2C($s0)
/* 17A4 */ lwc1   $f0, %lo(ro_28)($at)
/* 17A8 */ or     $a0, $s0, $zero
/* 17AC */ addiu  $a1, $zero, 0xA
/* 17B0 */ mul.s  $f8, $f6, $f0
/* 17B4 */ addiu  $a2, $zero, 0x1
/* 17B8 */ addiu  $a3, $zero, -0x1
/* 17BC */ mul.s  $f16, $f10, $f0
/* 17C0 */ swc1   $f8, 0x24($s0)
/* 17C4 */ swc1   $f16, 0x2C($s0)
/* 17C8 */ lw     $t2, 0x0($s2)
/* 17CC */ ori    $t3, $t2, 0x4000
/* 17D0 */ sw     $t3, 0x0($s2)
/* 17D4 */ lh     $v0, 0x2($s0)
/* 17D8 */ sra    $t4, $v0, 2
/* 17DC */ subu   $t5, $v0, $t4
/* 17E0 */ sh     $t5, 0x2($s0)
/* 17E4 */ lw     $t9, GOT_objSetAttack($gp)
/* 17E8 */ jalr   $t9
/* 17EC */ nop
/* 17F0 */ lw     $t7, 0x54($s0)
/* 17F4 */ lw     $gp, 0x30($sp)
/* 17F8 */ addiu  $t6, $zero, 0xA
/* 17FC */ sb     $t6, 0x5D($t7)
/* 1800 */ lw     $t0, 0x54($s0)
/* 1804 */ addiu  $t8, $zero, 0x1
/* 1808 */ or     $a0, $s0, $zero
/* 180C */ sb     $t8, 0x5E($t0)
/* 1810 */ lw     $t9, GOT_hitAddExtraObject($gp)
/* 1814 */ jalr   $t9
/* 1818 */ nop
/* 181C */ lw     $gp, 0x30($sp)
/* 1820 */ or     $a0, $s0, $zero
/* 1824 */ lw     $a1, 0x24($s0)
/* 1828 */ lw     $t9, GOT_objMove($gp)
/* 182C */ lw     $a2, 0x28($s0)
/* 1830 */ lw     $a3, 0x2C($s0)
/* 1834 */ jalr   $t9
/* 1838 */ nop
/* 183C */ lh     $t1, 0xA0($s0)
/* 1840 */ addiu  $at, $zero, 0x2
/* 1844 */ lw     $gp, 0x30($sp)
/* 1848 */ bne    $t1, $at, .L18A0
/* 184C */ lui    $at, 0x3F80
/* 1850 */ mtc1   $at, $f18
/* 1854 */ lwc1   $f4, 0x98($s0)
/* 1858 */ c.eq.s $f18, $f4
/* 185C */ nop
/* 1860 */ bc1f   .L18A0
/* 1864 */ nop
/* 1868 */ lw     $t9, GOT_gDLL_objfsa($gp)
/* 186C */ or     $a0, $s0, $zero
/* 1870 */ or     $a1, $s2, $zero
/* 1874 */ lw     $t9, 0x0($t9)
/* 1878 */ or     $a2, $zero, $zero
/* 187C */ lw     $t2, 0x0($t9)
/* 1880 */ lw     $t9, 0x14($t2)  # gDLL_objfsa[4]
/* 1884 */ jalr   $t9
/* 1888 */ nop
/* 188C */ lbu    $t4, 0xE($s1)
/* 1890 */ lw     $gp, 0x30($sp)
/* 1894 */ ori    $t5, $t4, 0x80
/* 1898 */ sb     $t5, 0xE($s1)
/* 189C */ sw     $zero, 0x2C8($s2)
.L18A0:
/* 18A0 */ lw     $t9, GOT_text($gp)
/* 18A4 */ or     $a0, $s1, $zero
/* 18A8 */ addiu  $t9, $t9, %lo(ScorpionRobot_spinUp)
/* 18AC */ jalr   $t9
/* 18B0 */ nop
/* 18B4 */ lw     $gp, 0x30($sp)
/* 18B8 */ or     $v0, $zero, $zero
/* 18BC */ lw     $ra, 0x34($sp)
/* 18C0 */ lw     $s0, 0x24($sp)
/* 18C4 */ lw     $s1, 0x28($sp)
/* 18C8 */ lw     $s2, 0x2C($sp)
/* 18CC */ jr     $ra
/* 18D0 */ addiu  $sp, $sp, 0x38

# move state 5: animation 4, then state 3
glabel ScorpionRobot_moveStateHurt
/* 18D4 */ lui    $gp, 0x0
/* 18D8 */ ori    $gp, $gp, 0x0
/* 18DC */ nop
/* 18E0 */ addiu  $sp, $sp, -0x28
/* 18E4 */ sw     $s0, 0x18($sp)
/* 18E8 */ or     $s0, $a0, $zero
/* 18EC */ sw     $ra, 0x24($sp)
/* 18F0 */ sw     $gp, 0x20($sp)
/* 18F4 */ sw     $s1, 0x1C($sp)
/* 18F8 */ sw     $a1, 0x2C($sp)
/* 18FC */ sw     $a2, 0x30($sp)
/* 1900 */ lw     $v0, 0xB8($s0)
/* 1904 */ lw     $t6, 0x2C($sp)
/* 1908 */ lw     $s1, 0x3F4($v0)
/* 190C */ sb     $zero, 0x341($t6)
/* 1910 */ lh     $t8, 0xE($s1)
/* 1914 */ bgez   $t8, .L1954
/* 1918 */ nop
/* 191C */ lbu    $t9, 0xE($s1)
/* 1920 */ or     $a0, $s0, $zero
/* 1924 */ addiu  $a1, $zero, 0x4
/* 1928 */ andi   $t0, $t9, 0xFF7F
/* 192C */ sb     $t0, 0xE($s1)
/* 1930 */ lw     $t9, GOT_objSetAnim($gp)
/* 1934 */ addiu  $a2, $zero, 0x0
/* 1938 */ or     $a3, $zero, $zero
/* 193C */ jalr   $t9
/* 1940 */ nop
/* 1944 */ lw     $gp, 0x20($sp)
/* 1948 */ lw     $at, GOT_ro($gp)
/* 194C */ lwc1   $f4, %lo(ro_2C)($at)
/* 1950 */ swc1   $f4, 0x0($s1)
.L1954:
/* 1954 */ lw     $t9, GOT_objSetAttack($gp)
/* 1958 */ or     $a0, $s0, $zero
/* 195C */ addiu  $a1, $zero, 0xA
/* 1960 */ addiu  $a2, $zero, 0x1
/* 1964 */ jalr   $t9
/* 1968 */ addiu  $a3, $zero, -0x1
/* 196C */ lw     $t2, 0x54($s0)
/* 1970 */ lw     $gp, 0x20($sp)
/* 1974 */ addiu  $t1, $zero, 0xA
/* 1978 */ sb     $t1, 0x5D($t2)
/* 197C */ lw     $t4, 0x54($s0)
/* 1980 */ addiu  $t3, $zero, 0x1
/* 1984 */ or     $a0, $s0, $zero
/* 1988 */ sb     $t3, 0x5E($t4)
/* 198C */ lw     $t9, GOT_hitAddExtraObject($gp)
/* 1990 */ jalr   $t9
/* 1994 */ nop
/* 1998 */ lh     $t5, 0xA0($s0)
/* 199C */ addiu  $at, $zero, 0x4
/* 19A0 */ lw     $gp, 0x20($sp)
/* 19A4 */ bne    $t5, $at, .L19F8
/* 19A8 */ lui    $at, 0x3F80
/* 19AC */ mtc1   $at, $f6
/* 19B0 */ lwc1   $f8, 0x98($s0)
/* 19B4 */ c.eq.s $f6, $f8
/* 19B8 */ nop
/* 19BC */ bc1f   .L19F8
/* 19C0 */ nop
/* 19C4 */ lw     $t6, GOT_gDLL_objfsa($gp)
/* 19C8 */ or     $a0, $s0, $zero
/* 19CC */ lw     $a1, 0x2C($sp)
/* 19D0 */ lw     $t6, 0x0($t6)
/* 19D4 */ addiu  $a2, $zero, 0x3
/* 19D8 */ lw     $t7, 0x0($t6)
/* 19DC */ lw     $t9, 0x14($t7)  # gDLL_objfsa[4]
/* 19E0 */ jalr   $t9
/* 19E4 */ nop
/* 19E8 */ lbu    $t0, 0xE($s1)
/* 19EC */ lw     $gp, 0x20($sp)
/* 19F0 */ ori    $t1, $t0, 0x80
/* 19F4 */ sb     $t1, 0xE($s1)
.L19F8:
/* 19F8 */ lw     $t9, GOT_text($gp)
/* 19FC */ or     $a0, $s1, $zero
/* 1A00 */ addiu  $t9, $t9, %lo(ScorpionRobot_spinDown)
/* 1A04 */ jalr   $t9
/* 1A08 */ nop
/* 1A0C */ lw     $gp, 0x20($sp)
/* 1A10 */ or     $v0, $zero, $zero
/* 1A14 */ lw     $ra, 0x24($sp)
/* 1A18 */ lw     $s0, 0x18($sp)
/* 1A1C */ lw     $s1, 0x1C($sp)
/* 1A20 */ jr     $ra
/* 1A24 */ addiu  $sp, $sp, 0x28

# move state 6: life 0; animation 5 while slowing down, then state 7
glabel ScorpionRobot_moveStateDie
/* 1A28 */ lui    $gp, 0x0
/* 1A2C */ ori    $gp, $gp, 0x0
/* 1A30 */ nop
/* 1A34 */ addiu  $sp, $sp, -0x28
/* 1A38 */ sw     $s1, 0x1C($sp)
/* 1A3C */ or     $s1, $a1, $zero
/* 1A40 */ sw     $ra, 0x24($sp)
/* 1A44 */ sw     $gp, 0x20($sp)
/* 1A48 */ sw     $s0, 0x18($sp)
/* 1A4C */ sw     $a2, 0x30($sp)
/* 1A50 */ lw     $v0, 0xB8($a0)
/* 1A54 */ lw     $s0, 0x3F4($v0)
/* 1A58 */ sb     $zero, 0x341($s1)
/* 1A5C */ lh     $t7, 0xE($s0)
/* 1A60 */ bgez   $t7, .L1AA4
/* 1A64 */ nop
/* 1A68 */ lbu    $t8, 0xE($s0)
/* 1A6C */ addiu  $a1, $zero, 0x5
/* 1A70 */ addiu  $a2, $zero, 0x0
/* 1A74 */ andi   $t9, $t8, 0xFF7F
/* 1A78 */ sb     $t9, 0xE($s0)
/* 1A7C */ lw     $t9, GOT_objSetAnim($gp)
/* 1A80 */ sw     $a0, 0x28($sp)
/* 1A84 */ or     $a3, $zero, $zero
/* 1A88 */ jalr   $t9
/* 1A8C */ nop
/* 1A90 */ lw     $gp, 0x20($sp)
/* 1A94 */ lw     $a0, 0x28($sp)
/* 1A98 */ lw     $at, GOT_ro($gp)
/* 1A9C */ lwc1   $f4, %lo(ro_30)($at)
/* 1AA0 */ swc1   $f4, 0x0($s0)
.L1AA4:
/* 1AA4 */ lw     $at, GOT_ro($gp)
/* 1AA8 */ lwc1   $f6, 0x24($a0)
/* 1AAC */ lwc1   $f10, 0x2C($a0)
/* 1AB0 */ lwc1   $f0, %lo(ro_34)($at)
/* 1AB4 */ mul.s  $f8, $f6, $f0
/* 1AB8 */ nop
/* 1ABC */ mul.s  $f16, $f10, $f0
/* 1AC0 */ swc1   $f8, 0x24($a0)
/* 1AC4 */ swc1   $f16, 0x2C($a0)
/* 1AC8 */ lw     $t0, 0x0($s1)
/* 1ACC */ ori    $t1, $t0, 0x4000
/* 1AD0 */ sw     $t1, 0x0($s1)
/* 1AD4 */ lh     $v0, 0x2($a0)
/* 1AD8 */ lw     $a3, 0x2C($a0)
/* 1ADC */ lw     $a2, 0x28($a0)
/* 1AE0 */ sra    $t2, $v0, 2
/* 1AE4 */ subu   $t3, $v0, $t2
/* 1AE8 */ sh     $t3, 0x2($a0)
/* 1AEC */ lw     $t9, GOT_objMove($gp)
/* 1AF0 */ lw     $a1, 0x24($a0)
/* 1AF4 */ sw     $a0, 0x28($sp)
/* 1AF8 */ jalr   $t9
/* 1AFC */ nop
/* 1B00 */ lw     $a0, 0x28($sp)
/* 1B04 */ addiu  $at, $zero, 0x5
/* 1B08 */ lw     $gp, 0x20($sp)
/* 1B0C */ lh     $t4, 0xA0($a0)
/* 1B10 */ bne    $t4, $at, .L1B64
/* 1B14 */ lui    $at, 0x3F80
/* 1B18 */ mtc1   $at, $f18
/* 1B1C */ lwc1   $f4, 0x98($a0)
/* 1B20 */ c.eq.s $f18, $f4
/* 1B24 */ nop
/* 1B28 */ bc1f   .L1B64
/* 1B2C */ nop
/* 1B30 */ lw     $t5, GOT_gDLL_objfsa($gp)
/* 1B34 */ or     $a1, $s1, $zero
/* 1B38 */ addiu  $a2, $zero, 0x7
/* 1B3C */ lw     $t5, 0x0($t5)
/* 1B40 */ lw     $t6, 0x0($t5)
/* 1B44 */ lw     $t9, 0x14($t6)  # gDLL_objfsa[4]
/* 1B48 */ jalr   $t9
/* 1B4C */ nop
/* 1B50 */ lbu    $t8, 0xE($s0)
/* 1B54 */ lw     $gp, 0x20($sp)
/* 1B58 */ ori    $t0, $t8, 0x80
/* 1B5C */ sb     $t0, 0xE($s0)
/* 1B60 */ sw     $zero, 0x2C8($s1)
.L1B64:
/* 1B64 */ lw     $t9, GOT_text($gp)
/* 1B68 */ or     $a0, $s0, $zero
/* 1B6C */ addiu  $t9, $t9, %lo(ScorpionRobot_spinDown)
/* 1B70 */ jalr   $t9
/* 1B74 */ nop
/* 1B78 */ lw     $gp, 0x20($sp)
/* 1B7C */ or     $v0, $zero, $zero
/* 1B80 */ lw     $ra, 0x24($sp)
/* 1B84 */ lw     $s0, 0x18($sp)
/* 1B88 */ lw     $s1, 0x1C($sp)
/* 1B8C */ jr     $ra
/* 1B90 */ addiu  $sp, $sp, 0x28

# move state 7: item, particles, game bit, message to all, fades out
glabel ScorpionRobot_moveStateDead
/* 1B94 */ lui    $gp, 0x0
/* 1B98 */ ori    $gp, $gp, 0x0
/* 1B9C */ nop
/* 1BA0 */ addiu  $sp, $sp, -0x38
/* 1BA4 */ sw     $s0, 0x20($sp)
/* 1BA8 */ or     $s0, $a0, $zero
/* 1BAC */ sw     $ra, 0x2C($sp)
/* 1BB0 */ sw     $gp, 0x28($sp)
/* 1BB4 */ sw     $s1, 0x24($sp)
/* 1BB8 */ sw     $a1, 0x3C($sp)
/* 1BBC */ sw     $a2, 0x40($sp)
/* 1BC0 */ lw     $v0, 0xB8($s0)
/* 1BC4 */ lw     $t7, 0x3C($sp)
/* 1BC8 */ addiu  $t6, $zero, 0x3
/* 1BCC */ lw     $s1, 0x3F4($v0)
/* 1BD0 */ sb     $t6, 0x341($t7)
/* 1BD4 */ lh     $t9, 0xE($s1)
/* 1BD8 */ bgez   $t9, .L1CAC
/* 1BDC */ nop
/* 1BE0 */ lbu    $t0, 0xE($s1)
/* 1BE4 */ lw     $t2, GOT_gDLL_baddiecontrol($gp)
/* 1BE8 */ or     $a0, $s0, $zero
/* 1BEC */ andi   $t1, $t0, 0xFF7F
/* 1BF0 */ sb     $t1, 0xE($s1)
/* 1BF4 */ lw     $t2, 0x0($t2)
/* 1BF8 */ lh     $a1, 0x3E0($v0)
/* 1BFC */ sw     $v0, 0x34($sp)
/* 1C00 */ lw     $t3, 0x0($t2)
/* 1C04 */ addiu  $a2, $zero, -0x1
/* 1C08 */ or     $a3, $zero, $zero
/* 1C0C */ lw     $t9, 0x4C($t3)  # gDLL_baddiecontrol[18]
/* 1C10 */ jalr   $t9
/* 1C14 */ nop
/* 1C18 */ lw     $gp, 0x28($sp)
/* 1C1C */ sw     $zero, 0x10($sp)
/* 1C20 */ or     $a0, $s0, $zero
/* 1C24 */ lw     $t4, GOT_gDLL_objfsa($gp)
/* 1C28 */ lw     $a1, 0x3C($sp)
/* 1C2C */ addiu  $a2, $zero, 0x3C
/* 1C30 */ lw     $t4, 0x0($t4)
/* 1C34 */ addiu  $a3, $zero, 0xA
/* 1C38 */ lw     $t5, 0x0($t4)
/* 1C3C */ lw     $t9, 0x58($t5)  # gDLL_objfsa[21]
/* 1C40 */ jalr   $t9
/* 1C44 */ nop
/* 1C48 */ lw     $v0, 0x34($sp)
/* 1C4C */ lw     $gp, 0x28($sp)
/* 1C50 */ addiu  $a1, $zero, 0x1
/* 1C54 */ sb     $zero, 0x3B4($v0)
/* 1C58 */ lw     $t9, GOT_bitTableSet($gp)
/* 1C5C */ lh     $a0, 0x39C($v0)
/* 1C60 */ jalr   $t9
/* 1C64 */ nop
/* 1C68 */ lw     $t6, 0x4C($s0)
/* 1C6C */ lw     $gp, 0x28($sp)
/* 1C70 */ bnez   $t6, .L1C8C
/* 1C74 */ nop
/* 1C78 */ lw     $t9, GOT_objFreeObject($gp)
/* 1C7C */ or     $a0, $s0, $zero
/* 1C80 */ jalr   $t9
/* 1C84 */ nop
/* 1C88 */ lw     $gp, 0x28($sp)
.L1C8C:
/* 1C8C */ lw     $t9, GOT_objSendMessageToAll($gp)
/* 1C90 */ or     $a0, $zero, $zero
/* 1C94 */ addiu  $a1, $zero, 0x3
/* 1C98 */ or     $a2, $s0, $zero
/* 1C9C */ lui    $a3, 0xE
/* 1CA0 */ jalr   $t9
/* 1CA4 */ sw     $s0, 0x10($sp)
/* 1CA8 */ lw     $gp, 0x28($sp)
.L1CAC:
/* 1CAC */ lw     $v1, GOT_D_8008C950($gp)
/* 1CB0 */ lbu    $v0, 0x36($s0)
/* 1CB4 */ lbu    $v1, 0x0($v1)
/* 1CB8 */ sll    $t7, $v1, 2
/* 1CBC */ subu   $t7, $t7, $v1
/* 1CC0 */ slt    $at, $v0, $t7
/* 1CC4 */ bnez   $at, .L1CD4
/* 1CC8 */ subu   $t8, $v0, $t7
/* 1CCC */ b      .L1CD8
/* 1CD0 */ sb     $t8, 0x36($s0)
.L1CD4:
/* 1CD4 */ sb     $zero, 0x36($s0)
.L1CD8:
/* 1CD8 */ lw     $t9, GOT_text($gp)
/* 1CDC */ or     $a0, $s1, $zero
/* 1CE0 */ addiu  $t9, $t9, %lo(ScorpionRobot_spinDown)
/* 1CE4 */ jalr   $t9
/* 1CE8 */ nop
/* 1CEC */ lw     $gp, 0x28($sp)
/* 1CF0 */ or     $v0, $zero, $zero
/* 1CF4 */ lw     $ra, 0x2C($sp)
/* 1CF8 */ lw     $s0, 0x20($sp)
/* 1CFC */ lw     $s1, 0x24($sp)
/* 1D00 */ jr     $ra
/* 1D04 */ addiu  $sp, $sp, 0x38

# only logic state: returns 0
glabel ScorpionRobot_stateEmpty
/* 1D08 */ sw     $a0, 0x0($sp)
/* 1D0C */ sw     $a1, 0x4($sp)
/* 1D10 */ sw     $a2, 0x8($sp)
/* 1D14 */ or     $v0, $zero, $zero
/* 1D18 */ jr     $ra
/* 1D1C */ nop

dll_rodata
ro_0:
    .word 0x3CA3D70A  # 0.02f
ro_4:
    .word 0x3F7851EC  # 0.97f
ro_8:
    .word 0x461C4000  # 10000f
ro_C:
    .word 0x3CA3D70A  # 0.02f
ro_10:
    .word 0x3F7851EC  # 0.97f
ro_14:
    .word 0x3F59999A  # 0.85f
ro_18:
    .word 0x45AAAAAB  # 5461.33f
ro_1C:
    .word 0x3D23D70A  # 0.04f
ro_20:
    .word 0x3D23D70A  # 0.04f
ro_24:
    .word 0x3C23D70A  # 0.01f
ro_28:
    .word 0x3F7851EC  # 0.97f
ro_2C:
    .word 0x3CA3D70A  # 0.02f
ro_30:
    .word 0x3B89A027  # 0.0042f
ro_34:
    .word 0x3F7851EC  # 0.97f
    .word 0x00000000
    .word 0x00000000

dll_data
data_0:
    .word 0xFFFFFFFF
    .word 0xFFFFFFFF
    .word 0xFFFFFFFF
    .word 0xFFFFFFFF
    .word 0xFFFFFFFF
    .word 0xFFFFFFFF
    .word 0xFFFF0000
data_1C:
    .word 0x025B025C
    .word 0x03750376
data_24:
    .word 0x00000002
data_28:
    .word 0x02060167
    .word 0x01650206

dll_bss
bss_0: .space 0x20
bss_20: .space 0x10
