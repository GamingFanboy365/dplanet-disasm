# DLL 437 (id 0x80E4): EWTrobotpatrol (objects: EWTrobotpatrol)
# text 0x4190, rodata 0x60, data 0x60, bss 0x10
.include "dll.inc"

dll_header 9, 1, 1
dll_ctor   EWTrobotpatrol_ctor
dll_dtor   EWTrobotpatrol_dtor
dll_export EWTrobotpatrol_setup  # 0
dll_export EWTrobotpatrol_control  # 1
dll_export EWTrobotpatrol_update  # 2
dll_export EWTrobotpatrol_print  # 3
dll_export EWTrobotpatrol_free  # 4
dll_export EWTrobotpatrol_getModelFlags  # 5
dll_export EWTrobotpatrol_getStateSize  # 6
dll_export EWTrobotpatrol_setOwner  # 7
dll_export EWTrobotpatrol_setCurvePoint  # 8
dll_header_end

dll_got
got_import texFreeTexture, 0x10
got_import texLoad, 0x14
got_import objAddObjectType, 0x18
got_import bzero, 0x1C
got_import voxPathAlloc, 0x20
got_import mtxfFromTransform, 0x24
got_import mtxfTransformPoint, 0x28
got_import mathSinF, 0x2C
got_import D_8008C950, 0x30
got_import mathRnd, 0x34
got_import D_8008C958, 0x38
got_import objMove, 0x3C
got_import objGetHit, 0x40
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
got_import objGetPlayer, 0x74
got_import voxWorldToCell, 0x78
got_import voxLineOfSight, 0x7C
got_import bcopy, 0x80
got_import gDLL_amsfx, 0x84
got_import arctan2f, 0x88
got_import vec3fRotateYpr, 0x8C
got_import mathCosF, 0x90
got_import gDLL_partfx, 0x94
got_import objFindTexture, 0x98
got_import objAdvanceAnim, 0x9C
got_import dllLoad, 0xA0
got_import dllFree, 0xA4
got_import dlSetPrimColour, 0xA8
got_import dlSetCombine, 0xAC
got_import dlSetOtherMode, 0xB0
got_import camPushTransform, 0xB4
got_import dlTriangles, 0xB8
got_import texResetState, 0xBC
got_import lightSetPrimColour, 0xC0
got_import hitCheckLine, 0xC4
got_import voxCellToWorld, 0xC8
got_import objFindJoint, 0xCC
got_import objNewPlacement, 0xD0
got_import objSetupObject, 0xD4
got_import vec3fRotate, 0xD8
got_import gDLL_newlfx, 0xDC
got_import objFreeObject, 0xE0
got_import joyClampStickX, 0xE4
got_import joyClampStickY, 0xE8
got_import joyGetButtons, 0xEC
got_import joyGetPressed, 0xF0
got_import joyGetReleased, 0xF4
got_import gDLL_curves, 0xF8
got_import guNormalize, 0xFC
dll_gp_relocs
    .word EWTrobotpatrol_dtor
    .word EWTrobotpatrol_setup
    .word EWTrobotpatrol_control
    .word EWTrobotpatrol_update
    .word EWTrobotpatrol_print
    .word EWTrobotpatrol_free
    .word EWTrobotpatrol_updateBehaviour
    .word EWTrobotpatrol_lookForPlayer
    .word EWTrobotpatrol_initMovement
    .word EWTrobotpatrol_updateVelocity
    .word EWTrobotpatrol_steer
    .word EWTrobotpatrol_brake
    .word EWTrobotpatrol_steerTo
    .word EWTrobotpatrol_initJets
    .word EWTrobotpatrol_updateThrusters
    .word EWTrobotpatrol_initGun
    .word EWTrobotpatrol_updateGun
    .word EWTrobotpatrol_shoot
    .word EWTrobotpatrol_drawLaser
    .word EWTrobotpatrol_traceBeam
    .word EWTrobotpatrol_aimGun
    .word EWTrobotpatrol_createSearchlight
    .word EWTrobotpatrol_updateLight
    .word EWTrobotpatrol_freeSearchlight
    .word EWTrobotpatrol_readPad
    .word EWTrobotpatrol_followPath
    .word EWTrobotpatrol_setCurvePoint
    .word EWTrobotpatrol_startSparks
    .word EWTrobotpatrol_updateSparks
    .word EWTrobotpatrol_anglesFromVector
    .word EWTrobotpatrol_anglesToVector
dll_data_relocs
dll_got_end

dll_text

glabel EWTrobotpatrol_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel EWTrobotpatrol_dtor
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
glabel EWTrobotpatrol_setup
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
/* 0128 */ addiu  $a1, $zero, 0x20C
/* 012C */ lw     $t8, GOT_text($gp)
/* 0130 */ or     $a0, $s0, $zero
/* 0134 */ addiu  $t8, $t8, %lo(EWTrobotpatrol_seqCallback)
/* 0138 */ sw     $t8, 0xBC($s1)
/* 013C */ lw     $t9, GOT_bzero($gp)
/* 0140 */ jalr   $t9
/* 0144 */ nop
/* 0148 */ lw     $gp, 0x20($sp)
/* 014C */ addiu  $a0, $s0, 0x24
/* 0150 */ lw     $t9, GOT_voxPathAlloc($gp)
/* 0154 */ jalr   $t9
/* 0158 */ nop
/* 015C */ lw     $gp, 0x20($sp)
/* 0160 */ addiu  $t9, $zero, 0x1
/* 0164 */ sb     $t9, 0x1CC($s0)
/* 0168 */ lw     $at, GOT_ro($gp)
/* 016C */ lw     $t9, GOT_text($gp)
/* 0170 */ or     $a0, $s1, $zero
/* 0174 */ lwc1   $f4, %lo(ro_0)($at)
/* 0178 */ addiu  $t9, $t9, %lo(EWTrobotpatrol_initMovement)
/* 017C */ or     $a1, $s0, $zero
/* 0180 */ addiu  $a2, $s0, 0x90
/* 0184 */ jalr   $t9
/* 0188 */ swc1   $f4, 0x1C8($s0)
/* 018C */ lw     $gp, 0x20($sp)
/* 0190 */ or     $a0, $s1, $zero
/* 0194 */ or     $a1, $s0, $zero
/* 0198 */ lw     $t9, GOT_text($gp)
/* 019C */ addiu  $a2, $s0, 0x120
/* 01A0 */ addiu  $t9, $t9, %lo(EWTrobotpatrol_initJets)
/* 01A4 */ jalr   $t9
/* 01A8 */ nop
/* 01AC */ lw     $gp, 0x20($sp)
/* 01B0 */ or     $a0, $s1, $zero
/* 01B4 */ or     $a1, $s0, $zero
/* 01B8 */ lw     $t9, GOT_text($gp)
/* 01BC */ addiu  $a2, $s0, 0x1A8
/* 01C0 */ addiu  $t9, $t9, %lo(EWTrobotpatrol_createSearchlight)
/* 01C4 */ jalr   $t9
/* 01C8 */ nop
/* 01CC */ lw     $gp, 0x20($sp)
/* 01D0 */ or     $a0, $s1, $zero
/* 01D4 */ or     $a1, $s0, $zero
/* 01D8 */ lw     $t9, GOT_text($gp)
/* 01DC */ addiu  $a2, $s0, 0x154
/* 01E0 */ addiu  $t9, $t9, %lo(EWTrobotpatrol_initGun)
/* 01E4 */ jalr   $t9
/* 01E8 */ nop
/* 01EC */ lw     $gp, 0x20($sp)
/* 01F0 */ addiu  $v0, $zero, -0x1
/* 01F4 */ sw     $v0, 0x4($s0)
/* 01F8 */ sw     $v0, 0x8($s0)
/* 01FC */ lw     $t0, 0x2C($sp)
/* 0200 */ lw     $t9, GOT_text($gp)
/* 0204 */ addiu  $a0, $s0, 0x1D0
/* 0208 */ lbu    $t1, 0x1A($t0)
/* 020C */ addiu  $t9, $t9, %lo(EWTrobotpatrol_resetSparks)
/* 0210 */ sb     $zero, 0x1E($s0)
/* 0214 */ sb     $zero, 0x1F($s0)
/* 0218 */ sb     $zero, 0x20($s0)
/* 021C */ jalr   $t9
/* 0220 */ sb     $t1, 0x0($s0)
/* 0224 */ lw     $gp, 0x20($sp)
/* 0228 */ lw     $ra, 0x24($sp)
/* 022C */ lw     $s0, 0x18($sp)
/* 0230 */ lw     $s1, 0x1C($sp)
/* 0234 */ jr     $ra
/* 0238 */ addiu  $sp, $sp, 0x28

# export 1
glabel EWTrobotpatrol_control
/* 023C */ lui    $gp, 0x0
/* 0240 */ ori    $gp, $gp, 0x0
/* 0244 */ nop
/* 0248 */ addiu  $sp, $sp, -0xA8
/* 024C */ sw     $s0, 0x24($sp)
/* 0250 */ or     $s0, $a0, $zero
/* 0254 */ sw     $ra, 0x34($sp)
/* 0258 */ sw     $gp, 0x30($sp)
/* 025C */ sw     $s2, 0x2C($sp)
/* 0260 */ sw     $s1, 0x28($sp)
/* 0264 */ lw     $t9, GOT_text($gp)
/* 0268 */ lw     $s2, 0xB8($s0)
/* 026C */ or     $a0, $s0, $zero
/* 0270 */ addiu  $t9, $t9, %lo(EWTrobotpatrol_updateSparks)
/* 0274 */ jalr   $t9
/* 0278 */ addiu  $a1, $s2, 0x1D0
/* 027C */ lh     $t6, 0x1D4($s2)
/* 0280 */ lw     $gp, 0x30($sp)
/* 0284 */ slti   $at, $t6, 0x29
/* 0288 */ beql   $at, $zero, .L490
/* 028C */ lw     $ra, 0x34($sp)
/* 0290 */ lw     $t9, GOT_text($gp)
/* 0294 */ or     $a0, $s0, $zero
/* 0298 */ addiu  $a1, $s2, 0x80
/* 029C */ addiu  $t9, $t9, %lo(EWTrobotpatrol_readPad)
/* 02A0 */ jalr   $t9
/* 02A4 */ addiu  $a2, $zero, 0x2
/* 02A8 */ lw     $gp, 0x30($sp)
/* 02AC */ addiu  $s1, $s2, 0x90
/* 02B0 */ or     $a2, $s1, $zero
/* 02B4 */ lw     $t9, GOT_text($gp)
/* 02B8 */ or     $a0, $s0, $zero
/* 02BC */ or     $a1, $s2, $zero
/* 02C0 */ addiu  $t9, $t9, %lo(EWTrobotpatrol_updateVelocity)
/* 02C4 */ jalr   $t9
/* 02C8 */ nop
/* 02CC */ lw     $gp, 0x30($sp)
/* 02D0 */ lh     $t7, 0x0($s0)
/* 02D4 */ mtc1   $zero, $f0
/* 02D8 */ lw     $t9, GOT_mtxfFromTransform($gp)
/* 02DC */ lui    $at, 0x3F80
/* 02E0 */ mtc1   $at, $f4
/* 02E4 */ sh     $zero, 0x42($sp)
/* 02E8 */ sh     $zero, 0x44($sp)
/* 02EC */ addiu  $a0, $sp, 0x5C
/* 02F0 */ addiu  $a1, $sp, 0x40
/* 02F4 */ sh     $t7, 0x40($sp)
/* 02F8 */ swc1   $f0, 0x4C($sp)
/* 02FC */ swc1   $f0, 0x50($sp)
/* 0300 */ swc1   $f0, 0x54($sp)
/* 0304 */ jalr   $t9
/* 0308 */ swc1   $f4, 0x48($sp)
/* 030C */ lw     $gp, 0x30($sp)
/* 0310 */ lw     $a1, 0x3C($s1)
/* 0314 */ lw     $a3, 0x44($s1)
/* 0318 */ addiu  $t9, $sp, 0x58
/* 031C */ sw     $t9, 0x14($sp)
/* 0320 */ lw     $t9, GOT_mtxfTransformPoint($gp)
/* 0324 */ addiu  $t8, $s0, 0x24
/* 0328 */ addiu  $t0, $s0, 0x2C
/* 032C */ sw     $t0, 0x18($sp)
/* 0330 */ sw     $t8, 0x10($sp)
/* 0334 */ addiu  $a0, $sp, 0x5C
/* 0338 */ jalr   $t9
/* 033C */ addiu  $a2, $zero, 0x0
/* 0340 */ lw     $gp, 0x30($sp)
/* 0344 */ lh     $a0, 0x8C($s1)
/* 0348 */ lw     $t9, GOT_mathSinF($gp)
/* 034C */ jalr   $t9
/* 0350 */ nop
/* 0354 */ lwc1   $f6, 0x88($s1)
/* 0358 */ lwc1   $f10, 0x84($s1)
/* 035C */ lw     $gp, 0x30($sp)
/* 0360 */ mul.s  $f8, $f0, $f6
/* 0364 */ lui    $at, 0x1
/* 0368 */ lw     $t2, GOT_D_8008C950($gp)
/* 036C */ add.s  $f16, $f8, $f10
/* 0370 */ swc1   $f16, 0x10($s0)
/* 0374 */ lbu    $t2, 0x0($t2)
/* 0378 */ lhu    $t1, 0x8C($s1)
/* 037C */ sll    $t3, $t2, 8
/* 0380 */ addu   $v1, $t1, $t3
/* 0384 */ slt    $at, $v1, $at
/* 0388 */ bnez   $at, .L3C4
/* 038C */ nop
/* 0390 */ lw     $t9, GOT_mathRnd($gp)
/* 0394 */ addiu  $a0, $zero, 0xF
/* 0398 */ addiu  $a1, $zero, 0x23
/* 039C */ jalr   $t9
/* 03A0 */ sw     $v1, 0x3C($sp)
/* 03A4 */ lw     $gp, 0x30($sp)
/* 03A8 */ mtc1   $v0, $f18
/* 03AC */ lw     $v1, 0x3C($sp)
/* 03B0 */ lw     $at, GOT_ro($gp)
/* 03B4 */ cvt.s.w $f4, $f18
/* 03B8 */ lwc1   $f6, %lo(ro_4)($at)
/* 03BC */ mul.s  $f8, $f4, $f6
/* 03C0 */ swc1   $f8, 0x88($s1)
.L3C4:
/* 03C4 */ lw     $at, GOT_ro($gp)
/* 03C8 */ or     $a0, $s0, $zero
/* 03CC */ addiu  $a2, $zero, 0x0
/* 03D0 */ lwc1   $f2, %lo(ro_8)($at)
/* 03D4 */ sh     $v1, 0x8C($s1)
/* 03D8 */ lwc1   $f10, 0x24($s0)
/* 03DC */ lwc1   $f18, 0x2C($s0)
/* 03E0 */ lw     $at, GOT_D_8008C958($gp)
/* 03E4 */ mul.s  $f16, $f10, $f2
/* 03E8 */ nop
/* 03EC */ mul.s  $f4, $f18, $f2
/* 03F0 */ swc1   $f16, 0x24($s0)
/* 03F4 */ lwc1   $f6, 0x24($s0)
/* 03F8 */ swc1   $f4, 0x2C($s0)
/* 03FC */ lwc1   $f0, 0x0($at)
/* 0400 */ lwc1   $f10, 0x2C($s0)
/* 0404 */ lw     $t9, GOT_objMove($gp)
/* 0408 */ mul.s  $f8, $f6, $f0
/* 040C */ nop
/* 0410 */ mul.s  $f16, $f10, $f0
/* 0414 */ mfc1   $a1, $f8
/* 0418 */ mfc1   $a3, $f16
/* 041C */ jalr   $t9
/* 0420 */ nop
/* 0424 */ lw     $gp, 0x30($sp)
/* 0428 */ or     $a0, $s0, $zero
/* 042C */ or     $a1, $s2, $zero
/* 0430 */ lw     $t9, GOT_text($gp)
/* 0434 */ addiu  $a2, $s2, 0x120
/* 0438 */ addiu  $t9, $t9, %lo(EWTrobotpatrol_updateThrusters)
/* 043C */ jalr   $t9
/* 0440 */ nop
/* 0444 */ lw     $gp, 0x30($sp)
/* 0448 */ or     $a0, $s0, $zero
/* 044C */ or     $a1, $s2, $zero
/* 0450 */ lw     $t9, GOT_text($gp)
/* 0454 */ addiu  $a2, $s2, 0x1A8
/* 0458 */ addiu  $t9, $t9, %lo(EWTrobotpatrol_updateLight)
/* 045C */ jalr   $t9
/* 0460 */ nop
/* 0464 */ lw     $gp, 0x30($sp)
/* 0468 */ or     $a0, $s0, $zero
/* 046C */ or     $a1, $s2, $zero
/* 0470 */ lw     $t9, GOT_text($gp)
/* 0474 */ addiu  $a2, $s2, 0x154
/* 0478 */ addiu  $t9, $t9, %lo(EWTrobotpatrol_updateGun)
/* 047C */ jalr   $t9
/* 0480 */ nop
/* 0484 */ lw     $gp, 0x30($sp)
/* 0488 */ sb     $zero, 0x1CC($s2)
/* 048C */ lw     $ra, 0x34($sp)
.L490:
/* 0490 */ lw     $s0, 0x24($sp)
/* 0494 */ lw     $s1, 0x28($sp)
/* 0498 */ lw     $s2, 0x2C($sp)
/* 049C */ jr     $ra
/* 04A0 */ addiu  $sp, $sp, 0xA8

# export 2
glabel EWTrobotpatrol_update
/* 04A4 */ lui    $gp, 0x0
/* 04A8 */ ori    $gp, $gp, 0x0
/* 04AC */ nop
/* 04B0 */ addiu  $sp, $sp, -0x38
/* 04B4 */ sw     $ra, 0x24($sp)
/* 04B8 */ sw     $gp, 0x20($sp)
/* 04BC */ lw     $t9, GOT_objGetHit($gp)
/* 04C0 */ addiu  $a1, $sp, 0x34
/* 04C4 */ or     $a2, $zero, $zero
/* 04C8 */ or     $a3, $zero, $zero
/* 04CC */ jalr   $t9
/* 04D0 */ sw     $a0, 0x38($sp)
/* 04D4 */ lw     $a0, 0x38($sp)
/* 04D8 */ addiu  $at, $zero, 0xF
/* 04DC */ lw     $gp, 0x20($sp)
/* 04E0 */ beq    $v0, $at, .L4F4
/* 04E4 */ lw     $v1, 0xB8($a0)
/* 04E8 */ addiu  $at, $zero, 0x5
/* 04EC */ bnel   $v0, $at, .L54C
/* 04F0 */ lw     $ra, 0x24($sp)
.L4F4:
/* 04F4 */ lw     $t6, 0x34($sp)
/* 04F8 */ lwc1   $f6, 0xC($a0)
/* 04FC */ lwc1   $f16, 0x10($a0)
/* 0500 */ lwc1   $f4, 0xC($t6)
/* 0504 */ lwc1   $f10, 0x10($t6)
/* 0508 */ lw     $t9, GOT_text($gp)
/* 050C */ sub.s  $f8, $f4, $f6
/* 0510 */ lwc1   $f6, 0x14($a0)
/* 0514 */ lwc1   $f4, 0x14($t6)
/* 0518 */ sub.s  $f18, $f10, $f16
/* 051C */ mfc1   $a2, $f8
/* 0520 */ lui    $at, 0x4170
/* 0524 */ sub.s  $f8, $f4, $f6
/* 0528 */ mtc1   $at, $f10
/* 052C */ mfc1   $a3, $f18
/* 0530 */ addiu  $t9, $t9, %lo(EWTrobotpatrol_startSparks)
/* 0534 */ swc1   $f8, 0x10($sp)
/* 0538 */ addiu  $a1, $v1, 0x1D0
/* 053C */ jalr   $t9
/* 0540 */ swc1   $f10, 0x14($sp)
/* 0544 */ lw     $gp, 0x20($sp)
/* 0548 */ lw     $ra, 0x24($sp)
.L54C:
/* 054C */ addiu  $sp, $sp, 0x38
/* 0550 */ jr     $ra
/* 0554 */ nop

# export 3
glabel EWTrobotpatrol_print
/* 0558 */ lui    $gp, 0x0
/* 055C */ ori    $gp, $gp, 0x0
/* 0560 */ nop
/* 0564 */ addiu  $sp, $sp, -0xC0
/* 0568 */ sw     $s1, 0x20($sp)
/* 056C */ or     $s1, $a0, $zero
/* 0570 */ sw     $ra, 0x2C($sp)
/* 0574 */ sw     $gp, 0x28($sp)
/* 0578 */ sw     $s2, 0x24($sp)
/* 057C */ sw     $s0, 0x1C($sp)
/* 0580 */ sw     $a1, 0xC4($sp)
/* 0584 */ sw     $a2, 0xC8($sp)
/* 0588 */ sw     $a3, 0xCC($sp)
/* 058C */ lw     $t9, GOT_lightGetAmbient($gp)
/* 0590 */ addiu  $a0, $sp, 0x43
/* 0594 */ addiu  $a1, $sp, 0x42
/* 0598 */ jalr   $t9
/* 059C */ addiu  $a2, $sp, 0x41
/* 05A0 */ lw     $t6, 0xB8($s1)
/* 05A4 */ lb     $t4, 0xD7($sp)
/* 05A8 */ lw     $gp, 0x28($sp)
/* 05AC */ sw     $t6, 0xBC($sp)
/* 05B0 */ lb     $v1, 0xAD($s1)
/* 05B4 */ lw     $t7, 0x7C($s1)
/* 05B8 */ or     $a0, $s1, $zero
/* 05BC */ sll    $t8, $v1, 2
/* 05C0 */ addu   $t9, $t7, $t8
/* 05C4 */ beqz   $t4, .L604
/* 05C8 */ lw     $s2, 0x0($t9)
/* 05CC */ lw     $t9, GOT_objDrawModel($gp)
/* 05D0 */ lui    $at, 0x3F80
/* 05D4 */ mtc1   $at, $f4
/* 05D8 */ lw     $t5, 0xD0($sp)
/* 05DC */ lw     $a1, 0xC4($sp)
/* 05E0 */ lw     $a2, 0xC8($sp)
/* 05E4 */ lw     $a3, 0xCC($sp)
/* 05E8 */ sw     $t5, 0x10($sp)
/* 05EC */ jalr   $t9
/* 05F0 */ swc1   $f4, 0x14($sp)
/* 05F4 */ lw     $gp, 0x28($sp)
/* 05F8 */ lb     $v1, 0xAD($s1)
/* 05FC */ b      .L65C
/* 0600 */ lhu    $t0, 0x34($s2)
.L604:
/* 0604 */ lhu    $t0, 0x34($s2)
/* 0608 */ addiu  $s0, $sp, 0x64
/* 060C */ or     $a0, $s1, $zero
/* 0610 */ andi   $t6, $t0, 0x8
/* 0614 */ bnel   $t6, $zero, .L660
/* 0618 */ lw     $t8, 0x50($s1)
/* 061C */ lw     $t9, GOT_objGetMatrix($gp)
/* 0620 */ or     $a1, $s0, $zero
/* 0624 */ lui    $a2, 0x3F80
/* 0628 */ jalr   $t9
/* 062C */ addiu  $a3, $zero, 0x0
/* 0630 */ lw     $gp, 0x28($sp)
/* 0634 */ or     $a0, $s2, $zero
/* 0638 */ lw     $a1, 0x0($s2)
/* 063C */ lw     $t9, GOT_modelAnimate($gp)
/* 0640 */ or     $a2, $s1, $zero
/* 0644 */ or     $a3, $s0, $zero
/* 0648 */ jalr   $t9
/* 064C */ nop
/* 0650 */ lw     $gp, 0x28($sp)
/* 0654 */ lb     $v1, 0xAD($s1)
/* 0658 */ lhu    $t0, 0x34($s2)
.L65C:
/* 065C */ lw     $t8, 0x50($s1)
.L660:
/* 0660 */ lw     $t7, 0xBC($sp)
/* 0664 */ andi   $t5, $t0, 0x1
/* 0668 */ lw     $t9, 0x2C($t8)
/* 066C */ lw     $s0, 0x1AC($t7)
/* 0670 */ sll    $t6, $t5, 2
/* 0674 */ addu   $t4, $t9, $v1
/* 0678 */ lb     $t9, 0x12($t4)
/* 067C */ addu   $t7, $s2, $t6
/* 0680 */ lw     $t8, 0xC($t7)
/* 0684 */ lw     $at, GOT_D_80092A70($gp)
/* 0688 */ sll    $t4, $t9, 6
/* 068C */ addu   $v0, $t8, $t4
/* 0690 */ lwc1   $f6, 0x30($v0)
/* 0694 */ lwc1   $f8, 0x0($at)
/* 0698 */ lw     $at, GOT_D_80092A74($gp)
/* 069C */ or     $a0, $s0, $zero
/* 06A0 */ add.s  $f10, $f6, $f8
/* 06A4 */ addiu  $a1, $s0, 0x18
/* 06A8 */ addiu  $a2, $s0, 0x1C
/* 06AC */ addiu  $a3, $s0, 0x20
/* 06B0 */ swc1   $f10, 0xC($s0)
/* 06B4 */ lwc1   $f16, 0x34($v0)
/* 06B8 */ swc1   $f16, 0x10($s0)
/* 06BC */ lwc1   $f18, 0x38($v0)
/* 06C0 */ lwc1   $f4, 0x0($at)
/* 06C4 */ add.s  $f6, $f18, $f4
/* 06C8 */ swc1   $f6, 0x14($s0)
/* 06CC */ lw     $t9, GOT_objGetWorldPosition($gp)
/* 06D0 */ jalr   $t9
/* 06D4 */ nop
/* 06D8 */ lw     $gp, 0x28($sp)
/* 06DC */ or     $a0, $s0, $zero
/* 06E0 */ lw     $t9, GOT_objCalcOpacity($gp)
/* 06E4 */ jalr   $t9
/* 06E8 */ nop
/* 06EC */ beqz   $v0, .LBAC
/* 06F0 */ lw     $gp, 0x28($sp)
/* 06F4 */ lw     $a3, 0xBC($sp)
/* 06F8 */ lw     $v1, 0x64($s0)
/* 06FC */ addiu  $at, $zero, 0x1
/* 0700 */ lbu    $v0, 0x1E($a3)
/* 0704 */ addiu  $a0, $zero, 0xBA
/* 0708 */ addiu  $a1, $zero, 0xFF
/* 070C */ beqz   $v0, .L74C
/* 0710 */ addiu  $a2, $zero, 0xFF
/* 0714 */ beq    $v0, $at, .L72C
/* 0718 */ addiu  $at, $zero, 0x2
/* 071C */ beql   $v0, $at, .L740
/* 0720 */ addiu  $a0, $zero, 0xD0
/* 0724 */ b      .L74C
/* 0728 */ nop
.L72C:
/* 072C */ addiu  $a0, $zero, 0xD0
/* 0730 */ or     $a1, $zero, $zero
/* 0734 */ b      .L74C
/* 0738 */ or     $a2, $zero, $zero
/* 073C */ addiu  $a0, $zero, 0xD0
.L740:
/* 0740 */ or     $a1, $zero, $zero
/* 0744 */ b      .L74C
/* 0748 */ or     $a2, $zero, $zero
.L74C:
/* 074C */ addiu  $t6, $a0, -0xBA
/* 0750 */ mtc1   $t6, $f16
/* 0754 */ lwc1   $f0, 0x1A8($a3)
/* 0758 */ addiu  $t5, $zero, 0xBA
/* 075C */ cvt.s.w $f18, $f16
/* 0760 */ mtc1   $t5, $f8
/* 0764 */ addiu  $t0, $zero, 0x1
/* 0768 */ lui    $at, 0x4F00
/* 076C */ addiu  $t4, $a1, -0xFF
/* 0770 */ cvt.s.w $f10, $f8
/* 0774 */ mul.s  $f4, $f0, $f18
/* 0778 */ add.s  $f6, $f10, $f4
/* 077C */ cfc1   $t7, $31
/* 0780 */ ctc1   $t0, $31
/* 0784 */ nop
/* 0788 */ cvt.w.s $f8, $f6
/* 078C */ cfc1   $t0, $31
/* 0790 */ nop
/* 0794 */ andi   $t0, $t0, 0x78
/* 0798 */ beql   $t0, $zero, .L7E8
/* 079C */ mfc1   $t0, $f8
/* 07A0 */ mtc1   $at, $f8
/* 07A4 */ addiu  $t0, $zero, 0x1
/* 07A8 */ sub.s  $f8, $f6, $f8
/* 07AC */ ctc1   $t0, $31
/* 07B0 */ nop
/* 07B4 */ cvt.w.s $f8, $f8
/* 07B8 */ cfc1   $t0, $31
/* 07BC */ nop
/* 07C0 */ andi   $t0, $t0, 0x78
/* 07C4 */ bnez   $t0, .L7DC
/* 07C8 */ nop
/* 07CC */ mfc1   $t0, $f8
/* 07D0 */ lui    $at, 0x8000
/* 07D4 */ b      .L7F4
/* 07D8 */ or     $t0, $t0, $at
.L7DC:
/* 07DC */ b      .L7F4
/* 07E0 */ addiu  $t0, $zero, -0x1
/* 07E4 */ mfc1   $t0, $f8
.L7E8:
/* 07E8 */ nop
/* 07EC */ bltz   $t0, .L7DC
/* 07F0 */ nop
.L7F4:
/* 07F4 */ ctc1   $t7, $31
/* 07F8 */ mtc1   $t4, $f18
/* 07FC */ addiu  $t8, $zero, 0xFF
/* 0800 */ mtc1   $t8, $f16
/* 0804 */ cvt.s.w $f10, $f18
/* 0808 */ addiu  $t2, $zero, 0x1
/* 080C */ andi   $t9, $t0, 0xFF
/* 0810 */ or     $t0, $t9, $zero
/* 0814 */ lui    $at, 0x4F00
/* 0818 */ cvt.s.w $f2, $f16
/* 081C */ mul.s  $f4, $f0, $f10
/* 0820 */ addiu  $t7, $a2, -0xFF
/* 0824 */ add.s  $f6, $f2, $f4
/* 0828 */ cfc1   $t5, $31
/* 082C */ ctc1   $t2, $31
/* 0830 */ nop
/* 0834 */ cvt.w.s $f8, $f6
/* 0838 */ cfc1   $t2, $31
/* 083C */ nop
/* 0840 */ andi   $t2, $t2, 0x78
/* 0844 */ beql   $t2, $zero, .L894
/* 0848 */ mfc1   $t2, $f8
/* 084C */ mtc1   $at, $f8
/* 0850 */ addiu  $t2, $zero, 0x1
/* 0854 */ sub.s  $f8, $f6, $f8
/* 0858 */ ctc1   $t2, $31
/* 085C */ nop
/* 0860 */ cvt.w.s $f8, $f8
/* 0864 */ cfc1   $t2, $31
/* 0868 */ nop
/* 086C */ andi   $t2, $t2, 0x78
/* 0870 */ bnez   $t2, .L888
/* 0874 */ nop
/* 0878 */ mfc1   $t2, $f8
/* 087C */ lui    $at, 0x8000
/* 0880 */ b      .L8A0
/* 0884 */ or     $t2, $t2, $at
.L888:
/* 0888 */ b      .L8A0
/* 088C */ addiu  $t2, $zero, -0x1
/* 0890 */ mfc1   $t2, $f8
.L894:
/* 0894 */ nop
/* 0898 */ bltz   $t2, .L888
/* 089C */ nop
.L8A0:
/* 08A0 */ ctc1   $t5, $31
/* 08A4 */ mtc1   $t7, $f16
/* 08A8 */ addiu  $t3, $zero, 0x1
/* 08AC */ andi   $t6, $t2, 0xFF
/* 08B0 */ cvt.s.w $f18, $f16
/* 08B4 */ or     $t2, $t6, $zero
/* 08B8 */ lui    $at, 0x4F00
/* 08BC */ mul.s  $f10, $f0, $f18
/* 08C0 */ add.s  $f4, $f2, $f10
/* 08C4 */ cfc1   $t9, $31
/* 08C8 */ ctc1   $t3, $31
/* 08CC */ nop
/* 08D0 */ cvt.w.s $f6, $f4
/* 08D4 */ cfc1   $t3, $31
/* 08D8 */ nop
/* 08DC */ andi   $t3, $t3, 0x78
/* 08E0 */ beql   $t3, $zero, .L930
/* 08E4 */ mfc1   $t3, $f6
/* 08E8 */ mtc1   $at, $f6
/* 08EC */ addiu  $t3, $zero, 0x1
/* 08F0 */ sub.s  $f6, $f4, $f6
/* 08F4 */ ctc1   $t3, $31
/* 08F8 */ nop
/* 08FC */ cvt.w.s $f6, $f6
/* 0900 */ cfc1   $t3, $31
/* 0904 */ nop
/* 0908 */ andi   $t3, $t3, 0x78
/* 090C */ bnez   $t3, .L924
/* 0910 */ nop
/* 0914 */ mfc1   $t3, $f6
/* 0918 */ lui    $at, 0x8000
/* 091C */ b      .L93C
/* 0920 */ or     $t3, $t3, $at
.L924:
/* 0924 */ b      .L93C
/* 0928 */ addiu  $t3, $zero, -0x1
/* 092C */ mfc1   $t3, $f6
.L930:
/* 0930 */ nop
/* 0934 */ bltz   $t3, .L924
/* 0938 */ nop
.L93C:
/* 093C */ lw     $t4, 0x50($s1)
/* 0940 */ ctc1   $t9, $31
/* 0944 */ lb     $t6, 0xAD($s1)
/* 0948 */ lhu    $t9, 0x34($s2)
/* 094C */ lw     $t5, 0x2C($t4)
/* 0950 */ or     $t8, $t3, $zero
/* 0954 */ or     $t3, $t8, $zero
/* 0958 */ andi   $t8, $t9, 0x1
/* 095C */ addu   $t7, $t5, $t6
/* 0960 */ sll    $t4, $t8, 2
/* 0964 */ lb     $t1, 0x5A($t7)
/* 0968 */ addu   $t5, $s2, $t4
/* 096C */ lw     $t6, 0xC($t5)
/* 0970 */ lw     $at, GOT_D_80092A70($gp)
/* 0974 */ sll    $t9, $t1, 6
/* 0978 */ addu   $v0, $t6, $t9
/* 097C */ lwc1   $f8, 0x30($v0)
/* 0980 */ lwc1   $f16, 0x0($at)
/* 0984 */ lw     $at, GOT_D_80092A74($gp)
/* 0988 */ lw     $t9, GOT_sqrtf($gp)
/* 098C */ add.s  $f18, $f8, $f16
/* 0990 */ lwc1   $f6, 0x0($at)
/* 0994 */ swc1   $f18, 0x48($sp)
/* 0998 */ lwc1   $f10, 0x34($v0)
/* 099C */ lwc1   $f18, 0x48($sp)
/* 09A0 */ swc1   $f10, 0x4C($sp)
/* 09A4 */ lwc1   $f4, 0x38($v0)
/* 09A8 */ add.s  $f8, $f4, $f6
/* 09AC */ lwc1   $f6, 0x4C($sp)
/* 09B0 */ swc1   $f8, 0x50($sp)
/* 09B4 */ lwc1   $f16, 0xC($s0)
/* 09B8 */ sub.s  $f10, $f16, $f18
/* 09BC */ lwc1   $f18, 0x50($sp)
/* 09C0 */ swc1   $f10, 0x48($sp)
/* 09C4 */ lwc1   $f4, 0x10($s0)
/* 09C8 */ sub.s  $f8, $f4, $f6
/* 09CC */ lwc1   $f4, 0x48($sp)
/* 09D0 */ swc1   $f8, 0x4C($sp)
/* 09D4 */ lwc1   $f16, 0x14($s0)
/* 09D8 */ mul.s  $f6, $f4, $f4
/* 09DC */ lwc1   $f8, 0x4C($sp)
/* 09E0 */ sub.s  $f10, $f16, $f18
/* 09E4 */ sb     $t3, 0x61($sp)
/* 09E8 */ mul.s  $f16, $f8, $f8
/* 09EC */ sb     $t2, 0x62($sp)
/* 09F0 */ swc1   $f10, 0x50($sp)
/* 09F4 */ lwc1   $f10, 0x50($sp)
/* 09F8 */ sb     $t0, 0x63($sp)
/* 09FC */ sw     $v1, 0x54($sp)
/* 0A00 */ mul.s  $f4, $f10, $f10
/* 0A04 */ add.s  $f18, $f6, $f16
/* 0A08 */ jalr   $t9
/* 0A0C */ add.s  $f12, $f4, $f18
/* 0A10 */ lui    $at, 0x3F80
/* 0A14 */ mtc1   $at, $f8
/* 0A18 */ lwc1   $f6, 0x48($sp)
/* 0A1C */ lw     $v0, 0xBC($sp)
/* 0A20 */ div.s  $f2, $f8, $f0
/* 0A24 */ lw     $gp, 0x28($sp)
/* 0A28 */ lw     $v1, 0x54($sp)
/* 0A2C */ lbu    $t0, 0x63($sp)
/* 0A30 */ lbu    $t2, 0x62($sp)
/* 0A34 */ lbu    $t3, 0x61($sp)
/* 0A38 */ lw     $at, GOT_ro($gp)
/* 0A3C */ addiu  $v0, $v0, 0x1B0
/* 0A40 */ addiu  $t9, $zero, 0xA0
/* 0A44 */ mul.s  $f16, $f6, $f2
/* 0A48 */ swc1   $f16, 0x0($v0)
/* 0A4C */ lwc1   $f10, 0x4C($sp)
/* 0A50 */ lwc1   $f6, 0x0($v0)
/* 0A54 */ mul.s  $f4, $f10, $f2
/* 0A58 */ neg.s  $f16, $f6
/* 0A5C */ swc1   $f4, 0x4($v0)
/* 0A60 */ lwc1   $f18, 0x50($sp)
/* 0A64 */ mul.s  $f8, $f18, $f2
/* 0A68 */ swc1   $f8, 0x8($v0)
/* 0A6C */ swc1   $f16, 0x14($v1)
/* 0A70 */ lwc1   $f10, 0x4($v0)
/* 0A74 */ lw     $t8, 0x30($v1)
/* 0A78 */ neg.s  $f4, $f10
/* 0A7C */ ori    $t4, $t8, 0x1000
/* 0A80 */ swc1   $f4, 0x18($v1)
/* 0A84 */ lwc1   $f18, 0x8($v0)
/* 0A88 */ neg.s  $f8, $f18
/* 0A8C */ swc1   $f8, 0x1C($v1)
/* 0A90 */ lwc1   $f6, 0xC($s0)
/* 0A94 */ swc1   $f6, 0x20($v1)
/* 0A98 */ lwc1   $f16, 0x10($s0)
/* 0A9C */ swc1   $f16, 0x24($v1)
/* 0AA0 */ lwc1   $f10, 0x14($s0)
/* 0AA4 */ sw     $t4, 0x30($v1)
/* 0AA8 */ sb     $t0, 0x3C($v1)
/* 0AAC */ sb     $t2, 0x3D($v1)
/* 0AB0 */ sb     $t3, 0x3E($v1)
/* 0AB4 */ swc1   $f10, 0x28($v1)
/* 0AB8 */ lwc1   $f4, 0xC($s0)
/* 0ABC */ lwc1   $f18, 0x10($s0)
/* 0AC0 */ lwc1   $f8, 0x14($s0)
/* 0AC4 */ swc1   $f4, 0x80($s0)
/* 0AC8 */ swc1   $f18, 0x84($s0)
/* 0ACC */ swc1   $f8, 0x88($s0)
/* 0AD0 */ lw     $t5, 0xBC($sp)
/* 0AD4 */ lh     $t7, 0x1BE($t5)
/* 0AD8 */ sh     $zero, 0x2($s0)
/* 0ADC */ sh     $zero, 0x4($s0)
/* 0AE0 */ sh     $t7, 0x0($s0)
/* 0AE4 */ lwc1   $f6, %lo(ro_C)($at)
/* 0AE8 */ swc1   $f6, 0x8($s0)
/* 0AEC */ lbu    $t6, 0x37($s1)
/* 0AF0 */ andi   $v0, $t6, 0xFF
/* 0AF4 */ slti   $at, $v0, 0xA1
/* 0AF8 */ bnez   $at, .LB08
/* 0AFC */ sb     $t6, 0x37($s0)
/* 0B00 */ sb     $t9, 0x37($s0)
/* 0B04 */ andi   $v0, $t9, 0xFF
.LB08:
/* 0B08 */ lbu    $t8, 0x36($s0)
/* 0B0C */ lui    $at, 0x3F80
/* 0B10 */ mtc1   $at, $f16
/* 0B14 */ addiu  $t4, $t8, 0x1
/* 0B18 */ multu  $v0, $t4
/* 0B1C */ or     $a0, $s0, $zero
/* 0B20 */ mflo   $t5
/* 0B24 */ sra    $t7, $t5, 8
/* 0B28 */ sb     $t7, 0x37($s0)
/* 0B2C */ lbu    $t9, 0x42($sp)
/* 0B30 */ lbu    $t6, 0x43($sp)
/* 0B34 */ lbu    $t8, 0x41($sp)
/* 0B38 */ sb     $t9, 0x5C($sp)
/* 0B3C */ lw     $t9, GOT_objDrawModel($gp)
/* 0B40 */ lw     $t4, 0xD0($sp)
/* 0B44 */ sb     $t0, 0x43($sp)
/* 0B48 */ sb     $t2, 0x42($sp)
/* 0B4C */ sb     $t3, 0x41($sp)
/* 0B50 */ lw     $a3, 0xCC($sp)
/* 0B54 */ lw     $a2, 0xC8($sp)
/* 0B58 */ lw     $a1, 0xC4($sp)
/* 0B5C */ swc1   $f16, 0x14($sp)
/* 0B60 */ sb     $t6, 0x5D($sp)
/* 0B64 */ sb     $t8, 0x5B($sp)
/* 0B68 */ jalr   $t9
/* 0B6C */ sw     $t4, 0x10($sp)
/* 0B70 */ lbu    $t5, 0x5D($sp)
/* 0B74 */ lbu    $t7, 0x5C($sp)
/* 0B78 */ lbu    $t6, 0x5B($sp)
/* 0B7C */ sb     $t5, 0x43($sp)
/* 0B80 */ sb     $t7, 0x42($sp)
/* 0B84 */ sb     $t6, 0x41($sp)
/* 0B88 */ lb     $t8, 0xAD($s0)
/* 0B8C */ lw     $t9, 0x7C($s0)
/* 0B90 */ lw     $gp, 0x28($sp)
/* 0B94 */ sll    $t4, $t8, 2
/* 0B98 */ addu   $t5, $t9, $t4
/* 0B9C */ lw     $v0, 0x0($t5)
/* 0BA0 */ lhu    $t7, 0x34($v0)
/* 0BA4 */ andi   $t6, $t7, 0xFFF7
/* 0BA8 */ sh     $t6, 0x34($v0)
.LBAC:
/* 0BAC */ lw     $t9, 0xD0($sp)
/* 0BB0 */ lw     $t8, 0xCC($sp)
/* 0BB4 */ or     $a0, $s1, $zero
/* 0BB8 */ sw     $t9, 0x14($sp)
/* 0BBC */ lw     $t9, GOT_text($gp)
/* 0BC0 */ or     $a1, $s2, $zero
/* 0BC4 */ lw     $a2, 0xC4($sp)
/* 0BC8 */ addiu  $t9, $t9, %lo(EWTrobotpatrol_drawLaser)
/* 0BCC */ lw     $a3, 0xC8($sp)
/* 0BD0 */ jalr   $t9
/* 0BD4 */ sw     $t8, 0x10($sp)
/* 0BD8 */ lw     $gp, 0x28($sp)
/* 0BDC */ lw     $ra, 0x2C($sp)
/* 0BE0 */ lw     $s0, 0x1C($sp)
/* 0BE4 */ lw     $s1, 0x20($sp)
/* 0BE8 */ lw     $s2, 0x24($sp)
/* 0BEC */ jr     $ra
/* 0BF0 */ addiu  $sp, $sp, 0xC0

# export 4
glabel EWTrobotpatrol_free
/* 0BF4 */ lui    $gp, 0x0
/* 0BF8 */ ori    $gp, $gp, 0x0
/* 0BFC */ nop
/* 0C00 */ addiu  $sp, $sp, -0x28
/* 0C04 */ sw     $ra, 0x1C($sp)
/* 0C08 */ sw     $gp, 0x18($sp)
/* 0C0C */ sw     $a0, 0x28($sp)
/* 0C10 */ sw     $a1, 0x2C($sp)
/* 0C14 */ lw     $t9, GOT_objFreeObjectType($gp)
/* 0C18 */ lw     $a0, 0x28($sp)
/* 0C1C */ addiu  $a1, $zero, 0x4
/* 0C20 */ jalr   $t9
/* 0C24 */ nop
/* 0C28 */ lw     $gp, 0x18($sp)
/* 0C2C */ lw     $t6, 0x28($sp)
/* 0C30 */ lw     $t9, GOT_voxPathFree($gp)
/* 0C34 */ lw     $a1, 0xB8($t6)
/* 0C38 */ addiu  $a0, $a1, 0x24
/* 0C3C */ jalr   $t9
/* 0C40 */ sw     $a1, 0x24($sp)
/* 0C44 */ lw     $gp, 0x18($sp)
/* 0C48 */ lw     $a0, 0x28($sp)
/* 0C4C */ lw     $t7, GOT_gDLL_expgfx($gp)
/* 0C50 */ lw     $t7, 0x0($t7)
/* 0C54 */ lw     $t8, 0x0($t7)
/* 0C58 */ lw     $t9, 0x18($t8)  # gDLL_expgfx[5]
/* 0C5C */ jalr   $t9
/* 0C60 */ nop
/* 0C64 */ lw     $gp, 0x18($sp)
/* 0C68 */ lw     $a1, 0x24($sp)
/* 0C6C */ lw     $a0, 0x28($sp)
/* 0C70 */ lw     $t9, GOT_text($gp)
/* 0C74 */ lw     $a3, 0x2C($sp)
/* 0C78 */ addiu  $a2, $a1, 0x1A8
/* 0C7C */ addiu  $t9, $t9, %lo(EWTrobotpatrol_freeSearchlight)
/* 0C80 */ jalr   $t9
/* 0C84 */ nop
/* 0C88 */ lw     $gp, 0x18($sp)
/* 0C8C */ lw     $ra, 0x1C($sp)
/* 0C90 */ addiu  $sp, $sp, 0x28
/* 0C94 */ jr     $ra
/* 0C98 */ nop

# export 5
glabel EWTrobotpatrol_getModelFlags
/* 0C9C */ sw     $a0, 0x0($sp)
/* 0CA0 */ addiu  $v0, $zero, 0x9
/* 0CA4 */ jr     $ra
/* 0CA8 */ nop

# export 6
glabel EWTrobotpatrol_getStateSize
/* 0CAC */ sw     $a0, 0x0($sp)
/* 0CB0 */ sw     $a1, 0x4($sp)
/* 0CB4 */ addiu  $v0, $zero, 0x20C
/* 0CB8 */ jr     $ra
/* 0CBC */ nop

# On patrol follows its path; when alarmed aims the laser, searches, and fires every 150 frames.
glabel EWTrobotpatrol_updateBehaviour
/* 0CC0 */ lui    $gp, 0x0
/* 0CC4 */ ori    $gp, $gp, 0x0
/* 0CC8 */ nop
/* 0CCC */ addiu  $sp, $sp, -0x68
/* 0CD0 */ sw     $s0, 0x24($sp)
/* 0CD4 */ or     $s0, $a1, $zero
/* 0CD8 */ sw     $ra, 0x2C($sp)
/* 0CDC */ sw     $gp, 0x28($sp)
/* 0CE0 */ sw     $a0, 0x68($sp)
/* 0CE4 */ sw     $a2, 0x70($sp)
/* 0CE8 */ sw     $a3, 0x74($sp)
/* 0CEC */ lw     $t6, 0x68($sp)
/* 0CF0 */ lw     $t9, GOT_objGetPlayer($gp)
/* 0CF4 */ lw     $t7, 0xB8($t6)
/* 0CF8 */ jalr   $t9
/* 0CFC */ sw     $t7, 0x60($sp)
/* 0D00 */ lw     $v1, 0x68($sp)
/* 0D04 */ sw     $v0, 0x64($sp)
/* 0D08 */ lwc1   $f6, 0xC($v0)
/* 0D0C */ lwc1   $f4, 0xC($v1)
/* 0D10 */ lw     $gp, 0x28($sp)
/* 0D14 */ sub.s  $f8, $f4, $f6
/* 0D18 */ lw     $t9, GOT_sqrtf($gp)
/* 0D1C */ swc1   $f8, 0x50($sp)
/* 0D20 */ lwc1   $f16, 0x10($v0)
/* 0D24 */ lwc1   $f10, 0x10($v1)
/* 0D28 */ sub.s  $f18, $f10, $f16
/* 0D2C */ lwc1   $f10, 0x50($sp)
/* 0D30 */ swc1   $f18, 0x54($sp)
/* 0D34 */ lwc1   $f6, 0x14($v0)
/* 0D38 */ lwc1   $f4, 0x14($v1)
/* 0D3C */ mul.s  $f16, $f10, $f10
/* 0D40 */ lwc1   $f18, 0x54($sp)
/* 0D44 */ sub.s  $f8, $f4, $f6
/* 0D48 */ mul.s  $f4, $f18, $f18
/* 0D4C */ swc1   $f8, 0x58($sp)
/* 0D50 */ lwc1   $f8, 0x58($sp)
/* 0D54 */ mul.s  $f10, $f8, $f8
/* 0D58 */ add.s  $f6, $f16, $f4
/* 0D5C */ jalr   $t9
/* 0D60 */ add.s  $f12, $f10, $f6
/* 0D64 */ lw     $gp, 0x28($sp)
/* 0D68 */ lw     $a0, 0x64($sp)
/* 0D6C */ swc1   $f0, 0x5C($sp)
/* 0D70 */ lw     $t9, GOT_voxWorldToCell($gp)
/* 0D74 */ addiu  $a1, $sp, 0x48
/* 0D78 */ addiu  $a0, $a0, 0xC
/* 0D7C */ jalr   $t9
/* 0D80 */ nop
/* 0D84 */ lh     $t8, 0x4A($sp)
/* 0D88 */ lw     $gp, 0x28($sp)
/* 0D8C */ lw     $a0, 0x68($sp)
/* 0D90 */ addiu  $t9, $t8, 0x2
/* 0D94 */ sh     $t9, 0x4A($sp)
/* 0D98 */ lw     $t9, GOT_voxWorldToCell($gp)
/* 0D9C */ addiu  $a0, $a0, 0xC
/* 0DA0 */ sw     $a0, 0x38($sp)
/* 0DA4 */ jalr   $t9
/* 0DA8 */ addiu  $a1, $sp, 0x40
/* 0DAC */ lw     $gp, 0x28($sp)
/* 0DB0 */ addiu  $a0, $sp, 0x48
/* 0DB4 */ addiu  $a1, $sp, 0x40
/* 0DB8 */ lw     $t9, GOT_voxLineOfSight($gp)
/* 0DBC */ or     $a2, $zero, $zero
/* 0DC0 */ or     $a3, $zero, $zero
/* 0DC4 */ jalr   $t9
/* 0DC8 */ sw     $zero, 0x10($sp)
/* 0DCC */ lbu    $v1, 0x1F($s0)
/* 0DD0 */ lw     $gp, 0x28($sp)
/* 0DD4 */ sb     $v0, 0x21($s0)
/* 0DD8 */ beqz   $v1, .L1010
/* 0DDC */ addiu  $at, $zero, 0x2
/* 0DE0 */ bne    $v1, $at, .L1010
/* 0DE4 */ lw     $a1, 0x68($sp)
/* 0DE8 */ lw     $t9, 0x78($s0)
/* 0DEC */ lw     $a0, 0x74($s0)
/* 0DF0 */ addiu  $a2, $zero, 0x1
/* 0DF4 */ jalr   $t9
/* 0DF8 */ or     $a3, $zero, $zero
/* 0DFC */ lbu    $v1, 0x20($s0)
/* 0E00 */ lw     $gp, 0x28($sp)
/* 0E04 */ addiu  $at, $zero, 0x1
/* 0E08 */ beqz   $v1, .LE2C
/* 0E0C */ lw     $a0, 0x60($sp)
/* 0E10 */ beq    $v1, $at, .LE9C
/* 0E14 */ lw     $a0, 0x68($sp)
/* 0E18 */ addiu  $at, $zero, 0x2
/* 0E1C */ beq    $v1, $at, .LF28
/* 0E20 */ lw     $a0, 0x68($sp)
/* 0E24 */ b      .L1154
/* 0E28 */ lw     $ra, 0x2C($sp)
.LE2C:
/* 0E2C */ lw     $t9, GOT_text($gp)
/* 0E30 */ addiu  $a0, $a0, 0x154
/* 0E34 */ addiu  $a1, $zero, 0x2
/* 0E38 */ addiu  $t9, $t9, %lo(EWTrobotpatrol_aimLaser)
/* 0E3C */ jalr   $t9
/* 0E40 */ lw     $a2, 0x64($sp)
/* 0E44 */ lw     $gp, 0x28($sp)
/* 0E48 */ lw     $a0, 0x68($sp)
/* 0E4C */ lw     $a1, 0x70($sp)
/* 0E50 */ lw     $t9, GOT_text($gp)
/* 0E54 */ or     $a2, $s0, $zero
/* 0E58 */ or     $a3, $zero, $zero
/* 0E5C */ addiu  $t9, $t9, %lo(EWTrobotpatrol_steer)
/* 0E60 */ jalr   $t9
/* 0E64 */ nop
/* 0E68 */ beqz   $v0, .L1150
/* 0E6C */ lw     $gp, 0x28($sp)
/* 0E70 */ lw     $t9, GOT_bcopy($gp)
/* 0E74 */ addiu  $a0, $s0, 0x4C
/* 0E78 */ addiu  $a1, $s0, 0x58
/* 0E7C */ jalr   $t9
/* 0E80 */ addiu  $a2, $zero, 0xC
/* 0E84 */ lw     $gp, 0x28($sp)
/* 0E88 */ addiu  $t0, $zero, 0x1
/* 0E8C */ addiu  $t1, $zero, 0x12C
/* 0E90 */ sb     $t0, 0x20($s0)
/* 0E94 */ b      .L1150
/* 0E98 */ sh     $t1, 0x18($s0)
.LE9C:
/* 0E9C */ lw     $t9, GOT_text($gp)
/* 0EA0 */ lw     $a1, 0x70($sp)
/* 0EA4 */ or     $a2, $s0, $zero
/* 0EA8 */ addiu  $t9, $t9, %lo(EWTrobotpatrol_steer)
/* 0EAC */ jalr   $t9
/* 0EB0 */ addiu  $a3, $zero, 0x1
/* 0EB4 */ lui    $at, 0x4396
/* 0EB8 */ mtc1   $at, $f16
/* 0EBC */ lwc1   $f18, 0x5C($sp)
/* 0EC0 */ lw     $gp, 0x28($sp)
/* 0EC4 */ c.lt.s $f18, $f16
/* 0EC8 */ nop
/* 0ECC */ bc1f   .LEF8
/* 0ED0 */ nop
/* 0ED4 */ lbu    $t2, 0x21($s0)
/* 0ED8 */ addiu  $t3, $zero, 0x2
/* 0EDC */ addiu  $t4, $zero, 0x12C
/* 0EE0 */ beqz   $t2, .LEF8
/* 0EE4 */ nop
/* 0EE8 */ sb     $t3, 0x20($s0)
/* 0EEC */ sh     $t4, 0x18($s0)
/* 0EF0 */ b      .L1150
/* 0EF4 */ sh     $zero, 0x1A($s0)
.LEF8:
/* 0EF8 */ lw     $t6, GOT_D_8008C950($gp)
/* 0EFC */ lh     $t5, 0x18($s0)
/* 0F00 */ lbu    $t6, 0x0($t6)
/* 0F04 */ subu   $t7, $t5, $t6
/* 0F08 */ sh     $t7, 0x18($s0)
/* 0F0C */ lh     $t8, 0x18($s0)
/* 0F10 */ bgezl  $t8, .L1154
/* 0F14 */ lw     $ra, 0x2C($sp)
/* 0F18 */ sb     $zero, 0x1E($s0)
/* 0F1C */ sb     $zero, 0x1F($s0)
/* 0F20 */ b      .L1150
/* 0F24 */ sb     $zero, 0x20($s0)
.LF28:
/* 0F28 */ lw     $t9, GOT_text($gp)
/* 0F2C */ lw     $a1, 0x70($sp)
/* 0F30 */ or     $a2, $s0, $zero
/* 0F34 */ addiu  $t9, $t9, %lo(EWTrobotpatrol_steer)
/* 0F38 */ jalr   $t9
/* 0F3C */ addiu  $a3, $zero, 0x1
/* 0F40 */ lui    $at, 0x4396
/* 0F44 */ mtc1   $at, $f4
/* 0F48 */ lwc1   $f8, 0x5C($sp)
/* 0F4C */ lw     $gp, 0x28($sp)
/* 0F50 */ addiu  $t0, $zero, 0x1
/* 0F54 */ c.lt.s $f4, $f8
/* 0F58 */ nop
/* 0F5C */ bc1tl  .LF74
/* 0F60 */ sb     $t0, 0x20($s0)
/* 0F64 */ lbu    $t9, 0x21($s0)
/* 0F68 */ bnez   $t9, .LF74
/* 0F6C */ nop
/* 0F70 */ sb     $t0, 0x20($s0)
.LF74:
/* 0F74 */ lw     $t2, GOT_D_8008C950($gp)
/* 0F78 */ lh     $t1, 0x1A($s0)
/* 0F7C */ lbu    $t2, 0x0($t2)
/* 0F80 */ subu   $t3, $t1, $t2
/* 0F84 */ sh     $t3, 0x1A($s0)
/* 0F88 */ lh     $v0, 0x1A($s0)
/* 0F8C */ bgez   $v0, .LF9C
/* 0F90 */ nop
/* 0F94 */ sh     $zero, 0x1A($s0)
/* 0F98 */ lh     $v0, 0x1A($s0)
.LF9C:
/* 0F9C */ bnel   $v0, $zero, .L1154
/* 0FA0 */ lw     $ra, 0x2C($sp)
/* 0FA4 */ lbu    $t4, 0x21($s0)
/* 0FA8 */ lw     $a0, 0x64($sp)
/* 0FAC */ beql   $t4, $zero, .L1008
/* 0FB0 */ addiu  $t2, $zero, 0x96
/* 0FB4 */ lw     $t5, 0x68($a0)
/* 0FB8 */ addiu  $a1, $zero, 0x9
/* 0FBC */ lw     $t6, 0x0($t5)
/* 0FC0 */ lw     $t9, 0x10C($t6)
/* 0FC4 */ jalr   $t9
/* 0FC8 */ nop
/* 0FCC */ bnez   $v0, .L1004
/* 0FD0 */ lw     $gp, 0x28($sp)
/* 0FD4 */ lw     $a0, 0x64($sp)
/* 0FD8 */ addiu  $a1, $zero, 0x1
/* 0FDC */ lw     $t7, 0x68($a0)
/* 0FE0 */ lw     $t8, 0x0($t7)
/* 0FE4 */ lw     $t9, 0x10C($t8)
/* 0FE8 */ jalr   $t9
/* 0FEC */ nop
/* 0FF0 */ beqz   $v0, .L1004
/* 0FF4 */ lw     $gp, 0x28($sp)
/* 0FF8 */ lw     $t1, 0x60($sp)
/* 0FFC */ addiu  $t0, $zero, 0x3
/* 1000 */ sb     $t0, 0x1A4($t1)
.L1004:
/* 1004 */ addiu  $t2, $zero, 0x96
.L1008:
/* 1008 */ b      .L1150
/* 100C */ sh     $t2, 0x1A($s0)
.L1010:
/* 1010 */ lw     $at, GOT_ro($gp)
/* 1014 */ lw     $t3, 0x60($sp)
/* 1018 */ lwc1   $f10, %lo(ro_10)($at)
/* 101C */ addiu  $at, $zero, -0x1
/* 1020 */ swc1   $f10, 0x198($t3)
/* 1024 */ lw     $t4, 0x4($s0)
/* 1028 */ beq    $t4, $at, .L10A8
/* 102C */ nop
/* 1030 */ lw     $t9, GOT_text($gp)
/* 1034 */ lw     $a0, 0x68($sp)
/* 1038 */ or     $a1, $s0, $zero
/* 103C */ addiu  $t9, $t9, %lo(EWTrobotpatrol_followPath)
/* 1040 */ jalr   $t9
/* 1044 */ lw     $a2, 0x70($sp)
/* 1048 */ lbu    $v0, 0x1D($s0)
/* 104C */ lw     $gp, 0x28($sp)
/* 1050 */ lui    $at, 0x4040
/* 1054 */ blez   $v0, .L1064
/* 1058 */ addiu  $t5, $v0, -0x1
/* 105C */ sb     $t5, 0x1D($s0)
/* 1060 */ andi   $v0, $t5, 0xFF
.L1064:
/* 1064 */ bnez   $v0, .L10A8
/* 1068 */ nop
/* 106C */ lwc1   $f6, 0x14($s0)
/* 1070 */ mtc1   $at, $f18
/* 1074 */ lw     $a1, 0x68($sp)
/* 1078 */ c.lt.s $f6, $f18
/* 107C */ nop
/* 1080 */ bc1f   .L10A8
/* 1084 */ nop
/* 1088 */ lw     $t9, 0x78($s0)
/* 108C */ lw     $a0, 0x74($s0)
/* 1090 */ or     $a2, $zero, $zero
/* 1094 */ jalr   $t9
/* 1098 */ lw     $a3, 0x4($s0)
/* 109C */ lw     $gp, 0x28($sp)
/* 10A0 */ addiu  $t6, $zero, 0x78
/* 10A4 */ sb     $t6, 0x1D($s0)
.L10A8:
/* 10A8 */ lw     $t9, GOT_text($gp)
/* 10AC */ lw     $a0, 0x68($sp)
/* 10B0 */ or     $a1, $s0, $zero
/* 10B4 */ addiu  $t9, $t9, %lo(EWTrobotpatrol_lookForPlayer)
/* 10B8 */ jalr   $t9
/* 10BC */ nop
/* 10C0 */ lbu    $t7, 0x1E($s0)
/* 10C4 */ addiu  $at, $zero, 0x2
/* 10C8 */ lw     $gp, 0x28($sp)
/* 10CC */ bnel   $t7, $at, .L1154
/* 10D0 */ lw     $ra, 0x2C($sp)
/* 10D4 */ lw     $t8, GOT_gDLL_amsfx($gp)
/* 10D8 */ sw     $zero, 0x10($sp)
/* 10DC */ sw     $zero, 0x14($sp)
/* 10E0 */ lw     $t8, 0x0($t8)
/* 10E4 */ sw     $zero, 0x18($sp)
/* 10E8 */ lw     $a0, 0x68($sp)
/* 10EC */ lw     $t0, 0x0($t8)
/* 10F0 */ addiu  $a1, $zero, 0x112
/* 10F4 */ addiu  $a2, $zero, 0x7F
/* 10F8 */ lw     $t9, 0xC($t0)  # gDLL_amsfx[2]
/* 10FC */ or     $a3, $zero, $zero
/* 1100 */ jalr   $t9
/* 1104 */ nop
/* 1108 */ lw     $gp, 0x28($sp)
/* 110C */ lw     $v1, 0x60($sp)
/* 1110 */ mtc1   $zero, $f4
/* 1114 */ lw     $at, GOT_ro($gp)
/* 1118 */ addiu  $a1, $s0, 0x4C
/* 111C */ addiu  $a2, $zero, 0xC
/* 1120 */ lwc1   $f16, %lo(ro_14)($at)
/* 1124 */ sb     $zero, 0x1C4($v1)
/* 1128 */ swc1   $f4, 0x1A8($v1)
/* 112C */ swc1   $f16, 0x198($v1)
/* 1130 */ lw     $t9, GOT_bcopy($gp)
/* 1134 */ lw     $a0, 0x38($sp)
/* 1138 */ jalr   $t9
/* 113C */ nop
/* 1140 */ lw     $gp, 0x28($sp)
/* 1144 */ addiu  $t1, $zero, 0x2
/* 1148 */ sb     $t1, 0x1F($s0)
/* 114C */ sb     $zero, 0x20($s0)
.L1150:
/* 1150 */ lw     $ra, 0x2C($sp)
.L1154:
/* 1154 */ lw     $s0, 0x24($sp)
/* 1158 */ addiu  $sp, $sp, 0x68
/* 115C */ jr     $ra
/* 1160 */ nop

# Alarm if the player is within 150 units and in the cone of the search light.
glabel EWTrobotpatrol_lookForPlayer
/* 1164 */ lui    $gp, 0x0
/* 1168 */ ori    $gp, $gp, 0x0
/* 116C */ nop
/* 1170 */ addiu  $sp, $sp, -0x80
/* 1174 */ sw     $s1, 0x1C($sp)
/* 1178 */ or     $s1, $a1, $zero
/* 117C */ sw     $ra, 0x24($sp)
/* 1180 */ sw     $gp, 0x20($sp)
/* 1184 */ sw     $s0, 0x18($sp)
/* 1188 */ lw     $t9, GOT_objGetPlayer($gp)
/* 118C */ sw     $a0, 0x80($sp)
/* 1190 */ jalr   $t9
/* 1194 */ nop
/* 1198 */ lbu    $t6, 0x1E($s1)
/* 119C */ lw     $gp, 0x20($sp)
/* 11A0 */ lw     $a0, 0x80($sp)
/* 11A4 */ addiu  $at, $zero, 0x2
/* 11A8 */ or     $s0, $v0, $zero
/* 11AC */ beq    $t6, $at, .L1388
/* 11B0 */ sw     $v0, 0x7C($s1)
/* 11B4 */ lw     $t7, 0xB8($a0)
/* 11B8 */ lw     $t9, GOT_sqrtf($gp)
/* 11BC */ sw     $t7, 0x58($sp)
/* 11C0 */ lwc1   $f6, 0xC($a0)
/* 11C4 */ lwc1   $f4, 0xC($v0)
/* 11C8 */ sub.s  $f8, $f4, $f6
/* 11CC */ swc1   $f8, 0x70($sp)
/* 11D0 */ lwc1   $f16, 0x10($a0)
/* 11D4 */ lwc1   $f10, 0x10($v0)
/* 11D8 */ sub.s  $f18, $f10, $f16
/* 11DC */ lwc1   $f10, 0x70($sp)
/* 11E0 */ swc1   $f18, 0x74($sp)
/* 11E4 */ lwc1   $f6, 0x14($a0)
/* 11E8 */ lwc1   $f4, 0x14($v0)
/* 11EC */ mul.s  $f16, $f10, $f10
/* 11F0 */ lwc1   $f18, 0x74($sp)
/* 11F4 */ sub.s  $f8, $f4, $f6
/* 11F8 */ mul.s  $f4, $f18, $f18
/* 11FC */ swc1   $f8, 0x78($sp)
/* 1200 */ lwc1   $f8, 0x78($sp)
/* 1204 */ mul.s  $f10, $f8, $f8
/* 1208 */ add.s  $f6, $f16, $f4
/* 120C */ jalr   $t9
/* 1210 */ add.s  $f12, $f10, $f6
/* 1214 */ lui    $at, 0x4316
/* 1218 */ mtc1   $at, $f18
/* 121C */ lw     $gp, 0x20($sp)
/* 1220 */ c.lt.s $f0, $f18
/* 1224 */ nop
/* 1228 */ bc1fl  .L138C
/* 122C */ lw     $ra, 0x24($sp)
/* 1230 */ lbu    $t8, 0x21($s1)
/* 1234 */ lw     $v0, 0x58($sp)
/* 1238 */ beql   $t8, $zero, .L1334
/* 123C */ lbu    $t7, 0x1E($s1)
/* 1240 */ lw     $t9, 0x1AC($v0)
/* 1244 */ lwc1   $f16, 0xC($s0)
/* 1248 */ addiu  $v0, $v0, 0x1A8
/* 124C */ lwc1   $f4, 0xC($t9)
/* 1250 */ lw     $t9, GOT_sqrtf($gp)
/* 1254 */ sub.s  $f8, $f16, $f4
/* 1258 */ swc1   $f8, 0x64($sp)
/* 125C */ lw     $t0, 0x4($v0)
/* 1260 */ lwc1   $f10, 0x10($s0)
/* 1264 */ lwc1   $f6, 0x10($t0)
/* 1268 */ sub.s  $f18, $f10, $f6
/* 126C */ swc1   $f18, 0x68($sp)
/* 1270 */ lw     $t1, 0x4($v0)
/* 1274 */ lwc1   $f16, 0x14($s0)
/* 1278 */ lwc1   $f4, 0x14($t1)
/* 127C */ sub.s  $f8, $f16, $f4
/* 1280 */ swc1   $f8, 0x6C($sp)
/* 1284 */ lwc1   $f0, 0x8($v0)
/* 1288 */ lwc1   $f2, 0x10($v0)
/* 128C */ sw     $v0, 0x34($sp)
/* 1290 */ mul.s  $f10, $f0, $f0
/* 1294 */ nop
/* 1298 */ mul.s  $f6, $f2, $f2
/* 129C */ jalr   $t9
/* 12A0 */ add.s  $f12, $f10, $f6
/* 12A4 */ lw     $v0, 0x34($sp)
/* 12A8 */ lw     $gp, 0x20($sp)
/* 12AC */ mov.s  $f14, $f0
/* 12B0 */ lw     $t2, 0x4($v0)
/* 12B4 */ lw     $t9, GOT_arctan2f($gp)
/* 12B8 */ lh     $t3, 0x0($t2)
/* 12BC */ negu   $t4, $t3
/* 12C0 */ sh     $t4, 0x3C($sp)
/* 12C4 */ jalr   $t9
/* 12C8 */ lwc1   $f12, 0xC($v0)
/* 12CC */ lw     $gp, 0x20($sp)
/* 12D0 */ negu   $t5, $v0
/* 12D4 */ sh     $t5, 0x3E($sp)
/* 12D8 */ lw     $t9, GOT_vec3fRotateYpr($gp)
/* 12DC */ sh     $zero, 0x40($sp)
/* 12E0 */ addiu  $a0, $sp, 0x3C
/* 12E4 */ jalr   $t9
/* 12E8 */ addiu  $a1, $sp, 0x64
/* 12EC */ lwc1   $f0, 0x64($sp)
/* 12F0 */ lwc1   $f2, 0x68($sp)
/* 12F4 */ lw     $gp, 0x20($sp)
/* 12F8 */ mul.s  $f18, $f0, $f0
/* 12FC */ lw     $t9, GOT_sqrtf($gp)
/* 1300 */ mul.s  $f16, $f2, $f2
/* 1304 */ jalr   $t9
/* 1308 */ add.s  $f12, $f18, $f16
/* 130C */ lui    $at, 0x4220
/* 1310 */ mtc1   $at, $f4
/* 1314 */ lw     $gp, 0x20($sp)
/* 1318 */ addiu  $t6, $zero, 0x2
/* 131C */ c.le.s $f0, $f4
/* 1320 */ nop
/* 1324 */ bc1fl  .L1334
/* 1328 */ lbu    $t7, 0x1E($s1)
/* 132C */ sb     $t6, 0x1E($s1)
/* 1330 */ lbu    $t7, 0x1E($s1)
.L1334:
/* 1334 */ addiu  $at, $zero, 0x2
/* 1338 */ beql   $t7, $at, .L138C
/* 133C */ lw     $ra, 0x24($sp)
/* 1340 */ lw     $t8, 0x68($s0)
/* 1344 */ or     $a0, $s0, $zero
/* 1348 */ addiu  $a1, $zero, 0x2
/* 134C */ lw     $t9, 0x0($t8)
/* 1350 */ lw     $t9, 0x10C($t9)
/* 1354 */ jalr   $t9
/* 1358 */ nop
/* 135C */ addiu  $at, $zero, 0x3
/* 1360 */ beq    $v0, $at, .L137C
/* 1364 */ lw     $gp, 0x20($sp)
/* 1368 */ addiu  $at, $zero, 0x4
/* 136C */ beql   $v0, $at, .L1380
/* 1370 */ addiu  $t0, $zero, 0x2
/* 1374 */ b      .L1388
/* 1378 */ sb     $zero, 0x1E($s1)
.L137C:
/* 137C */ addiu  $t0, $zero, 0x2
.L1380:
/* 1380 */ sb     $t0, 0x1E($s1)
/* 1384 */ sw     $s0, 0x7C($s1)
.L1388:
/* 1388 */ lw     $ra, 0x24($sp)
.L138C:
/* 138C */ lw     $s0, 0x18($sp)
/* 1390 */ lw     $s1, 0x1C($sp)
/* 1394 */ jr     $ra
/* 1398 */ addiu  $sp, $sp, 0x80

# same code as RobotPatrol_initMovement: mass, thrust and float height
glabel EWTrobotpatrol_initMovement
/* 139C */ lui    $gp, 0x0
/* 13A0 */ ori    $gp, $gp, 0x0
/* 13A4 */ nop
/* 13A8 */ lui    $at, 0x4248
/* 13AC */ mtc1   $at, $f2
/* 13B0 */ lui    $at, 0x3F80
/* 13B4 */ mtc1   $at, $f12
/* 13B8 */ lui    $at, 0x3F00
/* 13BC */ mtc1   $at, $f14
/* 13C0 */ sw     $a1, 0x4($sp)
/* 13C4 */ mul.s  $f6, $f2, $f14
/* 13C8 */ lui    $at, 0x40E0
/* 13CC */ mtc1   $at, $f10
/* 13D0 */ swc1   $f2, 0x6C($a2)
/* 13D4 */ lui    $at, 0x4000
/* 13D8 */ swc1   $f10, 0x70($a2)
/* 13DC */ div.s  $f4, $f12, $f2
/* 13E0 */ mul.s  $f0, $f6, $f14
/* 13E4 */ swc1   $f0, 0x78($a2)
/* 13E8 */ div.s  $f8, $f12, $f0
/* 13EC */ swc1   $f4, 0x7C($a2)
/* 13F0 */ mtc1   $at, $f4
/* 13F4 */ swc1   $f8, 0x80($a2)
/* 13F8 */ lwc1   $f16, 0x10($a0)
/* 13FC */ sh     $zero, 0x8C($a2)
/* 1400 */ swc1   $f4, 0x88($a2)
/* 1404 */ add.s  $f18, $f16, $f2
/* 1408 */ swc1   $f18, 0x84($a2)
/* 140C */ jr     $ra
/* 1410 */ nop

# Force to acceleration and speed; the drag that it calculates is set to 0 again.
glabel EWTrobotpatrol_updateVelocity
/* 1414 */ lui    $gp, 0x0
/* 1418 */ ori    $gp, $gp, 0x0
/* 141C */ nop
/* 1420 */ addiu  $sp, $sp, -0x20
/* 1424 */ mtc1   $zero, $f12
/* 1428 */ sw     $ra, 0x1C($sp)
/* 142C */ sw     $gp, 0x18($sp)
/* 1430 */ lw     $at, GOT_D_8008C958($gp)
/* 1434 */ lwc1   $f10, 0x70($a2)
/* 1438 */ lwc1   $f0, 0x44($a2)
/* 143C */ lwc1   $f4, 0x0($at)
/* 1440 */ lui    $at, 0x4270
/* 1444 */ mtc1   $at, $f6
/* 1448 */ lw     $at, GOT_ro($gp)
/* 144C */ swc1   $f12, 0x24($a2)
/* 1450 */ div.s  $f8, $f4, $f6
/* 1454 */ swc1   $f12, 0x28($a2)
/* 1458 */ swc1   $f12, 0x2C($a2)
/* 145C */ lwc1   $f16, 0x3C($a2)
/* 1460 */ lwc1   $f2, 0x40($a2)
/* 1464 */ addiu  $a3, $a1, 0x80
/* 1468 */ c.lt.s $f12, $f16
/* 146C */ swc1   $f8, 0x74($a2)
/* 1470 */ lwc1   $f18, %lo(ro_18)($at)
/* 1474 */ mul.s  $f14, $f10, $f18
/* 1478 */ nop
/* 147C */ mul.s  $f4, $f0, $f0
/* 1480 */ nop
/* 1484 */ mul.s  $f6, $f16, $f16
/* 1488 */ swc1   $f4, 0x38($a2)
/* 148C */ lwc1   $f4, 0x38($a2)
/* 1490 */ mul.s  $f8, $f6, $f14
/* 1494 */ nop
/* 1498 */ mul.s  $f10, $f2, $f2
/* 149C */ swc1   $f8, 0x30($a2)
/* 14A0 */ mul.s  $f18, $f10, $f14
/* 14A4 */ nop
/* 14A8 */ mul.s  $f6, $f4, $f14
/* 14AC */ swc1   $f18, 0x34($a2)
/* 14B0 */ bc1f   .L14C4
/* 14B4 */ swc1   $f6, 0x38($a2)
/* 14B8 */ lwc1   $f8, 0x30($a2)
/* 14BC */ neg.s  $f10, $f8
/* 14C0 */ swc1   $f10, 0x30($a2)
.L14C4:
/* 14C4 */ lwc1   $f18, 0x40($a2)
/* 14C8 */ c.lt.s $f12, $f18
/* 14CC */ nop
/* 14D0 */ bc1fl  .L14E8
/* 14D4 */ lwc1   $f8, 0x44($a2)
/* 14D8 */ lwc1   $f4, 0x34($a2)
/* 14DC */ neg.s  $f6, $f4
/* 14E0 */ swc1   $f6, 0x34($a2)
/* 14E4 */ lwc1   $f8, 0x44($a2)
.L14E8:
/* 14E8 */ c.lt.s $f12, $f8
/* 14EC */ nop
/* 14F0 */ bc1fl  .L1508
/* 14F4 */ lwc1   $f4, 0x24($a2)
/* 14F8 */ lwc1   $f10, 0x38($a2)
/* 14FC */ neg.s  $f18, $f10
/* 1500 */ swc1   $f18, 0x38($a2)
/* 1504 */ lwc1   $f4, 0x24($a2)
.L1508:
/* 1508 */ lwc1   $f6, 0x28($a2)
/* 150C */ lwc1   $f8, 0x2C($a2)
/* 1510 */ lw     $t9, GOT_text($gp)
/* 1514 */ swc1   $f12, 0x30($a2)
/* 1518 */ swc1   $f12, 0x34($a2)
/* 151C */ swc1   $f12, 0x38($a2)
/* 1520 */ swc1   $f4, 0x18($a2)
/* 1524 */ swc1   $f6, 0x1C($a2)
/* 1528 */ swc1   $f8, 0x20($a2)
/* 152C */ addiu  $t9, $t9, %lo(EWTrobotpatrol_updateBehaviour)
/* 1530 */ jalr   $t9
/* 1534 */ sw     $a2, 0x28($sp)
/* 1538 */ lw     $a2, 0x28($sp)
/* 153C */ lw     $gp, 0x18($sp)
/* 1540 */ lwc1   $f10, 0x18($a2)
/* 1544 */ lwc1   $f18, 0x0($a2)
/* 1548 */ lwc1   $f6, 0x1C($a2)
/* 154C */ lwc1   $f8, 0x4($a2)
/* 1550 */ add.s  $f4, $f10, $f18
/* 1554 */ lwc1   $f18, 0x20($a2)
/* 1558 */ lwc1   $f0, 0x7C($a2)
/* 155C */ add.s  $f10, $f6, $f8
/* 1560 */ swc1   $f4, 0x18($a2)
/* 1564 */ lwc1   $f4, 0x8($a2)
/* 1568 */ lwc1   $f2, 0x74($a2)
/* 156C */ swc1   $f10, 0x1C($a2)
/* 1570 */ add.s  $f6, $f18, $f4
/* 1574 */ lwc1   $f8, 0x1C($a2)
/* 1578 */ swc1   $f6, 0x20($a2)
/* 157C */ mul.s  $f10, $f8, $f0
/* 1580 */ lwc1   $f18, 0x20($a2)
/* 1584 */ lwc1   $f6, 0x18($a2)
/* 1588 */ mul.s  $f4, $f18, $f0
/* 158C */ nop
/* 1590 */ mul.s  $f8, $f6, $f0
/* 1594 */ swc1   $f10, 0x4C($a2)
/* 1598 */ lwc1   $f18, 0x4C($a2)
/* 159C */ swc1   $f4, 0x50($a2)
/* 15A0 */ lwc1   $f6, 0x50($a2)
/* 15A4 */ mul.s  $f10, $f8, $f2
/* 15A8 */ swc1   $f10, 0x48($a2)
/* 15AC */ mul.s  $f4, $f18, $f2
/* 15B0 */ lwc1   $f18, 0x3C($a2)
/* 15B4 */ lwc1   $f10, 0x48($a2)
/* 15B8 */ mul.s  $f8, $f6, $f2
/* 15BC */ swc1   $f4, 0x4C($a2)
/* 15C0 */ add.s  $f4, $f10, $f18
/* 15C4 */ lwc1   $f6, 0x4C($a2)
/* 15C8 */ swc1   $f8, 0x50($a2)
/* 15CC */ lwc1   $f8, 0x40($a2)
/* 15D0 */ swc1   $f4, 0x3C($a2)
/* 15D4 */ lwc1   $f4, 0x44($a2)
/* 15D8 */ lwc1   $f18, 0x50($a2)
/* 15DC */ add.s  $f10, $f6, $f8
/* 15E0 */ add.s  $f6, $f18, $f4
/* 15E4 */ swc1   $f10, 0x40($a2)
/* 15E8 */ swc1   $f6, 0x44($a2)
/* 15EC */ lw     $ra, 0x1C($sp)
/* 15F0 */ jr     $ra
/* 15F4 */ addiu  $sp, $sp, 0x20

# same code as RobotPatrol_steer: mode 0 brakes, mode 1 flies to the point
glabel EWTrobotpatrol_steer
/* 15F8 */ lui    $gp, 0x0
/* 15FC */ ori    $gp, $gp, 0x0
/* 1600 */ nop
/* 1604 */ addiu  $sp, $sp, -0x20
/* 1608 */ sw     $ra, 0x1C($sp)
/* 160C */ sw     $gp, 0x18($sp)
/* 1610 */ sw     $a2, 0x28($sp)
/* 1614 */ beqz   $a3, .L162C
/* 1618 */ addiu  $at, $zero, 0x1
/* 161C */ beq    $a3, $at, .L1648
/* 1620 */ or     $v0, $zero, $zero
/* 1624 */ b      .L1664
/* 1628 */ nop
.L162C:
/* 162C */ lw     $t9, GOT_text($gp)
/* 1630 */ lw     $a2, 0x28($sp)
/* 1634 */ addiu  $t9, $t9, %lo(EWTrobotpatrol_brake)
/* 1638 */ jalr   $t9
/* 163C */ addiu  $a2, $a2, 0x58
/* 1640 */ b      .L1664
/* 1644 */ lw     $gp, 0x18($sp)
.L1648:
/* 1648 */ lw     $t9, GOT_text($gp)
/* 164C */ lw     $a2, 0x28($sp)
/* 1650 */ addiu  $t9, $t9, %lo(EWTrobotpatrol_steerTo)
/* 1654 */ jalr   $t9
/* 1658 */ addiu  $a2, $a2, 0x58
/* 165C */ b      .L1664
/* 1660 */ lw     $gp, 0x18($sp)
.L1664:
/* 1664 */ lw     $ra, 0x1C($sp)
/* 1668 */ addiu  $sp, $sp, 0x20
/* 166C */ jr     $ra
/* 1670 */ nop

# Pushes against its own movement until it is slower than 0.1.
glabel EWTrobotpatrol_brake
/* 1674 */ lui    $gp, 0x0
/* 1678 */ ori    $gp, $gp, 0x0
/* 167C */ nop
/* 1680 */ lw     $at, GOT_ro($gp)
/* 1684 */ addiu  $sp, $sp, -0x40
/* 1688 */ sw     $s0, 0x14($sp)
/* 168C */ or     $s0, $a1, $zero
/* 1690 */ sw     $ra, 0x1C($sp)
/* 1694 */ sw     $gp, 0x18($sp)
/* 1698 */ lwc1   $f12, %lo(ro_1C)($at)
/* 169C */ lwc1   $f0, 0x3C($s0)
/* 16A0 */ c.lt.s $f12, $f0
/* 16A4 */ nop
/* 16A8 */ bc1fl  .L16D8
/* 16AC */ lwc1   $f2, 0x44($s0)
/* 16B0 */ lw     $at, GOT_ro($gp)
/* 16B4 */ lwc1   $f4, %lo(ro_20)($at)
/* 16B8 */ c.lt.s $f0, $f4
/* 16BC */ nop
/* 16C0 */ bc1fl  .L16D8
/* 16C4 */ lwc1   $f2, 0x44($s0)
/* 16C8 */ mtc1   $zero, $f16
/* 16CC */ nop
/* 16D0 */ swc1   $f16, 0x3C($s0)
/* 16D4 */ lwc1   $f2, 0x44($s0)
.L16D8:
/* 16D8 */ mtc1   $zero, $f16
/* 16DC */ c.lt.s $f12, $f2
/* 16E0 */ nop
/* 16E4 */ bc1fl  .L1710
/* 16E8 */ lwc1   $f0, 0x3C($s0)
/* 16EC */ lw     $at, GOT_ro($gp)
/* 16F0 */ lwc1   $f6, %lo(ro_24)($at)
/* 16F4 */ c.lt.s $f2, $f6
/* 16F8 */ nop
/* 16FC */ bc1fl  .L1710
/* 1700 */ lwc1   $f0, 0x3C($s0)
/* 1704 */ swc1   $f16, 0x44($s0)
/* 1708 */ lwc1   $f2, 0x44($s0)
/* 170C */ lwc1   $f0, 0x3C($s0)
.L1710:
/* 1710 */ lwc1   $f14, 0x40($s0)
/* 1714 */ lw     $t9, GOT_sqrtf($gp)
/* 1718 */ mul.s  $f8, $f0, $f0
/* 171C */ sw     $a2, 0x48($sp)
/* 1720 */ sw     $a0, 0x40($sp)
/* 1724 */ mul.s  $f10, $f14, $f14
/* 1728 */ add.s  $f18, $f8, $f10
/* 172C */ mul.s  $f4, $f2, $f2
/* 1730 */ jalr   $t9
/* 1734 */ add.s  $f12, $f4, $f18
/* 1738 */ lw     $gp, 0x18($sp)
/* 173C */ mtc1   $zero, $f16
/* 1740 */ lw     $a0, 0x40($sp)
/* 1744 */ lw     $at, GOT_ro($gp)
/* 1748 */ lw     $a2, 0x48($sp)
/* 174C */ lwc1   $f14, %lo(ro_28)($at)
/* 1750 */ lui    $at, 0x41F0
/* 1754 */ c.lt.s $f0, $f14
/* 1758 */ nop
/* 175C */ bc1fl  .L17AC
/* 1760 */ lwc1   $f8, 0x0($a2)
/* 1764 */ lw     $t9, GOT_bzero($gp)
/* 1768 */ addiu  $a0, $s0, 0x3C
/* 176C */ addiu  $a1, $zero, 0xC
/* 1770 */ jalr   $t9
/* 1774 */ nop
/* 1778 */ lw     $gp, 0x18($sp)
/* 177C */ addiu  $a0, $s0, 0x48
/* 1780 */ addiu  $a1, $zero, 0xC
/* 1784 */ lw     $t9, GOT_bzero($gp)
/* 1788 */ jalr   $t9
/* 178C */ nop
/* 1790 */ mtc1   $zero, $f16
/* 1794 */ lw     $gp, 0x18($sp)
/* 1798 */ addiu  $v0, $zero, 0x1
/* 179C */ swc1   $f16, 0x0($s0)
/* 17A0 */ b      .L190C
/* 17A4 */ swc1   $f16, 0x8($s0)
/* 17A8 */ lwc1   $f8, 0x0($a2)
.L17AC:
/* 17AC */ lwc1   $f10, 0xC($a0)
/* 17B0 */ lwc1   $f6, 0x74($s0)
/* 17B4 */ sub.s  $f4, $f8, $f10
/* 17B8 */ div.s  $f12, $f0, $f6
/* 17BC */ swc1   $f4, 0x34($sp)
/* 17C0 */ lwc1   $f6, 0x10($a0)
/* 17C4 */ lwc1   $f18, 0x4($a2)
/* 17C8 */ mtc1   $at, $f0
/* 17CC */ lui    $at, 0xC1F0
/* 17D0 */ sub.s  $f8, $f18, $f6
/* 17D4 */ lwc1   $f6, 0x34($sp)
/* 17D8 */ swc1   $f8, 0x38($sp)
/* 17DC */ lwc1   $f4, 0x14($a0)
/* 17E0 */ lwc1   $f10, 0x8($a2)
/* 17E4 */ sub.s  $f18, $f10, $f4
/* 17E8 */ lwc1   $f4, 0x38($sp)
/* 17EC */ swc1   $f18, 0x3C($sp)
/* 17F0 */ lwc1   $f8, 0x3C($s0)
/* 17F4 */ lwc1   $f18, 0x40($s0)
/* 17F8 */ mul.s  $f10, $f6, $f8
/* 17FC */ nop
/* 1800 */ mul.s  $f6, $f4, $f18
/* 1804 */ lwc1   $f18, 0x3C($sp)
/* 1808 */ lwc1   $f4, 0x44($s0)
/* 180C */ add.s  $f8, $f10, $f6
/* 1810 */ mul.s  $f10, $f4, $f18
/* 1814 */ add.s  $f6, $f10, $f8
/* 1818 */ c.le.s $f16, $f6
/* 181C */ nop
/* 1820 */ bc1f   .L183C
/* 1824 */ nop
/* 1828 */ lwc1   $f4, 0x6C($s0)
/* 182C */ neg.s  $f18, $f4
/* 1830 */ mul.s  $f2, $f18, $f12
/* 1834 */ b      .L184C
/* 1838 */ c.lt.s $f0, $f2
.L183C:
/* 183C */ lwc1   $f10, 0x6C($s0)
/* 1840 */ mul.s  $f2, $f10, $f12
/* 1844 */ nop
/* 1848 */ c.lt.s $f0, $f2
.L184C:
/* 184C */ nop
/* 1850 */ bc1fl  .L1860
/* 1854 */ mtc1   $at, $f0
/* 1858 */ mov.s  $f2, $f0
/* 185C */ mtc1   $at, $f0
.L1860:
/* 1860 */ nop
/* 1864 */ c.lt.s $f2, $f0
/* 1868 */ nop
/* 186C */ bc1f   .L1878
/* 1870 */ nop
/* 1874 */ mov.s  $f2, $f0
.L1878:
/* 1878 */ lw     $at, GOT_ro($gp)
/* 187C */ lwc1   $f8, %lo(ro_2C)($at)
/* 1880 */ c.lt.s $f8, $f2
/* 1884 */ nop
/* 1888 */ bc1f   .L18A4
/* 188C */ nop
/* 1890 */ c.lt.s $f2, $f14
/* 1894 */ nop
/* 1898 */ bc1f   .L18A4
/* 189C */ nop
/* 18A0 */ mov.s  $f2, $f16
.L18A4:
/* 18A4 */ lw     $t9, GOT_arctan2f($gp)
/* 18A8 */ lwc1   $f12, 0x34($sp)
/* 18AC */ lwc1   $f14, 0x3C($sp)
/* 18B0 */ jalr   $t9
/* 18B4 */ swc1   $f2, 0x28($sp)
/* 18B8 */ lw     $gp, 0x18($sp)
/* 18BC */ sll    $a0, $v0, 16
/* 18C0 */ sra    $t6, $a0, 16
/* 18C4 */ lw     $t9, GOT_mathSinF($gp)
/* 18C8 */ sw     $v0, 0x24($sp)
/* 18CC */ or     $a0, $t6, $zero
/* 18D0 */ jalr   $t9
/* 18D4 */ nop
/* 18D8 */ lwc1   $f2, 0x28($sp)
/* 18DC */ lw     $gp, 0x18($sp)
/* 18E0 */ mul.s  $f6, $f0, $f2
/* 18E4 */ swc1   $f6, 0x0($s0)
/* 18E8 */ lw     $t9, GOT_mathCosF($gp)
/* 18EC */ lh     $a0, 0x26($sp)
/* 18F0 */ jalr   $t9
/* 18F4 */ nop
/* 18F8 */ lwc1   $f2, 0x28($sp)
/* 18FC */ lw     $gp, 0x18($sp)
/* 1900 */ or     $v0, $zero, $zero
/* 1904 */ mul.s  $f4, $f0, $f2
/* 1908 */ swc1   $f4, 0x8($s0)
.L190C:
/* 190C */ lw     $ra, 0x1C($sp)
/* 1910 */ lw     $s0, 0x14($sp)
/* 1914 */ addiu  $sp, $sp, 0x40
/* 1918 */ jr     $ra
/* 191C */ nop

# Accelerates to a point and brakes in time, true on arrival.
glabel EWTrobotpatrol_steerTo
/* 1920 */ lui    $gp, 0x0
/* 1924 */ ori    $gp, $gp, 0x0
/* 1928 */ nop
/* 192C */ addiu  $sp, $sp, -0x60
/* 1930 */ lui    $at, 0x4280
/* 1934 */ sw     $s0, 0x1C($sp)
/* 1938 */ mtc1   $at, $f0
/* 193C */ mtc1   $zero, $f2
/* 1940 */ or     $s0, $a1, $zero
/* 1944 */ sw     $ra, 0x24($sp)
/* 1948 */ sw     $gp, 0x20($sp)
/* 194C */ sdc1   $f20, 0x10($sp)
/* 1950 */ lwc1   $f4, 0x0($a2)
/* 1954 */ lwc1   $f6, 0xC($a0)
/* 1958 */ lw     $t9, GOT_sqrtf($gp)
/* 195C */ mov.s  $f20, $f2
/* 1960 */ sub.s  $f8, $f4, $f6
/* 1964 */ swc1   $f8, 0x54($sp)
/* 1968 */ lwc1   $f4, 0x10($a0)
/* 196C */ lwc1   $f10, 0x4($a2)
/* 1970 */ sub.s  $f6, $f10, $f4
/* 1974 */ swc1   $f6, 0x58($sp)
/* 1978 */ lwc1   $f10, 0x14($a0)
/* 197C */ lwc1   $f8, 0x8($a2)
/* 1980 */ lwc1   $f6, 0x54($sp)
/* 1984 */ swc1   $f2, 0x58($sp)
/* 1988 */ sub.s  $f4, $f8, $f10
/* 198C */ div.s  $f8, $f6, $f0
/* 1990 */ swc1   $f4, 0x5C($sp)
/* 1994 */ lwc1   $f10, 0x5C($sp)
/* 1998 */ div.s  $f4, $f10, $f0
/* 199C */ lwc1   $f10, 0x58($sp)
/* 19A0 */ swc1   $f8, 0x54($sp)
/* 19A4 */ mul.s  $f6, $f8, $f8
/* 19A8 */ nop
/* 19AC */ mul.s  $f8, $f10, $f10
/* 19B0 */ add.s  $f10, $f6, $f8
/* 19B4 */ mul.s  $f6, $f4, $f4
/* 19B8 */ swc1   $f4, 0x5C($sp)
/* 19BC */ jalr   $t9
/* 19C0 */ add.s  $f12, $f6, $f10
/* 19C4 */ swc1   $f0, 0x48($sp)
/* 19C8 */ lwc1   $f14, 0x3C($s0)
/* 19CC */ lwc1   $f8, 0x54($sp)
/* 19D0 */ lwc1   $f16, 0x40($s0)
/* 19D4 */ lwc1   $f6, 0x58($sp)
/* 19D8 */ mul.s  $f4, $f8, $f14
/* 19DC */ lwc1   $f2, 0x44($s0)
/* 19E0 */ lw     $gp, 0x20($sp)
/* 19E4 */ mul.s  $f10, $f6, $f16
/* 19E8 */ lwc1   $f6, 0x5C($sp)
/* 19EC */ add.s  $f8, $f4, $f10
/* 19F0 */ mul.s  $f4, $f2, $f6
/* 19F4 */ mtc1   $zero, $f6
/* 19F8 */ add.s  $f10, $f4, $f8
/* 19FC */ mul.s  $f4, $f14, $f14
/* 1A00 */ c.le.s $f6, $f10
/* 1A04 */ mul.s  $f8, $f16, $f16
/* 1A08 */ nop
/* 1A0C */ mul.s  $f6, $f2, $f2
/* 1A10 */ bc1f   .L1A20
/* 1A14 */ nop
/* 1A18 */ b      .L1A24
/* 1A1C */ neg.s  $f18, $f0
.L1A20:
/* 1A20 */ mov.s  $f18, $f0
.L1A24:
/* 1A24 */ add.s  $f10, $f4, $f8
/* 1A28 */ lw     $t9, GOT_sqrtf($gp)
/* 1A2C */ swc1   $f18, 0x44($sp)
/* 1A30 */ jalr   $t9
/* 1A34 */ add.s  $f12, $f6, $f10
/* 1A38 */ lw     $gp, 0x20($sp)
/* 1A3C */ lui    $at, 0x41F0
/* 1A40 */ mtc1   $at, $f14
/* 1A44 */ lw     $at, GOT_ro($gp)
/* 1A48 */ lwc1   $f16, 0x48($sp)
/* 1A4C */ lwc1   $f4, 0x7C($s0)
/* 1A50 */ lwc1   $f8, %lo(ro_30)($at)
/* 1A54 */ lwc1   $f18, 0x44($sp)
/* 1A58 */ mul.s  $f12, $f4, $f14
/* 1A5C */ c.lt.s $f8, $f16
/* 1A60 */ addiu  $t8, $zero, 0x1
/* 1A64 */ bc1fl  .L1B18
/* 1A68 */ sw     $t8, 0x2C($sp)
/* 1A6C */ mul.s  $f2, $f0, $f0
/* 1A70 */ add.s  $f6, $f12, $f12
/* 1A74 */ sw     $zero, 0x2C($sp)
/* 1A78 */ div.s  $f10, $f2, $f6
/* 1A7C */ c.lt.s $f16, $f10
/* 1A80 */ nop
/* 1A84 */ bc1f   .L1AA8
/* 1A88 */ nop
/* 1A8C */ add.s  $f8, $f18, $f18
/* 1A90 */ lwc1   $f4, 0x6C($s0)
/* 1A94 */ sb     $zero, 0x8E($s0)
/* 1A98 */ div.s  $f6, $f2, $f8
/* 1A9C */ mul.s  $f20, $f4, $f6
/* 1AA0 */ b      .L1B1C
/* 1AA4 */ c.lt.s $f14, $f20
.L1AA8:
/* 1AA8 */ lw     $at, GOT_ro($gp)
/* 1AAC */ addiu  $t6, $zero, 0x1
/* 1AB0 */ lwc1   $f10, %lo(ro_34)($at)
/* 1AB4 */ c.lt.s $f0, $f10
/* 1AB8 */ nop
/* 1ABC */ bc1f   .L1ACC
/* 1AC0 */ nop
/* 1AC4 */ b      .L1AE8
/* 1AC8 */ sb     $t6, 0x8E($s0)
.L1ACC:
/* 1ACC */ lw     $at, GOT_ro($gp)
/* 1AD0 */ lwc1   $f8, %lo(ro_38)($at)
/* 1AD4 */ c.le.s $f8, $f0
/* 1AD8 */ nop
/* 1ADC */ bc1fl  .L1AEC
/* 1AE0 */ lbu    $t7, 0x8E($s0)
/* 1AE4 */ sb     $zero, 0x8E($s0)
.L1AE8:
/* 1AE8 */ lbu    $t7, 0x8E($s0)
.L1AEC:
/* 1AEC */ lui    $at, 0x3F00
/* 1AF0 */ beql   $t7, $zero, .L1B1C
/* 1AF4 */ c.lt.s $f14, $f20
/* 1AF8 */ mtc1   $at, $f4
/* 1AFC */ nop
/* 1B00 */ mul.s  $f6, $f16, $f4
/* 1B04 */ nop
/* 1B08 */ mul.s  $f20, $f6, $f14
/* 1B0C */ b      .L1B18
/* 1B10 */ nop
/* 1B14 */ sw     $t8, 0x2C($sp)
.L1B18:
/* 1B18 */ c.lt.s $f14, $f20
.L1B1C:
/* 1B1C */ lui    $at, 0xC1F0
/* 1B20 */ mtc1   $at, $f0
/* 1B24 */ bc1fl  .L1B34
/* 1B28 */ c.lt.s $f20, $f0
/* 1B2C */ mov.s  $f20, $f14
/* 1B30 */ c.lt.s $f20, $f0
.L1B34:
/* 1B34 */ nop
/* 1B38 */ bc1f   .L1B44
/* 1B3C */ nop
/* 1B40 */ mov.s  $f20, $f0
.L1B44:
/* 1B44 */ lw     $at, GOT_ro($gp)
/* 1B48 */ lwc1   $f10, %lo(ro_3C)($at)
/* 1B4C */ c.lt.s $f10, $f20
/* 1B50 */ nop
/* 1B54 */ bc1f   .L1B7C
/* 1B58 */ nop
/* 1B5C */ lw     $at, GOT_ro($gp)
/* 1B60 */ lwc1   $f8, %lo(ro_40)($at)
/* 1B64 */ c.lt.s $f20, $f8
/* 1B68 */ nop
/* 1B6C */ bc1f   .L1B7C
/* 1B70 */ nop
/* 1B74 */ mtc1   $zero, $f20
/* 1B78 */ nop
.L1B7C:
/* 1B7C */ lw     $t9, GOT_arctan2f($gp)
/* 1B80 */ lwc1   $f12, 0x54($sp)
/* 1B84 */ lwc1   $f14, 0x5C($sp)
/* 1B88 */ jalr   $t9
/* 1B8C */ nop
/* 1B90 */ lw     $gp, 0x20($sp)
/* 1B94 */ sll    $a0, $v0, 16
/* 1B98 */ sra    $t9, $a0, 16
/* 1B9C */ or     $a0, $t9, $zero
/* 1BA0 */ lw     $t9, GOT_mathSinF($gp)
/* 1BA4 */ sw     $v0, 0x30($sp)
/* 1BA8 */ jalr   $t9
/* 1BAC */ nop
/* 1BB0 */ mul.s  $f4, $f0, $f20
/* 1BB4 */ lw     $gp, 0x20($sp)
/* 1BB8 */ swc1   $f4, 0x0($s0)
/* 1BBC */ lw     $t9, GOT_mathCosF($gp)
/* 1BC0 */ lh     $a0, 0x32($sp)
/* 1BC4 */ jalr   $t9
/* 1BC8 */ nop
/* 1BCC */ mul.s  $f6, $f0, $f20
/* 1BD0 */ lw     $gp, 0x20($sp)
/* 1BD4 */ swc1   $f6, 0x8($s0)
/* 1BD8 */ lw     $v0, 0x2C($sp)
/* 1BDC */ lw     $ra, 0x24($sp)
/* 1BE0 */ ldc1   $f20, 0x10($sp)
/* 1BE4 */ lw     $s0, 0x1C($sp)
/* 1BE8 */ jr     $ra
/* 1BEC */ addiu  $sp, $sp, 0x60

# same code as RobotPatrol_initJets: copies the four directions of the jets
glabel EWTrobotpatrol_initJets
/* 1BF0 */ lui    $gp, 0x0
/* 1BF4 */ ori    $gp, $gp, 0x0
/* 1BF8 */ nop
/* 1BFC */ addiu  $sp, $sp, -0x50
/* 1C00 */ sw     $a0, 0x50($sp)
/* 1C04 */ addiu  $a0, $sp, 0x20
/* 1C08 */ sw     $ra, 0x1C($sp)
/* 1C0C */ sw     $gp, 0x18($sp)
/* 1C10 */ sw     $a1, 0x54($sp)
/* 1C14 */ or     $a3, $a2, $zero
/* 1C18 */ lw     $t6, GOT_data($gp)
/* 1C1C */ or     $t0, $a0, $zero
/* 1C20 */ addiu  $t6, $t6, %lo(data_20)
/* 1C24 */ addiu  $t9, $t6, 0x30
.L1C28:
/* 1C28 */ lw     $at, 0x0($t6)
/* 1C2C */ addiu  $t6, $t6, 0xC
/* 1C30 */ addiu  $t0, $t0, 0xC
/* 1C34 */ sw     $at, -0xC($t0)
/* 1C38 */ lw     $at, -0x8($t6)
/* 1C3C */ sw     $at, -0x8($t0)
/* 1C40 */ lw     $at, -0x4($t6)
/* 1C44 */ bne    $t6, $t9, .L1C28
/* 1C48 */ sw     $at, -0x4($t0)
/* 1C4C */ lw     $t9, GOT_bcopy($gp)
/* 1C50 */ or     $a1, $a3, $zero
/* 1C54 */ addiu  $a2, $zero, 0x30
/* 1C58 */ jalr   $t9
/* 1C5C */ nop
/* 1C60 */ lw     $gp, 0x18($sp)
/* 1C64 */ lw     $ra, 0x1C($sp)
/* 1C68 */ addiu  $sp, $sp, 0x50
/* 1C6C */ jr     $ra
/* 1C70 */ nop

# Jet particles and glow of the four thrusters that work against the force.
glabel EWTrobotpatrol_updateThrusters
/* 1C74 */ lui    $gp, 0x0
/* 1C78 */ ori    $gp, $gp, 0x0
/* 1C7C */ nop
/* 1C80 */ addiu  $sp, $sp, -0xB0
/* 1C84 */ sdc1   $f22, 0x20($sp)
/* 1C88 */ sw     $fp, 0x50($sp)
/* 1C8C */ mtc1   $zero, $f22
/* 1C90 */ or     $fp, $a2, $zero
/* 1C94 */ sw     $ra, 0x54($sp)
/* 1C98 */ sw     $gp, 0x4C($sp)
/* 1C9C */ sw     $s7, 0x48($sp)
/* 1CA0 */ sw     $s6, 0x44($sp)
/* 1CA4 */ sw     $s5, 0x40($sp)
/* 1CA8 */ sw     $s4, 0x3C($sp)
/* 1CAC */ sw     $s3, 0x38($sp)
/* 1CB0 */ sw     $s2, 0x34($sp)
/* 1CB4 */ sw     $s1, 0x30($sp)
/* 1CB8 */ sw     $s0, 0x2C($sp)
/* 1CBC */ sdc1   $f20, 0x18($sp)
/* 1CC0 */ sw     $a0, 0xB0($sp)
/* 1CC4 */ sb     $zero, 0x30($fp)
/* 1CC8 */ lwc1   $f0, 0x90($a1)
/* 1CCC */ ori    $t7, $zero, 0x1
/* 1CD0 */ c.lt.s $f0, $f22
/* 1CD4 */ nop
/* 1CD8 */ bc1fl  .L1CEC
/* 1CDC */ c.lt.s $f22, $f0
/* 1CE0 */ b      .L1D04
/* 1CE4 */ sb     $t7, 0x30($fp)
/* 1CE8 */ c.lt.s $f22, $f0
.L1CEC:
/* 1CEC */ nop
/* 1CF0 */ bc1fl  .L1D08
/* 1CF4 */ lwc1   $f0, 0x98($a1)
/* 1CF8 */ lbu    $t8, 0x30($fp)
/* 1CFC */ ori    $t9, $t8, 0x2
/* 1D00 */ sb     $t9, 0x30($fp)
.L1D04:
/* 1D04 */ lwc1   $f0, 0x98($a1)
.L1D08:
/* 1D08 */ lui    $at, 0x4040
/* 1D0C */ c.lt.s $f0, $f22
/* 1D10 */ nop
/* 1D14 */ bc1fl  .L1D30
/* 1D18 */ c.lt.s $f22, $f0
/* 1D1C */ lbu    $t0, 0x30($fp)
/* 1D20 */ ori    $t1, $t0, 0x4
/* 1D24 */ b      .L1D48
/* 1D28 */ sb     $t1, 0x30($fp)
/* 1D2C */ c.lt.s $f22, $f0
.L1D30:
/* 1D30 */ nop
/* 1D34 */ bc1fl  .L1D4C
/* 1D38 */ lbu    $t4, 0x30($fp)
/* 1D3C */ lbu    $t2, 0x30($fp)
/* 1D40 */ ori    $t3, $t2, 0x8
/* 1D44 */ sb     $t3, 0x30($fp)
.L1D48:
/* 1D48 */ lbu    $t4, 0x30($fp)
.L1D4C:
/* 1D4C */ andi   $t5, $t4, 0x1
/* 1D50 */ beql   $t5, $zero, .L1D6C
/* 1D54 */ mtc1   $at, $f0
/* 1D58 */ lui    $at, 0x4040
/* 1D5C */ mtc1   $at, $f0
/* 1D60 */ b      .L1D70
/* 1D64 */ swc1   $f0, 0x8C($sp)
/* 1D68 */ mtc1   $at, $f0
.L1D6C:
/* 1D6C */ swc1   $f22, 0x8C($sp)
.L1D70:
/* 1D70 */ lbu    $t6, 0x30($fp)
/* 1D74 */ andi   $t7, $t6, 0x2
/* 1D78 */ beql   $t7, $zero, .L1D8C
/* 1D7C */ swc1   $f22, 0x90($sp)
/* 1D80 */ b      .L1D8C
/* 1D84 */ swc1   $f0, 0x90($sp)
/* 1D88 */ swc1   $f22, 0x90($sp)
.L1D8C:
/* 1D8C */ lbu    $t8, 0x30($fp)
/* 1D90 */ or     $s2, $zero, $zero
/* 1D94 */ addiu  $s6, $sp, 0x7C
/* 1D98 */ andi   $t9, $t8, 0x4
/* 1D9C */ beqz   $t9, .L1DAC
/* 1DA0 */ lui    $s5, 0x601
/* 1DA4 */ b      .L1DB0
/* 1DA8 */ swc1   $f0, 0x94($sp)
.L1DAC:
/* 1DAC */ swc1   $f22, 0x94($sp)
.L1DB0:
/* 1DB0 */ lbu    $t0, 0x30($fp)
/* 1DB4 */ ori    $s5, $s5, 0x2
/* 1DB8 */ addiu  $s4, $sp, 0x64
/* 1DBC */ andi   $t1, $t0, 0x8
/* 1DC0 */ beql   $t1, $zero, .L1DD4
/* 1DC4 */ swc1   $f22, 0x98($sp)
/* 1DC8 */ b      .L1DD4
/* 1DCC */ swc1   $f0, 0x98($sp)
/* 1DD0 */ swc1   $f22, 0x98($sp)
.L1DD4:
/* 1DD4 */ lw     $t2, 0xB0($sp)
/* 1DD8 */ lb     $t3, 0xAD($t2)
/* 1DDC */ slti   $at, $t3, 0x2
/* 1DE0 */ beql   $at, $zero, .L1F8C
/* 1DE4 */ or     $s2, $zero, $zero
/* 1DE8 */ lw     $s7, GOT_gDLL_partfx($gp)
/* 1DEC */ lbu    $t4, 0x30($fp)
.L1DF0:
/* 1DF0 */ addiu  $t5, $zero, 0x1
/* 1DF4 */ sllv   $t6, $t5, $s2
/* 1DF8 */ and    $t7, $t4, $t6
/* 1DFC */ beqz   $t7, .L1F78
/* 1E00 */ sll    $t8, $s2, 2
/* 1E04 */ sll    $t9, $s2, 2
/* 1E08 */ addiu  $t0, $sp, 0x8C
/* 1E0C */ addu   $s1, $t9, $t0
/* 1E10 */ lw     $t9, GOT_arctan2f($gp)
/* 1E14 */ subu   $t8, $t8, $s2
/* 1E18 */ sll    $t8, $t8, 2
/* 1E1C */ addu   $s0, $fp, $t8
/* 1E20 */ lwc1   $f12, 0x0($s0)
/* 1E24 */ jalr   $t9
/* 1E28 */ lwc1   $f14, 0x8($s0)
/* 1E2C */ lwc1   $f4, 0x0($s0)
/* 1E30 */ lw     $gp, 0x4C($sp)
/* 1E34 */ or     $s3, $v0, $zero
/* 1E38 */ swc1   $f4, 0x70($sp)
/* 1E3C */ lwc1   $f6, 0x4($s0)
/* 1E40 */ swc1   $f6, 0x74($sp)
/* 1E44 */ lwc1   $f8, 0x8($s0)
/* 1E48 */ swc1   $f8, 0x78($sp)
/* 1E4C */ lwc1   $f20, 0x4($s0)
/* 1E50 */ swc1   $f22, 0x4($s0)
/* 1E54 */ lwc1   $f10, 0x70($sp)
/* 1E58 */ lwc1   $f18, 0x74($sp)
/* 1E5C */ lwc1   $f8, 0x78($sp)
/* 1E60 */ mul.s  $f16, $f10, $f10
/* 1E64 */ lw     $t9, GOT_sqrtf($gp)
/* 1E68 */ mul.s  $f4, $f18, $f18
/* 1E6C */ add.s  $f6, $f16, $f4
/* 1E70 */ mul.s  $f10, $f8, $f8
/* 1E74 */ jalr   $t9
/* 1E78 */ add.s  $f12, $f10, $f6
/* 1E7C */ lw     $gp, 0x4C($sp)
/* 1E80 */ lwc1   $f18, 0x0($s1)
/* 1E84 */ lw     $t3, 0x0($s7)
/* 1E88 */ lw     $at, GOT_ro($gp)
/* 1E8C */ addiu  $t1, $s3, 0x1000
/* 1E90 */ addiu  $t2, $zero, -0x1
/* 1E94 */ lwc1   $f16, %lo(ro_44)($at)
/* 1E98 */ lui    $at, 0x3F80
/* 1E9C */ mtc1   $at, $f8
/* 1EA0 */ mul.s  $f4, $f18, $f16
/* 1EA4 */ lui    $at, 0x437F
/* 1EA8 */ addiu  $a1, $zero, 0x6B
/* 1EAC */ or     $a2, $s4, $zero
/* 1EB0 */ or     $a3, $s5, $zero
/* 1EB4 */ div.s  $f2, $f8, $f0
/* 1EB8 */ swc1   $f4, 0x0($s1)
/* 1EBC */ lwc1   $f10, 0x0($s0)
/* 1EC0 */ lw     $a0, 0xB0($sp)
/* 1EC4 */ mul.s  $f6, $f10, $f2
/* 1EC8 */ swc1   $f6, 0x7C($sp)
/* 1ECC */ lwc1   $f18, 0x4($s0)
/* 1ED0 */ lwc1   $f10, 0x7C($sp)
/* 1ED4 */ mul.s  $f16, $f18, $f2
/* 1ED8 */ swc1   $f16, 0x80($sp)
/* 1EDC */ lwc1   $f4, 0x8($s0)
/* 1EE0 */ lwc1   $f18, 0x80($sp)
/* 1EE4 */ mul.s  $f8, $f4, $f2
/* 1EE8 */ swc1   $f8, 0x84($sp)
/* 1EEC */ lwc1   $f12, 0x0($s1)
/* 1EF0 */ lwc1   $f4, 0x84($sp)
/* 1EF4 */ sh     $t1, 0x64($sp)
/* 1EF8 */ mul.s  $f6, $f12, $f10
/* 1EFC */ mtc1   $at, $f10
/* 1F00 */ sh     $zero, 0x66($sp)
/* 1F04 */ mul.s  $f16, $f12, $f18
/* 1F08 */ sh     $zero, 0x68($sp)
/* 1F0C */ sw     $s6, 0x14($sp)
/* 1F10 */ mul.s  $f8, $f12, $f4
/* 1F14 */ swc1   $f6, 0x7C($sp)
/* 1F18 */ sw     $t2, 0x10($sp)
/* 1F1C */ swc1   $f10, 0x6C($sp)
/* 1F20 */ swc1   $f16, 0x80($sp)
/* 1F24 */ swc1   $f8, 0x84($sp)
/* 1F28 */ lw     $t5, 0x0($t3)
/* 1F2C */ lw     $t9, 0x8($t5)  # gDLL_partfx[1]
/* 1F30 */ jalr   $t9
/* 1F34 */ nop
/* 1F38 */ lw     $t7, 0x0($s7)
/* 1F3C */ addiu  $t4, $s3, -0x1000
/* 1F40 */ addiu  $t6, $zero, -0x1
/* 1F44 */ sh     $t4, 0x64($sp)
/* 1F48 */ sw     $t6, 0x10($sp)
/* 1F4C */ sw     $s6, 0x14($sp)
/* 1F50 */ lw     $t8, 0x0($t7)
/* 1F54 */ lw     $gp, 0x4C($sp)
/* 1F58 */ lw     $a0, 0xB0($sp)
/* 1F5C */ lw     $t9, 0x8($t8)  # gDLL_partfx[1]
/* 1F60 */ addiu  $a1, $zero, 0x6B
/* 1F64 */ or     $a2, $s4, $zero
/* 1F68 */ jalr   $t9
/* 1F6C */ or     $a3, $s5, $zero
/* 1F70 */ lw     $gp, 0x4C($sp)
/* 1F74 */ swc1   $f20, 0x4($s0)
.L1F78:
/* 1F78 */ addiu  $s2, $s2, 0x1
/* 1F7C */ addiu  $at, $zero, 0x4
/* 1F80 */ bnel   $s2, $at, .L1DF0
/* 1F84 */ lbu    $t4, 0x30($fp)
/* 1F88 */ or     $s2, $zero, $zero
.L1F8C:
/* 1F8C */ addiu  $s3, $zero, 0x5D
/* 1F90 */ addiu  $s1, $zero, 0xFF
/* 1F94 */ lw     $s0, GOT_D_8008C950($gp)
.L1F98:
/* 1F98 */ lw     $t9, GOT_objFindTexture($gp)
/* 1F9C */ lw     $a0, 0xB0($sp)
/* 1FA0 */ or     $a1, $s2, $zero
/* 1FA4 */ jalr   $t9
/* 1FA8 */ or     $a2, $zero, $zero
/* 1FAC */ lw     $gp, 0x4C($sp)
/* 1FB0 */ sb     $s1, 0xC($v0)
/* 1FB4 */ sb     $s3, 0xD($v0)
/* 1FB8 */ sb     $zero, 0xE($v0)
/* 1FBC */ lbu    $t0, 0x30($fp)
/* 1FC0 */ addiu  $t1, $zero, 0x1
/* 1FC4 */ sllv   $t2, $t1, $s2
/* 1FC8 */ and    $t3, $t0, $t2
/* 1FCC */ beqz   $t3, .L1FFC
/* 1FD0 */ addiu  $s2, $s2, 0x1
/* 1FD4 */ lbu    $t4, 0x0($s0)
/* 1FD8 */ lw     $t5, 0x0($v0)
/* 1FDC */ sll    $t6, $t4, 2
/* 1FE0 */ addu   $v1, $t5, $t6
/* 1FE4 */ slti   $at, $v1, 0x101
/* 1FE8 */ bnez   $at, .L1FF4
/* 1FEC */ nop
/* 1FF0 */ addiu  $v1, $zero, 0x100
.L1FF4:
/* 1FF4 */ b      .L201C
/* 1FF8 */ sw     $v1, 0x0($v0)
.L1FFC:
/* 1FFC */ lbu    $t8, 0x0($s0)
/* 2000 */ lw     $t7, 0x0($v0)
/* 2004 */ sll    $t9, $t8, 2
/* 2008 */ subu   $v1, $t7, $t9
/* 200C */ bgezl  $v1, .L201C
/* 2010 */ sw     $v1, 0x0($v0)
/* 2014 */ or     $v1, $zero, $zero
/* 2018 */ sw     $v1, 0x0($v0)
.L201C:
/* 201C */ addiu  $at, $zero, 0x4
/* 2020 */ bne    $s2, $at, .L1F98
/* 2024 */ nop
/* 2028 */ lw     $ra, 0x54($sp)
/* 202C */ ldc1   $f20, 0x18($sp)
/* 2030 */ ldc1   $f22, 0x20($sp)
/* 2034 */ lw     $s0, 0x2C($sp)
/* 2038 */ lw     $s1, 0x30($sp)
/* 203C */ lw     $s2, 0x34($sp)
/* 2040 */ lw     $s3, 0x38($sp)
/* 2044 */ lw     $s4, 0x3C($sp)
/* 2048 */ lw     $s5, 0x40($sp)
/* 204C */ lw     $s6, 0x44($sp)
/* 2050 */ lw     $s7, 0x48($sp)
/* 2054 */ lw     $fp, 0x50($sp)
/* 2058 */ jr     $ra
/* 205C */ addiu  $sp, $sp, 0xB0

# same code as RobotPatrol_initGun: start values of the gun
glabel EWTrobotpatrol_initGun
/* 2060 */ lui    $gp, 0x0
/* 2064 */ ori    $gp, $gp, 0x0
/* 2068 */ nop
/* 206C */ sw     $a0, 0x0($sp)
/* 2070 */ sw     $a1, 0x4($sp)
/* 2074 */ lw     $at, GOT_ro($gp)
/* 2078 */ lwc1   $f4, %lo(ro_48)($at)
/* 207C */ sb     $zero, 0x4F($a2)
/* 2080 */ swc1   $f4, 0x44($a2)
/* 2084 */ jr     $ra
/* 2088 */ nop

# same code as RobotPatrol_updateGun: aims once per round of the animation
glabel EWTrobotpatrol_updateGun
/* 208C */ lui    $gp, 0x0
/* 2090 */ ori    $gp, $gp, 0x0
/* 2094 */ nop
/* 2098 */ addiu  $sp, $sp, -0x20
/* 209C */ sw     $s0, 0x14($sp)
/* 20A0 */ or     $s0, $a2, $zero
/* 20A4 */ sw     $ra, 0x1C($sp)
/* 20A8 */ sw     $gp, 0x18($sp)
/* 20AC */ lbu    $t6, 0x4E($s0)
/* 20B0 */ beql   $t6, $zero, .L20DC
/* 20B4 */ lui    $at, 0x3F80
/* 20B8 */ lw     $t9, GOT_text($gp)
/* 20BC */ or     $a2, $s0, $zero
/* 20C0 */ sw     $a0, 0x20($sp)
/* 20C4 */ addiu  $t9, $t9, %lo(EWTrobotpatrol_aimGun)
/* 20C8 */ jalr   $t9
/* 20CC */ nop
/* 20D0 */ lw     $gp, 0x18($sp)
/* 20D4 */ lw     $a0, 0x20($sp)
/* 20D8 */ lui    $at, 0x3F80
.L20DC:
/* 20DC */ mtc1   $at, $f6
/* 20E0 */ lwc1   $f4, 0x98($a0)
/* 20E4 */ lw     $v0, GOT_D_8008C950($gp)
/* 20E8 */ or     $t7, $zero, $zero
/* 20EC */ c.le.s $f6, $f4
/* 20F0 */ lui    $at, 0x4F80
/* 20F4 */ bc1fl  .L2104
/* 20F8 */ sb     $t7, 0x4E($s0)
/* 20FC */ addiu  $t7, $zero, 0x1
/* 2100 */ sb     $t7, 0x4E($s0)
.L2104:
/* 2104 */ lbu    $t8, 0x0($v0)
/* 2108 */ lw     $a1, 0x44($s0)
/* 210C */ sb     $t8, 0x51($s0)
/* 2110 */ lbu    $t9, 0x0($v0)
/* 2114 */ mtc1   $t9, $f8
/* 2118 */ bgez   $t9, .L212C
/* 211C */ cvt.s.w $f8, $f8
/* 2120 */ mtc1   $at, $f10
/* 2124 */ nop
/* 2128 */ add.s  $f8, $f8, $f10
.L212C:
/* 212C */ lw     $t9, GOT_objAdvanceAnim($gp)
/* 2130 */ mfc1   $a2, $f8
/* 2134 */ or     $a3, $zero, $zero
/* 2138 */ jalr   $t9
/* 213C */ nop
/* 2140 */ lw     $gp, 0x18($sp)
/* 2144 */ lw     $ra, 0x1C($sp)
/* 2148 */ lw     $s0, 0x14($sp)
/* 214C */ addiu  $sp, $sp, 0x20
/* 2150 */ jr     $ra
/* 2154 */ nop

# same code as RobotPatrol_shoot: if turned to the target: sound, projectile 0x2007 and particle at the hit point
glabel EWTrobotpatrol_shoot
/* 2158 */ lui    $gp, 0x0
/* 215C */ ori    $gp, $gp, 0x0
/* 2160 */ nop
/* 2164 */ addiu  $sp, $sp, -0x70
/* 2168 */ sw     $s0, 0x24($sp)
/* 216C */ or     $s0, $a1, $zero
/* 2170 */ sw     $ra, 0x2C($sp)
/* 2174 */ sw     $gp, 0x28($sp)
/* 2178 */ sw     $a0, 0x70($sp)
/* 217C */ lh     $t7, 0x48($s0)
/* 2180 */ lh     $t6, 0x4C($s0)
/* 2184 */ ori    $at, $zero, 0x8001
/* 2188 */ andi   $t8, $t7, 0xFFFF
/* 218C */ subu   $v0, $t6, $t8
/* 2190 */ slt    $at, $v0, $at
/* 2194 */ bnez   $at, .L21A4
/* 2198 */ lui    $at, 0xFFFF
/* 219C */ ori    $at, $at, 0x1
/* 21A0 */ addu   $v0, $v0, $at
.L21A4:
/* 21A4 */ slti   $at, $v0, -0x8000
/* 21A8 */ beqz   $at, .L21B4
/* 21AC */ ori    $at, $zero, 0xFFFF
/* 21B0 */ addu   $v0, $v0, $at
.L21B4:
/* 21B4 */ slti   $at, $v0, -0x1000
/* 21B8 */ bnez   $at, .L2308
/* 21BC */ slti   $at, $v0, 0x1001
/* 21C0 */ beql   $at, $zero, .L230C
/* 21C4 */ lw     $ra, 0x2C($sp)
/* 21C8 */ lw     $t9, GOT_gDLL_amsfx($gp)
/* 21CC */ sw     $zero, 0x10($sp)
/* 21D0 */ sw     $zero, 0x14($sp)
/* 21D4 */ lw     $t9, 0x0($t9)
/* 21D8 */ sw     $zero, 0x18($sp)
/* 21DC */ lw     $a0, 0x70($sp)
/* 21E0 */ lw     $t0, 0x0($t9)
/* 21E4 */ addiu  $a1, $zero, 0x115
/* 21E8 */ addiu  $a2, $zero, 0x7F
/* 21EC */ lw     $t9, 0xC($t0)  # gDLL_amsfx[2]
/* 21F0 */ or     $a3, $zero, $zero
/* 21F4 */ jalr   $t9
/* 21F8 */ nop
/* 21FC */ lwc1   $f4, 0x20($s0)
/* 2200 */ lui    $at, 0x3F80
/* 2204 */ mtc1   $at, $f0
/* 2208 */ swc1   $f4, 0x48($sp)
/* 220C */ lwc1   $f6, 0x24($s0)
/* 2210 */ lw     $gp, 0x28($sp)
/* 2214 */ addiu  $a0, $zero, 0x2007
/* 2218 */ swc1   $f6, 0x4C($sp)
/* 221C */ lwc1   $f8, 0x28($s0)
/* 2220 */ sh     $zero, 0x3C($sp)
/* 2224 */ sh     $zero, 0x40($sp)
/* 2228 */ sh     $zero, 0x3E($sp)
/* 222C */ swc1   $f0, 0x44($sp)
/* 2230 */ swc1   $f8, 0x50($sp)
/* 2234 */ lwc1   $f10, 0x8($s0)
/* 2238 */ lw     $t9, GOT_dllLoad($gp)
/* 223C */ addiu  $a1, $zero, 0x1
/* 2240 */ swc1   $f10, 0x60($sp)
/* 2244 */ lwc1   $f16, 0xC($s0)
/* 2248 */ swc1   $f16, 0x64($sp)
/* 224C */ lwc1   $f18, 0x10($s0)
/* 2250 */ sh     $zero, 0x54($sp)
/* 2254 */ sh     $zero, 0x58($sp)
/* 2258 */ sh     $zero, 0x56($sp)
/* 225C */ swc1   $f0, 0x5C($sp)
/* 2260 */ jalr   $t9
/* 2264 */ swc1   $f18, 0x68($sp)
/* 2268 */ lw     $gp, 0x28($sp)
/* 226C */ addiu  $t1, $zero, -0x1
/* 2270 */ sw     $t1, 0x10($sp)
/* 2274 */ lw     $t2, GOT_gDLL_partfx($gp)
/* 2278 */ sw     $zero, 0x14($sp)
/* 227C */ or     $s0, $v0, $zero
/* 2280 */ lw     $t2, 0x0($t2)
/* 2284 */ lw     $a0, 0x70($sp)
/* 2288 */ addiu  $a1, $zero, 0x86
/* 228C */ lw     $t3, 0x0($t2)
/* 2290 */ addiu  $a2, $sp, 0x54
/* 2294 */ addiu  $a3, $zero, 0x1
/* 2298 */ lw     $t9, 0x8($t3)  # gDLL_partfx[1]
/* 229C */ jalr   $t9
/* 22A0 */ nop
/* 22A4 */ lw     $gp, 0x28($sp)
/* 22A8 */ lw     $t9, GOT_objGetPlayer($gp)
/* 22AC */ jalr   $t9
/* 22B0 */ nop
/* 22B4 */ addiu  $t4, $zero, -0x1
/* 22B8 */ addiu  $t5, $zero, 0x7
/* 22BC */ addiu  $t7, $sp, 0x3C
/* 22C0 */ sw     $t7, 0x18($sp)
/* 22C4 */ sw     $t5, 0x14($sp)
/* 22C8 */ sw     $t4, 0x10($sp)
/* 22CC */ lw     $t6, 0x0($s0)
/* 22D0 */ lw     $gp, 0x28($sp)
/* 22D4 */ or     $a0, $v0, $zero
/* 22D8 */ lw     $t9, 0x4($t6)
/* 22DC */ or     $a1, $zero, $zero
/* 22E0 */ addiu  $a2, $sp, 0x54
/* 22E4 */ jalr   $t9
/* 22E8 */ addiu  $a3, $zero, 0x1
/* 22EC */ beqz   $s0, .L2308
/* 22F0 */ lw     $gp, 0x28($sp)
/* 22F4 */ lw     $t9, GOT_dllFree($gp)
/* 22F8 */ or     $a0, $s0, $zero
/* 22FC */ jalr   $t9
/* 2300 */ nop
/* 2304 */ lw     $gp, 0x28($sp)
.L2308:
/* 2308 */ lw     $ra, 0x2C($sp)
.L230C:
/* 230C */ lw     $s0, 0x24($sp)
/* 2310 */ addiu  $sp, $sp, 0x70
/* 2314 */ jr     $ra
/* 2318 */ nop

# Display list of the red laser beam from two joints, ends where it hits.
glabel EWTrobotpatrol_drawLaser
/* 231C */ lui    $gp, 0x0
/* 2320 */ ori    $gp, $gp, 0x0
/* 2324 */ nop
/* 2328 */ addiu  $sp, $sp, -0xF0
/* 232C */ lw     $v0, GOT_data($gp)
/* 2330 */ sw     $s1, 0x20($sp)
/* 2334 */ or     $s1, $a2, $zero
/* 2338 */ sw     $ra, 0x2C($sp)
/* 233C */ sw     $gp, 0x28($sp)
/* 2340 */ sw     $s2, 0x24($sp)
/* 2344 */ sw     $s0, 0x1C($sp)
/* 2348 */ sw     $a0, 0xF0($sp)
/* 234C */ sw     $a3, 0xFC($sp)
/* 2350 */ lh     $v0, %lo(data_50)($v0)
/* 2354 */ lw     $at, GOT_data($gp)
/* 2358 */ addiu  $v0, $v0, 0x3
/* 235C */ sll    $t6, $v0, 16
/* 2360 */ sra    $t7, $t6, 16
/* 2364 */ sh     $t7, %lo(data_50)($at)
/* 2368 */ slti   $at, $t7, 0x1F
/* 236C */ bnel   $at, $zero, .L2380
/* 2370 */ lw     $t8, 0xF0($sp)
/* 2374 */ lw     $at, GOT_data($gp)
/* 2378 */ sh     $zero, %lo(data_50)($at)
/* 237C */ lw     $t8, 0xF0($sp)
.L2380:
/* 2380 */ lw     $t6, 0x100($sp)
/* 2384 */ lw     $a2, 0xB8($t8)
/* 2388 */ lbu    $t9, 0x1A2($a2)
/* 238C */ beql   $t9, $zero, .L2C24
/* 2390 */ lw     $ra, 0x2C($sp)
/* 2394 */ lw     $t9, GOT_objGetPlayer($gp)
/* 2398 */ lw     $s2, 0x0($t6)
/* 239C */ sw     $a2, 0xA4($sp)
/* 23A0 */ jalr   $t9
/* 23A4 */ sw     $a1, 0xF4($sp)
/* 23A8 */ lw     $t2, 0xF0($sp)
/* 23AC */ lw     $a1, 0xF4($sp)
/* 23B0 */ lw     $gp, 0x28($sp)
/* 23B4 */ lw     $t7, 0x50($t2)
/* 23B8 */ lb     $t9, 0xAD($t2)
/* 23BC */ lw     $a3, GOT_D_80092A70($gp)
/* 23C0 */ lw     $t8, 0x2C($t7)
/* 23C4 */ lhu    $t7, 0x34($a1)
/* 23C8 */ lwc1   $f6, 0x0($a3)
/* 23CC */ addu   $t6, $t8, $t9
/* 23D0 */ andi   $t8, $t7, 0x1
/* 23D4 */ lb     $v1, 0x42($t6)
/* 23D8 */ sll    $t9, $t8, 2
/* 23DC */ addu   $t6, $a1, $t9
/* 23E0 */ lw     $t7, 0xC($t6)
/* 23E4 */ sll    $t9, $v1, 6
/* 23E8 */ lw     $a2, 0xA4($sp)
/* 23EC */ addu   $a0, $t7, $t9
/* 23F0 */ lwc1   $f4, 0x30($a0)
/* 23F4 */ addiu  $s0, $a2, 0x154
/* 23F8 */ lw     $t1, GOT_D_80092A74($gp)
/* 23FC */ add.s  $f8, $f4, $f6
/* 2400 */ swc1   $f8, 0x14($s0)
/* 2404 */ lwc1   $f10, 0x34($a0)
/* 2408 */ swc1   $f10, 0x18($s0)
/* 240C */ lwc1   $f16, 0x38($a0)
/* 2410 */ lwc1   $f18, 0x0($t1)
/* 2414 */ add.s  $f4, $f16, $f18
/* 2418 */ swc1   $f4, 0x1C($s0)
/* 241C */ lw     $t6, 0x50($t2)
/* 2420 */ lb     $t7, 0xAD($t2)
/* 2424 */ lwc1   $f8, 0x0($a3)
/* 2428 */ lw     $t8, 0x2C($t6)
/* 242C */ lhu    $t6, 0x34($a1)
/* 2430 */ addu   $t9, $t8, $t7
/* 2434 */ andi   $t8, $t6, 0x1
/* 2438 */ lb     $v1, 0x2A($t9)
/* 243C */ sll    $t7, $t8, 2
/* 2440 */ addu   $t9, $a1, $t7
/* 2444 */ lw     $t6, 0xC($t9)
/* 2448 */ sll    $t7, $v1, 6
/* 244C */ addu   $a0, $t6, $t7
/* 2450 */ lwc1   $f6, 0x30($a0)
/* 2454 */ add.s  $f10, $f6, $f8
/* 2458 */ swc1   $f10, 0x8($s0)
/* 245C */ lwc1   $f16, 0x34($a0)
/* 2460 */ lwc1   $f8, 0x8($s0)
/* 2464 */ lwc1   $f10, 0x14($s0)
/* 2468 */ swc1   $f16, 0xC($s0)
/* 246C */ lwc1   $f18, 0x38($a0)
/* 2470 */ lwc1   $f4, 0x0($t1)
/* 2474 */ sub.s  $f0, $f8, $f10
/* 2478 */ lwc1   $f16, 0xC($s0)
/* 247C */ add.s  $f6, $f18, $f4
/* 2480 */ lwc1   $f18, 0x18($s0)
/* 2484 */ mul.s  $f8, $f0, $f0
/* 2488 */ swc1   $f0, 0x38($s0)
/* 248C */ swc1   $f6, 0x10($s0)
/* 2490 */ lwc1   $f4, 0x10($s0)
/* 2494 */ lwc1   $f6, 0x1C($s0)
/* 2498 */ sub.s  $f2, $f16, $f18
/* 249C */ sub.s  $f14, $f4, $f6
/* 24A0 */ mul.s  $f10, $f2, $f2
/* 24A4 */ swc1   $f2, 0x3C($s0)
/* 24A8 */ mul.s  $f18, $f14, $f14
/* 24AC */ swc1   $f14, 0x40($s0)
/* 24B0 */ lw     $t9, GOT_sqrtf($gp)
/* 24B4 */ sw     $v0, 0xC8($sp)
/* 24B8 */ add.s  $f16, $f8, $f10
/* 24BC */ jalr   $t9
/* 24C0 */ add.s  $f12, $f18, $f16
/* 24C4 */ mtc1   $zero, $f12
/* 24C8 */ lw     $gp, 0x28($sp)
/* 24CC */ lw     $t0, 0xC8($sp)
/* 24D0 */ c.eq.s $f0, $f12
/* 24D4 */ nop
/* 24D8 */ bc1t   .L24EC
/* 24DC */ lui    $at, 0x3F80
/* 24E0 */ mtc1   $at, $f4
/* 24E4 */ b      .L24F4
/* 24E8 */ div.s  $f2, $f4, $f0
.L24EC:
/* 24EC */ swc1   $f12, 0xC0($sp)
/* 24F0 */ lwc1   $f2, 0xC0($sp)
.L24F4:
/* 24F4 */ lwc1   $f6, 0x38($s0)
/* 24F8 */ lwc1   $f10, 0x3C($s0)
/* 24FC */ lwc1   $f16, 0x40($s0)
/* 2500 */ mul.s  $f8, $f6, $f2
/* 2504 */ lui    $at, 0x4396
/* 2508 */ mtc1   $at, $f0
/* 250C */ mul.s  $f18, $f10, $f2
/* 2510 */ lw     $t9, GOT_text($gp)
/* 2514 */ addiu  $a0, $s0, 0x8
/* 2518 */ mul.s  $f4, $f16, $f2
/* 251C */ swc1   $f8, 0x38($s0)
/* 2520 */ lwc1   $f6, 0x38($s0)
/* 2524 */ addiu  $t9, $t9, %lo(EWTrobotpatrol_traceBeam)
/* 2528 */ swc1   $f18, 0x3C($s0)
/* 252C */ mul.s  $f8, $f6, $f0
/* 2530 */ addiu  $a1, $sp, 0xE4
/* 2534 */ swc1   $f4, 0x40($s0)
/* 2538 */ addiu  $a2, $s0, 0x20
/* 253C */ addiu  $a3, $s0, 0x2C
/* 2540 */ swc1   $f8, 0xE4($sp)
/* 2544 */ lwc1   $f10, 0x3C($s0)
/* 2548 */ lwc1   $f6, 0xE4($sp)
/* 254C */ mul.s  $f18, $f10, $f0
/* 2550 */ swc1   $f18, 0xE8($sp)
/* 2554 */ lwc1   $f16, 0x40($s0)
/* 2558 */ lwc1   $f18, 0xE8($sp)
/* 255C */ mul.s  $f4, $f16, $f0
/* 2560 */ swc1   $f4, 0xEC($sp)
/* 2564 */ lwc1   $f8, 0x8($s0)
/* 2568 */ add.s  $f10, $f6, $f8
/* 256C */ lwc1   $f6, 0xEC($sp)
/* 2570 */ swc1   $f10, 0xE4($sp)
/* 2574 */ lwc1   $f16, 0xC($s0)
/* 2578 */ add.s  $f4, $f18, $f16
/* 257C */ swc1   $f4, 0xE8($sp)
/* 2580 */ lwc1   $f8, 0x10($s0)
/* 2584 */ sw     $t0, 0x10($sp)
/* 2588 */ add.s  $f10, $f6, $f8
/* 258C */ jalr   $t9
/* 2590 */ swc1   $f10, 0xEC($sp)
/* 2594 */ lw     $gp, 0x28($sp)
/* 2598 */ lui    $t2, 0x701
/* 259C */ ori    $t2, $t2, 0x4050
/* 25A0 */ lw     $t4, GOT_bss($gp)
/* 25A4 */ addiu  $t4, $t4, %lo(bss_4)
/* 25A8 */ lw     $v1, 0x0($s1)
/* 25AC */ lui    $t8, 0xFD70
/* 25B0 */ addiu  $t9, $v1, 0x8
/* 25B4 */ sw     $t9, 0x0($s1)
/* 25B8 */ sw     $t8, 0x0($v1)
/* 25BC */ lw     $t6, 0x0($t4)
/* 25C0 */ addiu  $t7, $t6, 0x20
/* 25C4 */ sw     $t7, 0x4($v1)
/* 25C8 */ lw     $v1, 0x0($s1)
/* 25CC */ lui    $t8, 0xF570
/* 25D0 */ addiu  $t9, $v1, 0x8
/* 25D4 */ sw     $t9, 0x0($s1)
/* 25D8 */ sw     $t2, 0x4($v1)
/* 25DC */ sw     $t8, 0x0($v1)
/* 25E0 */ lw     $v1, 0x0($s1)
/* 25E4 */ lui    $t7, 0xE600
/* 25E8 */ addiu  $t6, $v1, 0x8
/* 25EC */ sw     $t6, 0x0($s1)
/* 25F0 */ sw     $zero, 0x4($v1)
/* 25F4 */ sw     $t7, 0x0($v1)
/* 25F8 */ lw     $t0, 0x0($s1)
/* 25FC */ lui    $t8, 0xF300
/* 2600 */ addiu  $t9, $t0, 0x8
/* 2604 */ sw     $t9, 0x0($s1)
/* 2608 */ sw     $t8, 0x0($t0)
/* 260C */ lw     $a1, 0x0($t4)
/* 2610 */ lbu    $t6, 0x0($a1)
/* 2614 */ lbu    $t7, 0x1($a1)
/* 2618 */ multu  $t6, $t7
/* 261C */ mflo   $t1
/* 2620 */ addiu  $t1, $t1, 0x1
/* 2624 */ sra    $t9, $t1, 1
/* 2628 */ addiu  $t1, $t9, -0x1
/* 262C */ slti   $at, $t1, 0x7FF
/* 2630 */ beql   $at, $zero, .L2644
/* 2634 */ addiu  $t3, $zero, 0x7FF
/* 2638 */ b      .L2644
/* 263C */ or     $t3, $t1, $zero
/* 2640 */ addiu  $t3, $zero, 0x7FF
.L2644:
/* 2644 */ andi   $t8, $t3, 0xFFF
/* 2648 */ sll    $t6, $t8, 12
/* 264C */ lui    $at, 0x700
/* 2650 */ or     $t7, $t6, $at
/* 2654 */ sw     $t7, 0x4($t0)
/* 2658 */ lw     $v1, 0x0($s1)
/* 265C */ lui    $t8, 0xE700
/* 2660 */ addiu  $t9, $v1, 0x8
/* 2664 */ sw     $t9, 0x0($s1)
/* 2668 */ sw     $zero, 0x4($v1)
/* 266C */ sw     $t8, 0x0($v1)
/* 2670 */ lw     $v1, 0x0($s1)
/* 2674 */ lui    $at, 0xF568
/* 2678 */ or     $a0, $s1, $zero
/* 267C */ addiu  $t6, $v1, 0x8
/* 2680 */ sw     $t6, 0x0($s1)
/* 2684 */ lw     $t7, 0x0($t4)
/* 2688 */ addiu  $a2, $zero, 0xFF
/* 268C */ addiu  $a3, $zero, 0xFF
/* 2690 */ lbu    $t9, 0x0($t7)
/* 2694 */ addiu  $t8, $t9, 0x7
/* 2698 */ sra    $t6, $t8, 3
/* 269C */ andi   $t7, $t6, 0x1FF
/* 26A0 */ sll    $t9, $t7, 9
/* 26A4 */ lui    $t6, 0x1
/* 26A8 */ ori    $t6, $t6, 0x4050
/* 26AC */ or     $t8, $t9, $at
/* 26B0 */ sw     $t8, 0x0($v1)
/* 26B4 */ sw     $t6, 0x4($v1)
/* 26B8 */ lw     $v1, 0x0($s1)
/* 26BC */ lui    $t9, 0xF200
/* 26C0 */ addiu  $t7, $v1, 0x8
/* 26C4 */ sw     $t7, 0x0($s1)
/* 26C8 */ sw     $t9, 0x0($v1)
/* 26CC */ lw     $a1, 0x0($t4)
/* 26D0 */ lbu    $t8, 0x0($a1)
/* 26D4 */ addiu  $t6, $t8, -0x1
/* 26D8 */ sll    $t7, $t6, 2
/* 26DC */ lbu    $t6, 0x1($a1)
/* 26E0 */ andi   $t9, $t7, 0xFFF
/* 26E4 */ sll    $t8, $t9, 12
/* 26E8 */ addiu  $t7, $t6, -0x1
/* 26EC */ sll    $t9, $t7, 2
/* 26F0 */ andi   $t6, $t9, 0xFFF
/* 26F4 */ or     $t7, $t8, $t6
/* 26F8 */ sw     $t7, 0x4($v1)
/* 26FC */ lw     $v1, 0x0($s1)
/* 2700 */ lw     $ra, GOT_bss($gp)
/* 2704 */ lui    $t8, 0xE800
/* 2708 */ addiu  $t9, $v1, 0x8
/* 270C */ sw     $t9, 0x0($s1)
/* 2710 */ sw     $zero, 0x4($v1)
/* 2714 */ sw     $t8, 0x0($v1)
/* 2718 */ addiu  $ra, $ra, %lo(bss_0)
/* 271C */ lw     $v1, 0x0($s1)
/* 2720 */ lui    $t7, 0xFD18
/* 2724 */ addiu  $t6, $v1, 0x8
/* 2728 */ sw     $t6, 0x0($s1)
/* 272C */ sw     $t7, 0x0($v1)
/* 2730 */ lw     $t9, 0x0($ra)
/* 2734 */ addiu  $t8, $t9, 0x20
/* 2738 */ sw     $t8, 0x4($v1)
/* 273C */ lw     $v1, 0x0($s1)
/* 2740 */ lui    $at, 0xF518
/* 2744 */ addiu  $t6, $v1, 0x8
/* 2748 */ sw     $t6, 0x0($s1)
/* 274C */ lw     $t7, 0x0($t4)
/* 2750 */ lh     $t9, 0x18($t7)
/* 2754 */ sw     $t2, 0x4($v1)
/* 2758 */ sra    $t8, $t9, 3
/* 275C */ andi   $t6, $t8, 0x1FF
/* 2760 */ or     $t7, $t6, $at
/* 2764 */ sw     $t7, 0x0($v1)
/* 2768 */ lw     $v1, 0x0($s1)
/* 276C */ lui    $t8, 0xE600
/* 2770 */ addiu  $t9, $v1, 0x8
/* 2774 */ sw     $t9, 0x0($s1)
/* 2778 */ sw     $zero, 0x4($v1)
/* 277C */ sw     $t8, 0x0($v1)
/* 2780 */ lw     $v1, 0x0($s1)
/* 2784 */ lui    $t7, 0xF300
/* 2788 */ addiu  $t6, $v1, 0x8
/* 278C */ sw     $t6, 0x0($s1)
/* 2790 */ sw     $t7, 0x0($v1)
/* 2794 */ lw     $v0, 0x0($ra)
/* 2798 */ or     $t5, $v1, $zero
/* 279C */ lbu    $t9, 0x0($v0)
/* 27A0 */ lbu    $t8, 0x1($v0)
/* 27A4 */ multu  $t9, $t8
/* 27A8 */ mflo   $v1
/* 27AC */ addiu  $v1, $v1, -0x1
/* 27B0 */ slti   $at, $v1, 0x7FF
/* 27B4 */ beql   $at, $zero, .L27C8
/* 27B8 */ addiu  $t3, $zero, 0x7FF
/* 27BC */ b      .L27C8
/* 27C0 */ or     $t3, $v1, $zero
/* 27C4 */ addiu  $t3, $zero, 0x7FF
.L27C8:
/* 27C8 */ andi   $t6, $t3, 0xFFF
/* 27CC */ sll    $t7, $t6, 12
/* 27D0 */ lui    $at, 0x700
/* 27D4 */ or     $t9, $t7, $at
/* 27D8 */ sw     $t9, 0x4($t5)
/* 27DC */ lw     $v1, 0x0($s1)
/* 27E0 */ lui    $t6, 0xE700
/* 27E4 */ addiu  $t8, $v1, 0x8
/* 27E8 */ sw     $t8, 0x0($s1)
/* 27EC */ sw     $zero, 0x4($v1)
/* 27F0 */ sw     $t6, 0x0($v1)
/* 27F4 */ lw     $v1, 0x0($s1)
/* 27F8 */ lui    $at, 0xF518
/* 27FC */ addiu  $t7, $v1, 0x8
/* 2800 */ sw     $t7, 0x0($s1)
/* 2804 */ lw     $t9, 0x0($ra)
/* 2808 */ lbu    $t8, 0x0($t9)
/* 280C */ sll    $t6, $t8, 1
/* 2810 */ addiu  $t7, $t6, 0x7
/* 2814 */ sra    $t9, $t7, 3
/* 2818 */ andi   $t8, $t9, 0x1FF
/* 281C */ lw     $t9, 0x0($t4)
/* 2820 */ sll    $t6, $t8, 9
/* 2824 */ or     $t7, $t6, $at
/* 2828 */ lh     $t8, 0x18($t9)
/* 282C */ sra    $t6, $t8, 3
/* 2830 */ andi   $t9, $t6, 0x1FF
/* 2834 */ lui    $t6, 0x101
/* 2838 */ ori    $t6, $t6, 0x4050
/* 283C */ or     $t8, $t7, $t9
/* 2840 */ sw     $t8, 0x0($v1)
/* 2844 */ sw     $t6, 0x4($v1)
/* 2848 */ lw     $v1, 0x0($s1)
/* 284C */ lui    $t9, 0xF200
/* 2850 */ lui    $at, 0x100
/* 2854 */ addiu  $t7, $v1, 0x8
/* 2858 */ sw     $t7, 0x0($s1)
/* 285C */ sw     $t9, 0x0($v1)
/* 2860 */ lw     $v0, 0x0($ra)
/* 2864 */ lbu    $t8, 0x0($v0)
/* 2868 */ addiu  $t6, $t8, -0x1
/* 286C */ sll    $t7, $t6, 2
/* 2870 */ andi   $t9, $t7, 0xFFF
/* 2874 */ lbu    $t7, 0x1($v0)
/* 2878 */ sll    $t8, $t9, 12
/* 287C */ or     $t6, $t8, $at
/* 2880 */ addiu  $t9, $t7, -0x1
/* 2884 */ sll    $t8, $t9, 2
/* 2888 */ andi   $t7, $t8, 0xFFF
/* 288C */ or     $t9, $t6, $t7
/* 2890 */ sw     $t9, 0x4($v1)
/* 2894 */ lw     $t9, GOT_dlSetPrimColour($gp)
/* 2898 */ addiu  $t8, $zero, 0x55
/* 289C */ sw     $t8, 0x10($sp)
/* 28A0 */ jalr   $t9
/* 28A4 */ addiu  $a1, $zero, 0xFF
/* 28A8 */ lw     $gp, 0x28($sp)
/* 28AC */ lw     $v0, 0x0($s1)
/* 28B0 */ lui    $t6, 0xFC61
/* 28B4 */ lui    $t7, 0xFF0F
/* 28B8 */ ori    $t7, $t7, 0xFFFF
/* 28BC */ ori    $t6, $t6, 0x9404
/* 28C0 */ sw     $t6, 0x0($v0)
/* 28C4 */ sw     $t7, 0x4($v0)
/* 28C8 */ lw     $t9, GOT_dlSetCombine($gp)
/* 28CC */ or     $a0, $s1, $zero
/* 28D0 */ jalr   $t9
/* 28D4 */ nop
/* 28D8 */ lw     $gp, 0x28($sp)
/* 28DC */ lw     $v0, 0x0($s1)
/* 28E0 */ lui    $t9, 0xEF18
/* 28E4 */ lui    $t8, 0x10
/* 28E8 */ ori    $t8, $t8, 0x4B50
/* 28EC */ ori    $t9, $t9, 0x2C80
/* 28F0 */ sw     $t9, 0x0($v0)
/* 28F4 */ sw     $t8, 0x4($v0)
/* 28F8 */ lw     $t9, GOT_dlSetOtherMode($gp)
/* 28FC */ or     $a0, $s1, $zero
/* 2900 */ jalr   $t9
/* 2904 */ nop
/* 2908 */ lwc1   $f0, 0x38($s0)
/* 290C */ lwc1   $f2, 0x40($s0)
/* 2910 */ lw     $gp, 0x28($sp)
/* 2914 */ mul.s  $f18, $f0, $f0
/* 2918 */ lw     $t9, GOT_sqrtf($gp)
/* 291C */ mul.s  $f16, $f2, $f2
/* 2920 */ jalr   $t9
/* 2924 */ add.s  $f12, $f18, $f16
/* 2928 */ lw     $gp, 0x28($sp)
/* 292C */ swc1   $f0, 0xC0($sp)
/* 2930 */ lwc1   $f14, 0x40($s0)
/* 2934 */ lw     $t9, GOT_arctan2f($gp)
/* 2938 */ lwc1   $f12, 0x38($s0)
/* 293C */ jalr   $t9
/* 2940 */ nop
/* 2944 */ lw     $gp, 0x28($sp)
/* 2948 */ sh     $v0, 0xCC($sp)
/* 294C */ lwc1   $f12, 0x3C($s0)
/* 2950 */ lw     $t9, GOT_arctan2f($gp)
/* 2954 */ lwc1   $f14, 0xC0($sp)
/* 2958 */ jalr   $t9
/* 295C */ nop
/* 2960 */ negu   $t6, $v0
/* 2964 */ sh     $t6, 0xCE($sp)
/* 2968 */ sh     $zero, 0xD0($sp)
/* 296C */ lwc1   $f4, 0x8($s0)
/* 2970 */ lw     $gp, 0x28($sp)
/* 2974 */ mtc1   $zero, $f18
/* 2978 */ swc1   $f4, 0xD8($sp)
/* 297C */ lwc1   $f6, 0xC($s0)
/* 2980 */ lw     $at, GOT_ro($gp)
/* 2984 */ lw     $t9, GOT_camPushTransform($gp)
/* 2988 */ swc1   $f6, 0xDC($sp)
/* 298C */ lwc1   $f8, 0x10($s0)
/* 2990 */ lwc1   $f10, %lo(ro_4C)($at)
/* 2994 */ sw     $zero, 0x14($sp)
/* 2998 */ or     $a0, $s1, $zero
/* 299C */ lw     $a1, 0xFC($sp)
/* 29A0 */ addiu  $a2, $sp, 0xCC
/* 29A4 */ lui    $a3, 0x3F80
/* 29A8 */ swc1   $f18, 0x10($sp)
/* 29AC */ swc1   $f8, 0xE0($sp)
/* 29B0 */ jalr   $t9
/* 29B4 */ swc1   $f10, 0xD4($sp)
/* 29B8 */ lw     $gp, 0x28($sp)
/* 29BC */ lw     $t7, 0x104($sp)
/* 29C0 */ addiu  $a2, $zero, 0x20
/* 29C4 */ lw     $t9, GOT_bcopy($gp)
/* 29C8 */ lw     $a0, GOT_data($gp)
/* 29CC */ lw     $a1, 0x0($t7)
/* 29D0 */ jalr   $t9
/* 29D4 */ addiu  $a0, $a0, %lo(data_0)
/* 29D8 */ lw     $gp, 0x28($sp)
/* 29DC */ lw     $v1, 0x0($s1)
/* 29E0 */ lui    $t8, 0x100
/* 29E4 */ ori    $t8, $t8, 0x4008
/* 29E8 */ addiu  $t9, $v1, 0x8
/* 29EC */ sw     $t9, 0x0($s1)
/* 29F0 */ sw     $t8, 0x0($v1)
/* 29F4 */ lw     $t6, 0x100($sp)
/* 29F8 */ lui    $at, 0x8000
/* 29FC */ or     $a0, $s1, $zero
/* 2A00 */ lw     $t7, 0x0($t6)
/* 2A04 */ addu   $t9, $t7, $at
/* 2A08 */ sw     $t9, 0x4($v1)
/* 2A0C */ lw     $t9, GOT_dlTriangles($gp)
/* 2A10 */ lw     $t8, 0x104($sp)
/* 2A14 */ addiu  $a2, $zero, 0x2
/* 2A18 */ jalr   $t9
/* 2A1C */ lw     $a1, 0x0($t8)
/* 2A20 */ lwc1   $f16, 0x20($s0)
/* 2A24 */ lwc1   $f4, 0x8($s0)
/* 2A28 */ lwc1   $f6, 0x28($s0)
/* 2A2C */ lwc1   $f8, 0x10($s0)
/* 2A30 */ sub.s  $f0, $f16, $f4
/* 2A34 */ lw     $gp, 0x28($sp)
/* 2A38 */ sub.s  $f2, $f6, $f8
/* 2A3C */ mul.s  $f10, $f0, $f0
/* 2A40 */ lw     $t9, GOT_sqrtf($gp)
/* 2A44 */ mul.s  $f18, $f2, $f2
/* 2A48 */ jalr   $t9
/* 2A4C */ add.s  $f12, $f10, $f18
/* 2A50 */ lw     $gp, 0x28($sp)
/* 2A54 */ swc1   $f0, 0xC0($sp)
/* 2A58 */ lh     $a0, 0xCE($sp)
/* 2A5C */ lw     $t9, GOT_mathCosF($gp)
/* 2A60 */ jalr   $t9
/* 2A64 */ nop
/* 2A68 */ mtc1   $zero, $f12
/* 2A6C */ lui    $at, 0x4120
/* 2A70 */ mtc1   $at, $f4
/* 2A74 */ c.eq.s $f0, $f12
/* 2A78 */ lw     $gp, 0x28($sp)
/* 2A7C */ addiu  $a2, $zero, 0xCD
/* 2A80 */ addiu  $t0, $zero, 0xFF
/* 2A84 */ bc1t   .L2A98
/* 2A88 */ trunc.w.s $f6, $f12
/* 2A8C */ lwc1   $f16, 0xC0($sp)
/* 2A90 */ b      .L2A9C
/* 2A94 */ div.s  $f2, $f16, $f0
.L2A98:
/* 2A98 */ mov.s  $f2, $f12
.L2A9C:
/* 2A9C */ trunc.w.s $f8, $f12
/* 2AA0 */ mfc1   $v0, $f6
/* 2AA4 */ mul.s  $f2, $f2, $f4
/* 2AA8 */ trunc.w.s $f10, $f12
/* 2AAC */ sh     $v0, 0x0($s2)
/* 2AB0 */ mfc1   $v0, $f8
/* 2AB4 */ addiu  $t1, $zero, 0x69
/* 2AB8 */ sb     $a2, 0xF($s2)
/* 2ABC */ addiu  $a0, $v0, 0xE
/* 2AC0 */ mfc1   $v0, $f10
/* 2AC4 */ trunc.w.s $f16, $f2
/* 2AC8 */ sh     $a0, 0x2($s2)
/* 2ACC */ sh     $v0, 0x4($s2)
/* 2AD0 */ trunc.w.s $f18, $f12
/* 2AD4 */ sh     $v0, 0x10($s2)
/* 2AD8 */ addiu  $a1, $v0, -0xE
/* 2ADC */ sh     $v0, 0x14($s2)
/* 2AE0 */ mfc1   $v0, $f18
/* 2AE4 */ mfc1   $v1, $f16
/* 2AE8 */ sb     $a2, 0x1F($s2)
/* 2AEC */ sh     $a0, 0x22($s2)
/* 2AF0 */ sb     $t0, 0xC($s2)
/* 2AF4 */ sb     $zero, 0xD($s2)
/* 2AF8 */ sb     $zero, 0xE($s2)
/* 2AFC */ sh     $a1, 0x12($s2)
/* 2B00 */ sb     $t0, 0x1C($s2)
/* 2B04 */ sb     $zero, 0x1D($s2)
/* 2B08 */ sb     $zero, 0x1E($s2)
/* 2B0C */ sb     $t1, 0x2F($s2)
/* 2B10 */ sb     $t0, 0x2C($s2)
/* 2B14 */ sb     $zero, 0x2D($s2)
/* 2B18 */ sb     $zero, 0x2E($s2)
/* 2B1C */ sh     $a1, 0x32($s2)
/* 2B20 */ sb     $t1, 0x3F($s2)
/* 2B24 */ sb     $t0, 0x3C($s2)
/* 2B28 */ sb     $zero, 0x3D($s2)
/* 2B2C */ sb     $zero, 0x3E($s2)
/* 2B30 */ sh     $v0, 0x20($s2)
/* 2B34 */ sh     $v0, 0x30($s2)
/* 2B38 */ sh     $v1, 0x24($s2)
/* 2B3C */ sh     $v1, 0x34($s2)
/* 2B40 */ lw     $t9, GOT_camPushTransform($gp)
/* 2B44 */ addiu  $t7, $zero, 0x4000
/* 2B48 */ addiu  $s2, $s2, 0x40
/* 2B4C */ sh     $t7, 0xD0($sp)
/* 2B50 */ sw     $zero, 0x14($sp)
/* 2B54 */ swc1   $f12, 0x10($sp)
/* 2B58 */ lw     $a1, 0xFC($sp)
/* 2B5C */ or     $a0, $s1, $zero
/* 2B60 */ addiu  $a2, $sp, 0xCC
/* 2B64 */ jalr   $t9
/* 2B68 */ lui    $a3, 0x3F80
/* 2B6C */ lw     $gp, 0x28($sp)
/* 2B70 */ lw     $v1, 0x0($s1)
/* 2B74 */ lui    $t8, 0x100
/* 2B78 */ ori    $t8, $t8, 0x4008
/* 2B7C */ addiu  $t9, $v1, 0x8
/* 2B80 */ sw     $t9, 0x0($s1)
/* 2B84 */ sw     $t8, 0x0($v1)
/* 2B88 */ lw     $t6, 0x100($sp)
/* 2B8C */ lui    $at, 0x8000
/* 2B90 */ or     $a0, $s1, $zero
/* 2B94 */ lw     $t7, 0x0($t6)
/* 2B98 */ addu   $t9, $t7, $at
/* 2B9C */ sw     $t9, 0x4($v1)
/* 2BA0 */ lw     $t9, GOT_dlTriangles($gp)
/* 2BA4 */ lw     $t8, 0x104($sp)
/* 2BA8 */ addiu  $a2, $zero, 0x2
/* 2BAC */ jalr   $t9
/* 2BB0 */ lw     $a1, 0x0($t8)
/* 2BB4 */ lw     $t6, 0x100($sp)
/* 2BB8 */ lw     $gp, 0x28($sp)
/* 2BBC */ sw     $s2, 0x0($t6)
/* 2BC0 */ lw     $t7, 0x104($sp)
/* 2BC4 */ lw     $t9, 0x0($t7)
/* 2BC8 */ addiu  $t8, $t9, 0x20
/* 2BCC */ sw     $t8, 0x0($t7)
/* 2BD0 */ lbu    $t6, 0x50($s0)
/* 2BD4 */ blez   $t6, .L2BFC
/* 2BD8 */ nop
/* 2BDC */ lw     $t9, GOT_text($gp)
/* 2BE0 */ lw     $a0, 0xF0($sp)
/* 2BE4 */ or     $a1, $s0, $zero
/* 2BE8 */ addiu  $t9, $t9, %lo(EWTrobotpatrol_shoot)
/* 2BEC */ jalr   $t9
/* 2BF0 */ nop
/* 2BF4 */ lw     $gp, 0x28($sp)
/* 2BF8 */ sb     $zero, 0x50($s0)
.L2BFC:
/* 2BFC */ lw     $t9, GOT_texResetState($gp)
/* 2C00 */ jalr   $t9
/* 2C04 */ nop
/* 2C08 */ lw     $gp, 0x28($sp)
/* 2C0C */ or     $a0, $s1, $zero
/* 2C10 */ lw     $t9, GOT_lightSetPrimColour($gp)
/* 2C14 */ jalr   $t9
/* 2C18 */ nop
/* 2C1C */ lw     $gp, 0x28($sp)
/* 2C20 */ lw     $ra, 0x2C($sp)
.L2C24:
/* 2C24 */ lw     $s0, 0x1C($sp)
/* 2C28 */ lw     $s1, 0x20($sp)
/* 2C2C */ lw     $s2, 0x24($sp)
/* 2C30 */ jr     $ra
/* 2C34 */ addiu  $sp, $sp, 0xF0

# same code as RobotPatrol_traceBeam: end of the beam at the target, a wall or its full length
glabel EWTrobotpatrol_traceBeam
/* 2C38 */ lui    $gp, 0x0
/* 2C3C */ ori    $gp, $gp, 0x0
/* 2C40 */ nop
/* 2C44 */ addiu  $sp, $sp, -0x98
/* 2C48 */ sw     $s2, 0x24($sp)
/* 2C4C */ sw     $s1, 0x20($sp)
/* 2C50 */ sw     $s0, 0x1C($sp)
/* 2C54 */ or     $s0, $a1, $zero
/* 2C58 */ or     $s1, $a2, $zero
/* 2C5C */ or     $s2, $a3, $zero
/* 2C60 */ sw     $ra, 0x2C($sp)
/* 2C64 */ sw     $gp, 0x28($sp)
/* 2C68 */ lwc1   $f4, 0x0($s0)
/* 2C6C */ lwc1   $f6, 0x0($a0)
/* 2C70 */ lw     $t9, GOT_sqrtf($gp)
/* 2C74 */ sub.s  $f8, $f4, $f6
/* 2C78 */ swc1   $f8, 0x44($sp)
/* 2C7C */ lwc1   $f16, 0x4($a0)
/* 2C80 */ lwc1   $f10, 0x4($s0)
/* 2C84 */ sub.s  $f18, $f10, $f16
/* 2C88 */ lwc1   $f10, 0x44($sp)
/* 2C8C */ swc1   $f18, 0x48($sp)
/* 2C90 */ lwc1   $f6, 0x8($a0)
/* 2C94 */ lwc1   $f4, 0x8($s0)
/* 2C98 */ mul.s  $f16, $f10, $f10
/* 2C9C */ lwc1   $f18, 0x48($sp)
/* 2CA0 */ sub.s  $f8, $f4, $f6
/* 2CA4 */ sw     $a0, 0x98($sp)
/* 2CA8 */ mul.s  $f4, $f18, $f18
/* 2CAC */ swc1   $f8, 0x4C($sp)
/* 2CB0 */ lwc1   $f8, 0x4C($sp)
/* 2CB4 */ mul.s  $f10, $f8, $f8
/* 2CB8 */ add.s  $f6, $f16, $f4
/* 2CBC */ jalr   $t9
/* 2CC0 */ add.s  $f12, $f10, $f6
/* 2CC4 */ mtc1   $zero, $f18
/* 2CC8 */ lw     $gp, 0x28($sp)
/* 2CCC */ mov.s  $f2, $f0
/* 2CD0 */ c.eq.s $f0, $f18
/* 2CD4 */ lui    $at, 0x3F80
/* 2CD8 */ lwc1   $f4, 0x44($sp)
/* 2CDC */ bc1t   .L2CF0
/* 2CE0 */ nop
/* 2CE4 */ mtc1   $at, $f16
/* 2CE8 */ nop
/* 2CEC */ div.s  $f2, $f16, $f0
.L2CF0:
/* 2CF0 */ mul.s  $f8, $f4, $f2
/* 2CF4 */ lwc1   $f10, 0x48($sp)
/* 2CF8 */ lwc1   $f18, 0x4C($sp)
/* 2CFC */ lw     $t9, GOT_voxWorldToCell($gp)
/* 2D00 */ mul.s  $f6, $f10, $f2
/* 2D04 */ lw     $a0, 0x98($sp)
/* 2D08 */ addiu  $a1, $sp, 0x90
/* 2D0C */ mul.s  $f16, $f18, $f2
/* 2D10 */ swc1   $f8, 0x44($sp)
/* 2D14 */ swc1   $f6, 0x48($sp)
/* 2D18 */ jalr   $t9
/* 2D1C */ swc1   $f16, 0x4C($sp)
/* 2D20 */ lw     $gp, 0x28($sp)
/* 2D24 */ or     $a0, $s0, $zero
/* 2D28 */ addiu  $a1, $sp, 0x88
/* 2D2C */ lw     $t9, GOT_voxWorldToCell($gp)
/* 2D30 */ jalr   $t9
/* 2D34 */ nop
/* 2D38 */ lwc1   $f4, 0x0($s0)
/* 2D3C */ lw     $a0, 0xA8($sp)
/* 2D40 */ lui    $at, 0x3F80
/* 2D44 */ swc1   $f4, 0x5C($sp)
/* 2D48 */ lwc1   $f8, 0x4($s0)
/* 2D4C */ mtc1   $at, $f6
/* 2D50 */ lw     $gp, 0x28($sp)
/* 2D54 */ swc1   $f8, 0x60($sp)
/* 2D58 */ lwc1   $f10, 0x8($s0)
/* 2D5C */ swc1   $f6, 0x38($sp)
/* 2D60 */ beqz   $a0, .L2D98
/* 2D64 */ swc1   $f10, 0x64($sp)
/* 2D68 */ lw     $t9, GOT_hitCheckLine($gp)
/* 2D6C */ addiu  $t6, $sp, 0x38
/* 2D70 */ sw     $t6, 0x10($sp)
/* 2D74 */ lw     $a1, 0x98($sp)
/* 2D78 */ or     $a2, $s0, $zero
/* 2D7C */ jalr   $t9
/* 2D80 */ addiu  $a3, $sp, 0x5C
/* 2D84 */ sll    $v1, $v0, 24
/* 2D88 */ sra    $t7, $v1, 24
/* 2D8C */ or     $v1, $t7, $zero
/* 2D90 */ b      .L2D9C
/* 2D94 */ lw     $gp, 0x28($sp)
.L2D98:
/* 2D98 */ or     $v1, $zero, $zero
.L2D9C:
/* 2D9C */ lwc1   $f18, 0x0($s0)
/* 2DA0 */ addiu  $a0, $sp, 0x90
/* 2DA4 */ addiu  $a1, $sp, 0x88
/* 2DA8 */ swc1   $f18, 0x0($s1)
/* 2DAC */ lwc1   $f16, 0x4($s0)
/* 2DB0 */ addiu  $a2, $sp, 0x80
/* 2DB4 */ or     $a3, $zero, $zero
/* 2DB8 */ swc1   $f16, 0x4($s1)
/* 2DBC */ lwc1   $f4, 0x8($s0)
/* 2DC0 */ swc1   $f4, 0x8($s1)
/* 2DC4 */ lwc1   $f8, 0x0($s0)
/* 2DC8 */ swc1   $f8, 0x0($s2)
/* 2DCC */ lwc1   $f10, 0x4($s0)
/* 2DD0 */ swc1   $f10, 0x4($s2)
/* 2DD4 */ lwc1   $f6, 0x8($s0)
/* 2DD8 */ swc1   $f6, 0x8($s2)
/* 2DDC */ lw     $t9, GOT_voxLineOfSight($gp)
/* 2DE0 */ sb     $v1, 0x42($sp)
/* 2DE4 */ sw     $zero, 0x10($sp)
/* 2DE8 */ jalr   $t9
/* 2DEC */ nop
/* 2DF0 */ lw     $gp, 0x28($sp)
/* 2DF4 */ bnez   $v0, .L2E48
/* 2DF8 */ lb     $v1, 0x42($sp)
/* 2DFC */ lw     $t9, GOT_voxCellToWorld($gp)
/* 2E00 */ addiu  $a0, $sp, 0x68
/* 2E04 */ addiu  $a1, $sp, 0x80
/* 2E08 */ jalr   $t9
/* 2E0C */ sb     $v1, 0x42($sp)
/* 2E10 */ lui    $at, 0x41A0
/* 2E14 */ mtc1   $at, $f0
/* 2E18 */ lwc1   $f18, 0x44($sp)
/* 2E1C */ lwc1   $f4, 0x48($sp)
/* 2E20 */ lwc1   $f10, 0x4C($sp)
/* 2E24 */ mul.s  $f16, $f18, $f0
/* 2E28 */ lw     $gp, 0x28($sp)
/* 2E2C */ lb     $v1, 0x42($sp)
/* 2E30 */ mul.s  $f8, $f4, $f0
/* 2E34 */ nop
/* 2E38 */ mul.s  $f6, $f10, $f0
/* 2E3C */ swc1   $f16, 0x44($sp)
/* 2E40 */ swc1   $f8, 0x48($sp)
/* 2E44 */ swc1   $f6, 0x4C($sp)
.L2E48:
/* 2E48 */ lwc1   $f18, 0x54($sp)
/* 2E4C */ lui    $at, 0x3F80
/* 2E50 */ or     $v0, $zero, $zero
/* 2E54 */ swc1   $f18, 0x4($s2)
/* 2E58 */ lwc1   $f16, 0x58($sp)
/* 2E5C */ beqz   $v1, .L2EBC
/* 2E60 */ swc1   $f16, 0x8($s2)
/* 2E64 */ lwc1   $f4, 0x38($sp)
/* 2E68 */ mtc1   $at, $f8
/* 2E6C */ lwc1   $f10, 0x5C($sp)
/* 2E70 */ lwc1   $f16, 0x50($sp)
/* 2E74 */ c.lt.s $f4, $f8
/* 2E78 */ nop
/* 2E7C */ bc1fl  .L2EA4
/* 2E80 */ swc1   $f16, 0x0($s1)
/* 2E84 */ swc1   $f10, 0x0($s1)
/* 2E88 */ lwc1   $f6, 0x60($sp)
/* 2E8C */ addiu  $v0, $zero, 0x1
/* 2E90 */ swc1   $f6, 0x4($s1)
/* 2E94 */ lwc1   $f18, 0x64($sp)
/* 2E98 */ b      .L2EBC
/* 2E9C */ swc1   $f18, 0x8($s1)
/* 2EA0 */ swc1   $f16, 0x0($s1)
.L2EA4:
/* 2EA4 */ lwc1   $f4, 0x54($sp)
/* 2EA8 */ addiu  $v0, $zero, 0x2
/* 2EAC */ swc1   $f4, 0x4($s1)
/* 2EB0 */ lwc1   $f8, 0x58($sp)
/* 2EB4 */ b      .L2EBC
/* 2EB8 */ swc1   $f8, 0x8($s1)
.L2EBC:
/* 2EBC */ lw     $ra, 0x2C($sp)
/* 2EC0 */ lw     $s0, 0x1C($sp)
/* 2EC4 */ lw     $s1, 0x20($sp)
/* 2EC8 */ lw     $s2, 0x24($sp)
/* 2ECC */ jr     $ra
/* 2ED0 */ addiu  $sp, $sp, 0x98

# same code as RobotPatrol_aimGun: turns head and gun to where the target will be, or looks around
glabel EWTrobotpatrol_aimGun
/* 2ED4 */ lui    $gp, 0x0
/* 2ED8 */ ori    $gp, $gp, 0x0
/* 2EDC */ nop
/* 2EE0 */ addiu  $sp, $sp, -0x58
/* 2EE4 */ sw     $ra, 0x1C($sp)
/* 2EE8 */ sw     $gp, 0x18($sp)
/* 2EEC */ sw     $a0, 0x58($sp)
/* 2EF0 */ sw     $a1, 0x5C($sp)
/* 2EF4 */ lw     $t9, GOT_objFindJoint($gp)
/* 2EF8 */ lw     $a0, 0x58($sp)
/* 2EFC */ or     $a1, $zero, $zero
/* 2F00 */ jalr   $t9
/* 2F04 */ sw     $a2, 0x60($sp)
/* 2F08 */ lw     $gp, 0x18($sp)
/* 2F0C */ sw     $v0, 0x34($sp)
/* 2F10 */ lw     $a0, 0x58($sp)
/* 2F14 */ lw     $t9, GOT_objFindJoint($gp)
/* 2F18 */ addiu  $a1, $zero, 0x1
/* 2F1C */ jalr   $t9
/* 2F20 */ nop
/* 2F24 */ lw     $a2, 0x60($sp)
/* 2F28 */ sw     $v0, 0x30($sp)
/* 2F2C */ lw     $gp, 0x18($sp)
/* 2F30 */ lw     $v1, 0x0($a2)
/* 2F34 */ beqz   $v1, .L3010
/* 2F38 */ lui    $at, 0x41C8
/* 2F3C */ mtc1   $at, $f0
/* 2F40 */ lwc1   $f4, 0x24($v1)
/* 2F44 */ mul.s  $f6, $f4, $f0
/* 2F48 */ swc1   $f6, 0x24($sp)
/* 2F4C */ lw     $t6, 0x0($a2)
/* 2F50 */ lwc1   $f4, 0x24($sp)
/* 2F54 */ lwc1   $f8, 0x28($t6)
/* 2F58 */ mul.s  $f10, $f8, $f0
/* 2F5C */ swc1   $f10, 0x28($sp)
/* 2F60 */ lw     $t7, 0x0($a2)
/* 2F64 */ lwc1   $f10, 0x28($sp)
/* 2F68 */ lwc1   $f16, 0x2C($t7)
/* 2F6C */ mul.s  $f18, $f16, $f0
/* 2F70 */ swc1   $f18, 0x2C($sp)
/* 2F74 */ lw     $t8, 0x0($a2)
/* 2F78 */ lwc1   $f6, 0xC($t8)
/* 2F7C */ add.s  $f8, $f4, $f6
/* 2F80 */ lwc1   $f4, 0x2C($sp)
/* 2F84 */ swc1   $f8, 0x24($sp)
/* 2F88 */ lw     $t9, 0x0($a2)
/* 2F8C */ lwc1   $f16, 0x10($t9)
/* 2F90 */ lw     $t9, GOT_sqrtf($gp)
/* 2F94 */ add.s  $f18, $f10, $f16
/* 2F98 */ swc1   $f18, 0x28($sp)
/* 2F9C */ lw     $t2, 0x0($a2)
/* 2FA0 */ lwc1   $f6, 0x14($t2)
/* 2FA4 */ add.s  $f10, $f4, $f6
/* 2FA8 */ swc1   $f10, 0x2C($sp)
/* 2FAC */ lwc1   $f4, 0x18($a2)
/* 2FB0 */ lwc1   $f16, 0x14($a2)
/* 2FB4 */ sub.s  $f6, $f18, $f4
/* 2FB8 */ sub.s  $f2, $f8, $f16
/* 2FBC */ swc1   $f6, 0x3C($sp)
/* 2FC0 */ lwc1   $f8, 0x1C($a2)
/* 2FC4 */ sw     $a2, 0x60($sp)
/* 2FC8 */ mul.s  $f16, $f2, $f2
/* 2FCC */ sub.s  $f14, $f10, $f8
/* 2FD0 */ swc1   $f2, 0x40($sp)
/* 2FD4 */ mul.s  $f18, $f14, $f14
/* 2FD8 */ swc1   $f14, 0x38($sp)
/* 2FDC */ jalr   $t9
/* 2FE0 */ add.s  $f12, $f16, $f18
/* 2FE4 */ lw     $gp, 0x18($sp)
/* 2FE8 */ lwc1   $f12, 0x3C($sp)
/* 2FEC */ mov.s  $f14, $f0
/* 2FF0 */ lw     $t9, GOT_arctan2f($gp)
/* 2FF4 */ jalr   $t9
/* 2FF8 */ nop
/* 2FFC */ lw     $a2, 0x60($sp)
/* 3000 */ lw     $gp, 0x18($sp)
/* 3004 */ negu   $a1, $v0
/* 3008 */ b      .L3018
/* 300C */ lh     $a0, 0x4A($a2)
.L3010:
/* 3010 */ lh     $a0, 0x4A($a2)
/* 3014 */ or     $a1, $a0, $zero
.L3018:
/* 3018 */ lh     $t0, 0x48($a2)
/* 301C */ lh     $t3, 0x4C($a2)
/* 3020 */ ori    $v0, $zero, 0x8001
/* 3024 */ andi   $t4, $t0, 0xFFFF
/* 3028 */ subu   $v1, $t3, $t4
/* 302C */ slt    $at, $v1, $v0
/* 3030 */ bnez   $at, .L3044
/* 3034 */ andi   $t5, $a0, 0xFFFF
/* 3038 */ lui    $at, 0xFFFF
/* 303C */ ori    $at, $at, 0x1
/* 3040 */ addu   $v1, $v1, $at
.L3044:
/* 3044 */ slti   $at, $v1, -0x8000
/* 3048 */ beqz   $at, .L3058
/* 304C */ subu   $a3, $a1, $t5
/* 3050 */ ori    $at, $zero, 0xFFFF
/* 3054 */ addu   $v1, $v1, $at
.L3058:
/* 3058 */ slt    $at, $a3, $v0
/* 305C */ bnez   $at, .L306C
/* 3060 */ lui    $at, 0xFFFF
/* 3064 */ ori    $at, $at, 0x1
/* 3068 */ addu   $a3, $a3, $at
.L306C:
/* 306C */ slti   $at, $a3, -0x8000
/* 3070 */ beqz   $at, .L3080
/* 3074 */ or     $a0, $zero, $zero
/* 3078 */ ori    $at, $zero, 0xFFFF
/* 307C */ addu   $a3, $a3, $at
.L3080:
/* 3080 */ lbu    $v0, 0x4F($a2)
/* 3084 */ addiu  $at, $zero, 0x1
/* 3088 */ or     $a1, $zero, $zero
/* 308C */ beqz   $v0, .L3138
/* 3090 */ nop
/* 3094 */ beq    $v0, $at, .L30E8
/* 3098 */ addiu  $at, $zero, 0x2
/* 309C */ bne    $v0, $at, .L3138
/* 30A0 */ lwc1   $f12, 0x40($sp)
/* 30A4 */ lw     $t9, GOT_arctan2f($gp)
/* 30A8 */ lwc1   $f14, 0x38($sp)
/* 30AC */ neg.s  $f12, $f12
/* 30B0 */ sw     $v1, 0x54($sp)
/* 30B4 */ sw     $a2, 0x60($sp)
/* 30B8 */ sw     $a3, 0x48($sp)
/* 30BC */ jalr   $t9
/* 30C0 */ neg.s  $f14, $f14
/* 30C4 */ lw     $a2, 0x60($sp)
/* 30C8 */ lw     $gp, 0x18($sp)
/* 30CC */ lw     $v1, 0x54($sp)
/* 30D0 */ lw     $a3, 0x48($sp)
/* 30D4 */ addiu  $a0, $zero, 0x800
/* 30D8 */ addiu  $a1, $zero, 0x800
/* 30DC */ sh     $v0, 0x4C($a2)
/* 30E0 */ b      .L3138
/* 30E4 */ lh     $t0, 0x48($a2)
.L30E8:
/* 30E8 */ slti   $at, $v1, -0xFF
/* 30EC */ bnez   $at, .L312C
/* 30F0 */ slti   $at, $v1, 0x100
/* 30F4 */ beqz   $at, .L312C
/* 30F8 */ or     $a0, $zero, $zero
/* 30FC */ lw     $t9, GOT_mathRnd($gp)
/* 3100 */ ori    $a1, $zero, 0xFFFF
/* 3104 */ sw     $v1, 0x54($sp)
/* 3108 */ sw     $a2, 0x60($sp)
/* 310C */ jalr   $t9
/* 3110 */ sw     $a3, 0x48($sp)
/* 3114 */ lw     $a2, 0x60($sp)
/* 3118 */ lw     $gp, 0x18($sp)
/* 311C */ lw     $v1, 0x54($sp)
/* 3120 */ lw     $a3, 0x48($sp)
/* 3124 */ sh     $v0, 0x4C($a2)
/* 3128 */ lh     $t0, 0x48($a2)
.L312C:
/* 312C */ addiu  $a0, $zero, 0x200
/* 3130 */ b      .L3138
/* 3134 */ addiu  $a1, $zero, 0x200
.L3138:
/* 3138 */ lw     $t1, GOT_D_8008C950($gp)
/* 313C */ negu   $v0, $a0
/* 3140 */ lbu    $t6, 0x0($t1)
/* 3144 */ multu  $v1, $t6
/* 3148 */ mflo   $v1
/* 314C */ sra    $t7, $v1, 3
/* 3150 */ slt    $at, $a0, $t7
/* 3154 */ beqz   $at, .L3160
/* 3158 */ or     $v1, $t7, $zero
/* 315C */ or     $v1, $a0, $zero
.L3160:
/* 3160 */ slt    $at, $v1, $v0
/* 3164 */ beql   $at, $zero, .L3174
/* 3168 */ addu   $t8, $t0, $v1
/* 316C */ or     $v1, $v0, $zero
/* 3170 */ addu   $t8, $t0, $v1
.L3174:
/* 3174 */ sh     $t8, 0x48($a2)
/* 3178 */ lbu    $t9, 0x0($t1)
/* 317C */ negu   $v0, $a1
/* 3180 */ multu  $a3, $t9
/* 3184 */ mflo   $a3
/* 3188 */ sra    $t2, $a3, 2
/* 318C */ slt    $at, $a1, $t2
/* 3190 */ beqz   $at, .L319C
/* 3194 */ or     $a3, $t2, $zero
/* 3198 */ or     $a3, $a1, $zero
.L319C:
/* 319C */ slt    $at, $a3, $v0
/* 31A0 */ beql   $at, $zero, .L31B0
/* 31A4 */ lh     $t3, 0x4A($a2)
/* 31A8 */ or     $a3, $v0, $zero
/* 31AC */ lh     $t3, 0x4A($a2)
.L31B0:
/* 31B0 */ lh     $t5, 0x48($a2)
/* 31B4 */ addiu  $t8, $zero, 0x238C
/* 31B8 */ addu   $t4, $t3, $a3
/* 31BC */ sh     $t4, 0x4A($a2)
/* 31C0 */ lw     $t6, 0x34($sp)
/* 31C4 */ sh     $t5, 0x2($t6)
/* 31C8 */ lh     $t7, 0x4A($a2)
/* 31CC */ lw     $t2, 0x30($sp)
/* 31D0 */ subu   $t9, $t8, $t7
/* 31D4 */ sh     $t9, 0x0($t2)
/* 31D8 */ lw     $ra, 0x1C($sp)
/* 31DC */ jr     $ra
/* 31E0 */ addiu  $sp, $sp, 0x58

# Stores mode and target of the laser.
glabel EWTrobotpatrol_aimLaser
/* 31E4 */ sb     $a1, 0x4F($a0)
/* 31E8 */ sw     $a2, 0x0($a0)
/* 31EC */ jr     $ra
/* 31F0 */ nop

# Creates the RobotBeam object with its spot light and a light effect.
glabel EWTrobotpatrol_createSearchlight
/* 31F4 */ lui    $gp, 0x0
/* 31F8 */ ori    $gp, $gp, 0x0
/* 31FC */ nop
/* 3200 */ addiu  $sp, $sp, -0x80
/* 3204 */ sw     $s1, 0x24($sp)
/* 3208 */ sw     $s0, 0x20($sp)
/* 320C */ or     $s0, $a2, $zero
/* 3210 */ or     $s1, $a0, $zero
/* 3214 */ sw     $ra, 0x2C($sp)
/* 3218 */ sw     $gp, 0x28($sp)
/* 321C */ sw     $a1, 0x84($sp)
/* 3220 */ lw     $t9, GOT_objNewPlacement($gp)
/* 3224 */ addiu  $a0, $zero, 0x18
/* 3228 */ addiu  $a1, $zero, 0xAC
/* 322C */ jalr   $t9
/* 3230 */ nop
/* 3234 */ lw     $gp, 0x28($sp)
/* 3238 */ addiu  $v1, $zero, 0x78
/* 323C */ addiu  $t6, $zero, 0x8
/* 3240 */ addiu  $t7, $zero, 0x4
/* 3244 */ addiu  $t8, $zero, 0x18
/* 3248 */ addiu  $t9, $zero, 0xAC
/* 324C */ sb     $t6, 0x4($v0)
/* 3250 */ sb     $t7, 0x5($v0)
/* 3254 */ sb     $v1, 0x6($v0)
/* 3258 */ sb     $v1, 0x7($v0)
/* 325C */ sb     $t8, 0x2($v0)
/* 3260 */ sh     $t9, 0x0($v0)
/* 3264 */ lw     $t9, GOT_objSetupObject($gp)
/* 3268 */ lw     $t0, 0x30($s1)
/* 326C */ or     $a0, $v0, $zero
/* 3270 */ addiu  $a1, $zero, 0x5
/* 3274 */ addiu  $a2, $zero, -0x1
/* 3278 */ addiu  $a3, $zero, -0x1
/* 327C */ jalr   $t9
/* 3280 */ sw     $t0, 0x10($sp)
/* 3284 */ sw     $v0, 0x34($sp)
/* 3288 */ lwc1   $f4, 0xC($s1)
/* 328C */ lw     $gp, 0x28($sp)
/* 3290 */ or     $a0, $v0, $zero
/* 3294 */ swc1   $f4, 0xC($v0)
/* 3298 */ lwc1   $f6, 0x10($s1)
/* 329C */ addiu  $a1, $v0, 0x18
/* 32A0 */ addiu  $a2, $v0, 0x1C
/* 32A4 */ swc1   $f6, 0x10($v0)
/* 32A8 */ lwc1   $f8, 0x14($s1)
/* 32AC */ addiu  $a3, $v0, 0x20
/* 32B0 */ swc1   $f8, 0x14($v0)
/* 32B4 */ lw     $t9, GOT_objGetWorldPosition($gp)
/* 32B8 */ jalr   $t9
/* 32BC */ nop
/* 32C0 */ lw     $t1, 0x50($s1)
/* 32C4 */ lw     $gp, 0x28($sp)
/* 32C8 */ mtc1   $zero, $f0
/* 32CC */ lw     $t2, 0x2C($t1)
/* 32D0 */ lui    $at, 0x3F80
/* 32D4 */ mtc1   $at, $f10
/* 32D8 */ lh     $t3, 0xC($t2)
/* 32DC */ addiu  $a0, $sp, 0x64
/* 32E0 */ addiu  $a1, $s0, 0x8
/* 32E4 */ sh     $t3, 0x64($sp)
/* 32E8 */ lw     $t4, 0x50($s1)
/* 32EC */ lw     $t5, 0x2C($t4)
/* 32F0 */ lh     $t6, 0xE($t5)
/* 32F4 */ sh     $t6, 0x66($sp)
/* 32F8 */ lw     $t7, 0x50($s1)
/* 32FC */ lw     $t8, 0x2C($t7)
/* 3300 */ lh     $t9, 0x10($t8)
/* 3304 */ sh     $t9, 0x68($sp)
/* 3308 */ swc1   $f0, 0x8($s0)
/* 330C */ swc1   $f0, 0x10($s0)
/* 3310 */ swc1   $f10, 0xC($s0)
/* 3314 */ lw     $t9, GOT_vec3fRotate($gp)
/* 3318 */ jalr   $t9
/* 331C */ nop
/* 3320 */ lw     $a2, 0x34($sp)
/* 3324 */ lw     $gp, 0x28($sp)
/* 3328 */ lw     $v0, 0x64($a2)
/* 332C */ beql   $v0, $zero, .L3374
/* 3330 */ sw     $a2, 0x4($s0)
/* 3334 */ lw     $t0, 0x30($v0)
/* 3338 */ addiu  $v1, $zero, 0xFF
/* 333C */ addiu  $t2, $zero, 0x3C
/* 3340 */ ori    $t1, $t0, 0x170
/* 3344 */ sw     $t1, 0x30($v0)
/* 3348 */ lwc1   $f16, 0x8($s0)
/* 334C */ swc1   $f16, 0x14($v0)
/* 3350 */ lwc1   $f18, 0xC($s0)
/* 3354 */ swc1   $f18, 0x18($v0)
/* 3358 */ lwc1   $f4, 0x10($s0)
/* 335C */ sb     $v1, 0x3C($v0)
/* 3360 */ sb     $v1, 0x3D($v0)
/* 3364 */ sb     $v1, 0x3E($v0)
/* 3368 */ sb     $t2, 0x3F($v0)
/* 336C */ swc1   $f4, 0x1C($v0)
/* 3370 */ sw     $a2, 0x4($s0)
.L3374:
/* 3374 */ lw     $t9, GOT_bzero($gp)
/* 3378 */ addiu  $a0, $sp, 0x3C
/* 337C */ addiu  $a1, $zero, 0x28
/* 3380 */ jalr   $t9
/* 3384 */ nop
/* 3388 */ lw     $gp, 0x28($sp)
/* 338C */ addiu  $t5, $zero, 0xFF
/* 3390 */ sb     $t5, 0x56($sp)
/* 3394 */ lw     $t5, GOT_gDLL_newlfx($gp)
/* 3398 */ addiu  $t3, $zero, 0x15
/* 339C */ addiu  $t4, $zero, 0xFF
/* 33A0 */ lw     $t5, 0x0($t5)
/* 33A4 */ sb     $t3, 0x4E($sp)
/* 33A8 */ sb     $t4, 0x55($sp)
/* 33AC */ ori    $t6, $zero, 0xFFFE
/* 33B0 */ addiu  $t7, $zero, 0x1
/* 33B4 */ addiu  $t8, $zero, -0xA
/* 33B8 */ addiu  $t9, $zero, 0x46
/* 33BC */ addiu  $t0, $zero, 0xA
/* 33C0 */ addiu  $t1, $zero, 0xFF
/* 33C4 */ addiu  $t2, $zero, 0x2
/* 33C8 */ addiu  $t3, $zero, 0xF
/* 33CC */ addiu  $t4, $zero, 0x8
/* 33D0 */ sb     $zero, 0x54($sp)
/* 33D4 */ sh     $t6, 0x4C($sp)
/* 33D8 */ sb     $t7, 0x58($sp)
/* 33DC */ sh     $zero, 0x40($sp)
/* 33E0 */ sh     $t8, 0x42($sp)
/* 33E4 */ sh     $zero, 0x44($sp)
/* 33E8 */ sh     $t9, 0x46($sp)
/* 33EC */ sh     $t0, 0x48($sp)
/* 33F0 */ sb     $t1, 0x59($sp)
/* 33F4 */ sb     $t2, 0x5E($sp)
/* 33F8 */ sb     $t3, 0x5B($sp)
/* 33FC */ sb     $t4, 0x5C($sp)
/* 3400 */ sh     $zero, 0x3C($sp)
/* 3404 */ sw     $zero, 0x10($sp)
/* 3408 */ sw     $zero, 0x14($sp)
/* 340C */ lw     $t6, 0x0($t5)
/* 3410 */ or     $a0, $s1, $zero
/* 3414 */ or     $a1, $s1, $zero
/* 3418 */ lw     $t9, 0x4($t6)  # gDLL_newlfx[0]
/* 341C */ addiu  $a2, $sp, 0x3C
/* 3420 */ or     $a3, $zero, $zero
/* 3424 */ jalr   $t9
/* 3428 */ nop
/* 342C */ lbu    $t7, 0xD6($s1)
/* 3430 */ lw     $gp, 0x28($sp)
/* 3434 */ sh     $zero, 0x18($s0)
/* 3438 */ sh     $zero, 0x16($s0)
/* 343C */ sb     $t7, 0x1A($s0)
/* 3440 */ lw     $ra, 0x2C($sp)
/* 3444 */ lw     $s0, 0x20($sp)
/* 3448 */ lw     $s1, 0x24($sp)
/* 344C */ jr     $ra
/* 3450 */ addiu  $sp, $sp, 0x80

# same code as RobotPatrol_updateLight: swings the light cone, ends it at walls, pulses the colour
glabel EWTrobotpatrol_updateLight
/* 3454 */ lui    $gp, 0x0
/* 3458 */ ori    $gp, $gp, 0x0
/* 345C */ nop
/* 3460 */ addiu  $sp, $sp, -0x80
/* 3464 */ lui    $at, 0x4348
/* 3468 */ sw     $s0, 0x20($sp)
/* 346C */ mtc1   $at, $f0
/* 3470 */ or     $s0, $a2, $zero
/* 3474 */ sw     $ra, 0x2C($sp)
/* 3478 */ sw     $gp, 0x28($sp)
/* 347C */ sw     $s1, 0x24($sp)
/* 3480 */ sw     $a0, 0x80($sp)
/* 3484 */ sw     $a1, 0x84($sp)
/* 3488 */ lw     $s1, 0x4($s0)
/* 348C */ lw     $t9, GOT_voxWorldToCell($gp)
/* 3490 */ addiu  $a1, $sp, 0x58
/* 3494 */ lw     $v1, 0x64($s1)
/* 3498 */ addiu  $a0, $s1, 0xC
/* 349C */ lwc1   $f4, 0x14($v1)
/* 34A0 */ neg.s  $f6, $f4
/* 34A4 */ swc1   $f6, 0x60($sp)
/* 34A8 */ lwc1   $f8, 0x18($v1)
/* 34AC */ lwc1   $f4, 0x60($sp)
/* 34B0 */ neg.s  $f10, $f8
/* 34B4 */ mul.s  $f6, $f4, $f0
/* 34B8 */ swc1   $f10, 0x64($sp)
/* 34BC */ lwc1   $f16, 0x1C($v1)
/* 34C0 */ lwc1   $f8, 0x64($sp)
/* 34C4 */ neg.s  $f18, $f16
/* 34C8 */ mul.s  $f10, $f8, $f0
/* 34CC */ swc1   $f18, 0x68($sp)
/* 34D0 */ lwc1   $f16, 0x68($sp)
/* 34D4 */ swc1   $f6, 0x6C($sp)
/* 34D8 */ mul.s  $f18, $f16, $f0
/* 34DC */ swc1   $f10, 0x70($sp)
/* 34E0 */ swc1   $f18, 0x74($sp)
/* 34E4 */ lwc1   $f4, 0xC($s1)
/* 34E8 */ add.s  $f8, $f6, $f4
/* 34EC */ swc1   $f8, 0x6C($sp)
/* 34F0 */ lwc1   $f16, 0x10($s1)
/* 34F4 */ add.s  $f6, $f10, $f16
/* 34F8 */ swc1   $f6, 0x70($sp)
/* 34FC */ lwc1   $f4, 0x14($s1)
/* 3500 */ sw     $v1, 0x44($sp)
/* 3504 */ add.s  $f8, $f18, $f4
/* 3508 */ jalr   $t9
/* 350C */ swc1   $f8, 0x74($sp)
/* 3510 */ lw     $gp, 0x28($sp)
/* 3514 */ addiu  $a0, $sp, 0x6C
/* 3518 */ addiu  $a1, $sp, 0x50
/* 351C */ lw     $t9, GOT_voxWorldToCell($gp)
/* 3520 */ jalr   $t9
/* 3524 */ nop
/* 3528 */ lw     $gp, 0x28($sp)
/* 352C */ addiu  $a0, $sp, 0x58
/* 3530 */ addiu  $a1, $sp, 0x50
/* 3534 */ lw     $t9, GOT_voxLineOfSight($gp)
/* 3538 */ addiu  $a2, $sp, 0x48
/* 353C */ or     $a3, $zero, $zero
/* 3540 */ jalr   $t9
/* 3544 */ sw     $zero, 0x10($sp)
/* 3548 */ lw     $gp, 0x28($sp)
/* 354C */ bnez   $v0, .L3628
/* 3550 */ lw     $v1, 0x44($sp)
/* 3554 */ lw     $t9, GOT_voxCellToWorld($gp)
/* 3558 */ addiu  $a0, $sp, 0x6C
/* 355C */ addiu  $a1, $sp, 0x48
/* 3560 */ jalr   $t9
/* 3564 */ sw     $v1, 0x44($sp)
/* 3568 */ lwc1   $f10, 0x6C($sp)
/* 356C */ lwc1   $f16, 0xC($s1)
/* 3570 */ lwc1   $f18, 0x70($sp)
/* 3574 */ lw     $gp, 0x28($sp)
/* 3578 */ sub.s  $f6, $f10, $f16
/* 357C */ lwc1   $f10, 0x74($sp)
/* 3580 */ lw     $t9, GOT_sqrtf($gp)
/* 3584 */ swc1   $f6, 0x6C($sp)
/* 3588 */ lwc1   $f4, 0x10($s1)
/* 358C */ sub.s  $f8, $f18, $f4
/* 3590 */ mul.s  $f4, $f6, $f6
/* 3594 */ swc1   $f8, 0x70($sp)
/* 3598 */ lwc1   $f16, 0x14($s1)
/* 359C */ sub.s  $f18, $f10, $f16
/* 35A0 */ mul.s  $f10, $f8, $f8
/* 35A4 */ swc1   $f18, 0x74($sp)
/* 35A8 */ mul.s  $f6, $f18, $f18
/* 35AC */ add.s  $f16, $f4, $f10
/* 35B0 */ jalr   $t9
/* 35B4 */ add.s  $f12, $f6, $f16
/* 35B8 */ lui    $at, 0x4120
/* 35BC */ mtc1   $at, $f8
/* 35C0 */ lwc1   $f4, 0x60($sp)
/* 35C4 */ lwc1   $f18, 0x64($sp)
/* 35C8 */ sub.s  $f2, $f0, $f8
/* 35CC */ lwc1   $f16, 0x68($sp)
/* 35D0 */ lw     $v1, 0x44($sp)
/* 35D4 */ lw     $gp, 0x28($sp)
/* 35D8 */ mul.s  $f10, $f4, $f2
/* 35DC */ nop
/* 35E0 */ mul.s  $f6, $f18, $f2
/* 35E4 */ nop
/* 35E8 */ mul.s  $f8, $f16, $f2
/* 35EC */ swc1   $f10, 0x6C($sp)
/* 35F0 */ swc1   $f6, 0x70($sp)
/* 35F4 */ swc1   $f8, 0x74($sp)
/* 35F8 */ lwc1   $f4, 0xC($s1)
/* 35FC */ add.s  $f18, $f10, $f4
/* 3600 */ swc1   $f18, 0x20($v1)
/* 3604 */ lwc1   $f16, 0x10($s1)
/* 3608 */ lwc1   $f6, 0x70($sp)
/* 360C */ add.s  $f8, $f6, $f16
/* 3610 */ swc1   $f8, 0x24($v1)
/* 3614 */ lwc1   $f4, 0x14($s1)
/* 3618 */ lwc1   $f10, 0x74($sp)
/* 361C */ add.s  $f18, $f10, $f4
/* 3620 */ b      .L3640
/* 3624 */ swc1   $f18, 0x28($v1)
.L3628:
/* 3628 */ lwc1   $f6, 0xC($s1)
/* 362C */ swc1   $f6, 0x20($v1)
/* 3630 */ lwc1   $f16, 0x10($s1)
/* 3634 */ swc1   $f16, 0x24($v1)
/* 3638 */ lwc1   $f8, 0x14($s1)
/* 363C */ swc1   $f8, 0x28($v1)
.L3640:
/* 3640 */ lh     $v1, 0x16($s0)
/* 3644 */ lh     $t6, 0x18($s0)
/* 3648 */ ori    $at, $zero, 0x8001
/* 364C */ andi   $t7, $v1, 0xFFFF
/* 3650 */ subu   $v0, $t6, $t7
/* 3654 */ slt    $at, $v0, $at
/* 3658 */ bnez   $at, .L3668
/* 365C */ lui    $at, 0xFFFF
/* 3660 */ ori    $at, $at, 0x1
/* 3664 */ addu   $v0, $v0, $at
.L3668:
/* 3668 */ slti   $at, $v0, -0x8000
/* 366C */ beqz   $at, .L3678
/* 3670 */ ori    $at, $zero, 0xFFFF
/* 3674 */ addu   $v0, $v0, $at
.L3678:
/* 3678 */ lw     $a2, GOT_D_8008C950($gp)
/* 367C */ lbu    $t8, 0x0($a2)
/* 3680 */ multu  $v0, $t8
/* 3684 */ mflo   $v0
/* 3688 */ sra    $t9, $v0, 4
/* 368C */ slti   $at, $t9, 0x801
/* 3690 */ bnez   $at, .L369C
/* 3694 */ or     $v0, $t9, $zero
/* 3698 */ addiu  $v0, $zero, 0x800
.L369C:
/* 369C */ slti   $at, $v0, -0x800
/* 36A0 */ beql   $at, $zero, .L36B0
/* 36A4 */ addu   $t0, $v1, $v0
/* 36A8 */ addiu  $v0, $zero, -0x800
/* 36AC */ addu   $t0, $v1, $v0
.L36B0:
/* 36B0 */ sh     $t0, 0x16($s0)
/* 36B4 */ lw     $t9, GOT_objFindJoint($gp)
/* 36B8 */ lw     $a0, 0x80($sp)
/* 36BC */ addiu  $a1, $zero, 0x2
/* 36C0 */ jalr   $t9
/* 36C4 */ nop
/* 36C8 */ lw     $gp, 0x28($sp)
/* 36CC */ lh     $t1, 0x16($s0)
/* 36D0 */ mtc1   $zero, $f2
/* 36D4 */ lw     $a2, GOT_D_8008C950($gp)
/* 36D8 */ sh     $t1, 0x2($v0)
/* 36DC */ lh     $t2, 0x14($s0)
/* 36E0 */ lbu    $t3, 0x0($a2)
/* 36E4 */ sll    $t4, $t3, 2
/* 36E8 */ addu   $t5, $t2, $t4
/* 36EC */ sh     $t5, 0x14($s0)
/* 36F0 */ lh     $t6, 0x14($s0)
/* 36F4 */ slti   $at, $t6, 0x400
/* 36F8 */ bnel   $at, $zero, .L3708
/* 36FC */ lbu    $t7, 0x1C($s0)
/* 3700 */ sh     $zero, 0x14($s0)
/* 3704 */ lbu    $t7, 0x1C($s0)
.L3708:
/* 3708 */ bnel   $t7, $zero, .L3750
/* 370C */ lbu    $t9, 0x0($a2)
/* 3710 */ lbu    $t8, 0x0($a2)
/* 3714 */ lw     $at, GOT_ro($gp)
/* 3718 */ mtc1   $t8, $f4
/* 371C */ lwc1   $f10, %lo(ro_50)($at)
/* 3720 */ bgez   $t8, .L3738
/* 3724 */ cvt.s.w $f18, $f4
/* 3728 */ lui    $at, 0x4F80
/* 372C */ mtc1   $at, $f6
/* 3730 */ nop
/* 3734 */ add.s  $f18, $f18, $f6
.L3738:
/* 3738 */ mul.s  $f16, $f10, $f18
/* 373C */ lwc1   $f8, 0x0($s0)
/* 3740 */ add.s  $f4, $f8, $f16
/* 3744 */ b      .L3784
/* 3748 */ swc1   $f4, 0x0($s0)
/* 374C */ lbu    $t9, 0x0($a2)
.L3750:
/* 3750 */ lw     $at, GOT_ro($gp)
/* 3754 */ mtc1   $t9, $f10
/* 3758 */ lwc1   $f6, %lo(ro_54)($at)
/* 375C */ bgez   $t9, .L3774
/* 3760 */ cvt.s.w $f18, $f10
/* 3764 */ lui    $at, 0x4F80
/* 3768 */ mtc1   $at, $f8
/* 376C */ nop
/* 3770 */ add.s  $f18, $f18, $f8
.L3774:
/* 3774 */ mul.s  $f16, $f6, $f18
/* 3778 */ lwc1   $f4, 0x0($s0)
/* 377C */ sub.s  $f10, $f4, $f16
/* 3780 */ swc1   $f10, 0x0($s0)
.L3784:
/* 3784 */ lwc1   $f0, 0x0($s0)
/* 3788 */ lui    $at, 0x3F80
/* 378C */ c.lt.s $f0, $f2
/* 3790 */ nop
/* 3794 */ bc1fl  .L37B4
/* 3798 */ mtc1   $at, $f2
/* 379C */ lbu    $t0, 0x1C($s0)
/* 37A0 */ swc1   $f2, 0x0($s0)
/* 37A4 */ xori   $t1, $t0, 0x1
/* 37A8 */ b      .L37D8
/* 37AC */ sb     $t1, 0x1C($s0)
/* 37B0 */ mtc1   $at, $f2
.L37B4:
/* 37B4 */ nop
/* 37B8 */ c.lt.s $f2, $f0
/* 37BC */ nop
/* 37C0 */ bc1f   .L37D8
/* 37C4 */ nop
/* 37C8 */ lbu    $t3, 0x1C($s0)
/* 37CC */ swc1   $f2, 0x0($s0)
/* 37D0 */ xori   $t2, $t3, 0x1
/* 37D4 */ sb     $t2, 0x1C($s0)
.L37D8:
/* 37D8 */ lw     $t9, GOT_objFindTexture($gp)
/* 37DC */ or     $a0, $s1, $zero
/* 37E0 */ or     $a1, $zero, $zero
/* 37E4 */ jalr   $t9
/* 37E8 */ or     $a2, $zero, $zero
/* 37EC */ lh     $t4, 0x14($s0)
/* 37F0 */ lw     $gp, 0x28($sp)
/* 37F4 */ sh     $t4, 0xA($v0)
/* 37F8 */ lw     $ra, 0x2C($sp)
/* 37FC */ lw     $s0, 0x20($sp)
/* 3800 */ lw     $s1, 0x24($sp)
/* 3804 */ jr     $ra
/* 3808 */ addiu  $sp, $sp, 0x80

# Ends the light effect and deletes the beam.
glabel EWTrobotpatrol_freeSearchlight
/* 380C */ lui    $gp, 0x0
/* 3810 */ ori    $gp, $gp, 0x0
/* 3814 */ nop
/* 3818 */ addiu  $sp, $sp, -0x58
/* 381C */ sw     $ra, 0x24($sp)
/* 3820 */ sw     $gp, 0x20($sp)
/* 3824 */ sw     $a1, 0x5C($sp)
/* 3828 */ sw     $a2, 0x60($sp)
/* 382C */ sw     $a3, 0x64($sp)
/* 3830 */ lw     $t7, 0x60($sp)
/* 3834 */ lw     $t9, GOT_gDLL_newlfx($gp)
/* 3838 */ addiu  $t6, $zero, 0x2
/* 383C */ sb     $t6, 0x42($sp)
/* 3840 */ sh     $zero, 0x3E($sp)
/* 3844 */ sb     $zero, 0x4B($sp)
/* 3848 */ sh     $zero, 0x30($sp)
/* 384C */ lbu    $t8, 0x1A($t7)
/* 3850 */ lw     $t9, 0x0($t9)
/* 3854 */ sw     $zero, 0x14($sp)
/* 3858 */ sw     $zero, 0x10($sp)
/* 385C */ sh     $t8, 0x40($sp)
/* 3860 */ lw     $t0, 0x0($t9)
/* 3864 */ or     $a1, $a0, $zero
/* 3868 */ addiu  $a2, $sp, 0x30
/* 386C */ lw     $t9, 0x4($t0)  # gDLL_newlfx[0]
/* 3870 */ or     $a3, $zero, $zero
/* 3874 */ jalr   $t9
/* 3878 */ nop
/* 387C */ lw     $t1, 0x64($sp)
/* 3880 */ lw     $gp, 0x20($sp)
/* 3884 */ lw     $t2, 0x60($sp)
/* 3888 */ bnel   $t1, $zero, .L38B8
/* 388C */ lw     $ra, 0x24($sp)
/* 3890 */ lw     $a0, 0x4($t2)
/* 3894 */ beql   $a0, $zero, .L38B8
/* 3898 */ lw     $ra, 0x24($sp)
/* 389C */ lw     $t9, GOT_objFreeObject($gp)
/* 38A0 */ jalr   $t9
/* 38A4 */ nop
/* 38A8 */ lw     $t3, 0x60($sp)
/* 38AC */ lw     $gp, 0x20($sp)
/* 38B0 */ sw     $zero, 0x4($t3)
/* 38B4 */ lw     $ra, 0x24($sp)
.L38B8:
/* 38B8 */ addiu  $sp, $sp, 0x58
/* 38BC */ jr     $ra
/* 38C0 */ nop

# same code as RobotPatrol_readPad: reads stick and buttons of controller 3; nothing uses them any more
glabel EWTrobotpatrol_readPad
/* 38C4 */ lui    $gp, 0x0
/* 38C8 */ ori    $gp, $gp, 0x0
/* 38CC */ nop
/* 38D0 */ addiu  $sp, $sp, -0x28
/* 38D4 */ sw     $s1, 0x1C($sp)
/* 38D8 */ sw     $a2, 0x30($sp)
/* 38DC */ andi   $t6, $a2, 0xFF
/* 38E0 */ or     $a2, $t6, $zero
/* 38E4 */ or     $s1, $a1, $zero
/* 38E8 */ sw     $ra, 0x24($sp)
/* 38EC */ sw     $gp, 0x20($sp)
/* 38F0 */ sw     $s0, 0x18($sp)
/* 38F4 */ sw     $a0, 0x28($sp)
/* 38F8 */ lw     $t9, GOT_joyClampStickX($gp)
/* 38FC */ or     $s0, $a2, $zero
/* 3900 */ or     $a0, $a2, $zero
/* 3904 */ jalr   $t9
/* 3908 */ nop
/* 390C */ lw     $gp, 0x20($sp)
/* 3910 */ sb     $v0, 0xE($s1)
/* 3914 */ or     $a0, $s0, $zero
/* 3918 */ lw     $t9, GOT_joyClampStickY($gp)
/* 391C */ jalr   $t9
/* 3920 */ nop
/* 3924 */ lw     $gp, 0x20($sp)
/* 3928 */ negu   $t7, $v0
/* 392C */ sb     $t7, 0xF($s1)
/* 3930 */ lw     $t9, GOT_joyGetButtons($gp)
/* 3934 */ or     $a0, $s0, $zero
/* 3938 */ jalr   $t9
/* 393C */ nop
/* 3940 */ lw     $gp, 0x20($sp)
/* 3944 */ sh     $v0, 0xC($s1)
/* 3948 */ or     $a0, $s0, $zero
/* 394C */ lw     $t9, GOT_joyGetPressed($gp)
/* 3950 */ jalr   $t9
/* 3954 */ nop
/* 3958 */ lw     $gp, 0x20($sp)
/* 395C */ sh     $v0, 0x8($s1)
/* 3960 */ or     $a0, $s0, $zero
/* 3964 */ lw     $t9, GOT_joyGetReleased($gp)
/* 3968 */ jalr   $t9
/* 396C */ nop
/* 3970 */ lb     $t8, 0xE($s1)
/* 3974 */ lb     $t9, 0xF($s1)
/* 3978 */ lw     $gp, 0x20($sp)
/* 397C */ mtc1   $t8, $f4
/* 3980 */ mtc1   $t9, $f8
/* 3984 */ sh     $v0, 0xA($s1)
/* 3988 */ cvt.s.w $f6, $f4
/* 398C */ cvt.s.w $f10, $f8
/* 3990 */ swc1   $f6, 0x0($s1)
/* 3994 */ swc1   $f10, 0x4($s1)
/* 3998 */ lw     $ra, 0x24($sp)
/* 399C */ lw     $s0, 0x18($sp)
/* 39A0 */ lw     $s1, 0x1C($sp)
/* 39A4 */ jr     $ra
/* 39A8 */ addiu  $sp, $sp, 0x28

# Steers to its curve point and turns towards it.
glabel EWTrobotpatrol_followPath
/* 39AC */ lui    $gp, 0x0
/* 39B0 */ ori    $gp, $gp, 0x0
/* 39B4 */ nop
/* 39B8 */ addiu  $sp, $sp, -0x38
/* 39BC */ sw     $s1, 0x1C($sp)
/* 39C0 */ sw     $s0, 0x18($sp)
/* 39C4 */ or     $s0, $a0, $zero
/* 39C8 */ or     $s1, $a1, $zero
/* 39CC */ sw     $ra, 0x24($sp)
/* 39D0 */ sw     $gp, 0x20($sp)
/* 39D4 */ sw     $a2, 0x40($sp)
/* 39D8 */ lw     $t7, GOT_gDLL_curves($gp)
/* 39DC */ lw     $t6, 0xB8($s0)
/* 39E0 */ lw     $t7, 0x0($t7)
/* 39E4 */ sw     $t6, 0x28($sp)
/* 39E8 */ lw     $a0, 0x4($s1)
/* 39EC */ lw     $t8, 0x0($t7)
/* 39F0 */ lw     $t9, 0x1C($t8)  # gDLL_curves[6]
/* 39F4 */ jalr   $t9
/* 39F8 */ nop
/* 39FC */ beqz   $v0, .L3AB4
/* 3A00 */ lw     $gp, 0x20($sp)
/* 3A04 */ lwc1   $f4, 0x8($v0)
/* 3A08 */ lw     $t9, GOT_text($gp)
/* 3A0C */ or     $a0, $s0, $zero
/* 3A10 */ swc1   $f4, 0x58($s1)
/* 3A14 */ lwc1   $f6, 0x10($s0)
/* 3A18 */ addiu  $t9, $t9, %lo(EWTrobotpatrol_steer)
/* 3A1C */ or     $a2, $s1, $zero
/* 3A20 */ swc1   $f6, 0x5C($s1)
/* 3A24 */ lwc1   $f8, 0x10($v0)
/* 3A28 */ addiu  $a3, $zero, 0x1
/* 3A2C */ swc1   $f8, 0x60($s1)
/* 3A30 */ sw     $v0, 0x2C($sp)
/* 3A34 */ jalr   $t9
/* 3A38 */ lw     $a1, 0x40($sp)
/* 3A3C */ lw     $v1, 0x2C($sp)
/* 3A40 */ lw     $gp, 0x20($sp)
/* 3A44 */ lwc1   $f16, 0xC($s0)
/* 3A48 */ lwc1   $f4, 0x14($s0)
/* 3A4C */ lwc1   $f10, 0x8($v1)
/* 3A50 */ lwc1   $f18, 0x10($v1)
/* 3A54 */ lw     $t9, GOT_arctan2f($gp)
/* 3A58 */ sub.s  $f0, $f10, $f16
/* 3A5C */ sub.s  $f2, $f18, $f4
/* 3A60 */ neg.s  $f12, $f0
/* 3A64 */ jalr   $t9
/* 3A68 */ neg.s  $f14, $f2
/* 3A6C */ lw     $t0, 0x28($sp)
/* 3A70 */ lw     $v1, 0x2C($sp)
/* 3A74 */ lw     $gp, 0x20($sp)
/* 3A78 */ sh     $v0, 0x1C0($t0)
/* 3A7C */ lwc1   $f6, 0xC($s0)
/* 3A80 */ lwc1   $f8, 0x8($v1)
/* 3A84 */ lwc1   $f10, 0x14($s0)
/* 3A88 */ lwc1   $f16, 0x10($v1)
/* 3A8C */ sub.s  $f0, $f6, $f8
/* 3A90 */ lw     $t9, GOT_sqrtf($gp)
/* 3A94 */ sub.s  $f2, $f10, $f16
/* 3A98 */ mul.s  $f18, $f0, $f0
/* 3A9C */ nop
/* 3AA0 */ mul.s  $f4, $f2, $f2
/* 3AA4 */ jalr   $t9
/* 3AA8 */ add.s  $f12, $f18, $f4
/* 3AAC */ lw     $gp, 0x20($sp)
/* 3AB0 */ swc1   $f0, 0x14($s1)
.L3AB4:
/* 3AB4 */ lw     $ra, 0x24($sp)
/* 3AB8 */ lw     $s0, 0x18($sp)
/* 3ABC */ lw     $s1, 0x1C($sp)
/* 3AC0 */ jr     $ra
/* 3AC4 */ addiu  $sp, $sp, 0x38

# same code as seqprop365_seqCallback: only clears one field of the sequence data
glabel EWTrobotpatrol_seqCallback
/* 3AC8 */ sw     $a0, 0x0($sp)
/* 3ACC */ sw     $a1, 0x4($sp)
/* 3AD0 */ sw     $a3, 0xC($sp)
/* 3AD4 */ sb     $zero, 0x62($a2)
/* 3AD8 */ or     $v0, $zero, $zero
/* 3ADC */ jr     $ra
/* 3AE0 */ nop

# Export: object and function to be told about arrivals and alarms.
# export 7
glabel EWTrobotpatrol_setOwner
/* 3AE4 */ lw     $v0, 0xB8($a0)
/* 3AE8 */ sw     $a1, 0x74($v0)
/* 3AEC */ sw     $a2, 0x78($v0)
/* 3AF0 */ jr     $ra
/* 3AF4 */ nop

# Export: next curve point; the one before is kept.
# export 8
glabel EWTrobotpatrol_setCurvePoint
/* 3AF8 */ lui    $gp, 0x0
/* 3AFC */ ori    $gp, $gp, 0x0
/* 3B00 */ nop
/* 3B04 */ addiu  $sp, $sp, -0x20
/* 3B08 */ sw     $ra, 0x1C($sp)
/* 3B0C */ sw     $gp, 0x18($sp)
/* 3B10 */ or     $a2, $a0, $zero
/* 3B14 */ or     $a3, $a1, $zero
/* 3B18 */ lw     $v0, 0xB8($a2)
/* 3B1C */ lui    $at, 0x447A
/* 3B20 */ mtc1   $at, $f4
/* 3B24 */ lw     $t6, 0x4($v0)
/* 3B28 */ sw     $a3, 0x4($v0)
/* 3B2C */ sb     $zero, 0x1D($v0)
/* 3B30 */ sw     $t6, 0x8($v0)
/* 3B34 */ swc1   $f4, 0x14($v0)
/* 3B38 */ lw     $t9, GOT_bzero($gp)
/* 3B3C */ addiu  $a1, $zero, 0xC
/* 3B40 */ addiu  $a0, $v0, 0xCC
/* 3B44 */ jalr   $t9
/* 3B48 */ nop
/* 3B4C */ lw     $gp, 0x18($sp)
/* 3B50 */ lw     $ra, 0x1C($sp)
/* 3B54 */ addiu  $sp, $sp, 0x20
/* 3B58 */ jr     $ra
/* 3B5C */ nop

# Clears the timer of the electric sparks.
glabel EWTrobotpatrol_resetSparks
/* 3B60 */ sh     $zero, 0x4($a0)
/* 3B64 */ sh     $zero, 0x38($a0)
/* 3B68 */ jr     $ra
/* 3B6C */ nop

# same code as RobotAnimPatrol_startSparks: hit: 8 to 12 trails of sparks from the point of the hit for 400 ticks
glabel EWTrobotpatrol_startSparks
/* 3B70 */ lui    $gp, 0x0
/* 3B74 */ ori    $gp, $gp, 0x0
/* 3B78 */ nop
/* 3B7C */ addiu  $sp, $sp, -0x48
/* 3B80 */ sw     $s0, 0x1C($sp)
/* 3B84 */ mtc1   $zero, $f0
/* 3B88 */ or     $s0, $a1, $zero
/* 3B8C */ sw     $ra, 0x24($sp)
/* 3B90 */ sw     $gp, 0x20($sp)
/* 3B94 */ sw     $a0, 0x48($sp)
/* 3B98 */ sw     $a2, 0x50($sp)
/* 3B9C */ sw     $a3, 0x54($sp)
/* 3BA0 */ lwc1   $f4, 0x50($sp)
/* 3BA4 */ lwc1   $f6, 0x54($sp)
/* 3BA8 */ c.eq.s $f4, $f0
/* 3BAC */ nop
/* 3BB0 */ bc1f   .L3BD8
/* 3BB4 */ nop
/* 3BB8 */ c.eq.s $f6, $f0
/* 3BBC */ lwc1   $f8, 0x58($sp)
/* 3BC0 */ bc1f   .L3BD8
/* 3BC4 */ nop
/* 3BC8 */ c.eq.s $f8, $f0
/* 3BCC */ nop
/* 3BD0 */ bc1t   .L3BF0
/* 3BD4 */ nop
.L3BD8:
/* 3BD8 */ lw     $t9, GOT_guNormalize($gp)
/* 3BDC */ addiu  $a0, $sp, 0x50
/* 3BE0 */ addiu  $a1, $sp, 0x54
/* 3BE4 */ jalr   $t9
/* 3BE8 */ addiu  $a2, $sp, 0x58
/* 3BEC */ lw     $gp, 0x20($sp)
.L3BF0:
/* 3BF0 */ lw     $t9, GOT_mathRnd($gp)
/* 3BF4 */ addiu  $a0, $zero, 0x8
/* 3BF8 */ addiu  $a1, $zero, 0xC
/* 3BFC */ jalr   $t9
/* 3C00 */ nop
/* 3C04 */ lw     $gp, 0x20($sp)
/* 3C08 */ sh     $v0, 0x36($s0)
/* 3C0C */ addiu  $t6, $s0, 0x1E
/* 3C10 */ lw     $t9, GOT_text($gp)
/* 3C14 */ sw     $t6, 0x10($sp)
/* 3C18 */ lw     $a2, 0x58($sp)
/* 3C1C */ addiu  $t9, $t9, %lo(EWTrobotpatrol_anglesFromVector)
/* 3C20 */ lwc1   $f14, 0x54($sp)
/* 3C24 */ lwc1   $f12, 0x50($sp)
/* 3C28 */ jalr   $t9
/* 3C2C */ addiu  $a3, $s0, 0x6
/* 3C30 */ lh     $t7, 0x36($s0)
/* 3C34 */ lw     $gp, 0x20($sp)
/* 3C38 */ addiu  $v1, $zero, 0x1
/* 3C3C */ slti   $at, $t7, 0x2
/* 3C40 */ bnez   $at, .L3C74
/* 3C44 */ addiu  $t1, $zero, 0x190
/* 3C48 */ addiu  $v0, $s0, 0x2
/* 3C4C */ lh     $t8, 0x6($s0)
.L3C50:
/* 3C50 */ addiu  $v1, $v1, 0x1
/* 3C54 */ addiu  $v0, $v0, 0x2
/* 3C58 */ sh     $t8, 0x4($v0)
/* 3C5C */ lh     $t9, 0x1E($s0)
/* 3C60 */ sh     $t9, 0x1C($v0)
/* 3C64 */ lh     $t0, 0x36($s0)
/* 3C68 */ slt    $at, $v1, $t0
/* 3C6C */ bnel   $at, $zero, .L3C50
/* 3C70 */ lh     $t8, 0x6($s0)
.L3C74:
/* 3C74 */ lwc1   $f0, 0x5C($sp)
/* 3C78 */ lh     $t2, 0x38($s0)
/* 3C7C */ addiu  $t4, $zero, 0xFF
/* 3C80 */ sh     $t1, 0x4($s0)
/* 3C84 */ addiu  $t3, $t2, 0x500
/* 3C88 */ sh     $t3, 0x38($s0)
/* 3C8C */ sh     $t4, 0x3A($s0)
/* 3C90 */ swc1   $f0, 0x0($s0)
/* 3C94 */ lwc1   $f10, 0x50($sp)
/* 3C98 */ lwc1   $f18, 0x54($sp)
/* 3C9C */ lwc1   $f6, 0x58($sp)
/* 3CA0 */ mul.s  $f16, $f10, $f0
/* 3CA4 */ lw     $t6, GOT_gDLL_partfx($gp)
/* 3CA8 */ addiu  $t5, $zero, -0x1
/* 3CAC */ mul.s  $f4, $f18, $f0
/* 3CB0 */ lw     $t6, 0x0($t6)
/* 3CB4 */ sw     $t5, 0x10($sp)
/* 3CB8 */ mul.s  $f8, $f6, $f0
/* 3CBC */ swc1   $f16, 0x38($sp)
/* 3CC0 */ sw     $zero, 0x14($sp)
/* 3CC4 */ lw     $a0, 0x48($sp)
/* 3CC8 */ swc1   $f4, 0x3C($sp)
/* 3CCC */ addiu  $a1, $zero, 0x35B
/* 3CD0 */ addiu  $a2, $sp, 0x2C
/* 3CD4 */ swc1   $f8, 0x40($sp)
/* 3CD8 */ lw     $t7, 0x0($t6)
/* 3CDC */ or     $a3, $zero, $zero
/* 3CE0 */ lw     $t9, 0x8($t7)  # gDLL_partfx[1]
/* 3CE4 */ jalr   $t9
/* 3CE8 */ nop
/* 3CEC */ lw     $gp, 0x20($sp)
/* 3CF0 */ lw     $ra, 0x24($sp)
/* 3CF4 */ lw     $s0, 0x1C($sp)
/* 3CF8 */ addiu  $sp, $sp, 0x48
/* 3CFC */ jr     $ra
/* 3D00 */ nop

# Particles 0x35C and 0x35D wandering around the robot while the timer runs.
glabel EWTrobotpatrol_updateSparks
/* 3D04 */ lui    $gp, 0x0
/* 3D08 */ ori    $gp, $gp, 0x0
/* 3D0C */ nop
/* 3D10 */ addiu  $sp, $sp, -0x98
/* 3D14 */ sw     $s4, 0x44($sp)
/* 3D18 */ or     $s4, $a1, $zero
/* 3D1C */ sw     $ra, 0x5C($sp)
/* 3D20 */ sw     $fp, 0x58($sp)
/* 3D24 */ sw     $gp, 0x54($sp)
/* 3D28 */ sw     $s7, 0x50($sp)
/* 3D2C */ sw     $s6, 0x4C($sp)
/* 3D30 */ sw     $s5, 0x48($sp)
/* 3D34 */ sw     $s3, 0x40($sp)
/* 3D38 */ sw     $s2, 0x3C($sp)
/* 3D3C */ sw     $s1, 0x38($sp)
/* 3D40 */ sw     $s0, 0x34($sp)
/* 3D44 */ sdc1   $f24, 0x28($sp)
/* 3D48 */ sdc1   $f22, 0x20($sp)
/* 3D4C */ sdc1   $f20, 0x18($sp)
/* 3D50 */ sw     $a0, 0x98($sp)
/* 3D54 */ lh     $v0, 0x4($s4)
/* 3D58 */ beqz   $v0, .L3FC8
/* 3D5C */ slti   $at, $v0, 0x100
/* 3D60 */ bnez   $at, .L3D70
/* 3D64 */ addiu  $t6, $zero, 0xFF
/* 3D68 */ b      .L3D74
/* 3D6C */ sh     $t6, 0x84($sp)
.L3D70:
/* 3D70 */ sh     $v0, 0x84($sp)
.L3D74:
/* 3D74 */ lh     $v0, 0x3A($s4)
/* 3D78 */ ori    $fp, $zero, 0xFFFF
/* 3D7C */ addiu  $s6, $sp, 0x80
/* 3D80 */ blez   $v0, .L3D90
/* 3D84 */ addiu  $s5, $sp, 0x8C
/* 3D88 */ b      .L3D94
/* 3D8C */ sh     $v0, 0x80($sp)
.L3D90:
/* 3D90 */ sh     $zero, 0x80($sp)
.L3D94:
/* 3D94 */ lw     $v1, GOT_D_8008C950($gp)
/* 3D98 */ lh     $t7, 0x3A($s4)
/* 3D9C */ or     $t0, $zero, $zero
/* 3DA0 */ lbu    $t8, 0x0($v1)
/* 3DA4 */ subu   $t9, $t7, $t8
/* 3DA8 */ sh     $t9, 0x3A($s4)
/* 3DAC */ lbu    $a0, 0x0($v1)
/* 3DB0 */ bgez   $a0, .L3DC0
/* 3DB4 */ sra    $v0, $a0, 1
/* 3DB8 */ addiu  $at, $a0, 0x1
/* 3DBC */ sra    $v0, $at, 1
.L3DC0:
/* 3DC0 */ blez   $v0, .L3FAC
/* 3DC4 */ lui    $at, 0x4440
/* 3DC8 */ mtc1   $at, $f24
/* 3DCC */ lui    $at, 0x44E0
/* 3DD0 */ mtc1   $at, $f22
/* 3DD4 */ lh     $v1, 0x36($s4)
/* 3DD8 */ lw     $s7, GOT_gDLL_partfx($gp)
.L3DDC:
/* 3DDC */ blez   $v1, .L3F9C
/* 3DE0 */ or     $s1, $zero, $zero
/* 3DE4 */ or     $s0, $s4, $zero
/* 3DE8 */ sw     $t0, 0x70($sp)
.L3DEC:
/* 3DEC */ lw     $t9, GOT_text($gp)
/* 3DF0 */ lh     $a0, 0x6($s0)
/* 3DF4 */ lh     $a1, 0x1E($s0)
/* 3DF8 */ addiu  $t9, $t9, %lo(EWTrobotpatrol_anglesToVector)
/* 3DFC */ or     $a2, $s5, $zero
/* 3E00 */ jalr   $t9
/* 3E04 */ lw     $a3, 0x0($s4)
/* 3E08 */ lw     $t2, 0x0($s7)
/* 3E0C */ addiu  $t1, $zero, -0x1
/* 3E10 */ sw     $t1, 0x10($sp)
/* 3E14 */ sw     $zero, 0x14($sp)
/* 3E18 */ lw     $t3, 0x0($t2)
/* 3E1C */ lw     $gp, 0x54($sp)
/* 3E20 */ lw     $a0, 0x98($sp)
/* 3E24 */ lw     $t9, 0x8($t3)  # gDLL_partfx[1]
/* 3E28 */ bgez   $s1, .L3E3C
/* 3E2C */ andi   $a1, $s1, 0x1
/* 3E30 */ beqz   $a1, .L3E3C
/* 3E34 */ nop
/* 3E38 */ addiu  $a1, $a1, -0x2
.L3E3C:
/* 3E3C */ addiu  $a1, $a1, 0x35C
/* 3E40 */ or     $a2, $s6, $zero
/* 3E44 */ jalr   $t9
/* 3E48 */ or     $a3, $zero, $zero
/* 3E4C */ lh     $t4, 0x36($s4)
/* 3E50 */ lh     $t7, 0x38($s4)
/* 3E54 */ lw     $gp, 0x54($sp)
/* 3E58 */ div    $zero, $fp, $t4
/* 3E5C */ mflo   $t5
/* 3E60 */ lw     $t9, GOT_mathSinF($gp)
/* 3E64 */ bnez   $t4, .L3E70
/* 3E68 */ nop
/* 3E6C */ break  7
.L3E70:
/* 3E70 */ addiu  $at, $zero, -0x1
/* 3E74 */ bne    $t4, $at, .L3E88
/* 3E78 */ lui    $at, 0x8000
/* 3E7C */ bne    $fp, $at, .L3E88
/* 3E80 */ nop
/* 3E84 */ break  6
.L3E88:
/* 3E88 */ multu  $t5, $s1
/* 3E8C */ mflo   $t6
/* 3E90 */ addu   $s2, $t6, $t7
/* 3E94 */ sll    $t8, $s2, 16
/* 3E98 */ sra    $t1, $t8, 16
/* 3E9C */ sll    $a0, $t1, 16
/* 3EA0 */ sra    $t2, $a0, 16
/* 3EA4 */ or     $s2, $t1, $zero
/* 3EA8 */ jalr   $t9
/* 3EAC */ or     $a0, $t2, $zero
/* 3EB0 */ lw     $gp, 0x54($sp)
/* 3EB4 */ mov.s  $f20, $f0
/* 3EB8 */ or     $a0, $zero, $zero
/* 3EBC */ lw     $t9, GOT_mathRnd($gp)
/* 3EC0 */ addiu  $a1, $zero, 0x600
/* 3EC4 */ jalr   $t9
/* 3EC8 */ nop
/* 3ECC */ mtc1   $v0, $f4
/* 3ED0 */ mul.s  $f8, $f20, $f22
/* 3ED4 */ lw     $gp, 0x54($sp)
/* 3ED8 */ sll    $a0, $s2, 16
/* 3EDC */ sra    $t5, $a0, 16
/* 3EE0 */ or     $a0, $t5, $zero
/* 3EE4 */ cvt.s.w $f6, $f4
/* 3EE8 */ add.s  $f10, $f6, $f8
/* 3EEC */ sub.s  $f16, $f10, $f24
/* 3EF0 */ trunc.w.s $f18, $f16
/* 3EF4 */ mfc1   $s3, $f18
/* 3EF8 */ nop
/* 3EFC */ sll    $t9, $s3, 16
/* 3F00 */ sra    $s3, $t9, 16
/* 3F04 */ lw     $t9, GOT_mathCosF($gp)
/* 3F08 */ jalr   $t9
/* 3F0C */ nop
/* 3F10 */ lw     $gp, 0x54($sp)
/* 3F14 */ mov.s  $f20, $f0
/* 3F18 */ or     $a0, $zero, $zero
/* 3F1C */ lw     $t9, GOT_mathRnd($gp)
/* 3F20 */ addiu  $a1, $zero, 0x600
/* 3F24 */ jalr   $t9
/* 3F28 */ nop
/* 3F2C */ mtc1   $v0, $f4
/* 3F30 */ mul.s  $f8, $f20, $f22
/* 3F34 */ lh     $t6, 0x6($s0)
/* 3F38 */ lh     $t9, 0x1E($s0)
/* 3F3C */ lw     $gp, 0x54($sp)
/* 3F40 */ addu   $t7, $t6, $s3
/* 3F44 */ sh     $t7, 0x6($s0)
/* 3F48 */ cvt.s.w $f6, $f4
/* 3F4C */ addiu  $s1, $s1, 0x1
/* 3F50 */ addiu  $s0, $s0, 0x2
/* 3F54 */ add.s  $f10, $f6, $f8
/* 3F58 */ sub.s  $f16, $f10, $f24
/* 3F5C */ trunc.w.s $f18, $f16
/* 3F60 */ mfc1   $t3, $f18
/* 3F64 */ nop
/* 3F68 */ addu   $t4, $t9, $t3
/* 3F6C */ sh     $t4, 0x1C($s0)
/* 3F70 */ lh     $v1, 0x36($s4)
/* 3F74 */ slt    $at, $s1, $v1
/* 3F78 */ bnez   $at, .L3DEC
/* 3F7C */ nop
/* 3F80 */ lw     $a0, GOT_D_8008C950($gp)
/* 3F84 */ lw     $t0, 0x70($sp)
/* 3F88 */ lbu    $a0, 0x0($a0)
/* 3F8C */ bgez   $a0, .L3F9C
/* 3F90 */ sra    $v0, $a0, 1
/* 3F94 */ addiu  $at, $a0, 0x1
/* 3F98 */ sra    $v0, $at, 1
.L3F9C:
/* 3F9C */ addiu  $t0, $t0, 0x1
/* 3FA0 */ slt    $at, $t0, $v0
/* 3FA4 */ bnez   $at, .L3DDC
/* 3FA8 */ nop
.L3FAC:
/* 3FAC */ lh     $t5, 0x4($s4)
/* 3FB0 */ subu   $t6, $t5, $a0
/* 3FB4 */ sh     $t6, 0x4($s4)
/* 3FB8 */ lh     $t7, 0x4($s4)
/* 3FBC */ bgezl  $t7, .L3FCC
/* 3FC0 */ lw     $ra, 0x5C($sp)
/* 3FC4 */ sh     $zero, 0x4($s4)
.L3FC8:
/* 3FC8 */ lw     $ra, 0x5C($sp)
.L3FCC:
/* 3FCC */ ldc1   $f20, 0x18($sp)
/* 3FD0 */ ldc1   $f22, 0x20($sp)
/* 3FD4 */ ldc1   $f24, 0x28($sp)
/* 3FD8 */ lw     $s0, 0x34($sp)
/* 3FDC */ lw     $s1, 0x38($sp)
/* 3FE0 */ lw     $s2, 0x3C($sp)
/* 3FE4 */ lw     $s3, 0x40($sp)
/* 3FE8 */ lw     $s4, 0x44($sp)
/* 3FEC */ lw     $s5, 0x48($sp)
/* 3FF0 */ lw     $s6, 0x4C($sp)
/* 3FF4 */ lw     $s7, 0x50($sp)
/* 3FF8 */ lw     $fp, 0x58($sp)
/* 3FFC */ jr     $ra
/* 4000 */ addiu  $sp, $sp, 0x98

# same code as RobotAnimPatrol_anglesFromVector: direction as two angles
glabel EWTrobotpatrol_anglesFromVector
/* 4004 */ lui    $gp, 0x0
/* 4008 */ ori    $gp, $gp, 0x0
/* 400C */ nop
/* 4010 */ addiu  $sp, $sp, -0x28
/* 4014 */ sw     $ra, 0x1C($sp)
/* 4018 */ sw     $gp, 0x18($sp)
/* 401C */ swc1   $f12, 0x28($sp)
/* 4020 */ swc1   $f14, 0x2C($sp)
/* 4024 */ sw     $a2, 0x30($sp)
/* 4028 */ sw     $a3, 0x34($sp)
/* 402C */ lwc1   $f4, 0x28($sp)
/* 4030 */ lwc1   $f8, 0x30($sp)
/* 4034 */ lw     $t9, GOT_sqrtf($gp)
/* 4038 */ mul.s  $f6, $f4, $f4
/* 403C */ nop
/* 4040 */ mul.s  $f10, $f8, $f8
/* 4044 */ jalr   $t9
/* 4048 */ add.s  $f12, $f6, $f10
/* 404C */ lw     $gp, 0x18($sp)
/* 4050 */ swc1   $f0, 0x24($sp)
/* 4054 */ lwc1   $f12, 0x30($sp)
/* 4058 */ lw     $t9, GOT_arctan2f($gp)
/* 405C */ lwc1   $f14, 0x28($sp)
/* 4060 */ jalr   $t9
/* 4064 */ nop
/* 4068 */ lw     $t6, 0x34($sp)
/* 406C */ lw     $gp, 0x18($sp)
/* 4070 */ sh     $v0, 0x0($t6)
/* 4074 */ lw     $t9, GOT_arctan2f($gp)
/* 4078 */ lwc1   $f14, 0x2C($sp)
/* 407C */ lwc1   $f12, 0x24($sp)
/* 4080 */ jalr   $t9
/* 4084 */ nop
/* 4088 */ lw     $t7, 0x38($sp)
/* 408C */ lw     $gp, 0x18($sp)
/* 4090 */ sh     $v0, 0x0($t7)
/* 4094 */ lw     $ra, 0x1C($sp)
/* 4098 */ jr     $ra
/* 409C */ addiu  $sp, $sp, 0x28

# Yaw, pitch and length to a vector, 3 units higher.
glabel EWTrobotpatrol_anglesToVector
/* 40A0 */ lui    $gp, 0x0
/* 40A4 */ ori    $gp, $gp, 0x0
/* 40A8 */ nop
/* 40AC */ addiu  $sp, $sp, -0x28
/* 40B0 */ sw     $ra, 0x1C($sp)
/* 40B4 */ sw     $gp, 0x18($sp)
/* 40B8 */ sw     $a0, 0x28($sp)
/* 40BC */ sw     $a1, 0x2C($sp)
/* 40C0 */ sw     $a2, 0x30($sp)
/* 40C4 */ sw     $a3, 0x34($sp)
/* 40C8 */ lw     $t9, GOT_mathSinF($gp)
/* 40CC */ lh     $a0, 0x2E($sp)
/* 40D0 */ jalr   $t9
/* 40D4 */ nop
/* 40D8 */ lw     $gp, 0x18($sp)
/* 40DC */ swc1   $f0, 0x24($sp)
/* 40E0 */ lh     $a0, 0x2A($sp)
/* 40E4 */ lw     $t9, GOT_mathCosF($gp)
/* 40E8 */ jalr   $t9
/* 40EC */ nop
/* 40F0 */ lwc1   $f4, 0x24($sp)
/* 40F4 */ lwc1   $f8, 0x34($sp)
/* 40F8 */ lw     $t6, 0x30($sp)
/* 40FC */ mul.s  $f6, $f0, $f4
/* 4100 */ lw     $gp, 0x18($sp)
/* 4104 */ mul.s  $f10, $f6, $f8
/* 4108 */ swc1   $f10, 0x0($t6)
/* 410C */ lw     $t9, GOT_mathCosF($gp)
/* 4110 */ lh     $a0, 0x2E($sp)
/* 4114 */ jalr   $t9
/* 4118 */ nop
/* 411C */ lwc1   $f16, 0x34($sp)
/* 4120 */ lui    $at, 0x4040
/* 4124 */ mtc1   $at, $f4
/* 4128 */ mul.s  $f18, $f0, $f16
/* 412C */ lw     $t7, 0x30($sp)
/* 4130 */ lw     $gp, 0x18($sp)
/* 4134 */ add.s  $f6, $f18, $f4
/* 4138 */ swc1   $f6, 0x4($t7)
/* 413C */ lw     $t9, GOT_mathSinF($gp)
/* 4140 */ lh     $a0, 0x2E($sp)
/* 4144 */ jalr   $t9
/* 4148 */ nop
/* 414C */ lw     $gp, 0x18($sp)
/* 4150 */ swc1   $f0, 0x24($sp)
/* 4154 */ lh     $a0, 0x2A($sp)
/* 4158 */ lw     $t9, GOT_mathSinF($gp)
/* 415C */ jalr   $t9
/* 4160 */ nop
/* 4164 */ lwc1   $f8, 0x24($sp)
/* 4168 */ lwc1   $f16, 0x34($sp)
/* 416C */ lw     $t8, 0x30($sp)
/* 4170 */ mul.s  $f10, $f0, $f8
/* 4174 */ lw     $gp, 0x18($sp)
/* 4178 */ mul.s  $f18, $f10, $f16
/* 417C */ swc1   $f18, 0x8($t8)
/* 4180 */ lw     $ra, 0x1C($sp)
/* 4184 */ jr     $ra
/* 4188 */ addiu  $sp, $sp, 0x28
/* 418C */ nop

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
