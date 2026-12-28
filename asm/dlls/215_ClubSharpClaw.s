# DLL 215 (id 0x8006): ClubSharpClaw (objects: ClubSharpClaw, SnowClaw)
# text 0x55E0, rodata 0xA0, data 0x1D0, bss 0xC0
.include "dll.inc"

dll_header 9, 1, 1
dll_ctor   ClubSharpClaw_ctor
dll_dtor   ClubSharpClaw_dtor
dll_export ClubSharpClaw_setup  # 0
dll_export ClubSharpClaw_control  # 1
dll_export ClubSharpClaw_update  # 2
dll_export ClubSharpClaw_print  # 3
dll_export ClubSharpClaw_free  # 4
dll_export ClubSharpClaw_getModelFlags  # 5
dll_export ClubSharpClaw_getStateSize  # 6
dll_export ClubSharpClaw_getState  # 7
dll_export ClubSharpClaw_receiveOrder  # 8
dll_header_end

dll_got
got_import gDLL_baddiecontrol, 0x10
got_import objAddObjectType, 0x14
got_import menuGetCurrent, 0x18
got_import gDLL_gameplay, 0x1C
got_import gDLL_animseq, 0x20
got_import objHitsOn, 0x24
got_import gDLL_objfsa, 0x28
got_import objSetNextColour, 0x2C
got_import objDrawModel, 0x30
got_import gDLL_partpoints, 0x34
got_import objFreeObjectType, 0x38
got_import objFreeObject, 0x3C
got_import objGetSidekick, 0x40
got_import objHitsOff, 0x44
got_import bitTableGet, 0x48
got_import objGetPlayer, 0x4C
got_import objBlinkEyes, 0x50
got_import hitAddExtraObject, 0x54
got_import objClearAttack, 0x58
got_import D_8008C958, 0x5C
got_import objTurnHeadTo, 0x60
got_import gDLL_curves, 0x64
got_import sqrtf, 0x68
got_import curveMoveAdvance, 0x6C
got_import D_8008C950, 0x70
got_import arctan2f, 0x74
got_import gDLL_amsfx, 0x78
got_import mathRnd, 0x7C
got_import gDLL_partfx, 0x80
got_import dllLoad, 0x84
got_import dllFree, 0x88
got_import objGetList, 0x8C
got_import objSetAnim, 0x90
got_import objCalcAnimSpeed, 0x94
got_import objSetAttack, 0x98
got_import gDLL_camcontrol, 0x9C
got_import objSendMessage, 0xA0
got_import bitTableSet, 0xA4
got_import bcopy, 0xA8
got_import voxPathUpdate, 0xAC
dll_gp_relocs
    .word ClubSharpClaw_initStates
    .word ClubSharpClaw_ctor
    .word ClubSharpClaw_setup
    .word ClubSharpClaw_control
    .word ClubSharpClaw_update
    .word ClubSharpClaw_print
    .word ClubSharpClaw_free
    .word ClubSharpClaw_seqCallback
    .word ClubSharpClaw_updateCommon
    .word ClubSharpClaw_updateFight
    .word ClubSharpClaw_lookForTarget
    .word ClubSharpClaw_updatePatrol
    .word ClubSharpClaw_playFootsteps
    .word ClubSharpClaw_hitEffect
    .word ClubSharpClaw_orderOthers
    .word ClubSharpClaw_orderOne
    .word ClubSharpClaw_moveStateIdle
    .word ClubSharpClaw_moveStateWalk
    .word ClubSharpClaw_moveStateWaitTurn
    .word ClubSharpClaw_moveStateReady
    .word ClubSharpClaw_moveStateJumpForward
    .word ClubSharpClaw_moveStateJumpBack
    .word ClubSharpClaw_moveStateStepRight
    .word ClubSharpClaw_moveStateStepLeft
    .word ClubSharpClaw_moveStateTurnBackRight
    .word ClubSharpClaw_moveStateTurnBackLeft
    .word ClubSharpClaw_moveStateTurnLeft
    .word ClubSharpClaw_moveStateTurnRight
    .word ClubSharpClaw_moveStateNoticeTaunt
    .word ClubSharpClaw_moveStateUnseenTaunt
    .word ClubSharpClaw_moveStateWaitTaunt
    .word ClubSharpClaw_moveStateBlock
    .word ClubSharpClaw_moveStateHeavyAttack
    .word ClubSharpClaw_moveStateAttackA
    .word ClubSharpClaw_moveStateAttackB
    .word ClubSharpClaw_moveStateHurt
    .word ClubSharpClaw_moveStateFrozen
    .word ClubSharpClaw_moveStateKnockedDown
    .word ClubSharpClaw_moveStateGetUp
    .word ClubSharpClaw_moveStateDie
    .word ClubSharpClaw_moveStateAppear
    .word ClubSharpClaw_stateNotice
    .word ClubSharpClaw_stateAppear
    .word ClubSharpClaw_stateStartFight
    .word ClubSharpClaw_stateCheckRange
    .word ClubSharpClaw_stateEnterFight
    .word ClubSharpClaw_stateHurt
    .word ClubSharpClaw_stateRetreat
    .word ClubSharpClaw_stateDie
    .word ClubSharpClaw_stateDead
    .word ClubSharpClaw_stateChase
    .word ClubSharpClaw_stateFight
    .word ClubSharpClaw_stateDistracted
dll_data_relocs
dll_got_end

dll_text

# fills the two tables: 25 move states (animation) and 14 logic states (decisions)
glabel ClubSharpClaw_initStates
/* 0000 */ lui    $gp, 0x0
/* 0004 */ ori    $gp, $gp, 0x0
/* 0008 */ nop
/* 000C */ lw     $v0, GOT_bss($gp)
/* 0010 */ lw     $v1, GOT_bss($gp)
/* 0014 */ addiu  $v0, $v0, %lo(bss_20)
/* 0018 */ addiu  $v1, $v1, %lo(bss_88)
/* 001C */ lw     $t6, GOT_text($gp)
/* 0020 */ lw     $t7, GOT_text($gp)
/* 0024 */ lw     $t8, GOT_text($gp)
/* 0028 */ lw     $t9, GOT_text($gp)
/* 002C */ lw     $t0, GOT_text($gp)
/* 0030 */ lw     $t1, GOT_text($gp)
/* 0034 */ lw     $t2, GOT_text($gp)
/* 0038 */ lw     $t3, GOT_text($gp)
/* 003C */ lw     $t4, GOT_text($gp)
/* 0040 */ addiu  $t6, $t6, %lo(ClubSharpClaw_moveStateIdle)
/* 0044 */ addiu  $t7, $t7, %lo(ClubSharpClaw_moveStateWalk)
/* 0048 */ addiu  $t8, $t8, %lo(ClubSharpClaw_moveStateWaitTurn)
/* 004C */ addiu  $t9, $t9, %lo(ClubSharpClaw_moveStateReady)
/* 0050 */ addiu  $t0, $t0, %lo(ClubSharpClaw_moveStateJumpForward)
/* 0054 */ addiu  $t1, $t1, %lo(ClubSharpClaw_moveStateJumpBack)
/* 0058 */ addiu  $t2, $t2, %lo(ClubSharpClaw_moveStateStepRight)
/* 005C */ addiu  $t3, $t3, %lo(ClubSharpClaw_moveStateStepLeft)
/* 0060 */ addiu  $t4, $t4, %lo(ClubSharpClaw_moveStateTurnBackRight)
/* 0064 */ sw     $t6, 0x0($v0)
/* 0068 */ sw     $t7, 0x4($v0)
/* 006C */ sw     $t8, 0x8($v0)
/* 0070 */ sw     $t9, 0xC($v0)
/* 0074 */ sw     $t0, 0x10($v0)
/* 0078 */ sw     $t1, 0x14($v0)
/* 007C */ sw     $t2, 0x18($v0)
/* 0080 */ sw     $t3, 0x1C($v0)
/* 0084 */ sw     $t4, 0x20($v0)
/* 0088 */ lw     $t5, GOT_text($gp)
/* 008C */ lw     $t6, GOT_text($gp)
/* 0090 */ lw     $t7, GOT_text($gp)
/* 0094 */ lw     $t8, GOT_text($gp)
/* 0098 */ lw     $t9, GOT_text($gp)
/* 009C */ lw     $t0, GOT_text($gp)
/* 00A0 */ lw     $t1, GOT_text($gp)
/* 00A4 */ lw     $t2, GOT_text($gp)
/* 00A8 */ lw     $t3, GOT_text($gp)
/* 00AC */ lw     $t4, GOT_text($gp)
/* 00B0 */ addiu  $t5, $t5, %lo(ClubSharpClaw_moveStateTurnBackLeft)
/* 00B4 */ addiu  $t6, $t6, %lo(ClubSharpClaw_moveStateTurnLeft)
/* 00B8 */ addiu  $t7, $t7, %lo(ClubSharpClaw_moveStateTurnRight)
/* 00BC */ addiu  $t8, $t8, %lo(ClubSharpClaw_moveStateNoticeTaunt)
/* 00C0 */ addiu  $t9, $t9, %lo(ClubSharpClaw_moveStateUnseenTaunt)
/* 00C4 */ addiu  $t0, $t0, %lo(ClubSharpClaw_moveStateWaitTaunt)
/* 00C8 */ addiu  $t1, $t1, %lo(ClubSharpClaw_moveStateBlock)
/* 00CC */ addiu  $t2, $t2, %lo(ClubSharpClaw_moveStateHeavyAttack)
/* 00D0 */ addiu  $t3, $t3, %lo(ClubSharpClaw_moveStateAttackA)
/* 00D4 */ addiu  $t4, $t4, %lo(ClubSharpClaw_moveStateAttackB)
/* 00D8 */ sw     $t5, 0x24($v0)
/* 00DC */ sw     $t6, 0x28($v0)
/* 00E0 */ sw     $t7, 0x2C($v0)
/* 00E4 */ sw     $t8, 0x30($v0)
/* 00E8 */ sw     $t9, 0x34($v0)
/* 00EC */ sw     $t0, 0x38($v0)
/* 00F0 */ sw     $t1, 0x3C($v0)
/* 00F4 */ sw     $t2, 0x40($v0)
/* 00F8 */ sw     $t3, 0x44($v0)
/* 00FC */ sw     $t4, 0x48($v0)
/* 0100 */ lw     $t5, GOT_text($gp)
/* 0104 */ lw     $t6, GOT_text($gp)
/* 0108 */ lw     $t7, GOT_text($gp)
/* 010C */ lw     $t8, GOT_text($gp)
/* 0110 */ lw     $t9, GOT_text($gp)
/* 0114 */ lw     $t0, GOT_text($gp)
/* 0118 */ lw     $t1, GOT_text($gp)
/* 011C */ lw     $t2, GOT_text($gp)
/* 0120 */ lw     $t3, GOT_text($gp)
/* 0124 */ lw     $t4, GOT_text($gp)
/* 0128 */ addiu  $t5, $t5, %lo(ClubSharpClaw_moveStateHurt)
/* 012C */ addiu  $t6, $t6, %lo(ClubSharpClaw_moveStateFrozen)
/* 0130 */ addiu  $t7, $t7, %lo(ClubSharpClaw_moveStateKnockedDown)
/* 0134 */ addiu  $t8, $t8, %lo(ClubSharpClaw_moveStateGetUp)
/* 0138 */ addiu  $t9, $t9, %lo(ClubSharpClaw_moveStateDie)
/* 013C */ addiu  $t0, $t0, %lo(ClubSharpClaw_moveStateAppear)
/* 0140 */ addiu  $t1, $t1, %lo(ClubSharpClaw_stateNotice)
/* 0144 */ addiu  $t2, $t2, %lo(ClubSharpClaw_stateAppear)
/* 0148 */ addiu  $t3, $t3, %lo(ClubSharpClaw_statePatrol)
/* 014C */ addiu  $t4, $t4, %lo(ClubSharpClaw_stateStartFight)
/* 0150 */ sw     $t5, 0x4C($v0)
/* 0154 */ sw     $t6, 0x50($v0)
/* 0158 */ sw     $t7, 0x54($v0)
/* 015C */ sw     $t8, 0x58($v0)
/* 0160 */ sw     $t9, 0x5C($v0)
/* 0164 */ sw     $t0, 0x60($v0)
/* 0168 */ sw     $t1, 0x0($v1)
/* 016C */ sw     $t2, 0x4($v1)
/* 0170 */ sw     $t3, 0x8($v1)
/* 0174 */ sw     $t4, 0xC($v1)
/* 0178 */ lw     $t5, GOT_text($gp)
/* 017C */ lw     $t6, GOT_text($gp)
/* 0180 */ lw     $t7, GOT_text($gp)
/* 0184 */ lw     $t8, GOT_text($gp)
/* 0188 */ lw     $t9, GOT_text($gp)
/* 018C */ lw     $t0, GOT_text($gp)
/* 0190 */ lw     $t1, GOT_text($gp)
/* 0194 */ lw     $t2, GOT_text($gp)
/* 0198 */ lw     $t3, GOT_text($gp)
/* 019C */ lw     $t4, GOT_text($gp)
/* 01A0 */ addiu  $t5, $t5, %lo(ClubSharpClaw_stateCheckRange)
/* 01A4 */ addiu  $t6, $t6, %lo(ClubSharpClaw_stateEnterFight)
/* 01A8 */ addiu  $t7, $t7, %lo(ClubSharpClaw_stateToCheckRange)
/* 01AC */ addiu  $t8, $t8, %lo(ClubSharpClaw_stateHurt)
/* 01B0 */ addiu  $t9, $t9, %lo(ClubSharpClaw_stateRetreat)
/* 01B4 */ addiu  $t0, $t0, %lo(ClubSharpClaw_stateDie)
/* 01B8 */ addiu  $t1, $t1, %lo(ClubSharpClaw_stateDead)
/* 01BC */ addiu  $t2, $t2, %lo(ClubSharpClaw_stateChase)
/* 01C0 */ addiu  $t3, $t3, %lo(ClubSharpClaw_stateFight)
/* 01C4 */ addiu  $t4, $t4, %lo(ClubSharpClaw_stateDistracted)
/* 01C8 */ sw     $t5, 0x10($v1)
/* 01CC */ sw     $t6, 0x14($v1)
/* 01D0 */ sw     $t7, 0x18($v1)
/* 01D4 */ sw     $t8, 0x1C($v1)
/* 01D8 */ sw     $t9, 0x20($v1)
/* 01DC */ sw     $t0, 0x24($v1)
/* 01E0 */ sw     $t1, 0x28($v1)
/* 01E4 */ sw     $t2, 0x2C($v1)
/* 01E8 */ sw     $t3, 0x30($v1)
/* 01EC */ sw     $t4, 0x34($v1)
/* 01F0 */ jr     $ra
/* 01F4 */ nop

glabel ClubSharpClaw_ctor
/* 01F8 */ lui    $gp, 0x0
/* 01FC */ ori    $gp, $gp, 0x0
/* 0200 */ nop
/* 0204 */ addiu  $sp, $sp, -0x20
/* 0208 */ sw     $ra, 0x1C($sp)
/* 020C */ sw     $gp, 0x18($sp)
/* 0210 */ sw     $a0, 0x20($sp)
/* 0214 */ lw     $t9, GOT_text($gp)
/* 0218 */ addiu  $t9, $t9, %lo(ClubSharpClaw_initStates)
/* 021C */ jalr   $t9
/* 0220 */ nop
/* 0224 */ lw     $gp, 0x18($sp)
/* 0228 */ lw     $ra, 0x1C($sp)
/* 022C */ addiu  $sp, $sp, 0x20
/* 0230 */ jr     $ra
/* 0234 */ nop

glabel ClubSharpClaw_dtor
/* 0238 */ sw     $a0, 0x0($sp)
/* 023C */ jr     $ra
/* 0240 */ nop

# export 0
glabel ClubSharpClaw_setup
/* 0244 */ lui    $gp, 0x0
/* 0248 */ ori    $gp, $gp, 0x0
/* 024C */ nop
/* 0250 */ addiu  $sp, $sp, -0x30
/* 0254 */ sw     $ra, 0x2C($sp)
/* 0258 */ sw     $gp, 0x28($sp)
/* 025C */ sw     $s0, 0x24($sp)
/* 0260 */ lw     $s0, 0xB8($a0)
/* 0264 */ beqz   $a2, .L270
/* 0268 */ addiu  $v0, $zero, 0x16
/* 026C */ addiu  $v0, $zero, 0x17
.L270:
/* 0270 */ lbu    $t6, 0x2B($a1)
/* 0274 */ addiu  $t0, $zero, 0xE
/* 0278 */ addiu  $t1, $zero, 0x10E
/* 027C */ andi   $t7, $t6, 0x20
/* 0280 */ bnez   $t7, .L290
/* 0284 */ lui    $at, 0x41A0
/* 0288 */ ori    $t8, $v0, 0x8
/* 028C */ andi   $v0, $t8, 0xFF
.L290:
/* 0290 */ lw     $t2, GOT_gDLL_baddiecontrol($gp)
/* 0294 */ mtc1   $at, $f4
/* 0298 */ sw     $t0, 0x10($sp)
/* 029C */ lw     $t2, 0x0($t2)
/* 02A0 */ sw     $t1, 0x14($sp)
/* 02A4 */ sw     $v0, 0x18($sp)
/* 02A8 */ sw     $a0, 0x30($sp)
/* 02AC */ sw     $a1, 0x34($sp)
/* 02B0 */ swc1   $f4, 0x1C($sp)
/* 02B4 */ lw     $t3, 0x0($t2)
/* 02B8 */ or     $a2, $s0, $zero
/* 02BC */ addiu  $a3, $zero, 0x19
/* 02C0 */ lw     $t9, 0x58($t3)  # gDLL_baddiecontrol[21]
/* 02C4 */ jalr   $t9
/* 02C8 */ nop
/* 02CC */ lw     $gp, 0x28($sp)
/* 02D0 */ lw     $a0, 0x30($sp)
/* 02D4 */ addiu  $t5, $zero, 0x96
/* 02D8 */ lw     $t4, GOT_text($gp)
/* 02DC */ addiu  $a1, $zero, 0x3F
/* 02E0 */ addiu  $t4, $t4, %lo(ClubSharpClaw_seqCallback)
/* 02E4 */ sw     $t4, 0xBC($a0)
/* 02E8 */ lw     $v0, 0x3F4($s0)
/* 02EC */ sh     $zero, 0x26C($s0)
/* 02F0 */ sh     $zero, 0x268($s0)
/* 02F4 */ sh     $t5, 0x3B6($s0)
/* 02F8 */ sb     $zero, 0x0($v0)
/* 02FC */ lw     $t6, 0x34($sp)
/* 0300 */ lbu    $t7, 0x2F($t6)
/* 0304 */ sb     $t7, 0x1($v0)
/* 0308 */ lw     $t9, GOT_objAddObjectType($gp)
/* 030C */ jalr   $t9
/* 0310 */ nop
/* 0314 */ lw     $gp, 0x28($sp)
/* 0318 */ lw     $ra, 0x2C($sp)
/* 031C */ lw     $s0, 0x24($sp)
/* 0320 */ addiu  $sp, $sp, 0x30
/* 0324 */ jr     $ra
/* 0328 */ nop

# export 1
glabel ClubSharpClaw_control
/* 032C */ lui    $gp, 0x0
/* 0330 */ ori    $gp, $gp, 0x0
/* 0334 */ nop
/* 0338 */ addiu  $sp, $sp, -0x48
/* 033C */ sw     $s1, 0x34($sp)
/* 0340 */ or     $s1, $a0, $zero
/* 0344 */ sw     $ra, 0x3C($sp)
/* 0348 */ sw     $gp, 0x38($sp)
/* 034C */ sw     $s0, 0x30($sp)
/* 0350 */ lw     $t9, GOT_menuGetCurrent($gp)
/* 0354 */ lw     $t6, 0x4C($s1)
/* 0358 */ lw     $s0, 0xB8($s1)
/* 035C */ jalr   $t9
/* 0360 */ sw     $t6, 0x40($sp)
/* 0364 */ addiu  $at, $zero, 0x4
/* 0368 */ lw     $gp, 0x38($sp)
/* 036C */ beq    $v0, $at, .L5CC
/* 0370 */ lw     $a3, 0x40($sp)
/* 0374 */ lw     $t7, 0xDC($s1)
/* 0378 */ beql   $t7, $zero, .L41C
/* 037C */ lbu    $v0, 0x3B0($s0)
/* 0380 */ lw     $t9, GOT_gDLL_gameplay($gp)
/* 0384 */ lw     $t8, 0x40($sp)
/* 0388 */ lw     $t9, 0x0($t9)
/* 038C */ lw     $a0, 0x14($t8)
/* 0390 */ lw     $t0, 0x0($t9)
/* 0394 */ lw     $t9, 0x68($t0)  # gDLL_gameplay[25]
/* 0398 */ jalr   $t9
/* 039C */ nop
/* 03A0 */ lw     $gp, 0x38($sp)
/* 03A4 */ beqz   $v0, .L5CC
/* 03A8 */ lw     $t1, 0x40($sp)
/* 03AC */ lw     $t5, GOT_gDLL_baddiecontrol($gp)
/* 03B0 */ lui    $at, 0x41A0
/* 03B4 */ mtc1   $at, $f4
/* 03B8 */ lw     $t5, 0x0($t5)
/* 03BC */ addiu  $t2, $zero, 0xE
/* 03C0 */ addiu  $t3, $zero, 0x10E
/* 03C4 */ addiu  $t4, $zero, 0x36
/* 03C8 */ sw     $t4, 0x18($sp)
/* 03CC */ sw     $t3, 0x14($sp)
/* 03D0 */ sw     $t2, 0x10($sp)
/* 03D4 */ swc1   $f4, 0x1C($sp)
/* 03D8 */ lw     $t6, 0x0($t5)
/* 03DC */ or     $a0, $s1, $zero
/* 03E0 */ or     $a1, $t1, $zero
/* 03E4 */ lw     $t9, 0x58($t6)  # gDLL_baddiecontrol[21]
/* 03E8 */ or     $a2, $s0, $zero
/* 03EC */ addiu  $a3, $zero, 0x19
/* 03F0 */ jalr   $t9
/* 03F4 */ nop
/* 03F8 */ lw     $gp, 0x38($sp)
/* 03FC */ addiu  $v1, $zero, 0x1
/* 0400 */ sh     $v1, 0x268($s0)
/* 0404 */ sb     $v1, 0x273($s0)
/* 0408 */ sb     $zero, 0x36($s1)
/* 040C */ addiu  $t7, $zero, 0x96
/* 0410 */ b      .L5CC
/* 0414 */ sh     $t7, 0x3B6($s0)
/* 0418 */ lbu    $v0, 0x3B0($s0)
.L41C:
/* 041C */ andi   $v1, $v0, 0x4
/* 0420 */ bnel   $v1, $zero, .L494
/* 0424 */ lhu    $v0, 0x3B2($s0)
/* 0428 */ lw     $t8, 0xE0($s1)
/* 042C */ bnel   $t8, $zero, .L494
/* 0430 */ lhu    $v0, 0x3B2($s0)
/* 0434 */ beqz   $a3, .L45C
/* 0438 */ andi   $t0, $v0, 0x8
/* 043C */ bnez   $t0, .L45C
/* 0440 */ nop
/* 0444 */ lwc1   $f6, 0x8($a3)
/* 0448 */ swc1   $f6, 0xC($s1)
/* 044C */ lwc1   $f8, 0xC($a3)
/* 0450 */ swc1   $f8, 0x10($s1)
/* 0454 */ lwc1   $f10, 0x10($a3)
/* 0458 */ swc1   $f10, 0x14($s1)
.L45C:
/* 045C */ lw     $t1, GOT_gDLL_animseq($gp)
/* 0460 */ lb     $a0, 0x2E($a3)
/* 0464 */ or     $a1, $s1, $zero
/* 0468 */ lw     $t1, 0x0($t1)
/* 046C */ addiu  $a2, $zero, -0x1
/* 0470 */ lw     $t2, 0x0($t1)
/* 0474 */ lw     $t9, 0x48($t2)  # gDLL_animseq[17]
/* 0478 */ jalr   $t9
/* 047C */ nop
/* 0480 */ lw     $gp, 0x38($sp)
/* 0484 */ addiu  $v1, $zero, 0x1
/* 0488 */ b      .L5CC
/* 048C */ sw     $v1, 0xE0($s1)
/* 0490 */ lhu    $v0, 0x3B2($s0)
.L494:
/* 0494 */ andi   $t3, $v0, 0x2
/* 0498 */ beqz   $t3, .L538
/* 049C */ nop
/* 04A0 */ bnez   $v1, .L508
/* 04A4 */ addiu  $t4, $s0, 0x3B4
/* 04A8 */ lw     $t6, GOT_gDLL_baddiecontrol($gp)
/* 04AC */ lh     $a3, 0x39E($s0)
/* 04B0 */ addiu  $t5, $zero, 0x1
/* 04B4 */ lw     $t6, 0x0($t6)
/* 04B8 */ sw     $t5, 0x20($sp)
/* 04BC */ sw     $zero, 0x1C($sp)
/* 04C0 */ sw     $zero, 0x18($sp)
/* 04C4 */ sw     $zero, 0x14($sp)
/* 04C8 */ sw     $t4, 0x10($sp)
/* 04CC */ lw     $t7, 0x0($t6)
/* 04D0 */ or     $a0, $s1, $zero
/* 04D4 */ or     $a1, $s0, $zero
/* 04D8 */ lw     $t9, 0x28($t7)  # gDLL_baddiecontrol[9]
/* 04DC */ addiu  $a2, $s0, 0x34C
/* 04E0 */ jalr   $t9
/* 04E4 */ nop
/* 04E8 */ lhu    $v0, 0x3B2($s0)
/* 04EC */ lw     $gp, 0x38($sp)
/* 04F0 */ addiu  $t0, $zero, 0xD
/* 04F4 */ andi   $t8, $v0, 0x4
/* 04F8 */ beql   $t8, $zero, .L50C
/* 04FC */ lbu    $t1, 0x3B0($s0)
/* 0500 */ sh     $t0, 0x268($s0)
/* 0504 */ lhu    $v0, 0x3B2($s0)
.L508:
/* 0508 */ lbu    $t1, 0x3B0($s0)
.L50C:
/* 050C */ lb     $t4, 0x348($s0)
/* 0510 */ andi   $t3, $v0, 0xFFFD
/* 0514 */ andi   $t2, $t1, 0xFFFB
/* 0518 */ sb     $t2, 0x3B0($s0)
/* 051C */ blez   $t4, .L538
/* 0520 */ sh     $t3, 0x3B2($s0)
/* 0524 */ lw     $t9, GOT_objHitsOn($gp)
/* 0528 */ or     $a0, $s1, $zero
/* 052C */ jalr   $t9
/* 0530 */ nop
/* 0534 */ lw     $gp, 0x38($sp)
.L538:
/* 0538 */ lw     $t5, GOT_gDLL_baddiecontrol($gp)
/* 053C */ or     $a0, $s1, $zero
/* 0540 */ or     $a1, $s0, $zero
/* 0544 */ lw     $t5, 0x0($t5)
/* 0548 */ addiu  $a2, $zero, 0x1
/* 054C */ lw     $t6, 0x0($t5)
/* 0550 */ lw     $t9, 0x30($t6)  # gDLL_baddiecontrol[11]
/* 0554 */ jalr   $t9
/* 0558 */ nop
/* 055C */ beqz   $v0, .L5CC
/* 0560 */ lw     $gp, 0x38($sp)
/* 0564 */ lw     $t9, GOT_text($gp)
/* 0568 */ or     $a0, $s1, $zero
/* 056C */ or     $a1, $s0, $zero
/* 0570 */ addiu  $t9, $t9, %lo(ClubSharpClaw_updateCommon)
/* 0574 */ jalr   $t9
/* 0578 */ or     $a2, $s0, $zero
/* 057C */ lbu    $t7, 0x3B4($s0)
/* 0580 */ addiu  $at, $zero, 0x2
/* 0584 */ lw     $gp, 0x38($sp)
/* 0588 */ bne    $t7, $at, .L5B0
/* 058C */ or     $a0, $s1, $zero
/* 0590 */ lw     $t9, GOT_text($gp)
/* 0594 */ or     $a1, $zero, $zero
/* 0598 */ or     $a2, $s0, $zero
/* 059C */ addiu  $t9, $t9, %lo(ClubSharpClaw_updateFight)
/* 05A0 */ jalr   $t9
/* 05A4 */ or     $a3, $s0, $zero
/* 05A8 */ b      .L5CC
/* 05AC */ lw     $gp, 0x38($sp)
.L5B0:
/* 05B0 */ lw     $t9, GOT_text($gp)
/* 05B4 */ or     $a0, $s1, $zero
/* 05B8 */ or     $a1, $s0, $zero
/* 05BC */ addiu  $t9, $t9, %lo(ClubSharpClaw_updatePatrol)
/* 05C0 */ jalr   $t9
/* 05C4 */ or     $a2, $s0, $zero
/* 05C8 */ lw     $gp, 0x38($sp)
.L5CC:
/* 05CC */ lw     $ra, 0x3C($sp)
/* 05D0 */ lw     $s0, 0x30($sp)
/* 05D4 */ lw     $s1, 0x34($sp)
/* 05D8 */ jr     $ra
/* 05DC */ addiu  $sp, $sp, 0x48

# export 2
glabel ClubSharpClaw_update
/* 05E0 */ lui    $gp, 0x0
/* 05E4 */ ori    $gp, $gp, 0x0
/* 05E8 */ nop
/* 05EC */ addiu  $sp, $sp, -0x28
/* 05F0 */ sw     $ra, 0x1C($sp)
/* 05F4 */ sw     $gp, 0x18($sp)
/* 05F8 */ lw     $t6, GOT_gDLL_objfsa($gp)
/* 05FC */ lw     $a1, 0xB8($a0)
/* 0600 */ sw     $a0, 0x28($sp)
/* 0604 */ lw     $t6, 0x0($t6)
/* 0608 */ sw     $a1, 0x20($sp)
/* 060C */ lw     $a2, GOT_bss($gp)
/* 0610 */ lw     $t7, 0x0($t6)
/* 0614 */ addiu  $a2, $a2, %lo(bss_20)
/* 0618 */ lw     $t9, 0xC($t7)  # gDLL_objfsa[2]
/* 061C */ jalr   $t9
/* 0620 */ nop
/* 0624 */ lw     $t8, 0x20($sp)
/* 0628 */ addiu  $a2, $zero, 0x1
/* 062C */ lw     $gp, 0x18($sp)
/* 0630 */ lb     $t0, 0x341($t8)
/* 0634 */ lw     $a0, 0x28($sp)
/* 0638 */ bnel   $a2, $t0, .L680
/* 063C */ lw     $ra, 0x1C($sp)
/* 0640 */ lw     $v1, 0xC8($a0)
/* 0644 */ beql   $v1, $zero, .L65C
/* 0648 */ lw     $v0, 0x54($a0)
/* 064C */ lw     $a1, 0x54($v1)
/* 0650 */ b      .L660
/* 0654 */ lw     $v0, 0x54($a0)
/* 0658 */ lw     $v0, 0x54($a0)
.L65C:
/* 065C */ or     $a1, $v0, $zero
.L660:
/* 0660 */ lw     $t1, 0x48($v0)
/* 0664 */ bnel   $t1, $zero, .L67C
/* 0668 */ sb     $a2, 0x61($v0)
/* 066C */ lw     $t2, 0x48($a1)
/* 0670 */ beql   $t2, $zero, .L680
/* 0674 */ lw     $ra, 0x1C($sp)
/* 0678 */ sb     $a2, 0x61($v0)
.L67C:
/* 067C */ lw     $ra, 0x1C($sp)
.L680:
/* 0680 */ addiu  $sp, $sp, 0x28
/* 0684 */ jr     $ra
/* 0688 */ nop

# export 3
glabel ClubSharpClaw_print
/* 068C */ lui    $gp, 0x0
/* 0690 */ ori    $gp, $gp, 0x0
/* 0694 */ nop
/* 0698 */ addiu  $sp, $sp, -0x40
/* 069C */ sw     $s1, 0x24($sp)
/* 06A0 */ or     $s1, $a0, $zero
/* 06A4 */ sw     $ra, 0x2C($sp)
/* 06A8 */ sw     $gp, 0x28($sp)
/* 06AC */ sw     $s0, 0x20($sp)
/* 06B0 */ sw     $a1, 0x44($sp)
/* 06B4 */ sw     $a2, 0x48($sp)
/* 06B8 */ sw     $a3, 0x4C($sp)
/* 06BC */ lw     $s0, 0xB8($s1)
/* 06C0 */ lb     $t7, 0x57($sp)
/* 06C4 */ lw     $t6, 0x3F4($s0)
/* 06C8 */ beqz   $t7, .L944
/* 06CC */ sw     $t6, 0x38($sp)
/* 06D0 */ lw     $t8, 0xDC($s1)
/* 06D4 */ bnel   $t8, $zero, .L948
/* 06D8 */ lw     $ra, 0x2C($sp)
/* 06DC */ mtc1   $zero, $f4
/* 06E0 */ lwc1   $f6, 0x14($t6)
/* 06E4 */ addiu  $a0, $zero, 0x64
/* 06E8 */ c.lt.s $f4, $f6
/* 06EC */ nop
/* 06F0 */ bc1fl  .L718
/* 06F4 */ lwc1   $f0, 0x3E8($s0)
/* 06F8 */ lw     $t9, GOT_objSetNextColour($gp)
/* 06FC */ addiu  $a1, $zero, 0xFF
/* 0700 */ addiu  $a2, $zero, 0xFF
/* 0704 */ jalr   $t9
/* 0708 */ addiu  $a3, $zero, 0x9B
/* 070C */ b      .L7CC
/* 0710 */ lw     $gp, 0x28($sp)
/* 0714 */ lwc1   $f0, 0x3E8($s0)
.L718:
/* 0718 */ mtc1   $zero, $f8
/* 071C */ addiu  $a3, $zero, 0x1
/* 0720 */ c.eq.s $f8, $f0
/* 0724 */ nop
/* 0728 */ bc1t   .L7CC
/* 072C */ nop
/* 0730 */ cfc1   $t0, $31
/* 0734 */ ctc1   $a3, $31
/* 0738 */ addiu  $a0, $zero, 0xC8
/* 073C */ or     $a1, $zero, $zero
/* 0740 */ cvt.w.s $f10, $f0
/* 0744 */ or     $a2, $zero, $zero
/* 0748 */ lui    $at, 0x4F00
/* 074C */ cfc1   $a3, $31
/* 0750 */ nop
/* 0754 */ andi   $a3, $a3, 0x78
/* 0758 */ beql   $a3, $zero, .L7A8
/* 075C */ mfc1   $a3, $f10
/* 0760 */ mtc1   $at, $f10
/* 0764 */ addiu  $a3, $zero, 0x1
/* 0768 */ sub.s  $f10, $f0, $f10
/* 076C */ ctc1   $a3, $31
/* 0770 */ nop
/* 0774 */ cvt.w.s $f10, $f10
/* 0778 */ cfc1   $a3, $31
/* 077C */ nop
/* 0780 */ andi   $a3, $a3, 0x78
/* 0784 */ bnez   $a3, .L79C
/* 0788 */ nop
/* 078C */ mfc1   $a3, $f10
/* 0790 */ lui    $at, 0x8000
/* 0794 */ b      .L7B4
/* 0798 */ or     $a3, $a3, $at
.L79C:
/* 079C */ b      .L7B4
/* 07A0 */ addiu  $a3, $zero, -0x1
/* 07A4 */ mfc1   $a3, $f10
.L7A8:
/* 07A8 */ nop
/* 07AC */ bltz   $a3, .L79C
/* 07B0 */ nop
.L7B4:
/* 07B4 */ lw     $t9, GOT_objSetNextColour($gp)
/* 07B8 */ ctc1   $t0, $31
/* 07BC */ andi   $t1, $a3, 0xFF
/* 07C0 */ jalr   $t9
/* 07C4 */ or     $a3, $t1, $zero
/* 07C8 */ lw     $gp, 0x28($sp)
.L7CC:
/* 07CC */ lw     $t9, GOT_objDrawModel($gp)
/* 07D0 */ lui    $at, 0x3F80
/* 07D4 */ mtc1   $at, $f16
/* 07D8 */ lw     $t2, 0x50($sp)
/* 07DC */ or     $a0, $s1, $zero
/* 07E0 */ lw     $a1, 0x44($sp)
/* 07E4 */ lw     $a2, 0x48($sp)
/* 07E8 */ lw     $a3, 0x4C($sp)
/* 07EC */ sw     $t2, 0x10($sp)
/* 07F0 */ jalr   $t9
/* 07F4 */ swc1   $f16, 0x14($sp)
/* 07F8 */ lw     $t3, 0x38($sp)
/* 07FC */ mtc1   $zero, $f18
/* 0800 */ lw     $gp, 0x28($sp)
/* 0804 */ lwc1   $f4, 0x14($t3)
/* 0808 */ c.lt.s $f18, $f4
/* 080C */ nop
/* 0810 */ bc1fl  .L844
/* 0814 */ lhu    $v0, 0x3B2($s0)
/* 0818 */ lw     $t4, GOT_gDLL_partpoints($gp)
/* 081C */ or     $a0, $s1, $zero
/* 0820 */ addiu  $a1, $zero, 0x52A
/* 0824 */ lw     $t4, 0x0($t4)
/* 0828 */ or     $a2, $zero, $zero
/* 082C */ lw     $t5, 0x0($t4)
/* 0830 */ lw     $t9, 0xC($t5)  # gDLL_partpoints[2]
/* 0834 */ jalr   $t9
/* 0838 */ nop
/* 083C */ lw     $gp, 0x28($sp)
/* 0840 */ lhu    $v0, 0x3B2($s0)
.L844:
/* 0844 */ andi   $t6, $v0, 0x60
/* 0848 */ beqz   $t6, .L8D8
/* 084C */ andi   $t7, $v0, 0x20
/* 0850 */ beqz   $t7, .L8AC
/* 0854 */ nop
/* 0858 */ lw     $t8, GOT_gDLL_partpoints($gp)
/* 085C */ addiu  $a2, $s0, 0x3E8
/* 0860 */ sw     $a2, 0x34($sp)
/* 0864 */ lw     $t8, 0x0($t8)
/* 0868 */ or     $a0, $s1, $zero
/* 086C */ addiu  $a1, $zero, 0x330
/* 0870 */ lw     $t0, 0x0($t8)
/* 0874 */ lw     $t9, 0xC($t0)  # gDLL_partpoints[2]
/* 0878 */ jalr   $t9
/* 087C */ nop
/* 0880 */ lw     $gp, 0x28($sp)
/* 0884 */ lw     $a2, 0x34($sp)
/* 0888 */ or     $a0, $s1, $zero
/* 088C */ lw     $t1, GOT_gDLL_partpoints($gp)
/* 0890 */ addiu  $a1, $zero, 0x330
/* 0894 */ lw     $t1, 0x0($t1)
/* 0898 */ lw     $t2, 0x0($t1)
/* 089C */ lw     $t9, 0xC($t2)  # gDLL_partpoints[2]
/* 08A0 */ jalr   $t9
/* 08A4 */ nop
/* 08A8 */ lw     $gp, 0x28($sp)
.L8AC:
/* 08AC */ lw     $t3, GOT_gDLL_partpoints($gp)
/* 08B0 */ or     $a0, $s1, $zero
/* 08B4 */ addiu  $a1, $zero, 0x32F
/* 08B8 */ lw     $t3, 0x0($t3)
/* 08BC */ addiu  $a2, $s0, 0x3E8
/* 08C0 */ lw     $t4, 0x0($t3)
/* 08C4 */ lw     $t9, 0xC($t4)  # gDLL_partpoints[2]
/* 08C8 */ jalr   $t9
/* 08CC */ nop
/* 08D0 */ lw     $gp, 0x28($sp)
/* 08D4 */ lhu    $v0, 0x3B2($s0)
.L8D8:
/* 08D8 */ andi   $t5, $v0, 0x100
/* 08DC */ beql   $t5, $zero, .L948
/* 08E0 */ lw     $ra, 0x2C($sp)
/* 08E4 */ lw     $t6, GOT_gDLL_partpoints($gp)
/* 08E8 */ addiu  $a2, $s0, 0x3E8
/* 08EC */ sw     $a2, 0x34($sp)
/* 08F0 */ lw     $t6, 0x0($t6)
/* 08F4 */ or     $a0, $s1, $zero
/* 08F8 */ addiu  $a1, $zero, 0x333
/* 08FC */ lw     $t7, 0x0($t6)
/* 0900 */ lw     $t9, 0xC($t7)  # gDLL_partpoints[2]
/* 0904 */ jalr   $t9
/* 0908 */ nop
/* 090C */ lw     $gp, 0x28($sp)
/* 0910 */ lw     $a2, 0x34($sp)
/* 0914 */ or     $a0, $s1, $zero
/* 0918 */ lw     $t8, GOT_gDLL_partpoints($gp)
/* 091C */ addiu  $a1, $zero, 0x334
/* 0920 */ lw     $t8, 0x0($t8)
/* 0924 */ lw     $t0, 0x0($t8)
/* 0928 */ lw     $t9, 0xC($t0)  # gDLL_partpoints[2]
/* 092C */ jalr   $t9
/* 0930 */ nop
/* 0934 */ lhu    $t1, 0x3B2($s0)
/* 0938 */ lw     $gp, 0x28($sp)
/* 093C */ andi   $t2, $t1, 0xFEFF
/* 0940 */ sh     $t2, 0x3B2($s0)
.L944:
/* 0944 */ lw     $ra, 0x2C($sp)
.L948:
/* 0948 */ lw     $s0, 0x20($sp)
/* 094C */ lw     $s1, 0x24($sp)
/* 0950 */ jr     $ra
/* 0954 */ addiu  $sp, $sp, 0x40

# export 4
glabel ClubSharpClaw_free
/* 0958 */ lui    $gp, 0x0
/* 095C */ ori    $gp, $gp, 0x0
/* 0960 */ nop
/* 0964 */ addiu  $sp, $sp, -0x28
/* 0968 */ sw     $s0, 0x14($sp)
/* 096C */ or     $s0, $a0, $zero
/* 0970 */ sw     $ra, 0x1C($sp)
/* 0974 */ sw     $gp, 0x18($sp)
/* 0978 */ sw     $a1, 0x2C($sp)
/* 097C */ lw     $t9, GOT_objFreeObjectType($gp)
/* 0980 */ lw     $t6, 0xB8($s0)
/* 0984 */ or     $a0, $s0, $zero
/* 0988 */ addiu  $a1, $zero, 0x4
/* 098C */ jalr   $t9
/* 0990 */ sw     $t6, 0x24($sp)
/* 0994 */ lw     $gp, 0x18($sp)
/* 0998 */ or     $a0, $s0, $zero
/* 099C */ addiu  $a1, $zero, 0x3F
/* 09A0 */ lw     $t9, GOT_objFreeObjectType($gp)
/* 09A4 */ jalr   $t9
/* 09A8 */ nop
/* 09AC */ lw     $a0, 0xC8($s0)
/* 09B0 */ lw     $gp, 0x18($sp)
/* 09B4 */ beqz   $a0, .L9D0
/* 09B8 */ nop
/* 09BC */ lw     $t9, GOT_objFreeObject($gp)
/* 09C0 */ jalr   $t9
/* 09C4 */ nop
/* 09C8 */ lw     $gp, 0x18($sp)
/* 09CC */ sw     $zero, 0xC8($s0)
.L9D0:
/* 09D0 */ lw     $t7, GOT_gDLL_baddiecontrol($gp)
/* 09D4 */ or     $a0, $s0, $zero
/* 09D8 */ lw     $a1, 0x24($sp)
/* 09DC */ lw     $t7, 0x0($t7)
/* 09E0 */ addiu  $a2, $zero, 0x20
/* 09E4 */ lw     $t8, 0x0($t7)
/* 09E8 */ lw     $t9, 0x40($t8)  # gDLL_baddiecontrol[15]
/* 09EC */ jalr   $t9
/* 09F0 */ nop
/* 09F4 */ lw     $gp, 0x18($sp)
/* 09F8 */ lw     $ra, 0x1C($sp)
/* 09FC */ lw     $s0, 0x14($sp)
/* 0A00 */ addiu  $sp, $sp, 0x28
/* 0A04 */ jr     $ra
/* 0A08 */ nop

# export 5
glabel ClubSharpClaw_getModelFlags
/* 0A0C */ sw     $a0, 0x0($sp)
/* 0A10 */ addiu  $v0, $zero, 0x14B
/* 0A14 */ jr     $ra
/* 0A18 */ nop

# export 6
glabel ClubSharpClaw_getStateSize
/* 0A1C */ sw     $a0, 0x0($sp)
/* 0A20 */ sw     $a1, 0x4($sp)
/* 0A24 */ addiu  $v0, $zero, 0x414
/* 0A28 */ jr     $ra
/* 0A2C */ nop

# returns the number of the logic state
# export 7
glabel ClubSharpClaw_getState
/* 0A30 */ lw     $v1, 0xB8($a0)
/* 0A34 */ lh     $v0, 0x268($v1)
/* 0A38 */ jr     $ra
/* 0A3C */ nop

# order from another SharpClaw: 1 = wait, 2 = own turn; stored in 0xA of the extra record
# export 8
glabel ClubSharpClaw_receiveOrder
/* 0A40 */ sw     $a1, 0x4($sp)
/* 0A44 */ andi   $t6, $a1, 0xFF
/* 0A48 */ or     $a1, $t6, $zero
/* 0A4C */ lw     $v0, 0xB8($a0)
/* 0A50 */ addiu  $at, $zero, 0x1
/* 0A54 */ beq    $a1, $at, .LA70
/* 0A58 */ lw     $v1, 0x3F4($v0)
/* 0A5C */ addiu  $at, $zero, 0x2
/* 0A60 */ beq    $a1, $at, .LA7C
/* 0A64 */ addiu  $t8, $zero, 0x2
/* 0A68 */ jr     $ra
/* 0A6C */ nop
.LA70:
/* 0A70 */ addiu  $t7, $zero, 0x1
/* 0A74 */ jr     $ra
/* 0A78 */ sb     $t7, 0xA($v1)
.LA7C:
/* 0A7C */ sb     $t8, 0xA($v1)
/* 0A80 */ jr     $ra
/* 0A84 */ nop

# at 0xBC of the object: runs in sequences, reads events 1-3, looks for a target, walks to its place
glabel ClubSharpClaw_seqCallback
/* 0A88 */ lui    $gp, 0x0
/* 0A8C */ ori    $gp, $gp, 0x0
/* 0A90 */ nop
/* 0A94 */ addiu  $sp, $sp, -0x40
/* 0A98 */ sw     $s4, 0x2C($sp)
/* 0A9C */ sw     $s1, 0x20($sp)
/* 0AA0 */ or     $s1, $a2, $zero
/* 0AA4 */ or     $s4, $a0, $zero
/* 0AA8 */ sw     $ra, 0x34($sp)
/* 0AAC */ sw     $gp, 0x30($sp)
/* 0AB0 */ sw     $s3, 0x28($sp)
/* 0AB4 */ sw     $s2, 0x24($sp)
/* 0AB8 */ sw     $s0, 0x1C($sp)
/* 0ABC */ sw     $a1, 0x44($sp)
/* 0AC0 */ sw     $a3, 0x4C($sp)
/* 0AC4 */ lw     $t6, 0x4C($s4)
/* 0AC8 */ lw     $s2, 0xB8($s4)
/* 0ACC */ sw     $t6, 0x38($sp)
/* 0AD0 */ lw     $t7, 0xDC($s4)
/* 0AD4 */ beql   $t7, $zero, .LAE8
/* 0AD8 */ lbu    $v1, 0x98($s1)
/* 0ADC */ b      .LE68
/* 0AE0 */ or     $v0, $zero, $zero
/* 0AE4 */ lbu    $v1, 0x98($s1)
.LAE8:
/* 0AE8 */ or     $s0, $s1, $zero
/* 0AEC */ addiu  $s3, $zero, 0x3
/* 0AF0 */ blezl  $v1, .LBF0
/* 0AF4 */ lh     $v0, 0xB4($s4)
/* 0AF8 */ lbu    $v0, 0x8E($s0)
.LAFC:
/* 0AFC */ addiu  $at, $zero, 0x1
/* 0B00 */ beq    $v0, $at, .LB20
/* 0B04 */ addiu  $at, $zero, 0x2
/* 0B08 */ beq    $v0, $at, .LB80
/* 0B0C */ or     $a0, $s4, $zero
/* 0B10 */ beq    $v0, $s3, .LBA8
/* 0B14 */ nop
/* 0B18 */ b      .LBDC
/* 0B1C */ addu   $v0, $v1, $s1
.LB20:
/* 0B20 */ lw     $t9, GOT_objGetSidekick($gp)
/* 0B24 */ jalr   $t9
/* 0B28 */ nop
/* 0B2C */ lw     $gp, 0x30($sp)
/* 0B30 */ beqz   $v0, .LB74
/* 0B34 */ or     $a0, $v0, $zero
/* 0B38 */ lw     $t8, 0x68($v0)
/* 0B3C */ addiu  $a1, $zero, 0x1
/* 0B40 */ or     $a2, $s4, $zero
/* 0B44 */ lw     $t9, 0x0($t8)
/* 0B48 */ lw     $t9, 0x58($t9)
/* 0B4C */ jalr   $t9
/* 0B50 */ nop
/* 0B54 */ lhu    $t0, 0x3B2($s2)
/* 0B58 */ lw     $gp, 0x30($sp)
/* 0B5C */ addiu  $t2, $zero, 0x2
/* 0B60 */ addiu  $t3, $zero, 0xD
/* 0B64 */ ori    $t1, $t0, 0x4
/* 0B68 */ sh     $t1, 0x3B2($s2)
/* 0B6C */ sb     $t2, 0x3B4($s2)
/* 0B70 */ sh     $t3, 0x268($s2)
.LB74:
/* 0B74 */ lbu    $v1, 0x98($s1)
/* 0B78 */ b      .LBDC
/* 0B7C */ addu   $v0, $v1, $s1
.LB80:
/* 0B80 */ lw     $t9, GOT_text($gp)
/* 0B84 */ sb     $s3, 0x3B9($s2)
/* 0B88 */ or     $a1, $s2, $zero
/* 0B8C */ addiu  $t9, $t9, %lo(ClubSharpClaw_updateCommon)
/* 0B90 */ jalr   $t9
/* 0B94 */ or     $a2, $s2, $zero
/* 0B98 */ lbu    $v1, 0x98($s1)
/* 0B9C */ lw     $gp, 0x30($sp)
/* 0BA0 */ b      .LBDC
/* 0BA4 */ addu   $v0, $v1, $s1
.LBA8:
/* 0BA8 */ lw     $t4, GOT_gDLL_animseq($gp)
/* 0BAC */ addiu  $a0, $zero, 0x5B
/* 0BB0 */ addiu  $a1, $zero, 0x4
/* 0BB4 */ lw     $t4, 0x0($t4)
/* 0BB8 */ or     $a2, $s4, $zero
/* 0BBC */ addiu  $a3, $zero, 0x3C
/* 0BC0 */ lw     $t5, 0x0($t4)
/* 0BC4 */ lw     $t9, 0x50($t5)  # gDLL_animseq[19]
/* 0BC8 */ jalr   $t9
/* 0BCC */ nop
/* 0BD0 */ lbu    $v1, 0x98($s1)
/* 0BD4 */ lw     $gp, 0x30($sp)
/* 0BD8 */ addu   $v0, $v1, $s1
.LBDC:
/* 0BDC */ addiu  $s0, $s0, 0x1
/* 0BE0 */ sltu   $at, $s0, $v0
/* 0BE4 */ bnel   $at, $zero, .LAFC
/* 0BE8 */ lbu    $v0, 0x8E($s0)
/* 0BEC */ lh     $v0, 0xB4($s4)
.LBF0:
/* 0BF0 */ addiu  $s0, $zero, -0x1
/* 0BF4 */ beq    $s0, $v0, .LE2C
/* 0BF8 */ nop
/* 0BFC */ lw     $s3, GOT_gDLL_baddiecontrol($gp)
/* 0C00 */ or     $a0, $s4, $zero
/* 0C04 */ or     $a1, $s2, $zero
/* 0C08 */ lw     $t6, 0x0($s3)
/* 0C0C */ addiu  $a2, $zero, 0x1
/* 0C10 */ lw     $t7, 0x0($t6)
/* 0C14 */ lw     $t9, 0x30($t7)  # gDLL_baddiecontrol[11]
/* 0C18 */ jalr   $t9
/* 0C1C */ nop
/* 0C20 */ bnez   $v0, .LC44
/* 0C24 */ lw     $gp, 0x30($sp)
/* 0C28 */ lw     $t9, GOT_objHitsOff($gp)
/* 0C2C */ or     $a0, $s4, $zero
/* 0C30 */ jalr   $t9
/* 0C34 */ nop
/* 0C38 */ lw     $gp, 0x30($sp)
/* 0C3C */ b      .LE68
/* 0C40 */ addiu  $v0, $zero, 0x1
.LC44:
/* 0C44 */ lb     $t8, 0x348($s2)
/* 0C48 */ blez   $t8, .LC64
/* 0C4C */ nop
/* 0C50 */ lw     $t9, GOT_objHitsOn($gp)
/* 0C54 */ or     $a0, $s4, $zero
/* 0C58 */ jalr   $t9
/* 0C5C */ nop
/* 0C60 */ lw     $gp, 0x30($sp)
.LC64:
/* 0C64 */ lw     $t9, GOT_text($gp)
/* 0C68 */ or     $a0, $s4, $zero
/* 0C6C */ or     $a1, $s2, $zero
/* 0C70 */ addiu  $t9, $t9, %lo(ClubSharpClaw_updateCommon)
/* 0C74 */ jalr   $t9
/* 0C78 */ or     $a2, $s2, $zero
/* 0C7C */ lh     $a0, 0x3A0($s2)
/* 0C80 */ lw     $gp, 0x30($sp)
/* 0C84 */ beql   $s0, $a0, .LCD0
/* 0C88 */ lbu    $v0, 0x3B4($s2)
/* 0C8C */ lw     $t9, GOT_bitTableGet($gp)
/* 0C90 */ jalr   $t9
/* 0C94 */ nop
/* 0C98 */ beqz   $v0, .LCCC
/* 0C9C */ lw     $gp, 0x30($sp)
/* 0CA0 */ lw     $t1, GOT_gDLL_animseq($gp)
/* 0CA4 */ lw     $t0, 0x38($sp)
/* 0CA8 */ or     $a0, $s1, $zero
/* 0CAC */ lw     $t1, 0x0($t1)
/* 0CB0 */ lh     $a1, 0x2C($t0)
/* 0CB4 */ lw     $t2, 0x0($t1)
/* 0CB8 */ lw     $t9, 0x58($t2)  # gDLL_animseq[21]
/* 0CBC */ jalr   $t9
/* 0CC0 */ nop
/* 0CC4 */ lw     $gp, 0x30($sp)
/* 0CC8 */ sh     $s0, 0x3A0($s2)
.LCCC:
/* 0CCC */ lbu    $v0, 0x3B4($s2)
.LCD0:
/* 0CD0 */ addiu  $at, $zero, 0x1
/* 0CD4 */ or     $a0, $s4, $zero
/* 0CD8 */ beqz   $v0, .LE04
/* 0CDC */ or     $a1, $s2, $zero
/* 0CE0 */ beq    $v0, $at, .LD78
/* 0CE4 */ addiu  $at, $zero, 0x2
/* 0CE8 */ bne    $v0, $at, .LE04
/* 0CEC */ or     $a2, $s2, $zero
/* 0CF0 */ lw     $t9, GOT_text($gp)
/* 0CF4 */ sh     $zero, 0x7A($s1)
/* 0CF8 */ or     $a0, $s4, $zero
/* 0CFC */ addiu  $t9, $t9, %lo(ClubSharpClaw_updateFight)
/* 0D00 */ or     $a1, $s1, $zero
/* 0D04 */ jalr   $t9
/* 0D08 */ or     $a3, $s2, $zero
/* 0D0C */ lbu    $t3, 0x3B4($s2)
/* 0D10 */ addiu  $at, $zero, 0x1
/* 0D14 */ lw     $gp, 0x30($sp)
/* 0D18 */ bne    $t3, $at, .LD70
/* 0D1C */ addiu  $t4, $zero, 0xB
/* 0D20 */ lw     $t7, GOT_gDLL_objfsa($gp)
/* 0D24 */ lw     $t5, GOT_bss($gp)
/* 0D28 */ lw     $t6, GOT_bss($gp)
/* 0D2C */ sh     $t4, 0x268($s2)
/* 0D30 */ lw     $t7, 0x0($t7)
/* 0D34 */ addiu  $t5, $t5, %lo(bss_20)
/* 0D38 */ addiu  $t6, $t6, %lo(bss_88)
/* 0D3C */ sw     $t6, 0x14($sp)
/* 0D40 */ sw     $t5, 0x10($sp)
/* 0D44 */ lw     $t8, 0x0($t7)
/* 0D48 */ lui    $at, 0x3F80
/* 0D4C */ mtc1   $at, $f0
/* 0D50 */ lw     $t9, 0x8($t8)  # gDLL_objfsa[1]
/* 0D54 */ or     $a0, $s4, $zero
/* 0D58 */ mfc1   $a2, $f0
/* 0D5C */ mfc1   $a3, $f0
/* 0D60 */ jalr   $t9
/* 0D64 */ or     $a1, $s2, $zero
/* 0D68 */ lw     $gp, 0x30($sp)
/* 0D6C */ sb     $zero, 0x62($s1)
.LD70:
/* 0D70 */ b      .LE2C
/* 0D74 */ lh     $v0, 0xB4($s4)
.LD78:
/* 0D78 */ lw     $t0, GOT_bss($gp)
/* 0D7C */ lw     $t1, 0x0($s3)
/* 0D80 */ sw     $zero, 0x14($sp)
/* 0D84 */ addiu  $t0, $t0, %lo(bss_88)
/* 0D88 */ sw     $t0, 0x10($sp)
/* 0D8C */ lw     $t2, 0x0($t1)
/* 0D90 */ lw     $a3, GOT_bss($gp)
/* 0D94 */ or     $a0, $s4, $zero
/* 0D98 */ lw     $t9, 0x34($t2)  # gDLL_baddiecontrol[12]
/* 0D9C */ or     $a1, $s1, $zero
/* 0DA0 */ or     $a2, $s2, $zero
/* 0DA4 */ jalr   $t9
/* 0DA8 */ addiu  $a3, $a3, %lo(bss_20)
/* 0DAC */ beqz   $v0, .LDE0
/* 0DB0 */ lw     $gp, 0x30($sp)
/* 0DB4 */ lw     $t3, 0x0($s3)
/* 0DB8 */ lui    $a2, 0x3E2E
/* 0DBC */ ori    $a2, $a2, 0x147B
/* 0DC0 */ lw     $t4, 0x0($t3)
/* 0DC4 */ or     $a0, $s4, $zero
/* 0DC8 */ or     $a1, $s2, $zero
/* 0DCC */ lw     $t9, 0x2C($t4)  # gDLL_baddiecontrol[10]
/* 0DD0 */ addiu  $a3, $zero, 0x1
/* 0DD4 */ jalr   $t9
/* 0DD8 */ nop
/* 0DDC */ lw     $gp, 0x30($sp)
.LDE0:
/* 0DE0 */ lw     $t9, GOT_text($gp)
/* 0DE4 */ or     $a0, $s4, $zero
/* 0DE8 */ or     $a1, $s2, $zero
/* 0DEC */ addiu  $t9, $t9, %lo(ClubSharpClaw_lookForTarget)
/* 0DF0 */ jalr   $t9
/* 0DF4 */ or     $a2, $s2, $zero
/* 0DF8 */ lw     $gp, 0x30($sp)
/* 0DFC */ b      .LE2C
/* 0E00 */ lh     $v0, 0xB4($s4)
.LE04:
/* 0E04 */ sh     $s0, 0x7A($s1)
/* 0E08 */ lh     $t5, 0x7A($s1)
/* 0E0C */ lw     $t9, GOT_text($gp)
/* 0E10 */ or     $a2, $s2, $zero
/* 0E14 */ andi   $t6, $t5, 0xFFBF
/* 0E18 */ addiu  $t9, $t9, %lo(ClubSharpClaw_lookForTarget)
/* 0E1C */ jalr   $t9
/* 0E20 */ sh     $t6, 0x7A($s1)
/* 0E24 */ lw     $gp, 0x30($sp)
/* 0E28 */ lh     $v0, 0xB4($s4)
.LE2C:
/* 0E2C */ bnel   $s0, $v0, .LE60
/* 0E30 */ lbu    $v0, 0x3B4($s2)
/* 0E34 */ lhu    $t7, 0x3B2($s2)
/* 0E38 */ or     $a0, $s4, $zero
/* 0E3C */ ori    $t8, $t7, 0x2
/* 0E40 */ sh     $t8, 0x3B2($s2)
/* 0E44 */ lw     $t9, GOT_objHitsOff($gp)
/* 0E48 */ jalr   $t9
/* 0E4C */ nop
/* 0E50 */ lw     $gp, 0x30($sp)
/* 0E54 */ b      .LE68
/* 0E58 */ or     $v0, $zero, $zero
/* 0E5C */ lbu    $v0, 0x3B4($s2)
.LE60:
/* 0E60 */ sltu   $t0, $zero, $v0
/* 0E64 */ or     $v0, $t0, $zero
.LE68:
/* 0E68 */ lw     $ra, 0x34($sp)
/* 0E6C */ lw     $s0, 0x1C($sp)
/* 0E70 */ lw     $s1, 0x20($sp)
/* 0E74 */ lw     $s2, 0x24($sp)
/* 0E78 */ lw     $s3, 0x28($sp)
/* 0E7C */ lw     $s4, 0x2C($sp)
/* 0E80 */ jr     $ra
/* 0E84 */ addiu  $sp, $sp, 0x40

# every frame: angle to player, messages, footsteps, blinking, takes hits, blocks and counts them
glabel ClubSharpClaw_updateCommon
/* 0E88 */ lui    $gp, 0x0
/* 0E8C */ ori    $gp, $gp, 0x0
/* 0E90 */ nop
/* 0E94 */ addiu  $sp, $sp, -0x50
/* 0E98 */ sw     $s0, 0x2C($sp)
/* 0E9C */ or     $s0, $a1, $zero
/* 0EA0 */ sw     $ra, 0x34($sp)
/* 0EA4 */ sw     $gp, 0x30($sp)
/* 0EA8 */ sw     $a2, 0x58($sp)
/* 0EAC */ lw     $t6, 0x3F4($s0)
/* 0EB0 */ sw     $t6, 0x4C($sp)
/* 0EB4 */ lw     $v0, 0xC8($a0)
/* 0EB8 */ beqz   $v0, .LEC8
/* 0EBC */ nop
/* 0EC0 */ lw     $t7, 0x30($a0)
/* 0EC4 */ sw     $t7, 0x30($v0)
.LEC8:
/* 0EC8 */ lw     $t9, GOT_objGetPlayer($gp)
/* 0ECC */ sw     $a0, 0x50($sp)
/* 0ED0 */ jalr   $t9
/* 0ED4 */ nop
/* 0ED8 */ lw     $gp, 0x30($sp)
/* 0EDC */ lw     $v1, 0x4C($sp)
/* 0EE0 */ lw     $a0, 0x50($sp)
/* 0EE4 */ lw     $t0, GOT_gDLL_baddiecontrol($gp)
/* 0EE8 */ addiu  $t8, $v1, 0xE
/* 0EEC */ addiu  $t9, $v1, 0x10
/* 0EF0 */ lw     $t0, 0x0($t0)
/* 0EF4 */ sw     $t9, 0x14($sp)
/* 0EF8 */ sw     $t8, 0x10($sp)
/* 0EFC */ lw     $t1, 0x0($t0)
/* 0F00 */ or     $a1, $v0, $zero
/* 0F04 */ addiu  $a2, $zero, 0x10
/* 0F08 */ lw     $t9, 0x14($t1)  # gDLL_baddiecontrol[4]
/* 0F0C */ addiu  $a3, $v1, 0xC
/* 0F10 */ jalr   $t9
/* 0F14 */ nop
/* 0F18 */ lw     $t2, 0x4C($sp)
/* 0F1C */ lw     $gp, 0x30($sp)
/* 0F20 */ lw     $t4, 0x58($sp)
/* 0F24 */ lhu    $t3, 0x10($t2)
/* 0F28 */ lui    $at, 0x4F80
/* 0F2C */ mtc1   $t3, $f4
/* 0F30 */ bgez   $t3, .LF44
/* 0F34 */ cvt.s.w $f6, $f4
/* 0F38 */ mtc1   $at, $f8
/* 0F3C */ nop
/* 0F40 */ add.s  $f6, $f6, $f8
.LF44:
/* 0F44 */ swc1   $f6, 0x2B8($t4)
/* 0F48 */ lbu    $t5, 0x3B0($s0)
/* 0F4C */ addiu  $t7, $zero, 0xA
/* 0F50 */ andi   $t6, $t5, 0x20
/* 0F54 */ bnez   $t6, .LF9C
/* 0F58 */ nop
/* 0F5C */ sw     $t7, 0x10($sp)
/* 0F60 */ lh     $t8, 0x3A6($s0)
/* 0F64 */ lw     $t1, GOT_gDLL_baddiecontrol($gp)
/* 0F68 */ lw     $a0, 0x50($sp)
/* 0F6C */ sw     $t8, 0x14($sp)
/* 0F70 */ lh     $t0, 0x3A4($s0)
/* 0F74 */ lw     $t1, 0x0($t1)
/* 0F78 */ or     $a1, $t4, $zero
/* 0F7C */ sw     $t0, 0x18($sp)
/* 0F80 */ lw     $t9, 0x0($t1)
/* 0F84 */ addiu  $a2, $s0, 0x3B2
/* 0F88 */ addiu  $a3, $zero, 0x9
/* 0F8C */ lw     $t9, 0x3C($t9)  # gDLL_baddiecontrol[14]
/* 0F90 */ jalr   $t9
/* 0F94 */ nop
/* 0F98 */ lw     $gp, 0x30($sp)
.LF9C:
/* 0F9C */ lw     $t2, GOT_gDLL_baddiecontrol($gp)
/* 0FA0 */ lw     $a0, 0x50($sp)
/* 0FA4 */ or     $a1, $s0, $zero
/* 0FA8 */ lw     $t2, 0x0($t2)
/* 0FAC */ lw     $t3, 0x0($t2)
/* 0FB0 */ lw     $t9, 0x5C($t3)  # gDLL_baddiecontrol[22]
/* 0FB4 */ jalr   $t9
/* 0FB8 */ nop
/* 0FBC */ lw     $gp, 0x30($sp)
/* 0FC0 */ lw     $a0, 0x50($sp)
/* 0FC4 */ or     $a1, $s0, $zero
/* 0FC8 */ lw     $t9, GOT_text($gp)
/* 0FCC */ lw     $a2, 0x58($sp)
/* 0FD0 */ addiu  $t9, $t9, %lo(ClubSharpClaw_playFootsteps)
/* 0FD4 */ jalr   $t9
/* 0FD8 */ nop
/* 0FDC */ lw     $gp, 0x30($sp)
/* 0FE0 */ lw     $a0, 0x50($sp)
/* 0FE4 */ addiu  $a1, $s0, 0x3BC
/* 0FE8 */ lw     $t9, GOT_objBlinkEyes($gp)
/* 0FEC */ jalr   $t9
/* 0FF0 */ nop
/* 0FF4 */ lw     $gp, 0x30($sp)
/* 0FF8 */ lh     $a3, 0x39E($s0)
/* 0FFC */ addiu  $a2, $s0, 0x34C
/* 1000 */ lw     $t6, GOT_gDLL_baddiecontrol($gp)
/* 1004 */ addiu  $t5, $s0, 0x3B4
/* 1008 */ sw     $t5, 0x10($sp)
/* 100C */ lw     $t6, 0x0($t6)
/* 1010 */ sw     $a2, 0x3C($sp)
/* 1014 */ sw     $zero, 0x1C($sp)
/* 1018 */ sw     $zero, 0x18($sp)
/* 101C */ sw     $zero, 0x14($sp)
/* 1020 */ lw     $t4, 0x0($t6)
/* 1024 */ lw     $a0, 0x50($sp)
/* 1028 */ lw     $a1, 0x58($sp)
/* 102C */ lw     $t9, 0x54($t4)  # gDLL_baddiecontrol[20]
/* 1030 */ jalr   $t9
/* 1034 */ nop
/* 1038 */ addiu  $at, $zero, 0x1
/* 103C */ lw     $gp, 0x30($sp)
/* 1040 */ bne    $v0, $at, .L1058
/* 1044 */ lw     $a2, 0x3C($sp)
/* 1048 */ lhu    $t7, 0x3B2($s0)
/* 104C */ ori    $t8, $t7, 0x4
/* 1050 */ b      .L1070
/* 1054 */ sh     $t8, 0x3B2($s0)
.L1058:
/* 1058 */ addiu  $at, $zero, 0x2
/* 105C */ bnel   $v0, $at, .L1074
/* 1060 */ lw     $t2, 0x58($sp)
/* 1064 */ lhu    $t0, 0x3B2($s0)
/* 1068 */ andi   $t1, $t0, 0xFFFB
/* 106C */ sh     $t1, 0x3B2($s0)
.L1070:
/* 1070 */ lw     $t2, 0x58($sp)
.L1074:
/* 1074 */ addiu  $at, $zero, 0x10
/* 1078 */ lh     $v0, 0x26C($t2)
/* 107C */ beq    $v0, $at, .L1094
/* 1080 */ addiu  $at, $zero, 0x11
/* 1084 */ beq    $v0, $at, .L1094
/* 1088 */ addiu  $at, $zero, 0x12
/* 108C */ bne    $v0, $at, .L10B4
/* 1090 */ nop
.L1094:
/* 1094 */ lw     $t9, GOT_hitAddExtraObject($gp)
/* 1098 */ lw     $a0, 0x50($sp)
/* 109C */ sw     $a2, 0x3C($sp)
/* 10A0 */ jalr   $t9
/* 10A4 */ nop
/* 10A8 */ lw     $gp, 0x30($sp)
/* 10AC */ b      .L10D0
/* 10B0 */ lw     $a2, 0x3C($sp)
.L10B4:
/* 10B4 */ lw     $t9, GOT_objClearAttack($gp)
/* 10B8 */ lw     $a0, 0x50($sp)
/* 10BC */ sw     $a2, 0x3C($sp)
/* 10C0 */ jalr   $t9
/* 10C4 */ nop
/* 10C8 */ lw     $gp, 0x30($sp)
/* 10CC */ lw     $a2, 0x3C($sp)
.L10D0:
/* 10D0 */ lw     $v1, 0x4C($sp)
/* 10D4 */ lw     $at, GOT_D_8008C958($gp)
/* 10D8 */ lwc1   $f10, 0x4($v1)
/* 10DC */ lwc1   $f16, 0x0($at)
/* 10E0 */ add.s  $f18, $f10, $f16
/* 10E4 */ swc1   $f18, 0x4($v1)
/* 10E8 */ lbu    $t3, 0x3B0($s0)
/* 10EC */ lw     $a1, 0x58($sp)
/* 10F0 */ lw     $t0, 0x58($sp)
/* 10F4 */ andi   $t5, $t3, 0x80
/* 10F8 */ beql   $t5, $zero, .L1238
/* 10FC */ lh     $v0, 0x26C($t0)
/* 1100 */ lh     $v0, 0x26C($a1)
/* 1104 */ addiu  $at, $zero, 0x10
/* 1108 */ addiu  $t8, $zero, 0x7
/* 110C */ beq    $v0, $at, .L113C
/* 1110 */ addiu  $t0, $s0, 0x3A8
/* 1114 */ addiu  $at, $zero, 0x11
/* 1118 */ beq    $v0, $at, .L113C
/* 111C */ addiu  $at, $zero, 0x12
/* 1120 */ beq    $v0, $at, .L113C
/* 1124 */ nop
/* 1128 */ lhu    $t6, 0x3B2($s0)
/* 112C */ addiu  $t5, $zero, 0x7
/* 1130 */ andi   $t4, $t6, 0x10
/* 1134 */ beqz   $t4, .L11C0
/* 1138 */ addiu  $t6, $s0, 0x3A8
.L113C:
/* 113C */ lw     $t2, GOT_gDLL_baddiecontrol($gp)
/* 1140 */ lh     $a3, 0x39E($s0)
/* 1144 */ lw     $t9, GOT_data($gp)
/* 1148 */ lw     $t7, GOT_data($gp)
/* 114C */ lw     $t1, GOT_bss($gp)
/* 1150 */ lw     $t2, 0x0($t2)
/* 1154 */ addiu  $t9, $t9, %lo(data_0)
/* 1158 */ addiu  $t7, $t7, %lo(data_94)
/* 115C */ addiu  $t1, $t1, %lo(bss_0)
/* 1160 */ sw     $t1, 0x20($sp)
/* 1164 */ sw     $t7, 0x14($sp)
/* 1168 */ sw     $t9, 0x10($sp)
/* 116C */ sw     $t0, 0x1C($sp)
/* 1170 */ sw     $t8, 0x18($sp)
/* 1174 */ lw     $t3, 0x0($t2)
/* 1178 */ lw     $a0, 0x50($sp)
/* 117C */ lw     $t9, 0x50($t3)  # gDLL_baddiecontrol[19]
/* 1180 */ jalr   $t9
/* 1184 */ nop
/* 1188 */ lw     $gp, 0x30($sp)
/* 118C */ beqz   $v0, .L1368
/* 1190 */ or     $v1, $v0, $zero
/* 1194 */ lw     $t9, GOT_text($gp)
/* 1198 */ lw     $a1, GOT_bss($gp)
/* 119C */ lw     $a0, 0x50($sp)
/* 11A0 */ addiu  $t9, $t9, %lo(ClubSharpClaw_hitEffect)
/* 11A4 */ or     $a2, $zero, $zero
/* 11A8 */ sw     $v0, 0x48($sp)
/* 11AC */ jalr   $t9
/* 11B0 */ addiu  $a1, $a1, %lo(bss_0)
/* 11B4 */ lw     $gp, 0x30($sp)
/* 11B8 */ b      .L1368
/* 11BC */ lw     $v1, 0x48($sp)
.L11C0:
/* 11C0 */ lw     $t7, GOT_gDLL_baddiecontrol($gp)
/* 11C4 */ lh     $a3, 0x39E($s0)
/* 11C8 */ lw     $t4, GOT_bss($gp)
/* 11CC */ lw     $t7, 0x0($t7)
/* 11D0 */ sw     $t6, 0x1C($sp)
/* 11D4 */ addiu  $t4, $t4, %lo(bss_0)
/* 11D8 */ sw     $t4, 0x20($sp)
/* 11DC */ sw     $t5, 0x18($sp)
/* 11E0 */ sw     $zero, 0x14($sp)
/* 11E4 */ sw     $zero, 0x10($sp)
/* 11E8 */ lw     $t8, 0x0($t7)
/* 11EC */ lw     $a0, 0x50($sp)
/* 11F0 */ lw     $t9, 0x50($t8)  # gDLL_baddiecontrol[19]
/* 11F4 */ jalr   $t9
/* 11F8 */ nop
/* 11FC */ lw     $gp, 0x30($sp)
/* 1200 */ beqz   $v0, .L1368
/* 1204 */ or     $v1, $v0, $zero
/* 1208 */ lw     $t9, GOT_text($gp)
/* 120C */ lw     $a1, GOT_bss($gp)
/* 1210 */ lw     $a0, 0x50($sp)
/* 1214 */ addiu  $t9, $t9, %lo(ClubSharpClaw_hitEffect)
/* 1218 */ addiu  $a2, $zero, 0x1
/* 121C */ sw     $v0, 0x48($sp)
/* 1220 */ jalr   $t9
/* 1224 */ addiu  $a1, $a1, %lo(bss_0)
/* 1228 */ lw     $gp, 0x30($sp)
/* 122C */ b      .L1368
/* 1230 */ lw     $v1, 0x48($sp)
/* 1234 */ lh     $v0, 0x26C($t0)
.L1238:
/* 1238 */ addiu  $at, $zero, 0xF
/* 123C */ beq    $v0, $at, .L124C
/* 1240 */ addiu  $at, $zero, 0x5
/* 1244 */ bne    $v0, $at, .L12DC
/* 1248 */ nop
.L124C:
/* 124C */ lhu    $t1, 0x3B2($s0)
/* 1250 */ addiu  $t3, $zero, 0x7
/* 1254 */ addiu  $t5, $s0, 0x3A8
/* 1258 */ andi   $t2, $t1, 0x10
/* 125C */ bnez   $t2, .L12DC
/* 1260 */ nop
/* 1264 */ lw     $t4, GOT_gDLL_baddiecontrol($gp)
/* 1268 */ lh     $a3, 0x39E($s0)
/* 126C */ lw     $t6, GOT_bss($gp)
/* 1270 */ lw     $t4, 0x0($t4)
/* 1274 */ sw     $t5, 0x1C($sp)
/* 1278 */ addiu  $t6, $t6, %lo(bss_0)
/* 127C */ sw     $t6, 0x20($sp)
/* 1280 */ sw     $t3, 0x18($sp)
/* 1284 */ sw     $zero, 0x14($sp)
/* 1288 */ sw     $zero, 0x10($sp)
/* 128C */ lw     $t7, 0x0($t4)
/* 1290 */ lw     $a0, 0x50($sp)
/* 1294 */ lw     $a1, 0x58($sp)
/* 1298 */ lw     $t9, 0x50($t7)  # gDLL_baddiecontrol[19]
/* 129C */ jalr   $t9
/* 12A0 */ nop
/* 12A4 */ lw     $gp, 0x30($sp)
/* 12A8 */ beqz   $v0, .L1368
/* 12AC */ or     $v1, $v0, $zero
/* 12B0 */ lw     $t9, GOT_text($gp)
/* 12B4 */ lw     $a1, GOT_bss($gp)
/* 12B8 */ lw     $a0, 0x50($sp)
/* 12BC */ addiu  $t9, $t9, %lo(ClubSharpClaw_hitEffect)
/* 12C0 */ addiu  $a2, $zero, 0x1
/* 12C4 */ sw     $v0, 0x48($sp)
/* 12C8 */ jalr   $t9
/* 12CC */ addiu  $a1, $a1, %lo(bss_0)
/* 12D0 */ lw     $gp, 0x30($sp)
/* 12D4 */ b      .L1368
/* 12D8 */ lw     $v1, 0x48($sp)
.L12DC:
/* 12DC */ lw     $t5, GOT_gDLL_baddiecontrol($gp)
/* 12E0 */ lh     $a3, 0x39E($s0)
/* 12E4 */ lw     $t8, GOT_data($gp)
/* 12E8 */ lw     $t0, GOT_data($gp)
/* 12EC */ lw     $t3, GOT_bss($gp)
/* 12F0 */ lw     $t5, 0x0($t5)
/* 12F4 */ addiu  $t1, $zero, 0x7
/* 12F8 */ addiu  $t2, $s0, 0x3A8
/* 12FC */ addiu  $t8, $t8, %lo(data_0)
/* 1300 */ addiu  $t0, $t0, %lo(data_94)
/* 1304 */ addiu  $t3, $t3, %lo(bss_0)
/* 1308 */ sw     $t3, 0x20($sp)
/* 130C */ sw     $t0, 0x14($sp)
/* 1310 */ sw     $t8, 0x10($sp)
/* 1314 */ sw     $t2, 0x1C($sp)
/* 1318 */ sw     $t1, 0x18($sp)
/* 131C */ lw     $t6, 0x0($t5)
/* 1320 */ lw     $a0, 0x50($sp)
/* 1324 */ lw     $a1, 0x58($sp)
/* 1328 */ lw     $t9, 0x50($t6)  # gDLL_baddiecontrol[19]
/* 132C */ jalr   $t9
/* 1330 */ nop
/* 1334 */ lw     $gp, 0x30($sp)
/* 1338 */ beqz   $v0, .L1368
/* 133C */ or     $v1, $v0, $zero
/* 1340 */ lw     $t9, GOT_text($gp)
/* 1344 */ lw     $a1, GOT_bss($gp)
/* 1348 */ lw     $a0, 0x50($sp)
/* 134C */ addiu  $t9, $t9, %lo(ClubSharpClaw_hitEffect)
/* 1350 */ or     $a2, $zero, $zero
/* 1354 */ sw     $v0, 0x48($sp)
/* 1358 */ jalr   $t9
/* 135C */ addiu  $a1, $a1, %lo(bss_0)
/* 1360 */ lw     $gp, 0x30($sp)
/* 1364 */ lw     $v1, 0x48($sp)
.L1368:
/* 1368 */ addiu  $at, $zero, 0x5
/* 136C */ beq    $v1, $at, .L1388
/* 1370 */ addiu  $t4, $zero, 0x2
/* 1374 */ addiu  $at, $zero, 0xE
/* 1378 */ beq    $v1, $at, .L1388
/* 137C */ addiu  $at, $zero, 0xF
/* 1380 */ bnel   $v1, $at, .L13AC
/* 1384 */ addiu  $at, $zero, 0x19
.L1388:
/* 1388 */ sb     $t4, 0x3B4($s0)
/* 138C */ lw     $t9, GOT_objGetPlayer($gp)
/* 1390 */ jalr   $t9
/* 1394 */ nop
/* 1398 */ lw     $t7, 0x58($sp)
/* 139C */ lw     $gp, 0x30($sp)
/* 13A0 */ b      .L14AC
/* 13A4 */ sw     $v0, 0x2C8($t7)
/* 13A8 */ addiu  $at, $zero, 0x19
.L13AC:
/* 13AC */ bne    $v1, $at, .L13D8
/* 13B0 */ addiu  $t8, $zero, 0x2
/* 13B4 */ sb     $t8, 0x3B4($s0)
/* 13B8 */ lui    $at, 0x43C8
/* 13BC */ mtc1   $at, $f4
/* 13C0 */ lw     $t0, 0x4C($sp)
/* 13C4 */ swc1   $f4, 0x14($t0)
/* 13C8 */ lhu    $t1, 0x3B2($s0)
/* 13CC */ ori    $t2, $t1, 0x80
/* 13D0 */ b      .L14AC
/* 13D4 */ sh     $t2, 0x3B2($s0)
.L13D8:
/* 13D8 */ beqz   $v1, .L14AC
/* 13DC */ lw     $v0, 0x4C($sp)
/* 13E0 */ addiu  $t3, $zero, 0x2
/* 13E4 */ sb     $t3, 0x3B4($s0)
/* 13E8 */ lui    $at, 0x4370
/* 13EC */ mtc1   $at, $f6
/* 13F0 */ lwc1   $f8, 0x4($v0)
/* 13F4 */ c.lt.s $f8, $f6
/* 13F8 */ nop
/* 13FC */ bc1fl  .L1418
/* 1400 */ sh     $zero, 0x8($v0)
/* 1404 */ lh     $t5, 0x8($v0)
/* 1408 */ addiu  $t6, $t5, 0x1
/* 140C */ b      .L1418
/* 1410 */ sh     $t6, 0x8($v0)
/* 1414 */ sh     $zero, 0x8($v0)
.L1418:
/* 1418 */ lw     $t9, 0x58($sp)
/* 141C */ lb     $t4, 0x348($t9)
/* 1420 */ blezl  $t4, .L14B0
/* 1424 */ lw     $ra, 0x34($sp)
/* 1428 */ lh     $t7, 0x8($v0)
/* 142C */ mtc1   $zero, $f10
/* 1430 */ addiu  $t8, $zero, 0x8
/* 1434 */ slti   $at, $t7, 0x2
/* 1438 */ bnez   $at, .L1480
/* 143C */ swc1   $f10, 0x4($v0)
/* 1440 */ sh     $zero, 0x8($v0)
/* 1444 */ lw     $t0, 0x58($sp)
/* 1448 */ lw     $t9, GOT_text($gp)
/* 144C */ addiu  $t1, $zero, 0x1
/* 1450 */ sh     $t8, 0x268($t0)
/* 1454 */ sb     $t1, 0x273($t0)
/* 1458 */ addiu  $t9, $t9, %lo(ClubSharpClaw_orderOne)
/* 145C */ lw     $a1, 0x50($sp)
/* 1460 */ jalr   $t9
/* 1464 */ addiu  $a0, $zero, 0x2
/* 1468 */ beqz   $v0, .L14AC
/* 146C */ lw     $gp, 0x30($sp)
/* 1470 */ lw     $t3, 0x4C($sp)
/* 1474 */ addiu  $t2, $zero, 0x1
/* 1478 */ b      .L14AC
/* 147C */ sb     $t2, 0xA($t3)
.L1480:
/* 1480 */ lw     $t9, GOT_text($gp)
/* 1484 */ addiu  $a0, $zero, 0x2
/* 1488 */ lw     $a1, 0x50($sp)
/* 148C */ addiu  $t9, $t9, %lo(ClubSharpClaw_orderOne)
/* 1490 */ jalr   $t9
/* 1494 */ nop
/* 1498 */ beqz   $v0, .L14AC
/* 149C */ lw     $gp, 0x30($sp)
/* 14A0 */ lw     $t6, 0x4C($sp)
/* 14A4 */ addiu  $t5, $zero, 0x1
/* 14A8 */ sb     $t5, 0xA($t6)
.L14AC:
/* 14AC */ lw     $ra, 0x34($sp)
.L14B0:
/* 14B0 */ lw     $s0, 0x2C($sp)
/* 14B4 */ addiu  $sp, $sp, 0x50
/* 14B8 */ jr     $ra
/* 14BC */ nop

# while it has a target: head to it, gives up when lost, runs the state machines
glabel ClubSharpClaw_updateFight
/* 14C0 */ lui    $gp, 0x0
/* 14C4 */ ori    $gp, $gp, 0x0
/* 14C8 */ nop
/* 14CC */ addiu  $sp, $sp, -0x48
/* 14D0 */ sw     $s2, 0x24($sp)
/* 14D4 */ sw     $s1, 0x20($sp)
/* 14D8 */ sw     $s0, 0x1C($sp)
/* 14DC */ or     $s0, $a2, $zero
/* 14E0 */ or     $s1, $a3, $zero
/* 14E4 */ or     $s2, $a0, $zero
/* 14E8 */ sw     $ra, 0x2C($sp)
/* 14EC */ sw     $gp, 0x28($sp)
/* 14F0 */ sw     $a1, 0x4C($sp)
/* 14F4 */ lw     $t6, 0x3F4($s0)
/* 14F8 */ or     $a0, $s2, $zero
/* 14FC */ addiu  $a2, $s0, 0x3BC
/* 1500 */ sw     $t6, 0x44($sp)
/* 1504 */ lw     $t7, 0x2C8($s1)
/* 1508 */ lw     $v1, 0x4C($s2)
/* 150C */ beqz   $t7, .L1530
/* 1510 */ sw     $t7, 0x34($sp)
/* 1514 */ lw     $t9, GOT_objTurnHeadTo($gp)
/* 1518 */ or     $a1, $t7, $zero
/* 151C */ addiu  $a3, $zero, 0x19
/* 1520 */ jalr   $t9
/* 1524 */ sw     $v1, 0x40($sp)
/* 1528 */ lw     $gp, 0x28($sp)
/* 152C */ lw     $v1, 0x40($sp)
.L1530:
/* 1530 */ lhu    $t1, 0x3E2($s0)
/* 1534 */ lbu    $a3, 0x3B0($s0)
/* 1538 */ or     $a0, $s2, $zero
/* 153C */ mtc1   $t1, $f4
/* 1540 */ andi   $t9, $a3, 0x10
/* 1544 */ sltiu  $a3, $t9, 0x1
/* 1548 */ or     $a1, $s1, $zero
/* 154C */ bgez   $t1, .L1564
/* 1550 */ cvt.s.w $f6, $f4
/* 1554 */ lui    $at, 0x4F80
/* 1558 */ mtc1   $at, $f8
/* 155C */ nop
/* 1560 */ add.s  $f6, $f6, $f8
.L1564:
/* 1564 */ lw     $at, GOT_ro($gp)
/* 1568 */ lw     $t2, GOT_gDLL_baddiecontrol($gp)
/* 156C */ sw     $v1, 0x40($sp)
/* 1570 */ lwc1   $f10, %lo(ro_0)($at)
/* 1574 */ lw     $t2, 0x0($t2)
/* 1578 */ mul.s  $f16, $f6, $f10
/* 157C */ lw     $t3, 0x0($t2)
/* 1580 */ lw     $t9, 0x44($t3)  # gDLL_baddiecontrol[16]
/* 1584 */ mfc1   $a2, $f16
/* 1588 */ jalr   $t9
/* 158C */ nop
/* 1590 */ lw     $gp, 0x28($sp)
/* 1594 */ beqz   $v0, .L16D8
/* 1598 */ lw     $v1, 0x40($sp)
/* 159C */ lw     $t4, 0x3AC($s0)
/* 15A0 */ sb     $zero, 0x33D($s1)
/* 15A4 */ addiu  $at, $zero, -0x1
/* 15A8 */ sw     $t4, 0x2C8($s1)
/* 15AC */ lb     $t5, 0x2E($v1)
/* 15B0 */ addiu  $t6, $zero, 0x1
/* 15B4 */ beql   $t5, $at, .L15F8
/* 15B8 */ mtc1   $zero, $f0
/* 15BC */ sb     $t6, 0x3B4($s0)
/* 15C0 */ lw     $t7, 0x4C($sp)
/* 15C4 */ beql   $t7, $zero, .L1674
/* 15C8 */ lb     $t0, 0x348($s1)
/* 15CC */ lw     $t8, GOT_gDLL_animseq($gp)
/* 15D0 */ or     $a0, $t7, $zero
/* 15D4 */ lh     $a1, 0x24($v1)
/* 15D8 */ lw     $t8, 0x0($t8)
/* 15DC */ lw     $t0, 0x0($t8)
/* 15E0 */ lw     $t9, 0x58($t0)  # gDLL_animseq[21]
/* 15E4 */ jalr   $t9
/* 15E8 */ nop
/* 15EC */ b      .L1670
/* 15F0 */ lw     $gp, 0x28($sp)
/* 15F4 */ mtc1   $zero, $f0
.L15F8:
/* 15F8 */ nop
/* 15FC */ swc1   $f0, 0x28C($s1)
/* 1600 */ swc1   $f0, 0x278($s1)
/* 1604 */ lw     $t1, 0x44($sp)
/* 1608 */ sb     $zero, 0x2($t1)
/* 160C */ lw     $a0, 0x3F8($s0)
/* 1610 */ sb     $zero, 0x3B4($s0)
/* 1614 */ beql   $a0, $zero, .L1674
/* 1618 */ lb     $t0, 0x348($s1)
/* 161C */ lw     $t3, GOT_gDLL_curves($gp)
/* 1620 */ addiu  $t2, $zero, -0x1
/* 1624 */ sw     $t2, 0x10($sp)
/* 1628 */ lw     $t3, 0x0($t3)
/* 162C */ lw     $a3, GOT_data($gp)
/* 1630 */ or     $a1, $s2, $zero
/* 1634 */ lw     $t4, 0x0($t3)
/* 1638 */ lui    $a2, 0x442F
/* 163C */ addiu  $a3, $a3, %lo(data_164)
/* 1640 */ lw     $t9, 0x8C($t4)  # gDLL_curves[34]
/* 1644 */ jalr   $t9
/* 1648 */ nop
/* 164C */ beqz   $v0, .L1664
/* 1650 */ lw     $gp, 0x28($sp)
/* 1654 */ lhu    $t5, 0x3B2($s0)
/* 1658 */ andi   $t6, $t5, 0xFFF7
/* 165C */ b      .L1670
/* 1660 */ sh     $t6, 0x3B2($s0)
.L1664:
/* 1664 */ lhu    $t7, 0x3B2($s0)
/* 1668 */ ori    $t8, $t7, 0x8
/* 166C */ sh     $t8, 0x3B2($s0)
.L1670:
/* 1670 */ lb     $t0, 0x348($s1)
.L1674:
/* 1674 */ beql   $t0, $zero, .L16DC
/* 1678 */ lb     $t7, 0x348($s1)
/* 167C */ lhu    $t1, 0x3B2($s0)
/* 1680 */ addiu  $t6, $zero, 0xB
/* 1684 */ andi   $t2, $t1, 0x4
/* 1688 */ beql   $t2, $zero, .L16D8
/* 168C */ sh     $t6, 0x268($s1)
/* 1690 */ lw     $t9, GOT_objGetSidekick($gp)
/* 1694 */ jalr   $t9
/* 1698 */ nop
/* 169C */ lw     $gp, 0x28($sp)
/* 16A0 */ beqz   $v0, .L16C8
/* 16A4 */ or     $a0, $v0, $zero
/* 16A8 */ lw     $t3, 0x68($v0)
/* 16AC */ addiu  $a1, $zero, 0x1
/* 16B0 */ or     $a2, $s2, $zero
/* 16B4 */ lw     $t4, 0x0($t3)
/* 16B8 */ lw     $t9, 0x58($t4)
/* 16BC */ jalr   $t9
/* 16C0 */ nop
/* 16C4 */ lw     $gp, 0x28($sp)
.L16C8:
/* 16C8 */ addiu  $t5, $zero, 0xD
/* 16CC */ b      .L16D8
/* 16D0 */ sh     $t5, 0x268($s1)
/* 16D4 */ sh     $t6, 0x268($s1)
.L16D8:
/* 16D8 */ lb     $t7, 0x348($s1)
.L16DC:
/* 16DC */ blez   $t7, .L16F8
/* 16E0 */ nop
/* 16E4 */ lw     $t9, GOT_objHitsOn($gp)
/* 16E8 */ or     $a0, $s2, $zero
/* 16EC */ jalr   $t9
/* 16F0 */ nop
/* 16F4 */ lw     $gp, 0x28($sp)
.L16F8:
/* 16F8 */ lw     $t8, GOT_gDLL_baddiecontrol($gp)
/* 16FC */ lui    $a2, 0x3E2E
/* 1700 */ ori    $a2, $a2, 0x147B
/* 1704 */ lw     $t8, 0x0($t8)
/* 1708 */ or     $a0, $s2, $zero
/* 170C */ or     $a1, $s1, $zero
/* 1710 */ lw     $t0, 0x0($t8)
/* 1714 */ addiu  $a3, $zero, 0x1
/* 1718 */ lw     $t9, 0x2C($t0)  # gDLL_baddiecontrol[10]
/* 171C */ jalr   $t9
/* 1720 */ nop
/* 1724 */ lw     $gp, 0x28($sp)
/* 1728 */ lw     $t1, 0xC0($s2)
/* 172C */ or     $a0, $s2, $zero
/* 1730 */ lw     $t4, GOT_gDLL_objfsa($gp)
/* 1734 */ lw     $t2, GOT_bss($gp)
/* 1738 */ lw     $t3, GOT_bss($gp)
/* 173C */ sw     $t1, 0x3AC($s0)
/* 1740 */ sw     $zero, 0xC0($s2)
/* 1744 */ lw     $t4, 0x0($t4)
/* 1748 */ lw     $at, GOT_D_8008C958($gp)
/* 174C */ addiu  $t2, $t2, %lo(bss_20)
/* 1750 */ addiu  $t3, $t3, %lo(bss_88)
/* 1754 */ sw     $t3, 0x14($sp)
/* 1758 */ sw     $t2, 0x10($sp)
/* 175C */ lw     $t5, 0x0($t4)
/* 1760 */ lwc1   $f0, 0x0($at)
/* 1764 */ or     $a1, $s1, $zero
/* 1768 */ lw     $t9, 0x8($t5)  # gDLL_objfsa[1]
/* 176C */ mfc1   $a2, $f0
/* 1770 */ mfc1   $a3, $f0
/* 1774 */ jalr   $t9
/* 1778 */ nop
/* 177C */ lw     $t6, 0x3AC($s0)
/* 1780 */ lw     $gp, 0x28($sp)
/* 1784 */ sw     $t6, 0xC0($s2)
/* 1788 */ lw     $ra, 0x2C($sp)
/* 178C */ lw     $s0, 0x1C($sp)
/* 1790 */ lw     $s1, 0x20($sp)
/* 1794 */ lw     $s2, 0x24($sp)
/* 1798 */ jr     $ra
/* 179C */ addiu  $sp, $sp, 0x48

# used in sequences: if a target is found, sets it and starts the fight
glabel ClubSharpClaw_lookForTarget
/* 17A0 */ lui    $gp, 0x0
/* 17A4 */ ori    $gp, $gp, 0x0
/* 17A8 */ nop
/* 17AC */ addiu  $sp, $sp, -0x40
/* 17B0 */ sw     $s0, 0x2C($sp)
/* 17B4 */ or     $s0, $a1, $zero
/* 17B8 */ sw     $ra, 0x34($sp)
/* 17BC */ sw     $gp, 0x30($sp)
/* 17C0 */ sw     $a0, 0x40($sp)
/* 17C4 */ sw     $a2, 0x48($sp)
/* 17C8 */ lw     $t9, GOT_objGetPlayer($gp)
/* 17CC */ lw     $t6, 0x3F4($s0)
/* 17D0 */ jalr   $t9
/* 17D4 */ sw     $t6, 0x3C($sp)
/* 17D8 */ lbu    $t7, 0x3B0($s0)
/* 17DC */ lw     $gp, 0x30($sp)
/* 17E0 */ or     $a0, $v0, $zero
/* 17E4 */ andi   $t8, $t7, 0x40
/* 17E8 */ bnel   $t8, $zero, .L18DC
/* 17EC */ lw     $ra, 0x34($sp)
/* 17F0 */ lw     $t9, 0x68($v0)
/* 17F4 */ lw     $t0, 0x0($t9)
/* 17F8 */ lw     $t9, 0xCC($t0)
/* 17FC */ jalr   $t9
/* 1800 */ nop
/* 1804 */ addiu  $at, $zero, 0x40
/* 1808 */ beq    $v0, $at, .L18D8
/* 180C */ lw     $gp, 0x30($sp)
/* 1810 */ lhu    $t1, 0x3E2($s0)
/* 1814 */ lw     $a0, 0x40($sp)
/* 1818 */ lw     $a1, 0x48($sp)
/* 181C */ mtc1   $t1, $f4
/* 1820 */ lui    $at, 0x4F80
/* 1824 */ bgez   $t1, .L1838
/* 1828 */ cvt.s.w $f4, $f4
/* 182C */ mtc1   $at, $f6
/* 1830 */ nop
/* 1834 */ add.s  $f4, $f4, $f6
.L1838:
/* 1838 */ lw     $t2, GOT_gDLL_baddiecontrol($gp)
/* 183C */ mfc1   $a2, $f4
/* 1840 */ ori    $a3, $zero, 0x8000
/* 1844 */ lw     $t2, 0x0($t2)
/* 1848 */ lw     $t3, 0x0($t2)
/* 184C */ lw     $t9, 0x48($t3)  # gDLL_baddiecontrol[17]
/* 1850 */ jalr   $t9
/* 1854 */ nop
/* 1858 */ beqz   $v0, .L18D8
/* 185C */ lw     $gp, 0x30($sp)
/* 1860 */ lh     $a3, 0x39E($s0)
/* 1864 */ lw     $t6, GOT_gDLL_baddiecontrol($gp)
/* 1868 */ addiu  $t4, $s0, 0x3B4
/* 186C */ addiu  $t5, $zero, 0x1
/* 1870 */ lw     $t6, 0x0($t6)
/* 1874 */ sw     $t5, 0x20($sp)
/* 1878 */ sw     $t4, 0x10($sp)
/* 187C */ sw     $v0, 0x38($sp)
/* 1880 */ sw     $zero, 0x1C($sp)
/* 1884 */ sw     $zero, 0x18($sp)
/* 1888 */ sw     $zero, 0x14($sp)
/* 188C */ lw     $t7, 0x0($t6)
/* 1890 */ lw     $a0, 0x40($sp)
/* 1894 */ lw     $a1, 0x48($sp)
/* 1898 */ lw     $t9, 0x28($t7)  # gDLL_baddiecontrol[9]
/* 189C */ addiu  $a2, $s0, 0x34C
/* 18A0 */ jalr   $t9
/* 18A4 */ nop
/* 18A8 */ lw     $t8, 0x48($sp)
/* 18AC */ lw     $v1, 0x38($sp)
/* 18B0 */ lw     $gp, 0x30($sp)
/* 18B4 */ sb     $zero, 0x33D($t8)
/* 18B8 */ sw     $v1, 0x2C8($t8)
/* 18BC */ lbu    $t0, 0x3B0($s0)
/* 18C0 */ addiu  $v0, $zero, 0x2
/* 18C4 */ sb     $v0, 0x3B4($s0)
/* 18C8 */ andi   $t1, $t0, 0xFFEF
/* 18CC */ sb     $t1, 0x3B0($s0)
/* 18D0 */ lw     $t2, 0x3C($sp)
/* 18D4 */ sb     $v0, 0xA($t2)
.L18D8:
/* 18D8 */ lw     $ra, 0x34($sp)
.L18DC:
/* 18DC */ lw     $s0, 0x2C($sp)
/* 18E0 */ addiu  $sp, $sp, 0x40
/* 18E4 */ jr     $ra
/* 18E8 */ nop

# no fight: walks its curve or stands, and looks for a target
glabel ClubSharpClaw_updatePatrol
/* 18EC */ lui    $gp, 0x0
/* 18F0 */ ori    $gp, $gp, 0x0
/* 18F4 */ nop
/* 18F8 */ addiu  $sp, $sp, -0x60
/* 18FC */ sw     $s1, 0x34($sp)
/* 1900 */ sw     $s0, 0x30($sp)
/* 1904 */ or     $s0, $a2, $zero
/* 1908 */ or     $s1, $a1, $zero
/* 190C */ sw     $ra, 0x3C($sp)
/* 1910 */ sw     $gp, 0x38($sp)
/* 1914 */ sw     $a0, 0x60($sp)
/* 1918 */ lw     $t6, 0x3F8($s1)
/* 191C */ lw     $t9, GOT_objGetPlayer($gp)
/* 1920 */ sw     $t6, 0x4C($sp)
/* 1924 */ lw     $t7, 0x3F4($s1)
/* 1928 */ jalr   $t9
/* 192C */ sw     $t7, 0x48($sp)
/* 1930 */ sw     $v0, 0x44($sp)
/* 1934 */ lb     $t8, 0x348($s0)
/* 1938 */ lw     $gp, 0x38($sp)
/* 193C */ beql   $t8, $zero, .L1E1C
/* 1940 */ lw     $ra, 0x3C($sp)
/* 1944 */ lw     $t9, GOT_gDLL_baddiecontrol($gp)
/* 1948 */ lui    $a2, 0x3E2E
/* 194C */ ori    $a2, $a2, 0x147B
/* 1950 */ lw     $t9, 0x0($t9)
/* 1954 */ lw     $a0, 0x60($sp)
/* 1958 */ or     $a1, $s0, $zero
/* 195C */ lw     $t0, 0x0($t9)
/* 1960 */ addiu  $a3, $zero, 0x1
/* 1964 */ lw     $t9, 0x2C($t0)  # gDLL_baddiecontrol[10]
/* 1968 */ jalr   $t9
/* 196C */ nop
/* 1970 */ lhu    $t1, 0x3B2($s1)
/* 1974 */ lw     $gp, 0x38($sp)
/* 1978 */ andi   $t2, $t1, 0x4
/* 197C */ bnel   $t2, $zero, .L1DB4
/* 1980 */ lw     $t3, 0x60($sp)
/* 1984 */ lh     $t3, 0x268($s0)
/* 1988 */ addiu  $at, $zero, 0x1
/* 198C */ addiu  $t4, $zero, 0x2
/* 1990 */ beql   $t3, $at, .L1DB4
/* 1994 */ lw     $t3, 0x60($sp)
/* 1998 */ sh     $t4, 0x268($s0)
/* 199C */ lhu    $t5, 0x3B2($s1)
/* 19A0 */ lw     $v1, 0x60($sp)
/* 19A4 */ lw     $v0, 0x4C($sp)
/* 19A8 */ andi   $t6, $t5, 0x8
/* 19AC */ beql   $t6, $zero, .L1C64
/* 19B0 */ lb     $v0, 0x272($s0)
/* 19B4 */ lwc1   $f4, 0x68($v0)
/* 19B8 */ lwc1   $f6, 0xC($v1)
/* 19BC */ lwc1   $f8, 0x70($v0)
/* 19C0 */ lwc1   $f10, 0x14($v1)
/* 19C4 */ sub.s  $f0, $f4, $f6
/* 19C8 */ lw     $t9, GOT_sqrtf($gp)
/* 19CC */ sub.s  $f2, $f8, $f10
/* 19D0 */ mul.s  $f16, $f0, $f0
/* 19D4 */ nop
/* 19D8 */ mul.s  $f18, $f2, $f2
/* 19DC */ jalr   $t9
/* 19E0 */ add.s  $f12, $f16, $f18
/* 19E4 */ lui    $at, 0x4120
/* 19E8 */ mtc1   $at, $f4
/* 19EC */ lw     $gp, 0x38($sp)
/* 19F0 */ lw     $a0, 0x4C($sp)
/* 19F4 */ div.s  $f6, $f4, $f0
/* 19F8 */ lw     $t9, GOT_curveMoveAdvance($gp)
/* 19FC */ mfc1   $a1, $f6
/* 1A00 */ jalr   $t9
/* 1A04 */ nop
/* 1A08 */ bnez   $v0, .L1A20
/* 1A0C */ lw     $gp, 0x38($sp)
/* 1A10 */ lw     $a0, 0x4C($sp)
/* 1A14 */ lw     $t7, 0x10($a0)
/* 1A18 */ beql   $t7, $zero, .L1A90
/* 1A1C */ lw     $v1, 0x48($sp)
.L1A20:
/* 1A20 */ lw     $t8, GOT_gDLL_curves($gp)
/* 1A24 */ lw     $a0, 0x4C($sp)
/* 1A28 */ lw     $t8, 0x0($t8)
/* 1A2C */ lw     $t0, 0x0($t8)
/* 1A30 */ lw     $t9, 0x90($t0)  # gDLL_curves[35]
/* 1A34 */ jalr   $t9
/* 1A38 */ nop
/* 1A3C */ beqz   $v0, .L1A8C
/* 1A40 */ lw     $gp, 0x38($sp)
/* 1A44 */ lw     $t2, GOT_gDLL_curves($gp)
/* 1A48 */ lw     $a0, 0x3F8($s1)
/* 1A4C */ addiu  $t1, $zero, -0x1
/* 1A50 */ lw     $t2, 0x0($t2)
/* 1A54 */ sw     $t1, 0x10($sp)
/* 1A58 */ lw     $a3, GOT_data($gp)
/* 1A5C */ lw     $t3, 0x0($t2)
/* 1A60 */ lw     $a1, 0x60($sp)
/* 1A64 */ lui    $a2, 0x442F
/* 1A68 */ lw     $t9, 0x8C($t3)  # gDLL_curves[34]
/* 1A6C */ addiu  $a3, $a3, %lo(data_164)
/* 1A70 */ jalr   $t9
/* 1A74 */ nop
/* 1A78 */ beqz   $v0, .L1A8C
/* 1A7C */ lw     $gp, 0x38($sp)
/* 1A80 */ lhu    $t4, 0x3B2($s1)
/* 1A84 */ andi   $t5, $t4, 0xFFF7
/* 1A88 */ sh     $t5, 0x3B2($s1)
.L1A8C:
/* 1A8C */ lw     $v1, 0x48($sp)
.L1A90:
/* 1A90 */ lw     $a0, 0x4C($sp)
/* 1A94 */ lbu    $v0, 0x2($v1)
/* 1A98 */ lbu    $t6, 0x1($v1)
/* 1A9C */ slt    $at, $v0, $t6
/* 1AA0 */ beqz   $at, .L1AB8
/* 1AA4 */ nop
/* 1AA8 */ lw     $t7, GOT_D_8008C950($gp)
/* 1AAC */ lbu    $t7, 0x0($t7)
/* 1AB0 */ addu   $t8, $v0, $t7
/* 1AB4 */ sb     $t8, 0x2($v1)
.L1AB8:
/* 1AB8 */ lw     $t9, GOT_arctan2f($gp)
/* 1ABC */ lwc1   $f12, 0x74($a0)
/* 1AC0 */ lwc1   $f14, 0x7C($a0)
/* 1AC4 */ jalr   $t9
/* 1AC8 */ nop
/* 1ACC */ lw     $a0, 0x60($sp)
/* 1AD0 */ andi   $t0, $v0, 0xFFFF
/* 1AD4 */ ori    $at, $zero, 0x8000
/* 1AD8 */ lhu    $t2, 0x0($a0)
/* 1ADC */ mtc1   $zero, $f6
/* 1AE0 */ lw     $gp, 0x38($sp)
/* 1AE4 */ subu   $t3, $t0, $t2
/* 1AE8 */ addu   $t9, $t3, $at
/* 1AEC */ mtc1   $t9, $f8
/* 1AF0 */ lui    $at, 0x4700
/* 1AF4 */ mtc1   $at, $f10
/* 1AF8 */ cvt.s.w $f0, $f8
/* 1AFC */ c.lt.s $f10, $f0
/* 1B00 */ nop
/* 1B04 */ bc1fl  .L1B1C
/* 1B08 */ lui    $at, 0xC700
/* 1B0C */ lw     $at, GOT_ro($gp)
/* 1B10 */ lwc1   $f16, %lo(ro_4)($at)
/* 1B14 */ add.s  $f0, $f16, $f0
/* 1B18 */ lui    $at, 0xC700
.L1B1C:
/* 1B1C */ mtc1   $at, $f18
/* 1B20 */ nop
/* 1B24 */ c.lt.s $f0, $f18
/* 1B28 */ nop
/* 1B2C */ bc1fl  .L1B44
/* 1B30 */ c.lt.s $f0, $f6
/* 1B34 */ lw     $at, GOT_ro($gp)
/* 1B38 */ lwc1   $f4, %lo(ro_8)($at)
/* 1B3C */ add.s  $f0, $f4, $f0
/* 1B40 */ c.lt.s $f0, $f6
.L1B44:
/* 1B44 */ nop
/* 1B48 */ bc1fl  .L1B5C
/* 1B4C */ mov.s  $f2, $f0
/* 1B50 */ b      .L1B5C
/* 1B54 */ neg.s  $f2, $f0
/* 1B58 */ mov.s  $f2, $f0
.L1B5C:
/* 1B5C */ lw     $at, GOT_ro($gp)
/* 1B60 */ lwc1   $f12, %lo(ro_C)($at)
/* 1B64 */ lui    $at, 0x3F80
/* 1B68 */ mtc1   $at, $f8
/* 1B6C */ lw     $at, GOT_ro($gp)
/* 1B70 */ lwc1   $f10, %lo(ro_10)($at)
/* 1B74 */ lui    $at, 0x4F80
/* 1B78 */ div.s  $f16, $f2, $f10
/* 1B7C */ sub.s  $f0, $f8, $f16
/* 1B80 */ c.lt.s $f0, $f12
/* 1B84 */ swc1   $f0, 0x278($s0)
/* 1B88 */ bc1fl  .L1B98
/* 1B8C */ lw     $t4, 0x48($sp)
/* 1B90 */ swc1   $f12, 0x278($s0)
/* 1B94 */ lw     $t4, 0x48($sp)
.L1B98:
/* 1B98 */ mtc1   $zero, $f0
/* 1B9C */ lbu    $t5, 0x2($t4)
/* 1BA0 */ mtc1   $t5, $f18
/* 1BA4 */ bgez   $t5, .L1BB8
/* 1BA8 */ cvt.s.w $f4, $f18
/* 1BAC */ mtc1   $at, $f6
/* 1BB0 */ nop
/* 1BB4 */ add.s  $f4, $f4, $f6
.L1BB8:
/* 1BB8 */ lui    $at, 0x42C8
/* 1BBC */ mtc1   $at, $f10
/* 1BC0 */ lwc1   $f16, 0x278($s0)
/* 1BC4 */ lw     $t7, GOT_gDLL_objfsa($gp)
/* 1BC8 */ div.s  $f8, $f4, $f10
/* 1BCC */ lui    $at, 0x4270
/* 1BD0 */ mtc1   $at, $f4
/* 1BD4 */ or     $a1, $s0, $zero
/* 1BD8 */ mul.s  $f18, $f16, $f8
/* 1BDC */ swc1   $f18, 0x278($s0)
/* 1BE0 */ lwc1   $f6, 0x278($s0)
/* 1BE4 */ swc1   $f6, 0x28C($s0)
/* 1BE8 */ lw     $t6, 0x4C($sp)
/* 1BEC */ lw     $t7, 0x0($t7)
/* 1BF0 */ lw     $a2, 0x68($t6)
/* 1BF4 */ lw     $a3, 0x70($t6)
/* 1BF8 */ swc1   $f0, 0x14($sp)
/* 1BFC */ swc1   $f0, 0x10($sp)
/* 1C00 */ swc1   $f4, 0x18($sp)
/* 1C04 */ lw     $t8, 0x0($t7)
/* 1C08 */ lw     $t9, 0x1C($t8)  # gDLL_objfsa[6]
/* 1C0C */ jalr   $t9
/* 1C10 */ nop
/* 1C14 */ lb     $v0, 0x272($s0)
/* 1C18 */ lw     $gp, 0x38($sp)
/* 1C1C */ bnez   $v0, .L1C30
/* 1C20 */ nop
/* 1C24 */ lb     $t1, 0x33A($s0)
/* 1C28 */ beqz   $t1, .L1CA4
/* 1C2C */ nop
.L1C30:
/* 1C30 */ lw     $t0, GOT_gDLL_objfsa($gp)
/* 1C34 */ lw     $a0, 0x60($sp)
/* 1C38 */ or     $a1, $s0, $zero
/* 1C3C */ lw     $t0, 0x0($t0)
/* 1C40 */ addiu  $a2, $zero, 0x1
/* 1C44 */ lw     $t2, 0x0($t0)
/* 1C48 */ lw     $t9, 0x14($t2)  # gDLL_objfsa[4]
/* 1C4C */ jalr   $t9
/* 1C50 */ nop
/* 1C54 */ lw     $gp, 0x38($sp)
/* 1C58 */ b      .L1CA4
/* 1C5C */ lb     $v0, 0x272($s0)
/* 1C60 */ lb     $v0, 0x272($s0)
.L1C64:
/* 1C64 */ bnez   $v0, .L1C78
/* 1C68 */ nop
/* 1C6C */ lb     $t3, 0x33A($s0)
/* 1C70 */ beqz   $t3, .L1CA4
/* 1C74 */ nop
.L1C78:
/* 1C78 */ lw     $t4, GOT_gDLL_objfsa($gp)
/* 1C7C */ lw     $a0, 0x60($sp)
/* 1C80 */ or     $a1, $s0, $zero
/* 1C84 */ lw     $t4, 0x0($t4)
/* 1C88 */ or     $a2, $zero, $zero
/* 1C8C */ lw     $t5, 0x0($t4)
/* 1C90 */ lw     $t9, 0x14($t5)  # gDLL_objfsa[4]
/* 1C94 */ jalr   $t9
/* 1C98 */ nop
/* 1C9C */ lw     $gp, 0x38($sp)
/* 1CA0 */ lb     $v0, 0x272($s0)
.L1CA4:
/* 1CA4 */ bnel   $v0, $zero, .L1CBC
/* 1CA8 */ lbu    $t7, 0x3B0($s1)
/* 1CAC */ lb     $t6, 0x33A($s0)
/* 1CB0 */ beql   $t6, $zero, .L1DB4
/* 1CB4 */ lw     $t3, 0x60($sp)
/* 1CB8 */ lbu    $t7, 0x3B0($s1)
.L1CBC:
/* 1CBC */ lw     $a0, 0x44($sp)
/* 1CC0 */ andi   $t8, $t7, 0x40
/* 1CC4 */ bnel   $t8, $zero, .L1DB4
/* 1CC8 */ lw     $t3, 0x60($sp)
/* 1CCC */ lw     $t1, 0x68($a0)
/* 1CD0 */ lw     $t0, 0x0($t1)
/* 1CD4 */ lw     $t9, 0xCC($t0)
/* 1CD8 */ jalr   $t9
/* 1CDC */ nop
/* 1CE0 */ addiu  $at, $zero, 0x40
/* 1CE4 */ beq    $v0, $at, .L1DB0
/* 1CE8 */ lw     $gp, 0x38($sp)
/* 1CEC */ lhu    $t2, 0x3E2($s1)
/* 1CF0 */ lw     $a0, 0x60($sp)
/* 1CF4 */ or     $a1, $s0, $zero
/* 1CF8 */ mtc1   $t2, $f10
/* 1CFC */ lui    $at, 0x4F80
/* 1D00 */ bgez   $t2, .L1D14
/* 1D04 */ cvt.s.w $f10, $f10
/* 1D08 */ mtc1   $at, $f16
/* 1D0C */ nop
/* 1D10 */ add.s  $f10, $f10, $f16
.L1D14:
/* 1D14 */ lw     $t3, GOT_gDLL_baddiecontrol($gp)
/* 1D18 */ mfc1   $a2, $f10
/* 1D1C */ ori    $a3, $zero, 0x8000
/* 1D20 */ lw     $t3, 0x0($t3)
/* 1D24 */ lw     $t4, 0x0($t3)
/* 1D28 */ lw     $t9, 0x48($t4)  # gDLL_baddiecontrol[17]
/* 1D2C */ jalr   $t9
/* 1D30 */ nop
/* 1D34 */ beqz   $v0, .L1DB0
/* 1D38 */ lw     $gp, 0x38($sp)
/* 1D3C */ lh     $a3, 0x39E($s1)
/* 1D40 */ lw     $t7, GOT_gDLL_baddiecontrol($gp)
/* 1D44 */ addiu  $t5, $s1, 0x3B4
/* 1D48 */ addiu  $t6, $zero, 0x1
/* 1D4C */ lw     $t7, 0x0($t7)
/* 1D50 */ sw     $t6, 0x20($sp)
/* 1D54 */ sw     $t5, 0x10($sp)
/* 1D58 */ sw     $v0, 0x5C($sp)
/* 1D5C */ sw     $zero, 0x1C($sp)
/* 1D60 */ sw     $zero, 0x18($sp)
/* 1D64 */ sw     $zero, 0x14($sp)
/* 1D68 */ lw     $t8, 0x0($t7)
/* 1D6C */ lw     $a0, 0x60($sp)
/* 1D70 */ or     $a1, $s0, $zero
/* 1D74 */ lw     $t9, 0x28($t8)  # gDLL_baddiecontrol[9]
/* 1D78 */ addiu  $a2, $s1, 0x34C
/* 1D7C */ jalr   $t9
/* 1D80 */ nop
/* 1D84 */ lw     $v1, 0x5C($sp)
/* 1D88 */ lw     $gp, 0x38($sp)
/* 1D8C */ sb     $zero, 0x33D($s0)
/* 1D90 */ sw     $v1, 0x2C8($s0)
/* 1D94 */ lbu    $t1, 0x3B0($s1)
/* 1D98 */ addiu  $v0, $zero, 0x2
/* 1D9C */ sb     $v0, 0x3B4($s1)
/* 1DA0 */ andi   $t0, $t1, 0xFFEF
/* 1DA4 */ sb     $t0, 0x3B0($s1)
/* 1DA8 */ lw     $t2, 0x48($sp)
/* 1DAC */ sb     $v0, 0xA($t2)
.L1DB0:
/* 1DB0 */ lw     $t3, 0x60($sp)
.L1DB4:
/* 1DB4 */ lw     $t8, GOT_gDLL_objfsa($gp)
/* 1DB8 */ lw     $t6, GOT_bss($gp)
/* 1DBC */ lw     $t4, 0xC0($t3)
/* 1DC0 */ lw     $t7, GOT_bss($gp)
/* 1DC4 */ lw     $at, GOT_D_8008C958($gp)
/* 1DC8 */ sw     $t4, 0x3AC($s1)
/* 1DCC */ lw     $a0, 0x60($sp)
/* 1DD0 */ addiu  $t6, $t6, %lo(bss_20)
/* 1DD4 */ addiu  $t7, $t7, %lo(bss_88)
/* 1DD8 */ sw     $zero, 0xC0($a0)
/* 1DDC */ lw     $t8, 0x0($t8)
/* 1DE0 */ sw     $t7, 0x14($sp)
/* 1DE4 */ sw     $t6, 0x10($sp)
/* 1DE8 */ lw     $t9, 0x0($t8)
/* 1DEC */ lwc1   $f0, 0x0($at)
/* 1DF0 */ or     $a1, $s0, $zero
/* 1DF4 */ lw     $t9, 0x8($t9)  # gDLL_objfsa[1]
/* 1DF8 */ mfc1   $a2, $f0
/* 1DFC */ mfc1   $a3, $f0
/* 1E00 */ jalr   $t9
/* 1E04 */ nop
/* 1E08 */ lw     $t1, 0x3AC($s1)
/* 1E0C */ lw     $t0, 0x60($sp)
/* 1E10 */ lw     $gp, 0x38($sp)
/* 1E14 */ sw     $t1, 0xC0($t0)
/* 1E18 */ lw     $ra, 0x3C($sp)
.L1E1C:
/* 1E1C */ lw     $s0, 0x30($sp)
/* 1E20 */ lw     $s1, 0x34($sp)
/* 1E24 */ jr     $ra
/* 1E28 */ addiu  $sp, $sp, 0x60

# animation events 1 and 2: step sound by the ground's material, with random pitch
glabel ClubSharpClaw_playFootsteps
/* 1E2C */ lui    $gp, 0x0
/* 1E30 */ ori    $gp, $gp, 0x0
/* 1E34 */ nop
/* 1E38 */ addiu  $sp, $sp, -0x40
/* 1E3C */ sw     $ra, 0x2C($sp)
/* 1E40 */ sw     $gp, 0x28($sp)
/* 1E44 */ sw     $a0, 0x40($sp)
/* 1E48 */ lb     $t6, 0x25B($a1)
/* 1E4C */ or     $t0, $zero, $zero
/* 1E50 */ beql   $t6, $zero, .L1E8C
/* 1E54 */ lw     $v0, 0x308($a2)
/* 1E58 */ lb     $v0, 0xBC($a1)
/* 1E5C */ sltiu  $at, $v0, 0x22
/* 1E60 */ beql   $at, $zero, .L1E7C
/* 1E64 */ slti   $at, $t0, 0x5
/* 1E68 */ lw     $t7, GOT_data($gp)
/* 1E6C */ addiu  $t7, $t7, %lo(data_18C)
/* 1E70 */ addu   $t8, $v0, $t7
/* 1E74 */ lbu    $t0, 0x0($t8)
/* 1E78 */ slti   $at, $t0, 0x5
.L1E7C:
/* 1E7C */ bnel   $at, $zero, .L1E8C
/* 1E80 */ lw     $v0, 0x308($a2)
/* 1E84 */ or     $t0, $zero, $zero
/* 1E88 */ lw     $v0, 0x308($a2)
.L1E8C:
/* 1E8C */ or     $v1, $zero, $zero
/* 1E90 */ andi   $t9, $v0, 0x2
/* 1E94 */ beqz   $t9, .L1EA0
/* 1E98 */ andi   $t1, $v0, 0x4
/* 1E9C */ addiu  $v1, $zero, 0x1
.L1EA0:
/* 1EA0 */ beqz   $t1, .L1EAC
/* 1EA4 */ ori    $t2, $v1, 0x2
/* 1EA8 */ or     $v1, $t2, $zero
.L1EAC:
/* 1EAC */ andi   $t3, $v1, 0x1
/* 1EB0 */ beql   $t3, $zero, .L1F84
/* 1EB4 */ andi   $t3, $v1, 0x2
/* 1EB8 */ lw     $t6, GOT_data($gp)
/* 1EBC */ sll    $t5, $t0, 2
/* 1EC0 */ lw     $t8, GOT_gDLL_amsfx($gp)
/* 1EC4 */ addiu  $t6, $t6, %lo(data_B0)
/* 1EC8 */ addu   $t7, $t5, $t6
/* 1ECC */ lhu    $a1, 0x0($t7)
/* 1ED0 */ lw     $t8, 0x0($t8)
/* 1ED4 */ sw     $t0, 0x38($sp)
/* 1ED8 */ sw     $v1, 0x3C($sp)
/* 1EDC */ sw     $zero, 0x18($sp)
/* 1EE0 */ sw     $zero, 0x14($sp)
/* 1EE4 */ sw     $zero, 0x10($sp)
/* 1EE8 */ lw     $t9, 0x0($t8)
/* 1EEC */ lw     $a0, 0x40($sp)
/* 1EF0 */ addiu  $a2, $zero, 0x7F
/* 1EF4 */ lw     $t9, 0xC($t9)  # gDLL_amsfx[2]
/* 1EF8 */ or     $a3, $zero, $zero
/* 1EFC */ jalr   $t9
/* 1F00 */ nop
/* 1F04 */ lw     $gp, 0x28($sp)
/* 1F08 */ lw     $v1, 0x3C($sp)
/* 1F0C */ beqz   $v0, .L1F80
/* 1F10 */ lw     $t0, 0x38($sp)
/* 1F14 */ lw     $t9, GOT_mathRnd($gp)
/* 1F18 */ addiu  $a0, $zero, 0x1
/* 1F1C */ addiu  $a1, $zero, 0xFA
/* 1F20 */ sw     $v1, 0x3C($sp)
/* 1F24 */ sw     $v0, 0x34($sp)
/* 1F28 */ jalr   $t9
/* 1F2C */ sw     $t0, 0x38($sp)
/* 1F30 */ lw     $gp, 0x28($sp)
/* 1F34 */ mtc1   $v0, $f4
/* 1F38 */ lw     $a0, 0x34($sp)
/* 1F3C */ lw     $at, GOT_ro($gp)
/* 1F40 */ cvt.s.w $f6, $f4
/* 1F44 */ lw     $t1, GOT_gDLL_amsfx($gp)
/* 1F48 */ lwc1   $f8, %lo(ro_14)($at)
/* 1F4C */ lui    $at, 0x3F60
/* 1F50 */ lw     $t1, 0x0($t1)
/* 1F54 */ mtc1   $at, $f16
/* 1F58 */ mul.s  $f10, $f6, $f8
/* 1F5C */ lw     $t2, 0x0($t1)
/* 1F60 */ lw     $t9, 0x18($t2)  # gDLL_amsfx[5]
/* 1F64 */ add.s  $f18, $f10, $f16
/* 1F68 */ mfc1   $a1, $f18
/* 1F6C */ jalr   $t9
/* 1F70 */ nop
/* 1F74 */ lw     $gp, 0x28($sp)
/* 1F78 */ lw     $v1, 0x3C($sp)
/* 1F7C */ lw     $t0, 0x38($sp)
.L1F80:
/* 1F80 */ andi   $t3, $v1, 0x2
.L1F84:
/* 1F84 */ beql   $t3, $zero, .L2038
/* 1F88 */ lw     $ra, 0x2C($sp)
/* 1F8C */ lw     $t6, GOT_data($gp)
/* 1F90 */ lw     $t8, GOT_gDLL_amsfx($gp)
/* 1F94 */ sll    $t5, $t0, 2
/* 1F98 */ addiu  $t6, $t6, %lo(data_B0)
/* 1F9C */ addu   $t7, $t5, $t6
/* 1FA0 */ lhu    $a1, 0x2($t7)
/* 1FA4 */ lw     $t8, 0x0($t8)
/* 1FA8 */ sw     $zero, 0x18($sp)
/* 1FAC */ sw     $zero, 0x14($sp)
/* 1FB0 */ sw     $zero, 0x10($sp)
/* 1FB4 */ lw     $t1, 0x0($t8)
/* 1FB8 */ lw     $a0, 0x40($sp)
/* 1FBC */ addiu  $a2, $zero, 0x7F
/* 1FC0 */ lw     $t9, 0xC($t1)  # gDLL_amsfx[2]
/* 1FC4 */ or     $a3, $zero, $zero
/* 1FC8 */ jalr   $t9
/* 1FCC */ nop
/* 1FD0 */ beqz   $v0, .L2034
/* 1FD4 */ lw     $gp, 0x28($sp)
/* 1FD8 */ lw     $t9, GOT_mathRnd($gp)
/* 1FDC */ addiu  $a0, $zero, 0x1
/* 1FE0 */ addiu  $a1, $zero, 0xFA
/* 1FE4 */ jalr   $t9
/* 1FE8 */ sw     $v0, 0x34($sp)
/* 1FEC */ lw     $gp, 0x28($sp)
/* 1FF0 */ mtc1   $v0, $f4
/* 1FF4 */ lw     $a0, 0x34($sp)
/* 1FF8 */ lw     $at, GOT_ro($gp)
/* 1FFC */ cvt.s.w $f6, $f4
/* 2000 */ lw     $t2, GOT_gDLL_amsfx($gp)
/* 2004 */ lwc1   $f8, %lo(ro_18)($at)
/* 2008 */ lui    $at, 0x3F60
/* 200C */ lw     $t2, 0x0($t2)
/* 2010 */ mtc1   $at, $f16
/* 2014 */ mul.s  $f10, $f6, $f8
/* 2018 */ lw     $t3, 0x0($t2)
/* 201C */ lw     $t9, 0x18($t3)  # gDLL_amsfx[5]
/* 2020 */ add.s  $f18, $f10, $f16
/* 2024 */ mfc1   $a1, $f18
/* 2028 */ jalr   $t9
/* 202C */ nop
/* 2030 */ lw     $gp, 0x28($sp)
.L2034:
/* 2034 */ lw     $ra, 0x2C($sp)
.L2038:
/* 2038 */ addiu  $sp, $sp, 0x40
/* 203C */ jr     $ra
/* 2040 */ nop

# particles and sounds of a hit; another set, with DLL 0x1002, for a blocked one
glabel ClubSharpClaw_hitEffect
/* 2044 */ lui    $gp, 0x0
/* 2048 */ ori    $gp, $gp, 0x0
/* 204C */ nop
/* 2050 */ addiu  $sp, $sp, -0x78
/* 2054 */ sw     $s4, 0x34($sp)
/* 2058 */ sw     $s2, 0x2C($sp)
/* 205C */ sw     $s1, 0x28($sp)
/* 2060 */ or     $s1, $a1, $zero
/* 2064 */ or     $s2, $a2, $zero
/* 2068 */ or     $s4, $a0, $zero
/* 206C */ sw     $ra, 0x3C($sp)
/* 2070 */ sw     $gp, 0x38($sp)
/* 2074 */ sw     $s3, 0x30($sp)
/* 2078 */ sw     $s0, 0x24($sp)
/* 207C */ lw     $t7, GOT_data($gp)
/* 2080 */ addiu  $t6, $sp, 0x60
/* 2084 */ lw     $t2, GOT_data($gp)
/* 2088 */ addiu  $t7, $t7, %lo(data_1B0)
/* 208C */ lw     $at, 0x0($t7)
/* 2090 */ lw     $t0, 0x4($t7)
/* 2094 */ addiu  $t2, $t2, %lo(data_1C0)
/* 2098 */ sw     $at, 0x0($t6)
/* 209C */ sw     $t0, 0x4($t6)
/* 20A0 */ lw     $t0, 0xC($t7)
/* 20A4 */ lw     $at, 0x8($t7)
/* 20A8 */ lw     $t8, GOT_data($gp)
/* 20AC */ sw     $t0, 0xC($t6)
/* 20B0 */ sw     $at, 0x8($t6)
/* 20B4 */ lw     $t5, 0x4($t2)
/* 20B8 */ lw     $at, 0x0($t2)
/* 20BC */ addiu  $t1, $sp, 0x58
/* 20C0 */ addiu  $t8, $t8, %lo(data_1C8)
/* 20C4 */ sw     $t5, 0x4($t1)
/* 20C8 */ sw     $at, 0x0($t1)
/* 20CC */ lw     $t0, 0x4($t8)
/* 20D0 */ lw     $at, 0x0($t8)
/* 20D4 */ addiu  $t9, $sp, 0x50
/* 20D8 */ sw     $t0, 0x4($t9)
/* 20DC */ sw     $at, 0x0($t9)
/* 20E0 */ lw     $t9, GOT_objGetPlayer($gp)
/* 20E4 */ jalr   $t9
/* 20E8 */ nop
/* 20EC */ lw     $gp, 0x38($sp)
/* 20F0 */ bnez   $s2, .L2384
/* 20F4 */ sw     $v0, 0x48($sp)
/* 20F8 */ lw     $at, GOT_ro($gp)
/* 20FC */ lw     $s3, GOT_gDLL_partfx($gp)
/* 2100 */ addiu  $s0, $sp, 0x4C
/* 2104 */ lwc1   $f4, %lo(ro_1C)($at)
/* 2108 */ lw     $t3, 0x0($s3)
/* 210C */ addiu  $t4, $zero, -0x1
/* 2110 */ sw     $t4, 0x10($sp)
/* 2114 */ sw     $s0, 0x14($sp)
/* 2118 */ swc1   $f4, 0x4C($sp)
/* 211C */ lw     $t1, 0x0($t3)
/* 2120 */ lui    $s2, 0x20
/* 2124 */ ori    $s2, $s2, 0x1
/* 2128 */ lw     $t9, 0x8($t1)  # gDLL_partfx[1]
/* 212C */ or     $a3, $s2, $zero
/* 2130 */ or     $a0, $s4, $zero
/* 2134 */ addiu  $a1, $zero, 0x325
/* 2138 */ jalr   $t9
/* 213C */ or     $a2, $s1, $zero
/* 2140 */ lui    $at, 0x42B8
/* 2144 */ mtc1   $at, $f6
/* 2148 */ lw     $gp, 0x38($sp)
/* 214C */ addiu  $t2, $zero, -0x1
/* 2150 */ swc1   $f6, 0x8($s1)
/* 2154 */ lw     $t5, 0x0($s3)
/* 2158 */ sw     $zero, 0x14($sp)
/* 215C */ sw     $t2, 0x10($sp)
/* 2160 */ lw     $t7, 0x0($t5)
/* 2164 */ or     $a0, $s4, $zero
/* 2168 */ addiu  $a1, $zero, 0x323
/* 216C */ lw     $t9, 0x8($t7)  # gDLL_partfx[1]
/* 2170 */ or     $a2, $s1, $zero
/* 2174 */ or     $a3, $s2, $zero
/* 2178 */ jalr   $t9
/* 217C */ nop
/* 2180 */ lw     $gp, 0x38($sp)
/* 2184 */ addiu  $t6, $zero, -0x1
/* 2188 */ or     $a0, $s4, $zero
/* 218C */ lw     $at, GOT_ro($gp)
/* 2190 */ addiu  $a1, $zero, 0x323
/* 2194 */ or     $a2, $s1, $zero
/* 2198 */ lwc1   $f8, %lo(ro_20)($at)
/* 219C */ lui    $at, 0x4367
/* 21A0 */ mtc1   $at, $f10
/* 21A4 */ swc1   $f8, 0x4C($sp)
/* 21A8 */ or     $a3, $s2, $zero
/* 21AC */ swc1   $f10, 0x8($s1)
/* 21B0 */ lw     $t8, 0x0($s3)
/* 21B4 */ sw     $s0, 0x14($sp)
/* 21B8 */ sw     $t6, 0x10($sp)
/* 21BC */ lw     $t0, 0x0($t8)
/* 21C0 */ lw     $t9, 0x8($t0)  # gDLL_partfx[1]
/* 21C4 */ jalr   $t9
/* 21C8 */ nop
/* 21CC */ lwc1   $f16, 0xC($s1)
/* 21D0 */ lwc1   $f18, 0x18($s4)
/* 21D4 */ lw     $gp, 0x38($sp)
/* 21D8 */ lwc1   $f6, 0x10($s1)
/* 21DC */ sub.s  $f4, $f16, $f18
/* 21E0 */ lwc1   $f16, 0x14($s1)
/* 21E4 */ lui    $at, 0x42F6
/* 21E8 */ or     $s0, $zero, $zero
/* 21EC */ swc1   $f4, 0xC($s1)
/* 21F0 */ lwc1   $f8, 0x1C($s4)
/* 21F4 */ addiu  $s2, $zero, 0xF
/* 21F8 */ sub.s  $f10, $f6, $f8
/* 21FC */ mtc1   $at, $f6
/* 2200 */ swc1   $f10, 0x10($s1)
/* 2204 */ lwc1   $f18, 0x20($s4)
/* 2208 */ swc1   $f6, 0x8($s1)
/* 220C */ sub.s  $f4, $f16, $f18
/* 2210 */ swc1   $f4, 0x14($s1)
.L2214:
/* 2214 */ lw     $t3, 0x0($s3)
/* 2218 */ addiu  $t4, $zero, -0x1
/* 221C */ sw     $t4, 0x10($sp)
/* 2220 */ sw     $zero, 0x14($sp)
/* 2224 */ lw     $t1, 0x0($t3)
/* 2228 */ or     $a0, $s4, $zero
/* 222C */ addiu  $a1, $zero, 0x324
/* 2230 */ lw     $t9, 0x8($t1)  # gDLL_partfx[1]
/* 2234 */ or     $a2, $s1, $zero
/* 2238 */ addiu  $a3, $zero, 0x2
/* 223C */ jalr   $t9
/* 2240 */ nop
/* 2244 */ addiu  $s0, $s0, 0x1
/* 2248 */ bne    $s0, $s2, .L2214
/* 224C */ lw     $gp, 0x38($sp)
/* 2250 */ lw     $t2, 0x48($sp)
/* 2254 */ lh     $t5, 0x46($t2)
/* 2258 */ beqz   $t5, .L22C4
/* 225C */ nop
/* 2260 */ lw     $t9, GOT_mathRnd($gp)
/* 2264 */ or     $a0, $zero, $zero
/* 2268 */ addiu  $a1, $zero, 0x2
/* 226C */ jalr   $t9
/* 2270 */ nop
/* 2274 */ lw     $gp, 0x38($sp)
/* 2278 */ sll    $t7, $v0, 2
/* 227C */ or     $a0, $s4, $zero
/* 2280 */ lw     $t6, GOT_data($gp)
/* 2284 */ lw     $s2, GOT_gDLL_amsfx($gp)
/* 2288 */ addiu  $a2, $zero, 0x7F
/* 228C */ addiu  $t6, $t6, %lo(data_10C)
/* 2290 */ addu   $t8, $t7, $t6
/* 2294 */ lhu    $a1, 0x2($t8)
/* 2298 */ lw     $t0, 0x0($s2)
/* 229C */ sw     $zero, 0x18($sp)
/* 22A0 */ sw     $zero, 0x14($sp)
/* 22A4 */ sw     $zero, 0x10($sp)
/* 22A8 */ lw     $t4, 0x0($t0)
/* 22AC */ or     $a3, $zero, $zero
/* 22B0 */ lw     $t9, 0xC($t4)  # gDLL_amsfx[2]
/* 22B4 */ jalr   $t9
/* 22B8 */ nop
/* 22BC */ b      .L2324
/* 22C0 */ lw     $gp, 0x38($sp)
.L22C4:
/* 22C4 */ lw     $t9, GOT_mathRnd($gp)
/* 22C8 */ or     $a0, $zero, $zero
/* 22CC */ addiu  $a1, $zero, 0x2
/* 22D0 */ jalr   $t9
/* 22D4 */ nop
/* 22D8 */ lw     $gp, 0x38($sp)
/* 22DC */ sll    $t3, $v0, 2
/* 22E0 */ or     $a0, $s4, $zero
/* 22E4 */ lw     $t1, GOT_data($gp)
/* 22E8 */ lw     $s2, GOT_gDLL_amsfx($gp)
/* 22EC */ addiu  $a2, $zero, 0x7F
/* 22F0 */ addiu  $t1, $t1, %lo(data_120)
/* 22F4 */ addu   $t2, $t3, $t1
/* 22F8 */ lhu    $a1, 0x2($t2)
/* 22FC */ lw     $t5, 0x0($s2)
/* 2300 */ sw     $zero, 0x18($sp)
/* 2304 */ sw     $zero, 0x14($sp)
/* 2308 */ sw     $zero, 0x10($sp)
/* 230C */ lw     $t7, 0x0($t5)
/* 2310 */ or     $a3, $zero, $zero
/* 2314 */ lw     $t9, 0xC($t7)  # gDLL_amsfx[2]
/* 2318 */ jalr   $t9
/* 231C */ nop
/* 2320 */ lw     $gp, 0x38($sp)
.L2324:
/* 2324 */ lw     $t9, GOT_mathRnd($gp)
/* 2328 */ or     $a0, $zero, $zero
/* 232C */ addiu  $a1, $zero, 0x4
/* 2330 */ jalr   $t9
/* 2334 */ nop
/* 2338 */ lw     $gp, 0x38($sp)
/* 233C */ sll    $t6, $v0, 2
/* 2340 */ lw     $t4, 0x0($s2)
/* 2344 */ lw     $t8, GOT_data($gp)
/* 2348 */ or     $a0, $s4, $zero
/* 234C */ addiu  $a2, $zero, 0x7F
/* 2350 */ addiu  $t8, $t8, %lo(data_D0)
/* 2354 */ addu   $t0, $t6, $t8
/* 2358 */ lhu    $a1, 0x2($t0)
/* 235C */ sw     $zero, 0x18($sp)
/* 2360 */ sw     $zero, 0x14($sp)
/* 2364 */ sw     $zero, 0x10($sp)
/* 2368 */ lw     $t3, 0x0($t4)
/* 236C */ or     $a3, $zero, $zero
/* 2370 */ lw     $t9, 0xC($t3)  # gDLL_amsfx[2]
/* 2374 */ jalr   $t9
/* 2378 */ nop
/* 237C */ b      .L2514
/* 2380 */ lw     $gp, 0x38($sp)
.L2384:
/* 2384 */ lw     $s3, GOT_gDLL_partfx($gp)
/* 2388 */ addiu  $t1, $zero, -0x1
/* 238C */ sw     $t1, 0x10($sp)
/* 2390 */ lw     $t2, 0x0($s3)
/* 2394 */ sw     $zero, 0x14($sp)
/* 2398 */ lui    $s2, 0x20
/* 239C */ lw     $t5, 0x0($t2)
/* 23A0 */ ori    $a3, $s2, 0x1
/* 23A4 */ or     $a0, $s4, $zero
/* 23A8 */ lw     $t9, 0x8($t5)  # gDLL_partfx[1]
/* 23AC */ addiu  $a1, $zero, 0x328
/* 23B0 */ or     $a2, $s1, $zero
/* 23B4 */ jalr   $t9
/* 23B8 */ nop
/* 23BC */ lwc1   $f8, 0xC($s1)
/* 23C0 */ lwc1   $f10, 0x18($s4)
/* 23C4 */ lw     $gp, 0x38($sp)
/* 23C8 */ lwc1   $f18, 0x10($s1)
/* 23CC */ sub.s  $f16, $f8, $f10
/* 23D0 */ lwc1   $f8, 0x14($s1)
/* 23D4 */ addiu  $a0, $zero, 0x3
/* 23D8 */ addiu  $a1, $zero, 0x4
/* 23DC */ swc1   $f16, 0xC($s1)
/* 23E0 */ lwc1   $f4, 0x1C($s4)
/* 23E4 */ sub.s  $f6, $f18, $f4
/* 23E8 */ swc1   $f6, 0x10($s1)
/* 23EC */ lwc1   $f10, 0x20($s4)
/* 23F0 */ sub.s  $f16, $f8, $f10
/* 23F4 */ swc1   $f16, 0x14($s1)
/* 23F8 */ lw     $t9, GOT_mathRnd($gp)
/* 23FC */ jalr   $t9
/* 2400 */ nop
/* 2404 */ lw     $gp, 0x38($sp)
/* 2408 */ sll    $t7, $v0, 2
/* 240C */ or     $a0, $s4, $zero
/* 2410 */ lw     $t6, GOT_data($gp)
/* 2414 */ lw     $s2, GOT_gDLL_amsfx($gp)
/* 2418 */ addiu  $a2, $zero, 0x7F
/* 241C */ addiu  $t6, $t6, %lo(data_10C)
/* 2420 */ addu   $t8, $t7, $t6
/* 2424 */ lhu    $a1, 0x2($t8)
/* 2428 */ lw     $t0, 0x0($s2)
/* 242C */ sw     $zero, 0x18($sp)
/* 2430 */ sw     $zero, 0x14($sp)
/* 2434 */ sw     $zero, 0x10($sp)
/* 2438 */ lw     $t4, 0x0($t0)
/* 243C */ or     $a3, $zero, $zero
/* 2440 */ lw     $t9, 0xC($t4)  # gDLL_amsfx[2]
/* 2444 */ jalr   $t9
/* 2448 */ nop
/* 244C */ lw     $gp, 0x38($sp)
/* 2450 */ addiu  $a0, $zero, 0x1002
/* 2454 */ addiu  $a1, $zero, 0x1
/* 2458 */ lw     $t9, GOT_dllLoad($gp)
/* 245C */ jalr   $t9
/* 2460 */ nop
/* 2464 */ lw     $gp, 0x38($sp)
/* 2468 */ or     $s0, $v0, $zero
/* 246C */ or     $a0, $zero, $zero
/* 2470 */ lw     $t9, GOT_mathRnd($gp)
/* 2474 */ addiu  $a1, $zero, 0x9B
/* 2478 */ jalr   $t9
/* 247C */ nop
/* 2480 */ lw     $gp, 0x38($sp)
/* 2484 */ lw     $t3, 0x64($sp)
/* 2488 */ or     $a0, $zero, $zero
/* 248C */ lw     $t9, GOT_mathRnd($gp)
/* 2490 */ addu   $t1, $t3, $v0
/* 2494 */ sw     $t1, 0x64($sp)
/* 2498 */ jalr   $t9
/* 249C */ addiu  $a1, $zero, 0x9B
/* 24A0 */ lw     $t2, 0x68($sp)
/* 24A4 */ lw     $gp, 0x38($sp)
/* 24A8 */ lui    $at, 0x3F80
/* 24AC */ addu   $t5, $t2, $v0
/* 24B0 */ sw     $t5, 0x68($sp)
/* 24B4 */ mtc1   $at, $f18
/* 24B8 */ sh     $zero, 0x0($s1)
/* 24BC */ sh     $zero, 0x2($s1)
/* 24C0 */ sh     $zero, 0x4($s1)
/* 24C4 */ swc1   $f18, 0x8($s1)
/* 24C8 */ addiu  $t7, $zero, -0x1
/* 24CC */ addiu  $t6, $sp, 0x60
/* 24D0 */ sw     $t6, 0x14($sp)
/* 24D4 */ sw     $t7, 0x10($sp)
/* 24D8 */ lw     $t8, 0x0($s0)
/* 24DC */ or     $a0, $s4, $zero
/* 24E0 */ or     $a1, $zero, $zero
/* 24E4 */ lw     $t9, 0x4($t8)
/* 24E8 */ or     $a2, $s1, $zero
/* 24EC */ addiu  $a3, $zero, 0x1
/* 24F0 */ jalr   $t9
/* 24F4 */ nop
/* 24F8 */ beqz   $s0, .L2514
/* 24FC */ lw     $gp, 0x38($sp)
/* 2500 */ lw     $t9, GOT_dllFree($gp)
/* 2504 */ or     $a0, $s0, $zero
/* 2508 */ jalr   $t9
/* 250C */ nop
/* 2510 */ lw     $gp, 0x38($sp)
.L2514:
/* 2514 */ lw     $ra, 0x3C($sp)
/* 2518 */ lw     $s0, 0x24($sp)
/* 251C */ lw     $s1, 0x28($sp)
/* 2520 */ lw     $s2, 0x2C($sp)
/* 2524 */ lw     $s3, 0x30($sp)
/* 2528 */ lw     $s4, 0x34($sp)
/* 252C */ jr     $ra
/* 2530 */ addiu  $sp, $sp, 0x78

# sends an order to all other objects of 8 kinds that are in the fight state 12
glabel ClubSharpClaw_orderOthers
/* 2534 */ lui    $gp, 0x0
/* 2538 */ ori    $gp, $gp, 0x0
/* 253C */ nop
/* 2540 */ addiu  $sp, $sp, -0x50
/* 2544 */ sw     $s5, 0x2C($sp)
/* 2548 */ sw     $s2, 0x20($sp)
/* 254C */ andi   $s2, $a0, 0xFF
/* 2550 */ or     $s5, $a1, $zero
/* 2554 */ sw     $ra, 0x34($sp)
/* 2558 */ sw     $gp, 0x30($sp)
/* 255C */ sw     $s4, 0x28($sp)
/* 2560 */ sw     $s3, 0x24($sp)
/* 2564 */ sw     $s1, 0x1C($sp)
/* 2568 */ sw     $s0, 0x18($sp)
/* 256C */ sw     $a0, 0x50($sp)
/* 2570 */ lw     $t9, GOT_objGetList($gp)
/* 2574 */ addiu  $a0, $sp, 0x4C
/* 2578 */ addiu  $a1, $sp, 0x48
/* 257C */ jalr   $t9
/* 2580 */ nop
/* 2584 */ lw     $t6, 0x4C($sp)
/* 2588 */ lw     $t7, 0x48($sp)
/* 258C */ lw     $gp, 0x30($sp)
/* 2590 */ or     $s1, $v0, $zero
/* 2594 */ slt    $at, $t6, $t7
/* 2598 */ beql   $at, $zero, .L265C
/* 259C */ lw     $ra, 0x34($sp)
/* 25A0 */ lw     $s4, GOT_data($gp)
/* 25A4 */ addiu  $s3, $zero, 0xC
/* 25A8 */ addiu  $s4, $s4, %lo(data_18C)
.L25AC:
/* 25AC */ lw     $t8, 0x4C($sp)
/* 25B0 */ sll    $t9, $t8, 2
/* 25B4 */ addu   $t0, $s1, $t9
/* 25B8 */ lw     $t1, 0x0($t0)
/* 25BC */ beql   $s5, $t1, .L2644
/* 25C0 */ lw     $t5, 0x4C($sp)
/* 25C4 */ lw     $s0, GOT_data($gp)
/* 25C8 */ addiu  $s0, $s0, %lo(data_16C)
/* 25CC */ lw     $t2, 0x4C($sp)
.L25D0:
/* 25D0 */ lw     $t6, 0x0($s0)
/* 25D4 */ sll    $t3, $t2, 2
/* 25D8 */ addu   $t4, $s1, $t3
/* 25DC */ lw     $a0, 0x0($t4)
/* 25E0 */ lh     $t5, 0x46($a0)
/* 25E4 */ bnel   $t5, $t6, .L2638
/* 25E8 */ addiu  $s0, $s0, 0x4
/* 25EC */ lw     $t7, 0x68($a0)
/* 25F0 */ lw     $t8, 0x0($t7)
/* 25F4 */ lw     $t9, 0x20($t8)
/* 25F8 */ jalr   $t9
/* 25FC */ nop
/* 2600 */ bne    $v0, $s3, .L2634
/* 2604 */ lw     $gp, 0x30($sp)
/* 2608 */ lw     $t0, 0x4C($sp)
/* 260C */ andi   $a1, $s2, 0xFF
/* 2610 */ sll    $t1, $t0, 2
/* 2614 */ addu   $t2, $s1, $t1
/* 2618 */ lw     $a0, 0x0($t2)
/* 261C */ lw     $t3, 0x68($a0)
/* 2620 */ lw     $t4, 0x0($t3)
/* 2624 */ lw     $t9, 0x24($t4)
/* 2628 */ jalr   $t9
/* 262C */ nop
/* 2630 */ lw     $gp, 0x30($sp)
.L2634:
/* 2634 */ addiu  $s0, $s0, 0x4
.L2638:
/* 2638 */ bnel   $s0, $s4, .L25D0
/* 263C */ lw     $t2, 0x4C($sp)
/* 2640 */ lw     $t5, 0x4C($sp)
.L2644:
/* 2644 */ lw     $t7, 0x48($sp)
/* 2648 */ addiu  $t6, $t5, 0x1
/* 264C */ slt    $at, $t6, $t7
/* 2650 */ bnez   $at, .L25AC
/* 2654 */ sw     $t6, 0x4C($sp)
/* 2658 */ lw     $ra, 0x34($sp)
.L265C:
/* 265C */ lw     $s0, 0x18($sp)
/* 2660 */ lw     $s1, 0x1C($sp)
/* 2664 */ lw     $s2, 0x20($sp)
/* 2668 */ lw     $s3, 0x24($sp)
/* 266C */ lw     $s4, 0x28($sp)
/* 2670 */ lw     $s5, 0x2C($sp)
/* 2674 */ jr     $ra
/* 2678 */ addiu  $sp, $sp, 0x50

# sends an order to the first other one in fight state 12; returns 1 if there was one
glabel ClubSharpClaw_orderOne
/* 267C */ lui    $gp, 0x0
/* 2680 */ ori    $gp, $gp, 0x0
/* 2684 */ nop
/* 2688 */ addiu  $sp, $sp, -0x48
/* 268C */ sw     $s4, 0x24($sp)
/* 2690 */ or     $s4, $a1, $zero
/* 2694 */ sw     $ra, 0x2C($sp)
/* 2698 */ sw     $gp, 0x28($sp)
/* 269C */ sw     $s3, 0x20($sp)
/* 26A0 */ sw     $s2, 0x1C($sp)
/* 26A4 */ sw     $s1, 0x18($sp)
/* 26A8 */ sw     $s0, 0x14($sp)
/* 26AC */ sw     $a0, 0x48($sp)
/* 26B0 */ lw     $t9, GOT_objGetList($gp)
/* 26B4 */ addiu  $a0, $sp, 0x44
/* 26B8 */ addiu  $a1, $sp, 0x40
/* 26BC */ jalr   $t9
/* 26C0 */ nop
/* 26C4 */ lw     $t6, 0x44($sp)
/* 26C8 */ lw     $t7, 0x40($sp)
/* 26CC */ lw     $gp, 0x28($sp)
/* 26D0 */ or     $s3, $v0, $zero
/* 26D4 */ slt    $at, $t6, $t7
/* 26D8 */ beql   $at, $zero, .L27A4
/* 26DC */ or     $v0, $zero, $zero
/* 26E0 */ lw     $s2, GOT_data($gp)
/* 26E4 */ addiu  $s1, $zero, 0xC
/* 26E8 */ addiu  $s2, $s2, %lo(data_18C)
.L26EC:
/* 26EC */ lw     $t8, 0x44($sp)
/* 26F0 */ sll    $t9, $t8, 2
/* 26F4 */ addu   $t0, $s3, $t9
/* 26F8 */ lw     $t1, 0x0($t0)
/* 26FC */ beql   $s4, $t1, .L278C
/* 2700 */ lw     $t5, 0x44($sp)
/* 2704 */ lw     $s0, GOT_data($gp)
/* 2708 */ addiu  $s0, $s0, %lo(data_16C)
/* 270C */ lw     $t2, 0x44($sp)
.L2710:
/* 2710 */ lw     $t6, 0x0($s0)
/* 2714 */ sll    $t3, $t2, 2
/* 2718 */ addu   $t4, $s3, $t3
/* 271C */ lw     $a0, 0x0($t4)
/* 2720 */ lh     $t5, 0x46($a0)
/* 2724 */ bnel   $t5, $t6, .L2780
/* 2728 */ addiu  $s0, $s0, 0x4
/* 272C */ lw     $t7, 0x68($a0)
/* 2730 */ lw     $t8, 0x0($t7)
/* 2734 */ lw     $t9, 0x20($t8)
/* 2738 */ jalr   $t9
/* 273C */ nop
/* 2740 */ bne    $v0, $s1, .L277C
/* 2744 */ lw     $gp, 0x28($sp)
/* 2748 */ lw     $t0, 0x44($sp)
/* 274C */ lbu    $a1, 0x4B($sp)
/* 2750 */ sll    $t1, $t0, 2
/* 2754 */ addu   $t2, $s3, $t1
/* 2758 */ lw     $a0, 0x0($t2)
/* 275C */ lw     $t3, 0x68($a0)
/* 2760 */ lw     $t4, 0x0($t3)
/* 2764 */ lw     $t9, 0x24($t4)
/* 2768 */ jalr   $t9
/* 276C */ nop
/* 2770 */ lw     $gp, 0x28($sp)
/* 2774 */ b      .L27A4
/* 2778 */ addiu  $v0, $zero, 0x1
.L277C:
/* 277C */ addiu  $s0, $s0, 0x4
.L2780:
/* 2780 */ bnel   $s0, $s2, .L2710
/* 2784 */ lw     $t2, 0x44($sp)
/* 2788 */ lw     $t5, 0x44($sp)
.L278C:
/* 278C */ lw     $t7, 0x40($sp)
/* 2790 */ addiu  $t6, $t5, 0x1
/* 2794 */ slt    $at, $t6, $t7
/* 2798 */ bnez   $at, .L26EC
/* 279C */ sw     $t6, 0x44($sp)
/* 27A0 */ or     $v0, $zero, $zero
.L27A4:
/* 27A4 */ lw     $ra, 0x2C($sp)
/* 27A8 */ lw     $s0, 0x14($sp)
/* 27AC */ lw     $s1, 0x18($sp)
/* 27B0 */ lw     $s2, 0x1C($sp)
/* 27B4 */ lw     $s3, 0x20($sp)
/* 27B8 */ lw     $s4, 0x24($sp)
/* 27BC */ jr     $ra
/* 27C0 */ addiu  $sp, $sp, 0x48

# move state 0: stands, sometimes one of four other idle animations; ends when the stick is pushed
glabel ClubSharpClaw_moveStateIdle
/* 27C4 */ lui    $gp, 0x0
/* 27C8 */ ori    $gp, $gp, 0x0
/* 27CC */ nop
/* 27D0 */ addiu  $sp, $sp, -0x28
/* 27D4 */ sw     $s1, 0x1C($sp)
/* 27D8 */ sw     $s0, 0x18($sp)
/* 27DC */ or     $s0, $a1, $zero
/* 27E0 */ or     $s1, $a0, $zero
/* 27E4 */ sw     $ra, 0x24($sp)
/* 27E8 */ sw     $gp, 0x20($sp)
/* 27EC */ sw     $a2, 0x30($sp)
/* 27F0 */ lb     $t6, 0x272($s0)
/* 27F4 */ addiu  $t8, $zero, 0x1
/* 27F8 */ bnel   $t6, $zero, .L2810
/* 27FC */ sb     $t8, 0x272($s0)
/* 2800 */ lb     $t7, 0x33A($s0)
/* 2804 */ beqz   $t7, .L28F8
/* 2808 */ nop
/* 280C */ sb     $t8, 0x272($s0)
.L2810:
/* 2810 */ lw     $t9, GOT_mathRnd($gp)
/* 2814 */ or     $a0, $zero, $zero
/* 2818 */ addiu  $a1, $zero, 0x2
/* 281C */ jalr   $t9
/* 2820 */ nop
/* 2824 */ bnez   $v0, .L2888
/* 2828 */ lw     $gp, 0x20($sp)
/* 282C */ lw     $t9, GOT_mathRnd($gp)
/* 2830 */ or     $a0, $zero, $zero
/* 2834 */ addiu  $a1, $zero, 0x3
/* 2838 */ jalr   $t9
/* 283C */ nop
/* 2840 */ lw     $gp, 0x20($sp)
/* 2844 */ lb     $t2, 0x272($s0)
/* 2848 */ sll    $t9, $v0, 1
/* 284C */ lw     $t0, GOT_data($gp)
/* 2850 */ addiu  $t0, $t0, %lo(data_144)
/* 2854 */ addu   $t1, $t9, $t0
/* 2858 */ beqz   $t2, .L287C
/* 285C */ lh     $a1, 0x0($t1)
/* 2860 */ lw     $t9, GOT_objSetAnim($gp)
/* 2864 */ or     $a0, $s1, $zero
/* 2868 */ addiu  $a2, $zero, 0x0
/* 286C */ jalr   $t9
/* 2870 */ or     $a3, $zero, $zero
/* 2874 */ lw     $gp, 0x20($sp)
/* 2878 */ sb     $zero, 0x33A($s0)
.L287C:
/* 287C */ mtc1   $zero, $f2
/* 2880 */ b      .L28C0
/* 2884 */ sb     $zero, 0x33A($s0)
.L2888:
/* 2888 */ lb     $t3, 0x272($s0)
/* 288C */ or     $a0, $s1, $zero
/* 2890 */ beql   $t3, $zero, .L28BC
/* 2894 */ mtc1   $zero, $f2
/* 2898 */ mtc1   $zero, $f2
/* 289C */ lw     $t9, GOT_objSetAnim($gp)
/* 28A0 */ addiu  $a1, $zero, 0x16
/* 28A4 */ mfc1   $a2, $f2
/* 28A8 */ jalr   $t9
/* 28AC */ or     $a3, $zero, $zero
/* 28B0 */ lw     $gp, 0x20($sp)
/* 28B4 */ sb     $zero, 0x33A($s0)
/* 28B8 */ mtc1   $zero, $f2
.L28BC:
/* 28BC */ sb     $zero, 0x33A($s0)
.L28C0:
/* 28C0 */ lui    $at, 0x4100
/* 28C4 */ mtc1   $at, $f4
/* 28C8 */ lw     $at, GOT_ro($gp)
/* 28CC */ sb     $zero, 0x272($s0)
/* 28D0 */ sb     $zero, 0x273($s0)
/* 28D4 */ swc1   $f2, 0x28C($s0)
/* 28D8 */ swc1   $f2, 0x278($s0)
/* 28DC */ swc1   $f2, 0x27C($s0)
/* 28E0 */ swc1   $f4, 0x2B0($s0)
/* 28E4 */ lwc1   $f6, %lo(ro_24)($at)
/* 28E8 */ swc1   $f6, 0x298($s0)
/* 28EC */ swc1   $f2, 0x24($s1)
/* 28F0 */ swc1   $f2, 0x28($s1)
/* 28F4 */ swc1   $f2, 0x2C($s1)
.L28F8:
/* 28F8 */ lw     $at, GOT_ro($gp)
/* 28FC */ lwc1   $f0, 0x290($s0)
/* 2900 */ mtc1   $zero, $f2
/* 2904 */ lwc1   $f8, %lo(ro_28)($at)
/* 2908 */ c.lt.s $f0, $f8
/* 290C */ nop
/* 2910 */ bc1f   .L2928
/* 2914 */ nop
/* 2918 */ swc1   $f2, 0x290($s0)
/* 291C */ sh     $zero, 0x328($s0)
/* 2920 */ sh     $zero, 0x32A($s0)
/* 2924 */ lwc1   $f0, 0x290($s0)
.L2928:
/* 2928 */ lw     $at, GOT_ro($gp)
/* 292C */ lwc1   $f10, %lo(ro_2C)($at)
/* 2930 */ c.le.s $f10, $f0
/* 2934 */ nop
/* 2938 */ bc1f   .L2948
/* 293C */ nop
/* 2940 */ b      .L2978
/* 2944 */ addiu  $v0, $zero, -0x1
.L2948:
/* 2948 */ lw     $t4, GOT_gDLL_objfsa($gp)
/* 294C */ or     $a0, $s1, $zero
/* 2950 */ or     $a1, $s0, $zero
/* 2954 */ lw     $t4, 0x0($t4)
/* 2958 */ lw     $a2, 0x30($sp)
/* 295C */ or     $a3, $zero, $zero
/* 2960 */ lw     $t5, 0x0($t4)
/* 2964 */ lw     $t9, 0x20($t5)  # gDLL_objfsa[7]
/* 2968 */ jalr   $t9
/* 296C */ nop
/* 2970 */ lw     $gp, 0x20($sp)
/* 2974 */ or     $v0, $zero, $zero
.L2978:
/* 2978 */ lw     $ra, 0x24($sp)
/* 297C */ lw     $s0, 0x18($sp)
/* 2980 */ lw     $s1, 0x1C($sp)
/* 2984 */ jr     $ra
/* 2988 */ addiu  $sp, $sp, 0x28

# move state 1: turns and walks by the stick, three animations by speed, other set on patrol
glabel ClubSharpClaw_moveStateWalk
/* 298C */ lui    $gp, 0x0
/* 2990 */ ori    $gp, $gp, 0x0
/* 2994 */ nop
/* 2998 */ addiu  $sp, $sp, -0x40
/* 299C */ sw     $s0, 0x1C($sp)
/* 29A0 */ or     $s0, $a1, $zero
/* 29A4 */ sw     $ra, 0x24($sp)
/* 29A8 */ sw     $gp, 0x20($sp)
/* 29AC */ sw     $a2, 0x48($sp)
/* 29B0 */ lw     $at, GOT_ro($gp)
/* 29B4 */ lh     $t6, 0x268($s0)
/* 29B8 */ lw     $a2, 0xB8($a0)
/* 29BC */ lwc1   $f4, %lo(ro_30)($at)
/* 29C0 */ addiu  $at, $zero, 0x2
/* 29C4 */ bne    $t6, $at, .L29D8
/* 29C8 */ swc1   $f4, 0x298($s0)
/* 29CC */ lw     $t0, GOT_data($gp)
/* 29D0 */ b      .L29E0
/* 29D4 */ addiu  $t0, $t0, %lo(data_134)
.L29D8:
/* 29D8 */ lw     $t0, GOT_data($gp)
/* 29DC */ addiu  $t0, $t0, %lo(data_13C)
.L29E0:
/* 29E0 */ lw     $at, GOT_ro($gp)
/* 29E4 */ lwc1   $f6, 0x290($s0)
/* 29E8 */ lwc1   $f0, %lo(ro_34)($at)
/* 29EC */ lui    $at, 0x4140
/* 29F0 */ c.lt.s $f6, $f0
/* 29F4 */ nop
/* 29F8 */ bc1f   .L2A04
/* 29FC */ nop
/* 2A00 */ swc1   $f0, 0x290($s0)
.L2A04:
/* 2A04 */ lw     $t7, GOT_gDLL_baddiecontrol($gp)
/* 2A08 */ mtc1   $at, $f8
/* 2A0C */ sw     $a0, 0x40($sp)
/* 2A10 */ lw     $t7, 0x0($t7)
/* 2A14 */ sw     $t0, 0x28($sp)
/* 2A18 */ swc1   $f8, 0x10($sp)
/* 2A1C */ lw     $t8, 0x0($t7)
/* 2A20 */ or     $a1, $s0, $zero
/* 2A24 */ lui    $a3, 0x3F80
/* 2A28 */ lw     $t9, 0x10($t8)  # gDLL_baddiecontrol[3]
/* 2A2C */ jalr   $t9
/* 2A30 */ nop
/* 2A34 */ lw     $t0, 0x28($sp)
/* 2A38 */ lw     $t1, 0x40($sp)
/* 2A3C */ lw     $gp, 0x20($sp)
/* 2A40 */ lh     $t2, 0x0($t0)
/* 2A44 */ lh     $a0, 0xA0($t1)
/* 2A48 */ or     $a2, $zero, $zero
/* 2A4C */ or     $v1, $zero, $zero
/* 2A50 */ beq    $a0, $t2, .L2A80
/* 2A54 */ lwc1   $f2, 0x98($t1)
/* 2A58 */ sll    $t3, $zero, 1
/* 2A5C */ addu   $v0, $t0, $t3
/* 2A60 */ addiu  $a1, $zero, 0x3
/* 2A64 */ lh     $t4, 0x2($v0)
.L2A68:
/* 2A68 */ addiu  $v1, $v1, 0x1
/* 2A6C */ addiu  $v0, $v0, 0x2
/* 2A70 */ beql   $a0, $t4, .L2A84
/* 2A74 */ slti   $at, $v1, 0x3
/* 2A78 */ bnel   $v1, $a1, .L2A68
/* 2A7C */ lh     $t4, 0x2($v0)
.L2A80:
/* 2A80 */ slti   $at, $v1, 0x3
.L2A84:
/* 2A84 */ bnez   $at, .L2A90
/* 2A88 */ nop
/* 2A8C */ or     $v1, $zero, $zero
.L2A90:
/* 2A90 */ lw     $t7, GOT_data($gp)
/* 2A94 */ sll    $t6, $v1, 3
/* 2A98 */ lwc1   $f0, 0x28C($s0)
/* 2A9C */ addiu  $t7, $t7, %lo(data_14C)
/* 2AA0 */ addu   $v0, $t6, $t7
/* 2AA4 */ lwc1   $f10, 0x0($v0)
/* 2AA8 */ addiu  $at, $zero, 0x1
/* 2AAC */ c.lt.s $f0, $f10
/* 2AB0 */ nop
/* 2AB4 */ bc1fl  .L2AD8
/* 2AB8 */ lwc1   $f16, 0x4($v0)
/* 2ABC */ bne    $v1, $at, .L2ACC
/* 2AC0 */ addiu  $a2, $zero, 0x1
/* 2AC4 */ b      .L2B40
/* 2AC8 */ addiu  $v0, $zero, 0x1
.L2ACC:
/* 2ACC */ b      .L2AFC
/* 2AD0 */ addiu  $v1, $v1, -0x1
/* 2AD4 */ lwc1   $f16, 0x4($v0)
.L2AD8:
/* 2AD8 */ c.le.s $f16, $f0
/* 2ADC */ nop
/* 2AE0 */ bc1f   .L2AFC
/* 2AE4 */ nop
/* 2AE8 */ bnez   $v1, .L2AF8
/* 2AEC */ addiu  $a2, $zero, 0x1
/* 2AF0 */ mtc1   $zero, $f2
/* 2AF4 */ nop
.L2AF8:
/* 2AF8 */ addiu  $v1, $v1, 0x1
.L2AFC:
/* 2AFC */ beqz   $a2, .L2B24
/* 2B00 */ sll    $t8, $v1, 1
/* 2B04 */ addu   $t9, $t0, $t8
/* 2B08 */ lh     $a1, 0x0($t9)
/* 2B0C */ lw     $t9, GOT_objSetAnim($gp)
/* 2B10 */ mfc1   $a2, $f2
/* 2B14 */ lw     $a0, 0x40($sp)
/* 2B18 */ jalr   $t9
/* 2B1C */ or     $a3, $zero, $zero
/* 2B20 */ lw     $gp, 0x20($sp)
.L2B24:
/* 2B24 */ lw     $t9, GOT_objCalcAnimSpeed($gp)
/* 2B28 */ lw     $a0, 0x40($sp)
/* 2B2C */ lw     $a1, 0x278($s0)
/* 2B30 */ jalr   $t9
/* 2B34 */ addiu  $a2, $s0, 0x298
/* 2B38 */ lw     $gp, 0x20($sp)
/* 2B3C */ or     $v0, $zero, $zero
.L2B40:
/* 2B40 */ lw     $ra, 0x24($sp)
/* 2B44 */ lw     $s0, 0x1C($sp)
/* 2B48 */ addiu  $sp, $sp, 0x40
/* 2B4C */ jr     $ra
/* 2B50 */ nop

# move state 2: stands facing the enemy, backs off within 80; 1 of 5 times there gives the wait order and attacks
glabel ClubSharpClaw_moveStateWaitTurn
/* 2B54 */ lui    $gp, 0x0
/* 2B58 */ ori    $gp, $gp, 0x0
/* 2B5C */ nop
/* 2B60 */ addiu  $sp, $sp, -0x30
/* 2B64 */ sw     $s1, 0x1C($sp)
/* 2B68 */ sw     $s0, 0x18($sp)
/* 2B6C */ or     $s0, $a1, $zero
/* 2B70 */ or     $s1, $a0, $zero
/* 2B74 */ sw     $ra, 0x24($sp)
/* 2B78 */ sw     $gp, 0x20($sp)
/* 2B7C */ sw     $a2, 0x38($sp)
/* 2B80 */ lw     $t6, 0xB8($s1)
/* 2B84 */ lui    $at, 0x42A0
/* 2B88 */ sw     $t6, 0x2C($sp)
/* 2B8C */ lb     $v0, 0x272($s0)
/* 2B90 */ bnel   $v0, $zero, .L2BA8
/* 2B94 */ lwc1   $f0, 0x2B8($s0)
/* 2B98 */ lb     $t7, 0x33A($s0)
/* 2B9C */ beqz   $t7, .L2CE4
/* 2BA0 */ nop
/* 2BA4 */ lwc1   $f0, 0x2B8($s0)
.L2BA8:
/* 2BA8 */ mtc1   $at, $f4
/* 2BAC */ lui    $at, 0x42DC
/* 2BB0 */ c.lt.s $f0, $f4
/* 2BB4 */ nop
/* 2BB8 */ bc1fl  .L2C40
/* 2BBC */ mtc1   $at, $f6
/* 2BC0 */ lw     $t9, GOT_mathRnd($gp)
/* 2BC4 */ or     $a0, $zero, $zero
/* 2BC8 */ addiu  $a1, $zero, 0x4
/* 2BCC */ jalr   $t9
/* 2BD0 */ nop
/* 2BD4 */ bnez   $v0, .L2C08
/* 2BD8 */ lw     $gp, 0x20($sp)
/* 2BDC */ lw     $t9, GOT_text($gp)
/* 2BE0 */ addiu  $a0, $zero, 0x1
/* 2BE4 */ or     $a1, $s1, $zero
/* 2BE8 */ addiu  $t9, $t9, %lo(ClubSharpClaw_orderOthers)
/* 2BEC */ jalr   $t9
/* 2BF0 */ nop
/* 2BF4 */ lw     $t8, 0x2C($sp)
/* 2BF8 */ lw     $gp, 0x20($sp)
/* 2BFC */ addiu  $t9, $zero, 0x2
/* 2C00 */ lw     $v0, 0x3F4($t8)
/* 2C04 */ sb     $t9, 0xA($v0)
.L2C08:
/* 2C08 */ lb     $t0, 0x272($s0)
/* 2C0C */ or     $a0, $s1, $zero
/* 2C10 */ beqz   $t0, .L2C34
/* 2C14 */ nop
/* 2C18 */ lw     $t9, GOT_objSetAnim($gp)
/* 2C1C */ addiu  $a1, $zero, 0x103
/* 2C20 */ addiu  $a2, $zero, 0x0
/* 2C24 */ jalr   $t9
/* 2C28 */ or     $a3, $zero, $zero
/* 2C2C */ lw     $gp, 0x20($sp)
/* 2C30 */ sb     $zero, 0x33A($s0)
.L2C34:
/* 2C34 */ b      .L2CA8
/* 2C38 */ sb     $zero, 0x33A($s0)
/* 2C3C */ mtc1   $at, $f6
.L2C40:
/* 2C40 */ nop
/* 2C44 */ c.lt.s $f6, $f0
/* 2C48 */ nop
/* 2C4C */ bc1f   .L2C80
/* 2C50 */ nop
/* 2C54 */ beqz   $v0, .L2C78
/* 2C58 */ or     $a0, $s1, $zero
/* 2C5C */ lw     $t9, GOT_objSetAnim($gp)
/* 2C60 */ addiu  $a1, $zero, 0x4
/* 2C64 */ addiu  $a2, $zero, 0x0
/* 2C68 */ jalr   $t9
/* 2C6C */ or     $a3, $zero, $zero
/* 2C70 */ lw     $gp, 0x20($sp)
/* 2C74 */ sb     $zero, 0x33A($s0)
.L2C78:
/* 2C78 */ b      .L2CA8
/* 2C7C */ sb     $zero, 0x33A($s0)
.L2C80:
/* 2C80 */ beqz   $v0, .L2CA4
/* 2C84 */ or     $a0, $s1, $zero
/* 2C88 */ lw     $t9, GOT_objSetAnim($gp)
/* 2C8C */ addiu  $a1, $zero, 0x124
/* 2C90 */ addiu  $a2, $zero, 0x0
/* 2C94 */ jalr   $t9
/* 2C98 */ or     $a3, $zero, $zero
/* 2C9C */ lw     $gp, 0x20($sp)
/* 2CA0 */ sb     $zero, 0x33A($s0)
.L2CA4:
/* 2CA4 */ sb     $zero, 0x33A($s0)
.L2CA8:
/* 2CA8 */ mtc1   $zero, $f0
/* 2CAC */ lui    $at, 0x4100
/* 2CB0 */ mtc1   $at, $f8
/* 2CB4 */ lw     $at, GOT_ro($gp)
/* 2CB8 */ sb     $zero, 0x272($s0)
/* 2CBC */ sb     $zero, 0x273($s0)
/* 2CC0 */ swc1   $f0, 0x28C($s0)
/* 2CC4 */ swc1   $f0, 0x278($s0)
/* 2CC8 */ swc1   $f0, 0x27C($s0)
/* 2CCC */ swc1   $f8, 0x2B0($s0)
/* 2CD0 */ lwc1   $f10, %lo(ro_38)($at)
/* 2CD4 */ swc1   $f10, 0x298($s0)
/* 2CD8 */ swc1   $f0, 0x24($s1)
/* 2CDC */ swc1   $f0, 0x28($s1)
/* 2CE0 */ swc1   $f0, 0x2C($s1)
.L2CE4:
/* 2CE4 */ lw     $t1, GOT_gDLL_objfsa($gp)
/* 2CE8 */ or     $a0, $s1, $zero
/* 2CEC */ or     $a1, $s0, $zero
/* 2CF0 */ lw     $t1, 0x0($t1)
/* 2CF4 */ lw     $a2, 0x38($sp)
/* 2CF8 */ addiu  $a3, $zero, 0x1
/* 2CFC */ lw     $t2, 0x0($t1)
/* 2D00 */ lw     $t9, 0x20($t2)  # gDLL_objfsa[7]
/* 2D04 */ jalr   $t9
/* 2D08 */ nop
/* 2D0C */ lw     $gp, 0x20($sp)
/* 2D10 */ or     $a0, $s1, $zero
/* 2D14 */ or     $a1, $s0, $zero
/* 2D18 */ lw     $t3, GOT_gDLL_objfsa($gp)
/* 2D1C */ lw     $a2, 0x38($sp)
/* 2D20 */ addiu  $a3, $zero, 0x2
/* 2D24 */ lw     $t3, 0x0($t3)
/* 2D28 */ lw     $t4, 0x0($t3)
/* 2D2C */ lw     $t9, 0x30($t4)  # gDLL_objfsa[11]
/* 2D30 */ jalr   $t9
/* 2D34 */ nop
/* 2D38 */ lw     $gp, 0x20($sp)
/* 2D3C */ or     $v0, $zero, $zero
/* 2D40 */ lw     $ra, 0x24($sp)
/* 2D44 */ lw     $s0, 0x18($sp)
/* 2D48 */ lw     $s1, 0x1C($sp)
/* 2D4C */ jr     $ra
/* 2D50 */ addiu  $sp, $sp, 0x30

# move state 3: ready stance towards the enemy, ends at once when he is very near
glabel ClubSharpClaw_moveStateReady
/* 2D54 */ lui    $gp, 0x0
/* 2D58 */ ori    $gp, $gp, 0x0
/* 2D5C */ nop
/* 2D60 */ addiu  $sp, $sp, -0x38
/* 2D64 */ sw     $s1, 0x24($sp)
/* 2D68 */ sw     $s0, 0x20($sp)
/* 2D6C */ or     $s0, $a1, $zero
/* 2D70 */ or     $s1, $a0, $zero
/* 2D74 */ sw     $ra, 0x2C($sp)
/* 2D78 */ sw     $gp, 0x28($sp)
/* 2D7C */ sw     $a2, 0x40($sp)
/* 2D80 */ lb     $t6, 0x272($s0)
/* 2D84 */ lw     $v1, 0xB8($s1)
/* 2D88 */ or     $a0, $s1, $zero
/* 2D8C */ beqz   $t6, .L2DB4
/* 2D90 */ addiu  $a1, $zero, 0x4
/* 2D94 */ lw     $t9, GOT_objSetAnim($gp)
/* 2D98 */ addiu  $a2, $zero, 0x0
/* 2D9C */ or     $a3, $zero, $zero
/* 2DA0 */ jalr   $t9
/* 2DA4 */ sw     $v1, 0x34($sp)
/* 2DA8 */ lw     $gp, 0x28($sp)
/* 2DAC */ lw     $v1, 0x34($sp)
/* 2DB0 */ sb     $zero, 0x33A($s0)
.L2DB4:
/* 2DB4 */ lw     $at, GOT_ro($gp)
/* 2DB8 */ lw     $t7, 0x2C8($s0)
/* 2DBC */ mtc1   $zero, $f18
/* 2DC0 */ addiu  $t0, $zero, 0x1
/* 2DC4 */ sb     $t0, 0x341($s0)
/* 2DC8 */ lwc1   $f16, %lo(ro_3C)($at)
/* 2DCC */ swc1   $f18, 0x278($s0)
/* 2DD0 */ beqz   $t7, .L2E38
/* 2DD4 */ swc1   $f16, 0x298($s0)
/* 2DD8 */ lw     $v0, 0x3F4($v1)
/* 2DDC */ lhu    $t8, 0x10($v0)
/* 2DE0 */ slti   $at, $t8, 0x1A
/* 2DE4 */ beqz   $at, .L2E38
/* 2DE8 */ nop
/* 2DEC */ lw     $t2, GOT_gDLL_objfsa($gp)
/* 2DF0 */ lw     $t9, GOT_bss($gp)
/* 2DF4 */ lw     $t1, GOT_bss($gp)
/* 2DF8 */ sb     $t0, 0x33A($s0)
/* 2DFC */ lw     $t2, 0x0($t2)
/* 2E00 */ addiu  $t9, $t9, %lo(bss_20)
/* 2E04 */ addiu  $t1, $t1, %lo(bss_88)
/* 2E08 */ sw     $t1, 0x14($sp)
/* 2E0C */ sw     $t9, 0x10($sp)
/* 2E10 */ lw     $t3, 0x0($t2)
/* 2E14 */ lui    $at, 0x3F80
/* 2E18 */ mtc1   $at, $f0
/* 2E1C */ lw     $t9, 0x8($t3)  # gDLL_objfsa[1]
/* 2E20 */ or     $a0, $s1, $zero
/* 2E24 */ mfc1   $a2, $f0
/* 2E28 */ mfc1   $a3, $f0
/* 2E2C */ jalr   $t9
/* 2E30 */ or     $a1, $s0, $zero
/* 2E34 */ lw     $gp, 0x28($sp)
.L2E38:
/* 2E38 */ lw     $t4, GOT_gDLL_objfsa($gp)
/* 2E3C */ or     $a0, $s1, $zero
/* 2E40 */ or     $a1, $s0, $zero
/* 2E44 */ lw     $t4, 0x0($t4)
/* 2E48 */ lw     $a2, 0x40($sp)
/* 2E4C */ addiu  $a3, $zero, 0x4
/* 2E50 */ lw     $t5, 0x0($t4)
/* 2E54 */ lw     $t9, 0x30($t5)  # gDLL_objfsa[11]
/* 2E58 */ jalr   $t9
/* 2E5C */ nop
/* 2E60 */ lw     $gp, 0x28($sp)
/* 2E64 */ or     $a0, $s1, $zero
/* 2E68 */ or     $a1, $s0, $zero
/* 2E6C */ lw     $t6, GOT_gDLL_objfsa($gp)
/* 2E70 */ lw     $a2, 0x40($sp)
/* 2E74 */ addiu  $a3, $zero, 0x1
/* 2E78 */ lw     $t6, 0x0($t6)
/* 2E7C */ lw     $t7, 0x0($t6)
/* 2E80 */ lw     $t9, 0x20($t7)  # gDLL_objfsa[7]
/* 2E84 */ jalr   $t9
/* 2E88 */ nop
/* 2E8C */ lw     $gp, 0x28($sp)
/* 2E90 */ or     $v0, $zero, $zero
/* 2E94 */ lw     $ra, 0x2C($sp)
/* 2E98 */ lw     $s0, 0x20($sp)
/* 2E9C */ lw     $s1, 0x24($sp)
/* 2EA0 */ jr     $ra
/* 2EA4 */ addiu  $sp, $sp, 0x38

# move state 4: animation 0x102 with speed 1 forward and a sound
glabel ClubSharpClaw_moveStateJumpForward
/* 2EA8 */ lui    $gp, 0x0
/* 2EAC */ ori    $gp, $gp, 0x0
/* 2EB0 */ nop
/* 2EB4 */ addiu  $sp, $sp, -0x28
/* 2EB8 */ sw     $s0, 0x1C($sp)
/* 2EBC */ or     $s0, $a1, $zero
/* 2EC0 */ sw     $ra, 0x24($sp)
/* 2EC4 */ sw     $gp, 0x20($sp)
/* 2EC8 */ sw     $a0, 0x28($sp)
/* 2ECC */ sw     $a2, 0x30($sp)
/* 2ED0 */ lb     $t6, 0x272($s0)
/* 2ED4 */ lw     $a0, 0x28($sp)
/* 2ED8 */ beqz   $t6, .L2EFC
/* 2EDC */ nop
/* 2EE0 */ lw     $t9, GOT_objSetAnim($gp)
/* 2EE4 */ addiu  $a1, $zero, 0x102
/* 2EE8 */ addiu  $a2, $zero, 0x0
/* 2EEC */ jalr   $t9
/* 2EF0 */ or     $a3, $zero, $zero
/* 2EF4 */ lw     $gp, 0x20($sp)
/* 2EF8 */ sb     $zero, 0x33A($s0)
.L2EFC:
/* 2EFC */ lw     $t8, GOT_gDLL_objfsa($gp)
/* 2F00 */ lw     $t7, GOT_data($gp)
/* 2F04 */ lw     $a0, 0x28($sp)
/* 2F08 */ lw     $t8, 0x0($t8)
/* 2F0C */ addiu  $t7, $t7, %lo(data_E4)
/* 2F10 */ sw     $t7, 0x10($sp)
/* 2F14 */ lw     $t9, 0x0($t8)
/* 2F18 */ or     $a1, $s0, $zero
/* 2F1C */ or     $a2, $zero, $zero
/* 2F20 */ lw     $t9, 0x34($t9)  # gDLL_objfsa[12]
/* 2F24 */ addiu  $a3, $zero, 0x5
/* 2F28 */ jalr   $t9
/* 2F2C */ nop
/* 2F30 */ lw     $gp, 0x20($sp)
/* 2F34 */ addiu  $t0, $zero, 0x1
/* 2F38 */ sb     $t0, 0x341($s0)
/* 2F3C */ lw     $at, GOT_ro($gp)
/* 2F40 */ lw     $t1, GOT_gDLL_objfsa($gp)
/* 2F44 */ or     $a1, $s0, $zero
/* 2F48 */ lwc1   $f4, %lo(ro_40)($at)
/* 2F4C */ lui    $at, 0x3F80
/* 2F50 */ mtc1   $at, $f6
/* 2F54 */ swc1   $f4, 0x298($s0)
/* 2F58 */ addiu  $a3, $zero, 0x1
/* 2F5C */ swc1   $f6, 0x278($s0)
/* 2F60 */ lw     $t1, 0x0($t1)
/* 2F64 */ lw     $a2, 0x30($sp)
/* 2F68 */ lw     $a0, 0x28($sp)
/* 2F6C */ lw     $t2, 0x0($t1)
/* 2F70 */ lw     $t9, 0x20($t2)  # gDLL_objfsa[7]
/* 2F74 */ jalr   $t9
/* 2F78 */ nop
/* 2F7C */ lw     $gp, 0x20($sp)
/* 2F80 */ or     $v0, $zero, $zero
/* 2F84 */ lw     $ra, 0x24($sp)
/* 2F88 */ lw     $s0, 0x1C($sp)
/* 2F8C */ addiu  $sp, $sp, 0x28
/* 2F90 */ jr     $ra
/* 2F94 */ nop

# move state 5: animation 0x103 with speed -1 and a sound
glabel ClubSharpClaw_moveStateJumpBack
/* 2F98 */ lui    $gp, 0x0
/* 2F9C */ ori    $gp, $gp, 0x0
/* 2FA0 */ nop
/* 2FA4 */ addiu  $sp, $sp, -0x28
/* 2FA8 */ sw     $s0, 0x1C($sp)
/* 2FAC */ or     $s0, $a1, $zero
/* 2FB0 */ sw     $ra, 0x24($sp)
/* 2FB4 */ sw     $gp, 0x20($sp)
/* 2FB8 */ sw     $a0, 0x28($sp)
/* 2FBC */ sw     $a2, 0x30($sp)
/* 2FC0 */ lb     $t6, 0x272($s0)
/* 2FC4 */ lw     $a0, 0x28($sp)
/* 2FC8 */ beqz   $t6, .L2FEC
/* 2FCC */ nop
/* 2FD0 */ lw     $t9, GOT_objSetAnim($gp)
/* 2FD4 */ addiu  $a1, $zero, 0x103
/* 2FD8 */ addiu  $a2, $zero, 0x0
/* 2FDC */ jalr   $t9
/* 2FE0 */ or     $a3, $zero, $zero
/* 2FE4 */ lw     $gp, 0x20($sp)
/* 2FE8 */ sb     $zero, 0x33A($s0)
.L2FEC:
/* 2FEC */ lw     $t8, GOT_gDLL_objfsa($gp)
/* 2FF0 */ lw     $t7, GOT_data($gp)
/* 2FF4 */ lw     $a0, 0x28($sp)
/* 2FF8 */ lw     $t8, 0x0($t8)
/* 2FFC */ addiu  $t7, $t7, %lo(data_E4)
/* 3000 */ sw     $t7, 0x10($sp)
/* 3004 */ lw     $t9, 0x0($t8)
/* 3008 */ or     $a1, $s0, $zero
/* 300C */ or     $a2, $zero, $zero
/* 3010 */ lw     $t9, 0x34($t9)  # gDLL_objfsa[12]
/* 3014 */ addiu  $a3, $zero, 0x2
/* 3018 */ jalr   $t9
/* 301C */ nop
/* 3020 */ lw     $gp, 0x20($sp)
/* 3024 */ addiu  $t0, $zero, 0x1
/* 3028 */ sb     $t0, 0x341($s0)
/* 302C */ lw     $at, GOT_ro($gp)
/* 3030 */ mtc1   $zero, $f8
/* 3034 */ lw     $t1, GOT_gDLL_objfsa($gp)
/* 3038 */ lwc1   $f4, %lo(ro_44)($at)
/* 303C */ lui    $at, 0xBF80
/* 3040 */ mtc1   $at, $f6
/* 3044 */ swc1   $f8, 0x27C($s0)
/* 3048 */ swc1   $f4, 0x298($s0)
/* 304C */ swc1   $f6, 0x278($s0)
/* 3050 */ lw     $t1, 0x0($t1)
/* 3054 */ lw     $a2, 0x30($sp)
/* 3058 */ lw     $a0, 0x28($sp)
/* 305C */ lw     $t2, 0x0($t1)
/* 3060 */ or     $a1, $s0, $zero
/* 3064 */ addiu  $a3, $zero, 0x1
/* 3068 */ lw     $t9, 0x20($t2)  # gDLL_objfsa[7]
/* 306C */ jalr   $t9
/* 3070 */ nop
/* 3074 */ lw     $gp, 0x20($sp)
/* 3078 */ or     $v0, $zero, $zero
/* 307C */ lw     $ra, 0x24($sp)
/* 3080 */ lw     $s0, 0x1C($sp)
/* 3084 */ addiu  $sp, $sp, 0x28
/* 3088 */ jr     $ra
/* 308C */ nop

# move state 6: sideways, chosen when the side at angle -90 is free
glabel ClubSharpClaw_moveStateStepRight
/* 3090 */ lui    $gp, 0x0
/* 3094 */ ori    $gp, $gp, 0x0
/* 3098 */ nop
/* 309C */ addiu  $sp, $sp, -0x20
/* 30A0 */ sw     $s0, 0x14($sp)
/* 30A4 */ or     $s0, $a1, $zero
/* 30A8 */ sw     $ra, 0x1C($sp)
/* 30AC */ sw     $gp, 0x18($sp)
/* 30B0 */ sw     $a0, 0x20($sp)
/* 30B4 */ sw     $a2, 0x28($sp)
/* 30B8 */ lb     $t6, 0x272($s0)
/* 30BC */ lw     $a0, 0x20($sp)
/* 30C0 */ beqz   $t6, .L30E4
/* 30C4 */ nop
/* 30C8 */ lw     $t9, GOT_objSetAnim($gp)
/* 30CC */ addiu  $a1, $zero, 0x104
/* 30D0 */ addiu  $a2, $zero, 0x0
/* 30D4 */ jalr   $t9
/* 30D8 */ or     $a3, $zero, $zero
/* 30DC */ lw     $gp, 0x18($sp)
/* 30E0 */ sb     $zero, 0x33A($s0)
.L30E4:
/* 30E4 */ lw     $at, GOT_ro($gp)
/* 30E8 */ addiu  $t7, $zero, 0x1
/* 30EC */ sb     $t7, 0x341($s0)
/* 30F0 */ mtc1   $zero, $f6
/* 30F4 */ mtc1   $zero, $f8
/* 30F8 */ lwc1   $f4, %lo(ro_48)($at)
/* 30FC */ lw     $t8, GOT_gDLL_objfsa($gp)
/* 3100 */ swc1   $f6, 0x278($s0)
/* 3104 */ swc1   $f4, 0x298($s0)
/* 3108 */ swc1   $f8, 0x27C($s0)
/* 310C */ lw     $t8, 0x0($t8)
/* 3110 */ lw     $a2, 0x28($sp)
/* 3114 */ lw     $a0, 0x20($sp)
/* 3118 */ lw     $t9, 0x0($t8)
/* 311C */ or     $a1, $s0, $zero
/* 3120 */ addiu  $a3, $zero, 0x4
/* 3124 */ lw     $t9, 0x30($t9)  # gDLL_objfsa[11]
/* 3128 */ jalr   $t9
/* 312C */ nop
/* 3130 */ lw     $gp, 0x18($sp)
/* 3134 */ lw     $a0, 0x20($sp)
/* 3138 */ or     $a1, $s0, $zero
/* 313C */ lw     $t0, GOT_gDLL_objfsa($gp)
/* 3140 */ lw     $a2, 0x28($sp)
/* 3144 */ addiu  $a3, $zero, 0x3
/* 3148 */ lw     $t0, 0x0($t0)
/* 314C */ lw     $t1, 0x0($t0)
/* 3150 */ lw     $t9, 0x20($t1)  # gDLL_objfsa[7]
/* 3154 */ jalr   $t9
/* 3158 */ nop
/* 315C */ lw     $gp, 0x18($sp)
/* 3160 */ or     $v0, $zero, $zero
/* 3164 */ lw     $ra, 0x1C($sp)
/* 3168 */ lw     $s0, 0x14($sp)
/* 316C */ addiu  $sp, $sp, 0x20
/* 3170 */ jr     $ra
/* 3174 */ nop

# move state 7: sideways, chosen when the side at angle +90 is free
glabel ClubSharpClaw_moveStateStepLeft
/* 3178 */ lui    $gp, 0x0
/* 317C */ ori    $gp, $gp, 0x0
/* 3180 */ nop
/* 3184 */ addiu  $sp, $sp, -0x20
/* 3188 */ sw     $s0, 0x14($sp)
/* 318C */ or     $s0, $a1, $zero
/* 3190 */ sw     $ra, 0x1C($sp)
/* 3194 */ sw     $gp, 0x18($sp)
/* 3198 */ sw     $a0, 0x20($sp)
/* 319C */ sw     $a2, 0x28($sp)
/* 31A0 */ lb     $t6, 0x272($s0)
/* 31A4 */ lw     $a0, 0x20($sp)
/* 31A8 */ beqz   $t6, .L31CC
/* 31AC */ nop
/* 31B0 */ lw     $t9, GOT_objSetAnim($gp)
/* 31B4 */ addiu  $a1, $zero, 0x105
/* 31B8 */ addiu  $a2, $zero, 0x0
/* 31BC */ jalr   $t9
/* 31C0 */ or     $a3, $zero, $zero
/* 31C4 */ lw     $gp, 0x18($sp)
/* 31C8 */ sb     $zero, 0x33A($s0)
.L31CC:
/* 31CC */ lw     $at, GOT_ro($gp)
/* 31D0 */ addiu  $t7, $zero, 0x1
/* 31D4 */ sb     $t7, 0x341($s0)
/* 31D8 */ mtc1   $zero, $f6
/* 31DC */ mtc1   $zero, $f8
/* 31E0 */ lwc1   $f4, %lo(ro_4C)($at)
/* 31E4 */ lw     $t8, GOT_gDLL_objfsa($gp)
/* 31E8 */ swc1   $f6, 0x278($s0)
/* 31EC */ swc1   $f4, 0x298($s0)
/* 31F0 */ swc1   $f8, 0x27C($s0)
/* 31F4 */ lw     $t8, 0x0($t8)
/* 31F8 */ lw     $a2, 0x28($sp)
/* 31FC */ lw     $a0, 0x20($sp)
/* 3200 */ lw     $t9, 0x0($t8)
/* 3204 */ or     $a1, $s0, $zero
/* 3208 */ addiu  $a3, $zero, 0x4
/* 320C */ lw     $t9, 0x30($t9)  # gDLL_objfsa[11]
/* 3210 */ jalr   $t9
/* 3214 */ nop
/* 3218 */ lw     $gp, 0x18($sp)
/* 321C */ lw     $a0, 0x20($sp)
/* 3220 */ or     $a1, $s0, $zero
/* 3224 */ lw     $t0, GOT_gDLL_objfsa($gp)
/* 3228 */ lw     $a2, 0x28($sp)
/* 322C */ addiu  $a3, $zero, 0x3
/* 3230 */ lw     $t0, 0x0($t0)
/* 3234 */ lw     $t1, 0x0($t0)
/* 3238 */ lw     $t9, 0x20($t1)  # gDLL_objfsa[7]
/* 323C */ jalr   $t9
/* 3240 */ nop
/* 3244 */ lw     $gp, 0x18($sp)
/* 3248 */ or     $v0, $zero, $zero
/* 324C */ lw     $ra, 0x1C($sp)
/* 3250 */ lw     $s0, 0x14($sp)
/* 3254 */ addiu  $sp, $sp, 0x20
/* 3258 */ jr     $ra
/* 325C */ nop

# move state 8: turns by -0x4000, chosen when the player is behind on that side
glabel ClubSharpClaw_moveStateTurnBackRight
/* 3260 */ lui    $gp, 0x0
/* 3264 */ ori    $gp, $gp, 0x0
/* 3268 */ nop
/* 326C */ addiu  $sp, $sp, -0x20
/* 3270 */ sw     $s0, 0x14($sp)
/* 3274 */ or     $s0, $a1, $zero
/* 3278 */ sw     $ra, 0x1C($sp)
/* 327C */ sw     $gp, 0x18($sp)
/* 3280 */ sw     $a2, 0x28($sp)
/* 3284 */ lb     $t6, 0x272($s0)
/* 3288 */ addiu  $t7, $zero, 0x1
/* 328C */ addiu  $a1, $zero, 0x125
/* 3290 */ beqz   $t6, .L32DC
/* 3294 */ nop
/* 3298 */ lw     $at, GOT_ro($gp)
/* 329C */ mtc1   $zero, $f0
/* 32A0 */ sb     $t7, 0x341($s0)
/* 32A4 */ lwc1   $f4, %lo(ro_50)($at)
/* 32A8 */ swc1   $f0, 0x278($s0)
/* 32AC */ swc1   $f0, 0x27C($s0)
/* 32B0 */ swc1   $f4, 0x298($s0)
/* 32B4 */ lw     $t9, GOT_objSetAnim($gp)
/* 32B8 */ mfc1   $a2, $f0
/* 32BC */ sw     $a0, 0x20($sp)
/* 32C0 */ jalr   $t9
/* 32C4 */ addiu  $a3, $zero, 0x4
/* 32C8 */ lw     $a0, 0x20($sp)
/* 32CC */ lw     $gp, 0x18($sp)
/* 32D0 */ lh     $t8, 0x0($a0)
/* 32D4 */ addiu  $t9, $t8, -0x4000
/* 32D8 */ sh     $t9, 0x0($a0)
.L32DC:
/* 32DC */ lw     $t9, GOT_objCalcAnimSpeed($gp)
/* 32E0 */ lw     $a1, 0x278($s0)
/* 32E4 */ addiu  $a2, $s0, 0x298
/* 32E8 */ jalr   $t9
/* 32EC */ nop
/* 32F0 */ lw     $gp, 0x18($sp)
/* 32F4 */ or     $v0, $zero, $zero
/* 32F8 */ lw     $ra, 0x1C($sp)
/* 32FC */ lw     $s0, 0x14($sp)
/* 3300 */ addiu  $sp, $sp, 0x20
/* 3304 */ jr     $ra
/* 3308 */ nop

# move state 9: turns by +0x4000, chosen when the player is behind on that side
glabel ClubSharpClaw_moveStateTurnBackLeft
/* 330C */ lui    $gp, 0x0
/* 3310 */ ori    $gp, $gp, 0x0
/* 3314 */ nop
/* 3318 */ addiu  $sp, $sp, -0x20
/* 331C */ sw     $s0, 0x14($sp)
/* 3320 */ or     $s0, $a1, $zero
/* 3324 */ sw     $ra, 0x1C($sp)
/* 3328 */ sw     $gp, 0x18($sp)
/* 332C */ sw     $a2, 0x28($sp)
/* 3330 */ lb     $t6, 0x272($s0)
/* 3334 */ addiu  $t7, $zero, 0x1
/* 3338 */ addiu  $a1, $zero, 0x126
/* 333C */ beqz   $t6, .L3388
/* 3340 */ nop
/* 3344 */ lw     $at, GOT_ro($gp)
/* 3348 */ mtc1   $zero, $f0
/* 334C */ sb     $t7, 0x341($s0)
/* 3350 */ lwc1   $f4, %lo(ro_54)($at)
/* 3354 */ swc1   $f0, 0x278($s0)
/* 3358 */ swc1   $f0, 0x27C($s0)
/* 335C */ swc1   $f4, 0x298($s0)
/* 3360 */ lw     $t9, GOT_objSetAnim($gp)
/* 3364 */ mfc1   $a2, $f0
/* 3368 */ sw     $a0, 0x20($sp)
/* 336C */ jalr   $t9
/* 3370 */ addiu  $a3, $zero, 0x4
/* 3374 */ lw     $a0, 0x20($sp)
/* 3378 */ lw     $gp, 0x18($sp)
/* 337C */ lh     $t8, 0x0($a0)
/* 3380 */ addiu  $t9, $t8, 0x4000
/* 3384 */ sh     $t9, 0x0($a0)
.L3388:
/* 3388 */ lw     $t9, GOT_objCalcAnimSpeed($gp)
/* 338C */ lw     $a1, 0x278($s0)
/* 3390 */ addiu  $a2, $s0, 0x298
/* 3394 */ jalr   $t9
/* 3398 */ nop
/* 339C */ lw     $gp, 0x18($sp)
/* 33A0 */ or     $v0, $zero, $zero
/* 33A4 */ lw     $ra, 0x1C($sp)
/* 33A8 */ lw     $s0, 0x14($sp)
/* 33AC */ addiu  $sp, $sp, 0x20
/* 33B0 */ jr     $ra
/* 33B4 */ nop

# move state 10: animation 0x12C, turns to the enemy who is at +45 to +90 degrees
glabel ClubSharpClaw_moveStateTurnLeft
/* 33B8 */ lui    $gp, 0x0
/* 33BC */ ori    $gp, $gp, 0x0
/* 33C0 */ nop
/* 33C4 */ addiu  $sp, $sp, -0x20
/* 33C8 */ sw     $s0, 0x14($sp)
/* 33CC */ or     $s0, $a1, $zero
/* 33D0 */ sw     $ra, 0x1C($sp)
/* 33D4 */ sw     $gp, 0x18($sp)
/* 33D8 */ sw     $a0, 0x20($sp)
/* 33DC */ sw     $a2, 0x28($sp)
/* 33E0 */ lb     $t6, 0x272($s0)
/* 33E4 */ lw     $a0, 0x20($sp)
/* 33E8 */ beqz   $t6, .L340C
/* 33EC */ nop
/* 33F0 */ lw     $t9, GOT_objSetAnim($gp)
/* 33F4 */ addiu  $a1, $zero, 0x12C
/* 33F8 */ addiu  $a2, $zero, 0x0
/* 33FC */ jalr   $t9
/* 3400 */ or     $a3, $zero, $zero
/* 3404 */ lw     $gp, 0x18($sp)
/* 3408 */ sb     $zero, 0x33A($s0)
.L340C:
/* 340C */ lw     $at, GOT_ro($gp)
/* 3410 */ addiu  $t7, $zero, 0x1
/* 3414 */ sb     $t7, 0x341($s0)
/* 3418 */ mtc1   $zero, $f6
/* 341C */ mtc1   $zero, $f8
/* 3420 */ lwc1   $f4, %lo(ro_58)($at)
/* 3424 */ lw     $t8, GOT_gDLL_objfsa($gp)
/* 3428 */ swc1   $f6, 0x278($s0)
/* 342C */ swc1   $f4, 0x298($s0)
/* 3430 */ swc1   $f8, 0x27C($s0)
/* 3434 */ lw     $t8, 0x0($t8)
/* 3438 */ lw     $a2, 0x28($sp)
/* 343C */ lw     $a0, 0x20($sp)
/* 3440 */ lw     $t9, 0x0($t8)
/* 3444 */ or     $a1, $s0, $zero
/* 3448 */ addiu  $a3, $zero, 0x8
/* 344C */ lw     $t9, 0x30($t9)  # gDLL_objfsa[11]
/* 3450 */ jalr   $t9
/* 3454 */ nop
/* 3458 */ lw     $gp, 0x18($sp)
/* 345C */ lw     $a0, 0x20($sp)
/* 3460 */ or     $a1, $s0, $zero
/* 3464 */ lw     $t0, GOT_gDLL_objfsa($gp)
/* 3468 */ lw     $a2, 0x28($sp)
/* 346C */ or     $a3, $zero, $zero
/* 3470 */ lw     $t0, 0x0($t0)
/* 3474 */ lw     $t1, 0x0($t0)
/* 3478 */ lw     $t9, 0x20($t1)  # gDLL_objfsa[7]
/* 347C */ jalr   $t9
/* 3480 */ nop
/* 3484 */ lw     $gp, 0x18($sp)
/* 3488 */ or     $v0, $zero, $zero
/* 348C */ lw     $ra, 0x1C($sp)
/* 3490 */ lw     $s0, 0x14($sp)
/* 3494 */ addiu  $sp, $sp, 0x20
/* 3498 */ jr     $ra
/* 349C */ nop

# move state 11: animation 0x12F, turns to the enemy who is at -90 to -45 degrees
glabel ClubSharpClaw_moveStateTurnRight
/* 34A0 */ lui    $gp, 0x0
/* 34A4 */ ori    $gp, $gp, 0x0
/* 34A8 */ nop
/* 34AC */ addiu  $sp, $sp, -0x20
/* 34B0 */ sw     $s0, 0x14($sp)
/* 34B4 */ or     $s0, $a1, $zero
/* 34B8 */ sw     $ra, 0x1C($sp)
/* 34BC */ sw     $gp, 0x18($sp)
/* 34C0 */ sw     $a0, 0x20($sp)
/* 34C4 */ sw     $a2, 0x28($sp)
/* 34C8 */ lb     $t6, 0x272($s0)
/* 34CC */ lw     $a0, 0x20($sp)
/* 34D0 */ beqz   $t6, .L34F4
/* 34D4 */ nop
/* 34D8 */ lw     $t9, GOT_objSetAnim($gp)
/* 34DC */ addiu  $a1, $zero, 0x12F
/* 34E0 */ addiu  $a2, $zero, 0x0
/* 34E4 */ jalr   $t9
/* 34E8 */ or     $a3, $zero, $zero
/* 34EC */ lw     $gp, 0x18($sp)
/* 34F0 */ sb     $zero, 0x33A($s0)
.L34F4:
/* 34F4 */ lw     $at, GOT_ro($gp)
/* 34F8 */ addiu  $t7, $zero, 0x1
/* 34FC */ sb     $t7, 0x341($s0)
/* 3500 */ mtc1   $zero, $f6
/* 3504 */ mtc1   $zero, $f8
/* 3508 */ lwc1   $f4, %lo(ro_5C)($at)
/* 350C */ lw     $t8, GOT_gDLL_objfsa($gp)
/* 3510 */ swc1   $f6, 0x278($s0)
/* 3514 */ swc1   $f4, 0x298($s0)
/* 3518 */ swc1   $f8, 0x27C($s0)
/* 351C */ lw     $t8, 0x0($t8)
/* 3520 */ lw     $a2, 0x28($sp)
/* 3524 */ lw     $a0, 0x20($sp)
/* 3528 */ lw     $t9, 0x0($t8)
/* 352C */ or     $a1, $s0, $zero
/* 3530 */ addiu  $a3, $zero, 0x8
/* 3534 */ lw     $t9, 0x30($t9)  # gDLL_objfsa[11]
/* 3538 */ jalr   $t9
/* 353C */ nop
/* 3540 */ lw     $gp, 0x18($sp)
/* 3544 */ lw     $a0, 0x20($sp)
/* 3548 */ or     $a1, $s0, $zero
/* 354C */ lw     $t0, GOT_gDLL_objfsa($gp)
/* 3550 */ lw     $a2, 0x28($sp)
/* 3554 */ or     $a3, $zero, $zero
/* 3558 */ lw     $t0, 0x0($t0)
/* 355C */ lw     $t1, 0x0($t0)
/* 3560 */ lw     $t9, 0x20($t1)  # gDLL_objfsa[7]
/* 3564 */ jalr   $t9
/* 3568 */ nop
/* 356C */ lw     $gp, 0x18($sp)
/* 3570 */ or     $v0, $zero, $zero
/* 3574 */ lw     $ra, 0x1C($sp)
/* 3578 */ lw     $s0, 0x14($sp)
/* 357C */ addiu  $sp, $sp, 0x20
/* 3580 */ jr     $ra
/* 3584 */ nop

# move state 12: animation 0x12D with voice at the start of a fight
glabel ClubSharpClaw_moveStateNoticeTaunt
/* 3588 */ lui    $gp, 0x0
/* 358C */ ori    $gp, $gp, 0x0
/* 3590 */ nop
/* 3594 */ addiu  $sp, $sp, -0x40
/* 3598 */ sw     $s1, 0x2C($sp)
/* 359C */ sw     $s0, 0x28($sp)
/* 35A0 */ or     $s0, $a1, $zero
/* 35A4 */ or     $s1, $a0, $zero
/* 35A8 */ sw     $ra, 0x34($sp)
/* 35AC */ sw     $gp, 0x30($sp)
/* 35B0 */ sw     $a2, 0x48($sp)
/* 35B4 */ lb     $v0, 0x272($s0)
/* 35B8 */ lw     $v1, 0xB8($s1)
/* 35BC */ or     $a0, $s1, $zero
/* 35C0 */ beqz   $v0, .L35EC
/* 35C4 */ addiu  $a1, $zero, 0x12D
/* 35C8 */ lw     $t9, GOT_objSetAnim($gp)
/* 35CC */ addiu  $a2, $zero, 0x0
/* 35D0 */ or     $a3, $zero, $zero
/* 35D4 */ jalr   $t9
/* 35D8 */ sw     $v1, 0x3C($sp)
/* 35DC */ lw     $gp, 0x30($sp)
/* 35E0 */ lw     $v1, 0x3C($sp)
/* 35E4 */ sb     $zero, 0x33A($s0)
/* 35E8 */ lb     $v0, 0x272($s0)
.L35EC:
/* 35EC */ beql   $v0, $zero, .L3634
/* 35F0 */ mtc1   $zero, $f4
/* 35F4 */ lw     $t6, GOT_gDLL_amsfx($gp)
/* 35F8 */ sw     $zero, 0x10($sp)
/* 35FC */ sw     $zero, 0x14($sp)
/* 3600 */ lw     $t6, 0x0($t6)
/* 3604 */ sw     $zero, 0x18($sp)
/* 3608 */ lw     $a1, GOT_data($gp)
/* 360C */ lw     $t7, 0x0($t6)
/* 3610 */ or     $a0, $s1, $zero
/* 3614 */ addiu  $a2, $zero, 0x7F
/* 3618 */ lw     $t9, 0xC($t7)  # gDLL_amsfx[2]
/* 361C */ addiu  $a3, $v1, 0x3A8
/* 3620 */ lhu    $a1, %lo(data_C4+2)($a1)
/* 3624 */ jalr   $t9
/* 3628 */ nop
/* 362C */ lw     $gp, 0x30($sp)
/* 3630 */ mtc1   $zero, $f4
.L3634:
/* 3634 */ mtc1   $zero, $f6
/* 3638 */ lw     $at, GOT_ro($gp)
/* 363C */ addiu  $t8, $zero, 0x8
/* 3640 */ sb     $t8, 0x341($s0)
/* 3644 */ swc1   $f4, 0x278($s0)
/* 3648 */ swc1   $f6, 0x27C($s0)
/* 364C */ lwc1   $f8, %lo(ro_60)($at)
/* 3650 */ lw     $t0, GOT_gDLL_objfsa($gp)
/* 3654 */ or     $a0, $s1, $zero
/* 3658 */ swc1   $f8, 0x298($s0)
/* 365C */ lw     $t0, 0x0($t0)
/* 3660 */ lw     $a2, 0x48($sp)
/* 3664 */ or     $a1, $s0, $zero
/* 3668 */ lw     $t1, 0x0($t0)
/* 366C */ addiu  $a3, $zero, 0x4
/* 3670 */ lw     $t9, 0x30($t1)  # gDLL_objfsa[11]
/* 3674 */ jalr   $t9
/* 3678 */ nop
/* 367C */ lw     $gp, 0x30($sp)
/* 3680 */ or     $a0, $s1, $zero
/* 3684 */ or     $a1, $s0, $zero
/* 3688 */ lw     $t2, GOT_gDLL_objfsa($gp)
/* 368C */ lw     $a2, 0x48($sp)
/* 3690 */ or     $a3, $zero, $zero
/* 3694 */ lw     $t2, 0x0($t2)
/* 3698 */ lw     $t3, 0x0($t2)
/* 369C */ lw     $t9, 0x20($t3)  # gDLL_objfsa[7]
/* 36A0 */ jalr   $t9
/* 36A4 */ nop
/* 36A8 */ lw     $gp, 0x30($sp)
/* 36AC */ or     $v0, $zero, $zero
/* 36B0 */ lw     $ra, 0x34($sp)
/* 36B4 */ lw     $s0, 0x28($sp)
/* 36B8 */ lw     $s1, 0x2C($sp)
/* 36BC */ jr     $ra
/* 36C0 */ addiu  $sp, $sp, 0x40

# move state 13: animation 0x123 with voice, when the camera is not locked on it
glabel ClubSharpClaw_moveStateUnseenTaunt
/* 36C4 */ lui    $gp, 0x0
/* 36C8 */ ori    $gp, $gp, 0x0
/* 36CC */ nop
/* 36D0 */ addiu  $sp, $sp, -0x40
/* 36D4 */ sw     $s1, 0x2C($sp)
/* 36D8 */ sw     $s0, 0x28($sp)
/* 36DC */ or     $s0, $a1, $zero
/* 36E0 */ or     $s1, $a0, $zero
/* 36E4 */ sw     $ra, 0x34($sp)
/* 36E8 */ sw     $gp, 0x30($sp)
/* 36EC */ sw     $a2, 0x48($sp)
/* 36F0 */ lb     $v0, 0x272($s0)
/* 36F4 */ lw     $v1, 0xB8($s1)
/* 36F8 */ or     $a0, $s1, $zero
/* 36FC */ beqz   $v0, .L3728
/* 3700 */ addiu  $a1, $zero, 0x123
/* 3704 */ lw     $t9, GOT_objSetAnim($gp)
/* 3708 */ addiu  $a2, $zero, 0x0
/* 370C */ or     $a3, $zero, $zero
/* 3710 */ jalr   $t9
/* 3714 */ sw     $v1, 0x3C($sp)
/* 3718 */ lw     $gp, 0x30($sp)
/* 371C */ lw     $v1, 0x3C($sp)
/* 3720 */ sb     $zero, 0x33A($s0)
/* 3724 */ lb     $v0, 0x272($s0)
.L3728:
/* 3728 */ beql   $v0, $zero, .L3770
/* 372C */ mtc1   $zero, $f4
/* 3730 */ lw     $t6, GOT_gDLL_amsfx($gp)
/* 3734 */ sw     $zero, 0x10($sp)
/* 3738 */ sw     $zero, 0x14($sp)
/* 373C */ lw     $t6, 0x0($t6)
/* 3740 */ sw     $zero, 0x18($sp)
/* 3744 */ lw     $a1, GOT_data($gp)
/* 3748 */ lw     $t7, 0x0($t6)
/* 374C */ or     $a0, $s1, $zero
/* 3750 */ addiu  $a2, $zero, 0x7F
/* 3754 */ lw     $t9, 0xC($t7)  # gDLL_amsfx[2]
/* 3758 */ addiu  $a3, $v1, 0x3A8
/* 375C */ lhu    $a1, %lo(data_C8+2)($a1)
/* 3760 */ jalr   $t9
/* 3764 */ nop
/* 3768 */ lw     $gp, 0x30($sp)
/* 376C */ mtc1   $zero, $f4
.L3770:
/* 3770 */ mtc1   $zero, $f6
/* 3774 */ lw     $at, GOT_ro($gp)
/* 3778 */ addiu  $t8, $zero, 0x8
/* 377C */ sb     $t8, 0x341($s0)
/* 3780 */ swc1   $f4, 0x278($s0)
/* 3784 */ swc1   $f6, 0x27C($s0)
/* 3788 */ lwc1   $f8, %lo(ro_64)($at)
/* 378C */ lw     $t0, GOT_gDLL_objfsa($gp)
/* 3790 */ or     $a0, $s1, $zero
/* 3794 */ swc1   $f8, 0x298($s0)
/* 3798 */ lw     $t0, 0x0($t0)
/* 379C */ lw     $a2, 0x48($sp)
/* 37A0 */ or     $a1, $s0, $zero
/* 37A4 */ lw     $t1, 0x0($t0)
/* 37A8 */ addiu  $a3, $zero, 0x4
/* 37AC */ lw     $t9, 0x30($t1)  # gDLL_objfsa[11]
/* 37B0 */ jalr   $t9
/* 37B4 */ nop
/* 37B8 */ lw     $gp, 0x30($sp)
/* 37BC */ or     $a0, $s1, $zero
/* 37C0 */ or     $a1, $s0, $zero
/* 37C4 */ lw     $t2, GOT_gDLL_objfsa($gp)
/* 37C8 */ lw     $a2, 0x48($sp)
/* 37CC */ or     $a3, $zero, $zero
/* 37D0 */ lw     $t2, 0x0($t2)
/* 37D4 */ lw     $t3, 0x0($t2)
/* 37D8 */ lw     $t9, 0x20($t3)  # gDLL_objfsa[7]
/* 37DC */ jalr   $t9
/* 37E0 */ nop
/* 37E4 */ lw     $gp, 0x30($sp)
/* 37E8 */ or     $v0, $zero, $zero
/* 37EC */ lw     $ra, 0x34($sp)
/* 37F0 */ lw     $s0, 0x28($sp)
/* 37F4 */ lw     $s1, 0x2C($sp)
/* 37F8 */ jr     $ra
/* 37FC */ addiu  $sp, $sp, 0x40

# move state 14: animation 0x12E with voice, after seven moves without the camera locked on it
glabel ClubSharpClaw_moveStateWaitTaunt
/* 3800 */ lui    $gp, 0x0
/* 3804 */ ori    $gp, $gp, 0x0
/* 3808 */ nop
/* 380C */ addiu  $sp, $sp, -0x40
/* 3810 */ sw     $s1, 0x2C($sp)
/* 3814 */ sw     $s0, 0x28($sp)
/* 3818 */ or     $s0, $a1, $zero
/* 381C */ or     $s1, $a0, $zero
/* 3820 */ sw     $ra, 0x34($sp)
/* 3824 */ sw     $gp, 0x30($sp)
/* 3828 */ sw     $a2, 0x48($sp)
/* 382C */ lb     $v0, 0x272($s0)
/* 3830 */ lw     $v1, 0xB8($s1)
/* 3834 */ or     $a0, $s1, $zero
/* 3838 */ beqz   $v0, .L3864
/* 383C */ addiu  $a1, $zero, 0x12E
/* 3840 */ lw     $t9, GOT_objSetAnim($gp)
/* 3844 */ addiu  $a2, $zero, 0x0
/* 3848 */ or     $a3, $zero, $zero
/* 384C */ jalr   $t9
/* 3850 */ sw     $v1, 0x3C($sp)
/* 3854 */ lw     $gp, 0x30($sp)
/* 3858 */ lw     $v1, 0x3C($sp)
/* 385C */ sb     $zero, 0x33A($s0)
/* 3860 */ lb     $v0, 0x272($s0)
.L3864:
/* 3864 */ beql   $v0, $zero, .L38AC
/* 3868 */ mtc1   $zero, $f4
/* 386C */ lw     $t6, GOT_gDLL_amsfx($gp)
/* 3870 */ sw     $zero, 0x10($sp)
/* 3874 */ sw     $zero, 0x14($sp)
/* 3878 */ lw     $t6, 0x0($t6)
/* 387C */ sw     $zero, 0x18($sp)
/* 3880 */ lw     $a1, GOT_data($gp)
/* 3884 */ lw     $t7, 0x0($t6)
/* 3888 */ or     $a0, $s1, $zero
/* 388C */ addiu  $a2, $zero, 0x7F
/* 3890 */ lw     $t9, 0xC($t7)  # gDLL_amsfx[2]
/* 3894 */ addiu  $a3, $v1, 0x3A8
/* 3898 */ lhu    $a1, %lo(data_CC+2)($a1)
/* 389C */ jalr   $t9
/* 38A0 */ nop
/* 38A4 */ lw     $gp, 0x30($sp)
/* 38A8 */ mtc1   $zero, $f4
.L38AC:
/* 38AC */ mtc1   $zero, $f6
/* 38B0 */ lw     $at, GOT_ro($gp)
/* 38B4 */ addiu  $t8, $zero, 0x8
/* 38B8 */ sb     $t8, 0x341($s0)
/* 38BC */ swc1   $f4, 0x278($s0)
/* 38C0 */ swc1   $f6, 0x27C($s0)
/* 38C4 */ lwc1   $f8, %lo(ro_68)($at)
/* 38C8 */ lw     $t0, GOT_gDLL_objfsa($gp)
/* 38CC */ or     $a0, $s1, $zero
/* 38D0 */ swc1   $f8, 0x298($s0)
/* 38D4 */ lw     $t0, 0x0($t0)
/* 38D8 */ lw     $a2, 0x48($sp)
/* 38DC */ or     $a1, $s0, $zero
/* 38E0 */ lw     $t1, 0x0($t0)
/* 38E4 */ addiu  $a3, $zero, 0x4
/* 38E8 */ lw     $t9, 0x30($t1)  # gDLL_objfsa[11]
/* 38EC */ jalr   $t9
/* 38F0 */ nop
/* 38F4 */ lw     $gp, 0x30($sp)
/* 38F8 */ or     $a0, $s1, $zero
/* 38FC */ or     $a1, $s0, $zero
/* 3900 */ lw     $t2, GOT_gDLL_objfsa($gp)
/* 3904 */ lw     $a2, 0x48($sp)
/* 3908 */ or     $a3, $zero, $zero
/* 390C */ lw     $t2, 0x0($t2)
/* 3910 */ lw     $t3, 0x0($t2)
/* 3914 */ lw     $t9, 0x20($t3)  # gDLL_objfsa[7]
/* 3918 */ jalr   $t9
/* 391C */ nop
/* 3920 */ lw     $gp, 0x30($sp)
/* 3924 */ or     $v0, $zero, $zero
/* 3928 */ lw     $ra, 0x34($sp)
/* 392C */ lw     $s0, 0x28($sp)
/* 3930 */ lw     $s1, 0x2C($sp)
/* 3934 */ jr     $ra
/* 3938 */ addiu  $sp, $sp, 0x40

# move state 15: animation 0x124; hits from the front do no damage in this state
glabel ClubSharpClaw_moveStateBlock
/* 393C */ lui    $gp, 0x0
/* 3940 */ ori    $gp, $gp, 0x0
/* 3944 */ nop
/* 3948 */ addiu  $sp, $sp, -0x20
/* 394C */ sw     $s0, 0x14($sp)
/* 3950 */ or     $s0, $a1, $zero
/* 3954 */ sw     $ra, 0x1C($sp)
/* 3958 */ sw     $gp, 0x18($sp)
/* 395C */ sw     $a0, 0x20($sp)
/* 3960 */ sw     $a2, 0x28($sp)
/* 3964 */ lb     $t6, 0x272($s0)
/* 3968 */ lw     $a0, 0x20($sp)
/* 396C */ beql   $t6, $zero, .L3994
/* 3970 */ mtc1   $zero, $f4
/* 3974 */ lw     $t9, GOT_objSetAnim($gp)
/* 3978 */ addiu  $a1, $zero, 0x124
/* 397C */ addiu  $a2, $zero, 0x0
/* 3980 */ jalr   $t9
/* 3984 */ or     $a3, $zero, $zero
/* 3988 */ lw     $gp, 0x18($sp)
/* 398C */ sb     $zero, 0x33A($s0)
/* 3990 */ mtc1   $zero, $f4
.L3994:
/* 3994 */ mtc1   $zero, $f6
/* 3998 */ lw     $at, GOT_ro($gp)
/* 399C */ addiu  $t7, $zero, 0x1
/* 39A0 */ sb     $t7, 0x341($s0)
/* 39A4 */ swc1   $f4, 0x278($s0)
/* 39A8 */ swc1   $f6, 0x27C($s0)
/* 39AC */ lwc1   $f8, %lo(ro_6C)($at)
/* 39B0 */ lw     $t8, GOT_gDLL_objfsa($gp)
/* 39B4 */ or     $a1, $s0, $zero
/* 39B8 */ swc1   $f8, 0x298($s0)
/* 39BC */ lw     $t8, 0x0($t8)
/* 39C0 */ lw     $a2, 0x28($sp)
/* 39C4 */ lw     $a0, 0x20($sp)
/* 39C8 */ lw     $t9, 0x0($t8)
/* 39CC */ addiu  $a3, $zero, 0x8
/* 39D0 */ lw     $t9, 0x30($t9)  # gDLL_objfsa[11]
/* 39D4 */ jalr   $t9
/* 39D8 */ nop
/* 39DC */ lw     $gp, 0x18($sp)
/* 39E0 */ lw     $a0, 0x20($sp)
/* 39E4 */ or     $a1, $s0, $zero
/* 39E8 */ lw     $t0, GOT_gDLL_objfsa($gp)
/* 39EC */ lw     $a2, 0x28($sp)
/* 39F0 */ or     $a3, $zero, $zero
/* 39F4 */ lw     $t0, 0x0($t0)
/* 39F8 */ lw     $t1, 0x0($t0)
/* 39FC */ lw     $t9, 0x20($t1)  # gDLL_objfsa[7]
/* 3A00 */ jalr   $t9
/* 3A04 */ nop
/* 3A08 */ lw     $gp, 0x18($sp)
/* 3A0C */ or     $v0, $zero, $zero
/* 3A10 */ lw     $ra, 0x1C($sp)
/* 3A14 */ lw     $s0, 0x14($sp)
/* 3A18 */ addiu  $sp, $sp, 0x20
/* 3A1C */ jr     $ra
/* 3A20 */ nop

# move state 16: attack kind 11, animation 0x106, the slowest of three
glabel ClubSharpClaw_moveStateHeavyAttack
/* 3A24 */ lui    $gp, 0x0
/* 3A28 */ ori    $gp, $gp, 0x0
/* 3A2C */ nop
/* 3A30 */ addiu  $sp, $sp, -0x30
/* 3A34 */ sw     $s1, 0x24($sp)
/* 3A38 */ sw     $s0, 0x20($sp)
/* 3A3C */ or     $s0, $a1, $zero
/* 3A40 */ or     $s1, $a0, $zero
/* 3A44 */ sw     $ra, 0x2C($sp)
/* 3A48 */ sw     $gp, 0x28($sp)
/* 3A4C */ sw     $a2, 0x38($sp)
/* 3A50 */ lw     $t9, GOT_objSetAttack($gp)
/* 3A54 */ or     $a0, $s1, $zero
/* 3A58 */ addiu  $a1, $zero, 0xB
/* 3A5C */ addiu  $a2, $zero, 0x1
/* 3A60 */ jalr   $t9
/* 3A64 */ addiu  $a3, $zero, -0x1
/* 3A68 */ lb     $t6, 0x272($s0)
/* 3A6C */ lw     $gp, 0x28($sp)
/* 3A70 */ or     $a0, $s1, $zero
/* 3A74 */ beqz   $t6, .L3A98
/* 3A78 */ addiu  $a1, $zero, 0x106
/* 3A7C */ lw     $t9, GOT_objSetAnim($gp)
/* 3A80 */ lui    $a2, 0x3E75
/* 3A84 */ ori    $a2, $a2, 0xC28F
/* 3A88 */ jalr   $t9
/* 3A8C */ or     $a3, $zero, $zero
/* 3A90 */ lw     $gp, 0x28($sp)
/* 3A94 */ sb     $zero, 0x33A($s0)
.L3A98:
/* 3A98 */ lw     $t9, GOT_mathRnd($gp)
/* 3A9C */ or     $a0, $zero, $zero
/* 3AA0 */ addiu  $a1, $zero, 0x2
/* 3AA4 */ jalr   $t9
/* 3AA8 */ nop
/* 3AAC */ lw     $gp, 0x28($sp)
/* 3AB0 */ or     $a0, $s1, $zero
/* 3AB4 */ or     $a1, $s0, $zero
/* 3AB8 */ lw     $t8, GOT_gDLL_objfsa($gp)
/* 3ABC */ lw     $t7, GOT_data($gp)
/* 3AC0 */ or     $a2, $zero, $zero
/* 3AC4 */ lw     $t8, 0x0($t8)
/* 3AC8 */ addiu  $t7, $t7, %lo(data_E4)
/* 3ACC */ sw     $t7, 0x10($sp)
/* 3AD0 */ lw     $t9, 0x0($t8)
/* 3AD4 */ or     $a3, $v0, $zero
/* 3AD8 */ lw     $t9, 0x34($t9)  # gDLL_objfsa[12]
/* 3ADC */ jalr   $t9
/* 3AE0 */ nop
/* 3AE4 */ lw     $gp, 0x28($sp)
/* 3AE8 */ or     $a0, $s1, $zero
/* 3AEC */ or     $a1, $s0, $zero
/* 3AF0 */ lw     $t1, GOT_gDLL_objfsa($gp)
/* 3AF4 */ lw     $t0, GOT_data($gp)
/* 3AF8 */ addiu  $a2, $zero, 0x6
/* 3AFC */ lw     $t1, 0x0($t1)
/* 3B00 */ addiu  $t0, $t0, %lo(data_FC)
/* 3B04 */ sw     $t0, 0x10($sp)
/* 3B08 */ lw     $t2, 0x0($t1)
/* 3B0C */ or     $a3, $zero, $zero
/* 3B10 */ lw     $t9, 0x34($t2)  # gDLL_objfsa[12]
/* 3B14 */ jalr   $t9
/* 3B18 */ nop
/* 3B1C */ lw     $gp, 0x28($sp)
/* 3B20 */ mtc1   $zero, $f0
/* 3B24 */ addiu  $t3, $zero, 0x1
/* 3B28 */ lw     $at, GOT_ro($gp)
/* 3B2C */ sb     $t3, 0x341($s0)
/* 3B30 */ swc1   $f0, 0x278($s0)
/* 3B34 */ swc1   $f0, 0x27C($s0)
/* 3B38 */ lwc1   $f4, %lo(ro_70)($at)
/* 3B3C */ lw     $t4, GOT_gDLL_objfsa($gp)
/* 3B40 */ or     $a0, $s1, $zero
/* 3B44 */ swc1   $f4, 0x298($s0)
/* 3B48 */ lw     $t4, 0x0($t4)
/* 3B4C */ lw     $a2, 0x38($sp)
/* 3B50 */ or     $a1, $s0, $zero
/* 3B54 */ lw     $t5, 0x0($t4)
/* 3B58 */ or     $a3, $zero, $zero
/* 3B5C */ lw     $t9, 0x20($t5)  # gDLL_objfsa[7]
/* 3B60 */ jalr   $t9
/* 3B64 */ nop
/* 3B68 */ lw     $gp, 0x28($sp)
/* 3B6C */ or     $v0, $zero, $zero
/* 3B70 */ lw     $ra, 0x2C($sp)
/* 3B74 */ lw     $s0, 0x20($sp)
/* 3B78 */ lw     $s1, 0x24($sp)
/* 3B7C */ jr     $ra
/* 3B80 */ addiu  $sp, $sp, 0x30

# move state 17: attack kind 10, animation 0x107
glabel ClubSharpClaw_moveStateAttackA
/* 3B84 */ lui    $gp, 0x0
/* 3B88 */ ori    $gp, $gp, 0x0
/* 3B8C */ nop
/* 3B90 */ addiu  $sp, $sp, -0x30
/* 3B94 */ sw     $s1, 0x24($sp)
/* 3B98 */ sw     $s0, 0x20($sp)
/* 3B9C */ or     $s0, $a1, $zero
/* 3BA0 */ or     $s1, $a0, $zero
/* 3BA4 */ sw     $ra, 0x2C($sp)
/* 3BA8 */ sw     $gp, 0x28($sp)
/* 3BAC */ sw     $a2, 0x38($sp)
/* 3BB0 */ lw     $t9, GOT_objSetAttack($gp)
/* 3BB4 */ or     $a0, $s1, $zero
/* 3BB8 */ addiu  $a1, $zero, 0xA
/* 3BBC */ addiu  $a2, $zero, 0x1
/* 3BC0 */ jalr   $t9
/* 3BC4 */ addiu  $a3, $zero, -0x1
/* 3BC8 */ lb     $t6, 0x272($s0)
/* 3BCC */ lw     $gp, 0x28($sp)
/* 3BD0 */ or     $a0, $s1, $zero
/* 3BD4 */ beqz   $t6, .L3BF8
/* 3BD8 */ nop
/* 3BDC */ lw     $t9, GOT_objSetAnim($gp)
/* 3BE0 */ addiu  $a1, $zero, 0x107
/* 3BE4 */ addiu  $a2, $zero, 0x0
/* 3BE8 */ jalr   $t9
/* 3BEC */ or     $a3, $zero, $zero
/* 3BF0 */ lw     $gp, 0x28($sp)
/* 3BF4 */ sb     $zero, 0x33A($s0)
.L3BF8:
/* 3BF8 */ lw     $t9, GOT_mathRnd($gp)
/* 3BFC */ or     $a0, $zero, $zero
/* 3C00 */ addiu  $a1, $zero, 0x2
/* 3C04 */ jalr   $t9
/* 3C08 */ nop
/* 3C0C */ lw     $gp, 0x28($sp)
/* 3C10 */ or     $a0, $s1, $zero
/* 3C14 */ or     $a1, $s0, $zero
/* 3C18 */ lw     $t8, GOT_gDLL_objfsa($gp)
/* 3C1C */ lw     $t7, GOT_data($gp)
/* 3C20 */ or     $a2, $zero, $zero
/* 3C24 */ lw     $t8, 0x0($t8)
/* 3C28 */ addiu  $t7, $t7, %lo(data_E4)
/* 3C2C */ sw     $t7, 0x10($sp)
/* 3C30 */ lw     $t9, 0x0($t8)
/* 3C34 */ or     $a3, $v0, $zero
/* 3C38 */ lw     $t9, 0x34($t9)  # gDLL_objfsa[12]
/* 3C3C */ jalr   $t9
/* 3C40 */ nop
/* 3C44 */ lw     $gp, 0x28($sp)
/* 3C48 */ or     $a0, $s1, $zero
/* 3C4C */ or     $a1, $s0, $zero
/* 3C50 */ lw     $t1, GOT_gDLL_objfsa($gp)
/* 3C54 */ lw     $t0, GOT_data($gp)
/* 3C58 */ addiu  $a2, $zero, 0x6
/* 3C5C */ lw     $t1, 0x0($t1)
/* 3C60 */ addiu  $t0, $t0, %lo(data_FC)
/* 3C64 */ sw     $t0, 0x10($sp)
/* 3C68 */ lw     $t2, 0x0($t1)
/* 3C6C */ addiu  $a3, $zero, 0x2
/* 3C70 */ lw     $t9, 0x34($t2)  # gDLL_objfsa[12]
/* 3C74 */ jalr   $t9
/* 3C78 */ nop
/* 3C7C */ lw     $gp, 0x28($sp)
/* 3C80 */ mtc1   $zero, $f4
/* 3C84 */ mtc1   $zero, $f6
/* 3C88 */ lw     $at, GOT_ro($gp)
/* 3C8C */ addiu  $t3, $zero, 0x1
/* 3C90 */ sb     $t3, 0x341($s0)
/* 3C94 */ swc1   $f4, 0x278($s0)
/* 3C98 */ swc1   $f6, 0x27C($s0)
/* 3C9C */ lwc1   $f8, %lo(ro_74)($at)
/* 3CA0 */ lw     $t4, GOT_gDLL_objfsa($gp)
/* 3CA4 */ or     $a0, $s1, $zero
/* 3CA8 */ swc1   $f8, 0x298($s0)
/* 3CAC */ lw     $t4, 0x0($t4)
/* 3CB0 */ lw     $a2, 0x38($sp)
/* 3CB4 */ or     $a1, $s0, $zero
/* 3CB8 */ lw     $t5, 0x0($t4)
/* 3CBC */ or     $a3, $zero, $zero
/* 3CC0 */ lw     $t9, 0x20($t5)  # gDLL_objfsa[7]
/* 3CC4 */ jalr   $t9
/* 3CC8 */ nop
/* 3CCC */ lw     $gp, 0x28($sp)
/* 3CD0 */ or     $v0, $zero, $zero
/* 3CD4 */ lw     $ra, 0x2C($sp)
/* 3CD8 */ lw     $s0, 0x20($sp)
/* 3CDC */ lw     $s1, 0x24($sp)
/* 3CE0 */ jr     $ra
/* 3CE4 */ addiu  $sp, $sp, 0x30

# move state 18: attack kind 10, animation 0x108
glabel ClubSharpClaw_moveStateAttackB
/* 3CE8 */ lui    $gp, 0x0
/* 3CEC */ ori    $gp, $gp, 0x0
/* 3CF0 */ nop
/* 3CF4 */ addiu  $sp, $sp, -0x30
/* 3CF8 */ sw     $s1, 0x24($sp)
/* 3CFC */ sw     $s0, 0x20($sp)
/* 3D00 */ or     $s0, $a1, $zero
/* 3D04 */ or     $s1, $a0, $zero
/* 3D08 */ sw     $ra, 0x2C($sp)
/* 3D0C */ sw     $gp, 0x28($sp)
/* 3D10 */ sw     $a2, 0x38($sp)
/* 3D14 */ lw     $t9, GOT_objSetAttack($gp)
/* 3D18 */ or     $a0, $s1, $zero
/* 3D1C */ addiu  $a1, $zero, 0xA
/* 3D20 */ addiu  $a2, $zero, 0x1
/* 3D24 */ jalr   $t9
/* 3D28 */ addiu  $a3, $zero, -0x1
/* 3D2C */ lb     $t6, 0x272($s0)
/* 3D30 */ lw     $gp, 0x28($sp)
/* 3D34 */ or     $a0, $s1, $zero
/* 3D38 */ beqz   $t6, .L3D5C
/* 3D3C */ nop
/* 3D40 */ lw     $t9, GOT_objSetAnim($gp)
/* 3D44 */ addiu  $a1, $zero, 0x108
/* 3D48 */ addiu  $a2, $zero, 0x0
/* 3D4C */ jalr   $t9
/* 3D50 */ or     $a3, $zero, $zero
/* 3D54 */ lw     $gp, 0x28($sp)
/* 3D58 */ sb     $zero, 0x33A($s0)
.L3D5C:
/* 3D5C */ lw     $t9, GOT_mathRnd($gp)
/* 3D60 */ or     $a0, $zero, $zero
/* 3D64 */ addiu  $a1, $zero, 0x2
/* 3D68 */ jalr   $t9
/* 3D6C */ nop
/* 3D70 */ lw     $gp, 0x28($sp)
/* 3D74 */ or     $a0, $s1, $zero
/* 3D78 */ or     $a1, $s0, $zero
/* 3D7C */ lw     $t8, GOT_gDLL_objfsa($gp)
/* 3D80 */ lw     $t7, GOT_data($gp)
/* 3D84 */ or     $a2, $zero, $zero
/* 3D88 */ lw     $t8, 0x0($t8)
/* 3D8C */ addiu  $t7, $t7, %lo(data_E4)
/* 3D90 */ sw     $t7, 0x10($sp)
/* 3D94 */ lw     $t9, 0x0($t8)
/* 3D98 */ or     $a3, $v0, $zero
/* 3D9C */ lw     $t9, 0x34($t9)  # gDLL_objfsa[12]
/* 3DA0 */ jalr   $t9
/* 3DA4 */ nop
/* 3DA8 */ lw     $gp, 0x28($sp)
/* 3DAC */ or     $a0, $s1, $zero
/* 3DB0 */ or     $a1, $s0, $zero
/* 3DB4 */ lw     $t1, GOT_gDLL_objfsa($gp)
/* 3DB8 */ lw     $t0, GOT_data($gp)
/* 3DBC */ addiu  $a2, $zero, 0x6
/* 3DC0 */ lw     $t1, 0x0($t1)
/* 3DC4 */ addiu  $t0, $t0, %lo(data_FC)
/* 3DC8 */ sw     $t0, 0x10($sp)
/* 3DCC */ lw     $t2, 0x0($t1)
/* 3DD0 */ addiu  $a3, $zero, 0x3
/* 3DD4 */ lw     $t9, 0x34($t2)  # gDLL_objfsa[12]
/* 3DD8 */ jalr   $t9
/* 3DDC */ nop
/* 3DE0 */ lw     $gp, 0x28($sp)
/* 3DE4 */ mtc1   $zero, $f4
/* 3DE8 */ mtc1   $zero, $f6
/* 3DEC */ lw     $at, GOT_ro($gp)
/* 3DF0 */ addiu  $t3, $zero, 0x1
/* 3DF4 */ sb     $t3, 0x341($s0)
/* 3DF8 */ swc1   $f4, 0x278($s0)
/* 3DFC */ swc1   $f6, 0x27C($s0)
/* 3E00 */ lwc1   $f8, %lo(ro_78)($at)
/* 3E04 */ lw     $t4, GOT_gDLL_objfsa($gp)
/* 3E08 */ or     $a0, $s1, $zero
/* 3E0C */ swc1   $f8, 0x298($s0)
/* 3E10 */ lw     $t4, 0x0($t4)
/* 3E14 */ lw     $a2, 0x38($sp)
/* 3E18 */ or     $a1, $s0, $zero
/* 3E1C */ lw     $t5, 0x0($t4)
/* 3E20 */ or     $a3, $zero, $zero
/* 3E24 */ lw     $t9, 0x20($t5)  # gDLL_objfsa[7]
/* 3E28 */ jalr   $t9
/* 3E2C */ nop
/* 3E30 */ lw     $gp, 0x28($sp)
/* 3E34 */ or     $v0, $zero, $zero
/* 3E38 */ lw     $ra, 0x2C($sp)
/* 3E3C */ lw     $s0, 0x20($sp)
/* 3E40 */ lw     $s1, 0x24($sp)
/* 3E44 */ jr     $ra
/* 3E48 */ addiu  $sp, $sp, 0x30

# move state 19: animation by the part that was hit
glabel ClubSharpClaw_moveStateHurt
/* 3E4C */ lui    $gp, 0x0
/* 3E50 */ ori    $gp, $gp, 0x0
/* 3E54 */ nop
/* 3E58 */ addiu  $sp, $sp, -0x20
/* 3E5C */ sw     $s0, 0x14($sp)
/* 3E60 */ or     $s0, $a1, $zero
/* 3E64 */ sw     $ra, 0x1C($sp)
/* 3E68 */ sw     $gp, 0x18($sp)
/* 3E6C */ sw     $a2, 0x28($sp)
/* 3E70 */ lb     $t6, 0x272($s0)
/* 3E74 */ lw     $v0, 0xB8($a0)
/* 3E78 */ beqz   $t6, .L3EB8
/* 3E7C */ nop
/* 3E80 */ lb     $t7, 0x3F0($v0)
/* 3E84 */ lw     $t9, GOT_data($gp)
/* 3E88 */ addiu  $a2, $zero, 0x0
/* 3E8C */ sll    $t8, $t7, 2
/* 3E90 */ addiu  $t9, $t9, %lo(data_70)
/* 3E94 */ addu   $t0, $t8, $t9
/* 3E98 */ lw     $t9, GOT_objSetAnim($gp)
/* 3E9C */ lw     $a1, 0x0($t0)
/* 3EA0 */ sw     $a0, 0x20($sp)
/* 3EA4 */ jalr   $t9
/* 3EA8 */ or     $a3, $zero, $zero
/* 3EAC */ lw     $gp, 0x18($sp)
/* 3EB0 */ lw     $a0, 0x20($sp)
/* 3EB4 */ sb     $zero, 0x33A($s0)
.L3EB8:
/* 3EB8 */ lw     $at, GOT_ro($gp)
/* 3EBC */ addiu  $t1, $zero, 0x3
/* 3EC0 */ sb     $t1, 0x341($s0)
/* 3EC4 */ mtc1   $zero, $f6
/* 3EC8 */ mtc1   $zero, $f8
/* 3ECC */ lwc1   $f4, %lo(ro_7C)($at)
/* 3ED0 */ lw     $t2, GOT_gDLL_objfsa($gp)
/* 3ED4 */ swc1   $f6, 0x278($s0)
/* 3ED8 */ swc1   $f4, 0x298($s0)
/* 3EDC */ swc1   $f8, 0x27C($s0)
/* 3EE0 */ lw     $t2, 0x0($t2)
/* 3EE4 */ lw     $a2, 0x28($sp)
/* 3EE8 */ or     $a1, $s0, $zero
/* 3EEC */ lw     $t3, 0x0($t2)
/* 3EF0 */ or     $a3, $zero, $zero
/* 3EF4 */ lw     $t9, 0x20($t3)  # gDLL_objfsa[7]
/* 3EF8 */ jalr   $t9
/* 3EFC */ nop
/* 3F00 */ lw     $gp, 0x18($sp)
/* 3F04 */ or     $v0, $zero, $zero
/* 3F08 */ lw     $ra, 0x1C($sp)
/* 3F0C */ lw     $s0, 0x14($sp)
/* 3F10 */ addiu  $sp, $sp, 0x20
/* 3F14 */ jr     $ra
/* 3F18 */ nop

# move state 20: all speeds and the animation speed 0
glabel ClubSharpClaw_moveStateFrozen
/* 3F1C */ lui    $gp, 0x0
/* 3F20 */ ori    $gp, $gp, 0x0
/* 3F24 */ nop
/* 3F28 */ mtc1   $zero, $f0
/* 3F2C */ sw     $a0, 0x0($sp)
/* 3F30 */ sw     $a2, 0x8($sp)
/* 3F34 */ swc1   $f0, 0x298($a1)
/* 3F38 */ swc1   $f0, 0x278($a1)
/* 3F3C */ swc1   $f0, 0x27C($a1)
/* 3F40 */ or     $v0, $zero, $zero
/* 3F44 */ jr     $ra
/* 3F48 */ nop

# move state 21: animation 0x12A; state 7 follows it with getting up
glabel ClubSharpClaw_moveStateKnockedDown
/* 3F4C */ lui    $gp, 0x0
/* 3F50 */ ori    $gp, $gp, 0x0
/* 3F54 */ nop
/* 3F58 */ addiu  $sp, $sp, -0x20
/* 3F5C */ sw     $s0, 0x14($sp)
/* 3F60 */ or     $s0, $a1, $zero
/* 3F64 */ sw     $ra, 0x1C($sp)
/* 3F68 */ sw     $gp, 0x18($sp)
/* 3F6C */ sw     $a0, 0x20($sp)
/* 3F70 */ sw     $a2, 0x28($sp)
/* 3F74 */ lb     $t6, 0x272($s0)
/* 3F78 */ lw     $a0, 0x20($sp)
/* 3F7C */ beqz   $t6, .L3FA0
/* 3F80 */ nop
/* 3F84 */ lw     $t9, GOT_objSetAnim($gp)
/* 3F88 */ addiu  $a1, $zero, 0x12A
/* 3F8C */ addiu  $a2, $zero, 0x0
/* 3F90 */ jalr   $t9
/* 3F94 */ or     $a3, $zero, $zero
/* 3F98 */ lw     $gp, 0x18($sp)
/* 3F9C */ sb     $zero, 0x33A($s0)
.L3FA0:
/* 3FA0 */ lw     $at, GOT_ro($gp)
/* 3FA4 */ addiu  $t7, $zero, 0x3
/* 3FA8 */ sb     $t7, 0x341($s0)
/* 3FAC */ mtc1   $zero, $f6
/* 3FB0 */ mtc1   $zero, $f8
/* 3FB4 */ lwc1   $f4, %lo(ro_80)($at)
/* 3FB8 */ lw     $t8, GOT_gDLL_objfsa($gp)
/* 3FBC */ swc1   $f6, 0x278($s0)
/* 3FC0 */ swc1   $f4, 0x298($s0)
/* 3FC4 */ swc1   $f8, 0x27C($s0)
/* 3FC8 */ lw     $t8, 0x0($t8)
/* 3FCC */ lw     $a2, 0x28($sp)
/* 3FD0 */ lw     $a0, 0x20($sp)
/* 3FD4 */ lw     $t9, 0x0($t8)
/* 3FD8 */ or     $a1, $s0, $zero
/* 3FDC */ addiu  $a3, $zero, 0x3
/* 3FE0 */ lw     $t9, 0x20($t9)  # gDLL_objfsa[7]
/* 3FE4 */ jalr   $t9
/* 3FE8 */ nop
/* 3FEC */ lw     $gp, 0x18($sp)
/* 3FF0 */ or     $v0, $zero, $zero
/* 3FF4 */ lw     $ra, 0x1C($sp)
/* 3FF8 */ lw     $s0, 0x14($sp)
/* 3FFC */ addiu  $sp, $sp, 0x20
/* 4000 */ jr     $ra
/* 4004 */ nop

# move state 22: animation 0x12B after being knocked down
glabel ClubSharpClaw_moveStateGetUp
/* 4008 */ lui    $gp, 0x0
/* 400C */ ori    $gp, $gp, 0x0
/* 4010 */ nop
/* 4014 */ addiu  $sp, $sp, -0x20
/* 4018 */ sw     $s0, 0x14($sp)
/* 401C */ or     $s0, $a1, $zero
/* 4020 */ sw     $ra, 0x1C($sp)
/* 4024 */ sw     $gp, 0x18($sp)
/* 4028 */ sw     $a0, 0x20($sp)
/* 402C */ sw     $a2, 0x28($sp)
/* 4030 */ lb     $t6, 0x272($s0)
/* 4034 */ lw     $a0, 0x20($sp)
/* 4038 */ beqz   $t6, .L405C
/* 403C */ nop
/* 4040 */ lw     $t9, GOT_objSetAnim($gp)
/* 4044 */ addiu  $a1, $zero, 0x12B
/* 4048 */ addiu  $a2, $zero, 0x0
/* 404C */ jalr   $t9
/* 4050 */ or     $a3, $zero, $zero
/* 4054 */ lw     $gp, 0x18($sp)
/* 4058 */ sb     $zero, 0x33A($s0)
.L405C:
/* 405C */ lw     $at, GOT_ro($gp)
/* 4060 */ addiu  $t7, $zero, 0x3
/* 4064 */ sb     $t7, 0x341($s0)
/* 4068 */ mtc1   $zero, $f6
/* 406C */ mtc1   $zero, $f8
/* 4070 */ lwc1   $f4, %lo(ro_84)($at)
/* 4074 */ lw     $t8, GOT_gDLL_objfsa($gp)
/* 4078 */ swc1   $f6, 0x278($s0)
/* 407C */ swc1   $f4, 0x298($s0)
/* 4080 */ swc1   $f8, 0x27C($s0)
/* 4084 */ lw     $t8, 0x0($t8)
/* 4088 */ lw     $a2, 0x28($sp)
/* 408C */ lw     $a0, 0x20($sp)
/* 4090 */ lw     $t9, 0x0($t8)
/* 4094 */ or     $a1, $s0, $zero
/* 4098 */ addiu  $a3, $zero, 0x3
/* 409C */ lw     $t9, 0x20($t9)  # gDLL_objfsa[7]
/* 40A0 */ jalr   $t9
/* 40A4 */ nop
/* 40A8 */ lw     $gp, 0x18($sp)
/* 40AC */ or     $v0, $zero, $zero
/* 40B0 */ lw     $ra, 0x1C($sp)
/* 40B4 */ lw     $s0, 0x14($sp)
/* 40B8 */ addiu  $sp, $sp, 0x20
/* 40BC */ jr     $ra
/* 40C0 */ nop

# move state 23: animation 0x101, two sounds, drops the item at 30%
glabel ClubSharpClaw_moveStateDie
/* 40C4 */ lui    $gp, 0x0
/* 40C8 */ ori    $gp, $gp, 0x0
/* 40CC */ nop
/* 40D0 */ addiu  $sp, $sp, -0x40
/* 40D4 */ sw     $s1, 0x2C($sp)
/* 40D8 */ sw     $s0, 0x28($sp)
/* 40DC */ mtc1   $zero, $f0
/* 40E0 */ or     $s0, $a1, $zero
/* 40E4 */ or     $s1, $a0, $zero
/* 40E8 */ sw     $ra, 0x34($sp)
/* 40EC */ sw     $gp, 0x30($sp)
/* 40F0 */ sw     $a2, 0x48($sp)
/* 40F4 */ lw     $at, GOT_ro($gp)
/* 40F8 */ addiu  $t6, $zero, 0x3
/* 40FC */ lb     $t7, 0x272($s0)
/* 4100 */ sb     $t6, 0x341($s0)
/* 4104 */ lwc1   $f4, %lo(ro_88)($at)
/* 4108 */ swc1   $f0, 0x278($s0)
/* 410C */ swc1   $f0, 0x27C($s0)
/* 4110 */ beqz   $t7, .L4138
/* 4114 */ swc1   $f4, 0x298($s0)
/* 4118 */ lw     $t9, GOT_objSetAnim($gp)
/* 411C */ mfc1   $a2, $f0
/* 4120 */ or     $a0, $s1, $zero
/* 4124 */ addiu  $a1, $zero, 0x101
/* 4128 */ jalr   $t9
/* 412C */ or     $a3, $zero, $zero
/* 4130 */ lw     $gp, 0x30($sp)
/* 4134 */ sb     $zero, 0x33A($s0)
.L4138:
/* 4138 */ lbu    $v0, 0x34A($s0)
/* 413C */ andi   $t8, $v0, 0x1
/* 4140 */ bnel   $t8, $zero, .L4194
/* 4144 */ andi   $t3, $v0, 0x2
/* 4148 */ lw     $t9, GOT_gDLL_amsfx($gp)
/* 414C */ sw     $zero, 0x10($sp)
/* 4150 */ sw     $zero, 0x14($sp)
/* 4154 */ lw     $t9, 0x0($t9)
/* 4158 */ sw     $zero, 0x18($sp)
/* 415C */ or     $a0, $s1, $zero
/* 4160 */ lw     $t0, 0x0($t9)
/* 4164 */ addiu  $a1, $zero, 0xB21
/* 4168 */ addiu  $a2, $zero, 0x7F
/* 416C */ lw     $t9, 0xC($t0)  # gDLL_amsfx[2]
/* 4170 */ or     $a3, $zero, $zero
/* 4174 */ jalr   $t9
/* 4178 */ nop
/* 417C */ lbu    $t1, 0x34A($s0)
/* 4180 */ lw     $gp, 0x30($sp)
/* 4184 */ ori    $t2, $t1, 0x1
/* 4188 */ sb     $t2, 0x34A($s0)
/* 418C */ andi   $v0, $t2, 0xFF
/* 4190 */ andi   $t3, $v0, 0x2
.L4194:
/* 4194 */ bnel   $t3, $zero, .L4238
/* 4198 */ or     $v0, $zero, $zero
/* 419C */ lw     $at, GOT_ro($gp)
/* 41A0 */ lwc1   $f8, 0x98($s1)
/* 41A4 */ lwc1   $f6, %lo(ro_8C)($at)
/* 41A8 */ c.lt.s $f6, $f8
/* 41AC */ nop
/* 41B0 */ bc1fl  .L4238
/* 41B4 */ or     $v0, $zero, $zero
/* 41B8 */ lw     $t5, GOT_gDLL_amsfx($gp)
/* 41BC */ lw     $t4, 0xB8($s1)
/* 41C0 */ sw     $zero, 0x18($sp)
/* 41C4 */ lw     $t5, 0x0($t5)
/* 41C8 */ sw     $zero, 0x14($sp)
/* 41CC */ sw     $zero, 0x10($sp)
/* 41D0 */ sw     $t4, 0x3C($sp)
/* 41D4 */ lw     $t6, 0x0($t5)
/* 41D8 */ or     $a0, $s1, $zero
/* 41DC */ addiu  $a1, $zero, 0xB1F
/* 41E0 */ lw     $t9, 0xC($t6)  # gDLL_amsfx[2]
/* 41E4 */ addiu  $a2, $zero, 0x7F
/* 41E8 */ or     $a3, $zero, $zero
/* 41EC */ jalr   $t9
/* 41F0 */ nop
/* 41F4 */ lw     $gp, 0x30($sp)
/* 41F8 */ lbu    $t7, 0x34A($s0)
/* 41FC */ or     $a0, $s1, $zero
/* 4200 */ lw     $t1, GOT_gDLL_baddiecontrol($gp)
/* 4204 */ ori    $t8, $t7, 0x2
/* 4208 */ sb     $t8, 0x34A($s0)
/* 420C */ lw     $t1, 0x0($t1)
/* 4210 */ lw     $t0, 0x3C($sp)
/* 4214 */ addiu  $a2, $zero, -0x1
/* 4218 */ lw     $t2, 0x0($t1)
/* 421C */ or     $a3, $zero, $zero
/* 4220 */ lh     $a1, 0x3E0($t0)
/* 4224 */ lw     $t9, 0x4C($t2)  # gDLL_baddiecontrol[18]
/* 4228 */ jalr   $t9
/* 422C */ nop
/* 4230 */ lw     $gp, 0x30($sp)
/* 4234 */ or     $v0, $zero, $zero
.L4238:
/* 4238 */ lw     $ra, 0x34($sp)
/* 423C */ lw     $s0, 0x28($sp)
/* 4240 */ lw     $s1, 0x2C($sp)
/* 4244 */ jr     $ra
/* 4248 */ addiu  $sp, $sp, 0x40

# move state 24: comes back with sound, particle flag 0x100 and full visibility
glabel ClubSharpClaw_moveStateAppear
/* 424C */ lui    $gp, 0x0
/* 4250 */ ori    $gp, $gp, 0x0
/* 4254 */ nop
/* 4258 */ addiu  $sp, $sp, -0x38
/* 425C */ sw     $s0, 0x24($sp)
/* 4260 */ mtc1   $zero, $f0
/* 4264 */ or     $s0, $a1, $zero
/* 4268 */ sw     $ra, 0x2C($sp)
/* 426C */ sw     $gp, 0x28($sp)
/* 4270 */ sw     $a2, 0x40($sp)
/* 4274 */ lw     $at, GOT_ro($gp)
/* 4278 */ lw     $v0, 0xB8($a0)
/* 427C */ lb     $t6, 0x272($s0)
/* 4280 */ sb     $zero, 0x341($s0)
/* 4284 */ lwc1   $f4, %lo(ro_90)($at)
/* 4288 */ swc1   $f0, 0x278($s0)
/* 428C */ swc1   $f0, 0x27C($s0)
/* 4290 */ beqz   $t6, .L4314
/* 4294 */ swc1   $f4, 0x298($s0)
/* 4298 */ lw     $t7, GOT_gDLL_amsfx($gp)
/* 429C */ sw     $zero, 0x10($sp)
/* 42A0 */ sw     $zero, 0x14($sp)
/* 42A4 */ lw     $t7, 0x0($t7)
/* 42A8 */ sw     $zero, 0x18($sp)
/* 42AC */ sw     $v0, 0x34($sp)
/* 42B0 */ sw     $a0, 0x38($sp)
/* 42B4 */ lw     $t8, 0x0($t7)
/* 42B8 */ addiu  $a1, $zero, 0xB20
/* 42BC */ addiu  $a2, $zero, 0x7F
/* 42C0 */ lw     $t9, 0xC($t8)  # gDLL_amsfx[2]
/* 42C4 */ or     $a3, $zero, $zero
/* 42C8 */ jalr   $t9
/* 42CC */ nop
/* 42D0 */ lw     $gp, 0x28($sp)
/* 42D4 */ mtc1   $zero, $f0
/* 42D8 */ lw     $a0, 0x38($sp)
/* 42DC */ lw     $t9, GOT_objSetAnim($gp)
/* 42E0 */ mfc1   $a2, $f0
/* 42E4 */ addiu  $a1, $zero, 0x12B
/* 42E8 */ jalr   $t9
/* 42EC */ addiu  $a3, $zero, 0x10
/* 42F0 */ lw     $v0, 0x34($sp)
/* 42F4 */ lw     $gp, 0x28($sp)
/* 42F8 */ sb     $zero, 0x33A($s0)
/* 42FC */ lw     $t1, 0x38($sp)
/* 4300 */ addiu  $t0, $zero, 0xFF
/* 4304 */ sb     $t0, 0x36($t1)
/* 4308 */ lhu    $t2, 0x3B2($v0)
/* 430C */ ori    $t3, $t2, 0x100
/* 4310 */ sh     $t3, 0x3B2($v0)
.L4314:
/* 4314 */ lb     $t4, 0x33A($s0)
/* 4318 */ lw     $ra, 0x2C($sp)
/* 431C */ or     $v0, $zero, $zero
/* 4320 */ beqz   $t4, .L4330
/* 4324 */ nop
/* 4328 */ b      .L4330
/* 432C */ addiu  $v0, $zero, 0x1
.L4330:
/* 4330 */ lw     $s0, 0x24($sp)
/* 4334 */ jr     $ra
/* 4338 */ addiu  $sp, $sp, 0x38

# state 0: turns to the target, after 4 ticks goes to state 3
glabel ClubSharpClaw_stateNotice
/* 433C */ lui    $gp, 0x0
/* 4340 */ ori    $gp, $gp, 0x0
/* 4344 */ nop
/* 4348 */ addiu  $sp, $sp, -0x20
/* 434C */ sw     $ra, 0x1C($sp)
/* 4350 */ sw     $gp, 0x18($sp)
/* 4354 */ sw     $a0, 0x20($sp)
/* 4358 */ sw     $a2, 0x28($sp)
/* 435C */ lw     $t6, 0x2C8($a1)
/* 4360 */ lui    $at, 0x4080
/* 4364 */ beql   $t6, $zero, .L43F8
/* 4368 */ or     $v0, $zero, $zero
/* 436C */ mtc1   $at, $f4
/* 4370 */ lw     $at, GOT_D_8008C958($gp)
/* 4374 */ lh     $t7, 0x322($a1)
/* 4378 */ lwc1   $f6, 0x0($at)
/* 437C */ mtc1   $t7, $f10
/* 4380 */ mul.s  $f8, $f4, $f6
/* 4384 */ cvt.s.w $f16, $f10
/* 4388 */ c.lt.s $f8, $f16
/* 438C */ nop
/* 4390 */ bc1f   .L43A0
/* 4394 */ nop
/* 4398 */ b      .L43F8
/* 439C */ addiu  $v0, $zero, 0x4
.L43A0:
/* 43A0 */ lw     $t8, GOT_gDLL_objfsa($gp)
/* 43A4 */ sw     $a1, 0x24($sp)
/* 43A8 */ lw     $a0, 0x20($sp)
/* 43AC */ lw     $t8, 0x0($t8)
/* 43B0 */ addiu  $a2, $zero, 0x1
/* 43B4 */ lw     $t9, 0x0($t8)
/* 43B8 */ lw     $t9, 0x14($t9)  # gDLL_objfsa[4]
/* 43BC */ jalr   $t9
/* 43C0 */ nop
/* 43C4 */ lw     $gp, 0x18($sp)
/* 43C8 */ lw     $a1, 0x24($sp)
/* 43CC */ lw     $a0, 0x20($sp)
/* 43D0 */ lw     $t0, GOT_gDLL_objfsa($gp)
/* 43D4 */ lw     $a2, 0x28($sp)
/* 43D8 */ addiu  $a3, $zero, 0x4
/* 43DC */ lw     $t0, 0x0($t0)
/* 43E0 */ lw     $t1, 0x0($t0)
/* 43E4 */ lw     $t9, 0x30($t1)  # gDLL_objfsa[11]
/* 43E8 */ jalr   $t9
/* 43EC */ nop
/* 43F0 */ lw     $gp, 0x18($sp)
/* 43F4 */ or     $v0, $zero, $zero
.L43F8:
/* 43F8 */ lw     $ra, 0x1C($sp)
/* 43FC */ addiu  $sp, $sp, 0x20
/* 4400 */ jr     $ra
/* 4404 */ nop

# state 1: runs move state 24, then state 0
glabel ClubSharpClaw_stateAppear
/* 4408 */ lui    $gp, 0x0
/* 440C */ ori    $gp, $gp, 0x0
/* 4410 */ nop
/* 4414 */ addiu  $sp, $sp, -0x20
/* 4418 */ sw     $ra, 0x1C($sp)
/* 441C */ sw     $gp, 0x18($sp)
/* 4420 */ sw     $a2, 0x28($sp)
/* 4424 */ lb     $t6, 0x273($a1)
/* 4428 */ beql   $t6, $zero, .L445C
/* 442C */ lb     $t0, 0x33A($a1)
/* 4430 */ lw     $t7, GOT_gDLL_objfsa($gp)
/* 4434 */ sw     $a1, 0x24($sp)
/* 4438 */ addiu  $a2, $zero, 0x18
/* 443C */ lw     $t7, 0x0($t7)
/* 4440 */ lw     $t8, 0x0($t7)
/* 4444 */ lw     $t9, 0x14($t8)  # gDLL_objfsa[4]
/* 4448 */ jalr   $t9
/* 444C */ nop
/* 4450 */ lw     $gp, 0x18($sp)
/* 4454 */ lw     $a1, 0x24($sp)
/* 4458 */ lb     $t0, 0x33A($a1)
.L445C:
/* 445C */ lw     $ra, 0x1C($sp)
/* 4460 */ or     $v0, $zero, $zero
/* 4464 */ beqz   $t0, .L4474
/* 4468 */ nop
/* 446C */ b      .L4474
/* 4470 */ addiu  $v0, $zero, 0x1
.L4474:
/* 4474 */ jr     $ra
/* 4478 */ addiu  $sp, $sp, 0x20

# state 2: empty, the work is done by updatePatrol
glabel ClubSharpClaw_statePatrol
/* 447C */ sw     $a0, 0x0($sp)
/* 4480 */ sw     $a1, 0x4($sp)
/* 4484 */ sw     $a2, 0x8($sp)
/* 4488 */ or     $v0, $zero, $zero
/* 448C */ jr     $ra
/* 4490 */ nop

# state 3: taunt or voice by placement flags 1 and 2, then state 4
glabel ClubSharpClaw_stateStartFight
/* 4494 */ lui    $gp, 0x0
/* 4498 */ ori    $gp, $gp, 0x0
/* 449C */ nop
/* 44A0 */ addiu  $sp, $sp, -0x30
/* 44A4 */ sw     $ra, 0x2C($sp)
/* 44A8 */ sw     $gp, 0x28($sp)
/* 44AC */ sw     $a2, 0x38($sp)
/* 44B0 */ lb     $t6, 0x273($a1)
/* 44B4 */ lw     $v0, 0xB8($a0)
/* 44B8 */ beql   $t6, $zero, .L4550
/* 44BC */ lb     $t3, 0x33A($a1)
/* 44C0 */ lbu    $v1, 0x3B0($v0)
/* 44C4 */ andi   $t7, $v1, 0x1
/* 44C8 */ beqz   $t7, .L44FC
/* 44CC */ andi   $t0, $v1, 0x2
/* 44D0 */ lw     $t8, GOT_gDLL_objfsa($gp)
/* 44D4 */ sw     $a1, 0x34($sp)
/* 44D8 */ addiu  $a2, $zero, 0xC
/* 44DC */ lw     $t8, 0x0($t8)
/* 44E0 */ lw     $t9, 0x0($t8)
/* 44E4 */ lw     $t9, 0x14($t9)  # gDLL_objfsa[4]
/* 44E8 */ jalr   $t9
/* 44EC */ nop
/* 44F0 */ lw     $gp, 0x28($sp)
/* 44F4 */ b      .L454C
/* 44F8 */ lw     $a1, 0x34($sp)
.L44FC:
/* 44FC */ beqz   $t0, .L4544
/* 4500 */ nop
/* 4504 */ lw     $t1, GOT_gDLL_amsfx($gp)
/* 4508 */ sw     $zero, 0x10($sp)
/* 450C */ sw     $zero, 0x14($sp)
/* 4510 */ lw     $t1, 0x0($t1)
/* 4514 */ sw     $zero, 0x18($sp)
/* 4518 */ lw     $a1, GOT_data($gp)
/* 451C */ lw     $t2, 0x0($t1)
/* 4520 */ addiu  $a2, $zero, 0x7F
/* 4524 */ addiu  $a3, $v0, 0x3A8
/* 4528 */ lw     $t9, 0xC($t2)  # gDLL_amsfx[2]
/* 452C */ lhu    $a1, %lo(data_C4+2)($a1)
/* 4530 */ jalr   $t9
/* 4534 */ nop
/* 4538 */ lw     $gp, 0x28($sp)
/* 453C */ b      .L4564
/* 4540 */ addiu  $v0, $zero, 0x5
.L4544:
/* 4544 */ b      .L4564
/* 4548 */ addiu  $v0, $zero, 0x5
.L454C:
/* 454C */ lb     $t3, 0x33A($a1)
.L4550:
/* 4550 */ or     $v0, $zero, $zero
/* 4554 */ beqz   $t3, .L4564
/* 4558 */ nop
/* 455C */ b      .L4564
/* 4560 */ addiu  $v0, $zero, 0x5
.L4564:
/* 4564 */ lw     $ra, 0x2C($sp)
/* 4568 */ addiu  $sp, $sp, 0x30
/* 456C */ jr     $ra
/* 4570 */ nop

# state 4: enemy within 0.55 of the range: state 5, else chase in state 11
glabel ClubSharpClaw_stateCheckRange
/* 4574 */ lui    $gp, 0x0
/* 4578 */ ori    $gp, $gp, 0x0
/* 457C */ nop
/* 4580 */ sw     $a2, 0x8($sp)
/* 4584 */ lw     $v1, 0xB8($a0)
/* 4588 */ lwc1   $f4, 0x2B8($a1)
/* 458C */ lui    $at, 0x4F80
/* 4590 */ lhu    $t6, 0x3E2($v1)
/* 4594 */ addiu  $v0, $zero, 0xC
/* 4598 */ mtc1   $t6, $f6
/* 459C */ bgez   $t6, .L45B0
/* 45A0 */ cvt.s.w $f8, $f6
/* 45A4 */ mtc1   $at, $f10
/* 45A8 */ nop
/* 45AC */ add.s  $f8, $f8, $f10
.L45B0:
/* 45B0 */ lw     $at, GOT_ro($gp)
/* 45B4 */ lwc1   $f16, %lo(ro_94)($at)
/* 45B8 */ mul.s  $f18, $f8, $f16
/* 45BC */ trunc.w.s $f6, $f18
/* 45C0 */ mfc1   $t8, $f6
/* 45C4 */ nop
/* 45C8 */ mtc1   $t8, $f10
/* 45CC */ nop
/* 45D0 */ cvt.s.w $f8, $f10
/* 45D4 */ c.lt.s $f4, $f8
/* 45D8 */ nop
/* 45DC */ bc1f   .L45F8
/* 45E0 */ nop
/* 45E4 */ lbu    $t9, 0x3B0($v1)
/* 45E8 */ addiu  $v0, $zero, 0x6
/* 45EC */ andi   $t0, $t9, 0xFFEF
/* 45F0 */ jr     $ra
/* 45F4 */ sb     $t0, 0x3B0($v1)
.L45F8:
/* 45F8 */ jr     $ra
/* 45FC */ nop

# state 5: a taunt if the camera is not locked on it, then fight state 12
glabel ClubSharpClaw_stateEnterFight
/* 4600 */ lui    $gp, 0x0
/* 4604 */ ori    $gp, $gp, 0x0
/* 4608 */ nop
/* 460C */ addiu  $sp, $sp, -0x28
/* 4610 */ sw     $ra, 0x1C($sp)
/* 4614 */ sw     $gp, 0x18($sp)
/* 4618 */ sw     $a0, 0x28($sp)
/* 461C */ sw     $a1, 0x2C($sp)
/* 4620 */ sw     $a2, 0x30($sp)
/* 4624 */ lw     $t6, 0x28($sp)
/* 4628 */ lw     $t7, GOT_gDLL_camcontrol($gp)
/* 462C */ lw     $a2, 0xB8($t6)
/* 4630 */ lw     $t7, 0x0($t7)
/* 4634 */ sw     $a2, 0x24($sp)
/* 4638 */ lw     $t8, 0x0($t7)
/* 463C */ lw     $t9, 0x3C($t8)  # gDLL_camcontrol[14]
/* 4640 */ jalr   $t9
/* 4644 */ nop
/* 4648 */ lw     $a1, 0x2C($sp)
/* 464C */ lw     $gp, 0x18($sp)
/* 4650 */ lw     $a2, 0x24($sp)
/* 4654 */ lb     $t0, 0x273($a1)
/* 4658 */ lw     $a0, 0x28($sp)
/* 465C */ beqz   $t0, .L46B0
/* 4660 */ nop
/* 4664 */ lw     $v1, 0x3F4($a2)
/* 4668 */ addiu  $t1, $zero, 0x1
/* 466C */ beq    $v0, $a0, .L46A8
/* 4670 */ sb     $t1, 0x0($v1)
/* 4674 */ lbu    $t2, 0x3B0($a2)
/* 4678 */ andi   $t3, $t2, 0x1
/* 467C */ beqz   $t3, .L46A8
/* 4680 */ nop
/* 4684 */ lw     $t4, GOT_gDLL_objfsa($gp)
/* 4688 */ addiu  $a2, $zero, 0xD
/* 468C */ lw     $t4, 0x0($t4)
/* 4690 */ lw     $t5, 0x0($t4)
/* 4694 */ lw     $t9, 0x14($t5)  # gDLL_objfsa[4]
/* 4698 */ jalr   $t9
/* 469C */ nop
/* 46A0 */ b      .L46B8
/* 46A4 */ lw     $gp, 0x18($sp)
.L46A8:
/* 46A8 */ b      .L46E8
/* 46AC */ addiu  $v0, $zero, 0xD
.L46B0:
/* 46B0 */ b      .L46E8
/* 46B4 */ addiu  $v0, $zero, 0xD
.L46B8:
/* 46B8 */ lw     $t6, GOT_gDLL_objfsa($gp)
/* 46BC */ lw     $a0, 0x28($sp)
/* 46C0 */ lw     $a1, 0x2C($sp)
/* 46C4 */ lw     $t6, 0x0($t6)
/* 46C8 */ lw     $a2, 0x30($sp)
/* 46CC */ addiu  $a3, $zero, 0x4
/* 46D0 */ lw     $t7, 0x0($t6)
/* 46D4 */ lw     $t9, 0x30($t7)  # gDLL_objfsa[11]
/* 46D8 */ jalr   $t9
/* 46DC */ nop
/* 46E0 */ lw     $gp, 0x18($sp)
/* 46E4 */ or     $v0, $zero, $zero
.L46E8:
/* 46E8 */ lw     $ra, 0x1C($sp)
/* 46EC */ addiu  $sp, $sp, 0x28
/* 46F0 */ jr     $ra
/* 46F4 */ nop

# state 6: goes to state 4 at once
glabel ClubSharpClaw_stateToCheckRange
/* 46F8 */ sw     $a0, 0x0($sp)
/* 46FC */ sw     $a1, 0x4($sp)
/* 4700 */ sw     $a2, 0x8($sp)
/* 4704 */ addiu  $v0, $zero, 0x5
/* 4708 */ jr     $ra
/* 470C */ nop

# state 7: waits out hit or freezing, then retreat 8, fight 12 or death 9
glabel ClubSharpClaw_stateHurt
/* 4710 */ lui    $gp, 0x0
/* 4714 */ ori    $gp, $gp, 0x0
/* 4718 */ nop
/* 471C */ addiu  $sp, $sp, -0x28
/* 4720 */ sw     $ra, 0x1C($sp)
/* 4724 */ sw     $gp, 0x18($sp)
/* 4728 */ sw     $a2, 0x30($sp)
/* 472C */ or     $a3, $a1, $zero
/* 4730 */ lw     $v1, 0xB8($a0)
/* 4734 */ lhu    $t6, 0x3B2($v1)
/* 4738 */ lw     $v0, 0x3F4($v1)
/* 473C */ andi   $t7, $t6, 0x80
/* 4740 */ beql   $t7, $zero, .L47A8
/* 4744 */ lb     $t1, 0x348($a3)
/* 4748 */ lw     $at, GOT_D_8008C958($gp)
/* 474C */ lwc1   $f4, 0x14($v0)
/* 4750 */ mtc1   $zero, $f0
/* 4754 */ lwc1   $f6, 0x0($at)
/* 4758 */ sub.s  $f8, $f4, $f6
/* 475C */ swc1   $f8, 0x14($v0)
/* 4760 */ lwc1   $f10, 0x14($v0)
/* 4764 */ c.le.s $f10, $f0
/* 4768 */ nop
/* 476C */ bc1fl  .L4848
/* 4770 */ or     $v0, $zero, $zero
/* 4774 */ swc1   $f0, 0x14($v0)
/* 4778 */ lhu    $t8, 0x3B2($v1)
/* 477C */ addiu  $at, $zero, -0x81
/* 4780 */ and    $t9, $t8, $at
/* 4784 */ sh     $t9, 0x3B2($v1)
/* 4788 */ lb     $t0, 0x348($a3)
/* 478C */ blez   $t0, .L479C
/* 4790 */ nop
/* 4794 */ b      .L4848
/* 4798 */ addiu  $v0, $zero, 0xD
.L479C:
/* 479C */ b      .L4848
/* 47A0 */ addiu  $v0, $zero, 0xA
/* 47A4 */ lb     $t1, 0x348($a3)
.L47A8:
/* 47A8 */ bgtzl  $t1, .L47BC
/* 47AC */ lb     $t2, 0x33A($a3)
/* 47B0 */ b      .L4848
/* 47B4 */ addiu  $v0, $zero, 0xA
/* 47B8 */ lb     $t2, 0x33A($a3)
.L47BC:
/* 47BC */ beql   $t2, $zero, .L4848
/* 47C0 */ or     $v0, $zero, $zero
/* 47C4 */ lh     $t3, 0x26C($a3)
/* 47C8 */ addiu  $at, $zero, 0x15
/* 47CC */ addiu  $a1, $zero, 0x4
/* 47D0 */ bne    $t3, $at, .L4800
/* 47D4 */ nop
/* 47D8 */ lw     $t4, GOT_gDLL_objfsa($gp)
/* 47DC */ or     $a1, $a3, $zero
/* 47E0 */ addiu  $a2, $zero, 0x16
/* 47E4 */ lw     $t4, 0x0($t4)
/* 47E8 */ lw     $t5, 0x0($t4)
/* 47EC */ lw     $t9, 0x14($t5)  # gDLL_objfsa[4]
/* 47F0 */ jalr   $t9
/* 47F4 */ nop
/* 47F8 */ b      .L4844
/* 47FC */ lw     $gp, 0x18($sp)
.L4800:
/* 4800 */ lw     $t9, GOT_mathRnd($gp)
/* 4804 */ addiu  $a0, $zero, 0x2
/* 4808 */ sw     $v1, 0x20($sp)
/* 480C */ jalr   $t9
/* 4810 */ sw     $a3, 0x2C($sp)
/* 4814 */ lw     $a3, 0x2C($sp)
/* 4818 */ lw     $gp, 0x18($sp)
/* 481C */ lw     $v1, 0x20($sp)
/* 4820 */ lb     $t6, 0x348($a3)
/* 4824 */ addiu  $t7, $zero, 0x12C
/* 4828 */ slt    $at, $t6, $v0
/* 482C */ beqz   $at, .L483C
/* 4830 */ addiu  $v0, $zero, 0xD
/* 4834 */ b      .L4848
/* 4838 */ addiu  $v0, $zero, 0x9
.L483C:
/* 483C */ b      .L4848
/* 4840 */ sh     $t7, 0x3B6($v1)
.L4844:
/* 4844 */ or     $v0, $zero, $zero
.L4848:
/* 4848 */ lw     $ra, 0x1C($sp)
/* 484C */ addiu  $sp, $sp, 0x28
/* 4850 */ jr     $ra
/* 4854 */ nop

# state 8: jumps back, then fight state 12
glabel ClubSharpClaw_stateRetreat
/* 4858 */ lui    $gp, 0x0
/* 485C */ ori    $gp, $gp, 0x0
/* 4860 */ nop
/* 4864 */ addiu  $sp, $sp, -0x20
/* 4868 */ sw     $ra, 0x1C($sp)
/* 486C */ sw     $gp, 0x18($sp)
/* 4870 */ sw     $a2, 0x28($sp)
/* 4874 */ lb     $t6, 0x273($a1)
/* 4878 */ beql   $t6, $zero, .L48A8
/* 487C */ lb     $t0, 0x33A($a1)
/* 4880 */ lw     $t7, GOT_gDLL_objfsa($gp)
/* 4884 */ addiu  $a2, $zero, 0x5
/* 4888 */ lw     $t7, 0x0($t7)
/* 488C */ lw     $t8, 0x0($t7)
/* 4890 */ lw     $t9, 0x14($t8)  # gDLL_objfsa[4]
/* 4894 */ jalr   $t9
/* 4898 */ nop
/* 489C */ b      .L48B8
/* 48A0 */ lw     $gp, 0x18($sp)
/* 48A4 */ lb     $t0, 0x33A($a1)
.L48A8:
/* 48A8 */ beql   $t0, $zero, .L48BC
/* 48AC */ or     $v0, $zero, $zero
/* 48B0 */ b      .L48BC
/* 48B4 */ addiu  $v0, $zero, 0xD
.L48B8:
/* 48B8 */ or     $v0, $zero, $zero
.L48BC:
/* 48BC */ lw     $ra, 0x1C($sp)
/* 48C0 */ addiu  $sp, $sp, 0x20
/* 48C4 */ jr     $ra
/* 48C8 */ nop

# state 9: runs move state 23, tells the player, then state 10
glabel ClubSharpClaw_stateDie
/* 48CC */ lui    $gp, 0x0
/* 48D0 */ ori    $gp, $gp, 0x0
/* 48D4 */ nop
/* 48D8 */ addiu  $sp, $sp, -0x28
/* 48DC */ sw     $s0, 0x14($sp)
/* 48E0 */ or     $s0, $a0, $zero
/* 48E4 */ sw     $ra, 0x1C($sp)
/* 48E8 */ sw     $gp, 0x18($sp)
/* 48EC */ sw     $a2, 0x30($sp)
/* 48F0 */ lb     $t6, 0x273($a1)
/* 48F4 */ lw     $v0, 0xB8($s0)
/* 48F8 */ beql   $t6, $zero, .L496C
/* 48FC */ lbu    $t3, 0x36($s0)
/* 4900 */ lw     $t7, GOT_gDLL_objfsa($gp)
/* 4904 */ sw     $v0, 0x24($sp)
/* 4908 */ sw     $a1, 0x2C($sp)
/* 490C */ lw     $t7, 0x0($t7)
/* 4910 */ or     $a0, $s0, $zero
/* 4914 */ addiu  $a2, $zero, 0x17
/* 4918 */ lw     $t8, 0x0($t7)
/* 491C */ lw     $t9, 0x14($t8)  # gDLL_objfsa[4]
/* 4920 */ jalr   $t9
/* 4924 */ nop
/* 4928 */ lw     $a1, 0x2C($sp)
/* 492C */ lw     $gp, 0x18($sp)
/* 4930 */ lw     $v0, 0x24($sp)
/* 4934 */ addiu  $t0, $zero, 0x2
/* 4938 */ sw     $zero, 0x2C8($a1)
/* 493C */ sb     $zero, 0x25B($a1)
/* 4940 */ sb     $zero, 0x33D($a1)
/* 4944 */ sb     $t0, 0x3B4($v0)
/* 4948 */ lw     $t9, GOT_objHitsOff($gp)
/* 494C */ or     $a0, $s0, $zero
/* 4950 */ jalr   $t9
/* 4954 */ nop
/* 4958 */ lbu    $t1, 0xAF($s0)
/* 495C */ lw     $gp, 0x18($sp)
/* 4960 */ ori    $t2, $t1, 0x8
/* 4964 */ sb     $t2, 0xAF($s0)
/* 4968 */ lbu    $t3, 0x36($s0)
.L496C:
/* 496C */ or     $v0, $zero, $zero
/* 4970 */ bnez   $t3, .L49D0
/* 4974 */ nop
/* 4978 */ lw     $t4, 0x4C($s0)
/* 497C */ bnez   $t4, .L4998
/* 4980 */ nop
/* 4984 */ lw     $t9, GOT_objFreeObject($gp)
/* 4988 */ or     $a0, $s0, $zero
/* 498C */ jalr   $t9
/* 4990 */ nop
/* 4994 */ lw     $gp, 0x18($sp)
.L4998:
/* 4998 */ lw     $t9, GOT_objGetPlayer($gp)
/* 499C */ jalr   $t9
/* 49A0 */ nop
/* 49A4 */ lw     $gp, 0x18($sp)
/* 49A8 */ or     $a0, $v0, $zero
/* 49AC */ lui    $a1, 0xE
/* 49B0 */ lw     $t9, GOT_objSendMessage($gp)
/* 49B4 */ or     $a2, $s0, $zero
/* 49B8 */ or     $a3, $zero, $zero
/* 49BC */ jalr   $t9
/* 49C0 */ nop
/* 49C4 */ lw     $gp, 0x18($sp)
/* 49C8 */ b      .L49D0
/* 49CC */ addiu  $v0, $zero, 0xB
.L49D0:
/* 49D0 */ lw     $ra, 0x1C($sp)
/* 49D4 */ lw     $s0, 0x14($sp)
/* 49D8 */ addiu  $sp, $sp, 0x28
/* 49DC */ jr     $ra
/* 49E0 */ nop

# state 10: sets its game bits, does nothing more
glabel ClubSharpClaw_stateDead
/* 49E4 */ lui    $gp, 0x0
/* 49E8 */ ori    $gp, $gp, 0x0
/* 49EC */ nop
/* 49F0 */ addiu  $sp, $sp, -0x28
/* 49F4 */ sw     $ra, 0x1C($sp)
/* 49F8 */ sw     $gp, 0x18($sp)
/* 49FC */ sw     $a2, 0x30($sp)
/* 4A00 */ lb     $t6, 0x273($a1)
/* 4A04 */ lw     $v0, 0xB8($a0)
/* 4A08 */ beql   $t6, $zero, .L4A4C
/* 4A0C */ or     $v0, $zero, $zero
/* 4A10 */ sb     $zero, 0x3B4($v0)
/* 4A14 */ lw     $t9, GOT_bitTableSet($gp)
/* 4A18 */ lh     $a0, 0x39E($v0)
/* 4A1C */ sw     $v0, 0x24($sp)
/* 4A20 */ jalr   $t9
/* 4A24 */ or     $a1, $zero, $zero
/* 4A28 */ lw     $gp, 0x18($sp)
/* 4A2C */ lw     $v0, 0x24($sp)
/* 4A30 */ addiu  $a1, $zero, 0x1
/* 4A34 */ lw     $t9, GOT_bitTableSet($gp)
/* 4A38 */ lh     $a0, 0x39C($v0)
/* 4A3C */ jalr   $t9
/* 4A40 */ nop
/* 4A44 */ lw     $gp, 0x18($sp)
/* 4A48 */ or     $v0, $zero, $zero
.L4A4C:
/* 4A4C */ lw     $ra, 0x1C($sp)
/* 4A50 */ addiu  $sp, $sp, 0x28
/* 4A54 */ jr     $ra
/* 4A58 */ nop

# state 11: walks to the enemy by a voxel path; near him state 5
glabel ClubSharpClaw_stateChase
/* 4A5C */ lui    $gp, 0x0
/* 4A60 */ ori    $gp, $gp, 0x0
/* 4A64 */ nop
/* 4A68 */ addiu  $sp, $sp, -0x40
/* 4A6C */ lui    $at, 0x3F80
/* 4A70 */ sw     $s3, 0x34($sp)
/* 4A74 */ sw     $s1, 0x2C($sp)
/* 4A78 */ mtc1   $at, $f0
/* 4A7C */ or     $s1, $a1, $zero
/* 4A80 */ or     $s3, $a0, $zero
/* 4A84 */ sw     $ra, 0x3C($sp)
/* 4A88 */ sw     $gp, 0x38($sp)
/* 4A8C */ sw     $s2, 0x30($sp)
/* 4A90 */ sw     $s0, 0x28($sp)
/* 4A94 */ sw     $a2, 0x48($sp)
/* 4A98 */ lw     $t6, 0x2C8($s1)
/* 4A9C */ lw     $s2, 0xB8($s3)
/* 4AA0 */ swc1   $f0, 0x278($s1)
/* 4AA4 */ beqz   $t6, .L4C50
/* 4AA8 */ swc1   $f0, 0x28C($s1)
/* 4AAC */ lb     $t7, 0x273($s1)
/* 4AB0 */ beql   $t7, $zero, .L4AE4
/* 4AB4 */ mtc1   $zero, $f0
/* 4AB8 */ lw     $t8, GOT_gDLL_objfsa($gp)
/* 4ABC */ or     $a0, $s3, $zero
/* 4AC0 */ or     $a1, $s1, $zero
/* 4AC4 */ lw     $t8, 0x0($t8)
/* 4AC8 */ addiu  $a2, $zero, 0x1
/* 4ACC */ lw     $t9, 0x0($t8)
/* 4AD0 */ lw     $t9, 0x14($t9)  # gDLL_objfsa[4]
/* 4AD4 */ jalr   $t9
/* 4AD8 */ nop
/* 4ADC */ lw     $gp, 0x38($sp)
/* 4AE0 */ mtc1   $zero, $f0
.L4AE4:
/* 4AE4 */ addiu  $s0, $s2, 0x34C
/* 4AE8 */ or     $a1, $s0, $zero
/* 4AEC */ swc1   $f0, 0x288($s1)
/* 4AF0 */ swc1   $f0, 0x284($s1)
/* 4AF4 */ lw     $t9, GOT_bcopy($gp)
/* 4AF8 */ addiu  $a0, $s3, 0xC
/* 4AFC */ addiu  $a2, $zero, 0xC
/* 4B00 */ jalr   $t9
/* 4B04 */ nop
/* 4B08 */ lw     $gp, 0x38($sp)
/* 4B0C */ lw     $a0, 0x2C8($s1)
/* 4B10 */ addiu  $a1, $s2, 0x358
/* 4B14 */ lw     $t9, GOT_bcopy($gp)
/* 4B18 */ addiu  $a2, $zero, 0xC
/* 4B1C */ addiu  $a0, $a0, 0xC
/* 4B20 */ jalr   $t9
/* 4B24 */ nop
/* 4B28 */ lw     $gp, 0x38($sp)
/* 4B2C */ or     $a0, $s0, $zero
/* 4B30 */ addiu  $a1, $s2, 0x374
/* 4B34 */ lw     $t9, GOT_voxPathUpdate($gp)
/* 4B38 */ jalr   $t9
/* 4B3C */ nop
/* 4B40 */ lhu    $t0, 0x3E2($s2)
/* 4B44 */ lw     $gp, 0x38($sp)
/* 4B48 */ lwc1   $f4, 0x2B8($s1)
/* 4B4C */ mtc1   $t0, $f6
/* 4B50 */ lui    $at, 0x4F80
/* 4B54 */ bgez   $t0, .L4B68
/* 4B58 */ cvt.s.w $f8, $f6
/* 4B5C */ mtc1   $at, $f10
/* 4B60 */ nop
/* 4B64 */ add.s  $f8, $f8, $f10
.L4B68:
/* 4B68 */ lw     $at, GOT_ro($gp)
/* 4B6C */ lwc1   $f16, %lo(ro_98)($at)
/* 4B70 */ mul.s  $f18, $f8, $f16
/* 4B74 */ c.lt.s $f4, $f18
/* 4B78 */ nop
/* 4B7C */ bc1fl  .L4BAC
/* 4B80 */ lbu    $t4, 0x25($s0)
/* 4B84 */ lbu    $t1, 0x3B4($s2)
/* 4B88 */ addiu  $at, $zero, 0x2
/* 4B8C */ bnel   $t1, $at, .L4BAC
/* 4B90 */ lbu    $t4, 0x25($s0)
/* 4B94 */ lbu    $t2, 0x3B0($s2)
/* 4B98 */ addiu  $v0, $zero, 0x6
/* 4B9C */ andi   $t3, $t2, 0xFFEF
/* 4BA0 */ b      .L4C88
/* 4BA4 */ sb     $t3, 0x3B0($s2)
/* 4BA8 */ lbu    $t4, 0x25($s0)
.L4BAC:
/* 4BAC */ lui    $at, 0x4170
/* 4BB0 */ bnel   $t4, $zero, .L4C04
/* 4BB4 */ mtc1   $at, $f10
/* 4BB8 */ lw     $t5, GOT_gDLL_objfsa($gp)
/* 4BBC */ mtc1   $zero, $f0
/* 4BC0 */ lui    $at, 0x4270
/* 4BC4 */ mtc1   $at, $f6
/* 4BC8 */ lw     $a2, 0x18($s0)
/* 4BCC */ lw     $a3, 0x20($s0)
/* 4BD0 */ lw     $t5, 0x0($t5)
/* 4BD4 */ swc1   $f0, 0x14($sp)
/* 4BD8 */ swc1   $f0, 0x10($sp)
/* 4BDC */ swc1   $f6, 0x18($sp)
/* 4BE0 */ lw     $t6, 0x0($t5)
/* 4BE4 */ or     $a0, $s3, $zero
/* 4BE8 */ or     $a1, $s1, $zero
/* 4BEC */ lw     $t9, 0x1C($t6)  # gDLL_objfsa[6]
/* 4BF0 */ jalr   $t9
/* 4BF4 */ nop
/* 4BF8 */ b      .L4C84
/* 4BFC */ lw     $gp, 0x38($sp)
/* 4C00 */ mtc1   $at, $f10
.L4C04:
/* 4C04 */ lui    $at, 0x41F0
/* 4C08 */ mtc1   $at, $f8
/* 4C0C */ lw     $t7, GOT_gDLL_objfsa($gp)
/* 4C10 */ lui    $at, 0x4270
/* 4C14 */ mtc1   $at, $f16
/* 4C18 */ lw     $a2, 0x18($s0)
/* 4C1C */ lw     $a3, 0x20($s0)
/* 4C20 */ lw     $t7, 0x0($t7)
/* 4C24 */ swc1   $f10, 0x10($sp)
/* 4C28 */ swc1   $f8, 0x14($sp)
/* 4C2C */ swc1   $f16, 0x18($sp)
/* 4C30 */ lw     $t8, 0x0($t7)
/* 4C34 */ or     $a0, $s3, $zero
/* 4C38 */ or     $a1, $s1, $zero
/* 4C3C */ lw     $t9, 0x1C($t8)  # gDLL_objfsa[6]
/* 4C40 */ jalr   $t9
/* 4C44 */ nop
/* 4C48 */ b      .L4C84
/* 4C4C */ lw     $gp, 0x38($sp)
.L4C50:
/* 4C50 */ lb     $t0, 0x273($s1)
/* 4C54 */ beql   $t0, $zero, .L4C88
/* 4C58 */ or     $v0, $zero, $zero
/* 4C5C */ lw     $t1, GOT_gDLL_objfsa($gp)
/* 4C60 */ or     $a0, $s3, $zero
/* 4C64 */ or     $a1, $s1, $zero
/* 4C68 */ lw     $t1, 0x0($t1)
/* 4C6C */ or     $a2, $zero, $zero
/* 4C70 */ lw     $t2, 0x0($t1)
/* 4C74 */ lw     $t9, 0x14($t2)  # gDLL_objfsa[4]
/* 4C78 */ jalr   $t9
/* 4C7C */ nop
/* 4C80 */ lw     $gp, 0x38($sp)
.L4C84:
/* 4C84 */ or     $v0, $zero, $zero
.L4C88:
/* 4C88 */ lw     $ra, 0x3C($sp)
/* 4C8C */ lw     $s0, 0x28($sp)
/* 4C90 */ lw     $s1, 0x2C($sp)
/* 4C94 */ lw     $s2, 0x30($sp)
/* 4C98 */ lw     $s3, 0x34($sp)
/* 4C9C */ jr     $ra
/* 4CA0 */ addiu  $sp, $sp, 0x40

# state 12: picks turns, steps, jumps and attacks by angle, distance and free sides
glabel ClubSharpClaw_stateFight
/* 4CA4 */ lui    $gp, 0x0
/* 4CA8 */ ori    $gp, $gp, 0x0
/* 4CAC */ nop
/* 4CB0 */ addiu  $sp, $sp, -0x38
/* 4CB4 */ sw     $ra, 0x1C($sp)
/* 4CB8 */ sw     $gp, 0x18($sp)
/* 4CBC */ sw     $a0, 0x38($sp)
/* 4CC0 */ sw     $a2, 0x40($sp)
/* 4CC4 */ or     $a3, $a1, $zero
/* 4CC8 */ lb     $t7, 0x273($a3)
/* 4CCC */ lw     $t6, 0x38($sp)
/* 4CD0 */ lui    $at, 0x4080
/* 4CD4 */ beqz   $t7, .L4CF0
/* 4CD8 */ lw     $v0, 0xB8($t6)
/* 4CDC */ lwc1   $f4, 0x298($a3)
/* 4CE0 */ mtc1   $at, $f6
/* 4CE4 */ nop
/* 4CE8 */ mul.s  $f8, $f4, $f6
/* 4CEC */ swc1   $f8, 0x298($a3)
.L4CF0:
/* 4CF0 */ lb     $t8, 0x33A($a3)
/* 4CF4 */ bnel   $t8, $zero, .L4D0C
/* 4CF8 */ lw     $t0, 0x3F4($v0)
/* 4CFC */ lb     $t9, 0x273($a3)
/* 4D00 */ beql   $t9, $zero, .L5388
/* 4D04 */ or     $v0, $zero, $zero
/* 4D08 */ lw     $t0, 0x3F4($v0)
.L4D0C:
/* 4D0C */ addiu  $at, $zero, 0x1
/* 4D10 */ addiu  $a0, $zero, 0x1
/* 4D14 */ lbu    $t2, 0xA($t0)
/* 4D18 */ lw     $a1, 0x38($sp)
/* 4D1C */ bne    $t2, $at, .L4D54
/* 4D20 */ nop
/* 4D24 */ lw     $t3, GOT_gDLL_objfsa($gp)
/* 4D28 */ lw     $a0, 0x38($sp)
/* 4D2C */ or     $a1, $a3, $zero
/* 4D30 */ lw     $t3, 0x0($t3)
/* 4D34 */ addiu  $a2, $zero, 0x2
/* 4D38 */ lw     $t4, 0x0($t3)
/* 4D3C */ lw     $t9, 0x14($t4)  # gDLL_objfsa[4]
/* 4D40 */ jalr   $t9
/* 4D44 */ nop
/* 4D48 */ lw     $gp, 0x18($sp)
/* 4D4C */ b      .L5388
/* 4D50 */ or     $v0, $zero, $zero
.L4D54:
/* 4D54 */ lw     $t9, GOT_text($gp)
/* 4D58 */ sw     $v0, 0x34($sp)
/* 4D5C */ sw     $a3, 0x3C($sp)
/* 4D60 */ addiu  $t9, $t9, %lo(ClubSharpClaw_orderOthers)
/* 4D64 */ jalr   $t9
/* 4D68 */ sw     $t0, 0x30($sp)
/* 4D6C */ lw     $gp, 0x18($sp)
/* 4D70 */ lw     $t5, GOT_gDLL_camcontrol($gp)
/* 4D74 */ lw     $t5, 0x0($t5)
/* 4D78 */ lw     $t6, 0x0($t5)
/* 4D7C */ lw     $t9, 0x3C($t6)  # gDLL_camcontrol[14]
/* 4D80 */ jalr   $t9
/* 4D84 */ nop
/* 4D88 */ lw     $a0, 0x38($sp)
/* 4D8C */ lw     $gp, 0x18($sp)
/* 4D90 */ lw     $a3, 0x3C($sp)
/* 4D94 */ beq    $v0, $a0, .L4E04
/* 4D98 */ lw     $t0, 0x30($sp)
/* 4D9C */ lb     $v0, 0x0($t0)
/* 4DA0 */ lw     $t7, 0x34($sp)
/* 4DA4 */ slti   $at, $v0, 0x7
/* 4DA8 */ bnez   $at, .L4DF8
/* 4DAC */ nop
/* 4DB0 */ lbu    $t8, 0x3B0($t7)
/* 4DB4 */ andi   $t2, $t8, 0x1
/* 4DB8 */ beql   $t2, $zero, .L4DF0
/* 4DBC */ sb     $zero, 0x0($t0)
/* 4DC0 */ lw     $t3, GOT_gDLL_objfsa($gp)
/* 4DC4 */ sw     $t0, 0x30($sp)
/* 4DC8 */ or     $a1, $a3, $zero
/* 4DCC */ lw     $t3, 0x0($t3)
/* 4DD0 */ addiu  $a2, $zero, 0xE
/* 4DD4 */ lw     $t4, 0x0($t3)
/* 4DD8 */ lw     $t9, 0x14($t4)  # gDLL_objfsa[4]
/* 4DDC */ jalr   $t9
/* 4DE0 */ nop
/* 4DE4 */ lw     $gp, 0x18($sp)
/* 4DE8 */ lw     $t0, 0x30($sp)
/* 4DEC */ sb     $zero, 0x0($t0)
.L4DF0:
/* 4DF0 */ b      .L5388
/* 4DF4 */ or     $v0, $zero, $zero
.L4DF8:
/* 4DF8 */ blez   $v0, .L4E04
/* 4DFC */ addiu  $t5, $v0, 0x1
/* 4E00 */ sb     $t5, 0x0($t0)
.L4E04:
/* 4E04 */ lw     $t6, GOT_gDLL_baddiecontrol($gp)
/* 4E08 */ sw     $a3, 0x3C($sp)
/* 4E0C */ sw     $t0, 0x30($sp)
/* 4E10 */ lw     $t6, 0x0($t6)
/* 4E14 */ or     $a1, $a3, $zero
/* 4E18 */ lui    $a2, 0x4296
/* 4E1C */ lw     $t7, 0x0($t6)
/* 4E20 */ lw     $t9, 0x18($t7)  # gDLL_baddiecontrol[5]
/* 4E24 */ jalr   $t9
/* 4E28 */ nop
/* 4E2C */ lw     $t1, 0x34($sp)
/* 4E30 */ lw     $gp, 0x18($sp)
/* 4E34 */ lw     $a3, 0x3C($sp)
/* 4E38 */ lh     $v1, 0x3B6($t1)
/* 4E3C */ lw     $t0, 0x30($sp)
/* 4E40 */ andi   $a2, $v0, 0xFF
/* 4E44 */ slti   $at, $v1, 0x15
/* 4E48 */ bnez   $at, .L4E54
/* 4E4C */ addiu  $t8, $v1, -0x14
/* 4E50 */ sh     $t8, 0x3B6($t1)
.L4E54:
/* 4E54 */ lhu    $v1, 0xC($t0)
/* 4E58 */ andi   $a0, $v0, 0xFF
/* 4E5C */ andi   $t2, $a0, 0x1
/* 4E60 */ slti   $at, $v1, 0x2
/* 4E64 */ bnez   $at, .L4E74
/* 4E68 */ slti   $at, $v1, 0xE
/* 4E6C */ bnel   $at, $zero, .L52A0
/* 4E70 */ slti   $at, $v1, 0x2
.L4E74:
/* 4E74 */ beqz   $t2, .L50C8
/* 4E78 */ addiu  $a1, $zero, 0x1
/* 4E7C */ lhu    $v0, 0x10($t0)
/* 4E80 */ slti   $at, $v0, 0x56
/* 4E84 */ bnel   $at, $zero, .L4EBC
/* 4E88 */ slti   $at, $v0, 0x2C
/* 4E8C */ lw     $t3, GOT_gDLL_objfsa($gp)
/* 4E90 */ lw     $a0, 0x38($sp)
/* 4E94 */ or     $a1, $a3, $zero
/* 4E98 */ lw     $t3, 0x0($t3)
/* 4E9C */ addiu  $a2, $zero, 0x4
/* 4EA0 */ lw     $t4, 0x0($t3)
/* 4EA4 */ lw     $t9, 0x14($t4)  # gDLL_objfsa[4]
/* 4EA8 */ jalr   $t9
/* 4EAC */ nop
/* 4EB0 */ b      .L5384
/* 4EB4 */ lw     $gp, 0x18($sp)
/* 4EB8 */ slti   $at, $v0, 0x2C
.L4EBC:
/* 4EBC */ bnel   $at, $zero, .L4EF4
/* 4EC0 */ slti   $at, $v0, 0x1A
/* 4EC4 */ lw     $t5, GOT_gDLL_objfsa($gp)
/* 4EC8 */ lw     $a0, 0x38($sp)
/* 4ECC */ or     $a1, $a3, $zero
/* 4ED0 */ lw     $t5, 0x0($t5)
/* 4ED4 */ addiu  $a2, $zero, 0x3
/* 4ED8 */ lw     $t6, 0x0($t5)
/* 4EDC */ lw     $t9, 0x14($t6)  # gDLL_objfsa[4]
/* 4EE0 */ jalr   $t9
/* 4EE4 */ nop
/* 4EE8 */ b      .L5384
/* 4EEC */ lw     $gp, 0x18($sp)
/* 4EF0 */ slti   $at, $v0, 0x1A
.L4EF4:
/* 4EF4 */ beqz   $at, .L4FD0
/* 4EF8 */ slti   $at, $v1, 0xE
/* 4EFC */ bnez   $at, .L4F38
/* 4F00 */ andi   $t7, $a0, 0x8
/* 4F04 */ beql   $t7, $zero, .L4F3C
/* 4F08 */ andi   $t3, $a0, 0x2
/* 4F0C */ lw     $t8, GOT_gDLL_objfsa($gp)
/* 4F10 */ lw     $a0, 0x38($sp)
/* 4F14 */ or     $a1, $a3, $zero
/* 4F18 */ lw     $t8, 0x0($t8)
/* 4F1C */ addiu  $a2, $zero, 0x6
/* 4F20 */ lw     $t2, 0x0($t8)
/* 4F24 */ lw     $t9, 0x14($t2)  # gDLL_objfsa[4]
/* 4F28 */ jalr   $t9
/* 4F2C */ nop
/* 4F30 */ b      .L5384
/* 4F34 */ lw     $gp, 0x18($sp)
.L4F38:
/* 4F38 */ andi   $t3, $a0, 0x2
.L4F3C:
/* 4F3C */ beqz   $t3, .L4F70
/* 4F40 */ andi   $t6, $a0, 0x4
/* 4F44 */ lw     $t4, GOT_gDLL_objfsa($gp)
/* 4F48 */ lw     $a0, 0x38($sp)
/* 4F4C */ or     $a1, $a3, $zero
/* 4F50 */ lw     $t4, 0x0($t4)
/* 4F54 */ addiu  $a2, $zero, 0x7
/* 4F58 */ lw     $t5, 0x0($t4)
/* 4F5C */ lw     $t9, 0x14($t5)  # gDLL_objfsa[4]
/* 4F60 */ jalr   $t9
/* 4F64 */ nop
/* 4F68 */ b      .L5384
/* 4F6C */ lw     $gp, 0x18($sp)
.L4F70:
/* 4F70 */ beqz   $t6, .L4FA4
/* 4F74 */ nop
/* 4F78 */ lw     $t7, GOT_gDLL_objfsa($gp)
/* 4F7C */ lw     $a0, 0x38($sp)
/* 4F80 */ or     $a1, $a3, $zero
/* 4F84 */ lw     $t7, 0x0($t7)
/* 4F88 */ addiu  $a2, $zero, 0x5
/* 4F8C */ lw     $t8, 0x0($t7)
/* 4F90 */ lw     $t9, 0x14($t8)  # gDLL_objfsa[4]
/* 4F94 */ jalr   $t9
/* 4F98 */ nop
/* 4F9C */ b      .L5384
/* 4FA0 */ lw     $gp, 0x18($sp)
.L4FA4:
/* 4FA4 */ lw     $t2, GOT_gDLL_objfsa($gp)
/* 4FA8 */ lw     $a0, 0x38($sp)
/* 4FAC */ or     $a1, $a3, $zero
/* 4FB0 */ lw     $t2, 0x0($t2)
/* 4FB4 */ addiu  $a2, $zero, 0x11
/* 4FB8 */ lw     $t3, 0x0($t2)
/* 4FBC */ lw     $t9, 0x14($t3)  # gDLL_objfsa[4]
/* 4FC0 */ jalr   $t9
/* 4FC4 */ nop
/* 4FC8 */ b      .L5384
/* 4FCC */ lw     $gp, 0x18($sp)
.L4FD0:
/* 4FD0 */ addiu  $at, $zero, 0x1
/* 4FD4 */ beq    $v1, $at, .L4FE4
/* 4FD8 */ addiu  $at, $zero, 0xE
/* 4FDC */ bne    $v1, $at, .L5004
/* 4FE0 */ nop
.L4FE4:
/* 4FE4 */ lw     $t9, GOT_mathRnd($gp)
/* 4FE8 */ or     $a0, $zero, $zero
/* 4FEC */ addiu  $a1, $zero, 0x1
/* 4FF0 */ jalr   $t9
/* 4FF4 */ sw     $a3, 0x3C($sp)
/* 4FF8 */ lw     $gp, 0x18($sp)
/* 4FFC */ b      .L5020
/* 5000 */ lw     $a3, 0x3C($sp)
.L5004:
/* 5004 */ lw     $t9, GOT_mathRnd($gp)
/* 5008 */ or     $a0, $zero, $zero
/* 500C */ addiu  $a1, $zero, 0x2
/* 5010 */ jalr   $t9
/* 5014 */ sw     $a3, 0x3C($sp)
/* 5018 */ lw     $gp, 0x18($sp)
/* 501C */ lw     $a3, 0x3C($sp)
.L5020:
/* 5020 */ beqz   $v0, .L5038
/* 5024 */ addiu  $at, $zero, 0x1
/* 5028 */ beq    $v0, $at, .L5064
/* 502C */ nop
/* 5030 */ b      .L5090
/* 5034 */ nop
.L5038:
/* 5038 */ lw     $t4, GOT_gDLL_objfsa($gp)
/* 503C */ lw     $a0, 0x38($sp)
/* 5040 */ or     $a1, $a3, $zero
/* 5044 */ lw     $t4, 0x0($t4)
/* 5048 */ addiu  $a2, $zero, 0x10
/* 504C */ lw     $t5, 0x0($t4)
/* 5050 */ lw     $t9, 0x14($t5)  # gDLL_objfsa[4]
/* 5054 */ jalr   $t9
/* 5058 */ nop
/* 505C */ b      .L50B8
/* 5060 */ lw     $gp, 0x18($sp)
.L5064:
/* 5064 */ lw     $t6, GOT_gDLL_objfsa($gp)
/* 5068 */ lw     $a0, 0x38($sp)
/* 506C */ or     $a1, $a3, $zero
/* 5070 */ lw     $t6, 0x0($t6)
/* 5074 */ addiu  $a2, $zero, 0x11
/* 5078 */ lw     $t7, 0x0($t6)
/* 507C */ lw     $t9, 0x14($t7)  # gDLL_objfsa[4]
/* 5080 */ jalr   $t9
/* 5084 */ nop
/* 5088 */ b      .L50B8
/* 508C */ lw     $gp, 0x18($sp)
.L5090:
/* 5090 */ lw     $t8, GOT_gDLL_objfsa($gp)
/* 5094 */ lw     $a0, 0x38($sp)
/* 5098 */ or     $a1, $a3, $zero
/* 509C */ lw     $t8, 0x0($t8)
/* 50A0 */ addiu  $a2, $zero, 0x12
/* 50A4 */ lw     $t2, 0x0($t8)
/* 50A8 */ lw     $t9, 0x14($t2)  # gDLL_objfsa[4]
/* 50AC */ jalr   $t9
/* 50B0 */ nop
/* 50B4 */ lw     $gp, 0x18($sp)
.L50B8:
/* 50B8 */ lw     $t4, 0x34($sp)
/* 50BC */ addiu  $t3, $zero, 0x190
/* 50C0 */ b      .L5384
/* 50C4 */ sh     $t3, 0x3B6($t4)
.L50C8:
/* 50C8 */ lw     $t9, GOT_mathRnd($gp)
/* 50CC */ or     $a0, $zero, $zero
/* 50D0 */ sb     $a2, 0x27($sp)
/* 50D4 */ sw     $a3, 0x3C($sp)
/* 50D8 */ jalr   $t9
/* 50DC */ sw     $t0, 0x30($sp)
/* 50E0 */ lw     $gp, 0x18($sp)
/* 50E4 */ lbu    $a2, 0x27($sp)
/* 50E8 */ lw     $a3, 0x3C($sp)
/* 50EC */ beqz   $v0, .L51D8
/* 50F0 */ lw     $t0, 0x30($sp)
/* 50F4 */ lhu    $t5, 0xC($t0)
/* 50F8 */ andi   $t6, $a2, 0x8
/* 50FC */ andi   $t2, $a2, 0x2
/* 5100 */ slti   $at, $t5, 0xE
/* 5104 */ bnez   $at, .L5140
/* 5108 */ nop
/* 510C */ beqz   $t6, .L5140
/* 5110 */ nop
/* 5114 */ lw     $t7, GOT_gDLL_objfsa($gp)
/* 5118 */ lw     $a0, 0x38($sp)
/* 511C */ or     $a1, $a3, $zero
/* 5120 */ lw     $t7, 0x0($t7)
/* 5124 */ addiu  $a2, $zero, 0x6
/* 5128 */ lw     $t8, 0x0($t7)
/* 512C */ lw     $t9, 0x14($t8)  # gDLL_objfsa[4]
/* 5130 */ jalr   $t9
/* 5134 */ nop
/* 5138 */ b      .L5384
/* 513C */ lw     $gp, 0x18($sp)
.L5140:
/* 5140 */ beqz   $t2, .L5174
/* 5144 */ or     $v0, $a2, $zero
/* 5148 */ lw     $t3, GOT_gDLL_objfsa($gp)
/* 514C */ lw     $a0, 0x38($sp)
/* 5150 */ or     $a1, $a3, $zero
/* 5154 */ lw     $t3, 0x0($t3)
/* 5158 */ addiu  $a2, $zero, 0x7
/* 515C */ lw     $t4, 0x0($t3)
/* 5160 */ lw     $t9, 0x14($t4)  # gDLL_objfsa[4]
/* 5164 */ jalr   $t9
/* 5168 */ nop
/* 516C */ b      .L5384
/* 5170 */ lw     $gp, 0x18($sp)
.L5174:
/* 5174 */ andi   $t5, $v0, 0x4
/* 5178 */ beqz   $t5, .L51AC
/* 517C */ nop
/* 5180 */ lw     $t6, GOT_gDLL_objfsa($gp)
/* 5184 */ lw     $a0, 0x38($sp)
/* 5188 */ or     $a1, $a3, $zero
/* 518C */ lw     $t6, 0x0($t6)
/* 5190 */ addiu  $a2, $zero, 0x5
/* 5194 */ lw     $t7, 0x0($t6)
/* 5198 */ lw     $t9, 0x14($t7)  # gDLL_objfsa[4]
/* 519C */ jalr   $t9
/* 51A0 */ nop
/* 51A4 */ b      .L5384
/* 51A8 */ lw     $gp, 0x18($sp)
.L51AC:
/* 51AC */ lw     $t8, GOT_gDLL_objfsa($gp)
/* 51B0 */ lw     $a0, 0x38($sp)
/* 51B4 */ or     $a1, $a3, $zero
/* 51B8 */ lw     $t8, 0x0($t8)
/* 51BC */ addiu  $a2, $zero, 0x11
/* 51C0 */ lw     $t2, 0x0($t8)
/* 51C4 */ lw     $t9, 0x14($t2)  # gDLL_objfsa[4]
/* 51C8 */ jalr   $t9
/* 51CC */ nop
/* 51D0 */ b      .L5384
/* 51D4 */ lw     $gp, 0x18($sp)
.L51D8:
/* 51D8 */ lw     $t9, GOT_mathRnd($gp)
/* 51DC */ or     $a0, $zero, $zero
/* 51E0 */ addiu  $a1, $zero, 0x2
/* 51E4 */ jalr   $t9
/* 51E8 */ sw     $a3, 0x3C($sp)
/* 51EC */ lw     $gp, 0x18($sp)
/* 51F0 */ beqz   $v0, .L520C
/* 51F4 */ lw     $a3, 0x3C($sp)
/* 51F8 */ addiu  $at, $zero, 0x1
/* 51FC */ beq    $v0, $at, .L5238
/* 5200 */ nop
/* 5204 */ b      .L5264
/* 5208 */ nop
.L520C:
/* 520C */ lw     $t3, GOT_gDLL_objfsa($gp)
/* 5210 */ lw     $a0, 0x38($sp)
/* 5214 */ or     $a1, $a3, $zero
/* 5218 */ lw     $t3, 0x0($t3)
/* 521C */ addiu  $a2, $zero, 0x10
/* 5220 */ lw     $t4, 0x0($t3)
/* 5224 */ lw     $t9, 0x14($t4)  # gDLL_objfsa[4]
/* 5228 */ jalr   $t9
/* 522C */ nop
/* 5230 */ b      .L528C
/* 5234 */ lw     $gp, 0x18($sp)
.L5238:
/* 5238 */ lw     $t5, GOT_gDLL_objfsa($gp)
/* 523C */ lw     $a0, 0x38($sp)
/* 5240 */ or     $a1, $a3, $zero
/* 5244 */ lw     $t5, 0x0($t5)
/* 5248 */ addiu  $a2, $zero, 0x11
/* 524C */ lw     $t6, 0x0($t5)
/* 5250 */ lw     $t9, 0x14($t6)  # gDLL_objfsa[4]
/* 5254 */ jalr   $t9
/* 5258 */ nop
/* 525C */ b      .L528C
/* 5260 */ lw     $gp, 0x18($sp)
.L5264:
/* 5264 */ lw     $t7, GOT_gDLL_objfsa($gp)
/* 5268 */ lw     $a0, 0x38($sp)
/* 526C */ or     $a1, $a3, $zero
/* 5270 */ lw     $t7, 0x0($t7)
/* 5274 */ addiu  $a2, $zero, 0x12
/* 5278 */ lw     $t8, 0x0($t7)
/* 527C */ lw     $t9, 0x14($t8)  # gDLL_objfsa[4]
/* 5280 */ jalr   $t9
/* 5284 */ nop
/* 5288 */ lw     $gp, 0x18($sp)
.L528C:
/* 528C */ lw     $t3, 0x34($sp)
/* 5290 */ addiu  $t2, $zero, 0x190
/* 5294 */ b      .L5384
/* 5298 */ sh     $t2, 0x3B6($t3)
/* 529C */ slti   $at, $v1, 0x2
.L52A0:
/* 52A0 */ bnez   $at, .L52DC
/* 52A4 */ slti   $at, $v1, 0x4
/* 52A8 */ beql   $at, $zero, .L52E0
/* 52AC */ slti   $at, $v1, 0x4
/* 52B0 */ lw     $t4, GOT_gDLL_objfsa($gp)
/* 52B4 */ lw     $a0, 0x38($sp)
/* 52B8 */ or     $a1, $a3, $zero
/* 52BC */ lw     $t4, 0x0($t4)
/* 52C0 */ addiu  $a2, $zero, 0xA
/* 52C4 */ lw     $t5, 0x0($t4)
/* 52C8 */ lw     $t9, 0x14($t5)  # gDLL_objfsa[4]
/* 52CC */ jalr   $t9
/* 52D0 */ nop
/* 52D4 */ b      .L5384
/* 52D8 */ lw     $gp, 0x18($sp)
.L52DC:
/* 52DC */ slti   $at, $v1, 0x4
.L52E0:
/* 52E0 */ bnez   $at, .L531C
/* 52E4 */ slti   $at, $v1, 0x8
/* 52E8 */ beql   $at, $zero, .L5320
/* 52EC */ slti   $at, $v1, 0x8
/* 52F0 */ lw     $t6, GOT_gDLL_objfsa($gp)
/* 52F4 */ lw     $a0, 0x38($sp)
/* 52F8 */ or     $a1, $a3, $zero
/* 52FC */ lw     $t6, 0x0($t6)
/* 5300 */ addiu  $a2, $zero, 0x9
/* 5304 */ lw     $t7, 0x0($t6)
/* 5308 */ lw     $t9, 0x14($t7)  # gDLL_objfsa[4]
/* 530C */ jalr   $t9
/* 5310 */ nop
/* 5314 */ b      .L5384
/* 5318 */ lw     $gp, 0x18($sp)
.L531C:
/* 531C */ slti   $at, $v1, 0x8
.L5320:
/* 5320 */ bnez   $at, .L535C
/* 5324 */ slti   $at, $v1, 0xC
/* 5328 */ beqz   $at, .L535C
/* 532C */ nop
/* 5330 */ lw     $t8, GOT_gDLL_objfsa($gp)
/* 5334 */ lw     $a0, 0x38($sp)
/* 5338 */ or     $a1, $a3, $zero
/* 533C */ lw     $t8, 0x0($t8)
/* 5340 */ addiu  $a2, $zero, 0x8
/* 5344 */ lw     $t2, 0x0($t8)
/* 5348 */ lw     $t9, 0x14($t2)  # gDLL_objfsa[4]
/* 534C */ jalr   $t9
/* 5350 */ nop
/* 5354 */ b      .L5384
/* 5358 */ lw     $gp, 0x18($sp)
.L535C:
/* 535C */ lw     $t3, GOT_gDLL_objfsa($gp)
/* 5360 */ lw     $a0, 0x38($sp)
/* 5364 */ or     $a1, $a3, $zero
/* 5368 */ lw     $t3, 0x0($t3)
/* 536C */ addiu  $a2, $zero, 0xB
/* 5370 */ lw     $t4, 0x0($t3)
/* 5374 */ lw     $t9, 0x14($t4)  # gDLL_objfsa[4]
/* 5378 */ jalr   $t9
/* 537C */ nop
/* 5380 */ lw     $gp, 0x18($sp)
.L5384:
/* 5384 */ or     $v0, $zero, $zero
.L5388:
/* 5388 */ lw     $ra, 0x1C($sp)
/* 538C */ addiu  $sp, $sp, 0x38
/* 5390 */ jr     $ra
/* 5394 */ nop

# state 13: follows Tricky or Kyte until the player attacks it
glabel ClubSharpClaw_stateDistracted
/* 5398 */ lui    $gp, 0x0
/* 539C */ ori    $gp, $gp, 0x0
/* 53A0 */ nop
/* 53A4 */ addiu  $sp, $sp, -0x48
/* 53A8 */ sw     $s3, 0x3C($sp)
/* 53AC */ sw     $s2, 0x38($sp)
/* 53B0 */ or     $s2, $a1, $zero
/* 53B4 */ or     $s3, $a0, $zero
/* 53B8 */ sw     $ra, 0x44($sp)
/* 53BC */ sw     $gp, 0x40($sp)
/* 53C0 */ sw     $s1, 0x34($sp)
/* 53C4 */ sw     $s0, 0x30($sp)
/* 53C8 */ sw     $a2, 0x50($sp)
/* 53CC */ lw     $t9, GOT_objGetPlayer($gp)
/* 53D0 */ lw     $s1, 0xB8($s3)
/* 53D4 */ jalr   $t9
/* 53D8 */ nop
/* 53DC */ lw     $gp, 0x40($sp)
/* 53E0 */ or     $s0, $v0, $zero
/* 53E4 */ lw     $t9, GOT_objGetSidekick($gp)
/* 53E8 */ jalr   $t9
/* 53EC */ nop
/* 53F0 */ lw     $gp, 0x40($sp)
/* 53F4 */ sw     $v0, 0x2C8($s2)
/* 53F8 */ lw     $v1, 0xB8($s0)
/* 53FC */ lw     $t6, 0x2C8($v1)
/* 5400 */ bne    $s3, $t6, .L5494
/* 5404 */ nop
/* 5408 */ beqz   $v0, .L5430
/* 540C */ or     $a0, $v0, $zero
/* 5410 */ lw     $t7, 0x68($v0)
/* 5414 */ or     $a1, $zero, $zero
/* 5418 */ or     $a2, $zero, $zero
/* 541C */ lw     $t8, 0x0($t7)
/* 5420 */ lw     $t9, 0x58($t8)
/* 5424 */ jalr   $t9
/* 5428 */ nop
/* 542C */ lw     $gp, 0x40($sp)
.L5430:
/* 5430 */ sw     $s0, 0x2C8($s2)
/* 5434 */ sb     $zero, 0x33D($s2)
/* 5438 */ lw     $t2, GOT_gDLL_baddiecontrol($gp)
/* 543C */ lh     $a3, 0x39E($s1)
/* 5440 */ addiu  $t0, $s1, 0x3B4
/* 5444 */ lw     $t2, 0x0($t2)
/* 5448 */ addiu  $t1, $zero, 0x1
/* 544C */ sw     $t1, 0x20($sp)
/* 5450 */ sw     $t0, 0x10($sp)
/* 5454 */ sw     $zero, 0x1C($sp)
/* 5458 */ sw     $zero, 0x18($sp)
/* 545C */ sw     $zero, 0x14($sp)
/* 5460 */ lw     $t3, 0x0($t2)
/* 5464 */ or     $a0, $s3, $zero
/* 5468 */ or     $a1, $s2, $zero
/* 546C */ lw     $t9, 0x28($t3)  # gDLL_baddiecontrol[9]
/* 5470 */ addiu  $a2, $s1, 0x34C
/* 5474 */ jalr   $t9
/* 5478 */ nop
/* 547C */ lbu    $t4, 0x3B0($s1)
/* 5480 */ lw     $gp, 0x40($sp)
/* 5484 */ addiu  $v0, $zero, 0x4
/* 5488 */ andi   $t5, $t4, 0xFFEF
/* 548C */ b      .L55C4
/* 5490 */ sb     $t5, 0x3B0($s1)
.L5494:
/* 5494 */ lw     $t6, GOT_gDLL_objfsa($gp)
/* 5498 */ or     $a0, $s3, $zero
/* 549C */ or     $a1, $s2, $zero
/* 54A0 */ lw     $t6, 0x0($t6)
/* 54A4 */ addiu  $a2, $zero, 0x1
/* 54A8 */ lw     $t7, 0x0($t6)
/* 54AC */ lw     $t9, 0x14($t7)  # gDLL_objfsa[4]
/* 54B0 */ jalr   $t9
/* 54B4 */ nop
/* 54B8 */ mtc1   $zero, $f0
/* 54BC */ lw     $gp, 0x40($sp)
/* 54C0 */ addiu  $s0, $s1, 0x34C
/* 54C4 */ swc1   $f0, 0x288($s2)
/* 54C8 */ swc1   $f0, 0x284($s2)
/* 54CC */ lw     $t9, GOT_bcopy($gp)
/* 54D0 */ or     $a1, $s0, $zero
/* 54D4 */ addiu  $a0, $s3, 0xC
/* 54D8 */ jalr   $t9
/* 54DC */ addiu  $a2, $zero, 0xC
/* 54E0 */ lw     $gp, 0x40($sp)
/* 54E4 */ lw     $a0, 0x2C8($s2)
/* 54E8 */ addiu  $a1, $s1, 0x358
/* 54EC */ lw     $t9, GOT_bcopy($gp)
/* 54F0 */ addiu  $a2, $zero, 0xC
/* 54F4 */ addiu  $a0, $a0, 0xC
/* 54F8 */ jalr   $t9
/* 54FC */ nop
/* 5500 */ lw     $gp, 0x40($sp)
/* 5504 */ or     $a0, $s0, $zero
/* 5508 */ addiu  $a1, $s1, 0x374
/* 550C */ lw     $t9, GOT_voxPathUpdate($gp)
/* 5510 */ jalr   $t9
/* 5514 */ nop
/* 5518 */ lbu    $t8, 0x25($s0)
/* 551C */ lw     $gp, 0x40($sp)
/* 5520 */ lui    $at, 0x4170
/* 5524 */ bnel   $t8, $zero, .L5578
/* 5528 */ mtc1   $at, $f6
/* 552C */ lw     $t0, GOT_gDLL_objfsa($gp)
/* 5530 */ mtc1   $zero, $f0
/* 5534 */ lui    $at, 0x4270
/* 5538 */ mtc1   $at, $f4
/* 553C */ lw     $a2, 0x18($s0)
/* 5540 */ lw     $a3, 0x20($s0)
/* 5544 */ lw     $t0, 0x0($t0)
/* 5548 */ swc1   $f0, 0x14($sp)
/* 554C */ swc1   $f0, 0x10($sp)
/* 5550 */ swc1   $f4, 0x18($sp)
/* 5554 */ lw     $t1, 0x0($t0)
/* 5558 */ or     $a0, $s3, $zero
/* 555C */ or     $a1, $s2, $zero
/* 5560 */ lw     $t9, 0x1C($t1)  # gDLL_objfsa[6]
/* 5564 */ jalr   $t9
/* 5568 */ nop
/* 556C */ b      .L55C0
/* 5570 */ lw     $gp, 0x40($sp)
/* 5574 */ mtc1   $at, $f6
.L5578:
/* 5578 */ lui    $at, 0x41F0
/* 557C */ mtc1   $at, $f8
/* 5580 */ lw     $t2, GOT_gDLL_objfsa($gp)
/* 5584 */ lui    $at, 0x4270
/* 5588 */ mtc1   $at, $f10
/* 558C */ lw     $a2, 0x18($s0)
/* 5590 */ lw     $a3, 0x20($s0)
/* 5594 */ lw     $t2, 0x0($t2)
/* 5598 */ swc1   $f6, 0x10($sp)
/* 559C */ swc1   $f8, 0x14($sp)
/* 55A0 */ swc1   $f10, 0x18($sp)
/* 55A4 */ lw     $t3, 0x0($t2)
/* 55A8 */ or     $a0, $s3, $zero
/* 55AC */ or     $a1, $s2, $zero
/* 55B0 */ lw     $t9, 0x1C($t3)  # gDLL_objfsa[6]
/* 55B4 */ jalr   $t9
/* 55B8 */ nop
/* 55BC */ lw     $gp, 0x40($sp)
.L55C0:
/* 55C0 */ or     $v0, $zero, $zero
.L55C4:
/* 55C4 */ lw     $ra, 0x44($sp)
/* 55C8 */ lw     $s0, 0x30($sp)
/* 55CC */ lw     $s1, 0x34($sp)
/* 55D0 */ lw     $s2, 0x38($sp)
/* 55D4 */ lw     $s3, 0x3C($sp)
/* 55D8 */ jr     $ra
/* 55DC */ addiu  $sp, $sp, 0x48

dll_rodata
ro_0:
    .word 0x3FB1EB85  # 1.39f
ro_4:
    .word 0xC77FFF00  # -65535f
ro_8:
    .word 0x477FFF00  # 65535f
ro_C:
    .word 0x3C23D70A  # 0.01f
ro_10:
    .word 0x46FFFE00  # 32767f
ro_14:
    .word 0x3A83126F  # 0.001f
ro_18:
    .word 0x3A83126F  # 0.001f
ro_1C:
    .word 0x3C656042  # 0.014f
ro_20:
    .word 0x3C75C28F  # 0.015f
ro_24:
    .word 0x3BA3D70A  # 0.005f
ro_28:
    .word 0x3D4CCCCD  # 0.05f
ro_2C:
    .word 0x3E4CCCCD  # 0.2f
ro_30:
    .word 0x3CCCCCCD  # 0.025f
ro_34:
    .word 0x3BA3D70A  # 0.005f
ro_38:
    .word 0x3D0F5C29  # 0.035f
ro_3C:
    .word 0x3D0F5C29  # 0.035f
ro_40:
    .word 0x3D0F5C29  # 0.035f
ro_44:
    .word 0x3D0F5C29  # 0.035f
ro_48:
    .word 0x3D09A027  # 0.0336f
ro_4C:
    .word 0x3D09A027  # 0.0336f
ro_50:
    .word 0x3CE56041  # 0.028f
ro_54:
    .word 0x3CE56041  # 0.028f
ro_58:
    .word 0x3D48B439  # 0.049f
ro_5C:
    .word 0x3D48B439  # 0.049f
ro_60:
    .word 0x3B7F9724  # 0.0039f
ro_64:
    .word 0x3B9374BC  # 0.0045f
ro_68:
    .word 0x3BC49BA6  # 0.006f
ro_6C:
    .word 0x3CAC0831  # 0.021f
ro_70:
    .word 0x3C378035  # 0.0112f
ro_74:
    .word 0x3C95182B  # 0.0182f
ro_78:
    .word 0x3C95182B  # 0.0182f
ro_7C:
    .word 0x3CAC0831  # 0.021f
ro_80:
    .word 0x3BE56042  # 0.007f
ro_84:
    .word 0x3C75C28F  # 0.015f
ro_88:
    .word 0x3BA3D70A  # 0.005f
ro_8C:
    .word 0x3E99999A  # 0.3f
ro_90:
    .word 0x3C23D70A  # 0.01f
ro_94:
    .word 0x3F0CCCCD  # 0.55f
ro_98:
    .word 0x3F0CCCCD  # 0.55f
    .word 0x00000000

dll_data
data_0:
    .word 0x00000013
    .word 0x00000013
    .word 0x00000015
    .word 0x00000015
    .word 0x00000015
    .word 0x00000013
    .word 0x00000013
    .word 0x00000013
    .word 0x00000013
    .word 0x00000013
    .word 0x00000013
    .word 0x00000015
    .word 0x00000015
    .word 0x00000015
    .word 0x00000015
    .word 0x00000013
    .word 0x00000015
    .word 0x00000013
    .word 0x00000013
    .word 0x00000013
    .word 0x00000013
    .word 0x00000015
    .word 0x00000013
    .word 0x00000014
    .word 0x00000013
    .word 0x00000013
    .word 0x00000013
    .word 0x00000015
data_70:
    .word 0x0000010D
    .word 0x0000010D
    .word 0x0000010C
    .word 0x0000010A
    .word 0x0000010A
    .word 0x0000010B
    .word 0x0000010B
    .word 0x0000010B
    .word 0x0000010A
data_94:
    .word 0xFFFFFF01
    .word 0xFFFFFFFF
    .word 0xFFFFFFFF
    .word 0x0101FFFF
    .word 0xFFFFFFFF
    .word 0xFFFFFFFF
    .word 0x01FFFFFF
data_B0:
    .word 0x00610062
    .word 0x0069006A
    .word 0x00650066
    .word 0x006D006E
    .word 0x02800281
data_C4:
    .word 0x00000169
data_C8:
    .word 0x0000016A
data_CC:
    .word 0x0000016B
data_D0:
    .word 0x00000236
    .word 0x00000237
    .word 0x00000238
    .word 0x00000239
    .word 0x0000023A
data_E4:
    .word 0x0000023B
    .word 0x0000023F
    .word 0x0000023D
    .word 0x0000023E
    .word 0x00000240
    .word 0x0000023C
data_FC:
    .word 0x000000B6
    .word 0x00000099
    .word 0x00000090
    .word 0x00000091
data_10C:
    .word 0x00000374
    .word 0x00000375
    .word 0x00000376
    .word 0x0000025B
    .word 0x0000025C
data_120:
    .word 0x00000377
    .word 0x00000378
    .word 0x00000379
    .word 0x0000025B
    .word 0x0000025C
data_134:
    .word 0x00000001
    .word 0x00020000
data_13C:
    .word 0x00000004
    .word 0x00020000
data_144:
    .word 0x00150017
    .word 0x00180013
data_14C:
    .word 0x00000000
    .word 0x3D4CCCCD  # 0.05f
    .word 0x3CF5C28F  # 0.03f
    .word 0x3F333333  # 0.7f
    .word 0x3F2E147B  # 0.68f
    .word 0x3F866666  # 1.05f
data_164:
    .word 0x00000002
    .word 0x00000003
data_16C:
    .word 0x00000011
    .word 0x0000010F
    .word 0x00000115
    .word 0x0000013A
    .word 0x0000016E
    .word 0x0000019F
    .word 0x00000237
    .word 0x00000244
data_18C:
    .word 0x00000002
    .word 0x00000000
    .word 0x00020000
    .word 0x00020300
    .word 0x00000003
    .word 0x00020000
    .word 0x01040302
    .word 0x00000000
    .word 0x00000000
data_1B0:
    .word 0x00000006
    .word 0x00000069
    .word 0x00000069
    .word 0x000000FF
data_1C0:
    .word 0x02060167
    .word 0x01650206
data_1C8:
    .word 0x02060167
    .word 0x01650206

dll_bss
bss_0: .space 0x20
bss_20: .space 0x68
bss_88: .space 0x38
