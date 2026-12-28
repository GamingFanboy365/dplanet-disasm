# DLL 750 (id 0x821D): DR_HighTop (objects: DR_HighTop)
# text 0x21D0, rodata 0x70, data 0xF0, bss 0x30
.include "dll.inc"

dll_header 8, 1, 1
dll_ctor   DR_HighTop_ctor
dll_dtor   DR_HighTop_dtor
dll_export DR_HighTop_setup  # 0
dll_export DR_HighTop_control  # 1
dll_export DR_HighTop_update  # 2
dll_export DR_HighTop_print  # 3
dll_export DR_HighTop_free  # 4
dll_export DR_HighTop_getModelFlags  # 5
dll_export DR_HighTop_getStateSize  # 6
dll_export DR_HighTop_getHeadPoint  # 7
dll_header_end

dll_got
got_import gDLL_objfsa, 0x10
got_import gDLL_objcollide, 0x14
got_import menuSet, 0x18
got_import D_8008CA24, 0x1C
got_import sqrtf, 0x20
got_import curveMoveAdvance, 0x24
got_import gDLL_curves, 0x28
got_import arctan2f, 0x2C
got_import mathSinF, 0x30
got_import mathCosF, 0x34
got_import D_8008C950, 0x38
got_import D_8008C958, 0x3C
got_import hitAddExtraObject, 0x40
got_import objBlinkEyes, 0x44
got_import objUpdateJawSound, 0x48
got_import joyMaskButtons, 0x4C
got_import gDLL_animseq, 0x50
got_import bitTableSet, 0x54
got_import mathRnd, 0x58
got_import objStartJawSoundFrom, 0x5C
got_import objGetHit, 0x60
got_import objDrawModel, 0x64
got_import objGetAttachPoint, 0x68
got_import objGetAttachPoints, 0x6C
got_import objGetGroup, 0x70
got_import objFindJoint, 0x74
got_import menuUnset, 0x78
got_import gDLL_amsfx, 0x7C
got_import gDLL_partfx, 0x80
got_import objGetSpineJoints, 0x84
got_import objSetAnim, 0x88
got_import objSetBlendTime, 0x8C
got_import objCalcAnimSpeed, 0x90
got_import envLightFxStart, 0x94
got_import bitTableGet, 0x98
got_import objGetPlayer, 0x9C
got_import sinTable, 0xA0
got_import cosTable, 0xA4
got_import objNewPlacement, 0xA8
got_import objSetupObject, 0xAC
dll_gp_relocs
    .word DR_HighTop_fillStateTable
    .word DR_HighTop_ctor
    .word DR_HighTop_setup
    .word DR_HighTop_control
    .word DR_HighTop_print
    .word DR_HighTop_free
    .word DR_HighTop_footSteps
    .word DR_HighTop_seqCallback
    .word DR_HighTop_stopMoving
    .word DR_HighTop_stateStand
    .word DR_HighTop_stateWalk
    .word DR_HighTop_stateHurt
    .word DR_HighTop_turnHead
    .word DR_HighTop_pathCommand
    .word DR_HighTop_stateCaptive
    .word DR_HighTop_stateWaitFreed
    .word DR_HighTop_stateStartPath
    .word DR_HighTop_stateRest
    .word DR_HighTop_getHeadPoint
    .word DR_HighTop_createHelperD4
dll_data_relocs
dll_got_end

dll_text

# called by ctor: writes the 9 state functions into the table
glabel DR_HighTop_fillStateTable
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
/* 0038 */ lw     $t5, GOT_text($gp)
/* 003C */ lw     $at, GOT_bss($gp)
/* 0040 */ addiu  $t6, $t6, %lo(DR_HighTop_stateStart)
/* 0044 */ addiu  $t7, $t7, %lo(DR_HighTop_stateStand)
/* 0048 */ addiu  $t8, $t8, %lo(DR_HighTop_stateWalk)
/* 004C */ addiu  $t9, $t9, %lo(DR_HighTop_stateHurt)
/* 0050 */ addiu  $t0, $t0, %lo(DR_HighTop_stateCaptive)
/* 0054 */ addiu  $t1, $t1, %lo(DR_HighTop_stateWaitFreed)
/* 0058 */ addiu  $t2, $t2, %lo(DR_HighTop_stateStartPath)
/* 005C */ addiu  $t3, $t3, %lo(DR_HighTop_stateWaitTalk)
/* 0060 */ addiu  $t4, $t4, %lo(DR_HighTop_stateRest)
/* 0064 */ sw     $t6, 0x0($v0)
/* 0068 */ sw     $t7, 0x4($v0)
/* 006C */ sw     $t8, 0x8($v0)
/* 0070 */ sw     $t9, 0xC($v0)
/* 0074 */ sw     $t0, 0x10($v0)
/* 0078 */ sw     $t1, 0x14($v0)
/* 007C */ sw     $t2, 0x18($v0)
/* 0080 */ sw     $t3, 0x1C($v0)
/* 0084 */ sw     $t4, 0x20($v0)
/* 0088 */ addiu  $t5, $t5, %lo(DR_HighTop_emptyState)
/* 008C */ sw     $t5, %lo(bss_24)($at)
/* 0090 */ jr     $ra
/* 0094 */ nop

glabel DR_HighTop_ctor
/* 0098 */ lui    $gp, 0x0
/* 009C */ ori    $gp, $gp, 0x0
/* 00A0 */ nop
/* 00A4 */ addiu  $sp, $sp, -0x20
/* 00A8 */ sw     $ra, 0x1C($sp)
/* 00AC */ sw     $gp, 0x18($sp)
/* 00B0 */ sw     $a0, 0x20($sp)
/* 00B4 */ lw     $t9, GOT_text($gp)
/* 00B8 */ addiu  $t9, $t9, %lo(DR_HighTop_fillStateTable)
/* 00BC */ jalr   $t9
/* 00C0 */ nop
/* 00C4 */ lw     $gp, 0x18($sp)
/* 00C8 */ lw     $ra, 0x1C($sp)
/* 00CC */ addiu  $sp, $sp, 0x20
/* 00D0 */ jr     $ra
/* 00D4 */ nop

glabel DR_HighTop_dtor
/* 00D8 */ sw     $a0, 0x0($sp)
/* 00DC */ jr     $ra
/* 00E0 */ nop

# export 0
glabel DR_HighTop_setup
/* 00E4 */ lui    $gp, 0x0
/* 00E8 */ ori    $gp, $gp, 0x0
/* 00EC */ nop
/* 00F0 */ addiu  $sp, $sp, -0x70
/* 00F4 */ sw     $s2, 0x24($sp)
/* 00F8 */ or     $s2, $a0, $zero
/* 00FC */ sw     $ra, 0x2C($sp)
/* 0100 */ sw     $gp, 0x28($sp)
/* 0104 */ sw     $s1, 0x20($sp)
/* 0108 */ sw     $s0, 0x1C($sp)
/* 010C */ sw     $a2, 0x78($sp)
/* 0110 */ lw     $t6, GOT_data($gp)
/* 0114 */ lw     $t8, GOT_data($gp)
/* 0118 */ lw     $s0, 0xB8($s2)
/* 011C */ lw     $t6, %lo(data_A0)($t6)
/* 0120 */ addiu  $t8, $t8, %lo(data_A4)
/* 0124 */ addiu  $t7, $sp, 0x4C
/* 0128 */ sw     $t6, 0x60($sp)
/* 012C */ lw     $at, 0x0($t8)
/* 0130 */ lw     $t1, 0x4($t8)
/* 0134 */ lw     $t3, GOT_data($gp)
/* 0138 */ sw     $at, 0x0($t7)
/* 013C */ lw     $at, 0x8($t8)
/* 0140 */ sw     $t1, 0x4($t7)
/* 0144 */ lw     $t1, 0xC($t8)
/* 0148 */ sw     $at, 0x8($t7)
/* 014C */ lhu    $at, 0x10($t8)
/* 0150 */ addiu  $t3, $t3, %lo(data_B8)
/* 0154 */ sw     $t1, 0xC($t7)
/* 0158 */ sh     $at, 0x10($t7)
/* 015C */ lw     $at, 0x0($t3)
/* 0160 */ addiu  $t2, $sp, 0x38
/* 0164 */ lw     $t6, 0x4($t3)
/* 0168 */ sw     $at, 0x0($t2)
/* 016C */ lw     $at, 0x8($t3)
/* 0170 */ sw     $t6, 0x4($t2)
/* 0174 */ lw     $t6, 0xC($t3)
/* 0178 */ sw     $at, 0x8($t2)
/* 017C */ lhu    $at, 0x10($t3)
/* 0180 */ sw     $t6, 0xC($t2)
/* 0184 */ lw     $t7, GOT_text($gp)
/* 0188 */ sh     $at, 0x10($t2)
/* 018C */ lb     $t0, 0x18($a1)
/* 0190 */ addiu  $t7, $t7, %lo(DR_HighTop_seqCallback)
/* 0194 */ sw     $t7, 0xBC($s2)
/* 0198 */ sll    $t9, $t0, 8
/* 019C */ sh     $t9, 0x0($s2)
/* 01A0 */ lb     $t8, 0x19($a1)
/* 01A4 */ addiu  $t1, $zero, 0x5
/* 01A8 */ addiu  $t5, $zero, -0x1
/* 01AC */ sh     $t1, 0xA5E($s0)
/* 01B0 */ sb     $t5, 0xA75($s0)
/* 01B4 */ sb     $t8, 0xA70($s0)
/* 01B8 */ lw     $v0, 0x64($s2)
/* 01BC */ beqz   $v0, .L1E8
/* 01C0 */ nop
/* 01C4 */ lw     $t4, 0x30($v0)
/* 01C8 */ lw     $at, GOT_ro($gp)
/* 01CC */ ori    $t2, $t4, 0xA10
/* 01D0 */ sw     $t2, 0x30($v0)
/* 01D4 */ lw     $v0, 0x64($s2)
/* 01D8 */ lwc1   $f6, %lo(ro_0)($at)
/* 01DC */ lwc1   $f4, 0x0($v0)
/* 01E0 */ mul.s  $f8, $f4, $f6
/* 01E4 */ swc1   $f8, 0x2C($v0)
.L1E8:
/* 01E8 */ lw     $t3, GOT_gDLL_objfsa($gp)
/* 01EC */ or     $a0, $s2, $zero
/* 01F0 */ or     $a1, $s0, $zero
/* 01F4 */ lw     $t3, 0x0($t3)
/* 01F8 */ addiu  $a2, $zero, 0x9
/* 01FC */ addiu  $a3, $zero, 0x1
/* 0200 */ lw     $t6, 0x0($t3)
/* 0204 */ lw     $t9, 0x4($t6)  # gDLL_objfsa[0]
/* 0208 */ jalr   $t9
/* 020C */ nop
/* 0210 */ lw     $gp, 0x28($sp)
/* 0214 */ addiu  $s1, $s0, 0x4
/* 0218 */ lui    $a1, 0x600
/* 021C */ lw     $at, GOT_ro($gp)
/* 0220 */ lw     $t0, GOT_gDLL_objcollide($gp)
/* 0224 */ ori    $a1, $a1, 0x4
/* 0228 */ lwc1   $f10, %lo(ro_4)($at)
/* 022C */ sb     $zero, 0x25B($s0)
/* 0230 */ or     $a0, $s1, $zero
/* 0234 */ swc1   $f10, 0x29C($s0)
/* 0238 */ lw     $t0, 0x0($t0)
/* 023C */ or     $a2, $zero, $zero
/* 0240 */ or     $a3, $zero, $zero
/* 0244 */ lw     $t7, 0x0($t0)
/* 0248 */ lw     $t9, 0x4($t7)  # gDLL_objcollide[0]
/* 024C */ jalr   $t9
/* 0250 */ nop
/* 0254 */ lw     $gp, 0x28($sp)
/* 0258 */ addiu  $t8, $zero, 0x8
/* 025C */ sw     $t8, 0x10($sp)
/* 0260 */ lw     $t1, GOT_gDLL_objcollide($gp)
/* 0264 */ lw     $a2, GOT_data($gp)
/* 0268 */ lw     $a3, GOT_data($gp)
/* 026C */ lw     $t1, 0x0($t1)
/* 0270 */ or     $a0, $s1, $zero
/* 0274 */ addiu  $a1, $zero, 0x2
/* 0278 */ lw     $t5, 0x0($t1)
/* 027C */ addiu  $a2, $a2, %lo(data_80)
/* 0280 */ addiu  $a3, $a3, %lo(data_98)
/* 0284 */ lw     $t9, 0x8($t5)  # gDLL_objcollide[1]
/* 0288 */ jalr   $t9
/* 028C */ nop
/* 0290 */ lw     $gp, 0x28($sp)
/* 0294 */ addiu  $t4, $sp, 0x60
/* 0298 */ sw     $t4, 0x10($sp)
/* 029C */ lw     $t2, GOT_gDLL_objcollide($gp)
/* 02A0 */ lw     $a2, GOT_data($gp)
/* 02A4 */ lw     $a3, GOT_data($gp)
/* 02A8 */ lw     $t2, 0x0($t2)
/* 02AC */ or     $a0, $s1, $zero
/* 02B0 */ addiu  $a1, $zero, 0x4
/* 02B4 */ lw     $t3, 0x0($t2)
/* 02B8 */ addiu  $a2, $a2, %lo(data_40)
/* 02BC */ addiu  $a3, $a3, %lo(data_70)
/* 02C0 */ lw     $t9, 0xC($t3)  # gDLL_objcollide[2]
/* 02C4 */ jalr   $t9
/* 02C8 */ nop
/* 02CC */ lw     $gp, 0x28($sp)
/* 02D0 */ or     $a0, $s2, $zero
/* 02D4 */ or     $a1, $s1, $zero
/* 02D8 */ lw     $t6, GOT_gDLL_objcollide($gp)
/* 02DC */ lw     $t6, 0x0($t6)
/* 02E0 */ lw     $t0, 0x0($t6)
/* 02E4 */ lw     $t9, 0x20($t0)  # gDLL_objcollide[7]
/* 02E8 */ jalr   $t9
/* 02EC */ nop
/* 02F0 */ lw     $gp, 0x28($sp)
/* 02F4 */ addiu  $a0, $zero, 0x35
/* 02F8 */ lw     $t9, GOT_menuSet($gp)
/* 02FC */ jalr   $t9
/* 0300 */ nop
/* 0304 */ lw     $gp, 0x28($sp)
/* 0308 */ addiu  $t7, $zero, 0x9
/* 030C */ sw     $t7, 0x10($sp)
/* 0310 */ lw     $t8, GOT_D_8008CA24($gp)
/* 0314 */ addiu  $s1, $s0, 0x3B8
/* 0318 */ or     $a1, $s1, $zero
/* 031C */ lw     $t8, 0x4($t8)
/* 0320 */ or     $a0, $s2, $zero
/* 0324 */ addiu  $a2, $zero, -0x11C7
/* 0328 */ lw     $t1, 0x0($t8)
/* 032C */ addiu  $a3, $zero, 0x5C71
/* 0330 */ lw     $t9, 0xC($t1)
/* 0334 */ jalr   $t9
/* 0338 */ nop
/* 033C */ lw     $gp, 0x28($sp)
/* 0340 */ or     $a0, $s1, $zero
/* 0344 */ addiu  $a1, $zero, 0x12C
/* 0348 */ lw     $t5, GOT_D_8008CA24($gp)
/* 034C */ addiu  $a2, $zero, 0x78
/* 0350 */ lw     $t5, 0x4($t5)
/* 0354 */ lw     $t4, 0x0($t5)
/* 0358 */ lw     $t9, 0x18($t4)
/* 035C */ jalr   $t9
/* 0360 */ nop
/* 0364 */ lw     $gp, 0x28($sp)
/* 0368 */ or     $a0, $s1, $zero
/* 036C */ addiu  $a1, $sp, 0x38
/* 0370 */ lw     $t2, GOT_D_8008CA24($gp)
/* 0374 */ addiu  $a2, $sp, 0x4C
/* 0378 */ addiu  $a3, $zero, 0x9
/* 037C */ lw     $t2, 0x4($t2)
/* 0380 */ lw     $t3, 0x0($t2)
/* 0384 */ lw     $t9, 0x1C($t3)
/* 0388 */ jalr   $t9
/* 038C */ nop
/* 0390 */ lbu    $t6, 0x861($s0)
/* 0394 */ lw     $gp, 0x28($sp)
/* 0398 */ addiu  $t1, $zero, 0x5
/* 039C */ ori    $t7, $t6, 0x2
/* 03A0 */ ori    $t5, $t7, 0x8
/* 03A4 */ sb     $t7, 0x861($s0)
/* 03A8 */ sb     $t5, 0x861($s0)
/* 03AC */ ori    $t4, $t5, 0x1
/* 03B0 */ sh     $t1, 0xA60($s0)
/* 03B4 */ sb     $t4, 0x861($s0)
/* 03B8 */ lw     $t3, 0x50($s2)
/* 03BC */ addiu  $t2, $zero, 0x7F
/* 03C0 */ sb     $t2, 0x9A($t3)
/* 03C4 */ lw     $ra, 0x2C($sp)
/* 03C8 */ lw     $s0, 0x1C($sp)
/* 03CC */ lw     $s1, 0x20($sp)
/* 03D0 */ lw     $s2, 0x24($sp)
/* 03D4 */ jr     $ra
/* 03D8 */ addiu  $sp, $sp, 0x70

# export 1
glabel DR_HighTop_control
/* 03DC */ lui    $gp, 0x0
/* 03E0 */ ori    $gp, $gp, 0x0
/* 03E4 */ nop
/* 03E8 */ addiu  $sp, $sp, -0x68
/* 03EC */ sw     $s1, 0x24($sp)
/* 03F0 */ or     $s1, $a0, $zero
/* 03F4 */ sw     $ra, 0x2C($sp)
/* 03F8 */ sw     $gp, 0x28($sp)
/* 03FC */ sw     $s0, 0x20($sp)
/* 0400 */ lui    $at, 0x4040
/* 0404 */ lw     $s0, 0xB8($s1)
/* 0408 */ mtc1   $at, $f4
/* 040C */ lui    $at, 0xFFFF
/* 0410 */ ori    $at, $at, 0x7FFF
/* 0414 */ swc1   $f4, 0x44($sp)
/* 0418 */ lw     $v0, 0xA74($s0)
/* 041C */ lw     $t0, 0x0($s0)
/* 0420 */ lhu    $t2, 0xA6C($s0)
/* 0424 */ sll    $t7, $v0, 4
/* 0428 */ srl    $t8, $t7, 31
/* 042C */ addiu  $t6, $zero, 0x5
/* 0430 */ sltiu  $t9, $t8, 0x1
/* 0434 */ and    $t1, $t0, $at
/* 0438 */ andi   $t3, $t2, 0x40
/* 043C */ sh     $t6, 0xA5E($s0)
/* 0440 */ sb     $t9, 0x25B($s0)
/* 0444 */ sb     $zero, 0x348($s0)
/* 0448 */ beqz   $t3, .L5F8
/* 044C */ sw     $t1, 0x0($s0)
/* 0450 */ lwc1   $f6, 0x8D8($s0)
/* 0454 */ lwc1   $f8, 0xC($s1)
/* 0458 */ lwc1   $f10, 0x8E0($s0)
/* 045C */ lwc1   $f16, 0x14($s1)
/* 0460 */ sub.s  $f0, $f6, $f8
/* 0464 */ lw     $t9, GOT_sqrtf($gp)
/* 0468 */ sub.s  $f14, $f10, $f16
/* 046C */ mul.s  $f18, $f0, $f0
/* 0470 */ nop
/* 0474 */ mul.s  $f4, $f14, $f14
/* 0478 */ jalr   $t9
/* 047C */ add.s  $f12, $f18, $f4
/* 0480 */ lui    $at, 0x428C
/* 0484 */ mtc1   $at, $f2
/* 0488 */ addiu  $a2, $s0, 0x870
/* 048C */ lw     $gp, 0x28($sp)
/* 0490 */ c.lt.s $f0, $f2
/* 0494 */ or     $a0, $a2, $zero
/* 0498 */ bc1fl  .L540
/* 049C */ c.lt.s $f0, $f2
/* 04A0 */ lw     $t9, GOT_curveMoveAdvance($gp)
/* 04A4 */ lui    $a1, 0x3FF3
/* 04A8 */ ori    $a1, $a1, 0x3333
/* 04AC */ jalr   $t9
/* 04B0 */ sw     $a2, 0x38($sp)
/* 04B4 */ lw     $gp, 0x28($sp)
/* 04B8 */ bnez   $v0, .L4CC
/* 04BC */ lw     $a2, 0x38($sp)
/* 04C0 */ lw     $t4, 0x10($a2)
/* 04C4 */ beqz   $t4, .L568
/* 04C8 */ nop
.L4CC:
/* 04CC */ lw     $t5, GOT_gDLL_curves($gp)
/* 04D0 */ sw     $a2, 0x38($sp)
/* 04D4 */ or     $a0, $a2, $zero
/* 04D8 */ lw     $t5, 0x0($t5)
/* 04DC */ lw     $t6, 0x0($t5)
/* 04E0 */ lw     $t9, 0x90($t6)  # gDLL_curves[35]
/* 04E4 */ jalr   $t9
/* 04E8 */ nop
/* 04EC */ lw     $gp, 0x28($sp)
/* 04F0 */ beqz   $v0, .L514
/* 04F4 */ lw     $a2, 0x38($sp)
/* 04F8 */ lhu    $t7, 0xA6C($s0)
/* 04FC */ lbu    $t0, 0x861($s0)
/* 0500 */ andi   $t8, $t7, 0xFEBF
/* 0504 */ andi   $t1, $t0, 0xFFFD
/* 0508 */ sh     $t8, 0xA6C($s0)
/* 050C */ b      .L568
/* 0510 */ sb     $t1, 0x861($s0)
.L514:
/* 0514 */ lw     $t2, 0x9C($a2)
/* 0518 */ lw     $t9, GOT_text($gp)
/* 051C */ or     $a0, $s1, $zero
/* 0520 */ lbu    $a1, 0x18($t2)
/* 0524 */ addiu  $t9, $t9, %lo(DR_HighTop_pathCommand)
/* 0528 */ jalr   $t9
/* 052C */ sw     $a2, 0x38($sp)
/* 0530 */ lw     $gp, 0x28($sp)
/* 0534 */ b      .L568
/* 0538 */ lw     $a2, 0x38($sp)
/* 053C */ c.lt.s $f0, $f2
.L540:
/* 0540 */ lui    $at, 0x4100
/* 0544 */ bc1fl  .L560
/* 0548 */ mtc1   $at, $f6
/* 054C */ mtc1   $zero, $f0
/* 0550 */ addiu  $a2, $s0, 0x870
/* 0554 */ b      .L568
/* 0558 */ swc1   $f0, 0x44($sp)
/* 055C */ mtc1   $at, $f6
.L560:
/* 0560 */ addiu  $a2, $s0, 0x870
/* 0564 */ swc1   $f6, 0x44($sp)
.L568:
/* 0568 */ lw     $t9, GOT_arctan2f($gp)
/* 056C */ lwc1   $f8, 0xC($s1)
/* 0570 */ lwc1   $f10, 0x68($a2)
/* 0574 */ lwc1   $f16, 0x14($s1)
/* 0578 */ lwc1   $f18, 0x70($a2)
/* 057C */ sub.s  $f12, $f8, $f10
/* 0580 */ jalr   $t9
/* 0584 */ sub.s  $f14, $f16, $f18
/* 0588 */ lw     $gp, 0x28($sp)
/* 058C */ negu   $a0, $v0
/* 0590 */ sll    $t4, $a0, 16
/* 0594 */ lw     $t9, GOT_mathSinF($gp)
/* 0598 */ sh     $v0, 0x4E($sp)
/* 059C */ sra    $a0, $t4, 16
/* 05A0 */ jalr   $t9
/* 05A4 */ nop
/* 05A8 */ lwc1   $f6, 0x44($sp)
/* 05AC */ neg.s  $f4, $f0
/* 05B0 */ lw     $gp, 0x28($sp)
/* 05B4 */ mul.s  $f8, $f4, $f6
/* 05B8 */ swc1   $f8, 0x288($s0)
/* 05BC */ lh     $a0, 0x4E($sp)
/* 05C0 */ lw     $t9, GOT_mathCosF($gp)
/* 05C4 */ negu   $a0, $a0
/* 05C8 */ sll    $t6, $a0, 16
/* 05CC */ jalr   $t9
/* 05D0 */ sra    $a0, $t6, 16
/* 05D4 */ lwc1   $f16, 0x44($sp)
/* 05D8 */ neg.s  $f10, $f0
/* 05DC */ lw     $gp, 0x28($sp)
/* 05E0 */ mul.s  $f18, $f10, $f16
/* 05E4 */ sh     $zero, 0x324($s0)
/* 05E8 */ sw     $zero, 0x310($s0)
/* 05EC */ sw     $zero, 0x30C($s0)
/* 05F0 */ b      .L610
/* 05F4 */ swc1   $f18, 0x284($s0)
.L5F8:
/* 05F8 */ mtc1   $zero, $f0
/* 05FC */ sw     $zero, 0x310($s0)
/* 0600 */ sw     $zero, 0x30C($s0)
/* 0604 */ sh     $zero, 0x324($s0)
/* 0608 */ swc1   $f0, 0x288($s0)
/* 060C */ swc1   $f0, 0x284($s0)
.L610:
/* 0610 */ lw     $t7, 0x0($s0)
/* 0614 */ lui    $at, 0xFFBF
/* 0618 */ lw     $t0, GOT_D_8008C950($gp)
/* 061C */ ori    $at, $at, 0xFFFF
/* 0620 */ and    $t8, $t7, $at
/* 0624 */ sw     $t8, 0x0($s0)
/* 0628 */ lbu    $t0, 0x0($t0)
/* 062C */ or     $a0, $s1, $zero
/* 0630 */ or     $a1, $s0, $zero
/* 0634 */ mtc1   $t0, $f4
/* 0638 */ bgez   $t0, .L650
/* 063C */ cvt.s.w $f4, $f4
/* 0640 */ lui    $at, 0x4F80
/* 0644 */ mtc1   $at, $f6
/* 0648 */ nop
/* 064C */ add.s  $f4, $f4, $f6
.L650:
/* 0650 */ lw     $t3, GOT_gDLL_objfsa($gp)
/* 0654 */ lw     $t1, GOT_bss($gp)
/* 0658 */ lw     $t2, GOT_bss($gp)
/* 065C */ lw     $t3, 0x0($t3)
/* 0660 */ addiu  $t1, $t1, %lo(bss_0)
/* 0664 */ addiu  $t2, $t2, %lo(bss_24)
/* 0668 */ sw     $t2, 0x14($sp)
/* 066C */ sw     $t1, 0x10($sp)
/* 0670 */ lw     $t4, 0x0($t3)
/* 0674 */ lw     $a3, GOT_D_8008C958($gp)
/* 0678 */ mfc1   $a2, $f4
/* 067C */ lw     $t9, 0x8($t4)  # gDLL_objfsa[1]
/* 0680 */ lw     $a3, 0x0($a3)
/* 0684 */ jalr   $t9
/* 0688 */ nop
/* 068C */ lw     $gp, 0x28($sp)
/* 0690 */ or     $a0, $s1, $zero
/* 0694 */ or     $a1, $s0, $zero
/* 0698 */ lw     $t9, GOT_text($gp)
/* 069C */ or     $a2, $s0, $zero
/* 06A0 */ addiu  $t9, $t9, %lo(DR_HighTop_footSteps)
/* 06A4 */ jalr   $t9
/* 06A8 */ nop
/* 06AC */ lw     $gp, 0x28($sp)
/* 06B0 */ or     $a0, $s1, $zero
/* 06B4 */ lw     $t9, GOT_hitAddExtraObject($gp)
/* 06B8 */ jalr   $t9
/* 06BC */ nop
/* 06C0 */ lw     $gp, 0x28($sp)
/* 06C4 */ or     $a0, $s1, $zero
/* 06C8 */ addiu  $a1, $s0, 0x370
/* 06CC */ lw     $t9, GOT_objBlinkEyes($gp)
/* 06D0 */ jalr   $t9
/* 06D4 */ nop
/* 06D8 */ lw     $gp, 0x28($sp)
/* 06DC */ addiu  $a1, $s0, 0x394
/* 06E0 */ sw     $a1, 0x38($sp)
/* 06E4 */ lw     $t9, GOT_objUpdateJawSound($gp)
/* 06E8 */ or     $a0, $s1, $zero
/* 06EC */ jalr   $t9
/* 06F0 */ nop
/* 06F4 */ lw     $gp, 0x28($sp)
/* 06F8 */ or     $a0, $s1, $zero
/* 06FC */ addiu  $a1, $s0, 0x3B8
/* 0700 */ lw     $t5, GOT_D_8008CA24($gp)
/* 0704 */ lw     $t5, 0x4($t5)
/* 0708 */ lw     $t6, 0x0($t5)
/* 070C */ lw     $t9, 0x4($t6)
/* 0710 */ jalr   $t9
/* 0714 */ nop
/* 0718 */ lbu    $t7, 0xAF($s1)
/* 071C */ lw     $gp, 0x28($sp)
/* 0720 */ andi   $t8, $t7, 0x1
/* 0724 */ beqz   $t8, .L7A8
/* 0728 */ nop
/* 072C */ lw     $t9, GOT_joyMaskButtons($gp)
/* 0730 */ or     $a0, $zero, $zero
/* 0734 */ ori    $a1, $zero, 0x8000
/* 0738 */ jalr   $t9
/* 073C */ nop
/* 0740 */ lb     $a3, 0xA75($s0)
/* 0744 */ addiu  $at, $zero, -0x1
/* 0748 */ lw     $gp, 0x28($sp)
/* 074C */ beq    $a3, $at, .L7A8
/* 0750 */ slti   $at, $a3, 0xA
/* 0754 */ beqz   $at, .L788
/* 0758 */ sll    $t2, $a3, 1
/* 075C */ lw     $t0, GOT_gDLL_animseq($gp)
/* 0760 */ or     $a0, $a3, $zero
/* 0764 */ or     $a1, $s1, $zero
/* 0768 */ lw     $t0, 0x0($t0)
/* 076C */ addiu  $a2, $zero, -0x1
/* 0770 */ lw     $t1, 0x0($t0)
/* 0774 */ lw     $t9, 0x48($t1)  # gDLL_animseq[17]
/* 0778 */ jalr   $t9
/* 077C */ nop
/* 0780 */ b      .L7A8
/* 0784 */ lw     $gp, 0x28($sp)
.L788:
/* 0788 */ lw     $t3, GOT_data($gp)
/* 078C */ lw     $t9, GOT_bitTableSet($gp)
/* 0790 */ addiu  $a1, $zero, 0x1
/* 0794 */ addiu  $t3, $t3, %lo(data_34)
/* 0798 */ addu   $t4, $t2, $t3
/* 079C */ jalr   $t9
/* 07A0 */ lh     $a0, -0x14($t4)
/* 07A4 */ lw     $gp, 0x28($sp)
.L7A8:
/* 07A8 */ lw     $t9, GOT_mathRnd($gp)
/* 07AC */ or     $a0, $zero, $zero
/* 07B0 */ addiu  $a1, $zero, 0x28
/* 07B4 */ jalr   $t9
/* 07B8 */ nop
/* 07BC */ bnez   $v0, .L804
/* 07C0 */ lw     $gp, 0x28($sp)
/* 07C4 */ lw     $t9, GOT_mathRnd($gp)
/* 07C8 */ or     $a0, $zero, $zero
/* 07CC */ addiu  $a1, $zero, 0x4
/* 07D0 */ jalr   $t9
/* 07D4 */ nop
/* 07D8 */ lw     $gp, 0x28($sp)
/* 07DC */ sll    $t5, $v0, 2
/* 07E0 */ or     $a0, $s1, $zero
/* 07E4 */ lw     $t6, GOT_data($gp)
/* 07E8 */ lw     $t9, GOT_objStartJawSoundFrom($gp)
/* 07EC */ lw     $a1, 0x38($sp)
/* 07F0 */ addiu  $t6, $t6, %lo(data_10)
/* 07F4 */ addu   $a2, $t5, $t6
/* 07F8 */ jalr   $t9
/* 07FC */ or     $a3, $zero, $zero
/* 0800 */ lw     $gp, 0x28($sp)
.L804:
/* 0804 */ lw     $t9, GOT_objGetHit($gp)
/* 0808 */ or     $a0, $s1, $zero
/* 080C */ addiu  $a1, $sp, 0x40
/* 0810 */ or     $a2, $zero, $zero
/* 0814 */ jalr   $t9
/* 0818 */ or     $a3, $zero, $zero
/* 081C */ beqz   $v0, .L8A0
/* 0820 */ lw     $gp, 0x28($sp)
/* 0824 */ lh     $v0, 0x26C($s0)
/* 0828 */ addiu  $at, $zero, 0x3
/* 082C */ beq    $v0, $at, .L838
/* 0830 */ nop
/* 0834 */ sw     $v0, 0xA68($s0)
.L838:
/* 0838 */ lw     $t9, GOT_mathRnd($gp)
/* 083C */ or     $a0, $zero, $zero
/* 0840 */ addiu  $a1, $zero, 0x1
/* 0844 */ jalr   $t9
/* 0848 */ nop
/* 084C */ lw     $gp, 0x28($sp)
/* 0850 */ sll    $t7, $v0, 2
/* 0854 */ or     $a0, $s1, $zero
/* 0858 */ lw     $t8, GOT_data($gp)
/* 085C */ lw     $t9, GOT_objStartJawSoundFrom($gp)
/* 0860 */ lw     $a1, 0x38($sp)
/* 0864 */ addiu  $t8, $t8, %lo(data_20)
/* 0868 */ addu   $a2, $t7, $t8
/* 086C */ jalr   $t9
/* 0870 */ addiu  $a3, $zero, 0x1
/* 0874 */ lw     $gp, 0x28($sp)
/* 0878 */ or     $a0, $s1, $zero
/* 087C */ or     $a1, $s0, $zero
/* 0880 */ lw     $t0, GOT_gDLL_objfsa($gp)
/* 0884 */ addiu  $a2, $zero, 0x3
/* 0888 */ lw     $t0, 0x0($t0)
/* 088C */ lw     $t1, 0x0($t0)
/* 0890 */ lw     $t9, 0x14($t1)  # gDLL_objfsa[4]
/* 0894 */ jalr   $t9
/* 0898 */ nop
/* 089C */ lw     $gp, 0x28($sp)
.L8A0:
/* 08A0 */ lw     $ra, 0x2C($sp)
/* 08A4 */ lw     $s0, 0x20($sp)
/* 08A8 */ lw     $s1, 0x24($sp)
/* 08AC */ jr     $ra
/* 08B0 */ addiu  $sp, $sp, 0x68

# export 2
glabel DR_HighTop_update
/* 08B4 */ sw     $a0, 0x0($sp)
/* 08B8 */ jr     $ra
/* 08BC */ nop

# export 3
glabel DR_HighTop_print
/* 08C0 */ lui    $gp, 0x0
/* 08C4 */ ori    $gp, $gp, 0x0
/* 08C8 */ nop
/* 08CC */ addiu  $sp, $sp, -0x70
/* 08D0 */ sw     $s4, 0x34($sp)
/* 08D4 */ or     $s4, $a0, $zero
/* 08D8 */ sw     $ra, 0x4C($sp)
/* 08DC */ sw     $fp, 0x48($sp)
/* 08E0 */ sw     $gp, 0x44($sp)
/* 08E4 */ sw     $s7, 0x40($sp)
/* 08E8 */ sw     $s6, 0x3C($sp)
/* 08EC */ sw     $s5, 0x38($sp)
/* 08F0 */ sw     $s3, 0x30($sp)
/* 08F4 */ sw     $s2, 0x2C($sp)
/* 08F8 */ sw     $s1, 0x28($sp)
/* 08FC */ sw     $s0, 0x24($sp)
/* 0900 */ sw     $a1, 0x74($sp)
/* 0904 */ sw     $a2, 0x78($sp)
/* 0908 */ sw     $a3, 0x7C($sp)
/* 090C */ lb     $t6, 0x87($sp)
/* 0910 */ lw     $s0, 0xB8($s4)
/* 0914 */ or     $a0, $s4, $zero
/* 0918 */ beqz   $t6, .LBA0
/* 091C */ lw     $a1, 0x74($sp)
/* 0920 */ lw     $t9, GOT_objDrawModel($gp)
/* 0924 */ lui    $at, 0x3F80
/* 0928 */ mtc1   $at, $f4
/* 092C */ lw     $t7, 0x80($sp)
/* 0930 */ lw     $a2, 0x78($sp)
/* 0934 */ lw     $a3, 0x7C($sp)
/* 0938 */ sw     $t7, 0x10($sp)
/* 093C */ jalr   $t9
/* 0940 */ swc1   $f4, 0x14($sp)
/* 0944 */ lw     $gp, 0x44($sp)
/* 0948 */ addiu  $t8, $s0, 0x9BC
/* 094C */ sw     $t8, 0x10($sp)
/* 0950 */ lw     $t9, GOT_objGetAttachPoint($gp)
/* 0954 */ or     $a0, $s4, $zero
/* 0958 */ addiu  $a1, $zero, 0x2
/* 095C */ addiu  $a2, $s0, 0x9B4
/* 0960 */ addiu  $a3, $s0, 0x9B8
/* 0964 */ jalr   $t9
/* 0968 */ sw     $zero, 0x14($sp)
/* 096C */ lw     $gp, 0x44($sp)
/* 0970 */ or     $a0, $s4, $zero
/* 0974 */ addiu  $a1, $zero, 0x3
/* 0978 */ lw     $t9, GOT_objGetAttachPoints($gp)
/* 097C */ addiu  $a2, $zero, 0x4
/* 0980 */ addiu  $a3, $s0, 0x978
/* 0984 */ jalr   $t9
/* 0988 */ nop
/* 098C */ lw     $gp, 0x44($sp)
/* 0990 */ addiu  $t9, $s0, 0x9C8
/* 0994 */ sw     $t9, 0x10($sp)
/* 0998 */ lw     $t9, GOT_objGetAttachPoint($gp)
/* 099C */ or     $a0, $s4, $zero
/* 09A0 */ or     $a1, $zero, $zero
/* 09A4 */ addiu  $a2, $s0, 0x9C0
/* 09A8 */ addiu  $a3, $s0, 0x9C4
/* 09AC */ jalr   $t9
/* 09B0 */ sw     $zero, 0x14($sp)
/* 09B4 */ lw     $gp, 0x44($sp)
/* 09B8 */ lbu    $t1, 0xA74($s0)
/* 09BC */ or     $a0, $s4, $zero
/* 09C0 */ lw     $t3, GOT_D_8008CA24($gp)
/* 09C4 */ ori    $t2, $t1, 0x4
/* 09C8 */ sb     $t2, 0xA74($s0)
/* 09CC */ lw     $t3, 0x4($t3)
/* 09D0 */ addiu  $a1, $s0, 0x3B8
/* 09D4 */ or     $a2, $zero, $zero
/* 09D8 */ lw     $t4, 0x0($t3)
/* 09DC */ lw     $t9, 0x10($t4)
/* 09E0 */ jalr   $t9
/* 09E4 */ nop
/* 09E8 */ lw     $t5, 0xA74($s0)
/* 09EC */ lw     $gp, 0x44($sp)
/* 09F0 */ sll    $t7, $t5, 1
/* 09F4 */ bgez   $t7, .LAB0
/* 09F8 */ nop
/* 09FC */ lw     $t9, GOT_objGetGroup($gp)
/* 0A00 */ addiu  $a0, $zero, 0x39
/* 0A04 */ addiu  $a1, $sp, 0x68
/* 0A08 */ jalr   $t9
/* 0A0C */ nop
/* 0A10 */ lw     $t8, 0x68($sp)
/* 0A14 */ lw     $gp, 0x44($sp)
/* 0A18 */ or     $s3, $zero, $zero
/* 0A1C */ blez   $t8, .LAB0
/* 0A20 */ nop
/* 0A24 */ lw     $s2, GOT_data($gp)
/* 0A28 */ or     $s1, $v0, $zero
/* 0A2C */ addiu  $s2, $s2, %lo(data_24)
.LA30:
/* 0A30 */ lw     $s0, 0x0($s1)
/* 0A34 */ lw     $t0, 0x68($s0)
/* 0A38 */ or     $a0, $s0, $zero
/* 0A3C */ lw     $t1, 0x0($t0)
/* 0A40 */ lw     $t9, 0x24($t1)
/* 0A44 */ jalr   $t9
/* 0A48 */ nop
/* 0A4C */ sll    $t2, $v0, 2
/* 0A50 */ lw     $s0, 0x0($s1)
/* 0A54 */ addu   $t3, $s2, $t2
/* 0A58 */ lw     $t4, 0x78($sp)
/* 0A5C */ lw     $t5, 0x7C($sp)
/* 0A60 */ lw     $t6, 0x80($sp)
/* 0A64 */ lw     $a2, 0x0($t3)
/* 0A68 */ sw     $t4, 0x10($sp)
/* 0A6C */ sw     $t5, 0x14($sp)
/* 0A70 */ sw     $t6, 0x18($sp)
/* 0A74 */ lw     $t7, 0x68($s0)
/* 0A78 */ lw     $gp, 0x44($sp)
/* 0A7C */ or     $a1, $s4, $zero
/* 0A80 */ lw     $t8, 0x0($t7)
/* 0A84 */ lw     $a3, 0x74($sp)
/* 0A88 */ or     $a0, $s0, $zero
/* 0A8C */ lw     $t9, 0x20($t8)
/* 0A90 */ jalr   $t9
/* 0A94 */ nop
/* 0A98 */ lw     $t0, 0x68($sp)
/* 0A9C */ addiu  $s3, $s3, 0x1
/* 0AA0 */ addiu  $s1, $s1, 0x4
/* 0AA4 */ slt    $at, $s3, $t0
/* 0AA8 */ bnez   $at, .LA30
/* 0AAC */ lw     $gp, 0x44($sp)
.LAB0:
/* 0AB0 */ lw     $t9, GOT_objGetGroup($gp)
/* 0AB4 */ addiu  $a0, $zero, 0x3A
/* 0AB8 */ addiu  $a1, $sp, 0x68
/* 0ABC */ jalr   $t9
/* 0AC0 */ or     $s3, $zero, $zero
/* 0AC4 */ lw     $t1, 0x68($sp)
/* 0AC8 */ lw     $gp, 0x44($sp)
/* 0ACC */ or     $s1, $v0, $zero
/* 0AD0 */ blezl  $t1, .LBB0
/* 0AD4 */ lw     $ra, 0x4C($sp)
/* 0AD8 */ lw     $t2, GOT_data($gp)
/* 0ADC */ addiu  $fp, $zero, -0x2000
/* 0AE0 */ addiu  $s5, $zero, -0x1
/* 0AE4 */ addiu  $s6, $t2, %lo(data_38)
/* 0AE8 */ or     $s7, $s6, $zero
/* 0AEC */ lw     $s0, 0x0($s1)
.LAF0:
/* 0AF0 */ lw     $t3, 0x68($s0)
/* 0AF4 */ or     $a0, $s0, $zero
/* 0AF8 */ lw     $t4, 0x0($t3)
/* 0AFC */ lw     $t9, 0x24($t4)
/* 0B00 */ jalr   $t9
/* 0B04 */ nop
/* 0B08 */ beq    $v0, $s5, .LB80
/* 0B0C */ lw     $gp, 0x44($sp)
/* 0B10 */ lw     $s0, 0x0($s1)
/* 0B14 */ lw     $t6, 0x78($sp)
/* 0B18 */ lw     $t7, 0x7C($sp)
/* 0B1C */ lw     $t8, 0x80($sp)
/* 0B20 */ sw     $t6, 0x10($sp)
/* 0B24 */ sw     $t7, 0x14($sp)
/* 0B28 */ sw     $t8, 0x18($sp)
/* 0B2C */ lw     $t0, 0x68($s0)
/* 0B30 */ sll    $t5, $v0, 2
/* 0B34 */ addu   $s2, $s6, $t5
/* 0B38 */ lw     $t1, 0x0($t0)
/* 0B3C */ lw     $a2, 0x0($s2)
/* 0B40 */ or     $a1, $s4, $zero
/* 0B44 */ lw     $t9, 0x20($t1)
/* 0B48 */ lw     $a3, 0x74($sp)
/* 0B4C */ or     $a0, $s0, $zero
/* 0B50 */ jalr   $t9
/* 0B54 */ nop
/* 0B58 */ bne    $s2, $s7, .LB80
/* 0B5C */ lw     $gp, 0x44($sp)
/* 0B60 */ lw     $t9, GOT_objFindJoint($gp)
/* 0B64 */ or     $a0, $s4, $zero
/* 0B68 */ addiu  $a1, $zero, 0x1
/* 0B6C */ jalr   $t9
/* 0B70 */ nop
/* 0B74 */ beqz   $v0, .LB80
/* 0B78 */ lw     $gp, 0x44($sp)
/* 0B7C */ sh     $fp, 0x0($v0)
.LB80:
/* 0B80 */ lw     $t2, 0x68($sp)
/* 0B84 */ addiu  $s3, $s3, 0x1
/* 0B88 */ addiu  $s1, $s1, 0x4
/* 0B8C */ slt    $at, $s3, $t2
/* 0B90 */ bnel   $at, $zero, .LAF0
/* 0B94 */ lw     $s0, 0x0($s1)
/* 0B98 */ b      .LBB0
/* 0B9C */ lw     $ra, 0x4C($sp)
.LBA0:
/* 0BA0 */ lbu    $t3, 0xA74($s0)
/* 0BA4 */ andi   $t4, $t3, 0xFFFB
/* 0BA8 */ sb     $t4, 0xA74($s0)
/* 0BAC */ lw     $ra, 0x4C($sp)
.LBB0:
/* 0BB0 */ lw     $s0, 0x24($sp)
/* 0BB4 */ lw     $s1, 0x28($sp)
/* 0BB8 */ lw     $s2, 0x2C($sp)
/* 0BBC */ lw     $s3, 0x30($sp)
/* 0BC0 */ lw     $s4, 0x34($sp)
/* 0BC4 */ lw     $s5, 0x38($sp)
/* 0BC8 */ lw     $s6, 0x3C($sp)
/* 0BCC */ lw     $s7, 0x40($sp)
/* 0BD0 */ lw     $fp, 0x48($sp)
/* 0BD4 */ jr     $ra
/* 0BD8 */ addiu  $sp, $sp, 0x70

# export 4
glabel DR_HighTop_free
/* 0BDC */ lui    $gp, 0x0
/* 0BE0 */ ori    $gp, $gp, 0x0
/* 0BE4 */ nop
/* 0BE8 */ addiu  $sp, $sp, -0x20
/* 0BEC */ sw     $ra, 0x1C($sp)
/* 0BF0 */ sw     $gp, 0x18($sp)
/* 0BF4 */ sw     $a0, 0x20($sp)
/* 0BF8 */ sw     $a1, 0x24($sp)
/* 0BFC */ lw     $t9, GOT_menuUnset($gp)
/* 0C00 */ addiu  $a0, $zero, 0x35
/* 0C04 */ jalr   $t9
/* 0C08 */ nop
/* 0C0C */ lw     $gp, 0x18($sp)
/* 0C10 */ lw     $ra, 0x1C($sp)
/* 0C14 */ addiu  $sp, $sp, 0x20
/* 0C18 */ jr     $ra
/* 0C1C */ nop

# export 5
glabel DR_HighTop_getModelFlags
/* 0C20 */ sw     $a0, 0x0($sp)
/* 0C24 */ addiu  $v0, $zero, 0x43
/* 0C28 */ jr     $ra
/* 0C2C */ nop

# export 6
glabel DR_HighTop_getStateSize
/* 0C30 */ sw     $a0, 0x0($sp)
/* 0C34 */ sw     $a1, 0x4($sp)
/* 0C38 */ addiu  $v0, $zero, 0xA78
/* 0C3C */ jr     $ra
/* 0C40 */ nop

# footstep bits of 0x308: step sounds and dust
glabel DR_HighTop_footSteps
/* 0C44 */ lui    $gp, 0x0
/* 0C48 */ ori    $gp, $gp, 0x0
/* 0C4C */ nop
/* 0C50 */ addiu  $sp, $sp, -0x80
/* 0C54 */ sw     $s4, 0x3C($sp)
/* 0C58 */ or     $s4, $a0, $zero
/* 0C5C */ sw     $ra, 0x54($sp)
/* 0C60 */ sw     $fp, 0x50($sp)
/* 0C64 */ sw     $gp, 0x4C($sp)
/* 0C68 */ sw     $s7, 0x48($sp)
/* 0C6C */ sw     $s6, 0x44($sp)
/* 0C70 */ sw     $s5, 0x40($sp)
/* 0C74 */ sw     $s3, 0x38($sp)
/* 0C78 */ sw     $s2, 0x34($sp)
/* 0C7C */ sw     $s1, 0x30($sp)
/* 0C80 */ sw     $s0, 0x2C($sp)
/* 0C84 */ sdc1   $f20, 0x20($sp)
/* 0C88 */ sw     $a1, 0x84($sp)
/* 0C8C */ lw     $v0, 0x308($a2)
/* 0C90 */ or     $s0, $zero, $zero
/* 0C94 */ andi   $t6, $v0, 0x2
/* 0C98 */ beqz   $t6, .LCA4
/* 0C9C */ andi   $t7, $v0, 0x4
/* 0CA0 */ addiu  $s0, $zero, 0x1
.LCA4:
/* 0CA4 */ beqz   $t7, .LCB8
/* 0CA8 */ andi   $t0, $v0, 0x8
/* 0CAC */ ori    $t8, $s0, 0x2
/* 0CB0 */ andi   $t9, $t8, 0xFF
/* 0CB4 */ or     $s0, $t9, $zero
.LCB8:
/* 0CB8 */ beqz   $t0, .LCC8
/* 0CBC */ andi   $t3, $v0, 0x10
/* 0CC0 */ ori    $t1, $s0, 0x4
/* 0CC4 */ andi   $s0, $t1, 0xFF
.LCC8:
/* 0CC8 */ beqz   $t3, .LCD8
/* 0CCC */ andi   $t6, $v0, 0x81
/* 0CD0 */ ori    $t4, $s0, 0x8
/* 0CD4 */ andi   $s0, $t4, 0xFF
.LCD8:
/* 0CD8 */ beqz   $t6, .LD40
/* 0CDC */ andi   $t7, $v0, 0x1
/* 0CE0 */ beqz   $t7, .LCEC
/* 0CE4 */ andi   $t8, $v0, 0x80
/* 0CE8 */ sw     $zero, 0x60($sp)
.LCEC:
/* 0CEC */ beqz   $t8, .LCF8
/* 0CF0 */ lw     $v1, 0x60($sp)
/* 0CF4 */ addiu  $v1, $zero, 0x1
.LCF8:
/* 0CF8 */ lw     $t0, GOT_data($gp)
/* 0CFC */ lw     $t2, GOT_gDLL_amsfx($gp)
/* 0D00 */ sll    $t9, $v1, 1
/* 0D04 */ addiu  $t0, $t0, %lo(data_8)
/* 0D08 */ addu   $t1, $t9, $t0
/* 0D0C */ lhu    $a1, 0x0($t1)
/* 0D10 */ lw     $t2, 0x0($t2)
/* 0D14 */ sw     $zero, 0x18($sp)
/* 0D18 */ sw     $zero, 0x14($sp)
/* 0D1C */ sw     $zero, 0x10($sp)
/* 0D20 */ lw     $t3, 0x0($t2)
/* 0D24 */ or     $a0, $s4, $zero
/* 0D28 */ addiu  $a2, $zero, 0x7F
/* 0D2C */ lw     $t9, 0xC($t3)  # gDLL_amsfx[2]
/* 0D30 */ or     $a3, $zero, $zero
/* 0D34 */ jalr   $t9
/* 0D38 */ nop
/* 0D3C */ lw     $gp, 0x4C($sp)
.LD40:
/* 0D40 */ beqz   $s0, .LE70
/* 0D44 */ or     $s5, $zero, $zero
/* 0D48 */ lw     $at, GOT_ro($gp)
/* 0D4C */ lw     $s7, GOT_data($gp)
/* 0D50 */ lui    $s2, 0x1
/* 0D54 */ ori    $s2, $s2, 0x1
/* 0D58 */ addiu  $fp, $zero, 0xC
/* 0D5C */ lw     $s3, GOT_gDLL_partfx($gp)
/* 0D60 */ addiu  $s1, $sp, 0x64
/* 0D64 */ lwc1   $f20, %lo(ro_8)($at)
/* 0D68 */ addiu  $s7, $s7, %lo(data_C)
.LD6C:
/* 0D6C */ andi   $t4, $s0, 0x1
/* 0D70 */ beqz   $t4, .LE54
/* 0D74 */ or     $s6, $s0, $zero
/* 0D78 */ lw     $t5, GOT_gDLL_amsfx($gp)
/* 0D7C */ sw     $zero, 0x10($sp)
/* 0D80 */ sw     $zero, 0x14($sp)
/* 0D84 */ lw     $t5, 0x0($t5)
/* 0D88 */ sw     $zero, 0x18($sp)
/* 0D8C */ or     $a0, $s4, $zero
/* 0D90 */ lw     $t6, 0x0($t5)
/* 0D94 */ lhu    $a1, 0x0($s7)
/* 0D98 */ addiu  $a2, $zero, 0x7F
/* 0D9C */ lw     $t9, 0xC($t6)  # gDLL_amsfx[2]
/* 0DA0 */ or     $a3, $zero, $zero
/* 0DA4 */ jalr   $t9
/* 0DA8 */ nop
/* 0DAC */ multu  $s5, $fp
/* 0DB0 */ lw     $t7, 0x84($sp)
/* 0DB4 */ lw     $gp, 0x4C($sp)
/* 0DB8 */ addiu  $a0, $zero, 0x2
/* 0DBC */ addiu  $a1, $zero, 0x6
/* 0DC0 */ lw     $t9, GOT_mathRnd($gp)
/* 0DC4 */ mflo   $t8
/* 0DC8 */ addu   $v1, $t7, $t8
/* 0DCC */ lwc1   $f4, 0x978($v1)
/* 0DD0 */ swc1   $f4, 0x70($sp)
/* 0DD4 */ lwc1   $f6, 0x97C($v1)
/* 0DD8 */ swc1   $f6, 0x74($sp)
/* 0DDC */ lwc1   $f8, 0x980($v1)
/* 0DE0 */ swc1   $f20, 0x6C($sp)
/* 0DE4 */ jalr   $t9
/* 0DE8 */ swc1   $f8, 0x78($sp)
/* 0DEC */ andi   $t0, $v0, 0xFF
/* 0DF0 */ lw     $gp, 0x4C($sp)
/* 0DF4 */ beqz   $t0, .LE54
/* 0DF8 */ andi   $s0, $v0, 0xFF
.LDFC:
/* 0DFC */ lw     $t9, GOT_mathRnd($gp)
/* 0E00 */ or     $a0, $zero, $zero
/* 0E04 */ addiu  $a1, $zero, 0x1
/* 0E08 */ jalr   $t9
/* 0E0C */ nop
/* 0E10 */ lw     $t2, 0x0($s3)
/* 0E14 */ addiu  $t1, $zero, -0x1
/* 0E18 */ sw     $t1, 0x10($sp)
/* 0E1C */ sw     $zero, 0x14($sp)
/* 0E20 */ lw     $t3, 0x0($t2)
/* 0E24 */ lw     $gp, 0x4C($sp)
/* 0E28 */ or     $a0, $s4, $zero
/* 0E2C */ lw     $t9, 0x8($t3)  # gDLL_partfx[1]
/* 0E30 */ addiu  $a1, $v0, 0x67D
/* 0E34 */ or     $a2, $s1, $zero
/* 0E38 */ jalr   $t9
/* 0E3C */ or     $a3, $s2, $zero
/* 0E40 */ addiu  $s0, $s0, -0x1
/* 0E44 */ andi   $t4, $s0, 0xFF
/* 0E48 */ lw     $gp, 0x4C($sp)
/* 0E4C */ bnez   $t4, .LDFC
/* 0E50 */ or     $s0, $t4, $zero
.LE54:
/* 0E54 */ srl    $s0, $s6, 1
/* 0E58 */ addiu  $s5, $s5, 0x1
/* 0E5C */ andi   $t5, $s0, 0xFF
/* 0E60 */ andi   $t6, $s5, 0xFF
/* 0E64 */ or     $s0, $t5, $zero
/* 0E68 */ bnez   $t5, .LD6C
/* 0E6C */ or     $s5, $t6, $zero
.LE70:
/* 0E70 */ lw     $ra, 0x54($sp)
/* 0E74 */ ldc1   $f20, 0x20($sp)
/* 0E78 */ lw     $s0, 0x2C($sp)
/* 0E7C */ lw     $s1, 0x30($sp)
/* 0E80 */ lw     $s2, 0x34($sp)
/* 0E84 */ lw     $s3, 0x38($sp)
/* 0E88 */ lw     $s4, 0x3C($sp)
/* 0E8C */ lw     $s5, 0x40($sp)
/* 0E90 */ lw     $s6, 0x44($sp)
/* 0E94 */ lw     $s7, 0x48($sp)
/* 0E98 */ lw     $fp, 0x50($sp)
/* 0E9C */ jr     $ra
/* 0EA0 */ addiu  $sp, $sp, 0x80

# sequence callback: copies the neck joint's angles to five more joints
glabel DR_HighTop_seqCallback
/* 0EA4 */ lui    $gp, 0x0
/* 0EA8 */ ori    $gp, $gp, 0x0
/* 0EAC */ nop
/* 0EB0 */ addiu  $sp, $sp, -0x38
/* 0EB4 */ sw     $s4, 0x24($sp)
/* 0EB8 */ or     $s4, $a0, $zero
/* 0EBC */ sw     $ra, 0x2C($sp)
/* 0EC0 */ sw     $gp, 0x28($sp)
/* 0EC4 */ sw     $s3, 0x20($sp)
/* 0EC8 */ sw     $s2, 0x1C($sp)
/* 0ECC */ sw     $s1, 0x18($sp)
/* 0ED0 */ sw     $s0, 0x14($sp)
/* 0ED4 */ sw     $a1, 0x3C($sp)
/* 0ED8 */ sw     $a2, 0x40($sp)
/* 0EDC */ sw     $a3, 0x44($sp)
/* 0EE0 */ lw     $t9, GOT_objGetSpineJoints($gp)
/* 0EE4 */ jalr   $t9
/* 0EE8 */ nop
/* 0EEC */ lw     $gp, 0x28($sp)
/* 0EF0 */ lw     $t6, 0xB8($s4)
/* 0EF4 */ or     $s3, $v0, $zero
/* 0EF8 */ lw     $t9, GOT_objFindJoint($gp)
/* 0EFC */ or     $a0, $s4, $zero
/* 0F00 */ or     $a1, $zero, $zero
/* 0F04 */ jalr   $t9
/* 0F08 */ sw     $t6, 0x34($sp)
/* 0F0C */ lw     $gp, 0x28($sp)
/* 0F10 */ beqz   $v0, .LF60
/* 0F14 */ or     $s0, $v0, $zero
/* 0F18 */ addiu  $s2, $s3, 0x4
/* 0F1C */ addiu  $s3, $zero, 0x1C
/* 0F20 */ addiu  $s1, $zero, 0x4
.LF24:
/* 0F24 */ lw     $t9, GOT_objFindJoint($gp)
/* 0F28 */ or     $a0, $s4, $zero
/* 0F2C */ lw     $a1, 0x0($s2)
/* 0F30 */ jalr   $t9
/* 0F34 */ nop
/* 0F38 */ lh     $t7, 0x2($s0)
/* 0F3C */ lw     $gp, 0x28($sp)
/* 0F40 */ addiu  $s1, $s1, 0x4
/* 0F44 */ sh     $t7, 0x2($v0)
/* 0F48 */ lh     $t8, 0x0($s0)
/* 0F4C */ addiu  $s2, $s2, 0x4
/* 0F50 */ sh     $t8, 0x0($v0)
/* 0F54 */ lh     $t9, 0x4($s0)
/* 0F58 */ bne    $s1, $s3, .LF24
/* 0F5C */ sh     $t9, 0x4($v0)
.LF60:
/* 0F60 */ lw     $v1, 0x34($sp)
/* 0F64 */ or     $v0, $zero, $zero
/* 0F68 */ lbu    $t0, 0xA74($v1)
/* 0F6C */ andi   $t1, $t0, 0xFFF7
/* 0F70 */ sb     $t1, 0xA74($v1)
/* 0F74 */ lw     $ra, 0x2C($sp)
/* 0F78 */ lw     $s0, 0x14($sp)
/* 0F7C */ lw     $s1, 0x18($sp)
/* 0F80 */ lw     $s2, 0x1C($sp)
/* 0F84 */ lw     $s3, 0x20($sp)
/* 0F88 */ lw     $s4, 0x24($sp)
/* 0F8C */ jr     $ra
/* 0F90 */ addiu  $sp, $sp, 0x38

# same code as Sabre_stopMoving: sets all speeds to 0
glabel DR_HighTop_stopMoving
/* 0F94 */ lui    $gp, 0x0
/* 0F98 */ ori    $gp, $gp, 0x0
/* 0F9C */ nop
/* 0FA0 */ mtc1   $zero, $f0
/* 0FA4 */ nop
/* 0FA8 */ swc1   $f0, 0x28C($a1)
/* 0FAC */ swc1   $f0, 0x27C($a1)
/* 0FB0 */ swc1   $f0, 0x278($a1)
/* 0FB4 */ swc1   $f0, 0x24($a0)
/* 0FB8 */ swc1   $f0, 0x28($a0)
/* 0FBC */ swc1   $f0, 0x2C($a0)
/* 0FC0 */ jr     $ra
/* 0FC4 */ nop

# state 0: goes to state 4
glabel DR_HighTop_stateStart
/* 0FC8 */ sw     $a0, 0x0($sp)
/* 0FCC */ sw     $a1, 0x4($sp)
/* 0FD0 */ sw     $a2, 0x8($sp)
/* 0FD4 */ addiu  $v0, $zero, 0x5
/* 0FD8 */ jr     $ra
/* 0FDC */ nop

# state 1: stands, walks (2) when there is input
glabel DR_HighTop_stateStand
/* 0FE0 */ lui    $gp, 0x0
/* 0FE4 */ ori    $gp, $gp, 0x0
/* 0FE8 */ nop
/* 0FEC */ addiu  $sp, $sp, -0x20
/* 0FF0 */ sw     $s0, 0x14($sp)
/* 0FF4 */ or     $s0, $a1, $zero
/* 0FF8 */ sw     $ra, 0x1C($sp)
/* 0FFC */ sw     $gp, 0x18($sp)
/* 1000 */ sw     $a2, 0x28($sp)
/* 1004 */ lw     $t9, GOT_text($gp)
/* 1008 */ or     $a1, $s0, $zero
/* 100C */ sw     $a0, 0x20($sp)
/* 1010 */ addiu  $t9, $t9, %lo(DR_HighTop_stopMoving)
/* 1014 */ jalr   $t9
/* 1018 */ nop
/* 101C */ lw     $t6, 0x0($s0)
/* 1020 */ lb     $t8, 0x272($s0)
/* 1024 */ lui    $at, 0x20
/* 1028 */ lw     $gp, 0x18($sp)
/* 102C */ lw     $a0, 0x20($sp)
/* 1030 */ or     $t7, $t6, $at
/* 1034 */ beqz   $t8, .L1084
/* 1038 */ sw     $t7, 0x0($s0)
/* 103C */ lw     $at, GOT_ro($gp)
/* 1040 */ sh     $zero, 0x32C($s0)
/* 1044 */ lw     $a1, GOT_data($gp)
/* 1048 */ lwc1   $f4, %lo(ro_C)($at)
/* 104C */ lui    $at, 0x4190
/* 1050 */ mtc1   $at, $f6
/* 1054 */ swc1   $f4, 0x298($s0)
/* 1058 */ swc1   $f6, 0x2B0($s0)
/* 105C */ lh     $t9, 0xA0($a0)
/* 1060 */ lh     $a1, %lo(data_D4)($a1)
/* 1064 */ beq    $t9, $a1, .L1084
/* 1068 */ nop
/* 106C */ lw     $t9, GOT_objSetAnim($gp)
/* 1070 */ addiu  $a2, $zero, 0x0
/* 1074 */ or     $a3, $zero, $zero
/* 1078 */ jalr   $t9
/* 107C */ nop
/* 1080 */ lw     $gp, 0x18($sp)
.L1084:
/* 1084 */ lw     $at, GOT_ro($gp)
/* 1088 */ lwc1   $f8, 0x290($s0)
/* 108C */ mtc1   $zero, $f0
/* 1090 */ lwc1   $f10, %lo(ro_10)($at)
/* 1094 */ or     $v0, $zero, $zero
/* 1098 */ c.lt.s $f8, $f10
/* 109C */ nop
/* 10A0 */ bc1fl  .L10B8
/* 10A4 */ lwc1   $f16, 0x294($s0)
/* 10A8 */ sh     $zero, 0x328($s0)
/* 10AC */ sh     $zero, 0x32A($s0)
/* 10B0 */ swc1   $f0, 0x290($s0)
/* 10B4 */ lwc1   $f16, 0x294($s0)
.L10B8:
/* 10B8 */ lw     $ra, 0x1C($sp)
/* 10BC */ c.lt.s $f0, $f16
/* 10C0 */ nop
/* 10C4 */ bc1f   .L10E8
/* 10C8 */ nop
/* 10CC */ lwc1   $f18, 0x290($s0)
/* 10D0 */ c.lt.s $f0, $f18
/* 10D4 */ nop
/* 10D8 */ bc1f   .L10E8
/* 10DC */ nop
/* 10E0 */ b      .L10E8
/* 10E4 */ addiu  $v0, $zero, 0x3
.L10E8:
/* 10E8 */ lw     $s0, 0x14($sp)
/* 10EC */ jr     $ra
/* 10F0 */ addiu  $sp, $sp, 0x20

# state 2: walks, animation chosen by speed
glabel DR_HighTop_stateWalk
/* 10F4 */ lui    $gp, 0x0
/* 10F8 */ ori    $gp, $gp, 0x0
/* 10FC */ nop
/* 1100 */ addiu  $sp, $sp, -0x48
/* 1104 */ sw     $s0, 0x14($sp)
/* 1108 */ mtc1   $a2, $f12
/* 110C */ or     $s0, $a1, $zero
/* 1110 */ sw     $ra, 0x1C($sp)
/* 1114 */ sw     $gp, 0x18($sp)
/* 1118 */ lw     $t6, 0x0($s0)
/* 111C */ lui    $at, 0x20
/* 1120 */ lw     $a2, 0xB8($a0)
/* 1124 */ or     $t7, $t6, $at
/* 1128 */ lw     $at, GOT_ro($gp)
/* 112C */ sw     $t7, 0x0($s0)
/* 1130 */ lwc1   $f4, 0x290($s0)
/* 1134 */ lwc1   $f6, %lo(ro_14)($at)
/* 1138 */ addiu  $a3, $zero, 0x1
/* 113C */ c.lt.s $f4, $f6
/* 1140 */ nop
/* 1144 */ bc1fl  .L1160
/* 1148 */ lh     $v0, 0x32A($s0)
/* 114C */ mtc1   $zero, $f14
/* 1150 */ sh     $zero, 0x328($s0)
/* 1154 */ sh     $zero, 0x32A($s0)
/* 1158 */ swc1   $f14, 0x290($s0)
/* 115C */ lh     $v0, 0x32A($s0)
.L1160:
/* 1160 */ bltzl  $v0, .L1174
/* 1164 */ negu   $v1, $v0
/* 1168 */ b      .L1174
/* 116C */ or     $v1, $v0, $zero
/* 1170 */ negu   $v1, $v0
.L1174:
/* 1174 */ lh     $t8, 0xA5E($a2)
/* 1178 */ slt    $at, $t8, $v1
/* 117C */ beql   $at, $zero, .L11CC
/* 1180 */ mtc1   $v0, $f10
/* 1184 */ mtc1   $v0, $f8
/* 1188 */ lw     $at, GOT_ro($gp)
/* 118C */ lh     $t3, 0x0($a0)
/* 1190 */ cvt.s.w $f10, $f8
/* 1194 */ lwc1   $f4, %lo(ro_18)($at)
/* 1198 */ mul.s  $f18, $f10, $f12
/* 119C */ nop
/* 11A0 */ mul.s  $f6, $f18, $f4
/* 11A4 */ trunc.w.s $f8, $f6
/* 11A8 */ mfc1   $v1, $f8
/* 11AC */ nop
/* 11B0 */ sll    $t1, $v1, 16
/* 11B4 */ sra    $t2, $t1, 16
/* 11B8 */ sra    $t4, $t2, 5
/* 11BC */ addu   $t5, $t3, $t4
/* 11C0 */ b      .L1210
/* 11C4 */ sh     $t5, 0x0($a0)
/* 11C8 */ mtc1   $v0, $f10
.L11CC:
/* 11CC */ lui    $at, 0x4210
/* 11D0 */ mtc1   $at, $f6
/* 11D4 */ cvt.s.w $f18, $f10
/* 11D8 */ lh     $t6, 0x0($a0)
/* 11DC */ lui    $at, 0x4336
/* 11E0 */ mtc1   $at, $f10
/* 11E4 */ mul.s  $f4, $f18, $f12
/* 11E8 */ div.s  $f8, $f4, $f6
/* 11EC */ mtc1   $t6, $f4
/* 11F0 */ nop
/* 11F4 */ cvt.s.w $f6, $f4
/* 11F8 */ mul.s  $f18, $f8, $f10
/* 11FC */ add.s  $f8, $f6, $f18
/* 1200 */ trunc.w.s $f10, $f8
/* 1204 */ mfc1   $t8, $f10
/* 1208 */ nop
/* 120C */ sh     $t8, 0x0($a0)
.L1210:
/* 1210 */ lh     $t9, 0x32A($s0)
/* 1214 */ lw     $at, GOT_ro($gp)
/* 1218 */ swc1   $f12, 0x50($sp)
/* 121C */ mtc1   $t9, $f4
/* 1220 */ lwc1   $f8, %lo(ro_1C)($at)
/* 1224 */ lw     $t9, GOT_text($gp)
/* 1228 */ cvt.s.w $f6, $f4
/* 122C */ sw     $a3, 0x24($sp)
/* 1230 */ addiu  $t9, $t9, %lo(DR_HighTop_turnHead)
/* 1234 */ sw     $a0, 0x48($sp)
/* 1238 */ or     $a2, $zero, $zero
/* 123C */ mul.s  $f18, $f6, $f12
/* 1240 */ nop
/* 1244 */ mul.s  $f10, $f18, $f8
/* 1248 */ trunc.w.s $f4, $f10
/* 124C */ mfc1   $a1, $f4
/* 1250 */ nop
/* 1254 */ sll    $t2, $a1, 16
/* 1258 */ jalr   $t9
/* 125C */ sra    $a1, $t2, 16
/* 1260 */ mtc1   $zero, $f14
/* 1264 */ lwc1   $f0, 0x290($s0)
/* 1268 */ lui    $at, 0x3F80
/* 126C */ mtc1   $at, $f2
/* 1270 */ c.lt.s $f0, $f14
/* 1274 */ lui    $at, 0x4100
/* 1278 */ mtc1   $at, $f6
/* 127C */ lw     $gp, 0x18($sp)
/* 1280 */ bc1f   .L128C
/* 1284 */ lw     $a3, 0x24($sp)
/* 1288 */ mov.s  $f0, $f14
.L128C:
/* 128C */ c.lt.s $f2, $f0
/* 1290 */ nop
/* 1294 */ bc1f   .L12A0
/* 1298 */ nop
/* 129C */ mov.s  $f0, $f2
.L12A0:
/* 12A0 */ mul.s  $f12, $f0, $f6
/* 12A4 */ mtc1   $zero, $f16
/* 12A8 */ nop
/* 12AC */ c.lt.s $f12, $f16
/* 12B0 */ nop
/* 12B4 */ bc1fl  .L12C4
/* 12B8 */ lwc1   $f0, 0x28C($s0)
/* 12BC */ mov.s  $f12, $f16
/* 12C0 */ lwc1   $f0, 0x28C($s0)
.L12C4:
/* 12C4 */ lwc1   $f8, 0x2B0($s0)
/* 12C8 */ lwc1   $f4, 0x50($sp)
/* 12CC */ sub.s  $f18, $f12, $f0
/* 12D0 */ div.s  $f10, $f18, $f8
/* 12D4 */ mul.s  $f6, $f10, $f4
/* 12D8 */ add.s  $f18, $f0, $f6
/* 12DC */ swc1   $f18, 0x28C($s0)
/* 12E0 */ lw     $t4, 0x48($sp)
/* 12E4 */ lh     $a0, 0x2($t4)
/* 12E8 */ blez   $a0, .L1328
/* 12EC */ nop
/* 12F0 */ lw     $t9, GOT_mathSinF($gp)
/* 12F4 */ sw     $a3, 0x24($sp)
/* 12F8 */ swc1   $f12, 0x38($sp)
/* 12FC */ jalr   $t9
/* 1300 */ nop
/* 1304 */ lw     $gp, 0x18($sp)
/* 1308 */ lwc1   $f12, 0x38($sp)
/* 130C */ mtc1   $zero, $f14
/* 1310 */ lw     $at, GOT_ro($gp)
/* 1314 */ lw     $a3, 0x24($sp)
/* 1318 */ lwc1   $f8, %lo(ro_20)($at)
/* 131C */ mul.s  $f10, $f0, $f8
/* 1320 */ b      .L135C
/* 1324 */ sub.s  $f12, $f12, $f10
.L1328:
/* 1328 */ lw     $t9, GOT_mathSinF($gp)
/* 132C */ sw     $a3, 0x24($sp)
/* 1330 */ swc1   $f12, 0x38($sp)
/* 1334 */ jalr   $t9
/* 1338 */ nop
/* 133C */ lw     $gp, 0x18($sp)
/* 1340 */ lwc1   $f12, 0x38($sp)
/* 1344 */ mtc1   $zero, $f14
/* 1348 */ lw     $at, GOT_ro($gp)
/* 134C */ lw     $a3, 0x24($sp)
/* 1350 */ lwc1   $f4, %lo(ro_24)($at)
/* 1354 */ mul.s  $f6, $f0, $f4
/* 1358 */ sub.s  $f12, $f12, $f6
.L135C:
/* 135C */ lwc1   $f0, 0x278($s0)
/* 1360 */ lwc1   $f8, 0x2B0($s0)
/* 1364 */ lwc1   $f4, 0x50($sp)
/* 1368 */ sub.s  $f18, $f12, $f0
/* 136C */ lw     $t0, GOT_data($gp)
/* 1370 */ sll    $t7, $zero, 1
/* 1374 */ or     $a2, $zero, $zero
/* 1378 */ div.s  $f10, $f18, $f8
/* 137C */ addiu  $t0, $t0, %lo(data_D4)
/* 1380 */ or     $v1, $zero, $zero
/* 1384 */ addu   $v0, $t0, $t7
/* 1388 */ addiu  $a1, $zero, 0x2
/* 138C */ mul.s  $f6, $f10, $f4
/* 1390 */ add.s  $f18, $f0, $f6
/* 1394 */ swc1   $f18, 0x278($s0)
/* 1398 */ lw     $t5, 0x48($sp)
/* 139C */ lh     $t6, 0x0($t0)
/* 13A0 */ lh     $a0, 0xA0($t5)
/* 13A4 */ lwc1   $f2, 0x98($t5)
/* 13A8 */ beql   $a0, $t6, .L13D0
/* 13AC */ sltiu  $at, $v1, 0x2
/* 13B0 */ lh     $t8, 0x2($v0)
.L13B4:
/* 13B4 */ addiu  $v1, $v1, 0x1
/* 13B8 */ addiu  $v0, $v0, 0x2
/* 13BC */ beql   $a0, $t8, .L13D0
/* 13C0 */ sltiu  $at, $v1, 0x2
/* 13C4 */ bnel   $v1, $a1, .L13B4
/* 13C8 */ lh     $t8, 0x2($v0)
/* 13CC */ sltiu  $at, $v1, 0x2
.L13D0:
/* 13D0 */ bnez   $at, .L13DC
/* 13D4 */ nop
/* 13D8 */ or     $v1, $zero, $zero
.L13DC:
/* 13DC */ lw     $t1, GOT_data($gp)
/* 13E0 */ or     $a0, $v1, $zero
/* 13E4 */ sll    $t9, $a0, 3
/* 13E8 */ addiu  $t1, $t1, %lo(data_DC)
/* 13EC */ addu   $v0, $t9, $t1
/* 13F0 */ addiu  $a0, $zero, 0x1
/* 13F4 */ lwc1   $f0, 0x28C($s0)
/* 13F8 */ lwc1   $f8, 0x0($v0)
.L13FC:
/* 13FC */ c.lt.s $f0, $f8
/* 1400 */ nop
/* 1404 */ bc1fl  .L142C
/* 1408 */ lwc1   $f10, 0x4($v0)
/* 140C */ bne    $v1, $a0, .L141C
/* 1410 */ addiu  $v0, $v0, -0x8
/* 1414 */ b      .L14BC
/* 1418 */ addiu  $v0, $zero, 0x2
.L141C:
/* 141C */ addiu  $v1, $v1, -0x1
/* 1420 */ b      .L1458
/* 1424 */ or     $a2, $a0, $zero
/* 1428 */ lwc1   $f10, 0x4($v0)
.L142C:
/* 142C */ c.le.s $f10, $f0
/* 1430 */ nop
/* 1434 */ bc1fl  .L1458
/* 1438 */ or     $a3, $zero, $zero
/* 143C */ bnez   $v1, .L1448
/* 1440 */ addiu  $a2, $zero, 0x1
/* 1444 */ mov.s  $f2, $f14
.L1448:
/* 1448 */ addiu  $v1, $v1, 0x1
/* 144C */ b      .L1458
/* 1450 */ addiu  $v0, $v0, 0x8
/* 1454 */ or     $a3, $zero, $zero
.L1458:
/* 1458 */ bnel   $a3, $zero, .L13FC
/* 145C */ lwc1   $f8, 0x0($v0)
/* 1460 */ beqz   $a2, .L14A0
/* 1464 */ lw     $a0, 0x48($sp)
/* 1468 */ lw     $t9, GOT_objSetAnim($gp)
/* 146C */ sll    $t2, $v1, 1
/* 1470 */ addu   $t3, $t0, $t2
/* 1474 */ mfc1   $a2, $f2
/* 1478 */ lh     $a1, 0x0($t3)
/* 147C */ jalr   $t9
/* 1480 */ or     $a3, $zero, $zero
/* 1484 */ lw     $gp, 0x18($sp)
/* 1488 */ lw     $a0, 0x48($sp)
/* 148C */ addiu  $a1, $zero, 0xA
/* 1490 */ lw     $t9, GOT_objSetBlendTime($gp)
/* 1494 */ jalr   $t9
/* 1498 */ nop
/* 149C */ lw     $gp, 0x18($sp)
.L14A0:
/* 14A0 */ lw     $t9, GOT_objCalcAnimSpeed($gp)
/* 14A4 */ lw     $a0, 0x48($sp)
/* 14A8 */ lw     $a1, 0x278($s0)
/* 14AC */ jalr   $t9
/* 14B0 */ addiu  $a2, $s0, 0x298
/* 14B4 */ lw     $gp, 0x18($sp)
/* 14B8 */ or     $v0, $zero, $zero
.L14BC:
/* 14BC */ lw     $ra, 0x1C($sp)
/* 14C0 */ lw     $s0, 0x14($sp)
/* 14C4 */ addiu  $sp, $sp, 0x48
/* 14C8 */ jr     $ra
/* 14CC */ nop

# state 3: hurt, sequence 3 at 3 energy left, sequence 6 at 0, then back to the old state
glabel DR_HighTop_stateHurt
/* 14D0 */ lui    $gp, 0x0
/* 14D4 */ ori    $gp, $gp, 0x0
/* 14D8 */ nop
/* 14DC */ addiu  $sp, $sp, -0x28
/* 14E0 */ sw     $s2, 0x1C($sp)
/* 14E4 */ sw     $s0, 0x14($sp)
/* 14E8 */ or     $s0, $a0, $zero
/* 14EC */ or     $s2, $a1, $zero
/* 14F0 */ sw     $ra, 0x24($sp)
/* 14F4 */ sw     $gp, 0x20($sp)
/* 14F8 */ sw     $s1, 0x18($sp)
/* 14FC */ sw     $a2, 0x30($sp)
/* 1500 */ lw     $t9, GOT_text($gp)
/* 1504 */ lw     $s1, 0xB8($s0)
/* 1508 */ or     $a0, $s0, $zero
/* 150C */ addiu  $t9, $t9, %lo(DR_HighTop_stopMoving)
/* 1510 */ jalr   $t9
/* 1514 */ or     $a1, $s2, $zero
/* 1518 */ lb     $t6, 0x272($s2)
/* 151C */ lw     $gp, 0x20($sp)
/* 1520 */ beqz   $t6, .L1590
/* 1524 */ nop
/* 1528 */ lw     $t9, GOT_objSetBlendTime($gp)
/* 152C */ or     $a0, $s0, $zero
/* 1530 */ addiu  $a1, $zero, 0x1E
/* 1534 */ jalr   $t9
/* 1538 */ nop
/* 153C */ lw     $gp, 0x20($sp)
/* 1540 */ or     $a0, $s0, $zero
/* 1544 */ addiu  $a1, $zero, 0x4
/* 1548 */ lw     $t9, GOT_objSetAnim($gp)
/* 154C */ addiu  $a2, $zero, 0x0
/* 1550 */ or     $a3, $zero, $zero
/* 1554 */ jalr   $t9
/* 1558 */ nop
/* 155C */ lw     $gp, 0x20($sp)
/* 1560 */ lw     $at, GOT_ro($gp)
/* 1564 */ lwc1   $f4, %lo(ro_28)($at)
/* 1568 */ addiu  $at, $zero, 0x2
/* 156C */ swc1   $f4, 0x298($s2)
/* 1570 */ lw     $v0, 0xA68($s1)
/* 1574 */ beq    $v0, $at, .L1584
/* 1578 */ addiu  $at, $zero, 0x8
/* 157C */ bne    $v0, $at, .L1590
/* 1580 */ nop
.L1584:
/* 1584 */ lh     $t7, 0xA60($s1)
/* 1588 */ addiu  $t8, $t7, -0x1
/* 158C */ sh     $t8, 0xA60($s1)
.L1590:
/* 1590 */ lw     $at, GOT_ro($gp)
/* 1594 */ lwc1   $f8, 0x98($s0)
/* 1598 */ or     $v0, $zero, $zero
/* 159C */ lwc1   $f6, %lo(ro_2C)($at)
/* 15A0 */ c.lt.s $f6, $f8
/* 15A4 */ nop
/* 15A8 */ bc1f   .L168C
/* 15AC */ nop
/* 15B0 */ lh     $v0, 0xA60($s1)
/* 15B4 */ addiu  $at, $zero, 0x3
/* 15B8 */ bne    $v0, $at, .L15F4
/* 15BC */ nop
/* 15C0 */ lw     $t9, GOT_gDLL_animseq($gp)
/* 15C4 */ addiu  $a0, $zero, 0x3
/* 15C8 */ or     $a1, $s0, $zero
/* 15CC */ lw     $t9, 0x0($t9)
/* 15D0 */ addiu  $a2, $zero, -0x1
/* 15D4 */ lw     $t0, 0x0($t9)
/* 15D8 */ lw     $t9, 0x48($t0)  # gDLL_animseq[17]
/* 15DC */ jalr   $t9
/* 15E0 */ nop
/* 15E4 */ lw     $v0, 0xA68($s1)
/* 15E8 */ lw     $gp, 0x20($sp)
/* 15EC */ b      .L168C
/* 15F0 */ addiu  $v0, $v0, 0x1
.L15F4:
/* 15F4 */ bgtzl  $v0, .L1684
/* 15F8 */ lw     $v0, 0xA68($s1)
/* 15FC */ lw     $t9, GOT_bitTableSet($gp)
/* 1600 */ addiu  $a0, $zero, 0x634
/* 1604 */ or     $a1, $zero, $zero
/* 1608 */ jalr   $t9
/* 160C */ nop
/* 1610 */ lw     $gp, 0x20($sp)
/* 1614 */ or     $a0, $s0, $zero
/* 1618 */ addiu  $a1, $zero, 0x675
/* 161C */ lw     $t9, GOT_text($gp)
/* 1620 */ addiu  $t9, $t9, %lo(DR_HighTop_createHelperD4)
/* 1624 */ jalr   $t9
/* 1628 */ nop
/* 162C */ lw     $gp, 0x20($sp)
/* 1630 */ sh     $zero, 0x4($s0)
/* 1634 */ sh     $zero, 0x2($s0)
/* 1638 */ lw     $t1, 0x0($s2)
/* 163C */ lw     $t3, GOT_gDLL_animseq($gp)
/* 1640 */ lui    $at, 0x100
/* 1644 */ or     $t2, $t1, $at
/* 1648 */ sb     $zero, 0x25B($s2)
/* 164C */ sw     $t2, 0x0($s2)
/* 1650 */ lw     $t3, 0x0($t3)
/* 1654 */ addiu  $a0, $zero, 0x6
/* 1658 */ or     $a1, $s0, $zero
/* 165C */ lw     $t4, 0x0($t3)
/* 1660 */ addiu  $a2, $zero, -0x1
/* 1664 */ lw     $t9, 0x48($t4)  # gDLL_animseq[17]
/* 1668 */ jalr   $t9
/* 166C */ nop
/* 1670 */ lw     $v0, 0xA68($s1)
/* 1674 */ lw     $gp, 0x20($sp)
/* 1678 */ b      .L168C
/* 167C */ addiu  $v0, $v0, 0x1
/* 1680 */ lw     $v0, 0xA68($s1)
.L1684:
/* 1684 */ b      .L168C
/* 1688 */ addiu  $v0, $v0, 0x1
.L168C:
/* 168C */ lw     $ra, 0x24($sp)
/* 1690 */ lw     $s0, 0x14($sp)
/* 1694 */ lw     $s1, 0x18($sp)
/* 1698 */ lw     $s2, 0x1C($sp)
/* 169C */ jr     $ra
/* 16A0 */ addiu  $sp, $sp, 0x28

# the only entry of the second table; returns 0
glabel DR_HighTop_emptyState
/* 16A4 */ sw     $a0, 0x0($sp)
/* 16A8 */ sw     $a1, 0x4($sp)
/* 16AC */ sw     $a2, 0x8($sp)
/* 16B0 */ or     $v0, $zero, $zero
/* 16B4 */ jr     $ra
/* 16B8 */ nop

# eases joint 9 towards the given angles, limit 0x1555
glabel DR_HighTop_turnHead
/* 16BC */ lui    $gp, 0x0
/* 16C0 */ ori    $gp, $gp, 0x0
/* 16C4 */ nop
/* 16C8 */ addiu  $sp, $sp, -0x20
/* 16CC */ sw     $ra, 0x1C($sp)
/* 16D0 */ sw     $gp, 0x18($sp)
/* 16D4 */ sw     $a1, 0x24($sp)
/* 16D8 */ sw     $a2, 0x28($sp)
/* 16DC */ lw     $t9, GOT_objFindJoint($gp)
/* 16E0 */ addiu  $a1, $zero, 0x9
/* 16E4 */ jalr   $t9
/* 16E8 */ nop
/* 16EC */ beqz   $v0, .L1788
/* 16F0 */ lw     $gp, 0x18($sp)
/* 16F4 */ lh     $v1, 0x2($v0)
/* 16F8 */ lh     $t6, 0x26($sp)
/* 16FC */ lh     $a0, 0x0($v0)
/* 1700 */ addiu  $t4, $zero, -0x1555
/* 1704 */ subu   $t7, $t6, $v1
/* 1708 */ sra    $t8, $t7, 3
/* 170C */ addu   $t9, $v1, $t8
/* 1710 */ sh     $t9, 0x2($v0)
/* 1714 */ lh     $t0, 0x2A($sp)
/* 1718 */ lh     $v1, 0x2($v0)
/* 171C */ addiu  $t5, $zero, -0x1555
/* 1720 */ subu   $t1, $t0, $a0
/* 1724 */ sra    $t2, $t1, 3
/* 1728 */ addu   $t3, $a0, $t2
/* 172C */ slti   $at, $v1, -0x1555
/* 1730 */ beqz   $at, .L1740
/* 1734 */ sh     $t3, 0x0($v0)
/* 1738 */ b      .L1758
/* 173C */ sh     $t4, 0x2($v0)
.L1740:
/* 1740 */ slti   $at, $v1, 0x1556
/* 1744 */ bnez   $at, .L1754
/* 1748 */ or     $a0, $v1, $zero
/* 174C */ b      .L1754
/* 1750 */ addiu  $a0, $zero, 0x1555
.L1754:
/* 1754 */ sh     $a0, 0x2($v0)
.L1758:
/* 1758 */ lh     $v1, 0x2($v0)
/* 175C */ slti   $at, $v1, -0x1555
/* 1760 */ beql   $at, $zero, .L1774
/* 1764 */ slti   $at, $v1, 0x1556
/* 1768 */ b      .L1788
/* 176C */ sh     $t5, 0x2($v0)
/* 1770 */ slti   $at, $v1, 0x1556
.L1774:
/* 1774 */ bnez   $at, .L1784
/* 1778 */ or     $a0, $v1, $zero
/* 177C */ b      .L1784
/* 1780 */ addiu  $a0, $zero, 0x1555
.L1784:
/* 1784 */ sh     $a0, 0x2($v0)
.L1788:
/* 1788 */ lw     $ra, 0x1C($sp)
/* 178C */ addiu  $sp, $sp, 0x20
/* 1790 */ jr     $ra
/* 1794 */ nop

# command stored in a path point: light effects, sequences, states 7 and 8, bits
glabel DR_HighTop_pathCommand
/* 1798 */ lui    $gp, 0x0
/* 179C */ ori    $gp, $gp, 0x0
/* 17A0 */ nop
/* 17A4 */ addiu  $sp, $sp, -0x30
/* 17A8 */ sw     $s0, 0x1C($sp)
/* 17AC */ sw     $a1, 0x34($sp)
/* 17B0 */ andi   $t6, $a1, 0xFF
/* 17B4 */ or     $a1, $t6, $zero
/* 17B8 */ or     $s0, $a0, $zero
/* 17BC */ sw     $ra, 0x24($sp)
/* 17C0 */ sw     $gp, 0x20($sp)
/* 17C4 */ addiu  $t7, $a1, -0x1
/* 17C8 */ sltiu  $at, $t7, 0x9
/* 17CC */ beqz   $at, .L196C
/* 17D0 */ lw     $a3, 0xB8($s0)
/* 17D4 */ lw     $at, GOT_ro($gp)
/* 17D8 */ sll    $t7, $t7, 2
/* 17DC */ addu   $at, $at, $t7
/* 17E0 */ lw     $t7, %lo(jtbl_30)($at)
/* 17E4 */ addu   $t7, $t7, $gp
/* 17E8 */ jr     $t7
/* 17EC */ nop
.L17F0:
/* 17F0 */ lw     $t9, GOT_envLightFxStart($gp)
/* 17F4 */ or     $a0, $s0, $zero
/* 17F8 */ or     $a1, $s0, $zero
/* 17FC */ addiu  $a2, $zero, 0x22C
/* 1800 */ or     $a3, $zero, $zero
/* 1804 */ sw     $zero, 0x10($sp)
/* 1808 */ jalr   $t9
/* 180C */ sw     $zero, 0x14($sp)
/* 1810 */ b      .L196C
/* 1814 */ lw     $gp, 0x20($sp)
.L1818:
/* 1818 */ lw     $t9, GOT_envLightFxStart($gp)
/* 181C */ or     $a0, $s0, $zero
/* 1820 */ or     $a1, $s0, $zero
/* 1824 */ addiu  $a2, $zero, 0x22E
/* 1828 */ or     $a3, $zero, $zero
/* 182C */ sw     $zero, 0x10($sp)
/* 1830 */ jalr   $t9
/* 1834 */ sw     $zero, 0x14($sp)
/* 1838 */ b      .L196C
/* 183C */ lw     $gp, 0x20($sp)
.L1840:
/* 1840 */ lw     $t8, GOT_gDLL_objfsa($gp)
/* 1844 */ or     $a0, $s0, $zero
/* 1848 */ or     $a1, $a3, $zero
/* 184C */ lw     $t8, 0x0($t8)
/* 1850 */ addiu  $a2, $zero, 0x8
/* 1854 */ lw     $t9, 0x0($t8)
/* 1858 */ lw     $t9, 0x14($t9)  # gDLL_objfsa[4]
/* 185C */ jalr   $t9
/* 1860 */ nop
/* 1864 */ b      .L196C
/* 1868 */ lw     $gp, 0x20($sp)
.L186C:
/* 186C */ lw     $t9, GOT_bitTableSet($gp)
/* 1870 */ addiu  $a0, $zero, 0x634
/* 1874 */ addiu  $a1, $zero, 0x1
/* 1878 */ jalr   $t9
/* 187C */ nop
/* 1880 */ lw     $gp, 0x20($sp)
/* 1884 */ addiu  $a0, $zero, 0x4
/* 1888 */ or     $a1, $s0, $zero
/* 188C */ lw     $t0, GOT_gDLL_animseq($gp)
/* 1890 */ addiu  $a2, $zero, -0x1
/* 1894 */ lw     $t0, 0x0($t0)
/* 1898 */ lw     $t1, 0x0($t0)
/* 189C */ lw     $t9, 0x48($t1)  # gDLL_animseq[17]
/* 18A0 */ jalr   $t9
/* 18A4 */ nop
/* 18A8 */ b      .L196C
/* 18AC */ lw     $gp, 0x20($sp)
.L18B0:
/* 18B0 */ lw     $t9, GOT_bitTableSet($gp)
/* 18B4 */ addiu  $a0, $zero, 0x634
/* 18B8 */ or     $a1, $zero, $zero
/* 18BC */ jalr   $t9
/* 18C0 */ sw     $a3, 0x2C($sp)
/* 18C4 */ lw     $gp, 0x20($sp)
/* 18C8 */ addiu  $a0, $zero, 0x631
/* 18CC */ addiu  $a1, $zero, 0x1
/* 18D0 */ lw     $t9, GOT_bitTableSet($gp)
/* 18D4 */ jalr   $t9
/* 18D8 */ nop
/* 18DC */ lw     $v0, 0x50($s0)
/* 18E0 */ lw     $gp, 0x20($sp)
/* 18E4 */ lw     $a3, 0x2C($sp)
/* 18E8 */ lbu    $t2, 0x9A($v0)
/* 18EC */ lw     $t4, GOT_gDLL_curves($gp)
/* 18F0 */ addiu  $a0, $a3, 0x870
/* 18F4 */ ori    $t3, $t2, 0x1
/* 18F8 */ sb     $t3, 0x9A($v0)
/* 18FC */ lw     $t4, 0x0($t4)
/* 1900 */ lw     $t5, 0x0($t4)
/* 1904 */ lw     $t9, 0x90($t5)  # gDLL_curves[35]
/* 1908 */ jalr   $t9
/* 190C */ nop
/* 1910 */ b      .L196C
/* 1914 */ lw     $gp, 0x20($sp)
.L1918:
/* 1918 */ lw     $t6, GOT_gDLL_animseq($gp)
/* 191C */ addiu  $a0, $zero, 0x7
/* 1920 */ or     $a1, $s0, $zero
/* 1924 */ lw     $t6, 0x0($t6)
/* 1928 */ addiu  $a2, $zero, -0x1
/* 192C */ lw     $t7, 0x0($t6)
/* 1930 */ lw     $t9, 0x48($t7)  # gDLL_animseq[17]
/* 1934 */ jalr   $t9
/* 1938 */ nop
/* 193C */ b      .L196C
/* 1940 */ lw     $gp, 0x20($sp)
.L1944:
/* 1944 */ lw     $t8, GOT_gDLL_objfsa($gp)
/* 1948 */ or     $a0, $s0, $zero
/* 194C */ or     $a1, $a3, $zero
/* 1950 */ lw     $t8, 0x0($t8)
/* 1954 */ addiu  $a2, $zero, 0x7
/* 1958 */ lw     $t0, 0x0($t8)
/* 195C */ lw     $t9, 0x14($t0)  # gDLL_objfsa[4]
/* 1960 */ jalr   $t9
/* 1964 */ nop
/* 1968 */ lw     $gp, 0x20($sp)
.L196C:
/* 196C */ or     $v0, $zero, $zero
/* 1970 */ lw     $ra, 0x24($sp)
/* 1974 */ lw     $s0, 0x1C($sp)
/* 1978 */ addiu  $sp, $sp, 0x30
/* 197C */ jr     $ra
/* 1980 */ nop

# state 4: moans and calls until bit 0x62B is set
glabel DR_HighTop_stateCaptive
/* 1984 */ lui    $gp, 0x0
/* 1988 */ ori    $gp, $gp, 0x0
/* 198C */ nop
/* 1990 */ addiu  $sp, $sp, -0x40
/* 1994 */ sw     $s1, 0x2C($sp)
/* 1998 */ or     $s1, $a0, $zero
/* 199C */ sw     $ra, 0x34($sp)
/* 19A0 */ sw     $gp, 0x30($sp)
/* 19A4 */ sw     $s0, 0x28($sp)
/* 19A8 */ sw     $a1, 0x44($sp)
/* 19AC */ sw     $a2, 0x48($sp)
/* 19B0 */ lw     $t6, 0x44($sp)
/* 19B4 */ lw     $s0, 0xB8($s1)
/* 19B8 */ lb     $t7, 0x272($t6)
/* 19BC */ beqz   $t7, .L1A2C
/* 19C0 */ nop
/* 19C4 */ lbu    $t9, 0xA74($s0)
/* 19C8 */ addiu  $a0, $zero, 0x1F4
/* 19CC */ addiu  $a1, $zero, 0x3E8
/* 19D0 */ ori    $t0, $t9, 0x40
/* 19D4 */ sb     $t0, 0xA74($s0)
/* 19D8 */ lw     $t9, GOT_mathRnd($gp)
/* 19DC */ jalr   $t9
/* 19E0 */ nop
/* 19E4 */ lw     $gp, 0x30($sp)
/* 19E8 */ sw     $v0, 0xA64($s0)
/* 19EC */ sb     $zero, 0xA75($s0)
/* 19F0 */ lh     $t1, 0xA0($s1)
/* 19F4 */ addiu  $at, $zero, 0x2
/* 19F8 */ or     $a0, $s1, $zero
/* 19FC */ beq    $t1, $at, .L1A2C
/* 1A00 */ nop
/* 1A04 */ lw     $t9, GOT_objSetAnim($gp)
/* 1A08 */ addiu  $a1, $zero, 0x2
/* 1A0C */ addiu  $a2, $zero, 0x0
/* 1A10 */ jalr   $t9
/* 1A14 */ or     $a3, $zero, $zero
/* 1A18 */ lw     $gp, 0x30($sp)
/* 1A1C */ lw     $t2, 0x44($sp)
/* 1A20 */ lw     $at, GOT_ro($gp)
/* 1A24 */ lwc1   $f4, %lo(ro_54)($at)
/* 1A28 */ swc1   $f4, 0x298($t2)
.L1A2C:
/* 1A2C */ lw     $t9, GOT_bitTableGet($gp)
/* 1A30 */ addiu  $a0, $zero, 0x62B
/* 1A34 */ jalr   $t9
/* 1A38 */ nop
/* 1A3C */ beqz   $v0, .L1A4C
/* 1A40 */ lw     $gp, 0x30($sp)
/* 1A44 */ b      .L1CB8
/* 1A48 */ addiu  $v0, $zero, 0x6
.L1A4C:
/* 1A4C */ lw     $v0, 0xA64($s0)
/* 1A50 */ addiu  $v1, $zero, 0xA
/* 1A54 */ or     $a0, $zero, $zero
/* 1A58 */ slti   $at, $v0, 0x32
/* 1A5C */ beqz   $at, .L1B08
/* 1A60 */ nop
/* 1A64 */ div    $zero, $v0, $v1
/* 1A68 */ lw     $t9, GOT_mathRnd($gp)
/* 1A6C */ mflo   $t3
/* 1A70 */ subu   $a1, $v1, $t3
/* 1A74 */ bnez   $v1, .L1A80
/* 1A78 */ nop
/* 1A7C */ break  7
.L1A80:
/* 1A80 */ addiu  $at, $zero, -0x1
/* 1A84 */ bne    $v1, $at, .L1A98
/* 1A88 */ lui    $at, 0x8000
/* 1A8C */ bne    $v0, $at, .L1A98
/* 1A90 */ nop
/* 1A94 */ break  6
.L1A98:
/* 1A98 */ jalr   $t9
/* 1A9C */ nop
/* 1AA0 */ bnez   $v0, .L1B08
/* 1AA4 */ lw     $gp, 0x30($sp)
/* 1AA8 */ lw     $t9, GOT_mathRnd($gp)
/* 1AAC */ or     $a0, $zero, $zero
/* 1AB0 */ addiu  $a1, $zero, 0x3
/* 1AB4 */ jalr   $t9
/* 1AB8 */ nop
/* 1ABC */ lw     $gp, 0x30($sp)
/* 1AC0 */ sll    $t4, $v0, 1
/* 1AC4 */ or     $a0, $s1, $zero
/* 1AC8 */ lw     $t5, GOT_data($gp)
/* 1ACC */ lw     $t7, GOT_gDLL_amsfx($gp)
/* 1AD0 */ addiu  $a2, $zero, 0x7F
/* 1AD4 */ addiu  $t5, $t5, %lo(data_0)
/* 1AD8 */ addu   $t6, $t4, $t5
/* 1ADC */ lhu    $a1, 0x0($t6)
/* 1AE0 */ lw     $t7, 0x0($t7)
/* 1AE4 */ sw     $zero, 0x18($sp)
/* 1AE8 */ sw     $zero, 0x14($sp)
/* 1AEC */ sw     $zero, 0x10($sp)
/* 1AF0 */ lw     $t8, 0x0($t7)
/* 1AF4 */ or     $a3, $zero, $zero
/* 1AF8 */ lw     $t9, 0xC($t8)  # gDLL_amsfx[2]
/* 1AFC */ jalr   $t9
/* 1B00 */ nop
/* 1B04 */ lw     $gp, 0x30($sp)
.L1B08:
/* 1B08 */ lw     $t1, GOT_D_8008C950($gp)
/* 1B0C */ lw     $t0, 0xA64($s0)
/* 1B10 */ or     $a0, $s1, $zero
/* 1B14 */ lbu    $t1, 0x0($t1)
/* 1B18 */ subu   $t2, $t0, $t1
/* 1B1C */ bgez   $t2, .L1B68
/* 1B20 */ sw     $t2, 0xA64($s0)
/* 1B24 */ lw     $t9, GOT_objSetAnim($gp)
/* 1B28 */ addiu  $a1, $zero, 0x9
/* 1B2C */ addiu  $a2, $zero, 0x0
/* 1B30 */ jalr   $t9
/* 1B34 */ or     $a3, $zero, $zero
/* 1B38 */ lw     $gp, 0x30($sp)
/* 1B3C */ lw     $t4, 0x44($sp)
/* 1B40 */ addiu  $a0, $zero, 0x2BC
/* 1B44 */ lw     $at, GOT_ro($gp)
/* 1B48 */ addiu  $a1, $zero, 0x3E8
/* 1B4C */ lwc1   $f6, %lo(ro_58)($at)
/* 1B50 */ swc1   $f6, 0x298($t4)
/* 1B54 */ lw     $t9, GOT_mathRnd($gp)
/* 1B58 */ jalr   $t9
/* 1B5C */ nop
/* 1B60 */ lw     $gp, 0x30($sp)
/* 1B64 */ sw     $v0, 0xA64($s0)
.L1B68:
/* 1B68 */ lw     $t5, 0x44($sp)
/* 1B6C */ lb     $t6, 0x33A($t5)
/* 1B70 */ beqz   $t6, .L1BB4
/* 1B74 */ nop
/* 1B78 */ lh     $t7, 0xA0($s1)
/* 1B7C */ addiu  $at, $zero, 0x2
/* 1B80 */ or     $a0, $s1, $zero
/* 1B84 */ beq    $t7, $at, .L1BB4
/* 1B88 */ nop
/* 1B8C */ lw     $t9, GOT_objSetAnim($gp)
/* 1B90 */ addiu  $a1, $zero, 0x2
/* 1B94 */ addiu  $a2, $zero, 0x0
/* 1B98 */ jalr   $t9
/* 1B9C */ or     $a3, $zero, $zero
/* 1BA0 */ lw     $gp, 0x30($sp)
/* 1BA4 */ lw     $t8, 0x44($sp)
/* 1BA8 */ lw     $at, GOT_ro($gp)
/* 1BAC */ lwc1   $f8, %lo(ro_5C)($at)
/* 1BB0 */ swc1   $f8, 0x298($t8)
.L1BB4:
/* 1BB4 */ lw     $t9, GOT_objGetPlayer($gp)
/* 1BB8 */ jalr   $t9
/* 1BBC */ nop
/* 1BC0 */ lw     $gp, 0x30($sp)
/* 1BC4 */ beqz   $v0, .L1CB4
/* 1BC8 */ or     $v1, $v0, $zero
/* 1BCC */ lwc1   $f2, 0x10($v0)
/* 1BD0 */ lwc1   $f0, 0x10($s1)
/* 1BD4 */ lui    $at, 0x41F0
/* 1BD8 */ mtc1   $at, $f10
/* 1BDC */ c.le.s $f0, $f2
/* 1BE0 */ nop
/* 1BE4 */ bc1fl  .L1BF8
/* 1BE8 */ sub.s  $f12, $f2, $f0
/* 1BEC */ b      .L1BFC
/* 1BF0 */ sub.s  $f12, $f2, $f0
/* 1BF4 */ sub.s  $f12, $f2, $f0
.L1BF8:
/* 1BF8 */ neg.s  $f12, $f12
.L1BFC:
/* 1BFC */ c.lt.s $f12, $f10
/* 1C00 */ nop
/* 1C04 */ bc1fl  .L1CB8
/* 1C08 */ or     $v0, $zero, $zero
/* 1C0C */ lbu    $t9, 0x861($s0)
/* 1C10 */ or     $a0, $zero, $zero
/* 1C14 */ addiu  $a1, $zero, 0x64
/* 1C18 */ ori    $t0, $t9, 0x1
/* 1C1C */ sb     $t0, 0x861($s0)
/* 1C20 */ lw     $t9, GOT_mathRnd($gp)
/* 1C24 */ sw     $v1, 0x38($sp)
/* 1C28 */ jalr   $t9
/* 1C2C */ nop
/* 1C30 */ lw     $gp, 0x30($sp)
/* 1C34 */ bnez   $v0, .L1CB4
/* 1C38 */ lw     $v1, 0x38($sp)
/* 1C3C */ lh     $t1, 0xA0($s1)
/* 1C40 */ addiu  $at, $zero, 0x9
/* 1C44 */ beql   $t1, $at, .L1CB8
/* 1C48 */ or     $v0, $zero, $zero
/* 1C4C */ lwc1   $f2, 0x10($v1)
/* 1C50 */ lwc1   $f0, 0x10($s1)
/* 1C54 */ lui    $at, 0x41F0
/* 1C58 */ mtc1   $at, $f16
/* 1C5C */ c.le.s $f0, $f2
/* 1C60 */ nop
/* 1C64 */ bc1fl  .L1C78
/* 1C68 */ sub.s  $f12, $f2, $f0
/* 1C6C */ b      .L1C7C
/* 1C70 */ sub.s  $f12, $f2, $f0
/* 1C74 */ sub.s  $f12, $f2, $f0
.L1C78:
/* 1C78 */ neg.s  $f12, $f12
.L1C7C:
/* 1C7C */ c.lt.s $f12, $f16
/* 1C80 */ nop
/* 1C84 */ bc1fl  .L1CB8
/* 1C88 */ or     $v0, $zero, $zero
/* 1C8C */ lw     $t2, GOT_gDLL_animseq($gp)
/* 1C90 */ addiu  $a0, $zero, 0x9
/* 1C94 */ or     $a1, $s1, $zero
/* 1C98 */ lw     $t2, 0x0($t2)
/* 1C9C */ addiu  $a2, $zero, -0x1
/* 1CA0 */ lw     $t3, 0x0($t2)
/* 1CA4 */ lw     $t9, 0x48($t3)  # gDLL_animseq[17]
/* 1CA8 */ jalr   $t9
/* 1CAC */ nop
/* 1CB0 */ lw     $gp, 0x30($sp)
.L1CB4:
/* 1CB4 */ or     $v0, $zero, $zero
.L1CB8:
/* 1CB8 */ lw     $ra, 0x34($sp)
/* 1CBC */ lw     $s0, 0x28($sp)
/* 1CC0 */ lw     $s1, 0x2C($sp)
/* 1CC4 */ jr     $ra
/* 1CC8 */ addiu  $sp, $sp, 0x40

# state 5: stands still until bit 0x630 is set
glabel DR_HighTop_stateWaitFreed
/* 1CCC */ lui    $gp, 0x0
/* 1CD0 */ ori    $gp, $gp, 0x0
/* 1CD4 */ nop
/* 1CD8 */ addiu  $sp, $sp, -0x28
/* 1CDC */ sw     $ra, 0x1C($sp)
/* 1CE0 */ sw     $gp, 0x18($sp)
/* 1CE4 */ sw     $a2, 0x30($sp)
/* 1CE8 */ lb     $t6, 0x272($a1)
/* 1CEC */ lw     $v1, 0xB8($a0)
/* 1CF0 */ beql   $t6, $zero, .L1D10
/* 1CF4 */ lb     $v0, 0xA75($v1)
/* 1CF8 */ lbu    $t7, 0xA74($v1)
/* 1CFC */ addiu  $t9, $zero, 0xA
/* 1D00 */ sb     $t9, 0xA75($v1)
/* 1D04 */ andi   $t8, $t7, 0xFFBF
/* 1D08 */ sb     $t8, 0xA74($v1)
/* 1D0C */ lb     $v0, 0xA75($v1)
.L1D10:
/* 1D10 */ addiu  $at, $zero, 0x1
/* 1D14 */ beq    $v0, $at, .L1D2C
/* 1D18 */ addiu  $at, $zero, 0xA
/* 1D1C */ beq    $v0, $at, .L1D58
/* 1D20 */ nop
/* 1D24 */ b      .L1D7C
/* 1D28 */ or     $v0, $zero, $zero
.L1D2C:
/* 1D2C */ lw     $t9, GOT_bitTableGet($gp)
/* 1D30 */ addiu  $a0, $zero, 0x62C
/* 1D34 */ sw     $v1, 0x24($sp)
/* 1D38 */ jalr   $t9
/* 1D3C */ nop
/* 1D40 */ lw     $gp, 0x18($sp)
/* 1D44 */ beqz   $v0, .L1D78
/* 1D48 */ lw     $v1, 0x24($sp)
/* 1D4C */ addiu  $t0, $zero, 0x2
/* 1D50 */ b      .L1D78
/* 1D54 */ sb     $t0, 0xA75($v1)
.L1D58:
/* 1D58 */ lw     $t9, GOT_bitTableGet($gp)
/* 1D5C */ addiu  $a0, $zero, 0x630
/* 1D60 */ jalr   $t9
/* 1D64 */ nop
/* 1D68 */ beqz   $v0, .L1D78
/* 1D6C */ lw     $gp, 0x18($sp)
/* 1D70 */ b      .L1D7C
/* 1D74 */ addiu  $v0, $zero, 0x7
.L1D78:
/* 1D78 */ or     $v0, $zero, $zero
.L1D7C:
/* 1D7C */ lw     $ra, 0x1C($sp)
/* 1D80 */ addiu  $sp, $sp, 0x28
/* 1D84 */ jr     $ra
/* 1D88 */ nop

# state 6: sets out along the path from point 0x3463A
glabel DR_HighTop_stateStartPath
/* 1D8C */ lui    $gp, 0x0
/* 1D90 */ ori    $gp, $gp, 0x0
/* 1D94 */ nop
/* 1D98 */ addiu  $sp, $sp, -0x20
/* 1D9C */ sw     $ra, 0x1C($sp)
/* 1DA0 */ sw     $gp, 0x18($sp)
/* 1DA4 */ sw     $a2, 0x28($sp)
/* 1DA8 */ or     $a3, $a0, $zero
/* 1DAC */ lb     $t6, 0x272($a1)
/* 1DB0 */ lw     $v0, 0xB8($a3)
/* 1DB4 */ beqz   $t6, .L1E2C
/* 1DB8 */ nop
/* 1DBC */ lw     $v1, 0x50($a3)
/* 1DC0 */ addiu  $t9, $zero, -0x1
/* 1DC4 */ lui    $a2, 0x3
/* 1DC8 */ lbu    $t7, 0x9A($v1)
/* 1DCC */ ori    $a2, $a2, 0x463A
/* 1DD0 */ addiu  $a0, $v0, 0x870
/* 1DD4 */ andi   $t8, $t7, 0xFFFE
/* 1DD8 */ sb     $t8, 0x9A($v1)
/* 1DDC */ lhu    $t0, 0xA6C($v0)
/* 1DE0 */ lbu    $t4, 0xA74($v0)
/* 1DE4 */ lbu    $t6, 0x861($v0)
/* 1DE8 */ ori    $t2, $t0, 0x40
/* 1DEC */ lw     $t8, GOT_gDLL_curves($gp)
/* 1DF0 */ sh     $t2, 0xA6C($v0)
/* 1DF4 */ ori    $t3, $t2, 0x20
/* 1DF8 */ andi   $t5, $t4, 0xFFBF
/* 1DFC */ ori    $t7, $t6, 0x1
/* 1E00 */ sb     $t9, 0xA75($v0)
/* 1E04 */ sh     $t3, 0xA6C($v0)
/* 1E08 */ sb     $t5, 0xA74($v0)
/* 1E0C */ sb     $t7, 0x861($v0)
/* 1E10 */ lw     $t8, 0x0($t8)
/* 1E14 */ or     $a1, $a3, $zero
/* 1E18 */ lw     $t9, 0x0($t8)
/* 1E1C */ lw     $t9, 0xA8($t9)  # gDLL_curves[41]
/* 1E20 */ jalr   $t9
/* 1E24 */ nop
/* 1E28 */ lw     $gp, 0x18($sp)
.L1E2C:
/* 1E2C */ lw     $t9, GOT_bitTableGet($gp)
/* 1E30 */ addiu  $a0, $zero, 0x632
/* 1E34 */ jalr   $t9
/* 1E38 */ nop
/* 1E3C */ beqz   $v0, .L1E4C
/* 1E40 */ lw     $gp, 0x18($sp)
/* 1E44 */ b      .L1E50
/* 1E48 */ addiu  $v0, $zero, 0x8
.L1E4C:
/* 1E4C */ addiu  $v0, $zero, 0x2
.L1E50:
/* 1E50 */ lw     $ra, 0x1C($sp)
/* 1E54 */ addiu  $sp, $sp, 0x20
/* 1E58 */ jr     $ra
/* 1E5C */ nop

# state 7: does nothing but be ready to talk (sequence 5)
glabel DR_HighTop_stateWaitTalk
/* 1E60 */ sw     $a2, 0x8($sp)
/* 1E64 */ lb     $t6, 0x272($a1)
/* 1E68 */ lw     $v0, 0xB8($a0)
/* 1E6C */ beql   $t6, $zero, .L1E8C
/* 1E70 */ or     $v0, $zero, $zero
/* 1E74 */ lbu    $t7, 0xA74($v0)
/* 1E78 */ addiu  $t9, $zero, 0x5
/* 1E7C */ sb     $t9, 0xA75($v0)
/* 1E80 */ andi   $t8, $t7, 0xFFBF
/* 1E84 */ sb     $t8, 0xA74($v0)
/* 1E88 */ or     $v0, $zero, $zero
.L1E8C:
/* 1E8C */ jr     $ra
/* 1E90 */ nop

# state 8: lowers itself for 400 ticks and gets up again
glabel DR_HighTop_stateRest
/* 1E94 */ lui    $gp, 0x0
/* 1E98 */ ori    $gp, $gp, 0x0
/* 1E9C */ nop
/* 1EA0 */ addiu  $sp, $sp, -0x30
/* 1EA4 */ sw     $s1, 0x1C($sp)
/* 1EA8 */ sw     $s0, 0x18($sp)
/* 1EAC */ or     $s0, $a0, $zero
/* 1EB0 */ or     $s1, $a1, $zero
/* 1EB4 */ sw     $ra, 0x24($sp)
/* 1EB8 */ sw     $gp, 0x20($sp)
/* 1EBC */ sw     $a2, 0x38($sp)
/* 1EC0 */ lw     $t6, 0xB8($s0)
/* 1EC4 */ addiu  $t8, $zero, 0x190
/* 1EC8 */ sw     $t6, 0x2C($sp)
/* 1ECC */ lb     $t7, 0x272($s1)
/* 1ED0 */ beql   $t7, $zero, .L1EF8
/* 1ED4 */ lb     $t0, 0x33A($s1)
/* 1ED8 */ lw     $t9, GOT_text($gp)
/* 1EDC */ sw     $t8, 0xA64($t6)
/* 1EE0 */ or     $a0, $s0, $zero
/* 1EE4 */ addiu  $t9, $t9, %lo(DR_HighTop_stopMoving)
/* 1EE8 */ jalr   $t9
/* 1EEC */ or     $a1, $s1, $zero
/* 1EF0 */ lw     $gp, 0x20($sp)
/* 1EF4 */ lb     $t0, 0x33A($s1)
.L1EF8:
/* 1EF8 */ beql   $t0, $zero, .L1FBC
/* 1EFC */ lh     $t3, 0xA0($s0)
/* 1F00 */ lh     $v0, 0xA0($s0)
/* 1F04 */ addiu  $at, $zero, 0x5
/* 1F08 */ lw     $t1, 0x2C($sp)
/* 1F0C */ beq    $v0, $at, .L1F5C
/* 1F10 */ addiu  $at, $zero, 0xA
/* 1F14 */ bne    $v0, $at, .L1F94
/* 1F18 */ or     $a0, $s0, $zero
/* 1F1C */ mtc1   $zero, $f4
/* 1F20 */ lwc1   $f6, 0x298($s1)
/* 1F24 */ or     $a0, $s0, $zero
/* 1F28 */ c.lt.s $f4, $f6
/* 1F2C */ nop
/* 1F30 */ bc1f   .L1F54
/* 1F34 */ nop
/* 1F38 */ lw     $t9, GOT_objSetAnim($gp)
/* 1F3C */ addiu  $a1, $zero, 0x5
/* 1F40 */ addiu  $a2, $zero, 0x0
/* 1F44 */ jalr   $t9
/* 1F48 */ or     $a3, $zero, $zero
/* 1F4C */ b      .L1FB8
/* 1F50 */ lw     $gp, 0x20($sp)
.L1F54:
/* 1F54 */ b      .L2050
/* 1F58 */ addiu  $v0, $zero, 0x2
.L1F5C:
/* 1F5C */ lw     $t2, 0xA64($t1)
/* 1F60 */ or     $a0, $s0, $zero
/* 1F64 */ bgezl  $t2, .L1FBC
/* 1F68 */ lh     $t3, 0xA0($s0)
/* 1F6C */ lw     $t9, GOT_objSetAnim($gp)
/* 1F70 */ addiu  $a1, $zero, 0xA
/* 1F74 */ lui    $a2, 0x3F80
/* 1F78 */ jalr   $t9
/* 1F7C */ or     $a3, $zero, $zero
/* 1F80 */ lw     $gp, 0x20($sp)
/* 1F84 */ lw     $at, GOT_ro($gp)
/* 1F88 */ lwc1   $f8, %lo(ro_60)($at)
/* 1F8C */ b      .L1FB8
/* 1F90 */ swc1   $f8, 0x298($s1)
.L1F94:
/* 1F94 */ lw     $t9, GOT_objSetAnim($gp)
/* 1F98 */ addiu  $a1, $zero, 0xA
/* 1F9C */ addiu  $a2, $zero, 0x0
/* 1FA0 */ jalr   $t9
/* 1FA4 */ or     $a3, $zero, $zero
/* 1FA8 */ lw     $gp, 0x20($sp)
/* 1FAC */ lw     $at, GOT_ro($gp)
/* 1FB0 */ lwc1   $f10, %lo(ro_64)($at)
/* 1FB4 */ swc1   $f10, 0x298($s1)
.L1FB8:
/* 1FB8 */ lh     $t3, 0xA0($s0)
.L1FBC:
/* 1FBC */ addiu  $at, $zero, 0xA
/* 1FC0 */ bne    $t3, $at, .L2008
/* 1FC4 */ nop
/* 1FC8 */ lwc1   $f16, 0x298($s1)
/* 1FCC */ mtc1   $zero, $f18
/* 1FD0 */ nop
/* 1FD4 */ c.lt.s $f16, $f18
/* 1FD8 */ nop
/* 1FDC */ bc1f   .L2008
/* 1FE0 */ nop
/* 1FE4 */ lw     $at, GOT_ro($gp)
/* 1FE8 */ lwc1   $f4, 0x98($s0)
/* 1FEC */ lwc1   $f6, %lo(ro_68)($at)
/* 1FF0 */ c.lt.s $f4, $f6
/* 1FF4 */ nop
/* 1FF8 */ bc1f   .L2008
/* 1FFC */ nop
/* 2000 */ b      .L2050
/* 2004 */ addiu  $v0, $zero, 0x2
.L2008:
/* 2008 */ lw     $t4, GOT_gDLL_objfsa($gp)
/* 200C */ or     $a0, $s0, $zero
/* 2010 */ or     $a1, $s1, $zero
/* 2014 */ lw     $t4, 0x0($t4)
/* 2018 */ lw     $a2, 0x38($sp)
/* 201C */ addiu  $a3, $zero, 0x1
/* 2020 */ lw     $t5, 0x0($t4)
/* 2024 */ lw     $t9, 0x20($t5)  # gDLL_objfsa[7]
/* 2028 */ jalr   $t9
/* 202C */ nop
/* 2030 */ lw     $gp, 0x20($sp)
/* 2034 */ lw     $t6, 0x2C($sp)
/* 2038 */ or     $v0, $zero, $zero
/* 203C */ lw     $t8, GOT_D_8008C950($gp)
/* 2040 */ lw     $t7, 0xA64($t6)
/* 2044 */ lbu    $t8, 0x0($t8)
/* 2048 */ subu   $t0, $t7, $t8
/* 204C */ sw     $t0, 0xA64($t6)
.L2050:
/* 2050 */ lw     $ra, 0x24($sp)
/* 2054 */ lw     $s0, 0x18($sp)
/* 2058 */ lw     $s1, 0x1C($sp)
/* 205C */ jr     $ra
/* 2060 */ addiu  $sp, $sp, 0x30

# point 260 in front of it and 205 up
# export 7
glabel DR_HighTop_getHeadPoint
/* 2064 */ lui    $gp, 0x0
/* 2068 */ ori    $gp, $gp, 0x0
/* 206C */ nop
/* 2070 */ addiu  $sp, $sp, -0x20
/* 2074 */ sw     $ra, 0x1C($sp)
/* 2078 */ sw     $gp, 0x18($sp)
/* 207C */ sw     $a1, 0x24($sp)
/* 2080 */ or     $a2, $a0, $zero
/* 2084 */ lw     $t9, GOT_sinTable($gp)
/* 2088 */ lh     $a0, 0x0($a2)
/* 208C */ ori    $at, $zero, 0x8000
/* 2090 */ sw     $a2, 0x20($sp)
/* 2094 */ jalr   $t9
/* 2098 */ addu   $a0, $a0, $at
/* 209C */ lui    $at, 0x4382
/* 20A0 */ mtc1   $at, $f4
/* 20A4 */ lw     $a2, 0x20($sp)
/* 20A8 */ lw     $v0, 0x24($sp)
/* 20AC */ mul.s  $f6, $f0, $f4
/* 20B0 */ lwc1   $f8, 0x18($a2)
/* 20B4 */ lw     $gp, 0x18($sp)
/* 20B8 */ lui    $at, 0x434D
/* 20BC */ mtc1   $at, $f18
/* 20C0 */ ori    $at, $zero, 0x8000
/* 20C4 */ add.s  $f10, $f6, $f8
/* 20C8 */ swc1   $f10, 0x0($v0)
/* 20CC */ lwc1   $f16, 0x1C($a2)
/* 20D0 */ add.s  $f4, $f16, $f18
/* 20D4 */ swc1   $f4, 0x4($v0)
/* 20D8 */ lw     $t9, GOT_cosTable($gp)
/* 20DC */ lh     $a0, 0x0($a2)
/* 20E0 */ jalr   $t9
/* 20E4 */ addu   $a0, $a0, $at
/* 20E8 */ lui    $at, 0x4382
/* 20EC */ mtc1   $at, $f6
/* 20F0 */ lw     $a2, 0x20($sp)
/* 20F4 */ lw     $t6, 0x24($sp)
/* 20F8 */ mul.s  $f8, $f0, $f6
/* 20FC */ lwc1   $f10, 0x20($a2)
/* 2100 */ lw     $gp, 0x18($sp)
/* 2104 */ or     $v0, $zero, $zero
/* 2108 */ add.s  $f16, $f8, $f10
/* 210C */ swc1   $f16, 0x8($t6)
/* 2110 */ lw     $ra, 0x1C($sp)
/* 2114 */ addiu  $sp, $sp, 0x20
/* 2118 */ jr     $ra
/* 211C */ nop

# creates object 0xD4 at its place with the given number
glabel DR_HighTop_createHelperD4
/* 2120 */ lui    $gp, 0x0
/* 2124 */ ori    $gp, $gp, 0x0
/* 2128 */ nop
/* 212C */ addiu  $sp, $sp, -0x28
/* 2130 */ sw     $s0, 0x1C($sp)
/* 2134 */ or     $s0, $a0, $zero
/* 2138 */ sw     $ra, 0x24($sp)
/* 213C */ sw     $gp, 0x20($sp)
/* 2140 */ sw     $a1, 0x2C($sp)
/* 2144 */ lw     $t9, GOT_objNewPlacement($gp)
/* 2148 */ addiu  $a0, $zero, 0x2C
/* 214C */ addiu  $a1, $zero, 0xD4
/* 2150 */ jalr   $t9
/* 2154 */ nop
/* 2158 */ lw     $gp, 0x20($sp)
/* 215C */ addiu  $t6, $zero, 0x2
/* 2160 */ sb     $t6, 0x4($v0)
/* 2164 */ lwc1   $f4, 0xC($s0)
/* 2168 */ addiu  $t8, $zero, -0x1
/* 216C */ or     $a0, $v0, $zero
/* 2170 */ swc1   $f4, 0x8($v0)
/* 2174 */ lwc1   $f6, 0x10($s0)
/* 2178 */ addiu  $a1, $zero, 0x5
/* 217C */ addiu  $a3, $zero, -0x1
/* 2180 */ swc1   $f6, 0xC($v0)
/* 2184 */ lwc1   $f8, 0x14($s0)
/* 2188 */ swc1   $f8, 0x10($v0)
/* 218C */ lw     $t7, 0x2C($sp)
/* 2190 */ sh     $zero, 0x1C($v0)
/* 2194 */ sh     $t8, 0x1E($v0)
/* 2198 */ sh     $t7, 0x1A($v0)
/* 219C */ lw     $t9, 0x30($s0)
/* 21A0 */ lb     $a2, 0xAC($s0)
/* 21A4 */ sw     $t9, 0x10($sp)
/* 21A8 */ lw     $t9, GOT_objSetupObject($gp)
/* 21AC */ jalr   $t9
/* 21B0 */ nop
/* 21B4 */ lw     $gp, 0x20($sp)
/* 21B8 */ lw     $ra, 0x24($sp)
/* 21BC */ lw     $s0, 0x1C($sp)
/* 21C0 */ addiu  $sp, $sp, 0x28
/* 21C4 */ jr     $ra
/* 21C8 */ nop
/* 21CC */ nop

dll_rodata
ro_0:
    .word 0x3ECCCCCD  # 0.4f
ro_4:
    .word 0x3E2E147B  # 0.17f
ro_8:
    .word 0x3C23D70A  # 0.01f
ro_C:
    .word 0x3BA3D70A  # 0.005f
ro_10:
    .word 0x3DCCCCCD  # 0.1f
ro_14:
    .word 0x3D4CCCCD  # 0.05f
ro_18:
    .word 0x43360A3D  # 182.04f
ro_1C:
    .word 0x43360A3D  # 182.04f
ro_20:
    .word 0x3E99999A  # 0.3f
ro_24:
    .word 0x3E19999A  # 0.15f
ro_28:
    .word 0x3C449BA6  # 0.012f
ro_2C:
    .word 0x3F666666  # 0.9f
jtbl_30:
    .gpword .L17F0
    .gpword .L1818
    .gpword .L196C
    .gpword .L196C
    .gpword .L1840
    .gpword .L186C
    .gpword .L18B0
    .gpword .L1918
    .gpword .L1944
ro_54:
    .word 0x3B83126F  # 0.004f
ro_58:
    .word 0x3BC49BA6  # 0.006f
ro_5C:
    .word 0x3B83126F  # 0.004f
ro_60:
    .word 0xBC23D70A  # -0.01f
ro_64:
    .word 0x3C23D70A  # 0.01f
ro_68:
    .word 0x3D4CCCCD  # 0.05f
    .word 0x00000000

dll_data
data_0:
    .word 0x0919091A
    .word 0x091B091C
data_8:
    .word 0x08D708E8
data_C:
    .word 0x08E60000
data_10:
    .word 0x08E30B00
    .word 0x08E40500
    .word 0x08E50500
    .word 0x08E70B00
data_20:
    .word 0x08E91000
data_24:
    .word 0x00000008
    .word 0x00000009
    .word 0x00000007
    .word 0x0000000A
data_34:
    .word 0x062F0000
data_38:
    .word 0x0000000B
    .word 0x00000002
data_40:
    .word 0xC1C80000  # -25f
    .word 0x00000000
    .word 0xC2700000  # -60f
    .word 0x41C80000  # 25f
    .word 0x00000000
    .word 0xC2700000  # -60f
    .word 0x41C80000  # 25f
    .word 0x00000000
    .word 0x42700000  # 60f
    .word 0xC1C80000  # -25f
    .word 0x00000000
    .word 0x42700000  # 60f
data_70:
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
data_80:
    .word 0x00000000
    .word 0x00000000
    .word 0x420C0000  # 35f
    .word 0x00000000
    .word 0x00000000
    .word 0xC20C0000  # -35f
data_98:
    .word 0x41C80000  # 25f
    .word 0x41C80000  # 25f
data_A0:
    .word 0x01010101
data_A4:
    .word 0x00050005
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
data_B8:
    .word 0x0008000F
    .word 0x000F000F
    .word 0x000F000F
    .word 0x000F000F
    .word 0x000F0000
    .word 0x00000000
    .word 0x3B4B295F  # 0.0031f
data_D4:
    .word 0x000B0001
    .word 0x00010001
data_DC:
    .word 0x00000000
    .word 0x3CF5C28F  # 0.03f
    .word 0x3D4CCCCD  # 0.05f
    .word 0x41000000  # 8f
    .word 0x00000000

dll_bss
bss_0: .space 0x24
bss_24: .space 0xC
