# DLL 712 (id 0x81F7): DIMSnowHorn1 (objects: DIMSnowHorn1)
# text 0x3460, rodata 0x80, data 0xA0, bss 0x80
.include "dll.inc"

dll_header 21, 1, 1
dll_ctor   DIMSnowHorn1_ctor
dll_dtor   DIMSnowHorn1_dtor
dll_export DIMSnowHorn1_setup  # 0
dll_export DIMSnowHorn1_control  # 1
dll_export DIMSnowHorn1_update  # 2
dll_export DIMSnowHorn1_print  # 3
dll_export DIMSnowHorn1_free  # 4
dll_export DIMSnowHorn1_getModelFlags  # 5
dll_export DIMSnowHorn1_getStateSize  # 6
dll_export DIMSnowHorn1_tryMount  # 7
dll_export DIMSnowHorn1_getMountSide  # 8
dll_export DIMSnowHorn1_getSeatPos  # 9
dll_export DIMSnowHorn1_checkDismount  # 10
dll_export DIMSnowHorn1_getDismountSide  # 11
dll_export DIMSnowHorn1_getCameraFocus  # 12
dll_export DIMSnowHorn1_getRideState  # 13
dll_export DIMSnowHorn1_setRideState  # 14
dll_export DIMSnowHorn1_getSteerLean  # 15
dll_export DIMSnowHorn1_getRiderAnimSpeed  # 16
dll_export DIMSnowHorn1_getRacePlace  # 17
dll_export DIMSnowHorn1_emptyExport18  # 18
dll_export DIMSnowHorn1_applyRiderMatrix  # 19
dll_export DIMSnowHorn1_emptyExport20  # 20
dll_header_end

dll_got
got_import texLoadActual, 0x10
got_import texFreeTexture, 0x14
got_import objAddObjectType, 0x18
got_import gDLL_objfsa, 0x1C
got_import gDLL_objcollide, 0x20
got_import menuSet, 0x24
got_import D_8008CA24, 0x28
got_import objGetPlayer, 0x2C
got_import D_8008C950, 0x30
got_import gDLL_newclouds, 0x34
got_import objLookUpdate, 0x38
got_import joyGetPressed, 0x3C
got_import joyMaskButtons, 0x40
got_import bitTableSet, 0x44
got_import objGetNearestType, 0x48
got_import objBlinkEyes, 0x4C
got_import mtxfFromTransform, 0x50
got_import mtxfTransformPoint, 0x54
got_import camGetActive, 0x58
got_import bitTableGet, 0x5C
got_import joyGetStickXAt, 0x60
got_import joyGetStickYAt, 0x64
got_import joyGetPressedAt, 0x68
got_import joyGetButtonsAt, 0x6C
got_import D_8008C958, 0x70
got_import dlSetCombine, 0x74
got_import dlSetOtherMode, 0x78
got_import dlSetGeometryMode, 0x7C
got_import dlSetPrimColour, 0x80
got_import D_80092A90, 0x84
got_import objDrawModel, 0x88
got_import objGetAttachPoint, 0x8C
got_import objGetAttachPoints, 0x90
got_import objFreeObjectType, 0x94
got_import texResetState, 0x98
got_import gDLL_partfx, 0x9C
got_import mathRnd, 0xA0
got_import objGetAttachMatrix, 0xA4
got_import objGetDefPoint, 0xA8
got_import mtxfMulAffine, 0xAC
got_import objSetNextMatrix, 0xB0
got_import sqrtf, 0xB4
got_import mathSinF, 0xB8
got_import mathCosF, 0xBC
got_import vec3fDistance, 0xC0
got_import objSetAnim, 0xC4
got_import gDLL_animseq, 0xC8
got_import gDLL_hud, 0xCC
got_import objCalcAnimSpeed, 0xD0
dll_gp_relocs
    .word DIMSnowHorn1_fillStateTable
    .word DIMSnowHorn1_ctor
    .word DIMSnowHorn1_dtor
    .word DIMSnowHorn1_setup
    .word DIMSnowHorn1_control
    .word DIMSnowHorn1_updateFocusPoint
    .word DIMSnowHorn1_runStates
    .word DIMSnowHorn1_print
    .word DIMSnowHorn1_free
    .word DIMSnowHorn1_dlSetTextureFrame
    .word DIMSnowHorn1_footDust
    .word DIMSnowHorn1_tryMount
    .word DIMSnowHorn1_checkDismount
    .word DIMSnowHorn1_getCameraFocus
    .word DIMSnowHorn1_getSteerLean
    .word DIMSnowHorn1_getRiderAnimSpeed
    .word DIMSnowHorn1_applyRiderMatrix
    .word DIMSnowHorn1_seqCallback
    .word DIMSnowHorn1_walkToSeqStart
    .word DIMSnowHorn1_updateLookTarget
    .word DIMSnowHorn1_stopMoving
    .word DIMSnowHorn1_stateStart
    .word DIMSnowHorn1_stateStandTalk
    .word DIMSnowHorn1_stateFidgetTalk
    .word DIMSnowHorn1_stateStandTalk2
    .word DIMSnowHorn1_stateFidgetTalk2
    .word DIMSnowHorn1_stateFirstTalk
    .word DIMSnowHorn1_stateWantFirstItem
    .word DIMSnowHorn1_stateWantSecondItem
    .word DIMSnowHorn1_stateStand
    .word DIMSnowHorn1_stateLieDown
    .word DIMSnowHorn1_stateTurn
    .word DIMSnowHorn1_stateWalk
    .word DIMSnowHorn1_stateAttack
dll_data_relocs
dll_got_end

dll_text

# called by ctor: writes the 13 state functions into the table
glabel DIMSnowHorn1_fillStateTable
/* 0000 */ lui    $gp, 0x0
/* 0004 */ ori    $gp, $gp, 0x0
/* 0008 */ nop
/* 000C */ lw     $v0, GOT_bss($gp)
/* 0010 */ addiu  $v0, $v0, %lo(bss_0)
/* 0014 */ lw     $t6, GOT_text($gp)
/* 0018 */ lw     $t7, GOT_text($gp)
/* 001C */ lw     $t8, GOT_text($gp)
/* 0020 */ lw     $t9, GOT_text($gp)
/* 0024 */ addiu  $t6, $t6, %lo(DIMSnowHorn1_stateStart)
/* 0028 */ addiu  $t7, $t7, %lo(DIMSnowHorn1_stateStandTalk)
/* 002C */ addiu  $t8, $t8, %lo(DIMSnowHorn1_stateFidgetTalk)
/* 0030 */ sw     $t6, 0x0($v0)
/* 0034 */ sw     $t7, 0x4($v0)
/* 0038 */ sw     $t8, 0x8($v0)
/* 003C */ addiu  $t9, $t9, %lo(DIMSnowHorn1_stateStandTalk2)
/* 0040 */ lw     $t0, GOT_text($gp)
/* 0044 */ lw     $t1, GOT_text($gp)
/* 0048 */ lw     $t2, GOT_text($gp)
/* 004C */ lw     $t3, GOT_text($gp)
/* 0050 */ lw     $t4, GOT_text($gp)
/* 0054 */ lw     $t5, GOT_text($gp)
/* 0058 */ lw     $t6, GOT_text($gp)
/* 005C */ lw     $t7, GOT_text($gp)
/* 0060 */ lw     $t8, GOT_text($gp)
/* 0064 */ sw     $t9, 0xC($v0)
/* 0068 */ lw     $t9, GOT_text($gp)
/* 006C */ lw     $at, GOT_bss($gp)
/* 0070 */ addiu  $t0, $t0, %lo(DIMSnowHorn1_stateFidgetTalk2)
/* 0074 */ addiu  $t1, $t1, %lo(DIMSnowHorn1_stateFirstTalk)
/* 0078 */ addiu  $t2, $t2, %lo(DIMSnowHorn1_stateWantFirstItem)
/* 007C */ addiu  $t3, $t3, %lo(DIMSnowHorn1_stateWantSecondItem)
/* 0080 */ addiu  $t4, $t4, %lo(DIMSnowHorn1_stateStand)
/* 0084 */ addiu  $t5, $t5, %lo(DIMSnowHorn1_stateLieDown)
/* 0088 */ addiu  $t6, $t6, %lo(DIMSnowHorn1_stateTurn)
/* 008C */ addiu  $t7, $t7, %lo(DIMSnowHorn1_stateWalk)
/* 0090 */ addiu  $t8, $t8, %lo(DIMSnowHorn1_stateAttack)
/* 0094 */ sw     $t0, 0x10($v0)
/* 0098 */ sw     $t1, 0x14($v0)
/* 009C */ sw     $t2, 0x18($v0)
/* 00A0 */ sw     $t3, 0x1C($v0)
/* 00A4 */ sw     $t4, 0x20($v0)
/* 00A8 */ sw     $t5, 0x24($v0)
/* 00AC */ sw     $t6, 0x28($v0)
/* 00B0 */ sw     $t7, 0x2C($v0)
/* 00B4 */ sw     $t8, 0x30($v0)
/* 00B8 */ addiu  $t9, $t9, %lo(DIMSnowHorn1_emptyState)
/* 00BC */ sw     $t9, %lo(bss_34)($at)
/* 00C0 */ jr     $ra
/* 00C4 */ nop

glabel DIMSnowHorn1_ctor
/* 00C8 */ lui    $gp, 0x0
/* 00CC */ ori    $gp, $gp, 0x0
/* 00D0 */ nop
/* 00D4 */ addiu  $sp, $sp, -0x28
/* 00D8 */ sw     $ra, 0x24($sp)
/* 00DC */ sw     $gp, 0x20($sp)
/* 00E0 */ sw     $s2, 0x1C($sp)
/* 00E4 */ sw     $s1, 0x18($sp)
/* 00E8 */ sw     $s0, 0x14($sp)
/* 00EC */ sw     $a0, 0x28($sp)
/* 00F0 */ lw     $t9, GOT_text($gp)
/* 00F4 */ addiu  $t9, $t9, %lo(DIMSnowHorn1_fillStateTable)
/* 00F8 */ jalr   $t9
/* 00FC */ nop
/* 0100 */ lw     $gp, 0x20($sp)
/* 0104 */ lw     $s1, GOT_data($gp)
/* 0108 */ lw     $s0, GOT_bss($gp)
/* 010C */ lw     $s2, GOT_bss($gp)
/* 0110 */ addiu  $s1, $s1, %lo(data_0)
/* 0114 */ addiu  $s0, $s0, %lo(bss_38)
/* 0118 */ addiu  $s2, $s2, %lo(bss_3C)
.L11C:
/* 011C */ lw     $t9, GOT_texLoadActual($gp)
/* 0120 */ lh     $a0, 0x0($s1)
/* 0124 */ or     $a1, $zero, $zero
/* 0128 */ jalr   $t9
/* 012C */ nop
/* 0130 */ addiu  $s0, $s0, 0x4
/* 0134 */ addiu  $s1, $s1, 0x2
/* 0138 */ lw     $gp, 0x20($sp)
/* 013C */ bne    $s0, $s2, .L11C
/* 0140 */ sw     $v0, -0x4($s0)
/* 0144 */ lw     $ra, 0x24($sp)
/* 0148 */ lw     $s0, 0x14($sp)
/* 014C */ lw     $s1, 0x18($sp)
/* 0150 */ lw     $s2, 0x1C($sp)
/* 0154 */ jr     $ra
/* 0158 */ addiu  $sp, $sp, 0x28

glabel DIMSnowHorn1_dtor
/* 015C */ lui    $gp, 0x0
/* 0160 */ ori    $gp, $gp, 0x0
/* 0164 */ nop
/* 0168 */ addiu  $sp, $sp, -0x28
/* 016C */ sw     $ra, 0x24($sp)
/* 0170 */ sw     $gp, 0x20($sp)
/* 0174 */ sw     $s1, 0x1C($sp)
/* 0178 */ sw     $s0, 0x18($sp)
/* 017C */ sw     $a0, 0x28($sp)
/* 0180 */ lw     $s0, GOT_bss($gp)
/* 0184 */ lw     $s1, GOT_bss($gp)
/* 0188 */ addiu  $s0, $s0, %lo(bss_38)
/* 018C */ addiu  $s1, $s1, %lo(bss_3C)
/* 0190 */ lw     $a0, 0x0($s0)
.L194:
/* 0194 */ beql   $a0, $zero, .L1B0
/* 0198 */ addiu  $s0, $s0, 0x4
/* 019C */ lw     $t9, GOT_texFreeTexture($gp)
/* 01A0 */ jalr   $t9
/* 01A4 */ nop
/* 01A8 */ lw     $gp, 0x20($sp)
/* 01AC */ addiu  $s0, $s0, 0x4
.L1B0:
/* 01B0 */ bnel   $s0, $s1, .L194
/* 01B4 */ lw     $a0, 0x0($s0)
/* 01B8 */ lw     $ra, 0x24($sp)
/* 01BC */ lw     $s0, 0x18($sp)
/* 01C0 */ lw     $s1, 0x1C($sp)
/* 01C4 */ jr     $ra
/* 01C8 */ addiu  $sp, $sp, 0x28

# export 0
glabel DIMSnowHorn1_setup
/* 01CC */ lui    $gp, 0x0
/* 01D0 */ ori    $gp, $gp, 0x0
/* 01D4 */ nop
/* 01D8 */ addiu  $sp, $sp, -0x48
/* 01DC */ sw     $s2, 0x24($sp)
/* 01E0 */ sw     $s1, 0x20($sp)
/* 01E4 */ or     $s1, $a1, $zero
/* 01E8 */ or     $s2, $a0, $zero
/* 01EC */ sw     $ra, 0x2C($sp)
/* 01F0 */ sw     $gp, 0x28($sp)
/* 01F4 */ sw     $s0, 0x1C($sp)
/* 01F8 */ sw     $a2, 0x50($sp)
/* 01FC */ lw     $t6, GOT_data($gp)
/* 0200 */ lw     $t9, GOT_text($gp)
/* 0204 */ or     $a0, $s2, $zero
/* 0208 */ lw     $t6, %lo(data_68)($t6)
/* 020C */ addiu  $t9, $t9, %lo(DIMSnowHorn1_seqCallback)
/* 0210 */ addiu  $a1, $zero, 0xB
/* 0214 */ sw     $t6, 0x38($sp)
/* 0218 */ lb     $t7, 0x18($s1)
/* 021C */ sw     $t9, 0xBC($s2)
/* 0220 */ sll    $t8, $t7, 8
/* 0224 */ sh     $t8, 0x0($s2)
/* 0228 */ lw     $t9, GOT_objAddObjectType($gp)
/* 022C */ jalr   $t9
/* 0230 */ nop
/* 0234 */ lw     $s0, 0xB8($s2)
/* 0238 */ lb     $t0, 0x19($s1)
/* 023C */ lw     $gp, 0x28($sp)
/* 0240 */ addiu  $t1, $zero, 0x5
/* 0244 */ addiu  $t2, $zero, 0x3E8
/* 0248 */ sh     $t1, 0x8FE($s0)
/* 024C */ sh     $t2, 0x900($s0)
/* 0250 */ sb     $t0, 0x904($s0)
/* 0254 */ lw     $v0, 0x64($s2)
/* 0258 */ addiu  $t5, $zero, 0x9
/* 025C */ beql   $v0, $zero, .L28C
/* 0260 */ lw     $v0, 0x54($s2)
/* 0264 */ lw     $t3, 0x30($v0)
/* 0268 */ lw     $at, GOT_ro($gp)
/* 026C */ ori    $t4, $t3, 0xA10
/* 0270 */ sw     $t4, 0x30($v0)
/* 0274 */ lw     $v0, 0x64($s2)
/* 0278 */ lwc1   $f6, %lo(ro_0)($at)
/* 027C */ lwc1   $f4, 0x0($v0)
/* 0280 */ mul.s  $f8, $f4, $f6
/* 0284 */ swc1   $f8, 0x2C($v0)
/* 0288 */ lw     $v0, 0x54($s2)
.L28C:
/* 028C */ beqz   $v0, .L298
/* 0290 */ nop
/* 0294 */ sb     $t5, 0xA1($v0)
.L298:
/* 0298 */ lw     $t6, GOT_gDLL_objfsa($gp)
/* 029C */ or     $a0, $s2, $zero
/* 02A0 */ or     $a1, $s0, $zero
/* 02A4 */ lw     $t6, 0x0($t6)
/* 02A8 */ addiu  $a2, $zero, 0xD
/* 02AC */ addiu  $a3, $zero, 0x1
/* 02B0 */ lw     $t7, 0x0($t6)
/* 02B4 */ lw     $t9, 0x4($t7)  # gDLL_objfsa[0]
/* 02B8 */ jalr   $t9
/* 02BC */ nop
/* 02C0 */ lw     $gp, 0x28($sp)
/* 02C4 */ lbu    $v0, 0x904($s0)
/* 02C8 */ lw     $at, GOT_ro($gp)
/* 02CC */ lwc1   $f10, %lo(ro_4)($at)
/* 02D0 */ addiu  $at, $zero, 0x3
/* 02D4 */ sb     $zero, 0x25B($s0)
/* 02D8 */ bne    $v0, $at, .L2F0
/* 02DC */ swc1   $f10, 0x29C($s0)
/* 02E0 */ lbu    $t8, 0x906($s0)
/* 02E4 */ lbu    $v0, 0x904($s0)
/* 02E8 */ ori    $t0, $t8, 0x10
/* 02EC */ sb     $t0, 0x906($s0)
.L2F0:
/* 02F0 */ beqz   $v0, .L3D0
/* 02F4 */ addiu  $at, $zero, 0x2
/* 02F8 */ beq    $v0, $at, .L3D0
/* 02FC */ nop
/* 0300 */ lw     $t1, GOT_gDLL_objcollide($gp)
/* 0304 */ addiu  $s1, $s0, 0x4
/* 0308 */ lui    $a2, 0x20
/* 030C */ lw     $t1, 0x0($t1)
/* 0310 */ ori    $a2, $a2, 0x20
/* 0314 */ or     $a0, $s1, $zero
/* 0318 */ lw     $t2, 0x0($t1)
/* 031C */ lui    $a1, 0x600
/* 0320 */ addiu  $a3, $zero, 0x1
/* 0324 */ lw     $t9, 0x4($t2)  # gDLL_objcollide[0]
/* 0328 */ jalr   $t9
/* 032C */ nop
/* 0330 */ lw     $gp, 0x28($sp)
/* 0334 */ addiu  $t3, $zero, 0x8
/* 0338 */ sw     $t3, 0x10($sp)
/* 033C */ lw     $t4, GOT_gDLL_objcollide($gp)
/* 0340 */ lw     $a2, GOT_data($gp)
/* 0344 */ lw     $a3, GOT_data($gp)
/* 0348 */ lw     $t4, 0x0($t4)
/* 034C */ or     $a0, $s1, $zero
/* 0350 */ addiu  $a1, $zero, 0x2
/* 0354 */ lw     $t5, 0x0($t4)
/* 0358 */ addiu  $a2, $a2, %lo(data_44)
/* 035C */ addiu  $a3, $a3, %lo(data_5C)
/* 0360 */ lw     $t9, 0x8($t5)  # gDLL_objcollide[1]
/* 0364 */ jalr   $t9
/* 0368 */ nop
/* 036C */ lw     $gp, 0x28($sp)
/* 0370 */ addiu  $t6, $sp, 0x38
/* 0374 */ sw     $t6, 0x10($sp)
/* 0378 */ lw     $t7, GOT_gDLL_objcollide($gp)
/* 037C */ lw     $a2, GOT_data($gp)
/* 0380 */ lw     $a3, GOT_data($gp)
/* 0384 */ lw     $t7, 0x0($t7)
/* 0388 */ or     $a0, $s1, $zero
/* 038C */ addiu  $a1, $zero, 0x4
/* 0390 */ lw     $t8, 0x0($t7)
/* 0394 */ addiu  $a2, $a2, %lo(data_4)
/* 0398 */ addiu  $a3, $a3, %lo(data_34)
/* 039C */ lw     $t9, 0xC($t8)  # gDLL_objcollide[2]
/* 03A0 */ jalr   $t9
/* 03A4 */ nop
/* 03A8 */ lw     $gp, 0x28($sp)
/* 03AC */ or     $a0, $s2, $zero
/* 03B0 */ or     $a1, $s1, $zero
/* 03B4 */ lw     $t0, GOT_gDLL_objcollide($gp)
/* 03B8 */ lw     $t0, 0x0($t0)
/* 03BC */ lw     $t1, 0x0($t0)
/* 03C0 */ lw     $t9, 0x20($t1)  # gDLL_objcollide[7]
/* 03C4 */ jalr   $t9
/* 03C8 */ nop
/* 03CC */ lw     $gp, 0x28($sp)
.L3D0:
/* 03D0 */ lw     $t9, GOT_menuSet($gp)
/* 03D4 */ addiu  $a0, $zero, 0x35
/* 03D8 */ jalr   $t9
/* 03DC */ nop
/* 03E0 */ lw     $gp, 0x28($sp)
/* 03E4 */ addiu  $t2, $zero, 0x3
/* 03E8 */ sw     $t2, 0x10($sp)
/* 03EC */ lw     $t3, GOT_D_8008CA24($gp)
/* 03F0 */ or     $a0, $s2, $zero
/* 03F4 */ addiu  $a1, $s0, 0x34C
/* 03F8 */ lw     $t3, 0x4($t3)
/* 03FC */ addiu  $a2, $zero, -0x1FFF
/* 0400 */ addiu  $a3, $zero, 0x2AAA
/* 0404 */ lw     $t4, 0x0($t3)
/* 0408 */ lw     $t9, 0xC($t4)
/* 040C */ jalr   $t9
/* 0410 */ nop
/* 0414 */ lbu    $t5, 0x7F5($s0)
/* 0418 */ lw     $gp, 0x28($sp)
/* 041C */ ori    $t6, $t5, 0x8
/* 0420 */ sb     $t6, 0x7F5($s0)
/* 0424 */ lw     $ra, 0x2C($sp)
/* 0428 */ lw     $s0, 0x1C($sp)
/* 042C */ lw     $s1, 0x20($sp)
/* 0430 */ lw     $s2, 0x24($sp)
/* 0434 */ jr     $ra
/* 0438 */ addiu  $sp, $sp, 0x48

# export 1
glabel DIMSnowHorn1_control
/* 043C */ lui    $gp, 0x0
/* 0440 */ ori    $gp, $gp, 0x0
/* 0444 */ nop
/* 0448 */ addiu  $sp, $sp, -0x48
/* 044C */ sw     $s1, 0x1C($sp)
/* 0450 */ or     $s1, $a0, $zero
/* 0454 */ sw     $ra, 0x24($sp)
/* 0458 */ sw     $gp, 0x20($sp)
/* 045C */ sw     $s0, 0x18($sp)
/* 0460 */ lw     $t9, GOT_objGetPlayer($gp)
/* 0464 */ jalr   $t9
/* 0468 */ nop
/* 046C */ sw     $v0, 0x34($sp)
/* 0470 */ lw     $v1, 0xB8($s1)
/* 0474 */ lw     $gp, 0x20($sp)
/* 0478 */ addiu  $t6, $zero, 0x5
/* 047C */ sw     $v1, 0x3C($sp)
/* 0480 */ sw     $v1, 0x44($sp)
/* 0484 */ sh     $t6, 0x8FE($v1)
/* 0488 */ lbu    $t7, 0xAF($s1)
/* 048C */ addiu  $at, $zero, -0x9
/* 0490 */ and    $t8, $t7, $at
/* 0494 */ sb     $t8, 0xAF($s1)
/* 0498 */ lw     $t9, 0x44($sp)
/* 049C */ addiu  $at, $zero, 0x2
/* 04A0 */ ori    $t2, $t8, 0x8
/* 04A4 */ lbu    $t0, 0x902($t9)
/* 04A8 */ lw     $t7, 0x3C($sp)
/* 04AC */ bne    $t0, $at, .L514
/* 04B0 */ nop
/* 04B4 */ sb     $t2, 0xAF($s1)
/* 04B8 */ lw     $t4, 0x3C($sp)
/* 04BC */ lw     $t5, GOT_D_8008C950($gp)
/* 04C0 */ addiu  $t3, $zero, 0x1
/* 04C4 */ sb     $t3, 0x25B($t4)
/* 04C8 */ lbu    $t5, 0x0($t5)
/* 04CC */ or     $s0, $zero, $zero
/* 04D0 */ blezl  $t5, .L560
/* 04D4 */ lw     $t0, 0x44($sp)
.L4D8:
/* 04D8 */ lw     $t9, GOT_text($gp)
/* 04DC */ or     $a0, $s1, $zero
/* 04E0 */ addiu  $a1, $zero, 0x1
/* 04E4 */ addiu  $t9, $t9, %lo(DIMSnowHorn1_runStates)
/* 04E8 */ jalr   $t9
/* 04EC */ or     $a2, $s0, $zero
/* 04F0 */ lw     $gp, 0x20($sp)
/* 04F4 */ addiu  $s0, $s0, 0x1
/* 04F8 */ lw     $t6, GOT_D_8008C950($gp)
/* 04FC */ lbu    $t6, 0x0($t6)
/* 0500 */ slt    $at, $s0, $t6
/* 0504 */ bnez   $at, .L4D8
/* 0508 */ nop
/* 050C */ b      .L560
/* 0510 */ lw     $t0, 0x44($sp)
.L514:
/* 0514 */ lw     $t8, GOT_gDLL_objcollide($gp)
/* 0518 */ sb     $zero, 0x25B($t7)
/* 051C */ or     $a0, $s1, $zero
/* 0520 */ lw     $t8, 0x0($t8)
/* 0524 */ addiu  $a1, $t7, 0x4
/* 0528 */ lw     $t9, 0x0($t8)
/* 052C */ lw     $t9, 0x20($t9)  # gDLL_objcollide[7]
/* 0530 */ jalr   $t9
/* 0534 */ nop
/* 0538 */ lw     $gp, 0x20($sp)
/* 053C */ or     $a0, $s1, $zero
/* 0540 */ addiu  $a2, $zero, -0x1
/* 0544 */ lw     $t9, GOT_text($gp)
/* 0548 */ lw     $a1, GOT_D_8008C950($gp)
/* 054C */ addiu  $t9, $t9, %lo(DIMSnowHorn1_runStates)
/* 0550 */ jalr   $t9
/* 0554 */ lbu    $a1, 0x0($a1)
/* 0558 */ lw     $gp, 0x20($sp)
/* 055C */ lw     $t0, 0x44($sp)
.L560:
/* 0560 */ lbu    $t1, 0x902($t0)
/* 0564 */ bnez   $t1, .L590
/* 0568 */ nop
/* 056C */ lw     $t2, GOT_gDLL_newclouds($gp)
/* 0570 */ or     $a0, $zero, $zero
/* 0574 */ lw     $t2, 0x0($t2)
/* 0578 */ lw     $t3, 0x0($t2)
/* 057C */ lw     $t9, 0x20($t3)  # gDLL_newclouds[7]
/* 0580 */ jalr   $t9
/* 0584 */ nop
/* 0588 */ b      .L5B0
/* 058C */ lw     $gp, 0x20($sp)
.L590:
/* 0590 */ lw     $t4, GOT_gDLL_newclouds($gp)
/* 0594 */ addiu  $a0, $zero, 0x1
/* 0598 */ lw     $t4, 0x0($t4)
/* 059C */ lw     $t5, 0x0($t4)
/* 05A0 */ lw     $t9, 0x20($t5)  # gDLL_newclouds[7]
/* 05A4 */ jalr   $t9
/* 05A8 */ nop
/* 05AC */ lw     $gp, 0x20($sp)
.L5B0:
/* 05B0 */ lw     $t6, 0x44($sp)
/* 05B4 */ addiu  $at, $zero, 0x2
/* 05B8 */ lbu    $v0, 0x904($t6)
/* 05BC */ beqz   $v0, .L5D4
/* 05C0 */ nop
/* 05C4 */ beq    $v0, $at, .L5D4
/* 05C8 */ nop
/* 05CC */ b      .L614
/* 05D0 */ addiu  $s0, $t6, 0x804
.L5D4:
/* 05D4 */ lw     $t9, GOT_text($gp)
/* 05D8 */ or     $a0, $s1, $zero
/* 05DC */ addiu  $t9, $t9, %lo(DIMSnowHorn1_updateLookTarget)
/* 05E0 */ jalr   $t9
/* 05E4 */ nop
/* 05E8 */ lw     $gp, 0x20($sp)
/* 05EC */ lw     $s0, 0x44($sp)
/* 05F0 */ or     $a0, $s1, $zero
/* 05F4 */ lw     $t9, GOT_objLookUpdate($gp)
/* 05F8 */ addiu  $s0, $s0, 0x804
/* 05FC */ or     $a1, $s0, $zero
/* 0600 */ jalr   $t9
/* 0604 */ addiu  $a2, $zero, 0x0
/* 0608 */ lw     $t7, 0x44($sp)
/* 060C */ lw     $gp, 0x20($sp)
/* 0610 */ lbu    $v0, 0x904($t7)
.L614:
/* 0614 */ addiu  $at, $zero, 0x3
/* 0618 */ beq    $v0, $at, .L62C
/* 061C */ lw     $t8, 0x44($sp)
/* 0620 */ addiu  $at, $zero, 0x1
/* 0624 */ bne    $v0, $at, .L77C
/* 0628 */ nop
.L62C:
/* 062C */ lbu    $v0, 0x902($t8)
/* 0630 */ lw     $t0, 0x3C($sp)
/* 0634 */ bnel   $v0, $zero, .L6E8
/* 0638 */ addiu  $at, $zero, 0x2
/* 063C */ lh     $t1, 0x26C($t0)
/* 0640 */ addiu  $at, $zero, 0x8
/* 0644 */ lw     $a0, 0x34($sp)
/* 0648 */ bnel   $t1, $at, .L6E8
/* 064C */ addiu  $at, $zero, 0x2
/* 0650 */ lw     $t3, 0x68($a0)
/* 0654 */ lw     $t4, 0x0($t3)
/* 0658 */ lw     $t9, 0x11C($t4)
/* 065C */ jalr   $t9
/* 0660 */ nop
/* 0664 */ addiu  $at, $zero, 0x1E
/* 0668 */ bne    $v0, $at, .L77C
/* 066C */ lw     $gp, 0x20($sp)
/* 0670 */ lw     $t9, GOT_joyGetPressed($gp)
/* 0674 */ or     $a0, $zero, $zero
/* 0678 */ jalr   $t9
/* 067C */ nop
/* 0680 */ andi   $t5, $v0, 0x8000
/* 0684 */ beqz   $t5, .L77C
/* 0688 */ lw     $gp, 0x20($sp)
/* 068C */ lw     $t9, GOT_joyMaskButtons($gp)
/* 0690 */ or     $a0, $zero, $zero
/* 0694 */ ori    $a1, $zero, 0x8000
/* 0698 */ jalr   $t9
/* 069C */ nop
/* 06A0 */ lw     $gp, 0x20($sp)
/* 06A4 */ addiu  $a0, $zero, 0x3E3
/* 06A8 */ addiu  $a1, $zero, 0x1
/* 06AC */ lw     $t9, GOT_bitTableSet($gp)
/* 06B0 */ jalr   $t9
/* 06B4 */ nop
/* 06B8 */ lw     $gp, 0x20($sp)
/* 06BC */ addiu  $a0, $zero, 0x5BA
/* 06C0 */ addiu  $a1, $zero, 0x1
/* 06C4 */ lw     $t9, GOT_bitTableSet($gp)
/* 06C8 */ jalr   $t9
/* 06CC */ nop
/* 06D0 */ lw     $t7, 0x44($sp)
/* 06D4 */ lw     $gp, 0x20($sp)
/* 06D8 */ addiu  $t6, $zero, 0x3E8
/* 06DC */ b      .L77C
/* 06E0 */ sh     $t6, 0x900($t7)
/* 06E4 */ addiu  $at, $zero, 0x2
.L6E8:
/* 06E8 */ bne    $v0, $at, .L77C
/* 06EC */ nop
/* 06F0 */ lw     $t9, GOT_joyGetPressed($gp)
/* 06F4 */ or     $a0, $zero, $zero
/* 06F8 */ jalr   $t9
/* 06FC */ nop
/* 0700 */ andi   $t8, $v0, 0x8000
/* 0704 */ beqz   $t8, .L77C
/* 0708 */ lw     $gp, 0x20($sp)
/* 070C */ lw     $t9, GOT_objGetNearestType($gp)
/* 0710 */ lui    $at, 0x42C8
/* 0714 */ mtc1   $at, $f4
/* 0718 */ addiu  $a0, $zero, 0x15
/* 071C */ or     $a1, $s1, $zero
/* 0720 */ addiu  $a2, $sp, 0x38
/* 0724 */ jalr   $t9
/* 0728 */ swc1   $f4, 0x38($sp)
/* 072C */ beqz   $v0, .L77C
/* 0730 */ lw     $gp, 0x20($sp)
/* 0734 */ lw     $t9, GOT_joyMaskButtons($gp)
/* 0738 */ or     $a0, $zero, $zero
/* 073C */ ori    $a1, $zero, 0x8000
/* 0740 */ jalr   $t9
/* 0744 */ nop
/* 0748 */ lw     $gp, 0x20($sp)
/* 074C */ addiu  $a0, $zero, 0x3E3
/* 0750 */ or     $a1, $zero, $zero
/* 0754 */ lw     $t9, GOT_bitTableSet($gp)
/* 0758 */ jalr   $t9
/* 075C */ nop
/* 0760 */ lw     $gp, 0x20($sp)
/* 0764 */ addiu  $a0, $zero, 0x5BB
/* 0768 */ addiu  $a1, $zero, 0x1
/* 076C */ lw     $t9, GOT_bitTableSet($gp)
/* 0770 */ jalr   $t9
/* 0774 */ nop
/* 0778 */ lw     $gp, 0x20($sp)
.L77C:
/* 077C */ lw     $t9, GOT_objBlinkEyes($gp)
/* 0780 */ or     $a0, $s1, $zero
/* 0784 */ or     $a1, $s0, $zero
/* 0788 */ jalr   $t9
/* 078C */ nop
/* 0790 */ lw     $gp, 0x20($sp)
/* 0794 */ or     $a0, $s1, $zero
/* 0798 */ lw     $t9, GOT_text($gp)
/* 079C */ addiu  $t9, $t9, %lo(DIMSnowHorn1_updateFocusPoint)
/* 07A0 */ jalr   $t9
/* 07A4 */ nop
/* 07A8 */ lw     $gp, 0x20($sp)
/* 07AC */ lw     $ra, 0x24($sp)
/* 07B0 */ lw     $s0, 0x18($sp)
/* 07B4 */ lw     $s1, 0x1C($sp)
/* 07B8 */ jr     $ra
/* 07BC */ addiu  $sp, $sp, 0x48

# same code as DIM2PrisonMammo_updateFocusPoint: puts the point (0, -30, -20) of the object into field 0x20 of its 0x64 record (shadow)
glabel DIMSnowHorn1_updateFocusPoint
/* 07C0 */ lui    $gp, 0x0
/* 07C4 */ ori    $gp, $gp, 0x0
/* 07C8 */ nop
/* 07CC */ addiu  $sp, $sp, -0x88
/* 07D0 */ sw     $s0, 0x24($sp)
/* 07D4 */ or     $s0, $a0, $zero
/* 07D8 */ sw     $ra, 0x2C($sp)
/* 07DC */ sw     $gp, 0x28($sp)
/* 07E0 */ lwc1   $f4, 0xC($s0)
/* 07E4 */ lw     $t9, GOT_mtxfFromTransform($gp)
/* 07E8 */ lui    $at, 0x3F80
/* 07EC */ swc1   $f4, 0x7C($sp)
/* 07F0 */ lwc1   $f6, 0x10($s0)
/* 07F4 */ mtc1   $at, $f10
/* 07F8 */ addiu  $a0, $sp, 0x30
/* 07FC */ swc1   $f6, 0x80($sp)
/* 0800 */ lwc1   $f8, 0x14($s0)
/* 0804 */ addiu  $a1, $sp, 0x70
/* 0808 */ swc1   $f8, 0x84($sp)
/* 080C */ lh     $t6, 0x0($s0)
/* 0810 */ sh     $t6, 0x70($sp)
/* 0814 */ lh     $t7, 0x2($s0)
/* 0818 */ sh     $t7, 0x72($sp)
/* 081C */ lh     $t8, 0x4($s0)
/* 0820 */ swc1   $f10, 0x78($sp)
/* 0824 */ jalr   $t9
/* 0828 */ sh     $t8, 0x74($sp)
/* 082C */ lw     $v0, 0x64($s0)
/* 0830 */ lw     $gp, 0x28($sp)
/* 0834 */ addiu  $a0, $sp, 0x30
/* 0838 */ addiu  $t9, $v0, 0x20
/* 083C */ sw     $t9, 0x10($sp)
/* 0840 */ lw     $t9, GOT_mtxfTransformPoint($gp)
/* 0844 */ addiu  $t0, $v0, 0x24
/* 0848 */ addiu  $t1, $v0, 0x28
/* 084C */ sw     $t1, 0x18($sp)
/* 0850 */ sw     $t0, 0x14($sp)
/* 0854 */ addiu  $a1, $zero, 0x0
/* 0858 */ lui    $a2, 0xC1F0
/* 085C */ jalr   $t9
/* 0860 */ lui    $a3, 0xC1A0
/* 0864 */ lw     $gp, 0x28($sp)
/* 0868 */ lw     $ra, 0x2C($sp)
/* 086C */ lw     $s0, 0x24($sp)
/* 0870 */ addiu  $sp, $sp, 0x88
/* 0874 */ jr     $ra
/* 0878 */ nop

# reads pad when ridden (ride state 2), else zero input, drains energy, runs objfsa
glabel DIMSnowHorn1_runStates
/* 087C */ lui    $gp, 0x0
/* 0880 */ ori    $gp, $gp, 0x0
/* 0884 */ nop
/* 0888 */ addiu  $sp, $sp, -0x38
/* 088C */ sw     $ra, 0x24($sp)
/* 0890 */ sw     $gp, 0x20($sp)
/* 0894 */ sw     $s0, 0x1C($sp)
/* 0898 */ sw     $a0, 0x38($sp)
/* 089C */ sw     $a1, 0x3C($sp)
/* 08A0 */ addiu  $at, $zero, -0x1
/* 08A4 */ beq    $a2, $at, .L8C8
/* 08A8 */ addiu  $t9, $zero, 0x1
/* 08AC */ lw     $t7, GOT_D_8008C950($gp)
/* 08B0 */ addiu  $t6, $a2, 0x1
/* 08B4 */ lbu    $t7, 0x0($t7)
/* 08B8 */ xor    $t8, $t6, $t7
/* 08BC */ sltiu  $t8, $t8, 0x1
/* 08C0 */ b      .L8CC
/* 08C4 */ sw     $t8, 0x28($sp)
.L8C8:
/* 08C8 */ sw     $t9, 0x28($sp)
.L8CC:
/* 08CC */ lw     $t9, GOT_camGetActive($gp)
/* 08D0 */ sw     $a2, 0x40($sp)
/* 08D4 */ jalr   $t9
/* 08D8 */ nop
/* 08DC */ lw     $t0, 0x38($sp)
/* 08E0 */ sw     $v0, 0x2C($sp)
/* 08E4 */ lui    $at, 0xFFFF
/* 08E8 */ lw     $s0, 0xB8($t0)
/* 08EC */ ori    $at, $at, 0x7FFF
/* 08F0 */ lw     $gp, 0x20($sp)
/* 08F4 */ lw     $t1, 0x0($s0)
/* 08F8 */ lbu    $t3, 0x902($s0)
/* 08FC */ sb     $zero, 0x348($s0)
/* 0900 */ and    $t2, $t1, $at
/* 0904 */ addiu  $at, $zero, 0x2
/* 0908 */ bne    $t3, $at, .LA10
/* 090C */ sw     $t2, 0x0($s0)
/* 0910 */ lw     $t9, GOT_bitTableGet($gp)
/* 0914 */ addiu  $a0, $zero, 0x3E2
/* 0918 */ jalr   $t9
/* 091C */ nop
/* 0920 */ beqz   $v0, .L938
/* 0924 */ lw     $gp, 0x20($sp)
/* 0928 */ lh     $t4, 0x900($s0)
/* 092C */ lw     $t5, 0x3C($sp)
/* 0930 */ subu   $t6, $t4, $t5
/* 0934 */ sh     $t6, 0x900($s0)
.L938:
/* 0938 */ lw     $t9, GOT_bitTableGet($gp)
/* 093C */ addiu  $a0, $zero, 0x3E9
/* 0940 */ jalr   $t9
/* 0944 */ nop
/* 0948 */ beqz   $v0, .L970
/* 094C */ lw     $gp, 0x20($sp)
/* 0950 */ lw     $t9, GOT_bitTableSet($gp)
/* 0954 */ addiu  $a0, $zero, 0x3E9
/* 0958 */ or     $a1, $zero, $zero
/* 095C */ jalr   $t9
/* 0960 */ nop
/* 0964 */ lw     $gp, 0x20($sp)
/* 0968 */ addiu  $t7, $zero, 0x3E8
/* 096C */ sh     $t7, 0x900($s0)
.L970:
/* 0970 */ lh     $t8, 0x900($s0)
/* 0974 */ bgez   $t8, .L980
/* 0978 */ nop
/* 097C */ sh     $zero, 0x900($s0)
.L980:
/* 0980 */ lw     $t9, GOT_joyGetStickXAt($gp)
/* 0984 */ or     $a0, $zero, $zero
/* 0988 */ lw     $a1, 0x40($sp)
/* 098C */ jalr   $t9
/* 0990 */ nop
/* 0994 */ mtc1   $v0, $f4
/* 0998 */ lw     $gp, 0x20($sp)
/* 099C */ or     $a0, $zero, $zero
/* 09A0 */ cvt.s.w $f6, $f4
/* 09A4 */ swc1   $f6, 0x288($s0)
/* 09A8 */ lw     $t9, GOT_joyGetStickYAt($gp)
/* 09AC */ lw     $a1, 0x40($sp)
/* 09B0 */ jalr   $t9
/* 09B4 */ nop
/* 09B8 */ mtc1   $v0, $f8
/* 09BC */ lw     $gp, 0x20($sp)
/* 09C0 */ or     $a0, $zero, $zero
/* 09C4 */ cvt.s.w $f10, $f8
/* 09C8 */ swc1   $f10, 0x284($s0)
/* 09CC */ lw     $t9, GOT_joyGetPressedAt($gp)
/* 09D0 */ lw     $a1, 0x40($sp)
/* 09D4 */ jalr   $t9
/* 09D8 */ nop
/* 09DC */ lw     $gp, 0x20($sp)
/* 09E0 */ sw     $v0, 0x310($s0)
/* 09E4 */ lw     $a1, 0x40($sp)
/* 09E8 */ lw     $t9, GOT_joyGetButtonsAt($gp)
/* 09EC */ or     $a0, $zero, $zero
/* 09F0 */ jalr   $t9
/* 09F4 */ nop
/* 09F8 */ lw     $gp, 0x20($sp)
/* 09FC */ sw     $v0, 0x30C($s0)
/* 0A00 */ lw     $t9, 0x2C($sp)
/* 0A04 */ lh     $t0, 0x0($t9)
/* 0A08 */ b      .LA28
/* 0A0C */ sh     $t0, 0x324($s0)
.LA10:
/* 0A10 */ mtc1   $zero, $f0
/* 0A14 */ sw     $zero, 0x310($s0)
/* 0A18 */ sw     $zero, 0x30C($s0)
/* 0A1C */ sh     $zero, 0x324($s0)
/* 0A20 */ swc1   $f0, 0x288($s0)
/* 0A24 */ swc1   $f0, 0x284($s0)
.LA28:
/* 0A28 */ lw     $t1, 0x0($s0)
/* 0A2C */ lui    $at, 0x40
/* 0A30 */ or     $t2, $t1, $at
/* 0A34 */ sw     $t2, 0x0($s0)
/* 0A38 */ lw     $t3, 0x28($sp)
/* 0A3C */ lui    $at, 0xFFBF
/* 0A40 */ ori    $at, $at, 0xFFFF
/* 0A44 */ beqz   $t3, .LA50
/* 0A48 */ and    $t5, $t2, $at
/* 0A4C */ sw     $t5, 0x0($s0)
.LA50:
/* 0A50 */ lw     $t6, 0x3C($sp)
/* 0A54 */ lw     $t9, GOT_gDLL_objfsa($gp)
/* 0A58 */ lw     $t7, GOT_bss($gp)
/* 0A5C */ lw     $t8, GOT_bss($gp)
/* 0A60 */ mtc1   $t6, $f16
/* 0A64 */ lw     $t9, 0x0($t9)
/* 0A68 */ addiu  $t7, $t7, %lo(bss_0)
/* 0A6C */ addiu  $t8, $t8, %lo(bss_34)
/* 0A70 */ cvt.s.w $f16, $f16
/* 0A74 */ sw     $t8, 0x14($sp)
/* 0A78 */ sw     $t7, 0x10($sp)
/* 0A7C */ lw     $t0, 0x0($t9)
/* 0A80 */ lw     $a3, GOT_D_8008C958($gp)
/* 0A84 */ lw     $a0, 0x38($sp)
/* 0A88 */ lw     $t9, 0x8($t0)  # gDLL_objfsa[1]
/* 0A8C */ mfc1   $a2, $f16
/* 0A90 */ or     $a1, $s0, $zero
/* 0A94 */ jalr   $t9
/* 0A98 */ lw     $a3, 0x0($a3)
/* 0A9C */ lw     $gp, 0x20($sp)
/* 0AA0 */ lw     $a0, 0x38($sp)
/* 0AA4 */ or     $a1, $s0, $zero
/* 0AA8 */ lw     $t9, GOT_text($gp)
/* 0AAC */ or     $a2, $s0, $zero
/* 0AB0 */ addiu  $t9, $t9, %lo(DIMSnowHorn1_footDust)
/* 0AB4 */ jalr   $t9
/* 0AB8 */ nop
/* 0ABC */ lw     $gp, 0x20($sp)
/* 0AC0 */ lw     $ra, 0x24($sp)
/* 0AC4 */ lw     $s0, 0x1C($sp)
/* 0AC8 */ addiu  $sp, $sp, 0x38
/* 0ACC */ jr     $ra
/* 0AD0 */ nop

# export 2
glabel DIMSnowHorn1_update
/* 0AD4 */ sw     $a0, 0x0($sp)
/* 0AD8 */ jr     $ra
/* 0ADC */ nop

# export 3
glabel DIMSnowHorn1_print
/* 0AE0 */ lui    $gp, 0x0
/* 0AE4 */ ori    $gp, $gp, 0x0
/* 0AE8 */ nop
/* 0AEC */ addiu  $sp, $sp, -0x68
/* 0AF0 */ sw     $s1, 0x24($sp)
/* 0AF4 */ or     $s1, $a0, $zero
/* 0AF8 */ sw     $ra, 0x2C($sp)
/* 0AFC */ sw     $gp, 0x28($sp)
/* 0B00 */ sw     $s0, 0x20($sp)
/* 0B04 */ sw     $a1, 0x6C($sp)
/* 0B08 */ sw     $a2, 0x70($sp)
/* 0B0C */ sw     $a3, 0x74($sp)
/* 0B10 */ lw     $s0, 0xB8($s1)
/* 0B14 */ lbu    $t6, 0x906($s0)
/* 0B18 */ andi   $t7, $t6, 0x10
/* 0B1C */ bnel   $t7, $zero, .LE14
/* 0B20 */ lw     $ra, 0x2C($sp)
/* 0B24 */ lbu    $t8, 0x904($s0)
/* 0B28 */ addiu  $at, $zero, 0x3
/* 0B2C */ bnel   $t8, $at, .LCB8
/* 0B30 */ lb     $t3, 0x7F($sp)
/* 0B34 */ lbu    $t9, 0x902($s0)
/* 0B38 */ addiu  $at, $zero, 0x2
/* 0B3C */ lw     $t0, 0x6C($sp)
/* 0B40 */ bne    $t9, $at, .LCB4
/* 0B44 */ lui    $t2, 0xFC11
/* 0B48 */ lw     $t1, 0x0($t0)
/* 0B4C */ ori    $t2, $t2, 0x9623
/* 0B50 */ lui    $t3, 0xFF2F
/* 0B54 */ sw     $t1, 0x5C($sp)
/* 0B58 */ ori    $t3, $t3, 0xFFFF
/* 0B5C */ sw     $t3, 0x4($t1)
/* 0B60 */ sw     $t2, 0x0($t1)
/* 0B64 */ lw     $t9, GOT_dlSetCombine($gp)
/* 0B68 */ addiu  $a0, $sp, 0x5C
/* 0B6C */ jalr   $t9
/* 0B70 */ nop
/* 0B74 */ lw     $gp, 0x28($sp)
/* 0B78 */ lw     $t4, 0x5C($sp)
/* 0B7C */ lui    $t5, 0xEF00
/* 0B80 */ lui    $t6, 0x50
/* 0B84 */ ori    $t6, $t6, 0x4240
/* 0B88 */ ori    $t5, $t5, 0xC00
/* 0B8C */ sw     $t5, 0x0($t4)
/* 0B90 */ sw     $t6, 0x4($t4)
/* 0B94 */ lw     $t9, GOT_dlSetOtherMode($gp)
/* 0B98 */ addiu  $a0, $sp, 0x5C
/* 0B9C */ jalr   $t9
/* 0BA0 */ nop
/* 0BA4 */ lw     $gp, 0x28($sp)
/* 0BA8 */ lw     $t7, 0x5C($sp)
/* 0BAC */ lui    $t9, 0x20
/* 0BB0 */ ori    $t9, $t9, 0x4
/* 0BB4 */ lui    $t8, 0xD900
/* 0BB8 */ sw     $t8, 0x0($t7)
/* 0BBC */ sw     $t9, 0x4($t7)
/* 0BC0 */ lw     $t9, GOT_dlSetGeometryMode($gp)
/* 0BC4 */ addiu  $a0, $sp, 0x5C
/* 0BC8 */ jalr   $t9
/* 0BCC */ nop
/* 0BD0 */ lw     $gp, 0x28($sp)
/* 0BD4 */ addiu  $t0, $zero, 0xFF
/* 0BD8 */ sw     $t0, 0x10($sp)
/* 0BDC */ lw     $t9, GOT_dlSetPrimColour($gp)
/* 0BE0 */ addiu  $a0, $sp, 0x5C
/* 0BE4 */ addiu  $a1, $zero, 0xFF
/* 0BE8 */ addiu  $a2, $zero, 0xFF
/* 0BEC */ jalr   $t9
/* 0BF0 */ addiu  $a3, $zero, 0xFF
/* 0BF4 */ lw     $gp, 0x28($sp)
/* 0BF8 */ addiu  $a0, $sp, 0x5C
/* 0BFC */ or     $a2, $zero, $zero
/* 0C00 */ lw     $t9, GOT_text($gp)
/* 0C04 */ lw     $a1, GOT_bss($gp)
/* 0C08 */ addiu  $t9, $t9, %lo(DIMSnowHorn1_dlSetTextureFrame)
/* 0C0C */ jalr   $t9
/* 0C10 */ lw     $a1, %lo(bss_38)($a1)
/* 0C14 */ lw     $gp, 0x28($sp)
/* 0C18 */ lw     $t2, 0x5C($sp)
/* 0C1C */ addiu  $at, $zero, 0x5
/* 0C20 */ lui    $t0, 0x5
/* 0C24 */ addiu  $t1, $t2, 0x8
/* 0C28 */ sw     $t1, 0x5C($sp)
/* 0C2C */ lh     $t3, 0x900($s0)
/* 0C30 */ ori    $t0, $t0, 0x50
/* 0C34 */ sw     $t0, 0x4($t2)
/* 0C38 */ div    $zero, $t3, $at
/* 0C3C */ mflo   $t5
/* 0C40 */ addiu  $t4, $t5, 0x50
/* 0C44 */ andi   $t6, $t4, 0xFFF
/* 0C48 */ sll    $t8, $t6, 12
/* 0C4C */ lui    $at, 0xE400
/* 0C50 */ or     $t7, $t8, $at
/* 0C54 */ ori    $t9, $t7, 0x90
/* 0C58 */ sw     $t9, 0x0($t2)
/* 0C5C */ lw     $t2, 0x5C($sp)
/* 0C60 */ lui    $t3, 0xE100
/* 0C64 */ addiu  $t5, $zero, 0x1FF
/* 0C68 */ addiu  $t1, $t2, 0x8
/* 0C6C */ sw     $t1, 0x5C($sp)
/* 0C70 */ sw     $t5, 0x4($t2)
/* 0C74 */ sw     $t3, 0x0($t2)
/* 0C78 */ lw     $t4, 0x5C($sp)
/* 0C7C */ lui    $t7, 0x400
/* 0C80 */ ori    $t7, $t7, 0xFC00
/* 0C84 */ addiu  $t6, $t4, 0x8
/* 0C88 */ sw     $t6, 0x5C($sp)
/* 0C8C */ lui    $t8, 0xF100
/* 0C90 */ sw     $t8, 0x0($t4)
/* 0C94 */ sw     $t7, 0x4($t4)
/* 0C98 */ lw     $t0, GOT_D_80092A90($gp)
/* 0C9C */ addiu  $t9, $zero, 0x1
/* 0CA0 */ lw     $t0, 0x0($t0)
/* 0CA4 */ sb     $t9, 0x28($t0)
/* 0CA8 */ lw     $t1, 0x6C($sp)
/* 0CAC */ lw     $t2, 0x5C($sp)
/* 0CB0 */ sw     $t2, 0x0($t1)
.LCB4:
/* 0CB4 */ lb     $t3, 0x7F($sp)
.LCB8:
/* 0CB8 */ addiu  $at, $zero, -0x1
/* 0CBC */ or     $a0, $s1, $zero
/* 0CC0 */ bne    $t3, $at, .LD38
/* 0CC4 */ lw     $a1, 0x6C($sp)
/* 0CC8 */ lw     $t9, GOT_objDrawModel($gp)
/* 0CCC */ lui    $at, 0x3F80
/* 0CD0 */ mtc1   $at, $f4
/* 0CD4 */ lw     $t5, 0x78($sp)
/* 0CD8 */ lw     $a2, 0x70($sp)
/* 0CDC */ lw     $a3, 0x74($sp)
/* 0CE0 */ sw     $t5, 0x10($sp)
/* 0CE4 */ jalr   $t9
/* 0CE8 */ swc1   $f4, 0x14($sp)
/* 0CEC */ lw     $gp, 0x28($sp)
/* 0CF0 */ addiu  $t4, $s0, 0x868
/* 0CF4 */ sw     $t4, 0x10($sp)
/* 0CF8 */ lw     $t9, GOT_objGetAttachPoint($gp)
/* 0CFC */ or     $a0, $s1, $zero
/* 0D00 */ addiu  $a1, $zero, 0x1
/* 0D04 */ addiu  $a2, $s0, 0x860
/* 0D08 */ addiu  $a3, $s0, 0x864
/* 0D0C */ jalr   $t9
/* 0D10 */ sw     $zero, 0x14($sp)
/* 0D14 */ lw     $gp, 0x28($sp)
/* 0D18 */ or     $a0, $s1, $zero
/* 0D1C */ addiu  $a1, $zero, 0x2
/* 0D20 */ lw     $t9, GOT_objGetAttachPoints($gp)
/* 0D24 */ addiu  $a2, $zero, 0x4
/* 0D28 */ addiu  $a3, $s0, 0x828
/* 0D2C */ jalr   $t9
/* 0D30 */ nop
/* 0D34 */ lw     $gp, 0x28($sp)
.LD38:
/* 0D38 */ lbu    $t6, 0x902($s0)
/* 0D3C */ addiu  $at, $zero, 0x2
/* 0D40 */ lb     $t8, 0x7F($sp)
/* 0D44 */ beql   $t6, $at, .LE14
/* 0D48 */ lw     $ra, 0x2C($sp)
/* 0D4C */ beqz   $t8, .LDE8
/* 0D50 */ or     $a0, $s1, $zero
/* 0D54 */ addiu  $t9, $s0, 0x860
/* 0D58 */ sw     $t9, 0x3C($sp)
/* 0D5C */ lw     $t9, GOT_objDrawModel($gp)
/* 0D60 */ lui    $at, 0x3F80
/* 0D64 */ mtc1   $at, $f6
/* 0D68 */ lw     $t7, 0x78($sp)
/* 0D6C */ addiu  $t0, $s0, 0x864
/* 0D70 */ addiu  $t2, $s0, 0x868
/* 0D74 */ addiu  $t1, $s0, 0x828
/* 0D78 */ sw     $t1, 0x30($sp)
/* 0D7C */ sw     $t2, 0x34($sp)
/* 0D80 */ sw     $t0, 0x38($sp)
/* 0D84 */ lw     $a1, 0x6C($sp)
/* 0D88 */ lw     $a2, 0x70($sp)
/* 0D8C */ lw     $a3, 0x74($sp)
/* 0D90 */ sw     $t7, 0x10($sp)
/* 0D94 */ jalr   $t9
/* 0D98 */ swc1   $f6, 0x14($sp)
/* 0D9C */ lw     $gp, 0x28($sp)
/* 0DA0 */ lw     $t3, 0x34($sp)
/* 0DA4 */ or     $a0, $s1, $zero
/* 0DA8 */ lw     $t9, GOT_objGetAttachPoint($gp)
/* 0DAC */ addiu  $a1, $zero, 0x1
/* 0DB0 */ lw     $a2, 0x3C($sp)
/* 0DB4 */ lw     $a3, 0x38($sp)
/* 0DB8 */ sw     $zero, 0x14($sp)
/* 0DBC */ jalr   $t9
/* 0DC0 */ sw     $t3, 0x10($sp)
/* 0DC4 */ lw     $gp, 0x28($sp)
/* 0DC8 */ or     $a0, $s1, $zero
/* 0DCC */ addiu  $a1, $zero, 0x2
/* 0DD0 */ lw     $t9, GOT_objGetAttachPoints($gp)
/* 0DD4 */ addiu  $a2, $zero, 0x4
/* 0DD8 */ lw     $a3, 0x30($sp)
/* 0DDC */ jalr   $t9
/* 0DE0 */ nop
/* 0DE4 */ lw     $gp, 0x28($sp)
.LDE8:
/* 0DE8 */ lw     $t5, GOT_D_8008CA24($gp)
/* 0DEC */ or     $a0, $s1, $zero
/* 0DF0 */ addiu  $a1, $s0, 0x34C
/* 0DF4 */ lw     $t5, 0x4($t5)
/* 0DF8 */ or     $a2, $zero, $zero
/* 0DFC */ lw     $t4, 0x0($t5)
/* 0E00 */ lw     $t9, 0x10($t4)
/* 0E04 */ jalr   $t9
/* 0E08 */ nop
/* 0E0C */ lw     $gp, 0x28($sp)
/* 0E10 */ lw     $ra, 0x2C($sp)
.LE14:
/* 0E14 */ lw     $s0, 0x20($sp)
/* 0E18 */ lw     $s1, 0x24($sp)
/* 0E1C */ jr     $ra
/* 0E20 */ addiu  $sp, $sp, 0x68

# export 4
glabel DIMSnowHorn1_free
/* 0E24 */ lui    $gp, 0x0
/* 0E28 */ ori    $gp, $gp, 0x0
/* 0E2C */ nop
/* 0E30 */ addiu  $sp, $sp, -0x20
/* 0E34 */ sw     $ra, 0x1C($sp)
/* 0E38 */ sw     $gp, 0x18($sp)
/* 0E3C */ sw     $a1, 0x24($sp)
/* 0E40 */ lw     $t9, GOT_objFreeObjectType($gp)
/* 0E44 */ addiu  $a1, $zero, 0xB
/* 0E48 */ jalr   $t9
/* 0E4C */ nop
/* 0E50 */ lw     $gp, 0x18($sp)
/* 0E54 */ lw     $ra, 0x1C($sp)
/* 0E58 */ addiu  $sp, $sp, 0x20
/* 0E5C */ jr     $ra
/* 0E60 */ nop

# export 5
glabel DIMSnowHorn1_getModelFlags
/* 0E64 */ sw     $a0, 0x0($sp)
/* 0E68 */ addiu  $v0, $zero, 0x43
/* 0E6C */ jr     $ra
/* 0E70 */ nop

# export 6
glabel DIMSnowHorn1_getStateSize
/* 0E74 */ sw     $a0, 0x0($sp)
/* 0E78 */ sw     $a1, 0x4($sp)
/* 0E7C */ addiu  $v0, $zero, 0x90C
/* 0E80 */ jr     $ra
/* 0E84 */ nop

# walks n frames along the texture list and puts that texture into the display list
glabel DIMSnowHorn1_dlSetTextureFrame
/* 0E88 */ lui    $gp, 0x0
/* 0E8C */ ori    $gp, $gp, 0x0
/* 0E90 */ nop
/* 0E94 */ addiu  $sp, $sp, -0x28
/* 0E98 */ sw     $ra, 0x1C($sp)
/* 0E9C */ sw     $gp, 0x18($sp)
/* 0EA0 */ sw     $a0, 0x28($sp)
/* 0EA4 */ lw     $t6, 0x28($sp)
/* 0EA8 */ or     $v1, $zero, $zero
/* 0EAC */ blez   $a2, .LF30
/* 0EB0 */ lw     $a3, 0x0($t6)
/* 0EB4 */ andi   $v0, $a2, 0x3
/* 0EB8 */ beqz   $v0, .LEE4
/* 0EBC */ or     $a0, $v0, $zero
/* 0EC0 */ lw     $v0, 0x14($a1)
.LEC4:
/* 0EC4 */ addiu  $v1, $v1, 0x1
/* 0EC8 */ beqz   $v0, .LED4
/* 0ECC */ nop
/* 0ED0 */ or     $a1, $v0, $zero
.LED4:
/* 0ED4 */ bnel   $a0, $v1, .LEC4
/* 0ED8 */ lw     $v0, 0x14($a1)
/* 0EDC */ beql   $v1, $a2, .LF34
/* 0EE0 */ lw     $t7, 0x8($a1)
.LEE4:
/* 0EE4 */ lw     $v0, 0x14($a1)
.LEE8:
/* 0EE8 */ addiu  $v1, $v1, 0x4
/* 0EEC */ beqz   $v0, .LEFC
/* 0EF0 */ nop
/* 0EF4 */ or     $a1, $v0, $zero
/* 0EF8 */ lw     $v0, 0x14($v0)
.LEFC:
/* 0EFC */ beqz   $v0, .LF0C
/* 0F00 */ nop
/* 0F04 */ or     $a1, $v0, $zero
/* 0F08 */ lw     $v0, 0x14($v0)
.LF0C:
/* 0F0C */ beqz   $v0, .LF1C
/* 0F10 */ nop
/* 0F14 */ or     $a1, $v0, $zero
/* 0F18 */ lw     $v0, 0x14($v0)
.LF1C:
/* 0F1C */ beqz   $v0, .LF28
/* 0F20 */ nop
/* 0F24 */ or     $a1, $v0, $zero
.LF28:
/* 0F28 */ bnel   $v1, $a2, .LEE8
/* 0F2C */ lw     $v0, 0x14($a1)
.LF30:
/* 0F30 */ lw     $t7, 0x8($a1)
.LF34:
/* 0F34 */ lui    $at, 0x8000
/* 0F38 */ ori    $at, $at, 0x20
/* 0F3C */ lw     $t8, 0x0($t7)
/* 0F40 */ addu   $t9, $a1, $at
/* 0F44 */ sw     $t9, 0x4($a3)
/* 0F48 */ addiu  $a3, $a3, 0x8
/* 0F4C */ sw     $t8, -0x8($a3)
/* 0F50 */ or     $v0, $a3, $zero
/* 0F54 */ lui    $t0, 0xDE00
/* 0F58 */ sw     $t0, 0x0($v0)
/* 0F5C */ lw     $t1, 0x8($a1)
/* 0F60 */ lui    $at, 0x8000
/* 0F64 */ ori    $at, $at, 0x8
/* 0F68 */ addu   $t2, $t1, $at
/* 0F6C */ sw     $t2, 0x4($v0)
/* 0F70 */ addiu  $a3, $a3, 0x8
/* 0F74 */ lw     $t9, GOT_texResetState($gp)
/* 0F78 */ sw     $a3, 0x24($sp)
/* 0F7C */ jalr   $t9
/* 0F80 */ nop
/* 0F84 */ lw     $a3, 0x24($sp)
/* 0F88 */ lw     $t3, 0x28($sp)
/* 0F8C */ lw     $gp, 0x18($sp)
/* 0F90 */ sw     $a3, 0x0($t3)
/* 0F94 */ lw     $ra, 0x1C($sp)
/* 0F98 */ jr     $ra
/* 0F9C */ addiu  $sp, $sp, 0x28

# footstep bits 2-0x10 of 0x308: dust particles 0x1F9 at the foot
glabel DIMSnowHorn1_footDust
/* 0FA0 */ lui    $gp, 0x0
/* 0FA4 */ ori    $gp, $gp, 0x0
/* 0FA8 */ nop
/* 0FAC */ addiu  $sp, $sp, -0x78
/* 0FB0 */ sw     $fp, 0x48($sp)
/* 0FB4 */ sw     $s4, 0x34($sp)
/* 0FB8 */ or     $s4, $a0, $zero
/* 0FBC */ or     $fp, $a1, $zero
/* 0FC0 */ sw     $ra, 0x4C($sp)
/* 0FC4 */ sw     $gp, 0x44($sp)
/* 0FC8 */ sw     $s7, 0x40($sp)
/* 0FCC */ sw     $s6, 0x3C($sp)
/* 0FD0 */ sw     $s5, 0x38($sp)
/* 0FD4 */ sw     $s3, 0x30($sp)
/* 0FD8 */ sw     $s2, 0x2C($sp)
/* 0FDC */ sw     $s1, 0x28($sp)
/* 0FE0 */ sw     $s0, 0x24($sp)
/* 0FE4 */ sdc1   $f20, 0x18($sp)
/* 0FE8 */ lw     $v1, 0x308($a2)
/* 0FEC */ or     $v0, $zero, $zero
/* 0FF0 */ addiu  $s7, $zero, 0xC
/* 0FF4 */ andi   $t6, $v1, 0x2
/* 0FF8 */ beqz   $t6, .L1004
/* 0FFC */ andi   $t7, $v1, 0x4
/* 1000 */ addiu  $v0, $zero, 0x1
.L1004:
/* 1004 */ beqz   $t7, .L1018
/* 1008 */ andi   $t0, $v1, 0x8
/* 100C */ ori    $t8, $v0, 0x2
/* 1010 */ andi   $t9, $t8, 0xFF
/* 1014 */ or     $v0, $t9, $zero
.L1018:
/* 1018 */ beqz   $t0, .L1028
/* 101C */ andi   $t3, $v1, 0x10
/* 1020 */ ori    $t1, $v0, 0x4
/* 1024 */ andi   $v0, $t1, 0xFF
.L1028:
/* 1028 */ beqz   $t3, .L1034
/* 102C */ ori    $t4, $v0, 0x8
/* 1030 */ andi   $v0, $t4, 0xFF
.L1034:
/* 1034 */ beqz   $v0, .L111C
/* 1038 */ or     $s6, $zero, $zero
/* 103C */ lw     $at, GOT_ro($gp)
/* 1040 */ lui    $s2, 0x1
/* 1044 */ ori    $s2, $s2, 0x1
/* 1048 */ lw     $s3, GOT_gDLL_partfx($gp)
/* 104C */ addiu  $s1, $sp, 0x5C
/* 1050 */ lwc1   $f20, %lo(ro_8)($at)
.L1054:
/* 1054 */ andi   $t6, $v0, 0x1
/* 1058 */ beqz   $t6, .L1100
/* 105C */ or     $s5, $v0, $zero
/* 1060 */ multu  $s6, $s7
/* 1064 */ lw     $t9, GOT_mathRnd($gp)
/* 1068 */ addiu  $a0, $zero, 0x2
/* 106C */ addiu  $a1, $zero, 0x6
/* 1070 */ mflo   $t7
/* 1074 */ addu   $v0, $fp, $t7
/* 1078 */ lwc1   $f4, 0x828($v0)
/* 107C */ swc1   $f4, 0x68($sp)
/* 1080 */ lwc1   $f6, 0x82C($v0)
/* 1084 */ swc1   $f6, 0x6C($sp)
/* 1088 */ lwc1   $f8, 0x830($v0)
/* 108C */ swc1   $f20, 0x64($sp)
/* 1090 */ jalr   $t9
/* 1094 */ swc1   $f8, 0x70($sp)
/* 1098 */ andi   $t8, $v0, 0xFF
/* 109C */ lw     $gp, 0x44($sp)
/* 10A0 */ beqz   $t8, .L1100
/* 10A4 */ andi   $s0, $v0, 0xFF
.L10A8:
/* 10A8 */ lw     $t9, GOT_mathRnd($gp)
/* 10AC */ or     $a0, $zero, $zero
/* 10B0 */ addiu  $a1, $zero, 0x1
/* 10B4 */ jalr   $t9
/* 10B8 */ nop
/* 10BC */ lw     $t0, 0x0($s3)
/* 10C0 */ addiu  $t9, $zero, -0x1
/* 10C4 */ sw     $t9, 0x10($sp)
/* 10C8 */ sw     $zero, 0x14($sp)
/* 10CC */ lw     $t1, 0x0($t0)
/* 10D0 */ lw     $gp, 0x44($sp)
/* 10D4 */ or     $a0, $s4, $zero
/* 10D8 */ lw     $t9, 0x8($t1)  # gDLL_partfx[1]
/* 10DC */ addiu  $a1, $v0, 0x1F9
/* 10E0 */ or     $a2, $s1, $zero
/* 10E4 */ jalr   $t9
/* 10E8 */ or     $a3, $s2, $zero
/* 10EC */ addiu  $s0, $s0, -0x1
/* 10F0 */ andi   $t2, $s0, 0xFF
/* 10F4 */ lw     $gp, 0x44($sp)
/* 10F8 */ bnez   $t2, .L10A8
/* 10FC */ or     $s0, $t2, $zero
.L1100:
/* 1100 */ srl    $v0, $s5, 1
/* 1104 */ addiu  $s6, $s6, 0x1
/* 1108 */ andi   $t3, $v0, 0xFF
/* 110C */ andi   $t4, $s6, 0xFF
/* 1110 */ or     $v0, $t3, $zero
/* 1114 */ bnez   $t3, .L1054
/* 1118 */ or     $s6, $t4, $zero
.L111C:
/* 111C */ lw     $ra, 0x4C($sp)
/* 1120 */ ldc1   $f20, 0x18($sp)
/* 1124 */ lw     $s0, 0x24($sp)
/* 1128 */ lw     $s1, 0x28($sp)
/* 112C */ lw     $s2, 0x2C($sp)
/* 1130 */ lw     $s3, 0x30($sp)
/* 1134 */ lw     $s4, 0x34($sp)
/* 1138 */ lw     $s5, 0x38($sp)
/* 113C */ lw     $s6, 0x3C($sp)
/* 1140 */ lw     $s7, 0x40($sp)
/* 1144 */ lw     $fp, 0x48($sp)
/* 1148 */ jr     $ra
/* 114C */ addiu  $sp, $sp, 0x78

# true when standing in state 8, player's item export gives 0x1E and A is pressed
# export 7
glabel DIMSnowHorn1_tryMount
/* 1150 */ lui    $gp, 0x0
/* 1154 */ ori    $gp, $gp, 0x0
/* 1158 */ nop
/* 115C */ addiu  $sp, $sp, -0x28
/* 1160 */ sw     $ra, 0x1C($sp)
/* 1164 */ sw     $gp, 0x18($sp)
/* 1168 */ lw     $v0, 0xB8($a0)
/* 116C */ lbu    $t6, 0x904($v0)
/* 1170 */ or     $a2, $v0, $zero
/* 1174 */ beqz   $t6, .L119C
/* 1178 */ nop
/* 117C */ lbu    $t7, 0x904($v0)
/* 1180 */ addiu  $at, $zero, 0x2
/* 1184 */ beq    $t7, $at, .L119C
/* 1188 */ nop
/* 118C */ lh     $t8, 0x26C($v0)
/* 1190 */ addiu  $at, $zero, 0x8
/* 1194 */ beql   $t8, $at, .L11A8
/* 1198 */ lw     $t9, 0xC0($a0)
.L119C:
/* 119C */ b      .L123C
/* 11A0 */ or     $v0, $zero, $zero
/* 11A4 */ lw     $t9, 0xC0($a0)
.L11A8:
/* 11A8 */ beql   $t9, $zero, .L11BC
/* 11AC */ sw     $a2, 0x20($sp)
/* 11B0 */ b      .L123C
/* 11B4 */ or     $v0, $zero, $zero
/* 11B8 */ sw     $a2, 0x20($sp)
.L11BC:
/* 11BC */ lw     $t0, 0x68($a1)
/* 11C0 */ or     $a0, $a1, $zero
/* 11C4 */ lw     $t1, 0x0($t0)
/* 11C8 */ lw     $t9, 0x11C($t1)
/* 11CC */ jalr   $t9
/* 11D0 */ nop
/* 11D4 */ addiu  $at, $zero, 0x1E
/* 11D8 */ lw     $gp, 0x18($sp)
/* 11DC */ bne    $v0, $at, .L1238
/* 11E0 */ lw     $a2, 0x20($sp)
/* 11E4 */ lw     $t9, GOT_joyGetPressed($gp)
/* 11E8 */ or     $a0, $zero, $zero
/* 11EC */ sw     $a2, 0x20($sp)
/* 11F0 */ jalr   $t9
/* 11F4 */ nop
/* 11F8 */ andi   $t2, $v0, 0x8000
/* 11FC */ lw     $gp, 0x18($sp)
/* 1200 */ beqz   $t2, .L1238
/* 1204 */ lw     $a2, 0x20($sp)
/* 1208 */ lw     $t9, GOT_joyMaskButtons($gp)
/* 120C */ or     $a0, $zero, $zero
/* 1210 */ ori    $a1, $zero, 0x8000
/* 1214 */ jalr   $t9
/* 1218 */ sw     $a2, 0x20($sp)
/* 121C */ lw     $a2, 0x20($sp)
/* 1220 */ lw     $gp, 0x18($sp)
/* 1224 */ addiu  $v0, $zero, 0x1
/* 1228 */ lbu    $t3, 0x906($a2)
/* 122C */ ori    $t4, $t3, 0x4
/* 1230 */ b      .L123C
/* 1234 */ sb     $t4, 0x906($a2)
.L1238:
/* 1238 */ or     $v0, $zero, $zero
.L123C:
/* 123C */ lw     $ra, 0x1C($sp)
/* 1240 */ addiu  $sp, $sp, 0x28
/* 1244 */ jr     $ra
/* 1248 */ nop

# 1 or 2 from field 0x908; player picks his mounting animation by it
# export 8
glabel DIMSnowHorn1_getMountSide
/* 124C */ lw     $v0, 0xB8($a0)
/* 1250 */ addiu  $v1, $zero, 0x2
/* 1254 */ lbu    $t6, 0x908($v0)
/* 1258 */ beqz   $t6, .L1268
/* 125C */ nop
/* 1260 */ b      .L1268
/* 1264 */ addiu  $v1, $zero, 0x1
.L1268:
/* 1268 */ or     $v0, $v1, $zero
/* 126C */ jr     $ra
/* 1270 */ nop

# returns the saved attach point where the rider sits
# export 9
glabel DIMSnowHorn1_getSeatPos
/* 1274 */ lw     $v0, 0xB8($a0)
/* 1278 */ lwc1   $f4, 0x860($v0)
/* 127C */ swc1   $f4, 0x0($a1)
/* 1280 */ lwc1   $f6, 0x864($v0)
/* 1284 */ swc1   $f6, 0x0($a2)
/* 1288 */ lwc1   $f8, 0x868($v0)
/* 128C */ swc1   $f8, 0x0($a3)
/* 1290 */ jr     $ra
/* 1294 */ nop

# true once if flag 2 is set: rider gets off, clears bit 0x3E3
# export 10
glabel DIMSnowHorn1_checkDismount
/* 1298 */ lui    $gp, 0x0
/* 129C */ ori    $gp, $gp, 0x0
/* 12A0 */ nop
/* 12A4 */ addiu  $sp, $sp, -0x28
/* 12A8 */ sw     $ra, 0x1C($sp)
/* 12AC */ sw     $gp, 0x18($sp)
/* 12B0 */ sw     $a1, 0x2C($sp)
/* 12B4 */ lw     $v1, 0xB8($a0)
/* 12B8 */ or     $v0, $zero, $zero
/* 12BC */ lbu    $t6, 0x906($v1)
/* 12C0 */ andi   $t7, $t6, 0x2
/* 12C4 */ beqz   $t7, .L1300
/* 12C8 */ nop
/* 12CC */ lw     $t9, GOT_bitTableSet($gp)
/* 12D0 */ addiu  $a0, $zero, 0x3E3
/* 12D4 */ or     $a1, $zero, $zero
/* 12D8 */ jalr   $t9
/* 12DC */ sw     $v1, 0x24($sp)
/* 12E0 */ lw     $v1, 0x24($sp)
/* 12E4 */ addiu  $at, $zero, -0x3
/* 12E8 */ lw     $gp, 0x18($sp)
/* 12EC */ lbu    $t8, 0x906($v1)
/* 12F0 */ addiu  $v0, $zero, 0x1
/* 12F4 */ and    $t9, $t8, $at
/* 12F8 */ b      .L1300
/* 12FC */ sb     $t9, 0x906($v1)
.L1300:
/* 1300 */ lw     $ra, 0x1C($sp)
/* 1304 */ addiu  $sp, $sp, 0x28
/* 1308 */ jr     $ra
/* 130C */ nop

# 1 or 2 from field 0x907; player picks his animation for getting off
# export 11
glabel DIMSnowHorn1_getDismountSide
/* 1310 */ lw     $v0, 0xB8($a0)
/* 1314 */ addiu  $v1, $zero, 0x1
/* 1318 */ lbu    $t6, 0x907($v0)
/* 131C */ beqz   $t6, .L132C
/* 1320 */ nop
/* 1324 */ b      .L132C
/* 1328 */ addiu  $v1, $zero, 0x2
.L132C:
/* 132C */ or     $v0, $v1, $zero
/* 1330 */ jr     $ra
/* 1334 */ nop

# point (0, 80, -25) in the animal's space; player hands it to the camera as focus
# export 12
glabel DIMSnowHorn1_getCameraFocus
/* 1338 */ lui    $gp, 0x0
/* 133C */ ori    $gp, $gp, 0x0
/* 1340 */ nop
/* 1344 */ addiu  $sp, $sp, -0x88
/* 1348 */ sw     $s0, 0x24($sp)
/* 134C */ or     $s0, $a0, $zero
/* 1350 */ sw     $ra, 0x2C($sp)
/* 1354 */ sw     $gp, 0x28($sp)
/* 1358 */ sw     $a1, 0x8C($sp)
/* 135C */ sw     $a2, 0x90($sp)
/* 1360 */ sw     $a3, 0x94($sp)
/* 1364 */ lwc1   $f4, 0xC($s0)
/* 1368 */ lw     $t9, GOT_mtxfFromTransform($gp)
/* 136C */ lui    $at, 0x3F80
/* 1370 */ swc1   $f4, 0x3C($sp)
/* 1374 */ lwc1   $f6, 0x10($s0)
/* 1378 */ mtc1   $at, $f10
/* 137C */ addiu  $a0, $sp, 0x48
/* 1380 */ swc1   $f6, 0x40($sp)
/* 1384 */ lwc1   $f8, 0x14($s0)
/* 1388 */ addiu  $a1, $sp, 0x30
/* 138C */ swc1   $f8, 0x44($sp)
/* 1390 */ lh     $t6, 0x0($s0)
/* 1394 */ sh     $t6, 0x30($sp)
/* 1398 */ lh     $t7, 0x2($s0)
/* 139C */ sh     $t7, 0x32($sp)
/* 13A0 */ lh     $t8, 0x4($s0)
/* 13A4 */ swc1   $f10, 0x38($sp)
/* 13A8 */ jalr   $t9
/* 13AC */ sh     $t8, 0x34($sp)
/* 13B0 */ lw     $t9, 0x8C($sp)
/* 13B4 */ lw     $gp, 0x28($sp)
/* 13B8 */ lw     $t0, 0x90($sp)
/* 13BC */ sw     $t9, 0x10($sp)
/* 13C0 */ lw     $t9, GOT_mtxfTransformPoint($gp)
/* 13C4 */ lw     $t1, 0x94($sp)
/* 13C8 */ addiu  $a0, $sp, 0x48
/* 13CC */ addiu  $a1, $zero, 0x0
/* 13D0 */ lui    $a2, 0x42A0
/* 13D4 */ lui    $a3, 0xC1C8
/* 13D8 */ sw     $t0, 0x14($sp)
/* 13DC */ jalr   $t9
/* 13E0 */ sw     $t1, 0x18($sp)
/* 13E4 */ lw     $gp, 0x28($sp)
/* 13E8 */ lw     $ra, 0x2C($sp)
/* 13EC */ lw     $s0, 0x24($sp)
/* 13F0 */ addiu  $sp, $sp, 0x88
/* 13F4 */ jr     $ra
/* 13F8 */ nop

# always 0; other vehicles return their ride state in this slot
# export 13
glabel DIMSnowHorn1_getRideState
/* 13FC */ sw     $a0, 0x0($sp)
/* 1400 */ or     $v0, $zero, $zero
/* 1404 */ jr     $ra
/* 1408 */ nop

# stores the state the player sets: 1 mounting, 2 riding, 3 getting off, 0 free
# export 14
glabel DIMSnowHorn1_setRideState
/* 140C */ lw     $v0, 0xB8($a0)
/* 1410 */ sb     $a1, 0x902($v0)
/* 1414 */ jr     $ra
/* 1418 */ nop

# always 0: no lean for the rider's blend animation
# export 15
glabel DIMSnowHorn1_getSteerLean
/* 141C */ lui    $gp, 0x0
/* 1420 */ ori    $gp, $gp, 0x0
/* 1424 */ nop
/* 1428 */ sw     $a0, 0x0($sp)
/* 142C */ mtc1   $zero, $f4
/* 1430 */ nop
/* 1434 */ swc1   $f4, 0x0($a1)
/* 1438 */ sw     $zero, 0x0($a2)
/* 143C */ jr     $ra
/* 1440 */ nop

# speed for the rider's animation: negated own speed while in state 11, else 0.005
# export 16
glabel DIMSnowHorn1_getRiderAnimSpeed
/* 1444 */ lui    $gp, 0x0
/* 1448 */ ori    $gp, $gp, 0x0
/* 144C */ nop
/* 1450 */ lw     $v0, 0xB8($a0)
/* 1454 */ addiu  $at, $zero, 0xB
/* 1458 */ mtc1   $zero, $f0
/* 145C */ lh     $t6, 0x26C($v0)
/* 1460 */ bne    $t6, $at, .L1478
/* 1464 */ nop
/* 1468 */ lwc1   $f4, 0x298($v0)
/* 146C */ neg.s  $f6, $f4
/* 1470 */ b      .L1484
/* 1474 */ swc1   $f6, 0x0($a1)
.L1478:
/* 1478 */ lw     $at, GOT_ro($gp)
/* 147C */ lwc1   $f8, %lo(ro_C)($at)
/* 1480 */ swc1   $f8, 0x0($a1)
.L1484:
/* 1484 */ jr     $ra
/* 1488 */ nop

# always 0; race vehicles return their place in this slot
# export 17
glabel DIMSnowHorn1_getRacePlace
/* 148C */ sw     $a0, 0x0($sp)
/* 1490 */ or     $v0, $zero, $zero
/* 1494 */ jr     $ra
/* 1498 */ nop

# does nothing
# export 18
glabel DIMSnowHorn1_emptyExport18
/* 149C */ sw     $a0, 0x0($sp)
/* 14A0 */ jr     $ra
/* 14A4 */ nop

# builds matrix of attach point 1 at the given scale and makes it current for the rider
# export 19
glabel DIMSnowHorn1_applyRiderMatrix
/* 14A8 */ lui    $gp, 0x0
/* 14AC */ ori    $gp, $gp, 0x0
/* 14B0 */ nop
/* 14B4 */ addiu  $sp, $sp, -0x50
/* 14B8 */ sw     $ra, 0x24($sp)
/* 14BC */ sw     $gp, 0x20($sp)
/* 14C0 */ sw     $a0, 0x50($sp)
/* 14C4 */ sw     $a1, 0x54($sp)
/* 14C8 */ lw     $t9, GOT_objGetAttachMatrix($gp)
/* 14CC */ lw     $a0, 0x50($sp)
/* 14D0 */ addiu  $a1, $zero, 0x1
/* 14D4 */ jalr   $t9
/* 14D8 */ nop
/* 14DC */ lw     $gp, 0x20($sp)
/* 14E0 */ addiu  $t6, $sp, 0x40
/* 14E4 */ sw     $v0, 0x4C($sp)
/* 14E8 */ lw     $t9, GOT_objGetDefPoint($gp)
/* 14EC */ sw     $t6, 0x10($sp)
/* 14F0 */ lw     $a0, 0x50($sp)
/* 14F4 */ addiu  $a1, $zero, 0x1
/* 14F8 */ addiu  $a2, $sp, 0x48
/* 14FC */ jalr   $t9
/* 1500 */ addiu  $a3, $sp, 0x44
/* 1504 */ lwc1   $f4, 0x48($sp)
/* 1508 */ lwc1   $f6, 0x44($sp)
/* 150C */ lwc1   $f8, 0x40($sp)
/* 1510 */ lw     $t7, 0x50($sp)
/* 1514 */ sh     $zero, 0x28($sp)
/* 1518 */ sh     $zero, 0x2A($sp)
/* 151C */ sh     $zero, 0x2C($sp)
/* 1520 */ swc1   $f4, 0x34($sp)
/* 1524 */ swc1   $f6, 0x38($sp)
/* 1528 */ swc1   $f8, 0x3C($sp)
/* 152C */ lw     $t8, 0x50($t7)
/* 1530 */ lwc1   $f10, 0x54($sp)
/* 1534 */ lw     $gp, 0x20($sp)
/* 1538 */ lwc1   $f16, 0x4($t8)
/* 153C */ addiu  $a1, $sp, 0x28
/* 1540 */ lw     $t9, GOT_mtxfFromTransform($gp)
/* 1544 */ div.s  $f18, $f10, $f16
/* 1548 */ lw     $a0, GOT_bss($gp)
/* 154C */ addiu  $a0, $a0, %lo(bss_40)
/* 1550 */ jalr   $t9
/* 1554 */ swc1   $f18, 0x30($sp)
/* 1558 */ lw     $gp, 0x20($sp)
/* 155C */ lw     $a1, 0x4C($sp)
/* 1560 */ lw     $a0, GOT_bss($gp)
/* 1564 */ lw     $t9, GOT_mtxfMulAffine($gp)
/* 1568 */ addiu  $a0, $a0, %lo(bss_40)
/* 156C */ jalr   $t9
/* 1570 */ or     $a2, $a0, $zero
/* 1574 */ lw     $gp, 0x20($sp)
/* 1578 */ lw     $t9, GOT_objSetNextMatrix($gp)
/* 157C */ lw     $a0, GOT_bss($gp)
/* 1580 */ jalr   $t9
/* 1584 */ addiu  $a0, $a0, %lo(bss_40)
/* 1588 */ lw     $gp, 0x20($sp)
/* 158C */ lw     $ra, 0x24($sp)
/* 1590 */ addiu  $sp, $sp, 0x50
/* 1594 */ jr     $ra
/* 1598 */ nop

# sequence callback: picks the state to be in after the sequence, by variant 0x904
glabel DIMSnowHorn1_seqCallback
/* 159C */ lui    $gp, 0x0
/* 15A0 */ ori    $gp, $gp, 0x0
/* 15A4 */ nop
/* 15A8 */ addiu  $sp, $sp, -0x30
/* 15AC */ sw     $s0, 0x14($sp)
/* 15B0 */ or     $s0, $a2, $zero
/* 15B4 */ sw     $ra, 0x1C($sp)
/* 15B8 */ sw     $gp, 0x18($sp)
/* 15BC */ sw     $a0, 0x30($sp)
/* 15C0 */ sw     $a1, 0x34($sp)
/* 15C4 */ sw     $a3, 0x3C($sp)
/* 15C8 */ lw     $t6, 0x30($sp)
/* 15CC */ addiu  $v0, $zero, 0x1
/* 15D0 */ lw     $t0, 0xB8($t6)
/* 15D4 */ sw     $t0, 0x2C($sp)
/* 15D8 */ lbu    $t7, 0xAF($t6)
/* 15DC */ ori    $t8, $t7, 0x8
/* 15E0 */ sb     $t8, 0xAF($t6)
/* 15E4 */ lbu    $v1, 0x904($t0)
/* 15E8 */ beql   $v1, $zero, .L1614
/* 15EC */ sb     $zero, 0x62($s0)
/* 15F0 */ beq    $v1, $v0, .L1694
/* 15F4 */ addiu  $at, $zero, 0x2
/* 15F8 */ beq    $v1, $at, .L172C
/* 15FC */ addiu  $at, $zero, 0x3
/* 1600 */ beq    $v1, $at, .L175C
/* 1604 */ lw     $t5, 0x30($sp)
/* 1608 */ b      .L1848
/* 160C */ lb     $v0, 0x62($s0)
/* 1610 */ sb     $zero, 0x62($s0)
.L1614:
/* 1614 */ lw     $t9, 0x30($sp)
/* 1618 */ addiu  $at, $zero, -0x1
/* 161C */ lh     $t1, 0xB4($t9)
/* 1620 */ bne    $t1, $at, .L1668
/* 1624 */ nop
/* 1628 */ lbu    $t2, 0x98($s0)
/* 162C */ or     $v0, $zero, $zero
/* 1630 */ blez   $t2, .L1668
/* 1634 */ nop
.L1638:
/* 1638 */ lw     $t9, GOT_bitTableSet($gp)
/* 163C */ addiu  $a0, $zero, 0x17B
/* 1640 */ addiu  $a1, $zero, 0x1
/* 1644 */ jalr   $t9
/* 1648 */ sw     $v0, 0x20($sp)
/* 164C */ lw     $v0, 0x20($sp)
/* 1650 */ lbu    $t3, 0x98($s0)
/* 1654 */ lw     $gp, 0x18($sp)
/* 1658 */ addiu  $v0, $v0, 0x1
/* 165C */ slt    $at, $v0, $t3
/* 1660 */ bnez   $at, .L1638
/* 1664 */ nop
.L1668:
/* 1668 */ lw     $t4, GOT_gDLL_objfsa($gp)
/* 166C */ lw     $a0, 0x30($sp)
/* 1670 */ lw     $a1, 0x2C($sp)
/* 1674 */ lw     $t4, 0x0($t4)
/* 1678 */ addiu  $a2, $zero, 0x1
/* 167C */ lw     $t5, 0x0($t4)
/* 1680 */ lw     $t9, 0x14($t5)  # gDLL_objfsa[4]
/* 1684 */ jalr   $t9
/* 1688 */ nop
/* 168C */ b      .L1844
/* 1690 */ lw     $gp, 0x18($sp)
.L1694:
/* 1694 */ sb     $zero, 0x62($s0)
/* 1698 */ lw     $t7, 0x30($sp)
/* 169C */ addiu  $at, $zero, -0x1
/* 16A0 */ lh     $t8, 0xB4($t7)
/* 16A4 */ beql   $t8, $at, .L1704
/* 16A8 */ addiu  $a2, $zero, 0x8
/* 16AC */ lbu    $t6, 0x905($t0)
/* 16B0 */ sltiu  $at, $t6, 0x5
/* 16B4 */ beqz   $at, .L16F8
/* 16B8 */ nop
/* 16BC */ lw     $at, GOT_ro($gp)
/* 16C0 */ sll    $t6, $t6, 2
/* 16C4 */ addu   $at, $at, $t6
/* 16C8 */ lw     $t6, %lo(jtbl_10)($at)
/* 16CC */ addu   $t6, $t6, $gp
/* 16D0 */ jr     $t6
/* 16D4 */ nop
.L16D8:
/* 16D8 */ b      .L1704
/* 16DC */ addiu  $a2, $zero, 0x6
.L16E0:
/* 16E0 */ b      .L1704
/* 16E4 */ addiu  $a2, $zero, 0x6
.L16E8:
/* 16E8 */ b      .L1704
/* 16EC */ addiu  $a2, $zero, 0x7
.L16F0:
/* 16F0 */ b      .L1704
/* 16F4 */ addiu  $a2, $zero, 0x7
.L16F8:
/* 16F8 */ b      .L1704
/* 16FC */ addiu  $a2, $zero, 0x8
/* 1700 */ addiu  $a2, $zero, 0x8
.L1704:
/* 1704 */ lw     $t1, GOT_gDLL_objfsa($gp)
/* 1708 */ lw     $a0, 0x30($sp)
/* 170C */ lw     $a1, 0x2C($sp)
/* 1710 */ lw     $t1, 0x0($t1)
/* 1714 */ lw     $t2, 0x0($t1)
/* 1718 */ lw     $t9, 0x14($t2)  # gDLL_objfsa[4]
/* 171C */ jalr   $t9
/* 1720 */ nop
/* 1724 */ b      .L1844
/* 1728 */ lw     $gp, 0x18($sp)
.L172C:
/* 172C */ lw     $t3, GOT_gDLL_objfsa($gp)
/* 1730 */ sb     $zero, 0x62($s0)
/* 1734 */ lw     $a1, 0x2C($sp)
/* 1738 */ lw     $t3, 0x0($t3)
/* 173C */ lw     $a0, 0x30($sp)
/* 1740 */ addiu  $a2, $zero, 0x3
/* 1744 */ lw     $t4, 0x0($t3)
/* 1748 */ lw     $t9, 0x14($t4)  # gDLL_objfsa[4]
/* 174C */ jalr   $t9
/* 1750 */ nop
/* 1754 */ b      .L1844
/* 1758 */ lw     $gp, 0x18($sp)
.L175C:
/* 175C */ lh     $t7, 0xB4($t5)
/* 1760 */ addiu  $at, $zero, -0x1
/* 1764 */ bnel   $t7, $at, .L183C
/* 1768 */ sb     $zero, 0x62($s0)
/* 176C */ lb     $t8, 0x62($s0)
/* 1770 */ bnez   $t8, .L17AC
/* 1774 */ nop
/* 1778 */ lw     $t6, GOT_gDLL_objfsa($gp)
/* 177C */ sw     $t0, 0x28($sp)
/* 1780 */ or     $a0, $t5, $zero
/* 1784 */ lw     $t6, 0x0($t6)
/* 1788 */ lw     $a1, 0x2C($sp)
/* 178C */ addiu  $a2, $zero, 0x8
/* 1790 */ lw     $t1, 0x0($t6)
/* 1794 */ lw     $t9, 0x14($t1)  # gDLL_objfsa[4]
/* 1798 */ jalr   $t9
/* 179C */ nop
/* 17A0 */ lw     $t0, 0x28($sp)
/* 17A4 */ lw     $gp, 0x18($sp)
/* 17A8 */ sb     $zero, 0x905($t0)
.L17AC:
/* 17AC */ lw     $t9, GOT_bitTableGet($gp)
/* 17B0 */ addiu  $a0, $zero, 0x3D8
/* 17B4 */ sw     $t0, 0x28($sp)
/* 17B8 */ jalr   $t9
/* 17BC */ nop
/* 17C0 */ lw     $gp, 0x18($sp)
/* 17C4 */ beqz   $v0, .L17FC
/* 17C8 */ lw     $t0, 0x28($sp)
/* 17CC */ addiu  $t2, $zero, 0x5
/* 17D0 */ sb     $t2, 0x905($t0)
/* 17D4 */ lw     $t9, GOT_bitTableSet($gp)
/* 17D8 */ sw     $t0, 0x28($sp)
/* 17DC */ addiu  $a0, $zero, 0x3D8
/* 17E0 */ jalr   $t9
/* 17E4 */ or     $a1, $zero, $zero
/* 17E8 */ lw     $t0, 0x28($sp)
/* 17EC */ lw     $gp, 0x18($sp)
/* 17F0 */ lbu    $t3, 0x906($t0)
/* 17F4 */ andi   $t4, $t3, 0xFFEF
/* 17F8 */ sb     $t4, 0x906($t0)
.L17FC:
/* 17FC */ lbu    $t7, 0x905($t0)
/* 1800 */ addiu  $at, $zero, 0x5
/* 1804 */ lw     $a0, 0x30($sp)
/* 1808 */ bne    $t7, $at, .L1830
/* 180C */ nop
/* 1810 */ lw     $t9, GOT_text($gp)
/* 1814 */ lw     $a1, 0x34($sp)
/* 1818 */ or     $a2, $s0, $zero
/* 181C */ addiu  $t9, $t9, %lo(DIMSnowHorn1_walkToSeqStart)
/* 1820 */ jalr   $t9
/* 1824 */ lb     $a3, 0x3F($sp)
/* 1828 */ b      .L1844
/* 182C */ lw     $gp, 0x18($sp)
.L1830:
/* 1830 */ b      .L1844
/* 1834 */ sb     $zero, 0x62($s0)
/* 1838 */ sb     $zero, 0x62($s0)
.L183C:
/* 183C */ lw     $t8, 0x2C($sp)
/* 1840 */ sb     $v0, 0x272($t8)
.L1844:
/* 1844 */ lb     $v0, 0x62($s0)
.L1848:
/* 1848 */ lw     $ra, 0x1C($sp)
/* 184C */ sltu   $t5, $zero, $v0
/* 1850 */ or     $v0, $t5, $zero
/* 1854 */ lw     $s0, 0x14($sp)
/* 1858 */ jr     $ra
/* 185C */ addiu  $sp, $sp, 0x30

# steers the animal to the start place of the sequence before it plays
glabel DIMSnowHorn1_walkToSeqStart
/* 1860 */ lui    $gp, 0x0
/* 1864 */ ori    $gp, $gp, 0x0
/* 1868 */ nop
/* 186C */ addiu  $sp, $sp, -0x58
/* 1870 */ sw     $s1, 0x24($sp)
/* 1874 */ or     $s1, $a0, $zero
/* 1878 */ sw     $ra, 0x2C($sp)
/* 187C */ sw     $gp, 0x28($sp)
/* 1880 */ sw     $s0, 0x20($sp)
/* 1884 */ sw     $a3, 0x64($sp)
/* 1888 */ sw     $zero, 0x50($sp)
/* 188C */ lw     $s0, 0xB8($s1)
/* 1890 */ addiu  $v0, $zero, 0x1
/* 1894 */ sw     $s0, 0x30($sp)
/* 1898 */ lb     $v1, 0x62($a2)
/* 189C */ beqz   $v1, .L1C28
/* 18A0 */ nop
/* 18A4 */ beql   $v0, $v1, .L18E0
/* 18A8 */ sw     $v0, 0x50($sp)
/* 18AC */ lwc1   $f4, 0xC($s1)
/* 18B0 */ lw     $at, GOT_ro($gp)
/* 18B4 */ swc1   $f4, 0x4C($a2)
/* 18B8 */ lwc1   $f6, 0x10($s1)
/* 18BC */ swc1   $f6, 0x50($a2)
/* 18C0 */ lwc1   $f8, 0x14($s1)
/* 18C4 */ swc1   $f8, 0x54($a2)
/* 18C8 */ lwc1   $f10, %lo(ro_24)($at)
/* 18CC */ lw     $at, GOT_data($gp)
/* 18D0 */ swc1   $f10, %lo(data_6C)($at)
/* 18D4 */ lw     $at, GOT_data($gp)
/* 18D8 */ sb     $zero, %lo(data_70)($at)
/* 18DC */ sw     $v0, 0x50($sp)
.L18E0:
/* 18E0 */ sb     $v0, 0x25B($s0)
/* 18E4 */ sh     $zero, 0x7A($a2)
/* 18E8 */ sb     $v0, 0x62($a2)
/* 18EC */ lwc1   $f4, 0xC($s1)
/* 18F0 */ lwc1   $f18, 0x4C($a2)
/* 18F4 */ lwc1   $f8, 0x14($s1)
/* 18F8 */ lwc1   $f6, 0x54($a2)
/* 18FC */ sub.s  $f0, $f18, $f4
/* 1900 */ lw     $t9, GOT_sqrtf($gp)
/* 1904 */ sw     $a2, 0x60($sp)
/* 1908 */ sub.s  $f2, $f6, $f8
/* 190C */ mul.s  $f10, $f0, $f0
/* 1910 */ sw     $a1, 0x5C($sp)
/* 1914 */ mul.s  $f18, $f2, $f2
/* 1918 */ jalr   $t9
/* 191C */ add.s  $f12, $f10, $f18
/* 1920 */ lw     $gp, 0x28($sp)
/* 1924 */ lw     $a1, 0x5C($sp)
/* 1928 */ lw     $a2, 0x60($sp)
/* 192C */ lw     $at, GOT_data($gp)
/* 1930 */ swc1   $f0, 0x3C($sp)
/* 1934 */ lwc1   $f4, %lo(data_6C)($at)
/* 1938 */ c.le.s $f0, $f4
/* 193C */ nop
/* 1940 */ bc1fl  .L1960
/* 1944 */ lwc1   $f6, 0xC($a1)
/* 1948 */ lw     $t6, GOT_data($gp)
/* 194C */ lw     $at, GOT_data($gp)
/* 1950 */ lb     $t6, %lo(data_70)($t6)
/* 1954 */ addiu  $t7, $t6, 0x1
/* 1958 */ sb     $t7, %lo(data_70)($at)
/* 195C */ lwc1   $f6, 0xC($a1)
.L1960:
/* 1960 */ lwc1   $f8, 0x4C($a2)
/* 1964 */ lwc1   $f10, 0x14($a1)
/* 1968 */ lwc1   $f18, 0x54($a2)
/* 196C */ sub.s  $f2, $f6, $f8
/* 1970 */ lw     $t9, GOT_sqrtf($gp)
/* 1974 */ sw     $a2, 0x60($sp)
/* 1978 */ sub.s  $f14, $f10, $f18
/* 197C */ mul.s  $f4, $f2, $f2
/* 1980 */ swc1   $f2, 0x44($sp)
/* 1984 */ sw     $a1, 0x5C($sp)
/* 1988 */ mul.s  $f6, $f14, $f14
/* 198C */ swc1   $f14, 0x40($sp)
/* 1990 */ jalr   $t9
/* 1994 */ add.s  $f12, $f4, $f6
/* 1998 */ lwc1   $f16, 0x3C($sp)
/* 199C */ lw     $gp, 0x28($sp)
/* 19A0 */ lw     $a1, 0x5C($sp)
/* 19A4 */ c.le.s $f0, $f16
/* 19A8 */ lw     $a2, 0x60($sp)
/* 19AC */ lwc1   $f2, 0x44($sp)
/* 19B0 */ lwc1   $f14, 0x40($sp)
/* 19B4 */ bc1f   .L1B60
/* 19B8 */ mov.s  $f12, $f0
/* 19BC */ lw     $t8, 0x30($sp)
/* 19C0 */ ori    $at, $zero, 0x8001
/* 19C4 */ sh     $zero, 0x8FE($t8)
/* 19C8 */ lh     $v1, 0x0($a1)
/* 19CC */ lh     $t9, 0x0($s1)
/* 19D0 */ andi   $t0, $v1, 0xFFFF
/* 19D4 */ subu   $v0, $t9, $t0
/* 19D8 */ slt    $at, $v0, $at
/* 19DC */ bnez   $at, .L19EC
/* 19E0 */ lui    $at, 0xFFFF
/* 19E4 */ ori    $at, $at, 0x1
/* 19E8 */ addu   $v0, $v0, $at
.L19EC:
/* 19EC */ slti   $at, $v0, -0x8000
/* 19F0 */ beqz   $at, .L19FC
/* 19F4 */ ori    $at, $zero, 0xFFFF
/* 19F8 */ addu   $v0, $v0, $at
.L19FC:
/* 19FC */ slti   $at, $v0, 0x4001
/* 1A00 */ bnel   $at, $zero, .L1A10
/* 1A04 */ slti   $at, $v0, -0x4000
/* 1A08 */ addiu  $v0, $zero, 0x4000
/* 1A0C */ slti   $at, $v0, -0x4000
.L1A10:
/* 1A10 */ beql   $at, $zero, .L1A20
/* 1A14 */ slti   $at, $v0, 0x100
/* 1A18 */ addiu  $v0, $zero, -0x4000
/* 1A1C */ slti   $at, $v0, 0x100
.L1A20:
/* 1A20 */ beqz   $at, .L1A54
/* 1A24 */ slti   $at, $v0, -0xFF
/* 1A28 */ bnel   $at, $zero, .L1A58
/* 1A2C */ lh     $t4, 0x26C($s0)
/* 1A30 */ sh     $v1, 0x0($s1)
/* 1A34 */ lh     $t2, 0x64($a2)
/* 1A38 */ lh     $t1, 0x7C($a2)
/* 1A3C */ sb     $zero, 0x62($a2)
/* 1A40 */ addiu  $t3, $t2, -0x1
/* 1A44 */ sh     $t3, 0x66($a2)
/* 1A48 */ sh     $t1, 0x7A($a2)
/* 1A4C */ b      .L1C1C
/* 1A50 */ sw     $zero, 0x50($sp)
.L1A54:
/* 1A54 */ lh     $t4, 0x26C($s0)
.L1A58:
/* 1A58 */ addiu  $at, $zero, 0xB
/* 1A5C */ addiu  $t6, $zero, 0x8
/* 1A60 */ bne    $t4, $at, .L1A80
/* 1A64 */ nop
/* 1A68 */ sh     $t6, 0x26E($s0)
/* 1A6C */ lh     $t7, 0x26E($s0)
/* 1A70 */ addiu  $t5, $zero, 0x1
/* 1A74 */ sb     $t5, 0x272($s0)
/* 1A78 */ sh     $t7, 0x26C($s0)
/* 1A7C */ lh     $v1, 0x0($a1)
.L1A80:
/* 1A80 */ lw     $t9, GOT_mathSinF($gp)
/* 1A84 */ negu   $a0, $v1
/* 1A88 */ sll    $t8, $a0, 16
/* 1A8C */ sra    $a0, $t8, 16
/* 1A90 */ jalr   $t9
/* 1A94 */ sw     $a1, 0x5C($sp)
/* 1A98 */ lui    $at, 0x4270
/* 1A9C */ mtc1   $at, $f10
/* 1AA0 */ neg.s  $f8, $f0
/* 1AA4 */ lw     $a1, 0x5C($sp)
/* 1AA8 */ mul.s  $f18, $f8, $f10
/* 1AAC */ lw     $gp, 0x28($sp)
/* 1AB0 */ swc1   $f18, 0x288($s0)
/* 1AB4 */ lh     $a0, 0x0($a1)
/* 1AB8 */ lw     $t9, GOT_mathCosF($gp)
/* 1ABC */ negu   $a0, $a0
/* 1AC0 */ sll    $t0, $a0, 16
/* 1AC4 */ jalr   $t9
/* 1AC8 */ sra    $a0, $t0, 16
/* 1ACC */ lui    $at, 0x4270
/* 1AD0 */ mtc1   $at, $f6
/* 1AD4 */ neg.s  $f4, $f0
/* 1AD8 */ lw     $gp, 0x28($sp)
/* 1ADC */ mul.s  $f8, $f4, $f6
/* 1AE0 */ lw     $a0, 0x5C($sp)
/* 1AE4 */ lw     $t2, GOT_gDLL_objfsa($gp)
/* 1AE8 */ swc1   $f8, 0x284($s0)
/* 1AEC */ lw     $t2, 0x0($t2)
/* 1AF0 */ lw     $t3, 0x0($t2)
/* 1AF4 */ lw     $t9, 0x10($t3)  # gDLL_objfsa[3]
/* 1AF8 */ jalr   $t9
/* 1AFC */ nop
/* 1B00 */ lw     $gp, 0x28($sp)
/* 1B04 */ sw     $zero, 0x30C($s0)
/* 1B08 */ sw     $zero, 0x310($s0)
/* 1B0C */ lw     $t6, GOT_gDLL_objfsa($gp)
/* 1B10 */ lw     $t4, GOT_bss($gp)
/* 1B14 */ lw     $t5, GOT_bss($gp)
/* 1B18 */ sh     $zero, 0x324($s0)
/* 1B1C */ lw     $t6, 0x0($t6)
/* 1B20 */ lw     $at, GOT_D_8008C958($gp)
/* 1B24 */ addiu  $t4, $t4, %lo(bss_0)
/* 1B28 */ addiu  $t5, $t5, %lo(bss_34)
/* 1B2C */ sw     $t5, 0x14($sp)
/* 1B30 */ sw     $t4, 0x10($sp)
/* 1B34 */ lw     $t7, 0x0($t6)
/* 1B38 */ lwc1   $f0, 0x0($at)
/* 1B3C */ or     $a0, $s1, $zero
/* 1B40 */ lw     $t9, 0x8($t7)  # gDLL_objfsa[1]
/* 1B44 */ mfc1   $a2, $f0
/* 1B48 */ mfc1   $a3, $f0
/* 1B4C */ jalr   $t9
/* 1B50 */ or     $a1, $s0, $zero
/* 1B54 */ lw     $gp, 0x28($sp)
/* 1B58 */ b      .L1C1C
/* 1B5C */ lwc1   $f16, 0x3C($sp)
.L1B60:
/* 1B60 */ div.s  $f2, $f2, $f12
/* 1B64 */ lui    $at, 0x4248
/* 1B68 */ mtc1   $at, $f0
/* 1B6C */ lw     $t8, GOT_gDLL_objfsa($gp)
/* 1B70 */ or     $a0, $a1, $zero
/* 1B74 */ div.s  $f14, $f14, $f12
/* 1B78 */ neg.s  $f10, $f2
/* 1B7C */ mul.s  $f18, $f10, $f0
/* 1B80 */ swc1   $f18, 0x288($s0)
/* 1B84 */ mul.s  $f4, $f14, $f0
/* 1B88 */ swc1   $f4, 0x284($s0)
/* 1B8C */ mul.s  $f8, $f16, $f2
/* 1B90 */ lwc1   $f6, 0x4C($a2)
/* 1B94 */ mul.s  $f4, $f16, $f14
/* 1B98 */ add.s  $f10, $f6, $f8
/* 1B9C */ swc1   $f10, 0xC($s1)
/* 1BA0 */ lwc1   $f18, 0x54($a2)
/* 1BA4 */ add.s  $f6, $f18, $f4
/* 1BA8 */ swc1   $f6, 0x14($s1)
/* 1BAC */ lw     $t8, 0x0($t8)
/* 1BB0 */ lw     $t0, 0x0($t8)
/* 1BB4 */ lw     $t9, 0x10($t0)  # gDLL_objfsa[3]
/* 1BB8 */ jalr   $t9
/* 1BBC */ nop
/* 1BC0 */ lw     $gp, 0x28($sp)
/* 1BC4 */ sw     $zero, 0x30C($s0)
/* 1BC8 */ sw     $zero, 0x310($s0)
/* 1BCC */ lw     $t3, GOT_gDLL_objfsa($gp)
/* 1BD0 */ lw     $t1, GOT_bss($gp)
/* 1BD4 */ lw     $t2, GOT_bss($gp)
/* 1BD8 */ sh     $zero, 0x324($s0)
/* 1BDC */ lw     $t3, 0x0($t3)
/* 1BE0 */ lw     $at, GOT_D_8008C958($gp)
/* 1BE4 */ addiu  $t1, $t1, %lo(bss_0)
/* 1BE8 */ addiu  $t2, $t2, %lo(bss_34)
/* 1BEC */ sw     $t2, 0x14($sp)
/* 1BF0 */ sw     $t1, 0x10($sp)
/* 1BF4 */ lw     $t4, 0x0($t3)
/* 1BF8 */ lwc1   $f0, 0x0($at)
/* 1BFC */ or     $a0, $s1, $zero
/* 1C00 */ lw     $t9, 0x8($t4)  # gDLL_objfsa[1]
/* 1C04 */ mfc1   $a2, $f0
/* 1C08 */ mfc1   $a3, $f0
/* 1C0C */ jalr   $t9
/* 1C10 */ or     $a1, $s0, $zero
/* 1C14 */ lw     $gp, 0x28($sp)
/* 1C18 */ lwc1   $f16, 0x3C($sp)
.L1C1C:
/* 1C1C */ lw     $at, GOT_data($gp)
/* 1C20 */ b      .L1C60
/* 1C24 */ swc1   $f16, %lo(data_6C)($at)
.L1C28:
/* 1C28 */ lw     $t5, GOT_gDLL_objcollide($gp)
/* 1C2C */ sb     $zero, 0x25B($s0)
/* 1C30 */ sw     $a2, 0x60($sp)
/* 1C34 */ lw     $t5, 0x0($t5)
/* 1C38 */ or     $a0, $s1, $zero
/* 1C3C */ addiu  $a1, $s0, 0x4
/* 1C40 */ lw     $t6, 0x0($t5)
/* 1C44 */ lw     $t9, 0x20($t6)  # gDLL_objcollide[7]
/* 1C48 */ jalr   $t9
/* 1C4C */ nop
/* 1C50 */ lw     $a2, 0x60($sp)
/* 1C54 */ lw     $gp, 0x28($sp)
/* 1C58 */ lh     $t7, 0x7C($a2)
/* 1C5C */ sh     $t7, 0x7A($a2)
.L1C60:
/* 1C60 */ lw     $v0, 0x50($sp)
/* 1C64 */ lw     $ra, 0x2C($sp)
/* 1C68 */ lw     $s0, 0x20($sp)
/* 1C6C */ lw     $s1, 0x24($sp)
/* 1C70 */ jr     $ra
/* 1C74 */ addiu  $sp, $sp, 0x58

# looks at the player when nearer than 300 and not ridden
glabel DIMSnowHorn1_updateLookTarget
/* 1C78 */ lui    $gp, 0x0
/* 1C7C */ ori    $gp, $gp, 0x0
/* 1C80 */ nop
/* 1C84 */ addiu  $sp, $sp, -0x28
/* 1C88 */ sw     $ra, 0x1C($sp)
/* 1C8C */ sw     $gp, 0x18($sp)
/* 1C90 */ sw     $a0, 0x28($sp)
/* 1C94 */ lw     $t6, 0x28($sp)
/* 1C98 */ lw     $t9, GOT_objGetPlayer($gp)
/* 1C9C */ lw     $a2, 0xB8($t6)
/* 1CA0 */ jalr   $t9
/* 1CA4 */ sw     $a2, 0x24($sp)
/* 1CA8 */ lw     $gp, 0x18($sp)
/* 1CAC */ beqz   $v0, .L1D20
/* 1CB0 */ lw     $a2, 0x24($sp)
/* 1CB4 */ lw     $t9, GOT_vec3fDistance($gp)
/* 1CB8 */ lw     $a1, 0x28($sp)
/* 1CBC */ addiu  $a0, $v0, 0x18
/* 1CC0 */ sw     $v0, 0x20($sp)
/* 1CC4 */ sw     $a2, 0x24($sp)
/* 1CC8 */ jalr   $t9
/* 1CCC */ addiu  $a1, $a1, 0x18
/* 1CD0 */ lui    $at, 0x4396
/* 1CD4 */ mtc1   $at, $f4
/* 1CD8 */ lw     $gp, 0x18($sp)
/* 1CDC */ lw     $v1, 0x20($sp)
/* 1CE0 */ c.lt.s $f0, $f4
/* 1CE4 */ lw     $a2, 0x24($sp)
/* 1CE8 */ bc1fl  .L1D24
/* 1CEC */ sb     $zero, 0x804($a2)
/* 1CF0 */ lbu    $t7, 0x902($a2)
/* 1CF4 */ addiu  $t8, $zero, 0x1
/* 1CF8 */ bnel   $t7, $zero, .L1D24
/* 1CFC */ sb     $zero, 0x804($a2)
/* 1D00 */ sb     $t8, 0x804($a2)
/* 1D04 */ lwc1   $f6, 0xC($v1)
/* 1D08 */ swc1   $f6, 0x808($a2)
/* 1D0C */ lwc1   $f8, 0x10($v1)
/* 1D10 */ swc1   $f8, 0x80C($a2)
/* 1D14 */ lwc1   $f10, 0x14($v1)
/* 1D18 */ b      .L1D24
/* 1D1C */ swc1   $f10, 0x810($a2)
.L1D20:
/* 1D20 */ sb     $zero, 0x804($a2)
.L1D24:
/* 1D24 */ lw     $ra, 0x1C($sp)
/* 1D28 */ addiu  $sp, $sp, 0x28
/* 1D2C */ jr     $ra
/* 1D30 */ nop

# same code as Sabre_stopMoving: sets all speeds to 0
glabel DIMSnowHorn1_stopMoving
/* 1D34 */ lui    $gp, 0x0
/* 1D38 */ ori    $gp, $gp, 0x0
/* 1D3C */ nop
/* 1D40 */ mtc1   $zero, $f0
/* 1D44 */ nop
/* 1D48 */ swc1   $f0, 0x28C($a1)
/* 1D4C */ swc1   $f0, 0x27C($a1)
/* 1D50 */ swc1   $f0, 0x278($a1)
/* 1D54 */ swc1   $f0, 0x24($a0)
/* 1D58 */ swc1   $f0, 0x28($a0)
/* 1D5C */ swc1   $f0, 0x2C($a0)
/* 1D60 */ jr     $ra
/* 1D64 */ nop

# state 0: chooses the first state from the variant and saved game bits
glabel DIMSnowHorn1_stateStart
/* 1D68 */ lui    $gp, 0x0
/* 1D6C */ ori    $gp, $gp, 0x0
/* 1D70 */ nop
/* 1D74 */ addiu  $sp, $sp, -0x28
/* 1D78 */ sw     $ra, 0x1C($sp)
/* 1D7C */ sw     $gp, 0x18($sp)
/* 1D80 */ sw     $a1, 0x2C($sp)
/* 1D84 */ sw     $a2, 0x30($sp)
/* 1D88 */ lw     $v1, 0xB8($a0)
/* 1D8C */ addiu  $at, $zero, 0x1
/* 1D90 */ lbu    $v0, 0x904($v1)
/* 1D94 */ beqz   $v0, .L1DBC
/* 1D98 */ nop
/* 1D9C */ beq    $v0, $at, .L1DF0
/* 1DA0 */ addiu  $at, $zero, 0x2
/* 1DA4 */ beq    $v0, $at, .L1E58
/* 1DA8 */ addiu  $at, $zero, 0x3
/* 1DAC */ beq    $v0, $at, .L1E98
/* 1DB0 */ nop
/* 1DB4 */ b      .L1EA0
/* 1DB8 */ addiu  $v0, $zero, 0x9
.L1DBC:
/* 1DBC */ lw     $t9, GOT_bitTableGet($gp)
/* 1DC0 */ addiu  $a0, $zero, 0xF3
/* 1DC4 */ sw     $v1, 0x24($sp)
/* 1DC8 */ jalr   $t9
/* 1DCC */ nop
/* 1DD0 */ lw     $gp, 0x18($sp)
/* 1DD4 */ beqz   $v0, .L1DE8
/* 1DD8 */ lw     $v1, 0x24($sp)
/* 1DDC */ lbu    $t6, 0x906($v1)
/* 1DE0 */ ori    $t7, $t6, 0x20
/* 1DE4 */ sb     $t7, 0x906($v1)
.L1DE8:
/* 1DE8 */ b      .L1EA0
/* 1DEC */ addiu  $v0, $zero, 0x2
.L1DF0:
/* 1DF0 */ lw     $t9, GOT_bitTableGet($gp)
/* 1DF4 */ addiu  $a0, $zero, 0x16F
/* 1DF8 */ jalr   $t9
/* 1DFC */ nop
/* 1E00 */ beqz   $v0, .L1E10
/* 1E04 */ lw     $gp, 0x18($sp)
/* 1E08 */ b      .L1EA0
/* 1E0C */ addiu  $v0, $zero, 0x9
.L1E10:
/* 1E10 */ lw     $t9, GOT_bitTableGet($gp)
/* 1E14 */ addiu  $a0, $zero, 0x28
/* 1E18 */ jalr   $t9
/* 1E1C */ nop
/* 1E20 */ beqz   $v0, .L1E30
/* 1E24 */ lw     $gp, 0x18($sp)
/* 1E28 */ b      .L1EA0
/* 1E2C */ addiu  $v0, $zero, 0x8
.L1E30:
/* 1E30 */ lw     $t9, GOT_bitTableGet($gp)
/* 1E34 */ addiu  $a0, $zero, 0x27
/* 1E38 */ jalr   $t9
/* 1E3C */ nop
/* 1E40 */ beqz   $v0, .L1E50
/* 1E44 */ lw     $gp, 0x18($sp)
/* 1E48 */ b      .L1EA0
/* 1E4C */ addiu  $v0, $zero, 0x7
.L1E50:
/* 1E50 */ b      .L1EA0
/* 1E54 */ addiu  $v0, $zero, 0x6
.L1E58:
/* 1E58 */ lw     $t9, GOT_bitTableGet($gp)
/* 1E5C */ addiu  $a0, $zero, 0x1EE
/* 1E60 */ sw     $v1, 0x24($sp)
/* 1E64 */ jalr   $t9
/* 1E68 */ nop
/* 1E6C */ lw     $gp, 0x18($sp)
/* 1E70 */ beqz   $v0, .L1E88
/* 1E74 */ lw     $v1, 0x24($sp)
/* 1E78 */ addiu  $t8, $zero, 0x8
/* 1E7C */ sb     $t8, 0x905($v1)
/* 1E80 */ b      .L1EA0
/* 1E84 */ addiu  $v0, $zero, 0x4
.L1E88:
/* 1E88 */ addiu  $t9, $zero, 0x6
/* 1E8C */ sb     $t9, 0x905($v1)
/* 1E90 */ b      .L1EA0
/* 1E94 */ addiu  $v0, $zero, 0x4
.L1E98:
/* 1E98 */ b      .L1EA0
/* 1E9C */ addiu  $v0, $zero, 0x9
.L1EA0:
/* 1EA0 */ lw     $ra, 0x1C($sp)
/* 1EA4 */ addiu  $sp, $sp, 0x28
/* 1EA8 */ jr     $ra
/* 1EAC */ nop

# state 1: stands 1200-2400 ticks; A plays sequence 5
glabel DIMSnowHorn1_stateStandTalk
/* 1EB0 */ lui    $gp, 0x0
/* 1EB4 */ ori    $gp, $gp, 0x0
/* 1EB8 */ nop
/* 1EBC */ addiu  $sp, $sp, -0x28
/* 1EC0 */ sw     $s0, 0x14($sp)
/* 1EC4 */ or     $s0, $a0, $zero
/* 1EC8 */ sw     $ra, 0x1C($sp)
/* 1ECC */ sw     $gp, 0x18($sp)
/* 1ED0 */ sw     $a2, 0x30($sp)
/* 1ED4 */ lw     $t9, GOT_text($gp)
/* 1ED8 */ lw     $v1, 0xB8($s0)
/* 1EDC */ sw     $a1, 0x2C($sp)
/* 1EE0 */ addiu  $t9, $t9, %lo(DIMSnowHorn1_stopMoving)
/* 1EE4 */ or     $a0, $s0, $zero
/* 1EE8 */ jalr   $t9
/* 1EEC */ sw     $v1, 0x24($sp)
/* 1EF0 */ lw     $a1, 0x2C($sp)
/* 1EF4 */ lui    $at, 0x20
/* 1EF8 */ lw     $gp, 0x18($sp)
/* 1EFC */ lw     $t6, 0x0($a1)
/* 1F00 */ lb     $t8, 0x272($a1)
/* 1F04 */ lw     $v1, 0x24($sp)
/* 1F08 */ or     $t7, $t6, $at
/* 1F0C */ beqz   $t8, .L1F7C
/* 1F10 */ sw     $t7, 0x0($a1)
/* 1F14 */ lw     $at, GOT_ro($gp)
/* 1F18 */ lw     $t9, GOT_data($gp)
/* 1F1C */ or     $a0, $s0, $zero
/* 1F20 */ lwc1   $f4, %lo(ro_28)($at)
/* 1F24 */ swc1   $f4, 0x298($a1)
/* 1F28 */ lh     $t9, %lo(data_80)($t9)
/* 1F2C */ sw     $t9, 0x20($sp)
/* 1F30 */ lh     $t0, 0xA0($s0)
/* 1F34 */ or     $a1, $t9, $zero
/* 1F38 */ beq    $t0, $t9, .L1F5C
/* 1F3C */ nop
/* 1F40 */ lw     $t9, GOT_objSetAnim($gp)
/* 1F44 */ addiu  $a2, $zero, 0x0
/* 1F48 */ or     $a3, $zero, $zero
/* 1F4C */ jalr   $t9
/* 1F50 */ sw     $v1, 0x24($sp)
/* 1F54 */ lw     $gp, 0x18($sp)
/* 1F58 */ lw     $v1, 0x24($sp)
.L1F5C:
/* 1F5C */ lw     $t9, GOT_mathRnd($gp)
/* 1F60 */ addiu  $a0, $zero, 0x4B0
/* 1F64 */ addiu  $a1, $zero, 0x960
/* 1F68 */ jalr   $t9
/* 1F6C */ sw     $v1, 0x24($sp)
/* 1F70 */ lw     $v1, 0x24($sp)
/* 1F74 */ lw     $gp, 0x18($sp)
/* 1F78 */ sh     $v0, 0x8FC($v1)
.L1F7C:
/* 1F7C */ lwc1   $f6, 0x30($sp)
/* 1F80 */ lh     $t1, 0x8FC($v1)
/* 1F84 */ trunc.w.s $f8, $f6
/* 1F88 */ mfc1   $t3, $f8
/* 1F8C */ nop
/* 1F90 */ subu   $t4, $t1, $t3
/* 1F94 */ sh     $t4, 0x8FC($v1)
/* 1F98 */ lh     $t5, 0x8FC($v1)
/* 1F9C */ bgtzl  $t5, .L1FB0
/* 1FA0 */ lbu    $t6, 0x906($v1)
/* 1FA4 */ b      .L2010
/* 1FA8 */ addiu  $v0, $zero, -0x2
/* 1FAC */ lbu    $t6, 0x906($v1)
.L1FB0:
/* 1FB0 */ andi   $t7, $t6, 0x20
/* 1FB4 */ bnel   $t7, $zero, .L2010
/* 1FB8 */ or     $v0, $zero, $zero
/* 1FBC */ lbu    $t8, 0xAF($s0)
/* 1FC0 */ andi   $t0, $t8, 0x1
/* 1FC4 */ beql   $t0, $zero, .L2010
/* 1FC8 */ or     $v0, $zero, $zero
/* 1FCC */ lw     $t9, GOT_gDLL_animseq($gp)
/* 1FD0 */ addiu  $a0, $zero, 0x5
/* 1FD4 */ or     $a1, $s0, $zero
/* 1FD8 */ lw     $t9, 0x0($t9)
/* 1FDC */ addiu  $a2, $zero, -0x1
/* 1FE0 */ lw     $t2, 0x0($t9)
/* 1FE4 */ lw     $t9, 0x48($t2)  # gDLL_animseq[17]
/* 1FE8 */ jalr   $t9
/* 1FEC */ nop
/* 1FF0 */ lw     $gp, 0x18($sp)
/* 1FF4 */ or     $a0, $zero, $zero
/* 1FF8 */ ori    $a1, $zero, 0x8000
/* 1FFC */ lw     $t9, GOT_joyMaskButtons($gp)
/* 2000 */ jalr   $t9
/* 2004 */ nop
/* 2008 */ lw     $gp, 0x18($sp)
/* 200C */ or     $v0, $zero, $zero
.L2010:
/* 2010 */ lw     $ra, 0x1C($sp)
/* 2014 */ lw     $s0, 0x14($sp)
/* 2018 */ addiu  $sp, $sp, 0x28
/* 201C */ jr     $ra
/* 2020 */ nop

# state 2: one of two idle animations, then back to state 1; A plays sequence 5
glabel DIMSnowHorn1_stateFidgetTalk
/* 2024 */ lui    $gp, 0x0
/* 2028 */ ori    $gp, $gp, 0x0
/* 202C */ nop
/* 2030 */ addiu  $sp, $sp, -0x30
/* 2034 */ sw     $s1, 0x1C($sp)
/* 2038 */ sw     $s0, 0x18($sp)
/* 203C */ or     $s0, $a1, $zero
/* 2040 */ or     $s1, $a0, $zero
/* 2044 */ sw     $ra, 0x24($sp)
/* 2048 */ sw     $gp, 0x20($sp)
/* 204C */ sw     $a2, 0x38($sp)
/* 2050 */ lw     $t9, GOT_text($gp)
/* 2054 */ lw     $t6, 0xB8($s1)
/* 2058 */ or     $a0, $s1, $zero
/* 205C */ addiu  $t9, $t9, %lo(DIMSnowHorn1_stopMoving)
/* 2060 */ or     $a1, $s0, $zero
/* 2064 */ jalr   $t9
/* 2068 */ sw     $t6, 0x28($sp)
/* 206C */ lw     $t7, 0x0($s0)
/* 2070 */ lb     $t9, 0x272($s0)
/* 2074 */ lui    $at, 0x20
/* 2078 */ lw     $gp, 0x20($sp)
/* 207C */ or     $t8, $t7, $at
/* 2080 */ beqz   $t9, .L20E4
/* 2084 */ sw     $t8, 0x0($s0)
/* 2088 */ lw     $t9, GOT_mathRnd($gp)
/* 208C */ or     $a0, $zero, $zero
/* 2090 */ addiu  $a1, $zero, 0x1
/* 2094 */ jalr   $t9
/* 2098 */ nop
/* 209C */ lw     $gp, 0x20($sp)
/* 20A0 */ sll    $t0, $v0, 2
/* 20A4 */ sll    $t3, $v0, 1
/* 20A8 */ lw     $t1, GOT_data($gp)
/* 20AC */ lw     $t4, GOT_data($gp)
/* 20B0 */ or     $a0, $s1, $zero
/* 20B4 */ addiu  $t1, $t1, %lo(data_78)
/* 20B8 */ addu   $t2, $t0, $t1
/* 20BC */ lwc1   $f4, 0x0($t2)
/* 20C0 */ addiu  $t4, $t4, %lo(data_74)
/* 20C4 */ addu   $t5, $t3, $t4
/* 20C8 */ swc1   $f4, 0x298($s0)
/* 20CC */ lw     $t9, GOT_objSetAnim($gp)
/* 20D0 */ lh     $a1, 0x0($t5)
/* 20D4 */ addiu  $a2, $zero, 0x0
/* 20D8 */ jalr   $t9
/* 20DC */ or     $a3, $zero, $zero
/* 20E0 */ lw     $gp, 0x20($sp)
.L20E4:
/* 20E4 */ lb     $t6, 0x33A($s0)
/* 20E8 */ lw     $t7, 0x28($sp)
/* 20EC */ beql   $t6, $zero, .L2100
/* 20F0 */ lbu    $t8, 0x906($t7)
/* 20F4 */ b      .L2160
/* 20F8 */ addiu  $v0, $zero, -0x1
/* 20FC */ lbu    $t8, 0x906($t7)
.L2100:
/* 2100 */ andi   $t9, $t8, 0x20
/* 2104 */ bnel   $t9, $zero, .L2160
/* 2108 */ or     $v0, $zero, $zero
/* 210C */ lbu    $t0, 0xAF($s1)
/* 2110 */ andi   $t1, $t0, 0x1
/* 2114 */ beql   $t1, $zero, .L2160
/* 2118 */ or     $v0, $zero, $zero
/* 211C */ lw     $t2, GOT_gDLL_animseq($gp)
/* 2120 */ addiu  $a0, $zero, 0x5
/* 2124 */ or     $a1, $s1, $zero
/* 2128 */ lw     $t2, 0x0($t2)
/* 212C */ addiu  $a2, $zero, -0x1
/* 2130 */ lw     $t3, 0x0($t2)
/* 2134 */ lw     $t9, 0x48($t3)  # gDLL_animseq[17]
/* 2138 */ jalr   $t9
/* 213C */ nop
/* 2140 */ lw     $gp, 0x20($sp)
/* 2144 */ or     $a0, $zero, $zero
/* 2148 */ ori    $a1, $zero, 0x8000
/* 214C */ lw     $t9, GOT_joyMaskButtons($gp)
/* 2150 */ jalr   $t9
/* 2154 */ nop
/* 2158 */ lw     $gp, 0x20($sp)
/* 215C */ or     $v0, $zero, $zero
.L2160:
/* 2160 */ lw     $ra, 0x24($sp)
/* 2164 */ lw     $s0, 0x18($sp)
/* 2168 */ lw     $s1, 0x1C($sp)
/* 216C */ jr     $ra
/* 2170 */ addiu  $sp, $sp, 0x30

# state 3: as state 1, A plays sequence 6, then 7, or 8 with bit 0x1EE
glabel DIMSnowHorn1_stateStandTalk2
/* 2174 */ lui    $gp, 0x0
/* 2178 */ ori    $gp, $gp, 0x0
/* 217C */ nop
/* 2180 */ addiu  $sp, $sp, -0x30
/* 2184 */ sw     $s1, 0x1C($sp)
/* 2188 */ or     $s1, $a0, $zero
/* 218C */ sw     $ra, 0x24($sp)
/* 2190 */ sw     $gp, 0x20($sp)
/* 2194 */ sw     $s0, 0x18($sp)
/* 2198 */ sw     $a2, 0x38($sp)
/* 219C */ lw     $t9, GOT_text($gp)
/* 21A0 */ lw     $s0, 0xB8($s1)
/* 21A4 */ sw     $a1, 0x34($sp)
/* 21A8 */ addiu  $t9, $t9, %lo(DIMSnowHorn1_stopMoving)
/* 21AC */ jalr   $t9
/* 21B0 */ or     $a0, $s1, $zero
/* 21B4 */ lw     $a1, 0x34($sp)
/* 21B8 */ lui    $at, 0x20
/* 21BC */ lw     $gp, 0x20($sp)
/* 21C0 */ lw     $t6, 0x0($a1)
/* 21C4 */ lb     $t8, 0x272($a1)
/* 21C8 */ or     $t7, $t6, $at
/* 21CC */ beqz   $t8, .L2230
/* 21D0 */ sw     $t7, 0x0($a1)
/* 21D4 */ lw     $at, GOT_ro($gp)
/* 21D8 */ lw     $t9, GOT_data($gp)
/* 21DC */ lwc1   $f4, %lo(ro_2C)($at)
/* 21E0 */ swc1   $f4, 0x298($a1)
/* 21E4 */ lh     $t9, %lo(data_80)($t9)
/* 21E8 */ sw     $t9, 0x28($sp)
/* 21EC */ lh     $t0, 0xA0($s1)
/* 21F0 */ or     $a1, $t9, $zero
/* 21F4 */ beq    $t0, $t9, .L2214
/* 21F8 */ nop
/* 21FC */ lw     $t9, GOT_objSetAnim($gp)
/* 2200 */ or     $a0, $s1, $zero
/* 2204 */ addiu  $a2, $zero, 0x0
/* 2208 */ jalr   $t9
/* 220C */ or     $a3, $zero, $zero
/* 2210 */ lw     $gp, 0x20($sp)
.L2214:
/* 2214 */ lw     $t9, GOT_mathRnd($gp)
/* 2218 */ addiu  $a0, $zero, 0x4B0
/* 221C */ addiu  $a1, $zero, 0x960
/* 2220 */ jalr   $t9
/* 2224 */ nop
/* 2228 */ lw     $gp, 0x20($sp)
/* 222C */ sh     $v0, 0x8FC($s0)
.L2230:
/* 2230 */ lwc1   $f6, 0x38($sp)
/* 2234 */ lh     $t1, 0x8FC($s0)
/* 2238 */ trunc.w.s $f8, $f6
/* 223C */ mfc1   $t3, $f8
/* 2240 */ nop
/* 2244 */ subu   $t4, $t1, $t3
/* 2248 */ sh     $t4, 0x8FC($s0)
/* 224C */ lh     $t5, 0x8FC($s0)
/* 2250 */ bgtzl  $t5, .L2264
/* 2254 */ lbu    $t6, 0xAF($s1)
/* 2258 */ b      .L22E8
/* 225C */ addiu  $v0, $zero, -0x4
/* 2260 */ lbu    $t6, 0xAF($s1)
.L2264:
/* 2264 */ andi   $t7, $t6, 0x1
/* 2268 */ beql   $t7, $zero, .L22E8
/* 226C */ or     $v0, $zero, $zero
/* 2270 */ lw     $t9, GOT_bitTableGet($gp)
/* 2274 */ addiu  $a0, $zero, 0x1EE
/* 2278 */ jalr   $t9
/* 227C */ nop
/* 2280 */ beqz   $v0, .L2290
/* 2284 */ lw     $gp, 0x20($sp)
/* 2288 */ addiu  $t8, $zero, 0x8
/* 228C */ sb     $t8, 0x905($s0)
.L2290:
/* 2290 */ lw     $t0, GOT_gDLL_animseq($gp)
/* 2294 */ lbu    $a0, 0x905($s0)
/* 2298 */ or     $a1, $s1, $zero
/* 229C */ lw     $t0, 0x0($t0)
/* 22A0 */ addiu  $a2, $zero, -0x1
/* 22A4 */ lw     $t9, 0x0($t0)
/* 22A8 */ lw     $t9, 0x48($t9)  # gDLL_animseq[17]
/* 22AC */ jalr   $t9
/* 22B0 */ nop
/* 22B4 */ lbu    $v1, 0x905($s0)
/* 22B8 */ addiu  $at, $zero, 0x6
/* 22BC */ lw     $gp, 0x20($sp)
/* 22C0 */ bne    $v1, $at, .L22CC
/* 22C4 */ addiu  $t2, $v1, 0x1
/* 22C8 */ sb     $t2, 0x905($s0)
.L22CC:
/* 22CC */ lw     $t9, GOT_joyMaskButtons($gp)
/* 22D0 */ or     $a0, $zero, $zero
/* 22D4 */ ori    $a1, $zero, 0x8000
/* 22D8 */ jalr   $t9
/* 22DC */ nop
/* 22E0 */ lw     $gp, 0x20($sp)
/* 22E4 */ or     $v0, $zero, $zero
.L22E8:
/* 22E8 */ lw     $ra, 0x24($sp)
/* 22EC */ lw     $s0, 0x18($sp)
/* 22F0 */ lw     $s1, 0x1C($sp)
/* 22F4 */ jr     $ra
/* 22F8 */ addiu  $sp, $sp, 0x30

# state 4: as state 2, A plays sequence 6, then 7, or 8 with bit 0x1EE
glabel DIMSnowHorn1_stateFidgetTalk2
/* 22FC */ lui    $gp, 0x0
/* 2300 */ ori    $gp, $gp, 0x0
/* 2304 */ nop
/* 2308 */ addiu  $sp, $sp, -0x28
/* 230C */ sw     $s2, 0x1C($sp)
/* 2310 */ sw     $s0, 0x14($sp)
/* 2314 */ or     $s0, $a1, $zero
/* 2318 */ or     $s2, $a0, $zero
/* 231C */ sw     $ra, 0x24($sp)
/* 2320 */ sw     $gp, 0x20($sp)
/* 2324 */ sw     $s1, 0x18($sp)
/* 2328 */ sw     $a2, 0x30($sp)
/* 232C */ lw     $t9, GOT_text($gp)
/* 2330 */ lw     $s1, 0xB8($s2)
/* 2334 */ or     $a0, $s2, $zero
/* 2338 */ addiu  $t9, $t9, %lo(DIMSnowHorn1_stopMoving)
/* 233C */ jalr   $t9
/* 2340 */ or     $a1, $s0, $zero
/* 2344 */ lw     $t6, 0x0($s0)
/* 2348 */ lb     $t8, 0x272($s0)
/* 234C */ lui    $at, 0x20
/* 2350 */ lw     $gp, 0x20($sp)
/* 2354 */ or     $t7, $t6, $at
/* 2358 */ beqz   $t8, .L23BC
/* 235C */ sw     $t7, 0x0($s0)
/* 2360 */ lw     $t9, GOT_mathRnd($gp)
/* 2364 */ or     $a0, $zero, $zero
/* 2368 */ addiu  $a1, $zero, 0x1
/* 236C */ jalr   $t9
/* 2370 */ nop
/* 2374 */ lw     $gp, 0x20($sp)
/* 2378 */ sll    $t9, $v0, 2
/* 237C */ sll    $t2, $v0, 1
/* 2380 */ lw     $t0, GOT_data($gp)
/* 2384 */ lw     $t3, GOT_data($gp)
/* 2388 */ or     $a0, $s2, $zero
/* 238C */ addiu  $t0, $t0, %lo(data_78)
/* 2390 */ addu   $t1, $t9, $t0
/* 2394 */ lwc1   $f4, 0x0($t1)
/* 2398 */ addiu  $t3, $t3, %lo(data_74)
/* 239C */ addu   $t4, $t2, $t3
/* 23A0 */ swc1   $f4, 0x298($s0)
/* 23A4 */ lw     $t9, GOT_objSetAnim($gp)
/* 23A8 */ lh     $a1, 0x0($t4)
/* 23AC */ addiu  $a2, $zero, 0x0
/* 23B0 */ jalr   $t9
/* 23B4 */ or     $a3, $zero, $zero
/* 23B8 */ lw     $gp, 0x20($sp)
.L23BC:
/* 23BC */ lb     $t5, 0x33A($s0)
/* 23C0 */ beql   $t5, $zero, .L23D4
/* 23C4 */ lbu    $t6, 0xAF($s2)
/* 23C8 */ b      .L2458
/* 23CC */ addiu  $v0, $zero, -0x3
/* 23D0 */ lbu    $t6, 0xAF($s2)
.L23D4:
/* 23D4 */ andi   $t7, $t6, 0x1
/* 23D8 */ beql   $t7, $zero, .L2458
/* 23DC */ or     $v0, $zero, $zero
/* 23E0 */ lw     $t9, GOT_bitTableGet($gp)
/* 23E4 */ addiu  $a0, $zero, 0x1EE
/* 23E8 */ jalr   $t9
/* 23EC */ nop
/* 23F0 */ beqz   $v0, .L2400
/* 23F4 */ lw     $gp, 0x20($sp)
/* 23F8 */ addiu  $t8, $zero, 0x8
/* 23FC */ sb     $t8, 0x905($s1)
.L2400:
/* 2400 */ lw     $t9, GOT_gDLL_animseq($gp)
/* 2404 */ lbu    $a0, 0x905($s1)
/* 2408 */ or     $a1, $s2, $zero
/* 240C */ lw     $t9, 0x0($t9)
/* 2410 */ addiu  $a2, $zero, -0x1
/* 2414 */ lw     $t0, 0x0($t9)
/* 2418 */ lw     $t9, 0x48($t0)  # gDLL_animseq[17]
/* 241C */ jalr   $t9
/* 2420 */ nop
/* 2424 */ lbu    $v1, 0x905($s1)
/* 2428 */ addiu  $at, $zero, 0x6
/* 242C */ lw     $gp, 0x20($sp)
/* 2430 */ bne    $v1, $at, .L243C
/* 2434 */ addiu  $t1, $v1, 0x1
/* 2438 */ sb     $t1, 0x905($s1)
.L243C:
/* 243C */ lw     $t9, GOT_joyMaskButtons($gp)
/* 2440 */ or     $a0, $zero, $zero
/* 2444 */ ori    $a1, $zero, 0x8000
/* 2448 */ jalr   $t9
/* 244C */ nop
/* 2450 */ lw     $gp, 0x20($sp)
/* 2454 */ or     $v0, $zero, $zero
.L2458:
/* 2458 */ lw     $ra, 0x24($sp)
/* 245C */ lw     $s0, 0x14($sp)
/* 2460 */ lw     $s1, 0x18($sp)
/* 2464 */ lw     $s2, 0x1C($sp)
/* 2468 */ jr     $ra
/* 246C */ addiu  $sp, $sp, 0x28

# state 5: can be talked to once bit 0x172 is set; plays sequence 0 and sets bit 0x27
glabel DIMSnowHorn1_stateFirstTalk
/* 2470 */ lui    $gp, 0x0
/* 2474 */ ori    $gp, $gp, 0x0
/* 2478 */ nop
/* 247C */ addiu  $sp, $sp, -0x28
/* 2480 */ sw     $s0, 0x14($sp)
/* 2484 */ or     $s0, $a0, $zero
/* 2488 */ sw     $ra, 0x1C($sp)
/* 248C */ sw     $gp, 0x18($sp)
/* 2490 */ sw     $a2, 0x30($sp)
/* 2494 */ lw     $t9, GOT_text($gp)
/* 2498 */ or     $a0, $s0, $zero
/* 249C */ sw     $a1, 0x2C($sp)
/* 24A0 */ addiu  $t9, $t9, %lo(DIMSnowHorn1_stopMoving)
/* 24A4 */ jalr   $t9
/* 24A8 */ nop
/* 24AC */ lw     $a1, 0x2C($sp)
/* 24B0 */ lui    $at, 0x20
/* 24B4 */ lw     $gp, 0x18($sp)
/* 24B8 */ lw     $t6, 0x0($a1)
/* 24BC */ or     $t7, $t6, $at
/* 24C0 */ sw     $t7, 0x0($a1)
/* 24C4 */ lw     $t8, 0xB8($s0)
/* 24C8 */ sw     $t8, 0x24($sp)
/* 24CC */ lb     $t9, 0x272($a1)
/* 24D0 */ beqz   $t9, .L2510
/* 24D4 */ nop
/* 24D8 */ lw     $at, GOT_ro($gp)
/* 24DC */ or     $a0, $s0, $zero
/* 24E0 */ lwc1   $f4, %lo(ro_30)($at)
/* 24E4 */ addiu  $at, $zero, 0x13
/* 24E8 */ swc1   $f4, 0x298($a1)
/* 24EC */ lh     $t0, 0xA0($s0)
/* 24F0 */ beq    $t0, $at, .L2510
/* 24F4 */ nop
/* 24F8 */ lw     $t9, GOT_objSetAnim($gp)
/* 24FC */ addiu  $a1, $zero, 0x13
/* 2500 */ addiu  $a2, $zero, 0x0
/* 2504 */ jalr   $t9
/* 2508 */ or     $a3, $zero, $zero
/* 250C */ lw     $gp, 0x18($sp)
.L2510:
/* 2510 */ lw     $t9, GOT_bitTableGet($gp)
/* 2514 */ addiu  $a0, $zero, 0x172
/* 2518 */ jalr   $t9
/* 251C */ nop
/* 2520 */ beqz   $v0, .L2538
/* 2524 */ lw     $gp, 0x18($sp)
/* 2528 */ lbu    $t1, 0xAF($s0)
/* 252C */ andi   $t2, $t1, 0xFFF7
/* 2530 */ b      .L2544
/* 2534 */ sb     $t2, 0xAF($s0)
.L2538:
/* 2538 */ lbu    $t3, 0xAF($s0)
/* 253C */ ori    $t4, $t3, 0x8
/* 2540 */ sb     $t4, 0xAF($s0)
.L2544:
/* 2544 */ lbu    $t5, 0xAF($s0)
/* 2548 */ lw     $t7, 0x24($sp)
/* 254C */ andi   $t6, $t5, 0x1
/* 2550 */ beql   $t6, $zero, .L25D0
/* 2554 */ or     $v0, $zero, $zero
/* 2558 */ lw     $t8, GOT_gDLL_animseq($gp)
/* 255C */ sb     $zero, 0x905($t7)
/* 2560 */ or     $a0, $zero, $zero
/* 2564 */ lw     $t8, 0x0($t8)
/* 2568 */ or     $a1, $s0, $zero
/* 256C */ addiu  $a2, $zero, -0x1
/* 2570 */ lw     $t9, 0x0($t8)
/* 2574 */ lw     $t9, 0x48($t9)  # gDLL_animseq[17]
/* 2578 */ jalr   $t9
/* 257C */ nop
/* 2580 */ lw     $gp, 0x18($sp)
/* 2584 */ addiu  $a0, $zero, 0x245
/* 2588 */ addiu  $a1, $zero, 0x1
/* 258C */ lw     $t9, GOT_bitTableSet($gp)
/* 2590 */ jalr   $t9
/* 2594 */ nop
/* 2598 */ lw     $gp, 0x18($sp)
/* 259C */ addiu  $a0, $zero, 0x27
/* 25A0 */ addiu  $a1, $zero, 0x1
/* 25A4 */ lw     $t9, GOT_bitTableSet($gp)
/* 25A8 */ jalr   $t9
/* 25AC */ nop
/* 25B0 */ lw     $gp, 0x18($sp)
/* 25B4 */ or     $a0, $zero, $zero
/* 25B8 */ ori    $a1, $zero, 0x8000
/* 25BC */ lw     $t9, GOT_joyMaskButtons($gp)
/* 25C0 */ jalr   $t9
/* 25C4 */ nop
/* 25C8 */ lw     $gp, 0x18($sp)
/* 25CC */ or     $v0, $zero, $zero
.L25D0:
/* 25D0 */ lw     $ra, 0x1C($sp)
/* 25D4 */ lw     $s0, 0x14($sp)
/* 25D8 */ addiu  $sp, $sp, 0x28
/* 25DC */ jr     $ra
/* 25E0 */ nop

# state 6: item 0x170 used on it plays sequence 2 and takes one; A plays sequence 1
glabel DIMSnowHorn1_stateWantFirstItem
/* 25E4 */ lui    $gp, 0x0
/* 25E8 */ ori    $gp, $gp, 0x0
/* 25EC */ nop
/* 25F0 */ addiu  $sp, $sp, -0x28
/* 25F4 */ sw     $s0, 0x14($sp)
/* 25F8 */ or     $s0, $a0, $zero
/* 25FC */ sw     $ra, 0x1C($sp)
/* 2600 */ sw     $gp, 0x18($sp)
/* 2604 */ sw     $a2, 0x30($sp)
/* 2608 */ lw     $t9, GOT_text($gp)
/* 260C */ or     $a0, $s0, $zero
/* 2610 */ sw     $a1, 0x2C($sp)
/* 2614 */ addiu  $t9, $t9, %lo(DIMSnowHorn1_stopMoving)
/* 2618 */ jalr   $t9
/* 261C */ nop
/* 2620 */ lw     $a1, 0x2C($sp)
/* 2624 */ lui    $at, 0x20
/* 2628 */ lw     $gp, 0x18($sp)
/* 262C */ lw     $t6, 0x0($a1)
/* 2630 */ or     $t7, $t6, $at
/* 2634 */ sw     $t7, 0x0($a1)
/* 2638 */ lbu    $t8, 0xAF($s0)
/* 263C */ addiu  $at, $zero, -0x9
/* 2640 */ lw     $v1, 0xB8($s0)
/* 2644 */ and    $t9, $t8, $at
/* 2648 */ sb     $t9, 0xAF($s0)
/* 264C */ lb     $t0, 0x272($a1)
/* 2650 */ beql   $t0, $zero, .L269C
/* 2654 */ lbu    $t2, 0xAF($s0)
/* 2658 */ lw     $at, GOT_ro($gp)
/* 265C */ or     $a0, $s0, $zero
/* 2660 */ lwc1   $f4, %lo(ro_34)($at)
/* 2664 */ addiu  $at, $zero, 0x13
/* 2668 */ swc1   $f4, 0x298($a1)
/* 266C */ lh     $t1, 0xA0($s0)
/* 2670 */ addiu  $a1, $zero, 0x13
/* 2674 */ beql   $t1, $at, .L269C
/* 2678 */ lbu    $t2, 0xAF($s0)
/* 267C */ lw     $t9, GOT_objSetAnim($gp)
/* 2680 */ addiu  $a2, $zero, 0x0
/* 2684 */ or     $a3, $zero, $zero
/* 2688 */ jalr   $t9
/* 268C */ sw     $v1, 0x24($sp)
/* 2690 */ lw     $gp, 0x18($sp)
/* 2694 */ lw     $v1, 0x24($sp)
/* 2698 */ lbu    $t2, 0xAF($s0)
.L269C:
/* 269C */ andi   $t3, $t2, 0x4
/* 26A0 */ beql   $t3, $zero, .L27C0
/* 26A4 */ or     $v0, $zero, $zero
/* 26A8 */ lw     $t4, GOT_gDLL_hud($gp)
/* 26AC */ sw     $v1, 0x24($sp)
/* 26B0 */ addiu  $a0, $zero, 0x170
/* 26B4 */ lw     $t4, 0x0($t4)
/* 26B8 */ lw     $t5, 0x0($t4)
/* 26BC */ lw     $t9, 0x20($t5)  # gDLL_hud[7]
/* 26C0 */ jalr   $t9
/* 26C4 */ nop
/* 26C8 */ lw     $gp, 0x18($sp)
/* 26CC */ beqz   $v0, .L2764
/* 26D0 */ lw     $v1, 0x24($sp)
/* 26D4 */ lw     $t7, GOT_gDLL_animseq($gp)
/* 26D8 */ addiu  $t6, $zero, 0x2
/* 26DC */ sb     $t6, 0x905($v1)
/* 26E0 */ lw     $t7, 0x0($t7)
/* 26E4 */ addiu  $a0, $zero, 0x2
/* 26E8 */ or     $a1, $s0, $zero
/* 26EC */ lw     $t8, 0x0($t7)
/* 26F0 */ addiu  $a2, $zero, -0x1
/* 26F4 */ lw     $t9, 0x48($t8)  # gDLL_animseq[17]
/* 26F8 */ jalr   $t9
/* 26FC */ nop
/* 2700 */ lw     $gp, 0x18($sp)
/* 2704 */ addiu  $a0, $zero, 0x28
/* 2708 */ addiu  $a1, $zero, 0x1
/* 270C */ lw     $t9, GOT_bitTableSet($gp)
/* 2710 */ jalr   $t9
/* 2714 */ nop
/* 2718 */ lw     $gp, 0x18($sp)
/* 271C */ addiu  $a0, $zero, 0x170
/* 2720 */ lw     $t9, GOT_bitTableGet($gp)
/* 2724 */ jalr   $t9
/* 2728 */ nop
/* 272C */ lw     $gp, 0x18($sp)
/* 2730 */ addiu  $a0, $zero, 0x170
/* 2734 */ addiu  $a1, $v0, -0x1
/* 2738 */ lw     $t9, GOT_bitTableSet($gp)
/* 273C */ jalr   $t9
/* 2740 */ nop
/* 2744 */ lw     $gp, 0x18($sp)
/* 2748 */ or     $a0, $zero, $zero
/* 274C */ ori    $a1, $zero, 0x8000
/* 2750 */ lw     $t9, GOT_joyMaskButtons($gp)
/* 2754 */ jalr   $t9
/* 2758 */ nop
/* 275C */ b      .L27BC
/* 2760 */ lw     $gp, 0x18($sp)
.L2764:
/* 2764 */ lbu    $t0, 0xAF($s0)
/* 2768 */ andi   $t1, $t0, 0x1
/* 276C */ beql   $t1, $zero, .L27C0
/* 2770 */ or     $v0, $zero, $zero
/* 2774 */ lw     $t3, GOT_gDLL_animseq($gp)
/* 2778 */ addiu  $t2, $zero, 0x1
/* 277C */ sb     $t2, 0x905($v1)
/* 2780 */ lw     $t3, 0x0($t3)
/* 2784 */ addiu  $a0, $zero, 0x1
/* 2788 */ or     $a1, $s0, $zero
/* 278C */ lw     $t4, 0x0($t3)
/* 2790 */ addiu  $a2, $zero, -0x1
/* 2794 */ lw     $t9, 0x48($t4)  # gDLL_animseq[17]
/* 2798 */ jalr   $t9
/* 279C */ nop
/* 27A0 */ lw     $gp, 0x18($sp)
/* 27A4 */ or     $a0, $zero, $zero
/* 27A8 */ ori    $a1, $zero, 0x8000
/* 27AC */ lw     $t9, GOT_joyMaskButtons($gp)
/* 27B0 */ jalr   $t9
/* 27B4 */ nop
/* 27B8 */ lw     $gp, 0x18($sp)
.L27BC:
/* 27BC */ or     $v0, $zero, $zero
.L27C0:
/* 27C0 */ lw     $ra, 0x1C($sp)
/* 27C4 */ lw     $s0, 0x14($sp)
/* 27C8 */ addiu  $sp, $sp, 0x28
/* 27CC */ jr     $ra
/* 27D0 */ nop

# state 7: item 0x170 used on it plays sequence 4 and takes one; A plays sequence 3
glabel DIMSnowHorn1_stateWantSecondItem
/* 27D4 */ lui    $gp, 0x0
/* 27D8 */ ori    $gp, $gp, 0x0
/* 27DC */ nop
/* 27E0 */ addiu  $sp, $sp, -0x28
/* 27E4 */ sw     $s0, 0x14($sp)
/* 27E8 */ or     $s0, $a0, $zero
/* 27EC */ sw     $ra, 0x1C($sp)
/* 27F0 */ sw     $gp, 0x18($sp)
/* 27F4 */ sw     $a2, 0x30($sp)
/* 27F8 */ lw     $t9, GOT_text($gp)
/* 27FC */ or     $a0, $s0, $zero
/* 2800 */ sw     $a1, 0x2C($sp)
/* 2804 */ addiu  $t9, $t9, %lo(DIMSnowHorn1_stopMoving)
/* 2808 */ jalr   $t9
/* 280C */ nop
/* 2810 */ lw     $a1, 0x2C($sp)
/* 2814 */ lui    $at, 0x20
/* 2818 */ lw     $gp, 0x18($sp)
/* 281C */ lw     $t6, 0x0($a1)
/* 2820 */ lb     $t8, 0x272($a1)
/* 2824 */ or     $t7, $t6, $at
/* 2828 */ sw     $t7, 0x0($a1)
/* 282C */ beqz   $t8, .L2874
/* 2830 */ lw     $v1, 0xB8($s0)
/* 2834 */ lw     $at, GOT_ro($gp)
/* 2838 */ or     $a0, $s0, $zero
/* 283C */ lwc1   $f4, %lo(ro_38)($at)
/* 2840 */ addiu  $at, $zero, 0x13
/* 2844 */ swc1   $f4, 0x298($a1)
/* 2848 */ lh     $t9, 0xA0($s0)
/* 284C */ addiu  $a1, $zero, 0x13
/* 2850 */ beql   $t9, $at, .L2878
/* 2854 */ lbu    $t0, 0xAF($s0)
/* 2858 */ lw     $t9, GOT_objSetAnim($gp)
/* 285C */ addiu  $a2, $zero, 0x0
/* 2860 */ or     $a3, $zero, $zero
/* 2864 */ jalr   $t9
/* 2868 */ sw     $v1, 0x24($sp)
/* 286C */ lw     $gp, 0x18($sp)
/* 2870 */ lw     $v1, 0x24($sp)
.L2874:
/* 2874 */ lbu    $t0, 0xAF($s0)
.L2878:
/* 2878 */ andi   $t1, $t0, 0x4
/* 287C */ beql   $t1, $zero, .L29A4
/* 2880 */ or     $v0, $zero, $zero
/* 2884 */ lw     $t2, GOT_gDLL_hud($gp)
/* 2888 */ sw     $v1, 0x24($sp)
/* 288C */ addiu  $a0, $zero, 0x170
/* 2890 */ lw     $t2, 0x0($t2)
/* 2894 */ lw     $t3, 0x0($t2)
/* 2898 */ lw     $t9, 0x20($t3)  # gDLL_hud[7]
/* 289C */ jalr   $t9
/* 28A0 */ nop
/* 28A4 */ lw     $gp, 0x18($sp)
/* 28A8 */ beqz   $v0, .L2948
/* 28AC */ lw     $v1, 0x24($sp)
/* 28B0 */ lw     $t5, GOT_gDLL_animseq($gp)
/* 28B4 */ addiu  $t4, $zero, 0x4
/* 28B8 */ sb     $t4, 0x905($v1)
/* 28BC */ lw     $t5, 0x0($t5)
/* 28C0 */ addiu  $a0, $zero, 0x4
/* 28C4 */ or     $a1, $s0, $zero
/* 28C8 */ lw     $t6, 0x0($t5)
/* 28CC */ addiu  $a2, $zero, -0x1
/* 28D0 */ lw     $t9, 0x48($t6)  # gDLL_animseq[17]
/* 28D4 */ jalr   $t9
/* 28D8 */ nop
/* 28DC */ lw     $gp, 0x18($sp)
/* 28E0 */ addiu  $a0, $zero, 0x16F
/* 28E4 */ addiu  $a1, $zero, 0x1
/* 28E8 */ lw     $t9, GOT_bitTableSet($gp)
/* 28EC */ jalr   $t9
/* 28F0 */ nop
/* 28F4 */ lw     $gp, 0x18($sp)
/* 28F8 */ addiu  $a0, $zero, 0x170
/* 28FC */ lw     $t9, GOT_bitTableGet($gp)
/* 2900 */ jalr   $t9
/* 2904 */ nop
/* 2908 */ addiu  $v1, $v0, -0x1
/* 290C */ sll    $a2, $v1, 24
/* 2910 */ sll    $t0, $v1, 24
/* 2914 */ sra    $t1, $t0, 24
/* 2918 */ sra    $t8, $a2, 24
/* 291C */ lw     $gp, 0x18($sp)
/* 2920 */ bgez   $t1, .L292C
/* 2924 */ or     $a2, $t8, $zero
/* 2928 */ or     $a2, $zero, $zero
.L292C:
/* 292C */ lw     $t9, GOT_bitTableSet($gp)
/* 2930 */ addiu  $a0, $zero, 0x170
/* 2934 */ or     $a1, $a2, $zero
/* 2938 */ jalr   $t9
/* 293C */ nop
/* 2940 */ b      .L29A0
/* 2944 */ lw     $gp, 0x18($sp)
.L2948:
/* 2948 */ lbu    $t2, 0xAF($s0)
/* 294C */ andi   $t3, $t2, 0x1
/* 2950 */ beql   $t3, $zero, .L29A4
/* 2954 */ or     $v0, $zero, $zero
/* 2958 */ lw     $t5, GOT_gDLL_animseq($gp)
/* 295C */ addiu  $t4, $zero, 0x3
/* 2960 */ sb     $t4, 0x905($v1)
/* 2964 */ lw     $t5, 0x0($t5)
/* 2968 */ addiu  $a0, $zero, 0x3
/* 296C */ or     $a1, $s0, $zero
/* 2970 */ lw     $t6, 0x0($t5)
/* 2974 */ addiu  $a2, $zero, -0x1
/* 2978 */ lw     $t9, 0x48($t6)  # gDLL_animseq[17]
/* 297C */ jalr   $t9
/* 2980 */ nop
/* 2984 */ lw     $gp, 0x18($sp)
/* 2988 */ or     $a0, $zero, $zero
/* 298C */ ori    $a1, $zero, 0x8000
/* 2990 */ lw     $t9, GOT_joyMaskButtons($gp)
/* 2994 */ jalr   $t9
/* 2998 */ nop
/* 299C */ lw     $gp, 0x18($sp)
.L29A0:
/* 29A0 */ or     $v0, $zero, $zero
.L29A4:
/* 29A4 */ lw     $ra, 0x1C($sp)
/* 29A8 */ lw     $s0, 0x14($sp)
/* 29AC */ addiu  $sp, $sp, 0x28
/* 29B0 */ jr     $ra
/* 29B4 */ nop

# state 8: stands; stick starts turning (10) or walking (11), A the attack (12)
glabel DIMSnowHorn1_stateStand
/* 29B8 */ lui    $gp, 0x0
/* 29BC */ ori    $gp, $gp, 0x0
/* 29C0 */ nop
/* 29C4 */ addiu  $sp, $sp, -0x28
/* 29C8 */ sw     $s0, 0x14($sp)
/* 29CC */ or     $s0, $a1, $zero
/* 29D0 */ sw     $ra, 0x1C($sp)
/* 29D4 */ sw     $gp, 0x18($sp)
/* 29D8 */ sw     $a2, 0x30($sp)
/* 29DC */ lw     $t9, GOT_text($gp)
/* 29E0 */ lw     $t6, 0xB8($a0)
/* 29E4 */ sw     $a0, 0x28($sp)
/* 29E8 */ addiu  $t9, $t9, %lo(DIMSnowHorn1_stopMoving)
/* 29EC */ or     $a1, $s0, $zero
/* 29F0 */ jalr   $t9
/* 29F4 */ sw     $t6, 0x24($sp)
/* 29F8 */ lw     $t7, 0x0($s0)
/* 29FC */ lb     $t9, 0x272($s0)
/* 2A00 */ lui    $at, 0x20
/* 2A04 */ lw     $gp, 0x18($sp)
/* 2A08 */ lw     $a0, 0x28($sp)
/* 2A0C */ or     $t8, $t7, $at
/* 2A10 */ beqz   $t9, .L2A64
/* 2A14 */ sw     $t8, 0x0($s0)
/* 2A18 */ lw     $at, GOT_ro($gp)
/* 2A1C */ sh     $zero, 0x32C($s0)
/* 2A20 */ lw     $a1, GOT_data($gp)
/* 2A24 */ lwc1   $f4, %lo(ro_3C)($at)
/* 2A28 */ lui    $at, 0x4100
/* 2A2C */ mtc1   $at, $f6
/* 2A30 */ swc1   $f4, 0x298($s0)
/* 2A34 */ swc1   $f6, 0x2B0($s0)
/* 2A38 */ lh     $t0, 0xA0($a0)
/* 2A3C */ lh     $a1, %lo(data_80)($a1)
/* 2A40 */ beql   $t0, $a1, .L2A68
/* 2A44 */ lh     $v0, 0xA0($a0)
/* 2A48 */ lw     $t9, GOT_objSetAnim($gp)
/* 2A4C */ addiu  $a2, $zero, 0x0
/* 2A50 */ or     $a3, $zero, $zero
/* 2A54 */ jalr   $t9
/* 2A58 */ sw     $a0, 0x28($sp)
/* 2A5C */ lw     $gp, 0x18($sp)
/* 2A60 */ lw     $a0, 0x28($sp)
.L2A64:
/* 2A64 */ lh     $v0, 0xA0($a0)
.L2A68:
/* 2A68 */ addiu  $at, $zero, 0x209
/* 2A6C */ beq    $v0, $at, .L2A7C
/* 2A70 */ addiu  $at, $zero, 0x20A
/* 2A74 */ bne    $v0, $at, .L2AB0
/* 2A78 */ nop
.L2A7C:
/* 2A7C */ lb     $t1, 0x33A($s0)
/* 2A80 */ addiu  $a2, $zero, 0x0
/* 2A84 */ beqz   $t1, .L2AB0
/* 2A88 */ nop
/* 2A8C */ lw     $t9, GOT_objSetAnim($gp)
/* 2A90 */ lw     $a1, GOT_data($gp)
/* 2A94 */ or     $a3, $zero, $zero
/* 2A98 */ jalr   $t9
/* 2A9C */ lh     $a1, %lo(data_80)($a1)
/* 2AA0 */ lw     $gp, 0x18($sp)
/* 2AA4 */ lw     $at, GOT_ro($gp)
/* 2AA8 */ lwc1   $f8, %lo(ro_40)($at)
/* 2AAC */ swc1   $f8, 0x298($s0)
.L2AB0:
/* 2AB0 */ lw     $at, GOT_ro($gp)
/* 2AB4 */ lwc1   $f10, 0x290($s0)
/* 2AB8 */ lwc1   $f16, %lo(ro_44)($at)
/* 2ABC */ c.lt.s $f10, $f16
/* 2AC0 */ nop
/* 2AC4 */ bc1fl  .L2AE0
/* 2AC8 */ mtc1   $zero, $f2
/* 2ACC */ mtc1   $zero, $f2
/* 2AD0 */ sh     $zero, 0x328($s0)
/* 2AD4 */ sh     $zero, 0x32A($s0)
/* 2AD8 */ swc1   $f2, 0x290($s0)
/* 2ADC */ mtc1   $zero, $f2
.L2AE0:
/* 2AE0 */ lwc1   $f0, 0x294($s0)
/* 2AE4 */ lw     $ra, 0x1C($sp)
/* 2AE8 */ c.lt.s $f2, $f0
/* 2AEC */ nop
/* 2AF0 */ bc1f   .L2B2C
/* 2AF4 */ nop
/* 2AF8 */ lwc1   $f18, 0x290($s0)
/* 2AFC */ lw     $t3, 0x24($sp)
/* 2B00 */ c.lt.s $f2, $f18
/* 2B04 */ nop
/* 2B08 */ bc1f   .L2B2C
/* 2B0C */ nop
/* 2B10 */ lh     $t2, 0x328($s0)
/* 2B14 */ lh     $t4, 0x8FE($t3)
/* 2B18 */ slt    $at, $t2, $t4
/* 2B1C */ bnez   $at, .L2B2C
/* 2B20 */ nop
/* 2B24 */ b      .L2B94
/* 2B28 */ addiu  $v0, $zero, 0xB
.L2B2C:
/* 2B2C */ lw     $at, GOT_ro($gp)
/* 2B30 */ lwc1   $f2, %lo(ro_48)($at)
/* 2B34 */ c.lt.s $f2, $f0
/* 2B38 */ nop
/* 2B3C */ bc1fl  .L2B7C
/* 2B40 */ lw     $t8, 0x310($s0)
/* 2B44 */ lwc1   $f4, 0x290($s0)
/* 2B48 */ lw     $t6, 0x24($sp)
/* 2B4C */ c.lt.s $f2, $f4
/* 2B50 */ nop
/* 2B54 */ bc1fl  .L2B7C
/* 2B58 */ lw     $t8, 0x310($s0)
/* 2B5C */ lh     $t5, 0x328($s0)
/* 2B60 */ lh     $t7, 0x8FE($t6)
/* 2B64 */ slt    $at, $t5, $t7
/* 2B68 */ beql   $at, $zero, .L2B7C
/* 2B6C */ lw     $t8, 0x310($s0)
/* 2B70 */ b      .L2B94
/* 2B74 */ addiu  $v0, $zero, 0xC
/* 2B78 */ lw     $t8, 0x310($s0)
.L2B7C:
/* 2B7C */ or     $v0, $zero, $zero
/* 2B80 */ andi   $t9, $t8, 0x8000
/* 2B84 */ beqz   $t9, .L2B94
/* 2B88 */ nop
/* 2B8C */ b      .L2B94
/* 2B90 */ addiu  $v0, $zero, 0xD
.L2B94:
/* 2B94 */ lw     $s0, 0x14($sp)
/* 2B98 */ jr     $ra
/* 2B9C */ addiu  $sp, $sp, 0x28

# state 9: lies down, stays down, gets up on pad input if energy is left
glabel DIMSnowHorn1_stateLieDown
/* 2BA0 */ lui    $gp, 0x0
/* 2BA4 */ ori    $gp, $gp, 0x0
/* 2BA8 */ nop
/* 2BAC */ addiu  $sp, $sp, -0x28
/* 2BB0 */ sw     $s0, 0x14($sp)
/* 2BB4 */ or     $s0, $a1, $zero
/* 2BB8 */ sw     $ra, 0x1C($sp)
/* 2BBC */ sw     $gp, 0x18($sp)
/* 2BC0 */ sw     $a2, 0x30($sp)
/* 2BC4 */ lw     $t6, 0x0($s0)
/* 2BC8 */ lui    $at, 0x20
/* 2BCC */ lw     $v1, 0xB8($a0)
/* 2BD0 */ or     $t7, $t6, $at
/* 2BD4 */ sw     $t7, 0x0($s0)
/* 2BD8 */ lbu    $t8, 0xAF($a0)
/* 2BDC */ lh     $v0, 0xA0($a0)
/* 2BE0 */ addiu  $at, $zero, 0x205
/* 2BE4 */ ori    $t9, $t8, 0x8
/* 2BE8 */ beq    $v0, $at, .L2CCC
/* 2BEC */ sb     $t9, 0xAF($a0)
/* 2BF0 */ addiu  $at, $zero, 0x206
/* 2BF4 */ beq    $v0, $at, .L2C0C
/* 2BF8 */ addiu  $at, $zero, 0x207
/* 2BFC */ beql   $v0, $at, .L2D40
/* 2C00 */ lb     $t5, 0x33A($s0)
/* 2C04 */ b      .L2D54
/* 2C08 */ mtc1   $zero, $f2
.L2C0C:
/* 2C0C */ lb     $t0, 0x33A($s0)
/* 2C10 */ beql   $t0, $zero, .L2C6C
/* 2C14 */ lh     $t1, 0x900($v1)
/* 2C18 */ mtc1   $zero, $f2
/* 2C1C */ lwc1   $f4, 0x298($s0)
/* 2C20 */ addiu  $a1, $zero, 0x205
/* 2C24 */ c.lt.s $f2, $f4
/* 2C28 */ nop
/* 2C2C */ bc1f   .L2C60
/* 2C30 */ nop
/* 2C34 */ lw     $t9, GOT_objSetAnim($gp)
/* 2C38 */ mfc1   $a2, $f2
/* 2C3C */ or     $a3, $zero, $zero
/* 2C40 */ jalr   $t9
/* 2C44 */ sw     $v1, 0x24($sp)
/* 2C48 */ lw     $gp, 0x18($sp)
/* 2C4C */ lw     $v1, 0x24($sp)
/* 2C50 */ lw     $at, GOT_ro($gp)
/* 2C54 */ lwc1   $f6, %lo(ro_4C)($at)
/* 2C58 */ b      .L2C68
/* 2C5C */ swc1   $f6, 0x298($s0)
.L2C60:
/* 2C60 */ b      .L2D7C
/* 2C64 */ addiu  $v0, $zero, 0x9
.L2C68:
/* 2C68 */ lh     $t1, 0x900($v1)
.L2C6C:
/* 2C6C */ mtc1   $zero, $f2
/* 2C70 */ beql   $t1, $zero, .L2D7C
/* 2C74 */ or     $v0, $zero, $zero
/* 2C78 */ lwc1   $f0, 0x298($s0)
/* 2C7C */ c.lt.s $f2, $f0
/* 2C80 */ nop
/* 2C84 */ bc1fl  .L2D7C
/* 2C88 */ or     $v0, $zero, $zero
/* 2C8C */ lw     $t2, 0x310($s0)
/* 2C90 */ bnel   $t2, $zero, .L2CC4
/* 2C94 */ neg.s  $f16, $f0
/* 2C98 */ lwc1   $f8, 0x288($s0)
/* 2C9C */ c.eq.s $f2, $f8
/* 2CA0 */ nop
/* 2CA4 */ bc1fl  .L2CC4
/* 2CA8 */ neg.s  $f16, $f0
/* 2CAC */ lwc1   $f10, 0x284($s0)
/* 2CB0 */ c.eq.s $f2, $f10
/* 2CB4 */ nop
/* 2CB8 */ bc1tl  .L2D7C
/* 2CBC */ or     $v0, $zero, $zero
/* 2CC0 */ neg.s  $f16, $f0
.L2CC4:
/* 2CC4 */ b      .L2D78
/* 2CC8 */ swc1   $f16, 0x298($s0)
.L2CCC:
/* 2CCC */ lh     $t3, 0x900($v1)
/* 2CD0 */ beql   $t3, $zero, .L2D7C
/* 2CD4 */ or     $v0, $zero, $zero
/* 2CD8 */ lw     $t4, 0x310($s0)
/* 2CDC */ bnel   $t4, $zero, .L2D14
/* 2CE0 */ mtc1   $zero, $f2
/* 2CE4 */ mtc1   $zero, $f2
/* 2CE8 */ lwc1   $f18, 0x288($s0)
/* 2CEC */ c.eq.s $f2, $f18
/* 2CF0 */ nop
/* 2CF4 */ bc1fl  .L2D14
/* 2CF8 */ mtc1   $zero, $f2
/* 2CFC */ lwc1   $f4, 0x284($s0)
/* 2D00 */ c.eq.s $f2, $f4
/* 2D04 */ nop
/* 2D08 */ bc1tl  .L2D7C
/* 2D0C */ or     $v0, $zero, $zero
/* 2D10 */ mtc1   $zero, $f2
.L2D14:
/* 2D14 */ lw     $t9, GOT_objSetAnim($gp)
/* 2D18 */ addiu  $a1, $zero, 0x207
/* 2D1C */ mfc1   $a2, $f2
/* 2D20 */ jalr   $t9
/* 2D24 */ or     $a3, $zero, $zero
/* 2D28 */ lw     $gp, 0x18($sp)
/* 2D2C */ lw     $at, GOT_ro($gp)
/* 2D30 */ lwc1   $f6, %lo(ro_50)($at)
/* 2D34 */ b      .L2D78
/* 2D38 */ swc1   $f6, 0x298($s0)
/* 2D3C */ lb     $t5, 0x33A($s0)
.L2D40:
/* 2D40 */ beql   $t5, $zero, .L2D7C
/* 2D44 */ or     $v0, $zero, $zero
/* 2D48 */ b      .L2D7C
/* 2D4C */ addiu  $v0, $zero, 0x9
/* 2D50 */ mtc1   $zero, $f2
.L2D54:
/* 2D54 */ lw     $t9, GOT_objSetAnim($gp)
/* 2D58 */ addiu  $a1, $zero, 0x206
/* 2D5C */ mfc1   $a2, $f2
/* 2D60 */ jalr   $t9
/* 2D64 */ or     $a3, $zero, $zero
/* 2D68 */ lw     $gp, 0x18($sp)
/* 2D6C */ lw     $at, GOT_ro($gp)
/* 2D70 */ lwc1   $f8, %lo(ro_54)($at)
/* 2D74 */ swc1   $f8, 0x298($s0)
.L2D78:
/* 2D78 */ or     $v0, $zero, $zero
.L2D7C:
/* 2D7C */ lw     $ra, 0x1C($sp)
/* 2D80 */ lw     $s0, 0x14($sp)
/* 2D84 */ addiu  $sp, $sp, 0x28
/* 2D88 */ jr     $ra
/* 2D8C */ nop

# state 10: turns on the spot with left/right animation
glabel DIMSnowHorn1_stateTurn
/* 2D90 */ lui    $gp, 0x0
/* 2D94 */ ori    $gp, $gp, 0x0
/* 2D98 */ nop
/* 2D9C */ addiu  $sp, $sp, -0x20
/* 2DA0 */ sw     $s0, 0x14($sp)
/* 2DA4 */ or     $s0, $a1, $zero
/* 2DA8 */ sw     $ra, 0x1C($sp)
/* 2DAC */ sw     $gp, 0x18($sp)
/* 2DB0 */ sw     $a2, 0x28($sp)
/* 2DB4 */ lw     $t6, 0x0($s0)
/* 2DB8 */ lw     $v0, 0xB8($a0)
/* 2DBC */ lui    $at, 0x20
/* 2DC0 */ or     $t7, $t6, $at
/* 2DC4 */ sw     $t7, 0x0($s0)
/* 2DC8 */ lh     $t8, 0x328($s0)
/* 2DCC */ lh     $t9, 0x8FE($v0)
/* 2DD0 */ slt    $at, $t8, $t9
/* 2DD4 */ bnez   $at, .L2DF4
/* 2DD8 */ nop
/* 2DDC */ mtc1   $zero, $f0
/* 2DE0 */ lwc1   $f4, 0x290($s0)
/* 2DE4 */ c.eq.s $f0, $f4
/* 2DE8 */ nop
/* 2DEC */ bc1fl  .L2E00
/* 2DF0 */ lh     $v0, 0x32A($s0)
.L2DF4:
/* 2DF4 */ b      .L2ED8
/* 2DF8 */ addiu  $v0, $zero, 0x9
/* 2DFC */ lh     $v0, 0x32A($s0)
.L2E00:
/* 2E00 */ slti   $at, $v0, -0xAF
/* 2E04 */ beqz   $at, .L2E14
/* 2E08 */ negu   $t0, $v0
/* 2E0C */ sh     $t0, 0x32A($s0)
/* 2E10 */ lh     $v0, 0x32A($s0)
.L2E14:
/* 2E14 */ blez   $v0, .L2E50
/* 2E18 */ nop
/* 2E1C */ lh     $t1, 0xA0($a0)
/* 2E20 */ addiu  $at, $zero, 0x201
/* 2E24 */ addiu  $a1, $zero, 0x201
/* 2E28 */ beq    $t1, $at, .L2E50
/* 2E2C */ nop
/* 2E30 */ lw     $t9, GOT_objSetAnim($gp)
/* 2E34 */ mfc1   $a2, $f0
/* 2E38 */ or     $a3, $zero, $zero
/* 2E3C */ jalr   $t9
/* 2E40 */ sw     $a0, 0x20($sp)
/* 2E44 */ lw     $gp, 0x18($sp)
/* 2E48 */ b      .L2E88
/* 2E4C */ lw     $a0, 0x20($sp)
.L2E50:
/* 2E50 */ bgtz   $v0, .L2E88
/* 2E54 */ nop
/* 2E58 */ lh     $t2, 0xA0($a0)
/* 2E5C */ addiu  $at, $zero, 0x200
/* 2E60 */ addiu  $a1, $zero, 0x200
/* 2E64 */ beq    $t2, $at, .L2E88
/* 2E68 */ nop
/* 2E6C */ lw     $t9, GOT_objSetAnim($gp)
/* 2E70 */ mfc1   $a2, $f0
/* 2E74 */ or     $a3, $zero, $zero
/* 2E78 */ jalr   $t9
/* 2E7C */ sw     $a0, 0x20($sp)
/* 2E80 */ lw     $gp, 0x18($sp)
/* 2E84 */ lw     $a0, 0x20($sp)
.L2E88:
/* 2E88 */ lw     $at, GOT_ro($gp)
/* 2E8C */ lw     $t3, GOT_gDLL_objfsa($gp)
/* 2E90 */ or     $a1, $s0, $zero
/* 2E94 */ lwc1   $f6, %lo(ro_58)($at)
/* 2E98 */ addiu  $a3, $zero, 0x8
/* 2E9C */ swc1   $f6, 0x298($s0)
/* 2EA0 */ lw     $t3, 0x0($t3)
/* 2EA4 */ lw     $a2, 0x28($sp)
/* 2EA8 */ lw     $t4, 0x0($t3)
/* 2EAC */ lw     $t9, 0x20($t4)  # gDLL_objfsa[7]
/* 2EB0 */ jalr   $t9
/* 2EB4 */ nop
/* 2EB8 */ lw     $t5, 0x310($s0)
/* 2EBC */ lw     $gp, 0x18($sp)
/* 2EC0 */ or     $v0, $zero, $zero
/* 2EC4 */ andi   $t6, $t5, 0x8000
/* 2EC8 */ beqz   $t6, .L2ED8
/* 2ECC */ nop
/* 2ED0 */ b      .L2ED8
/* 2ED4 */ addiu  $v0, $zero, 0xD
.L2ED8:
/* 2ED8 */ lw     $ra, 0x1C($sp)
/* 2EDC */ lw     $s0, 0x14($sp)
/* 2EE0 */ addiu  $sp, $sp, 0x20
/* 2EE4 */ jr     $ra
/* 2EE8 */ nop

# state 11: walks with the stick, slower uphill, animation by speed
glabel DIMSnowHorn1_stateWalk
/* 2EEC */ lui    $gp, 0x0
/* 2EF0 */ ori    $gp, $gp, 0x0
/* 2EF4 */ nop
/* 2EF8 */ addiu  $sp, $sp, -0x38
/* 2EFC */ sw     $s0, 0x14($sp)
/* 2F00 */ sw     $a2, 0x40($sp)
/* 2F04 */ or     $a2, $a0, $zero
/* 2F08 */ or     $s0, $a1, $zero
/* 2F0C */ sw     $ra, 0x1C($sp)
/* 2F10 */ sw     $gp, 0x18($sp)
/* 2F14 */ sw     $a0, 0x38($sp)
/* 2F18 */ lw     $t6, 0x0($s0)
/* 2F1C */ lb     $t8, 0x272($s0)
/* 2F20 */ lui    $at, 0x20
/* 2F24 */ lw     $v0, 0xB8($a2)
/* 2F28 */ or     $t7, $t6, $at
/* 2F2C */ beqz   $t8, .L2F68
/* 2F30 */ sw     $t7, 0x0($s0)
/* 2F34 */ lh     $t1, 0x32A($s0)
/* 2F38 */ lh     $t9, 0x0($a2)
/* 2F3C */ sll    $t2, $t1, 2
/* 2F40 */ subu   $t2, $t2, $t1
/* 2F44 */ sll    $t2, $t2, 3
/* 2F48 */ subu   $t2, $t2, $t1
/* 2F4C */ sll    $t2, $t2, 2
/* 2F50 */ subu   $t2, $t2, $t1
/* 2F54 */ sll    $t2, $t2, 1
/* 2F58 */ addu   $t3, $t9, $t2
/* 2F5C */ sh     $t3, 0x0($a2)
/* 2F60 */ sh     $zero, 0x328($s0)
/* 2F64 */ sh     $zero, 0x32A($s0)
.L2F68:
/* 2F68 */ lw     $at, GOT_ro($gp)
/* 2F6C */ lwc1   $f4, 0x290($s0)
/* 2F70 */ lwc1   $f6, %lo(ro_5C)($at)
/* 2F74 */ c.lt.s $f4, $f6
/* 2F78 */ nop
/* 2F7C */ bc1fl  .L2F98
/* 2F80 */ lh     $t4, 0x328($s0)
/* 2F84 */ mtc1   $zero, $f16
/* 2F88 */ sh     $zero, 0x328($s0)
/* 2F8C */ sh     $zero, 0x32A($s0)
/* 2F90 */ swc1   $f16, 0x290($s0)
/* 2F94 */ lh     $t4, 0x328($s0)
.L2F98:
/* 2F98 */ mtc1   $zero, $f16
/* 2F9C */ slti   $at, $t4, 0x5A
/* 2FA0 */ beqz   $at, .L3000
/* 2FA4 */ nop
/* 2FA8 */ lh     $t5, 0x32A($s0)
/* 2FAC */ lwc1   $f18, 0x40($sp)
/* 2FB0 */ lui    $at, 0x4210
/* 2FB4 */ mtc1   $t5, $f8
/* 2FB8 */ mtc1   $at, $f6
/* 2FBC */ lh     $t6, 0x0($a2)
/* 2FC0 */ cvt.s.w $f10, $f8
/* 2FC4 */ lui    $at, 0x4336
/* 2FC8 */ mul.s  $f4, $f10, $f18
/* 2FCC */ mtc1   $at, $f10
/* 2FD0 */ lui    $at, 0x3F80
/* 2FD4 */ mtc1   $at, $f0
/* 2FD8 */ div.s  $f8, $f4, $f6
/* 2FDC */ mtc1   $t6, $f4
/* 2FE0 */ nop
/* 2FE4 */ cvt.s.w $f6, $f4
/* 2FE8 */ mul.s  $f18, $f8, $f10
/* 2FEC */ add.s  $f8, $f6, $f18
/* 2FF0 */ trunc.w.s $f10, $f8
/* 2FF4 */ mfc1   $t8, $f10
/* 2FF8 */ b      .L3008
/* 2FFC */ sh     $t8, 0x0($a2)
.L3000:
/* 3000 */ b      .L32AC
/* 3004 */ addiu  $v0, $zero, 0x9
.L3008:
/* 3008 */ lwc1   $f12, 0x290($s0)
/* 300C */ c.lt.s $f12, $f16
/* 3010 */ nop
/* 3014 */ bc1fl  .L3024
/* 3018 */ c.lt.s $f0, $f12
/* 301C */ mov.s  $f12, $f16
/* 3020 */ c.lt.s $f0, $f12
.L3024:
/* 3024 */ nop
/* 3028 */ bc1fl  .L3038
/* 302C */ lh     $t1, 0x900($v0)
/* 3030 */ mov.s  $f12, $f0
/* 3034 */ lh     $t1, 0x900($v0)
.L3038:
/* 3038 */ bnez   $t1, .L3048
/* 303C */ nop
/* 3040 */ mtc1   $zero, $f12
/* 3044 */ nop
.L3048:
/* 3048 */ lw     $at, GOT_ro($gp)
/* 304C */ mtc1   $zero, $f14
/* 3050 */ lwc1   $f4, %lo(ro_60)($at)
/* 3054 */ mul.s  $f2, $f12, $f4
/* 3058 */ c.lt.s $f2, $f14
/* 305C */ nop
/* 3060 */ bc1fl  .L3070
/* 3064 */ lwc1   $f0, 0x28C($s0)
/* 3068 */ mov.s  $f2, $f14
/* 306C */ lwc1   $f0, 0x28C($s0)
.L3070:
/* 3070 */ lwc1   $f18, 0x2B0($s0)
/* 3074 */ lwc1   $f10, 0x40($sp)
/* 3078 */ sub.s  $f6, $f2, $f0
/* 307C */ div.s  $f8, $f6, $f18
/* 3080 */ mul.s  $f4, $f8, $f10
/* 3084 */ add.s  $f6, $f0, $f4
/* 3088 */ swc1   $f6, 0x28C($s0)
/* 308C */ lh     $a0, 0x2($a2)
/* 3090 */ blez   $a0, .L30C8
/* 3094 */ nop
/* 3098 */ lw     $t9, GOT_mathSinF($gp)
/* 309C */ sw     $a2, 0x38($sp)
/* 30A0 */ swc1   $f2, 0x24($sp)
/* 30A4 */ jalr   $t9
/* 30A8 */ nop
/* 30AC */ lw     $gp, 0x18($sp)
/* 30B0 */ lwc1   $f2, 0x24($sp)
/* 30B4 */ lw     $at, GOT_ro($gp)
/* 30B8 */ lwc1   $f18, %lo(ro_64)($at)
/* 30BC */ mul.s  $f8, $f0, $f18
/* 30C0 */ b      .L30F4
/* 30C4 */ sub.s  $f2, $f2, $f8
.L30C8:
/* 30C8 */ lw     $t9, GOT_mathSinF($gp)
/* 30CC */ sw     $a2, 0x38($sp)
/* 30D0 */ swc1   $f2, 0x24($sp)
/* 30D4 */ jalr   $t9
/* 30D8 */ nop
/* 30DC */ lw     $gp, 0x18($sp)
/* 30E0 */ lwc1   $f2, 0x24($sp)
/* 30E4 */ lw     $at, GOT_ro($gp)
/* 30E8 */ lwc1   $f10, %lo(ro_68)($at)
/* 30EC */ mul.s  $f4, $f0, $f10
/* 30F0 */ sub.s  $f2, $f2, $f4
.L30F4:
/* 30F4 */ lw     $a3, GOT_data($gp)
/* 30F8 */ sll    $t3, $zero, 1
/* 30FC */ addiu  $a0, $zero, 0x2
/* 3100 */ addiu  $a3, $a3, %lo(data_84)
/* 3104 */ lwc1   $f0, 0x8($a3)
/* 3108 */ c.lt.s $f2, $f0
/* 310C */ nop
/* 3110 */ bc1fl  .L3120
/* 3114 */ lwc1   $f0, 0x278($s0)
/* 3118 */ mov.s  $f2, $f0
/* 311C */ lwc1   $f0, 0x278($s0)
.L3120:
/* 3120 */ lwc1   $f18, 0x2B0($s0)
/* 3124 */ lwc1   $f10, 0x40($sp)
/* 3128 */ sub.s  $f6, $f2, $f0
/* 312C */ lw     $t0, GOT_data($gp)
/* 3130 */ or     $a2, $zero, $zero
/* 3134 */ or     $v1, $zero, $zero
/* 3138 */ div.s  $f8, $f6, $f18
/* 313C */ addiu  $t0, $t0, %lo(data_80)
/* 3140 */ addu   $v0, $t0, $t3
/* 3144 */ mul.s  $f4, $f8, $f10
/* 3148 */ add.s  $f6, $f0, $f4
/* 314C */ swc1   $f6, 0x278($s0)
/* 3150 */ lw     $t9, 0x38($sp)
/* 3154 */ lh     $t2, 0x0($t0)
/* 3158 */ lh     $a1, 0xA0($t9)
/* 315C */ lwc1   $f12, 0x98($t9)
/* 3160 */ beql   $a1, $t2, .L3188
/* 3164 */ slti   $at, $v1, 0x2
/* 3168 */ lh     $t4, 0x2($v0)
.L316C:
/* 316C */ addiu  $v1, $v1, 0x1
/* 3170 */ addiu  $v0, $v0, 0x2
/* 3174 */ beql   $a1, $t4, .L3188
/* 3178 */ slti   $at, $v1, 0x2
/* 317C */ bnel   $v1, $a0, .L316C
/* 3180 */ lh     $t4, 0x2($v0)
/* 3184 */ slti   $at, $v1, 0x2
.L3188:
/* 3188 */ bnez   $at, .L3194
/* 318C */ addiu  $a0, $zero, 0x208
/* 3190 */ or     $v1, $zero, $zero
.L3194:
/* 3194 */ bne    $a0, $a1, .L31A0
/* 3198 */ addiu  $at, $zero, 0x1
/* 319C */ addiu  $v1, $zero, 0x1
.L31A0:
/* 31A0 */ sll    $t6, $v1, 3
/* 31A4 */ addu   $v0, $a3, $t6
/* 31A8 */ lwc1   $f18, 0x0($v0)
/* 31AC */ lwc1   $f0, 0x28C($s0)
/* 31B0 */ c.lt.s $f0, $f18
/* 31B4 */ nop
/* 31B8 */ bc1fl  .L31DC
/* 31BC */ lwc1   $f8, 0x4($v0)
/* 31C0 */ bne    $v1, $at, .L31D0
/* 31C4 */ addiu  $a2, $zero, 0x1
/* 31C8 */ b      .L32AC
/* 31CC */ addiu  $v0, $zero, 0x9
.L31D0:
/* 31D0 */ b      .L3200
/* 31D4 */ addiu  $v1, $v1, -0x1
/* 31D8 */ lwc1   $f8, 0x4($v0)
.L31DC:
/* 31DC */ c.le.s $f8, $f0
/* 31E0 */ nop
/* 31E4 */ bc1fl  .L3204
/* 31E8 */ lb     $t7, 0x33A($s0)
/* 31EC */ bnez   $v1, .L31FC
/* 31F0 */ addiu  $a2, $zero, 0x1
/* 31F4 */ mtc1   $zero, $f12
/* 31F8 */ nop
.L31FC:
/* 31FC */ addiu  $v1, $v1, 0x1
.L3200:
/* 3200 */ lb     $t7, 0x33A($s0)
.L3204:
/* 3204 */ addiu  $v0, $zero, 0x1
/* 3208 */ addiu  $at, $zero, 0x1
/* 320C */ beqz   $t7, .L3224
/* 3210 */ nop
/* 3214 */ bne    $a0, $a1, .L3224
/* 3218 */ nop
/* 321C */ addiu  $a2, $zero, 0x1
/* 3220 */ or     $v0, $zero, $zero
.L3224:
/* 3224 */ beqz   $a2, .L3278
/* 3228 */ nop
/* 322C */ bne    $v1, $at, .L3258
/* 3230 */ lw     $a0, 0x38($sp)
/* 3234 */ beqz   $v0, .L3258
/* 3238 */ addiu  $a1, $zero, 0x208
/* 323C */ lw     $t9, GOT_objSetAnim($gp)
/* 3240 */ mfc1   $a2, $f12
/* 3244 */ lw     $a0, 0x38($sp)
/* 3248 */ jalr   $t9
/* 324C */ or     $a3, $zero, $zero
/* 3250 */ b      .L3278
/* 3254 */ lw     $gp, 0x18($sp)
.L3258:
/* 3258 */ lw     $t9, GOT_objSetAnim($gp)
/* 325C */ sll    $t8, $v1, 1
/* 3260 */ addu   $t1, $t0, $t8
/* 3264 */ mfc1   $a2, $f12
/* 3268 */ lh     $a1, 0x0($t1)
/* 326C */ jalr   $t9
/* 3270 */ or     $a3, $zero, $zero
/* 3274 */ lw     $gp, 0x18($sp)
.L3278:
/* 3278 */ lw     $t9, GOT_objCalcAnimSpeed($gp)
/* 327C */ lw     $a0, 0x38($sp)
/* 3280 */ lw     $a1, 0x278($s0)
/* 3284 */ jalr   $t9
/* 3288 */ addiu  $a2, $s0, 0x298
/* 328C */ lw     $t9, 0x310($s0)
/* 3290 */ lw     $gp, 0x18($sp)
/* 3294 */ or     $v0, $zero, $zero
/* 3298 */ andi   $t2, $t9, 0x8000
/* 329C */ beqz   $t2, .L32AC
/* 32A0 */ nop
/* 32A4 */ b      .L32AC
/* 32A8 */ addiu  $v0, $zero, 0xD
.L32AC:
/* 32AC */ lw     $ra, 0x1C($sp)
/* 32B0 */ lw     $s0, 0x14($sp)
/* 32B4 */ addiu  $sp, $sp, 0x38
/* 32B8 */ jr     $ra
/* 32BC */ nop

# state 12: animation 0x204 with attack type 11 on until something was hit
glabel DIMSnowHorn1_stateAttack
/* 32C0 */ lui    $gp, 0x0
/* 32C4 */ ori    $gp, $gp, 0x0
/* 32C8 */ nop
/* 32CC */ addiu  $sp, $sp, -0x30
/* 32D0 */ sw     $s1, 0x1C($sp)
/* 32D4 */ sw     $s0, 0x18($sp)
/* 32D8 */ or     $s0, $a1, $zero
/* 32DC */ or     $s1, $a0, $zero
/* 32E0 */ sw     $ra, 0x24($sp)
/* 32E4 */ sw     $gp, 0x20($sp)
/* 32E8 */ sw     $a2, 0x38($sp)
/* 32EC */ lw     $t6, 0x0($s0)
/* 32F0 */ lw     $t9, GOT_text($gp)
/* 32F4 */ lw     $v1, 0xB8($s1)
/* 32F8 */ lw     $v0, 0x54($s1)
/* 32FC */ lui    $at, 0x20
/* 3300 */ or     $t7, $t6, $at
/* 3304 */ sw     $t7, 0x0($s0)
/* 3308 */ addiu  $t9, $t9, %lo(DIMSnowHorn1_stopMoving)
/* 330C */ or     $a0, $s1, $zero
/* 3310 */ or     $a1, $s0, $zero
/* 3314 */ sw     $v1, 0x28($sp)
/* 3318 */ jalr   $t9
/* 331C */ sw     $v0, 0x2C($sp)
/* 3320 */ lb     $t8, 0x272($s0)
/* 3324 */ lw     $gp, 0x20($sp)
/* 3328 */ lw     $v0, 0x2C($sp)
/* 332C */ beqz   $t8, .L3388
/* 3330 */ lw     $v1, 0x28($sp)
/* 3334 */ lbu    $t9, 0x906($v1)
/* 3338 */ or     $a0, $s1, $zero
/* 333C */ addiu  $a1, $zero, 0x204
/* 3340 */ andi   $t0, $t9, 0xFFF7
/* 3344 */ sb     $t0, 0x906($v1)
/* 3348 */ lh     $t1, 0x58($v0)
/* 334C */ addiu  $a2, $zero, 0x0
/* 3350 */ or     $a3, $zero, $zero
/* 3354 */ ori    $t2, $t1, 0x200
/* 3358 */ sh     $t2, 0x58($v0)
/* 335C */ lw     $t9, GOT_objSetAnim($gp)
/* 3360 */ sw     $v1, 0x28($sp)
/* 3364 */ sw     $v0, 0x2C($sp)
/* 3368 */ jalr   $t9
/* 336C */ nop
/* 3370 */ lw     $gp, 0x20($sp)
/* 3374 */ lw     $v0, 0x2C($sp)
/* 3378 */ lw     $v1, 0x28($sp)
/* 337C */ lw     $at, GOT_ro($gp)
/* 3380 */ lwc1   $f4, %lo(ro_6C)($at)
/* 3384 */ swc1   $f4, 0x298($s0)
.L3388:
/* 3388 */ lh     $a0, 0x58($v0)
/* 338C */ addiu  $t1, $zero, 0xB
/* 3390 */ addiu  $t2, $zero, 0x1
/* 3394 */ andi   $t3, $a0, 0x200
/* 3398 */ beql   $t3, $zero, .L33C4
/* 339C */ lbu    $t8, 0x906($v1)
/* 33A0 */ lb     $t4, 0x9D($v0)
/* 33A4 */ andi   $t5, $t4, 0x2
/* 33A8 */ beql   $t5, $zero, .L33C4
/* 33AC */ lbu    $t8, 0x906($v1)
/* 33B0 */ lbu    $t6, 0x906($v1)
/* 33B4 */ ori    $t7, $t6, 0x8
/* 33B8 */ sb     $t7, 0x906($v1)
/* 33BC */ lh     $a0, 0x58($v0)
/* 33C0 */ lbu    $t8, 0x906($v1)
.L33C4:
/* 33C4 */ andi   $t0, $a0, 0xFDFF
/* 33C8 */ ori    $t3, $a0, 0x200
/* 33CC */ andi   $t9, $t8, 0x8
/* 33D0 */ beql   $t9, $zero, .L33EC
/* 33D4 */ sb     $t1, 0x5F($v0)
/* 33D8 */ sb     $zero, 0x5F($v0)
/* 33DC */ sb     $zero, 0x60($v0)
/* 33E0 */ b      .L33F4
/* 33E4 */ sh     $t0, 0x58($v0)
/* 33E8 */ sb     $t1, 0x5F($v0)
.L33EC:
/* 33EC */ sb     $t2, 0x60($v0)
/* 33F0 */ sh     $t3, 0x58($v0)
.L33F4:
/* 33F4 */ lw     $at, GOT_ro($gp)
/* 33F8 */ lwc1   $f8, 0x98($s1)
/* 33FC */ lw     $ra, 0x24($sp)
/* 3400 */ lwc1   $f6, %lo(ro_70)($at)
/* 3404 */ or     $v0, $zero, $zero
/* 3408 */ c.lt.s $f6, $f8
/* 340C */ nop
/* 3410 */ bc1f   .L3420
/* 3414 */ nop
/* 3418 */ b      .L3420
/* 341C */ addiu  $v0, $zero, 0x9
.L3420:
/* 3420 */ lw     $s0, 0x18($sp)
/* 3424 */ lw     $s1, 0x1C($sp)
/* 3428 */ jr     $ra
/* 342C */ addiu  $sp, $sp, 0x30

# the only entry of the second table; returns 0
glabel DIMSnowHorn1_emptyState
/* 3430 */ sw     $a0, 0x0($sp)
/* 3434 */ sw     $a1, 0x4($sp)
/* 3438 */ sw     $a2, 0x8($sp)
/* 343C */ or     $v0, $zero, $zero
/* 3440 */ jr     $ra
/* 3444 */ nop

# does nothing
# export 20
glabel DIMSnowHorn1_emptyExport20
/* 3448 */ sw     $a0, 0x0($sp)
/* 344C */ sw     $a1, 0x4($sp)
/* 3450 */ sw     $a2, 0x8($sp)
/* 3454 */ jr     $ra
/* 3458 */ nop
/* 345C */ nop

dll_rodata
ro_0:
    .word 0x3E99999A  # 0.3f
ro_4:
    .word 0x3E2E147B  # 0.17f
ro_8:
    .word 0x3B83126F  # 0.004f
ro_C:
    .word 0x3BA3D70A  # 0.005f
jtbl_10:
    .gpword .L16D8
    .gpword .L16E0
    .gpword .L16E8
    .gpword .L16F0
    .gpword .L16F8
ro_24:
    .word 0x461C4000  # 10000f
ro_28:
    .word 0x3BA3D70A  # 0.005f
ro_2C:
    .word 0x3BA3D70A  # 0.005f
ro_30:
    .word 0x3BA3D70A  # 0.005f
ro_34:
    .word 0x3BA3D70A  # 0.005f
ro_38:
    .word 0x3BA3D70A  # 0.005f
ro_3C:
    .word 0x3BA3D70A  # 0.005f
ro_40:
    .word 0x3BA3D70A  # 0.005f
ro_44:
    .word 0x3D4CCCCD  # 0.05f
ro_48:
    .word 0x3DCCCCCD  # 0.1f
ro_4C:
    .word 0x3BA3D70A  # 0.005f
ro_50:
    .word 0x3C656042  # 0.014f
ro_54:
    .word 0x3C656042  # 0.014f
ro_58:
    .word 0x3C449BA6  # 0.012f
ro_5C:
    .word 0x3D4CCCCD  # 0.05f
ro_60:
    .word 0x3F59999A  # 0.85f
ro_64:
    .word 0x3E99999A  # 0.3f
ro_68:
    .word 0x3E19999A  # 0.15f
ro_6C:
    .word 0x3C54FDF4  # 0.013f
ro_70:
    .asciz "?fff"
    .balign 4
    .word 0x00000000
    .word 0x00000000

dll_data
data_0:
    .word 0x01C80000
data_4:
    .word 0xC1400000  # -12f
    .word 0x00000000
    .word 0xC1A00000  # -20f
    .word 0x41400000  # 12f
    .word 0x00000000
    .word 0xC1A00000  # -20f
    .word 0x41400000  # 12f
    .word 0x00000000
    .word 0x41A00000  # 20f
    .word 0xC1400000  # -12f
    .word 0x00000000
    .word 0x41A00000  # 20f
data_34:
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
data_44:
    .word 0x00000000
    .word 0x00000000
    .word 0x420C0000  # 35f
    .word 0x00000000
    .word 0x00000000
    .word 0xC20C0000  # -35f
data_5C:
    .word 0x41C80000  # 25f
    .word 0x41C80000  # 25f
    .word 0x037B037B
data_68:
    .word 0x01010101
data_6C:
    .word 0x00000000  # 0f
data_70:
    .word 0x00000000
data_74:
    .word 0x0103000B
data_78:
    .word 0x3B4B295F  # 0.0031f
    .word 0x3BA3D70A  # 0.005f
data_80:
    .word 0x00000003
data_84:
    .word 0x00000000
    .word 0x3D4CCCCD  # 0.05f
    .word 0x3CF5C28F  # 0.03f
    .word 0x3F59999A  # 0.85f
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000

dll_bss
bss_0: .space 0x34
bss_34: .space 0x4
bss_38: .space 0x4
bss_3C: .space 0x4
bss_40: .space 0x40
