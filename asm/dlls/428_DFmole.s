# DLL 428 (id 0x80DB): DFmole (objects: DFmole)
# text 0x1A80, rodata 0x40, data 0x10, bss 0x40
.include "dll.inc"

dll_header 7, 1, 1
dll_ctor   DFmole_ctor
dll_dtor   DFmole_dtor
dll_export DFmole_setup  # 0
dll_export DFmole_control  # 1
dll_export DFmole_update  # 2
dll_export DFmole_print  # 3
dll_export DFmole_free  # 4
dll_export DFmole_getModelFlags  # 5
dll_export DFmole_getStateSize  # 6
dll_header_end

dll_got
got_import gDLL_baddiecontrol, 0x10
got_import gDLL_objfsa, 0x14
got_import objDrawModel, 0x18
got_import objFreeObjectType, 0x1C
got_import objFreeObject, 0x20
got_import sqrtf, 0x24
got_import objGetPlayer, 0x28
got_import vec3fDistance, 0x2C
got_import objSetAnim, 0x30
got_import objGetGroup, 0x34
got_import gDLL_curves, 0x38
got_import gDLL_amsfx, 0x3C
got_import mathRnd, 0x40
got_import objAddHit, 0x44
got_import bitTableGet, 0x48
got_import bitTableSet, 0x4C
got_import curveMoveAdvance, 0x50
got_import arctan2f, 0x54
got_import bcopy, 0x58
got_import voxPathUpdate, 0x5C
dll_gp_relocs
    .word DFmole_initStates
    .word DFmole_ctor
    .word DFmole_setup
    .word DFmole_control
    .word DFmole_update
    .word DFmole_print
    .word DFmole_free
    .word DFmole_updateTarget
    .word DFmole_checkTargetLost
    .word DFmole_lookForTarget
    .word DFmole_stateWatch
    .word DFmole_stateHidden
    .word DFmole_stateComeUp
    .word DFmole_stateDigIn
    .word DFmole_stateStartEating
    .word DFmole_stateEat
    .word DFmole_stateFinishEating
    .word DFmole_stateSetPathBit
    .word DFmole_stateWalk
    .word DFmole_logicFollowPath
    .word DFmole_logicTargetGone
    .word DFmole_logicChase
    .word DFmole_logicWaitForTarget
dll_data_relocs
dll_got_end

dll_text

# Fills the tables of nine animation states and six logic states.
glabel DFmole_initStates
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
/* 0030 */ addiu  $t6, $t6, %lo(DFmole_stateWatch)
/* 0034 */ addiu  $t7, $t7, %lo(DFmole_stateHidden)
/* 0038 */ addiu  $t8, $t8, %lo(DFmole_stateComeUp)
/* 003C */ addiu  $t9, $t9, %lo(DFmole_stateDigIn)
/* 0040 */ addiu  $t0, $t0, %lo(DFmole_stateStartEating)
/* 0044 */ sw     $t6, 0x0($v0)
/* 0048 */ sw     $t7, 0x4($v0)
/* 004C */ sw     $t8, 0x8($v0)
/* 0050 */ sw     $t9, 0xC($v0)
/* 0054 */ sw     $t0, 0x10($v0)
/* 0058 */ lw     $t1, GOT_text($gp)
/* 005C */ lw     $t2, GOT_text($gp)
/* 0060 */ lw     $t3, GOT_text($gp)
/* 0064 */ lw     $t4, GOT_text($gp)
/* 0068 */ lw     $t5, GOT_text($gp)
/* 006C */ lw     $t6, GOT_text($gp)
/* 0070 */ lw     $t7, GOT_text($gp)
/* 0074 */ lw     $t8, GOT_text($gp)
/* 0078 */ lw     $t9, GOT_text($gp)
/* 007C */ lw     $t0, GOT_text($gp)
/* 0080 */ addiu  $t1, $t1, %lo(DFmole_stateEat)
/* 0084 */ addiu  $t2, $t2, %lo(DFmole_stateFinishEating)
/* 0088 */ addiu  $t3, $t3, %lo(DFmole_stateSetPathBit)
/* 008C */ addiu  $t4, $t4, %lo(DFmole_stateWalk)
/* 0090 */ addiu  $t5, $t5, %lo(DFmole_logicStart)
/* 0094 */ addiu  $t6, $t6, %lo(DFmole_logicNone)
/* 0098 */ addiu  $t7, $t7, %lo(DFmole_logicFollowPath)
/* 009C */ addiu  $t8, $t8, %lo(DFmole_logicTargetGone)
/* 00A0 */ addiu  $t9, $t9, %lo(DFmole_logicChase)
/* 00A4 */ addiu  $t0, $t0, %lo(DFmole_logicWaitForTarget)
/* 00A8 */ sw     $t1, 0x14($v0)
/* 00AC */ sw     $t2, 0x18($v0)
/* 00B0 */ sw     $t3, 0x1C($v0)
/* 00B4 */ sw     $t4, 0x20($v0)
/* 00B8 */ sw     $t5, 0x0($v1)
/* 00BC */ sw     $t6, 0x4($v1)
/* 00C0 */ sw     $t7, 0x8($v1)
/* 00C4 */ sw     $t8, 0xC($v1)
/* 00C8 */ sw     $t9, 0x10($v1)
/* 00CC */ sw     $t0, 0x14($v1)
/* 00D0 */ jr     $ra
/* 00D4 */ nop

glabel DFmole_ctor
/* 00D8 */ lui    $gp, 0x0
/* 00DC */ ori    $gp, $gp, 0x0
/* 00E0 */ nop
/* 00E4 */ addiu  $sp, $sp, -0x20
/* 00E8 */ sw     $ra, 0x1C($sp)
/* 00EC */ sw     $gp, 0x18($sp)
/* 00F0 */ sw     $a0, 0x20($sp)
/* 00F4 */ lw     $t9, GOT_text($gp)
/* 00F8 */ addiu  $t9, $t9, %lo(DFmole_initStates)
/* 00FC */ jalr   $t9
/* 0100 */ nop
/* 0104 */ lw     $gp, 0x18($sp)
/* 0108 */ lw     $ra, 0x1C($sp)
/* 010C */ addiu  $sp, $sp, 0x20
/* 0110 */ jr     $ra
/* 0114 */ nop

glabel DFmole_dtor
/* 0118 */ sw     $a0, 0x0($sp)
/* 011C */ jr     $ra
/* 0120 */ nop

# export 0
glabel DFmole_setup
/* 0124 */ lui    $gp, 0x0
/* 0128 */ ori    $gp, $gp, 0x0
/* 012C */ nop
/* 0130 */ addiu  $sp, $sp, -0x30
/* 0134 */ sw     $ra, 0x2C($sp)
/* 0138 */ sw     $gp, 0x28($sp)
/* 013C */ sw     $s0, 0x24($sp)
/* 0140 */ lw     $s0, 0xB8($a0)
/* 0144 */ beqz   $a2, .L150
/* 0148 */ addiu  $v0, $zero, 0x16
/* 014C */ addiu  $v0, $zero, 0x17
.L150:
/* 0150 */ lbu    $t6, 0x2B($a1)
/* 0154 */ addiu  $t0, $zero, 0x6
/* 0158 */ addiu  $t1, $zero, 0x102
/* 015C */ andi   $t7, $t6, 0x1
/* 0160 */ bnez   $t7, .L170
/* 0164 */ lui    $at, 0x41A0
/* 0168 */ ori    $t8, $v0, 0x8
/* 016C */ andi   $v0, $t8, 0xFF
.L170:
/* 0170 */ lw     $t2, GOT_gDLL_baddiecontrol($gp)
/* 0174 */ mtc1   $at, $f4
/* 0178 */ sw     $t0, 0x10($sp)
/* 017C */ lw     $t2, 0x0($t2)
/* 0180 */ sw     $t1, 0x14($sp)
/* 0184 */ sw     $v0, 0x18($sp)
/* 0188 */ sw     $a0, 0x30($sp)
/* 018C */ swc1   $f4, 0x1C($sp)
/* 0190 */ lw     $t3, 0x0($t2)
/* 0194 */ or     $a2, $s0, $zero
/* 0198 */ addiu  $a3, $zero, 0x9
/* 019C */ lw     $t9, 0x58($t3)  # gDLL_baddiecontrol[21]
/* 01A0 */ jalr   $t9
/* 01A4 */ nop
/* 01A8 */ lw     $gp, 0x28($sp)
/* 01AC */ lw     $a0, 0x30($sp)
/* 01B0 */ addiu  $t5, $zero, 0x1
/* 01B4 */ lw     $t4, GOT_text($gp)
/* 01B8 */ addiu  $t4, $t4, %lo(DFmole_emptySeqCallback)
/* 01BC */ sw     $t4, 0xBC($a0)
/* 01C0 */ sh     $t5, 0x26C($s0)
/* 01C4 */ sh     $zero, 0x268($s0)
/* 01C8 */ sb     $zero, 0x33A($s0)
/* 01CC */ lw     $ra, 0x2C($sp)
/* 01D0 */ lw     $s0, 0x24($sp)
/* 01D4 */ jr     $ra
/* 01D8 */ addiu  $sp, $sp, 0x30

# export 1
glabel DFmole_control
/* 01DC */ lui    $gp, 0x0
/* 01E0 */ ori    $gp, $gp, 0x0
/* 01E4 */ nop
/* 01E8 */ addiu  $sp, $sp, -0x28
/* 01EC */ lui    $at, 0x3F80
/* 01F0 */ mtc1   $at, $f0
/* 01F4 */ sw     $ra, 0x24($sp)
/* 01F8 */ sw     $gp, 0x20($sp)
/* 01FC */ sw     $s0, 0x1C($sp)
/* 0200 */ lw     $t8, GOT_gDLL_objfsa($gp)
/* 0204 */ lw     $t6, GOT_bss($gp)
/* 0208 */ lw     $t7, GOT_bss($gp)
/* 020C */ lw     $s0, 0xB8($a0)
/* 0210 */ lw     $t8, 0x0($t8)
/* 0214 */ addiu  $t6, $t6, %lo(bss_0)
/* 0218 */ addiu  $t7, $t7, %lo(bss_28)
/* 021C */ sw     $t7, 0x14($sp)
/* 0220 */ sw     $t6, 0x10($sp)
/* 0224 */ sw     $a0, 0x28($sp)
/* 0228 */ lw     $t9, 0x0($t8)
/* 022C */ mfc1   $a2, $f0
/* 0230 */ mfc1   $a3, $f0
/* 0234 */ lw     $t9, 0x8($t9)  # gDLL_objfsa[1]
/* 0238 */ or     $a1, $s0, $zero
/* 023C */ jalr   $t9
/* 0240 */ nop
/* 0244 */ lw     $gp, 0x20($sp)
/* 0248 */ lw     $a0, 0x28($sp)
/* 024C */ or     $a1, $s0, $zero
/* 0250 */ lw     $t9, GOT_text($gp)
/* 0254 */ or     $a2, $s0, $zero
/* 0258 */ addiu  $t9, $t9, %lo(DFmole_updateTarget)
/* 025C */ jalr   $t9
/* 0260 */ nop
/* 0264 */ lw     $t0, 0x2C8($s0)
/* 0268 */ lw     $gp, 0x20($sp)
/* 026C */ lw     $a0, 0x28($sp)
/* 0270 */ bnez   $t0, .L284
/* 0274 */ nop
/* 0278 */ lb     $t1, 0x348($s0)
/* 027C */ bnez   $t1, .L2A4
/* 0280 */ nop
.L284:
/* 0284 */ lw     $t9, GOT_text($gp)
/* 0288 */ or     $a1, $zero, $zero
/* 028C */ or     $a2, $s0, $zero
/* 0290 */ addiu  $t9, $t9, %lo(DFmole_checkTargetLost)
/* 0294 */ jalr   $t9
/* 0298 */ or     $a3, $s0, $zero
/* 029C */ b      .L2C0
/* 02A0 */ lw     $gp, 0x20($sp)
.L2A4:
/* 02A4 */ lw     $t9, GOT_text($gp)
/* 02A8 */ or     $a1, $s0, $zero
/* 02AC */ or     $a2, $s0, $zero
/* 02B0 */ addiu  $t9, $t9, %lo(DFmole_lookForTarget)
/* 02B4 */ jalr   $t9
/* 02B8 */ nop
/* 02BC */ lw     $gp, 0x20($sp)
.L2C0:
/* 02C0 */ lw     $ra, 0x24($sp)
/* 02C4 */ lw     $s0, 0x1C($sp)
/* 02C8 */ addiu  $sp, $sp, 0x28
/* 02CC */ jr     $ra
/* 02D0 */ nop

# export 2
glabel DFmole_update
/* 02D4 */ lui    $gp, 0x0
/* 02D8 */ ori    $gp, $gp, 0x0
/* 02DC */ nop
/* 02E0 */ addiu  $sp, $sp, -0x20
/* 02E4 */ sw     $ra, 0x1C($sp)
/* 02E8 */ sw     $gp, 0x18($sp)
/* 02EC */ lw     $t6, GOT_gDLL_objfsa($gp)
/* 02F0 */ lw     $a2, GOT_bss($gp)
/* 02F4 */ lw     $a1, 0xB8($a0)
/* 02F8 */ lw     $t6, 0x0($t6)
/* 02FC */ addiu  $a2, $a2, %lo(bss_0)
/* 0300 */ lw     $t7, 0x0($t6)
/* 0304 */ lw     $t9, 0xC($t7)  # gDLL_objfsa[2]
/* 0308 */ jalr   $t9
/* 030C */ nop
/* 0310 */ lw     $gp, 0x18($sp)
/* 0314 */ lw     $ra, 0x1C($sp)
/* 0318 */ addiu  $sp, $sp, 0x20
/* 031C */ jr     $ra
/* 0320 */ nop

# export 3
glabel DFmole_print
/* 0324 */ lui    $gp, 0x0
/* 0328 */ ori    $gp, $gp, 0x0
/* 032C */ nop
/* 0330 */ addiu  $sp, $sp, -0x28
/* 0334 */ sw     $ra, 0x24($sp)
/* 0338 */ sw     $gp, 0x20($sp)
/* 033C */ lb     $t6, 0x3F($sp)
/* 0340 */ beql   $t6, $zero, .L378
/* 0344 */ lw     $ra, 0x24($sp)
/* 0348 */ lw     $t7, 0xDC($a0)
/* 034C */ lw     $t8, 0x38($sp)
/* 0350 */ lui    $at, 0x3F80
/* 0354 */ bnel   $t7, $zero, .L378
/* 0358 */ lw     $ra, 0x24($sp)
/* 035C */ lw     $t9, GOT_objDrawModel($gp)
/* 0360 */ mtc1   $at, $f18
/* 0364 */ sw     $t8, 0x10($sp)
/* 0368 */ jalr   $t9
/* 036C */ swc1   $f18, 0x14($sp)
/* 0370 */ lw     $gp, 0x20($sp)
/* 0374 */ lw     $ra, 0x24($sp)
.L378:
/* 0378 */ addiu  $sp, $sp, 0x28
/* 037C */ jr     $ra
/* 0380 */ nop

# export 4
glabel DFmole_free
/* 0384 */ lui    $gp, 0x0
/* 0388 */ ori    $gp, $gp, 0x0
/* 038C */ nop
/* 0390 */ addiu  $sp, $sp, -0x28
/* 0394 */ sw     $ra, 0x1C($sp)
/* 0398 */ sw     $gp, 0x18($sp)
/* 039C */ sw     $a1, 0x2C($sp)
/* 03A0 */ or     $a3, $a0, $zero
/* 03A4 */ lw     $t9, GOT_objFreeObjectType($gp)
/* 03A8 */ lw     $t6, 0xB8($a3)
/* 03AC */ sw     $a3, 0x28($sp)
/* 03B0 */ or     $a0, $a3, $zero
/* 03B4 */ addiu  $a1, $zero, 0x4
/* 03B8 */ jalr   $t9
/* 03BC */ sw     $t6, 0x24($sp)
/* 03C0 */ lw     $a3, 0x28($sp)
/* 03C4 */ lw     $gp, 0x18($sp)
/* 03C8 */ lw     $a0, 0xC8($a3)
/* 03CC */ beqz   $a0, .L3F0
/* 03D0 */ nop
/* 03D4 */ lw     $t9, GOT_objFreeObject($gp)
/* 03D8 */ sw     $a3, 0x28($sp)
/* 03DC */ jalr   $t9
/* 03E0 */ nop
/* 03E4 */ lw     $a3, 0x28($sp)
/* 03E8 */ lw     $gp, 0x18($sp)
/* 03EC */ sw     $zero, 0xC8($a3)
.L3F0:
/* 03F0 */ lw     $t7, GOT_gDLL_baddiecontrol($gp)
/* 03F4 */ or     $a0, $a3, $zero
/* 03F8 */ lw     $a1, 0x24($sp)
/* 03FC */ lw     $t7, 0x0($t7)
/* 0400 */ addiu  $a2, $zero, 0x1
/* 0404 */ lw     $t8, 0x0($t7)
/* 0408 */ lw     $t9, 0x40($t8)  # gDLL_baddiecontrol[15]
/* 040C */ jalr   $t9
/* 0410 */ nop
/* 0414 */ lw     $gp, 0x18($sp)
/* 0418 */ lw     $ra, 0x1C($sp)
/* 041C */ addiu  $sp, $sp, 0x28
/* 0420 */ jr     $ra
/* 0424 */ nop

# export 5
glabel DFmole_getModelFlags
/* 0428 */ sw     $a0, 0x0($sp)
/* 042C */ addiu  $v0, $zero, 0x14B
/* 0430 */ jr     $ra
/* 0434 */ nop

# export 6
glabel DFmole_getStateSize
/* 0438 */ sw     $a0, 0x0($sp)
/* 043C */ sw     $a1, 0x4($sp)
/* 0440 */ addiu  $v0, $zero, 0x410
/* 0444 */ jr     $ra
/* 0448 */ nop

# same code as animseqReturnZeroExport15
glabel DFmole_emptySeqCallback
/* 044C */ sw     $a0, 0x0($sp)
/* 0450 */ sw     $a1, 0x4($sp)
/* 0454 */ sw     $a2, 0x8($sp)
/* 0458 */ sw     $a3, 0xC($sp)
/* 045C */ or     $v0, $zero, $zero
/* 0460 */ jr     $ra
/* 0464 */ nop

# Messages; when after the player or food, aims at food near by from the player's food bag.
glabel DFmole_updateTarget
/* 0468 */ lui    $gp, 0x0
/* 046C */ ori    $gp, $gp, 0x0
/* 0470 */ nop
/* 0474 */ addiu  $sp, $sp, -0x50
/* 0478 */ sw     $s1, 0x2C($sp)
/* 047C */ sw     $s0, 0x28($sp)
/* 0480 */ or     $s0, $a0, $zero
/* 0484 */ or     $s1, $a2, $zero
/* 0488 */ sw     $ra, 0x34($sp)
/* 048C */ sw     $gp, 0x30($sp)
/* 0490 */ sw     $a1, 0x54($sp)
/* 0494 */ sw     $zero, 0x3C($sp)
/* 0498 */ lw     $v0, 0xC8($s0)
/* 049C */ beql   $v0, $zero, .L4B0
/* 04A0 */ lw     $v1, 0x2C8($s1)
/* 04A4 */ lw     $t6, 0x30($s0)
/* 04A8 */ sw     $t6, 0x30($v0)
/* 04AC */ lw     $v1, 0x2C8($s1)
.L4B0:
/* 04B0 */ beql   $v1, $zero, .L524
/* 04B4 */ lw     $t9, 0x54($sp)
/* 04B8 */ lwc1   $f4, 0x18($v1)
/* 04BC */ lwc1   $f6, 0x18($s0)
/* 04C0 */ lw     $t9, GOT_sqrtf($gp)
/* 04C4 */ sub.s  $f8, $f4, $f6
/* 04C8 */ swc1   $f8, 0x44($sp)
/* 04CC */ lw     $t7, 0x2C8($s1)
/* 04D0 */ lwc1   $f16, 0x1C($s0)
/* 04D4 */ lwc1   $f10, 0x1C($t7)
/* 04D8 */ sub.s  $f18, $f10, $f16
/* 04DC */ lwc1   $f10, 0x44($sp)
/* 04E0 */ swc1   $f18, 0x48($sp)
/* 04E4 */ lw     $t8, 0x2C8($s1)
/* 04E8 */ lwc1   $f6, 0x20($s0)
/* 04EC */ mul.s  $f16, $f10, $f10
/* 04F0 */ lwc1   $f4, 0x20($t8)
/* 04F4 */ lwc1   $f18, 0x48($sp)
/* 04F8 */ sub.s  $f8, $f4, $f6
/* 04FC */ mul.s  $f4, $f18, $f18
/* 0500 */ swc1   $f8, 0x4C($sp)
/* 0504 */ lwc1   $f8, 0x4C($sp)
/* 0508 */ mul.s  $f10, $f8, $f8
/* 050C */ add.s  $f6, $f16, $f4
/* 0510 */ jalr   $t9
/* 0514 */ add.s  $f12, $f10, $f6
/* 0518 */ lw     $gp, 0x30($sp)
/* 051C */ swc1   $f0, 0x2B8($s1)
/* 0520 */ lw     $t9, 0x54($sp)
.L524:
/* 0524 */ lw     $t1, GOT_gDLL_baddiecontrol($gp)
/* 0528 */ or     $a0, $s0, $zero
/* 052C */ lh     $a3, 0x39E($t9)
/* 0530 */ lw     $t1, 0x0($t1)
/* 0534 */ addiu  $t0, $t9, 0x3B4
/* 0538 */ sw     $t0, 0x10($sp)
/* 053C */ sw     $zero, 0x1C($sp)
/* 0540 */ sw     $zero, 0x18($sp)
/* 0544 */ sw     $zero, 0x14($sp)
/* 0548 */ lw     $t2, 0x0($t1)
/* 054C */ addiu  $a2, $t9, 0x34C
/* 0550 */ or     $a1, $s1, $zero
/* 0554 */ lw     $t9, 0x54($t2)  # gDLL_baddiecontrol[20]
/* 0558 */ jalr   $t9
/* 055C */ nop
/* 0560 */ lw     $gp, 0x30($sp)
/* 0564 */ lw     $t9, GOT_objGetPlayer($gp)
/* 0568 */ jalr   $t9
/* 056C */ nop
/* 0570 */ lw     $v1, 0x2C8($s1)
/* 0574 */ lw     $gp, 0x30($sp)
/* 0578 */ or     $a0, $v0, $zero
/* 057C */ beql   $v0, $v1, .L5A0
/* 0580 */ lw     $t4, 0x68($a0)
/* 0584 */ beql   $v1, $zero, .L634
/* 0588 */ lw     $ra, 0x34($sp)
/* 058C */ lh     $t3, 0x46($v1)
/* 0590 */ addiu  $at, $zero, 0x313
/* 0594 */ bnel   $t3, $at, .L634
/* 0598 */ lw     $ra, 0x34($sp)
/* 059C */ lw     $t4, 0x68($a0)
.L5A0:
/* 05A0 */ addiu  $a1, $zero, 0xF
/* 05A4 */ lw     $t5, 0x0($t4)
/* 05A8 */ lw     $t9, 0x10C($t5)
/* 05AC */ jalr   $t9
/* 05B0 */ nop
/* 05B4 */ lw     $gp, 0x30($sp)
/* 05B8 */ beqz   $v0, .L5E4
/* 05BC */ or     $a0, $v0, $zero
/* 05C0 */ lw     $t6, 0x68($v0)
/* 05C4 */ or     $a1, $s0, $zero
/* 05C8 */ addiu  $a2, $zero, 0x20
/* 05CC */ lw     $t7, 0x0($t6)
/* 05D0 */ lw     $t9, 0x24($t7)
/* 05D4 */ jalr   $t9
/* 05D8 */ nop
/* 05DC */ lw     $gp, 0x30($sp)
/* 05E0 */ sw     $v0, 0x3C($sp)
.L5E4:
/* 05E4 */ lw     $t8, 0x3C($sp)
/* 05E8 */ beql   $t8, $zero, .L630
/* 05EC */ sw     $zero, 0x2C8($s1)
/* 05F0 */ lw     $t9, GOT_vec3fDistance($gp)
/* 05F4 */ addiu  $a0, $s0, 0x18
/* 05F8 */ addiu  $a1, $t8, 0x18
/* 05FC */ jalr   $t9
/* 0600 */ nop
/* 0604 */ lui    $at, 0x4316
/* 0608 */ mtc1   $at, $f18
/* 060C */ lw     $gp, 0x30($sp)
/* 0610 */ lw     $t0, 0x3C($sp)
/* 0614 */ c.lt.s $f0, $f18
/* 0618 */ nop
/* 061C */ bc1fl  .L630
/* 0620 */ sw     $zero, 0x2C8($s1)
/* 0624 */ b      .L630
/* 0628 */ sw     $t0, 0x2C8($s1)
/* 062C */ sw     $zero, 0x2C8($s1)
.L630:
/* 0630 */ lw     $ra, 0x34($sp)
.L634:
/* 0634 */ lw     $s0, 0x28($sp)
/* 0638 */ lw     $s1, 0x2C($sp)
/* 063C */ jr     $ra
/* 0640 */ addiu  $sp, $sp, 0x50

# Forgets the player when he is out of range.
glabel DFmole_checkTargetLost
/* 0644 */ lui    $gp, 0x0
/* 0648 */ ori    $gp, $gp, 0x0
/* 064C */ nop
/* 0650 */ addiu  $sp, $sp, -0x20
/* 0654 */ sw     $ra, 0x1C($sp)
/* 0658 */ sw     $gp, 0x18($sp)
/* 065C */ sw     $a0, 0x20($sp)
/* 0660 */ sw     $a1, 0x24($sp)
/* 0664 */ sw     $a2, 0x28($sp)
/* 0668 */ sw     $a3, 0x2C($sp)
/* 066C */ lw     $t9, GOT_objGetPlayer($gp)
/* 0670 */ jalr   $t9
/* 0674 */ nop
/* 0678 */ lw     $a0, 0x20($sp)
/* 067C */ lw     $a1, 0x2C($sp)
/* 0680 */ lw     $gp, 0x18($sp)
/* 0684 */ lw     $v1, 0x54($a0)
/* 0688 */ lh     $t6, 0x58($v1)
/* 068C */ ori    $t7, $t6, 0x1
/* 0690 */ sh     $t7, 0x58($v1)
/* 0694 */ lw     $t8, 0x2C8($a1)
/* 0698 */ bnel   $v0, $t8, .L6F8
/* 069C */ lw     $ra, 0x1C($sp)
/* 06A0 */ lw     $t9, 0x28($sp)
/* 06A4 */ lui    $at, 0x4F80
/* 06A8 */ lhu    $t0, 0x3E2($t9)
/* 06AC */ mtc1   $t0, $f4
/* 06B0 */ bgez   $t0, .L6C4
/* 06B4 */ cvt.s.w $f4, $f4
/* 06B8 */ mtc1   $at, $f6
/* 06BC */ nop
/* 06C0 */ add.s  $f4, $f4, $f6
.L6C4:
/* 06C4 */ lw     $t1, GOT_gDLL_baddiecontrol($gp)
/* 06C8 */ mfc1   $a2, $f4
/* 06CC */ addiu  $a3, $zero, 0x1
/* 06D0 */ lw     $t1, 0x0($t1)
/* 06D4 */ lw     $t2, 0x0($t1)
/* 06D8 */ lw     $t9, 0x44($t2)  # gDLL_baddiecontrol[16]
/* 06DC */ jalr   $t9
/* 06E0 */ nop
/* 06E4 */ beqz   $v0, .L6F4
/* 06E8 */ lw     $gp, 0x18($sp)
/* 06EC */ lw     $t3, 0x2C($sp)
/* 06F0 */ sw     $zero, 0x2C8($t3)
.L6F4:
/* 06F4 */ lw     $ra, 0x1C($sp)
.L6F8:
/* 06F8 */ addiu  $sp, $sp, 0x20
/* 06FC */ jr     $ra
/* 0700 */ nop

# same code as RopeBaddie_lookForTarget: without a target: hits off, takes a target in range
glabel DFmole_lookForTarget
/* 0704 */ lui    $gp, 0x0
/* 0708 */ ori    $gp, $gp, 0x0
/* 070C */ nop
/* 0710 */ addiu  $sp, $sp, -0x20
/* 0714 */ sw     $ra, 0x1C($sp)
/* 0718 */ sw     $gp, 0x18($sp)
/* 071C */ sw     $a1, 0x24($sp)
/* 0720 */ sw     $a2, 0x28($sp)
/* 0724 */ lw     $v0, 0x54($a0)
/* 0728 */ lui    $at, 0x4F80
/* 072C */ lh     $t6, 0x58($v0)
/* 0730 */ andi   $t7, $t6, 0xFFFE
/* 0734 */ sh     $t7, 0x58($v0)
/* 0738 */ lw     $t8, 0x24($sp)
/* 073C */ lw     $a1, 0x28($sp)
/* 0740 */ lhu    $t9, 0x3E2($t8)
/* 0744 */ mtc1   $t9, $f4
/* 0748 */ bgez   $t9, .L75C
/* 074C */ cvt.s.w $f4, $f4
/* 0750 */ mtc1   $at, $f6
/* 0754 */ nop
/* 0758 */ add.s  $f4, $f4, $f6
.L75C:
/* 075C */ lw     $t0, GOT_gDLL_baddiecontrol($gp)
/* 0760 */ mfc1   $a2, $f4
/* 0764 */ ori    $a3, $zero, 0x8000
/* 0768 */ lw     $t0, 0x0($t0)
/* 076C */ lw     $t1, 0x0($t0)
/* 0770 */ lw     $t9, 0x48($t1)  # gDLL_baddiecontrol[17]
/* 0774 */ jalr   $t9
/* 0778 */ nop
/* 077C */ lw     $gp, 0x18($sp)
/* 0780 */ beqz   $v0, .L790
/* 0784 */ lw     $v1, 0x28($sp)
/* 0788 */ sw     $v0, 0x2C8($v1)
/* 078C */ sb     $zero, 0x33D($v1)
.L790:
/* 0790 */ lw     $ra, 0x1C($sp)
/* 0794 */ addiu  $sp, $sp, 0x20
/* 0798 */ jr     $ra
/* 079C */ nop

# State 0: watches the player for 61 frames, then goes for a plant within 300 units or digs in.
glabel DFmole_stateWatch
/* 07A0 */ lui    $gp, 0x0
/* 07A4 */ ori    $gp, $gp, 0x0
/* 07A8 */ nop
/* 07AC */ addiu  $sp, $sp, -0x60
/* 07B0 */ sdc1   $f20, 0x18($sp)
/* 07B4 */ sw     $s5, 0x34($sp)
/* 07B8 */ sw     $s4, 0x30($sp)
/* 07BC */ mtc1   $a2, $f20
/* 07C0 */ or     $s4, $a1, $zero
/* 07C4 */ or     $s5, $a0, $zero
/* 07C8 */ sw     $ra, 0x3C($sp)
/* 07CC */ sw     $gp, 0x38($sp)
/* 07D0 */ sw     $s3, 0x2C($sp)
/* 07D4 */ sw     $s2, 0x28($sp)
/* 07D8 */ sw     $s1, 0x24($sp)
/* 07DC */ sw     $s0, 0x20($sp)
/* 07E0 */ lb     $t6, 0x272($s4)
/* 07E4 */ lw     $v0, 0xB8($s5)
/* 07E8 */ or     $a0, $s5, $zero
/* 07EC */ beqz   $t6, .L810
/* 07F0 */ lw     $s0, 0x3F4($v0)
/* 07F4 */ lw     $t9, GOT_objSetAnim($gp)
/* 07F8 */ addiu  $a1, $zero, 0x3
/* 07FC */ addiu  $a2, $zero, 0x0
/* 0800 */ jalr   $t9
/* 0804 */ or     $a3, $zero, $zero
/* 0808 */ lw     $gp, 0x38($sp)
/* 080C */ sb     $zero, 0x33A($s4)
.L810:
/* 0810 */ lw     $at, GOT_ro($gp)
/* 0814 */ mtc1   $zero, $f6
/* 0818 */ mtc1   $zero, $f8
/* 081C */ lwc1   $f4, %lo(ro_0)($at)
/* 0820 */ lw     $t7, GOT_gDLL_objfsa($gp)
/* 0824 */ swc1   $f6, 0x278($s4)
/* 0828 */ swc1   $f4, 0x298($s4)
/* 082C */ swc1   $f8, 0x27C($s4)
/* 0830 */ lw     $t7, 0x0($t7)
/* 0834 */ mfc1   $a2, $f20
/* 0838 */ or     $a0, $s5, $zero
/* 083C */ lw     $t8, 0x0($t7)
/* 0840 */ or     $a1, $s4, $zero
/* 0844 */ addiu  $a3, $zero, 0x5
/* 0848 */ lw     $t9, 0x30($t8)  # gDLL_objfsa[11]
/* 084C */ jalr   $t9
/* 0850 */ nop
/* 0854 */ lb     $t0, 0x272($s4)
/* 0858 */ lw     $gp, 0x38($sp)
/* 085C */ beql   $t0, $zero, .L86C
/* 0860 */ lhu    $t1, 0x4($s0)
/* 0864 */ sh     $zero, 0x4($s0)
/* 0868 */ lhu    $t1, 0x4($s0)
.L86C:
/* 086C */ addiu  $t2, $t1, 0x1
/* 0870 */ sh     $t2, 0x4($s0)
/* 0874 */ lw     $t9, GOT_objGetPlayer($gp)
/* 0878 */ jalr   $t9
/* 087C */ nop
/* 0880 */ lw     $t3, 0x2C8($s4)
/* 0884 */ lw     $gp, 0x38($sp)
/* 0888 */ bnel   $v0, $t3, .L954
/* 088C */ or     $v0, $zero, $zero
/* 0890 */ lhu    $t4, 0x4($s0)
/* 0894 */ slti   $at, $t4, 0x3D
/* 0898 */ bnel   $at, $zero, .L954
/* 089C */ or     $v0, $zero, $zero
/* 08A0 */ lbu    $t5, 0x1($s0)
/* 08A4 */ addiu  $t6, $zero, 0x1
/* 08A8 */ addiu  $t7, $zero, 0x5
/* 08AC */ beqz   $t5, .L8C4
/* 08B0 */ addiu  $v0, $zero, 0x4
/* 08B4 */ sb     $t6, 0x272($s4)
/* 08B8 */ sb     $zero, 0x33A($s4)
/* 08BC */ b      .L954
/* 08C0 */ sh     $t7, 0x268($s4)
.L8C4:
/* 08C4 */ lw     $t9, GOT_objGetGroup($gp)
/* 08C8 */ addiu  $a0, $zero, 0x36
/* 08CC */ addiu  $a1, $sp, 0x5C
/* 08D0 */ jalr   $t9
/* 08D4 */ nop
/* 08D8 */ lw     $t8, 0x5C($sp)
/* 08DC */ lw     $gp, 0x38($sp)
/* 08E0 */ or     $s3, $v0, $zero
/* 08E4 */ or     $s2, $zero, $zero
/* 08E8 */ blez   $t8, .L950
/* 08EC */ or     $s1, $zero, $zero
/* 08F0 */ lui    $at, 0x4396
/* 08F4 */ mtc1   $at, $f20
/* 08F8 */ nop
.L8FC:
/* 08FC */ bnel   $s2, $zero, .L940
/* 0900 */ lw     $t1, 0x5C($sp)
/* 0904 */ sll    $t9, $s1, 2
/* 0908 */ addu   $s0, $s3, $t9
/* 090C */ lw     $t9, GOT_vec3fDistance($gp)
/* 0910 */ lw     $a1, 0x0($s0)
/* 0914 */ addiu  $a0, $s5, 0x18
/* 0918 */ jalr   $t9
/* 091C */ addiu  $a1, $a1, 0x18
/* 0920 */ c.lt.s $f0, $f20
/* 0924 */ lw     $gp, 0x38($sp)
/* 0928 */ bc1fl  .L940
/* 092C */ lw     $t1, 0x5C($sp)
/* 0930 */ lw     $t0, 0x0($s0)
/* 0934 */ addiu  $s2, $zero, 0x1
/* 0938 */ sw     $t0, 0x2C8($s4)
/* 093C */ lw     $t1, 0x5C($sp)
.L940:
/* 0940 */ addiu  $s1, $s1, 0x1
/* 0944 */ slt    $at, $s1, $t1
/* 0948 */ bnez   $at, .L8FC
/* 094C */ nop
.L950:
/* 0950 */ or     $v0, $zero, $zero
.L954:
/* 0954 */ lw     $ra, 0x3C($sp)
/* 0958 */ ldc1   $f20, 0x18($sp)
/* 095C */ lw     $s0, 0x20($sp)
/* 0960 */ lw     $s1, 0x24($sp)
/* 0964 */ lw     $s2, 0x28($sp)
/* 0968 */ lw     $s3, 0x2C($sp)
/* 096C */ lw     $s4, 0x30($sp)
/* 0970 */ lw     $s5, 0x34($sp)
/* 0974 */ jr     $ra
/* 0978 */ addiu  $sp, $sp, 0x60

# State 1: under ground, counts its timer down.
glabel DFmole_stateHidden
/* 097C */ lui    $gp, 0x0
/* 0980 */ ori    $gp, $gp, 0x0
/* 0984 */ nop
/* 0988 */ addiu  $sp, $sp, -0x28
/* 098C */ sw     $s0, 0x14($sp)
/* 0990 */ or     $s0, $a1, $zero
/* 0994 */ sw     $ra, 0x1C($sp)
/* 0998 */ sw     $gp, 0x18($sp)
/* 099C */ sw     $a2, 0x30($sp)
/* 09A0 */ lb     $t6, 0x272($s0)
/* 09A4 */ lw     $v0, 0xB8($a0)
/* 09A8 */ addiu  $a1, $zero, 0x1
/* 09AC */ beqz   $t6, .L9D4
/* 09B0 */ lw     $v1, 0x3F4($v0)
/* 09B4 */ lw     $t9, GOT_objSetAnim($gp)
/* 09B8 */ addiu  $a2, $zero, 0x0
/* 09BC */ or     $a3, $zero, $zero
/* 09C0 */ jalr   $t9
/* 09C4 */ sw     $v1, 0x20($sp)
/* 09C8 */ lw     $gp, 0x18($sp)
/* 09CC */ lw     $v1, 0x20($sp)
/* 09D0 */ sb     $zero, 0x33A($s0)
.L9D4:
/* 09D4 */ lhu    $v0, 0x4($v1)
/* 09D8 */ mtc1   $zero, $f0
/* 09DC */ beqz   $v0, .L9E8
/* 09E0 */ addiu  $t7, $v0, -0x1
/* 09E4 */ sh     $t7, 0x4($v1)
.L9E8:
/* 09E8 */ swc1   $f0, 0x298($s0)
/* 09EC */ swc1   $f0, 0x278($s0)
/* 09F0 */ swc1   $f0, 0x27C($s0)
/* 09F4 */ or     $v0, $zero, $zero
/* 09F8 */ lw     $ra, 0x1C($sp)
/* 09FC */ lw     $s0, 0x14($sp)
/* 0A00 */ addiu  $sp, $sp, 0x28
/* 0A04 */ jr     $ra
/* 0A08 */ nop

# State 2: animation 1, then the chasing logic.
glabel DFmole_stateComeUp
/* 0A0C */ lui    $gp, 0x0
/* 0A10 */ ori    $gp, $gp, 0x0
/* 0A14 */ nop
/* 0A18 */ addiu  $sp, $sp, -0x20
/* 0A1C */ sw     $s0, 0x14($sp)
/* 0A20 */ or     $s0, $a1, $zero
/* 0A24 */ sw     $ra, 0x1C($sp)
/* 0A28 */ sw     $gp, 0x18($sp)
/* 0A2C */ sw     $a2, 0x28($sp)
/* 0A30 */ lb     $t6, 0x272($s0)
/* 0A34 */ beqz   $t6, .LA58
/* 0A38 */ nop
/* 0A3C */ lw     $t9, GOT_objSetAnim($gp)
/* 0A40 */ addiu  $a1, $zero, 0x1
/* 0A44 */ addiu  $a2, $zero, 0x0
/* 0A48 */ jalr   $t9
/* 0A4C */ or     $a3, $zero, $zero
/* 0A50 */ lw     $gp, 0x18($sp)
/* 0A54 */ sb     $zero, 0x33A($s0)
.LA58:
/* 0A58 */ lw     $at, GOT_ro($gp)
/* 0A5C */ lb     $t7, 0x33A($s0)
/* 0A60 */ mtc1   $zero, $f6
/* 0A64 */ mtc1   $zero, $f8
/* 0A68 */ lwc1   $f4, %lo(ro_4)($at)
/* 0A6C */ swc1   $f6, 0x278($s0)
/* 0A70 */ swc1   $f8, 0x27C($s0)
/* 0A74 */ beqz   $t7, .LA84
/* 0A78 */ swc1   $f4, 0x298($s0)
/* 0A7C */ addiu  $t8, $zero, 0x4
/* 0A80 */ sh     $t8, 0x268($s0)
.LA84:
/* 0A84 */ or     $v0, $zero, $zero
/* 0A88 */ lw     $ra, 0x1C($sp)
/* 0A8C */ lw     $s0, 0x14($sp)
/* 0A90 */ addiu  $sp, $sp, 0x20
/* 0A94 */ jr     $ra
/* 0A98 */ nop

# State 3: animation 0, moves to the nearest curve point of kind 0x25, then hidden for 80 frames.
glabel DFmole_stateDigIn
/* 0A9C */ lui    $gp, 0x0
/* 0AA0 */ ori    $gp, $gp, 0x0
/* 0AA4 */ nop
/* 0AA8 */ addiu  $sp, $sp, -0x48
/* 0AAC */ sw     $s1, 0x24($sp)
/* 0AB0 */ sw     $s0, 0x20($sp)
/* 0AB4 */ or     $s0, $a1, $zero
/* 0AB8 */ or     $s1, $a0, $zero
/* 0ABC */ sw     $ra, 0x2C($sp)
/* 0AC0 */ sw     $gp, 0x28($sp)
/* 0AC4 */ sw     $a2, 0x50($sp)
/* 0AC8 */ lw     $v0, 0xB8($s1)
/* 0ACC */ or     $a0, $s1, $zero
/* 0AD0 */ lw     $t6, 0x3F4($v0)
/* 0AD4 */ sw     $t6, 0x40($sp)
/* 0AD8 */ lb     $t7, 0x272($s0)
/* 0ADC */ beqz   $t7, .LB00
/* 0AE0 */ nop
/* 0AE4 */ lw     $t9, GOT_objSetAnim($gp)
/* 0AE8 */ or     $a1, $zero, $zero
/* 0AEC */ addiu  $a2, $zero, 0x0
/* 0AF0 */ jalr   $t9
/* 0AF4 */ or     $a3, $zero, $zero
/* 0AF8 */ lw     $gp, 0x28($sp)
/* 0AFC */ sb     $zero, 0x33A($s0)
.LB00:
/* 0B00 */ lw     $at, GOT_ro($gp)
/* 0B04 */ lb     $t8, 0x33A($s0)
/* 0B08 */ mtc1   $zero, $f6
/* 0B0C */ mtc1   $zero, $f8
/* 0B10 */ lwc1   $f4, %lo(ro_8)($at)
/* 0B14 */ swc1   $f6, 0x278($s0)
/* 0B18 */ swc1   $f8, 0x27C($s0)
/* 0B1C */ beqz   $t8, .LBAC
/* 0B20 */ swc1   $f4, 0x298($s0)
/* 0B24 */ addiu  $t9, $zero, 0x25
/* 0B28 */ lw     $s0, GOT_gDLL_curves($gp)
/* 0B2C */ sw     $t9, 0x34($sp)
/* 0B30 */ lw     $a2, 0x14($s1)
/* 0B34 */ lw     $t1, 0x0($s0)
/* 0B38 */ lwc1   $f14, 0x10($s1)
/* 0B3C */ lwc1   $f12, 0xC($s1)
/* 0B40 */ addiu  $t0, $zero, 0x1
/* 0B44 */ sw     $t0, 0x10($sp)
/* 0B48 */ sw     $zero, 0x14($sp)
/* 0B4C */ lw     $t2, 0x0($t1)
/* 0B50 */ addiu  $a3, $sp, 0x34
/* 0B54 */ lw     $t9, 0x14($t2)  # gDLL_curves[4]
/* 0B58 */ jalr   $t9
/* 0B5C */ nop
/* 0B60 */ addiu  $at, $zero, -0x1
/* 0B64 */ lw     $gp, 0x28($sp)
/* 0B68 */ beq    $v0, $at, .LB98
/* 0B6C */ or     $a0, $v0, $zero
/* 0B70 */ lw     $t3, 0x0($s0)
/* 0B74 */ lw     $t4, 0x0($t3)
/* 0B78 */ lw     $t9, 0x1C($t4)  # gDLL_curves[6]
/* 0B7C */ jalr   $t9
/* 0B80 */ nop
/* 0B84 */ lwc1   $f10, 0x8($v0)
/* 0B88 */ lw     $gp, 0x28($sp)
/* 0B8C */ swc1   $f10, 0xC($s1)
/* 0B90 */ lwc1   $f16, 0x10($v0)
/* 0B94 */ swc1   $f16, 0x14($s1)
.LB98:
/* 0B98 */ lw     $t6, 0x40($sp)
/* 0B9C */ addiu  $t5, $zero, 0x50
/* 0BA0 */ addiu  $v0, $zero, 0x2
/* 0BA4 */ b      .LBB0
/* 0BA8 */ sh     $t5, 0x4($t6)
.LBAC:
/* 0BAC */ or     $v0, $zero, $zero
.LBB0:
/* 0BB0 */ lw     $ra, 0x2C($sp)
/* 0BB4 */ lw     $s0, 0x20($sp)
/* 0BB8 */ lw     $s1, 0x24($sp)
/* 0BBC */ jr     $ra
/* 0BC0 */ addiu  $sp, $sp, 0x48

# State 4: animation 5 with sound 0x77C, then state 5.
glabel DFmole_stateStartEating
/* 0BC4 */ lui    $gp, 0x0
/* 0BC8 */ ori    $gp, $gp, 0x0
/* 0BCC */ nop
/* 0BD0 */ addiu  $sp, $sp, -0x38
/* 0BD4 */ sw     $s0, 0x24($sp)
/* 0BD8 */ or     $s0, $a1, $zero
/* 0BDC */ sw     $ra, 0x2C($sp)
/* 0BE0 */ sw     $gp, 0x28($sp)
/* 0BE4 */ sw     $a2, 0x40($sp)
/* 0BE8 */ lw     $v0, 0xB8($a0)
/* 0BEC */ addiu  $a1, $zero, 0x5
/* 0BF0 */ lw     $t6, 0x3F4($v0)
/* 0BF4 */ sw     $t6, 0x30($sp)
/* 0BF8 */ lb     $t7, 0x272($s0)
/* 0BFC */ beqz   $t7, .LC24
/* 0C00 */ nop
/* 0C04 */ lw     $t9, GOT_objSetAnim($gp)
/* 0C08 */ addiu  $a2, $zero, 0x0
/* 0C0C */ or     $a3, $zero, $zero
/* 0C10 */ jalr   $t9
/* 0C14 */ sw     $a0, 0x38($sp)
/* 0C18 */ lw     $gp, 0x28($sp)
/* 0C1C */ lw     $a0, 0x38($sp)
/* 0C20 */ sb     $zero, 0x33A($s0)
.LC24:
/* 0C24 */ lw     $at, GOT_ro($gp)
/* 0C28 */ lw     $v0, 0x308($s0)
/* 0C2C */ mtc1   $zero, $f6
/* 0C30 */ mtc1   $zero, $f8
/* 0C34 */ lwc1   $f4, %lo(ro_C)($at)
/* 0C38 */ andi   $t8, $v0, 0x1
/* 0C3C */ swc1   $f6, 0x278($s0)
/* 0C40 */ swc1   $f4, 0x298($s0)
/* 0C44 */ beqz   $t8, .LCF4
/* 0C48 */ swc1   $f8, 0x27C($s0)
/* 0C4C */ addiu  $at, $zero, -0x2
/* 0C50 */ lw     $t0, GOT_gDLL_amsfx($gp)
/* 0C54 */ and    $t9, $v0, $at
/* 0C58 */ sw     $t9, 0x308($s0)
/* 0C5C */ lw     $t0, 0x0($t0)
/* 0C60 */ sw     $zero, 0x18($sp)
/* 0C64 */ sw     $zero, 0x14($sp)
/* 0C68 */ sw     $zero, 0x10($sp)
/* 0C6C */ lw     $t1, 0x0($t0)
/* 0C70 */ addiu  $a1, $zero, 0x77C
/* 0C74 */ addiu  $a2, $zero, 0x7F
/* 0C78 */ lw     $t9, 0xC($t1)  # gDLL_amsfx[2]
/* 0C7C */ or     $a3, $zero, $zero
/* 0C80 */ jalr   $t9
/* 0C84 */ nop
/* 0C88 */ lw     $t2, 0x30($sp)
/* 0C8C */ lw     $gp, 0x28($sp)
/* 0C90 */ addiu  $a0, $zero, -0xA
/* 0C94 */ sw     $v0, 0x8($t2)
/* 0C98 */ lw     $t9, GOT_mathRnd($gp)
/* 0C9C */ addiu  $a1, $zero, 0xA
/* 0CA0 */ jalr   $t9
/* 0CA4 */ nop
/* 0CA8 */ mtc1   $v0, $f10
/* 0CAC */ lui    $at, 0x42C8
/* 0CB0 */ mtc1   $at, $f18
/* 0CB4 */ cvt.s.w $f16, $f10
/* 0CB8 */ lw     $gp, 0x28($sp)
/* 0CBC */ lui    $at, 0x3F80
/* 0CC0 */ mtc1   $at, $f6
/* 0CC4 */ lw     $t4, GOT_gDLL_amsfx($gp)
/* 0CC8 */ lw     $t3, 0x30($sp)
/* 0CCC */ div.s  $f4, $f16, $f18
/* 0CD0 */ lw     $t4, 0x0($t4)
/* 0CD4 */ lw     $a0, 0x8($t3)
/* 0CD8 */ lw     $t5, 0x0($t4)
/* 0CDC */ lw     $t9, 0x18($t5)  # gDLL_amsfx[5]
/* 0CE0 */ add.s  $f8, $f4, $f6
/* 0CE4 */ mfc1   $a1, $f8
/* 0CE8 */ jalr   $t9
/* 0CEC */ nop
/* 0CF0 */ lw     $gp, 0x28($sp)
.LCF4:
/* 0CF4 */ lb     $t6, 0x33A($s0)
/* 0CF8 */ lw     $ra, 0x2C($sp)
/* 0CFC */ or     $v0, $zero, $zero
/* 0D00 */ beqz   $t6, .LD10
/* 0D04 */ nop
/* 0D08 */ b      .LD10
/* 0D0C */ addiu  $v0, $zero, 0x6
.LD10:
/* 0D10 */ lw     $s0, 0x24($sp)
/* 0D14 */ jr     $ra
/* 0D18 */ addiu  $sp, $sp, 0x38

# State 5: hits and shrinks the food; deletes a magic plant or takes the food out of the food bag.
glabel DFmole_stateEat
/* 0D1C */ lui    $gp, 0x0
/* 0D20 */ ori    $gp, $gp, 0x0
/* 0D24 */ nop
/* 0D28 */ addiu  $sp, $sp, -0x50
/* 0D2C */ sw     $s1, 0x2C($sp)
/* 0D30 */ or     $s1, $a1, $zero
/* 0D34 */ sw     $ra, 0x34($sp)
/* 0D38 */ sw     $gp, 0x30($sp)
/* 0D3C */ sw     $s0, 0x28($sp)
/* 0D40 */ sw     $a0, 0x50($sp)
/* 0D44 */ sw     $a2, 0x58($sp)
/* 0D48 */ lw     $t6, 0x50($sp)
/* 0D4C */ lw     $v0, 0xB8($t6)
/* 0D50 */ or     $a0, $t6, $zero
/* 0D54 */ lw     $t7, 0x3F4($v0)
/* 0D58 */ sw     $t7, 0x3C($sp)
/* 0D5C */ lb     $t8, 0x272($s1)
/* 0D60 */ beqz   $t8, .LD84
/* 0D64 */ nop
/* 0D68 */ lw     $t9, GOT_objSetAnim($gp)
/* 0D6C */ addiu  $a1, $zero, 0x6
/* 0D70 */ addiu  $a2, $zero, 0x0
/* 0D74 */ jalr   $t9
/* 0D78 */ or     $a3, $zero, $zero
/* 0D7C */ lw     $gp, 0x30($sp)
/* 0D80 */ sb     $zero, 0x33A($s1)
.LD84:
/* 0D84 */ lw     $at, GOT_ro($gp)
/* 0D88 */ lw     $s0, 0x2C8($s1)
/* 0D8C */ mtc1   $zero, $f6
/* 0D90 */ mtc1   $zero, $f8
/* 0D94 */ lwc1   $f4, %lo(ro_10)($at)
/* 0D98 */ swc1   $f6, 0x278($s1)
/* 0D9C */ swc1   $f8, 0x27C($s1)
/* 0DA0 */ beqz   $s0, .LDE8
/* 0DA4 */ swc1   $f4, 0x298($s1)
/* 0DA8 */ lb     $t9, 0x272($s1)
/* 0DAC */ or     $a0, $s0, $zero
/* 0DB0 */ or     $a1, $zero, $zero
/* 0DB4 */ beqz   $t9, .LDD4
/* 0DB8 */ nop
/* 0DBC */ lw     $t9, GOT_objAddHit($gp)
/* 0DC0 */ addiu  $a2, $zero, 0x7
/* 0DC4 */ addiu  $a3, $zero, 0x1
/* 0DC8 */ jalr   $t9
/* 0DCC */ sw     $zero, 0x10($sp)
/* 0DD0 */ lw     $gp, 0x30($sp)
.LDD4:
/* 0DD4 */ lw     $at, GOT_ro($gp)
/* 0DD8 */ lwc1   $f10, 0x8($s0)
/* 0DDC */ lwc1   $f16, %lo(ro_14)($at)
/* 0DE0 */ mul.s  $f18, $f10, $f16
/* 0DE4 */ swc1   $f18, 0x8($s0)
.LDE8:
/* 0DE8 */ lw     $v0, 0x308($s1)
/* 0DEC */ addiu  $at, $zero, -0x2
/* 0DF0 */ andi   $t0, $v0, 0x1
/* 0DF4 */ beqz   $t0, .LEA0
/* 0DF8 */ and    $t1, $v0, $at
/* 0DFC */ lw     $t2, GOT_gDLL_amsfx($gp)
/* 0E00 */ sw     $t1, 0x308($s1)
/* 0E04 */ sw     $zero, 0x18($sp)
/* 0E08 */ lw     $t2, 0x0($t2)
/* 0E0C */ sw     $zero, 0x14($sp)
/* 0E10 */ sw     $zero, 0x10($sp)
/* 0E14 */ lw     $t3, 0x0($t2)
/* 0E18 */ lw     $a0, 0x50($sp)
/* 0E1C */ addiu  $a1, $zero, 0x77D
/* 0E20 */ lw     $t9, 0xC($t3)  # gDLL_amsfx[2]
/* 0E24 */ addiu  $a2, $zero, 0x7F
/* 0E28 */ or     $a3, $zero, $zero
/* 0E2C */ jalr   $t9
/* 0E30 */ nop
/* 0E34 */ lw     $t4, 0x3C($sp)
/* 0E38 */ lw     $gp, 0x30($sp)
/* 0E3C */ addiu  $a0, $zero, -0xA
/* 0E40 */ sw     $v0, 0x8($t4)
/* 0E44 */ lw     $t9, GOT_mathRnd($gp)
/* 0E48 */ addiu  $a1, $zero, 0xA
/* 0E4C */ jalr   $t9
/* 0E50 */ nop
/* 0E54 */ mtc1   $v0, $f4
/* 0E58 */ lui    $at, 0x42C8
/* 0E5C */ mtc1   $at, $f8
/* 0E60 */ cvt.s.w $f6, $f4
/* 0E64 */ lw     $gp, 0x30($sp)
/* 0E68 */ lui    $at, 0x3F80
/* 0E6C */ mtc1   $at, $f16
/* 0E70 */ lw     $t7, GOT_gDLL_amsfx($gp)
/* 0E74 */ lw     $t5, 0x3C($sp)
/* 0E78 */ div.s  $f10, $f6, $f8
/* 0E7C */ lw     $t7, 0x0($t7)
/* 0E80 */ lw     $a0, 0x8($t5)
/* 0E84 */ lw     $t8, 0x0($t7)
/* 0E88 */ lw     $t9, 0x18($t8)  # gDLL_amsfx[5]
/* 0E8C */ add.s  $f18, $f10, $f16
/* 0E90 */ mfc1   $a1, $f18
/* 0E94 */ jalr   $t9
/* 0E98 */ nop
/* 0E9C */ lw     $gp, 0x30($sp)
.LEA0:
/* 0EA0 */ lb     $t6, 0x33A($s1)
/* 0EA4 */ or     $v0, $zero, $zero
/* 0EA8 */ beqz   $t6, .LF78
/* 0EAC */ nop
/* 0EB0 */ beqz   $s0, .LF70
/* 0EB4 */ nop
/* 0EB8 */ lw     $at, GOT_ro($gp)
/* 0EBC */ lwc1   $f6, 0x8($s0)
/* 0EC0 */ lwc1   $f4, %lo(ro_18)($at)
/* 0EC4 */ c.lt.s $f4, $f6
/* 0EC8 */ nop
/* 0ECC */ bc1fl  .LEE0
/* 0ED0 */ lh     $t0, 0x46($s0)
/* 0ED4 */ b      .LF78
/* 0ED8 */ or     $v0, $zero, $zero
/* 0EDC */ lh     $t0, 0x46($s0)
.LEE0:
/* 0EE0 */ addiu  $at, $zero, 0x2C0
/* 0EE4 */ lw     $t2, 0x3C($sp)
/* 0EE8 */ bne    $t0, $at, .LF10
/* 0EEC */ lw     $t4, 0x3C($sp)
/* 0EF0 */ addiu  $t1, $zero, 0x1
/* 0EF4 */ sb     $t1, 0x1($t2)
/* 0EF8 */ lw     $t9, GOT_objFreeObject($gp)
/* 0EFC */ or     $a0, $s0, $zero
/* 0F00 */ jalr   $t9
/* 0F04 */ nop
/* 0F08 */ b      .LF6C
/* 0F0C */ lw     $gp, 0x30($sp)
.LF10:
/* 0F10 */ addiu  $t3, $zero, 0x1
/* 0F14 */ sb     $t3, 0x0($t4)
/* 0F18 */ lw     $t9, GOT_objGetPlayer($gp)
/* 0F1C */ jalr   $t9
/* 0F20 */ nop
/* 0F24 */ lw     $t5, 0x68($v0)
/* 0F28 */ lw     $gp, 0x30($sp)
/* 0F2C */ or     $a0, $v0, $zero
/* 0F30 */ lw     $t7, 0x0($t5)
/* 0F34 */ addiu  $a1, $zero, 0xF
/* 0F38 */ lw     $t9, 0x10C($t7)
/* 0F3C */ jalr   $t9
/* 0F40 */ nop
/* 0F44 */ lw     $gp, 0x30($sp)
/* 0F48 */ beqz   $v0, .LF6C
/* 0F4C */ or     $a0, $v0, $zero
/* 0F50 */ lw     $t8, 0x68($v0)
/* 0F54 */ or     $a1, $s0, $zero
/* 0F58 */ lw     $t6, 0x0($t8)
/* 0F5C */ lw     $t9, 0x28($t6)
/* 0F60 */ jalr   $t9
/* 0F64 */ nop
/* 0F68 */ lw     $gp, 0x30($sp)
.LF6C:
/* 0F6C */ sw     $zero, 0x2C8($s1)
.LF70:
/* 0F70 */ b      .LF78
/* 0F74 */ addiu  $v0, $zero, 0x7
.LF78:
/* 0F78 */ lw     $ra, 0x34($sp)
/* 0F7C */ lw     $s0, 0x28($sp)
/* 0F80 */ lw     $s1, 0x2C($sp)
/* 0F84 */ jr     $ra
/* 0F88 */ addiu  $sp, $sp, 0x50

# State 6: walks on along its path if the bit at the path is not set yet, else back to watching.
glabel DFmole_stateFinishEating
/* 0F8C */ lui    $gp, 0x0
/* 0F90 */ ori    $gp, $gp, 0x0
/* 0F94 */ nop
/* 0F98 */ addiu  $sp, $sp, -0x30
/* 0F9C */ sw     $s0, 0x1C($sp)
/* 0FA0 */ or     $s0, $a1, $zero
/* 0FA4 */ sw     $ra, 0x24($sp)
/* 0FA8 */ sw     $gp, 0x20($sp)
/* 0FAC */ sw     $a0, 0x30($sp)
/* 0FB0 */ sw     $a2, 0x38($sp)
/* 0FB4 */ lw     $t6, 0x30($sp)
/* 0FB8 */ lw     $t7, 0xB8($t6)
/* 0FBC */ or     $a0, $t6, $zero
/* 0FC0 */ sw     $t7, 0x2C($sp)
/* 0FC4 */ lb     $t8, 0x272($s0)
/* 0FC8 */ beqz   $t8, .LFEC
/* 0FCC */ nop
/* 0FD0 */ lw     $t9, GOT_objSetAnim($gp)
/* 0FD4 */ addiu  $a1, $zero, 0x7
/* 0FD8 */ addiu  $a2, $zero, 0x0
/* 0FDC */ jalr   $t9
/* 0FE0 */ or     $a3, $zero, $zero
/* 0FE4 */ lw     $gp, 0x20($sp)
/* 0FE8 */ sb     $zero, 0x33A($s0)
.LFEC:
/* 0FEC */ lw     $at, GOT_ro($gp)
/* 0FF0 */ lb     $t9, 0x33A($s0)
/* 0FF4 */ mtc1   $zero, $f6
/* 0FF8 */ mtc1   $zero, $f8
/* 0FFC */ lwc1   $f4, %lo(ro_1C)($at)
/* 1000 */ swc1   $f6, 0x278($s0)
/* 1004 */ swc1   $f8, 0x27C($s0)
/* 1008 */ beqz   $t9, .L10A4
/* 100C */ swc1   $f4, 0x298($s0)
/* 1010 */ lw     $t2, GOT_gDLL_curves($gp)
/* 1014 */ lw     $t0, 0x2C($sp)
/* 1018 */ addiu  $t1, $zero, -0x1
/* 101C */ lw     $t2, 0x0($t2)
/* 1020 */ lw     $a0, 0x3F8($t0)
/* 1024 */ sw     $t1, 0x10($sp)
/* 1028 */ lw     $t3, 0x0($t2)
/* 102C */ lw     $a3, GOT_data($gp)
/* 1030 */ lw     $a1, 0x30($sp)
/* 1034 */ lw     $t9, 0x8C($t3)  # gDLL_curves[34]
/* 1038 */ lui    $a2, 0x4316
/* 103C */ addiu  $a3, $a3, %lo(data_0)
/* 1040 */ jalr   $t9
/* 1044 */ nop
/* 1048 */ bnez   $v0, .L1094
/* 104C */ lw     $gp, 0x20($sp)
/* 1050 */ lw     $t4, 0x2C($sp)
/* 1054 */ lw     $t0, GOT_data($gp)
/* 1058 */ lw     $t9, GOT_bitTableGet($gp)
/* 105C */ lw     $t5, 0x3F8($t4)
/* 1060 */ addiu  $t0, $t0, %lo(data_4)
/* 1064 */ lw     $t7, 0x9C($t5)
/* 1068 */ lb     $t8, 0x18($t7)
/* 106C */ sll    $t6, $t8, 1
/* 1070 */ addu   $t1, $t6, $t0
/* 1074 */ jalr   $t9
/* 1078 */ lhu    $a0, 0x0($t1)
/* 107C */ bnez   $v0, .L1094
/* 1080 */ lw     $gp, 0x20($sp)
/* 1084 */ addiu  $t2, $zero, 0x2
/* 1088 */ sh     $t2, 0x268($s0)
/* 108C */ b      .L10A8
/* 1090 */ addiu  $v0, $zero, 0x9
.L1094:
/* 1094 */ addiu  $t3, $zero, 0x4
/* 1098 */ sh     $t3, 0x268($s0)
/* 109C */ b      .L10A8
/* 10A0 */ addiu  $v0, $zero, 0x1
.L10A4:
/* 10A4 */ or     $v0, $zero, $zero
.L10A8:
/* 10A8 */ lw     $ra, 0x24($sp)
/* 10AC */ lw     $s0, 0x1C($sp)
/* 10B0 */ addiu  $sp, $sp, 0x30
/* 10B4 */ jr     $ra
/* 10B8 */ nop

# State 7: animation 2 at the end of the path, its event sets the bit that belongs to the path.
glabel DFmole_stateSetPathBit
/* 10BC */ lui    $gp, 0x0
/* 10C0 */ ori    $gp, $gp, 0x0
/* 10C4 */ nop
/* 10C8 */ addiu  $sp, $sp, -0x38
/* 10CC */ sw     $s0, 0x24($sp)
/* 10D0 */ or     $s0, $a1, $zero
/* 10D4 */ sw     $ra, 0x2C($sp)
/* 10D8 */ sw     $gp, 0x28($sp)
/* 10DC */ sw     $a2, 0x40($sp)
/* 10E0 */ lw     $t6, 0xB8($a0)
/* 10E4 */ addiu  $a1, $zero, 0x2
/* 10E8 */ sw     $t6, 0x34($sp)
/* 10EC */ lw     $t8, 0x3F4($t6)
/* 10F0 */ sw     $t8, 0x30($sp)
/* 10F4 */ lb     $t9, 0x272($s0)
/* 10F8 */ beqz   $t9, .L1120
/* 10FC */ nop
/* 1100 */ lw     $t9, GOT_objSetAnim($gp)
/* 1104 */ addiu  $a2, $zero, 0x0
/* 1108 */ or     $a3, $zero, $zero
/* 110C */ jalr   $t9
/* 1110 */ sw     $a0, 0x38($sp)
/* 1114 */ lw     $gp, 0x28($sp)
/* 1118 */ lw     $a0, 0x38($sp)
/* 111C */ sb     $zero, 0x33A($s0)
.L1120:
/* 1120 */ lw     $at, GOT_ro($gp)
/* 1124 */ lw     $v0, 0x308($s0)
/* 1128 */ mtc1   $zero, $f6
/* 112C */ mtc1   $zero, $f8
/* 1130 */ lwc1   $f4, %lo(ro_20)($at)
/* 1134 */ andi   $t0, $v0, 0x1
/* 1138 */ swc1   $f6, 0x278($s0)
/* 113C */ swc1   $f4, 0x298($s0)
/* 1140 */ beqz   $t0, .L11F4
/* 1144 */ swc1   $f8, 0x27C($s0)
/* 1148 */ addiu  $at, $zero, -0x2
/* 114C */ lw     $t2, GOT_gDLL_amsfx($gp)
/* 1150 */ and    $t1, $v0, $at
/* 1154 */ sw     $t1, 0x308($s0)
/* 1158 */ lw     $t2, 0x0($t2)
/* 115C */ sw     $zero, 0x18($sp)
/* 1160 */ sw     $zero, 0x14($sp)
/* 1164 */ sw     $zero, 0x10($sp)
/* 1168 */ lw     $t3, 0x0($t2)
/* 116C */ addiu  $a1, $zero, 0x77D
/* 1170 */ addiu  $a2, $zero, 0x7F
/* 1174 */ lw     $t9, 0xC($t3)  # gDLL_amsfx[2]
/* 1178 */ or     $a3, $zero, $zero
/* 117C */ jalr   $t9
/* 1180 */ nop
/* 1184 */ lw     $t4, 0x30($sp)
/* 1188 */ lw     $gp, 0x28($sp)
/* 118C */ addiu  $a0, $zero, -0xA
/* 1190 */ sw     $v0, 0x8($t4)
/* 1194 */ lw     $t9, GOT_mathRnd($gp)
/* 1198 */ addiu  $a1, $zero, 0xA
/* 119C */ jalr   $t9
/* 11A0 */ nop
/* 11A4 */ mtc1   $v0, $f10
/* 11A8 */ lui    $at, 0x42C8
/* 11AC */ mtc1   $at, $f18
/* 11B0 */ cvt.s.w $f16, $f10
/* 11B4 */ lw     $gp, 0x28($sp)
/* 11B8 */ lui    $at, 0x3F80
/* 11BC */ mtc1   $at, $f6
/* 11C0 */ lw     $t6, GOT_gDLL_amsfx($gp)
/* 11C4 */ lw     $t5, 0x30($sp)
/* 11C8 */ div.s  $f4, $f16, $f18
/* 11CC */ lw     $t6, 0x0($t6)
/* 11D0 */ lw     $a0, 0x8($t5)
/* 11D4 */ lw     $t7, 0x0($t6)
/* 11D8 */ lw     $t9, 0x18($t7)  # gDLL_amsfx[5]
/* 11DC */ add.s  $f8, $f4, $f6
/* 11E0 */ mfc1   $a1, $f8
/* 11E4 */ jalr   $t9
/* 11E8 */ nop
/* 11EC */ lw     $gp, 0x28($sp)
/* 11F0 */ lw     $v0, 0x308($s0)
.L11F4:
/* 11F4 */ andi   $t8, $v0, 0x200
/* 11F8 */ beqz   $t8, .L1230
/* 11FC */ lw     $t0, 0x34($sp)
/* 1200 */ lw     $t1, 0x3F8($t0)
/* 1204 */ lw     $t5, GOT_data($gp)
/* 1208 */ lw     $t9, GOT_bitTableSet($gp)
/* 120C */ lw     $t2, 0x9C($t1)
/* 1210 */ addiu  $t5, $t5, %lo(data_4)
/* 1214 */ addiu  $a1, $zero, 0x1
/* 1218 */ lb     $t3, 0x18($t2)
/* 121C */ sll    $t4, $t3, 1
/* 1220 */ addu   $t6, $t4, $t5
/* 1224 */ jalr   $t9
/* 1228 */ lhu    $a0, 0x0($t6)
/* 122C */ lw     $gp, 0x28($sp)
.L1230:
/* 1230 */ lb     $t7, 0x33A($s0)
/* 1234 */ or     $v0, $zero, $zero
/* 1238 */ beqz   $t7, .L1250
/* 123C */ nop
/* 1240 */ addiu  $t9, $zero, 0x4
/* 1244 */ sh     $t9, 0x268($s0)
/* 1248 */ b      .L1250
/* 124C */ addiu  $v0, $zero, 0x1
.L1250:
/* 1250 */ lw     $ra, 0x2C($sp)
/* 1254 */ lw     $s0, 0x24($sp)
/* 1258 */ addiu  $sp, $sp, 0x38
/* 125C */ jr     $ra
/* 1260 */ nop

# State 8: walking; digs in if it does not move for 13 frames.
glabel DFmole_stateWalk
/* 1264 */ lui    $gp, 0x0
/* 1268 */ ori    $gp, $gp, 0x0
/* 126C */ nop
/* 1270 */ addiu  $sp, $sp, -0x30
/* 1274 */ sw     $s0, 0x1C($sp)
/* 1278 */ or     $s0, $a1, $zero
/* 127C */ sw     $ra, 0x24($sp)
/* 1280 */ sw     $gp, 0x20($sp)
/* 1284 */ sw     $a2, 0x38($sp)
/* 1288 */ lw     $t6, 0xB8($a0)
/* 128C */ addiu  $a1, $zero, 0x4
/* 1290 */ addiu  $a2, $zero, 0x0
/* 1294 */ sw     $t6, 0x2C($sp)
/* 1298 */ lb     $v1, 0x272($s0)
/* 129C */ lw     $v0, 0x3F4($t6)
/* 12A0 */ beqz   $v1, .L12D0
/* 12A4 */ nop
/* 12A8 */ lw     $t9, GOT_objSetAnim($gp)
/* 12AC */ or     $a3, $zero, $zero
/* 12B0 */ sw     $v0, 0x28($sp)
/* 12B4 */ jalr   $t9
/* 12B8 */ sw     $a0, 0x30($sp)
/* 12BC */ lw     $gp, 0x20($sp)
/* 12C0 */ lw     $v0, 0x28($sp)
/* 12C4 */ lw     $a0, 0x30($sp)
/* 12C8 */ sb     $zero, 0x33A($s0)
/* 12CC */ lb     $v1, 0x272($s0)
.L12D0:
/* 12D0 */ beqz   $v1, .L12EC
/* 12D4 */ addiu  $t2, $zero, 0x1
/* 12D8 */ sh     $zero, 0x4($v0)
/* 12DC */ lwc1   $f4, 0xC($a0)
/* 12E0 */ swc1   $f4, 0xC($v0)
/* 12E4 */ lwc1   $f6, 0x14($a0)
/* 12E8 */ swc1   $f6, 0x10($v0)
.L12EC:
/* 12EC */ lwc1   $f0, 0xC($a0)
/* 12F0 */ lwc1   $f8, 0xC($v0)
/* 12F4 */ lwc1   $f10, 0x14($a0)
/* 12F8 */ lwc1   $f16, 0x10($v0)
/* 12FC */ sub.s  $f2, $f0, $f8
/* 1300 */ swc1   $f0, 0xC($v0)
/* 1304 */ lwc1   $f18, 0x14($a0)
/* 1308 */ sub.s  $f12, $f10, $f16
/* 130C */ mul.s  $f4, $f2, $f2
/* 1310 */ lw     $at, GOT_ro($gp)
/* 1314 */ swc1   $f18, 0x10($v0)
/* 1318 */ mul.s  $f6, $f12, $f12
/* 131C */ lwc1   $f10, %lo(ro_24)($at)
/* 1320 */ addiu  $t3, $zero, 0x5
/* 1324 */ add.s  $f8, $f4, $f6
/* 1328 */ c.lt.s $f8, $f10
/* 132C */ nop
/* 1330 */ bc1fl  .L135C
/* 1334 */ sh     $zero, 0x4($v0)
/* 1338 */ lh     $t8, 0x268($s0)
/* 133C */ addiu  $at, $zero, 0x2
/* 1340 */ beql   $t8, $at, .L135C
/* 1344 */ sh     $zero, 0x4($v0)
/* 1348 */ lhu    $t9, 0x4($v0)
/* 134C */ addiu  $t0, $t9, 0x1
/* 1350 */ b      .L135C
/* 1354 */ sh     $t0, 0x4($v0)
/* 1358 */ sh     $zero, 0x4($v0)
.L135C:
/* 135C */ lhu    $t1, 0x4($v0)
/* 1360 */ addiu  $v0, $zero, 0x4
/* 1364 */ slti   $at, $t1, 0xD
/* 1368 */ bnez   $at, .L1380
/* 136C */ nop
/* 1370 */ sb     $t2, 0x272($s0)
/* 1374 */ sb     $zero, 0x33A($s0)
/* 1378 */ b      .L13F4
/* 137C */ sh     $t3, 0x268($s0)
.L1380:
/* 1380 */ lw     $at, GOT_ro($gp)
/* 1384 */ lw     $t4, GOT_gDLL_objfsa($gp)
/* 1388 */ or     $a1, $s0, $zero
/* 138C */ lwc1   $f16, %lo(ro_28)($at)
/* 1390 */ addiu  $a3, $zero, 0x1
/* 1394 */ swc1   $f16, 0x298($s0)
/* 1398 */ lw     $t4, 0x0($t4)
/* 139C */ sw     $a0, 0x30($sp)
/* 13A0 */ lw     $a2, 0x38($sp)
/* 13A4 */ lw     $t5, 0x0($t4)
/* 13A8 */ lw     $t9, 0x20($t5)  # gDLL_objfsa[7]
/* 13AC */ jalr   $t9
/* 13B0 */ nop
/* 13B4 */ lw     $gp, 0x20($sp)
/* 13B8 */ lui    $at, 0x4140
/* 13BC */ mtc1   $at, $f18
/* 13C0 */ lw     $t6, GOT_gDLL_baddiecontrol($gp)
/* 13C4 */ lw     $a0, 0x30($sp)
/* 13C8 */ swc1   $f18, 0x10($sp)
/* 13CC */ lw     $t6, 0x0($t6)
/* 13D0 */ or     $a1, $s0, $zero
/* 13D4 */ lw     $a2, 0x2C($sp)
/* 13D8 */ lw     $t7, 0x0($t6)
/* 13DC */ lui    $a3, 0x4000
/* 13E0 */ lw     $t9, 0x10($t7)  # gDLL_baddiecontrol[3]
/* 13E4 */ jalr   $t9
/* 13E8 */ nop
/* 13EC */ lw     $gp, 0x20($sp)
/* 13F0 */ or     $v0, $zero, $zero
.L13F4:
/* 13F4 */ lw     $ra, 0x24($sp)
/* 13F8 */ lw     $s0, 0x1C($sp)
/* 13FC */ addiu  $sp, $sp, 0x30
/* 1400 */ jr     $ra
/* 1404 */ nop

# Logic 0: goes to logic 5 at once.
glabel DFmole_logicStart
/* 1408 */ sw     $a0, 0x0($sp)
/* 140C */ sw     $a1, 0x4($sp)
/* 1410 */ sw     $a2, 0x8($sp)
/* 1414 */ addiu  $v0, $zero, 0x6
/* 1418 */ jr     $ra
/* 141C */ nop

# Logic 1: does nothing.
glabel DFmole_logicNone
/* 1420 */ sw     $a0, 0x0($sp)
/* 1424 */ sw     $a1, 0x4($sp)
/* 1428 */ sw     $a2, 0x8($sp)
/* 142C */ or     $v0, $zero, $zero
/* 1430 */ jr     $ra
/* 1434 */ nop

# Logic 2: walks along the curve, at the end animation state 7.
glabel DFmole_logicFollowPath
/* 1438 */ lui    $gp, 0x0
/* 143C */ ori    $gp, $gp, 0x0
/* 1440 */ nop
/* 1444 */ addiu  $sp, $sp, -0x48
/* 1448 */ sw     $s2, 0x2C($sp)
/* 144C */ sw     $s1, 0x28($sp)
/* 1450 */ or     $s1, $a1, $zero
/* 1454 */ or     $s2, $a0, $zero
/* 1458 */ sw     $ra, 0x34($sp)
/* 145C */ sw     $gp, 0x30($sp)
/* 1460 */ sw     $s0, 0x24($sp)
/* 1464 */ sw     $a2, 0x50($sp)
/* 1468 */ lw     $v0, 0xB8($s2)
/* 146C */ lui    $at, 0x40A0
/* 1470 */ lw     $t9, GOT_curveMoveAdvance($gp)
/* 1474 */ lw     $t6, 0x3F4($v0)
/* 1478 */ lw     $s0, 0x3F8($v0)
/* 147C */ sw     $t6, 0x3C($sp)
/* 1480 */ lwc1   $f6, 0xC($s2)
/* 1484 */ lwc1   $f4, 0x68($s0)
/* 1488 */ lwc1   $f10, 0x14($s2)
/* 148C */ lwc1   $f8, 0x70($s0)
/* 1490 */ sub.s  $f0, $f4, $f6
/* 1494 */ mtc1   $at, $f6
/* 1498 */ or     $a0, $s0, $zero
/* 149C */ sub.s  $f2, $f8, $f10
/* 14A0 */ mul.s  $f16, $f0, $f0
/* 14A4 */ nop
/* 14A8 */ mul.s  $f18, $f2, $f2
/* 14AC */ add.s  $f4, $f16, $f18
/* 14B0 */ div.s  $f8, $f6, $f4
/* 14B4 */ mfc1   $a1, $f8
/* 14B8 */ jalr   $t9
/* 14BC */ nop
/* 14C0 */ bnez   $v0, .L14D4
/* 14C4 */ lw     $gp, 0x30($sp)
/* 14C8 */ lw     $t7, 0x10($s0)
/* 14CC */ beqz   $t7, .L1518
/* 14D0 */ nop
.L14D4:
/* 14D4 */ lw     $t8, GOT_gDLL_curves($gp)
/* 14D8 */ or     $a0, $s0, $zero
/* 14DC */ lw     $t8, 0x0($t8)
/* 14E0 */ lw     $t9, 0x0($t8)
/* 14E4 */ lw     $t9, 0x90($t9)  # gDLL_curves[35]
/* 14E8 */ jalr   $t9
/* 14EC */ nop
/* 14F0 */ beqz   $v0, .L1518
/* 14F4 */ lw     $gp, 0x30($sp)
/* 14F8 */ addiu  $t0, $zero, 0x7
/* 14FC */ addiu  $t1, $zero, 0x1
/* 1500 */ sh     $t0, 0x26C($s1)
/* 1504 */ sb     $zero, 0x272($s1)
/* 1508 */ sb     $zero, 0x33A($s1)
/* 150C */ sh     $t1, 0x268($s1)
/* 1510 */ b      .L1680
/* 1514 */ or     $v0, $zero, $zero
.L1518:
/* 1518 */ lw     $t9, GOT_arctan2f($gp)
/* 151C */ lwc1   $f12, 0x74($s0)
/* 1520 */ lwc1   $f14, 0x7C($s0)
/* 1524 */ jalr   $t9
/* 1528 */ nop
/* 152C */ lhu    $t4, 0x0($s2)
/* 1530 */ andi   $t2, $v0, 0xFFFF
/* 1534 */ ori    $at, $zero, 0x8000
/* 1538 */ subu   $t5, $t2, $t4
/* 153C */ addu   $t6, $t5, $at
/* 1540 */ mtc1   $t6, $f10
/* 1544 */ lui    $at, 0x4700
/* 1548 */ mtc1   $at, $f16
/* 154C */ cvt.s.w $f0, $f10
/* 1550 */ mtc1   $zero, $f8
/* 1554 */ lw     $gp, 0x30($sp)
/* 1558 */ c.lt.s $f16, $f0
/* 155C */ nop
/* 1560 */ bc1fl  .L1578
/* 1564 */ lui    $at, 0xC700
/* 1568 */ lw     $at, GOT_ro($gp)
/* 156C */ lwc1   $f18, %lo(ro_2C)($at)
/* 1570 */ add.s  $f0, $f18, $f0
/* 1574 */ lui    $at, 0xC700
.L1578:
/* 1578 */ mtc1   $at, $f6
/* 157C */ nop
/* 1580 */ c.lt.s $f0, $f6
/* 1584 */ nop
/* 1588 */ bc1fl  .L15A0
/* 158C */ c.lt.s $f0, $f8
/* 1590 */ lw     $at, GOT_ro($gp)
/* 1594 */ lwc1   $f4, %lo(ro_30)($at)
/* 1598 */ add.s  $f0, $f4, $f0
/* 159C */ c.lt.s $f0, $f8
.L15A0:
/* 15A0 */ nop
/* 15A4 */ bc1fl  .L15B8
/* 15A8 */ mov.s  $f2, $f0
/* 15AC */ b      .L15B8
/* 15B0 */ neg.s  $f2, $f0
/* 15B4 */ mov.s  $f2, $f0
.L15B8:
/* 15B8 */ lw     $at, GOT_ro($gp)
/* 15BC */ lwc1   $f12, %lo(ro_34)($at)
/* 15C0 */ lui    $at, 0x3F80
/* 15C4 */ mtc1   $at, $f10
/* 15C8 */ lw     $at, GOT_ro($gp)
/* 15CC */ lwc1   $f16, %lo(ro_38)($at)
/* 15D0 */ lui    $at, 0x4F80
/* 15D4 */ div.s  $f18, $f2, $f16
/* 15D8 */ sub.s  $f0, $f10, $f18
/* 15DC */ c.lt.s $f0, $f12
/* 15E0 */ swc1   $f0, 0x278($s1)
/* 15E4 */ bc1fl  .L15F4
/* 15E8 */ lw     $t7, 0x3C($sp)
/* 15EC */ swc1   $f12, 0x278($s1)
/* 15F0 */ lw     $t7, 0x3C($sp)
.L15F4:
/* 15F4 */ mtc1   $zero, $f0
/* 15F8 */ lbu    $t8, 0x2($t7)
/* 15FC */ mtc1   $t8, $f6
/* 1600 */ bgez   $t8, .L1614
/* 1604 */ cvt.s.w $f4, $f6
/* 1608 */ mtc1   $at, $f8
/* 160C */ nop
/* 1610 */ add.s  $f4, $f4, $f8
.L1614:
/* 1614 */ lui    $at, 0x42C8
/* 1618 */ mtc1   $at, $f16
/* 161C */ lwc1   $f18, 0x278($s1)
/* 1620 */ lw     $t9, GOT_gDLL_objfsa($gp)
/* 1624 */ div.s  $f10, $f4, $f16
/* 1628 */ lui    $at, 0x4270
/* 162C */ mtc1   $at, $f4
/* 1630 */ or     $a0, $s2, $zero
/* 1634 */ or     $a1, $s1, $zero
/* 1638 */ mul.s  $f6, $f18, $f10
/* 163C */ swc1   $f6, 0x278($s1)
/* 1640 */ lwc1   $f8, 0x278($s1)
/* 1644 */ swc1   $f8, 0x28C($s1)
/* 1648 */ lw     $a3, 0x70($s0)
/* 164C */ lw     $a2, 0x68($s0)
/* 1650 */ lw     $t9, 0x0($t9)
/* 1654 */ swc1   $f0, 0x14($sp)
/* 1658 */ swc1   $f0, 0x10($sp)
/* 165C */ swc1   $f4, 0x18($sp)
/* 1660 */ lw     $t0, 0x0($t9)
/* 1664 */ lw     $t9, 0x1C($t0)  # gDLL_objfsa[6]
/* 1668 */ jalr   $t9
/* 166C */ nop
/* 1670 */ lw     $gp, 0x30($sp)
/* 1674 */ addiu  $t1, $zero, 0x8
/* 1678 */ sh     $t1, 0x26C($s1)
/* 167C */ or     $v0, $zero, $zero
.L1680:
/* 1680 */ lw     $ra, 0x34($sp)
/* 1684 */ lw     $s0, 0x24($sp)
/* 1688 */ lw     $s1, 0x28($sp)
/* 168C */ lw     $s2, 0x2C($sp)
/* 1690 */ jr     $ra
/* 1694 */ addiu  $sp, $sp, 0x48

# Logic 3: without food as target it digs in.
glabel DFmole_logicTargetGone
/* 1698 */ lui    $gp, 0x0
/* 169C */ ori    $gp, $gp, 0x0
/* 16A0 */ nop
/* 16A4 */ addiu  $sp, $sp, -0x20
/* 16A8 */ sw     $ra, 0x1C($sp)
/* 16AC */ sw     $gp, 0x18($sp)
/* 16B0 */ sw     $a0, 0x20($sp)
/* 16B4 */ sw     $a2, 0x28($sp)
/* 16B8 */ lh     $t6, 0x26C($a1)
/* 16BC */ addiu  $at, $zero, 0x6
/* 16C0 */ beql   $t6, $at, .L1718
/* 16C4 */ or     $v0, $zero, $zero
/* 16C8 */ lw     $t7, 0x2C8($a1)
/* 16CC */ beql   $t7, $zero, .L16FC
/* 16D0 */ addiu  $t9, $zero, 0x3
/* 16D4 */ lw     $t9, GOT_objGetPlayer($gp)
/* 16D8 */ sw     $a1, 0x24($sp)
/* 16DC */ jalr   $t9
/* 16E0 */ nop
/* 16E4 */ lw     $a1, 0x24($sp)
/* 16E8 */ lw     $gp, 0x18($sp)
/* 16EC */ lw     $t8, 0x2C8($a1)
/* 16F0 */ bnel   $v0, $t8, .L1718
/* 16F4 */ or     $v0, $zero, $zero
/* 16F8 */ addiu  $t9, $zero, 0x3
.L16FC:
/* 16FC */ addiu  $t0, $zero, 0x1
/* 1700 */ sh     $t9, 0x26C($a1)
/* 1704 */ sb     $t0, 0x272($a1)
/* 1708 */ sb     $zero, 0x33A($a1)
/* 170C */ b      .L1718
/* 1710 */ addiu  $v0, $zero, 0x6
/* 1714 */ or     $v0, $zero, $zero
.L1718:
/* 1718 */ lw     $ra, 0x1C($sp)
/* 171C */ addiu  $sp, $sp, 0x20
/* 1720 */ jr     $ra
/* 1724 */ nop

# Logic 4: path finding to the target, eats food when close, stops 50 units from the player.
glabel DFmole_logicChase
/* 1728 */ lui    $gp, 0x0
/* 172C */ ori    $gp, $gp, 0x0
/* 1730 */ nop
/* 1734 */ addiu  $sp, $sp, -0x48
/* 1738 */ sw     $s0, 0x28($sp)
/* 173C */ or     $s0, $a1, $zero
/* 1740 */ sw     $ra, 0x34($sp)
/* 1744 */ sw     $gp, 0x30($sp)
/* 1748 */ sw     $s1, 0x2C($sp)
/* 174C */ sw     $a0, 0x48($sp)
/* 1750 */ sw     $a2, 0x50($sp)
/* 1754 */ lw     $t6, 0x48($sp)
/* 1758 */ lw     $v0, 0xB8($t6)
/* 175C */ addiu  $t6, $zero, 0x3
/* 1760 */ lw     $t7, 0x3F4($v0)
/* 1764 */ sw     $t7, 0x3C($sp)
/* 1768 */ lw     $t8, 0x2C8($s0)
/* 176C */ addiu  $t7, $zero, 0x1
/* 1770 */ beql   $t8, $zero, .L19B4
/* 1774 */ sh     $t6, 0x26C($s0)
/* 1778 */ lw     $t9, GOT_objGetPlayer($gp)
/* 177C */ sw     $v0, 0x44($sp)
/* 1780 */ jalr   $t9
/* 1784 */ nop
/* 1788 */ lw     $t9, 0x2C8($s0)
/* 178C */ lw     $gp, 0x30($sp)
/* 1790 */ mtc1   $zero, $f0
/* 1794 */ xor    $t0, $v0, $t9
/* 1798 */ sltiu  $t0, $t0, 0x1
/* 179C */ sb     $t0, 0x3B($sp)
/* 17A0 */ addiu  $t1, $zero, 0x8
/* 17A4 */ sh     $t1, 0x26C($s0)
/* 17A8 */ swc1   $f0, 0x288($s0)
/* 17AC */ swc1   $f0, 0x284($s0)
/* 17B0 */ lw     $s1, 0x44($sp)
/* 17B4 */ lw     $t9, GOT_bcopy($gp)
/* 17B8 */ lw     $a0, 0x48($sp)
/* 17BC */ addiu  $s1, $s1, 0x34C
/* 17C0 */ or     $a1, $s1, $zero
/* 17C4 */ addiu  $a2, $zero, 0xC
/* 17C8 */ jalr   $t9
/* 17CC */ addiu  $a0, $a0, 0xC
/* 17D0 */ lw     $gp, 0x30($sp)
/* 17D4 */ lw     $a0, 0x2C8($s0)
/* 17D8 */ lw     $a1, 0x44($sp)
/* 17DC */ lw     $t9, GOT_bcopy($gp)
/* 17E0 */ addiu  $a2, $zero, 0xC
/* 17E4 */ addiu  $a0, $a0, 0xC
/* 17E8 */ jalr   $t9
/* 17EC */ addiu  $a1, $a1, 0x358
/* 17F0 */ lw     $gp, 0x30($sp)
/* 17F4 */ lw     $a1, 0x44($sp)
/* 17F8 */ or     $a0, $s1, $zero
/* 17FC */ lw     $t9, GOT_voxPathUpdate($gp)
/* 1800 */ addiu  $a1, $a1, 0x374
/* 1804 */ jalr   $t9
/* 1808 */ nop
/* 180C */ lbu    $v1, 0x3B($sp)
/* 1810 */ lw     $gp, 0x30($sp)
/* 1814 */ lui    $at, 0x41A0
/* 1818 */ beql   $v1, $zero, .L1858
/* 181C */ lwc1   $f0, 0x2B8($s0)
/* 1820 */ lui    $at, 0x4248
/* 1824 */ mtc1   $at, $f6
/* 1828 */ lwc1   $f4, 0x2B8($s0)
/* 182C */ lw     $t2, 0x3C($sp)
/* 1830 */ c.lt.s $f4, $f6
/* 1834 */ nop
/* 1838 */ bc1t   .L184C
/* 183C */ nop
/* 1840 */ lbu    $t3, 0x0($t2)
/* 1844 */ bnel   $t3, $zero, .L18BC
/* 1848 */ lbu    $t9, 0x25($s1)
.L184C:
/* 184C */ b      .L18B8
/* 1850 */ sh     $zero, 0x26C($s0)
/* 1854 */ lwc1   $f0, 0x2B8($s0)
.L1858:
/* 1858 */ mtc1   $at, $f8
/* 185C */ lw     $t4, 0x3C($sp)
/* 1860 */ c.lt.s $f0, $f8
/* 1864 */ nop
/* 1868 */ bc1tl  .L189C
/* 186C */ lw     $v1, 0x2C8($s0)
/* 1870 */ lhu    $t5, 0x4($t4)
/* 1874 */ slti   $at, $t5, 0xB
/* 1878 */ bnez   $at, .L18B8
/* 187C */ lui    $at, 0x41F0
/* 1880 */ mtc1   $at, $f10
/* 1884 */ nop
/* 1888 */ c.lt.s $f0, $f10
/* 188C */ nop
/* 1890 */ bc1fl  .L18BC
/* 1894 */ lbu    $t9, 0x25($s1)
/* 1898 */ lw     $v1, 0x2C8($s0)
.L189C:
/* 189C */ addiu  $t6, $zero, 0x4
/* 18A0 */ sh     $t6, 0x26C($s0)
/* 18A4 */ lbu    $t7, 0xAF($v1)
/* 18A8 */ addiu  $v0, $zero, 0x4
/* 18AC */ ori    $t8, $t7, 0x8
/* 18B0 */ b      .L19C8
/* 18B4 */ sb     $t8, 0xAF($v1)
.L18B8:
/* 18B8 */ lbu    $t9, 0x25($s1)
.L18BC:
/* 18BC */ lui    $at, 0x4270
/* 18C0 */ bnez   $t9, .L190C
/* 18C4 */ nop
/* 18C8 */ lw     $t0, GOT_gDLL_objfsa($gp)
/* 18CC */ mtc1   $zero, $f0
/* 18D0 */ mtc1   $at, $f16
/* 18D4 */ lw     $a2, 0x18($s1)
/* 18D8 */ lw     $a3, 0x20($s1)
/* 18DC */ lw     $t0, 0x0($t0)
/* 18E0 */ swc1   $f0, 0x14($sp)
/* 18E4 */ swc1   $f0, 0x10($sp)
/* 18E8 */ swc1   $f16, 0x18($sp)
/* 18EC */ lw     $t1, 0x0($t0)
/* 18F0 */ lw     $a0, 0x48($sp)
/* 18F4 */ or     $a1, $s0, $zero
/* 18F8 */ lw     $t9, 0x1C($t1)  # gDLL_objfsa[6]
/* 18FC */ jalr   $t9
/* 1900 */ nop
/* 1904 */ b      .L19C4
/* 1908 */ lw     $gp, 0x30($sp)
.L190C:
/* 190C */ beqz   $v1, .L1968
/* 1910 */ lui    $at, 0x4120
/* 1914 */ lui    $at, 0x41A0
/* 1918 */ mtc1   $at, $f18
/* 191C */ lui    $at, 0x41F0
/* 1920 */ mtc1   $at, $f4
/* 1924 */ lw     $t2, GOT_gDLL_objfsa($gp)
/* 1928 */ lui    $at, 0x4270
/* 192C */ mtc1   $at, $f6
/* 1930 */ lw     $a2, 0x18($s1)
/* 1934 */ lw     $a3, 0x20($s1)
/* 1938 */ lw     $t2, 0x0($t2)
/* 193C */ swc1   $f18, 0x10($sp)
/* 1940 */ swc1   $f4, 0x14($sp)
/* 1944 */ swc1   $f6, 0x18($sp)
/* 1948 */ lw     $t3, 0x0($t2)
/* 194C */ lw     $a0, 0x48($sp)
/* 1950 */ or     $a1, $s0, $zero
/* 1954 */ lw     $t9, 0x1C($t3)  # gDLL_objfsa[6]
/* 1958 */ jalr   $t9
/* 195C */ nop
/* 1960 */ b      .L19C4
/* 1964 */ lw     $gp, 0x30($sp)
.L1968:
/* 1968 */ mtc1   $at, $f0
/* 196C */ lw     $t4, GOT_gDLL_objfsa($gp)
/* 1970 */ lui    $at, 0x4270
/* 1974 */ mtc1   $at, $f8
/* 1978 */ lw     $a2, 0x18($s1)
/* 197C */ lw     $a3, 0x20($s1)
/* 1980 */ lw     $t4, 0x0($t4)
/* 1984 */ swc1   $f0, 0x14($sp)
/* 1988 */ swc1   $f0, 0x10($sp)
/* 198C */ swc1   $f8, 0x18($sp)
/* 1990 */ lw     $t5, 0x0($t4)
/* 1994 */ lw     $a0, 0x48($sp)
/* 1998 */ or     $a1, $s0, $zero
/* 199C */ lw     $t9, 0x1C($t5)  # gDLL_objfsa[6]
/* 19A0 */ jalr   $t9
/* 19A4 */ nop
/* 19A8 */ b      .L19C4
/* 19AC */ lw     $gp, 0x30($sp)
/* 19B0 */ sh     $t6, 0x26C($s0)
.L19B4:
/* 19B4 */ sb     $t7, 0x272($s0)
/* 19B8 */ sb     $zero, 0x33A($s0)
/* 19BC */ b      .L19C8
/* 19C0 */ addiu  $v0, $zero, 0x6
.L19C4:
/* 19C4 */ or     $v0, $zero, $zero
.L19C8:
/* 19C8 */ lw     $ra, 0x34($sp)
/* 19CC */ lw     $s0, 0x28($sp)
/* 19D0 */ lw     $s1, 0x2C($sp)
/* 19D4 */ jr     $ra
/* 19D8 */ addiu  $sp, $sp, 0x48

# Logic 5: comes up when hidden, timer over and there is a target.
glabel DFmole_logicWaitForTarget
/* 19DC */ lui    $gp, 0x0
/* 19E0 */ ori    $gp, $gp, 0x0
/* 19E4 */ nop
/* 19E8 */ addiu  $sp, $sp, -0x20
/* 19EC */ sw     $ra, 0x1C($sp)
/* 19F0 */ sw     $gp, 0x18($sp)
/* 19F4 */ sw     $a2, 0x28($sp)
/* 19F8 */ lw     $t6, 0x2C8($a1)
/* 19FC */ lw     $v0, 0xB8($a0)
/* 1A00 */ beqz   $t6, .L1A64
/* 1A04 */ lw     $v1, 0x3F4($v0)
/* 1A08 */ lh     $t7, 0x26C($a1)
/* 1A0C */ addiu  $at, $zero, 0x1
/* 1A10 */ bnel   $t7, $at, .L1A68
/* 1A14 */ or     $v0, $zero, $zero
/* 1A18 */ lhu    $t8, 0x4($v1)
/* 1A1C */ bnel   $t8, $zero, .L1A68
/* 1A20 */ or     $v0, $zero, $zero
/* 1A24 */ lw     $t9, GOT_gDLL_objfsa($gp)
/* 1A28 */ sw     $a1, 0x24($sp)
/* 1A2C */ lui    $a2, 0x4040
/* 1A30 */ lw     $t9, 0x0($t9)
/* 1A34 */ addiu  $a3, $zero, 0x1
/* 1A38 */ lw     $t0, 0x0($t9)
/* 1A3C */ lw     $t9, 0x30($t0)  # gDLL_objfsa[11]
/* 1A40 */ jalr   $t9
/* 1A44 */ nop
/* 1A48 */ lw     $a1, 0x24($sp)
/* 1A4C */ lw     $gp, 0x18($sp)
/* 1A50 */ addiu  $t1, $zero, 0x2
/* 1A54 */ addiu  $t2, $zero, 0x1
/* 1A58 */ sh     $t1, 0x26C($a1)
/* 1A5C */ sb     $t2, 0x272($a1)
/* 1A60 */ sb     $zero, 0x33A($a1)
.L1A64:
/* 1A64 */ or     $v0, $zero, $zero
.L1A68:
/* 1A68 */ lw     $ra, 0x1C($sp)
/* 1A6C */ addiu  $sp, $sp, 0x20
/* 1A70 */ jr     $ra
/* 1A74 */ nop
/* 1A78 */ nop
/* 1A7C */ nop

dll_rodata
ro_0:
    .word 0x3CF5C28F  # 0.03f
ro_4:
    .word 0x3D23D70A  # 0.04f
ro_8:
    .word 0x3D23D70A  # 0.04f
ro_C:
    .word 0x3D23D70A  # 0.04f
ro_10:
    .word 0x3DCCCCCD  # 0.1f
ro_14:
    .word 0x3F7851EC  # 0.97f
ro_18:
    .word 0x3C23D70A  # 0.01f
ro_1C:
    .word 0x3DA3D70A  # 0.08f
ro_20:
    .word 0x3C75C28F  # 0.015f
ro_24:
    .word 0x3DCCCCCD  # 0.1f
ro_28:
    .word 0x3DA3D70A  # 0.08f
ro_2C:
    .word 0xC77FFF00  # -65535f
ro_30:
    .word 0x477FFF00  # 65535f
ro_34:
    .word 0x3C23D70A  # 0.01f
ro_38:
    .word 0x46FFFE00  # 32767f
    .word 0x00000000

dll_data
data_0:
    .word 0x00000002
data_4:
    .word 0x05370538
    .word 0x05390000
    .word 0x00000000

dll_bss
bss_0: .space 0x28
bss_28: .space 0x18
