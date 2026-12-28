# DLL 380 (id 0x80AB): RobotPatrol (objects: RobotPatrol)
# text 0x3A10, rodata 0x60, data 0x60, bss 0x10
.include "dll.inc"

dll_header 7, 1, 1
dll_ctor   RobotPatrol_ctor
dll_dtor   RobotPatrol_dtor
dll_export RobotPatrol_setup  # 0
dll_export RobotPatrol_control  # 1
dll_export RobotPatrol_update  # 2
dll_export RobotPatrol_print  # 3
dll_export RobotPatrol_free  # 4
dll_export RobotPatrol_getModelFlags  # 5
dll_export RobotPatrol_getStateSize  # 6
dll_header_end

dll_got
got_import texFreeTexture, 0x10
got_import texLoad, 0x14
got_import objAddObjectType, 0x18
got_import bzero, 0x1C
got_import objAllocMessages, 0x20
got_import voxPathAlloc, 0x24
got_import mtxfFromTransform, 0x28
got_import mtxfTransformPoint, 0x2C
got_import mathSinF, 0x30
got_import D_8008C950, 0x34
got_import mathRnd, 0x38
got_import D_8008C958, 0x3C
got_import objMove, 0x40
got_import lightGetAmbient, 0x44
got_import objDrawModel, 0x48
got_import objGetMatrix, 0x4C
got_import modelAnimate, 0x50
got_import D_80092A70, 0x54
got_import D_80092A74, 0x58
got_import objGetWorldPosition, 0x5C
got_import objCalcOpacity, 0x60
got_import sqrtf, 0x64
got_import objFreeObjectType, 0x68
got_import voxPathFree, 0x6C
got_import gDLL_expgfx, 0x70
got_import objPopMessage, 0x74
got_import objGetPlayer, 0x78
got_import voxWorldToCell, 0x7C
got_import voxLineOfSight, 0x80
got_import bcopy, 0x84
got_import objSendMessage, 0x88
got_import gDLL_amsfx, 0x8C
got_import arctan2f, 0x90
got_import vec3fRotateYpr, 0x94
got_import mathCosF, 0x98
got_import gDLL_partfx, 0x9C
got_import objFindTexture, 0xA0
got_import objAdvanceAnim, 0xA4
got_import dllLoad, 0xA8
got_import dllFree, 0xAC
got_import dlSetPrimColour, 0xB0
got_import dlSetCombine, 0xB4
got_import dlSetOtherMode, 0xB8
got_import camPushTransform, 0xBC
got_import dlTriangles, 0xC0
got_import texResetState, 0xC4
got_import lightSetPrimColour, 0xC8
got_import hitCheckLine, 0xCC
got_import voxCellToWorld, 0xD0
got_import objFindJoint, 0xD4
got_import objNewPlacement, 0xD8
got_import objSetupObject, 0xDC
got_import vec3fRotate, 0xE0
got_import objListRemove, 0xE4
got_import joyClampStickX, 0xE8
got_import joyClampStickY, 0xEC
got_import joyGetButtons, 0xF0
got_import joyGetPressed, 0xF4
got_import joyGetReleased, 0xF8
got_import gDLL_curves, 0xFC
dll_gp_relocs
    .word RobotPatrol_dtor
    .word RobotPatrol_setup
    .word RobotPatrol_control
    .word RobotPatrol_print
    .word RobotPatrol_free
    .word RobotPatrol_updateState
    .word RobotPatrol_lookForPlayer
    .word RobotPatrol_initMovement
    .word RobotPatrol_updateMovement
    .word RobotPatrol_steer
    .word RobotPatrol_brake
    .word RobotPatrol_flyTo
    .word RobotPatrol_initJets
    .word RobotPatrol_updateJets
    .word RobotPatrol_initGun
    .word RobotPatrol_updateGun
    .word RobotPatrol_shoot
    .word RobotPatrol_drawBeam
    .word RobotPatrol_traceBeam
    .word RobotPatrol_aimGun
    .word RobotPatrol_createLight
    .word RobotPatrol_updateLight
    .word RobotPatrol_removeLight
    .word RobotPatrol_readPad
    .word RobotPatrol_flyToRoutePoint
dll_data_relocs
dll_got_end

dll_text

glabel RobotPatrol_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel RobotPatrol_dtor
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
/* 0058 */ beql   $a0, $zero, .L7C
/* 005C */ lw     $ra, 0x1C($sp)
/* 0060 */ lw     $t9, GOT_texFreeTexture($gp)
/* 0064 */ jalr   $t9
/* 0068 */ nop
/* 006C */ lw     $gp, 0x18($sp)
/* 0070 */ lw     $at, GOT_bss($gp)
/* 0074 */ sw     $zero, %lo(bss_4)($at)
/* 0078 */ lw     $ra, 0x1C($sp)
.L7C:
/* 007C */ addiu  $sp, $sp, 0x20
/* 0080 */ jr     $ra
/* 0084 */ nop

# export 0
glabel RobotPatrol_setup
/* 0088 */ lui    $gp, 0x0
/* 008C */ ori    $gp, $gp, 0x0
/* 0090 */ nop
/* 0094 */ addiu  $sp, $sp, -0x28
/* 0098 */ sw     $s0, 0x18($sp)
/* 009C */ lw     $s0, GOT_bss($gp)
/* 00A0 */ sw     $s1, 0x1C($sp)
/* 00A4 */ or     $s1, $a0, $zero
/* 00A8 */ sw     $ra, 0x24($sp)
/* 00AC */ sw     $gp, 0x20($sp)
/* 00B0 */ sw     $a1, 0x2C($sp)
/* 00B4 */ sw     $a2, 0x30($sp)
/* 00B8 */ addiu  $s0, $s0, %lo(bss_0)
/* 00BC */ lw     $t6, 0x0($s0)
/* 00C0 */ bnez   $t6, .LE0
/* 00C4 */ nop
/* 00C8 */ lw     $t9, GOT_texLoad($gp)
/* 00CC */ addiu  $a0, $zero, 0x127
/* 00D0 */ jalr   $t9
/* 00D4 */ nop
/* 00D8 */ lw     $gp, 0x20($sp)
/* 00DC */ sw     $v0, 0x0($s0)
.LE0:
/* 00E0 */ lw     $s0, GOT_bss($gp)
/* 00E4 */ addiu  $s0, $s0, %lo(bss_4)
/* 00E8 */ lw     $t7, 0x0($s0)
/* 00EC */ bnez   $t7, .L10C
/* 00F0 */ nop
/* 00F4 */ lw     $t9, GOT_texLoad($gp)
/* 00F8 */ addiu  $a0, $zero, 0x16F
/* 00FC */ jalr   $t9
/* 0100 */ nop
/* 0104 */ lw     $gp, 0x20($sp)
/* 0108 */ sw     $v0, 0x0($s0)
.L10C:
/* 010C */ lw     $t9, GOT_objAddObjectType($gp)
/* 0110 */ or     $a0, $s1, $zero
/* 0114 */ addiu  $a1, $zero, 0x4
/* 0118 */ jalr   $t9
/* 011C */ nop
/* 0120 */ lw     $gp, 0x20($sp)
/* 0124 */ lw     $s0, 0xB8($s1)
/* 0128 */ addiu  $a1, $zero, 0x1CC
/* 012C */ lw     $t8, GOT_text($gp)
/* 0130 */ or     $a0, $s0, $zero
/* 0134 */ addiu  $t8, $t8, %lo(RobotPatrol_seqCallback)
/* 0138 */ sw     $t8, 0xBC($s1)
/* 013C */ lw     $t9, GOT_bzero($gp)
/* 0140 */ jalr   $t9
/* 0144 */ nop
/* 0148 */ lw     $gp, 0x20($sp)
/* 014C */ or     $a0, $s1, $zero
/* 0150 */ addiu  $a1, $zero, 0x5
/* 0154 */ lw     $t9, GOT_objAllocMessages($gp)
/* 0158 */ jalr   $t9
/* 015C */ nop
/* 0160 */ lw     $gp, 0x20($sp)
/* 0164 */ addiu  $a0, $s0, 0x24
/* 0168 */ lw     $t9, GOT_voxPathAlloc($gp)
/* 016C */ jalr   $t9
/* 0170 */ nop
/* 0174 */ lw     $gp, 0x20($sp)
/* 0178 */ addiu  $t9, $zero, 0x1
/* 017C */ sb     $t9, 0x1C8($s0)
/* 0180 */ lw     $at, GOT_ro($gp)
/* 0184 */ lw     $t9, GOT_text($gp)
/* 0188 */ or     $a0, $s1, $zero
/* 018C */ lwc1   $f4, %lo(ro_0)($at)
/* 0190 */ addiu  $t9, $t9, %lo(RobotPatrol_initMovement)
/* 0194 */ or     $a1, $s0, $zero
/* 0198 */ addiu  $a2, $s0, 0x8C
/* 019C */ jalr   $t9
/* 01A0 */ swc1   $f4, 0x1C4($s0)
/* 01A4 */ lw     $gp, 0x20($sp)
/* 01A8 */ or     $a0, $s1, $zero
/* 01AC */ or     $a1, $s0, $zero
/* 01B0 */ lw     $t9, GOT_text($gp)
/* 01B4 */ addiu  $a2, $s0, 0x11C
/* 01B8 */ addiu  $t9, $t9, %lo(RobotPatrol_initJets)
/* 01BC */ jalr   $t9
/* 01C0 */ nop
/* 01C4 */ lw     $gp, 0x20($sp)
/* 01C8 */ or     $a0, $s1, $zero
/* 01CC */ or     $a1, $s0, $zero
/* 01D0 */ lw     $t9, GOT_text($gp)
/* 01D4 */ addiu  $a2, $s0, 0x1A4
/* 01D8 */ addiu  $t9, $t9, %lo(RobotPatrol_createLight)
/* 01DC */ jalr   $t9
/* 01E0 */ nop
/* 01E4 */ lw     $gp, 0x20($sp)
/* 01E8 */ or     $a0, $s1, $zero
/* 01EC */ or     $a1, $s0, $zero
/* 01F0 */ lw     $t9, GOT_text($gp)
/* 01F4 */ addiu  $a2, $s0, 0x150
/* 01F8 */ addiu  $t9, $t9, %lo(RobotPatrol_initGun)
/* 01FC */ jalr   $t9
/* 0200 */ nop
/* 0204 */ lw     $gp, 0x20($sp)
/* 0208 */ addiu  $v0, $zero, -0x1
/* 020C */ sw     $v0, 0x4($s0)
/* 0210 */ sw     $v0, 0x8($s0)
/* 0214 */ lw     $t0, 0x2C($sp)
/* 0218 */ lbu    $t1, 0x1A($t0)
/* 021C */ sb     $zero, 0x1E($s0)
/* 0220 */ sb     $zero, 0x1F($s0)
/* 0224 */ sb     $zero, 0x20($s0)
/* 0228 */ sb     $t1, 0x0($s0)
/* 022C */ lw     $ra, 0x24($sp)
/* 0230 */ lw     $s0, 0x18($sp)
/* 0234 */ lw     $s1, 0x1C($sp)
/* 0238 */ jr     $ra
/* 023C */ addiu  $sp, $sp, 0x28

# export 1
glabel RobotPatrol_control
/* 0240 */ lui    $gp, 0x0
/* 0244 */ ori    $gp, $gp, 0x0
/* 0248 */ nop
/* 024C */ addiu  $sp, $sp, -0xA8
/* 0250 */ sw     $s0, 0x24($sp)
/* 0254 */ or     $s0, $a0, $zero
/* 0258 */ sw     $ra, 0x34($sp)
/* 025C */ sw     $gp, 0x30($sp)
/* 0260 */ sw     $s2, 0x2C($sp)
/* 0264 */ sw     $s1, 0x28($sp)
/* 0268 */ lw     $t9, GOT_text($gp)
/* 026C */ lw     $s2, 0xB8($s0)
/* 0270 */ or     $a0, $s0, $zero
/* 0274 */ addiu  $t9, $t9, %lo(RobotPatrol_readPad)
/* 0278 */ addiu  $a2, $zero, 0x2
/* 027C */ jalr   $t9
/* 0280 */ addiu  $a1, $s2, 0x7C
/* 0284 */ lw     $gp, 0x30($sp)
/* 0288 */ addiu  $s1, $s2, 0x8C
/* 028C */ or     $a2, $s1, $zero
/* 0290 */ lw     $t9, GOT_text($gp)
/* 0294 */ or     $a0, $s0, $zero
/* 0298 */ or     $a1, $s2, $zero
/* 029C */ addiu  $t9, $t9, %lo(RobotPatrol_updateMovement)
/* 02A0 */ jalr   $t9
/* 02A4 */ nop
/* 02A8 */ lw     $gp, 0x30($sp)
/* 02AC */ lh     $t6, 0x0($s0)
/* 02B0 */ mtc1   $zero, $f0
/* 02B4 */ lw     $t9, GOT_mtxfFromTransform($gp)
/* 02B8 */ lui    $at, 0x3F80
/* 02BC */ mtc1   $at, $f4
/* 02C0 */ sh     $zero, 0x42($sp)
/* 02C4 */ sh     $zero, 0x44($sp)
/* 02C8 */ addiu  $a0, $sp, 0x5C
/* 02CC */ addiu  $a1, $sp, 0x40
/* 02D0 */ sh     $t6, 0x40($sp)
/* 02D4 */ swc1   $f0, 0x4C($sp)
/* 02D8 */ swc1   $f0, 0x50($sp)
/* 02DC */ swc1   $f0, 0x54($sp)
/* 02E0 */ jalr   $t9
/* 02E4 */ swc1   $f4, 0x48($sp)
/* 02E8 */ lw     $gp, 0x30($sp)
/* 02EC */ lw     $a1, 0x3C($s1)
/* 02F0 */ lw     $a3, 0x44($s1)
/* 02F4 */ addiu  $t9, $s0, 0x2C
/* 02F8 */ sw     $t9, 0x18($sp)
/* 02FC */ lw     $t9, GOT_mtxfTransformPoint($gp)
/* 0300 */ addiu  $t7, $s0, 0x24
/* 0304 */ addiu  $t8, $sp, 0x58
/* 0308 */ sw     $t8, 0x14($sp)
/* 030C */ sw     $t7, 0x10($sp)
/* 0310 */ addiu  $a0, $sp, 0x5C
/* 0314 */ jalr   $t9
/* 0318 */ addiu  $a2, $zero, 0x0
/* 031C */ lw     $gp, 0x30($sp)
/* 0320 */ lh     $a0, 0x8C($s1)
/* 0324 */ lw     $t9, GOT_mathSinF($gp)
/* 0328 */ jalr   $t9
/* 032C */ nop
/* 0330 */ lwc1   $f6, 0x88($s1)
/* 0334 */ lwc1   $f10, 0x84($s1)
/* 0338 */ lw     $gp, 0x30($sp)
/* 033C */ mul.s  $f8, $f0, $f6
/* 0340 */ lui    $at, 0x1
/* 0344 */ lw     $t1, GOT_D_8008C950($gp)
/* 0348 */ add.s  $f16, $f8, $f10
/* 034C */ swc1   $f16, 0x10($s0)
/* 0350 */ lbu    $t1, 0x0($t1)
/* 0354 */ lhu    $t0, 0x8C($s1)
/* 0358 */ sll    $t2, $t1, 8
/* 035C */ addu   $v1, $t0, $t2
/* 0360 */ slt    $at, $v1, $at
/* 0364 */ bnez   $at, .L3A0
/* 0368 */ nop
/* 036C */ lw     $t9, GOT_mathRnd($gp)
/* 0370 */ addiu  $a0, $zero, 0xF
/* 0374 */ addiu  $a1, $zero, 0x23
/* 0378 */ jalr   $t9
/* 037C */ sw     $v1, 0x3C($sp)
/* 0380 */ lw     $gp, 0x30($sp)
/* 0384 */ mtc1   $v0, $f18
/* 0388 */ lw     $v1, 0x3C($sp)
/* 038C */ lw     $at, GOT_ro($gp)
/* 0390 */ cvt.s.w $f4, $f18
/* 0394 */ lwc1   $f6, %lo(ro_4)($at)
/* 0398 */ mul.s  $f8, $f4, $f6
/* 039C */ swc1   $f8, 0x88($s1)
.L3A0:
/* 03A0 */ lw     $at, GOT_ro($gp)
/* 03A4 */ or     $a0, $s0, $zero
/* 03A8 */ addiu  $a2, $zero, 0x0
/* 03AC */ lwc1   $f2, %lo(ro_8)($at)
/* 03B0 */ sh     $v1, 0x8C($s1)
/* 03B4 */ lwc1   $f10, 0x24($s0)
/* 03B8 */ lwc1   $f18, 0x2C($s0)
/* 03BC */ lw     $at, GOT_D_8008C958($gp)
/* 03C0 */ mul.s  $f16, $f10, $f2
/* 03C4 */ nop
/* 03C8 */ mul.s  $f4, $f18, $f2
/* 03CC */ swc1   $f16, 0x24($s0)
/* 03D0 */ lwc1   $f6, 0x24($s0)
/* 03D4 */ swc1   $f4, 0x2C($s0)
/* 03D8 */ lwc1   $f0, 0x0($at)
/* 03DC */ lwc1   $f10, 0x2C($s0)
/* 03E0 */ lw     $t9, GOT_objMove($gp)
/* 03E4 */ mul.s  $f8, $f6, $f0
/* 03E8 */ nop
/* 03EC */ mul.s  $f16, $f10, $f0
/* 03F0 */ mfc1   $a1, $f8
/* 03F4 */ mfc1   $a3, $f16
/* 03F8 */ jalr   $t9
/* 03FC */ nop
/* 0400 */ lw     $gp, 0x30($sp)
/* 0404 */ or     $a0, $s0, $zero
/* 0408 */ or     $a1, $s2, $zero
/* 040C */ lw     $t9, GOT_text($gp)
/* 0410 */ addiu  $a2, $s2, 0x11C
/* 0414 */ addiu  $t9, $t9, %lo(RobotPatrol_updateJets)
/* 0418 */ jalr   $t9
/* 041C */ nop
/* 0420 */ lw     $gp, 0x30($sp)
/* 0424 */ or     $a0, $s0, $zero
/* 0428 */ or     $a1, $s2, $zero
/* 042C */ lw     $t9, GOT_text($gp)
/* 0430 */ addiu  $a2, $s2, 0x1A4
/* 0434 */ addiu  $t9, $t9, %lo(RobotPatrol_updateLight)
/* 0438 */ jalr   $t9
/* 043C */ nop
/* 0440 */ lw     $gp, 0x30($sp)
/* 0444 */ or     $a0, $s0, $zero
/* 0448 */ or     $a1, $s2, $zero
/* 044C */ lw     $t9, GOT_text($gp)
/* 0450 */ addiu  $a2, $s2, 0x150
/* 0454 */ addiu  $t9, $t9, %lo(RobotPatrol_updateGun)
/* 0458 */ jalr   $t9
/* 045C */ nop
/* 0460 */ lw     $gp, 0x30($sp)
/* 0464 */ sb     $zero, 0x1C8($s2)
/* 0468 */ lw     $ra, 0x34($sp)
/* 046C */ lw     $s0, 0x24($sp)
/* 0470 */ lw     $s1, 0x28($sp)
/* 0474 */ lw     $s2, 0x2C($sp)
/* 0478 */ jr     $ra
/* 047C */ addiu  $sp, $sp, 0xA8

# export 2
glabel RobotPatrol_update
/* 0480 */ sw     $a0, 0x0($sp)
/* 0484 */ jr     $ra
/* 0488 */ nop

# export 3
glabel RobotPatrol_print
/* 048C */ lui    $gp, 0x0
/* 0490 */ ori    $gp, $gp, 0x0
/* 0494 */ nop
/* 0498 */ addiu  $sp, $sp, -0xC0
/* 049C */ sw     $s1, 0x20($sp)
/* 04A0 */ or     $s1, $a0, $zero
/* 04A4 */ sw     $ra, 0x2C($sp)
/* 04A8 */ sw     $gp, 0x28($sp)
/* 04AC */ sw     $s2, 0x24($sp)
/* 04B0 */ sw     $s0, 0x1C($sp)
/* 04B4 */ sw     $a1, 0xC4($sp)
/* 04B8 */ sw     $a2, 0xC8($sp)
/* 04BC */ sw     $a3, 0xCC($sp)
/* 04C0 */ lw     $t9, GOT_lightGetAmbient($gp)
/* 04C4 */ addiu  $a0, $sp, 0x43
/* 04C8 */ addiu  $a1, $sp, 0x42
/* 04CC */ jalr   $t9
/* 04D0 */ addiu  $a2, $sp, 0x41
/* 04D4 */ lw     $t6, 0xB8($s1)
/* 04D8 */ lb     $t4, 0xD7($sp)
/* 04DC */ lw     $gp, 0x28($sp)
/* 04E0 */ sw     $t6, 0xBC($sp)
/* 04E4 */ lb     $v1, 0xAD($s1)
/* 04E8 */ lw     $t7, 0x7C($s1)
/* 04EC */ or     $a0, $s1, $zero
/* 04F0 */ sll    $t8, $v1, 2
/* 04F4 */ addu   $t9, $t7, $t8
/* 04F8 */ beqz   $t4, .L538
/* 04FC */ lw     $s2, 0x0($t9)
/* 0500 */ lw     $t9, GOT_objDrawModel($gp)
/* 0504 */ lui    $at, 0x3F80
/* 0508 */ mtc1   $at, $f4
/* 050C */ lw     $t5, 0xD0($sp)
/* 0510 */ lw     $a1, 0xC4($sp)
/* 0514 */ lw     $a2, 0xC8($sp)
/* 0518 */ lw     $a3, 0xCC($sp)
/* 051C */ sw     $t5, 0x10($sp)
/* 0520 */ jalr   $t9
/* 0524 */ swc1   $f4, 0x14($sp)
/* 0528 */ lw     $gp, 0x28($sp)
/* 052C */ lb     $v1, 0xAD($s1)
/* 0530 */ b      .L590
/* 0534 */ lhu    $t0, 0x34($s2)
.L538:
/* 0538 */ lhu    $t0, 0x34($s2)
/* 053C */ addiu  $s0, $sp, 0x64
/* 0540 */ or     $a0, $s1, $zero
/* 0544 */ andi   $t6, $t0, 0x8
/* 0548 */ bnel   $t6, $zero, .L594
/* 054C */ lw     $t8, 0x50($s1)
/* 0550 */ lw     $t9, GOT_objGetMatrix($gp)
/* 0554 */ or     $a1, $s0, $zero
/* 0558 */ lui    $a2, 0x3F80
/* 055C */ jalr   $t9
/* 0560 */ addiu  $a3, $zero, 0x0
/* 0564 */ lw     $gp, 0x28($sp)
/* 0568 */ or     $a0, $s2, $zero
/* 056C */ lw     $a1, 0x0($s2)
/* 0570 */ lw     $t9, GOT_modelAnimate($gp)
/* 0574 */ or     $a2, $s1, $zero
/* 0578 */ or     $a3, $s0, $zero
/* 057C */ jalr   $t9
/* 0580 */ nop
/* 0584 */ lw     $gp, 0x28($sp)
/* 0588 */ lb     $v1, 0xAD($s1)
/* 058C */ lhu    $t0, 0x34($s2)
.L590:
/* 0590 */ lw     $t8, 0x50($s1)
.L594:
/* 0594 */ lw     $t7, 0xBC($sp)
/* 0598 */ andi   $t5, $t0, 0x1
/* 059C */ lw     $t9, 0x2C($t8)
/* 05A0 */ lw     $s0, 0x1A8($t7)
/* 05A4 */ sll    $t6, $t5, 2
/* 05A8 */ addu   $t4, $t9, $v1
/* 05AC */ lb     $t9, 0x12($t4)
/* 05B0 */ addu   $t7, $s2, $t6
/* 05B4 */ lw     $t8, 0xC($t7)
/* 05B8 */ lw     $at, GOT_D_80092A70($gp)
/* 05BC */ sll    $t4, $t9, 6
/* 05C0 */ addu   $v0, $t8, $t4
/* 05C4 */ lwc1   $f6, 0x30($v0)
/* 05C8 */ lwc1   $f8, 0x0($at)
/* 05CC */ lw     $at, GOT_D_80092A74($gp)
/* 05D0 */ or     $a0, $s0, $zero
/* 05D4 */ add.s  $f10, $f6, $f8
/* 05D8 */ addiu  $a1, $s0, 0x18
/* 05DC */ addiu  $a2, $s0, 0x1C
/* 05E0 */ addiu  $a3, $s0, 0x20
/* 05E4 */ swc1   $f10, 0xC($s0)
/* 05E8 */ lwc1   $f16, 0x34($v0)
/* 05EC */ swc1   $f16, 0x10($s0)
/* 05F0 */ lwc1   $f18, 0x38($v0)
/* 05F4 */ lwc1   $f4, 0x0($at)
/* 05F8 */ add.s  $f6, $f18, $f4
/* 05FC */ swc1   $f6, 0x14($s0)
/* 0600 */ lw     $t9, GOT_objGetWorldPosition($gp)
/* 0604 */ jalr   $t9
/* 0608 */ nop
/* 060C */ lw     $gp, 0x28($sp)
/* 0610 */ or     $a0, $s0, $zero
/* 0614 */ lw     $t9, GOT_objCalcOpacity($gp)
/* 0618 */ jalr   $t9
/* 061C */ nop
/* 0620 */ beqz   $v0, .LACC
/* 0624 */ lw     $gp, 0x28($sp)
/* 0628 */ lw     $a3, 0xBC($sp)
/* 062C */ lw     $v1, 0x64($s0)
/* 0630 */ addiu  $at, $zero, 0x1
/* 0634 */ lbu    $v0, 0x1E($a3)
/* 0638 */ addiu  $a0, $zero, 0xBA
/* 063C */ addiu  $a1, $zero, 0xFF
/* 0640 */ beqz   $v0, .L680
/* 0644 */ addiu  $a2, $zero, 0xFF
/* 0648 */ beq    $v0, $at, .L660
/* 064C */ addiu  $at, $zero, 0x2
/* 0650 */ beql   $v0, $at, .L674
/* 0654 */ addiu  $a0, $zero, 0xD0
/* 0658 */ b      .L680
/* 065C */ nop
.L660:
/* 0660 */ addiu  $a0, $zero, 0xD0
/* 0664 */ or     $a1, $zero, $zero
/* 0668 */ b      .L680
/* 066C */ or     $a2, $zero, $zero
/* 0670 */ addiu  $a0, $zero, 0xD0
.L674:
/* 0674 */ or     $a1, $zero, $zero
/* 0678 */ b      .L680
/* 067C */ or     $a2, $zero, $zero
.L680:
/* 0680 */ addiu  $t6, $a0, -0xBA
/* 0684 */ mtc1   $t6, $f16
/* 0688 */ lwc1   $f0, 0x1A4($a3)
/* 068C */ addiu  $t5, $zero, 0xBA
/* 0690 */ cvt.s.w $f18, $f16
/* 0694 */ mtc1   $t5, $f8
/* 0698 */ addiu  $t0, $zero, 0x1
/* 069C */ lui    $at, 0x4F00
/* 06A0 */ addiu  $t4, $a1, -0xFF
/* 06A4 */ cvt.s.w $f10, $f8
/* 06A8 */ mul.s  $f4, $f0, $f18
/* 06AC */ add.s  $f6, $f10, $f4
/* 06B0 */ cfc1   $t7, $31
/* 06B4 */ ctc1   $t0, $31
/* 06B8 */ nop
/* 06BC */ cvt.w.s $f8, $f6
/* 06C0 */ cfc1   $t0, $31
/* 06C4 */ nop
/* 06C8 */ andi   $t0, $t0, 0x78
/* 06CC */ beql   $t0, $zero, .L71C
/* 06D0 */ mfc1   $t0, $f8
/* 06D4 */ mtc1   $at, $f8
/* 06D8 */ addiu  $t0, $zero, 0x1
/* 06DC */ sub.s  $f8, $f6, $f8
/* 06E0 */ ctc1   $t0, $31
/* 06E4 */ nop
/* 06E8 */ cvt.w.s $f8, $f8
/* 06EC */ cfc1   $t0, $31
/* 06F0 */ nop
/* 06F4 */ andi   $t0, $t0, 0x78
/* 06F8 */ bnez   $t0, .L710
/* 06FC */ nop
/* 0700 */ mfc1   $t0, $f8
/* 0704 */ lui    $at, 0x8000
/* 0708 */ b      .L728
/* 070C */ or     $t0, $t0, $at
.L710:
/* 0710 */ b      .L728
/* 0714 */ addiu  $t0, $zero, -0x1
/* 0718 */ mfc1   $t0, $f8
.L71C:
/* 071C */ nop
/* 0720 */ bltz   $t0, .L710
/* 0724 */ nop
.L728:
/* 0728 */ ctc1   $t7, $31
/* 072C */ mtc1   $t4, $f18
/* 0730 */ addiu  $t8, $zero, 0xFF
/* 0734 */ mtc1   $t8, $f16
/* 0738 */ cvt.s.w $f10, $f18
/* 073C */ addiu  $t2, $zero, 0x1
/* 0740 */ andi   $t9, $t0, 0xFF
/* 0744 */ or     $t0, $t9, $zero
/* 0748 */ lui    $at, 0x4F00
/* 074C */ cvt.s.w $f2, $f16
/* 0750 */ mul.s  $f4, $f0, $f10
/* 0754 */ addiu  $t7, $a2, -0xFF
/* 0758 */ add.s  $f6, $f2, $f4
/* 075C */ cfc1   $t5, $31
/* 0760 */ ctc1   $t2, $31
/* 0764 */ nop
/* 0768 */ cvt.w.s $f8, $f6
/* 076C */ cfc1   $t2, $31
/* 0770 */ nop
/* 0774 */ andi   $t2, $t2, 0x78
/* 0778 */ beql   $t2, $zero, .L7C8
/* 077C */ mfc1   $t2, $f8
/* 0780 */ mtc1   $at, $f8
/* 0784 */ addiu  $t2, $zero, 0x1
/* 0788 */ sub.s  $f8, $f6, $f8
/* 078C */ ctc1   $t2, $31
/* 0790 */ nop
/* 0794 */ cvt.w.s $f8, $f8
/* 0798 */ cfc1   $t2, $31
/* 079C */ nop
/* 07A0 */ andi   $t2, $t2, 0x78
/* 07A4 */ bnez   $t2, .L7BC
/* 07A8 */ nop
/* 07AC */ mfc1   $t2, $f8
/* 07B0 */ lui    $at, 0x8000
/* 07B4 */ b      .L7D4
/* 07B8 */ or     $t2, $t2, $at
.L7BC:
/* 07BC */ b      .L7D4
/* 07C0 */ addiu  $t2, $zero, -0x1
/* 07C4 */ mfc1   $t2, $f8
.L7C8:
/* 07C8 */ nop
/* 07CC */ bltz   $t2, .L7BC
/* 07D0 */ nop
.L7D4:
/* 07D4 */ ctc1   $t5, $31
/* 07D8 */ mtc1   $t7, $f16
/* 07DC */ addiu  $t3, $zero, 0x1
/* 07E0 */ andi   $t6, $t2, 0xFF
/* 07E4 */ cvt.s.w $f18, $f16
/* 07E8 */ or     $t2, $t6, $zero
/* 07EC */ lui    $at, 0x4F00
/* 07F0 */ mul.s  $f10, $f0, $f18
/* 07F4 */ add.s  $f4, $f2, $f10
/* 07F8 */ cfc1   $t9, $31
/* 07FC */ ctc1   $t3, $31
/* 0800 */ nop
/* 0804 */ cvt.w.s $f6, $f4
/* 0808 */ cfc1   $t3, $31
/* 080C */ nop
/* 0810 */ andi   $t3, $t3, 0x78
/* 0814 */ beql   $t3, $zero, .L864
/* 0818 */ mfc1   $t3, $f6
/* 081C */ mtc1   $at, $f6
/* 0820 */ addiu  $t3, $zero, 0x1
/* 0824 */ sub.s  $f6, $f4, $f6
/* 0828 */ ctc1   $t3, $31
/* 082C */ nop
/* 0830 */ cvt.w.s $f6, $f6
/* 0834 */ cfc1   $t3, $31
/* 0838 */ nop
/* 083C */ andi   $t3, $t3, 0x78
/* 0840 */ bnez   $t3, .L858
/* 0844 */ nop
/* 0848 */ mfc1   $t3, $f6
/* 084C */ lui    $at, 0x8000
/* 0850 */ b      .L870
/* 0854 */ or     $t3, $t3, $at
.L858:
/* 0858 */ b      .L870
/* 085C */ addiu  $t3, $zero, -0x1
/* 0860 */ mfc1   $t3, $f6
.L864:
/* 0864 */ nop
/* 0868 */ bltz   $t3, .L858
/* 086C */ nop
.L870:
/* 0870 */ lw     $t4, 0x50($s1)
/* 0874 */ ctc1   $t9, $31
/* 0878 */ lb     $t6, 0xAD($s1)
/* 087C */ lhu    $t9, 0x34($s2)
/* 0880 */ lw     $t5, 0x2C($t4)
/* 0884 */ or     $t8, $t3, $zero
/* 0888 */ or     $t3, $t8, $zero
/* 088C */ andi   $t8, $t9, 0x1
/* 0890 */ addu   $t7, $t5, $t6
/* 0894 */ sll    $t4, $t8, 2
/* 0898 */ lb     $t1, 0x5A($t7)
/* 089C */ addu   $t5, $s2, $t4
/* 08A0 */ lw     $t6, 0xC($t5)
/* 08A4 */ lw     $at, GOT_D_80092A70($gp)
/* 08A8 */ sll    $t9, $t1, 6
/* 08AC */ addu   $v0, $t6, $t9
/* 08B0 */ lwc1   $f8, 0x30($v0)
/* 08B4 */ lwc1   $f16, 0x0($at)
/* 08B8 */ lw     $at, GOT_D_80092A74($gp)
/* 08BC */ lw     $t9, GOT_sqrtf($gp)
/* 08C0 */ add.s  $f18, $f8, $f16
/* 08C4 */ lwc1   $f6, 0x0($at)
/* 08C8 */ swc1   $f18, 0x48($sp)
/* 08CC */ lwc1   $f10, 0x34($v0)
/* 08D0 */ lwc1   $f18, 0x48($sp)
/* 08D4 */ swc1   $f10, 0x4C($sp)
/* 08D8 */ lwc1   $f4, 0x38($v0)
/* 08DC */ add.s  $f8, $f4, $f6
/* 08E0 */ lwc1   $f6, 0x4C($sp)
/* 08E4 */ swc1   $f8, 0x50($sp)
/* 08E8 */ lwc1   $f16, 0xC($s0)
/* 08EC */ sub.s  $f10, $f16, $f18
/* 08F0 */ lwc1   $f18, 0x50($sp)
/* 08F4 */ swc1   $f10, 0x48($sp)
/* 08F8 */ lwc1   $f4, 0x10($s0)
/* 08FC */ sub.s  $f8, $f4, $f6
/* 0900 */ lwc1   $f4, 0x48($sp)
/* 0904 */ swc1   $f8, 0x4C($sp)
/* 0908 */ lwc1   $f16, 0x14($s0)
/* 090C */ mul.s  $f6, $f4, $f4
/* 0910 */ lwc1   $f8, 0x4C($sp)
/* 0914 */ sub.s  $f10, $f16, $f18
/* 0918 */ sb     $t3, 0x61($sp)
/* 091C */ mul.s  $f16, $f8, $f8
/* 0920 */ sb     $t2, 0x62($sp)
/* 0924 */ swc1   $f10, 0x50($sp)
/* 0928 */ lwc1   $f10, 0x50($sp)
/* 092C */ sb     $t0, 0x63($sp)
/* 0930 */ sw     $v1, 0x54($sp)
/* 0934 */ mul.s  $f4, $f10, $f10
/* 0938 */ add.s  $f18, $f6, $f16
/* 093C */ jalr   $t9
/* 0940 */ add.s  $f12, $f4, $f18
/* 0944 */ lui    $at, 0x3F80
/* 0948 */ mtc1   $at, $f8
/* 094C */ lwc1   $f6, 0x48($sp)
/* 0950 */ lw     $v0, 0xBC($sp)
/* 0954 */ div.s  $f2, $f8, $f0
/* 0958 */ lw     $gp, 0x28($sp)
/* 095C */ lw     $v1, 0x54($sp)
/* 0960 */ lbu    $t0, 0x63($sp)
/* 0964 */ lbu    $t2, 0x62($sp)
/* 0968 */ lbu    $t3, 0x61($sp)
/* 096C */ lw     $at, GOT_ro($gp)
/* 0970 */ or     $a0, $s0, $zero
/* 0974 */ addiu  $v0, $v0, 0x1AC
/* 0978 */ mul.s  $f16, $f6, $f2
/* 097C */ swc1   $f16, 0x0($v0)
/* 0980 */ lwc1   $f10, 0x4C($sp)
/* 0984 */ lwc1   $f6, 0x0($v0)
/* 0988 */ mul.s  $f4, $f10, $f2
/* 098C */ neg.s  $f16, $f6
/* 0990 */ swc1   $f4, 0x4($v0)
/* 0994 */ lwc1   $f18, 0x50($sp)
/* 0998 */ mul.s  $f8, $f18, $f2
/* 099C */ swc1   $f8, 0x8($v0)
/* 09A0 */ swc1   $f16, 0x14($v1)
/* 09A4 */ lwc1   $f10, 0x4($v0)
/* 09A8 */ neg.s  $f4, $f10
/* 09AC */ swc1   $f4, 0x18($v1)
/* 09B0 */ lwc1   $f18, 0x8($v0)
/* 09B4 */ neg.s  $f8, $f18
/* 09B8 */ swc1   $f8, 0x1C($v1)
/* 09BC */ lwc1   $f6, 0xC($s0)
/* 09C0 */ swc1   $f6, 0x20($v1)
/* 09C4 */ lwc1   $f16, 0x10($s0)
/* 09C8 */ swc1   $f16, 0x24($v1)
/* 09CC */ lwc1   $f10, 0x14($s0)
/* 09D0 */ sb     $t0, 0x3C($v1)
/* 09D4 */ sb     $t2, 0x3D($v1)
/* 09D8 */ sb     $t3, 0x3E($v1)
/* 09DC */ swc1   $f10, 0x28($v1)
/* 09E0 */ lwc1   $f4, 0xC($s0)
/* 09E4 */ lwc1   $f18, 0x10($s0)
/* 09E8 */ lwc1   $f8, 0x14($s0)
/* 09EC */ swc1   $f4, 0x80($s0)
/* 09F0 */ swc1   $f18, 0x84($s0)
/* 09F4 */ swc1   $f8, 0x88($s0)
/* 09F8 */ lw     $t8, 0xBC($sp)
/* 09FC */ lbu    $t7, 0x36($s0)
/* 0A00 */ lh     $t4, 0x1BA($t8)
/* 0A04 */ sh     $zero, 0x2($s0)
/* 0A08 */ sh     $zero, 0x4($s0)
/* 0A0C */ sh     $t4, 0x0($s0)
/* 0A10 */ lwc1   $f6, %lo(ro_C)($at)
/* 0A14 */ addiu  $t6, $t7, 0x1
/* 0A18 */ addiu  $t7, $zero, 0xA0
/* 0A1C */ swc1   $f6, 0x8($s0)
/* 0A20 */ lbu    $t5, 0x37($s1)
/* 0A24 */ multu  $t5, $t6
/* 0A28 */ mflo   $t9
/* 0A2C */ sra    $t8, $t9, 8
/* 0A30 */ andi   $t4, $t8, 0xFF
/* 0A34 */ slti   $at, $t4, 0xA1
/* 0A38 */ bnez   $at, .LA44
/* 0A3C */ sb     $t8, 0x37($s0)
/* 0A40 */ sb     $t7, 0x37($s0)
.LA44:
/* 0A44 */ lbu    $t9, 0x41($sp)
/* 0A48 */ lui    $at, 0x3F80
/* 0A4C */ lbu    $t5, 0x43($sp)
/* 0A50 */ sb     $t9, 0x5B($sp)
/* 0A54 */ lw     $t9, GOT_objDrawModel($gp)
/* 0A58 */ lbu    $t6, 0x42($sp)
/* 0A5C */ mtc1   $at, $f16
/* 0A60 */ lw     $t8, 0xD0($sp)
/* 0A64 */ sb     $t0, 0x43($sp)
/* 0A68 */ sb     $t2, 0x42($sp)
/* 0A6C */ sb     $t3, 0x41($sp)
/* 0A70 */ lw     $a1, 0xC4($sp)
/* 0A74 */ lw     $a2, 0xC8($sp)
/* 0A78 */ lw     $a3, 0xCC($sp)
/* 0A7C */ sb     $t5, 0x5D($sp)
/* 0A80 */ sb     $t6, 0x5C($sp)
/* 0A84 */ sw     $t8, 0x10($sp)
/* 0A88 */ jalr   $t9
/* 0A8C */ swc1   $f16, 0x14($sp)
/* 0A90 */ lbu    $t4, 0x5D($sp)
/* 0A94 */ lbu    $t7, 0x5C($sp)
/* 0A98 */ lbu    $t5, 0x5B($sp)
/* 0A9C */ sb     $t4, 0x43($sp)
/* 0AA0 */ sb     $t7, 0x42($sp)
/* 0AA4 */ sb     $t5, 0x41($sp)
/* 0AA8 */ lb     $t9, 0xAD($s0)
/* 0AAC */ lw     $t6, 0x7C($s0)
/* 0AB0 */ lw     $gp, 0x28($sp)
/* 0AB4 */ sll    $t8, $t9, 2
/* 0AB8 */ addu   $t4, $t6, $t8
/* 0ABC */ lw     $v0, 0x0($t4)
/* 0AC0 */ lhu    $t7, 0x34($v0)
/* 0AC4 */ andi   $t5, $t7, 0xFFF7
/* 0AC8 */ sh     $t5, 0x34($v0)
.LACC:
/* 0ACC */ lw     $t9, 0xCC($sp)
/* 0AD0 */ lw     $t6, 0xD0($sp)
/* 0AD4 */ or     $a0, $s1, $zero
/* 0AD8 */ sw     $t9, 0x10($sp)
/* 0ADC */ lw     $t9, GOT_text($gp)
/* 0AE0 */ or     $a1, $s2, $zero
/* 0AE4 */ lw     $a2, 0xC4($sp)
/* 0AE8 */ addiu  $t9, $t9, %lo(RobotPatrol_drawBeam)
/* 0AEC */ lw     $a3, 0xC8($sp)
/* 0AF0 */ jalr   $t9
/* 0AF4 */ sw     $t6, 0x14($sp)
/* 0AF8 */ lw     $gp, 0x28($sp)
/* 0AFC */ lw     $ra, 0x2C($sp)
/* 0B00 */ lw     $s0, 0x1C($sp)
/* 0B04 */ lw     $s1, 0x20($sp)
/* 0B08 */ lw     $s2, 0x24($sp)
/* 0B0C */ jr     $ra
/* 0B10 */ addiu  $sp, $sp, 0xC0

# export 4
glabel RobotPatrol_free
/* 0B14 */ lui    $gp, 0x0
/* 0B18 */ ori    $gp, $gp, 0x0
/* 0B1C */ nop
/* 0B20 */ addiu  $sp, $sp, -0x28
/* 0B24 */ sw     $ra, 0x1C($sp)
/* 0B28 */ sw     $gp, 0x18($sp)
/* 0B2C */ sw     $a0, 0x28($sp)
/* 0B30 */ sw     $a1, 0x2C($sp)
/* 0B34 */ lw     $t9, GOT_objFreeObjectType($gp)
/* 0B38 */ lw     $a0, 0x28($sp)
/* 0B3C */ addiu  $a1, $zero, 0x4
/* 0B40 */ jalr   $t9
/* 0B44 */ nop
/* 0B48 */ lw     $gp, 0x18($sp)
/* 0B4C */ lw     $t6, 0x28($sp)
/* 0B50 */ lw     $t9, GOT_voxPathFree($gp)
/* 0B54 */ lw     $a1, 0xB8($t6)
/* 0B58 */ addiu  $a0, $a1, 0x24
/* 0B5C */ jalr   $t9
/* 0B60 */ sw     $a1, 0x24($sp)
/* 0B64 */ lw     $gp, 0x18($sp)
/* 0B68 */ lw     $a0, 0x28($sp)
/* 0B6C */ lw     $t7, GOT_gDLL_expgfx($gp)
/* 0B70 */ lw     $t7, 0x0($t7)
/* 0B74 */ lw     $t8, 0x0($t7)
/* 0B78 */ lw     $t9, 0x18($t8)  # gDLL_expgfx[5]
/* 0B7C */ jalr   $t9
/* 0B80 */ nop
/* 0B84 */ lw     $gp, 0x18($sp)
/* 0B88 */ lw     $a1, 0x24($sp)
/* 0B8C */ lw     $a0, 0x28($sp)
/* 0B90 */ lw     $t9, GOT_text($gp)
/* 0B94 */ lw     $a3, 0x2C($sp)
/* 0B98 */ addiu  $a2, $a1, 0x1A4
/* 0B9C */ addiu  $t9, $t9, %lo(RobotPatrol_removeLight)
/* 0BA0 */ jalr   $t9
/* 0BA4 */ nop
/* 0BA8 */ lw     $gp, 0x18($sp)
/* 0BAC */ lw     $ra, 0x1C($sp)
/* 0BB0 */ addiu  $sp, $sp, 0x28
/* 0BB4 */ jr     $ra
/* 0BB8 */ nop

# export 5
glabel RobotPatrol_getModelFlags
/* 0BBC */ sw     $a0, 0x0($sp)
/* 0BC0 */ addiu  $v0, $zero, 0x9
/* 0BC4 */ jr     $ra
/* 0BC8 */ nop

# export 6
glabel RobotPatrol_getStateSize
/* 0BCC */ sw     $a0, 0x0($sp)
/* 0BD0 */ sw     $a1, 0x4($sp)
/* 0BD4 */ addiu  $v0, $zero, 0x1CC
/* 0BD8 */ jr     $ra
/* 0BDC */ nop

# patrols by the controller's route points; if it sees the player chases and shoots
glabel RobotPatrol_updateState
/* 0BE0 */ lui    $gp, 0x0
/* 0BE4 */ ori    $gp, $gp, 0x0
/* 0BE8 */ nop
/* 0BEC */ addiu  $sp, $sp, -0x78
/* 0BF0 */ sw     $s1, 0x2C($sp)
/* 0BF4 */ sw     $s0, 0x28($sp)
/* 0BF8 */ or     $s0, $a1, $zero
/* 0BFC */ or     $s1, $a0, $zero
/* 0C00 */ sw     $ra, 0x34($sp)
/* 0C04 */ sw     $gp, 0x30($sp)
/* 0C08 */ sw     $a2, 0x80($sp)
/* 0C0C */ sw     $a3, 0x84($sp)
/* 0C10 */ lw     $t9, GOT_objPopMessage($gp)
/* 0C14 */ lw     $t6, 0xB8($s1)
/* 0C18 */ sw     $zero, 0x68($sp)
/* 0C1C */ or     $a0, $s1, $zero
/* 0C20 */ addiu  $a1, $sp, 0x74
/* 0C24 */ addiu  $a2, $sp, 0x70
/* 0C28 */ addiu  $a3, $sp, 0x68
/* 0C2C */ jalr   $t9
/* 0C30 */ sw     $t6, 0x64($sp)
/* 0C34 */ beqz   $v0, .LCBC
/* 0C38 */ lw     $gp, 0x30($sp)
.LC3C:
/* 0C3C */ lw     $v0, 0x74($sp)
/* 0C40 */ lui    $at, 0xF
/* 0C44 */ ori    $at, $at, 0x2
/* 0C48 */ beq    $v0, $at, .LC64
/* 0C4C */ lui    $at, 0xF
/* 0C50 */ ori    $at, $at, 0x3
/* 0C54 */ bne    $v0, $at, .LC9C
/* 0C58 */ lw     $t7, 0x70($sp)
/* 0C5C */ b      .LC9C
/* 0C60 */ sw     $t7, 0x74($s0)
.LC64:
/* 0C64 */ lw     $t8, 0x4($s0)
/* 0C68 */ lui    $at, 0x447A
/* 0C6C */ mtc1   $at, $f4
/* 0C70 */ sw     $t8, 0x8($s0)
/* 0C74 */ lw     $t9, 0x68($sp)
/* 0C78 */ sb     $zero, 0x1D($s0)
/* 0C7C */ swc1   $f4, 0x14($s0)
/* 0C80 */ sw     $t9, 0x4($s0)
/* 0C84 */ lw     $t9, GOT_bzero($gp)
/* 0C88 */ lw     $a0, 0x80($sp)
/* 0C8C */ addiu  $a1, $zero, 0xC
/* 0C90 */ jalr   $t9
/* 0C94 */ addiu  $a0, $a0, 0x3C
/* 0C98 */ lw     $gp, 0x30($sp)
.LC9C:
/* 0C9C */ lw     $t9, GOT_objPopMessage($gp)
/* 0CA0 */ or     $a0, $s1, $zero
/* 0CA4 */ addiu  $a1, $sp, 0x74
/* 0CA8 */ addiu  $a2, $sp, 0x70
/* 0CAC */ jalr   $t9
/* 0CB0 */ addiu  $a3, $sp, 0x68
/* 0CB4 */ bnez   $v0, .LC3C
/* 0CB8 */ lw     $gp, 0x30($sp)
.LCBC:
/* 0CBC */ lw     $t9, GOT_objGetPlayer($gp)
/* 0CC0 */ jalr   $t9
/* 0CC4 */ nop
/* 0CC8 */ sw     $v0, 0x6C($sp)
/* 0CCC */ lwc1   $f8, 0xC($v0)
/* 0CD0 */ lwc1   $f6, 0xC($s1)
/* 0CD4 */ lw     $gp, 0x30($sp)
/* 0CD8 */ sub.s  $f10, $f6, $f8
/* 0CDC */ lw     $t9, GOT_sqrtf($gp)
/* 0CE0 */ swc1   $f10, 0x54($sp)
/* 0CE4 */ lwc1   $f18, 0x10($v0)
/* 0CE8 */ lwc1   $f16, 0x10($s1)
/* 0CEC */ sub.s  $f4, $f16, $f18
/* 0CF0 */ lwc1   $f16, 0x54($sp)
/* 0CF4 */ swc1   $f4, 0x58($sp)
/* 0CF8 */ lwc1   $f8, 0x14($v0)
/* 0CFC */ lwc1   $f6, 0x14($s1)
/* 0D00 */ mul.s  $f18, $f16, $f16
/* 0D04 */ lwc1   $f4, 0x58($sp)
/* 0D08 */ sub.s  $f10, $f6, $f8
/* 0D0C */ mul.s  $f6, $f4, $f4
/* 0D10 */ swc1   $f10, 0x5C($sp)
/* 0D14 */ lwc1   $f10, 0x5C($sp)
/* 0D18 */ mul.s  $f16, $f10, $f10
/* 0D1C */ add.s  $f8, $f18, $f6
/* 0D20 */ jalr   $t9
/* 0D24 */ add.s  $f12, $f16, $f8
/* 0D28 */ lw     $gp, 0x30($sp)
/* 0D2C */ lw     $a0, 0x6C($sp)
/* 0D30 */ swc1   $f0, 0x60($sp)
/* 0D34 */ lw     $t9, GOT_voxWorldToCell($gp)
/* 0D38 */ addiu  $a1, $sp, 0x4C
/* 0D3C */ addiu  $a0, $a0, 0xC
/* 0D40 */ jalr   $t9
/* 0D44 */ nop
/* 0D48 */ lw     $gp, 0x30($sp)
/* 0D4C */ lh     $t0, 0x4E($sp)
/* 0D50 */ addiu  $a0, $s1, 0xC
/* 0D54 */ lw     $t9, GOT_voxWorldToCell($gp)
/* 0D58 */ addiu  $t1, $t0, 0x2
/* 0D5C */ sh     $t1, 0x4E($sp)
/* 0D60 */ sw     $a0, 0x3C($sp)
/* 0D64 */ jalr   $t9
/* 0D68 */ addiu  $a1, $sp, 0x44
/* 0D6C */ lw     $gp, 0x30($sp)
/* 0D70 */ addiu  $a0, $sp, 0x4C
/* 0D74 */ addiu  $a1, $sp, 0x44
/* 0D78 */ lw     $t9, GOT_voxLineOfSight($gp)
/* 0D7C */ or     $a2, $zero, $zero
/* 0D80 */ or     $a3, $zero, $zero
/* 0D84 */ jalr   $t9
/* 0D88 */ sw     $zero, 0x10($sp)
/* 0D8C */ lbu    $v1, 0x1F($s0)
/* 0D90 */ lw     $gp, 0x30($sp)
/* 0D94 */ sb     $v0, 0x21($s0)
/* 0D98 */ beqz   $v1, .LF9C
/* 0D9C */ addiu  $at, $zero, 0x2
/* 0DA0 */ bne    $v1, $at, .LF9C
/* 0DA4 */ nop
/* 0DA8 */ lbu    $v1, 0x20($s0)
/* 0DAC */ addiu  $at, $zero, 0x1
/* 0DB0 */ lw     $a0, 0x64($sp)
/* 0DB4 */ beqz   $v1, .LDD8
/* 0DB8 */ nop
/* 0DBC */ beq    $v1, $at, .LE48
/* 0DC0 */ or     $a0, $s1, $zero
/* 0DC4 */ addiu  $at, $zero, 0x2
/* 0DC8 */ beq    $v1, $at, .LED8
/* 0DCC */ or     $a0, $s1, $zero
/* 0DD0 */ b      .L10E8
/* 0DD4 */ lw     $ra, 0x34($sp)
.LDD8:
/* 0DD8 */ lw     $t9, GOT_text($gp)
/* 0DDC */ addiu  $a0, $a0, 0x150
/* 0DE0 */ addiu  $a1, $zero, 0x2
/* 0DE4 */ addiu  $t9, $t9, %lo(RobotPatrol_setGunTarget)
/* 0DE8 */ jalr   $t9
/* 0DEC */ lw     $a2, 0x6C($sp)
/* 0DF0 */ lw     $gp, 0x30($sp)
/* 0DF4 */ or     $a0, $s1, $zero
/* 0DF8 */ lw     $a1, 0x80($sp)
/* 0DFC */ lw     $t9, GOT_text($gp)
/* 0E00 */ or     $a2, $s0, $zero
/* 0E04 */ or     $a3, $zero, $zero
/* 0E08 */ addiu  $t9, $t9, %lo(RobotPatrol_steer)
/* 0E0C */ jalr   $t9
/* 0E10 */ nop
/* 0E14 */ beqz   $v0, .L10E4
/* 0E18 */ lw     $gp, 0x30($sp)
/* 0E1C */ lw     $t9, GOT_bcopy($gp)
/* 0E20 */ addiu  $a0, $s0, 0x4C
/* 0E24 */ addiu  $a1, $s0, 0x58
/* 0E28 */ jalr   $t9
/* 0E2C */ addiu  $a2, $zero, 0xC
/* 0E30 */ lw     $gp, 0x30($sp)
/* 0E34 */ addiu  $t2, $zero, 0x1
/* 0E38 */ addiu  $t3, $zero, 0x12C
/* 0E3C */ sb     $t2, 0x20($s0)
/* 0E40 */ b      .L10E4
/* 0E44 */ sh     $t3, 0x18($s0)
.LE48:
/* 0E48 */ lw     $t9, GOT_text($gp)
/* 0E4C */ lw     $a1, 0x80($sp)
/* 0E50 */ or     $a2, $s0, $zero
/* 0E54 */ addiu  $t9, $t9, %lo(RobotPatrol_steer)
/* 0E58 */ jalr   $t9
/* 0E5C */ addiu  $a3, $zero, 0x1
/* 0E60 */ lui    $at, 0x4396
/* 0E64 */ mtc1   $at, $f18
/* 0E68 */ lwc1   $f4, 0x60($sp)
/* 0E6C */ lw     $gp, 0x30($sp)
/* 0E70 */ sw     $v0, 0x68($sp)
/* 0E74 */ c.lt.s $f4, $f18
/* 0E78 */ nop
/* 0E7C */ bc1f   .LEA8
/* 0E80 */ nop
/* 0E84 */ lbu    $t4, 0x21($s0)
/* 0E88 */ addiu  $t5, $zero, 0x2
/* 0E8C */ addiu  $t6, $zero, 0x12C
/* 0E90 */ beqz   $t4, .LEA8
/* 0E94 */ nop
/* 0E98 */ sb     $t5, 0x20($s0)
/* 0E9C */ sh     $t6, 0x18($s0)
/* 0EA0 */ b      .L10E4
/* 0EA4 */ sh     $zero, 0x1A($s0)
.LEA8:
/* 0EA8 */ lw     $t8, GOT_D_8008C950($gp)
/* 0EAC */ lh     $t7, 0x18($s0)
/* 0EB0 */ lbu    $t8, 0x0($t8)
/* 0EB4 */ subu   $t9, $t7, $t8
/* 0EB8 */ sh     $t9, 0x18($s0)
/* 0EBC */ lh     $t0, 0x18($s0)
/* 0EC0 */ bgezl  $t0, .L10E8
/* 0EC4 */ lw     $ra, 0x34($sp)
/* 0EC8 */ sb     $zero, 0x1E($s0)
/* 0ECC */ sb     $zero, 0x1F($s0)
/* 0ED0 */ b      .L10E4
/* 0ED4 */ sb     $zero, 0x20($s0)
.LED8:
/* 0ED8 */ lw     $t9, GOT_text($gp)
/* 0EDC */ lw     $a1, 0x80($sp)
/* 0EE0 */ or     $a2, $s0, $zero
/* 0EE4 */ addiu  $t9, $t9, %lo(RobotPatrol_steer)
/* 0EE8 */ jalr   $t9
/* 0EEC */ addiu  $a3, $zero, 0x1
/* 0EF0 */ lui    $at, 0x4396
/* 0EF4 */ mtc1   $at, $f6
/* 0EF8 */ lwc1   $f10, 0x60($sp)
/* 0EFC */ lw     $gp, 0x30($sp)
/* 0F00 */ sw     $v0, 0x68($sp)
/* 0F04 */ c.lt.s $f6, $f10
/* 0F08 */ addiu  $t2, $zero, 0x1
/* 0F0C */ bc1tl  .LF24
/* 0F10 */ sb     $t2, 0x20($s0)
/* 0F14 */ lbu    $t1, 0x21($s0)
/* 0F18 */ bnez   $t1, .LF24
/* 0F1C */ nop
/* 0F20 */ sb     $t2, 0x20($s0)
.LF24:
/* 0F24 */ lw     $t4, GOT_D_8008C950($gp)
/* 0F28 */ lh     $t3, 0x1A($s0)
/* 0F2C */ lbu    $t4, 0x0($t4)
/* 0F30 */ subu   $t5, $t3, $t4
/* 0F34 */ sh     $t5, 0x1A($s0)
/* 0F38 */ lh     $v0, 0x1A($s0)
/* 0F3C */ bgez   $v0, .LF4C
/* 0F40 */ nop
/* 0F44 */ sh     $zero, 0x1A($s0)
/* 0F48 */ lh     $v0, 0x1A($s0)
.LF4C:
/* 0F4C */ bnel   $v0, $zero, .L10E8
/* 0F50 */ lw     $ra, 0x34($sp)
/* 0F54 */ lbu    $t6, 0x21($s0)
/* 0F58 */ lw     $a0, 0x6C($sp)
/* 0F5C */ beql   $t6, $zero, .LF94
/* 0F60 */ addiu  $t2, $zero, 0x96
/* 0F64 */ lw     $t7, 0x68($a0)
/* 0F68 */ addiu  $a1, $zero, 0x9
/* 0F6C */ lw     $t8, 0x0($t7)
/* 0F70 */ lw     $t9, 0x10C($t8)
/* 0F74 */ jalr   $t9
/* 0F78 */ nop
/* 0F7C */ bnez   $v0, .LF90
/* 0F80 */ lw     $gp, 0x30($sp)
/* 0F84 */ lw     $t1, 0x64($sp)
/* 0F88 */ addiu  $t0, $zero, 0x3
/* 0F8C */ sb     $t0, 0x1A0($t1)
.LF90:
/* 0F90 */ addiu  $t2, $zero, 0x96
.LF94:
/* 0F94 */ b      .L10E4
/* 0F98 */ sh     $t2, 0x1A($s0)
.LF9C:
/* 0F9C */ lw     $at, GOT_ro($gp)
/* 0FA0 */ lw     $t3, 0x64($sp)
/* 0FA4 */ lwc1   $f16, %lo(ro_10)($at)
/* 0FA8 */ addiu  $at, $zero, -0x1
/* 0FAC */ swc1   $f16, 0x194($t3)
/* 0FB0 */ lw     $t4, 0x4($s0)
/* 0FB4 */ beq    $t4, $at, .L103C
/* 0FB8 */ nop
/* 0FBC */ lw     $t9, GOT_text($gp)
/* 0FC0 */ or     $a0, $s1, $zero
/* 0FC4 */ or     $a1, $s0, $zero
/* 0FC8 */ addiu  $t9, $t9, %lo(RobotPatrol_flyToRoutePoint)
/* 0FCC */ jalr   $t9
/* 0FD0 */ lw     $a2, 0x80($sp)
/* 0FD4 */ lbu    $v0, 0x1D($s0)
/* 0FD8 */ lw     $gp, 0x30($sp)
/* 0FDC */ lui    $at, 0x4040
/* 0FE0 */ blez   $v0, .LFF0
/* 0FE4 */ addiu  $t5, $v0, -0x1
/* 0FE8 */ sb     $t5, 0x1D($s0)
/* 0FEC */ andi   $v0, $t5, 0xFF
.LFF0:
/* 0FF0 */ bnez   $v0, .L103C
/* 0FF4 */ nop
/* 0FF8 */ lwc1   $f8, 0x14($s0)
/* 0FFC */ mtc1   $at, $f4
/* 1000 */ lui    $a1, 0xF
/* 1004 */ ori    $a1, $a1, 0x1
/* 1008 */ c.lt.s $f8, $f4
/* 100C */ nop
/* 1010 */ bc1f   .L103C
/* 1014 */ nop
/* 1018 */ lw     $a3, 0x4($s0)
/* 101C */ lw     $t9, GOT_objSendMessage($gp)
/* 1020 */ or     $a2, $s1, $zero
/* 1024 */ sw     $a3, 0x68($sp)
/* 1028 */ jalr   $t9
/* 102C */ lw     $a0, 0x74($s0)
/* 1030 */ lw     $gp, 0x30($sp)
/* 1034 */ addiu  $t7, $zero, 0x78
/* 1038 */ sb     $t7, 0x1D($s0)
.L103C:
/* 103C */ lw     $t9, GOT_text($gp)
/* 1040 */ or     $a0, $s1, $zero
/* 1044 */ or     $a1, $s0, $zero
/* 1048 */ addiu  $t9, $t9, %lo(RobotPatrol_lookForPlayer)
/* 104C */ jalr   $t9
/* 1050 */ nop
/* 1054 */ lbu    $t8, 0x1E($s0)
/* 1058 */ addiu  $at, $zero, 0x2
/* 105C */ lw     $gp, 0x30($sp)
/* 1060 */ bnel   $t8, $at, .L10E8
/* 1064 */ lw     $ra, 0x34($sp)
/* 1068 */ lw     $t9, GOT_gDLL_amsfx($gp)
/* 106C */ sw     $zero, 0x10($sp)
/* 1070 */ sw     $zero, 0x14($sp)
/* 1074 */ lw     $t9, 0x0($t9)
/* 1078 */ sw     $zero, 0x18($sp)
/* 107C */ or     $a0, $s1, $zero
/* 1080 */ lw     $t0, 0x0($t9)
/* 1084 */ addiu  $a1, $zero, 0x112
/* 1088 */ addiu  $a2, $zero, 0x7F
/* 108C */ lw     $t9, 0xC($t0)  # gDLL_amsfx[2]
/* 1090 */ or     $a3, $zero, $zero
/* 1094 */ jalr   $t9
/* 1098 */ nop
/* 109C */ lw     $gp, 0x30($sp)
/* 10A0 */ lw     $v1, 0x64($sp)
/* 10A4 */ mtc1   $zero, $f6
/* 10A8 */ lw     $at, GOT_ro($gp)
/* 10AC */ addiu  $a1, $s0, 0x4C
/* 10B0 */ addiu  $a2, $zero, 0xC
/* 10B4 */ lwc1   $f18, %lo(ro_14)($at)
/* 10B8 */ sb     $zero, 0x1C0($v1)
/* 10BC */ swc1   $f6, 0x1A4($v1)
/* 10C0 */ swc1   $f18, 0x194($v1)
/* 10C4 */ lw     $t9, GOT_bcopy($gp)
/* 10C8 */ lw     $a0, 0x3C($sp)
/* 10CC */ jalr   $t9
/* 10D0 */ nop
/* 10D4 */ lw     $gp, 0x30($sp)
/* 10D8 */ addiu  $t1, $zero, 0x2
/* 10DC */ sb     $t1, 0x1F($s0)
/* 10E0 */ sb     $zero, 0x20($s0)
.L10E4:
/* 10E4 */ lw     $ra, 0x34($sp)
.L10E8:
/* 10E8 */ lw     $s0, 0x28($sp)
/* 10EC */ lw     $s1, 0x2C($sp)
/* 10F0 */ jr     $ra
/* 10F4 */ addiu  $sp, $sp, 0x78

# in the light cone, near and in sight: state 2
glabel RobotPatrol_lookForPlayer
/* 10F8 */ lui    $gp, 0x0
/* 10FC */ ori    $gp, $gp, 0x0
/* 1100 */ nop
/* 1104 */ addiu  $sp, $sp, -0x80
/* 1108 */ sw     $s1, 0x1C($sp)
/* 110C */ or     $s1, $a1, $zero
/* 1110 */ sw     $ra, 0x24($sp)
/* 1114 */ sw     $gp, 0x20($sp)
/* 1118 */ sw     $s0, 0x18($sp)
/* 111C */ lw     $t9, GOT_objGetPlayer($gp)
/* 1120 */ sw     $a0, 0x80($sp)
/* 1124 */ jalr   $t9
/* 1128 */ nop
/* 112C */ lbu    $t6, 0x1E($s1)
/* 1130 */ lw     $gp, 0x20($sp)
/* 1134 */ lw     $a0, 0x80($sp)
/* 1138 */ addiu  $at, $zero, 0x2
/* 113C */ or     $s0, $v0, $zero
/* 1140 */ beq    $t6, $at, .L131C
/* 1144 */ sw     $v0, 0x78($s1)
/* 1148 */ lw     $t7, 0xB8($a0)
/* 114C */ lw     $t9, GOT_sqrtf($gp)
/* 1150 */ sw     $t7, 0x58($sp)
/* 1154 */ lwc1   $f6, 0xC($a0)
/* 1158 */ lwc1   $f4, 0xC($v0)
/* 115C */ sub.s  $f8, $f4, $f6
/* 1160 */ swc1   $f8, 0x70($sp)
/* 1164 */ lwc1   $f16, 0x10($a0)
/* 1168 */ lwc1   $f10, 0x10($v0)
/* 116C */ sub.s  $f18, $f10, $f16
/* 1170 */ lwc1   $f10, 0x70($sp)
/* 1174 */ swc1   $f18, 0x74($sp)
/* 1178 */ lwc1   $f6, 0x14($a0)
/* 117C */ lwc1   $f4, 0x14($v0)
/* 1180 */ mul.s  $f16, $f10, $f10
/* 1184 */ lwc1   $f18, 0x74($sp)
/* 1188 */ sub.s  $f8, $f4, $f6
/* 118C */ mul.s  $f4, $f18, $f18
/* 1190 */ swc1   $f8, 0x78($sp)
/* 1194 */ lwc1   $f8, 0x78($sp)
/* 1198 */ mul.s  $f10, $f8, $f8
/* 119C */ add.s  $f6, $f16, $f4
/* 11A0 */ jalr   $t9
/* 11A4 */ add.s  $f12, $f10, $f6
/* 11A8 */ lui    $at, 0x4316
/* 11AC */ mtc1   $at, $f18
/* 11B0 */ lw     $gp, 0x20($sp)
/* 11B4 */ c.lt.s $f0, $f18
/* 11B8 */ nop
/* 11BC */ bc1fl  .L1320
/* 11C0 */ lw     $ra, 0x24($sp)
/* 11C4 */ lbu    $t8, 0x21($s1)
/* 11C8 */ lw     $v0, 0x58($sp)
/* 11CC */ beql   $t8, $zero, .L12C8
/* 11D0 */ lbu    $t7, 0x1E($s1)
/* 11D4 */ lw     $t9, 0x1A8($v0)
/* 11D8 */ lwc1   $f16, 0xC($s0)
/* 11DC */ addiu  $v0, $v0, 0x1A4
/* 11E0 */ lwc1   $f4, 0xC($t9)
/* 11E4 */ lw     $t9, GOT_sqrtf($gp)
/* 11E8 */ sub.s  $f8, $f16, $f4
/* 11EC */ swc1   $f8, 0x64($sp)
/* 11F0 */ lw     $t0, 0x4($v0)
/* 11F4 */ lwc1   $f10, 0x10($s0)
/* 11F8 */ lwc1   $f6, 0x10($t0)
/* 11FC */ sub.s  $f18, $f10, $f6
/* 1200 */ swc1   $f18, 0x68($sp)
/* 1204 */ lw     $t1, 0x4($v0)
/* 1208 */ lwc1   $f16, 0x14($s0)
/* 120C */ lwc1   $f4, 0x14($t1)
/* 1210 */ sub.s  $f8, $f16, $f4
/* 1214 */ swc1   $f8, 0x6C($sp)
/* 1218 */ lwc1   $f0, 0x8($v0)
/* 121C */ lwc1   $f2, 0x10($v0)
/* 1220 */ sw     $v0, 0x34($sp)
/* 1224 */ mul.s  $f10, $f0, $f0
/* 1228 */ nop
/* 122C */ mul.s  $f6, $f2, $f2
/* 1230 */ jalr   $t9
/* 1234 */ add.s  $f12, $f10, $f6
/* 1238 */ lw     $v0, 0x34($sp)
/* 123C */ lw     $gp, 0x20($sp)
/* 1240 */ mov.s  $f14, $f0
/* 1244 */ lw     $t2, 0x4($v0)
/* 1248 */ lw     $t9, GOT_arctan2f($gp)
/* 124C */ lh     $t3, 0x0($t2)
/* 1250 */ negu   $t4, $t3
/* 1254 */ sh     $t4, 0x3C($sp)
/* 1258 */ jalr   $t9
/* 125C */ lwc1   $f12, 0xC($v0)
/* 1260 */ lw     $gp, 0x20($sp)
/* 1264 */ negu   $t5, $v0
/* 1268 */ sh     $t5, 0x3E($sp)
/* 126C */ lw     $t9, GOT_vec3fRotateYpr($gp)
/* 1270 */ sh     $zero, 0x40($sp)
/* 1274 */ addiu  $a0, $sp, 0x3C
/* 1278 */ jalr   $t9
/* 127C */ addiu  $a1, $sp, 0x64
/* 1280 */ lwc1   $f0, 0x64($sp)
/* 1284 */ lwc1   $f2, 0x68($sp)
/* 1288 */ lw     $gp, 0x20($sp)
/* 128C */ mul.s  $f18, $f0, $f0
/* 1290 */ lw     $t9, GOT_sqrtf($gp)
/* 1294 */ mul.s  $f16, $f2, $f2
/* 1298 */ jalr   $t9
/* 129C */ add.s  $f12, $f18, $f16
/* 12A0 */ lui    $at, 0x4220
/* 12A4 */ mtc1   $at, $f4
/* 12A8 */ lw     $gp, 0x20($sp)
/* 12AC */ addiu  $t6, $zero, 0x2
/* 12B0 */ c.le.s $f0, $f4
/* 12B4 */ nop
/* 12B8 */ bc1fl  .L12C8
/* 12BC */ lbu    $t7, 0x1E($s1)
/* 12C0 */ sb     $t6, 0x1E($s1)
/* 12C4 */ lbu    $t7, 0x1E($s1)
.L12C8:
/* 12C8 */ addiu  $at, $zero, 0x2
/* 12CC */ beql   $t7, $at, .L1320
/* 12D0 */ lw     $ra, 0x24($sp)
/* 12D4 */ lw     $t8, 0x68($s0)
/* 12D8 */ or     $a0, $s0, $zero
/* 12DC */ addiu  $a1, $zero, 0x2
/* 12E0 */ lw     $t9, 0x0($t8)
/* 12E4 */ lw     $t9, 0x10C($t9)
/* 12E8 */ jalr   $t9
/* 12EC */ nop
/* 12F0 */ addiu  $at, $zero, 0x3
/* 12F4 */ beq    $v0, $at, .L1310
/* 12F8 */ lw     $gp, 0x20($sp)
/* 12FC */ addiu  $at, $zero, 0x4
/* 1300 */ beql   $v0, $at, .L1314
/* 1304 */ addiu  $t0, $zero, 0x2
/* 1308 */ b      .L131C
/* 130C */ sb     $zero, 0x1E($s1)
.L1310:
/* 1310 */ addiu  $t0, $zero, 0x2
.L1314:
/* 1314 */ sb     $t0, 0x1E($s1)
/* 1318 */ sw     $s0, 0x78($s1)
.L131C:
/* 131C */ lw     $ra, 0x24($sp)
.L1320:
/* 1320 */ lw     $s0, 0x18($sp)
/* 1324 */ lw     $s1, 0x1C($sp)
/* 1328 */ jr     $ra
/* 132C */ addiu  $sp, $sp, 0x80

# mass, thrust and float height
glabel RobotPatrol_initMovement
/* 1330 */ lui    $gp, 0x0
/* 1334 */ ori    $gp, $gp, 0x0
/* 1338 */ nop
/* 133C */ lui    $at, 0x4248
/* 1340 */ mtc1   $at, $f2
/* 1344 */ lui    $at, 0x3F80
/* 1348 */ mtc1   $at, $f12
/* 134C */ lui    $at, 0x3F00
/* 1350 */ mtc1   $at, $f14
/* 1354 */ sw     $a1, 0x4($sp)
/* 1358 */ mul.s  $f6, $f2, $f14
/* 135C */ lui    $at, 0x40E0
/* 1360 */ mtc1   $at, $f10
/* 1364 */ swc1   $f2, 0x6C($a2)
/* 1368 */ lui    $at, 0x4000
/* 136C */ swc1   $f10, 0x70($a2)
/* 1370 */ div.s  $f4, $f12, $f2
/* 1374 */ mul.s  $f0, $f6, $f14
/* 1378 */ swc1   $f0, 0x78($a2)
/* 137C */ div.s  $f8, $f12, $f0
/* 1380 */ swc1   $f4, 0x7C($a2)
/* 1384 */ mtc1   $at, $f4
/* 1388 */ swc1   $f8, 0x80($a2)
/* 138C */ lwc1   $f16, 0x10($a0)
/* 1390 */ sh     $zero, 0x8C($a2)
/* 1394 */ swc1   $f4, 0x88($a2)
/* 1398 */ add.s  $f18, $f16, $f2
/* 139C */ swc1   $f18, 0x84($a2)
/* 13A0 */ jr     $ra
/* 13A4 */ nop

# forces of drag and thrust, then new speed
glabel RobotPatrol_updateMovement
/* 13A8 */ lui    $gp, 0x0
/* 13AC */ ori    $gp, $gp, 0x0
/* 13B0 */ nop
/* 13B4 */ addiu  $sp, $sp, -0x20
/* 13B8 */ mtc1   $zero, $f12
/* 13BC */ sw     $ra, 0x1C($sp)
/* 13C0 */ sw     $gp, 0x18($sp)
/* 13C4 */ lw     $at, GOT_D_8008C958($gp)
/* 13C8 */ lwc1   $f10, 0x70($a2)
/* 13CC */ lwc1   $f0, 0x44($a2)
/* 13D0 */ lwc1   $f4, 0x0($at)
/* 13D4 */ lui    $at, 0x4270
/* 13D8 */ mtc1   $at, $f6
/* 13DC */ lw     $at, GOT_ro($gp)
/* 13E0 */ swc1   $f12, 0x24($a2)
/* 13E4 */ div.s  $f8, $f4, $f6
/* 13E8 */ swc1   $f12, 0x28($a2)
/* 13EC */ swc1   $f12, 0x2C($a2)
/* 13F0 */ lwc1   $f16, 0x3C($a2)
/* 13F4 */ lwc1   $f2, 0x40($a2)
/* 13F8 */ addiu  $a3, $a1, 0x7C
/* 13FC */ c.lt.s $f12, $f16
/* 1400 */ swc1   $f8, 0x74($a2)
/* 1404 */ lwc1   $f18, %lo(ro_18)($at)
/* 1408 */ mul.s  $f14, $f10, $f18
/* 140C */ nop
/* 1410 */ mul.s  $f4, $f0, $f0
/* 1414 */ nop
/* 1418 */ mul.s  $f6, $f16, $f16
/* 141C */ swc1   $f4, 0x38($a2)
/* 1420 */ lwc1   $f4, 0x38($a2)
/* 1424 */ mul.s  $f8, $f6, $f14
/* 1428 */ nop
/* 142C */ mul.s  $f10, $f2, $f2
/* 1430 */ swc1   $f8, 0x30($a2)
/* 1434 */ mul.s  $f18, $f10, $f14
/* 1438 */ nop
/* 143C */ mul.s  $f6, $f4, $f14
/* 1440 */ swc1   $f18, 0x34($a2)
/* 1444 */ bc1f   .L1458
/* 1448 */ swc1   $f6, 0x38($a2)
/* 144C */ lwc1   $f8, 0x30($a2)
/* 1450 */ neg.s  $f10, $f8
/* 1454 */ swc1   $f10, 0x30($a2)
.L1458:
/* 1458 */ lwc1   $f18, 0x40($a2)
/* 145C */ c.lt.s $f12, $f18
/* 1460 */ nop
/* 1464 */ bc1fl  .L147C
/* 1468 */ lwc1   $f8, 0x44($a2)
/* 146C */ lwc1   $f4, 0x34($a2)
/* 1470 */ neg.s  $f6, $f4
/* 1474 */ swc1   $f6, 0x34($a2)
/* 1478 */ lwc1   $f8, 0x44($a2)
.L147C:
/* 147C */ c.lt.s $f12, $f8
/* 1480 */ nop
/* 1484 */ bc1fl  .L149C
/* 1488 */ lwc1   $f4, 0x24($a2)
/* 148C */ lwc1   $f10, 0x38($a2)
/* 1490 */ neg.s  $f18, $f10
/* 1494 */ swc1   $f18, 0x38($a2)
/* 1498 */ lwc1   $f4, 0x24($a2)
.L149C:
/* 149C */ lwc1   $f6, 0x28($a2)
/* 14A0 */ lwc1   $f8, 0x2C($a2)
/* 14A4 */ lw     $t9, GOT_text($gp)
/* 14A8 */ swc1   $f12, 0x30($a2)
/* 14AC */ swc1   $f12, 0x34($a2)
/* 14B0 */ swc1   $f12, 0x38($a2)
/* 14B4 */ swc1   $f4, 0x18($a2)
/* 14B8 */ swc1   $f6, 0x1C($a2)
/* 14BC */ swc1   $f8, 0x20($a2)
/* 14C0 */ addiu  $t9, $t9, %lo(RobotPatrol_updateState)
/* 14C4 */ jalr   $t9
/* 14C8 */ sw     $a2, 0x28($sp)
/* 14CC */ lw     $a2, 0x28($sp)
/* 14D0 */ lw     $gp, 0x18($sp)
/* 14D4 */ lwc1   $f10, 0x18($a2)
/* 14D8 */ lwc1   $f18, 0x0($a2)
/* 14DC */ lwc1   $f6, 0x1C($a2)
/* 14E0 */ lwc1   $f8, 0x4($a2)
/* 14E4 */ add.s  $f4, $f10, $f18
/* 14E8 */ lwc1   $f18, 0x20($a2)
/* 14EC */ lwc1   $f0, 0x7C($a2)
/* 14F0 */ add.s  $f10, $f6, $f8
/* 14F4 */ swc1   $f4, 0x18($a2)
/* 14F8 */ lwc1   $f4, 0x8($a2)
/* 14FC */ lwc1   $f2, 0x74($a2)
/* 1500 */ swc1   $f10, 0x1C($a2)
/* 1504 */ add.s  $f6, $f18, $f4
/* 1508 */ lwc1   $f8, 0x1C($a2)
/* 150C */ swc1   $f6, 0x20($a2)
/* 1510 */ mul.s  $f10, $f8, $f0
/* 1514 */ lwc1   $f18, 0x20($a2)
/* 1518 */ lwc1   $f6, 0x18($a2)
/* 151C */ mul.s  $f4, $f18, $f0
/* 1520 */ nop
/* 1524 */ mul.s  $f8, $f6, $f0
/* 1528 */ swc1   $f10, 0x4C($a2)
/* 152C */ lwc1   $f18, 0x4C($a2)
/* 1530 */ swc1   $f4, 0x50($a2)
/* 1534 */ lwc1   $f6, 0x50($a2)
/* 1538 */ mul.s  $f10, $f8, $f2
/* 153C */ swc1   $f10, 0x48($a2)
/* 1540 */ mul.s  $f4, $f18, $f2
/* 1544 */ lwc1   $f18, 0x3C($a2)
/* 1548 */ lwc1   $f10, 0x48($a2)
/* 154C */ mul.s  $f8, $f6, $f2
/* 1550 */ swc1   $f4, 0x4C($a2)
/* 1554 */ add.s  $f4, $f10, $f18
/* 1558 */ lwc1   $f6, 0x4C($a2)
/* 155C */ swc1   $f8, 0x50($a2)
/* 1560 */ lwc1   $f8, 0x40($a2)
/* 1564 */ swc1   $f4, 0x3C($a2)
/* 1568 */ lwc1   $f4, 0x44($a2)
/* 156C */ lwc1   $f18, 0x50($a2)
/* 1570 */ add.s  $f10, $f6, $f8
/* 1574 */ add.s  $f6, $f18, $f4
/* 1578 */ swc1   $f10, 0x40($a2)
/* 157C */ swc1   $f6, 0x44($a2)
/* 1580 */ lw     $ra, 0x1C($sp)
/* 1584 */ jr     $ra
/* 1588 */ addiu  $sp, $sp, 0x20

# mode 0 brakes, mode 1 flies to the point
glabel RobotPatrol_steer
/* 158C */ lui    $gp, 0x0
/* 1590 */ ori    $gp, $gp, 0x0
/* 1594 */ nop
/* 1598 */ addiu  $sp, $sp, -0x20
/* 159C */ sw     $ra, 0x1C($sp)
/* 15A0 */ sw     $gp, 0x18($sp)
/* 15A4 */ sw     $a2, 0x28($sp)
/* 15A8 */ beqz   $a3, .L15C0
/* 15AC */ addiu  $at, $zero, 0x1
/* 15B0 */ beq    $a3, $at, .L15DC
/* 15B4 */ or     $v0, $zero, $zero
/* 15B8 */ b      .L15F8
/* 15BC */ nop
.L15C0:
/* 15C0 */ lw     $t9, GOT_text($gp)
/* 15C4 */ lw     $a2, 0x28($sp)
/* 15C8 */ addiu  $t9, $t9, %lo(RobotPatrol_brake)
/* 15CC */ jalr   $t9
/* 15D0 */ addiu  $a2, $a2, 0x58
/* 15D4 */ b      .L15F8
/* 15D8 */ lw     $gp, 0x18($sp)
.L15DC:
/* 15DC */ lw     $t9, GOT_text($gp)
/* 15E0 */ lw     $a2, 0x28($sp)
/* 15E4 */ addiu  $t9, $t9, %lo(RobotPatrol_flyTo)
/* 15E8 */ jalr   $t9
/* 15EC */ addiu  $a2, $a2, 0x58
/* 15F0 */ b      .L15F8
/* 15F4 */ lw     $gp, 0x18($sp)
.L15F8:
/* 15F8 */ lw     $ra, 0x1C($sp)
/* 15FC */ addiu  $sp, $sp, 0x20
/* 1600 */ jr     $ra
/* 1604 */ nop

# thrust against the speed until it stands; then true
glabel RobotPatrol_brake
/* 1608 */ lui    $gp, 0x0
/* 160C */ ori    $gp, $gp, 0x0
/* 1610 */ nop
/* 1614 */ lw     $at, GOT_ro($gp)
/* 1618 */ addiu  $sp, $sp, -0x40
/* 161C */ sw     $s0, 0x14($sp)
/* 1620 */ or     $s0, $a1, $zero
/* 1624 */ sw     $ra, 0x1C($sp)
/* 1628 */ sw     $gp, 0x18($sp)
/* 162C */ lwc1   $f12, %lo(ro_1C)($at)
/* 1630 */ lwc1   $f0, 0x3C($s0)
/* 1634 */ c.lt.s $f12, $f0
/* 1638 */ nop
/* 163C */ bc1fl  .L166C
/* 1640 */ lwc1   $f2, 0x44($s0)
/* 1644 */ lw     $at, GOT_ro($gp)
/* 1648 */ lwc1   $f4, %lo(ro_20)($at)
/* 164C */ c.lt.s $f0, $f4
/* 1650 */ nop
/* 1654 */ bc1fl  .L166C
/* 1658 */ lwc1   $f2, 0x44($s0)
/* 165C */ mtc1   $zero, $f16
/* 1660 */ nop
/* 1664 */ swc1   $f16, 0x3C($s0)
/* 1668 */ lwc1   $f2, 0x44($s0)
.L166C:
/* 166C */ mtc1   $zero, $f16
/* 1670 */ c.lt.s $f12, $f2
/* 1674 */ nop
/* 1678 */ bc1fl  .L16A4
/* 167C */ lwc1   $f0, 0x3C($s0)
/* 1680 */ lw     $at, GOT_ro($gp)
/* 1684 */ lwc1   $f6, %lo(ro_24)($at)
/* 1688 */ c.lt.s $f2, $f6
/* 168C */ nop
/* 1690 */ bc1fl  .L16A4
/* 1694 */ lwc1   $f0, 0x3C($s0)
/* 1698 */ swc1   $f16, 0x44($s0)
/* 169C */ lwc1   $f2, 0x44($s0)
/* 16A0 */ lwc1   $f0, 0x3C($s0)
.L16A4:
/* 16A4 */ lwc1   $f14, 0x40($s0)
/* 16A8 */ lw     $t9, GOT_sqrtf($gp)
/* 16AC */ mul.s  $f8, $f0, $f0
/* 16B0 */ sw     $a2, 0x48($sp)
/* 16B4 */ sw     $a0, 0x40($sp)
/* 16B8 */ mul.s  $f10, $f14, $f14
/* 16BC */ add.s  $f18, $f8, $f10
/* 16C0 */ mul.s  $f4, $f2, $f2
/* 16C4 */ jalr   $t9
/* 16C8 */ add.s  $f12, $f4, $f18
/* 16CC */ lw     $gp, 0x18($sp)
/* 16D0 */ mtc1   $zero, $f16
/* 16D4 */ lw     $a0, 0x40($sp)
/* 16D8 */ lw     $at, GOT_ro($gp)
/* 16DC */ lw     $a2, 0x48($sp)
/* 16E0 */ lwc1   $f14, %lo(ro_28)($at)
/* 16E4 */ lui    $at, 0x41F0
/* 16E8 */ c.lt.s $f0, $f14
/* 16EC */ nop
/* 16F0 */ bc1fl  .L1740
/* 16F4 */ lwc1   $f8, 0x0($a2)
/* 16F8 */ lw     $t9, GOT_bzero($gp)
/* 16FC */ addiu  $a0, $s0, 0x3C
/* 1700 */ addiu  $a1, $zero, 0xC
/* 1704 */ jalr   $t9
/* 1708 */ nop
/* 170C */ lw     $gp, 0x18($sp)
/* 1710 */ addiu  $a0, $s0, 0x48
/* 1714 */ addiu  $a1, $zero, 0xC
/* 1718 */ lw     $t9, GOT_bzero($gp)
/* 171C */ jalr   $t9
/* 1720 */ nop
/* 1724 */ mtc1   $zero, $f16
/* 1728 */ lw     $gp, 0x18($sp)
/* 172C */ addiu  $v0, $zero, 0x1
/* 1730 */ swc1   $f16, 0x0($s0)
/* 1734 */ b      .L18A0
/* 1738 */ swc1   $f16, 0x8($s0)
/* 173C */ lwc1   $f8, 0x0($a2)
.L1740:
/* 1740 */ lwc1   $f10, 0xC($a0)
/* 1744 */ lwc1   $f6, 0x74($s0)
/* 1748 */ sub.s  $f4, $f8, $f10
/* 174C */ div.s  $f12, $f0, $f6
/* 1750 */ swc1   $f4, 0x34($sp)
/* 1754 */ lwc1   $f6, 0x10($a0)
/* 1758 */ lwc1   $f18, 0x4($a2)
/* 175C */ mtc1   $at, $f0
/* 1760 */ lui    $at, 0xC1F0
/* 1764 */ sub.s  $f8, $f18, $f6
/* 1768 */ lwc1   $f6, 0x34($sp)
/* 176C */ swc1   $f8, 0x38($sp)
/* 1770 */ lwc1   $f4, 0x14($a0)
/* 1774 */ lwc1   $f10, 0x8($a2)
/* 1778 */ sub.s  $f18, $f10, $f4
/* 177C */ lwc1   $f4, 0x38($sp)
/* 1780 */ swc1   $f18, 0x3C($sp)
/* 1784 */ lwc1   $f8, 0x3C($s0)
/* 1788 */ lwc1   $f18, 0x40($s0)
/* 178C */ mul.s  $f10, $f6, $f8
/* 1790 */ nop
/* 1794 */ mul.s  $f6, $f4, $f18
/* 1798 */ lwc1   $f18, 0x3C($sp)
/* 179C */ lwc1   $f4, 0x44($s0)
/* 17A0 */ add.s  $f8, $f10, $f6
/* 17A4 */ mul.s  $f10, $f4, $f18
/* 17A8 */ add.s  $f6, $f10, $f8
/* 17AC */ c.le.s $f16, $f6
/* 17B0 */ nop
/* 17B4 */ bc1f   .L17D0
/* 17B8 */ nop
/* 17BC */ lwc1   $f4, 0x6C($s0)
/* 17C0 */ neg.s  $f18, $f4
/* 17C4 */ mul.s  $f2, $f18, $f12
/* 17C8 */ b      .L17E0
/* 17CC */ c.lt.s $f0, $f2
.L17D0:
/* 17D0 */ lwc1   $f10, 0x6C($s0)
/* 17D4 */ mul.s  $f2, $f10, $f12
/* 17D8 */ nop
/* 17DC */ c.lt.s $f0, $f2
.L17E0:
/* 17E0 */ nop
/* 17E4 */ bc1fl  .L17F4
/* 17E8 */ mtc1   $at, $f0
/* 17EC */ mov.s  $f2, $f0
/* 17F0 */ mtc1   $at, $f0
.L17F4:
/* 17F4 */ nop
/* 17F8 */ c.lt.s $f2, $f0
/* 17FC */ nop
/* 1800 */ bc1f   .L180C
/* 1804 */ nop
/* 1808 */ mov.s  $f2, $f0
.L180C:
/* 180C */ lw     $at, GOT_ro($gp)
/* 1810 */ lwc1   $f8, %lo(ro_2C)($at)
/* 1814 */ c.lt.s $f8, $f2
/* 1818 */ nop
/* 181C */ bc1f   .L1838
/* 1820 */ nop
/* 1824 */ c.lt.s $f2, $f14
/* 1828 */ nop
/* 182C */ bc1f   .L1838
/* 1830 */ nop
/* 1834 */ mov.s  $f2, $f16
.L1838:
/* 1838 */ lw     $t9, GOT_arctan2f($gp)
/* 183C */ lwc1   $f12, 0x34($sp)
/* 1840 */ lwc1   $f14, 0x3C($sp)
/* 1844 */ jalr   $t9
/* 1848 */ swc1   $f2, 0x28($sp)
/* 184C */ lw     $gp, 0x18($sp)
/* 1850 */ sll    $a0, $v0, 16
/* 1854 */ sra    $t6, $a0, 16
/* 1858 */ lw     $t9, GOT_mathSinF($gp)
/* 185C */ sw     $v0, 0x24($sp)
/* 1860 */ or     $a0, $t6, $zero
/* 1864 */ jalr   $t9
/* 1868 */ nop
/* 186C */ lwc1   $f2, 0x28($sp)
/* 1870 */ lw     $gp, 0x18($sp)
/* 1874 */ mul.s  $f6, $f0, $f2
/* 1878 */ swc1   $f6, 0x0($s0)
/* 187C */ lw     $t9, GOT_mathCosF($gp)
/* 1880 */ lh     $a0, 0x26($sp)
/* 1884 */ jalr   $t9
/* 1888 */ nop
/* 188C */ lwc1   $f2, 0x28($sp)
/* 1890 */ lw     $gp, 0x18($sp)
/* 1894 */ or     $v0, $zero, $zero
/* 1898 */ mul.s  $f4, $f0, $f2
/* 189C */ swc1   $f4, 0x8($s0)
.L18A0:
/* 18A0 */ lw     $ra, 0x1C($sp)
/* 18A4 */ lw     $s0, 0x14($sp)
/* 18A8 */ addiu  $sp, $sp, 0x40
/* 18AC */ jr     $ra
/* 18B0 */ nop

# thrust to the point, turned round in time to stop there
glabel RobotPatrol_flyTo
/* 18B4 */ lui    $gp, 0x0
/* 18B8 */ ori    $gp, $gp, 0x0
/* 18BC */ nop
/* 18C0 */ addiu  $sp, $sp, -0x58
/* 18C4 */ lui    $at, 0x4280
/* 18C8 */ sw     $s0, 0x14($sp)
/* 18CC */ mtc1   $at, $f0
/* 18D0 */ or     $s0, $a1, $zero
/* 18D4 */ sw     $ra, 0x1C($sp)
/* 18D8 */ sw     $gp, 0x18($sp)
/* 18DC */ lwc1   $f4, 0x0($a2)
/* 18E0 */ lwc1   $f6, 0xC($a0)
/* 18E4 */ lw     $t9, GOT_sqrtf($gp)
/* 18E8 */ sub.s  $f8, $f4, $f6
/* 18EC */ swc1   $f8, 0x4C($sp)
/* 18F0 */ lwc1   $f4, 0x10($a0)
/* 18F4 */ lwc1   $f10, 0x4($a2)
/* 18F8 */ sub.s  $f6, $f10, $f4
/* 18FC */ swc1   $f6, 0x50($sp)
/* 1900 */ lwc1   $f10, 0x14($a0)
/* 1904 */ lwc1   $f8, 0x8($a2)
/* 1908 */ lwc1   $f6, 0x4C($sp)
/* 190C */ sub.s  $f4, $f8, $f10
/* 1910 */ mtc1   $zero, $f10
/* 1914 */ div.s  $f8, $f6, $f0
/* 1918 */ swc1   $f4, 0x54($sp)
/* 191C */ lwc1   $f4, 0x54($sp)
/* 1920 */ swc1   $f10, 0x50($sp)
/* 1924 */ div.s  $f6, $f4, $f0
/* 1928 */ swc1   $f8, 0x4C($sp)
/* 192C */ mul.s  $f4, $f8, $f8
/* 1930 */ nop
/* 1934 */ mul.s  $f8, $f10, $f10
/* 1938 */ add.s  $f10, $f4, $f8
/* 193C */ mul.s  $f4, $f6, $f6
/* 1940 */ swc1   $f6, 0x54($sp)
/* 1944 */ jalr   $t9
/* 1948 */ add.s  $f12, $f4, $f10
/* 194C */ swc1   $f0, 0x40($sp)
/* 1950 */ lwc1   $f14, 0x3C($s0)
/* 1954 */ lwc1   $f8, 0x4C($sp)
/* 1958 */ lwc1   $f16, 0x40($s0)
/* 195C */ lwc1   $f4, 0x50($sp)
/* 1960 */ mul.s  $f6, $f8, $f14
/* 1964 */ lwc1   $f2, 0x44($s0)
/* 1968 */ lw     $gp, 0x18($sp)
/* 196C */ mul.s  $f10, $f4, $f16
/* 1970 */ lwc1   $f4, 0x54($sp)
/* 1974 */ add.s  $f8, $f6, $f10
/* 1978 */ mul.s  $f6, $f2, $f4
/* 197C */ mtc1   $zero, $f4
/* 1980 */ add.s  $f10, $f6, $f8
/* 1984 */ mul.s  $f6, $f14, $f14
/* 1988 */ c.le.s $f4, $f10
/* 198C */ mul.s  $f8, $f16, $f16
/* 1990 */ nop
/* 1994 */ mul.s  $f4, $f2, $f2
/* 1998 */ bc1f   .L19A8
/* 199C */ nop
/* 19A0 */ b      .L19AC
/* 19A4 */ neg.s  $f18, $f0
.L19A8:
/* 19A8 */ mov.s  $f18, $f0
.L19AC:
/* 19AC */ add.s  $f10, $f6, $f8
/* 19B0 */ lw     $t9, GOT_sqrtf($gp)
/* 19B4 */ swc1   $f18, 0x3C($sp)
/* 19B8 */ jalr   $t9
/* 19BC */ add.s  $f12, $f4, $f10
/* 19C0 */ lw     $gp, 0x18($sp)
/* 19C4 */ lui    $at, 0x41F0
/* 19C8 */ mtc1   $at, $f14
/* 19CC */ lw     $at, GOT_ro($gp)
/* 19D0 */ lwc1   $f16, 0x40($sp)
/* 19D4 */ lwc1   $f6, 0x7C($s0)
/* 19D8 */ lwc1   $f8, %lo(ro_30)($at)
/* 19DC */ lwc1   $f18, 0x3C($sp)
/* 19E0 */ mul.s  $f2, $f6, $f14
/* 19E4 */ c.lt.s $f8, $f16
/* 19E8 */ addiu  $t8, $zero, 0x1
/* 19EC */ bc1fl  .L1AA4
/* 19F0 */ mtc1   $zero, $f2
/* 19F4 */ mul.s  $f12, $f0, $f0
/* 19F8 */ add.s  $f4, $f2, $f2
/* 19FC */ sw     $zero, 0x24($sp)
/* 1A00 */ div.s  $f10, $f12, $f4
/* 1A04 */ c.lt.s $f16, $f10
/* 1A08 */ nop
/* 1A0C */ bc1f   .L1A30
/* 1A10 */ nop
/* 1A14 */ add.s  $f8, $f18, $f18
/* 1A18 */ lwc1   $f6, 0x6C($s0)
/* 1A1C */ sb     $zero, 0x8E($s0)
/* 1A20 */ div.s  $f4, $f12, $f8
/* 1A24 */ mul.s  $f2, $f6, $f4
/* 1A28 */ b      .L1A98
/* 1A2C */ swc1   $f2, 0x2C($sp)
.L1A30:
/* 1A30 */ lw     $at, GOT_ro($gp)
/* 1A34 */ addiu  $t6, $zero, 0x1
/* 1A38 */ lwc1   $f10, %lo(ro_34)($at)
/* 1A3C */ c.lt.s $f0, $f10
/* 1A40 */ nop
/* 1A44 */ bc1f   .L1A54
/* 1A48 */ nop
/* 1A4C */ b      .L1A70
/* 1A50 */ sb     $t6, 0x8E($s0)
.L1A54:
/* 1A54 */ lw     $at, GOT_ro($gp)
/* 1A58 */ lwc1   $f8, %lo(ro_38)($at)
/* 1A5C */ c.le.s $f8, $f0
/* 1A60 */ nop
/* 1A64 */ bc1fl  .L1A74
/* 1A68 */ lbu    $t7, 0x8E($s0)
/* 1A6C */ sb     $zero, 0x8E($s0)
.L1A70:
/* 1A70 */ lbu    $t7, 0x8E($s0)
.L1A74:
/* 1A74 */ lui    $at, 0x3F00
/* 1A78 */ beqz   $t7, .L1A98
/* 1A7C */ nop
/* 1A80 */ mtc1   $at, $f6
/* 1A84 */ nop
/* 1A88 */ mul.s  $f4, $f16, $f6
/* 1A8C */ nop
/* 1A90 */ mul.s  $f2, $f4, $f14
/* 1A94 */ swc1   $f2, 0x2C($sp)
.L1A98:
/* 1A98 */ b      .L1AA8
/* 1A9C */ lwc1   $f2, 0x2C($sp)
/* 1AA0 */ mtc1   $zero, $f2
.L1AA4:
/* 1AA4 */ sw     $t8, 0x24($sp)
.L1AA8:
/* 1AA8 */ c.lt.s $f14, $f2
/* 1AAC */ lui    $at, 0xC1F0
/* 1AB0 */ mtc1   $at, $f0
/* 1AB4 */ bc1fl  .L1AC4
/* 1AB8 */ c.lt.s $f2, $f0
/* 1ABC */ mov.s  $f2, $f14
/* 1AC0 */ c.lt.s $f2, $f0
.L1AC4:
/* 1AC4 */ nop
/* 1AC8 */ bc1f   .L1AD4
/* 1ACC */ nop
/* 1AD0 */ mov.s  $f2, $f0
.L1AD4:
/* 1AD4 */ lw     $at, GOT_ro($gp)
/* 1AD8 */ lwc1   $f10, %lo(ro_3C)($at)
/* 1ADC */ c.lt.s $f10, $f2
/* 1AE0 */ nop
/* 1AE4 */ bc1f   .L1B0C
/* 1AE8 */ nop
/* 1AEC */ lw     $at, GOT_ro($gp)
/* 1AF0 */ lwc1   $f8, %lo(ro_40)($at)
/* 1AF4 */ c.lt.s $f2, $f8
/* 1AF8 */ nop
/* 1AFC */ bc1f   .L1B0C
/* 1B00 */ nop
/* 1B04 */ mtc1   $zero, $f2
/* 1B08 */ nop
.L1B0C:
/* 1B0C */ lw     $t9, GOT_arctan2f($gp)
/* 1B10 */ lwc1   $f12, 0x4C($sp)
/* 1B14 */ lwc1   $f14, 0x54($sp)
/* 1B18 */ jalr   $t9
/* 1B1C */ swc1   $f2, 0x2C($sp)
/* 1B20 */ lw     $gp, 0x18($sp)
/* 1B24 */ sll    $a0, $v0, 16
/* 1B28 */ sra    $t9, $a0, 16
/* 1B2C */ or     $a0, $t9, $zero
/* 1B30 */ lw     $t9, GOT_mathSinF($gp)
/* 1B34 */ sw     $v0, 0x28($sp)
/* 1B38 */ jalr   $t9
/* 1B3C */ nop
/* 1B40 */ lwc1   $f2, 0x2C($sp)
/* 1B44 */ lw     $gp, 0x18($sp)
/* 1B48 */ mul.s  $f6, $f0, $f2
/* 1B4C */ swc1   $f6, 0x0($s0)
/* 1B50 */ lw     $t9, GOT_mathCosF($gp)
/* 1B54 */ lh     $a0, 0x2A($sp)
/* 1B58 */ jalr   $t9
/* 1B5C */ nop
/* 1B60 */ lwc1   $f2, 0x2C($sp)
/* 1B64 */ lw     $gp, 0x18($sp)
/* 1B68 */ mul.s  $f4, $f0, $f2
/* 1B6C */ swc1   $f4, 0x8($s0)
/* 1B70 */ lw     $ra, 0x1C($sp)
/* 1B74 */ lw     $v0, 0x24($sp)
/* 1B78 */ lw     $s0, 0x14($sp)
/* 1B7C */ jr     $ra
/* 1B80 */ addiu  $sp, $sp, 0x58

# copies the four directions of the jets
glabel RobotPatrol_initJets
/* 1B84 */ lui    $gp, 0x0
/* 1B88 */ ori    $gp, $gp, 0x0
/* 1B8C */ nop
/* 1B90 */ addiu  $sp, $sp, -0x50
/* 1B94 */ sw     $a0, 0x50($sp)
/* 1B98 */ addiu  $a0, $sp, 0x20
/* 1B9C */ sw     $ra, 0x1C($sp)
/* 1BA0 */ sw     $gp, 0x18($sp)
/* 1BA4 */ sw     $a1, 0x54($sp)
/* 1BA8 */ or     $a3, $a2, $zero
/* 1BAC */ lw     $t6, GOT_data($gp)
/* 1BB0 */ or     $t0, $a0, $zero
/* 1BB4 */ addiu  $t6, $t6, %lo(data_20)
/* 1BB8 */ addiu  $t9, $t6, 0x30
.L1BBC:
/* 1BBC */ lw     $at, 0x0($t6)
/* 1BC0 */ addiu  $t6, $t6, 0xC
/* 1BC4 */ addiu  $t0, $t0, 0xC
/* 1BC8 */ sw     $at, -0xC($t0)
/* 1BCC */ lw     $at, -0x8($t6)
/* 1BD0 */ sw     $at, -0x8($t0)
/* 1BD4 */ lw     $at, -0x4($t6)
/* 1BD8 */ bne    $t6, $t9, .L1BBC
/* 1BDC */ sw     $at, -0x4($t0)
/* 1BE0 */ lw     $t9, GOT_bcopy($gp)
/* 1BE4 */ or     $a1, $a3, $zero
/* 1BE8 */ addiu  $a2, $zero, 0x30
/* 1BEC */ jalr   $t9
/* 1BF0 */ nop
/* 1BF4 */ lw     $gp, 0x18($sp)
/* 1BF8 */ lw     $ra, 0x1C($sp)
/* 1BFC */ addiu  $sp, $sp, 0x50
/* 1C00 */ jr     $ra
/* 1C04 */ nop

# particles and glow of the jets that push now
glabel RobotPatrol_updateJets
/* 1C08 */ lui    $gp, 0x0
/* 1C0C */ ori    $gp, $gp, 0x0
/* 1C10 */ nop
/* 1C14 */ addiu  $sp, $sp, -0xB0
/* 1C18 */ sdc1   $f22, 0x20($sp)
/* 1C1C */ sw     $fp, 0x50($sp)
/* 1C20 */ mtc1   $zero, $f22
/* 1C24 */ or     $fp, $a2, $zero
/* 1C28 */ sw     $ra, 0x54($sp)
/* 1C2C */ sw     $gp, 0x4C($sp)
/* 1C30 */ sw     $s7, 0x48($sp)
/* 1C34 */ sw     $s6, 0x44($sp)
/* 1C38 */ sw     $s5, 0x40($sp)
/* 1C3C */ sw     $s4, 0x3C($sp)
/* 1C40 */ sw     $s3, 0x38($sp)
/* 1C44 */ sw     $s2, 0x34($sp)
/* 1C48 */ sw     $s1, 0x30($sp)
/* 1C4C */ sw     $s0, 0x2C($sp)
/* 1C50 */ sdc1   $f20, 0x18($sp)
/* 1C54 */ sw     $a0, 0xB0($sp)
/* 1C58 */ sb     $zero, 0x30($fp)
/* 1C5C */ lwc1   $f0, 0x8C($a1)
/* 1C60 */ ori    $t7, $zero, 0x1
/* 1C64 */ c.lt.s $f0, $f22
/* 1C68 */ nop
/* 1C6C */ bc1fl  .L1C80
/* 1C70 */ c.lt.s $f22, $f0
/* 1C74 */ b      .L1C98
/* 1C78 */ sb     $t7, 0x30($fp)
/* 1C7C */ c.lt.s $f22, $f0
.L1C80:
/* 1C80 */ nop
/* 1C84 */ bc1fl  .L1C9C
/* 1C88 */ lwc1   $f0, 0x94($a1)
/* 1C8C */ lbu    $t8, 0x30($fp)
/* 1C90 */ ori    $t9, $t8, 0x2
/* 1C94 */ sb     $t9, 0x30($fp)
.L1C98:
/* 1C98 */ lwc1   $f0, 0x94($a1)
.L1C9C:
/* 1C9C */ lui    $at, 0x4040
/* 1CA0 */ c.lt.s $f0, $f22
/* 1CA4 */ nop
/* 1CA8 */ bc1fl  .L1CC4
/* 1CAC */ c.lt.s $f22, $f0
/* 1CB0 */ lbu    $t0, 0x30($fp)
/* 1CB4 */ ori    $t1, $t0, 0x4
/* 1CB8 */ b      .L1CDC
/* 1CBC */ sb     $t1, 0x30($fp)
/* 1CC0 */ c.lt.s $f22, $f0
.L1CC4:
/* 1CC4 */ nop
/* 1CC8 */ bc1fl  .L1CE0
/* 1CCC */ lbu    $t4, 0x30($fp)
/* 1CD0 */ lbu    $t2, 0x30($fp)
/* 1CD4 */ ori    $t3, $t2, 0x8
/* 1CD8 */ sb     $t3, 0x30($fp)
.L1CDC:
/* 1CDC */ lbu    $t4, 0x30($fp)
.L1CE0:
/* 1CE0 */ andi   $t5, $t4, 0x1
/* 1CE4 */ beql   $t5, $zero, .L1D00
/* 1CE8 */ mtc1   $at, $f0
/* 1CEC */ lui    $at, 0x4040
/* 1CF0 */ mtc1   $at, $f0
/* 1CF4 */ b      .L1D04
/* 1CF8 */ swc1   $f0, 0x8C($sp)
/* 1CFC */ mtc1   $at, $f0
.L1D00:
/* 1D00 */ swc1   $f22, 0x8C($sp)
.L1D04:
/* 1D04 */ lbu    $t6, 0x30($fp)
/* 1D08 */ andi   $t7, $t6, 0x2
/* 1D0C */ beql   $t7, $zero, .L1D20
/* 1D10 */ swc1   $f22, 0x90($sp)
/* 1D14 */ b      .L1D20
/* 1D18 */ swc1   $f0, 0x90($sp)
/* 1D1C */ swc1   $f22, 0x90($sp)
.L1D20:
/* 1D20 */ lbu    $t8, 0x30($fp)
/* 1D24 */ or     $s2, $zero, $zero
/* 1D28 */ addiu  $s6, $sp, 0x7C
/* 1D2C */ andi   $t9, $t8, 0x4
/* 1D30 */ beqz   $t9, .L1D40
/* 1D34 */ lui    $s5, 0x601
/* 1D38 */ b      .L1D44
/* 1D3C */ swc1   $f0, 0x94($sp)
.L1D40:
/* 1D40 */ swc1   $f22, 0x94($sp)
.L1D44:
/* 1D44 */ lbu    $t0, 0x30($fp)
/* 1D48 */ ori    $s5, $s5, 0x2
/* 1D4C */ addiu  $s4, $sp, 0x64
/* 1D50 */ andi   $t1, $t0, 0x8
/* 1D54 */ beql   $t1, $zero, .L1D68
/* 1D58 */ swc1   $f22, 0x98($sp)
/* 1D5C */ b      .L1D68
/* 1D60 */ swc1   $f0, 0x98($sp)
/* 1D64 */ swc1   $f22, 0x98($sp)
.L1D68:
/* 1D68 */ lw     $t2, 0xB0($sp)
/* 1D6C */ lb     $t3, 0xAD($t2)
/* 1D70 */ slti   $at, $t3, 0x2
/* 1D74 */ beql   $at, $zero, .L1F20
/* 1D78 */ or     $s2, $zero, $zero
/* 1D7C */ lw     $s7, GOT_gDLL_partfx($gp)
/* 1D80 */ lbu    $t4, 0x30($fp)
.L1D84:
/* 1D84 */ addiu  $t5, $zero, 0x1
/* 1D88 */ sllv   $t6, $t5, $s2
/* 1D8C */ and    $t7, $t4, $t6
/* 1D90 */ beqz   $t7, .L1F0C
/* 1D94 */ sll    $t8, $s2, 2
/* 1D98 */ sll    $t9, $s2, 2
/* 1D9C */ addiu  $t0, $sp, 0x8C
/* 1DA0 */ addu   $s1, $t9, $t0
/* 1DA4 */ lw     $t9, GOT_arctan2f($gp)
/* 1DA8 */ subu   $t8, $t8, $s2
/* 1DAC */ sll    $t8, $t8, 2
/* 1DB0 */ addu   $s0, $fp, $t8
/* 1DB4 */ lwc1   $f12, 0x0($s0)
/* 1DB8 */ jalr   $t9
/* 1DBC */ lwc1   $f14, 0x8($s0)
/* 1DC0 */ lwc1   $f4, 0x0($s0)
/* 1DC4 */ lw     $gp, 0x4C($sp)
/* 1DC8 */ or     $s3, $v0, $zero
/* 1DCC */ swc1   $f4, 0x70($sp)
/* 1DD0 */ lwc1   $f6, 0x4($s0)
/* 1DD4 */ swc1   $f6, 0x74($sp)
/* 1DD8 */ lwc1   $f8, 0x8($s0)
/* 1DDC */ swc1   $f8, 0x78($sp)
/* 1DE0 */ lwc1   $f20, 0x4($s0)
/* 1DE4 */ swc1   $f22, 0x4($s0)
/* 1DE8 */ lwc1   $f10, 0x70($sp)
/* 1DEC */ lwc1   $f18, 0x74($sp)
/* 1DF0 */ lwc1   $f8, 0x78($sp)
/* 1DF4 */ mul.s  $f16, $f10, $f10
/* 1DF8 */ lw     $t9, GOT_sqrtf($gp)
/* 1DFC */ mul.s  $f4, $f18, $f18
/* 1E00 */ add.s  $f6, $f16, $f4
/* 1E04 */ mul.s  $f10, $f8, $f8
/* 1E08 */ jalr   $t9
/* 1E0C */ add.s  $f12, $f10, $f6
/* 1E10 */ lw     $gp, 0x4C($sp)
/* 1E14 */ lwc1   $f18, 0x0($s1)
/* 1E18 */ lw     $t3, 0x0($s7)
/* 1E1C */ lw     $at, GOT_ro($gp)
/* 1E20 */ addiu  $t1, $s3, 0x1000
/* 1E24 */ addiu  $t2, $zero, -0x1
/* 1E28 */ lwc1   $f16, %lo(ro_44)($at)
/* 1E2C */ lui    $at, 0x3F80
/* 1E30 */ mtc1   $at, $f8
/* 1E34 */ mul.s  $f4, $f18, $f16
/* 1E38 */ lui    $at, 0x437F
/* 1E3C */ addiu  $a1, $zero, 0x6B
/* 1E40 */ or     $a2, $s4, $zero
/* 1E44 */ or     $a3, $s5, $zero
/* 1E48 */ div.s  $f2, $f8, $f0
/* 1E4C */ swc1   $f4, 0x0($s1)
/* 1E50 */ lwc1   $f10, 0x0($s0)
/* 1E54 */ lw     $a0, 0xB0($sp)
/* 1E58 */ mul.s  $f6, $f10, $f2
/* 1E5C */ swc1   $f6, 0x7C($sp)
/* 1E60 */ lwc1   $f18, 0x4($s0)
/* 1E64 */ lwc1   $f10, 0x7C($sp)
/* 1E68 */ mul.s  $f16, $f18, $f2
/* 1E6C */ swc1   $f16, 0x80($sp)
/* 1E70 */ lwc1   $f4, 0x8($s0)
/* 1E74 */ lwc1   $f18, 0x80($sp)
/* 1E78 */ mul.s  $f8, $f4, $f2
/* 1E7C */ swc1   $f8, 0x84($sp)
/* 1E80 */ lwc1   $f12, 0x0($s1)
/* 1E84 */ lwc1   $f4, 0x84($sp)
/* 1E88 */ sh     $t1, 0x64($sp)
/* 1E8C */ mul.s  $f6, $f12, $f10
/* 1E90 */ mtc1   $at, $f10
/* 1E94 */ sh     $zero, 0x66($sp)
/* 1E98 */ mul.s  $f16, $f12, $f18
/* 1E9C */ sh     $zero, 0x68($sp)
/* 1EA0 */ sw     $s6, 0x14($sp)
/* 1EA4 */ mul.s  $f8, $f12, $f4
/* 1EA8 */ swc1   $f6, 0x7C($sp)
/* 1EAC */ sw     $t2, 0x10($sp)
/* 1EB0 */ swc1   $f10, 0x6C($sp)
/* 1EB4 */ swc1   $f16, 0x80($sp)
/* 1EB8 */ swc1   $f8, 0x84($sp)
/* 1EBC */ lw     $t5, 0x0($t3)
/* 1EC0 */ lw     $t9, 0x8($t5)  # gDLL_partfx[1]
/* 1EC4 */ jalr   $t9
/* 1EC8 */ nop
/* 1ECC */ lw     $t7, 0x0($s7)
/* 1ED0 */ addiu  $t4, $s3, -0x1000
/* 1ED4 */ addiu  $t6, $zero, -0x1
/* 1ED8 */ sh     $t4, 0x64($sp)
/* 1EDC */ sw     $t6, 0x10($sp)
/* 1EE0 */ sw     $s6, 0x14($sp)
/* 1EE4 */ lw     $t8, 0x0($t7)
/* 1EE8 */ lw     $gp, 0x4C($sp)
/* 1EEC */ lw     $a0, 0xB0($sp)
/* 1EF0 */ lw     $t9, 0x8($t8)  # gDLL_partfx[1]
/* 1EF4 */ addiu  $a1, $zero, 0x6B
/* 1EF8 */ or     $a2, $s4, $zero
/* 1EFC */ jalr   $t9
/* 1F00 */ or     $a3, $s5, $zero
/* 1F04 */ lw     $gp, 0x4C($sp)
/* 1F08 */ swc1   $f20, 0x4($s0)
.L1F0C:
/* 1F0C */ addiu  $s2, $s2, 0x1
/* 1F10 */ addiu  $at, $zero, 0x4
/* 1F14 */ bnel   $s2, $at, .L1D84
/* 1F18 */ lbu    $t4, 0x30($fp)
/* 1F1C */ or     $s2, $zero, $zero
.L1F20:
/* 1F20 */ addiu  $s3, $zero, 0x5D
/* 1F24 */ addiu  $s1, $zero, 0xFF
/* 1F28 */ lw     $s0, GOT_D_8008C950($gp)
.L1F2C:
/* 1F2C */ lw     $t9, GOT_objFindTexture($gp)
/* 1F30 */ lw     $a0, 0xB0($sp)
/* 1F34 */ or     $a1, $s2, $zero
/* 1F38 */ jalr   $t9
/* 1F3C */ or     $a2, $zero, $zero
/* 1F40 */ lw     $gp, 0x4C($sp)
/* 1F44 */ sb     $s1, 0xC($v0)
/* 1F48 */ sb     $s3, 0xD($v0)
/* 1F4C */ sb     $zero, 0xE($v0)
/* 1F50 */ lbu    $t0, 0x30($fp)
/* 1F54 */ addiu  $t1, $zero, 0x1
/* 1F58 */ sllv   $t2, $t1, $s2
/* 1F5C */ and    $t3, $t0, $t2
/* 1F60 */ beqz   $t3, .L1F90
/* 1F64 */ addiu  $s2, $s2, 0x1
/* 1F68 */ lbu    $t4, 0x0($s0)
/* 1F6C */ lw     $t5, 0x0($v0)
/* 1F70 */ sll    $t6, $t4, 2
/* 1F74 */ addu   $v1, $t5, $t6
/* 1F78 */ slti   $at, $v1, 0x101
/* 1F7C */ bnez   $at, .L1F88
/* 1F80 */ nop
/* 1F84 */ addiu  $v1, $zero, 0x100
.L1F88:
/* 1F88 */ b      .L1FB0
/* 1F8C */ sw     $v1, 0x0($v0)
.L1F90:
/* 1F90 */ lbu    $t8, 0x0($s0)
/* 1F94 */ lw     $t7, 0x0($v0)
/* 1F98 */ sll    $t9, $t8, 2
/* 1F9C */ subu   $v1, $t7, $t9
/* 1FA0 */ bgezl  $v1, .L1FB0
/* 1FA4 */ sw     $v1, 0x0($v0)
/* 1FA8 */ or     $v1, $zero, $zero
/* 1FAC */ sw     $v1, 0x0($v0)
.L1FB0:
/* 1FB0 */ addiu  $at, $zero, 0x4
/* 1FB4 */ bne    $s2, $at, .L1F2C
/* 1FB8 */ nop
/* 1FBC */ lw     $ra, 0x54($sp)
/* 1FC0 */ ldc1   $f20, 0x18($sp)
/* 1FC4 */ ldc1   $f22, 0x20($sp)
/* 1FC8 */ lw     $s0, 0x2C($sp)
/* 1FCC */ lw     $s1, 0x30($sp)
/* 1FD0 */ lw     $s2, 0x34($sp)
/* 1FD4 */ lw     $s3, 0x38($sp)
/* 1FD8 */ lw     $s4, 0x3C($sp)
/* 1FDC */ lw     $s5, 0x40($sp)
/* 1FE0 */ lw     $s6, 0x44($sp)
/* 1FE4 */ lw     $s7, 0x48($sp)
/* 1FE8 */ lw     $fp, 0x50($sp)
/* 1FEC */ jr     $ra
/* 1FF0 */ addiu  $sp, $sp, 0xB0

# start values of the gun
glabel RobotPatrol_initGun
/* 1FF4 */ lui    $gp, 0x0
/* 1FF8 */ ori    $gp, $gp, 0x0
/* 1FFC */ nop
/* 2000 */ sw     $a0, 0x0($sp)
/* 2004 */ sw     $a1, 0x4($sp)
/* 2008 */ lw     $at, GOT_ro($gp)
/* 200C */ lwc1   $f4, %lo(ro_48)($at)
/* 2010 */ sb     $zero, 0x4F($a2)
/* 2014 */ swc1   $f4, 0x44($a2)
/* 2018 */ jr     $ra
/* 201C */ nop

# aims once per round of the animation
glabel RobotPatrol_updateGun
/* 2020 */ lui    $gp, 0x0
/* 2024 */ ori    $gp, $gp, 0x0
/* 2028 */ nop
/* 202C */ addiu  $sp, $sp, -0x20
/* 2030 */ sw     $s0, 0x14($sp)
/* 2034 */ or     $s0, $a2, $zero
/* 2038 */ sw     $ra, 0x1C($sp)
/* 203C */ sw     $gp, 0x18($sp)
/* 2040 */ lbu    $t6, 0x4E($s0)
/* 2044 */ beql   $t6, $zero, .L2070
/* 2048 */ lui    $at, 0x3F80
/* 204C */ lw     $t9, GOT_text($gp)
/* 2050 */ or     $a2, $s0, $zero
/* 2054 */ sw     $a0, 0x20($sp)
/* 2058 */ addiu  $t9, $t9, %lo(RobotPatrol_aimGun)
/* 205C */ jalr   $t9
/* 2060 */ nop
/* 2064 */ lw     $gp, 0x18($sp)
/* 2068 */ lw     $a0, 0x20($sp)
/* 206C */ lui    $at, 0x3F80
.L2070:
/* 2070 */ mtc1   $at, $f6
/* 2074 */ lwc1   $f4, 0x98($a0)
/* 2078 */ lw     $v0, GOT_D_8008C950($gp)
/* 207C */ or     $t7, $zero, $zero
/* 2080 */ c.le.s $f6, $f4
/* 2084 */ lui    $at, 0x4F80
/* 2088 */ bc1fl  .L2098
/* 208C */ sb     $t7, 0x4E($s0)
/* 2090 */ addiu  $t7, $zero, 0x1
/* 2094 */ sb     $t7, 0x4E($s0)
.L2098:
/* 2098 */ lbu    $t8, 0x0($v0)
/* 209C */ lw     $a1, 0x44($s0)
/* 20A0 */ sb     $t8, 0x51($s0)
/* 20A4 */ lbu    $t9, 0x0($v0)
/* 20A8 */ mtc1   $t9, $f8
/* 20AC */ bgez   $t9, .L20C0
/* 20B0 */ cvt.s.w $f8, $f8
/* 20B4 */ mtc1   $at, $f10
/* 20B8 */ nop
/* 20BC */ add.s  $f8, $f8, $f10
.L20C0:
/* 20C0 */ lw     $t9, GOT_objAdvanceAnim($gp)
/* 20C4 */ mfc1   $a2, $f8
/* 20C8 */ or     $a3, $zero, $zero
/* 20CC */ jalr   $t9
/* 20D0 */ nop
/* 20D4 */ lw     $gp, 0x18($sp)
/* 20D8 */ lw     $ra, 0x1C($sp)
/* 20DC */ lw     $s0, 0x14($sp)
/* 20E0 */ addiu  $sp, $sp, 0x20
/* 20E4 */ jr     $ra
/* 20E8 */ nop

# if turned to the target: sound, projectile 0x2007 and particle at the hit point
glabel RobotPatrol_shoot
/* 20EC */ lui    $gp, 0x0
/* 20F0 */ ori    $gp, $gp, 0x0
/* 20F4 */ nop
/* 20F8 */ addiu  $sp, $sp, -0x70
/* 20FC */ sw     $s0, 0x24($sp)
/* 2100 */ or     $s0, $a1, $zero
/* 2104 */ sw     $ra, 0x2C($sp)
/* 2108 */ sw     $gp, 0x28($sp)
/* 210C */ sw     $a0, 0x70($sp)
/* 2110 */ lh     $t7, 0x48($s0)
/* 2114 */ lh     $t6, 0x4C($s0)
/* 2118 */ ori    $at, $zero, 0x8001
/* 211C */ andi   $t8, $t7, 0xFFFF
/* 2120 */ subu   $v0, $t6, $t8
/* 2124 */ slt    $at, $v0, $at
/* 2128 */ bnez   $at, .L2138
/* 212C */ lui    $at, 0xFFFF
/* 2130 */ ori    $at, $at, 0x1
/* 2134 */ addu   $v0, $v0, $at
.L2138:
/* 2138 */ slti   $at, $v0, -0x8000
/* 213C */ beqz   $at, .L2148
/* 2140 */ ori    $at, $zero, 0xFFFF
/* 2144 */ addu   $v0, $v0, $at
.L2148:
/* 2148 */ slti   $at, $v0, -0x1000
/* 214C */ bnez   $at, .L229C
/* 2150 */ slti   $at, $v0, 0x1001
/* 2154 */ beql   $at, $zero, .L22A0
/* 2158 */ lw     $ra, 0x2C($sp)
/* 215C */ lw     $t9, GOT_gDLL_amsfx($gp)
/* 2160 */ sw     $zero, 0x10($sp)
/* 2164 */ sw     $zero, 0x14($sp)
/* 2168 */ lw     $t9, 0x0($t9)
/* 216C */ sw     $zero, 0x18($sp)
/* 2170 */ lw     $a0, 0x70($sp)
/* 2174 */ lw     $t0, 0x0($t9)
/* 2178 */ addiu  $a1, $zero, 0x115
/* 217C */ addiu  $a2, $zero, 0x7F
/* 2180 */ lw     $t9, 0xC($t0)  # gDLL_amsfx[2]
/* 2184 */ or     $a3, $zero, $zero
/* 2188 */ jalr   $t9
/* 218C */ nop
/* 2190 */ lwc1   $f4, 0x20($s0)
/* 2194 */ lui    $at, 0x3F80
/* 2198 */ mtc1   $at, $f0
/* 219C */ swc1   $f4, 0x48($sp)
/* 21A0 */ lwc1   $f6, 0x24($s0)
/* 21A4 */ lw     $gp, 0x28($sp)
/* 21A8 */ addiu  $a0, $zero, 0x2007
/* 21AC */ swc1   $f6, 0x4C($sp)
/* 21B0 */ lwc1   $f8, 0x28($s0)
/* 21B4 */ sh     $zero, 0x3C($sp)
/* 21B8 */ sh     $zero, 0x40($sp)
/* 21BC */ sh     $zero, 0x3E($sp)
/* 21C0 */ swc1   $f0, 0x44($sp)
/* 21C4 */ swc1   $f8, 0x50($sp)
/* 21C8 */ lwc1   $f10, 0x8($s0)
/* 21CC */ lw     $t9, GOT_dllLoad($gp)
/* 21D0 */ addiu  $a1, $zero, 0x1
/* 21D4 */ swc1   $f10, 0x60($sp)
/* 21D8 */ lwc1   $f16, 0xC($s0)
/* 21DC */ swc1   $f16, 0x64($sp)
/* 21E0 */ lwc1   $f18, 0x10($s0)
/* 21E4 */ sh     $zero, 0x54($sp)
/* 21E8 */ sh     $zero, 0x58($sp)
/* 21EC */ sh     $zero, 0x56($sp)
/* 21F0 */ swc1   $f0, 0x5C($sp)
/* 21F4 */ jalr   $t9
/* 21F8 */ swc1   $f18, 0x68($sp)
/* 21FC */ lw     $gp, 0x28($sp)
/* 2200 */ addiu  $t1, $zero, -0x1
/* 2204 */ sw     $t1, 0x10($sp)
/* 2208 */ lw     $t2, GOT_gDLL_partfx($gp)
/* 220C */ sw     $zero, 0x14($sp)
/* 2210 */ or     $s0, $v0, $zero
/* 2214 */ lw     $t2, 0x0($t2)
/* 2218 */ lw     $a0, 0x70($sp)
/* 221C */ addiu  $a1, $zero, 0x86
/* 2220 */ lw     $t3, 0x0($t2)
/* 2224 */ addiu  $a2, $sp, 0x54
/* 2228 */ addiu  $a3, $zero, 0x1
/* 222C */ lw     $t9, 0x8($t3)  # gDLL_partfx[1]
/* 2230 */ jalr   $t9
/* 2234 */ nop
/* 2238 */ lw     $gp, 0x28($sp)
/* 223C */ lw     $t9, GOT_objGetPlayer($gp)
/* 2240 */ jalr   $t9
/* 2244 */ nop
/* 2248 */ addiu  $t4, $zero, -0x1
/* 224C */ addiu  $t5, $zero, 0x7
/* 2250 */ addiu  $t7, $sp, 0x3C
/* 2254 */ sw     $t7, 0x18($sp)
/* 2258 */ sw     $t5, 0x14($sp)
/* 225C */ sw     $t4, 0x10($sp)
/* 2260 */ lw     $t6, 0x0($s0)
/* 2264 */ lw     $gp, 0x28($sp)
/* 2268 */ or     $a0, $v0, $zero
/* 226C */ lw     $t9, 0x4($t6)
/* 2270 */ or     $a1, $zero, $zero
/* 2274 */ addiu  $a2, $sp, 0x54
/* 2278 */ jalr   $t9
/* 227C */ addiu  $a3, $zero, 0x1
/* 2280 */ beqz   $s0, .L229C
/* 2284 */ lw     $gp, 0x28($sp)
/* 2288 */ lw     $t9, GOT_dllFree($gp)
/* 228C */ or     $a0, $s0, $zero
/* 2290 */ jalr   $t9
/* 2294 */ nop
/* 2298 */ lw     $gp, 0x28($sp)
.L229C:
/* 229C */ lw     $ra, 0x2C($sp)
.L22A0:
/* 22A0 */ lw     $s0, 0x24($sp)
/* 22A4 */ addiu  $sp, $sp, 0x70
/* 22A8 */ jr     $ra
/* 22AC */ nop

# draws the red aiming beam from the gun; shoots when a shot is due
glabel RobotPatrol_drawBeam
/* 22B0 */ lui    $gp, 0x0
/* 22B4 */ ori    $gp, $gp, 0x0
/* 22B8 */ nop
/* 22BC */ addiu  $sp, $sp, -0xF0
/* 22C0 */ lw     $v0, GOT_data($gp)
/* 22C4 */ sw     $s1, 0x20($sp)
/* 22C8 */ or     $s1, $a2, $zero
/* 22CC */ sw     $ra, 0x2C($sp)
/* 22D0 */ sw     $gp, 0x28($sp)
/* 22D4 */ sw     $s2, 0x24($sp)
/* 22D8 */ sw     $s0, 0x1C($sp)
/* 22DC */ sw     $a0, 0xF0($sp)
/* 22E0 */ sw     $a3, 0xFC($sp)
/* 22E4 */ lh     $v0, %lo(data_50)($v0)
/* 22E8 */ lw     $at, GOT_data($gp)
/* 22EC */ addiu  $v0, $v0, 0x3
/* 22F0 */ sll    $t6, $v0, 16
/* 22F4 */ sra    $t7, $t6, 16
/* 22F8 */ sh     $t7, %lo(data_50)($at)
/* 22FC */ slti   $at, $t7, 0x1F
/* 2300 */ bnel   $at, $zero, .L2314
/* 2304 */ lw     $t8, 0xF0($sp)
/* 2308 */ lw     $at, GOT_data($gp)
/* 230C */ sh     $zero, %lo(data_50)($at)
/* 2310 */ lw     $t8, 0xF0($sp)
.L2314:
/* 2314 */ lw     $t6, 0x100($sp)
/* 2318 */ lw     $a2, 0xB8($t8)
/* 231C */ lbu    $t9, 0x19E($a2)
/* 2320 */ beql   $t9, $zero, .L2BB8
/* 2324 */ lw     $ra, 0x2C($sp)
/* 2328 */ lw     $t9, GOT_objGetPlayer($gp)
/* 232C */ lw     $s2, 0x0($t6)
/* 2330 */ sw     $a2, 0xA4($sp)
/* 2334 */ jalr   $t9
/* 2338 */ sw     $a1, 0xF4($sp)
/* 233C */ lw     $t2, 0xF0($sp)
/* 2340 */ lw     $a1, 0xF4($sp)
/* 2344 */ lw     $gp, 0x28($sp)
/* 2348 */ lw     $t7, 0x50($t2)
/* 234C */ lb     $t9, 0xAD($t2)
/* 2350 */ lw     $a3, GOT_D_80092A70($gp)
/* 2354 */ lw     $t8, 0x2C($t7)
/* 2358 */ lhu    $t7, 0x34($a1)
/* 235C */ lwc1   $f6, 0x0($a3)
/* 2360 */ addu   $t6, $t8, $t9
/* 2364 */ andi   $t8, $t7, 0x1
/* 2368 */ lb     $v1, 0x42($t6)
/* 236C */ sll    $t9, $t8, 2
/* 2370 */ addu   $t6, $a1, $t9
/* 2374 */ lw     $t7, 0xC($t6)
/* 2378 */ sll    $t9, $v1, 6
/* 237C */ lw     $a2, 0xA4($sp)
/* 2380 */ addu   $a0, $t7, $t9
/* 2384 */ lwc1   $f4, 0x30($a0)
/* 2388 */ addiu  $s0, $a2, 0x150
/* 238C */ lw     $t1, GOT_D_80092A74($gp)
/* 2390 */ add.s  $f8, $f4, $f6
/* 2394 */ swc1   $f8, 0x14($s0)
/* 2398 */ lwc1   $f10, 0x34($a0)
/* 239C */ swc1   $f10, 0x18($s0)
/* 23A0 */ lwc1   $f16, 0x38($a0)
/* 23A4 */ lwc1   $f18, 0x0($t1)
/* 23A8 */ add.s  $f4, $f16, $f18
/* 23AC */ swc1   $f4, 0x1C($s0)
/* 23B0 */ lw     $t6, 0x50($t2)
/* 23B4 */ lb     $t7, 0xAD($t2)
/* 23B8 */ lwc1   $f8, 0x0($a3)
/* 23BC */ lw     $t8, 0x2C($t6)
/* 23C0 */ lhu    $t6, 0x34($a1)
/* 23C4 */ addu   $t9, $t8, $t7
/* 23C8 */ andi   $t8, $t6, 0x1
/* 23CC */ lb     $v1, 0x2A($t9)
/* 23D0 */ sll    $t7, $t8, 2
/* 23D4 */ addu   $t9, $a1, $t7
/* 23D8 */ lw     $t6, 0xC($t9)
/* 23DC */ sll    $t7, $v1, 6
/* 23E0 */ addu   $a0, $t6, $t7
/* 23E4 */ lwc1   $f6, 0x30($a0)
/* 23E8 */ add.s  $f10, $f6, $f8
/* 23EC */ swc1   $f10, 0x8($s0)
/* 23F0 */ lwc1   $f16, 0x34($a0)
/* 23F4 */ lwc1   $f8, 0x8($s0)
/* 23F8 */ lwc1   $f10, 0x14($s0)
/* 23FC */ swc1   $f16, 0xC($s0)
/* 2400 */ lwc1   $f18, 0x38($a0)
/* 2404 */ lwc1   $f4, 0x0($t1)
/* 2408 */ sub.s  $f0, $f8, $f10
/* 240C */ lwc1   $f16, 0xC($s0)
/* 2410 */ add.s  $f6, $f18, $f4
/* 2414 */ lwc1   $f18, 0x18($s0)
/* 2418 */ mul.s  $f8, $f0, $f0
/* 241C */ swc1   $f0, 0x38($s0)
/* 2420 */ swc1   $f6, 0x10($s0)
/* 2424 */ lwc1   $f4, 0x10($s0)
/* 2428 */ lwc1   $f6, 0x1C($s0)
/* 242C */ sub.s  $f2, $f16, $f18
/* 2430 */ sub.s  $f14, $f4, $f6
/* 2434 */ mul.s  $f10, $f2, $f2
/* 2438 */ swc1   $f2, 0x3C($s0)
/* 243C */ mul.s  $f18, $f14, $f14
/* 2440 */ swc1   $f14, 0x40($s0)
/* 2444 */ lw     $t9, GOT_sqrtf($gp)
/* 2448 */ sw     $v0, 0xC8($sp)
/* 244C */ add.s  $f16, $f8, $f10
/* 2450 */ jalr   $t9
/* 2454 */ add.s  $f12, $f18, $f16
/* 2458 */ mtc1   $zero, $f12
/* 245C */ lw     $gp, 0x28($sp)
/* 2460 */ lw     $t0, 0xC8($sp)
/* 2464 */ c.eq.s $f0, $f12
/* 2468 */ nop
/* 246C */ bc1t   .L2480
/* 2470 */ lui    $at, 0x3F80
/* 2474 */ mtc1   $at, $f4
/* 2478 */ b      .L2488
/* 247C */ div.s  $f2, $f4, $f0
.L2480:
/* 2480 */ swc1   $f12, 0xC0($sp)
/* 2484 */ lwc1   $f2, 0xC0($sp)
.L2488:
/* 2488 */ lwc1   $f6, 0x38($s0)
/* 248C */ lwc1   $f10, 0x3C($s0)
/* 2490 */ lwc1   $f16, 0x40($s0)
/* 2494 */ mul.s  $f8, $f6, $f2
/* 2498 */ lui    $at, 0x4396
/* 249C */ mtc1   $at, $f0
/* 24A0 */ mul.s  $f18, $f10, $f2
/* 24A4 */ lw     $t9, GOT_text($gp)
/* 24A8 */ addiu  $a0, $s0, 0x8
/* 24AC */ mul.s  $f4, $f16, $f2
/* 24B0 */ swc1   $f8, 0x38($s0)
/* 24B4 */ lwc1   $f6, 0x38($s0)
/* 24B8 */ addiu  $t9, $t9, %lo(RobotPatrol_traceBeam)
/* 24BC */ swc1   $f18, 0x3C($s0)
/* 24C0 */ mul.s  $f8, $f6, $f0
/* 24C4 */ addiu  $a1, $sp, 0xE4
/* 24C8 */ swc1   $f4, 0x40($s0)
/* 24CC */ addiu  $a2, $s0, 0x20
/* 24D0 */ addiu  $a3, $s0, 0x2C
/* 24D4 */ swc1   $f8, 0xE4($sp)
/* 24D8 */ lwc1   $f10, 0x3C($s0)
/* 24DC */ lwc1   $f6, 0xE4($sp)
/* 24E0 */ mul.s  $f18, $f10, $f0
/* 24E4 */ swc1   $f18, 0xE8($sp)
/* 24E8 */ lwc1   $f16, 0x40($s0)
/* 24EC */ lwc1   $f18, 0xE8($sp)
/* 24F0 */ mul.s  $f4, $f16, $f0
/* 24F4 */ swc1   $f4, 0xEC($sp)
/* 24F8 */ lwc1   $f8, 0x8($s0)
/* 24FC */ add.s  $f10, $f6, $f8
/* 2500 */ lwc1   $f6, 0xEC($sp)
/* 2504 */ swc1   $f10, 0xE4($sp)
/* 2508 */ lwc1   $f16, 0xC($s0)
/* 250C */ add.s  $f4, $f18, $f16
/* 2510 */ swc1   $f4, 0xE8($sp)
/* 2514 */ lwc1   $f8, 0x10($s0)
/* 2518 */ sw     $t0, 0x10($sp)
/* 251C */ add.s  $f10, $f6, $f8
/* 2520 */ jalr   $t9
/* 2524 */ swc1   $f10, 0xEC($sp)
/* 2528 */ lw     $gp, 0x28($sp)
/* 252C */ lui    $t2, 0x701
/* 2530 */ ori    $t2, $t2, 0x4050
/* 2534 */ lw     $t4, GOT_bss($gp)
/* 2538 */ addiu  $t4, $t4, %lo(bss_4)
/* 253C */ lw     $v1, 0x0($s1)
/* 2540 */ lui    $t8, 0xFD70
/* 2544 */ addiu  $t9, $v1, 0x8
/* 2548 */ sw     $t9, 0x0($s1)
/* 254C */ sw     $t8, 0x0($v1)
/* 2550 */ lw     $t6, 0x0($t4)
/* 2554 */ addiu  $t7, $t6, 0x20
/* 2558 */ sw     $t7, 0x4($v1)
/* 255C */ lw     $v1, 0x0($s1)
/* 2560 */ lui    $t8, 0xF570
/* 2564 */ addiu  $t9, $v1, 0x8
/* 2568 */ sw     $t9, 0x0($s1)
/* 256C */ sw     $t2, 0x4($v1)
/* 2570 */ sw     $t8, 0x0($v1)
/* 2574 */ lw     $v1, 0x0($s1)
/* 2578 */ lui    $t7, 0xE600
/* 257C */ addiu  $t6, $v1, 0x8
/* 2580 */ sw     $t6, 0x0($s1)
/* 2584 */ sw     $zero, 0x4($v1)
/* 2588 */ sw     $t7, 0x0($v1)
/* 258C */ lw     $t0, 0x0($s1)
/* 2590 */ lui    $t8, 0xF300
/* 2594 */ addiu  $t9, $t0, 0x8
/* 2598 */ sw     $t9, 0x0($s1)
/* 259C */ sw     $t8, 0x0($t0)
/* 25A0 */ lw     $a1, 0x0($t4)
/* 25A4 */ lbu    $t6, 0x0($a1)
/* 25A8 */ lbu    $t7, 0x1($a1)
/* 25AC */ multu  $t6, $t7
/* 25B0 */ mflo   $t1
/* 25B4 */ addiu  $t1, $t1, 0x1
/* 25B8 */ sra    $t9, $t1, 1
/* 25BC */ addiu  $t1, $t9, -0x1
/* 25C0 */ slti   $at, $t1, 0x7FF
/* 25C4 */ beql   $at, $zero, .L25D8
/* 25C8 */ addiu  $t3, $zero, 0x7FF
/* 25CC */ b      .L25D8
/* 25D0 */ or     $t3, $t1, $zero
/* 25D4 */ addiu  $t3, $zero, 0x7FF
.L25D8:
/* 25D8 */ andi   $t8, $t3, 0xFFF
/* 25DC */ sll    $t6, $t8, 12
/* 25E0 */ lui    $at, 0x700
/* 25E4 */ or     $t7, $t6, $at
/* 25E8 */ sw     $t7, 0x4($t0)
/* 25EC */ lw     $v1, 0x0($s1)
/* 25F0 */ lui    $t8, 0xE700
/* 25F4 */ addiu  $t9, $v1, 0x8
/* 25F8 */ sw     $t9, 0x0($s1)
/* 25FC */ sw     $zero, 0x4($v1)
/* 2600 */ sw     $t8, 0x0($v1)
/* 2604 */ lw     $v1, 0x0($s1)
/* 2608 */ lui    $at, 0xF568
/* 260C */ or     $a0, $s1, $zero
/* 2610 */ addiu  $t6, $v1, 0x8
/* 2614 */ sw     $t6, 0x0($s1)
/* 2618 */ lw     $t7, 0x0($t4)
/* 261C */ addiu  $a2, $zero, 0xFF
/* 2620 */ addiu  $a3, $zero, 0xFF
/* 2624 */ lbu    $t9, 0x0($t7)
/* 2628 */ addiu  $t8, $t9, 0x7
/* 262C */ sra    $t6, $t8, 3
/* 2630 */ andi   $t7, $t6, 0x1FF
/* 2634 */ sll    $t9, $t7, 9
/* 2638 */ lui    $t6, 0x1
/* 263C */ ori    $t6, $t6, 0x4050
/* 2640 */ or     $t8, $t9, $at
/* 2644 */ sw     $t8, 0x0($v1)
/* 2648 */ sw     $t6, 0x4($v1)
/* 264C */ lw     $v1, 0x0($s1)
/* 2650 */ lui    $t9, 0xF200
/* 2654 */ addiu  $t7, $v1, 0x8
/* 2658 */ sw     $t7, 0x0($s1)
/* 265C */ sw     $t9, 0x0($v1)
/* 2660 */ lw     $a1, 0x0($t4)
/* 2664 */ lbu    $t8, 0x0($a1)
/* 2668 */ addiu  $t6, $t8, -0x1
/* 266C */ sll    $t7, $t6, 2
/* 2670 */ lbu    $t6, 0x1($a1)
/* 2674 */ andi   $t9, $t7, 0xFFF
/* 2678 */ sll    $t8, $t9, 12
/* 267C */ addiu  $t7, $t6, -0x1
/* 2680 */ sll    $t9, $t7, 2
/* 2684 */ andi   $t6, $t9, 0xFFF
/* 2688 */ or     $t7, $t8, $t6
/* 268C */ sw     $t7, 0x4($v1)
/* 2690 */ lw     $v1, 0x0($s1)
/* 2694 */ lw     $ra, GOT_bss($gp)
/* 2698 */ lui    $t8, 0xE800
/* 269C */ addiu  $t9, $v1, 0x8
/* 26A0 */ sw     $t9, 0x0($s1)
/* 26A4 */ sw     $zero, 0x4($v1)
/* 26A8 */ sw     $t8, 0x0($v1)
/* 26AC */ addiu  $ra, $ra, %lo(bss_0)
/* 26B0 */ lw     $v1, 0x0($s1)
/* 26B4 */ lui    $t7, 0xFD18
/* 26B8 */ addiu  $t6, $v1, 0x8
/* 26BC */ sw     $t6, 0x0($s1)
/* 26C0 */ sw     $t7, 0x0($v1)
/* 26C4 */ lw     $t9, 0x0($ra)
/* 26C8 */ addiu  $t8, $t9, 0x20
/* 26CC */ sw     $t8, 0x4($v1)
/* 26D0 */ lw     $v1, 0x0($s1)
/* 26D4 */ lui    $at, 0xF518
/* 26D8 */ addiu  $t6, $v1, 0x8
/* 26DC */ sw     $t6, 0x0($s1)
/* 26E0 */ lw     $t7, 0x0($t4)
/* 26E4 */ lh     $t9, 0x18($t7)
/* 26E8 */ sw     $t2, 0x4($v1)
/* 26EC */ sra    $t8, $t9, 3
/* 26F0 */ andi   $t6, $t8, 0x1FF
/* 26F4 */ or     $t7, $t6, $at
/* 26F8 */ sw     $t7, 0x0($v1)
/* 26FC */ lw     $v1, 0x0($s1)
/* 2700 */ lui    $t8, 0xE600
/* 2704 */ addiu  $t9, $v1, 0x8
/* 2708 */ sw     $t9, 0x0($s1)
/* 270C */ sw     $zero, 0x4($v1)
/* 2710 */ sw     $t8, 0x0($v1)
/* 2714 */ lw     $v1, 0x0($s1)
/* 2718 */ lui    $t7, 0xF300
/* 271C */ addiu  $t6, $v1, 0x8
/* 2720 */ sw     $t6, 0x0($s1)
/* 2724 */ sw     $t7, 0x0($v1)
/* 2728 */ lw     $v0, 0x0($ra)
/* 272C */ or     $t5, $v1, $zero
/* 2730 */ lbu    $t9, 0x0($v0)
/* 2734 */ lbu    $t8, 0x1($v0)
/* 2738 */ multu  $t9, $t8
/* 273C */ mflo   $v1
/* 2740 */ addiu  $v1, $v1, -0x1
/* 2744 */ slti   $at, $v1, 0x7FF
/* 2748 */ beql   $at, $zero, .L275C
/* 274C */ addiu  $t3, $zero, 0x7FF
/* 2750 */ b      .L275C
/* 2754 */ or     $t3, $v1, $zero
/* 2758 */ addiu  $t3, $zero, 0x7FF
.L275C:
/* 275C */ andi   $t6, $t3, 0xFFF
/* 2760 */ sll    $t7, $t6, 12
/* 2764 */ lui    $at, 0x700
/* 2768 */ or     $t9, $t7, $at
/* 276C */ sw     $t9, 0x4($t5)
/* 2770 */ lw     $v1, 0x0($s1)
/* 2774 */ lui    $t6, 0xE700
/* 2778 */ addiu  $t8, $v1, 0x8
/* 277C */ sw     $t8, 0x0($s1)
/* 2780 */ sw     $zero, 0x4($v1)
/* 2784 */ sw     $t6, 0x0($v1)
/* 2788 */ lw     $v1, 0x0($s1)
/* 278C */ lui    $at, 0xF518
/* 2790 */ addiu  $t7, $v1, 0x8
/* 2794 */ sw     $t7, 0x0($s1)
/* 2798 */ lw     $t9, 0x0($ra)
/* 279C */ lbu    $t8, 0x0($t9)
/* 27A0 */ sll    $t6, $t8, 1
/* 27A4 */ addiu  $t7, $t6, 0x7
/* 27A8 */ sra    $t9, $t7, 3
/* 27AC */ andi   $t8, $t9, 0x1FF
/* 27B0 */ lw     $t9, 0x0($t4)
/* 27B4 */ sll    $t6, $t8, 9
/* 27B8 */ or     $t7, $t6, $at
/* 27BC */ lh     $t8, 0x18($t9)
/* 27C0 */ sra    $t6, $t8, 3
/* 27C4 */ andi   $t9, $t6, 0x1FF
/* 27C8 */ lui    $t6, 0x101
/* 27CC */ ori    $t6, $t6, 0x4050
/* 27D0 */ or     $t8, $t7, $t9
/* 27D4 */ sw     $t8, 0x0($v1)
/* 27D8 */ sw     $t6, 0x4($v1)
/* 27DC */ lw     $v1, 0x0($s1)
/* 27E0 */ lui    $t9, 0xF200
/* 27E4 */ lui    $at, 0x100
/* 27E8 */ addiu  $t7, $v1, 0x8
/* 27EC */ sw     $t7, 0x0($s1)
/* 27F0 */ sw     $t9, 0x0($v1)
/* 27F4 */ lw     $v0, 0x0($ra)
/* 27F8 */ lbu    $t8, 0x0($v0)
/* 27FC */ addiu  $t6, $t8, -0x1
/* 2800 */ sll    $t7, $t6, 2
/* 2804 */ andi   $t9, $t7, 0xFFF
/* 2808 */ lbu    $t7, 0x1($v0)
/* 280C */ sll    $t8, $t9, 12
/* 2810 */ or     $t6, $t8, $at
/* 2814 */ addiu  $t9, $t7, -0x1
/* 2818 */ sll    $t8, $t9, 2
/* 281C */ andi   $t7, $t8, 0xFFF
/* 2820 */ or     $t9, $t6, $t7
/* 2824 */ sw     $t9, 0x4($v1)
/* 2828 */ lw     $t9, GOT_dlSetPrimColour($gp)
/* 282C */ addiu  $t8, $zero, 0x55
/* 2830 */ sw     $t8, 0x10($sp)
/* 2834 */ jalr   $t9
/* 2838 */ addiu  $a1, $zero, 0xFF
/* 283C */ lw     $gp, 0x28($sp)
/* 2840 */ lw     $v0, 0x0($s1)
/* 2844 */ lui    $t6, 0xFC61
/* 2848 */ lui    $t7, 0xFF0F
/* 284C */ ori    $t7, $t7, 0xFFFF
/* 2850 */ ori    $t6, $t6, 0x9404
/* 2854 */ sw     $t6, 0x0($v0)
/* 2858 */ sw     $t7, 0x4($v0)
/* 285C */ lw     $t9, GOT_dlSetCombine($gp)
/* 2860 */ or     $a0, $s1, $zero
/* 2864 */ jalr   $t9
/* 2868 */ nop
/* 286C */ lw     $gp, 0x28($sp)
/* 2870 */ lw     $v0, 0x0($s1)
/* 2874 */ lui    $t9, 0xEF18
/* 2878 */ lui    $t8, 0x10
/* 287C */ ori    $t8, $t8, 0x4B50
/* 2880 */ ori    $t9, $t9, 0x2C80
/* 2884 */ sw     $t9, 0x0($v0)
/* 2888 */ sw     $t8, 0x4($v0)
/* 288C */ lw     $t9, GOT_dlSetOtherMode($gp)
/* 2890 */ or     $a0, $s1, $zero
/* 2894 */ jalr   $t9
/* 2898 */ nop
/* 289C */ lwc1   $f0, 0x38($s0)
/* 28A0 */ lwc1   $f2, 0x40($s0)
/* 28A4 */ lw     $gp, 0x28($sp)
/* 28A8 */ mul.s  $f18, $f0, $f0
/* 28AC */ lw     $t9, GOT_sqrtf($gp)
/* 28B0 */ mul.s  $f16, $f2, $f2
/* 28B4 */ jalr   $t9
/* 28B8 */ add.s  $f12, $f18, $f16
/* 28BC */ lw     $gp, 0x28($sp)
/* 28C0 */ swc1   $f0, 0xC0($sp)
/* 28C4 */ lwc1   $f14, 0x40($s0)
/* 28C8 */ lw     $t9, GOT_arctan2f($gp)
/* 28CC */ lwc1   $f12, 0x38($s0)
/* 28D0 */ jalr   $t9
/* 28D4 */ nop
/* 28D8 */ lw     $gp, 0x28($sp)
/* 28DC */ sh     $v0, 0xCC($sp)
/* 28E0 */ lwc1   $f12, 0x3C($s0)
/* 28E4 */ lw     $t9, GOT_arctan2f($gp)
/* 28E8 */ lwc1   $f14, 0xC0($sp)
/* 28EC */ jalr   $t9
/* 28F0 */ nop
/* 28F4 */ negu   $t6, $v0
/* 28F8 */ sh     $t6, 0xCE($sp)
/* 28FC */ sh     $zero, 0xD0($sp)
/* 2900 */ lwc1   $f4, 0x8($s0)
/* 2904 */ lw     $gp, 0x28($sp)
/* 2908 */ mtc1   $zero, $f18
/* 290C */ swc1   $f4, 0xD8($sp)
/* 2910 */ lwc1   $f6, 0xC($s0)
/* 2914 */ lw     $at, GOT_ro($gp)
/* 2918 */ lw     $t9, GOT_camPushTransform($gp)
/* 291C */ swc1   $f6, 0xDC($sp)
/* 2920 */ lwc1   $f8, 0x10($s0)
/* 2924 */ lwc1   $f10, %lo(ro_4C)($at)
/* 2928 */ sw     $zero, 0x14($sp)
/* 292C */ or     $a0, $s1, $zero
/* 2930 */ lw     $a1, 0xFC($sp)
/* 2934 */ addiu  $a2, $sp, 0xCC
/* 2938 */ lui    $a3, 0x3F80
/* 293C */ swc1   $f18, 0x10($sp)
/* 2940 */ swc1   $f8, 0xE0($sp)
/* 2944 */ jalr   $t9
/* 2948 */ swc1   $f10, 0xD4($sp)
/* 294C */ lw     $gp, 0x28($sp)
/* 2950 */ lw     $t7, 0x104($sp)
/* 2954 */ addiu  $a2, $zero, 0x20
/* 2958 */ lw     $t9, GOT_bcopy($gp)
/* 295C */ lw     $a0, GOT_data($gp)
/* 2960 */ lw     $a1, 0x0($t7)
/* 2964 */ jalr   $t9
/* 2968 */ addiu  $a0, $a0, %lo(data_0)
/* 296C */ lw     $gp, 0x28($sp)
/* 2970 */ lw     $v1, 0x0($s1)
/* 2974 */ lui    $t8, 0x100
/* 2978 */ ori    $t8, $t8, 0x4008
/* 297C */ addiu  $t9, $v1, 0x8
/* 2980 */ sw     $t9, 0x0($s1)
/* 2984 */ sw     $t8, 0x0($v1)
/* 2988 */ lw     $t6, 0x100($sp)
/* 298C */ lui    $at, 0x8000
/* 2990 */ or     $a0, $s1, $zero
/* 2994 */ lw     $t7, 0x0($t6)
/* 2998 */ addu   $t9, $t7, $at
/* 299C */ sw     $t9, 0x4($v1)
/* 29A0 */ lw     $t9, GOT_dlTriangles($gp)
/* 29A4 */ lw     $t8, 0x104($sp)
/* 29A8 */ addiu  $a2, $zero, 0x2
/* 29AC */ jalr   $t9
/* 29B0 */ lw     $a1, 0x0($t8)
/* 29B4 */ lwc1   $f16, 0x20($s0)
/* 29B8 */ lwc1   $f4, 0x8($s0)
/* 29BC */ lwc1   $f6, 0x28($s0)
/* 29C0 */ lwc1   $f8, 0x10($s0)
/* 29C4 */ sub.s  $f0, $f16, $f4
/* 29C8 */ lw     $gp, 0x28($sp)
/* 29CC */ sub.s  $f2, $f6, $f8
/* 29D0 */ mul.s  $f10, $f0, $f0
/* 29D4 */ lw     $t9, GOT_sqrtf($gp)
/* 29D8 */ mul.s  $f18, $f2, $f2
/* 29DC */ jalr   $t9
/* 29E0 */ add.s  $f12, $f10, $f18
/* 29E4 */ lw     $gp, 0x28($sp)
/* 29E8 */ swc1   $f0, 0xC0($sp)
/* 29EC */ lh     $a0, 0xCE($sp)
/* 29F0 */ lw     $t9, GOT_mathCosF($gp)
/* 29F4 */ jalr   $t9
/* 29F8 */ nop
/* 29FC */ mtc1   $zero, $f12
/* 2A00 */ lui    $at, 0x4120
/* 2A04 */ mtc1   $at, $f4
/* 2A08 */ c.eq.s $f0, $f12
/* 2A0C */ lw     $gp, 0x28($sp)
/* 2A10 */ addiu  $a2, $zero, 0xCD
/* 2A14 */ addiu  $t0, $zero, 0xFF
/* 2A18 */ bc1t   .L2A2C
/* 2A1C */ trunc.w.s $f6, $f12
/* 2A20 */ lwc1   $f16, 0xC0($sp)
/* 2A24 */ b      .L2A30
/* 2A28 */ div.s  $f2, $f16, $f0
.L2A2C:
/* 2A2C */ mov.s  $f2, $f12
.L2A30:
/* 2A30 */ trunc.w.s $f8, $f12
/* 2A34 */ mfc1   $v0, $f6
/* 2A38 */ mul.s  $f2, $f2, $f4
/* 2A3C */ trunc.w.s $f10, $f12
/* 2A40 */ sh     $v0, 0x0($s2)
/* 2A44 */ mfc1   $v0, $f8
/* 2A48 */ addiu  $t1, $zero, 0x69
/* 2A4C */ sb     $a2, 0xF($s2)
/* 2A50 */ addiu  $a0, $v0, 0xE
/* 2A54 */ mfc1   $v0, $f10
/* 2A58 */ trunc.w.s $f16, $f2
/* 2A5C */ sh     $a0, 0x2($s2)
/* 2A60 */ sh     $v0, 0x4($s2)
/* 2A64 */ trunc.w.s $f18, $f12
/* 2A68 */ sh     $v0, 0x10($s2)
/* 2A6C */ addiu  $a1, $v0, -0xE
/* 2A70 */ sh     $v0, 0x14($s2)
/* 2A74 */ mfc1   $v0, $f18
/* 2A78 */ mfc1   $v1, $f16
/* 2A7C */ sb     $a2, 0x1F($s2)
/* 2A80 */ sh     $a0, 0x22($s2)
/* 2A84 */ sb     $t0, 0xC($s2)
/* 2A88 */ sb     $zero, 0xD($s2)
/* 2A8C */ sb     $zero, 0xE($s2)
/* 2A90 */ sh     $a1, 0x12($s2)
/* 2A94 */ sb     $t0, 0x1C($s2)
/* 2A98 */ sb     $zero, 0x1D($s2)
/* 2A9C */ sb     $zero, 0x1E($s2)
/* 2AA0 */ sb     $t1, 0x2F($s2)
/* 2AA4 */ sb     $t0, 0x2C($s2)
/* 2AA8 */ sb     $zero, 0x2D($s2)
/* 2AAC */ sb     $zero, 0x2E($s2)
/* 2AB0 */ sh     $a1, 0x32($s2)
/* 2AB4 */ sb     $t1, 0x3F($s2)
/* 2AB8 */ sb     $t0, 0x3C($s2)
/* 2ABC */ sb     $zero, 0x3D($s2)
/* 2AC0 */ sb     $zero, 0x3E($s2)
/* 2AC4 */ sh     $v0, 0x20($s2)
/* 2AC8 */ sh     $v0, 0x30($s2)
/* 2ACC */ sh     $v1, 0x24($s2)
/* 2AD0 */ sh     $v1, 0x34($s2)
/* 2AD4 */ lw     $t9, GOT_camPushTransform($gp)
/* 2AD8 */ addiu  $t7, $zero, 0x4000
/* 2ADC */ addiu  $s2, $s2, 0x40
/* 2AE0 */ sh     $t7, 0xD0($sp)
/* 2AE4 */ sw     $zero, 0x14($sp)
/* 2AE8 */ swc1   $f12, 0x10($sp)
/* 2AEC */ lw     $a1, 0xFC($sp)
/* 2AF0 */ or     $a0, $s1, $zero
/* 2AF4 */ addiu  $a2, $sp, 0xCC
/* 2AF8 */ jalr   $t9
/* 2AFC */ lui    $a3, 0x3F80
/* 2B00 */ lw     $gp, 0x28($sp)
/* 2B04 */ lw     $v1, 0x0($s1)
/* 2B08 */ lui    $t8, 0x100
/* 2B0C */ ori    $t8, $t8, 0x4008
/* 2B10 */ addiu  $t9, $v1, 0x8
/* 2B14 */ sw     $t9, 0x0($s1)
/* 2B18 */ sw     $t8, 0x0($v1)
/* 2B1C */ lw     $t6, 0x100($sp)
/* 2B20 */ lui    $at, 0x8000
/* 2B24 */ or     $a0, $s1, $zero
/* 2B28 */ lw     $t7, 0x0($t6)
/* 2B2C */ addu   $t9, $t7, $at
/* 2B30 */ sw     $t9, 0x4($v1)
/* 2B34 */ lw     $t9, GOT_dlTriangles($gp)
/* 2B38 */ lw     $t8, 0x104($sp)
/* 2B3C */ addiu  $a2, $zero, 0x2
/* 2B40 */ jalr   $t9
/* 2B44 */ lw     $a1, 0x0($t8)
/* 2B48 */ lw     $t6, 0x100($sp)
/* 2B4C */ lw     $gp, 0x28($sp)
/* 2B50 */ sw     $s2, 0x0($t6)
/* 2B54 */ lw     $t7, 0x104($sp)
/* 2B58 */ lw     $t9, 0x0($t7)
/* 2B5C */ addiu  $t8, $t9, 0x20
/* 2B60 */ sw     $t8, 0x0($t7)
/* 2B64 */ lbu    $t6, 0x50($s0)
/* 2B68 */ blez   $t6, .L2B90
/* 2B6C */ nop
/* 2B70 */ lw     $t9, GOT_text($gp)
/* 2B74 */ lw     $a0, 0xF0($sp)
/* 2B78 */ or     $a1, $s0, $zero
/* 2B7C */ addiu  $t9, $t9, %lo(RobotPatrol_shoot)
/* 2B80 */ jalr   $t9
/* 2B84 */ nop
/* 2B88 */ lw     $gp, 0x28($sp)
/* 2B8C */ sb     $zero, 0x50($s0)
.L2B90:
/* 2B90 */ lw     $t9, GOT_texResetState($gp)
/* 2B94 */ jalr   $t9
/* 2B98 */ nop
/* 2B9C */ lw     $gp, 0x28($sp)
/* 2BA0 */ or     $a0, $s1, $zero
/* 2BA4 */ lw     $t9, GOT_lightSetPrimColour($gp)
/* 2BA8 */ jalr   $t9
/* 2BAC */ nop
/* 2BB0 */ lw     $gp, 0x28($sp)
/* 2BB4 */ lw     $ra, 0x2C($sp)
.L2BB8:
/* 2BB8 */ lw     $s0, 0x1C($sp)
/* 2BBC */ lw     $s1, 0x20($sp)
/* 2BC0 */ lw     $s2, 0x24($sp)
/* 2BC4 */ jr     $ra
/* 2BC8 */ addiu  $sp, $sp, 0xF0

# end of the beam at the target, a wall or its full length
glabel RobotPatrol_traceBeam
/* 2BCC */ lui    $gp, 0x0
/* 2BD0 */ ori    $gp, $gp, 0x0
/* 2BD4 */ nop
/* 2BD8 */ addiu  $sp, $sp, -0x98
/* 2BDC */ sw     $s2, 0x24($sp)
/* 2BE0 */ sw     $s1, 0x20($sp)
/* 2BE4 */ sw     $s0, 0x1C($sp)
/* 2BE8 */ or     $s0, $a1, $zero
/* 2BEC */ or     $s1, $a2, $zero
/* 2BF0 */ or     $s2, $a3, $zero
/* 2BF4 */ sw     $ra, 0x2C($sp)
/* 2BF8 */ sw     $gp, 0x28($sp)
/* 2BFC */ lwc1   $f4, 0x0($s0)
/* 2C00 */ lwc1   $f6, 0x0($a0)
/* 2C04 */ lw     $t9, GOT_sqrtf($gp)
/* 2C08 */ sub.s  $f8, $f4, $f6
/* 2C0C */ swc1   $f8, 0x44($sp)
/* 2C10 */ lwc1   $f16, 0x4($a0)
/* 2C14 */ lwc1   $f10, 0x4($s0)
/* 2C18 */ sub.s  $f18, $f10, $f16
/* 2C1C */ lwc1   $f10, 0x44($sp)
/* 2C20 */ swc1   $f18, 0x48($sp)
/* 2C24 */ lwc1   $f6, 0x8($a0)
/* 2C28 */ lwc1   $f4, 0x8($s0)
/* 2C2C */ mul.s  $f16, $f10, $f10
/* 2C30 */ lwc1   $f18, 0x48($sp)
/* 2C34 */ sub.s  $f8, $f4, $f6
/* 2C38 */ sw     $a0, 0x98($sp)
/* 2C3C */ mul.s  $f4, $f18, $f18
/* 2C40 */ swc1   $f8, 0x4C($sp)
/* 2C44 */ lwc1   $f8, 0x4C($sp)
/* 2C48 */ mul.s  $f10, $f8, $f8
/* 2C4C */ add.s  $f6, $f16, $f4
/* 2C50 */ jalr   $t9
/* 2C54 */ add.s  $f12, $f10, $f6
/* 2C58 */ mtc1   $zero, $f18
/* 2C5C */ lw     $gp, 0x28($sp)
/* 2C60 */ mov.s  $f2, $f0
/* 2C64 */ c.eq.s $f0, $f18
/* 2C68 */ lui    $at, 0x3F80
/* 2C6C */ lwc1   $f4, 0x44($sp)
/* 2C70 */ bc1t   .L2C84
/* 2C74 */ nop
/* 2C78 */ mtc1   $at, $f16
/* 2C7C */ nop
/* 2C80 */ div.s  $f2, $f16, $f0
.L2C84:
/* 2C84 */ mul.s  $f8, $f4, $f2
/* 2C88 */ lwc1   $f10, 0x48($sp)
/* 2C8C */ lwc1   $f18, 0x4C($sp)
/* 2C90 */ lw     $t9, GOT_voxWorldToCell($gp)
/* 2C94 */ mul.s  $f6, $f10, $f2
/* 2C98 */ lw     $a0, 0x98($sp)
/* 2C9C */ addiu  $a1, $sp, 0x90
/* 2CA0 */ mul.s  $f16, $f18, $f2
/* 2CA4 */ swc1   $f8, 0x44($sp)
/* 2CA8 */ swc1   $f6, 0x48($sp)
/* 2CAC */ jalr   $t9
/* 2CB0 */ swc1   $f16, 0x4C($sp)
/* 2CB4 */ lw     $gp, 0x28($sp)
/* 2CB8 */ or     $a0, $s0, $zero
/* 2CBC */ addiu  $a1, $sp, 0x88
/* 2CC0 */ lw     $t9, GOT_voxWorldToCell($gp)
/* 2CC4 */ jalr   $t9
/* 2CC8 */ nop
/* 2CCC */ lwc1   $f4, 0x0($s0)
/* 2CD0 */ lw     $a0, 0xA8($sp)
/* 2CD4 */ lui    $at, 0x3F80
/* 2CD8 */ swc1   $f4, 0x5C($sp)
/* 2CDC */ lwc1   $f8, 0x4($s0)
/* 2CE0 */ mtc1   $at, $f6
/* 2CE4 */ lw     $gp, 0x28($sp)
/* 2CE8 */ swc1   $f8, 0x60($sp)
/* 2CEC */ lwc1   $f10, 0x8($s0)
/* 2CF0 */ swc1   $f6, 0x38($sp)
/* 2CF4 */ beqz   $a0, .L2D2C
/* 2CF8 */ swc1   $f10, 0x64($sp)
/* 2CFC */ lw     $t9, GOT_hitCheckLine($gp)
/* 2D00 */ addiu  $t6, $sp, 0x38
/* 2D04 */ sw     $t6, 0x10($sp)
/* 2D08 */ lw     $a1, 0x98($sp)
/* 2D0C */ or     $a2, $s0, $zero
/* 2D10 */ jalr   $t9
/* 2D14 */ addiu  $a3, $sp, 0x5C
/* 2D18 */ sll    $v1, $v0, 24
/* 2D1C */ sra    $t7, $v1, 24
/* 2D20 */ or     $v1, $t7, $zero
/* 2D24 */ b      .L2D30
/* 2D28 */ lw     $gp, 0x28($sp)
.L2D2C:
/* 2D2C */ or     $v1, $zero, $zero
.L2D30:
/* 2D30 */ lwc1   $f18, 0x0($s0)
/* 2D34 */ addiu  $a0, $sp, 0x90
/* 2D38 */ addiu  $a1, $sp, 0x88
/* 2D3C */ swc1   $f18, 0x0($s1)
/* 2D40 */ lwc1   $f16, 0x4($s0)
/* 2D44 */ addiu  $a2, $sp, 0x80
/* 2D48 */ or     $a3, $zero, $zero
/* 2D4C */ swc1   $f16, 0x4($s1)
/* 2D50 */ lwc1   $f4, 0x8($s0)
/* 2D54 */ swc1   $f4, 0x8($s1)
/* 2D58 */ lwc1   $f8, 0x0($s0)
/* 2D5C */ swc1   $f8, 0x0($s2)
/* 2D60 */ lwc1   $f10, 0x4($s0)
/* 2D64 */ swc1   $f10, 0x4($s2)
/* 2D68 */ lwc1   $f6, 0x8($s0)
/* 2D6C */ swc1   $f6, 0x8($s2)
/* 2D70 */ lw     $t9, GOT_voxLineOfSight($gp)
/* 2D74 */ sb     $v1, 0x42($sp)
/* 2D78 */ sw     $zero, 0x10($sp)
/* 2D7C */ jalr   $t9
/* 2D80 */ nop
/* 2D84 */ lw     $gp, 0x28($sp)
/* 2D88 */ bnez   $v0, .L2DDC
/* 2D8C */ lb     $v1, 0x42($sp)
/* 2D90 */ lw     $t9, GOT_voxCellToWorld($gp)
/* 2D94 */ addiu  $a0, $sp, 0x68
/* 2D98 */ addiu  $a1, $sp, 0x80
/* 2D9C */ jalr   $t9
/* 2DA0 */ sb     $v1, 0x42($sp)
/* 2DA4 */ lui    $at, 0x41A0
/* 2DA8 */ mtc1   $at, $f0
/* 2DAC */ lwc1   $f18, 0x44($sp)
/* 2DB0 */ lwc1   $f4, 0x48($sp)
/* 2DB4 */ lwc1   $f10, 0x4C($sp)
/* 2DB8 */ mul.s  $f16, $f18, $f0
/* 2DBC */ lw     $gp, 0x28($sp)
/* 2DC0 */ lb     $v1, 0x42($sp)
/* 2DC4 */ mul.s  $f8, $f4, $f0
/* 2DC8 */ nop
/* 2DCC */ mul.s  $f6, $f10, $f0
/* 2DD0 */ swc1   $f16, 0x44($sp)
/* 2DD4 */ swc1   $f8, 0x48($sp)
/* 2DD8 */ swc1   $f6, 0x4C($sp)
.L2DDC:
/* 2DDC */ lwc1   $f18, 0x54($sp)
/* 2DE0 */ lui    $at, 0x3F80
/* 2DE4 */ or     $v0, $zero, $zero
/* 2DE8 */ swc1   $f18, 0x4($s2)
/* 2DEC */ lwc1   $f16, 0x58($sp)
/* 2DF0 */ beqz   $v1, .L2E50
/* 2DF4 */ swc1   $f16, 0x8($s2)
/* 2DF8 */ lwc1   $f4, 0x38($sp)
/* 2DFC */ mtc1   $at, $f8
/* 2E00 */ lwc1   $f10, 0x5C($sp)
/* 2E04 */ lwc1   $f16, 0x50($sp)
/* 2E08 */ c.lt.s $f4, $f8
/* 2E0C */ nop
/* 2E10 */ bc1fl  .L2E38
/* 2E14 */ swc1   $f16, 0x0($s1)
/* 2E18 */ swc1   $f10, 0x0($s1)
/* 2E1C */ lwc1   $f6, 0x60($sp)
/* 2E20 */ addiu  $v0, $zero, 0x1
/* 2E24 */ swc1   $f6, 0x4($s1)
/* 2E28 */ lwc1   $f18, 0x64($sp)
/* 2E2C */ b      .L2E50
/* 2E30 */ swc1   $f18, 0x8($s1)
/* 2E34 */ swc1   $f16, 0x0($s1)
.L2E38:
/* 2E38 */ lwc1   $f4, 0x54($sp)
/* 2E3C */ addiu  $v0, $zero, 0x2
/* 2E40 */ swc1   $f4, 0x4($s1)
/* 2E44 */ lwc1   $f8, 0x58($sp)
/* 2E48 */ b      .L2E50
/* 2E4C */ swc1   $f8, 0x8($s1)
.L2E50:
/* 2E50 */ lw     $ra, 0x2C($sp)
/* 2E54 */ lw     $s0, 0x1C($sp)
/* 2E58 */ lw     $s1, 0x20($sp)
/* 2E5C */ lw     $s2, 0x24($sp)
/* 2E60 */ jr     $ra
/* 2E64 */ addiu  $sp, $sp, 0x98

# turns head and gun to where the target will be, or looks around
glabel RobotPatrol_aimGun
/* 2E68 */ lui    $gp, 0x0
/* 2E6C */ ori    $gp, $gp, 0x0
/* 2E70 */ nop
/* 2E74 */ addiu  $sp, $sp, -0x58
/* 2E78 */ sw     $ra, 0x1C($sp)
/* 2E7C */ sw     $gp, 0x18($sp)
/* 2E80 */ sw     $a0, 0x58($sp)
/* 2E84 */ sw     $a1, 0x5C($sp)
/* 2E88 */ lw     $t9, GOT_objFindJoint($gp)
/* 2E8C */ lw     $a0, 0x58($sp)
/* 2E90 */ or     $a1, $zero, $zero
/* 2E94 */ jalr   $t9
/* 2E98 */ sw     $a2, 0x60($sp)
/* 2E9C */ lw     $gp, 0x18($sp)
/* 2EA0 */ sw     $v0, 0x34($sp)
/* 2EA4 */ lw     $a0, 0x58($sp)
/* 2EA8 */ lw     $t9, GOT_objFindJoint($gp)
/* 2EAC */ addiu  $a1, $zero, 0x1
/* 2EB0 */ jalr   $t9
/* 2EB4 */ nop
/* 2EB8 */ lw     $a2, 0x60($sp)
/* 2EBC */ sw     $v0, 0x30($sp)
/* 2EC0 */ lw     $gp, 0x18($sp)
/* 2EC4 */ lw     $v1, 0x0($a2)
/* 2EC8 */ beqz   $v1, .L2FA4
/* 2ECC */ lui    $at, 0x41C8
/* 2ED0 */ mtc1   $at, $f0
/* 2ED4 */ lwc1   $f4, 0x24($v1)
/* 2ED8 */ mul.s  $f6, $f4, $f0
/* 2EDC */ swc1   $f6, 0x24($sp)
/* 2EE0 */ lw     $t6, 0x0($a2)
/* 2EE4 */ lwc1   $f4, 0x24($sp)
/* 2EE8 */ lwc1   $f8, 0x28($t6)
/* 2EEC */ mul.s  $f10, $f8, $f0
/* 2EF0 */ swc1   $f10, 0x28($sp)
/* 2EF4 */ lw     $t7, 0x0($a2)
/* 2EF8 */ lwc1   $f10, 0x28($sp)
/* 2EFC */ lwc1   $f16, 0x2C($t7)
/* 2F00 */ mul.s  $f18, $f16, $f0
/* 2F04 */ swc1   $f18, 0x2C($sp)
/* 2F08 */ lw     $t8, 0x0($a2)
/* 2F0C */ lwc1   $f6, 0xC($t8)
/* 2F10 */ add.s  $f8, $f4, $f6
/* 2F14 */ lwc1   $f4, 0x2C($sp)
/* 2F18 */ swc1   $f8, 0x24($sp)
/* 2F1C */ lw     $t9, 0x0($a2)
/* 2F20 */ lwc1   $f16, 0x10($t9)
/* 2F24 */ lw     $t9, GOT_sqrtf($gp)
/* 2F28 */ add.s  $f18, $f10, $f16
/* 2F2C */ swc1   $f18, 0x28($sp)
/* 2F30 */ lw     $t2, 0x0($a2)
/* 2F34 */ lwc1   $f6, 0x14($t2)
/* 2F38 */ add.s  $f10, $f4, $f6
/* 2F3C */ swc1   $f10, 0x2C($sp)
/* 2F40 */ lwc1   $f4, 0x18($a2)
/* 2F44 */ lwc1   $f16, 0x14($a2)
/* 2F48 */ sub.s  $f6, $f18, $f4
/* 2F4C */ sub.s  $f2, $f8, $f16
/* 2F50 */ swc1   $f6, 0x3C($sp)
/* 2F54 */ lwc1   $f8, 0x1C($a2)
/* 2F58 */ sw     $a2, 0x60($sp)
/* 2F5C */ mul.s  $f16, $f2, $f2
/* 2F60 */ sub.s  $f14, $f10, $f8
/* 2F64 */ swc1   $f2, 0x40($sp)
/* 2F68 */ mul.s  $f18, $f14, $f14
/* 2F6C */ swc1   $f14, 0x38($sp)
/* 2F70 */ jalr   $t9
/* 2F74 */ add.s  $f12, $f16, $f18
/* 2F78 */ lw     $gp, 0x18($sp)
/* 2F7C */ lwc1   $f12, 0x3C($sp)
/* 2F80 */ mov.s  $f14, $f0
/* 2F84 */ lw     $t9, GOT_arctan2f($gp)
/* 2F88 */ jalr   $t9
/* 2F8C */ nop
/* 2F90 */ lw     $a2, 0x60($sp)
/* 2F94 */ lw     $gp, 0x18($sp)
/* 2F98 */ negu   $a1, $v0
/* 2F9C */ b      .L2FAC
/* 2FA0 */ lh     $a0, 0x4A($a2)
.L2FA4:
/* 2FA4 */ lh     $a0, 0x4A($a2)
/* 2FA8 */ or     $a1, $a0, $zero
.L2FAC:
/* 2FAC */ lh     $t0, 0x48($a2)
/* 2FB0 */ lh     $t3, 0x4C($a2)
/* 2FB4 */ ori    $v0, $zero, 0x8001
/* 2FB8 */ andi   $t4, $t0, 0xFFFF
/* 2FBC */ subu   $v1, $t3, $t4
/* 2FC0 */ slt    $at, $v1, $v0
/* 2FC4 */ bnez   $at, .L2FD8
/* 2FC8 */ andi   $t5, $a0, 0xFFFF
/* 2FCC */ lui    $at, 0xFFFF
/* 2FD0 */ ori    $at, $at, 0x1
/* 2FD4 */ addu   $v1, $v1, $at
.L2FD8:
/* 2FD8 */ slti   $at, $v1, -0x8000
/* 2FDC */ beqz   $at, .L2FEC
/* 2FE0 */ subu   $a3, $a1, $t5
/* 2FE4 */ ori    $at, $zero, 0xFFFF
/* 2FE8 */ addu   $v1, $v1, $at
.L2FEC:
/* 2FEC */ slt    $at, $a3, $v0
/* 2FF0 */ bnez   $at, .L3000
/* 2FF4 */ lui    $at, 0xFFFF
/* 2FF8 */ ori    $at, $at, 0x1
/* 2FFC */ addu   $a3, $a3, $at
.L3000:
/* 3000 */ slti   $at, $a3, -0x8000
/* 3004 */ beqz   $at, .L3014
/* 3008 */ or     $a0, $zero, $zero
/* 300C */ ori    $at, $zero, 0xFFFF
/* 3010 */ addu   $a3, $a3, $at
.L3014:
/* 3014 */ lbu    $v0, 0x4F($a2)
/* 3018 */ addiu  $at, $zero, 0x1
/* 301C */ or     $a1, $zero, $zero
/* 3020 */ beqz   $v0, .L30CC
/* 3024 */ nop
/* 3028 */ beq    $v0, $at, .L307C
/* 302C */ addiu  $at, $zero, 0x2
/* 3030 */ bne    $v0, $at, .L30CC
/* 3034 */ lwc1   $f12, 0x40($sp)
/* 3038 */ lw     $t9, GOT_arctan2f($gp)
/* 303C */ lwc1   $f14, 0x38($sp)
/* 3040 */ neg.s  $f12, $f12
/* 3044 */ sw     $v1, 0x54($sp)
/* 3048 */ sw     $a2, 0x60($sp)
/* 304C */ sw     $a3, 0x48($sp)
/* 3050 */ jalr   $t9
/* 3054 */ neg.s  $f14, $f14
/* 3058 */ lw     $a2, 0x60($sp)
/* 305C */ lw     $gp, 0x18($sp)
/* 3060 */ lw     $v1, 0x54($sp)
/* 3064 */ lw     $a3, 0x48($sp)
/* 3068 */ addiu  $a0, $zero, 0x800
/* 306C */ addiu  $a1, $zero, 0x800
/* 3070 */ sh     $v0, 0x4C($a2)
/* 3074 */ b      .L30CC
/* 3078 */ lh     $t0, 0x48($a2)
.L307C:
/* 307C */ slti   $at, $v1, -0xFF
/* 3080 */ bnez   $at, .L30C0
/* 3084 */ slti   $at, $v1, 0x100
/* 3088 */ beqz   $at, .L30C0
/* 308C */ or     $a0, $zero, $zero
/* 3090 */ lw     $t9, GOT_mathRnd($gp)
/* 3094 */ ori    $a1, $zero, 0xFFFF
/* 3098 */ sw     $v1, 0x54($sp)
/* 309C */ sw     $a2, 0x60($sp)
/* 30A0 */ jalr   $t9
/* 30A4 */ sw     $a3, 0x48($sp)
/* 30A8 */ lw     $a2, 0x60($sp)
/* 30AC */ lw     $gp, 0x18($sp)
/* 30B0 */ lw     $v1, 0x54($sp)
/* 30B4 */ lw     $a3, 0x48($sp)
/* 30B8 */ sh     $v0, 0x4C($a2)
/* 30BC */ lh     $t0, 0x48($a2)
.L30C0:
/* 30C0 */ addiu  $a0, $zero, 0x200
/* 30C4 */ b      .L30CC
/* 30C8 */ addiu  $a1, $zero, 0x200
.L30CC:
/* 30CC */ lw     $t1, GOT_D_8008C950($gp)
/* 30D0 */ negu   $v0, $a0
/* 30D4 */ lbu    $t6, 0x0($t1)
/* 30D8 */ multu  $v1, $t6
/* 30DC */ mflo   $v1
/* 30E0 */ sra    $t7, $v1, 3
/* 30E4 */ slt    $at, $a0, $t7
/* 30E8 */ beqz   $at, .L30F4
/* 30EC */ or     $v1, $t7, $zero
/* 30F0 */ or     $v1, $a0, $zero
.L30F4:
/* 30F4 */ slt    $at, $v1, $v0
/* 30F8 */ beql   $at, $zero, .L3108
/* 30FC */ addu   $t8, $t0, $v1
/* 3100 */ or     $v1, $v0, $zero
/* 3104 */ addu   $t8, $t0, $v1
.L3108:
/* 3108 */ sh     $t8, 0x48($a2)
/* 310C */ lbu    $t9, 0x0($t1)
/* 3110 */ negu   $v0, $a1
/* 3114 */ multu  $a3, $t9
/* 3118 */ mflo   $a3
/* 311C */ sra    $t2, $a3, 2
/* 3120 */ slt    $at, $a1, $t2
/* 3124 */ beqz   $at, .L3130
/* 3128 */ or     $a3, $t2, $zero
/* 312C */ or     $a3, $a1, $zero
.L3130:
/* 3130 */ slt    $at, $a3, $v0
/* 3134 */ beql   $at, $zero, .L3144
/* 3138 */ lh     $t3, 0x4A($a2)
/* 313C */ or     $a3, $v0, $zero
/* 3140 */ lh     $t3, 0x4A($a2)
.L3144:
/* 3144 */ lh     $t5, 0x48($a2)
/* 3148 */ addiu  $t8, $zero, 0x238C
/* 314C */ addu   $t4, $t3, $a3
/* 3150 */ sh     $t4, 0x4A($a2)
/* 3154 */ lw     $t6, 0x34($sp)
/* 3158 */ sh     $t5, 0x2($t6)
/* 315C */ lh     $t7, 0x4A($a2)
/* 3160 */ lw     $t2, 0x30($sp)
/* 3164 */ subu   $t9, $t8, $t7
/* 3168 */ sh     $t9, 0x0($t2)
/* 316C */ lw     $ra, 0x1C($sp)
/* 3170 */ jr     $ra
/* 3174 */ addiu  $sp, $sp, 0x58

# sets the mode of the gun and its target
glabel RobotPatrol_setGunTarget
/* 3178 */ sb     $a1, 0x4F($a0)
/* 317C */ sw     $a2, 0x0($a0)
/* 3180 */ jr     $ra
/* 3184 */ nop

# makes its RobotBeam object with the light spot
glabel RobotPatrol_createLight
/* 3188 */ lui    $gp, 0x0
/* 318C */ ori    $gp, $gp, 0x0
/* 3190 */ nop
/* 3194 */ addiu  $sp, $sp, -0x80
/* 3198 */ sw     $s2, 0x24($sp)
/* 319C */ sw     $s0, 0x1C($sp)
/* 31A0 */ or     $s0, $a2, $zero
/* 31A4 */ or     $s2, $a0, $zero
/* 31A8 */ sw     $ra, 0x2C($sp)
/* 31AC */ sw     $gp, 0x28($sp)
/* 31B0 */ sw     $s1, 0x20($sp)
/* 31B4 */ sw     $a1, 0x84($sp)
/* 31B8 */ lw     $t9, GOT_objNewPlacement($gp)
/* 31BC */ addiu  $a0, $zero, 0x18
/* 31C0 */ addiu  $a1, $zero, 0xAC
/* 31C4 */ jalr   $t9
/* 31C8 */ nop
/* 31CC */ lw     $gp, 0x28($sp)
/* 31D0 */ or     $s1, $v0, $zero
/* 31D4 */ lw     $a0, 0x4C($s2)
/* 31D8 */ lw     $t9, GOT_bcopy($gp)
/* 31DC */ or     $a1, $v0, $zero
/* 31E0 */ addiu  $a2, $zero, 0x18
/* 31E4 */ jalr   $t9
/* 31E8 */ nop
/* 31EC */ lw     $gp, 0x28($sp)
/* 31F0 */ addiu  $v0, $zero, 0x78
/* 31F4 */ addiu  $t6, $zero, 0x8
/* 31F8 */ addiu  $t7, $zero, 0x4
/* 31FC */ addiu  $t8, $zero, 0xAC
/* 3200 */ sb     $t6, 0x4($s1)
/* 3204 */ sb     $t7, 0x5($s1)
/* 3208 */ sb     $v0, 0x6($s1)
/* 320C */ sb     $v0, 0x7($s1)
/* 3210 */ sh     $t8, 0x0($s1)
/* 3214 */ lw     $t9, 0x30($s2)
/* 3218 */ or     $a0, $s1, $zero
/* 321C */ or     $a1, $zero, $zero
/* 3220 */ sw     $t9, 0x10($sp)
/* 3224 */ lw     $t9, GOT_objSetupObject($gp)
/* 3228 */ addiu  $a2, $zero, -0x1
/* 322C */ addiu  $a3, $zero, -0x1
/* 3230 */ jalr   $t9
/* 3234 */ nop
/* 3238 */ lwc1   $f4, 0xC($s2)
/* 323C */ lw     $gp, 0x28($sp)
/* 3240 */ or     $s1, $v0, $zero
/* 3244 */ swc1   $f4, 0xC($v0)
/* 3248 */ lwc1   $f6, 0x10($s2)
/* 324C */ or     $a0, $v0, $zero
/* 3250 */ addiu  $a1, $v0, 0x18
/* 3254 */ swc1   $f6, 0x10($v0)
/* 3258 */ lwc1   $f8, 0x14($s2)
/* 325C */ addiu  $a2, $v0, 0x1C
/* 3260 */ addiu  $a3, $v0, 0x20
/* 3264 */ swc1   $f8, 0x14($v0)
/* 3268 */ lw     $t9, GOT_objGetWorldPosition($gp)
/* 326C */ jalr   $t9
/* 3270 */ nop
/* 3274 */ lw     $t0, 0x50($s2)
/* 3278 */ lw     $gp, 0x28($sp)
/* 327C */ mtc1   $zero, $f0
/* 3280 */ lw     $t1, 0x2C($t0)
/* 3284 */ lui    $at, 0x3F80
/* 3288 */ mtc1   $at, $f10
/* 328C */ lh     $t2, 0xC($t1)
/* 3290 */ addiu  $a0, $sp, 0x64
/* 3294 */ addiu  $a1, $s0, 0x8
/* 3298 */ sh     $t2, 0x64($sp)
/* 329C */ lw     $t3, 0x50($s2)
/* 32A0 */ lw     $t4, 0x2C($t3)
/* 32A4 */ lh     $t5, 0xE($t4)
/* 32A8 */ sh     $t5, 0x66($sp)
/* 32AC */ lw     $t6, 0x50($s2)
/* 32B0 */ lw     $t7, 0x2C($t6)
/* 32B4 */ lh     $t8, 0x10($t7)
/* 32B8 */ sh     $t8, 0x68($sp)
/* 32BC */ swc1   $f0, 0x8($s0)
/* 32C0 */ swc1   $f0, 0x10($s0)
/* 32C4 */ swc1   $f10, 0xC($s0)
/* 32C8 */ lw     $t9, GOT_vec3fRotate($gp)
/* 32CC */ jalr   $t9
/* 32D0 */ nop
/* 32D4 */ lw     $v0, 0x64($s1)
/* 32D8 */ lw     $gp, 0x28($sp)
/* 32DC */ beql   $v0, $zero, .L3324
/* 32E0 */ sw     $s1, 0x4($s0)
/* 32E4 */ lw     $t9, 0x30($v0)
/* 32E8 */ addiu  $v1, $zero, 0xFF
/* 32EC */ addiu  $t1, $zero, 0x3C
/* 32F0 */ ori    $t0, $t9, 0x1F0
/* 32F4 */ sw     $t0, 0x30($v0)
/* 32F8 */ lwc1   $f16, 0x8($s0)
/* 32FC */ swc1   $f16, 0x14($v0)
/* 3300 */ lwc1   $f18, 0xC($s0)
/* 3304 */ swc1   $f18, 0x18($v0)
/* 3308 */ lwc1   $f4, 0x10($s0)
/* 330C */ sb     $v1, 0x3C($v0)
/* 3310 */ sb     $v1, 0x3D($v0)
/* 3314 */ sb     $v1, 0x3E($v0)
/* 3318 */ sb     $t1, 0x3F($v0)
/* 331C */ swc1   $f4, 0x1C($v0)
/* 3320 */ sw     $s1, 0x4($s0)
.L3324:
/* 3324 */ lw     $t9, GOT_bzero($gp)
/* 3328 */ addiu  $a0, $sp, 0x3C
/* 332C */ addiu  $a1, $zero, 0x28
/* 3330 */ jalr   $t9
/* 3334 */ nop
/* 3338 */ addiu  $t2, $zero, 0x15
/* 333C */ addiu  $t3, $zero, 0xFF
/* 3340 */ sb     $t2, 0x4E($sp)
/* 3344 */ sb     $t3, 0x55($sp)
/* 3348 */ addiu  $t4, $zero, 0xFF
/* 334C */ ori    $t5, $zero, 0xFFFE
/* 3350 */ addiu  $t6, $zero, 0x1
/* 3354 */ addiu  $t7, $zero, -0xA
/* 3358 */ addiu  $t8, $zero, 0x46
/* 335C */ addiu  $t9, $zero, 0xA
/* 3360 */ addiu  $t0, $zero, 0xFF
/* 3364 */ addiu  $t1, $zero, 0x2
/* 3368 */ addiu  $t2, $zero, 0xF
/* 336C */ addiu  $t3, $zero, 0x8
/* 3370 */ sb     $zero, 0x54($sp)
/* 3374 */ sb     $t4, 0x56($sp)
/* 3378 */ sh     $t5, 0x4C($sp)
/* 337C */ sb     $t6, 0x58($sp)
/* 3380 */ sh     $zero, 0x40($sp)
/* 3384 */ sh     $t7, 0x42($sp)
/* 3388 */ sh     $zero, 0x44($sp)
/* 338C */ sh     $t8, 0x46($sp)
/* 3390 */ sh     $t9, 0x48($sp)
/* 3394 */ sb     $t0, 0x59($sp)
/* 3398 */ sb     $t1, 0x5E($sp)
/* 339C */ sb     $t2, 0x5B($sp)
/* 33A0 */ sb     $t3, 0x5C($sp)
/* 33A4 */ sh     $zero, 0x3C($sp)
/* 33A8 */ lbu    $t4, 0xD6($s2)
/* 33AC */ lw     $gp, 0x28($sp)
/* 33B0 */ sh     $zero, 0x18($s0)
/* 33B4 */ sh     $zero, 0x16($s0)
/* 33B8 */ sb     $t4, 0x1A($s0)
/* 33BC */ lw     $ra, 0x2C($sp)
/* 33C0 */ lw     $s0, 0x1C($sp)
/* 33C4 */ lw     $s1, 0x20($sp)
/* 33C8 */ lw     $s2, 0x24($sp)
/* 33CC */ jr     $ra
/* 33D0 */ addiu  $sp, $sp, 0x80

# swings the light cone, ends it at walls, pulses the colour
glabel RobotPatrol_updateLight
/* 33D4 */ lui    $gp, 0x0
/* 33D8 */ ori    $gp, $gp, 0x0
/* 33DC */ nop
/* 33E0 */ addiu  $sp, $sp, -0x80
/* 33E4 */ lui    $at, 0x4348
/* 33E8 */ sw     $s0, 0x20($sp)
/* 33EC */ mtc1   $at, $f0
/* 33F0 */ or     $s0, $a2, $zero
/* 33F4 */ sw     $ra, 0x2C($sp)
/* 33F8 */ sw     $gp, 0x28($sp)
/* 33FC */ sw     $s1, 0x24($sp)
/* 3400 */ sw     $a0, 0x80($sp)
/* 3404 */ sw     $a1, 0x84($sp)
/* 3408 */ lw     $s1, 0x4($s0)
/* 340C */ lw     $t9, GOT_voxWorldToCell($gp)
/* 3410 */ addiu  $a1, $sp, 0x58
/* 3414 */ lw     $v1, 0x64($s1)
/* 3418 */ addiu  $a0, $s1, 0xC
/* 341C */ lwc1   $f4, 0x14($v1)
/* 3420 */ neg.s  $f6, $f4
/* 3424 */ swc1   $f6, 0x60($sp)
/* 3428 */ lwc1   $f8, 0x18($v1)
/* 342C */ lwc1   $f4, 0x60($sp)
/* 3430 */ neg.s  $f10, $f8
/* 3434 */ mul.s  $f6, $f4, $f0
/* 3438 */ swc1   $f10, 0x64($sp)
/* 343C */ lwc1   $f16, 0x1C($v1)
/* 3440 */ lwc1   $f8, 0x64($sp)
/* 3444 */ neg.s  $f18, $f16
/* 3448 */ mul.s  $f10, $f8, $f0
/* 344C */ swc1   $f18, 0x68($sp)
/* 3450 */ lwc1   $f16, 0x68($sp)
/* 3454 */ swc1   $f6, 0x6C($sp)
/* 3458 */ mul.s  $f18, $f16, $f0
/* 345C */ swc1   $f10, 0x70($sp)
/* 3460 */ swc1   $f18, 0x74($sp)
/* 3464 */ lwc1   $f4, 0xC($s1)
/* 3468 */ add.s  $f8, $f6, $f4
/* 346C */ swc1   $f8, 0x6C($sp)
/* 3470 */ lwc1   $f16, 0x10($s1)
/* 3474 */ add.s  $f6, $f10, $f16
/* 3478 */ swc1   $f6, 0x70($sp)
/* 347C */ lwc1   $f4, 0x14($s1)
/* 3480 */ sw     $v1, 0x44($sp)
/* 3484 */ add.s  $f8, $f18, $f4
/* 3488 */ jalr   $t9
/* 348C */ swc1   $f8, 0x74($sp)
/* 3490 */ lw     $gp, 0x28($sp)
/* 3494 */ addiu  $a0, $sp, 0x6C
/* 3498 */ addiu  $a1, $sp, 0x50
/* 349C */ lw     $t9, GOT_voxWorldToCell($gp)
/* 34A0 */ jalr   $t9
/* 34A4 */ nop
/* 34A8 */ lw     $gp, 0x28($sp)
/* 34AC */ addiu  $a0, $sp, 0x58
/* 34B0 */ addiu  $a1, $sp, 0x50
/* 34B4 */ lw     $t9, GOT_voxLineOfSight($gp)
/* 34B8 */ addiu  $a2, $sp, 0x48
/* 34BC */ or     $a3, $zero, $zero
/* 34C0 */ jalr   $t9
/* 34C4 */ sw     $zero, 0x10($sp)
/* 34C8 */ lw     $gp, 0x28($sp)
/* 34CC */ bnez   $v0, .L35A8
/* 34D0 */ lw     $v1, 0x44($sp)
/* 34D4 */ lw     $t9, GOT_voxCellToWorld($gp)
/* 34D8 */ addiu  $a0, $sp, 0x6C
/* 34DC */ addiu  $a1, $sp, 0x48
/* 34E0 */ jalr   $t9
/* 34E4 */ sw     $v1, 0x44($sp)
/* 34E8 */ lwc1   $f10, 0x6C($sp)
/* 34EC */ lwc1   $f16, 0xC($s1)
/* 34F0 */ lwc1   $f18, 0x70($sp)
/* 34F4 */ lw     $gp, 0x28($sp)
/* 34F8 */ sub.s  $f6, $f10, $f16
/* 34FC */ lwc1   $f10, 0x74($sp)
/* 3500 */ lw     $t9, GOT_sqrtf($gp)
/* 3504 */ swc1   $f6, 0x6C($sp)
/* 3508 */ lwc1   $f4, 0x10($s1)
/* 350C */ sub.s  $f8, $f18, $f4
/* 3510 */ mul.s  $f4, $f6, $f6
/* 3514 */ swc1   $f8, 0x70($sp)
/* 3518 */ lwc1   $f16, 0x14($s1)
/* 351C */ sub.s  $f18, $f10, $f16
/* 3520 */ mul.s  $f10, $f8, $f8
/* 3524 */ swc1   $f18, 0x74($sp)
/* 3528 */ mul.s  $f6, $f18, $f18
/* 352C */ add.s  $f16, $f4, $f10
/* 3530 */ jalr   $t9
/* 3534 */ add.s  $f12, $f6, $f16
/* 3538 */ lui    $at, 0x4120
/* 353C */ mtc1   $at, $f8
/* 3540 */ lwc1   $f4, 0x60($sp)
/* 3544 */ lwc1   $f18, 0x64($sp)
/* 3548 */ sub.s  $f2, $f0, $f8
/* 354C */ lwc1   $f16, 0x68($sp)
/* 3550 */ lw     $v1, 0x44($sp)
/* 3554 */ lw     $gp, 0x28($sp)
/* 3558 */ mul.s  $f10, $f4, $f2
/* 355C */ nop
/* 3560 */ mul.s  $f6, $f18, $f2
/* 3564 */ nop
/* 3568 */ mul.s  $f8, $f16, $f2
/* 356C */ swc1   $f10, 0x6C($sp)
/* 3570 */ swc1   $f6, 0x70($sp)
/* 3574 */ swc1   $f8, 0x74($sp)
/* 3578 */ lwc1   $f4, 0xC($s1)
/* 357C */ add.s  $f18, $f10, $f4
/* 3580 */ swc1   $f18, 0x20($v1)
/* 3584 */ lwc1   $f16, 0x10($s1)
/* 3588 */ lwc1   $f6, 0x70($sp)
/* 358C */ add.s  $f8, $f6, $f16
/* 3590 */ swc1   $f8, 0x24($v1)
/* 3594 */ lwc1   $f4, 0x14($s1)
/* 3598 */ lwc1   $f10, 0x74($sp)
/* 359C */ add.s  $f18, $f10, $f4
/* 35A0 */ b      .L35C0
/* 35A4 */ swc1   $f18, 0x28($v1)
.L35A8:
/* 35A8 */ lwc1   $f6, 0xC($s1)
/* 35AC */ swc1   $f6, 0x20($v1)
/* 35B0 */ lwc1   $f16, 0x10($s1)
/* 35B4 */ swc1   $f16, 0x24($v1)
/* 35B8 */ lwc1   $f8, 0x14($s1)
/* 35BC */ swc1   $f8, 0x28($v1)
.L35C0:
/* 35C0 */ lh     $v1, 0x16($s0)
/* 35C4 */ lh     $t6, 0x18($s0)
/* 35C8 */ ori    $at, $zero, 0x8001
/* 35CC */ andi   $t7, $v1, 0xFFFF
/* 35D0 */ subu   $v0, $t6, $t7
/* 35D4 */ slt    $at, $v0, $at
/* 35D8 */ bnez   $at, .L35E8
/* 35DC */ lui    $at, 0xFFFF
/* 35E0 */ ori    $at, $at, 0x1
/* 35E4 */ addu   $v0, $v0, $at
.L35E8:
/* 35E8 */ slti   $at, $v0, -0x8000
/* 35EC */ beqz   $at, .L35F8
/* 35F0 */ ori    $at, $zero, 0xFFFF
/* 35F4 */ addu   $v0, $v0, $at
.L35F8:
/* 35F8 */ lw     $a2, GOT_D_8008C950($gp)
/* 35FC */ lbu    $t8, 0x0($a2)
/* 3600 */ multu  $v0, $t8
/* 3604 */ mflo   $v0
/* 3608 */ sra    $t9, $v0, 4
/* 360C */ slti   $at, $t9, 0x801
/* 3610 */ bnez   $at, .L361C
/* 3614 */ or     $v0, $t9, $zero
/* 3618 */ addiu  $v0, $zero, 0x800
.L361C:
/* 361C */ slti   $at, $v0, -0x800
/* 3620 */ beql   $at, $zero, .L3630
/* 3624 */ addu   $t0, $v1, $v0
/* 3628 */ addiu  $v0, $zero, -0x800
/* 362C */ addu   $t0, $v1, $v0
.L3630:
/* 3630 */ sh     $t0, 0x16($s0)
/* 3634 */ lw     $t9, GOT_objFindJoint($gp)
/* 3638 */ lw     $a0, 0x80($sp)
/* 363C */ addiu  $a1, $zero, 0x2
/* 3640 */ jalr   $t9
/* 3644 */ nop
/* 3648 */ lw     $gp, 0x28($sp)
/* 364C */ lh     $t1, 0x16($s0)
/* 3650 */ mtc1   $zero, $f2
/* 3654 */ lw     $a2, GOT_D_8008C950($gp)
/* 3658 */ sh     $t1, 0x2($v0)
/* 365C */ lh     $t2, 0x14($s0)
/* 3660 */ lbu    $t3, 0x0($a2)
/* 3664 */ sll    $t4, $t3, 2
/* 3668 */ addu   $t5, $t2, $t4
/* 366C */ sh     $t5, 0x14($s0)
/* 3670 */ lh     $t6, 0x14($s0)
/* 3674 */ slti   $at, $t6, 0x400
/* 3678 */ bnel   $at, $zero, .L3688
/* 367C */ lbu    $t7, 0x1C($s0)
/* 3680 */ sh     $zero, 0x14($s0)
/* 3684 */ lbu    $t7, 0x1C($s0)
.L3688:
/* 3688 */ bnel   $t7, $zero, .L36D0
/* 368C */ lbu    $t9, 0x0($a2)
/* 3690 */ lbu    $t8, 0x0($a2)
/* 3694 */ lw     $at, GOT_ro($gp)
/* 3698 */ mtc1   $t8, $f4
/* 369C */ lwc1   $f10, %lo(ro_50)($at)
/* 36A0 */ bgez   $t8, .L36B8
/* 36A4 */ cvt.s.w $f18, $f4
/* 36A8 */ lui    $at, 0x4F80
/* 36AC */ mtc1   $at, $f6
/* 36B0 */ nop
/* 36B4 */ add.s  $f18, $f18, $f6
.L36B8:
/* 36B8 */ mul.s  $f16, $f10, $f18
/* 36BC */ lwc1   $f8, 0x0($s0)
/* 36C0 */ add.s  $f4, $f8, $f16
/* 36C4 */ b      .L3704
/* 36C8 */ swc1   $f4, 0x0($s0)
/* 36CC */ lbu    $t9, 0x0($a2)
.L36D0:
/* 36D0 */ lw     $at, GOT_ro($gp)
/* 36D4 */ mtc1   $t9, $f10
/* 36D8 */ lwc1   $f6, %lo(ro_54)($at)
/* 36DC */ bgez   $t9, .L36F4
/* 36E0 */ cvt.s.w $f18, $f10
/* 36E4 */ lui    $at, 0x4F80
/* 36E8 */ mtc1   $at, $f8
/* 36EC */ nop
/* 36F0 */ add.s  $f18, $f18, $f8
.L36F4:
/* 36F4 */ mul.s  $f16, $f6, $f18
/* 36F8 */ lwc1   $f4, 0x0($s0)
/* 36FC */ sub.s  $f10, $f4, $f16
/* 3700 */ swc1   $f10, 0x0($s0)
.L3704:
/* 3704 */ lwc1   $f0, 0x0($s0)
/* 3708 */ lui    $at, 0x3F80
/* 370C */ c.lt.s $f0, $f2
/* 3710 */ nop
/* 3714 */ bc1fl  .L3734
/* 3718 */ mtc1   $at, $f2
/* 371C */ lbu    $t0, 0x1C($s0)
/* 3720 */ swc1   $f2, 0x0($s0)
/* 3724 */ xori   $t1, $t0, 0x1
/* 3728 */ b      .L3758
/* 372C */ sb     $t1, 0x1C($s0)
/* 3730 */ mtc1   $at, $f2
.L3734:
/* 3734 */ nop
/* 3738 */ c.lt.s $f2, $f0
/* 373C */ nop
/* 3740 */ bc1f   .L3758
/* 3744 */ nop
/* 3748 */ lbu    $t3, 0x1C($s0)
/* 374C */ swc1   $f2, 0x0($s0)
/* 3750 */ xori   $t2, $t3, 0x1
/* 3754 */ sb     $t2, 0x1C($s0)
.L3758:
/* 3758 */ lw     $t9, GOT_objFindTexture($gp)
/* 375C */ or     $a0, $s1, $zero
/* 3760 */ or     $a1, $zero, $zero
/* 3764 */ jalr   $t9
/* 3768 */ or     $a2, $zero, $zero
/* 376C */ lh     $t4, 0x14($s0)
/* 3770 */ lw     $gp, 0x28($sp)
/* 3774 */ sh     $t4, 0xA($v0)
/* 3778 */ lw     $ra, 0x2C($sp)
/* 377C */ lw     $s0, 0x20($sp)
/* 3780 */ lw     $s1, 0x24($sp)
/* 3784 */ jr     $ra
/* 3788 */ addiu  $sp, $sp, 0x80

# removes the RobotBeam object
glabel RobotPatrol_removeLight
/* 378C */ lui    $gp, 0x0
/* 3790 */ ori    $gp, $gp, 0x0
/* 3794 */ nop
/* 3798 */ addiu  $sp, $sp, -0x20
/* 379C */ sw     $ra, 0x1C($sp)
/* 37A0 */ sw     $gp, 0x18($sp)
/* 37A4 */ sw     $a0, 0x20($sp)
/* 37A8 */ sw     $a1, 0x24($sp)
/* 37AC */ bnel   $a3, $zero, .L37E0
/* 37B0 */ lw     $ra, 0x1C($sp)
/* 37B4 */ lw     $a0, 0x4($a2)
/* 37B8 */ beql   $a0, $zero, .L37E0
/* 37BC */ lw     $ra, 0x1C($sp)
/* 37C0 */ lw     $t9, GOT_objListRemove($gp)
/* 37C4 */ sw     $a2, 0x28($sp)
/* 37C8 */ jalr   $t9
/* 37CC */ nop
/* 37D0 */ lw     $a2, 0x28($sp)
/* 37D4 */ lw     $gp, 0x18($sp)
/* 37D8 */ sw     $zero, 0x4($a2)
/* 37DC */ lw     $ra, 0x1C($sp)
.L37E0:
/* 37E0 */ addiu  $sp, $sp, 0x20
/* 37E4 */ jr     $ra
/* 37E8 */ nop

# reads stick and buttons of controller 3; nothing uses them any more
glabel RobotPatrol_readPad
/* 37EC */ lui    $gp, 0x0
/* 37F0 */ ori    $gp, $gp, 0x0
/* 37F4 */ nop
/* 37F8 */ addiu  $sp, $sp, -0x28
/* 37FC */ sw     $s1, 0x1C($sp)
/* 3800 */ sw     $a2, 0x30($sp)
/* 3804 */ andi   $t6, $a2, 0xFF
/* 3808 */ or     $a2, $t6, $zero
/* 380C */ or     $s1, $a1, $zero
/* 3810 */ sw     $ra, 0x24($sp)
/* 3814 */ sw     $gp, 0x20($sp)
/* 3818 */ sw     $s0, 0x18($sp)
/* 381C */ sw     $a0, 0x28($sp)
/* 3820 */ lw     $t9, GOT_joyClampStickX($gp)
/* 3824 */ or     $s0, $a2, $zero
/* 3828 */ or     $a0, $a2, $zero
/* 382C */ jalr   $t9
/* 3830 */ nop
/* 3834 */ lw     $gp, 0x20($sp)
/* 3838 */ sb     $v0, 0xE($s1)
/* 383C */ or     $a0, $s0, $zero
/* 3840 */ lw     $t9, GOT_joyClampStickY($gp)
/* 3844 */ jalr   $t9
/* 3848 */ nop
/* 384C */ lw     $gp, 0x20($sp)
/* 3850 */ negu   $t7, $v0
/* 3854 */ sb     $t7, 0xF($s1)
/* 3858 */ lw     $t9, GOT_joyGetButtons($gp)
/* 385C */ or     $a0, $s0, $zero
/* 3860 */ jalr   $t9
/* 3864 */ nop
/* 3868 */ lw     $gp, 0x20($sp)
/* 386C */ sh     $v0, 0xC($s1)
/* 3870 */ or     $a0, $s0, $zero
/* 3874 */ lw     $t9, GOT_joyGetPressed($gp)
/* 3878 */ jalr   $t9
/* 387C */ nop
/* 3880 */ lw     $gp, 0x20($sp)
/* 3884 */ sh     $v0, 0x8($s1)
/* 3888 */ or     $a0, $s0, $zero
/* 388C */ lw     $t9, GOT_joyGetReleased($gp)
/* 3890 */ jalr   $t9
/* 3894 */ nop
/* 3898 */ lb     $t8, 0xE($s1)
/* 389C */ lb     $t9, 0xF($s1)
/* 38A0 */ lw     $gp, 0x20($sp)
/* 38A4 */ mtc1   $t8, $f4
/* 38A8 */ mtc1   $t9, $f8
/* 38AC */ sh     $v0, 0xA($s1)
/* 38B0 */ cvt.s.w $f6, $f4
/* 38B4 */ cvt.s.w $f10, $f8
/* 38B8 */ swc1   $f6, 0x0($s1)
/* 38BC */ swc1   $f10, 0x4($s1)
/* 38C0 */ lw     $ra, 0x24($sp)
/* 38C4 */ lw     $s0, 0x18($sp)
/* 38C8 */ lw     $s1, 0x1C($sp)
/* 38CC */ jr     $ra
/* 38D0 */ addiu  $sp, $sp, 0x28

# flies to its route point and works out direction and distance
glabel RobotPatrol_flyToRoutePoint
/* 38D4 */ lui    $gp, 0x0
/* 38D8 */ ori    $gp, $gp, 0x0
/* 38DC */ nop
/* 38E0 */ addiu  $sp, $sp, -0x38
/* 38E4 */ sw     $s1, 0x1C($sp)
/* 38E8 */ sw     $s0, 0x18($sp)
/* 38EC */ or     $s0, $a0, $zero
/* 38F0 */ or     $s1, $a1, $zero
/* 38F4 */ sw     $ra, 0x24($sp)
/* 38F8 */ sw     $gp, 0x20($sp)
/* 38FC */ sw     $a2, 0x40($sp)
/* 3900 */ lw     $t7, GOT_gDLL_curves($gp)
/* 3904 */ lw     $t6, 0xB8($s0)
/* 3908 */ lw     $t7, 0x0($t7)
/* 390C */ sw     $t6, 0x28($sp)
/* 3910 */ lw     $a0, 0x4($s1)
/* 3914 */ lw     $t8, 0x0($t7)
/* 3918 */ lw     $t9, 0x1C($t8)  # gDLL_curves[6]
/* 391C */ jalr   $t9
/* 3920 */ nop
/* 3924 */ beqz   $v0, .L39DC
/* 3928 */ lw     $gp, 0x20($sp)
/* 392C */ lwc1   $f4, 0x8($v0)
/* 3930 */ lw     $t9, GOT_text($gp)
/* 3934 */ or     $a0, $s0, $zero
/* 3938 */ swc1   $f4, 0x58($s1)
/* 393C */ lwc1   $f6, 0x10($s0)
/* 3940 */ addiu  $t9, $t9, %lo(RobotPatrol_steer)
/* 3944 */ or     $a2, $s1, $zero
/* 3948 */ swc1   $f6, 0x5C($s1)
/* 394C */ lwc1   $f8, 0x10($v0)
/* 3950 */ addiu  $a3, $zero, 0x1
/* 3954 */ swc1   $f8, 0x60($s1)
/* 3958 */ sw     $v0, 0x2C($sp)
/* 395C */ jalr   $t9
/* 3960 */ lw     $a1, 0x40($sp)
/* 3964 */ lw     $v1, 0x2C($sp)
/* 3968 */ lw     $gp, 0x20($sp)
/* 396C */ lwc1   $f16, 0xC($s0)
/* 3970 */ lwc1   $f4, 0x14($s0)
/* 3974 */ lwc1   $f10, 0x8($v1)
/* 3978 */ lwc1   $f18, 0x10($v1)
/* 397C */ lw     $t9, GOT_arctan2f($gp)
/* 3980 */ sub.s  $f0, $f10, $f16
/* 3984 */ sub.s  $f2, $f18, $f4
/* 3988 */ neg.s  $f12, $f0
/* 398C */ jalr   $t9
/* 3990 */ neg.s  $f14, $f2
/* 3994 */ lw     $t0, 0x28($sp)
/* 3998 */ lw     $v1, 0x2C($sp)
/* 399C */ lw     $gp, 0x20($sp)
/* 39A0 */ sh     $v0, 0x1BC($t0)
/* 39A4 */ lwc1   $f6, 0xC($s0)
/* 39A8 */ lwc1   $f8, 0x8($v1)
/* 39AC */ lwc1   $f10, 0x14($s0)
/* 39B0 */ lwc1   $f16, 0x10($v1)
/* 39B4 */ sub.s  $f0, $f6, $f8
/* 39B8 */ lw     $t9, GOT_sqrtf($gp)
/* 39BC */ sub.s  $f2, $f10, $f16
/* 39C0 */ mul.s  $f18, $f0, $f0
/* 39C4 */ nop
/* 39C8 */ mul.s  $f4, $f2, $f2
/* 39CC */ jalr   $t9
/* 39D0 */ add.s  $f12, $f18, $f4
/* 39D4 */ lw     $gp, 0x20($sp)
/* 39D8 */ swc1   $f0, 0x14($s1)
.L39DC:
/* 39DC */ lw     $ra, 0x24($sp)
/* 39E0 */ lw     $s0, 0x18($sp)
/* 39E4 */ lw     $s1, 0x1C($sp)
/* 39E8 */ jr     $ra
/* 39EC */ addiu  $sp, $sp, 0x38

# only clears one field of the sequence data
glabel RobotPatrol_seqCallback
/* 39F0 */ sw     $a0, 0x0($sp)
/* 39F4 */ sw     $a1, 0x4($sp)
/* 39F8 */ sw     $a3, 0xC($sp)
/* 39FC */ sb     $zero, 0x62($a2)
/* 3A00 */ or     $v0, $zero, $zero
/* 3A04 */ jr     $ra
/* 3A08 */ nop
/* 3A0C */ nop

dll_rodata
ro_0:
    .word 0xBCA3D70A  # -0.02f
ro_4:
    .word 0x3DCCCCCD  # 0.1f
ro_8:
    .word 0x3F888889  # 1.06667f
ro_C:
    .word 0x3E4CCCCD  # 0.2f
ro_10:
    .word 0xBCA3D70A  # -0.02f
ro_14:
    .word 0x3CA3D70A  # 0.02f
ro_18:
    .word 0x3F266666  # 0.65f
ro_1C:
    .word 0xBC23D70A  # -0.01f
ro_20:
    .word 0x3C23D70A  # 0.01f
ro_24:
    .word 0x3C23D70A  # 0.01f
ro_28:
    .word 0x3DCCCCCD  # 0.1f
ro_2C:
    .word 0xBDCCCCCD  # -0.1f
ro_30:
    .word 0x3D4CCCCD  # 0.05f
ro_34:
    .word 0x3F19999A  # 0.6f
ro_38:
    .word 0x3F933333  # 1.15f
ro_3C:
    .word 0xBDCCCCCD  # -0.1f
ro_40:
    .word 0x3DCCCCCD  # 0.1f
ro_44:
    .word 0x3C23D70A  # 0.01f
ro_48:
    .word 0xBCA3D70A  # -0.02f
ro_4C:
    .word 0x3DCCCCCD  # 0.1f
ro_50:
    .word 0x3CA3D70A  # 0.02f
ro_54:
    .word 0x3CA3D70A  # 0.02f
    .word 0x00000000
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
    .word 0x41180000  # 9.5f
    .word 0x40800000  # 4f
    .word 0x00000000
    .word 0xC1180000  # -9.5f
    .word 0x40800000  # 4f
    .word 0x00000000
    .word 0x00000000
    .word 0x40800000  # 4f
    .word 0x41180000  # 9.5f
    .word 0x00000000
    .word 0x40800000  # 4f
    .word 0xC1180000  # -9.5f
data_50:
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000

dll_bss
bss_0: .space 0x4
bss_4: .space 0xC
