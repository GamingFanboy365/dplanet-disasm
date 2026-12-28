# DLL 658 (id 0x81C1): DBPointMum (objects: DBPointMum)
# text 0x24B0, rodata 0x1E0, data 0x160, bss 0x10
.include "dll.inc"

dll_header 7, 1, 1
dll_ctor   DBPointMum_ctor
dll_dtor   DBPointMum_dtor
dll_export DBPointMum_setup  # 0
dll_export DBPointMum_control  # 1
dll_export DBPointMum_update  # 2
dll_export DBPointMum_print  # 3
dll_export DBPointMum_free  # 4
dll_export DBPointMum_getModelFlags  # 5
dll_export DBPointMum_getStateSize  # 6
dll_header_end

dll_got
got_import bitTableGet, 0x10
got_import menuSet, 0x14
got_import D_8008CA24, 0x18
got_import gDLL_objcollide, 0x1C
got_import D_8008C958, 0x20
got_import objDrawModel, 0x24
got_import gDLL_partfx, 0x28
got_import objGetAttachPoint, 0x2C
got_import menuUnset, 0x30
got_import bitTableSet, 0x34
got_import joyMaskButtons, 0x38
got_import gDLL_hud, 0x3C
got_import gDLL_animseq, 0x40
got_import mathRnd, 0x44
got_import objStartJawSoundFrom, 0x48
got_import objUpdateJawSound, 0x4C
got_import objBlinkEyes, 0x50
got_import objGetPlayer, 0x54
got_import objGetSidekick, 0x58
got_import objFindNearestInGroup, 0x5C
got_import vec3fDistance, 0x60
got_import objSetAnim, 0x64
got_import objAdvanceAnim, 0x68
got_import D_8008C950, 0x6C
got_import objFindNearestById, 0x70
got_import bcopy, 0x74
got_import objMove, 0x78
got_import joyGetPressed, 0x7C
got_import gDLL_screenfade, 0x80
got_import gDLL_curves, 0x84
got_import sqrtf, 0x88
got_import objCalcAnimSpeed, 0x8C
got_import arctan2f, 0x90
got_import curveMoveAdvance, 0x94
got_import vec3fRotateYpr, 0x98
got_import curveEvalHermite, 0x9C
got_import hitTrackGetHeights, 0xA0
got_import gDLL_amsfx, 0xA4
got_import objFindJoint, 0xA8
dll_gp_relocs
    .word DBPointMum_setup
    .word DBPointMum_control
    .word DBPointMum_print
    .word DBPointMum_free
    .word DBPointMum_seqCallback
    .word DBPointMum_updateSteps
    .word DBPointMum_isAnyoneNear
    .word DBPointMum_stepLieDown
    .word DBPointMum_stepWaitForEggs
    .word DBPointMum_stepWalkToNest
    .word DBPointMum_stepRestart
    .word DBPointMum_findRoutePoint
    .word DBPointMum_walkOnPath
    .word DBPointMum_startCurve
    .word DBPointMum_advanceCurve
    .word DBPointMum_moveOnCurve
    .word DBPointMum_measureCurve
    .word DBPointMum_getHeightOffset
    .word DBPointMum_playAnimSounds
    .word DBPointMum_bendJoint
dll_data_relocs
dll_got_end

dll_text

glabel DBPointMum_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel DBPointMum_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel DBPointMum_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x60
/* 0028 */ sw     $s0, 0x1C($sp)
/* 002C */ or     $s0, $a1, $zero
/* 0030 */ sw     $ra, 0x34($sp)
/* 0034 */ sw     $gp, 0x30($sp)
/* 0038 */ sw     $s4, 0x2C($sp)
/* 003C */ sw     $s3, 0x28($sp)
/* 0040 */ sw     $s2, 0x24($sp)
/* 0044 */ sw     $s1, 0x20($sp)
/* 0048 */ sw     $a0, 0x60($sp)
/* 004C */ sw     $a2, 0x68($sp)
/* 0050 */ lw     $t8, GOT_data($gp)
/* 0054 */ lw     $t6, 0x60($sp)
/* 0058 */ addiu  $t7, $sp, 0x44
/* 005C */ addiu  $t8, $t8, %lo(data_154)
/* 0060 */ lw     $at, 0x0($t8)
/* 0064 */ lw     $s3, 0xB8($t6)
/* 0068 */ lw     $t1, 0x4($t8)
/* 006C */ sw     $at, 0x0($t7)
/* 0070 */ lhu    $at, 0x8($t8)
/* 0074 */ sw     $t1, 0x4($t7)
/* 0078 */ or     $s2, $zero, $zero
/* 007C */ sh     $at, 0x8($t7)
/* 0080 */ sb     $zero, 0x524($s3)
/* 0084 */ lw     $t9, GOT_bitTableGet($gp)
/* 0088 */ addiu  $a0, $zero, 0x3EE
/* 008C */ jalr   $t9
/* 0090 */ nop
/* 0094 */ lw     $gp, 0x30($sp)
/* 0098 */ addiu  $a0, $zero, 0x3EE
/* 009C */ lw     $t9, GOT_bitTableGet($gp)
/* 00A0 */ jalr   $t9
/* 00A4 */ nop
/* 00A8 */ addiu  $at, $zero, 0x1
/* 00AC */ beq    $v0, $at, .L160
/* 00B0 */ lw     $gp, 0x30($sp)
/* 00B4 */ addiu  $at, $zero, 0x2
/* 00B8 */ beq    $v0, $at, .L128
/* 00BC */ addiu  $at, $zero, 0x3
/* 00C0 */ bne    $v0, $at, .L160
/* 00C4 */ nop
/* 00C8 */ lw     $s1, GOT_bss($gp)
/* 00CC */ lw     $t2, GOT_data($gp)
/* 00D0 */ lw     $v0, GOT_text($gp)
/* 00D4 */ addiu  $s1, $s1, %lo(bss_0)
/* 00D8 */ addiu  $t2, $t2, %lo(data_C4)
/* 00DC */ sw     $t2, 0x0($s1)
/* 00E0 */ addiu  $v0, $v0, %lo(DBPointMum_stepLieDown)
/* 00E4 */ lw     $t4, GOT_text($gp)
/* 00E8 */ sw     $v0, 0xC($t2)
/* 00EC */ lw     $t5, 0x0($s1)
/* 00F0 */ addiu  $t4, $t4, %lo(DBPointMum_stepWalkToNest)
/* 00F4 */ lw     $t6, GOT_text($gp)
/* 00F8 */ sw     $t4, 0x1C($t5)
/* 00FC */ lw     $t0, 0x0($s1)
/* 0100 */ addiu  $t6, $t6, %lo(DBPointMum_stepWaitForEggs)
/* 0104 */ lw     $t9, GOT_text($gp)
/* 0108 */ sw     $t6, 0x2C($t0)
/* 010C */ lw     $t7, 0x0($s1)
/* 0110 */ addiu  $t9, $t9, %lo(DBPointMum_stepRestart)
/* 0114 */ addiu  $s4, $zero, 0x5
/* 0118 */ sw     $t9, 0x3C($t7)
/* 011C */ lw     $t8, 0x0($s1)
/* 0120 */ b      .L1A4
/* 0124 */ sw     $v0, 0x4C($t8)
.L128:
/* 0128 */ lw     $s1, GOT_bss($gp)
/* 012C */ lw     $t1, GOT_data($gp)
/* 0130 */ lw     $v0, GOT_text($gp)
/* 0134 */ addiu  $s1, $s1, %lo(bss_0)
/* 0138 */ addiu  $t1, $t1, %lo(data_114)
/* 013C */ sw     $t1, 0x0($s1)
/* 0140 */ addiu  $v0, $v0, %lo(DBPointMum_stepLieDown)
/* 0144 */ sw     $v0, 0xC($t1)
/* 0148 */ lw     $t3, 0x0($s1)
/* 014C */ addiu  $s4, $zero, 0x3
/* 0150 */ sw     $v0, 0x1C($t3)
/* 0154 */ lw     $t4, 0x0($s1)
/* 0158 */ b      .L1A4
/* 015C */ sw     $v0, 0x2C($t4)
.L160:
/* 0160 */ lw     $s1, GOT_bss($gp)
/* 0164 */ lw     $t5, GOT_data($gp)
/* 0168 */ lw     $t6, GOT_text($gp)
/* 016C */ addiu  $s1, $s1, %lo(bss_0)
/* 0170 */ addiu  $t5, $t5, %lo(data_84)
/* 0174 */ sw     $t5, 0x0($s1)
/* 0178 */ addiu  $t6, $t6, %lo(DBPointMum_isAnyoneNear)
/* 017C */ lw     $v0, GOT_text($gp)
/* 0180 */ sw     $t6, 0xC($t5)
/* 0184 */ lw     $t9, 0x0($s1)
/* 0188 */ addiu  $v0, $v0, %lo(DBPointMum_stepLieDown)
/* 018C */ addiu  $s4, $zero, 0x4
/* 0190 */ sw     $v0, 0x1C($t9)
/* 0194 */ lw     $t7, 0x0($s1)
/* 0198 */ sw     $v0, 0x2C($t7)
/* 019C */ lw     $t8, 0x0($s1)
/* 01A0 */ sw     $v0, 0x3C($t8)
.L1A4:
/* 01A4 */ lw     $t1, GOT_text($gp)
/* 01A8 */ lw     $v0, 0x60($sp)
/* 01AC */ addiu  $a0, $zero, 0x35
/* 01B0 */ addiu  $t1, $t1, %lo(DBPointMum_seqCallback)
/* 01B4 */ sw     $t1, 0xBC($v0)
/* 01B8 */ lb     $t2, 0x18($s0)
/* 01BC */ sll    $t3, $t2, 8
/* 01C0 */ sh     $t3, 0x0($v0)
/* 01C4 */ lw     $t9, GOT_menuSet($gp)
/* 01C8 */ jalr   $t9
/* 01CC */ nop
/* 01D0 */ lw     $gp, 0x30($sp)
/* 01D4 */ addiu  $t4, $zero, 0x3
/* 01D8 */ sw     $t4, 0x10($sp)
/* 01DC */ lw     $s0, GOT_D_8008CA24($gp)
/* 01E0 */ lw     $a0, 0x60($sp)
/* 01E4 */ or     $a1, $s3, $zero
/* 01E8 */ lw     $t5, 0x4($s0)
/* 01EC */ addiu  $a2, $zero, -0x1FFF
/* 01F0 */ addiu  $a3, $zero, 0x5554
/* 01F4 */ lw     $t6, 0x0($t5)
/* 01F8 */ lw     $t9, 0xC($t6)
/* 01FC */ jalr   $t9
/* 0200 */ nop
/* 0204 */ lw     $t0, 0x4($s0)
/* 0208 */ lw     $gp, 0x30($sp)
/* 020C */ or     $a0, $s3, $zero
/* 0210 */ lw     $t7, 0x0($t0)
/* 0214 */ addiu  $a1, $zero, 0x12C
/* 0218 */ addiu  $a2, $zero, 0x78
/* 021C */ lw     $t9, 0x18($t7)
/* 0220 */ jalr   $t9
/* 0224 */ nop
/* 0228 */ lw     $gp, 0x30($sp)
/* 022C */ lbu    $t8, 0x4A9($s3)
/* 0230 */ addiu  $s0, $s3, 0x688
/* 0234 */ lw     $at, GOT_ro($gp)
/* 0238 */ ori    $t1, $t8, 0x2A
/* 023C */ sb     $t1, 0x4A9($s3)
/* 0240 */ lwc1   $f4, %lo(ro_178)($at)
/* 0244 */ lw     $t2, GOT_gDLL_objcollide($gp)
/* 0248 */ lui    $a2, 0x4
/* 024C */ swc1   $f4, 0x528($s3)
/* 0250 */ lw     $t2, 0x0($t2)
/* 0254 */ ori    $a2, $a2, 0x7
/* 0258 */ or     $a0, $s0, $zero
/* 025C */ lw     $t3, 0x0($t2)
/* 0260 */ or     $a1, $zero, $zero
/* 0264 */ addiu  $a3, $zero, 0x1
/* 0268 */ lw     $t9, 0x4($t3)  # gDLL_objcollide[0]
/* 026C */ jalr   $t9
/* 0270 */ nop
/* 0274 */ lw     $gp, 0x30($sp)
/* 0278 */ addiu  $t4, $zero, 0x9
/* 027C */ sw     $t4, 0x10($sp)
/* 0280 */ lw     $t5, GOT_gDLL_objcollide($gp)
/* 0284 */ lw     $a2, GOT_data($gp)
/* 0288 */ lw     $a3, GOT_data($gp)
/* 028C */ lw     $t5, 0x0($t5)
/* 0290 */ or     $a0, $s0, $zero
/* 0294 */ addiu  $a1, $zero, 0x2
/* 0298 */ lw     $t6, 0x0($t5)
/* 029C */ addiu  $a2, $a2, %lo(data_64)
/* 02A0 */ addiu  $a3, $a3, %lo(data_7C)
/* 02A4 */ lw     $t9, 0x8($t6)  # gDLL_objcollide[1]
/* 02A8 */ jalr   $t9
/* 02AC */ nop
/* 02B0 */ lw     $gp, 0x30($sp)
/* 02B4 */ lw     $a0, 0x60($sp)
/* 02B8 */ or     $a1, $s0, $zero
/* 02BC */ lw     $t0, GOT_gDLL_objcollide($gp)
/* 02C0 */ lw     $t0, 0x0($t0)
/* 02C4 */ lw     $t7, 0x0($t0)
/* 02C8 */ lw     $t9, 0x20($t7)  # gDLL_objcollide[7]
/* 02CC */ jalr   $t9
/* 02D0 */ nop
/* 02D4 */ lw     $gp, 0x30($sp)
/* 02D8 */ lw     $t8, 0x0($s1)
/* 02DC */ lw     $t9, GOT_bitTableGet($gp)
/* 02E0 */ lh     $a0, 0x4($t8)
/* 02E4 */ jalr   $t9
/* 02E8 */ nop
/* 02EC */ beqz   $v0, .L338
/* 02F0 */ lw     $gp, 0x30($sp)
/* 02F4 */ blez   $s4, .L338
/* 02F8 */ sll    $s0, $s2, 4
/* 02FC */ lbu    $t1, 0x524($s3)
.L300:
/* 0300 */ addiu  $s0, $s0, 0x10
/* 0304 */ addiu  $s2, $s2, 0x1
/* 0308 */ addiu  $t2, $t1, 0x1
/* 030C */ sb     $t2, 0x524($s3)
/* 0310 */ lw     $t3, 0x0($s1)
/* 0314 */ lw     $t9, GOT_bitTableGet($gp)
/* 0318 */ addu   $t4, $t3, $s0
/* 031C */ jalr   $t9
/* 0320 */ lh     $a0, 0x4($t4)
/* 0324 */ beqz   $v0, .L338
/* 0328 */ lw     $gp, 0x30($sp)
/* 032C */ slt    $at, $s2, $s4
/* 0330 */ bnel   $at, $zero, .L300
/* 0334 */ lbu    $t1, 0x524($s3)
.L338:
/* 0338 */ lw     $ra, 0x34($sp)
/* 033C */ lw     $s0, 0x1C($sp)
/* 0340 */ lw     $s1, 0x20($sp)
/* 0344 */ lw     $s2, 0x24($sp)
/* 0348 */ lw     $s3, 0x28($sp)
/* 034C */ lw     $s4, 0x2C($sp)
/* 0350 */ jr     $ra
/* 0354 */ addiu  $sp, $sp, 0x60

# export 1
glabel DBPointMum_control
/* 0358 */ lui    $gp, 0x0
/* 035C */ ori    $gp, $gp, 0x0
/* 0360 */ nop
/* 0364 */ addiu  $sp, $sp, -0x28
/* 0368 */ sw     $s0, 0x14($sp)
/* 036C */ or     $s0, $a0, $zero
/* 0370 */ sw     $ra, 0x1C($sp)
/* 0374 */ sw     $gp, 0x18($sp)
/* 0378 */ lw     $t9, GOT_text($gp)
/* 037C */ lw     $t6, 0xB8($s0)
/* 0380 */ or     $a0, $s0, $zero
/* 0384 */ addiu  $t9, $t9, %lo(DBPointMum_updateSteps)
/* 0388 */ or     $a1, $zero, $zero
/* 038C */ jalr   $t9
/* 0390 */ sw     $t6, 0x24($sp)
/* 0394 */ lw     $gp, 0x18($sp)
/* 0398 */ lw     $a1, 0x24($sp)
/* 039C */ or     $a0, $s0, $zero
/* 03A0 */ lw     $t7, GOT_gDLL_objcollide($gp)
/* 03A4 */ addiu  $a1, $a1, 0x688
/* 03A8 */ sw     $a1, 0x20($sp)
/* 03AC */ lw     $t7, 0x0($t7)
/* 03B0 */ lw     $a2, GOT_D_8008C958($gp)
/* 03B4 */ lw     $t8, 0x0($t7)
/* 03B8 */ lw     $a2, 0x0($a2)
/* 03BC */ lw     $t9, 0x10($t8)  # gDLL_objcollide[3]
/* 03C0 */ jalr   $t9
/* 03C4 */ nop
/* 03C8 */ lw     $gp, 0x18($sp)
/* 03CC */ or     $a0, $s0, $zero
/* 03D0 */ lw     $a1, 0x20($sp)
/* 03D4 */ lw     $t0, GOT_gDLL_objcollide($gp)
/* 03D8 */ lw     $t0, 0x0($t0)
/* 03DC */ lw     $t1, 0x0($t0)
/* 03E0 */ lw     $t9, 0x14($t1)  # gDLL_objcollide[4]
/* 03E4 */ jalr   $t9
/* 03E8 */ nop
/* 03EC */ lw     $gp, 0x18($sp)
/* 03F0 */ or     $a0, $s0, $zero
/* 03F4 */ lw     $a1, 0x20($sp)
/* 03F8 */ lw     $t2, GOT_gDLL_objcollide($gp)
/* 03FC */ lw     $a2, GOT_D_8008C958($gp)
/* 0400 */ lw     $t2, 0x0($t2)
/* 0404 */ lw     $a2, 0x0($a2)
/* 0408 */ lw     $t3, 0x0($t2)
/* 040C */ lw     $t9, 0x18($t3)  # gDLL_objcollide[5]
/* 0410 */ jalr   $t9
/* 0414 */ nop
/* 0418 */ lw     $gp, 0x18($sp)
/* 041C */ lw     $ra, 0x1C($sp)
/* 0420 */ lw     $s0, 0x14($sp)
/* 0424 */ addiu  $sp, $sp, 0x28
/* 0428 */ jr     $ra
/* 042C */ nop

# export 2
glabel DBPointMum_update
/* 0430 */ sw     $a0, 0x0($sp)
/* 0434 */ jr     $ra
/* 0438 */ nop

# export 3
glabel DBPointMum_print
/* 043C */ lui    $gp, 0x0
/* 0440 */ ori    $gp, $gp, 0x0
/* 0444 */ nop
/* 0448 */ addiu  $sp, $sp, -0x70
/* 044C */ sw     $s1, 0x20($sp)
/* 0450 */ or     $s1, $a0, $zero
/* 0454 */ sw     $ra, 0x44($sp)
/* 0458 */ sw     $fp, 0x40($sp)
/* 045C */ sw     $gp, 0x3C($sp)
/* 0460 */ sw     $s7, 0x38($sp)
/* 0464 */ sw     $s6, 0x34($sp)
/* 0468 */ sw     $s5, 0x30($sp)
/* 046C */ sw     $s4, 0x2C($sp)
/* 0470 */ sw     $s3, 0x28($sp)
/* 0474 */ sw     $s2, 0x24($sp)
/* 0478 */ sw     $s0, 0x1C($sp)
/* 047C */ lw     $at, GOT_ro($gp)
/* 0480 */ lb     $t6, 0x87($sp)
/* 0484 */ lw     $s0, 0xB8($s1)
/* 0488 */ lwc1   $f4, %lo(ro_17C)($at)
/* 048C */ lw     $t7, 0x80($sp)
/* 0490 */ beqz   $t6, .L584
/* 0494 */ swc1   $f4, 0x5C($sp)
/* 0498 */ lw     $t9, GOT_objDrawModel($gp)
/* 049C */ lui    $at, 0x3F80
/* 04A0 */ mtc1   $at, $f6
/* 04A4 */ or     $a0, $s1, $zero
/* 04A8 */ sw     $t7, 0x10($sp)
/* 04AC */ jalr   $t9
/* 04B0 */ swc1   $f6, 0x14($sp)
/* 04B4 */ lw     $gp, 0x3C($sp)
/* 04B8 */ or     $a0, $s1, $zero
/* 04BC */ or     $a1, $s0, $zero
/* 04C0 */ lw     $t8, GOT_D_8008CA24($gp)
/* 04C4 */ or     $a2, $zero, $zero
/* 04C8 */ lw     $t8, 0x4($t8)
/* 04CC */ lw     $t9, 0x0($t8)
/* 04D0 */ lw     $t9, 0x10($t9)
/* 04D4 */ jalr   $t9
/* 04D8 */ nop
/* 04DC */ lw     $t0, 0x51C($s0)
/* 04E0 */ lw     $gp, 0x3C($sp)
/* 04E4 */ or     $s0, $zero, $zero
/* 04E8 */ beqz   $t0, .L584
/* 04EC */ sw     $t0, 0x4C($sp)
/* 04F0 */ lui    $s6, 0x21
/* 04F4 */ ori    $s6, $s6, 0x1
/* 04F8 */ addiu  $fp, $zero, 0x4
/* 04FC */ lw     $s7, GOT_gDLL_partfx($gp)
/* 0500 */ addiu  $s5, $sp, 0x54
/* 0504 */ addiu  $s4, $sp, 0x68
/* 0508 */ addiu  $s3, $sp, 0x64
/* 050C */ addiu  $s2, $sp, 0x60
/* 0510 */ lw     $t4, 0x4C($sp)
.L514:
/* 0514 */ addiu  $t2, $zero, 0x1
/* 0518 */ sllv   $t3, $t2, $s0
/* 051C */ and    $t5, $t3, $t4
/* 0520 */ beqz   $t5, .L578
/* 0524 */ or     $a0, $s1, $zero
/* 0528 */ lw     $t9, GOT_objGetAttachPoint($gp)
/* 052C */ addiu  $a1, $s0, 0x2
/* 0530 */ or     $a2, $s2, $zero
/* 0534 */ or     $a3, $s3, $zero
/* 0538 */ sw     $s4, 0x10($sp)
/* 053C */ jalr   $t9
/* 0540 */ sw     $zero, 0x14($sp)
/* 0544 */ lw     $t7, 0x0($s7)
/* 0548 */ addiu  $t6, $zero, -0x1
/* 054C */ sw     $t6, 0x10($sp)
/* 0550 */ sw     $zero, 0x14($sp)
/* 0554 */ lw     $t8, 0x0($t7)
/* 0558 */ lw     $gp, 0x3C($sp)
/* 055C */ or     $a0, $s1, $zero
/* 0560 */ lw     $t9, 0x8($t8)  # gDLL_partfx[1]
/* 0564 */ addiu  $a1, $zero, 0x676
/* 0568 */ or     $a2, $s5, $zero
/* 056C */ jalr   $t9
/* 0570 */ or     $a3, $s6, $zero
/* 0574 */ lw     $gp, 0x3C($sp)
.L578:
/* 0578 */ addiu  $s0, $s0, 0x1
/* 057C */ bnel   $s0, $fp, .L514
/* 0580 */ lw     $t4, 0x4C($sp)
.L584:
/* 0584 */ lw     $ra, 0x44($sp)
/* 0588 */ lw     $s0, 0x1C($sp)
/* 058C */ lw     $s1, 0x20($sp)
/* 0590 */ lw     $s2, 0x24($sp)
/* 0594 */ lw     $s3, 0x28($sp)
/* 0598 */ lw     $s4, 0x2C($sp)
/* 059C */ lw     $s5, 0x30($sp)
/* 05A0 */ lw     $s6, 0x34($sp)
/* 05A4 */ lw     $s7, 0x38($sp)
/* 05A8 */ lw     $fp, 0x40($sp)
/* 05AC */ jr     $ra
/* 05B0 */ addiu  $sp, $sp, 0x70

# export 4
glabel DBPointMum_free
/* 05B4 */ lui    $gp, 0x0
/* 05B8 */ ori    $gp, $gp, 0x0
/* 05BC */ nop
/* 05C0 */ addiu  $sp, $sp, -0x20
/* 05C4 */ sw     $ra, 0x1C($sp)
/* 05C8 */ sw     $gp, 0x18($sp)
/* 05CC */ sw     $a0, 0x20($sp)
/* 05D0 */ sw     $a1, 0x24($sp)
/* 05D4 */ lw     $t9, GOT_menuUnset($gp)
/* 05D8 */ addiu  $a0, $zero, 0x35
/* 05DC */ jalr   $t9
/* 05E0 */ nop
/* 05E4 */ lw     $gp, 0x18($sp)
/* 05E8 */ lw     $ra, 0x1C($sp)
/* 05EC */ addiu  $sp, $sp, 0x20
/* 05F0 */ jr     $ra
/* 05F4 */ nop

# export 5
glabel DBPointMum_getModelFlags
/* 05F8 */ sw     $a0, 0x0($sp)
/* 05FC */ addiu  $v0, $zero, 0xC9
/* 0600 */ jr     $ra
/* 0604 */ nop

# export 6
glabel DBPointMum_getStateSize
/* 0608 */ sw     $a0, 0x0($sp)
/* 060C */ sw     $a1, 0x4($sp)
/* 0610 */ addiu  $v0, $zero, 0x920
/* 0614 */ jr     $ra
/* 0618 */ nop

# sequence callback; ends or goes on by the bit or the function of the current step
glabel DBPointMum_seqCallback
/* 061C */ lui    $gp, 0x0
/* 0620 */ ori    $gp, $gp, 0x0
/* 0624 */ nop
/* 0628 */ addiu  $sp, $sp, -0x30
/* 062C */ sw     $ra, 0x24($sp)
/* 0630 */ sw     $gp, 0x20($sp)
/* 0634 */ sw     $a1, 0x34($sp)
/* 0638 */ sw     $a2, 0x38($sp)
/* 063C */ sw     $a3, 0x3C($sp)
/* 0640 */ lw     $t7, GOT_D_8008CA24($gp)
/* 0644 */ lw     $a2, 0xB8($a0)
/* 0648 */ addiu  $t6, $zero, 0x1
/* 064C */ lw     $t7, 0x4($t7)
/* 0650 */ sw     $t6, 0x10($sp)
/* 0654 */ sw     $a0, 0x30($sp)
/* 0658 */ sw     $a2, 0x28($sp)
/* 065C */ lw     $t8, 0x0($t7)
/* 0660 */ lw     $a1, 0x38($sp)
/* 0664 */ addiu  $a3, $zero, 0x1
/* 0668 */ lw     $t9, 0x14($t8)
/* 066C */ jalr   $t9
/* 0670 */ nop
/* 0674 */ lw     $gp, 0x20($sp)
/* 0678 */ beqz   $v0, .L688
/* 067C */ lw     $a2, 0x28($sp)
/* 0680 */ b      .L710
/* 0684 */ addiu  $v0, $zero, 0x1
.L688:
/* 0688 */ lw     $t2, GOT_bss($gp)
/* 068C */ lbu    $t0, 0x524($a2)
/* 0690 */ lw     $t2, %lo(bss_0)($t2)
/* 0694 */ sll    $t1, $t0, 4
/* 0698 */ addu   $v1, $t1, $t2
/* 069C */ lw     $t3, 0x0($v1)
/* 06A0 */ andi   $t4, $t3, 0x80
/* 06A4 */ beql   $t4, $zero, .L6B8
/* 06A8 */ lh     $a0, 0x4($v1)
/* 06AC */ b      .L710
/* 06B0 */ or     $v0, $zero, $zero
/* 06B4 */ lh     $a0, 0x4($v1)
.L6B8:
/* 06B8 */ addiu  $at, $zero, -0x1
/* 06BC */ beql   $a0, $at, .L6EC
/* 06C0 */ lw     $v0, 0xC($v1)
/* 06C4 */ lw     $t9, GOT_bitTableGet($gp)
/* 06C8 */ sw     $v1, 0x2C($sp)
/* 06CC */ jalr   $t9
/* 06D0 */ nop
/* 06D4 */ lw     $gp, 0x20($sp)
/* 06D8 */ beqz   $v0, .L6E8
/* 06DC */ lw     $v1, 0x2C($sp)
/* 06E0 */ b      .L710
/* 06E4 */ addiu  $v0, $zero, 0x4
.L6E8:
/* 06E8 */ lw     $v0, 0xC($v1)
.L6EC:
/* 06EC */ lw     $a0, 0x30($sp)
/* 06F0 */ lw     $a1, 0x38($sp)
/* 06F4 */ beqz   $v0, .L70C
/* 06F8 */ or     $a2, $zero, $zero
/* 06FC */ jalr   $v0
/* 0700 */ or     $t9, $v0, $zero
/* 0704 */ b      .L710
/* 0708 */ lw     $gp, 0x20($sp)
.L70C:
/* 070C */ or     $v0, $zero, $zero
.L710:
/* 0710 */ lw     $ra, 0x24($sp)
/* 0714 */ addiu  $sp, $sp, 0x30
/* 0718 */ jr     $ra
/* 071C */ nop

# runs the step list: bit, function and sequences of the current step, A button and item 0x86D
glabel DBPointMum_updateSteps
/* 0720 */ lui    $gp, 0x0
/* 0724 */ ori    $gp, $gp, 0x0
/* 0728 */ nop
/* 072C */ addiu  $sp, $sp, -0x38
/* 0730 */ sw     $ra, 0x24($sp)
/* 0734 */ sw     $gp, 0x20($sp)
/* 0738 */ sw     $s1, 0x1C($sp)
/* 073C */ sw     $s0, 0x18($sp)
/* 0740 */ sw     $a0, 0x38($sp)
/* 0744 */ sw     $a1, 0x3C($sp)
/* 0748 */ lw     $t6, 0x38($sp)
/* 074C */ or     $a2, $zero, $zero
/* 0750 */ lw     $s1, 0xB8($t6)
/* 0754 */ lbu    $t7, 0x499($s1)
/* 0758 */ beqz   $t7, .L768
/* 075C */ nop
/* 0760 */ b      .LAB8
/* 0764 */ or     $v0, $zero, $zero
.L768:
/* 0768 */ lw     $t0, GOT_bss($gp)
/* 076C */ lbu    $t8, 0x524($s1)
/* 0770 */ addiu  $at, $zero, -0x1
/* 0774 */ lw     $t0, %lo(bss_0)($t0)
/* 0778 */ sll    $t9, $t8, 4
/* 077C */ addu   $s0, $t9, $t0
/* 0780 */ lh     $a0, 0x4($s0)
/* 0784 */ beql   $a0, $at, .L7D0
/* 0788 */ lw     $v0, 0xC($s0)
/* 078C */ lw     $t9, GOT_bitTableGet($gp)
/* 0790 */ sw     $a2, 0x28($sp)
/* 0794 */ jalr   $t9
/* 0798 */ nop
/* 079C */ lw     $gp, 0x20($sp)
/* 07A0 */ beqz   $v0, .L7CC
/* 07A4 */ lw     $a2, 0x28($sp)
/* 07A8 */ lbu    $t1, 0x524($s1)
/* 07AC */ lw     $t5, GOT_bss($gp)
/* 07B0 */ addiu  $a2, $zero, 0x1
/* 07B4 */ addiu  $t2, $t1, 0x1
/* 07B8 */ sb     $t2, 0x524($s1)
/* 07BC */ lw     $t5, %lo(bss_0)($t5)
/* 07C0 */ andi   $t3, $t2, 0xFF
/* 07C4 */ sll    $t4, $t3, 4
/* 07C8 */ addu   $s0, $t4, $t5
.L7CC:
/* 07CC */ lw     $v0, 0xC($s0)
.L7D0:
/* 07D0 */ lw     $a0, 0x38($sp)
/* 07D4 */ or     $a1, $zero, $zero
/* 07D8 */ beql   $v0, $zero, .L800
/* 07DC */ lw     $t8, 0x38($sp)
/* 07E0 */ jalr   $v0
/* 07E4 */ or     $t9, $v0, $zero
/* 07E8 */ beqz   $v0, .L7FC
/* 07EC */ lw     $gp, 0x20($sp)
/* 07F0 */ lbu    $t6, 0x524($s1)
/* 07F4 */ addiu  $t7, $t6, 0x1
/* 07F8 */ sb     $t7, 0x524($s1)
.L7FC:
/* 07FC */ lw     $t8, 0x38($sp)
.L800:
/* 0800 */ lw     $v0, 0x0($s0)
/* 0804 */ lbu    $t9, 0xAF($t8)
/* 0808 */ andi   $t1, $v0, 0x2
/* 080C */ andi   $t2, $v0, 0x40
/* 0810 */ andi   $t0, $t9, 0x1
/* 0814 */ bnez   $t0, .L824
/* 0818 */ nop
/* 081C */ beqz   $t1, .L9B8
/* 0820 */ nop
.L824:
/* 0824 */ beql   $t2, $zero, .L84C
/* 0828 */ andi   $t3, $v0, 0x2
/* 082C */ lw     $t9, GOT_bitTableSet($gp)
/* 0830 */ lh     $a0, 0x4($s0)
/* 0834 */ addiu  $a1, $zero, 0x1
/* 0838 */ jalr   $t9
/* 083C */ nop
/* 0840 */ lw     $gp, 0x20($sp)
/* 0844 */ lw     $v0, 0x0($s0)
/* 0848 */ andi   $t3, $v0, 0x2
.L84C:
/* 084C */ bnel   $t3, $zero, .L874
/* 0850 */ andi   $t4, $v0, 0x20
/* 0854 */ lw     $t9, GOT_joyMaskButtons($gp)
/* 0858 */ or     $a0, $zero, $zero
/* 085C */ ori    $a1, $zero, 0x8000
/* 0860 */ jalr   $t9
/* 0864 */ nop
/* 0868 */ lw     $gp, 0x20($sp)
/* 086C */ lw     $v0, 0x0($s0)
/* 0870 */ andi   $t4, $v0, 0x20
.L874:
/* 0874 */ beql   $t4, $zero, .L900
/* 0878 */ lh     $a0, 0x6($s0)
/* 087C */ lw     $t5, GOT_gDLL_hud($gp)
/* 0880 */ addiu  $a0, $zero, 0x86D
/* 0884 */ lw     $t5, 0x0($t5)
/* 0888 */ lw     $t6, 0x0($t5)
/* 088C */ lw     $t9, 0x20($t6)  # gDLL_hud[7]
/* 0890 */ jalr   $t9
/* 0894 */ nop
/* 0898 */ beqz   $v0, .L8FC
/* 089C */ lw     $gp, 0x20($sp)
/* 08A0 */ lw     $t7, GOT_gDLL_animseq($gp)
/* 08A4 */ lh     $a0, 0x8($s0)
/* 08A8 */ lw     $a1, 0x38($sp)
/* 08AC */ lw     $t7, 0x0($t7)
/* 08B0 */ addiu  $a2, $zero, -0x1
/* 08B4 */ lw     $t8, 0x0($t7)
/* 08B8 */ lw     $t9, 0x48($t8)  # gDLL_animseq[17]
/* 08BC */ jalr   $t9
/* 08C0 */ nop
/* 08C4 */ lw     $gp, 0x20($sp)
/* 08C8 */ lh     $a0, 0x4($s0)
/* 08CC */ addiu  $a1, $zero, 0x1
/* 08D0 */ lw     $t9, GOT_bitTableSet($gp)
/* 08D4 */ jalr   $t9
/* 08D8 */ nop
/* 08DC */ lw     $gp, 0x20($sp)
/* 08E0 */ addiu  $a0, $zero, 0x86D
/* 08E4 */ or     $a1, $zero, $zero
/* 08E8 */ lw     $t9, GOT_bitTableSet($gp)
/* 08EC */ jalr   $t9
/* 08F0 */ nop
/* 08F4 */ b      .L9B8
/* 08F8 */ lw     $gp, 0x20($sp)
.L8FC:
/* 08FC */ lh     $a0, 0x6($s0)
.L900:
/* 0900 */ addiu  $at, $zero, -0x1
/* 0904 */ beql   $a0, $at, .L964
/* 0908 */ lh     $a0, 0x8($s0)
/* 090C */ lw     $t0, 0x0($s0)
/* 0910 */ lw     $t2, 0x38($sp)
/* 0914 */ andi   $t1, $t0, 0x1
/* 0918 */ bnez   $t1, .L930
/* 091C */ nop
/* 0920 */ lbu    $t3, 0xAF($t2)
/* 0924 */ andi   $t4, $t3, 0x1
/* 0928 */ beql   $t4, $zero, .L958
/* 092C */ addiu  $t7, $zero, -0x1
.L930:
/* 0930 */ lw     $t5, GOT_gDLL_animseq($gp)
/* 0934 */ lw     $a1, 0x38($sp)
/* 0938 */ addiu  $a2, $zero, -0x1
/* 093C */ lw     $t5, 0x0($t5)
/* 0940 */ lw     $t6, 0x0($t5)
/* 0944 */ lw     $t9, 0x48($t6)  # gDLL_animseq[17]
/* 0948 */ jalr   $t9
/* 094C */ nop
/* 0950 */ lw     $gp, 0x20($sp)
/* 0954 */ addiu  $t7, $zero, -0x1
.L958:
/* 0958 */ b      .L9B8
/* 095C */ sh     $t7, 0x6($s0)
/* 0960 */ lh     $a0, 0x8($s0)
.L964:
/* 0964 */ addiu  $at, $zero, -0x1
/* 0968 */ beq    $a0, $at, .L9B8
/* 096C */ nop
/* 0970 */ lw     $t8, 0x0($s0)
/* 0974 */ lw     $t1, 0x38($sp)
/* 0978 */ andi   $t0, $t8, 0x1
/* 097C */ bnez   $t0, .L994
/* 0980 */ nop
/* 0984 */ lbu    $t2, 0xAF($t1)
/* 0988 */ andi   $t3, $t2, 0x1
/* 098C */ beqz   $t3, .L9B8
/* 0990 */ nop
.L994:
/* 0994 */ lw     $t4, GOT_gDLL_animseq($gp)
/* 0998 */ lw     $a1, 0x38($sp)
/* 099C */ addiu  $a2, $zero, -0x1
/* 09A0 */ lw     $t4, 0x0($t4)
/* 09A4 */ lw     $t5, 0x0($t4)
/* 09A8 */ lw     $t9, 0x48($t5)  # gDLL_animseq[17]
/* 09AC */ jalr   $t9
/* 09B0 */ nop
/* 09B4 */ lw     $gp, 0x20($sp)
.L9B8:
/* 09B8 */ lw     $t9, GOT_mathRnd($gp)
/* 09BC */ or     $a0, $zero, $zero
/* 09C0 */ addiu  $a1, $zero, 0xC8
/* 09C4 */ jalr   $t9
/* 09C8 */ nop
/* 09CC */ bnez   $v0, .LA14
/* 09D0 */ lw     $gp, 0x20($sp)
/* 09D4 */ lw     $t9, GOT_mathRnd($gp)
/* 09D8 */ or     $a0, $zero, $zero
/* 09DC */ addiu  $a1, $zero, 0x2
/* 09E0 */ jalr   $t9
/* 09E4 */ nop
/* 09E8 */ lw     $gp, 0x20($sp)
/* 09EC */ sll    $t6, $v0, 2
/* 09F0 */ lw     $a0, 0x38($sp)
/* 09F4 */ lw     $t7, GOT_data($gp)
/* 09F8 */ lw     $t9, GOT_objStartJawSoundFrom($gp)
/* 09FC */ addiu  $a1, $s1, 0x4B8
/* 0A00 */ addiu  $t7, $t7, %lo(data_10)
/* 0A04 */ addu   $a2, $t6, $t7
/* 0A08 */ jalr   $t9
/* 0A0C */ or     $a3, $zero, $zero
/* 0A10 */ lw     $gp, 0x20($sp)
.LA14:
/* 0A14 */ lw     $t9, GOT_objUpdateJawSound($gp)
/* 0A18 */ lw     $a0, 0x38($sp)
/* 0A1C */ addiu  $a1, $s1, 0x4B8
/* 0A20 */ jalr   $t9
/* 0A24 */ nop
/* 0A28 */ lw     $gp, 0x20($sp)
/* 0A2C */ lw     $a0, 0x38($sp)
/* 0A30 */ addiu  $a1, $s1, 0x4DC
/* 0A34 */ lw     $t9, GOT_objBlinkEyes($gp)
/* 0A38 */ jalr   $t9
/* 0A3C */ nop
/* 0A40 */ lw     $gp, 0x20($sp)
/* 0A44 */ lw     $a0, 0x38($sp)
/* 0A48 */ addiu  $a1, $s1, 0x500
/* 0A4C */ lw     $t9, GOT_text($gp)
/* 0A50 */ addiu  $t9, $t9, %lo(DBPointMum_playAnimSounds)
/* 0A54 */ jalr   $t9
/* 0A58 */ nop
/* 0A5C */ lw     $gp, 0x20($sp)
/* 0A60 */ sw     $v0, 0x51C($s1)
/* 0A64 */ lw     $t8, 0x0($s0)
/* 0A68 */ addiu  $t2, $zero, 0x7
/* 0A6C */ addiu  $t1, $zero, 0x7
/* 0A70 */ andi   $t0, $t8, 0x1
/* 0A74 */ beqz   $t0, .LA84
/* 0A78 */ andi   $t3, $t2, 0xFF
/* 0A7C */ b      .LA90
/* 0A80 */ sb     $t1, 0x498($s1)
.LA84:
/* 0A84 */ beqz   $t3, .LA90
/* 0A88 */ sb     $t2, 0x498($s1)
/* 0A8C */ sb     $zero, 0x498($s1)
.LA90:
/* 0A90 */ lw     $t4, GOT_D_8008CA24($gp)
/* 0A94 */ lw     $a0, 0x38($sp)
/* 0A98 */ or     $a1, $s1, $zero
/* 0A9C */ lw     $t4, 0x4($t4)
/* 0AA0 */ lw     $t5, 0x0($t4)
/* 0AA4 */ lw     $t9, 0x4($t5)
/* 0AA8 */ jalr   $t9
/* 0AAC */ nop
/* 0AB0 */ lw     $gp, 0x20($sp)
/* 0AB4 */ or     $v0, $zero, $zero
.LAB8:
/* 0AB8 */ lw     $ra, 0x24($sp)
/* 0ABC */ lw     $s0, 0x18($sp)
/* 0AC0 */ lw     $s1, 0x1C($sp)
/* 0AC4 */ jr     $ra
/* 0AC8 */ addiu  $sp, $sp, 0x38

# set as a callback; flag 4 if player, sidekick or object of group 4 is within 200, else 8
glabel DBPointMum_isAnyoneNear
/* 0ACC */ lui    $gp, 0x0
/* 0AD0 */ ori    $gp, $gp, 0x0
/* 0AD4 */ nop
/* 0AD8 */ addiu  $sp, $sp, -0x60
/* 0ADC */ sw     $s4, 0x2C($sp)
/* 0AE0 */ sw     $s3, 0x28($sp)
/* 0AE4 */ or     $s3, $a0, $zero
/* 0AE8 */ or     $s4, $a1, $zero
/* 0AEC */ sw     $ra, 0x34($sp)
/* 0AF0 */ sw     $gp, 0x30($sp)
/* 0AF4 */ sw     $s2, 0x24($sp)
/* 0AF8 */ sw     $s1, 0x20($sp)
/* 0AFC */ sw     $s0, 0x1C($sp)
/* 0B00 */ sdc1   $f20, 0x10($sp)
/* 0B04 */ sw     $a2, 0x68($sp)
/* 0B08 */ lui    $at, 0x4396
/* 0B0C */ mtc1   $at, $f4
/* 0B10 */ beqz   $s4, .LBE0
/* 0B14 */ swc1   $f4, 0x50($sp)
/* 0B18 */ lw     $t9, GOT_objGetPlayer($gp)
/* 0B1C */ jalr   $t9
/* 0B20 */ nop
/* 0B24 */ lw     $gp, 0x30($sp)
/* 0B28 */ sw     $v0, 0x54($sp)
/* 0B2C */ lw     $t9, GOT_objGetSidekick($gp)
/* 0B30 */ jalr   $t9
/* 0B34 */ nop
/* 0B38 */ lw     $gp, 0x30($sp)
/* 0B3C */ sw     $v0, 0x58($sp)
/* 0B40 */ addiu  $a0, $zero, 0x4
/* 0B44 */ lw     $t9, GOT_objFindNearestInGroup($gp)
/* 0B48 */ or     $a1, $s3, $zero
/* 0B4C */ addiu  $a2, $sp, 0x50
/* 0B50 */ jalr   $t9
/* 0B54 */ nop
/* 0B58 */ lui    $at, 0x4348
/* 0B5C */ mtc1   $at, $f20
/* 0B60 */ lw     $gp, 0x30($sp)
/* 0B64 */ sw     $v0, 0x5C($sp)
/* 0B68 */ or     $s1, $zero, $zero
/* 0B6C */ addiu  $s0, $sp, 0x54
/* 0B70 */ addiu  $s2, $sp, 0x60
/* 0B74 */ lw     $v0, 0x0($s0)
.LB78:
/* 0B78 */ beql   $v0, $zero, .LBB4
/* 0B7C */ addiu  $s0, $s0, 0x4
/* 0B80 */ lw     $t9, GOT_vec3fDistance($gp)
/* 0B84 */ addiu  $a0, $s3, 0x18
/* 0B88 */ addiu  $a1, $v0, 0x18
/* 0B8C */ jalr   $t9
/* 0B90 */ nop
/* 0B94 */ c.lt.s $f0, $f20
/* 0B98 */ lw     $gp, 0x30($sp)
/* 0B9C */ or     $t6, $zero, $zero
/* 0BA0 */ bc1fl  .LBB0
/* 0BA4 */ or     $s1, $s1, $t6
/* 0BA8 */ addiu  $t6, $zero, 0x1
/* 0BAC */ or     $s1, $s1, $t6
.LBB0:
/* 0BB0 */ addiu  $s0, $s0, 0x4
.LBB4:
/* 0BB4 */ bnel   $s0, $s2, .LB78
/* 0BB8 */ lw     $v0, 0x0($s0)
/* 0BBC */ beql   $s1, $zero, .LBD8
/* 0BC0 */ lbu    $t9, 0x9D($s4)
/* 0BC4 */ lbu    $t7, 0x9D($s4)
/* 0BC8 */ ori    $t8, $t7, 0x4
/* 0BCC */ b      .LBE0
/* 0BD0 */ sb     $t8, 0x9D($s4)
/* 0BD4 */ lbu    $t9, 0x9D($s4)
.LBD8:
/* 0BD8 */ ori    $t0, $t9, 0x8
/* 0BDC */ sb     $t0, 0x9D($s4)
.LBE0:
/* 0BE0 */ or     $v0, $zero, $zero
/* 0BE4 */ lw     $ra, 0x34($sp)
/* 0BE8 */ ldc1   $f20, 0x10($sp)
/* 0BEC */ lw     $s0, 0x1C($sp)
/* 0BF0 */ lw     $s1, 0x20($sp)
/* 0BF4 */ lw     $s2, 0x24($sp)
/* 0BF8 */ lw     $s3, 0x28($sp)
/* 0BFC */ lw     $s4, 0x2C($sp)
/* 0C00 */ jr     $ra
/* 0C04 */ addiu  $sp, $sp, 0x60

# step function: animations 0xB-0x10, changes pose when the player comes within 250 or leaves
glabel DBPointMum_stepLieDown
/* 0C08 */ lui    $gp, 0x0
/* 0C0C */ ori    $gp, $gp, 0x0
/* 0C10 */ nop
/* 0C14 */ addiu  $sp, $sp, -0x48
/* 0C18 */ sw     $s1, 0x1C($sp)
/* 0C1C */ or     $s1, $a0, $zero
/* 0C20 */ sw     $ra, 0x24($sp)
/* 0C24 */ sw     $gp, 0x20($sp)
/* 0C28 */ sw     $s0, 0x18($sp)
/* 0C2C */ beqz   $a2, .LC68
/* 0C30 */ lw     $s0, 0xB8($s1)
/* 0C34 */ lw     $t9, GOT_objSetAnim($gp)
/* 0C38 */ or     $a0, $s1, $zero
/* 0C3C */ addiu  $a1, $zero, 0xD
/* 0C40 */ addiu  $a2, $zero, 0x0
/* 0C44 */ jalr   $t9
/* 0C48 */ or     $a3, $zero, $zero
/* 0C4C */ lw     $gp, 0x20($sp)
/* 0C50 */ or     $v0, $zero, $zero
/* 0C54 */ lw     $at, GOT_ro($gp)
/* 0C58 */ lwc1   $f4, %lo(ro_180)($at)
/* 0C5C */ sb     $zero, 0x91C($s0)
/* 0C60 */ b      .LF1C
/* 0C64 */ swc1   $f4, 0x528($s0)
.LC68:
/* 0C68 */ beqz   $a1, .LC78
/* 0C6C */ nop
/* 0C70 */ b      .LF1C
/* 0C74 */ or     $v0, $zero, $zero
.LC78:
/* 0C78 */ lw     $t9, GOT_objGetPlayer($gp)
/* 0C7C */ jalr   $t9
/* 0C80 */ nop
/* 0C84 */ lw     $gp, 0x20($sp)
/* 0C88 */ addiu  $a0, $s1, 0x18
/* 0C8C */ addiu  $a1, $v0, 0x18
/* 0C90 */ lw     $t9, GOT_vec3fDistance($gp)
/* 0C94 */ jalr   $t9
/* 0C98 */ nop
/* 0C9C */ lui    $at, 0x437A
/* 0CA0 */ mtc1   $at, $f6
/* 0CA4 */ lw     $gp, 0x20($sp)
/* 0CA8 */ c.lt.s $f0, $f6
/* 0CAC */ nop
/* 0CB0 */ bc1fl  .LD64
/* 0CB4 */ lbu    $v1, 0x91C($s0)
/* 0CB8 */ lbu    $v1, 0x91C($s0)
/* 0CBC */ beqz   $v1, .LE0C
/* 0CC0 */ nop
/* 0CC4 */ lh     $v0, 0xA0($s1)
/* 0CC8 */ addiu  $at, $zero, 0xB
/* 0CCC */ bnel   $v0, $at, .LD2C
/* 0CD0 */ addiu  $at, $zero, 0xC
/* 0CD4 */ lwc1   $f0, 0x528($s0)
/* 0CD8 */ mtc1   $zero, $f8
/* 0CDC */ or     $a0, $s1, $zero
/* 0CE0 */ c.lt.s $f0, $f8
/* 0CE4 */ nop
/* 0CE8 */ bc1fl  .LD1C
/* 0CEC */ neg.s  $f16, $f0
/* 0CF0 */ lw     $t9, GOT_objSetAnim($gp)
/* 0CF4 */ addiu  $a1, $zero, 0xD
/* 0CF8 */ addiu  $a2, $zero, 0x0
/* 0CFC */ jalr   $t9
/* 0D00 */ or     $a3, $zero, $zero
/* 0D04 */ lw     $gp, 0x20($sp)
/* 0D08 */ lw     $at, GOT_ro($gp)
/* 0D0C */ lwc1   $f10, %lo(ro_184)($at)
/* 0D10 */ b      .LD20
/* 0D14 */ swc1   $f10, 0x528($s0)
/* 0D18 */ neg.s  $f16, $f0
.LD1C:
/* 0D1C */ swc1   $f16, 0x528($s0)
.LD20:
/* 0D20 */ b      .LE0C
/* 0D24 */ lbu    $v1, 0x91C($s0)
/* 0D28 */ addiu  $at, $zero, 0xC
.LD2C:
/* 0D2C */ bne    $v0, $at, .LE0C
/* 0D30 */ or     $a0, $s1, $zero
/* 0D34 */ lw     $t9, GOT_objSetAnim($gp)
/* 0D38 */ addiu  $a1, $zero, 0xB
/* 0D3C */ lui    $a2, 0x3F80
/* 0D40 */ jalr   $t9
/* 0D44 */ or     $a3, $zero, $zero
/* 0D48 */ lw     $gp, 0x20($sp)
/* 0D4C */ lbu    $v1, 0x91C($s0)
/* 0D50 */ lw     $at, GOT_ro($gp)
/* 0D54 */ lwc1   $f18, %lo(ro_188)($at)
/* 0D58 */ b      .LE0C
/* 0D5C */ swc1   $f18, 0x528($s0)
/* 0D60 */ lbu    $v1, 0x91C($s0)
.LD64:
/* 0D64 */ beqz   $v1, .LE0C
/* 0D68 */ nop
/* 0D6C */ lh     $v0, 0xA0($s1)
/* 0D70 */ addiu  $at, $zero, 0xD
/* 0D74 */ or     $a0, $s1, $zero
/* 0D78 */ bnel   $v0, $at, .LDB0
/* 0D7C */ addiu  $at, $zero, 0xB
/* 0D80 */ lw     $t9, GOT_objSetAnim($gp)
/* 0D84 */ addiu  $a1, $zero, 0xB
/* 0D88 */ addiu  $a2, $zero, 0x0
/* 0D8C */ jalr   $t9
/* 0D90 */ or     $a3, $zero, $zero
/* 0D94 */ lw     $gp, 0x20($sp)
/* 0D98 */ lbu    $v1, 0x91C($s0)
/* 0D9C */ lw     $at, GOT_ro($gp)
/* 0DA0 */ lwc1   $f4, %lo(ro_18C)($at)
/* 0DA4 */ b      .LE0C
/* 0DA8 */ swc1   $f4, 0x528($s0)
/* 0DAC */ addiu  $at, $zero, 0xB
.LDB0:
/* 0DB0 */ bne    $v0, $at, .LE0C
/* 0DB4 */ nop
/* 0DB8 */ lwc1   $f0, 0x528($s0)
/* 0DBC */ mtc1   $zero, $f6
/* 0DC0 */ or     $a0, $s1, $zero
/* 0DC4 */ c.lt.s $f6, $f0
/* 0DC8 */ nop
/* 0DCC */ bc1fl  .LE04
/* 0DD0 */ neg.s  $f10, $f0
/* 0DD4 */ lw     $t9, GOT_objSetAnim($gp)
/* 0DD8 */ addiu  $a1, $zero, 0xC
/* 0DDC */ addiu  $a2, $zero, 0x0
/* 0DE0 */ jalr   $t9
/* 0DE4 */ or     $a3, $zero, $zero
/* 0DE8 */ lw     $gp, 0x20($sp)
/* 0DEC */ lbu    $v1, 0x91C($s0)
/* 0DF0 */ lw     $at, GOT_ro($gp)
/* 0DF4 */ lwc1   $f8, %lo(ro_190)($at)
/* 0DF8 */ b      .LE0C
/* 0DFC */ swc1   $f8, 0x528($s0)
/* 0E00 */ neg.s  $f10, $f0
.LE04:
/* 0E04 */ lbu    $v1, 0x91C($s0)
/* 0E08 */ swc1   $f10, 0x528($s0)
.LE0C:
/* 0E0C */ beqz   $v1, .LEC8
/* 0E10 */ nop
/* 0E14 */ lh     $v0, 0xA0($s1)
/* 0E18 */ addiu  $at, $zero, 0xD
/* 0E1C */ bnel   $v0, $at, .LE9C
/* 0E20 */ slti   $at, $v0, 0xE
/* 0E24 */ lw     $t9, GOT_mathRnd($gp)
/* 0E28 */ or     $a0, $zero, $zero
/* 0E2C */ addiu  $a1, $zero, 0x1
/* 0E30 */ jalr   $t9
/* 0E34 */ nop
/* 0E38 */ bnez   $v0, .LEC8
/* 0E3C */ lw     $gp, 0x20($sp)
/* 0E40 */ lw     $t9, GOT_mathRnd($gp)
/* 0E44 */ or     $a0, $zero, $zero
/* 0E48 */ addiu  $a1, $zero, 0x1
/* 0E4C */ jalr   $t9
/* 0E50 */ nop
/* 0E54 */ lw     $gp, 0x20($sp)
/* 0E58 */ sll    $t6, $v0, 3
/* 0E5C */ or     $a0, $s1, $zero
/* 0E60 */ lw     $t7, GOT_data($gp)
/* 0E64 */ lw     $t9, GOT_objSetAnim($gp)
/* 0E68 */ addiu  $a2, $zero, 0x0
/* 0E6C */ addiu  $t7, $t7, %lo(data_0)
/* 0E70 */ addu   $v1, $t6, $t7
/* 0E74 */ sw     $v1, 0x38($sp)
/* 0E78 */ lw     $a1, 0x0($v1)
/* 0E7C */ jalr   $t9
/* 0E80 */ or     $a3, $zero, $zero
/* 0E84 */ lw     $t8, 0x38($sp)
/* 0E88 */ lw     $gp, 0x20($sp)
/* 0E8C */ lwc1   $f16, 0x4($t8)
/* 0E90 */ b      .LEC8
/* 0E94 */ swc1   $f16, 0x528($s0)
/* 0E98 */ slti   $at, $v0, 0xE
.LE9C:
/* 0E9C */ bnez   $at, .LEC8
/* 0EA0 */ or     $a0, $s1, $zero
/* 0EA4 */ lw     $t9, GOT_objSetAnim($gp)
/* 0EA8 */ addiu  $a1, $zero, 0xD
/* 0EAC */ addiu  $a2, $zero, 0x0
/* 0EB0 */ jalr   $t9
/* 0EB4 */ or     $a3, $zero, $zero
/* 0EB8 */ lw     $gp, 0x20($sp)
/* 0EBC */ lw     $at, GOT_ro($gp)
/* 0EC0 */ lwc1   $f18, %lo(ro_194)($at)
/* 0EC4 */ swc1   $f18, 0x528($s0)
.LEC8:
/* 0EC8 */ lw     $t9, GOT_objAdvanceAnim($gp)
/* 0ECC */ lw     $a2, GOT_D_8008C958($gp)
/* 0ED0 */ or     $a0, $s1, $zero
/* 0ED4 */ lw     $a1, 0x528($s0)
/* 0ED8 */ addiu  $a3, $s0, 0x500
/* 0EDC */ jalr   $t9
/* 0EE0 */ lw     $a2, 0x0($a2)
/* 0EE4 */ lw     $gp, 0x20($sp)
/* 0EE8 */ sb     $v0, 0x91C($s0)
/* 0EEC */ or     $a0, $s1, $zero
/* 0EF0 */ lw     $t9, GOT_text($gp)
/* 0EF4 */ addiu  $a1, $sp, 0x44
/* 0EF8 */ addiu  $t9, $t9, %lo(DBPointMum_getHeightOffset)
/* 0EFC */ jalr   $t9
/* 0F00 */ nop
/* 0F04 */ lwc1   $f4, 0x10($s1)
/* 0F08 */ lwc1   $f6, 0x44($sp)
/* 0F0C */ lw     $gp, 0x20($sp)
/* 0F10 */ or     $v0, $zero, $zero
/* 0F14 */ add.s  $f8, $f4, $f6
/* 0F18 */ swc1   $f8, 0x10($s1)
.LF1C:
/* 0F1C */ lw     $ra, 0x24($sp)
/* 0F20 */ lw     $s0, 0x18($sp)
/* 0F24 */ lw     $s1, 0x1C($sp)
/* 0F28 */ jr     $ra
/* 0F2C */ addiu  $sp, $sp, 0x48

# step function: ends when bits 0x424 and 0x425 are set or 0x428 has counted 4
glabel DBPointMum_stepWaitForEggs
/* 0F30 */ lui    $gp, 0x0
/* 0F34 */ ori    $gp, $gp, 0x0
/* 0F38 */ nop
/* 0F3C */ addiu  $sp, $sp, -0x20
/* 0F40 */ sw     $ra, 0x1C($sp)
/* 0F44 */ sw     $gp, 0x18($sp)
/* 0F48 */ sw     $a0, 0x20($sp)
/* 0F4C */ sw     $a2, 0x28($sp)
/* 0F50 */ bnez   $a1, .L1050
/* 0F54 */ lw     $t6, 0x20($sp)
/* 0F58 */ lh     $t7, 0xA0($t6)
/* 0F5C */ addiu  $at, $zero, 0xD
/* 0F60 */ or     $a0, $t6, $zero
/* 0F64 */ beq    $t7, $at, .LF84
/* 0F68 */ nop
/* 0F6C */ lw     $t9, GOT_objSetAnim($gp)
/* 0F70 */ addiu  $a1, $zero, 0xD
/* 0F74 */ addiu  $a2, $zero, 0x0
/* 0F78 */ jalr   $t9
/* 0F7C */ or     $a3, $zero, $zero
/* 0F80 */ lw     $gp, 0x18($sp)
.LF84:
/* 0F84 */ lw     $t8, GOT_D_8008C950($gp)
/* 0F88 */ lui    $a1, 0x3B83
/* 0F8C */ ori    $a1, $a1, 0x126F
/* 0F90 */ lbu    $t8, 0x0($t8)
/* 0F94 */ lw     $a0, 0x20($sp)
/* 0F98 */ lui    $at, 0x4F80
/* 0F9C */ mtc1   $t8, $f4
/* 0FA0 */ bgez   $t8, .LFB4
/* 0FA4 */ cvt.s.w $f4, $f4
/* 0FA8 */ mtc1   $at, $f6
/* 0FAC */ nop
/* 0FB0 */ add.s  $f4, $f4, $f6
.LFB4:
/* 0FB4 */ lw     $t9, GOT_objAdvanceAnim($gp)
/* 0FB8 */ mfc1   $a2, $f4
/* 0FBC */ or     $a3, $zero, $zero
/* 0FC0 */ jalr   $t9
/* 0FC4 */ nop
/* 0FC8 */ lw     $gp, 0x18($sp)
/* 0FCC */ addiu  $a0, $zero, 0x424
/* 0FD0 */ lw     $t9, GOT_bitTableGet($gp)
/* 0FD4 */ jalr   $t9
/* 0FD8 */ nop
/* 0FDC */ beqz   $v0, .L1018
/* 0FE0 */ lw     $gp, 0x18($sp)
/* 0FE4 */ lw     $t9, GOT_bitTableGet($gp)
/* 0FE8 */ addiu  $a0, $zero, 0x425
/* 0FEC */ jalr   $t9
/* 0FF0 */ nop
/* 0FF4 */ beqz   $v0, .L1018
/* 0FF8 */ lw     $gp, 0x18($sp)
/* 0FFC */ lw     $t9, 0x20($sp)
/* 1000 */ addiu  $v0, $zero, 0x1
/* 1004 */ lw     $v1, 0xB8($t9)
/* 1008 */ lbu    $t0, 0x524($v1)
/* 100C */ addiu  $t1, $t0, 0x1
/* 1010 */ b      .L1054
/* 1014 */ sb     $t1, 0x524($v1)
.L1018:
/* 1018 */ lw     $t9, GOT_bitTableGet($gp)
/* 101C */ addiu  $a0, $zero, 0x428
/* 1020 */ jalr   $t9
/* 1024 */ nop
/* 1028 */ lw     $gp, 0x18($sp)
/* 102C */ addiu  $a0, $zero, 0x428
/* 1030 */ lw     $t9, GOT_bitTableGet($gp)
/* 1034 */ jalr   $t9
/* 1038 */ nop
/* 103C */ sltiu  $at, $v0, 0x4
/* 1040 */ bnez   $at, .L1050
/* 1044 */ lw     $gp, 0x18($sp)
/* 1048 */ b      .L1054
/* 104C */ addiu  $v0, $zero, 0x1
.L1050:
/* 1050 */ or     $v0, $zero, $zero
.L1054:
/* 1054 */ lw     $ra, 0x1C($sp)
/* 1058 */ addiu  $sp, $sp, 0x20
/* 105C */ jr     $ra
/* 1060 */ nop

# step function: walks a curve to the nearest DBbignest (0x339), then sets bit 0x41F
glabel DBPointMum_stepWalkToNest
/* 1064 */ lui    $gp, 0x0
/* 1068 */ ori    $gp, $gp, 0x0
/* 106C */ nop
/* 1070 */ addiu  $sp, $sp, -0x48
/* 1074 */ sw     $s0, 0x24($sp)
/* 1078 */ mtc1   $zero, $f0
/* 107C */ or     $s0, $a0, $zero
/* 1080 */ sw     $ra, 0x2C($sp)
/* 1084 */ sw     $gp, 0x28($sp)
/* 1088 */ lw     $at, GOT_ro($gp)
/* 108C */ swc1   $f0, 0x44($sp)
/* 1090 */ lwc1   $f4, %lo(ro_198)($at)
/* 1094 */ swc1   $f4, 0x40($sp)
/* 1098 */ beqz   $a1, .L10A8
/* 109C */ lw     $v1, 0xB8($s0)
/* 10A0 */ b      .L12F4
/* 10A4 */ or     $v0, $zero, $zero
.L10A8:
/* 10A8 */ beqz   $a2, .L10D0
/* 10AC */ or     $a0, $s0, $zero
/* 10B0 */ lw     $t9, GOT_objSetAnim($gp)
/* 10B4 */ mfc1   $a2, $f0
/* 10B8 */ addiu  $a1, $zero, 0xD
/* 10BC */ jalr   $t9
/* 10C0 */ or     $a3, $zero, $zero
/* 10C4 */ lw     $gp, 0x28($sp)
/* 10C8 */ b      .L12F4
/* 10CC */ or     $v0, $zero, $zero
.L10D0:
/* 10D0 */ lw     $at, GOT_ro($gp)
/* 10D4 */ swc1   $f0, 0x24($s0)
/* 10D8 */ swc1   $f0, 0x28($s0)
/* 10DC */ swc1   $f0, 0x2C($s0)
/* 10E0 */ lwc1   $f6, %lo(ro_19C)($at)
/* 10E4 */ addiu  $at, $zero, 0x1
/* 10E8 */ or     $a0, $s0, $zero
/* 10EC */ swc1   $f6, 0x44($sp)
/* 10F0 */ lh     $v0, 0xA0($s0)
/* 10F4 */ addiu  $a1, $v1, 0x530
/* 10F8 */ addiu  $a2, $v1, 0x638
/* 10FC */ beq    $v0, $at, .L1118
/* 1100 */ lui    $a3, 0x3E99
/* 1104 */ addiu  $at, $zero, 0x3
/* 1108 */ beq    $v0, $at, .L1184
/* 110C */ or     $a0, $s0, $zero
/* 1110 */ b      .L11CC
/* 1114 */ nop
.L1118:
/* 1118 */ lw     $t9, GOT_text($gp)
/* 111C */ addiu  $t6, $v1, 0x67C
/* 1120 */ addiu  $t7, $sp, 0x44
/* 1124 */ addiu  $t9, $t9, %lo(DBPointMum_walkOnPath)
/* 1128 */ sw     $t7, 0x18($sp)
/* 112C */ sw     $t6, 0x14($sp)
/* 1130 */ ori    $a3, $a3, 0x999A
/* 1134 */ sw     $zero, 0x10($sp)
/* 1138 */ jalr   $t9
/* 113C */ sw     $v1, 0x38($sp)
/* 1140 */ beqz   $v0, .L128C
/* 1144 */ lw     $gp, 0x28($sp)
/* 1148 */ lw     $t9, GOT_bitTableSet($gp)
/* 114C */ addiu  $a0, $zero, 0x41F
/* 1150 */ addiu  $a1, $zero, 0x1
/* 1154 */ jalr   $t9
/* 1158 */ nop
/* 115C */ lw     $gp, 0x28($sp)
/* 1160 */ or     $a0, $s0, $zero
/* 1164 */ addiu  $a1, $zero, 0x3
/* 1168 */ lw     $t9, GOT_objSetAnim($gp)
/* 116C */ addiu  $a2, $zero, 0x0
/* 1170 */ or     $a3, $zero, $zero
/* 1174 */ jalr   $t9
/* 1178 */ nop
/* 117C */ b      .L128C
/* 1180 */ lw     $gp, 0x28($sp)
.L1184:
/* 1184 */ lw     $t9, GOT_mathRnd($gp)
/* 1188 */ or     $a0, $zero, $zero
/* 118C */ addiu  $a1, $zero, 0x64
/* 1190 */ jalr   $t9
/* 1194 */ sw     $v1, 0x38($sp)
/* 1198 */ bnez   $v0, .L11BC
/* 119C */ lw     $gp, 0x28($sp)
/* 11A0 */ lw     $t9, GOT_objSetAnim($gp)
/* 11A4 */ or     $a0, $s0, $zero
/* 11A8 */ addiu  $a1, $zero, 0x1
/* 11AC */ addiu  $a2, $zero, 0x0
/* 11B0 */ jalr   $t9
/* 11B4 */ or     $a3, $zero, $zero
/* 11B8 */ lw     $gp, 0x28($sp)
.L11BC:
/* 11BC */ lw     $at, GOT_ro($gp)
/* 11C0 */ lwc1   $f8, %lo(ro_1A0)($at)
/* 11C4 */ b      .L128C
/* 11C8 */ swc1   $f8, 0x44($sp)
.L11CC:
/* 11CC */ lw     $t9, GOT_objFindNearestById($gp)
/* 11D0 */ addiu  $a1, $zero, 0x339
/* 11D4 */ addiu  $a2, $sp, 0x40
/* 11D8 */ jalr   $t9
/* 11DC */ sw     $v1, 0x38($sp)
/* 11E0 */ lw     $t8, 0x38($sp)
/* 11E4 */ lw     $gp, 0x28($sp)
/* 11E8 */ beqz   $v0, .L128C
/* 11EC */ sw     $v0, 0x52C($t8)
/* 11F0 */ lw     $t9, GOT_bcopy($gp)
/* 11F4 */ addiu  $a1, $t8, 0x638
/* 11F8 */ sw     $a1, 0x30($sp)
/* 11FC */ addiu  $a0, $s0, 0xC
/* 1200 */ jalr   $t9
/* 1204 */ addiu  $a2, $zero, 0xC
/* 1208 */ lw     $gp, 0x28($sp)
/* 120C */ lw     $a2, 0x30($sp)
/* 1210 */ or     $a0, $s0, $zero
/* 1214 */ lw     $t9, GOT_text($gp)
/* 1218 */ or     $a1, $zero, $zero
/* 121C */ addiu  $a3, $zero, 0x1
/* 1220 */ addiu  $t9, $t9, %lo(DBPointMum_findRoutePoint)
/* 1224 */ jalr   $t9
/* 1228 */ addiu  $a2, $a2, 0xC
/* 122C */ lw     $gp, 0x28($sp)
/* 1230 */ lui    $at, 0x3F00
/* 1234 */ mtc1   $at, $f10
/* 1238 */ lw     $t9, GOT_text($gp)
/* 123C */ lw     $a2, 0x30($sp)
/* 1240 */ or     $a0, $s0, $zero
/* 1244 */ addiu  $t9, $t9, %lo(DBPointMum_moveOnCurve)
/* 1248 */ or     $a1, $v0, $zero
/* 124C */ swc1   $f10, 0x10($sp)
/* 1250 */ jalr   $t9
/* 1254 */ addiu  $a3, $a2, 0x30
/* 1258 */ lw     $gp, 0x28($sp)
/* 125C */ or     $a0, $s0, $zero
/* 1260 */ addiu  $a1, $zero, 0x1
/* 1264 */ lw     $at, GOT_ro($gp)
/* 1268 */ addiu  $a2, $zero, 0x0
/* 126C */ or     $a3, $zero, $zero
/* 1270 */ lwc1   $f16, %lo(ro_1A4)($at)
/* 1274 */ swc1   $f16, 0x44($sp)
/* 1278 */ sw     $zero, 0xDC($s0)
/* 127C */ lw     $t9, GOT_objSetAnim($gp)
/* 1280 */ jalr   $t9
/* 1284 */ nop
/* 1288 */ lw     $gp, 0x28($sp)
.L128C:
/* 128C */ lw     $t9, GOT_D_8008C950($gp)
/* 1290 */ or     $a0, $s0, $zero
/* 1294 */ lw     $a1, 0x44($sp)
/* 1298 */ lbu    $t9, 0x0($t9)
/* 129C */ lui    $at, 0x4F80
/* 12A0 */ mtc1   $t9, $f18
/* 12A4 */ bgez   $t9, .L12B8
/* 12A8 */ cvt.s.w $f18, $f18
/* 12AC */ mtc1   $at, $f4
/* 12B0 */ nop
/* 12B4 */ add.s  $f18, $f18, $f4
.L12B8:
/* 12B8 */ lw     $t9, GOT_objAdvanceAnim($gp)
/* 12BC */ lw     $a3, 0x38($sp)
/* 12C0 */ mfc1   $a2, $f18
/* 12C4 */ jalr   $t9
/* 12C8 */ addiu  $a3, $a3, 0x500
/* 12CC */ lw     $gp, 0x28($sp)
/* 12D0 */ or     $a0, $s0, $zero
/* 12D4 */ lw     $a1, 0x24($s0)
/* 12D8 */ lw     $t9, GOT_objMove($gp)
/* 12DC */ lw     $a2, 0x28($s0)
/* 12E0 */ lw     $a3, 0x2C($s0)
/* 12E4 */ jalr   $t9
/* 12E8 */ nop
/* 12EC */ lw     $gp, 0x28($sp)
/* 12F0 */ or     $v0, $zero, $zero
.L12F4:
/* 12F4 */ lw     $ra, 0x2C($sp)
/* 12F8 */ lw     $s0, 0x24($sp)
/* 12FC */ addiu  $sp, $sp, 0x48
/* 1300 */ jr     $ra
/* 1304 */ nop

# step function: B pressed in the sequence sets bit 0x42A, which clears the egg bits and starts again
glabel DBPointMum_stepRestart
/* 1308 */ lui    $gp, 0x0
/* 130C */ ori    $gp, $gp, 0x0
/* 1310 */ nop
/* 1314 */ addiu  $sp, $sp, -0x20
/* 1318 */ sw     $ra, 0x1C($sp)
/* 131C */ sw     $gp, 0x18($sp)
/* 1320 */ sw     $a0, 0x20($sp)
/* 1324 */ sw     $a1, 0x24($sp)
/* 1328 */ sw     $a2, 0x28($sp)
/* 132C */ lw     $t6, 0x24($sp)
/* 1330 */ beqz   $t6, .L13A8
/* 1334 */ nop
/* 1338 */ lbu    $t7, 0x8E($t6)
/* 133C */ addiu  $at, $zero, 0x1
/* 1340 */ bnel   $t7, $at, .L13A0
/* 1344 */ lw     $t9, 0x24($sp)
/* 1348 */ lw     $t9, GOT_joyGetPressed($gp)
/* 134C */ or     $a0, $zero, $zero
/* 1350 */ jalr   $t9
/* 1354 */ nop
/* 1358 */ lw     $gp, 0x18($sp)
/* 135C */ or     $a0, $zero, $zero
/* 1360 */ lw     $t9, GOT_joyGetPressed($gp)
/* 1364 */ jalr   $t9
/* 1368 */ nop
/* 136C */ andi   $t8, $v0, 0x4000
/* 1370 */ beqz   $t8, .L1394
/* 1374 */ lw     $gp, 0x18($sp)
/* 1378 */ lw     $t9, GOT_bitTableSet($gp)
/* 137C */ addiu  $a0, $zero, 0x42A
/* 1380 */ addiu  $a1, $zero, 0x1
/* 1384 */ jalr   $t9
/* 1388 */ nop
/* 138C */ b      .L139C
/* 1390 */ lw     $gp, 0x18($sp)
.L1394:
/* 1394 */ b      .L152C
/* 1398 */ addiu  $v0, $zero, 0x1
.L139C:
/* 139C */ lw     $t9, 0x24($sp)
.L13A0:
/* 13A0 */ b      .L1528
/* 13A4 */ sb     $zero, 0x8E($t9)
.L13A8:
/* 13A8 */ lw     $t9, GOT_bitTableGet($gp)
/* 13AC */ addiu  $a0, $zero, 0x42A
/* 13B0 */ jalr   $t9
/* 13B4 */ nop
/* 13B8 */ beqz   $v0, .L1528
/* 13BC */ lw     $gp, 0x18($sp)
/* 13C0 */ lw     $t9, GOT_bitTableSet($gp)
/* 13C4 */ addiu  $a0, $zero, 0x41F
/* 13C8 */ or     $a1, $zero, $zero
/* 13CC */ jalr   $t9
/* 13D0 */ nop
/* 13D4 */ lw     $gp, 0x18($sp)
/* 13D8 */ addiu  $a0, $zero, 0x425
/* 13DC */ or     $a1, $zero, $zero
/* 13E0 */ lw     $t9, GOT_bitTableSet($gp)
/* 13E4 */ jalr   $t9
/* 13E8 */ nop
/* 13EC */ lw     $gp, 0x18($sp)
/* 13F0 */ addiu  $a0, $zero, 0x428
/* 13F4 */ or     $a1, $zero, $zero
/* 13F8 */ lw     $t9, GOT_bitTableSet($gp)
/* 13FC */ jalr   $t9
/* 1400 */ nop
/* 1404 */ lw     $gp, 0x18($sp)
/* 1408 */ addiu  $a0, $zero, 0x420
/* 140C */ or     $a1, $zero, $zero
/* 1410 */ lw     $t9, GOT_bitTableSet($gp)
/* 1414 */ jalr   $t9
/* 1418 */ nop
/* 141C */ lw     $gp, 0x18($sp)
/* 1420 */ addiu  $a0, $zero, 0x422
/* 1424 */ or     $a1, $zero, $zero
/* 1428 */ lw     $t9, GOT_bitTableSet($gp)
/* 142C */ jalr   $t9
/* 1430 */ nop
/* 1434 */ lw     $gp, 0x18($sp)
/* 1438 */ addiu  $a0, $zero, 0x423
/* 143C */ or     $a1, $zero, $zero
/* 1440 */ lw     $t9, GOT_bitTableSet($gp)
/* 1444 */ jalr   $t9
/* 1448 */ nop
/* 144C */ lw     $gp, 0x18($sp)
/* 1450 */ addiu  $a0, $zero, 0x427
/* 1454 */ or     $a1, $zero, $zero
/* 1458 */ lw     $t9, GOT_bitTableSet($gp)
/* 145C */ jalr   $t9
/* 1460 */ nop
/* 1464 */ lw     $gp, 0x18($sp)
/* 1468 */ addiu  $a0, $zero, 0x42A
/* 146C */ or     $a1, $zero, $zero
/* 1470 */ lw     $t9, GOT_bitTableSet($gp)
/* 1474 */ jalr   $t9
/* 1478 */ nop
/* 147C */ lw     $gp, 0x18($sp)
/* 1480 */ addiu  $a0, $zero, 0x426
/* 1484 */ or     $a1, $zero, $zero
/* 1488 */ lw     $t9, GOT_bitTableSet($gp)
/* 148C */ jalr   $t9
/* 1490 */ nop
/* 1494 */ lw     $gp, 0x18($sp)
/* 1498 */ addiu  $t0, $zero, 0xD
/* 149C */ addiu  $t2, $zero, -0x1
/* 14A0 */ lw     $v0, GOT_bss($gp)
/* 14A4 */ addiu  $t4, $zero, 0x4
/* 14A8 */ lw     $t8, GOT_gDLL_screenfade($gp)
/* 14AC */ addiu  $v0, $v0, %lo(bss_0)
/* 14B0 */ lw     $t1, 0x0($v0)
/* 14B4 */ addiu  $t6, $zero, 0xA
/* 14B8 */ addiu  $a0, $zero, 0x78
/* 14BC */ sh     $t0, 0x6($t1)
/* 14C0 */ lw     $t3, 0x0($v0)
/* 14C4 */ addiu  $a1, $zero, 0x1
/* 14C8 */ sh     $t2, 0x16($t3)
/* 14CC */ lw     $t5, 0x0($v0)
/* 14D0 */ sh     $t4, 0x26($t5)
/* 14D4 */ lw     $t7, 0x0($v0)
/* 14D8 */ sh     $t6, 0x36($t7)
/* 14DC */ lw     $t8, 0x0($t8)
/* 14E0 */ lw     $t9, 0x0($t8)
/* 14E4 */ lw     $t9, 0xC($t9)  # gDLL_screenfade[2]
/* 14E8 */ jalr   $t9
/* 14EC */ nop
/* 14F0 */ lw     $a1, 0x20($sp)
/* 14F4 */ lw     $gp, 0x18($sp)
/* 14F8 */ addiu  $t0, $zero, 0xFF
/* 14FC */ lw     $v1, 0x4C($a1)
/* 1500 */ lw     $a0, 0xB8($a1)
/* 1504 */ addiu  $v0, $zero, 0x1
/* 1508 */ lwc1   $f4, 0x8($v1)
/* 150C */ swc1   $f4, 0xC($a1)
/* 1510 */ lwc1   $f6, 0xC($v1)
/* 1514 */ swc1   $f6, 0x10($a1)
/* 1518 */ lwc1   $f8, 0x10($v1)
/* 151C */ swc1   $f8, 0x14($a1)
/* 1520 */ b      .L152C
/* 1524 */ sb     $t0, 0x524($a0)
.L1528:
/* 1528 */ or     $v0, $zero, $zero
.L152C:
/* 152C */ lw     $ra, 0x1C($sp)
/* 1530 */ addiu  $sp, $sp, 0x20
/* 1534 */ jr     $ra
/* 1538 */ nop

# same code as CFCloudBaby_findRoutePoint: nearest route point of a kind and way
glabel DBPointMum_findRoutePoint
/* 153C */ lui    $gp, 0x0
/* 1540 */ ori    $gp, $gp, 0x0
/* 1544 */ nop
/* 1548 */ addiu  $sp, $sp, -0x38
/* 154C */ sw     $ra, 0x24($sp)
/* 1550 */ sw     $gp, 0x20($sp)
/* 1554 */ sw     $a2, 0x40($sp)
/* 1558 */ addiu  $at, $zero, 0x1
/* 155C */ bne    $a3, $at, .L1570
/* 1560 */ or     $v1, $zero, $zero
/* 1564 */ sw     $zero, 0x2C($sp)
/* 1568 */ b      .L1580
/* 156C */ sw     $zero, 0x30($sp)
.L1570:
/* 1570 */ addiu  $t6, $zero, 0x19
/* 1574 */ addiu  $t7, $zero, 0x15
/* 1578 */ sw     $t6, 0x2C($sp)
/* 157C */ sw     $t7, 0x30($sp)
.L1580:
/* 1580 */ lw     $t9, GOT_gDLL_curves($gp)
/* 1584 */ lwc1   $f12, 0xC($a0)
/* 1588 */ lwc1   $f14, 0x10($a0)
/* 158C */ lw     $a2, 0x14($a0)
/* 1590 */ lw     $t9, 0x0($t9)
/* 1594 */ addiu  $t8, $zero, 0x2
/* 1598 */ sw     $t8, 0x10($sp)
/* 159C */ sw     $v1, 0x28($sp)
/* 15A0 */ sw     $a1, 0x14($sp)
/* 15A4 */ lw     $t0, 0x0($t9)
/* 15A8 */ addiu  $a3, $sp, 0x2C
/* 15AC */ lw     $t9, 0x14($t0)  # gDLL_curves[4]
/* 15B0 */ jalr   $t9
/* 15B4 */ nop
/* 15B8 */ lw     $gp, 0x20($sp)
/* 15BC */ lw     $v1, 0x28($sp)
/* 15C0 */ bltz   $v0, .L1604
/* 15C4 */ or     $a0, $v0, $zero
/* 15C8 */ lw     $t1, GOT_gDLL_curves($gp)
/* 15CC */ lw     $t1, 0x0($t1)
/* 15D0 */ lw     $t2, 0x0($t1)
/* 15D4 */ lw     $t9, 0x1C($t2)  # gDLL_curves[6]
/* 15D8 */ jalr   $t9
/* 15DC */ nop
/* 15E0 */ lw     $a1, 0x40($sp)
/* 15E4 */ lwc1   $f4, 0x8($v0)
/* 15E8 */ lw     $gp, 0x20($sp)
/* 15EC */ or     $v1, $v0, $zero
/* 15F0 */ swc1   $f4, 0x0($a1)
/* 15F4 */ lwc1   $f6, 0xC($v0)
/* 15F8 */ swc1   $f6, 0x4($a1)
/* 15FC */ lwc1   $f8, 0x10($v0)
/* 1600 */ swc1   $f8, 0x8($a1)
.L1604:
/* 1604 */ or     $v0, $v1, $zero
/* 1608 */ lw     $ra, 0x24($sp)
/* 160C */ addiu  $sp, $sp, 0x38
/* 1610 */ jr     $ra
/* 1614 */ nop

# moves along the curve, keeps on the ground, turns and bends the joints 9 and 10 into the turn
glabel DBPointMum_walkOnPath
/* 1618 */ lui    $gp, 0x0
/* 161C */ ori    $gp, $gp, 0x0
/* 1620 */ nop
/* 1624 */ addiu  $sp, $sp, -0x40
/* 1628 */ sw     $s0, 0x1C($sp)
/* 162C */ mtc1   $a3, $f12
/* 1630 */ or     $s0, $a0, $zero
/* 1634 */ sw     $ra, 0x24($sp)
/* 1638 */ sw     $gp, 0x20($sp)
/* 163C */ sw     $a1, 0x44($sp)
/* 1640 */ addiu  $t6, $zero, 0x1
/* 1644 */ sw     $t6, 0x38($sp)
/* 1648 */ sw     $zero, 0x34($sp)
/* 164C */ lw     $v0, 0xDC($s0)
/* 1650 */ addiu  $at, $zero, -0x1
/* 1654 */ bne    $v0, $at, .L1664
/* 1658 */ nop
/* 165C */ b      .L18A4
/* 1660 */ addiu  $v0, $zero, 0x1
.L1664:
/* 1664 */ bnez   $v0, .L1728
/* 1668 */ or     $a0, $s0, $zero
/* 166C */ lw     $t9, GOT_text($gp)
/* 1670 */ or     $a0, $s0, $zero
/* 1674 */ or     $a1, $zero, $zero
/* 1678 */ addiu  $t9, $t9, %lo(DBPointMum_moveOnCurve)
/* 167C */ addiu  $a3, $a2, 0x30
/* 1680 */ jalr   $t9
/* 1684 */ swc1   $f12, 0x10($sp)
/* 1688 */ beqz   $v0, .L16C8
/* 168C */ lw     $gp, 0x20($sp)
/* 1690 */ lw     $t9, GOT_text($gp)
/* 1694 */ lui    $at, 0x4348
/* 1698 */ mtc1   $at, $f4
/* 169C */ addiu  $t9, $t9, %lo(DBPointMum_startCurve)
/* 16A0 */ or     $a0, $s0, $zero
/* 16A4 */ lw     $a1, 0x44($sp)
/* 16A8 */ addiu  $a2, $zero, 0x1
/* 16AC */ lbu    $a3, 0x53($sp)
/* 16B0 */ jalr   $t9
/* 16B4 */ swc1   $f4, 0x10($sp)
/* 16B8 */ lw     $gp, 0x20($sp)
/* 16BC */ addiu  $t7, $zero, 0x1
/* 16C0 */ sw     $t7, 0xDC($s0)
/* 16C4 */ sw     $zero, 0x38($sp)
.L16C8:
/* 16C8 */ lwc1   $f6, 0xC($s0)
/* 16CC */ lwc1   $f8, 0x80($s0)
/* 16D0 */ lwc1   $f10, 0x14($s0)
/* 16D4 */ lwc1   $f16, 0x88($s0)
/* 16D8 */ sub.s  $f0, $f6, $f8
/* 16DC */ lw     $t9, GOT_sqrtf($gp)
/* 16E0 */ sub.s  $f2, $f10, $f16
/* 16E4 */ mul.s  $f18, $f0, $f0
/* 16E8 */ nop
/* 16EC */ mul.s  $f4, $f2, $f2
/* 16F0 */ jalr   $t9
/* 16F4 */ add.s  $f12, $f18, $f4
/* 16F8 */ lw     $gp, 0x20($sp)
/* 16FC */ or     $a0, $s0, $zero
/* 1700 */ lw     $a2, 0x58($sp)
/* 1704 */ lw     $at, GOT_ro($gp)
/* 1708 */ lw     $t9, GOT_objCalcAnimSpeed($gp)
/* 170C */ lwc1   $f6, %lo(ro_1A8)($at)
/* 1710 */ mul.s  $f8, $f0, $f6
/* 1714 */ mfc1   $a1, $f8
/* 1718 */ jalr   $t9
/* 171C */ nop
/* 1720 */ b      .L1770
/* 1724 */ lw     $gp, 0x20($sp)
.L1728:
/* 1728 */ lw     $t9, GOT_text($gp)
/* 172C */ mfc1   $a2, $f12
/* 1730 */ lw     $a1, 0x44($sp)
/* 1734 */ addiu  $t9, $t9, %lo(DBPointMum_advanceCurve)
/* 1738 */ jalr   $t9
/* 173C */ swc1   $f12, 0x4C($sp)
/* 1740 */ lw     $gp, 0x20($sp)
/* 1744 */ lwc1   $f12, 0x4C($sp)
/* 1748 */ beqz   $v0, .L1758
/* 174C */ sw     $v0, 0x34($sp)
/* 1750 */ addiu  $t8, $zero, -0x1
/* 1754 */ sw     $t8, 0xDC($s0)
.L1758:
/* 1758 */ lw     $t9, GOT_objCalcAnimSpeed($gp)
/* 175C */ mfc1   $a1, $f12
/* 1760 */ or     $a0, $s0, $zero
/* 1764 */ jalr   $t9
/* 1768 */ lw     $a2, 0x58($sp)
/* 176C */ lw     $gp, 0x20($sp)
.L1770:
/* 1770 */ lw     $t9, GOT_text($gp)
/* 1774 */ or     $a0, $s0, $zero
/* 1778 */ addiu  $a1, $sp, 0x30
/* 177C */ addiu  $t9, $t9, %lo(DBPointMum_getHeightOffset)
/* 1780 */ jalr   $t9
/* 1784 */ nop
/* 1788 */ lwc1   $f10, 0x10($s0)
/* 178C */ lwc1   $f16, 0x30($sp)
/* 1790 */ lw     $gp, 0x20($sp)
/* 1794 */ add.s  $f18, $f10, $f16
/* 1798 */ swc1   $f18, 0x10($s0)
/* 179C */ lw     $t9, 0x38($sp)
/* 17A0 */ beql   $t9, $zero, .L18A4
/* 17A4 */ lw     $v0, 0x34($sp)
/* 17A8 */ lw     $t9, GOT_arctan2f($gp)
/* 17AC */ lwc1   $f4, 0xC($s0)
/* 17B0 */ lwc1   $f6, 0x80($s0)
/* 17B4 */ lwc1   $f8, 0x14($s0)
/* 17B8 */ lwc1   $f10, 0x88($s0)
/* 17BC */ sub.s  $f12, $f4, $f6
/* 17C0 */ jalr   $t9
/* 17C4 */ sub.s  $f14, $f8, $f10
/* 17C8 */ lh     $t4, 0x0($s0)
/* 17CC */ ori    $at, $zero, 0x8000
/* 17D0 */ addu   $t2, $v0, $at
/* 17D4 */ subu   $v1, $t2, $t4
/* 17D8 */ sll    $t5, $v1, 16
/* 17DC */ sra    $t6, $t5, 16
/* 17E0 */ ori    $at, $zero, 0x8001
/* 17E4 */ slt    $at, $t6, $at
/* 17E8 */ lw     $gp, 0x20($sp)
/* 17EC */ bnez   $at, .L1808
/* 17F0 */ or     $v1, $t6, $zero
/* 17F4 */ lui    $at, 0xFFFF
/* 17F8 */ ori    $at, $at, 0x1
/* 17FC */ addu   $v1, $t6, $at
/* 1800 */ sll    $t7, $v1, 16
/* 1804 */ sra    $v1, $t7, 16
.L1808:
/* 1808 */ slti   $at, $v1, -0x8000
/* 180C */ beqz   $at, .L1824
/* 1810 */ or     $a0, $s0, $zero
/* 1814 */ ori    $at, $zero, 0xFFFF
/* 1818 */ addu   $v1, $v1, $at
/* 181C */ sll    $t9, $v1, 16
/* 1820 */ sra    $v1, $t9, 16
.L1824:
/* 1824 */ lw     $t9, GOT_text($gp)
/* 1828 */ addiu  $a1, $zero, 0x9
/* 182C */ bgez   $v1, .L183C
/* 1830 */ sra    $a2, $v1, 1
/* 1834 */ addiu  $at, $v1, 0x1
/* 1838 */ sra    $a2, $at, 1
.L183C:
/* 183C */ sll    $t1, $a2, 16
/* 1840 */ sra    $a2, $t1, 16
/* 1844 */ addiu  $t9, $t9, %lo(DBPointMum_bendJoint)
/* 1848 */ sw     $a2, 0x2C($sp)
/* 184C */ or     $a3, $zero, $zero
/* 1850 */ jalr   $t9
/* 1854 */ sh     $v1, 0x3E($sp)
/* 1858 */ lw     $gp, 0x20($sp)
/* 185C */ lw     $a2, 0x2C($sp)
/* 1860 */ or     $a0, $s0, $zero
/* 1864 */ lw     $t9, GOT_text($gp)
/* 1868 */ addiu  $a1, $zero, 0xA
/* 186C */ or     $a3, $zero, $zero
/* 1870 */ addiu  $t9, $t9, %lo(DBPointMum_bendJoint)
/* 1874 */ jalr   $t9
/* 1878 */ nop
/* 187C */ lh     $v1, 0x3E($sp)
/* 1880 */ lh     $t2, 0x0($s0)
/* 1884 */ lw     $gp, 0x20($sp)
/* 1888 */ bgez   $v1, .L1898
/* 188C */ sra    $t4, $v1, 4
/* 1890 */ addiu  $at, $v1, 0xF
/* 1894 */ sra    $t4, $at, 4
.L1898:
/* 1898 */ addu   $t5, $t2, $t4
/* 189C */ sh     $t5, 0x0($s0)
/* 18A0 */ lw     $v0, 0x34($sp)
.L18A4:
/* 18A4 */ lw     $ra, 0x24($sp)
/* 18A8 */ lw     $s0, 0x1C($sp)
/* 18AC */ addiu  $sp, $sp, 0x40
/* 18B0 */ jr     $ra
/* 18B4 */ nop

# same code as movelibStartCurve
glabel DBPointMum_startCurve
/* 18B8 */ lui    $gp, 0x0
/* 18BC */ ori    $gp, $gp, 0x0
/* 18C0 */ nop
/* 18C4 */ addiu  $sp, $sp, -0x30
/* 18C8 */ sw     $ra, 0x24($sp)
/* 18CC */ sw     $gp, 0x20($sp)
/* 18D0 */ sw     $a0, 0x30($sp)
/* 18D4 */ sw     $a1, 0x34($sp)
/* 18D8 */ sw     $a3, 0x3C($sp)
/* 18DC */ addiu  $at, $zero, 0x1
/* 18E0 */ bne    $a2, $at, .L18F4
/* 18E4 */ addiu  $t6, $zero, 0x19
/* 18E8 */ sw     $zero, 0x28($sp)
/* 18EC */ b      .L1900
/* 18F0 */ sw     $zero, 0x2C($sp)
.L18F4:
/* 18F4 */ addiu  $t7, $zero, 0x15
/* 18F8 */ sw     $t6, 0x28($sp)
/* 18FC */ sw     $t7, 0x2C($sp)
.L1900:
/* 1900 */ lw     $t9, GOT_gDLL_curves($gp)
/* 1904 */ lw     $t8, 0x3C($sp)
/* 1908 */ lw     $a0, 0x34($sp)
/* 190C */ lw     $t9, 0x0($t9)
/* 1910 */ sw     $t8, 0x10($sp)
/* 1914 */ lw     $a1, 0x30($sp)
/* 1918 */ lw     $t0, 0x0($t9)
/* 191C */ lw     $a2, 0x40($sp)
/* 1920 */ addiu  $a3, $sp, 0x28
/* 1924 */ lw     $t9, 0x8C($t0)  # gDLL_curves[34]
/* 1928 */ jalr   $t9
/* 192C */ nop
/* 1930 */ lw     $gp, 0x20($sp)
/* 1934 */ lw     $ra, 0x24($sp)
/* 1938 */ addiu  $sp, $sp, 0x30
/* 193C */ jr     $ra
/* 1940 */ nop

# same code as movelibAdvanceCurve
glabel DBPointMum_advanceCurve
/* 1944 */ lui    $gp, 0x0
/* 1948 */ ori    $gp, $gp, 0x0
/* 194C */ nop
/* 1950 */ addiu  $sp, $sp, -0x28
/* 1954 */ mtc1   $a2, $f12
/* 1958 */ or     $a2, $a1, $zero
/* 195C */ sw     $ra, 0x1C($sp)
/* 1960 */ sw     $gp, 0x18($sp)
/* 1964 */ sw     $a0, 0x28($sp)
/* 1968 */ sw     $a1, 0x2C($sp)
/* 196C */ lw     $t9, GOT_curveMoveAdvance($gp)
/* 1970 */ mfc1   $a1, $f12
/* 1974 */ or     $a0, $a2, $zero
/* 1978 */ sw     $zero, 0x24($sp)
/* 197C */ jalr   $t9
/* 1980 */ sw     $a2, 0x2C($sp)
/* 1984 */ lw     $gp, 0x18($sp)
/* 1988 */ lw     $v1, 0x24($sp)
/* 198C */ lw     $a1, 0x28($sp)
/* 1990 */ bnez   $v0, .L19A4
/* 1994 */ lw     $a2, 0x2C($sp)
/* 1998 */ lw     $t6, 0x10($a2)
/* 199C */ beql   $t6, $zero, .L19D8
/* 19A0 */ lwc1   $f4, 0x68($a2)
.L19A4:
/* 19A4 */ lw     $t7, GOT_gDLL_curves($gp)
/* 19A8 */ sw     $a2, 0x2C($sp)
/* 19AC */ or     $a0, $a2, $zero
/* 19B0 */ lw     $t7, 0x0($t7)
/* 19B4 */ lw     $t8, 0x0($t7)
/* 19B8 */ lw     $t9, 0x90($t8)  # gDLL_curves[35]
/* 19BC */ jalr   $t9
/* 19C0 */ nop
/* 19C4 */ lw     $gp, 0x18($sp)
/* 19C8 */ lw     $a1, 0x28($sp)
/* 19CC */ lw     $a2, 0x2C($sp)
/* 19D0 */ or     $v1, $v0, $zero
/* 19D4 */ lwc1   $f4, 0x68($a2)
.L19D8:
/* 19D8 */ or     $v0, $v1, $zero
/* 19DC */ swc1   $f4, 0xC($a1)
/* 19E0 */ lwc1   $f6, 0x6C($a2)
/* 19E4 */ swc1   $f6, 0x10($a1)
/* 19E8 */ lwc1   $f8, 0x70($a2)
/* 19EC */ swc1   $f8, 0x14($a1)
/* 19F0 */ lw     $ra, 0x1C($sp)
/* 19F4 */ jr     $ra
/* 19F8 */ addiu  $sp, $sp, 0x28

# with a target sets up a Hermite curve to it, else goes on along it; 1 at the end
glabel DBPointMum_moveOnCurve
/* 19FC */ lui    $gp, 0x0
/* 1A00 */ ori    $gp, $gp, 0x0
/* 1A04 */ nop
/* 1A08 */ addiu  $sp, $sp, -0x58
/* 1A0C */ sw     $s1, 0x24($sp)
/* 1A10 */ sw     $s0, 0x20($sp)
/* 1A14 */ or     $s0, $a2, $zero
/* 1A18 */ or     $s1, $a3, $zero
/* 1A1C */ sw     $ra, 0x2C($sp)
/* 1A20 */ sw     $gp, 0x28($sp)
/* 1A24 */ sw     $a0, 0x58($sp)
/* 1A28 */ sw     $a1, 0x5C($sp)
/* 1A2C */ lw     $t6, 0x5C($sp)
/* 1A30 */ sw     $zero, 0x3C($sp)
/* 1A34 */ beqz   $t6, .L1AE4
/* 1A38 */ nop
/* 1A3C */ mtc1   $zero, $f0
/* 1A40 */ lui    $at, 0xC316
/* 1A44 */ mtc1   $at, $f2
/* 1A48 */ swc1   $f0, 0x1C($s0)
/* 1A4C */ swc1   $f0, 0x20($s0)
/* 1A50 */ swc1   $f0, 0x28($s0)
/* 1A54 */ swc1   $f0, 0x2C($s0)
/* 1A58 */ swc1   $f2, 0x18($s0)
/* 1A5C */ swc1   $f2, 0x24($s0)
/* 1A60 */ lw     $t9, GOT_vec3fRotateYpr($gp)
/* 1A64 */ addiu  $a1, $s0, 0x18
/* 1A68 */ sw     $a1, 0x38($sp)
/* 1A6C */ jalr   $t9
/* 1A70 */ lw     $a0, 0x58($sp)
/* 1A74 */ lw     $v0, 0x5C($sp)
/* 1A78 */ sh     $zero, 0x44($sp)
/* 1A7C */ lw     $gp, 0x28($sp)
/* 1A80 */ lb     $t7, 0x2D($v0)
/* 1A84 */ addiu  $a3, $s0, 0x24
/* 1A88 */ lw     $t9, GOT_vec3fRotateYpr($gp)
/* 1A8C */ sh     $t7, 0x42($sp)
/* 1A90 */ lb     $t8, 0x2C($v0)
/* 1A94 */ sw     $a3, 0x34($sp)
/* 1A98 */ or     $a1, $a3, $zero
/* 1A9C */ addiu  $a0, $sp, 0x40
/* 1AA0 */ jalr   $t9
/* 1AA4 */ sh     $t8, 0x40($sp)
/* 1AA8 */ mtc1   $zero, $f0
/* 1AAC */ lw     $gp, 0x28($sp)
/* 1AB0 */ lw     $a3, 0x34($sp)
/* 1AB4 */ addiu  $t9, $zero, 0xA
/* 1AB8 */ swc1   $f0, 0x0($s1)
/* 1ABC */ sw     $t9, 0x10($sp)
/* 1AC0 */ lw     $t9, GOT_text($gp)
/* 1AC4 */ lw     $a1, 0x38($sp)
/* 1AC8 */ or     $a0, $s0, $zero
/* 1ACC */ addiu  $t9, $t9, %lo(DBPointMum_measureCurve)
/* 1AD0 */ jalr   $t9
/* 1AD4 */ addiu  $a2, $s0, 0xC
/* 1AD8 */ lw     $gp, 0x28($sp)
/* 1ADC */ b      .L1B4C
/* 1AE0 */ swc1   $f0, 0x34($s0)
.L1AE4:
/* 1AE4 */ lw     $t0, GOT_D_8008C950($gp)
/* 1AE8 */ lui    $at, 0x3F80
/* 1AEC */ mtc1   $at, $f0
/* 1AF0 */ lbu    $t0, 0x0($t0)
/* 1AF4 */ lui    $at, 0x4F80
/* 1AF8 */ lwc1   $f4, 0x68($sp)
/* 1AFC */ mtc1   $t0, $f6
/* 1B00 */ addiu  $t1, $zero, 0x1
/* 1B04 */ bgez   $t0, .L1B18
/* 1B08 */ cvt.s.w $f8, $f6
/* 1B0C */ mtc1   $at, $f10
/* 1B10 */ nop
/* 1B14 */ add.s  $f8, $f8, $f10
.L1B18:
/* 1B18 */ mul.s  $f16, $f4, $f8
/* 1B1C */ lwc1   $f18, 0x34($s0)
/* 1B20 */ lwc1   $f10, 0x0($s1)
/* 1B24 */ div.s  $f6, $f16, $f18
/* 1B28 */ add.s  $f4, $f10, $f6
/* 1B2C */ swc1   $f4, 0x0($s1)
/* 1B30 */ lwc1   $f8, 0x0($s1)
/* 1B34 */ c.le.s $f0, $f8
/* 1B38 */ nop
/* 1B3C */ bc1fl  .L1B50
/* 1B40 */ lwc1   $f16, 0x0($s0)
/* 1B44 */ sw     $t1, 0x3C($sp)
/* 1B48 */ swc1   $f0, 0x0($s1)
.L1B4C:
/* 1B4C */ lwc1   $f16, 0x0($s0)
.L1B50:
/* 1B50 */ lw     $t9, GOT_curveEvalHermite($gp)
/* 1B54 */ addiu  $a0, $sp, 0x48
/* 1B58 */ swc1   $f16, 0x48($sp)
/* 1B5C */ lwc1   $f18, 0xC($s0)
/* 1B60 */ or     $a2, $zero, $zero
/* 1B64 */ swc1   $f18, 0x4C($sp)
/* 1B68 */ lwc1   $f10, 0x18($s0)
/* 1B6C */ swc1   $f10, 0x50($sp)
/* 1B70 */ lwc1   $f6, 0x24($s0)
/* 1B74 */ swc1   $f6, 0x54($sp)
/* 1B78 */ jalr   $t9
/* 1B7C */ lw     $a1, 0x0($s1)
/* 1B80 */ lw     $t2, 0x58($sp)
/* 1B84 */ lw     $gp, 0x28($sp)
/* 1B88 */ addiu  $a0, $sp, 0x48
/* 1B8C */ swc1   $f0, 0xC($t2)
/* 1B90 */ lwc1   $f4, 0x4($s0)
/* 1B94 */ lw     $t9, GOT_curveEvalHermite($gp)
/* 1B98 */ or     $a2, $zero, $zero
/* 1B9C */ swc1   $f4, 0x48($sp)
/* 1BA0 */ lwc1   $f8, 0x10($s0)
/* 1BA4 */ swc1   $f8, 0x4C($sp)
/* 1BA8 */ lwc1   $f16, 0x1C($s0)
/* 1BAC */ swc1   $f16, 0x50($sp)
/* 1BB0 */ lwc1   $f18, 0x28($s0)
/* 1BB4 */ swc1   $f18, 0x54($sp)
/* 1BB8 */ jalr   $t9
/* 1BBC */ lw     $a1, 0x0($s1)
/* 1BC0 */ lw     $t3, 0x58($sp)
/* 1BC4 */ lw     $gp, 0x28($sp)
/* 1BC8 */ addiu  $a0, $sp, 0x48
/* 1BCC */ swc1   $f0, 0x10($t3)
/* 1BD0 */ lwc1   $f10, 0x8($s0)
/* 1BD4 */ lw     $t9, GOT_curveEvalHermite($gp)
/* 1BD8 */ or     $a2, $zero, $zero
/* 1BDC */ swc1   $f10, 0x48($sp)
/* 1BE0 */ lwc1   $f6, 0x14($s0)
/* 1BE4 */ swc1   $f6, 0x4C($sp)
/* 1BE8 */ lwc1   $f4, 0x20($s0)
/* 1BEC */ swc1   $f4, 0x50($sp)
/* 1BF0 */ lwc1   $f8, 0x2C($s0)
/* 1BF4 */ swc1   $f8, 0x54($sp)
/* 1BF8 */ jalr   $t9
/* 1BFC */ lw     $a1, 0x0($s1)
/* 1C00 */ lw     $t4, 0x58($sp)
/* 1C04 */ lw     $gp, 0x28($sp)
/* 1C08 */ swc1   $f0, 0x14($t4)
/* 1C0C */ lw     $v0, 0x3C($sp)
/* 1C10 */ lw     $ra, 0x2C($sp)
/* 1C14 */ lw     $s0, 0x20($sp)
/* 1C18 */ lw     $s1, 0x24($sp)
/* 1C1C */ jr     $ra
/* 1C20 */ addiu  $sp, $sp, 0x58

# same code as movelibHermiteLength
glabel DBPointMum_measureCurve
/* 1C24 */ lui    $gp, 0x0
/* 1C28 */ ori    $gp, $gp, 0x0
/* 1C2C */ nop
/* 1C30 */ addiu  $sp, $sp, -0xB8
/* 1C34 */ sw     $s5, 0x58($sp)
/* 1C38 */ sw     $s4, 0x54($sp)
/* 1C3C */ sw     $s3, 0x50($sp)
/* 1C40 */ sw     $s2, 0x4C($sp)
/* 1C44 */ sw     $s0, 0x44($sp)
/* 1C48 */ lw     $s0, 0xC8($sp)
/* 1C4C */ or     $s2, $a0, $zero
/* 1C50 */ or     $s3, $a2, $zero
/* 1C54 */ or     $s4, $a1, $zero
/* 1C58 */ or     $s5, $a3, $zero
/* 1C5C */ sw     $ra, 0x64($sp)
/* 1C60 */ sw     $gp, 0x60($sp)
/* 1C64 */ sw     $s6, 0x5C($sp)
/* 1C68 */ sw     $s1, 0x48($sp)
/* 1C6C */ sdc1   $f30, 0x38($sp)
/* 1C70 */ sdc1   $f28, 0x30($sp)
/* 1C74 */ sdc1   $f26, 0x28($sp)
/* 1C78 */ sdc1   $f24, 0x20($sp)
/* 1C7C */ sdc1   $f22, 0x18($sp)
/* 1C80 */ sdc1   $f20, 0x10($sp)
/* 1C84 */ lwc1   $f4, 0x8($s2)
/* 1C88 */ addiu  $s6, $s0, 0x1
/* 1C8C */ lwc1   $f24, 0x0($s2)
/* 1C90 */ lwc1   $f2, 0x4($s2)
/* 1C94 */ mtc1   $zero, $f30
/* 1C98 */ slti   $at, $s6, 0x2
/* 1C9C */ addiu  $s1, $zero, 0x1
/* 1CA0 */ bnez   $at, .L1DD0
/* 1CA4 */ swc1   $f4, 0xA0($sp)
/* 1CA8 */ mtc1   $s0, $f6
/* 1CAC */ addiu  $s0, $sp, 0x7C
/* 1CB0 */ cvt.s.w $f0, $f6
/* 1CB4 */ swc1   $f0, 0x6C($sp)
.L1CB8:
/* 1CB8 */ mtc1   $s1, $f4
/* 1CBC */ lwc1   $f0, 0x6C($sp)
/* 1CC0 */ lwc1   $f8, 0x0($s2)
/* 1CC4 */ cvt.s.w $f6, $f4
/* 1CC8 */ lw     $t9, GOT_curveEvalHermite($gp)
/* 1CCC */ swc1   $f8, 0x7C($sp)
/* 1CD0 */ lwc1   $f10, 0x0($s3)
/* 1CD4 */ or     $a0, $s0, $zero
/* 1CD8 */ or     $a2, $zero, $zero
/* 1CDC */ div.s  $f20, $f6, $f0
/* 1CE0 */ swc1   $f10, 0x80($sp)
/* 1CE4 */ lwc1   $f16, 0x0($s4)
/* 1CE8 */ swc1   $f16, 0x84($sp)
/* 1CEC */ lwc1   $f18, 0x0($s5)
/* 1CF0 */ swc1   $f2, 0xA4($sp)
/* 1CF4 */ swc1   $f18, 0x88($sp)
/* 1CF8 */ mfc1   $a1, $f20
/* 1CFC */ jalr   $t9
/* 1D00 */ nop
/* 1D04 */ lwc1   $f8, 0x4($s2)
/* 1D08 */ lw     $gp, 0x60($sp)
/* 1D0C */ mfc1   $a1, $f20
/* 1D10 */ swc1   $f8, 0x7C($sp)
/* 1D14 */ lwc1   $f10, 0x4($s3)
/* 1D18 */ lw     $t9, GOT_curveEvalHermite($gp)
/* 1D1C */ mov.s  $f26, $f0
/* 1D20 */ swc1   $f10, 0x80($sp)
/* 1D24 */ lwc1   $f16, 0x4($s4)
/* 1D28 */ sub.s  $f22, $f0, $f24
/* 1D2C */ or     $a0, $s0, $zero
/* 1D30 */ swc1   $f16, 0x84($sp)
/* 1D34 */ lwc1   $f18, 0x4($s5)
/* 1D38 */ or     $a2, $zero, $zero
/* 1D3C */ jalr   $t9
/* 1D40 */ swc1   $f18, 0x88($sp)
/* 1D44 */ lwc1   $f4, 0x8($s2)
/* 1D48 */ lw     $gp, 0x60($sp)
/* 1D4C */ lwc1   $f2, 0xA4($sp)
/* 1D50 */ swc1   $f4, 0x7C($sp)
/* 1D54 */ lwc1   $f6, 0x8($s3)
/* 1D58 */ lw     $t9, GOT_curveEvalHermite($gp)
/* 1D5C */ mfc1   $a1, $f20
/* 1D60 */ swc1   $f6, 0x80($sp)
/* 1D64 */ lwc1   $f8, 0x8($s4)
/* 1D68 */ mov.s  $f28, $f0
/* 1D6C */ or     $a0, $s0, $zero
/* 1D70 */ swc1   $f8, 0x84($sp)
/* 1D74 */ lwc1   $f10, 0x8($s5)
/* 1D78 */ or     $a2, $zero, $zero
/* 1D7C */ sub.s  $f24, $f0, $f2
/* 1D80 */ jalr   $t9
/* 1D84 */ swc1   $f10, 0x88($sp)
/* 1D88 */ mul.s  $f18, $f22, $f22
/* 1D8C */ lwc1   $f16, 0xA0($sp)
/* 1D90 */ lw     $gp, 0x60($sp)
/* 1D94 */ mul.s  $f4, $f24, $f24
/* 1D98 */ mov.s  $f20, $f0
/* 1D9C */ sub.s  $f2, $f0, $f16
/* 1DA0 */ lw     $t9, GOT_sqrtf($gp)
/* 1DA4 */ mul.s  $f8, $f2, $f2
/* 1DA8 */ add.s  $f6, $f18, $f4
/* 1DAC */ jalr   $t9
/* 1DB0 */ add.s  $f12, $f6, $f8
/* 1DB4 */ addiu  $s1, $s1, 0x1
/* 1DB8 */ lw     $gp, 0x60($sp)
/* 1DBC */ add.s  $f30, $f30, $f0
/* 1DC0 */ mov.s  $f24, $f26
/* 1DC4 */ mov.s  $f2, $f28
/* 1DC8 */ bne    $s1, $s6, .L1CB8
/* 1DCC */ swc1   $f20, 0xA0($sp)
.L1DD0:
/* 1DD0 */ mov.s  $f0, $f30
/* 1DD4 */ lw     $ra, 0x64($sp)
/* 1DD8 */ ldc1   $f20, 0x10($sp)
/* 1DDC */ ldc1   $f22, 0x18($sp)
/* 1DE0 */ ldc1   $f24, 0x20($sp)
/* 1DE4 */ ldc1   $f26, 0x28($sp)
/* 1DE8 */ ldc1   $f28, 0x30($sp)
/* 1DEC */ ldc1   $f30, 0x38($sp)
/* 1DF0 */ lw     $s0, 0x44($sp)
/* 1DF4 */ lw     $s1, 0x48($sp)
/* 1DF8 */ lw     $s2, 0x4C($sp)
/* 1DFC */ lw     $s3, 0x50($sp)
/* 1E00 */ lw     $s4, 0x54($sp)
/* 1E04 */ lw     $s5, 0x58($sp)
/* 1E08 */ lw     $s6, 0x5C($sp)
/* 1E0C */ jr     $ra
/* 1E10 */ addiu  $sp, $sp, 0xB8

# distance to the nearest water surface (type 0xE) or else to the nearest ground
glabel DBPointMum_getHeightOffset
/* 1E14 */ lui    $gp, 0x0
/* 1E18 */ ori    $gp, $gp, 0x0
/* 1E1C */ nop
/* 1E20 */ addiu  $sp, $sp, -0x78
/* 1E24 */ sw     $s0, 0x34($sp)
/* 1E28 */ or     $s0, $a0, $zero
/* 1E2C */ sw     $ra, 0x3C($sp)
/* 1E30 */ sw     $gp, 0x38($sp)
/* 1E34 */ sdc1   $f22, 0x28($sp)
/* 1E38 */ sdc1   $f20, 0x20($sp)
/* 1E3C */ sw     $a1, 0x7C($sp)
/* 1E40 */ lw     $t9, GOT_hitTrackGetHeights($gp)
/* 1E44 */ lw     $a1, 0xC($s0)
/* 1E48 */ lw     $a2, 0x10($s0)
/* 1E4C */ lw     $a3, 0x14($s0)
/* 1E50 */ addiu  $t6, $sp, 0x60
/* 1E54 */ sw     $t6, 0x10($sp)
/* 1E58 */ sw     $zero, 0x18($sp)
/* 1E5C */ sw     $zero, 0x14($sp)
/* 1E60 */ jalr   $t9
/* 1E64 */ or     $a0, $s0, $zero
/* 1E68 */ lw     $gp, 0x38($sp)
/* 1E6C */ lw     $t0, 0x7C($sp)
/* 1E70 */ beqz   $v0, .L2150
/* 1E74 */ or     $a3, $v0, $zero
/* 1E78 */ lw     $at, GOT_ro($gp)
/* 1E7C */ or     $a0, $zero, $zero
/* 1E80 */ andi   $v1, $v0, 0x1
/* 1E84 */ lwc1   $f20, %lo(ro_1AC)($at)
/* 1E88 */ mov.s  $f16, $f20
/* 1E8C */ blez   $v0, .L2110
/* 1E90 */ mov.s  $f18, $f20
/* 1E94 */ beqz   $v1, .L1F78
/* 1E98 */ lw     $t7, 0x60($sp)
/* 1E9C */ lw     $v1, 0x0($t7)
/* 1EA0 */ addiu  $a1, $zero, 0xE
/* 1EA4 */ addiu  $a0, $zero, 0x1
/* 1EA8 */ lb     $t8, 0x14($v1)
/* 1EAC */ bnel   $a1, $t8, .L1F18
/* 1EB0 */ lwc1   $f8, 0x0($v1)
/* 1EB4 */ lwc1   $f4, 0x0($v1)
/* 1EB8 */ lwc1   $f6, 0x10($s0)
/* 1EBC */ mtc1   $zero, $f14
/* 1EC0 */ sub.s  $f2, $f4, $f6
/* 1EC4 */ c.le.s $f14, $f2
/* 1EC8 */ nop
/* 1ECC */ bc1fl  .L1EE0
/* 1ED0 */ neg.s  $f12, $f2
/* 1ED4 */ b      .L1EE0
/* 1ED8 */ mov.s  $f12, $f2
/* 1EDC */ neg.s  $f12, $f2
.L1EE0:
/* 1EE0 */ c.le.s $f14, $f20
/* 1EE4 */ nop
/* 1EE8 */ bc1fl  .L1EFC
/* 1EEC */ neg.s  $f0, $f20
/* 1EF0 */ b      .L1EFC
/* 1EF4 */ mov.s  $f0, $f20
/* 1EF8 */ neg.s  $f0, $f20
.L1EFC:
/* 1EFC */ c.lt.s $f12, $f0
/* 1F00 */ nop
/* 1F04 */ bc1f   .L1F70
/* 1F08 */ nop
/* 1F0C */ b      .L1F70
/* 1F10 */ mov.s  $f18, $f2
/* 1F14 */ lwc1   $f8, 0x0($v1)
.L1F18:
/* 1F18 */ lwc1   $f10, 0x10($s0)
/* 1F1C */ mtc1   $zero, $f14
/* 1F20 */ sub.s  $f2, $f8, $f10
/* 1F24 */ c.le.s $f14, $f2
/* 1F28 */ nop
/* 1F2C */ bc1fl  .L1F40
/* 1F30 */ neg.s  $f12, $f2
/* 1F34 */ b      .L1F40
/* 1F38 */ mov.s  $f12, $f2
/* 1F3C */ neg.s  $f12, $f2
.L1F40:
/* 1F40 */ c.le.s $f14, $f20
/* 1F44 */ nop
/* 1F48 */ bc1fl  .L1F5C
/* 1F4C */ neg.s  $f0, $f20
/* 1F50 */ b      .L1F5C
/* 1F54 */ mov.s  $f0, $f20
/* 1F58 */ neg.s  $f0, $f20
.L1F5C:
/* 1F5C */ c.lt.s $f12, $f0
/* 1F60 */ nop
/* 1F64 */ bc1f   .L1F70
/* 1F68 */ nop
/* 1F6C */ mov.s  $f16, $f2
.L1F70:
/* 1F70 */ beql   $a0, $v0, .L2114
/* 1F74 */ c.eq.s $f18, $f20
.L1F78:
/* 1F78 */ lw     $t9, 0x60($sp)
/* 1F7C */ sll    $t1, $a0, 2
/* 1F80 */ sll    $t2, $a3, 2
/* 1F84 */ mtc1   $zero, $f14
/* 1F88 */ addiu  $a1, $zero, 0xE
/* 1F8C */ lwc1   $f22, 0x10($s0)
/* 1F90 */ addu   $a2, $t2, $t9
/* 1F94 */ addu   $v1, $t9, $t1
/* 1F98 */ lw     $v0, 0x0($v1)
.L1F9C:
/* 1F9C */ lb     $t3, 0x14($v0)
/* 1FA0 */ bnel   $a1, $t3, .L2004
/* 1FA4 */ lwc1   $f6, 0x0($v0)
/* 1FA8 */ lwc1   $f4, 0x0($v0)
/* 1FAC */ sub.s  $f2, $f4, $f22
/* 1FB0 */ c.le.s $f14, $f2
/* 1FB4 */ nop
/* 1FB8 */ bc1fl  .L1FCC
/* 1FBC */ neg.s  $f12, $f2
/* 1FC0 */ b      .L1FCC
/* 1FC4 */ mov.s  $f12, $f2
/* 1FC8 */ neg.s  $f12, $f2
.L1FCC:
/* 1FCC */ c.le.s $f14, $f18
/* 1FD0 */ nop
/* 1FD4 */ bc1fl  .L1FE8
/* 1FD8 */ neg.s  $f0, $f18
/* 1FDC */ b      .L1FE8
/* 1FE0 */ mov.s  $f0, $f18
/* 1FE4 */ neg.s  $f0, $f18
.L1FE8:
/* 1FE8 */ c.lt.s $f12, $f0
/* 1FEC */ nop
/* 1FF0 */ bc1fl  .L2058
/* 1FF4 */ lw     $v0, 0x4($v1)
/* 1FF8 */ b      .L2054
/* 1FFC */ mov.s  $f18, $f2
/* 2000 */ lwc1   $f6, 0x0($v0)
.L2004:
/* 2004 */ sub.s  $f2, $f6, $f22
/* 2008 */ c.le.s $f14, $f2
/* 200C */ nop
/* 2010 */ bc1fl  .L2024
/* 2014 */ neg.s  $f12, $f2
/* 2018 */ b      .L2024
/* 201C */ mov.s  $f12, $f2
/* 2020 */ neg.s  $f12, $f2
.L2024:
/* 2024 */ c.le.s $f14, $f16
/* 2028 */ nop
/* 202C */ bc1fl  .L2040
/* 2030 */ neg.s  $f0, $f16
/* 2034 */ b      .L2040
/* 2038 */ mov.s  $f0, $f16
/* 203C */ neg.s  $f0, $f16
.L2040:
/* 2040 */ c.lt.s $f12, $f0
/* 2044 */ nop
/* 2048 */ bc1fl  .L2058
/* 204C */ lw     $v0, 0x4($v1)
/* 2050 */ mov.s  $f16, $f2
.L2054:
/* 2054 */ lw     $v0, 0x4($v1)
.L2058:
/* 2058 */ addiu  $v1, $v1, 0x8
/* 205C */ lb     $t4, 0x14($v0)
/* 2060 */ lwc1   $f8, 0x0($v0)
/* 2064 */ bne    $a1, $t4, .L20BC
/* 2068 */ sub.s  $f2, $f8, $f22
/* 206C */ c.le.s $f14, $f2
/* 2070 */ nop
/* 2074 */ bc1fl  .L2088
/* 2078 */ neg.s  $f12, $f2
/* 207C */ b      .L2088
/* 2080 */ mov.s  $f12, $f2
/* 2084 */ neg.s  $f12, $f2
.L2088:
/* 2088 */ c.le.s $f14, $f18
/* 208C */ nop
/* 2090 */ bc1fl  .L20A4
/* 2094 */ neg.s  $f0, $f18
/* 2098 */ b      .L20A4
/* 209C */ mov.s  $f0, $f18
/* 20A0 */ neg.s  $f0, $f18
.L20A4:
/* 20A4 */ c.lt.s $f12, $f0
/* 20A8 */ nop
/* 20AC */ bc1f   .L2108
/* 20B0 */ nop
/* 20B4 */ b      .L2108
/* 20B8 */ mov.s  $f18, $f2
.L20BC:
/* 20BC */ c.le.s $f14, $f2
/* 20C0 */ nop
/* 20C4 */ bc1fl  .L20D8
/* 20C8 */ neg.s  $f12, $f2
/* 20CC */ b      .L20D8
/* 20D0 */ mov.s  $f12, $f2
/* 20D4 */ neg.s  $f12, $f2
.L20D8:
/* 20D8 */ c.le.s $f14, $f16
/* 20DC */ nop
/* 20E0 */ bc1fl  .L20F4
/* 20E4 */ neg.s  $f0, $f16
/* 20E8 */ b      .L20F4
/* 20EC */ mov.s  $f0, $f16
/* 20F0 */ neg.s  $f0, $f16
.L20F4:
/* 20F4 */ c.lt.s $f12, $f0
/* 20F8 */ nop
/* 20FC */ bc1f   .L2108
/* 2100 */ nop
/* 2104 */ mov.s  $f16, $f2
.L2108:
/* 2108 */ bnel   $v1, $a2, .L1F9C
/* 210C */ lw     $v0, 0x0($v1)
.L2110:
/* 2110 */ c.eq.s $f18, $f20
.L2114:
/* 2114 */ or     $v0, $zero, $zero
/* 2118 */ bc1tl  .L212C
/* 211C */ c.eq.s $f16, $f20
/* 2120 */ b      .L2160
/* 2124 */ swc1   $f18, 0x0($t0)
/* 2128 */ c.eq.s $f16, $f20
.L212C:
/* 212C */ addiu  $v0, $zero, 0x1
/* 2130 */ lui    $at, 0x447A
/* 2134 */ bc1tl  .L2148
/* 2138 */ mtc1   $at, $f10
/* 213C */ b      .L2160
/* 2140 */ swc1   $f16, 0x0($t0)
/* 2144 */ mtc1   $at, $f10
.L2148:
/* 2148 */ b      .L215C
/* 214C */ swc1   $f10, 0x0($t0)
.L2150:
/* 2150 */ mtc1   $zero, $f4
/* 2154 */ nop
/* 2158 */ swc1   $f4, 0x0($t0)
.L215C:
/* 215C */ or     $v0, $zero, $zero
.L2160:
/* 2160 */ lw     $ra, 0x3C($sp)
/* 2164 */ ldc1   $f20, 0x20($sp)
/* 2168 */ ldc1   $f22, 0x28($sp)
/* 216C */ lw     $s0, 0x34($sp)
/* 2170 */ jr     $ra
/* 2174 */ addiu  $sp, $sp, 0x78

# sounds for animation events; returns one bit for each foot
glabel DBPointMum_playAnimSounds
/* 2178 */ lui    $gp, 0x0
/* 217C */ ori    $gp, $gp, 0x0
/* 2180 */ nop
/* 2184 */ addiu  $sp, $sp, -0x50
/* 2188 */ sw     $s4, 0x38($sp)
/* 218C */ sw     $s0, 0x28($sp)
/* 2190 */ or     $s0, $a1, $zero
/* 2194 */ or     $s4, $a0, $zero
/* 2198 */ sw     $ra, 0x4C($sp)
/* 219C */ sw     $gp, 0x48($sp)
/* 21A0 */ sw     $s7, 0x44($sp)
/* 21A4 */ sw     $s6, 0x40($sp)
/* 21A8 */ sw     $s5, 0x3C($sp)
/* 21AC */ sw     $s3, 0x34($sp)
/* 21B0 */ sw     $s2, 0x30($sp)
/* 21B4 */ sw     $s1, 0x2C($sp)
/* 21B8 */ lb     $v1, 0x1B($s0)
/* 21BC */ lw     $s7, 0xB8($s4)
/* 21C0 */ or     $s1, $zero, $zero
/* 21C4 */ blez   $v1, .L2360
/* 21C8 */ nop
/* 21CC */ lw     $s6, GOT_data($gp)
/* 21D0 */ or     $s3, $s0, $zero
/* 21D4 */ lw     $s5, GOT_gDLL_amsfx($gp)
/* 21D8 */ addiu  $s6, $s6, %lo(data_10)
/* 21DC */ lbu    $t6, 0x13($s3)
.L21E0:
/* 21E0 */ sltiu  $at, $t6, 0xB
/* 21E4 */ beql   $at, $zero, .L2350
/* 21E8 */ addu   $a0, $v1, $s0
/* 21EC */ lw     $at, GOT_ro($gp)
/* 21F0 */ sll    $t6, $t6, 2
/* 21F4 */ addu   $at, $at, $t6
/* 21F8 */ lw     $t6, %lo(jtbl_1B0)($at)
/* 21FC */ addu   $t6, $t6, $gp
/* 2200 */ jr     $t6
/* 2204 */ nop
.L2208:
/* 2208 */ lw     $t7, 0x0($s5)
/* 220C */ sw     $zero, 0x10($sp)
/* 2210 */ sw     $zero, 0x14($sp)
/* 2214 */ sw     $zero, 0x18($sp)
/* 2218 */ lw     $t8, 0x0($t7)
/* 221C */ or     $a0, $s4, $zero
/* 2220 */ addiu  $a1, $zero, 0xA50
/* 2224 */ lw     $t9, 0xC($t8)  # gDLL_amsfx[2]
/* 2228 */ addiu  $a2, $zero, 0x7F
/* 222C */ or     $a3, $zero, $zero
/* 2230 */ jalr   $t9
/* 2234 */ nop
/* 2238 */ lb     $v1, 0x1B($s0)
/* 223C */ lw     $gp, 0x48($sp)
/* 2240 */ b      .L2350
/* 2244 */ addu   $a0, $v1, $s0
.L2248:
/* 2248 */ lw     $t0, 0x0($s5)
/* 224C */ sw     $zero, 0x10($sp)
/* 2250 */ sw     $zero, 0x14($sp)
/* 2254 */ sw     $zero, 0x18($sp)
/* 2258 */ lw     $t1, 0x0($t0)
/* 225C */ or     $a0, $s4, $zero
/* 2260 */ addiu  $a1, $zero, 0xAC8
/* 2264 */ lw     $t9, 0xC($t1)  # gDLL_amsfx[2]
/* 2268 */ addiu  $a2, $zero, 0x7F
/* 226C */ or     $a3, $zero, $zero
/* 2270 */ jalr   $t9
/* 2274 */ nop
/* 2278 */ lb     $v1, 0x1B($s0)
/* 227C */ lw     $gp, 0x48($sp)
/* 2280 */ b      .L2350
/* 2284 */ addu   $a0, $v1, $s0
.L2288:
/* 2288 */ lw     $t2, 0x0($s5)
/* 228C */ sw     $zero, 0x10($sp)
/* 2290 */ sw     $zero, 0x14($sp)
/* 2294 */ sw     $zero, 0x18($sp)
/* 2298 */ lw     $t3, 0x0($t2)
/* 229C */ or     $a0, $s4, $zero
/* 22A0 */ addiu  $a1, $zero, 0xAC9
/* 22A4 */ lw     $t9, 0xC($t3)  # gDLL_amsfx[2]
/* 22A8 */ addiu  $a2, $zero, 0x7F
/* 22AC */ or     $a3, $zero, $zero
/* 22B0 */ jalr   $t9
/* 22B4 */ nop
/* 22B8 */ lb     $v1, 0x1B($s0)
/* 22BC */ lw     $gp, 0x48($sp)
/* 22C0 */ b      .L2350
/* 22C4 */ addu   $a0, $v1, $s0
.L22C8:
/* 22C8 */ lw     $t9, GOT_mathRnd($gp)
/* 22CC */ or     $a0, $zero, $zero
/* 22D0 */ addiu  $a1, $zero, 0x2
/* 22D4 */ jalr   $t9
/* 22D8 */ addiu  $s2, $s7, 0x4B8
/* 22DC */ lw     $gp, 0x48($sp)
/* 22E0 */ sll    $t4, $v0, 2
/* 22E4 */ addu   $a2, $s6, $t4
/* 22E8 */ lw     $t9, GOT_objStartJawSoundFrom($gp)
/* 22EC */ or     $a0, $s4, $zero
/* 22F0 */ or     $a1, $s2, $zero
/* 22F4 */ jalr   $t9
/* 22F8 */ or     $a3, $zero, $zero
/* 22FC */ lb     $v1, 0x1B($s0)
/* 2300 */ lw     $gp, 0x48($sp)
/* 2304 */ b      .L2350
/* 2308 */ addu   $a0, $v1, $s0
.L230C:
/* 230C */ ori    $t5, $s1, 0x1
/* 2310 */ andi   $s1, $t5, 0xFF
/* 2314 */ b      .L2350
/* 2318 */ addu   $a0, $v1, $s0
.L231C:
/* 231C */ ori    $t7, $s1, 0x2
/* 2320 */ andi   $s1, $t7, 0xFF
/* 2324 */ b      .L2350
/* 2328 */ addu   $a0, $v1, $s0
.L232C:
/* 232C */ ori    $t0, $s1, 0x4
/* 2330 */ andi   $s1, $t0, 0xFF
/* 2334 */ b      .L2350
/* 2338 */ addu   $a0, $v1, $s0
.L233C:
/* 233C */ ori    $t2, $s1, 0x8
/* 2340 */ andi   $s1, $t2, 0xFF
/* 2344 */ b      .L2350
/* 2348 */ addu   $a0, $v1, $s0
.L234C:
/* 234C */ addu   $a0, $v1, $s0
.L2350:
/* 2350 */ addiu  $s3, $s3, 0x1
/* 2354 */ sltu   $at, $s3, $a0
/* 2358 */ bnel   $at, $zero, .L21E0
/* 235C */ lbu    $t6, 0x13($s3)
.L2360:
/* 2360 */ beqz   $s1, .L239C
/* 2364 */ lw     $s5, GOT_gDLL_amsfx($gp)
/* 2368 */ lw     $t9, 0x0($s5)
/* 236C */ sw     $zero, 0x10($sp)
/* 2370 */ sw     $zero, 0x14($sp)
/* 2374 */ sw     $zero, 0x18($sp)
/* 2378 */ lw     $t4, 0x0($t9)
/* 237C */ or     $a0, $s4, $zero
/* 2380 */ addiu  $a1, $zero, 0xA73
/* 2384 */ lw     $t9, 0xC($t4)  # gDLL_amsfx[2]
/* 2388 */ addiu  $a2, $zero, 0x7F
/* 238C */ or     $a3, $zero, $zero
/* 2390 */ jalr   $t9
/* 2394 */ nop
/* 2398 */ lw     $gp, 0x48($sp)
.L239C:
/* 239C */ or     $v0, $s1, $zero
/* 23A0 */ lw     $ra, 0x4C($sp)
/* 23A4 */ lw     $s0, 0x28($sp)
/* 23A8 */ lw     $s1, 0x2C($sp)
/* 23AC */ lw     $s2, 0x30($sp)
/* 23B0 */ lw     $s3, 0x34($sp)
/* 23B4 */ lw     $s4, 0x38($sp)
/* 23B8 */ lw     $s5, 0x3C($sp)
/* 23BC */ lw     $s6, 0x40($sp)
/* 23C0 */ lw     $s7, 0x44($sp)
/* 23C4 */ jr     $ra
/* 23C8 */ addiu  $sp, $sp, 0x50

# turns a joint half the way to an angle, limited to 0x1555
glabel DBPointMum_bendJoint
/* 23CC */ lui    $gp, 0x0
/* 23D0 */ ori    $gp, $gp, 0x0
/* 23D4 */ nop
/* 23D8 */ addiu  $sp, $sp, -0x20
/* 23DC */ sw     $a1, 0x24($sp)
/* 23E0 */ sll    $t6, $a1, 16
/* 23E4 */ sra    $a1, $t6, 16
/* 23E8 */ sw     $ra, 0x1C($sp)
/* 23EC */ sw     $gp, 0x18($sp)
/* 23F0 */ sw     $a2, 0x28($sp)
/* 23F4 */ sw     $a3, 0x2C($sp)
/* 23F8 */ lw     $t9, GOT_objFindJoint($gp)
/* 23FC */ jalr   $t9
/* 2400 */ nop
/* 2404 */ lw     $gp, 0x18($sp)
/* 2408 */ beqz   $v0, .L24A0
/* 240C */ lh     $a1, 0x2A($sp)
/* 2410 */ lh     $v1, 0x2($v0)
/* 2414 */ lh     $a0, 0x0($v0)
/* 2418 */ addiu  $t5, $zero, -0x1555
/* 241C */ subu   $t8, $a1, $v1
/* 2420 */ sra    $t9, $t8, 1
/* 2424 */ addu   $t0, $v1, $t9
/* 2428 */ sh     $t0, 0x2($v0)
/* 242C */ lh     $t1, 0x2E($sp)
/* 2430 */ lh     $v1, 0x2($v0)
/* 2434 */ addiu  $t6, $zero, -0x1555
/* 2438 */ subu   $t2, $t1, $a0
/* 243C */ sra    $t3, $t2, 1
/* 2440 */ addu   $t4, $a0, $t3
/* 2444 */ slti   $at, $v1, -0x1555
/* 2448 */ beqz   $at, .L2458
/* 244C */ sh     $t4, 0x0($v0)
/* 2450 */ b      .L2470
/* 2454 */ sh     $t5, 0x2($v0)
.L2458:
/* 2458 */ slti   $at, $v1, 0x1556
/* 245C */ bnez   $at, .L246C
/* 2460 */ or     $a0, $v1, $zero
/* 2464 */ b      .L246C
/* 2468 */ addiu  $a0, $zero, 0x1555
.L246C:
/* 246C */ sh     $a0, 0x2($v0)
.L2470:
/* 2470 */ lh     $v1, 0x2($v0)
/* 2474 */ slti   $at, $v1, -0x1555
/* 2478 */ beql   $at, $zero, .L248C
/* 247C */ slti   $at, $v1, 0x1556
/* 2480 */ b      .L24A0
/* 2484 */ sh     $t6, 0x2($v0)
/* 2488 */ slti   $at, $v1, 0x1556
.L248C:
/* 248C */ bnez   $at, .L249C
/* 2490 */ or     $a0, $v1, $zero
/* 2494 */ b      .L249C
/* 2498 */ addiu  $a0, $zero, 0x1555
.L249C:
/* 249C */ sh     $a0, 0x2($v0)
.L24A0:
/* 24A0 */ lw     $ra, 0x1C($sp)
/* 24A4 */ addiu  $sp, $sp, 0x20
/* 24A8 */ jr     $ra
/* 24AC */ nop

dll_rodata
ro_0:
    .asciz " ACt Number %i "
    .balign 4
    .asciz " Running Mummy "
    .balign 4
    .asciz " Set OPERATION BIT %i  "
    .balign 4
    .asciz " Menu operation Activated  %i "
    .balign 4
    .asciz " Bit Set "
    .balign 4
    .asciz " No Bits Drowned %i \n"
    .balign 4
    .asciz " Linking TO Object "
    .balign 4
    .asciz " Build Nest "
    .balign 4
    .word 0x20742000
    .asciz " KeyPressy "
    .balign 4
    .asciz " A Button "
    .balign 4
    .asciz " B button "
    .balign 4
    .asciz " Trying Again "
    .balign 4
    .asciz " Error Could not find node "
    .balign 4
    .asciz "Got Curve "
    .balign 4
    .asciz " Could Not Find Curve "
    .balign 4
    .asciz " PathId %i Loc id %i \n"
    .balign 4
    .asciz " Tangent 1 %f %f %f \n"
    .balign 4
    .asciz " Tangent 2 %f %f %f \n"
    .balign 4
    .asciz "t value %f "
    .balign 4
    .asciz "Turning %i "
    .balign 4
ro_178:
    .word 0x3B83126F  # 0.004f
ro_17C:
    .word 0x3BA3D70A  # 0.005f
ro_180:
    .word 0x3B83126F  # 0.004f
ro_184:
    .word 0x3B83126F  # 0.004f
ro_188:
    .word 0xBBA3D70A  # -0.005f
ro_18C:
    .word 0x3BA3D70A  # 0.005f
ro_190:
    .word 0xBC23D70A  # -0.01f
ro_194:
    .word 0x3B83126F  # 0.004f
ro_198:
    .word 0x4684D000  # 17000f
ro_19C:
    .word 0x3B83126F  # 0.004f
ro_1A0:
    .word 0x3B83126F  # 0.004f
ro_1A4:
    .word 0x3B83126F  # 0.004f
ro_1A8:
    .word 0x3E4CCCCD  # 0.2f
ro_1AC:
    .word 0x461C4000  # 10000f
jtbl_1B0:
    .gpword .L2208
    .gpword .L230C
    .gpword .L231C
    .gpword .L232C
    .gpword .L233C
    .gpword .L234C
    .gpword .L234C
    .gpword .L2248
    .gpword .L234C
    .gpword .L2288
    .gpword .L22C8
    .word 0x00000000

dll_data
data_0:
    .word 0x00000010
    .word 0x3B449BA6  # 0.003f
    .word 0x00000011
    .word 0x3B83126F  # 0.004f
data_10:
    .word 0x0A4E1000
    .word 0x0A4F1000
    .word 0x0A501000
    .word 0x00000000
    .word 0x00000000
    .word 0xC1F00000  # -30f
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x41F00000  # 30f
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0xC1F00000  # -30f
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x41F00000  # 30f
    .word 0x00000000
    .word 0x40F00000  # 7.5f
    .word 0x40F00000  # 7.5f
data_64:
    .word 0x00000000
    .word 0x00000000
    .word 0xC1F00000  # -30f
    .word 0x00000000
    .word 0x00000000
    .word 0x41F00000  # 30f
data_7C:
    .word 0x41000000  # 8f
    .word 0x41000000  # 8f
data_84:
    .word 0x0000001B
    .word 0x039B0003
    .word 0xFFFF0000
    .word 0x00000000
    .word 0x00000080
    .word 0x086D0004
    .word 0x00070000
    .word 0x00000000
    .word 0x000000A0
    .word 0x039C0009
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0xFFFF0009
    .word 0xFFFF0000
    .word 0x00000000
data_C4:
    .word 0x00000040
    .word 0x047EFFFF
    .word 0xFFFF0000
    .word 0x00000000
    .word 0x00000000
    .word 0x041FFFFF
    .word 0xFFFF0000
    .word 0x00000000
    .word 0x00000004
    .word 0xFFFFFFFF
    .word 0x00090000
    .word 0x00000000
    .word 0x0000000A
    .word 0xFFFF000A
    .word 0x000B0000
    .word 0x00000000
    .word 0x00000004
    .word 0xFFFF000C
    .word 0xFFFF0000
    .word 0x00000000
data_114:
    .word 0x000000C0
    .word 0x03FFFFFF
    .word 0xFFFF0000
    .word 0x00000000
    .word 0x000000A0
    .word 0x039EFFFF
    .word 0x00020000
    .word 0x00000000
    .word 0x00000080
    .word 0xFFFF0002
    .word 0xFFFF0000
    .word 0x00000000
    .word 0x00000000
    .word 0xFFFFFFFF
    .word 0xFFFF0000
    .word 0x00000000
data_154:
    .word 0x000F000F
    .word 0x00000000
    .word 0x00000000

dll_bss
bss_0: .space 0x10
