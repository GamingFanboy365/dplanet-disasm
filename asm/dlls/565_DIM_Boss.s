# DLL 565 (id 0x8164): DIM_Boss (objects: DIM_Boss)
# text 0x4580, rodata 0xC0, data 0x140, bss 0x580
.include "dll.inc"

dll_header 9, 1, 1
dll_ctor   DIM_Boss_ctor
dll_dtor   DIM_Boss_dtor
dll_export DIM_Boss_setup  # 0
dll_export DIM_Boss_control  # 1
dll_export DIM_Boss_update  # 2
dll_export DIM_Boss_print  # 3
dll_export DIM_Boss_free  # 4
dll_export DIM_Boss_getModelFlags  # 5
dll_export DIM_Boss_getStateSize  # 6
dll_export DIM_Boss_getState  # 7
dll_export DIM_Boss_emptyExport8  # 8
dll_header_end

dll_got
got_import gDLL_baddiecontrol, 0x10
got_import gDLL_objfsa, 0x14
got_import bitTableGet, 0x18
got_import bitTableSet, 0x1C
got_import menuSet, 0x20
got_import D_8008CA24, 0x24
got_import dllLoad, 0x28
got_import objGetPlayer, 0x2C
got_import hitAddExtraObject, 0x30
got_import gDLL_animseq, 0x34
got_import gDLL_camcontrol, 0x38
got_import objGetSidekick, 0x3C
got_import objDrawModel, 0x40
got_import camDisableShakeOffset, 0x44
got_import objFreeObjectType, 0x48
got_import objFreeObject, 0x4C
got_import menuUnset, 0x50
got_import dllFree, 0x54
got_import gDLL_gameplay, 0x58
got_import gDLL_partfx_old, 0x5C
got_import envLightFxStart, 0x60
got_import gDLL_amseq2, 0x64
got_import objHitsOff, 0x68
got_import objSendMessage, 0x6C
got_import objHitsOn, 0x70
got_import D_8008C950, 0x74
got_import D_8008C958, 0x78
got_import objGetHit, 0x7C
got_import mathRnd, 0x80
got_import gDLL_amsfx, 0x84
got_import D_80092A70, 0x88
got_import D_80092A74, 0x8C
got_import gDLL_partfx, 0x90
got_import objFindTexture, 0x94
got_import mathSinF, 0x98
got_import gDLL_newlfx, 0x9C
got_import mtxfTransformPoint, 0xA0
got_import memcpy, 0xA4
got_import camEnableShakeOffset, 0xA8
got_import camSetShake, 0xAC
got_import objGetAttachPoint, 0xB0
got_import objGetAttachMatrix, 0xB4
got_import objNewPlacement, 0xB8
got_import objSetupObject, 0xBC
got_import objSetAnim, 0xC0
got_import objSetAttack, 0xC4
dll_gp_relocs
    .word DIM_Boss_initStates
    .word DIM_Boss_ctor
    .word DIM_Boss_setup
    .word DIM_Boss_control
    .word DIM_Boss_update
    .word DIM_Boss_print
    .word DIM_Boss_free
    .word DIM_Boss_seqCallback
    .word DIM_Boss_fight
    .word DIM_Boss_handleHit
    .word DIM_Boss_stepSound
    .word DIM_Boss_updateEffects
    .word DIM_Boss_updateAttachPoints
    .word DIM_Boss_createLight
    .word DIM_Boss_spit
    .word DIM_Boss_stateIdle
    .word DIM_Boss_stateWalk
    .word DIM_Boss_stateTurn
    .word DIM_Boss_stateStomp
    .word DIM_Boss_stateSpit
    .word DIM_Boss_stateSpitFast
    .word DIM_Boss_stateBreath
    .word DIM_Boss_stateAfterBreath
    .word DIM_Boss_stateRoar
    .word DIM_Boss_stateSlam
    .word DIM_Boss_stateHitPhase1
    .word DIM_Boss_stateHitPhase2
    .word DIM_Boss_logicChoosePhase
    .word DIM_Boss_logicEndAnim
    .word DIM_Boss_logicEnd
    .word DIM_Boss_logicFightPhase1
    .word DIM_Boss_logicFightPhase2
dll_data_relocs
dll_got_end

dll_text

# fills the tables of 12 movement and 6 logic states
glabel DIM_Boss_initStates
/* 0000 */ lui    $gp, 0x0
/* 0004 */ ori    $gp, $gp, 0x0
/* 0008 */ nop
/* 000C */ lw     $v0, GOT_bss($gp)
/* 0010 */ lw     $v1, GOT_bss($gp)
/* 0014 */ addiu  $v0, $v0, %lo(bss_80)
/* 0018 */ addiu  $v1, $v1, %lo(bss_B0)
/* 001C */ lw     $t6, GOT_text($gp)
/* 0020 */ lw     $t7, GOT_text($gp)
/* 0024 */ lw     $t8, GOT_text($gp)
/* 0028 */ lw     $t9, GOT_text($gp)
/* 002C */ lw     $t0, GOT_text($gp)
/* 0030 */ lw     $t1, GOT_text($gp)
/* 0034 */ lw     $t2, GOT_text($gp)
/* 0038 */ lw     $t3, GOT_text($gp)
/* 003C */ addiu  $t6, $t6, %lo(DIM_Boss_stateIdle)
/* 0040 */ addiu  $t7, $t7, %lo(DIM_Boss_stateWalk)
/* 0044 */ addiu  $t8, $t8, %lo(DIM_Boss_stateTurn)
/* 0048 */ addiu  $t9, $t9, %lo(DIM_Boss_stateStomp)
/* 004C */ addiu  $t0, $t0, %lo(DIM_Boss_stateSpit)
/* 0050 */ addiu  $t1, $t1, %lo(DIM_Boss_stateSpitFast)
/* 0054 */ addiu  $t2, $t2, %lo(DIM_Boss_stateBreath)
/* 0058 */ addiu  $t3, $t3, %lo(DIM_Boss_stateAfterBreath)
/* 005C */ sw     $t6, 0x0($v0)
/* 0060 */ sw     $t7, 0x4($v0)
/* 0064 */ sw     $t8, 0x8($v0)
/* 0068 */ sw     $t9, 0xC($v0)
/* 006C */ sw     $t0, 0x10($v0)
/* 0070 */ sw     $t1, 0x14($v0)
/* 0074 */ sw     $t2, 0x18($v0)
/* 0078 */ sw     $t3, 0x1C($v0)
/* 007C */ lw     $t4, GOT_text($gp)
/* 0080 */ lw     $t5, GOT_text($gp)
/* 0084 */ lw     $t6, GOT_text($gp)
/* 0088 */ lw     $t7, GOT_text($gp)
/* 008C */ lw     $t8, GOT_text($gp)
/* 0090 */ lw     $t9, GOT_text($gp)
/* 0094 */ lw     $t0, GOT_text($gp)
/* 0098 */ lw     $t1, GOT_text($gp)
/* 009C */ lw     $t2, GOT_text($gp)
/* 00A0 */ lw     $t3, GOT_text($gp)
/* 00A4 */ addiu  $t4, $t4, %lo(DIM_Boss_stateRoar)
/* 00A8 */ addiu  $t5, $t5, %lo(DIM_Boss_stateSlam)
/* 00AC */ addiu  $t6, $t6, %lo(DIM_Boss_stateHitPhase1)
/* 00B0 */ addiu  $t7, $t7, %lo(DIM_Boss_stateHitPhase2)
/* 00B4 */ addiu  $t8, $t8, %lo(DIM_Boss_logicChoosePhase)
/* 00B8 */ addiu  $t9, $t9, %lo(DIM_Boss_logicEndAnim)
/* 00BC */ addiu  $t0, $t0, %lo(DIM_Boss_logicWaitAnim)
/* 00C0 */ addiu  $t1, $t1, %lo(DIM_Boss_logicEnd)
/* 00C4 */ addiu  $t2, $t2, %lo(DIM_Boss_logicFightPhase1)
/* 00C8 */ addiu  $t3, $t3, %lo(DIM_Boss_logicFightPhase2)
/* 00CC */ sw     $t4, 0x20($v0)
/* 00D0 */ sw     $t5, 0x24($v0)
/* 00D4 */ sw     $t6, 0x28($v0)
/* 00D8 */ sw     $t7, 0x2C($v0)
/* 00DC */ sw     $t8, 0x0($v1)
/* 00E0 */ sw     $t9, 0x4($v1)
/* 00E4 */ sw     $t0, 0x8($v1)
/* 00E8 */ sw     $t1, 0xC($v1)
/* 00EC */ sw     $t2, 0x10($v1)
/* 00F0 */ sw     $t3, 0x14($v1)
/* 00F4 */ jr     $ra
/* 00F8 */ nop

glabel DIM_Boss_ctor
/* 00FC */ lui    $gp, 0x0
/* 0100 */ ori    $gp, $gp, 0x0
/* 0104 */ nop
/* 0108 */ addiu  $sp, $sp, -0x20
/* 010C */ sw     $ra, 0x1C($sp)
/* 0110 */ sw     $gp, 0x18($sp)
/* 0114 */ sw     $a0, 0x20($sp)
/* 0118 */ lw     $t9, GOT_text($gp)
/* 011C */ addiu  $t9, $t9, %lo(DIM_Boss_initStates)
/* 0120 */ jalr   $t9
/* 0124 */ nop
/* 0128 */ lw     $gp, 0x18($sp)
/* 012C */ lw     $ra, 0x1C($sp)
/* 0130 */ addiu  $sp, $sp, 0x20
/* 0134 */ jr     $ra
/* 0138 */ nop

glabel DIM_Boss_dtor
/* 013C */ sw     $a0, 0x0($sp)
/* 0140 */ jr     $ra
/* 0144 */ nop

# export 0
glabel DIM_Boss_setup
/* 0148 */ lui    $gp, 0x0
/* 014C */ ori    $gp, $gp, 0x0
/* 0150 */ nop
/* 0154 */ addiu  $sp, $sp, -0x68
/* 0158 */ sw     $s1, 0x2C($sp)
/* 015C */ or     $s1, $a0, $zero
/* 0160 */ sw     $ra, 0x34($sp)
/* 0164 */ sw     $gp, 0x30($sp)
/* 0168 */ sw     $s0, 0x28($sp)
/* 016C */ lw     $t7, GOT_data($gp)
/* 0170 */ lw     $s0, 0xB8($s1)
/* 0174 */ addiu  $t6, $sp, 0x50
/* 0178 */ addiu  $t7, $t7, %lo(data_BC)
/* 017C */ lw     $at, 0x0($t7)
/* 0180 */ lw     $t0, 0x4($t7)
/* 0184 */ lw     $t2, GOT_data($gp)
/* 0188 */ sw     $at, 0x0($t6)
/* 018C */ lw     $at, 0x8($t7)
/* 0190 */ sw     $t0, 0x4($t6)
/* 0194 */ addiu  $t2, $t2, %lo(data_CC)
/* 0198 */ sw     $at, 0x8($t6)
/* 019C */ lhu    $at, 0xC($t7)
/* 01A0 */ addiu  $t1, $sp, 0x40
/* 01A4 */ addiu  $t9, $zero, 0x2
/* 01A8 */ sh     $at, 0xC($t6)
/* 01AC */ lw     $at, 0x0($t2)
/* 01B0 */ lw     $t5, 0x4($t2)
/* 01B4 */ addiu  $v0, $zero, 0x6
/* 01B8 */ sw     $at, 0x0($t1)
/* 01BC */ lw     $at, 0x8($t2)
/* 01C0 */ sw     $t5, 0x4($t1)
/* 01C4 */ addiu  $t6, $zero, 0x102
/* 01C8 */ sw     $at, 0x8($t1)
/* 01CC */ lhu    $at, 0xC($t2)
/* 01D0 */ addiu  $t8, $zero, 0x6
/* 01D4 */ sh     $at, 0xC($t1)
/* 01D8 */ beqz   $a2, .L1E4
/* 01DC */ sb     $t9, 0xD4($s1)
/* 01E0 */ addiu  $v0, $zero, 0x7
.L1E4:
/* 01E4 */ lw     $t7, GOT_gDLL_baddiecontrol($gp)
/* 01E8 */ lui    $at, 0x4220
/* 01EC */ mtc1   $at, $f4
/* 01F0 */ lw     $t7, 0x0($t7)
/* 01F4 */ sw     $t8, 0x10($sp)
/* 01F8 */ sw     $t6, 0x14($sp)
/* 01FC */ sw     $v0, 0x18($sp)
/* 0200 */ swc1   $f4, 0x1C($sp)
/* 0204 */ lw     $t0, 0x0($t7)
/* 0208 */ or     $a0, $s1, $zero
/* 020C */ or     $a2, $s0, $zero
/* 0210 */ lw     $t9, 0x58($t0)  # gDLL_baddiecontrol[21]
/* 0214 */ addiu  $a3, $zero, 0xC
/* 0218 */ jalr   $t9
/* 021C */ nop
/* 0220 */ lw     $gp, 0x30($sp)
/* 0224 */ or     $a0, $s1, $zero
/* 0228 */ or     $a1, $s0, $zero
/* 022C */ lw     $t4, GOT_text($gp)
/* 0230 */ lw     $t3, GOT_gDLL_objfsa($gp)
/* 0234 */ or     $a2, $zero, $zero
/* 0238 */ addiu  $t4, $t4, %lo(DIM_Boss_seqCallback)
/* 023C */ sw     $t4, 0xBC($s1)
/* 0240 */ sh     $zero, 0x3B6($s0)
/* 0244 */ lw     $t3, 0x0($t3)
/* 0248 */ lw     $t1, 0x0($t3)
/* 024C */ lw     $t9, 0x14($t1)  # gDLL_objfsa[4]
/* 0250 */ jalr   $t9
/* 0254 */ nop
/* 0258 */ lw     $gp, 0x30($sp)
/* 025C */ addiu  $t2, $zero, 0x3
/* 0260 */ sh     $zero, 0x268($s0)
/* 0264 */ sb     $t2, 0x348($s0)
/* 0268 */ sh     $zero, 0x3B6($s0)
/* 026C */ lbu    $t5, 0xAF($s1)
/* 0270 */ addiu  $a0, $zero, 0x210
/* 0274 */ ori    $t8, $t5, 0x88
/* 0278 */ sb     $t8, 0xAF($s1)
/* 027C */ lw     $t9, GOT_bitTableGet($gp)
/* 0280 */ jalr   $t9
/* 0284 */ nop
/* 0288 */ beqz   $v0, .L2A0
/* 028C */ lw     $gp, 0x30($sp)
/* 0290 */ addiu  $t6, $zero, 0x4
/* 0294 */ sh     $t6, 0x3B6($s0)
/* 0298 */ addiu  $t7, $zero, 0x1
/* 029C */ sw     $t7, 0xDC($s1)
.L2A0:
/* 02A0 */ lw     $t9, GOT_bitTableGet($gp)
/* 02A4 */ addiu  $a0, $zero, 0x20E
/* 02A8 */ jalr   $t9
/* 02AC */ nop
/* 02B0 */ beqz   $v0, .L2C0
/* 02B4 */ lw     $gp, 0x30($sp)
/* 02B8 */ addiu  $t0, $zero, 0x3
/* 02BC */ sh     $t0, 0x3B6($s0)
.L2C0:
/* 02C0 */ lw     $v0, 0x3F4($s0)
/* 02C4 */ ori    $t4, $zero, 0xC0C6
/* 02C8 */ addiu  $t3, $zero, -0x1
/* 02CC */ sw     $zero, 0x0($v0)
/* 02D0 */ sh     $t4, 0x4($v0)
/* 02D4 */ sh     $zero, 0x6($v0)
/* 02D8 */ lw     $at, GOT_data($gp)
/* 02DC */ sh     $t3, 0xA2($s1)
/* 02E0 */ sw     $zero, 0x8($v0)
/* 02E4 */ lw     $t9, GOT_bitTableSet($gp)
/* 02E8 */ sb     $zero, %lo(data_B4)($at)
/* 02EC */ lw     $at, GOT_data($gp)
/* 02F0 */ addiu  $a0, $zero, 0x269
/* 02F4 */ or     $a1, $zero, $zero
/* 02F8 */ jalr   $t9
/* 02FC */ sw     $zero, %lo(data_B0)($at)
/* 0300 */ lw     $gp, 0x30($sp)
/* 0304 */ addiu  $a0, $zero, 0x26A
/* 0308 */ or     $a1, $zero, $zero
/* 030C */ lw     $t9, GOT_bitTableSet($gp)
/* 0310 */ jalr   $t9
/* 0314 */ nop
/* 0318 */ lw     $gp, 0x30($sp)
/* 031C */ addiu  $a0, $zero, 0x4E4
/* 0320 */ addiu  $a1, $zero, 0x1
/* 0324 */ lw     $t9, GOT_bitTableSet($gp)
/* 0328 */ jalr   $t9
/* 032C */ nop
/* 0330 */ lw     $gp, 0x30($sp)
/* 0334 */ addiu  $a0, $zero, 0x35
/* 0338 */ lw     $t9, GOT_menuSet($gp)
/* 033C */ jalr   $t9
/* 0340 */ nop
/* 0344 */ lw     $gp, 0x30($sp)
/* 0348 */ addiu  $t1, $zero, 0x6
/* 034C */ sw     $t1, 0x10($sp)
/* 0350 */ lw     $t9, GOT_D_8008CA24($gp)
/* 0354 */ lw     $s0, GOT_bss($gp)
/* 0358 */ or     $a0, $s1, $zero
/* 035C */ lw     $t9, 0x4($t9)
/* 0360 */ addiu  $s0, $s0, %lo(bss_C8)
/* 0364 */ or     $a1, $s0, $zero
/* 0368 */ lw     $t2, 0x0($t9)
/* 036C */ addiu  $a2, $zero, -0x271C
/* 0370 */ addiu  $a3, $zero, 0x1C71
/* 0374 */ lw     $t9, 0xC($t2)
/* 0378 */ jalr   $t9
/* 037C */ nop
/* 0380 */ lw     $gp, 0x30($sp)
/* 0384 */ addiu  $a1, $sp, 0x50
/* 0388 */ or     $a2, $a1, $zero
/* 038C */ lw     $t5, GOT_D_8008CA24($gp)
/* 0390 */ or     $a0, $s0, $zero
/* 0394 */ addiu  $a3, $zero, 0x6
/* 0398 */ lw     $t5, 0x4($t5)
/* 039C */ lw     $t8, 0x0($t5)
/* 03A0 */ lw     $t9, 0x1C($t8)
/* 03A4 */ jalr   $t9
/* 03A8 */ nop
/* 03AC */ lbu    $t6, 0x4A9($s0)
/* 03B0 */ lw     $gp, 0x30($sp)
/* 03B4 */ addiu  $a0, $zero, 0x1002
/* 03B8 */ ori    $t7, $t6, 0x8
/* 03BC */ sb     $t7, 0x4A9($s0)
/* 03C0 */ lw     $t9, GOT_dllLoad($gp)
/* 03C4 */ addiu  $a1, $zero, 0x1
/* 03C8 */ jalr   $t9
/* 03CC */ nop
/* 03D0 */ lw     $gp, 0x30($sp)
/* 03D4 */ lw     $ra, 0x34($sp)
/* 03D8 */ lw     $at, GOT_data($gp)
/* 03DC */ sw     $v0, %lo(data_B8)($at)
/* 03E0 */ lw     $s0, 0x28($sp)
/* 03E4 */ lw     $s1, 0x2C($sp)
/* 03E8 */ jr     $ra
/* 03EC */ addiu  $sp, $sp, 0x68

# export 1
glabel DIM_Boss_control
/* 03F0 */ lui    $gp, 0x0
/* 03F4 */ ori    $gp, $gp, 0x0
/* 03F8 */ nop
/* 03FC */ addiu  $sp, $sp, -0x50
/* 0400 */ sw     $s0, 0x30($sp)
/* 0404 */ or     $s0, $a0, $zero
/* 0408 */ sw     $ra, 0x3C($sp)
/* 040C */ sw     $gp, 0x38($sp)
/* 0410 */ sw     $s1, 0x34($sp)
/* 0414 */ lw     $t9, GOT_objGetPlayer($gp)
/* 0418 */ lw     $v1, 0x4C($s0)
/* 041C */ lw     $s1, 0xB8($s0)
/* 0420 */ jalr   $t9
/* 0424 */ sw     $v1, 0x48($sp)
/* 0428 */ sw     $v0, 0x40($sp)
/* 042C */ lw     $t6, 0xDC($s0)
/* 0430 */ lw     $gp, 0x38($sp)
/* 0434 */ lw     $v1, 0x48($sp)
/* 0438 */ bnel   $t6, $zero, .L730
/* 043C */ lw     $ra, 0x3C($sp)
/* 0440 */ lw     $t9, GOT_hitAddExtraObject($gp)
/* 0444 */ or     $a0, $s0, $zero
/* 0448 */ sw     $v1, 0x48($sp)
/* 044C */ jalr   $t9
/* 0450 */ nop
/* 0454 */ lw     $t7, 0xE0($s0)
/* 0458 */ lw     $gp, 0x38($sp)
/* 045C */ lw     $v1, 0x48($sp)
/* 0460 */ bnel   $t7, $zero, .L4B8
/* 0464 */ lhu    $t1, 0x3B2($s1)
/* 0468 */ lwc1   $f4, 0x8($v1)
/* 046C */ lw     $t8, GOT_gDLL_animseq($gp)
/* 0470 */ or     $a1, $s0, $zero
/* 0474 */ swc1   $f4, 0xC($s0)
/* 0478 */ lwc1   $f6, 0xC($v1)
/* 047C */ addiu  $a2, $zero, -0x1
/* 0480 */ swc1   $f6, 0x10($s0)
/* 0484 */ lwc1   $f8, 0x10($v1)
/* 0488 */ swc1   $f8, 0x14($s0)
/* 048C */ lw     $t8, 0x0($t8)
/* 0490 */ lb     $a0, 0x2E($v1)
/* 0494 */ lw     $t9, 0x0($t8)
/* 0498 */ lw     $t9, 0x48($t9)  # gDLL_animseq[17]
/* 049C */ jalr   $t9
/* 04A0 */ nop
/* 04A4 */ lw     $gp, 0x38($sp)
/* 04A8 */ addiu  $t0, $zero, 0x1
/* 04AC */ b      .L72C
/* 04B0 */ sw     $t0, 0xE0($s0)
/* 04B4 */ lhu    $t1, 0x3B2($s1)
.L4B8:
/* 04B8 */ addiu  $t3, $s1, 0x3B4
/* 04BC */ addiu  $t4, $zero, 0x1
/* 04C0 */ andi   $t2, $t1, 0x2
/* 04C4 */ beql   $t2, $zero, .L5CC
/* 04C8 */ lh     $v0, 0x3B6($s1)
/* 04CC */ lw     $t5, GOT_gDLL_baddiecontrol($gp)
/* 04D0 */ lh     $a3, 0x39E($s1)
/* 04D4 */ sw     $t4, 0x20($sp)
/* 04D8 */ lw     $t5, 0x0($t5)
/* 04DC */ sw     $zero, 0x1C($sp)
/* 04E0 */ sw     $zero, 0x18($sp)
/* 04E4 */ sw     $zero, 0x14($sp)
/* 04E8 */ sw     $t3, 0x10($sp)
/* 04EC */ lw     $t6, 0x0($t5)
/* 04F0 */ or     $a0, $s0, $zero
/* 04F4 */ or     $a1, $s1, $zero
/* 04F8 */ lw     $t9, 0x28($t6)  # gDLL_baddiecontrol[9]
/* 04FC */ addiu  $a2, $s1, 0x34C
/* 0500 */ jalr   $t9
/* 0504 */ nop
/* 0508 */ lhu    $t7, 0x3B2($s1)
/* 050C */ lw     $a0, 0x40($sp)
/* 0510 */ lw     $gp, 0x38($sp)
/* 0514 */ andi   $t8, $t7, 0xFFFD
/* 0518 */ sh     $t8, 0x3B2($s1)
/* 051C */ lbu    $t0, 0xAF($s0)
/* 0520 */ addiu  $a1, $zero, 0x1
/* 0524 */ andi   $t1, $t0, 0xFFF7
/* 0528 */ sb     $t1, 0xAF($s0)
/* 052C */ lw     $t2, 0x68($a0)
/* 0530 */ lw     $t3, 0x0($t2)
/* 0534 */ lw     $t9, 0xF8($t3)
/* 0538 */ jalr   $t9
/* 053C */ nop
/* 0540 */ lw     $gp, 0x38($sp)
/* 0544 */ addiu  $a0, $zero, 0x1
/* 0548 */ lw     $t4, GOT_gDLL_camcontrol($gp)
/* 054C */ lw     $t4, 0x0($t4)
/* 0550 */ lw     $t5, 0x0($t4)
/* 0554 */ lw     $t9, 0x44($t5)  # gDLL_camcontrol[16]
/* 0558 */ jalr   $t9
/* 055C */ nop
/* 0560 */ lbu    $t6, 0xAF($s0)
/* 0564 */ lw     $gp, 0x38($sp)
/* 0568 */ addiu  $a0, $zero, 0x20C
/* 056C */ ori    $t7, $t6, 0x80
/* 0570 */ sb     $t7, 0xAF($s0)
/* 0574 */ lw     $t9, GOT_bitTableGet($gp)
/* 0578 */ jalr   $t9
/* 057C */ nop
/* 0580 */ sltiu  $at, $v0, 0x3
/* 0584 */ bnez   $at, .L5AC
/* 0588 */ lw     $gp, 0x38($sp)
/* 058C */ addiu  $t8, $zero, 0x2
/* 0590 */ addiu  $t0, $zero, 0x3
/* 0594 */ sh     $t8, 0x3B6($s1)
/* 0598 */ sb     $t0, 0x348($s1)
/* 059C */ lbu    $t1, 0xAF($s0)
/* 05A0 */ andi   $t2, $t1, 0xFFF7
/* 05A4 */ b      .L5C8
/* 05A8 */ sb     $t2, 0xAF($s0)
.L5AC:
/* 05AC */ addiu  $t3, $zero, 0x1
/* 05B0 */ addiu  $t4, $zero, 0x2
/* 05B4 */ sh     $t3, 0x3B6($s1)
/* 05B8 */ sb     $t4, 0x348($s1)
/* 05BC */ lbu    $t5, 0xAF($s0)
/* 05C0 */ andi   $t9, $t5, 0xFFF7
/* 05C4 */ sb     $t9, 0xAF($s0)
.L5C8:
/* 05C8 */ lh     $v0, 0x3B6($s1)
.L5CC:
/* 05CC */ addiu  $at, $zero, 0x3
/* 05D0 */ beqz   $v0, .L5E0
/* 05D4 */ nop
/* 05D8 */ bne    $v0, $at, .L614
/* 05DC */ nop
.L5E0:
/* 05E0 */ lw     $t9, GOT_bitTableSet($gp)
/* 05E4 */ addiu  $a0, $zero, 0x269
/* 05E8 */ addiu  $a1, $zero, 0x1
/* 05EC */ jalr   $t9
/* 05F0 */ nop
/* 05F4 */ lw     $gp, 0x38($sp)
/* 05F8 */ addiu  $a0, $zero, 0x26A
/* 05FC */ addiu  $a1, $zero, 0x1
/* 0600 */ lw     $t9, GOT_bitTableSet($gp)
/* 0604 */ jalr   $t9
/* 0608 */ nop
/* 060C */ b      .L72C
/* 0610 */ lw     $gp, 0x38($sp)
.L614:
/* 0614 */ lw     $t9, GOT_bitTableSet($gp)
/* 0618 */ addiu  $a0, $zero, 0x269
/* 061C */ or     $a1, $zero, $zero
/* 0620 */ jalr   $t9
/* 0624 */ nop
/* 0628 */ lw     $gp, 0x38($sp)
/* 062C */ addiu  $a0, $zero, 0x26A
/* 0630 */ or     $a1, $zero, $zero
/* 0634 */ lw     $t9, GOT_bitTableSet($gp)
/* 0638 */ jalr   $t9
/* 063C */ nop
/* 0640 */ lhu    $t6, 0x3B2($s1)
/* 0644 */ lw     $gp, 0x38($sp)
/* 0648 */ andi   $t7, $t6, 0x4
/* 064C */ beqz   $t7, .L66C
/* 0650 */ nop
/* 0654 */ lw     $t9, GOT_objGetSidekick($gp)
/* 0658 */ jalr   $t9
/* 065C */ nop
/* 0660 */ lw     $gp, 0x38($sp)
/* 0664 */ b      .L680
/* 0668 */ sw     $v0, 0x2C8($s1)
.L66C:
/* 066C */ lw     $t9, GOT_objGetPlayer($gp)
/* 0670 */ jalr   $t9
/* 0674 */ nop
/* 0678 */ lw     $gp, 0x38($sp)
/* 067C */ sw     $v0, 0x2C8($s1)
.L680:
/* 0680 */ lw     $t9, GOT_text($gp)
/* 0684 */ or     $a0, $s0, $zero
/* 0688 */ or     $a1, $s1, $zero
/* 068C */ addiu  $t9, $t9, %lo(DIM_Boss_updateHeldObject)
/* 0690 */ jalr   $t9
/* 0694 */ or     $a2, $s1, $zero
/* 0698 */ lw     $gp, 0x38($sp)
/* 069C */ or     $a0, $s0, $zero
/* 06A0 */ or     $a1, $zero, $zero
/* 06A4 */ lw     $t9, GOT_text($gp)
/* 06A8 */ or     $a2, $s1, $zero
/* 06AC */ or     $a3, $s1, $zero
/* 06B0 */ addiu  $t9, $t9, %lo(DIM_Boss_fight)
/* 06B4 */ jalr   $t9
/* 06B8 */ nop
/* 06BC */ lw     $gp, 0x38($sp)
/* 06C0 */ lw     $a1, 0x2C8($s1)
/* 06C4 */ lw     $t8, GOT_D_8008CA24($gp)
/* 06C8 */ lw     $a0, GOT_bss($gp)
/* 06CC */ lw     $t8, 0x4($t8)
/* 06D0 */ addiu  $a0, $a0, %lo(bss_C8)
/* 06D4 */ lw     $t0, 0x0($t8)
/* 06D8 */ lw     $t9, 0x8($t0)
/* 06DC */ jalr   $t9
/* 06E0 */ nop
/* 06E4 */ lw     $gp, 0x38($sp)
/* 06E8 */ or     $a0, $s0, $zero
/* 06EC */ lw     $t1, GOT_D_8008CA24($gp)
/* 06F0 */ lw     $a1, GOT_bss($gp)
/* 06F4 */ lw     $t1, 0x4($t1)
/* 06F8 */ addiu  $a1, $a1, %lo(bss_C8)
/* 06FC */ lw     $t2, 0x0($t1)
/* 0700 */ lw     $t9, 0x4($t2)
/* 0704 */ jalr   $t9
/* 0708 */ nop
/* 070C */ lw     $gp, 0x38($sp)
/* 0710 */ or     $a0, $s0, $zero
/* 0714 */ or     $a1, $s1, $zero
/* 0718 */ lw     $t9, GOT_text($gp)
/* 071C */ addiu  $t9, $t9, %lo(DIM_Boss_updateEffects)
/* 0720 */ jalr   $t9
/* 0724 */ nop
/* 0728 */ lw     $gp, 0x38($sp)
.L72C:
/* 072C */ lw     $ra, 0x3C($sp)
.L730:
/* 0730 */ lw     $s0, 0x30($sp)
/* 0734 */ lw     $s1, 0x34($sp)
/* 0738 */ jr     $ra
/* 073C */ addiu  $sp, $sp, 0x50

# export 2
glabel DIM_Boss_update
/* 0740 */ lui    $gp, 0x0
/* 0744 */ ori    $gp, $gp, 0x0
/* 0748 */ nop
/* 074C */ addiu  $sp, $sp, -0x20
/* 0750 */ sw     $ra, 0x1C($sp)
/* 0754 */ sw     $gp, 0x18($sp)
/* 0758 */ lw     $t6, GOT_gDLL_objfsa($gp)
/* 075C */ lw     $a2, GOT_bss($gp)
/* 0760 */ lw     $a1, 0xB8($a0)
/* 0764 */ lw     $t6, 0x0($t6)
/* 0768 */ addiu  $a2, $a2, %lo(bss_80)
/* 076C */ lw     $t7, 0x0($t6)
/* 0770 */ lw     $t9, 0xC($t7)  # gDLL_objfsa[2]
/* 0774 */ jalr   $t9
/* 0778 */ nop
/* 077C */ lw     $gp, 0x18($sp)
/* 0780 */ lw     $ra, 0x1C($sp)
/* 0784 */ addiu  $sp, $sp, 0x20
/* 0788 */ jr     $ra
/* 078C */ nop

# export 3
glabel DIM_Boss_print
/* 0790 */ lui    $gp, 0x0
/* 0794 */ ori    $gp, $gp, 0x0
/* 0798 */ nop
/* 079C */ addiu  $sp, $sp, -0x30
/* 07A0 */ sw     $ra, 0x24($sp)
/* 07A4 */ sw     $gp, 0x20($sp)
/* 07A8 */ lb     $t6, 0x47($sp)
/* 07AC */ lw     $v0, 0xB8($a0)
/* 07B0 */ beql   $t6, $zero, .L848
/* 07B4 */ lw     $ra, 0x24($sp)
/* 07B8 */ lw     $t7, 0xDC($a0)
/* 07BC */ bnel   $t7, $zero, .L848
/* 07C0 */ lw     $ra, 0x24($sp)
/* 07C4 */ lh     $t8, 0x3B6($v0)
/* 07C8 */ addiu  $at, $zero, 0x3
/* 07CC */ beql   $t8, $at, .L848
/* 07D0 */ lw     $ra, 0x24($sp)
/* 07D4 */ lw     $t9, 0x40($sp)
/* 07D8 */ lui    $at, 0x3F80
/* 07DC */ mtc1   $at, $f4
/* 07E0 */ sw     $t9, 0x10($sp)
/* 07E4 */ lw     $t9, GOT_objDrawModel($gp)
/* 07E8 */ sw     $v0, 0x2C($sp)
/* 07EC */ sw     $a0, 0x30($sp)
/* 07F0 */ jalr   $t9
/* 07F4 */ swc1   $f4, 0x14($sp)
/* 07F8 */ lw     $gp, 0x20($sp)
/* 07FC */ lw     $a0, 0x30($sp)
/* 0800 */ lw     $a1, 0x2C($sp)
/* 0804 */ lw     $t9, GOT_text($gp)
/* 0808 */ addiu  $t9, $t9, %lo(DIM_Boss_updateAttachPoints)
/* 080C */ jalr   $t9
/* 0810 */ nop
/* 0814 */ lw     $gp, 0x20($sp)
/* 0818 */ lw     $a0, 0x30($sp)
/* 081C */ addiu  $a2, $zero, 0x1
/* 0820 */ lw     $t0, GOT_D_8008CA24($gp)
/* 0824 */ lw     $a1, GOT_bss($gp)
/* 0828 */ lw     $t0, 0x4($t0)
/* 082C */ addiu  $a1, $a1, %lo(bss_C8)
/* 0830 */ lw     $t1, 0x0($t0)
/* 0834 */ lw     $t9, 0x10($t1)
/* 0838 */ jalr   $t9
/* 083C */ nop
/* 0840 */ lw     $gp, 0x20($sp)
/* 0844 */ lw     $ra, 0x24($sp)
.L848:
/* 0848 */ addiu  $sp, $sp, 0x30
/* 084C */ jr     $ra
/* 0850 */ nop

# export 4
glabel DIM_Boss_free
/* 0854 */ lui    $gp, 0x0
/* 0858 */ ori    $gp, $gp, 0x0
/* 085C */ nop
/* 0860 */ addiu  $sp, $sp, -0x28
/* 0864 */ sw     $s0, 0x14($sp)
/* 0868 */ or     $s0, $a0, $zero
/* 086C */ sw     $ra, 0x1C($sp)
/* 0870 */ sw     $gp, 0x18($sp)
/* 0874 */ sw     $a1, 0x2C($sp)
/* 0878 */ lw     $t9, GOT_objGetPlayer($gp)
/* 087C */ jalr   $t9
/* 0880 */ nop
/* 0884 */ lw     $t6, 0xB8($s0)
/* 0888 */ lw     $gp, 0x18($sp)
/* 088C */ or     $a0, $v0, $zero
/* 0890 */ beqz   $v0, .L8D4
/* 0894 */ sw     $t6, 0x20($sp)
/* 0898 */ lw     $t7, 0x68($v0)
/* 089C */ or     $a1, $zero, $zero
/* 08A0 */ lw     $t8, 0x0($t7)
/* 08A4 */ lw     $t9, 0xF8($t8)
/* 08A8 */ jalr   $t9
/* 08AC */ nop
/* 08B0 */ lw     $gp, 0x18($sp)
/* 08B4 */ or     $a0, $zero, $zero
/* 08B8 */ lw     $t0, GOT_gDLL_camcontrol($gp)
/* 08BC */ lw     $t0, 0x0($t0)
/* 08C0 */ lw     $t1, 0x0($t0)
/* 08C4 */ lw     $t9, 0x44($t1)  # gDLL_camcontrol[16]
/* 08C8 */ jalr   $t9
/* 08CC */ nop
/* 08D0 */ lw     $gp, 0x18($sp)
.L8D4:
/* 08D4 */ lbu    $t2, 0xAF($s0)
/* 08D8 */ andi   $t3, $t2, 0xFF7F
/* 08DC */ sb     $t3, 0xAF($s0)
/* 08E0 */ lw     $t9, GOT_camDisableShakeOffset($gp)
/* 08E4 */ jalr   $t9
/* 08E8 */ nop
/* 08EC */ lw     $gp, 0x18($sp)
/* 08F0 */ or     $a0, $s0, $zero
/* 08F4 */ addiu  $a1, $zero, 0x4
/* 08F8 */ lw     $t9, GOT_objFreeObjectType($gp)
/* 08FC */ jalr   $t9
/* 0900 */ nop
/* 0904 */ lw     $a0, 0xC8($s0)
/* 0908 */ lw     $gp, 0x18($sp)
/* 090C */ beqz   $a0, .L928
/* 0910 */ nop
/* 0914 */ lw     $t9, GOT_objFreeObject($gp)
/* 0918 */ jalr   $t9
/* 091C */ nop
/* 0920 */ lw     $gp, 0x18($sp)
/* 0924 */ sw     $zero, 0xC8($s0)
.L928:
/* 0928 */ lw     $t4, GOT_gDLL_baddiecontrol($gp)
/* 092C */ or     $a0, $s0, $zero
/* 0930 */ lw     $a1, 0x20($sp)
/* 0934 */ lw     $t4, 0x0($t4)
/* 0938 */ addiu  $a2, $zero, 0x20
/* 093C */ lw     $t5, 0x0($t4)
/* 0940 */ lw     $t9, 0x40($t5)  # gDLL_baddiecontrol[15]
/* 0944 */ jalr   $t9
/* 0948 */ nop
/* 094C */ lw     $gp, 0x18($sp)
/* 0950 */ addiu  $a0, $zero, 0x35
/* 0954 */ lw     $t9, GOT_menuUnset($gp)
/* 0958 */ jalr   $t9
/* 095C */ nop
/* 0960 */ lw     $gp, 0x18($sp)
/* 0964 */ lw     $s0, GOT_data($gp)
/* 0968 */ addiu  $s0, $s0, %lo(data_B8)
/* 096C */ lw     $a0, 0x0($s0)
/* 0970 */ beql   $a0, $zero, .L98C
/* 0974 */ sw     $zero, 0x0($s0)
/* 0978 */ lw     $t9, GOT_dllFree($gp)
/* 097C */ jalr   $t9
/* 0980 */ nop
/* 0984 */ lw     $gp, 0x18($sp)
/* 0988 */ sw     $zero, 0x0($s0)
.L98C:
/* 098C */ lw     $ra, 0x1C($sp)
/* 0990 */ lw     $s0, 0x14($sp)
/* 0994 */ addiu  $sp, $sp, 0x28
/* 0998 */ jr     $ra
/* 099C */ nop

# export 5
glabel DIM_Boss_getModelFlags
/* 09A0 */ sw     $a0, 0x0($sp)
/* 09A4 */ addiu  $v0, $zero, 0x49
/* 09A8 */ jr     $ra
/* 09AC */ nop

# export 6
glabel DIM_Boss_getStateSize
/* 09B0 */ sw     $a0, 0x0($sp)
/* 09B4 */ sw     $a1, 0x4($sp)
/* 09B8 */ addiu  $v0, $zero, 0x4B4
/* 09BC */ jr     $ra
/* 09C0 */ nop

# export 7; returns the movement state number
# export 7
glabel DIM_Boss_getState
/* 09C4 */ lw     $v1, 0xB8($a0)
/* 09C8 */ lh     $v0, 0x26C($v1)
/* 09CC */ jr     $ra
/* 09D0 */ nop

# does nothing
# export 8
glabel DIM_Boss_emptyExport8
/* 09D4 */ sw     $a0, 0x0($sp)
/* 09D8 */ sw     $a1, 0x4($sp)
/* 09DC */ jr     $ra
/* 09E0 */ nop

# sequence callback; events switch groups, music, effects and end the fight
glabel DIM_Boss_seqCallback
/* 09E4 */ lui    $gp, 0x0
/* 09E8 */ ori    $gp, $gp, 0x0
/* 09EC */ nop
/* 09F0 */ addiu  $sp, $sp, -0x50
/* 09F4 */ sw     $s2, 0x24($sp)
/* 09F8 */ sw     $s0, 0x1C($sp)
/* 09FC */ or     $s0, $a2, $zero
/* 0A00 */ or     $s2, $a0, $zero
/* 0A04 */ sw     $ra, 0x3C($sp)
/* 0A08 */ sw     $gp, 0x38($sp)
/* 0A0C */ sw     $s6, 0x34($sp)
/* 0A10 */ sw     $s5, 0x30($sp)
/* 0A14 */ sw     $s4, 0x2C($sp)
/* 0A18 */ sw     $s3, 0x28($sp)
/* 0A1C */ sw     $s1, 0x20($sp)
/* 0A20 */ sw     $a1, 0x54($sp)
/* 0A24 */ sw     $a3, 0x5C($sp)
/* 0A28 */ lw     $t9, GOT_objGetPlayer($gp)
/* 0A2C */ lw     $t6, 0x4C($s2)
/* 0A30 */ lw     $s3, 0xB8($s2)
/* 0A34 */ jalr   $t9
/* 0A38 */ sw     $t6, 0x44($sp)
/* 0A3C */ lw     $gp, 0x38($sp)
/* 0A40 */ sh     $zero, 0x3B6($s3)
/* 0A44 */ lw     $t7, 0xDC($s2)
/* 0A48 */ or     $s5, $v0, $zero
/* 0A4C */ beqz   $t7, .LA5C
/* 0A50 */ nop
/* 0A54 */ b      .L1150
/* 0A58 */ or     $v0, $zero, $zero
.LA5C:
/* 0A5C */ lw     $t9, GOT_D_8008CA24($gp)
/* 0A60 */ addiu  $t8, $zero, 0x1
/* 0A64 */ sw     $t8, 0x10($sp)
/* 0A68 */ lw     $t9, 0x4($t9)
/* 0A6C */ lw     $a2, GOT_bss($gp)
/* 0A70 */ or     $a0, $s2, $zero
/* 0A74 */ lw     $t0, 0x0($t9)
/* 0A78 */ or     $a1, $s0, $zero
/* 0A7C */ addiu  $a3, $zero, 0x1
/* 0A80 */ lw     $t9, 0x14($t0)
/* 0A84 */ addiu  $a2, $a2, %lo(bss_C8)
/* 0A88 */ jalr   $t9
/* 0A8C */ nop
/* 0A90 */ lbu    $v1, 0x98($s0)
/* 0A94 */ lw     $gp, 0x38($sp)
/* 0A98 */ or     $a0, $zero, $zero
/* 0A9C */ blezl  $v1, .LF54
/* 0AA0 */ lh     $t1, 0xB4($s2)
/* 0AA4 */ lw     $s1, GOT_data($gp)
/* 0AA8 */ or     $s4, $s0, $zero
/* 0AAC */ lw     $s6, GOT_gDLL_gameplay($gp)
/* 0AB0 */ addiu  $s1, $s1, %lo(data_B0)
/* 0AB4 */ lbu    $t1, 0x8E($s4)
.LAB8:
/* 0AB8 */ addiu  $t2, $t1, -0x1
/* 0ABC */ sltiu  $at, $t2, 0x14
/* 0AC0 */ beql   $at, $zero, .LF40
/* 0AC4 */ addu   $v0, $v1, $s0
/* 0AC8 */ lw     $at, GOT_ro($gp)
/* 0ACC */ sll    $t2, $t2, 2
/* 0AD0 */ addu   $at, $at, $t2
/* 0AD4 */ lw     $t2, %lo(jtbl_0)($at)
/* 0AD8 */ addu   $t2, $t2, $gp
/* 0ADC */ jr     $t2
/* 0AE0 */ nop
.LAE4:
/* 0AE4 */ lw     $t3, GOT_gDLL_partfx_old($gp)
/* 0AE8 */ or     $a0, $zero, $zero
/* 0AEC */ lw     $t3, 0x0($t3)
/* 0AF0 */ lw     $t4, 0x0($t3)
/* 0AF4 */ lw     $t9, 0xC($t4)  # gDLL_partfx_old[2]
/* 0AF8 */ jalr   $t9
/* 0AFC */ nop
/* 0B00 */ lw     $gp, 0x38($sp)
/* 0B04 */ addiu  $a0, $zero, 0x1DE
/* 0B08 */ addiu  $a1, $zero, 0x1
/* 0B0C */ lw     $t9, GOT_bitTableSet($gp)
/* 0B10 */ jalr   $t9
/* 0B14 */ nop
/* 0B18 */ lbu    $v1, 0x98($s0)
/* 0B1C */ lw     $gp, 0x38($sp)
/* 0B20 */ b      .LF40
/* 0B24 */ addu   $v0, $v1, $s0
.LB28:
/* 0B28 */ addiu  $t5, $zero, 0x1
/* 0B2C */ sh     $t5, 0x3B6($s3)
/* 0B30 */ lbu    $t6, 0xAF($s2)
/* 0B34 */ or     $a0, $s5, $zero
/* 0B38 */ addiu  $a1, $zero, 0x1
/* 0B3C */ andi   $t7, $t6, 0xFFF7
/* 0B40 */ sb     $t7, 0xAF($s2)
/* 0B44 */ lw     $t8, 0x68($s5)
/* 0B48 */ lw     $t0, 0x0($t8)
/* 0B4C */ lw     $t9, 0xF8($t0)
/* 0B50 */ jalr   $t9
/* 0B54 */ nop
/* 0B58 */ lw     $gp, 0x38($sp)
/* 0B5C */ addiu  $a0, $zero, 0x1
/* 0B60 */ lw     $t1, GOT_gDLL_camcontrol($gp)
/* 0B64 */ lw     $t1, 0x0($t1)
/* 0B68 */ lw     $t2, 0x0($t1)
/* 0B6C */ lw     $t9, 0x44($t2)  # gDLL_camcontrol[16]
/* 0B70 */ jalr   $t9
/* 0B74 */ nop
/* 0B78 */ lbu    $t3, 0xAF($s2)
/* 0B7C */ lw     $gp, 0x38($sp)
/* 0B80 */ addiu  $a0, $zero, 0x1C
/* 0B84 */ ori    $t4, $t3, 0x80
/* 0B88 */ sb     $t4, 0xAF($s2)
/* 0B8C */ lw     $t5, 0x0($s6)
/* 0B90 */ or     $a1, $zero, $zero
/* 0B94 */ or     $a2, $zero, $zero
/* 0B98 */ lw     $t6, 0x0($t5)
/* 0B9C */ lw     $t9, 0x50($t6)  # gDLL_gameplay[19]
/* 0BA0 */ jalr   $t9
/* 0BA4 */ nop
/* 0BA8 */ lbu    $v1, 0x98($s0)
/* 0BAC */ lw     $gp, 0x38($sp)
/* 0BB0 */ b      .LF40
/* 0BB4 */ addu   $v0, $v1, $s0
.LBB8:
/* 0BB8 */ lw     $t7, 0x0($s6)
/* 0BBC */ addiu  $a0, $zero, 0x1C
/* 0BC0 */ addiu  $a1, $zero, 0x2
/* 0BC4 */ lw     $t8, 0x0($t7)
/* 0BC8 */ addiu  $a2, $zero, 0x1
/* 0BCC */ lw     $t9, 0x50($t8)  # gDLL_gameplay[19]
/* 0BD0 */ jalr   $t9
/* 0BD4 */ nop
/* 0BD8 */ lbu    $v1, 0x98($s0)
/* 0BDC */ lw     $gp, 0x38($sp)
/* 0BE0 */ b      .LF40
/* 0BE4 */ addu   $v0, $v1, $s0
.LBE8:
/* 0BE8 */ lw     $t0, 0x0($s6)
/* 0BEC */ addiu  $a0, $zero, 0x1C
/* 0BF0 */ addiu  $a1, $zero, 0x2
/* 0BF4 */ lw     $t1, 0x0($t0)
/* 0BF8 */ or     $a2, $zero, $zero
/* 0BFC */ lw     $t9, 0x50($t1)  # gDLL_gameplay[19]
/* 0C00 */ jalr   $t9
/* 0C04 */ nop
/* 0C08 */ lbu    $v1, 0x98($s0)
/* 0C0C */ lw     $gp, 0x38($sp)
/* 0C10 */ b      .LF40
/* 0C14 */ addu   $v0, $v1, $s0
.LC18:
/* 0C18 */ lw     $t2, 0x0($s1)
/* 0C1C */ lui    $at, 0x4
/* 0C20 */ ori    $at, $at, 0x4
/* 0C24 */ or     $t3, $t2, $at
/* 0C28 */ sw     $t3, 0x0($s1)
/* 0C2C */ lbu    $v1, 0x98($s0)
/* 0C30 */ b      .LF40
/* 0C34 */ addu   $v0, $v1, $s0
.LC38:
/* 0C38 */ lw     $t4, 0x0($s1)
/* 0C3C */ ori    $t5, $t4, 0x2
/* 0C40 */ sw     $t5, 0x0($s1)
/* 0C44 */ lbu    $v1, 0x98($s0)
/* 0C48 */ b      .LF40
/* 0C4C */ addu   $v0, $v1, $s0
.LC50:
/* 0C50 */ lw     $t9, GOT_objGetPlayer($gp)
/* 0C54 */ jalr   $t9
/* 0C58 */ nop
/* 0C5C */ lw     $gp, 0x38($sp)
/* 0C60 */ or     $a0, $s2, $zero
/* 0C64 */ or     $a1, $v0, $zero
/* 0C68 */ lw     $t9, GOT_envLightFxStart($gp)
/* 0C6C */ addiu  $a2, $zero, 0xF1
/* 0C70 */ or     $a3, $zero, $zero
/* 0C74 */ sw     $zero, 0x10($sp)
/* 0C78 */ jalr   $t9
/* 0C7C */ sw     $zero, 0x14($sp)
/* 0C80 */ lw     $gp, 0x38($sp)
/* 0C84 */ addiu  $a0, $zero, 0x20C
/* 0C88 */ lw     $t9, GOT_bitTableGet($gp)
/* 0C8C */ jalr   $t9
/* 0C90 */ nop
/* 0C94 */ sltiu  $at, $v0, 0x3
/* 0C98 */ bnez   $at, .LCD4
/* 0C9C */ lw     $gp, 0x38($sp)
/* 0CA0 */ lw     $t6, GOT_gDLL_amseq2($gp)
/* 0CA4 */ sw     $zero, 0x10($sp)
/* 0CA8 */ or     $a0, $s2, $zero
/* 0CAC */ lw     $t6, 0x0($t6)
/* 0CB0 */ addiu  $a1, $zero, 0x76
/* 0CB4 */ or     $a2, $zero, $zero
/* 0CB8 */ lw     $t7, 0x0($t6)
/* 0CBC */ or     $a3, $zero, $zero
/* 0CC0 */ lw     $t9, 0x4($t7)  # gDLL_amseq2[0]
/* 0CC4 */ jalr   $t9
/* 0CC8 */ nop
/* 0CCC */ b      .LD04
/* 0CD0 */ lw     $gp, 0x38($sp)
.LCD4:
/* 0CD4 */ lw     $t8, GOT_gDLL_amseq2($gp)
/* 0CD8 */ sw     $zero, 0x10($sp)
/* 0CDC */ or     $a0, $s2, $zero
/* 0CE0 */ lw     $t8, 0x0($t8)
/* 0CE4 */ addiu  $a1, $zero, 0x67
/* 0CE8 */ or     $a2, $zero, $zero
/* 0CEC */ lw     $t0, 0x0($t8)
/* 0CF0 */ or     $a3, $zero, $zero
/* 0CF4 */ lw     $t9, 0x4($t0)  # gDLL_amseq2[0]
/* 0CF8 */ jalr   $t9
/* 0CFC */ nop
/* 0D00 */ lw     $gp, 0x38($sp)
.LD04:
/* 0D04 */ lbu    $v1, 0x98($s0)
/* 0D08 */ b      .LF40
/* 0D0C */ addu   $v0, $v1, $s0
.LD10:
/* 0D10 */ lw     $t1, 0x0($s1)
/* 0D14 */ ori    $t2, $t1, 0x40
/* 0D18 */ sw     $t2, 0x0($s1)
/* 0D1C */ lbu    $v1, 0x98($s0)
/* 0D20 */ b      .LF40
/* 0D24 */ addu   $v0, $v1, $s0
.LD28:
/* 0D28 */ lw     $t3, 0x0($s1)
/* 0D2C */ addiu  $at, $zero, -0x41
/* 0D30 */ and    $t4, $t3, $at
/* 0D34 */ sw     $t4, 0x0($s1)
/* 0D38 */ lbu    $v1, 0x98($s0)
/* 0D3C */ b      .LF40
/* 0D40 */ addu   $v0, $v1, $s0
.LD44:
/* 0D44 */ lw     $t5, 0x0($s1)
/* 0D48 */ ori    $t6, $t5, 0x80
/* 0D4C */ sw     $t6, 0x0($s1)
/* 0D50 */ lbu    $v1, 0x98($s0)
/* 0D54 */ b      .LF40
/* 0D58 */ addu   $v0, $v1, $s0
.LD5C:
/* 0D5C */ lw     $t7, 0x0($s1)
/* 0D60 */ addiu  $at, $zero, -0x81
/* 0D64 */ and    $t8, $t7, $at
/* 0D68 */ sw     $t8, 0x0($s1)
/* 0D6C */ lbu    $v1, 0x98($s0)
/* 0D70 */ b      .LF40
/* 0D74 */ addu   $v0, $v1, $s0
.LD78:
/* 0D78 */ lw     $t0, 0x0($s1)
/* 0D7C */ ori    $t9, $t0, 0x100
/* 0D80 */ sw     $t9, 0x0($s1)
/* 0D84 */ lbu    $v1, 0x98($s0)
/* 0D88 */ b      .LF40
/* 0D8C */ addu   $v0, $v1, $s0
.LD90:
/* 0D90 */ lw     $t1, 0x0($s1)
/* 0D94 */ addiu  $at, $zero, -0x101
/* 0D98 */ and    $t2, $t1, $at
/* 0D9C */ sw     $t2, 0x0($s1)
/* 0DA0 */ lbu    $v1, 0x98($s0)
/* 0DA4 */ b      .LF40
/* 0DA8 */ addu   $v0, $v1, $s0
.LDAC:
/* 0DAC */ lw     $t3, 0x0($s1)
/* 0DB0 */ ori    $t4, $t3, 0x2009
/* 0DB4 */ sw     $t4, 0x0($s1)
/* 0DB8 */ lbu    $v1, 0x98($s0)
/* 0DBC */ b      .LF40
/* 0DC0 */ addu   $v0, $v1, $s0
.LDC4:
/* 0DC4 */ lw     $t5, 0x0($s1)
/* 0DC8 */ ori    $t6, $t5, 0x8021
/* 0DCC */ sw     $t6, 0x0($s1)
/* 0DD0 */ lbu    $v1, 0x98($s0)
/* 0DD4 */ b      .LF40
/* 0DD8 */ addu   $v0, $v1, $s0
.LDDC:
/* 0DDC */ addiu  $t7, $zero, 0x4
/* 0DE0 */ sh     $t7, 0x3B6($s3)
/* 0DE4 */ addiu  $t8, $zero, 0x1
/* 0DE8 */ sw     $t8, 0xDC($s2)
/* 0DEC */ sw     $zero, 0x2C8($s3)
/* 0DF0 */ sb     $zero, 0x25B($s3)
/* 0DF4 */ sb     $zero, 0x33D($s3)
/* 0DF8 */ lw     $t9, GOT_objHitsOff($gp)
/* 0DFC */ or     $a0, $s2, $zero
/* 0E00 */ jalr   $t9
/* 0E04 */ nop
/* 0E08 */ lbu    $t0, 0xAF($s2)
/* 0E0C */ lw     $gp, 0x38($sp)
/* 0E10 */ or     $a0, $s5, $zero
/* 0E14 */ ori    $t9, $t0, 0x8
/* 0E18 */ sb     $t9, 0xAF($s2)
/* 0E1C */ lw     $t1, 0x68($s5)
/* 0E20 */ or     $a1, $zero, $zero
/* 0E24 */ lw     $t2, 0x0($t1)
/* 0E28 */ lw     $t9, 0xF8($t2)
/* 0E2C */ jalr   $t9
/* 0E30 */ nop
/* 0E34 */ lw     $gp, 0x38($sp)
/* 0E38 */ or     $a0, $zero, $zero
/* 0E3C */ lw     $t3, GOT_gDLL_camcontrol($gp)
/* 0E40 */ lw     $t3, 0x0($t3)
/* 0E44 */ lw     $t4, 0x0($t3)
/* 0E48 */ lw     $t9, 0x44($t4)  # gDLL_camcontrol[16]
/* 0E4C */ jalr   $t9
/* 0E50 */ nop
/* 0E54 */ lbu    $t5, 0xAF($s2)
/* 0E58 */ lw     $t7, 0x4C($s2)
/* 0E5C */ lw     $gp, 0x38($sp)
/* 0E60 */ andi   $t6, $t5, 0xFF7F
/* 0E64 */ bnez   $t7, .LE80
/* 0E68 */ sb     $t6, 0xAF($s2)
/* 0E6C */ lw     $t9, GOT_objFreeObject($gp)
/* 0E70 */ or     $a0, $s2, $zero
/* 0E74 */ jalr   $t9
/* 0E78 */ nop
/* 0E7C */ lw     $gp, 0x38($sp)
.LE80:
/* 0E80 */ lw     $t9, GOT_objGetPlayer($gp)
/* 0E84 */ jalr   $t9
/* 0E88 */ nop
/* 0E8C */ lw     $gp, 0x38($sp)
/* 0E90 */ or     $a0, $v0, $zero
/* 0E94 */ lui    $a1, 0xE
/* 0E98 */ lw     $t9, GOT_objSendMessage($gp)
/* 0E9C */ or     $a2, $s2, $zero
/* 0EA0 */ or     $a3, $zero, $zero
/* 0EA4 */ jalr   $t9
/* 0EA8 */ nop
/* 0EAC */ lw     $gp, 0x38($sp)
/* 0EB0 */ lh     $a0, 0x39E($s3)
/* 0EB4 */ or     $a1, $zero, $zero
/* 0EB8 */ lw     $t9, GOT_bitTableSet($gp)
/* 0EBC */ jalr   $t9
/* 0EC0 */ nop
/* 0EC4 */ lw     $gp, 0x38($sp)
/* 0EC8 */ lh     $a0, 0x39C($s3)
/* 0ECC */ addiu  $a1, $zero, 0x1
/* 0ED0 */ lw     $t9, GOT_bitTableSet($gp)
/* 0ED4 */ jalr   $t9
/* 0ED8 */ nop
/* 0EDC */ lw     $gp, 0x38($sp)
/* 0EE0 */ addiu  $a0, $zero, 0x210
/* 0EE4 */ addiu  $a1, $zero, 0x1
/* 0EE8 */ lw     $t9, GOT_bitTableSet($gp)
/* 0EEC */ jalr   $t9
/* 0EF0 */ nop
/* 0EF4 */ lbu    $v1, 0x98($s0)
/* 0EF8 */ lw     $gp, 0x38($sp)
/* 0EFC */ b      .LF40
/* 0F00 */ addu   $v0, $v1, $s0
.LF04:
/* 0F04 */ lw     $t8, GOT_gDLL_animseq($gp)
/* 0F08 */ addiu  $a0, $zero, 0x5B
/* 0F0C */ addiu  $a1, $zero, 0x4
/* 0F10 */ lw     $t8, 0x0($t8)
/* 0F14 */ or     $a2, $s2, $zero
/* 0F18 */ addiu  $a3, $zero, 0x3C
/* 0F1C */ lw     $t0, 0x0($t8)
/* 0F20 */ lw     $t9, 0x50($t0)  # gDLL_animseq[19]
/* 0F24 */ jalr   $t9
/* 0F28 */ nop
/* 0F2C */ lbu    $v1, 0x98($s0)
/* 0F30 */ lw     $gp, 0x38($sp)
/* 0F34 */ b      .LF40
/* 0F38 */ addu   $v0, $v1, $s0
.LF3C:
/* 0F3C */ addu   $v0, $v1, $s0
.LF40:
/* 0F40 */ addiu  $s4, $s4, 0x1
/* 0F44 */ sltu   $at, $s4, $v0
/* 0F48 */ bnel   $at, $zero, .LAB8
/* 0F4C */ lbu    $t1, 0x8E($s4)
/* 0F50 */ lh     $t1, 0xB4($s2)
.LF54:
/* 0F54 */ addiu  $s4, $zero, -0x1
/* 0F58 */ beq    $s4, $t1, .L1108
/* 0F5C */ nop
/* 0F60 */ lw     $s1, GOT_gDLL_baddiecontrol($gp)
/* 0F64 */ or     $a0, $s2, $zero
/* 0F68 */ or     $a1, $s3, $zero
/* 0F6C */ lw     $t2, 0x0($s1)
/* 0F70 */ addiu  $a2, $zero, 0x1
/* 0F74 */ lw     $t3, 0x0($t2)
/* 0F78 */ lw     $t9, 0x30($t3)  # gDLL_baddiecontrol[11]
/* 0F7C */ jalr   $t9
/* 0F80 */ nop
/* 0F84 */ bnez   $v0, .LF94
/* 0F88 */ lw     $gp, 0x38($sp)
/* 0F8C */ b      .L1150
/* 0F90 */ addiu  $v0, $zero, 0x1
.LF94:
/* 0F94 */ lw     $t9, GOT_text($gp)
/* 0F98 */ or     $a0, $s2, $zero
/* 0F9C */ or     $a1, $s3, $zero
/* 0FA0 */ addiu  $t9, $t9, %lo(DIM_Boss_updateHeldObject)
/* 0FA4 */ jalr   $t9
/* 0FA8 */ or     $a2, $s3, $zero
/* 0FAC */ lh     $a0, 0x3A0($s3)
/* 0FB0 */ lw     $gp, 0x38($sp)
/* 0FB4 */ beql   $s4, $a0, .L1000
/* 0FB8 */ lbu    $v0, 0x3B4($s3)
/* 0FBC */ lw     $t9, GOT_bitTableGet($gp)
/* 0FC0 */ jalr   $t9
/* 0FC4 */ nop
/* 0FC8 */ beqz   $v0, .LFFC
/* 0FCC */ lw     $gp, 0x38($sp)
/* 0FD0 */ lw     $t5, GOT_gDLL_animseq($gp)
/* 0FD4 */ lw     $t4, 0x44($sp)
/* 0FD8 */ or     $a0, $s0, $zero
/* 0FDC */ lw     $t5, 0x0($t5)
/* 0FE0 */ lh     $a1, 0x2C($t4)
/* 0FE4 */ lw     $t6, 0x0($t5)
/* 0FE8 */ lw     $t9, 0x58($t6)  # gDLL_animseq[21]
/* 0FEC */ jalr   $t9
/* 0FF0 */ nop
/* 0FF4 */ lw     $gp, 0x38($sp)
/* 0FF8 */ sh     $s4, 0x3A0($s3)
.LFFC:
/* 0FFC */ lbu    $v0, 0x3B4($s3)
.L1000:
/* 1000 */ addiu  $at, $zero, 0x1
/* 1004 */ beqz   $v0, .L1108
/* 1008 */ nop
/* 100C */ beq    $v0, $at, .L10A0
/* 1010 */ addiu  $at, $zero, 0x2
/* 1014 */ bne    $v0, $at, .L1108
/* 1018 */ or     $a0, $s2, $zero
/* 101C */ lw     $t9, GOT_text($gp)
/* 1020 */ sh     $zero, 0x7A($s0)
/* 1024 */ or     $a1, $s0, $zero
/* 1028 */ addiu  $t9, $t9, %lo(DIM_Boss_fight)
/* 102C */ or     $a2, $s3, $zero
/* 1030 */ jalr   $t9
/* 1034 */ or     $a3, $s3, $zero
/* 1038 */ lbu    $t7, 0x3B4($s3)
/* 103C */ addiu  $at, $zero, 0x1
/* 1040 */ lw     $gp, 0x38($sp)
/* 1044 */ bne    $t7, $at, .L1108
/* 1048 */ nop
/* 104C */ lw     $t1, GOT_gDLL_objfsa($gp)
/* 1050 */ lw     $t8, GOT_bss($gp)
/* 1054 */ lw     $t0, GOT_bss($gp)
/* 1058 */ sh     $zero, 0x268($s3)
/* 105C */ lw     $t1, 0x0($t1)
/* 1060 */ addiu  $t8, $t8, %lo(bss_80)
/* 1064 */ addiu  $t0, $t0, %lo(bss_B0)
/* 1068 */ sw     $t0, 0x14($sp)
/* 106C */ sw     $t8, 0x10($sp)
/* 1070 */ lw     $t2, 0x0($t1)
/* 1074 */ lui    $at, 0x3F80
/* 1078 */ mtc1   $at, $f0
/* 107C */ lw     $t9, 0x8($t2)  # gDLL_objfsa[1]
/* 1080 */ or     $a0, $s2, $zero
/* 1084 */ mfc1   $a2, $f0
/* 1088 */ mfc1   $a3, $f0
/* 108C */ jalr   $t9
/* 1090 */ or     $a1, $s3, $zero
/* 1094 */ lw     $gp, 0x38($sp)
/* 1098 */ b      .L1108
/* 109C */ sb     $zero, 0x62($s0)
.L10A0:
/* 10A0 */ lw     $t3, GOT_bss($gp)
/* 10A4 */ lw     $t4, 0x0($s1)
/* 10A8 */ sw     $zero, 0x14($sp)
/* 10AC */ addiu  $t3, $t3, %lo(bss_B0)
/* 10B0 */ sw     $t3, 0x10($sp)
/* 10B4 */ lw     $t5, 0x0($t4)
/* 10B8 */ lw     $a3, GOT_bss($gp)
/* 10BC */ or     $a0, $s2, $zero
/* 10C0 */ lw     $t9, 0x34($t5)  # gDLL_baddiecontrol[12]
/* 10C4 */ or     $a1, $s0, $zero
/* 10C8 */ or     $a2, $s3, $zero
/* 10CC */ jalr   $t9
/* 10D0 */ addiu  $a3, $a3, %lo(bss_80)
/* 10D4 */ beqz   $v0, .L1108
/* 10D8 */ lw     $gp, 0x38($sp)
/* 10DC */ lw     $t6, 0x0($s1)
/* 10E0 */ lui    $a2, 0x3E2E
/* 10E4 */ ori    $a2, $a2, 0x147B
/* 10E8 */ lw     $t7, 0x0($t6)
/* 10EC */ or     $a0, $s2, $zero
/* 10F0 */ or     $a1, $s3, $zero
/* 10F4 */ lw     $t9, 0x2C($t7)  # gDLL_baddiecontrol[10]
/* 10F8 */ addiu  $a3, $zero, 0x1
/* 10FC */ jalr   $t9
/* 1100 */ nop
/* 1104 */ lw     $gp, 0x38($sp)
.L1108:
/* 1108 */ lw     $t9, GOT_text($gp)
/* 110C */ or     $a0, $s2, $zero
/* 1110 */ or     $a1, $s3, $zero
/* 1114 */ addiu  $t9, $t9, %lo(DIM_Boss_updateEffects)
/* 1118 */ jalr   $t9
/* 111C */ nop
/* 1120 */ lh     $t8, 0xB4($s2)
/* 1124 */ lw     $gp, 0x38($sp)
/* 1128 */ bnel   $s4, $t8, .L1148
/* 112C */ lbu    $v0, 0x3B4($s3)
/* 1130 */ lhu    $t0, 0x3B2($s3)
/* 1134 */ or     $v0, $zero, $zero
/* 1138 */ ori    $t1, $t0, 0x2
/* 113C */ b      .L1150
/* 1140 */ sh     $t1, 0x3B2($s3)
/* 1144 */ lbu    $v0, 0x3B4($s3)
.L1148:
/* 1148 */ sltu   $t2, $zero, $v0
/* 114C */ or     $v0, $t2, $zero
.L1150:
/* 1150 */ lw     $ra, 0x3C($sp)
/* 1154 */ lw     $s0, 0x1C($sp)
/* 1158 */ lw     $s1, 0x20($sp)
/* 115C */ lw     $s2, 0x24($sp)
/* 1160 */ lw     $s3, 0x28($sp)
/* 1164 */ lw     $s4, 0x2C($sp)
/* 1168 */ lw     $s5, 0x30($sp)
/* 116C */ lw     $s6, 0x34($sp)
/* 1170 */ jr     $ra
/* 1174 */ addiu  $sp, $sp, 0x50

# copies its parent field 0x30 to the object it holds (0xC8)
glabel DIM_Boss_updateHeldObject
/* 1178 */ sw     $a1, 0x4($sp)
/* 117C */ sw     $a2, 0x8($sp)
/* 1180 */ lw     $v0, 0xC8($a0)
/* 1184 */ beqz   $v0, .L1194
/* 1188 */ nop
/* 118C */ lw     $t6, 0x30($a0)
/* 1190 */ sw     $t6, 0x30($v0)
.L1194:
/* 1194 */ jr     $ra
/* 1198 */ nop

# per frame during the fight: weak-spot light timer, target messages, both state machines
glabel DIM_Boss_fight
/* 119C */ lui    $gp, 0x0
/* 11A0 */ ori    $gp, $gp, 0x0
/* 11A4 */ nop
/* 11A8 */ addiu  $sp, $sp, -0x50
/* 11AC */ sw     $s2, 0x2C($sp)
/* 11B0 */ sw     $s1, 0x28($sp)
/* 11B4 */ or     $s1, $a0, $zero
/* 11B8 */ or     $s2, $a2, $zero
/* 11BC */ sw     $ra, 0x34($sp)
/* 11C0 */ sw     $gp, 0x30($sp)
/* 11C4 */ sw     $s0, 0x24($sp)
/* 11C8 */ sw     $a1, 0x54($sp)
/* 11CC */ sw     $a3, 0x5C($sp)
/* 11D0 */ lw     $t9, GOT_objGetSidekick($gp)
/* 11D4 */ lw     $s0, 0x3F4($s2)
/* 11D8 */ jalr   $t9
/* 11DC */ nop
/* 11E0 */ lw     $gp, 0x30($sp)
/* 11E4 */ sw     $v0, 0x40($sp)
/* 11E8 */ or     $a0, $s1, $zero
/* 11EC */ lw     $t9, GOT_objHitsOn($gp)
/* 11F0 */ jalr   $t9
/* 11F4 */ nop
/* 11F8 */ lw     $gp, 0x30($sp)
/* 11FC */ lw     $a1, 0x5C($sp)
/* 1200 */ addiu  $t6, $zero, 0x1
/* 1204 */ lw     $t7, GOT_gDLL_baddiecontrol($gp)
/* 1208 */ sb     $t6, 0x25B($a1)
/* 120C */ lui    $a2, 0x3E2E
/* 1210 */ lw     $t7, 0x0($t7)
/* 1214 */ ori    $a2, $a2, 0x147B
/* 1218 */ or     $a0, $s1, $zero
/* 121C */ lw     $t8, 0x0($t7)
/* 1220 */ addiu  $a3, $zero, 0x1
/* 1224 */ lw     $t9, 0x2C($t8)  # gDLL_baddiecontrol[10]
/* 1228 */ jalr   $t9
/* 122C */ nop
/* 1230 */ lw     $gp, 0x30($sp)
/* 1234 */ lh     $a3, 0x39E($s2)
/* 1238 */ addiu  $t0, $s2, 0x3B4
/* 123C */ lw     $t1, GOT_gDLL_baddiecontrol($gp)
/* 1240 */ sw     $t0, 0x10($sp)
/* 1244 */ sw     $zero, 0x1C($sp)
/* 1248 */ lw     $t1, 0x0($t1)
/* 124C */ sw     $zero, 0x18($sp)
/* 1250 */ sw     $zero, 0x14($sp)
/* 1254 */ lw     $t2, 0x0($t1)
/* 1258 */ or     $a0, $s1, $zero
/* 125C */ lw     $a1, 0x5C($sp)
/* 1260 */ lw     $t9, 0x54($t2)  # gDLL_baddiecontrol[20]
/* 1264 */ addiu  $a2, $s2, 0x34C
/* 1268 */ jalr   $t9
/* 126C */ nop
/* 1270 */ lw     $a3, 0x40($sp)
/* 1274 */ lw     $gp, 0x30($sp)
/* 1278 */ beqz   $a3, .L1340
/* 127C */ nop
/* 1280 */ lw     $v0, 0x0($s0)
/* 1284 */ beql   $v0, $zero, .L12E0
/* 1288 */ lh     $t1, 0x3B6($s2)
/* 128C */ lw     $t3, GOT_D_8008C950($gp)
/* 1290 */ lbu    $t3, 0x0($t3)
/* 1294 */ addu   $t4, $v0, $t3
/* 1298 */ slti   $at, $t4, 0x320
/* 129C */ bnez   $at, .L1340
/* 12A0 */ sw     $t4, 0x0($s0)
/* 12A4 */ lhu    $t6, 0x3B2($s2)
/* 12A8 */ or     $a0, $a3, $zero
/* 12AC */ or     $a1, $zero, $zero
/* 12B0 */ andi   $t7, $t6, 0xFFFB
/* 12B4 */ sh     $t7, 0x3B2($s2)
/* 12B8 */ sw     $zero, 0x0($s0)
/* 12BC */ lw     $t8, 0x68($a3)
/* 12C0 */ or     $a2, $zero, $zero
/* 12C4 */ lw     $t0, 0x0($t8)
/* 12C8 */ lw     $t9, 0x58($t0)
/* 12CC */ jalr   $t9
/* 12D0 */ nop
/* 12D4 */ b      .L1340
/* 12D8 */ lw     $gp, 0x30($sp)
/* 12DC */ lh     $t1, 0x3B6($s2)
.L12E0:
/* 12E0 */ addiu  $at, $zero, 0x1
/* 12E4 */ bne    $t1, $at, .L1340
/* 12E8 */ nop
/* 12EC */ lw     $t2, 0x68($a3)
/* 12F0 */ or     $a0, $a3, $zero
/* 12F4 */ lw     $t3, 0x0($t2)
/* 12F8 */ lw     $t9, 0x64($t3)
/* 12FC */ jalr   $t9
/* 1300 */ nop
/* 1304 */ beqz   $v0, .L1340
/* 1308 */ lw     $gp, 0x30($sp)
/* 130C */ lhu    $t4, 0x3B2($s2)
/* 1310 */ lw     $t9, GOT_text($gp)
/* 1314 */ addiu  $t6, $zero, 0x1
/* 1318 */ ori    $t5, $t4, 0x4
/* 131C */ sh     $t5, 0x3B2($s2)
/* 1320 */ sw     $t6, 0x0($s0)
/* 1324 */ addiu  $t9, $t9, %lo(DIM_Boss_createLight)
/* 1328 */ lw     $a3, 0x14($s1)
/* 132C */ lw     $a2, 0x10($s1)
/* 1330 */ lw     $a1, 0xC($s1)
/* 1334 */ jalr   $t9
/* 1338 */ or     $a0, $s1, $zero
/* 133C */ lw     $gp, 0x30($sp)
.L1340:
/* 1340 */ lw     $v1, GOT_data($gp)
/* 1344 */ lui    $at, 0xFFFD
/* 1348 */ ori    $at, $at, 0xFFFF
/* 134C */ addiu  $v1, $v1, %lo(data_B0)
/* 1350 */ lw     $v0, 0x0($v1)
/* 1354 */ lw     $a3, 0x40($sp)
/* 1358 */ sll    $t7, $v0, 14
/* 135C */ bgez   $t7, .L1390
/* 1360 */ and    $t8, $v0, $at
/* 1364 */ lw     $t9, GOT_text($gp)
/* 1368 */ sw     $t8, 0x0($v1)
/* 136C */ lw     $s0, 0x3F4($s2)
/* 1370 */ addiu  $t9, $t9, %lo(DIM_Boss_spit)
/* 1374 */ addiu  $a0, $s0, 0xC
/* 1378 */ jalr   $t9
/* 137C */ addiu  $a1, $s0, 0x6C
/* 1380 */ lw     $gp, 0x30($sp)
/* 1384 */ lw     $a3, 0x40($sp)
/* 1388 */ lw     $v1, GOT_data($gp)
/* 138C */ addiu  $v1, $v1, %lo(data_B0)
.L1390:
/* 1390 */ lhu    $t0, 0x3B2($s2)
/* 1394 */ andi   $t1, $t0, 0x4
/* 1398 */ beql   $t1, $zero, .L13B4
/* 139C */ lw     $a0, 0x8($s0)
/* 13A0 */ lw     $t2, 0x0($v1)
/* 13A4 */ ori    $t3, $t2, 0x8
/* 13A8 */ b      .L13D4
/* 13AC */ sw     $t3, 0x0($v1)
/* 13B0 */ lw     $a0, 0x8($s0)
.L13B4:
/* 13B4 */ beql   $a0, $zero, .L13D8
/* 13B8 */ lh     $t9, 0x3B6($s2)
/* 13BC */ lw     $t9, GOT_objFreeObject($gp)
/* 13C0 */ jalr   $t9
/* 13C4 */ nop
/* 13C8 */ lw     $gp, 0x30($sp)
/* 13CC */ sw     $zero, 0x8($s0)
/* 13D0 */ lw     $a3, 0x40($sp)
.L13D4:
/* 13D4 */ lh     $t9, 0x3B6($s2)
.L13D8:
/* 13D8 */ addiu  $at, $zero, 0x1
/* 13DC */ bnel   $t9, $at, .L1480
/* 13E0 */ addiu  $t3, $zero, 0x2
/* 13E4 */ lw     $t4, 0x68($a3)
/* 13E8 */ or     $a0, $a3, $zero
/* 13EC */ addiu  $a1, $zero, 0x2
/* 13F0 */ lw     $t5, 0x0($t4)
/* 13F4 */ lw     $t9, 0x3C($t5)
/* 13F8 */ jalr   $t9
/* 13FC */ nop
/* 1400 */ lw     $gp, 0x30($sp)
/* 1404 */ lw     $t9, GOT_objGetPlayer($gp)
/* 1408 */ jalr   $t9
/* 140C */ nop
/* 1410 */ lw     $gp, 0x30($sp)
/* 1414 */ addiu  $t6, $sp, 0x4C
/* 1418 */ addiu  $t7, $sp, 0x4A
/* 141C */ lw     $t8, GOT_gDLL_baddiecontrol($gp)
/* 1420 */ sw     $t7, 0x14($sp)
/* 1424 */ sw     $t6, 0x10($sp)
/* 1428 */ lw     $t8, 0x0($t8)
/* 142C */ or     $a0, $s1, $zero
/* 1430 */ or     $a1, $v0, $zero
/* 1434 */ lw     $t0, 0x0($t8)
/* 1438 */ addiu  $a2, $zero, 0x8
/* 143C */ addiu  $a3, $sp, 0x4E
/* 1440 */ lw     $t9, 0x14($t0)  # gDLL_baddiecontrol[4]
/* 1444 */ jalr   $t9
/* 1448 */ nop
/* 144C */ lhu    $v0, 0x4E($sp)
/* 1450 */ addiu  $at, $zero, 0x3
/* 1454 */ lw     $gp, 0x30($sp)
/* 1458 */ beq    $v0, $at, .L146C
/* 145C */ addiu  $t1, $zero, 0x1
/* 1460 */ addiu  $at, $zero, 0x4
/* 1464 */ bne    $v0, $at, .L1474
/* 1468 */ addiu  $t2, $zero, 0x2
.L146C:
/* 146C */ b      .L1484
/* 1470 */ sb     $t1, 0xD4($s1)
.L1474:
/* 1474 */ b      .L1484
/* 1478 */ sb     $t2, 0xD4($s1)
/* 147C */ addiu  $t3, $zero, 0x2
.L1480:
/* 1480 */ sb     $t3, 0xD4($s1)
.L1484:
/* 1484 */ lw     $t4, 0xC0($s1)
/* 1488 */ lw     $t7, GOT_gDLL_objfsa($gp)
/* 148C */ lw     $t5, GOT_bss($gp)
/* 1490 */ lw     $t6, GOT_bss($gp)
/* 1494 */ sw     $t4, 0x3AC($s2)
/* 1498 */ sw     $zero, 0xC0($s1)
/* 149C */ lw     $t7, 0x0($t7)
/* 14A0 */ lw     $at, GOT_D_8008C958($gp)
/* 14A4 */ addiu  $t5, $t5, %lo(bss_80)
/* 14A8 */ addiu  $t6, $t6, %lo(bss_B0)
/* 14AC */ sw     $t6, 0x14($sp)
/* 14B0 */ sw     $t5, 0x10($sp)
/* 14B4 */ lw     $t8, 0x0($t7)
/* 14B8 */ lwc1   $f0, 0x0($at)
/* 14BC */ lw     $a1, 0x5C($sp)
/* 14C0 */ lw     $t9, 0x8($t8)  # gDLL_objfsa[1]
/* 14C4 */ mfc1   $a2, $f0
/* 14C8 */ mfc1   $a3, $f0
/* 14CC */ jalr   $t9
/* 14D0 */ or     $a0, $s1, $zero
/* 14D4 */ lw     $t0, 0x3AC($s2)
/* 14D8 */ lw     $gp, 0x30($sp)
/* 14DC */ sw     $t0, 0xC0($s1)
/* 14E0 */ lw     $ra, 0x34($sp)
/* 14E4 */ lw     $s0, 0x24($sp)
/* 14E8 */ lw     $s1, 0x28($sp)
/* 14EC */ lw     $s2, 0x2C($sp)
/* 14F0 */ jr     $ra
/* 14F4 */ addiu  $sp, $sp, 0x50

# checks if the hit counts in this phase, else sparks; takes a life, music by lives left, states 10/11
glabel DIM_Boss_handleHit
/* 14F8 */ lui    $gp, 0x0
/* 14FC */ ori    $gp, $gp, 0x0
/* 1500 */ nop
/* 1504 */ addiu  $sp, $sp, -0x78
/* 1508 */ sw     $s0, 0x2C($sp)
/* 150C */ or     $s0, $a0, $zero
/* 1510 */ sw     $ra, 0x34($sp)
/* 1514 */ sw     $gp, 0x30($sp)
/* 1518 */ sw     $a1, 0x7C($sp)
/* 151C */ lw     $t9, GOT_objGetPlayer($gp)
/* 1520 */ lw     $t6, 0xB8($s0)
/* 1524 */ jalr   $t9
/* 1528 */ sw     $t6, 0x74($sp)
/* 152C */ lw     $gp, 0x30($sp)
/* 1530 */ sw     $v0, 0x5C($sp)
/* 1534 */ addiu  $t7, $sp, 0x40
/* 1538 */ lw     $t8, GOT_data($gp)
/* 153C */ or     $a0, $s0, $zero
/* 1540 */ addiu  $a1, $sp, 0x64
/* 1544 */ addiu  $t8, $t8, %lo(data_E4)
/* 1548 */ lw     $at, 0x0($t8)
/* 154C */ lw     $t3, 0x4($t8)
/* 1550 */ addiu  $a2, $sp, 0x6C
/* 1554 */ sw     $at, 0x0($t7)
/* 1558 */ sw     $t3, 0x4($t7)
/* 155C */ lw     $t3, 0xC($t8)
/* 1560 */ lw     $at, 0x8($t8)
/* 1564 */ addiu  $a3, $sp, 0x68
/* 1568 */ sw     $t3, 0xC($t7)
/* 156C */ sw     $at, 0x8($t7)
/* 1570 */ lw     $t9, GOT_objGetHit($gp)
/* 1574 */ sb     $zero, 0x53($sp)
/* 1578 */ jalr   $t9
/* 157C */ nop
/* 1580 */ lw     $gp, 0x30($sp)
/* 1584 */ lbu    $v1, 0x53($sp)
/* 1588 */ beqz   $v0, .L1BB4
/* 158C */ sw     $v0, 0x70($sp)
/* 1590 */ lw     $a0, GOT_data($gp)
/* 1594 */ lw     $t6, 0x74($sp)
/* 1598 */ addiu  $at, $zero, -0x41
/* 159C */ addiu  $a0, $a0, %lo(data_B0)
/* 15A0 */ lw     $t4, 0x0($a0)
/* 15A4 */ and    $t5, $t4, $at
/* 15A8 */ sw     $t5, 0x0($a0)
/* 15AC */ lh     $v0, 0x3B6($t6)
/* 15B0 */ addiu  $at, $zero, 0x1
/* 15B4 */ andi   $t9, $t5, 0x8
/* 15B8 */ bnel   $v0, $at, .L15E0
/* 15BC */ addiu  $at, $zero, 0x2
/* 15C0 */ beqz   $t9, .L15D4
/* 15C4 */ lw     $t7, 0x6C($sp)
/* 15C8 */ addiu  $at, $zero, 0xA
/* 15CC */ beq    $t7, $at, .L1614
/* 15D0 */ nop
.L15D4:
/* 15D4 */ b      .L1614
/* 15D8 */ addiu  $v1, $zero, 0x1
/* 15DC */ addiu  $at, $zero, 0x2
.L15E0:
/* 15E0 */ bne    $v0, $at, .L1614
/* 15E4 */ lw     $t8, 0x6C($sp)
/* 15E8 */ addiu  $at, $zero, 0x1
/* 15EC */ bnel   $t8, $at, .L1614
/* 15F0 */ addiu  $v1, $zero, 0x1
/* 15F4 */ lw     $at, GOT_ro($gp)
/* 15F8 */ lwc1   $f4, 0x98($s0)
/* 15FC */ lwc1   $f6, %lo(ro_50)($at)
/* 1600 */ c.lt.s $f4, $f6
/* 1604 */ nop
/* 1608 */ bc1f   .L1614
/* 160C */ nop
/* 1610 */ addiu  $v1, $zero, 0x1
.L1614:
/* 1614 */ beqz   $v1, .L1800
/* 1618 */ lw     $t7, 0x7C($sp)
/* 161C */ lw     $t9, GOT_mathRnd($gp)
/* 1620 */ or     $a0, $zero, $zero
/* 1624 */ addiu  $a1, $zero, 0x1
/* 1628 */ jalr   $t9
/* 162C */ nop
/* 1630 */ lw     $gp, 0x30($sp)
/* 1634 */ sll    $t3, $v0, 2
/* 1638 */ or     $a0, $s0, $zero
/* 163C */ lw     $t4, GOT_data($gp)
/* 1640 */ lw     $t6, GOT_gDLL_amsfx($gp)
/* 1644 */ addiu  $a2, $zero, 0x7F
/* 1648 */ addiu  $t4, $t4, %lo(data_DC)
/* 164C */ addu   $t5, $t3, $t4
/* 1650 */ lhu    $a1, 0x2($t5)
/* 1654 */ lw     $t6, 0x0($t6)
/* 1658 */ sw     $zero, 0x18($sp)
/* 165C */ sw     $zero, 0x14($sp)
/* 1660 */ sw     $zero, 0x10($sp)
/* 1664 */ lw     $t2, 0x0($t6)
/* 1668 */ or     $a3, $zero, $zero
/* 166C */ lw     $t9, 0xC($t2)  # gDLL_amsfx[2]
/* 1670 */ jalr   $t9
/* 1674 */ nop
/* 1678 */ lb     $t8, 0xAD($s0)
/* 167C */ lw     $t7, 0x7C($s0)
/* 1680 */ lw     $gp, 0x30($sp)
/* 1684 */ sll    $t3, $t8, 2
/* 1688 */ addu   $t4, $t7, $t3
/* 168C */ lw     $t0, 0x0($t4)
/* 1690 */ lw     $t5, 0x6C($sp)
/* 1694 */ lw     $at, GOT_D_80092A70($gp)
/* 1698 */ lw     $t1, 0x24($t0)
/* 169C */ sll    $t6, $t5, 4
/* 16A0 */ lwc1   $f10, 0x0($at)
/* 16A4 */ addu   $v1, $t1, $t6
/* 16A8 */ lwc1   $f8, 0x4($v1)
/* 16AC */ lw     $at, GOT_bss($gp)
/* 16B0 */ lw     $t9, GOT_gDLL_partfx($gp)
/* 16B4 */ add.s  $f16, $f8, $f10
/* 16B8 */ addiu  $t2, $zero, -0x1
/* 16BC */ lw     $t9, 0x0($t9)
/* 16C0 */ lw     $a2, GOT_bss($gp)
/* 16C4 */ swc1   $f16, %lo(bss_C)($at)
/* 16C8 */ lwc1   $f18, 0x8($v1)
/* 16CC */ lw     $at, GOT_bss($gp)
/* 16D0 */ lui    $a3, 0x20
/* 16D4 */ ori    $a3, $a3, 0x1
/* 16D8 */ swc1   $f18, %lo(bss_10)($at)
/* 16DC */ lw     $at, GOT_D_80092A74($gp)
/* 16E0 */ lwc1   $f4, 0xC($v1)
/* 16E4 */ sw     $zero, 0x14($sp)
/* 16E8 */ lwc1   $f6, 0x0($at)
/* 16EC */ lw     $at, GOT_bss($gp)
/* 16F0 */ sw     $t2, 0x10($sp)
/* 16F4 */ add.s  $f8, $f4, $f6
/* 16F8 */ or     $a0, $s0, $zero
/* 16FC */ addiu  $a1, $zero, 0x328
/* 1700 */ addiu  $a2, $a2, %lo(bss_0)
/* 1704 */ swc1   $f8, %lo(bss_14)($at)
/* 1708 */ lw     $t8, 0x0($t9)
/* 170C */ lw     $t9, 0x8($t8)  # gDLL_partfx[1]
/* 1710 */ jalr   $t9
/* 1714 */ nop
/* 1718 */ lw     $gp, 0x30($sp)
/* 171C */ lwc1   $f16, 0x18($s0)
/* 1720 */ or     $a0, $zero, $zero
/* 1724 */ lw     $at, GOT_bss($gp)
/* 1728 */ lw     $t9, GOT_mathRnd($gp)
/* 172C */ addiu  $a1, $zero, 0x9B
/* 1730 */ lwc1   $f10, %lo(bss_C)($at)
/* 1734 */ sub.s  $f18, $f10, $f16
/* 1738 */ swc1   $f18, %lo(bss_C)($at)
/* 173C */ lw     $at, GOT_bss($gp)
/* 1740 */ lwc1   $f6, 0x1C($s0)
/* 1744 */ lwc1   $f4, %lo(bss_10)($at)
/* 1748 */ sub.s  $f8, $f4, $f6
/* 174C */ swc1   $f8, %lo(bss_10)($at)
/* 1750 */ lw     $at, GOT_bss($gp)
/* 1754 */ lwc1   $f16, 0x20($s0)
/* 1758 */ lwc1   $f10, %lo(bss_14)($at)
/* 175C */ sub.s  $f18, $f10, $f16
/* 1760 */ swc1   $f18, %lo(bss_14)($at)
/* 1764 */ lui    $at, 0x3F80
/* 1768 */ mtc1   $at, $f4
/* 176C */ lw     $at, GOT_bss($gp)
/* 1770 */ swc1   $f4, %lo(bss_8)($at)
/* 1774 */ lw     $at, GOT_bss($gp)
/* 1778 */ sh     $zero, %lo(bss_0)($at)
/* 177C */ lw     $at, GOT_bss($gp)
/* 1780 */ sh     $zero, %lo(bss_2)($at)
/* 1784 */ lw     $at, GOT_bss($gp)
/* 1788 */ jalr   $t9
/* 178C */ sh     $zero, %lo(bss_4)($at)
/* 1790 */ lw     $gp, 0x30($sp)
/* 1794 */ lw     $t7, 0x44($sp)
/* 1798 */ or     $a0, $zero, $zero
/* 179C */ lw     $t9, GOT_mathRnd($gp)
/* 17A0 */ addu   $t3, $t7, $v0
/* 17A4 */ sw     $t3, 0x44($sp)
/* 17A8 */ jalr   $t9
/* 17AC */ addiu  $a1, $zero, 0x9B
/* 17B0 */ lw     $gp, 0x30($sp)
/* 17B4 */ lw     $t4, 0x48($sp)
/* 17B8 */ addiu  $t6, $zero, -0x1
/* 17BC */ lw     $t8, GOT_data($gp)
/* 17C0 */ addiu  $t2, $sp, 0x40
/* 17C4 */ addu   $t5, $t4, $v0
/* 17C8 */ lw     $t8, %lo(data_B8)($t8)
/* 17CC */ sw     $t5, 0x48($sp)
/* 17D0 */ sw     $t2, 0x14($sp)
/* 17D4 */ sw     $t6, 0x10($sp)
/* 17D8 */ lw     $t9, 0x0($t8)
/* 17DC */ lw     $a2, GOT_bss($gp)
/* 17E0 */ or     $a0, $s0, $zero
/* 17E4 */ lw     $t9, 0x4($t9)
/* 17E8 */ or     $a1, $zero, $zero
/* 17EC */ addiu  $a3, $zero, 0x1
/* 17F0 */ jalr   $t9
/* 17F4 */ addiu  $a2, $a2, %lo(bss_0)
/* 17F8 */ b      .L1BB4
/* 17FC */ lw     $gp, 0x30($sp)
.L1800:
/* 1800 */ lw     $t3, 0x2C8($t7)
/* 1804 */ bnel   $t3, $zero, .L18AC
/* 1808 */ lw     $t8, 0x74($sp)
/* 180C */ lw     $t9, GOT_objGetPlayer($gp)
/* 1810 */ jalr   $t9
/* 1814 */ nop
/* 1818 */ sw     $v0, 0x60($sp)
/* 181C */ lw     $t4, 0x68($v0)
/* 1820 */ lw     $gp, 0x30($sp)
/* 1824 */ or     $a0, $v0, $zero
/* 1828 */ lw     $t5, 0x0($t4)
/* 182C */ addiu  $a1, $zero, 0x1
/* 1830 */ lw     $t9, 0x10C($t5)
/* 1834 */ jalr   $t9
/* 1838 */ nop
/* 183C */ beqz   $v0, .L18A8
/* 1840 */ lw     $gp, 0x30($sp)
/* 1844 */ lw     $t6, 0x74($sp)
/* 1848 */ lw     $t4, GOT_gDLL_baddiecontrol($gp)
/* 184C */ addiu  $t2, $zero, 0x2
/* 1850 */ lh     $a3, 0x39E($t6)
/* 1854 */ lw     $t4, 0x0($t4)
/* 1858 */ addiu  $t8, $zero, 0xA
/* 185C */ addiu  $t7, $zero, -0x1
/* 1860 */ addiu  $t3, $zero, -0x1
/* 1864 */ sw     $t3, 0x20($sp)
/* 1868 */ sw     $t7, 0x1C($sp)
/* 186C */ sw     $t8, 0x18($sp)
/* 1870 */ sw     $t2, 0x14($sp)
/* 1874 */ sw     $zero, 0x10($sp)
/* 1878 */ lw     $t5, 0x0($t4)
/* 187C */ or     $a0, $s0, $zero
/* 1880 */ lw     $a1, 0x7C($sp)
/* 1884 */ lw     $t9, 0x28($t5)  # gDLL_baddiecontrol[9]
/* 1888 */ addiu  $a2, $t6, 0x34C
/* 188C */ jalr   $t9
/* 1890 */ nop
/* 1894 */ lw     $t2, 0x7C($sp)
/* 1898 */ lw     $t6, 0x60($sp)
/* 189C */ lw     $gp, 0x30($sp)
/* 18A0 */ sb     $zero, 0x33D($t2)
/* 18A4 */ sw     $t6, 0x2C8($t2)
.L18A8:
/* 18A8 */ lw     $t8, 0x74($sp)
.L18AC:
/* 18AC */ addiu  $at, $zero, 0x1
/* 18B0 */ lw     $t7, 0x7C($sp)
/* 18B4 */ lh     $v0, 0x3B6($t8)
/* 18B8 */ bnel   $v0, $at, .L1948
/* 18BC */ addiu  $at, $zero, 0x2
/* 18C0 */ lb     $v0, 0x348($t7)
/* 18C4 */ addiu  $at, $zero, 0x3
/* 18C8 */ bnel   $v0, $at, .L1908
/* 18CC */ addiu  $at, $zero, 0x2
/* 18D0 */ lw     $t3, GOT_gDLL_amseq2($gp)
/* 18D4 */ sw     $zero, 0x10($sp)
/* 18D8 */ or     $a0, $s0, $zero
/* 18DC */ lw     $t3, 0x0($t3)
/* 18E0 */ addiu  $a1, $zero, 0x68
/* 18E4 */ or     $a2, $zero, $zero
/* 18E8 */ lw     $t4, 0x0($t3)
/* 18EC */ or     $a3, $zero, $zero
/* 18F0 */ lw     $t9, 0x4($t4)  # gDLL_amseq2[0]
/* 18F4 */ jalr   $t9
/* 18F8 */ nop
/* 18FC */ b      .L19D0
/* 1900 */ lw     $gp, 0x30($sp)
/* 1904 */ addiu  $at, $zero, 0x2
.L1908:
/* 1908 */ bnel   $v0, $at, .L19D4
/* 190C */ lw     $t5, 0x7C($sp)
/* 1910 */ lw     $t5, GOT_gDLL_amseq2($gp)
/* 1914 */ sw     $zero, 0x10($sp)
/* 1918 */ or     $a0, $s0, $zero
/* 191C */ lw     $t5, 0x0($t5)
/* 1920 */ addiu  $a1, $zero, 0x6C
/* 1924 */ or     $a2, $zero, $zero
/* 1928 */ lw     $t6, 0x0($t5)
/* 192C */ or     $a3, $zero, $zero
/* 1930 */ lw     $t9, 0x4($t6)  # gDLL_amseq2[0]
/* 1934 */ jalr   $t9
/* 1938 */ nop
/* 193C */ b      .L19D0
/* 1940 */ lw     $gp, 0x30($sp)
/* 1944 */ addiu  $at, $zero, 0x2
.L1948:
/* 1948 */ bne    $v0, $at, .L19D0
/* 194C */ lw     $t2, 0x7C($sp)
/* 1950 */ lb     $v0, 0x348($t2)
/* 1954 */ addiu  $at, $zero, 0x3
/* 1958 */ bnel   $v0, $at, .L1998
/* 195C */ addiu  $at, $zero, 0x2
/* 1960 */ lw     $t8, GOT_gDLL_amseq2($gp)
/* 1964 */ sw     $zero, 0x10($sp)
/* 1968 */ or     $a0, $s0, $zero
/* 196C */ lw     $t8, 0x0($t8)
/* 1970 */ addiu  $a1, $zero, 0x77
/* 1974 */ or     $a2, $zero, $zero
/* 1978 */ lw     $t7, 0x0($t8)
/* 197C */ or     $a3, $zero, $zero
/* 1980 */ lw     $t9, 0x4($t7)  # gDLL_amseq2[0]
/* 1984 */ jalr   $t9
/* 1988 */ nop
/* 198C */ b      .L19D0
/* 1990 */ lw     $gp, 0x30($sp)
/* 1994 */ addiu  $at, $zero, 0x2
.L1998:
/* 1998 */ bnel   $v0, $at, .L19D4
/* 199C */ lw     $t5, 0x7C($sp)
/* 19A0 */ lw     $t3, GOT_gDLL_amseq2($gp)
/* 19A4 */ sw     $zero, 0x10($sp)
/* 19A8 */ or     $a0, $s0, $zero
/* 19AC */ lw     $t3, 0x0($t3)
/* 19B0 */ addiu  $a1, $zero, 0x78
/* 19B4 */ or     $a2, $zero, $zero
/* 19B8 */ lw     $t4, 0x0($t3)
/* 19BC */ or     $a3, $zero, $zero
/* 19C0 */ lw     $t9, 0x4($t4)  # gDLL_amseq2[0]
/* 19C4 */ jalr   $t9
/* 19C8 */ nop
/* 19CC */ lw     $gp, 0x30($sp)
.L19D0:
/* 19D0 */ lw     $t5, 0x7C($sp)
.L19D4:
/* 19D4 */ lb     $t2, 0x348($t5)
/* 19D8 */ sb     $zero, 0x33A($t5)
/* 19DC */ lw     $t6, 0x70($sp)
/* 19E0 */ addiu  $t8, $t2, -0x1
/* 19E4 */ sb     $t8, 0x348($t5)
/* 19E8 */ bgtz   $t8, .L1AF8
/* 19EC */ sb     $t6, 0x343($t5)
/* 19F0 */ lw     $t7, GOT_gDLL_objfsa($gp)
/* 19F4 */ sb     $zero, 0x348($t5)
/* 19F8 */ sb     $zero, 0x33D($t5)
/* 19FC */ lw     $t7, 0x0($t7)
/* 1A00 */ or     $a0, $s0, $zero
/* 1A04 */ or     $a1, $t5, $zero
/* 1A08 */ lw     $t3, 0x0($t7)
/* 1A0C */ or     $a2, $zero, $zero
/* 1A10 */ lw     $t9, 0x14($t3)  # gDLL_objfsa[4]
/* 1A14 */ jalr   $t9
/* 1A18 */ nop
/* 1A1C */ lw     $v0, 0x54($s0)
/* 1A20 */ lw     $a0, 0x5C($sp)
/* 1A24 */ lw     $gp, 0x30($sp)
/* 1A28 */ lh     $t4, 0x58($v0)
/* 1A2C */ or     $a1, $zero, $zero
/* 1A30 */ andi   $t6, $t4, 0xFFFE
/* 1A34 */ sh     $t6, 0x58($v0)
/* 1A38 */ lbu    $t2, 0xAF($s0)
/* 1A3C */ ori    $t8, $t2, 0x8
/* 1A40 */ sb     $t8, 0xAF($s0)
/* 1A44 */ lw     $t5, 0x68($a0)
/* 1A48 */ lw     $t7, 0x0($t5)
/* 1A4C */ lw     $t9, 0xF8($t7)
/* 1A50 */ jalr   $t9
/* 1A54 */ nop
/* 1A58 */ lw     $gp, 0x30($sp)
/* 1A5C */ or     $a0, $zero, $zero
/* 1A60 */ lw     $t3, GOT_gDLL_camcontrol($gp)
/* 1A64 */ lw     $t3, 0x0($t3)
/* 1A68 */ lw     $t4, 0x0($t3)
/* 1A6C */ lw     $t9, 0x44($t4)  # gDLL_camcontrol[16]
/* 1A70 */ jalr   $t9
/* 1A74 */ nop
/* 1A78 */ lbu    $t6, 0xAF($s0)
/* 1A7C */ lw     $gp, 0x30($sp)
/* 1A80 */ addiu  $a0, $zero, 0x20E
/* 1A84 */ andi   $t2, $t6, 0xFF7F
/* 1A88 */ sb     $t2, 0xAF($s0)
/* 1A8C */ lw     $t9, GOT_bitTableSet($gp)
/* 1A90 */ addiu  $a1, $zero, 0x1
/* 1A94 */ jalr   $t9
/* 1A98 */ nop
/* 1A9C */ lw     $t8, 0x74($sp)
/* 1AA0 */ addiu  $at, $zero, 0x1
/* 1AA4 */ lw     $gp, 0x30($sp)
/* 1AA8 */ lh     $v0, 0x3B6($t8)
/* 1AAC */ bnel   $v0, $at, .L1AD4
/* 1AB0 */ addiu  $at, $zero, 0x2
/* 1AB4 */ lw     $t9, GOT_bitTableSet($gp)
/* 1AB8 */ addiu  $a0, $zero, 0x20B
/* 1ABC */ addiu  $a1, $zero, 0x1
/* 1AC0 */ jalr   $t9
/* 1AC4 */ nop
/* 1AC8 */ b      .L1B60
/* 1ACC */ lw     $gp, 0x30($sp)
/* 1AD0 */ addiu  $at, $zero, 0x2
.L1AD4:
/* 1AD4 */ bnel   $v0, $at, .L1B64
/* 1AD8 */ lw     $t8, 0x74($sp)
/* 1ADC */ lw     $t9, GOT_bitTableSet($gp)
/* 1AE0 */ addiu  $a0, $zero, 0x266
/* 1AE4 */ addiu  $a1, $zero, 0x1
/* 1AE8 */ jalr   $t9
/* 1AEC */ nop
/* 1AF0 */ b      .L1B60
/* 1AF4 */ lw     $gp, 0x30($sp)
.L1AF8:
/* 1AF8 */ lw     $t5, 0x74($sp)
/* 1AFC */ addiu  $at, $zero, 0x1
/* 1B00 */ lh     $t7, 0x3B6($t5)
/* 1B04 */ bne    $t7, $at, .L1B38
/* 1B08 */ nop
/* 1B0C */ lw     $t3, GOT_gDLL_objfsa($gp)
/* 1B10 */ or     $a0, $s0, $zero
/* 1B14 */ lw     $a1, 0x7C($sp)
/* 1B18 */ lw     $t3, 0x0($t3)
/* 1B1C */ addiu  $a2, $zero, 0xA
/* 1B20 */ lw     $t4, 0x0($t3)
/* 1B24 */ lw     $t9, 0x14($t4)  # gDLL_objfsa[4]
/* 1B28 */ jalr   $t9
/* 1B2C */ nop
/* 1B30 */ b      .L1B60
/* 1B34 */ lw     $gp, 0x30($sp)
.L1B38:
/* 1B38 */ lw     $t6, GOT_gDLL_objfsa($gp)
/* 1B3C */ or     $a0, $s0, $zero
/* 1B40 */ lw     $a1, 0x7C($sp)
/* 1B44 */ lw     $t6, 0x0($t6)
/* 1B48 */ addiu  $a2, $zero, 0xB
/* 1B4C */ lw     $t2, 0x0($t6)
/* 1B50 */ lw     $t9, 0x14($t2)  # gDLL_objfsa[4]
/* 1B54 */ jalr   $t9
/* 1B58 */ nop
/* 1B5C */ lw     $gp, 0x30($sp)
.L1B60:
/* 1B60 */ lw     $t8, 0x74($sp)
.L1B64:
/* 1B64 */ lw     $a0, 0x3A8($t8)
/* 1B68 */ beqz   $a0, .L1B94
/* 1B6C */ nop
/* 1B70 */ lw     $t5, GOT_gDLL_amsfx($gp)
/* 1B74 */ lw     $t5, 0x0($t5)
/* 1B78 */ lw     $t7, 0x0($t5)
/* 1B7C */ lw     $t9, 0x1C($t7)  # gDLL_amsfx[6]
/* 1B80 */ jalr   $t9
/* 1B84 */ nop
/* 1B88 */ lw     $t3, 0x74($sp)
/* 1B8C */ lw     $gp, 0x30($sp)
/* 1B90 */ sw     $zero, 0x3A8($t3)
.L1B94:
/* 1B94 */ lw     $t9, GOT_objSendMessage($gp)
/* 1B98 */ lui    $a1, 0xE
/* 1B9C */ ori    $a1, $a1, 0x1
/* 1BA0 */ lw     $a0, 0x64($sp)
/* 1BA4 */ or     $a2, $s0, $zero
/* 1BA8 */ jalr   $t9
/* 1BAC */ or     $a3, $zero, $zero
/* 1BB0 */ lw     $gp, 0x30($sp)
.L1BB4:
/* 1BB4 */ lw     $ra, 0x34($sp)
/* 1BB8 */ lw     $s0, 0x2C($sp)
/* 1BBC */ addiu  $sp, $sp, 0x78
/* 1BC0 */ jr     $ra
/* 1BC4 */ nop

# on an animation event plays a sound of a table and sets the flags for dust and shaking
glabel DIM_Boss_stepSound
/* 1BC8 */ lui    $gp, 0x0
/* 1BCC */ ori    $gp, $gp, 0x0
/* 1BD0 */ nop
/* 1BD4 */ addiu  $sp, $sp, -0x30
/* 1BD8 */ sw     $ra, 0x2C($sp)
/* 1BDC */ sw     $gp, 0x28($sp)
/* 1BE0 */ sw     $a1, 0x34($sp)
/* 1BE4 */ sw     $a3, 0x3C($sp)
/* 1BE8 */ lw     $t6, 0x34($sp)
/* 1BEC */ addiu  $t7, $zero, 0x1
/* 1BF0 */ sllv   $v0, $t7, $a2
/* 1BF4 */ lw     $v1, 0x308($t6)
/* 1BF8 */ and    $t8, $v1, $v0
/* 1BFC */ beql   $t8, $zero, .L1C78
/* 1C00 */ lw     $ra, 0x2C($sp)
/* 1C04 */ not    $t9, $v0
/* 1C08 */ and    $t0, $v1, $t9
/* 1C0C */ sw     $t0, 0x308($t6)
/* 1C10 */ lw     $t1, 0x3C($sp)
/* 1C14 */ lw     $t3, GOT_data($gp)
/* 1C18 */ lw     $t5, GOT_gDLL_amsfx($gp)
/* 1C1C */ sll    $t2, $t1, 2
/* 1C20 */ addiu  $t3, $t3, %lo(data_A0)
/* 1C24 */ addu   $t4, $t2, $t3
/* 1C28 */ lhu    $a1, 0x2($t4)
/* 1C2C */ lw     $t5, 0x0($t5)
/* 1C30 */ sw     $zero, 0x18($sp)
/* 1C34 */ sw     $zero, 0x14($sp)
/* 1C38 */ sw     $zero, 0x10($sp)
/* 1C3C */ lw     $t7, 0x0($t5)
/* 1C40 */ addiu  $a2, $zero, 0x7F
/* 1C44 */ or     $a3, $zero, $zero
/* 1C48 */ lw     $t9, 0xC($t7)  # gDLL_amsfx[2]
/* 1C4C */ jalr   $t9
/* 1C50 */ nop
/* 1C54 */ lw     $gp, 0x28($sp)
/* 1C58 */ lw     $t0, 0x40($sp)
/* 1C5C */ lw     $v0, GOT_data($gp)
/* 1C60 */ ori    $t6, $t0, 0x4
/* 1C64 */ addiu  $v0, $v0, %lo(data_B0)
/* 1C68 */ lw     $t8, 0x0($v0)
/* 1C6C */ or     $t1, $t8, $t6
/* 1C70 */ sw     $t1, 0x0($v0)
/* 1C74 */ lw     $ra, 0x2C($sp)
.L1C78:
/* 1C78 */ addiu  $sp, $sp, 0x30
/* 1C7C */ jr     $ra
/* 1C80 */ nop

# glow, particles and camera shaking for the flags in data_B0
glabel DIM_Boss_updateEffects
/* 1C84 */ lui    $gp, 0x0
/* 1C88 */ ori    $gp, $gp, 0x0
/* 1C8C */ nop
/* 1C90 */ addiu  $sp, $sp, -0x78
/* 1C94 */ sw     $s3, 0x34($sp)
/* 1C98 */ or     $s3, $a0, $zero
/* 1C9C */ sw     $ra, 0x44($sp)
/* 1CA0 */ sw     $gp, 0x40($sp)
/* 1CA4 */ sw     $s5, 0x3C($sp)
/* 1CA8 */ sw     $s4, 0x38($sp)
/* 1CAC */ sw     $s2, 0x30($sp)
/* 1CB0 */ sw     $s1, 0x2C($sp)
/* 1CB4 */ sw     $s0, 0x28($sp)
/* 1CB8 */ sw     $a1, 0x7C($sp)
/* 1CBC */ lw     $t9, GOT_objFindTexture($gp)
/* 1CC0 */ lw     $t6, 0x7C($sp)
/* 1CC4 */ or     $a0, $s3, $zero
/* 1CC8 */ or     $a1, $zero, $zero
/* 1CCC */ or     $a2, $zero, $zero
/* 1CD0 */ jalr   $t9
/* 1CD4 */ lw     $s5, 0x3F4($t6)
/* 1CD8 */ lw     $gp, 0x40($sp)
/* 1CDC */ addiu  $t7, $zero, 0x200
/* 1CE0 */ or     $s0, $v0, $zero
/* 1CE4 */ lw     $t9, GOT_text($gp)
/* 1CE8 */ sw     $t7, 0x10($sp)
/* 1CEC */ or     $a0, $s3, $zero
/* 1CF0 */ addiu  $t9, $t9, %lo(DIM_Boss_stepSound)
/* 1CF4 */ lw     $a1, 0x7C($sp)
/* 1CF8 */ addiu  $a2, $zero, 0x2
/* 1CFC */ jalr   $t9
/* 1D00 */ or     $a3, $zero, $zero
/* 1D04 */ lw     $gp, 0x40($sp)
/* 1D08 */ addiu  $t8, $zero, 0x400
/* 1D0C */ sw     $t8, 0x10($sp)
/* 1D10 */ lw     $t9, GOT_text($gp)
/* 1D14 */ or     $a0, $s3, $zero
/* 1D18 */ lw     $a1, 0x7C($sp)
/* 1D1C */ addiu  $t9, $t9, %lo(DIM_Boss_stepSound)
/* 1D20 */ addiu  $a2, $zero, 0x1
/* 1D24 */ jalr   $t9
/* 1D28 */ addiu  $a3, $zero, 0x1
/* 1D2C */ lw     $gp, 0x40($sp)
/* 1D30 */ addiu  $t9, $zero, 0x800
/* 1D34 */ sw     $t9, 0x10($sp)
/* 1D38 */ lw     $t9, GOT_text($gp)
/* 1D3C */ or     $a0, $s3, $zero
/* 1D40 */ lw     $a1, 0x7C($sp)
/* 1D44 */ addiu  $t9, $t9, %lo(DIM_Boss_stepSound)
/* 1D48 */ addiu  $a2, $zero, 0x4
/* 1D4C */ jalr   $t9
/* 1D50 */ addiu  $a3, $zero, 0x2
/* 1D54 */ lw     $gp, 0x40($sp)
/* 1D58 */ addiu  $t0, $zero, 0x1000
/* 1D5C */ sw     $t0, 0x10($sp)
/* 1D60 */ lw     $t9, GOT_text($gp)
/* 1D64 */ or     $a0, $s3, $zero
/* 1D68 */ lw     $a1, 0x7C($sp)
/* 1D6C */ addiu  $t9, $t9, %lo(DIM_Boss_stepSound)
/* 1D70 */ addiu  $a2, $zero, 0x3
/* 1D74 */ jalr   $t9
/* 1D78 */ addiu  $a3, $zero, 0x3
/* 1D7C */ lw     $gp, 0x40($sp)
/* 1D80 */ ori    $t0, $zero, 0xC0C6
/* 1D84 */ lw     $t1, GOT_data($gp)
/* 1D88 */ lw     $t1, %lo(data_B0)($t1)
/* 1D8C */ andi   $t2, $t1, 0x8
/* 1D90 */ beql   $t2, $zero, .L1E04
/* 1D94 */ sh     $t0, 0x4($s5)
/* 1D98 */ lw     $t9, GOT_mathSinF($gp)
/* 1D9C */ lh     $a0, 0x4($s5)
/* 1DA0 */ jalr   $t9
/* 1DA4 */ nop
/* 1DA8 */ lui    $at, 0x3F80
/* 1DAC */ mtc1   $at, $f4
/* 1DB0 */ lui    $at, 0x42FC
/* 1DB4 */ mtc1   $at, $f8
/* 1DB8 */ add.s  $f6, $f0, $f4
/* 1DBC */ lui    $at, 0x3F80
/* 1DC0 */ mtc1   $at, $f16
/* 1DC4 */ lw     $gp, 0x40($sp)
/* 1DC8 */ mul.s  $f10, $f6, $f8
/* 1DCC */ add.s  $f18, $f10, $f16
/* 1DD0 */ trunc.w.s $f4, $f18
/* 1DD4 */ mfc1   $t4, $f4
/* 1DD8 */ nop
/* 1DDC */ sw     $t4, 0x0($s0)
/* 1DE0 */ lw     $t5, 0x0($s5)
/* 1DE4 */ lhu    $t7, 0x4($s5)
/* 1DE8 */ sll    $t8, $t5, 3
/* 1DEC */ addu   $t9, $t7, $t8
/* 1DF0 */ sh     $t8, 0x6($s5)
/* 1DF4 */ sh     $t9, 0x4($s5)
/* 1DF8 */ b      .L1E1C
/* 1DFC */ lw     $v0, 0x0($s0)
/* 1E00 */ sh     $t0, 0x4($s5)
.L1E04:
/* 1E04 */ sh     $zero, 0x6($s5)
/* 1E08 */ lw     $v0, 0x0($s0)
/* 1E0C */ blez   $v0, .L1E1C
/* 1E10 */ sra    $t1, $v0, 1
/* 1E14 */ sw     $t1, 0x0($s0)
/* 1E18 */ or     $v0, $t1, $zero
.L1E1C:
/* 1E1C */ beqz   $v0, .L1F90
/* 1E20 */ lui    $s4, 0x20
/* 1E24 */ lw     $s2, GOT_gDLL_partfx($gp)
/* 1E28 */ addiu  $t2, $zero, -0x1
/* 1E2C */ sw     $t2, 0x10($sp)
/* 1E30 */ lw     $t3, 0x0($s2)
/* 1E34 */ sw     $s0, 0x14($sp)
/* 1E38 */ ori    $s4, $s4, 0x1
/* 1E3C */ lw     $t4, 0x0($t3)
/* 1E40 */ addiu  $s1, $s5, 0x54
/* 1E44 */ or     $a2, $s1, $zero
/* 1E48 */ lw     $t9, 0x8($t4)  # gDLL_partfx[1]
/* 1E4C */ or     $a3, $s4, $zero
/* 1E50 */ or     $a0, $s3, $zero
/* 1E54 */ jalr   $t9
/* 1E58 */ addiu  $a1, $zero, 0x4B0
/* 1E5C */ lw     $v1, 0x8($s5)
/* 1E60 */ lw     $gp, 0x40($sp)
/* 1E64 */ beqz   $v1, .L1ED4
/* 1E68 */ nop
/* 1E6C */ lwc1   $f6, 0x60($s5)
/* 1E70 */ swc1   $f6, 0xC($v1)
/* 1E74 */ lw     $t5, 0x8($s5)
/* 1E78 */ lwc1   $f8, 0x64($s5)
/* 1E7C */ swc1   $f8, 0x10($t5)
/* 1E80 */ lw     $t6, 0x8($s5)
/* 1E84 */ lwc1   $f10, 0x68($s5)
/* 1E88 */ swc1   $f10, 0x14($t6)
/* 1E8C */ lw     $t7, 0x8($s5)
/* 1E90 */ lw     $v0, 0xB8($t7)
/* 1E94 */ lw     $a3, 0x108($v0)
/* 1E98 */ beqz   $a3, .L1ED4
/* 1E9C */ nop
/* 1EA0 */ lw     $t2, GOT_gDLL_newlfx($gp)
/* 1EA4 */ lw     $a2, 0x0($s0)
/* 1EA8 */ lhu    $a0, 0x10($a3)
/* 1EAC */ lw     $t2, 0x0($t2)
/* 1EB0 */ sra    $t8, $a2, 1
/* 1EB4 */ sll    $t0, $t8, 16
/* 1EB8 */ lw     $t3, 0x0($t2)
/* 1EBC */ sra    $a2, $t0, 16
/* 1EC0 */ or     $a1, $zero, $zero
/* 1EC4 */ lw     $t9, 0x1C($t3)  # gDLL_newlfx[6]
/* 1EC8 */ jalr   $t9
/* 1ECC */ nop
/* 1ED0 */ lw     $gp, 0x40($sp)
.L1ED4:
/* 1ED4 */ lw     $t4, GOT_data($gp)
/* 1ED8 */ or     $s0, $zero, $zero
/* 1EDC */ lw     $t4, %lo(data_B0)($t4)
/* 1EE0 */ andi   $t5, $t4, 0x2000
/* 1EE4 */ beqz   $t5, .L1F90
/* 1EE8 */ nop
.L1EEC:
/* 1EEC */ lw     $t7, 0x0($s2)
/* 1EF0 */ addiu  $t6, $zero, -0x1
/* 1EF4 */ sw     $t6, 0x10($sp)
/* 1EF8 */ sw     $zero, 0x14($sp)
/* 1EFC */ lw     $t8, 0x0($t7)
/* 1F00 */ or     $a0, $s3, $zero
/* 1F04 */ addiu  $a1, $zero, 0x4B1
/* 1F08 */ lw     $t9, 0x8($t8)  # gDLL_partfx[1]
/* 1F0C */ or     $a2, $s1, $zero
/* 1F10 */ or     $a3, $s4, $zero
/* 1F14 */ jalr   $t9
/* 1F18 */ nop
/* 1F1C */ addiu  $s0, $s0, 0x1
/* 1F20 */ addiu  $at, $zero, 0x64
/* 1F24 */ bne    $s0, $at, .L1EEC
/* 1F28 */ lw     $gp, 0x40($sp)
/* 1F2C */ lw     $t1, 0x0($s2)
/* 1F30 */ addiu  $t0, $zero, -0x1
/* 1F34 */ sw     $t0, 0x10($sp)
/* 1F38 */ sw     $zero, 0x14($sp)
/* 1F3C */ lw     $t2, 0x0($t1)
/* 1F40 */ or     $a0, $s3, $zero
/* 1F44 */ addiu  $a1, $zero, 0x4B2
/* 1F48 */ lw     $t9, 0x8($t2)  # gDLL_partfx[1]
/* 1F4C */ or     $a2, $s1, $zero
/* 1F50 */ or     $a3, $s4, $zero
/* 1F54 */ jalr   $t9
/* 1F58 */ nop
/* 1F5C */ lw     $t4, 0x0($s2)
/* 1F60 */ addiu  $t3, $zero, -0x1
/* 1F64 */ sw     $t3, 0x10($sp)
/* 1F68 */ sw     $zero, 0x14($sp)
/* 1F6C */ lw     $t5, 0x0($t4)
/* 1F70 */ lw     $gp, 0x40($sp)
/* 1F74 */ or     $a0, $s3, $zero
/* 1F78 */ lw     $t9, 0x8($t5)  # gDLL_partfx[1]
/* 1F7C */ addiu  $a1, $zero, 0x4B3
/* 1F80 */ or     $a2, $s1, $zero
/* 1F84 */ jalr   $t9
/* 1F88 */ or     $a3, $s4, $zero
/* 1F8C */ lw     $gp, 0x40($sp)
.L1F90:
/* 1F90 */ lw     $v1, GOT_data($gp)
/* 1F94 */ lui    $s4, 0x20
/* 1F98 */ ori    $s4, $s4, 0x1
/* 1F9C */ lw     $v1, %lo(data_B0)($v1)
/* 1FA0 */ lw     $s2, GOT_gDLL_partfx($gp)
/* 1FA4 */ lw     $t7, 0x7C($sp)
/* 1FA8 */ andi   $t6, $v1, 0x8020
/* 1FAC */ bnez   $t6, .L1FC4
/* 1FB0 */ andi   $t0, $v1, 0x20
/* 1FB4 */ lb     $t8, 0x348($t7)
/* 1FB8 */ slti   $at, $t8, 0x2
/* 1FBC */ beql   $at, $zero, .L2108
/* 1FC0 */ lui    $at, 0x1
.L1FC4:
/* 1FC4 */ beqz   $t0, .L201C
/* 1FC8 */ or     $s0, $zero, $zero
/* 1FCC */ addiu  $a2, $s5, 0x3C
/* 1FD0 */ sw     $a2, 0x54($sp)
.L1FD4:
/* 1FD4 */ lw     $t2, 0x0($s2)
/* 1FD8 */ addiu  $t1, $zero, -0x1
/* 1FDC */ sw     $t1, 0x10($sp)
/* 1FE0 */ sw     $zero, 0x14($sp)
/* 1FE4 */ lw     $t3, 0x0($t2)
/* 1FE8 */ lw     $a2, 0x54($sp)
/* 1FEC */ or     $a0, $s3, $zero
/* 1FF0 */ lw     $t9, 0x8($t3)  # gDLL_partfx[1]
/* 1FF4 */ addiu  $a1, $zero, 0x4B4
/* 1FF8 */ or     $a3, $s4, $zero
/* 1FFC */ jalr   $t9
/* 2000 */ nop
/* 2004 */ addiu  $s0, $s0, 0x1
/* 2008 */ addiu  $at, $zero, 0x7
/* 200C */ bne    $s0, $at, .L1FD4
/* 2010 */ lw     $gp, 0x40($sp)
/* 2014 */ b      .L2080
/* 2018 */ nop
.L201C:
/* 201C */ lw     $t9, GOT_mathRnd($gp)
/* 2020 */ lw     $t4, 0x7C($sp)
/* 2024 */ or     $a0, $zero, $zero
/* 2028 */ jalr   $t9
/* 202C */ lb     $a1, 0x348($t4)
/* 2030 */ bnez   $v0, .L2080
/* 2034 */ lw     $gp, 0x40($sp)
/* 2038 */ lw     $t5, 0x7C($sp)
/* 203C */ addiu  $at, $zero, 0x2
/* 2040 */ addiu  $t7, $zero, -0x1
/* 2044 */ lh     $t6, 0x3B6($t5)
/* 2048 */ bne    $t6, $at, .L2080
/* 204C */ nop
/* 2050 */ lw     $t8, 0x0($s2)
/* 2054 */ sw     $t7, 0x10($sp)
/* 2058 */ sw     $zero, 0x14($sp)
/* 205C */ lw     $t0, 0x0($t8)
/* 2060 */ or     $a0, $s3, $zero
/* 2064 */ addiu  $a1, $zero, 0x4B4
/* 2068 */ lw     $t9, 0x8($t0)  # gDLL_partfx[1]
/* 206C */ addiu  $a2, $s5, 0x3C
/* 2070 */ or     $a3, $s4, $zero
/* 2074 */ jalr   $t9
/* 2078 */ nop
/* 207C */ lw     $gp, 0x40($sp)
.L2080:
/* 2080 */ lw     $v1, GOT_data($gp)
/* 2084 */ addiu  $a2, $s5, 0x3C
/* 2088 */ addiu  $t3, $zero, -0x1
/* 208C */ lw     $v1, %lo(data_B0)($v1)
/* 2090 */ andi   $t1, $v1, 0x8000
/* 2094 */ beql   $t1, $zero, .L2108
/* 2098 */ lui    $at, 0x1
/* 209C */ lw     $t4, 0x0($s2)
/* 20A0 */ sw     $a2, 0x54($sp)
/* 20A4 */ sw     $t3, 0x10($sp)
/* 20A8 */ sw     $zero, 0x14($sp)
/* 20AC */ lw     $t5, 0x0($t4)
/* 20B0 */ or     $a0, $s3, $zero
/* 20B4 */ addiu  $a1, $zero, 0x4B2
/* 20B8 */ lw     $t9, 0x8($t5)  # gDLL_partfx[1]
/* 20BC */ or     $a3, $s4, $zero
/* 20C0 */ jalr   $t9
/* 20C4 */ nop
/* 20C8 */ lw     $t7, 0x0($s2)
/* 20CC */ addiu  $t6, $zero, -0x1
/* 20D0 */ sw     $t6, 0x10($sp)
/* 20D4 */ sw     $zero, 0x14($sp)
/* 20D8 */ lw     $t8, 0x0($t7)
/* 20DC */ lw     $gp, 0x40($sp)
/* 20E0 */ or     $a0, $s3, $zero
/* 20E4 */ lw     $t9, 0x8($t8)  # gDLL_partfx[1]
/* 20E8 */ addiu  $a1, $zero, 0x4B3
/* 20EC */ lw     $a2, 0x54($sp)
/* 20F0 */ jalr   $t9
/* 20F4 */ or     $a3, $s4, $zero
/* 20F8 */ lw     $gp, 0x40($sp)
/* 20FC */ lw     $v1, GOT_data($gp)
/* 2100 */ lw     $v1, %lo(data_B0)($v1)
/* 2104 */ lui    $at, 0x1
.L2108:
/* 2108 */ ori    $at, $at, 0x1C0
/* 210C */ and    $t0, $v1, $at
/* 2110 */ beqz   $t0, .L23CC
/* 2114 */ andi   $t1, $v1, 0x40
/* 2118 */ beqz   $t1, .L2238
/* 211C */ or     $s0, $zero, $zero
/* 2120 */ addiu  $t2, $s5, 0x78
/* 2124 */ addiu  $t3, $s5, 0x24
/* 2128 */ sw     $t3, 0x50($sp)
/* 212C */ sw     $t2, 0x54($sp)
/* 2130 */ addiu  $s1, $sp, 0x64
.L2134:
/* 2134 */ lw     $t9, GOT_mathRnd($gp)
/* 2138 */ addiu  $a0, $zero, -0x5
/* 213C */ addiu  $a1, $zero, 0x5
/* 2140 */ jalr   $t9
/* 2144 */ nop
/* 2148 */ lw     $gp, 0x40($sp)
/* 214C */ mtc1   $v0, $f16
/* 2150 */ addiu  $a0, $zero, -0x5
/* 2154 */ lw     $at, GOT_ro($gp)
/* 2158 */ cvt.s.w $f18, $f16
/* 215C */ lw     $t9, GOT_mathRnd($gp)
/* 2160 */ lwc1   $f4, %lo(ro_54)($at)
/* 2164 */ addiu  $a1, $zero, 0x5
/* 2168 */ mul.s  $f2, $f18, $f4
/* 216C */ jalr   $t9
/* 2170 */ swc1   $f2, 0x64($sp)
/* 2174 */ lw     $gp, 0x40($sp)
/* 2178 */ mtc1   $v0, $f6
/* 217C */ addiu  $a0, $zero, 0x2
/* 2180 */ lw     $at, GOT_ro($gp)
/* 2184 */ cvt.s.w $f8, $f6
/* 2188 */ lw     $t9, GOT_mathRnd($gp)
/* 218C */ lwc1   $f10, %lo(ro_58)($at)
/* 2190 */ addiu  $a1, $zero, 0x8
/* 2194 */ mul.s  $f12, $f8, $f10
/* 2198 */ jalr   $t9
/* 219C */ swc1   $f12, 0x68($sp)
/* 21A0 */ mtc1   $v0, $f16
/* 21A4 */ lui    $at, 0xBE80
/* 21A8 */ mtc1   $at, $f4
/* 21AC */ cvt.s.w $f18, $f16
/* 21B0 */ lw     $gp, 0x40($sp)
/* 21B4 */ lwc1   $f2, 0x64($sp)
/* 21B8 */ lwc1   $f12, 0x68($sp)
/* 21BC */ lw     $t9, GOT_mtxfTransformPoint($gp)
/* 21C0 */ addiu  $t4, $sp, 0x68
/* 21C4 */ mul.s  $f0, $f18, $f4
/* 21C8 */ addiu  $t5, $sp, 0x6C
/* 21CC */ mfc1   $a1, $f2
/* 21D0 */ mfc1   $a2, $f12
/* 21D4 */ sw     $t5, 0x18($sp)
/* 21D8 */ sw     $t4, 0x14($sp)
/* 21DC */ lw     $a0, 0x54($sp)
/* 21E0 */ mfc1   $a3, $f0
/* 21E4 */ swc1   $f0, 0x6C($sp)
/* 21E8 */ jalr   $t9
/* 21EC */ sw     $s1, 0x10($sp)
/* 21F0 */ lw     $t7, 0x0($s2)
/* 21F4 */ addiu  $t6, $zero, -0x1
/* 21F8 */ sw     $t6, 0x10($sp)
/* 21FC */ sw     $s1, 0x14($sp)
/* 2200 */ lw     $t8, 0x0($t7)
/* 2204 */ lw     $gp, 0x40($sp)
/* 2208 */ or     $a0, $s3, $zero
/* 220C */ lw     $t9, 0x8($t8)  # gDLL_partfx[1]
/* 2210 */ addiu  $a1, $zero, 0x4B5
/* 2214 */ lw     $a2, 0x50($sp)
/* 2218 */ jalr   $t9
/* 221C */ or     $a3, $s4, $zero
/* 2220 */ addiu  $s0, $s0, 0x1
/* 2224 */ addiu  $at, $zero, 0x5
/* 2228 */ bne    $s0, $at, .L2134
/* 222C */ lw     $gp, 0x40($sp)
/* 2230 */ lw     $v1, GOT_data($gp)
/* 2234 */ lw     $v1, %lo(data_B0)($v1)
.L2238:
/* 2238 */ andi   $t0, $v1, 0x80
/* 223C */ beqz   $t0, .L2280
/* 2240 */ addiu  $s1, $sp, 0x64
/* 2244 */ lw     $t2, 0x0($s2)
/* 2248 */ addiu  $t1, $zero, -0x1
/* 224C */ sw     $t1, 0x10($sp)
/* 2250 */ sw     $zero, 0x14($sp)
/* 2254 */ lw     $t3, 0x0($t2)
/* 2258 */ or     $a0, $s3, $zero
/* 225C */ addiu  $a1, $zero, 0x4B5
/* 2260 */ lw     $t9, 0x8($t3)  # gDLL_partfx[1]
/* 2264 */ addiu  $a2, $s5, 0xC
/* 2268 */ or     $a3, $s4, $zero
/* 226C */ jalr   $t9
/* 2270 */ nop
/* 2274 */ lw     $gp, 0x40($sp)
/* 2278 */ lw     $v1, GOT_data($gp)
/* 227C */ lw     $v1, %lo(data_B0)($v1)
.L2280:
/* 2280 */ andi   $t4, $v1, 0x100
/* 2284 */ beqz   $t4, .L2348
/* 2288 */ addiu  $a0, $zero, 0x4
/* 228C */ lw     $at, GOT_ro($gp)
/* 2290 */ lw     $t9, GOT_mathRnd($gp)
/* 2294 */ addiu  $t5, $s5, 0x78
/* 2298 */ lwc1   $f2, %lo(ro_5C)($at)
/* 229C */ lw     $at, GOT_ro($gp)
/* 22A0 */ sw     $t5, 0x54($sp)
/* 22A4 */ addiu  $a1, $zero, 0x8
/* 22A8 */ lwc1   $f12, %lo(ro_60)($at)
/* 22AC */ addiu  $s0, $s5, 0xC
/* 22B0 */ swc1   $f2, 0x64($sp)
/* 22B4 */ jalr   $t9
/* 22B8 */ swc1   $f12, 0x68($sp)
/* 22BC */ lw     $gp, 0x40($sp)
/* 22C0 */ mtc1   $v0, $f6
/* 22C4 */ lwc1   $f2, 0x64($sp)
/* 22C8 */ lw     $at, GOT_ro($gp)
/* 22CC */ cvt.s.w $f8, $f6
/* 22D0 */ lwc1   $f12, 0x68($sp)
/* 22D4 */ lwc1   $f10, %lo(ro_64)($at)
/* 22D8 */ lw     $t9, GOT_mtxfTransformPoint($gp)
/* 22DC */ addiu  $t6, $sp, 0x68
/* 22E0 */ addiu  $t7, $sp, 0x6C
/* 22E4 */ mul.s  $f0, $f8, $f10
/* 22E8 */ mfc1   $a1, $f2
/* 22EC */ mfc1   $a2, $f12
/* 22F0 */ sw     $t7, 0x18($sp)
/* 22F4 */ sw     $t6, 0x14($sp)
/* 22F8 */ lw     $a0, 0x54($sp)
/* 22FC */ sw     $s1, 0x10($sp)
/* 2300 */ mfc1   $a3, $f0
/* 2304 */ jalr   $t9
/* 2308 */ swc1   $f0, 0x6C($sp)
/* 230C */ lw     $t0, 0x0($s2)
/* 2310 */ addiu  $t8, $zero, -0x1
/* 2314 */ sw     $t8, 0x10($sp)
/* 2318 */ sw     $s1, 0x14($sp)
/* 231C */ lw     $t1, 0x0($t0)
/* 2320 */ lw     $gp, 0x40($sp)
/* 2324 */ or     $a0, $s3, $zero
/* 2328 */ lw     $t9, 0x8($t1)  # gDLL_partfx[1]
/* 232C */ addiu  $a1, $zero, 0x4B6
/* 2330 */ or     $a2, $s0, $zero
/* 2334 */ jalr   $t9
/* 2338 */ or     $a3, $s4, $zero
/* 233C */ lw     $gp, 0x40($sp)
/* 2340 */ lw     $v1, GOT_data($gp)
/* 2344 */ lw     $v1, %lo(data_B0)($v1)
.L2348:
/* 2348 */ sll    $t2, $v1, 15
/* 234C */ bgez   $t2, .L23CC
/* 2350 */ lui    $at, 0xC0A0
/* 2354 */ mtc1   $zero, $f2
/* 2358 */ mtc1   $at, $f0
/* 235C */ lw     $t9, GOT_mtxfTransformPoint($gp)
/* 2360 */ addiu  $t3, $sp, 0x68
/* 2364 */ addiu  $t4, $sp, 0x6C
/* 2368 */ mfc1   $a1, $f2
/* 236C */ mfc1   $a2, $f2
/* 2370 */ mfc1   $a3, $f0
/* 2374 */ sw     $t4, 0x18($sp)
/* 2378 */ sw     $t3, 0x14($sp)
/* 237C */ addiu  $a0, $s5, 0x78
/* 2380 */ sw     $s1, 0x10($sp)
/* 2384 */ swc1   $f2, 0x64($sp)
/* 2388 */ swc1   $f2, 0x68($sp)
/* 238C */ jalr   $t9
/* 2390 */ swc1   $f0, 0x6C($sp)
/* 2394 */ lw     $gp, 0x40($sp)
/* 2398 */ addiu  $a0, $s5, 0x6C
/* 239C */ or     $a1, $s1, $zero
/* 23A0 */ lw     $t9, GOT_memcpy($gp)
/* 23A4 */ addiu  $a2, $zero, 0xC
/* 23A8 */ jalr   $t9
/* 23AC */ nop
/* 23B0 */ lw     $gp, 0x40($sp)
/* 23B4 */ lui    $at, 0x2
/* 23B8 */ lw     $t5, GOT_data($gp)
/* 23BC */ lw     $t5, %lo(data_B0)($t5)
/* 23C0 */ or     $v1, $t5, $at
/* 23C4 */ lw     $at, GOT_data($gp)
/* 23C8 */ sw     $v1, %lo(data_B0)($at)
.L23CC:
/* 23CC */ andi   $t7, $v1, 0x4000
/* 23D0 */ beqz   $t7, .L2420
/* 23D4 */ or     $s0, $zero, $zero
.L23D8:
/* 23D8 */ lw     $t0, 0x0($s2)
/* 23DC */ addiu  $t8, $zero, -0x1
/* 23E0 */ sw     $t8, 0x10($sp)
/* 23E4 */ sw     $zero, 0x14($sp)
/* 23E8 */ lw     $t1, 0x0($t0)
/* 23EC */ or     $a0, $s3, $zero
/* 23F0 */ addiu  $a1, $zero, 0x4B7
/* 23F4 */ lw     $t9, 0x8($t1)  # gDLL_partfx[1]
/* 23F8 */ or     $a2, $zero, $zero
/* 23FC */ addiu  $a3, $zero, 0x1
/* 2400 */ jalr   $t9
/* 2404 */ nop
/* 2408 */ addiu  $s0, $s0, 0x1
/* 240C */ addiu  $at, $zero, 0x32
/* 2410 */ bne    $s0, $at, .L23D8
/* 2414 */ lw     $gp, 0x40($sp)
/* 2418 */ lw     $v1, GOT_data($gp)
/* 241C */ lw     $v1, %lo(data_B0)($v1)
.L2420:
/* 2420 */ andi   $t2, $v1, 0x1
/* 2424 */ beql   $t2, $zero, .L2460
/* 2428 */ sll    $t3, $v1, 13
/* 242C */ lw     $t9, GOT_camEnableShakeOffset($gp)
/* 2430 */ jalr   $t9
/* 2434 */ nop
/* 2438 */ lw     $gp, 0x40($sp)
/* 243C */ lui    $at, 0x3FC0
/* 2440 */ mtc1   $at, $f12
/* 2444 */ lw     $t9, GOT_camSetShake($gp)
/* 2448 */ jalr   $t9
/* 244C */ nop
/* 2450 */ lw     $gp, 0x40($sp)
/* 2454 */ lw     $v1, GOT_data($gp)
/* 2458 */ lw     $v1, %lo(data_B0)($v1)
/* 245C */ sll    $t3, $v1, 13
.L2460:
/* 2460 */ bgezl  $t3, .L249C
/* 2464 */ andi   $t4, $v1, 0x2
/* 2468 */ lw     $t9, GOT_camEnableShakeOffset($gp)
/* 246C */ jalr   $t9
/* 2470 */ nop
/* 2474 */ lw     $gp, 0x40($sp)
/* 2478 */ lui    $at, 0x4040
/* 247C */ mtc1   $at, $f12
/* 2480 */ lw     $t9, GOT_camSetShake($gp)
/* 2484 */ jalr   $t9
/* 2488 */ nop
/* 248C */ lw     $gp, 0x40($sp)
/* 2490 */ lw     $v1, GOT_data($gp)
/* 2494 */ lw     $v1, %lo(data_B0)($v1)
/* 2498 */ andi   $t4, $v1, 0x2
.L249C:
/* 249C */ beql   $t4, $zero, .L24D4
/* 24A0 */ andi   $t5, $v1, 0x4
/* 24A4 */ lw     $t9, GOT_camEnableShakeOffset($gp)
/* 24A8 */ jalr   $t9
/* 24AC */ nop
/* 24B0 */ lw     $gp, 0x40($sp)
/* 24B4 */ mtc1   $zero, $f12
/* 24B8 */ lw     $t9, GOT_camSetShake($gp)
/* 24BC */ jalr   $t9
/* 24C0 */ nop
/* 24C4 */ lw     $gp, 0x40($sp)
/* 24C8 */ lw     $v1, GOT_data($gp)
/* 24CC */ lw     $v1, %lo(data_B0)($v1)
/* 24D0 */ andi   $t5, $v1, 0x4
.L24D4:
/* 24D4 */ beqz   $t5, .L24F8
/* 24D8 */ nop
/* 24DC */ lw     $t9, GOT_bitTableSet($gp)
/* 24E0 */ addiu  $a0, $zero, 0x25E
/* 24E4 */ addiu  $a1, $zero, 0x1
/* 24E8 */ jalr   $t9
/* 24EC */ nop
/* 24F0 */ b      .L2510
/* 24F4 */ lw     $gp, 0x40($sp)
.L24F8:
/* 24F8 */ lw     $t9, GOT_bitTableSet($gp)
/* 24FC */ addiu  $a0, $zero, 0x25E
/* 2500 */ or     $a1, $zero, $zero
/* 2504 */ jalr   $t9
/* 2508 */ nop
/* 250C */ lw     $gp, 0x40($sp)
.L2510:
/* 2510 */ lw     $t6, GOT_data($gp)
/* 2514 */ lui    $at, 0x2
/* 2518 */ ori    $at, $at, 0x1FF0
/* 251C */ lw     $t6, %lo(data_B0)($t6)
/* 2520 */ lw     $s0, 0x28($sp)
/* 2524 */ lw     $s1, 0x2C($sp)
/* 2528 */ and    $t7, $t6, $at
/* 252C */ lw     $at, GOT_data($gp)
/* 2530 */ lw     $s2, 0x30($sp)
/* 2534 */ lw     $s3, 0x34($sp)
/* 2538 */ sw     $t7, %lo(data_B0)($at)
/* 253C */ lw     $ra, 0x44($sp)
/* 2540 */ lw     $s4, 0x38($sp)
/* 2544 */ lw     $s5, 0x3C($sp)
/* 2548 */ jr     $ra
/* 254C */ addiu  $sp, $sp, 0x78

# from print: foot dust, breath particles and reads the attach points for the other effects
glabel DIM_Boss_updateAttachPoints
/* 2550 */ lui    $gp, 0x0
/* 2554 */ ori    $gp, $gp, 0x0
/* 2558 */ nop
/* 255C */ addiu  $sp, $sp, -0x58
/* 2560 */ sw     $s2, 0x34($sp)
/* 2564 */ or     $s2, $a0, $zero
/* 2568 */ sw     $ra, 0x54($sp)
/* 256C */ sw     $fp, 0x50($sp)
/* 2570 */ sw     $gp, 0x4C($sp)
/* 2574 */ sw     $s7, 0x48($sp)
/* 2578 */ sw     $s6, 0x44($sp)
/* 257C */ sw     $s5, 0x40($sp)
/* 2580 */ sw     $s4, 0x3C($sp)
/* 2584 */ sw     $s3, 0x38($sp)
/* 2588 */ sw     $s1, 0x30($sp)
/* 258C */ sw     $s0, 0x2C($sp)
/* 2590 */ sdc1   $f20, 0x20($sp)
/* 2594 */ lw     $v0, GOT_data($gp)
/* 2598 */ lw     $s7, 0x3F4($a1)
/* 259C */ lw     $v0, %lo(data_B0)($v0)
/* 25A0 */ andi   $t6, $v0, 0x200
/* 25A4 */ beqz   $t6, .L2644
/* 25A8 */ nop
/* 25AC */ lw     $fp, GOT_bss($gp)
/* 25B0 */ lw     $t7, GOT_bss($gp)
/* 25B4 */ lw     $t9, GOT_objGetAttachPoint($gp)
/* 25B8 */ lw     $a3, GOT_bss($gp)
/* 25BC */ addiu  $fp, $fp, %lo(bss_24)
/* 25C0 */ addiu  $t7, $t7, %lo(bss_2C)
/* 25C4 */ sw     $t7, 0x10($sp)
/* 25C8 */ or     $a2, $fp, $zero
/* 25CC */ or     $a0, $s2, $zero
/* 25D0 */ addiu  $a1, $zero, 0x8
/* 25D4 */ sw     $zero, 0x14($sp)
/* 25D8 */ jalr   $t9
/* 25DC */ addiu  $a3, $a3, %lo(bss_28)
/* 25E0 */ lw     $gp, 0x4C($sp)
/* 25E4 */ lui    $s4, 0x20
/* 25E8 */ ori    $s4, $s4, 0x1
/* 25EC */ lw     $s3, GOT_bss($gp)
/* 25F0 */ or     $s1, $zero, $zero
/* 25F4 */ addiu  $s0, $zero, 0xF
/* 25F8 */ lw     $s5, GOT_gDLL_partfx($gp)
/* 25FC */ addiu  $s3, $s3, %lo(bss_18)
.L2600:
/* 2600 */ lw     $t9, 0x0($s5)
/* 2604 */ addiu  $t8, $zero, -0x1
/* 2608 */ sw     $t8, 0x10($sp)
/* 260C */ sw     $zero, 0x14($sp)
/* 2610 */ lw     $t0, 0x0($t9)
/* 2614 */ or     $a0, $s2, $zero
/* 2618 */ addiu  $a1, $zero, 0x4B7
/* 261C */ lw     $t9, 0x8($t0)  # gDLL_partfx[1]
/* 2620 */ or     $a2, $s3, $zero
/* 2624 */ or     $a3, $s4, $zero
/* 2628 */ jalr   $t9
/* 262C */ nop
/* 2630 */ addiu  $s1, $s1, 0x1
/* 2634 */ bne    $s1, $s0, .L2600
/* 2638 */ lw     $gp, 0x4C($sp)
/* 263C */ lw     $v0, GOT_data($gp)
/* 2640 */ lw     $v0, %lo(data_B0)($v0)
.L2644:
/* 2644 */ lw     $s3, GOT_bss($gp)
/* 2648 */ lw     $fp, GOT_bss($gp)
/* 264C */ lui    $s4, 0x20
/* 2650 */ andi   $t1, $v0, 0x400
/* 2654 */ ori    $s4, $s4, 0x1
/* 2658 */ addiu  $s0, $zero, 0xF
/* 265C */ lw     $s5, GOT_gDLL_partfx($gp)
/* 2660 */ addiu  $s3, $s3, %lo(bss_18)
/* 2664 */ beqz   $t1, .L26E4
/* 2668 */ addiu  $fp, $fp, %lo(bss_24)
/* 266C */ lw     $t2, GOT_bss($gp)
/* 2670 */ lw     $t9, GOT_objGetAttachPoint($gp)
/* 2674 */ lw     $a3, GOT_bss($gp)
/* 2678 */ addiu  $t2, $t2, %lo(bss_2C)
/* 267C */ sw     $t2, 0x10($sp)
/* 2680 */ or     $a0, $s2, $zero
/* 2684 */ addiu  $a1, $zero, 0x9
/* 2688 */ or     $a2, $fp, $zero
/* 268C */ sw     $zero, 0x14($sp)
/* 2690 */ jalr   $t9
/* 2694 */ addiu  $a3, $a3, %lo(bss_28)
/* 2698 */ lw     $gp, 0x4C($sp)
/* 269C */ or     $s1, $zero, $zero
.L26A0:
/* 26A0 */ lw     $t4, 0x0($s5)
/* 26A4 */ addiu  $t3, $zero, -0x1
/* 26A8 */ sw     $t3, 0x10($sp)
/* 26AC */ sw     $zero, 0x14($sp)
/* 26B0 */ lw     $t5, 0x0($t4)
/* 26B4 */ or     $a0, $s2, $zero
/* 26B8 */ addiu  $a1, $zero, 0x4B7
/* 26BC */ lw     $t9, 0x8($t5)  # gDLL_partfx[1]
/* 26C0 */ or     $a2, $s3, $zero
/* 26C4 */ or     $a3, $s4, $zero
/* 26C8 */ jalr   $t9
/* 26CC */ nop
/* 26D0 */ addiu  $s1, $s1, 0x1
/* 26D4 */ bne    $s1, $s0, .L26A0
/* 26D8 */ lw     $gp, 0x4C($sp)
/* 26DC */ lw     $v0, GOT_data($gp)
/* 26E0 */ lw     $v0, %lo(data_B0)($v0)
.L26E4:
/* 26E4 */ andi   $t6, $v0, 0x800
/* 26E8 */ beqz   $t6, .L2764
/* 26EC */ or     $a0, $s2, $zero
/* 26F0 */ lw     $t7, GOT_bss($gp)
/* 26F4 */ lw     $t9, GOT_objGetAttachPoint($gp)
/* 26F8 */ lw     $a3, GOT_bss($gp)
/* 26FC */ addiu  $t7, $t7, %lo(bss_2C)
/* 2700 */ sw     $t7, 0x10($sp)
/* 2704 */ addiu  $a1, $zero, 0xA
/* 2708 */ or     $a2, $fp, $zero
/* 270C */ sw     $zero, 0x14($sp)
/* 2710 */ jalr   $t9
/* 2714 */ addiu  $a3, $a3, %lo(bss_28)
/* 2718 */ lw     $gp, 0x4C($sp)
/* 271C */ or     $s1, $zero, $zero
.L2720:
/* 2720 */ lw     $t0, 0x0($s5)
/* 2724 */ addiu  $t8, $zero, -0x1
/* 2728 */ sw     $t8, 0x10($sp)
/* 272C */ sw     $zero, 0x14($sp)
/* 2730 */ lw     $t1, 0x0($t0)
/* 2734 */ or     $a0, $s2, $zero
/* 2738 */ addiu  $a1, $zero, 0x4B7
/* 273C */ lw     $t9, 0x8($t1)  # gDLL_partfx[1]
/* 2740 */ or     $a2, $s3, $zero
/* 2744 */ or     $a3, $s4, $zero
/* 2748 */ jalr   $t9
/* 274C */ nop
/* 2750 */ addiu  $s1, $s1, 0x1
/* 2754 */ bne    $s1, $s0, .L2720
/* 2758 */ lw     $gp, 0x4C($sp)
/* 275C */ lw     $v0, GOT_data($gp)
/* 2760 */ lw     $v0, %lo(data_B0)($v0)
.L2764:
/* 2764 */ andi   $t2, $v0, 0x1000
/* 2768 */ beqz   $t2, .L27E4
/* 276C */ or     $a0, $s2, $zero
/* 2770 */ lw     $t3, GOT_bss($gp)
/* 2774 */ lw     $t9, GOT_objGetAttachPoint($gp)
/* 2778 */ lw     $a3, GOT_bss($gp)
/* 277C */ addiu  $t3, $t3, %lo(bss_2C)
/* 2780 */ sw     $t3, 0x10($sp)
/* 2784 */ addiu  $a1, $zero, 0xB
/* 2788 */ or     $a2, $fp, $zero
/* 278C */ sw     $zero, 0x14($sp)
/* 2790 */ jalr   $t9
/* 2794 */ addiu  $a3, $a3, %lo(bss_28)
/* 2798 */ lw     $gp, 0x4C($sp)
/* 279C */ or     $s1, $zero, $zero
.L27A0:
/* 27A0 */ lw     $t5, 0x0($s5)
/* 27A4 */ addiu  $t4, $zero, -0x1
/* 27A8 */ sw     $t4, 0x10($sp)
/* 27AC */ sw     $zero, 0x14($sp)
/* 27B0 */ lw     $t6, 0x0($t5)
/* 27B4 */ or     $a0, $s2, $zero
/* 27B8 */ addiu  $a1, $zero, 0x4B7
/* 27BC */ lw     $t9, 0x8($t6)  # gDLL_partfx[1]
/* 27C0 */ or     $a2, $s3, $zero
/* 27C4 */ or     $a3, $s4, $zero
/* 27C8 */ jalr   $t9
/* 27CC */ nop
/* 27D0 */ addiu  $s1, $s1, 0x1
/* 27D4 */ bne    $s1, $s0, .L27A0
/* 27D8 */ lw     $gp, 0x4C($sp)
/* 27DC */ lw     $v0, GOT_data($gp)
/* 27E0 */ lw     $v0, %lo(data_B0)($v0)
.L27E4:
/* 27E4 */ andi   $t7, $v0, 0x10
/* 27E8 */ beql   $t7, $zero, .L298C
/* 27EC */ lui    $at, 0xC170
/* 27F0 */ lw     $t9, GOT_objGetAttachMatrix($gp)
/* 27F4 */ or     $a0, $s2, $zero
/* 27F8 */ addiu  $a1, $zero, 0xC
/* 27FC */ jalr   $t9
/* 2800 */ nop
/* 2804 */ lw     $gp, 0x4C($sp)
/* 2808 */ or     $a1, $v0, $zero
/* 280C */ addiu  $a2, $zero, 0x40
/* 2810 */ lw     $s6, GOT_bss($gp)
/* 2814 */ lw     $t9, GOT_memcpy($gp)
/* 2818 */ addiu  $s6, $s6, %lo(bss_40)
/* 281C */ jalr   $t9
/* 2820 */ or     $a0, $s6, $zero
/* 2824 */ mtc1   $zero, $f4
/* 2828 */ lui    $at, 0xC296
/* 282C */ lw     $gp, 0x4C($sp)
/* 2830 */ mtc1   $at, $f6
/* 2834 */ lui    $at, 0x3F00
/* 2838 */ swc1   $f4, 0x38($s6)
/* 283C */ lwc1   $f0, 0x38($s6)
/* 2840 */ mtc1   $at, $f8
/* 2844 */ lw     $s0, GOT_bss($gp)
/* 2848 */ or     $s1, $zero, $zero
/* 284C */ mul.s  $f20, $f6, $f8
/* 2850 */ swc1   $f0, 0x34($s6)
/* 2854 */ swc1   $f0, 0x30($s6)
/* 2858 */ addiu  $s0, $s0, %lo(bss_30)
.L285C:
/* 285C */ lw     $t9, GOT_mathRnd($gp)
/* 2860 */ addiu  $a0, $zero, -0x19
/* 2864 */ addiu  $a1, $zero, 0x19
/* 2868 */ jalr   $t9
/* 286C */ nop
/* 2870 */ mtc1   $v0, $f10
/* 2874 */ lw     $gp, 0x4C($sp)
/* 2878 */ addiu  $a0, $zero, -0x19
/* 287C */ cvt.s.w $f16, $f10
/* 2880 */ lw     $t9, GOT_mathRnd($gp)
/* 2884 */ lw     $at, GOT_bss($gp)
/* 2888 */ addiu  $a1, $zero, 0x19
/* 288C */ jalr   $t9
/* 2890 */ swc1   $f16, %lo(bss_24)($at)
/* 2894 */ lw     $gp, 0x4C($sp)
/* 2898 */ lui    $at, 0xC296
/* 289C */ mtc1   $at, $f4
/* 28A0 */ lw     $at, GOT_bss($gp)
/* 28A4 */ mtc1   $v0, $f18
/* 28A8 */ lw     $t8, GOT_bss($gp)
/* 28AC */ swc1   $f4, %lo(bss_2C)($at)
/* 28B0 */ cvt.s.w $f0, $f18
/* 28B4 */ lw     $at, GOT_bss($gp)
/* 28B8 */ lw     $t0, GOT_bss($gp)
/* 28BC */ addiu  $t8, $t8, %lo(bss_34)
/* 28C0 */ lwc1   $f6, %lo(bss_24)($at)
/* 28C4 */ lui    $at, 0x4000
/* 28C8 */ div.s  $f10, $f0, $f20
/* 28CC */ mtc1   $at, $f16
/* 28D0 */ lw     $at, GOT_bss($gp)
/* 28D4 */ addiu  $t0, $t0, %lo(bss_38)
/* 28D8 */ swc1   $f16, 0x8($s0)
/* 28DC */ lw     $a3, 0x8($s0)
/* 28E0 */ sw     $t0, 0x18($sp)
/* 28E4 */ sw     $t8, 0x14($sp)
/* 28E8 */ or     $a0, $s6, $zero
/* 28EC */ sw     $s0, 0x10($sp)
/* 28F0 */ div.s  $f8, $f6, $f20
/* 28F4 */ swc1   $f10, 0x4($s0)
/* 28F8 */ lw     $a2, 0x4($s0)
/* 28FC */ swc1   $f8, 0x0($s0)
/* 2900 */ lw     $t9, GOT_mtxfTransformPoint($gp)
/* 2904 */ lw     $a1, 0x0($s0)
/* 2908 */ swc1   $f0, %lo(bss_28)($at)
/* 290C */ jalr   $t9
/* 2910 */ nop
/* 2914 */ lw     $gp, 0x4C($sp)
/* 2918 */ addiu  $t2, $zero, 0x1
/* 291C */ sw     $t2, 0x14($sp)
/* 2920 */ lw     $t1, GOT_bss($gp)
/* 2924 */ lw     $t9, GOT_objGetAttachPoint($gp)
/* 2928 */ lw     $a3, GOT_bss($gp)
/* 292C */ addiu  $t1, $t1, %lo(bss_2C)
/* 2930 */ sw     $t1, 0x10($sp)
/* 2934 */ or     $a0, $s2, $zero
/* 2938 */ addiu  $a1, $zero, 0xC
/* 293C */ or     $a2, $fp, $zero
/* 2940 */ jalr   $t9
/* 2944 */ addiu  $a3, $a3, %lo(bss_28)
/* 2948 */ lw     $t4, 0x0($s5)
/* 294C */ addiu  $t3, $zero, -0x1
/* 2950 */ sw     $t3, 0x10($sp)
/* 2954 */ sw     $s0, 0x14($sp)
/* 2958 */ lw     $t5, 0x0($t4)
/* 295C */ lw     $gp, 0x4C($sp)
/* 2960 */ or     $a0, $s2, $zero
/* 2964 */ lw     $t9, 0x8($t5)  # gDLL_partfx[1]
/* 2968 */ addiu  $a1, $zero, 0x4B8
/* 296C */ or     $a2, $s3, $zero
/* 2970 */ jalr   $t9
/* 2974 */ or     $a3, $s4, $zero
/* 2978 */ addiu  $s1, $s1, 0x1
/* 297C */ addiu  $at, $zero, 0x5
/* 2980 */ bne    $s1, $at, .L285C
/* 2984 */ lw     $gp, 0x4C($sp)
/* 2988 */ lui    $at, 0xC170
.L298C:
/* 298C */ mtc1   $at, $f4
/* 2990 */ lui    $at, 0xC1A0
/* 2994 */ mtc1   $at, $f6
/* 2998 */ mtc1   $zero, $f18
/* 299C */ swc1   $f4, 0x34($s7)
/* 29A0 */ swc1   $f6, 0x38($s7)
/* 29A4 */ swc1   $f18, 0x30($s7)
/* 29A8 */ lw     $t9, GOT_objGetAttachPoint($gp)
/* 29AC */ addiu  $t6, $s7, 0x38
/* 29B0 */ addiu  $t7, $zero, 0x1
/* 29B4 */ sw     $t7, 0x14($sp)
/* 29B8 */ sw     $t6, 0x10($sp)
/* 29BC */ or     $a0, $s2, $zero
/* 29C0 */ or     $a1, $zero, $zero
/* 29C4 */ addiu  $a2, $s7, 0x30
/* 29C8 */ jalr   $t9
/* 29CC */ addiu  $a3, $s7, 0x34
/* 29D0 */ lw     $gp, 0x4C($sp)
/* 29D4 */ addiu  $t8, $s7, 0x20
/* 29D8 */ sw     $t8, 0x10($sp)
/* 29DC */ lw     $t9, GOT_objGetAttachPoint($gp)
/* 29E0 */ or     $a0, $s2, $zero
/* 29E4 */ or     $a1, $zero, $zero
/* 29E8 */ addiu  $a2, $s7, 0x18
/* 29EC */ addiu  $a3, $s7, 0x1C
/* 29F0 */ jalr   $t9
/* 29F4 */ sw     $zero, 0x14($sp)
/* 29F8 */ lw     $gp, 0x4C($sp)
/* 29FC */ addiu  $t0, $s7, 0x50
/* 2A00 */ sw     $t0, 0x10($sp)
/* 2A04 */ lw     $t9, GOT_objGetAttachPoint($gp)
/* 2A08 */ or     $a0, $s2, $zero
/* 2A0C */ addiu  $a1, $zero, 0xC
/* 2A10 */ addiu  $a2, $s7, 0x48
/* 2A14 */ addiu  $a3, $s7, 0x4C
/* 2A18 */ jalr   $t9
/* 2A1C */ sw     $zero, 0x14($sp)
/* 2A20 */ lw     $gp, 0x4C($sp)
/* 2A24 */ addiu  $t1, $s7, 0x68
/* 2A28 */ sw     $t1, 0x10($sp)
/* 2A2C */ lw     $t9, GOT_objGetAttachPoint($gp)
/* 2A30 */ or     $a0, $s2, $zero
/* 2A34 */ addiu  $a1, $zero, 0xD
/* 2A38 */ addiu  $a2, $s7, 0x60
/* 2A3C */ addiu  $a3, $s7, 0x64
/* 2A40 */ jalr   $t9
/* 2A44 */ sw     $zero, 0x14($sp)
/* 2A48 */ lw     $gp, 0x4C($sp)
/* 2A4C */ or     $a0, $s2, $zero
/* 2A50 */ addiu  $a1, $zero, 0x1
/* 2A54 */ lw     $t9, GOT_objGetAttachMatrix($gp)
/* 2A58 */ jalr   $t9
/* 2A5C */ nop
/* 2A60 */ lw     $gp, 0x4C($sp)
/* 2A64 */ addiu  $a0, $s7, 0x78
/* 2A68 */ or     $a1, $v0, $zero
/* 2A6C */ lw     $t9, GOT_memcpy($gp)
/* 2A70 */ addiu  $a2, $zero, 0x40
/* 2A74 */ jalr   $t9
/* 2A78 */ nop
/* 2A7C */ lw     $gp, 0x4C($sp)
/* 2A80 */ mtc1   $zero, $f8
/* 2A84 */ mtc1   $zero, $f10
/* 2A88 */ mtc1   $zero, $f16
/* 2A8C */ lw     $t2, GOT_data($gp)
/* 2A90 */ swc1   $f8, 0xB0($s7)
/* 2A94 */ swc1   $f10, 0xAC($s7)
/* 2A98 */ swc1   $f16, 0xA8($s7)
/* 2A9C */ lw     $t2, %lo(data_B0)($t2)
/* 2AA0 */ addiu  $at, $zero, -0x1E11
/* 2AA4 */ lw     $s1, 0x30($sp)
/* 2AA8 */ and    $t3, $t2, $at
/* 2AAC */ lw     $at, GOT_data($gp)
/* 2AB0 */ lw     $s0, 0x2C($sp)
/* 2AB4 */ ldc1   $f20, 0x20($sp)
/* 2AB8 */ sw     $t3, %lo(data_B0)($at)
/* 2ABC */ lw     $ra, 0x54($sp)
/* 2AC0 */ lw     $s2, 0x34($sp)
/* 2AC4 */ lw     $s3, 0x38($sp)
/* 2AC8 */ lw     $s4, 0x3C($sp)
/* 2ACC */ lw     $s5, 0x40($sp)
/* 2AD0 */ lw     $s6, 0x44($sp)
/* 2AD4 */ lw     $s7, 0x48($sp)
/* 2AD8 */ lw     $fp, 0x50($sp)
/* 2ADC */ jr     $ra
/* 2AE0 */ addiu  $sp, $sp, 0x58

# creates an LFXEmitter (0x263) with number 0x141 at a position and keeps it
glabel DIM_Boss_createLight
/* 2AE4 */ lui    $gp, 0x0
/* 2AE8 */ ori    $gp, $gp, 0x0
/* 2AEC */ nop
/* 2AF0 */ addiu  $sp, $sp, -0x30
/* 2AF4 */ sw     $ra, 0x24($sp)
/* 2AF8 */ sw     $gp, 0x20($sp)
/* 2AFC */ sw     $s0, 0x1C($sp)
/* 2B00 */ sw     $a0, 0x30($sp)
/* 2B04 */ sw     $a1, 0x34($sp)
/* 2B08 */ sw     $a2, 0x38($sp)
/* 2B0C */ sw     $a3, 0x3C($sp)
/* 2B10 */ lw     $t6, 0x30($sp)
/* 2B14 */ lw     $t9, GOT_objNewPlacement($gp)
/* 2B18 */ addiu  $a0, $zero, 0x28
/* 2B1C */ lw     $t7, 0xB8($t6)
/* 2B20 */ addiu  $a1, $zero, 0x263
/* 2B24 */ jalr   $t9
/* 2B28 */ sw     $t7, 0x2C($sp)
/* 2B2C */ lwc1   $f4, 0x34($sp)
/* 2B30 */ lw     $gp, 0x20($sp)
/* 2B34 */ addiu  $t8, $zero, 0x141
/* 2B38 */ swc1   $f4, 0x8($v0)
/* 2B3C */ lwc1   $f6, 0x38($sp)
/* 2B40 */ addiu  $t9, $zero, -0x1
/* 2B44 */ or     $s0, $v0, $zero
/* 2B48 */ swc1   $f6, 0xC($v0)
/* 2B4C */ lwc1   $f8, 0x3C($sp)
/* 2B50 */ sh     $t8, 0x1E($v0)
/* 2B54 */ sh     $t9, 0x22($v0)
/* 2B58 */ swc1   $f8, 0x10($v0)
/* 2B5C */ lw     $t9, GOT_mathRnd($gp)
/* 2B60 */ addiu  $a0, $zero, -0x1F4
/* 2B64 */ addiu  $a1, $zero, 0x1F4
/* 2B68 */ jalr   $t9
/* 2B6C */ nop
/* 2B70 */ lw     $gp, 0x20($sp)
/* 2B74 */ addiu  $t0, $v0, 0x5DC
/* 2B78 */ sh     $t0, 0x18($s0)
/* 2B7C */ lw     $t9, GOT_mathRnd($gp)
/* 2B80 */ addiu  $a0, $zero, -0x1F4
/* 2B84 */ addiu  $a1, $zero, 0x1F4
/* 2B88 */ jalr   $t9
/* 2B8C */ nop
/* 2B90 */ lw     $gp, 0x20($sp)
/* 2B94 */ addiu  $a1, $zero, 0xFF
/* 2B98 */ addiu  $t1, $v0, 0x5DC
/* 2B9C */ addiu  $t2, $zero, 0x1
/* 2BA0 */ sh     $t1, 0x1C($s0)
/* 2BA4 */ sb     $t2, 0x4($s0)
/* 2BA8 */ sb     $a1, 0x6($s0)
/* 2BAC */ sb     $a1, 0x7($s0)
/* 2BB0 */ lw     $t3, 0x2C($sp)
/* 2BB4 */ lw     $v1, 0x3F4($t3)
/* 2BB8 */ lw     $a0, 0x8($v1)
/* 2BBC */ beql   $a0, $zero, .L2BE0
/* 2BC0 */ lw     $v0, 0x30($sp)
/* 2BC4 */ lw     $t9, GOT_objFreeObject($gp)
/* 2BC8 */ sw     $v1, 0x28($sp)
/* 2BCC */ jalr   $t9
/* 2BD0 */ nop
/* 2BD4 */ lw     $gp, 0x20($sp)
/* 2BD8 */ lw     $v1, 0x28($sp)
/* 2BDC */ lw     $v0, 0x30($sp)
.L2BE0:
/* 2BE0 */ lw     $t9, GOT_objSetupObject($gp)
/* 2BE4 */ or     $a0, $s0, $zero
/* 2BE8 */ lw     $t4, 0x30($v0)
/* 2BEC */ lb     $a2, 0xAC($v0)
/* 2BF0 */ sw     $v1, 0x28($sp)
/* 2BF4 */ addiu  $a1, $zero, 0x5
/* 2BF8 */ addiu  $a3, $zero, -0x1
/* 2BFC */ jalr   $t9
/* 2C00 */ sw     $t4, 0x10($sp)
/* 2C04 */ lw     $v1, 0x28($sp)
/* 2C08 */ lw     $gp, 0x20($sp)
/* 2C0C */ sw     $v0, 0x8($v1)
/* 2C10 */ lw     $ra, 0x24($sp)
/* 2C14 */ lw     $s0, 0x1C($sp)
/* 2C18 */ jr     $ra
/* 2C1C */ addiu  $sp, $sp, 0x30

# creates a DIM_BossSpit (0x290) at a point with a given speed
glabel DIM_Boss_spit
/* 2C20 */ lui    $gp, 0x0
/* 2C24 */ ori    $gp, $gp, 0x0
/* 2C28 */ nop
/* 2C2C */ addiu  $sp, $sp, -0x28
/* 2C30 */ sw     $ra, 0x24($sp)
/* 2C34 */ sw     $gp, 0x20($sp)
/* 2C38 */ sw     $a0, 0x28($sp)
/* 2C3C */ sw     $a1, 0x2C($sp)
/* 2C40 */ lw     $t9, GOT_objNewPlacement($gp)
/* 2C44 */ addiu  $a0, $zero, 0x24
/* 2C48 */ addiu  $a1, $zero, 0x290
/* 2C4C */ jalr   $t9
/* 2C50 */ nop
/* 2C54 */ lw     $v1, 0x28($sp)
/* 2C58 */ lw     $gp, 0x20($sp)
/* 2C5C */ addiu  $t0, $zero, 0x1
/* 2C60 */ lwc1   $f4, 0xC($v1)
/* 2C64 */ addiu  $t1, $zero, 0xFF
/* 2C68 */ addiu  $a3, $zero, -0x1
/* 2C6C */ swc1   $f4, 0x8($v0)
/* 2C70 */ lwc1   $f6, 0x10($v1)
/* 2C74 */ or     $a2, $a3, $zero
/* 2C78 */ or     $a0, $v0, $zero
/* 2C7C */ swc1   $f6, 0xC($v0)
/* 2C80 */ lwc1   $f8, 0x14($v1)
/* 2C84 */ sb     $t0, 0x4($v0)
/* 2C88 */ sb     $t0, 0x5($v0)
/* 2C8C */ sb     $t1, 0x6($v0)
/* 2C90 */ sb     $t1, 0x7($v0)
/* 2C94 */ sh     $a3, 0x1E($v0)
/* 2C98 */ sh     $a3, 0x20($v0)
/* 2C9C */ swc1   $f8, 0x10($v0)
/* 2CA0 */ lw     $t9, GOT_objSetupObject($gp)
/* 2CA4 */ sw     $zero, 0x10($sp)
/* 2CA8 */ addiu  $a1, $zero, 0x5
/* 2CAC */ jalr   $t9
/* 2CB0 */ nop
/* 2CB4 */ beqz   $v0, .L2CD8
/* 2CB8 */ lw     $gp, 0x20($sp)
/* 2CBC */ lw     $v1, 0x2C($sp)
/* 2CC0 */ lwc1   $f10, 0x0($v1)
/* 2CC4 */ swc1   $f10, 0x24($v0)
/* 2CC8 */ lwc1   $f16, 0x4($v1)
/* 2CCC */ swc1   $f16, 0x28($v0)
/* 2CD0 */ lwc1   $f18, 0x8($v1)
/* 2CD4 */ swc1   $f18, 0x2C($v0)
.L2CD8:
/* 2CD8 */ lw     $ra, 0x24($sp)
/* 2CDC */ addiu  $sp, $sp, 0x28
/* 2CE0 */ jr     $ra
/* 2CE4 */ nop

# movement state 0: animation 1, no speed
glabel DIM_Boss_stateIdle
/* 2CE8 */ lui    $gp, 0x0
/* 2CEC */ ori    $gp, $gp, 0x0
/* 2CF0 */ nop
/* 2CF4 */ addiu  $sp, $sp, -0x20
/* 2CF8 */ sw     $ra, 0x1C($sp)
/* 2CFC */ sw     $gp, 0x18($sp)
/* 2D00 */ sw     $a0, 0x20($sp)
/* 2D04 */ sw     $a1, 0x24($sp)
/* 2D08 */ sw     $a2, 0x28($sp)
/* 2D0C */ lw     $t6, 0x24($sp)
/* 2D10 */ lb     $v0, 0x272($t6)
/* 2D14 */ beql   $v0, $zero, .L2D68
/* 2D18 */ or     $v0, $zero, $zero
/* 2D1C */ beqz   $v0, .L2D44
/* 2D20 */ lw     $a0, 0x20($sp)
/* 2D24 */ lw     $t9, GOT_objSetAnim($gp)
/* 2D28 */ addiu  $a1, $zero, 0x1
/* 2D2C */ addiu  $a2, $zero, 0x0
/* 2D30 */ jalr   $t9
/* 2D34 */ or     $a3, $zero, $zero
/* 2D38 */ lw     $t7, 0x24($sp)
/* 2D3C */ lw     $gp, 0x18($sp)
/* 2D40 */ sb     $zero, 0x33A($t7)
.L2D44:
/* 2D44 */ lw     $t8, 0x24($sp)
/* 2D48 */ mtc1   $zero, $f4
/* 2D4C */ mtc1   $zero, $f6
/* 2D50 */ addiu  $t9, $zero, -0x1
/* 2D54 */ swc1   $f4, 0x278($t8)
/* 2D58 */ swc1   $f6, 0x27C($t8)
/* 2D5C */ lw     $t0, 0x20($sp)
/* 2D60 */ sh     $t9, 0xA2($t0)
/* 2D64 */ or     $v0, $zero, $zero
.L2D68:
/* 2D68 */ lw     $ra, 0x1C($sp)
/* 2D6C */ addiu  $sp, $sp, 0x20
/* 2D70 */ jr     $ra
/* 2D74 */ nop

# movement state 1: animation 2, moves with it and turns to the player
glabel DIM_Boss_stateWalk
/* 2D78 */ lui    $gp, 0x0
/* 2D7C */ ori    $gp, $gp, 0x0
/* 2D80 */ nop
/* 2D84 */ addiu  $sp, $sp, -0x20
/* 2D88 */ sw     $s0, 0x14($sp)
/* 2D8C */ or     $s0, $a1, $zero
/* 2D90 */ sw     $ra, 0x1C($sp)
/* 2D94 */ sw     $gp, 0x18($sp)
/* 2D98 */ sw     $a0, 0x20($sp)
/* 2D9C */ sw     $a2, 0x28($sp)
/* 2DA0 */ lb     $t6, 0x272($s0)
/* 2DA4 */ lw     $a0, 0x20($sp)
/* 2DA8 */ beqz   $t6, .L2DCC
/* 2DAC */ nop
/* 2DB0 */ lw     $t9, GOT_objSetAnim($gp)
/* 2DB4 */ addiu  $a1, $zero, 0x2
/* 2DB8 */ addiu  $a2, $zero, 0x0
/* 2DBC */ jalr   $t9
/* 2DC0 */ or     $a3, $zero, $zero
/* 2DC4 */ lw     $gp, 0x18($sp)
/* 2DC8 */ sb     $zero, 0x33A($s0)
.L2DCC:
/* 2DCC */ lw     $at, GOT_ro($gp)
/* 2DD0 */ lw     $t7, GOT_gDLL_objfsa($gp)
/* 2DD4 */ or     $a1, $s0, $zero
/* 2DD8 */ lwc1   $f4, %lo(ro_68)($at)
/* 2DDC */ addiu  $a3, $zero, 0x1
/* 2DE0 */ swc1   $f4, 0x298($s0)
/* 2DE4 */ lw     $t7, 0x0($t7)
/* 2DE8 */ lw     $a2, 0x28($sp)
/* 2DEC */ lw     $a0, 0x20($sp)
/* 2DF0 */ lw     $t8, 0x0($t7)
/* 2DF4 */ lw     $t9, 0x20($t8)  # gDLL_objfsa[7]
/* 2DF8 */ jalr   $t9
/* 2DFC */ nop
/* 2E00 */ lw     $gp, 0x18($sp)
/* 2E04 */ lw     $a0, 0x20($sp)
/* 2E08 */ or     $a1, $s0, $zero
/* 2E0C */ lw     $t0, GOT_gDLL_objfsa($gp)
/* 2E10 */ lw     $a2, 0x28($sp)
/* 2E14 */ addiu  $a3, $zero, 0x4
/* 2E18 */ lw     $t0, 0x0($t0)
/* 2E1C */ lw     $t1, 0x0($t0)
/* 2E20 */ lw     $t9, 0x30($t1)  # gDLL_objfsa[11]
/* 2E24 */ jalr   $t9
/* 2E28 */ nop
/* 2E2C */ lw     $gp, 0x18($sp)
/* 2E30 */ or     $v0, $zero, $zero
/* 2E34 */ lw     $ra, 0x1C($sp)
/* 2E38 */ lw     $s0, 0x14($sp)
/* 2E3C */ addiu  $sp, $sp, 0x20
/* 2E40 */ jr     $ra
/* 2E44 */ nop

# movement state 2: turn animation picked by the angle to the target
glabel DIM_Boss_stateTurn
/* 2E48 */ lui    $gp, 0x0
/* 2E4C */ ori    $gp, $gp, 0x0
/* 2E50 */ nop
/* 2E54 */ addiu  $sp, $sp, -0x30
/* 2E58 */ sw     $s0, 0x1C($sp)
/* 2E5C */ or     $s0, $a1, $zero
/* 2E60 */ sw     $ra, 0x24($sp)
/* 2E64 */ sw     $gp, 0x20($sp)
/* 2E68 */ sw     $a0, 0x30($sp)
/* 2E6C */ sw     $a2, 0x38($sp)
/* 2E70 */ lb     $t6, 0x33A($s0)
/* 2E74 */ mtc1   $zero, $f4
/* 2E78 */ addiu  $t0, $sp, 0x2C
/* 2E7C */ bnez   $t6, .L2EA4
/* 2E80 */ swc1   $f4, 0x278($s0)
/* 2E84 */ lb     $t7, 0x272($s0)
/* 2E88 */ lw     $t8, 0x30($sp)
/* 2E8C */ bnez   $t7, .L2EA4
/* 2E90 */ nop
/* 2E94 */ lh     $t9, 0xA0($t8)
/* 2E98 */ addiu  $at, $zero, 0x1
/* 2E9C */ bne    $t9, $at, .L2F2C
/* 2EA0 */ nop
.L2EA4:
/* 2EA4 */ lw     $t2, GOT_gDLL_baddiecontrol($gp)
/* 2EA8 */ lw     $a1, 0x2C8($s0)
/* 2EAC */ addiu  $t1, $sp, 0x2A
/* 2EB0 */ lw     $t2, 0x0($t2)
/* 2EB4 */ sw     $t1, 0x14($sp)
/* 2EB8 */ sw     $t0, 0x10($sp)
/* 2EBC */ lw     $t3, 0x0($t2)
/* 2EC0 */ lw     $a0, 0x30($sp)
/* 2EC4 */ addiu  $a2, $zero, 0x10
/* 2EC8 */ lw     $t9, 0x14($t3)  # gDLL_baddiecontrol[4]
/* 2ECC */ addiu  $a3, $sp, 0x2E
/* 2ED0 */ jalr   $t9
/* 2ED4 */ nop
/* 2ED8 */ lw     $gp, 0x20($sp)
/* 2EDC */ lhu    $t4, 0x2E($sp)
/* 2EE0 */ lw     $a0, 0x30($sp)
/* 2EE4 */ lw     $t6, GOT_data($gp)
/* 2EE8 */ lw     $t9, GOT_objSetAnim($gp)
/* 2EEC */ sll    $t5, $t4, 2
/* 2EF0 */ addiu  $t6, $t6, %lo(data_0)
/* 2EF4 */ addu   $t7, $t5, $t6
/* 2EF8 */ lw     $a1, 0x0($t7)
/* 2EFC */ addiu  $a2, $zero, 0x0
/* 2F00 */ jalr   $t9
/* 2F04 */ or     $a3, $zero, $zero
/* 2F08 */ lw     $gp, 0x20($sp)
/* 2F0C */ lhu    $t8, 0x2E($sp)
/* 2F10 */ lw     $t1, GOT_data($gp)
/* 2F14 */ sll    $t0, $t8, 2
/* 2F18 */ addiu  $t1, $t1, %lo(data_40)
/* 2F1C */ addu   $t2, $t0, $t1
/* 2F20 */ lwc1   $f6, 0x0($t2)
/* 2F24 */ sb     $zero, 0x33A($s0)
/* 2F28 */ swc1   $f6, 0x298($s0)
.L2F2C:
/* 2F2C */ lw     $t3, GOT_gDLL_objfsa($gp)
/* 2F30 */ lw     $a0, 0x30($sp)
/* 2F34 */ or     $a1, $s0, $zero
/* 2F38 */ lw     $t3, 0x0($t3)
/* 2F3C */ lw     $a2, 0x38($sp)
/* 2F40 */ addiu  $a3, $zero, 0x8
/* 2F44 */ lw     $t9, 0x0($t3)
/* 2F48 */ lw     $t9, 0x20($t9)  # gDLL_objfsa[7]
/* 2F4C */ jalr   $t9
/* 2F50 */ nop
/* 2F54 */ lw     $gp, 0x20($sp)
/* 2F58 */ or     $v0, $zero, $zero
/* 2F5C */ lw     $ra, 0x24($sp)
/* 2F60 */ lw     $s0, 0x1C($sp)
/* 2F64 */ addiu  $sp, $sp, 0x30
/* 2F68 */ jr     $ra
/* 2F6C */ nop

# movement state 3: one of two attack animations, the event shakes the camera
glabel DIM_Boss_stateStomp
/* 2F70 */ lui    $gp, 0x0
/* 2F74 */ ori    $gp, $gp, 0x0
/* 2F78 */ nop
/* 2F7C */ addiu  $sp, $sp, -0x30
/* 2F80 */ sw     $s1, 0x24($sp)
/* 2F84 */ sw     $s0, 0x20($sp)
/* 2F88 */ or     $s0, $a1, $zero
/* 2F8C */ or     $s1, $a0, $zero
/* 2F90 */ sw     $ra, 0x2C($sp)
/* 2F94 */ sw     $gp, 0x28($sp)
/* 2F98 */ sw     $a2, 0x38($sp)
/* 2F9C */ lw     $t9, GOT_objSetAttack($gp)
/* 2FA0 */ or     $a0, $s1, $zero
/* 2FA4 */ addiu  $a1, $zero, 0x9
/* 2FA8 */ addiu  $a2, $zero, 0x1
/* 2FAC */ jalr   $t9
/* 2FB0 */ addiu  $a3, $zero, -0x1
/* 2FB4 */ lb     $t6, 0x272($s0)
/* 2FB8 */ lw     $gp, 0x28($sp)
/* 2FBC */ beql   $t6, $zero, .L3070
/* 2FC0 */ lw     $v0, 0x308($s0)
/* 2FC4 */ mtc1   $zero, $f0
/* 2FC8 */ addiu  $t7, $zero, -0x1
/* 2FCC */ sh     $t7, 0xA2($s1)
/* 2FD0 */ swc1   $f0, 0x278($s0)
/* 2FD4 */ swc1   $f0, 0x27C($s0)
/* 2FD8 */ lw     $t9, GOT_mathRnd($gp)
/* 2FDC */ or     $a0, $zero, $zero
/* 2FE0 */ addiu  $a1, $zero, 0x1
/* 2FE4 */ jalr   $t9
/* 2FE8 */ nop
/* 2FEC */ mtc1   $zero, $f0
/* 2FF0 */ beqz   $v0, .L3034
/* 2FF4 */ lw     $gp, 0x28($sp)
/* 2FF8 */ lb     $t8, 0x272($s0)
/* 2FFC */ or     $a0, $s1, $zero
/* 3000 */ beqz   $t8, .L3024
/* 3004 */ nop
/* 3008 */ lw     $t9, GOT_objSetAnim($gp)
/* 300C */ mfc1   $a2, $f0
/* 3010 */ addiu  $a1, $zero, 0xB
/* 3014 */ jalr   $t9
/* 3018 */ or     $a3, $zero, $zero
/* 301C */ lw     $gp, 0x28($sp)
/* 3020 */ sb     $zero, 0x33A($s0)
.L3024:
/* 3024 */ lw     $at, GOT_ro($gp)
/* 3028 */ lwc1   $f4, %lo(ro_6C)($at)
/* 302C */ b      .L306C
/* 3030 */ swc1   $f4, 0x298($s0)
.L3034:
/* 3034 */ lb     $t9, 0x272($s0)
/* 3038 */ or     $a0, $s1, $zero
/* 303C */ beqz   $t9, .L3060
/* 3040 */ nop
/* 3044 */ lw     $t9, GOT_objSetAnim($gp)
/* 3048 */ mfc1   $a2, $f0
/* 304C */ addiu  $a1, $zero, 0x10
/* 3050 */ jalr   $t9
/* 3054 */ or     $a3, $zero, $zero
/* 3058 */ lw     $gp, 0x28($sp)
/* 305C */ sb     $zero, 0x33A($s0)
.L3060:
/* 3060 */ lw     $at, GOT_ro($gp)
/* 3064 */ lwc1   $f6, %lo(ro_70)($at)
/* 3068 */ swc1   $f6, 0x298($s0)
.L306C:
/* 306C */ lw     $v0, 0x308($s0)
.L3070:
/* 3070 */ addiu  $at, $zero, -0x201
/* 3074 */ andi   $t0, $v0, 0x200
/* 3078 */ beqz   $t0, .L309C
/* 307C */ nop
/* 3080 */ lw     $v1, GOT_data($gp)
/* 3084 */ and    $t1, $v0, $at
/* 3088 */ sw     $t1, 0x308($s0)
/* 308C */ addiu  $v1, $v1, %lo(data_B0)
/* 3090 */ lw     $t2, 0x0($v1)
/* 3094 */ ori    $t3, $t2, 0x5
/* 3098 */ sw     $t3, 0x0($v1)
.L309C:
/* 309C */ lw     $t9, GOT_mathRnd($gp)
/* 30A0 */ or     $a0, $zero, $zero
/* 30A4 */ addiu  $a1, $zero, 0x1
/* 30A8 */ jalr   $t9
/* 30AC */ nop
/* 30B0 */ lw     $gp, 0x28($sp)
/* 30B4 */ or     $a0, $s1, $zero
/* 30B8 */ or     $a1, $s0, $zero
/* 30BC */ lw     $t5, GOT_gDLL_objfsa($gp)
/* 30C0 */ lw     $t4, GOT_data($gp)
/* 30C4 */ or     $a2, $zero, $zero
/* 30C8 */ lw     $t5, 0x0($t5)
/* 30CC */ addiu  $t4, $t4, %lo(data_88)
/* 30D0 */ sw     $t4, 0x10($sp)
/* 30D4 */ lw     $t6, 0x0($t5)
/* 30D8 */ or     $a3, $v0, $zero
/* 30DC */ lw     $t9, 0x34($t6)  # gDLL_objfsa[12]
/* 30E0 */ jalr   $t9
/* 30E4 */ nop
/* 30E8 */ lw     $gp, 0x28($sp)
/* 30EC */ or     $a0, $s1, $zero
/* 30F0 */ or     $a1, $s0, $zero
/* 30F4 */ lw     $t7, GOT_gDLL_objfsa($gp)
/* 30F8 */ lw     $a2, 0x38($sp)
/* 30FC */ addiu  $a3, $zero, 0xF0
/* 3100 */ lw     $t7, 0x0($t7)
/* 3104 */ lw     $t8, 0x0($t7)
/* 3108 */ lw     $t9, 0x30($t8)  # gDLL_objfsa[11]
/* 310C */ jalr   $t9
/* 3110 */ nop
/* 3114 */ lw     $gp, 0x28($sp)
/* 3118 */ or     $v0, $zero, $zero
/* 311C */ lw     $ra, 0x2C($sp)
/* 3120 */ lw     $s0, 0x20($sp)
/* 3124 */ lw     $s1, 0x24($sp)
/* 3128 */ jr     $ra
/* 312C */ addiu  $sp, $sp, 0x30

# movement state 4: animation 0x11; its event makes the boss spit
glabel DIM_Boss_stateSpit
/* 3130 */ lui    $gp, 0x0
/* 3134 */ ori    $gp, $gp, 0x0
/* 3138 */ nop
/* 313C */ addiu  $sp, $sp, -0x28
/* 3140 */ sw     $s0, 0x1C($sp)
/* 3144 */ or     $s0, $a1, $zero
/* 3148 */ sw     $ra, 0x24($sp)
/* 314C */ sw     $gp, 0x20($sp)
/* 3150 */ sw     $a2, 0x30($sp)
/* 3154 */ lb     $v0, 0x272($s0)
/* 3158 */ beqz   $v0, .L31AC
/* 315C */ nop
/* 3160 */ lw     $at, GOT_ro($gp)
/* 3164 */ addiu  $a1, $zero, 0x11
/* 3168 */ lwc1   $f4, %lo(ro_74)($at)
/* 316C */ beqz   $v0, .L3194
/* 3170 */ swc1   $f4, 0x298($s0)
/* 3174 */ lw     $t9, GOT_objSetAnim($gp)
/* 3178 */ addiu  $a2, $zero, 0x0
/* 317C */ or     $a3, $zero, $zero
/* 3180 */ jalr   $t9
/* 3184 */ sw     $a0, 0x28($sp)
/* 3188 */ lw     $gp, 0x20($sp)
/* 318C */ lw     $a0, 0x28($sp)
/* 3190 */ sb     $zero, 0x33A($s0)
.L3194:
/* 3194 */ mtc1   $zero, $f6
/* 3198 */ mtc1   $zero, $f8
/* 319C */ addiu  $t6, $zero, -0x1
/* 31A0 */ sh     $t6, 0xA2($a0)
/* 31A4 */ swc1   $f6, 0x278($s0)
/* 31A8 */ swc1   $f8, 0x27C($s0)
.L31AC:
/* 31AC */ lw     $at, GOT_ro($gp)
/* 31B0 */ lwc1   $f0, 0x98($a0)
/* 31B4 */ lwc1   $f10, %lo(ro_78)($at)
/* 31B8 */ c.lt.s $f10, $f0
/* 31BC */ nop
/* 31C0 */ bc1f   .L31E4
/* 31C4 */ nop
/* 31C8 */ lw     $v0, GOT_data($gp)
/* 31CC */ addiu  $at, $zero, -0x41
/* 31D0 */ addiu  $v0, $v0, %lo(data_B0)
/* 31D4 */ lw     $t7, 0x0($v0)
/* 31D8 */ and    $t8, $t7, $at
/* 31DC */ b      .L3210
/* 31E0 */ sw     $t8, 0x0($v0)
.L31E4:
/* 31E4 */ lw     $at, GOT_ro($gp)
/* 31E8 */ lwc1   $f16, %lo(ro_7C)($at)
/* 31EC */ c.lt.s $f16, $f0
/* 31F0 */ nop
/* 31F4 */ bc1fl  .L3214
/* 31F8 */ lw     $t1, 0x308($s0)
/* 31FC */ lw     $v0, GOT_data($gp)
/* 3200 */ addiu  $v0, $v0, %lo(data_B0)
/* 3204 */ lw     $t9, 0x0($v0)
/* 3208 */ ori    $t0, $t9, 0x40
/* 320C */ sw     $t0, 0x0($v0)
.L3210:
/* 3210 */ lw     $t1, 0x308($s0)
.L3214:
/* 3214 */ lw     $v0, GOT_data($gp)
/* 3218 */ andi   $t2, $t1, 0x200
/* 321C */ beqz   $t2, .L3244
/* 3220 */ addiu  $v0, $v0, %lo(data_B0)
/* 3224 */ lw     $t3, 0x0($v0)
/* 3228 */ lui    $at, 0x1
/* 322C */ or     $t4, $t3, $at
/* 3230 */ sw     $t4, 0x0($v0)
/* 3234 */ lw     $t5, 0x308($s0)
/* 3238 */ addiu  $at, $zero, -0x201
/* 323C */ and    $t6, $t5, $at
/* 3240 */ sw     $t6, 0x308($s0)
.L3244:
/* 3244 */ lw     $t8, GOT_gDLL_objfsa($gp)
/* 3248 */ lw     $t7, GOT_data($gp)
/* 324C */ sw     $a0, 0x28($sp)
/* 3250 */ lw     $t8, 0x0($t8)
/* 3254 */ addiu  $t7, $t7, %lo(data_88)
/* 3258 */ sw     $t7, 0x10($sp)
/* 325C */ lw     $t9, 0x0($t8)
/* 3260 */ or     $a1, $s0, $zero
/* 3264 */ or     $a2, $zero, $zero
/* 3268 */ lw     $t9, 0x34($t9)  # gDLL_objfsa[12]
/* 326C */ addiu  $a3, $zero, 0x3
/* 3270 */ jalr   $t9
/* 3274 */ nop
/* 3278 */ lw     $gp, 0x20($sp)
/* 327C */ lw     $a0, 0x28($sp)
/* 3280 */ or     $a1, $s0, $zero
/* 3284 */ lw     $t0, GOT_gDLL_objfsa($gp)
/* 3288 */ lw     $a2, 0x30($sp)
/* 328C */ addiu  $a3, $zero, 0xF0
/* 3290 */ lw     $t0, 0x0($t0)
/* 3294 */ lw     $t1, 0x0($t0)
/* 3298 */ lw     $t9, 0x30($t1)  # gDLL_objfsa[11]
/* 329C */ jalr   $t9
/* 32A0 */ nop
/* 32A4 */ lw     $gp, 0x20($sp)
/* 32A8 */ or     $v0, $zero, $zero
/* 32AC */ lw     $ra, 0x24($sp)
/* 32B0 */ lw     $s0, 0x1C($sp)
/* 32B4 */ addiu  $sp, $sp, 0x28
/* 32B8 */ jr     $ra
/* 32BC */ nop

# movement state 5: same animation as state 4 but five times as fast
glabel DIM_Boss_stateSpitFast
/* 32C0 */ lui    $gp, 0x0
/* 32C4 */ ori    $gp, $gp, 0x0
/* 32C8 */ nop
/* 32CC */ addiu  $sp, $sp, -0x28
/* 32D0 */ sw     $s0, 0x1C($sp)
/* 32D4 */ or     $s0, $a1, $zero
/* 32D8 */ sw     $ra, 0x24($sp)
/* 32DC */ sw     $gp, 0x20($sp)
/* 32E0 */ sw     $a2, 0x30($sp)
/* 32E4 */ lb     $v0, 0x272($s0)
/* 32E8 */ beqz   $v0, .L333C
/* 32EC */ nop
/* 32F0 */ lw     $at, GOT_ro($gp)
/* 32F4 */ addiu  $a1, $zero, 0x11
/* 32F8 */ lwc1   $f4, %lo(ro_80)($at)
/* 32FC */ beqz   $v0, .L3324
/* 3300 */ swc1   $f4, 0x298($s0)
/* 3304 */ lw     $t9, GOT_objSetAnim($gp)
/* 3308 */ addiu  $a2, $zero, 0x0
/* 330C */ or     $a3, $zero, $zero
/* 3310 */ jalr   $t9
/* 3314 */ sw     $a0, 0x28($sp)
/* 3318 */ lw     $gp, 0x20($sp)
/* 331C */ lw     $a0, 0x28($sp)
/* 3320 */ sb     $zero, 0x33A($s0)
.L3324:
/* 3324 */ mtc1   $zero, $f6
/* 3328 */ mtc1   $zero, $f8
/* 332C */ addiu  $t6, $zero, -0x1
/* 3330 */ sh     $t6, 0xA2($a0)
/* 3334 */ swc1   $f6, 0x278($s0)
/* 3338 */ swc1   $f8, 0x27C($s0)
.L333C:
/* 333C */ lw     $at, GOT_ro($gp)
/* 3340 */ lwc1   $f0, 0x98($a0)
/* 3344 */ lwc1   $f10, %lo(ro_84)($at)
/* 3348 */ c.lt.s $f10, $f0
/* 334C */ nop
/* 3350 */ bc1fl  .L3378
/* 3354 */ lui    $at, 0x3E80
/* 3358 */ lw     $v0, GOT_data($gp)
/* 335C */ addiu  $at, $zero, -0x41
/* 3360 */ addiu  $v0, $v0, %lo(data_B0)
/* 3364 */ lw     $t7, 0x0($v0)
/* 3368 */ and    $t8, $t7, $at
/* 336C */ b      .L33A4
/* 3370 */ sw     $t8, 0x0($v0)
/* 3374 */ lui    $at, 0x3E80
.L3378:
/* 3378 */ mtc1   $at, $f16
/* 337C */ nop
/* 3380 */ c.lt.s $f16, $f0
/* 3384 */ nop
/* 3388 */ bc1fl  .L33A8
/* 338C */ lw     $t1, 0x308($s0)
/* 3390 */ lw     $v0, GOT_data($gp)
/* 3394 */ addiu  $v0, $v0, %lo(data_B0)
/* 3398 */ lw     $t9, 0x0($v0)
/* 339C */ ori    $t0, $t9, 0x40
/* 33A0 */ sw     $t0, 0x0($v0)
.L33A4:
/* 33A4 */ lw     $t1, 0x308($s0)
.L33A8:
/* 33A8 */ lw     $v0, GOT_data($gp)
/* 33AC */ andi   $t2, $t1, 0x1
/* 33B0 */ beqz   $t2, .L33C8
/* 33B4 */ addiu  $v0, $v0, %lo(data_B0)
/* 33B8 */ lw     $t3, 0x0($v0)
/* 33BC */ lui    $at, 0x1
/* 33C0 */ or     $t4, $t3, $at
/* 33C4 */ sw     $t4, 0x0($v0)
.L33C8:
/* 33C8 */ lw     $t6, GOT_gDLL_objfsa($gp)
/* 33CC */ lw     $t5, GOT_data($gp)
/* 33D0 */ sw     $a0, 0x28($sp)
/* 33D4 */ lw     $t6, 0x0($t6)
/* 33D8 */ addiu  $t5, $t5, %lo(data_88)
/* 33DC */ sw     $t5, 0x10($sp)
/* 33E0 */ lw     $t7, 0x0($t6)
/* 33E4 */ or     $a1, $s0, $zero
/* 33E8 */ or     $a2, $zero, $zero
/* 33EC */ lw     $t9, 0x34($t7)  # gDLL_objfsa[12]
/* 33F0 */ addiu  $a3, $zero, 0x3
/* 33F4 */ jalr   $t9
/* 33F8 */ nop
/* 33FC */ lw     $gp, 0x20($sp)
/* 3400 */ lw     $a0, 0x28($sp)
/* 3404 */ or     $a1, $s0, $zero
/* 3408 */ lw     $t8, GOT_gDLL_objfsa($gp)
/* 340C */ lw     $a2, 0x30($sp)
/* 3410 */ addiu  $a3, $zero, 0xF0
/* 3414 */ lw     $t8, 0x0($t8)
/* 3418 */ lw     $t0, 0x0($t8)
/* 341C */ lw     $t9, 0x30($t0)  # gDLL_objfsa[11]
/* 3420 */ jalr   $t9
/* 3424 */ nop
/* 3428 */ lw     $gp, 0x20($sp)
/* 342C */ or     $v0, $zero, $zero
/* 3430 */ lw     $ra, 0x24($sp)
/* 3434 */ lw     $s0, 0x1C($sp)
/* 3438 */ addiu  $sp, $sp, 0x28
/* 343C */ jr     $ra
/* 3440 */ nop

# movement state 6: animation 0x12 with breath particles from the mouth, then state 7
glabel DIM_Boss_stateBreath
/* 3444 */ lui    $gp, 0x0
/* 3448 */ ori    $gp, $gp, 0x0
/* 344C */ nop
/* 3450 */ addiu  $sp, $sp, -0x28
/* 3454 */ sw     $s0, 0x1C($sp)
/* 3458 */ or     $s0, $a1, $zero
/* 345C */ sw     $ra, 0x24($sp)
/* 3460 */ sw     $gp, 0x20($sp)
/* 3464 */ sw     $a2, 0x30($sp)
/* 3468 */ lb     $v0, 0x272($s0)
/* 346C */ beqz   $v0, .L34C0
/* 3470 */ nop
/* 3474 */ lw     $at, GOT_ro($gp)
/* 3478 */ addiu  $a1, $zero, 0x12
/* 347C */ lwc1   $f4, %lo(ro_88)($at)
/* 3480 */ beqz   $v0, .L34A8
/* 3484 */ swc1   $f4, 0x298($s0)
/* 3488 */ lw     $t9, GOT_objSetAnim($gp)
/* 348C */ addiu  $a2, $zero, 0x0
/* 3490 */ or     $a3, $zero, $zero
/* 3494 */ jalr   $t9
/* 3498 */ sw     $a0, 0x28($sp)
/* 349C */ lw     $gp, 0x20($sp)
/* 34A0 */ lw     $a0, 0x28($sp)
/* 34A4 */ sb     $zero, 0x33A($s0)
.L34A8:
/* 34A8 */ mtc1   $zero, $f6
/* 34AC */ mtc1   $zero, $f8
/* 34B0 */ addiu  $t6, $zero, -0x1
/* 34B4 */ sh     $t6, 0xA2($a0)
/* 34B8 */ swc1   $f6, 0x278($s0)
/* 34BC */ swc1   $f8, 0x27C($s0)
.L34C0:
/* 34C0 */ lw     $at, GOT_ro($gp)
/* 34C4 */ lwc1   $f0, 0x98($a0)
/* 34C8 */ lwc1   $f10, %lo(ro_8C)($at)
/* 34CC */ c.lt.s $f10, $f0
/* 34D0 */ nop
/* 34D4 */ bc1t   .L34E8
/* 34D8 */ nop
/* 34DC */ lb     $t7, 0x33A($s0)
/* 34E0 */ beqz   $t7, .L34F0
/* 34E4 */ nop
.L34E8:
/* 34E8 */ b      .L3584
/* 34EC */ addiu  $v0, $zero, 0x8
.L34F0:
/* 34F0 */ lw     $at, GOT_ro($gp)
/* 34F4 */ lwc1   $f16, %lo(ro_90)($at)
/* 34F8 */ c.lt.s $f16, $f0
/* 34FC */ nop
/* 3500 */ bc1f   .L351C
/* 3504 */ nop
/* 3508 */ lw     $v0, GOT_data($gp)
/* 350C */ addiu  $v0, $v0, %lo(data_B0)
/* 3510 */ lw     $t8, 0x0($v0)
/* 3514 */ ori    $t9, $t8, 0x10
/* 3518 */ sw     $t9, 0x0($v0)
.L351C:
/* 351C */ lw     $t1, GOT_gDLL_objfsa($gp)
/* 3520 */ lw     $t0, GOT_data($gp)
/* 3524 */ sw     $a0, 0x28($sp)
/* 3528 */ lw     $t1, 0x0($t1)
/* 352C */ addiu  $t0, $t0, %lo(data_88)
/* 3530 */ sw     $t0, 0x10($sp)
/* 3534 */ lw     $t2, 0x0($t1)
/* 3538 */ or     $a1, $s0, $zero
/* 353C */ or     $a2, $zero, $zero
/* 3540 */ lw     $t9, 0x34($t2)  # gDLL_objfsa[12]
/* 3544 */ addiu  $a3, $zero, 0x5
/* 3548 */ jalr   $t9
/* 354C */ nop
/* 3550 */ lw     $gp, 0x20($sp)
/* 3554 */ lw     $a0, 0x28($sp)
/* 3558 */ or     $a1, $s0, $zero
/* 355C */ lw     $t3, GOT_gDLL_objfsa($gp)
/* 3560 */ lw     $a2, 0x30($sp)
/* 3564 */ addiu  $a3, $zero, 0xF0
/* 3568 */ lw     $t3, 0x0($t3)
/* 356C */ lw     $t4, 0x0($t3)
/* 3570 */ lw     $t9, 0x30($t4)  # gDLL_objfsa[11]
/* 3574 */ jalr   $t9
/* 3578 */ nop
/* 357C */ lw     $gp, 0x20($sp)
/* 3580 */ or     $v0, $zero, $zero
.L3584:
/* 3584 */ lw     $ra, 0x24($sp)
/* 3588 */ lw     $s0, 0x1C($sp)
/* 358C */ addiu  $sp, $sp, 0x28
/* 3590 */ jr     $ra
/* 3594 */ nop

# movement state 7: animation 0x13, comes after the breath
glabel DIM_Boss_stateAfterBreath
/* 3598 */ lui    $gp, 0x0
/* 359C */ ori    $gp, $gp, 0x0
/* 35A0 */ nop
/* 35A4 */ addiu  $sp, $sp, -0x30
/* 35A8 */ sw     $s1, 0x24($sp)
/* 35AC */ sw     $s0, 0x20($sp)
/* 35B0 */ or     $s0, $a1, $zero
/* 35B4 */ or     $s1, $a0, $zero
/* 35B8 */ sw     $ra, 0x2C($sp)
/* 35BC */ sw     $gp, 0x28($sp)
/* 35C0 */ sw     $a2, 0x38($sp)
/* 35C4 */ lw     $t9, GOT_objSetAttack($gp)
/* 35C8 */ or     $a0, $s1, $zero
/* 35CC */ addiu  $a1, $zero, 0x9
/* 35D0 */ addiu  $a2, $zero, 0x1
/* 35D4 */ jalr   $t9
/* 35D8 */ addiu  $a3, $zero, -0x1
/* 35DC */ lb     $v0, 0x272($s0)
/* 35E0 */ lw     $gp, 0x28($sp)
/* 35E4 */ beqz   $v0, .L3634
/* 35E8 */ nop
/* 35EC */ lw     $at, GOT_ro($gp)
/* 35F0 */ or     $a0, $s1, $zero
/* 35F4 */ lwc1   $f4, %lo(ro_94)($at)
/* 35F8 */ beqz   $v0, .L361C
/* 35FC */ swc1   $f4, 0x298($s0)
/* 3600 */ lw     $t9, GOT_objSetAnim($gp)
/* 3604 */ addiu  $a1, $zero, 0x13
/* 3608 */ addiu  $a2, $zero, 0x0
/* 360C */ jalr   $t9
/* 3610 */ or     $a3, $zero, $zero
/* 3614 */ lw     $gp, 0x28($sp)
/* 3618 */ sb     $zero, 0x33A($s0)
.L361C:
/* 361C */ mtc1   $zero, $f6
/* 3620 */ mtc1   $zero, $f8
/* 3624 */ addiu  $t6, $zero, -0x1
/* 3628 */ sh     $t6, 0xA2($s1)
/* 362C */ swc1   $f6, 0x278($s0)
/* 3630 */ swc1   $f8, 0x27C($s0)
.L3634:
/* 3634 */ lw     $t8, GOT_gDLL_objfsa($gp)
/* 3638 */ lw     $t7, GOT_data($gp)
/* 363C */ or     $a0, $s1, $zero
/* 3640 */ lw     $t8, 0x0($t8)
/* 3644 */ addiu  $t7, $t7, %lo(data_88)
/* 3648 */ sw     $t7, 0x10($sp)
/* 364C */ lw     $t9, 0x0($t8)
/* 3650 */ or     $a1, $s0, $zero
/* 3654 */ or     $a2, $zero, $zero
/* 3658 */ lw     $t9, 0x34($t9)  # gDLL_objfsa[12]
/* 365C */ addiu  $a3, $zero, 0x1
/* 3660 */ jalr   $t9
/* 3664 */ nop
/* 3668 */ lw     $gp, 0x28($sp)
/* 366C */ or     $a0, $s1, $zero
/* 3670 */ or     $a1, $s0, $zero
/* 3674 */ lw     $t0, GOT_gDLL_objfsa($gp)
/* 3678 */ lw     $a2, 0x38($sp)
/* 367C */ addiu  $a3, $zero, 0xF0
/* 3680 */ lw     $t0, 0x0($t0)
/* 3684 */ lw     $t1, 0x0($t0)
/* 3688 */ lw     $t9, 0x30($t1)  # gDLL_objfsa[11]
/* 368C */ jalr   $t9
/* 3690 */ nop
/* 3694 */ lw     $gp, 0x28($sp)
/* 3698 */ or     $v0, $zero, $zero
/* 369C */ lw     $ra, 0x2C($sp)
/* 36A0 */ lw     $s0, 0x20($sp)
/* 36A4 */ lw     $s1, 0x24($sp)
/* 36A8 */ jr     $ra
/* 36AC */ addiu  $sp, $sp, 0x30

# movement state 8: one of two standing animations with roar sounds, chosen from afar
glabel DIM_Boss_stateRoar
/* 36B0 */ lui    $gp, 0x0
/* 36B4 */ ori    $gp, $gp, 0x0
/* 36B8 */ nop
/* 36BC */ addiu  $sp, $sp, -0x30
/* 36C0 */ sw     $s1, 0x24($sp)
/* 36C4 */ sw     $s0, 0x20($sp)
/* 36C8 */ or     $s0, $a1, $zero
/* 36CC */ or     $s1, $a0, $zero
/* 36D0 */ sw     $ra, 0x2C($sp)
/* 36D4 */ sw     $gp, 0x28($sp)
/* 36D8 */ sw     $a2, 0x38($sp)
/* 36DC */ lb     $t6, 0x272($s0)
/* 36E0 */ addiu  $t7, $zero, -0x1
/* 36E4 */ beqz   $t6, .L3784
/* 36E8 */ nop
/* 36EC */ mtc1   $zero, $f0
/* 36F0 */ lw     $at, GOT_ro($gp)
/* 36F4 */ sh     $t7, 0xA2($s1)
/* 36F8 */ swc1   $f0, 0x278($s0)
/* 36FC */ swc1   $f0, 0x27C($s0)
/* 3700 */ lwc1   $f4, %lo(ro_98)($at)
/* 3704 */ or     $a0, $zero, $zero
/* 3708 */ addiu  $a1, $zero, 0x1
/* 370C */ swc1   $f4, 0x298($s0)
/* 3710 */ lw     $t9, GOT_mathRnd($gp)
/* 3714 */ jalr   $t9
/* 3718 */ nop
/* 371C */ mtc1   $zero, $f0
/* 3720 */ beqz   $v0, .L3758
/* 3724 */ lw     $gp, 0x28($sp)
/* 3728 */ lb     $t8, 0x272($s0)
/* 372C */ or     $a0, $s1, $zero
/* 3730 */ beqz   $t8, .L3784
/* 3734 */ nop
/* 3738 */ lw     $t9, GOT_objSetAnim($gp)
/* 373C */ mfc1   $a2, $f0
/* 3740 */ addiu  $a1, $zero, 0xD
/* 3744 */ jalr   $t9
/* 3748 */ or     $a3, $zero, $zero
/* 374C */ lw     $gp, 0x28($sp)
/* 3750 */ b      .L3784
/* 3754 */ sb     $zero, 0x33A($s0)
.L3758:
/* 3758 */ lb     $t9, 0x272($s0)
/* 375C */ or     $a0, $s1, $zero
/* 3760 */ beqz   $t9, .L3784
/* 3764 */ nop
/* 3768 */ lw     $t9, GOT_objSetAnim($gp)
/* 376C */ mfc1   $a2, $f0
/* 3770 */ addiu  $a1, $zero, 0xC
/* 3774 */ jalr   $t9
/* 3778 */ or     $a3, $zero, $zero
/* 377C */ lw     $gp, 0x28($sp)
/* 3780 */ sb     $zero, 0x33A($s0)
.L3784:
/* 3784 */ lw     $t1, GOT_gDLL_objfsa($gp)
/* 3788 */ lw     $t0, GOT_data($gp)
/* 378C */ or     $a0, $s1, $zero
/* 3790 */ lw     $t1, 0x0($t1)
/* 3794 */ addiu  $t0, $t0, %lo(data_88)
/* 3798 */ sw     $t0, 0x10($sp)
/* 379C */ lw     $t2, 0x0($t1)
/* 37A0 */ or     $a1, $s0, $zero
/* 37A4 */ or     $a2, $zero, $zero
/* 37A8 */ lw     $t9, 0x34($t2)  # gDLL_objfsa[12]
/* 37AC */ or     $a3, $zero, $zero
/* 37B0 */ jalr   $t9
/* 37B4 */ nop
/* 37B8 */ lw     $gp, 0x28($sp)
/* 37BC */ or     $a0, $s1, $zero
/* 37C0 */ or     $a1, $s0, $zero
/* 37C4 */ lw     $t4, GOT_gDLL_objfsa($gp)
/* 37C8 */ lw     $t3, GOT_data($gp)
/* 37CC */ addiu  $a2, $zero, 0x7
/* 37D0 */ lw     $t4, 0x0($t4)
/* 37D4 */ addiu  $t3, $t3, %lo(data_88)
/* 37D8 */ sw     $t3, 0x10($sp)
/* 37DC */ lw     $t5, 0x0($t4)
/* 37E0 */ addiu  $a3, $zero, 0x1
/* 37E4 */ lw     $t9, 0x34($t5)  # gDLL_objfsa[12]
/* 37E8 */ jalr   $t9
/* 37EC */ nop
/* 37F0 */ lw     $gp, 0x28($sp)
/* 37F4 */ or     $v0, $zero, $zero
/* 37F8 */ lw     $ra, 0x2C($sp)
/* 37FC */ lw     $s0, 0x20($sp)
/* 3800 */ lw     $s1, 0x24($sp)
/* 3804 */ jr     $ra
/* 3808 */ addiu  $sp, $sp, 0x30

# movement state 9: attack against a near player; strong shake, sets bit 0x26B
glabel DIM_Boss_stateSlam
/* 380C */ lui    $gp, 0x0
/* 3810 */ ori    $gp, $gp, 0x0
/* 3814 */ nop
/* 3818 */ addiu  $sp, $sp, -0x30
/* 381C */ sw     $s0, 0x24($sp)
/* 3820 */ mtc1   $zero, $f0
/* 3824 */ or     $s0, $a1, $zero
/* 3828 */ sw     $ra, 0x2C($sp)
/* 382C */ sw     $gp, 0x28($sp)
/* 3830 */ sw     $a0, 0x30($sp)
/* 3834 */ sw     $a2, 0x38($sp)
/* 3838 */ lw     $at, GOT_ro($gp)
/* 383C */ addiu  $a1, $zero, 0xA
/* 3840 */ addiu  $a2, $zero, 0x1
/* 3844 */ lwc1   $f4, %lo(ro_9C)($at)
/* 3848 */ swc1   $f0, 0x278($s0)
/* 384C */ swc1   $f0, 0x27C($s0)
/* 3850 */ swc1   $f4, 0x298($s0)
/* 3854 */ lw     $t9, GOT_objSetAttack($gp)
/* 3858 */ lw     $a0, 0x30($sp)
/* 385C */ addiu  $a3, $zero, -0x1
/* 3860 */ jalr   $t9
/* 3864 */ nop
/* 3868 */ lb     $t6, 0x272($s0)
/* 386C */ lw     $gp, 0x28($sp)
/* 3870 */ lw     $a0, 0x30($sp)
/* 3874 */ beql   $t6, $zero, .L389C
/* 3878 */ lw     $t7, 0x308($s0)
/* 387C */ lw     $t9, GOT_objSetAnim($gp)
/* 3880 */ addiu  $a1, $zero, 0xF
/* 3884 */ addiu  $a2, $zero, 0x0
/* 3888 */ jalr   $t9
/* 388C */ or     $a3, $zero, $zero
/* 3890 */ lw     $gp, 0x28($sp)
/* 3894 */ sb     $zero, 0x33A($s0)
/* 3898 */ lw     $t7, 0x308($s0)
.L389C:
/* 389C */ andi   $t8, $t7, 0x1
/* 38A0 */ beql   $t8, $zero, .L3938
/* 38A4 */ or     $v0, $zero, $zero
/* 38A8 */ lw     $v0, GOT_data($gp)
/* 38AC */ lw     $t1, GOT_gDLL_amsfx($gp)
/* 38B0 */ sw     $zero, 0x10($sp)
/* 38B4 */ addiu  $v0, $v0, %lo(data_B0)
/* 38B8 */ lw     $t9, 0x0($v0)
/* 38BC */ sw     $zero, 0x14($sp)
/* 38C0 */ sw     $zero, 0x18($sp)
/* 38C4 */ ori    $t0, $t9, 0x4004
/* 38C8 */ sw     $t0, 0x0($v0)
/* 38CC */ lw     $t1, 0x0($t1)
/* 38D0 */ lw     $a0, 0x30($sp)
/* 38D4 */ addiu  $a1, $zero, 0x3BF
/* 38D8 */ lw     $t2, 0x0($t1)
/* 38DC */ addiu  $a2, $zero, 0x7F
/* 38E0 */ or     $a3, $zero, $zero
/* 38E4 */ lw     $t9, 0xC($t2)  # gDLL_amsfx[2]
/* 38E8 */ jalr   $t9
/* 38EC */ nop
/* 38F0 */ lw     $gp, 0x28($sp)
/* 38F4 */ lw     $t9, GOT_camEnableShakeOffset($gp)
/* 38F8 */ jalr   $t9
/* 38FC */ nop
/* 3900 */ lw     $gp, 0x28($sp)
/* 3904 */ lui    $at, 0x40E0
/* 3908 */ mtc1   $at, $f12
/* 390C */ lw     $t9, GOT_camSetShake($gp)
/* 3910 */ jalr   $t9
/* 3914 */ nop
/* 3918 */ lw     $gp, 0x28($sp)
/* 391C */ addiu  $a0, $zero, 0x26B
/* 3920 */ addiu  $a1, $zero, 0x1
/* 3924 */ lw     $t9, GOT_bitTableSet($gp)
/* 3928 */ jalr   $t9
/* 392C */ nop
/* 3930 */ lw     $gp, 0x28($sp)
/* 3934 */ or     $v0, $zero, $zero
.L3938:
/* 3938 */ lw     $ra, 0x2C($sp)
/* 393C */ lw     $s0, 0x24($sp)
/* 3940 */ addiu  $sp, $sp, 0x30
/* 3944 */ jr     $ra
/* 3948 */ nop

# movement state 10: set by a counted hit in the first fight, starts the light timer
glabel DIM_Boss_stateHitPhase1
/* 394C */ lui    $gp, 0x0
/* 3950 */ ori    $gp, $gp, 0x0
/* 3954 */ nop
/* 3958 */ addiu  $sp, $sp, -0x40
/* 395C */ sw     $s1, 0x2C($sp)
/* 3960 */ sw     $s0, 0x28($sp)
/* 3964 */ or     $s0, $a1, $zero
/* 3968 */ or     $s1, $a0, $zero
/* 396C */ sw     $ra, 0x34($sp)
/* 3970 */ sw     $gp, 0x30($sp)
/* 3974 */ sw     $a2, 0x48($sp)
/* 3978 */ lw     $t6, 0xB8($s1)
/* 397C */ sw     $t6, 0x3C($sp)
/* 3980 */ lb     $t7, 0x272($s0)
/* 3984 */ beqz   $t7, .L3A68
/* 3988 */ nop
/* 398C */ lw     $v0, GOT_data($gp)
/* 3990 */ lw     $t0, GOT_gDLL_amsfx($gp)
/* 3994 */ sw     $zero, 0x10($sp)
/* 3998 */ addiu  $v0, $v0, %lo(data_B0)
/* 399C */ lw     $t8, 0x0($v0)
/* 39A0 */ sw     $zero, 0x14($sp)
/* 39A4 */ sw     $zero, 0x18($sp)
/* 39A8 */ ori    $t9, $t8, 0x2000
/* 39AC */ sw     $t9, 0x0($v0)
/* 39B0 */ lw     $t0, 0x0($t0)
/* 39B4 */ or     $a0, $s1, $zero
/* 39B8 */ addiu  $a1, $zero, 0x380
/* 39BC */ lw     $t1, 0x0($t0)
/* 39C0 */ addiu  $a2, $zero, 0x7F
/* 39C4 */ or     $a3, $zero, $zero
/* 39C8 */ lw     $t9, 0xC($t1)  # gDLL_amsfx[2]
/* 39CC */ jalr   $t9
/* 39D0 */ nop
/* 39D4 */ lw     $gp, 0x30($sp)
/* 39D8 */ lw     $t9, GOT_camEnableShakeOffset($gp)
/* 39DC */ jalr   $t9
/* 39E0 */ nop
/* 39E4 */ lw     $gp, 0x30($sp)
/* 39E8 */ lui    $at, 0x4080
/* 39EC */ mtc1   $at, $f12
/* 39F0 */ lw     $t9, GOT_camSetShake($gp)
/* 39F4 */ jalr   $t9
/* 39F8 */ nop
/* 39FC */ lw     $gp, 0x30($sp)
/* 3A00 */ addiu  $t2, $zero, -0x1
/* 3A04 */ sh     $t2, 0xA2($s1)
/* 3A08 */ lw     $at, GOT_ro($gp)
/* 3A0C */ mtc1   $zero, $f0
/* 3A10 */ lb     $t3, 0x272($s0)
/* 3A14 */ lwc1   $f4, %lo(ro_A0)($at)
/* 3A18 */ swc1   $f0, 0x278($s0)
/* 3A1C */ swc1   $f0, 0x27C($s0)
/* 3A20 */ beqz   $t3, .L3A48
/* 3A24 */ swc1   $f4, 0x298($s0)
/* 3A28 */ lw     $t9, GOT_objSetAnim($gp)
/* 3A2C */ mfc1   $a2, $f0
/* 3A30 */ or     $a0, $s1, $zero
/* 3A34 */ addiu  $a1, $zero, 0xE
/* 3A38 */ jalr   $t9
/* 3A3C */ or     $a3, $zero, $zero
/* 3A40 */ lw     $gp, 0x30($sp)
/* 3A44 */ sb     $zero, 0x33A($s0)
.L3A48:
/* 3A48 */ lw     $v1, 0x3C($sp)
/* 3A4C */ addiu  $at, $zero, 0x1
/* 3A50 */ lh     $t4, 0x3B6($v1)
/* 3A54 */ bne    $t4, $at, .L3A68
/* 3A58 */ nop
/* 3A5C */ lw     $v0, 0x3F4($v1)
/* 3A60 */ addiu  $t5, $zero, 0x320
/* 3A64 */ sw     $t5, 0x0($v0)
.L3A68:
/* 3A68 */ lw     $t7, GOT_gDLL_objfsa($gp)
/* 3A6C */ lw     $t6, GOT_data($gp)
/* 3A70 */ or     $a0, $s1, $zero
/* 3A74 */ lw     $t7, 0x0($t7)
/* 3A78 */ addiu  $t6, $t6, %lo(data_80)
/* 3A7C */ sw     $t6, 0x10($sp)
/* 3A80 */ lw     $t8, 0x0($t7)
/* 3A84 */ or     $a1, $s0, $zero
/* 3A88 */ or     $a2, $zero, $zero
/* 3A8C */ lw     $t9, 0x34($t8)  # gDLL_objfsa[12]
/* 3A90 */ addiu  $a3, $zero, 0x1
/* 3A94 */ jalr   $t9
/* 3A98 */ nop
/* 3A9C */ lw     $gp, 0x30($sp)
/* 3AA0 */ or     $v0, $zero, $zero
/* 3AA4 */ lw     $ra, 0x34($sp)
/* 3AA8 */ lw     $s0, 0x28($sp)
/* 3AAC */ lw     $s1, 0x2C($sp)
/* 3AB0 */ jr     $ra
/* 3AB4 */ addiu  $sp, $sp, 0x40

# movement state 11: set by a counted hit in the second fight, speed by lives left
glabel DIM_Boss_stateHitPhase2
/* 3AB8 */ lui    $gp, 0x0
/* 3ABC */ ori    $gp, $gp, 0x0
/* 3AC0 */ nop
/* 3AC4 */ addiu  $sp, $sp, -0x38
/* 3AC8 */ sw     $s1, 0x2C($sp)
/* 3ACC */ sw     $s0, 0x28($sp)
/* 3AD0 */ or     $s0, $a1, $zero
/* 3AD4 */ or     $s1, $a0, $zero
/* 3AD8 */ sw     $ra, 0x34($sp)
/* 3ADC */ sw     $gp, 0x30($sp)
/* 3AE0 */ sw     $a2, 0x40($sp)
/* 3AE4 */ lw     $at, GOT_ro($gp)
/* 3AE8 */ lwc1   $f6, 0x98($s1)
/* 3AEC */ lwc1   $f4, %lo(ro_A4)($at)
/* 3AF0 */ c.lt.s $f4, $f6
/* 3AF4 */ nop
/* 3AF8 */ bc1fl  .L3B1C
/* 3AFC */ lb     $t8, 0x272($s0)
/* 3B00 */ lw     $v0, GOT_data($gp)
/* 3B04 */ addiu  $at, $zero, -0x21
/* 3B08 */ addiu  $v0, $v0, %lo(data_B0)
/* 3B0C */ lw     $t6, 0x0($v0)
/* 3B10 */ and    $t7, $t6, $at
/* 3B14 */ sw     $t7, 0x0($v0)
/* 3B18 */ lb     $t8, 0x272($s0)
.L3B1C:
/* 3B1C */ lw     $v0, GOT_data($gp)
/* 3B20 */ beqz   $t8, .L3BF0
/* 3B24 */ addiu  $v0, $v0, %lo(data_B0)
/* 3B28 */ lw     $t9, 0x0($v0)
/* 3B2C */ lw     $t1, GOT_gDLL_amsfx($gp)
/* 3B30 */ sw     $zero, 0x10($sp)
/* 3B34 */ ori    $t0, $t9, 0x8020
/* 3B38 */ sw     $t0, 0x0($v0)
/* 3B3C */ lw     $t1, 0x0($t1)
/* 3B40 */ sw     $zero, 0x14($sp)
/* 3B44 */ sw     $zero, 0x18($sp)
/* 3B48 */ lw     $t2, 0x0($t1)
/* 3B4C */ or     $a0, $s1, $zero
/* 3B50 */ addiu  $a1, $zero, 0x380
/* 3B54 */ lw     $t9, 0xC($t2)  # gDLL_amsfx[2]
/* 3B58 */ addiu  $a2, $zero, 0x7F
/* 3B5C */ or     $a3, $zero, $zero
/* 3B60 */ jalr   $t9
/* 3B64 */ nop
/* 3B68 */ lw     $gp, 0x30($sp)
/* 3B6C */ lw     $t9, GOT_camEnableShakeOffset($gp)
/* 3B70 */ jalr   $t9
/* 3B74 */ nop
/* 3B78 */ lw     $gp, 0x30($sp)
/* 3B7C */ lui    $at, 0x4080
/* 3B80 */ mtc1   $at, $f12
/* 3B84 */ lw     $t9, GOT_camSetShake($gp)
/* 3B88 */ jalr   $t9
/* 3B8C */ nop
/* 3B90 */ lw     $gp, 0x30($sp)
/* 3B94 */ addiu  $t3, $zero, -0x1
/* 3B98 */ sh     $t3, 0xA2($s1)
/* 3B9C */ lb     $t4, 0x348($s0)
/* 3BA0 */ lw     $at, GOT_ro($gp)
/* 3BA4 */ mtc1   $zero, $f0
/* 3BA8 */ addiu  $t5, $t4, 0x1
/* 3BAC */ mtc1   $t5, $f8
/* 3BB0 */ lwc1   $f16, %lo(ro_A8)($at)
/* 3BB4 */ lb     $t6, 0x272($s0)
/* 3BB8 */ cvt.s.w $f10, $f8
/* 3BBC */ or     $a0, $s1, $zero
/* 3BC0 */ swc1   $f0, 0x278($s0)
/* 3BC4 */ swc1   $f0, 0x27C($s0)
/* 3BC8 */ mul.s  $f18, $f10, $f16
/* 3BCC */ beqz   $t6, .L3BF0
/* 3BD0 */ swc1   $f18, 0x298($s0)
/* 3BD4 */ lw     $t9, GOT_objSetAnim($gp)
/* 3BD8 */ mfc1   $a2, $f0
/* 3BDC */ addiu  $a1, $zero, 0x15
/* 3BE0 */ jalr   $t9
/* 3BE4 */ or     $a3, $zero, $zero
/* 3BE8 */ lw     $gp, 0x30($sp)
/* 3BEC */ sb     $zero, 0x33A($s0)
.L3BF0:
/* 3BF0 */ lw     $t8, GOT_gDLL_objfsa($gp)
/* 3BF4 */ lw     $t7, GOT_data($gp)
/* 3BF8 */ or     $a0, $s1, $zero
/* 3BFC */ lw     $t8, 0x0($t8)
/* 3C00 */ addiu  $t7, $t7, %lo(data_80)
/* 3C04 */ sw     $t7, 0x10($sp)
/* 3C08 */ lw     $t0, 0x0($t8)
/* 3C0C */ or     $a1, $s0, $zero
/* 3C10 */ or     $a2, $zero, $zero
/* 3C14 */ lw     $t9, 0x34($t0)  # gDLL_objfsa[12]
/* 3C18 */ or     $a3, $zero, $zero
/* 3C1C */ jalr   $t9
/* 3C20 */ nop
/* 3C24 */ lw     $gp, 0x30($sp)
/* 3C28 */ or     $v0, $zero, $zero
/* 3C2C */ lw     $ra, 0x34($sp)
/* 3C30 */ lw     $s0, 0x28($sp)
/* 3C34 */ lw     $s1, 0x2C($sp)
/* 3C38 */ jr     $ra
/* 3C3C */ addiu  $sp, $sp, 0x38

# logic state 0: goes to the logic state for the phase in 0x3B6
glabel DIM_Boss_logicChoosePhase
/* 3C40 */ lui    $gp, 0x0
/* 3C44 */ ori    $gp, $gp, 0x0
/* 3C48 */ nop
/* 3C4C */ sw     $a1, 0x4($sp)
/* 3C50 */ sw     $a2, 0x8($sp)
/* 3C54 */ lw     $v0, 0xB8($a0)
/* 3C58 */ lhu    $t6, 0x3B6($v0)
/* 3C5C */ sltiu  $at, $t6, 0x5
/* 3C60 */ beql   $at, $zero, .L3CB0
/* 3C64 */ addiu  $v0, $zero, 0x2
/* 3C68 */ lw     $at, GOT_ro($gp)
/* 3C6C */ sll    $t6, $t6, 2
/* 3C70 */ addu   $at, $at, $t6
/* 3C74 */ lw     $t6, %lo(jtbl_AC)($at)
/* 3C78 */ addu   $t6, $t6, $gp
/* 3C7C */ jr     $t6
/* 3C80 */ nop
.L3C84:
/* 3C84 */ jr     $ra
/* 3C88 */ addiu  $v0, $zero, 0x5
.L3C8C:
/* 3C8C */ jr     $ra
/* 3C90 */ addiu  $v0, $zero, 0x6
.L3C94:
/* 3C94 */ jr     $ra
/* 3C98 */ addiu  $v0, $zero, 0x4
.L3C9C:
/* 3C9C */ jr     $ra
/* 3CA0 */ addiu  $v0, $zero, 0x2
.L3CA4:
/* 3CA4 */ jr     $ra
/* 3CA8 */ addiu  $v0, $zero, 0x2
/* 3CAC */ addiu  $v0, $zero, 0x2
.L3CB0:
/* 3CB0 */ jr     $ra
/* 3CB4 */ nop

# logic state 1: movement state 0 when the animation is over
glabel DIM_Boss_logicEndAnim
/* 3CB8 */ lui    $gp, 0x0
/* 3CBC */ ori    $gp, $gp, 0x0
/* 3CC0 */ nop
/* 3CC4 */ addiu  $sp, $sp, -0x20
/* 3CC8 */ sw     $ra, 0x1C($sp)
/* 3CCC */ sw     $gp, 0x18($sp)
/* 3CD0 */ sw     $a2, 0x28($sp)
/* 3CD4 */ lb     $t6, 0x33A($a1)
/* 3CD8 */ beql   $t6, $zero, .L3D04
/* 3CDC */ or     $v0, $zero, $zero
/* 3CE0 */ lw     $t7, GOT_gDLL_objfsa($gp)
/* 3CE4 */ or     $a2, $zero, $zero
/* 3CE8 */ lw     $t7, 0x0($t7)
/* 3CEC */ lw     $t8, 0x0($t7)
/* 3CF0 */ lw     $t9, 0x14($t8)  # gDLL_objfsa[4]
/* 3CF4 */ jalr   $t9
/* 3CF8 */ nop
/* 3CFC */ lw     $gp, 0x18($sp)
/* 3D00 */ or     $v0, $zero, $zero
.L3D04:
/* 3D04 */ lw     $ra, 0x1C($sp)
/* 3D08 */ addiu  $sp, $sp, 0x20
/* 3D0C */ jr     $ra
/* 3D10 */ nop

# logic state 2: goes to state 0 when the animation is over
glabel DIM_Boss_logicWaitAnim
/* 3D14 */ sw     $a0, 0x0($sp)
/* 3D18 */ sw     $a2, 0x8($sp)
/* 3D1C */ lb     $t6, 0x33A($a1)
/* 3D20 */ or     $v0, $zero, $zero
/* 3D24 */ beqz   $t6, .L3D34
/* 3D28 */ nop
/* 3D2C */ jr     $ra
/* 3D30 */ addiu  $v0, $zero, 0x1
.L3D34:
/* 3D34 */ jr     $ra
/* 3D38 */ nop

# logic state 3: clears target, frees the player's camera lock and sets the end bits
glabel DIM_Boss_logicEnd
/* 3D3C */ lui    $gp, 0x0
/* 3D40 */ ori    $gp, $gp, 0x0
/* 3D44 */ nop
/* 3D48 */ addiu  $sp, $sp, -0x28
/* 3D4C */ sw     $s0, 0x14($sp)
/* 3D50 */ or     $s0, $a0, $zero
/* 3D54 */ sw     $ra, 0x1C($sp)
/* 3D58 */ sw     $gp, 0x18($sp)
/* 3D5C */ sw     $a2, 0x30($sp)
/* 3D60 */ lw     $t9, GOT_objGetPlayer($gp)
/* 3D64 */ sw     $a1, 0x2C($sp)
/* 3D68 */ jalr   $t9
/* 3D6C */ nop
/* 3D70 */ lw     $t6, 0xB8($s0)
/* 3D74 */ lw     $a1, 0x2C($sp)
/* 3D78 */ lw     $gp, 0x18($sp)
/* 3D7C */ sw     $t6, 0x20($sp)
/* 3D80 */ lb     $t7, 0x273($a1)
/* 3D84 */ beql   $t7, $zero, .L3E90
/* 3D88 */ or     $v0, $zero, $zero
/* 3D8C */ sw     $zero, 0x2C8($a1)
/* 3D90 */ sb     $zero, 0x25B($a1)
/* 3D94 */ sb     $zero, 0x33D($a1)
/* 3D98 */ lw     $t9, GOT_objHitsOff($gp)
/* 3D9C */ sw     $v0, 0x24($sp)
/* 3DA0 */ or     $a0, $s0, $zero
/* 3DA4 */ jalr   $t9
/* 3DA8 */ nop
/* 3DAC */ lbu    $t8, 0xAF($s0)
/* 3DB0 */ lw     $a0, 0x24($sp)
/* 3DB4 */ lw     $gp, 0x18($sp)
/* 3DB8 */ ori    $t9, $t8, 0x8
/* 3DBC */ sb     $t9, 0xAF($s0)
/* 3DC0 */ lw     $t0, 0x68($a0)
/* 3DC4 */ or     $a1, $zero, $zero
/* 3DC8 */ lw     $t1, 0x0($t0)
/* 3DCC */ lw     $t9, 0xF8($t1)
/* 3DD0 */ jalr   $t9
/* 3DD4 */ nop
/* 3DD8 */ lw     $gp, 0x18($sp)
/* 3DDC */ or     $a0, $zero, $zero
/* 3DE0 */ lw     $t2, GOT_gDLL_camcontrol($gp)
/* 3DE4 */ lw     $t2, 0x0($t2)
/* 3DE8 */ lw     $t3, 0x0($t2)
/* 3DEC */ lw     $t9, 0x44($t3)  # gDLL_camcontrol[16]
/* 3DF0 */ jalr   $t9
/* 3DF4 */ nop
/* 3DF8 */ lbu    $t4, 0xAF($s0)
/* 3DFC */ lw     $t6, 0x4C($s0)
/* 3E00 */ lw     $gp, 0x18($sp)
/* 3E04 */ andi   $t5, $t4, 0xFF7F
/* 3E08 */ bnez   $t6, .L3E24
/* 3E0C */ sb     $t5, 0xAF($s0)
/* 3E10 */ lw     $t9, GOT_objFreeObject($gp)
/* 3E14 */ or     $a0, $s0, $zero
/* 3E18 */ jalr   $t9
/* 3E1C */ nop
/* 3E20 */ lw     $gp, 0x18($sp)
.L3E24:
/* 3E24 */ lw     $t9, GOT_objGetPlayer($gp)
/* 3E28 */ jalr   $t9
/* 3E2C */ nop
/* 3E30 */ lw     $gp, 0x18($sp)
/* 3E34 */ or     $a0, $v0, $zero
/* 3E38 */ lui    $a1, 0xE
/* 3E3C */ lw     $t9, GOT_objSendMessage($gp)
/* 3E40 */ or     $a2, $s0, $zero
/* 3E44 */ or     $a3, $zero, $zero
/* 3E48 */ jalr   $t9
/* 3E4C */ nop
/* 3E50 */ lw     $gp, 0x18($sp)
/* 3E54 */ lw     $t7, 0x20($sp)
/* 3E58 */ or     $a1, $zero, $zero
/* 3E5C */ lw     $t9, GOT_bitTableSet($gp)
/* 3E60 */ lh     $a0, 0x39E($t7)
/* 3E64 */ jalr   $t9
/* 3E68 */ nop
/* 3E6C */ lw     $gp, 0x18($sp)
/* 3E70 */ lw     $t8, 0x20($sp)
/* 3E74 */ addiu  $a1, $zero, 0x1
/* 3E78 */ lw     $t9, GOT_bitTableSet($gp)
/* 3E7C */ lh     $a0, 0x39C($t8)
/* 3E80 */ jalr   $t9
/* 3E84 */ nop
/* 3E88 */ lw     $gp, 0x18($sp)
/* 3E8C */ or     $v0, $zero, $zero
.L3E90:
/* 3E90 */ lw     $ra, 0x1C($sp)
/* 3E94 */ lw     $s0, 0x14($sp)
/* 3E98 */ addiu  $sp, $sp, 0x28
/* 3E9C */ jr     $ra
/* 3EA0 */ nop

# logic state 4: picks attacks by angle and distance for the fight outside
glabel DIM_Boss_logicFightPhase1
/* 3EA4 */ lui    $gp, 0x0
/* 3EA8 */ ori    $gp, $gp, 0x0
/* 3EAC */ nop
/* 3EB0 */ addiu  $sp, $sp, -0x40
/* 3EB4 */ sw     $s0, 0x1C($sp)
/* 3EB8 */ or     $s0, $a1, $zero
/* 3EBC */ sw     $ra, 0x24($sp)
/* 3EC0 */ sw     $gp, 0x20($sp)
/* 3EC4 */ sw     $a0, 0x40($sp)
/* 3EC8 */ sw     $a2, 0x48($sp)
/* 3ECC */ lw     $t6, 0x40($sp)
/* 3ED0 */ addiu  $t0, $sp, 0x38
/* 3ED4 */ lw     $t7, 0xB8($t6)
/* 3ED8 */ sw     $t7, 0x3C($sp)
/* 3EDC */ lb     $t8, 0x33A($s0)
/* 3EE0 */ bnez   $t8, .L3EF4
/* 3EE4 */ nop
/* 3EE8 */ lb     $t9, 0x273($s0)
/* 3EEC */ beql   $t9, $zero, .L412C
/* 3EF0 */ lh     $v0, 0x26C($s0)
.L3EF4:
/* 3EF4 */ lw     $t2, GOT_gDLL_baddiecontrol($gp)
/* 3EF8 */ lw     $a1, 0x2C8($s0)
/* 3EFC */ addiu  $t1, $sp, 0x36
/* 3F00 */ lw     $t2, 0x0($t2)
/* 3F04 */ sw     $t1, 0x14($sp)
/* 3F08 */ sw     $t0, 0x10($sp)
/* 3F0C */ lw     $t3, 0x0($t2)
/* 3F10 */ lw     $a0, 0x40($sp)
/* 3F14 */ addiu  $a2, $zero, 0x10
/* 3F18 */ lw     $t9, 0x14($t3)  # gDLL_baddiecontrol[4]
/* 3F1C */ addiu  $a3, $sp, 0x3A
/* 3F20 */ jalr   $t9
/* 3F24 */ nop
/* 3F28 */ lw     $gp, 0x20($sp)
/* 3F2C */ sb     $zero, 0x33A($s0)
/* 3F30 */ lhu    $v0, 0x36($sp)
/* 3F34 */ slti   $at, $v0, 0x5A
/* 3F38 */ beqz   $at, .L3FC4
/* 3F3C */ slti   $at, $v0, 0x1F
/* 3F40 */ bnez   $at, .L3F98
/* 3F44 */ lhu    $v0, 0x3A($sp)
/* 3F48 */ addiu  $at, $zero, 0x3
/* 3F4C */ beq    $v0, $at, .L3F6C
/* 3F50 */ addiu  $at, $zero, 0x4
/* 3F54 */ beq    $v0, $at, .L3F6C
/* 3F58 */ addiu  $at, $zero, 0xB
/* 3F5C */ beq    $v0, $at, .L3F6C
/* 3F60 */ addiu  $at, $zero, 0xC
/* 3F64 */ bne    $v0, $at, .L3F98
/* 3F68 */ nop
.L3F6C:
/* 3F6C */ lw     $t4, GOT_gDLL_objfsa($gp)
/* 3F70 */ lw     $a0, 0x40($sp)
/* 3F74 */ or     $a1, $s0, $zero
/* 3F78 */ lw     $t4, 0x0($t4)
/* 3F7C */ addiu  $a2, $zero, 0x2
/* 3F80 */ lw     $t5, 0x0($t4)
/* 3F84 */ lw     $t9, 0x14($t5)  # gDLL_objfsa[4]
/* 3F88 */ jalr   $t9
/* 3F8C */ nop
/* 3F90 */ b      .L4128
/* 3F94 */ lw     $gp, 0x20($sp)
.L3F98:
/* 3F98 */ lw     $t6, GOT_gDLL_objfsa($gp)
/* 3F9C */ lw     $a0, 0x40($sp)
/* 3FA0 */ or     $a1, $s0, $zero
/* 3FA4 */ lw     $t6, 0x0($t6)
/* 3FA8 */ addiu  $a2, $zero, 0x9
/* 3FAC */ lw     $t7, 0x0($t6)
/* 3FB0 */ lw     $t9, 0x14($t7)  # gDLL_objfsa[4]
/* 3FB4 */ jalr   $t9
/* 3FB8 */ nop
/* 3FBC */ b      .L4128
/* 3FC0 */ lw     $gp, 0x20($sp)
.L3FC4:
/* 3FC4 */ lhu    $v0, 0x3A($sp)
/* 3FC8 */ addiu  $at, $zero, 0xF
/* 3FCC */ lhu    $t8, 0x36($sp)
/* 3FD0 */ beql   $v0, $zero, .L3FE0
/* 3FD4 */ slti   $at, $t8, 0xF1
/* 3FD8 */ bne    $v0, $at, .L4100
/* 3FDC */ slti   $at, $t8, 0xF1
.L3FE0:
/* 3FE0 */ bnel   $at, $zero, .L4070
/* 3FE4 */ lw     $t8, 0x3C($sp)
/* 3FE8 */ lw     $t0, GOT_gDLL_baddiecontrol($gp)
/* 3FEC */ lw     $a0, 0x40($sp)
/* 3FF0 */ or     $a1, $s0, $zero
/* 3FF4 */ lw     $t0, 0x0($t0)
/* 3FF8 */ lui    $a2, 0x42C8
/* 3FFC */ lw     $t1, 0x0($t0)
/* 4000 */ lw     $t9, 0x18($t1)  # gDLL_baddiecontrol[5]
/* 4004 */ jalr   $t9
/* 4008 */ nop
/* 400C */ andi   $t2, $v0, 0x1
/* 4010 */ beqz   $t2, .L406C
/* 4014 */ lw     $gp, 0x20($sp)
/* 4018 */ lw     $t9, GOT_mathRnd($gp)
/* 401C */ or     $a0, $zero, $zero
/* 4020 */ addiu  $a1, $zero, 0x5
/* 4024 */ jalr   $t9
/* 4028 */ nop
/* 402C */ lw     $gp, 0x20($sp)
/* 4030 */ sll    $t3, $v0, 1
/* 4034 */ lw     $a0, 0x40($sp)
/* 4038 */ lw     $t6, GOT_gDLL_objfsa($gp)
/* 403C */ lw     $t4, GOT_data($gp)
/* 4040 */ or     $a1, $s0, $zero
/* 4044 */ lw     $t6, 0x0($t6)
/* 4048 */ addiu  $t4, $t4, %lo(data_F8)
/* 404C */ addu   $t5, $t3, $t4
/* 4050 */ lw     $t7, 0x0($t6)
/* 4054 */ lh     $a2, 0x0($t5)
/* 4058 */ lw     $t9, 0x14($t7)  # gDLL_objfsa[4]
/* 405C */ jalr   $t9
/* 4060 */ nop
/* 4064 */ b      .L4128
/* 4068 */ lw     $gp, 0x20($sp)
.L406C:
/* 406C */ lw     $t8, 0x3C($sp)
.L4070:
/* 4070 */ lhu    $t0, 0x3B2($t8)
/* 4074 */ andi   $t1, $t0, 0x4
/* 4078 */ beqz   $t1, .L40D4
/* 407C */ nop
/* 4080 */ lw     $t9, GOT_mathRnd($gp)
/* 4084 */ or     $a0, $zero, $zero
/* 4088 */ addiu  $a1, $zero, 0x1
/* 408C */ jalr   $t9
/* 4090 */ nop
/* 4094 */ lw     $gp, 0x20($sp)
/* 4098 */ sll    $t2, $v0, 1
/* 409C */ lw     $a0, 0x40($sp)
/* 40A0 */ lw     $t5, GOT_gDLL_objfsa($gp)
/* 40A4 */ lw     $t3, GOT_data($gp)
/* 40A8 */ or     $a1, $s0, $zero
/* 40AC */ lw     $t5, 0x0($t5)
/* 40B0 */ addiu  $t3, $t3, %lo(data_F4)
/* 40B4 */ addu   $t4, $t2, $t3
/* 40B8 */ lw     $t6, 0x0($t5)
/* 40BC */ lh     $a2, 0x0($t4)
/* 40C0 */ lw     $t9, 0x14($t6)  # gDLL_objfsa[4]
/* 40C4 */ jalr   $t9
/* 40C8 */ nop
/* 40CC */ b      .L4128
/* 40D0 */ lw     $gp, 0x20($sp)
.L40D4:
/* 40D4 */ lw     $t7, GOT_gDLL_objfsa($gp)
/* 40D8 */ lw     $a0, 0x40($sp)
/* 40DC */ or     $a1, $s0, $zero
/* 40E0 */ lw     $t7, 0x0($t7)
/* 40E4 */ addiu  $a2, $zero, 0x3
/* 40E8 */ lw     $t8, 0x0($t7)
/* 40EC */ lw     $t9, 0x14($t8)  # gDLL_objfsa[4]
/* 40F0 */ jalr   $t9
/* 40F4 */ nop
/* 40F8 */ b      .L4128
/* 40FC */ lw     $gp, 0x20($sp)
.L4100:
/* 4100 */ lw     $t0, GOT_gDLL_objfsa($gp)
/* 4104 */ lw     $a0, 0x40($sp)
/* 4108 */ or     $a1, $s0, $zero
/* 410C */ lw     $t0, 0x0($t0)
/* 4110 */ addiu  $a2, $zero, 0x2
/* 4114 */ lw     $t1, 0x0($t0)
/* 4118 */ lw     $t9, 0x14($t1)  # gDLL_objfsa[4]
/* 411C */ jalr   $t9
/* 4120 */ nop
/* 4124 */ lw     $gp, 0x20($sp)
.L4128:
/* 4128 */ lh     $v0, 0x26C($s0)
.L412C:
/* 412C */ addiu  $at, $zero, 0x1
/* 4130 */ beq    $v0, $at, .L4160
/* 4134 */ addiu  $at, $zero, 0x4
/* 4138 */ beq    $v0, $at, .L4160
/* 413C */ addiu  $at, $zero, 0x5
/* 4140 */ beq    $v0, $at, .L4160
/* 4144 */ nop
/* 4148 */ lw     $v0, GOT_bss($gp)
/* 414C */ addiu  $v0, $v0, %lo(bss_C8)
/* 4150 */ lbu    $t2, 0x4A9($v0)
/* 4154 */ ori    $t3, $t2, 0x1
/* 4158 */ b      .L4174
/* 415C */ sb     $t3, 0x4A9($v0)
.L4160:
/* 4160 */ lw     $v0, GOT_bss($gp)
/* 4164 */ addiu  $v0, $v0, %lo(bss_C8)
/* 4168 */ lbu    $t4, 0x4A9($v0)
/* 416C */ andi   $t5, $t4, 0xFFFE
/* 4170 */ sb     $t5, 0x4A9($v0)
.L4174:
/* 4174 */ lw     $t9, GOT_text($gp)
/* 4178 */ lw     $a0, 0x40($sp)
/* 417C */ or     $a1, $s0, $zero
/* 4180 */ addiu  $t9, $t9, %lo(DIM_Boss_handleHit)
/* 4184 */ jalr   $t9
/* 4188 */ nop
/* 418C */ lw     $gp, 0x20($sp)
/* 4190 */ or     $v0, $zero, $zero
/* 4194 */ lw     $ra, 0x24($sp)
/* 4198 */ lw     $s0, 0x1C($sp)
/* 419C */ addiu  $sp, $sp, 0x40
/* 41A0 */ jr     $ra
/* 41A4 */ nop

# logic state 5: picks attacks from three fixed lists of seven, one per life left
glabel DIM_Boss_logicFightPhase2
/* 41A8 */ lui    $gp, 0x0
/* 41AC */ ori    $gp, $gp, 0x0
/* 41B0 */ nop
/* 41B4 */ addiu  $sp, $sp, -0x38
/* 41B8 */ sw     $s0, 0x1C($sp)
/* 41BC */ or     $s0, $a1, $zero
/* 41C0 */ sw     $ra, 0x24($sp)
/* 41C4 */ sw     $gp, 0x20($sp)
/* 41C8 */ sw     $a0, 0x38($sp)
/* 41CC */ sw     $a2, 0x40($sp)
/* 41D0 */ lb     $t6, 0x33A($s0)
/* 41D4 */ addiu  $t8, $sp, 0x34
/* 41D8 */ bnez   $t6, .L41EC
/* 41DC */ nop
/* 41E0 */ lb     $t7, 0x273($s0)
/* 41E4 */ beql   $t7, $zero, .L450C
/* 41E8 */ lh     $v0, 0x26C($s0)
.L41EC:
/* 41EC */ lw     $t0, GOT_gDLL_baddiecontrol($gp)
/* 41F0 */ lw     $a1, 0x2C8($s0)
/* 41F4 */ addiu  $t9, $sp, 0x32
/* 41F8 */ lw     $t0, 0x0($t0)
/* 41FC */ sw     $t9, 0x14($sp)
/* 4200 */ sw     $t8, 0x10($sp)
/* 4204 */ lw     $t1, 0x0($t0)
/* 4208 */ lw     $a0, 0x38($sp)
/* 420C */ addiu  $a2, $zero, 0x10
/* 4210 */ lw     $t9, 0x14($t1)  # gDLL_baddiecontrol[4]
/* 4214 */ addiu  $a3, $sp, 0x36
/* 4218 */ jalr   $t9
/* 421C */ nop
/* 4220 */ lw     $gp, 0x20($sp)
/* 4224 */ sb     $zero, 0x33A($s0)
/* 4228 */ lhu    $v0, 0x32($sp)
/* 422C */ slti   $at, $v0, 0x5A
/* 4230 */ beqz   $at, .L42BC
/* 4234 */ slti   $at, $v0, 0x1F
/* 4238 */ bnez   $at, .L4290
/* 423C */ lhu    $v0, 0x36($sp)
/* 4240 */ addiu  $at, $zero, 0x3
/* 4244 */ beq    $v0, $at, .L4264
/* 4248 */ addiu  $at, $zero, 0x4
/* 424C */ beq    $v0, $at, .L4264
/* 4250 */ addiu  $at, $zero, 0xB
/* 4254 */ beq    $v0, $at, .L4264
/* 4258 */ addiu  $at, $zero, 0xC
/* 425C */ bne    $v0, $at, .L4290
/* 4260 */ nop
.L4264:
/* 4264 */ lw     $t2, GOT_gDLL_objfsa($gp)
/* 4268 */ lw     $a0, 0x38($sp)
/* 426C */ or     $a1, $s0, $zero
/* 4270 */ lw     $t2, 0x0($t2)
/* 4274 */ addiu  $a2, $zero, 0x2
/* 4278 */ lw     $t3, 0x0($t2)
/* 427C */ lw     $t9, 0x14($t3)  # gDLL_objfsa[4]
/* 4280 */ jalr   $t9
/* 4284 */ nop
/* 4288 */ b      .L4508
/* 428C */ lw     $gp, 0x20($sp)
.L4290:
/* 4290 */ lw     $t4, GOT_gDLL_objfsa($gp)
/* 4294 */ lw     $a0, 0x38($sp)
/* 4298 */ or     $a1, $s0, $zero
/* 429C */ lw     $t4, 0x0($t4)
/* 42A0 */ addiu  $a2, $zero, 0x9
/* 42A4 */ lw     $t5, 0x0($t4)
/* 42A8 */ lw     $t9, 0x14($t5)  # gDLL_objfsa[4]
/* 42AC */ jalr   $t9
/* 42B0 */ nop
/* 42B4 */ b      .L4508
/* 42B8 */ lw     $gp, 0x20($sp)
.L42BC:
/* 42BC */ lhu    $v0, 0x36($sp)
/* 42C0 */ addiu  $at, $zero, 0xF
/* 42C4 */ lhu    $t6, 0x32($sp)
/* 42C8 */ beql   $v0, $zero, .L42D8
/* 42CC */ slti   $at, $t6, 0x1AA
/* 42D0 */ bne    $v0, $at, .L44E0
/* 42D4 */ slti   $at, $t6, 0x1AA
.L42D8:
/* 42D8 */ bnel   $at, $zero, .L4368
/* 42DC */ lhu    $t6, 0x32($sp)
/* 42E0 */ lw     $t7, GOT_gDLL_baddiecontrol($gp)
/* 42E4 */ lw     $a0, 0x38($sp)
/* 42E8 */ or     $a1, $s0, $zero
/* 42EC */ lw     $t7, 0x0($t7)
/* 42F0 */ lui    $a2, 0x4348
/* 42F4 */ lw     $t8, 0x0($t7)
/* 42F8 */ lw     $t9, 0x18($t8)  # gDLL_baddiecontrol[5]
/* 42FC */ jalr   $t9
/* 4300 */ nop
/* 4304 */ andi   $t0, $v0, 0x1
/* 4308 */ beqz   $t0, .L4364
/* 430C */ lw     $gp, 0x20($sp)
/* 4310 */ lw     $t9, GOT_mathRnd($gp)
/* 4314 */ or     $a0, $zero, $zero
/* 4318 */ addiu  $a1, $zero, 0x5
/* 431C */ jalr   $t9
/* 4320 */ nop
/* 4324 */ lw     $gp, 0x20($sp)
/* 4328 */ sll    $t1, $v0, 1
/* 432C */ lw     $a0, 0x38($sp)
/* 4330 */ lw     $t4, GOT_gDLL_objfsa($gp)
/* 4334 */ lw     $t2, GOT_data($gp)
/* 4338 */ or     $a1, $s0, $zero
/* 433C */ lw     $t4, 0x0($t4)
/* 4340 */ addiu  $t2, $t2, %lo(data_F8)
/* 4344 */ addu   $t3, $t1, $t2
/* 4348 */ lw     $t5, 0x0($t4)
/* 434C */ lh     $a2, 0x0($t3)
/* 4350 */ lw     $t9, 0x14($t5)  # gDLL_objfsa[4]
/* 4354 */ jalr   $t9
/* 4358 */ nop
/* 435C */ b      .L4508
/* 4360 */ lw     $gp, 0x20($sp)
.L4364:
/* 4364 */ lhu    $t6, 0x32($sp)
.L4368:
/* 4368 */ slti   $at, $t6, 0xFA
/* 436C */ beqz   $at, .L43A0
/* 4370 */ nop
/* 4374 */ lw     $t7, GOT_gDLL_objfsa($gp)
/* 4378 */ lw     $a0, 0x38($sp)
/* 437C */ or     $a1, $s0, $zero
/* 4380 */ lw     $t7, 0x0($t7)
/* 4384 */ addiu  $a2, $zero, 0x3
/* 4388 */ lw     $t8, 0x0($t7)
/* 438C */ lw     $t9, 0x14($t8)  # gDLL_objfsa[4]
/* 4390 */ jalr   $t9
/* 4394 */ nop
/* 4398 */ b      .L4508
/* 439C */ lw     $gp, 0x20($sp)
.L43A0:
/* 43A0 */ lw     $v1, GOT_data($gp)
/* 43A4 */ addiu  $v1, $v1, %lo(data_B4)
/* 43A8 */ lbu    $t0, 0x0($v1)
/* 43AC */ slti   $at, $t0, 0x7
/* 43B0 */ bnel   $at, $zero, .L43C0
/* 43B4 */ lb     $v0, 0x348($s0)
/* 43B8 */ sb     $zero, 0x0($v1)
/* 43BC */ lb     $v0, 0x348($s0)
.L43C0:
/* 43C0 */ addiu  $at, $zero, 0x1
/* 43C4 */ beq    $v0, $at, .L446C
/* 43C8 */ addiu  $at, $zero, 0x2
/* 43CC */ beq    $v0, $at, .L4424
/* 43D0 */ addiu  $at, $zero, 0x3
/* 43D4 */ bne    $v0, $at, .L44B4
/* 43D8 */ nop
/* 43DC */ lbu    $v0, 0x0($v1)
/* 43E0 */ lw     $t2, GOT_data($gp)
/* 43E4 */ lw     $t5, GOT_gDLL_objfsa($gp)
/* 43E8 */ sll    $t1, $v0, 1
/* 43EC */ addiu  $t2, $t2, %lo(data_104)
/* 43F0 */ addu   $t3, $t1, $t2
/* 43F4 */ lh     $a2, 0x0($t3)
/* 43F8 */ addiu  $t4, $v0, 0x1
/* 43FC */ sb     $t4, 0x0($v1)
/* 4400 */ lw     $t5, 0x0($t5)
/* 4404 */ lw     $a0, 0x38($sp)
/* 4408 */ or     $a1, $s0, $zero
/* 440C */ lw     $t6, 0x0($t5)
/* 4410 */ lw     $t9, 0x14($t6)  # gDLL_objfsa[4]
/* 4414 */ jalr   $t9
/* 4418 */ nop
/* 441C */ b      .L4508
/* 4420 */ lw     $gp, 0x20($sp)
.L4424:
/* 4424 */ lbu    $v0, 0x0($v1)
/* 4428 */ lw     $t8, GOT_data($gp)
/* 442C */ lw     $t2, GOT_gDLL_objfsa($gp)
/* 4430 */ sll    $t7, $v0, 1
/* 4434 */ addiu  $t8, $t8, %lo(data_114)
/* 4438 */ addu   $t0, $t7, $t8
/* 443C */ lh     $a2, 0x0($t0)
/* 4440 */ addiu  $t1, $v0, 0x1
/* 4444 */ sb     $t1, 0x0($v1)
/* 4448 */ lw     $t2, 0x0($t2)
/* 444C */ lw     $a0, 0x38($sp)
/* 4450 */ or     $a1, $s0, $zero
/* 4454 */ lw     $t3, 0x0($t2)
/* 4458 */ lw     $t9, 0x14($t3)  # gDLL_objfsa[4]
/* 445C */ jalr   $t9
/* 4460 */ nop
/* 4464 */ b      .L4508
/* 4468 */ lw     $gp, 0x20($sp)
.L446C:
/* 446C */ lbu    $v0, 0x0($v1)
/* 4470 */ lw     $t5, GOT_data($gp)
/* 4474 */ lw     $t8, GOT_gDLL_objfsa($gp)
/* 4478 */ sll    $t4, $v0, 1
/* 447C */ addiu  $t5, $t5, %lo(data_124)
/* 4480 */ addu   $t6, $t4, $t5
/* 4484 */ lh     $a2, 0x0($t6)
/* 4488 */ addiu  $t7, $v0, 0x1
/* 448C */ sb     $t7, 0x0($v1)
/* 4490 */ lw     $t8, 0x0($t8)
/* 4494 */ lw     $a0, 0x38($sp)
/* 4498 */ or     $a1, $s0, $zero
/* 449C */ lw     $t0, 0x0($t8)
/* 44A0 */ lw     $t9, 0x14($t0)  # gDLL_objfsa[4]
/* 44A4 */ jalr   $t9
/* 44A8 */ nop
/* 44AC */ b      .L4508
/* 44B0 */ lw     $gp, 0x20($sp)
.L44B4:
/* 44B4 */ lw     $t1, GOT_gDLL_objfsa($gp)
/* 44B8 */ lw     $a0, 0x38($sp)
/* 44BC */ or     $a1, $s0, $zero
/* 44C0 */ lw     $t1, 0x0($t1)
/* 44C4 */ addiu  $a2, $zero, 0x3
/* 44C8 */ lw     $t2, 0x0($t1)
/* 44CC */ lw     $t9, 0x14($t2)  # gDLL_objfsa[4]
/* 44D0 */ jalr   $t9
/* 44D4 */ nop
/* 44D8 */ b      .L4508
/* 44DC */ lw     $gp, 0x20($sp)
.L44E0:
/* 44E0 */ lw     $t3, GOT_gDLL_objfsa($gp)
/* 44E4 */ lw     $a0, 0x38($sp)
/* 44E8 */ or     $a1, $s0, $zero
/* 44EC */ lw     $t3, 0x0($t3)
/* 44F0 */ addiu  $a2, $zero, 0x2
/* 44F4 */ lw     $t4, 0x0($t3)
/* 44F8 */ lw     $t9, 0x14($t4)  # gDLL_objfsa[4]
/* 44FC */ jalr   $t9
/* 4500 */ nop
/* 4504 */ lw     $gp, 0x20($sp)
.L4508:
/* 4508 */ lh     $v0, 0x26C($s0)
.L450C:
/* 450C */ addiu  $at, $zero, 0x3
/* 4510 */ beq    $v0, $at, .L4520
/* 4514 */ addiu  $at, $zero, 0x7
/* 4518 */ bne    $v0, $at, .L4538
/* 451C */ nop
.L4520:
/* 4520 */ lw     $v0, GOT_bss($gp)
/* 4524 */ addiu  $v0, $v0, %lo(bss_C8)
/* 4528 */ lbu    $t5, 0x4A9($v0)
/* 452C */ ori    $t6, $t5, 0x1
/* 4530 */ b      .L454C
/* 4534 */ sb     $t6, 0x4A9($v0)
.L4538:
/* 4538 */ lw     $v0, GOT_bss($gp)
/* 453C */ addiu  $v0, $v0, %lo(bss_C8)
/* 4540 */ lbu    $t7, 0x4A9($v0)
/* 4544 */ andi   $t8, $t7, 0xFFFE
/* 4548 */ sb     $t8, 0x4A9($v0)
.L454C:
/* 454C */ lw     $t9, GOT_text($gp)
/* 4550 */ lw     $a0, 0x38($sp)
/* 4554 */ or     $a1, $s0, $zero
/* 4558 */ addiu  $t9, $t9, %lo(DIM_Boss_handleHit)
/* 455C */ jalr   $t9
/* 4560 */ nop
/* 4564 */ lw     $gp, 0x20($sp)
/* 4568 */ or     $v0, $zero, $zero
/* 456C */ lw     $ra, 0x24($sp)
/* 4570 */ lw     $s0, 0x1C($sp)
/* 4574 */ addiu  $sp, $sp, 0x38
/* 4578 */ jr     $ra
/* 457C */ nop

dll_rodata
jtbl_0:
    .gpword .LAE4
    .gpword .LB28
    .gpword .LF3C
    .gpword .LF3C
    .gpword .LF3C
    .gpword .LC18
    .gpword .LC38
    .gpword .LC50
    .gpword .LD10
    .gpword .LD28
    .gpword .LD44
    .gpword .LD5C
    .gpword .LD78
    .gpword .LD90
    .gpword .LDAC
    .gpword .LDC4
    .gpword .LDDC
    .gpword .LF04
    .gpword .LBB8
    .gpword .LBE8
ro_50:
    .word 0x3E99999A  # 0.3f
ro_54:
    .word 0x3DCCCCCD  # 0.1f
ro_58:
    .word 0x3DCCCCCD  # 0.1f
ro_5C:
    .word 0x3DCCCCCD  # 0.1f
ro_60:
    .word 0x3DCCCCCD  # 0.1f
ro_64:
    .word 0xBDCCCCCD  # -0.1f
ro_68:
    .word 0x3C9374BC  # 0.018f
ro_6C:
    .word 0x3BA3D70A  # 0.005f
ro_70:
    .word 0x3BC49BA6  # 0.006f
ro_74:
    .word 0x3BA3D70A  # 0.005f
ro_78:
    .word 0x3F0CCCCD  # 0.55f
ro_7C:
    .word 0x3EB33333  # 0.35f
ro_80:
    .word 0x3CCCCCCD  # 0.025f
ro_84:
    .word 0x3F0CCCCD  # 0.55f
ro_88:
    .word 0x3B23D70A  # 0.0025f
ro_8C:
    .word 0x3F733333  # 0.95f
ro_90:
    .word 0x3E99999A  # 0.3f
ro_94:
    .word 0x3BC49BA6  # 0.006f
ro_98:
    .word 0x3BA3D70A  # 0.005f
ro_9C:
    .word 0x3C03126F  # 0.008f
ro_A0:
    .word 0x3C23D70A  # 0.01f
ro_A4:
    .word 0x3F666666  # 0.9f
ro_A8:
    .word 0x3B03126F  # 0.002f
jtbl_AC:
    .gpword .L3C9C
    .gpword .L3C84
    .gpword .L3C8C
    .gpword .L3CA4
    .gpword .L3C94

dll_data
data_0:
    .word 0x00000001
    .word 0x00000008
    .word 0x00000009
    .word 0x00000009
    .word 0x0000000A
    .word 0x0000000A
    .word 0x0000000A
    .word 0x0000000A
    .word 0x00000007
    .word 0x00000007
    .word 0x00000007
    .word 0x00000007
    .word 0x00000006
    .word 0x00000006
    .word 0x00000005
    .word 0x00000001
data_40:
    .word 0x3BA3D70A  # 0.005f
    .word 0x3CCCCCCD  # 0.025f
    .word 0x3CDD2F1B  # 0.027f
    .word 0x3CF5C28F  # 0.03f
    .word 0x3C23D70A  # 0.01f
    .word 0x3C449BA6  # 0.012f
    .word 0x3C656042  # 0.014f
    .word 0x3C83126F  # 0.016f
    .word 0x3C83126F  # 0.016f
    .word 0x3C656042  # 0.014f
    .word 0x3C449BA6  # 0.012f
    .word 0x3C23D70A  # 0.01f
    .word 0x3CF5C28F  # 0.03f
    .word 0x3CDD2F1B  # 0.027f
    .word 0x3CCCCCCD  # 0.025f
    .word 0x3BA3D70A  # 0.005f
data_80:
    .word 0x0000037D
    .word 0x00000384
data_88:
    .word 0x00000383
    .word 0x00000384
    .word 0x00000385
    .word 0x000003BA
    .word 0x00000386
    .word 0x00000423
data_A0:
    .word 0x000003BB
    .word 0x000003BC
    .word 0x000003BD
    .word 0x000003BE
data_B0:
    .word 0x00000000
data_B4:
    .word 0x00000000
data_B8:
    .word 0x00000000
data_BC:
    .word 0x000A0019
    .word 0x0019000A
    .word 0x00140014
    .word 0x00140000
data_CC:
    .word 0x000A0014
    .word 0x00140000
    .word 0x00000000
    .word 0x00000000
data_DC:
    .word 0x0000025B
    .word 0x0000025C
data_E4:
    .word 0x00000006
    .word 0x00000069
    .word 0x00000069
    .word 0x000000FF
data_F4:
    .word 0x00030008
data_F8:
    .word 0x00080001
    .word 0x00010001
    .word 0x00010005
data_104:
    .word 0x00030004
    .word 0x00030005
    .word 0x00040005
    .word 0x00060000
data_114:
    .word 0x00050004
    .word 0x00030005
    .word 0x00040005
    .word 0x00060000
data_124:
    .word 0x00040005
    .word 0x00040005
    .word 0x00040005
    .word 0x00060000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000

dll_bss
bss_0: .space 0x2
bss_2: .space 0x2
bss_4: .space 0x4
bss_8: .space 0x4
bss_C: .space 0x4
bss_10: .space 0x4
bss_14: .space 0x4
bss_18: .space 0xC
bss_24: .space 0x4
bss_28: .space 0x4
bss_2C: .space 0x4
bss_30: .space 0x4
bss_34: .space 0x4
bss_38: .space 0x8
bss_40: .space 0x40
bss_80: .space 0x30
bss_B0: .space 0x18
bss_C8: .space 0x4B8
