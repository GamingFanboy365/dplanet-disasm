# DLL 225 (id 0x8010): SabreBaddie (objects: SabreBaddie)
# text 0x2A50, rodata 0x40, data 0x220, bss 0x60
.include "dll.inc"

dll_header 7, 1, 1
dll_ctor   SabreBaddie_ctor
dll_dtor   SabreBaddie_dtor
dll_export SabreBaddie_setup  # 0
dll_export SabreBaddie_control  # 1
dll_export SabreBaddie_update  # 2
dll_export SabreBaddie_print  # 3
dll_export SabreBaddie_free  # 4
dll_export SabreBaddie_getModelFlags  # 5
dll_export SabreBaddie_getStateSize  # 6
dll_header_end

dll_got
got_import gDLL_baddiecontrol, 0x10
got_import gDLL_objfsa, 0x14
got_import mmAlloc, 0x18
got_import objAddObjectType, 0x1C
got_import gDLL_animseq, 0x20
got_import objDrawModel, 0x24
got_import objFreeObjectType, 0x28
got_import objFreeObject, 0x2C
got_import bitTableGet, 0x30
got_import sqrtf, 0x34
got_import objBlinkEyes, 0x38
got_import objGetPlayer, 0x3C
got_import D_8008C958, 0x40
got_import objSetAnim, 0x44
got_import objCalcAnimSpeed, 0x48
got_import hitAddExtraObject, 0x4C
got_import gDLL_amsfx, 0x50
got_import mathRnd, 0x54
got_import bitTableSet, 0x58
got_import D_8008C950, 0x5C
got_import objSendMessage, 0x60
got_import bcopy, 0x64
got_import voxPathUpdate, 0x68
got_import gDLL_camcontrol, 0x6C
dll_gp_relocs
    .word SabreBaddie_initStates
    .word SabreBaddie_ctor
    .word SabreBaddie_setup
    .word SabreBaddie_control
    .word SabreBaddie_update
    .word SabreBaddie_print
    .word SabreBaddie_free
    .word SabreBaddie_seqCallback
    .word SabreBaddie_updateCommon
    .word SabreBaddie_updateFight
    .word SabreBaddie_lookForTarget
    .word SabreBaddie_moveStateStand
    .word SabreBaddie_moveStateWalk
    .word SabreBaddie_moveStateReady
    .word SabreBaddie_moveStateJumpForward
    .word SabreBaddie_moveStateJumpBack
    .word SabreBaddie_moveStateStepRight
    .word SabreBaddie_moveStateStepLeft
    .word SabreBaddie_moveStateTurnLeft
    .word SabreBaddie_moveStateTurnRight
    .word SabreBaddie_moveStateAttackA
    .word SabreBaddie_moveStateAttackB
    .word SabreBaddie_moveStateAttackC
    .word SabreBaddie_moveStateHurt
    .word SabreBaddie_moveStateDie
    .word SabreBaddie_stateHurt
    .word SabreBaddie_stateRetreat
    .word SabreBaddie_stateDie
    .word SabreBaddie_stateDead
    .word SabreBaddie_stateChase
    .word SabreBaddie_stateFight
dll_data_relocs
dll_got_end

dll_text

# same code as SandEels_initStates: fills the tables of 14 move states and 8 logic states
glabel SabreBaddie_initStates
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
/* 0028 */ addiu  $t6, $t6, %lo(SabreBaddie_moveStateStand)
/* 002C */ addiu  $t7, $t7, %lo(SabreBaddie_moveStateWalk)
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
/* 005C */ addiu  $t8, $t8, %lo(SabreBaddie_moveStateReady)
/* 0060 */ addiu  $t9, $t9, %lo(SabreBaddie_moveStateJumpForward)
/* 0064 */ addiu  $t0, $t0, %lo(SabreBaddie_moveStateJumpBack)
/* 0068 */ addiu  $t1, $t1, %lo(SabreBaddie_moveStateStepRight)
/* 006C */ addiu  $t2, $t2, %lo(SabreBaddie_moveStateStepLeft)
/* 0070 */ addiu  $t3, $t3, %lo(SabreBaddie_moveStateTurnLeft)
/* 0074 */ addiu  $t4, $t4, %lo(SabreBaddie_moveStateTurnRight)
/* 0078 */ addiu  $t5, $t5, %lo(SabreBaddie_moveStateAttackA)
/* 007C */ addiu  $t6, $t6, %lo(SabreBaddie_moveStateAttackB)
/* 0080 */ addiu  $t7, $t7, %lo(SabreBaddie_moveStateAttackC)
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
/* 00D4 */ addiu  $t8, $t8, %lo(SabreBaddie_moveStateHurt)
/* 00D8 */ addiu  $t9, $t9, %lo(SabreBaddie_moveStateDie)
/* 00DC */ addiu  $t0, $t0, %lo(SabreBaddie_stateStart)
/* 00E0 */ addiu  $t1, $t1, %lo(SabreBaddie_stateHurt)
/* 00E4 */ addiu  $t2, $t2, %lo(SabreBaddie_stateBeaten)
/* 00E8 */ addiu  $t3, $t3, %lo(SabreBaddie_stateRetreat)
/* 00EC */ addiu  $t4, $t4, %lo(SabreBaddie_stateDie)
/* 00F0 */ addiu  $t5, $t5, %lo(SabreBaddie_stateDead)
/* 00F4 */ addiu  $t6, $t6, %lo(SabreBaddie_stateChase)
/* 00F8 */ addiu  $t7, $t7, %lo(SabreBaddie_stateFight)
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

glabel SabreBaddie_ctor
/* 012C */ lui    $gp, 0x0
/* 0130 */ ori    $gp, $gp, 0x0
/* 0134 */ nop
/* 0138 */ addiu  $sp, $sp, -0x20
/* 013C */ sw     $ra, 0x1C($sp)
/* 0140 */ sw     $gp, 0x18($sp)
/* 0144 */ sw     $a0, 0x20($sp)
/* 0148 */ lw     $t9, GOT_text($gp)
/* 014C */ addiu  $t9, $t9, %lo(SabreBaddie_initStates)
/* 0150 */ jalr   $t9
/* 0154 */ nop
/* 0158 */ lw     $gp, 0x18($sp)
/* 015C */ lw     $ra, 0x1C($sp)
/* 0160 */ addiu  $sp, $sp, 0x20
/* 0164 */ jr     $ra
/* 0168 */ nop

glabel SabreBaddie_dtor
/* 016C */ sw     $a0, 0x0($sp)
/* 0170 */ jr     $ra
/* 0174 */ nop

# export 0
glabel SabreBaddie_setup
/* 0178 */ lui    $gp, 0x0
/* 017C */ ori    $gp, $gp, 0x0
/* 0180 */ nop
/* 0184 */ addiu  $sp, $sp, -0x38
/* 0188 */ sw     $s1, 0x2C($sp)
/* 018C */ or     $s1, $a0, $zero
/* 0190 */ sw     $ra, 0x34($sp)
/* 0194 */ sw     $gp, 0x30($sp)
/* 0198 */ sw     $s0, 0x28($sp)
/* 019C */ lw     $s0, 0xB8($s1)
/* 01A0 */ beqz   $a2, .L1AC
/* 01A4 */ addiu  $v0, $zero, 0x6
/* 01A8 */ addiu  $v0, $zero, 0x7
.L1AC:
/* 01AC */ lbu    $t6, 0x2B($a1)
/* 01B0 */ addiu  $t0, $zero, 0x8
/* 01B4 */ addiu  $t1, $zero, 0x102
/* 01B8 */ andi   $t7, $t6, 0x1
/* 01BC */ bnez   $t7, .L1CC
/* 01C0 */ lui    $at, 0x41A0
/* 01C4 */ ori    $t8, $v0, 0x8
/* 01C8 */ andi   $v0, $t8, 0xFF
.L1CC:
/* 01CC */ lw     $t2, GOT_gDLL_baddiecontrol($gp)
/* 01D0 */ mtc1   $at, $f4
/* 01D4 */ sw     $t0, 0x10($sp)
/* 01D8 */ lw     $t2, 0x0($t2)
/* 01DC */ sw     $t1, 0x14($sp)
/* 01E0 */ sw     $v0, 0x18($sp)
/* 01E4 */ swc1   $f4, 0x1C($sp)
/* 01E8 */ lw     $t3, 0x0($t2)
/* 01EC */ or     $a0, $s1, $zero
/* 01F0 */ or     $a2, $s0, $zero
/* 01F4 */ lw     $t9, 0x58($t3)  # gDLL_baddiecontrol[21]
/* 01F8 */ addiu  $a3, $zero, 0xE
/* 01FC */ jalr   $t9
/* 0200 */ nop
/* 0204 */ lw     $gp, 0x30($sp)
/* 0208 */ or     $a0, $s1, $zero
/* 020C */ or     $a1, $s0, $zero
/* 0210 */ lw     $t4, GOT_text($gp)
/* 0214 */ lw     $t5, GOT_gDLL_objfsa($gp)
/* 0218 */ or     $a2, $zero, $zero
/* 021C */ addiu  $t4, $t4, %lo(SabreBaddie_seqCallback)
/* 0220 */ sw     $t4, 0xBC($s1)
/* 0224 */ lw     $t5, 0x0($t5)
/* 0228 */ lw     $t6, 0x0($t5)
/* 022C */ lw     $t9, 0x14($t6)  # gDLL_objfsa[4]
/* 0230 */ jalr   $t9
/* 0234 */ nop
/* 0238 */ lw     $t7, 0x0($s0)
/* 023C */ lw     $v1, 0x3F4($s0)
/* 0240 */ lui    $at, 0x2
/* 0244 */ lw     $gp, 0x30($sp)
/* 0248 */ or     $t8, $t7, $at
/* 024C */ sh     $zero, 0x268($s0)
/* 0250 */ bnez   $v1, .L278
/* 0254 */ sw     $t8, 0x0($s0)
/* 0258 */ lw     $t9, GOT_mmAlloc($gp)
/* 025C */ addiu  $a0, $zero, 0x1
/* 0260 */ addiu  $a1, $zero, 0x1A
/* 0264 */ jalr   $t9
/* 0268 */ or     $a2, $zero, $zero
/* 026C */ lw     $gp, 0x30($sp)
/* 0270 */ sw     $v0, 0x3F4($s0)
/* 0274 */ or     $v1, $v0, $zero
.L278:
/* 0278 */ sb     $zero, 0x0($v1)
/* 027C */ lw     $t9, GOT_objAddObjectType($gp)
/* 0280 */ or     $a0, $s1, $zero
/* 0284 */ addiu  $a1, $zero, 0x4
/* 0288 */ jalr   $t9
/* 028C */ nop
/* 0290 */ lw     $gp, 0x30($sp)
/* 0294 */ lw     $ra, 0x34($sp)
/* 0298 */ lw     $s0, 0x28($sp)
/* 029C */ lw     $s1, 0x2C($sp)
/* 02A0 */ jr     $ra
/* 02A4 */ addiu  $sp, $sp, 0x38

# export 1
glabel SabreBaddie_control
/* 02A8 */ lui    $gp, 0x0
/* 02AC */ ori    $gp, $gp, 0x0
/* 02B0 */ nop
/* 02B4 */ addiu  $sp, $sp, -0x40
/* 02B8 */ sw     $s1, 0x34($sp)
/* 02BC */ or     $s1, $a0, $zero
/* 02C0 */ sw     $ra, 0x3C($sp)
/* 02C4 */ sw     $gp, 0x38($sp)
/* 02C8 */ sw     $s0, 0x30($sp)
/* 02CC */ lw     $t6, 0xDC($s1)
/* 02D0 */ lw     $s0, 0xB8($s1)
/* 02D4 */ lw     $v0, 0x4C($s1)
/* 02D8 */ bnel   $t6, $zero, .L440
/* 02DC */ lw     $ra, 0x3C($sp)
/* 02E0 */ lw     $t7, 0xE0($s1)
/* 02E4 */ bnel   $t7, $zero, .L33C
/* 02E8 */ lhu    $t1, 0x3B2($s0)
/* 02EC */ lwc1   $f4, 0x8($v0)
/* 02F0 */ lw     $t8, GOT_gDLL_animseq($gp)
/* 02F4 */ or     $a1, $s1, $zero
/* 02F8 */ swc1   $f4, 0xC($s1)
/* 02FC */ lwc1   $f6, 0xC($v0)
/* 0300 */ addiu  $a2, $zero, -0x1
/* 0304 */ swc1   $f6, 0x10($s1)
/* 0308 */ lwc1   $f8, 0x10($v0)
/* 030C */ swc1   $f8, 0x14($s1)
/* 0310 */ lw     $t8, 0x0($t8)
/* 0314 */ lb     $a0, 0x2E($v0)
/* 0318 */ lw     $t9, 0x0($t8)
/* 031C */ lw     $t9, 0x48($t9)  # gDLL_animseq[17]
/* 0320 */ jalr   $t9
/* 0324 */ nop
/* 0328 */ lw     $gp, 0x38($sp)
/* 032C */ addiu  $t0, $zero, 0x1
/* 0330 */ b      .L43C
/* 0334 */ sw     $t0, 0xE0($s1)
/* 0338 */ lhu    $t1, 0x3B2($s0)
.L33C:
/* 033C */ addiu  $t3, $s0, 0x3B4
/* 0340 */ addiu  $t4, $zero, 0x1
/* 0344 */ andi   $t2, $t1, 0x2
/* 0348 */ beqz   $t2, .L39C
/* 034C */ nop
/* 0350 */ lw     $t5, GOT_gDLL_baddiecontrol($gp)
/* 0354 */ lh     $a3, 0x39E($s0)
/* 0358 */ sw     $t4, 0x20($sp)
/* 035C */ lw     $t5, 0x0($t5)
/* 0360 */ sw     $zero, 0x1C($sp)
/* 0364 */ sw     $zero, 0x18($sp)
/* 0368 */ sw     $zero, 0x14($sp)
/* 036C */ sw     $t3, 0x10($sp)
/* 0370 */ lw     $t6, 0x0($t5)
/* 0374 */ or     $a0, $s1, $zero
/* 0378 */ or     $a1, $s0, $zero
/* 037C */ lw     $t9, 0x28($t6)  # gDLL_baddiecontrol[9]
/* 0380 */ addiu  $a2, $s0, 0x34C
/* 0384 */ jalr   $t9
/* 0388 */ nop
/* 038C */ lhu    $t7, 0x3B2($s0)
/* 0390 */ lw     $gp, 0x38($sp)
/* 0394 */ andi   $t8, $t7, 0xFFFD
/* 0398 */ sh     $t8, 0x3B2($s0)
.L39C:
/* 039C */ lw     $t0, GOT_gDLL_baddiecontrol($gp)
/* 03A0 */ or     $a0, $s1, $zero
/* 03A4 */ or     $a1, $s0, $zero
/* 03A8 */ lw     $t0, 0x0($t0)
/* 03AC */ addiu  $a2, $zero, 0x1
/* 03B0 */ lw     $t1, 0x0($t0)
/* 03B4 */ lw     $t9, 0x30($t1)  # gDLL_baddiecontrol[11]
/* 03B8 */ jalr   $t9
/* 03BC */ nop
/* 03C0 */ beqz   $v0, .L43C
/* 03C4 */ lw     $gp, 0x38($sp)
/* 03C8 */ lw     $t9, GOT_text($gp)
/* 03CC */ or     $a0, $s1, $zero
/* 03D0 */ or     $a1, $s0, $zero
/* 03D4 */ addiu  $t9, $t9, %lo(SabreBaddie_updateCommon)
/* 03D8 */ jalr   $t9
/* 03DC */ or     $a2, $s0, $zero
/* 03E0 */ lw     $t2, 0x2C8($s0)
/* 03E4 */ lw     $gp, 0x38($sp)
/* 03E8 */ or     $a0, $s1, $zero
/* 03EC */ bnez   $t2, .L400
/* 03F0 */ nop
/* 03F4 */ lb     $t3, 0x348($s0)
/* 03F8 */ bnez   $t3, .L420
/* 03FC */ nop
.L400:
/* 0400 */ lw     $t9, GOT_text($gp)
/* 0404 */ or     $a1, $zero, $zero
/* 0408 */ or     $a2, $s0, $zero
/* 040C */ addiu  $t9, $t9, %lo(SabreBaddie_updateFight)
/* 0410 */ jalr   $t9
/* 0414 */ or     $a3, $s0, $zero
/* 0418 */ b      .L43C
/* 041C */ lw     $gp, 0x38($sp)
.L420:
/* 0420 */ lw     $t9, GOT_text($gp)
/* 0424 */ or     $a0, $s1, $zero
/* 0428 */ or     $a1, $s0, $zero
/* 042C */ addiu  $t9, $t9, %lo(SabreBaddie_lookForTarget)
/* 0430 */ jalr   $t9
/* 0434 */ or     $a2, $s0, $zero
/* 0438 */ lw     $gp, 0x38($sp)
.L43C:
/* 043C */ lw     $ra, 0x3C($sp)
.L440:
/* 0440 */ lw     $s0, 0x30($sp)
/* 0444 */ lw     $s1, 0x34($sp)
/* 0448 */ jr     $ra
/* 044C */ addiu  $sp, $sp, 0x40

# export 2
glabel SabreBaddie_update
/* 0450 */ lui    $gp, 0x0
/* 0454 */ ori    $gp, $gp, 0x0
/* 0458 */ nop
/* 045C */ addiu  $sp, $sp, -0x20
/* 0460 */ sw     $ra, 0x1C($sp)
/* 0464 */ sw     $gp, 0x18($sp)
/* 0468 */ lw     $t6, GOT_gDLL_objfsa($gp)
/* 046C */ lw     $a2, GOT_bss($gp)
/* 0470 */ lw     $a1, 0xB8($a0)
/* 0474 */ lw     $t6, 0x0($t6)
/* 0478 */ addiu  $a2, $a2, %lo(bss_0)
/* 047C */ lw     $t7, 0x0($t6)
/* 0480 */ lw     $t9, 0xC($t7)  # gDLL_objfsa[2]
/* 0484 */ jalr   $t9
/* 0488 */ nop
/* 048C */ lw     $gp, 0x18($sp)
/* 0490 */ lw     $ra, 0x1C($sp)
/* 0494 */ addiu  $sp, $sp, 0x20
/* 0498 */ jr     $ra
/* 049C */ nop

# export 3
glabel SabreBaddie_print
/* 04A0 */ lui    $gp, 0x0
/* 04A4 */ ori    $gp, $gp, 0x0
/* 04A8 */ nop
/* 04AC */ addiu  $sp, $sp, -0x28
/* 04B0 */ sw     $ra, 0x24($sp)
/* 04B4 */ sw     $gp, 0x20($sp)
/* 04B8 */ lb     $t6, 0x3F($sp)
/* 04BC */ beql   $t6, $zero, .L4F4
/* 04C0 */ lw     $ra, 0x24($sp)
/* 04C4 */ lw     $t7, 0xDC($a0)
/* 04C8 */ lw     $t8, 0x38($sp)
/* 04CC */ lui    $at, 0x3F80
/* 04D0 */ bnel   $t7, $zero, .L4F4
/* 04D4 */ lw     $ra, 0x24($sp)
/* 04D8 */ lw     $t9, GOT_objDrawModel($gp)
/* 04DC */ mtc1   $at, $f18
/* 04E0 */ sw     $t8, 0x10($sp)
/* 04E4 */ jalr   $t9
/* 04E8 */ swc1   $f18, 0x14($sp)
/* 04EC */ lw     $gp, 0x20($sp)
/* 04F0 */ lw     $ra, 0x24($sp)
.L4F4:
/* 04F4 */ addiu  $sp, $sp, 0x28
/* 04F8 */ jr     $ra
/* 04FC */ nop

# export 4
glabel SabreBaddie_free
/* 0500 */ lui    $gp, 0x0
/* 0504 */ ori    $gp, $gp, 0x0
/* 0508 */ nop
/* 050C */ addiu  $sp, $sp, -0x28
/* 0510 */ sw     $ra, 0x1C($sp)
/* 0514 */ sw     $gp, 0x18($sp)
/* 0518 */ sw     $a1, 0x2C($sp)
/* 051C */ or     $a3, $a0, $zero
/* 0520 */ lw     $t9, GOT_objFreeObjectType($gp)
/* 0524 */ lw     $t6, 0xB8($a3)
/* 0528 */ sw     $a3, 0x28($sp)
/* 052C */ or     $a0, $a3, $zero
/* 0530 */ addiu  $a1, $zero, 0x4
/* 0534 */ jalr   $t9
/* 0538 */ sw     $t6, 0x24($sp)
/* 053C */ lw     $a3, 0x28($sp)
/* 0540 */ lw     $gp, 0x18($sp)
/* 0544 */ lw     $a0, 0xC8($a3)
/* 0548 */ beqz   $a0, .L56C
/* 054C */ nop
/* 0550 */ lw     $t9, GOT_objFreeObject($gp)
/* 0554 */ sw     $a3, 0x28($sp)
/* 0558 */ jalr   $t9
/* 055C */ nop
/* 0560 */ lw     $a3, 0x28($sp)
/* 0564 */ lw     $gp, 0x18($sp)
/* 0568 */ sw     $zero, 0xC8($a3)
.L56C:
/* 056C */ lw     $t7, GOT_gDLL_baddiecontrol($gp)
/* 0570 */ or     $a0, $a3, $zero
/* 0574 */ lw     $a1, 0x24($sp)
/* 0578 */ lw     $t7, 0x0($t7)
/* 057C */ addiu  $a2, $zero, 0x1
/* 0580 */ lw     $t8, 0x0($t7)
/* 0584 */ lw     $t9, 0x40($t8)  # gDLL_baddiecontrol[15]
/* 0588 */ jalr   $t9
/* 058C */ nop
/* 0590 */ lw     $gp, 0x18($sp)
/* 0594 */ lw     $ra, 0x1C($sp)
/* 0598 */ addiu  $sp, $sp, 0x28
/* 059C */ jr     $ra
/* 05A0 */ nop

# export 5
glabel SabreBaddie_getModelFlags
/* 05A4 */ sw     $a0, 0x0($sp)
/* 05A8 */ addiu  $v0, $zero, 0x14B
/* 05AC */ jr     $ra
/* 05B0 */ nop

# export 6
glabel SabreBaddie_getStateSize
/* 05B4 */ sw     $a0, 0x0($sp)
/* 05B8 */ sw     $a1, 0x4($sp)
/* 05BC */ addiu  $v0, $zero, 0x3FC
/* 05C0 */ jr     $ra
/* 05C4 */ nop

# at 0xBC of the object: runs in sequences, fights or walks to its place
glabel SabreBaddie_seqCallback
/* 05C8 */ lui    $gp, 0x0
/* 05CC */ ori    $gp, $gp, 0x0
/* 05D0 */ nop
/* 05D4 */ addiu  $sp, $sp, -0x38
/* 05D8 */ sw     $s1, 0x24($sp)
/* 05DC */ or     $s1, $a0, $zero
/* 05E0 */ sw     $ra, 0x2C($sp)
/* 05E4 */ sw     $gp, 0x28($sp)
/* 05E8 */ sw     $s0, 0x20($sp)
/* 05EC */ sw     $a1, 0x3C($sp)
/* 05F0 */ sw     $a2, 0x40($sp)
/* 05F4 */ sw     $a3, 0x44($sp)
/* 05F8 */ lw     $t6, 0x4C($s1)
/* 05FC */ sw     $t6, 0x34($sp)
/* 0600 */ lw     $t7, 0xDC($s1)
/* 0604 */ lw     $s0, 0xB8($s1)
/* 0608 */ beql   $t7, $zero, .L61C
/* 060C */ lh     $v0, 0xB4($s1)
/* 0610 */ b      .L850
/* 0614 */ or     $v0, $zero, $zero
/* 0618 */ lh     $v0, 0xB4($s1)
.L61C:
/* 061C */ addiu  $at, $zero, -0x1
/* 0620 */ beql   $v0, $at, .L828
/* 0624 */ addiu  $at, $zero, -0x1
/* 0628 */ lw     $t8, GOT_gDLL_baddiecontrol($gp)
/* 062C */ or     $a0, $s1, $zero
/* 0630 */ or     $a1, $s0, $zero
/* 0634 */ lw     $t8, 0x0($t8)
/* 0638 */ addiu  $a2, $zero, 0x1
/* 063C */ lw     $t9, 0x0($t8)
/* 0640 */ lw     $t9, 0x30($t9)  # gDLL_baddiecontrol[11]
/* 0644 */ jalr   $t9
/* 0648 */ nop
/* 064C */ bnez   $v0, .L65C
/* 0650 */ lw     $gp, 0x28($sp)
/* 0654 */ b      .L850
/* 0658 */ addiu  $v0, $zero, 0x1
.L65C:
/* 065C */ lw     $t9, GOT_text($gp)
/* 0660 */ or     $a0, $s1, $zero
/* 0664 */ or     $a1, $s0, $zero
/* 0668 */ addiu  $t9, $t9, %lo(SabreBaddie_updateCommon)
/* 066C */ jalr   $t9
/* 0670 */ or     $a2, $s0, $zero
/* 0674 */ lh     $a0, 0x3A0($s0)
/* 0678 */ addiu  $at, $zero, -0x1
/* 067C */ lw     $gp, 0x28($sp)
/* 0680 */ beql   $a0, $at, .L6D0
/* 0684 */ lbu    $v0, 0x3B4($s0)
/* 0688 */ lw     $t9, GOT_bitTableGet($gp)
/* 068C */ jalr   $t9
/* 0690 */ nop
/* 0694 */ beqz   $v0, .L6CC
/* 0698 */ lw     $gp, 0x28($sp)
/* 069C */ lw     $t1, GOT_gDLL_animseq($gp)
/* 06A0 */ lw     $t0, 0x34($sp)
/* 06A4 */ lw     $a0, 0x40($sp)
/* 06A8 */ lw     $t1, 0x0($t1)
/* 06AC */ lh     $a1, 0x2C($t0)
/* 06B0 */ lw     $t2, 0x0($t1)
/* 06B4 */ lw     $t9, 0x58($t2)  # gDLL_animseq[21]
/* 06B8 */ jalr   $t9
/* 06BC */ nop
/* 06C0 */ lw     $gp, 0x28($sp)
/* 06C4 */ addiu  $t3, $zero, -0x1
/* 06C8 */ sh     $t3, 0x3A0($s0)
.L6CC:
/* 06CC */ lbu    $v0, 0x3B4($s0)
.L6D0:
/* 06D0 */ addiu  $at, $zero, 0x1
/* 06D4 */ addiu  $t7, $zero, -0x1
/* 06D8 */ beqz   $v0, .L7F4
/* 06DC */ or     $a0, $s1, $zero
/* 06E0 */ beq    $v0, $at, .L77C
/* 06E4 */ addiu  $at, $zero, 0x2
/* 06E8 */ bne    $v0, $at, .L7F4
/* 06EC */ lw     $a1, 0x40($sp)
/* 06F0 */ lw     $t9, GOT_text($gp)
/* 06F4 */ sh     $zero, 0x7A($a1)
/* 06F8 */ or     $a0, $s1, $zero
/* 06FC */ addiu  $t9, $t9, %lo(SabreBaddie_updateFight)
/* 0700 */ or     $a2, $s0, $zero
/* 0704 */ jalr   $t9
/* 0708 */ or     $a3, $s0, $zero
/* 070C */ lbu    $t4, 0x3B4($s0)
/* 0710 */ addiu  $at, $zero, 0x1
/* 0714 */ lw     $gp, 0x28($sp)
/* 0718 */ bne    $t4, $at, .L774
/* 071C */ addiu  $t5, $zero, 0x6
/* 0720 */ lw     $t8, GOT_gDLL_objfsa($gp)
/* 0724 */ lw     $t6, GOT_bss($gp)
/* 0728 */ lw     $t7, GOT_bss($gp)
/* 072C */ sh     $t5, 0x268($s0)
/* 0730 */ lw     $t8, 0x0($t8)
/* 0734 */ addiu  $t6, $t6, %lo(bss_0)
/* 0738 */ addiu  $t7, $t7, %lo(bss_38)
/* 073C */ sw     $t7, 0x14($sp)
/* 0740 */ sw     $t6, 0x10($sp)
/* 0744 */ lw     $t0, 0x0($t8)
/* 0748 */ lui    $at, 0x3F80
/* 074C */ mtc1   $at, $f0
/* 0750 */ lw     $t9, 0x8($t0)  # gDLL_objfsa[1]
/* 0754 */ or     $a0, $s1, $zero
/* 0758 */ mfc1   $a2, $f0
/* 075C */ mfc1   $a3, $f0
/* 0760 */ jalr   $t9
/* 0764 */ or     $a1, $s0, $zero
/* 0768 */ lw     $t1, 0x40($sp)
/* 076C */ lw     $gp, 0x28($sp)
/* 0770 */ sb     $zero, 0x62($t1)
.L774:
/* 0774 */ b      .L824
/* 0778 */ lh     $v0, 0xB4($s1)
.L77C:
/* 077C */ lw     $t3, GOT_gDLL_baddiecontrol($gp)
/* 0780 */ lw     $t2, GOT_bss($gp)
/* 0784 */ sw     $zero, 0x14($sp)
/* 0788 */ lw     $t3, 0x0($t3)
/* 078C */ addiu  $t2, $t2, %lo(bss_38)
/* 0790 */ sw     $t2, 0x10($sp)
/* 0794 */ lw     $t4, 0x0($t3)
/* 0798 */ lw     $a3, GOT_bss($gp)
/* 079C */ or     $a0, $s1, $zero
/* 07A0 */ lw     $t9, 0x34($t4)  # gDLL_baddiecontrol[12]
/* 07A4 */ lw     $a1, 0x40($sp)
/* 07A8 */ or     $a2, $s0, $zero
/* 07AC */ jalr   $t9
/* 07B0 */ addiu  $a3, $a3, %lo(bss_0)
/* 07B4 */ beqz   $v0, .L7EC
/* 07B8 */ lw     $gp, 0x28($sp)
/* 07BC */ lw     $t5, GOT_gDLL_baddiecontrol($gp)
/* 07C0 */ lui    $a2, 0x3E2E
/* 07C4 */ ori    $a2, $a2, 0x147B
/* 07C8 */ lw     $t5, 0x0($t5)
/* 07CC */ or     $a0, $s1, $zero
/* 07D0 */ or     $a1, $s0, $zero
/* 07D4 */ lw     $t6, 0x0($t5)
/* 07D8 */ addiu  $a3, $zero, 0x1
/* 07DC */ lw     $t9, 0x2C($t6)  # gDLL_baddiecontrol[10]
/* 07E0 */ jalr   $t9
/* 07E4 */ nop
/* 07E8 */ lw     $gp, 0x28($sp)
.L7EC:
/* 07EC */ b      .L824
/* 07F0 */ lh     $v0, 0xB4($s1)
.L7F4:
/* 07F4 */ lw     $v0, 0x40($sp)
/* 07F8 */ lw     $t9, GOT_text($gp)
/* 07FC */ or     $a1, $s0, $zero
/* 0800 */ sh     $t7, 0x7A($v0)
/* 0804 */ lh     $t8, 0x7A($v0)
/* 0808 */ addiu  $t9, $t9, %lo(SabreBaddie_lookForTarget)
/* 080C */ or     $a2, $s0, $zero
/* 0810 */ andi   $t0, $t8, 0xFFBF
/* 0814 */ jalr   $t9
/* 0818 */ sh     $t0, 0x7A($v0)
/* 081C */ lw     $gp, 0x28($sp)
/* 0820 */ lh     $v0, 0xB4($s1)
.L824:
/* 0824 */ addiu  $at, $zero, -0x1
.L828:
/* 0828 */ bnel   $v0, $at, .L848
/* 082C */ lbu    $v0, 0x3B4($s0)
/* 0830 */ lhu    $t1, 0x3B2($s0)
/* 0834 */ or     $v0, $zero, $zero
/* 0838 */ ori    $t2, $t1, 0x2
/* 083C */ b      .L850
/* 0840 */ sh     $t2, 0x3B2($s0)
/* 0844 */ lbu    $v0, 0x3B4($s0)
.L848:
/* 0848 */ sltu   $t3, $zero, $v0
/* 084C */ or     $v0, $t3, $zero
.L850:
/* 0850 */ lw     $ra, 0x2C($sp)
/* 0854 */ lw     $s0, 0x20($sp)
/* 0858 */ lw     $s1, 0x24($sp)
/* 085C */ jr     $ra
/* 0860 */ addiu  $sp, $sp, 0x38

# every frame: distance, blinking, music, held sword, messages, hits
glabel SabreBaddie_updateCommon
/* 0864 */ lui    $gp, 0x0
/* 0868 */ ori    $gp, $gp, 0x0
/* 086C */ nop
/* 0870 */ addiu  $sp, $sp, -0x58
/* 0874 */ sw     $s2, 0x34($sp)
/* 0878 */ sw     $s1, 0x30($sp)
/* 087C */ sw     $s0, 0x2C($sp)
/* 0880 */ or     $s0, $a0, $zero
/* 0884 */ or     $s1, $a1, $zero
/* 0888 */ or     $s2, $a2, $zero
/* 088C */ sw     $ra, 0x3C($sp)
/* 0890 */ sw     $gp, 0x38($sp)
/* 0894 */ lw     $v0, 0xC8($s0)
/* 0898 */ beql   $v0, $zero, .L8AC
/* 089C */ lw     $v0, 0x2C8($s2)
/* 08A0 */ lw     $t6, 0x30($s0)
/* 08A4 */ sw     $t6, 0x30($v0)
/* 08A8 */ lw     $v0, 0x2C8($s2)
.L8AC:
/* 08AC */ beqz   $v0, .L91C
/* 08B0 */ nop
/* 08B4 */ lwc1   $f4, 0x18($v0)
/* 08B8 */ lwc1   $f6, 0x18($s0)
/* 08BC */ lw     $t9, GOT_sqrtf($gp)
/* 08C0 */ sub.s  $f8, $f4, $f6
/* 08C4 */ swc1   $f8, 0x4C($sp)
/* 08C8 */ lw     $t7, 0x2C8($s2)
/* 08CC */ lwc1   $f16, 0x1C($s0)
/* 08D0 */ lwc1   $f10, 0x1C($t7)
/* 08D4 */ sub.s  $f18, $f10, $f16
/* 08D8 */ lwc1   $f10, 0x4C($sp)
/* 08DC */ swc1   $f18, 0x50($sp)
/* 08E0 */ lw     $t8, 0x2C8($s2)
/* 08E4 */ lwc1   $f6, 0x20($s0)
/* 08E8 */ mul.s  $f16, $f10, $f10
/* 08EC */ lwc1   $f4, 0x20($t8)
/* 08F0 */ lwc1   $f18, 0x50($sp)
/* 08F4 */ sub.s  $f8, $f4, $f6
/* 08F8 */ mul.s  $f4, $f18, $f18
/* 08FC */ swc1   $f8, 0x54($sp)
/* 0900 */ lwc1   $f8, 0x54($sp)
/* 0904 */ mul.s  $f10, $f8, $f8
/* 0908 */ add.s  $f6, $f16, $f4
/* 090C */ jalr   $t9
/* 0910 */ add.s  $f12, $f10, $f6
/* 0914 */ lw     $gp, 0x38($sp)
/* 0918 */ swc1   $f0, 0x2B8($s2)
.L91C:
/* 091C */ lw     $t9, GOT_objBlinkEyes($gp)
/* 0920 */ or     $a0, $s0, $zero
/* 0924 */ addiu  $a1, $s1, 0x3BC
/* 0928 */ jalr   $t9
/* 092C */ nop
/* 0930 */ lbu    $t9, 0x3B0($s1)
/* 0934 */ lw     $gp, 0x38($sp)
/* 0938 */ addiu  $t1, $zero, 0x5
/* 093C */ andi   $t0, $t9, 0x1
/* 0940 */ bnez   $t0, .L988
/* 0944 */ nop
/* 0948 */ sw     $t1, 0x10($sp)
/* 094C */ lh     $t2, 0x3A6($s1)
/* 0950 */ lw     $t4, GOT_gDLL_baddiecontrol($gp)
/* 0954 */ or     $a0, $s0, $zero
/* 0958 */ sw     $t2, 0x14($sp)
/* 095C */ lh     $t3, 0x3A4($s1)
/* 0960 */ lw     $t4, 0x0($t4)
/* 0964 */ or     $a1, $s2, $zero
/* 0968 */ sw     $t3, 0x18($sp)
/* 096C */ lw     $t5, 0x0($t4)
/* 0970 */ addiu  $a2, $s1, 0x3B2
/* 0974 */ addiu  $a3, $zero, 0x4
/* 0978 */ lw     $t9, 0x3C($t5)  # gDLL_baddiecontrol[14]
/* 097C */ jalr   $t9
/* 0980 */ nop
/* 0984 */ lw     $gp, 0x38($sp)
.L988:
/* 0988 */ lw     $t6, GOT_gDLL_baddiecontrol($gp)
/* 098C */ or     $a0, $s0, $zero
/* 0990 */ or     $a1, $s1, $zero
/* 0994 */ lw     $t6, 0x0($t6)
/* 0998 */ lw     $t7, 0x0($t6)
/* 099C */ lw     $t9, 0x5C($t7)  # gDLL_baddiecontrol[22]
/* 09A0 */ jalr   $t9
/* 09A4 */ nop
/* 09A8 */ lw     $gp, 0x38($sp)
/* 09AC */ lh     $a3, 0x39E($s1)
/* 09B0 */ addiu  $a2, $s1, 0x34C
/* 09B4 */ lw     $t0, GOT_gDLL_baddiecontrol($gp)
/* 09B8 */ addiu  $t8, $s1, 0x3B4
/* 09BC */ sw     $t8, 0x10($sp)
/* 09C0 */ lw     $t0, 0x0($t0)
/* 09C4 */ sw     $a2, 0x44($sp)
/* 09C8 */ sw     $zero, 0x1C($sp)
/* 09CC */ sw     $zero, 0x18($sp)
/* 09D0 */ sw     $zero, 0x14($sp)
/* 09D4 */ lw     $t1, 0x0($t0)
/* 09D8 */ or     $a0, $s0, $zero
/* 09DC */ or     $a1, $s2, $zero
/* 09E0 */ lw     $t9, 0x54($t1)  # gDLL_baddiecontrol[20]
/* 09E4 */ jalr   $t9
/* 09E8 */ nop
/* 09EC */ lw     $gp, 0x38($sp)
/* 09F0 */ lh     $a3, 0x39E($s1)
/* 09F4 */ addiu  $t4, $zero, 0x1
/* 09F8 */ lw     $t6, GOT_gDLL_baddiecontrol($gp)
/* 09FC */ lw     $t2, GOT_data($gp)
/* 0A00 */ lw     $t3, GOT_data($gp)
/* 0A04 */ lw     $t6, 0x0($t6)
/* 0A08 */ addiu  $t5, $s1, 0x3A8
/* 0A0C */ addiu  $t2, $t2, %lo(data_168)
/* 0A10 */ addiu  $t3, $t3, %lo(data_1D0)
/* 0A14 */ sw     $t3, 0x14($sp)
/* 0A18 */ sw     $t2, 0x10($sp)
/* 0A1C */ sw     $t5, 0x1C($sp)
/* 0A20 */ sw     $t4, 0x18($sp)
/* 0A24 */ sw     $zero, 0x20($sp)
/* 0A28 */ lw     $t7, 0x0($t6)
/* 0A2C */ lw     $a2, 0x44($sp)
/* 0A30 */ or     $a0, $s0, $zero
/* 0A34 */ lw     $t9, 0x50($t7)  # gDLL_baddiecontrol[19]
/* 0A38 */ or     $a1, $s2, $zero
/* 0A3C */ jalr   $t9
/* 0A40 */ nop
/* 0A44 */ slti   $at, $v0, 0x4
/* 0A48 */ bnez   $at, .LA6C
/* 0A4C */ lw     $gp, 0x38($sp)
/* 0A50 */ addiu  $t8, $zero, 0x2
/* 0A54 */ sb     $t8, 0x3B4($s1)
/* 0A58 */ lw     $t9, GOT_objGetPlayer($gp)
/* 0A5C */ jalr   $t9
/* 0A60 */ nop
/* 0A64 */ lw     $gp, 0x38($sp)
/* 0A68 */ sw     $v0, 0x2C8($s2)
.LA6C:
/* 0A6C */ lw     $ra, 0x3C($sp)
/* 0A70 */ lw     $s0, 0x2C($sp)
/* 0A74 */ lw     $s1, 0x30($sp)
/* 0A78 */ lw     $s2, 0x34($sp)
/* 0A7C */ jr     $ra
/* 0A80 */ addiu  $sp, $sp, 0x58

# with a target: drops it if lost, runs the state machines
glabel SabreBaddie_updateFight
/* 0A84 */ lui    $gp, 0x0
/* 0A88 */ ori    $gp, $gp, 0x0
/* 0A8C */ nop
/* 0A90 */ addiu  $sp, $sp, -0x38
/* 0A94 */ sw     $s2, 0x24($sp)
/* 0A98 */ sw     $s1, 0x20($sp)
/* 0A9C */ sw     $s0, 0x1C($sp)
/* 0AA0 */ or     $s0, $a0, $zero
/* 0AA4 */ or     $s1, $a3, $zero
/* 0AA8 */ or     $s2, $a2, $zero
/* 0AAC */ sw     $ra, 0x2C($sp)
/* 0AB0 */ sw     $gp, 0x28($sp)
/* 0AB4 */ sw     $a1, 0x3C($sp)
/* 0AB8 */ lw     $t6, 0x4C($s0)
/* 0ABC */ lw     $t1, GOT_gDLL_baddiecontrol($gp)
/* 0AC0 */ or     $a0, $s0, $zero
/* 0AC4 */ sw     $t6, 0x34($sp)
/* 0AC8 */ lw     $v0, 0x54($s0)
/* 0ACC */ or     $a1, $s1, $zero
/* 0AD0 */ addiu  $a3, $zero, 0x1
/* 0AD4 */ lh     $t7, 0x58($v0)
/* 0AD8 */ ori    $t8, $t7, 0x1
/* 0ADC */ sh     $t8, 0x58($v0)
/* 0AE0 */ lhu    $t9, 0x3E2($s2)
/* 0AE4 */ lw     $t1, 0x0($t1)
/* 0AE8 */ addiu  $t0, $t9, 0x28
/* 0AEC */ mtc1   $t0, $f4
/* 0AF0 */ lw     $t2, 0x0($t1)
/* 0AF4 */ cvt.s.w $f4, $f4
/* 0AF8 */ lw     $t9, 0x44($t2)  # gDLL_baddiecontrol[16]
/* 0AFC */ mfc1   $a2, $f4
/* 0B00 */ jalr   $t9
/* 0B04 */ nop
/* 0B08 */ lw     $gp, 0x28($sp)
/* 0B0C */ beqz   $v0, .LB68
/* 0B10 */ lw     $a0, 0x3C($sp)
/* 0B14 */ lw     $t3, 0x3AC($s2)
/* 0B18 */ sb     $zero, 0x33D($s1)
/* 0B1C */ addiu  $at, $zero, -0x1
/* 0B20 */ sw     $t3, 0x2C8($s1)
/* 0B24 */ lw     $t4, 0x34($sp)
/* 0B28 */ lh     $a1, 0x24($t4)
/* 0B2C */ beql   $a1, $at, .LB68
/* 0B30 */ sw     $zero, 0x2C8($s1)
/* 0B34 */ beql   $a0, $zero, .LB5C
/* 0B38 */ addiu  $t7, $zero, 0x1
/* 0B3C */ lw     $t5, GOT_gDLL_animseq($gp)
/* 0B40 */ lw     $t5, 0x0($t5)
/* 0B44 */ lw     $t6, 0x0($t5)
/* 0B48 */ lw     $t9, 0x58($t6)  # gDLL_animseq[21]
/* 0B4C */ jalr   $t9
/* 0B50 */ nop
/* 0B54 */ lw     $gp, 0x28($sp)
/* 0B58 */ addiu  $t7, $zero, 0x1
.LB5C:
/* 0B5C */ b      .LB68
/* 0B60 */ sb     $t7, 0x3B4($s2)
/* 0B64 */ sw     $zero, 0x2C8($s1)
.LB68:
/* 0B68 */ lw     $t8, GOT_gDLL_baddiecontrol($gp)
/* 0B6C */ lui    $a2, 0x3E2E
/* 0B70 */ ori    $a2, $a2, 0x147B
/* 0B74 */ lw     $t8, 0x0($t8)
/* 0B78 */ or     $a0, $s0, $zero
/* 0B7C */ or     $a1, $s1, $zero
/* 0B80 */ lw     $t0, 0x0($t8)
/* 0B84 */ addiu  $a3, $zero, 0x1
/* 0B88 */ lw     $t9, 0x2C($t0)  # gDLL_baddiecontrol[10]
/* 0B8C */ jalr   $t9
/* 0B90 */ nop
/* 0B94 */ lw     $gp, 0x28($sp)
/* 0B98 */ lw     $t1, 0xC0($s0)
/* 0B9C */ or     $a0, $s0, $zero
/* 0BA0 */ lw     $t4, GOT_gDLL_objfsa($gp)
/* 0BA4 */ lw     $t2, GOT_bss($gp)
/* 0BA8 */ lw     $t3, GOT_bss($gp)
/* 0BAC */ sw     $t1, 0x3AC($s2)
/* 0BB0 */ sw     $zero, 0xC0($s0)
/* 0BB4 */ lw     $t4, 0x0($t4)
/* 0BB8 */ lw     $at, GOT_D_8008C958($gp)
/* 0BBC */ addiu  $t2, $t2, %lo(bss_0)
/* 0BC0 */ addiu  $t3, $t3, %lo(bss_38)
/* 0BC4 */ sw     $t3, 0x14($sp)
/* 0BC8 */ sw     $t2, 0x10($sp)
/* 0BCC */ lw     $t5, 0x0($t4)
/* 0BD0 */ lwc1   $f0, 0x0($at)
/* 0BD4 */ or     $a1, $s1, $zero
/* 0BD8 */ lw     $t9, 0x8($t5)  # gDLL_objfsa[1]
/* 0BDC */ mfc1   $a2, $f0
/* 0BE0 */ mfc1   $a3, $f0
/* 0BE4 */ jalr   $t9
/* 0BE8 */ nop
/* 0BEC */ lw     $t6, 0x3AC($s2)
/* 0BF0 */ lw     $gp, 0x28($sp)
/* 0BF4 */ sw     $t6, 0xC0($s0)
/* 0BF8 */ lw     $ra, 0x2C($sp)
/* 0BFC */ lw     $s0, 0x1C($sp)
/* 0C00 */ lw     $s1, 0x20($sp)
/* 0C04 */ lw     $s2, 0x24($sp)
/* 0C08 */ jr     $ra
/* 0C0C */ addiu  $sp, $sp, 0x38

# without a target: takes one in range and starts the fight, unless flag 2 is set
glabel SabreBaddie_lookForTarget
/* 0C10 */ lui    $gp, 0x0
/* 0C14 */ ori    $gp, $gp, 0x0
/* 0C18 */ nop
/* 0C1C */ addiu  $sp, $sp, -0x40
/* 0C20 */ sw     $s0, 0x2C($sp)
/* 0C24 */ or     $s0, $a1, $zero
/* 0C28 */ sw     $ra, 0x34($sp)
/* 0C2C */ sw     $gp, 0x30($sp)
/* 0C30 */ sw     $a0, 0x40($sp)
/* 0C34 */ sw     $a2, 0x48($sp)
/* 0C38 */ lbu    $t6, 0x3B0($s0)
/* 0C3C */ andi   $t7, $t6, 0x2
/* 0C40 */ bnel   $t7, $zero, .LCF8
/* 0C44 */ lw     $ra, 0x34($sp)
/* 0C48 */ lhu    $t8, 0x3E2($s0)
/* 0C4C */ lw     $a0, 0x40($sp)
/* 0C50 */ lw     $a1, 0x48($sp)
/* 0C54 */ mtc1   $t8, $f4
/* 0C58 */ lui    $at, 0x4F80
/* 0C5C */ bgez   $t8, .LC70
/* 0C60 */ cvt.s.w $f4, $f4
/* 0C64 */ mtc1   $at, $f6
/* 0C68 */ nop
/* 0C6C */ add.s  $f4, $f4, $f6
.LC70:
/* 0C70 */ lw     $t9, GOT_gDLL_baddiecontrol($gp)
/* 0C74 */ mfc1   $a2, $f4
/* 0C78 */ ori    $a3, $zero, 0x8000
/* 0C7C */ lw     $t9, 0x0($t9)
/* 0C80 */ lw     $t0, 0x0($t9)
/* 0C84 */ lw     $t9, 0x48($t0)  # gDLL_baddiecontrol[17]
/* 0C88 */ jalr   $t9
/* 0C8C */ nop
/* 0C90 */ beqz   $v0, .LCF4
/* 0C94 */ lw     $gp, 0x30($sp)
/* 0C98 */ lh     $a3, 0x39E($s0)
/* 0C9C */ lw     $t3, GOT_gDLL_baddiecontrol($gp)
/* 0CA0 */ addiu  $t1, $s0, 0x3B4
/* 0CA4 */ addiu  $t2, $zero, 0x1
/* 0CA8 */ lw     $t3, 0x0($t3)
/* 0CAC */ sw     $t2, 0x20($sp)
/* 0CB0 */ sw     $t1, 0x10($sp)
/* 0CB4 */ sw     $v0, 0x3C($sp)
/* 0CB8 */ sw     $zero, 0x1C($sp)
/* 0CBC */ sw     $zero, 0x18($sp)
/* 0CC0 */ sw     $zero, 0x14($sp)
/* 0CC4 */ lw     $t4, 0x0($t3)
/* 0CC8 */ lw     $a0, 0x40($sp)
/* 0CCC */ lw     $a1, 0x48($sp)
/* 0CD0 */ lw     $t9, 0x28($t4)  # gDLL_baddiecontrol[9]
/* 0CD4 */ addiu  $a2, $s0, 0x34C
/* 0CD8 */ jalr   $t9
/* 0CDC */ nop
/* 0CE0 */ lw     $t5, 0x48($sp)
/* 0CE4 */ lw     $v1, 0x3C($sp)
/* 0CE8 */ lw     $gp, 0x30($sp)
/* 0CEC */ sb     $zero, 0x33D($t5)
/* 0CF0 */ sw     $v1, 0x2C8($t5)
.LCF4:
/* 0CF4 */ lw     $ra, 0x34($sp)
.LCF8:
/* 0CF8 */ lw     $s0, 0x2C($sp)
/* 0CFC */ addiu  $sp, $sp, 0x40
/* 0D00 */ jr     $ra
/* 0D04 */ nop

# move state 0: animation 0x89, turns to the enemy
glabel SabreBaddie_moveStateStand
/* 0D08 */ lui    $gp, 0x0
/* 0D0C */ ori    $gp, $gp, 0x0
/* 0D10 */ nop
/* 0D14 */ addiu  $sp, $sp, -0x20
/* 0D18 */ sw     $s0, 0x14($sp)
/* 0D1C */ mtc1   $a2, $f12
/* 0D20 */ mtc1   $zero, $f0
/* 0D24 */ or     $s0, $a1, $zero
/* 0D28 */ sw     $ra, 0x1C($sp)
/* 0D2C */ sw     $gp, 0x18($sp)
/* 0D30 */ sw     $a0, 0x20($sp)
/* 0D34 */ lw     $t6, GOT_gDLL_objfsa($gp)
/* 0D38 */ swc1   $f0, 0x278($s0)
/* 0D3C */ swc1   $f0, 0x27C($s0)
/* 0D40 */ lw     $t6, 0x0($t6)
/* 0D44 */ mfc1   $a2, $f12
/* 0D48 */ lw     $a0, 0x20($sp)
/* 0D4C */ lw     $t7, 0x0($t6)
/* 0D50 */ or     $a1, $s0, $zero
/* 0D54 */ addiu  $a3, $zero, 0x5
/* 0D58 */ lw     $t9, 0x30($t7)  # gDLL_objfsa[11]
/* 0D5C */ jalr   $t9
/* 0D60 */ nop
/* 0D64 */ lb     $t8, 0x272($s0)
/* 0D68 */ lw     $gp, 0x18($sp)
/* 0D6C */ lw     $a0, 0x20($sp)
/* 0D70 */ beqz   $t8, .LD94
/* 0D74 */ nop
/* 0D78 */ lw     $t9, GOT_objSetAnim($gp)
/* 0D7C */ addiu  $a1, $zero, 0x89
/* 0D80 */ addiu  $a2, $zero, 0x0
/* 0D84 */ jalr   $t9
/* 0D88 */ or     $a3, $zero, $zero
/* 0D8C */ lw     $gp, 0x18($sp)
/* 0D90 */ sb     $zero, 0x33A($s0)
.LD94:
/* 0D94 */ lw     $at, GOT_ro($gp)
/* 0D98 */ or     $v0, $zero, $zero
/* 0D9C */ lwc1   $f4, %lo(ro_0)($at)
/* 0DA0 */ swc1   $f4, 0x298($s0)
/* 0DA4 */ lw     $ra, 0x1C($sp)
/* 0DA8 */ lw     $s0, 0x14($sp)
/* 0DAC */ jr     $ra
/* 0DB0 */ addiu  $sp, $sp, 0x20

# move state 1: turn and speed from the stick, three animations by speed
glabel SabreBaddie_moveStateWalk
/* 0DB4 */ lui    $gp, 0x0
/* 0DB8 */ ori    $gp, $gp, 0x0
/* 0DBC */ nop
/* 0DC0 */ addiu  $sp, $sp, -0x28
/* 0DC4 */ sw     $s0, 0x1C($sp)
/* 0DC8 */ or     $s0, $a0, $zero
/* 0DCC */ sw     $ra, 0x24($sp)
/* 0DD0 */ sw     $gp, 0x20($sp)
/* 0DD4 */ sw     $a1, 0x2C($sp)
/* 0DD8 */ sw     $a2, 0x30($sp)
/* 0DDC */ lw     $t6, GOT_gDLL_baddiecontrol($gp)
/* 0DE0 */ lui    $at, 0x4140
/* 0DE4 */ mtc1   $at, $f4
/* 0DE8 */ lw     $t6, 0x0($t6)
/* 0DEC */ lw     $a2, 0xB8($s0)
/* 0DF0 */ swc1   $f4, 0x10($sp)
/* 0DF4 */ lw     $t7, 0x0($t6)
/* 0DF8 */ or     $a0, $s0, $zero
/* 0DFC */ lw     $a1, 0x2C($sp)
/* 0E00 */ lw     $t9, 0x10($t7)  # gDLL_baddiecontrol[3]
/* 0E04 */ lui    $a3, 0x3F80
/* 0E08 */ jalr   $t9
/* 0E0C */ nop
/* 0E10 */ lw     $gp, 0x20($sp)
/* 0E14 */ lh     $a0, 0xA0($s0)
/* 0E18 */ sll    $t2, $zero, 1
/* 0E1C */ lw     $t1, GOT_data($gp)
/* 0E20 */ lw     $t0, 0x2C($sp)
/* 0E24 */ or     $a2, $zero, $zero
/* 0E28 */ addiu  $t1, $t1, %lo(data_1EC)
/* 0E2C */ lh     $t8, 0x0($t1)
/* 0E30 */ lwc1   $f2, 0x98($s0)
/* 0E34 */ or     $v1, $zero, $zero
/* 0E38 */ beq    $a0, $t8, .LE60
/* 0E3C */ addu   $v0, $t1, $t2
/* 0E40 */ addiu  $a1, $zero, 0x3
/* 0E44 */ lh     $t3, 0x2($v0)
.LE48:
/* 0E48 */ addiu  $v1, $v1, 0x1
/* 0E4C */ addiu  $v0, $v0, 0x2
/* 0E50 */ beql   $a0, $t3, .LE64
/* 0E54 */ slti   $at, $v1, 0x3
/* 0E58 */ bnel   $v1, $a1, .LE48
/* 0E5C */ lh     $t3, 0x2($v0)
.LE60:
/* 0E60 */ slti   $at, $v1, 0x3
.LE64:
/* 0E64 */ bnez   $at, .LE70
/* 0E68 */ nop
/* 0E6C */ or     $v1, $zero, $zero
.LE70:
/* 0E70 */ lw     $t6, GOT_data($gp)
/* 0E74 */ sll    $t5, $v1, 3
/* 0E78 */ lwc1   $f0, 0x28C($t0)
/* 0E7C */ addiu  $t6, $t6, %lo(data_1F4)
/* 0E80 */ addu   $v0, $t5, $t6
/* 0E84 */ lwc1   $f6, 0x0($v0)
/* 0E88 */ addiu  $at, $zero, 0x1
/* 0E8C */ c.lt.s $f0, $f6
/* 0E90 */ nop
/* 0E94 */ bc1fl  .LEB8
/* 0E98 */ lwc1   $f8, 0x4($v0)
/* 0E9C */ bne    $v1, $at, .LEAC
/* 0EA0 */ addiu  $a2, $zero, 0x1
/* 0EA4 */ b      .LF24
/* 0EA8 */ addiu  $v0, $zero, 0x1
.LEAC:
/* 0EAC */ b      .LEDC
/* 0EB0 */ addiu  $v1, $v1, -0x1
/* 0EB4 */ lwc1   $f8, 0x4($v0)
.LEB8:
/* 0EB8 */ c.le.s $f8, $f0
/* 0EBC */ nop
/* 0EC0 */ bc1f   .LEDC
/* 0EC4 */ nop
/* 0EC8 */ bnez   $v1, .LED8
/* 0ECC */ addiu  $a2, $zero, 0x1
/* 0ED0 */ mtc1   $zero, $f2
/* 0ED4 */ nop
.LED8:
/* 0ED8 */ addiu  $v1, $v1, 0x1
.LEDC:
/* 0EDC */ beqz   $a2, .LF08
/* 0EE0 */ sll    $t7, $v1, 1
/* 0EE4 */ addu   $t9, $t1, $t7
/* 0EE8 */ lh     $a1, 0x0($t9)
/* 0EEC */ lw     $t9, GOT_objSetAnim($gp)
/* 0EF0 */ mfc1   $a2, $f2
/* 0EF4 */ or     $a0, $s0, $zero
/* 0EF8 */ jalr   $t9
/* 0EFC */ or     $a3, $zero, $zero
/* 0F00 */ lw     $gp, 0x20($sp)
/* 0F04 */ lw     $t0, 0x2C($sp)
.LF08:
/* 0F08 */ lw     $t9, GOT_objCalcAnimSpeed($gp)
/* 0F0C */ or     $a0, $s0, $zero
/* 0F10 */ lw     $a1, 0x278($t0)
/* 0F14 */ jalr   $t9
/* 0F18 */ addiu  $a2, $t0, 0x298
/* 0F1C */ lw     $gp, 0x20($sp)
/* 0F20 */ or     $v0, $zero, $zero
.LF24:
/* 0F24 */ lw     $ra, 0x24($sp)
/* 0F28 */ lw     $s0, 0x1C($sp)
/* 0F2C */ addiu  $sp, $sp, 0x28
/* 0F30 */ jr     $ra
/* 0F34 */ nop

# move state 2: ready stance towards the enemy, ends at once when he is within 26
glabel SabreBaddie_moveStateReady
/* 0F38 */ lui    $gp, 0x0
/* 0F3C */ ori    $gp, $gp, 0x0
/* 0F40 */ nop
/* 0F44 */ addiu  $sp, $sp, -0x40
/* 0F48 */ sw     $s1, 0x24($sp)
/* 0F4C */ sw     $s0, 0x20($sp)
/* 0F50 */ or     $s0, $a1, $zero
/* 0F54 */ or     $s1, $a0, $zero
/* 0F58 */ sw     $ra, 0x2C($sp)
/* 0F5C */ sw     $gp, 0x28($sp)
/* 0F60 */ sw     $a2, 0x48($sp)
/* 0F64 */ lb     $t6, 0x272($s0)
/* 0F68 */ or     $a0, $s1, $zero
/* 0F6C */ beqz   $t6, .LF90
/* 0F70 */ nop
/* 0F74 */ lw     $t9, GOT_objSetAnim($gp)
/* 0F78 */ addiu  $a1, $zero, 0x8C
/* 0F7C */ addiu  $a2, $zero, 0x0
/* 0F80 */ jalr   $t9
/* 0F84 */ or     $a3, $zero, $zero
/* 0F88 */ lw     $gp, 0x28($sp)
/* 0F8C */ sb     $zero, 0x33A($s0)
.LF90:
/* 0F90 */ lw     $at, GOT_ro($gp)
/* 0F94 */ lw     $v0, 0x2C8($s0)
/* 0F98 */ mtc1   $zero, $f18
/* 0F9C */ addiu  $t7, $zero, 0x1
/* 0FA0 */ sb     $t7, 0x341($s0)
/* 0FA4 */ lwc1   $f16, %lo(ro_4)($at)
/* 0FA8 */ swc1   $f18, 0x278($s0)
/* 0FAC */ beqz   $v0, .L107C
/* 0FB0 */ swc1   $f16, 0x298($s0)
/* 0FB4 */ lwc1   $f8, 0x18($v0)
/* 0FB8 */ lwc1   $f10, 0x18($s1)
/* 0FBC */ sub.s  $f16, $f8, $f10
/* 0FC0 */ swc1   $f16, 0x34($sp)
/* 0FC4 */ lw     $t8, 0x2C8($s0)
/* 0FC8 */ lwc1   $f4, 0x1C($s1)
/* 0FCC */ lwc1   $f18, 0x1C($t8)
/* 0FD0 */ sub.s  $f6, $f18, $f4
/* 0FD4 */ lwc1   $f18, 0x34($sp)
/* 0FD8 */ swc1   $f6, 0x38($sp)
/* 0FDC */ lw     $t9, 0x2C8($s0)
/* 0FE0 */ lwc1   $f10, 0x20($s1)
/* 0FE4 */ mul.s  $f4, $f18, $f18
/* 0FE8 */ lwc1   $f8, 0x20($t9)
/* 0FEC */ lwc1   $f6, 0x38($sp)
/* 0FF0 */ lw     $t9, GOT_sqrtf($gp)
/* 0FF4 */ sub.s  $f16, $f8, $f10
/* 0FF8 */ mul.s  $f8, $f6, $f6
/* 0FFC */ swc1   $f16, 0x3C($sp)
/* 1000 */ lwc1   $f16, 0x3C($sp)
/* 1004 */ mul.s  $f18, $f16, $f16
/* 1008 */ add.s  $f10, $f4, $f8
/* 100C */ jalr   $t9
/* 1010 */ add.s  $f12, $f18, $f10
/* 1014 */ lui    $at, 0x41D0
/* 1018 */ mtc1   $at, $f6
/* 101C */ lui    $at, 0x3F80
/* 1020 */ lw     $gp, 0x28($sp)
/* 1024 */ c.lt.s $f0, $f6
/* 1028 */ addiu  $t0, $zero, 0x1
/* 102C */ bc1f   .L107C
/* 1030 */ nop
/* 1034 */ lw     $t3, GOT_gDLL_objfsa($gp)
/* 1038 */ lw     $t1, GOT_bss($gp)
/* 103C */ lw     $t2, GOT_bss($gp)
/* 1040 */ sb     $t0, 0x33A($s0)
/* 1044 */ lw     $t3, 0x0($t3)
/* 1048 */ addiu  $t1, $t1, %lo(bss_0)
/* 104C */ addiu  $t2, $t2, %lo(bss_38)
/* 1050 */ sw     $t2, 0x14($sp)
/* 1054 */ sw     $t1, 0x10($sp)
/* 1058 */ lw     $t4, 0x0($t3)
/* 105C */ mtc1   $at, $f0
/* 1060 */ or     $a0, $s1, $zero
/* 1064 */ lw     $t9, 0x8($t4)  # gDLL_objfsa[1]
/* 1068 */ mfc1   $a2, $f0
/* 106C */ mfc1   $a3, $f0
/* 1070 */ jalr   $t9
/* 1074 */ or     $a1, $s0, $zero
/* 1078 */ lw     $gp, 0x28($sp)
.L107C:
/* 107C */ lw     $t5, GOT_gDLL_objfsa($gp)
/* 1080 */ or     $a0, $s1, $zero
/* 1084 */ or     $a1, $s0, $zero
/* 1088 */ lw     $t5, 0x0($t5)
/* 108C */ lw     $a2, 0x48($sp)
/* 1090 */ addiu  $a3, $zero, 0x4
/* 1094 */ lw     $t6, 0x0($t5)
/* 1098 */ lw     $t9, 0x30($t6)  # gDLL_objfsa[11]
/* 109C */ jalr   $t9
/* 10A0 */ nop
/* 10A4 */ lw     $gp, 0x28($sp)
/* 10A8 */ or     $a0, $s1, $zero
/* 10AC */ or     $a1, $s0, $zero
/* 10B0 */ lw     $t7, GOT_gDLL_objfsa($gp)
/* 10B4 */ lw     $a2, 0x48($sp)
/* 10B8 */ addiu  $a3, $zero, 0x1
/* 10BC */ lw     $t7, 0x0($t7)
/* 10C0 */ lw     $t8, 0x0($t7)
/* 10C4 */ lw     $t9, 0x20($t8)  # gDLL_objfsa[7]
/* 10C8 */ jalr   $t9
/* 10CC */ nop
/* 10D0 */ lw     $gp, 0x28($sp)
/* 10D4 */ or     $v0, $zero, $zero
/* 10D8 */ lw     $ra, 0x2C($sp)
/* 10DC */ lw     $s0, 0x20($sp)
/* 10E0 */ lw     $s1, 0x24($sp)
/* 10E4 */ jr     $ra
/* 10E8 */ addiu  $sp, $sp, 0x40

# move state 3: animation 0x90 with speed 1
glabel SabreBaddie_moveStateJumpForward
/* 10EC */ lui    $gp, 0x0
/* 10F0 */ ori    $gp, $gp, 0x0
/* 10F4 */ nop
/* 10F8 */ addiu  $sp, $sp, -0x20
/* 10FC */ sw     $s0, 0x14($sp)
/* 1100 */ or     $s0, $a1, $zero
/* 1104 */ sw     $ra, 0x1C($sp)
/* 1108 */ sw     $gp, 0x18($sp)
/* 110C */ sw     $a0, 0x20($sp)
/* 1110 */ sw     $a2, 0x28($sp)
/* 1114 */ lb     $t6, 0x272($s0)
/* 1118 */ lw     $a0, 0x20($sp)
/* 111C */ beqz   $t6, .L1140
/* 1120 */ nop
/* 1124 */ lw     $t9, GOT_objSetAnim($gp)
/* 1128 */ addiu  $a1, $zero, 0x90
/* 112C */ addiu  $a2, $zero, 0x0
/* 1130 */ jalr   $t9
/* 1134 */ or     $a3, $zero, $zero
/* 1138 */ lw     $gp, 0x18($sp)
/* 113C */ sb     $zero, 0x33A($s0)
.L1140:
/* 1140 */ lw     $at, GOT_ro($gp)
/* 1144 */ addiu  $t7, $zero, 0x1
/* 1148 */ sb     $t7, 0x341($s0)
/* 114C */ lwc1   $f4, %lo(ro_8)($at)
/* 1150 */ lui    $at, 0x3F80
/* 1154 */ mtc1   $at, $f6
/* 1158 */ lw     $t8, GOT_gDLL_objfsa($gp)
/* 115C */ swc1   $f4, 0x298($s0)
/* 1160 */ swc1   $f6, 0x278($s0)
/* 1164 */ lw     $t8, 0x0($t8)
/* 1168 */ lw     $a2, 0x28($sp)
/* 116C */ lw     $a0, 0x20($sp)
/* 1170 */ lw     $t9, 0x0($t8)
/* 1174 */ or     $a1, $s0, $zero
/* 1178 */ addiu  $a3, $zero, 0x1
/* 117C */ lw     $t9, 0x20($t9)  # gDLL_objfsa[7]
/* 1180 */ jalr   $t9
/* 1184 */ nop
/* 1188 */ lw     $gp, 0x18($sp)
/* 118C */ or     $v0, $zero, $zero
/* 1190 */ lw     $ra, 0x1C($sp)
/* 1194 */ lw     $s0, 0x14($sp)
/* 1198 */ addiu  $sp, $sp, 0x20
/* 119C */ jr     $ra
/* 11A0 */ nop

# move state 4: animation 0x91 with speed -1
glabel SabreBaddie_moveStateJumpBack
/* 11A4 */ lui    $gp, 0x0
/* 11A8 */ ori    $gp, $gp, 0x0
/* 11AC */ nop
/* 11B0 */ addiu  $sp, $sp, -0x20
/* 11B4 */ sw     $s0, 0x14($sp)
/* 11B8 */ or     $s0, $a1, $zero
/* 11BC */ sw     $ra, 0x1C($sp)
/* 11C0 */ sw     $gp, 0x18($sp)
/* 11C4 */ sw     $a0, 0x20($sp)
/* 11C8 */ sw     $a2, 0x28($sp)
/* 11CC */ lb     $t6, 0x272($s0)
/* 11D0 */ lw     $a0, 0x20($sp)
/* 11D4 */ beqz   $t6, .L11F8
/* 11D8 */ nop
/* 11DC */ lw     $t9, GOT_objSetAnim($gp)
/* 11E0 */ addiu  $a1, $zero, 0x91
/* 11E4 */ addiu  $a2, $zero, 0x0
/* 11E8 */ jalr   $t9
/* 11EC */ or     $a3, $zero, $zero
/* 11F0 */ lw     $gp, 0x18($sp)
/* 11F4 */ sb     $zero, 0x33A($s0)
.L11F8:
/* 11F8 */ lw     $at, GOT_ro($gp)
/* 11FC */ addiu  $t7, $zero, 0x1
/* 1200 */ sb     $t7, 0x341($s0)
/* 1204 */ lwc1   $f4, %lo(ro_C)($at)
/* 1208 */ lui    $at, 0xBF80
/* 120C */ mtc1   $at, $f6
/* 1210 */ mtc1   $zero, $f8
/* 1214 */ lw     $t8, GOT_gDLL_objfsa($gp)
/* 1218 */ swc1   $f4, 0x298($s0)
/* 121C */ swc1   $f6, 0x278($s0)
/* 1220 */ swc1   $f8, 0x27C($s0)
/* 1224 */ lw     $t8, 0x0($t8)
/* 1228 */ lw     $a2, 0x28($sp)
/* 122C */ lw     $a0, 0x20($sp)
/* 1230 */ lw     $t9, 0x0($t8)
/* 1234 */ or     $a1, $s0, $zero
/* 1238 */ addiu  $a3, $zero, 0x1
/* 123C */ lw     $t9, 0x20($t9)  # gDLL_objfsa[7]
/* 1240 */ jalr   $t9
/* 1244 */ nop
/* 1248 */ lw     $gp, 0x18($sp)
/* 124C */ or     $v0, $zero, $zero
/* 1250 */ lw     $ra, 0x1C($sp)
/* 1254 */ lw     $s0, 0x14($sp)
/* 1258 */ addiu  $sp, $sp, 0x20
/* 125C */ jr     $ra
/* 1260 */ nop

# move state 5: sideways, chosen when the side at angle -90 is free
glabel SabreBaddie_moveStateStepRight
/* 1264 */ lui    $gp, 0x0
/* 1268 */ ori    $gp, $gp, 0x0
/* 126C */ nop
/* 1270 */ addiu  $sp, $sp, -0x20
/* 1274 */ sw     $s0, 0x14($sp)
/* 1278 */ or     $s0, $a1, $zero
/* 127C */ sw     $ra, 0x1C($sp)
/* 1280 */ sw     $gp, 0x18($sp)
/* 1284 */ sw     $a0, 0x20($sp)
/* 1288 */ sw     $a2, 0x28($sp)
/* 128C */ lb     $t6, 0x272($s0)
/* 1290 */ lw     $a0, 0x20($sp)
/* 1294 */ beqz   $t6, .L12B8
/* 1298 */ nop
/* 129C */ lw     $t9, GOT_objSetAnim($gp)
/* 12A0 */ addiu  $a1, $zero, 0x92
/* 12A4 */ addiu  $a2, $zero, 0x0
/* 12A8 */ jalr   $t9
/* 12AC */ or     $a3, $zero, $zero
/* 12B0 */ lw     $gp, 0x18($sp)
/* 12B4 */ sb     $zero, 0x33A($s0)
.L12B8:
/* 12B8 */ lw     $at, GOT_ro($gp)
/* 12BC */ addiu  $t7, $zero, 0x1
/* 12C0 */ sb     $t7, 0x341($s0)
/* 12C4 */ mtc1   $zero, $f6
/* 12C8 */ mtc1   $zero, $f8
/* 12CC */ lwc1   $f4, %lo(ro_10)($at)
/* 12D0 */ lw     $t8, GOT_gDLL_objfsa($gp)
/* 12D4 */ swc1   $f6, 0x278($s0)
/* 12D8 */ swc1   $f4, 0x298($s0)
/* 12DC */ swc1   $f8, 0x27C($s0)
/* 12E0 */ lw     $t8, 0x0($t8)
/* 12E4 */ lw     $a2, 0x28($sp)
/* 12E8 */ lw     $a0, 0x20($sp)
/* 12EC */ lw     $t9, 0x0($t8)
/* 12F0 */ or     $a1, $s0, $zero
/* 12F4 */ addiu  $a3, $zero, 0x4
/* 12F8 */ lw     $t9, 0x30($t9)  # gDLL_objfsa[11]
/* 12FC */ jalr   $t9
/* 1300 */ nop
/* 1304 */ lw     $gp, 0x18($sp)
/* 1308 */ lw     $a0, 0x20($sp)
/* 130C */ or     $a1, $s0, $zero
/* 1310 */ lw     $t0, GOT_gDLL_objfsa($gp)
/* 1314 */ lw     $a2, 0x28($sp)
/* 1318 */ addiu  $a3, $zero, 0x3
/* 131C */ lw     $t0, 0x0($t0)
/* 1320 */ lw     $t1, 0x0($t0)
/* 1324 */ lw     $t9, 0x20($t1)  # gDLL_objfsa[7]
/* 1328 */ jalr   $t9
/* 132C */ nop
/* 1330 */ lw     $gp, 0x18($sp)
/* 1334 */ or     $v0, $zero, $zero
/* 1338 */ lw     $ra, 0x1C($sp)
/* 133C */ lw     $s0, 0x14($sp)
/* 1340 */ addiu  $sp, $sp, 0x20
/* 1344 */ jr     $ra
/* 1348 */ nop

# move state 6: sideways, chosen when the side at angle +90 is free
glabel SabreBaddie_moveStateStepLeft
/* 134C */ lui    $gp, 0x0
/* 1350 */ ori    $gp, $gp, 0x0
/* 1354 */ nop
/* 1358 */ addiu  $sp, $sp, -0x20
/* 135C */ sw     $s0, 0x14($sp)
/* 1360 */ or     $s0, $a1, $zero
/* 1364 */ sw     $ra, 0x1C($sp)
/* 1368 */ sw     $gp, 0x18($sp)
/* 136C */ sw     $a0, 0x20($sp)
/* 1370 */ sw     $a2, 0x28($sp)
/* 1374 */ lb     $t6, 0x272($s0)
/* 1378 */ lw     $a0, 0x20($sp)
/* 137C */ beqz   $t6, .L13A0
/* 1380 */ nop
/* 1384 */ lw     $t9, GOT_objSetAnim($gp)
/* 1388 */ addiu  $a1, $zero, 0x93
/* 138C */ addiu  $a2, $zero, 0x0
/* 1390 */ jalr   $t9
/* 1394 */ or     $a3, $zero, $zero
/* 1398 */ lw     $gp, 0x18($sp)
/* 139C */ sb     $zero, 0x33A($s0)
.L13A0:
/* 13A0 */ lw     $at, GOT_ro($gp)
/* 13A4 */ addiu  $t7, $zero, 0x1
/* 13A8 */ sb     $t7, 0x341($s0)
/* 13AC */ mtc1   $zero, $f6
/* 13B0 */ mtc1   $zero, $f8
/* 13B4 */ lwc1   $f4, %lo(ro_14)($at)
/* 13B8 */ lw     $t8, GOT_gDLL_objfsa($gp)
/* 13BC */ swc1   $f6, 0x278($s0)
/* 13C0 */ swc1   $f4, 0x298($s0)
/* 13C4 */ swc1   $f8, 0x27C($s0)
/* 13C8 */ lw     $t8, 0x0($t8)
/* 13CC */ lw     $a2, 0x28($sp)
/* 13D0 */ lw     $a0, 0x20($sp)
/* 13D4 */ lw     $t9, 0x0($t8)
/* 13D8 */ or     $a1, $s0, $zero
/* 13DC */ addiu  $a3, $zero, 0x4
/* 13E0 */ lw     $t9, 0x30($t9)  # gDLL_objfsa[11]
/* 13E4 */ jalr   $t9
/* 13E8 */ nop
/* 13EC */ lw     $gp, 0x18($sp)
/* 13F0 */ lw     $a0, 0x20($sp)
/* 13F4 */ or     $a1, $s0, $zero
/* 13F8 */ lw     $t0, GOT_gDLL_objfsa($gp)
/* 13FC */ lw     $a2, 0x28($sp)
/* 1400 */ addiu  $a3, $zero, 0x3
/* 1404 */ lw     $t0, 0x0($t0)
/* 1408 */ lw     $t1, 0x0($t0)
/* 140C */ lw     $t9, 0x20($t1)  # gDLL_objfsa[7]
/* 1410 */ jalr   $t9
/* 1414 */ nop
/* 1418 */ lw     $gp, 0x18($sp)
/* 141C */ or     $v0, $zero, $zero
/* 1420 */ lw     $ra, 0x1C($sp)
/* 1424 */ lw     $s0, 0x14($sp)
/* 1428 */ addiu  $sp, $sp, 0x20
/* 142C */ jr     $ra
/* 1430 */ nop

# move state 7: turns to the enemy who is on the side of angle +
glabel SabreBaddie_moveStateTurnLeft
/* 1434 */ lui    $gp, 0x0
/* 1438 */ ori    $gp, $gp, 0x0
/* 143C */ nop
/* 1440 */ addiu  $sp, $sp, -0x20
/* 1444 */ sw     $s0, 0x14($sp)
/* 1448 */ or     $s0, $a1, $zero
/* 144C */ sw     $ra, 0x1C($sp)
/* 1450 */ sw     $gp, 0x18($sp)
/* 1454 */ sw     $a0, 0x20($sp)
/* 1458 */ sw     $a2, 0x28($sp)
/* 145C */ lb     $t6, 0x272($s0)
/* 1460 */ lw     $a0, 0x20($sp)
/* 1464 */ beqz   $t6, .L1488
/* 1468 */ nop
/* 146C */ lw     $t9, GOT_objSetAnim($gp)
/* 1470 */ addiu  $a1, $zero, 0x8F
/* 1474 */ addiu  $a2, $zero, 0x0
/* 1478 */ jalr   $t9
/* 147C */ or     $a3, $zero, $zero
/* 1480 */ lw     $gp, 0x18($sp)
/* 1484 */ sb     $zero, 0x33A($s0)
.L1488:
/* 1488 */ lw     $at, GOT_ro($gp)
/* 148C */ addiu  $t7, $zero, 0x1
/* 1490 */ sb     $t7, 0x341($s0)
/* 1494 */ mtc1   $zero, $f6
/* 1498 */ mtc1   $zero, $f8
/* 149C */ lwc1   $f4, %lo(ro_18)($at)
/* 14A0 */ lw     $t8, GOT_gDLL_objfsa($gp)
/* 14A4 */ swc1   $f6, 0x278($s0)
/* 14A8 */ swc1   $f4, 0x298($s0)
/* 14AC */ swc1   $f8, 0x27C($s0)
/* 14B0 */ lw     $t8, 0x0($t8)
/* 14B4 */ lw     $a2, 0x28($sp)
/* 14B8 */ lw     $a0, 0x20($sp)
/* 14BC */ lw     $t9, 0x0($t8)
/* 14C0 */ or     $a1, $s0, $zero
/* 14C4 */ addiu  $a3, $zero, 0x8
/* 14C8 */ lw     $t9, 0x30($t9)  # gDLL_objfsa[11]
/* 14CC */ jalr   $t9
/* 14D0 */ nop
/* 14D4 */ lw     $gp, 0x18($sp)
/* 14D8 */ lw     $a0, 0x20($sp)
/* 14DC */ or     $a1, $s0, $zero
/* 14E0 */ lw     $t0, GOT_gDLL_objfsa($gp)
/* 14E4 */ lw     $a2, 0x28($sp)
/* 14E8 */ addiu  $a3, $zero, 0x2
/* 14EC */ lw     $t0, 0x0($t0)
/* 14F0 */ lw     $t1, 0x0($t0)
/* 14F4 */ lw     $t9, 0x20($t1)  # gDLL_objfsa[7]
/* 14F8 */ jalr   $t9
/* 14FC */ nop
/* 1500 */ lw     $gp, 0x18($sp)
/* 1504 */ or     $v0, $zero, $zero
/* 1508 */ lw     $ra, 0x1C($sp)
/* 150C */ lw     $s0, 0x14($sp)
/* 1510 */ addiu  $sp, $sp, 0x20
/* 1514 */ jr     $ra
/* 1518 */ nop

# move state 8: turns to the enemy who is on the side of angle -
glabel SabreBaddie_moveStateTurnRight
/* 151C */ lui    $gp, 0x0
/* 1520 */ ori    $gp, $gp, 0x0
/* 1524 */ nop
/* 1528 */ addiu  $sp, $sp, -0x20
/* 152C */ sw     $s0, 0x14($sp)
/* 1530 */ or     $s0, $a1, $zero
/* 1534 */ sw     $ra, 0x1C($sp)
/* 1538 */ sw     $gp, 0x18($sp)
/* 153C */ sw     $a0, 0x20($sp)
/* 1540 */ sw     $a2, 0x28($sp)
/* 1544 */ lb     $t6, 0x272($s0)
/* 1548 */ lw     $a0, 0x20($sp)
/* 154C */ beqz   $t6, .L1570
/* 1550 */ nop
/* 1554 */ lw     $t9, GOT_objSetAnim($gp)
/* 1558 */ addiu  $a1, $zero, 0x8E
/* 155C */ addiu  $a2, $zero, 0x0
/* 1560 */ jalr   $t9
/* 1564 */ or     $a3, $zero, $zero
/* 1568 */ lw     $gp, 0x18($sp)
/* 156C */ sb     $zero, 0x33A($s0)
.L1570:
/* 1570 */ lw     $at, GOT_ro($gp)
/* 1574 */ addiu  $t7, $zero, 0x1
/* 1578 */ sb     $t7, 0x341($s0)
/* 157C */ mtc1   $zero, $f6
/* 1580 */ mtc1   $zero, $f8
/* 1584 */ lwc1   $f4, %lo(ro_1C)($at)
/* 1588 */ lw     $t8, GOT_gDLL_objfsa($gp)
/* 158C */ swc1   $f6, 0x278($s0)
/* 1590 */ swc1   $f4, 0x298($s0)
/* 1594 */ swc1   $f8, 0x27C($s0)
/* 1598 */ lw     $t8, 0x0($t8)
/* 159C */ lw     $a2, 0x28($sp)
/* 15A0 */ lw     $a0, 0x20($sp)
/* 15A4 */ lw     $t9, 0x0($t8)
/* 15A8 */ or     $a1, $s0, $zero
/* 15AC */ addiu  $a3, $zero, 0x8
/* 15B0 */ lw     $t9, 0x30($t9)  # gDLL_objfsa[11]
/* 15B4 */ jalr   $t9
/* 15B8 */ nop
/* 15BC */ lw     $gp, 0x18($sp)
/* 15C0 */ lw     $a0, 0x20($sp)
/* 15C4 */ or     $a1, $s0, $zero
/* 15C8 */ lw     $t0, GOT_gDLL_objfsa($gp)
/* 15CC */ lw     $a2, 0x28($sp)
/* 15D0 */ addiu  $a3, $zero, 0x2
/* 15D4 */ lw     $t0, 0x0($t0)
/* 15D8 */ lw     $t1, 0x0($t0)
/* 15DC */ lw     $t9, 0x20($t1)  # gDLL_objfsa[7]
/* 15E0 */ jalr   $t9
/* 15E4 */ nop
/* 15E8 */ lw     $gp, 0x18($sp)
/* 15EC */ or     $v0, $zero, $zero
/* 15F0 */ lw     $ra, 0x1C($sp)
/* 15F4 */ lw     $s0, 0x14($sp)
/* 15F8 */ addiu  $sp, $sp, 0x20
/* 15FC */ jr     $ra
/* 1600 */ nop

# move state 9: attack kind 11, animation 0x9E, two sounds at times from a table
glabel SabreBaddie_moveStateAttackA
/* 1604 */ lui    $gp, 0x0
/* 1608 */ ori    $gp, $gp, 0x0
/* 160C */ nop
/* 1610 */ addiu  $sp, $sp, -0x40
/* 1614 */ sw     $s1, 0x2C($sp)
/* 1618 */ sw     $s0, 0x28($sp)
/* 161C */ or     $s0, $a1, $zero
/* 1620 */ or     $s1, $a0, $zero
/* 1624 */ sw     $ra, 0x34($sp)
/* 1628 */ sw     $gp, 0x30($sp)
/* 162C */ sw     $a2, 0x48($sp)
/* 1630 */ lw     $t7, 0x54($s1)
/* 1634 */ addiu  $t6, $zero, 0xB
/* 1638 */ addiu  $t8, $zero, 0x1
/* 163C */ sb     $t6, 0x5F($t7)
/* 1640 */ lw     $t9, 0x54($s1)
/* 1644 */ or     $a0, $s1, $zero
/* 1648 */ sb     $t8, 0x60($t9)
/* 164C */ lw     $t9, GOT_hitAddExtraObject($gp)
/* 1650 */ jalr   $t9
/* 1654 */ nop
/* 1658 */ lb     $a0, 0x272($s0)
/* 165C */ lw     $gp, 0x30($sp)
/* 1660 */ addiu  $a1, $zero, 0x9E
/* 1664 */ beqz   $a0, .L168C
/* 1668 */ nop
/* 166C */ lw     $t9, GOT_objSetAnim($gp)
/* 1670 */ or     $a0, $s1, $zero
/* 1674 */ addiu  $a2, $zero, 0x0
/* 1678 */ jalr   $t9
/* 167C */ or     $a3, $zero, $zero
/* 1680 */ lw     $gp, 0x30($sp)
/* 1684 */ sb     $zero, 0x33A($s0)
/* 1688 */ lb     $a0, 0x272($s0)
.L168C:
/* 168C */ lw     $t0, GOT_data($gp)
/* 1690 */ lh     $v0, 0xA0($s1)
/* 1694 */ or     $v1, $zero, $zero
/* 1698 */ addiu  $t0, $t0, %lo(data_0)
/* 169C */ lh     $t2, 0x0($t0)
/* 16A0 */ addiu  $t1, $zero, 0x3C
/* 16A4 */ beq    $v0, $t2, .L16DC
/* 16A8 */ nop
/* 16AC */ addiu  $v1, $v1, 0x1
.L16B0:
/* 16B0 */ andi   $t3, $v1, 0xFF
/* 16B4 */ multu  $t3, $t1
/* 16B8 */ or     $v1, $t3, $zero
/* 16BC */ slti   $at, $t3, 0x6
/* 16C0 */ mflo   $t4
/* 16C4 */ addu   $t5, $t0, $t4
/* 16C8 */ lh     $t6, 0x0($t5)
/* 16CC */ beq    $v0, $t6, .L16DC
/* 16D0 */ nop
/* 16D4 */ bnel   $at, $zero, .L16B0
/* 16D8 */ addiu  $v1, $v1, 0x1
.L16DC:
/* 16DC */ bnez   $a0, .L1810
/* 16E0 */ addiu  $t1, $zero, 0x3C
/* 16E4 */ lbu    $a0, 0x34A($s0)
/* 16E8 */ andi   $t7, $a0, 0x1
/* 16EC */ bnel   $t7, $zero, .L1778
/* 16F0 */ andi   $t5, $a0, 0x2
/* 16F4 */ multu  $v1, $t1
/* 16F8 */ lwc1   $f6, 0x98($s1)
/* 16FC */ mflo   $t8
/* 1700 */ addu   $v0, $t0, $t8
/* 1704 */ lwc1   $f4, 0x24($v0)
/* 1708 */ c.lt.s $f4, $f6
/* 170C */ nop
/* 1710 */ bc1fl  .L1778
/* 1714 */ andi   $t5, $a0, 0x2
/* 1718 */ lw     $t9, GOT_gDLL_amsfx($gp)
/* 171C */ sw     $zero, 0x10($sp)
/* 1720 */ sw     $zero, 0x14($sp)
/* 1724 */ lw     $t9, 0x0($t9)
/* 1728 */ sw     $zero, 0x18($sp)
/* 172C */ sb     $v1, 0x3F($sp)
/* 1730 */ lw     $t2, 0x0($t9)
/* 1734 */ or     $a0, $s1, $zero
/* 1738 */ lhu    $a1, 0x2C($v0)
/* 173C */ lw     $t9, 0xC($t2)  # gDLL_amsfx[2]
/* 1740 */ addiu  $a2, $zero, 0x7F
/* 1744 */ or     $a3, $zero, $zero
/* 1748 */ jalr   $t9
/* 174C */ nop
/* 1750 */ lw     $gp, 0x30($sp)
/* 1754 */ lbu    $t3, 0x34A($s0)
/* 1758 */ lbu    $v1, 0x3F($sp)
/* 175C */ lw     $t0, GOT_data($gp)
/* 1760 */ ori    $t4, $t3, 0x1
/* 1764 */ addiu  $t1, $zero, 0x3C
/* 1768 */ sb     $t4, 0x34A($s0)
/* 176C */ andi   $a0, $t4, 0xFF
/* 1770 */ addiu  $t0, $t0, %lo(data_0)
/* 1774 */ andi   $t5, $a0, 0x2
.L1778:
/* 1778 */ bnel   $t5, $zero, .L1814
/* 177C */ mtc1   $zero, $f16
/* 1780 */ multu  $v1, $t1
/* 1784 */ lwc1   $f10, 0x98($s1)
/* 1788 */ mflo   $t6
/* 178C */ addu   $t7, $t0, $t6
/* 1790 */ lwc1   $f8, 0x28($t7)
/* 1794 */ c.lt.s $f8, $f10
/* 1798 */ nop
/* 179C */ bc1fl  .L1814
/* 17A0 */ mtc1   $zero, $f16
/* 17A4 */ lw     $t9, GOT_mathRnd($gp)
/* 17A8 */ or     $a0, $zero, $zero
/* 17AC */ addiu  $a1, $zero, 0x2
/* 17B0 */ jalr   $t9
/* 17B4 */ nop
/* 17B8 */ lw     $gp, 0x30($sp)
/* 17BC */ sll    $t8, $v0, 1
/* 17C0 */ or     $a0, $s1, $zero
/* 17C4 */ lw     $t2, GOT_data($gp)
/* 17C8 */ lw     $t3, GOT_gDLL_amsfx($gp)
/* 17CC */ addiu  $a2, $zero, 0x7F
/* 17D0 */ addiu  $t2, $t2, %lo(data_20C)
/* 17D4 */ addu   $t9, $t8, $t2
/* 17D8 */ lhu    $a1, 0x0($t9)
/* 17DC */ lw     $t3, 0x0($t3)
/* 17E0 */ sw     $zero, 0x18($sp)
/* 17E4 */ sw     $zero, 0x14($sp)
/* 17E8 */ sw     $zero, 0x10($sp)
/* 17EC */ lw     $t4, 0x0($t3)
/* 17F0 */ or     $a3, $zero, $zero
/* 17F4 */ lw     $t9, 0xC($t4)  # gDLL_amsfx[2]
/* 17F8 */ jalr   $t9
/* 17FC */ nop
/* 1800 */ lbu    $t5, 0x34A($s0)
/* 1804 */ lw     $gp, 0x30($sp)
/* 1808 */ ori    $t6, $t5, 0x2
/* 180C */ sb     $t6, 0x34A($s0)
.L1810:
/* 1810 */ mtc1   $zero, $f16
.L1814:
/* 1814 */ mtc1   $zero, $f18
/* 1818 */ lw     $at, GOT_ro($gp)
/* 181C */ addiu  $t7, $zero, 0x1
/* 1820 */ sb     $t7, 0x341($s0)
/* 1824 */ swc1   $f16, 0x278($s0)
/* 1828 */ swc1   $f18, 0x27C($s0)
/* 182C */ lwc1   $f4, %lo(ro_20)($at)
/* 1830 */ lw     $t8, GOT_gDLL_objfsa($gp)
/* 1834 */ or     $a0, $s1, $zero
/* 1838 */ swc1   $f4, 0x298($s0)
/* 183C */ lw     $t8, 0x0($t8)
/* 1840 */ lw     $a2, 0x48($sp)
/* 1844 */ or     $a1, $s0, $zero
/* 1848 */ lw     $t2, 0x0($t8)
/* 184C */ addiu  $a3, $zero, 0x1
/* 1850 */ lw     $t9, 0x20($t2)  # gDLL_objfsa[7]
/* 1854 */ jalr   $t9
/* 1858 */ nop
/* 185C */ lw     $gp, 0x30($sp)
/* 1860 */ or     $v0, $zero, $zero
/* 1864 */ lw     $ra, 0x34($sp)
/* 1868 */ lw     $s0, 0x28($sp)
/* 186C */ lw     $s1, 0x2C($sp)
/* 1870 */ jr     $ra
/* 1874 */ addiu  $sp, $sp, 0x40

# move state 10: attack kind 11, animation 0x9A, two sounds at times from a table
glabel SabreBaddie_moveStateAttackB
/* 1878 */ lui    $gp, 0x0
/* 187C */ ori    $gp, $gp, 0x0
/* 1880 */ nop
/* 1884 */ addiu  $sp, $sp, -0x40
/* 1888 */ sw     $s1, 0x2C($sp)
/* 188C */ sw     $s0, 0x28($sp)
/* 1890 */ or     $s0, $a1, $zero
/* 1894 */ or     $s1, $a0, $zero
/* 1898 */ sw     $ra, 0x34($sp)
/* 189C */ sw     $gp, 0x30($sp)
/* 18A0 */ sw     $a2, 0x48($sp)
/* 18A4 */ lw     $t7, 0x54($s1)
/* 18A8 */ addiu  $t6, $zero, 0xB
/* 18AC */ addiu  $t8, $zero, 0x1
/* 18B0 */ sb     $t6, 0x5F($t7)
/* 18B4 */ lw     $t9, 0x54($s1)
/* 18B8 */ or     $a0, $s1, $zero
/* 18BC */ sb     $t8, 0x60($t9)
/* 18C0 */ lw     $t9, GOT_hitAddExtraObject($gp)
/* 18C4 */ jalr   $t9
/* 18C8 */ nop
/* 18CC */ lb     $a0, 0x272($s0)
/* 18D0 */ lw     $gp, 0x30($sp)
/* 18D4 */ addiu  $a1, $zero, 0x9A
/* 18D8 */ beqz   $a0, .L1900
/* 18DC */ nop
/* 18E0 */ lw     $t9, GOT_objSetAnim($gp)
/* 18E4 */ or     $a0, $s1, $zero
/* 18E8 */ addiu  $a2, $zero, 0x0
/* 18EC */ jalr   $t9
/* 18F0 */ or     $a3, $zero, $zero
/* 18F4 */ lw     $gp, 0x30($sp)
/* 18F8 */ sb     $zero, 0x33A($s0)
/* 18FC */ lb     $a0, 0x272($s0)
.L1900:
/* 1900 */ lw     $t0, GOT_data($gp)
/* 1904 */ lh     $v0, 0xA0($s1)
/* 1908 */ or     $v1, $zero, $zero
/* 190C */ addiu  $t0, $t0, %lo(data_0)
/* 1910 */ lh     $t2, 0x0($t0)
/* 1914 */ addiu  $t1, $zero, 0x3C
/* 1918 */ beq    $v0, $t2, .L1950
/* 191C */ nop
/* 1920 */ addiu  $v1, $v1, 0x1
.L1924:
/* 1924 */ andi   $t3, $v1, 0xFF
/* 1928 */ multu  $t3, $t1
/* 192C */ or     $v1, $t3, $zero
/* 1930 */ slti   $at, $t3, 0x6
/* 1934 */ mflo   $t4
/* 1938 */ addu   $t5, $t0, $t4
/* 193C */ lh     $t6, 0x0($t5)
/* 1940 */ beq    $v0, $t6, .L1950
/* 1944 */ nop
/* 1948 */ bnel   $at, $zero, .L1924
/* 194C */ addiu  $v1, $v1, 0x1
.L1950:
/* 1950 */ bnez   $a0, .L1A84
/* 1954 */ addiu  $t1, $zero, 0x3C
/* 1958 */ lbu    $a0, 0x34A($s0)
/* 195C */ andi   $t7, $a0, 0x1
/* 1960 */ bnel   $t7, $zero, .L19EC
/* 1964 */ andi   $t5, $a0, 0x2
/* 1968 */ multu  $v1, $t1
/* 196C */ lwc1   $f6, 0x98($s1)
/* 1970 */ mflo   $t8
/* 1974 */ addu   $v0, $t0, $t8
/* 1978 */ lwc1   $f4, 0x24($v0)
/* 197C */ c.lt.s $f4, $f6
/* 1980 */ nop
/* 1984 */ bc1fl  .L19EC
/* 1988 */ andi   $t5, $a0, 0x2
/* 198C */ lw     $t9, GOT_gDLL_amsfx($gp)
/* 1990 */ sw     $zero, 0x10($sp)
/* 1994 */ sw     $zero, 0x14($sp)
/* 1998 */ lw     $t9, 0x0($t9)
/* 199C */ sw     $zero, 0x18($sp)
/* 19A0 */ sb     $v1, 0x3F($sp)
/* 19A4 */ lw     $t2, 0x0($t9)
/* 19A8 */ or     $a0, $s1, $zero
/* 19AC */ lhu    $a1, 0x2C($v0)
/* 19B0 */ lw     $t9, 0xC($t2)  # gDLL_amsfx[2]
/* 19B4 */ addiu  $a2, $zero, 0x7F
/* 19B8 */ or     $a3, $zero, $zero
/* 19BC */ jalr   $t9
/* 19C0 */ nop
/* 19C4 */ lw     $gp, 0x30($sp)
/* 19C8 */ lbu    $t3, 0x34A($s0)
/* 19CC */ lbu    $v1, 0x3F($sp)
/* 19D0 */ lw     $t0, GOT_data($gp)
/* 19D4 */ ori    $t4, $t3, 0x1
/* 19D8 */ addiu  $t1, $zero, 0x3C
/* 19DC */ sb     $t4, 0x34A($s0)
/* 19E0 */ andi   $a0, $t4, 0xFF
/* 19E4 */ addiu  $t0, $t0, %lo(data_0)
/* 19E8 */ andi   $t5, $a0, 0x2
.L19EC:
/* 19EC */ bnel   $t5, $zero, .L1A88
/* 19F0 */ mtc1   $zero, $f16
/* 19F4 */ multu  $v1, $t1
/* 19F8 */ lwc1   $f10, 0x98($s1)
/* 19FC */ mflo   $t6
/* 1A00 */ addu   $t7, $t0, $t6
/* 1A04 */ lwc1   $f8, 0x28($t7)
/* 1A08 */ c.lt.s $f8, $f10
/* 1A0C */ nop
/* 1A10 */ bc1fl  .L1A88
/* 1A14 */ mtc1   $zero, $f16
/* 1A18 */ lw     $t9, GOT_mathRnd($gp)
/* 1A1C */ or     $a0, $zero, $zero
/* 1A20 */ addiu  $a1, $zero, 0x2
/* 1A24 */ jalr   $t9
/* 1A28 */ nop
/* 1A2C */ lw     $gp, 0x30($sp)
/* 1A30 */ sll    $t8, $v0, 1
/* 1A34 */ or     $a0, $s1, $zero
/* 1A38 */ lw     $t2, GOT_data($gp)
/* 1A3C */ lw     $t3, GOT_gDLL_amsfx($gp)
/* 1A40 */ addiu  $a2, $zero, 0x7F
/* 1A44 */ addiu  $t2, $t2, %lo(data_20C)
/* 1A48 */ addu   $t9, $t8, $t2
/* 1A4C */ lhu    $a1, 0x0($t9)
/* 1A50 */ lw     $t3, 0x0($t3)
/* 1A54 */ sw     $zero, 0x18($sp)
/* 1A58 */ sw     $zero, 0x14($sp)
/* 1A5C */ sw     $zero, 0x10($sp)
/* 1A60 */ lw     $t4, 0x0($t3)
/* 1A64 */ or     $a3, $zero, $zero
/* 1A68 */ lw     $t9, 0xC($t4)  # gDLL_amsfx[2]
/* 1A6C */ jalr   $t9
/* 1A70 */ nop
/* 1A74 */ lbu    $t5, 0x34A($s0)
/* 1A78 */ lw     $gp, 0x30($sp)
/* 1A7C */ ori    $t6, $t5, 0x2
/* 1A80 */ sb     $t6, 0x34A($s0)
.L1A84:
/* 1A84 */ mtc1   $zero, $f16
.L1A88:
/* 1A88 */ mtc1   $zero, $f18
/* 1A8C */ lw     $at, GOT_ro($gp)
/* 1A90 */ addiu  $t7, $zero, 0x1
/* 1A94 */ sb     $t7, 0x341($s0)
/* 1A98 */ swc1   $f16, 0x278($s0)
/* 1A9C */ swc1   $f18, 0x27C($s0)
/* 1AA0 */ lwc1   $f4, %lo(ro_24)($at)
/* 1AA4 */ lw     $t8, GOT_gDLL_objfsa($gp)
/* 1AA8 */ or     $a0, $s1, $zero
/* 1AAC */ swc1   $f4, 0x298($s0)
/* 1AB0 */ lw     $t8, 0x0($t8)
/* 1AB4 */ lw     $a2, 0x48($sp)
/* 1AB8 */ or     $a1, $s0, $zero
/* 1ABC */ lw     $t2, 0x0($t8)
/* 1AC0 */ addiu  $a3, $zero, 0x1
/* 1AC4 */ lw     $t9, 0x20($t2)  # gDLL_objfsa[7]
/* 1AC8 */ jalr   $t9
/* 1ACC */ nop
/* 1AD0 */ lw     $gp, 0x30($sp)
/* 1AD4 */ or     $v0, $zero, $zero
/* 1AD8 */ lw     $ra, 0x34($sp)
/* 1ADC */ lw     $s0, 0x28($sp)
/* 1AE0 */ lw     $s1, 0x2C($sp)
/* 1AE4 */ jr     $ra
/* 1AE8 */ addiu  $sp, $sp, 0x40

# move state 11: attack kind 11, animation 0x9B, two sounds at times from a table
glabel SabreBaddie_moveStateAttackC
/* 1AEC */ lui    $gp, 0x0
/* 1AF0 */ ori    $gp, $gp, 0x0
/* 1AF4 */ nop
/* 1AF8 */ addiu  $sp, $sp, -0x40
/* 1AFC */ sw     $s1, 0x2C($sp)
/* 1B00 */ sw     $s0, 0x28($sp)
/* 1B04 */ or     $s0, $a1, $zero
/* 1B08 */ or     $s1, $a0, $zero
/* 1B0C */ sw     $ra, 0x34($sp)
/* 1B10 */ sw     $gp, 0x30($sp)
/* 1B14 */ sw     $a2, 0x48($sp)
/* 1B18 */ lw     $t7, 0x54($s1)
/* 1B1C */ addiu  $t6, $zero, 0xB
/* 1B20 */ addiu  $t8, $zero, 0x1
/* 1B24 */ sb     $t6, 0x5F($t7)
/* 1B28 */ lw     $t9, 0x54($s1)
/* 1B2C */ or     $a0, $s1, $zero
/* 1B30 */ sb     $t8, 0x60($t9)
/* 1B34 */ lw     $t9, GOT_hitAddExtraObject($gp)
/* 1B38 */ jalr   $t9
/* 1B3C */ nop
/* 1B40 */ lb     $a0, 0x272($s0)
/* 1B44 */ lw     $gp, 0x30($sp)
/* 1B48 */ addiu  $a1, $zero, 0x9B
/* 1B4C */ beqz   $a0, .L1B74
/* 1B50 */ nop
/* 1B54 */ lw     $t9, GOT_objSetAnim($gp)
/* 1B58 */ or     $a0, $s1, $zero
/* 1B5C */ addiu  $a2, $zero, 0x0
/* 1B60 */ jalr   $t9
/* 1B64 */ or     $a3, $zero, $zero
/* 1B68 */ lw     $gp, 0x30($sp)
/* 1B6C */ sb     $zero, 0x33A($s0)
/* 1B70 */ lb     $a0, 0x272($s0)
.L1B74:
/* 1B74 */ lw     $t0, GOT_data($gp)
/* 1B78 */ lh     $v0, 0xA0($s1)
/* 1B7C */ or     $v1, $zero, $zero
/* 1B80 */ addiu  $t0, $t0, %lo(data_0)
/* 1B84 */ lh     $t2, 0x0($t0)
/* 1B88 */ addiu  $t1, $zero, 0x3C
/* 1B8C */ beq    $v0, $t2, .L1BC4
/* 1B90 */ nop
/* 1B94 */ addiu  $v1, $v1, 0x1
.L1B98:
/* 1B98 */ andi   $t3, $v1, 0xFF
/* 1B9C */ multu  $t3, $t1
/* 1BA0 */ or     $v1, $t3, $zero
/* 1BA4 */ slti   $at, $t3, 0x6
/* 1BA8 */ mflo   $t4
/* 1BAC */ addu   $t5, $t0, $t4
/* 1BB0 */ lh     $t6, 0x0($t5)
/* 1BB4 */ beq    $v0, $t6, .L1BC4
/* 1BB8 */ nop
/* 1BBC */ bnel   $at, $zero, .L1B98
/* 1BC0 */ addiu  $v1, $v1, 0x1
.L1BC4:
/* 1BC4 */ bnez   $a0, .L1CF8
/* 1BC8 */ addiu  $t1, $zero, 0x3C
/* 1BCC */ lbu    $a0, 0x34A($s0)
/* 1BD0 */ andi   $t7, $a0, 0x1
/* 1BD4 */ bnel   $t7, $zero, .L1C60
/* 1BD8 */ andi   $t5, $a0, 0x2
/* 1BDC */ multu  $v1, $t1
/* 1BE0 */ lwc1   $f6, 0x98($s1)
/* 1BE4 */ mflo   $t8
/* 1BE8 */ addu   $v0, $t0, $t8
/* 1BEC */ lwc1   $f4, 0x24($v0)
/* 1BF0 */ c.lt.s $f4, $f6
/* 1BF4 */ nop
/* 1BF8 */ bc1fl  .L1C60
/* 1BFC */ andi   $t5, $a0, 0x2
/* 1C00 */ lw     $t9, GOT_gDLL_amsfx($gp)
/* 1C04 */ sw     $zero, 0x10($sp)
/* 1C08 */ sw     $zero, 0x14($sp)
/* 1C0C */ lw     $t9, 0x0($t9)
/* 1C10 */ sw     $zero, 0x18($sp)
/* 1C14 */ sb     $v1, 0x3F($sp)
/* 1C18 */ lw     $t2, 0x0($t9)
/* 1C1C */ or     $a0, $s1, $zero
/* 1C20 */ lhu    $a1, 0x2C($v0)
/* 1C24 */ lw     $t9, 0xC($t2)  # gDLL_amsfx[2]
/* 1C28 */ addiu  $a2, $zero, 0x7F
/* 1C2C */ or     $a3, $zero, $zero
/* 1C30 */ jalr   $t9
/* 1C34 */ nop
/* 1C38 */ lw     $gp, 0x30($sp)
/* 1C3C */ lbu    $t3, 0x34A($s0)
/* 1C40 */ lbu    $v1, 0x3F($sp)
/* 1C44 */ lw     $t0, GOT_data($gp)
/* 1C48 */ ori    $t4, $t3, 0x1
/* 1C4C */ addiu  $t1, $zero, 0x3C
/* 1C50 */ sb     $t4, 0x34A($s0)
/* 1C54 */ andi   $a0, $t4, 0xFF
/* 1C58 */ addiu  $t0, $t0, %lo(data_0)
/* 1C5C */ andi   $t5, $a0, 0x2
.L1C60:
/* 1C60 */ bnel   $t5, $zero, .L1CFC
/* 1C64 */ mtc1   $zero, $f16
/* 1C68 */ multu  $v1, $t1
/* 1C6C */ lwc1   $f10, 0x98($s1)
/* 1C70 */ mflo   $t6
/* 1C74 */ addu   $t7, $t0, $t6
/* 1C78 */ lwc1   $f8, 0x28($t7)
/* 1C7C */ c.lt.s $f8, $f10
/* 1C80 */ nop
/* 1C84 */ bc1fl  .L1CFC
/* 1C88 */ mtc1   $zero, $f16
/* 1C8C */ lw     $t9, GOT_mathRnd($gp)
/* 1C90 */ or     $a0, $zero, $zero
/* 1C94 */ addiu  $a1, $zero, 0x2
/* 1C98 */ jalr   $t9
/* 1C9C */ nop
/* 1CA0 */ lw     $gp, 0x30($sp)
/* 1CA4 */ sll    $t8, $v0, 1
/* 1CA8 */ or     $a0, $s1, $zero
/* 1CAC */ lw     $t2, GOT_data($gp)
/* 1CB0 */ lw     $t3, GOT_gDLL_amsfx($gp)
/* 1CB4 */ addiu  $a2, $zero, 0x7F
/* 1CB8 */ addiu  $t2, $t2, %lo(data_20C)
/* 1CBC */ addu   $t9, $t8, $t2
/* 1CC0 */ lhu    $a1, 0x0($t9)
/* 1CC4 */ lw     $t3, 0x0($t3)
/* 1CC8 */ sw     $zero, 0x18($sp)
/* 1CCC */ sw     $zero, 0x14($sp)
/* 1CD0 */ sw     $zero, 0x10($sp)
/* 1CD4 */ lw     $t4, 0x0($t3)
/* 1CD8 */ or     $a3, $zero, $zero
/* 1CDC */ lw     $t9, 0xC($t4)  # gDLL_amsfx[2]
/* 1CE0 */ jalr   $t9
/* 1CE4 */ nop
/* 1CE8 */ lbu    $t5, 0x34A($s0)
/* 1CEC */ lw     $gp, 0x30($sp)
/* 1CF0 */ ori    $t6, $t5, 0x2
/* 1CF4 */ sb     $t6, 0x34A($s0)
.L1CF8:
/* 1CF8 */ mtc1   $zero, $f16
.L1CFC:
/* 1CFC */ mtc1   $zero, $f18
/* 1D00 */ lw     $at, GOT_ro($gp)
/* 1D04 */ addiu  $t7, $zero, 0x1
/* 1D08 */ sb     $t7, 0x341($s0)
/* 1D0C */ swc1   $f16, 0x278($s0)
/* 1D10 */ swc1   $f18, 0x27C($s0)
/* 1D14 */ lwc1   $f4, %lo(ro_28)($at)
/* 1D18 */ lw     $t8, GOT_gDLL_objfsa($gp)
/* 1D1C */ or     $a0, $s1, $zero
/* 1D20 */ swc1   $f4, 0x298($s0)
/* 1D24 */ lw     $t8, 0x0($t8)
/* 1D28 */ lw     $a2, 0x48($sp)
/* 1D2C */ or     $a1, $s0, $zero
/* 1D30 */ lw     $t2, 0x0($t8)
/* 1D34 */ addiu  $a3, $zero, 0x1
/* 1D38 */ lw     $t9, 0x20($t2)  # gDLL_objfsa[7]
/* 1D3C */ jalr   $t9
/* 1D40 */ nop
/* 1D44 */ lw     $gp, 0x30($sp)
/* 1D48 */ or     $v0, $zero, $zero
/* 1D4C */ lw     $ra, 0x34($sp)
/* 1D50 */ lw     $s0, 0x28($sp)
/* 1D54 */ lw     $s1, 0x2C($sp)
/* 1D58 */ jr     $ra
/* 1D5C */ addiu  $sp, $sp, 0x40

# move state 12: animation 0xA2 with sound 0x66B
glabel SabreBaddie_moveStateHurt
/* 1D60 */ lui    $gp, 0x0
/* 1D64 */ ori    $gp, $gp, 0x0
/* 1D68 */ nop
/* 1D6C */ addiu  $sp, $sp, -0x30
/* 1D70 */ sw     $s0, 0x24($sp)
/* 1D74 */ or     $s0, $a1, $zero
/* 1D78 */ sw     $ra, 0x2C($sp)
/* 1D7C */ sw     $gp, 0x28($sp)
/* 1D80 */ sw     $a0, 0x30($sp)
/* 1D84 */ sw     $a2, 0x38($sp)
/* 1D88 */ lb     $v0, 0x272($s0)
/* 1D8C */ lw     $a0, 0x30($sp)
/* 1D90 */ beqz   $v0, .L1DB8
/* 1D94 */ nop
/* 1D98 */ lw     $t9, GOT_objSetAnim($gp)
/* 1D9C */ addiu  $a1, $zero, 0xA2
/* 1DA0 */ addiu  $a2, $zero, 0x0
/* 1DA4 */ jalr   $t9
/* 1DA8 */ or     $a3, $zero, $zero
/* 1DAC */ lw     $gp, 0x28($sp)
/* 1DB0 */ sb     $zero, 0x33A($s0)
/* 1DB4 */ lb     $v0, 0x272($s0)
.L1DB8:
/* 1DB8 */ beqz   $v0, .L1DF8
/* 1DBC */ nop
/* 1DC0 */ lw     $t6, GOT_gDLL_amsfx($gp)
/* 1DC4 */ sw     $zero, 0x10($sp)
/* 1DC8 */ sw     $zero, 0x14($sp)
/* 1DCC */ lw     $t6, 0x0($t6)
/* 1DD0 */ sw     $zero, 0x18($sp)
/* 1DD4 */ lw     $a0, 0x30($sp)
/* 1DD8 */ lw     $t7, 0x0($t6)
/* 1DDC */ addiu  $a1, $zero, 0x66B
/* 1DE0 */ addiu  $a2, $zero, 0x7F
/* 1DE4 */ lw     $t9, 0xC($t7)  # gDLL_amsfx[2]
/* 1DE8 */ or     $a3, $zero, $zero
/* 1DEC */ jalr   $t9
/* 1DF0 */ nop
/* 1DF4 */ lw     $gp, 0x28($sp)
.L1DF8:
/* 1DF8 */ lw     $at, GOT_ro($gp)
/* 1DFC */ addiu  $t8, $zero, 0x3
/* 1E00 */ sb     $t8, 0x341($s0)
/* 1E04 */ mtc1   $zero, $f6
/* 1E08 */ mtc1   $zero, $f8
/* 1E0C */ lwc1   $f4, %lo(ro_2C)($at)
/* 1E10 */ lw     $t0, GOT_gDLL_objfsa($gp)
/* 1E14 */ swc1   $f6, 0x278($s0)
/* 1E18 */ swc1   $f4, 0x298($s0)
/* 1E1C */ swc1   $f8, 0x27C($s0)
/* 1E20 */ lw     $t0, 0x0($t0)
/* 1E24 */ lw     $a2, 0x38($sp)
/* 1E28 */ lw     $a0, 0x30($sp)
/* 1E2C */ lw     $t1, 0x0($t0)
/* 1E30 */ or     $a1, $s0, $zero
/* 1E34 */ or     $a3, $zero, $zero
/* 1E38 */ lw     $t9, 0x20($t1)  # gDLL_objfsa[7]
/* 1E3C */ jalr   $t9
/* 1E40 */ nop
/* 1E44 */ lw     $gp, 0x28($sp)
/* 1E48 */ or     $v0, $zero, $zero
/* 1E4C */ lw     $ra, 0x2C($sp)
/* 1E50 */ lw     $s0, 0x24($sp)
/* 1E54 */ addiu  $sp, $sp, 0x30
/* 1E58 */ jr     $ra
/* 1E5C */ nop

# move state 13: animation 0x8B, sets its game bits
glabel SabreBaddie_moveStateDie
/* 1E60 */ lui    $gp, 0x0
/* 1E64 */ ori    $gp, $gp, 0x0
/* 1E68 */ nop
/* 1E6C */ addiu  $sp, $sp, -0x28
/* 1E70 */ sw     $s0, 0x14($sp)
/* 1E74 */ mtc1   $zero, $f0
/* 1E78 */ or     $s0, $a1, $zero
/* 1E7C */ sw     $ra, 0x1C($sp)
/* 1E80 */ sw     $gp, 0x18($sp)
/* 1E84 */ sw     $a2, 0x30($sp)
/* 1E88 */ lw     $t6, 0xB8($a0)
/* 1E8C */ lw     $at, GOT_ro($gp)
/* 1E90 */ addiu  $t7, $zero, 0x3
/* 1E94 */ sw     $t6, 0x24($sp)
/* 1E98 */ lb     $t8, 0x272($s0)
/* 1E9C */ sb     $t7, 0x341($s0)
/* 1EA0 */ lwc1   $f4, %lo(ro_30)($at)
/* 1EA4 */ swc1   $f0, 0x278($s0)
/* 1EA8 */ swc1   $f0, 0x27C($s0)
/* 1EAC */ beqz   $t8, .L1ED0
/* 1EB0 */ swc1   $f4, 0x298($s0)
/* 1EB4 */ lw     $t9, GOT_objSetAnim($gp)
/* 1EB8 */ mfc1   $a2, $f0
/* 1EBC */ addiu  $a1, $zero, 0x8B
/* 1EC0 */ jalr   $t9
/* 1EC4 */ or     $a3, $zero, $zero
/* 1EC8 */ lw     $gp, 0x18($sp)
/* 1ECC */ sb     $zero, 0x33A($s0)
.L1ED0:
/* 1ED0 */ lw     $t9, 0x24($sp)
/* 1ED4 */ or     $a1, $zero, $zero
/* 1ED8 */ lh     $a0, 0x39E($t9)
/* 1EDC */ lw     $t9, GOT_bitTableSet($gp)
/* 1EE0 */ jalr   $t9
/* 1EE4 */ nop
/* 1EE8 */ lw     $gp, 0x18($sp)
/* 1EEC */ lw     $t0, 0x24($sp)
/* 1EF0 */ addiu  $a1, $zero, 0x1
/* 1EF4 */ lw     $t9, GOT_bitTableSet($gp)
/* 1EF8 */ lh     $a0, 0x39C($t0)
/* 1EFC */ jalr   $t9
/* 1F00 */ nop
/* 1F04 */ lw     $gp, 0x18($sp)
/* 1F08 */ or     $v0, $zero, $zero
/* 1F0C */ lw     $ra, 0x1C($sp)
/* 1F10 */ lw     $s0, 0x14($sp)
/* 1F14 */ addiu  $sp, $sp, 0x28
/* 1F18 */ jr     $ra
/* 1F1C */ nop

# state 0: goes to state 6 at once
glabel SabreBaddie_stateStart
/* 1F20 */ sw     $a0, 0x0($sp)
/* 1F24 */ sw     $a1, 0x4($sp)
/* 1F28 */ sw     $a2, 0x8($sp)
/* 1F2C */ addiu  $v0, $zero, 0x7
/* 1F30 */ jr     $ra
/* 1F34 */ nop

# state 1: life under 5: bit 0x391, life 1, state 2; else retreat 3 or fight 7
glabel SabreBaddie_stateHurt
/* 1F38 */ lui    $gp, 0x0
/* 1F3C */ ori    $gp, $gp, 0x0
/* 1F40 */ nop
/* 1F44 */ addiu  $sp, $sp, -0x28
/* 1F48 */ sw     $a2, 0x30($sp)
/* 1F4C */ or     $a2, $a1, $zero
/* 1F50 */ sw     $ra, 0x1C($sp)
/* 1F54 */ sw     $gp, 0x18($sp)
/* 1F58 */ sw     $a1, 0x2C($sp)
/* 1F5C */ lb     $v0, 0x348($a2)
/* 1F60 */ lw     $v1, 0xB8($a0)
/* 1F64 */ bgtz   $v0, .L1F74
/* 1F68 */ slti   $at, $v0, 0x5
/* 1F6C */ b      .L2000
/* 1F70 */ addiu  $v0, $zero, 0x5
.L1F74:
/* 1F74 */ beql   $at, $zero, .L1FAC
/* 1F78 */ lb     $t7, 0x33A($a2)
/* 1F7C */ lw     $t9, GOT_bitTableSet($gp)
/* 1F80 */ addiu  $a0, $zero, 0x391
/* 1F84 */ addiu  $a1, $zero, 0x1
/* 1F88 */ jalr   $t9
/* 1F8C */ sw     $a2, 0x2C($sp)
/* 1F90 */ lw     $a2, 0x2C($sp)
/* 1F94 */ lw     $gp, 0x18($sp)
/* 1F98 */ addiu  $t6, $zero, 0x1
/* 1F9C */ addiu  $v0, $zero, 0x3
/* 1FA0 */ b      .L2000
/* 1FA4 */ sb     $t6, 0x348($a2)
/* 1FA8 */ lb     $t7, 0x33A($a2)
.L1FAC:
/* 1FAC */ addiu  $a0, $zero, 0x2
/* 1FB0 */ or     $v0, $zero, $zero
/* 1FB4 */ beqz   $t7, .L2000
/* 1FB8 */ nop
/* 1FBC */ lw     $t9, GOT_mathRnd($gp)
/* 1FC0 */ addiu  $a1, $zero, 0x4
/* 1FC4 */ sw     $v1, 0x24($sp)
/* 1FC8 */ jalr   $t9
/* 1FCC */ sw     $a2, 0x2C($sp)
/* 1FD0 */ lw     $a2, 0x2C($sp)
/* 1FD4 */ lw     $gp, 0x18($sp)
/* 1FD8 */ lw     $v1, 0x24($sp)
/* 1FDC */ lb     $t8, 0x348($a2)
/* 1FE0 */ slt    $at, $t8, $v0
/* 1FE4 */ beqz   $at, .L1FF4
/* 1FE8 */ addiu  $v0, $zero, 0x8
/* 1FEC */ b      .L2000
/* 1FF0 */ addiu  $v0, $zero, 0x4
.L1FF4:
/* 1FF4 */ addiu  $t9, $zero, 0x12C
/* 1FF8 */ b      .L2000
/* 1FFC */ sh     $t9, 0x3B6($v1)
.L2000:
/* 2000 */ lw     $ra, 0x1C($sp)
/* 2004 */ addiu  $sp, $sp, 0x28
/* 2008 */ jr     $ra
/* 200C */ nop

# state 2: does nothing; entered when its life fell below 5
glabel SabreBaddie_stateBeaten
/* 2010 */ sw     $a0, 0x0($sp)
/* 2014 */ sw     $a1, 0x4($sp)
/* 2018 */ sw     $a2, 0x8($sp)
/* 201C */ or     $v0, $zero, $zero
/* 2020 */ jr     $ra
/* 2024 */ nop

# state 3: jumps back, then fight state 7
glabel SabreBaddie_stateRetreat
/* 2028 */ lui    $gp, 0x0
/* 202C */ ori    $gp, $gp, 0x0
/* 2030 */ nop
/* 2034 */ addiu  $sp, $sp, -0x20
/* 2038 */ sw     $ra, 0x1C($sp)
/* 203C */ sw     $gp, 0x18($sp)
/* 2040 */ sw     $a2, 0x28($sp)
/* 2044 */ lb     $t6, 0x273($a1)
/* 2048 */ beql   $t6, $zero, .L2078
/* 204C */ lb     $t0, 0x33A($a1)
/* 2050 */ lw     $t7, GOT_gDLL_objfsa($gp)
/* 2054 */ addiu  $a2, $zero, 0x4
/* 2058 */ lw     $t7, 0x0($t7)
/* 205C */ lw     $t8, 0x0($t7)
/* 2060 */ lw     $t9, 0x14($t8)  # gDLL_objfsa[4]
/* 2064 */ jalr   $t9
/* 2068 */ nop
/* 206C */ b      .L2088
/* 2070 */ lw     $gp, 0x18($sp)
/* 2074 */ lb     $t0, 0x33A($a1)
.L2078:
/* 2078 */ beql   $t0, $zero, .L208C
/* 207C */ or     $v0, $zero, $zero
/* 2080 */ b      .L208C
/* 2084 */ addiu  $v0, $zero, 0x8
.L2088:
/* 2088 */ or     $v0, $zero, $zero
.L208C:
/* 208C */ lw     $ra, 0x1C($sp)
/* 2090 */ addiu  $sp, $sp, 0x20
/* 2094 */ jr     $ra
/* 2098 */ nop

# state 4: runs move state 13; when nearly invisible tells the player, then state 5
glabel SabreBaddie_stateDie
/* 209C */ lui    $gp, 0x0
/* 20A0 */ ori    $gp, $gp, 0x0
/* 20A4 */ nop
/* 20A8 */ addiu  $sp, $sp, -0x20
/* 20AC */ sw     $s0, 0x14($sp)
/* 20B0 */ or     $s0, $a0, $zero
/* 20B4 */ sw     $ra, 0x1C($sp)
/* 20B8 */ sw     $gp, 0x18($sp)
/* 20BC */ sw     $a2, 0x28($sp)
/* 20C0 */ lb     $t6, 0x273($a1)
/* 20C4 */ beqz   $t6, .L2124
/* 20C8 */ nop
/* 20CC */ lw     $t7, GOT_gDLL_objfsa($gp)
/* 20D0 */ sw     $a1, 0x24($sp)
/* 20D4 */ or     $a0, $s0, $zero
/* 20D8 */ lw     $t7, 0x0($t7)
/* 20DC */ addiu  $a2, $zero, 0xD
/* 20E0 */ lw     $t8, 0x0($t7)
/* 20E4 */ lw     $t9, 0x14($t8)  # gDLL_objfsa[4]
/* 20E8 */ jalr   $t9
/* 20EC */ nop
/* 20F0 */ lw     $a1, 0x24($sp)
/* 20F4 */ lw     $gp, 0x18($sp)
/* 20F8 */ sw     $zero, 0x2C8($a1)
/* 20FC */ sb     $zero, 0x25B($a1)
/* 2100 */ sb     $zero, 0x33D($a1)
/* 2104 */ lw     $v0, 0x54($s0)
/* 2108 */ lh     $t0, 0x58($v0)
/* 210C */ andi   $t1, $t0, 0xFFFE
/* 2110 */ sh     $t1, 0x58($v0)
/* 2114 */ lbu    $t2, 0xAF($s0)
/* 2118 */ ori    $t3, $t2, 0x8
/* 211C */ b      .L2178
/* 2120 */ sb     $t3, 0xAF($s0)
.L2124:
/* 2124 */ lw     $t4, GOT_D_8008C950($gp)
/* 2128 */ lbu    $t6, 0x36($s0)
/* 212C */ lbu    $t4, 0x0($t4)
/* 2130 */ sll    $t5, $t4, 2
/* 2134 */ slt    $at, $t5, $t6
/* 2138 */ bnel   $at, $zero, .L217C
/* 213C */ or     $v0, $zero, $zero
/* 2140 */ lw     $t9, GOT_objGetPlayer($gp)
/* 2144 */ jalr   $t9
/* 2148 */ nop
/* 214C */ lw     $gp, 0x18($sp)
/* 2150 */ or     $a0, $v0, $zero
/* 2154 */ lui    $a1, 0xE
/* 2158 */ lw     $t9, GOT_objSendMessage($gp)
/* 215C */ or     $a2, $s0, $zero
/* 2160 */ or     $a3, $zero, $zero
/* 2164 */ jalr   $t9
/* 2168 */ nop
/* 216C */ lw     $gp, 0x18($sp)
/* 2170 */ b      .L217C
/* 2174 */ addiu  $v0, $zero, 0x6
.L2178:
/* 2178 */ or     $v0, $zero, $zero
.L217C:
/* 217C */ lw     $ra, 0x1C($sp)
/* 2180 */ lw     $s0, 0x14($sp)
/* 2184 */ addiu  $sp, $sp, 0x20
/* 2188 */ jr     $ra
/* 218C */ nop

# same code as WallCrawler_stateDead
glabel SabreBaddie_stateDead
/* 2190 */ lui    $gp, 0x0
/* 2194 */ ori    $gp, $gp, 0x0
/* 2198 */ nop
/* 219C */ addiu  $sp, $sp, -0x20
/* 21A0 */ sw     $ra, 0x1C($sp)
/* 21A4 */ sw     $gp, 0x18($sp)
/* 21A8 */ sw     $a2, 0x28($sp)
/* 21AC */ lb     $t6, 0x273($a1)
/* 21B0 */ lw     $v0, 0xB8($a0)
/* 21B4 */ beql   $t6, $zero, .L21E8
/* 21B8 */ or     $v0, $zero, $zero
/* 21BC */ lw     $t7, GOT_gDLL_baddiecontrol($gp)
/* 21C0 */ lh     $a1, 0x3E0($v0)
/* 21C4 */ addiu  $a2, $zero, -0x1
/* 21C8 */ lw     $t7, 0x0($t7)
/* 21CC */ or     $a3, $zero, $zero
/* 21D0 */ lw     $t8, 0x0($t7)
/* 21D4 */ lw     $t9, 0x4C($t8)  # gDLL_baddiecontrol[18]
/* 21D8 */ jalr   $t9
/* 21DC */ nop
/* 21E0 */ lw     $gp, 0x18($sp)
/* 21E4 */ or     $v0, $zero, $zero
.L21E8:
/* 21E8 */ lw     $ra, 0x1C($sp)
/* 21EC */ addiu  $sp, $sp, 0x20
/* 21F0 */ jr     $ra
/* 21F4 */ nop

# state 6: follows the enemy by a voxel path; in range fight state 7
glabel SabreBaddie_stateChase
/* 21F8 */ lui    $gp, 0x0
/* 21FC */ ori    $gp, $gp, 0x0
/* 2200 */ nop
/* 2204 */ addiu  $sp, $sp, -0x40
/* 2208 */ sw     $s3, 0x34($sp)
/* 220C */ sw     $s1, 0x2C($sp)
/* 2210 */ or     $s1, $a1, $zero
/* 2214 */ or     $s3, $a0, $zero
/* 2218 */ sw     $ra, 0x3C($sp)
/* 221C */ sw     $gp, 0x38($sp)
/* 2220 */ sw     $s2, 0x30($sp)
/* 2224 */ sw     $s0, 0x28($sp)
/* 2228 */ sw     $a2, 0x48($sp)
/* 222C */ lw     $t6, 0x2C8($s1)
/* 2230 */ lw     $s2, 0xB8($s3)
/* 2234 */ beqz   $t6, .L23B8
/* 2238 */ nop
/* 223C */ lw     $t7, GOT_gDLL_objfsa($gp)
/* 2240 */ or     $a0, $s3, $zero
/* 2244 */ or     $a1, $s1, $zero
/* 2248 */ lw     $t7, 0x0($t7)
/* 224C */ addiu  $a2, $zero, 0x1
/* 2250 */ lw     $t8, 0x0($t7)
/* 2254 */ lw     $t9, 0x14($t8)  # gDLL_objfsa[4]
/* 2258 */ jalr   $t9
/* 225C */ nop
/* 2260 */ mtc1   $zero, $f0
/* 2264 */ lw     $gp, 0x38($sp)
/* 2268 */ addiu  $s0, $s2, 0x34C
/* 226C */ swc1   $f0, 0x288($s1)
/* 2270 */ swc1   $f0, 0x284($s1)
/* 2274 */ lw     $t9, GOT_bcopy($gp)
/* 2278 */ or     $a1, $s0, $zero
/* 227C */ addiu  $a0, $s3, 0xC
/* 2280 */ jalr   $t9
/* 2284 */ addiu  $a2, $zero, 0xC
/* 2288 */ lw     $gp, 0x38($sp)
/* 228C */ lw     $a0, 0x2C8($s1)
/* 2290 */ addiu  $a1, $s2, 0x358
/* 2294 */ lw     $t9, GOT_bcopy($gp)
/* 2298 */ addiu  $a2, $zero, 0xC
/* 229C */ addiu  $a0, $a0, 0xC
/* 22A0 */ jalr   $t9
/* 22A4 */ nop
/* 22A8 */ lw     $gp, 0x38($sp)
/* 22AC */ or     $a0, $s0, $zero
/* 22B0 */ addiu  $a1, $s2, 0x374
/* 22B4 */ lw     $t9, GOT_voxPathUpdate($gp)
/* 22B8 */ jalr   $t9
/* 22BC */ nop
/* 22C0 */ lhu    $t0, 0x3E2($s2)
/* 22C4 */ lw     $gp, 0x38($sp)
/* 22C8 */ lwc1   $f4, 0x2B8($s1)
/* 22CC */ mtc1   $t0, $f6
/* 22D0 */ lui    $at, 0x4F80
/* 22D4 */ bgez   $t0, .L22E8
/* 22D8 */ cvt.s.w $f8, $f6
/* 22DC */ mtc1   $at, $f10
/* 22E0 */ nop
/* 22E4 */ add.s  $f8, $f8, $f10
.L22E8:
/* 22E8 */ c.lt.s $f4, $f8
/* 22EC */ nop
/* 22F0 */ bc1fl  .L2314
/* 22F4 */ lbu    $t2, 0x25($s0)
/* 22F8 */ lbu    $t1, 0x3B4($s2)
/* 22FC */ addiu  $at, $zero, 0x2
/* 2300 */ bnel   $t1, $at, .L2314
/* 2304 */ lbu    $t2, 0x25($s0)
/* 2308 */ b      .L23E8
/* 230C */ addiu  $v0, $zero, 0x8
/* 2310 */ lbu    $t2, 0x25($s0)
.L2314:
/* 2314 */ lui    $at, 0x4170
/* 2318 */ bnel   $t2, $zero, .L236C
/* 231C */ mtc1   $at, $f18
/* 2320 */ lw     $t3, GOT_gDLL_objfsa($gp)
/* 2324 */ mtc1   $zero, $f0
/* 2328 */ lui    $at, 0x4270
/* 232C */ mtc1   $at, $f16
/* 2330 */ lw     $a2, 0x18($s0)
/* 2334 */ lw     $a3, 0x20($s0)
/* 2338 */ lw     $t3, 0x0($t3)
/* 233C */ swc1   $f0, 0x14($sp)
/* 2340 */ swc1   $f0, 0x10($sp)
/* 2344 */ swc1   $f16, 0x18($sp)
/* 2348 */ lw     $t4, 0x0($t3)
/* 234C */ or     $a0, $s3, $zero
/* 2350 */ or     $a1, $s1, $zero
/* 2354 */ lw     $t9, 0x1C($t4)  # gDLL_objfsa[6]
/* 2358 */ jalr   $t9
/* 235C */ nop
/* 2360 */ b      .L23E4
/* 2364 */ lw     $gp, 0x38($sp)
/* 2368 */ mtc1   $at, $f18
.L236C:
/* 236C */ lui    $at, 0x41F0
/* 2370 */ mtc1   $at, $f6
/* 2374 */ lw     $t5, GOT_gDLL_objfsa($gp)
/* 2378 */ lui    $at, 0x4270
/* 237C */ mtc1   $at, $f10
/* 2380 */ lw     $a2, 0x18($s0)
/* 2384 */ lw     $a3, 0x20($s0)
/* 2388 */ lw     $t5, 0x0($t5)
/* 238C */ swc1   $f18, 0x10($sp)
/* 2390 */ swc1   $f6, 0x14($sp)
/* 2394 */ swc1   $f10, 0x18($sp)
/* 2398 */ lw     $t6, 0x0($t5)
/* 239C */ or     $a0, $s3, $zero
/* 23A0 */ or     $a1, $s1, $zero
/* 23A4 */ lw     $t9, 0x1C($t6)  # gDLL_objfsa[6]
/* 23A8 */ jalr   $t9
/* 23AC */ nop
/* 23B0 */ b      .L23E4
/* 23B4 */ lw     $gp, 0x38($sp)
.L23B8:
/* 23B8 */ lw     $t7, GOT_gDLL_objfsa($gp)
/* 23BC */ or     $a0, $s3, $zero
/* 23C0 */ or     $a1, $s1, $zero
/* 23C4 */ lw     $t7, 0x0($t7)
/* 23C8 */ or     $a2, $zero, $zero
/* 23CC */ lw     $t8, 0x0($t7)
/* 23D0 */ lw     $t9, 0x14($t8)  # gDLL_objfsa[4]
/* 23D4 */ jalr   $t9
/* 23D8 */ nop
/* 23DC */ lw     $gp, 0x38($sp)
/* 23E0 */ sb     $zero, 0x33A($s1)
.L23E4:
/* 23E4 */ or     $v0, $zero, $zero
.L23E8:
/* 23E8 */ lw     $ra, 0x3C($sp)
/* 23EC */ lw     $s0, 0x28($sp)
/* 23F0 */ lw     $s1, 0x2C($sp)
/* 23F4 */ lw     $s2, 0x30($sp)
/* 23F8 */ lw     $s3, 0x34($sp)
/* 23FC */ jr     $ra
/* 2400 */ addiu  $sp, $sp, 0x40

# state 7: picks steps, jumps, turns and three attacks by angle, distance and free sides
glabel SabreBaddie_stateFight
/* 2404 */ lui    $gp, 0x0
/* 2408 */ ori    $gp, $gp, 0x0
/* 240C */ nop
/* 2410 */ addiu  $sp, $sp, -0x50
/* 2414 */ sw     $ra, 0x24($sp)
/* 2418 */ sw     $gp, 0x20($sp)
/* 241C */ sw     $a0, 0x50($sp)
/* 2420 */ sw     $a2, 0x58($sp)
/* 2424 */ lw     $t6, 0x50($sp)
/* 2428 */ lw     $t7, 0xB8($t6)
/* 242C */ sw     $t7, 0x4C($sp)
/* 2430 */ lb     $t8, 0x273($a1)
/* 2434 */ bnez   $t8, .L2454
/* 2438 */ nop
/* 243C */ lb     $t9, 0x272($a1)
/* 2440 */ bnez   $t9, .L2454
/* 2444 */ nop
/* 2448 */ lb     $t1, 0x33A($a1)
/* 244C */ beql   $t1, $zero, .L2A40
/* 2450 */ or     $v0, $zero, $zero
.L2454:
/* 2454 */ lw     $t2, GOT_gDLL_camcontrol($gp)
/* 2458 */ sw     $a1, 0x54($sp)
/* 245C */ lw     $t2, 0x0($t2)
/* 2460 */ lw     $t3, 0x0($t2)
/* 2464 */ lw     $t9, 0x3C($t3)  # gDLL_camcontrol[14]
/* 2468 */ jalr   $t9
/* 246C */ nop
/* 2470 */ lw     $a0, 0x50($sp)
/* 2474 */ lw     $gp, 0x20($sp)
/* 2478 */ lw     $t4, 0x4C($sp)
/* 247C */ beq    $v0, $a0, .L24B0
/* 2480 */ nop
/* 2484 */ lw     $v1, 0x3F4($t4)
/* 2488 */ lb     $v0, 0x0($v1)
/* 248C */ slti   $at, $v0, 0x7
/* 2490 */ bnez   $at, .L24A4
/* 2494 */ nop
/* 2498 */ sb     $zero, 0x0($v1)
/* 249C */ b      .L2A40
/* 24A0 */ or     $v0, $zero, $zero
.L24A4:
/* 24A4 */ blez   $v0, .L24B0
/* 24A8 */ addiu  $t5, $v0, 0x1
/* 24AC */ sb     $t5, 0x0($v1)
.L24B0:
/* 24B0 */ lw     $t6, GOT_gDLL_baddiecontrol($gp)
/* 24B4 */ lw     $a1, 0x54($sp)
/* 24B8 */ lui    $a2, 0x4296
/* 24BC */ lw     $t6, 0x0($t6)
/* 24C0 */ lw     $t7, 0x0($t6)
/* 24C4 */ lw     $t9, 0x18($t7)  # gDLL_baddiecontrol[5]
/* 24C8 */ jalr   $t9
/* 24CC */ nop
/* 24D0 */ lw     $gp, 0x20($sp)
/* 24D4 */ sb     $v0, 0x39($sp)
/* 24D8 */ lw     $t9, GOT_objGetPlayer($gp)
/* 24DC */ jalr   $t9
/* 24E0 */ nop
/* 24E4 */ lw     $gp, 0x20($sp)
/* 24E8 */ addiu  $t8, $sp, 0x3C
/* 24EC */ addiu  $t1, $sp, 0x3A
/* 24F0 */ lw     $t2, GOT_gDLL_baddiecontrol($gp)
/* 24F4 */ sw     $t1, 0x14($sp)
/* 24F8 */ sw     $t8, 0x10($sp)
/* 24FC */ lw     $t2, 0x0($t2)
/* 2500 */ lw     $a0, 0x50($sp)
/* 2504 */ or     $a1, $v0, $zero
/* 2508 */ lw     $t3, 0x0($t2)
/* 250C */ addiu  $a2, $zero, 0x10
/* 2510 */ addiu  $a3, $sp, 0x3E
/* 2514 */ lw     $t9, 0x14($t3)  # gDLL_baddiecontrol[4]
/* 2518 */ jalr   $t9
/* 251C */ nop
/* 2520 */ lw     $t0, 0x4C($sp)
/* 2524 */ lw     $gp, 0x20($sp)
/* 2528 */ lw     $a3, 0x50($sp)
/* 252C */ lhu    $t5, 0x3E2($t0)
/* 2530 */ lhu    $t4, 0x3A($sp)
/* 2534 */ lui    $at, 0x4F80
/* 2538 */ mtc1   $t5, $f4
/* 253C */ bgez   $t5, .L2550
/* 2540 */ cvt.s.w $f6, $f4
/* 2544 */ mtc1   $at, $f8
/* 2548 */ nop
/* 254C */ add.s  $f6, $f6, $f8
.L2550:
/* 2550 */ trunc.w.s $f10, $f6
/* 2554 */ mfc1   $t7, $f10
/* 2558 */ nop
/* 255C */ slt    $at, $t4, $t7
/* 2560 */ bnel   $at, $zero, .L2574
/* 2564 */ lh     $v0, 0x3B6($t0)
/* 2568 */ b      .L2A40
/* 256C */ addiu  $v0, $zero, 0x7
/* 2570 */ lh     $v0, 0x3B6($t0)
.L2574:
/* 2574 */ slti   $at, $v0, 0x15
/* 2578 */ bnez   $at, .L2584
/* 257C */ addiu  $t8, $v0, -0x14
/* 2580 */ sh     $t8, 0x3B6($t0)
.L2584:
/* 2584 */ lhu    $v1, 0x3E($sp)
/* 2588 */ lbu    $a2, 0x39($sp)
/* 258C */ slti   $at, $v1, 0x2
/* 2590 */ bnez   $at, .L25A4
/* 2594 */ andi   $t1, $a2, 0x1
/* 2598 */ slti   $at, $v1, 0xE
/* 259C */ bnel   $at, $zero, .L29D0
/* 25A0 */ slti   $at, $v1, 0x2
.L25A4:
/* 25A4 */ beqz   $t1, .L27FC
/* 25A8 */ lhu    $v0, 0x3A($sp)
/* 25AC */ slti   $at, $v0, 0x56
/* 25B0 */ bnel   $at, $zero, .L25E8
/* 25B4 */ slti   $at, $v0, 0x27
/* 25B8 */ lw     $t2, GOT_gDLL_objfsa($gp)
/* 25BC */ or     $a0, $a3, $zero
/* 25C0 */ lw     $a1, 0x54($sp)
/* 25C4 */ lw     $t2, 0x0($t2)
/* 25C8 */ addiu  $a2, $zero, 0x3
/* 25CC */ lw     $t3, 0x0($t2)
/* 25D0 */ lw     $t9, 0x14($t3)  # gDLL_objfsa[4]
/* 25D4 */ jalr   $t9
/* 25D8 */ nop
/* 25DC */ b      .L2A34
/* 25E0 */ lw     $gp, 0x20($sp)
/* 25E4 */ slti   $at, $v0, 0x27
.L25E8:
/* 25E8 */ bnel   $at, $zero, .L2620
/* 25EC */ slti   $at, $v0, 0x14
/* 25F0 */ lw     $t5, GOT_gDLL_objfsa($gp)
/* 25F4 */ or     $a0, $a3, $zero
/* 25F8 */ lw     $a1, 0x54($sp)
/* 25FC */ lw     $t5, 0x0($t5)
/* 2600 */ addiu  $a2, $zero, 0x2
/* 2604 */ lw     $t6, 0x0($t5)
/* 2608 */ lw     $t9, 0x14($t6)  # gDLL_objfsa[4]
/* 260C */ jalr   $t9
/* 2610 */ nop
/* 2614 */ b      .L2A34
/* 2618 */ lw     $gp, 0x20($sp)
/* 261C */ slti   $at, $v0, 0x14
.L2620:
/* 2620 */ beqz   $at, .L26FC
/* 2624 */ slti   $at, $v1, 0xE
/* 2628 */ bnez   $at, .L2664
/* 262C */ andi   $t4, $a2, 0x8
/* 2630 */ beql   $t4, $zero, .L2668
/* 2634 */ andi   $t1, $a2, 0x2
/* 2638 */ lw     $t7, GOT_gDLL_objfsa($gp)
/* 263C */ or     $a0, $a3, $zero
/* 2640 */ lw     $a1, 0x54($sp)
/* 2644 */ lw     $t7, 0x0($t7)
/* 2648 */ addiu  $a2, $zero, 0x5
/* 264C */ lw     $t8, 0x0($t7)
/* 2650 */ lw     $t9, 0x14($t8)  # gDLL_objfsa[4]
/* 2654 */ jalr   $t9
/* 2658 */ nop
/* 265C */ b      .L2A34
/* 2660 */ lw     $gp, 0x20($sp)
.L2664:
/* 2664 */ andi   $t1, $a2, 0x2
.L2668:
/* 2668 */ beqz   $t1, .L269C
/* 266C */ andi   $t5, $a2, 0x4
/* 2670 */ lw     $t2, GOT_gDLL_objfsa($gp)
/* 2674 */ or     $a0, $a3, $zero
/* 2678 */ lw     $a1, 0x54($sp)
/* 267C */ lw     $t2, 0x0($t2)
/* 2680 */ addiu  $a2, $zero, 0x6
/* 2684 */ lw     $t3, 0x0($t2)
/* 2688 */ lw     $t9, 0x14($t3)  # gDLL_objfsa[4]
/* 268C */ jalr   $t9
/* 2690 */ nop
/* 2694 */ b      .L2A34
/* 2698 */ lw     $gp, 0x20($sp)
.L269C:
/* 269C */ beqz   $t5, .L26D0
/* 26A0 */ nop
/* 26A4 */ lw     $t6, GOT_gDLL_objfsa($gp)
/* 26A8 */ or     $a0, $a3, $zero
/* 26AC */ lw     $a1, 0x54($sp)
/* 26B0 */ lw     $t6, 0x0($t6)
/* 26B4 */ addiu  $a2, $zero, 0x4
/* 26B8 */ lw     $t4, 0x0($t6)
/* 26BC */ lw     $t9, 0x14($t4)  # gDLL_objfsa[4]
/* 26C0 */ jalr   $t9
/* 26C4 */ nop
/* 26C8 */ b      .L2A34
/* 26CC */ lw     $gp, 0x20($sp)
.L26D0:
/* 26D0 */ lw     $t7, GOT_gDLL_objfsa($gp)
/* 26D4 */ or     $a0, $a3, $zero
/* 26D8 */ lw     $a1, 0x54($sp)
/* 26DC */ lw     $t7, 0x0($t7)
/* 26E0 */ addiu  $a2, $zero, 0xA
/* 26E4 */ lw     $t8, 0x0($t7)
/* 26E8 */ lw     $t9, 0x14($t8)  # gDLL_objfsa[4]
/* 26EC */ jalr   $t9
/* 26F0 */ nop
/* 26F4 */ b      .L2A34
/* 26F8 */ lw     $gp, 0x20($sp)
.L26FC:
/* 26FC */ addiu  $at, $zero, 0x1
/* 2700 */ beq    $v1, $at, .L2710
/* 2704 */ addiu  $at, $zero, 0xE
/* 2708 */ bne    $v1, $at, .L2730
/* 270C */ nop
.L2710:
/* 2710 */ lw     $t9, GOT_mathRnd($gp)
/* 2714 */ or     $a0, $zero, $zero
/* 2718 */ addiu  $a1, $zero, 0x1
/* 271C */ jalr   $t9
/* 2720 */ nop
/* 2724 */ lw     $gp, 0x20($sp)
/* 2728 */ b      .L274C
/* 272C */ lw     $a3, 0x50($sp)
.L2730:
/* 2730 */ lw     $t9, GOT_mathRnd($gp)
/* 2734 */ or     $a0, $zero, $zero
/* 2738 */ addiu  $a1, $zero, 0x2
/* 273C */ jalr   $t9
/* 2740 */ nop
/* 2744 */ lw     $gp, 0x20($sp)
/* 2748 */ lw     $a3, 0x50($sp)
.L274C:
/* 274C */ beqz   $v0, .L2764
/* 2750 */ addiu  $at, $zero, 0x1
/* 2754 */ beq    $v0, $at, .L2790
/* 2758 */ nop
/* 275C */ b      .L27BC
/* 2760 */ nop
.L2764:
/* 2764 */ lw     $t1, GOT_gDLL_objfsa($gp)
/* 2768 */ or     $a0, $a3, $zero
/* 276C */ lw     $a1, 0x54($sp)
/* 2770 */ lw     $t1, 0x0($t1)
/* 2774 */ addiu  $a2, $zero, 0x9
/* 2778 */ lw     $t2, 0x0($t1)
/* 277C */ lw     $t9, 0x14($t2)  # gDLL_objfsa[4]
/* 2780 */ jalr   $t9
/* 2784 */ nop
/* 2788 */ b      .L27E4
/* 278C */ lw     $gp, 0x20($sp)
.L2790:
/* 2790 */ lw     $t3, GOT_gDLL_objfsa($gp)
/* 2794 */ or     $a0, $a3, $zero
/* 2798 */ lw     $a1, 0x54($sp)
/* 279C */ lw     $t3, 0x0($t3)
/* 27A0 */ addiu  $a2, $zero, 0xA
/* 27A4 */ lw     $t5, 0x0($t3)
/* 27A8 */ lw     $t9, 0x14($t5)  # gDLL_objfsa[4]
/* 27AC */ jalr   $t9
/* 27B0 */ nop
/* 27B4 */ b      .L27E4
/* 27B8 */ lw     $gp, 0x20($sp)
.L27BC:
/* 27BC */ lw     $t6, GOT_gDLL_objfsa($gp)
/* 27C0 */ or     $a0, $a3, $zero
/* 27C4 */ lw     $a1, 0x54($sp)
/* 27C8 */ lw     $t6, 0x0($t6)
/* 27CC */ addiu  $a2, $zero, 0xB
/* 27D0 */ lw     $t4, 0x0($t6)
/* 27D4 */ lw     $t9, 0x14($t4)  # gDLL_objfsa[4]
/* 27D8 */ jalr   $t9
/* 27DC */ nop
/* 27E0 */ lw     $gp, 0x20($sp)
.L27E4:
/* 27E4 */ lw     $t7, 0x54($sp)
/* 27E8 */ addiu  $t8, $zero, 0x190
/* 27EC */ sb     $zero, 0x34A($t7)
/* 27F0 */ lw     $t1, 0x4C($sp)
/* 27F4 */ b      .L2A34
/* 27F8 */ sh     $t8, 0x3B6($t1)
.L27FC:
/* 27FC */ lw     $t9, GOT_mathRnd($gp)
/* 2800 */ or     $a0, $zero, $zero
/* 2804 */ addiu  $a1, $zero, 0x1
/* 2808 */ jalr   $t9
/* 280C */ sw     $a2, 0x28($sp)
/* 2810 */ lw     $gp, 0x20($sp)
/* 2814 */ lw     $a2, 0x28($sp)
/* 2818 */ beqz   $v0, .L2900
/* 281C */ lw     $a3, 0x50($sp)
/* 2820 */ lhu    $t2, 0x3E($sp)
/* 2824 */ andi   $t3, $a2, 0x8
/* 2828 */ andi   $t4, $a2, 0x2
/* 282C */ slti   $at, $t2, 0xE
/* 2830 */ bnez   $at, .L286C
/* 2834 */ nop
/* 2838 */ beqz   $t3, .L286C
/* 283C */ nop
/* 2840 */ lw     $t5, GOT_gDLL_objfsa($gp)
/* 2844 */ or     $a0, $a3, $zero
/* 2848 */ lw     $a1, 0x54($sp)
/* 284C */ lw     $t5, 0x0($t5)
/* 2850 */ addiu  $a2, $zero, 0x5
/* 2854 */ lw     $t6, 0x0($t5)
/* 2858 */ lw     $t9, 0x14($t6)  # gDLL_objfsa[4]
/* 285C */ jalr   $t9
/* 2860 */ nop
/* 2864 */ b      .L2A34
/* 2868 */ lw     $gp, 0x20($sp)
.L286C:
/* 286C */ beqz   $t4, .L28A0
/* 2870 */ andi   $t1, $a2, 0x4
/* 2874 */ lw     $t7, GOT_gDLL_objfsa($gp)
/* 2878 */ or     $a0, $a3, $zero
/* 287C */ lw     $a1, 0x54($sp)
/* 2880 */ lw     $t7, 0x0($t7)
/* 2884 */ addiu  $a2, $zero, 0x6
/* 2888 */ lw     $t8, 0x0($t7)
/* 288C */ lw     $t9, 0x14($t8)  # gDLL_objfsa[4]
/* 2890 */ jalr   $t9
/* 2894 */ nop
/* 2898 */ b      .L2A34
/* 289C */ lw     $gp, 0x20($sp)
.L28A0:
/* 28A0 */ beqz   $t1, .L28D4
/* 28A4 */ nop
/* 28A8 */ lw     $t2, GOT_gDLL_objfsa($gp)
/* 28AC */ or     $a0, $a3, $zero
/* 28B0 */ lw     $a1, 0x54($sp)
/* 28B4 */ lw     $t2, 0x0($t2)
/* 28B8 */ addiu  $a2, $zero, 0x4
/* 28BC */ lw     $t3, 0x0($t2)
/* 28C0 */ lw     $t9, 0x14($t3)  # gDLL_objfsa[4]
/* 28C4 */ jalr   $t9
/* 28C8 */ nop
/* 28CC */ b      .L2A34
/* 28D0 */ lw     $gp, 0x20($sp)
.L28D4:
/* 28D4 */ lw     $t5, GOT_gDLL_objfsa($gp)
/* 28D8 */ or     $a0, $a3, $zero
/* 28DC */ lw     $a1, 0x54($sp)
/* 28E0 */ lw     $t5, 0x0($t5)
/* 28E4 */ addiu  $a2, $zero, 0xA
/* 28E8 */ lw     $t6, 0x0($t5)
/* 28EC */ lw     $t9, 0x14($t6)  # gDLL_objfsa[4]
/* 28F0 */ jalr   $t9
/* 28F4 */ nop
/* 28F8 */ b      .L2A34
/* 28FC */ lw     $gp, 0x20($sp)
.L2900:
/* 2900 */ lw     $t9, GOT_mathRnd($gp)
/* 2904 */ or     $a0, $zero, $zero
/* 2908 */ addiu  $a1, $zero, 0x2
/* 290C */ jalr   $t9
/* 2910 */ nop
/* 2914 */ lw     $gp, 0x20($sp)
/* 2918 */ beqz   $v0, .L2934
/* 291C */ lw     $a3, 0x50($sp)
/* 2920 */ addiu  $at, $zero, 0x1
/* 2924 */ beq    $v0, $at, .L2960
/* 2928 */ nop
/* 292C */ b      .L298C
/* 2930 */ nop
.L2934:
/* 2934 */ lw     $t4, GOT_gDLL_objfsa($gp)
/* 2938 */ or     $a0, $a3, $zero
/* 293C */ lw     $a1, 0x54($sp)
/* 2940 */ lw     $t4, 0x0($t4)
/* 2944 */ addiu  $a2, $zero, 0x9
/* 2948 */ lw     $t7, 0x0($t4)
/* 294C */ lw     $t9, 0x14($t7)  # gDLL_objfsa[4]
/* 2950 */ jalr   $t9
/* 2954 */ nop
/* 2958 */ b      .L29B4
/* 295C */ lw     $gp, 0x20($sp)
.L2960:
/* 2960 */ lw     $t8, GOT_gDLL_objfsa($gp)
/* 2964 */ or     $a0, $a3, $zero
/* 2968 */ lw     $a1, 0x54($sp)
/* 296C */ lw     $t8, 0x0($t8)
/* 2970 */ addiu  $a2, $zero, 0xA
/* 2974 */ lw     $t1, 0x0($t8)
/* 2978 */ lw     $t9, 0x14($t1)  # gDLL_objfsa[4]
/* 297C */ jalr   $t9
/* 2980 */ nop
/* 2984 */ b      .L29B4
/* 2988 */ lw     $gp, 0x20($sp)
.L298C:
/* 298C */ lw     $t2, GOT_gDLL_objfsa($gp)
/* 2990 */ or     $a0, $a3, $zero
/* 2994 */ lw     $a1, 0x54($sp)
/* 2998 */ lw     $t2, 0x0($t2)
/* 299C */ addiu  $a2, $zero, 0xB
/* 29A0 */ lw     $t3, 0x0($t2)
/* 29A4 */ lw     $t9, 0x14($t3)  # gDLL_objfsa[4]
/* 29A8 */ jalr   $t9
/* 29AC */ nop
/* 29B0 */ lw     $gp, 0x20($sp)
.L29B4:
/* 29B4 */ lw     $t5, 0x54($sp)
/* 29B8 */ addiu  $t6, $zero, 0x190
/* 29BC */ sb     $zero, 0x34A($t5)
/* 29C0 */ lw     $t4, 0x4C($sp)
/* 29C4 */ b      .L2A34
/* 29C8 */ sh     $t6, 0x3B6($t4)
/* 29CC */ slti   $at, $v1, 0x2
.L29D0:
/* 29D0 */ bnez   $at, .L2A0C
/* 29D4 */ slti   $at, $v1, 0x7
/* 29D8 */ beqz   $at, .L2A0C
/* 29DC */ nop
/* 29E0 */ lw     $t7, GOT_gDLL_objfsa($gp)
/* 29E4 */ or     $a0, $a3, $zero
/* 29E8 */ lw     $a1, 0x54($sp)
/* 29EC */ lw     $t7, 0x0($t7)
/* 29F0 */ addiu  $a2, $zero, 0x7
/* 29F4 */ lw     $t8, 0x0($t7)
/* 29F8 */ lw     $t9, 0x14($t8)  # gDLL_objfsa[4]
/* 29FC */ jalr   $t9
/* 2A00 */ nop
/* 2A04 */ b      .L2A34
/* 2A08 */ lw     $gp, 0x20($sp)
.L2A0C:
/* 2A0C */ lw     $t1, GOT_gDLL_objfsa($gp)
/* 2A10 */ or     $a0, $a3, $zero
/* 2A14 */ lw     $a1, 0x54($sp)
/* 2A18 */ lw     $t1, 0x0($t1)
/* 2A1C */ addiu  $a2, $zero, 0x8
/* 2A20 */ lw     $t2, 0x0($t1)
/* 2A24 */ lw     $t9, 0x14($t2)  # gDLL_objfsa[4]
/* 2A28 */ jalr   $t9
/* 2A2C */ nop
/* 2A30 */ lw     $gp, 0x20($sp)
.L2A34:
/* 2A34 */ lw     $t3, 0x54($sp)
/* 2A38 */ sb     $zero, 0x33A($t3)
/* 2A3C */ or     $v0, $zero, $zero
.L2A40:
/* 2A40 */ lw     $ra, 0x24($sp)
/* 2A44 */ addiu  $sp, $sp, 0x50
/* 2A48 */ jr     $ra
/* 2A4C */ nop

dll_rodata
ro_0:
    .word 0x3C23D70A  # 0.01f
ro_4:
    .word 0x3CCCCCCD  # 0.025f
ro_8:
    .word 0x3CCCCCCD  # 0.025f
ro_C:
    .word 0x3CCCCCCD  # 0.025f
ro_10:
    .word 0x3CC49BA6  # 0.024f
ro_14:
    .word 0x3CC49BA6  # 0.024f
ro_18:
    .word 0x3C75C28F  # 0.015f
ro_1C:
    .word 0x3C75C28F  # 0.015f
ro_20:
    .word 0x3C343958  # 0.011f
ro_24:
    .word 0x3C343958  # 0.011f
ro_28:
    .word 0x3C343958  # 0.011f
ro_2C:
    .word 0x3C75C28F  # 0.015f
ro_30:
    .word 0x3C75C28F  # 0.015f
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000

dll_data
data_0:
    .word 0x00990000
    .word 0x0000000B
    .word 0x01FF0000
    .word 0x3C9374BC  # 0.018f
    .word 0xBF800000  # -1f
    .word 0xBF800000  # -1f
    .word 0xBF800000  # -1f
    .word 0x3E4CCCCD  # 0.2f
    .word 0x3F000000  # 0.5f
    .word 0x3E99999A  # 0.3f
    .word 0x3EB33333  # 0.35f
    .word 0x06610000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x009A0000
    .word 0x0000000C
    .word 0x01020000
    .word 0x3C54FDF4  # 0.013f
    .word 0x3DCCCCCD  # 0.1f
    .word 0x3ECCCCCD  # 0.4f
    .word 0x3F000000  # 0.5f
    .word 0x3E9EB852  # 0.31f
    .word 0x3EFAE148  # 0.49f
    .word 0x3E800000  # 0.25f
    .word 0x3E99999A  # 0.3f
    .word 0x06620000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x009B0000
    .word 0x0000000A
    .word 0x01FF0000
    .word 0x3C449BA6  # 0.012f
    .word 0xBF800000  # -1f
    .word 0xBF800000  # -1f
    .word 0xBF800000  # -1f
    .word 0x3E99999A  # 0.3f
    .word 0x3F0A3D71  # 0.54f
    .word 0x3E851EB8  # 0.26f
    .word 0x3EB851EC  # 0.36f
    .word 0x06630000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x009C0000
    .word 0x0000000B
    .word 0x01FF0000
    .word 0x3C449BA6  # 0.012f
    .word 0x00000000
    .word 0x3EB33333  # 0.35f
    .word 0x3F1EB852  # 0.62f
    .word 0x3EA3D70A  # 0.32f
    .word 0x3F19999A  # 0.6f
    .word 0x3E851EB8  # 0.26f
    .word 0x3ED70A3D  # 0.42f
    .word 0x06610000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x009D0000
    .word 0x00000009
    .word 0x01FF0000
    .word 0x3C5D2F1B  # 0.0135f
    .word 0x00000000
    .word 0x3ECCCCCD  # 0.4f
    .word 0x3F0CCCCD  # 0.55f
    .word 0x3DCCCCCD  # 0.1f
    .word 0x3F07AE14  # 0.53f
    .word 0x3E75C28F  # 0.24f
    .word 0x3EB33333  # 0.35f
    .word 0x06610000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x009E0000
    .word 0x0000000C
    .word 0x01FF0000
    .word 0x3C343958  # 0.011f
    .word 0xBF800000  # -1f
    .word 0xBF800000  # -1f
    .word 0xBF800000  # -1f
    .word 0x3E851EB8  # 0.26f
    .word 0x3EBD70A4  # 0.37f
    .word 0x3EB33333  # 0.35f
    .word 0x3EEB851F  # 0.46f
    .word 0x06620000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
data_168:
    .word 0x0000000C
    .word 0x0000000C
    .word 0x0000000C
    .word 0x0000000C
    .word 0x0000000C
    .word 0x0000000C
    .word 0x0000000C
    .word 0x0000000C
    .word 0x0000000C
    .word 0x0000000C
    .word 0x0000000C
    .word 0x0000000C
    .word 0x0000000C
    .word 0x0000000C
    .word 0x0000000C
    .word 0x0000000C
    .word 0x0000000C
    .word 0x0000000C
    .word 0x0000000C
    .word 0x0000000C
    .word 0x0000000C
    .word 0x0000000C
    .word 0x0000000C
    .word 0x0000000C
    .word 0x0000000C
    .word 0x0000000C
data_1D0:
    .word 0xFFFFFFFF
    .word 0xFFFFFFFF
    .word 0xFFFFFFFF
    .word 0xFFFFFFFF
    .word 0xFFFFFFFF
    .word 0xFFFFFFFF
    .word 0xFFFF0000
data_1EC:
    .word 0x0089008C
    .word 0x00900000
data_1F4:
    .word 0x00000000
    .word 0x3D4CCCCD  # 0.05f
    .word 0x3CF5C28F  # 0.03f
    .word 0x3F333333  # 0.7f
    .word 0x3F2E147B  # 0.68f
    .word 0x3F866666  # 1.05f
data_20C:
    .word 0x067A067B
    .word 0x067C0000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000

dll_bss
bss_0: .space 0x38
bss_38: .space 0x28
