# DLL 224 (id 0x800F): RopeBaddie (objects: RopeBaddie)
# text 0x22E0, rodata 0x50, data 0xA0, bss 0x40
.include "dll.inc"

dll_header 7, 1, 1
dll_ctor   RopeBaddie_ctor
dll_dtor   RopeBaddie_dtor
dll_export RopeBaddie_setup  # 0
dll_export RopeBaddie_control  # 1
dll_export RopeBaddie_update  # 2
dll_export RopeBaddie_print  # 3
dll_export RopeBaddie_free  # 4
dll_export RopeBaddie_getModelFlags  # 5
dll_export RopeBaddie_getStateSize  # 6
dll_header_end

dll_got
got_import gDLL_baddiecontrol, 0x10
got_import gDLL_objfsa, 0x14
got_import gDLL_gameplay, 0x18
got_import objDrawModel, 0x1C
got_import gDLL_partpoints, 0x20
got_import objFreeObjectType, 0x24
got_import objGetPlayer, 0x28
got_import objGetGroup, 0x2C
got_import mathRnd, 0x30
got_import sqrtf, 0x34
got_import arctan2f, 0x38
got_import gDLL_amsfx, 0x3C
got_import objSetAnim, 0x40
got_import hitAddExtraObject, 0x44
got_import D_8008C958, 0x48
got_import objHitsOff, 0x4C
got_import objFreeObject, 0x50
got_import bitTableSet, 0x54
dll_gp_relocs
    .word RopeBaddie_initStates
    .word RopeBaddie_ctor
    .word RopeBaddie_setup
    .word RopeBaddie_control
    .word RopeBaddie_update
    .word RopeBaddie_print
    .word RopeBaddie_free
    .word RopeBaddie_updateCommon
    .word RopeBaddie_checkTargetLost
    .word RopeBaddie_lookForTarget
    .word RopeBaddie_findRope
    .word RopeBaddie_attachToRope
    .word RopeBaddie_getRopeSlope
    .word RopeBaddie_clampToRope
    .word RopeBaddie_playHurtSound
    .word RopeBaddie_playStepSound
    .word RopeBaddie_moveStatePatrol
    .word RopeBaddie_moveStateApproach
    .word RopeBaddie_moveStateTurn
    .word RopeBaddie_moveStateAfterTurn
    .word RopeBaddie_moveStateToWait
    .word RopeBaddie_moveStateWait
    .word RopeBaddie_moveStateAttack
    .word RopeBaddie_moveStateHurt
    .word RopeBaddie_moveStateDie
    .word RopeBaddie_moveStateAppear
    .word RopeBaddie_statePatrol
    .word RopeBaddie_stateAppear
    .word RopeBaddie_stateFight
    .word RopeBaddie_stateDie
    .word RopeBaddie_stateDead
dll_data_relocs
dll_got_end

dll_text

# fills the tables of 10 move states and 6 logic states
glabel RopeBaddie_initStates
/* 0000 */ lui    $gp, 0x0
/* 0004 */ ori    $gp, $gp, 0x0
/* 0008 */ nop
/* 000C */ lw     $v0, GOT_bss($gp)
/* 0010 */ lw     $v1, GOT_bss($gp)
/* 0014 */ addiu  $v0, $v0, %lo(bss_0)
/* 0018 */ addiu  $v1, $v1, %lo(bss_28)
/* 001C */ lw     $t6, GOT_text($gp)
/* 0020 */ lw     $t7, GOT_text($gp)
/* 0024 */ lw     $t8, GOT_text($gp)
/* 0028 */ lw     $t9, GOT_text($gp)
/* 002C */ lw     $t0, GOT_text($gp)
/* 0030 */ lw     $t1, GOT_text($gp)
/* 0034 */ addiu  $t6, $t6, %lo(RopeBaddie_moveStatePatrol)
/* 0038 */ addiu  $t7, $t7, %lo(RopeBaddie_moveStateApproach)
/* 003C */ addiu  $t8, $t8, %lo(RopeBaddie_moveStateTurn)
/* 0040 */ addiu  $t9, $t9, %lo(RopeBaddie_moveStateAfterTurn)
/* 0044 */ addiu  $t0, $t0, %lo(RopeBaddie_moveStateToWait)
/* 0048 */ addiu  $t1, $t1, %lo(RopeBaddie_moveStateWait)
/* 004C */ sw     $t6, 0x0($v0)
/* 0050 */ sw     $t7, 0x4($v0)
/* 0054 */ sw     $t8, 0x8($v0)
/* 0058 */ sw     $t9, 0xC($v0)
/* 005C */ sw     $t0, 0x10($v0)
/* 0060 */ sw     $t1, 0x14($v0)
/* 0064 */ lw     $t2, GOT_text($gp)
/* 0068 */ lw     $t3, GOT_text($gp)
/* 006C */ lw     $t4, GOT_text($gp)
/* 0070 */ lw     $t5, GOT_text($gp)
/* 0074 */ lw     $t6, GOT_text($gp)
/* 0078 */ lw     $t7, GOT_text($gp)
/* 007C */ lw     $t8, GOT_text($gp)
/* 0080 */ lw     $t9, GOT_text($gp)
/* 0084 */ lw     $t0, GOT_text($gp)
/* 0088 */ lw     $t1, GOT_text($gp)
/* 008C */ addiu  $t2, $t2, %lo(RopeBaddie_moveStateAttack)
/* 0090 */ addiu  $t3, $t3, %lo(RopeBaddie_moveStateHurt)
/* 0094 */ addiu  $t4, $t4, %lo(RopeBaddie_moveStateDie)
/* 0098 */ addiu  $t5, $t5, %lo(RopeBaddie_moveStateAppear)
/* 009C */ addiu  $t6, $t6, %lo(RopeBaddie_statePatrol)
/* 00A0 */ addiu  $t7, $t7, %lo(RopeBaddie_stateAppear)
/* 00A4 */ addiu  $t8, $t8, %lo(RopeBaddie_stateFight)
/* 00A8 */ addiu  $t9, $t9, %lo(RopeBaddie_stateHurt)
/* 00AC */ addiu  $t0, $t0, %lo(RopeBaddie_stateDie)
/* 00B0 */ addiu  $t1, $t1, %lo(RopeBaddie_stateDead)
/* 00B4 */ sw     $t2, 0x18($v0)
/* 00B8 */ sw     $t3, 0x1C($v0)
/* 00BC */ sw     $t4, 0x20($v0)
/* 00C0 */ sw     $t5, 0x24($v0)
/* 00C4 */ sw     $t6, 0x0($v1)
/* 00C8 */ sw     $t7, 0x4($v1)
/* 00CC */ sw     $t8, 0x8($v1)
/* 00D0 */ sw     $t9, 0xC($v1)
/* 00D4 */ sw     $t0, 0x10($v1)
/* 00D8 */ sw     $t1, 0x14($v1)
/* 00DC */ jr     $ra
/* 00E0 */ nop

glabel RopeBaddie_ctor
/* 00E4 */ lui    $gp, 0x0
/* 00E8 */ ori    $gp, $gp, 0x0
/* 00EC */ nop
/* 00F0 */ addiu  $sp, $sp, -0x20
/* 00F4 */ sw     $ra, 0x1C($sp)
/* 00F8 */ sw     $gp, 0x18($sp)
/* 00FC */ sw     $a0, 0x20($sp)
/* 0100 */ lw     $t9, GOT_text($gp)
/* 0104 */ addiu  $t9, $t9, %lo(RopeBaddie_initStates)
/* 0108 */ jalr   $t9
/* 010C */ nop
/* 0110 */ lw     $gp, 0x18($sp)
/* 0114 */ lw     $ra, 0x1C($sp)
/* 0118 */ addiu  $sp, $sp, 0x20
/* 011C */ jr     $ra
/* 0120 */ nop

glabel RopeBaddie_dtor
/* 0124 */ sw     $a0, 0x0($sp)
/* 0128 */ jr     $ra
/* 012C */ nop

# export 0
glabel RopeBaddie_setup
/* 0130 */ lui    $gp, 0x0
/* 0134 */ ori    $gp, $gp, 0x0
/* 0138 */ nop
/* 013C */ addiu  $sp, $sp, -0x30
/* 0140 */ sw     $ra, 0x2C($sp)
/* 0144 */ sw     $gp, 0x28($sp)
/* 0148 */ sw     $s0, 0x24($sp)
/* 014C */ lw     $s0, 0xB8($a0)
/* 0150 */ beqz   $a2, .L15C
/* 0154 */ addiu  $v0, $zero, 0x2
/* 0158 */ addiu  $v0, $zero, 0x3
.L15C:
/* 015C */ lw     $t6, GOT_gDLL_baddiecontrol($gp)
/* 0160 */ lui    $at, 0x41A0
/* 0164 */ mtc1   $at, $f4
/* 0168 */ lw     $t6, 0x0($t6)
/* 016C */ sw     $zero, 0x10($sp)
/* 0170 */ sw     $zero, 0x14($sp)
/* 0174 */ sw     $v0, 0x18($sp)
/* 0178 */ sw     $a0, 0x30($sp)
/* 017C */ swc1   $f4, 0x1C($sp)
/* 0180 */ lw     $t7, 0x0($t6)
/* 0184 */ or     $a2, $s0, $zero
/* 0188 */ or     $a3, $zero, $zero
/* 018C */ lw     $t9, 0x58($t7)  # gDLL_baddiecontrol[21]
/* 0190 */ jalr   $t9
/* 0194 */ nop
/* 0198 */ lw     $gp, 0x28($sp)
/* 019C */ lw     $a0, 0x30($sp)
/* 01A0 */ or     $a1, $s0, $zero
/* 01A4 */ lw     $t8, GOT_text($gp)
/* 01A8 */ lw     $t0, GOT_gDLL_objfsa($gp)
/* 01AC */ or     $a2, $zero, $zero
/* 01B0 */ addiu  $t8, $t8, %lo(RopeBaddie_emptySeqCallback)
/* 01B4 */ sw     $t8, 0xBC($a0)
/* 01B8 */ lw     $t0, 0x0($t0)
/* 01BC */ lw     $t1, 0x0($t0)
/* 01C0 */ lw     $t9, 0x14($t1)  # gDLL_objfsa[4]
/* 01C4 */ jalr   $t9
/* 01C8 */ nop
/* 01CC */ mtc1   $zero, $f6
/* 01D0 */ lw     $v0, 0x3F4($s0)
/* 01D4 */ lw     $gp, 0x28($sp)
/* 01D8 */ sh     $zero, 0x268($s0)
/* 01DC */ swc1   $f6, 0x278($s0)
/* 01E0 */ sw     $zero, 0x34($v0)
/* 01E4 */ lw     $ra, 0x2C($sp)
/* 01E8 */ lw     $s0, 0x24($sp)
/* 01EC */ addiu  $sp, $sp, 0x30
/* 01F0 */ jr     $ra
/* 01F4 */ nop

# export 1
glabel RopeBaddie_control
/* 01F8 */ lui    $gp, 0x0
/* 01FC */ ori    $gp, $gp, 0x0
/* 0200 */ nop
/* 0204 */ addiu  $sp, $sp, -0x48
/* 0208 */ sw     $s1, 0x2C($sp)
/* 020C */ or     $s1, $a0, $zero
/* 0210 */ sw     $ra, 0x34($sp)
/* 0214 */ sw     $gp, 0x30($sp)
/* 0218 */ sw     $s0, 0x28($sp)
/* 021C */ lw     $t6, 0xDC($s1)
/* 0220 */ lw     $s0, 0xB8($s1)
/* 0224 */ lw     $a1, 0x4C($s1)
/* 0228 */ beqz   $t6, .L2BC
/* 022C */ lw     $v0, 0x3F4($s0)
/* 0230 */ lw     $t7, GOT_gDLL_gameplay($gp)
/* 0234 */ lw     $a0, 0x14($a1)
/* 0238 */ sw     $a1, 0x3C($sp)
/* 023C */ lw     $t7, 0x0($t7)
/* 0240 */ lw     $t8, 0x0($t7)
/* 0244 */ lw     $t9, 0x68($t8)  # gDLL_gameplay[25]
/* 0248 */ jalr   $t9
/* 024C */ nop
/* 0250 */ lw     $gp, 0x30($sp)
/* 0254 */ beqz   $v0, .L3DC
/* 0258 */ lw     $a1, 0x3C($sp)
/* 025C */ lw     $t3, GOT_gDLL_baddiecontrol($gp)
/* 0260 */ lui    $at, 0x41A0
/* 0264 */ mtc1   $at, $f4
/* 0268 */ lw     $t3, 0x0($t3)
/* 026C */ addiu  $t0, $zero, 0x6
/* 0270 */ addiu  $t1, $zero, 0x10E
/* 0274 */ addiu  $t2, $zero, 0x36
/* 0278 */ sw     $t2, 0x18($sp)
/* 027C */ sw     $t1, 0x14($sp)
/* 0280 */ sw     $t0, 0x10($sp)
/* 0284 */ swc1   $f4, 0x1C($sp)
/* 0288 */ lw     $t4, 0x0($t3)
/* 028C */ or     $a0, $s1, $zero
/* 0290 */ or     $a2, $s0, $zero
/* 0294 */ lw     $t9, 0x58($t4)  # gDLL_baddiecontrol[21]
/* 0298 */ addiu  $a3, $zero, 0xA
/* 029C */ jalr   $t9
/* 02A0 */ nop
/* 02A4 */ lw     $gp, 0x30($sp)
/* 02A8 */ addiu  $v0, $zero, 0x1
/* 02AC */ sh     $v0, 0x268($s0)
/* 02B0 */ sb     $v0, 0x273($s0)
/* 02B4 */ b      .L3DC
/* 02B8 */ sb     $zero, 0x36($s1)
.L2BC:
/* 02BC */ lw     $t5, 0x34($v0)
/* 02C0 */ lui    $at, 0x3F80
/* 02C4 */ beqz   $t5, .L3C4
/* 02C8 */ nop
/* 02CC */ lw     $t8, GOT_gDLL_objfsa($gp)
/* 02D0 */ lw     $t6, GOT_bss($gp)
/* 02D4 */ lw     $t7, GOT_bss($gp)
/* 02D8 */ lw     $t8, 0x0($t8)
/* 02DC */ addiu  $t6, $t6, %lo(bss_0)
/* 02E0 */ addiu  $t7, $t7, %lo(bss_28)
/* 02E4 */ sw     $t7, 0x14($sp)
/* 02E8 */ sw     $t6, 0x10($sp)
/* 02EC */ sw     $v0, 0x40($sp)
/* 02F0 */ lw     $t0, 0x0($t8)
/* 02F4 */ mtc1   $at, $f0
/* 02F8 */ or     $a0, $s1, $zero
/* 02FC */ lw     $t9, 0x8($t0)  # gDLL_objfsa[1]
/* 0300 */ mfc1   $a2, $f0
/* 0304 */ mfc1   $a3, $f0
/* 0308 */ jalr   $t9
/* 030C */ or     $a1, $s0, $zero
/* 0310 */ lw     $v0, 0x40($sp)
/* 0314 */ addiu  $t1, $s1, 0x14
/* 0318 */ lw     $gp, 0x30($sp)
/* 031C */ lw     $a0, 0x38($v0)
/* 0320 */ lw     $a1, 0x48($v0)
/* 0324 */ sw     $t1, 0x10($sp)
/* 0328 */ lw     $t2, 0x68($a0)
/* 032C */ addiu  $a2, $s1, 0xC
/* 0330 */ addiu  $a3, $s1, 0x10
/* 0334 */ lw     $t3, 0x0($t2)
/* 0338 */ lw     $t9, 0x24($t3)
/* 033C */ jalr   $t9
/* 0340 */ nop
/* 0344 */ lw     $gp, 0x30($sp)
/* 0348 */ or     $a0, $s1, $zero
/* 034C */ or     $a1, $s0, $zero
/* 0350 */ lw     $t9, GOT_text($gp)
/* 0354 */ or     $a2, $s0, $zero
/* 0358 */ addiu  $t9, $t9, %lo(RopeBaddie_updateCommon)
/* 035C */ jalr   $t9
/* 0360 */ nop
/* 0364 */ lw     $t4, 0x2C8($s0)
/* 0368 */ lw     $gp, 0x30($sp)
/* 036C */ or     $a0, $s1, $zero
/* 0370 */ bnez   $t4, .L384
/* 0374 */ nop
/* 0378 */ lb     $t5, 0x348($s0)
/* 037C */ bnez   $t5, .L3A4
/* 0380 */ nop
.L384:
/* 0384 */ lw     $t9, GOT_text($gp)
/* 0388 */ or     $a1, $zero, $zero
/* 038C */ or     $a2, $s0, $zero
/* 0390 */ addiu  $t9, $t9, %lo(RopeBaddie_checkTargetLost)
/* 0394 */ jalr   $t9
/* 0398 */ or     $a3, $s0, $zero
/* 039C */ b      .L3DC
/* 03A0 */ lw     $gp, 0x30($sp)
.L3A4:
/* 03A4 */ lw     $t9, GOT_text($gp)
/* 03A8 */ or     $a0, $s1, $zero
/* 03AC */ or     $a1, $s0, $zero
/* 03B0 */ addiu  $t9, $t9, %lo(RopeBaddie_lookForTarget)
/* 03B4 */ jalr   $t9
/* 03B8 */ or     $a2, $s0, $zero
/* 03BC */ b      .L3DC
/* 03C0 */ lw     $gp, 0x30($sp)
.L3C4:
/* 03C4 */ lw     $t9, GOT_text($gp)
/* 03C8 */ or     $a0, $s1, $zero
/* 03CC */ addiu  $t9, $t9, %lo(RopeBaddie_findRope)
/* 03D0 */ jalr   $t9
/* 03D4 */ nop
/* 03D8 */ lw     $gp, 0x30($sp)
.L3DC:
/* 03DC */ lw     $ra, 0x34($sp)
/* 03E0 */ lw     $s0, 0x28($sp)
/* 03E4 */ lw     $s1, 0x2C($sp)
/* 03E8 */ jr     $ra
/* 03EC */ addiu  $sp, $sp, 0x48

# export 2
glabel RopeBaddie_update
/* 03F0 */ lui    $gp, 0x0
/* 03F4 */ ori    $gp, $gp, 0x0
/* 03F8 */ nop
/* 03FC */ addiu  $sp, $sp, -0x20
/* 0400 */ sw     $ra, 0x1C($sp)
/* 0404 */ sw     $gp, 0x18($sp)
/* 0408 */ lw     $t6, GOT_gDLL_objfsa($gp)
/* 040C */ lw     $a2, GOT_bss($gp)
/* 0410 */ lw     $a1, 0xB8($a0)
/* 0414 */ lw     $t6, 0x0($t6)
/* 0418 */ addiu  $a2, $a2, %lo(bss_0)
/* 041C */ lw     $t7, 0x0($t6)
/* 0420 */ lw     $t9, 0xC($t7)  # gDLL_objfsa[2]
/* 0424 */ jalr   $t9
/* 0428 */ nop
/* 042C */ lw     $gp, 0x18($sp)
/* 0430 */ lw     $ra, 0x1C($sp)
/* 0434 */ addiu  $sp, $sp, 0x20
/* 0438 */ jr     $ra
/* 043C */ nop

# export 3
glabel RopeBaddie_print
/* 0440 */ lui    $gp, 0x0
/* 0444 */ ori    $gp, $gp, 0x0
/* 0448 */ nop
/* 044C */ addiu  $sp, $sp, -0x40
/* 0450 */ sw     $s1, 0x24($sp)
/* 0454 */ or     $s1, $a0, $zero
/* 0458 */ sw     $ra, 0x2C($sp)
/* 045C */ sw     $gp, 0x28($sp)
/* 0460 */ sw     $s0, 0x20($sp)
/* 0464 */ lb     $t6, 0x57($sp)
/* 0468 */ lw     $s0, 0xB8($s1)
/* 046C */ beqz   $t6, .L5EC
/* 0470 */ lw     $v0, 0x3F4($s0)
/* 0474 */ lw     $t7, 0xDC($s1)
/* 0478 */ or     $a0, $s1, $zero
/* 047C */ lw     $t8, 0x50($sp)
/* 0480 */ bnez   $t7, .L5EC
/* 0484 */ lui    $at, 0x3F80
/* 0488 */ lw     $t9, GOT_objDrawModel($gp)
/* 048C */ mtc1   $at, $f4
/* 0490 */ sw     $t8, 0x10($sp)
/* 0494 */ sw     $v0, 0x38($sp)
/* 0498 */ jalr   $t9
/* 049C */ swc1   $f4, 0x14($sp)
/* 04A0 */ lw     $v0, 0x38($sp)
/* 04A4 */ mtc1   $zero, $f6
/* 04A8 */ lw     $gp, 0x28($sp)
/* 04AC */ lwc1   $f8, 0x50($v0)
/* 04B0 */ c.lt.s $f6, $f8
/* 04B4 */ nop
/* 04B8 */ bc1fl  .L4EC
/* 04BC */ lhu    $v0, 0x3B2($s0)
/* 04C0 */ lw     $t9, GOT_gDLL_partpoints($gp)
/* 04C4 */ or     $a0, $s1, $zero
/* 04C8 */ addiu  $a1, $zero, 0x52A
/* 04CC */ lw     $t9, 0x0($t9)
/* 04D0 */ or     $a2, $zero, $zero
/* 04D4 */ lw     $t0, 0x0($t9)
/* 04D8 */ lw     $t9, 0xC($t0)  # gDLL_partpoints[2]
/* 04DC */ jalr   $t9
/* 04E0 */ nop
/* 04E4 */ lw     $gp, 0x28($sp)
/* 04E8 */ lhu    $v0, 0x3B2($s0)
.L4EC:
/* 04EC */ andi   $t1, $v0, 0x60
/* 04F0 */ beqz   $t1, .L580
/* 04F4 */ andi   $t2, $v0, 0x20
/* 04F8 */ beqz   $t2, .L554
/* 04FC */ nop
/* 0500 */ lw     $t3, GOT_gDLL_partpoints($gp)
/* 0504 */ addiu  $a2, $s0, 0x3E8
/* 0508 */ sw     $a2, 0x34($sp)
/* 050C */ lw     $t3, 0x0($t3)
/* 0510 */ or     $a0, $s1, $zero
/* 0514 */ addiu  $a1, $zero, 0x330
/* 0518 */ lw     $t4, 0x0($t3)
/* 051C */ lw     $t9, 0xC($t4)  # gDLL_partpoints[2]
/* 0520 */ jalr   $t9
/* 0524 */ nop
/* 0528 */ lw     $gp, 0x28($sp)
/* 052C */ lw     $a2, 0x34($sp)
/* 0530 */ or     $a0, $s1, $zero
/* 0534 */ lw     $t5, GOT_gDLL_partpoints($gp)
/* 0538 */ addiu  $a1, $zero, 0x330
/* 053C */ lw     $t5, 0x0($t5)
/* 0540 */ lw     $t6, 0x0($t5)
/* 0544 */ lw     $t9, 0xC($t6)  # gDLL_partpoints[2]
/* 0548 */ jalr   $t9
/* 054C */ nop
/* 0550 */ lw     $gp, 0x28($sp)
.L554:
/* 0554 */ lw     $t7, GOT_gDLL_partpoints($gp)
/* 0558 */ or     $a0, $s1, $zero
/* 055C */ addiu  $a1, $zero, 0x32F
/* 0560 */ lw     $t7, 0x0($t7)
/* 0564 */ addiu  $a2, $s0, 0x3E8
/* 0568 */ lw     $t8, 0x0($t7)
/* 056C */ lw     $t9, 0xC($t8)  # gDLL_partpoints[2]
/* 0570 */ jalr   $t9
/* 0574 */ nop
/* 0578 */ lw     $gp, 0x28($sp)
/* 057C */ lhu    $v0, 0x3B2($s0)
.L580:
/* 0580 */ andi   $t0, $v0, 0x100
/* 0584 */ beql   $t0, $zero, .L5F0
/* 0588 */ lw     $ra, 0x2C($sp)
/* 058C */ lw     $t1, GOT_gDLL_partpoints($gp)
/* 0590 */ addiu  $a2, $s0, 0x3E8
/* 0594 */ sw     $a2, 0x34($sp)
/* 0598 */ lw     $t1, 0x0($t1)
/* 059C */ or     $a0, $s1, $zero
/* 05A0 */ addiu  $a1, $zero, 0x333
/* 05A4 */ lw     $t2, 0x0($t1)
/* 05A8 */ lw     $t9, 0xC($t2)  # gDLL_partpoints[2]
/* 05AC */ jalr   $t9
/* 05B0 */ nop
/* 05B4 */ lw     $gp, 0x28($sp)
/* 05B8 */ lw     $a2, 0x34($sp)
/* 05BC */ or     $a0, $s1, $zero
/* 05C0 */ lw     $t3, GOT_gDLL_partpoints($gp)
/* 05C4 */ addiu  $a1, $zero, 0x334
/* 05C8 */ lw     $t3, 0x0($t3)
/* 05CC */ lw     $t4, 0x0($t3)
/* 05D0 */ lw     $t9, 0xC($t4)  # gDLL_partpoints[2]
/* 05D4 */ jalr   $t9
/* 05D8 */ nop
/* 05DC */ lhu    $t5, 0x3B2($s0)
/* 05E0 */ lw     $gp, 0x28($sp)
/* 05E4 */ andi   $t6, $t5, 0xFEFF
/* 05E8 */ sh     $t6, 0x3B2($s0)
.L5EC:
/* 05EC */ lw     $ra, 0x2C($sp)
.L5F0:
/* 05F0 */ lw     $s0, 0x20($sp)
/* 05F4 */ lw     $s1, 0x24($sp)
/* 05F8 */ jr     $ra
/* 05FC */ addiu  $sp, $sp, 0x40

# export 4
glabel RopeBaddie_free
/* 0600 */ lui    $gp, 0x0
/* 0604 */ ori    $gp, $gp, 0x0
/* 0608 */ nop
/* 060C */ addiu  $sp, $sp, -0x28
/* 0610 */ sw     $ra, 0x1C($sp)
/* 0614 */ sw     $gp, 0x18($sp)
/* 0618 */ sw     $a1, 0x2C($sp)
/* 061C */ lw     $t9, GOT_objFreeObjectType($gp)
/* 0620 */ lw     $t6, 0xB8($a0)
/* 0624 */ sw     $a0, 0x28($sp)
/* 0628 */ addiu  $a1, $zero, 0x4
/* 062C */ jalr   $t9
/* 0630 */ sw     $t6, 0x24($sp)
/* 0634 */ lw     $gp, 0x18($sp)
/* 0638 */ lw     $a0, 0x28($sp)
/* 063C */ lw     $a1, 0x24($sp)
/* 0640 */ lw     $t7, GOT_gDLL_baddiecontrol($gp)
/* 0644 */ or     $a2, $zero, $zero
/* 0648 */ lw     $t7, 0x0($t7)
/* 064C */ lw     $t8, 0x0($t7)
/* 0650 */ lw     $t9, 0x40($t8)  # gDLL_baddiecontrol[15]
/* 0654 */ jalr   $t9
/* 0658 */ nop
/* 065C */ lw     $gp, 0x18($sp)
/* 0660 */ lw     $ra, 0x1C($sp)
/* 0664 */ addiu  $sp, $sp, 0x28
/* 0668 */ jr     $ra
/* 066C */ nop

# export 5
glabel RopeBaddie_getModelFlags
/* 0670 */ sw     $a0, 0x0($sp)
/* 0674 */ addiu  $v0, $zero, 0x59
/* 0678 */ jr     $ra
/* 067C */ nop

# export 6
glabel RopeBaddie_getStateSize
/* 0680 */ sw     $a0, 0x0($sp)
/* 0684 */ sw     $a1, 0x4($sp)
/* 0688 */ addiu  $v0, $zero, 0x458
/* 068C */ jr     $ra
/* 0690 */ nop

# messages and hits; hit type 15 makes the player its target
glabel RopeBaddie_updateCommon
/* 0694 */ lui    $gp, 0x0
/* 0698 */ ori    $gp, $gp, 0x0
/* 069C */ nop
/* 06A0 */ addiu  $sp, $sp, -0x40
/* 06A4 */ sw     $s0, 0x2C($sp)
/* 06A8 */ or     $s0, $a1, $zero
/* 06AC */ sw     $ra, 0x34($sp)
/* 06B0 */ sw     $gp, 0x30($sp)
/* 06B4 */ sw     $a0, 0x40($sp)
/* 06B8 */ sw     $a2, 0x48($sp)
/* 06BC */ lw     $t7, GOT_gDLL_baddiecontrol($gp)
/* 06C0 */ lh     $a3, 0x39E($s0)
/* 06C4 */ addiu  $a2, $s0, 0x34C
/* 06C8 */ lw     $t7, 0x0($t7)
/* 06CC */ addiu  $t6, $s0, 0x3B4
/* 06D0 */ sw     $t6, 0x10($sp)
/* 06D4 */ sw     $a2, 0x38($sp)
/* 06D8 */ sw     $zero, 0x1C($sp)
/* 06DC */ sw     $zero, 0x18($sp)
/* 06E0 */ sw     $zero, 0x14($sp)
/* 06E4 */ lw     $t8, 0x0($t7)
/* 06E8 */ lw     $a0, 0x40($sp)
/* 06EC */ lw     $a1, 0x48($sp)
/* 06F0 */ lw     $t9, 0x54($t8)  # gDLL_baddiecontrol[20]
/* 06F4 */ jalr   $t9
/* 06F8 */ nop
/* 06FC */ lw     $gp, 0x30($sp)
/* 0700 */ lh     $a3, 0x39E($s0)
/* 0704 */ addiu  $t2, $zero, 0x3
/* 0708 */ lw     $t4, GOT_gDLL_baddiecontrol($gp)
/* 070C */ lw     $t0, GOT_data($gp)
/* 0710 */ lw     $t1, GOT_data($gp)
/* 0714 */ lw     $t4, 0x0($t4)
/* 0718 */ addiu  $t3, $s0, 0x3A8
/* 071C */ addiu  $t0, $t0, %lo(data_0)
/* 0720 */ addiu  $t1, $t1, %lo(data_70)
/* 0724 */ sw     $t1, 0x14($sp)
/* 0728 */ sw     $t0, 0x10($sp)
/* 072C */ sw     $t3, 0x1C($sp)
/* 0730 */ sw     $t2, 0x18($sp)
/* 0734 */ sw     $zero, 0x20($sp)
/* 0738 */ lw     $t5, 0x0($t4)
/* 073C */ lw     $a2, 0x38($sp)
/* 0740 */ lw     $a0, 0x40($sp)
/* 0744 */ lw     $t9, 0x50($t5)  # gDLL_baddiecontrol[19]
/* 0748 */ lw     $a1, 0x48($sp)
/* 074C */ jalr   $t9
/* 0750 */ nop
/* 0754 */ addiu  $at, $zero, 0xF
/* 0758 */ bne    $v0, $at, .L780
/* 075C */ lw     $gp, 0x30($sp)
/* 0760 */ addiu  $t6, $zero, 0x2
/* 0764 */ sb     $t6, 0x3B4($s0)
/* 0768 */ lw     $t9, GOT_objGetPlayer($gp)
/* 076C */ jalr   $t9
/* 0770 */ nop
/* 0774 */ lw     $t7, 0x48($sp)
/* 0778 */ lw     $gp, 0x30($sp)
/* 077C */ sw     $v0, 0x2C8($t7)
.L780:
/* 0780 */ lw     $ra, 0x34($sp)
/* 0784 */ lw     $s0, 0x2C($sp)
/* 0788 */ addiu  $sp, $sp, 0x40
/* 078C */ jr     $ra
/* 0790 */ nop

# with a target: hits on, forgets the target if it is lost
glabel RopeBaddie_checkTargetLost
/* 0794 */ lui    $gp, 0x0
/* 0798 */ ori    $gp, $gp, 0x0
/* 079C */ nop
/* 07A0 */ addiu  $sp, $sp, -0x20
/* 07A4 */ sw     $ra, 0x1C($sp)
/* 07A8 */ sw     $gp, 0x18($sp)
/* 07AC */ sw     $a1, 0x24($sp)
/* 07B0 */ sw     $a2, 0x28($sp)
/* 07B4 */ sw     $a3, 0x2C($sp)
/* 07B8 */ lw     $v0, 0x54($a0)
/* 07BC */ lui    $at, 0x4F80
/* 07C0 */ lh     $t6, 0x58($v0)
/* 07C4 */ ori    $t7, $t6, 0x1
/* 07C8 */ sh     $t7, 0x58($v0)
/* 07CC */ lw     $t8, 0x28($sp)
/* 07D0 */ lw     $a1, 0x2C($sp)
/* 07D4 */ lhu    $t9, 0x3E2($t8)
/* 07D8 */ mtc1   $t9, $f4
/* 07DC */ bgez   $t9, .L7F0
/* 07E0 */ cvt.s.w $f4, $f4
/* 07E4 */ mtc1   $at, $f6
/* 07E8 */ nop
/* 07EC */ add.s  $f4, $f4, $f6
.L7F0:
/* 07F0 */ lw     $t0, GOT_gDLL_baddiecontrol($gp)
/* 07F4 */ mfc1   $a2, $f4
/* 07F8 */ addiu  $a3, $zero, 0x1
/* 07FC */ lw     $t0, 0x0($t0)
/* 0800 */ lw     $t1, 0x0($t0)
/* 0804 */ lw     $t9, 0x44($t1)  # gDLL_baddiecontrol[16]
/* 0808 */ jalr   $t9
/* 080C */ nop
/* 0810 */ beqz   $v0, .L820
/* 0814 */ lw     $gp, 0x18($sp)
/* 0818 */ lw     $t2, 0x2C($sp)
/* 081C */ sw     $zero, 0x2C8($t2)
.L820:
/* 0820 */ lw     $ra, 0x1C($sp)
/* 0824 */ addiu  $sp, $sp, 0x20
/* 0828 */ jr     $ra
/* 082C */ nop

# without a target: hits off, takes a target in range
glabel RopeBaddie_lookForTarget
/* 0830 */ lui    $gp, 0x0
/* 0834 */ ori    $gp, $gp, 0x0
/* 0838 */ nop
/* 083C */ addiu  $sp, $sp, -0x20
/* 0840 */ sw     $ra, 0x1C($sp)
/* 0844 */ sw     $gp, 0x18($sp)
/* 0848 */ sw     $a1, 0x24($sp)
/* 084C */ sw     $a2, 0x28($sp)
/* 0850 */ lw     $v0, 0x54($a0)
/* 0854 */ lui    $at, 0x4F80
/* 0858 */ lh     $t6, 0x58($v0)
/* 085C */ andi   $t7, $t6, 0xFFFE
/* 0860 */ sh     $t7, 0x58($v0)
/* 0864 */ lw     $t8, 0x24($sp)
/* 0868 */ lw     $a1, 0x28($sp)
/* 086C */ lhu    $t9, 0x3E2($t8)
/* 0870 */ mtc1   $t9, $f4
/* 0874 */ bgez   $t9, .L888
/* 0878 */ cvt.s.w $f4, $f4
/* 087C */ mtc1   $at, $f6
/* 0880 */ nop
/* 0884 */ add.s  $f4, $f4, $f6
.L888:
/* 0888 */ lw     $t0, GOT_gDLL_baddiecontrol($gp)
/* 088C */ mfc1   $a2, $f4
/* 0890 */ ori    $a3, $zero, 0x8000
/* 0894 */ lw     $t0, 0x0($t0)
/* 0898 */ lw     $t1, 0x0($t0)
/* 089C */ lw     $t9, 0x48($t1)  # gDLL_baddiecontrol[17]
/* 08A0 */ jalr   $t9
/* 08A4 */ nop
/* 08A8 */ lw     $gp, 0x18($sp)
/* 08AC */ beqz   $v0, .L8BC
/* 08B0 */ lw     $v1, 0x28($sp)
/* 08B4 */ sw     $v0, 0x2C8($v1)
/* 08B8 */ sb     $zero, 0x33D($v1)
.L8BC:
/* 08BC */ lw     $ra, 0x1C($sp)
/* 08C0 */ addiu  $sp, $sp, 0x20
/* 08C4 */ jr     $ra
/* 08C8 */ nop

# takes the nearest rope (group 0x19) within 200, gets on it and picks a place to walk to
glabel RopeBaddie_findRope
/* 08CC */ lui    $gp, 0x0
/* 08D0 */ ori    $gp, $gp, 0x0
/* 08D4 */ nop
/* 08D8 */ addiu  $sp, $sp, -0x70
/* 08DC */ sw     $s3, 0x30($sp)
/* 08E0 */ or     $s3, $a0, $zero
/* 08E4 */ sw     $ra, 0x44($sp)
/* 08E8 */ sw     $gp, 0x40($sp)
/* 08EC */ sw     $s6, 0x3C($sp)
/* 08F0 */ sw     $s5, 0x38($sp)
/* 08F4 */ sw     $s4, 0x34($sp)
/* 08F8 */ sw     $s2, 0x2C($sp)
/* 08FC */ sw     $s1, 0x28($sp)
/* 0900 */ sw     $s0, 0x24($sp)
/* 0904 */ lw     $t9, GOT_objGetGroup($gp)
/* 0908 */ lw     $s0, 0xB8($s3)
/* 090C */ addiu  $a0, $zero, 0x19
/* 0910 */ jalr   $t9
/* 0914 */ addiu  $a1, $sp, 0x5C
/* 0918 */ lw     $t6, 0x5C($sp)
/* 091C */ lw     $gp, 0x40($sp)
/* 0920 */ lui    $at, 0x4348
/* 0924 */ beql   $t6, $zero, .LAC0
/* 0928 */ lw     $ra, 0x44($sp)
/* 092C */ lw     $s1, 0x3F4($s0)
/* 0930 */ mtc1   $at, $f4
/* 0934 */ or     $s0, $v0, $zero
/* 0938 */ sw     $zero, 0x34($s1)
/* 093C */ swc1   $f4, 0x3C($s1)
/* 0940 */ lw     $t7, 0x5C($sp)
/* 0944 */ or     $s2, $zero, $zero
/* 0948 */ addiu  $s6, $sp, 0x53
/* 094C */ blez   $t7, .L9D8
/* 0950 */ addiu  $s5, $sp, 0x54
/* 0954 */ addiu  $s4, $sp, 0x58
/* 0958 */ lw     $a0, 0x0($s0)
.L95C:
/* 095C */ lw     $a1, 0xC($s3)
/* 0960 */ lw     $a2, 0x10($s3)
/* 0964 */ lw     $a3, 0x14($s3)
/* 0968 */ sw     $s6, 0x18($sp)
/* 096C */ sw     $s5, 0x14($sp)
/* 0970 */ sw     $s4, 0x10($sp)
/* 0974 */ lw     $t8, 0x68($a0)
/* 0978 */ lw     $t9, 0x0($t8)
/* 097C */ lw     $t9, 0x30($t9)
/* 0980 */ jalr   $t9
/* 0984 */ nop
/* 0988 */ beqz   $v0, .L9C0
/* 098C */ lw     $gp, 0x40($sp)
/* 0990 */ lwc1   $f6, 0x58($sp)
/* 0994 */ lwc1   $f8, 0x3C($s1)
/* 0998 */ c.lt.s $f6, $f8
/* 099C */ nop
/* 09A0 */ bc1fl  .L9C4
/* 09A4 */ lw     $t1, 0x5C($sp)
/* 09A8 */ lw     $t0, 0x0($s0)
/* 09AC */ sw     $t0, 0x34($s1)
/* 09B0 */ lwc1   $f10, 0x58($sp)
/* 09B4 */ swc1   $f10, 0x3C($s1)
/* 09B8 */ lwc1   $f16, 0x54($sp)
/* 09BC */ swc1   $f16, 0x40($s1)
.L9C0:
/* 09C0 */ lw     $t1, 0x5C($sp)
.L9C4:
/* 09C4 */ addiu  $s2, $s2, 0x1
/* 09C8 */ addiu  $s0, $s0, 0x4
/* 09CC */ slt    $at, $s2, $t1
/* 09D0 */ bnel   $at, $zero, .L95C
/* 09D4 */ lw     $a0, 0x0($s0)
.L9D8:
/* 09D8 */ lw     $v0, 0x34($s1)
/* 09DC */ or     $a0, $s3, $zero
/* 09E0 */ or     $a1, $s1, $zero
/* 09E4 */ beql   $v0, $zero, .LAC0
/* 09E8 */ lw     $ra, 0x44($sp)
/* 09EC */ lw     $t9, GOT_text($gp)
/* 09F0 */ lwc1   $f18, 0x40($s1)
/* 09F4 */ sw     $v0, 0x38($s1)
/* 09F8 */ addiu  $t9, $t9, %lo(RopeBaddie_attachToRope)
/* 09FC */ jalr   $t9
/* 0A00 */ swc1   $f18, 0x48($s1)
/* 0A04 */ lb     $v1, 0x45($s1)
/* 0A08 */ lh     $t3, 0x58($s1)
/* 0A0C */ lw     $gp, 0x40($sp)
/* 0A10 */ sltiu  $t2, $v1, 0x1
/* 0A14 */ sll    $t4, $t2, 15
/* 0A18 */ addu   $t5, $t3, $t4
/* 0A1C */ sh     $t5, 0x0($s3)
/* 0A20 */ lw     $t9, GOT_mathRnd($gp)
/* 0A24 */ addiu  $a0, $zero, 0xA
/* 0A28 */ addiu  $a1, $zero, 0x3C
/* 0A2C */ jalr   $t9
/* 0A30 */ nop
/* 0A34 */ mtc1   $v0, $f4
/* 0A38 */ lui    $at, 0x3F80
/* 0A3C */ mtc1   $at, $f2
/* 0A40 */ cvt.s.w $f6, $f4
/* 0A44 */ lui    $at, 0x4120
/* 0A48 */ mtc1   $at, $f8
/* 0A4C */ lb     $t6, 0x45($s1)
/* 0A50 */ lw     $gp, 0x40($sp)
/* 0A54 */ lui    $at, 0x40C0
/* 0A58 */ div.s  $f10, $f6, $f8
/* 0A5C */ sll    $t7, $t6, 1
/* 0A60 */ addiu  $t8, $t7, -0x1
/* 0A64 */ mtc1   $t8, $f16
/* 0A68 */ lwc1   $f6, 0x48($s1)
/* 0A6C */ cvt.s.w $f18, $f16
/* 0A70 */ mul.s  $f4, $f10, $f18
/* 0A74 */ sub.s  $f0, $f6, $f4
/* 0A78 */ c.lt.s $f2, $f0
/* 0A7C */ swc1   $f0, 0x54($s1)
/* 0A80 */ bc1fl  .LA98
/* 0A84 */ swc1   $f2, 0x54($s1)
/* 0A88 */ lwc1   $f8, 0x54($s1)
/* 0A8C */ b      .LA98
/* 0A90 */ swc1   $f8, 0x54($s1)
/* 0A94 */ swc1   $f2, 0x54($s1)
.LA98:
/* 0A98 */ mtc1   $at, $f2
/* 0A9C */ lwc1   $f0, 0x54($s1)
/* 0AA0 */ c.lt.s $f0, $f2
/* 0AA4 */ nop
/* 0AA8 */ bc1fl  .LABC
/* 0AAC */ swc1   $f2, 0x54($s1)
/* 0AB0 */ b      .LABC
/* 0AB4 */ swc1   $f0, 0x54($s1)
/* 0AB8 */ swc1   $f2, 0x54($s1)
.LABC:
/* 0ABC */ lw     $ra, 0x44($sp)
.LAC0:
/* 0AC0 */ lw     $s0, 0x24($sp)
/* 0AC4 */ lw     $s1, 0x28($sp)
/* 0AC8 */ lw     $s2, 0x2C($sp)
/* 0ACC */ lw     $s3, 0x30($sp)
/* 0AD0 */ lw     $s4, 0x34($sp)
/* 0AD4 */ lw     $s5, 0x38($sp)
/* 0AD8 */ lw     $s6, 0x3C($sp)
/* 0ADC */ jr     $ra
/* 0AE0 */ addiu  $sp, $sp, 0x70

# reads ends, height and direction of the rope and which way the enemy faces
glabel RopeBaddie_attachToRope
/* 0AE4 */ lui    $gp, 0x0
/* 0AE8 */ ori    $gp, $gp, 0x0
/* 0AEC */ nop
/* 0AF0 */ addiu  $sp, $sp, -0x28
/* 0AF4 */ sw     $s0, 0x1C($sp)
/* 0AF8 */ or     $s0, $a1, $zero
/* 0AFC */ sw     $ra, 0x24($sp)
/* 0B00 */ sw     $gp, 0x20($sp)
/* 0B04 */ sw     $a0, 0x28($sp)
/* 0B08 */ lw     $a0, 0x38($s0)
/* 0B0C */ addiu  $a1, $s0, 0xC
/* 0B10 */ lw     $t6, 0x68($a0)
/* 0B14 */ lw     $t7, 0x0($t6)
/* 0B18 */ lw     $t9, 0x20($t7)
/* 0B1C */ jalr   $t9
/* 0B20 */ nop
/* 0B24 */ lw     $a0, 0x38($s0)
/* 0B28 */ lw     $a1, 0x48($s0)
/* 0B2C */ addiu  $t8, $s0, 0x24
/* 0B30 */ sw     $t8, 0x10($sp)
/* 0B34 */ lw     $t0, 0x68($a0)
/* 0B38 */ lw     $gp, 0x20($sp)
/* 0B3C */ addiu  $a2, $s0, 0x1C
/* 0B40 */ lw     $t1, 0x0($t0)
/* 0B44 */ addiu  $a3, $s0, 0x20
/* 0B48 */ lw     $t9, 0x24($t1)
/* 0B4C */ jalr   $t9
/* 0B50 */ nop
/* 0B54 */ lw     $a0, 0x38($s0)
/* 0B58 */ lw     $gp, 0x20($sp)
/* 0B5C */ lw     $t2, 0x68($a0)
/* 0B60 */ lw     $t3, 0x0($t2)
/* 0B64 */ lw     $t9, 0x34($t3)
/* 0B68 */ jalr   $t9
/* 0B6C */ nop
/* 0B70 */ lw     $a0, 0x28($sp)
/* 0B74 */ lw     $gp, 0x20($sp)
/* 0B78 */ lwc1   $f4, 0x48($s0)
/* 0B7C */ lwc1   $f0, 0x20($s0)
/* 0B80 */ sh     $v0, 0x58($s0)
/* 0B84 */ sb     $zero, 0x46($s0)
/* 0B88 */ swc1   $f4, 0x4C($s0)
/* 0B8C */ swc1   $f0, 0x4($s0)
/* 0B90 */ lwc1   $f6, 0x10($a0)
/* 0B94 */ lh     $t5, 0x58($s0)
/* 0B98 */ ori    $at, $zero, 0x8001
/* 0B9C */ swc1   $f6, 0x8($s0)
/* 0BA0 */ lwc1   $f8, 0x8($s0)
/* 0BA4 */ andi   $t6, $t5, 0xFFFF
/* 0BA8 */ sub.s  $f10, $f0, $f8
/* 0BAC */ swc1   $f10, 0x0($s0)
/* 0BB0 */ lh     $t4, 0x0($a0)
/* 0BB4 */ subu   $v1, $t4, $t6
/* 0BB8 */ slt    $at, $v1, $at
/* 0BBC */ bnez   $at, .LBCC
/* 0BC0 */ lui    $at, 0xFFFF
/* 0BC4 */ ori    $at, $at, 0x1
/* 0BC8 */ addu   $v1, $v1, $at
.LBCC:
/* 0BCC */ slti   $at, $v1, -0x8000
/* 0BD0 */ beqz   $at, .LBDC
/* 0BD4 */ ori    $at, $zero, 0xFFFF
/* 0BD8 */ addu   $v1, $v1, $at
.LBDC:
/* 0BDC */ slti   $v0, $v1, 0x3FFD
/* 0BE0 */ xori   $v0, $v0, 0x1
/* 0BE4 */ sltiu  $a0, $v0, 0x1
/* 0BE8 */ beqz   $a0, .LBF8
/* 0BEC */ or     $v0, $zero, $zero
/* 0BF0 */ slti   $a0, $v1, -0x3FFC
/* 0BF4 */ sltiu  $a0, $a0, 0x1
.LBF8:
/* 0BF8 */ sb     $a0, 0x45($s0)
/* 0BFC */ lw     $ra, 0x24($sp)
/* 0C00 */ lw     $s0, 0x1C($sp)
/* 0C04 */ addiu  $sp, $sp, 0x28
/* 0C08 */ jr     $ra
/* 0C0C */ nop

# slope of the rope at its place, from two points close by; sign by its direction
glabel RopeBaddie_getRopeSlope
/* 0C10 */ lui    $gp, 0x0
/* 0C14 */ ori    $gp, $gp, 0x0
/* 0C18 */ nop
/* 0C1C */ addiu  $sp, $sp, -0x48
/* 0C20 */ sw     $s0, 0x1C($sp)
/* 0C24 */ or     $s0, $a0, $zero
/* 0C28 */ sw     $ra, 0x24($sp)
/* 0C2C */ sw     $gp, 0x20($sp)
/* 0C30 */ lw     $a0, 0x38($s0)
/* 0C34 */ lwc1   $f4, 0x48($s0)
/* 0C38 */ lw     $at, GOT_ro($gp)
/* 0C3C */ addiu  $t6, $sp, 0x38
/* 0C40 */ sw     $t6, 0x10($sp)
/* 0C44 */ lw     $t7, 0x68($a0)
/* 0C48 */ lwc1   $f6, %lo(ro_0)($at)
/* 0C4C */ addiu  $a2, $sp, 0x40
/* 0C50 */ lw     $t8, 0x0($t7)
/* 0C54 */ sub.s  $f8, $f4, $f6
/* 0C58 */ addiu  $a3, $sp, 0x3C
/* 0C5C */ lw     $t9, 0x24($t8)
/* 0C60 */ mfc1   $a1, $f8
/* 0C64 */ jalr   $t9
/* 0C68 */ nop
/* 0C6C */ lw     $gp, 0x20($sp)
/* 0C70 */ lw     $a0, 0x38($s0)
/* 0C74 */ lwc1   $f10, 0x48($s0)
/* 0C78 */ lw     $at, GOT_ro($gp)
/* 0C7C */ addiu  $t0, $sp, 0x2C
/* 0C80 */ sw     $t0, 0x10($sp)
/* 0C84 */ lw     $t1, 0x68($a0)
/* 0C88 */ lwc1   $f16, %lo(ro_4)($at)
/* 0C8C */ addiu  $a2, $sp, 0x34
/* 0C90 */ lw     $t2, 0x0($t1)
/* 0C94 */ add.s  $f18, $f10, $f16
/* 0C98 */ addiu  $a3, $sp, 0x30
/* 0C9C */ lw     $t9, 0x24($t2)
/* 0CA0 */ mfc1   $a1, $f18
/* 0CA4 */ jalr   $t9
/* 0CA8 */ nop
/* 0CAC */ lwc1   $f2, 0x40($sp)
/* 0CB0 */ lwc1   $f4, 0x34($sp)
/* 0CB4 */ lwc1   $f0, 0x38($sp)
/* 0CB8 */ lwc1   $f16, 0x2C($sp)
/* 0CBC */ sub.s  $f2, $f2, $f4
/* 0CC0 */ lw     $gp, 0x20($sp)
/* 0CC4 */ lwc1   $f6, 0x3C($sp)
/* 0CC8 */ sub.s  $f0, $f0, $f16
/* 0CCC */ mul.s  $f18, $f2, $f2
/* 0CD0 */ lwc1   $f8, 0x30($sp)
/* 0CD4 */ lw     $t9, GOT_sqrtf($gp)
/* 0CD8 */ mul.s  $f4, $f0, $f0
/* 0CDC */ swc1   $f0, 0x38($sp)
/* 0CE0 */ sub.s  $f10, $f6, $f8
/* 0CE4 */ swc1   $f2, 0x40($sp)
/* 0CE8 */ swc1   $f10, 0x3C($sp)
/* 0CEC */ jalr   $t9
/* 0CF0 */ add.s  $f12, $f18, $f4
/* 0CF4 */ lw     $gp, 0x20($sp)
/* 0CF8 */ lwc1   $f12, 0x3C($sp)
/* 0CFC */ mov.s  $f14, $f0
/* 0D00 */ lw     $t9, GOT_arctan2f($gp)
/* 0D04 */ swc1   $f0, 0x40($sp)
/* 0D08 */ jalr   $t9
/* 0D0C */ nop
/* 0D10 */ lb     $t5, 0x45($s0)
/* 0D14 */ sll    $t3, $v0, 16
/* 0D18 */ sra    $t4, $t3, 16
/* 0D1C */ sll    $t6, $t5, 1
/* 0D20 */ addiu  $t7, $t6, -0x1
/* 0D24 */ multu  $t4, $t7
/* 0D28 */ lw     $gp, 0x20($sp)
/* 0D2C */ lw     $ra, 0x24($sp)
/* 0D30 */ mflo   $v0
/* 0D34 */ sll    $t8, $v0, 16
/* 0D38 */ sra    $v0, $t8, 16
/* 0D3C */ lw     $s0, 0x1C($sp)
/* 0D40 */ jr     $ra
/* 0D44 */ addiu  $sp, $sp, 0x48

# keeps its place on the rope between 0.3 and 6.7; returns 1 at an end
glabel RopeBaddie_clampToRope
/* 0D48 */ lui    $gp, 0x0
/* 0D4C */ ori    $gp, $gp, 0x0
/* 0D50 */ nop
/* 0D54 */ lw     $at, GOT_ro($gp)
/* 0D58 */ addiu  $v0, $zero, 0x1
/* 0D5C */ lwc1   $f2, %lo(ro_8)($at)
/* 0D60 */ lwc1   $f0, 0x48($a0)
/* 0D64 */ c.lt.s $f0, $f2
/* 0D68 */ nop
/* 0D6C */ bc1f   .LD7C
/* 0D70 */ nop
/* 0D74 */ jr     $ra
/* 0D78 */ swc1   $f2, 0x48($a0)
.LD7C:
/* 0D7C */ lw     $at, GOT_ro($gp)
/* 0D80 */ or     $v0, $zero, $zero
/* 0D84 */ lwc1   $f2, %lo(ro_C)($at)
/* 0D88 */ c.lt.s $f2, $f0
/* 0D8C */ nop
/* 0D90 */ bc1f   .LDA4
/* 0D94 */ nop
/* 0D98 */ swc1   $f2, 0x48($a0)
/* 0D9C */ jr     $ra
/* 0DA0 */ addiu  $v0, $zero, 0x1
.LDA4:
/* 0DA4 */ jr     $ra
/* 0DA8 */ nop

# plays sound 0x482
glabel RopeBaddie_playHurtSound
/* 0DAC */ lui    $gp, 0x0
/* 0DB0 */ ori    $gp, $gp, 0x0
/* 0DB4 */ nop
/* 0DB8 */ addiu  $sp, $sp, -0x30
/* 0DBC */ sw     $ra, 0x2C($sp)
/* 0DC0 */ sw     $gp, 0x28($sp)
/* 0DC4 */ lw     $t6, GOT_gDLL_amsfx($gp)
/* 0DC8 */ sw     $zero, 0x10($sp)
/* 0DCC */ sw     $zero, 0x14($sp)
/* 0DD0 */ lw     $t6, 0x0($t6)
/* 0DD4 */ sw     $zero, 0x18($sp)
/* 0DD8 */ addiu  $a1, $zero, 0x482
/* 0DDC */ lw     $t7, 0x0($t6)
/* 0DE0 */ addiu  $a2, $zero, 0x7F
/* 0DE4 */ or     $a3, $zero, $zero
/* 0DE8 */ lw     $t9, 0xC($t7)  # gDLL_amsfx[2]
/* 0DEC */ jalr   $t9
/* 0DF0 */ nop
/* 0DF4 */ lw     $gp, 0x28($sp)
/* 0DF8 */ lw     $ra, 0x2C($sp)
/* 0DFC */ addiu  $sp, $sp, 0x30
/* 0E00 */ jr     $ra
/* 0E04 */ nop

# animation event 0: plays sound 0x768
glabel RopeBaddie_playStepSound
/* 0E08 */ lui    $gp, 0x0
/* 0E0C */ ori    $gp, $gp, 0x0
/* 0E10 */ nop
/* 0E14 */ addiu  $sp, $sp, -0x30
/* 0E18 */ sw     $ra, 0x2C($sp)
/* 0E1C */ sw     $gp, 0x28($sp)
/* 0E20 */ sw     $a1, 0x34($sp)
/* 0E24 */ lw     $t6, 0x34($sp)
/* 0E28 */ addiu  $at, $zero, -0x2
/* 0E2C */ lw     $v0, 0x308($t6)
/* 0E30 */ andi   $t7, $v0, 0x1
/* 0E34 */ beqz   $t7, .LE74
/* 0E38 */ and    $t8, $v0, $at
/* 0E3C */ lw     $t9, GOT_gDLL_amsfx($gp)
/* 0E40 */ sw     $t8, 0x308($t6)
/* 0E44 */ sw     $zero, 0x18($sp)
/* 0E48 */ lw     $t9, 0x0($t9)
/* 0E4C */ sw     $zero, 0x14($sp)
/* 0E50 */ sw     $zero, 0x10($sp)
/* 0E54 */ lw     $t0, 0x0($t9)
/* 0E58 */ addiu  $a1, $zero, 0x768
/* 0E5C */ addiu  $a2, $zero, 0x7F
/* 0E60 */ lw     $t9, 0xC($t0)  # gDLL_amsfx[2]
/* 0E64 */ or     $a3, $zero, $zero
/* 0E68 */ jalr   $t9
/* 0E6C */ nop
/* 0E70 */ lw     $gp, 0x28($sp)
.LE74:
/* 0E74 */ lw     $ra, 0x2C($sp)
/* 0E78 */ addiu  $sp, $sp, 0x30
/* 0E7C */ jr     $ra
/* 0E80 */ nop

# same code as animseqReturnZeroExport15
glabel RopeBaddie_emptySeqCallback
/* 0E84 */ sw     $a0, 0x0($sp)
/* 0E88 */ sw     $a1, 0x4($sp)
/* 0E8C */ sw     $a2, 0x8($sp)
/* 0E90 */ sw     $a3, 0xC($sp)
/* 0E94 */ or     $v0, $zero, $zero
/* 0E98 */ jr     $ra
/* 0E9C */ nop

# move state 0: walks to its goal on the rope, then turns; turns sooner to a far target behind it
glabel RopeBaddie_moveStatePatrol
/* 0EA0 */ lui    $gp, 0x0
/* 0EA4 */ ori    $gp, $gp, 0x0
/* 0EA8 */ nop
/* 0EAC */ addiu  $sp, $sp, -0x48
/* 0EB0 */ sw     $s2, 0x24($sp)
/* 0EB4 */ sw     $s1, 0x20($sp)
/* 0EB8 */ or     $s1, $a1, $zero
/* 0EBC */ or     $s2, $a0, $zero
/* 0EC0 */ sw     $ra, 0x2C($sp)
/* 0EC4 */ sw     $gp, 0x28($sp)
/* 0EC8 */ sw     $s0, 0x1C($sp)
/* 0ECC */ sw     $a2, 0x50($sp)
/* 0ED0 */ lb     $t6, 0x272($s1)
/* 0ED4 */ lw     $v0, 0xB8($s2)
/* 0ED8 */ or     $a0, $s2, $zero
/* 0EDC */ beqz   $t6, .LF00
/* 0EE0 */ lw     $s0, 0x3F4($v0)
/* 0EE4 */ lw     $t9, GOT_objSetAnim($gp)
/* 0EE8 */ or     $a1, $zero, $zero
/* 0EEC */ addiu  $a2, $zero, 0x0
/* 0EF0 */ jalr   $t9
/* 0EF4 */ or     $a3, $zero, $zero
/* 0EF8 */ lw     $gp, 0x28($sp)
/* 0EFC */ sb     $zero, 0x33A($s1)
.LF00:
/* 0F00 */ lw     $at, GOT_ro($gp)
/* 0F04 */ lw     $t7, GOT_gDLL_objfsa($gp)
/* 0F08 */ or     $a0, $s2, $zero
/* 0F0C */ lwc1   $f4, %lo(ro_10)($at)
/* 0F10 */ or     $a1, $s1, $zero
/* 0F14 */ addiu  $a3, $zero, 0x1
/* 0F18 */ swc1   $f4, 0x298($s1)
/* 0F1C */ lw     $t7, 0x0($t7)
/* 0F20 */ lw     $a2, 0x50($sp)
/* 0F24 */ lw     $t8, 0x0($t7)
/* 0F28 */ lw     $t9, 0x20($t8)  # gDLL_objfsa[7]
/* 0F2C */ jalr   $t9
/* 0F30 */ nop
/* 0F34 */ lb     $t0, 0x45($s0)
/* 0F38 */ addiu  $t2, $zero, 0x1
/* 0F3C */ lw     $a0, 0x38($s0)
/* 0F40 */ sll    $t1, $t0, 1
/* 0F44 */ subu   $t3, $t2, $t1
/* 0F48 */ mtc1   $t3, $f6
/* 0F4C */ lwc1   $f10, 0x278($s1)
/* 0F50 */ lw     $t4, 0x68($a0)
/* 0F54 */ cvt.s.w $f8, $f6
/* 0F58 */ lw     $gp, 0x28($sp)
/* 0F5C */ lw     $t5, 0x0($t4)
/* 0F60 */ addiu  $a1, $s0, 0x48
/* 0F64 */ lw     $t9, 0x28($t5)
/* 0F68 */ mul.s  $f16, $f8, $f10
/* 0F6C */ mfc1   $a2, $f16
/* 0F70 */ jalr   $t9
/* 0F74 */ nop
/* 0F78 */ lw     $gp, 0x28($sp)
/* 0F7C */ or     $a0, $s0, $zero
/* 0F80 */ lw     $t9, GOT_text($gp)
/* 0F84 */ addiu  $t9, $t9, %lo(RopeBaddie_clampToRope)
/* 0F88 */ jalr   $t9
/* 0F8C */ nop
/* 0F90 */ lw     $gp, 0x28($sp)
/* 0F94 */ lw     $a1, 0x2C8($s1)
/* 0F98 */ addiu  $t6, $sp, 0x3C
/* 0F9C */ lw     $t8, GOT_gDLL_baddiecontrol($gp)
/* 0FA0 */ addiu  $t7, $sp, 0x3A
/* 0FA4 */ sw     $t7, 0x14($sp)
/* 0FA8 */ lw     $t8, 0x0($t8)
/* 0FAC */ sw     $t6, 0x10($sp)
/* 0FB0 */ or     $a0, $s2, $zero
/* 0FB4 */ lw     $t0, 0x0($t8)
/* 0FB8 */ addiu  $a2, $zero, 0x10
/* 0FBC */ addiu  $a3, $sp, 0x3E
/* 0FC0 */ lw     $t9, 0x14($t0)  # gDLL_baddiecontrol[4]
/* 0FC4 */ jalr   $t9
/* 0FC8 */ nop
/* 0FCC */ lhu    $v0, 0x3E($sp)
/* 0FD0 */ lw     $gp, 0x28($sp)
/* 0FD4 */ slti   $at, $v0, 0x4
/* 0FD8 */ bnez   $at, .L1030
/* 0FDC */ slti   $at, $v0, 0xC
/* 0FE0 */ beqz   $at, .L1030
/* 0FE4 */ lhu    $t2, 0x3A($sp)
/* 0FE8 */ slti   $at, $t2, 0x191
/* 0FEC */ bnez   $at, .L1030
/* 0FF0 */ lui    $at, 0x4000
/* 0FF4 */ mtc1   $at, $f18
/* 0FF8 */ lwc1   $f0, 0x48($s0)
/* 0FFC */ lui    $at, 0x40A0
/* 1000 */ c.lt.s $f18, $f0
/* 1004 */ nop
/* 1008 */ bc1fl  .L1034
/* 100C */ lwc1   $f6, 0x48($s0)
/* 1010 */ mtc1   $at, $f4
/* 1014 */ nop
/* 1018 */ c.lt.s $f0, $f4
/* 101C */ nop
/* 1020 */ bc1fl  .L1034
/* 1024 */ lwc1   $f6, 0x48($s0)
/* 1028 */ b      .L10AC
/* 102C */ addiu  $v0, $zero, 0x3
.L1030:
/* 1030 */ lwc1   $f6, 0x48($s0)
.L1034:
/* 1034 */ lwc1   $f8, 0x54($s0)
/* 1038 */ or     $t1, $zero, $zero
/* 103C */ c.le.s $f8, $f6
/* 1040 */ nop
/* 1044 */ bc1fl  .L1054
/* 1048 */ lb     $t3, 0x45($s0)
/* 104C */ addiu  $t1, $zero, 0x1
/* 1050 */ lb     $t3, 0x45($s0)
.L1054:
/* 1054 */ beq    $t3, $t1, .L1070
/* 1058 */ nop
/* 105C */ lb     $t5, 0x33A($s1)
/* 1060 */ beqz   $t5, .L1070
/* 1064 */ nop
/* 1068 */ b      .L10AC
/* 106C */ addiu  $v0, $zero, 0x3
.L1070:
/* 1070 */ lw     $t9, GOT_text($gp)
/* 1074 */ or     $a0, $s2, $zero
/* 1078 */ or     $a1, $s1, $zero
/* 107C */ addiu  $t9, $t9, %lo(RopeBaddie_playStepSound)
/* 1080 */ jalr   $t9
/* 1084 */ nop
/* 1088 */ lw     $gp, 0x28($sp)
/* 108C */ or     $a0, $s0, $zero
/* 1090 */ lw     $t9, GOT_text($gp)
/* 1094 */ addiu  $t9, $t9, %lo(RopeBaddie_getRopeSlope)
/* 1098 */ jalr   $t9
/* 109C */ nop
/* 10A0 */ lw     $gp, 0x28($sp)
/* 10A4 */ sh     $v0, 0x2($s2)
/* 10A8 */ or     $v0, $zero, $zero
.L10AC:
/* 10AC */ lw     $ra, 0x2C($sp)
/* 10B0 */ lw     $s0, 0x1C($sp)
/* 10B4 */ lw     $s1, 0x20($sp)
/* 10B8 */ lw     $s2, 0x24($sp)
/* 10BC */ jr     $ra
/* 10C0 */ addiu  $sp, $sp, 0x48

# move state 1: walks to or away from the enemy; at the rope's end it attacks
glabel RopeBaddie_moveStateApproach
/* 10C4 */ lui    $gp, 0x0
/* 10C8 */ ori    $gp, $gp, 0x0
/* 10CC */ nop
/* 10D0 */ addiu  $sp, $sp, -0x28
/* 10D4 */ sw     $s2, 0x1C($sp)
/* 10D8 */ sw     $s1, 0x18($sp)
/* 10DC */ or     $s1, $a1, $zero
/* 10E0 */ or     $s2, $a0, $zero
/* 10E4 */ sw     $ra, 0x24($sp)
/* 10E8 */ sw     $gp, 0x20($sp)
/* 10EC */ sw     $s0, 0x14($sp)
/* 10F0 */ sw     $a2, 0x30($sp)
/* 10F4 */ lb     $t6, 0x272($s1)
/* 10F8 */ lw     $v0, 0xB8($s2)
/* 10FC */ or     $a0, $s2, $zero
/* 1100 */ beqz   $t6, .L1124
/* 1104 */ lw     $s0, 0x3F4($v0)
/* 1108 */ lw     $t9, GOT_objSetAnim($gp)
/* 110C */ or     $a1, $zero, $zero
/* 1110 */ addiu  $a2, $zero, 0x0
/* 1114 */ jalr   $t9
/* 1118 */ or     $a3, $zero, $zero
/* 111C */ lw     $gp, 0x20($sp)
/* 1120 */ sb     $zero, 0x33A($s1)
.L1124:
/* 1124 */ lw     $t7, GOT_gDLL_objfsa($gp)
/* 1128 */ or     $a0, $s2, $zero
/* 112C */ or     $a1, $s1, $zero
/* 1130 */ lw     $t7, 0x0($t7)
/* 1134 */ lw     $a2, 0x30($sp)
/* 1138 */ or     $a3, $zero, $zero
/* 113C */ lw     $t8, 0x0($t7)
/* 1140 */ lw     $t9, 0x20($t8)  # gDLL_objfsa[7]
/* 1144 */ jalr   $t9
/* 1148 */ nop
/* 114C */ lw     $gp, 0x20($sp)
/* 1150 */ or     $a0, $s2, $zero
/* 1154 */ or     $a1, $s1, $zero
/* 1158 */ lw     $t9, GOT_text($gp)
/* 115C */ addiu  $t9, $t9, %lo(RopeBaddie_playStepSound)
/* 1160 */ jalr   $t9
/* 1164 */ nop
/* 1168 */ lb     $t0, 0x45($s0)
/* 116C */ addiu  $t2, $zero, 0x1
/* 1170 */ lwc1   $f8, 0x298($s1)
/* 1174 */ sll    $t1, $t0, 1
/* 1178 */ subu   $t3, $t2, $t1
/* 117C */ mtc1   $t3, $f4
/* 1180 */ lw     $gp, 0x20($sp)
/* 1184 */ lw     $a0, 0x38($s0)
/* 1188 */ cvt.s.w $f6, $f4
/* 118C */ lw     $at, GOT_ro($gp)
/* 1190 */ lw     $t4, 0x68($a0)
/* 1194 */ addiu  $a1, $s0, 0x48
/* 1198 */ lwc1   $f16, %lo(ro_14)($at)
/* 119C */ lw     $t5, 0x0($t4)
/* 11A0 */ mul.s  $f10, $f6, $f8
/* 11A4 */ lw     $t9, 0x28($t5)
/* 11A8 */ mul.s  $f18, $f10, $f16
/* 11AC */ mfc1   $a2, $f18
/* 11B0 */ jalr   $t9
/* 11B4 */ nop
/* 11B8 */ lw     $gp, 0x20($sp)
/* 11BC */ or     $a0, $s0, $zero
/* 11C0 */ lw     $t9, GOT_text($gp)
/* 11C4 */ addiu  $t9, $t9, %lo(RopeBaddie_clampToRope)
/* 11C8 */ jalr   $t9
/* 11CC */ nop
/* 11D0 */ beqz   $v0, .L11E0
/* 11D4 */ lw     $gp, 0x20($sp)
/* 11D8 */ b      .L1200
/* 11DC */ addiu  $v0, $zero, 0x7
.L11E0:
/* 11E0 */ lw     $t9, GOT_text($gp)
/* 11E4 */ or     $a0, $s0, $zero
/* 11E8 */ addiu  $t9, $t9, %lo(RopeBaddie_getRopeSlope)
/* 11EC */ jalr   $t9
/* 11F0 */ nop
/* 11F4 */ lw     $gp, 0x20($sp)
/* 11F8 */ sh     $v0, 0x2($s2)
/* 11FC */ or     $v0, $zero, $zero
.L1200:
/* 1200 */ lw     $ra, 0x24($sp)
/* 1204 */ lw     $s0, 0x14($sp)
/* 1208 */ lw     $s1, 0x18($sp)
/* 120C */ lw     $s2, 0x1C($sp)
/* 1210 */ jr     $ra
/* 1214 */ addiu  $sp, $sp, 0x28

# move state 2: turns round on the rope and picks the next goal, nearer to the enemy
glabel RopeBaddie_moveStateTurn
/* 1218 */ lui    $gp, 0x0
/* 121C */ ori    $gp, $gp, 0x0
/* 1220 */ nop
/* 1224 */ addiu  $sp, $sp, -0x50
/* 1228 */ sw     $s2, 0x24($sp)
/* 122C */ sw     $s1, 0x20($sp)
/* 1230 */ or     $s1, $a1, $zero
/* 1234 */ or     $s2, $a0, $zero
/* 1238 */ sw     $ra, 0x2C($sp)
/* 123C */ sw     $gp, 0x28($sp)
/* 1240 */ sw     $s0, 0x1C($sp)
/* 1244 */ sw     $a2, 0x58($sp)
/* 1248 */ lb     $t6, 0x272($s1)
/* 124C */ lw     $v0, 0xB8($s2)
/* 1250 */ or     $a0, $s2, $zero
/* 1254 */ beqz   $t6, .L1278
/* 1258 */ lw     $s0, 0x3F4($v0)
/* 125C */ lw     $t9, GOT_objSetAnim($gp)
/* 1260 */ addiu  $a1, $zero, 0x3
/* 1264 */ addiu  $a2, $zero, 0x0
/* 1268 */ jalr   $t9
/* 126C */ or     $a3, $zero, $zero
/* 1270 */ lw     $gp, 0x28($sp)
/* 1274 */ sb     $zero, 0x33A($s1)
.L1278:
/* 1278 */ lw     $at, GOT_ro($gp)
/* 127C */ lw     $t7, GOT_gDLL_objfsa($gp)
/* 1280 */ or     $a0, $s2, $zero
/* 1284 */ lwc1   $f4, %lo(ro_18)($at)
/* 1288 */ or     $a1, $s1, $zero
/* 128C */ addiu  $a3, $zero, 0x9
/* 1290 */ swc1   $f4, 0x298($s1)
/* 1294 */ lw     $t7, 0x0($t7)
/* 1298 */ lw     $a2, 0x58($sp)
/* 129C */ lw     $t8, 0x0($t7)
/* 12A0 */ lw     $t9, 0x20($t8)  # gDLL_objfsa[7]
/* 12A4 */ jalr   $t9
/* 12A8 */ nop
/* 12AC */ lb     $t0, 0x45($s0)
/* 12B0 */ addiu  $t2, $zero, 0x1
/* 12B4 */ lw     $a0, 0x38($s0)
/* 12B8 */ sll    $t1, $t0, 1
/* 12BC */ subu   $t3, $t2, $t1
/* 12C0 */ mtc1   $t3, $f6
/* 12C4 */ lwc1   $f10, 0x278($s1)
/* 12C8 */ lw     $t4, 0x68($a0)
/* 12CC */ cvt.s.w $f8, $f6
/* 12D0 */ lw     $gp, 0x28($sp)
/* 12D4 */ lw     $t5, 0x0($t4)
/* 12D8 */ addiu  $a1, $s0, 0x48
/* 12DC */ lw     $t9, 0x28($t5)
/* 12E0 */ mul.s  $f16, $f8, $f10
/* 12E4 */ mfc1   $a2, $f16
/* 12E8 */ jalr   $t9
/* 12EC */ nop
/* 12F0 */ lw     $gp, 0x28($sp)
/* 12F4 */ or     $a0, $s0, $zero
/* 12F8 */ lw     $t9, GOT_text($gp)
/* 12FC */ addiu  $t9, $t9, %lo(RopeBaddie_clampToRope)
/* 1300 */ jalr   $t9
/* 1304 */ nop
/* 1308 */ lw     $gp, 0x28($sp)
/* 130C */ or     $a0, $s0, $zero
/* 1310 */ lw     $t9, GOT_text($gp)
/* 1314 */ addiu  $t9, $t9, %lo(RopeBaddie_getRopeSlope)
/* 1318 */ jalr   $t9
/* 131C */ nop
/* 1320 */ lwc1   $f0, 0x98($s2)
/* 1324 */ mtc1   $v0, $f18
/* 1328 */ lui    $at, 0x3F80
/* 132C */ add.s  $f6, $f0, $f0
/* 1330 */ mtc1   $at, $f12
/* 1334 */ lw     $gp, 0x28($sp)
/* 1338 */ cvt.s.w $f4, $f18
/* 133C */ addiu  $t0, $sp, 0x4C
/* 1340 */ or     $v0, $zero, $zero
/* 1344 */ sub.s  $f8, $f12, $f6
/* 1348 */ mul.s  $f10, $f4, $f8
/* 134C */ trunc.w.s $f16, $f10
/* 1350 */ mfc1   $t7, $f16
/* 1354 */ nop
/* 1358 */ sh     $t7, 0x2($s2)
/* 135C */ lb     $t8, 0x33A($s1)
/* 1360 */ beqz   $t8, .L14FC
/* 1364 */ nop
/* 1368 */ lw     $t1, GOT_gDLL_baddiecontrol($gp)
/* 136C */ lw     $a1, 0x2C8($s1)
/* 1370 */ addiu  $t2, $sp, 0x4A
/* 1374 */ lw     $t1, 0x0($t1)
/* 1378 */ sw     $t2, 0x14($sp)
/* 137C */ sw     $t0, 0x10($sp)
/* 1380 */ lw     $t3, 0x0($t1)
/* 1384 */ or     $a0, $s2, $zero
/* 1388 */ addiu  $a2, $zero, 0x10
/* 138C */ lw     $t9, 0x14($t3)  # gDLL_baddiecontrol[4]
/* 1390 */ addiu  $a3, $sp, 0x4E
/* 1394 */ jalr   $t9
/* 1398 */ nop
/* 139C */ lb     $t4, 0x45($s0)
/* 13A0 */ addiu  $t5, $zero, 0x1
/* 13A4 */ lw     $gp, 0x28($sp)
/* 13A8 */ subu   $t6, $t5, $t4
/* 13AC */ sb     $t6, 0x45($s0)
/* 13B0 */ lb     $v0, 0x45($s0)
/* 13B4 */ lh     $t8, 0x58($s0)
/* 13B8 */ addiu  $a0, $zero, 0x32
/* 13BC */ sltiu  $t7, $v0, 0x1
/* 13C0 */ sll    $t0, $t7, 15
/* 13C4 */ addu   $t2, $t8, $t0
/* 13C8 */ sh     $t2, 0x0($s2)
/* 13CC */ lw     $t9, GOT_mathRnd($gp)
/* 13D0 */ addiu  $a1, $zero, 0x64
/* 13D4 */ jalr   $t9
/* 13D8 */ nop
/* 13DC */ mtc1   $v0, $f18
/* 13E0 */ lui    $at, 0x42C8
/* 13E4 */ mtc1   $at, $f0
/* 13E8 */ cvt.s.w $f6, $f18
/* 13EC */ lb     $t1, 0x45($s0)
/* 13F0 */ lhu    $v1, 0x4E($sp)
/* 13F4 */ lui    $at, 0x3F80
/* 13F8 */ sll    $t3, $t1, 1
/* 13FC */ addiu  $t9, $t3, -0x1
/* 1400 */ div.s  $f4, $f6, $f0
/* 1404 */ mtc1   $t9, $f8
/* 1408 */ mtc1   $at, $f12
/* 140C */ slti   $at, $v1, 0x4
/* 1410 */ cvt.s.w $f10, $f8
/* 1414 */ lw     $gp, 0x28($sp)
/* 1418 */ lhu    $v0, 0x4A($sp)
/* 141C */ mul.s  $f2, $f4, $f10
/* 1420 */ bnez   $at, .L142C
/* 1424 */ slti   $at, $v1, 0xC
/* 1428 */ bnez   $at, .L14A0
.L142C:
/* 142C */ slti   $at, $v0, 0x1F5
/* 1430 */ bnel   $at, $zero, .L146C
/* 1434 */ mtc1   $v0, $f10
/* 1438 */ mtc1   $v0, $f16
/* 143C */ lui    $at, 0x4F80
/* 1440 */ bgez   $v0, .L1454
/* 1444 */ cvt.s.w $f18, $f16
/* 1448 */ mtc1   $at, $f6
/* 144C */ nop
/* 1450 */ add.s  $f18, $f18, $f6
.L1454:
/* 1454 */ div.s  $f8, $f18, $f0
/* 1458 */ add.s  $f4, $f12, $f8
/* 145C */ mul.s  $f2, $f2, $f4
/* 1460 */ b      .L14A4
/* 1464 */ lwc1   $f10, 0x48($s0)
/* 1468 */ mtc1   $v0, $f10
.L146C:
/* 146C */ lui    $at, 0x4F80
/* 1470 */ bgez   $v0, .L1484
/* 1474 */ cvt.s.w $f16, $f10
/* 1478 */ mtc1   $at, $f6
/* 147C */ nop
/* 1480 */ add.s  $f16, $f16, $f6
.L1484:
/* 1484 */ lui    $at, 0x4396
/* 1488 */ mtc1   $at, $f18
/* 148C */ nop
/* 1490 */ div.s  $f8, $f16, $f18
/* 1494 */ add.s  $f4, $f12, $f8
/* 1498 */ mul.s  $f2, $f2, $f4
/* 149C */ nop
.L14A0:
/* 14A0 */ lwc1   $f10, 0x48($s0)
.L14A4:
/* 14A4 */ lui    $at, 0x40C0
/* 14A8 */ addiu  $v0, $zero, 0x4
/* 14AC */ sub.s  $f0, $f10, $f2
/* 14B0 */ mtc1   $at, $f2
/* 14B4 */ c.lt.s $f12, $f0
/* 14B8 */ swc1   $f0, 0x54($s0)
/* 14BC */ bc1fl  .L14D4
/* 14C0 */ swc1   $f12, 0x54($s0)
/* 14C4 */ lwc1   $f6, 0x54($s0)
/* 14C8 */ b      .L14D4
/* 14CC */ swc1   $f6, 0x54($s0)
/* 14D0 */ swc1   $f12, 0x54($s0)
.L14D4:
/* 14D4 */ lwc1   $f0, 0x54($s0)
/* 14D8 */ c.lt.s $f0, $f2
/* 14DC */ nop
/* 14E0 */ bc1fl  .L14F4
/* 14E4 */ swc1   $f2, 0x54($s0)
/* 14E8 */ b      .L14FC
/* 14EC */ swc1   $f0, 0x54($s0)
/* 14F0 */ swc1   $f2, 0x54($s0)
.L14F4:
/* 14F4 */ b      .L14FC
/* 14F8 */ addiu  $v0, $zero, 0x4
.L14FC:
/* 14FC */ lw     $ra, 0x2C($sp)
/* 1500 */ lw     $s0, 0x1C($sp)
/* 1504 */ lw     $s1, 0x20($sp)
/* 1508 */ lw     $s2, 0x24($sp)
/* 150C */ jr     $ra
/* 1510 */ addiu  $sp, $sp, 0x50

# move state 3: animation 2 after turning, then move state 0
glabel RopeBaddie_moveStateAfterTurn
/* 1514 */ lui    $gp, 0x0
/* 1518 */ ori    $gp, $gp, 0x0
/* 151C */ nop
/* 1520 */ addiu  $sp, $sp, -0x28
/* 1524 */ sw     $ra, 0x1C($sp)
/* 1528 */ sw     $gp, 0x18($sp)
/* 152C */ sw     $a0, 0x28($sp)
/* 1530 */ sw     $a1, 0x2C($sp)
/* 1534 */ sw     $a2, 0x30($sp)
/* 1538 */ lw     $t6, 0x28($sp)
/* 153C */ lw     $t8, 0x2C($sp)
/* 1540 */ lw     $v0, 0xB8($t6)
/* 1544 */ or     $a0, $t6, $zero
/* 1548 */ lw     $t7, 0x3F4($v0)
/* 154C */ sw     $t7, 0x20($sp)
/* 1550 */ lb     $t9, 0x272($t8)
/* 1554 */ beqz   $t9, .L157C
/* 1558 */ nop
/* 155C */ lw     $t9, GOT_objSetAnim($gp)
/* 1560 */ addiu  $a1, $zero, 0x2
/* 1564 */ addiu  $a2, $zero, 0x0
/* 1568 */ jalr   $t9
/* 156C */ or     $a3, $zero, $zero
/* 1570 */ lw     $t0, 0x2C($sp)
/* 1574 */ lw     $gp, 0x18($sp)
/* 1578 */ sb     $zero, 0x33A($t0)
.L157C:
/* 157C */ lw     $at, GOT_ro($gp)
/* 1580 */ lw     $t1, 0x2C($sp)
/* 1584 */ lw     $t9, GOT_text($gp)
/* 1588 */ lwc1   $f4, %lo(ro_1C)($at)
/* 158C */ addiu  $t9, $t9, %lo(RopeBaddie_getRopeSlope)
/* 1590 */ swc1   $f4, 0x298($t1)
/* 1594 */ jalr   $t9
/* 1598 */ lw     $a0, 0x20($sp)
/* 159C */ lw     $t2, 0x28($sp)
/* 15A0 */ lw     $gp, 0x18($sp)
/* 15A4 */ sh     $v0, 0x2($t2)
/* 15A8 */ lw     $t3, 0x2C($sp)
/* 15AC */ lw     $ra, 0x1C($sp)
/* 15B0 */ or     $v0, $zero, $zero
/* 15B4 */ lb     $t4, 0x33A($t3)
/* 15B8 */ beqz   $t4, .L15C8
/* 15BC */ nop
/* 15C0 */ b      .L15C8
/* 15C4 */ addiu  $v0, $zero, 0x1
.L15C8:
/* 15C8 */ jr     $ra
/* 15CC */ addiu  $sp, $sp, 0x28

# move state 4: animation 5 after an attack, then move state 5
glabel RopeBaddie_moveStateToWait
/* 15D0 */ lui    $gp, 0x0
/* 15D4 */ ori    $gp, $gp, 0x0
/* 15D8 */ nop
/* 15DC */ addiu  $sp, $sp, -0x28
/* 15E0 */ sw     $ra, 0x1C($sp)
/* 15E4 */ sw     $gp, 0x18($sp)
/* 15E8 */ sw     $a0, 0x28($sp)
/* 15EC */ sw     $a1, 0x2C($sp)
/* 15F0 */ sw     $a2, 0x30($sp)
/* 15F4 */ lw     $t6, 0x28($sp)
/* 15F8 */ lw     $t8, 0x2C($sp)
/* 15FC */ lw     $v0, 0xB8($t6)
/* 1600 */ or     $a0, $t6, $zero
/* 1604 */ lw     $t7, 0x3F4($v0)
/* 1608 */ sw     $t7, 0x20($sp)
/* 160C */ lb     $t9, 0x272($t8)
/* 1610 */ beqz   $t9, .L1638
/* 1614 */ nop
/* 1618 */ lw     $t9, GOT_objSetAnim($gp)
/* 161C */ addiu  $a1, $zero, 0x5
/* 1620 */ addiu  $a2, $zero, 0x0
/* 1624 */ jalr   $t9
/* 1628 */ or     $a3, $zero, $zero
/* 162C */ lw     $t0, 0x2C($sp)
/* 1630 */ lw     $gp, 0x18($sp)
/* 1634 */ sb     $zero, 0x33A($t0)
.L1638:
/* 1638 */ lw     $at, GOT_ro($gp)
/* 163C */ lw     $t1, 0x2C($sp)
/* 1640 */ lw     $t9, GOT_text($gp)
/* 1644 */ lwc1   $f4, %lo(ro_20)($at)
/* 1648 */ addiu  $t9, $t9, %lo(RopeBaddie_getRopeSlope)
/* 164C */ swc1   $f4, 0x298($t1)
/* 1650 */ jalr   $t9
/* 1654 */ lw     $a0, 0x20($sp)
/* 1658 */ lw     $t2, 0x28($sp)
/* 165C */ lw     $gp, 0x18($sp)
/* 1660 */ sh     $v0, 0x2($t2)
/* 1664 */ lw     $t3, 0x2C($sp)
/* 1668 */ lw     $ra, 0x1C($sp)
/* 166C */ or     $v0, $zero, $zero
/* 1670 */ lb     $t4, 0x33A($t3)
/* 1674 */ beqz   $t4, .L1684
/* 1678 */ nop
/* 167C */ b      .L1684
/* 1680 */ addiu  $v0, $zero, 0x6
.L1684:
/* 1684 */ jr     $ra
/* 1688 */ addiu  $sp, $sp, 0x28

# move state 5: animation 6 with a sound between attacks
glabel RopeBaddie_moveStateWait
/* 168C */ lui    $gp, 0x0
/* 1690 */ ori    $gp, $gp, 0x0
/* 1694 */ nop
/* 1698 */ addiu  $sp, $sp, -0x30
/* 169C */ sw     $ra, 0x24($sp)
/* 16A0 */ sw     $gp, 0x20($sp)
/* 16A4 */ sw     $a0, 0x30($sp)
/* 16A8 */ sw     $a1, 0x34($sp)
/* 16AC */ sw     $a2, 0x38($sp)
/* 16B0 */ lw     $t6, 0x30($sp)
/* 16B4 */ lw     $t8, 0x34($sp)
/* 16B8 */ lw     $v0, 0xB8($t6)
/* 16BC */ or     $a0, $t6, $zero
/* 16C0 */ lw     $t7, 0x3F4($v0)
/* 16C4 */ sw     $t7, 0x28($sp)
/* 16C8 */ lb     $t9, 0x272($t8)
/* 16CC */ beqz   $t9, .L16F4
/* 16D0 */ nop
/* 16D4 */ lw     $t9, GOT_objSetAnim($gp)
/* 16D8 */ addiu  $a1, $zero, 0x6
/* 16DC */ addiu  $a2, $zero, 0x0
/* 16E0 */ jalr   $t9
/* 16E4 */ or     $a3, $zero, $zero
/* 16E8 */ lw     $t0, 0x34($sp)
/* 16EC */ lw     $gp, 0x20($sp)
/* 16F0 */ sb     $zero, 0x33A($t0)
.L16F4:
/* 16F4 */ lw     $at, GOT_ro($gp)
/* 16F8 */ lw     $a1, 0x34($sp)
/* 16FC */ lw     $t3, GOT_gDLL_objfsa($gp)
/* 1700 */ lwc1   $f4, %lo(ro_24)($at)
/* 1704 */ lw     $t2, GOT_data($gp)
/* 1708 */ or     $a2, $zero, $zero
/* 170C */ swc1   $f4, 0x298($a1)
/* 1710 */ lw     $t3, 0x0($t3)
/* 1714 */ addiu  $t2, $t2, %lo(data_98)
/* 1718 */ sw     $t2, 0x10($sp)
/* 171C */ lw     $t4, 0x0($t3)
/* 1720 */ lw     $a0, 0x30($sp)
/* 1724 */ or     $a3, $zero, $zero
/* 1728 */ lw     $t9, 0x34($t4)  # gDLL_objfsa[12]
/* 172C */ jalr   $t9
/* 1730 */ nop
/* 1734 */ lw     $gp, 0x20($sp)
/* 1738 */ lw     $a0, 0x28($sp)
/* 173C */ lw     $t9, GOT_text($gp)
/* 1740 */ addiu  $t9, $t9, %lo(RopeBaddie_getRopeSlope)
/* 1744 */ jalr   $t9
/* 1748 */ nop
/* 174C */ lw     $t5, 0x30($sp)
/* 1750 */ lw     $gp, 0x20($sp)
/* 1754 */ sh     $v0, 0x2($t5)
/* 1758 */ lw     $ra, 0x24($sp)
/* 175C */ or     $v0, $zero, $zero
/* 1760 */ jr     $ra
/* 1764 */ addiu  $sp, $sp, 0x30

# move state 6: attack kind 9 with animation 1 or 4, then move state 4
glabel RopeBaddie_moveStateAttack
/* 1768 */ lui    $gp, 0x0
/* 176C */ ori    $gp, $gp, 0x0
/* 1770 */ nop
/* 1774 */ addiu  $sp, $sp, -0x30
/* 1778 */ sw     $s1, 0x20($sp)
/* 177C */ sw     $s0, 0x1C($sp)
/* 1780 */ or     $s0, $a0, $zero
/* 1784 */ or     $s1, $a1, $zero
/* 1788 */ sw     $ra, 0x2C($sp)
/* 178C */ sw     $gp, 0x28($sp)
/* 1790 */ sw     $s2, 0x24($sp)
/* 1794 */ sw     $a2, 0x38($sp)
/* 1798 */ lw     $v0, 0xB8($s0)
/* 179C */ lw     $t7, 0x54($s0)
/* 17A0 */ addiu  $t6, $zero, 0x9
/* 17A4 */ lw     $s2, 0x3F4($v0)
/* 17A8 */ sb     $t6, 0x5F($t7)
/* 17AC */ lw     $t9, 0x54($s0)
/* 17B0 */ addiu  $t8, $zero, 0x1
/* 17B4 */ or     $a0, $s0, $zero
/* 17B8 */ sb     $t8, 0x60($t9)
/* 17BC */ lw     $t9, GOT_hitAddExtraObject($gp)
/* 17C0 */ jalr   $t9
/* 17C4 */ nop
/* 17C8 */ lw     $gp, 0x28($sp)
/* 17CC */ or     $a0, $zero, $zero
/* 17D0 */ addiu  $a1, $zero, 0x64
/* 17D4 */ lw     $t9, GOT_mathRnd($gp)
/* 17D8 */ jalr   $t9
/* 17DC */ nop
/* 17E0 */ slti   $at, $v0, 0x32
/* 17E4 */ beqz   $at, .L181C
/* 17E8 */ lw     $gp, 0x28($sp)
/* 17EC */ lb     $t0, 0x272($s1)
/* 17F0 */ or     $a0, $s0, $zero
/* 17F4 */ beqz   $t0, .L1848
/* 17F8 */ nop
/* 17FC */ lw     $t9, GOT_objSetAnim($gp)
/* 1800 */ addiu  $a1, $zero, 0x1
/* 1804 */ addiu  $a2, $zero, 0x0
/* 1808 */ jalr   $t9
/* 180C */ or     $a3, $zero, $zero
/* 1810 */ lw     $gp, 0x28($sp)
/* 1814 */ b      .L1848
/* 1818 */ sb     $zero, 0x33A($s1)
.L181C:
/* 181C */ lb     $t1, 0x272($s1)
/* 1820 */ or     $a0, $s0, $zero
/* 1824 */ beqz   $t1, .L1848
/* 1828 */ nop
/* 182C */ lw     $t9, GOT_objSetAnim($gp)
/* 1830 */ addiu  $a1, $zero, 0x4
/* 1834 */ addiu  $a2, $zero, 0x0
/* 1838 */ jalr   $t9
/* 183C */ or     $a3, $zero, $zero
/* 1840 */ lw     $gp, 0x28($sp)
/* 1844 */ sb     $zero, 0x33A($s1)
.L1848:
/* 1848 */ lw     $at, GOT_ro($gp)
/* 184C */ lw     $t2, GOT_gDLL_objfsa($gp)
/* 1850 */ or     $a0, $s0, $zero
/* 1854 */ lwc1   $f4, %lo(ro_28)($at)
/* 1858 */ or     $a1, $s1, $zero
/* 185C */ addiu  $a3, $zero, 0x1
/* 1860 */ swc1   $f4, 0x298($s1)
/* 1864 */ lw     $t2, 0x0($t2)
/* 1868 */ lw     $a2, 0x38($sp)
/* 186C */ lw     $t3, 0x0($t2)
/* 1870 */ lw     $t9, 0x20($t3)  # gDLL_objfsa[7]
/* 1874 */ jalr   $t9
/* 1878 */ nop
/* 187C */ lw     $gp, 0x28($sp)
/* 1880 */ or     $a0, $zero, $zero
/* 1884 */ addiu  $a1, $zero, 0x2
/* 1888 */ lw     $t9, GOT_mathRnd($gp)
/* 188C */ jalr   $t9
/* 1890 */ nop
/* 1894 */ lw     $gp, 0x28($sp)
/* 1898 */ or     $a0, $s0, $zero
/* 189C */ or     $a1, $s1, $zero
/* 18A0 */ lw     $t5, GOT_gDLL_objfsa($gp)
/* 18A4 */ lw     $t4, GOT_data($gp)
/* 18A8 */ or     $a2, $zero, $zero
/* 18AC */ lw     $t5, 0x0($t5)
/* 18B0 */ addiu  $t4, $t4, %lo(data_8C)
/* 18B4 */ sw     $t4, 0x10($sp)
/* 18B8 */ lw     $t6, 0x0($t5)
/* 18BC */ or     $a3, $v0, $zero
/* 18C0 */ lw     $t9, 0x34($t6)  # gDLL_objfsa[12]
/* 18C4 */ jalr   $t9
/* 18C8 */ nop
/* 18CC */ lb     $t7, 0x45($s2)
/* 18D0 */ addiu  $t0, $zero, 0x1
/* 18D4 */ lw     $a0, 0x38($s2)
/* 18D8 */ sll    $t8, $t7, 1
/* 18DC */ subu   $t1, $t0, $t8
/* 18E0 */ mtc1   $t1, $f6
/* 18E4 */ lwc1   $f10, 0x278($s1)
/* 18E8 */ lw     $t2, 0x68($a0)
/* 18EC */ cvt.s.w $f8, $f6
/* 18F0 */ lw     $gp, 0x28($sp)
/* 18F4 */ lw     $t3, 0x0($t2)
/* 18F8 */ addiu  $a1, $s2, 0x48
/* 18FC */ lw     $t9, 0x28($t3)
/* 1900 */ mul.s  $f16, $f8, $f10
/* 1904 */ mfc1   $a2, $f16
/* 1908 */ jalr   $t9
/* 190C */ nop
/* 1910 */ lw     $gp, 0x28($sp)
/* 1914 */ or     $a0, $s2, $zero
/* 1918 */ lw     $t9, GOT_text($gp)
/* 191C */ addiu  $t9, $t9, %lo(RopeBaddie_clampToRope)
/* 1920 */ jalr   $t9
/* 1924 */ nop
/* 1928 */ lw     $gp, 0x28($sp)
/* 192C */ or     $a0, $s2, $zero
/* 1930 */ lw     $t9, GOT_text($gp)
/* 1934 */ addiu  $t9, $t9, %lo(RopeBaddie_getRopeSlope)
/* 1938 */ jalr   $t9
/* 193C */ nop
/* 1940 */ lw     $gp, 0x28($sp)
/* 1944 */ sh     $v0, 0x2($s0)
/* 1948 */ lb     $t4, 0x33A($s1)
/* 194C */ lw     $ra, 0x2C($sp)
/* 1950 */ lw     $s0, 0x1C($sp)
/* 1954 */ beqz   $t4, .L1964
/* 1958 */ or     $v0, $zero, $zero
/* 195C */ b      .L1964
/* 1960 */ addiu  $v0, $zero, 0x5
.L1964:
/* 1964 */ lw     $s1, 0x20($sp)
/* 1968 */ lw     $s2, 0x24($sp)
/* 196C */ jr     $ra
/* 1970 */ addiu  $sp, $sp, 0x30

# move state 7: animation 7 with sound, lines up with the rope, then move state 0
glabel RopeBaddie_moveStateHurt
/* 1974 */ lui    $gp, 0x0
/* 1978 */ ori    $gp, $gp, 0x0
/* 197C */ nop
/* 1980 */ addiu  $sp, $sp, -0x30
/* 1984 */ sw     $s0, 0x14($sp)
/* 1988 */ or     $s0, $a1, $zero
/* 198C */ sw     $ra, 0x1C($sp)
/* 1990 */ sw     $gp, 0x18($sp)
/* 1994 */ sw     $a2, 0x38($sp)
/* 1998 */ lw     $v0, 0xB8($a0)
/* 199C */ addiu  $a1, $zero, 0x7
/* 19A0 */ lw     $t6, 0x3F4($v0)
/* 19A4 */ sw     $t6, 0x24($sp)
/* 19A8 */ lb     $v1, 0x272($s0)
/* 19AC */ beqz   $v1, .L19D8
/* 19B0 */ nop
/* 19B4 */ lw     $t9, GOT_objSetAnim($gp)
/* 19B8 */ addiu  $a2, $zero, 0x0
/* 19BC */ or     $a3, $zero, $zero
/* 19C0 */ jalr   $t9
/* 19C4 */ sw     $a0, 0x30($sp)
/* 19C8 */ lw     $gp, 0x18($sp)
/* 19CC */ lw     $a0, 0x30($sp)
/* 19D0 */ sb     $zero, 0x33A($s0)
/* 19D4 */ lb     $v1, 0x272($s0)
.L19D8:
/* 19D8 */ beqz   $v1, .L19FC
/* 19DC */ nop
/* 19E0 */ lw     $t9, GOT_text($gp)
/* 19E4 */ sw     $a0, 0x30($sp)
/* 19E8 */ addiu  $t9, $t9, %lo(RopeBaddie_playHurtSound)
/* 19EC */ jalr   $t9
/* 19F0 */ nop
/* 19F4 */ lw     $gp, 0x18($sp)
/* 19F8 */ lw     $a0, 0x30($sp)
.L19FC:
/* 19FC */ lw     $at, GOT_ro($gp)
/* 1A00 */ mtc1   $zero, $f6
/* 1A04 */ lwc1   $f4, %lo(ro_2C)($at)
/* 1A08 */ ori    $at, $zero, 0x8001
/* 1A0C */ swc1   $f4, 0x298($s0)
/* 1A10 */ lw     $t7, 0x24($sp)
/* 1A14 */ lh     $t8, 0x0($a0)
/* 1A18 */ lh     $v1, 0x58($t7)
/* 1A1C */ andi   $t9, $v1, 0xFFFF
/* 1A20 */ subu   $v0, $t8, $t9
/* 1A24 */ slt    $at, $v0, $at
/* 1A28 */ bnez   $at, .L1A38
/* 1A2C */ lui    $at, 0xFFFF
/* 1A30 */ ori    $at, $at, 0x1
/* 1A34 */ addu   $v0, $v0, $at
.L1A38:
/* 1A38 */ slti   $at, $v0, -0x8000
/* 1A3C */ beqz   $at, .L1A48
/* 1A40 */ ori    $at, $zero, 0xFFFF
/* 1A44 */ addu   $v0, $v0, $at
.L1A48:
/* 1A48 */ slti   $at, $v0, 0x3FFD
/* 1A4C */ beqz   $at, .L1A60
/* 1A50 */ sh     $v1, 0x0($a0)
/* 1A54 */ slti   $at, $v0, -0x3FFC
/* 1A58 */ beql   $at, $zero, .L1A74
/* 1A5C */ lb     $t2, 0x33A($s0)
.L1A60:
/* 1A60 */ lh     $t0, 0x0($a0)
/* 1A64 */ ori    $at, $zero, 0x8000
/* 1A68 */ addu   $t1, $t0, $at
/* 1A6C */ sh     $t1, 0x0($a0)
/* 1A70 */ lb     $t2, 0x33A($s0)
.L1A74:
/* 1A74 */ mtc1   $zero, $f8
/* 1A78 */ swc1   $f6, 0x278($s0)
/* 1A7C */ beqz   $t2, .L1A8C
/* 1A80 */ swc1   $f8, 0x27C($s0)
/* 1A84 */ b      .L1A90
/* 1A88 */ addiu  $v0, $zero, 0x1
.L1A8C:
/* 1A8C */ or     $v0, $zero, $zero
.L1A90:
/* 1A90 */ lw     $ra, 0x1C($sp)
/* 1A94 */ lw     $s0, 0x14($sp)
/* 1A98 */ addiu  $sp, $sp, 0x30
/* 1A9C */ jr     $ra
/* 1AA0 */ nop

# move state 8: animation 8; its event drops the item
glabel RopeBaddie_moveStateDie
/* 1AA4 */ lui    $gp, 0x0
/* 1AA8 */ ori    $gp, $gp, 0x0
/* 1AAC */ nop
/* 1AB0 */ addiu  $sp, $sp, -0x38
/* 1AB4 */ sw     $s0, 0x24($sp)
/* 1AB8 */ or     $s0, $a1, $zero
/* 1ABC */ sw     $ra, 0x2C($sp)
/* 1AC0 */ sw     $gp, 0x28($sp)
/* 1AC4 */ sw     $a0, 0x38($sp)
/* 1AC8 */ sw     $a2, 0x40($sp)
/* 1ACC */ lw     $t6, 0x38($sp)
/* 1AD0 */ lw     $t7, 0xB8($t6)
/* 1AD4 */ or     $a0, $t6, $zero
/* 1AD8 */ sw     $t7, 0x34($sp)
/* 1ADC */ lb     $t8, 0x272($s0)
/* 1AE0 */ beqz   $t8, .L1B04
/* 1AE4 */ nop
/* 1AE8 */ lw     $t9, GOT_objSetAnim($gp)
/* 1AEC */ addiu  $a1, $zero, 0x8
/* 1AF0 */ addiu  $a2, $zero, 0x0
/* 1AF4 */ jalr   $t9
/* 1AF8 */ or     $a3, $zero, $zero
/* 1AFC */ lw     $gp, 0x28($sp)
/* 1B00 */ sb     $zero, 0x33A($s0)
.L1B04:
/* 1B04 */ lw     $at, GOT_ro($gp)
/* 1B08 */ lw     $t9, 0x308($s0)
/* 1B0C */ lwc1   $f4, %lo(ro_30)($at)
/* 1B10 */ andi   $t0, $t9, 0x200
/* 1B14 */ beqz   $t0, .L1B94
/* 1B18 */ swc1   $f4, 0x298($s0)
/* 1B1C */ lw     $t1, GOT_gDLL_amsfx($gp)
/* 1B20 */ sw     $zero, 0x10($sp)
/* 1B24 */ sw     $zero, 0x14($sp)
/* 1B28 */ lw     $t1, 0x0($t1)
/* 1B2C */ sw     $zero, 0x18($sp)
/* 1B30 */ lw     $a0, 0x38($sp)
/* 1B34 */ lw     $t2, 0x0($t1)
/* 1B38 */ addiu  $a1, $zero, 0xB1F
/* 1B3C */ addiu  $a2, $zero, 0x7F
/* 1B40 */ lw     $t9, 0xC($t2)  # gDLL_amsfx[2]
/* 1B44 */ or     $a3, $zero, $zero
/* 1B48 */ jalr   $t9
/* 1B4C */ nop
/* 1B50 */ lw     $gp, 0x28($sp)
/* 1B54 */ lw     $t3, 0x308($s0)
/* 1B58 */ addiu  $at, $zero, -0x201
/* 1B5C */ lw     $t7, GOT_gDLL_baddiecontrol($gp)
/* 1B60 */ and    $t4, $t3, $at
/* 1B64 */ sw     $t4, 0x308($s0)
/* 1B68 */ lw     $t7, 0x0($t7)
/* 1B6C */ lw     $t5, 0x34($sp)
/* 1B70 */ lw     $a0, 0x38($sp)
/* 1B74 */ lw     $t8, 0x0($t7)
/* 1B78 */ addiu  $a2, $zero, -0x1
/* 1B7C */ addiu  $a3, $zero, 0x1
/* 1B80 */ lw     $t9, 0x4C($t8)  # gDLL_baddiecontrol[18]
/* 1B84 */ lh     $a1, 0x3E0($t5)
/* 1B88 */ jalr   $t9
/* 1B8C */ nop
/* 1B90 */ lw     $gp, 0x28($sp)
.L1B94:
/* 1B94 */ or     $v0, $zero, $zero
/* 1B98 */ lw     $ra, 0x2C($sp)
/* 1B9C */ lw     $s0, 0x24($sp)
/* 1BA0 */ addiu  $sp, $sp, 0x38
/* 1BA4 */ jr     $ra
/* 1BA8 */ nop

# move state 9: comes back with sound, particle flag 0x100 and full visibility
glabel RopeBaddie_moveStateAppear
/* 1BAC */ lui    $gp, 0x0
/* 1BB0 */ ori    $gp, $gp, 0x0
/* 1BB4 */ nop
/* 1BB8 */ addiu  $sp, $sp, -0x38
/* 1BBC */ sw     $s0, 0x24($sp)
/* 1BC0 */ mtc1   $zero, $f0
/* 1BC4 */ or     $s0, $a1, $zero
/* 1BC8 */ sw     $ra, 0x2C($sp)
/* 1BCC */ sw     $gp, 0x28($sp)
/* 1BD0 */ sw     $a2, 0x40($sp)
/* 1BD4 */ lw     $at, GOT_ro($gp)
/* 1BD8 */ lw     $v0, 0xB8($a0)
/* 1BDC */ lb     $t6, 0x272($s0)
/* 1BE0 */ sb     $zero, 0x341($s0)
/* 1BE4 */ lwc1   $f4, %lo(ro_34)($at)
/* 1BE8 */ swc1   $f0, 0x278($s0)
/* 1BEC */ swc1   $f0, 0x27C($s0)
/* 1BF0 */ beqz   $t6, .L1C94
/* 1BF4 */ swc1   $f4, 0x298($s0)
/* 1BF8 */ lw     $t7, GOT_gDLL_amsfx($gp)
/* 1BFC */ sw     $zero, 0x10($sp)
/* 1C00 */ sw     $zero, 0x14($sp)
/* 1C04 */ lw     $t7, 0x0($t7)
/* 1C08 */ sw     $zero, 0x18($sp)
/* 1C0C */ sw     $v0, 0x34($sp)
/* 1C10 */ sw     $a0, 0x38($sp)
/* 1C14 */ lw     $t8, 0x0($t7)
/* 1C18 */ addiu  $a1, $zero, 0xB20
/* 1C1C */ addiu  $a2, $zero, 0x7F
/* 1C20 */ lw     $t9, 0xC($t8)  # gDLL_amsfx[2]
/* 1C24 */ or     $a3, $zero, $zero
/* 1C28 */ jalr   $t9
/* 1C2C */ nop
/* 1C30 */ lb     $t0, 0x272($s0)
/* 1C34 */ mtc1   $zero, $f0
/* 1C38 */ lw     $gp, 0x28($sp)
/* 1C3C */ beqz   $t0, .L1C6C
/* 1C40 */ lw     $v0, 0x34($sp)
/* 1C44 */ lw     $t9, GOT_objSetAnim($gp)
/* 1C48 */ mfc1   $a2, $f0
/* 1C4C */ lw     $a0, 0x38($sp)
/* 1C50 */ addiu  $a1, $zero, 0x2
/* 1C54 */ or     $a3, $zero, $zero
/* 1C58 */ jalr   $t9
/* 1C5C */ sw     $v0, 0x34($sp)
/* 1C60 */ lw     $gp, 0x28($sp)
/* 1C64 */ lw     $v0, 0x34($sp)
/* 1C68 */ sb     $zero, 0x33A($s0)
.L1C6C:
/* 1C6C */ lw     $at, GOT_ro($gp)
/* 1C70 */ addiu  $t1, $zero, 0xFF
/* 1C74 */ lwc1   $f6, %lo(ro_38)($at)
/* 1C78 */ sb     $zero, 0x33A($s0)
/* 1C7C */ swc1   $f6, 0x298($s0)
/* 1C80 */ lw     $t2, 0x38($sp)
/* 1C84 */ sb     $t1, 0x36($t2)
/* 1C88 */ lhu    $t3, 0x3B2($v0)
/* 1C8C */ ori    $t4, $t3, 0x100
/* 1C90 */ sh     $t4, 0x3B2($v0)
.L1C94:
/* 1C94 */ lb     $t5, 0x33A($s0)
/* 1C98 */ lw     $ra, 0x2C($sp)
/* 1C9C */ or     $v0, $zero, $zero
/* 1CA0 */ beqz   $t5, .L1CB0
/* 1CA4 */ nop
/* 1CA8 */ b      .L1CB0
/* 1CAC */ addiu  $v0, $zero, 0x1
.L1CB0:
/* 1CB0 */ lw     $s0, 0x24($sp)
/* 1CB4 */ jr     $ra
/* 1CB8 */ addiu  $sp, $sp, 0x38

# state 0: when the enemy is on the same rope: turns to him, then fight state 2
glabel RopeBaddie_statePatrol
/* 1CBC */ lui    $gp, 0x0
/* 1CC0 */ ori    $gp, $gp, 0x0
/* 1CC4 */ nop
/* 1CC8 */ addiu  $sp, $sp, -0x40
/* 1CCC */ sw     $s0, 0x1C($sp)
/* 1CD0 */ or     $s0, $a1, $zero
/* 1CD4 */ sw     $ra, 0x24($sp)
/* 1CD8 */ sw     $gp, 0x20($sp)
/* 1CDC */ sw     $a0, 0x40($sp)
/* 1CE0 */ sw     $a2, 0x48($sp)
/* 1CE4 */ lw     $t6, 0x40($sp)
/* 1CE8 */ lw     $a2, 0x2C8($s0)
/* 1CEC */ lw     $v0, 0xB8($t6)
/* 1CF0 */ beqz   $a2, .L1DF8
/* 1CF4 */ lw     $v1, 0x3F4($v0)
/* 1CF8 */ sw     $v1, 0x38($sp)
/* 1CFC */ lw     $t7, 0x68($a2)
/* 1D00 */ or     $a0, $a2, $zero
/* 1D04 */ lw     $t8, 0x0($t7)
/* 1D08 */ lw     $t9, 0xB8($t8)
/* 1D0C */ jalr   $t9
/* 1D10 */ nop
/* 1D14 */ lw     $v1, 0x38($sp)
/* 1D18 */ lw     $gp, 0x20($sp)
/* 1D1C */ lw     $t0, 0x38($v1)
/* 1D20 */ bnel   $v0, $t0, .L1DFC
/* 1D24 */ or     $v0, $zero, $zero
/* 1D28 */ lh     $t1, 0x26C($s0)
/* 1D2C */ addiu  $at, $zero, 0x2
/* 1D30 */ beq    $t1, $at, .L1DF8
/* 1D34 */ lui    $at, 0x4080
/* 1D38 */ mtc1   $at, $f4
/* 1D3C */ lw     $at, GOT_D_8008C958($gp)
/* 1D40 */ lh     $t2, 0x322($s0)
/* 1D44 */ addiu  $t3, $sp, 0x34
/* 1D48 */ lwc1   $f6, 0x0($at)
/* 1D4C */ mtc1   $t2, $f10
/* 1D50 */ mul.s  $f8, $f4, $f6
/* 1D54 */ cvt.s.w $f16, $f10
/* 1D58 */ c.lt.s $f8, $f16
/* 1D5C */ nop
/* 1D60 */ bc1fl  .L1DFC
/* 1D64 */ or     $v0, $zero, $zero
/* 1D68 */ lw     $t5, GOT_gDLL_baddiecontrol($gp)
/* 1D6C */ lw     $a1, 0x2C8($s0)
/* 1D70 */ addiu  $t4, $sp, 0x32
/* 1D74 */ lw     $t5, 0x0($t5)
/* 1D78 */ sw     $t4, 0x14($sp)
/* 1D7C */ sw     $t3, 0x10($sp)
/* 1D80 */ lw     $t6, 0x0($t5)
/* 1D84 */ lw     $a0, 0x40($sp)
/* 1D88 */ addiu  $a2, $zero, 0x10
/* 1D8C */ lw     $t9, 0x14($t6)  # gDLL_baddiecontrol[4]
/* 1D90 */ addiu  $a3, $sp, 0x36
/* 1D94 */ jalr   $t9
/* 1D98 */ nop
/* 1D9C */ lhu    $v0, 0x36($sp)
/* 1DA0 */ lw     $gp, 0x20($sp)
/* 1DA4 */ slti   $at, $v0, 0x4
/* 1DA8 */ bnez   $at, .L1DB8
/* 1DAC */ slti   $at, $v0, 0xC
/* 1DB0 */ bnez   $at, .L1DC0
/* 1DB4 */ nop
.L1DB8:
/* 1DB8 */ b      .L1DFC
/* 1DBC */ addiu  $v0, $zero, 0x3
.L1DC0:
/* 1DC0 */ lw     $t7, GOT_gDLL_objfsa($gp)
/* 1DC4 */ lw     $a0, 0x40($sp)
/* 1DC8 */ or     $a1, $s0, $zero
/* 1DCC */ lw     $t7, 0x0($t7)
/* 1DD0 */ addiu  $a2, $zero, 0x2
/* 1DD4 */ lw     $t8, 0x0($t7)
/* 1DD8 */ lw     $t9, 0x14($t8)  # gDLL_objfsa[4]
/* 1DDC */ jalr   $t9
/* 1DE0 */ nop
/* 1DE4 */ lw     $gp, 0x20($sp)
/* 1DE8 */ lw     $at, GOT_ro($gp)
/* 1DEC */ lwc1   $f18, %lo(ro_3C)($at)
/* 1DF0 */ sb     $zero, 0x33A($s0)
/* 1DF4 */ swc1   $f18, 0x298($s0)
.L1DF8:
/* 1DF8 */ or     $v0, $zero, $zero
.L1DFC:
/* 1DFC */ lw     $ra, 0x24($sp)
/* 1E00 */ lw     $s0, 0x1C($sp)
/* 1E04 */ addiu  $sp, $sp, 0x40
/* 1E08 */ jr     $ra
/* 1E0C */ nop

# state 1: runs move state 9, then state 0
glabel RopeBaddie_stateAppear
/* 1E10 */ lui    $gp, 0x0
/* 1E14 */ ori    $gp, $gp, 0x0
/* 1E18 */ nop
/* 1E1C */ addiu  $sp, $sp, -0x20
/* 1E20 */ sw     $ra, 0x1C($sp)
/* 1E24 */ sw     $gp, 0x18($sp)
/* 1E28 */ sw     $a2, 0x28($sp)
/* 1E2C */ lb     $t6, 0x273($a1)
/* 1E30 */ beql   $t6, $zero, .L1E64
/* 1E34 */ lb     $t0, 0x33A($a1)
/* 1E38 */ lw     $t7, GOT_gDLL_objfsa($gp)
/* 1E3C */ sw     $a1, 0x24($sp)
/* 1E40 */ addiu  $a2, $zero, 0x9
/* 1E44 */ lw     $t7, 0x0($t7)
/* 1E48 */ lw     $t8, 0x0($t7)
/* 1E4C */ lw     $t9, 0x14($t8)  # gDLL_objfsa[4]
/* 1E50 */ jalr   $t9
/* 1E54 */ nop
/* 1E58 */ lw     $gp, 0x18($sp)
/* 1E5C */ lw     $a1, 0x24($sp)
/* 1E60 */ lb     $t0, 0x33A($a1)
.L1E64:
/* 1E64 */ lw     $ra, 0x1C($sp)
/* 1E68 */ or     $v0, $zero, $zero
/* 1E6C */ beqz   $t0, .L1E7C
/* 1E70 */ nop
/* 1E74 */ b      .L1E7C
/* 1E78 */ addiu  $v0, $zero, 0x1
.L1E7C:
/* 1E7C */ jr     $ra
/* 1E80 */ addiu  $sp, $sp, 0x20

# state 2: keeps 45 away from the enemy and attacks there; back to state 0 if he leaves the rope
glabel RopeBaddie_stateFight
/* 1E84 */ lui    $gp, 0x0
/* 1E88 */ ori    $gp, $gp, 0x0
/* 1E8C */ nop
/* 1E90 */ addiu  $sp, $sp, -0x38
/* 1E94 */ sw     $ra, 0x24($sp)
/* 1E98 */ sw     $gp, 0x20($sp)
/* 1E9C */ sdc1   $f20, 0x18($sp)
/* 1EA0 */ sw     $a2, 0x40($sp)
/* 1EA4 */ or     $a3, $a0, $zero
/* 1EA8 */ lw     $a2, 0x2C8($a1)
/* 1EAC */ beqz   $a2, .L1EEC
/* 1EB0 */ nop
/* 1EB4 */ sw     $a1, 0x3C($sp)
/* 1EB8 */ sw     $a2, 0x30($sp)
/* 1EBC */ sw     $a3, 0x38($sp)
/* 1EC0 */ lw     $t6, 0x68($a2)
/* 1EC4 */ or     $a0, $a2, $zero
/* 1EC8 */ lw     $t7, 0x0($t6)
/* 1ECC */ lw     $t9, 0xB8($t7)
/* 1ED0 */ jalr   $t9
/* 1ED4 */ nop
/* 1ED8 */ lw     $gp, 0x20($sp)
/* 1EDC */ lw     $a1, 0x3C($sp)
/* 1EE0 */ lw     $a2, 0x30($sp)
/* 1EE4 */ bnez   $v0, .L1F18
/* 1EE8 */ lw     $a3, 0x38($sp)
.L1EEC:
/* 1EEC */ lw     $t8, GOT_gDLL_objfsa($gp)
/* 1EF0 */ or     $a0, $a3, $zero
/* 1EF4 */ or     $a2, $zero, $zero
/* 1EF8 */ lw     $t8, 0x0($t8)
/* 1EFC */ lw     $t0, 0x0($t8)
/* 1F00 */ lw     $t9, 0x14($t0)  # gDLL_objfsa[4]
/* 1F04 */ jalr   $t9
/* 1F08 */ nop
/* 1F0C */ lw     $gp, 0x20($sp)
/* 1F10 */ b      .L2160
/* 1F14 */ addiu  $v0, $zero, 0x1
.L1F18:
/* 1F18 */ lh     $t1, 0x26C($a1)
/* 1F1C */ addiu  $at, $zero, 0x6
/* 1F20 */ beql   $t1, $at, .L2160
/* 1F24 */ or     $v0, $zero, $zero
/* 1F28 */ lwc1   $f4, 0xC($a3)
/* 1F2C */ lwc1   $f6, 0xC($a2)
/* 1F30 */ lwc1   $f8, 0x14($a3)
/* 1F34 */ lwc1   $f10, 0x14($a2)
/* 1F38 */ sub.s  $f20, $f4, $f6
/* 1F3C */ lw     $t9, GOT_arctan2f($gp)
/* 1F40 */ sw     $a3, 0x38($sp)
/* 1F44 */ sub.s  $f14, $f8, $f10
/* 1F48 */ mov.s  $f12, $f20
/* 1F4C */ sw     $a1, 0x3C($sp)
/* 1F50 */ jalr   $t9
/* 1F54 */ swc1   $f14, 0x28($sp)
/* 1F58 */ lw     $a3, 0x38($sp)
/* 1F5C */ lw     $gp, 0x20($sp)
/* 1F60 */ lw     $a1, 0x3C($sp)
/* 1F64 */ lh     $t2, 0x0($a3)
/* 1F68 */ lwc1   $f14, 0x28($sp)
/* 1F6C */ subu   $v1, $v0, $t2
/* 1F70 */ andi   $t3, $v1, 0xFFFF
/* 1F74 */ slti   $at, $t3, 0x4001
/* 1F78 */ bnez   $at, .L1F98
/* 1F7C */ ori    $at, $zero, 0xC000
/* 1F80 */ slt    $at, $t3, $at
/* 1F84 */ beqz   $at, .L1F98
/* 1F88 */ lui    $at, 0xC2C8
/* 1F8C */ mtc1   $at, $f20
/* 1F90 */ b      .L1FD0
/* 1F94 */ mtc1   $zero, $f6
.L1F98:
/* 1F98 */ mul.s  $f16, $f20, $f20
/* 1F9C */ lw     $t9, GOT_sqrtf($gp)
/* 1FA0 */ sw     $a1, 0x3C($sp)
/* 1FA4 */ mul.s  $f18, $f14, $f14
/* 1FA8 */ sw     $a3, 0x38($sp)
/* 1FAC */ jalr   $t9
/* 1FB0 */ add.s  $f12, $f16, $f18
/* 1FB4 */ lui    $at, 0x4234
/* 1FB8 */ mtc1   $at, $f4
/* 1FBC */ lw     $gp, 0x20($sp)
/* 1FC0 */ lw     $a1, 0x3C($sp)
/* 1FC4 */ lw     $a3, 0x38($sp)
/* 1FC8 */ sub.s  $f20, $f0, $f4
/* 1FCC */ mtc1   $zero, $f6
.L1FD0:
/* 1FD0 */ lui    $at, 0x3F80
/* 1FD4 */ mtc1   $at, $f8
/* 1FD8 */ c.lt.s $f20, $f6
/* 1FDC */ nop
/* 1FE0 */ bc1fl  .L1FF4
/* 1FE4 */ mov.s  $f0, $f20
/* 1FE8 */ b      .L1FF4
/* 1FEC */ neg.s  $f0, $f20
/* 1FF0 */ mov.s  $f0, $f20
.L1FF4:
/* 1FF4 */ c.lt.s $f0, $f8
/* 1FF8 */ nop
/* 1FFC */ bc1fl  .L205C
/* 2000 */ lh     $v0, 0x26C($a1)
/* 2004 */ lh     $v0, 0x26C($a1)
/* 2008 */ addiu  $at, $zero, 0x1
/* 200C */ beq    $v0, $at, .L2028
/* 2010 */ addiu  $at, $zero, 0x5
/* 2014 */ bnel   $v0, $at, .L205C
/* 2018 */ lh     $v0, 0x26C($a1)
/* 201C */ lb     $t4, 0x33A($a1)
/* 2020 */ beql   $t4, $zero, .L205C
/* 2024 */ lh     $v0, 0x26C($a1)
.L2028:
/* 2028 */ lw     $t5, GOT_gDLL_objfsa($gp)
/* 202C */ sw     $a1, 0x3C($sp)
/* 2030 */ or     $a0, $a3, $zero
/* 2034 */ lw     $t5, 0x0($t5)
/* 2038 */ addiu  $a2, $zero, 0x6
/* 203C */ lw     $t6, 0x0($t5)
/* 2040 */ lw     $t9, 0x14($t6)  # gDLL_objfsa[4]
/* 2044 */ jalr   $t9
/* 2048 */ nop
/* 204C */ lw     $gp, 0x20($sp)
/* 2050 */ b      .L2118
/* 2054 */ lw     $a1, 0x3C($sp)
/* 2058 */ lh     $v0, 0x26C($a1)
.L205C:
/* 205C */ addiu  $at, $zero, 0x1
/* 2060 */ beq    $v0, $at, .L2118
/* 2064 */ lui    $at, 0x4020
/* 2068 */ mtc1   $at, $f10
/* 206C */ addiu  $at, $zero, 0x4
/* 2070 */ c.lt.s $f10, $f20
/* 2074 */ nop
/* 2078 */ bc1fl  .L20D4
/* 207C */ lui    $at, 0xC020
/* 2080 */ beq    $v0, $at, .L20D0
/* 2084 */ addiu  $at, $zero, 0x5
/* 2088 */ bne    $v0, $at, .L209C
/* 208C */ nop
/* 2090 */ lb     $t7, 0x33A($a1)
/* 2094 */ beql   $t7, $zero, .L20D4
/* 2098 */ lui    $at, 0xC020
.L209C:
/* 209C */ lw     $t8, GOT_gDLL_objfsa($gp)
/* 20A0 */ sw     $a1, 0x3C($sp)
/* 20A4 */ sw     $a3, 0x38($sp)
/* 20A8 */ lw     $t8, 0x0($t8)
/* 20AC */ or     $a0, $a3, $zero
/* 20B0 */ addiu  $a2, $zero, 0x1
/* 20B4 */ lw     $t0, 0x0($t8)
/* 20B8 */ lw     $t9, 0x14($t0)  # gDLL_objfsa[4]
/* 20BC */ jalr   $t9
/* 20C0 */ nop
/* 20C4 */ lw     $gp, 0x20($sp)
/* 20C8 */ lw     $a1, 0x3C($sp)
/* 20CC */ lw     $a3, 0x38($sp)
.L20D0:
/* 20D0 */ lui    $at, 0xC020
.L20D4:
/* 20D4 */ mtc1   $at, $f16
/* 20D8 */ nop
/* 20DC */ c.lt.s $f20, $f16
/* 20E0 */ nop
/* 20E4 */ bc1fl  .L211C
/* 20E8 */ lh     $t3, 0x26C($a1)
/* 20EC */ lw     $t1, GOT_gDLL_objfsa($gp)
/* 20F0 */ sw     $a1, 0x3C($sp)
/* 20F4 */ or     $a0, $a3, $zero
/* 20F8 */ lw     $t1, 0x0($t1)
/* 20FC */ addiu  $a2, $zero, 0x1
/* 2100 */ lw     $t2, 0x0($t1)
/* 2104 */ lw     $t9, 0x14($t2)  # gDLL_objfsa[4]
/* 2108 */ jalr   $t9
/* 210C */ nop
/* 2110 */ lw     $gp, 0x20($sp)
/* 2114 */ lw     $a1, 0x3C($sp)
.L2118:
/* 2118 */ lh     $t3, 0x26C($a1)
.L211C:
/* 211C */ addiu  $at, $zero, 0x1
/* 2120 */ bnel   $t3, $at, .L2160
/* 2124 */ or     $v0, $zero, $zero
/* 2128 */ mtc1   $zero, $f18
/* 212C */ nop
/* 2130 */ c.lt.s $f18, $f20
/* 2134 */ nop
/* 2138 */ bc1f   .L2150
/* 213C */ nop
/* 2140 */ lw     $at, GOT_ro($gp)
/* 2144 */ lwc1   $f4, %lo(ro_40)($at)
/* 2148 */ b      .L215C
/* 214C */ swc1   $f4, 0x298($a1)
.L2150:
/* 2150 */ lw     $at, GOT_ro($gp)
/* 2154 */ lwc1   $f6, %lo(ro_44)($at)
/* 2158 */ swc1   $f6, 0x298($a1)
.L215C:
/* 215C */ or     $v0, $zero, $zero
.L2160:
/* 2160 */ lw     $ra, 0x24($sp)
/* 2164 */ ldc1   $f20, 0x18($sp)
/* 2168 */ addiu  $sp, $sp, 0x38
/* 216C */ jr     $ra
/* 2170 */ nop

# state 3: no life left: state 4, else state 0
glabel RopeBaddie_stateHurt
/* 2174 */ sw     $a0, 0x0($sp)
/* 2178 */ sw     $a2, 0x8($sp)
/* 217C */ lb     $t6, 0x348($a1)
/* 2180 */ addiu  $v0, $zero, 0x1
/* 2184 */ bgtz   $t6, .L2194
/* 2188 */ nop
/* 218C */ jr     $ra
/* 2190 */ addiu  $v0, $zero, 0x5
.L2194:
/* 2194 */ jr     $ra
/* 2198 */ nop

# state 4: runs move state 8 until invisible, then state 5
glabel RopeBaddie_stateDie
/* 219C */ lui    $gp, 0x0
/* 21A0 */ ori    $gp, $gp, 0x0
/* 21A4 */ nop
/* 21A8 */ addiu  $sp, $sp, -0x20
/* 21AC */ sw     $ra, 0x1C($sp)
/* 21B0 */ sw     $gp, 0x18($sp)
/* 21B4 */ sw     $a2, 0x28($sp)
/* 21B8 */ lb     $t6, 0x273($a1)
/* 21BC */ beql   $t6, $zero, .L2224
/* 21C0 */ lbu    $t2, 0x36($a0)
/* 21C4 */ lw     $t7, GOT_gDLL_objfsa($gp)
/* 21C8 */ sw     $a0, 0x20($sp)
/* 21CC */ sw     $a1, 0x24($sp)
/* 21D0 */ lw     $t7, 0x0($t7)
/* 21D4 */ addiu  $a2, $zero, 0x8
/* 21D8 */ lw     $t8, 0x0($t7)
/* 21DC */ lw     $t9, 0x14($t8)  # gDLL_objfsa[4]
/* 21E0 */ jalr   $t9
/* 21E4 */ nop
/* 21E8 */ lw     $a1, 0x24($sp)
/* 21EC */ lw     $gp, 0x18($sp)
/* 21F0 */ lw     $a0, 0x20($sp)
/* 21F4 */ sw     $zero, 0x2C8($a1)
/* 21F8 */ sb     $zero, 0x25B($a1)
/* 21FC */ sb     $zero, 0x33D($a1)
/* 2200 */ lw     $t9, GOT_objHitsOff($gp)
/* 2204 */ jalr   $t9
/* 2208 */ nop
/* 220C */ lw     $a0, 0x20($sp)
/* 2210 */ lw     $gp, 0x18($sp)
/* 2214 */ lbu    $t0, 0xAF($a0)
/* 2218 */ ori    $t1, $t0, 0x8
/* 221C */ sb     $t1, 0xAF($a0)
/* 2220 */ lbu    $t2, 0x36($a0)
.L2224:
/* 2224 */ or     $v0, $zero, $zero
/* 2228 */ bnez   $t2, .L2254
/* 222C */ nop
/* 2230 */ lw     $t3, 0x4C($a0)
/* 2234 */ bnez   $t3, .L224C
/* 2238 */ nop
/* 223C */ lw     $t9, GOT_objFreeObject($gp)
/* 2240 */ jalr   $t9
/* 2244 */ nop
/* 2248 */ lw     $gp, 0x18($sp)
.L224C:
/* 224C */ b      .L2254
/* 2250 */ addiu  $v0, $zero, 0x6
.L2254:
/* 2254 */ lw     $ra, 0x1C($sp)
/* 2258 */ addiu  $sp, $sp, 0x20
/* 225C */ jr     $ra
/* 2260 */ nop

# state 5: sets its game bits
glabel RopeBaddie_stateDead
/* 2264 */ lui    $gp, 0x0
/* 2268 */ ori    $gp, $gp, 0x0
/* 226C */ nop
/* 2270 */ addiu  $sp, $sp, -0x28
/* 2274 */ sw     $ra, 0x1C($sp)
/* 2278 */ sw     $gp, 0x18($sp)
/* 227C */ sw     $a2, 0x30($sp)
/* 2280 */ lb     $t6, 0x273($a1)
/* 2284 */ lw     $v0, 0xB8($a0)
/* 2288 */ beql   $t6, $zero, .L22CC
/* 228C */ or     $v0, $zero, $zero
/* 2290 */ sb     $zero, 0x3B4($v0)
/* 2294 */ lw     $t9, GOT_bitTableSet($gp)
/* 2298 */ lh     $a0, 0x39E($v0)
/* 229C */ sw     $v0, 0x24($sp)
/* 22A0 */ jalr   $t9
/* 22A4 */ or     $a1, $zero, $zero
/* 22A8 */ lw     $gp, 0x18($sp)
/* 22AC */ lw     $v0, 0x24($sp)
/* 22B0 */ addiu  $a1, $zero, 0x1
/* 22B4 */ lw     $t9, GOT_bitTableSet($gp)
/* 22B8 */ lh     $a0, 0x39C($v0)
/* 22BC */ jalr   $t9
/* 22C0 */ nop
/* 22C4 */ lw     $gp, 0x18($sp)
/* 22C8 */ or     $v0, $zero, $zero
.L22CC:
/* 22CC */ lw     $ra, 0x1C($sp)
/* 22D0 */ addiu  $sp, $sp, 0x28
/* 22D4 */ jr     $ra
/* 22D8 */ nop
/* 22DC */ nop

dll_rodata
ro_0:
    .word 0x3DCCCCCD  # 0.1f
ro_4:
    .word 0x3DCCCCCD  # 0.1f
ro_8:
    .word 0x3E99999A  # 0.3f
ro_C:
    .word 0x40D66666  # 6.7f
ro_10:
    .word 0x3CF5C28F  # 0.03f
ro_14:
    .word 0x4249999A  # 50.4f
ro_18:
    .word 0x3CF5C28F  # 0.03f
ro_1C:
    .word 0x3CCCCCCD  # 0.025f
ro_20:
    .word 0x3CF5C28F  # 0.03f
ro_24:
    .word 0x3CF5C28F  # 0.03f
ro_28:
    .word 0x3CF5C28F  # 0.03f
ro_2C:
    .word 0x3C9374BC  # 0.018f
ro_30:
    .word 0x3D449BA6  # 0.048f
ro_34:
    .word 0x3C23D70A  # 0.01f
ro_38:
    .word 0x3CCCCCCD  # 0.025f
ro_3C:
    .word 0x3CE56042  # 0.028f
ro_40:
    .word 0x3D23D70A  # 0.04f
ro_44:
    .word 0xBD8F5C29  # -0.07f
    .word 0x00000000
    .word 0x00000000

dll_data
data_0:
    .word 0x00000007
    .word 0x00000007
    .word 0x00000007
    .word 0x00000007
    .word 0x00000007
    .word 0x00000007
    .word 0x00000007
    .word 0x00000007
    .word 0x00000007
    .word 0x00000007
    .word 0x00000007
    .word 0x00000007
    .word 0x00000007
    .word 0x00000007
    .word 0x00000007
    .word 0x00000007
    .word 0x00000007
    .word 0x00000007
    .word 0x00000007
    .word 0x00000007
    .word 0x00000007
    .word 0x00000007
    .word 0x00000007
    .word 0x00000007
    .word 0x00000007
    .word 0x00000007
    .word 0x00000007
    .word 0x00000007
data_70:
    .word 0xFFFFFFFF
    .word 0xFFFFFFFF
    .word 0xFFFFFFFF
    .word 0xFFFFFFFF
    .word 0xFFFFFFFF
    .word 0xFFFFFFFF
    .word 0xFFFFFFFF
data_8C:
    .word 0x00000483
    .word 0x00000484
    .word 0x00000486
data_98:
    .word 0x00000485
    .word 0x00000000

dll_bss
bss_0: .space 0x28
bss_28: .space 0x18
