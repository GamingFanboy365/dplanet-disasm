# DLL 381 (id 0x80AC): RobotAnimPatrol (objects: RobotAnimPatrol, RobotAnimPatro2)
# text 0x35F0, rodata 0xC0, data 0x30, bss 0x10
.include "dll.inc"

dll_header 7, 1, 1
dll_ctor   RobotAnimPatrol_ctor
dll_dtor   RobotAnimPatrol_dtor
dll_export RobotAnimPatrol_setup  # 0
dll_export RobotAnimPatrol_control  # 1
dll_export RobotAnimPatrol_update  # 2
dll_export RobotAnimPatrol_print  # 3
dll_export RobotAnimPatrol_free  # 4
dll_export RobotAnimPatrol_getModelFlags  # 5
dll_export RobotAnimPatrol_getStateSize  # 6
dll_header_end

dll_got
got_import texFreeTexture, 0x10
got_import bitTableGet, 0x14
got_import objAllocMessages, 0x18
got_import texLoad, 0x1C
got_import objNewPlacement, 0x20
got_import objSetupObject, 0x24
got_import objGetWorldPosition, 0x28
got_import mathRnd, 0x2C
got_import objSetAnim, 0x30
got_import gDLL_objcollide, 0x34
got_import objAddObjectType, 0x38
got_import objHitsOn, 0x3C
got_import diPrintf, 0x40
got_import D_8008C950, 0x44
got_import objGetHit, 0x48
got_import gDLL_amsfx, 0x4C
got_import objGetPlayer, 0x50
got_import objDrawModel, 0x54
got_import objGetMatrix, 0x58
got_import modelAnimate, 0x5C
got_import D_80092A70, 0x60
got_import D_80092A74, 0x64
got_import objCalcOpacity, 0x68
got_import vec3fRotate, 0x6C
got_import objFreeObject, 0x70
got_import objFreeObjectType, 0x74
got_import objFindNearestById, 0x78
got_import arctan2f, 0x7C
got_import mathSinF, 0x80
got_import D_8008C958, 0x84
got_import sqrtf, 0x88
got_import vec3fRotateYpr, 0x8C
got_import dllLoad, 0x90
got_import gDLL_partfx, 0x94
got_import dllFree, 0x98
got_import objAdvanceAnim, 0x9C
got_import objFindJoint, 0xA0
got_import voxWorldToCell, 0xA4
got_import voxLineOfSight, 0xA8
got_import voxCellToWorld, 0xAC
got_import objFindTexture, 0xB0
got_import texSetup, 0xB4
got_import dlSetPrimColour, 0xB8
got_import camPushTransform, 0xBC
got_import bcopy, 0xC0
got_import dlTriangles, 0xC4
got_import mathCosF, 0xC8
got_import hitCheckLine, 0xCC
got_import objPopMessage, 0xD0
got_import bitTableSet, 0xD4
got_import objListRemove, 0xD8
got_import guNormalize, 0xDC
dll_gp_relocs
    .word RobotAnimPatrol_dtor
    .word RobotAnimPatrol_setup
    .word RobotAnimPatrol_control
    .word RobotAnimPatrol_update
    .word RobotAnimPatrol_print
    .word RobotAnimPatrol_free
    .word RobotAnimPatrol_seqCallback
    .word RobotAnimPatrol_seesPlayer
    .word RobotAnimPatrol_shoot
    .word RobotAnimPatrol_updateGun
    .word RobotAnimPatrol_aimGun
    .word RobotAnimPatrol_updateLight
    .word RobotAnimPatrol_drawBeam
    .word RobotAnimPatrol_traceBeam
    .word RobotAnimPatrol_handleMessages
    .word RobotAnimPatrol_crash
    .word RobotAnimPatrol_startSparks
    .word RobotAnimPatrol_updateSparks
    .word RobotAnimPatrol_anglesFromVector
    .word RobotAnimPatrol_vectorFromAngles
    .word RobotAnimPatrol_createLight
dll_data_relocs
dll_got_end

dll_text

glabel RobotAnimPatrol_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel RobotAnimPatrol_dtor
/* 000C */ lui    $gp, 0x0
/* 0010 */ ori    $gp, $gp, 0x0
/* 0014 */ nop
/* 0018 */ addiu  $sp, $sp, -0x20
/* 001C */ sw     $ra, 0x1C($sp)
/* 0020 */ sw     $gp, 0x18($sp)
/* 0024 */ sw     $a0, 0x20($sp)
/* 0028 */ lw     $a0, GOT_bss($gp)
/* 002C */ lw     $a0, %lo(bss_0)($a0)
/* 0030 */ beqz   $a0, .L50
/* 0034 */ nop
/* 0038 */ lw     $t9, GOT_texFreeTexture($gp)
/* 003C */ jalr   $t9
/* 0040 */ nop
/* 0044 */ lw     $gp, 0x18($sp)
/* 0048 */ lw     $at, GOT_bss($gp)
/* 004C */ sw     $zero, %lo(bss_0)($at)
.L50:
/* 0050 */ lw     $a0, GOT_bss($gp)
/* 0054 */ lw     $a0, %lo(bss_4)($a0)
/* 0058 */ beqz   $a0, .L78
/* 005C */ nop
/* 0060 */ lw     $t9, GOT_texFreeTexture($gp)
/* 0064 */ jalr   $t9
/* 0068 */ nop
/* 006C */ lw     $gp, 0x18($sp)
/* 0070 */ lw     $at, GOT_bss($gp)
/* 0074 */ sw     $zero, %lo(bss_4)($at)
.L78:
/* 0078 */ lw     $a0, GOT_bss($gp)
/* 007C */ lw     $a0, %lo(bss_8)($a0)
/* 0080 */ beql   $a0, $zero, .LA4
/* 0084 */ lw     $ra, 0x1C($sp)
/* 0088 */ lw     $t9, GOT_texFreeTexture($gp)
/* 008C */ jalr   $t9
/* 0090 */ nop
/* 0094 */ lw     $gp, 0x18($sp)
/* 0098 */ lw     $at, GOT_bss($gp)
/* 009C */ sw     $zero, %lo(bss_8)($at)
/* 00A0 */ lw     $ra, 0x1C($sp)
.LA4:
/* 00A4 */ addiu  $sp, $sp, 0x20
/* 00A8 */ jr     $ra
/* 00AC */ nop

# export 0
glabel RobotAnimPatrol_setup
/* 00B0 */ lui    $gp, 0x0
/* 00B4 */ ori    $gp, $gp, 0x0
/* 00B8 */ nop
/* 00BC */ addiu  $sp, $sp, -0x68
/* 00C0 */ sw     $s1, 0x24($sp)
/* 00C4 */ or     $s1, $a0, $zero
/* 00C8 */ sw     $ra, 0x2C($sp)
/* 00CC */ sw     $gp, 0x28($sp)
/* 00D0 */ sw     $s0, 0x20($sp)
/* 00D4 */ sw     $a1, 0x6C($sp)
/* 00D8 */ sw     $a2, 0x70($sp)
/* 00DC */ lw     $s0, 0xB8($s1)
/* 00E0 */ addiu  $t6, $zero, 0x5
/* 00E4 */ sb     $t6, 0x3B($sp)
/* 00E8 */ sb     $zero, 0x358($s0)
/* 00EC */ lw     $t7, 0x6C($sp)
/* 00F0 */ addiu  $at, $zero, -0x1
/* 00F4 */ lh     $a2, 0x1E($t7)
/* 00F8 */ beql   $a2, $at, .L12C
/* 00FC */ lbu    $t0, 0x358($s0)
/* 0100 */ lw     $t9, GOT_bitTableGet($gp)
/* 0104 */ or     $a0, $a2, $zero
/* 0108 */ jalr   $t9
/* 010C */ nop
/* 0110 */ beqz   $v0, .L128
/* 0114 */ lw     $gp, 0x28($sp)
/* 0118 */ lbu    $t8, 0x358($s0)
/* 011C */ ori    $t9, $t8, 0x1
/* 0120 */ b      .L470
/* 0124 */ sb     $t9, 0x358($s0)
.L128:
/* 0128 */ lbu    $t0, 0x358($s0)
.L12C:
/* 012C */ or     $a0, $s1, $zero
/* 0130 */ addiu  $a1, $zero, 0x4
/* 0134 */ andi   $t1, $t0, 0xFFFE
/* 0138 */ sb     $t1, 0x358($s0)
/* 013C */ lw     $t9, GOT_objAllocMessages($gp)
/* 0140 */ jalr   $t9
/* 0144 */ nop
/* 0148 */ lw     $gp, 0x28($sp)
/* 014C */ lw     $t2, GOT_text($gp)
/* 0150 */ lw     $t3, GOT_bss($gp)
/* 0154 */ addiu  $t2, $t2, %lo(RobotAnimPatrol_seqCallback)
/* 0158 */ sw     $t2, 0xBC($s1)
/* 015C */ lw     $t3, %lo(bss_0)($t3)
/* 0160 */ bnez   $t3, .L184
/* 0164 */ nop
/* 0168 */ lw     $t9, GOT_texLoad($gp)
/* 016C */ addiu  $a0, $zero, 0x127
/* 0170 */ jalr   $t9
/* 0174 */ nop
/* 0178 */ lw     $gp, 0x28($sp)
/* 017C */ lw     $at, GOT_bss($gp)
/* 0180 */ sw     $v0, %lo(bss_0)($at)
.L184:
/* 0184 */ lw     $t4, GOT_bss($gp)
/* 0188 */ lw     $t4, %lo(bss_4)($t4)
/* 018C */ bnez   $t4, .L1B0
/* 0190 */ nop
/* 0194 */ lw     $t9, GOT_texLoad($gp)
/* 0198 */ addiu  $a0, $zero, 0x16B
/* 019C */ jalr   $t9
/* 01A0 */ nop
/* 01A4 */ lw     $gp, 0x28($sp)
/* 01A8 */ lw     $at, GOT_bss($gp)
/* 01AC */ sw     $v0, %lo(bss_4)($at)
.L1B0:
/* 01B0 */ lw     $t5, GOT_bss($gp)
/* 01B4 */ lw     $t5, %lo(bss_8)($t5)
/* 01B8 */ bnel   $t5, $zero, .L1E0
/* 01BC */ lw     $a0, 0x0($s0)
/* 01C0 */ lw     $t9, GOT_texLoad($gp)
/* 01C4 */ addiu  $a0, $zero, 0x16E
/* 01C8 */ jalr   $t9
/* 01CC */ nop
/* 01D0 */ lw     $gp, 0x28($sp)
/* 01D4 */ lw     $at, GOT_bss($gp)
/* 01D8 */ sw     $v0, %lo(bss_8)($at)
/* 01DC */ lw     $a0, 0x0($s0)
.L1E0:
/* 01E0 */ bnez   $a0, .L270
/* 01E4 */ nop
/* 01E8 */ lw     $t9, GOT_objNewPlacement($gp)
/* 01EC */ addiu  $a0, $zero, 0x18
/* 01F0 */ addiu  $a1, $zero, 0xE5
/* 01F4 */ jalr   $t9
/* 01F8 */ nop
/* 01FC */ lwc1   $f4, 0xC($s1)
/* 0200 */ lw     $gp, 0x28($sp)
/* 0204 */ addiu  $t6, $zero, 0xE5
/* 0208 */ swc1   $f4, 0x8($v0)
/* 020C */ lwc1   $f6, 0x10($s1)
/* 0210 */ addiu  $t7, $zero, 0x2
/* 0214 */ addiu  $t8, $zero, 0x4
/* 0218 */ swc1   $f6, 0xC($v0)
/* 021C */ lwc1   $f8, 0x14($s1)
/* 0220 */ addiu  $t9, $zero, 0xFF
/* 0224 */ sh     $t6, 0x0($v0)
/* 0228 */ sb     $t7, 0x4($v0)
/* 022C */ sb     $t8, 0x5($v0)
/* 0230 */ sb     $t9, 0x7($v0)
/* 0234 */ swc1   $f8, 0x10($v0)
/* 0238 */ lw     $t9, GOT_objSetupObject($gp)
/* 023C */ lw     $t0, 0x30($s1)
/* 0240 */ or     $a0, $v0, $zero
/* 0244 */ or     $a1, $zero, $zero
/* 0248 */ addiu  $a2, $zero, -0x1
/* 024C */ addiu  $a3, $zero, -0x1
/* 0250 */ jalr   $t9
/* 0254 */ sw     $t0, 0x10($sp)
/* 0258 */ lw     $gp, 0x28($sp)
/* 025C */ sw     $v0, 0x0($s0)
/* 0260 */ lw     $at, GOT_ro($gp)
/* 0264 */ lwc1   $f10, %lo(ro_74)($at)
/* 0268 */ swc1   $f10, 0x8($v0)
/* 026C */ lw     $a0, 0x0($s0)
.L270:
/* 0270 */ lw     $t9, GOT_objGetWorldPosition($gp)
/* 0274 */ addiu  $a1, $a0, 0x18
/* 0278 */ addiu  $a2, $a0, 0x1C
/* 027C */ jalr   $t9
/* 0280 */ addiu  $a3, $a0, 0x20
/* 0284 */ lw     $t1, 0x0($s0)
/* 0288 */ lw     $gp, 0x28($sp)
/* 028C */ addiu  $t4, $zero, 0xC0
/* 0290 */ lw     $v0, 0x64($t1)
/* 0294 */ addiu  $t5, $zero, 0xFF
/* 0298 */ addiu  $t6, $zero, 0xFF
/* 029C */ beqz   $v0, .L2CC
/* 02A0 */ addiu  $t7, $zero, 0x1E
/* 02A4 */ lw     $t2, 0x30($v0)
/* 02A8 */ lui    $at, 0x4060
/* 02AC */ mtc1   $at, $f16
/* 02B0 */ ori    $t3, $t2, 0x50
/* 02B4 */ sw     $t3, 0x30($v0)
/* 02B8 */ sb     $t4, 0x3C($v0)
/* 02BC */ sb     $t5, 0x3D($v0)
/* 02C0 */ sb     $t6, 0x3E($v0)
/* 02C4 */ sb     $t7, 0x3F($v0)
/* 02C8 */ swc1   $f16, 0x0($v0)
.L2CC:
/* 02CC */ lw     $v0, 0x6C($sp)
/* 02D0 */ lw     $at, GOT_ro($gp)
/* 02D4 */ addiu  $a0, $zero, 0xF0
/* 02D8 */ lwc1   $f18, 0x8($v0)
/* 02DC */ addiu  $a1, $zero, 0x258
/* 02E0 */ swc1   $f18, 0x18($s0)
/* 02E4 */ lwc1   $f4, 0xC($v0)
/* 02E8 */ swc1   $f4, 0x1C($s0)
/* 02EC */ lwc1   $f6, 0x10($v0)
/* 02F0 */ swc1   $f6, 0x20($s0)
/* 02F4 */ lb     $t8, 0x18($v0)
/* 02F8 */ sll    $t9, $t8, 8
/* 02FC */ sh     $t9, 0x36($s0)
/* 0300 */ lh     $t0, 0x1A($v0)
/* 0304 */ sh     $t0, 0x38($s0)
/* 0308 */ lwc1   $f8, %lo(ro_78)($at)
/* 030C */ sh     $zero, 0x3C($s0)
/* 0310 */ sb     $zero, 0x52($s0)
/* 0314 */ swc1   $f8, 0x24($s0)
/* 0318 */ lw     $t9, GOT_mathRnd($gp)
/* 031C */ jalr   $t9
/* 0320 */ nop
/* 0324 */ lw     $gp, 0x28($sp)
/* 0328 */ addiu  $t1, $zero, 0x1
/* 032C */ sh     $v0, 0x40($s0)
/* 0330 */ sw     $zero, 0x4($s0)
/* 0334 */ sb     $zero, 0x10($s0)
/* 0338 */ sb     $zero, 0x11($s0)
/* 033C */ sb     $zero, 0x51($s0)
/* 0340 */ sb     $t1, 0x50($s0)
/* 0344 */ lh     $t2, 0x0($s1)
/* 0348 */ mtc1   $zero, $f0
/* 034C */ lui    $at, 0x4000
/* 0350 */ mtc1   $at, $f10
/* 0354 */ addiu  $t3, $zero, 0x400
/* 0358 */ sw     $zero, 0x9C($s0)
/* 035C */ sh     $zero, 0xA4($s0)
/* 0360 */ sh     $t3, 0x34($s0)
/* 0364 */ sb     $zero, 0xAA($s0)
/* 0368 */ sb     $zero, 0xAB($s0)
/* 036C */ sb     $zero, 0x359($s0)
/* 0370 */ sw     $zero, 0x8($s0)
/* 0374 */ sw     $zero, 0xC($s0)
/* 0378 */ sw     $t2, 0xA0($s0)
/* 037C */ swc1   $f0, 0xB4($s0)
/* 0380 */ swc1   $f0, 0xB8($s0)
/* 0384 */ swc1   $f10, 0x2C($s0)
/* 0388 */ lw     $t9, GOT_objSetAnim($gp)
/* 038C */ or     $a0, $s1, $zero
/* 0390 */ or     $a1, $zero, $zero
/* 0394 */ lui    $a2, 0x3F80
/* 0398 */ jalr   $t9
/* 039C */ or     $a3, $zero, $zero
/* 03A0 */ lw     $gp, 0x28($sp)
/* 03A4 */ addiu  $a0, $s0, 0xBC
/* 03A8 */ sw     $a0, 0x34($sp)
/* 03AC */ lw     $t4, GOT_gDLL_objcollide($gp)
/* 03B0 */ lui    $a2, 0x4
/* 03B4 */ ori    $a2, $a2, 0x83
/* 03B8 */ lw     $t4, 0x0($t4)
/* 03BC */ or     $a1, $zero, $zero
/* 03C0 */ addiu  $a3, $zero, 0x1
/* 03C4 */ lw     $t5, 0x0($t4)
/* 03C8 */ lw     $t9, 0x4($t5)  # gDLL_objcollide[0]
/* 03CC */ jalr   $t9
/* 03D0 */ nop
/* 03D4 */ lw     $gp, 0x28($sp)
/* 03D8 */ addiu  $t6, $sp, 0x3B
/* 03DC */ sw     $t6, 0x10($sp)
/* 03E0 */ lw     $t7, GOT_gDLL_objcollide($gp)
/* 03E4 */ lw     $a2, GOT_data($gp)
/* 03E8 */ lw     $a3, GOT_data($gp)
/* 03EC */ lw     $t7, 0x0($t7)
/* 03F0 */ lw     $a0, 0x34($sp)
/* 03F4 */ addiu  $a1, $zero, 0x1
/* 03F8 */ lw     $t8, 0x0($t7)
/* 03FC */ addiu  $a2, $a2, %lo(data_20)
/* 0400 */ addiu  $a3, $a3, %lo(data_2C)
/* 0404 */ lw     $t9, 0xC($t8)  # gDLL_objcollide[2]
/* 0408 */ jalr   $t9
/* 040C */ nop
/* 0410 */ lw     $gp, 0x28($sp)
/* 0414 */ or     $a0, $s1, $zero
/* 0418 */ addiu  $a1, $zero, 0x18
/* 041C */ lw     $t9, GOT_objAddObjectType($gp)
/* 0420 */ jalr   $t9
/* 0424 */ nop
/* 0428 */ lw     $gp, 0x28($sp)
/* 042C */ or     $a0, $s1, $zero
/* 0430 */ addiu  $a1, $zero, 0x4
/* 0434 */ lw     $t9, GOT_objAddObjectType($gp)
/* 0438 */ jalr   $t9
/* 043C */ nop
/* 0440 */ lw     $gp, 0x28($sp)
/* 0444 */ addiu  $a0, $s0, 0x31C
/* 0448 */ lw     $t9, GOT_text($gp)
/* 044C */ addiu  $t9, $t9, %lo(RobotAnimPatrol_clearSparks)
/* 0450 */ jalr   $t9
/* 0454 */ nop
/* 0458 */ lw     $gp, 0x28($sp)
/* 045C */ or     $a0, $s1, $zero
/* 0460 */ lw     $t9, GOT_objHitsOn($gp)
/* 0464 */ jalr   $t9
/* 0468 */ nop
/* 046C */ lw     $gp, 0x28($sp)
.L470:
/* 0470 */ lw     $ra, 0x2C($sp)
/* 0474 */ lw     $s0, 0x20($sp)
/* 0478 */ lw     $s1, 0x24($sp)
/* 047C */ jr     $ra
/* 0480 */ addiu  $sp, $sp, 0x68

# export 1
glabel RobotAnimPatrol_control
/* 0484 */ lui    $gp, 0x0
/* 0488 */ ori    $gp, $gp, 0x0
/* 048C */ nop
/* 0490 */ addiu  $sp, $sp, -0x28
/* 0494 */ sw     $s0, 0x14($sp)
/* 0498 */ or     $s0, $a0, $zero
/* 049C */ sw     $ra, 0x1C($sp)
/* 04A0 */ sw     $gp, 0x18($sp)
/* 04A4 */ lw     $t9, GOT_diPrintf($gp)
/* 04A8 */ lw     $a3, 0xB8($s0)
/* 04AC */ lw     $a0, GOT_ro($gp)
/* 04B0 */ sw     $a3, 0x24($sp)
/* 04B4 */ jalr   $t9
/* 04B8 */ addiu  $a0, $a0, %lo(ro_0)
/* 04BC */ lw     $a3, 0x24($sp)
/* 04C0 */ lw     $gp, 0x18($sp)
/* 04C4 */ lbu    $t6, 0x358($a3)
/* 04C8 */ andi   $t7, $t6, 0x1
/* 04CC */ bnel   $t7, $zero, .L55C
/* 04D0 */ lw     $ra, 0x1C($sp)
/* 04D4 */ lw     $t8, GOT_D_8008C950($gp)
/* 04D8 */ lbu    $v0, 0xAB($a3)
/* 04DC */ lbu    $t8, 0x0($t8)
/* 04E0 */ beqz   $v0, .L508
/* 04E4 */ sb     $t8, 0x50($a3)
/* 04E8 */ lw     $t9, GOT_text($gp)
/* 04EC */ or     $a0, $s0, $zero
/* 04F0 */ or     $a1, $a3, $zero
/* 04F4 */ addiu  $t9, $t9, %lo(RobotAnimPatrol_crash)
/* 04F8 */ jalr   $t9
/* 04FC */ or     $a2, $v0, $zero
/* 0500 */ b      .L558
/* 0504 */ lw     $gp, 0x18($sp)
.L508:
/* 0508 */ lw     $t9, 0xE0($s0)
/* 050C */ bnez   $t9, .L53C
/* 0510 */ nop
/* 0514 */ lwc1   $f4, 0x18($a3)
/* 0518 */ addiu  $t1, $zero, 0x1
/* 051C */ swc1   $f4, 0xC($s0)
/* 0520 */ lwc1   $f6, 0x1C($a3)
/* 0524 */ swc1   $f6, 0x10($s0)
/* 0528 */ lwc1   $f8, 0x20($a3)
/* 052C */ swc1   $f8, 0x14($s0)
/* 0530 */ lh     $t0, 0x36($a3)
/* 0534 */ sw     $t1, 0xE0($s0)
/* 0538 */ sh     $t0, 0x0($s0)
.L53C:
/* 053C */ lw     $t9, GOT_text($gp)
/* 0540 */ or     $a0, $s0, $zero
/* 0544 */ addiu  $a1, $a3, 0x31C
/* 0548 */ addiu  $t9, $t9, %lo(RobotAnimPatrol_updateSparks)
/* 054C */ jalr   $t9
/* 0550 */ nop
/* 0554 */ lw     $gp, 0x18($sp)
.L558:
/* 0558 */ lw     $ra, 0x1C($sp)
.L55C:
/* 055C */ lw     $s0, 0x14($sp)
/* 0560 */ addiu  $sp, $sp, 0x28
/* 0564 */ jr     $ra
/* 0568 */ nop

# export 2
glabel RobotAnimPatrol_update
/* 056C */ lui    $gp, 0x0
/* 0570 */ ori    $gp, $gp, 0x0
/* 0574 */ nop
/* 0578 */ addiu  $sp, $sp, -0x50
/* 057C */ sw     $s1, 0x2C($sp)
/* 0580 */ or     $s1, $a0, $zero
/* 0584 */ sw     $ra, 0x34($sp)
/* 0588 */ sw     $gp, 0x30($sp)
/* 058C */ sw     $s0, 0x28($sp)
/* 0590 */ lw     $t9, GOT_objGetHit($gp)
/* 0594 */ lw     $s0, 0xB8($s1)
/* 0598 */ or     $a0, $s1, $zero
/* 059C */ addiu  $a1, $sp, 0x44
/* 05A0 */ or     $a2, $zero, $zero
/* 05A4 */ jalr   $t9
/* 05A8 */ or     $a3, $zero, $zero
/* 05AC */ lbu    $t6, 0x358($s0)
/* 05B0 */ lw     $gp, 0x30($sp)
/* 05B4 */ addiu  $at, $zero, 0xF
/* 05B8 */ andi   $t7, $t6, 0x1
/* 05BC */ bnel   $t7, $zero, .L730
/* 05C0 */ lw     $ra, 0x34($sp)
/* 05C4 */ beq    $v0, $at, .L5D8
/* 05C8 */ or     $a0, $s1, $zero
/* 05CC */ addiu  $at, $zero, 0x5
/* 05D0 */ bne    $v0, $at, .L68C
/* 05D4 */ nop
.L5D8:
/* 05D8 */ lw     $t8, 0x44($sp)
/* 05DC */ lwc1   $f6, 0xC($s1)
/* 05E0 */ lwc1   $f16, 0x10($s1)
/* 05E4 */ lwc1   $f4, 0xC($t8)
/* 05E8 */ lwc1   $f10, 0x10($t8)
/* 05EC */ lw     $t9, GOT_text($gp)
/* 05F0 */ sub.s  $f8, $f4, $f6
/* 05F4 */ lwc1   $f6, 0x14($s1)
/* 05F8 */ lwc1   $f4, 0x14($t8)
/* 05FC */ sub.s  $f18, $f10, $f16
/* 0600 */ mfc1   $a2, $f8
/* 0604 */ lui    $at, 0x4170
/* 0608 */ sub.s  $f8, $f4, $f6
/* 060C */ mtc1   $at, $f10
/* 0610 */ mfc1   $a3, $f18
/* 0614 */ addiu  $t9, $t9, %lo(RobotAnimPatrol_startSparks)
/* 0618 */ swc1   $f8, 0x10($sp)
/* 061C */ addiu  $a1, $s0, 0x31C
/* 0620 */ jalr   $t9
/* 0624 */ swc1   $f10, 0x14($sp)
/* 0628 */ lw     $a0, 0x4C($s0)
/* 062C */ lw     $gp, 0x30($sp)
/* 0630 */ beqz   $a0, .L654
/* 0634 */ nop
/* 0638 */ lw     $t9, GOT_gDLL_amsfx($gp)
/* 063C */ lw     $t9, 0x0($t9)
/* 0640 */ lw     $t0, 0x0($t9)
/* 0644 */ lw     $t9, 0x1C($t0)  # gDLL_amsfx[6]
/* 0648 */ jalr   $t9
/* 064C */ nop
/* 0650 */ lw     $gp, 0x30($sp)
.L654:
/* 0654 */ lw     $t1, GOT_gDLL_amsfx($gp)
/* 0658 */ sw     $zero, 0x10($sp)
/* 065C */ sw     $zero, 0x14($sp)
/* 0660 */ lw     $t1, 0x0($t1)
/* 0664 */ sw     $zero, 0x18($sp)
/* 0668 */ or     $a0, $s1, $zero
/* 066C */ lw     $t2, 0x0($t1)
/* 0670 */ addiu  $a1, $zero, 0xB16
/* 0674 */ addiu  $a2, $zero, 0x7F
/* 0678 */ lw     $t9, 0xC($t2)  # gDLL_amsfx[2]
/* 067C */ addiu  $a3, $s0, 0x4C
/* 0680 */ jalr   $t9
/* 0684 */ nop
/* 0688 */ lw     $gp, 0x30($sp)
.L68C:
/* 068C */ lw     $t9, GOT_objGetPlayer($gp)
/* 0690 */ jalr   $t9
/* 0694 */ nop
/* 0698 */ beqz   $v0, .L72C
/* 069C */ lw     $gp, 0x30($sp)
/* 06A0 */ lw     $t3, GOT_D_8008C950($gp)
/* 06A4 */ lw     $t9, GOT_text($gp)
/* 06A8 */ or     $a0, $s1, $zero
/* 06AC */ lbu    $t3, 0x0($t3)
/* 06B0 */ addiu  $t9, $t9, %lo(RobotAnimPatrol_seesPlayer)
/* 06B4 */ sb     $t3, 0x50($s0)
/* 06B8 */ jalr   $t9
/* 06BC */ sw     $v0, 0x48($sp)
/* 06C0 */ lw     $gp, 0x30($sp)
/* 06C4 */ lw     $a2, 0x48($sp)
/* 06C8 */ sb     $v0, 0x10($s0)
/* 06CC */ lb     $t4, 0x10($s0)
/* 06D0 */ beql   $t4, $zero, .L728
/* 06D4 */ lb     $t1, 0x10($s0)
/* 06D8 */ lb     $t5, 0x11($s0)
/* 06DC */ bnel   $t5, $zero, .L728
/* 06E0 */ lb     $t1, 0x10($s0)
/* 06E4 */ sw     $a2, 0x48($sp)
/* 06E8 */ lw     $t6, 0x68($a2)
/* 06EC */ or     $a0, $a2, $zero
/* 06F0 */ addiu  $a1, $zero, 0x1
/* 06F4 */ lw     $t7, 0x0($t6)
/* 06F8 */ lw     $t9, 0x10C($t7)
/* 06FC */ jalr   $t9
/* 0700 */ nop
/* 0704 */ lw     $gp, 0x30($sp)
/* 0708 */ beqz   $v0, .L724
/* 070C */ lw     $a2, 0x48($sp)
/* 0710 */ addiu  $t8, $zero, 0x1
/* 0714 */ addiu  $t0, $zero, 0x1
/* 0718 */ sb     $t8, 0x12($s0)
/* 071C */ sb     $t0, 0xA9($s0)
/* 0720 */ sw     $a2, 0x4($s0)
.L724:
/* 0724 */ lb     $t1, 0x10($s0)
.L728:
/* 0728 */ sb     $t1, 0x11($s0)
.L72C:
/* 072C */ lw     $ra, 0x34($sp)
.L730:
/* 0730 */ lw     $s0, 0x28($sp)
/* 0734 */ lw     $s1, 0x2C($sp)
/* 0738 */ jr     $ra
/* 073C */ addiu  $sp, $sp, 0x50

# export 3
glabel RobotAnimPatrol_print
/* 0740 */ lui    $gp, 0x0
/* 0744 */ ori    $gp, $gp, 0x0
/* 0748 */ nop
/* 074C */ addiu  $sp, $sp, -0x98
/* 0750 */ sw     $s0, 0x1C($sp)
/* 0754 */ or     $s0, $a0, $zero
/* 0758 */ sw     $ra, 0x2C($sp)
/* 075C */ sw     $gp, 0x28($sp)
/* 0760 */ sw     $s2, 0x24($sp)
/* 0764 */ sw     $s1, 0x20($sp)
/* 0768 */ sw     $a1, 0x9C($sp)
/* 076C */ sw     $a2, 0xA0($sp)
/* 0770 */ sw     $a3, 0xA4($sp)
/* 0774 */ lw     $s1, 0xB8($s0)
/* 0778 */ lbu    $t6, 0x358($s1)
/* 077C */ andi   $t7, $t6, 0x1
/* 0780 */ bnel   $t7, $zero, .LA60
/* 0784 */ lw     $ra, 0x2C($sp)
/* 0788 */ lb     $t9, 0xAD($s0)
/* 078C */ lw     $t8, 0x7C($s0)
/* 0790 */ lb     $t2, 0xAF($sp)
/* 0794 */ sll    $t0, $t9, 2
/* 0798 */ addu   $t1, $t8, $t0
/* 079C */ beqz   $t2, .L7D8
/* 07A0 */ lw     $s2, 0x0($t1)
/* 07A4 */ lw     $t9, GOT_objDrawModel($gp)
/* 07A8 */ lui    $at, 0x3F80
/* 07AC */ mtc1   $at, $f4
/* 07B0 */ lw     $t3, 0xA8($sp)
/* 07B4 */ or     $a0, $s0, $zero
/* 07B8 */ lw     $a1, 0x9C($sp)
/* 07BC */ lw     $a2, 0xA0($sp)
/* 07C0 */ lw     $a3, 0xA4($sp)
/* 07C4 */ sw     $t3, 0x10($sp)
/* 07C8 */ jalr   $t9
/* 07CC */ swc1   $f4, 0x14($sp)
/* 07D0 */ b      .L824
/* 07D4 */ lw     $gp, 0x28($sp)
.L7D8:
/* 07D8 */ lhu    $t4, 0x34($s2)
/* 07DC */ or     $a0, $s0, $zero
/* 07E0 */ andi   $t5, $t4, 0x8
/* 07E4 */ bnel   $t5, $zero, .L828
/* 07E8 */ lw     $a0, 0x0($s1)
/* 07EC */ lw     $t9, GOT_objGetMatrix($gp)
/* 07F0 */ addiu  $a1, $sp, 0x48
/* 07F4 */ lui    $a2, 0x3F80
/* 07F8 */ jalr   $t9
/* 07FC */ addiu  $a3, $zero, 0x0
/* 0800 */ lw     $gp, 0x28($sp)
/* 0804 */ or     $a0, $s2, $zero
/* 0808 */ lw     $a1, 0x0($s2)
/* 080C */ lw     $t9, GOT_modelAnimate($gp)
/* 0810 */ or     $a2, $s0, $zero
/* 0814 */ addiu  $a3, $sp, 0x48
/* 0818 */ jalr   $t9
/* 081C */ nop
/* 0820 */ lw     $gp, 0x28($sp)
.L824:
/* 0824 */ lw     $a0, 0x0($s1)
.L828:
/* 0828 */ beql   $a0, $zero, .LA60
/* 082C */ lw     $ra, 0x2C($sp)
/* 0830 */ lhu    $t6, 0xB0($a0)
/* 0834 */ andi   $t7, $t6, 0x40
/* 0838 */ beql   $t7, $zero, .L84C
/* 083C */ lw     $t9, 0x50($s0)
/* 0840 */ b      .LA5C
/* 0844 */ sw     $zero, 0x0($s1)
/* 0848 */ lw     $t9, 0x50($s0)
.L84C:
/* 084C */ lhu    $t2, 0x34($s2)
/* 0850 */ lb     $t0, 0xAD($s0)
/* 0854 */ lw     $t8, 0x2C($t9)
/* 0858 */ andi   $t3, $t2, 0x1
/* 085C */ sll    $t4, $t3, 2
/* 0860 */ addu   $t1, $t8, $t0
/* 0864 */ lb     $t7, 0x12($t1)
/* 0868 */ addu   $t5, $s2, $t4
/* 086C */ lw     $t6, 0xC($t5)
/* 0870 */ lw     $at, GOT_D_80092A70($gp)
/* 0874 */ sll    $t9, $t7, 6
/* 0878 */ addu   $v0, $t6, $t9
/* 087C */ lwc1   $f6, 0x30($v0)
/* 0880 */ lwc1   $f8, 0x0($at)
/* 0884 */ lw     $at, GOT_D_80092A74($gp)
/* 0888 */ addiu  $a1, $a0, 0x18
/* 088C */ add.s  $f10, $f6, $f8
/* 0890 */ addiu  $a2, $a0, 0x1C
/* 0894 */ addiu  $a3, $a0, 0x20
/* 0898 */ swc1   $f10, 0xC($a0)
/* 089C */ lwc1   $f16, 0x34($v0)
/* 08A0 */ swc1   $f16, 0x10($a0)
/* 08A4 */ lwc1   $f18, 0x38($v0)
/* 08A8 */ lwc1   $f4, 0x0($at)
/* 08AC */ add.s  $f6, $f18, $f4
/* 08B0 */ swc1   $f6, 0x14($a0)
/* 08B4 */ lw     $t9, GOT_objGetWorldPosition($gp)
/* 08B8 */ sw     $a0, 0x40($sp)
/* 08BC */ jalr   $t9
/* 08C0 */ nop
/* 08C4 */ lw     $gp, 0x28($sp)
/* 08C8 */ lw     $a0, 0x40($sp)
/* 08CC */ lw     $t9, GOT_objCalcOpacity($gp)
/* 08D0 */ jalr   $t9
/* 08D4 */ nop
/* 08D8 */ lw     $gp, 0x28($sp)
/* 08DC */ beqz   $v0, .LA2C
/* 08E0 */ lw     $a0, 0x40($sp)
/* 08E4 */ lwc1   $f8, 0xC($a0)
/* 08E8 */ lwc1   $f10, 0x10($a0)
/* 08EC */ lwc1   $f16, 0x14($a0)
/* 08F0 */ swc1   $f8, 0x80($a0)
/* 08F4 */ swc1   $f10, 0x84($a0)
/* 08F8 */ swc1   $f16, 0x88($a0)
/* 08FC */ lh     $t8, 0x0($s0)
/* 0900 */ mtc1   $zero, $f0
/* 0904 */ lw     $v0, 0x64($a0)
/* 0908 */ sh     $t8, 0x0($a0)
/* 090C */ lh     $t0, 0x2($s0)
/* 0910 */ sh     $zero, 0x4($a0)
/* 0914 */ addiu  $t4, $zero, 0xA0
/* 0918 */ addiu  $t1, $t0, 0x3500
/* 091C */ sh     $t1, 0x2($a0)
/* 0920 */ lbu    $t2, 0x37($s0)
/* 0924 */ addiu  $a1, $s1, 0x6C
/* 0928 */ andi   $t3, $t2, 0xFF
/* 092C */ slti   $at, $t3, 0xA1
/* 0930 */ bnez   $at, .L93C
/* 0934 */ sb     $t2, 0x37($a0)
/* 0938 */ sb     $t4, 0x37($a0)
.L93C:
/* 093C */ lui    $at, 0x3F80
/* 0940 */ mtc1   $at, $f18
/* 0944 */ swc1   $f0, 0x0($a1)
/* 0948 */ swc1   $f0, 0x8($a1)
/* 094C */ swc1   $f18, 0x4($a1)
/* 0950 */ lw     $t9, GOT_vec3fRotate($gp)
/* 0954 */ sw     $a1, 0x34($sp)
/* 0958 */ sw     $a0, 0x40($sp)
/* 095C */ jalr   $t9
/* 0960 */ sw     $v0, 0x38($sp)
/* 0964 */ lw     $a1, 0x34($sp)
/* 0968 */ lw     $v0, 0x38($sp)
/* 096C */ lw     $gp, 0x28($sp)
/* 0970 */ lwc1   $f4, 0x0($a1)
/* 0974 */ lw     $a0, 0x40($sp)
/* 0978 */ lui    $at, 0x41A0
/* 097C */ swc1   $f4, 0x14($v0)
/* 0980 */ lwc1   $f6, 0x4($a1)
/* 0984 */ mtc1   $at, $f0
/* 0988 */ lui    $at, 0x3F80
/* 098C */ swc1   $f6, 0x18($v0)
/* 0990 */ lwc1   $f8, 0x8($a1)
/* 0994 */ swc1   $f8, 0x1C($v0)
/* 0998 */ lwc1   $f10, 0x0($a1)
/* 099C */ swc1   $f10, 0x84($s1)
/* 09A0 */ lwc1   $f16, 0x4($a1)
/* 09A4 */ swc1   $f16, 0x88($s1)
/* 09A8 */ lwc1   $f18, 0x8($a1)
/* 09AC */ swc1   $f18, 0x8C($s1)
/* 09B0 */ lwc1   $f6, 0x0($a1)
/* 09B4 */ lwc1   $f4, 0xC($a0)
/* 09B8 */ mul.s  $f8, $f6, $f0
/* 09BC */ sub.s  $f10, $f4, $f8
/* 09C0 */ swc1   $f10, 0x20($v0)
/* 09C4 */ lwc1   $f18, 0x4($a1)
/* 09C8 */ lwc1   $f16, 0x10($a0)
/* 09CC */ mul.s  $f6, $f18, $f0
/* 09D0 */ sub.s  $f4, $f16, $f6
/* 09D4 */ mtc1   $at, $f6
/* 09D8 */ swc1   $f4, 0x24($v0)
/* 09DC */ lwc1   $f10, 0x8($a1)
/* 09E0 */ lwc1   $f8, 0x14($a0)
/* 09E4 */ mul.s  $f18, $f10, $f0
/* 09E8 */ sub.s  $f16, $f8, $f18
/* 09EC */ swc1   $f16, 0x28($v0)
/* 09F0 */ lw     $t9, GOT_objDrawModel($gp)
/* 09F4 */ lw     $t5, 0xA8($sp)
/* 09F8 */ lw     $a3, 0xA4($sp)
/* 09FC */ lw     $a2, 0xA0($sp)
/* 0A00 */ lw     $a1, 0x9C($sp)
/* 0A04 */ swc1   $f6, 0x14($sp)
/* 0A08 */ jalr   $t9
/* 0A0C */ sw     $t5, 0x10($sp)
/* 0A10 */ lw     $t7, 0x0($s1)
/* 0A14 */ lw     $gp, 0x28($sp)
/* 0A18 */ lw     $t6, 0x7C($t7)
/* 0A1C */ lw     $v0, 0x0($t6)
/* 0A20 */ lhu    $t9, 0x34($v0)
/* 0A24 */ andi   $t8, $t9, 0xFFF7
/* 0A28 */ sh     $t8, 0x34($v0)
.LA2C:
/* 0A2C */ lw     $t9, GOT_text($gp)
/* 0A30 */ lw     $t0, 0xA4($sp)
/* 0A34 */ lw     $t1, 0xA8($sp)
/* 0A38 */ addiu  $t9, $t9, %lo(RobotAnimPatrol_drawBeam)
/* 0A3C */ or     $a0, $s0, $zero
/* 0A40 */ or     $a1, $s2, $zero
/* 0A44 */ lw     $a2, 0x9C($sp)
/* 0A48 */ lw     $a3, 0xA0($sp)
/* 0A4C */ sw     $t0, 0x10($sp)
/* 0A50 */ jalr   $t9
/* 0A54 */ sw     $t1, 0x14($sp)
/* 0A58 */ lw     $gp, 0x28($sp)
.LA5C:
/* 0A5C */ lw     $ra, 0x2C($sp)
.LA60:
/* 0A60 */ lw     $s0, 0x1C($sp)
/* 0A64 */ lw     $s1, 0x20($sp)
/* 0A68 */ lw     $s2, 0x24($sp)
/* 0A6C */ jr     $ra
/* 0A70 */ addiu  $sp, $sp, 0x98

# export 4
glabel RobotAnimPatrol_free
/* 0A74 */ lui    $gp, 0x0
/* 0A78 */ ori    $gp, $gp, 0x0
/* 0A7C */ nop
/* 0A80 */ addiu  $sp, $sp, -0x28
/* 0A84 */ sw     $ra, 0x1C($sp)
/* 0A88 */ sw     $gp, 0x18($sp)
/* 0A8C */ sw     $a0, 0x28($sp)
/* 0A90 */ lw     $t6, 0x28($sp)
/* 0A94 */ bnez   $a1, .LB08
/* 0A98 */ lw     $v0, 0xB8($t6)
/* 0A9C */ lw     $a0, 0x0($v0)
/* 0AA0 */ beql   $a0, $zero, .LAC4
/* 0AA4 */ lw     $a0, 0x8($v0)
/* 0AA8 */ lw     $t9, GOT_objFreeObject($gp)
/* 0AAC */ sw     $v0, 0x24($sp)
/* 0AB0 */ jalr   $t9
/* 0AB4 */ nop
/* 0AB8 */ lw     $gp, 0x18($sp)
/* 0ABC */ lw     $v0, 0x24($sp)
/* 0AC0 */ lw     $a0, 0x8($v0)
.LAC4:
/* 0AC4 */ beql   $a0, $zero, .LAE8
/* 0AC8 */ lw     $a0, 0xC($v0)
/* 0ACC */ lw     $t9, GOT_objFreeObject($gp)
/* 0AD0 */ sw     $v0, 0x24($sp)
/* 0AD4 */ jalr   $t9
/* 0AD8 */ nop
/* 0ADC */ lw     $gp, 0x18($sp)
/* 0AE0 */ lw     $v0, 0x24($sp)
/* 0AE4 */ lw     $a0, 0xC($v0)
.LAE8:
/* 0AE8 */ beql   $a0, $zero, .LB0C
/* 0AEC */ lw     $a0, 0x48($v0)
/* 0AF0 */ lw     $t9, GOT_objFreeObject($gp)
/* 0AF4 */ sw     $v0, 0x24($sp)
/* 0AF8 */ jalr   $t9
/* 0AFC */ nop
/* 0B00 */ lw     $gp, 0x18($sp)
/* 0B04 */ lw     $v0, 0x24($sp)
.LB08:
/* 0B08 */ lw     $a0, 0x48($v0)
.LB0C:
/* 0B0C */ beql   $a0, $zero, .LB3C
/* 0B10 */ lw     $a0, 0x44($v0)
/* 0B14 */ lw     $t7, GOT_gDLL_amsfx($gp)
/* 0B18 */ sw     $v0, 0x24($sp)
/* 0B1C */ lw     $t7, 0x0($t7)
/* 0B20 */ lw     $t8, 0x0($t7)
/* 0B24 */ lw     $t9, 0x1C($t8)  # gDLL_amsfx[6]
/* 0B28 */ jalr   $t9
/* 0B2C */ nop
/* 0B30 */ lw     $gp, 0x18($sp)
/* 0B34 */ lw     $v0, 0x24($sp)
/* 0B38 */ lw     $a0, 0x44($v0)
.LB3C:
/* 0B3C */ beqz   $a0, .LB60
/* 0B40 */ nop
/* 0B44 */ lw     $t0, GOT_gDLL_amsfx($gp)
/* 0B48 */ lw     $t0, 0x0($t0)
/* 0B4C */ lw     $t1, 0x0($t0)
/* 0B50 */ lw     $t9, 0x1C($t1)  # gDLL_amsfx[6]
/* 0B54 */ jalr   $t9
/* 0B58 */ nop
/* 0B5C */ lw     $gp, 0x18($sp)
.LB60:
/* 0B60 */ lw     $t9, GOT_objFreeObjectType($gp)
/* 0B64 */ lw     $a0, 0x28($sp)
/* 0B68 */ addiu  $a1, $zero, 0x18
/* 0B6C */ jalr   $t9
/* 0B70 */ nop
/* 0B74 */ lw     $gp, 0x18($sp)
/* 0B78 */ lw     $a0, 0x28($sp)
/* 0B7C */ addiu  $a1, $zero, 0x4
/* 0B80 */ lw     $t9, GOT_objFreeObjectType($gp)
/* 0B84 */ jalr   $t9
/* 0B88 */ nop
/* 0B8C */ lw     $gp, 0x18($sp)
/* 0B90 */ lw     $ra, 0x1C($sp)
/* 0B94 */ addiu  $sp, $sp, 0x28
/* 0B98 */ jr     $ra
/* 0B9C */ nop

# export 5
glabel RobotAnimPatrol_getModelFlags
/* 0BA0 */ sw     $a0, 0x0($sp)
/* 0BA4 */ addiu  $v0, $zero, 0x3
/* 0BA8 */ jr     $ra
/* 0BAC */ nop

# export 6
glabel RobotAnimPatrol_getStateSize
/* 0BB0 */ sw     $a0, 0x0($sp)
/* 0BB4 */ sw     $a1, 0x4($sp)
/* 0BB8 */ addiu  $v0, $zero, 0x35C
/* 0BBC */ jr     $ra
/* 0BC0 */ nop

# moves with the sequence, stops and shoots when it sees the player, then slips back on its way
glabel RobotAnimPatrol_seqCallback
/* 0BC4 */ lui    $gp, 0x0
/* 0BC8 */ ori    $gp, $gp, 0x0
/* 0BCC */ nop
/* 0BD0 */ addiu  $sp, $sp, -0x90
/* 0BD4 */ sw     $s4, 0x34($sp)
/* 0BD8 */ sw     $s3, 0x30($sp)
/* 0BDC */ or     $s3, $a0, $zero
/* 0BE0 */ or     $s4, $a2, $zero
/* 0BE4 */ sw     $ra, 0x3C($sp)
/* 0BE8 */ sw     $gp, 0x38($sp)
/* 0BEC */ sw     $s2, 0x2C($sp)
/* 0BF0 */ sw     $s1, 0x28($sp)
/* 0BF4 */ sw     $s0, 0x24($sp)
/* 0BF8 */ sw     $a1, 0x94($sp)
/* 0BFC */ sw     $a3, 0x9C($sp)
/* 0C00 */ lui    $at, 0x447A
/* 0C04 */ mtc1   $at, $f4
/* 0C08 */ lw     $s2, 0xB8($s3)
/* 0C0C */ lw     $t9, GOT_diPrintf($gp)
/* 0C10 */ sw     $zero, 0x58($sp)
/* 0C14 */ swc1   $f4, 0x64($sp)
/* 0C18 */ lw     $t6, 0x4C($s3)
/* 0C1C */ lw     $a0, GOT_ro($gp)
/* 0C20 */ or     $a1, $s3, $zero
/* 0C24 */ sw     $t6, 0x50($sp)
/* 0C28 */ jalr   $t9
/* 0C2C */ addiu  $a0, $a0, %lo(ro_38)
/* 0C30 */ lw     $gp, 0x38($sp)
/* 0C34 */ lbu    $t7, 0x359($s2)
/* 0C38 */ lw     $t8, GOT_D_8008C950($gp)
/* 0C3C */ lbu    $t8, 0x0($t8)
/* 0C40 */ addu   $t9, $t7, $t8
/* 0C44 */ andi   $t0, $t9, 0xFF
/* 0C48 */ slti   $at, $t0, 0x15
/* 0C4C */ bnez   $at, .LDA0
/* 0C50 */ sb     $t9, 0x359($s2)
/* 0C54 */ lui    $at, 0x40A0
/* 0C58 */ mtc1   $at, $f0
/* 0C5C */ lwc1   $f6, 0x6C($s2)
/* 0C60 */ sb     $zero, 0x359($s2)
/* 0C64 */ lui    $at, 0x41F0
/* 0C68 */ mul.s  $f8, $f6, $f0
/* 0C6C */ or     $a0, $s3, $zero
/* 0C70 */ addiu  $a1, $zero, 0x1FB
/* 0C74 */ or     $a2, $zero, $zero
/* 0C78 */ swc1   $f8, 0x68($sp)
/* 0C7C */ lwc1   $f10, 0x70($s2)
/* 0C80 */ mul.s  $f16, $f10, $f0
/* 0C84 */ swc1   $f16, 0x6C($sp)
/* 0C88 */ lwc1   $f18, 0x74($s2)
/* 0C8C */ mul.s  $f4, $f18, $f0
/* 0C90 */ swc1   $f4, 0x70($sp)
/* 0C94 */ lw     $t1, 0x8($s2)
/* 0C98 */ bnel   $t1, $zero, .LCD0
/* 0C9C */ mtc1   $at, $f0
/* 0CA0 */ lwc1   $f6, 0x70($s2)
/* 0CA4 */ lw     $t9, GOT_text($gp)
/* 0CA8 */ lw     $a3, 0x6C($s2)
/* 0CAC */ swc1   $f6, 0x10($sp)
/* 0CB0 */ lwc1   $f8, 0x74($s2)
/* 0CB4 */ addiu  $t9, $t9, %lo(RobotAnimPatrol_createLight)
/* 0CB8 */ jalr   $t9
/* 0CBC */ swc1   $f8, 0x14($sp)
/* 0CC0 */ lw     $gp, 0x38($sp)
/* 0CC4 */ b      .LDA0
/* 0CC8 */ sw     $v0, 0x8($s2)
/* 0CCC */ mtc1   $at, $f0
.LCD0:
/* 0CD0 */ lwc1   $f10, 0x6C($s2)
/* 0CD4 */ or     $a0, $s3, $zero
/* 0CD8 */ or     $a2, $zero, $zero
/* 0CDC */ mul.s  $f16, $f10, $f0
/* 0CE0 */ lw     $a3, 0x68($sp)
/* 0CE4 */ swc1   $f16, 0x74($sp)
/* 0CE8 */ lwc1   $f18, 0x70($s2)
/* 0CEC */ lwc1   $f10, 0x74($sp)
/* 0CF0 */ mul.s  $f4, $f18, $f0
/* 0CF4 */ swc1   $f4, 0x78($sp)
/* 0CF8 */ lwc1   $f6, 0x74($s2)
/* 0CFC */ lwc1   $f4, 0x78($sp)
/* 0D00 */ mul.s  $f8, $f6, $f0
/* 0D04 */ swc1   $f8, 0x7C($sp)
/* 0D08 */ lwc1   $f16, 0xC($s3)
/* 0D0C */ add.s  $f18, $f10, $f16
/* 0D10 */ lwc1   $f10, 0x7C($sp)
/* 0D14 */ swc1   $f18, 0x74($sp)
/* 0D18 */ lwc1   $f6, 0x10($s3)
/* 0D1C */ add.s  $f8, $f4, $f6
/* 0D20 */ lwc1   $f4, 0x6C($sp)
/* 0D24 */ swc1   $f8, 0x78($sp)
/* 0D28 */ lwc1   $f16, 0x14($s3)
/* 0D2C */ add.s  $f18, $f10, $f16
/* 0D30 */ swc1   $f18, 0x7C($sp)
/* 0D34 */ lw     $a1, 0xC($s2)
/* 0D38 */ bnez   $a1, .LD68
/* 0D3C */ nop
/* 0D40 */ lw     $t9, GOT_text($gp)
/* 0D44 */ lwc1   $f6, 0x70($sp)
/* 0D48 */ addiu  $a1, $zero, 0x1FB
/* 0D4C */ addiu  $t9, $t9, %lo(RobotAnimPatrol_createLight)
/* 0D50 */ swc1   $f4, 0x10($sp)
/* 0D54 */ jalr   $t9
/* 0D58 */ swc1   $f6, 0x14($sp)
/* 0D5C */ lw     $gp, 0x38($sp)
/* 0D60 */ b      .LD84
/* 0D64 */ sw     $v0, 0xC($s2)
.LD68:
/* 0D68 */ lw     $t9, GOT_text($gp)
/* 0D6C */ addiu  $a0, $sp, 0x74
/* 0D70 */ addiu  $a2, $sp, 0x68
/* 0D74 */ addiu  $t9, $t9, %lo(RobotAnimPatrol_placeLight)
/* 0D78 */ jalr   $t9
/* 0D7C */ nop
/* 0D80 */ lw     $gp, 0x38($sp)
.LD84:
/* 0D84 */ lw     $t9, GOT_text($gp)
/* 0D88 */ addiu  $a0, $s3, 0xC
/* 0D8C */ lw     $a1, 0x8($s2)
/* 0D90 */ addiu  $t9, $t9, %lo(RobotAnimPatrol_placeLight)
/* 0D94 */ jalr   $t9
/* 0D98 */ addiu  $a2, $sp, 0x68
/* 0D9C */ lw     $gp, 0x38($sp)
.LDA0:
/* 0DA0 */ lbu    $t2, 0x358($s2)
/* 0DA4 */ or     $s0, $s4, $zero
/* 0DA8 */ andi   $t3, $t2, 0x1
/* 0DAC */ beqz   $t3, .LDBC
/* 0DB0 */ nop
/* 0DB4 */ b      .L16DC
/* 0DB8 */ or     $v0, $zero, $zero
.LDBC:
/* 0DBC */ lw     $t4, GOT_D_8008C950($gp)
/* 0DC0 */ or     $s1, $zero, $zero
/* 0DC4 */ lbu    $t4, 0x0($t4)
/* 0DC8 */ sb     $t4, 0x50($s2)
/* 0DCC */ sw     $zero, 0xE0($s3)
/* 0DD0 */ lbu    $v1, 0x98($s4)
/* 0DD4 */ sb     $zero, 0x62($s4)
/* 0DD8 */ blez   $v1, .LEE4
/* 0DDC */ nop
.LDE0:
/* 0DE0 */ lbu    $t5, 0x8E($s0)
/* 0DE4 */ addiu  $t6, $t5, -0x1
/* 0DE8 */ sltiu  $at, $t6, 0x5
/* 0DEC */ beql   $at, $zero, .LED8
/* 0DF0 */ addiu  $s1, $s1, 0x1
/* 0DF4 */ lw     $at, GOT_ro($gp)
/* 0DF8 */ sll    $t6, $t6, 2
/* 0DFC */ addu   $at, $at, $t6
/* 0E00 */ lw     $t6, %lo(jtbl_7C)($at)
/* 0E04 */ addu   $t6, $t6, $gp
/* 0E08 */ jr     $t6
/* 0E0C */ nop
.LE10:
/* 0E10 */ lw     $t9, GOT_objFreeObjectType($gp)
/* 0E14 */ or     $a0, $s3, $zero
/* 0E18 */ addiu  $a1, $zero, 0x18
/* 0E1C */ jalr   $t9
/* 0E20 */ nop
/* 0E24 */ lbu    $t7, 0x358($s2)
/* 0E28 */ lw     $gp, 0x38($sp)
/* 0E2C */ ori    $t8, $t7, 0x2
/* 0E30 */ sb     $t8, 0x358($s2)
/* 0E34 */ b      .LED4
/* 0E38 */ lbu    $v1, 0x98($s4)
.LE3C:
/* 0E3C */ lw     $t9, GOT_objAddObjectType($gp)
/* 0E40 */ or     $a0, $s3, $zero
/* 0E44 */ addiu  $a1, $zero, 0x18
/* 0E48 */ jalr   $t9
/* 0E4C */ nop
/* 0E50 */ lbu    $t9, 0x358($s2)
/* 0E54 */ lw     $gp, 0x38($sp)
/* 0E58 */ andi   $t0, $t9, 0xFFFD
/* 0E5C */ sb     $t0, 0x358($s2)
/* 0E60 */ b      .LED4
/* 0E64 */ lbu    $v1, 0x98($s4)
.LE68:
/* 0E68 */ addiu  $t1, $zero, 0xC8
/* 0E6C */ sb     $t1, 0xAB($s2)
/* 0E70 */ b      .L16DC
/* 0E74 */ addiu  $v0, $zero, 0x4
.LE78:
/* 0E78 */ addiu  $t2, $zero, 0x1
/* 0E7C */ sb     $t2, 0xA9($s2)
/* 0E80 */ lw     $t9, GOT_objGetPlayer($gp)
/* 0E84 */ jalr   $t9
/* 0E88 */ nop
/* 0E8C */ lbu    $t3, 0x358($s2)
/* 0E90 */ lw     $gp, 0x38($sp)
/* 0E94 */ sw     $v0, 0x4($s2)
/* 0E98 */ ori    $t4, $t3, 0x4
/* 0E9C */ sb     $t4, 0x358($s2)
/* 0EA0 */ b      .LED4
/* 0EA4 */ lbu    $v1, 0x98($s4)
.LEA8:
/* 0EA8 */ lw     $t9, GOT_objFindNearestById($gp)
/* 0EAC */ or     $a0, $s3, $zero
/* 0EB0 */ addiu  $a1, $zero, 0xBC
/* 0EB4 */ jalr   $t9
/* 0EB8 */ addiu  $a2, $sp, 0x64
/* 0EBC */ lw     $gp, 0x38($sp)
/* 0EC0 */ beqz   $v0, .LED0
/* 0EC4 */ sw     $v0, 0x4($s2)
/* 0EC8 */ addiu  $t5, $zero, 0x1
/* 0ECC */ sb     $t5, 0xA9($s2)
.LED0:
/* 0ED0 */ lbu    $v1, 0x98($s4)
.LED4:
/* 0ED4 */ addiu  $s1, $s1, 0x1
.LED8:
/* 0ED8 */ slt    $at, $s1, $v1
/* 0EDC */ bnez   $at, .LDE0
/* 0EE0 */ addiu  $s0, $s0, 0x1
.LEE4:
/* 0EE4 */ lw     $t9, GOT_bitTableGet($gp)
/* 0EE8 */ lw     $t6, 0x50($sp)
/* 0EEC */ jalr   $t9
/* 0EF0 */ lh     $a0, 0x20($t6)
/* 0EF4 */ beqz   $v0, .LF0C
/* 0EF8 */ lw     $gp, 0x38($sp)
/* 0EFC */ addiu  $t7, $zero, 0x1
/* 0F00 */ sb     $t7, 0xAB($s2)
/* 0F04 */ b      .L16DC
/* 0F08 */ addiu  $v0, $zero, 0x4
.LF0C:
/* 0F0C */ lbu    $t8, 0x358($s2)
/* 0F10 */ andi   $t9, $t8, 0x2
/* 0F14 */ beqz   $t9, .LF24
/* 0F18 */ nop
/* 0F1C */ b      .L16DC
/* 0F20 */ or     $v0, $zero, $zero
.LF24:
/* 0F24 */ lw     $t9, GOT_text($gp)
/* 0F28 */ or     $a0, $s3, $zero
/* 0F2C */ addiu  $a1, $s2, 0x31C
/* 0F30 */ addiu  $t9, $t9, %lo(RobotAnimPatrol_updateSparks)
/* 0F34 */ jalr   $t9
/* 0F38 */ nop
/* 0F3C */ beqz   $v0, .LF70
/* 0F40 */ lw     $gp, 0x38($sp)
/* 0F44 */ lw     $a0, 0x4C($s2)
/* 0F48 */ beql   $a0, $zero, .LF74
/* 0F4C */ lh     $t2, 0x320($s2)
/* 0F50 */ lw     $s0, GOT_gDLL_amsfx($gp)
/* 0F54 */ lw     $t0, 0x0($s0)
/* 0F58 */ lw     $t1, 0x0($t0)
/* 0F5C */ lw     $t9, 0x1C($t1)  # gDLL_amsfx[6]
/* 0F60 */ jalr   $t9
/* 0F64 */ nop
/* 0F68 */ lw     $gp, 0x38($sp)
/* 0F6C */ sw     $zero, 0x4C($s2)
.LF70:
/* 0F70 */ lh     $t2, 0x320($s2)
.LF74:
/* 0F74 */ lw     $s0, GOT_gDLL_amsfx($gp)
/* 0F78 */ slti   $at, $t2, 0x29
/* 0F7C */ bnel   $at, $zero, .LF90
/* 0F80 */ lbu    $t3, 0xAB($s2)
/* 0F84 */ b      .L16DC
/* 0F88 */ addiu  $v0, $zero, 0x1
/* 0F8C */ lbu    $t3, 0xAB($s2)
.LF90:
/* 0F90 */ beql   $t3, $zero, .LFA4
/* 0F94 */ lbu    $t4, 0xAA($s2)
/* 0F98 */ b      .L16DC
/* 0F9C */ addiu  $v0, $zero, 0x4
/* 0FA0 */ lbu    $t4, 0xAA($s2)
.LFA4:
/* 0FA4 */ addiu  $t5, $zero, 0x3
/* 0FA8 */ bnel   $t4, $zero, .LFB8
/* 0FAC */ lw     $t6, 0x44($s2)
/* 0FB0 */ sh     $t5, 0x7A($s4)
/* 0FB4 */ lw     $t6, 0x44($s2)
.LFB8:
/* 0FB8 */ bnez   $t6, .LFF4
/* 0FBC */ nop
/* 0FC0 */ lw     $t7, 0x0($s0)
/* 0FC4 */ sw     $zero, 0x10($sp)
/* 0FC8 */ sw     $zero, 0x14($sp)
/* 0FCC */ sw     $zero, 0x18($sp)
/* 0FD0 */ lw     $t8, 0x0($t7)
/* 0FD4 */ or     $a0, $s3, $zero
/* 0FD8 */ addiu  $a1, $zero, 0x130
/* 0FDC */ lw     $t9, 0xC($t8)  # gDLL_amsfx[2]
/* 0FE0 */ addiu  $a2, $zero, 0x7F
/* 0FE4 */ addiu  $a3, $s2, 0x44
/* 0FE8 */ jalr   $t9
/* 0FEC */ nop
/* 0FF0 */ lw     $gp, 0x38($sp)
.LFF4:
/* 0FF4 */ lw     $t1, GOT_D_8008C950($gp)
/* 0FF8 */ lh     $t0, 0x40($s2)
/* 0FFC */ lbu    $t1, 0x0($t1)
/* 1000 */ subu   $t2, $t0, $t1
/* 1004 */ sh     $t2, 0x40($s2)
/* 1008 */ lh     $t3, 0x40($s2)
/* 100C */ bgezl  $t3, .L1084
/* 1010 */ lw     $a0, 0x48($s2)
/* 1014 */ lw     $t9, GOT_mathRnd($gp)
/* 1018 */ addiu  $a0, $zero, 0xF0
/* 101C */ addiu  $a1, $zero, 0x258
/* 1020 */ jalr   $t9
/* 1024 */ nop
/* 1028 */ lw     $gp, 0x38($sp)
/* 102C */ sh     $v0, 0x40($s2)
/* 1030 */ or     $a0, $zero, $zero
/* 1034 */ lw     $t9, GOT_mathRnd($gp)
/* 1038 */ addiu  $a1, $zero, 0x1
/* 103C */ jalr   $t9
/* 1040 */ nop
/* 1044 */ lw     $t5, 0x0($s0)
/* 1048 */ sw     $zero, 0x10($sp)
/* 104C */ sw     $zero, 0x14($sp)
/* 1050 */ sw     $zero, 0x18($sp)
/* 1054 */ lw     $t6, 0x0($t5)
/* 1058 */ addiu  $a1, $v0, 0x131
/* 105C */ andi   $t4, $a1, 0xFFFF
/* 1060 */ lw     $t9, 0xC($t6)  # gDLL_amsfx[2]
/* 1064 */ or     $a1, $t4, $zero
/* 1068 */ lw     $gp, 0x38($sp)
/* 106C */ or     $a0, $s3, $zero
/* 1070 */ addiu  $a2, $zero, 0x7F
/* 1074 */ jalr   $t9
/* 1078 */ addiu  $a3, $s2, 0x48
/* 107C */ lw     $gp, 0x38($sp)
/* 1080 */ lw     $a0, 0x48($s2)
.L1084:
/* 1084 */ beql   $a0, $zero, .L10CC
/* 1088 */ lb     $t2, 0x12($s2)
/* 108C */ lw     $t7, 0x0($s0)
/* 1090 */ lw     $t8, 0x0($t7)
/* 1094 */ lw     $t9, 0x24($t8)  # gDLL_amsfx[8]
/* 1098 */ jalr   $t9
/* 109C */ nop
/* 10A0 */ bnez   $v0, .L10C8
/* 10A4 */ lw     $gp, 0x38($sp)
/* 10A8 */ lw     $t0, 0x0($s0)
/* 10AC */ lw     $a0, 0x48($s2)
/* 10B0 */ lw     $t1, 0x0($t0)
/* 10B4 */ lw     $t9, 0x1C($t1)  # gDLL_amsfx[6]
/* 10B8 */ jalr   $t9
/* 10BC */ nop
/* 10C0 */ lw     $gp, 0x38($sp)
/* 10C4 */ sw     $zero, 0x48($s2)
.L10C8:
/* 10C8 */ lb     $t2, 0x12($s2)
.L10CC:
/* 10CC */ beql   $t2, $zero, .L1394
/* 10D0 */ lwc1   $f0, 0x58($s4)
/* 10D4 */ sh     $zero, 0x7A($s4)
/* 10D8 */ lw     $t9, GOT_objGetPlayer($gp)
/* 10DC */ jalr   $t9
/* 10E0 */ nop
/* 10E4 */ lw     $gp, 0x38($sp)
/* 10E8 */ lwc1   $f8, 0xC($v0)
/* 10EC */ lwc1   $f10, 0xC($s3)
/* 10F0 */ lwc1   $f16, 0x14($v0)
/* 10F4 */ lwc1   $f18, 0x14($s3)
/* 10F8 */ sub.s  $f0, $f8, $f10
/* 10FC */ lw     $t9, GOT_arctan2f($gp)
/* 1100 */ sub.s  $f2, $f16, $f18
/* 1104 */ neg.s  $f12, $f0
/* 1108 */ jalr   $t9
/* 110C */ neg.s  $f14, $f2
/* 1110 */ lh     $a0, 0x0($s3)
/* 1114 */ ori    $s1, $zero, 0x8001
/* 1118 */ lw     $gp, 0x38($sp)
/* 111C */ andi   $t3, $a0, 0xFFFF
/* 1120 */ subu   $v1, $v0, $t3
/* 1124 */ slt    $at, $v1, $s1
/* 1128 */ bnez   $at, .L1130
/* 112C */ nop
.L1130:
/* 1130 */ lw     $at, GOT_ro($gp)
/* 1134 */ lw     $t4, 0x9C($s2)
/* 1138 */ lui    $a1, 0xFFFF
/* 113C */ lwc1   $f2, %lo(ro_90)($at)
/* 1140 */ addu   $t5, $a0, $t4
/* 1144 */ sh     $t5, 0x0($s3)
/* 1148 */ lw     $t6, 0x9C($s2)
/* 114C */ lw     $at, GOT_ro($gp)
/* 1150 */ ori    $a1, $a1, 0x1
/* 1154 */ mtc1   $t6, $f4
/* 1158 */ nop
/* 115C */ cvt.s.w $f6, $f4
/* 1160 */ mul.s  $f8, $f6, $f2
/* 1164 */ trunc.w.s $f10, $f8
/* 1168 */ mfc1   $t8, $f10
/* 116C */ nop
/* 1170 */ sw     $t8, 0x9C($s2)
/* 1174 */ lwc1   $f0, 0x28($s3)
/* 1178 */ lwc1   $f16, %lo(ro_94)($at)
/* 117C */ c.lt.s $f0, $f16
/* 1180 */ nop
/* 1184 */ bc1f   .L1198
/* 1188 */ nop
/* 118C */ mtc1   $zero, $f18
/* 1190 */ b      .L11B8
/* 1194 */ swc1   $f18, 0x28($s3)
.L1198:
/* 1198 */ mul.s  $f4, $f0, $f2
/* 119C */ lwc1   $f6, 0x10($s3)
/* 11A0 */ swc1   $f4, 0x28($s3)
/* 11A4 */ lwc1   $f8, 0x28($s3)
/* 11A8 */ add.s  $f10, $f6, $f8
/* 11AC */ swc1   $f10, 0x10($s3)
/* 11B0 */ lwc1   $f16, 0x10($s3)
/* 11B4 */ swc1   $f16, 0x30($s2)
.L11B8:
/* 11B8 */ mtc1   $zero, $f18
/* 11BC */ lwc1   $f4, 0x28($s3)
/* 11C0 */ c.eq.s $f18, $f4
/* 11C4 */ nop
/* 11C8 */ bc1f   .L1258
/* 11CC */ nop
/* 11D0 */ lw     $t9, GOT_mathSinF($gp)
/* 11D4 */ lh     $a0, 0xA4($s2)
/* 11D8 */ jalr   $t9
/* 11DC */ nop
/* 11E0 */ lwc1   $f8, 0x2C($s2)
/* 11E4 */ lwc1   $f6, 0x30($s2)
/* 11E8 */ lw     $gp, 0x38($sp)
/* 11EC */ mul.s  $f10, $f0, $f8
/* 11F0 */ lui    $at, 0x1
/* 11F4 */ lw     $t1, GOT_D_8008C950($gp)
/* 11F8 */ sub.s  $f16, $f6, $f10
/* 11FC */ swc1   $f16, 0x10($s3)
/* 1200 */ lbu    $t1, 0x0($t1)
/* 1204 */ lhu    $t0, 0xA4($s2)
/* 1208 */ sll    $t9, $t1, 8
/* 120C */ addu   $s0, $t0, $t9
/* 1210 */ slt    $at, $s0, $at
/* 1214 */ bnel   $at, $zero, .L1250
/* 1218 */ lui    $a1, 0xFFFF
/* 121C */ lw     $t9, GOT_mathRnd($gp)
/* 1220 */ addiu  $a0, $zero, 0xF
/* 1224 */ addiu  $a1, $zero, 0x23
/* 1228 */ jalr   $t9
/* 122C */ nop
/* 1230 */ lw     $gp, 0x38($sp)
/* 1234 */ mtc1   $v0, $f18
/* 1238 */ lw     $at, GOT_ro($gp)
/* 123C */ cvt.s.w $f4, $f18
/* 1240 */ lwc1   $f8, %lo(ro_98)($at)
/* 1244 */ mul.s  $f6, $f4, $f8
/* 1248 */ swc1   $f6, 0x2C($s2)
/* 124C */ lui    $a1, 0xFFFF
.L1250:
/* 1250 */ ori    $a1, $a1, 0x1
/* 1254 */ sh     $s0, 0xA4($s2)
.L1258:
/* 1258 */ lw     $t3, GOT_D_8008C950($gp)
/* 125C */ lw     $t2, 0xDC($s3)
/* 1260 */ lbu    $t3, 0x0($t3)
/* 1264 */ addu   $t4, $t2, $t3
/* 1268 */ slti   $at, $t4, 0x5B
/* 126C */ bnez   $at, .L1374
/* 1270 */ sw     $t4, 0xDC($s3)
/* 1274 */ lw     $v1, 0x94($sp)
/* 1278 */ sb     $zero, 0x12($s2)
/* 127C */ sb     $zero, 0xA9($s2)
/* 1280 */ sw     $zero, 0x4($s2)
/* 1284 */ lwc1   $f10, 0xC($s3)
/* 1288 */ lwc1   $f16, 0xC($v1)
/* 128C */ ori    $a0, $zero, 0xFFFF
/* 1290 */ sub.s  $f18, $f10, $f16
/* 1294 */ swc1   $f18, 0x4C($s4)
/* 1298 */ lwc1   $f4, 0x10($s3)
/* 129C */ lwc1   $f8, 0x10($v1)
/* 12A0 */ sub.s  $f6, $f4, $f8
/* 12A4 */ swc1   $f6, 0x50($s4)
/* 12A8 */ lwc1   $f10, 0x14($s3)
/* 12AC */ lwc1   $f16, 0x14($v1)
/* 12B0 */ sub.s  $f18, $f10, $f16
/* 12B4 */ swc1   $f18, 0x54($s4)
/* 12B8 */ lh     $t6, 0x0($s3)
/* 12BC */ lh     $t8, 0x0($v1)
/* 12C0 */ subu   $t1, $t6, $t8
/* 12C4 */ sh     $t1, 0x5C($s4)
/* 12C8 */ lh     $v0, 0x5C($s4)
/* 12CC */ slt    $at, $v0, $s1
/* 12D0 */ bnez   $at, .L12E0
/* 12D4 */ addu   $t0, $v0, $a1
/* 12D8 */ sh     $t0, 0x5C($s4)
/* 12DC */ lh     $v0, 0x5C($s4)
.L12E0:
/* 12E0 */ slti   $at, $v0, -0x8000
/* 12E4 */ beqz   $at, .L12F0
/* 12E8 */ addu   $t9, $v0, $a0
/* 12EC */ sh     $t9, 0x5C($s4)
.L12F0:
/* 12F0 */ lh     $t2, 0x2($s3)
/* 12F4 */ lh     $t4, 0x2($v1)
/* 12F8 */ ori    $a0, $zero, 0xFFFF
/* 12FC */ subu   $t5, $t2, $t4
/* 1300 */ sh     $t5, 0x5E($s4)
/* 1304 */ lh     $v0, 0x5E($s4)
/* 1308 */ slt    $at, $v0, $s1
/* 130C */ bnez   $at, .L131C
/* 1310 */ addu   $t7, $v0, $a1
/* 1314 */ sh     $t7, 0x5E($s4)
/* 1318 */ lh     $v0, 0x5E($s4)
.L131C:
/* 131C */ slti   $at, $v0, -0x8000
/* 1320 */ beqz   $at, .L132C
/* 1324 */ addu   $t6, $v0, $a0
/* 1328 */ sh     $t6, 0x5E($s4)
.L132C:
/* 132C */ lh     $t1, 0x4($v1)
/* 1330 */ lh     $t9, 0x4($s3)
/* 1334 */ subu   $t3, $t1, $t9
/* 1338 */ sh     $t3, 0x60($s4)
/* 133C */ lh     $v0, 0x60($s4)
/* 1340 */ slt    $at, $v0, $s1
/* 1344 */ bnez   $at, .L1354
/* 1348 */ addu   $t2, $v0, $a1
/* 134C */ sh     $t2, 0x60($s4)
/* 1350 */ lh     $v0, 0x60($s4)
.L1354:
/* 1354 */ slti   $at, $v0, -0x8000
/* 1358 */ beqz   $at, .L1364
/* 135C */ addu   $t4, $v0, $a0
/* 1360 */ sh     $t4, 0x60($s4)
.L1364:
/* 1364 */ lui    $at, 0x3F80
/* 1368 */ mtc1   $at, $f4
/* 136C */ nop
/* 1370 */ swc1   $f4, 0x58($s4)
.L1374:
/* 1374 */ lbu    $t5, 0x358($s2)
/* 1378 */ addiu  $t6, $zero, 0x1
/* 137C */ andi   $t7, $t5, 0x4
/* 1380 */ bnel   $t7, $zero, .L1564
/* 1384 */ lh     $t9, 0x0($s3)
/* 1388 */ b      .L1560
/* 138C */ sw     $t6, 0x58($sp)
/* 1390 */ lwc1   $f0, 0x58($s4)
.L1394:
/* 1394 */ mtc1   $zero, $f8
/* 1398 */ nop
/* 139C */ c.lt.s $f8, $f0
/* 13A0 */ nop
/* 13A4 */ bc1fl  .L14F8
/* 13A8 */ sw     $zero, 0xDC($s3)
/* 13AC */ lw     $at, GOT_ro($gp)
/* 13B0 */ sh     $zero, 0x7A($s4)
/* 13B4 */ mtc1   $zero, $f4
/* 13B8 */ lwc1   $f6, %lo(ro_9C)($at)
/* 13BC */ lw     $at, GOT_D_8008C958($gp)
/* 13C0 */ lwc1   $f10, 0x0($at)
/* 13C4 */ mul.s  $f16, $f6, $f10
/* 13C8 */ sub.s  $f18, $f0, $f16
/* 13CC */ swc1   $f18, 0x58($s4)
/* 13D0 */ lwc1   $f0, 0x58($s4)
/* 13D4 */ c.lt.s $f0, $f4
/* 13D8 */ nop
/* 13DC */ bc1fl  .L13F8
/* 13E0 */ lwc1   $f10, 0x4C($s4)
/* 13E4 */ mtc1   $zero, $f8
/* 13E8 */ nop
/* 13EC */ swc1   $f8, 0x58($s4)
/* 13F0 */ lwc1   $f0, 0x58($s4)
/* 13F4 */ lwc1   $f10, 0x4C($s4)
.L13F8:
/* 13F8 */ lw     $v0, 0x94($sp)
/* 13FC */ mul.s  $f16, $f0, $f10
/* 1400 */ lwc1   $f6, 0xC($v0)
/* 1404 */ add.s  $f18, $f6, $f16
/* 1408 */ swc1   $f18, 0xC($s3)
/* 140C */ lwc1   $f4, 0x58($s4)
/* 1410 */ lwc1   $f8, 0x50($s4)
/* 1414 */ lwc1   $f6, 0x10($v0)
/* 1418 */ mul.s  $f10, $f4, $f8
/* 141C */ add.s  $f16, $f6, $f10
/* 1420 */ swc1   $f16, 0x10($s3)
/* 1424 */ lwc1   $f18, 0x58($s4)
/* 1428 */ lwc1   $f4, 0x54($s4)
/* 142C */ lwc1   $f6, 0x14($v0)
/* 1430 */ mul.s  $f8, $f18, $f4
/* 1434 */ add.s  $f10, $f6, $f8
/* 1438 */ swc1   $f10, 0x14($s3)
/* 143C */ lh     $t8, 0x5C($s4)
/* 1440 */ lh     $t0, 0x0($v0)
/* 1444 */ lwc1   $f16, 0x58($s4)
/* 1448 */ mtc1   $t8, $f18
/* 144C */ mtc1   $t0, $f8
/* 1450 */ cvt.s.w $f4, $f18
/* 1454 */ cvt.s.w $f10, $f8
/* 1458 */ mul.s  $f6, $f16, $f4
/* 145C */ add.s  $f18, $f10, $f6
/* 1460 */ trunc.w.s $f16, $f18
/* 1464 */ mfc1   $t9, $f16
/* 1468 */ nop
/* 146C */ sh     $t9, 0x0($s3)
/* 1470 */ lh     $t3, 0x5E($s4)
/* 1474 */ lh     $t2, 0x2($v0)
/* 1478 */ lwc1   $f4, 0x58($s4)
/* 147C */ mtc1   $t3, $f8
/* 1480 */ mtc1   $t2, $f18
/* 1484 */ addiu  $t3, $zero, 0x1
/* 1488 */ cvt.s.w $f10, $f8
/* 148C */ cvt.s.w $f16, $f18
/* 1490 */ mul.s  $f6, $f4, $f10
/* 1494 */ add.s  $f8, $f16, $f6
/* 1498 */ trunc.w.s $f4, $f8
/* 149C */ mfc1   $t5, $f4
/* 14A0 */ nop
/* 14A4 */ sh     $t5, 0x2($s3)
/* 14A8 */ lh     $t7, 0x60($s4)
/* 14AC */ lh     $t6, 0x4($v0)
/* 14B0 */ lwc1   $f10, 0x58($s4)
/* 14B4 */ mtc1   $t7, $f18
/* 14B8 */ mtc1   $t6, $f8
/* 14BC */ cvt.s.w $f16, $f18
/* 14C0 */ cvt.s.w $f4, $f8
/* 14C4 */ mul.s  $f6, $f10, $f16
/* 14C8 */ add.s  $f18, $f4, $f6
/* 14CC */ trunc.w.s $f10, $f18
/* 14D0 */ mfc1   $t0, $f10
/* 14D4 */ nop
/* 14D8 */ sh     $t0, 0x4($s3)
/* 14DC */ lbu    $t1, 0x358($s2)
/* 14E0 */ andi   $t9, $t1, 0x4
/* 14E4 */ bnel   $t9, $zero, .L1564
/* 14E8 */ lh     $t9, 0x0($s3)
/* 14EC */ b      .L1560
/* 14F0 */ sw     $t3, 0x58($sp)
/* 14F4 */ sw     $zero, 0xDC($s3)
.L14F8:
/* 14F8 */ lw     $t4, 0xA0($s2)
/* 14FC */ lh     $t2, 0x0($s3)
/* 1500 */ ori    $s1, $zero, 0x8001
/* 1504 */ andi   $t5, $t4, 0xFFFF
/* 1508 */ subu   $t7, $t2, $t5
/* 150C */ slt    $at, $t7, $s1
/* 1510 */ sw     $t7, 0x9C($s2)
/* 1514 */ bnez   $at, .L152C
/* 1518 */ or     $v0, $t7, $zero
/* 151C */ lui    $at, 0xFFFF
/* 1520 */ ori    $at, $at, 0x1
/* 1524 */ addu   $v0, $t7, $at
/* 1528 */ sw     $v0, 0x9C($s2)
.L152C:
/* 152C */ slti   $at, $v0, -0x8000
/* 1530 */ beqz   $at, .L1540
/* 1534 */ ori    $a0, $zero, 0xFFFF
/* 1538 */ addu   $t8, $v0, $a0
/* 153C */ sw     $t8, 0x9C($s2)
.L1540:
/* 1540 */ lwc1   $f0, 0x10($s3)
/* 1544 */ lwc1   $f16, 0x28($s2)
/* 1548 */ sub.s  $f8, $f0, $f16
/* 154C */ swc1   $f8, 0x28($s3)
/* 1550 */ lbu    $t0, 0x358($s2)
/* 1554 */ swc1   $f0, 0x30($s2)
/* 1558 */ andi   $t1, $t0, 0xFFFB
/* 155C */ sb     $t1, 0x358($s2)
.L1560:
/* 1560 */ lh     $t9, 0x0($s3)
.L1564:
/* 1564 */ lw     $a0, 0x0($s2)
/* 1568 */ or     $a1, $s2, $zero
/* 156C */ sw     $t9, 0xA0($s2)
/* 1570 */ lw     $t9, GOT_text($gp)
/* 1574 */ lwc1   $f4, 0x10($s3)
/* 1578 */ addiu  $t9, $t9, %lo(RobotAnimPatrol_updateLight)
/* 157C */ jalr   $t9
/* 1580 */ swc1   $f4, 0x28($s2)
/* 1584 */ lw     $gp, 0x38($sp)
/* 1588 */ or     $a0, $s3, $zero
/* 158C */ or     $a1, $s2, $zero
/* 1590 */ lw     $t9, GOT_text($gp)
/* 1594 */ addiu  $t9, $t9, %lo(RobotAnimPatrol_updateGun)
/* 1598 */ jalr   $t9
/* 159C */ nop
/* 15A0 */ lw     $gp, 0x38($sp)
/* 15A4 */ or     $a0, $s3, $zero
/* 15A8 */ or     $a1, $s4, $zero
/* 15AC */ lw     $t9, GOT_text($gp)
/* 15B0 */ addiu  $t9, $t9, %lo(RobotAnimPatrol_handleMessages)
/* 15B4 */ jalr   $t9
/* 15B8 */ nop
/* 15BC */ lbu    $v0, 0xAA($s2)
/* 15C0 */ lw     $gp, 0x38($sp)
/* 15C4 */ addiu  $at, $zero, 0x2
/* 15C8 */ beql   $v0, $zero, .L16DC
/* 15CC */ lw     $v0, 0x58($sp)
/* 15D0 */ bnel   $v0, $at, .L1624
/* 15D4 */ lh     $t4, 0x7A($s4)
/* 15D8 */ lw     $at, GOT_ro($gp)
/* 15DC */ lwc1   $f6, 0x28($s3)
/* 15E0 */ lwc1   $f16, 0x10($s3)
/* 15E4 */ lwc1   $f18, %lo(ro_A0)($at)
/* 15E8 */ lw     $at, GOT_ro($gp)
/* 15EC */ mul.s  $f10, $f6, $f18
/* 15F0 */ add.s  $f8, $f16, $f10
/* 15F4 */ swc1   $f8, 0x10($s3)
/* 15F8 */ lwc1   $f6, 0x10($s3)
/* 15FC */ lwc1   $f4, %lo(ro_A4)($at)
/* 1600 */ c.lt.s $f4, $f6
/* 1604 */ nop
/* 1608 */ bc1fl  .L1624
/* 160C */ lh     $t4, 0x7A($s4)
/* 1610 */ mtc1   $zero, $f18
/* 1614 */ addiu  $t3, $zero, 0x1
/* 1618 */ swc1   $f18, 0x28($s3)
/* 161C */ sb     $t3, 0xAB($s2)
/* 1620 */ lh     $t4, 0x7A($s4)
.L1624:
/* 1624 */ lui    $at, 0x4348
/* 1628 */ mtc1   $at, $f8
/* 162C */ andi   $t2, $t4, 0xFFFE
/* 1630 */ sh     $t2, 0x7A($s4)
/* 1634 */ lh     $t5, 0x7A($s4)
/* 1638 */ lui    $at, 0x4396
/* 163C */ andi   $t7, $t5, 0xFFFD
/* 1640 */ sh     $t7, 0x7A($s4)
/* 1644 */ lh     $t6, 0x2($s3)
/* 1648 */ lwc1   $f0, 0x28($s3)
/* 164C */ lh     $t1, 0x0($s3)
/* 1650 */ mtc1   $t6, $f16
/* 1654 */ mul.s  $f4, $f8, $f0
/* 1658 */ cvt.s.w $f10, $f16
/* 165C */ mtc1   $t1, $f16
/* 1660 */ nop
/* 1664 */ cvt.s.w $f8, $f16
/* 1668 */ add.s  $f6, $f10, $f4
/* 166C */ mtc1   $at, $f10
/* 1670 */ lui    $at, 0x43C8
/* 1674 */ mtc1   $at, $f16
/* 1678 */ mul.s  $f4, $f10, $f0
/* 167C */ trunc.w.s $f18, $f6
/* 1680 */ mtc1   $zero, $f10
/* 1684 */ mul.s  $f2, $f0, $f16
/* 1688 */ mfc1   $t0, $f18
/* 168C */ sub.s  $f6, $f8, $f4
/* 1690 */ sh     $t0, 0x2($s3)
/* 1694 */ c.le.s $f10, $f2
/* 1698 */ trunc.w.s $f18, $f6
/* 169C */ mfc1   $t3, $f18
/* 16A0 */ bc1f   .L16B0
/* 16A4 */ sh     $t3, 0x0($s3)
/* 16A8 */ b      .L16B4
/* 16AC */ mov.s  $f0, $f2
.L16B0:
/* 16B0 */ neg.s  $f0, $f2
.L16B4:
/* 16B4 */ lh     $t4, 0x4($s3)
/* 16B8 */ mtc1   $t4, $f8
/* 16BC */ nop
/* 16C0 */ cvt.s.w $f4, $f8
/* 16C4 */ add.s  $f6, $f4, $f0
/* 16C8 */ trunc.w.s $f18, $f6
/* 16CC */ mfc1   $t5, $f18
/* 16D0 */ nop
/* 16D4 */ sh     $t5, 0x4($s3)
/* 16D8 */ lw     $v0, 0x58($sp)
.L16DC:
/* 16DC */ lw     $ra, 0x3C($sp)
/* 16E0 */ lw     $s0, 0x24($sp)
/* 16E4 */ lw     $s1, 0x28($sp)
/* 16E8 */ lw     $s2, 0x2C($sp)
/* 16EC */ lw     $s3, 0x30($sp)
/* 16F0 */ lw     $s4, 0x34($sp)
/* 16F4 */ jr     $ra
/* 16F8 */ addiu  $sp, $sp, 0x90

# is the player within 300 and in the light cone?
glabel RobotAnimPatrol_seesPlayer
/* 16FC */ lui    $gp, 0x0
/* 1700 */ ori    $gp, $gp, 0x0
/* 1704 */ nop
/* 1708 */ addiu  $sp, $sp, -0x78
/* 170C */ sw     $ra, 0x1C($sp)
/* 1710 */ sw     $gp, 0x18($sp)
/* 1714 */ lw     $t9, GOT_objGetPlayer($gp)
/* 1718 */ sw     $a0, 0x78($sp)
/* 171C */ jalr   $t9
/* 1720 */ nop
/* 1724 */ lw     $gp, 0x18($sp)
/* 1728 */ lw     $a0, 0x78($sp)
/* 172C */ bnez   $v0, .L173C
/* 1730 */ or     $v1, $v0, $zero
/* 1734 */ b      .L1918
/* 1738 */ or     $v0, $zero, $zero
.L173C:
/* 173C */ lwc1   $f4, 0xC($v1)
/* 1740 */ lui    $at, 0x420C
/* 1744 */ mtc1   $at, $f8
/* 1748 */ swc1   $f4, 0x50($sp)
/* 174C */ lwc1   $f6, 0x10($v1)
/* 1750 */ lwc1   $f18, 0x50($sp)
/* 1754 */ lw     $t9, GOT_sqrtf($gp)
/* 1758 */ add.s  $f10, $f6, $f8
/* 175C */ swc1   $f10, 0x54($sp)
/* 1760 */ lwc1   $f16, 0x14($v1)
/* 1764 */ lwc1   $f8, 0x54($sp)
/* 1768 */ swc1   $f16, 0x58($sp)
/* 176C */ lwc1   $f4, 0xC($a0)
/* 1770 */ lw     $v0, 0xB8($a0)
/* 1774 */ sub.s  $f6, $f18, $f4
/* 1778 */ lwc1   $f18, 0x58($sp)
/* 177C */ swc1   $f6, 0x68($sp)
/* 1780 */ lwc1   $f10, 0x10($a0)
/* 1784 */ sub.s  $f16, $f8, $f10
/* 1788 */ mul.s  $f10, $f6, $f6
/* 178C */ swc1   $f16, 0x6C($sp)
/* 1790 */ lwc1   $f4, 0x14($a0)
/* 1794 */ sw     $v0, 0x40($sp)
/* 1798 */ sub.s  $f8, $f18, $f4
/* 179C */ mul.s  $f18, $f16, $f16
/* 17A0 */ swc1   $f8, 0x70($sp)
/* 17A4 */ mul.s  $f6, $f8, $f8
/* 17A8 */ add.s  $f4, $f10, $f18
/* 17AC */ jalr   $t9
/* 17B0 */ add.s  $f12, $f6, $f4
/* 17B4 */ lui    $at, 0x4396
/* 17B8 */ mtc1   $at, $f16
/* 17BC */ lw     $gp, 0x18($sp)
/* 17C0 */ lw     $v0, 0x40($sp)
/* 17C4 */ c.lt.s $f0, $f16
/* 17C8 */ nop
/* 17CC */ bc1fl  .L1918
/* 17D0 */ or     $v0, $zero, $zero
/* 17D4 */ lw     $t6, 0x0($v0)
/* 17D8 */ lwc1   $f10, 0x50($sp)
/* 17DC */ lwc1   $f6, 0x54($sp)
/* 17E0 */ lwc1   $f18, 0xC($t6)
/* 17E4 */ lw     $t9, GOT_sqrtf($gp)
/* 17E8 */ sub.s  $f8, $f10, $f18
/* 17EC */ lwc1   $f10, 0x58($sp)
/* 17F0 */ swc1   $f8, 0x5C($sp)
/* 17F4 */ lw     $t7, 0x0($v0)
/* 17F8 */ lwc1   $f4, 0x10($t7)
/* 17FC */ sub.s  $f16, $f6, $f4
/* 1800 */ swc1   $f16, 0x60($sp)
/* 1804 */ lw     $t8, 0x0($v0)
/* 1808 */ lwc1   $f18, 0x14($t8)
/* 180C */ sub.s  $f8, $f10, $f18
/* 1810 */ swc1   $f8, 0x64($sp)
/* 1814 */ lwc1   $f0, 0x84($v0)
/* 1818 */ lwc1   $f2, 0x8C($v0)
/* 181C */ sw     $v0, 0x40($sp)
/* 1820 */ mul.s  $f6, $f0, $f0
/* 1824 */ nop
/* 1828 */ mul.s  $f4, $f2, $f2
/* 182C */ jalr   $t9
/* 1830 */ add.s  $f12, $f6, $f4
/* 1834 */ lw     $v0, 0x40($sp)
/* 1838 */ lw     $gp, 0x18($sp)
/* 183C */ mov.s  $f14, $f0
/* 1840 */ lw     $t9, 0x0($v0)
/* 1844 */ lh     $t0, 0x0($t9)
/* 1848 */ lw     $t9, GOT_arctan2f($gp)
/* 184C */ negu   $t1, $t0
/* 1850 */ sh     $t1, 0x28($sp)
/* 1854 */ jalr   $t9
/* 1858 */ lwc1   $f12, 0x88($v0)
/* 185C */ lw     $gp, 0x18($sp)
/* 1860 */ sh     $v0, 0x2A($sp)
/* 1864 */ sh     $zero, 0x2C($sp)
/* 1868 */ lw     $t9, GOT_vec3fRotateYpr($gp)
/* 186C */ addiu  $a0, $sp, 0x28
/* 1870 */ addiu  $a1, $sp, 0x5C
/* 1874 */ jalr   $t9
/* 1878 */ nop
/* 187C */ lwc1   $f0, 0x5C($sp)
/* 1880 */ lwc1   $f2, 0x60($sp)
/* 1884 */ lw     $gp, 0x18($sp)
/* 1888 */ mul.s  $f16, $f0, $f0
/* 188C */ lw     $t9, GOT_sqrtf($gp)
/* 1890 */ mul.s  $f10, $f2, $f2
/* 1894 */ jalr   $t9
/* 1898 */ add.s  $f12, $f16, $f10
/* 189C */ lui    $at, 0x4248
/* 18A0 */ mtc1   $at, $f14
/* 18A4 */ lwc1   $f18, 0x60($sp)
/* 18A8 */ lui    $at, 0x420C
/* 18AC */ mtc1   $at, $f6
/* 18B0 */ mul.s  $f8, $f18, $f14
/* 18B4 */ lw     $gp, 0x18($sp)
/* 18B8 */ lwc1   $f4, 0x64($sp)
/* 18BC */ div.s  $f12, $f8, $f6
/* 18C0 */ c.lt.s $f14, $f12
/* 18C4 */ nop
/* 18C8 */ bc1fl  .L18D8
/* 18CC */ c.le.s $f0, $f12
/* 18D0 */ mov.s  $f12, $f14
/* 18D4 */ c.le.s $f0, $f12
.L18D8:
/* 18D8 */ or     $v0, $zero, $zero
/* 18DC */ bc1f   .L18E8
/* 18E0 */ nop
/* 18E4 */ addiu  $v0, $zero, 0x1
.L18E8:
/* 18E8 */ beql   $v0, $zero, .L191C
/* 18EC */ lw     $ra, 0x1C($sp)
/* 18F0 */ mtc1   $zero, $f16
/* 18F4 */ or     $v0, $zero, $zero
/* 18F8 */ c.lt.s $f4, $f16
/* 18FC */ nop
/* 1900 */ bc1fl  .L191C
/* 1904 */ lw     $ra, 0x1C($sp)
/* 1908 */ addiu  $v0, $zero, 0x1
/* 190C */ b      .L191C
/* 1910 */ lw     $ra, 0x1C($sp)
/* 1914 */ or     $v0, $zero, $zero
.L1918:
/* 1918 */ lw     $ra, 0x1C($sp)
.L191C:
/* 191C */ addiu  $sp, $sp, 0x78
/* 1920 */ jr     $ra
/* 1924 */ nop

# sound, projectile 0x2007 and particle at the hit point
glabel RobotAnimPatrol_shoot
/* 1928 */ lui    $gp, 0x0
/* 192C */ ori    $gp, $gp, 0x0
/* 1930 */ nop
/* 1934 */ addiu  $sp, $sp, -0x70
/* 1938 */ sw     $s0, 0x24($sp)
/* 193C */ or     $s0, $a1, $zero
/* 1940 */ sw     $ra, 0x2C($sp)
/* 1944 */ sw     $gp, 0x28($sp)
/* 1948 */ sw     $a0, 0x70($sp)
/* 194C */ lw     $t9, GOT_mathRnd($gp)
/* 1950 */ or     $a0, $zero, $zero
/* 1954 */ addiu  $a1, $zero, 0xC8
/* 1958 */ jalr   $t9
/* 195C */ nop
/* 1960 */ addiu  $t6, $v0, -0x64
/* 1964 */ mtc1   $t6, $f4
/* 1968 */ lui    $at, 0x447A
/* 196C */ mtc1   $at, $f8
/* 1970 */ cvt.s.w $f6, $f4
/* 1974 */ lw     $gp, 0x28($sp)
/* 1978 */ sw     $zero, 0x10($sp)
/* 197C */ sw     $zero, 0x14($sp)
/* 1980 */ lw     $t7, GOT_gDLL_amsfx($gp)
/* 1984 */ sw     $zero, 0x18($sp)
/* 1988 */ div.s  $f10, $f6, $f8
/* 198C */ lw     $t7, 0x0($t7)
/* 1990 */ lw     $a0, 0x70($sp)
/* 1994 */ addiu  $a1, $zero, 0x115
/* 1998 */ addiu  $a2, $zero, 0x7F
/* 199C */ or     $a3, $zero, $zero
/* 19A0 */ swc1   $f10, 0x6C($sp)
/* 19A4 */ lw     $t8, 0x0($t7)
/* 19A8 */ lw     $t9, 0xC($t8)  # gDLL_amsfx[2]
/* 19AC */ jalr   $t9
/* 19B0 */ nop
/* 19B4 */ lw     $gp, 0x28($sp)
/* 19B8 */ lui    $at, 0x3F80
/* 19BC */ mtc1   $at, $f16
/* 19C0 */ lw     $t0, GOT_gDLL_amsfx($gp)
/* 19C4 */ lwc1   $f18, 0x6C($sp)
/* 19C8 */ or     $a0, $zero, $zero
/* 19CC */ lw     $t0, 0x0($t0)
/* 19D0 */ add.s  $f4, $f16, $f18
/* 19D4 */ lw     $t1, 0x0($t0)
/* 19D8 */ mfc1   $a1, $f4
/* 19DC */ lw     $t9, 0x18($t1)  # gDLL_amsfx[5]
/* 19E0 */ jalr   $t9
/* 19E4 */ nop
/* 19E8 */ lwc1   $f6, 0x90($s0)
/* 19EC */ lui    $at, 0x3F80
/* 19F0 */ mtc1   $at, $f0
/* 19F4 */ swc1   $f6, 0x48($sp)
/* 19F8 */ lwc1   $f8, 0x94($s0)
/* 19FC */ lw     $gp, 0x28($sp)
/* 1A00 */ addiu  $a0, $zero, 0x2007
/* 1A04 */ swc1   $f8, 0x4C($sp)
/* 1A08 */ lwc1   $f10, 0x98($s0)
/* 1A0C */ sh     $zero, 0x3C($sp)
/* 1A10 */ sh     $zero, 0x40($sp)
/* 1A14 */ sh     $zero, 0x3E($sp)
/* 1A18 */ swc1   $f0, 0x44($sp)
/* 1A1C */ swc1   $f10, 0x50($sp)
/* 1A20 */ lwc1   $f16, 0x60($s0)
/* 1A24 */ lw     $t9, GOT_dllLoad($gp)
/* 1A28 */ addiu  $a1, $zero, 0x1
/* 1A2C */ swc1   $f16, 0x60($sp)
/* 1A30 */ lwc1   $f18, 0x64($s0)
/* 1A34 */ swc1   $f18, 0x64($sp)
/* 1A38 */ lwc1   $f4, 0x68($s0)
/* 1A3C */ sh     $zero, 0x54($sp)
/* 1A40 */ sh     $zero, 0x58($sp)
/* 1A44 */ sh     $zero, 0x56($sp)
/* 1A48 */ swc1   $f0, 0x5C($sp)
/* 1A4C */ jalr   $t9
/* 1A50 */ swc1   $f4, 0x68($sp)
/* 1A54 */ lw     $gp, 0x28($sp)
/* 1A58 */ or     $s0, $v0, $zero
/* 1A5C */ lw     $t9, GOT_objGetPlayer($gp)
/* 1A60 */ jalr   $t9
/* 1A64 */ nop
/* 1A68 */ addiu  $t2, $zero, -0x1
/* 1A6C */ addiu  $t3, $zero, 0x7
/* 1A70 */ addiu  $t4, $sp, 0x3C
/* 1A74 */ sw     $t4, 0x18($sp)
/* 1A78 */ sw     $t3, 0x14($sp)
/* 1A7C */ sw     $t2, 0x10($sp)
/* 1A80 */ lw     $t5, 0x0($s0)
/* 1A84 */ lw     $gp, 0x28($sp)
/* 1A88 */ or     $a0, $v0, $zero
/* 1A8C */ lw     $t9, 0x4($t5)
/* 1A90 */ or     $a1, $zero, $zero
/* 1A94 */ addiu  $a2, $sp, 0x54
/* 1A98 */ jalr   $t9
/* 1A9C */ addiu  $a3, $zero, 0x1
/* 1AA0 */ lw     $gp, 0x28($sp)
/* 1AA4 */ addiu  $t6, $zero, -0x1
/* 1AA8 */ sw     $t6, 0x10($sp)
/* 1AAC */ lw     $t7, GOT_gDLL_partfx($gp)
/* 1AB0 */ sw     $zero, 0x14($sp)
/* 1AB4 */ lw     $a0, 0x70($sp)
/* 1AB8 */ lw     $t7, 0x0($t7)
/* 1ABC */ addiu  $a1, $zero, 0x86
/* 1AC0 */ addiu  $a2, $sp, 0x54
/* 1AC4 */ lw     $t8, 0x0($t7)
/* 1AC8 */ addiu  $a3, $zero, 0x1
/* 1ACC */ lw     $t9, 0x8($t8)  # gDLL_partfx[1]
/* 1AD0 */ jalr   $t9
/* 1AD4 */ nop
/* 1AD8 */ beqz   $s0, .L1AF4
/* 1ADC */ lw     $gp, 0x28($sp)
/* 1AE0 */ lw     $t9, GOT_dllFree($gp)
/* 1AE4 */ or     $a0, $s0, $zero
/* 1AE8 */ jalr   $t9
/* 1AEC */ nop
/* 1AF0 */ lw     $gp, 0x28($sp)
.L1AF4:
/* 1AF4 */ lw     $ra, 0x2C($sp)
/* 1AF8 */ lw     $s0, 0x24($sp)
/* 1AFC */ addiu  $sp, $sp, 0x70
/* 1B00 */ jr     $ra
/* 1B04 */ nop

# animation; aims once per round
glabel RobotAnimPatrol_updateGun
/* 1B08 */ lui    $gp, 0x0
/* 1B0C */ ori    $gp, $gp, 0x0
/* 1B10 */ nop
/* 1B14 */ addiu  $sp, $sp, -0x20
/* 1B18 */ sw     $ra, 0x1C($sp)
/* 1B1C */ sw     $gp, 0x18($sp)
/* 1B20 */ lbu    $t6, 0x52($a1)
/* 1B24 */ addiu  $at, $zero, 0x1
/* 1B28 */ bnel   $t6, $at, .L1B58
/* 1B2C */ lui    $at, 0x3F80
/* 1B30 */ lw     $t9, GOT_text($gp)
/* 1B34 */ sw     $a0, 0x20($sp)
/* 1B38 */ sw     $a1, 0x24($sp)
/* 1B3C */ addiu  $t9, $t9, %lo(RobotAnimPatrol_aimGun)
/* 1B40 */ jalr   $t9
/* 1B44 */ nop
/* 1B48 */ lw     $gp, 0x18($sp)
/* 1B4C */ lw     $a0, 0x20($sp)
/* 1B50 */ lw     $a1, 0x24($sp)
/* 1B54 */ lui    $at, 0x3F80
.L1B58:
/* 1B58 */ mtc1   $at, $f6
/* 1B5C */ lwc1   $f4, 0x98($a0)
/* 1B60 */ addiu  $t7, $zero, 0x1
/* 1B64 */ lui    $at, 0x4F80
/* 1B68 */ c.le.s $f6, $f4
/* 1B6C */ nop
/* 1B70 */ bc1fl  .L1B84
/* 1B74 */ sb     $zero, 0x52($a1)
/* 1B78 */ b      .L1B84
/* 1B7C */ sb     $t7, 0x52($a1)
/* 1B80 */ sb     $zero, 0x52($a1)
.L1B84:
/* 1B84 */ lw     $t8, GOT_D_8008C950($gp)
/* 1B88 */ lui    $a1, 0x3CA3
/* 1B8C */ ori    $a1, $a1, 0xD70A
/* 1B90 */ lbu    $t8, 0x0($t8)
/* 1B94 */ mtc1   $t8, $f8
/* 1B98 */ bgez   $t8, .L1BAC
/* 1B9C */ cvt.s.w $f8, $f8
/* 1BA0 */ mtc1   $at, $f10
/* 1BA4 */ nop
/* 1BA8 */ add.s  $f8, $f8, $f10
.L1BAC:
/* 1BAC */ lw     $t9, GOT_objAdvanceAnim($gp)
/* 1BB0 */ mfc1   $a2, $f8
/* 1BB4 */ or     $a3, $zero, $zero
/* 1BB8 */ jalr   $t9
/* 1BBC */ nop
/* 1BC0 */ lw     $gp, 0x18($sp)
/* 1BC4 */ lw     $ra, 0x1C($sp)
/* 1BC8 */ addiu  $sp, $sp, 0x20
/* 1BCC */ jr     $ra
/* 1BD0 */ nop

# tilts the gun to the target and allows a shot
glabel RobotAnimPatrol_aimGun
/* 1BD4 */ lui    $gp, 0x0
/* 1BD8 */ ori    $gp, $gp, 0x0
/* 1BDC */ nop
/* 1BE0 */ addiu  $sp, $sp, -0x40
/* 1BE4 */ sw     $ra, 0x1C($sp)
/* 1BE8 */ sw     $gp, 0x18($sp)
/* 1BEC */ or     $a2, $a1, $zero
/* 1BF0 */ lbu    $t6, 0xA8($a2)
/* 1BF4 */ bnel   $t6, $zero, .L1CF8
/* 1BF8 */ lw     $ra, 0x1C($sp)
/* 1BFC */ lbu    $t7, 0xA9($a2)
/* 1C00 */ beql   $t7, $zero, .L1CF8
/* 1C04 */ lw     $ra, 0x1C($sp)
/* 1C08 */ lw     $t8, 0x4($a2)
/* 1C0C */ beql   $t8, $zero, .L1CF0
/* 1C10 */ addiu  $t7, $zero, 0x1
/* 1C14 */ lw     $t9, GOT_objFindJoint($gp)
/* 1C18 */ addiu  $a1, $zero, 0x1
/* 1C1C */ sw     $a2, 0x44($sp)
/* 1C20 */ jalr   $t9
/* 1C24 */ nop
/* 1C28 */ mtc1   $zero, $f14
/* 1C2C */ lw     $a2, 0x44($sp)
/* 1C30 */ sw     $v0, 0x2C($sp)
/* 1C34 */ swc1   $f14, 0x20($sp)
/* 1C38 */ swc1   $f14, 0x24($sp)
/* 1C3C */ swc1   $f14, 0x28($sp)
/* 1C40 */ lw     $t9, 0x4($a2)
/* 1C44 */ lwc1   $f4, 0x20($sp)
/* 1C48 */ lwc1   $f10, 0x24($sp)
/* 1C4C */ lwc1   $f6, 0xC($t9)
/* 1C50 */ lw     $gp, 0x18($sp)
/* 1C54 */ add.s  $f8, $f4, $f6
/* 1C58 */ lwc1   $f4, 0x28($sp)
/* 1C5C */ lw     $t9, GOT_sqrtf($gp)
/* 1C60 */ swc1   $f8, 0x20($sp)
/* 1C64 */ lw     $t0, 0x4($a2)
/* 1C68 */ lwc1   $f16, 0x10($t0)
/* 1C6C */ add.s  $f18, $f10, $f16
/* 1C70 */ swc1   $f18, 0x24($sp)
/* 1C74 */ lw     $t1, 0x4($a2)
/* 1C78 */ lwc1   $f6, 0x14($t1)
/* 1C7C */ add.s  $f10, $f4, $f6
/* 1C80 */ swc1   $f10, 0x28($sp)
/* 1C84 */ lwc1   $f4, 0x58($a2)
/* 1C88 */ lwc1   $f16, 0x54($a2)
/* 1C8C */ sub.s  $f6, $f18, $f4
/* 1C90 */ sub.s  $f0, $f8, $f16
/* 1C94 */ swc1   $f6, 0x34($sp)
/* 1C98 */ lwc1   $f8, 0x5C($a2)
/* 1C9C */ mul.s  $f16, $f0, $f0
/* 1CA0 */ sub.s  $f2, $f10, $f8
/* 1CA4 */ mul.s  $f18, $f2, $f2
/* 1CA8 */ jalr   $t9
/* 1CAC */ add.s  $f12, $f16, $f18
/* 1CB0 */ lw     $gp, 0x18($sp)
/* 1CB4 */ lwc1   $f12, 0x34($sp)
/* 1CB8 */ mov.s  $f14, $f0
/* 1CBC */ lw     $t9, GOT_arctan2f($gp)
/* 1CC0 */ jalr   $t9
/* 1CC4 */ nop
/* 1CC8 */ lw     $a2, 0x44($sp)
/* 1CCC */ lw     $gp, 0x18($sp)
/* 1CD0 */ negu   $t2, $v0
/* 1CD4 */ sh     $t2, 0x3C($a2)
/* 1CD8 */ lh     $t3, 0x3C($a2)
/* 1CDC */ lw     $t6, 0x2C($sp)
/* 1CE0 */ addiu  $t4, $zero, 0x238C
/* 1CE4 */ subu   $t5, $t4, $t3
/* 1CE8 */ sh     $t5, 0x0($t6)
/* 1CEC */ addiu  $t7, $zero, 0x1
.L1CF0:
/* 1CF0 */ sb     $t7, 0xA8($a2)
/* 1CF4 */ lw     $ra, 0x1C($sp)
.L1CF8:
/* 1CF8 */ addiu  $sp, $sp, 0x40
/* 1CFC */ jr     $ra
/* 1D00 */ nop

# ends the light cone at walls and scrolls its texture
glabel RobotAnimPatrol_updateLight
/* 1D04 */ lui    $gp, 0x0
/* 1D08 */ ori    $gp, $gp, 0x0
/* 1D0C */ nop
/* 1D10 */ addiu  $sp, $sp, -0x70
/* 1D14 */ sw     $s2, 0x24($sp)
/* 1D18 */ sw     $s0, 0x1C($sp)
/* 1D1C */ or     $s0, $a0, $zero
/* 1D20 */ or     $s2, $a1, $zero
/* 1D24 */ sw     $ra, 0x2C($sp)
/* 1D28 */ sw     $gp, 0x28($sp)
/* 1D2C */ sw     $s1, 0x20($sp)
/* 1D30 */ lw     $t9, GOT_objGetWorldPosition($gp)
/* 1D34 */ lw     $s1, 0x64($s0)
/* 1D38 */ or     $a0, $s0, $zero
/* 1D3C */ addiu  $a1, $s0, 0x18
/* 1D40 */ addiu  $a2, $s0, 0x1C
/* 1D44 */ jalr   $t9
/* 1D48 */ addiu  $a3, $s0, 0x20
/* 1D4C */ lwc1   $f4, 0x14($s1)
/* 1D50 */ lui    $at, 0x4348
/* 1D54 */ mtc1   $at, $f0
/* 1D58 */ neg.s  $f6, $f4
/* 1D5C */ lw     $gp, 0x28($sp)
/* 1D60 */ swc1   $f6, 0x3C($sp)
/* 1D64 */ lwc1   $f8, 0x18($s1)
/* 1D68 */ lwc1   $f4, 0x3C($sp)
/* 1D6C */ lw     $t9, GOT_voxWorldToCell($gp)
/* 1D70 */ neg.s  $f10, $f8
/* 1D74 */ mul.s  $f6, $f4, $f0
/* 1D78 */ swc1   $f10, 0x40($sp)
/* 1D7C */ lwc1   $f16, 0x1C($s1)
/* 1D80 */ lwc1   $f8, 0x40($sp)
/* 1D84 */ addiu  $a0, $s0, 0xC
/* 1D88 */ addiu  $a1, $sp, 0x64
/* 1D8C */ neg.s  $f18, $f16
/* 1D90 */ mul.s  $f10, $f8, $f0
/* 1D94 */ swc1   $f18, 0x44($sp)
/* 1D98 */ lwc1   $f16, 0x44($sp)
/* 1D9C */ swc1   $f6, 0x48($sp)
/* 1DA0 */ mul.s  $f18, $f16, $f0
/* 1DA4 */ swc1   $f10, 0x4C($sp)
/* 1DA8 */ swc1   $f18, 0x50($sp)
/* 1DAC */ lwc1   $f4, 0xC($s0)
/* 1DB0 */ add.s  $f8, $f6, $f4
/* 1DB4 */ swc1   $f8, 0x48($sp)
/* 1DB8 */ lwc1   $f16, 0x10($s0)
/* 1DBC */ add.s  $f6, $f10, $f16
/* 1DC0 */ swc1   $f6, 0x4C($sp)
/* 1DC4 */ lwc1   $f4, 0x14($s0)
/* 1DC8 */ add.s  $f8, $f18, $f4
/* 1DCC */ jalr   $t9
/* 1DD0 */ swc1   $f8, 0x50($sp)
/* 1DD4 */ lw     $gp, 0x28($sp)
/* 1DD8 */ addiu  $a0, $sp, 0x48
/* 1DDC */ addiu  $a1, $sp, 0x5C
/* 1DE0 */ lw     $t9, GOT_voxWorldToCell($gp)
/* 1DE4 */ jalr   $t9
/* 1DE8 */ nop
/* 1DEC */ lw     $gp, 0x28($sp)
/* 1DF0 */ addiu  $a0, $sp, 0x64
/* 1DF4 */ addiu  $a1, $sp, 0x5C
/* 1DF8 */ lw     $t9, GOT_voxLineOfSight($gp)
/* 1DFC */ addiu  $a2, $sp, 0x54
/* 1E00 */ or     $a3, $zero, $zero
/* 1E04 */ jalr   $t9
/* 1E08 */ sw     $zero, 0x10($sp)
/* 1E0C */ bnez   $v0, .L1EE4
/* 1E10 */ lw     $gp, 0x28($sp)
/* 1E14 */ lw     $t9, GOT_voxCellToWorld($gp)
/* 1E18 */ addiu  $a0, $sp, 0x48
/* 1E1C */ addiu  $a1, $sp, 0x54
/* 1E20 */ jalr   $t9
/* 1E24 */ nop
/* 1E28 */ lwc1   $f10, 0x48($sp)
/* 1E2C */ lwc1   $f16, 0xC($s0)
/* 1E30 */ lwc1   $f18, 0x4C($sp)
/* 1E34 */ lw     $gp, 0x28($sp)
/* 1E38 */ sub.s  $f6, $f10, $f16
/* 1E3C */ lwc1   $f10, 0x50($sp)
/* 1E40 */ lw     $t9, GOT_sqrtf($gp)
/* 1E44 */ swc1   $f6, 0x48($sp)
/* 1E48 */ lwc1   $f4, 0x10($s0)
/* 1E4C */ sub.s  $f8, $f18, $f4
/* 1E50 */ mul.s  $f4, $f6, $f6
/* 1E54 */ swc1   $f8, 0x4C($sp)
/* 1E58 */ lwc1   $f16, 0x14($s0)
/* 1E5C */ sub.s  $f18, $f10, $f16
/* 1E60 */ mul.s  $f10, $f8, $f8
/* 1E64 */ swc1   $f18, 0x50($sp)
/* 1E68 */ mul.s  $f6, $f18, $f18
/* 1E6C */ add.s  $f16, $f4, $f10
/* 1E70 */ jalr   $t9
/* 1E74 */ add.s  $f12, $f6, $f16
/* 1E78 */ lui    $at, 0x4120
/* 1E7C */ mtc1   $at, $f8
/* 1E80 */ lwc1   $f4, 0x3C($sp)
/* 1E84 */ lwc1   $f18, 0x40($sp)
/* 1E88 */ sub.s  $f2, $f0, $f8
/* 1E8C */ lwc1   $f16, 0x44($sp)
/* 1E90 */ lw     $gp, 0x28($sp)
/* 1E94 */ mul.s  $f10, $f4, $f2
/* 1E98 */ nop
/* 1E9C */ mul.s  $f6, $f18, $f2
/* 1EA0 */ nop
/* 1EA4 */ mul.s  $f8, $f16, $f2
/* 1EA8 */ swc1   $f10, 0x48($sp)
/* 1EAC */ swc1   $f6, 0x4C($sp)
/* 1EB0 */ swc1   $f8, 0x50($sp)
/* 1EB4 */ lwc1   $f4, 0xC($s0)
/* 1EB8 */ add.s  $f18, $f10, $f4
/* 1EBC */ swc1   $f18, 0x20($s1)
/* 1EC0 */ lwc1   $f16, 0x10($s0)
/* 1EC4 */ lwc1   $f6, 0x4C($sp)
/* 1EC8 */ add.s  $f8, $f6, $f16
/* 1ECC */ swc1   $f8, 0x24($s1)
/* 1ED0 */ lwc1   $f4, 0x14($s0)
/* 1ED4 */ lwc1   $f10, 0x50($sp)
/* 1ED8 */ add.s  $f18, $f10, $f4
/* 1EDC */ b      .L1EFC
/* 1EE0 */ swc1   $f18, 0x28($s1)
.L1EE4:
/* 1EE4 */ lwc1   $f6, 0xC($s0)
/* 1EE8 */ swc1   $f6, 0x20($s1)
/* 1EEC */ lwc1   $f16, 0x10($s0)
/* 1EF0 */ swc1   $f16, 0x24($s1)
/* 1EF4 */ lwc1   $f8, 0x14($s0)
/* 1EF8 */ swc1   $f8, 0x28($s1)
.L1EFC:
/* 1EFC */ lw     $t7, GOT_D_8008C950($gp)
/* 1F00 */ lh     $t6, 0x3A($s2)
/* 1F04 */ lbu    $t7, 0x0($t7)
/* 1F08 */ sll    $t8, $t7, 2
/* 1F0C */ addu   $t9, $t6, $t8
/* 1F10 */ sh     $t9, 0x3A($s2)
/* 1F14 */ lh     $t0, 0x3A($s2)
/* 1F18 */ slti   $at, $t0, 0x400
/* 1F1C */ bnez   $at, .L1F28
/* 1F20 */ nop
/* 1F24 */ sh     $zero, 0x3A($s2)
.L1F28:
/* 1F28 */ lw     $t9, GOT_objFindTexture($gp)
/* 1F2C */ or     $a0, $s0, $zero
/* 1F30 */ or     $a1, $zero, $zero
/* 1F34 */ jalr   $t9
/* 1F38 */ or     $a2, $zero, $zero
/* 1F3C */ lh     $t1, 0x3A($s2)
/* 1F40 */ lw     $gp, 0x28($sp)
/* 1F44 */ sh     $t1, 0xA($v0)
/* 1F48 */ lw     $ra, 0x2C($sp)
/* 1F4C */ lw     $s0, 0x1C($sp)
/* 1F50 */ lw     $s1, 0x20($sp)
/* 1F54 */ lw     $s2, 0x24($sp)
/* 1F58 */ jr     $ra
/* 1F5C */ addiu  $sp, $sp, 0x70

# draws the red aiming beam; shoots when allowed
glabel RobotAnimPatrol_drawBeam
/* 1F60 */ lui    $gp, 0x0
/* 1F64 */ ori    $gp, $gp, 0x0
/* 1F68 */ nop
/* 1F6C */ addiu  $sp, $sp, -0xA8
/* 1F70 */ sw     $s2, 0x2C($sp)
/* 1F74 */ or     $s2, $a2, $zero
/* 1F78 */ sw     $ra, 0x34($sp)
/* 1F7C */ sw     $gp, 0x30($sp)
/* 1F80 */ sw     $s1, 0x28($sp)
/* 1F84 */ sw     $s0, 0x24($sp)
/* 1F88 */ sw     $a0, 0xA8($sp)
/* 1F8C */ sw     $a3, 0xB4($sp)
/* 1F90 */ lw     $t6, 0xA8($sp)
/* 1F94 */ addiu  $at, $zero, 0x1
/* 1F98 */ lw     $t7, 0xB8($sp)
/* 1F9C */ lw     $s0, 0xB8($t6)
/* 1FA0 */ lw     $t8, 0xA8($sp)
/* 1FA4 */ lbu    $v0, 0x52($s0)
/* 1FA8 */ beq    $v0, $at, .L1FB8
/* 1FAC */ addiu  $at, $zero, 0x4
/* 1FB0 */ bnel   $v0, $at, .L24D4
/* 1FB4 */ lw     $ra, 0x34($sp)
.L1FB8:
/* 1FB8 */ lw     $t9, 0x50($t8)
/* 1FBC */ lhu    $t5, 0x34($a1)
/* 1FC0 */ lb     $t3, 0xAD($t8)
/* 1FC4 */ lw     $t2, 0x2C($t9)
/* 1FC8 */ lw     $s1, 0x0($t7)
/* 1FCC */ andi   $t6, $t5, 0x1
/* 1FD0 */ sll    $t7, $t6, 2
/* 1FD4 */ addu   $t4, $t2, $t3
/* 1FD8 */ lb     $t2, 0x42($t4)
/* 1FDC */ addu   $t9, $a1, $t7
/* 1FE0 */ lw     $t8, 0xC($t9)
/* 1FE4 */ lw     $a0, GOT_D_80092A70($gp)
/* 1FE8 */ sll    $t3, $t2, 6
/* 1FEC */ addu   $v1, $t8, $t3
/* 1FF0 */ lwc1   $f4, 0x30($v1)
/* 1FF4 */ lwc1   $f6, 0x0($a0)
/* 1FF8 */ lw     $a2, GOT_D_80092A74($gp)
/* 1FFC */ add.s  $f8, $f4, $f6
/* 2000 */ swc1   $f8, 0x54($s0)
/* 2004 */ lwc1   $f10, 0x34($v1)
/* 2008 */ swc1   $f10, 0x58($s0)
/* 200C */ lwc1   $f18, 0x38($v1)
/* 2010 */ lwc1   $f4, 0x0($a2)
/* 2014 */ add.s  $f6, $f18, $f4
/* 2018 */ swc1   $f6, 0x5C($s0)
/* 201C */ lw     $t4, 0xA8($sp)
/* 2020 */ lhu    $t2, 0x34($a1)
/* 2024 */ lwc1   $f10, 0x0($a0)
/* 2028 */ lw     $t5, 0x50($t4)
/* 202C */ lb     $t7, 0xAD($t4)
/* 2030 */ andi   $t8, $t2, 0x1
/* 2034 */ lw     $t6, 0x2C($t5)
/* 2038 */ sll    $t3, $t8, 2
/* 203C */ addu   $t5, $a1, $t3
/* 2040 */ addu   $t9, $t6, $t7
/* 2044 */ lb     $t6, 0x2A($t9)
/* 2048 */ lw     $t4, 0xC($t5)
/* 204C */ sll    $t7, $t6, 6
/* 2050 */ addu   $v1, $t4, $t7
/* 2054 */ lwc1   $f8, 0x30($v1)
/* 2058 */ add.s  $f18, $f8, $f10
/* 205C */ swc1   $f18, 0x60($s0)
/* 2060 */ lwc1   $f4, 0x34($v1)
/* 2064 */ lwc1   $f18, 0x60($s0)
/* 2068 */ swc1   $f4, 0x64($s0)
/* 206C */ lwc1   $f6, 0x38($v1)
/* 2070 */ lwc1   $f8, 0x0($a2)
/* 2074 */ lwc1   $f4, 0x54($s0)
/* 2078 */ add.s  $f10, $f6, $f8
/* 207C */ lwc1   $f8, 0x58($s0)
/* 2080 */ lwc1   $f6, 0x64($s0)
/* 2084 */ sub.s  $f0, $f18, $f4
/* 2088 */ swc1   $f10, 0x68($s0)
/* 208C */ lwc1   $f10, 0x68($s0)
/* 2090 */ sub.s  $f2, $f6, $f8
/* 2094 */ mul.s  $f4, $f0, $f0
/* 2098 */ lwc1   $f18, 0x5C($s0)
/* 209C */ swc1   $f0, 0x6C($s0)
/* 20A0 */ mul.s  $f6, $f2, $f2
/* 20A4 */ swc1   $f2, 0x70($s0)
/* 20A8 */ sub.s  $f14, $f10, $f18
/* 20AC */ mul.s  $f10, $f14, $f14
/* 20B0 */ swc1   $f14, 0x74($s0)
/* 20B4 */ add.s  $f8, $f4, $f6
/* 20B8 */ lw     $t9, GOT_sqrtf($gp)
/* 20BC */ jalr   $t9
/* 20C0 */ add.s  $f12, $f10, $f8
/* 20C4 */ lui    $at, 0x4348
/* 20C8 */ mtc1   $at, $f12
/* 20CC */ lui    $at, 0x3F80
/* 20D0 */ mtc1   $at, $f18
/* 20D4 */ lwc1   $f4, 0x6C($s0)
/* 20D8 */ lwc1   $f10, 0x70($s0)
/* 20DC */ div.s  $f2, $f18, $f0
/* 20E0 */ lwc1   $f18, 0x74($s0)
/* 20E4 */ lw     $gp, 0x30($sp)
/* 20E8 */ addiu  $a0, $s0, 0x60
/* 20EC */ addiu  $a1, $sp, 0x9C
/* 20F0 */ lw     $t9, GOT_text($gp)
/* 20F4 */ addiu  $a2, $s0, 0x90
/* 20F8 */ addiu  $t9, $t9, %lo(RobotAnimPatrol_traceBeam)
/* 20FC */ mul.s  $f6, $f4, $f2
/* 2100 */ swc1   $f6, 0x6C($s0)
/* 2104 */ mul.s  $f8, $f10, $f2
/* 2108 */ lwc1   $f6, 0x6C($s0)
/* 210C */ mul.s  $f4, $f18, $f2
/* 2110 */ nop
/* 2114 */ mul.s  $f10, $f6, $f12
/* 2118 */ swc1   $f8, 0x70($s0)
/* 211C */ swc1   $f4, 0x74($s0)
/* 2120 */ swc1   $f10, 0x9C($sp)
/* 2124 */ lwc1   $f8, 0x70($s0)
/* 2128 */ lwc1   $f10, 0x9C($sp)
/* 212C */ mul.s  $f18, $f8, $f12
/* 2130 */ swc1   $f18, 0xA0($sp)
/* 2134 */ lwc1   $f4, 0x74($s0)
/* 2138 */ mul.s  $f6, $f4, $f12
/* 213C */ lwc1   $f4, 0xA0($sp)
/* 2140 */ swc1   $f6, 0xA4($sp)
/* 2144 */ lwc1   $f8, 0x60($s0)
/* 2148 */ add.s  $f18, $f10, $f8
/* 214C */ lwc1   $f8, 0xA4($sp)
/* 2150 */ swc1   $f18, 0x9C($sp)
/* 2154 */ lwc1   $f6, 0x64($s0)
/* 2158 */ add.s  $f10, $f4, $f6
/* 215C */ swc1   $f10, 0xA0($sp)
/* 2160 */ lwc1   $f18, 0x68($s0)
/* 2164 */ add.s  $f4, $f8, $f18
/* 2168 */ swc1   $f4, 0xA4($sp)
/* 216C */ jalr   $t9
/* 2170 */ lw     $a3, 0x4($s0)
/* 2174 */ lw     $gp, 0x30($sp)
/* 2178 */ addiu  $t9, $zero, 0x1
/* 217C */ sw     $t9, 0x18($sp)
/* 2180 */ lw     $t9, GOT_texSetup($gp)
/* 2184 */ lw     $a1, GOT_bss($gp)
/* 2188 */ or     $a0, $s2, $zero
/* 218C */ or     $a2, $zero, $zero
/* 2190 */ addiu  $a3, $zero, 0x12
/* 2194 */ sw     $zero, 0x10($sp)
/* 2198 */ sw     $zero, 0x14($sp)
/* 219C */ jalr   $t9
/* 21A0 */ lw     $a1, %lo(bss_0)($a1)
/* 21A4 */ lw     $gp, 0x30($sp)
/* 21A8 */ addiu  $t2, $zero, 0xFF
/* 21AC */ sw     $t2, 0x10($sp)
/* 21B0 */ lw     $t9, GOT_dlSetPrimColour($gp)
/* 21B4 */ or     $a0, $s2, $zero
/* 21B8 */ addiu  $a1, $zero, 0xFF
/* 21BC */ addiu  $a2, $zero, 0xFF
/* 21C0 */ jalr   $t9
/* 21C4 */ addiu  $a3, $zero, 0xFF
/* 21C8 */ lwc1   $f0, 0x6C($s0)
/* 21CC */ lwc1   $f2, 0x74($s0)
/* 21D0 */ lw     $gp, 0x30($sp)
/* 21D4 */ mul.s  $f6, $f0, $f0
/* 21D8 */ lw     $t9, GOT_sqrtf($gp)
/* 21DC */ mul.s  $f10, $f2, $f2
/* 21E0 */ jalr   $t9
/* 21E4 */ add.s  $f12, $f6, $f10
/* 21E8 */ lw     $gp, 0x30($sp)
/* 21EC */ swc1   $f0, 0x7C($sp)
/* 21F0 */ lwc1   $f14, 0x74($s0)
/* 21F4 */ lw     $t9, GOT_arctan2f($gp)
/* 21F8 */ lwc1   $f12, 0x6C($s0)
/* 21FC */ jalr   $t9
/* 2200 */ nop
/* 2204 */ lw     $gp, 0x30($sp)
/* 2208 */ sh     $v0, 0x84($sp)
/* 220C */ lwc1   $f12, 0x70($s0)
/* 2210 */ lw     $t9, GOT_arctan2f($gp)
/* 2214 */ lwc1   $f14, 0x7C($sp)
/* 2218 */ jalr   $t9
/* 221C */ nop
/* 2220 */ negu   $t8, $v0
/* 2224 */ sh     $t8, 0x86($sp)
/* 2228 */ sh     $zero, 0x88($sp)
/* 222C */ lwc1   $f8, 0x60($s0)
/* 2230 */ lw     $gp, 0x30($sp)
/* 2234 */ mtc1   $zero, $f10
/* 2238 */ swc1   $f8, 0x90($sp)
/* 223C */ lwc1   $f18, 0x64($s0)
/* 2240 */ lw     $at, GOT_ro($gp)
/* 2244 */ lw     $t9, GOT_camPushTransform($gp)
/* 2248 */ swc1   $f18, 0x94($sp)
/* 224C */ lwc1   $f4, 0x68($s0)
/* 2250 */ lwc1   $f6, %lo(ro_A8)($at)
/* 2254 */ sw     $zero, 0x14($sp)
/* 2258 */ or     $a0, $s2, $zero
/* 225C */ lw     $a1, 0xB4($sp)
/* 2260 */ addiu  $a2, $sp, 0x84
/* 2264 */ lui    $a3, 0x3F80
/* 2268 */ swc1   $f10, 0x10($sp)
/* 226C */ swc1   $f4, 0x98($sp)
/* 2270 */ jalr   $t9
/* 2274 */ swc1   $f6, 0x8C($sp)
/* 2278 */ lw     $gp, 0x30($sp)
/* 227C */ lw     $t3, 0xBC($sp)
/* 2280 */ addiu  $a2, $zero, 0x20
/* 2284 */ lw     $t9, GOT_bcopy($gp)
/* 2288 */ lw     $a0, GOT_data($gp)
/* 228C */ lw     $a1, 0x0($t3)
/* 2290 */ jalr   $t9
/* 2294 */ addiu  $a0, $a0, %lo(data_0)
/* 2298 */ lw     $gp, 0x30($sp)
/* 229C */ lw     $v1, 0x0($s2)
/* 22A0 */ lui    $t6, 0x100
/* 22A4 */ ori    $t6, $t6, 0x4008
/* 22A8 */ addiu  $t5, $v1, 0x8
/* 22AC */ sw     $t5, 0x0($s2)
/* 22B0 */ sw     $t6, 0x0($v1)
/* 22B4 */ lw     $t4, 0xB8($sp)
/* 22B8 */ lui    $at, 0x8000
/* 22BC */ or     $a0, $s2, $zero
/* 22C0 */ lw     $t7, 0x0($t4)
/* 22C4 */ addu   $t9, $t7, $at
/* 22C8 */ sw     $t9, 0x4($v1)
/* 22CC */ lw     $t9, GOT_dlTriangles($gp)
/* 22D0 */ lw     $t2, 0xBC($sp)
/* 22D4 */ addiu  $a2, $zero, 0x2
/* 22D8 */ jalr   $t9
/* 22DC */ lw     $a1, 0x0($t2)
/* 22E0 */ lwc1   $f8, 0x90($s0)
/* 22E4 */ lwc1   $f18, 0x60($s0)
/* 22E8 */ lwc1   $f4, 0x98($s0)
/* 22EC */ lwc1   $f6, 0x68($s0)
/* 22F0 */ sub.s  $f2, $f8, $f18
/* 22F4 */ lw     $gp, 0x30($sp)
/* 22F8 */ sub.s  $f14, $f4, $f6
/* 22FC */ mul.s  $f10, $f2, $f2
/* 2300 */ lw     $t9, GOT_sqrtf($gp)
/* 2304 */ mul.s  $f8, $f14, $f14
/* 2308 */ jalr   $t9
/* 230C */ add.s  $f12, $f10, $f8
/* 2310 */ lw     $gp, 0x30($sp)
/* 2314 */ swc1   $f0, 0x7C($sp)
/* 2318 */ lh     $a0, 0x86($sp)
/* 231C */ lw     $t9, GOT_mathCosF($gp)
/* 2320 */ jalr   $t9
/* 2324 */ nop
/* 2328 */ lwc1   $f18, 0x7C($sp)
/* 232C */ lw     $gp, 0x30($sp)
/* 2330 */ mtc1   $zero, $f16
/* 2334 */ div.s  $f4, $f18, $f0
/* 2338 */ lui    $at, 0x4080
/* 233C */ mtc1   $at, $f6
/* 2340 */ lui    $at, 0x4120
/* 2344 */ trunc.w.s $f18, $f16
/* 2348 */ mtc1   $at, $f8
/* 234C */ addiu  $t0, $zero, 0xFF
/* 2350 */ addiu  $t1, $zero, 0x28
/* 2354 */ mfc1   $v0, $f18
/* 2358 */ sb     $t1, 0xF($s1)
/* 235C */ sb     $t0, 0xC($s1)
/* 2360 */ sh     $v0, 0x0($s1)
/* 2364 */ sb     $zero, 0xE($s1)
/* 2368 */ sb     $zero, 0xD($s1)
/* 236C */ sb     $t1, 0x1F($s1)
/* 2370 */ sb     $t0, 0x1C($s1)
/* 2374 */ sb     $zero, 0x1E($s1)
/* 2378 */ sb     $zero, 0x1D($s1)
/* 237C */ sb     $t1, 0x2F($s1)
/* 2380 */ sb     $t0, 0x2C($s1)
/* 2384 */ sb     $zero, 0x2E($s1)
/* 2388 */ sb     $zero, 0x2D($s1)
/* 238C */ sb     $t1, 0x3F($s1)
/* 2390 */ add.s  $f10, $f4, $f6
/* 2394 */ sb     $t0, 0x3C($s1)
/* 2398 */ sb     $zero, 0x3E($s1)
/* 239C */ trunc.w.s $f4, $f16
/* 23A0 */ mul.s  $f12, $f10, $f8
/* 23A4 */ sb     $zero, 0x3D($s1)
/* 23A8 */ addiu  $t8, $zero, 0x4000
/* 23AC */ mfc1   $v0, $f4
/* 23B0 */ addiu  $s1, $s1, 0x40
/* 23B4 */ addiu  $a2, $sp, 0x84
/* 23B8 */ trunc.w.s $f6, $f16
/* 23BC */ addiu  $v1, $v0, 0x7
/* 23C0 */ sh     $v1, -0x3E($s1)
/* 23C4 */ trunc.w.s $f10, $f16
/* 23C8 */ mfc1   $v0, $f6
/* 23CC */ sh     $v1, -0x1E($s1)
/* 23D0 */ trunc.w.s $f8, $f12
/* 23D4 */ sh     $v0, -0x3C($s1)
/* 23D8 */ sh     $v0, -0x30($s1)
/* 23DC */ trunc.w.s $f18, $f12
/* 23E0 */ addiu  $a0, $v0, -0x7
/* 23E4 */ sh     $v0, -0x2C($s1)
/* 23E8 */ mfc1   $v0, $f10
/* 23EC */ mfc1   $t7, $f8
/* 23F0 */ mfc1   $t2, $f18
/* 23F4 */ sh     $a0, -0x2E($s1)
/* 23F8 */ sh     $a0, -0xE($s1)
/* 23FC */ sh     $v0, -0x20($s1)
/* 2400 */ sh     $v0, -0x10($s1)
/* 2404 */ sh     $t7, -0x1C($s1)
/* 2408 */ sh     $t2, -0xC($s1)
/* 240C */ lw     $t9, GOT_camPushTransform($gp)
/* 2410 */ sh     $t8, 0x88($sp)
/* 2414 */ sw     $zero, 0x14($sp)
/* 2418 */ lw     $a1, 0xB4($sp)
/* 241C */ or     $a0, $s2, $zero
/* 2420 */ lui    $a3, 0x3F80
/* 2424 */ jalr   $t9
/* 2428 */ swc1   $f16, 0x10($sp)
/* 242C */ lw     $gp, 0x30($sp)
/* 2430 */ lw     $v1, 0x0($s2)
/* 2434 */ lui    $t5, 0x100
/* 2438 */ ori    $t5, $t5, 0x4008
/* 243C */ addiu  $t3, $v1, 0x8
/* 2440 */ sw     $t3, 0x0($s2)
/* 2444 */ sw     $t5, 0x0($v1)
/* 2448 */ lw     $t6, 0xB8($sp)
/* 244C */ lui    $at, 0x8000
/* 2450 */ lw     $t4, 0x0($t6)
/* 2454 */ addu   $t7, $t4, $at
/* 2458 */ sw     $t7, 0x4($v1)
/* 245C */ lw     $t9, 0xBC($sp)
/* 2460 */ lw     $a1, 0x0($t9)
/* 2464 */ lw     $t9, GOT_dlTriangles($gp)
/* 2468 */ or     $a0, $s2, $zero
/* 246C */ addiu  $a2, $zero, 0x2
/* 2470 */ jalr   $t9
/* 2474 */ nop
/* 2478 */ lw     $t2, 0xB8($sp)
/* 247C */ lw     $gp, 0x30($sp)
/* 2480 */ sw     $s1, 0x0($t2)
/* 2484 */ lw     $t8, 0xBC($sp)
/* 2488 */ lw     $t3, 0x0($t8)
/* 248C */ addiu  $t5, $t3, 0x20
/* 2490 */ sw     $t5, 0x0($t8)
/* 2494 */ lbu    $t6, 0xA8($s0)
/* 2498 */ beql   $t6, $zero, .L24D0
/* 249C */ sb     $zero, 0xA8($s0)
/* 24A0 */ lbu    $t4, 0xA9($s0)
/* 24A4 */ beql   $t4, $zero, .L24D0
/* 24A8 */ sb     $zero, 0xA8($s0)
/* 24AC */ lw     $t9, GOT_text($gp)
/* 24B0 */ lw     $a0, 0xA8($sp)
/* 24B4 */ or     $a1, $s0, $zero
/* 24B8 */ addiu  $t9, $t9, %lo(RobotAnimPatrol_shoot)
/* 24BC */ jalr   $t9
/* 24C0 */ nop
/* 24C4 */ lw     $gp, 0x30($sp)
/* 24C8 */ sb     $zero, 0xA9($s0)
/* 24CC */ sb     $zero, 0xA8($s0)
.L24D0:
/* 24D0 */ lw     $ra, 0x34($sp)
.L24D4:
/* 24D4 */ lw     $s0, 0x24($sp)
/* 24D8 */ lw     $s1, 0x28($sp)
/* 24DC */ lw     $s2, 0x2C($sp)
/* 24E0 */ jr     $ra
/* 24E4 */ addiu  $sp, $sp, 0xA8

# end of the beam at the target, a wall or its full length
glabel RobotAnimPatrol_traceBeam
/* 24E8 */ lui    $gp, 0x0
/* 24EC */ ori    $gp, $gp, 0x0
/* 24F0 */ nop
/* 24F4 */ addiu  $sp, $sp, -0x98
/* 24F8 */ sw     $s1, 0x24($sp)
/* 24FC */ sw     $s0, 0x20($sp)
/* 2500 */ or     $s0, $a1, $zero
/* 2504 */ or     $s1, $a2, $zero
/* 2508 */ sw     $ra, 0x2C($sp)
/* 250C */ sw     $gp, 0x28($sp)
/* 2510 */ sw     $a3, 0xA4($sp)
/* 2514 */ lwc1   $f4, 0x0($s0)
/* 2518 */ lwc1   $f6, 0x0($a0)
/* 251C */ lw     $t9, GOT_sqrtf($gp)
/* 2520 */ sub.s  $f8, $f4, $f6
/* 2524 */ swc1   $f8, 0x44($sp)
/* 2528 */ lwc1   $f4, 0x4($a0)
/* 252C */ lwc1   $f10, 0x4($s0)
/* 2530 */ sub.s  $f6, $f10, $f4
/* 2534 */ swc1   $f6, 0x48($sp)
/* 2538 */ lwc1   $f10, 0x8($a0)
/* 253C */ lwc1   $f8, 0x8($s0)
/* 2540 */ lwc1   $f6, 0x44($sp)
/* 2544 */ sw     $a0, 0x98($sp)
/* 2548 */ sub.s  $f4, $f8, $f10
/* 254C */ mul.s  $f8, $f6, $f6
/* 2550 */ lwc1   $f10, 0x48($sp)
/* 2554 */ swc1   $f4, 0x4C($sp)
/* 2558 */ mul.s  $f4, $f10, $f10
/* 255C */ lwc1   $f10, 0x4C($sp)
/* 2560 */ add.s  $f6, $f8, $f4
/* 2564 */ mul.s  $f8, $f10, $f10
/* 2568 */ jalr   $t9
/* 256C */ add.s  $f12, $f8, $f6
/* 2570 */ mtc1   $zero, $f4
/* 2574 */ lw     $gp, 0x28($sp)
/* 2578 */ mov.s  $f2, $f0
/* 257C */ c.eq.s $f0, $f4
/* 2580 */ lwc1   $f12, 0x44($sp)
/* 2584 */ lwc1   $f14, 0x48($sp)
/* 2588 */ lui    $at, 0x3F80
/* 258C */ bc1t   .L25A0
/* 2590 */ nop
/* 2594 */ mtc1   $at, $f10
/* 2598 */ nop
/* 259C */ div.s  $f2, $f10, $f0
.L25A0:
/* 25A0 */ mul.s  $f12, $f12, $f2
/* 25A4 */ lwc1   $f16, 0x4C($sp)
/* 25A8 */ lw     $t9, GOT_voxWorldToCell($gp)
/* 25AC */ mul.s  $f14, $f14, $f2
/* 25B0 */ lw     $a0, 0x98($sp)
/* 25B4 */ addiu  $a1, $sp, 0x90
/* 25B8 */ mul.s  $f16, $f16, $f2
/* 25BC */ swc1   $f12, 0x44($sp)
/* 25C0 */ swc1   $f14, 0x48($sp)
/* 25C4 */ jalr   $t9
/* 25C8 */ swc1   $f16, 0x4C($sp)
/* 25CC */ lw     $gp, 0x28($sp)
/* 25D0 */ or     $a0, $s0, $zero
/* 25D4 */ addiu  $a1, $sp, 0x88
/* 25D8 */ lw     $t9, GOT_voxWorldToCell($gp)
/* 25DC */ jalr   $t9
/* 25E0 */ nop
/* 25E4 */ lwc1   $f8, 0x0($s0)
/* 25E8 */ lw     $a0, 0xA4($sp)
/* 25EC */ lui    $at, 0x3F80
/* 25F0 */ swc1   $f8, 0x5C($sp)
/* 25F4 */ lwc1   $f6, 0x4($s0)
/* 25F8 */ mtc1   $at, $f10
/* 25FC */ lw     $gp, 0x28($sp)
/* 2600 */ swc1   $f6, 0x60($sp)
/* 2604 */ lwc1   $f4, 0x8($s0)
/* 2608 */ swc1   $f10, 0x38($sp)
/* 260C */ beqz   $a0, .L2644
/* 2610 */ swc1   $f4, 0x64($sp)
/* 2614 */ lw     $t9, GOT_hitCheckLine($gp)
/* 2618 */ addiu  $t6, $sp, 0x38
/* 261C */ sw     $t6, 0x10($sp)
/* 2620 */ lw     $a1, 0x98($sp)
/* 2624 */ or     $a2, $s0, $zero
/* 2628 */ jalr   $t9
/* 262C */ addiu  $a3, $sp, 0x5C
/* 2630 */ sll    $v1, $v0, 24
/* 2634 */ sra    $t7, $v1, 24
/* 2638 */ or     $v1, $t7, $zero
/* 263C */ b      .L2648
/* 2640 */ lw     $gp, 0x28($sp)
.L2644:
/* 2644 */ or     $v1, $zero, $zero
.L2648:
/* 2648 */ lw     $t9, GOT_voxLineOfSight($gp)
/* 264C */ addiu  $a0, $sp, 0x90
/* 2650 */ addiu  $a1, $sp, 0x88
/* 2654 */ addiu  $a2, $sp, 0x80
/* 2658 */ or     $a3, $zero, $zero
/* 265C */ sw     $zero, 0x10($sp)
/* 2660 */ jalr   $t9
/* 2664 */ sb     $v1, 0x42($sp)
/* 2668 */ lw     $gp, 0x28($sp)
/* 266C */ bnez   $v0, .L26F8
/* 2670 */ lb     $v1, 0x42($sp)
/* 2674 */ lw     $t9, GOT_voxCellToWorld($gp)
/* 2678 */ addiu  $a0, $sp, 0x68
/* 267C */ addiu  $a1, $sp, 0x80
/* 2680 */ jalr   $t9
/* 2684 */ sb     $v1, 0x42($sp)
/* 2688 */ lui    $at, 0x41A0
/* 268C */ mtc1   $at, $f0
/* 2690 */ lwc1   $f12, 0x44($sp)
/* 2694 */ lwc1   $f14, 0x48($sp)
/* 2698 */ lwc1   $f16, 0x4C($sp)
/* 269C */ mul.s  $f12, $f12, $f0
/* 26A0 */ lwc1   $f2, 0x68($sp)
/* 26A4 */ lwc1   $f18, 0x6C($sp)
/* 26A8 */ mul.s  $f14, $f14, $f0
/* 26AC */ lwc1   $f4, 0x70($sp)
/* 26B0 */ lw     $gp, 0x28($sp)
/* 26B4 */ mul.s  $f16, $f16, $f0
/* 26B8 */ lb     $v1, 0x42($sp)
/* 26BC */ sub.s  $f8, $f2, $f12
/* 26C0 */ swc1   $f12, 0x44($sp)
/* 26C4 */ swc1   $f14, 0x48($sp)
/* 26C8 */ sub.s  $f6, $f18, $f14
/* 26CC */ swc1   $f8, 0x74($sp)
/* 26D0 */ swc1   $f16, 0x4C($sp)
/* 26D4 */ add.s  $f2, $f12, $f2
/* 26D8 */ swc1   $f6, 0x78($sp)
/* 26DC */ add.s  $f18, $f14, $f18
/* 26E0 */ swc1   $f2, 0x68($sp)
/* 26E4 */ sub.s  $f10, $f4, $f16
/* 26E8 */ swc1   $f18, 0x6C($sp)
/* 26EC */ add.s  $f8, $f16, $f4
/* 26F0 */ swc1   $f10, 0x7C($sp)
/* 26F4 */ swc1   $f8, 0x70($sp)
.L26F8:
/* 26F8 */ beqz   $v1, .L2754
/* 26FC */ lwc1   $f6, 0x38($sp)
/* 2700 */ lui    $at, 0x3F80
/* 2704 */ mtc1   $at, $f10
/* 2708 */ lwc1   $f4, 0x5C($sp)
/* 270C */ c.lt.s $f6, $f10
/* 2710 */ lwc1   $f10, 0x50($sp)
/* 2714 */ bc1fl  .L273C
/* 2718 */ swc1   $f10, 0x0($s1)
/* 271C */ swc1   $f4, 0x0($s1)
/* 2720 */ lwc1   $f8, 0x60($sp)
/* 2724 */ addiu  $v0, $zero, 0x1
/* 2728 */ swc1   $f8, 0x4($s1)
/* 272C */ lwc1   $f6, 0x64($sp)
/* 2730 */ b      .L2770
/* 2734 */ swc1   $f6, 0x8($s1)
/* 2738 */ swc1   $f10, 0x0($s1)
.L273C:
/* 273C */ lwc1   $f4, 0x54($sp)
/* 2740 */ addiu  $v0, $zero, 0x2
/* 2744 */ swc1   $f4, 0x4($s1)
/* 2748 */ lwc1   $f8, 0x58($sp)
/* 274C */ b      .L2770
/* 2750 */ swc1   $f8, 0x8($s1)
.L2754:
/* 2754 */ lwc1   $f6, 0x0($s0)
/* 2758 */ or     $v0, $zero, $zero
/* 275C */ swc1   $f6, 0x0($s1)
/* 2760 */ lwc1   $f10, 0x4($s0)
/* 2764 */ swc1   $f10, 0x4($s1)
/* 2768 */ lwc1   $f4, 0x8($s0)
/* 276C */ swc1   $f4, 0x8($s1)
.L2770:
/* 2770 */ lw     $ra, 0x2C($sp)
/* 2774 */ lw     $s0, 0x20($sp)
/* 2778 */ lw     $s1, 0x24($sp)
/* 277C */ jr     $ra
/* 2780 */ addiu  $sp, $sp, 0x98

# 0xF: caught by a wind lift, 0x10: thrown out, falls
glabel RobotAnimPatrol_handleMessages
/* 2784 */ lui    $gp, 0x0
/* 2788 */ ori    $gp, $gp, 0x0
/* 278C */ nop
/* 2790 */ addiu  $sp, $sp, -0x50
/* 2794 */ sw     $fp, 0x38($sp)
/* 2798 */ sw     $s7, 0x30($sp)
/* 279C */ sw     $s1, 0x18($sp)
/* 27A0 */ or     $s1, $a1, $zero
/* 27A4 */ or     $s7, $a0, $zero
/* 27A8 */ addiu  $fp, $sp, 0x4C
/* 27AC */ sw     $ra, 0x3C($sp)
/* 27B0 */ sw     $gp, 0x34($sp)
/* 27B4 */ sw     $s6, 0x2C($sp)
/* 27B8 */ sw     $s5, 0x28($sp)
/* 27BC */ sw     $s4, 0x24($sp)
/* 27C0 */ sw     $s3, 0x20($sp)
/* 27C4 */ sw     $s2, 0x1C($sp)
/* 27C8 */ sw     $s0, 0x14($sp)
/* 27CC */ lw     $t9, GOT_objPopMessage($gp)
/* 27D0 */ sw     $zero, 0x4C($sp)
/* 27D4 */ sw     $zero, 0x48($sp)
/* 27D8 */ lw     $s0, 0xB8($s7)
/* 27DC */ or     $a0, $s7, $zero
/* 27E0 */ or     $a1, $fp, $zero
/* 27E4 */ or     $a2, $zero, $zero
/* 27E8 */ jalr   $t9
/* 27EC */ addiu  $a3, $sp, 0x48
/* 27F0 */ beqz   $v0, .L2860
/* 27F4 */ lw     $gp, 0x34($sp)
/* 27F8 */ addiu  $s6, $zero, -0x2
/* 27FC */ addiu  $s5, $zero, 0x2
/* 2800 */ addiu  $s4, $zero, 0x1
/* 2804 */ addiu  $s3, $zero, 0x10
/* 2808 */ addiu  $s2, $zero, 0xF
.L280C:
/* 280C */ lw     $v0, 0x4C($sp)
/* 2810 */ or     $a0, $s7, $zero
/* 2814 */ beql   $v0, $s2, .L2830
/* 2818 */ sb     $s5, 0xAA($s0)
/* 281C */ beql   $v0, $s3, .L2844
/* 2820 */ sb     $s4, 0xAB($s0)
/* 2824 */ b      .L2844
/* 2828 */ nop
/* 282C */ sb     $s5, 0xAA($s0)
.L2830:
/* 2830 */ lh     $t6, 0x7A($s1)
/* 2834 */ and    $t7, $t6, $s6
/* 2838 */ b      .L2844
/* 283C */ sh     $t7, 0x7A($s1)
/* 2840 */ sb     $s4, 0xAB($s0)
.L2844:
/* 2844 */ lw     $t9, GOT_objPopMessage($gp)
/* 2848 */ or     $a1, $fp, $zero
/* 284C */ or     $a2, $zero, $zero
/* 2850 */ jalr   $t9
/* 2854 */ addiu  $a3, $sp, 0x48
/* 2858 */ bnez   $v0, .L280C
/* 285C */ lw     $gp, 0x34($sp)
.L2860:
/* 2860 */ lw     $ra, 0x3C($sp)
/* 2864 */ lw     $s0, 0x14($sp)
/* 2868 */ lw     $s1, 0x18($sp)
/* 286C */ lw     $s2, 0x1C($sp)
/* 2870 */ lw     $s3, 0x20($sp)
/* 2874 */ lw     $s4, 0x24($sp)
/* 2878 */ lw     $s5, 0x28($sp)
/* 287C */ lw     $s6, 0x2C($sp)
/* 2880 */ lw     $s7, 0x30($sp)
/* 2884 */ lw     $fp, 0x38($sp)
/* 2888 */ jr     $ra
/* 288C */ addiu  $sp, $sp, 0x50

# tumbles down for about 180 ticks with smoke and bumps, explodes and sets its bit
glabel RobotAnimPatrol_crash
/* 2890 */ lui    $gp, 0x0
/* 2894 */ ori    $gp, $gp, 0x0
/* 2898 */ nop
/* 289C */ addiu  $sp, $sp, -0x48
/* 28A0 */ sw     $s1, 0x2C($sp)
/* 28A4 */ sw     $s0, 0x28($sp)
/* 28A8 */ or     $s0, $a1, $zero
/* 28AC */ or     $s1, $a0, $zero
/* 28B0 */ sw     $ra, 0x34($sp)
/* 28B4 */ sw     $gp, 0x30($sp)
/* 28B8 */ addiu  $at, $zero, 0x1
/* 28BC */ bne    $a2, $at, .L29C4
/* 28C0 */ addiu  $t6, $zero, 0x2
/* 28C4 */ lw     $t8, GOT_gDLL_partfx($gp)
/* 28C8 */ sb     $t6, 0xAB($s0)
/* 28CC */ addiu  $t7, $zero, -0x1
/* 28D0 */ lw     $t8, 0x0($t8)
/* 28D4 */ sw     $t7, 0x10($sp)
/* 28D8 */ sw     $zero, 0x14($sp)
/* 28DC */ lw     $t9, 0x0($t8)
/* 28E0 */ or     $a0, $s1, $zero
/* 28E4 */ addiu  $a1, $zero, 0x355
/* 28E8 */ lw     $t9, 0x8($t9)  # gDLL_partfx[1]
/* 28EC */ or     $a2, $zero, $zero
/* 28F0 */ or     $a3, $zero, $zero
/* 28F4 */ jalr   $t9
/* 28F8 */ nop
/* 28FC */ lui    $at, 0xBF80
/* 2900 */ mtc1   $at, $f4
/* 2904 */ lw     $gp, 0x30($sp)
/* 2908 */ or     $a0, $zero, $zero
/* 290C */ swc1   $f4, 0x28($s1)
/* 2910 */ lw     $t9, GOT_mathRnd($gp)
/* 2914 */ addiu  $a1, $zero, 0x46
/* 2918 */ jalr   $t9
/* 291C */ nop
/* 2920 */ mtc1   $v0, $f6
/* 2924 */ lui    $at, 0x420C
/* 2928 */ mtc1   $at, $f10
/* 292C */ cvt.s.w $f8, $f6
/* 2930 */ lw     $gp, 0x30($sp)
/* 2934 */ or     $a0, $zero, $zero
/* 2938 */ addiu  $a1, $zero, 0x46
/* 293C */ sub.s  $f16, $f8, $f10
/* 2940 */ swc1   $f16, 0xAC($s0)
/* 2944 */ lw     $t9, GOT_mathRnd($gp)
/* 2948 */ jalr   $t9
/* 294C */ nop
/* 2950 */ lw     $gp, 0x30($sp)
/* 2954 */ mtc1   $v0, $f18
/* 2958 */ lwc1   $f2, 0xAC($s0)
/* 295C */ lw     $at, GOT_ro($gp)
/* 2960 */ cvt.s.w $f4, $f18
/* 2964 */ or     $a0, $s1, $zero
/* 2968 */ lwc1   $f12, %lo(ro_AC)($at)
/* 296C */ lui    $at, 0x420C
/* 2970 */ mtc1   $at, $f6
/* 2974 */ addiu  $a1, $zero, 0x18
/* 2978 */ sub.s  $f0, $f4, $f6
/* 297C */ neg.s  $f8, $f0
/* 2980 */ swc1   $f0, 0xB0($s0)
/* 2984 */ mul.s  $f10, $f8, $f12
/* 2988 */ nop
/* 298C */ mul.s  $f16, $f2, $f12
/* 2990 */ swc1   $f10, 0xB4($s0)
/* 2994 */ swc1   $f16, 0xB8($s0)
/* 2998 */ lwc1   $f18, 0xC($s1)
/* 299C */ add.s  $f4, $f2, $f18
/* 29A0 */ swc1   $f4, 0xAC($s0)
/* 29A4 */ lwc1   $f6, 0x14($s1)
/* 29A8 */ add.s  $f8, $f0, $f6
/* 29AC */ swc1   $f8, 0xB0($s0)
/* 29B0 */ lw     $t9, GOT_objFreeObjectType($gp)
/* 29B4 */ jalr   $t9
/* 29B8 */ nop
/* 29BC */ b      .L2E88
/* 29C0 */ lw     $gp, 0x30($sp)
.L29C4:
/* 29C4 */ lbu    $v0, 0xAB($s0)
/* 29C8 */ lui    $at, 0x4120
/* 29CC */ slti   $v1, $v0, 0xB5
/* 29D0 */ addiu  $t0, $v0, 0x1
/* 29D4 */ bnez   $v1, .L2AD0
/* 29D8 */ sb     $t0, 0xAB($s0)
/* 29DC */ lw     $t2, GOT_gDLL_partfx($gp)
/* 29E0 */ addiu  $t1, $zero, -0x1
/* 29E4 */ sw     $t1, 0x10($sp)
/* 29E8 */ lw     $t2, 0x0($t2)
/* 29EC */ sw     $zero, 0x14($sp)
/* 29F0 */ or     $a0, $s1, $zero
/* 29F4 */ lw     $t3, 0x0($t2)
/* 29F8 */ addiu  $a1, $zero, 0x355
/* 29FC */ or     $a2, $zero, $zero
/* 2A00 */ lw     $t9, 0x8($t3)  # gDLL_partfx[1]
/* 2A04 */ or     $a3, $zero, $zero
/* 2A08 */ jalr   $t9
/* 2A0C */ nop
/* 2A10 */ lw     $gp, 0x30($sp)
/* 2A14 */ addiu  $t4, $zero, -0x1
/* 2A18 */ sw     $t4, 0x10($sp)
/* 2A1C */ lw     $t5, GOT_gDLL_partfx($gp)
/* 2A20 */ sw     $zero, 0x14($sp)
/* 2A24 */ or     $a0, $s1, $zero
/* 2A28 */ lw     $t5, 0x0($t5)
/* 2A2C */ addiu  $a1, $zero, 0x352
/* 2A30 */ or     $a2, $zero, $zero
/* 2A34 */ lw     $t6, 0x0($t5)
/* 2A38 */ or     $a3, $zero, $zero
/* 2A3C */ lw     $t9, 0x8($t6)  # gDLL_partfx[1]
/* 2A40 */ jalr   $t9
/* 2A44 */ nop
/* 2A48 */ lw     $v1, 0x4C($s1)
/* 2A4C */ addiu  $at, $zero, -0x1
/* 2A50 */ lw     $gp, 0x30($sp)
/* 2A54 */ lh     $a0, 0x1E($v1)
/* 2A58 */ beq    $a0, $at, .L2A74
/* 2A5C */ nop
/* 2A60 */ lw     $t9, GOT_bitTableSet($gp)
/* 2A64 */ addiu  $a1, $zero, 0x1
/* 2A68 */ jalr   $t9
/* 2A6C */ nop
/* 2A70 */ lw     $gp, 0x30($sp)
.L2A74:
/* 2A74 */ lw     $t9, GOT_objListRemove($gp)
/* 2A78 */ or     $a0, $s1, $zero
/* 2A7C */ jalr   $t9
/* 2A80 */ nop
/* 2A84 */ lw     $gp, 0x30($sp)
/* 2A88 */ lbu    $t7, 0x358($s0)
/* 2A8C */ or     $a0, $s1, $zero
/* 2A90 */ lw     $t0, GOT_gDLL_amsfx($gp)
/* 2A94 */ ori    $t8, $t7, 0x1
/* 2A98 */ sb     $t8, 0x358($s0)
/* 2A9C */ lw     $t0, 0x0($t0)
/* 2AA0 */ sw     $zero, 0x18($sp)
/* 2AA4 */ sw     $zero, 0x14($sp)
/* 2AA8 */ sw     $zero, 0x10($sp)
/* 2AAC */ lw     $t1, 0x0($t0)
/* 2AB0 */ addiu  $a1, $zero, 0xB19
/* 2AB4 */ addiu  $a2, $zero, 0x7F
/* 2AB8 */ lw     $t9, 0xC($t1)  # gDLL_amsfx[2]
/* 2ABC */ or     $a3, $zero, $zero
/* 2AC0 */ jalr   $t9
/* 2AC4 */ nop
/* 2AC8 */ b      .L2E88
/* 2ACC */ lw     $gp, 0x30($sp)
.L2AD0:
/* 2AD0 */ lh     $t2, 0x2($s1)
/* 2AD4 */ lwc1   $f0, 0x28($s1)
/* 2AD8 */ mtc1   $at, $f18
/* 2ADC */ mtc1   $t2, $f10
/* 2AE0 */ lh     $t5, 0x0($s1)
/* 2AE4 */ mul.s  $f4, $f18, $f0
/* 2AE8 */ lui    $at, 0x41F0
/* 2AEC */ cvt.s.w $f16, $f10
/* 2AF0 */ mtc1   $t5, $f10
/* 2AF4 */ nop
/* 2AF8 */ cvt.s.w $f18, $f10
/* 2AFC */ add.s  $f6, $f16, $f4
/* 2B00 */ mtc1   $at, $f16
/* 2B04 */ lui    $at, 0x4220
/* 2B08 */ mtc1   $at, $f10
/* 2B0C */ mul.s  $f4, $f16, $f0
/* 2B10 */ trunc.w.s $f8, $f6
/* 2B14 */ mtc1   $zero, $f16
/* 2B18 */ mul.s  $f2, $f0, $f10
/* 2B1C */ mfc1   $t4, $f8
/* 2B20 */ sub.s  $f6, $f18, $f4
/* 2B24 */ sh     $t4, 0x2($s1)
/* 2B28 */ c.le.s $f16, $f2
/* 2B2C */ trunc.w.s $f8, $f6
/* 2B30 */ mfc1   $t7, $f8
/* 2B34 */ bc1f   .L2B44
/* 2B38 */ sh     $t7, 0x0($s1)
/* 2B3C */ b      .L2B48
/* 2B40 */ mov.s  $f12, $f2
.L2B44:
/* 2B44 */ neg.s  $f12, $f2
.L2B48:
/* 2B48 */ lh     $t8, 0x4($s1)
/* 2B4C */ lui    $at, 0x3D80
/* 2B50 */ mtc1   $at, $f2
/* 2B54 */ mtc1   $t8, $f18
/* 2B58 */ lw     $at, GOT_ro($gp)
/* 2B5C */ or     $a0, $zero, $zero
/* 2B60 */ cvt.s.w $f4, $f18
/* 2B64 */ addiu  $a1, $zero, 0x46
/* 2B68 */ add.s  $f6, $f4, $f12
/* 2B6C */ lwc1   $f4, 0xC($s1)
/* 2B70 */ trunc.w.s $f8, $f6
/* 2B74 */ mfc1   $t1, $f8
/* 2B78 */ nop
/* 2B7C */ sh     $t1, 0x4($s1)
/* 2B80 */ lwc1   $f10, %lo(ro_B0)($at)
/* 2B84 */ sub.s  $f16, $f0, $f10
/* 2B88 */ swc1   $f16, 0x28($s1)
/* 2B8C */ lwc1   $f18, 0xAC($s0)
/* 2B90 */ lwc1   $f10, 0xB4($s0)
/* 2B94 */ sub.s  $f6, $f18, $f4
/* 2B98 */ lwc1   $f18, 0xB0($s0)
/* 2B9C */ mul.s  $f8, $f6, $f2
/* 2BA0 */ add.s  $f16, $f10, $f8
/* 2BA4 */ lwc1   $f8, 0xB8($s0)
/* 2BA8 */ swc1   $f16, 0xB4($s0)
/* 2BAC */ lwc1   $f4, 0x14($s1)
/* 2BB0 */ sub.s  $f6, $f18, $f4
/* 2BB4 */ mul.s  $f10, $f6, $f2
/* 2BB8 */ add.s  $f16, $f8, $f10
/* 2BBC */ swc1   $f16, 0xB8($s0)
/* 2BC0 */ lwc1   $f18, 0x10($s1)
/* 2BC4 */ lwc1   $f4, 0x28($s1)
/* 2BC8 */ lwc1   $f8, 0xC($s1)
/* 2BCC */ add.s  $f6, $f18, $f4
/* 2BD0 */ lwc1   $f18, 0x14($s1)
/* 2BD4 */ swc1   $f6, 0x10($s1)
/* 2BD8 */ lwc1   $f10, 0xB4($s0)
/* 2BDC */ add.s  $f16, $f8, $f10
/* 2BE0 */ swc1   $f16, 0xC($s1)
/* 2BE4 */ lwc1   $f4, 0xB8($s0)
/* 2BE8 */ add.s  $f6, $f18, $f4
/* 2BEC */ swc1   $f6, 0x14($s1)
/* 2BF0 */ lw     $t9, GOT_mathRnd($gp)
/* 2BF4 */ jalr   $t9
/* 2BF8 */ nop
/* 2BFC */ mtc1   $v0, $f8
/* 2C00 */ lw     $gp, 0x30($sp)
/* 2C04 */ lui    $at, 0x420C
/* 2C08 */ cvt.s.w $f10, $f8
/* 2C0C */ mtc1   $at, $f16
/* 2C10 */ lw     $at, GOT_ro($gp)
/* 2C14 */ lwc1   $f8, 0xAC($s0)
/* 2C18 */ or     $a0, $zero, $zero
/* 2C1C */ lwc1   $f4, %lo(ro_B4)($at)
/* 2C20 */ sub.s  $f18, $f10, $f16
/* 2C24 */ addiu  $a1, $zero, 0x46
/* 2C28 */ mul.s  $f6, $f18, $f4
/* 2C2C */ add.s  $f10, $f8, $f6
/* 2C30 */ swc1   $f10, 0xAC($s0)
/* 2C34 */ lw     $t9, GOT_mathRnd($gp)
/* 2C38 */ jalr   $t9
/* 2C3C */ nop
/* 2C40 */ mtc1   $v0, $f16
/* 2C44 */ lw     $gp, 0x30($sp)
/* 2C48 */ lui    $at, 0x420C
/* 2C4C */ cvt.s.w $f18, $f16
/* 2C50 */ mtc1   $at, $f4
/* 2C54 */ lw     $at, GOT_ro($gp)
/* 2C58 */ lwc1   $f16, 0xB0($s0)
/* 2C5C */ lw     $t9, GOT_gDLL_objcollide($gp)
/* 2C60 */ lwc1   $f6, %lo(ro_B8)($at)
/* 2C64 */ sub.s  $f8, $f18, $f4
/* 2C68 */ addiu  $a1, $s0, 0xBC
/* 2C6C */ lw     $a2, GOT_D_8008C958($gp)
/* 2C70 */ or     $a0, $s1, $zero
/* 2C74 */ mul.s  $f10, $f8, $f6
/* 2C78 */ add.s  $f18, $f16, $f10
/* 2C7C */ swc1   $f18, 0xB0($s0)
/* 2C80 */ lw     $t9, 0x0($t9)
/* 2C84 */ sw     $a1, 0x38($sp)
/* 2C88 */ lw     $a2, 0x0($a2)
/* 2C8C */ lw     $t2, 0x0($t9)
/* 2C90 */ lw     $t9, 0x10($t2)  # gDLL_objcollide[3]
/* 2C94 */ jalr   $t9
/* 2C98 */ nop
/* 2C9C */ lw     $gp, 0x30($sp)
/* 2CA0 */ or     $a0, $s1, $zero
/* 2CA4 */ lw     $a1, 0x38($sp)
/* 2CA8 */ lw     $t3, GOT_gDLL_objcollide($gp)
/* 2CAC */ lw     $t3, 0x0($t3)
/* 2CB0 */ lw     $t4, 0x0($t3)
/* 2CB4 */ lw     $t9, 0x14($t4)  # gDLL_objcollide[4]
/* 2CB8 */ jalr   $t9
/* 2CBC */ nop
/* 2CC0 */ lw     $gp, 0x30($sp)
/* 2CC4 */ or     $a0, $s1, $zero
/* 2CC8 */ lw     $a1, 0x38($sp)
/* 2CCC */ lw     $t5, GOT_gDLL_objcollide($gp)
/* 2CD0 */ lw     $a2, GOT_D_8008C958($gp)
/* 2CD4 */ lw     $t5, 0x0($t5)
/* 2CD8 */ lw     $a2, 0x0($a2)
/* 2CDC */ lw     $t6, 0x0($t5)
/* 2CE0 */ lw     $t9, 0x18($t6)  # gDLL_objcollide[5]
/* 2CE4 */ jalr   $t9
/* 2CE8 */ nop
/* 2CEC */ lb     $t7, 0x318($s0)
/* 2CF0 */ lw     $gp, 0x30($sp)
/* 2CF4 */ beqz   $t7, .L2DC4
/* 2CF8 */ nop
/* 2CFC */ lw     $t8, GOT_gDLL_amsfx($gp)
/* 2D00 */ lw     $a0, 0x48($s0)
/* 2D04 */ lw     $t8, 0x0($t8)
/* 2D08 */ lw     $t0, 0x0($t8)
/* 2D0C */ lw     $t9, 0x24($t0)  # gDLL_amsfx[8]
/* 2D10 */ jalr   $t9
/* 2D14 */ nop
/* 2D18 */ bnez   $v0, .L2D80
/* 2D1C */ lw     $gp, 0x30($sp)
/* 2D20 */ lw     $t9, GOT_mathRnd($gp)
/* 2D24 */ or     $a0, $zero, $zero
/* 2D28 */ addiu  $a1, $zero, 0x1
/* 2D2C */ jalr   $t9
/* 2D30 */ nop
/* 2D34 */ beqz   $v0, .L2D44
/* 2D38 */ lw     $gp, 0x30($sp)
/* 2D3C */ b      .L2D48
/* 2D40 */ addiu  $v1, $zero, 0xB17
.L2D44:
/* 2D44 */ addiu  $v1, $zero, 0xB18
.L2D48:
/* 2D48 */ lw     $t1, GOT_gDLL_amsfx($gp)
/* 2D4C */ sw     $zero, 0x10($sp)
/* 2D50 */ sw     $zero, 0x14($sp)
/* 2D54 */ lw     $t1, 0x0($t1)
/* 2D58 */ sw     $zero, 0x18($sp)
/* 2D5C */ or     $a0, $s1, $zero
/* 2D60 */ lw     $t2, 0x0($t1)
/* 2D64 */ andi   $a1, $v1, 0xFFFF
/* 2D68 */ addiu  $a2, $zero, 0x7F
/* 2D6C */ lw     $t9, 0xC($t2)  # gDLL_amsfx[2]
/* 2D70 */ addiu  $a3, $s0, 0x48
/* 2D74 */ jalr   $t9
/* 2D78 */ nop
/* 2D7C */ lw     $gp, 0x30($sp)
.L2D80:
/* 2D80 */ lw     $t4, GOT_gDLL_partfx($gp)
/* 2D84 */ addiu  $t3, $zero, -0x1
/* 2D88 */ sw     $t3, 0x10($sp)
/* 2D8C */ lw     $t4, 0x0($t4)
/* 2D90 */ sw     $zero, 0x14($sp)
/* 2D94 */ or     $a0, $s1, $zero
/* 2D98 */ lw     $t5, 0x0($t4)
/* 2D9C */ addiu  $a1, $zero, 0x355
/* 2DA0 */ or     $a2, $zero, $zero
/* 2DA4 */ lw     $t9, 0x8($t5)  # gDLL_partfx[1]
/* 2DA8 */ or     $a3, $zero, $zero
/* 2DAC */ jalr   $t9
/* 2DB0 */ nop
/* 2DB4 */ lbu    $t6, 0xAB($s0)
/* 2DB8 */ lw     $gp, 0x30($sp)
/* 2DBC */ addiu  $t7, $t6, 0x4
/* 2DC0 */ sb     $t7, 0xAB($s0)
.L2DC4:
/* 2DC4 */ lw     $t9, GOT_mathRnd($gp)
/* 2DC8 */ or     $a0, $zero, $zero
/* 2DCC */ addiu  $a1, $zero, 0x4
/* 2DD0 */ jalr   $t9
/* 2DD4 */ nop
/* 2DD8 */ bnez   $v0, .L2E18
/* 2DDC */ lw     $gp, 0x30($sp)
/* 2DE0 */ lw     $t0, GOT_gDLL_partfx($gp)
/* 2DE4 */ addiu  $t8, $zero, -0x1
/* 2DE8 */ sw     $t8, 0x10($sp)
/* 2DEC */ lw     $t0, 0x0($t0)
/* 2DF0 */ sw     $zero, 0x14($sp)
/* 2DF4 */ or     $a0, $s1, $zero
/* 2DF8 */ lw     $t1, 0x0($t0)
/* 2DFC */ addiu  $a1, $zero, 0x354
/* 2E00 */ or     $a2, $zero, $zero
/* 2E04 */ lw     $t9, 0x8($t1)  # gDLL_partfx[1]
/* 2E08 */ or     $a3, $zero, $zero
/* 2E0C */ jalr   $t9
/* 2E10 */ nop
/* 2E14 */ lw     $gp, 0x30($sp)
.L2E18:
/* 2E18 */ lw     $t3, GOT_gDLL_partfx($gp)
/* 2E1C */ addiu  $t2, $zero, -0x1
/* 2E20 */ sw     $t2, 0x10($sp)
/* 2E24 */ lw     $t3, 0x0($t3)
/* 2E28 */ sw     $zero, 0x14($sp)
/* 2E2C */ or     $a0, $s1, $zero
/* 2E30 */ lw     $t4, 0x0($t3)
/* 2E34 */ addiu  $a1, $zero, 0x356
/* 2E38 */ or     $a2, $zero, $zero
/* 2E3C */ lw     $t9, 0x8($t4)  # gDLL_partfx[1]
/* 2E40 */ or     $a3, $zero, $zero
/* 2E44 */ jalr   $t9
/* 2E48 */ nop
/* 2E4C */ lw     $gp, 0x30($sp)
/* 2E50 */ addiu  $t5, $zero, -0x1
/* 2E54 */ sw     $t5, 0x10($sp)
/* 2E58 */ lw     $t6, GOT_gDLL_partfx($gp)
/* 2E5C */ sw     $zero, 0x14($sp)
/* 2E60 */ or     $a0, $s1, $zero
/* 2E64 */ lw     $t6, 0x0($t6)
/* 2E68 */ addiu  $a1, $zero, 0x353
/* 2E6C */ or     $a2, $zero, $zero
/* 2E70 */ lw     $t7, 0x0($t6)
/* 2E74 */ or     $a3, $zero, $zero
/* 2E78 */ lw     $t9, 0x8($t7)  # gDLL_partfx[1]
/* 2E7C */ jalr   $t9
/* 2E80 */ nop
/* 2E84 */ lw     $gp, 0x30($sp)
.L2E88:
/* 2E88 */ lw     $ra, 0x34($sp)
/* 2E8C */ lw     $s0, 0x28($sp)
/* 2E90 */ lw     $s1, 0x2C($sp)
/* 2E94 */ jr     $ra
/* 2E98 */ addiu  $sp, $sp, 0x48

# no sparks
glabel RobotAnimPatrol_clearSparks
/* 2E9C */ sh     $zero, 0x4($a0)
/* 2EA0 */ sh     $zero, 0x38($a0)
/* 2EA4 */ jr     $ra
/* 2EA8 */ nop

# hit: 8 to 12 trails of sparks from the point of the hit for 400 ticks
glabel RobotAnimPatrol_startSparks
/* 2EAC */ lui    $gp, 0x0
/* 2EB0 */ ori    $gp, $gp, 0x0
/* 2EB4 */ nop
/* 2EB8 */ addiu  $sp, $sp, -0x48
/* 2EBC */ sw     $s0, 0x1C($sp)
/* 2EC0 */ mtc1   $zero, $f0
/* 2EC4 */ or     $s0, $a1, $zero
/* 2EC8 */ sw     $ra, 0x24($sp)
/* 2ECC */ sw     $gp, 0x20($sp)
/* 2ED0 */ sw     $a0, 0x48($sp)
/* 2ED4 */ sw     $a2, 0x50($sp)
/* 2ED8 */ sw     $a3, 0x54($sp)
/* 2EDC */ lwc1   $f4, 0x50($sp)
/* 2EE0 */ lwc1   $f6, 0x54($sp)
/* 2EE4 */ c.eq.s $f4, $f0
/* 2EE8 */ nop
/* 2EEC */ bc1f   .L2F14
/* 2EF0 */ nop
/* 2EF4 */ c.eq.s $f6, $f0
/* 2EF8 */ lwc1   $f8, 0x58($sp)
/* 2EFC */ bc1f   .L2F14
/* 2F00 */ nop
/* 2F04 */ c.eq.s $f8, $f0
/* 2F08 */ nop
/* 2F0C */ bc1t   .L2F2C
/* 2F10 */ nop
.L2F14:
/* 2F14 */ lw     $t9, GOT_guNormalize($gp)
/* 2F18 */ addiu  $a0, $sp, 0x50
/* 2F1C */ addiu  $a1, $sp, 0x54
/* 2F20 */ jalr   $t9
/* 2F24 */ addiu  $a2, $sp, 0x58
/* 2F28 */ lw     $gp, 0x20($sp)
.L2F2C:
/* 2F2C */ lw     $t9, GOT_mathRnd($gp)
/* 2F30 */ addiu  $a0, $zero, 0x8
/* 2F34 */ addiu  $a1, $zero, 0xC
/* 2F38 */ jalr   $t9
/* 2F3C */ nop
/* 2F40 */ lw     $gp, 0x20($sp)
/* 2F44 */ sh     $v0, 0x36($s0)
/* 2F48 */ addiu  $t6, $s0, 0x1E
/* 2F4C */ lw     $t9, GOT_text($gp)
/* 2F50 */ sw     $t6, 0x10($sp)
/* 2F54 */ lw     $a2, 0x58($sp)
/* 2F58 */ addiu  $t9, $t9, %lo(RobotAnimPatrol_anglesFromVector)
/* 2F5C */ lwc1   $f14, 0x54($sp)
/* 2F60 */ lwc1   $f12, 0x50($sp)
/* 2F64 */ jalr   $t9
/* 2F68 */ addiu  $a3, $s0, 0x6
/* 2F6C */ lh     $t7, 0x36($s0)
/* 2F70 */ lw     $gp, 0x20($sp)
/* 2F74 */ addiu  $v1, $zero, 0x1
/* 2F78 */ slti   $at, $t7, 0x2
/* 2F7C */ bnez   $at, .L2FB0
/* 2F80 */ addiu  $t1, $zero, 0x190
/* 2F84 */ addiu  $v0, $s0, 0x2
/* 2F88 */ lh     $t8, 0x6($s0)
.L2F8C:
/* 2F8C */ addiu  $v1, $v1, 0x1
/* 2F90 */ addiu  $v0, $v0, 0x2
/* 2F94 */ sh     $t8, 0x4($v0)
/* 2F98 */ lh     $t9, 0x1E($s0)
/* 2F9C */ sh     $t9, 0x1C($v0)
/* 2FA0 */ lh     $t0, 0x36($s0)
/* 2FA4 */ slt    $at, $v1, $t0
/* 2FA8 */ bnel   $at, $zero, .L2F8C
/* 2FAC */ lh     $t8, 0x6($s0)
.L2FB0:
/* 2FB0 */ lwc1   $f0, 0x5C($sp)
/* 2FB4 */ lh     $t2, 0x38($s0)
/* 2FB8 */ addiu  $t4, $zero, 0xFF
/* 2FBC */ sh     $t1, 0x4($s0)
/* 2FC0 */ addiu  $t3, $t2, 0x500
/* 2FC4 */ sh     $t3, 0x38($s0)
/* 2FC8 */ sh     $t4, 0x3A($s0)
/* 2FCC */ swc1   $f0, 0x0($s0)
/* 2FD0 */ lwc1   $f10, 0x50($sp)
/* 2FD4 */ lwc1   $f18, 0x54($sp)
/* 2FD8 */ lwc1   $f6, 0x58($sp)
/* 2FDC */ mul.s  $f16, $f10, $f0
/* 2FE0 */ lw     $t6, GOT_gDLL_partfx($gp)
/* 2FE4 */ addiu  $t5, $zero, -0x1
/* 2FE8 */ mul.s  $f4, $f18, $f0
/* 2FEC */ lw     $t6, 0x0($t6)
/* 2FF0 */ sw     $t5, 0x10($sp)
/* 2FF4 */ mul.s  $f8, $f6, $f0
/* 2FF8 */ swc1   $f16, 0x38($sp)
/* 2FFC */ sw     $zero, 0x14($sp)
/* 3000 */ lw     $a0, 0x48($sp)
/* 3004 */ swc1   $f4, 0x3C($sp)
/* 3008 */ addiu  $a1, $zero, 0x35B
/* 300C */ addiu  $a2, $sp, 0x2C
/* 3010 */ swc1   $f8, 0x40($sp)
/* 3014 */ lw     $t7, 0x0($t6)
/* 3018 */ or     $a3, $zero, $zero
/* 301C */ lw     $t9, 0x8($t7)  # gDLL_partfx[1]
/* 3020 */ jalr   $t9
/* 3024 */ nop
/* 3028 */ lw     $gp, 0x20($sp)
/* 302C */ lw     $ra, 0x24($sp)
/* 3030 */ lw     $s0, 0x1C($sp)
/* 3034 */ addiu  $sp, $sp, 0x48
/* 3038 */ jr     $ra
/* 303C */ nop

# trails wander around the body; true when over
glabel RobotAnimPatrol_updateSparks
/* 3040 */ lui    $gp, 0x0
/* 3044 */ ori    $gp, $gp, 0x0
/* 3048 */ nop
/* 304C */ addiu  $sp, $sp, -0x98
/* 3050 */ sw     $s4, 0x44($sp)
/* 3054 */ or     $s4, $a1, $zero
/* 3058 */ sw     $ra, 0x5C($sp)
/* 305C */ sw     $fp, 0x58($sp)
/* 3060 */ sw     $gp, 0x54($sp)
/* 3064 */ sw     $s7, 0x50($sp)
/* 3068 */ sw     $s6, 0x4C($sp)
/* 306C */ sw     $s5, 0x48($sp)
/* 3070 */ sw     $s3, 0x40($sp)
/* 3074 */ sw     $s2, 0x3C($sp)
/* 3078 */ sw     $s1, 0x38($sp)
/* 307C */ sw     $s0, 0x34($sp)
/* 3080 */ sdc1   $f24, 0x28($sp)
/* 3084 */ sdc1   $f22, 0x20($sp)
/* 3088 */ sdc1   $f20, 0x18($sp)
/* 308C */ sw     $a0, 0x98($sp)
/* 3090 */ lh     $v0, 0x4($s4)
/* 3094 */ bnez   $v0, .L30A4
/* 3098 */ slti   $at, $v0, 0x100
/* 309C */ b      .L3310
/* 30A0 */ addiu  $v0, $zero, 0x1
.L30A4:
/* 30A4 */ bnez   $at, .L30B4
/* 30A8 */ addiu  $t6, $zero, 0xFF
/* 30AC */ b      .L30B8
/* 30B0 */ sh     $t6, 0x84($sp)
.L30B4:
/* 30B4 */ sh     $v0, 0x84($sp)
.L30B8:
/* 30B8 */ lh     $v0, 0x3A($s4)
/* 30BC */ ori    $fp, $zero, 0xFFFF
/* 30C0 */ addiu  $s6, $sp, 0x80
/* 30C4 */ blez   $v0, .L30D4
/* 30C8 */ addiu  $s5, $sp, 0x8C
/* 30CC */ b      .L30D8
/* 30D0 */ sh     $v0, 0x80($sp)
.L30D4:
/* 30D4 */ sh     $zero, 0x80($sp)
.L30D8:
/* 30D8 */ lw     $v1, GOT_D_8008C950($gp)
/* 30DC */ lh     $t7, 0x3A($s4)
/* 30E0 */ or     $t0, $zero, $zero
/* 30E4 */ lbu    $t8, 0x0($v1)
/* 30E8 */ subu   $t9, $t7, $t8
/* 30EC */ sh     $t9, 0x3A($s4)
/* 30F0 */ lbu    $a0, 0x0($v1)
/* 30F4 */ bgez   $a0, .L3104
/* 30F8 */ sra    $v0, $a0, 1
/* 30FC */ addiu  $at, $a0, 0x1
/* 3100 */ sra    $v0, $at, 1
.L3104:
/* 3104 */ blez   $v0, .L32F0
/* 3108 */ lui    $at, 0x4440
/* 310C */ mtc1   $at, $f24
/* 3110 */ lui    $at, 0x44E0
/* 3114 */ mtc1   $at, $f22
/* 3118 */ lh     $v1, 0x36($s4)
/* 311C */ lw     $s7, GOT_gDLL_partfx($gp)
.L3120:
/* 3120 */ blez   $v1, .L32E0
/* 3124 */ or     $s1, $zero, $zero
/* 3128 */ or     $s0, $s4, $zero
/* 312C */ sw     $t0, 0x70($sp)
.L3130:
/* 3130 */ lw     $t9, GOT_text($gp)
/* 3134 */ lh     $a0, 0x6($s0)
/* 3138 */ lh     $a1, 0x1E($s0)
/* 313C */ addiu  $t9, $t9, %lo(RobotAnimPatrol_vectorFromAngles)
/* 3140 */ or     $a2, $s5, $zero
/* 3144 */ jalr   $t9
/* 3148 */ lw     $a3, 0x0($s4)
/* 314C */ lw     $t2, 0x0($s7)
/* 3150 */ addiu  $t1, $zero, -0x1
/* 3154 */ sw     $t1, 0x10($sp)
/* 3158 */ sw     $zero, 0x14($sp)
/* 315C */ lw     $t3, 0x0($t2)
/* 3160 */ lw     $gp, 0x54($sp)
/* 3164 */ lw     $a0, 0x98($sp)
/* 3168 */ lw     $t9, 0x8($t3)  # gDLL_partfx[1]
/* 316C */ bgez   $s1, .L3180
/* 3170 */ andi   $a1, $s1, 0x1
/* 3174 */ beqz   $a1, .L3180
/* 3178 */ nop
/* 317C */ addiu  $a1, $a1, -0x2
.L3180:
/* 3180 */ addiu  $a1, $a1, 0x35C
/* 3184 */ or     $a2, $s6, $zero
/* 3188 */ jalr   $t9
/* 318C */ or     $a3, $zero, $zero
/* 3190 */ lh     $t4, 0x36($s4)
/* 3194 */ lh     $t7, 0x38($s4)
/* 3198 */ lw     $gp, 0x54($sp)
/* 319C */ div    $zero, $fp, $t4
/* 31A0 */ mflo   $t5
/* 31A4 */ lw     $t9, GOT_mathSinF($gp)
/* 31A8 */ bnez   $t4, .L31B4
/* 31AC */ nop
/* 31B0 */ break  7
.L31B4:
/* 31B4 */ addiu  $at, $zero, -0x1
/* 31B8 */ bne    $t4, $at, .L31CC
/* 31BC */ lui    $at, 0x8000
/* 31C0 */ bne    $fp, $at, .L31CC
/* 31C4 */ nop
/* 31C8 */ break  6
.L31CC:
/* 31CC */ multu  $t5, $s1
/* 31D0 */ mflo   $t6
/* 31D4 */ addu   $s2, $t6, $t7
/* 31D8 */ sll    $t8, $s2, 16
/* 31DC */ sra    $t1, $t8, 16
/* 31E0 */ sll    $a0, $t1, 16
/* 31E4 */ sra    $t2, $a0, 16
/* 31E8 */ or     $s2, $t1, $zero
/* 31EC */ jalr   $t9
/* 31F0 */ or     $a0, $t2, $zero
/* 31F4 */ lw     $gp, 0x54($sp)
/* 31F8 */ mov.s  $f20, $f0
/* 31FC */ or     $a0, $zero, $zero
/* 3200 */ lw     $t9, GOT_mathRnd($gp)
/* 3204 */ addiu  $a1, $zero, 0x600
/* 3208 */ jalr   $t9
/* 320C */ nop
/* 3210 */ mtc1   $v0, $f4
/* 3214 */ mul.s  $f8, $f20, $f22
/* 3218 */ lw     $gp, 0x54($sp)
/* 321C */ sll    $a0, $s2, 16
/* 3220 */ sra    $t5, $a0, 16
/* 3224 */ or     $a0, $t5, $zero
/* 3228 */ cvt.s.w $f6, $f4
/* 322C */ add.s  $f10, $f6, $f8
/* 3230 */ sub.s  $f16, $f10, $f24
/* 3234 */ trunc.w.s $f18, $f16
/* 3238 */ mfc1   $s3, $f18
/* 323C */ nop
/* 3240 */ sll    $t9, $s3, 16
/* 3244 */ sra    $s3, $t9, 16
/* 3248 */ lw     $t9, GOT_mathCosF($gp)
/* 324C */ jalr   $t9
/* 3250 */ nop
/* 3254 */ lw     $gp, 0x54($sp)
/* 3258 */ mov.s  $f20, $f0
/* 325C */ or     $a0, $zero, $zero
/* 3260 */ lw     $t9, GOT_mathRnd($gp)
/* 3264 */ addiu  $a1, $zero, 0x600
/* 3268 */ jalr   $t9
/* 326C */ nop
/* 3270 */ mtc1   $v0, $f4
/* 3274 */ mul.s  $f8, $f20, $f22
/* 3278 */ lh     $t6, 0x6($s0)
/* 327C */ lh     $t9, 0x1E($s0)
/* 3280 */ lw     $gp, 0x54($sp)
/* 3284 */ addu   $t7, $t6, $s3
/* 3288 */ sh     $t7, 0x6($s0)
/* 328C */ cvt.s.w $f6, $f4
/* 3290 */ addiu  $s1, $s1, 0x1
/* 3294 */ addiu  $s0, $s0, 0x2
/* 3298 */ add.s  $f10, $f6, $f8
/* 329C */ sub.s  $f16, $f10, $f24
/* 32A0 */ trunc.w.s $f18, $f16
/* 32A4 */ mfc1   $t3, $f18
/* 32A8 */ nop
/* 32AC */ addu   $t4, $t9, $t3
/* 32B0 */ sh     $t4, 0x1C($s0)
/* 32B4 */ lh     $v1, 0x36($s4)
/* 32B8 */ slt    $at, $s1, $v1
/* 32BC */ bnez   $at, .L3130
/* 32C0 */ nop
/* 32C4 */ lw     $a0, GOT_D_8008C950($gp)
/* 32C8 */ lw     $t0, 0x70($sp)
/* 32CC */ lbu    $a0, 0x0($a0)
/* 32D0 */ bgez   $a0, .L32E0
/* 32D4 */ sra    $v0, $a0, 1
/* 32D8 */ addiu  $at, $a0, 0x1
/* 32DC */ sra    $v0, $at, 1
.L32E0:
/* 32E0 */ addiu  $t0, $t0, 0x1
/* 32E4 */ slt    $at, $t0, $v0
/* 32E8 */ bnez   $at, .L3120
/* 32EC */ nop
.L32F0:
/* 32F0 */ lh     $t5, 0x4($s4)
/* 32F4 */ or     $v0, $zero, $zero
/* 32F8 */ subu   $t6, $t5, $a0
/* 32FC */ sh     $t6, 0x4($s4)
/* 3300 */ lh     $t7, 0x4($s4)
/* 3304 */ bgez   $t7, .L3310
/* 3308 */ nop
/* 330C */ sh     $zero, 0x4($s4)
.L3310:
/* 3310 */ lw     $ra, 0x5C($sp)
/* 3314 */ ldc1   $f20, 0x18($sp)
/* 3318 */ ldc1   $f22, 0x20($sp)
/* 331C */ ldc1   $f24, 0x28($sp)
/* 3320 */ lw     $s0, 0x34($sp)
/* 3324 */ lw     $s1, 0x38($sp)
/* 3328 */ lw     $s2, 0x3C($sp)
/* 332C */ lw     $s3, 0x40($sp)
/* 3330 */ lw     $s4, 0x44($sp)
/* 3334 */ lw     $s5, 0x48($sp)
/* 3338 */ lw     $s6, 0x4C($sp)
/* 333C */ lw     $s7, 0x50($sp)
/* 3340 */ lw     $fp, 0x58($sp)
/* 3344 */ jr     $ra
/* 3348 */ addiu  $sp, $sp, 0x98

# direction as two angles
glabel RobotAnimPatrol_anglesFromVector
/* 334C */ lui    $gp, 0x0
/* 3350 */ ori    $gp, $gp, 0x0
/* 3354 */ nop
/* 3358 */ addiu  $sp, $sp, -0x28
/* 335C */ sw     $ra, 0x1C($sp)
/* 3360 */ sw     $gp, 0x18($sp)
/* 3364 */ swc1   $f12, 0x28($sp)
/* 3368 */ swc1   $f14, 0x2C($sp)
/* 336C */ sw     $a2, 0x30($sp)
/* 3370 */ sw     $a3, 0x34($sp)
/* 3374 */ lwc1   $f4, 0x28($sp)
/* 3378 */ lwc1   $f8, 0x30($sp)
/* 337C */ lw     $t9, GOT_sqrtf($gp)
/* 3380 */ mul.s  $f6, $f4, $f4
/* 3384 */ nop
/* 3388 */ mul.s  $f10, $f8, $f8
/* 338C */ jalr   $t9
/* 3390 */ add.s  $f12, $f6, $f10
/* 3394 */ lw     $gp, 0x18($sp)
/* 3398 */ swc1   $f0, 0x24($sp)
/* 339C */ lwc1   $f12, 0x30($sp)
/* 33A0 */ lw     $t9, GOT_arctan2f($gp)
/* 33A4 */ lwc1   $f14, 0x28($sp)
/* 33A8 */ jalr   $t9
/* 33AC */ nop
/* 33B0 */ lw     $t6, 0x34($sp)
/* 33B4 */ lw     $gp, 0x18($sp)
/* 33B8 */ sh     $v0, 0x0($t6)
/* 33BC */ lw     $t9, GOT_arctan2f($gp)
/* 33C0 */ lwc1   $f14, 0x2C($sp)
/* 33C4 */ lwc1   $f12, 0x24($sp)
/* 33C8 */ jalr   $t9
/* 33CC */ nop
/* 33D0 */ lw     $t7, 0x38($sp)
/* 33D4 */ lw     $gp, 0x18($sp)
/* 33D8 */ sh     $v0, 0x0($t7)
/* 33DC */ lw     $ra, 0x1C($sp)
/* 33E0 */ jr     $ra
/* 33E4 */ addiu  $sp, $sp, 0x28

# point on a ball from two angles
glabel RobotAnimPatrol_vectorFromAngles
/* 33E8 */ lui    $gp, 0x0
/* 33EC */ ori    $gp, $gp, 0x0
/* 33F0 */ nop
/* 33F4 */ addiu  $sp, $sp, -0x28
/* 33F8 */ sw     $ra, 0x1C($sp)
/* 33FC */ sw     $gp, 0x18($sp)
/* 3400 */ sw     $a0, 0x28($sp)
/* 3404 */ sw     $a1, 0x2C($sp)
/* 3408 */ sw     $a2, 0x30($sp)
/* 340C */ sw     $a3, 0x34($sp)
/* 3410 */ lw     $t9, GOT_mathSinF($gp)
/* 3414 */ lh     $a0, 0x2E($sp)
/* 3418 */ jalr   $t9
/* 341C */ nop
/* 3420 */ lw     $gp, 0x18($sp)
/* 3424 */ swc1   $f0, 0x24($sp)
/* 3428 */ lh     $a0, 0x2A($sp)
/* 342C */ lw     $t9, GOT_mathCosF($gp)
/* 3430 */ jalr   $t9
/* 3434 */ nop
/* 3438 */ lwc1   $f4, 0x24($sp)
/* 343C */ lwc1   $f8, 0x34($sp)
/* 3440 */ lw     $t6, 0x30($sp)
/* 3444 */ mul.s  $f6, $f0, $f4
/* 3448 */ lw     $gp, 0x18($sp)
/* 344C */ mul.s  $f10, $f6, $f8
/* 3450 */ swc1   $f10, 0x0($t6)
/* 3454 */ lw     $t9, GOT_mathCosF($gp)
/* 3458 */ lh     $a0, 0x2E($sp)
/* 345C */ jalr   $t9
/* 3460 */ nop
/* 3464 */ lwc1   $f16, 0x34($sp)
/* 3468 */ lui    $at, 0x4040
/* 346C */ mtc1   $at, $f4
/* 3470 */ mul.s  $f18, $f0, $f16
/* 3474 */ lw     $t7, 0x30($sp)
/* 3478 */ lw     $gp, 0x18($sp)
/* 347C */ add.s  $f6, $f18, $f4
/* 3480 */ swc1   $f6, 0x4($t7)
/* 3484 */ lw     $t9, GOT_mathSinF($gp)
/* 3488 */ lh     $a0, 0x2E($sp)
/* 348C */ jalr   $t9
/* 3490 */ nop
/* 3494 */ lw     $gp, 0x18($sp)
/* 3498 */ swc1   $f0, 0x24($sp)
/* 349C */ lh     $a0, 0x2A($sp)
/* 34A0 */ lw     $t9, GOT_mathSinF($gp)
/* 34A4 */ jalr   $t9
/* 34A8 */ nop
/* 34AC */ lwc1   $f8, 0x24($sp)
/* 34B0 */ lwc1   $f16, 0x34($sp)
/* 34B4 */ lw     $t8, 0x30($sp)
/* 34B8 */ mul.s  $f10, $f0, $f8
/* 34BC */ lw     $gp, 0x18($sp)
/* 34C0 */ mul.s  $f18, $f10, $f16
/* 34C4 */ swc1   $f18, 0x8($t8)
/* 34C8 */ lw     $ra, 0x1C($sp)
/* 34CC */ jr     $ra
/* 34D0 */ addiu  $sp, $sp, 0x28

# makes a moving LFXEmitter
glabel RobotAnimPatrol_createLight
/* 34D4 */ lui    $gp, 0x0
/* 34D8 */ ori    $gp, $gp, 0x0
/* 34DC */ nop
/* 34E0 */ addiu  $sp, $sp, -0x28
/* 34E4 */ sw     $s0, 0x1C($sp)
/* 34E8 */ or     $s0, $a0, $zero
/* 34EC */ sw     $ra, 0x24($sp)
/* 34F0 */ sw     $gp, 0x20($sp)
/* 34F4 */ sw     $a1, 0x2C($sp)
/* 34F8 */ sw     $a2, 0x30($sp)
/* 34FC */ sw     $a3, 0x34($sp)
/* 3500 */ lw     $t9, GOT_objNewPlacement($gp)
/* 3504 */ addiu  $a0, $zero, 0x28
/* 3508 */ addiu  $a1, $zero, 0x263
/* 350C */ jalr   $t9
/* 3510 */ nop
/* 3514 */ lwc1   $f4, 0xC($s0)
/* 3518 */ lw     $gp, 0x20($sp)
/* 351C */ addiu  $v1, $zero, 0xFF
/* 3520 */ swc1   $f4, 0x8($v0)
/* 3524 */ lwc1   $f6, 0x10($s0)
/* 3528 */ addiu  $t6, $zero, 0x2
/* 352C */ addiu  $t7, $zero, 0x1
/* 3530 */ swc1   $f6, 0xC($v0)
/* 3534 */ lwc1   $f8, 0x14($s0)
/* 3538 */ sb     $t6, 0x4($v0)
/* 353C */ sb     $t7, 0x5($v0)
/* 3540 */ sb     $v1, 0x6($v0)
/* 3544 */ sb     $v1, 0x7($v0)
/* 3548 */ swc1   $f8, 0x10($v0)
/* 354C */ lw     $t8, 0x30($sp)
/* 3550 */ addiu  $t0, $zero, 0x95
/* 3554 */ or     $a0, $v0, $zero
/* 3558 */ sh     $t8, 0x20($v0)
/* 355C */ lw     $t9, 0x2C($sp)
/* 3560 */ sh     $t0, 0x22($v0)
/* 3564 */ addiu  $a1, $zero, 0x1
/* 3568 */ sh     $t9, 0x1E($v0)
/* 356C */ lw     $t9, GOT_objSetupObject($gp)
/* 3570 */ lw     $t1, 0x30($s0)
/* 3574 */ lb     $a2, 0xAC($s0)
/* 3578 */ addiu  $a3, $zero, -0x1
/* 357C */ jalr   $t9
/* 3580 */ sw     $t1, 0x10($sp)
/* 3584 */ lwc1   $f10, 0x34($sp)
/* 3588 */ lw     $gp, 0x20($sp)
/* 358C */ swc1   $f10, 0x24($v0)
/* 3590 */ lwc1   $f16, 0x38($sp)
/* 3594 */ swc1   $f16, 0x28($v0)
/* 3598 */ lwc1   $f18, 0x3C($sp)
/* 359C */ swc1   $f18, 0x2C($v0)
/* 35A0 */ lw     $ra, 0x24($sp)
/* 35A4 */ lw     $s0, 0x1C($sp)
/* 35A8 */ jr     $ra
/* 35AC */ addiu  $sp, $sp, 0x28

# sets place and speed of such a light
glabel RobotAnimPatrol_placeLight
/* 35B0 */ lwc1   $f4, 0x0($a0)
/* 35B4 */ swc1   $f4, 0xC($a1)
/* 35B8 */ lwc1   $f6, 0x4($a0)
/* 35BC */ swc1   $f6, 0x10($a1)
/* 35C0 */ lwc1   $f8, 0x8($a0)
/* 35C4 */ swc1   $f8, 0x14($a1)
/* 35C8 */ lwc1   $f10, 0x0($a2)
/* 35CC */ swc1   $f10, 0x24($a1)
/* 35D0 */ lwc1   $f16, 0x4($a2)
/* 35D4 */ swc1   $f16, 0x28($a1)
/* 35D8 */ lwc1   $f18, 0x8($a2)
/* 35DC */ swc1   $f18, 0x2C($a1)
/* 35E0 */ jr     $ra
/* 35E4 */ nop
/* 35E8 */ nop
/* 35EC */ nop

dll_rodata
ro_0:
    .asciz " ROBO not Overriden "
    .balign 4
    .asciz "RobotAnimPatrol Beam Error!!\n"
    .balign 4
ro_38:
    .asciz " ROBO overriden %x "
    .balign 4
    .asciz " Override Man %x "
    .balign 4
    .asciz " Override Trans 2 "
    .balign 4
ro_74:
    .word 0x3EB33333  # 0.35f
ro_78:
    .word 0x3E4CCCCD  # 0.2f
jtbl_7C:
    .gpword .LE10
    .gpword .LE3C
    .gpword .LE68
    .gpword .LE78
    .gpword .LEA8
ro_90:
    .word 0x3F333333  # 0.7f
ro_94:
    .word 0x3C23D70A  # 0.01f
ro_98:
    .word 0x3DCCCCCD  # 0.1f
ro_9C:
    .word 0x3D4CCCCD  # 0.05f
ro_A0:
    .word 0x3F59999A  # 0.85f
ro_A4:
    .word 0x44F64000  # 1970f
ro_A8:
    .word 0x3DCCCCCD  # 0.1f
ro_AC:
    .word 0x3E4CCCCD  # 0.2f
ro_B0:
    .word 0x3D8F5C29  # 0.07f
ro_B4:
    .word 0x3DCCCCCD  # 0.1f
ro_B8:
    .word 0x3DCCCCCD  # 0.1f
    .word 0x00000000

dll_data
data_0:
    .word 0x40000201  # 2.00012f
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x40020103  # 2.03131f
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
data_20:
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
data_2C:
    .word 0x40E00000  # 7f

dll_bss
bss_0: .space 0x4
bss_4: .space 0x4
bss_8: .space 0x8
