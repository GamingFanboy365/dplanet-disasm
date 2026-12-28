# DLL 216 (id 0x8007): SandEels (objects: SandEels, SandSnakes, SnowWormMed, SnowWormLarge)
# text 0x3D90, rodata 0x90, data 0x140, bss 0x60
.include "dll.inc"

dll_header 9, 1, 1
dll_ctor   SandEels_ctor
dll_dtor   SandEels_dtor
dll_export SandEels_setup  # 0
dll_export SandEels_control  # 1
dll_export SandEels_update  # 2
dll_export SandEels_print  # 3
dll_export SandEels_free  # 4
dll_export SandEels_getModelFlags  # 5
dll_export SandEels_getStateSize  # 6
dll_export SandEels_getMoveState  # 7
dll_export SandEels_receiveOrder  # 8
dll_header_end

dll_got
got_import gDLL_baddiecontrol, 0x10
got_import objSetAnim, 0x14
got_import gDLL_objfsa, 0x18
got_import gDLL_gameplay, 0x1C
got_import gDLL_amsfx, 0x20
got_import gDLL_animseq, 0x24
got_import objSetNextColour, 0x28
got_import objDrawModel, 0x2C
got_import gDLL_partpoints, 0x30
got_import camDisableShakeOffset, 0x34
got_import objFreeObjectType, 0x38
got_import objFreeObject, 0x3C
got_import objGetPlayer, 0x40
got_import sqrtf, 0x44
got_import D_8008C958, 0x48
got_import gDLL_partfx, 0x4C
got_import D_8008C950, 0x50
got_import mathRnd, 0x54
got_import objGetAttachMatrix, 0x58
got_import memcpy, 0x5C
got_import objGetAttachPoint, 0x60
got_import mathSinF, 0x64
got_import mathCosF, 0x68
got_import mtxfTransformPoint, 0x6C
got_import camEnableShakeOffset, 0x70
got_import camSetShake, 0x74
got_import objNewPlacement, 0x78
got_import objSetupObject, 0x7C
got_import hitAddExtraObject, 0x80
got_import bitTableSet, 0x84
got_import objHitsOff, 0x88
got_import objSendMessageToAll, 0x8C
got_import bcopy, 0x90
got_import voxPathUpdate, 0x94
dll_gp_relocs
    .word SandEels_initStates
    .word SandEels_ctor
    .word SandEels_setup
    .word SandEels_control
    .word SandEels_update
    .word SandEels_print
    .word SandEels_free
    .word SandEels_receiveOrder
    .word SandEels_updateCommon
    .word SandEels_updateFight
    .word SandEels_lookForTarget
    .word SandEels_updateHeadPoints
    .word SandEels_sandEffects
    .word SandEels_createSpit
    .word SandEels_moveStateRise
    .word SandEels_moveStateRiseFast
    .word SandEels_moveStateWithdraw
    .word SandEels_moveStateDuck
    .word SandEels_moveStateBurrow
    .word SandEels_moveStateAttackA
    .word SandEels_moveStateAttackB
    .word SandEels_moveStateCreep
    .word SandEels_moveStateWait
    .word SandEels_moveStateSpit
    .word SandEels_moveStateHurt
    .word SandEels_moveStateDive
    .word SandEels_moveStateRecoil
    .word SandEels_moveStateDie
    .word SandEels_stateRise
    .word SandEels_stateHurt
    .word SandEels_stateDie
    .word SandEels_stateDead
    .word SandEels_stateWithdraw
    .word SandEels_stateDuck
    .word SandEels_stateBurrowToEnemy
    .word SandEels_stateFight
dll_data_relocs
dll_got_end

dll_text

# fills the tables of 14 move states and 8 logic states
glabel SandEels_initStates
/* 0000 */ lui    $gp, 0x0
/* 0004 */ ori    $gp, $gp, 0x0
/* 0008 */ nop
/* 000C */ lw     $v0, GOT_bss($gp)
/* 0010 */ lw     $v1, GOT_bss($gp)
/* 0014 */ addiu  $v0, $v0, %lo(bss_0)
/* 0018 */ addiu  $v1, $v1, %lo(bss_38)
/* 001C */ lw     $t6, GOT_text($gp)
/* 0020 */ lw     $t7, GOT_text($gp)
/* 0024 */ lw     $t8, GOT_text($gp)
/* 0028 */ addiu  $t6, $t6, %lo(SandEels_moveStateRise)
/* 002C */ addiu  $t7, $t7, %lo(SandEels_moveStateRiseFast)
/* 0030 */ sw     $t6, 0x0($v0)
/* 0034 */ sw     $t7, 0x4($v0)
/* 0038 */ lw     $t9, GOT_text($gp)
/* 003C */ lw     $t0, GOT_text($gp)
/* 0040 */ lw     $t1, GOT_text($gp)
/* 0044 */ lw     $t2, GOT_text($gp)
/* 0048 */ lw     $t3, GOT_text($gp)
/* 004C */ lw     $t4, GOT_text($gp)
/* 0050 */ lw     $t5, GOT_text($gp)
/* 0054 */ lw     $t6, GOT_text($gp)
/* 0058 */ lw     $t7, GOT_text($gp)
/* 005C */ addiu  $t8, $t8, %lo(SandEels_moveStateWithdraw)
/* 0060 */ addiu  $t9, $t9, %lo(SandEels_moveStateDuck)
/* 0064 */ addiu  $t0, $t0, %lo(SandEels_moveStateBurrow)
/* 0068 */ addiu  $t1, $t1, %lo(SandEels_moveStateAttackA)
/* 006C */ addiu  $t2, $t2, %lo(SandEels_moveStateAttackB)
/* 0070 */ addiu  $t3, $t3, %lo(SandEels_moveStateCreep)
/* 0074 */ addiu  $t4, $t4, %lo(SandEels_moveStateWait)
/* 0078 */ addiu  $t5, $t5, %lo(SandEels_moveStateSpit)
/* 007C */ addiu  $t6, $t6, %lo(SandEels_moveStateHurt)
/* 0080 */ addiu  $t7, $t7, %lo(SandEels_moveStateDive)
/* 0084 */ sw     $t8, 0x8($v0)
/* 0088 */ sw     $t9, 0xC($v0)
/* 008C */ sw     $t0, 0x10($v0)
/* 0090 */ sw     $t1, 0x14($v0)
/* 0094 */ sw     $t2, 0x18($v0)
/* 0098 */ sw     $t3, 0x1C($v0)
/* 009C */ sw     $t4, 0x20($v0)
/* 00A0 */ sw     $t5, 0x24($v0)
/* 00A4 */ sw     $t6, 0x28($v0)
/* 00A8 */ sw     $t7, 0x2C($v0)
/* 00AC */ lw     $t8, GOT_text($gp)
/* 00B0 */ lw     $t9, GOT_text($gp)
/* 00B4 */ lw     $t0, GOT_text($gp)
/* 00B8 */ lw     $t1, GOT_text($gp)
/* 00BC */ lw     $t2, GOT_text($gp)
/* 00C0 */ lw     $t3, GOT_text($gp)
/* 00C4 */ lw     $t4, GOT_text($gp)
/* 00C8 */ lw     $t5, GOT_text($gp)
/* 00CC */ lw     $t6, GOT_text($gp)
/* 00D0 */ lw     $t7, GOT_text($gp)
/* 00D4 */ addiu  $t8, $t8, %lo(SandEels_moveStateRecoil)
/* 00D8 */ addiu  $t9, $t9, %lo(SandEels_moveStateDie)
/* 00DC */ addiu  $t0, $t0, %lo(SandEels_stateRise)
/* 00E0 */ addiu  $t1, $t1, %lo(SandEels_stateHurt)
/* 00E4 */ addiu  $t2, $t2, %lo(SandEels_stateDie)
/* 00E8 */ addiu  $t3, $t3, %lo(SandEels_stateDead)
/* 00EC */ addiu  $t4, $t4, %lo(SandEels_stateWithdraw)
/* 00F0 */ addiu  $t5, $t5, %lo(SandEels_stateDuck)
/* 00F4 */ addiu  $t6, $t6, %lo(SandEels_stateBurrowToEnemy)
/* 00F8 */ addiu  $t7, $t7, %lo(SandEels_stateFight)
/* 00FC */ sw     $t8, 0x30($v0)
/* 0100 */ sw     $t9, 0x34($v0)
/* 0104 */ sw     $t0, 0x0($v1)
/* 0108 */ sw     $t1, 0x4($v1)
/* 010C */ sw     $t2, 0x8($v1)
/* 0110 */ sw     $t3, 0xC($v1)
/* 0114 */ sw     $t4, 0x10($v1)
/* 0118 */ sw     $t5, 0x14($v1)
/* 011C */ sw     $t6, 0x18($v1)
/* 0120 */ sw     $t7, 0x1C($v1)
/* 0124 */ jr     $ra
/* 0128 */ nop

glabel SandEels_ctor
/* 012C */ lui    $gp, 0x0
/* 0130 */ ori    $gp, $gp, 0x0
/* 0134 */ nop
/* 0138 */ addiu  $sp, $sp, -0x20
/* 013C */ sw     $ra, 0x1C($sp)
/* 0140 */ sw     $gp, 0x18($sp)
/* 0144 */ sw     $a0, 0x20($sp)
/* 0148 */ lw     $t9, GOT_text($gp)
/* 014C */ addiu  $t9, $t9, %lo(SandEels_initStates)
/* 0150 */ jalr   $t9
/* 0154 */ nop
/* 0158 */ lw     $gp, 0x18($sp)
/* 015C */ lw     $ra, 0x1C($sp)
/* 0160 */ addiu  $sp, $sp, 0x20
/* 0164 */ jr     $ra
/* 0168 */ nop

glabel SandEels_dtor
/* 016C */ sw     $a0, 0x0($sp)
/* 0170 */ jr     $ra
/* 0174 */ nop

# export 0
glabel SandEels_setup
/* 0178 */ lui    $gp, 0x0
/* 017C */ ori    $gp, $gp, 0x0
/* 0180 */ nop
/* 0184 */ addiu  $sp, $sp, -0x30
/* 0188 */ sw     $ra, 0x2C($sp)
/* 018C */ sw     $gp, 0x28($sp)
/* 0190 */ sw     $s0, 0x24($sp)
/* 0194 */ lw     $s0, 0xB8($a0)
/* 0198 */ beqz   $a2, .L1A4
/* 019C */ addiu  $v0, $zero, 0x6
/* 01A0 */ addiu  $v0, $zero, 0x7
.L1A4:
/* 01A4 */ lbu    $t6, 0x2B($a1)
/* 01A8 */ addiu  $t0, $zero, 0x8
/* 01AC */ addiu  $t1, $zero, 0x102
/* 01B0 */ andi   $t7, $t6, 0x20
/* 01B4 */ bnez   $t7, .L1C4
/* 01B8 */ lui    $at, 0x41A0
/* 01BC */ ori    $t8, $v0, 0x8
/* 01C0 */ andi   $v0, $t8, 0xFF
.L1C4:
/* 01C4 */ lw     $t2, GOT_gDLL_baddiecontrol($gp)
/* 01C8 */ mtc1   $at, $f4
/* 01CC */ sw     $t0, 0x10($sp)
/* 01D0 */ lw     $t2, 0x0($t2)
/* 01D4 */ sw     $t1, 0x14($sp)
/* 01D8 */ sw     $v0, 0x18($sp)
/* 01DC */ sw     $a0, 0x30($sp)
/* 01E0 */ swc1   $f4, 0x1C($sp)
/* 01E4 */ lw     $t3, 0x0($t2)
/* 01E8 */ or     $a2, $s0, $zero
/* 01EC */ addiu  $a3, $zero, 0xE
/* 01F0 */ lw     $t9, 0x58($t3)  # gDLL_baddiecontrol[21]
/* 01F4 */ jalr   $t9
/* 01F8 */ nop
/* 01FC */ lw     $a0, 0x30($sp)
/* 0200 */ lw     $gp, 0x28($sp)
/* 0204 */ lui    $at, 0x4F80
/* 0208 */ sw     $zero, 0xBC($a0)
/* 020C */ lhu    $t4, 0x3E2($s0)
/* 0210 */ addiu  $t5, $zero, 0x6E
/* 0214 */ addiu  $a1, $zero, 0x8
/* 0218 */ mtc1   $t4, $f6
/* 021C */ bgez   $t4, .L230
/* 0220 */ cvt.s.w $f8, $f6
/* 0224 */ mtc1   $at, $f10
/* 0228 */ nop
/* 022C */ add.s  $f8, $f8, $f10
.L230:
/* 0230 */ lui    $at, 0x3F00
/* 0234 */ mtc1   $at, $f16
/* 0238 */ lui    $at, 0x425C
/* 023C */ mtc1   $at, $f4
/* 0240 */ mul.s  $f18, $f8, $f16
/* 0244 */ c.lt.s $f18, $f4
/* 0248 */ nop
/* 024C */ bc1f   .L258
/* 0250 */ nop
/* 0254 */ sh     $t5, 0x3E2($s0)
.L258:
/* 0258 */ lw     $t9, GOT_objSetAnim($gp)
/* 025C */ addiu  $a2, $zero, 0x0
/* 0260 */ or     $a3, $zero, $zero
/* 0264 */ jalr   $t9
/* 0268 */ sw     $a0, 0x30($sp)
/* 026C */ lw     $a0, 0x30($sp)
/* 0270 */ lw     $gp, 0x28($sp)
/* 0274 */ or     $a1, $s0, $zero
/* 0278 */ lbu    $t6, 0xAF($a0)
/* 027C */ lw     $t8, GOT_gDLL_objfsa($gp)
/* 0280 */ or     $a2, $zero, $zero
/* 0284 */ ori    $t7, $t6, 0x8
/* 0288 */ sb     $t7, 0xAF($a0)
/* 028C */ lw     $t8, 0x0($t8)
/* 0290 */ lw     $t0, 0x0($t8)
/* 0294 */ lw     $t9, 0x14($t0)  # gDLL_objfsa[4]
/* 0298 */ jalr   $t9
/* 029C */ nop
/* 02A0 */ lw     $gp, 0x28($sp)
/* 02A4 */ sh     $zero, 0x268($s0)
/* 02A8 */ sb     $zero, 0x25B($s0)
/* 02AC */ lw     $ra, 0x2C($sp)
/* 02B0 */ lw     $s0, 0x24($sp)
/* 02B4 */ addiu  $sp, $sp, 0x30
/* 02B8 */ jr     $ra
/* 02BC */ nop

# export 1
glabel SandEels_control
/* 02C0 */ lui    $gp, 0x0
/* 02C4 */ ori    $gp, $gp, 0x0
/* 02C8 */ nop
/* 02CC */ addiu  $sp, $sp, -0x38
/* 02D0 */ sw     $s0, 0x24($sp)
/* 02D4 */ or     $s0, $a0, $zero
/* 02D8 */ sw     $ra, 0x34($sp)
/* 02DC */ sw     $gp, 0x30($sp)
/* 02E0 */ sw     $s2, 0x2C($sp)
/* 02E4 */ sw     $s1, 0x28($sp)
/* 02E8 */ lw     $t6, 0xDC($s0)
/* 02EC */ lw     $s1, 0xB8($s0)
/* 02F0 */ lw     $s2, 0x4C($s0)
/* 02F4 */ beql   $t6, $zero, .L40C
/* 02F8 */ lw     $t3, 0xE0($s0)
/* 02FC */ lh     $t7, 0x268($s1)
/* 0300 */ addiu  $at, $zero, 0x3
/* 0304 */ bne    $t7, $at, .L31C
/* 0308 */ nop
/* 030C */ lbu    $t8, 0x3B0($s1)
/* 0310 */ andi   $t9, $t8, 0x1
/* 0314 */ beql   $t9, $zero, .L540
/* 0318 */ lw     $ra, 0x34($sp)
.L31C:
/* 031C */ lw     $t0, GOT_gDLL_gameplay($gp)
/* 0320 */ lw     $a0, 0x14($s2)
/* 0324 */ lw     $t0, 0x0($t0)
/* 0328 */ lw     $t1, 0x0($t0)
/* 032C */ lw     $t9, 0x68($t1)  # gDLL_gameplay[25]
/* 0330 */ jalr   $t9
/* 0334 */ nop
/* 0338 */ beqz   $v0, .L53C
/* 033C */ lw     $gp, 0x30($sp)
/* 0340 */ lw     $t5, GOT_gDLL_baddiecontrol($gp)
/* 0344 */ lui    $at, 0x41A0
/* 0348 */ mtc1   $at, $f4
/* 034C */ lw     $t5, 0x0($t5)
/* 0350 */ addiu  $t2, $zero, 0x8
/* 0354 */ addiu  $t3, $zero, 0x102
/* 0358 */ addiu  $t4, $zero, 0x26
/* 035C */ sw     $t4, 0x18($sp)
/* 0360 */ sw     $t3, 0x14($sp)
/* 0364 */ sw     $t2, 0x10($sp)
/* 0368 */ swc1   $f4, 0x1C($sp)
/* 036C */ lw     $t6, 0x0($t5)
/* 0370 */ or     $a0, $s0, $zero
/* 0374 */ or     $a1, $s2, $zero
/* 0378 */ lw     $t9, 0x58($t6)  # gDLL_baddiecontrol[21]
/* 037C */ or     $a2, $s1, $zero
/* 0380 */ addiu  $a3, $zero, 0xE
/* 0384 */ jalr   $t9
/* 0388 */ nop
/* 038C */ lw     $gp, 0x30($sp)
/* 0390 */ sh     $zero, 0x3B6($s1)
/* 0394 */ sw     $zero, 0x18($sp)
/* 0398 */ lw     $t7, GOT_gDLL_amsfx($gp)
/* 039C */ sw     $zero, 0x14($sp)
/* 03A0 */ sw     $zero, 0x10($sp)
/* 03A4 */ lw     $t7, 0x0($t7)
/* 03A8 */ or     $a0, $s0, $zero
/* 03AC */ addiu  $a1, $zero, 0xB20
/* 03B0 */ lw     $t8, 0x0($t7)
/* 03B4 */ addiu  $a2, $zero, 0x7F
/* 03B8 */ or     $a3, $zero, $zero
/* 03BC */ lw     $t9, 0xC($t8)  # gDLL_amsfx[2]
/* 03C0 */ jalr   $t9
/* 03C4 */ nop
/* 03C8 */ lw     $gp, 0x30($sp)
/* 03CC */ or     $a0, $s0, $zero
/* 03D0 */ addiu  $a1, $zero, 0x8
/* 03D4 */ lw     $t9, GOT_objSetAnim($gp)
/* 03D8 */ addiu  $a2, $zero, 0x0
/* 03DC */ addiu  $a3, $zero, 0x10
/* 03E0 */ jalr   $t9
/* 03E4 */ nop
/* 03E8 */ lw     $gp, 0x30($sp)
/* 03EC */ sb     $zero, 0x33A($s1)
/* 03F0 */ lbu    $t1, 0xAF($s0)
/* 03F4 */ addiu  $t0, $zero, 0xFF
/* 03F8 */ sb     $t0, 0x36($s0)
/* 03FC */ ori    $t2, $t1, 0x8
/* 0400 */ b      .L53C
/* 0404 */ sb     $t2, 0xAF($s0)
/* 0408 */ lw     $t3, 0xE0($s0)
.L40C:
/* 040C */ bnez   $t3, .L460
/* 0410 */ nop
/* 0414 */ lwc1   $f6, 0x8($s2)
/* 0418 */ lw     $t4, GOT_gDLL_animseq($gp)
/* 041C */ or     $a1, $s0, $zero
/* 0420 */ swc1   $f6, 0xC($s0)
/* 0424 */ lwc1   $f8, 0xC($s2)
/* 0428 */ addiu  $a2, $zero, -0x1
/* 042C */ swc1   $f8, 0x10($s0)
/* 0430 */ lwc1   $f10, 0x10($s2)
/* 0434 */ swc1   $f10, 0x14($s0)
/* 0438 */ lw     $t4, 0x0($t4)
/* 043C */ lb     $a0, 0x2E($s2)
/* 0440 */ lw     $t5, 0x0($t4)
/* 0444 */ lw     $t9, 0x48($t5)  # gDLL_animseq[17]
/* 0448 */ jalr   $t9
/* 044C */ nop
/* 0450 */ lw     $gp, 0x30($sp)
/* 0454 */ addiu  $t6, $zero, 0x1
/* 0458 */ b      .L53C
/* 045C */ sw     $t6, 0xE0($s0)
.L460:
/* 0460 */ lw     $t7, GOT_gDLL_baddiecontrol($gp)
/* 0464 */ or     $a0, $s0, $zero
/* 0468 */ or     $a1, $s1, $zero
/* 046C */ lw     $t7, 0x0($t7)
/* 0470 */ or     $a2, $zero, $zero
/* 0474 */ lw     $t8, 0x0($t7)
/* 0478 */ lw     $t9, 0x30($t8)  # gDLL_baddiecontrol[11]
/* 047C */ jalr   $t9
/* 0480 */ nop
/* 0484 */ bnez   $v0, .L494
/* 0488 */ lw     $gp, 0x30($sp)
/* 048C */ b      .L53C
/* 0490 */ sh     $zero, 0x3B6($s1)
.L494:
/* 0494 */ lw     $t9, GOT_text($gp)
/* 0498 */ or     $a0, $s0, $zero
/* 049C */ or     $a1, $s1, $zero
/* 04A0 */ addiu  $t9, $t9, %lo(SandEels_updateCommon)
/* 04A4 */ jalr   $t9
/* 04A8 */ or     $a2, $s1, $zero
/* 04AC */ lw     $gp, 0x30($sp)
/* 04B0 */ or     $a0, $s0, $zero
/* 04B4 */ or     $a1, $s1, $zero
/* 04B8 */ lw     $t9, GOT_text($gp)
/* 04BC */ addiu  $t9, $t9, %lo(SandEels_sandEffects)
/* 04C0 */ jalr   $t9
/* 04C4 */ nop
/* 04C8 */ lh     $t0, 0x3B6($s1)
/* 04CC */ lw     $gp, 0x30($sp)
/* 04D0 */ bnez   $t0, .L4F8
/* 04D4 */ nop
/* 04D8 */ lw     $t9, GOT_text($gp)
/* 04DC */ or     $a0, $s0, $zero
/* 04E0 */ or     $a1, $s1, $zero
/* 04E4 */ addiu  $t9, $t9, %lo(SandEels_lookForTarget)
/* 04E8 */ jalr   $t9
/* 04EC */ or     $a2, $s1, $zero
/* 04F0 */ b      .L514
/* 04F4 */ lw     $gp, 0x30($sp)
.L4F8:
/* 04F8 */ lw     $t9, GOT_text($gp)
/* 04FC */ or     $a0, $s0, $zero
/* 0500 */ or     $a1, $s1, $zero
/* 0504 */ addiu  $t9, $t9, %lo(SandEels_updateFight)
/* 0508 */ jalr   $t9
/* 050C */ or     $a2, $s1, $zero
/* 0510 */ lw     $gp, 0x30($sp)
.L514:
/* 0514 */ lbu    $t1, 0x3B0($s1)
/* 0518 */ lui    $at, 0x4100
/* 051C */ andi   $t2, $t1, 0x2
/* 0520 */ beql   $t2, $zero, .L540
/* 0524 */ lw     $ra, 0x34($sp)
/* 0528 */ lwc1   $f16, 0xC($s2)
/* 052C */ mtc1   $at, $f18
/* 0530 */ nop
/* 0534 */ sub.s  $f4, $f16, $f18
/* 0538 */ swc1   $f4, 0x10($s0)
.L53C:
/* 053C */ lw     $ra, 0x34($sp)
.L540:
/* 0540 */ lw     $s0, 0x24($sp)
/* 0544 */ lw     $s1, 0x28($sp)
/* 0548 */ lw     $s2, 0x2C($sp)
/* 054C */ jr     $ra
/* 0550 */ addiu  $sp, $sp, 0x38

# export 2
glabel SandEels_update
/* 0554 */ lui    $gp, 0x0
/* 0558 */ ori    $gp, $gp, 0x0
/* 055C */ nop
/* 0560 */ addiu  $sp, $sp, -0x20
/* 0564 */ sw     $ra, 0x1C($sp)
/* 0568 */ sw     $gp, 0x18($sp)
/* 056C */ lw     $t6, GOT_gDLL_objfsa($gp)
/* 0570 */ lw     $a2, GOT_bss($gp)
/* 0574 */ lw     $a1, 0xB8($a0)
/* 0578 */ lw     $t6, 0x0($t6)
/* 057C */ addiu  $a2, $a2, %lo(bss_0)
/* 0580 */ lw     $t7, 0x0($t6)
/* 0584 */ lw     $t9, 0xC($t7)  # gDLL_objfsa[2]
/* 0588 */ jalr   $t9
/* 058C */ nop
/* 0590 */ lw     $gp, 0x18($sp)
/* 0594 */ lw     $ra, 0x1C($sp)
/* 0598 */ addiu  $sp, $sp, 0x20
/* 059C */ jr     $ra
/* 05A0 */ nop

# export 3
glabel SandEels_print
/* 05A4 */ lui    $gp, 0x0
/* 05A8 */ ori    $gp, $gp, 0x0
/* 05AC */ nop
/* 05B0 */ addiu  $sp, $sp, -0x38
/* 05B4 */ sw     $s1, 0x24($sp)
/* 05B8 */ or     $s1, $a0, $zero
/* 05BC */ sw     $ra, 0x2C($sp)
/* 05C0 */ sw     $gp, 0x28($sp)
/* 05C4 */ sw     $s0, 0x20($sp)
/* 05C8 */ sw     $a1, 0x3C($sp)
/* 05CC */ sw     $a2, 0x40($sp)
/* 05D0 */ sw     $a3, 0x44($sp)
/* 05D4 */ lb     $t6, 0x4F($sp)
/* 05D8 */ lw     $s0, 0xB8($s1)
/* 05DC */ beql   $t6, $zero, .L79C
/* 05E0 */ lw     $ra, 0x2C($sp)
/* 05E4 */ lw     $t7, 0xDC($s1)
/* 05E8 */ bnel   $t7, $zero, .L79C
/* 05EC */ lw     $ra, 0x2C($sp)
/* 05F0 */ lh     $t8, 0x3B6($s0)
/* 05F4 */ beql   $t8, $zero, .L79C
/* 05F8 */ lw     $ra, 0x2C($sp)
/* 05FC */ lwc1   $f0, 0x3E8($s0)
/* 0600 */ mtc1   $zero, $f4
/* 0604 */ addiu  $a3, $zero, 0x1
/* 0608 */ c.eq.s $f4, $f0
/* 060C */ nop
/* 0610 */ bc1t   .L6B8
/* 0614 */ nop
/* 0618 */ cfc1   $t9, $31
/* 061C */ ctc1   $a3, $31
/* 0620 */ addiu  $a0, $zero, 0xC8
/* 0624 */ or     $a1, $zero, $zero
/* 0628 */ cvt.w.s $f6, $f0
/* 062C */ or     $a2, $zero, $zero
/* 0630 */ lui    $at, 0x4F00
/* 0634 */ cfc1   $a3, $31
/* 0638 */ nop
/* 063C */ andi   $a3, $a3, 0x78
/* 0640 */ beql   $a3, $zero, .L690
/* 0644 */ mfc1   $a3, $f6
/* 0648 */ mtc1   $at, $f6
/* 064C */ addiu  $a3, $zero, 0x1
/* 0650 */ sub.s  $f6, $f0, $f6
/* 0654 */ ctc1   $a3, $31
/* 0658 */ nop
/* 065C */ cvt.w.s $f6, $f6
/* 0660 */ cfc1   $a3, $31
/* 0664 */ nop
/* 0668 */ andi   $a3, $a3, 0x78
/* 066C */ bnez   $a3, .L684
/* 0670 */ nop
/* 0674 */ mfc1   $a3, $f6
/* 0678 */ lui    $at, 0x8000
/* 067C */ b      .L69C
/* 0680 */ or     $a3, $a3, $at
.L684:
/* 0684 */ b      .L69C
/* 0688 */ addiu  $a3, $zero, -0x1
/* 068C */ mfc1   $a3, $f6
.L690:
/* 0690 */ nop
/* 0694 */ bltz   $a3, .L684
/* 0698 */ nop
.L69C:
/* 069C */ ctc1   $t9, $31
/* 06A0 */ lw     $t9, GOT_objSetNextColour($gp)
/* 06A4 */ andi   $t0, $a3, 0xFF
/* 06A8 */ or     $a3, $t0, $zero
/* 06AC */ jalr   $t9
/* 06B0 */ nop
/* 06B4 */ lw     $gp, 0x28($sp)
.L6B8:
/* 06B8 */ lw     $t9, GOT_objDrawModel($gp)
/* 06BC */ lui    $at, 0x3F80
/* 06C0 */ mtc1   $at, $f8
/* 06C4 */ lw     $t1, 0x48($sp)
/* 06C8 */ or     $a0, $s1, $zero
/* 06CC */ lw     $a1, 0x3C($sp)
/* 06D0 */ lw     $a2, 0x40($sp)
/* 06D4 */ lw     $a3, 0x44($sp)
/* 06D8 */ sw     $t1, 0x10($sp)
/* 06DC */ jalr   $t9
/* 06E0 */ swc1   $f8, 0x14($sp)
/* 06E4 */ lw     $gp, 0x28($sp)
/* 06E8 */ or     $a0, $s1, $zero
/* 06EC */ or     $a1, $s0, $zero
/* 06F0 */ lw     $t9, GOT_text($gp)
/* 06F4 */ addiu  $t9, $t9, %lo(SandEels_updateHeadPoints)
/* 06F8 */ jalr   $t9
/* 06FC */ nop
/* 0700 */ lhu    $v0, 0x3B2($s0)
/* 0704 */ lw     $gp, 0x28($sp)
/* 0708 */ andi   $t2, $v0, 0x60
/* 070C */ beqz   $t2, .L798
/* 0710 */ andi   $t3, $v0, 0x20
/* 0714 */ beqz   $t3, .L770
/* 0718 */ nop
/* 071C */ lw     $t4, GOT_gDLL_partpoints($gp)
/* 0720 */ addiu  $a2, $s0, 0x3E8
/* 0724 */ sw     $a2, 0x30($sp)
/* 0728 */ lw     $t4, 0x0($t4)
/* 072C */ or     $a0, $s1, $zero
/* 0730 */ addiu  $a1, $zero, 0x330
/* 0734 */ lw     $t5, 0x0($t4)
/* 0738 */ lw     $t9, 0xC($t5)  # gDLL_partpoints[2]
/* 073C */ jalr   $t9
/* 0740 */ nop
/* 0744 */ lw     $gp, 0x28($sp)
/* 0748 */ lw     $a2, 0x30($sp)
/* 074C */ or     $a0, $s1, $zero
/* 0750 */ lw     $t6, GOT_gDLL_partpoints($gp)
/* 0754 */ addiu  $a1, $zero, 0x330
/* 0758 */ lw     $t6, 0x0($t6)
/* 075C */ lw     $t7, 0x0($t6)
/* 0760 */ lw     $t9, 0xC($t7)  # gDLL_partpoints[2]
/* 0764 */ jalr   $t9
/* 0768 */ nop
/* 076C */ lw     $gp, 0x28($sp)
.L770:
/* 0770 */ lw     $t8, GOT_gDLL_partpoints($gp)
/* 0774 */ or     $a0, $s1, $zero
/* 0778 */ addiu  $a1, $zero, 0x32F
/* 077C */ lw     $t8, 0x0($t8)
/* 0780 */ addiu  $a2, $s0, 0x3E8
/* 0784 */ lw     $t0, 0x0($t8)
/* 0788 */ lw     $t9, 0xC($t0)  # gDLL_partpoints[2]
/* 078C */ jalr   $t9
/* 0790 */ nop
/* 0794 */ lw     $gp, 0x28($sp)
.L798:
/* 0798 */ lw     $ra, 0x2C($sp)
.L79C:
/* 079C */ lw     $s0, 0x20($sp)
/* 07A0 */ lw     $s1, 0x24($sp)
/* 07A4 */ jr     $ra
/* 07A8 */ addiu  $sp, $sp, 0x38

# export 4
glabel SandEels_free
/* 07AC */ lui    $gp, 0x0
/* 07B0 */ ori    $gp, $gp, 0x0
/* 07B4 */ nop
/* 07B8 */ addiu  $sp, $sp, -0x28
/* 07BC */ sw     $s0, 0x14($sp)
/* 07C0 */ or     $s0, $a0, $zero
/* 07C4 */ sw     $ra, 0x1C($sp)
/* 07C8 */ sw     $gp, 0x18($sp)
/* 07CC */ sw     $a1, 0x2C($sp)
/* 07D0 */ lw     $t9, GOT_camDisableShakeOffset($gp)
/* 07D4 */ lw     $t6, 0xB8($s0)
/* 07D8 */ jalr   $t9
/* 07DC */ sw     $t6, 0x24($sp)
/* 07E0 */ lw     $gp, 0x18($sp)
/* 07E4 */ or     $a0, $s0, $zero
/* 07E8 */ addiu  $a1, $zero, 0x4
/* 07EC */ lw     $t9, GOT_objFreeObjectType($gp)
/* 07F0 */ jalr   $t9
/* 07F4 */ nop
/* 07F8 */ lw     $a0, 0xC8($s0)
/* 07FC */ lw     $gp, 0x18($sp)
/* 0800 */ beqz   $a0, .L81C
/* 0804 */ nop
/* 0808 */ lw     $t9, GOT_objFreeObject($gp)
/* 080C */ jalr   $t9
/* 0810 */ nop
/* 0814 */ lw     $gp, 0x18($sp)
/* 0818 */ sw     $zero, 0xC8($s0)
.L81C:
/* 081C */ lw     $t7, GOT_gDLL_baddiecontrol($gp)
/* 0820 */ or     $a0, $s0, $zero
/* 0824 */ lw     $a1, 0x24($sp)
/* 0828 */ lw     $t7, 0x0($t7)
/* 082C */ addiu  $a2, $zero, 0x20
/* 0830 */ lw     $t8, 0x0($t7)
/* 0834 */ lw     $t9, 0x40($t8)  # gDLL_baddiecontrol[15]
/* 0838 */ jalr   $t9
/* 083C */ nop
/* 0840 */ lw     $gp, 0x18($sp)
/* 0844 */ lw     $ra, 0x1C($sp)
/* 0848 */ lw     $s0, 0x14($sp)
/* 084C */ addiu  $sp, $sp, 0x28
/* 0850 */ jr     $ra
/* 0854 */ nop

# export 5
glabel SandEels_getModelFlags
/* 0858 */ sw     $a0, 0x0($sp)
/* 085C */ addiu  $v0, $zero, 0x49
/* 0860 */ jr     $ra
/* 0864 */ nop

# export 6
glabel SandEels_getStateSize
/* 0868 */ sw     $a0, 0x0($sp)
/* 086C */ sw     $a1, 0x4($sp)
/* 0870 */ addiu  $v0, $zero, 0x444
/* 0874 */ jr     $ra
/* 0878 */ nop

# returns the number of the move state
# export 7
glabel SandEels_getMoveState
/* 087C */ lw     $v1, 0xB8($a0)
/* 0880 */ lh     $v0, 0x26C($v1)
/* 0884 */ jr     $ra
/* 0888 */ nop

# order 0x80 from outside: go back under the ground (move state 2, state 4)
# export 8
glabel SandEels_receiveOrder
/* 088C */ lui    $gp, 0x0
/* 0890 */ ori    $gp, $gp, 0x0
/* 0894 */ nop
/* 0898 */ addiu  $sp, $sp, -0x28
/* 089C */ sw     $a1, 0x2C($sp)
/* 08A0 */ andi   $t6, $a1, 0xFF
/* 08A4 */ or     $a1, $t6, $zero
/* 08A8 */ sw     $ra, 0x1C($sp)
/* 08AC */ sw     $gp, 0x18($sp)
/* 08B0 */ addiu  $at, $zero, 0x80
/* 08B4 */ bne    $a1, $at, .L8F8
/* 08B8 */ lw     $a3, 0xB8($a0)
/* 08BC */ lw     $t7, GOT_gDLL_objfsa($gp)
/* 08C0 */ sw     $a3, 0x24($sp)
/* 08C4 */ or     $a1, $a3, $zero
/* 08C8 */ lw     $t7, 0x0($t7)
/* 08CC */ addiu  $a2, $zero, 0x2
/* 08D0 */ lw     $t8, 0x0($t7)
/* 08D4 */ lw     $t9, 0x14($t8)  # gDLL_objfsa[4]
/* 08D8 */ jalr   $t9
/* 08DC */ nop
/* 08E0 */ lw     $a3, 0x24($sp)
/* 08E4 */ lw     $gp, 0x18($sp)
/* 08E8 */ addiu  $t0, $zero, 0x4
/* 08EC */ addiu  $t1, $zero, 0x1
/* 08F0 */ sh     $t0, 0x268($a3)
/* 08F4 */ sb     $t1, 0x273($a3)
.L8F8:
/* 08F8 */ lw     $ra, 0x1C($sp)
/* 08FC */ addiu  $sp, $sp, 0x28
/* 0900 */ jr     $ra
/* 0904 */ nop

# every frame: distance to the target, messages, takes and counts hits, hit particles
glabel SandEels_updateCommon
/* 0908 */ lui    $gp, 0x0
/* 090C */ ori    $gp, $gp, 0x0
/* 0910 */ nop
/* 0914 */ addiu  $sp, $sp, -0x98
/* 0918 */ sw     $s3, 0x38($sp)
/* 091C */ sw     $s1, 0x30($sp)
/* 0920 */ sw     $s0, 0x2C($sp)
/* 0924 */ or     $s0, $a1, $zero
/* 0928 */ or     $s1, $a2, $zero
/* 092C */ or     $s3, $a0, $zero
/* 0930 */ sw     $ra, 0x44($sp)
/* 0934 */ sw     $gp, 0x40($sp)
/* 0938 */ sw     $s4, 0x3C($sp)
/* 093C */ sw     $s2, 0x34($sp)
/* 0940 */ lw     $t9, GOT_objGetPlayer($gp)
/* 0944 */ lw     $s2, 0x3F4($s0)
/* 0948 */ jalr   $t9
/* 094C */ nop
/* 0950 */ lw     $gp, 0x40($sp)
/* 0954 */ sw     $v0, 0x90($sp)
/* 0958 */ addiu  $t6, $sp, 0x5C
/* 095C */ lw     $t7, GOT_data($gp)
/* 0960 */ lw     $t2, GOT_data($gp)
/* 0964 */ addiu  $t1, $sp, 0x54
/* 0968 */ addiu  $t7, $t7, %lo(data_120)
/* 096C */ lw     $at, 0x0($t7)
/* 0970 */ lw     $t0, 0x4($t7)
/* 0974 */ addiu  $t2, $t2, %lo(data_128)
/* 0978 */ sw     $at, 0x0($t6)
/* 097C */ sw     $t0, 0x4($t6)
/* 0980 */ lw     $t5, 0x4($t2)
/* 0984 */ lw     $at, 0x0($t2)
/* 0988 */ sw     $t5, 0x4($t1)
/* 098C */ sw     $at, 0x0($t1)
/* 0990 */ lw     $v1, 0x2C8($s1)
/* 0994 */ beql   $v1, $zero, .LA08
/* 0998 */ lbu    $t6, 0x3B0($s0)
/* 099C */ lwc1   $f4, 0x18($v1)
/* 09A0 */ lwc1   $f6, 0x18($s3)
/* 09A4 */ sub.s  $f8, $f4, $f6
/* 09A8 */ swc1   $f8, 0x84($sp)
/* 09AC */ lw     $t9, 0x2C8($s1)
/* 09B0 */ lwc1   $f16, 0x1C($s3)
/* 09B4 */ lwc1   $f10, 0x1C($t9)
/* 09B8 */ lw     $t9, GOT_sqrtf($gp)
/* 09BC */ sub.s  $f18, $f10, $f16
/* 09C0 */ lwc1   $f10, 0x84($sp)
/* 09C4 */ swc1   $f18, 0x88($sp)
/* 09C8 */ lw     $t8, 0x2C8($s1)
/* 09CC */ lwc1   $f6, 0x20($s3)
/* 09D0 */ mul.s  $f16, $f10, $f10
/* 09D4 */ lwc1   $f4, 0x20($t8)
/* 09D8 */ lwc1   $f18, 0x88($sp)
/* 09DC */ sub.s  $f8, $f4, $f6
/* 09E0 */ mul.s  $f4, $f18, $f18
/* 09E4 */ swc1   $f8, 0x8C($sp)
/* 09E8 */ lwc1   $f8, 0x8C($sp)
/* 09EC */ mul.s  $f10, $f8, $f8
/* 09F0 */ add.s  $f6, $f16, $f4
/* 09F4 */ jalr   $t9
/* 09F8 */ add.s  $f12, $f10, $f6
/* 09FC */ lw     $gp, 0x40($sp)
/* 0A00 */ swc1   $f0, 0x2B8($s1)
/* 0A04 */ lbu    $t6, 0x3B0($s0)
.LA08:
/* 0A08 */ addiu  $t0, $zero, 0x3
/* 0A0C */ andi   $t7, $t6, 0x20
/* 0A10 */ bnez   $t7, .LA58
/* 0A14 */ nop
/* 0A18 */ sw     $t0, 0x10($sp)
/* 0A1C */ lh     $t4, 0x3A6($s0)
/* 0A20 */ lw     $t1, GOT_gDLL_baddiecontrol($gp)
/* 0A24 */ or     $a0, $s3, $zero
/* 0A28 */ sw     $t4, 0x14($sp)
/* 0A2C */ lh     $t3, 0x3A4($s0)
/* 0A30 */ lw     $t1, 0x0($t1)
/* 0A34 */ or     $a1, $s1, $zero
/* 0A38 */ sw     $t3, 0x18($sp)
/* 0A3C */ lw     $t2, 0x0($t1)
/* 0A40 */ addiu  $a2, $s0, 0x3B2
/* 0A44 */ addiu  $a3, $zero, 0x2
/* 0A48 */ lw     $t9, 0x3C($t2)  # gDLL_baddiecontrol[14]
/* 0A4C */ jalr   $t9
/* 0A50 */ nop
/* 0A54 */ lw     $gp, 0x40($sp)
.LA58:
/* 0A58 */ lw     $t8, GOT_gDLL_baddiecontrol($gp)
/* 0A5C */ lh     $a3, 0x39E($s0)
/* 0A60 */ addiu  $a2, $s0, 0x34C
/* 0A64 */ lw     $t8, 0x0($t8)
/* 0A68 */ addiu  $t5, $zero, 0x8
/* 0A6C */ sw     $t5, 0x1C($sp)
/* 0A70 */ sw     $a2, 0x50($sp)
/* 0A74 */ sw     $zero, 0x18($sp)
/* 0A78 */ sw     $zero, 0x14($sp)
/* 0A7C */ sw     $zero, 0x10($sp)
/* 0A80 */ lw     $t6, 0x0($t8)
/* 0A84 */ or     $a0, $s3, $zero
/* 0A88 */ or     $a1, $s1, $zero
/* 0A8C */ lw     $t9, 0x54($t6)  # gDLL_baddiecontrol[20]
/* 0A90 */ jalr   $t9
/* 0A94 */ nop
/* 0A98 */ lw     $gp, 0x40($sp)
/* 0A9C */ lwc1   $f18, 0x0($s2)
/* 0AA0 */ lw     $a2, 0x50($sp)
/* 0AA4 */ lw     $at, GOT_D_8008C958($gp)
/* 0AA8 */ addiu  $s4, $sp, 0x6C
/* 0AAC */ addiu  $t3, $zero, 0x1
/* 0AB0 */ lwc1   $f16, 0x0($at)
/* 0AB4 */ addiu  $at, $zero, 0x3
/* 0AB8 */ addiu  $t1, $s0, 0x3A8
/* 0ABC */ add.s  $f4, $f18, $f16
/* 0AC0 */ swc1   $f4, 0x0($s2)
/* 0AC4 */ lh     $t7, 0x26C($s1)
/* 0AC8 */ beql   $t7, $at, .LCCC
/* 0ACC */ lw     $ra, 0x44($sp)
/* 0AD0 */ lw     $t2, GOT_gDLL_baddiecontrol($gp)
/* 0AD4 */ lh     $a3, 0x39E($s0)
/* 0AD8 */ lw     $t0, GOT_data($gp)
/* 0ADC */ lw     $t4, GOT_data($gp)
/* 0AE0 */ lw     $t2, 0x0($t2)
/* 0AE4 */ addiu  $t0, $t0, %lo(data_64)
/* 0AE8 */ addiu  $t4, $t4, %lo(data_D4)
/* 0AEC */ sw     $t4, 0x14($sp)
/* 0AF0 */ sw     $t0, 0x10($sp)
/* 0AF4 */ sw     $s4, 0x20($sp)
/* 0AF8 */ sw     $t1, 0x1C($sp)
/* 0AFC */ sw     $t3, 0x18($sp)
/* 0B00 */ lw     $t5, 0x0($t2)
/* 0B04 */ or     $a0, $s3, $zero
/* 0B08 */ or     $a1, $s1, $zero
/* 0B0C */ lw     $t9, 0x50($t5)  # gDLL_baddiecontrol[19]
/* 0B10 */ jalr   $t9
/* 0B14 */ nop
/* 0B18 */ beqz   $v0, .LCC8
/* 0B1C */ lw     $gp, 0x40($sp)
/* 0B20 */ lui    $at, 0x4370
/* 0B24 */ mtc1   $at, $f10
/* 0B28 */ lwc1   $f8, 0x0($s2)
/* 0B2C */ mtc1   $zero, $f6
/* 0B30 */ c.lt.s $f8, $f10
/* 0B34 */ nop
/* 0B38 */ bc1fl  .LB54
/* 0B3C */ sh     $zero, 0x6($s2)
/* 0B40 */ lh     $t8, 0x6($s2)
/* 0B44 */ addiu  $t6, $t8, 0x1
/* 0B48 */ b      .LB54
/* 0B4C */ sh     $t6, 0x6($s2)
/* 0B50 */ sh     $zero, 0x6($s2)
.LB54:
/* 0B54 */ swc1   $f6, 0x0($s2)
/* 0B58 */ lb     $t7, 0x348($s1)
/* 0B5C */ blezl  $t7, .LBAC
/* 0B60 */ lw     $t2, 0x90($sp)
/* 0B64 */ lh     $t0, 0x6($s2)
/* 0B68 */ slti   $at, $t0, 0x2
/* 0B6C */ bnel   $at, $zero, .LBAC
/* 0B70 */ lw     $t2, 0x90($sp)
/* 0B74 */ lw     $t4, GOT_gDLL_objfsa($gp)
/* 0B78 */ or     $a0, $s3, $zero
/* 0B7C */ or     $a1, $s1, $zero
/* 0B80 */ lw     $t4, 0x0($t4)
/* 0B84 */ addiu  $a2, $zero, 0x3
/* 0B88 */ lw     $t3, 0x0($t4)
/* 0B8C */ lw     $t9, 0x14($t3)  # gDLL_objfsa[4]
/* 0B90 */ jalr   $t9
/* 0B94 */ nop
/* 0B98 */ lw     $gp, 0x40($sp)
/* 0B9C */ sh     $zero, 0x6($s2)
/* 0BA0 */ addiu  $t1, $zero, 0x5
/* 0BA4 */ sh     $t1, 0x268($s1)
/* 0BA8 */ lw     $t2, 0x90($sp)
.LBAC:
/* 0BAC */ lw     $a0, 0xC8($t2)
/* 0BB0 */ lw     $t5, 0x68($a0)
/* 0BB4 */ lw     $t8, 0x0($t5)
/* 0BB8 */ lw     $t9, 0x50($t8)
/* 0BBC */ jalr   $t9
/* 0BC0 */ nop
/* 0BC4 */ slti   $at, $v0, 0x4
/* 0BC8 */ lw     $gp, 0x40($sp)
/* 0BCC */ bnez   $at, .LBD8
/* 0BD0 */ or     $v1, $v0, $zero
/* 0BD4 */ addiu  $v1, $zero, 0x3
.LBD8:
/* 0BD8 */ sll    $s2, $v1, 1
/* 0BDC */ addiu  $t6, $sp, 0x5C
/* 0BE0 */ addu   $s0, $s2, $t6
/* 0BE4 */ lh     $t7, 0x0($s0)
/* 0BE8 */ lw     $s1, GOT_gDLL_partfx($gp)
/* 0BEC */ addiu  $t0, $zero, -0x1
/* 0BF0 */ mtc1   $t7, $f18
/* 0BF4 */ lw     $t4, 0x0($s1)
/* 0BF8 */ sw     $t0, 0x10($sp)
/* 0BFC */ cvt.s.w $f16, $f18
/* 0C00 */ sw     $zero, 0x14($sp)
/* 0C04 */ lui    $a3, 0x20
/* 0C08 */ ori    $a3, $a3, 0x1
/* 0C0C */ or     $a0, $s3, $zero
/* 0C10 */ addiu  $a1, $zero, 0x323
/* 0C14 */ swc1   $f16, 0x74($sp)
/* 0C18 */ lw     $t3, 0x0($t4)
/* 0C1C */ or     $a2, $s4, $zero
/* 0C20 */ lw     $t9, 0x8($t3)  # gDLL_partfx[1]
/* 0C24 */ jalr   $t9
/* 0C28 */ nop
/* 0C2C */ addiu  $t1, $sp, 0x5C
/* 0C30 */ beq    $s0, $t1, .LCC8
/* 0C34 */ lw     $gp, 0x40($sp)
/* 0C38 */ lwc1   $f4, 0x78($sp)
/* 0C3C */ lwc1   $f8, 0x18($s3)
/* 0C40 */ lwc1   $f6, 0x7C($sp)
/* 0C44 */ addiu  $t2, $sp, 0x54
/* 0C48 */ sub.s  $f10, $f4, $f8
/* 0C4C */ lwc1   $f4, 0x80($sp)
/* 0C50 */ addu   $t5, $s2, $t2
/* 0C54 */ addiu  $s2, $zero, 0xF
/* 0C58 */ swc1   $f10, 0x78($sp)
/* 0C5C */ lwc1   $f18, 0x1C($s3)
/* 0C60 */ or     $s0, $zero, $zero
/* 0C64 */ sub.s  $f16, $f6, $f18
/* 0C68 */ swc1   $f16, 0x7C($sp)
/* 0C6C */ lwc1   $f8, 0x20($s3)
/* 0C70 */ sub.s  $f10, $f4, $f8
/* 0C74 */ swc1   $f10, 0x80($sp)
/* 0C78 */ lh     $t8, 0x0($t5)
/* 0C7C */ mtc1   $t8, $f6
/* 0C80 */ nop
/* 0C84 */ cvt.s.w $f18, $f6
/* 0C88 */ swc1   $f18, 0x74($sp)
.LC8C:
/* 0C8C */ lw     $t7, 0x0($s1)
/* 0C90 */ addiu  $t6, $zero, -0x1
/* 0C94 */ sw     $t6, 0x10($sp)
/* 0C98 */ sw     $zero, 0x14($sp)
/* 0C9C */ lw     $t0, 0x0($t7)
/* 0CA0 */ or     $a0, $s3, $zero
/* 0CA4 */ addiu  $a1, $zero, 0x324
/* 0CA8 */ lw     $t9, 0x8($t0)  # gDLL_partfx[1]
/* 0CAC */ or     $a2, $s4, $zero
/* 0CB0 */ addiu  $a3, $zero, 0x2
/* 0CB4 */ jalr   $t9
/* 0CB8 */ nop
/* 0CBC */ addiu  $s0, $s0, 0x1
/* 0CC0 */ bne    $s0, $s2, .LC8C
/* 0CC4 */ lw     $gp, 0x40($sp)
.LCC8:
/* 0CC8 */ lw     $ra, 0x44($sp)
.LCCC:
/* 0CCC */ lw     $s0, 0x2C($sp)
/* 0CD0 */ lw     $s1, 0x30($sp)
/* 0CD4 */ lw     $s2, 0x34($sp)
/* 0CD8 */ lw     $s3, 0x38($sp)
/* 0CDC */ lw     $s4, 0x3C($sp)
/* 0CE0 */ jr     $ra
/* 0CE4 */ addiu  $sp, $sp, 0x98

# noise now and then while it creeps or waits; runs the state machines
glabel SandEels_updateFight
/* 0CE8 */ lui    $gp, 0x0
/* 0CEC */ ori    $gp, $gp, 0x0
/* 0CF0 */ nop
/* 0CF4 */ addiu  $sp, $sp, -0x38
/* 0CF8 */ sw     $s0, 0x24($sp)
/* 0CFC */ or     $s0, $a0, $zero
/* 0D00 */ sw     $ra, 0x2C($sp)
/* 0D04 */ sw     $gp, 0x28($sp)
/* 0D08 */ sw     $a1, 0x3C($sp)
/* 0D0C */ sw     $a2, 0x40($sp)
/* 0D10 */ lw     $t6, 0x3C($sp)
/* 0D14 */ lw     $t8, GOT_D_8008C950($gp)
/* 0D18 */ lw     $v1, 0x3F4($t6)
/* 0D1C */ lbu    $t8, 0x0($t8)
/* 0D20 */ lhu    $t7, 0x46($v1)
/* 0D24 */ addu   $t9, $t7, $t8
/* 0D28 */ andi   $t0, $t9, 0xFFFF
/* 0D2C */ slti   $at, $t0, 0x12C
/* 0D30 */ bnez   $at, .LDD4
/* 0D34 */ sh     $t9, 0x46($v1)
/* 0D38 */ lw     $t9, GOT_mathRnd($gp)
/* 0D3C */ or     $a0, $zero, $zero
/* 0D40 */ addiu  $a1, $zero, 0xC8
/* 0D44 */ jalr   $t9
/* 0D48 */ sw     $v1, 0x34($sp)
/* 0D4C */ lw     $v1, 0x34($sp)
/* 0D50 */ lw     $gp, 0x28($sp)
/* 0D54 */ addiu  $at, $zero, 0x7
/* 0D58 */ sh     $v0, 0x46($v1)
/* 0D5C */ lw     $t1, 0x40($sp)
/* 0D60 */ lh     $a0, 0x26C($t1)
/* 0D64 */ beq    $a0, $at, .LD74
/* 0D68 */ addiu  $at, $zero, 0x8
/* 0D6C */ bnel   $a0, $at, .LDD8
/* 0D70 */ lw     $t7, 0x3C($sp)
.LD74:
/* 0D74 */ lw     $t9, GOT_mathRnd($gp)
/* 0D78 */ addiu  $a0, $zero, 0x3
/* 0D7C */ addiu  $a1, $zero, 0x4
/* 0D80 */ jalr   $t9
/* 0D84 */ nop
/* 0D88 */ lw     $gp, 0x28($sp)
/* 0D8C */ sll    $t2, $v0, 2
/* 0D90 */ or     $a0, $s0, $zero
/* 0D94 */ lw     $t3, GOT_data($gp)
/* 0D98 */ lw     $t5, GOT_gDLL_amsfx($gp)
/* 0D9C */ addiu  $a2, $zero, 0x46
/* 0DA0 */ addiu  $t3, $t3, %lo(data_1C)
/* 0DA4 */ addu   $t4, $t2, $t3
/* 0DA8 */ lhu    $a1, 0x2($t4)
/* 0DAC */ lw     $t5, 0x0($t5)
/* 0DB0 */ sw     $zero, 0x18($sp)
/* 0DB4 */ sw     $zero, 0x14($sp)
/* 0DB8 */ sw     $zero, 0x10($sp)
/* 0DBC */ lw     $t6, 0x0($t5)
/* 0DC0 */ or     $a3, $zero, $zero
/* 0DC4 */ lw     $t9, 0xC($t6)  # gDLL_amsfx[2]
/* 0DC8 */ jalr   $t9
/* 0DCC */ nop
/* 0DD0 */ lw     $gp, 0x28($sp)
.LDD4:
/* 0DD4 */ lw     $t7, 0x3C($sp)
.LDD8:
/* 0DD8 */ lbu    $t8, 0x3B0($t7)
/* 0DDC */ andi   $t0, $t8, 0x2
/* 0DE0 */ beqz   $t0, .LE18
/* 0DE4 */ nop
/* 0DE8 */ lw     $t1, GOT_gDLL_baddiecontrol($gp)
/* 0DEC */ or     $a0, $s0, $zero
/* 0DF0 */ lw     $a1, 0x40($sp)
/* 0DF4 */ lw     $t1, 0x0($t1)
/* 0DF8 */ addiu  $a2, $zero, 0x0
/* 0DFC */ addiu  $a3, $zero, -0x1
/* 0E00 */ lw     $t2, 0x0($t1)
/* 0E04 */ lw     $t9, 0x2C($t2)  # gDLL_baddiecontrol[10]
/* 0E08 */ jalr   $t9
/* 0E0C */ nop
/* 0E10 */ b      .LE48
/* 0E14 */ lw     $gp, 0x28($sp)
.LE18:
/* 0E18 */ lw     $t3, GOT_gDLL_baddiecontrol($gp)
/* 0E1C */ lui    $a2, 0x3E2E
/* 0E20 */ ori    $a2, $a2, 0x147B
/* 0E24 */ lw     $t3, 0x0($t3)
/* 0E28 */ or     $a0, $s0, $zero
/* 0E2C */ lw     $a1, 0x40($sp)
/* 0E30 */ lw     $t4, 0x0($t3)
/* 0E34 */ addiu  $a3, $zero, -0x1
/* 0E38 */ lw     $t9, 0x2C($t4)  # gDLL_baddiecontrol[10]
/* 0E3C */ jalr   $t9
/* 0E40 */ nop
/* 0E44 */ lw     $gp, 0x28($sp)
.LE48:
/* 0E48 */ lw     $t5, 0xC0($s0)
/* 0E4C */ lw     $t6, 0x3C($sp)
/* 0E50 */ lw     $t0, GOT_gDLL_objfsa($gp)
/* 0E54 */ lw     $t7, GOT_bss($gp)
/* 0E58 */ lw     $t8, GOT_bss($gp)
/* 0E5C */ sw     $t5, 0x3AC($t6)
/* 0E60 */ sw     $zero, 0xC0($s0)
/* 0E64 */ lw     $t0, 0x0($t0)
/* 0E68 */ lw     $at, GOT_D_8008C958($gp)
/* 0E6C */ addiu  $t7, $t7, %lo(bss_0)
/* 0E70 */ addiu  $t8, $t8, %lo(bss_38)
/* 0E74 */ sw     $t8, 0x14($sp)
/* 0E78 */ sw     $t7, 0x10($sp)
/* 0E7C */ lw     $t1, 0x0($t0)
/* 0E80 */ lwc1   $f0, 0x0($at)
/* 0E84 */ lw     $a1, 0x40($sp)
/* 0E88 */ lw     $t9, 0x8($t1)  # gDLL_objfsa[1]
/* 0E8C */ mfc1   $a2, $f0
/* 0E90 */ mfc1   $a3, $f0
/* 0E94 */ jalr   $t9
/* 0E98 */ or     $a0, $s0, $zero
/* 0E9C */ lw     $t2, 0x3C($sp)
/* 0EA0 */ lw     $gp, 0x28($sp)
/* 0EA4 */ lw     $t3, 0x3AC($t2)
/* 0EA8 */ sw     $t3, 0xC0($s0)
/* 0EAC */ lw     $ra, 0x2C($sp)
/* 0EB0 */ lw     $s0, 0x24($sp)
/* 0EB4 */ jr     $ra
/* 0EB8 */ addiu  $sp, $sp, 0x38

# hidden: looks for a target within 55, half or full range by flags 4 and 8; then comes out
glabel SandEels_lookForTarget
/* 0EBC */ lui    $gp, 0x0
/* 0EC0 */ ori    $gp, $gp, 0x0
/* 0EC4 */ nop
/* 0EC8 */ addiu  $sp, $sp, -0x48
/* 0ECC */ sw     $s2, 0x34($sp)
/* 0ED0 */ sw     $s1, 0x30($sp)
/* 0ED4 */ sw     $s0, 0x2C($sp)
/* 0ED8 */ or     $s0, $a2, $zero
/* 0EDC */ or     $s1, $a1, $zero
/* 0EE0 */ or     $s2, $a0, $zero
/* 0EE4 */ sw     $ra, 0x3C($sp)
/* 0EE8 */ sw     $gp, 0x38($sp)
/* 0EEC */ lbu    $v0, 0x3B0($s1)
/* 0EF0 */ andi   $t6, $v0, 0x4
/* 0EF4 */ beqz   $t6, .LF30
/* 0EF8 */ andi   $t0, $v0, 0x8
/* 0EFC */ lw     $t7, GOT_gDLL_baddiecontrol($gp)
/* 0F00 */ or     $a0, $s2, $zero
/* 0F04 */ or     $a1, $s0, $zero
/* 0F08 */ lw     $t7, 0x0($t7)
/* 0F0C */ lui    $a2, 0x425C
/* 0F10 */ ori    $a3, $zero, 0x8000
/* 0F14 */ lw     $t8, 0x0($t7)
/* 0F18 */ lw     $t9, 0x48($t8)  # gDLL_baddiecontrol[17]
/* 0F1C */ jalr   $t9
/* 0F20 */ nop
/* 0F24 */ lw     $gp, 0x38($sp)
/* 0F28 */ b      .LFE8
/* 0F2C */ or     $v1, $v0, $zero
.LF30:
/* 0F30 */ beql   $t0, $zero, .LF9C
/* 0F34 */ lhu    $t4, 0x3E2($s1)
/* 0F38 */ lhu    $t1, 0x3E2($s1)
/* 0F3C */ or     $a0, $s2, $zero
/* 0F40 */ or     $a1, $s0, $zero
/* 0F44 */ mtc1   $t1, $f4
/* 0F48 */ lui    $at, 0x4F80
/* 0F4C */ bgez   $t1, .LF60
/* 0F50 */ cvt.s.w $f6, $f4
/* 0F54 */ mtc1   $at, $f8
/* 0F58 */ nop
/* 0F5C */ add.s  $f6, $f6, $f8
.LF60:
/* 0F60 */ lw     $t2, GOT_gDLL_baddiecontrol($gp)
/* 0F64 */ lui    $at, 0x3F00
/* 0F68 */ mtc1   $at, $f10
/* 0F6C */ lw     $t2, 0x0($t2)
/* 0F70 */ ori    $a3, $zero, 0x8000
/* 0F74 */ mul.s  $f16, $f6, $f10
/* 0F78 */ lw     $t3, 0x0($t2)
/* 0F7C */ lw     $t9, 0x48($t3)  # gDLL_baddiecontrol[17]
/* 0F80 */ mfc1   $a2, $f16
/* 0F84 */ jalr   $t9
/* 0F88 */ nop
/* 0F8C */ lw     $gp, 0x38($sp)
/* 0F90 */ b      .LFE8
/* 0F94 */ or     $v1, $v0, $zero
/* 0F98 */ lhu    $t4, 0x3E2($s1)
.LF9C:
/* 0F9C */ or     $a0, $s2, $zero
/* 0FA0 */ or     $a1, $s0, $zero
/* 0FA4 */ mtc1   $t4, $f18
/* 0FA8 */ lui    $at, 0x4F80
/* 0FAC */ bgez   $t4, .LFC0
/* 0FB0 */ cvt.s.w $f18, $f18
/* 0FB4 */ mtc1   $at, $f4
/* 0FB8 */ nop
/* 0FBC */ add.s  $f18, $f18, $f4
.LFC0:
/* 0FC0 */ lw     $t5, GOT_gDLL_baddiecontrol($gp)
/* 0FC4 */ mfc1   $a2, $f18
/* 0FC8 */ ori    $a3, $zero, 0x8000
/* 0FCC */ lw     $t5, 0x0($t5)
/* 0FD0 */ lw     $t6, 0x0($t5)
/* 0FD4 */ lw     $t9, 0x48($t6)  # gDLL_baddiecontrol[17]
/* 0FD8 */ jalr   $t9
/* 0FDC */ nop
/* 0FE0 */ lw     $gp, 0x38($sp)
/* 0FE4 */ or     $v1, $v0, $zero
.LFE8:
/* 0FE8 */ beqz   $v0, .L105C
/* 0FEC */ nop
/* 0FF0 */ lw     $t7, GOT_gDLL_objfsa($gp)
/* 0FF4 */ sw     $v1, 0x44($sp)
/* 0FF8 */ lw     $a2, GOT_D_8008C958($gp)
/* 0FFC */ lw     $t7, 0x0($t7)
/* 1000 */ or     $a0, $s2, $zero
/* 1004 */ or     $a1, $s0, $zero
/* 1008 */ lw     $t8, 0x0($t7)
/* 100C */ addiu  $a3, $zero, 0x4
/* 1010 */ lw     $a2, 0x0($a2)
/* 1014 */ lw     $t9, 0x30($t8)  # gDLL_objfsa[11]
/* 1018 */ jalr   $t9
/* 101C */ nop
/* 1020 */ lw     $gp, 0x38($sp)
/* 1024 */ or     $a0, $s2, $zero
/* 1028 */ or     $a1, $s0, $zero
/* 102C */ lw     $t0, GOT_gDLL_baddiecontrol($gp)
/* 1030 */ lui    $a2, 0x4296
/* 1034 */ lw     $t0, 0x0($t0)
/* 1038 */ lw     $t1, 0x0($t0)
/* 103C */ lw     $t9, 0x18($t1)  # gDLL_baddiecontrol[5]
/* 1040 */ jalr   $t9
/* 1044 */ nop
/* 1048 */ andi   $t2, $v0, 0x1
/* 104C */ lw     $gp, 0x38($sp)
/* 1050 */ bnez   $t2, .L105C
/* 1054 */ lw     $v1, 0x44($sp)
/* 1058 */ or     $v1, $zero, $zero
.L105C:
/* 105C */ beqz   $v1, .L10C0
/* 1060 */ addiu  $t3, $zero, 0x8
/* 1064 */ lh     $a3, 0x39E($s1)
/* 1068 */ lw     $t5, GOT_gDLL_baddiecontrol($gp)
/* 106C */ addiu  $t4, $zero, -0x1
/* 1070 */ sw     $t4, 0x20($sp)
/* 1074 */ lw     $t5, 0x0($t5)
/* 1078 */ sw     $v1, 0x44($sp)
/* 107C */ sw     $t3, 0x1C($sp)
/* 1080 */ sw     $zero, 0x18($sp)
/* 1084 */ sw     $zero, 0x14($sp)
/* 1088 */ sw     $zero, 0x10($sp)
/* 108C */ lw     $t6, 0x0($t5)
/* 1090 */ or     $a0, $s2, $zero
/* 1094 */ or     $a1, $s0, $zero
/* 1098 */ lw     $t9, 0x28($t6)  # gDLL_baddiecontrol[9]
/* 109C */ addiu  $a2, $s1, 0x34C
/* 10A0 */ jalr   $t9
/* 10A4 */ nop
/* 10A8 */ lw     $v1, 0x44($sp)
/* 10AC */ lw     $gp, 0x38($sp)
/* 10B0 */ sb     $zero, 0x33D($s0)
/* 10B4 */ addiu  $t7, $zero, 0x1
/* 10B8 */ sw     $v1, 0x2C8($s0)
/* 10BC */ sh     $t7, 0x3B6($s1)
.L10C0:
/* 10C0 */ lw     $ra, 0x3C($sp)
/* 10C4 */ lw     $s0, 0x2C($sp)
/* 10C8 */ lw     $s1, 0x30($sp)
/* 10CC */ lw     $s2, 0x34($sp)
/* 10D0 */ jr     $ra
/* 10D4 */ addiu  $sp, $sp, 0x48

# after drawing: place of the head for sand effects, and start and direction of the spit
glabel SandEels_updateHeadPoints
/* 10D8 */ lui    $gp, 0x0
/* 10DC */ ori    $gp, $gp, 0x0
/* 10E0 */ nop
/* 10E4 */ addiu  $sp, $sp, -0xB8
/* 10E8 */ sw     $s1, 0x2C($sp)
/* 10EC */ or     $s1, $a0, $zero
/* 10F0 */ sw     $ra, 0x34($sp)
/* 10F4 */ sw     $gp, 0x30($sp)
/* 10F8 */ sw     $s0, 0x28($sp)
/* 10FC */ sw     $a1, 0xBC($sp)
/* 1100 */ lw     $t9, GOT_objGetAttachMatrix($gp)
/* 1104 */ lw     $t6, 0xBC($sp)
/* 1108 */ or     $a0, $s1, $zero
/* 110C */ addiu  $a1, $zero, 0x1
/* 1110 */ jalr   $t9
/* 1114 */ lw     $s0, 0x3F4($t6)
/* 1118 */ lw     $gp, 0x30($sp)
/* 111C */ addiu  $a0, $sp, 0x68
/* 1120 */ or     $a1, $v0, $zero
/* 1124 */ lw     $t9, GOT_memcpy($gp)
/* 1128 */ addiu  $a2, $zero, 0x40
/* 112C */ jalr   $t9
/* 1130 */ nop
/* 1134 */ mtc1   $zero, $f0
/* 1138 */ addiu  $at, $zero, 0x63
/* 113C */ lw     $gp, 0x30($sp)
/* 1140 */ swc1   $f0, 0xA0($sp)
/* 1144 */ swc1   $f0, 0x9C($sp)
/* 1148 */ swc1   $f0, 0x98($sp)
/* 114C */ lh     $t7, 0x46($s1)
/* 1150 */ lw     $v0, 0xBC($sp)
/* 1154 */ bne    $t7, $at, .L1168
/* 1158 */ lui    $at, 0x3F80
/* 115C */ mtc1   $at, $f0
/* 1160 */ b      .L1174
/* 1164 */ lwc1   $f2, 0x278($v0)
.L1168:
/* 1168 */ lw     $at, GOT_ro($gp)
/* 116C */ lwc1   $f0, %lo(ro_28)($at)
/* 1170 */ lwc1   $f2, 0x278($v0)
.L1174:
/* 1174 */ addiu  $t9, $s0, 0x34
/* 1178 */ or     $a0, $s1, $zero
/* 117C */ c.lt.s $f2, $f0
/* 1180 */ or     $a1, $zero, $zero
/* 1184 */ addiu  $a2, $s0, 0x2C
/* 1188 */ addiu  $a3, $s0, 0x30
/* 118C */ bc1fl  .L11A0
/* 1190 */ swc1   $f2, 0x64($sp)
/* 1194 */ b      .L11A0
/* 1198 */ swc1   $f0, 0x64($sp)
/* 119C */ swc1   $f2, 0x64($sp)
.L11A0:
/* 11A0 */ lh     $t8, 0x26C($v0)
/* 11A4 */ addiu  $at, $zero, 0x4
/* 11A8 */ beq    $t8, $at, .L11D8
/* 11AC */ nop
/* 11B0 */ sw     $t9, 0x10($sp)
/* 11B4 */ lw     $t9, GOT_objGetAttachPoint($gp)
/* 11B8 */ or     $a0, $s1, $zero
/* 11BC */ addiu  $a1, $zero, 0x2
/* 11C0 */ addiu  $a2, $s0, 0x2C
/* 11C4 */ addiu  $a3, $s0, 0x30
/* 11C8 */ jalr   $t9
/* 11CC */ sw     $zero, 0x14($sp)
/* 11D0 */ b      .L11F0
/* 11D4 */ lw     $gp, 0x30($sp)
.L11D8:
/* 11D8 */ lw     $t9, GOT_objGetAttachPoint($gp)
/* 11DC */ addiu  $t0, $s0, 0x34
/* 11E0 */ sw     $t0, 0x10($sp)
/* 11E4 */ jalr   $t9
/* 11E8 */ sw     $zero, 0x14($sp)
/* 11EC */ lw     $gp, 0x30($sp)
.L11F0:
/* 11F0 */ lui    $at, 0x4100
/* 11F4 */ mtc1   $at, $f8
/* 11F8 */ lwc1   $f6, 0x10($s1)
/* 11FC */ add.s  $f10, $f6, $f8
/* 1200 */ swc1   $f10, 0x30($s0)
/* 1204 */ lw     $t9, GOT_mathSinF($gp)
/* 1208 */ lh     $a0, 0x0($s1)
/* 120C */ jalr   $t9
/* 1210 */ nop
/* 1214 */ lui    $at, 0x4120
/* 1218 */ mtc1   $at, $f16
/* 121C */ lwc1   $f4, 0x64($sp)
/* 1220 */ lwc1   $f8, 0x2C($s0)
/* 1224 */ mul.s  $f18, $f0, $f16
/* 1228 */ lw     $gp, 0x30($sp)
/* 122C */ mul.s  $f6, $f18, $f4
/* 1230 */ sub.s  $f10, $f8, $f6
/* 1234 */ swc1   $f10, 0x2C($s0)
/* 1238 */ lw     $t9, GOT_mathCosF($gp)
/* 123C */ lh     $a0, 0x0($s1)
/* 1240 */ jalr   $t9
/* 1244 */ nop
/* 1248 */ lui    $at, 0x4120
/* 124C */ mtc1   $at, $f16
/* 1250 */ lwc1   $f4, 0x64($sp)
/* 1254 */ lwc1   $f6, 0x34($s0)
/* 1258 */ mul.s  $f18, $f0, $f16
/* 125C */ lw     $gp, 0x30($sp)
/* 1260 */ lui    $at, 0xC170
/* 1264 */ mtc1   $zero, $f16
/* 1268 */ addiu  $t1, $sp, 0x5C
/* 126C */ addiu  $t2, $zero, 0x1
/* 1270 */ or     $a0, $s1, $zero
/* 1274 */ mul.s  $f8, $f18, $f4
/* 1278 */ mtc1   $at, $f18
/* 127C */ lui    $at, 0xC1A0
/* 1280 */ mtc1   $at, $f4
/* 1284 */ or     $a1, $zero, $zero
/* 1288 */ addiu  $a2, $sp, 0x54
/* 128C */ addiu  $a3, $sp, 0x58
/* 1290 */ sub.s  $f10, $f6, $f8
/* 1294 */ swc1   $f10, 0x34($s0)
/* 1298 */ lw     $t9, GOT_objGetAttachPoint($gp)
/* 129C */ sw     $t2, 0x14($sp)
/* 12A0 */ sw     $t1, 0x10($sp)
/* 12A4 */ swc1   $f16, 0x54($sp)
/* 12A8 */ swc1   $f18, 0x58($sp)
/* 12AC */ jalr   $t9
/* 12B0 */ swc1   $f4, 0x5C($sp)
/* 12B4 */ lbu    $t3, 0x44($s0)
/* 12B8 */ lw     $gp, 0x30($sp)
/* 12BC */ addiu  $s1, $sp, 0xA8
/* 12C0 */ andi   $t4, $t3, 0x2
/* 12C4 */ beqz   $t4, .L1360
/* 12C8 */ lui    $at, 0xC100
/* 12CC */ mtc1   $at, $f0
/* 12D0 */ lui    $at, 0x4220
/* 12D4 */ mtc1   $at, $f2
/* 12D8 */ lui    $at, 0xC1A0
/* 12DC */ mtc1   $at, $f12
/* 12E0 */ lw     $t9, GOT_mtxfTransformPoint($gp)
/* 12E4 */ addiu  $t5, $sp, 0xAC
/* 12E8 */ addiu  $t6, $sp, 0xB0
/* 12EC */ mfc1   $a1, $f0
/* 12F0 */ mfc1   $a2, $f2
/* 12F4 */ mfc1   $a3, $f12
/* 12F8 */ sw     $t6, 0x18($sp)
/* 12FC */ sw     $t5, 0x14($sp)
/* 1300 */ addiu  $a0, $sp, 0x68
/* 1304 */ sw     $s1, 0x10($sp)
/* 1308 */ swc1   $f0, 0xA8($sp)
/* 130C */ swc1   $f2, 0xAC($sp)
/* 1310 */ jalr   $t9
/* 1314 */ swc1   $f12, 0xB0($sp)
/* 1318 */ lw     $gp, 0x30($sp)
/* 131C */ addiu  $a0, $s0, 0x38
/* 1320 */ or     $a1, $s1, $zero
/* 1324 */ lw     $t9, GOT_memcpy($gp)
/* 1328 */ addiu  $a2, $zero, 0xC
/* 132C */ jalr   $t9
/* 1330 */ nop
/* 1334 */ lw     $gp, 0x30($sp)
/* 1338 */ addiu  $a0, $s0, 0x8
/* 133C */ addiu  $a1, $sp, 0x48
/* 1340 */ lw     $t9, GOT_memcpy($gp)
/* 1344 */ addiu  $a2, $zero, 0x18
/* 1348 */ jalr   $t9
/* 134C */ nop
/* 1350 */ lbu    $t7, 0x44($s0)
/* 1354 */ lw     $gp, 0x30($sp)
/* 1358 */ ori    $t8, $t7, 0x1
/* 135C */ sb     $t8, 0x44($s0)
.L1360:
/* 1360 */ lw     $ra, 0x34($sp)
/* 1364 */ lw     $s0, 0x28($sp)
/* 1368 */ lw     $s1, 0x2C($sp)
/* 136C */ jr     $ra
/* 1370 */ addiu  $sp, $sp, 0xB8

# carries out the effect bits: spit, sand particles by ground material, camera shake
glabel SandEels_sandEffects
/* 1374 */ lui    $gp, 0x0
/* 1378 */ ori    $gp, $gp, 0x0
/* 137C */ nop
/* 1380 */ addiu  $sp, $sp, -0x60
/* 1384 */ sw     $s6, 0x38($sp)
/* 1388 */ or     $s6, $a0, $zero
/* 138C */ sw     $ra, 0x44($sp)
/* 1390 */ sw     $gp, 0x40($sp)
/* 1394 */ sw     $s7, 0x3C($sp)
/* 1398 */ sw     $s5, 0x34($sp)
/* 139C */ sw     $s4, 0x30($sp)
/* 13A0 */ sw     $s3, 0x2C($sp)
/* 13A4 */ sw     $s2, 0x28($sp)
/* 13A8 */ sw     $s1, 0x24($sp)
/* 13AC */ sw     $s0, 0x20($sp)
/* 13B0 */ sw     $a1, 0x64($sp)
/* 13B4 */ lh     $t7, 0x46($s6)
/* 13B8 */ lw     $t6, 0x64($sp)
/* 13BC */ addiu  $at, $zero, 0x63
/* 13C0 */ bne    $t7, $at, .L13E4
/* 13C4 */ lw     $s7, 0x3F4($t6)
/* 13C8 */ lw     $at, GOT_ro($gp)
/* 13CC */ lwc1   $f4, %lo(ro_2C)($at)
/* 13D0 */ lui    $at, 0x4000
/* 13D4 */ mtc1   $at, $f6
/* 13D8 */ swc1   $f4, 0x28($s7)
/* 13DC */ b      .L13F8
/* 13E0 */ swc1   $f6, 0x4C($sp)
.L13E4:
/* 13E4 */ lui    $at, 0x3F80
/* 13E8 */ mtc1   $at, $f0
/* 13EC */ nop
/* 13F0 */ swc1   $f0, 0x28($s7)
/* 13F4 */ swc1   $f0, 0x4C($sp)
.L13F8:
/* 13F8 */ lw     $t8, 0x64($sp)
/* 13FC */ or     $s0, $zero, $zero
/* 1400 */ lb     $t9, 0x25B($t8)
/* 1404 */ beqz   $t9, .L1430
/* 1408 */ nop
/* 140C */ lw     $t1, GOT_data($gp)
/* 1410 */ lb     $t0, 0xBC($t8)
/* 1414 */ addiu  $t1, $t1, %lo(data_100)
/* 1418 */ addu   $t2, $t0, $t1
/* 141C */ lbu    $s0, 0x0($t2)
/* 1420 */ slti   $at, $s0, 0x1F
/* 1424 */ bnez   $at, .L1430
/* 1428 */ nop
/* 142C */ or     $s0, $zero, $zero
.L1430:
/* 1430 */ lw     $t4, GOT_data($gp)
/* 1434 */ lbu    $v0, 0x44($s7)
/* 1438 */ sll    $t3, $s0, 2
/* 143C */ subu   $t3, $t3, $s0
/* 1440 */ addiu  $t4, $t4, %lo(data_F0)
/* 1444 */ andi   $t5, $v0, 0x1
/* 1448 */ beqz   $t5, .L147C
/* 144C */ addu   $s5, $t3, $t4
/* 1450 */ lw     $t9, GOT_text($gp)
/* 1454 */ or     $a0, $s6, $zero
/* 1458 */ or     $a1, $s7, $zero
/* 145C */ addiu  $t9, $t9, %lo(SandEels_createSpit)
/* 1460 */ jalr   $t9
/* 1464 */ nop
/* 1468 */ lbu    $t6, 0x44($s7)
/* 146C */ lw     $gp, 0x40($sp)
/* 1470 */ andi   $t7, $t6, 0xFFFE
/* 1474 */ sb     $t7, 0x44($s7)
/* 1478 */ andi   $v0, $t7, 0xFF
.L147C:
/* 147C */ andi   $t9, $v0, 0x4
/* 1480 */ beqz   $t9, .L14EC
/* 1484 */ lw     $t8, 0x64($sp)
/* 1488 */ lbu    $t0, 0x3B0($t8)
/* 148C */ or     $s0, $zero, $zero
/* 1490 */ addiu  $s1, $s7, 0x20
/* 1494 */ andi   $t1, $t0, 0x40
/* 1498 */ bnez   $t1, .L14EC
/* 149C */ addiu  $s4, $zero, 0x4
/* 14A0 */ lui    $s2, 0x20
/* 14A4 */ ori    $s2, $s2, 0x1
/* 14A8 */ lw     $s3, GOT_gDLL_partfx($gp)
.L14AC:
/* 14AC */ lw     $t3, 0x0($s3)
/* 14B0 */ addiu  $t2, $zero, -0x1
/* 14B4 */ sw     $t2, 0x10($sp)
/* 14B8 */ sw     $s5, 0x14($sp)
/* 14BC */ lw     $t4, 0x0($t3)
/* 14C0 */ or     $a0, $s6, $zero
/* 14C4 */ addiu  $a1, $zero, 0x56
/* 14C8 */ lw     $t9, 0x8($t4)  # gDLL_partfx[1]
/* 14CC */ or     $a2, $s1, $zero
/* 14D0 */ or     $a3, $s2, $zero
/* 14D4 */ jalr   $t9
/* 14D8 */ nop
/* 14DC */ addiu  $s0, $s0, 0x1
/* 14E0 */ bne    $s0, $s4, .L14AC
/* 14E4 */ lw     $gp, 0x40($sp)
/* 14E8 */ lbu    $v0, 0x44($s7)
.L14EC:
/* 14EC */ lui    $s2, 0x20
/* 14F0 */ andi   $t5, $v0, 0x8
/* 14F4 */ ori    $s2, $s2, 0x1
/* 14F8 */ beqz   $t5, .L154C
/* 14FC */ lw     $s3, GOT_gDLL_partfx($gp)
/* 1500 */ lw     $t6, 0x64($sp)
/* 1504 */ addiu  $t0, $zero, -0x1
/* 1508 */ lbu    $t7, 0x3B0($t6)
/* 150C */ andi   $t8, $t7, 0x40
/* 1510 */ bnel   $t8, $zero, .L1550
/* 1514 */ andi   $t3, $v0, 0x10
/* 1518 */ lw     $t1, 0x0($s3)
/* 151C */ sw     $t0, 0x10($sp)
/* 1520 */ sw     $s5, 0x14($sp)
/* 1524 */ lw     $t2, 0x0($t1)
/* 1528 */ or     $a0, $s6, $zero
/* 152C */ addiu  $a1, $zero, 0x57
/* 1530 */ lw     $t9, 0x8($t2)  # gDLL_partfx[1]
/* 1534 */ addiu  $a2, $s7, 0x20
/* 1538 */ or     $a3, $s2, $zero
/* 153C */ jalr   $t9
/* 1540 */ nop
/* 1544 */ lw     $gp, 0x40($sp)
/* 1548 */ lbu    $v0, 0x44($s7)
.L154C:
/* 154C */ andi   $t3, $v0, 0x10
.L1550:
/* 1550 */ beql   $t3, $zero, .L15D0
/* 1554 */ andi   $t7, $v0, 0x20
/* 1558 */ lw     $t9, GOT_camEnableShakeOffset($gp)
/* 155C */ or     $s0, $zero, $zero
/* 1560 */ addiu  $s1, $s7, 0x20
/* 1564 */ jalr   $t9
/* 1568 */ nop
/* 156C */ lw     $gp, 0x40($sp)
/* 1570 */ lwc1   $f8, 0x4C($sp)
/* 1574 */ lw     $t9, GOT_camSetShake($gp)
/* 1578 */ add.s  $f12, $f8, $f8
/* 157C */ jalr   $t9
/* 1580 */ nop
/* 1584 */ lw     $gp, 0x40($sp)
/* 1588 */ addiu  $s4, $zero, 0x28
.L158C:
/* 158C */ lw     $t5, 0x0($s3)
/* 1590 */ addiu  $t4, $zero, -0x1
/* 1594 */ sw     $t4, 0x10($sp)
/* 1598 */ sw     $s5, 0x14($sp)
/* 159C */ lw     $t6, 0x0($t5)
/* 15A0 */ or     $a0, $s6, $zero
/* 15A4 */ addiu  $a1, $zero, 0x57
/* 15A8 */ lw     $t9, 0x8($t6)  # gDLL_partfx[1]
/* 15AC */ or     $a2, $s1, $zero
/* 15B0 */ or     $a3, $s2, $zero
/* 15B4 */ jalr   $t9
/* 15B8 */ nop
/* 15BC */ addiu  $s0, $s0, 0x1
/* 15C0 */ bne    $s0, $s4, .L158C
/* 15C4 */ lw     $gp, 0x40($sp)
/* 15C8 */ lbu    $v0, 0x44($s7)
/* 15CC */ andi   $t7, $v0, 0x20
.L15D0:
/* 15D0 */ beql   $t7, $zero, .L1698
/* 15D4 */ sb     $zero, 0x44($s7)
/* 15D8 */ lw     $t9, GOT_camEnableShakeOffset($gp)
/* 15DC */ or     $s0, $zero, $zero
/* 15E0 */ addiu  $s1, $s7, 0x20
/* 15E4 */ jalr   $t9
/* 15E8 */ nop
/* 15EC */ lw     $gp, 0x40($sp)
/* 15F0 */ lui    $at, 0x4040
/* 15F4 */ mtc1   $at, $f10
/* 15F8 */ lwc1   $f16, 0x4C($sp)
/* 15FC */ lw     $t9, GOT_camSetShake($gp)
/* 1600 */ mul.s  $f12, $f10, $f16
/* 1604 */ jalr   $t9
/* 1608 */ nop
/* 160C */ lw     $gp, 0x40($sp)
.L1610:
/* 1610 */ lw     $t0, 0x0($s3)
/* 1614 */ addiu  $t8, $zero, -0x1
/* 1618 */ sw     $t8, 0x10($sp)
/* 161C */ sw     $s5, 0x14($sp)
/* 1620 */ lw     $t1, 0x0($t0)
/* 1624 */ or     $a0, $s6, $zero
/* 1628 */ addiu  $a1, $zero, 0x57
/* 162C */ lw     $t9, 0x8($t1)  # gDLL_partfx[1]
/* 1630 */ or     $a2, $s1, $zero
/* 1634 */ or     $a3, $s2, $zero
/* 1638 */ jalr   $t9
/* 163C */ nop
/* 1640 */ addiu  $s0, $s0, 0x1
/* 1644 */ slti   $at, $s0, 0x28
/* 1648 */ bnez   $at, .L1610
/* 164C */ lw     $gp, 0x40($sp)
/* 1650 */ or     $s0, $zero, $zero
/* 1654 */ addiu  $s4, $zero, 0xA
.L1658:
/* 1658 */ lw     $t3, 0x0($s3)
/* 165C */ addiu  $t2, $zero, -0x1
/* 1660 */ sw     $t2, 0x10($sp)
/* 1664 */ sw     $s5, 0x14($sp)
/* 1668 */ lw     $t4, 0x0($t3)
/* 166C */ or     $a0, $s6, $zero
/* 1670 */ addiu  $a1, $zero, 0x58
/* 1674 */ lw     $t9, 0x8($t4)  # gDLL_partfx[1]
/* 1678 */ or     $a2, $s1, $zero
/* 167C */ or     $a3, $s2, $zero
/* 1680 */ jalr   $t9
/* 1684 */ nop
/* 1688 */ addiu  $s0, $s0, 0x1
/* 168C */ bne    $s0, $s4, .L1658
/* 1690 */ lw     $gp, 0x40($sp)
/* 1694 */ sb     $zero, 0x44($s7)
.L1698:
/* 1698 */ lw     $ra, 0x44($sp)
/* 169C */ lw     $s0, 0x20($sp)
/* 16A0 */ lw     $s1, 0x24($sp)
/* 16A4 */ lw     $s2, 0x28($sp)
/* 16A8 */ lw     $s3, 0x2C($sp)
/* 16AC */ lw     $s4, 0x30($sp)
/* 16B0 */ lw     $s5, 0x34($sp)
/* 16B4 */ lw     $s6, 0x38($sp)
/* 16B8 */ lw     $s7, 0x3C($sp)
/* 16BC */ jr     $ra
/* 16C0 */ addiu  $sp, $sp, 0x60

# creates object 0x64 at the mouth with a speed and itself as owner
glabel SandEels_createSpit
/* 16C4 */ lui    $gp, 0x0
/* 16C8 */ ori    $gp, $gp, 0x0
/* 16CC */ nop
/* 16D0 */ addiu  $sp, $sp, -0x28
/* 16D4 */ sw     $s0, 0x1C($sp)
/* 16D8 */ or     $s0, $a1, $zero
/* 16DC */ sw     $ra, 0x24($sp)
/* 16E0 */ sw     $gp, 0x20($sp)
/* 16E4 */ sw     $a0, 0x28($sp)
/* 16E8 */ lw     $t9, GOT_objNewPlacement($gp)
/* 16EC */ addiu  $a0, $zero, 0x24
/* 16F0 */ addiu  $a1, $zero, 0x64
/* 16F4 */ jalr   $t9
/* 16F8 */ nop
/* 16FC */ lwc1   $f4, 0x14($s0)
/* 1700 */ lw     $gp, 0x20($sp)
/* 1704 */ addiu  $v1, $zero, 0x1
/* 1708 */ swc1   $f4, 0x8($v0)
/* 170C */ lwc1   $f6, 0x18($s0)
/* 1710 */ addiu  $t0, $zero, 0xFF
/* 1714 */ addiu  $a3, $zero, -0x1
/* 1718 */ swc1   $f6, 0xC($v0)
/* 171C */ lwc1   $f8, 0x1C($s0)
/* 1720 */ sb     $v1, 0x4($v0)
/* 1724 */ sb     $v1, 0x5($v0)
/* 1728 */ sb     $t0, 0x6($v0)
/* 172C */ sb     $t0, 0x7($v0)
/* 1730 */ sh     $a3, 0x1E($v0)
/* 1734 */ sh     $a3, 0x20($v0)
/* 1738 */ swc1   $f8, 0x10($v0)
/* 173C */ lw     $t9, GOT_objSetupObject($gp)
/* 1740 */ sw     $zero, 0x10($sp)
/* 1744 */ or     $a2, $a3, $zero
/* 1748 */ or     $a0, $v0, $zero
/* 174C */ jalr   $t9
/* 1750 */ addiu  $a1, $zero, 0x5
/* 1754 */ beqz   $v0, .L177C
/* 1758 */ lw     $gp, 0x20($sp)
/* 175C */ lwc1   $f10, 0x38($s0)
/* 1760 */ swc1   $f10, 0x24($v0)
/* 1764 */ lwc1   $f16, 0x3C($s0)
/* 1768 */ swc1   $f16, 0x28($v0)
/* 176C */ lwc1   $f18, 0x40($s0)
/* 1770 */ swc1   $f18, 0x2C($v0)
/* 1774 */ lw     $t6, 0x28($sp)
/* 1778 */ sw     $t6, 0xC4($v0)
.L177C:
/* 177C */ lw     $ra, 0x24($sp)
/* 1780 */ lw     $s0, 0x1C($sp)
/* 1784 */ addiu  $sp, $sp, 0x28
/* 1788 */ jr     $ra
/* 178C */ nop

# move state 0: comes out of the ground (animation 8) with camera shake
glabel SandEels_moveStateRise
/* 1790 */ lui    $gp, 0x0
/* 1794 */ ori    $gp, $gp, 0x0
/* 1798 */ nop
/* 179C */ addiu  $sp, $sp, -0x40
/* 17A0 */ sw     $s1, 0x20($sp)
/* 17A4 */ sw     $s0, 0x1C($sp)
/* 17A8 */ or     $s0, $a0, $zero
/* 17AC */ or     $s1, $a1, $zero
/* 17B0 */ sw     $ra, 0x2C($sp)
/* 17B4 */ sw     $gp, 0x28($sp)
/* 17B8 */ sw     $s2, 0x24($sp)
/* 17BC */ sw     $a2, 0x48($sp)
/* 17C0 */ addiu  $v1, $zero, 0x1
/* 17C4 */ lw     $v0, 0x54($s0)
/* 17C8 */ lw     $s2, 0xB8($s0)
/* 17CC */ addiu  $t8, $zero, 0x9
/* 17D0 */ lh     $t6, 0x58($v0)
/* 17D4 */ lw     $t0, 0x3F4($s2)
/* 17D8 */ or     $a0, $s0, $zero
/* 17DC */ ori    $t7, $t6, 0x1
/* 17E0 */ sh     $t7, 0x58($v0)
/* 17E4 */ sb     $v1, 0x25B($s1)
/* 17E8 */ lw     $t9, 0x54($s0)
/* 17EC */ sb     $t8, 0x5F($t9)
/* 17F0 */ lw     $t1, 0x54($s0)
/* 17F4 */ sb     $v1, 0x60($t1)
/* 17F8 */ lw     $t9, GOT_hitAddExtraObject($gp)
/* 17FC */ sw     $t0, 0x34($sp)
/* 1800 */ jalr   $t9
/* 1804 */ nop
/* 1808 */ lb     $v1, 0x272($s1)
/* 180C */ lw     $gp, 0x28($sp)
/* 1810 */ lw     $t0, 0x34($sp)
/* 1814 */ beqz   $v1, .L1844
/* 1818 */ or     $a0, $s0, $zero
/* 181C */ lw     $t9, GOT_objSetAnim($gp)
/* 1820 */ addiu  $a1, $zero, 0x8
/* 1824 */ addiu  $a2, $zero, 0x0
/* 1828 */ or     $a3, $zero, $zero
/* 182C */ jalr   $t9
/* 1830 */ sw     $t0, 0x34($sp)
/* 1834 */ lw     $gp, 0x28($sp)
/* 1838 */ lw     $t0, 0x34($sp)
/* 183C */ sb     $zero, 0x33A($s1)
/* 1840 */ lb     $v1, 0x272($s1)
.L1844:
/* 1844 */ beql   $v1, $zero, .L18C4
/* 1848 */ lb     $t7, 0x33A($s1)
/* 184C */ lw     $t9, GOT_bitTableSet($gp)
/* 1850 */ lh     $a0, 0x39E($s2)
/* 1854 */ sw     $t0, 0x34($sp)
/* 1858 */ jalr   $t9
/* 185C */ addiu  $a1, $zero, 0x1
/* 1860 */ lbu    $t2, 0xAF($s0)
/* 1864 */ lw     $gp, 0x28($sp)
/* 1868 */ lw     $t0, 0x34($sp)
/* 186C */ addiu  $t4, $zero, 0xFF
/* 1870 */ andi   $t3, $t2, 0xFFF7
/* 1874 */ sb     $t3, 0xAF($s0)
/* 1878 */ sb     $t4, 0x36($s0)
/* 187C */ addiu  $t5, $zero, 0x1
/* 1880 */ sb     $t5, 0x341($s1)
/* 1884 */ lbu    $t6, 0x3B8($s2)
/* 1888 */ lui    $at, 0x4F80
/* 188C */ mtc1   $t6, $f4
/* 1890 */ bgez   $t6, .L18A4
/* 1894 */ cvt.s.w $f6, $f4
/* 1898 */ mtc1   $at, $f8
/* 189C */ nop
/* 18A0 */ add.s  $f6, $f6, $f8
.L18A4:
/* 18A4 */ lw     $at, GOT_ro($gp)
/* 18A8 */ lwc1   $f10, %lo(ro_30)($at)
/* 18AC */ lw     $at, GOT_ro($gp)
/* 18B0 */ div.s  $f16, $f6, $f10
/* 18B4 */ lwc1   $f18, %lo(ro_34)($at)
/* 18B8 */ add.s  $f4, $f16, $f18
/* 18BC */ swc1   $f4, 0x298($s1)
/* 18C0 */ lb     $t7, 0x33A($s1)
.L18C4:
/* 18C4 */ addiu  $t8, $zero, 0x1
/* 18C8 */ addiu  $at, $zero, -0x201
/* 18CC */ beql   $t7, $zero, .L18DC
/* 18D0 */ lw     $v0, 0x308($s1)
/* 18D4 */ sh     $t8, 0x3B6($s2)
/* 18D8 */ lw     $v0, 0x308($s1)
.L18DC:
/* 18DC */ andi   $t9, $v0, 0x200
/* 18E0 */ beqz   $t9, .L18F8
/* 18E4 */ and    $t1, $v0, $at
/* 18E8 */ sw     $t1, 0x308($s1)
/* 18EC */ lbu    $t2, 0x44($t0)
/* 18F0 */ ori    $t3, $t2, 0x20
/* 18F4 */ sb     $t3, 0x44($t0)
.L18F8:
/* 18F8 */ lbu    $t4, 0x44($t0)
/* 18FC */ lw     $at, GOT_ro($gp)
/* 1900 */ ori    $t5, $t4, 0x4
/* 1904 */ sb     $t5, 0x44($t0)
/* 1908 */ lwc1   $f8, 0x98($s0)
/* 190C */ lwc1   $f6, %lo(ro_38)($at)
/* 1910 */ ori    $t7, $t5, 0x8
/* 1914 */ c.lt.s $f8, $f6
/* 1918 */ nop
/* 191C */ bc1f   .L1928
/* 1920 */ nop
/* 1924 */ sb     $t7, 0x44($t0)
.L1928:
/* 1928 */ lw     $t9, GOT_mathRnd($gp)
/* 192C */ or     $a0, $zero, $zero
/* 1930 */ addiu  $a1, $zero, 0x1
/* 1934 */ jalr   $t9
/* 1938 */ nop
/* 193C */ lw     $gp, 0x28($sp)
/* 1940 */ or     $a0, $s0, $zero
/* 1944 */ or     $a1, $s1, $zero
/* 1948 */ lw     $s2, GOT_gDLL_objfsa($gp)
/* 194C */ lw     $t8, GOT_data($gp)
/* 1950 */ or     $a2, $zero, $zero
/* 1954 */ lw     $t9, 0x0($s2)
/* 1958 */ addiu  $t8, $t8, %lo(data_C)
/* 195C */ sw     $t8, 0x10($sp)
/* 1960 */ lw     $t1, 0x0($t9)
/* 1964 */ or     $a3, $v0, $zero
/* 1968 */ lw     $t9, 0x34($t1)  # gDLL_objfsa[12]
/* 196C */ jalr   $t9
/* 1970 */ nop
/* 1974 */ lw     $gp, 0x28($sp)
/* 1978 */ lw     $t3, 0x0($s2)
/* 197C */ or     $a0, $s0, $zero
/* 1980 */ lw     $t2, GOT_data($gp)
/* 1984 */ or     $a1, $s1, $zero
/* 1988 */ addiu  $a2, $zero, 0x7
/* 198C */ addiu  $t2, $t2, %lo(data_1C)
/* 1990 */ sw     $t2, 0x10($sp)
/* 1994 */ lw     $t4, 0x0($t3)
/* 1998 */ or     $a3, $zero, $zero
/* 199C */ lw     $t9, 0x34($t4)  # gDLL_objfsa[12]
/* 19A0 */ jalr   $t9
/* 19A4 */ nop
/* 19A8 */ lw     $t5, 0x0($s2)
/* 19AC */ lw     $gp, 0x28($sp)
/* 19B0 */ or     $a0, $s0, $zero
/* 19B4 */ lw     $t6, 0x0($t5)
/* 19B8 */ lw     $a2, GOT_D_8008C958($gp)
/* 19BC */ or     $a1, $s1, $zero
/* 19C0 */ lw     $t9, 0x30($t6)  # gDLL_objfsa[11]
/* 19C4 */ addiu  $a3, $zero, 0x4
/* 19C8 */ lw     $a2, 0x0($a2)
/* 19CC */ jalr   $t9
/* 19D0 */ nop
/* 19D4 */ lw     $gp, 0x28($sp)
/* 19D8 */ or     $v0, $zero, $zero
/* 19DC */ lw     $ra, 0x2C($sp)
/* 19E0 */ lw     $s0, 0x1C($sp)
/* 19E4 */ lw     $s1, 0x20($sp)
/* 19E8 */ lw     $s2, 0x24($sp)
/* 19EC */ jr     $ra
/* 19F0 */ addiu  $sp, $sp, 0x40

# move state 1: as 0 with animation 11 and higher speed
glabel SandEels_moveStateRiseFast
/* 19F4 */ lui    $gp, 0x0
/* 19F8 */ ori    $gp, $gp, 0x0
/* 19FC */ nop
/* 1A00 */ addiu  $sp, $sp, -0x40
/* 1A04 */ sw     $s1, 0x24($sp)
/* 1A08 */ sw     $s0, 0x20($sp)
/* 1A0C */ or     $s0, $a1, $zero
/* 1A10 */ or     $s1, $a0, $zero
/* 1A14 */ sw     $ra, 0x2C($sp)
/* 1A18 */ sw     $gp, 0x28($sp)
/* 1A1C */ sw     $a2, 0x48($sp)
/* 1A20 */ lw     $v0, 0x54($s1)
/* 1A24 */ lw     $t1, 0xB8($s1)
/* 1A28 */ addiu  $t8, $zero, 0x1
/* 1A2C */ lh     $t6, 0x58($v0)
/* 1A30 */ lw     $t0, 0x3F4($t1)
/* 1A34 */ or     $a0, $s1, $zero
/* 1A38 */ ori    $t7, $t6, 0x1
/* 1A3C */ sh     $t7, 0x58($v0)
/* 1A40 */ lb     $v1, 0x272($s0)
/* 1A44 */ sb     $t8, 0x25B($s0)
/* 1A48 */ addiu  $a1, $zero, 0xB
/* 1A4C */ beqz   $v1, .L1A7C
/* 1A50 */ addiu  $a2, $zero, 0x0
/* 1A54 */ lw     $t9, GOT_objSetAnim($gp)
/* 1A58 */ or     $a3, $zero, $zero
/* 1A5C */ sw     $t0, 0x34($sp)
/* 1A60 */ jalr   $t9
/* 1A64 */ sw     $t1, 0x38($sp)
/* 1A68 */ lw     $gp, 0x28($sp)
/* 1A6C */ lw     $t0, 0x34($sp)
/* 1A70 */ lw     $t1, 0x38($sp)
/* 1A74 */ sb     $zero, 0x33A($s0)
/* 1A78 */ lb     $v1, 0x272($s0)
.L1A7C:
/* 1A7C */ beqz   $v1, .L1AFC
/* 1A80 */ addiu  $a1, $zero, 0x1
/* 1A84 */ lw     $t9, GOT_bitTableSet($gp)
/* 1A88 */ lh     $a0, 0x39E($t1)
/* 1A8C */ sw     $t1, 0x38($sp)
/* 1A90 */ jalr   $t9
/* 1A94 */ sw     $t0, 0x34($sp)
/* 1A98 */ lbu    $t9, 0xAF($s1)
/* 1A9C */ lw     $t1, 0x38($sp)
/* 1AA0 */ lw     $gp, 0x28($sp)
/* 1AA4 */ lw     $t0, 0x34($sp)
/* 1AA8 */ addiu  $t3, $zero, 0xFF
/* 1AAC */ andi   $t2, $t9, 0xFFF7
/* 1AB0 */ sb     $t2, 0xAF($s1)
/* 1AB4 */ sb     $t3, 0x36($s1)
/* 1AB8 */ addiu  $t4, $zero, 0x1
/* 1ABC */ sb     $t4, 0x341($s0)
/* 1AC0 */ lbu    $t5, 0x3B8($t1)
/* 1AC4 */ lui    $at, 0x4F80
/* 1AC8 */ mtc1   $t5, $f4
/* 1ACC */ bgez   $t5, .L1AE0
/* 1AD0 */ cvt.s.w $f6, $f4
/* 1AD4 */ mtc1   $at, $f8
/* 1AD8 */ nop
/* 1ADC */ add.s  $f6, $f6, $f8
.L1AE0:
/* 1AE0 */ lw     $at, GOT_ro($gp)
/* 1AE4 */ lwc1   $f10, %lo(ro_3C)($at)
/* 1AE8 */ lw     $at, GOT_ro($gp)
/* 1AEC */ div.s  $f16, $f6, $f10
/* 1AF0 */ lwc1   $f18, %lo(ro_40)($at)
/* 1AF4 */ add.s  $f4, $f16, $f18
/* 1AF8 */ swc1   $f4, 0x298($s0)
.L1AFC:
/* 1AFC */ lb     $t6, 0x33A($s0)
/* 1B00 */ addiu  $t7, $zero, 0x1
/* 1B04 */ addiu  $at, $zero, -0x201
/* 1B08 */ beql   $t6, $zero, .L1B18
/* 1B0C */ lw     $v0, 0x308($s0)
/* 1B10 */ sh     $t7, 0x3B6($t1)
/* 1B14 */ lw     $v0, 0x308($s0)
.L1B18:
/* 1B18 */ andi   $t8, $v0, 0x200
/* 1B1C */ beqz   $t8, .L1B34
/* 1B20 */ and    $t9, $v0, $at
/* 1B24 */ sw     $t9, 0x308($s0)
/* 1B28 */ lbu    $t2, 0x44($t0)
/* 1B2C */ ori    $t3, $t2, 0x20
/* 1B30 */ sb     $t3, 0x44($t0)
.L1B34:
/* 1B34 */ lbu    $t4, 0x44($t0)
/* 1B38 */ lw     $at, GOT_ro($gp)
/* 1B3C */ ori    $t5, $t4, 0x4
/* 1B40 */ sb     $t5, 0x44($t0)
/* 1B44 */ lwc1   $f8, 0x98($s1)
/* 1B48 */ lwc1   $f6, %lo(ro_44)($at)
/* 1B4C */ ori    $t7, $t5, 0x8
/* 1B50 */ c.lt.s $f8, $f6
/* 1B54 */ nop
/* 1B58 */ bc1f   .L1B64
/* 1B5C */ nop
/* 1B60 */ sb     $t7, 0x44($t0)
.L1B64:
/* 1B64 */ lw     $t9, GOT_mathRnd($gp)
/* 1B68 */ or     $a0, $zero, $zero
/* 1B6C */ addiu  $a1, $zero, 0x1
/* 1B70 */ jalr   $t9
/* 1B74 */ nop
/* 1B78 */ lw     $gp, 0x28($sp)
/* 1B7C */ or     $a0, $s1, $zero
/* 1B80 */ or     $a1, $s0, $zero
/* 1B84 */ lw     $t9, GOT_gDLL_objfsa($gp)
/* 1B88 */ lw     $t8, GOT_data($gp)
/* 1B8C */ or     $a2, $zero, $zero
/* 1B90 */ lw     $t9, 0x0($t9)
/* 1B94 */ addiu  $t8, $t8, %lo(data_C)
/* 1B98 */ sw     $t8, 0x10($sp)
/* 1B9C */ lw     $t2, 0x0($t9)
/* 1BA0 */ or     $a3, $v0, $zero
/* 1BA4 */ lw     $t9, 0x34($t2)  # gDLL_objfsa[12]
/* 1BA8 */ jalr   $t9
/* 1BAC */ nop
/* 1BB0 */ lw     $gp, 0x28($sp)
/* 1BB4 */ or     $a0, $s1, $zero
/* 1BB8 */ or     $a1, $s0, $zero
/* 1BBC */ lw     $t4, GOT_gDLL_objfsa($gp)
/* 1BC0 */ lw     $t3, GOT_data($gp)
/* 1BC4 */ addiu  $a2, $zero, 0x7
/* 1BC8 */ lw     $t4, 0x0($t4)
/* 1BCC */ addiu  $t3, $t3, %lo(data_1C)
/* 1BD0 */ sw     $t3, 0x10($sp)
/* 1BD4 */ lw     $t5, 0x0($t4)
/* 1BD8 */ or     $a3, $zero, $zero
/* 1BDC */ lw     $t9, 0x34($t5)  # gDLL_objfsa[12]
/* 1BE0 */ jalr   $t9
/* 1BE4 */ nop
/* 1BE8 */ lw     $gp, 0x28($sp)
/* 1BEC */ or     $a0, $s1, $zero
/* 1BF0 */ or     $a1, $s0, $zero
/* 1BF4 */ lw     $t6, GOT_gDLL_objfsa($gp)
/* 1BF8 */ lw     $a2, GOT_D_8008C958($gp)
/* 1BFC */ addiu  $a3, $zero, 0x4
/* 1C00 */ lw     $t6, 0x0($t6)
/* 1C04 */ lw     $a2, 0x0($a2)
/* 1C08 */ lw     $t7, 0x0($t6)
/* 1C0C */ lw     $t9, 0x30($t7)  # gDLL_objfsa[11]
/* 1C10 */ jalr   $t9
/* 1C14 */ nop
/* 1C18 */ lw     $gp, 0x28($sp)
/* 1C1C */ or     $v0, $zero, $zero
/* 1C20 */ lw     $ra, 0x2C($sp)
/* 1C24 */ lw     $s0, 0x20($sp)
/* 1C28 */ lw     $s1, 0x24($sp)
/* 1C2C */ jr     $ra
/* 1C30 */ addiu  $sp, $sp, 0x40

# move state 2: goes into the ground, forgets the target, becomes hidden
glabel SandEels_moveStateWithdraw
/* 1C34 */ lui    $gp, 0x0
/* 1C38 */ ori    $gp, $gp, 0x0
/* 1C3C */ nop
/* 1C40 */ addiu  $sp, $sp, -0x38
/* 1C44 */ sw     $s1, 0x24($sp)
/* 1C48 */ sw     $s0, 0x20($sp)
/* 1C4C */ or     $s0, $a1, $zero
/* 1C50 */ or     $s1, $a0, $zero
/* 1C54 */ sw     $ra, 0x2C($sp)
/* 1C58 */ sw     $gp, 0x28($sp)
/* 1C5C */ sw     $a2, 0x40($sp)
/* 1C60 */ lw     $t6, 0xB8($s1)
/* 1C64 */ addiu  $at, $zero, 0x4
/* 1C68 */ sw     $t6, 0x34($sp)
/* 1C6C */ lh     $t7, 0x26E($s0)
/* 1C70 */ beql   $t7, $at, .L1CA8
/* 1C74 */ lw     $t9, 0x34($sp)
/* 1C78 */ lb     $t8, 0x272($s0)
/* 1C7C */ or     $a0, $s1, $zero
/* 1C80 */ beql   $t8, $zero, .L1CA8
/* 1C84 */ lw     $t9, 0x34($sp)
/* 1C88 */ lw     $t9, GOT_objSetAnim($gp)
/* 1C8C */ addiu  $a1, $zero, 0xE
/* 1C90 */ addiu  $a2, $zero, 0x0
/* 1C94 */ jalr   $t9
/* 1C98 */ or     $a3, $zero, $zero
/* 1C9C */ lw     $gp, 0x28($sp)
/* 1CA0 */ sb     $zero, 0x33A($s0)
/* 1CA4 */ lw     $t9, 0x34($sp)
.L1CA8:
/* 1CA8 */ lw     $v0, 0x3F4($t9)
/* 1CAC */ lbu    $t0, 0x44($v0)
/* 1CB0 */ ori    $t1, $t0, 0xC
/* 1CB4 */ sb     $t1, 0x44($v0)
/* 1CB8 */ lb     $t2, 0x272($s0)
/* 1CBC */ beql   $t2, $zero, .L1CEC
/* 1CC0 */ lb     $t5, 0x33A($s0)
/* 1CC4 */ lw     $v0, 0x54($s1)
/* 1CC8 */ lw     $at, GOT_ro($gp)
/* 1CCC */ mtc1   $zero, $f6
/* 1CD0 */ lh     $t3, 0x58($v0)
/* 1CD4 */ andi   $t4, $t3, 0xFFFE
/* 1CD8 */ sh     $t4, 0x58($v0)
/* 1CDC */ lwc1   $f4, %lo(ro_48)($at)
/* 1CE0 */ swc1   $f6, 0x278($s0)
/* 1CE4 */ swc1   $f4, 0x298($s0)
/* 1CE8 */ lb     $t5, 0x33A($s0)
.L1CEC:
/* 1CEC */ beqz   $t5, .L1D4C
/* 1CF0 */ nop
/* 1CF4 */ lw     $t9, GOT_bitTableSet($gp)
/* 1CF8 */ lw     $t6, 0x34($sp)
/* 1CFC */ or     $a1, $zero, $zero
/* 1D00 */ jalr   $t9
/* 1D04 */ lh     $a0, 0x39E($t6)
/* 1D08 */ lw     $gp, 0x28($sp)
/* 1D0C */ or     $a0, $s1, $zero
/* 1D10 */ addiu  $a1, $zero, 0x8
/* 1D14 */ lw     $t9, GOT_objSetAnim($gp)
/* 1D18 */ addiu  $a2, $zero, 0x0
/* 1D1C */ or     $a3, $zero, $zero
/* 1D20 */ jalr   $t9
/* 1D24 */ nop
/* 1D28 */ lw     $gp, 0x28($sp)
/* 1D2C */ sw     $zero, 0x2C8($s0)
/* 1D30 */ sb     $zero, 0x25B($s0)
/* 1D34 */ sb     $zero, 0x33D($s0)
/* 1D38 */ lw     $t7, 0x34($sp)
/* 1D3C */ sh     $zero, 0x3B6($t7)
/* 1D40 */ lbu    $t8, 0xAF($s1)
/* 1D44 */ ori    $t9, $t8, 0x8
/* 1D48 */ sb     $t9, 0xAF($s1)
.L1D4C:
/* 1D4C */ lw     $t9, GOT_mathRnd($gp)
/* 1D50 */ addiu  $a0, $zero, 0x3
/* 1D54 */ addiu  $a1, $zero, 0x4
/* 1D58 */ jalr   $t9
/* 1D5C */ nop
/* 1D60 */ lw     $gp, 0x28($sp)
/* 1D64 */ or     $a0, $s1, $zero
/* 1D68 */ or     $a1, $s0, $zero
/* 1D6C */ lw     $t1, GOT_gDLL_objfsa($gp)
/* 1D70 */ lw     $t0, GOT_data($gp)
/* 1D74 */ or     $a2, $zero, $zero
/* 1D78 */ lw     $t1, 0x0($t1)
/* 1D7C */ addiu  $t0, $t0, %lo(data_1C)
/* 1D80 */ sw     $t0, 0x10($sp)
/* 1D84 */ lw     $t2, 0x0($t1)
/* 1D88 */ or     $a3, $v0, $zero
/* 1D8C */ lw     $t9, 0x34($t2)  # gDLL_objfsa[12]
/* 1D90 */ jalr   $t9
/* 1D94 */ nop
/* 1D98 */ lw     $gp, 0x28($sp)
/* 1D9C */ or     $a0, $s1, $zero
/* 1DA0 */ or     $a1, $s0, $zero
/* 1DA4 */ lw     $t4, GOT_gDLL_objfsa($gp)
/* 1DA8 */ lw     $t3, GOT_data($gp)
/* 1DAC */ addiu  $a2, $zero, 0x7
/* 1DB0 */ lw     $t4, 0x0($t4)
/* 1DB4 */ addiu  $t3, $t3, %lo(data_1C)
/* 1DB8 */ sw     $t3, 0x10($sp)
/* 1DBC */ lw     $t5, 0x0($t4)
/* 1DC0 */ or     $a3, $zero, $zero
/* 1DC4 */ lw     $t9, 0x34($t5)  # gDLL_objfsa[12]
/* 1DC8 */ jalr   $t9
/* 1DCC */ nop
/* 1DD0 */ lw     $gp, 0x28($sp)
/* 1DD4 */ or     $v0, $zero, $zero
/* 1DD8 */ lw     $ra, 0x2C($sp)
/* 1DDC */ lw     $s0, 0x20($sp)
/* 1DE0 */ lw     $s1, 0x24($sp)
/* 1DE4 */ jr     $ra
/* 1DE8 */ addiu  $sp, $sp, 0x38

# move state 3: animation 4 with shake; cannot be hit; used after two quick hits
glabel SandEels_moveStateDuck
/* 1DEC */ lui    $gp, 0x0
/* 1DF0 */ ori    $gp, $gp, 0x0
/* 1DF4 */ nop
/* 1DF8 */ addiu  $sp, $sp, -0x40
/* 1DFC */ sw     $s1, 0x24($sp)
/* 1E00 */ sw     $s0, 0x20($sp)
/* 1E04 */ or     $s0, $a1, $zero
/* 1E08 */ or     $s1, $a0, $zero
/* 1E0C */ sw     $ra, 0x2C($sp)
/* 1E10 */ sw     $gp, 0x28($sp)
/* 1E14 */ sw     $a2, 0x48($sp)
/* 1E18 */ lw     $v0, 0xB8($s1)
/* 1E1C */ lw     $t7, 0x54($s1)
/* 1E20 */ addiu  $t6, $zero, 0xA
/* 1E24 */ lw     $v1, 0x3F4($v0)
/* 1E28 */ sb     $t6, 0x5F($t7)
/* 1E2C */ lw     $t9, 0x54($s1)
/* 1E30 */ addiu  $t8, $zero, 0x1
/* 1E34 */ or     $a0, $s1, $zero
/* 1E38 */ sb     $t8, 0x60($t9)
/* 1E3C */ lw     $t9, GOT_hitAddExtraObject($gp)
/* 1E40 */ sw     $v1, 0x34($sp)
/* 1E44 */ jalr   $t9
/* 1E48 */ nop
/* 1E4C */ lb     $v0, 0x272($s0)
/* 1E50 */ lw     $gp, 0x28($sp)
/* 1E54 */ lw     $v1, 0x34($sp)
/* 1E58 */ beqz   $v0, .L1E68
/* 1E5C */ or     $a0, $s1, $zero
/* 1E60 */ sb     $zero, 0x33A($s0)
/* 1E64 */ lb     $v0, 0x272($s0)
.L1E68:
/* 1E68 */ beqz   $v0, .L1E90
/* 1E6C */ addiu  $a1, $zero, 0x4
/* 1E70 */ lw     $t9, GOT_objSetAnim($gp)
/* 1E74 */ addiu  $a2, $zero, 0x0
/* 1E78 */ or     $a3, $zero, $zero
/* 1E7C */ jalr   $t9
/* 1E80 */ sw     $v1, 0x34($sp)
/* 1E84 */ lw     $gp, 0x28($sp)
/* 1E88 */ lw     $v1, 0x34($sp)
/* 1E8C */ sb     $zero, 0x33A($s0)
.L1E90:
/* 1E90 */ lw     $at, GOT_ro($gp)
/* 1E94 */ lw     $v0, 0x308($s0)
/* 1E98 */ addiu  $t0, $zero, 0x3
/* 1E9C */ sb     $t0, 0x341($s0)
/* 1EA0 */ lwc1   $f4, %lo(ro_4C)($at)
/* 1EA4 */ andi   $t1, $v0, 0x200
/* 1EA8 */ beqz   $t1, .L1EC8
/* 1EAC */ swc1   $f4, 0x298($s0)
/* 1EB0 */ addiu  $at, $zero, -0x201
/* 1EB4 */ and    $t2, $v0, $at
/* 1EB8 */ sw     $t2, 0x308($s0)
/* 1EBC */ lbu    $t3, 0x44($v1)
/* 1EC0 */ ori    $t4, $t3, 0x10
/* 1EC4 */ sb     $t4, 0x44($v1)
.L1EC8:
/* 1EC8 */ lbu    $t5, 0x44($v1)
/* 1ECC */ or     $a0, $zero, $zero
/* 1ED0 */ addiu  $a1, $zero, 0x1
/* 1ED4 */ ori    $t6, $t5, 0xC
/* 1ED8 */ sb     $t6, 0x44($v1)
/* 1EDC */ lw     $t9, GOT_mathRnd($gp)
/* 1EE0 */ jalr   $t9
/* 1EE4 */ nop
/* 1EE8 */ lw     $gp, 0x28($sp)
/* 1EEC */ or     $a0, $s1, $zero
/* 1EF0 */ or     $a1, $s0, $zero
/* 1EF4 */ lw     $t8, GOT_gDLL_objfsa($gp)
/* 1EF8 */ lw     $t7, GOT_data($gp)
/* 1EFC */ or     $a2, $zero, $zero
/* 1F00 */ lw     $t8, 0x0($t8)
/* 1F04 */ addiu  $t7, $t7, %lo(data_0)
/* 1F08 */ sw     $t7, 0x10($sp)
/* 1F0C */ lw     $t9, 0x0($t8)
/* 1F10 */ or     $a3, $v0, $zero
/* 1F14 */ lw     $t9, 0x34($t9)  # gDLL_objfsa[12]
/* 1F18 */ jalr   $t9
/* 1F1C */ nop
/* 1F20 */ lw     $gp, 0x28($sp)
/* 1F24 */ or     $a0, $s1, $zero
/* 1F28 */ or     $a1, $s0, $zero
/* 1F2C */ lw     $t1, GOT_gDLL_objfsa($gp)
/* 1F30 */ lw     $t0, GOT_data($gp)
/* 1F34 */ addiu  $a2, $zero, 0x7
/* 1F38 */ lw     $t1, 0x0($t1)
/* 1F3C */ addiu  $t0, $t0, %lo(data_1C)
/* 1F40 */ sw     $t0, 0x10($sp)
/* 1F44 */ lw     $t2, 0x0($t1)
/* 1F48 */ or     $a3, $zero, $zero
/* 1F4C */ lw     $t9, 0x34($t2)  # gDLL_objfsa[12]
/* 1F50 */ jalr   $t9
/* 1F54 */ nop
/* 1F58 */ lw     $gp, 0x28($sp)
/* 1F5C */ or     $v0, $zero, $zero
/* 1F60 */ lw     $ra, 0x2C($sp)
/* 1F64 */ lw     $s0, 0x20($sp)
/* 1F68 */ lw     $s1, 0x24($sp)
/* 1F6C */ jr     $ra
/* 1F70 */ addiu  $sp, $sp, 0x40

# move state 4: animation 9, moves forward by the stick with sand particles only at its head
glabel SandEels_moveStateBurrow
/* 1F74 */ lui    $gp, 0x0
/* 1F78 */ ori    $gp, $gp, 0x0
/* 1F7C */ nop
/* 1F80 */ addiu  $sp, $sp, -0x30
/* 1F84 */ sw     $s0, 0x1C($sp)
/* 1F88 */ or     $s0, $a1, $zero
/* 1F8C */ sw     $ra, 0x24($sp)
/* 1F90 */ sw     $gp, 0x20($sp)
/* 1F94 */ sw     $a2, 0x38($sp)
/* 1F98 */ lb     $t6, 0x272($s0)
/* 1F9C */ lw     $v1, 0xB8($a0)
/* 1FA0 */ addiu  $a1, $zero, 0x9
/* 1FA4 */ beqz   $t6, .L1FD0
/* 1FA8 */ addiu  $a2, $zero, 0x0
/* 1FAC */ lw     $t9, GOT_objSetAnim($gp)
/* 1FB0 */ or     $a3, $zero, $zero
/* 1FB4 */ sw     $v1, 0x2C($sp)
/* 1FB8 */ jalr   $t9
/* 1FBC */ sw     $a0, 0x30($sp)
/* 1FC0 */ lw     $gp, 0x20($sp)
/* 1FC4 */ lw     $v1, 0x2C($sp)
/* 1FC8 */ lw     $a0, 0x30($sp)
/* 1FCC */ sb     $zero, 0x33A($s0)
.L1FD0:
/* 1FD0 */ lw     $v0, 0x3F4($v1)
/* 1FD4 */ lbu    $t7, 0x44($v0)
/* 1FD8 */ ori    $t8, $t7, 0xC
/* 1FDC */ sb     $t8, 0x44($v0)
/* 1FE0 */ lb     $t9, 0x272($s0)
/* 1FE4 */ beql   $t9, $zero, .L2004
/* 1FE8 */ lh     $t3, 0x32A($s0)
/* 1FEC */ lbu    $t0, 0xAF($a0)
/* 1FF0 */ addiu  $t2, $zero, 0x4
/* 1FF4 */ ori    $t1, $t0, 0x8
/* 1FF8 */ sb     $t1, 0xAF($a0)
/* 1FFC */ sh     $t2, 0x3B6($v1)
/* 2000 */ lh     $t3, 0x32A($s0)
.L2004:
/* 2004 */ lw     $at, GOT_D_8008C958($gp)
/* 2008 */ lh     $t4, 0x0($a0)
/* 200C */ mtc1   $t3, $f4
/* 2010 */ lwc1   $f8, 0x0($at)
/* 2014 */ lui    $at, 0x4140
/* 2018 */ cvt.s.w $f6, $f4
/* 201C */ mtc1   $at, $f16
/* 2020 */ lui    $at, 0x4336
/* 2024 */ mtc1   $at, $f4
/* 2028 */ lw     $at, GOT_ro($gp)
/* 202C */ lw     $t8, GOT_gDLL_objfsa($gp)
/* 2030 */ mul.s  $f10, $f6, $f8
/* 2034 */ mtc1   $t4, $f8
/* 2038 */ lw     $t7, GOT_data($gp)
/* 203C */ or     $a1, $s0, $zero
/* 2040 */ addiu  $a2, $zero, 0x7
/* 2044 */ addiu  $t7, $t7, %lo(data_1C)
/* 2048 */ or     $a3, $zero, $zero
/* 204C */ div.s  $f18, $f10, $f16
/* 2050 */ cvt.s.w $f10, $f8
/* 2054 */ mul.s  $f6, $f18, $f4
/* 2058 */ add.s  $f16, $f10, $f6
/* 205C */ trunc.w.s $f18, $f16
/* 2060 */ mfc1   $t6, $f18
/* 2064 */ nop
/* 2068 */ sh     $t6, 0x0($a0)
/* 206C */ lwc1   $f4, %lo(ro_50)($at)
/* 2070 */ lui    $at, 0x3F80
/* 2074 */ mtc1   $at, $f8
/* 2078 */ swc1   $f4, 0x298($s0)
/* 207C */ swc1   $f8, 0x278($s0)
/* 2080 */ lw     $t8, 0x0($t8)
/* 2084 */ sw     $t7, 0x10($sp)
/* 2088 */ lw     $t9, 0x0($t8)
/* 208C */ lw     $t9, 0x34($t9)  # gDLL_objfsa[12]
/* 2090 */ jalr   $t9
/* 2094 */ nop
/* 2098 */ lw     $gp, 0x20($sp)
/* 209C */ or     $v0, $zero, $zero
/* 20A0 */ lw     $ra, 0x24($sp)
/* 20A4 */ lw     $s0, 0x1C($sp)
/* 20A8 */ addiu  $sp, $sp, 0x30
/* 20AC */ jr     $ra
/* 20B0 */ nop

# move state 5: attack kind 10 with animation 6 or 10, moves up to the enemy if it can move
glabel SandEels_moveStateAttackA
/* 20B4 */ lui    $gp, 0x0
/* 20B8 */ ori    $gp, $gp, 0x0
/* 20BC */ nop
/* 20C0 */ addiu  $sp, $sp, -0x38
/* 20C4 */ sw     $s1, 0x24($sp)
/* 20C8 */ sw     $s0, 0x20($sp)
/* 20CC */ or     $s0, $a1, $zero
/* 20D0 */ or     $s1, $a0, $zero
/* 20D4 */ sw     $ra, 0x2C($sp)
/* 20D8 */ sw     $gp, 0x28($sp)
/* 20DC */ sw     $a2, 0x40($sp)
/* 20E0 */ lw     $v1, 0xB8($s1)
/* 20E4 */ addiu  $t8, $zero, 0xA
/* 20E8 */ addiu  $t0, $zero, 0x1
/* 20EC */ lw     $v0, 0x3F4($v1)
/* 20F0 */ or     $a0, $s1, $zero
/* 20F4 */ lbu    $t6, 0x44($v0)
/* 20F8 */ ori    $t7, $t6, 0x4
/* 20FC */ sb     $t7, 0x44($v0)
/* 2100 */ lw     $t9, 0x54($s1)
/* 2104 */ sb     $t8, 0x5F($t9)
/* 2108 */ lw     $t1, 0x54($s1)
/* 210C */ sb     $t0, 0x60($t1)
/* 2110 */ lw     $t9, GOT_hitAddExtraObject($gp)
/* 2114 */ sw     $v1, 0x34($sp)
/* 2118 */ jalr   $t9
/* 211C */ nop
/* 2120 */ lb     $t2, 0x272($s0)
/* 2124 */ lw     $gp, 0x28($sp)
/* 2128 */ beql   $t2, $zero, .L2220
/* 212C */ lw     $v0, 0x34($sp)
/* 2130 */ lw     $t9, GOT_mathRnd($gp)
/* 2134 */ or     $a0, $zero, $zero
/* 2138 */ addiu  $a1, $zero, 0x1
/* 213C */ jalr   $t9
/* 2140 */ nop
/* 2144 */ beqz   $v0, .L219C
/* 2148 */ lw     $gp, 0x28($sp)
/* 214C */ lw     $t9, GOT_mathRnd($gp)
/* 2150 */ or     $a0, $zero, $zero
/* 2154 */ addiu  $a1, $zero, 0x2
/* 2158 */ jalr   $t9
/* 215C */ nop
/* 2160 */ lw     $gp, 0x28($sp)
/* 2164 */ or     $a0, $s1, $zero
/* 2168 */ lw     $at, GOT_data($gp)
/* 216C */ sb     $v0, %lo(data_130)($at)
/* 2170 */ lb     $t3, 0x272($s0)
/* 2174 */ beql   $t3, $zero, .L21D8
/* 2178 */ lw     $v0, 0x34($sp)
/* 217C */ lw     $t9, GOT_objSetAnim($gp)
/* 2180 */ addiu  $a1, $zero, 0x6
/* 2184 */ addiu  $a2, $zero, 0x0
/* 2188 */ jalr   $t9
/* 218C */ or     $a3, $zero, $zero
/* 2190 */ lw     $gp, 0x28($sp)
/* 2194 */ b      .L21D4
/* 2198 */ sb     $zero, 0x33A($s0)
.L219C:
/* 219C */ lw     $at, GOT_data($gp)
/* 21A0 */ addiu  $t4, $zero, 0x3
/* 21A4 */ or     $a0, $s1, $zero
/* 21A8 */ sb     $t4, %lo(data_130)($at)
/* 21AC */ lb     $t5, 0x272($s0)
/* 21B0 */ beql   $t5, $zero, .L21D8
/* 21B4 */ lw     $v0, 0x34($sp)
/* 21B8 */ lw     $t9, GOT_objSetAnim($gp)
/* 21BC */ addiu  $a1, $zero, 0xA
/* 21C0 */ addiu  $a2, $zero, 0x0
/* 21C4 */ jalr   $t9
/* 21C8 */ or     $a3, $zero, $zero
/* 21CC */ lw     $gp, 0x28($sp)
/* 21D0 */ sb     $zero, 0x33A($s0)
.L21D4:
/* 21D4 */ lw     $v0, 0x34($sp)
.L21D8:
/* 21D8 */ addiu  $t6, $zero, 0x1
/* 21DC */ sb     $t6, 0x341($s0)
/* 21E0 */ lbu    $t7, 0x3B8($v0)
/* 21E4 */ lui    $at, 0x4F80
/* 21E8 */ mtc1   $t7, $f4
/* 21EC */ bgez   $t7, .L2200
/* 21F0 */ cvt.s.w $f6, $f4
/* 21F4 */ mtc1   $at, $f8
/* 21F8 */ nop
/* 21FC */ add.s  $f6, $f6, $f8
.L2200:
/* 2200 */ lw     $at, GOT_ro($gp)
/* 2204 */ lwc1   $f10, %lo(ro_54)($at)
/* 2208 */ lw     $at, GOT_ro($gp)
/* 220C */ div.s  $f16, $f6, $f10
/* 2210 */ lwc1   $f18, %lo(ro_58)($at)
/* 2214 */ add.s  $f4, $f16, $f18
/* 2218 */ swc1   $f4, 0x298($s0)
/* 221C */ lw     $v0, 0x34($sp)
.L2220:
/* 2220 */ lbu    $t8, 0x3B8($v0)
/* 2224 */ slti   $at, $t8, 0x33
/* 2228 */ bnel   $at, $zero, .L22C8
/* 222C */ mtc1   $zero, $f18
/* 2230 */ lbu    $t9, 0x3B0($v0)
/* 2234 */ lui    $at, 0x425C
/* 2238 */ andi   $t0, $t9, 0x2
/* 223C */ bnel   $t0, $zero, .L22C8
/* 2240 */ mtc1   $zero, $f18
/* 2244 */ mtc1   $at, $f12
/* 2248 */ lwc1   $f2, 0x2B8($s0)
/* 224C */ c.lt.s $f12, $f2
/* 2250 */ nop
/* 2254 */ bc1fl  .L22BC
/* 2258 */ mtc1   $zero, $f10
/* 225C */ lb     $t1, 0x33A($s0)
/* 2260 */ bnel   $t1, $zero, .L22BC
/* 2264 */ mtc1   $zero, $f10
/* 2268 */ div.s  $f8, $f2, $f12
/* 226C */ lui    $at, 0x3F80
/* 2270 */ mtc1   $at, $f6
/* 2274 */ lui    $at, 0x4F80
/* 2278 */ sub.s  $f0, $f8, $f6
/* 227C */ swc1   $f0, 0x278($s0)
/* 2280 */ lbu    $t2, 0x3B8($v0)
/* 2284 */ mtc1   $t2, $f10
/* 2288 */ bgez   $t2, .L229C
/* 228C */ cvt.s.w $f16, $f10
/* 2290 */ mtc1   $at, $f18
/* 2294 */ nop
/* 2298 */ add.s  $f16, $f16, $f18
.L229C:
/* 229C */ lui    $at, 0x4248
/* 22A0 */ mtc1   $at, $f4
/* 22A4 */ nop
/* 22A8 */ div.s  $f8, $f16, $f4
/* 22AC */ mul.s  $f6, $f0, $f8
/* 22B0 */ b      .L22D0
/* 22B4 */ swc1   $f6, 0x278($s0)
/* 22B8 */ mtc1   $zero, $f10
.L22BC:
/* 22BC */ b      .L22D0
/* 22C0 */ swc1   $f10, 0x278($s0)
/* 22C4 */ mtc1   $zero, $f18
.L22C8:
/* 22C8 */ nop
/* 22CC */ swc1   $f18, 0x278($s0)
.L22D0:
/* 22D0 */ lw     $t4, GOT_gDLL_objfsa($gp)
/* 22D4 */ lw     $t3, GOT_data($gp)
/* 22D8 */ lw     $a3, GOT_data($gp)
/* 22DC */ lw     $t4, 0x0($t4)
/* 22E0 */ addiu  $t3, $t3, %lo(data_C)
/* 22E4 */ sw     $t3, 0x10($sp)
/* 22E8 */ lw     $t5, 0x0($t4)
/* 22EC */ or     $a0, $s1, $zero
/* 22F0 */ or     $a1, $s0, $zero
/* 22F4 */ lw     $t9, 0x34($t5)  # gDLL_objfsa[12]
/* 22F8 */ or     $a2, $zero, $zero
/* 22FC */ lbu    $a3, %lo(data_130)($a3)
/* 2300 */ jalr   $t9
/* 2304 */ nop
/* 2308 */ lw     $gp, 0x28($sp)
/* 230C */ or     $a0, $s1, $zero
/* 2310 */ or     $a1, $s0, $zero
/* 2314 */ lw     $t6, GOT_gDLL_objfsa($gp)
/* 2318 */ lw     $a2, GOT_D_8008C958($gp)
/* 231C */ addiu  $a3, $zero, 0x4
/* 2320 */ lw     $t6, 0x0($t6)
/* 2324 */ lw     $a2, 0x0($a2)
/* 2328 */ lw     $t7, 0x0($t6)
/* 232C */ lw     $t9, 0x30($t7)  # gDLL_objfsa[11]
/* 2330 */ jalr   $t9
/* 2334 */ nop
/* 2338 */ lw     $gp, 0x28($sp)
/* 233C */ or     $v0, $zero, $zero
/* 2340 */ lw     $ra, 0x2C($sp)
/* 2344 */ lw     $s0, 0x20($sp)
/* 2348 */ lw     $s1, 0x24($sp)
/* 234C */ jr     $ra
/* 2350 */ addiu  $sp, $sp, 0x38

# move state 6: attack kind 10 with animation 7 or 3, moves up to the enemy if it can move
glabel SandEels_moveStateAttackB
/* 2354 */ lui    $gp, 0x0
/* 2358 */ ori    $gp, $gp, 0x0
/* 235C */ nop
/* 2360 */ addiu  $sp, $sp, -0x38
/* 2364 */ sw     $s1, 0x24($sp)
/* 2368 */ sw     $s0, 0x20($sp)
/* 236C */ or     $s0, $a1, $zero
/* 2370 */ or     $s1, $a0, $zero
/* 2374 */ sw     $ra, 0x2C($sp)
/* 2378 */ sw     $gp, 0x28($sp)
/* 237C */ sw     $a2, 0x40($sp)
/* 2380 */ lw     $v1, 0xB8($s1)
/* 2384 */ addiu  $t8, $zero, 0xA
/* 2388 */ addiu  $t0, $zero, 0x1
/* 238C */ lw     $v0, 0x3F4($v1)
/* 2390 */ or     $a0, $s1, $zero
/* 2394 */ lbu    $t6, 0x44($v0)
/* 2398 */ ori    $t7, $t6, 0x4
/* 239C */ sb     $t7, 0x44($v0)
/* 23A0 */ lw     $t9, 0x54($s1)
/* 23A4 */ sb     $t8, 0x5F($t9)
/* 23A8 */ lw     $t1, 0x54($s1)
/* 23AC */ sb     $t0, 0x60($t1)
/* 23B0 */ lw     $t9, GOT_hitAddExtraObject($gp)
/* 23B4 */ sw     $v1, 0x34($sp)
/* 23B8 */ jalr   $t9
/* 23BC */ nop
/* 23C0 */ lb     $t2, 0x272($s0)
/* 23C4 */ lw     $gp, 0x28($sp)
/* 23C8 */ beql   $t2, $zero, .L24B0
/* 23CC */ lw     $v0, 0x34($sp)
/* 23D0 */ lw     $t9, GOT_mathRnd($gp)
/* 23D4 */ or     $a0, $zero, $zero
/* 23D8 */ addiu  $a1, $zero, 0x2
/* 23DC */ jalr   $t9
/* 23E0 */ nop
/* 23E4 */ lw     $gp, 0x28($sp)
/* 23E8 */ or     $a0, $zero, $zero
/* 23EC */ addiu  $a1, $zero, 0x1
/* 23F0 */ lw     $t9, GOT_mathRnd($gp)
/* 23F4 */ lw     $at, GOT_data($gp)
/* 23F8 */ jalr   $t9
/* 23FC */ sb     $v0, %lo(data_134)($at)
/* 2400 */ beqz   $v0, .L2438
/* 2404 */ lw     $gp, 0x28($sp)
/* 2408 */ lb     $t3, 0x272($s0)
/* 240C */ or     $a0, $s1, $zero
/* 2410 */ beql   $t3, $zero, .L2468
/* 2414 */ lw     $v0, 0x34($sp)
/* 2418 */ lw     $t9, GOT_objSetAnim($gp)
/* 241C */ addiu  $a1, $zero, 0x7
/* 2420 */ addiu  $a2, $zero, 0x0
/* 2424 */ jalr   $t9
/* 2428 */ or     $a3, $zero, $zero
/* 242C */ lw     $gp, 0x28($sp)
/* 2430 */ b      .L2464
/* 2434 */ sb     $zero, 0x33A($s0)
.L2438:
/* 2438 */ lb     $t4, 0x272($s0)
/* 243C */ or     $a0, $s1, $zero
/* 2440 */ beql   $t4, $zero, .L2468
/* 2444 */ lw     $v0, 0x34($sp)
/* 2448 */ lw     $t9, GOT_objSetAnim($gp)
/* 244C */ addiu  $a1, $zero, 0x3
/* 2450 */ addiu  $a2, $zero, 0x0
/* 2454 */ jalr   $t9
/* 2458 */ or     $a3, $zero, $zero
/* 245C */ lw     $gp, 0x28($sp)
/* 2460 */ sb     $zero, 0x33A($s0)
.L2464:
/* 2464 */ lw     $v0, 0x34($sp)
.L2468:
/* 2468 */ addiu  $t5, $zero, 0x1
/* 246C */ sb     $t5, 0x341($s0)
/* 2470 */ lbu    $t6, 0x3B8($v0)
/* 2474 */ lui    $at, 0x4F80
/* 2478 */ mtc1   $t6, $f4
/* 247C */ bgez   $t6, .L2490
/* 2480 */ cvt.s.w $f6, $f4
/* 2484 */ mtc1   $at, $f8
/* 2488 */ nop
/* 248C */ add.s  $f6, $f6, $f8
.L2490:
/* 2490 */ lw     $at, GOT_ro($gp)
/* 2494 */ lwc1   $f10, %lo(ro_5C)($at)
/* 2498 */ lw     $at, GOT_ro($gp)
/* 249C */ div.s  $f16, $f6, $f10
/* 24A0 */ lwc1   $f18, %lo(ro_60)($at)
/* 24A4 */ add.s  $f4, $f16, $f18
/* 24A8 */ swc1   $f4, 0x298($s0)
/* 24AC */ lw     $v0, 0x34($sp)
.L24B0:
/* 24B0 */ lbu    $t7, 0x3B8($v0)
/* 24B4 */ slti   $at, $t7, 0x33
/* 24B8 */ bnel   $at, $zero, .L2558
/* 24BC */ mtc1   $zero, $f18
/* 24C0 */ lbu    $t8, 0x3B0($v0)
/* 24C4 */ lui    $at, 0x425C
/* 24C8 */ andi   $t9, $t8, 0x2
/* 24CC */ bnel   $t9, $zero, .L2558
/* 24D0 */ mtc1   $zero, $f18
/* 24D4 */ mtc1   $at, $f12
/* 24D8 */ lwc1   $f2, 0x2B8($s0)
/* 24DC */ c.lt.s $f12, $f2
/* 24E0 */ nop
/* 24E4 */ bc1fl  .L254C
/* 24E8 */ mtc1   $zero, $f10
/* 24EC */ lb     $t0, 0x33A($s0)
/* 24F0 */ bnel   $t0, $zero, .L254C
/* 24F4 */ mtc1   $zero, $f10
/* 24F8 */ div.s  $f8, $f2, $f12
/* 24FC */ lui    $at, 0x3F80
/* 2500 */ mtc1   $at, $f6
/* 2504 */ lui    $at, 0x4F80
/* 2508 */ sub.s  $f0, $f8, $f6
/* 250C */ swc1   $f0, 0x278($s0)
/* 2510 */ lbu    $t1, 0x3B8($v0)
/* 2514 */ mtc1   $t1, $f10
/* 2518 */ bgez   $t1, .L252C
/* 251C */ cvt.s.w $f16, $f10
/* 2520 */ mtc1   $at, $f18
/* 2524 */ nop
/* 2528 */ add.s  $f16, $f16, $f18
.L252C:
/* 252C */ lui    $at, 0x4248
/* 2530 */ mtc1   $at, $f4
/* 2534 */ nop
/* 2538 */ div.s  $f8, $f16, $f4
/* 253C */ mul.s  $f6, $f0, $f8
/* 2540 */ b      .L2560
/* 2544 */ swc1   $f6, 0x278($s0)
/* 2548 */ mtc1   $zero, $f10
.L254C:
/* 254C */ b      .L2560
/* 2550 */ swc1   $f10, 0x278($s0)
/* 2554 */ mtc1   $zero, $f18
.L2558:
/* 2558 */ nop
/* 255C */ swc1   $f18, 0x278($s0)
.L2560:
/* 2560 */ lw     $t3, GOT_gDLL_objfsa($gp)
/* 2564 */ lw     $t2, GOT_data($gp)
/* 2568 */ lw     $a3, GOT_data($gp)
/* 256C */ lw     $t3, 0x0($t3)
/* 2570 */ addiu  $t2, $t2, %lo(data_C)
/* 2574 */ sw     $t2, 0x10($sp)
/* 2578 */ lw     $t4, 0x0($t3)
/* 257C */ or     $a0, $s1, $zero
/* 2580 */ or     $a1, $s0, $zero
/* 2584 */ lw     $t9, 0x34($t4)  # gDLL_objfsa[12]
/* 2588 */ or     $a2, $zero, $zero
/* 258C */ lbu    $a3, %lo(data_134)($a3)
/* 2590 */ jalr   $t9
/* 2594 */ nop
/* 2598 */ lw     $gp, 0x28($sp)
/* 259C */ or     $a0, $s1, $zero
/* 25A0 */ or     $a1, $s0, $zero
/* 25A4 */ lw     $t6, GOT_gDLL_objfsa($gp)
/* 25A8 */ lw     $t5, GOT_data($gp)
/* 25AC */ lw     $a3, GOT_data($gp)
/* 25B0 */ lw     $t6, 0x0($t6)
/* 25B4 */ addiu  $t5, $t5, %lo(data_C)
/* 25B8 */ sw     $t5, 0x10($sp)
/* 25BC */ lw     $t7, 0x0($t6)
/* 25C0 */ addiu  $a2, $zero, 0x7
/* 25C4 */ lbu    $a3, %lo(data_134)($a3)
/* 25C8 */ lw     $t9, 0x34($t7)  # gDLL_objfsa[12]
/* 25CC */ jalr   $t9
/* 25D0 */ nop
/* 25D4 */ lw     $gp, 0x28($sp)
/* 25D8 */ or     $a0, $s1, $zero
/* 25DC */ or     $a1, $s0, $zero
/* 25E0 */ lw     $t8, GOT_gDLL_objfsa($gp)
/* 25E4 */ lw     $a2, GOT_D_8008C958($gp)
/* 25E8 */ addiu  $a3, $zero, 0x4
/* 25EC */ lw     $t8, 0x0($t8)
/* 25F0 */ lw     $a2, 0x0($a2)
/* 25F4 */ lw     $t0, 0x0($t8)
/* 25F8 */ lw     $t9, 0x30($t0)  # gDLL_objfsa[11]
/* 25FC */ jalr   $t9
/* 2600 */ nop
/* 2604 */ lw     $gp, 0x28($sp)
/* 2608 */ or     $v0, $zero, $zero
/* 260C */ lw     $ra, 0x2C($sp)
/* 2610 */ lw     $s0, 0x20($sp)
/* 2614 */ lw     $s1, 0x24($sp)
/* 2618 */ jr     $ra
/* 261C */ addiu  $sp, $sp, 0x38

# move state 7: animation 15, moves to the enemy in pushes, faster when he is far
glabel SandEels_moveStateCreep
/* 2620 */ lui    $gp, 0x0
/* 2624 */ ori    $gp, $gp, 0x0
/* 2628 */ nop
/* 262C */ addiu  $sp, $sp, -0x20
/* 2630 */ sw     $s0, 0x14($sp)
/* 2634 */ or     $s0, $a1, $zero
/* 2638 */ sw     $ra, 0x1C($sp)
/* 263C */ sw     $gp, 0x18($sp)
/* 2640 */ sw     $a2, 0x28($sp)
/* 2644 */ lw     $v1, 0xB8($a0)
/* 2648 */ lw     $v0, 0x3F4($v1)
/* 264C */ lbu    $t6, 0x44($v0)
/* 2650 */ ori    $t7, $t6, 0xC
/* 2654 */ sb     $t7, 0x44($v0)
/* 2658 */ lb     $a2, 0x272($s0)
/* 265C */ beqz   $a2, .L2694
/* 2660 */ nop
/* 2664 */ beqz   $a2, .L268C
/* 2668 */ addiu  $a1, $zero, 0xF
/* 266C */ lw     $t9, GOT_objSetAnim($gp)
/* 2670 */ addiu  $a2, $zero, 0x0
/* 2674 */ or     $a3, $zero, $zero
/* 2678 */ jalr   $t9
/* 267C */ sw     $a0, 0x20($sp)
/* 2680 */ lw     $gp, 0x18($sp)
/* 2684 */ lw     $a0, 0x20($sp)
/* 2688 */ sb     $zero, 0x33A($s0)
.L268C:
/* 268C */ addiu  $t8, $zero, 0x1
/* 2690 */ sb     $t8, 0x341($s0)
.L2694:
/* 2694 */ lw     $at, GOT_ro($gp)
/* 2698 */ lwc1   $f4, 0x2B8($s0)
/* 269C */ lwc1   $f2, %lo(ro_64)($at)
/* 26A0 */ lw     $at, GOT_ro($gp)
/* 26A4 */ lwc1   $f6, %lo(ro_68)($at)
/* 26A8 */ div.s  $f0, $f4, $f6
/* 26AC */ c.lt.s $f2, $f0
/* 26B0 */ swc1   $f0, 0x298($s0)
/* 26B4 */ bc1f   .L26C4
/* 26B8 */ nop
/* 26BC */ b      .L26E4
/* 26C0 */ swc1   $f2, 0x298($s0)
.L26C4:
/* 26C4 */ lw     $at, GOT_ro($gp)
/* 26C8 */ lwc1   $f8, 0x298($s0)
/* 26CC */ lwc1   $f0, %lo(ro_6C)($at)
/* 26D0 */ c.lt.s $f8, $f0
/* 26D4 */ nop
/* 26D8 */ bc1fl  .L26E8
/* 26DC */ lui    $at, 0x3F00
/* 26E0 */ swc1   $f0, 0x298($s0)
.L26E4:
/* 26E4 */ lui    $at, 0x3F00
.L26E8:
/* 26E8 */ mtc1   $at, $f10
/* 26EC */ lwc1   $f0, 0x98($a0)
/* 26F0 */ lui    $at, 0x3F80
/* 26F4 */ c.lt.s $f0, $f10
/* 26F8 */ nop
/* 26FC */ bc1fl  .L2720
/* 2700 */ mtc1   $at, $f4
/* 2704 */ lui    $at, 0x4080
/* 2708 */ mtc1   $at, $f16
/* 270C */ nop
/* 2710 */ mul.s  $f18, $f0, $f16
/* 2714 */ b      .L2734
/* 2718 */ swc1   $f18, 0x278($s0)
/* 271C */ mtc1   $at, $f4
.L2720:
/* 2720 */ lui    $at, 0x4080
/* 2724 */ mtc1   $at, $f8
/* 2728 */ sub.s  $f6, $f4, $f0
/* 272C */ mul.s  $f10, $f6, $f8
/* 2730 */ swc1   $f10, 0x278($s0)
.L2734:
/* 2734 */ lw     $t9, GOT_gDLL_objfsa($gp)
/* 2738 */ lw     $a2, GOT_D_8008C958($gp)
/* 273C */ or     $a1, $s0, $zero
/* 2740 */ lw     $t9, 0x0($t9)
/* 2744 */ addiu  $a3, $zero, 0x4
/* 2748 */ lw     $a2, 0x0($a2)
/* 274C */ lw     $t0, 0x0($t9)
/* 2750 */ lw     $t9, 0x30($t0)  # gDLL_objfsa[11]
/* 2754 */ jalr   $t9
/* 2758 */ nop
/* 275C */ lw     $gp, 0x18($sp)
/* 2760 */ or     $v0, $zero, $zero
/* 2764 */ lw     $ra, 0x1C($sp)
/* 2768 */ lw     $s0, 0x14($sp)
/* 276C */ addiu  $sp, $sp, 0x20
/* 2770 */ jr     $ra
/* 2774 */ nop

# move state 8: animation 5, only turns to the enemy
glabel SandEels_moveStateWait
/* 2778 */ lui    $gp, 0x0
/* 277C */ ori    $gp, $gp, 0x0
/* 2780 */ nop
/* 2784 */ addiu  $sp, $sp, -0x20
/* 2788 */ sw     $s0, 0x14($sp)
/* 278C */ or     $s0, $a1, $zero
/* 2790 */ sw     $ra, 0x1C($sp)
/* 2794 */ sw     $gp, 0x18($sp)
/* 2798 */ sw     $a2, 0x28($sp)
/* 279C */ lw     $v1, 0xB8($a0)
/* 27A0 */ lw     $at, GOT_ro($gp)
/* 27A4 */ addiu  $a1, $zero, 0x5
/* 27A8 */ lw     $v0, 0x3F4($v1)
/* 27AC */ lbu    $t6, 0x44($v0)
/* 27B0 */ ori    $t7, $t6, 0x4
/* 27B4 */ sb     $t7, 0x44($v0)
/* 27B8 */ lb     $t8, 0x272($s0)
/* 27BC */ lwc1   $f4, %lo(ro_70)($at)
/* 27C0 */ beqz   $t8, .L27E8
/* 27C4 */ swc1   $f4, 0x298($s0)
/* 27C8 */ lw     $t9, GOT_objSetAnim($gp)
/* 27CC */ addiu  $a2, $zero, 0x0
/* 27D0 */ or     $a3, $zero, $zero
/* 27D4 */ jalr   $t9
/* 27D8 */ sw     $a0, 0x20($sp)
/* 27DC */ lw     $gp, 0x18($sp)
/* 27E0 */ lw     $a0, 0x20($sp)
/* 27E4 */ sb     $zero, 0x33A($s0)
.L27E8:
/* 27E8 */ lw     $t0, GOT_gDLL_objfsa($gp)
/* 27EC */ addiu  $t9, $zero, 0x1
/* 27F0 */ sb     $t9, 0x341($s0)
/* 27F4 */ lw     $t0, 0x0($t0)
/* 27F8 */ lw     $a2, GOT_D_8008C958($gp)
/* 27FC */ or     $a1, $s0, $zero
/* 2800 */ lw     $t1, 0x0($t0)
/* 2804 */ addiu  $a3, $zero, 0x4
/* 2808 */ lw     $a2, 0x0($a2)
/* 280C */ lw     $t9, 0x30($t1)  # gDLL_objfsa[11]
/* 2810 */ jalr   $t9
/* 2814 */ nop
/* 2818 */ lw     $gp, 0x18($sp)
/* 281C */ or     $v0, $zero, $zero
/* 2820 */ lw     $ra, 0x1C($sp)
/* 2824 */ lw     $s0, 0x14($sp)
/* 2828 */ addiu  $sp, $sp, 0x20
/* 282C */ jr     $ra
/* 2830 */ nop

# move state 9: animation 10; its event lets a spit object go
glabel SandEels_moveStateSpit
/* 2834 */ lui    $gp, 0x0
/* 2838 */ ori    $gp, $gp, 0x0
/* 283C */ nop
/* 2840 */ addiu  $sp, $sp, -0x38
/* 2844 */ sw     $s0, 0x24($sp)
/* 2848 */ or     $s0, $a1, $zero
/* 284C */ sw     $ra, 0x2C($sp)
/* 2850 */ sw     $gp, 0x28($sp)
/* 2854 */ sw     $a0, 0x38($sp)
/* 2858 */ sw     $a2, 0x40($sp)
/* 285C */ lw     $t6, 0x38($sp)
/* 2860 */ lw     $at, GOT_ro($gp)
/* 2864 */ addiu  $a1, $zero, 0xA
/* 2868 */ lw     $v1, 0xB8($t6)
/* 286C */ addiu  $a2, $zero, 0x0
/* 2870 */ lw     $v0, 0x3F4($v1)
/* 2874 */ lbu    $t7, 0x44($v0)
/* 2878 */ ori    $t8, $t7, 0x4
/* 287C */ sb     $t8, 0x44($v0)
/* 2880 */ lb     $t9, 0x272($s0)
/* 2884 */ lwc1   $f4, %lo(ro_74)($at)
/* 2888 */ beqz   $t9, .L28B0
/* 288C */ swc1   $f4, 0x298($s0)
/* 2890 */ lw     $t9, GOT_objSetAnim($gp)
/* 2894 */ lw     $a0, 0x38($sp)
/* 2898 */ or     $a3, $zero, $zero
/* 289C */ jalr   $t9
/* 28A0 */ sw     $v1, 0x30($sp)
/* 28A4 */ lw     $gp, 0x28($sp)
/* 28A8 */ lw     $v1, 0x30($sp)
/* 28AC */ sb     $zero, 0x33A($s0)
.L28B0:
/* 28B0 */ lw     $t0, 0x308($s0)
/* 28B4 */ addiu  $t1, $zero, 0x1
/* 28B8 */ sb     $t1, 0x341($s0)
/* 28BC */ andi   $t2, $t0, 0x1
/* 28C0 */ beqz   $t2, .L291C
/* 28C4 */ addiu  $at, $zero, -0x2
/* 28C8 */ lw     $v0, 0x3F4($v1)
/* 28CC */ and    $t3, $t0, $at
/* 28D0 */ sw     $t3, 0x308($s0)
/* 28D4 */ lbu    $t4, 0x44($v0)
/* 28D8 */ lw     $t6, GOT_gDLL_amsfx($gp)
/* 28DC */ lw     $a1, GOT_data($gp)
/* 28E0 */ ori    $t5, $t4, 0x2
/* 28E4 */ sb     $t5, 0x44($v0)
/* 28E8 */ lw     $t6, 0x0($t6)
/* 28EC */ sw     $zero, 0x18($sp)
/* 28F0 */ sw     $zero, 0x14($sp)
/* 28F4 */ sw     $zero, 0x10($sp)
/* 28F8 */ lw     $t7, 0x0($t6)
/* 28FC */ lw     $a0, 0x38($sp)
/* 2900 */ addiu  $a2, $zero, 0x7F
/* 2904 */ lw     $t9, 0xC($t7)  # gDLL_amsfx[2]
/* 2908 */ or     $a3, $zero, $zero
/* 290C */ lhu    $a1, %lo(data_18+2)($a1)
/* 2910 */ jalr   $t9
/* 2914 */ nop
/* 2918 */ lw     $gp, 0x28($sp)
.L291C:
/* 291C */ lw     $t8, GOT_gDLL_objfsa($gp)
/* 2920 */ lw     $a2, GOT_D_8008C958($gp)
/* 2924 */ lw     $a0, 0x38($sp)
/* 2928 */ lw     $t8, 0x0($t8)
/* 292C */ or     $a1, $s0, $zero
/* 2930 */ addiu  $a3, $zero, 0x4
/* 2934 */ lw     $t1, 0x0($t8)
/* 2938 */ lw     $a2, 0x0($a2)
/* 293C */ lw     $t9, 0x30($t1)  # gDLL_objfsa[11]
/* 2940 */ jalr   $t9
/* 2944 */ nop
/* 2948 */ lw     $gp, 0x28($sp)
/* 294C */ or     $v0, $zero, $zero
/* 2950 */ lw     $ra, 0x2C($sp)
/* 2954 */ lw     $s0, 0x24($sp)
/* 2958 */ addiu  $sp, $sp, 0x38
/* 295C */ jr     $ra
/* 2960 */ nop

# move state 10: animation 0 with hit and voice sounds
glabel SandEels_moveStateHurt
/* 2964 */ lui    $gp, 0x0
/* 2968 */ ori    $gp, $gp, 0x0
/* 296C */ nop
/* 2970 */ addiu  $sp, $sp, -0x38
/* 2974 */ sw     $s1, 0x2C($sp)
/* 2978 */ sw     $s0, 0x28($sp)
/* 297C */ or     $s0, $a1, $zero
/* 2980 */ or     $s1, $a0, $zero
/* 2984 */ sw     $ra, 0x34($sp)
/* 2988 */ sw     $gp, 0x30($sp)
/* 298C */ sw     $a2, 0x40($sp)
/* 2990 */ lw     $v1, 0xB8($s1)
/* 2994 */ or     $a0, $s1, $zero
/* 2998 */ lw     $v0, 0x3F4($v1)
/* 299C */ lbu    $t6, 0x44($v0)
/* 29A0 */ ori    $t7, $t6, 0x4
/* 29A4 */ sb     $t7, 0x44($v0)
/* 29A8 */ lb     $a2, 0x272($s0)
/* 29AC */ beqz   $a2, .L29D4
/* 29B0 */ nop
/* 29B4 */ lw     $t9, GOT_objSetAnim($gp)
/* 29B8 */ or     $a1, $zero, $zero
/* 29BC */ addiu  $a2, $zero, 0x0
/* 29C0 */ jalr   $t9
/* 29C4 */ or     $a3, $zero, $zero
/* 29C8 */ lw     $gp, 0x30($sp)
/* 29CC */ sb     $zero, 0x33A($s0)
/* 29D0 */ lb     $a2, 0x272($s0)
.L29D4:
/* 29D4 */ beqz   $a2, .L2B30
/* 29D8 */ nop
/* 29DC */ lw     $t9, GOT_objGetPlayer($gp)
/* 29E0 */ jalr   $t9
/* 29E4 */ nop
/* 29E8 */ lw     $a0, 0xC8($v0)
/* 29EC */ lw     $gp, 0x30($sp)
/* 29F0 */ lw     $t8, 0x68($a0)
/* 29F4 */ lw     $t9, 0x0($t8)
/* 29F8 */ lw     $t9, 0x44($t9)
/* 29FC */ jalr   $t9
/* 2A00 */ nop
/* 2A04 */ beqz   $v0, .L2A70
/* 2A08 */ lw     $gp, 0x30($sp)
/* 2A0C */ lw     $t9, GOT_mathRnd($gp)
/* 2A10 */ addiu  $a0, $zero, 0x3
/* 2A14 */ addiu  $a1, $zero, 0x4
/* 2A18 */ jalr   $t9
/* 2A1C */ nop
/* 2A20 */ lw     $gp, 0x30($sp)
/* 2A24 */ sll    $t0, $v0, 2
/* 2A28 */ or     $a0, $s1, $zero
/* 2A2C */ lw     $t1, GOT_data($gp)
/* 2A30 */ lw     $t3, GOT_gDLL_amsfx($gp)
/* 2A34 */ addiu  $a2, $zero, 0x7F
/* 2A38 */ addiu  $t1, $t1, %lo(data_50)
/* 2A3C */ addu   $t2, $t0, $t1
/* 2A40 */ lhu    $a1, 0x2($t2)
/* 2A44 */ lw     $t3, 0x0($t3)
/* 2A48 */ sw     $zero, 0x18($sp)
/* 2A4C */ sw     $zero, 0x14($sp)
/* 2A50 */ sw     $zero, 0x10($sp)
/* 2A54 */ lw     $t4, 0x0($t3)
/* 2A58 */ or     $a3, $zero, $zero
/* 2A5C */ lw     $t9, 0xC($t4)  # gDLL_amsfx[2]
/* 2A60 */ jalr   $t9
/* 2A64 */ nop
/* 2A68 */ b      .L2AD0
/* 2A6C */ lw     $gp, 0x30($sp)
.L2A70:
/* 2A70 */ lw     $t9, GOT_mathRnd($gp)
/* 2A74 */ or     $a0, $zero, $zero
/* 2A78 */ addiu  $a1, $zero, 0x2
/* 2A7C */ jalr   $t9
/* 2A80 */ nop
/* 2A84 */ lw     $gp, 0x30($sp)
/* 2A88 */ sll    $t5, $v0, 2
/* 2A8C */ or     $a0, $s1, $zero
/* 2A90 */ lw     $t6, GOT_data($gp)
/* 2A94 */ lw     $t8, GOT_gDLL_amsfx($gp)
/* 2A98 */ addiu  $a2, $zero, 0x7F
/* 2A9C */ addiu  $t6, $t6, %lo(data_50)
/* 2AA0 */ addu   $t7, $t5, $t6
/* 2AA4 */ lhu    $a1, 0x2($t7)
/* 2AA8 */ lw     $t8, 0x0($t8)
/* 2AAC */ sw     $zero, 0x18($sp)
/* 2AB0 */ sw     $zero, 0x14($sp)
/* 2AB4 */ sw     $zero, 0x10($sp)
/* 2AB8 */ lw     $t0, 0x0($t8)
/* 2ABC */ or     $a3, $zero, $zero
/* 2AC0 */ lw     $t9, 0xC($t0)  # gDLL_amsfx[2]
/* 2AC4 */ jalr   $t9
/* 2AC8 */ nop
/* 2ACC */ lw     $gp, 0x30($sp)
.L2AD0:
/* 2AD0 */ lw     $t9, GOT_mathRnd($gp)
/* 2AD4 */ or     $a0, $zero, $zero
/* 2AD8 */ addiu  $a1, $zero, 0x1
/* 2ADC */ jalr   $t9
/* 2AE0 */ nop
/* 2AE4 */ lw     $gp, 0x30($sp)
/* 2AE8 */ sll    $t1, $v0, 2
/* 2AEC */ or     $a0, $s1, $zero
/* 2AF0 */ lw     $t2, GOT_data($gp)
/* 2AF4 */ lw     $t4, GOT_gDLL_amsfx($gp)
/* 2AF8 */ addiu  $a2, $zero, 0x7F
/* 2AFC */ addiu  $t2, $t2, %lo(data_0)
/* 2B00 */ addu   $t3, $t1, $t2
/* 2B04 */ lhu    $a1, 0x2($t3)
/* 2B08 */ lw     $t4, 0x0($t4)
/* 2B0C */ sw     $zero, 0x18($sp)
/* 2B10 */ sw     $zero, 0x14($sp)
/* 2B14 */ sw     $zero, 0x10($sp)
/* 2B18 */ lw     $t5, 0x0($t4)
/* 2B1C */ or     $a3, $zero, $zero
/* 2B20 */ lw     $t9, 0xC($t5)  # gDLL_amsfx[2]
/* 2B24 */ jalr   $t9
/* 2B28 */ nop
/* 2B2C */ lw     $gp, 0x30($sp)
.L2B30:
/* 2B30 */ lw     $at, GOT_ro($gp)
/* 2B34 */ addiu  $t6, $zero, 0x3
/* 2B38 */ sb     $t6, 0x341($s0)
/* 2B3C */ mtc1   $zero, $f6
/* 2B40 */ lwc1   $f4, %lo(ro_78)($at)
/* 2B44 */ or     $v0, $zero, $zero
/* 2B48 */ swc1   $f6, 0x278($s0)
/* 2B4C */ swc1   $f4, 0x298($s0)
/* 2B50 */ lw     $ra, 0x34($sp)
/* 2B54 */ lw     $s0, 0x28($sp)
/* 2B58 */ lw     $s1, 0x2C($sp)
/* 2B5C */ jr     $ra
/* 2B60 */ addiu  $sp, $sp, 0x38

# move state 11: animation 2, goes under the ground at the start of the chase
glabel SandEels_moveStateDive
/* 2B64 */ lui    $gp, 0x0
/* 2B68 */ ori    $gp, $gp, 0x0
/* 2B6C */ nop
/* 2B70 */ addiu  $sp, $sp, -0x30
/* 2B74 */ sw     $s0, 0x1C($sp)
/* 2B78 */ or     $s0, $a1, $zero
/* 2B7C */ sw     $ra, 0x24($sp)
/* 2B80 */ sw     $gp, 0x20($sp)
/* 2B84 */ sw     $a2, 0x38($sp)
/* 2B88 */ lb     $t6, 0x272($s0)
/* 2B8C */ lw     $t0, 0xB8($a0)
/* 2B90 */ beql   $t6, $zero, .L2C00
/* 2B94 */ lb     $t3, 0x33A($s0)
/* 2B98 */ lbu    $t7, 0xAF($a0)
/* 2B9C */ addiu  $a1, $zero, 0x2
/* 2BA0 */ addiu  $a2, $zero, 0x0
/* 2BA4 */ ori    $t8, $t7, 0x8
/* 2BA8 */ sb     $t8, 0xAF($a0)
/* 2BAC */ lb     $t9, 0x272($s0)
/* 2BB0 */ beqz   $t9, .L2BDC
/* 2BB4 */ nop
/* 2BB8 */ lw     $t9, GOT_objSetAnim($gp)
/* 2BBC */ or     $a3, $zero, $zero
/* 2BC0 */ sw     $a0, 0x30($sp)
/* 2BC4 */ jalr   $t9
/* 2BC8 */ sw     $t0, 0x28($sp)
/* 2BCC */ lw     $gp, 0x20($sp)
/* 2BD0 */ lw     $a0, 0x30($sp)
/* 2BD4 */ lw     $t0, 0x28($sp)
/* 2BD8 */ sb     $zero, 0x33A($s0)
.L2BDC:
/* 2BDC */ lw     $at, GOT_ro($gp)
/* 2BE0 */ addiu  $t1, $zero, 0x2
/* 2BE4 */ sh     $t1, 0x3B6($t0)
/* 2BE8 */ addiu  $t2, $zero, 0x1
/* 2BEC */ sb     $t2, 0x341($s0)
/* 2BF0 */ lwc1   $f4, %lo(ro_7C)($at)
/* 2BF4 */ b      .L2C10
/* 2BF8 */ swc1   $f4, 0x298($s0)
/* 2BFC */ lb     $t3, 0x33A($s0)
.L2C00:
/* 2C00 */ addiu  $t4, $zero, 0x3
/* 2C04 */ beql   $t3, $zero, .L2C14
/* 2C08 */ lw     $v0, 0x3F4($t0)
/* 2C0C */ sh     $t4, 0x3B6($t0)
.L2C10:
/* 2C10 */ lw     $v0, 0x3F4($t0)
.L2C14:
/* 2C14 */ addiu  $at, $zero, -0x201
/* 2C18 */ lbu    $t5, 0x44($v0)
/* 2C1C */ ori    $t6, $t5, 0x4
/* 2C20 */ sb     $t6, 0x44($v0)
/* 2C24 */ lw     $v1, 0x308($s0)
/* 2C28 */ andi   $t7, $v1, 0x200
/* 2C2C */ beqz   $t7, .L2C44
/* 2C30 */ and    $t8, $v1, $at
/* 2C34 */ sw     $t8, 0x308($s0)
/* 2C38 */ lbu    $t9, 0x44($v0)
/* 2C3C */ ori    $t1, $t9, 0x10
/* 2C40 */ sb     $t1, 0x44($v0)
.L2C44:
/* 2C44 */ lbu    $t2, 0x44($v0)
/* 2C48 */ lw     $t5, GOT_gDLL_objfsa($gp)
/* 2C4C */ lw     $t4, GOT_data($gp)
/* 2C50 */ ori    $t3, $t2, 0xC
/* 2C54 */ sb     $t3, 0x44($v0)
/* 2C58 */ lwc1   $f6, 0x98($a0)
/* 2C5C */ addiu  $t4, $t4, %lo(data_1C)
/* 2C60 */ or     $a1, $s0, $zero
/* 2C64 */ swc1   $f6, 0x278($s0)
/* 2C68 */ lw     $t5, 0x0($t5)
/* 2C6C */ sw     $t4, 0x10($sp)
/* 2C70 */ addiu  $a2, $zero, 0x7
/* 2C74 */ lw     $t6, 0x0($t5)
/* 2C78 */ or     $a3, $zero, $zero
/* 2C7C */ lw     $t9, 0x34($t6)  # gDLL_objfsa[12]
/* 2C80 */ jalr   $t9
/* 2C84 */ nop
/* 2C88 */ lw     $gp, 0x20($sp)
/* 2C8C */ or     $v0, $zero, $zero
/* 2C90 */ lw     $ra, 0x24($sp)
/* 2C94 */ lw     $s0, 0x1C($sp)
/* 2C98 */ addiu  $sp, $sp, 0x30
/* 2C9C */ jr     $ra
/* 2CA0 */ nop

# move state 12: goes down after certain hits, sliding backwards if it can move
glabel SandEels_moveStateRecoil
/* 2CA4 */ lui    $gp, 0x0
/* 2CA8 */ ori    $gp, $gp, 0x0
/* 2CAC */ nop
/* 2CB0 */ addiu  $sp, $sp, -0x38
/* 2CB4 */ sw     $s1, 0x24($sp)
/* 2CB8 */ sw     $s0, 0x20($sp)
/* 2CBC */ or     $s0, $a1, $zero
/* 2CC0 */ or     $s1, $a0, $zero
/* 2CC4 */ sw     $ra, 0x2C($sp)
/* 2CC8 */ sw     $gp, 0x28($sp)
/* 2CCC */ sw     $a2, 0x40($sp)
/* 2CD0 */ lw     $t6, 0xB8($s1)
/* 2CD4 */ addiu  $t7, $zero, 0xA
/* 2CD8 */ addiu  $t9, $zero, 0x1
/* 2CDC */ sw     $t6, 0x34($sp)
/* 2CE0 */ lw     $t8, 0x54($s1)
/* 2CE4 */ or     $a0, $s1, $zero
/* 2CE8 */ sb     $t7, 0x5F($t8)
/* 2CEC */ lw     $t0, 0x54($s1)
/* 2CF0 */ sb     $t9, 0x60($t0)
/* 2CF4 */ lw     $t9, GOT_hitAddExtraObject($gp)
/* 2CF8 */ jalr   $t9
/* 2CFC */ nop
/* 2D00 */ lw     $t1, 0x34($sp)
/* 2D04 */ lw     $gp, 0x28($sp)
/* 2D08 */ lbu    $t2, 0x3B8($t1)
/* 2D0C */ slti   $at, $t2, 0x33
/* 2D10 */ bnel   $at, $zero, .L2D4C
/* 2D14 */ lb     $t4, 0x272($s0)
/* 2D18 */ lb     $t3, 0x272($s0)
/* 2D1C */ or     $a0, $s1, $zero
/* 2D20 */ beqz   $t3, .L2D74
/* 2D24 */ nop
/* 2D28 */ lw     $t9, GOT_objSetAnim($gp)
/* 2D2C */ addiu  $a1, $zero, 0x4
/* 2D30 */ addiu  $a2, $zero, 0x0
/* 2D34 */ jalr   $t9
/* 2D38 */ or     $a3, $zero, $zero
/* 2D3C */ lw     $gp, 0x28($sp)
/* 2D40 */ b      .L2D74
/* 2D44 */ sb     $zero, 0x33A($s0)
/* 2D48 */ lb     $t4, 0x272($s0)
.L2D4C:
/* 2D4C */ or     $a0, $s1, $zero
/* 2D50 */ beqz   $t4, .L2D74
/* 2D54 */ nop
/* 2D58 */ lw     $t9, GOT_objSetAnim($gp)
/* 2D5C */ addiu  $a1, $zero, 0xE
/* 2D60 */ addiu  $a2, $zero, 0x0
/* 2D64 */ jalr   $t9
/* 2D68 */ or     $a3, $zero, $zero
/* 2D6C */ lw     $gp, 0x28($sp)
/* 2D70 */ sb     $zero, 0x33A($s0)
.L2D74:
/* 2D74 */ lw     $at, GOT_ro($gp)
/* 2D78 */ addiu  $t5, $zero, 0x3
/* 2D7C */ sb     $t5, 0x341($s0)
/* 2D80 */ lwc1   $f4, %lo(ro_80)($at)
/* 2D84 */ mtc1   $zero, $f6
/* 2D88 */ mtc1   $zero, $f8
/* 2D8C */ swc1   $f4, 0x298($s0)
/* 2D90 */ lw     $t6, 0x34($sp)
/* 2D94 */ lui    $at, 0xBF80
/* 2D98 */ lw     $v0, 0x3F4($t6)
/* 2D9C */ lbu    $t7, 0x44($v0)
/* 2DA0 */ ori    $t8, $t7, 0xC
/* 2DA4 */ sb     $t8, 0x44($v0)
/* 2DA8 */ swc1   $f6, 0x278($s0)
/* 2DAC */ swc1   $f8, 0x27C($s0)
/* 2DB0 */ lw     $t9, 0x34($sp)
/* 2DB4 */ lbu    $t0, 0x3B0($t9)
/* 2DB8 */ andi   $t1, $t0, 0x2
/* 2DBC */ bnez   $t1, .L2DD8
/* 2DC0 */ nop
/* 2DC4 */ lwc1   $f10, 0x98($s1)
/* 2DC8 */ mtc1   $at, $f16
/* 2DCC */ nop
/* 2DD0 */ add.s  $f18, $f10, $f16
/* 2DD4 */ swc1   $f18, 0x278($s0)
.L2DD8:
/* 2DD8 */ lw     $t9, GOT_mathRnd($gp)
/* 2DDC */ or     $a0, $zero, $zero
/* 2DE0 */ addiu  $a1, $zero, 0x1
/* 2DE4 */ jalr   $t9
/* 2DE8 */ nop
/* 2DEC */ lw     $gp, 0x28($sp)
/* 2DF0 */ or     $a0, $s1, $zero
/* 2DF4 */ or     $a1, $s0, $zero
/* 2DF8 */ lw     $t3, GOT_gDLL_objfsa($gp)
/* 2DFC */ lw     $t2, GOT_data($gp)
/* 2E00 */ or     $a2, $zero, $zero
/* 2E04 */ lw     $t3, 0x0($t3)
/* 2E08 */ addiu  $t2, $t2, %lo(data_0)
/* 2E0C */ sw     $t2, 0x10($sp)
/* 2E10 */ lw     $t4, 0x0($t3)
/* 2E14 */ or     $a3, $v0, $zero
/* 2E18 */ lw     $t9, 0x34($t4)  # gDLL_objfsa[12]
/* 2E1C */ jalr   $t9
/* 2E20 */ nop
/* 2E24 */ lw     $gp, 0x28($sp)
/* 2E28 */ or     $a0, $s1, $zero
/* 2E2C */ or     $a1, $s0, $zero
/* 2E30 */ lw     $t6, GOT_gDLL_objfsa($gp)
/* 2E34 */ lw     $t5, GOT_data($gp)
/* 2E38 */ addiu  $a2, $zero, 0x7
/* 2E3C */ lw     $t6, 0x0($t6)
/* 2E40 */ addiu  $t5, $t5, %lo(data_1C)
/* 2E44 */ sw     $t5, 0x10($sp)
/* 2E48 */ lw     $t7, 0x0($t6)
/* 2E4C */ or     $a3, $zero, $zero
/* 2E50 */ lw     $t9, 0x34($t7)  # gDLL_objfsa[12]
/* 2E54 */ jalr   $t9
/* 2E58 */ nop
/* 2E5C */ lw     $gp, 0x28($sp)
/* 2E60 */ or     $v0, $zero, $zero
/* 2E64 */ lw     $ra, 0x2C($sp)
/* 2E68 */ lw     $s0, 0x20($sp)
/* 2E6C */ lw     $s1, 0x24($sp)
/* 2E70 */ jr     $ra
/* 2E74 */ addiu  $sp, $sp, 0x38

# move state 13: animation 1, sounds, drops the item
glabel SandEels_moveStateDie
/* 2E78 */ lui    $gp, 0x0
/* 2E7C */ ori    $gp, $gp, 0x0
/* 2E80 */ nop
/* 2E84 */ addiu  $sp, $sp, -0x40
/* 2E88 */ sw     $s1, 0x2C($sp)
/* 2E8C */ sw     $s0, 0x28($sp)
/* 2E90 */ mtc1   $zero, $f0
/* 2E94 */ or     $s0, $a1, $zero
/* 2E98 */ or     $s1, $a0, $zero
/* 2E9C */ sw     $ra, 0x34($sp)
/* 2EA0 */ sw     $gp, 0x30($sp)
/* 2EA4 */ sw     $a2, 0x48($sp)
/* 2EA8 */ lw     $t6, 0xB8($s1)
/* 2EAC */ lw     $at, GOT_ro($gp)
/* 2EB0 */ addiu  $t7, $zero, 0x3
/* 2EB4 */ sw     $t6, 0x3C($sp)
/* 2EB8 */ lb     $t8, 0x272($s0)
/* 2EBC */ sb     $t7, 0x341($s0)
/* 2EC0 */ lwc1   $f4, %lo(ro_84)($at)
/* 2EC4 */ swc1   $f0, 0x278($s0)
/* 2EC8 */ swc1   $f0, 0x27C($s0)
/* 2ECC */ beqz   $t8, .L2EF4
/* 2ED0 */ swc1   $f4, 0x298($s0)
/* 2ED4 */ lw     $t9, GOT_objSetAnim($gp)
/* 2ED8 */ mfc1   $a2, $f0
/* 2EDC */ or     $a0, $s1, $zero
/* 2EE0 */ addiu  $a1, $zero, 0x1
/* 2EE4 */ jalr   $t9
/* 2EE8 */ or     $a3, $zero, $zero
/* 2EEC */ lw     $gp, 0x30($sp)
/* 2EF0 */ sb     $zero, 0x33A($s0)
.L2EF4:
/* 2EF4 */ lbu    $v1, 0x34A($s0)
/* 2EF8 */ andi   $t9, $v1, 0x1
/* 2EFC */ bnel   $t9, $zero, .L2FEC
/* 2F00 */ andi   $t2, $v1, 0x2
/* 2F04 */ lw     $t9, GOT_mathRnd($gp)
/* 2F08 */ or     $a0, $zero, $zero
/* 2F0C */ addiu  $a1, $zero, 0x2
/* 2F10 */ jalr   $t9
/* 2F14 */ nop
/* 2F18 */ lw     $gp, 0x30($sp)
/* 2F1C */ sll    $t0, $v0, 2
/* 2F20 */ or     $a0, $s1, $zero
/* 2F24 */ lw     $t1, GOT_data($gp)
/* 2F28 */ lw     $t3, GOT_gDLL_amsfx($gp)
/* 2F2C */ addiu  $a2, $zero, 0x7F
/* 2F30 */ addiu  $t1, $t1, %lo(data_50)
/* 2F34 */ addu   $t2, $t0, $t1
/* 2F38 */ lhu    $a1, 0x2($t2)
/* 2F3C */ lw     $t3, 0x0($t3)
/* 2F40 */ sw     $zero, 0x18($sp)
/* 2F44 */ sw     $zero, 0x14($sp)
/* 2F48 */ sw     $zero, 0x10($sp)
/* 2F4C */ lw     $t4, 0x0($t3)
/* 2F50 */ or     $a3, $zero, $zero
/* 2F54 */ lw     $t9, 0xC($t4)  # gDLL_amsfx[2]
/* 2F58 */ jalr   $t9
/* 2F5C */ nop
/* 2F60 */ lw     $gp, 0x30($sp)
/* 2F64 */ sw     $zero, 0x10($sp)
/* 2F68 */ sw     $zero, 0x14($sp)
/* 2F6C */ lw     $t5, GOT_gDLL_amsfx($gp)
/* 2F70 */ sw     $zero, 0x18($sp)
/* 2F74 */ or     $a0, $s1, $zero
/* 2F78 */ lw     $t5, 0x0($t5)
/* 2F7C */ addiu  $a1, $zero, 0xB21
/* 2F80 */ addiu  $a2, $zero, 0x7F
/* 2F84 */ lw     $t6, 0x0($t5)
/* 2F88 */ or     $a3, $zero, $zero
/* 2F8C */ lw     $t9, 0xC($t6)  # gDLL_amsfx[2]
/* 2F90 */ jalr   $t9
/* 2F94 */ nop
/* 2F98 */ lw     $gp, 0x30($sp)
/* 2F9C */ sw     $zero, 0x10($sp)
/* 2FA0 */ sw     $zero, 0x14($sp)
/* 2FA4 */ lw     $t7, GOT_gDLL_amsfx($gp)
/* 2FA8 */ sw     $zero, 0x18($sp)
/* 2FAC */ lw     $a1, GOT_data($gp)
/* 2FB0 */ lw     $t7, 0x0($t7)
/* 2FB4 */ or     $a0, $s1, $zero
/* 2FB8 */ addiu  $a2, $zero, 0x7F
/* 2FBC */ lw     $t8, 0x0($t7)
/* 2FC0 */ or     $a3, $zero, $zero
/* 2FC4 */ lhu    $a1, %lo(data_8+2)($a1)
/* 2FC8 */ lw     $t9, 0xC($t8)  # gDLL_amsfx[2]
/* 2FCC */ jalr   $t9
/* 2FD0 */ nop
/* 2FD4 */ lbu    $t0, 0x34A($s0)
/* 2FD8 */ lw     $gp, 0x30($sp)
/* 2FDC */ ori    $t1, $t0, 0x1
/* 2FE0 */ sb     $t1, 0x34A($s0)
/* 2FE4 */ andi   $v1, $t1, 0xFF
/* 2FE8 */ andi   $t2, $v1, 0x2
.L2FEC:
/* 2FEC */ bnel   $t2, $zero, .L3088
/* 2FF0 */ or     $v0, $zero, $zero
/* 2FF4 */ lw     $at, GOT_ro($gp)
/* 2FF8 */ lwc1   $f8, 0x98($s1)
/* 2FFC */ lwc1   $f6, %lo(ro_88)($at)
/* 3000 */ c.lt.s $f6, $f8
/* 3004 */ nop
/* 3008 */ bc1fl  .L3088
/* 300C */ or     $v0, $zero, $zero
/* 3010 */ lw     $t3, GOT_gDLL_amsfx($gp)
/* 3014 */ sw     $zero, 0x10($sp)
/* 3018 */ sw     $zero, 0x14($sp)
/* 301C */ lw     $t3, 0x0($t3)
/* 3020 */ sw     $zero, 0x18($sp)
/* 3024 */ or     $a0, $s1, $zero
/* 3028 */ lw     $t4, 0x0($t3)
/* 302C */ addiu  $a1, $zero, 0xB1F
/* 3030 */ addiu  $a2, $zero, 0x7F
/* 3034 */ lw     $t9, 0xC($t4)  # gDLL_amsfx[2]
/* 3038 */ or     $a3, $zero, $zero
/* 303C */ jalr   $t9
/* 3040 */ nop
/* 3044 */ lw     $gp, 0x30($sp)
/* 3048 */ lbu    $t5, 0x34A($s0)
/* 304C */ or     $a0, $s1, $zero
/* 3050 */ lw     $t8, GOT_gDLL_baddiecontrol($gp)
/* 3054 */ ori    $t6, $t5, 0x2
/* 3058 */ sb     $t6, 0x34A($s0)
/* 305C */ lw     $t8, 0x0($t8)
/* 3060 */ lw     $t7, 0x3C($sp)
/* 3064 */ addiu  $a2, $zero, -0x1
/* 3068 */ lw     $t0, 0x0($t8)
/* 306C */ or     $a3, $zero, $zero
/* 3070 */ lh     $a1, 0x3E0($t7)
/* 3074 */ lw     $t9, 0x4C($t0)  # gDLL_baddiecontrol[18]
/* 3078 */ jalr   $t9
/* 307C */ nop
/* 3080 */ lw     $gp, 0x30($sp)
/* 3084 */ or     $v0, $zero, $zero
.L3088:
/* 3088 */ lw     $ra, 0x34($sp)
/* 308C */ lw     $s0, 0x28($sp)
/* 3090 */ lw     $s1, 0x2C($sp)
/* 3094 */ jr     $ra
/* 3098 */ addiu  $sp, $sp, 0x40

# state 0: comes out, fast or slow by its speed setting; then creeps or fights by distance
glabel SandEels_stateRise
/* 309C */ lui    $gp, 0x0
/* 30A0 */ ori    $gp, $gp, 0x0
/* 30A4 */ nop
/* 30A8 */ addiu  $sp, $sp, -0x28
/* 30AC */ sw     $s0, 0x14($sp)
/* 30B0 */ or     $s0, $a1, $zero
/* 30B4 */ sw     $ra, 0x1C($sp)
/* 30B8 */ sw     $gp, 0x18($sp)
/* 30BC */ sw     $a0, 0x28($sp)
/* 30C0 */ sw     $a2, 0x30($sp)
/* 30C4 */ lw     $t7, 0x2C8($s0)
/* 30C8 */ lw     $t6, 0x28($sp)
/* 30CC */ beqz   $t7, .L32CC
/* 30D0 */ lw     $v1, 0xB8($t6)
/* 30D4 */ lb     $t8, 0x273($s0)
/* 30D8 */ beql   $t8, $zero, .L31F0
/* 30DC */ lb     $t0, 0x33A($s0)
/* 30E0 */ mtc1   $zero, $f0
/* 30E4 */ nop
/* 30E8 */ swc1   $f0, 0x27C($s0)
/* 30EC */ swc1   $f0, 0x278($s0)
/* 30F0 */ lbu    $t9, 0x3B8($v1)
/* 30F4 */ slti   $at, $t9, 0x33
/* 30F8 */ bnez   $at, .L31BC
/* 30FC */ nop
/* 3100 */ lhu    $t0, 0x3E2($v1)
/* 3104 */ lwc1   $f4, 0x2B8($s0)
/* 3108 */ lui    $at, 0x4F80
/* 310C */ mtc1   $t0, $f6
/* 3110 */ bgez   $t0, .L3124
/* 3114 */ cvt.s.w $f8, $f6
/* 3118 */ mtc1   $at, $f10
/* 311C */ nop
/* 3120 */ add.s  $f8, $f8, $f10
.L3124:
/* 3124 */ lui    $at, 0x3F00
/* 3128 */ mtc1   $at, $f16
/* 312C */ nop
/* 3130 */ mul.s  $f18, $f8, $f16
/* 3134 */ c.lt.s $f4, $f18
/* 3138 */ nop
/* 313C */ bc1t   .L3154
/* 3140 */ nop
/* 3144 */ lbu    $t1, 0x3B0($v1)
/* 3148 */ andi   $t2, $t1, 0x2
/* 314C */ beqz   $t2, .L3188
/* 3150 */ nop
.L3154:
/* 3154 */ lw     $t3, GOT_gDLL_objfsa($gp)
/* 3158 */ sw     $v1, 0x24($sp)
/* 315C */ lw     $a0, 0x28($sp)
/* 3160 */ lw     $t3, 0x0($t3)
/* 3164 */ or     $a1, $s0, $zero
/* 3168 */ or     $a2, $zero, $zero
/* 316C */ lw     $t4, 0x0($t3)
/* 3170 */ lw     $t9, 0x14($t4)  # gDLL_objfsa[4]
/* 3174 */ jalr   $t9
/* 3178 */ nop
/* 317C */ lw     $gp, 0x18($sp)
/* 3180 */ b      .L31EC
/* 3184 */ lw     $v1, 0x24($sp)
.L3188:
/* 3188 */ lw     $t5, GOT_gDLL_objfsa($gp)
/* 318C */ sw     $v1, 0x24($sp)
/* 3190 */ lw     $a0, 0x28($sp)
/* 3194 */ lw     $t5, 0x0($t5)
/* 3198 */ or     $a1, $s0, $zero
/* 319C */ addiu  $a2, $zero, 0x1
/* 31A0 */ lw     $t6, 0x0($t5)
/* 31A4 */ lw     $t9, 0x14($t6)  # gDLL_objfsa[4]
/* 31A8 */ jalr   $t9
/* 31AC */ nop
/* 31B0 */ lw     $gp, 0x18($sp)
/* 31B4 */ b      .L31EC
/* 31B8 */ lw     $v1, 0x24($sp)
.L31BC:
/* 31BC */ lw     $t7, GOT_gDLL_objfsa($gp)
/* 31C0 */ sw     $v1, 0x24($sp)
/* 31C4 */ lw     $a0, 0x28($sp)
/* 31C8 */ lw     $t7, 0x0($t7)
/* 31CC */ or     $a1, $s0, $zero
/* 31D0 */ addiu  $a2, $zero, 0x1
/* 31D4 */ lw     $t8, 0x0($t7)
/* 31D8 */ lw     $t9, 0x14($t8)  # gDLL_objfsa[4]
/* 31DC */ jalr   $t9
/* 31E0 */ nop
/* 31E4 */ lw     $gp, 0x18($sp)
/* 31E8 */ lw     $v1, 0x24($sp)
.L31EC:
/* 31EC */ lb     $t0, 0x33A($s0)
.L31F0:
/* 31F0 */ beql   $t0, $zero, .L32D0
/* 31F4 */ or     $v0, $zero, $zero
/* 31F8 */ lw     $t1, GOT_gDLL_objfsa($gp)
/* 31FC */ sw     $v1, 0x24($sp)
/* 3200 */ lw     $a2, GOT_D_8008C958($gp)
/* 3204 */ lw     $t1, 0x0($t1)
/* 3208 */ lw     $a0, 0x28($sp)
/* 320C */ or     $a1, $s0, $zero
/* 3210 */ lw     $t2, 0x0($t1)
/* 3214 */ addiu  $a3, $zero, 0x4
/* 3218 */ lw     $a2, 0x0($a2)
/* 321C */ lw     $t9, 0x30($t2)  # gDLL_objfsa[11]
/* 3220 */ jalr   $t9
/* 3224 */ nop
/* 3228 */ lw     $gp, 0x18($sp)
/* 322C */ lw     $a0, 0x28($sp)
/* 3230 */ or     $a1, $s0, $zero
/* 3234 */ lw     $t3, GOT_gDLL_baddiecontrol($gp)
/* 3238 */ lui    $a2, 0x4296
/* 323C */ lw     $t3, 0x0($t3)
/* 3240 */ lw     $t4, 0x0($t3)
/* 3244 */ lw     $t9, 0x18($t4)  # gDLL_baddiecontrol[5]
/* 3248 */ jalr   $t9
/* 324C */ nop
/* 3250 */ andi   $t5, $v0, 0x1
/* 3254 */ lw     $gp, 0x18($sp)
/* 3258 */ bnez   $t5, .L3268
/* 325C */ lw     $v1, 0x24($sp)
/* 3260 */ b      .L32D0
/* 3264 */ addiu  $v0, $zero, 0x5
.L3268:
/* 3268 */ lhu    $t6, 0x3E2($v1)
/* 326C */ lwc1   $f6, 0x2B8($s0)
/* 3270 */ lui    $at, 0x4F80
/* 3274 */ mtc1   $t6, $f10
/* 3278 */ bgez   $t6, .L328C
/* 327C */ cvt.s.w $f8, $f10
/* 3280 */ mtc1   $at, $f16
/* 3284 */ nop
/* 3288 */ add.s  $f8, $f8, $f16
.L328C:
/* 328C */ lui    $at, 0x3F00
/* 3290 */ mtc1   $at, $f4
/* 3294 */ nop
/* 3298 */ mul.s  $f18, $f8, $f4
/* 329C */ c.lt.s $f6, $f18
/* 32A0 */ nop
/* 32A4 */ bc1t   .L32BC
/* 32A8 */ nop
/* 32AC */ lbu    $t7, 0x3B0($v1)
/* 32B0 */ andi   $t8, $t7, 0x2
/* 32B4 */ beqz   $t8, .L32C4
/* 32B8 */ nop
.L32BC:
/* 32BC */ b      .L32D0
/* 32C0 */ addiu  $v0, $zero, 0x8
.L32C4:
/* 32C4 */ b      .L32D0
/* 32C8 */ addiu  $v0, $zero, 0x7
.L32CC:
/* 32CC */ or     $v0, $zero, $zero
.L32D0:
/* 32D0 */ lw     $ra, 0x1C($sp)
/* 32D4 */ lw     $s0, 0x14($sp)
/* 32D8 */ addiu  $sp, $sp, 0x28
/* 32DC */ jr     $ra
/* 32E0 */ nop

# state 1: waits out the hit; no life left: state 2, else fight state 7
glabel SandEels_stateHurt
/* 32E4 */ lui    $gp, 0x0
/* 32E8 */ ori    $gp, $gp, 0x0
/* 32EC */ nop
/* 32F0 */ addiu  $sp, $sp, -0x20
/* 32F4 */ sw     $ra, 0x1C($sp)
/* 32F8 */ sw     $gp, 0x18($sp)
/* 32FC */ sw     $a2, 0x28($sp)
/* 3300 */ lb     $t6, 0x348($a1)
/* 3304 */ lw     $v0, 0xB8($a0)
/* 3308 */ bgtzl  $t6, .L331C
/* 330C */ lb     $t7, 0x33A($a1)
/* 3310 */ b      .L3398
/* 3314 */ addiu  $v0, $zero, 0x3
/* 3318 */ lb     $t7, 0x33A($a1)
.L331C:
/* 331C */ beql   $t7, $zero, .L3398
/* 3320 */ or     $v0, $zero, $zero
/* 3324 */ lh     $t8, 0x26C($a1)
/* 3328 */ addiu  $at, $zero, 0xC
/* 332C */ bne    $t8, $at, .L338C
/* 3330 */ nop
/* 3334 */ lbu    $t9, 0x3B8($v0)
/* 3338 */ slti   $at, $t9, 0x33
/* 333C */ bnez   $at, .L3368
/* 3340 */ nop
/* 3344 */ lw     $t0, GOT_gDLL_objfsa($gp)
/* 3348 */ or     $a2, $zero, $zero
/* 334C */ lw     $t0, 0x0($t0)
/* 3350 */ lw     $t1, 0x0($t0)
/* 3354 */ lw     $t9, 0x14($t1)  # gDLL_objfsa[4]
/* 3358 */ jalr   $t9
/* 335C */ nop
/* 3360 */ b      .L3394
/* 3364 */ lw     $gp, 0x18($sp)
.L3368:
/* 3368 */ lw     $t2, GOT_gDLL_objfsa($gp)
/* 336C */ addiu  $a2, $zero, 0x1
/* 3370 */ lw     $t2, 0x0($t2)
/* 3374 */ lw     $t3, 0x0($t2)
/* 3378 */ lw     $t9, 0x14($t3)  # gDLL_objfsa[4]
/* 337C */ jalr   $t9
/* 3380 */ nop
/* 3384 */ b      .L3394
/* 3388 */ lw     $gp, 0x18($sp)
.L338C:
/* 338C */ b      .L3398
/* 3390 */ addiu  $v0, $zero, 0x8
.L3394:
/* 3394 */ or     $v0, $zero, $zero
.L3398:
/* 3398 */ lw     $ra, 0x1C($sp)
/* 339C */ addiu  $sp, $sp, 0x20
/* 33A0 */ jr     $ra
/* 33A4 */ nop

# state 2: runs move state 13, tells all others, then state 3
glabel SandEels_stateDie
/* 33A8 */ lui    $gp, 0x0
/* 33AC */ ori    $gp, $gp, 0x0
/* 33B0 */ nop
/* 33B4 */ addiu  $sp, $sp, -0x28
/* 33B8 */ sw     $s0, 0x1C($sp)
/* 33BC */ or     $s0, $a0, $zero
/* 33C0 */ sw     $ra, 0x24($sp)
/* 33C4 */ sw     $gp, 0x20($sp)
/* 33C8 */ sw     $a2, 0x30($sp)
/* 33CC */ lb     $t6, 0x273($a1)
/* 33D0 */ beql   $t6, $zero, .L3438
/* 33D4 */ lb     $t2, 0x33A($a1)
/* 33D8 */ lw     $t7, GOT_gDLL_objfsa($gp)
/* 33DC */ sw     $a1, 0x2C($sp)
/* 33E0 */ or     $a0, $s0, $zero
/* 33E4 */ lw     $t7, 0x0($t7)
/* 33E8 */ addiu  $a2, $zero, 0xD
/* 33EC */ lw     $t8, 0x0($t7)
/* 33F0 */ lw     $t9, 0x14($t8)  # gDLL_objfsa[4]
/* 33F4 */ jalr   $t9
/* 33F8 */ nop
/* 33FC */ lw     $a1, 0x2C($sp)
/* 3400 */ lw     $gp, 0x20($sp)
/* 3404 */ or     $a0, $s0, $zero
/* 3408 */ sw     $zero, 0x2C8($a1)
/* 340C */ sb     $zero, 0x25B($a1)
/* 3410 */ sb     $zero, 0x33D($a1)
/* 3414 */ lw     $t9, GOT_objHitsOff($gp)
/* 3418 */ jalr   $t9
/* 341C */ nop
/* 3420 */ lbu    $t0, 0xAF($s0)
/* 3424 */ lw     $gp, 0x20($sp)
/* 3428 */ ori    $t1, $t0, 0x8
/* 342C */ b      .L3488
/* 3430 */ sb     $t1, 0xAF($s0)
/* 3434 */ lb     $t2, 0x33A($a1)
.L3438:
/* 3438 */ addiu  $a1, $zero, 0x3
/* 343C */ or     $a0, $zero, $zero
/* 3440 */ beql   $t2, $zero, .L348C
/* 3444 */ or     $v0, $zero, $zero
/* 3448 */ lw     $t9, GOT_objSendMessageToAll($gp)
/* 344C */ or     $a2, $s0, $zero
/* 3450 */ lui    $a3, 0xE
/* 3454 */ jalr   $t9
/* 3458 */ sw     $s0, 0x10($sp)
/* 345C */ lw     $t3, 0x4C($s0)
/* 3460 */ lw     $gp, 0x20($sp)
/* 3464 */ bnez   $t3, .L3480
/* 3468 */ nop
/* 346C */ lw     $t9, GOT_objFreeObject($gp)
/* 3470 */ or     $a0, $s0, $zero
/* 3474 */ jalr   $t9
/* 3478 */ nop
/* 347C */ lw     $gp, 0x20($sp)
.L3480:
/* 3480 */ b      .L348C
/* 3484 */ addiu  $v0, $zero, 0x4
.L3488:
/* 3488 */ or     $v0, $zero, $zero
.L348C:
/* 348C */ lw     $ra, 0x24($sp)
/* 3490 */ lw     $s0, 0x1C($sp)
/* 3494 */ addiu  $sp, $sp, 0x28
/* 3498 */ jr     $ra
/* 349C */ nop

# state 3: sets its game bits
glabel SandEels_stateDead
/* 34A0 */ lui    $gp, 0x0
/* 34A4 */ ori    $gp, $gp, 0x0
/* 34A8 */ nop
/* 34AC */ addiu  $sp, $sp, -0x28
/* 34B0 */ sw     $a2, 0x30($sp)
/* 34B4 */ or     $a2, $a0, $zero
/* 34B8 */ sw     $ra, 0x1C($sp)
/* 34BC */ sw     $gp, 0x18($sp)
/* 34C0 */ sw     $a0, 0x28($sp)
/* 34C4 */ lb     $t6, 0x273($a1)
/* 34C8 */ beql   $t6, $zero, .L3514
/* 34CC */ or     $v0, $zero, $zero
/* 34D0 */ lw     $v0, 0xB8($a2)
/* 34D4 */ or     $a1, $zero, $zero
/* 34D8 */ sb     $zero, 0x3B4($v0)
/* 34DC */ lw     $t9, GOT_bitTableSet($gp)
/* 34E0 */ lh     $a0, 0x39E($v0)
/* 34E4 */ sw     $v0, 0x24($sp)
/* 34E8 */ jalr   $t9
/* 34EC */ nop
/* 34F0 */ lw     $gp, 0x18($sp)
/* 34F4 */ lw     $v0, 0x24($sp)
/* 34F8 */ addiu  $a1, $zero, 0x1
/* 34FC */ lw     $t9, GOT_bitTableSet($gp)
/* 3500 */ lh     $a0, 0x39C($v0)
/* 3504 */ jalr   $t9
/* 3508 */ nop
/* 350C */ lw     $gp, 0x18($sp)
/* 3510 */ or     $v0, $zero, $zero
.L3514:
/* 3514 */ lw     $ra, 0x1C($sp)
/* 3518 */ addiu  $sp, $sp, 0x28
/* 351C */ jr     $ra
/* 3520 */ nop

# state 4: starts move state 2, back under the ground
glabel SandEels_stateWithdraw
/* 3524 */ lui    $gp, 0x0
/* 3528 */ ori    $gp, $gp, 0x0
/* 352C */ nop
/* 3530 */ addiu  $sp, $sp, -0x20
/* 3534 */ sw     $ra, 0x1C($sp)
/* 3538 */ sw     $gp, 0x18($sp)
/* 353C */ sw     $a2, 0x28($sp)
/* 3540 */ lb     $t6, 0x273($a1)
/* 3544 */ beql   $t6, $zero, .L3570
/* 3548 */ or     $v0, $zero, $zero
/* 354C */ lw     $t7, GOT_gDLL_objfsa($gp)
/* 3550 */ addiu  $a2, $zero, 0x2
/* 3554 */ lw     $t7, 0x0($t7)
/* 3558 */ lw     $t8, 0x0($t7)
/* 355C */ lw     $t9, 0x14($t8)  # gDLL_objfsa[4]
/* 3560 */ jalr   $t9
/* 3564 */ nop
/* 3568 */ lw     $gp, 0x18($sp)
/* 356C */ or     $v0, $zero, $zero
.L3570:
/* 3570 */ lw     $ra, 0x1C($sp)
/* 3574 */ addiu  $sp, $sp, 0x20
/* 3578 */ jr     $ra
/* 357C */ nop

# state 5: move state 3, then comes out again and fights
glabel SandEels_stateDuck
/* 3580 */ lui    $gp, 0x0
/* 3584 */ ori    $gp, $gp, 0x0
/* 3588 */ nop
/* 358C */ addiu  $sp, $sp, -0x20
/* 3590 */ sw     $ra, 0x1C($sp)
/* 3594 */ sw     $gp, 0x18($sp)
/* 3598 */ sw     $a0, 0x20($sp)
/* 359C */ sw     $a2, 0x28($sp)
/* 35A0 */ lb     $t6, 0x273($a1)
/* 35A4 */ beql   $t6, $zero, .L35DC
/* 35A8 */ lb     $t0, 0x33A($a1)
/* 35AC */ lw     $t7, GOT_gDLL_objfsa($gp)
/* 35B0 */ sw     $a1, 0x24($sp)
/* 35B4 */ lw     $a0, 0x20($sp)
/* 35B8 */ lw     $t7, 0x0($t7)
/* 35BC */ addiu  $a2, $zero, 0x3
/* 35C0 */ lw     $t8, 0x0($t7)
/* 35C4 */ lw     $t9, 0x14($t8)  # gDLL_objfsa[4]
/* 35C8 */ jalr   $t9
/* 35CC */ nop
/* 35D0 */ lw     $gp, 0x18($sp)
/* 35D4 */ lw     $a1, 0x24($sp)
/* 35D8 */ lb     $t0, 0x33A($a1)
.L35DC:
/* 35DC */ beql   $t0, $zero, .L3628
/* 35E0 */ or     $v0, $zero, $zero
/* 35E4 */ lh     $t1, 0x26C($a1)
/* 35E8 */ addiu  $at, $zero, 0x3
/* 35EC */ bne    $t1, $at, .L361C
/* 35F0 */ nop
/* 35F4 */ lw     $t2, GOT_gDLL_objfsa($gp)
/* 35F8 */ lw     $a0, 0x20($sp)
/* 35FC */ or     $a2, $zero, $zero
/* 3600 */ lw     $t2, 0x0($t2)
/* 3604 */ lw     $t3, 0x0($t2)
/* 3608 */ lw     $t9, 0x14($t3)  # gDLL_objfsa[4]
/* 360C */ jalr   $t9
/* 3610 */ nop
/* 3614 */ b      .L3624
/* 3618 */ lw     $gp, 0x18($sp)
.L361C:
/* 361C */ b      .L3628
/* 3620 */ addiu  $v0, $zero, 0x8
.L3624:
/* 3624 */ or     $v0, $zero, $zero
.L3628:
/* 3628 */ lw     $ra, 0x1C($sp)
/* 362C */ addiu  $sp, $sp, 0x20
/* 3630 */ jr     $ra
/* 3634 */ nop

# state 6: dives and follows the enemy by a voxel path under the ground, comes out within 110
glabel SandEels_stateBurrowToEnemy
/* 3638 */ lui    $gp, 0x0
/* 363C */ ori    $gp, $gp, 0x0
/* 3640 */ nop
/* 3644 */ addiu  $sp, $sp, -0x48
/* 3648 */ sw     $s1, 0x2C($sp)
/* 364C */ sw     $s0, 0x28($sp)
/* 3650 */ or     $s0, $a1, $zero
/* 3654 */ or     $s1, $a0, $zero
/* 3658 */ sw     $ra, 0x34($sp)
/* 365C */ sw     $gp, 0x30($sp)
/* 3660 */ sw     $a2, 0x50($sp)
/* 3664 */ lw     $t6, 0xB8($s1)
/* 3668 */ sw     $t6, 0x44($sp)
/* 366C */ lb     $t7, 0x33A($s0)
/* 3670 */ beql   $t7, $zero, .L36B4
/* 3674 */ lb     $t1, 0x273($s0)
/* 3678 */ lw     $t8, GOT_gDLL_baddiecontrol($gp)
/* 367C */ or     $a0, $s1, $zero
/* 3680 */ or     $a1, $s0, $zero
/* 3684 */ lw     $t8, 0x0($t8)
/* 3688 */ lui    $a2, 0x4296
/* 368C */ lw     $t9, 0x0($t8)
/* 3690 */ lw     $t9, 0x18($t9)  # gDLL_baddiecontrol[5]
/* 3694 */ jalr   $t9
/* 3698 */ nop
/* 369C */ andi   $t0, $v0, 0x1
/* 36A0 */ bnez   $t0, .L36B0
/* 36A4 */ lw     $gp, 0x30($sp)
/* 36A8 */ b      .L3958
/* 36AC */ addiu  $v0, $zero, 0x5
.L36B0:
/* 36B0 */ lb     $t1, 0x273($s0)
.L36B4:
/* 36B4 */ lw     $t4, 0x44($sp)
/* 36B8 */ beql   $t1, $zero, .L36F0
/* 36BC */ lh     $v0, 0x3B6($t4)
/* 36C0 */ lw     $t2, GOT_gDLL_objfsa($gp)
/* 36C4 */ or     $a0, $s1, $zero
/* 36C8 */ or     $a1, $s0, $zero
/* 36CC */ lw     $t2, 0x0($t2)
/* 36D0 */ addiu  $a2, $zero, 0xB
/* 36D4 */ lw     $t3, 0x0($t2)
/* 36D8 */ lw     $t9, 0x14($t3)  # gDLL_objfsa[4]
/* 36DC */ jalr   $t9
/* 36E0 */ nop
/* 36E4 */ b      .L37D8
/* 36E8 */ lw     $gp, 0x30($sp)
/* 36EC */ lh     $v0, 0x3B6($t4)
.L36F0:
/* 36F0 */ addiu  $at, $zero, 0x3
/* 36F4 */ bnel   $v0, $at, .L372C
/* 36F8 */ addiu  $at, $zero, 0x4
/* 36FC */ lw     $t5, GOT_gDLL_objfsa($gp)
/* 3700 */ or     $a0, $s1, $zero
/* 3704 */ or     $a1, $s0, $zero
/* 3708 */ lw     $t5, 0x0($t5)
/* 370C */ addiu  $a2, $zero, 0x4
/* 3710 */ lw     $t6, 0x0($t5)
/* 3714 */ lw     $t9, 0x14($t6)  # gDLL_objfsa[4]
/* 3718 */ jalr   $t9
/* 371C */ nop
/* 3720 */ b      .L37D8
/* 3724 */ lw     $gp, 0x30($sp)
/* 3728 */ addiu  $at, $zero, 0x4
.L372C:
/* 372C */ bne    $v0, $at, .L37C4
/* 3730 */ lui    $at, 0x42DC
/* 3734 */ mtc1   $at, $f6
/* 3738 */ lwc1   $f4, 0x2B8($s0)
/* 373C */ c.lt.s $f4, $f6
/* 3740 */ nop
/* 3744 */ bc1fl  .L37DC
/* 3748 */ mtc1   $zero, $f0
/* 374C */ lb     $t7, 0x33A($s0)
/* 3750 */ lw     $t8, 0x44($sp)
/* 3754 */ beql   $t7, $zero, .L37DC
/* 3758 */ mtc1   $zero, $f0
/* 375C */ lbu    $t0, 0x3B8($t8)
/* 3760 */ slti   $at, $t0, 0x33
/* 3764 */ bnez   $at, .L3798
/* 3768 */ nop
/* 376C */ lw     $t1, GOT_gDLL_objfsa($gp)
/* 3770 */ or     $a0, $s1, $zero
/* 3774 */ or     $a1, $s0, $zero
/* 3778 */ lw     $t1, 0x0($t1)
/* 377C */ or     $a2, $zero, $zero
/* 3780 */ lw     $t2, 0x0($t1)
/* 3784 */ lw     $t9, 0x14($t2)  # gDLL_objfsa[4]
/* 3788 */ jalr   $t9
/* 378C */ nop
/* 3790 */ b      .L37D8
/* 3794 */ lw     $gp, 0x30($sp)
.L3798:
/* 3798 */ lw     $t3, GOT_gDLL_objfsa($gp)
/* 379C */ or     $a0, $s1, $zero
/* 37A0 */ or     $a1, $s0, $zero
/* 37A4 */ lw     $t3, 0x0($t3)
/* 37A8 */ addiu  $a2, $zero, 0x1
/* 37AC */ lw     $t4, 0x0($t3)
/* 37B0 */ lw     $t9, 0x14($t4)  # gDLL_objfsa[4]
/* 37B4 */ jalr   $t9
/* 37B8 */ nop
/* 37BC */ b      .L37D8
/* 37C0 */ lw     $gp, 0x30($sp)
.L37C4:
/* 37C4 */ addiu  $at, $zero, 0x1
/* 37C8 */ bnel   $v0, $at, .L37DC
/* 37CC */ mtc1   $zero, $f0
/* 37D0 */ b      .L3958
/* 37D4 */ addiu  $v0, $zero, 0x8
.L37D8:
/* 37D8 */ mtc1   $zero, $f0
.L37DC:
/* 37DC */ addiu  $a0, $s1, 0xC
/* 37E0 */ addiu  $a2, $zero, 0xC
/* 37E4 */ swc1   $f0, 0x288($s0)
/* 37E8 */ swc1   $f0, 0x284($s0)
/* 37EC */ lw     $a1, 0x44($sp)
/* 37F0 */ lw     $t9, GOT_bcopy($gp)
/* 37F4 */ addiu  $a1, $a1, 0x34C
/* 37F8 */ jalr   $t9
/* 37FC */ sw     $a1, 0x3C($sp)
/* 3800 */ lw     $gp, 0x30($sp)
/* 3804 */ lw     $a0, 0x2C8($s0)
/* 3808 */ lw     $a1, 0x44($sp)
/* 380C */ lw     $t9, GOT_bcopy($gp)
/* 3810 */ addiu  $a2, $zero, 0xC
/* 3814 */ addiu  $a0, $a0, 0xC
/* 3818 */ jalr   $t9
/* 381C */ addiu  $a1, $a1, 0x358
/* 3820 */ lw     $gp, 0x30($sp)
/* 3824 */ lw     $a1, 0x44($sp)
/* 3828 */ lw     $a0, 0x3C($sp)
/* 382C */ lw     $t9, GOT_voxPathUpdate($gp)
/* 3830 */ addiu  $a1, $a1, 0x374
/* 3834 */ jalr   $t9
/* 3838 */ nop
/* 383C */ lw     $v1, 0x3C($sp)
/* 3840 */ lw     $gp, 0x30($sp)
/* 3844 */ lui    $at, 0x4170
/* 3848 */ lbu    $t5, 0x25($v1)
/* 384C */ bnel   $t5, $zero, .L38A0
/* 3850 */ mtc1   $at, $f10
/* 3854 */ lw     $t6, GOT_gDLL_objfsa($gp)
/* 3858 */ mtc1   $zero, $f0
/* 385C */ lui    $at, 0x4270
/* 3860 */ mtc1   $at, $f8
/* 3864 */ lw     $a2, 0x18($v1)
/* 3868 */ lw     $a3, 0x20($v1)
/* 386C */ lw     $t6, 0x0($t6)
/* 3870 */ swc1   $f0, 0x14($sp)
/* 3874 */ swc1   $f0, 0x10($sp)
/* 3878 */ swc1   $f8, 0x18($sp)
/* 387C */ lw     $t7, 0x0($t6)
/* 3880 */ or     $a0, $s1, $zero
/* 3884 */ or     $a1, $s0, $zero
/* 3888 */ lw     $t9, 0x1C($t7)  # gDLL_objfsa[6]
/* 388C */ jalr   $t9
/* 3890 */ nop
/* 3894 */ b      .L38E8
/* 3898 */ lw     $gp, 0x30($sp)
/* 389C */ mtc1   $at, $f10
.L38A0:
/* 38A0 */ lui    $at, 0x41F0
/* 38A4 */ mtc1   $at, $f16
/* 38A8 */ lw     $t8, GOT_gDLL_objfsa($gp)
/* 38AC */ lui    $at, 0x4270
/* 38B0 */ mtc1   $at, $f18
/* 38B4 */ lw     $a2, 0x18($v1)
/* 38B8 */ lw     $a3, 0x20($v1)
/* 38BC */ lw     $t8, 0x0($t8)
/* 38C0 */ swc1   $f10, 0x10($sp)
/* 38C4 */ swc1   $f16, 0x14($sp)
/* 38C8 */ swc1   $f18, 0x18($sp)
/* 38CC */ lw     $t0, 0x0($t8)
/* 38D0 */ or     $a0, $s1, $zero
/* 38D4 */ or     $a1, $s0, $zero
/* 38D8 */ lw     $t9, 0x1C($t0)  # gDLL_objfsa[6]
/* 38DC */ jalr   $t9
/* 38E0 */ nop
/* 38E4 */ lw     $gp, 0x30($sp)
.L38E8:
/* 38E8 */ lh     $t1, 0x322($s0)
/* 38EC */ lw     $t2, 0x44($sp)
/* 38F0 */ slti   $at, $t1, 0x79
/* 38F4 */ bnel   $at, $zero, .L3958
/* 38F8 */ or     $v0, $zero, $zero
/* 38FC */ lhu    $t3, 0x3E2($t2)
/* 3900 */ or     $a0, $s1, $zero
/* 3904 */ or     $a1, $s0, $zero
/* 3908 */ mtc1   $t3, $f4
/* 390C */ lui    $at, 0x4F80
/* 3910 */ bgez   $t3, .L3924
/* 3914 */ cvt.s.w $f4, $f4
/* 3918 */ mtc1   $at, $f6
/* 391C */ nop
/* 3920 */ add.s  $f4, $f4, $f6
.L3924:
/* 3924 */ lw     $t4, GOT_gDLL_baddiecontrol($gp)
/* 3928 */ mfc1   $a2, $f4
/* 392C */ addiu  $a3, $zero, 0x1
/* 3930 */ lw     $t4, 0x0($t4)
/* 3934 */ lw     $t5, 0x0($t4)
/* 3938 */ lw     $t9, 0x44($t5)  # gDLL_baddiecontrol[16]
/* 393C */ jalr   $t9
/* 3940 */ nop
/* 3944 */ beqz   $v0, .L3954
/* 3948 */ lw     $gp, 0x30($sp)
/* 394C */ b      .L3958
/* 3950 */ addiu  $v0, $zero, 0x5
.L3954:
/* 3954 */ or     $v0, $zero, $zero
.L3958:
/* 3958 */ lw     $ra, 0x34($sp)
/* 395C */ lw     $s0, 0x28($sp)
/* 3960 */ lw     $s1, 0x2C($sp)
/* 3964 */ jr     $ra
/* 3968 */ addiu  $sp, $sp, 0x48

# state 7: near: two attacks in turn; far: creeps, if it cannot move, a fixed row of 7 attacks, waits and spits
glabel SandEels_stateFight
/* 396C */ lui    $gp, 0x0
/* 3970 */ ori    $gp, $gp, 0x0
/* 3974 */ nop
/* 3978 */ addiu  $sp, $sp, -0x28
/* 397C */ sw     $ra, 0x1C($sp)
/* 3980 */ sw     $gp, 0x18($sp)
/* 3984 */ sw     $a2, 0x30($sp)
/* 3988 */ lb     $t6, 0x273($a1)
/* 398C */ lw     $t0, 0xB8($a0)
/* 3990 */ beql   $t6, $zero, .L3AF0
/* 3994 */ lb     $t6, 0x33A($a1)
/* 3998 */ lwc1   $f4, 0x2B8($a1)
/* 399C */ trunc.w.s $f6, $f4
/* 39A0 */ mfc1   $t8, $f6
/* 39A4 */ nop
/* 39A8 */ slti   $at, $t8, 0x38
/* 39AC */ bnel   $at, $zero, .L3A98
/* 39B0 */ lh     $t1, 0x26C($a1)
/* 39B4 */ lbu    $v0, 0x3B0($t0)
/* 39B8 */ andi   $t9, $v0, 0x2
/* 39BC */ bnez   $t9, .L39E8
/* 39C0 */ andi   $t3, $v0, 0x10
/* 39C4 */ lw     $t1, GOT_gDLL_objfsa($gp)
/* 39C8 */ addiu  $a2, $zero, 0x7
/* 39CC */ lw     $t1, 0x0($t1)
/* 39D0 */ lw     $t2, 0x0($t1)
/* 39D4 */ lw     $t9, 0x14($t2)  # gDLL_objfsa[4]
/* 39D8 */ jalr   $t9
/* 39DC */ nop
/* 39E0 */ b      .L3D74
/* 39E4 */ lw     $gp, 0x18($sp)
.L39E8:
/* 39E8 */ beqz   $t3, .L3A38
/* 39EC */ lw     $v1, 0x3F4($t0)
/* 39F0 */ lh     $v0, 0x4($v1)
/* 39F4 */ lw     $t5, GOT_data($gp)
/* 39F8 */ lw     $t8, GOT_gDLL_objfsa($gp)
/* 39FC */ sll    $t4, $v0, 1
/* 3A00 */ addiu  $t5, $t5, %lo(data_40)
/* 3A04 */ addu   $t6, $t4, $t5
/* 3A08 */ lh     $a2, 0x0($t6)
/* 3A0C */ addiu  $t7, $v0, 0x1
/* 3A10 */ sh     $t7, 0x4($v1)
/* 3A14 */ lw     $t8, 0x0($t8)
/* 3A18 */ sw     $v1, 0x20($sp)
/* 3A1C */ lw     $t1, 0x0($t8)
/* 3A20 */ lw     $t9, 0x14($t1)  # gDLL_objfsa[4]
/* 3A24 */ jalr   $t9
/* 3A28 */ nop
/* 3A2C */ lw     $gp, 0x18($sp)
/* 3A30 */ b      .L3A7C
/* 3A34 */ lw     $v1, 0x20($sp)
.L3A38:
/* 3A38 */ lh     $v0, 0x4($v1)
/* 3A3C */ lw     $t3, GOT_data($gp)
/* 3A40 */ lw     $t6, GOT_gDLL_objfsa($gp)
/* 3A44 */ sll    $t2, $v0, 1
/* 3A48 */ addiu  $t3, $t3, %lo(data_30)
/* 3A4C */ addu   $t4, $t2, $t3
/* 3A50 */ lh     $a2, 0x0($t4)
/* 3A54 */ addiu  $t5, $v0, 0x1
/* 3A58 */ sh     $t5, 0x4($v1)
/* 3A5C */ lw     $t6, 0x0($t6)
/* 3A60 */ sw     $v1, 0x20($sp)
/* 3A64 */ lw     $t7, 0x0($t6)
/* 3A68 */ lw     $t9, 0x14($t7)  # gDLL_objfsa[4]
/* 3A6C */ jalr   $t9
/* 3A70 */ nop
/* 3A74 */ lw     $gp, 0x18($sp)
/* 3A78 */ lw     $v1, 0x20($sp)
.L3A7C:
/* 3A7C */ lh     $t8, 0x4($v1)
/* 3A80 */ slti   $at, $t8, 0x7
/* 3A84 */ bnel   $at, $zero, .L3D78
/* 3A88 */ or     $v0, $zero, $zero
/* 3A8C */ b      .L3D74
/* 3A90 */ sh     $zero, 0x4($v1)
/* 3A94 */ lh     $t1, 0x26C($a1)
.L3A98:
/* 3A98 */ addiu  $at, $zero, 0x6
/* 3A9C */ bne    $t1, $at, .L3AC8
/* 3AA0 */ nop
/* 3AA4 */ lw     $t2, GOT_gDLL_objfsa($gp)
/* 3AA8 */ addiu  $a2, $zero, 0x5
/* 3AAC */ lw     $t2, 0x0($t2)
/* 3AB0 */ lw     $t3, 0x0($t2)
/* 3AB4 */ lw     $t9, 0x14($t3)  # gDLL_objfsa[4]
/* 3AB8 */ jalr   $t9
/* 3ABC */ nop
/* 3AC0 */ b      .L3D74
/* 3AC4 */ lw     $gp, 0x18($sp)
.L3AC8:
/* 3AC8 */ lw     $t4, GOT_gDLL_objfsa($gp)
/* 3ACC */ addiu  $a2, $zero, 0x6
/* 3AD0 */ lw     $t4, 0x0($t4)
/* 3AD4 */ lw     $t5, 0x0($t4)
/* 3AD8 */ lw     $t9, 0x14($t5)  # gDLL_objfsa[4]
/* 3ADC */ jalr   $t9
/* 3AE0 */ nop
/* 3AE4 */ b      .L3D74
/* 3AE8 */ lw     $gp, 0x18($sp)
/* 3AEC */ lb     $t6, 0x33A($a1)
.L3AF0:
/* 3AF0 */ beql   $t6, $zero, .L3D00
/* 3AF4 */ lh     $v0, 0x26C($a1)
/* 3AF8 */ lw     $t7, GOT_gDLL_baddiecontrol($gp)
/* 3AFC */ sw     $a0, 0x28($sp)
/* 3B00 */ sw     $a1, 0x2C($sp)
/* 3B04 */ lw     $t7, 0x0($t7)
/* 3B08 */ sw     $t0, 0x24($sp)
/* 3B0C */ lui    $a2, 0x4296
/* 3B10 */ lw     $t8, 0x0($t7)
/* 3B14 */ lw     $t9, 0x18($t8)  # gDLL_baddiecontrol[5]
/* 3B18 */ jalr   $t9
/* 3B1C */ nop
/* 3B20 */ andi   $t1, $v0, 0x1
/* 3B24 */ lw     $gp, 0x18($sp)
/* 3B28 */ lw     $a0, 0x28($sp)
/* 3B2C */ lw     $a1, 0x2C($sp)
/* 3B30 */ bnez   $t1, .L3B40
/* 3B34 */ lw     $t0, 0x24($sp)
/* 3B38 */ b      .L3D78
/* 3B3C */ addiu  $v0, $zero, 0x5
.L3B40:
/* 3B40 */ lhu    $t2, 0x3E2($t0)
/* 3B44 */ lui    $at, 0x4F80
/* 3B48 */ mtc1   $t2, $f8
/* 3B4C */ bgez   $t2, .L3B60
/* 3B50 */ cvt.s.w $f8, $f8
/* 3B54 */ mtc1   $at, $f10
/* 3B58 */ nop
/* 3B5C */ add.s  $f8, $f8, $f10
.L3B60:
/* 3B60 */ lw     $t3, GOT_gDLL_baddiecontrol($gp)
/* 3B64 */ sw     $a0, 0x28($sp)
/* 3B68 */ sw     $a1, 0x2C($sp)
/* 3B6C */ lw     $t3, 0x0($t3)
/* 3B70 */ sw     $t0, 0x24($sp)
/* 3B74 */ mfc1   $a2, $f8
/* 3B78 */ lw     $t4, 0x0($t3)
/* 3B7C */ addiu  $a3, $zero, 0x1
/* 3B80 */ lw     $t9, 0x44($t4)  # gDLL_baddiecontrol[16]
/* 3B84 */ jalr   $t9
/* 3B88 */ nop
/* 3B8C */ lw     $gp, 0x18($sp)
/* 3B90 */ lw     $a0, 0x28($sp)
/* 3B94 */ lw     $a1, 0x2C($sp)
/* 3B98 */ beqz   $v0, .L3BA8
/* 3B9C */ lw     $t0, 0x24($sp)
/* 3BA0 */ b      .L3D78
/* 3BA4 */ addiu  $v0, $zero, 0x5
.L3BA8:
/* 3BA8 */ lwc1   $f16, 0x2B8($a1)
/* 3BAC */ trunc.w.s $f18, $f16
/* 3BB0 */ mfc1   $t6, $f18
/* 3BB4 */ nop
/* 3BB8 */ slti   $at, $t6, 0x38
/* 3BBC */ bnel   $at, $zero, .L3CA8
/* 3BC0 */ lh     $t8, 0x26C($a1)
/* 3BC4 */ lbu    $v0, 0x3B0($t0)
/* 3BC8 */ andi   $t7, $v0, 0x2
/* 3BCC */ bnez   $t7, .L3BF8
/* 3BD0 */ andi   $t2, $v0, 0x10
/* 3BD4 */ lw     $t8, GOT_gDLL_objfsa($gp)
/* 3BD8 */ addiu  $a2, $zero, 0x7
/* 3BDC */ lw     $t8, 0x0($t8)
/* 3BE0 */ lw     $t1, 0x0($t8)
/* 3BE4 */ lw     $t9, 0x14($t1)  # gDLL_objfsa[4]
/* 3BE8 */ jalr   $t9
/* 3BEC */ nop
/* 3BF0 */ b      .L3D74
/* 3BF4 */ lw     $gp, 0x18($sp)
.L3BF8:
/* 3BF8 */ beqz   $t2, .L3C48
/* 3BFC */ lw     $v1, 0x3F4($t0)
/* 3C00 */ lh     $v0, 0x4($v1)
/* 3C04 */ lw     $t4, GOT_data($gp)
/* 3C08 */ lw     $t7, GOT_gDLL_objfsa($gp)
/* 3C0C */ sll    $t3, $v0, 1
/* 3C10 */ addiu  $t4, $t4, %lo(data_40)
/* 3C14 */ addu   $t5, $t3, $t4
/* 3C18 */ lh     $a2, 0x0($t5)
/* 3C1C */ addiu  $t6, $v0, 0x1
/* 3C20 */ sh     $t6, 0x4($v1)
/* 3C24 */ lw     $t7, 0x0($t7)
/* 3C28 */ sw     $v1, 0x20($sp)
/* 3C2C */ lw     $t8, 0x0($t7)
/* 3C30 */ lw     $t9, 0x14($t8)  # gDLL_objfsa[4]
/* 3C34 */ jalr   $t9
/* 3C38 */ nop
/* 3C3C */ lw     $gp, 0x18($sp)
/* 3C40 */ b      .L3C8C
/* 3C44 */ lw     $v1, 0x20($sp)
.L3C48:
/* 3C48 */ lh     $v0, 0x4($v1)
/* 3C4C */ lw     $t2, GOT_data($gp)
/* 3C50 */ lw     $t5, GOT_gDLL_objfsa($gp)
/* 3C54 */ sll    $t1, $v0, 1
/* 3C58 */ addiu  $t2, $t2, %lo(data_30)
/* 3C5C */ addu   $t3, $t1, $t2
/* 3C60 */ lh     $a2, 0x0($t3)
/* 3C64 */ addiu  $t4, $v0, 0x1
/* 3C68 */ sh     $t4, 0x4($v1)
/* 3C6C */ lw     $t5, 0x0($t5)
/* 3C70 */ sw     $v1, 0x20($sp)
/* 3C74 */ lw     $t6, 0x0($t5)
/* 3C78 */ lw     $t9, 0x14($t6)  # gDLL_objfsa[4]
/* 3C7C */ jalr   $t9
/* 3C80 */ nop
/* 3C84 */ lw     $gp, 0x18($sp)
/* 3C88 */ lw     $v1, 0x20($sp)
.L3C8C:
/* 3C8C */ lh     $t7, 0x4($v1)
/* 3C90 */ slti   $at, $t7, 0x7
/* 3C94 */ bnel   $at, $zero, .L3D78
/* 3C98 */ or     $v0, $zero, $zero
/* 3C9C */ b      .L3D74
/* 3CA0 */ sh     $zero, 0x4($v1)
/* 3CA4 */ lh     $t8, 0x26C($a1)
.L3CA8:
/* 3CA8 */ addiu  $at, $zero, 0x6
/* 3CAC */ bne    $t8, $at, .L3CD8
/* 3CB0 */ nop
/* 3CB4 */ lw     $t1, GOT_gDLL_objfsa($gp)
/* 3CB8 */ addiu  $a2, $zero, 0x5
/* 3CBC */ lw     $t1, 0x0($t1)
/* 3CC0 */ lw     $t2, 0x0($t1)
/* 3CC4 */ lw     $t9, 0x14($t2)  # gDLL_objfsa[4]
/* 3CC8 */ jalr   $t9
/* 3CCC */ nop
/* 3CD0 */ b      .L3D74
/* 3CD4 */ lw     $gp, 0x18($sp)
.L3CD8:
/* 3CD8 */ lw     $t3, GOT_gDLL_objfsa($gp)
/* 3CDC */ addiu  $a2, $zero, 0x6
/* 3CE0 */ lw     $t3, 0x0($t3)
/* 3CE4 */ lw     $t4, 0x0($t3)
/* 3CE8 */ lw     $t9, 0x14($t4)  # gDLL_objfsa[4]
/* 3CEC */ jalr   $t9
/* 3CF0 */ nop
/* 3CF4 */ b      .L3D74
/* 3CF8 */ lw     $gp, 0x18($sp)
/* 3CFC */ lh     $v0, 0x26C($a1)
.L3D00:
/* 3D00 */ addiu  $at, $zero, 0x7
/* 3D04 */ bnel   $v0, $at, .L3D78
/* 3D08 */ or     $v0, $zero, $zero
/* 3D0C */ lwc1   $f4, 0x2B8($a1)
/* 3D10 */ trunc.w.s $f6, $f4
/* 3D14 */ mfc1   $t6, $f6
/* 3D18 */ nop
/* 3D1C */ slti   $at, $t6, 0x37
/* 3D20 */ beqz   $at, .L3D74
/* 3D24 */ addiu  $at, $zero, 0x6
/* 3D28 */ bne    $v0, $at, .L3D54
/* 3D2C */ nop
/* 3D30 */ lw     $t7, GOT_gDLL_objfsa($gp)
/* 3D34 */ addiu  $a2, $zero, 0x5
/* 3D38 */ lw     $t7, 0x0($t7)
/* 3D3C */ lw     $t8, 0x0($t7)
/* 3D40 */ lw     $t9, 0x14($t8)  # gDLL_objfsa[4]
/* 3D44 */ jalr   $t9
/* 3D48 */ nop
/* 3D4C */ b      .L3D74
/* 3D50 */ lw     $gp, 0x18($sp)
.L3D54:
/* 3D54 */ lw     $t1, GOT_gDLL_objfsa($gp)
/* 3D58 */ addiu  $a2, $zero, 0x6
/* 3D5C */ lw     $t1, 0x0($t1)
/* 3D60 */ lw     $t2, 0x0($t1)
/* 3D64 */ lw     $t9, 0x14($t2)  # gDLL_objfsa[4]
/* 3D68 */ jalr   $t9
/* 3D6C */ nop
/* 3D70 */ lw     $gp, 0x18($sp)
.L3D74:
/* 3D74 */ or     $v0, $zero, $zero
.L3D78:
/* 3D78 */ lw     $ra, 0x1C($sp)
/* 3D7C */ addiu  $sp, $sp, 0x28
/* 3D80 */ jr     $ra
/* 3D84 */ nop
/* 3D88 */ nop
/* 3D8C */ nop

dll_rodata
ro_0:
    .asciz "BADDIE:SnowWorm Unknown message [%d]\n"
    .balign 4
ro_28:
    .word 0x3E99999A  # 0.3f
ro_2C:
    .word 0x3FD9999A  # 1.7f
ro_30:
    .word 0x47435000  # 50000f
ro_34:
    .word 0x3B23D70A  # 0.0025f
ro_38:
    .word 0x3ECCCCCD  # 0.4f
ro_3C:
    .word 0x461C4000  # 10000f
ro_40:
    .word 0x3C449BA6  # 0.012f
ro_44:
    .word 0x3ECCCCCD  # 0.4f
ro_48:
    .word 0x3C23D70A  # 0.01f
ro_4C:
    .word 0x3C03126F  # 0.008f
ro_50:
    .word 0x3C23D70A  # 0.01f
ro_54:
    .word 0x469C4000  # 20000f
ro_58:
    .word 0x3BA3D70A  # 0.005f
ro_5C:
    .word 0x469C4000  # 20000f
ro_60:
    .word 0x3BA3D70A  # 0.005f
ro_64:
    .word 0x3CA3D70A  # 0.02f
ro_68:
    .word 0x459C4000  # 5000f
ro_6C:
    .word 0x3C23D70A  # 0.01f
ro_70:
    .word 0x3C23D70A  # 0.01f
ro_74:
    .word 0x3C23D70A  # 0.01f
ro_78:
    .word 0x3C75C28F  # 0.015f
ro_7C:
    .word 0x3C75C28F  # 0.015f
ro_80:
    .word 0x3C03126F  # 0.008f
ro_84:
    .word 0x3C03126F  # 0.008f
ro_88:
    .word 0x3E99999A  # 0.3f
    .word 0x00000000

dll_data
data_0:
    .word 0x00000336
    .word 0x00000337
data_8:
    .word 0x0000033B
data_C:
    .word 0x0000005A
    .word 0x0000005B
    .word 0x0000032B
data_18:
    .word 0x00000335
data_1C:
    .word 0x00000339
    .word 0x00000338
    .word 0x00000339
    .word 0x0000033C
    .word 0x0000033D
data_30:
    .word 0x00050006
    .word 0x00080006
    .word 0x00050008
    .word 0x00060000
data_40:
    .word 0x00080006
    .word 0x00090008
    .word 0x00060009
    .word 0x00090000
data_50:
    .word 0x00000374
    .word 0x00000375
    .word 0x00000376
    .word 0x0000025B
    .word 0x0000025C
data_64:
    .word 0x0000000A
    .word 0x0000000A
    .word 0x0000000A
    .word 0x0000000A
    .word 0x0000000A
    .word 0x0000000A
    .word 0x0000000A
    .word 0x0000000A
    .word 0x0000000A
    .word 0x0000000A
    .word 0x0000000A
    .word 0x0000000A
    .word 0x0000000A
    .word 0x0000000A
    .word 0x0000000C
    .word 0x0000000A
    .word 0x0000000A
    .word 0x0000000A
    .word 0x0000000A
    .word 0x0000000A
    .word 0x0000000A
    .word 0x0000000A
    .word 0x0000000A
    .word 0x0000000A
    .word 0x0000000A
    .word 0x0000000A
    .word 0x0000000A
    .word 0x0000000A
data_D4:
    .word 0xFFFFFFFF
    .word 0xFFFFFFFF
    .word 0xFFFFFFFF
    .word 0xFFFFFFFF
    .word 0xFFFFFFFF
    .word 0xFFFFFFFF
    .word 0xFFFFFFFF
data_F0:
    .word 0xFFFFFF00
    .word 0xFF00FFC0
    .word 0x965A5A64
    .word 0xFF5A0000
data_100:
    .word 0x00010200
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x02000300
    .word 0x00000000
    .word 0x03030400
    .word 0x00000000
data_120:
    .word 0x02060167
    .word 0x01650206
data_128:
    .word 0x02060167
    .word 0x01650206
data_130:
    .word 0x00000000
data_134:
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000

dll_bss
bss_0: .space 0x38
bss_38: .space 0x28
