# DLL 53 (id 0x35): movelib ("MOVELIB LOADED")
# text 0x2100, rodata 0x150, data 0x20, bss 0x0
.include "dll.inc"

dll_header 13, 1, 1
dll_ctor   movelib_ctor
dll_dtor   movelib_dtor
dll_export movelibLookAround  # 0
dll_export movelibSetLookTarget  # 1
dll_export movelibLookInit  # 2
dll_export movelibLookUpdatePlace  # 3
dll_export movelibSequenceTurnToPlayer  # 4
dll_export movelibSetLookTimes  # 5
dll_export movelibSetJointLimits  # 6
dll_export movelibPlaceAtTag  # 7
dll_export movelibGetTagDistance  # 8
dll_export movelibPlaceAtTagFacing  # 9
dll_export movelibMoveTo  # 10
dll_export movelibMoveAlongCurve  # 11
dll_export movelibGetVertex  # 12
dll_header_end

dll_got
got_import objGetSpineJoints, 0x10
got_import objGetAngleTo, 0x14
got_import objAimJoints, 0x18
got_import objEaseJoints, 0x1C
got_import objSetAnim, 0x20
got_import objSetBlendTime, 0x24
got_import jointChangesLoad, 0x28
got_import objGetPlayer, 0x2C
got_import objFillJointTurns, 0x30
got_import objRelaxJoints, 0x34
got_import objFindNearestInGroup, 0x38
got_import sqrtf, 0x3C
got_import D_8008C950, 0x40
got_import mathRnd, 0x44
got_import objAimJointsBackwards, 0x48
got_func   movelibSetJointLimits, 0x4C
got_import objGetAttachPoint, 0x50
got_import vec3fRotate, 0x54
got_import objAdvanceAnim, 0x58
got_import objFindJoint, 0x5C
got_import gDLL_camcontrol, 0x60
got_import hitTrackHeightNearest, 0x64
got_import guNormalize, 0x68
got_import D_8008C958, 0x6C
got_import objMove, 0x70
got_import arctan2f, 0x74
got_import sinCosF_B, 0x78
got_import objCalcAnimSpeed, 0x7C
got_import gDLL_curves, 0x80
got_import curveMoveAdvance, 0x84
got_import vec3fRotateYpr, 0x88
got_import curveEvalHermite, 0x8C
got_import objFindNearestInGroupTo, 0x90
got_import atan2s, 0x94
got_import bcopy, 0x98
got_import mtxfTransformPoint, 0x9C
got_import D_80092A70, 0xA0
got_import D_80092A74, 0xA4
dll_gp_relocs
    .word movelibTurnToTalk
    .word movelibTurnToTalkStep
    .word movelibLookAround
    .word movelibLookInit
    .word movelibLookUpdatePlace
    .word movelibSequenceTurnToPlayer
    .word movelibSequenceEnd
    .word movelibMoveTo
    .word movelibMoveAlongCurve
    .word movelibStartCurve
    .word movelibAdvanceCurve
    .word movelibMoveOnHermite
    .word movelibHermiteLength
    .word movelibPlaceAtTag
    .word movelibPlaceAtTagFacing
    .word movelibGetTagDistance
    .word movelibSetJointLimits
    .word movelibGetVertex
dll_data_relocs
dll_got_end

dll_text

glabel movelib_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel movelib_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# Turns head and then body to an object, with left and right turning animations.
glabel movelibTurnToTalk
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x40
/* 0028 */ sw     $s0, 0x24($sp)
/* 002C */ or     $s0, $a3, $zero
/* 0030 */ sw     $ra, 0x2C($sp)
/* 0034 */ sw     $gp, 0x28($sp)
/* 0038 */ sw     $a0, 0x40($sp)
/* 003C */ sw     $a1, 0x44($sp)
/* 0040 */ sw     $a2, 0x48($sp)
/* 0044 */ lw     $t9, GOT_objGetSpineJoints($gp)
/* 0048 */ jalr   $t9
/* 004C */ nop
/* 0050 */ lw     $a1, 0x44($sp)
/* 0054 */ sw     $v0, 0x34($sp)
/* 0058 */ lw     $gp, 0x28($sp)
/* 005C */ lw     $v1, 0x54($a1)
/* 0060 */ lui    $at, 0x41F0
/* 0064 */ beql   $v1, $zero, .LC8
/* 0068 */ mtc1   $at, $f0
/* 006C */ lbu    $v0, 0x5A($v1)
/* 0070 */ andi   $t6, $v0, 0x2
/* 0074 */ beqz   $t6, .LA0
/* 0078 */ andi   $t8, $v0, 0x1
/* 007C */ lh     $t7, 0x56($v1)
/* 0080 */ lui    $at, 0x4080
/* 0084 */ mtc1   $at, $f8
/* 0088 */ mtc1   $t7, $f4
/* 008C */ nop
/* 0090 */ cvt.s.w $f6, $f4
/* 0094 */ mul.s  $f0, $f6, $f8
/* 0098 */ b      .LCC
/* 009C */ nop
.LA0:
/* 00A0 */ beqz   $t8, .LB8
/* 00A4 */ lui    $at, 0x41F0
/* 00A8 */ lh     $t9, 0x52($v1)
/* 00AC */ mtc1   $t9, $f10
/* 00B0 */ b      .LCC
/* 00B4 */ cvt.s.w $f0, $f10
.LB8:
/* 00B8 */ mtc1   $at, $f0
/* 00BC */ b      .LCC
/* 00C0 */ nop
/* 00C4 */ mtc1   $at, $f0
.LC8:
/* 00C8 */ nop
.LCC:
/* 00CC */ lw     $t9, GOT_objGetAngleTo($gp)
/* 00D0 */ lw     $a0, 0x40($sp)
/* 00D4 */ or     $a2, $zero, $zero
/* 00D8 */ jalr   $t9
/* 00DC */ swc1   $f0, 0x38($sp)
/* 00E0 */ lbu    $t2, 0x4A9($s0)
/* 00E4 */ sll    $t0, $v0, 16
/* 00E8 */ sra    $t1, $t0, 16
/* 00EC */ andi   $t3, $t2, 0x8
/* 00F0 */ or     $t0, $t1, $zero
/* 00F4 */ lw     $gp, 0x28($sp)
/* 00F8 */ beqz   $t3, .L108
/* 00FC */ lwc1   $f0, 0x38($sp)
/* 0100 */ b      .L10C
/* 0104 */ or     $a3, $zero, $zero
.L108:
/* 0108 */ addiu  $a3, $s0, 0x1C
.L10C:
/* 010C */ addiu  $t4, $s0, 0x454
/* 0110 */ addiu  $t5, $zero, 0x8
/* 0114 */ lw     $t9, GOT_objAimJoints($gp)
/* 0118 */ sw     $t5, 0x18($sp)
/* 011C */ sw     $t4, 0x10($sp)
/* 0120 */ swc1   $f0, 0x14($sp)
/* 0124 */ lh     $t6, 0x4A4($s0)
/* 0128 */ sh     $t0, 0x3E($sp)
/* 012C */ lw     $a0, 0x40($sp)
/* 0130 */ lw     $a1, 0x44($sp)
/* 0134 */ addiu  $a2, $s0, 0x10
/* 0138 */ jalr   $t9
/* 013C */ sw     $t6, 0x1C($sp)
/* 0140 */ sh     $v0, 0x3C($sp)
/* 0144 */ lbu    $v1, 0x4A9($s0)
/* 0148 */ lw     $gp, 0x28($sp)
/* 014C */ lh     $t0, 0x3E($sp)
/* 0150 */ andi   $t7, $v1, 0x8
/* 0154 */ bnez   $t7, .L188
/* 0158 */ lw     $a0, 0x40($sp)
/* 015C */ lw     $t9, GOT_objEaseJoints($gp)
/* 0160 */ lbu    $a2, 0x4A8($s0)
/* 0164 */ sh     $t0, 0x3E($sp)
/* 0168 */ lw     $a1, 0x34($sp)
/* 016C */ jalr   $t9
/* 0170 */ addiu  $a3, $s0, 0x1C
/* 0174 */ lw     $gp, 0x28($sp)
/* 0178 */ lh     $t0, 0x3E($sp)
/* 017C */ sltiu  $t8, $v0, 0x1
/* 0180 */ sw     $t8, 0x490($s0)
/* 0184 */ lbu    $v1, 0x4A9($s0)
.L188:
/* 0188 */ andi   $t9, $v1, 0x2
/* 018C */ beqz   $t9, .L1B0
/* 0190 */ sw     $zero, 0x490($s0)
/* 0194 */ lh     $t1, 0x3C($sp)
/* 0198 */ lw     $t2, 0x48($sp)
/* 019C */ or     $v0, $zero, $zero
/* 01A0 */ beql   $t1, $zero, .L1B4
/* 01A4 */ lw     $t3, 0x490($s0)
/* 01A8 */ b      .L3A0
/* 01AC */ sw     $zero, 0x0($t2)
.L1B0:
/* 01B0 */ lw     $t3, 0x490($s0)
.L1B4:
/* 01B4 */ lw     $v1, 0x48($sp)
/* 01B8 */ bnel   $t3, $zero, .L208
/* 01BC */ lw     $v0, 0x0($v1)
/* 01C0 */ lh     $v0, 0x4A6($s0)
/* 01C4 */ negu   $t4, $v0
/* 01C8 */ slt    $at, $t4, $t0
/* 01CC */ beqz   $at, .L204
/* 01D0 */ slt    $at, $t0, $v0
/* 01D4 */ beql   $at, $zero, .L208
/* 01D8 */ lw     $v0, 0x0($v1)
/* 01DC */ lw     $at, GOT_ro($gp)
/* 01E0 */ lw     $t5, 0x50($sp)
/* 01E4 */ lwc1   $f16, %lo(ro_134)($at)
/* 01E8 */ swc1   $f16, 0x0($t5)
/* 01EC */ lw     $t6, 0x48($sp)
/* 01F0 */ sw     $zero, 0x0($t6)
/* 01F4 */ lh     $v0, 0x3C($sp)
/* 01F8 */ sltiu  $t7, $v0, 0x1
/* 01FC */ b      .L3A0
/* 0200 */ or     $v0, $t7, $zero
.L204:
/* 0204 */ lw     $v0, 0x0($v1)
.L208:
/* 0208 */ lh     $t8, 0x3C($sp)
/* 020C */ bnez   $v0, .L238
/* 0210 */ nop
/* 0214 */ beqz   $t8, .L238
/* 0218 */ nop
/* 021C */ lw     $at, GOT_ro($gp)
/* 0220 */ addiu  $t9, $zero, 0x1
/* 0224 */ sw     $t9, 0x0($v1)
/* 0228 */ lw     $t1, 0x50($sp)
/* 022C */ lwc1   $f18, %lo(ro_138)($at)
/* 0230 */ b      .L39C
/* 0234 */ swc1   $f18, 0x0($t1)
.L238:
/* 0238 */ beql   $v0, $zero, .L3A0
/* 023C */ addiu  $v0, $zero, 0x1
/* 0240 */ blez   $t0, .L290
/* 0244 */ lw     $a0, 0x40($sp)
/* 0248 */ lw     $t2, 0x54($sp)
/* 024C */ lh     $t3, 0xA0($a0)
/* 0250 */ lh     $a1, 0x2($t2)
/* 0254 */ beq    $t3, $a1, .L290
/* 0258 */ nop
/* 025C */ lw     $t9, GOT_objSetAnim($gp)
/* 0260 */ addiu  $a2, $zero, 0x0
/* 0264 */ or     $a3, $zero, $zero
/* 0268 */ jalr   $t9
/* 026C */ sh     $t0, 0x3E($sp)
/* 0270 */ lw     $gp, 0x28($sp)
/* 0274 */ lw     $a0, 0x40($sp)
/* 0278 */ addiu  $a1, $zero, 0x1E
/* 027C */ lw     $t9, GOT_objSetBlendTime($gp)
/* 0280 */ jalr   $t9
/* 0284 */ nop
/* 0288 */ lw     $gp, 0x28($sp)
/* 028C */ lh     $t0, 0x3E($sp)
.L290:
/* 0290 */ bgez   $t0, .L2E4
/* 0294 */ lw     $a0, 0x40($sp)
/* 0298 */ lw     $t4, 0x54($sp)
/* 029C */ lh     $t5, 0xA0($a0)
/* 02A0 */ lh     $a1, 0x0($t4)
/* 02A4 */ beql   $t5, $a1, .L2E8
/* 02A8 */ lh     $t6, 0x3C($sp)
/* 02AC */ lw     $t9, GOT_objSetAnim($gp)
/* 02B0 */ addiu  $a2, $zero, 0x0
/* 02B4 */ or     $a3, $zero, $zero
/* 02B8 */ jalr   $t9
/* 02BC */ sh     $t0, 0x3E($sp)
/* 02C0 */ lw     $gp, 0x28($sp)
/* 02C4 */ lw     $a0, 0x40($sp)
/* 02C8 */ addiu  $a1, $zero, 0x1E
/* 02CC */ lw     $t9, GOT_objSetBlendTime($gp)
/* 02D0 */ jalr   $t9
/* 02D4 */ nop
/* 02D8 */ lw     $gp, 0x28($sp)
/* 02DC */ lh     $t0, 0x3E($sp)
/* 02E0 */ lw     $a0, 0x40($sp)
.L2E4:
/* 02E4 */ lh     $t6, 0x3C($sp)
.L2E8:
/* 02E8 */ bnez   $t6, .L328
/* 02EC */ nop
/* 02F0 */ blez   $t0, .L314
/* 02F4 */ addiu  $at, $zero, 0x14
/* 02F8 */ addiu  $at, $zero, 0x14
/* 02FC */ div    $zero, $t0, $at
/* 0300 */ mflo   $t7
/* 0304 */ sll    $t8, $t7, 16
/* 0308 */ sra    $t9, $t8, 16
/* 030C */ b      .L364
/* 0310 */ or     $t0, $t9, $zero
.L314:
/* 0314 */ div    $zero, $t0, $at
/* 0318 */ mflo   $t1
/* 031C */ sll    $t2, $t1, 16
/* 0320 */ b      .L364
/* 0324 */ sra    $t0, $t2, 16
.L328:
/* 0328 */ blez   $t0, .L34C
/* 032C */ addiu  $at, $zero, 0x14
/* 0330 */ addiu  $t0, $t0, -0x500
/* 0334 */ addiu  $at, $zero, 0x14
/* 0338 */ div    $zero, $t0, $at
/* 033C */ mflo   $t4
/* 0340 */ sll    $t5, $t4, 16
/* 0344 */ b      .L364
/* 0348 */ sra    $t0, $t5, 16
.L34C:
/* 034C */ addiu  $t0, $t0, 0x500
/* 0350 */ div    $zero, $t0, $at
/* 0354 */ mflo   $t7
/* 0358 */ sll    $t8, $t7, 16
/* 035C */ sra    $t9, $t8, 16
/* 0360 */ or     $t0, $t9, $zero
.L364:
/* 0364 */ lh     $t1, 0x0($a0)
/* 0368 */ negu   $a3, $t0
/* 036C */ addu   $t2, $t1, $t0
/* 0370 */ bltz   $t0, .L380
/* 0374 */ sh     $t2, 0x0($a0)
/* 0378 */ b      .L380
/* 037C */ or     $a3, $t0, $zero
.L380:
/* 0380 */ mtc1   $a3, $f4
/* 0384 */ lw     $at, GOT_ro($gp)
/* 0388 */ lw     $t3, 0x50($sp)
/* 038C */ cvt.s.w $f6, $f4
/* 0390 */ lwc1   $f8, %lo(ro_13C)($at)
/* 0394 */ div.s  $f10, $f6, $f8
/* 0398 */ swc1   $f10, 0x0($t3)
.L39C:
/* 039C */ addiu  $v0, $zero, 0x1
.L3A0:
/* 03A0 */ lw     $ra, 0x2C($sp)
/* 03A4 */ lw     $s0, 0x24($sp)
/* 03A8 */ addiu  $sp, $sp, 0x40
/* 03AC */ jr     $ra
/* 03B0 */ nop

# Steps of the turn: start, turn, end.
glabel movelibTurnToTalkStep
/* 03B4 */ lui    $gp, 0x0
/* 03B8 */ ori    $gp, $gp, 0x0
/* 03BC */ nop
/* 03C0 */ addiu  $sp, $sp, -0x30
/* 03C4 */ sw     $s0, 0x24($sp)
/* 03C8 */ or     $s0, $a2, $zero
/* 03CC */ sw     $ra, 0x2C($sp)
/* 03D0 */ sw     $gp, 0x28($sp)
/* 03D4 */ sw     $a0, 0x30($sp)
/* 03D8 */ sw     $a1, 0x34($sp)
/* 03DC */ sw     $a3, 0x3C($sp)
/* 03E0 */ lw     $t9, GOT_objGetSpineJoints($gp)
/* 03E4 */ jalr   $t9
/* 03E8 */ nop
/* 03EC */ lbu    $v1, 0x498($s0)
/* 03F0 */ addiu  $at, $zero, 0x2
/* 03F4 */ lw     $gp, 0x28($sp)
/* 03F8 */ beq    $v1, $at, .L44C
/* 03FC */ or     $a1, $v0, $zero
/* 0400 */ addiu  $at, $zero, 0x3
/* 0404 */ beq    $v1, $at, .L428
/* 0408 */ addiu  $at, $zero, 0x6
/* 040C */ beq    $v1, $at, .L490
/* 0410 */ addiu  $t0, $zero, 0x7
/* 0414 */ addiu  $at, $zero, 0x7
/* 0418 */ beq    $v1, $at, .L494
/* 041C */ nop
/* 0420 */ b      .L4A4
/* 0424 */ lw     $t1, 0x34($sp)
.L428:
/* 0428 */ lw     $t9, GOT_jointChangesLoad($gp)
/* 042C */ lw     $a0, 0x30($sp)
/* 0430 */ lbu    $a2, 0x4A8($s0)
/* 0434 */ jalr   $t9
/* 0438 */ addiu  $a3, $s0, 0x1C
/* 043C */ lw     $gp, 0x28($sp)
/* 0440 */ addiu  $t6, $zero, 0x2
/* 0444 */ sw     $zero, 0x490($s0)
/* 0448 */ sb     $t6, 0x498($s0)
.L44C:
/* 044C */ lw     $t9, GOT_text($gp)
/* 0450 */ lw     $t7, 0x3C($sp)
/* 0454 */ addiu  $t8, $s0, 0x10
/* 0458 */ addiu  $t9, $t9, %lo(movelibTurnToTalk)
/* 045C */ sw     $t8, 0x18($sp)
/* 0460 */ lw     $a0, 0x30($sp)
/* 0464 */ lw     $a1, 0x34($sp)
/* 0468 */ addiu  $a2, $s0, 0x494
/* 046C */ or     $a3, $s0, $zero
/* 0470 */ sw     $s0, 0x10($sp)
/* 0474 */ jalr   $t9
/* 0478 */ sw     $t7, 0x14($sp)
/* 047C */ bnez   $v0, .L4A0
/* 0480 */ lw     $gp, 0x28($sp)
/* 0484 */ addiu  $t9, $zero, 0x6
/* 0488 */ b      .L4A0
/* 048C */ sb     $t9, 0x498($s0)
.L490:
/* 0490 */ sb     $t0, 0x498($s0)
.L494:
/* 0494 */ lw     $at, GOT_ro($gp)
/* 0498 */ lwc1   $f4, %lo(ro_140)($at)
/* 049C */ swc1   $f4, 0x0($s0)
.L4A0:
/* 04A0 */ lw     $t1, 0x34($sp)
.L4A4:
/* 04A4 */ sw     $t1, 0x49C($s0)
/* 04A8 */ lw     $ra, 0x2C($sp)
/* 04AC */ lw     $s0, 0x24($sp)
/* 04B0 */ jr     $ra
/* 04B4 */ addiu  $sp, $sp, 0x30

# Turns the head to the nearest object of group 9 or a set one, and back.
# export 0
glabel movelibLookAround
/* 04B8 */ lui    $gp, 0x0
/* 04BC */ ori    $gp, $gp, 0x0
/* 04C0 */ nop
/* 04C4 */ addiu  $sp, $sp, -0x68
/* 04C8 */ sw     $s0, 0x24($sp)
/* 04CC */ or     $s0, $a1, $zero
/* 04D0 */ sw     $ra, 0x2C($sp)
/* 04D4 */ sw     $gp, 0x28($sp)
/* 04D8 */ sw     $a0, 0x68($sp)
/* 04DC */ lui    $at, 0x447A
/* 04E0 */ mtc1   $at, $f4
/* 04E4 */ lw     $t9, GOT_objGetSpineJoints($gp)
/* 04E8 */ lui    $at, 0x41F0
/* 04EC */ mtc1   $at, $f6
/* 04F0 */ sh     $zero, 0x5A($sp)
/* 04F4 */ swc1   $f4, 0x64($sp)
/* 04F8 */ jalr   $t9
/* 04FC */ swc1   $f6, 0x60($sp)
/* 0500 */ lw     $gp, 0x28($sp)
/* 0504 */ sw     $v0, 0x54($sp)
/* 0508 */ lw     $t9, GOT_objGetPlayer($gp)
/* 050C */ jalr   $t9
/* 0510 */ nop
/* 0514 */ lbu    $t6, 0x499($s0)
/* 0518 */ lw     $gp, 0x28($sp)
/* 051C */ bnel   $t6, $zero, .LB74
/* 0520 */ lw     $ra, 0x2C($sp)
/* 0524 */ lbu    $v1, 0x4A9($s0)
/* 0528 */ andi   $v0, $v1, 0x1
/* 052C */ beqz   $v0, .L5C8
/* 0530 */ nop
/* 0534 */ lbu    $t7, 0x498($s0)
/* 0538 */ addiu  $at, $zero, 0x8
/* 053C */ addiu  $t8, $zero, 0x8
/* 0540 */ beq    $t7, $at, .L5C8
/* 0544 */ andi   $t9, $v1, 0x8
/* 0548 */ bnez   $t9, .L598
/* 054C */ sb     $t8, 0x498($s0)
/* 0550 */ lw     $t9, GOT_jointChangesLoad($gp)
/* 0554 */ lbu    $a2, 0x4A8($s0)
/* 0558 */ addiu  $a3, $s0, 0x1C
/* 055C */ sw     $a3, 0x38($sp)
/* 0560 */ lw     $a0, 0x68($sp)
/* 0564 */ jalr   $t9
/* 0568 */ lw     $a1, 0x54($sp)
/* 056C */ lw     $gp, 0x28($sp)
/* 0570 */ addiu  $t0, $zero, 0x50
/* 0574 */ sw     $t0, 0x490($s0)
/* 0578 */ lw     $t9, GOT_objFillJointTurns($gp)
/* 057C */ lw     $a0, 0x38($sp)
/* 0580 */ lbu    $a1, 0x4A8($s0)
/* 0584 */ or     $a2, $zero, $zero
/* 0588 */ jalr   $t9
/* 058C */ or     $a3, $zero, $zero
/* 0590 */ b      .L610
/* 0594 */ lw     $gp, 0x28($sp)
.L598:
/* 0598 */ lw     $t9, GOT_objGetSpineJoints($gp)
/* 059C */ jalr   $t9
/* 05A0 */ nop
/* 05A4 */ lw     $gp, 0x28($sp)
/* 05A8 */ lw     $a0, 0x68($sp)
/* 05AC */ or     $a1, $v0, $zero
/* 05B0 */ lw     $t9, GOT_objRelaxJoints($gp)
/* 05B4 */ lbu    $a2, 0x4A8($s0)
/* 05B8 */ jalr   $t9
/* 05BC */ nop
/* 05C0 */ b      .L610
/* 05C4 */ lw     $gp, 0x28($sp)
.L5C8:
/* 05C8 */ bnel   $v0, $zero, .L614
/* 05CC */ lbu    $t4, 0x498($s0)
/* 05D0 */ lbu    $t1, 0x498($s0)
/* 05D4 */ addiu  $at, $zero, 0x8
/* 05D8 */ andi   $t2, $v1, 0x8
/* 05DC */ bnel   $t1, $at, .L614
/* 05E0 */ lbu    $t4, 0x498($s0)
/* 05E4 */ bnez   $t2, .L610
/* 05E8 */ sb     $zero, 0x498($s0)
/* 05EC */ lw     $t9, GOT_jointChangesLoad($gp)
/* 05F0 */ lw     $a0, 0x68($sp)
/* 05F4 */ lw     $a1, 0x54($sp)
/* 05F8 */ lbu    $a2, 0x4A8($s0)
/* 05FC */ jalr   $t9
/* 0600 */ addiu  $a3, $s0, 0x1C
/* 0604 */ lw     $gp, 0x28($sp)
/* 0608 */ addiu  $t3, $zero, 0x50
/* 060C */ sw     $t3, 0x490($s0)
.L610:
/* 0610 */ lbu    $t4, 0x498($s0)
.L614:
/* 0614 */ slti   $at, $t4, 0x2
/* 0618 */ bnel   $at, $zero, .L698
/* 061C */ lw     $v0, 0x4A0($s0)
/* 0620 */ lw     $t5, 0x490($s0)
/* 0624 */ beqz   $t5, .L664
/* 0628 */ nop
/* 062C */ lbu    $t6, 0x4A9($s0)
/* 0630 */ lw     $a0, 0x68($sp)
/* 0634 */ andi   $t7, $t6, 0x8
/* 0638 */ bnez   $t7, .L664
/* 063C */ nop
/* 0640 */ lw     $t9, GOT_objEaseJoints($gp)
/* 0644 */ lw     $a1, 0x54($sp)
/* 0648 */ lbu    $a2, 0x4A8($s0)
/* 064C */ jalr   $t9
/* 0650 */ addiu  $a3, $s0, 0x1C
/* 0654 */ lw     $gp, 0x28($sp)
/* 0658 */ sltiu  $t8, $v0, 0x1
/* 065C */ b      .LB70
/* 0660 */ sw     $t8, 0x490($s0)
.L664:
/* 0664 */ lw     $t9, GOT_objGetSpineJoints($gp)
/* 0668 */ jalr   $t9
/* 066C */ nop
/* 0670 */ lw     $gp, 0x28($sp)
/* 0674 */ lw     $a0, 0x68($sp)
/* 0678 */ or     $a1, $v0, $zero
/* 067C */ lw     $t9, GOT_objRelaxJoints($gp)
/* 0680 */ lbu    $a2, 0x4A8($s0)
/* 0684 */ jalr   $t9
/* 0688 */ nop
/* 068C */ b      .LB70
/* 0690 */ lw     $gp, 0x28($sp)
/* 0694 */ lw     $v0, 0x4A0($s0)
.L698:
/* 0698 */ bnel   $v0, $zero, .L6C4
/* 069C */ sw     $v0, 0x50($sp)
/* 06A0 */ lw     $t9, GOT_objFindNearestInGroup($gp)
/* 06A4 */ addiu  $a0, $zero, 0x9
/* 06A8 */ lw     $a1, 0x68($sp)
/* 06AC */ jalr   $t9
/* 06B0 */ addiu  $a2, $sp, 0x64
/* 06B4 */ lw     $gp, 0x28($sp)
/* 06B8 */ b      .L6C4
/* 06BC */ sw     $v0, 0x50($sp)
/* 06C0 */ sw     $v0, 0x50($sp)
.L6C4:
/* 06C4 */ lw     $t9, 0x50($sp)
/* 06C8 */ beql   $t9, $zero, .LB74
/* 06CC */ lw     $ra, 0x2C($sp)
/* 06D0 */ lbu    $t0, 0x4A9($s0)
/* 06D4 */ lw     $t2, 0x50($sp)
/* 06D8 */ andi   $t1, $t0, 0x20
/* 06DC */ beql   $t1, $zero, .L804
/* 06E0 */ lw     $v0, 0x4AC($s0)
/* 06E4 */ lwc1   $f8, 0x10($s0)
/* 06E8 */ lwc1   $f10, 0xC($t2)
/* 06EC */ lw     $t9, GOT_sqrtf($gp)
/* 06F0 */ sub.s  $f16, $f8, $f10
/* 06F4 */ swc1   $f16, 0x44($sp)
/* 06F8 */ lwc1   $f4, 0x10($t2)
/* 06FC */ lwc1   $f18, 0x14($s0)
/* 0700 */ sub.s  $f6, $f18, $f4
/* 0704 */ swc1   $f6, 0x48($sp)
/* 0708 */ lwc1   $f10, 0x14($t2)
/* 070C */ lwc1   $f8, 0x18($s0)
/* 0710 */ lwc1   $f6, 0x44($sp)
/* 0714 */ sub.s  $f16, $f8, $f10
/* 0718 */ swc1   $f16, 0x4C($sp)
/* 071C */ lwc1   $f18, 0x4C($sp)
/* 0720 */ mul.s  $f4, $f18, $f18
/* 0724 */ nop
/* 0728 */ mul.s  $f8, $f6, $f6
/* 072C */ jalr   $t9
/* 0730 */ add.s  $f12, $f4, $f8
/* 0734 */ lui    $at, 0x4220
/* 0738 */ mtc1   $at, $f10
/* 073C */ lw     $gp, 0x28($sp)
/* 0740 */ lui    $at, 0x4120
/* 0744 */ c.le.s $f0, $f10
/* 0748 */ nop
/* 074C */ bc1fl  .L804
/* 0750 */ lw     $v0, 0x4AC($s0)
/* 0754 */ mtc1   $at, $f16
/* 0758 */ lui    $at, 0x41F0
/* 075C */ mtc1   $at, $f6
/* 0760 */ sub.s  $f18, $f0, $f16
/* 0764 */ mtc1   $zero, $f12
/* 0768 */ lui    $at, 0x3F80
/* 076C */ div.s  $f2, $f18, $f6
/* 0770 */ c.lt.s $f2, $f12
/* 0774 */ nop
/* 0778 */ bc1fl  .L798
/* 077C */ mtc1   $at, $f12
/* 0780 */ mov.s  $f2, $f12
/* 0784 */ lui    $at, 0x3F80
/* 0788 */ mtc1   $at, $f12
/* 078C */ b      .L7C0
/* 0790 */ sub.s  $f2, $f12, $f2
/* 0794 */ mtc1   $at, $f12
.L798:
/* 0798 */ nop
/* 079C */ c.lt.s $f12, $f2
/* 07A0 */ nop
/* 07A4 */ bc1fl  .L7B8
/* 07A8 */ mov.s  $f0, $f2
/* 07AC */ b      .L7B8
/* 07B0 */ mov.s  $f0, $f12
/* 07B4 */ mov.s  $f0, $f2
.L7B8:
/* 07B8 */ mov.s  $f2, $f0
/* 07BC */ sub.s  $f2, $f12, $f2
.L7C0:
/* 07C0 */ lwc1   $f4, 0x10($s0)
/* 07C4 */ lw     $t3, 0x68($sp)
/* 07C8 */ lwc1   $f6, 0x18($s0)
/* 07CC */ sub.s  $f0, $f12, $f2
/* 07D0 */ lwc1   $f10, 0xC($t3)
/* 07D4 */ mul.s  $f8, $f4, $f0
/* 07D8 */ nop
/* 07DC */ mul.s  $f16, $f10, $f2
/* 07E0 */ add.s  $f18, $f8, $f16
/* 07E4 */ mul.s  $f4, $f6, $f0
/* 07E8 */ swc1   $f18, 0x10($s0)
/* 07EC */ lw     $t4, 0x68($sp)
/* 07F0 */ lwc1   $f10, 0x14($t4)
/* 07F4 */ mul.s  $f8, $f10, $f2
/* 07F8 */ add.s  $f16, $f4, $f8
/* 07FC */ swc1   $f16, 0x18($s0)
/* 0800 */ lw     $v0, 0x4AC($s0)
.L804:
/* 0804 */ addiu  $at, $zero, -0x1
/* 0808 */ lw     $t5, 0x50($sp)
/* 080C */ beql   $v0, $at, .L910
/* 0810 */ sw     $v0, 0x4B4($s0)
/* 0814 */ lw     $t6, 0x49C($s0)
/* 0818 */ bnel   $t5, $t6, .L910
/* 081C */ sw     $v0, 0x4B4($s0)
/* 0820 */ lw     $v0, GOT_D_8008C950($gp)
/* 0824 */ lw     $t7, 0x4B4($s0)
/* 0828 */ lbu    $t8, 0x0($v0)
/* 082C */ subu   $t9, $t7, $t8
/* 0830 */ sw     $t9, 0x4B4($s0)
/* 0834 */ bgtz   $t9, .L898
/* 0838 */ or     $v1, $t9, $zero
/* 083C */ lbu    $t0, 0x0($v0)
/* 0840 */ lw     $a0, 0x68($sp)
/* 0844 */ lw     $a1, 0x54($sp)
/* 0848 */ addu   $t1, $v1, $t0
/* 084C */ blezl  $t1, .L89C
/* 0850 */ lw     $t3, 0x490($s0)
/* 0854 */ lw     $t9, GOT_jointChangesLoad($gp)
/* 0858 */ lbu    $a2, 0x4A8($s0)
/* 085C */ addiu  $a3, $s0, 0x1C
/* 0860 */ jalr   $t9
/* 0864 */ sw     $a3, 0x38($sp)
/* 0868 */ lw     $gp, 0x28($sp)
/* 086C */ addiu  $t2, $zero, 0x50
/* 0870 */ sw     $t2, 0x490($s0)
/* 0874 */ lw     $t9, GOT_objFillJointTurns($gp)
/* 0878 */ lw     $a0, 0x38($sp)
/* 087C */ lbu    $a1, 0x4A8($s0)
/* 0880 */ or     $a2, $zero, $zero
/* 0884 */ jalr   $t9
/* 0888 */ or     $a3, $zero, $zero
/* 088C */ lw     $gp, 0x28($sp)
/* 0890 */ b      .LB70
/* 0894 */ sb     $zero, 0x498($s0)
.L898:
/* 0898 */ lw     $t3, 0x490($s0)
.L89C:
/* 089C */ lw     $a0, 0x68($sp)
/* 08A0 */ beql   $t3, $zero, .L8D0
/* 08A4 */ lw     $a0, 0x4B0($s0)
/* 08A8 */ lw     $t9, GOT_objEaseJoints($gp)
/* 08AC */ lw     $a1, 0x54($sp)
/* 08B0 */ lbu    $a2, 0x4A8($s0)
/* 08B4 */ jalr   $t9
/* 08B8 */ addiu  $a3, $s0, 0x1C
/* 08BC */ lw     $gp, 0x28($sp)
/* 08C0 */ sltiu  $t4, $v0, 0x1
/* 08C4 */ sw     $t4, 0x490($s0)
/* 08C8 */ lw     $v1, 0x4B4($s0)
/* 08CC */ lw     $a0, 0x4B0($s0)
.L8D0:
/* 08D0 */ negu   $t5, $a0
/* 08D4 */ slt    $at, $v1, $t5
/* 08D8 */ beqz   $at, .L8FC
/* 08DC */ nop
/* 08E0 */ lw     $t9, GOT_mathRnd($gp)
/* 08E4 */ lw     $a1, 0x4AC($s0)
/* 08E8 */ jalr   $t9
/* 08EC */ nop
/* 08F0 */ lw     $gp, 0x28($sp)
/* 08F4 */ sw     $v0, 0x4B4($s0)
/* 08F8 */ or     $v1, $v0, $zero
.L8FC:
/* 08FC */ bgezl  $v1, .L914
/* 0900 */ lw     $t6, 0x50($sp)
/* 0904 */ b      .LB74
/* 0908 */ lw     $ra, 0x2C($sp)
/* 090C */ sw     $v0, 0x4B4($s0)
.L910:
/* 0910 */ lw     $t6, 0x50($sp)
.L914:
/* 0914 */ lw     $t7, 0x49C($s0)
/* 0918 */ beql   $t6, $t7, .L988
/* 091C */ lw     $t2, 0x50($sp)
/* 0920 */ beql   $t6, $zero, .L988
/* 0924 */ lw     $t2, 0x50($sp)
/* 0928 */ lw     $v0, 0x54($t6)
/* 092C */ beql   $v0, $zero, .L988
/* 0930 */ lw     $t2, 0x50($sp)
/* 0934 */ lbu    $v1, 0x5A($v0)
/* 0938 */ andi   $t8, $v1, 0x2
/* 093C */ beqz   $t8, .L968
/* 0940 */ andi   $t0, $v1, 0x1
/* 0944 */ lh     $t9, 0x56($v0)
/* 0948 */ lui    $at, 0x4080
/* 094C */ mtc1   $at, $f10
/* 0950 */ mtc1   $t9, $f18
/* 0954 */ nop
/* 0958 */ cvt.s.w $f6, $f18
/* 095C */ mul.s  $f4, $f6, $f10
/* 0960 */ b      .L984
/* 0964 */ swc1   $f4, 0x60($sp)
.L968:
/* 0968 */ beql   $t0, $zero, .L988
/* 096C */ lw     $t2, 0x50($sp)
/* 0970 */ lh     $t1, 0x52($v0)
/* 0974 */ mtc1   $t1, $f8
/* 0978 */ nop
/* 097C */ cvt.s.w $f16, $f8
/* 0980 */ swc1   $f16, 0x60($sp)
.L984:
/* 0984 */ lw     $t2, 0x50($sp)
.L988:
/* 0988 */ beql   $t2, $zero, .L9B0
/* 098C */ lbu    $t3, 0x4A9($s0)
/* 0990 */ lw     $t9, GOT_objGetAngleTo($gp)
/* 0994 */ lw     $a0, 0x68($sp)
/* 0998 */ or     $a1, $t2, $zero
/* 099C */ jalr   $t9
/* 09A0 */ or     $a2, $zero, $zero
/* 09A4 */ lw     $gp, 0x28($sp)
/* 09A8 */ sh     $v0, 0x5A($sp)
/* 09AC */ lbu    $t3, 0x4A9($s0)
.L9B0:
/* 09B0 */ andi   $t4, $t3, 0x10
/* 09B4 */ beql   $t4, $zero, .L9E8
/* 09B8 */ lh     $t6, 0x5A($sp)
/* 09BC */ lw     $t9, GOT_objAimJointsBackwards($gp)
/* 09C0 */ or     $a0, $zero, $zero
/* 09C4 */ addiu  $a1, $zero, 0x1
/* 09C8 */ jalr   $t9
/* 09CC */ nop
/* 09D0 */ lh     $t5, 0x5A($sp)
/* 09D4 */ addiu  $at, $zero, -0x8000
/* 09D8 */ lw     $gp, 0x28($sp)
/* 09DC */ addu   $t7, $t5, $at
/* 09E0 */ sh     $t7, 0x5A($sp)
/* 09E4 */ lh     $t6, 0x5A($sp)
.L9E8:
/* 09E8 */ lh     $a3, 0x5A($sp)
/* 09EC */ lw     $t8, 0x50($sp)
/* 09F0 */ bltz   $t6, .LA00
/* 09F4 */ negu   $a3, $a3
/* 09F8 */ b      .LA00
/* 09FC */ or     $a3, $t6, $zero
.LA00:
/* 0A00 */ slti   $at, $a3, 0x5555
/* 0A04 */ beql   $at, $zero, .LA18
/* 0A08 */ lbu    $t9, 0x498($s0)
/* 0A0C */ bnez   $t8, .LA84
/* 0A10 */ lw     $t3, 0x50($sp)
/* 0A14 */ lbu    $t9, 0x498($s0)
.LA18:
/* 0A18 */ lw     $t0, 0x50($sp)
/* 0A1C */ lw     $a0, 0x68($sp)
/* 0A20 */ bnez   $t9, .LA3C
/* 0A24 */ lw     $a1, 0x54($sp)
/* 0A28 */ bnez   $t0, .LA7C
/* 0A2C */ nop
/* 0A30 */ lw     $t1, 0x49C($s0)
/* 0A34 */ beqz   $t1, .LA7C
/* 0A38 */ nop
.LA3C:
/* 0A3C */ lw     $t9, GOT_jointChangesLoad($gp)
/* 0A40 */ lbu    $a2, 0x4A8($s0)
/* 0A44 */ addiu  $a3, $s0, 0x1C
/* 0A48 */ jalr   $t9
/* 0A4C */ sw     $a3, 0x38($sp)
/* 0A50 */ lw     $gp, 0x28($sp)
/* 0A54 */ addiu  $t2, $zero, 0xA
/* 0A58 */ sw     $t2, 0x490($s0)
/* 0A5C */ lw     $t9, GOT_objFillJointTurns($gp)
/* 0A60 */ lw     $a0, 0x38($sp)
/* 0A64 */ lbu    $a1, 0x4A8($s0)
/* 0A68 */ or     $a2, $zero, $zero
/* 0A6C */ jalr   $t9
/* 0A70 */ or     $a3, $zero, $zero
/* 0A74 */ lw     $gp, 0x28($sp)
/* 0A78 */ sb     $zero, 0x498($s0)
.LA7C:
/* 0A7C */ b      .LB2C
/* 0A80 */ lbu    $v1, 0x4A9($s0)
.LA84:
/* 0A84 */ lw     $t4, 0x49C($s0)
/* 0A88 */ lw     $a0, 0x68($sp)
/* 0A8C */ bne    $t3, $t4, .LAA0
/* 0A90 */ nop
/* 0A94 */ lbu    $t5, 0x498($s0)
/* 0A98 */ bnel   $t5, $zero, .LAC4
/* 0A9C */ lbu    $t6, 0x4A9($s0)
.LAA0:
/* 0AA0 */ lw     $t9, GOT_jointChangesLoad($gp)
/* 0AA4 */ lw     $a1, 0x54($sp)
/* 0AA8 */ lbu    $a2, 0x4A8($s0)
/* 0AAC */ jalr   $t9
/* 0AB0 */ addiu  $a3, $s0, 0x1C
/* 0AB4 */ lw     $gp, 0x28($sp)
/* 0AB8 */ addiu  $t7, $zero, 0x1
/* 0ABC */ sw     $t7, 0x490($s0)
/* 0AC0 */ lbu    $t6, 0x4A9($s0)
.LAC4:
/* 0AC4 */ addiu  $a2, $s0, 0x10
/* 0AC8 */ addiu  $t0, $s0, 0x454
/* 0ACC */ andi   $t8, $t6, 0x8
/* 0AD0 */ beqz   $t8, .LADC
/* 0AD4 */ addiu  $t1, $zero, 0x8
/* 0AD8 */ sw     $zero, 0x490($s0)
.LADC:
/* 0ADC */ lw     $t9, 0x490($s0)
/* 0AE0 */ lw     $a0, 0x68($sp)
/* 0AE4 */ or     $a3, $zero, $zero
/* 0AE8 */ beqz   $t9, .LAF8
/* 0AEC */ nop
/* 0AF0 */ b      .LAF8
/* 0AF4 */ addiu  $a3, $s0, 0x1C
.LAF8:
/* 0AF8 */ lwc1   $f18, 0x60($sp)
/* 0AFC */ lw     $t9, GOT_objAimJoints($gp)
/* 0B00 */ sw     $t0, 0x10($sp)
/* 0B04 */ sw     $t1, 0x18($sp)
/* 0B08 */ swc1   $f18, 0x14($sp)
/* 0B0C */ lh     $t2, 0x4A4($s0)
/* 0B10 */ lw     $a1, 0x50($sp)
/* 0B14 */ jalr   $t9
/* 0B18 */ sw     $t2, 0x1C($sp)
/* 0B1C */ lw     $gp, 0x28($sp)
/* 0B20 */ addiu  $t3, $zero, 0x1
/* 0B24 */ sb     $t3, 0x498($s0)
/* 0B28 */ lbu    $v1, 0x4A9($s0)
.LB2C:
/* 0B2C */ lw     $t4, 0x50($sp)
/* 0B30 */ andi   $t5, $v1, 0x8
/* 0B34 */ sw     $zero, 0x4A0($s0)
/* 0B38 */ bnez   $t5, .LB70
/* 0B3C */ sw     $t4, 0x49C($s0)
/* 0B40 */ lw     $t7, 0x490($s0)
/* 0B44 */ lw     $a0, 0x68($sp)
/* 0B48 */ beql   $t7, $zero, .LB74
/* 0B4C */ lw     $ra, 0x2C($sp)
/* 0B50 */ lw     $t9, GOT_objEaseJoints($gp)
/* 0B54 */ lw     $a1, 0x54($sp)
/* 0B58 */ lbu    $a2, 0x4A8($s0)
/* 0B5C */ jalr   $t9
/* 0B60 */ addiu  $a3, $s0, 0x1C
/* 0B64 */ lw     $gp, 0x28($sp)
/* 0B68 */ sltiu  $t6, $v0, 0x1
/* 0B6C */ sw     $t6, 0x490($s0)
.LB70:
/* 0B70 */ lw     $ra, 0x2C($sp)
.LB74:
/* 0B74 */ lw     $s0, 0x24($sp)
/* 0B78 */ addiu  $sp, $sp, 0x68
/* 0B7C */ jr     $ra
/* 0B80 */ nop

# object that movelibLookAround looks at instead of the nearest of group 9
# export 1
glabel movelibSetLookTarget
/* 0B84 */ sw     $a1, 0x4A0($a0)
/* 0B88 */ jr     $ra
/* 0B8C */ nop

# longest and shortest time that movelibLookAround keeps looking at one object
# export 5
glabel movelibSetLookTimes
/* 0B90 */ sw     $a1, 0x4AC($a0)
/* 0B94 */ sw     $a2, 0x4B0($a0)
/* 0B98 */ sw     $a1, 0x4B4($a0)
/* 0B9C */ jr     $ra
/* 0BA0 */ nop

# Clears the record and sets limits and number of joints.
# export 2
glabel movelibLookInit
/* 0BA4 */ lui    $gp, 0x0
/* 0BA8 */ ori    $gp, $gp, 0x0
/* 0BAC */ nop
/* 0BB0 */ addiu  $sp, $sp, -0x28
/* 0BB4 */ sw     $s0, 0x14($sp)
/* 0BB8 */ sw     $a2, 0x30($sp)
/* 0BBC */ sw     $a3, 0x34($sp)
/* 0BC0 */ sll    $t6, $a2, 16
/* 0BC4 */ sll    $t8, $a3, 16
/* 0BC8 */ mtc1   $zero, $f0
/* 0BCC */ sra    $a3, $t8, 16
/* 0BD0 */ sra    $a2, $t6, 16
/* 0BD4 */ or     $s0, $a1, $zero
/* 0BD8 */ sw     $ra, 0x1C($sp)
/* 0BDC */ sw     $gp, 0x18($sp)
/* 0BE0 */ sw     $a0, 0x28($sp)
/* 0BE4 */ sh     $a2, 0x4A4($s0)
/* 0BE8 */ sh     $a3, 0x4A6($s0)
/* 0BEC */ lw     $t0, 0x38($sp)
/* 0BF0 */ mtc1   $zero, $f4
/* 0BF4 */ addiu  $t1, $zero, 0x1
/* 0BF8 */ addiu  $t2, $zero, -0x1
/* 0BFC */ sw     $zero, 0x494($s0)
/* 0C00 */ sw     $zero, 0x490($s0)
/* 0C04 */ sw     $zero, 0x49C($s0)
/* 0C08 */ sw     $zero, 0x4A0($s0)
/* 0C0C */ sb     $zero, 0x498($s0)
/* 0C10 */ sb     $t1, 0x499($s0)
/* 0C14 */ swc1   $f0, 0xC($s0)
/* 0C18 */ swc1   $f0, 0x8($s0)
/* 0C1C */ swc1   $f0, 0x4($s0)
/* 0C20 */ sw     $t2, 0x4AC($s0)
/* 0C24 */ sb     $t0, 0x4A8($s0)
/* 0C28 */ swc1   $f4, 0x0($s0)
/* 0C2C */ lw     $t9, GOT_objGetSpineJoints($gp)
/* 0C30 */ jalr   $t9
/* 0C34 */ nop
/* 0C38 */ lw     $gp, 0x18($sp)
/* 0C3C */ lw     $a0, 0x28($sp)
/* 0C40 */ or     $a1, $v0, $zero
/* 0C44 */ lw     $t9, GOT_objRelaxJoints($gp)
/* 0C48 */ lw     $a2, 0x38($sp)
/* 0C4C */ jalr   $t9
/* 0C50 */ nop
/* 0C54 */ lw     $gp, 0x18($sp)
/* 0C58 */ lw     $t9, GOT_objGetSpineJoints($gp)
/* 0C5C */ jalr   $t9
/* 0C60 */ nop
/* 0C64 */ lw     $gp, 0x18($sp)
/* 0C68 */ addiu  $a3, $s0, 0x1C
/* 0C6C */ sw     $a3, 0x20($sp)
/* 0C70 */ lw     $t9, GOT_jointChangesLoad($gp)
/* 0C74 */ lw     $a0, 0x28($sp)
/* 0C78 */ or     $a1, $v0, $zero
/* 0C7C */ jalr   $t9
/* 0C80 */ lw     $a2, 0x38($sp)
/* 0C84 */ lw     $gp, 0x18($sp)
/* 0C88 */ lw     $a0, 0x20($sp)
/* 0C8C */ lbu    $a1, 0x4A8($s0)
/* 0C90 */ lw     $t9, GOT_objFillJointTurns($gp)
/* 0C94 */ or     $a2, $zero, $zero
/* 0C98 */ or     $a3, $zero, $zero
/* 0C9C */ jalr   $t9
/* 0CA0 */ nop
/* 0CA4 */ lw     $gp, 0x18($sp)
/* 0CA8 */ or     $a0, $s0, $zero
/* 0CAC */ addiu  $a3, $zero, 0x8
/* 0CB0 */ lw     $a1, GOT_data($gp)
/* 0CB4 */ lw     $t9, GOT_movelibSetJointLimits($gp)
/* 0CB8 */ addiu  $a1, $a1, %lo(data_0)
/* 0CBC */ jalr   $t9
/* 0CC0 */ or     $a2, $a1, $zero
/* 0CC4 */ lw     $gp, 0x18($sp)
/* 0CC8 */ lw     $ra, 0x1C($sp)
/* 0CCC */ lw     $s0, 0x14($sp)
/* 0CD0 */ addiu  $sp, $sp, 0x28
/* 0CD4 */ jr     $ra
/* 0CD8 */ nop

# Works out the place the head looks from, from two attach points.
# export 3
glabel movelibLookUpdatePlace
/* 0CDC */ lui    $gp, 0x0
/* 0CE0 */ ori    $gp, $gp, 0x0
/* 0CE4 */ nop
/* 0CE8 */ addiu  $sp, $sp, -0x58
/* 0CEC */ sw     $s1, 0x24($sp)
/* 0CF0 */ sw     $s0, 0x20($sp)
/* 0CF4 */ or     $s0, $a1, $zero
/* 0CF8 */ or     $s1, $a0, $zero
/* 0CFC */ sw     $ra, 0x2C($sp)
/* 0D00 */ sw     $gp, 0x28($sp)
/* 0D04 */ sw     $a2, 0x60($sp)
/* 0D08 */ lbu    $t6, 0x499($s0)
/* 0D0C */ beqz   $t6, .LE48
/* 0D10 */ nop
/* 0D14 */ lw     $t9, GOT_objGetSpineJoints($gp)
/* 0D18 */ jalr   $t9
/* 0D1C */ nop
/* 0D20 */ lw     $gp, 0x28($sp)
/* 0D24 */ or     $a0, $s1, $zero
/* 0D28 */ or     $a1, $v0, $zero
/* 0D2C */ lw     $t9, GOT_objRelaxJoints($gp)
/* 0D30 */ lbu    $a2, 0x4A8($s0)
/* 0D34 */ jalr   $t9
/* 0D38 */ nop
/* 0D3C */ lw     $gp, 0x28($sp)
/* 0D40 */ addiu  $t7, $sp, 0x48
/* 0D44 */ sw     $t7, 0x10($sp)
/* 0D48 */ lw     $t9, GOT_objGetAttachPoint($gp)
/* 0D4C */ or     $a0, $s1, $zero
/* 0D50 */ lw     $a1, 0x60($sp)
/* 0D54 */ addiu  $a2, $sp, 0x40
/* 0D58 */ addiu  $a3, $sp, 0x44
/* 0D5C */ jalr   $t9
/* 0D60 */ sw     $zero, 0x14($sp)
/* 0D64 */ lw     $gp, 0x28($sp)
/* 0D68 */ lw     $a1, 0x60($sp)
/* 0D6C */ addiu  $t8, $sp, 0x54
/* 0D70 */ lw     $t9, GOT_objGetAttachPoint($gp)
/* 0D74 */ sw     $t8, 0x10($sp)
/* 0D78 */ or     $a0, $s1, $zero
/* 0D7C */ addiu  $a2, $sp, 0x4C
/* 0D80 */ addiu  $a3, $sp, 0x50
/* 0D84 */ sw     $zero, 0x14($sp)
/* 0D88 */ jalr   $t9
/* 0D8C */ addiu  $a1, $a1, 0x1
/* 0D90 */ lui    $at, 0x4040
/* 0D94 */ mtc1   $at, $f0
/* 0D98 */ lwc1   $f6, 0x40($sp)
/* 0D9C */ lwc1   $f4, 0x4C($sp)
/* 0DA0 */ lui    $at, 0x3E80
/* 0DA4 */ mul.s  $f8, $f0, $f6
/* 0DA8 */ mtc1   $at, $f2
/* 0DAC */ lw     $gp, 0x28($sp)
/* 0DB0 */ addiu  $a0, $sp, 0x38
/* 0DB4 */ addiu  $a1, $s0, 0x4
/* 0DB8 */ add.s  $f10, $f4, $f8
/* 0DBC */ mul.s  $f16, $f10, $f2
/* 0DC0 */ swc1   $f16, 0x4($s0)
/* 0DC4 */ lwc1   $f18, 0x44($sp)
/* 0DC8 */ swc1   $f18, 0x8($s0)
/* 0DCC */ lwc1   $f4, 0x48($sp)
/* 0DD0 */ lwc1   $f6, 0x54($sp)
/* 0DD4 */ lwc1   $f18, 0x4($s0)
/* 0DD8 */ mul.s  $f8, $f0, $f4
/* 0DDC */ add.s  $f10, $f6, $f8
/* 0DE0 */ lwc1   $f8, 0x8($s0)
/* 0DE4 */ mul.s  $f16, $f10, $f2
/* 0DE8 */ swc1   $f16, 0xC($s0)
/* 0DEC */ lwc1   $f4, 0xC($s1)
/* 0DF0 */ sub.s  $f6, $f18, $f4
/* 0DF4 */ lwc1   $f18, 0xC($s0)
/* 0DF8 */ swc1   $f6, 0x4($s0)
/* 0DFC */ lwc1   $f10, 0x10($s1)
/* 0E00 */ sub.s  $f16, $f8, $f10
/* 0E04 */ swc1   $f16, 0x8($s0)
/* 0E08 */ lwc1   $f4, 0x14($s1)
/* 0E0C */ sub.s  $f6, $f18, $f4
/* 0E10 */ swc1   $f6, 0xC($s0)
/* 0E14 */ lh     $t9, 0x4($s1)
/* 0E18 */ negu   $t0, $t9
/* 0E1C */ sh     $t0, 0x38($sp)
/* 0E20 */ lh     $t1, 0x2($s1)
/* 0E24 */ lw     $t9, GOT_vec3fRotate($gp)
/* 0E28 */ negu   $t2, $t1
/* 0E2C */ sh     $t2, 0x3A($sp)
/* 0E30 */ lh     $t3, 0x0($s1)
/* 0E34 */ negu   $t4, $t3
/* 0E38 */ jalr   $t9
/* 0E3C */ sh     $t4, 0x3C($sp)
/* 0E40 */ lw     $gp, 0x28($sp)
/* 0E44 */ sb     $zero, 0x499($s0)
.LE48:
/* 0E48 */ lw     $t9, GOT_objGetAttachPoint($gp)
/* 0E4C */ addiu  $t5, $sp, 0x48
/* 0E50 */ sw     $t5, 0x10($sp)
/* 0E54 */ or     $a0, $s1, $zero
/* 0E58 */ lw     $a1, 0x60($sp)
/* 0E5C */ addiu  $a2, $sp, 0x40
/* 0E60 */ addiu  $a3, $sp, 0x44
/* 0E64 */ jalr   $t9
/* 0E68 */ sw     $zero, 0x14($sp)
/* 0E6C */ lwc1   $f8, 0x40($sp)
/* 0E70 */ lw     $gp, 0x28($sp)
/* 0E74 */ swc1   $f8, 0x10($s0)
/* 0E78 */ lwc1   $f10, 0x44($sp)
/* 0E7C */ swc1   $f10, 0x14($s0)
/* 0E80 */ lwc1   $f16, 0x48($sp)
/* 0E84 */ swc1   $f16, 0x18($s0)
/* 0E88 */ lw     $ra, 0x2C($sp)
/* 0E8C */ lw     $s0, 0x20($sp)
/* 0E90 */ lw     $s1, 0x24($sp)
/* 0E94 */ jr     $ra
/* 0E98 */ addiu  $sp, $sp, 0x58

# In a sequence: turns the object to the player before it goes on.
# export 4
glabel movelibSequenceTurnToPlayer
/* 0E9C */ lui    $gp, 0x0
/* 0EA0 */ ori    $gp, $gp, 0x0
/* 0EA4 */ nop
/* 0EA8 */ addiu  $sp, $sp, -0x40
/* 0EAC */ sw     $s1, 0x1C($sp)
/* 0EB0 */ sw     $s0, 0x18($sp)
/* 0EB4 */ or     $s0, $a1, $zero
/* 0EB8 */ or     $s1, $a2, $zero
/* 0EBC */ sw     $ra, 0x24($sp)
/* 0EC0 */ sw     $gp, 0x20($sp)
/* 0EC4 */ sw     $a0, 0x40($sp)
/* 0EC8 */ sw     $a3, 0x4C($sp)
/* 0ECC */ lw     $t9, GOT_objGetPlayer($gp)
/* 0ED0 */ jalr   $t9
/* 0ED4 */ nop
/* 0ED8 */ lh     $t6, 0x4E($sp)
/* 0EDC */ lh     $t7, 0x52($sp)
/* 0EE0 */ lw     $t8, 0x40($sp)
/* 0EE4 */ sh     $t6, 0x38($sp)
/* 0EE8 */ sh     $t7, 0x3A($sp)
/* 0EEC */ lw     $v1, 0x54($t8)
/* 0EF0 */ lw     $gp, 0x20($sp)
/* 0EF4 */ addiu  $at, $zero, 0x4
/* 0EF8 */ lh     $t9, 0x58($v1)
/* 0EFC */ or     $a1, $v0, $zero
/* 0F00 */ addiu  $t1, $zero, 0x50
/* 0F04 */ ori    $t0, $t9, 0x1
/* 0F08 */ sh     $t0, 0x58($v1)
/* 0F0C */ lb     $a0, 0x62($s0)
/* 0F10 */ addiu  $t6, $zero, 0x3
/* 0F14 */ addiu  $t7, $zero, 0x5
/* 0F18 */ bnel   $a0, $at, .LF6C
/* 0F1C */ addiu  $at, $zero, 0x5
/* 0F20 */ sw     $t1, 0x490($s1)
/* 0F24 */ lh     $t2, 0x7A($s0)
/* 0F28 */ lw     $t0, GOT_text($gp)
/* 0F2C */ addiu  $at, $zero, -0x5
/* 0F30 */ andi   $t3, $t2, 0xFFF7
/* 0F34 */ sh     $t3, 0x7A($s0)
/* 0F38 */ lh     $t4, 0x7A($s0)
/* 0F3C */ addiu  $t0, $t0, %lo(movelibSequenceEnd)
/* 0F40 */ addiu  $v0, $zero, 0x1
/* 0F44 */ andi   $t5, $t4, 0xFFFD
/* 0F48 */ sh     $t5, 0x7A($s0)
/* 0F4C */ sb     $t6, 0x498($s1)
/* 0F50 */ lh     $t8, 0x7A($s0)
/* 0F54 */ sb     $t7, 0x62($s0)
/* 0F58 */ sw     $t0, 0xF4($s0)
/* 0F5C */ and    $t9, $t8, $at
/* 0F60 */ b      .L1058
/* 0F64 */ sh     $t9, 0x7A($s0)
/* 0F68 */ addiu  $at, $zero, 0x5
.LF6C:
/* 0F6C */ bnel   $a0, $at, .L1058
/* 0F70 */ or     $v0, $zero, $zero
/* 0F74 */ lbu    $v0, 0x498($s1)
/* 0F78 */ slti   $at, $v0, 0x2
/* 0F7C */ bnez   $at, .L1054
/* 0F80 */ slti   $at, $v0, 0x8
/* 0F84 */ beql   $at, $zero, .L1058
/* 0F88 */ or     $v0, $zero, $zero
/* 0F8C */ lw     $t9, GOT_text($gp)
/* 0F90 */ lw     $a0, 0x40($sp)
/* 0F94 */ or     $a2, $s1, $zero
/* 0F98 */ addiu  $t9, $t9, %lo(movelibTurnToTalkStep)
/* 0F9C */ jalr   $t9
/* 0FA0 */ addiu  $a3, $sp, 0x38
/* 0FA4 */ lw     $gp, 0x20($sp)
/* 0FA8 */ lw     $a0, 0x40($sp)
/* 0FAC */ lw     $a1, 0x0($s1)
/* 0FB0 */ lw     $t1, GOT_D_8008C950($gp)
/* 0FB4 */ lui    $at, 0x4F80
/* 0FB8 */ lbu    $t1, 0x0($t1)
/* 0FBC */ mtc1   $t1, $f4
/* 0FC0 */ bgez   $t1, .LFD4
/* 0FC4 */ cvt.s.w $f4, $f4
/* 0FC8 */ mtc1   $at, $f6
/* 0FCC */ nop
/* 0FD0 */ add.s  $f4, $f4, $f6
.LFD4:
/* 0FD4 */ lw     $t9, GOT_objAdvanceAnim($gp)
/* 0FD8 */ mfc1   $a2, $f4
/* 0FDC */ or     $a3, $zero, $zero
/* 0FE0 */ jalr   $t9
/* 0FE4 */ nop
/* 0FE8 */ lbu    $t2, 0x498($s1)
/* 0FEC */ addiu  $at, $zero, 0x7
/* 0FF0 */ lw     $gp, 0x20($sp)
/* 0FF4 */ bne    $t2, $at, .L104C
/* 0FF8 */ nop
/* 0FFC */ lh     $t3, 0x7A($s0)
/* 1000 */ or     $a1, $zero, $zero
/* 1004 */ ori    $t4, $t3, 0x8
/* 1008 */ sh     $t4, 0x7A($s0)
/* 100C */ lw     $t9, GOT_objFindJoint($gp)
/* 1010 */ lw     $a0, 0x40($sp)
/* 1014 */ jalr   $t9
/* 1018 */ nop
/* 101C */ lh     $t5, 0x2($v0)
/* 1020 */ lw     $gp, 0x20($sp)
/* 1024 */ sh     $t5, 0x120($s0)
/* 1028 */ lh     $t6, 0x0($v0)
/* 102C */ or     $v0, $zero, $zero
/* 1030 */ sh     $t6, 0x122($s0)
/* 1034 */ sb     $zero, 0x498($s1)
/* 1038 */ lh     $t7, 0x7A($s0)
/* 103C */ sb     $zero, 0x62($s0)
/* 1040 */ ori    $t8, $t7, 0x4
/* 1044 */ b      .L1058
/* 1048 */ sh     $t8, 0x7A($s0)
.L104C:
/* 104C */ b      .L1058
/* 1050 */ addiu  $v0, $zero, 0x1
.L1054:
/* 1054 */ or     $v0, $zero, $zero
.L1058:
/* 1058 */ lw     $ra, 0x24($sp)
/* 105C */ lw     $s0, 0x18($sp)
/* 1060 */ lw     $s1, 0x1C($sp)
/* 1064 */ jr     $ra
/* 1068 */ addiu  $sp, $sp, 0x40

# End of that sequence: lets the head go back.
glabel movelibSequenceEnd
/* 106C */ lui    $gp, 0x0
/* 1070 */ ori    $gp, $gp, 0x0
/* 1074 */ nop
/* 1078 */ addiu  $sp, $sp, -0x30
/* 107C */ sw     $ra, 0x1C($sp)
/* 1080 */ sw     $gp, 0x18($sp)
/* 1084 */ sw     $a0, 0x30($sp)
/* 1088 */ sw     $a1, 0x34($sp)
/* 108C */ sw     $a2, 0x38($sp)
/* 1090 */ lw     $t9, GOT_objGetSpineJoints($gp)
/* 1094 */ jalr   $t9
/* 1098 */ nop
/* 109C */ lw     $gp, 0x18($sp)
/* 10A0 */ lw     $t6, 0x30($sp)
/* 10A4 */ sw     $v0, 0x28($sp)
/* 10A8 */ lw     $t7, GOT_gDLL_camcontrol($gp)
/* 10AC */ lw     $v1, 0xB8($t6)
/* 10B0 */ or     $a0, $zero, $zero
/* 10B4 */ lw     $t7, 0x0($t7)
/* 10B8 */ sw     $v1, 0x2C($sp)
/* 10BC */ lw     $t8, 0x0($t7)
/* 10C0 */ lw     $t9, 0x48($t8)  # gDLL_camcontrol[17]
/* 10C4 */ jalr   $t9
/* 10C8 */ nop
/* 10CC */ lw     $v1, 0x2C($sp)
/* 10D0 */ lw     $gp, 0x18($sp)
/* 10D4 */ sb     $zero, 0x498($v1)
/* 10D8 */ lw     $t9, GOT_jointChangesLoad($gp)
/* 10DC */ lbu    $a2, 0x4A8($v1)
/* 10E0 */ addiu  $a3, $v1, 0x1C
/* 10E4 */ sw     $a3, 0x24($sp)
/* 10E8 */ lw     $a1, 0x28($sp)
/* 10EC */ jalr   $t9
/* 10F0 */ lw     $a0, 0x30($sp)
/* 10F4 */ lw     $v1, 0x2C($sp)
/* 10F8 */ lw     $gp, 0x18($sp)
/* 10FC */ addiu  $t0, $zero, 0x50
/* 1100 */ sw     $t0, 0x490($v1)
/* 1104 */ lw     $t9, GOT_objFillJointTurns($gp)
/* 1108 */ lw     $a0, 0x24($sp)
/* 110C */ or     $a2, $zero, $zero
/* 1110 */ or     $a3, $zero, $zero
/* 1114 */ jalr   $t9
/* 1118 */ lbu    $a1, 0x4A8($v1)
/* 111C */ lw     $gp, 0x18($sp)
/* 1120 */ lw     $ra, 0x1C($sp)
/* 1124 */ addiu  $sp, $sp, 0x30
/* 1128 */ jr     $ra
/* 112C */ nop

# Moves an object to another at a speed; can follow ground and angles.
# export 10
glabel movelibMoveTo
/* 1130 */ lui    $gp, 0x0
/* 1134 */ ori    $gp, $gp, 0x0
/* 1138 */ nop
/* 113C */ addiu  $sp, $sp, -0x48
/* 1140 */ sw     $s0, 0x1C($sp)
/* 1144 */ or     $s0, $a0, $zero
/* 1148 */ sw     $ra, 0x24($sp)
/* 114C */ sw     $gp, 0x20($sp)
/* 1150 */ sw     $a2, 0x50($sp)
/* 1154 */ sw     $a3, 0x54($sp)
/* 1158 */ bnel   $a1, $zero, .L116C
/* 115C */ lwc1   $f4, 0xC($a1)
/* 1160 */ b      .L14E0
/* 1164 */ or     $v0, $zero, $zero
/* 1168 */ lwc1   $f4, 0xC($a1)
.L116C:
/* 116C */ lwc1   $f6, 0xC($s0)
/* 1170 */ lw     $t9, GOT_sqrtf($gp)
/* 1174 */ sub.s  $f8, $f4, $f6
/* 1178 */ swc1   $f8, 0x3C($sp)
/* 117C */ lwc1   $f16, 0x10($s0)
/* 1180 */ lwc1   $f10, 0x10($a1)
/* 1184 */ sub.s  $f18, $f10, $f16
/* 1188 */ lwc1   $f10, 0x3C($sp)
/* 118C */ swc1   $f18, 0x40($sp)
/* 1190 */ lwc1   $f6, 0x14($s0)
/* 1194 */ lwc1   $f4, 0x14($a1)
/* 1198 */ mul.s  $f16, $f10, $f10
/* 119C */ lwc1   $f18, 0x40($sp)
/* 11A0 */ sub.s  $f8, $f4, $f6
/* 11A4 */ sw     $a1, 0x4C($sp)
/* 11A8 */ mul.s  $f4, $f18, $f18
/* 11AC */ swc1   $f8, 0x44($sp)
/* 11B0 */ lwc1   $f8, 0x44($sp)
/* 11B4 */ mul.s  $f10, $f8, $f8
/* 11B8 */ add.s  $f6, $f16, $f4
/* 11BC */ jalr   $t9
/* 11C0 */ add.s  $f12, $f10, $f6
/* 11C4 */ lui    $at, 0x40A0
/* 11C8 */ lwc1   $f2, 0x50($sp)
/* 11CC */ mtc1   $at, $f18
/* 11D0 */ lw     $gp, 0x20($sp)
/* 11D4 */ lw     $v1, 0x4C($sp)
/* 11D8 */ mul.s  $f16, $f2, $f18
/* 11DC */ swc1   $f0, 0x38($sp)
/* 11E0 */ addiu  $a0, $sp, 0x3C
/* 11E4 */ c.lt.s $f0, $f16
/* 11E8 */ nop
/* 11EC */ bc1f   .L1268
/* 11F0 */ nop
/* 11F4 */ lwc1   $f4, 0xC($v1)
/* 11F8 */ swc1   $f4, 0xC($s0)
/* 11FC */ lwc1   $f8, 0x10($v1)
/* 1200 */ swc1   $f8, 0x10($s0)
/* 1204 */ lwc1   $f10, 0x14($v1)
/* 1208 */ swc1   $f10, 0x14($s0)
/* 120C */ lw     $t6, 0x5C($sp)
/* 1210 */ lbu    $t7, 0x0($t6)
/* 1214 */ andi   $t8, $t7, 0x1
/* 1218 */ beqz   $t8, .L1260
/* 121C */ nop
/* 1220 */ lw     $a1, 0xC($s0)
/* 1224 */ lw     $a2, 0x10($s0)
/* 1228 */ lw     $a3, 0x14($s0)
/* 122C */ addiu  $t9, $sp, 0x34
/* 1230 */ sw     $t9, 0x10($sp)
/* 1234 */ lw     $t9, GOT_hitTrackHeightNearest($gp)
/* 1238 */ sw     $zero, 0x14($sp)
/* 123C */ or     $a0, $s0, $zero
/* 1240 */ jalr   $t9
/* 1244 */ nop
/* 1248 */ bnez   $v0, .L1260
/* 124C */ lw     $gp, 0x20($sp)
/* 1250 */ lwc1   $f6, 0x10($s0)
/* 1254 */ lwc1   $f18, 0x34($sp)
/* 1258 */ sub.s  $f16, $f6, $f18
/* 125C */ swc1   $f16, 0x10($s0)
.L1260:
/* 1260 */ b      .L14E0
/* 1264 */ addiu  $v0, $zero, 0x1
.L1268:
/* 1268 */ lw     $t9, GOT_guNormalize($gp)
/* 126C */ addiu  $a1, $sp, 0x40
/* 1270 */ addiu  $a2, $sp, 0x44
/* 1274 */ jalr   $t9
/* 1278 */ swc1   $f2, 0x50($sp)
/* 127C */ lw     $gp, 0x20($sp)
/* 1280 */ lwc1   $f2, 0x50($sp)
/* 1284 */ lwc1   $f4, 0x3C($sp)
/* 1288 */ lw     $t0, GOT_D_8008C958($gp)
/* 128C */ lw     $v1, 0x4C($sp)
/* 1290 */ or     $a0, $s0, $zero
/* 1294 */ lwc1   $f8, 0x0($t0)
/* 1298 */ addiu  $t4, $sp, 0x34
/* 129C */ mul.s  $f10, $f2, $f8
/* 12A0 */ nop
/* 12A4 */ mul.s  $f6, $f4, $f10
/* 12A8 */ swc1   $f6, 0x24($s0)
/* 12AC */ lwc1   $f16, 0x0($t0)
/* 12B0 */ lwc1   $f18, 0x40($sp)
/* 12B4 */ mul.s  $f8, $f2, $f16
/* 12B8 */ nop
/* 12BC */ mul.s  $f4, $f18, $f8
/* 12C0 */ swc1   $f4, 0x28($s0)
/* 12C4 */ lwc1   $f6, 0x0($t0)
/* 12C8 */ lwc1   $f10, 0x44($sp)
/* 12CC */ mul.s  $f16, $f2, $f6
/* 12D0 */ nop
/* 12D4 */ mul.s  $f18, $f10, $f16
/* 12D8 */ swc1   $f18, 0x2C($s0)
/* 12DC */ lw     $t1, 0x5C($sp)
/* 12E0 */ lbu    $t2, 0x0($t1)
/* 12E4 */ andi   $t3, $t2, 0x1
/* 12E8 */ beqz   $t3, .L1334
/* 12EC */ nop
/* 12F0 */ lw     $t9, GOT_hitTrackHeightNearest($gp)
/* 12F4 */ lw     $a1, 0xC($s0)
/* 12F8 */ lw     $a2, 0x10($s0)
/* 12FC */ lw     $a3, 0x14($s0)
/* 1300 */ swc1   $f2, 0x50($sp)
/* 1304 */ sw     $zero, 0x14($sp)
/* 1308 */ jalr   $t9
/* 130C */ sw     $t4, 0x10($sp)
/* 1310 */ lw     $gp, 0x20($sp)
/* 1314 */ lw     $v1, 0x4C($sp)
/* 1318 */ lwc1   $f2, 0x50($sp)
/* 131C */ bnez   $v0, .L1334
/* 1320 */ lw     $t0, GOT_D_8008C958($gp)
/* 1324 */ lwc1   $f8, 0x10($s0)
/* 1328 */ lwc1   $f4, 0x34($sp)
/* 132C */ sub.s  $f6, $f8, $f4
/* 1330 */ swc1   $f6, 0x10($s0)
.L1334:
/* 1334 */ lw     $t5, 0x5C($sp)
/* 1338 */ lbu    $t6, 0x0($t5)
/* 133C */ andi   $t7, $t6, 0x2
/* 1340 */ beqz   $t7, .L13DC
/* 1344 */ nop
/* 1348 */ lh     $v0, 0x0($s0)
/* 134C */ lh     $t8, 0x0($v1)
/* 1350 */ ori    $at, $zero, 0x8001
/* 1354 */ subu   $a0, $t8, $v0
/* 1358 */ sll    $t1, $a0, 16
/* 135C */ sra    $t2, $t1, 16
/* 1360 */ slt    $at, $t2, $at
/* 1364 */ bnez   $at, .L1380
/* 1368 */ or     $a0, $t2, $zero
/* 136C */ lui    $at, 0xFFFF
/* 1370 */ ori    $at, $at, 0x1
/* 1374 */ addu   $a0, $t2, $at
/* 1378 */ sll    $t3, $a0, 16
/* 137C */ sra    $a0, $t3, 16
.L1380:
/* 1380 */ slti   $at, $a0, -0x8000
/* 1384 */ beqz   $at, .L1398
/* 1388 */ ori    $at, $zero, 0xFFFF
/* 138C */ addu   $a0, $a0, $at
/* 1390 */ sll    $t5, $a0, 16
/* 1394 */ sra    $a0, $t5, 16
.L1398:
/* 1398 */ mtc1   $a0, $f10
/* 139C */ lwc1   $f4, 0x0($t0)
/* 13A0 */ lui    $at, 0x3F00
/* 13A4 */ cvt.s.w $f16, $f10
/* 13A8 */ mul.s  $f6, $f2, $f4
/* 13AC */ mtc1   $at, $f18
/* 13B0 */ mtc1   $v0, $f4
/* 13B4 */ add.s  $f8, $f16, $f18
/* 13B8 */ lwc1   $f16, 0x38($sp)
/* 13BC */ mul.s  $f10, $f8, $f6
/* 13C0 */ cvt.s.w $f8, $f4
/* 13C4 */ div.s  $f18, $f10, $f16
/* 13C8 */ add.s  $f6, $f8, $f18
/* 13CC */ trunc.w.s $f10, $f6
/* 13D0 */ mfc1   $t8, $f10
/* 13D4 */ nop
/* 13D8 */ sh     $t8, 0x0($s0)
.L13DC:
/* 13DC */ lw     $t9, GOT_objMove($gp)
/* 13E0 */ lw     $a1, 0x24($s0)
/* 13E4 */ lw     $a2, 0x28($s0)
/* 13E8 */ lw     $a3, 0x2C($s0)
/* 13EC */ swc1   $f2, 0x50($sp)
/* 13F0 */ jalr   $t9
/* 13F4 */ or     $a0, $s0, $zero
/* 13F8 */ lw     $a1, 0x54($sp)
/* 13FC */ addiu  $at, $zero, -0x1
/* 1400 */ lw     $gp, 0x20($sp)
/* 1404 */ beq    $a1, $at, .L14DC
/* 1408 */ lwc1   $f2, 0x50($sp)
/* 140C */ lh     $t9, 0xA0($s0)
/* 1410 */ or     $a0, $s0, $zero
/* 1414 */ beq    $a1, $t9, .L1438
/* 1418 */ nop
/* 141C */ lw     $t9, GOT_objSetAnim($gp)
/* 1420 */ addiu  $a2, $zero, 0x0
/* 1424 */ or     $a3, $zero, $zero
/* 1428 */ jalr   $t9
/* 142C */ swc1   $f2, 0x50($sp)
/* 1430 */ lw     $gp, 0x20($sp)
/* 1434 */ lwc1   $f2, 0x50($sp)
.L1438:
/* 1438 */ lw     $t9, GOT_arctan2f($gp)
/* 143C */ lwc1   $f12, 0x3C($sp)
/* 1440 */ lwc1   $f14, 0x44($sp)
/* 1444 */ jalr   $t9
/* 1448 */ swc1   $f2, 0x50($sp)
/* 144C */ lh     $t1, 0x0($s0)
/* 1450 */ ori    $at, $zero, 0x8001
/* 1454 */ lw     $gp, 0x20($sp)
/* 1458 */ subu   $a0, $t1, $v0
/* 145C */ sll    $t5, $a0, 16
/* 1460 */ sra    $t6, $t5, 16
/* 1464 */ slt    $at, $t6, $at
/* 1468 */ lwc1   $f2, 0x50($sp)
/* 146C */ bnez   $at, .L1488
/* 1470 */ or     $a0, $t6, $zero
/* 1474 */ lui    $at, 0xFFFF
/* 1478 */ ori    $at, $at, 0x1
/* 147C */ addu   $a0, $t6, $at
/* 1480 */ sll    $t7, $a0, 16
/* 1484 */ sra    $a0, $t7, 16
.L1488:
/* 1488 */ slti   $at, $a0, -0x8000
/* 148C */ beqz   $at, .L14A0
/* 1490 */ ori    $at, $zero, 0xFFFF
/* 1494 */ addu   $a0, $a0, $at
/* 1498 */ sll    $t9, $a0, 16
/* 149C */ sra    $a0, $t9, 16
.L14A0:
/* 14A0 */ lw     $t9, GOT_sinCosF_B($gp)
/* 14A4 */ swc1   $f2, 0x50($sp)
/* 14A8 */ jalr   $t9
/* 14AC */ nop
/* 14B0 */ lwc1   $f2, 0x50($sp)
/* 14B4 */ neg.s  $f16, $f0
/* 14B8 */ lw     $gp, 0x20($sp)
/* 14BC */ mul.s  $f2, $f2, $f16
/* 14C0 */ or     $a0, $s0, $zero
/* 14C4 */ lw     $t9, GOT_objCalcAnimSpeed($gp)
/* 14C8 */ lw     $a2, 0x58($sp)
/* 14CC */ mfc1   $a1, $f2
/* 14D0 */ jalr   $t9
/* 14D4 */ nop
/* 14D8 */ lw     $gp, 0x20($sp)
.L14DC:
/* 14DC */ or     $v0, $zero, $zero
.L14E0:
/* 14E0 */ lw     $ra, 0x24($sp)
/* 14E4 */ lw     $s0, 0x1C($sp)
/* 14E8 */ addiu  $sp, $sp, 0x48
/* 14EC */ jr     $ra
/* 14F0 */ nop

# Goes to a line of curve points and then along it.
# export 11
glabel movelibMoveAlongCurve
/* 14F4 */ lui    $gp, 0x0
/* 14F8 */ ori    $gp, $gp, 0x0
/* 14FC */ nop
/* 1500 */ addiu  $sp, $sp, -0x48
/* 1504 */ sw     $s1, 0x24($sp)
/* 1508 */ sw     $s0, 0x20($sp)
/* 150C */ or     $s0, $a0, $zero
/* 1510 */ lw     $s1, 0x60($sp)
/* 1514 */ sw     $ra, 0x2C($sp)
/* 1518 */ sw     $gp, 0x28($sp)
/* 151C */ sw     $a1, 0x4C($sp)
/* 1520 */ sw     $a3, 0x54($sp)
/* 1524 */ mtc1   $zero, $f4
/* 1528 */ sw     $zero, 0x3C($sp)
/* 152C */ swc1   $f4, 0x38($sp)
/* 1530 */ lw     $v0, 0x0($s1)
/* 1534 */ andi   $t6, $v0, 0x10
/* 1538 */ beqz   $t6, .L1548
/* 153C */ andi   $t7, $v0, 0x4
/* 1540 */ b      .L169C
/* 1544 */ addiu  $v0, $zero, 0x1
.L1548:
/* 1548 */ beqz   $t7, .L15B0
/* 154C */ or     $a0, $s0, $zero
/* 1550 */ lw     $t9, GOT_text($gp)
/* 1554 */ lwc1   $f6, 0x54($sp)
/* 1558 */ or     $a1, $zero, $zero
/* 155C */ addiu  $t9, $t9, %lo(movelibMoveOnHermite)
/* 1560 */ addiu  $a3, $a2, 0x30
/* 1564 */ jalr   $t9
/* 1568 */ swc1   $f6, 0x10($sp)
/* 156C */ beqz   $v0, .L15E0
/* 1570 */ lw     $gp, 0x28($sp)
/* 1574 */ lw     $t9, GOT_text($gp)
/* 1578 */ lui    $at, 0x4348
/* 157C */ mtc1   $at, $f8
/* 1580 */ addiu  $t9, $t9, %lo(movelibStartCurve)
/* 1584 */ or     $a0, $s0, $zero
/* 1588 */ lw     $a1, 0x4C($sp)
/* 158C */ addiu  $a2, $zero, 0x2
/* 1590 */ lbu    $a3, 0x5B($sp)
/* 1594 */ jalr   $t9
/* 1598 */ swc1   $f8, 0x10($sp)
/* 159C */ lw     $t8, 0x0($s1)
/* 15A0 */ lw     $gp, 0x28($sp)
/* 15A4 */ ori    $t9, $t8, 0x8
/* 15A8 */ b      .L15E0
/* 15AC */ sw     $t9, 0x0($s1)
.L15B0:
/* 15B0 */ lw     $t9, GOT_text($gp)
/* 15B4 */ or     $a0, $s0, $zero
/* 15B8 */ lw     $a1, 0x4C($sp)
/* 15BC */ addiu  $t9, $t9, %lo(movelibAdvanceCurve)
/* 15C0 */ jalr   $t9
/* 15C4 */ lw     $a2, 0x54($sp)
/* 15C8 */ lw     $gp, 0x28($sp)
/* 15CC */ beqz   $v0, .L15E0
/* 15D0 */ sw     $v0, 0x3C($sp)
/* 15D4 */ lw     $t0, 0x0($s1)
/* 15D8 */ ori    $t1, $t0, 0x10
/* 15DC */ sw     $t1, 0x0($s1)
.L15E0:
/* 15E0 */ lw     $t9, GOT_objCalcAnimSpeed($gp)
/* 15E4 */ or     $a0, $s0, $zero
/* 15E8 */ lw     $a1, 0x54($sp)
/* 15EC */ jalr   $t9
/* 15F0 */ lw     $a2, 0x5C($sp)
/* 15F4 */ lw     $t2, 0x0($s1)
/* 15F8 */ lw     $gp, 0x28($sp)
/* 15FC */ or     $a0, $s0, $zero
/* 1600 */ andi   $t3, $t2, 0x1
/* 1604 */ beqz   $t3, .L1640
/* 1608 */ addiu  $t4, $sp, 0x38
/* 160C */ lw     $t9, GOT_hitTrackHeightNearest($gp)
/* 1610 */ lw     $a1, 0xC($s0)
/* 1614 */ lw     $a2, 0x10($s0)
/* 1618 */ lw     $a3, 0x14($s0)
/* 161C */ sw     $zero, 0x14($sp)
/* 1620 */ jalr   $t9
/* 1624 */ sw     $t4, 0x10($sp)
/* 1628 */ bnez   $v0, .L1640
/* 162C */ lw     $gp, 0x28($sp)
/* 1630 */ lwc1   $f10, 0x10($s0)
/* 1634 */ lwc1   $f16, 0x38($sp)
/* 1638 */ sub.s  $f18, $f10, $f16
/* 163C */ swc1   $f18, 0x10($s0)
.L1640:
/* 1640 */ lw     $t5, 0x0($s1)
/* 1644 */ andi   $t6, $t5, 0x2
/* 1648 */ beql   $t6, $zero, .L169C
/* 164C */ lw     $v0, 0x3C($sp)
/* 1650 */ lw     $t9, GOT_arctan2f($gp)
/* 1654 */ lwc1   $f4, 0xC($s0)
/* 1658 */ lwc1   $f6, 0x80($s0)
/* 165C */ lwc1   $f8, 0x14($s0)
/* 1660 */ lwc1   $f10, 0x88($s0)
/* 1664 */ sub.s  $f12, $f4, $f6
/* 1668 */ jalr   $t9
/* 166C */ sub.s  $f14, $f8, $f10
/* 1670 */ ori    $at, $zero, 0x8000
/* 1674 */ lh     $v1, 0x0($s0)
/* 1678 */ addu   $t7, $v0, $at
/* 167C */ sll    $t8, $t7, 16
/* 1680 */ sra    $t9, $t8, 16
/* 1684 */ subu   $t0, $t9, $v1
/* 1688 */ sra    $t1, $t0, 3
/* 168C */ lw     $gp, 0x28($sp)
/* 1690 */ addu   $t2, $v1, $t1
/* 1694 */ sh     $t2, 0x0($s0)
/* 1698 */ lw     $v0, 0x3C($sp)
.L169C:
/* 169C */ lw     $ra, 0x2C($sp)
/* 16A0 */ lw     $s0, 0x20($sp)
/* 16A4 */ lw     $s1, 0x24($sp)
/* 16A8 */ jr     $ra
/* 16AC */ addiu  $sp, $sp, 0x48

# curvesMoveStart with fixed types.
glabel movelibStartCurve
/* 16B0 */ lui    $gp, 0x0
/* 16B4 */ ori    $gp, $gp, 0x0
/* 16B8 */ nop
/* 16BC */ addiu  $sp, $sp, -0x30
/* 16C0 */ sw     $ra, 0x24($sp)
/* 16C4 */ sw     $gp, 0x20($sp)
/* 16C8 */ sw     $a0, 0x30($sp)
/* 16CC */ sw     $a1, 0x34($sp)
/* 16D0 */ sw     $a3, 0x3C($sp)
/* 16D4 */ addiu  $at, $zero, 0x1
/* 16D8 */ bne    $a2, $at, .L16EC
/* 16DC */ addiu  $t6, $zero, 0x19
/* 16E0 */ sw     $zero, 0x28($sp)
/* 16E4 */ b      .L16F8
/* 16E8 */ sw     $zero, 0x2C($sp)
.L16EC:
/* 16EC */ addiu  $t7, $zero, 0x15
/* 16F0 */ sw     $t6, 0x28($sp)
/* 16F4 */ sw     $t7, 0x2C($sp)
.L16F8:
/* 16F8 */ lw     $t9, GOT_gDLL_curves($gp)
/* 16FC */ lw     $t8, 0x3C($sp)
/* 1700 */ lw     $a0, 0x34($sp)
/* 1704 */ lw     $t9, 0x0($t9)
/* 1708 */ sw     $t8, 0x10($sp)
/* 170C */ lw     $a1, 0x30($sp)
/* 1710 */ lw     $t0, 0x0($t9)
/* 1714 */ lw     $a2, 0x40($sp)
/* 1718 */ addiu  $a3, $sp, 0x28
/* 171C */ lw     $t9, 0x8C($t0)  # gDLL_curves[34]
/* 1720 */ jalr   $t9
/* 1724 */ nop
/* 1728 */ lw     $gp, 0x20($sp)
/* 172C */ lw     $ra, 0x24($sp)
/* 1730 */ addiu  $sp, $sp, 0x30
/* 1734 */ jr     $ra
/* 1738 */ nop

# Goes on along the curve and sets the position.
glabel movelibAdvanceCurve
/* 173C */ lui    $gp, 0x0
/* 1740 */ ori    $gp, $gp, 0x0
/* 1744 */ nop
/* 1748 */ addiu  $sp, $sp, -0x28
/* 174C */ mtc1   $a2, $f12
/* 1750 */ or     $a2, $a1, $zero
/* 1754 */ sw     $ra, 0x1C($sp)
/* 1758 */ sw     $gp, 0x18($sp)
/* 175C */ sw     $a0, 0x28($sp)
/* 1760 */ sw     $a1, 0x2C($sp)
/* 1764 */ lw     $t9, GOT_curveMoveAdvance($gp)
/* 1768 */ mfc1   $a1, $f12
/* 176C */ or     $a0, $a2, $zero
/* 1770 */ sw     $zero, 0x24($sp)
/* 1774 */ jalr   $t9
/* 1778 */ sw     $a2, 0x2C($sp)
/* 177C */ lw     $gp, 0x18($sp)
/* 1780 */ lw     $v1, 0x24($sp)
/* 1784 */ lw     $a1, 0x28($sp)
/* 1788 */ bnez   $v0, .L179C
/* 178C */ lw     $a2, 0x2C($sp)
/* 1790 */ lw     $t6, 0x10($a2)
/* 1794 */ beql   $t6, $zero, .L17D0
/* 1798 */ lwc1   $f4, 0x68($a2)
.L179C:
/* 179C */ lw     $t7, GOT_gDLL_curves($gp)
/* 17A0 */ sw     $a2, 0x2C($sp)
/* 17A4 */ or     $a0, $a2, $zero
/* 17A8 */ lw     $t7, 0x0($t7)
/* 17AC */ lw     $t8, 0x0($t7)
/* 17B0 */ lw     $t9, 0x90($t8)  # gDLL_curves[35]
/* 17B4 */ jalr   $t9
/* 17B8 */ nop
/* 17BC */ lw     $gp, 0x18($sp)
/* 17C0 */ lw     $a1, 0x28($sp)
/* 17C4 */ lw     $a2, 0x2C($sp)
/* 17C8 */ or     $v1, $v0, $zero
/* 17CC */ lwc1   $f4, 0x68($a2)
.L17D0:
/* 17D0 */ or     $v0, $v1, $zero
/* 17D4 */ swc1   $f4, 0xC($a1)
/* 17D8 */ lwc1   $f6, 0x6C($a2)
/* 17DC */ swc1   $f6, 0x10($a1)
/* 17E0 */ lwc1   $f8, 0x70($a2)
/* 17E4 */ swc1   $f8, 0x14($a1)
/* 17E8 */ lw     $ra, 0x1C($sp)
/* 17EC */ jr     $ra
/* 17F0 */ addiu  $sp, $sp, 0x28

# Sets up a curve to a place, or goes on along it.
glabel movelibMoveOnHermite
/* 17F4 */ lui    $gp, 0x0
/* 17F8 */ ori    $gp, $gp, 0x0
/* 17FC */ nop
/* 1800 */ addiu  $sp, $sp, -0x58
/* 1804 */ sw     $s1, 0x24($sp)
/* 1808 */ sw     $s0, 0x20($sp)
/* 180C */ or     $s0, $a2, $zero
/* 1810 */ or     $s1, $a3, $zero
/* 1814 */ sw     $ra, 0x2C($sp)
/* 1818 */ sw     $gp, 0x28($sp)
/* 181C */ sw     $a0, 0x58($sp)
/* 1820 */ sw     $a1, 0x5C($sp)
/* 1824 */ lw     $t6, 0x5C($sp)
/* 1828 */ sw     $zero, 0x3C($sp)
/* 182C */ beqz   $t6, .L18DC
/* 1830 */ nop
/* 1834 */ mtc1   $zero, $f0
/* 1838 */ lui    $at, 0xC316
/* 183C */ mtc1   $at, $f2
/* 1840 */ swc1   $f0, 0x1C($s0)
/* 1844 */ swc1   $f0, 0x20($s0)
/* 1848 */ swc1   $f0, 0x28($s0)
/* 184C */ swc1   $f0, 0x2C($s0)
/* 1850 */ swc1   $f2, 0x18($s0)
/* 1854 */ swc1   $f2, 0x24($s0)
/* 1858 */ lw     $t9, GOT_vec3fRotateYpr($gp)
/* 185C */ addiu  $a1, $s0, 0x18
/* 1860 */ sw     $a1, 0x38($sp)
/* 1864 */ jalr   $t9
/* 1868 */ lw     $a0, 0x58($sp)
/* 186C */ lw     $v0, 0x5C($sp)
/* 1870 */ sh     $zero, 0x44($sp)
/* 1874 */ lw     $gp, 0x28($sp)
/* 1878 */ lb     $t7, 0x2D($v0)
/* 187C */ addiu  $a3, $s0, 0x24
/* 1880 */ lw     $t9, GOT_vec3fRotateYpr($gp)
/* 1884 */ sh     $t7, 0x42($sp)
/* 1888 */ lb     $t8, 0x2C($v0)
/* 188C */ sw     $a3, 0x34($sp)
/* 1890 */ or     $a1, $a3, $zero
/* 1894 */ addiu  $a0, $sp, 0x40
/* 1898 */ jalr   $t9
/* 189C */ sh     $t8, 0x40($sp)
/* 18A0 */ mtc1   $zero, $f0
/* 18A4 */ lw     $gp, 0x28($sp)
/* 18A8 */ lw     $a3, 0x34($sp)
/* 18AC */ addiu  $t9, $zero, 0xA
/* 18B0 */ swc1   $f0, 0x0($s1)
/* 18B4 */ sw     $t9, 0x10($sp)
/* 18B8 */ lw     $t9, GOT_text($gp)
/* 18BC */ lw     $a1, 0x38($sp)
/* 18C0 */ or     $a0, $s0, $zero
/* 18C4 */ addiu  $t9, $t9, %lo(movelibHermiteLength)
/* 18C8 */ jalr   $t9
/* 18CC */ addiu  $a2, $s0, 0xC
/* 18D0 */ lw     $gp, 0x28($sp)
/* 18D4 */ b      .L1944
/* 18D8 */ swc1   $f0, 0x34($s0)
.L18DC:
/* 18DC */ lw     $t0, GOT_D_8008C950($gp)
/* 18E0 */ lui    $at, 0x3F80
/* 18E4 */ mtc1   $at, $f0
/* 18E8 */ lbu    $t0, 0x0($t0)
/* 18EC */ lui    $at, 0x4F80
/* 18F0 */ lwc1   $f4, 0x68($sp)
/* 18F4 */ mtc1   $t0, $f6
/* 18F8 */ addiu  $t1, $zero, 0x1
/* 18FC */ bgez   $t0, .L1910
/* 1900 */ cvt.s.w $f8, $f6
/* 1904 */ mtc1   $at, $f10
/* 1908 */ nop
/* 190C */ add.s  $f8, $f8, $f10
.L1910:
/* 1910 */ mul.s  $f16, $f4, $f8
/* 1914 */ lwc1   $f18, 0x34($s0)
/* 1918 */ lwc1   $f10, 0x0($s1)
/* 191C */ div.s  $f6, $f16, $f18
/* 1920 */ add.s  $f4, $f10, $f6
/* 1924 */ swc1   $f4, 0x0($s1)
/* 1928 */ lwc1   $f8, 0x0($s1)
/* 192C */ c.le.s $f0, $f8
/* 1930 */ nop
/* 1934 */ bc1fl  .L1948
/* 1938 */ lwc1   $f16, 0x0($s0)
/* 193C */ sw     $t1, 0x3C($sp)
/* 1940 */ swc1   $f0, 0x0($s1)
.L1944:
/* 1944 */ lwc1   $f16, 0x0($s0)
.L1948:
/* 1948 */ lw     $t9, GOT_curveEvalHermite($gp)
/* 194C */ addiu  $a0, $sp, 0x48
/* 1950 */ swc1   $f16, 0x48($sp)
/* 1954 */ lwc1   $f18, 0xC($s0)
/* 1958 */ or     $a2, $zero, $zero
/* 195C */ swc1   $f18, 0x4C($sp)
/* 1960 */ lwc1   $f10, 0x18($s0)
/* 1964 */ swc1   $f10, 0x50($sp)
/* 1968 */ lwc1   $f6, 0x24($s0)
/* 196C */ swc1   $f6, 0x54($sp)
/* 1970 */ jalr   $t9
/* 1974 */ lw     $a1, 0x0($s1)
/* 1978 */ lw     $t2, 0x58($sp)
/* 197C */ lw     $gp, 0x28($sp)
/* 1980 */ addiu  $a0, $sp, 0x48
/* 1984 */ swc1   $f0, 0xC($t2)
/* 1988 */ lwc1   $f4, 0x4($s0)
/* 198C */ lw     $t9, GOT_curveEvalHermite($gp)
/* 1990 */ or     $a2, $zero, $zero
/* 1994 */ swc1   $f4, 0x48($sp)
/* 1998 */ lwc1   $f8, 0x10($s0)
/* 199C */ swc1   $f8, 0x4C($sp)
/* 19A0 */ lwc1   $f16, 0x1C($s0)
/* 19A4 */ swc1   $f16, 0x50($sp)
/* 19A8 */ lwc1   $f18, 0x28($s0)
/* 19AC */ swc1   $f18, 0x54($sp)
/* 19B0 */ jalr   $t9
/* 19B4 */ lw     $a1, 0x0($s1)
/* 19B8 */ lw     $t3, 0x58($sp)
/* 19BC */ lw     $gp, 0x28($sp)
/* 19C0 */ addiu  $a0, $sp, 0x48
/* 19C4 */ swc1   $f0, 0x10($t3)
/* 19C8 */ lwc1   $f10, 0x8($s0)
/* 19CC */ lw     $t9, GOT_curveEvalHermite($gp)
/* 19D0 */ or     $a2, $zero, $zero
/* 19D4 */ swc1   $f10, 0x48($sp)
/* 19D8 */ lwc1   $f6, 0x14($s0)
/* 19DC */ swc1   $f6, 0x4C($sp)
/* 19E0 */ lwc1   $f4, 0x20($s0)
/* 19E4 */ swc1   $f4, 0x50($sp)
/* 19E8 */ lwc1   $f8, 0x2C($s0)
/* 19EC */ swc1   $f8, 0x54($sp)
/* 19F0 */ jalr   $t9
/* 19F4 */ lw     $a1, 0x0($s1)
/* 19F8 */ lw     $t4, 0x58($sp)
/* 19FC */ lw     $gp, 0x28($sp)
/* 1A00 */ swc1   $f0, 0x14($t4)
/* 1A04 */ lw     $v0, 0x3C($sp)
/* 1A08 */ lw     $ra, 0x2C($sp)
/* 1A0C */ lw     $s0, 0x20($sp)
/* 1A10 */ lw     $s1, 0x24($sp)
/* 1A14 */ jr     $ra
/* 1A18 */ addiu  $sp, $sp, 0x58

# Length of a curve from n pieces.
glabel movelibHermiteLength
/* 1A1C */ lui    $gp, 0x0
/* 1A20 */ ori    $gp, $gp, 0x0
/* 1A24 */ nop
/* 1A28 */ addiu  $sp, $sp, -0xB8
/* 1A2C */ sw     $s5, 0x58($sp)
/* 1A30 */ sw     $s4, 0x54($sp)
/* 1A34 */ sw     $s3, 0x50($sp)
/* 1A38 */ sw     $s2, 0x4C($sp)
/* 1A3C */ sw     $s0, 0x44($sp)
/* 1A40 */ lw     $s0, 0xC8($sp)
/* 1A44 */ or     $s2, $a0, $zero
/* 1A48 */ or     $s3, $a2, $zero
/* 1A4C */ or     $s4, $a1, $zero
/* 1A50 */ or     $s5, $a3, $zero
/* 1A54 */ sw     $ra, 0x64($sp)
/* 1A58 */ sw     $gp, 0x60($sp)
/* 1A5C */ sw     $s6, 0x5C($sp)
/* 1A60 */ sw     $s1, 0x48($sp)
/* 1A64 */ sdc1   $f30, 0x38($sp)
/* 1A68 */ sdc1   $f28, 0x30($sp)
/* 1A6C */ sdc1   $f26, 0x28($sp)
/* 1A70 */ sdc1   $f24, 0x20($sp)
/* 1A74 */ sdc1   $f22, 0x18($sp)
/* 1A78 */ sdc1   $f20, 0x10($sp)
/* 1A7C */ lwc1   $f4, 0x8($s2)
/* 1A80 */ addiu  $s6, $s0, 0x1
/* 1A84 */ lwc1   $f24, 0x0($s2)
/* 1A88 */ lwc1   $f2, 0x4($s2)
/* 1A8C */ mtc1   $zero, $f30
/* 1A90 */ slti   $at, $s6, 0x2
/* 1A94 */ addiu  $s1, $zero, 0x1
/* 1A98 */ bnez   $at, .L1BC8
/* 1A9C */ swc1   $f4, 0xA0($sp)
/* 1AA0 */ mtc1   $s0, $f6
/* 1AA4 */ addiu  $s0, $sp, 0x7C
/* 1AA8 */ cvt.s.w $f0, $f6
/* 1AAC */ swc1   $f0, 0x6C($sp)
.L1AB0:
/* 1AB0 */ mtc1   $s1, $f4
/* 1AB4 */ lwc1   $f0, 0x6C($sp)
/* 1AB8 */ lwc1   $f8, 0x0($s2)
/* 1ABC */ cvt.s.w $f6, $f4
/* 1AC0 */ lw     $t9, GOT_curveEvalHermite($gp)
/* 1AC4 */ swc1   $f8, 0x7C($sp)
/* 1AC8 */ lwc1   $f10, 0x0($s3)
/* 1ACC */ or     $a0, $s0, $zero
/* 1AD0 */ or     $a2, $zero, $zero
/* 1AD4 */ div.s  $f20, $f6, $f0
/* 1AD8 */ swc1   $f10, 0x80($sp)
/* 1ADC */ lwc1   $f16, 0x0($s4)
/* 1AE0 */ swc1   $f16, 0x84($sp)
/* 1AE4 */ lwc1   $f18, 0x0($s5)
/* 1AE8 */ swc1   $f2, 0xA4($sp)
/* 1AEC */ swc1   $f18, 0x88($sp)
/* 1AF0 */ mfc1   $a1, $f20
/* 1AF4 */ jalr   $t9
/* 1AF8 */ nop
/* 1AFC */ lwc1   $f8, 0x4($s2)
/* 1B00 */ lw     $gp, 0x60($sp)
/* 1B04 */ mfc1   $a1, $f20
/* 1B08 */ swc1   $f8, 0x7C($sp)
/* 1B0C */ lwc1   $f10, 0x4($s3)
/* 1B10 */ lw     $t9, GOT_curveEvalHermite($gp)
/* 1B14 */ mov.s  $f26, $f0
/* 1B18 */ swc1   $f10, 0x80($sp)
/* 1B1C */ lwc1   $f16, 0x4($s4)
/* 1B20 */ sub.s  $f22, $f0, $f24
/* 1B24 */ or     $a0, $s0, $zero
/* 1B28 */ swc1   $f16, 0x84($sp)
/* 1B2C */ lwc1   $f18, 0x4($s5)
/* 1B30 */ or     $a2, $zero, $zero
/* 1B34 */ jalr   $t9
/* 1B38 */ swc1   $f18, 0x88($sp)
/* 1B3C */ lwc1   $f4, 0x8($s2)
/* 1B40 */ lw     $gp, 0x60($sp)
/* 1B44 */ lwc1   $f2, 0xA4($sp)
/* 1B48 */ swc1   $f4, 0x7C($sp)
/* 1B4C */ lwc1   $f6, 0x8($s3)
/* 1B50 */ lw     $t9, GOT_curveEvalHermite($gp)
/* 1B54 */ mfc1   $a1, $f20
/* 1B58 */ swc1   $f6, 0x80($sp)
/* 1B5C */ lwc1   $f8, 0x8($s4)
/* 1B60 */ mov.s  $f28, $f0
/* 1B64 */ or     $a0, $s0, $zero
/* 1B68 */ swc1   $f8, 0x84($sp)
/* 1B6C */ lwc1   $f10, 0x8($s5)
/* 1B70 */ or     $a2, $zero, $zero
/* 1B74 */ sub.s  $f24, $f0, $f2
/* 1B78 */ jalr   $t9
/* 1B7C */ swc1   $f10, 0x88($sp)
/* 1B80 */ mul.s  $f18, $f22, $f22
/* 1B84 */ lwc1   $f16, 0xA0($sp)
/* 1B88 */ lw     $gp, 0x60($sp)
/* 1B8C */ mul.s  $f4, $f24, $f24
/* 1B90 */ mov.s  $f20, $f0
/* 1B94 */ sub.s  $f2, $f0, $f16
/* 1B98 */ lw     $t9, GOT_sqrtf($gp)
/* 1B9C */ mul.s  $f8, $f2, $f2
/* 1BA0 */ add.s  $f6, $f18, $f4
/* 1BA4 */ jalr   $t9
/* 1BA8 */ add.s  $f12, $f6, $f8
/* 1BAC */ addiu  $s1, $s1, 0x1
/* 1BB0 */ lw     $gp, 0x60($sp)
/* 1BB4 */ add.s  $f30, $f30, $f0
/* 1BB8 */ mov.s  $f24, $f26
/* 1BBC */ mov.s  $f2, $f28
/* 1BC0 */ bne    $s1, $s6, .L1AB0
/* 1BC4 */ swc1   $f20, 0xA0($sp)
.L1BC8:
/* 1BC8 */ mov.s  $f0, $f30
/* 1BCC */ lw     $ra, 0x64($sp)
/* 1BD0 */ ldc1   $f20, 0x10($sp)
/* 1BD4 */ ldc1   $f22, 0x18($sp)
/* 1BD8 */ ldc1   $f24, 0x20($sp)
/* 1BDC */ ldc1   $f26, 0x28($sp)
/* 1BE0 */ ldc1   $f28, 0x30($sp)
/* 1BE4 */ ldc1   $f30, 0x38($sp)
/* 1BE8 */ lw     $s0, 0x44($sp)
/* 1BEC */ lw     $s1, 0x48($sp)
/* 1BF0 */ lw     $s2, 0x4C($sp)
/* 1BF4 */ lw     $s3, 0x50($sp)
/* 1BF8 */ lw     $s4, 0x54($sp)
/* 1BFC */ lw     $s5, 0x58($sp)
/* 1C00 */ lw     $s6, 0x5C($sp)
/* 1C04 */ jr     $ra
/* 1C08 */ addiu  $sp, $sp, 0xB8

# Puts an object at the curve point with a value.
# export 7
glabel movelibPlaceAtTag
/* 1C0C */ lui    $gp, 0x0
/* 1C10 */ ori    $gp, $gp, 0x0
/* 1C14 */ nop
/* 1C18 */ addiu  $sp, $sp, -0x20
/* 1C1C */ sw     $ra, 0x1C($sp)
/* 1C20 */ sw     $gp, 0x18($sp)
/* 1C24 */ slti   $at, $a0, 0x1C
/* 1C28 */ bnez   $at, .L1C38
/* 1C2C */ nop
/* 1C30 */ b      .L1CB8
/* 1C34 */ or     $v0, $zero, $zero
.L1C38:
/* 1C38 */ lw     $t6, GOT_gDLL_curves($gp)
/* 1C3C */ sw     $a1, 0x24($sp)
/* 1C40 */ lw     $t6, 0x0($t6)
/* 1C44 */ lw     $t7, 0x0($t6)
/* 1C48 */ lw     $t9, 0x40($t7)  # gDLL_curves[15]
/* 1C4C */ jalr   $t9
/* 1C50 */ nop
/* 1C54 */ lw     $gp, 0x18($sp)
/* 1C58 */ lw     $a1, 0x24($sp)
/* 1C5C */ bltz   $v0, .L1CB4
/* 1C60 */ or     $a0, $v0, $zero
/* 1C64 */ lw     $t8, GOT_gDLL_curves($gp)
/* 1C68 */ sw     $a1, 0x24($sp)
/* 1C6C */ lw     $t8, 0x0($t8)
/* 1C70 */ lw     $t0, 0x0($t8)
/* 1C74 */ lw     $t9, 0x1C($t0)  # gDLL_curves[6]
/* 1C78 */ jalr   $t9
/* 1C7C */ nop
/* 1C80 */ lw     $a1, 0x24($sp)
/* 1C84 */ lwc1   $f4, 0x8($v0)
/* 1C88 */ lw     $gp, 0x18($sp)
/* 1C8C */ swc1   $f4, 0xC($a1)
/* 1C90 */ lwc1   $f6, 0xC($v0)
/* 1C94 */ swc1   $f6, 0x10($a1)
/* 1C98 */ lwc1   $f8, 0x10($v0)
/* 1C9C */ swc1   $f8, 0x14($a1)
/* 1CA0 */ lb     $t1, 0x2C($v0)
/* 1CA4 */ addiu  $v0, $zero, 0x1
/* 1CA8 */ sll    $t2, $t1, 8
/* 1CAC */ b      .L1CB8
/* 1CB0 */ sh     $t2, 0x0($a1)
.L1CB4:
/* 1CB4 */ or     $v0, $zero, $zero
.L1CB8:
/* 1CB8 */ lw     $ra, 0x1C($sp)
/* 1CBC */ addiu  $sp, $sp, 0x20
/* 1CC0 */ jr     $ra
/* 1CC4 */ nop

# The same, turned to the nearest object of group 9.
# export 9
glabel movelibPlaceAtTagFacing
/* 1CC8 */ lui    $gp, 0x0
/* 1CCC */ ori    $gp, $gp, 0x0
/* 1CD0 */ nop
/* 1CD4 */ addiu  $sp, $sp, -0x38
/* 1CD8 */ sw     $s0, 0x14($sp)
/* 1CDC */ or     $s0, $a1, $zero
/* 1CE0 */ sw     $ra, 0x1C($sp)
/* 1CE4 */ sw     $gp, 0x18($sp)
/* 1CE8 */ lw     $t6, GOT_gDLL_curves($gp)
/* 1CEC */ lui    $at, 0x447A
/* 1CF0 */ mtc1   $at, $f4
/* 1CF4 */ lw     $t6, 0x0($t6)
/* 1CF8 */ swc1   $f4, 0x2C($sp)
/* 1CFC */ lw     $t7, 0x0($t6)
/* 1D00 */ lw     $t9, 0x40($t7)  # gDLL_curves[15]
/* 1D04 */ jalr   $t9
/* 1D08 */ nop
/* 1D0C */ lw     $gp, 0x18($sp)
/* 1D10 */ bltz   $v0, .L1DD4
/* 1D14 */ or     $a0, $v0, $zero
/* 1D18 */ lw     $t8, GOT_gDLL_curves($gp)
/* 1D1C */ lw     $t8, 0x0($t8)
/* 1D20 */ lw     $t0, 0x0($t8)
/* 1D24 */ lw     $t9, 0x1C($t0)  # gDLL_curves[6]
/* 1D28 */ jalr   $t9
/* 1D2C */ nop
/* 1D30 */ sw     $v0, 0x30($sp)
/* 1D34 */ lwc1   $f6, 0x8($v0)
/* 1D38 */ lw     $gp, 0x18($sp)
/* 1D3C */ addiu  $a0, $zero, 0x9
/* 1D40 */ swc1   $f6, 0xC($s0)
/* 1D44 */ lwc1   $f8, 0xC($v0)
/* 1D48 */ addiu  $a1, $s0, 0xC
/* 1D4C */ addiu  $a2, $sp, 0x2C
/* 1D50 */ swc1   $f8, 0x10($s0)
/* 1D54 */ lwc1   $f10, 0x10($v0)
/* 1D58 */ swc1   $f10, 0x14($s0)
/* 1D5C */ lw     $t9, GOT_objFindNearestInGroupTo($gp)
/* 1D60 */ jalr   $t9
/* 1D64 */ nop
/* 1D68 */ beqz   $v0, .L1DBC
/* 1D6C */ lw     $gp, 0x18($sp)
/* 1D70 */ lwc1   $f16, 0xC($v0)
/* 1D74 */ lwc1   $f18, 0xC($s0)
/* 1D78 */ lwc1   $f4, 0x14($v0)
/* 1D7C */ lwc1   $f6, 0x14($s0)
/* 1D80 */ sub.s  $f0, $f16, $f18
/* 1D84 */ lw     $t9, GOT_atan2s($gp)
/* 1D88 */ sub.s  $f2, $f4, $f6
/* 1D8C */ trunc.w.s $f8, $f0
/* 1D90 */ trunc.w.s $f10, $f2
/* 1D94 */ mfc1   $a0, $f8
/* 1D98 */ mfc1   $a1, $f10
/* 1D9C */ jalr   $t9
/* 1DA0 */ nop
/* 1DA4 */ ori    $at, $zero, 0x8000
/* 1DA8 */ addu   $t3, $v0, $at
/* 1DAC */ lw     $gp, 0x18($sp)
/* 1DB0 */ sh     $t3, 0x0($s0)
/* 1DB4 */ b      .L1DD8
/* 1DB8 */ addiu  $v0, $zero, 0x1
.L1DBC:
/* 1DBC */ lw     $t4, 0x30($sp)
/* 1DC0 */ lb     $t5, 0x2C($t4)
/* 1DC4 */ sll    $t6, $t5, 8
/* 1DC8 */ sh     $t6, 0x0($s0)
/* 1DCC */ b      .L1DD8
/* 1DD0 */ addiu  $v0, $zero, 0x1
.L1DD4:
/* 1DD4 */ or     $v0, $zero, $zero
.L1DD8:
/* 1DD8 */ lw     $ra, 0x1C($sp)
/* 1DDC */ lw     $s0, 0x14($sp)
/* 1DE0 */ addiu  $sp, $sp, 0x38
/* 1DE4 */ jr     $ra
/* 1DE8 */ nop

# Distance to the curve point with a value.
# export 8
glabel movelibGetTagDistance
/* 1DEC */ lui    $gp, 0x0
/* 1DF0 */ ori    $gp, $gp, 0x0
/* 1DF4 */ nop
/* 1DF8 */ addiu  $sp, $sp, -0x20
/* 1DFC */ sw     $ra, 0x1C($sp)
/* 1E00 */ sw     $gp, 0x18($sp)
/* 1E04 */ sw     $a0, 0x20($sp)
/* 1E08 */ lw     $t6, GOT_gDLL_curves($gp)
/* 1E0C */ or     $a0, $a1, $zero
/* 1E10 */ lw     $t6, 0x0($t6)
/* 1E14 */ lw     $t7, 0x0($t6)
/* 1E18 */ lw     $t9, 0x40($t7)  # gDLL_curves[15]
/* 1E1C */ jalr   $t9
/* 1E20 */ nop
/* 1E24 */ lw     $gp, 0x18($sp)
/* 1E28 */ bltz   $v0, .L1E54
/* 1E2C */ or     $a1, $v0, $zero
/* 1E30 */ lw     $t8, GOT_gDLL_curves($gp)
/* 1E34 */ lw     $a0, 0x20($sp)
/* 1E38 */ lw     $t8, 0x0($t8)
/* 1E3C */ lw     $t0, 0x0($t8)
/* 1E40 */ lw     $t9, 0x24($t0)  # gDLL_curves[8]
/* 1E44 */ jalr   $t9
/* 1E48 */ nop
/* 1E4C */ b      .L1E60
/* 1E50 */ lw     $gp, 0x18($sp)
.L1E54:
/* 1E54 */ lui    $at, 0xBF80
/* 1E58 */ mtc1   $at, $f0
/* 1E5C */ nop
.L1E60:
/* 1E60 */ lw     $ra, 0x1C($sp)
/* 1E64 */ addiu  $sp, $sp, 0x20
/* 1E68 */ jr     $ra
/* 1E6C */ nop

# Copies two lists with a value for each joint.
# export 6
glabel movelibSetJointLimits
/* 1E70 */ lui    $gp, 0x0
/* 1E74 */ ori    $gp, $gp, 0x0
/* 1E78 */ nop
/* 1E7C */ addiu  $sp, $sp, -0x20
/* 1E80 */ sw     $a3, 0x2C($sp)
/* 1E84 */ or     $a3, $a1, $zero
/* 1E88 */ sw     $ra, 0x1C($sp)
/* 1E8C */ sw     $gp, 0x18($sp)
/* 1E90 */ sw     $a0, 0x20($sp)
/* 1E94 */ sw     $a1, 0x24($sp)
/* 1E98 */ sw     $a2, 0x28($sp)
/* 1E9C */ bnez   $a3, .L1EAC
/* 1EA0 */ lw     $t6, 0x28($sp)
/* 1EA4 */ lw     $a3, GOT_data($gp)
/* 1EA8 */ addiu  $a3, $a3, %lo(data_0)
.L1EAC:
/* 1EAC */ bnel   $t6, $zero, .L1EC4
/* 1EB0 */ lw     $t8, 0x20($sp)
/* 1EB4 */ lw     $t7, GOT_data($gp)
/* 1EB8 */ addiu  $t7, $t7, %lo(data_0)
/* 1EBC */ sw     $t7, 0x28($sp)
/* 1EC0 */ lw     $t8, 0x20($sp)
.L1EC4:
/* 1EC4 */ or     $a0, $a3, $zero
/* 1EC8 */ lbu    $a2, 0x4A8($t8)
/* 1ECC */ addiu  $a1, $t8, 0x454
/* 1ED0 */ sll    $t9, $a2, 1
/* 1ED4 */ or     $a2, $t9, $zero
/* 1ED8 */ lw     $t9, GOT_bcopy($gp)
/* 1EDC */ jalr   $t9
/* 1EE0 */ nop
/* 1EE4 */ lw     $v0, 0x20($sp)
/* 1EE8 */ lw     $gp, 0x18($sp)
/* 1EEC */ lw     $a0, 0x28($sp)
/* 1EF0 */ lbu    $a2, 0x4A8($v0)
/* 1EF4 */ lw     $t9, GOT_bcopy($gp)
/* 1EF8 */ addiu  $a1, $v0, 0x472
/* 1EFC */ sll    $t0, $a2, 1
/* 1F00 */ jalr   $t9
/* 1F04 */ or     $a2, $t0, $zero
/* 1F08 */ lw     $gp, 0x18($sp)
/* 1F0C */ lw     $ra, 0x1C($sp)
/* 1F10 */ addiu  $sp, $sp, 0x20
/* 1F14 */ jr     $ra
/* 1F18 */ nop

# World position of a point of the model.
# export 12
glabel movelibGetVertex
/* 1F1C */ lui    $gp, 0x0
/* 1F20 */ ori    $gp, $gp, 0x0
/* 1F24 */ nop
/* 1F28 */ addiu  $sp, $sp, -0x40
/* 1F2C */ sw     $s1, 0x2C($sp)
/* 1F30 */ sw     $s0, 0x28($sp)
/* 1F34 */ or     $s0, $a1, $zero
/* 1F38 */ or     $s1, $a2, $zero
/* 1F3C */ sw     $ra, 0x34($sp)
/* 1F40 */ sw     $gp, 0x30($sp)
/* 1F44 */ lb     $t7, 0xAD($a0)
/* 1F48 */ lw     $t6, 0x7C($a0)
/* 1F4C */ lw     $v0, 0x54($a0)
/* 1F50 */ sll    $t8, $t7, 2
/* 1F54 */ addu   $t9, $t6, $t8
/* 1F58 */ lw     $t1, 0x0($t9)
/* 1F5C */ beqz   $v0, .L1F84
/* 1F60 */ lw     $t2, 0x0($t1)
/* 1F64 */ lb     $t4, 0x9F($v0)
/* 1F68 */ bnez   $t4, .L1F7C
/* 1F6C */ nop
/* 1F70 */ lbu    $t5, 0x9E($v0)
/* 1F74 */ beql   $t5, $zero, .L1F88
/* 1F78 */ lh     $t7, 0x62($t2)
.L1F7C:
/* 1F7C */ b      .L20E4
/* 1F80 */ or     $v0, $zero, $zero
.L1F84:
/* 1F84 */ lh     $t7, 0x62($t2)
.L1F88:
/* 1F88 */ slt    $at, $s0, $t7
/* 1F8C */ bnel   $at, $zero, .L1FA0
/* 1F90 */ lhu    $v1, 0x34($t1)
/* 1F94 */ b      .L20E4
/* 1F98 */ or     $v0, $zero, $zero
/* 1F9C */ lhu    $v1, 0x34($t1)
.L1FA0:
/* 1FA0 */ sltiu  $v0, $v1, 0x1
/* 1FA4 */ andi   $t6, $v0, 0x8
/* 1FA8 */ beqz   $t6, .L1FB8
/* 1FAC */ sra    $t8, $v1, 1
/* 1FB0 */ b      .L20E4
/* 1FB4 */ or     $v0, $zero, $zero
.L1FB8:
/* 1FB8 */ lbu    $a0, 0x70($t2)
/* 1FBC */ andi   $t9, $t8, 0x1
/* 1FC0 */ sll    $t4, $t9, 2
/* 1FC4 */ addu   $t5, $t1, $t4
/* 1FC8 */ lw     $t3, 0x4($t5)
/* 1FCC */ blez   $a0, .L200C
/* 1FD0 */ or     $v0, $zero, $zero
/* 1FD4 */ lw     $v1, 0x8($t2)
/* 1FD8 */ lh     $t7, 0x16($v1)
/* 1FDC */ slt    $at, $s0, $t7
/* 1FE0 */ bnez   $at, .L200C
/* 1FE4 */ nop
/* 1FE8 */ addiu  $v0, $v0, 0x1
.L1FEC:
/* 1FEC */ slt    $at, $v0, $a0
/* 1FF0 */ beqz   $at, .L200C
/* 1FF4 */ sll    $t6, $v0, 4
/* 1FF8 */ addu   $t8, $v1, $t6
/* 1FFC */ lh     $t9, 0x16($t8)
/* 2000 */ slt    $at, $s0, $t9
/* 2004 */ beql   $at, $zero, .L1FEC
/* 2008 */ addiu  $v0, $v0, 0x1
.L200C:
/* 200C */ bne    $v0, $a0, .L201C
/* 2010 */ sll    $t7, $s0, 4
/* 2014 */ b      .L20E4
/* 2018 */ or     $v0, $zero, $zero
.L201C:
/* 201C */ addu   $v1, $t3, $t7
/* 2020 */ lh     $t6, 0x0($v1)
/* 2024 */ lw     $t4, 0x8($t2)
/* 2028 */ sll    $t5, $v0, 4
/* 202C */ mtc1   $t6, $f4
/* 2030 */ addu   $t0, $t4, $t5
/* 2034 */ cvt.s.w $f6, $f4
/* 2038 */ swc1   $f6, 0x0($s1)
/* 203C */ lh     $t8, 0x2($v1)
/* 2040 */ lw     $a1, 0x0($s1)
/* 2044 */ mtc1   $t8, $f8
/* 2048 */ nop
/* 204C */ cvt.s.w $f10, $f8
/* 2050 */ swc1   $f10, 0x4($s1)
/* 2054 */ lh     $t9, 0x4($v1)
/* 2058 */ lw     $a2, 0x4($s1)
/* 205C */ mtc1   $t9, $f16
/* 2060 */ nop
/* 2064 */ cvt.s.w $f18, $f16
/* 2068 */ swc1   $f18, 0x8($s1)
/* 206C */ lhu    $t6, 0x34($t1)
/* 2070 */ lb     $t5, 0x1($t0)
/* 2074 */ lw     $a3, 0x8($s1)
/* 2078 */ andi   $t8, $t6, 0x1
/* 207C */ sll    $t9, $t8, 2
/* 2080 */ addu   $t4, $t1, $t9
/* 2084 */ sll    $t7, $t5, 6
/* 2088 */ lw     $t5, 0xC($t4)
/* 208C */ lw     $t9, GOT_mtxfTransformPoint($gp)
/* 2090 */ addiu  $t8, $s1, 0x8
/* 2094 */ addiu  $t6, $s1, 0x4
/* 2098 */ sw     $t6, 0x14($sp)
/* 209C */ sw     $t8, 0x18($sp)
/* 20A0 */ sw     $t2, 0x38($sp)
/* 20A4 */ sw     $s1, 0x10($sp)
/* 20A8 */ jalr   $t9
/* 20AC */ addu   $a0, $t7, $t5
/* 20B0 */ lw     $gp, 0x30($sp)
/* 20B4 */ lwc1   $f4, 0x0($s1)
/* 20B8 */ lw     $t2, 0x38($sp)
/* 20BC */ lw     $at, GOT_D_80092A70($gp)
/* 20C0 */ lwc1   $f10, 0x8($s1)
/* 20C4 */ lwc1   $f6, 0x0($at)
/* 20C8 */ lw     $at, GOT_D_80092A74($gp)
/* 20CC */ add.s  $f8, $f4, $f6
/* 20D0 */ swc1   $f8, 0x0($s1)
/* 20D4 */ lwc1   $f16, 0x0($at)
/* 20D8 */ add.s  $f18, $f10, $f16
/* 20DC */ swc1   $f18, 0x8($s1)
/* 20E0 */ lh     $v0, 0x62($t2)
.L20E4:
/* 20E4 */ lw     $ra, 0x34($sp)
/* 20E8 */ lw     $s0, 0x28($sp)
/* 20EC */ lw     $s1, 0x2C($sp)
/* 20F0 */ jr     $ra
/* 20F4 */ addiu  $sp, $sp, 0x40
/* 20F8 */ nop
/* 20FC */ nop

dll_rodata
ro_0:
    .asciz "\n MOVELIB LOADED \n"
    .balign 4
    .asciz "\n MOVELIB FREEDED \n"
    .balign 4
    .asciz " In turn Range "
    .balign 4
    .asciz "Got Curve "
    .balign 4
    .asciz " PathId %i Loc id %i \n"
    .balign 4
    .asciz " Tangent 1 %f %f %f \n"
    .balign 4
    .asciz " Tangent 2 %f %f %f \n"
    .balign 4
    .asciz "t value %f "
    .balign 4
    .asciz "WARNING: Max CreatePoint is Exceeded "
    .balign 4
    .asciz "WARNING: Error Could not find createpoitn node "
    .balign 4
    .asciz " Error Could not find node "
    .balign 4
    .asciz "CURVEPOINT :Error Could not find node "
    .balign 4
ro_134:
    .word 0x3BA3D70A  # 0.005f
ro_138:
    .word 0x3BA3D70A  # 0.005f
ro_13C:
    .word 0x46A37480  # 20922.2f
ro_140:
    .word 0x3BA3D70A  # 0.005f
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000

dll_data
data_0:
    .word 0x00230023
    .word 0x00230023
    .word 0x00230023
    .word 0x00230023
    .word 0x00230023
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
