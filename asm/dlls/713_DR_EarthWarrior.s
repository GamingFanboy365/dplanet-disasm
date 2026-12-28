# DLL 713 (id 0x81F8): DR_EarthWarrior (objects: DR_EarthWarrior)
# text 0x3490, rodata 0xC0, data 0x110, bss 0x70
.include "dll.inc"

dll_header 21, 1, 1
dll_ctor   DR_EarthWarrior_ctor
dll_dtor   DR_EarthWarrior_dtor
dll_export DR_EarthWarrior_setup  # 0
dll_export DR_EarthWarrior_control  # 1
dll_export DR_EarthWarrior_update  # 2
dll_export DR_EarthWarrior_print  # 3
dll_export DR_EarthWarrior_free  # 4
dll_export DR_EarthWarrior_getModelFlags  # 5
dll_export DR_EarthWarrior_getStateSize  # 6
dll_export DR_EarthWarrior_tryMount  # 7
dll_export DR_EarthWarrior_getMountSide  # 8
dll_export DR_EarthWarrior_getSeatPos  # 9
dll_export DR_EarthWarrior_checkDismount  # 10
dll_export DR_EarthWarrior_getDismountSide  # 11
dll_export DR_EarthWarrior_getCameraFocus  # 12
dll_export DR_EarthWarrior_getRideState  # 13
dll_export DR_EarthWarrior_setRideState  # 14
dll_export DR_EarthWarrior_getSteerLean  # 15
dll_export DR_EarthWarrior_getRiderAnimSpeed  # 16
dll_export DR_EarthWarrior_getRacePlace  # 17
dll_export DR_EarthWarrior_emptyExport18  # 18
dll_export DR_EarthWarrior_applyRiderMatrix  # 19
dll_export DR_EarthWarrior_addEnergy  # 20
dll_header_end

dll_got
got_import objAddToGroup, 0x10
got_import gDLL_objfsa, 0x14
got_import gDLL_objcollide, 0x18
got_import objHitsOn, 0x1C
got_import menuSet, 0x20
got_import D_8008CA24, 0x24
got_import objGetPlayer, 0x28
got_import diPrintf, 0x2C
got_import D_8008C950, 0x30
got_import bitTableGet, 0x34
got_import objGetGroup, 0x38
got_import bitTableSet, 0x3C
got_import hitAddExtraObject, 0x40
got_import objBlinkEyes, 0x44
got_import objUpdateJawSound, 0x48
got_import gDLL_curves, 0x4C
got_import joyMaskButtons, 0x50
got_import gDLL_animseq, 0x54
got_import gDLL_amseq2, 0x58
got_import gDLL_hud, 0x5C
got_import vec3fDistanceXZ, 0x60
got_import gDLL_gameplay, 0x64
got_import camGetActive, 0x68
got_import joyGetStickXAt, 0x6C
got_import joyGetStickYAt, 0x70
got_import joyGetPressedAt, 0x74
got_import joyGetButtonsAt, 0x78
got_import sqrtf, 0x7C
got_import gDLL_newlfx, 0x80
got_import curveMoveAdvance, 0x84
got_import arctan2f, 0x88
got_import sinCosF_A, 0x8C
got_import sinCosF_B, 0x90
got_import D_8008C958, 0x94
got_import objGetHit, 0x98
got_import mathRnd, 0x9C
got_import objStartJawSoundFrom, 0xA0
got_import gDLL_amsfx, 0xA4
got_import objDrawModel, 0xA8
got_import objGetAttachPoint, 0xAC
got_import objGetAttachPoints, 0xB0
got_import objRemoveFromGroup, 0xB4
got_import menuUnset, 0xB8
got_import gDLL_partfx, 0xBC
got_import joyGetPressed, 0xC0
got_import hitLinesMove, 0xC4
got_import mtxfFromTransform, 0xC8
got_import mtxfTransformPoint, 0xCC
got_import objGetAttachMatrix, 0xD0
got_import objGetDefPoint, 0xD4
got_import mtxfMulAffine, 0xD8
got_import objSetNextMatrix, 0xDC
got_import dllLoad, 0xE0
got_import dllFree, 0xE4
got_import objSetAnim, 0xE8
got_import objSetBlendTime, 0xEC
got_import objCalcAnimSpeed, 0xF0
got_import objFindJoint, 0xF4
got_import gDLL_subtitles, 0xF8
got_import envLightFxStart, 0xFC
dll_gp_relocs
    .word DR_EarthWarrior_fillStateTable
    .word DR_EarthWarrior_ctor
    .word DR_EarthWarrior_setup
    .word DR_EarthWarrior_control
    .word DR_EarthWarrior_unloadFarFromPlayer
    .word DR_EarthWarrior_runStates
    .word DR_EarthWarrior_update
    .word DR_EarthWarrior_print
    .word DR_EarthWarrior_free
    .word DR_EarthWarrior_footSteps
    .word DR_EarthWarrior_checkDismount
    .word DR_EarthWarrior_getCameraFocus
    .word DR_EarthWarrior_setRideState
    .word DR_EarthWarrior_getSteerLean
    .word DR_EarthWarrior_getRiderAnimSpeed
    .word DR_EarthWarrior_applyRiderMatrix
    .word DR_EarthWarrior_seqCallback
    .word DR_EarthWarrior_stopMoving
    .word DR_EarthWarrior_stateStand
    .word DR_EarthWarrior_stateCollapsed
    .word DR_EarthWarrior_stateTurn
    .word DR_EarthWarrior_stateWalk
    .word DR_EarthWarrior_stateAttack
    .word DR_EarthWarrior_stateHurt
    .word DR_EarthWarrior_stateWaitAtPathEnd
    .word DR_EarthWarrior_turnHead
    .word DR_EarthWarrior_pathCommand
    .word DR_EarthWarrior_addEnergy
dll_data_relocs
dll_got_end

dll_text

# called by ctor: writes the 8 state functions into the table
glabel DR_EarthWarrior_fillStateTable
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
/* 003C */ addiu  $t6, $t6, %lo(DR_EarthWarrior_stateStart)
/* 0040 */ addiu  $t7, $t7, %lo(DR_EarthWarrior_stateStand)
/* 0044 */ addiu  $t8, $t8, %lo(DR_EarthWarrior_stateCollapsed)
/* 0048 */ addiu  $t9, $t9, %lo(DR_EarthWarrior_stateTurn)
/* 004C */ addiu  $t0, $t0, %lo(DR_EarthWarrior_stateWalk)
/* 0050 */ addiu  $t1, $t1, %lo(DR_EarthWarrior_stateAttack)
/* 0054 */ addiu  $t2, $t2, %lo(DR_EarthWarrior_stateHurt)
/* 0058 */ addiu  $t3, $t3, %lo(DR_EarthWarrior_stateWaitAtPathEnd)
/* 005C */ sw     $t6, 0x0($v0)
/* 0060 */ sw     $t7, 0x4($v0)
/* 0064 */ sw     $t8, 0x8($v0)
/* 0068 */ sw     $t9, 0xC($v0)
/* 006C */ sw     $t0, 0x10($v0)
/* 0070 */ sw     $t1, 0x14($v0)
/* 0074 */ sw     $t2, 0x18($v0)
/* 0078 */ sw     $t3, 0x1C($v0)
/* 007C */ addiu  $t4, $t4, %lo(DR_EarthWarrior_emptyState)
/* 0080 */ sw     $t4, %lo(bss_20)($at)
/* 0084 */ jr     $ra
/* 0088 */ nop

glabel DR_EarthWarrior_ctor
/* 008C */ lui    $gp, 0x0
/* 0090 */ ori    $gp, $gp, 0x0
/* 0094 */ nop
/* 0098 */ addiu  $sp, $sp, -0x20
/* 009C */ sw     $ra, 0x1C($sp)
/* 00A0 */ sw     $gp, 0x18($sp)
/* 00A4 */ sw     $a0, 0x20($sp)
/* 00A8 */ lw     $t9, GOT_text($gp)
/* 00AC */ addiu  $t9, $t9, %lo(DR_EarthWarrior_fillStateTable)
/* 00B0 */ jalr   $t9
/* 00B4 */ nop
/* 00B8 */ lw     $gp, 0x18($sp)
/* 00BC */ lw     $ra, 0x1C($sp)
/* 00C0 */ addiu  $sp, $sp, 0x20
/* 00C4 */ jr     $ra
/* 00C8 */ nop

glabel DR_EarthWarrior_dtor
/* 00CC */ sw     $a0, 0x0($sp)
/* 00D0 */ jr     $ra
/* 00D4 */ nop

# export 0
glabel DR_EarthWarrior_setup
/* 00D8 */ lui    $gp, 0x0
/* 00DC */ ori    $gp, $gp, 0x0
/* 00E0 */ nop
/* 00E4 */ addiu  $sp, $sp, -0x60
/* 00E8 */ sw     $s1, 0x20($sp)
/* 00EC */ or     $s1, $a0, $zero
/* 00F0 */ sw     $ra, 0x2C($sp)
/* 00F4 */ sw     $gp, 0x28($sp)
/* 00F8 */ sw     $s2, 0x24($sp)
/* 00FC */ sw     $s0, 0x1C($sp)
/* 0100 */ sw     $a1, 0x64($sp)
/* 0104 */ sw     $a2, 0x68($sp)
/* 0108 */ lw     $t6, GOT_data($gp)
/* 010C */ lw     $t8, GOT_data($gp)
/* 0110 */ addiu  $t7, $sp, 0x44
/* 0114 */ lw     $t6, %lo(data_E8)($t6)
/* 0118 */ addiu  $t8, $t8, %lo(data_EC)
/* 011C */ lw     $t3, GOT_data($gp)
/* 0120 */ sw     $t6, 0x50($sp)
/* 0124 */ lw     $at, 0x0($t8)
/* 0128 */ lw     $t1, 0x4($t8)
/* 012C */ addiu  $t3, $t3, %lo(data_F8)
/* 0130 */ sw     $at, 0x0($t7)
/* 0134 */ lhu    $at, 0x8($t8)
/* 0138 */ sw     $t1, 0x4($t7)
/* 013C */ addiu  $t2, $sp, 0x38
/* 0140 */ sh     $at, 0x8($t7)
/* 0144 */ lw     $at, 0x0($t3)
/* 0148 */ lw     $t6, 0x4($t3)
/* 014C */ lw     $t8, GOT_text($gp)
/* 0150 */ sw     $at, 0x0($t2)
/* 0154 */ lhu    $at, 0x8($t3)
/* 0158 */ sw     $t6, 0x4($t2)
/* 015C */ addiu  $t8, $t8, %lo(DR_EarthWarrior_seqCallback)
/* 0160 */ sh     $at, 0x8($t2)
/* 0164 */ lw     $t0, 0x64($sp)
/* 0168 */ or     $a0, $s1, $zero
/* 016C */ addiu  $a1, $zero, 0xB
/* 0170 */ lb     $t9, 0x18($t0)
/* 0174 */ sw     $t8, 0xBC($s1)
/* 0178 */ sll    $t7, $t9, 8
/* 017C */ sh     $t7, 0x0($s1)
/* 0180 */ lw     $t9, GOT_objAddToGroup($gp)
/* 0184 */ jalr   $t9
/* 0188 */ nop
/* 018C */ lw     $t1, 0x64($sp)
/* 0190 */ lw     $s0, 0xB8($s1)
/* 0194 */ lw     $gp, 0x28($sp)
/* 0198 */ lb     $t5, 0x19($t1)
/* 019C */ addiu  $t4, $zero, 0x5
/* 01A0 */ addiu  $t2, $zero, -0x1
/* 01A4 */ sh     $t4, 0xA52($s0)
/* 01A8 */ sb     $t2, 0xA62($s0)
/* 01AC */ sb     $t5, 0xA5C($s0)
/* 01B0 */ lw     $v0, 0x64($s1)
/* 01B4 */ beqz   $v0, .L1E0
/* 01B8 */ nop
/* 01BC */ lw     $t3, 0x30($v0)
/* 01C0 */ lw     $at, GOT_ro($gp)
/* 01C4 */ ori    $t6, $t3, 0xA10
/* 01C8 */ sw     $t6, 0x30($v0)
/* 01CC */ lw     $v0, 0x64($s1)
/* 01D0 */ lwc1   $f6, %lo(ro_24)($at)
/* 01D4 */ lwc1   $f4, 0x0($v0)
/* 01D8 */ mul.s  $f8, $f4, $f6
/* 01DC */ swc1   $f8, 0x2C($v0)
.L1E0:
/* 01E0 */ lw     $t0, GOT_gDLL_objfsa($gp)
/* 01E4 */ or     $a0, $s1, $zero
/* 01E8 */ or     $a1, $s0, $zero
/* 01EC */ lw     $t0, 0x0($t0)
/* 01F0 */ addiu  $a2, $zero, 0x8
/* 01F4 */ addiu  $a3, $zero, 0x1
/* 01F8 */ lw     $t9, 0x0($t0)
/* 01FC */ lw     $t9, 0x4($t9)  # gDLL_objfsa[0]
/* 0200 */ jalr   $t9
/* 0204 */ nop
/* 0208 */ lw     $gp, 0x28($sp)
/* 020C */ addiu  $s2, $s0, 0x4
/* 0210 */ lui    $a1, 0x600
/* 0214 */ lw     $at, GOT_ro($gp)
/* 0218 */ lw     $t7, GOT_gDLL_objcollide($gp)
/* 021C */ ori    $a1, $a1, 0x4
/* 0220 */ lwc1   $f10, %lo(ro_28)($at)
/* 0224 */ sb     $zero, 0x25B($s0)
/* 0228 */ or     $a0, $s2, $zero
/* 022C */ swc1   $f10, 0x29C($s0)
/* 0230 */ lw     $t7, 0x0($t7)
/* 0234 */ or     $a2, $zero, $zero
/* 0238 */ or     $a3, $zero, $zero
/* 023C */ lw     $t8, 0x0($t7)
/* 0240 */ lw     $t9, 0x4($t8)  # gDLL_objcollide[0]
/* 0244 */ jalr   $t9
/* 0248 */ nop
/* 024C */ lw     $gp, 0x28($sp)
/* 0250 */ addiu  $t1, $zero, 0x8
/* 0254 */ sw     $t1, 0x10($sp)
/* 0258 */ lw     $t5, GOT_gDLL_objcollide($gp)
/* 025C */ lw     $a2, GOT_data($gp)
/* 0260 */ lw     $a3, GOT_data($gp)
/* 0264 */ lw     $t5, 0x0($t5)
/* 0268 */ or     $a0, $s2, $zero
/* 026C */ addiu  $a1, $zero, 0x2
/* 0270 */ lw     $t4, 0x0($t5)
/* 0274 */ addiu  $a2, $a2, %lo(data_70)
/* 0278 */ addiu  $a3, $a3, %lo(data_88)
/* 027C */ lw     $t9, 0x8($t4)  # gDLL_objcollide[1]
/* 0280 */ jalr   $t9
/* 0284 */ nop
/* 0288 */ lw     $gp, 0x28($sp)
/* 028C */ addiu  $t2, $sp, 0x50
/* 0290 */ sw     $t2, 0x10($sp)
/* 0294 */ lw     $t3, GOT_gDLL_objcollide($gp)
/* 0298 */ lw     $a2, GOT_data($gp)
/* 029C */ lw     $a3, GOT_data($gp)
/* 02A0 */ lw     $t3, 0x0($t3)
/* 02A4 */ or     $a0, $s2, $zero
/* 02A8 */ addiu  $a1, $zero, 0x4
/* 02AC */ lw     $t6, 0x0($t3)
/* 02B0 */ addiu  $a2, $a2, %lo(data_30)
/* 02B4 */ addiu  $a3, $a3, %lo(data_60)
/* 02B8 */ lw     $t9, 0xC($t6)  # gDLL_objcollide[2]
/* 02BC */ jalr   $t9
/* 02C0 */ nop
/* 02C4 */ lw     $gp, 0x28($sp)
/* 02C8 */ or     $a0, $s1, $zero
/* 02CC */ or     $a1, $s2, $zero
/* 02D0 */ lw     $t0, GOT_gDLL_objcollide($gp)
/* 02D4 */ lw     $t0, 0x0($t0)
/* 02D8 */ lw     $t7, 0x0($t0)
/* 02DC */ lw     $t9, 0x20($t7)  # gDLL_objcollide[7]
/* 02E0 */ jalr   $t9
/* 02E4 */ nop
/* 02E8 */ lw     $gp, 0x28($sp)
/* 02EC */ or     $a0, $s1, $zero
/* 02F0 */ lw     $t9, GOT_objHitsOn($gp)
/* 02F4 */ jalr   $t9
/* 02F8 */ nop
/* 02FC */ lw     $gp, 0x28($sp)
/* 0300 */ addiu  $a0, $zero, 0x35
/* 0304 */ lw     $t9, GOT_menuSet($gp)
/* 0308 */ jalr   $t9
/* 030C */ nop
/* 0310 */ lw     $gp, 0x28($sp)
/* 0314 */ addiu  $t8, $zero, 0x2
/* 0318 */ sw     $t8, 0x10($sp)
/* 031C */ lw     $t1, GOT_D_8008CA24($gp)
/* 0320 */ addiu  $s2, $s0, 0x3B8
/* 0324 */ or     $a1, $s2, $zero
/* 0328 */ lw     $t1, 0x4($t1)
/* 032C */ or     $a0, $s1, $zero
/* 0330 */ addiu  $a2, $zero, -0x11C7
/* 0334 */ lw     $t5, 0x0($t1)
/* 0338 */ addiu  $a3, $zero, 0x1555
/* 033C */ lw     $t9, 0xC($t5)
/* 0340 */ jalr   $t9
/* 0344 */ nop
/* 0348 */ lw     $gp, 0x28($sp)
/* 034C */ or     $a0, $s2, $zero
/* 0350 */ addiu  $a1, $zero, 0x12C
/* 0354 */ lw     $s1, GOT_D_8008CA24($gp)
/* 0358 */ addiu  $a2, $zero, 0x78
/* 035C */ lw     $t4, 0x4($s1)
/* 0360 */ lw     $t2, 0x0($t4)
/* 0364 */ lw     $t9, 0x18($t2)
/* 0368 */ jalr   $t9
/* 036C */ nop
/* 0370 */ lw     $t3, 0x4($s1)
/* 0374 */ lw     $gp, 0x28($sp)
/* 0378 */ or     $a0, $s2, $zero
/* 037C */ lw     $t6, 0x0($t3)
/* 0380 */ addiu  $a1, $sp, 0x38
/* 0384 */ addiu  $a2, $sp, 0x44
/* 0388 */ lw     $t9, 0x1C($t6)
/* 038C */ addiu  $a3, $zero, 0x2
/* 0390 */ jalr   $t9
/* 0394 */ nop
/* 0398 */ lw     $t0, 0x64($sp)
/* 039C */ addiu  $v0, $zero, 0x1
/* 03A0 */ lw     $gp, 0x28($sp)
/* 03A4 */ lb     $t7, 0x19($t0)
/* 03A8 */ bnel   $v0, $t7, .L3D4
/* 03AC */ lbu    $t6, 0xA60($s0)
/* 03B0 */ lhu    $t8, 0xA58($s0)
/* 03B4 */ lbu    $t4, 0xA60($s0)
/* 03B8 */ sh     $v0, 0xA56($s0)
/* 03BC */ ori    $t1, $t8, 0x100
/* 03C0 */ ori    $t2, $t4, 0x40
/* 03C4 */ sh     $t1, 0xA58($s0)
/* 03C8 */ b      .L3E8
/* 03CC */ sb     $t2, 0xA60($s0)
/* 03D0 */ lbu    $t6, 0xA60($s0)
.L3D4:
/* 03D4 */ addiu  $t3, $zero, 0x5
/* 03D8 */ sh     $t3, 0xA56($s0)
/* 03DC */ andi   $t9, $t6, 0xFFF7
/* 03E0 */ ori    $t0, $t9, 0x8
/* 03E4 */ sb     $t0, 0xA60($s0)
.L3E8:
/* 03E8 */ addiu  $t7, $zero, 0x1E
/* 03EC */ sb     $t7, 0xA61($s0)
/* 03F0 */ lw     $ra, 0x2C($sp)
/* 03F4 */ lw     $s0, 0x1C($sp)
/* 03F8 */ lw     $s1, 0x20($sp)
/* 03FC */ lw     $s2, 0x24($sp)
/* 0400 */ jr     $ra
/* 0404 */ addiu  $sp, $sp, 0x60

# export 1
glabel DR_EarthWarrior_control
/* 0408 */ lui    $gp, 0x0
/* 040C */ ori    $gp, $gp, 0x0
/* 0410 */ nop
/* 0414 */ addiu  $sp, $sp, -0x58
/* 0418 */ sw     $s1, 0x24($sp)
/* 041C */ or     $s1, $a0, $zero
/* 0420 */ sw     $ra, 0x2C($sp)
/* 0424 */ sw     $gp, 0x28($sp)
/* 0428 */ sw     $s0, 0x20($sp)
/* 042C */ lw     $v0, 0xB8($s1)
/* 0430 */ lw     $t9, GOT_objGetPlayer($gp)
/* 0434 */ addiu  $t6, $zero, 0x1
/* 0438 */ sw     $t6, 0x4C($sp)
/* 043C */ or     $s0, $v0, $zero
/* 0440 */ jalr   $t9
/* 0444 */ sw     $v0, 0x50($sp)
/* 0448 */ lw     $gp, 0x28($sp)
/* 044C */ sw     $v0, 0x48($sp)
/* 0450 */ addiu  $t7, $zero, 0x5
/* 0454 */ sh     $t7, 0xA52($s0)
/* 0458 */ lw     $t9, GOT_diPrintf($gp)
/* 045C */ lw     $a0, GOT_ro($gp)
/* 0460 */ lh     $a1, 0xA56($s0)
/* 0464 */ jalr   $t9
/* 0468 */ addiu  $a0, $a0, %lo(ro_0)
/* 046C */ lbu    $t8, 0xAF($s1)
/* 0470 */ addiu  $at, $zero, -0x9
/* 0474 */ lw     $gp, 0x28($sp)
/* 0478 */ and    $t9, $t8, $at
/* 047C */ sb     $t9, 0xAF($s1)
/* 0480 */ lbu    $t0, 0xA5A($s0)
/* 0484 */ addiu  $at, $zero, 0x2
/* 0488 */ bne    $t0, $at, .L508
/* 048C */ ori    $t2, $t9, 0x8
/* 0490 */ sb     $t2, 0xAF($s1)
/* 0494 */ lw     $t4, 0x50($sp)
/* 0498 */ addiu  $t3, $zero, 0x1
/* 049C */ addiu  $v0, $zero, 0xF4
/* 04A0 */ sb     $t3, 0x25B($t4)
/* 04A4 */ lw     $t5, 0x54($s1)
/* 04A8 */ lw     $t7, GOT_D_8008C950($gp)
/* 04AC */ or     $a2, $zero, $zero
/* 04B0 */ sb     $v0, 0x5B($t5)
/* 04B4 */ lw     $t6, 0x54($s1)
/* 04B8 */ sb     $v0, 0x5C($t6)
/* 04BC */ lbu    $t7, 0x0($t7)
/* 04C0 */ blez   $t7, .L614
/* 04C4 */ nop
.L4C8:
/* 04C8 */ lw     $t9, GOT_text($gp)
/* 04CC */ or     $a0, $s1, $zero
/* 04D0 */ addiu  $a1, $zero, 0x1
/* 04D4 */ addiu  $t9, $t9, %lo(DR_EarthWarrior_runStates)
/* 04D8 */ jalr   $t9
/* 04DC */ sw     $a2, 0x44($sp)
/* 04E0 */ lw     $gp, 0x28($sp)
/* 04E4 */ lw     $a2, 0x44($sp)
/* 04E8 */ lw     $t8, GOT_D_8008C950($gp)
/* 04EC */ addiu  $a2, $a2, 0x1
/* 04F0 */ lbu    $t8, 0x0($t8)
/* 04F4 */ slt    $at, $a2, $t8
/* 04F8 */ bnez   $at, .L4C8
/* 04FC */ nop
/* 0500 */ b      .L614
/* 0504 */ nop
.L508:
/* 0508 */ lhu    $t9, 0xA58($s0)
/* 050C */ andi   $t0, $t9, 0x20
/* 0510 */ bnel   $t0, $zero, .L5B8
/* 0514 */ lw     $t6, 0x50($sp)
/* 0518 */ lw     $t9, GOT_bitTableGet($gp)
/* 051C */ addiu  $a0, $zero, 0x628
/* 0520 */ jalr   $t9
/* 0524 */ nop
/* 0528 */ bnez   $v0, .L5B4
/* 052C */ lw     $gp, 0x28($sp)
/* 0530 */ lbu    $t1, 0xAF($s1)
/* 0534 */ addiu  $a0, $zero, 0x4
/* 0538 */ addiu  $a1, $sp, 0x40
/* 053C */ ori    $t2, $t1, 0x8
/* 0540 */ sb     $t2, 0xAF($s1)
/* 0544 */ lw     $t9, GOT_objGetGroup($gp)
/* 0548 */ jalr   $t9
/* 054C */ nop
/* 0550 */ lw     $gp, 0x28($sp)
/* 0554 */ lw     $a1, 0x40($sp)
/* 0558 */ lw     $t9, GOT_diPrintf($gp)
/* 055C */ lw     $a0, GOT_ro($gp)
/* 0560 */ jalr   $t9
/* 0564 */ addiu  $a0, $a0, %lo(ro_18)
/* 0568 */ lw     $t3, 0x40($sp)
/* 056C */ lw     $gp, 0x28($sp)
/* 0570 */ bnel   $t3, $zero, .L5B8
/* 0574 */ lw     $t6, 0x50($sp)
/* 0578 */ lw     $t9, GOT_bitTableGet($gp)
/* 057C */ addiu  $a0, $zero, 0x789
/* 0580 */ jalr   $t9
/* 0584 */ nop
/* 0588 */ addiu  $at, $zero, 0x3
/* 058C */ bne    $v0, $at, .L5B4
/* 0590 */ lw     $gp, 0x28($sp)
/* 0594 */ lw     $t9, GOT_bitTableSet($gp)
/* 0598 */ addiu  $a0, $zero, 0x628
/* 059C */ addiu  $a1, $zero, 0x1
/* 05A0 */ jalr   $t9
/* 05A4 */ nop
/* 05A8 */ lw     $gp, 0x28($sp)
/* 05AC */ addiu  $t4, $zero, 0x9
/* 05B0 */ sb     $t4, 0xA62($s0)
.L5B4:
/* 05B4 */ lw     $t6, 0x50($sp)
.L5B8:
/* 05B8 */ lw     $t7, GOT_gDLL_objcollide($gp)
/* 05BC */ addiu  $t5, $zero, 0x1
/* 05C0 */ sb     $t5, 0x25B($t6)
/* 05C4 */ lw     $t7, 0x0($t7)
/* 05C8 */ or     $a0, $s1, $zero
/* 05CC */ addiu  $a1, $t6, 0x4
/* 05D0 */ lw     $t8, 0x0($t7)
/* 05D4 */ lw     $t9, 0x20($t8)  # gDLL_objcollide[7]
/* 05D8 */ jalr   $t9
/* 05DC */ nop
/* 05E0 */ lw     $t0, 0x54($s1)
/* 05E4 */ lw     $gp, 0x28($sp)
/* 05E8 */ or     $a0, $s1, $zero
/* 05EC */ sb     $zero, 0x5B($t0)
/* 05F0 */ lw     $t1, 0x54($s1)
/* 05F4 */ lw     $t9, GOT_text($gp)
/* 05F8 */ lw     $a1, GOT_D_8008C950($gp)
/* 05FC */ sb     $zero, 0x5C($t1)
/* 0600 */ addiu  $t9, $t9, %lo(DR_EarthWarrior_runStates)
/* 0604 */ addiu  $a2, $zero, -0x1
/* 0608 */ jalr   $t9
/* 060C */ lbu    $a1, 0x0($a1)
/* 0610 */ lw     $gp, 0x28($sp)
.L614:
/* 0614 */ lw     $t9, GOT_hitAddExtraObject($gp)
/* 0618 */ or     $a0, $s1, $zero
/* 061C */ jalr   $t9
/* 0620 */ nop
/* 0624 */ lw     $gp, 0x28($sp)
/* 0628 */ or     $a0, $s1, $zero
/* 062C */ addiu  $a1, $s0, 0x370
/* 0630 */ lw     $t9, GOT_objBlinkEyes($gp)
/* 0634 */ jalr   $t9
/* 0638 */ nop
/* 063C */ lw     $gp, 0x28($sp)
/* 0640 */ or     $a0, $s1, $zero
/* 0644 */ addiu  $a1, $s0, 0x394
/* 0648 */ lw     $t9, GOT_objUpdateJawSound($gp)
/* 064C */ jalr   $t9
/* 0650 */ nop
/* 0654 */ lhu    $t2, 0xA58($s0)
/* 0658 */ lw     $gp, 0x28($sp)
/* 065C */ andi   $t3, $t2, 0x20
/* 0660 */ bnel   $t3, $zero, .L6BC
/* 0664 */ lhu    $t8, 0xA58($s0)
/* 0668 */ lw     $t9, GOT_bitTableGet($gp)
/* 066C */ addiu  $a0, $zero, 0x5FE
/* 0670 */ jalr   $t9
/* 0674 */ nop
/* 0678 */ beqz   $v0, .L6B8
/* 067C */ lw     $gp, 0x28($sp)
/* 0680 */ lh     $t4, 0xA56($s0)
/* 0684 */ blezl  $t4, .L6BC
/* 0688 */ lhu    $t8, 0xA58($s0)
/* 068C */ lw     $t9, GOT_bitTableSet($gp)
/* 0690 */ addiu  $a0, $zero, 0x654
/* 0694 */ addiu  $a1, $zero, 0x1
/* 0698 */ jalr   $t9
/* 069C */ nop
/* 06A0 */ lbu    $t6, 0xA60($s0)
/* 06A4 */ lw     $gp, 0x28($sp)
/* 06A8 */ addiu  $t5, $zero, 0x2
/* 06AC */ andi   $t7, $t6, 0xFFBF
/* 06B0 */ sb     $t5, 0xA62($s0)
/* 06B4 */ sb     $t7, 0xA60($s0)
.L6B8:
/* 06B8 */ lhu    $t8, 0xA58($s0)
.L6BC:
/* 06BC */ andi   $t9, $t8, 0x20
/* 06C0 */ bnez   $t9, .L73C
/* 06C4 */ nop
/* 06C8 */ lw     $t9, GOT_bitTableGet($gp)
/* 06CC */ addiu  $a0, $zero, 0x655
/* 06D0 */ jalr   $t9
/* 06D4 */ nop
/* 06D8 */ beqz   $v0, .L73C
/* 06DC */ lw     $gp, 0x28($sp)
/* 06E0 */ lhu    $t0, 0xA58($s0)
/* 06E4 */ lbu    $t5, 0x861($s0)
/* 06E8 */ lw     $t8, GOT_gDLL_curves($gp)
/* 06EC */ ori    $t3, $t0, 0x40
/* 06F0 */ sh     $t3, 0xA58($s0)
/* 06F4 */ addiu  $t2, $zero, 0x2
/* 06F8 */ ori    $t4, $t3, 0x20
/* 06FC */ ori    $t6, $t5, 0x2
/* 0700 */ sb     $t2, 0xA62($s0)
/* 0704 */ sh     $t4, 0xA58($s0)
/* 0708 */ sb     $t6, 0x861($s0)
/* 070C */ lw     $t8, 0x0($t8)
/* 0710 */ addiu  $t7, $zero, -0x1
/* 0714 */ sw     $t7, 0x10($sp)
/* 0718 */ lw     $t9, 0x0($t8)
/* 071C */ addiu  $a0, $s0, 0x870
/* 0720 */ or     $a1, $s1, $zero
/* 0724 */ lw     $t9, 0x8C($t9)  # gDLL_curves[34]
/* 0728 */ lui    $a2, 0x447A
/* 072C */ addiu  $a3, $sp, 0x4C
/* 0730 */ jalr   $t9
/* 0734 */ nop
/* 0738 */ lw     $gp, 0x28($sp)
.L73C:
/* 073C */ lw     $t0, GOT_D_8008CA24($gp)
/* 0740 */ or     $a0, $s1, $zero
/* 0744 */ addiu  $a1, $s0, 0x3B8
/* 0748 */ lw     $t0, 0x4($t0)
/* 074C */ lw     $t1, 0x0($t0)
/* 0750 */ lw     $t9, 0x4($t1)
/* 0754 */ jalr   $t9
/* 0758 */ nop
/* 075C */ lbu    $t2, 0xA60($s0)
/* 0760 */ lw     $gp, 0x28($sp)
/* 0764 */ andi   $t3, $t2, 0xFFEF
/* 0768 */ sb     $t3, 0xA60($s0)
/* 076C */ lbu    $t4, 0xAF($s1)
/* 0770 */ ori    $t8, $t3, 0x10
/* 0774 */ andi   $t5, $t4, 0x1
/* 0778 */ beql   $t5, $zero, .LA44
/* 077C */ lb     $t8, 0xA61($s0)
/* 0780 */ sb     $t8, 0xA60($s0)
/* 0784 */ lw     $v0, 0xA60($s0)
/* 0788 */ sll    $t1, $v0, 3
/* 078C */ bgez   $t1, .L8B8
/* 0790 */ sll    $t2, $v0, 4
/* 0794 */ bgez   $t2, .L8B8
/* 0798 */ nop
/* 079C */ lw     $t9, GOT_joyMaskButtons($gp)
/* 07A0 */ or     $a0, $zero, $zero
/* 07A4 */ ori    $a1, $zero, 0x8000
/* 07A8 */ jalr   $t9
/* 07AC */ nop
/* 07B0 */ lw     $t4, 0x48($sp)
/* 07B4 */ lh     $t3, 0x0($s1)
/* 07B8 */ ori    $at, $zero, 0x8001
/* 07BC */ lh     $t6, 0x0($t4)
/* 07C0 */ lw     $gp, 0x28($sp)
/* 07C4 */ subu   $v0, $t3, $t6
/* 07C8 */ sll    $t7, $v0, 16
/* 07CC */ sra    $t8, $t7, 16
/* 07D0 */ slt    $at, $t8, $at
/* 07D4 */ bnez   $at, .L7F0
/* 07D8 */ or     $v0, $t8, $zero
/* 07DC */ lui    $at, 0xFFFF
/* 07E0 */ ori    $at, $at, 0x1
/* 07E4 */ addu   $v0, $t8, $at
/* 07E8 */ sll    $t0, $v0, 16
/* 07EC */ sra    $v0, $t0, 16
.L7F0:
/* 07F0 */ slti   $at, $v0, -0x8000
/* 07F4 */ beqz   $at, .L808
/* 07F8 */ ori    $at, $zero, 0xFFFF
/* 07FC */ addu   $v0, $v0, $at
/* 0800 */ sll    $t9, $v0, 16
/* 0804 */ sra    $v0, $t9, 16
.L808:
/* 0808 */ blez   $v0, .L840
/* 080C */ nop
/* 0810 */ lw     $t4, GOT_gDLL_animseq($gp)
/* 0814 */ sb     $zero, 0xA5F($s0)
/* 0818 */ addiu  $a0, $zero, 0x5
/* 081C */ lw     $t4, 0x0($t4)
/* 0820 */ or     $a1, $s1, $zero
/* 0824 */ addiu  $a2, $zero, -0x1
/* 0828 */ lw     $t5, 0x0($t4)
/* 082C */ lw     $t9, 0x48($t5)  # gDLL_animseq[17]
/* 0830 */ jalr   $t9
/* 0834 */ nop
/* 0838 */ b      .L870
/* 083C */ lw     $gp, 0x28($sp)
.L840:
/* 0840 */ lw     $t6, GOT_gDLL_animseq($gp)
/* 0844 */ addiu  $t3, $zero, 0x1
/* 0848 */ sb     $t3, 0xA5F($s0)
/* 084C */ lw     $t6, 0x0($t6)
/* 0850 */ addiu  $a0, $zero, 0x6
/* 0854 */ or     $a1, $s1, $zero
/* 0858 */ lw     $t7, 0x0($t6)
/* 085C */ addiu  $a2, $zero, -0x1
/* 0860 */ lw     $t9, 0x48($t7)  # gDLL_animseq[17]
/* 0864 */ jalr   $t9
/* 0868 */ nop
/* 086C */ lw     $gp, 0x28($sp)
.L870:
/* 0870 */ lw     $t8, GOT_gDLL_amseq2($gp)
/* 0874 */ sw     $zero, 0x10($sp)
/* 0878 */ or     $a0, $s1, $zero
/* 087C */ lw     $t8, 0x0($t8)
/* 0880 */ addiu  $a1, $zero, 0xF9
/* 0884 */ or     $a2, $zero, $zero
/* 0888 */ lw     $t0, 0x0($t8)
/* 088C */ or     $a3, $zero, $zero
/* 0890 */ lw     $t9, 0x4($t0)  # gDLL_amseq2[0]
/* 0894 */ jalr   $t9
/* 0898 */ nop
/* 089C */ lhu    $t1, 0xA58($s0)
/* 08A0 */ lbu    $t4, 0x861($s0)
/* 08A4 */ lw     $gp, 0x28($sp)
/* 08A8 */ ori    $t2, $t1, 0x4
/* 08AC */ ori    $t5, $t4, 0x1
/* 08B0 */ sh     $t2, 0xA58($s0)
/* 08B4 */ sb     $t5, 0x861($s0)
.L8B8:
/* 08B8 */ lw     $t3, GOT_gDLL_hud($gp)
/* 08BC */ addiu  $a0, $zero, 0xC1
/* 08C0 */ lw     $t3, 0x0($t3)
/* 08C4 */ lw     $t6, 0x0($t3)
/* 08C8 */ lw     $t9, 0x20($t6)  # gDLL_hud[7]
/* 08CC */ jalr   $t9
/* 08D0 */ nop
/* 08D4 */ beqz   $v0, .L9B0
/* 08D8 */ lw     $gp, 0x28($sp)
/* 08DC */ lw     $t7, 0x50($sp)
/* 08E0 */ addiu  $at, $zero, 0x2
/* 08E4 */ lh     $t8, 0x26C($t7)
/* 08E8 */ bne    $t8, $at, .L934
/* 08EC */ nop
/* 08F0 */ lw     $t0, GOT_gDLL_animseq($gp)
/* 08F4 */ or     $a0, $zero, $zero
/* 08F8 */ or     $a1, $s1, $zero
/* 08FC */ lw     $t0, 0x0($t0)
/* 0900 */ addiu  $a2, $zero, -0x1
/* 0904 */ lw     $t1, 0x0($t0)
/* 0908 */ lw     $t9, 0x48($t1)  # gDLL_animseq[17]
/* 090C */ jalr   $t9
/* 0910 */ nop
/* 0914 */ lw     $gp, 0x28($sp)
/* 0918 */ or     $a0, $zero, $zero
/* 091C */ ori    $a1, $zero, 0x8000
/* 0920 */ lw     $t9, GOT_joyMaskButtons($gp)
/* 0924 */ jalr   $t9
/* 0928 */ nop
/* 092C */ b      .L974
/* 0930 */ lw     $gp, 0x28($sp)
.L934:
/* 0934 */ lw     $t2, GOT_gDLL_animseq($gp)
/* 0938 */ addiu  $a0, $zero, 0x1
/* 093C */ or     $a1, $s1, $zero
/* 0940 */ lw     $t2, 0x0($t2)
/* 0944 */ addiu  $a2, $zero, -0x1
/* 0948 */ lw     $t4, 0x0($t2)
/* 094C */ lw     $t9, 0x48($t4)  # gDLL_animseq[17]
/* 0950 */ jalr   $t9
/* 0954 */ nop
/* 0958 */ lw     $gp, 0x28($sp)
/* 095C */ or     $a0, $zero, $zero
/* 0960 */ ori    $a1, $zero, 0x8000
/* 0964 */ lw     $t9, GOT_joyMaskButtons($gp)
/* 0968 */ jalr   $t9
/* 096C */ nop
/* 0970 */ lw     $gp, 0x28($sp)
.L974:
/* 0974 */ lh     $t5, 0xA56($s0)
/* 0978 */ addiu  $a0, $zero, 0xC1
/* 097C */ addiu  $t3, $t5, 0xC
/* 0980 */ sh     $t3, 0xA56($s0)
/* 0984 */ lw     $t9, GOT_bitTableGet($gp)
/* 0988 */ jalr   $t9
/* 098C */ nop
/* 0990 */ lw     $gp, 0x28($sp)
/* 0994 */ addiu  $a0, $zero, 0xC1
/* 0998 */ addiu  $a1, $v0, -0x1
/* 099C */ lw     $t9, GOT_bitTableSet($gp)
/* 09A0 */ jalr   $t9
/* 09A4 */ nop
/* 09A8 */ b      .LA40
/* 09AC */ lw     $gp, 0x28($sp)
.L9B0:
/* 09B0 */ lb     $t6, 0xA62($s0)
/* 09B4 */ addiu  $at, $zero, -0x1
/* 09B8 */ beql   $t6, $at, .LA44
/* 09BC */ lb     $t8, 0xA61($s0)
/* 09C0 */ lw     $t7, GOT_gDLL_hud($gp)
/* 09C4 */ lw     $t7, 0x0($t7)
/* 09C8 */ lw     $t8, 0x0($t7)
/* 09CC */ lw     $t9, 0x1C($t8)  # gDLL_hud[6]
/* 09D0 */ jalr   $t9
/* 09D4 */ nop
/* 09D8 */ bnez   $v0, .LA40
/* 09DC */ lw     $gp, 0x28($sp)
/* 09E0 */ lw     $t0, 0xA60($s0)
/* 09E4 */ sll    $t2, $t0, 4
/* 09E8 */ bltzl  $t2, .LA38
/* 09EC */ lbu    $t6, 0xA60($s0)
/* 09F0 */ lw     $t4, GOT_gDLL_animseq($gp)
/* 09F4 */ lb     $a0, 0xA62($s0)
/* 09F8 */ or     $a1, $s1, $zero
/* 09FC */ lw     $t4, 0x0($t4)
/* 0A00 */ addiu  $a2, $zero, -0x1
/* 0A04 */ lw     $t5, 0x0($t4)
/* 0A08 */ lw     $t9, 0x48($t5)  # gDLL_animseq[17]
/* 0A0C */ jalr   $t9
/* 0A10 */ nop
/* 0A14 */ lw     $gp, 0x28($sp)
/* 0A18 */ or     $a0, $zero, $zero
/* 0A1C */ ori    $a1, $zero, 0x8000
/* 0A20 */ lw     $t9, GOT_joyMaskButtons($gp)
/* 0A24 */ jalr   $t9
/* 0A28 */ nop
/* 0A2C */ b      .LA40
/* 0A30 */ lw     $gp, 0x28($sp)
/* 0A34 */ lbu    $t6, 0xA60($s0)
.LA38:
/* 0A38 */ ori    $t7, $t6, 0x10
/* 0A3C */ sb     $t7, 0xA60($s0)
.LA40:
/* 0A40 */ lb     $t8, 0xA61($s0)
.LA44:
/* 0A44 */ bnel   $t8, $zero, .LA80
/* 0A48 */ lb     $v0, 0xA61($s0)
/* 0A4C */ lw     $t9, GOT_bitTableGet($gp)
/* 0A50 */ addiu  $a0, $zero, 0x7B6
/* 0A54 */ jalr   $t9
/* 0A58 */ nop
/* 0A5C */ bnez   $v0, .LA7C
/* 0A60 */ lw     $gp, 0x28($sp)
/* 0A64 */ lw     $t9, GOT_text($gp)
/* 0A68 */ or     $a0, $s1, $zero
/* 0A6C */ addiu  $t9, $t9, %lo(DR_EarthWarrior_unloadFarFromPlayer)
/* 0A70 */ jalr   $t9
/* 0A74 */ nop
/* 0A78 */ lw     $gp, 0x28($sp)
.LA7C:
/* 0A7C */ lb     $v0, 0xA61($s0)
.LA80:
/* 0A80 */ beql   $v0, $zero, .LAAC
/* 0A84 */ lw     $ra, 0x2C($sp)
/* 0A88 */ lw     $t0, GOT_D_8008C950($gp)
/* 0A8C */ lbu    $t0, 0x0($t0)
/* 0A90 */ subu   $t1, $v0, $t0
/* 0A94 */ sb     $t1, 0xA61($s0)
/* 0A98 */ lb     $t2, 0xA61($s0)
/* 0A9C */ bgezl  $t2, .LAAC
/* 0AA0 */ lw     $ra, 0x2C($sp)
/* 0AA4 */ sb     $zero, 0xA61($s0)
/* 0AA8 */ lw     $ra, 0x2C($sp)
.LAAC:
/* 0AAC */ lw     $s0, 0x20($sp)
/* 0AB0 */ lw     $s1, 0x24($sp)
/* 0AB4 */ jr     $ra
/* 0AB8 */ addiu  $sp, $sp, 0x58

# player farther than 600: switches object group 2 of map 0x34 off
glabel DR_EarthWarrior_unloadFarFromPlayer
/* 0ABC */ lui    $gp, 0x0
/* 0AC0 */ ori    $gp, $gp, 0x0
/* 0AC4 */ nop
/* 0AC8 */ addiu  $sp, $sp, -0x20
/* 0ACC */ sw     $ra, 0x1C($sp)
/* 0AD0 */ sw     $gp, 0x18($sp)
/* 0AD4 */ sw     $a0, 0x20($sp)
/* 0AD8 */ lw     $t9, GOT_objGetPlayer($gp)
/* 0ADC */ jalr   $t9
/* 0AE0 */ nop
/* 0AE4 */ lw     $gp, 0x18($sp)
/* 0AE8 */ lw     $a1, 0x20($sp)
/* 0AEC */ addiu  $a0, $v0, 0x18
/* 0AF0 */ lw     $t9, GOT_vec3fDistanceXZ($gp)
/* 0AF4 */ addiu  $a1, $a1, 0x18
/* 0AF8 */ jalr   $t9
/* 0AFC */ nop
/* 0B00 */ lui    $at, 0x4416
/* 0B04 */ mtc1   $at, $f4
/* 0B08 */ lw     $gp, 0x18($sp)
/* 0B0C */ c.lt.s $f4, $f0
/* 0B10 */ nop
/* 0B14 */ bc1fl  .LB48
/* 0B18 */ lw     $ra, 0x1C($sp)
/* 0B1C */ lw     $t6, GOT_gDLL_gameplay($gp)
/* 0B20 */ addiu  $a0, $zero, 0x34
/* 0B24 */ addiu  $a1, $zero, 0x2
/* 0B28 */ lw     $t6, 0x0($t6)
/* 0B2C */ or     $a2, $zero, $zero
/* 0B30 */ lw     $t7, 0x0($t6)
/* 0B34 */ lw     $t9, 0x50($t7)  # gDLL_gameplay[19]
/* 0B38 */ jalr   $t9
/* 0B3C */ nop
/* 0B40 */ lw     $gp, 0x18($sp)
/* 0B44 */ lw     $ra, 0x1C($sp)
.LB48:
/* 0B48 */ addiu  $sp, $sp, 0x20
/* 0B4C */ jr     $ra
/* 0B50 */ nop

# input from the pad (ridden) or along its curve path, then runs objfsa
glabel DR_EarthWarrior_runStates
/* 0B54 */ lui    $gp, 0x0
/* 0B58 */ ori    $gp, $gp, 0x0
/* 0B5C */ nop
/* 0B60 */ addiu  $sp, $sp, -0x60
/* 0B64 */ sw     $ra, 0x24($sp)
/* 0B68 */ sw     $gp, 0x20($sp)
/* 0B6C */ sw     $s0, 0x1C($sp)
/* 0B70 */ sw     $a0, 0x60($sp)
/* 0B74 */ sw     $a1, 0x64($sp)
/* 0B78 */ sw     $a2, 0x68($sp)
/* 0B7C */ lw     $t9, GOT_objGetPlayer($gp)
/* 0B80 */ lui    $at, 0x4140
/* 0B84 */ mtc1   $at, $f4
/* 0B88 */ addiu  $t6, $zero, 0x1
/* 0B8C */ sw     $t6, 0x4C($sp)
/* 0B90 */ jalr   $t9
/* 0B94 */ swc1   $f4, 0x30($sp)
/* 0B98 */ lw     $a0, 0x68($sp)
/* 0B9C */ addiu  $at, $zero, -0x1
/* 0BA0 */ lw     $gp, 0x20($sp)
/* 0BA4 */ beq    $a0, $at, .LBC8
/* 0BA8 */ or     $v1, $v0, $zero
/* 0BAC */ lw     $t8, GOT_D_8008C950($gp)
/* 0BB0 */ addiu  $t7, $a0, 0x1
/* 0BB4 */ lbu    $t8, 0x0($t8)
/* 0BB8 */ xor    $t9, $t7, $t8
/* 0BBC */ sltiu  $t9, $t9, 0x1
/* 0BC0 */ b      .LBD0
/* 0BC4 */ sw     $t9, 0x50($sp)
.LBC8:
/* 0BC8 */ addiu  $t0, $zero, 0x1
/* 0BCC */ sw     $t0, 0x50($sp)
.LBD0:
/* 0BD0 */ lw     $t9, GOT_camGetActive($gp)
/* 0BD4 */ sw     $v1, 0x2C($sp)
/* 0BD8 */ jalr   $t9
/* 0BDC */ nop
/* 0BE0 */ lw     $t1, 0x60($sp)
/* 0BE4 */ sw     $v0, 0x54($sp)
/* 0BE8 */ lui    $at, 0xFFFF
/* 0BEC */ lw     $s0, 0xB8($t1)
/* 0BF0 */ ori    $at, $at, 0x7FFF
/* 0BF4 */ lw     $gp, 0x20($sp)
/* 0BF8 */ lw     $t2, 0x0($s0)
/* 0BFC */ lbu    $t4, 0xA5A($s0)
/* 0C00 */ lw     $v1, 0x2C($sp)
/* 0C04 */ and    $t3, $t2, $at
/* 0C08 */ addiu  $at, $zero, 0x2
/* 0C0C */ sb     $zero, 0x348($s0)
/* 0C10 */ bne    $t4, $at, .LCA8
/* 0C14 */ sw     $t3, 0x0($s0)
/* 0C18 */ lw     $t9, GOT_joyGetStickXAt($gp)
/* 0C1C */ or     $a0, $zero, $zero
/* 0C20 */ lw     $a1, 0x68($sp)
/* 0C24 */ jalr   $t9
/* 0C28 */ nop
/* 0C2C */ mtc1   $v0, $f6
/* 0C30 */ lw     $gp, 0x20($sp)
/* 0C34 */ or     $a0, $zero, $zero
/* 0C38 */ cvt.s.w $f8, $f6
/* 0C3C */ swc1   $f8, 0x288($s0)
/* 0C40 */ lw     $t9, GOT_joyGetStickYAt($gp)
/* 0C44 */ lw     $a1, 0x68($sp)
/* 0C48 */ jalr   $t9
/* 0C4C */ nop
/* 0C50 */ mtc1   $v0, $f10
/* 0C54 */ lw     $gp, 0x20($sp)
/* 0C58 */ or     $a0, $zero, $zero
/* 0C5C */ cvt.s.w $f16, $f10
/* 0C60 */ swc1   $f16, 0x284($s0)
/* 0C64 */ lw     $t9, GOT_joyGetPressedAt($gp)
/* 0C68 */ lw     $a1, 0x68($sp)
/* 0C6C */ jalr   $t9
/* 0C70 */ nop
/* 0C74 */ lw     $gp, 0x20($sp)
/* 0C78 */ sw     $v0, 0x310($s0)
/* 0C7C */ lw     $a1, 0x68($sp)
/* 0C80 */ lw     $t9, GOT_joyGetButtonsAt($gp)
/* 0C84 */ or     $a0, $zero, $zero
/* 0C88 */ jalr   $t9
/* 0C8C */ nop
/* 0C90 */ lw     $gp, 0x20($sp)
/* 0C94 */ sw     $v0, 0x30C($s0)
/* 0C98 */ lw     $t5, 0x54($sp)
/* 0C9C */ lh     $t6, 0x0($t5)
/* 0CA0 */ b      .LFD0
/* 0CA4 */ sh     $t6, 0x324($s0)
.LCA8:
/* 0CA8 */ lhu    $t7, 0xA58($s0)
/* 0CAC */ andi   $t8, $t7, 0x40
/* 0CB0 */ beql   $t8, $zero, .LFB8
/* 0CB4 */ mtc1   $zero, $f8
/* 0CB8 */ lbu    $t9, 0x861($s0)
/* 0CBC */ lbu    $t1, 0xA60($s0)
/* 0CC0 */ lwc1   $f18, 0x8D8($s0)
/* 0CC4 */ ori    $t0, $t9, 0x2
/* 0CC8 */ andi   $t2, $t1, 0xFFF7
/* 0CCC */ sb     $t0, 0x861($s0)
/* 0CD0 */ sb     $t2, 0xA60($s0)
/* 0CD4 */ lw     $t3, 0x60($sp)
/* 0CD8 */ lwc1   $f6, 0x8E0($s0)
/* 0CDC */ lw     $t9, GOT_sqrtf($gp)
/* 0CE0 */ lwc1   $f4, 0xC($t3)
/* 0CE4 */ lwc1   $f8, 0x14($t3)
/* 0CE8 */ sw     $v1, 0x2C($sp)
/* 0CEC */ sub.s  $f0, $f18, $f4
/* 0CF0 */ sub.s  $f14, $f6, $f8
/* 0CF4 */ mul.s  $f10, $f0, $f0
/* 0CF8 */ nop
/* 0CFC */ mul.s  $f16, $f14, $f14
/* 0D00 */ jalr   $t9
/* 0D04 */ add.s  $f12, $f10, $f16
/* 0D08 */ lhu    $t4, 0xA58($s0)
/* 0D0C */ lw     $gp, 0x20($sp)
/* 0D10 */ lw     $v1, 0x2C($sp)
/* 0D14 */ andi   $t5, $t4, 0x80
/* 0D18 */ beql   $t5, $zero, .LD7C
/* 0D1C */ addiu  $v0, $s0, 0x870
/* 0D20 */ lw     $t6, GOT_gDLL_newlfx($gp)
/* 0D24 */ sw     $v1, 0x2C($sp)
/* 0D28 */ lw     $a0, 0x60($sp)
/* 0D2C */ lw     $t6, 0x0($t6)
/* 0D30 */ lui    $a1, 0x4300
/* 0D34 */ addiu  $a0, $a0, 0xC
/* 0D38 */ lw     $t7, 0x0($t6)
/* 0D3C */ lw     $t9, 0x14($t7)  # gDLL_newlfx[4]
/* 0D40 */ jalr   $t9
/* 0D44 */ nop
/* 0D48 */ mtc1   $zero, $f18
/* 0D4C */ lw     $gp, 0x20($sp)
/* 0D50 */ lw     $v1, 0x2C($sp)
/* 0D54 */ c.lt.s $f0, $f18
/* 0D58 */ nop
/* 0D5C */ bc1tl  .LD78
/* 0D60 */ sw     $zero, 0x4C($sp)
/* 0D64 */ lhu    $t8, 0xB0($v1)
/* 0D68 */ andi   $t0, $t8, 0x1000
/* 0D6C */ beql   $t0, $zero, .LD7C
/* 0D70 */ addiu  $v0, $s0, 0x870
/* 0D74 */ sw     $zero, 0x4C($sp)
.LD78:
/* 0D78 */ addiu  $v0, $s0, 0x870
.LD7C:
/* 0D7C */ lwc1   $f4, 0x68($v0)
/* 0D80 */ lwc1   $f6, 0xC($v1)
/* 0D84 */ lwc1   $f8, 0x70($v0)
/* 0D88 */ lwc1   $f10, 0x14($v1)
/* 0D8C */ sub.s  $f0, $f4, $f6
/* 0D90 */ lw     $t9, GOT_sqrtf($gp)
/* 0D94 */ sw     $v0, 0x28($sp)
/* 0D98 */ sub.s  $f14, $f8, $f10
/* 0D9C */ mul.s  $f16, $f0, $f0
/* 0DA0 */ nop
/* 0DA4 */ mul.s  $f18, $f14, $f14
/* 0DA8 */ jalr   $t9
/* 0DAC */ add.s  $f12, $f16, $f18
/* 0DB0 */ lui    $at, 0x41B0
/* 0DB4 */ mtc1   $at, $f4
/* 0DB8 */ lw     $gp, 0x20($sp)
/* 0DBC */ c.lt.s $f0, $f4
/* 0DC0 */ nop
/* 0DC4 */ bc1fl  .LDD4
/* 0DC8 */ lw     $v0, 0x28($sp)
/* 0DCC */ sw     $zero, 0x4C($sp)
/* 0DD0 */ lw     $v0, 0x28($sp)
.LDD4:
/* 0DD4 */ lw     $v1, 0x60($sp)
/* 0DD8 */ lw     $t9, GOT_sqrtf($gp)
/* 0DDC */ lwc1   $f6, 0x68($v0)
/* 0DE0 */ lwc1   $f8, 0xC($v1)
/* 0DE4 */ lwc1   $f10, 0x70($v0)
/* 0DE8 */ lwc1   $f16, 0x14($v1)
/* 0DEC */ sub.s  $f0, $f6, $f8
/* 0DF0 */ sub.s  $f14, $f10, $f16
/* 0DF4 */ mul.s  $f18, $f0, $f0
/* 0DF8 */ nop
/* 0DFC */ mul.s  $f4, $f14, $f14
/* 0E00 */ jalr   $t9
/* 0E04 */ add.s  $f12, $f18, $f4
/* 0E08 */ lui    $at, 0x4248
/* 0E0C */ mtc1   $at, $f2
/* 0E10 */ lw     $gp, 0x20($sp)
/* 0E14 */ lw     $t1, 0x4C($sp)
/* 0E18 */ c.lt.s $f0, $f2
/* 0E1C */ nop
/* 0E20 */ bc1fl  .LEF8
/* 0E24 */ c.lt.s $f0, $f2
/* 0E28 */ beql   $t1, $zero, .LEF8
/* 0E2C */ c.lt.s $f0, $f2
/* 0E30 */ lw     $t9, GOT_curveMoveAdvance($gp)
/* 0E34 */ lui    $a1, 0x3F66
/* 0E38 */ ori    $a1, $a1, 0x6666
/* 0E3C */ jalr   $t9
/* 0E40 */ lw     $a0, 0x28($sp)
/* 0E44 */ bnez   $v0, .LE5C
/* 0E48 */ lw     $gp, 0x20($sp)
/* 0E4C */ lw     $t2, 0x28($sp)
/* 0E50 */ lw     $t3, 0x10($t2)
/* 0E54 */ beql   $t3, $zero, .LF20
/* 0E58 */ lw     $t5, 0x60($sp)
.LE5C:
/* 0E5C */ lw     $t4, 0x28($sp)
/* 0E60 */ lw     $t9, GOT_text($gp)
/* 0E64 */ lw     $a0, 0x60($sp)
/* 0E68 */ lw     $t5, 0xA0($t4)
/* 0E6C */ addiu  $t9, $t9, %lo(DR_EarthWarrior_pathCommand)
/* 0E70 */ jalr   $t9
/* 0E74 */ lbu    $a1, 0x18($t5)
/* 0E78 */ beqz   $v0, .LEE8
/* 0E7C */ lw     $gp, 0x20($sp)
/* 0E80 */ lw     $t6, GOT_gDLL_curves($gp)
/* 0E84 */ lw     $a0, 0x28($sp)
/* 0E88 */ lw     $t6, 0x0($t6)
/* 0E8C */ lw     $t7, 0x0($t6)
/* 0E90 */ lw     $t9, 0x90($t7)  # gDLL_curves[35]
/* 0E94 */ jalr   $t9
/* 0E98 */ nop
/* 0E9C */ beqz   $v0, .LF1C
/* 0EA0 */ lw     $gp, 0x20($sp)
/* 0EA4 */ lhu    $t8, 0xA58($s0)
/* 0EA8 */ lbu    $t1, 0x861($s0)
/* 0EAC */ lw     $t3, GOT_gDLL_objfsa($gp)
/* 0EB0 */ andi   $t0, $t8, 0xFEBF
/* 0EB4 */ andi   $t2, $t1, 0xFFFD
/* 0EB8 */ sh     $t0, 0xA58($s0)
/* 0EBC */ sb     $t2, 0x861($s0)
/* 0EC0 */ lw     $t3, 0x0($t3)
/* 0EC4 */ lw     $a0, 0x60($sp)
/* 0EC8 */ or     $a1, $s0, $zero
/* 0ECC */ lw     $t4, 0x0($t3)
/* 0ED0 */ addiu  $a2, $zero, 0x7
/* 0ED4 */ lw     $t9, 0x14($t4)  # gDLL_objfsa[4]
/* 0ED8 */ jalr   $t9
/* 0EDC */ nop
/* 0EE0 */ b      .LF1C
/* 0EE4 */ lw     $gp, 0x20($sp)
.LEE8:
/* 0EE8 */ mtc1   $zero, $f6
/* 0EEC */ b      .LF1C
/* 0EF0 */ swc1   $f6, 0x30($sp)
/* 0EF4 */ c.lt.s $f0, $f2
.LEF8:
/* 0EF8 */ lui    $at, 0x4130
/* 0EFC */ bc1fl  .LF14
/* 0F00 */ mtc1   $at, $f10
/* 0F04 */ mtc1   $zero, $f8
/* 0F08 */ b      .LF1C
/* 0F0C */ swc1   $f8, 0x30($sp)
/* 0F10 */ mtc1   $at, $f10
.LF14:
/* 0F14 */ nop
/* 0F18 */ swc1   $f10, 0x30($sp)
.LF1C:
/* 0F1C */ lw     $t5, 0x60($sp)
.LF20:
/* 0F20 */ lw     $t6, 0x28($sp)
/* 0F24 */ lw     $t9, GOT_arctan2f($gp)
/* 0F28 */ lwc1   $f16, 0xC($t5)
/* 0F2C */ lwc1   $f4, 0x14($t5)
/* 0F30 */ lwc1   $f18, 0x68($t6)
/* 0F34 */ lwc1   $f6, 0x70($t6)
/* 0F38 */ sub.s  $f12, $f16, $f18
/* 0F3C */ jalr   $t9
/* 0F40 */ sub.s  $f14, $f4, $f6
/* 0F44 */ lw     $gp, 0x20($sp)
/* 0F48 */ negu   $a0, $v0
/* 0F4C */ sll    $t8, $a0, 16
/* 0F50 */ lw     $t9, GOT_sinCosF_A($gp)
/* 0F54 */ sh     $v0, 0x3A($sp)
/* 0F58 */ sra    $a0, $t8, 16
/* 0F5C */ jalr   $t9
/* 0F60 */ nop
/* 0F64 */ lwc1   $f10, 0x30($sp)
/* 0F68 */ neg.s  $f8, $f0
/* 0F6C */ lw     $gp, 0x20($sp)
/* 0F70 */ mul.s  $f16, $f8, $f10
/* 0F74 */ swc1   $f16, 0x288($s0)
/* 0F78 */ lh     $a0, 0x3A($sp)
/* 0F7C */ lw     $t9, GOT_sinCosF_B($gp)
/* 0F80 */ negu   $a0, $a0
/* 0F84 */ sll    $t1, $a0, 16
/* 0F88 */ jalr   $t9
/* 0F8C */ sra    $a0, $t1, 16
/* 0F90 */ lwc1   $f4, 0x30($sp)
/* 0F94 */ neg.s  $f18, $f0
/* 0F98 */ lw     $gp, 0x20($sp)
/* 0F9C */ mul.s  $f6, $f18, $f4
/* 0FA0 */ sh     $zero, 0x324($s0)
/* 0FA4 */ sw     $zero, 0x310($s0)
/* 0FA8 */ sw     $zero, 0x30C($s0)
/* 0FAC */ b      .LFD0
/* 0FB0 */ swc1   $f6, 0x284($s0)
/* 0FB4 */ mtc1   $zero, $f8
.LFB8:
/* 0FB8 */ mtc1   $zero, $f10
/* 0FBC */ sw     $zero, 0x310($s0)
/* 0FC0 */ sw     $zero, 0x30C($s0)
/* 0FC4 */ sh     $zero, 0x324($s0)
/* 0FC8 */ swc1   $f8, 0x288($s0)
/* 0FCC */ swc1   $f10, 0x284($s0)
.LFD0:
/* 0FD0 */ lw     $t3, 0x0($s0)
/* 0FD4 */ lui    $at, 0x40
/* 0FD8 */ or     $t4, $t3, $at
/* 0FDC */ sw     $t4, 0x0($s0)
/* 0FE0 */ lw     $t9, 0x50($sp)
/* 0FE4 */ lui    $at, 0xFFBF
/* 0FE8 */ ori    $at, $at, 0xFFFF
/* 0FEC */ beqz   $t9, .LFF8
/* 0FF0 */ and    $t6, $t4, $at
/* 0FF4 */ sw     $t6, 0x0($s0)
.LFF8:
/* 0FF8 */ lw     $t7, 0x64($sp)
/* 0FFC */ lw     $t1, GOT_gDLL_objfsa($gp)
/* 1000 */ lw     $t8, GOT_bss($gp)
/* 1004 */ lw     $t0, GOT_bss($gp)
/* 1008 */ mtc1   $t7, $f16
/* 100C */ lw     $t1, 0x0($t1)
/* 1010 */ addiu  $t8, $t8, %lo(bss_0)
/* 1014 */ addiu  $t0, $t0, %lo(bss_20)
/* 1018 */ cvt.s.w $f16, $f16
/* 101C */ sw     $t0, 0x14($sp)
/* 1020 */ sw     $t8, 0x10($sp)
/* 1024 */ lw     $t2, 0x0($t1)
/* 1028 */ lw     $a3, GOT_D_8008C958($gp)
/* 102C */ lw     $a0, 0x60($sp)
/* 1030 */ lw     $t9, 0x8($t2)  # gDLL_objfsa[1]
/* 1034 */ mfc1   $a2, $f16
/* 1038 */ or     $a1, $s0, $zero
/* 103C */ jalr   $t9
/* 1040 */ lw     $a3, 0x0($a3)
/* 1044 */ lw     $gp, 0x20($sp)
/* 1048 */ lw     $a0, 0x60($sp)
/* 104C */ or     $a1, $s0, $zero
/* 1050 */ lw     $t9, GOT_text($gp)
/* 1054 */ or     $a2, $s0, $zero
/* 1058 */ addiu  $t9, $t9, %lo(DR_EarthWarrior_footSteps)
/* 105C */ jalr   $t9
/* 1060 */ nop
/* 1064 */ lw     $gp, 0x20($sp)
/* 1068 */ lw     $ra, 0x24($sp)
/* 106C */ lw     $s0, 0x1C($sp)
/* 1070 */ addiu  $sp, $sp, 0x60
/* 1074 */ jr     $ra
/* 1078 */ nop

# export 2
glabel DR_EarthWarrior_update
/* 107C */ lui    $gp, 0x0
/* 1080 */ ori    $gp, $gp, 0x0
/* 1084 */ nop
/* 1088 */ addiu  $sp, $sp, -0x58
/* 108C */ sw     $ra, 0x2C($sp)
/* 1090 */ sw     $gp, 0x28($sp)
/* 1094 */ sw     $s0, 0x24($sp)
/* 1098 */ lhu    $t6, 0xB0($a0)
/* 109C */ lw     $v0, 0xB8($a0)
/* 10A0 */ andi   $t7, $t6, 0x1000
/* 10A4 */ or     $t0, $v0, $zero
/* 10A8 */ bnez   $t7, .L1378
/* 10AC */ or     $s0, $v0, $zero
/* 10B0 */ sw     $a0, 0x58($sp)
/* 10B4 */ lh     $t8, 0x26C($v0)
/* 10B8 */ addiu  $at, $zero, 0x6
/* 10BC */ addiu  $a1, $sp, 0x4C
/* 10C0 */ beq    $t8, $at, .L1228
/* 10C4 */ or     $a2, $zero, $zero
/* 10C8 */ lw     $t9, GOT_objGetHit($gp)
/* 10CC */ or     $a3, $zero, $zero
/* 10D0 */ sw     $a0, 0x58($sp)
/* 10D4 */ jalr   $t9
/* 10D8 */ sw     $v0, 0x54($sp)
/* 10DC */ lw     $gp, 0x28($sp)
/* 10E0 */ beqz   $v0, .L1228
/* 10E4 */ lw     $t0, 0x54($sp)
/* 10E8 */ addiu  $at, $zero, 0x1A
/* 10EC */ beql   $v0, $at, .L137C
/* 10F0 */ lw     $ra, 0x2C($sp)
/* 10F4 */ lw     $t9, GOT_objGetPlayer($gp)
/* 10F8 */ sw     $t0, 0x54($sp)
/* 10FC */ jalr   $t9
/* 1100 */ nop
/* 1104 */ lw     $t9, 0x4C($sp)
/* 1108 */ lw     $gp, 0x28($sp)
/* 110C */ lw     $t0, 0x54($sp)
/* 1110 */ beql   $v0, $t9, .L137C
/* 1114 */ lw     $ra, 0x2C($sp)
/* 1118 */ lh     $t1, 0x46($t9)
/* 111C */ addiu  $at, $zero, 0x23
/* 1120 */ beql   $t1, $at, .L137C
/* 1124 */ lw     $ra, 0x2C($sp)
/* 1128 */ lw     $t9, GOT_mathRnd($gp)
/* 112C */ or     $a0, $zero, $zero
/* 1130 */ addiu  $a1, $zero, 0x2
/* 1134 */ jalr   $t9
/* 1138 */ sw     $t0, 0x54($sp)
/* 113C */ lw     $gp, 0x28($sp)
/* 1140 */ lw     $t0, 0x54($sp)
/* 1144 */ sll    $t2, $v0, 2
/* 1148 */ lw     $t3, GOT_data($gp)
/* 114C */ lw     $t9, GOT_objStartJawSoundFrom($gp)
/* 1150 */ lw     $a0, 0x58($sp)
/* 1154 */ addiu  $t3, $t3, %lo(data_18)
/* 1158 */ addu   $a2, $t2, $t3
/* 115C */ addiu  $a3, $zero, 0x1
/* 1160 */ jalr   $t9
/* 1164 */ addiu  $a1, $t0, 0x394
/* 1168 */ lw     $t4, 0x58($sp)
/* 116C */ lw     $t6, 0x4C($sp)
/* 1170 */ ori    $at, $zero, 0x8001
/* 1174 */ lh     $t5, 0x0($t4)
/* 1178 */ lh     $t8, 0x0($t6)
/* 117C */ lw     $gp, 0x28($sp)
/* 1180 */ lw     $t0, 0x54($sp)
/* 1184 */ subu   $v0, $t5, $t8
/* 1188 */ sll    $t9, $v0, 16
/* 118C */ sra    $t1, $t9, 16
/* 1190 */ slt    $at, $t1, $at
/* 1194 */ bnez   $at, .L11B0
/* 1198 */ or     $v0, $t1, $zero
/* 119C */ lui    $at, 0xFFFF
/* 11A0 */ ori    $at, $at, 0x1
/* 11A4 */ addu   $v0, $t1, $at
/* 11A8 */ sll    $t2, $v0, 16
/* 11AC */ sra    $v0, $t2, 16
.L11B0:
/* 11B0 */ slti   $at, $v0, -0x8000
/* 11B4 */ beqz   $at, .L11C8
/* 11B8 */ ori    $at, $zero, 0xFFFF
/* 11BC */ addu   $v0, $v0, $at
/* 11C0 */ sll    $t4, $v0, 16
/* 11C4 */ sra    $v0, $t4, 16
.L11C8:
/* 11C8 */ slti   $at, $v0, 0x4001
/* 11CC */ beqz   $at, .L11DC
/* 11D0 */ slti   $at, $v0, -0x4000
/* 11D4 */ beql   $at, $zero, .L11F0
/* 11D8 */ lbu    $t9, 0xA60($t0)
.L11DC:
/* 11DC */ lbu    $t7, 0xA60($t0)
/* 11E0 */ andi   $t5, $t7, 0xFF7F
/* 11E4 */ b      .L11F8
/* 11E8 */ sb     $t5, 0xA60($t0)
/* 11EC */ lbu    $t9, 0xA60($t0)
.L11F0:
/* 11F0 */ ori    $t1, $t9, 0x80
/* 11F4 */ sb     $t1, 0xA60($t0)
.L11F8:
/* 11F8 */ lw     $t2, GOT_gDLL_objfsa($gp)
/* 11FC */ sw     $t0, 0x54($sp)
/* 1200 */ lw     $a0, 0x58($sp)
/* 1204 */ lw     $t2, 0x0($t2)
/* 1208 */ or     $a1, $s0, $zero
/* 120C */ addiu  $a2, $zero, 0x6
/* 1210 */ lw     $t3, 0x0($t2)
/* 1214 */ lw     $t9, 0x14($t3)  # gDLL_objfsa[4]
/* 1218 */ jalr   $t9
/* 121C */ nop
/* 1220 */ lw     $gp, 0x28($sp)
/* 1224 */ lw     $t0, 0x54($sp)
.L1228:
/* 1228 */ lb     $t4, 0x25B($s0)
/* 122C */ lw     $a0, 0x58($sp)
/* 1230 */ addiu  $v1, $s0, 0x4
/* 1234 */ beql   $t4, $zero, .L137C
/* 1238 */ lw     $ra, 0x2C($sp)
/* 123C */ lbu    $t6, 0x25E($s0)
/* 1240 */ lui    $at, 0x4190
/* 1244 */ beql   $t6, $zero, .L127C
/* 1248 */ mtc1   $at, $f2
/* 124C */ lui    $at, 0x3F00
/* 1250 */ mtc1   $at, $f6
/* 1254 */ lwc1   $f4, 0x28C($s0)
/* 1258 */ lui    $at, 0x3FC0
/* 125C */ mtc1   $at, $f16
/* 1260 */ mul.s  $f8, $f4, $f6
/* 1264 */ lwc1   $f10, 0x2B0($s0)
/* 1268 */ mul.s  $f18, $f10, $f16
/* 126C */ swc1   $f8, 0x28C($s0)
/* 1270 */ b      .L12B8
/* 1274 */ swc1   $f18, 0x2B0($s0)
/* 1278 */ mtc1   $at, $f2
.L127C:
/* 127C */ lwc1   $f0, 0x2B0($s0)
/* 1280 */ c.eq.s $f2, $f0
/* 1284 */ nop
/* 1288 */ bc1tl  .L12BC
/* 128C */ lw     $v0, 0x140($v1)
/* 1290 */ lw     $at, GOT_ro($gp)
/* 1294 */ lwc1   $f4, %lo(ro_2C)($at)
/* 1298 */ mul.s  $f6, $f0, $f4
/* 129C */ swc1   $f6, 0x2B0($s0)
/* 12A0 */ lwc1   $f8, 0x2B0($s0)
/* 12A4 */ c.le.s $f8, $f2
/* 12A8 */ nop
/* 12AC */ bc1fl  .L12BC
/* 12B0 */ lw     $v0, 0x140($v1)
/* 12B4 */ swc1   $f2, 0x2B0($s0)
.L12B8:
/* 12B8 */ lw     $v0, 0x140($v1)
.L12BC:
/* 12BC */ beql   $v0, $zero, .L137C
/* 12C0 */ lw     $ra, 0x2C($sp)
/* 12C4 */ sw     $v0, 0x4C($sp)
/* 12C8 */ lh     $t5, 0x46($v0)
/* 12CC */ addiu  $at, $zero, 0x418
/* 12D0 */ bnel   $t5, $at, .L1378
/* 12D4 */ sw     $zero, 0x140($v1)
/* 12D8 */ lw     $t8, 0xA60($t0)
/* 12DC */ sll    $t2, $t8, 5
/* 12E0 */ bgezl  $t2, .L1378
/* 12E4 */ sw     $zero, 0x140($v1)
/* 12E8 */ lh     $t3, 0xA0($a0)
/* 12EC */ addiu  $at, $zero, 0x14
/* 12F0 */ bnel   $t3, $at, .L1378
/* 12F4 */ sw     $zero, 0x140($v1)
/* 12F8 */ lw     $t9, GOT_gDLL_amsfx($gp)
/* 12FC */ sw     $zero, 0x10($sp)
/* 1300 */ sw     $zero, 0x14($sp)
/* 1304 */ lw     $t9, 0x0($t9)
/* 1308 */ sw     $zero, 0x18($sp)
/* 130C */ sw     $v1, 0x38($sp)
/* 1310 */ sw     $a0, 0x58($sp)
/* 1314 */ sw     $t0, 0x54($sp)
/* 1318 */ lw     $t4, 0x0($t9)
/* 131C */ lw     $a1, GOT_data($gp)
/* 1320 */ addiu  $a2, $zero, 0x7F
/* 1324 */ lw     $t9, 0xC($t4)  # gDLL_amsfx[2]
/* 1328 */ or     $a3, $zero, $zero
/* 132C */ lhu    $a1, %lo(data_28+2)($a1)
/* 1330 */ jalr   $t9
/* 1334 */ nop
/* 1338 */ lw     $a0, 0x4C($sp)
/* 133C */ lw     $gp, 0x28($sp)
/* 1340 */ lw     $a1, 0x58($sp)
/* 1344 */ lw     $t7, 0x68($a0)
/* 1348 */ lui    $a2, 0x433E
/* 134C */ lw     $t5, 0x0($t7)
/* 1350 */ lw     $t9, 0x20($t5)
/* 1354 */ jalr   $t9
/* 1358 */ nop
/* 135C */ lw     $t0, 0x54($sp)
/* 1360 */ lw     $gp, 0x28($sp)
/* 1364 */ lw     $v1, 0x38($sp)
/* 1368 */ lbu    $t8, 0xA60($t0)
/* 136C */ andi   $t1, $t8, 0xFFFB
/* 1370 */ sb     $t1, 0xA60($t0)
/* 1374 */ sw     $zero, 0x140($v1)
.L1378:
/* 1378 */ lw     $ra, 0x2C($sp)
.L137C:
/* 137C */ lw     $s0, 0x24($sp)
/* 1380 */ addiu  $sp, $sp, 0x58
/* 1384 */ jr     $ra
/* 1388 */ nop

# export 3
glabel DR_EarthWarrior_print
/* 138C */ lui    $gp, 0x0
/* 1390 */ ori    $gp, $gp, 0x0
/* 1394 */ nop
/* 1398 */ addiu  $sp, $sp, -0x78
/* 139C */ sw     $s7, 0x40($sp)
/* 13A0 */ sw     $s6, 0x3C($sp)
/* 13A4 */ sw     $s5, 0x38($sp)
/* 13A8 */ sw     $s4, 0x34($sp)
/* 13AC */ sw     $s1, 0x28($sp)
/* 13B0 */ lb     $s1, 0x8F($sp)
/* 13B4 */ or     $s4, $a0, $zero
/* 13B8 */ or     $s5, $a1, $zero
/* 13BC */ or     $s6, $a2, $zero
/* 13C0 */ or     $s7, $a3, $zero
/* 13C4 */ sw     $ra, 0x4C($sp)
/* 13C8 */ sw     $fp, 0x48($sp)
/* 13CC */ sw     $gp, 0x44($sp)
/* 13D0 */ sw     $s3, 0x30($sp)
/* 13D4 */ sw     $s2, 0x2C($sp)
/* 13D8 */ sw     $s0, 0x24($sp)
/* 13DC */ addiu  $at, $zero, -0x1
/* 13E0 */ bne    $s1, $at, .L1460
/* 13E4 */ lw     $s0, 0xB8($s4)
/* 13E8 */ lw     $t9, GOT_objDrawModel($gp)
/* 13EC */ lui    $at, 0x3F80
/* 13F0 */ lw     $fp, 0x88($sp)
/* 13F4 */ mtc1   $at, $f4
/* 13F8 */ or     $a0, $s4, $zero
/* 13FC */ or     $a1, $s5, $zero
/* 1400 */ or     $a2, $s6, $zero
/* 1404 */ or     $a3, $s7, $zero
/* 1408 */ sw     $fp, 0x10($sp)
/* 140C */ jalr   $t9
/* 1410 */ swc1   $f4, 0x14($sp)
/* 1414 */ lw     $gp, 0x44($sp)
/* 1418 */ addiu  $t6, $s0, 0x9BC
/* 141C */ sw     $t6, 0x10($sp)
/* 1420 */ lw     $t9, GOT_objGetAttachPoint($gp)
/* 1424 */ or     $a0, $s4, $zero
/* 1428 */ addiu  $a1, $zero, 0x2
/* 142C */ addiu  $a2, $s0, 0x9B4
/* 1430 */ addiu  $a3, $s0, 0x9B8
/* 1434 */ jalr   $t9
/* 1438 */ sw     $zero, 0x14($sp)
/* 143C */ lw     $gp, 0x44($sp)
/* 1440 */ or     $a0, $s4, $zero
/* 1444 */ addiu  $a1, $zero, 0x3
/* 1448 */ lw     $t9, GOT_objGetAttachPoints($gp)
/* 144C */ addiu  $a2, $zero, 0x4
/* 1450 */ addiu  $a3, $s0, 0x978
/* 1454 */ jalr   $t9
/* 1458 */ nop
/* 145C */ lw     $gp, 0x44($sp)
.L1460:
/* 1460 */ lbu    $t7, 0xA5A($s0)
/* 1464 */ addiu  $at, $zero, 0x2
/* 1468 */ lw     $fp, 0x88($sp)
/* 146C */ beql   $t7, $at, .L15E0
/* 1470 */ lw     $ra, 0x4C($sp)
/* 1474 */ beqz   $s1, .L15DC
/* 1478 */ or     $a0, $s4, $zero
/* 147C */ lw     $t9, GOT_objDrawModel($gp)
/* 1480 */ lui    $at, 0x3F80
/* 1484 */ mtc1   $at, $f6
/* 1488 */ addiu  $t8, $s0, 0x978
/* 148C */ sw     $t8, 0x54($sp)
/* 1490 */ or     $a1, $s5, $zero
/* 1494 */ or     $a2, $s6, $zero
/* 1498 */ or     $a3, $s7, $zero
/* 149C */ sw     $fp, 0x10($sp)
/* 14A0 */ addiu  $s1, $s0, 0x9B4
/* 14A4 */ addiu  $s2, $s0, 0x9B8
/* 14A8 */ addiu  $s3, $s0, 0x9BC
/* 14AC */ jalr   $t9
/* 14B0 */ swc1   $f6, 0x14($sp)
/* 14B4 */ lw     $gp, 0x44($sp)
/* 14B8 */ or     $a0, $s4, $zero
/* 14BC */ addiu  $a1, $zero, 0x2
/* 14C0 */ lw     $t9, GOT_objGetAttachPoint($gp)
/* 14C4 */ or     $a2, $s1, $zero
/* 14C8 */ or     $a3, $s2, $zero
/* 14CC */ sw     $s3, 0x10($sp)
/* 14D0 */ jalr   $t9
/* 14D4 */ sw     $zero, 0x14($sp)
/* 14D8 */ lw     $gp, 0x44($sp)
/* 14DC */ or     $a0, $s4, $zero
/* 14E0 */ addiu  $a1, $zero, 0x3
/* 14E4 */ lw     $t9, GOT_objGetAttachPoints($gp)
/* 14E8 */ addiu  $a2, $zero, 0x4
/* 14EC */ lw     $a3, 0x54($sp)
/* 14F0 */ jalr   $t9
/* 14F4 */ nop
/* 14F8 */ lw     $gp, 0x44($sp)
/* 14FC */ or     $a0, $s4, $zero
/* 1500 */ addiu  $a1, $s0, 0x3B8
/* 1504 */ lw     $t9, GOT_D_8008CA24($gp)
/* 1508 */ or     $a2, $zero, $zero
/* 150C */ lw     $t9, 0x4($t9)
/* 1510 */ lw     $t0, 0x0($t9)
/* 1514 */ lw     $t9, 0x10($t0)
/* 1518 */ jalr   $t9
/* 151C */ nop
/* 1520 */ lw     $t1, 0xA60($s0)
/* 1524 */ lw     $gp, 0x44($sp)
/* 1528 */ sll    $t3, $t1, 1
/* 152C */ bgezl  $t3, .L15E0
/* 1530 */ lw     $ra, 0x4C($sp)
/* 1534 */ lw     $t9, GOT_objGetGroup($gp)
/* 1538 */ addiu  $a0, $zero, 0x39
/* 153C */ addiu  $a1, $sp, 0x70
/* 1540 */ jalr   $t9
/* 1544 */ nop
/* 1548 */ lw     $t4, 0x70($sp)
/* 154C */ lw     $gp, 0x44($sp)
/* 1550 */ or     $s2, $zero, $zero
/* 1554 */ blezl  $t4, .L15E0
/* 1558 */ lw     $ra, 0x4C($sp)
/* 155C */ lw     $s3, GOT_data($gp)
/* 1560 */ or     $s1, $v0, $zero
/* 1564 */ addiu  $s3, $s3, %lo(data_94)
.L1568:
/* 1568 */ lw     $s0, 0x0($s1)
/* 156C */ lw     $t5, 0x68($s0)
/* 1570 */ or     $a0, $s0, $zero
/* 1574 */ lw     $t6, 0x0($t5)
/* 1578 */ lw     $t9, 0x24($t6)
/* 157C */ jalr   $t9
/* 1580 */ nop
/* 1584 */ sll    $t7, $v0, 2
/* 1588 */ lw     $s0, 0x0($s1)
/* 158C */ addu   $t8, $s3, $t7
/* 1590 */ lw     $a2, 0x0($t8)
/* 1594 */ sw     $fp, 0x18($sp)
/* 1598 */ sw     $s7, 0x14($sp)
/* 159C */ sw     $s6, 0x10($sp)
/* 15A0 */ lw     $t0, 0x68($s0)
/* 15A4 */ lw     $gp, 0x44($sp)
/* 15A8 */ or     $a1, $s4, $zero
/* 15AC */ lw     $t1, 0x0($t0)
/* 15B0 */ or     $a3, $s5, $zero
/* 15B4 */ or     $a0, $s0, $zero
/* 15B8 */ lw     $t9, 0x20($t1)
/* 15BC */ jalr   $t9
/* 15C0 */ nop
/* 15C4 */ lw     $t2, 0x70($sp)
/* 15C8 */ addiu  $s2, $s2, 0x1
/* 15CC */ addiu  $s1, $s1, 0x4
/* 15D0 */ slt    $at, $s2, $t2
/* 15D4 */ bnez   $at, .L1568
/* 15D8 */ lw     $gp, 0x44($sp)
.L15DC:
/* 15DC */ lw     $ra, 0x4C($sp)
.L15E0:
/* 15E0 */ lw     $s0, 0x24($sp)
/* 15E4 */ lw     $s1, 0x28($sp)
/* 15E8 */ lw     $s2, 0x2C($sp)
/* 15EC */ lw     $s3, 0x30($sp)
/* 15F0 */ lw     $s4, 0x34($sp)
/* 15F4 */ lw     $s5, 0x38($sp)
/* 15F8 */ lw     $s6, 0x3C($sp)
/* 15FC */ lw     $s7, 0x40($sp)
/* 1600 */ lw     $fp, 0x48($sp)
/* 1604 */ jr     $ra
/* 1608 */ addiu  $sp, $sp, 0x78

# export 4
glabel DR_EarthWarrior_free
/* 160C */ lui    $gp, 0x0
/* 1610 */ ori    $gp, $gp, 0x0
/* 1614 */ nop
/* 1618 */ addiu  $sp, $sp, -0x20
/* 161C */ sw     $ra, 0x1C($sp)
/* 1620 */ sw     $gp, 0x18($sp)
/* 1624 */ sw     $a1, 0x24($sp)
/* 1628 */ lw     $t9, GOT_objRemoveFromGroup($gp)
/* 162C */ addiu  $a1, $zero, 0xB
/* 1630 */ jalr   $t9
/* 1634 */ nop
/* 1638 */ lw     $gp, 0x18($sp)
/* 163C */ addiu  $a0, $zero, 0x35
/* 1640 */ lw     $t9, GOT_menuUnset($gp)
/* 1644 */ jalr   $t9
/* 1648 */ nop
/* 164C */ lw     $gp, 0x18($sp)
/* 1650 */ lw     $ra, 0x1C($sp)
/* 1654 */ addiu  $sp, $sp, 0x20
/* 1658 */ jr     $ra
/* 165C */ nop

# export 5
glabel DR_EarthWarrior_getModelFlags
/* 1660 */ sw     $a0, 0x0($sp)
/* 1664 */ addiu  $v0, $zero, 0x43
/* 1668 */ jr     $ra
/* 166C */ nop

# export 6
glabel DR_EarthWarrior_getStateSize
/* 1670 */ sw     $a0, 0x0($sp)
/* 1674 */ sw     $a1, 0x4($sp)
/* 1678 */ addiu  $v0, $zero, 0xA64
/* 167C */ jr     $ra
/* 1680 */ nop

# footstep bits of 0x308: step sounds and dust, louder kind when fast
glabel DR_EarthWarrior_footSteps
/* 1684 */ lui    $gp, 0x0
/* 1688 */ ori    $gp, $gp, 0x0
/* 168C */ nop
/* 1690 */ addiu  $sp, $sp, -0x98
/* 1694 */ sw     $fp, 0x68($sp)
/* 1698 */ sw     $s4, 0x54($sp)
/* 169C */ or     $s4, $a0, $zero
/* 16A0 */ or     $fp, $a2, $zero
/* 16A4 */ sw     $ra, 0x6C($sp)
/* 16A8 */ sw     $gp, 0x64($sp)
/* 16AC */ sw     $s7, 0x60($sp)
/* 16B0 */ sw     $s6, 0x5C($sp)
/* 16B4 */ sw     $s5, 0x58($sp)
/* 16B8 */ sw     $s3, 0x50($sp)
/* 16BC */ sw     $s2, 0x4C($sp)
/* 16C0 */ sw     $s1, 0x48($sp)
/* 16C4 */ sw     $s0, 0x44($sp)
/* 16C8 */ sdc1   $f26, 0x38($sp)
/* 16CC */ sdc1   $f24, 0x30($sp)
/* 16D0 */ sdc1   $f22, 0x28($sp)
/* 16D4 */ sdc1   $f20, 0x20($sp)
/* 16D8 */ sw     $a1, 0x9C($sp)
/* 16DC */ lw     $v0, 0x308($fp)
/* 16E0 */ or     $s7, $zero, $zero
/* 16E4 */ or     $s0, $zero, $zero
/* 16E8 */ andi   $t6, $v0, 0x2
/* 16EC */ beqz   $t6, .L16F8
/* 16F0 */ andi   $t7, $v0, 0x4
/* 16F4 */ addiu  $s0, $zero, 0x1
.L16F8:
/* 16F8 */ beqz   $t7, .L170C
/* 16FC */ andi   $t0, $v0, 0x8
/* 1700 */ ori    $t8, $s0, 0x2
/* 1704 */ andi   $t9, $t8, 0xFF
/* 1708 */ or     $s0, $t9, $zero
.L170C:
/* 170C */ beqz   $t0, .L171C
/* 1710 */ andi   $t3, $v0, 0x10
/* 1714 */ ori    $t1, $s0, 0x4
/* 1718 */ andi   $s0, $t1, 0xFF
.L171C:
/* 171C */ beqz   $t3, .L172C
/* 1720 */ andi   $t6, $v0, 0x81
/* 1724 */ ori    $t4, $s0, 0x8
/* 1728 */ andi   $s0, $t4, 0xFF
.L172C:
/* 172C */ beqz   $t6, .L1788
/* 1730 */ andi   $t7, $v0, 0x80
/* 1734 */ beqz   $t7, .L1740
/* 1738 */ nop
/* 173C */ addiu  $s7, $zero, 0x1
.L1740:
/* 1740 */ lw     $t9, GOT_data($gp)
/* 1744 */ lw     $t1, GOT_gDLL_amsfx($gp)
/* 1748 */ sll    $t8, $s7, 1
/* 174C */ addiu  $t9, $t9, %lo(data_0)
/* 1750 */ addu   $t0, $t8, $t9
/* 1754 */ lhu    $a1, 0x0($t0)
/* 1758 */ lw     $t1, 0x0($t1)
/* 175C */ sw     $zero, 0x18($sp)
/* 1760 */ sw     $zero, 0x14($sp)
/* 1764 */ sw     $zero, 0x10($sp)
/* 1768 */ lw     $t2, 0x0($t1)
/* 176C */ or     $a0, $s4, $zero
/* 1770 */ addiu  $a2, $zero, 0x7F
/* 1774 */ lw     $t9, 0xC($t2)  # gDLL_amsfx[2]
/* 1778 */ or     $a3, $zero, $zero
/* 177C */ jalr   $t9
/* 1780 */ nop
/* 1784 */ lw     $gp, 0x64($sp)
.L1788:
/* 1788 */ beqz   $s0, .L193C
/* 178C */ or     $s5, $zero, $zero
/* 1790 */ lw     $at, GOT_ro($gp)
/* 1794 */ lui    $s2, 0x21
/* 1798 */ ori    $s2, $s2, 0x1
/* 179C */ lwc1   $f26, %lo(ro_30)($at)
/* 17A0 */ lui    $at, 0x3F80
/* 17A4 */ mtc1   $at, $f24
/* 17A8 */ lw     $at, GOT_ro($gp)
/* 17AC */ lw     $s3, GOT_gDLL_partfx($gp)
/* 17B0 */ addiu  $s1, $sp, 0x7C
/* 17B4 */ lwc1   $f22, %lo(ro_34)($at)
/* 17B8 */ lw     $at, GOT_ro($gp)
/* 17BC */ lwc1   $f20, %lo(ro_38)($at)
.L17C0:
/* 17C0 */ andi   $t3, $s0, 0x1
/* 17C4 */ beqz   $t3, .L1920
/* 17C8 */ or     $s6, $s0, $zero
/* 17CC */ lwc1   $f4, 0x28C($fp)
/* 17D0 */ c.lt.s $f24, $f4
/* 17D4 */ nop
/* 17D8 */ bc1f   .L17E4
/* 17DC */ nop
/* 17E0 */ addiu  $s7, $zero, 0x1
.L17E4:
/* 17E4 */ lw     $t5, GOT_data($gp)
/* 17E8 */ lw     $t7, GOT_gDLL_amsfx($gp)
/* 17EC */ sll    $t4, $s7, 1
/* 17F0 */ addiu  $t5, $t5, %lo(data_4)
/* 17F4 */ addu   $t6, $t4, $t5
/* 17F8 */ lhu    $a1, 0x0($t6)
/* 17FC */ lw     $t7, 0x0($t7)
/* 1800 */ sw     $zero, 0x18($sp)
/* 1804 */ sw     $zero, 0x14($sp)
/* 1808 */ sw     $zero, 0x10($sp)
/* 180C */ lw     $t8, 0x0($t7)
/* 1810 */ or     $a0, $s4, $zero
/* 1814 */ addiu  $a2, $zero, 0x7F
/* 1818 */ lw     $t9, 0xC($t8)  # gDLL_amsfx[2]
/* 181C */ or     $a3, $zero, $zero
/* 1820 */ jalr   $t9
/* 1824 */ nop
/* 1828 */ lw     $t0, 0x9C($sp)
/* 182C */ sll    $t1, $s5, 2
/* 1830 */ subu   $t1, $t1, $s5
/* 1834 */ sll    $t1, $t1, 2
/* 1838 */ addu   $v1, $t0, $t1
/* 183C */ lwc1   $f6, 0x978($v1)
/* 1840 */ lw     $gp, 0x64($sp)
/* 1844 */ swc1   $f6, 0x88($sp)
/* 1848 */ lwc1   $f8, 0x97C($v1)
/* 184C */ swc1   $f8, 0x8C($sp)
/* 1850 */ lwc1   $f10, 0x980($v1)
/* 1854 */ swc1   $f10, 0x90($sp)
/* 1858 */ lwc1   $f16, 0x28C($fp)
/* 185C */ mul.s  $f18, $f16, $f26
/* 1860 */ swc1   $f18, 0x84($sp)
/* 1864 */ lwc1   $f4, 0x84($sp)
/* 1868 */ lwc1   $f2, 0x84($sp)
/* 186C */ c.lt.s $f4, $f20
/* 1870 */ nop
/* 1874 */ bc1fl  .L1888
/* 1878 */ c.lt.s $f22, $f2
/* 187C */ b      .L18A4
/* 1880 */ swc1   $f20, 0x84($sp)
/* 1884 */ c.lt.s $f22, $f2
.L1888:
/* 1888 */ nop
/* 188C */ bc1fl  .L18A0
/* 1890 */ mov.s  $f0, $f2
/* 1894 */ b      .L18A0
/* 1898 */ mov.s  $f0, $f22
/* 189C */ mov.s  $f0, $f2
.L18A0:
/* 18A0 */ swc1   $f0, 0x84($sp)
.L18A4:
/* 18A4 */ lw     $t9, GOT_mathRnd($gp)
/* 18A8 */ addiu  $a0, $zero, 0x2
/* 18AC */ addiu  $a1, $zero, 0x6
/* 18B0 */ jalr   $t9
/* 18B4 */ nop
/* 18B8 */ andi   $t2, $v0, 0xFF
/* 18BC */ lw     $gp, 0x64($sp)
/* 18C0 */ beqz   $t2, .L1920
/* 18C4 */ andi   $s0, $v0, 0xFF
.L18C8:
/* 18C8 */ lw     $t9, GOT_mathRnd($gp)
/* 18CC */ or     $a0, $zero, $zero
/* 18D0 */ or     $a1, $zero, $zero
/* 18D4 */ jalr   $t9
/* 18D8 */ nop
/* 18DC */ lw     $t4, 0x0($s3)
/* 18E0 */ addiu  $t3, $zero, -0x1
/* 18E4 */ sw     $t3, 0x10($sp)
/* 18E8 */ sw     $zero, 0x14($sp)
/* 18EC */ lw     $t5, 0x0($t4)
/* 18F0 */ lw     $gp, 0x64($sp)
/* 18F4 */ or     $a0, $s4, $zero
/* 18F8 */ lw     $t9, 0x8($t5)  # gDLL_partfx[1]
/* 18FC */ addiu  $a1, $v0, 0x676
/* 1900 */ or     $a2, $s1, $zero
/* 1904 */ jalr   $t9
/* 1908 */ or     $a3, $s2, $zero
/* 190C */ addiu  $s0, $s0, -0x1
/* 1910 */ andi   $t6, $s0, 0xFF
/* 1914 */ lw     $gp, 0x64($sp)
/* 1918 */ bnez   $t6, .L18C8
/* 191C */ or     $s0, $t6, $zero
.L1920:
/* 1920 */ srl    $s0, $s6, 1
/* 1924 */ addiu  $s5, $s5, 0x1
/* 1928 */ andi   $t7, $s0, 0xFF
/* 192C */ andi   $t8, $s5, 0xFF
/* 1930 */ or     $s0, $t7, $zero
/* 1934 */ bnez   $t7, .L17C0
/* 1938 */ or     $s5, $t8, $zero
.L193C:
/* 193C */ lw     $ra, 0x6C($sp)
/* 1940 */ ldc1   $f20, 0x20($sp)
/* 1944 */ ldc1   $f22, 0x28($sp)
/* 1948 */ ldc1   $f24, 0x30($sp)
/* 194C */ ldc1   $f26, 0x38($sp)
/* 1950 */ lw     $s0, 0x44($sp)
/* 1954 */ lw     $s1, 0x48($sp)
/* 1958 */ lw     $s2, 0x4C($sp)
/* 195C */ lw     $s3, 0x50($sp)
/* 1960 */ lw     $s4, 0x54($sp)
/* 1964 */ lw     $s5, 0x58($sp)
/* 1968 */ lw     $s6, 0x5C($sp)
/* 196C */ lw     $s7, 0x60($sp)
/* 1970 */ lw     $fp, 0x68($sp)
/* 1974 */ jr     $ra
/* 1978 */ addiu  $sp, $sp, 0x98

# always 0: mounting is started by its own sequences 5 and 6
# export 7
glabel DR_EarthWarrior_tryMount
/* 197C */ sw     $a0, 0x0($sp)
/* 1980 */ sw     $a1, 0x4($sp)
/* 1984 */ or     $v0, $zero, $zero
/* 1988 */ jr     $ra
/* 198C */ nop

# 1 or 2 from field 0xA5F
# export 8
glabel DR_EarthWarrior_getMountSide
/* 1990 */ lw     $v0, 0xB8($a0)
/* 1994 */ addiu  $v1, $zero, 0x2
/* 1998 */ lbu    $t6, 0xA5F($v0)
/* 199C */ beqz   $t6, .L19AC
/* 19A0 */ nop
/* 19A4 */ b      .L19AC
/* 19A8 */ addiu  $v1, $zero, 0x1
.L19AC:
/* 19AC */ or     $v0, $v1, $zero
/* 19B0 */ jr     $ra
/* 19B4 */ nop

# returns the saved attach point of the rider
# export 9
glabel DR_EarthWarrior_getSeatPos
/* 19B8 */ lw     $v0, 0xB8($a0)
/* 19BC */ lwc1   $f4, 0x9B4($v0)
/* 19C0 */ swc1   $f4, 0x0($a1)
/* 19C4 */ lwc1   $f6, 0x9B8($v0)
/* 19C8 */ swc1   $f6, 0x0($a2)
/* 19CC */ lwc1   $f8, 0x9BC($v0)
/* 19D0 */ swc1   $f8, 0x0($a3)
/* 19D4 */ jr     $ra
/* 19D8 */ nop

# B: picks the side free of walls and plays sequence 7 or 8; true when energy is 0
# export 10
glabel DR_EarthWarrior_checkDismount
/* 19DC */ lui    $gp, 0x0
/* 19E0 */ ori    $gp, $gp, 0x0
/* 19E4 */ nop
/* 19E8 */ addiu  $sp, $sp, -0x58
/* 19EC */ sw     $s0, 0x30($sp)
/* 19F0 */ or     $s0, $a0, $zero
/* 19F4 */ sw     $ra, 0x3C($sp)
/* 19F8 */ sw     $gp, 0x38($sp)
/* 19FC */ sw     $s1, 0x34($sp)
/* 1A00 */ sw     $a1, 0x5C($sp)
/* 1A04 */ lw     $s1, 0xB8($s0)
/* 1A08 */ lh     $t6, 0xA56($s1)
/* 1A0C */ beql   $t6, $zero, .L1B64
/* 1A10 */ lh     $v1, 0xA56($s1)
/* 1A14 */ lw     $t9, GOT_joyGetPressed($gp)
/* 1A18 */ or     $a0, $zero, $zero
/* 1A1C */ jalr   $t9
/* 1A20 */ nop
/* 1A24 */ andi   $t7, $v0, 0x4000
/* 1A28 */ beqz   $t7, .L1B60
/* 1A2C */ lw     $gp, 0x38($sp)
/* 1A30 */ lw     $t8, GOT_gDLL_amseq2($gp)
/* 1A34 */ sw     $zero, 0x10($sp)
/* 1A38 */ or     $a0, $s0, $zero
/* 1A3C */ lw     $t8, 0x0($t8)
/* 1A40 */ addiu  $a1, $zero, 0xF6
/* 1A44 */ or     $a2, $zero, $zero
/* 1A48 */ lw     $t9, 0x0($t8)
/* 1A4C */ or     $a3, $zero, $zero
/* 1A50 */ lw     $t9, 0x4($t9)  # gDLL_amseq2[0]
/* 1A54 */ jalr   $t9
/* 1A58 */ nop
/* 1A5C */ lwc1   $f4, 0xC($s0)
/* 1A60 */ lw     $gp, 0x38($sp)
/* 1A64 */ swc1   $f4, 0x48($sp)
/* 1A68 */ lwc1   $f6, 0x10($s0)
/* 1A6C */ lw     $t9, GOT_sinCosF_A($gp)
/* 1A70 */ swc1   $f6, 0x4C($sp)
/* 1A74 */ lwc1   $f8, 0x14($s0)
/* 1A78 */ swc1   $f8, 0x50($sp)
/* 1A7C */ lh     $a0, 0x0($s0)
/* 1A80 */ addiu  $a0, $a0, -0x4000
/* 1A84 */ sll    $t0, $a0, 16
/* 1A88 */ jalr   $t9
/* 1A8C */ sra    $a0, $t0, 16
/* 1A90 */ lui    $at, 0x42C8
/* 1A94 */ mtc1   $at, $f16
/* 1A98 */ lwc1   $f10, 0x48($sp)
/* 1A9C */ lw     $gp, 0x38($sp)
/* 1AA0 */ mul.s  $f18, $f0, $f16
/* 1AA4 */ lw     $t9, GOT_sinCosF_B($gp)
/* 1AA8 */ add.s  $f4, $f10, $f18
/* 1AAC */ swc1   $f4, 0x48($sp)
/* 1AB0 */ lh     $a0, 0x0($s0)
/* 1AB4 */ addiu  $a0, $a0, -0x4000
/* 1AB8 */ sll    $t2, $a0, 16
/* 1ABC */ jalr   $t9
/* 1AC0 */ sra    $a0, $t2, 16
/* 1AC4 */ lui    $at, 0x42C8
/* 1AC8 */ mtc1   $at, $f8
/* 1ACC */ lw     $gp, 0x38($sp)
/* 1AD0 */ lwc1   $f6, 0x50($sp)
/* 1AD4 */ mul.s  $f16, $f0, $f8
/* 1AD8 */ lw     $t9, GOT_hitLinesMove($gp)
/* 1ADC */ addiu  $t4, $zero, 0x8
/* 1AE0 */ addiu  $t5, $zero, -0x1
/* 1AE4 */ addiu  $t6, $zero, 0xFF
/* 1AE8 */ sw     $t6, 0x20($sp)
/* 1AEC */ sw     $t5, 0x1C($sp)
/* 1AF0 */ add.s  $f10, $f6, $f16
/* 1AF4 */ sw     $t4, 0x18($sp)
/* 1AF8 */ addiu  $a0, $s0, 0xC
/* 1AFC */ addiu  $a1, $sp, 0x48
/* 1B00 */ swc1   $f10, 0x50($sp)
/* 1B04 */ lui    $a2, 0x4120
/* 1B08 */ addiu  $a3, $zero, 0x1
/* 1B0C */ sw     $zero, 0x10($sp)
/* 1B10 */ sw     $s0, 0x14($sp)
/* 1B14 */ jalr   $t9
/* 1B18 */ sw     $zero, 0x24($sp)
/* 1B1C */ beqz   $v0, .L1B30
/* 1B20 */ lw     $gp, 0x38($sp)
/* 1B24 */ addiu  $t7, $zero, 0x1
/* 1B28 */ b      .L1B34
/* 1B2C */ sb     $t7, 0xA5E($s1)
.L1B30:
/* 1B30 */ sb     $zero, 0xA5E($s1)
.L1B34:
/* 1B34 */ lw     $t8, GOT_gDLL_animseq($gp)
/* 1B38 */ lbu    $a0, 0xA5E($s1)
/* 1B3C */ or     $a1, $s0, $zero
/* 1B40 */ lw     $t8, 0x0($t8)
/* 1B44 */ addiu  $a2, $zero, -0x1
/* 1B48 */ addiu  $a0, $a0, 0x7
/* 1B4C */ lw     $t9, 0x0($t8)
/* 1B50 */ lw     $t9, 0x48($t9)  # gDLL_animseq[17]
/* 1B54 */ jalr   $t9
/* 1B58 */ nop
/* 1B5C */ lw     $gp, 0x38($sp)
.L1B60:
/* 1B60 */ lh     $v1, 0xA56($s1)
.L1B64:
/* 1B64 */ bnel   $v1, $zero, .L1BA4
/* 1B68 */ sltiu  $v0, $v1, 0x1
/* 1B6C */ lw     $t0, GOT_gDLL_amseq2($gp)
/* 1B70 */ sw     $zero, 0x10($sp)
/* 1B74 */ or     $a0, $s0, $zero
/* 1B78 */ lw     $t0, 0x0($t0)
/* 1B7C */ addiu  $a1, $zero, 0xF6
/* 1B80 */ or     $a2, $zero, $zero
/* 1B84 */ lw     $t1, 0x0($t0)
/* 1B88 */ or     $a3, $zero, $zero
/* 1B8C */ lw     $t9, 0x4($t1)  # gDLL_amseq2[0]
/* 1B90 */ jalr   $t9
/* 1B94 */ nop
/* 1B98 */ lw     $gp, 0x38($sp)
/* 1B9C */ lh     $v1, 0xA56($s1)
/* 1BA0 */ sltiu  $v0, $v1, 0x1
.L1BA4:
/* 1BA4 */ lw     $ra, 0x3C($sp)
/* 1BA8 */ lw     $s0, 0x30($sp)
/* 1BAC */ lw     $s1, 0x34($sp)
/* 1BB0 */ jr     $ra
/* 1BB4 */ addiu  $sp, $sp, 0x58

# 1 or 2 from field 0xA5E
# export 11
glabel DR_EarthWarrior_getDismountSide
/* 1BB8 */ lw     $v0, 0xB8($a0)
/* 1BBC */ addiu  $v1, $zero, 0x1
/* 1BC0 */ lbu    $t6, 0xA5E($v0)
/* 1BC4 */ beqz   $t6, .L1BD4
/* 1BC8 */ nop
/* 1BCC */ b      .L1BD4
/* 1BD0 */ addiu  $v1, $zero, 0x2
.L1BD4:
/* 1BD4 */ or     $v0, $v1, $zero
/* 1BD8 */ jr     $ra
/* 1BDC */ nop

# point (0, 50, -35) in the animal's space for the camera
# export 12
glabel DR_EarthWarrior_getCameraFocus
/* 1BE0 */ lui    $gp, 0x0
/* 1BE4 */ ori    $gp, $gp, 0x0
/* 1BE8 */ nop
/* 1BEC */ addiu  $sp, $sp, -0x88
/* 1BF0 */ sw     $s0, 0x24($sp)
/* 1BF4 */ or     $s0, $a0, $zero
/* 1BF8 */ sw     $ra, 0x2C($sp)
/* 1BFC */ sw     $gp, 0x28($sp)
/* 1C00 */ sw     $a1, 0x8C($sp)
/* 1C04 */ sw     $a2, 0x90($sp)
/* 1C08 */ sw     $a3, 0x94($sp)
/* 1C0C */ lwc1   $f4, 0xC($s0)
/* 1C10 */ lw     $t9, GOT_mtxfFromTransform($gp)
/* 1C14 */ lui    $at, 0x3F80
/* 1C18 */ swc1   $f4, 0x3C($sp)
/* 1C1C */ lwc1   $f6, 0x10($s0)
/* 1C20 */ mtc1   $at, $f10
/* 1C24 */ addiu  $a0, $sp, 0x48
/* 1C28 */ swc1   $f6, 0x40($sp)
/* 1C2C */ lwc1   $f8, 0x14($s0)
/* 1C30 */ addiu  $a1, $sp, 0x30
/* 1C34 */ swc1   $f8, 0x44($sp)
/* 1C38 */ lh     $t6, 0x0($s0)
/* 1C3C */ sh     $t6, 0x30($sp)
/* 1C40 */ lh     $t7, 0x2($s0)
/* 1C44 */ sh     $t7, 0x32($sp)
/* 1C48 */ lh     $t8, 0x4($s0)
/* 1C4C */ swc1   $f10, 0x38($sp)
/* 1C50 */ jalr   $t9
/* 1C54 */ sh     $t8, 0x34($sp)
/* 1C58 */ lw     $t9, 0x8C($sp)
/* 1C5C */ lw     $gp, 0x28($sp)
/* 1C60 */ lw     $t0, 0x90($sp)
/* 1C64 */ sw     $t9, 0x10($sp)
/* 1C68 */ lw     $t9, GOT_mtxfTransformPoint($gp)
/* 1C6C */ lw     $t1, 0x94($sp)
/* 1C70 */ addiu  $a0, $sp, 0x48
/* 1C74 */ addiu  $a1, $zero, 0x0
/* 1C78 */ lui    $a2, 0x4248
/* 1C7C */ lui    $a3, 0xC20C
/* 1C80 */ sw     $t0, 0x14($sp)
/* 1C84 */ jalr   $t9
/* 1C88 */ sw     $t1, 0x18($sp)
/* 1C8C */ lw     $gp, 0x28($sp)
/* 1C90 */ lw     $ra, 0x2C($sp)
/* 1C94 */ lw     $s0, 0x24($sp)
/* 1C98 */ addiu  $sp, $sp, 0x88
/* 1C9C */ jr     $ra
/* 1CA0 */ nop

# always 0
# export 13
glabel DR_EarthWarrior_getRideState
/* 1CA4 */ sw     $a0, 0x0($sp)
/* 1CA8 */ or     $v0, $zero, $zero
/* 1CAC */ jr     $ra
/* 1CB0 */ nop

# stores ride state in 0xA5A and sets bits 0x7BC / 0x7D4
# export 14
glabel DR_EarthWarrior_setRideState
/* 1CB4 */ lui    $gp, 0x0
/* 1CB8 */ ori    $gp, $gp, 0x0
/* 1CBC */ nop
/* 1CC0 */ addiu  $sp, $sp, -0x28
/* 1CC4 */ sw     $ra, 0x1C($sp)
/* 1CC8 */ sw     $gp, 0x18($sp)
/* 1CCC */ lw     $v0, 0xB8($a0)
/* 1CD0 */ bnez   $a1, .L1D1C
/* 1CD4 */ sb     $a1, 0xA5A($v0)
/* 1CD8 */ lw     $t9, GOT_bitTableSet($gp)
/* 1CDC */ addiu  $a0, $zero, 0x7BC
/* 1CE0 */ or     $a1, $zero, $zero
/* 1CE4 */ jalr   $t9
/* 1CE8 */ sw     $v0, 0x24($sp)
/* 1CEC */ lw     $gp, 0x18($sp)
/* 1CF0 */ addiu  $a0, $zero, 0x7D4
/* 1CF4 */ addiu  $a1, $zero, 0x1
/* 1CF8 */ lw     $t9, GOT_bitTableSet($gp)
/* 1CFC */ jalr   $t9
/* 1D00 */ nop
/* 1D04 */ lw     $v0, 0x24($sp)
/* 1D08 */ lw     $gp, 0x18($sp)
/* 1D0C */ lbu    $t6, 0x861($v0)
/* 1D10 */ andi   $t7, $t6, 0xFFFE
/* 1D14 */ b      .L1D4C
/* 1D18 */ sb     $t7, 0x861($v0)
.L1D1C:
/* 1D1C */ lw     $t9, GOT_bitTableSet($gp)
/* 1D20 */ addiu  $a0, $zero, 0x7BC
/* 1D24 */ addiu  $a1, $zero, 0x1
/* 1D28 */ jalr   $t9
/* 1D2C */ nop
/* 1D30 */ lw     $gp, 0x18($sp)
/* 1D34 */ addiu  $a0, $zero, 0x7D4
/* 1D38 */ or     $a1, $zero, $zero
/* 1D3C */ lw     $t9, GOT_bitTableSet($gp)
/* 1D40 */ jalr   $t9
/* 1D44 */ nop
/* 1D48 */ lw     $gp, 0x18($sp)
.L1D4C:
/* 1D4C */ lw     $ra, 0x1C($sp)
/* 1D50 */ addiu  $sp, $sp, 0x28
/* 1D54 */ jr     $ra
/* 1D58 */ nop

# same code as DIMSnowHorn1_getSteerLean: always 0: no lean for the rider's blend animation
# export 15
glabel DR_EarthWarrior_getSteerLean
/* 1D5C */ lui    $gp, 0x0
/* 1D60 */ ori    $gp, $gp, 0x0
/* 1D64 */ nop
/* 1D68 */ sw     $a0, 0x0($sp)
/* 1D6C */ mtc1   $zero, $f4
/* 1D70 */ nop
/* 1D74 */ swc1   $f4, 0x0($a1)
/* 1D78 */ sw     $zero, 0x0($a2)
/* 1D7C */ jr     $ra
/* 1D80 */ nop

# returns 5.0 and 0: rider copies the animal's animation progress
# export 16
glabel DR_EarthWarrior_getRiderAnimSpeed
/* 1D84 */ lui    $gp, 0x0
/* 1D88 */ ori    $gp, $gp, 0x0
/* 1D8C */ nop
/* 1D90 */ sw     $a0, 0x0($sp)
/* 1D94 */ lui    $at, 0x40A0
/* 1D98 */ mtc1   $at, $f4
/* 1D9C */ mtc1   $zero, $f0
/* 1DA0 */ swc1   $f4, 0x0($a1)
/* 1DA4 */ jr     $ra
/* 1DA8 */ nop

# always 0
# export 17
glabel DR_EarthWarrior_getRacePlace
/* 1DAC */ sw     $a0, 0x0($sp)
/* 1DB0 */ or     $v0, $zero, $zero
/* 1DB4 */ jr     $ra
/* 1DB8 */ nop

# does nothing
# export 18
glabel DR_EarthWarrior_emptyExport18
/* 1DBC */ sw     $a0, 0x0($sp)
/* 1DC0 */ jr     $ra
/* 1DC4 */ nop

# matrix of attach point 2 at the given scale made current for the rider
# export 19
glabel DR_EarthWarrior_applyRiderMatrix
/* 1DC8 */ lui    $gp, 0x0
/* 1DCC */ ori    $gp, $gp, 0x0
/* 1DD0 */ nop
/* 1DD4 */ addiu  $sp, $sp, -0x50
/* 1DD8 */ sw     $ra, 0x24($sp)
/* 1DDC */ sw     $gp, 0x20($sp)
/* 1DE0 */ sw     $a0, 0x50($sp)
/* 1DE4 */ sw     $a1, 0x54($sp)
/* 1DE8 */ lw     $t9, GOT_objGetAttachMatrix($gp)
/* 1DEC */ lw     $a0, 0x50($sp)
/* 1DF0 */ addiu  $a1, $zero, 0x2
/* 1DF4 */ jalr   $t9
/* 1DF8 */ nop
/* 1DFC */ lw     $gp, 0x20($sp)
/* 1E00 */ addiu  $t6, $sp, 0x40
/* 1E04 */ sw     $v0, 0x4C($sp)
/* 1E08 */ lw     $t9, GOT_objGetDefPoint($gp)
/* 1E0C */ sw     $t6, 0x10($sp)
/* 1E10 */ lw     $a0, 0x50($sp)
/* 1E14 */ addiu  $a1, $zero, 0x2
/* 1E18 */ addiu  $a2, $sp, 0x48
/* 1E1C */ jalr   $t9
/* 1E20 */ addiu  $a3, $sp, 0x44
/* 1E24 */ lwc1   $f4, 0x48($sp)
/* 1E28 */ lwc1   $f6, 0x44($sp)
/* 1E2C */ lwc1   $f8, 0x40($sp)
/* 1E30 */ lw     $t7, 0x50($sp)
/* 1E34 */ sh     $zero, 0x28($sp)
/* 1E38 */ sh     $zero, 0x2A($sp)
/* 1E3C */ sh     $zero, 0x2C($sp)
/* 1E40 */ swc1   $f4, 0x34($sp)
/* 1E44 */ swc1   $f6, 0x38($sp)
/* 1E48 */ swc1   $f8, 0x3C($sp)
/* 1E4C */ lw     $t8, 0x50($t7)
/* 1E50 */ lwc1   $f10, 0x54($sp)
/* 1E54 */ lw     $gp, 0x20($sp)
/* 1E58 */ lwc1   $f16, 0x4($t8)
/* 1E5C */ addiu  $a1, $sp, 0x28
/* 1E60 */ lw     $t9, GOT_mtxfFromTransform($gp)
/* 1E64 */ div.s  $f18, $f10, $f16
/* 1E68 */ lw     $a0, GOT_bss($gp)
/* 1E6C */ addiu  $a0, $a0, %lo(bss_28)
/* 1E70 */ jalr   $t9
/* 1E74 */ swc1   $f18, 0x30($sp)
/* 1E78 */ lw     $gp, 0x20($sp)
/* 1E7C */ lw     $a1, 0x4C($sp)
/* 1E80 */ lw     $a0, GOT_bss($gp)
/* 1E84 */ lw     $t9, GOT_mtxfMulAffine($gp)
/* 1E88 */ addiu  $a0, $a0, %lo(bss_28)
/* 1E8C */ jalr   $t9
/* 1E90 */ or     $a2, $a0, $zero
/* 1E94 */ lw     $gp, 0x20($sp)
/* 1E98 */ lw     $t9, GOT_objSetNextMatrix($gp)
/* 1E9C */ lw     $a0, GOT_bss($gp)
/* 1EA0 */ jalr   $t9
/* 1EA4 */ addiu  $a0, $a0, %lo(bss_28)
/* 1EA8 */ lw     $gp, 0x20($sp)
/* 1EAC */ lw     $ra, 0x24($sp)
/* 1EB0 */ addiu  $sp, $sp, 0x50
/* 1EB4 */ jr     $ra
/* 1EB8 */ nop

# sequence callback; command 14 bursts with particles and sounds
glabel DR_EarthWarrior_seqCallback
/* 1EBC */ lui    $gp, 0x0
/* 1EC0 */ ori    $gp, $gp, 0x0
/* 1EC4 */ nop
/* 1EC8 */ addiu  $sp, $sp, -0x80
/* 1ECC */ sw     $s5, 0x44($sp)
/* 1ED0 */ sw     $s3, 0x3C($sp)
/* 1ED4 */ or     $s3, $a0, $zero
/* 1ED8 */ or     $s5, $a2, $zero
/* 1EDC */ sw     $ra, 0x54($sp)
/* 1EE0 */ sw     $gp, 0x50($sp)
/* 1EE4 */ sw     $s7, 0x4C($sp)
/* 1EE8 */ sw     $s6, 0x48($sp)
/* 1EEC */ sw     $s4, 0x40($sp)
/* 1EF0 */ sw     $s2, 0x38($sp)
/* 1EF4 */ sw     $s1, 0x34($sp)
/* 1EF8 */ sw     $s0, 0x30($sp)
/* 1EFC */ sdc1   $f20, 0x28($sp)
/* 1F00 */ sw     $a1, 0x84($sp)
/* 1F04 */ sw     $a3, 0x8C($sp)
/* 1F08 */ lbu    $t6, 0xAF($s3)
/* 1F0C */ lw     $t9, GOT_D_8008CA24($gp)
/* 1F10 */ lw     $s2, 0xB8($s3)
/* 1F14 */ ori    $t7, $t6, 0x8
/* 1F18 */ sb     $t7, 0xAF($s3)
/* 1F1C */ lw     $t9, 0x4($t9)
/* 1F20 */ addiu  $t8, $zero, 0x3
/* 1F24 */ sw     $t8, 0x10($sp)
/* 1F28 */ lw     $t0, 0x0($t9)
/* 1F2C */ or     $a0, $s3, $zero
/* 1F30 */ or     $a1, $s5, $zero
/* 1F34 */ lw     $t9, 0x14($t0)
/* 1F38 */ addiu  $a3, $zero, 0x3
/* 1F3C */ addiu  $a2, $s2, 0x3B8
/* 1F40 */ jalr   $t9
/* 1F44 */ nop
/* 1F48 */ beqz   $v0, .L1F58
/* 1F4C */ lw     $gp, 0x50($sp)
/* 1F50 */ b      .L2144
/* 1F54 */ addiu  $v0, $zero, 0x1
.L1F58:
/* 1F58 */ lw     $v0, 0xA60($s2)
/* 1F5C */ sll    $t2, $v0, 1
/* 1F60 */ bgez   $t2, .L1FE8
/* 1F64 */ sll    $t4, $v0, 2
/* 1F68 */ bltzl  $t4, .L1FEC
/* 1F6C */ lbu    $a0, 0x98($s5)
/* 1F70 */ lw     $t9, GOT_objGetGroup($gp)
/* 1F74 */ addiu  $a0, $zero, 0x19
/* 1F78 */ addiu  $a1, $sp, 0x70
/* 1F7C */ jalr   $t9
/* 1F80 */ nop
/* 1F84 */ lw     $t5, 0x70($sp)
/* 1F88 */ lw     $gp, 0x50($sp)
/* 1F8C */ or     $s0, $zero, $zero
/* 1F90 */ blez   $t5, .L1FDC
/* 1F94 */ lui    $at, 0x4080
/* 1F98 */ mtc1   $at, $f20
/* 1F9C */ or     $s1, $v0, $zero
.L1FA0:
/* 1FA0 */ lw     $a0, 0x0($s1)
/* 1FA4 */ lwc1   $f4, 0x10($s3)
/* 1FA8 */ lw     $t6, 0x68($a0)
/* 1FAC */ add.s  $f6, $f4, $f20
/* 1FB0 */ lw     $t7, 0x0($t6)
/* 1FB4 */ mfc1   $a1, $f6
/* 1FB8 */ lw     $t9, 0x40($t7)
/* 1FBC */ jalr   $t9
/* 1FC0 */ nop
/* 1FC4 */ lw     $t8, 0x70($sp)
/* 1FC8 */ addiu  $s0, $s0, 0x1
/* 1FCC */ addiu  $s1, $s1, 0x4
/* 1FD0 */ slt    $at, $s0, $t8
/* 1FD4 */ bnez   $at, .L1FA0
/* 1FD8 */ lw     $gp, 0x50($sp)
.L1FDC:
/* 1FDC */ lbu    $t1, 0xA60($s2)
/* 1FE0 */ ori    $t2, $t1, 0x20
/* 1FE4 */ sb     $t2, 0xA60($s2)
.L1FE8:
/* 1FE8 */ lbu    $a0, 0x98($s5)
.L1FEC:
/* 1FEC */ or     $s4, $s5, $zero
/* 1FF0 */ addiu  $s7, $zero, 0xE
/* 1FF4 */ blez   $a0, .L2140
/* 1FF8 */ addiu  $s1, $zero, 0xA
/* 1FFC */ lw     $s6, GOT_gDLL_amsfx($gp)
/* 2000 */ lw     $s2, GOT_gDLL_partfx($gp)
/* 2004 */ lbu    $v0, 0x8E($s4)
.L2008:
/* 2008 */ beq    $v0, $s1, .L2020
/* 200C */ nop
/* 2010 */ beql   $v0, $s7, .L202C
/* 2014 */ lw     $t3, 0x0($s6)
/* 2018 */ b      .L2130
/* 201C */ addu   $v1, $a0, $s5
.L2020:
/* 2020 */ b      .L2130
/* 2024 */ addu   $v1, $a0, $s5
/* 2028 */ lw     $t3, 0x0($s6)
.L202C:
/* 202C */ sw     $zero, 0x10($sp)
/* 2030 */ sw     $zero, 0x14($sp)
/* 2034 */ sw     $zero, 0x18($sp)
/* 2038 */ lw     $t4, 0x0($t3)
/* 203C */ or     $a0, $s3, $zero
/* 2040 */ addiu  $a1, $zero, 0x57
/* 2044 */ lw     $t9, 0xC($t4)  # gDLL_amsfx[2]
/* 2048 */ addiu  $a2, $zero, 0x7F
/* 204C */ or     $a3, $zero, $zero
/* 2050 */ jalr   $t9
/* 2054 */ nop
/* 2058 */ lw     $t5, 0x0($s6)
/* 205C */ sw     $zero, 0x10($sp)
/* 2060 */ sw     $zero, 0x14($sp)
/* 2064 */ sw     $zero, 0x18($sp)
/* 2068 */ lw     $t6, 0x0($t5)
/* 206C */ lw     $gp, 0x50($sp)
/* 2070 */ or     $a0, $s3, $zero
/* 2074 */ lw     $t9, 0xC($t6)  # gDLL_amsfx[2]
/* 2078 */ addiu  $a1, $zero, 0x9E
/* 207C */ addiu  $a2, $zero, 0x7F
/* 2080 */ jalr   $t9
/* 2084 */ or     $a3, $zero, $zero
/* 2088 */ lw     $gp, 0x50($sp)
/* 208C */ or     $s0, $zero, $zero
.L2090:
/* 2090 */ lw     $t8, 0x0($s2)
/* 2094 */ addiu  $t7, $zero, -0x1
/* 2098 */ sw     $t7, 0x10($sp)
/* 209C */ sw     $zero, 0x14($sp)
/* 20A0 */ lw     $t0, 0x0($t8)
/* 20A4 */ or     $a0, $s3, $zero
/* 20A8 */ addiu  $a1, $zero, 0x3C
/* 20AC */ lw     $t9, 0x8($t0)  # gDLL_partfx[1]
/* 20B0 */ or     $a2, $zero, $zero
/* 20B4 */ addiu  $a3, $zero, 0x2
/* 20B8 */ jalr   $t9
/* 20BC */ nop
/* 20C0 */ addiu  $s0, $s0, 0x1
/* 20C4 */ bne    $s0, $s1, .L2090
/* 20C8 */ lw     $gp, 0x50($sp)
/* 20CC */ lw     $t9, GOT_dllLoad($gp)
/* 20D0 */ addiu  $a0, $zero, 0x1005
/* 20D4 */ addiu  $a1, $zero, 0x1
/* 20D8 */ jalr   $t9
/* 20DC */ nop
/* 20E0 */ addiu  $t1, $zero, -0x1
/* 20E4 */ sw     $t1, 0x10($sp)
/* 20E8 */ sw     $zero, 0x14($sp)
/* 20EC */ lw     $t2, 0x0($v0)
/* 20F0 */ lw     $gp, 0x50($sp)
/* 20F4 */ or     $s0, $v0, $zero
/* 20F8 */ lw     $t9, 0x4($t2)
/* 20FC */ or     $a0, $s3, $zero
/* 2100 */ or     $a1, $zero, $zero
/* 2104 */ or     $a2, $zero, $zero
/* 2108 */ jalr   $t9
/* 210C */ addiu  $a3, $zero, 0x2
/* 2110 */ lw     $gp, 0x50($sp)
/* 2114 */ or     $a0, $s0, $zero
/* 2118 */ lw     $t9, GOT_dllFree($gp)
/* 211C */ jalr   $t9
/* 2120 */ nop
/* 2124 */ lbu    $a0, 0x98($s5)
/* 2128 */ lw     $gp, 0x50($sp)
/* 212C */ addu   $v1, $a0, $s5
.L2130:
/* 2130 */ addiu  $s4, $s4, 0x1
/* 2134 */ sltu   $at, $s4, $v1
/* 2138 */ bnel   $at, $zero, .L2008
/* 213C */ lbu    $v0, 0x8E($s4)
.L2140:
/* 2140 */ or     $v0, $zero, $zero
.L2144:
/* 2144 */ lw     $ra, 0x54($sp)
/* 2148 */ ldc1   $f20, 0x28($sp)
/* 214C */ lw     $s0, 0x30($sp)
/* 2150 */ lw     $s1, 0x34($sp)
/* 2154 */ lw     $s2, 0x38($sp)
/* 2158 */ lw     $s3, 0x3C($sp)
/* 215C */ lw     $s4, 0x40($sp)
/* 2160 */ lw     $s5, 0x44($sp)
/* 2164 */ lw     $s6, 0x48($sp)
/* 2168 */ lw     $s7, 0x4C($sp)
/* 216C */ jr     $ra
/* 2170 */ addiu  $sp, $sp, 0x80

# same code as Sabre_stopMoving: sets all speeds to 0
glabel DR_EarthWarrior_stopMoving
/* 2174 */ lui    $gp, 0x0
/* 2178 */ ori    $gp, $gp, 0x0
/* 217C */ nop
/* 2180 */ mtc1   $zero, $f0
/* 2184 */ nop
/* 2188 */ swc1   $f0, 0x28C($a1)
/* 218C */ swc1   $f0, 0x27C($a1)
/* 2190 */ swc1   $f0, 0x278($a1)
/* 2194 */ swc1   $f0, 0x24($a0)
/* 2198 */ swc1   $f0, 0x28($a0)
/* 219C */ swc1   $f0, 0x2C($a0)
/* 21A0 */ jr     $ra
/* 21A4 */ nop

# state 0: sets flag 0x20 unless variant 1, goes to state 1
glabel DR_EarthWarrior_stateStart
/* 21A8 */ sw     $a1, 0x4($sp)
/* 21AC */ sw     $a2, 0x8($sp)
/* 21B0 */ lw     $v0, 0xB8($a0)
/* 21B4 */ addiu  $at, $zero, 0x1
/* 21B8 */ lbu    $t6, 0xA5C($v0)
/* 21BC */ beql   $t6, $at, .L21D4
/* 21C0 */ addiu  $v0, $zero, 0x2
/* 21C4 */ lhu    $t7, 0xA58($v0)
/* 21C8 */ ori    $t8, $t7, 0x20
/* 21CC */ sh     $t8, 0xA58($v0)
/* 21D0 */ addiu  $v0, $zero, 0x2
.L21D4:
/* 21D4 */ jr     $ra
/* 21D8 */ nop

# state 1: stands with idle animations; walk (4), attack (5), collapse (2) without energy
glabel DR_EarthWarrior_stateStand
/* 21DC */ lui    $gp, 0x0
/* 21E0 */ ori    $gp, $gp, 0x0
/* 21E4 */ nop
/* 21E8 */ addiu  $sp, $sp, -0x28
/* 21EC */ sw     $s0, 0x14($sp)
/* 21F0 */ or     $s0, $a1, $zero
/* 21F4 */ sw     $ra, 0x1C($sp)
/* 21F8 */ sw     $gp, 0x18($sp)
/* 21FC */ sw     $a2, 0x30($sp)
/* 2200 */ lw     $t9, GOT_text($gp)
/* 2204 */ lw     $t6, 0xB8($a0)
/* 2208 */ sw     $a0, 0x28($sp)
/* 220C */ addiu  $t9, $t9, %lo(DR_EarthWarrior_stopMoving)
/* 2210 */ or     $a1, $s0, $zero
/* 2214 */ jalr   $t9
/* 2218 */ sw     $t6, 0x24($sp)
/* 221C */ lb     $t7, 0x33A($s0)
/* 2220 */ lw     $gp, 0x18($sp)
/* 2224 */ beqz   $t7, .L22D8
/* 2228 */ nop
/* 222C */ lw     $t9, GOT_mathRnd($gp)
/* 2230 */ or     $a0, $zero, $zero
/* 2234 */ addiu  $a1, $zero, 0x5
/* 2238 */ jalr   $t9
/* 223C */ nop
/* 2240 */ bnez   $v0, .L2290
/* 2244 */ lw     $gp, 0x18($sp)
/* 2248 */ lw     $t9, GOT_mathRnd($gp)
/* 224C */ or     $a0, $zero, $zero
/* 2250 */ addiu  $a1, $zero, 0x1
/* 2254 */ jalr   $t9
/* 2258 */ nop
/* 225C */ lw     $gp, 0x18($sp)
/* 2260 */ sll    $t8, $v0, 2
/* 2264 */ sll    $t1, $v0, 1
/* 2268 */ lw     $t9, GOT_data($gp)
/* 226C */ lw     $t2, GOT_data($gp)
/* 2270 */ addiu  $t9, $t9, %lo(data_AC)
/* 2274 */ addu   $t0, $t8, $t9
/* 2278 */ lwc1   $f4, 0x0($t0)
/* 227C */ addiu  $t2, $t2, %lo(data_A8)
/* 2280 */ addu   $t3, $t1, $t2
/* 2284 */ swc1   $f4, 0x298($s0)
/* 2288 */ b      .L2298
/* 228C */ lh     $a1, 0x0($t3)
.L2290:
/* 2290 */ lw     $a1, GOT_data($gp)
/* 2294 */ lh     $a1, %lo(data_DC)($a1)
.L2298:
/* 2298 */ lw     $at, GOT_ro($gp)
/* 229C */ addiu  $a2, $zero, 0x0
/* 22A0 */ or     $a3, $zero, $zero
/* 22A4 */ lwc1   $f6, %lo(ro_3C)($at)
/* 22A8 */ swc1   $f6, 0x298($s0)
/* 22AC */ lw     $t9, GOT_objSetAnim($gp)
/* 22B0 */ lw     $a0, 0x28($sp)
/* 22B4 */ jalr   $t9
/* 22B8 */ nop
/* 22BC */ lw     $gp, 0x18($sp)
/* 22C0 */ lw     $a0, 0x28($sp)
/* 22C4 */ addiu  $a1, $zero, 0x14
/* 22C8 */ lw     $t9, GOT_objSetBlendTime($gp)
/* 22CC */ jalr   $t9
/* 22D0 */ nop
/* 22D4 */ lw     $gp, 0x18($sp)
.L22D8:
/* 22D8 */ lw     $at, GOT_ro($gp)
/* 22DC */ lwc1   $f8, 0x290($s0)
/* 22E0 */ lwc1   $f10, %lo(ro_40)($at)
/* 22E4 */ c.lt.s $f8, $f10
/* 22E8 */ nop
/* 22EC */ bc1fl  .L2308
/* 22F0 */ lw     $t4, 0x24($sp)
/* 22F4 */ mtc1   $zero, $f0
/* 22F8 */ sh     $zero, 0x328($s0)
/* 22FC */ sh     $zero, 0x32A($s0)
/* 2300 */ swc1   $f0, 0x290($s0)
/* 2304 */ lw     $t4, 0x24($sp)
.L2308:
/* 2308 */ mtc1   $zero, $f0
/* 230C */ lh     $t5, 0xA56($t4)
/* 2310 */ bgtzl  $t5, .L2324
/* 2314 */ lb     $t6, 0x272($s0)
/* 2318 */ b      .L2440
/* 231C */ addiu  $v0, $zero, 0x3
/* 2320 */ lb     $t6, 0x272($s0)
.L2324:
/* 2324 */ beql   $t6, $zero, .L2398
/* 2328 */ lwc1   $f4, 0x294($s0)
/* 232C */ lw     $at, GOT_ro($gp)
/* 2330 */ sh     $zero, 0x32C($s0)
/* 2334 */ lw     $a1, GOT_data($gp)
/* 2338 */ lwc1   $f16, %lo(ro_44)($at)
/* 233C */ lui    $at, 0x4190
/* 2340 */ mtc1   $at, $f18
/* 2344 */ swc1   $f16, 0x298($s0)
/* 2348 */ swc1   $f18, 0x2B0($s0)
/* 234C */ lw     $t7, 0x28($sp)
/* 2350 */ lh     $a1, %lo(data_DC)($a1)
/* 2354 */ lh     $t8, 0xA0($t7)
/* 2358 */ beql   $t8, $a1, .L2398
/* 235C */ lwc1   $f4, 0x294($s0)
/* 2360 */ lw     $t9, GOT_objSetAnim($gp)
/* 2364 */ mfc1   $a2, $f0
/* 2368 */ or     $a0, $t7, $zero
/* 236C */ jalr   $t9
/* 2370 */ or     $a3, $zero, $zero
/* 2374 */ lw     $gp, 0x18($sp)
/* 2378 */ lw     $a0, 0x28($sp)
/* 237C */ addiu  $a1, $zero, 0x14
/* 2380 */ lw     $t9, GOT_objSetBlendTime($gp)
/* 2384 */ jalr   $t9
/* 2388 */ nop
/* 238C */ mtc1   $zero, $f0
/* 2390 */ lw     $gp, 0x18($sp)
/* 2394 */ lwc1   $f4, 0x294($s0)
.L2398:
/* 2398 */ c.lt.s $f0, $f4
/* 239C */ nop
/* 23A0 */ bc1fl  .L23C8
/* 23A4 */ lw     $t9, 0x310($s0)
/* 23A8 */ lwc1   $f6, 0x290($s0)
/* 23AC */ c.lt.s $f0, $f6
/* 23B0 */ nop
/* 23B4 */ bc1fl  .L23C8
/* 23B8 */ lw     $t9, 0x310($s0)
/* 23BC */ b      .L2440
/* 23C0 */ addiu  $v0, $zero, 0x5
/* 23C4 */ lw     $t9, 0x310($s0)
.L23C8:
/* 23C8 */ andi   $t0, $t9, 0x8000
/* 23CC */ beqz   $t0, .L23DC
/* 23D0 */ nop
/* 23D4 */ b      .L2440
/* 23D8 */ addiu  $v0, $zero, 0x6
.L23DC:
/* 23DC */ lw     $t9, GOT_mathRnd($gp)
/* 23E0 */ or     $a0, $zero, $zero
/* 23E4 */ addiu  $a1, $zero, 0x3C
/* 23E8 */ jalr   $t9
/* 23EC */ nop
/* 23F0 */ bnez   $v0, .L243C
/* 23F4 */ lw     $gp, 0x18($sp)
/* 23F8 */ lw     $t9, GOT_mathRnd($gp)
/* 23FC */ or     $a0, $zero, $zero
/* 2400 */ addiu  $a1, $zero, 0x2
/* 2404 */ jalr   $t9
/* 2408 */ nop
/* 240C */ lw     $gp, 0x18($sp)
/* 2410 */ lw     $a1, 0x24($sp)
/* 2414 */ sll    $t1, $v0, 2
/* 2418 */ lw     $t2, GOT_data($gp)
/* 241C */ lw     $t9, GOT_objStartJawSoundFrom($gp)
/* 2420 */ lw     $a0, 0x28($sp)
/* 2424 */ addiu  $t2, $t2, %lo(data_8)
/* 2428 */ addu   $a2, $t1, $t2
/* 242C */ or     $a3, $zero, $zero
/* 2430 */ jalr   $t9
/* 2434 */ addiu  $a1, $a1, 0x394
/* 2438 */ lw     $gp, 0x18($sp)
.L243C:
/* 243C */ or     $v0, $zero, $zero
.L2440:
/* 2440 */ lw     $ra, 0x1C($sp)
/* 2444 */ lw     $s0, 0x14($sp)
/* 2448 */ addiu  $sp, $sp, 0x28
/* 244C */ jr     $ra
/* 2450 */ nop

# state 2: lies down exhausted, gets up again when energy is 5 or more
glabel DR_EarthWarrior_stateCollapsed
/* 2454 */ lui    $gp, 0x0
/* 2458 */ ori    $gp, $gp, 0x0
/* 245C */ nop
/* 2460 */ addiu  $sp, $sp, -0x28
/* 2464 */ sw     $s0, 0x14($sp)
/* 2468 */ or     $s0, $a1, $zero
/* 246C */ sw     $ra, 0x1C($sp)
/* 2470 */ sw     $gp, 0x18($sp)
/* 2474 */ sw     $a0, 0x28($sp)
/* 2478 */ sw     $a2, 0x30($sp)
/* 247C */ lw     $t6, 0x28($sp)
/* 2480 */ lw     $t7, 0x0($s0)
/* 2484 */ lui    $at, 0x20
/* 2488 */ lw     $v1, 0xB8($t6)
/* 248C */ or     $t8, $t7, $at
/* 2490 */ sw     $t8, 0x0($s0)
/* 2494 */ addiu  $t9, $zero, 0x3
/* 2498 */ sb     $t9, 0xA62($v1)
/* 249C */ lw     $t0, 0x28($sp)
/* 24A0 */ lh     $t1, 0xA0($t0)
/* 24A4 */ addiu  $t2, $t1, -0xA
/* 24A8 */ sltiu  $at, $t2, 0xA
/* 24AC */ beql   $at, $zero, .L2628
/* 24B0 */ lbu    $t0, 0xA60($v1)
/* 24B4 */ lw     $at, GOT_ro($gp)
/* 24B8 */ sll    $t2, $t2, 2
/* 24BC */ addu   $at, $at, $t2
/* 24C0 */ lw     $t2, %lo(jtbl_48)($at)
/* 24C4 */ addu   $t2, $t2, $gp
/* 24C8 */ jr     $t2
/* 24CC */ nop
.L24D0:
/* 24D0 */ lw     $t3, 0x28($sp)
/* 24D4 */ addiu  $a1, $zero, 0xE
/* 24D8 */ lbu    $t4, 0xAF($t3)
/* 24DC */ or     $a0, $t3, $zero
/* 24E0 */ ori    $t5, $t4, 0x8
/* 24E4 */ sb     $t5, 0xAF($t3)
/* 24E8 */ lb     $t6, 0x33A($s0)
/* 24EC */ beql   $t6, $zero, .L2520
/* 24F0 */ lh     $t7, 0xA56($v1)
/* 24F4 */ lw     $t9, GOT_objSetAnim($gp)
/* 24F8 */ addiu  $a2, $zero, 0x0
/* 24FC */ or     $a3, $zero, $zero
/* 2500 */ jalr   $t9
/* 2504 */ sw     $v1, 0x24($sp)
/* 2508 */ lw     $gp, 0x18($sp)
/* 250C */ lw     $v1, 0x24($sp)
/* 2510 */ lw     $at, GOT_ro($gp)
/* 2514 */ lwc1   $f4, %lo(ro_70)($at)
/* 2518 */ swc1   $f4, 0x298($s0)
/* 251C */ lh     $t7, 0xA56($v1)
.L2520:
/* 2520 */ mtc1   $zero, $f2
/* 2524 */ blez   $t7, .L2688
/* 2528 */ nop
/* 252C */ lwc1   $f0, 0x298($s0)
/* 2530 */ c.lt.s $f2, $f0
/* 2534 */ nop
/* 2538 */ bc1f   .L2688
/* 253C */ nop
/* 2540 */ lw     $t8, 0x310($s0)
/* 2544 */ bnel   $t8, $zero, .L2578
/* 2548 */ neg.s  $f10, $f0
/* 254C */ lwc1   $f6, 0x288($s0)
/* 2550 */ c.eq.s $f2, $f6
/* 2554 */ nop
/* 2558 */ bc1fl  .L2578
/* 255C */ neg.s  $f10, $f0
/* 2560 */ lwc1   $f8, 0x284($s0)
/* 2564 */ c.eq.s $f2, $f8
/* 2568 */ nop
/* 256C */ bc1t   .L2688
/* 2570 */ nop
/* 2574 */ neg.s  $f10, $f0
.L2578:
/* 2578 */ b      .L2688
/* 257C */ swc1   $f10, 0x298($s0)
.L2580:
/* 2580 */ lw     $at, GOT_ro($gp)
/* 2584 */ lwc1   $f16, %lo(ro_74)($at)
/* 2588 */ swc1   $f16, 0x298($s0)
/* 258C */ lh     $v0, 0xA56($v1)
/* 2590 */ beqz   $v0, .L2688
/* 2594 */ slti   $at, $v0, 0x5
/* 2598 */ bnez   $at, .L2688
/* 259C */ lw     $a0, 0x28($sp)
/* 25A0 */ lw     $t9, GOT_objSetAnim($gp)
/* 25A4 */ addiu  $a1, $zero, 0xB
/* 25A8 */ addiu  $a2, $zero, 0x0
/* 25AC */ or     $a3, $zero, $zero
/* 25B0 */ jalr   $t9
/* 25B4 */ sw     $v1, 0x24($sp)
/* 25B8 */ lw     $gp, 0x18($sp)
/* 25BC */ lw     $v1, 0x24($sp)
/* 25C0 */ lw     $at, GOT_ro($gp)
/* 25C4 */ lwc1   $f18, %lo(ro_78)($at)
/* 25C8 */ b      .L2688
/* 25CC */ swc1   $f18, 0x298($s0)
.L25D0:
/* 25D0 */ lb     $t9, 0x33A($s0)
/* 25D4 */ beqz   $t9, .L2688
/* 25D8 */ nop
/* 25DC */ lbu    $t0, 0x861($v1)
/* 25E0 */ lhu    $t2, 0xA58($v1)
/* 25E4 */ addiu  $t7, $zero, 0x9
/* 25E8 */ andi   $t1, $t0, 0xFFFD
/* 25EC */ andi   $t4, $t2, 0x20
/* 25F0 */ beqz   $t4, .L2608
/* 25F4 */ sb     $t1, 0x861($v1)
/* 25F8 */ lbu    $t6, 0xA60($v1)
/* 25FC */ ori    $t3, $t6, 0x8
/* 2600 */ b      .L260C
/* 2604 */ sb     $t3, 0xA60($v1)
.L2608:
/* 2608 */ sb     $t7, 0xA62($v1)
.L260C:
/* 260C */ lbu    $t8, 0x861($v1)
/* 2610 */ addiu  $at, $zero, -0x2
/* 2614 */ addiu  $v0, $zero, 0x2
/* 2618 */ and    $t9, $t8, $at
/* 261C */ b      .L26F0
/* 2620 */ sb     $t9, 0x861($v1)
.L2624:
/* 2624 */ lbu    $t0, 0xA60($v1)
.L2628:
/* 2628 */ addiu  $a1, $zero, 0xA
/* 262C */ addiu  $a2, $zero, 0x0
/* 2630 */ andi   $t1, $t0, 0xFFF7
/* 2634 */ sb     $t1, 0xA60($v1)
/* 2638 */ lw     $t9, GOT_objSetAnim($gp)
/* 263C */ sw     $v1, 0x24($sp)
/* 2640 */ lw     $a0, 0x28($sp)
/* 2644 */ jalr   $t9
/* 2648 */ or     $a3, $zero, $zero
/* 264C */ lw     $v1, 0x24($sp)
/* 2650 */ lw     $gp, 0x18($sp)
/* 2654 */ or     $a1, $s0, $zero
/* 2658 */ lbu    $t2, 0x861($v1)
/* 265C */ lw     $t9, GOT_text($gp)
/* 2660 */ ori    $t4, $t2, 0x2
/* 2664 */ sb     $t4, 0x861($v1)
/* 2668 */ addiu  $t9, $t9, %lo(DR_EarthWarrior_stopMoving)
/* 266C */ jalr   $t9
/* 2670 */ lw     $a0, 0x28($sp)
/* 2674 */ lw     $gp, 0x18($sp)
/* 2678 */ lw     $v1, 0x24($sp)
/* 267C */ lw     $at, GOT_ro($gp)
/* 2680 */ lwc1   $f4, %lo(ro_7C)($at)
/* 2684 */ swc1   $f4, 0x298($s0)
.L2688:
/* 2688 */ lw     $t9, GOT_mathRnd($gp)
/* 268C */ or     $a0, $zero, $zero
/* 2690 */ addiu  $a1, $zero, 0x1E
/* 2694 */ jalr   $t9
/* 2698 */ sw     $v1, 0x24($sp)
/* 269C */ lw     $gp, 0x18($sp)
/* 26A0 */ bnez   $v0, .L26EC
/* 26A4 */ lw     $v1, 0x24($sp)
/* 26A8 */ lw     $t9, GOT_mathRnd($gp)
/* 26AC */ or     $a0, $zero, $zero
/* 26B0 */ addiu  $a1, $zero, 0x4
/* 26B4 */ jalr   $t9
/* 26B8 */ sw     $v1, 0x24($sp)
/* 26BC */ lw     $gp, 0x18($sp)
/* 26C0 */ lw     $v1, 0x24($sp)
/* 26C4 */ sll    $t5, $v0, 2
/* 26C8 */ lw     $t6, GOT_data($gp)
/* 26CC */ lw     $t9, GOT_objStartJawSoundFrom($gp)
/* 26D0 */ lw     $a0, 0x28($sp)
/* 26D4 */ addiu  $t6, $t6, %lo(data_8)
/* 26D8 */ addu   $a2, $t5, $t6
/* 26DC */ or     $a3, $zero, $zero
/* 26E0 */ jalr   $t9
/* 26E4 */ addiu  $a1, $v1, 0x394
/* 26E8 */ lw     $gp, 0x18($sp)
.L26EC:
/* 26EC */ or     $v0, $zero, $zero
.L26F0:
/* 26F0 */ lw     $ra, 0x1C($sp)
/* 26F4 */ lw     $s0, 0x14($sp)
/* 26F8 */ addiu  $sp, $sp, 0x28
/* 26FC */ jr     $ra
/* 2700 */ nop

# state 3: turns on the spot until the angle is small
glabel DR_EarthWarrior_stateTurn
/* 2704 */ lui    $gp, 0x0
/* 2708 */ ori    $gp, $gp, 0x0
/* 270C */ nop
/* 2710 */ addiu  $sp, $sp, -0x20
/* 2714 */ sw     $s0, 0x14($sp)
/* 2718 */ or     $s0, $a1, $zero
/* 271C */ sw     $ra, 0x1C($sp)
/* 2720 */ sw     $gp, 0x18($sp)
/* 2724 */ sw     $a2, 0x28($sp)
/* 2728 */ lw     $t6, 0x0($s0)
/* 272C */ lw     $v0, 0xB8($a0)
/* 2730 */ lui    $at, 0x20
/* 2734 */ or     $t7, $t6, $at
/* 2738 */ sw     $t7, 0x0($s0)
/* 273C */ lh     $t9, 0xA52($v0)
/* 2740 */ addiu  $at, $zero, 0x3
/* 2744 */ lh     $t8, 0x328($s0)
/* 2748 */ div    $zero, $t9, $at
/* 274C */ mflo   $t0
/* 2750 */ slt    $at, $t8, $t0
/* 2754 */ bnez   $at, .L2774
/* 2758 */ nop
/* 275C */ mtc1   $zero, $f0
/* 2760 */ lwc1   $f4, 0x290($s0)
/* 2764 */ c.eq.s $f0, $f4
/* 2768 */ nop
/* 276C */ bc1fl  .L2780
/* 2770 */ lh     $v0, 0x32A($s0)
.L2774:
/* 2774 */ b      .L284C
/* 2778 */ addiu  $v0, $zero, 0x5
/* 277C */ lh     $v0, 0x32A($s0)
.L2780:
/* 2780 */ addiu  $a1, $zero, 0x5
/* 2784 */ slti   $at, $v0, -0xAF
/* 2788 */ beqz   $at, .L2794
/* 278C */ negu   $t1, $v0
/* 2790 */ sh     $t1, 0x32A($s0)
.L2794:
/* 2794 */ lh     $t2, 0xA0($a0)
/* 2798 */ addiu  $at, $zero, 0x5
/* 279C */ beql   $t2, $at, .L27C4
/* 27A0 */ lh     $t3, 0x32A($s0)
/* 27A4 */ lw     $t9, GOT_objSetAnim($gp)
/* 27A8 */ mfc1   $a2, $f0
/* 27AC */ or     $a3, $zero, $zero
/* 27B0 */ jalr   $t9
/* 27B4 */ sw     $a0, 0x20($sp)
/* 27B8 */ lw     $gp, 0x18($sp)
/* 27BC */ lw     $a0, 0x20($sp)
/* 27C0 */ lh     $t3, 0x32A($s0)
.L27C4:
/* 27C4 */ lwc1   $f10, 0x28($sp)
/* 27C8 */ lw     $at, GOT_ro($gp)
/* 27CC */ mtc1   $t3, $f6
/* 27D0 */ lh     $t7, 0x0($a0)
/* 27D4 */ lwc1   $f18, %lo(ro_80)($at)
/* 27D8 */ cvt.s.w $f8, $f6
/* 27DC */ or     $a2, $zero, $zero
/* 27E0 */ mul.s  $f16, $f8, $f10
/* 27E4 */ nop
/* 27E8 */ mul.s  $f4, $f16, $f18
/* 27EC */ trunc.w.s $f6, $f4
/* 27F0 */ mfc1   $a1, $f6
/* 27F4 */ nop
/* 27F8 */ sll    $t5, $a1, 16
/* 27FC */ sra    $a1, $t5, 16
/* 2800 */ sra    $t9, $a1, 4
/* 2804 */ addu   $t8, $t7, $t9
/* 2808 */ lw     $t9, GOT_text($gp)
/* 280C */ sh     $t8, 0x0($a0)
/* 2810 */ addiu  $t9, $t9, %lo(DR_EarthWarrior_turnHead)
/* 2814 */ jalr   $t9
/* 2818 */ nop
/* 281C */ lw     $gp, 0x18($sp)
/* 2820 */ lwc1   $f8, 0x290($s0)
/* 2824 */ lw     $t0, 0x310($s0)
/* 2828 */ lw     $at, GOT_ro($gp)
/* 282C */ or     $v0, $zero, $zero
/* 2830 */ andi   $t1, $t0, 0x8000
/* 2834 */ lwc1   $f10, %lo(ro_84)($at)
/* 2838 */ mul.s  $f16, $f8, $f10
/* 283C */ beqz   $t1, .L284C
/* 2840 */ swc1   $f16, 0x298($s0)
/* 2844 */ b      .L284C
/* 2848 */ addiu  $v0, $zero, 0x6
.L284C:
/* 284C */ lw     $ra, 0x1C($sp)
/* 2850 */ lw     $s0, 0x14($sp)
/* 2854 */ addiu  $sp, $sp, 0x20
/* 2858 */ jr     $ra
/* 285C */ nop

# state 4: walks and runs, animation chosen by speed
glabel DR_EarthWarrior_stateWalk
/* 2860 */ lui    $gp, 0x0
/* 2864 */ ori    $gp, $gp, 0x0
/* 2868 */ nop
/* 286C */ addiu  $sp, $sp, -0x48
/* 2870 */ sw     $s0, 0x14($sp)
/* 2874 */ mtc1   $a2, $f12
/* 2878 */ or     $s0, $a1, $zero
/* 287C */ sw     $ra, 0x1C($sp)
/* 2880 */ sw     $gp, 0x18($sp)
/* 2884 */ lw     $t6, 0x0($s0)
/* 2888 */ lb     $t8, 0x272($s0)
/* 288C */ lui    $at, 0x20
/* 2890 */ lw     $a3, 0xB8($a0)
/* 2894 */ or     $t7, $t6, $at
/* 2898 */ addiu  $t1, $zero, 0x1
/* 289C */ beqz   $t8, .L28AC
/* 28A0 */ sw     $t7, 0x0($s0)
/* 28A4 */ sh     $zero, 0x32A($s0)
/* 28A8 */ sh     $zero, 0x328($s0)
.L28AC:
/* 28AC */ lw     $at, GOT_ro($gp)
/* 28B0 */ lwc1   $f4, 0x290($s0)
/* 28B4 */ lwc1   $f6, %lo(ro_88)($at)
/* 28B8 */ c.lt.s $f4, $f6
/* 28BC */ nop
/* 28C0 */ bc1fl  .L28DC
/* 28C4 */ lh     $v0, 0x32A($s0)
/* 28C8 */ mtc1   $zero, $f14
/* 28CC */ sh     $zero, 0x328($s0)
/* 28D0 */ sh     $zero, 0x32A($s0)
/* 28D4 */ swc1   $f14, 0x290($s0)
/* 28D8 */ lh     $v0, 0x32A($s0)
.L28DC:
/* 28DC */ slti   $at, $v0, -0x1000
/* 28E0 */ beqz   $at, .L28F0
/* 28E4 */ addiu  $t9, $zero, -0x1000
/* 28E8 */ b      .L2908
/* 28EC */ sh     $t9, 0x32A($s0)
.L28F0:
/* 28F0 */ slti   $at, $v0, 0x1001
/* 28F4 */ bnez   $at, .L2904
/* 28F8 */ or     $v1, $v0, $zero
/* 28FC */ b      .L2904
/* 2900 */ addiu  $v1, $zero, 0x1000
.L2904:
/* 2904 */ sh     $v1, 0x32A($s0)
.L2908:
/* 2908 */ lh     $v0, 0x32A($s0)
/* 290C */ bltzl  $v0, .L2920
/* 2910 */ negu   $v1, $v0
/* 2914 */ b      .L2920
/* 2918 */ or     $v1, $v0, $zero
/* 291C */ negu   $v1, $v0
.L2920:
/* 2920 */ lh     $t2, 0xA52($a3)
/* 2924 */ slt    $at, $t2, $v1
/* 2928 */ beql   $at, $zero, .L2978
/* 292C */ mtc1   $v0, $f10
/* 2930 */ mtc1   $v0, $f8
/* 2934 */ lw     $at, GOT_ro($gp)
/* 2938 */ lh     $t6, 0x0($a0)
/* 293C */ cvt.s.w $f10, $f8
/* 2940 */ lwc1   $f4, %lo(ro_8C)($at)
/* 2944 */ mul.s  $f18, $f10, $f12
/* 2948 */ nop
/* 294C */ mul.s  $f6, $f18, $f4
/* 2950 */ trunc.w.s $f8, $f6
/* 2954 */ mfc1   $v1, $f8
/* 2958 */ nop
/* 295C */ sll    $t4, $v1, 16
/* 2960 */ sra    $t5, $t4, 16
/* 2964 */ sra    $t7, $t5, 5
/* 2968 */ addu   $t8, $t6, $t7
/* 296C */ b      .L29BC
/* 2970 */ sh     $t8, 0x0($a0)
/* 2974 */ mtc1   $v0, $f10
.L2978:
/* 2978 */ lui    $at, 0x4210
/* 297C */ mtc1   $at, $f6
/* 2980 */ cvt.s.w $f18, $f10
/* 2984 */ lh     $t9, 0x0($a0)
/* 2988 */ lui    $at, 0x4336
/* 298C */ mtc1   $at, $f10
/* 2990 */ mul.s  $f4, $f18, $f12
/* 2994 */ div.s  $f8, $f4, $f6
/* 2998 */ mtc1   $t9, $f4
/* 299C */ nop
/* 29A0 */ cvt.s.w $f6, $f4
/* 29A4 */ mul.s  $f18, $f8, $f10
/* 29A8 */ add.s  $f8, $f6, $f18
/* 29AC */ trunc.w.s $f10, $f8
/* 29B0 */ mfc1   $t3, $f10
/* 29B4 */ nop
/* 29B8 */ sh     $t3, 0x0($a0)
.L29BC:
/* 29BC */ lh     $t4, 0x32A($s0)
/* 29C0 */ lw     $at, GOT_ro($gp)
/* 29C4 */ lw     $t9, GOT_text($gp)
/* 29C8 */ mtc1   $t4, $f4
/* 29CC */ lwc1   $f8, %lo(ro_90)($at)
/* 29D0 */ addiu  $t9, $t9, %lo(DR_EarthWarrior_turnHead)
/* 29D4 */ cvt.s.w $f6, $f4
/* 29D8 */ swc1   $f12, 0x50($sp)
/* 29DC */ sw     $t1, 0x20($sp)
/* 29E0 */ sw     $a3, 0x2C($sp)
/* 29E4 */ sw     $a0, 0x48($sp)
/* 29E8 */ or     $a2, $zero, $zero
/* 29EC */ mul.s  $f18, $f6, $f12
/* 29F0 */ nop
/* 29F4 */ mul.s  $f10, $f18, $f8
/* 29F8 */ trunc.w.s $f4, $f10
/* 29FC */ mfc1   $a1, $f4
/* 2A00 */ nop
/* 2A04 */ sll    $t6, $a1, 16
/* 2A08 */ jalr   $t9
/* 2A0C */ sra    $a1, $t6, 16
/* 2A10 */ mtc1   $zero, $f14
/* 2A14 */ lwc1   $f0, 0x290($s0)
/* 2A18 */ lui    $at, 0x3F80
/* 2A1C */ mtc1   $at, $f2
/* 2A20 */ c.lt.s $f0, $f14
/* 2A24 */ lw     $gp, 0x18($sp)
/* 2A28 */ lw     $t1, 0x20($sp)
/* 2A2C */ bc1fl  .L2A3C
/* 2A30 */ c.lt.s $f2, $f0
/* 2A34 */ mov.s  $f0, $f14
/* 2A38 */ c.lt.s $f2, $f0
.L2A3C:
/* 2A3C */ nop
/* 2A40 */ bc1f   .L2A4C
/* 2A44 */ nop
/* 2A48 */ mov.s  $f0, $f2
.L2A4C:
/* 2A4C */ lw     $at, GOT_ro($gp)
/* 2A50 */ mtc1   $zero, $f16
/* 2A54 */ lwc1   $f6, %lo(ro_94)($at)
/* 2A58 */ mul.s  $f12, $f0, $f6
/* 2A5C */ c.lt.s $f12, $f16
/* 2A60 */ nop
/* 2A64 */ bc1fl  .L2A74
/* 2A68 */ lwc1   $f0, 0x28C($s0)
/* 2A6C */ mov.s  $f12, $f16
/* 2A70 */ lwc1   $f0, 0x28C($s0)
.L2A74:
/* 2A74 */ lwc1   $f8, 0x2B0($s0)
/* 2A78 */ lwc1   $f4, 0x50($sp)
/* 2A7C */ sub.s  $f18, $f12, $f0
/* 2A80 */ div.s  $f10, $f18, $f8
/* 2A84 */ mul.s  $f6, $f10, $f4
/* 2A88 */ add.s  $f18, $f0, $f6
/* 2A8C */ swc1   $f18, 0x28C($s0)
/* 2A90 */ lw     $t8, 0x48($sp)
/* 2A94 */ lh     $a0, 0x2($t8)
/* 2A98 */ blez   $a0, .L2AD4
/* 2A9C */ nop
/* 2AA0 */ lw     $t9, GOT_sinCosF_A($gp)
/* 2AA4 */ sw     $t1, 0x20($sp)
/* 2AA8 */ swc1   $f12, 0x38($sp)
/* 2AAC */ jalr   $t9
/* 2AB0 */ nop
/* 2AB4 */ lw     $gp, 0x18($sp)
/* 2AB8 */ lwc1   $f12, 0x38($sp)
/* 2ABC */ lw     $t1, 0x20($sp)
/* 2AC0 */ lw     $at, GOT_ro($gp)
/* 2AC4 */ lwc1   $f8, %lo(ro_98)($at)
/* 2AC8 */ mul.s  $f10, $f0, $f8
/* 2ACC */ b      .L2B04
/* 2AD0 */ sub.s  $f12, $f12, $f10
.L2AD4:
/* 2AD4 */ lw     $t9, GOT_sinCosF_A($gp)
/* 2AD8 */ sw     $t1, 0x20($sp)
/* 2ADC */ swc1   $f12, 0x38($sp)
/* 2AE0 */ jalr   $t9
/* 2AE4 */ nop
/* 2AE8 */ lw     $gp, 0x18($sp)
/* 2AEC */ lwc1   $f12, 0x38($sp)
/* 2AF0 */ lw     $t1, 0x20($sp)
/* 2AF4 */ lw     $at, GOT_ro($gp)
/* 2AF8 */ lwc1   $f4, %lo(ro_9C)($at)
/* 2AFC */ mul.s  $f6, $f0, $f4
/* 2B00 */ sub.s  $f12, $f12, $f6
.L2B04:
/* 2B04 */ lwc1   $f0, 0x278($s0)
/* 2B08 */ lwc1   $f8, 0x2B0($s0)
/* 2B0C */ lwc1   $f4, 0x50($sp)
/* 2B10 */ sub.s  $f18, $f12, $f0
/* 2B14 */ lw     $a2, 0x48($sp)
/* 2B18 */ lw     $t9, GOT_data($gp)
/* 2B1C */ or     $t0, $zero, $zero
/* 2B20 */ div.s  $f10, $f18, $f8
/* 2B24 */ or     $v1, $zero, $zero
/* 2B28 */ mul.s  $f6, $f10, $f4
/* 2B2C */ add.s  $f18, $f0, $f6
/* 2B30 */ swc1   $f18, 0x278($s0)
/* 2B34 */ lh     $a0, 0xA0($a2)
/* 2B38 */ lh     $t9, %lo(data_DC)($t9)
/* 2B3C */ lwc1   $f2, 0x98($a2)
/* 2B40 */ beql   $a0, $t9, .L2B7C
/* 2B44 */ sltiu  $at, $v1, 0x5
/* 2B48 */ lw     $t3, GOT_data($gp)
/* 2B4C */ sll    $t2, $zero, 1
/* 2B50 */ addiu  $a1, $zero, 0x5
/* 2B54 */ addiu  $t3, $t3, %lo(data_DC)
/* 2B58 */ addu   $v0, $t2, $t3
/* 2B5C */ lh     $t4, 0x2($v0)
.L2B60:
/* 2B60 */ addiu  $v1, $v1, 0x1
/* 2B64 */ addiu  $v0, $v0, 0x2
/* 2B68 */ beql   $a0, $t4, .L2B7C
/* 2B6C */ sltiu  $at, $v1, 0x5
/* 2B70 */ bnel   $v1, $a1, .L2B60
/* 2B74 */ lh     $t4, 0x2($v0)
/* 2B78 */ sltiu  $at, $v1, 0x5
.L2B7C:
/* 2B7C */ bnez   $at, .L2B88
/* 2B80 */ nop
/* 2B84 */ or     $v1, $zero, $zero
.L2B88:
/* 2B88 */ lw     $at, GOT_ro($gp)
/* 2B8C */ lwc1   $f8, 0x28C($s0)
/* 2B90 */ lw     $t9, GOT_mathRnd($gp)
/* 2B94 */ lwc1   $f10, %lo(ro_A0)($at)
/* 2B98 */ lui    $at, 0x4248
/* 2B9C */ mtc1   $at, $f6
/* 2BA0 */ div.s  $f4, $f8, $f10
/* 2BA4 */ addiu  $t7, $zero, 0x46
/* 2BA8 */ swc1   $f2, 0x34($sp)
/* 2BAC */ sw     $t1, 0x20($sp)
/* 2BB0 */ sw     $t0, 0x3C($sp)
/* 2BB4 */ sw     $v1, 0x44($sp)
/* 2BB8 */ or     $a0, $zero, $zero
/* 2BBC */ mul.s  $f18, $f4, $f6
/* 2BC0 */ trunc.w.s $f8, $f18
/* 2BC4 */ mfc1   $t6, $f8
/* 2BC8 */ jalr   $t9
/* 2BCC */ subu   $a1, $t7, $t6
/* 2BD0 */ mtc1   $zero, $f14
/* 2BD4 */ lw     $gp, 0x18($sp)
/* 2BD8 */ lw     $v1, 0x44($sp)
/* 2BDC */ lw     $t0, 0x3C($sp)
/* 2BE0 */ lw     $t1, 0x20($sp)
/* 2BE4 */ bnez   $v0, .L2C54
/* 2BE8 */ lwc1   $f2, 0x34($sp)
/* 2BEC */ lw     $t9, GOT_mathRnd($gp)
/* 2BF0 */ or     $a0, $zero, $zero
/* 2BF4 */ addiu  $a1, $zero, 0x3
/* 2BF8 */ sw     $v1, 0x44($sp)
/* 2BFC */ sw     $t0, 0x3C($sp)
/* 2C00 */ sw     $t1, 0x20($sp)
/* 2C04 */ jalr   $t9
/* 2C08 */ swc1   $f2, 0x34($sp)
/* 2C0C */ lw     $gp, 0x18($sp)
/* 2C10 */ sll    $t8, $v0, 2
/* 2C14 */ lw     $a1, 0x2C($sp)
/* 2C18 */ lw     $t9, GOT_data($gp)
/* 2C1C */ lw     $a0, 0x48($sp)
/* 2C20 */ or     $a3, $zero, $zero
/* 2C24 */ addiu  $t9, $t9, %lo(data_8)
/* 2C28 */ addu   $a2, $t8, $t9
/* 2C2C */ lw     $t9, GOT_objStartJawSoundFrom($gp)
/* 2C30 */ addiu  $a1, $a1, 0x394
/* 2C34 */ jalr   $t9
/* 2C38 */ nop
/* 2C3C */ mtc1   $zero, $f14
/* 2C40 */ lw     $gp, 0x18($sp)
/* 2C44 */ lw     $v1, 0x44($sp)
/* 2C48 */ lw     $t0, 0x3C($sp)
/* 2C4C */ lw     $t1, 0x20($sp)
/* 2C50 */ lwc1   $f2, 0x34($sp)
.L2C54:
/* 2C54 */ lw     $t3, GOT_data($gp)
/* 2C58 */ or     $a0, $v1, $zero
/* 2C5C */ sll    $t2, $a0, 3
/* 2C60 */ addiu  $t3, $t3, %lo(data_B4)
/* 2C64 */ addu   $v0, $t2, $t3
/* 2C68 */ addiu  $a0, $zero, 0x1
/* 2C6C */ lwc1   $f0, 0x28C($s0)
/* 2C70 */ lwc1   $f10, 0x0($v0)
.L2C74:
/* 2C74 */ c.lt.s $f0, $f10
/* 2C78 */ nop
/* 2C7C */ bc1fl  .L2CA4
/* 2C80 */ lwc1   $f4, 0x4($v0)
/* 2C84 */ bne    $v1, $a0, .L2C94
/* 2C88 */ addiu  $v0, $v0, -0x8
/* 2C8C */ b      .L2D6C
/* 2C90 */ addiu  $v0, $zero, 0x2
.L2C94:
/* 2C94 */ addiu  $v1, $v1, -0x1
/* 2C98 */ b      .L2CD0
/* 2C9C */ or     $t0, $a0, $zero
/* 2CA0 */ lwc1   $f4, 0x4($v0)
.L2CA4:
/* 2CA4 */ c.le.s $f4, $f0
/* 2CA8 */ nop
/* 2CAC */ bc1fl  .L2CD0
/* 2CB0 */ or     $t1, $zero, $zero
/* 2CB4 */ bnez   $v1, .L2CC0
/* 2CB8 */ addiu  $t0, $zero, 0x1
/* 2CBC */ mov.s  $f2, $f14
.L2CC0:
/* 2CC0 */ addiu  $v1, $v1, 0x1
/* 2CC4 */ b      .L2CD0
/* 2CC8 */ addiu  $v0, $v0, 0x8
/* 2CCC */ or     $t1, $zero, $zero
.L2CD0:
/* 2CD0 */ bnel   $t1, $zero, .L2C74
/* 2CD4 */ lwc1   $f10, 0x0($v0)
/* 2CD8 */ beqz   $t0, .L2D20
/* 2CDC */ lw     $a0, 0x48($sp)
/* 2CE0 */ lw     $t5, GOT_data($gp)
/* 2CE4 */ lw     $t9, GOT_objSetAnim($gp)
/* 2CE8 */ sll    $t4, $v1, 1
/* 2CEC */ addiu  $t5, $t5, %lo(data_DC)
/* 2CF0 */ addu   $t7, $t4, $t5
/* 2CF4 */ mfc1   $a2, $f2
/* 2CF8 */ lh     $a1, 0x0($t7)
/* 2CFC */ jalr   $t9
/* 2D00 */ or     $a3, $zero, $zero
/* 2D04 */ lw     $gp, 0x18($sp)
/* 2D08 */ lw     $a0, 0x48($sp)
/* 2D0C */ addiu  $a1, $zero, 0xA
/* 2D10 */ lw     $t9, GOT_objSetBlendTime($gp)
/* 2D14 */ jalr   $t9
/* 2D18 */ nop
/* 2D1C */ lw     $gp, 0x18($sp)
.L2D20:
/* 2D20 */ lw     $t9, GOT_objCalcAnimSpeed($gp)
/* 2D24 */ lw     $a0, 0x48($sp)
/* 2D28 */ lw     $a1, 0x278($s0)
/* 2D2C */ jalr   $t9
/* 2D30 */ addiu  $a2, $s0, 0x298
/* 2D34 */ lw     $t6, 0x310($s0)
/* 2D38 */ lw     $gp, 0x18($sp)
/* 2D3C */ or     $v0, $zero, $zero
/* 2D40 */ andi   $t8, $t6, 0x8000
/* 2D44 */ beqz   $t8, .L2D6C
/* 2D48 */ nop
/* 2D4C */ lw     $t9, GOT_joyMaskButtons($gp)
/* 2D50 */ or     $a0, $zero, $zero
/* 2D54 */ ori    $a1, $zero, 0x8000
/* 2D58 */ jalr   $t9
/* 2D5C */ nop
/* 2D60 */ lw     $gp, 0x18($sp)
/* 2D64 */ b      .L2D6C
/* 2D68 */ addiu  $v0, $zero, 0x6
.L2D6C:
/* 2D6C */ lw     $ra, 0x1C($sp)
/* 2D70 */ lw     $s0, 0x14($sp)
/* 2D74 */ addiu  $sp, $sp, 0x48
/* 2D78 */ jr     $ra
/* 2D7C */ nop

# state 5: attack type 5, strength 1 standing, 2 or 3 when running
glabel DR_EarthWarrior_stateAttack
/* 2D80 */ lui    $gp, 0x0
/* 2D84 */ ori    $gp, $gp, 0x0
/* 2D88 */ nop
/* 2D8C */ addiu  $sp, $sp, -0x28
/* 2D90 */ sw     $s0, 0x14($sp)
/* 2D94 */ or     $s0, $a1, $zero
/* 2D98 */ sw     $ra, 0x1C($sp)
/* 2D9C */ sw     $gp, 0x18($sp)
/* 2DA0 */ sw     $a2, 0x30($sp)
/* 2DA4 */ lw     $t6, 0x0($s0)
/* 2DA8 */ lb     $t8, 0x272($s0)
/* 2DAC */ lui    $at, 0x20
/* 2DB0 */ lw     $v0, 0x54($a0)
/* 2DB4 */ lw     $v1, 0xB8($a0)
/* 2DB8 */ or     $t7, $t6, $at
/* 2DBC */ beqz   $t8, .L2EAC
/* 2DC0 */ sw     $t7, 0x0($s0)
/* 2DC4 */ lhu    $t9, 0xA58($v1)
/* 2DC8 */ lw     $at, GOT_ro($gp)
/* 2DCC */ addiu  $a1, $zero, 0x15
/* 2DD0 */ andi   $t0, $t9, 0xFFF7
/* 2DD4 */ sh     $t0, 0xA58($v1)
/* 2DD8 */ lh     $t1, 0x58($v0)
/* 2DDC */ addiu  $a2, $zero, 0x0
/* 2DE0 */ or     $a3, $zero, $zero
/* 2DE4 */ ori    $t2, $t1, 0x200
/* 2DE8 */ sh     $t2, 0x58($v0)
/* 2DEC */ lwc1   $f6, 0x278($s0)
/* 2DF0 */ lwc1   $f4, %lo(ro_A4)($at)
/* 2DF4 */ c.lt.s $f4, $f6
/* 2DF8 */ nop
/* 2DFC */ bc1f   .L2E74
/* 2E00 */ nop
/* 2E04 */ lw     $t9, GOT_objSetAnim($gp)
/* 2E08 */ addiu  $a1, $zero, 0x14
/* 2E0C */ addiu  $a2, $zero, 0x0
/* 2E10 */ or     $a3, $zero, $zero
/* 2E14 */ sw     $v0, 0x24($sp)
/* 2E18 */ sw     $v1, 0x20($sp)
/* 2E1C */ jalr   $t9
/* 2E20 */ sw     $a0, 0x28($sp)
/* 2E24 */ lw     $gp, 0x18($sp)
/* 2E28 */ lw     $v0, 0x24($sp)
/* 2E2C */ lw     $v1, 0x20($sp)
/* 2E30 */ lw     $at, GOT_ro($gp)
/* 2E34 */ lw     $a0, 0x28($sp)
/* 2E38 */ lwc1   $f16, 0x278($s0)
/* 2E3C */ lwc1   $f8, %lo(ro_A8)($at)
/* 2E40 */ lw     $at, GOT_ro($gp)
/* 2E44 */ addiu  $t4, $zero, 0x2
/* 2E48 */ swc1   $f8, 0x298($s0)
/* 2E4C */ lwc1   $f10, %lo(ro_AC)($at)
/* 2E50 */ addiu  $t3, $zero, 0x3
/* 2E54 */ c.lt.s $f10, $f16
/* 2E58 */ nop
/* 2E5C */ bc1f   .L2E6C
/* 2E60 */ nop
/* 2E64 */ b      .L2EAC
/* 2E68 */ sb     $t3, 0x60($v0)
.L2E6C:
/* 2E6C */ b      .L2EAC
/* 2E70 */ sb     $t4, 0x60($v0)
.L2E74:
/* 2E74 */ lw     $t9, GOT_objSetAnim($gp)
/* 2E78 */ sw     $v0, 0x24($sp)
/* 2E7C */ sw     $v1, 0x20($sp)
/* 2E80 */ jalr   $t9
/* 2E84 */ sw     $a0, 0x28($sp)
/* 2E88 */ lw     $gp, 0x18($sp)
/* 2E8C */ lw     $v0, 0x24($sp)
/* 2E90 */ lw     $v1, 0x20($sp)
/* 2E94 */ lw     $at, GOT_ro($gp)
/* 2E98 */ lw     $a0, 0x28($sp)
/* 2E9C */ addiu  $t5, $zero, 0x1
/* 2EA0 */ lwc1   $f18, %lo(ro_B0)($at)
/* 2EA4 */ swc1   $f18, 0x298($s0)
/* 2EA8 */ sb     $t5, 0x60($v0)
.L2EAC:
/* 2EAC */ lw     $at, GOT_ro($gp)
/* 2EB0 */ lwc1   $f0, 0x98($a0)
/* 2EB4 */ addiu  $t0, $zero, 0x5
/* 2EB8 */ lwc1   $f2, %lo(ro_B4)($at)
/* 2EBC */ c.lt.s $f0, $f2
/* 2EC0 */ nop
/* 2EC4 */ bc1fl  .L2F20
/* 2EC8 */ sb     $t0, 0x5F($v0)
/* 2ECC */ lw     $t6, GOT_D_8008C950($gp)
/* 2ED0 */ lwc1   $f4, 0x298($s0)
/* 2ED4 */ lui    $at, 0x4F80
/* 2ED8 */ lbu    $t6, 0x0($t6)
/* 2EDC */ mtc1   $t6, $f6
/* 2EE0 */ bgez   $t6, .L2EF4
/* 2EE4 */ cvt.s.w $f8, $f6
/* 2EE8 */ mtc1   $at, $f10
/* 2EEC */ nop
/* 2EF0 */ add.s  $f8, $f8, $f10
.L2EF4:
/* 2EF4 */ mul.s  $f16, $f4, $f8
/* 2EF8 */ add.s  $f18, $f0, $f16
/* 2EFC */ c.lt.s $f2, $f18
/* 2F00 */ nop
/* 2F04 */ bc1fl  .L2F20
/* 2F08 */ sb     $t0, 0x5F($v0)
/* 2F0C */ lbu    $t7, 0xA60($v1)
/* 2F10 */ andi   $t8, $t7, 0xFFFB
/* 2F14 */ ori    $t9, $t8, 0x4
/* 2F18 */ sb     $t9, 0xA60($v1)
/* 2F1C */ sb     $t0, 0x5F($v0)
.L2F20:
/* 2F20 */ lb     $t1, 0x33A($s0)
/* 2F24 */ beql   $t1, $zero, .L2F44
/* 2F28 */ lh     $t4, 0xA0($a0)
/* 2F2C */ lbu    $t2, 0xA60($v1)
/* 2F30 */ addiu  $v0, $zero, 0x2
/* 2F34 */ andi   $t3, $t2, 0xFFFB
/* 2F38 */ b      .L2F7C
/* 2F3C */ sb     $t3, 0xA60($v1)
/* 2F40 */ lh     $t4, 0xA0($a0)
.L2F44:
/* 2F44 */ addiu  $at, $zero, 0x14
/* 2F48 */ bnel   $t4, $at, .L2F7C
/* 2F4C */ or     $v0, $zero, $zero
/* 2F50 */ lw     $t5, GOT_gDLL_objfsa($gp)
/* 2F54 */ or     $a1, $s0, $zero
/* 2F58 */ lw     $a2, 0x30($sp)
/* 2F5C */ lw     $t5, 0x0($t5)
/* 2F60 */ addiu  $a3, $zero, 0x1
/* 2F64 */ lw     $t6, 0x0($t5)
/* 2F68 */ lw     $t9, 0x20($t6)  # gDLL_objfsa[7]
/* 2F6C */ jalr   $t9
/* 2F70 */ nop
/* 2F74 */ lw     $gp, 0x18($sp)
/* 2F78 */ or     $v0, $zero, $zero
.L2F7C:
/* 2F7C */ lw     $ra, 0x1C($sp)
/* 2F80 */ lw     $s0, 0x14($sp)
/* 2F84 */ addiu  $sp, $sp, 0x28
/* 2F88 */ jr     $ra
/* 2F8C */ nop

# state 6: hurt animation, energy minus one, collapses at 0
glabel DR_EarthWarrior_stateHurt
/* 2F90 */ lui    $gp, 0x0
/* 2F94 */ ori    $gp, $gp, 0x0
/* 2F98 */ nop
/* 2F9C */ addiu  $sp, $sp, -0x28
/* 2FA0 */ sw     $s1, 0x1C($sp)
/* 2FA4 */ or     $s1, $a0, $zero
/* 2FA8 */ sw     $ra, 0x24($sp)
/* 2FAC */ sw     $gp, 0x20($sp)
/* 2FB0 */ sw     $s0, 0x18($sp)
/* 2FB4 */ sw     $a1, 0x2C($sp)
/* 2FB8 */ sw     $a2, 0x30($sp)
/* 2FBC */ lw     $t9, GOT_text($gp)
/* 2FC0 */ lw     $s0, 0xB8($s1)
/* 2FC4 */ or     $a0, $s1, $zero
/* 2FC8 */ addiu  $t9, $t9, %lo(DR_EarthWarrior_stopMoving)
/* 2FCC */ jalr   $t9
/* 2FD0 */ lw     $a1, 0x2C($sp)
/* 2FD4 */ lw     $t6, 0x2C($sp)
/* 2FD8 */ lw     $gp, 0x20($sp)
/* 2FDC */ lb     $t7, 0x272($t6)
/* 2FE0 */ beqz   $t7, .L30A0
/* 2FE4 */ nop
/* 2FE8 */ lh     $t8, 0xA56($s0)
/* 2FEC */ blezl  $t8, .L3048
/* 2FF0 */ lw     $t1, 0xA60($s0)
/* 2FF4 */ lw     $t9, 0xA60($s0)
/* 2FF8 */ addiu  $a1, $zero, 0x7
/* 2FFC */ or     $a0, $s1, $zero
/* 3000 */ srl    $t0, $t9, 31
/* 3004 */ beqz   $t0, .L3028
/* 3008 */ nop
/* 300C */ lw     $t9, GOT_objSetAnim($gp)
/* 3010 */ or     $a0, $s1, $zero
/* 3014 */ addiu  $a2, $zero, 0x0
/* 3018 */ jalr   $t9
/* 301C */ or     $a3, $zero, $zero
/* 3020 */ b      .L3090
/* 3024 */ lw     $gp, 0x20($sp)
.L3028:
/* 3028 */ lw     $t9, GOT_objSetAnim($gp)
/* 302C */ addiu  $a1, $zero, 0x8
/* 3030 */ addiu  $a2, $zero, 0x0
/* 3034 */ jalr   $t9
/* 3038 */ or     $a3, $zero, $zero
/* 303C */ b      .L3090
/* 3040 */ lw     $gp, 0x20($sp)
/* 3044 */ lw     $t1, 0xA60($s0)
.L3048:
/* 3048 */ addiu  $a1, $zero, 0x12
/* 304C */ or     $a0, $s1, $zero
/* 3050 */ srl    $t2, $t1, 31
/* 3054 */ beqz   $t2, .L3078
/* 3058 */ nop
/* 305C */ lw     $t9, GOT_objSetAnim($gp)
/* 3060 */ or     $a0, $s1, $zero
/* 3064 */ addiu  $a2, $zero, 0x0
/* 3068 */ jalr   $t9
/* 306C */ or     $a3, $zero, $zero
/* 3070 */ b      .L3090
/* 3074 */ lw     $gp, 0x20($sp)
.L3078:
/* 3078 */ lw     $t9, GOT_objSetAnim($gp)
/* 307C */ addiu  $a1, $zero, 0x13
/* 3080 */ addiu  $a2, $zero, 0x0
/* 3084 */ jalr   $t9
/* 3088 */ or     $a3, $zero, $zero
/* 308C */ lw     $gp, 0x20($sp)
.L3090:
/* 3090 */ lw     $at, GOT_ro($gp)
/* 3094 */ lw     $t3, 0x2C($sp)
/* 3098 */ lwc1   $f4, %lo(ro_B8)($at)
/* 309C */ swc1   $f4, 0x298($t3)
.L30A0:
/* 30A0 */ lw     $at, GOT_ro($gp)
/* 30A4 */ lwc1   $f8, 0x98($s1)
/* 30A8 */ or     $v0, $zero, $zero
/* 30AC */ lwc1   $f6, %lo(ro_BC)($at)
/* 30B0 */ c.lt.s $f6, $f8
/* 30B4 */ nop
/* 30B8 */ bc1f   .L3108
/* 30BC */ nop
/* 30C0 */ lh     $t4, 0xA56($s0)
/* 30C4 */ addiu  $t5, $t4, -0x1
/* 30C8 */ sh     $t5, 0xA56($s0)
/* 30CC */ lh     $v0, 0xA56($s0)
/* 30D0 */ bgtz   $v0, .L3100
/* 30D4 */ slti   $at, $v0, -0x14
/* 30D8 */ beqz   $at, .L30F8
/* 30DC */ nop
/* 30E0 */ lw     $t9, GOT_bitTableSet($gp)
/* 30E4 */ addiu  $a0, $zero, 0x5DE
/* 30E8 */ addiu  $a1, $zero, 0x1
/* 30EC */ jalr   $t9
/* 30F0 */ nop
/* 30F4 */ lw     $gp, 0x20($sp)
.L30F8:
/* 30F8 */ b      .L3108
/* 30FC */ addiu  $v0, $zero, 0x3
.L3100:
/* 3100 */ b      .L3108
/* 3104 */ addiu  $v0, $zero, 0x2
.L3108:
/* 3108 */ lw     $ra, 0x24($sp)
/* 310C */ lw     $s0, 0x18($sp)
/* 3110 */ lw     $s1, 0x1C($sp)
/* 3114 */ jr     $ra
/* 3118 */ addiu  $sp, $sp, 0x28

# state 7: set at the end of its path; waits for bit 0x5CD, then sets 0x656 and lies down
glabel DR_EarthWarrior_stateWaitAtPathEnd
/* 311C */ lui    $gp, 0x0
/* 3120 */ ori    $gp, $gp, 0x0
/* 3124 */ nop
/* 3128 */ addiu  $sp, $sp, -0x28
/* 312C */ sw     $ra, 0x1C($sp)
/* 3130 */ sw     $gp, 0x18($sp)
/* 3134 */ sw     $a2, 0x30($sp)
/* 3138 */ lw     $t6, 0xB8($a0)
/* 313C */ sw     $t6, 0x24($sp)
/* 3140 */ lb     $t7, 0x272($a1)
/* 3144 */ beqz   $t7, .L3184
/* 3148 */ nop
/* 314C */ lw     $t9, GOT_text($gp)
/* 3150 */ sw     $a0, 0x28($sp)
/* 3154 */ addiu  $t9, $t9, %lo(DR_EarthWarrior_stopMoving)
/* 3158 */ jalr   $t9
/* 315C */ nop
/* 3160 */ lw     $gp, 0x18($sp)
/* 3164 */ lw     $a0, 0x28($sp)
/* 3168 */ addiu  $a2, $zero, 0x0
/* 316C */ lw     $t9, GOT_objSetAnim($gp)
/* 3170 */ lw     $a1, GOT_data($gp)
/* 3174 */ or     $a3, $zero, $zero
/* 3178 */ jalr   $t9
/* 317C */ lh     $a1, %lo(data_DC)($a1)
/* 3180 */ lw     $gp, 0x18($sp)
.L3184:
/* 3184 */ lw     $t9, GOT_bitTableGet($gp)
/* 3188 */ addiu  $a0, $zero, 0x5CF
/* 318C */ jalr   $t9
/* 3190 */ nop
/* 3194 */ bnez   $v0, .L31E4
/* 3198 */ lw     $gp, 0x18($sp)
/* 319C */ lw     $t9, GOT_bitTableGet($gp)
/* 31A0 */ addiu  $a0, $zero, 0x5CD
/* 31A4 */ jalr   $t9
/* 31A8 */ nop
/* 31AC */ beqz   $v0, .L31E4
/* 31B0 */ lw     $gp, 0x18($sp)
/* 31B4 */ lw     $t9, GOT_bitTableSet($gp)
/* 31B8 */ addiu  $a0, $zero, 0x656
/* 31BC */ addiu  $a1, $zero, 0x1
/* 31C0 */ jalr   $t9
/* 31C4 */ nop
/* 31C8 */ lw     $t8, 0x24($sp)
/* 31CC */ lw     $gp, 0x18($sp)
/* 31D0 */ addiu  $v0, $zero, 0x2
/* 31D4 */ lbu    $t9, 0xA60($t8)
/* 31D8 */ ori    $t1, $t9, 0x8
/* 31DC */ b      .L31E8
/* 31E0 */ sb     $t1, 0xA60($t8)
.L31E4:
/* 31E4 */ or     $v0, $zero, $zero
.L31E8:
/* 31E8 */ lw     $ra, 0x1C($sp)
/* 31EC */ addiu  $sp, $sp, 0x28
/* 31F0 */ jr     $ra
/* 31F4 */ nop

# the only entry of the second table; returns 0
glabel DR_EarthWarrior_emptyState
/* 31F8 */ sw     $a0, 0x0($sp)
/* 31FC */ sw     $a1, 0x4($sp)
/* 3200 */ sw     $a2, 0x8($sp)
/* 3204 */ or     $v0, $zero, $zero
/* 3208 */ jr     $ra
/* 320C */ nop

# eases joint 9 towards the given angles, limit 0x1555
glabel DR_EarthWarrior_turnHead
/* 3210 */ lui    $gp, 0x0
/* 3214 */ ori    $gp, $gp, 0x0
/* 3218 */ nop
/* 321C */ addiu  $sp, $sp, -0x20
/* 3220 */ sw     $ra, 0x1C($sp)
/* 3224 */ sw     $gp, 0x18($sp)
/* 3228 */ sw     $a1, 0x24($sp)
/* 322C */ sw     $a2, 0x28($sp)
/* 3230 */ lw     $t9, GOT_objFindJoint($gp)
/* 3234 */ addiu  $a1, $zero, 0x9
/* 3238 */ jalr   $t9
/* 323C */ nop
/* 3240 */ beqz   $v0, .L32DC
/* 3244 */ lw     $gp, 0x18($sp)
/* 3248 */ lh     $v1, 0x2($v0)
/* 324C */ lh     $t6, 0x26($sp)
/* 3250 */ lh     $a0, 0x0($v0)
/* 3254 */ addiu  $t4, $zero, -0x1555
/* 3258 */ subu   $t7, $t6, $v1
/* 325C */ sra    $t8, $t7, 5
/* 3260 */ addu   $t9, $v1, $t8
/* 3264 */ sh     $t9, 0x2($v0)
/* 3268 */ lh     $t0, 0x2A($sp)
/* 326C */ lh     $v1, 0x2($v0)
/* 3270 */ addiu  $t5, $zero, -0x1555
/* 3274 */ subu   $t1, $t0, $a0
/* 3278 */ sra    $t2, $t1, 5
/* 327C */ addu   $t3, $a0, $t2
/* 3280 */ slti   $at, $v1, -0x1555
/* 3284 */ beqz   $at, .L3294
/* 3288 */ sh     $t3, 0x0($v0)
/* 328C */ b      .L32AC
/* 3290 */ sh     $t4, 0x2($v0)
.L3294:
/* 3294 */ slti   $at, $v1, 0x1556
/* 3298 */ bnez   $at, .L32A8
/* 329C */ or     $a0, $v1, $zero
/* 32A0 */ b      .L32A8
/* 32A4 */ addiu  $a0, $zero, 0x1555
.L32A8:
/* 32A8 */ sh     $a0, 0x2($v0)
.L32AC:
/* 32AC */ lh     $v1, 0x2($v0)
/* 32B0 */ slti   $at, $v1, -0x1555
/* 32B4 */ beql   $at, $zero, .L32C8
/* 32B8 */ slti   $at, $v1, 0x1556
/* 32BC */ b      .L32DC
/* 32C0 */ sh     $t5, 0x2($v0)
/* 32C4 */ slti   $at, $v1, 0x1556
.L32C8:
/* 32C8 */ bnez   $at, .L32D8
/* 32CC */ or     $a0, $v1, $zero
/* 32D0 */ b      .L32D8
/* 32D4 */ addiu  $a0, $zero, 0x1555
.L32D8:
/* 32D8 */ sh     $a0, 0x2($v0)
.L32DC:
/* 32DC */ lw     $ra, 0x1C($sp)
/* 32E0 */ addiu  $sp, $sp, 0x20
/* 32E4 */ jr     $ra
/* 32E8 */ nop

# command stored in a path point: 1, 2 or 5 change light effect, subtitle and next talk
glabel DR_EarthWarrior_pathCommand
/* 32EC */ lui    $gp, 0x0
/* 32F0 */ ori    $gp, $gp, 0x0
/* 32F4 */ nop
/* 32F8 */ addiu  $sp, $sp, -0x30
/* 32FC */ sw     $s0, 0x1C($sp)
/* 3300 */ sw     $a1, 0x34($sp)
/* 3304 */ andi   $t6, $a1, 0xFF
/* 3308 */ or     $a1, $t6, $zero
/* 330C */ or     $s0, $a0, $zero
/* 3310 */ sw     $ra, 0x24($sp)
/* 3314 */ sw     $gp, 0x20($sp)
/* 3318 */ addiu  $at, $zero, 0x1
/* 331C */ beq    $a1, $at, .L3380
/* 3320 */ lw     $v1, 0xB8($s0)
/* 3324 */ addiu  $at, $zero, 0x2
/* 3328 */ beq    $a1, $at, .L33B0
/* 332C */ or     $a0, $s0, $zero
/* 3330 */ addiu  $at, $zero, 0x5
/* 3334 */ bnel   $a1, $at, .L340C
/* 3338 */ addiu  $v0, $zero, 0x1
/* 333C */ lhu    $t7, 0xA58($v1)
/* 3340 */ lw     $t0, GOT_gDLL_subtitles($gp)
/* 3344 */ addiu  $t9, $zero, 0xA
/* 3348 */ ori    $t8, $t7, 0x80
/* 334C */ sh     $t8, 0xA58($v1)
/* 3350 */ sb     $t9, 0xA62($v1)
/* 3354 */ lw     $t0, 0x0($t0)
/* 3358 */ lh     $a0, 0x46($s0)
/* 335C */ sw     $v1, 0x2C($sp)
/* 3360 */ lw     $t1, 0x0($t0)
/* 3364 */ addiu  $a1, $zero, 0xCF
/* 3368 */ lw     $t9, 0x24($t1)  # gDLL_subtitles[8]
/* 336C */ jalr   $t9
/* 3370 */ nop
/* 3374 */ lw     $gp, 0x20($sp)
/* 3378 */ beqz   $v0, .L3408
/* 337C */ lw     $v1, 0x2C($sp)
.L3380:
/* 3380 */ addiu  $t2, $zero, 0x2
/* 3384 */ sb     $t2, 0xA62($v1)
/* 3388 */ lw     $t9, GOT_envLightFxStart($gp)
/* 338C */ sw     $zero, 0x14($sp)
/* 3390 */ sw     $zero, 0x10($sp)
/* 3394 */ or     $a0, $s0, $zero
/* 3398 */ or     $a1, $s0, $zero
/* 339C */ addiu  $a2, $zero, 0x22C
/* 33A0 */ jalr   $t9
/* 33A4 */ or     $a3, $zero, $zero
/* 33A8 */ b      .L3408
/* 33AC */ lw     $gp, 0x20($sp)
.L33B0:
/* 33B0 */ lw     $t9, GOT_envLightFxStart($gp)
/* 33B4 */ or     $a1, $s0, $zero
/* 33B8 */ addiu  $a2, $zero, 0x22E
/* 33BC */ or     $a3, $zero, $zero
/* 33C0 */ sw     $zero, 0x10($sp)
/* 33C4 */ sw     $zero, 0x14($sp)
/* 33C8 */ jalr   $t9
/* 33CC */ sw     $v1, 0x2C($sp)
/* 33D0 */ lw     $v1, 0x2C($sp)
/* 33D4 */ lw     $gp, 0x20($sp)
/* 33D8 */ addiu  $a1, $zero, 0xD0
/* 33DC */ lhu    $t3, 0xA58($v1)
/* 33E0 */ lw     $t5, GOT_gDLL_subtitles($gp)
/* 33E4 */ andi   $t4, $t3, 0xFF7F
/* 33E8 */ sh     $t4, 0xA58($v1)
/* 33EC */ lw     $t5, 0x0($t5)
/* 33F0 */ lh     $a0, 0x46($s0)
/* 33F4 */ lw     $t6, 0x0($t5)
/* 33F8 */ lw     $t9, 0x24($t6)  # gDLL_subtitles[8]
/* 33FC */ jalr   $t9
/* 3400 */ nop
/* 3404 */ lw     $gp, 0x20($sp)
.L3408:
/* 3408 */ addiu  $v0, $zero, 0x1
.L340C:
/* 340C */ lw     $ra, 0x24($sp)
/* 3410 */ lw     $s0, 0x1C($sp)
/* 3414 */ addiu  $sp, $sp, 0x30
/* 3418 */ jr     $ra
/* 341C */ nop

# command 1 adds 12 energy and plays a mouth sound
# export 20
glabel DR_EarthWarrior_addEnergy
/* 3420 */ lui    $gp, 0x0
/* 3424 */ ori    $gp, $gp, 0x0
/* 3428 */ nop
/* 342C */ addiu  $sp, $sp, -0x20
/* 3430 */ sw     $ra, 0x1C($sp)
/* 3434 */ sw     $gp, 0x18($sp)
/* 3438 */ sw     $a2, 0x28($sp)
/* 343C */ addiu  $at, $zero, 0x1
/* 3440 */ bne    $a1, $at, .L3474
/* 3444 */ lw     $v0, 0xB8($a0)
/* 3448 */ lh     $t6, 0xA56($v0)
/* 344C */ lw     $a2, GOT_data($gp)
/* 3450 */ addiu  $a1, $v0, 0x394
/* 3454 */ addiu  $t7, $t6, 0xC
/* 3458 */ sh     $t7, 0xA56($v0)
/* 345C */ lw     $t9, GOT_objStartJawSoundFrom($gp)
/* 3460 */ addiu  $a3, $zero, 0x1
/* 3464 */ addiu  $a2, $a2, %lo(data_24)
/* 3468 */ jalr   $t9
/* 346C */ nop
/* 3470 */ lw     $gp, 0x18($sp)
.L3474:
/* 3474 */ lw     $ra, 0x1C($sp)
/* 3478 */ addiu  $sp, $sp, 0x20
/* 347C */ jr     $ra
/* 3480 */ nop
/* 3484 */ nop
/* 3488 */ nop
/* 348C */ nop

dll_rodata
ro_0:
    .asciz " EARTHWALK ENERGY : %i "
    .balign 4
ro_18:
    .asciz " num %i "
    .balign 4
ro_24:
    .word 0x3ECCCCCD  # 0.4f
ro_28:
    .word 0x3E2E147B  # 0.17f
ro_2C:
    .word 0x3F4CCCCD  # 0.8f
ro_30:
    .word 0x3A03126F  # 0.0005f
ro_34:
    .word 0x3B83126F  # 0.004f
ro_38:
    .word 0x39D1B717  # 0.0004f
ro_3C:
    .word 0x3C23D70A  # 0.01f
ro_40:
    .word 0x3DCCCCCD  # 0.1f
ro_44:
    .word 0x3C23D70A  # 0.01f
jtbl_48:
    .gpword .L24D0
    .gpword .L25D0
    .gpword .L2580
    .gpword .L2624
    .gpword .L2580
    .gpword .L2624
    .gpword .L2580
    .gpword .L2580
    .gpword .L2580
    .gpword .L2580
ro_70:
    .word 0x3C23D70A  # 0.01f
ro_74:
    .word 0x3BA3D70A  # 0.005f
ro_78:
    .word 0x3C23D70A  # 0.01f
ro_7C:
    .word 0x3C23D70A  # 0.01f
ro_80:
    .word 0x43360A3D  # 182.04f
ro_84:
    .word 0x3DA3D70A  # 0.08f
ro_88:
    .word 0x3DA3D70A  # 0.08f
ro_8C:
    .word 0x43360A3D  # 182.04f
ro_90:
    .word 0x43360A3D  # 182.04f
ro_94:
    .word 0x402CCCCD  # 2.7f
ro_98:
    .word 0x3E99999A  # 0.3f
ro_9C:
    .word 0x3E19999A  # 0.15f
ro_A0:
    .word 0x402CCCCD  # 2.7f
ro_A4:
    .word 0x3EE66666  # 0.45f
ro_A8:
    .word 0x3CAC0831  # 0.021f
ro_AC:
    .word 0x3FF70A3D  # 1.93f
ro_B0:
    .word 0x3C343958  # 0.011f
ro_B4:
    .word 0x3ECCCCCD  # 0.4f
ro_B8:
    .word 0x3CA3D70A  # 0.02f
ro_BC:
    .word 0x3F666666  # 0.9f

dll_data
data_0:
    .word 0x0854081A
data_4:
    .word 0x08530852
data_8:
    .word 0x08170800
    .word 0x08180800
    .word 0x08191000
    .word 0x081A1000
data_18:
    .word 0x07BF1000
    .word 0x08161000
    .word 0x081C1000
data_24:
    .word 0x08ED1000
data_28:
    .word 0x08550856
    .word 0x08570858
data_30:
    .word 0xC1100000  # -9f
    .word 0x00000000
    .word 0xC1400000  # -12f
    .word 0x41100000  # 9f
    .word 0x00000000
    .word 0xC1400000  # -12f
    .word 0x41100000  # 9f
    .word 0x00000000
    .word 0x41400000  # 12f
    .word 0xC1100000  # -9f
    .word 0x00000000
    .word 0x41400000  # 12f
data_60:
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
data_70:
    .word 0x00000000
    .word 0x00000000
    .word 0x420C0000  # 35f
    .word 0x00000000
    .word 0x00000000
    .word 0xC20C0000  # -35f
data_88:
    .word 0x41C80000  # 25f
    .word 0x41C80000  # 25f
    .word 0x037B037B
data_94:
    .word 0x00000008
    .word 0x00000007
    .word 0x00000009
    .word 0x0000000A
    .word 0x01C80000
data_A8:
    .word 0x00180000
data_AC:
    .word 0x3B4B295F  # 0.0031f
    .word 0x00030003
data_B4:
    .word 0x00000000
    .word 0x3CF5C28F  # 0.03f
    .word 0x3D4CCCCD  # 0.05f
    .word 0x3F333333  # 0.7f
    .word 0x3F19999A  # 0.6f
    .word 0x3F99999A  # 1.2f
    .word 0x3F4CCCCD  # 0.8f
    .word 0x3FF70A3D  # 1.93f
    .word 0x3FDC28F6  # 1.72f
    .word 0x402CCCCD  # 2.7f
data_DC:
    .word 0x00020003
    .word 0x00170016
    .word 0x00040000
data_E8:
    .word 0x01010101
data_EC:
    .word 0x000A000A
    .word 0x00000000
    .word 0x00000000
data_F8:
    .word 0x00140014
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000

dll_bss
bss_0: .space 0x20
bss_20: .space 0x8
bss_28: .space 0x48
