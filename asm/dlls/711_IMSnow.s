# DLL 711 (id 0x81F6): IMSnow (objects: IMSnowBike, IMSnowClawBike, IMSnowClawBike2)
# text 0x47A0, rodata 0xC0, data 0xC0, bss 0x30
.include "dll.inc"

dll_header 21, 1, 1
dll_ctor   IMSnow_ctor
dll_dtor   IMSnow_dtor
dll_export IMSnow_setup  # 0
dll_export IMSnow_control  # 1
dll_export IMSnow_update  # 2
dll_export IMSnow_print  # 3
dll_export IMSnow_free  # 4
dll_export IMSnow_getModelFlags  # 5
dll_export IMSnow_getStateSize  # 6
dll_export IMSnow_tryMount  # 7
dll_export IMSnow_getMountSide  # 8
dll_export IMSnow_getSeatPos  # 9
dll_export IMSnow_checkDismount  # 10
dll_export IMSnow_getDismountSide  # 11
dll_export IMSnow_getCameraFocus  # 12
dll_export IMSnow_getRideState  # 13
dll_export IMSnow_setRideState  # 14
dll_export IMSnow_getSteerLean  # 15
dll_export IMSnow_getRiderAnimSpeed  # 16
dll_export IMSnow_getRacePlace  # 17
dll_export IMSnow_placeOnTrackStart  # 18
dll_export IMSnow_emptyExport19  # 19
dll_export IMSnow_emptyExport20  # 20
dll_header_end

dll_got
got_import bzero, 0x10
got_import dllLoad, 0x14
got_import gDLL_objcollide, 0x18
got_import objSetAnim, 0x1C
got_import objAddObjectType, 0x20
got_import texLoad, 0x24
got_import bitTableGet, 0x28
got_import objMoverReset, 0x2C
got_import objGetPlayer, 0x30
got_import vec3fDistance, 0x34
got_import mtxfTransformPoint, 0x38
got_import gDLL_amsfx, 0x3C
got_import dllFree, 0x40
got_func   IMSnow_placeOnTrackStart, 0x44
got_import gDLL_race, 0x48
got_import trackFindBlock, 0x4C
got_import D_8008C958, 0x50
got_import arctan2f, 0x54
got_import hitTrackHeightNearest, 0x58
got_import D_8008C950, 0x5C
got_import mtxfFromInverseTransform, 0x60
got_import D_8008C960, 0x64
got_import gDLL_expgfx, 0x68
got_import objDrawModel, 0x6C
got_import objGetAttachPoint, 0x70
got_import objFreeObjectType, 0x74
got_import texFreeTexture, 0x78
got_import joyGetPressed, 0x7C
got_import bitTableSet, 0x80
got_import sqrtf, 0x84
got_import trackFindRecord, 0x88
got_import dlSetPrimColour, 0x8C
got_import gDLL_partfx, 0x90
got_import mathRnd, 0x94
got_import mtxfFromTransform, 0x98
got_import objMove, 0x9C
got_import mathSinF, 0xA0
got_import mathCosF, 0xA4
got_import joyGetStickXAt, 0xA8
got_import joyGetStickYAt, 0xAC
got_import objGetHit, 0xB0
got_import hitLinesMove, 0xB4
got_import bcopy, 0xB8
dll_gp_relocs
    .word IMSnow_setup
    .word IMSnow_control
    .word IMSnow_update
    .word IMSnow_print
    .word IMSnow_free
    .word IMSnow_checkDismount
    .word IMSnow_setRideState
    .word IMSnow_getSteerLean
    .word IMSnow_getRiderAnimSpeed
    .word IMSnow_placeOnTrackStart
    .word IMSnow_driveFx
    .word IMSnow_initDriveValues
    .word IMSnow_movePlayerBike
    .word IMSnow_moveRivalBike
    .word IMSnow_readStick
    .word IMSnow_buildMatrix
    .word IMSnow_checkHits
    .word IMSnow_seqCallback
    .word IMSnow_collideWalls
    .word IMSnow_steerAlongTrack
    .word IMSnow_resetCollision
    .word IMSnow_updateSounds
dll_data_relocs
dll_got_end

dll_text

glabel IMSnow_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel IMSnow_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel IMSnow_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x50
/* 0028 */ sw     $s1, 0x24($sp)
/* 002C */ or     $s1, $a0, $zero
/* 0030 */ sw     $ra, 0x2C($sp)
/* 0034 */ sw     $gp, 0x28($sp)
/* 0038 */ sw     $s0, 0x20($sp)
/* 003C */ sw     $a1, 0x54($sp)
/* 0040 */ sw     $a2, 0x58($sp)
/* 0044 */ lw     $t7, GOT_data($gp)
/* 0048 */ lw     $t9, GOT_bzero($gp)
/* 004C */ lw     $s0, 0xB8($s1)
/* 0050 */ lw     $t6, 0x4C($s1)
/* 0054 */ lw     $t7, %lo(data_AC)($t7)
/* 0058 */ addiu  $a1, $zero, 0x3E4
/* 005C */ or     $a0, $s0, $zero
/* 0060 */ sw     $t6, 0x48($sp)
/* 0064 */ jalr   $t9
/* 0068 */ sw     $t7, 0x3C($sp)
/* 006C */ lw     $t8, 0x54($sp)
/* 0070 */ lw     $gp, 0x28($sp)
/* 0074 */ addiu  $a0, $zero, 0x1002
/* 0078 */ lbu    $t0, 0x18($t8)
/* 007C */ sw     $zero, 0x2F4($s0)
/* 0080 */ sw     $zero, 0x2F8($s0)
/* 0084 */ sll    $t1, $t0, 8
/* 0088 */ sh     $t1, 0x3CC($s0)
/* 008C */ lw     $t9, GOT_dllLoad($gp)
/* 0090 */ addiu  $a1, $zero, 0x1
/* 0094 */ jalr   $t9
/* 0098 */ nop
/* 009C */ lw     $gp, 0x28($sp)
/* 00A0 */ addiu  $a0, $s0, 0x4C
/* 00A4 */ lui    $a2, 0x4
/* 00A8 */ lw     $at, GOT_data($gp)
/* 00AC */ lw     $t3, GOT_text($gp)
/* 00B0 */ lw     $t4, GOT_gDLL_objcollide($gp)
/* 00B4 */ sw     $v0, %lo(data_A8)($at)
/* 00B8 */ lh     $t2, 0x3CC($s0)
/* 00BC */ addiu  $t3, $t3, %lo(IMSnow_seqCallback)
/* 00C0 */ sw     $t3, 0xBC($s1)
/* 00C4 */ sh     $t2, 0x0($s1)
/* 00C8 */ lw     $t4, 0x0($t4)
/* 00CC */ sw     $a0, 0x34($sp)
/* 00D0 */ ori    $a2, $a2, 0x7
/* 00D4 */ lw     $t5, 0x0($t4)
/* 00D8 */ or     $a1, $zero, $zero
/* 00DC */ addiu  $a3, $zero, 0x1
/* 00E0 */ lw     $t9, 0x4($t5)  # gDLL_objcollide[0]
/* 00E4 */ jalr   $t9
/* 00E8 */ nop
/* 00EC */ lw     $gp, 0x28($sp)
/* 00F0 */ addiu  $t6, $sp, 0x3C
/* 00F4 */ sw     $t6, 0x10($sp)
/* 00F8 */ lw     $t7, GOT_gDLL_objcollide($gp)
/* 00FC */ lw     $a2, GOT_data($gp)
/* 0100 */ lw     $a3, GOT_data($gp)
/* 0104 */ lw     $t7, 0x0($t7)
/* 0108 */ lw     $a0, 0x34($sp)
/* 010C */ addiu  $a1, $zero, 0x4
/* 0110 */ lw     $t8, 0x0($t7)
/* 0114 */ addiu  $a2, $a2, %lo(data_0)
/* 0118 */ addiu  $a3, $a3, %lo(data_30)
/* 011C */ lw     $t9, 0xC($t8)  # gDLL_objcollide[2]
/* 0120 */ jalr   $t9
/* 0124 */ nop
/* 0128 */ lw     $t0, 0x54($sp)
/* 012C */ lw     $gp, 0x28($sp)
/* 0130 */ lbu    $t1, 0x19($t0)
/* 0134 */ beqz   $t1, .L144
/* 0138 */ addiu  $t2, $zero, 0x3
/* 013C */ b      .L14C
/* 0140 */ sb     $t2, 0x3DC($s0)
.L144:
/* 0144 */ addiu  $t3, $zero, 0x5
/* 0148 */ sb     $t3, 0x3DC($s0)
.L14C:
/* 014C */ lw     $t9, GOT_text($gp)
/* 0150 */ or     $a0, $s1, $zero
/* 0154 */ or     $a1, $s0, $zero
/* 0158 */ addiu  $t9, $t9, %lo(IMSnow_resetCollision)
/* 015C */ jalr   $t9
/* 0160 */ nop
/* 0164 */ lw     $gp, 0x28($sp)
/* 0168 */ or     $a0, $s1, $zero
/* 016C */ addiu  $a1, $s0, 0x2AC
/* 0170 */ lw     $t9, GOT_text($gp)
/* 0174 */ addiu  $t9, $t9, %lo(IMSnow_initDriveValues)
/* 0178 */ jalr   $t9
/* 017C */ nop
/* 0180 */ lw     $gp, 0x28($sp)
/* 0184 */ or     $a0, $s1, $zero
/* 0188 */ or     $a1, $zero, $zero
/* 018C */ lw     $t9, GOT_objSetAnim($gp)
/* 0190 */ addiu  $a2, $zero, 0x0
/* 0194 */ or     $a3, $zero, $zero
/* 0198 */ jalr   $t9
/* 019C */ nop
/* 01A0 */ lw     $v1, 0x64($s1)
/* 01A4 */ lw     $gp, 0x28($sp)
/* 01A8 */ addiu  $v0, $zero, -0x1
/* 01AC */ beql   $v1, $zero, .L1C4
/* 01B0 */ lw     $v1, 0x54($sp)
/* 01B4 */ lw     $t4, 0x30($v1)
/* 01B8 */ ori    $t5, $t4, 0x4A10
/* 01BC */ sw     $t5, 0x30($v1)
/* 01C0 */ lw     $v1, 0x54($sp)
.L1C4:
/* 01C4 */ lbu    $t6, 0x19($v1)
/* 01C8 */ beql   $t6, $zero, .L1E0
/* 01CC */ sw     $v0, 0x28($s0)
/* 01D0 */ lbu    $t7, 0x3DD($s0)
/* 01D4 */ ori    $t8, $t7, 0x20
/* 01D8 */ sb     $t8, 0x3DD($s0)
/* 01DC */ sw     $v0, 0x28($s0)
.L1E0:
/* 01E0 */ sw     $v0, 0x2C($s0)
/* 01E4 */ sw     $v0, 0x30($s0)
/* 01E8 */ lbu    $t9, 0x1C($v1)
/* 01EC */ or     $a0, $s1, $zero
/* 01F0 */ addiu  $a1, $zero, 0xB
/* 01F4 */ sb     $t9, 0x48($s0)
/* 01F8 */ lbu    $t0, 0x1D($v1)
/* 01FC */ sb     $t0, 0x49($s0)
/* 0200 */ lwc1   $f4, 0xC($s1)
/* 0204 */ swc1   $f4, 0xC($s0)
/* 0208 */ lwc1   $f6, 0x10($s1)
/* 020C */ swc1   $f6, 0x10($s0)
/* 0210 */ lwc1   $f8, 0x14($s1)
/* 0214 */ swc1   $f8, 0x14($s0)
/* 0218 */ lw     $t9, GOT_objAddObjectType($gp)
/* 021C */ jalr   $t9
/* 0220 */ nop
/* 0224 */ lw     $gp, 0x28($sp)
/* 0228 */ addiu  $a0, $zero, 0x89
/* 022C */ lw     $t9, GOT_texLoad($gp)
/* 0230 */ jalr   $t9
/* 0234 */ nop
/* 0238 */ lw     $gp, 0x28($sp)
/* 023C */ addiu  $a0, $zero, 0x3C
/* 0240 */ lw     $t9, GOT_texLoad($gp)
/* 0244 */ lw     $at, GOT_bss($gp)
/* 0248 */ jalr   $t9
/* 024C */ sw     $v0, %lo(bss_0)($at)
/* 0250 */ lw     $gp, 0x28($sp)
/* 0254 */ lw     $t1, 0x48($sp)
/* 0258 */ lw     $at, GOT_bss($gp)
/* 025C */ lw     $t9, GOT_bitTableGet($gp)
/* 0260 */ sw     $v0, %lo(bss_4)($at)
/* 0264 */ jalr   $t9
/* 0268 */ lh     $a0, 0x1E($t1)
/* 026C */ beqz   $v0, .L27C
/* 0270 */ lw     $gp, 0x28($sp)
/* 0274 */ b      .L280
/* 0278 */ addiu  $v0, $zero, 0x1
.L27C:
/* 027C */ or     $v0, $zero, $zero
.L280:
/* 0280 */ lbu    $t2, 0x3DD($s0)
/* 0284 */ or     $t3, $t2, $v0
/* 0288 */ sb     $t3, 0x3DD($s0)
/* 028C */ lw     $ra, 0x2C($sp)
/* 0290 */ lw     $s0, 0x20($sp)
/* 0294 */ lw     $s1, 0x24($sp)
/* 0298 */ jr     $ra
/* 029C */ addiu  $sp, $sp, 0x50

# export 1
glabel IMSnow_control
/* 02A0 */ lui    $gp, 0x0
/* 02A4 */ ori    $gp, $gp, 0x0
/* 02A8 */ nop
/* 02AC */ addiu  $sp, $sp, -0xC8
/* 02B0 */ sw     $s2, 0x2C($sp)
/* 02B4 */ or     $s2, $a0, $zero
/* 02B8 */ sw     $ra, 0x34($sp)
/* 02BC */ sw     $gp, 0x30($sp)
/* 02C0 */ sw     $s1, 0x28($sp)
/* 02C4 */ sw     $s0, 0x24($sp)
/* 02C8 */ mtc1   $zero, $f4
/* 02CC */ lw     $s1, 0xB8($s2)
/* 02D0 */ lw     $s0, 0x4C($s2)
/* 02D4 */ swc1   $f4, 0xB8($sp)
/* 02D8 */ lbu    $t6, 0x3DD($s1)
/* 02DC */ andi   $t7, $t6, 0x1
/* 02E0 */ bnel   $t7, $zero, .LF20
/* 02E4 */ lw     $ra, 0x34($sp)
/* 02E8 */ lw     $t9, GOT_bitTableGet($gp)
/* 02EC */ lh     $a0, 0x1E($s0)
/* 02F0 */ jalr   $t9
/* 02F4 */ nop
/* 02F8 */ beqz   $v0, .L310
/* 02FC */ lw     $gp, 0x30($sp)
/* 0300 */ lbu    $t8, 0x3DD($s1)
/* 0304 */ ori    $t9, $t8, 0x1
/* 0308 */ b      .LF1C
/* 030C */ sb     $t9, 0x3DD($s1)
.L310:
/* 0310 */ lw     $t1, 0x58($s2)
/* 0314 */ beqz   $t1, .L390
/* 0318 */ nop
/* 031C */ lb     $t2, 0x3DE($s1)
/* 0320 */ bnel   $t2, $zero, .L36C
/* 0324 */ lw     $v0, 0x54($s2)
/* 0328 */ lw     $v0, 0x54($s2)
/* 032C */ addiu  $at, $zero, 0x8
/* 0330 */ addiu  $t4, $zero, 0x2
/* 0334 */ lbu    $t3, 0x5A($v0)
/* 0338 */ beq    $t3, $at, .L390
/* 033C */ nop
/* 0340 */ sb     $t4, 0x9F($v0)
/* 0344 */ lw     $t6, 0x54($s2)
/* 0348 */ addiu  $t5, $zero, 0x8
/* 034C */ or     $a0, $s2, $zero
/* 0350 */ sb     $t5, 0x5A($t6)
/* 0354 */ lw     $t9, GOT_objMoverReset($gp)
/* 0358 */ jalr   $t9
/* 035C */ nop
/* 0360 */ b      .LF1C
/* 0364 */ lw     $gp, 0x30($sp)
/* 0368 */ lw     $v0, 0x54($s2)
.L36C:
/* 036C */ addiu  $at, $zero, 0x1
/* 0370 */ addiu  $v1, $zero, 0x1
/* 0374 */ lbu    $t7, 0x5A($v0)
/* 0378 */ beq    $t7, $at, .L390
/* 037C */ nop
/* 0380 */ sb     $v1, 0x9E($v0)
/* 0384 */ lw     $t8, 0x54($s2)
/* 0388 */ b      .LF1C
/* 038C */ sb     $v1, 0x5A($t8)
.L390:
/* 0390 */ lw     $t9, GOT_objGetPlayer($gp)
/* 0394 */ jalr   $t9
/* 0398 */ nop
/* 039C */ sw     $v0, 0xBC($sp)
/* 03A0 */ lbu    $t9, 0xAF($s2)
/* 03A4 */ lwc1   $f6, 0xC($s2)
/* 03A8 */ lw     $gp, 0x30($sp)
/* 03AC */ ori    $t1, $t9, 0x8
/* 03B0 */ sb     $t1, 0xAF($s2)
/* 03B4 */ swc1   $f6, 0x39C($s1)
/* 03B8 */ lwc1   $f8, 0x10($s2)
/* 03BC */ lbu    $v1, 0x3DD($s1)
/* 03C0 */ swc1   $f8, 0x3A0($s1)
/* 03C4 */ lwc1   $f10, 0x14($s2)
/* 03C8 */ andi   $t2, $v1, 0x10
/* 03CC */ beqz   $t2, .L440
/* 03D0 */ swc1   $f10, 0x3A4($s1)
/* 03D4 */ andi   $t4, $v1, 0xFFEF
/* 03D8 */ andi   $t5, $t4, 0x20
/* 03DC */ bnez   $t5, .L440
/* 03E0 */ sb     $t4, 0x3DD($s1)
/* 03E4 */ mtc1   $zero, $f0
/* 03E8 */ lui    $at, 0xC000
/* 03EC */ mtc1   $at, $f16
/* 03F0 */ addiu  $v0, $s1, 0x2AC
/* 03F4 */ swc1   $f0, 0xC($v0)
/* 03F8 */ swc1   $f0, 0x10($v0)
/* 03FC */ swc1   $f16, 0x14($v0)
/* 0400 */ sh     $zero, 0x3C8($s1)
/* 0404 */ sh     $zero, 0x3CA($s1)
/* 0408 */ sb     $zero, 0x3E0($s1)
/* 040C */ sh     $zero, 0x3D2($s1)
/* 0410 */ lh     $t6, 0x0($s2)
/* 0414 */ lw     $t9, GOT_text($gp)
/* 0418 */ or     $a0, $s2, $zero
/* 041C */ sh     $t6, 0x3CC($s1)
/* 0420 */ lh     $t7, 0x2($s2)
/* 0424 */ addiu  $t9, $t9, %lo(IMSnow_resetCollision)
/* 0428 */ or     $a1, $s1, $zero
/* 042C */ sh     $t7, 0x3CE($s1)
/* 0430 */ lh     $t8, 0x4($s2)
/* 0434 */ jalr   $t9
/* 0438 */ sh     $t8, 0x3D0($s1)
/* 043C */ lw     $gp, 0x30($sp)
.L440:
/* 0440 */ lb     $v0, 0x3DE($s1)
/* 0444 */ addiu  $at, $zero, 0x1
/* 0448 */ beql   $v0, $zero, .L46C
/* 044C */ lbu    $t9, 0x3DD($s1)
/* 0450 */ beq    $v0, $at, .LF1C
/* 0454 */ addiu  $at, $zero, 0x2
/* 0458 */ beql   $v0, $at, .L71C
/* 045C */ lbu    $t3, 0x3DD($s1)
/* 0460 */ b      .LF20
/* 0464 */ lw     $ra, 0x34($sp)
/* 0468 */ lbu    $t9, 0x3DD($s1)
.L46C:
/* 046C */ andi   $t1, $t9, 0x20
/* 0470 */ bnel   $t1, $zero, .L658
/* 0474 */ lw     $a0, 0x3B8($s1)
/* 0478 */ lw     $t2, 0x54($s2)
/* 047C */ addiu  $v0, $zero, -0x1
/* 0480 */ sb     $zero, 0x5B($t2)
/* 0484 */ lw     $t3, 0x54($s2)
/* 0488 */ sb     $zero, 0x5C($t3)
/* 048C */ sb     $zero, 0x3DB($s1)
/* 0490 */ lh     $a0, 0x1A($s0)
/* 0494 */ beql   $v0, $a0, .L4B4
/* 0498 */ lbu    $t4, 0xAF($s2)
/* 049C */ lw     $t9, GOT_bitTableGet($gp)
/* 04A0 */ jalr   $t9
/* 04A4 */ nop
/* 04A8 */ beqz   $v0, .L4C0
/* 04AC */ lw     $gp, 0x30($sp)
/* 04B0 */ lbu    $t4, 0xAF($s2)
.L4B4:
/* 04B4 */ andi   $t5, $t4, 0xFFEF
/* 04B8 */ b      .L4CC
/* 04BC */ sb     $t5, 0xAF($s2)
.L4C0:
/* 04C0 */ lbu    $t6, 0xAF($s2)
/* 04C4 */ ori    $t7, $t6, 0x10
/* 04C8 */ sb     $t7, 0xAF($s2)
.L4CC:
/* 04CC */ lw     $t8, 0xBC($sp)
/* 04D0 */ beql   $t8, $zero, .L658
/* 04D4 */ lw     $a0, 0x3B8($s1)
/* 04D8 */ lw     $t9, GOT_vec3fDistance($gp)
/* 04DC */ addiu  $a0, $t8, 0x18
/* 04E0 */ addiu  $a1, $s2, 0x18
/* 04E4 */ jalr   $t9
/* 04E8 */ nop
/* 04EC */ lui    $at, 0x4248
/* 04F0 */ mtc1   $at, $f18
/* 04F4 */ lw     $gp, 0x30($sp)
/* 04F8 */ or     $a0, $s2, $zero
/* 04FC */ c.lt.s $f0, $f18
/* 0500 */ or     $a1, $s1, $zero
/* 0504 */ addiu  $a2, $sp, 0x78
/* 0508 */ bc1fl  .L658
/* 050C */ lw     $a0, 0x3B8($s1)
/* 0510 */ addiu  $t9, $zero, 0x1
/* 0514 */ sw     $t9, 0x10($sp)
/* 0518 */ lw     $t9, GOT_text($gp)
/* 051C */ addiu  $t1, $zero, 0x1
/* 0520 */ sw     $t1, 0x14($sp)
/* 0524 */ addiu  $t9, $t9, %lo(IMSnow_buildMatrix)
/* 0528 */ jalr   $t9
/* 052C */ or     $a3, $zero, $zero
/* 0530 */ lw     $gp, 0x30($sp)
/* 0534 */ addiu  $t2, $sp, 0x74
/* 0538 */ addiu  $t3, $sp, 0x70
/* 053C */ lw     $s0, GOT_data($gp)
/* 0540 */ lw     $t9, GOT_mtxfTransformPoint($gp)
/* 0544 */ addiu  $t4, $sp, 0x6C
/* 0548 */ addiu  $s0, $s0, %lo(data_90)
/* 054C */ lw     $a1, 0x0($s0)
/* 0550 */ lw     $a2, 0x4($s0)
/* 0554 */ lw     $a3, 0x8($s0)
/* 0558 */ sw     $t4, 0x18($sp)
/* 055C */ sw     $t3, 0x14($sp)
/* 0560 */ sw     $t2, 0x10($sp)
/* 0564 */ jalr   $t9
/* 0568 */ addiu  $a0, $sp, 0x78
/* 056C */ lw     $v0, 0xBC($sp)
/* 0570 */ lwc1   $f6, 0x74($sp)
/* 0574 */ lwc1   $f10, 0x6C($sp)
/* 0578 */ lwc1   $f4, 0xC($v0)
/* 057C */ lwc1   $f8, 0x14($v0)
/* 0580 */ lui    $at, 0x42C8
/* 0584 */ sub.s  $f0, $f4, $f6
/* 0588 */ mtc1   $at, $f6
/* 058C */ lw     $gp, 0x30($sp)
/* 0590 */ sub.s  $f2, $f8, $f10
/* 0594 */ mul.s  $f16, $f0, $f0
/* 0598 */ addiu  $a0, $sp, 0x78
/* 059C */ addiu  $t8, $sp, 0x74
/* 05A0 */ mul.s  $f18, $f2, $f2
/* 05A4 */ addiu  $t1, $sp, 0x6C
/* 05A8 */ add.s  $f4, $f16, $f18
/* 05AC */ c.lt.s $f4, $f6
/* 05B0 */ nop
/* 05B4 */ bc1fl  .L5D8
/* 05B8 */ addiu  $t9, $sp, 0x70
/* 05BC */ lbu    $t5, 0xAF($s2)
/* 05C0 */ addiu  $t7, $zero, 0x2
/* 05C4 */ andi   $t6, $t5, 0xFFF7
/* 05C8 */ sb     $t6, 0xAF($s2)
/* 05CC */ b      .L654
/* 05D0 */ sb     $t7, 0x3DB($s1)
/* 05D4 */ addiu  $t9, $sp, 0x70
.L5D8:
/* 05D8 */ sw     $t9, 0x14($sp)
/* 05DC */ lw     $t9, GOT_mtxfTransformPoint($gp)
/* 05E0 */ lw     $a1, 0xC($s0)
/* 05E4 */ lw     $a2, 0x10($s0)
/* 05E8 */ lw     $a3, 0x14($s0)
/* 05EC */ sw     $t8, 0x10($sp)
/* 05F0 */ jalr   $t9
/* 05F4 */ sw     $t1, 0x18($sp)
/* 05F8 */ lw     $t2, 0xBC($sp)
/* 05FC */ lwc1   $f10, 0x74($sp)
/* 0600 */ lwc1   $f18, 0x6C($sp)
/* 0604 */ lwc1   $f8, 0xC($t2)
/* 0608 */ lwc1   $f16, 0x14($t2)
/* 060C */ lui    $at, 0x42C8
/* 0610 */ sub.s  $f0, $f8, $f10
/* 0614 */ mtc1   $at, $f10
/* 0618 */ lw     $gp, 0x30($sp)
/* 061C */ sub.s  $f2, $f16, $f18
/* 0620 */ mul.s  $f4, $f0, $f0
/* 0624 */ nop
/* 0628 */ mul.s  $f6, $f2, $f2
/* 062C */ add.s  $f8, $f4, $f6
/* 0630 */ c.lt.s $f8, $f10
/* 0634 */ nop
/* 0638 */ bc1f   .L654
/* 063C */ nop
/* 0640 */ lbu    $t3, 0xAF($s2)
/* 0644 */ addiu  $v1, $zero, 0x1
/* 0648 */ andi   $t4, $t3, 0xFFF7
/* 064C */ sb     $t4, 0xAF($s2)
/* 0650 */ sb     $v1, 0x3DB($s1)
.L654:
/* 0654 */ lw     $a0, 0x3B8($s1)
.L658:
/* 0658 */ beql   $a0, $zero, .L684
/* 065C */ lw     $a0, 0x3BC($s1)
/* 0660 */ lw     $s0, GOT_gDLL_amsfx($gp)
/* 0664 */ lw     $t5, 0x0($s0)
/* 0668 */ lw     $t6, 0x0($t5)
/* 066C */ lw     $t9, 0x1C($t6)  # gDLL_amsfx[6]
/* 0670 */ jalr   $t9
/* 0674 */ nop
/* 0678 */ lw     $gp, 0x30($sp)
/* 067C */ sw     $zero, 0x3B8($s1)
/* 0680 */ lw     $a0, 0x3BC($s1)
.L684:
/* 0684 */ lw     $s0, GOT_gDLL_amsfx($gp)
/* 0688 */ beql   $a0, $zero, .L6B0
/* 068C */ lw     $a0, 0x3C0($s1)
/* 0690 */ lw     $t7, 0x0($s0)
/* 0694 */ lw     $t8, 0x0($t7)
/* 0698 */ lw     $t9, 0x1C($t8)  # gDLL_amsfx[6]
/* 069C */ jalr   $t9
/* 06A0 */ nop
/* 06A4 */ lw     $gp, 0x30($sp)
/* 06A8 */ sw     $zero, 0x3BC($s1)
/* 06AC */ lw     $a0, 0x3C0($s1)
.L6B0:
/* 06B0 */ beql   $a0, $zero, .L6D8
/* 06B4 */ lw     $a0, 0x2F4($s1)
/* 06B8 */ lw     $t1, 0x0($s0)
/* 06BC */ lw     $t2, 0x0($t1)
/* 06C0 */ lw     $t9, 0x1C($t2)  # gDLL_amsfx[6]
/* 06C4 */ jalr   $t9
/* 06C8 */ nop
/* 06CC */ lw     $gp, 0x30($sp)
/* 06D0 */ sw     $zero, 0x3C0($s1)
/* 06D4 */ lw     $a0, 0x2F4($s1)
.L6D8:
/* 06D8 */ beql   $a0, $zero, .L6F8
/* 06DC */ lw     $a0, 0x2F8($s1)
/* 06E0 */ lw     $t9, GOT_dllFree($gp)
/* 06E4 */ jalr   $t9
/* 06E8 */ nop
/* 06EC */ lw     $gp, 0x30($sp)
/* 06F0 */ sw     $zero, 0x2F4($s1)
/* 06F4 */ lw     $a0, 0x2F8($s1)
.L6F8:
/* 06F8 */ beql   $a0, $zero, .LF20
/* 06FC */ lw     $ra, 0x34($sp)
/* 0700 */ lw     $t9, GOT_dllFree($gp)
/* 0704 */ jalr   $t9
/* 0708 */ nop
/* 070C */ lw     $gp, 0x30($sp)
/* 0710 */ b      .LF1C
/* 0714 */ sw     $zero, 0x2F8($s1)
/* 0718 */ lbu    $t3, 0x3DD($s1)
.L71C:
/* 071C */ addiu  $v0, $zero, -0x1
/* 0720 */ andi   $t4, $t3, 0x8
/* 0724 */ bnez   $t4, .L7F4
/* 0728 */ nop
/* 072C */ sw     $v0, 0x28($s1)
/* 0730 */ sw     $v0, 0x2C($s1)
/* 0734 */ sw     $v0, 0x30($s1)
/* 0738 */ sw     $zero, 0x34($s1)
/* 073C */ lw     $t9, GOT_bitTableGet($gp)
/* 0740 */ addiu  $a0, $zero, 0x3A2
/* 0744 */ jalr   $t9
/* 0748 */ nop
/* 074C */ beqz   $v0, .L764
/* 0750 */ lw     $gp, 0x30($sp)
/* 0754 */ lbu    $t5, 0x3DD($s1)
/* 0758 */ ori    $t6, $t5, 0x8
/* 075C */ b      .L770
/* 0760 */ sb     $t6, 0x3DD($s1)
.L764:
/* 0764 */ lbu    $t7, 0x3DD($s1)
/* 0768 */ andi   $t8, $t7, 0xFFF7
/* 076C */ sb     $t8, 0x3DD($s1)
.L770:
/* 0770 */ lbu    $v1, 0x3DD($s1)
/* 0774 */ andi   $t1, $v1, 0x8
/* 0778 */ beqz   $t1, .L818
/* 077C */ andi   $t2, $v1, 0x20
/* 0780 */ beqz   $t2, .L7A4
/* 0784 */ nop
/* 0788 */ lw     $t9, GOT_IMSnow_placeOnTrackStart($gp)
/* 078C */ or     $a0, $s2, $zero
/* 0790 */ jalr   $t9
/* 0794 */ nop
/* 0798 */ lw     $gp, 0x30($sp)
/* 079C */ b      .L7D0
/* 07A0 */ addiu  $s0, $s1, 0x18
.L7A4:
/* 07A4 */ lw     $t9, GOT_gDLL_race($gp)
/* 07A8 */ addiu  $s0, $s1, 0x18
/* 07AC */ or     $a1, $s0, $zero
/* 07B0 */ lw     $t9, 0x0($t9)
/* 07B4 */ or     $a0, $s2, $zero
/* 07B8 */ or     $a2, $zero, $zero
/* 07BC */ lw     $t3, 0x0($t9)
/* 07C0 */ lw     $t9, 0x10($t3)  # gDLL_race[3]
/* 07C4 */ jalr   $t9
/* 07C8 */ nop
/* 07CC */ lw     $gp, 0x30($sp)
.L7D0:
/* 07D0 */ lw     $t4, GOT_gDLL_race($gp)
/* 07D4 */ or     $a0, $s0, $zero
/* 07D8 */ lw     $t4, 0x0($t4)
/* 07DC */ lw     $t5, 0x0($t4)
/* 07E0 */ lw     $t9, 0x28($t5)  # gDLL_race[9]
/* 07E4 */ jalr   $t9
/* 07E8 */ nop
/* 07EC */ b      .L818
/* 07F0 */ lw     $gp, 0x30($sp)
.L7F4:
/* 07F4 */ lw     $t9, GOT_bitTableGet($gp)
/* 07F8 */ addiu  $a0, $zero, 0x3A3
/* 07FC */ jalr   $t9
/* 0800 */ nop
/* 0804 */ beqz   $v0, .L818
/* 0808 */ lw     $gp, 0x30($sp)
/* 080C */ lbu    $t6, 0x3DD($s1)
/* 0810 */ andi   $t7, $t6, 0xFFF7
/* 0814 */ sb     $t7, 0x3DD($s1)
.L818:
/* 0818 */ lw     $t9, GOT_text($gp)
/* 081C */ or     $a0, $s2, $zero
/* 0820 */ or     $a1, $s1, $zero
/* 0824 */ addiu  $t9, $t9, %lo(IMSnow_checkHits)
/* 0828 */ jalr   $t9
/* 082C */ nop
/* 0830 */ lbu    $v1, 0x3DD($s1)
/* 0834 */ lw     $gp, 0x30($sp)
/* 0838 */ andi   $t8, $v1, 0x20
/* 083C */ beqz   $t8, .LB30
/* 0840 */ andi   $t1, $v1, 0x8
/* 0844 */ beql   $t1, $zero, .LF20
/* 0848 */ lw     $ra, 0x34($sp)
/* 084C */ lw     $t9, GOT_trackFindBlock($gp)
/* 0850 */ lwc1   $f12, 0xC($s2)
/* 0854 */ lwc1   $f14, 0x10($s2)
/* 0858 */ jalr   $t9
/* 085C */ lw     $a2, 0x14($s2)
/* 0860 */ bltz   $v0, .LA3C
/* 0864 */ lw     $gp, 0x30($sp)
/* 0868 */ lbu    $t2, 0x3DD($s1)
/* 086C */ or     $a0, $s2, $zero
/* 0870 */ andi   $t3, $t2, 0x2
/* 0874 */ beqz   $t3, .LA14
/* 0878 */ nop
/* 087C */ lw     $at, GOT_ro($gp)
/* 0880 */ lw     $t5, GOT_gDLL_race($gp)
/* 0884 */ addiu  $t4, $zero, 0x1
/* 0888 */ lwc1   $f16, %lo(ro_24)($at)
/* 088C */ lw     $at, GOT_D_8008C958($gp)
/* 0890 */ lw     $t5, 0x0($t5)
/* 0894 */ sw     $t4, 0x10($sp)
/* 0898 */ lwc1   $f18, 0x0($at)
/* 089C */ sw     $zero, 0x14($sp)
/* 08A0 */ lw     $t9, 0x0($t5)
/* 08A4 */ mul.s  $f4, $f16, $f18
/* 08A8 */ addiu  $s0, $s1, 0x18
/* 08AC */ lw     $t9, 0x18($t9)  # gDLL_race[5]
/* 08B0 */ or     $a1, $s0, $zero
/* 08B4 */ or     $a0, $s1, $zero
/* 08B8 */ addiu  $a3, $zero, 0x1
/* 08BC */ mfc1   $a2, $f4
/* 08C0 */ jalr   $t9
/* 08C4 */ nop
/* 08C8 */ lw     $gp, 0x30($sp)
/* 08CC */ sw     $v0, 0x54($sp)
/* 08D0 */ or     $a0, $s2, $zero
/* 08D4 */ lw     $t6, GOT_gDLL_race($gp)
/* 08D8 */ or     $a1, $s0, $zero
/* 08DC */ lw     $t6, 0x0($t6)
/* 08E0 */ lw     $t7, 0x0($t6)
/* 08E4 */ lw     $t9, 0x14($t7)  # gDLL_race[4]
/* 08E8 */ jalr   $t9
/* 08EC */ nop
/* 08F0 */ lw     $gp, 0x30($sp)
/* 08F4 */ or     $a0, $s0, $zero
/* 08F8 */ lw     $t8, GOT_gDLL_race($gp)
/* 08FC */ lw     $t8, 0x0($t8)
/* 0900 */ lw     $t1, 0x0($t8)
/* 0904 */ lw     $t9, 0x2C($t1)  # gDLL_race[10]
/* 0908 */ jalr   $t9
/* 090C */ nop
/* 0910 */ lw     $t2, 0x54($sp)
/* 0914 */ lw     $gp, 0x30($sp)
/* 0918 */ addiu  $t3, $s1, 0x2AC
/* 091C */ bnel   $t2, $zero, .LF20
/* 0920 */ lw     $ra, 0x34($sp)
/* 0924 */ lw     $t9, GOT_arctan2f($gp)
/* 0928 */ lwc1   $f6, 0xC($s2)
/* 092C */ lwc1   $f8, 0xC($s1)
/* 0930 */ lwc1   $f10, 0x14($s2)
/* 0934 */ lwc1   $f16, 0x14($s1)
/* 0938 */ sw     $t3, 0x44($sp)
/* 093C */ sub.s  $f12, $f6, $f8
/* 0940 */ jalr   $t9
/* 0944 */ sub.s  $f14, $f10, $f16
/* 0948 */ lw     $gp, 0x30($sp)
/* 094C */ sh     $v0, 0x0($s2)
/* 0950 */ lwc1   $f18, 0xC($s1)
/* 0954 */ lui    $at, 0xC000
/* 0958 */ mtc1   $zero, $f8
/* 095C */ swc1   $f18, 0xC($s2)
/* 0960 */ lwc1   $f4, 0x10($s1)
/* 0964 */ mtc1   $zero, $f10
/* 0968 */ mtc1   $at, $f16
/* 096C */ swc1   $f4, 0x10($s2)
/* 0970 */ lwc1   $f6, 0x14($s1)
/* 0974 */ lw     $t9, GOT_text($gp)
/* 0978 */ or     $a0, $s2, $zero
/* 097C */ swc1   $f6, 0x14($s2)
/* 0980 */ lw     $t4, 0x44($sp)
/* 0984 */ addiu  $t9, $t9, %lo(IMSnow_resetCollision)
/* 0988 */ or     $a1, $s1, $zero
/* 098C */ swc1   $f8, 0xC($t4)
/* 0990 */ swc1   $f10, 0x10($t4)
/* 0994 */ swc1   $f16, 0x14($t4)
/* 0998 */ sh     $zero, 0x3C8($s1)
/* 099C */ sh     $zero, 0x3CA($s1)
/* 09A0 */ sb     $zero, 0x3E0($s1)
/* 09A4 */ sh     $zero, 0x3D2($s1)
/* 09A8 */ lh     $t5, 0x0($s2)
/* 09AC */ sh     $t5, 0x3CC($s1)
/* 09B0 */ lh     $t6, 0x2($s2)
/* 09B4 */ sh     $t6, 0x3CE($s1)
/* 09B8 */ lh     $t7, 0x4($s2)
/* 09BC */ jalr   $t9
/* 09C0 */ sh     $t7, 0x3D0($s1)
/* 09C4 */ lw     $gp, 0x30($sp)
/* 09C8 */ lw     $a1, 0xC($s2)
/* 09CC */ lw     $a2, 0x10($s2)
/* 09D0 */ lw     $t9, GOT_hitTrackHeightNearest($gp)
/* 09D4 */ lw     $a3, 0x14($s2)
/* 09D8 */ addiu  $t8, $sp, 0xB8
/* 09DC */ sw     $t8, 0x10($sp)
/* 09E0 */ sw     $zero, 0x14($sp)
/* 09E4 */ jalr   $t9
/* 09E8 */ or     $a0, $s2, $zero
/* 09EC */ lwc1   $f18, 0x10($s2)
/* 09F0 */ lwc1   $f4, 0xB8($sp)
/* 09F4 */ lw     $gp, 0x30($sp)
/* 09F8 */ addiu  $at, $zero, -0x3
/* 09FC */ sub.s  $f6, $f18, $f4
/* 0A00 */ swc1   $f6, 0x10($s2)
/* 0A04 */ lbu    $t1, 0x3DD($s1)
/* 0A08 */ and    $t9, $t1, $at
/* 0A0C */ b      .LF1C
/* 0A10 */ sb     $t9, 0x3DD($s1)
.LA14:
/* 0A14 */ lw     $t9, GOT_text($gp)
/* 0A18 */ or     $a1, $s1, $zero
/* 0A1C */ or     $a2, $s1, $zero
/* 0A20 */ addiu  $t9, $t9, %lo(IMSnow_steerAlongTrack)
/* 0A24 */ jalr   $t9
/* 0A28 */ addiu  $a3, $s1, 0x2E0
/* 0A2C */ beqz   $v0, .LB44
/* 0A30 */ lw     $gp, 0x30($sp)
/* 0A34 */ b      .LF20
/* 0A38 */ lw     $ra, 0x34($sp)
.LA3C:
/* 0A3C */ lw     $at, GOT_ro($gp)
/* 0A40 */ lw     $t3, GOT_gDLL_race($gp)
/* 0A44 */ addiu  $t2, $zero, 0x1
/* 0A48 */ lwc1   $f8, %lo(ro_28)($at)
/* 0A4C */ lw     $at, GOT_D_8008C958($gp)
/* 0A50 */ lw     $t3, 0x0($t3)
/* 0A54 */ sw     $t2, 0x10($sp)
/* 0A58 */ lwc1   $f10, 0x0($at)
/* 0A5C */ sw     $zero, 0x14($sp)
/* 0A60 */ lw     $t4, 0x0($t3)
/* 0A64 */ mul.s  $f16, $f8, $f10
/* 0A68 */ addiu  $s0, $s1, 0x18
/* 0A6C */ lw     $t9, 0x18($t4)  # gDLL_race[5]
/* 0A70 */ or     $a1, $s0, $zero
/* 0A74 */ or     $a0, $s1, $zero
/* 0A78 */ addiu  $a3, $zero, 0x1
/* 0A7C */ mfc1   $a2, $f16
/* 0A80 */ jalr   $t9
/* 0A84 */ nop
/* 0A88 */ lw     $gp, 0x30($sp)
/* 0A8C */ sw     $v0, 0x54($sp)
/* 0A90 */ or     $a0, $s2, $zero
/* 0A94 */ lw     $t5, GOT_gDLL_race($gp)
/* 0A98 */ or     $a1, $s0, $zero
/* 0A9C */ lw     $t5, 0x0($t5)
/* 0AA0 */ lw     $t6, 0x0($t5)
/* 0AA4 */ lw     $t9, 0x14($t6)  # gDLL_race[4]
/* 0AA8 */ jalr   $t9
/* 0AAC */ nop
/* 0AB0 */ lw     $gp, 0x30($sp)
/* 0AB4 */ or     $a0, $s0, $zero
/* 0AB8 */ lw     $t7, GOT_gDLL_race($gp)
/* 0ABC */ lw     $t7, 0x0($t7)
/* 0AC0 */ lw     $t8, 0x0($t7)
/* 0AC4 */ lw     $t9, 0x2C($t8)  # gDLL_race[10]
/* 0AC8 */ jalr   $t9
/* 0ACC */ nop
/* 0AD0 */ lw     $t1, 0x54($sp)
/* 0AD4 */ lw     $gp, 0x30($sp)
/* 0AD8 */ bnel   $t1, $zero, .LF20
/* 0ADC */ lw     $ra, 0x34($sp)
/* 0AE0 */ lw     $t9, GOT_arctan2f($gp)
/* 0AE4 */ lwc1   $f18, 0xC($s2)
/* 0AE8 */ lwc1   $f4, 0xC($s1)
/* 0AEC */ lwc1   $f6, 0x14($s2)
/* 0AF0 */ lwc1   $f8, 0x14($s1)
/* 0AF4 */ sub.s  $f12, $f18, $f4
/* 0AF8 */ jalr   $t9
/* 0AFC */ sub.s  $f14, $f6, $f8
/* 0B00 */ lw     $gp, 0x30($sp)
/* 0B04 */ sh     $v0, 0x0($s2)
/* 0B08 */ lwc1   $f10, 0xC($s1)
/* 0B0C */ swc1   $f10, 0xC($s2)
/* 0B10 */ lwc1   $f16, 0x10($s1)
/* 0B14 */ swc1   $f16, 0x10($s2)
/* 0B18 */ lwc1   $f18, 0x14($s1)
/* 0B1C */ swc1   $f18, 0x14($s2)
/* 0B20 */ lbu    $t2, 0x3DD($s1)
/* 0B24 */ ori    $t3, $t2, 0x2
/* 0B28 */ b      .LF1C
/* 0B2C */ sb     $t3, 0x3DD($s1)
.LB30:
/* 0B30 */ lw     $t4, 0x54($s2)
/* 0B34 */ addiu  $v0, $zero, 0xA
/* 0B38 */ sb     $v0, 0x5B($t4)
/* 0B3C */ lw     $t5, 0x54($s2)
/* 0B40 */ sb     $v0, 0x5C($t5)
.LB44:
/* 0B44 */ lbu    $v1, 0x3DD($s1)
/* 0B48 */ andi   $v0, $v1, 0x20
/* 0B4C */ bnez   $v0, .LD1C
/* 0B50 */ andi   $t6, $v1, 0x8
/* 0B54 */ beqz   $t6, .LBCC
/* 0B58 */ nop
/* 0B5C */ lw     $t7, GOT_gDLL_race($gp)
/* 0B60 */ addiu  $s0, $s1, 0x18
/* 0B64 */ or     $a1, $s0, $zero
/* 0B68 */ lw     $t7, 0x0($t7)
/* 0B6C */ or     $a0, $s2, $zero
/* 0B70 */ lw     $t8, 0x0($t7)
/* 0B74 */ lw     $t9, 0x14($t8)  # gDLL_race[4]
/* 0B78 */ jalr   $t9
/* 0B7C */ nop
/* 0B80 */ lw     $gp, 0x30($sp)
/* 0B84 */ sw     $v0, 0x3C4($s1)
/* 0B88 */ or     $a0, $s0, $zero
/* 0B8C */ lw     $t1, GOT_gDLL_race($gp)
/* 0B90 */ lw     $t1, 0x0($t1)
/* 0B94 */ lw     $t2, 0x0($t1)
/* 0B98 */ lw     $t9, 0x2C($t2)  # gDLL_race[10]
/* 0B9C */ jalr   $t9
/* 0BA0 */ nop
/* 0BA4 */ lw     $gp, 0x30($sp)
/* 0BA8 */ or     $a0, $s0, $zero
/* 0BAC */ lw     $t3, GOT_gDLL_race($gp)
/* 0BB0 */ lw     $t3, 0x0($t3)
/* 0BB4 */ lw     $t4, 0x0($t3)
/* 0BB8 */ lw     $t9, 0x34($t4)  # gDLL_race[12]
/* 0BBC */ jalr   $t9
/* 0BC0 */ nop
/* 0BC4 */ lw     $gp, 0x30($sp)
/* 0BC8 */ sb     $v0, 0x3DF($s1)
.LBCC:
/* 0BCC */ lw     $t5, GOT_D_8008C950($gp)
/* 0BD0 */ or     $s0, $zero, $zero
/* 0BD4 */ addiu  $t6, $s1, 0x2AC
/* 0BD8 */ lbu    $t5, 0x0($t5)
/* 0BDC */ addiu  $a1, $s1, 0x2E0
/* 0BE0 */ blezl  $t5, .LD10
/* 0BE4 */ lbu    $v0, 0x3DD($s1)
/* 0BE8 */ sw     $t6, 0x44($sp)
/* 0BEC */ sw     $a1, 0x40($sp)
.LBF0:
/* 0BF0 */ lw     $t9, GOT_text($gp)
/* 0BF4 */ lw     $a1, 0x40($sp)
/* 0BF8 */ or     $a0, $s2, $zero
/* 0BFC */ addiu  $t9, $t9, %lo(IMSnow_readStick)
/* 0C00 */ or     $a2, $zero, $zero
/* 0C04 */ jalr   $t9
/* 0C08 */ or     $a3, $s0, $zero
/* 0C0C */ lw     $gp, 0x30($sp)
/* 0C10 */ addiu  $t7, $s0, 0x1
/* 0C14 */ or     $a0, $s2, $zero
/* 0C18 */ lw     $t8, GOT_D_8008C950($gp)
/* 0C1C */ lw     $t9, GOT_text($gp)
/* 0C20 */ lw     $a3, GOT_D_8008C958($gp)
/* 0C24 */ lbu    $t8, 0x0($t8)
/* 0C28 */ addiu  $t9, $t9, %lo(IMSnow_movePlayerBike)
/* 0C2C */ or     $a1, $s1, $zero
/* 0C30 */ xor    $t1, $t7, $t8
/* 0C34 */ sltiu  $t1, $t1, 0x1
/* 0C38 */ sw     $t1, 0x10($sp)
/* 0C3C */ lw     $a2, 0x44($sp)
/* 0C40 */ jalr   $t9
/* 0C44 */ lw     $a3, 0x0($a3)
/* 0C48 */ lb     $t2, 0x2EE($s1)
/* 0C4C */ lh     $v0, 0x3C8($s1)
/* 0C50 */ lui    $at, 0x4270
/* 0C54 */ negu   $t3, $t2
/* 0C58 */ mtc1   $t3, $f4
/* 0C5C */ mtc1   $at, $f6
/* 0C60 */ mtc1   $v0, $f10
/* 0C64 */ cvt.s.w $f0, $f4
/* 0C68 */ lh     $v1, 0x3CA($s1)
/* 0C6C */ lui    $at, 0x42D2
/* 0C70 */ lw     $gp, 0x30($sp)
/* 0C74 */ addiu  $s0, $s0, 0x1
/* 0C78 */ cvt.s.w $f16, $f10
/* 0C7C */ mul.s  $f8, $f0, $f6
/* 0C80 */ mtc1   $at, $f6
/* 0C84 */ nop
/* 0C88 */ mul.s  $f10, $f0, $f6
/* 0C8C */ sub.s  $f18, $f8, $f16
/* 0C90 */ mtc1   $v1, $f8
/* 0C94 */ nop
/* 0C98 */ cvt.s.w $f16, $f8
/* 0C9C */ trunc.w.s $f4, $f18
/* 0CA0 */ sub.s  $f18, $f10, $f16
/* 0CA4 */ mfc1   $t9, $f4
/* 0CA8 */ trunc.w.s $f4, $f18
/* 0CAC */ sll    $t5, $t9, 16
/* 0CB0 */ sra    $t6, $t5, 16
/* 0CB4 */ sra    $t7, $t6, 4
/* 0CB8 */ mfc1   $t2, $f4
/* 0CBC */ addu   $t8, $v0, $t7
/* 0CC0 */ sh     $t8, 0x3C8($s1)
/* 0CC4 */ sll    $t3, $t2, 16
/* 0CC8 */ lh     $t7, 0x3C8($s1)
/* 0CCC */ lh     $t6, 0x3CC($s1)
/* 0CD0 */ sra    $t4, $t3, 16
/* 0CD4 */ sra    $t9, $t4, 4
/* 0CD8 */ addu   $t5, $v1, $t9
/* 0CDC */ sh     $t5, 0x3CA($s1)
/* 0CE0 */ addu   $t8, $t6, $t7
/* 0CE4 */ sh     $t8, 0x0($s2)
/* 0CE8 */ lh     $t2, 0x3CA($s1)
/* 0CEC */ lh     $t1, 0x3D0($s1)
/* 0CF0 */ lw     $t4, GOT_D_8008C950($gp)
/* 0CF4 */ addu   $t3, $t1, $t2
/* 0CF8 */ sh     $t3, 0x4($s2)
/* 0CFC */ lbu    $t4, 0x0($t4)
/* 0D00 */ slt    $at, $s0, $t4
/* 0D04 */ bnez   $at, .LBF0
/* 0D08 */ nop
/* 0D0C */ lbu    $v0, 0x3DD($s1)
.LD10:
/* 0D10 */ andi   $t9, $v0, 0x20
/* 0D14 */ b      .LE34
/* 0D18 */ or     $v0, $t9, $zero
.LD1C:
/* 0D1C */ lw     $t0, GOT_D_8008C950($gp)
/* 0D20 */ or     $s0, $zero, $zero
/* 0D24 */ addiu  $a2, $s1, 0x2AC
/* 0D28 */ lbu    $t0, 0x0($t0)
/* 0D2C */ blez   $t0, .LE34
/* 0D30 */ nop
/* 0D34 */ sw     $a2, 0x44($sp)
.LD38:
/* 0D38 */ lw     $t9, GOT_text($gp)
/* 0D3C */ addiu  $t5, $s0, 0x1
/* 0D40 */ lw     $a3, GOT_D_8008C958($gp)
/* 0D44 */ xor    $t6, $t5, $t0
/* 0D48 */ sltiu  $t6, $t6, 0x1
/* 0D4C */ addiu  $t9, $t9, %lo(IMSnow_moveRivalBike)
/* 0D50 */ lw     $a2, 0x44($sp)
/* 0D54 */ sw     $t6, 0x10($sp)
/* 0D58 */ or     $a0, $s2, $zero
/* 0D5C */ or     $a1, $s1, $zero
/* 0D60 */ jalr   $t9
/* 0D64 */ lw     $a3, 0x0($a3)
/* 0D68 */ lb     $t7, 0x2EE($s1)
/* 0D6C */ lh     $v0, 0x3C8($s1)
/* 0D70 */ lui    $at, 0x4270
/* 0D74 */ negu   $t8, $t7
/* 0D78 */ mtc1   $t8, $f6
/* 0D7C */ mtc1   $at, $f8
/* 0D80 */ mtc1   $v0, $f16
/* 0D84 */ cvt.s.w $f0, $f6
/* 0D88 */ lh     $v1, 0x3CA($s1)
/* 0D8C */ lui    $at, 0x42D2
/* 0D90 */ lw     $gp, 0x30($sp)
/* 0D94 */ addiu  $s0, $s0, 0x1
/* 0D98 */ cvt.s.w $f18, $f16
/* 0D9C */ mul.s  $f10, $f0, $f8
/* 0DA0 */ mtc1   $at, $f8
/* 0DA4 */ lw     $t0, GOT_D_8008C950($gp)
/* 0DA8 */ mul.s  $f16, $f0, $f8
/* 0DAC */ sub.s  $f4, $f10, $f18
/* 0DB0 */ mtc1   $v1, $f10
/* 0DB4 */ nop
/* 0DB8 */ cvt.s.w $f18, $f10
/* 0DBC */ trunc.w.s $f6, $f4
/* 0DC0 */ sub.s  $f4, $f16, $f18
/* 0DC4 */ mfc1   $t2, $f6
/* 0DC8 */ trunc.w.s $f6, $f4
/* 0DCC */ sll    $t3, $t2, 16
/* 0DD0 */ sra    $t4, $t3, 16
/* 0DD4 */ sra    $t9, $t4, 4
/* 0DD8 */ mfc1   $t7, $f6
/* 0DDC */ addu   $t5, $v0, $t9
/* 0DE0 */ sh     $t5, 0x3C8($s1)
/* 0DE4 */ sll    $t8, $t7, 16
/* 0DE8 */ lh     $t9, 0x3C8($s1)
/* 0DEC */ lh     $t4, 0x3CC($s1)
/* 0DF0 */ sra    $t1, $t8, 16
/* 0DF4 */ sra    $t2, $t1, 4
/* 0DF8 */ addu   $t3, $v1, $t2
/* 0DFC */ sh     $t3, 0x3CA($s1)
/* 0E00 */ addu   $t5, $t4, $t9
/* 0E04 */ sh     $t5, 0x0($s2)
/* 0E08 */ lh     $t7, 0x3CA($s1)
/* 0E0C */ lh     $t6, 0x3D0($s1)
/* 0E10 */ addu   $t8, $t6, $t7
/* 0E14 */ sh     $t8, 0x4($s2)
/* 0E18 */ lbu    $t0, 0x0($t0)
/* 0E1C */ slt    $at, $s0, $t0
/* 0E20 */ bnez   $at, .LD38
/* 0E24 */ nop
/* 0E28 */ lbu    $v0, 0x3DD($s1)
/* 0E2C */ andi   $t1, $v0, 0x20
/* 0E30 */ or     $v0, $t1, $zero
.LE34:
/* 0E34 */ bnez   $v0, .LE74
/* 0E38 */ or     $a0, $s2, $zero
/* 0E3C */ lw     $a2, 0x2C0($s1)
/* 0E40 */ addiu  $t2, $s1, 0x2E0
/* 0E44 */ sw     $t2, 0x44($sp)
/* 0E48 */ lb     $a3, 0xF($t2)
/* 0E4C */ addiu  $t9, $zero, 0x7
/* 0E50 */ sw     $t9, 0x14($sp)
/* 0E54 */ lw     $t9, GOT_text($gp)
/* 0E58 */ addiu  $t4, $t2, 0x10
/* 0E5C */ sw     $t4, 0x10($sp)
/* 0E60 */ addiu  $t9, $t9, %lo(IMSnow_updateSounds)
/* 0E64 */ jalr   $t9
/* 0E68 */ or     $a1, $s1, $zero
/* 0E6C */ b      .LF1C
/* 0E70 */ lw     $gp, 0x30($sp)
.LE74:
/* 0E74 */ lw     $a0, 0x3B4($s1)
/* 0E78 */ beql   $a0, $zero, .LEA4
/* 0E7C */ lw     $a0, 0x3B8($s1)
/* 0E80 */ lw     $s0, GOT_gDLL_amsfx($gp)
/* 0E84 */ lw     $t5, 0x0($s0)
/* 0E88 */ lw     $t6, 0x0($t5)
/* 0E8C */ lw     $t9, 0x1C($t6)  # gDLL_amsfx[6]
/* 0E90 */ jalr   $t9
/* 0E94 */ nop
/* 0E98 */ lw     $gp, 0x30($sp)
/* 0E9C */ sw     $zero, 0x3B4($s1)
/* 0EA0 */ lw     $a0, 0x3B8($s1)
.LEA4:
/* 0EA4 */ lw     $s0, GOT_gDLL_amsfx($gp)
/* 0EA8 */ beql   $a0, $zero, .LED0
/* 0EAC */ lw     $a0, 0x3BC($s1)
/* 0EB0 */ lw     $t7, 0x0($s0)
/* 0EB4 */ lw     $t8, 0x0($t7)
/* 0EB8 */ lw     $t9, 0x1C($t8)  # gDLL_amsfx[6]
/* 0EBC */ jalr   $t9
/* 0EC0 */ nop
/* 0EC4 */ lw     $gp, 0x30($sp)
/* 0EC8 */ sw     $zero, 0x3B8($s1)
/* 0ECC */ lw     $a0, 0x3BC($s1)
.LED0:
/* 0ED0 */ beql   $a0, $zero, .LEF8
/* 0ED4 */ lw     $a0, 0x3C0($s1)
/* 0ED8 */ lw     $t1, 0x0($s0)
/* 0EDC */ lw     $t2, 0x0($t1)
/* 0EE0 */ lw     $t9, 0x1C($t2)  # gDLL_amsfx[6]
/* 0EE4 */ jalr   $t9
/* 0EE8 */ nop
/* 0EEC */ lw     $gp, 0x30($sp)
/* 0EF0 */ sw     $zero, 0x3BC($s1)
/* 0EF4 */ lw     $a0, 0x3C0($s1)
.LEF8:
/* 0EF8 */ beql   $a0, $zero, .LF20
/* 0EFC */ lw     $ra, 0x34($sp)
/* 0F00 */ lw     $t3, 0x0($s0)
/* 0F04 */ lw     $t4, 0x0($t3)
/* 0F08 */ lw     $t9, 0x1C($t4)  # gDLL_amsfx[6]
/* 0F0C */ jalr   $t9
/* 0F10 */ nop
/* 0F14 */ lw     $gp, 0x30($sp)
/* 0F18 */ sw     $zero, 0x3C0($s1)
.LF1C:
/* 0F1C */ lw     $ra, 0x34($sp)
.LF20:
/* 0F20 */ lw     $s0, 0x24($sp)
/* 0F24 */ lw     $s1, 0x28($sp)
/* 0F28 */ lw     $s2, 0x2C($sp)
/* 0F2C */ jr     $ra
/* 0F30 */ addiu  $sp, $sp, 0xC8

# export 2
glabel IMSnow_update
/* 0F34 */ lui    $gp, 0x0
/* 0F38 */ ori    $gp, $gp, 0x0
/* 0F3C */ nop
/* 0F40 */ addiu  $sp, $sp, -0xD0
/* 0F44 */ sw     $s0, 0x28($sp)
/* 0F48 */ or     $s0, $a0, $zero
/* 0F4C */ sw     $ra, 0x34($sp)
/* 0F50 */ sw     $gp, 0x30($sp)
/* 0F54 */ sw     $s1, 0x2C($sp)
/* 0F58 */ lw     $s1, 0xB8($s0)
/* 0F5C */ lbu    $t6, 0x3DD($s1)
/* 0F60 */ andi   $t7, $t6, 0x20
/* 0F64 */ bnel   $t7, $zero, .L10C4
/* 0F68 */ lw     $ra, 0x34($sp)
/* 0F6C */ lw     $a1, GOT_bss($gp)
/* 0F70 */ lh     $t8, 0x3CC($s1)
/* 0F74 */ addiu  $a0, $sp, 0x7C
/* 0F78 */ addiu  $a1, $a1, %lo(bss_8)
/* 0F7C */ negu   $t9, $t8
/* 0F80 */ sh     $t9, 0x0($a1)
/* 0F84 */ lh     $t0, 0x3CE($s1)
/* 0F88 */ negu   $t1, $t0
/* 0F8C */ sh     $t1, 0x2($a1)
/* 0F90 */ lh     $t2, 0x3D0($s1)
/* 0F94 */ negu   $t3, $t2
/* 0F98 */ sh     $t3, 0x4($a1)
/* 0F9C */ lw     $t9, GOT_mtxfFromInverseTransform($gp)
/* 0FA0 */ jalr   $t9
/* 0FA4 */ nop
/* 0FA8 */ lw     $gp, 0x30($sp)
/* 0FAC */ lwc1   $f4, 0xC($s0)
/* 0FB0 */ lwc1   $f6, 0x80($s0)
/* 0FB4 */ lw     $v1, GOT_D_8008C960($gp)
/* 0FB8 */ lw     $at, GOT_ro($gp)
/* 0FBC */ sub.s  $f8, $f4, $f6
/* 0FC0 */ lwc1   $f10, 0x0($v1)
/* 0FC4 */ lwc1   $f4, 0x84($s0)
/* 0FC8 */ lwc1   $f18, 0x10($s0)
/* 0FCC */ mul.s  $f16, $f8, $f10
/* 0FD0 */ lwc1   $f0, %lo(ro_2C)($at)
/* 0FD4 */ sub.s  $f6, $f18, $f4
/* 0FD8 */ lwc1   $f18, 0x88($s0)
/* 0FDC */ addiu  $v0, $s1, 0x2AC
/* 0FE0 */ addiu  $t4, $v0, 0xC
/* 0FE4 */ addiu  $t5, $v0, 0x10
/* 0FE8 */ swc1   $f16, 0x24($s0)
/* 0FEC */ lwc1   $f8, 0x0($v1)
/* 0FF0 */ lwc1   $f16, 0x14($s0)
/* 0FF4 */ addiu  $t6, $v0, 0x14
/* 0FF8 */ mul.s  $f10, $f6, $f8
/* 0FFC */ sub.s  $f4, $f16, $f18
/* 1000 */ addiu  $a0, $sp, 0x7C
/* 1004 */ swc1   $f10, 0x28($s0)
/* 1008 */ lwc1   $f6, 0x0($v1)
/* 100C */ lwc1   $f10, 0x24($s0)
/* 1010 */ mul.s  $f8, $f4, $f6
/* 1014 */ nop
/* 1018 */ mul.s  $f16, $f10, $f0
/* 101C */ swc1   $f8, 0x2C($s0)
/* 1020 */ lw     $t9, GOT_mtxfTransformPoint($gp)
/* 1024 */ swc1   $f16, 0xBC($sp)
/* 1028 */ lwc1   $f18, 0x28($s0)
/* 102C */ lw     $a1, 0xBC($sp)
/* 1030 */ mul.s  $f4, $f18, $f0
/* 1034 */ swc1   $f4, 0xC0($sp)
/* 1038 */ lwc1   $f6, 0x2C($s0)
/* 103C */ sw     $t6, 0x18($sp)
/* 1040 */ sw     $t5, 0x14($sp)
/* 1044 */ mul.s  $f8, $f6, $f0
/* 1048 */ sw     $t4, 0x10($sp)
/* 104C */ lw     $a2, 0xC0($sp)
/* 1050 */ swc1   $f8, 0xC4($sp)
/* 1054 */ jalr   $t9
/* 1058 */ lw     $a3, 0xC4($sp)
/* 105C */ lw     $gp, 0x30($sp)
/* 1060 */ or     $a0, $s0, $zero
/* 1064 */ or     $a1, $s1, $zero
/* 1068 */ lw     $t9, GOT_text($gp)
/* 106C */ addiu  $a2, $sp, 0x3C
/* 1070 */ or     $a3, $zero, $zero
/* 1074 */ addiu  $t9, $t9, %lo(IMSnow_buildMatrix)
/* 1078 */ sw     $zero, 0x10($sp)
/* 107C */ jalr   $t9
/* 1080 */ sw     $zero, 0x14($sp)
/* 1084 */ lw     $gp, 0x30($sp)
/* 1088 */ mtc1   $zero, $f0
/* 108C */ addiu  $t9, $s1, 0x3B0
/* 1090 */ sw     $t9, 0x18($sp)
/* 1094 */ lw     $t9, GOT_mtxfTransformPoint($gp)
/* 1098 */ addiu  $t7, $s1, 0x3A8
/* 109C */ addiu  $t8, $s1, 0x3AC
/* 10A0 */ mfc1   $a1, $f0
/* 10A4 */ mfc1   $a2, $f0
/* 10A8 */ sw     $t8, 0x14($sp)
/* 10AC */ sw     $t7, 0x10($sp)
/* 10B0 */ addiu  $a0, $sp, 0x3C
/* 10B4 */ jalr   $t9
/* 10B8 */ lui    $a3, 0xC120
/* 10BC */ lw     $gp, 0x30($sp)
/* 10C0 */ lw     $ra, 0x34($sp)
.L10C4:
/* 10C4 */ lw     $s0, 0x28($sp)
/* 10C8 */ lw     $s1, 0x2C($sp)
/* 10CC */ jr     $ra
/* 10D0 */ addiu  $sp, $sp, 0xD0

# export 3
glabel IMSnow_print
/* 10D4 */ lui    $gp, 0x0
/* 10D8 */ ori    $gp, $gp, 0x0
/* 10DC */ nop
/* 10E0 */ addiu  $sp, $sp, -0x40
/* 10E4 */ sw     $s1, 0x2C($sp)
/* 10E8 */ or     $s1, $a0, $zero
/* 10EC */ sw     $ra, 0x34($sp)
/* 10F0 */ sw     $gp, 0x30($sp)
/* 10F4 */ sw     $s0, 0x28($sp)
/* 10F8 */ sw     $a1, 0x44($sp)
/* 10FC */ sw     $a2, 0x48($sp)
/* 1100 */ sw     $a3, 0x4C($sp)
/* 1104 */ lw     $s0, 0xB8($s1)
/* 1108 */ lbu    $t6, 0x3DD($s0)
/* 110C */ andi   $t7, $t6, 0x1
/* 1110 */ bnel   $t7, $zero, .L12E4
/* 1114 */ lw     $ra, 0x34($sp)
/* 1118 */ lw     $t9, GOT_bitTableGet($gp)
/* 111C */ addiu  $a0, $zero, 0x6E
/* 1120 */ jalr   $t9
/* 1124 */ nop
/* 1128 */ beqz   $v0, .L1148
/* 112C */ lw     $gp, 0x30($sp)
/* 1130 */ lw     $t9, GOT_bitTableGet($gp)
/* 1134 */ addiu  $a0, $zero, 0x382
/* 1138 */ jalr   $t9
/* 113C */ nop
/* 1140 */ beqz   $v0, .L12E0
/* 1144 */ lw     $gp, 0x30($sp)
.L1148:
/* 1148 */ lb     $v0, 0x57($sp)
/* 114C */ addiu  $at, $zero, -0x1
/* 1150 */ bnel   $v0, $at, .L125C
/* 1154 */ lb     $t0, 0x3DE($s0)
/* 1158 */ lw     $t8, GOT_gDLL_expgfx($gp)
/* 115C */ or     $a0, $s1, $zero
/* 1160 */ lw     $t8, 0x0($t8)
/* 1164 */ lw     $t9, 0x0($t8)
/* 1168 */ lw     $t9, 0x2C($t9)  # gDLL_expgfx[10]
/* 116C */ jalr   $t9
/* 1170 */ nop
/* 1174 */ sb     $v0, 0x3B($sp)
/* 1178 */ lbu    $t0, 0x3DD($s0)
/* 117C */ lw     $gp, 0x30($sp)
/* 1180 */ or     $a0, $s1, $zero
/* 1184 */ andi   $t1, $t0, 0x20
/* 1188 */ bnez   $t1, .L11B8
/* 118C */ or     $a1, $s0, $zero
/* 1190 */ lw     $t9, GOT_text($gp)
/* 1194 */ lw     $t2, 0x4C($sp)
/* 1198 */ lw     $t3, 0x50($sp)
/* 119C */ addiu  $t9, $t9, %lo(IMSnow_driveFx)
/* 11A0 */ lw     $a2, 0x44($sp)
/* 11A4 */ lw     $a3, 0x48($sp)
/* 11A8 */ sw     $t2, 0x10($sp)
/* 11AC */ jalr   $t9
/* 11B0 */ sw     $t3, 0x14($sp)
/* 11B4 */ lw     $gp, 0x30($sp)
.L11B8:
/* 11B8 */ lw     $t9, GOT_objDrawModel($gp)
/* 11BC */ lui    $at, 0x3F80
/* 11C0 */ mtc1   $at, $f4
/* 11C4 */ lw     $t4, 0x50($sp)
/* 11C8 */ or     $a0, $s1, $zero
/* 11CC */ lw     $a1, 0x44($sp)
/* 11D0 */ lw     $a2, 0x48($sp)
/* 11D4 */ lw     $a3, 0x4C($sp)
/* 11D8 */ sw     $t4, 0x10($sp)
/* 11DC */ jalr   $t9
/* 11E0 */ swc1   $f4, 0x14($sp)
/* 11E4 */ lw     $gp, 0x30($sp)
/* 11E8 */ addiu  $t5, $s0, 0x38C
/* 11EC */ sw     $t5, 0x10($sp)
/* 11F0 */ lw     $t9, GOT_objGetAttachPoint($gp)
/* 11F4 */ or     $a0, $s1, $zero
/* 11F8 */ or     $a1, $zero, $zero
/* 11FC */ addiu  $a2, $s0, 0x384
/* 1200 */ addiu  $a3, $s0, 0x388
/* 1204 */ jalr   $t9
/* 1208 */ sw     $zero, 0x14($sp)
/* 120C */ lb     $t6, 0x3B($sp)
/* 1210 */ lw     $gp, 0x30($sp)
/* 1214 */ beql   $t6, $zero, .L12E4
/* 1218 */ lw     $ra, 0x34($sp)
/* 121C */ lw     $t7, GOT_gDLL_expgfx($gp)
/* 1220 */ sw     $zero, 0x10($sp)
/* 1224 */ sw     $zero, 0x14($sp)
/* 1228 */ lw     $t7, 0x0($t7)
/* 122C */ sw     $zero, 0x18($sp)
/* 1230 */ or     $a0, $s1, $zero
/* 1234 */ lw     $t8, 0x0($t7)
/* 1238 */ lw     $a1, 0x44($sp)
/* 123C */ lw     $a2, 0x48($sp)
/* 1240 */ lw     $t9, 0x1C($t8)  # gDLL_expgfx[6]
/* 1244 */ or     $a3, $zero, $zero
/* 1248 */ jalr   $t9
/* 124C */ nop
/* 1250 */ b      .L12E0
/* 1254 */ lw     $gp, 0x30($sp)
/* 1258 */ lb     $t0, 0x3DE($s0)
.L125C:
/* 125C */ addiu  $at, $zero, 0x2
/* 1260 */ bne    $t0, $at, .L1284
/* 1264 */ nop
/* 1268 */ lwc1   $f6, 0xC($s1)
/* 126C */ swc1   $f6, 0x384($s0)
/* 1270 */ lwc1   $f8, 0x10($s1)
/* 1274 */ swc1   $f8, 0x388($s0)
/* 1278 */ lwc1   $f10, 0x14($s1)
/* 127C */ b      .L12E0
/* 1280 */ swc1   $f10, 0x38C($s0)
.L1284:
/* 1284 */ beqz   $v0, .L12E0
/* 1288 */ or     $a0, $s1, $zero
/* 128C */ lw     $t9, GOT_objDrawModel($gp)
/* 1290 */ lui    $at, 0x3F80
/* 1294 */ mtc1   $at, $f16
/* 1298 */ lw     $t1, 0x50($sp)
/* 129C */ lw     $a1, 0x44($sp)
/* 12A0 */ lw     $a2, 0x48($sp)
/* 12A4 */ lw     $a3, 0x4C($sp)
/* 12A8 */ sw     $t1, 0x10($sp)
/* 12AC */ jalr   $t9
/* 12B0 */ swc1   $f16, 0x14($sp)
/* 12B4 */ lw     $gp, 0x30($sp)
/* 12B8 */ addiu  $t2, $s0, 0x38C
/* 12BC */ sw     $t2, 0x10($sp)
/* 12C0 */ lw     $t9, GOT_objGetAttachPoint($gp)
/* 12C4 */ or     $a0, $s1, $zero
/* 12C8 */ or     $a1, $zero, $zero
/* 12CC */ addiu  $a2, $s0, 0x384
/* 12D0 */ addiu  $a3, $s0, 0x388
/* 12D4 */ jalr   $t9
/* 12D8 */ sw     $zero, 0x14($sp)
/* 12DC */ lw     $gp, 0x30($sp)
.L12E0:
/* 12E0 */ lw     $ra, 0x34($sp)
.L12E4:
/* 12E4 */ lw     $s0, 0x28($sp)
/* 12E8 */ lw     $s1, 0x2C($sp)
/* 12EC */ jr     $ra
/* 12F0 */ addiu  $sp, $sp, 0x40

# export 4
glabel IMSnow_free
/* 12F4 */ lui    $gp, 0x0
/* 12F8 */ ori    $gp, $gp, 0x0
/* 12FC */ nop
/* 1300 */ addiu  $sp, $sp, -0x28
/* 1304 */ sw     $ra, 0x1C($sp)
/* 1308 */ sw     $gp, 0x18($sp)
/* 130C */ sw     $a0, 0x28($sp)
/* 1310 */ sw     $a1, 0x2C($sp)
/* 1314 */ lw     $t6, 0x28($sp)
/* 1318 */ lw     $v0, 0xB8($t6)
/* 131C */ lw     $a1, 0x3B4($v0)
/* 1320 */ beql   $a1, $zero, .L1358
/* 1324 */ lw     $a0, 0x3B8($v0)
/* 1328 */ lw     $t7, GOT_gDLL_amsfx($gp)
/* 132C */ sw     $v0, 0x24($sp)
/* 1330 */ or     $a0, $a1, $zero
/* 1334 */ lw     $t7, 0x0($t7)
/* 1338 */ lw     $t8, 0x0($t7)
/* 133C */ lw     $t9, 0x1C($t8)  # gDLL_amsfx[6]
/* 1340 */ jalr   $t9
/* 1344 */ nop
/* 1348 */ lw     $v0, 0x24($sp)
/* 134C */ lw     $gp, 0x18($sp)
/* 1350 */ sw     $zero, 0x3B4($v0)
/* 1354 */ lw     $a0, 0x3B8($v0)
.L1358:
/* 1358 */ beql   $a0, $zero, .L138C
/* 135C */ lw     $a0, 0x3BC($v0)
/* 1360 */ lw     $t0, GOT_gDLL_amsfx($gp)
/* 1364 */ sw     $v0, 0x24($sp)
/* 1368 */ lw     $t0, 0x0($t0)
/* 136C */ lw     $t1, 0x0($t0)
/* 1370 */ lw     $t9, 0x1C($t1)  # gDLL_amsfx[6]
/* 1374 */ jalr   $t9
/* 1378 */ nop
/* 137C */ lw     $v0, 0x24($sp)
/* 1380 */ lw     $gp, 0x18($sp)
/* 1384 */ sw     $zero, 0x3B8($v0)
/* 1388 */ lw     $a0, 0x3BC($v0)
.L138C:
/* 138C */ beql   $a0, $zero, .L13C0
/* 1390 */ lw     $a0, 0x3C0($v0)
/* 1394 */ lw     $t2, GOT_gDLL_amsfx($gp)
/* 1398 */ sw     $v0, 0x24($sp)
/* 139C */ lw     $t2, 0x0($t2)
/* 13A0 */ lw     $t3, 0x0($t2)
/* 13A4 */ lw     $t9, 0x1C($t3)  # gDLL_amsfx[6]
/* 13A8 */ jalr   $t9
/* 13AC */ nop
/* 13B0 */ lw     $v0, 0x24($sp)
/* 13B4 */ lw     $gp, 0x18($sp)
/* 13B8 */ sw     $zero, 0x3BC($v0)
/* 13BC */ lw     $a0, 0x3C0($v0)
.L13C0:
/* 13C0 */ beql   $a0, $zero, .L13F4
/* 13C4 */ lw     $a0, 0x2F4($v0)
/* 13C8 */ lw     $t4, GOT_gDLL_amsfx($gp)
/* 13CC */ sw     $v0, 0x24($sp)
/* 13D0 */ lw     $t4, 0x0($t4)
/* 13D4 */ lw     $t5, 0x0($t4)
/* 13D8 */ lw     $t9, 0x1C($t5)  # gDLL_amsfx[6]
/* 13DC */ jalr   $t9
/* 13E0 */ nop
/* 13E4 */ lw     $v0, 0x24($sp)
/* 13E8 */ lw     $gp, 0x18($sp)
/* 13EC */ sw     $zero, 0x3C0($v0)
/* 13F0 */ lw     $a0, 0x2F4($v0)
.L13F4:
/* 13F4 */ beql   $a0, $zero, .L1418
/* 13F8 */ lw     $a0, 0x2F8($v0)
/* 13FC */ lw     $t9, GOT_dllFree($gp)
/* 1400 */ sw     $v0, 0x24($sp)
/* 1404 */ jalr   $t9
/* 1408 */ nop
/* 140C */ lw     $gp, 0x18($sp)
/* 1410 */ lw     $v0, 0x24($sp)
/* 1414 */ lw     $a0, 0x2F8($v0)
.L1418:
/* 1418 */ sw     $zero, 0x2F4($v0)
/* 141C */ beqz   $a0, .L143C
/* 1420 */ nop
/* 1424 */ lw     $t9, GOT_dllFree($gp)
/* 1428 */ sw     $v0, 0x24($sp)
/* 142C */ jalr   $t9
/* 1430 */ nop
/* 1434 */ lw     $gp, 0x18($sp)
/* 1438 */ lw     $v0, 0x24($sp)
.L143C:
/* 143C */ lw     $a0, GOT_data($gp)
/* 1440 */ sw     $zero, 0x2F8($v0)
/* 1444 */ lw     $a0, %lo(data_A8)($a0)
/* 1448 */ beqz   $a0, .L1460
/* 144C */ nop
/* 1450 */ lw     $t9, GOT_dllFree($gp)
/* 1454 */ jalr   $t9
/* 1458 */ nop
/* 145C */ lw     $gp, 0x18($sp)
.L1460:
/* 1460 */ lw     $t9, GOT_objFreeObjectType($gp)
/* 1464 */ lw     $a0, 0x28($sp)
/* 1468 */ addiu  $a1, $zero, 0xB
/* 146C */ jalr   $t9
/* 1470 */ nop
/* 1474 */ lw     $gp, 0x18($sp)
/* 1478 */ lw     $t9, GOT_texFreeTexture($gp)
/* 147C */ lw     $a0, GOT_bss($gp)
/* 1480 */ jalr   $t9
/* 1484 */ lw     $a0, %lo(bss_0)($a0)
/* 1488 */ lw     $gp, 0x18($sp)
/* 148C */ lw     $t9, GOT_texFreeTexture($gp)
/* 1490 */ lw     $a0, GOT_bss($gp)
/* 1494 */ jalr   $t9
/* 1498 */ lw     $a0, %lo(bss_4)($a0)
/* 149C */ lw     $gp, 0x18($sp)
/* 14A0 */ lw     $ra, 0x1C($sp)
/* 14A4 */ addiu  $sp, $sp, 0x28
/* 14A8 */ jr     $ra
/* 14AC */ nop

# export 5
glabel IMSnow_getModelFlags
/* 14B0 */ sw     $a0, 0x0($sp)
/* 14B4 */ addiu  $v0, $zero, 0x3
/* 14B8 */ jr     $ra
/* 14BC */ nop

# export 6
glabel IMSnow_getStateSize
/* 14C0 */ sw     $a0, 0x0($sp)
/* 14C4 */ sw     $a1, 0x4($sp)
/* 14C8 */ addiu  $v0, $zero, 0x3E4
/* 14CC */ jr     $ra
/* 14D0 */ nop

# export 7; side 1 or 2 on which the player stands, 0 for a rival's bike (flag 0x20)
# export 7
glabel IMSnow_tryMount
/* 14D4 */ sw     $a1, 0x4($sp)
/* 14D8 */ lw     $v1, 0xB8($a0)
/* 14DC */ lbu    $t6, 0x3DD($v1)
/* 14E0 */ andi   $t7, $t6, 0x20
/* 14E4 */ beql   $t7, $zero, .L14F8
/* 14E8 */ lbu    $v0, 0x3DB($v1)
/* 14EC */ jr     $ra
/* 14F0 */ or     $v0, $zero, $zero
/* 14F4 */ lbu    $v0, 0x3DB($v1)
.L14F8:
/* 14F8 */ jr     $ra
/* 14FC */ nop

# export 8; field 0x3DB
# export 8
glabel IMSnow_getMountSide
/* 1500 */ lw     $v1, 0xB8($a0)
/* 1504 */ lbu    $v0, 0x3DB($v1)
/* 1508 */ jr     $ra
/* 150C */ nop

# export 9; saved point 0x384
# export 9
glabel IMSnow_getSeatPos
/* 1510 */ lw     $v0, 0xB8($a0)
/* 1514 */ lwc1   $f4, 0x384($v0)
/* 1518 */ swc1   $f4, 0x0($a1)
/* 151C */ lwc1   $f6, 0x388($v0)
/* 1520 */ swc1   $f6, 0x0($a2)
/* 1524 */ lwc1   $f8, 0x38C($v0)
/* 1528 */ swc1   $f8, 0x0($a3)
/* 152C */ jr     $ra
/* 1530 */ nop

# export 10; 2 when B is pressed and flag 8 (race) is off
# export 10
glabel IMSnow_checkDismount
/* 1534 */ lui    $gp, 0x0
/* 1538 */ ori    $gp, $gp, 0x0
/* 153C */ nop
/* 1540 */ addiu  $sp, $sp, -0x20
/* 1544 */ sw     $ra, 0x1C($sp)
/* 1548 */ sw     $gp, 0x18($sp)
/* 154C */ sw     $a1, 0x24($sp)
/* 1550 */ lw     $v0, 0xB8($a0)
/* 1554 */ lbu    $t6, 0x3DD($v0)
/* 1558 */ andi   $t7, $t6, 0x8
/* 155C */ beqz   $t7, .L156C
/* 1560 */ nop
/* 1564 */ b      .L1594
/* 1568 */ or     $v0, $zero, $zero
.L156C:
/* 156C */ lw     $t9, GOT_joyGetPressed($gp)
/* 1570 */ or     $a0, $zero, $zero
/* 1574 */ jalr   $t9
/* 1578 */ nop
/* 157C */ andi   $t8, $v0, 0x4000
/* 1580 */ bnez   $t8, .L1590
/* 1584 */ lw     $gp, 0x18($sp)
/* 1588 */ b      .L1594
/* 158C */ or     $v0, $zero, $zero
.L1590:
/* 1590 */ addiu  $v0, $zero, 0x2
.L1594:
/* 1594 */ lw     $ra, 0x1C($sp)
/* 1598 */ addiu  $sp, $sp, 0x20
/* 159C */ jr     $ra
/* 15A0 */ nop

# export 11; always 2
# export 11
glabel IMSnow_getDismountSide
/* 15A4 */ sw     $a0, 0x0($sp)
/* 15A8 */ addiu  $v0, $zero, 0x2
/* 15AC */ jr     $ra
/* 15B0 */ nop

# export 12; saved point 0x3A8, as in CRSnow (732)
# export 12
glabel IMSnow_getCameraFocus
/* 15B4 */ lw     $v0, 0xB8($a0)
/* 15B8 */ lwc1   $f4, 0x3A8($v0)
/* 15BC */ swc1   $f4, 0x0($a1)
/* 15C0 */ lwc1   $f6, 0x3AC($v0)
/* 15C4 */ swc1   $f6, 0x0($a2)
/* 15C8 */ lwc1   $f8, 0x3B0($v0)
/* 15CC */ swc1   $f8, 0x0($a3)
/* 15D0 */ jr     $ra
/* 15D4 */ nop

# export 13; field 0x3DE
# export 13
glabel IMSnow_getRideState
/* 15D8 */ lw     $v1, 0xB8($a0)
/* 15DC */ lb     $v0, 0x3DE($v1)
/* 15E0 */ jr     $ra
/* 15E4 */ nop

# export 14; stores the state, 2 (riding) also sets bit 0x42D
# export 14
glabel IMSnow_setRideState
/* 15E8 */ lui    $gp, 0x0
/* 15EC */ ori    $gp, $gp, 0x0
/* 15F0 */ nop
/* 15F4 */ addiu  $sp, $sp, -0x20
/* 15F8 */ sw     $ra, 0x1C($sp)
/* 15FC */ sw     $gp, 0x18($sp)
/* 1600 */ lw     $v0, 0xB8($a0)
/* 1604 */ addiu  $at, $zero, 0x2
/* 1608 */ bne    $a1, $at, .L1628
/* 160C */ sb     $a1, 0x3DE($v0)
/* 1610 */ lw     $t9, GOT_bitTableSet($gp)
/* 1614 */ addiu  $a0, $zero, 0x42D
/* 1618 */ addiu  $a1, $zero, 0x1
/* 161C */ jalr   $t9
/* 1620 */ nop
/* 1624 */ lw     $gp, 0x18($sp)
.L1628:
/* 1628 */ lw     $ra, 0x1C($sp)
/* 162C */ addiu  $sp, $sp, 0x20
/* 1630 */ jr     $ra
/* 1634 */ nop

# export 15; steering angle / 2500 limited to +-1, and its side
# export 15
glabel IMSnow_getSteerLean
/* 1638 */ lui    $gp, 0x0
/* 163C */ ori    $gp, $gp, 0x0
/* 1640 */ nop
/* 1644 */ lui    $at, 0x3F80
/* 1648 */ mtc1   $at, $f2
/* 164C */ nop
/* 1650 */ lw     $v0, 0xB8($a0)
/* 1654 */ lw     $at, GOT_ro($gp)
/* 1658 */ lh     $t6, 0x3C8($v0)
/* 165C */ lwc1   $f8, %lo(ro_30)($at)
/* 1660 */ lui    $at, 0xBF80
/* 1664 */ mtc1   $t6, $f4
/* 1668 */ nop
/* 166C */ cvt.s.w $f6, $f4
/* 1670 */ div.s  $f10, $f6, $f8
/* 1674 */ swc1   $f10, 0x0($a1)
/* 1678 */ lwc1   $f0, 0x0($a1)
/* 167C */ c.lt.s $f2, $f0
/* 1680 */ nop
/* 1684 */ bc1fl  .L1698
/* 1688 */ mtc1   $at, $f2
/* 168C */ b      .L16B0
/* 1690 */ swc1   $f2, 0x0($a1)
/* 1694 */ mtc1   $at, $f2
.L1698:
/* 1698 */ nop
/* 169C */ c.lt.s $f0, $f2
/* 16A0 */ nop
/* 16A4 */ bc1fl  .L16B4
/* 16A8 */ lh     $t7, 0x3C8($v0)
/* 16AC */ swc1   $f2, 0x0($a1)
.L16B0:
/* 16B0 */ lh     $t7, 0x3C8($v0)
.L16B4:
/* 16B4 */ slti   $t8, $t7, 0x0
/* 16B8 */ sw     $t8, 0x0($a2)
/* 16BC */ jr     $ra
/* 16C0 */ nop

# export 16; speed * 0.2 up to 1, and the constant 5
# export 16
glabel IMSnow_getRiderAnimSpeed
/* 16C4 */ lui    $gp, 0x0
/* 16C8 */ ori    $gp, $gp, 0x0
/* 16CC */ nop
/* 16D0 */ addiu  $sp, $sp, -0x20
/* 16D4 */ sw     $ra, 0x1C($sp)
/* 16D8 */ sw     $gp, 0x18($sp)
/* 16DC */ lui    $at, 0x40A0
/* 16E0 */ mtc1   $at, $f4
/* 16E4 */ lw     $v0, 0xB8($a0)
/* 16E8 */ swc1   $f4, 0x0($a1)
/* 16EC */ lwc1   $f2, 0x2B8($v0)
/* 16F0 */ lwc1   $f14, 0x2BC($v0)
/* 16F4 */ lwc1   $f0, 0x2C0($v0)
/* 16F8 */ mul.s  $f6, $f2, $f2
/* 16FC */ lw     $t9, GOT_sqrtf($gp)
/* 1700 */ mul.s  $f8, $f14, $f14
/* 1704 */ add.s  $f10, $f6, $f8
/* 1708 */ mul.s  $f16, $f0, $f0
/* 170C */ jalr   $t9
/* 1710 */ add.s  $f12, $f16, $f10
/* 1714 */ lw     $gp, 0x18($sp)
/* 1718 */ lui    $at, 0x3F80
/* 171C */ mtc1   $at, $f14
/* 1720 */ lw     $at, GOT_ro($gp)
/* 1724 */ lw     $ra, 0x1C($sp)
/* 1728 */ lwc1   $f18, %lo(ro_34)($at)
/* 172C */ mul.s  $f2, $f0, $f18
/* 1730 */ c.lt.s $f14, $f2
/* 1734 */ mov.s  $f12, $f2
/* 1738 */ bc1fl  .L1748
/* 173C */ mov.s  $f0, $f12
/* 1740 */ mov.s  $f12, $f14
/* 1744 */ mov.s  $f0, $f12
.L1748:
/* 1748 */ jr     $ra
/* 174C */ addiu  $sp, $sp, 0x20

# export 17; field 0x3DF, set from raceGetPosition
# export 17
glabel IMSnow_getRacePlace
/* 1750 */ lw     $v1, 0xB8($a0)
/* 1754 */ lb     $v0, 0x3DF($v1)
/* 1758 */ jr     $ra
/* 175C */ nop

# export 18; puts the bike on the track record 0xCB3 or 0xCA3 for its kind and resets it
# export 18
glabel IMSnow_placeOnTrackStart
/* 1760 */ lui    $gp, 0x0
/* 1764 */ ori    $gp, $gp, 0x0
/* 1768 */ nop
/* 176C */ addiu  $sp, $sp, -0x30
/* 1770 */ sw     $s0, 0x20($sp)
/* 1774 */ or     $s0, $a0, $zero
/* 1778 */ sw     $ra, 0x2C($sp)
/* 177C */ sw     $gp, 0x28($sp)
/* 1780 */ sw     $s1, 0x24($sp)
/* 1784 */ lh     $v0, 0x46($s0)
/* 1788 */ addiu  $at, $zero, 0x16C
/* 178C */ lw     $s1, 0xB8($s0)
/* 1790 */ beq    $v0, $at, .L17A4
/* 1794 */ or     $a1, $zero, $zero
/* 1798 */ addiu  $at, $zero, 0x16F
/* 179C */ beq    $v0, $at, .L17AC
/* 17A0 */ addiu  $a0, $zero, 0xCB3
.L17A4:
/* 17A4 */ b      .L17AC
/* 17A8 */ addiu  $a0, $zero, 0xCA3
.L17AC:
/* 17AC */ lw     $t9, GOT_trackFindRecord($gp)
/* 17B0 */ or     $a2, $zero, $zero
/* 17B4 */ or     $a3, $zero, $zero
/* 17B8 */ jalr   $t9
/* 17BC */ sw     $zero, 0x10($sp)
/* 17C0 */ beqz   $v0, .L184C
/* 17C4 */ lw     $gp, 0x28($sp)
/* 17C8 */ lwc1   $f4, 0x8($v0)
/* 17CC */ lw     $t9, GOT_text($gp)
/* 17D0 */ or     $a0, $s0, $zero
/* 17D4 */ swc1   $f4, 0xC($s0)
/* 17D8 */ lwc1   $f6, 0xC($v0)
/* 17DC */ addiu  $t9, $t9, %lo(IMSnow_resetCollision)
/* 17E0 */ or     $a1, $s1, $zero
/* 17E4 */ swc1   $f6, 0x10($s0)
/* 17E8 */ lwc1   $f8, 0x10($v0)
/* 17EC */ swc1   $f8, 0x14($s0)
/* 17F0 */ lbu    $t6, 0x29($v0)
/* 17F4 */ sll    $t7, $t6, 8
/* 17F8 */ jalr   $t9
/* 17FC */ sh     $t7, 0x0($s0)
/* 1800 */ lw     $gp, 0x28($sp)
/* 1804 */ or     $a0, $s0, $zero
/* 1808 */ addiu  $a1, $s1, 0x18
/* 180C */ lw     $t8, GOT_gDLL_race($gp)
/* 1810 */ or     $a2, $zero, $zero
/* 1814 */ lw     $t8, 0x0($t8)
/* 1818 */ lw     $t9, 0x0($t8)
/* 181C */ lw     $t9, 0x10($t9)  # gDLL_race[3]
/* 1820 */ jalr   $t9
/* 1824 */ nop
/* 1828 */ lwc1   $f10, 0xC($s0)
/* 182C */ lw     $gp, 0x28($sp)
/* 1830 */ swc1   $f10, 0xC($s1)
/* 1834 */ lwc1   $f16, 0x10($s0)
/* 1838 */ swc1   $f16, 0x10($s1)
/* 183C */ lwc1   $f18, 0x14($s0)
/* 1840 */ swc1   $f18, 0x14($s1)
/* 1844 */ lh     $t0, 0x0($s0)
/* 1848 */ sh     $t0, 0x0($s1)
.L184C:
/* 184C */ lw     $ra, 0x2C($sp)
/* 1850 */ lw     $s0, 0x20($sp)
/* 1854 */ lw     $s1, 0x24($sp)
/* 1858 */ jr     $ra
/* 185C */ addiu  $sp, $sp, 0x30

# does nothing
# export 19
glabel IMSnow_emptyExport19
/* 1860 */ sw     $a0, 0x0($sp)
/* 1864 */ sw     $a1, 0x4($sp)
/* 1868 */ jr     $ra
/* 186C */ nop

# called by print: snow particles by speed, wall scraping sound 0x292 with effect
glabel IMSnow_driveFx
/* 1870 */ lui    $gp, 0x0
/* 1874 */ ori    $gp, $gp, 0x0
/* 1878 */ nop
/* 187C */ addiu  $sp, $sp, -0xA8
/* 1880 */ sw     $s1, 0x2C($sp)
/* 1884 */ sw     $s0, 0x28($sp)
/* 1888 */ mtc1   $zero, $f2
/* 188C */ or     $s0, $a0, $zero
/* 1890 */ or     $s1, $a1, $zero
/* 1894 */ sw     $ra, 0x34($sp)
/* 1898 */ sw     $gp, 0x30($sp)
/* 189C */ sw     $a2, 0xB0($sp)
/* 18A0 */ sw     $a3, 0xB4($sp)
/* 18A4 */ lw     $t7, GOT_data($gp)
/* 18A8 */ addiu  $t6, $sp, 0x48
/* 18AC */ mov.s  $f0, $f2
/* 18B0 */ addiu  $t7, $t7, %lo(data_B0)
/* 18B4 */ lw     $at, 0x0($t7)
/* 18B8 */ lw     $t0, 0x4($t7)
/* 18BC */ addiu  $v1, $s1, 0x2AC
/* 18C0 */ sw     $at, 0x0($t6)
/* 18C4 */ sw     $t0, 0x4($t6)
/* 18C8 */ lw     $t0, 0xC($t7)
/* 18CC */ lw     $at, 0x8($t7)
/* 18D0 */ addiu  $a0, $sp, 0xA0
/* 18D4 */ sw     $t0, 0xC($t6)
/* 18D8 */ sw     $at, 0x8($t6)
/* 18DC */ lw     $t1, 0xB0($sp)
/* 18E0 */ lw     $t3, 0xB8($sp)
/* 18E4 */ lw     $t5, 0xBC($sp)
/* 18E8 */ lw     $t2, 0x0($t1)
/* 18EC */ addiu  $a1, $zero, 0xFF
/* 18F0 */ addiu  $a2, $zero, 0xFF
/* 18F4 */ sw     $t2, 0xA0($sp)
/* 18F8 */ lw     $t4, 0x0($t3)
/* 18FC */ addiu  $a3, $zero, 0xFF
/* 1900 */ addiu  $t8, $zero, 0xFF
/* 1904 */ sw     $t4, 0xA4($sp)
/* 1908 */ lw     $t9, 0x0($t5)
/* 190C */ sw     $t9, 0x9C($sp)
/* 1910 */ lwc1   $f4, 0x2C0($s1)
/* 1914 */ c.lt.s $f4, $f2
/* 1918 */ nop
/* 191C */ bc1fl  .L192C
/* 1920 */ swc1   $f0, 0x80($sp)
/* 1924 */ lwc1   $f0, 0x2C0($s1)
/* 1928 */ swc1   $f0, 0x80($sp)
.L192C:
/* 192C */ lwc1   $f6, 0x14($v1)
/* 1930 */ c.lt.s $f6, $f2
/* 1934 */ nop
/* 1938 */ bc1f   .L1944
/* 193C */ nop
/* 1940 */ lwc1   $f0, 0xC($v1)
.L1944:
/* 1944 */ lw     $t9, GOT_dlSetPrimColour($gp)
/* 1948 */ swc1   $f0, 0x78($sp)
/* 194C */ sw     $t8, 0x10($sp)
/* 1950 */ jalr   $t9
/* 1954 */ sw     $v1, 0x3C($sp)
/* 1958 */ lw     $v1, 0x3C($sp)
/* 195C */ lui    $at, 0xBF00
/* 1960 */ mtc1   $at, $f8
/* 1964 */ lwc1   $f0, 0x14($v1)
/* 1968 */ lw     $gp, 0x30($sp)
/* 196C */ c.lt.s $f0, $f8
/* 1970 */ nop
/* 1974 */ bc1fl  .L19C4
/* 1978 */ lui    $at, 0xBFC0
/* 197C */ lw     $t7, GOT_gDLL_partfx($gp)
/* 1980 */ addiu  $t6, $zero, -0x1
/* 1984 */ sw     $t6, 0x10($sp)
/* 1988 */ lw     $t7, 0x0($t7)
/* 198C */ sw     $zero, 0x14($sp)
/* 1990 */ sw     $v1, 0x3C($sp)
/* 1994 */ lw     $t0, 0x0($t7)
/* 1998 */ or     $a0, $s0, $zero
/* 199C */ addiu  $a1, $zero, 0x12E
/* 19A0 */ lw     $t9, 0x8($t0)  # gDLL_partfx[1]
/* 19A4 */ addiu  $a2, $sp, 0x6C
/* 19A8 */ addiu  $a3, $zero, 0x4
/* 19AC */ jalr   $t9
/* 19B0 */ nop
/* 19B4 */ lw     $v1, 0x3C($sp)
/* 19B8 */ lw     $gp, 0x30($sp)
/* 19BC */ lwc1   $f0, 0x14($v1)
/* 19C0 */ lui    $at, 0xBFC0
.L19C4:
/* 19C4 */ mtc1   $at, $f10
/* 19C8 */ nop
/* 19CC */ c.lt.s $f0, $f10
/* 19D0 */ nop
/* 19D4 */ bc1f   .L1A20
/* 19D8 */ nop
/* 19DC */ lw     $t2, GOT_gDLL_partfx($gp)
/* 19E0 */ addiu  $t1, $zero, -0x1
/* 19E4 */ sw     $t1, 0x10($sp)
/* 19E8 */ lw     $t2, 0x0($t2)
/* 19EC */ sw     $zero, 0x14($sp)
/* 19F0 */ sw     $v1, 0x3C($sp)
/* 19F4 */ lw     $t3, 0x0($t2)
/* 19F8 */ or     $a0, $s0, $zero
/* 19FC */ addiu  $a1, $zero, 0x12F
/* 1A00 */ lw     $t9, 0x8($t3)  # gDLL_partfx[1]
/* 1A04 */ addiu  $a2, $sp, 0x6C
/* 1A08 */ addiu  $a3, $zero, 0x4
/* 1A0C */ jalr   $t9
/* 1A10 */ nop
/* 1A14 */ lw     $v1, 0x3C($sp)
/* 1A18 */ lw     $gp, 0x30($sp)
/* 1A1C */ lwc1   $f0, 0x14($v1)
.L1A20:
/* 1A20 */ lw     $at, GOT_ro($gp)
/* 1A24 */ lwc1   $f16, %lo(ro_38)($at)
/* 1A28 */ c.lt.s $f0, $f16
/* 1A2C */ nop
/* 1A30 */ bc1fl  .L1A74
/* 1A34 */ lb     $t6, 0x2EF($s1)
/* 1A38 */ lw     $t5, GOT_gDLL_partfx($gp)
/* 1A3C */ addiu  $t4, $zero, -0x1
/* 1A40 */ sw     $t4, 0x10($sp)
/* 1A44 */ lw     $t5, 0x0($t5)
/* 1A48 */ sw     $zero, 0x14($sp)
/* 1A4C */ or     $a0, $s0, $zero
/* 1A50 */ lw     $t8, 0x0($t5)
/* 1A54 */ addiu  $a1, $zero, 0x130
/* 1A58 */ addiu  $a2, $sp, 0x6C
/* 1A5C */ lw     $t9, 0x8($t8)  # gDLL_partfx[1]
/* 1A60 */ addiu  $a3, $zero, 0x4
/* 1A64 */ jalr   $t9
/* 1A68 */ nop
/* 1A6C */ lw     $gp, 0x30($sp)
/* 1A70 */ lb     $t6, 0x2EF($s1)
.L1A74:
/* 1A74 */ or     $v1, $zero, $zero
/* 1A78 */ blez   $t6, .L1A84
/* 1A7C */ nop
/* 1A80 */ addiu  $v1, $zero, 0xA
.L1A84:
/* 1A84 */ beql   $v1, $zero, .L1ADC
/* 1A88 */ lui    $at, 0x3F80
.L1A8C:
/* 1A8C */ lw     $t0, GOT_gDLL_partfx($gp)
/* 1A90 */ addiu  $t7, $zero, -0x1
/* 1A94 */ sw     $t7, 0x10($sp)
/* 1A98 */ lw     $t0, 0x0($t0)
/* 1A9C */ sw     $zero, 0x14($sp)
/* 1AA0 */ sw     $v1, 0x68($sp)
/* 1AA4 */ lw     $t1, 0x0($t0)
/* 1AA8 */ or     $a0, $s0, $zero
/* 1AAC */ addiu  $a1, $zero, 0x131
/* 1AB0 */ lw     $t9, 0x8($t1)  # gDLL_partfx[1]
/* 1AB4 */ or     $a2, $zero, $zero
/* 1AB8 */ addiu  $a3, $zero, 0x4
/* 1ABC */ jalr   $t9
/* 1AC0 */ nop
/* 1AC4 */ lw     $v1, 0x68($sp)
/* 1AC8 */ lw     $gp, 0x30($sp)
/* 1ACC */ addiu  $v1, $v1, -0x1
/* 1AD0 */ bnez   $v1, .L1A8C
/* 1AD4 */ nop
/* 1AD8 */ lui    $at, 0x3F80
.L1ADC:
/* 1ADC */ mtc1   $at, $f18
/* 1AE0 */ lw     $t3, GOT_D_8008C950($gp)
/* 1AE4 */ sh     $zero, 0x6C($sp)
/* 1AE8 */ sh     $zero, 0x6E($sp)
/* 1AEC */ sh     $zero, 0x70($sp)
/* 1AF0 */ swc1   $f18, 0x74($sp)
/* 1AF4 */ lh     $t2, 0x3D8($s1)
/* 1AF8 */ lbu    $t3, 0x0($t3)
/* 1AFC */ lw     $at, GOT_ro($gp)
/* 1B00 */ lwc1   $f4, 0x398($s1)
/* 1B04 */ subu   $t4, $t2, $t3
/* 1B08 */ sh     $t4, 0x3D8($s1)
/* 1B0C */ lwc1   $f6, %lo(ro_3C)($at)
/* 1B10 */ c.lt.s $f4, $f6
/* 1B14 */ nop
/* 1B18 */ bc1fl  .L1E88
/* 1B1C */ lh     $t6, 0x3D8($s1)
/* 1B20 */ lw     $t9, GOT_mathRnd($gp)
/* 1B24 */ or     $a0, $zero, $zero
/* 1B28 */ addiu  $a1, $zero, 0x9B
/* 1B2C */ jalr   $t9
/* 1B30 */ nop
/* 1B34 */ lw     $gp, 0x30($sp)
/* 1B38 */ lw     $t5, 0x4C($sp)
/* 1B3C */ or     $a0, $zero, $zero
/* 1B40 */ lw     $t9, GOT_mathRnd($gp)
/* 1B44 */ addu   $t8, $t5, $v0
/* 1B48 */ sw     $t8, 0x4C($sp)
/* 1B4C */ jalr   $t9
/* 1B50 */ addiu  $a1, $zero, 0x9B
/* 1B54 */ lw     $t6, 0x50($sp)
/* 1B58 */ mtc1   $zero, $f8
/* 1B5C */ lui    $at, 0x41A8
/* 1B60 */ addu   $t7, $t6, $v0
/* 1B64 */ sw     $t7, 0x50($sp)
/* 1B68 */ lwc1   $f10, 0x398($s1)
/* 1B6C */ mtc1   $at, $f18
/* 1B70 */ lw     $gp, 0x30($sp)
/* 1B74 */ sub.s  $f16, $f8, $f10
/* 1B78 */ mul.s  $f4, $f16, $f18
/* 1B7C */ trunc.w.s $f6, $f4
/* 1B80 */ mfc1   $t1, $f6
/* 1B84 */ nop
/* 1B88 */ sw     $t1, 0x44($sp)
/* 1B8C */ lb     $v1, 0x3E1($s1)
/* 1B90 */ andi   $t9, $v1, 0xF
/* 1B94 */ beqz   $t9, .L1CA0
/* 1B98 */ andi   $t3, $v1, 0x2
/* 1B9C */ lh     $t2, 0x3D8($s1)
/* 1BA0 */ bgtz   $t2, .L1CA0
/* 1BA4 */ nop
/* 1BA8 */ lwc1   $f8, 0x32C($s1)
/* 1BAC */ lwc1   $f10, 0x18($s0)
/* 1BB0 */ lw     $t5, GOT_data($gp)
/* 1BB4 */ addiu  $t3, $zero, -0x1
/* 1BB8 */ sub.s  $f16, $f8, $f10
/* 1BBC */ lw     $t5, %lo(data_A8)($t5)
/* 1BC0 */ addiu  $t4, $sp, 0x48
/* 1BC4 */ or     $a0, $s0, $zero
/* 1BC8 */ swc1   $f16, 0x78($sp)
/* 1BCC */ lwc1   $f4, 0x1C($s0)
/* 1BD0 */ lwc1   $f18, 0x330($s1)
/* 1BD4 */ or     $a1, $zero, $zero
/* 1BD8 */ addiu  $a2, $sp, 0x6C
/* 1BDC */ sub.s  $f6, $f18, $f4
/* 1BE0 */ addiu  $a3, $zero, 0x1
/* 1BE4 */ swc1   $f6, 0x7C($sp)
/* 1BE8 */ lwc1   $f10, 0x20($s0)
/* 1BEC */ lwc1   $f8, 0x334($s1)
/* 1BF0 */ sw     $t4, 0x14($sp)
/* 1BF4 */ sw     $t3, 0x10($sp)
/* 1BF8 */ sub.s  $f16, $f8, $f10
/* 1BFC */ swc1   $f16, 0x80($sp)
/* 1C00 */ lw     $t8, 0x0($t5)
/* 1C04 */ lw     $t9, 0x4($t8)
/* 1C08 */ jalr   $t9
/* 1C0C */ nop
/* 1C10 */ lw     $gp, 0x30($sp)
/* 1C14 */ sw     $zero, 0x10($sp)
/* 1C18 */ sw     $zero, 0x14($sp)
/* 1C1C */ lw     $t6, GOT_gDLL_amsfx($gp)
/* 1C20 */ sw     $zero, 0x18($sp)
/* 1C24 */ lw     $a3, GOT_bss($gp)
/* 1C28 */ lw     $t6, 0x0($t6)
/* 1C2C */ or     $a0, $s0, $zero
/* 1C30 */ addiu  $a1, $zero, 0x292
/* 1C34 */ lw     $t7, 0x0($t6)
/* 1C38 */ lbu    $a2, 0x47($sp)
/* 1C3C */ addiu  $a3, $a3, %lo(bss_20)
/* 1C40 */ lw     $t9, 0xC($t7)  # gDLL_amsfx[2]
/* 1C44 */ jalr   $t9
/* 1C48 */ nop
/* 1C4C */ lw     $t0, 0x44($sp)
/* 1C50 */ lui    $at, 0x42FE
/* 1C54 */ mtc1   $at, $f6
/* 1C58 */ mtc1   $t0, $f18
/* 1C5C */ lw     $gp, 0x30($sp)
/* 1C60 */ lui    $at, 0x3F00
/* 1C64 */ cvt.s.w $f4, $f18
/* 1C68 */ lw     $t1, GOT_gDLL_amsfx($gp)
/* 1C6C */ mtc1   $at, $f10
/* 1C70 */ lw     $a0, GOT_bss($gp)
/* 1C74 */ lw     $t1, 0x0($t1)
/* 1C78 */ div.s  $f8, $f4, $f6
/* 1C7C */ lw     $t2, 0x0($t1)
/* 1C80 */ lw     $a0, %lo(bss_20)($a0)
/* 1C84 */ lw     $t9, 0x18($t2)  # gDLL_amsfx[5]
/* 1C88 */ add.s  $f16, $f8, $f10
/* 1C8C */ mfc1   $a1, $f16
/* 1C90 */ jalr   $t9
/* 1C94 */ nop
/* 1C98 */ b      .L1E84
/* 1C9C */ lw     $gp, 0x30($sp)
.L1CA0:
/* 1CA0 */ beqz   $t3, .L1D94
/* 1CA4 */ andi   $t5, $v1, 0x4
/* 1CA8 */ lh     $t4, 0x3D8($s1)
/* 1CAC */ bgtz   $t4, .L1D94
/* 1CB0 */ nop
/* 1CB4 */ lwc1   $f18, 0x338($s1)
/* 1CB8 */ lw     $t6, GOT_data($gp)
/* 1CBC */ addiu  $t5, $zero, -0x1
/* 1CC0 */ swc1   $f18, 0x78($sp)
/* 1CC4 */ lwc1   $f4, 0x33C($s1)
/* 1CC8 */ lw     $t6, %lo(data_A8)($t6)
/* 1CCC */ addiu  $t8, $sp, 0x48
/* 1CD0 */ swc1   $f4, 0x7C($sp)
/* 1CD4 */ lwc1   $f6, 0x340($s1)
/* 1CD8 */ sw     $t8, 0x14($sp)
/* 1CDC */ sw     $t5, 0x10($sp)
/* 1CE0 */ swc1   $f6, 0x80($sp)
/* 1CE4 */ lw     $t7, 0x0($t6)
/* 1CE8 */ or     $a0, $s0, $zero
/* 1CEC */ or     $a1, $zero, $zero
/* 1CF0 */ lw     $t9, 0x4($t7)
/* 1CF4 */ addiu  $a2, $sp, 0x6C
/* 1CF8 */ addiu  $a3, $zero, 0x1
/* 1CFC */ jalr   $t9
/* 1D00 */ nop
/* 1D04 */ lw     $gp, 0x30($sp)
/* 1D08 */ sw     $zero, 0x10($sp)
/* 1D0C */ sw     $zero, 0x14($sp)
/* 1D10 */ lw     $t0, GOT_gDLL_amsfx($gp)
/* 1D14 */ sw     $zero, 0x18($sp)
/* 1D18 */ lw     $a3, GOT_bss($gp)
/* 1D1C */ lw     $t0, 0x0($t0)
/* 1D20 */ or     $a0, $s0, $zero
/* 1D24 */ addiu  $a1, $zero, 0x292
/* 1D28 */ lw     $t1, 0x0($t0)
/* 1D2C */ lbu    $a2, 0x47($sp)
/* 1D30 */ addiu  $a3, $a3, %lo(bss_20)
/* 1D34 */ lw     $t9, 0xC($t1)  # gDLL_amsfx[2]
/* 1D38 */ jalr   $t9
/* 1D3C */ nop
/* 1D40 */ lw     $t2, 0x44($sp)
/* 1D44 */ lui    $at, 0x42FE
/* 1D48 */ mtc1   $at, $f16
/* 1D4C */ mtc1   $t2, $f8
/* 1D50 */ lw     $gp, 0x30($sp)
/* 1D54 */ lui    $at, 0x3F00
/* 1D58 */ cvt.s.w $f10, $f8
/* 1D5C */ lw     $t3, GOT_gDLL_amsfx($gp)
/* 1D60 */ mtc1   $at, $f4
/* 1D64 */ lw     $a0, GOT_bss($gp)
/* 1D68 */ lw     $t3, 0x0($t3)
/* 1D6C */ div.s  $f18, $f10, $f16
/* 1D70 */ lw     $t4, 0x0($t3)
/* 1D74 */ lw     $a0, %lo(bss_20)($a0)
/* 1D78 */ lw     $t9, 0x18($t4)  # gDLL_amsfx[5]
/* 1D7C */ add.s  $f6, $f18, $f4
/* 1D80 */ mfc1   $a1, $f6
/* 1D84 */ jalr   $t9
/* 1D88 */ nop
/* 1D8C */ b      .L1E84
/* 1D90 */ lw     $gp, 0x30($sp)
.L1D94:
/* 1D94 */ beql   $t5, $zero, .L1E88
/* 1D98 */ lh     $t6, 0x3D8($s1)
/* 1D9C */ lh     $t8, 0x3D8($s1)
/* 1DA0 */ bgtzl  $t8, .L1E88
/* 1DA4 */ lh     $t6, 0x3D8($s1)
/* 1DA8 */ lwc1   $f8, 0x344($s1)
/* 1DAC */ lw     $t0, GOT_data($gp)
/* 1DB0 */ addiu  $t6, $zero, -0x1
/* 1DB4 */ swc1   $f8, 0x78($sp)
/* 1DB8 */ lwc1   $f10, 0x348($s1)
/* 1DBC */ lw     $t0, %lo(data_A8)($t0)
/* 1DC0 */ addiu  $t7, $sp, 0x48
/* 1DC4 */ swc1   $f10, 0x7C($sp)
/* 1DC8 */ lwc1   $f16, 0x34C($s1)
/* 1DCC */ sw     $t7, 0x14($sp)
/* 1DD0 */ sw     $t6, 0x10($sp)
/* 1DD4 */ swc1   $f16, 0x80($sp)
/* 1DD8 */ lw     $t1, 0x0($t0)
/* 1DDC */ or     $a0, $s0, $zero
/* 1DE0 */ or     $a1, $zero, $zero
/* 1DE4 */ lw     $t9, 0x4($t1)
/* 1DE8 */ addiu  $a2, $sp, 0x6C
/* 1DEC */ addiu  $a3, $zero, 0x1
/* 1DF0 */ jalr   $t9
/* 1DF4 */ nop
/* 1DF8 */ lw     $gp, 0x30($sp)
/* 1DFC */ sw     $zero, 0x10($sp)
/* 1E00 */ sw     $zero, 0x14($sp)
/* 1E04 */ lw     $t2, GOT_gDLL_amsfx($gp)
/* 1E08 */ sw     $zero, 0x18($sp)
/* 1E0C */ lw     $a3, GOT_bss($gp)
/* 1E10 */ lw     $t2, 0x0($t2)
/* 1E14 */ or     $a0, $s0, $zero
/* 1E18 */ addiu  $a1, $zero, 0x292
/* 1E1C */ lw     $t3, 0x0($t2)
/* 1E20 */ lbu    $a2, 0x47($sp)
/* 1E24 */ addiu  $a3, $a3, %lo(bss_20)
/* 1E28 */ lw     $t9, 0xC($t3)  # gDLL_amsfx[2]
/* 1E2C */ jalr   $t9
/* 1E30 */ nop
/* 1E34 */ lw     $t4, 0x44($sp)
/* 1E38 */ lui    $at, 0x42FE
/* 1E3C */ mtc1   $at, $f6
/* 1E40 */ mtc1   $t4, $f18
/* 1E44 */ lw     $gp, 0x30($sp)
/* 1E48 */ lui    $at, 0x3F00
/* 1E4C */ cvt.s.w $f4, $f18
/* 1E50 */ lw     $t5, GOT_gDLL_amsfx($gp)
/* 1E54 */ mtc1   $at, $f10
/* 1E58 */ lw     $a0, GOT_bss($gp)
/* 1E5C */ lw     $t5, 0x0($t5)
/* 1E60 */ div.s  $f8, $f4, $f6
/* 1E64 */ lw     $t8, 0x0($t5)
/* 1E68 */ lw     $a0, %lo(bss_20)($a0)
/* 1E6C */ lw     $t9, 0x18($t8)  # gDLL_amsfx[5]
/* 1E70 */ add.s  $f16, $f8, $f10
/* 1E74 */ mfc1   $a1, $f16
/* 1E78 */ jalr   $t9
/* 1E7C */ nop
/* 1E80 */ lw     $gp, 0x30($sp)
.L1E84:
/* 1E84 */ lh     $t6, 0x3D8($s1)
.L1E88:
/* 1E88 */ addiu  $t7, $zero, 0x1E
/* 1E8C */ bgtzl  $t6, .L1E9C
/* 1E90 */ lw     $t0, 0xA0($sp)
/* 1E94 */ sh     $t7, 0x3D8($s1)
/* 1E98 */ lw     $t0, 0xA0($sp)
.L1E9C:
/* 1E9C */ lw     $t1, 0xB0($sp)
/* 1EA0 */ sw     $t0, 0x0($t1)
/* 1EA4 */ lw     $t3, 0xB8($sp)
/* 1EA8 */ lw     $t2, 0xA4($sp)
/* 1EAC */ sw     $t2, 0x0($t3)
/* 1EB0 */ lw     $t5, 0xBC($sp)
/* 1EB4 */ lw     $t4, 0x9C($sp)
/* 1EB8 */ sw     $t4, 0x0($t5)
/* 1EBC */ lw     $ra, 0x34($sp)
/* 1EC0 */ lw     $s0, 0x28($sp)
/* 1EC4 */ lw     $s1, 0x2C($sp)
/* 1EC8 */ jr     $ra
/* 1ECC */ addiu  $sp, $sp, 0xA8

# sets mass 90, gravity -11, friction and drag values used by the movement step
glabel IMSnow_initDriveValues
/* 1ED0 */ lui    $gp, 0x0
/* 1ED4 */ ori    $gp, $gp, 0x0
/* 1ED8 */ nop
/* 1EDC */ lui    $at, 0x42B4
/* 1EE0 */ lw     $v0, GOT_bss($gp)
/* 1EE4 */ mtc1   $at, $f2
/* 1EE8 */ lui    $at, 0x3F80
/* 1EEC */ mtc1   $at, $f12
/* 1EF0 */ mtc1   $zero, $f14
/* 1EF4 */ sw     $a0, 0x0($sp)
/* 1EF8 */ addiu  $v0, $v0, %lo(bss_8)
/* 1EFC */ div.s  $f0, $f12, $f2
/* 1F00 */ lui    $at, 0xC130
/* 1F04 */ mtc1   $at, $f4
/* 1F08 */ lw     $at, GOT_ro($gp)
/* 1F0C */ swc1   $f2, 0x1C($a1)
/* 1F10 */ swc1   $f4, 0x28($a1)
/* 1F14 */ swc1   $f0, 0x20($a1)
/* 1F18 */ lwc1   $f6, %lo(ro_40)($at)
/* 1F1C */ lui    $at, 0x4150
/* 1F20 */ mtc1   $at, $f8
/* 1F24 */ lw     $at, GOT_ro($gp)
/* 1F28 */ swc1   $f6, 0x2C($a1)
/* 1F2C */ swc1   $f8, 0x30($a1)
/* 1F30 */ lwc1   $f10, %lo(ro_44)($at)
/* 1F34 */ mul.s  $f16, $f0, $f10
/* 1F38 */ swc1   $f16, 0x18($a1)
/* 1F3C */ swc1   $f14, 0xC($v0)
/* 1F40 */ swc1   $f14, 0x10($v0)
/* 1F44 */ swc1   $f14, 0x14($v0)
/* 1F48 */ swc1   $f12, 0x8($v0)
/* 1F4C */ jr     $ra
/* 1F50 */ nop

# player bike, one step: acceleration, gravity, friction, drag, collision, slope angles
glabel IMSnow_movePlayerBike
/* 1F54 */ lui    $gp, 0x0
/* 1F58 */ ori    $gp, $gp, 0x0
/* 1F5C */ nop
/* 1F60 */ addiu  $sp, $sp, -0x180
/* 1F64 */ sw     $s1, 0x2C($sp)
/* 1F68 */ sw     $s0, 0x28($sp)
/* 1F6C */ or     $s0, $a2, $zero
/* 1F70 */ or     $s1, $a1, $zero
/* 1F74 */ sw     $ra, 0x34($sp)
/* 1F78 */ sw     $gp, 0x30($sp)
/* 1F7C */ sw     $a0, 0x180($sp)
/* 1F80 */ sw     $a3, 0x18C($sp)
/* 1F84 */ lb     $t6, 0x3DA($s1)
/* 1F88 */ lui    $at, 0x4000
/* 1F8C */ mtc1   $at, $f12
/* 1F90 */ beqz   $t6, .L1FE4
/* 1F94 */ lui    $at, 0xC000
/* 1F98 */ lwc1   $f4, 0xC($s0)
/* 1F9C */ lwc1   $f6, 0x380($s1)
/* 1FA0 */ lwc1   $f10, 0x10($s0)
/* 1FA4 */ mul.s  $f8, $f4, $f6
/* 1FA8 */ swc1   $f8, 0xC($s0)
/* 1FAC */ lwc1   $f4, 0x380($s1)
/* 1FB0 */ lwc1   $f8, 0x14($s0)
/* 1FB4 */ mul.s  $f6, $f10, $f4
/* 1FB8 */ swc1   $f6, 0x10($s0)
/* 1FBC */ lwc1   $f10, 0x380($s1)
/* 1FC0 */ mul.s  $f4, $f8, $f10
/* 1FC4 */ swc1   $f4, 0x14($s0)
/* 1FC8 */ lb     $t7, 0x3DA($s1)
/* 1FCC */ addiu  $t8, $t7, -0x1
/* 1FD0 */ sb     $t8, 0x3DA($s1)
/* 1FD4 */ lb     $t9, 0x3DA($s1)
/* 1FD8 */ bgezl  $t9, .L1FE8
/* 1FDC */ lwc1   $f14, 0xC($s0)
/* 1FE0 */ sb     $zero, 0x3DA($s1)
.L1FE4:
/* 1FE4 */ lwc1   $f14, 0xC($s0)
.L1FE8:
/* 1FE8 */ mtc1   $at, $f0
/* 1FEC */ lui    $at, 0x4080
/* 1FF0 */ c.lt.s $f12, $f14
/* 1FF4 */ nop
/* 1FF8 */ bc1fl  .L200C
/* 1FFC */ c.lt.s $f14, $f0
/* 2000 */ swc1   $f12, 0xC($s0)
/* 2004 */ lwc1   $f14, 0xC($s0)
/* 2008 */ c.lt.s $f14, $f0
.L200C:
/* 200C */ mtc1   $at, $f14
/* 2010 */ lui    $at, 0xC080
/* 2014 */ mtc1   $at, $f2
/* 2018 */ bc1fl  .L2028
/* 201C */ lwc1   $f0, 0x10($s0)
/* 2020 */ swc1   $f0, 0xC($s0)
/* 2024 */ lwc1   $f0, 0x10($s0)
.L2028:
/* 2028 */ c.lt.s $f14, $f0
/* 202C */ nop
/* 2030 */ bc1fl  .L2044
/* 2034 */ c.lt.s $f0, $f2
/* 2038 */ swc1   $f14, 0x10($s0)
/* 203C */ lwc1   $f0, 0x10($s0)
/* 2040 */ c.lt.s $f0, $f2
.L2044:
/* 2044 */ nop
/* 2048 */ bc1fl  .L2058
/* 204C */ lwc1   $f2, 0x14($s0)
/* 2050 */ swc1   $f2, 0x10($s0)
/* 2054 */ lwc1   $f2, 0x14($s0)
.L2058:
/* 2058 */ c.lt.s $f12, $f2
/* 205C */ nop
/* 2060 */ bc1f   .L2070
/* 2064 */ nop
/* 2068 */ swc1   $f12, 0x14($s0)
/* 206C */ lwc1   $f2, 0x14($s0)
.L2070:
/* 2070 */ lw     $at, GOT_ro($gp)
/* 2074 */ lwc1   $f0, %lo(ro_48)($at)
/* 2078 */ c.lt.s $f2, $f0
/* 207C */ nop
/* 2080 */ bc1f   .L208C
/* 2084 */ nop
/* 2088 */ swc1   $f0, 0x14($s0)
.L208C:
/* 208C */ lw     $a1, GOT_bss($gp)
/* 2090 */ lh     $t1, 0x3CC($s1)
/* 2094 */ addiu  $a0, $sp, 0x140
/* 2098 */ addiu  $a1, $a1, %lo(bss_8)
/* 209C */ sh     $t1, 0x0($a1)
/* 20A0 */ lh     $t2, 0x3CE($s1)
/* 20A4 */ sh     $t2, 0x2($a1)
/* 20A8 */ lh     $t3, 0x3D0($s1)
/* 20AC */ sh     $t3, 0x4($a1)
/* 20B0 */ lw     $t9, GOT_mtxfFromTransform($gp)
/* 20B4 */ jalr   $t9
/* 20B8 */ nop
/* 20BC */ lw     $gp, 0x30($sp)
/* 20C0 */ lh     $t4, 0x3CC($s1)
/* 20C4 */ addiu  $a0, $sp, 0x100
/* 20C8 */ lw     $a1, GOT_bss($gp)
/* 20CC */ negu   $t5, $t4
/* 20D0 */ addiu  $a1, $a1, %lo(bss_8)
/* 20D4 */ sh     $t5, 0x0($a1)
/* 20D8 */ lh     $t6, 0x3CE($s1)
/* 20DC */ negu   $t7, $t6
/* 20E0 */ sh     $t7, 0x2($a1)
/* 20E4 */ lh     $t8, 0x3D0($s1)
/* 20E8 */ negu   $t9, $t8
/* 20EC */ sh     $t9, 0x4($a1)
/* 20F0 */ lw     $t9, GOT_mtxfFromInverseTransform($gp)
/* 20F4 */ jalr   $t9
/* 20F8 */ nop
/* 20FC */ lbu    $t1, 0x3DD($s1)
/* 2100 */ mtc1   $zero, $f16
/* 2104 */ lw     $gp, 0x30($sp)
/* 2108 */ andi   $t2, $t1, 0x4
/* 210C */ bnez   $t2, .L21A8
/* 2110 */ addiu  $a0, $sp, 0x100
/* 2114 */ lb     $t3, 0x2EF($s1)
/* 2118 */ lui    $at, 0x4270
/* 211C */ mtc1   $at, $f10
/* 2120 */ negu   $t4, $t3
/* 2124 */ mtc1   $t4, $f6
/* 2128 */ lui    $at, 0x3F80
/* 212C */ mtc1   $at, $f4
/* 2130 */ cvt.s.w $f8, $f6
/* 2134 */ lui    $at, 0xBF80
/* 2138 */ div.s  $f0, $f8, $f10
/* 213C */ c.lt.s $f4, $f0
/* 2140 */ nop
/* 2144 */ bc1fl  .L2160
/* 2148 */ mtc1   $at, $f2
/* 214C */ lui    $at, 0x3F80
/* 2150 */ mtc1   $at, $f0
/* 2154 */ b      .L217C
/* 2158 */ lui    $at, 0x45C0
/* 215C */ mtc1   $at, $f2
.L2160:
/* 2160 */ nop
/* 2164 */ c.lt.s $f0, $f2
/* 2168 */ nop
/* 216C */ bc1fl  .L217C
/* 2170 */ lui    $at, 0x45C0
/* 2174 */ mov.s  $f0, $f2
/* 2178 */ lui    $at, 0x45C0
.L217C:
/* 217C */ mtc1   $at, $f6
/* 2180 */ lh     $v0, 0x3D2($s1)
/* 2184 */ mul.s  $f0, $f0, $f6
/* 2188 */ trunc.w.s $f8, $f0
/* 218C */ mfc1   $t6, $f8
/* 2190 */ nop
/* 2194 */ subu   $t7, $t6, $v0
/* 2198 */ sra    $t8, $t7, 5
/* 219C */ addu   $t9, $v0, $t8
/* 21A0 */ b      .L21C0
/* 21A4 */ sh     $t9, 0x3D2($s1)
.L21A8:
/* 21A8 */ lh     $v0, 0x3D2($s1)
/* 21AC */ beqz   $v0, .L21C0
/* 21B0 */ negu   $t1, $v0
/* 21B4 */ sra    $t2, $t1, 5
/* 21B8 */ subu   $t3, $v0, $t2
/* 21BC */ sh     $t3, 0x3D2($s1)
.L21C0:
/* 21C0 */ lwc1   $f10, 0x28($s0)
/* 21C4 */ lwc1   $f4, 0x1C($s0)
/* 21C8 */ lw     $t9, GOT_mtxfTransformPoint($gp)
/* 21CC */ mfc1   $a1, $f16
/* 21D0 */ mul.s  $f6, $f10, $f4
/* 21D4 */ mfc1   $a3, $f16
/* 21D8 */ addiu  $t4, $sp, 0x94
/* 21DC */ addiu  $t5, $sp, 0x98
/* 21E0 */ addiu  $t6, $sp, 0x9C
/* 21E4 */ sw     $t6, 0x18($sp)
/* 21E8 */ sw     $t5, 0x14($sp)
/* 21EC */ mfc1   $a2, $f6
/* 21F0 */ jalr   $t9
/* 21F4 */ sw     $t4, 0x10($sp)
/* 21F8 */ lb     $v0, 0x2EF($s1)
/* 21FC */ mtc1   $zero, $f16
/* 2200 */ lw     $gp, 0x30($sp)
/* 2204 */ bgez   $v0, .L222C
/* 2208 */ addiu  $a0, $sp, 0x140
/* 220C */ mtc1   $v0, $f8
/* 2210 */ lui    $at, 0x4080
/* 2214 */ mtc1   $at, $f6
/* 2218 */ cvt.s.w $f10, $f8
/* 221C */ neg.s  $f4, $f10
/* 2220 */ mul.s  $f2, $f4, $f6
/* 2224 */ b      .L224C
/* 2228 */ lwc1   $f8, 0x20($s0)
.L222C:
/* 222C */ mtc1   $v0, $f8
/* 2230 */ lui    $at, 0x40C0
/* 2234 */ mtc1   $at, $f6
/* 2238 */ cvt.s.w $f10, $f8
/* 223C */ neg.s  $f4, $f10
/* 2240 */ mul.s  $f2, $f4, $f6
/* 2244 */ nop
/* 2248 */ lwc1   $f8, 0x20($s0)
.L224C:
/* 224C */ mul.s  $f0, $f8, $f2
/* 2250 */ c.lt.s $f0, $f16
/* 2254 */ nop
/* 2258 */ bc1fl  .L2284
/* 225C */ lwc1   $f2, 0x14($s0)
/* 2260 */ lw     $at, GOT_ro($gp)
/* 2264 */ lwc1   $f10, 0x14($s0)
/* 2268 */ lwc1   $f4, %lo(ro_4C)($at)
/* 226C */ mul.s  $f6, $f0, $f4
/* 2270 */ add.s  $f8, $f10, $f6
/* 2274 */ swc1   $f8, 0x14($s0)
/* 2278 */ b      .L22C4
/* 227C */ lwc1   $f2, 0x14($s0)
/* 2280 */ lwc1   $f2, 0x14($s0)
.L2284:
/* 2284 */ c.le.s $f2, $f16
/* 2288 */ nop
/* 228C */ bc1fl  .L22C8
/* 2290 */ lwc1   $f14, 0x18($s0)
/* 2294 */ lw     $at, GOT_ro($gp)
/* 2298 */ lwc1   $f4, %lo(ro_50)($at)
/* 229C */ mul.s  $f10, $f0, $f4
/* 22A0 */ add.s  $f6, $f2, $f10
/* 22A4 */ swc1   $f6, 0x14($s0)
/* 22A8 */ lwc1   $f2, 0x14($s0)
/* 22AC */ c.lt.s $f16, $f2
/* 22B0 */ nop
/* 22B4 */ bc1fl  .L22C8
/* 22B8 */ lwc1   $f14, 0x18($s0)
/* 22BC */ swc1   $f16, 0x14($s0)
/* 22C0 */ lwc1   $f2, 0x14($s0)
.L22C4:
/* 22C4 */ lwc1   $f14, 0x18($s0)
.L22C8:
/* 22C8 */ lwc1   $f8, 0x94($sp)
/* 22CC */ addiu  $v1, $s1, 0x4C
/* 22D0 */ mul.s  $f4, $f8, $f14
/* 22D4 */ swc1   $f4, 0x0($s0)
/* 22D8 */ lwc1   $f10, 0x98($sp)
/* 22DC */ mul.s  $f6, $f10, $f14
/* 22E0 */ lwc1   $f10, 0x0($s0)
/* 22E4 */ swc1   $f6, 0x4($s0)
/* 22E8 */ lwc1   $f8, 0x9C($sp)
/* 22EC */ lwc1   $f6, 0xC($s0)
/* 22F0 */ mul.s  $f4, $f8, $f14
/* 22F4 */ add.s  $f8, $f10, $f6
/* 22F8 */ lwc1   $f10, 0x10($s0)
/* 22FC */ swc1   $f8, 0xC($s0)
/* 2300 */ swc1   $f4, 0x8($s0)
/* 2304 */ lwc1   $f4, 0x4($s0)
/* 2308 */ lwc1   $f8, 0x8($s0)
/* 230C */ add.s  $f6, $f4, $f10
/* 2310 */ add.s  $f4, $f8, $f2
/* 2314 */ swc1   $f6, 0x10($s0)
/* 2318 */ swc1   $f4, 0x14($s0)
/* 231C */ lb     $t7, 0x25D($v1)
/* 2320 */ beql   $t7, $zero, .L249C
/* 2324 */ lb     $t8, 0x3E0($s1)
/* 2328 */ lwc1   $f2, 0x14($s0)
/* 232C */ lwc1   $f10, 0x2C($s0)
/* 2330 */ lwc1   $f6, 0x98($sp)
/* 2334 */ c.lt.s $f2, $f16
/* 2338 */ mul.s  $f0, $f10, $f6
/* 233C */ bc1fl  .L2360
/* 2340 */ c.lt.s $f16, $f0
/* 2344 */ c.lt.s $f0, $f16
/* 2348 */ nop
/* 234C */ bc1f   .L2370
/* 2350 */ nop
/* 2354 */ b      .L2370
/* 2358 */ neg.s  $f0, $f0
/* 235C */ c.lt.s $f16, $f0
.L2360:
/* 2360 */ nop
/* 2364 */ bc1f   .L2370
/* 2368 */ nop
/* 236C */ neg.s  $f0, $f0
.L2370:
/* 2370 */ mul.s  $f0, $f0, $f14
/* 2374 */ c.lt.s $f2, $f16
/* 2378 */ nop
/* 237C */ bc1f   .L23A4
/* 2380 */ add.s  $f12, $f2, $f0
/* 2384 */ c.lt.s $f16, $f12
/* 2388 */ nop
/* 238C */ bc1f   .L239C
/* 2390 */ nop
/* 2394 */ b      .L23C0
/* 2398 */ swc1   $f16, 0x14($s0)
.L239C:
/* 239C */ b      .L23C0
/* 23A0 */ swc1   $f12, 0x14($s0)
.L23A4:
/* 23A4 */ c.lt.s $f12, $f16
/* 23A8 */ nop
/* 23AC */ bc1fl  .L23C0
/* 23B0 */ swc1   $f12, 0x14($s0)
/* 23B4 */ b      .L23C0
/* 23B8 */ swc1   $f16, 0x14($s0)
/* 23BC */ swc1   $f12, 0x14($s0)
.L23C0:
/* 23C0 */ lwc1   $f2, 0x14($s0)
/* 23C4 */ lwc1   $f4, 0x98($sp)
/* 23C8 */ c.lt.s $f2, $f16
/* 23CC */ nop
/* 23D0 */ bc1fl  .L23E4
/* 23D4 */ mov.s  $f12, $f2
/* 23D8 */ b      .L23E4
/* 23DC */ neg.s  $f12, $f2
/* 23E0 */ mov.s  $f12, $f2
.L23E4:
/* 23E4 */ lwc1   $f8, 0x2C($s0)
/* 23E8 */ lui    $at, 0x4080
/* 23EC */ mtc1   $at, $f6
/* 23F0 */ mul.s  $f10, $f8, $f4
/* 23F4 */ lwc1   $f14, 0xC($s0)
/* 23F8 */ mul.s  $f8, $f12, $f12
/* 23FC */ c.lt.s $f14, $f16
/* 2400 */ add.s  $f4, $f6, $f8
/* 2404 */ mul.s  $f0, $f10, $f4
/* 2408 */ bc1fl  .L242C
/* 240C */ c.lt.s $f16, $f0
/* 2410 */ c.lt.s $f0, $f16
/* 2414 */ nop
/* 2418 */ bc1fl  .L2440
/* 241C */ lwc1   $f6, 0x18($s0)
/* 2420 */ b      .L243C
/* 2424 */ neg.s  $f0, $f0
/* 2428 */ c.lt.s $f16, $f0
.L242C:
/* 242C */ nop
/* 2430 */ bc1fl  .L2440
/* 2434 */ lwc1   $f6, 0x18($s0)
/* 2438 */ neg.s  $f0, $f0
.L243C:
/* 243C */ lwc1   $f6, 0x18($s0)
.L2440:
/* 2440 */ c.lt.s $f14, $f16
/* 2444 */ mul.s  $f0, $f0, $f6
/* 2448 */ bc1f   .L2470
/* 244C */ add.s  $f2, $f14, $f0
/* 2450 */ c.lt.s $f16, $f2
/* 2454 */ nop
/* 2458 */ bc1f   .L2468
/* 245C */ nop
/* 2460 */ b      .L248C
/* 2464 */ swc1   $f16, 0xC($s0)
.L2468:
/* 2468 */ b      .L248C
/* 246C */ swc1   $f2, 0xC($s0)
.L2470:
/* 2470 */ c.lt.s $f2, $f16
/* 2474 */ nop
/* 2478 */ bc1fl  .L248C
/* 247C */ swc1   $f2, 0xC($s0)
/* 2480 */ b      .L248C
/* 2484 */ swc1   $f16, 0xC($s0)
/* 2488 */ swc1   $f2, 0xC($s0)
.L248C:
/* 248C */ sb     $zero, 0x3E0($s1)
/* 2490 */ b      .L24BC
/* 2494 */ sh     $zero, 0x3D2($s1)
/* 2498 */ lb     $t8, 0x3E0($s1)
.L249C:
/* 249C */ addiu  $t2, $zero, 0x64
/* 24A0 */ addiu  $t9, $t8, 0x1
/* 24A4 */ sb     $t9, 0x3E0($s1)
/* 24A8 */ lb     $t1, 0x3E0($s1)
/* 24AC */ slti   $at, $t1, 0x65
/* 24B0 */ bnel   $at, $zero, .L24C0
/* 24B4 */ lwc1   $f2, 0x14($s0)
/* 24B8 */ sb     $t2, 0x3E0($s1)
.L24BC:
/* 24BC */ lwc1   $f2, 0x14($s0)
.L24C0:
/* 24C0 */ lwc1   $f8, 0x30($s0)
/* 24C4 */ mul.s  $f12, $f2, $f2
/* 24C8 */ c.lt.s $f16, $f2
/* 24CC */ mul.s  $f0, $f8, $f12
/* 24D0 */ bc1fl  .L24E0
/* 24D4 */ lwc1   $f10, 0x18($s0)
/* 24D8 */ neg.s  $f0, $f0
/* 24DC */ lwc1   $f10, 0x18($s0)
.L24E0:
/* 24E0 */ c.lt.s $f2, $f16
/* 24E4 */ mul.s  $f0, $f0, $f10
/* 24E8 */ bc1f   .L2510
/* 24EC */ add.s  $f12, $f2, $f0
/* 24F0 */ c.lt.s $f16, $f12
/* 24F4 */ nop
/* 24F8 */ bc1f   .L2508
/* 24FC */ nop
/* 2500 */ b      .L252C
/* 2504 */ swc1   $f16, 0x14($s0)
.L2508:
/* 2508 */ b      .L252C
/* 250C */ swc1   $f12, 0x14($s0)
.L2510:
/* 2510 */ c.lt.s $f12, $f16
/* 2514 */ nop
/* 2518 */ bc1fl  .L252C
/* 251C */ swc1   $f12, 0x14($s0)
/* 2520 */ b      .L252C
/* 2524 */ swc1   $f16, 0x14($s0)
/* 2528 */ swc1   $f12, 0x14($s0)
.L252C:
/* 252C */ lw     $v0, 0x180($sp)
/* 2530 */ lw     $t9, GOT_mtxfTransformPoint($gp)
/* 2534 */ lw     $a1, 0xC($s0)
/* 2538 */ lw     $a2, 0x10($s0)
/* 253C */ lw     $a3, 0x14($s0)
/* 2540 */ addiu  $t3, $v0, 0x24
/* 2544 */ addiu  $t4, $v0, 0x28
/* 2548 */ addiu  $t5, $v0, 0x2C
/* 254C */ sw     $t5, 0x18($sp)
/* 2550 */ sw     $t4, 0x14($sp)
/* 2554 */ sw     $t3, 0x10($sp)
/* 2558 */ jalr   $t9
/* 255C */ sw     $v1, 0x44($sp)
/* 2560 */ lw     $gp, 0x30($sp)
/* 2564 */ lw     $a0, 0x180($sp)
/* 2568 */ lw     $at, GOT_ro($gp)
/* 256C */ lwc1   $f4, 0x24($a0)
/* 2570 */ lwc1   $f8, 0x28($a0)
/* 2574 */ lwc1   $f0, %lo(ro_54)($at)
/* 2578 */ mul.s  $f6, $f4, $f0
/* 257C */ lwc1   $f4, 0x2C($a0)
/* 2580 */ mul.s  $f10, $f8, $f0
/* 2584 */ swc1   $f6, 0x24($a0)
/* 2588 */ mul.s  $f6, $f4, $f0
/* 258C */ lw     $a1, 0x24($a0)
/* 2590 */ swc1   $f10, 0x28($a0)
/* 2594 */ lw     $a2, 0x28($a0)
/* 2598 */ swc1   $f6, 0x2C($a0)
/* 259C */ lw     $t9, GOT_objMove($gp)
/* 25A0 */ lw     $a3, 0x2C($a0)
/* 25A4 */ jalr   $t9
/* 25A8 */ nop
/* 25AC */ lw     $t7, 0x190($sp)
/* 25B0 */ lw     $gp, 0x30($sp)
/* 25B4 */ lw     $t6, 0x44($sp)
/* 25B8 */ beqz   $t7, .L29EC
/* 25BC */ lui    $at, 0x3F80
/* 25C0 */ mtc1   $at, $f8
/* 25C4 */ lwc1   $f10, 0x18C($sp)
/* 25C8 */ lw     $t9, GOT_text($gp)
/* 25CC */ lw     $a0, 0x180($sp)
/* 25D0 */ div.s  $f4, $f8, $f10
/* 25D4 */ addiu  $t9, $t9, %lo(IMSnow_collideWalls)
/* 25D8 */ or     $a1, $s1, $zero
/* 25DC */ or     $a2, $t6, $zero
/* 25E0 */ jalr   $t9
/* 25E4 */ swc1   $f4, 0xA4($sp)
/* 25E8 */ lw     $gp, 0x30($sp)
/* 25EC */ lw     $a0, 0x180($sp)
/* 25F0 */ lw     $a1, 0x44($sp)
/* 25F4 */ lw     $t8, GOT_gDLL_objcollide($gp)
/* 25F8 */ lw     $a2, GOT_D_8008C958($gp)
/* 25FC */ lw     $t8, 0x0($t8)
/* 2600 */ lw     $a2, 0x0($a2)
/* 2604 */ lw     $t9, 0x0($t8)
/* 2608 */ lw     $t9, 0x10($t9)  # gDLL_objcollide[3]
/* 260C */ jalr   $t9
/* 2610 */ nop
/* 2614 */ lw     $gp, 0x30($sp)
/* 2618 */ lw     $a0, 0x180($sp)
/* 261C */ lw     $a1, 0x44($sp)
/* 2620 */ lw     $t1, GOT_gDLL_objcollide($gp)
/* 2624 */ lw     $t1, 0x0($t1)
/* 2628 */ lw     $t2, 0x0($t1)
/* 262C */ lw     $t9, 0x14($t2)  # gDLL_objcollide[4]
/* 2630 */ jalr   $t9
/* 2634 */ nop
/* 2638 */ lw     $gp, 0x30($sp)
/* 263C */ lw     $a0, 0x180($sp)
/* 2640 */ lw     $a1, 0x44($sp)
/* 2644 */ lw     $t3, GOT_gDLL_objcollide($gp)
/* 2648 */ lw     $a2, 0x18C($sp)
/* 264C */ lw     $t3, 0x0($t3)
/* 2650 */ lw     $t4, 0x0($t3)
/* 2654 */ lw     $t9, 0x18($t4)  # gDLL_objcollide[5]
/* 2658 */ jalr   $t9
/* 265C */ nop
/* 2660 */ lw     $v0, 0x180($sp)
/* 2664 */ lwc1   $f12, 0xA4($sp)
/* 2668 */ lw     $gp, 0x30($sp)
/* 266C */ lwc1   $f6, 0xC($v0)
/* 2670 */ lwc1   $f8, 0x80($v0)
/* 2674 */ lwc1   $f4, 0x10($v0)
/* 2678 */ lw     $at, GOT_ro($gp)
/* 267C */ sub.s  $f10, $f6, $f8
/* 2680 */ lwc1   $f6, 0x84($v0)
/* 2684 */ lwc1   $f2, %lo(ro_58)($at)
/* 2688 */ addiu  $t5, $s0, 0xC
/* 268C */ sub.s  $f8, $f4, $f6
/* 2690 */ mul.s  $f0, $f10, $f12
/* 2694 */ lwc1   $f6, 0x88($v0)
/* 2698 */ lwc1   $f4, 0x14($v0)
/* 269C */ mul.s  $f10, $f8, $f12
/* 26A0 */ addiu  $t7, $s0, 0x10
/* 26A4 */ sub.s  $f8, $f4, $f6
/* 26A8 */ addiu  $t6, $s0, 0x14
/* 26AC */ swc1   $f0, 0x24($v0)
/* 26B0 */ addiu  $a0, $sp, 0x100
/* 26B4 */ swc1   $f10, 0x28($v0)
/* 26B8 */ mul.s  $f10, $f8, $f12
/* 26BC */ nop
/* 26C0 */ mul.s  $f4, $f0, $f2
/* 26C4 */ swc1   $f10, 0x2C($v0)
/* 26C8 */ lw     $t9, GOT_mtxfTransformPoint($gp)
/* 26CC */ swc1   $f4, 0x70($sp)
/* 26D0 */ lwc1   $f6, 0x28($v0)
/* 26D4 */ lw     $a1, 0x70($sp)
/* 26D8 */ mul.s  $f8, $f6, $f2
/* 26DC */ swc1   $f8, 0x74($sp)
/* 26E0 */ lwc1   $f10, 0x2C($v0)
/* 26E4 */ sw     $t6, 0x18($sp)
/* 26E8 */ sw     $t7, 0x14($sp)
/* 26EC */ mul.s  $f4, $f10, $f2
/* 26F0 */ sw     $t5, 0x10($sp)
/* 26F4 */ lw     $a2, 0x74($sp)
/* 26F8 */ swc1   $f4, 0x78($sp)
/* 26FC */ jalr   $t9
/* 2700 */ lw     $a3, 0x78($sp)
/* 2704 */ mtc1   $zero, $f16
/* 2708 */ lui    $at, 0x3F80
/* 270C */ mtc1   $at, $f18
/* 2710 */ lw     $t0, 0x44($sp)
/* 2714 */ swc1   $f16, 0x7C($sp)
/* 2718 */ swc1   $f16, 0x84($sp)
/* 271C */ swc1   $f18, 0x80($sp)
/* 2720 */ lb     $t8, 0x25C($t0)
/* 2724 */ lw     $gp, 0x30($sp)
/* 2728 */ or     $a0, $zero, $zero
/* 272C */ andi   $t1, $t8, 0xF
/* 2730 */ beqz   $t1, .L2748
/* 2734 */ or     $v1, $zero, $zero
/* 2738 */ lbu    $t2, 0x3DD($s1)
/* 273C */ ori    $t3, $t2, 0x4
/* 2740 */ b      .L2754
/* 2744 */ sb     $t3, 0x3DD($s1)
.L2748:
/* 2748 */ lbu    $t4, 0x3DD($s1)
/* 274C */ andi   $t9, $t4, 0xFFFB
/* 2750 */ sb     $t9, 0x3DD($s1)
.L2754:
/* 2754 */ addiu  $a1, $zero, 0x4
/* 2758 */ lb     $t5, 0x25C($t0)
.L275C:
/* 275C */ addiu  $t7, $zero, 0x1
/* 2760 */ sllv   $t6, $t7, $v1
/* 2764 */ and    $t8, $t5, $t6
/* 2768 */ beqz   $t8, .L27A8
/* 276C */ sll    $t1, $v1, 4
/* 2770 */ addu   $v0, $t0, $t1
/* 2774 */ lwc1   $f6, 0x68($v0)
/* 2778 */ lwc1   $f8, 0x7C($sp)
/* 277C */ addiu  $a0, $a0, 0x1
/* 2780 */ add.s  $f10, $f6, $f8
/* 2784 */ lwc1   $f6, 0x80($sp)
/* 2788 */ swc1   $f10, 0x7C($sp)
/* 278C */ lwc1   $f4, 0x6C($v0)
/* 2790 */ add.s  $f8, $f4, $f6
/* 2794 */ lwc1   $f4, 0x84($sp)
/* 2798 */ swc1   $f8, 0x80($sp)
/* 279C */ lwc1   $f10, 0x70($v0)
/* 27A0 */ add.s  $f6, $f10, $f4
/* 27A4 */ swc1   $f6, 0x84($sp)
.L27A8:
/* 27A8 */ addiu  $v1, $v1, 0x1
/* 27AC */ bnel   $v1, $a1, .L275C
/* 27B0 */ lb     $t5, 0x25C($t0)
/* 27B4 */ lui    $at, 0x3E80
/* 27B8 */ mtc1   $at, $f0
/* 27BC */ lwc1   $f14, 0x7C($sp)
/* 27C0 */ lwc1   $f12, 0x80($sp)
/* 27C4 */ lwc1   $f2, 0x84($sp)
/* 27C8 */ mul.s  $f14, $f14, $f0
/* 27CC */ nop
/* 27D0 */ mul.s  $f12, $f12, $f0
/* 27D4 */ nop
/* 27D8 */ mul.s  $f2, $f2, $f0
/* 27DC */ beqz   $a0, .L2818
/* 27E0 */ nop
/* 27E4 */ mtc1   $a0, $f8
/* 27E8 */ nop
/* 27EC */ cvt.s.w $f10, $f8
/* 27F0 */ div.s  $f0, $f18, $f10
/* 27F4 */ mul.s  $f14, $f14, $f0
/* 27F8 */ nop
/* 27FC */ mul.s  $f12, $f12, $f0
/* 2800 */ nop
/* 2804 */ mul.s  $f2, $f2, $f0
/* 2808 */ swc1   $f14, 0x7C($sp)
/* 280C */ swc1   $f12, 0x80($sp)
/* 2810 */ b      .L2824
/* 2814 */ swc1   $f2, 0x84($sp)
.L2818:
/* 2818 */ swc1   $f18, 0x80($sp)
/* 281C */ swc1   $f16, 0x84($sp)
/* 2820 */ swc1   $f16, 0x7C($sp)
.L2824:
/* 2824 */ lw     $a1, GOT_bss($gp)
/* 2828 */ lh     $t2, 0x3CC($s1)
/* 282C */ addiu  $s0, $sp, 0xC0
/* 2830 */ addiu  $a1, $a1, %lo(bss_8)
/* 2834 */ negu   $t3, $t2
/* 2838 */ sh     $t3, 0x0($a1)
/* 283C */ sh     $zero, 0x2($a1)
/* 2840 */ sh     $zero, 0x4($a1)
/* 2844 */ lw     $t9, GOT_mtxfFromInverseTransform($gp)
/* 2848 */ or     $a0, $s0, $zero
/* 284C */ jalr   $t9
/* 2850 */ nop
/* 2854 */ lw     $gp, 0x30($sp)
/* 2858 */ addiu  $t9, $sp, 0x80
/* 285C */ lwc1   $f14, 0x7C($sp)
/* 2860 */ sw     $t9, 0x14($sp)
/* 2864 */ lw     $t9, GOT_mtxfTransformPoint($gp)
/* 2868 */ addiu  $t4, $sp, 0x7C
/* 286C */ addiu  $t7, $sp, 0x84
/* 2870 */ mfc1   $a1, $f14
/* 2874 */ sw     $t7, 0x18($sp)
/* 2878 */ sw     $t4, 0x10($sp)
/* 287C */ or     $a0, $s0, $zero
/* 2880 */ lw     $a2, 0x80($sp)
/* 2884 */ jalr   $t9
/* 2888 */ lw     $a3, 0x84($sp)
/* 288C */ lw     $gp, 0x30($sp)
/* 2890 */ lwc1   $f12, 0x80($sp)
/* 2894 */ lwc1   $f14, 0x84($sp)
/* 2898 */ lw     $t9, GOT_arctan2f($gp)
/* 289C */ jalr   $t9
/* 28A0 */ nop
/* 28A4 */ lw     $gp, 0x30($sp)
/* 28A8 */ addiu  $s0, $zero, 0x4000
/* 28AC */ subu   $a0, $s0, $v0
/* 28B0 */ lw     $t9, GOT_arctan2f($gp)
/* 28B4 */ lwc1   $f14, 0x7C($sp)
/* 28B8 */ sw     $a0, 0x64($sp)
/* 28BC */ jalr   $t9
/* 28C0 */ lwc1   $f12, 0x80($sp)
/* 28C4 */ lh     $a1, 0x3CE($s1)
/* 28C8 */ lw     $a0, 0x64($sp)
/* 28CC */ subu   $a2, $s0, $v0
/* 28D0 */ andi   $t5, $a1, 0xFFFF
/* 28D4 */ ori    $at, $zero, 0x8001
/* 28D8 */ subu   $a0, $a0, $t5
/* 28DC */ negu   $a2, $a2
/* 28E0 */ mtc1   $zero, $f16
/* 28E4 */ slt    $at, $a0, $at
/* 28E8 */ or     $v1, $a2, $zero
/* 28EC */ bnez   $at, .L2900
/* 28F0 */ lw     $gp, 0x30($sp)
/* 28F4 */ lui    $at, 0xFFFF
/* 28F8 */ ori    $at, $at, 0x1
/* 28FC */ addu   $a0, $a0, $at
.L2900:
/* 2900 */ slti   $at, $a0, -0x8000
/* 2904 */ beqz   $at, .L2914
/* 2908 */ addiu  $t0, $zero, 0x3
/* 290C */ ori    $at, $zero, 0xFFFF
/* 2910 */ addu   $a0, $a0, $at
.L2914:
/* 2914 */ sra    $t8, $a0, 2
/* 2918 */ div    $zero, $t8, $t0
/* 291C */ lwc1   $f4, 0x18C($sp)
/* 2920 */ mflo   $t1
/* 2924 */ lh     $t9, 0x3D2($s1)
/* 2928 */ trunc.w.s $f6, $f4
/* 292C */ mfc1   $a3, $f6
/* 2930 */ bnez   $t0, .L293C
/* 2934 */ nop
/* 2938 */ break  7
.L293C:
/* 293C */ addiu  $at, $zero, -0x1
/* 2940 */ bne    $t0, $at, .L2954
/* 2944 */ lui    $at, 0x8000
/* 2948 */ bne    $t8, $at, .L2954
/* 294C */ nop
/* 2950 */ break  6
.L2954:
/* 2954 */ multu  $t1, $a3
/* 2958 */ ori    $at, $zero, 0x8001
/* 295C */ mflo   $t2
/* 2960 */ addu   $t3, $a1, $t2
/* 2964 */ sh     $t3, 0x3CE($s1)
/* 2968 */ lh     $t4, 0x3CE($s1)
/* 296C */ lw     $t5, 0x180($sp)
/* 2970 */ addu   $t7, $t4, $t9
/* 2974 */ sh     $t7, 0x2($t5)
/* 2978 */ lh     $v0, 0x3D0($s1)
/* 297C */ andi   $t6, $v0, 0xFFFF
/* 2980 */ subu   $v1, $a2, $t6
/* 2984 */ slt    $at, $v1, $at
/* 2988 */ bnez   $at, .L2998
/* 298C */ lui    $at, 0xFFFF
/* 2990 */ ori    $at, $at, 0x1
/* 2994 */ addu   $v1, $v1, $at
.L2998:
/* 2998 */ slti   $at, $v1, -0x8000
/* 299C */ beql   $at, $zero, .L29B0
/* 29A0 */ sra    $t8, $v1, 2
/* 29A4 */ ori    $at, $zero, 0xFFFF
/* 29A8 */ addu   $v1, $v1, $at
/* 29AC */ sra    $t8, $v1, 2
.L29B0:
/* 29B0 */ div    $zero, $t8, $t0
/* 29B4 */ mflo   $t1
/* 29B8 */ bnez   $t0, .L29C4
/* 29BC */ nop
/* 29C0 */ break  7
.L29C4:
/* 29C4 */ addiu  $at, $zero, -0x1
/* 29C8 */ bne    $t0, $at, .L29DC
/* 29CC */ lui    $at, 0x8000
/* 29D0 */ bne    $t8, $at, .L29DC
/* 29D4 */ nop
/* 29D8 */ break  6
.L29DC:
/* 29DC */ multu  $t1, $a3
/* 29E0 */ mflo   $t2
/* 29E4 */ addu   $t3, $v0, $t2
/* 29E8 */ sh     $t3, 0x3D0($s1)
.L29EC:
/* 29EC */ lb     $t4, 0x2EF($s1)
/* 29F0 */ lw     $at, GOT_ro($gp)
/* 29F4 */ lb     $t9, 0x2EE($s1)
/* 29F8 */ mtc1   $t4, $f8
/* 29FC */ lwc1   $f4, %lo(ro_5C)($at)
/* 2A00 */ lui    $at, 0x428C
/* 2A04 */ cvt.s.w $f10, $f8
/* 2A08 */ mtc1   $at, $f8
/* 2A0C */ lw     $at, GOT_ro($gp)
/* 2A10 */ lh     $t1, 0x3CC($s1)
/* 2A14 */ lbu    $t3, 0x3DD($s1)
/* 2A18 */ mul.s  $f6, $f10, $f4
/* 2A1C */ mtc1   $t9, $f4
/* 2A20 */ andi   $t4, $t3, 0x8
/* 2A24 */ sub.s  $f10, $f8, $f6
/* 2A28 */ cvt.s.w $f8, $f4
/* 2A2C */ lwc1   $f4, %lo(ro_60)($at)
/* 2A30 */ mul.s  $f6, $f8, $f10
/* 2A34 */ nop
/* 2A38 */ mul.s  $f8, $f6, $f4
/* 2A3C */ trunc.w.s $f10, $f8
/* 2A40 */ mfc1   $t8, $f10
/* 2A44 */ nop
/* 2A48 */ subu   $t2, $t1, $t8
/* 2A4C */ beqz   $t4, .L2B8C
/* 2A50 */ sh     $t2, 0x3CC($s1)
/* 2A54 */ lw     $t9, GOT_mathSinF($gp)
/* 2A58 */ lh     $a0, 0x3C6($s1)
/* 2A5C */ jalr   $t9
/* 2A60 */ nop
/* 2A64 */ lw     $gp, 0x30($sp)
/* 2A68 */ lh     $a0, 0x3C6($s1)
/* 2A6C */ swc1   $f0, 0x4C($sp)
/* 2A70 */ lw     $t9, GOT_mathCosF($gp)
/* 2A74 */ jalr   $t9
/* 2A78 */ nop
/* 2A7C */ lw     $gp, 0x30($sp)
/* 2A80 */ lh     $a0, 0x3CC($s1)
/* 2A84 */ swc1   $f0, 0x48($sp)
/* 2A88 */ lw     $t9, GOT_mathSinF($gp)
/* 2A8C */ jalr   $t9
/* 2A90 */ nop
/* 2A94 */ lw     $gp, 0x30($sp)
/* 2A98 */ lh     $a0, 0x3CC($s1)
/* 2A9C */ swc1   $f0, 0x54($sp)
/* 2AA0 */ lw     $t9, GOT_mathCosF($gp)
/* 2AA4 */ jalr   $t9
/* 2AA8 */ nop
/* 2AAC */ lwc1   $f2, 0x54($sp)
/* 2AB0 */ lwc1   $f14, 0x4C($sp)
/* 2AB4 */ lwc1   $f12, 0x48($sp)
/* 2AB8 */ mtc1   $zero, $f16
/* 2ABC */ mul.s  $f6, $f14, $f2
/* 2AC0 */ lw     $gp, 0x30($sp)
/* 2AC4 */ mul.s  $f4, $f12, $f0
/* 2AC8 */ add.s  $f8, $f6, $f4
/* 2ACC */ c.lt.s $f16, $f8
/* 2AD0 */ nop
/* 2AD4 */ bc1fl  .L2B90
/* 2AD8 */ lw     $ra, 0x34($sp)
/* 2ADC */ neg.s  $f10, $f14
/* 2AE0 */ mul.s  $f4, $f12, $f2
/* 2AE4 */ swc1   $f10, 0x40($sp)
/* 2AE8 */ lwc1   $f8, 0x40($sp)
/* 2AEC */ neg.s  $f6, $f12
/* 2AF0 */ mul.s  $f10, $f8, $f0
/* 2AF4 */ swc1   $f6, 0x44($sp)
/* 2AF8 */ lwc1   $f8, 0x44($sp)
/* 2AFC */ add.s  $f6, $f4, $f10
/* 2B00 */ mul.s  $f4, $f8, $f2
/* 2B04 */ nop
/* 2B08 */ mul.s  $f10, $f14, $f0
/* 2B0C */ add.s  $f4, $f4, $f10
/* 2B10 */ c.lt.s $f6, $f4
/* 2B14 */ nop
/* 2B18 */ bc1f   .L2B38
/* 2B1C */ nop
/* 2B20 */ lw     $t9, GOT_arctan2f($gp)
/* 2B24 */ mov.s  $f12, $f8
/* 2B28 */ jalr   $t9
/* 2B2C */ nop
/* 2B30 */ b      .L2B4C
/* 2B34 */ lw     $gp, 0x30($sp)
.L2B38:
/* 2B38 */ lw     $t9, GOT_arctan2f($gp)
/* 2B3C */ lwc1   $f14, 0x40($sp)
/* 2B40 */ jalr   $t9
/* 2B44 */ nop
/* 2B48 */ lw     $gp, 0x30($sp)
.L2B4C:
/* 2B4C */ lh     $a0, 0x3CC($s1)
/* 2B50 */ ori    $at, $zero, 0x8001
/* 2B54 */ andi   $t9, $a0, 0xFFFF
/* 2B58 */ subu   $v1, $v0, $t9
/* 2B5C */ slt    $at, $v1, $at
/* 2B60 */ bnez   $at, .L2B70
/* 2B64 */ lui    $at, 0xFFFF
/* 2B68 */ ori    $at, $at, 0x1
/* 2B6C */ addu   $v1, $v1, $at
.L2B70:
/* 2B70 */ slti   $at, $v1, -0x8000
/* 2B74 */ beqz   $at, .L2B80
/* 2B78 */ ori    $at, $zero, 0xFFFF
/* 2B7C */ addu   $v1, $v1, $at
.L2B80:
/* 2B80 */ sra    $t7, $v1, 3
/* 2B84 */ addu   $t5, $a0, $t7
/* 2B88 */ sh     $t5, 0x3CC($s1)
.L2B8C:
/* 2B8C */ lw     $ra, 0x34($sp)
.L2B90:
/* 2B90 */ lw     $s0, 0x28($sp)
/* 2B94 */ lw     $s1, 0x2C($sp)
/* 2B98 */ jr     $ra
/* 2B9C */ addiu  $sp, $sp, 0x180

# rival's bike (flag 0x20): shorter version of the same step without the wall test
glabel IMSnow_moveRivalBike
/* 2BA0 */ lui    $gp, 0x0
/* 2BA4 */ ori    $gp, $gp, 0x0
/* 2BA8 */ nop
/* 2BAC */ addiu  $sp, $sp, -0x160
/* 2BB0 */ sw     $s3, 0x34($sp)
/* 2BB4 */ sw     $s2, 0x30($sp)
/* 2BB8 */ sw     $s0, 0x28($sp)
/* 2BBC */ or     $s0, $a2, $zero
/* 2BC0 */ or     $s2, $a1, $zero
/* 2BC4 */ or     $s3, $a0, $zero
/* 2BC8 */ sw     $ra, 0x3C($sp)
/* 2BCC */ sw     $gp, 0x38($sp)
/* 2BD0 */ sw     $s1, 0x2C($sp)
/* 2BD4 */ sw     $a3, 0x16C($sp)
/* 2BD8 */ lb     $t6, 0x3DA($s2)
/* 2BDC */ lui    $at, 0x4000
/* 2BE0 */ mtc1   $at, $f2
/* 2BE4 */ beqz   $t6, .L2C38
/* 2BE8 */ lui    $at, 0xC000
/* 2BEC */ lwc1   $f4, 0xC($s0)
/* 2BF0 */ lwc1   $f6, 0x380($s2)
/* 2BF4 */ lwc1   $f10, 0x10($s0)
/* 2BF8 */ mul.s  $f8, $f4, $f6
/* 2BFC */ swc1   $f8, 0xC($s0)
/* 2C00 */ lwc1   $f4, 0x380($s2)
/* 2C04 */ lwc1   $f8, 0x14($s0)
/* 2C08 */ mul.s  $f6, $f10, $f4
/* 2C0C */ swc1   $f6, 0x10($s0)
/* 2C10 */ lwc1   $f10, 0x380($s2)
/* 2C14 */ mul.s  $f4, $f8, $f10
/* 2C18 */ swc1   $f4, 0x14($s0)
/* 2C1C */ lb     $t7, 0x3DA($s2)
/* 2C20 */ addiu  $t8, $t7, -0x1
/* 2C24 */ sb     $t8, 0x3DA($s2)
/* 2C28 */ lb     $t9, 0x3DA($s2)
/* 2C2C */ bgezl  $t9, .L2C3C
/* 2C30 */ lwc1   $f0, 0xC($s0)
/* 2C34 */ sb     $zero, 0x3DA($s2)
.L2C38:
/* 2C38 */ lwc1   $f0, 0xC($s0)
.L2C3C:
/* 2C3C */ mtc1   $at, $f12
/* 2C40 */ lui    $at, 0x4080
/* 2C44 */ c.lt.s $f2, $f0
/* 2C48 */ nop
/* 2C4C */ bc1fl  .L2C60
/* 2C50 */ c.lt.s $f0, $f12
/* 2C54 */ swc1   $f2, 0xC($s0)
/* 2C58 */ lwc1   $f0, 0xC($s0)
/* 2C5C */ c.lt.s $f0, $f12
.L2C60:
/* 2C60 */ nop
/* 2C64 */ bc1fl  .L2C74
/* 2C68 */ mtc1   $at, $f12
/* 2C6C */ swc1   $f12, 0xC($s0)
/* 2C70 */ mtc1   $at, $f12
.L2C74:
/* 2C74 */ lwc1   $f0, 0x10($s0)
/* 2C78 */ lui    $at, 0xC080
/* 2C7C */ c.lt.s $f12, $f0
/* 2C80 */ nop
/* 2C84 */ bc1fl  .L2C98
/* 2C88 */ mtc1   $at, $f12
/* 2C8C */ swc1   $f12, 0x10($s0)
/* 2C90 */ lwc1   $f0, 0x10($s0)
/* 2C94 */ mtc1   $at, $f12
.L2C98:
/* 2C98 */ nop
/* 2C9C */ c.lt.s $f0, $f12
/* 2CA0 */ nop
/* 2CA4 */ bc1fl  .L2CB4
/* 2CA8 */ lwc1   $f14, 0x14($s0)
/* 2CAC */ swc1   $f12, 0x10($s0)
/* 2CB0 */ lwc1   $f14, 0x14($s0)
.L2CB4:
/* 2CB4 */ c.lt.s $f2, $f14
/* 2CB8 */ nop
/* 2CBC */ bc1f   .L2CCC
/* 2CC0 */ nop
/* 2CC4 */ swc1   $f2, 0x14($s0)
/* 2CC8 */ lwc1   $f14, 0x14($s0)
.L2CCC:
/* 2CCC */ lw     $at, GOT_ro($gp)
/* 2CD0 */ lwc1   $f0, %lo(ro_64)($at)
/* 2CD4 */ c.lt.s $f14, $f0
/* 2CD8 */ nop
/* 2CDC */ bc1f   .L2CE8
/* 2CE0 */ nop
/* 2CE4 */ swc1   $f0, 0x14($s0)
.L2CE8:
/* 2CE8 */ lw     $a1, GOT_bss($gp)
/* 2CEC */ lh     $t1, 0x3CC($s2)
/* 2CF0 */ addiu  $a0, $sp, 0x11C
/* 2CF4 */ addiu  $a1, $a1, %lo(bss_8)
/* 2CF8 */ sh     $t1, 0x0($a1)
/* 2CFC */ lh     $t2, 0x3CE($s2)
/* 2D00 */ sh     $t2, 0x2($a1)
/* 2D04 */ lh     $t3, 0x3D0($s2)
/* 2D08 */ sh     $t3, 0x4($a1)
/* 2D0C */ lw     $t9, GOT_mtxfFromTransform($gp)
/* 2D10 */ jalr   $t9
/* 2D14 */ nop
/* 2D18 */ lw     $gp, 0x38($sp)
/* 2D1C */ lh     $t4, 0x3CC($s2)
/* 2D20 */ addiu  $a0, $sp, 0xDC
/* 2D24 */ lw     $a1, GOT_bss($gp)
/* 2D28 */ negu   $t5, $t4
/* 2D2C */ addiu  $a1, $a1, %lo(bss_8)
/* 2D30 */ sh     $t5, 0x0($a1)
/* 2D34 */ lh     $t6, 0x3CE($s2)
/* 2D38 */ negu   $t7, $t6
/* 2D3C */ sh     $t7, 0x2($a1)
/* 2D40 */ lh     $t8, 0x3D0($s2)
/* 2D44 */ negu   $t9, $t8
/* 2D48 */ sh     $t9, 0x4($a1)
/* 2D4C */ lw     $t9, GOT_mtxfFromInverseTransform($gp)
/* 2D50 */ jalr   $t9
/* 2D54 */ nop
/* 2D58 */ lwc1   $f6, 0x28($s0)
/* 2D5C */ lwc1   $f8, 0x1C($s0)
/* 2D60 */ lw     $gp, 0x38($sp)
/* 2D64 */ mtc1   $zero, $f18
/* 2D68 */ mul.s  $f10, $f6, $f8
/* 2D6C */ lw     $t9, GOT_mtxfTransformPoint($gp)
/* 2D70 */ addiu  $t1, $sp, 0x7C
/* 2D74 */ addiu  $t2, $sp, 0x80
/* 2D78 */ addiu  $t3, $sp, 0x84
/* 2D7C */ mfc1   $a1, $f18
/* 2D80 */ mfc1   $a3, $f18
/* 2D84 */ mfc1   $a2, $f10
/* 2D88 */ sw     $t3, 0x18($sp)
/* 2D8C */ sw     $t2, 0x14($sp)
/* 2D90 */ sw     $t1, 0x10($sp)
/* 2D94 */ jalr   $t9
/* 2D98 */ addiu  $a0, $sp, 0xDC
/* 2D9C */ lb     $t4, 0x2EF($s2)
/* 2DA0 */ lwc1   $f12, 0x18($s0)
/* 2DA4 */ lwc1   $f6, 0x14($s0)
/* 2DA8 */ mtc1   $t4, $f4
/* 2DAC */ lw     $gp, 0x38($sp)
/* 2DB0 */ addiu  $s1, $s2, 0x4C
/* 2DB4 */ cvt.s.w $f2, $f4
/* 2DB8 */ mtc1   $zero, $f18
/* 2DBC */ addiu  $a0, $sp, 0x11C
/* 2DC0 */ addiu  $t6, $s3, 0x24
/* 2DC4 */ addiu  $t7, $s3, 0x28
/* 2DC8 */ addiu  $t8, $s3, 0x2C
/* 2DCC */ neg.s  $f2, $f2
/* 2DD0 */ add.s  $f0, $f2, $f2
/* 2DD4 */ mul.s  $f0, $f0, $f12
/* 2DD8 */ add.s  $f8, $f6, $f0
/* 2DDC */ swc1   $f8, 0x14($s0)
/* 2DE0 */ lwc1   $f10, 0x7C($sp)
/* 2DE4 */ mul.s  $f4, $f10, $f12
/* 2DE8 */ swc1   $f4, 0x0($s0)
/* 2DEC */ lwc1   $f6, 0x80($sp)
/* 2DF0 */ mul.s  $f8, $f6, $f12
/* 2DF4 */ lwc1   $f6, 0x0($s0)
/* 2DF8 */ swc1   $f8, 0x4($s0)
/* 2DFC */ lwc1   $f10, 0x84($sp)
/* 2E00 */ lwc1   $f8, 0xC($s0)
/* 2E04 */ mul.s  $f4, $f10, $f12
/* 2E08 */ add.s  $f10, $f6, $f8
/* 2E0C */ lwc1   $f6, 0x10($s0)
/* 2E10 */ swc1   $f10, 0xC($s0)
/* 2E14 */ swc1   $f4, 0x8($s0)
/* 2E18 */ lwc1   $f4, 0x4($s0)
/* 2E1C */ lwc1   $f10, 0x8($s0)
/* 2E20 */ add.s  $f8, $f4, $f6
/* 2E24 */ lwc1   $f4, 0x14($s0)
/* 2E28 */ add.s  $f6, $f10, $f4
/* 2E2C */ swc1   $f8, 0x10($s0)
/* 2E30 */ swc1   $f6, 0x14($s0)
/* 2E34 */ lb     $t5, 0x25D($s1)
/* 2E38 */ beql   $t5, $zero, .L2EC0
/* 2E3C */ lwc1   $f14, 0x14($s0)
/* 2E40 */ lwc1   $f14, 0x14($s0)
/* 2E44 */ swc1   $f18, 0xC($s0)
/* 2E48 */ lwc1   $f10, 0x80($sp)
/* 2E4C */ c.lt.s $f14, $f18
/* 2E50 */ lwc1   $f8, 0x2C($s0)
/* 2E54 */ mul.s  $f2, $f8, $f10
/* 2E58 */ bc1fl  .L2E7C
/* 2E5C */ c.lt.s $f18, $f2
/* 2E60 */ c.lt.s $f2, $f18
/* 2E64 */ nop
/* 2E68 */ bc1fl  .L2E90
/* 2E6C */ lwc1   $f4, 0x18($s0)
/* 2E70 */ b      .L2E8C
/* 2E74 */ neg.s  $f2, $f2
/* 2E78 */ c.lt.s $f18, $f2
.L2E7C:
/* 2E7C */ nop
/* 2E80 */ bc1fl  .L2E90
/* 2E84 */ lwc1   $f4, 0x18($s0)
/* 2E88 */ neg.s  $f2, $f2
.L2E8C:
/* 2E8C */ lwc1   $f4, 0x18($s0)
.L2E90:
/* 2E90 */ mul.s  $f2, $f2, $f4
/* 2E94 */ add.s  $f0, $f14, $f2
/* 2E98 */ c.lt.s $f18, $f0
/* 2E9C */ nop
/* 2EA0 */ bc1fl  .L2EB8
/* 2EA4 */ swc1   $f0, 0x14($s0)
/* 2EA8 */ swc1   $f18, 0x14($s0)
/* 2EAC */ b      .L2EBC
/* 2EB0 */ lwc1   $f12, 0x18($s0)
/* 2EB4 */ swc1   $f0, 0x14($s0)
.L2EB8:
/* 2EB8 */ lwc1   $f12, 0x18($s0)
.L2EBC:
/* 2EBC */ lwc1   $f14, 0x14($s0)
.L2EC0:
/* 2EC0 */ lwc1   $f6, 0x30($s0)
/* 2EC4 */ mul.s  $f16, $f14, $f14
/* 2EC8 */ nop
/* 2ECC */ mul.s  $f2, $f6, $f16
/* 2ED0 */ nop
/* 2ED4 */ mul.s  $f2, $f2, $f12
/* 2ED8 */ add.s  $f0, $f14, $f2
/* 2EDC */ c.lt.s $f18, $f0
/* 2EE0 */ nop
/* 2EE4 */ bc1f   .L2EF4
/* 2EE8 */ nop
/* 2EEC */ b      .L2EF8
/* 2EF0 */ swc1   $f18, 0x14($s0)
.L2EF4:
/* 2EF4 */ swc1   $f0, 0x14($s0)
.L2EF8:
/* 2EF8 */ lw     $t9, GOT_mtxfTransformPoint($gp)
/* 2EFC */ lw     $a1, 0xC($s0)
/* 2F00 */ lw     $a2, 0x10($s0)
/* 2F04 */ lw     $a3, 0x14($s0)
/* 2F08 */ sw     $t8, 0x18($sp)
/* 2F0C */ sw     $t7, 0x14($sp)
/* 2F10 */ jalr   $t9
/* 2F14 */ sw     $t6, 0x10($sp)
/* 2F18 */ lw     $gp, 0x38($sp)
/* 2F1C */ lwc1   $f8, 0x24($s3)
/* 2F20 */ lwc1   $f4, 0x28($s3)
/* 2F24 */ lw     $at, GOT_ro($gp)
/* 2F28 */ or     $a0, $s3, $zero
/* 2F2C */ lwc1   $f0, %lo(ro_68)($at)
/* 2F30 */ mul.s  $f10, $f8, $f0
/* 2F34 */ lwc1   $f8, 0x2C($s3)
/* 2F38 */ mul.s  $f6, $f4, $f0
/* 2F3C */ swc1   $f10, 0x24($s3)
/* 2F40 */ mul.s  $f10, $f8, $f0
/* 2F44 */ lw     $a1, 0x24($s3)
/* 2F48 */ swc1   $f6, 0x28($s3)
/* 2F4C */ lw     $a2, 0x28($s3)
/* 2F50 */ swc1   $f10, 0x2C($s3)
/* 2F54 */ lw     $t9, GOT_objMove($gp)
/* 2F58 */ lw     $a3, 0x2C($s3)
/* 2F5C */ jalr   $t9
/* 2F60 */ nop
/* 2F64 */ lw     $t9, 0x170($sp)
/* 2F68 */ lw     $gp, 0x38($sp)
/* 2F6C */ lui    $at, 0x3F80
/* 2F70 */ beqz   $t9, .L333C
/* 2F74 */ lwc1   $f6, 0x16C($sp)
/* 2F78 */ mtc1   $at, $f4
/* 2F7C */ lw     $t1, GOT_gDLL_objcollide($gp)
/* 2F80 */ lw     $a2, GOT_D_8008C958($gp)
/* 2F84 */ div.s  $f8, $f4, $f6
/* 2F88 */ lw     $t1, 0x0($t1)
/* 2F8C */ or     $a0, $s3, $zero
/* 2F90 */ or     $a1, $s1, $zero
/* 2F94 */ lw     $a2, 0x0($a2)
/* 2F98 */ swc1   $f8, 0x8C($sp)
/* 2F9C */ lw     $t2, 0x0($t1)
/* 2FA0 */ lw     $t9, 0x10($t2)  # gDLL_objcollide[3]
/* 2FA4 */ jalr   $t9
/* 2FA8 */ nop
/* 2FAC */ lw     $gp, 0x38($sp)
/* 2FB0 */ or     $a0, $s3, $zero
/* 2FB4 */ or     $a1, $s1, $zero
/* 2FB8 */ lw     $t3, GOT_gDLL_objcollide($gp)
/* 2FBC */ lw     $t3, 0x0($t3)
/* 2FC0 */ lw     $t4, 0x0($t3)
/* 2FC4 */ lw     $t9, 0x14($t4)  # gDLL_objcollide[4]
/* 2FC8 */ jalr   $t9
/* 2FCC */ nop
/* 2FD0 */ lw     $gp, 0x38($sp)
/* 2FD4 */ or     $a0, $s3, $zero
/* 2FD8 */ or     $a1, $s1, $zero
/* 2FDC */ lw     $t5, GOT_gDLL_objcollide($gp)
/* 2FE0 */ lw     $a2, 0x16C($sp)
/* 2FE4 */ lw     $t5, 0x0($t5)
/* 2FE8 */ lw     $t6, 0x0($t5)
/* 2FEC */ lw     $t9, 0x18($t6)  # gDLL_objcollide[5]
/* 2FF0 */ jalr   $t9
/* 2FF4 */ nop
/* 2FF8 */ lwc1   $f10, 0xC($s3)
/* 2FFC */ lwc1   $f4, 0x80($s3)
/* 3000 */ lwc1   $f8, 0x10($s3)
/* 3004 */ lwc1   $f12, 0x8C($sp)
/* 3008 */ sub.s  $f6, $f10, $f4
/* 300C */ lwc1   $f10, 0x84($s3)
/* 3010 */ lw     $gp, 0x38($sp)
/* 3014 */ addiu  $t7, $s0, 0xC
/* 3018 */ sub.s  $f4, $f8, $f10
/* 301C */ mul.s  $f0, $f6, $f12
/* 3020 */ lwc1   $f10, 0x88($s3)
/* 3024 */ lwc1   $f8, 0x14($s3)
/* 3028 */ mul.s  $f6, $f4, $f12
/* 302C */ lw     $at, GOT_ro($gp)
/* 3030 */ sub.s  $f4, $f8, $f10
/* 3034 */ addiu  $t8, $s0, 0x10
/* 3038 */ lwc1   $f2, %lo(ro_6C)($at)
/* 303C */ swc1   $f0, 0x24($s3)
/* 3040 */ addiu  $t1, $s0, 0x14
/* 3044 */ swc1   $f6, 0x28($s3)
/* 3048 */ mul.s  $f6, $f4, $f12
/* 304C */ addiu  $a0, $sp, 0xDC
/* 3050 */ mul.s  $f8, $f0, $f2
/* 3054 */ swc1   $f6, 0x2C($s3)
/* 3058 */ lw     $t9, GOT_mtxfTransformPoint($gp)
/* 305C */ swc1   $f8, 0x64($sp)
/* 3060 */ lwc1   $f10, 0x28($s3)
/* 3064 */ lw     $a1, 0x64($sp)
/* 3068 */ mul.s  $f4, $f10, $f2
/* 306C */ swc1   $f4, 0x68($sp)
/* 3070 */ lwc1   $f6, 0x2C($s3)
/* 3074 */ sw     $t1, 0x18($sp)
/* 3078 */ sw     $t8, 0x14($sp)
/* 307C */ mul.s  $f8, $f6, $f2
/* 3080 */ sw     $t7, 0x10($sp)
/* 3084 */ lw     $a2, 0x68($sp)
/* 3088 */ swc1   $f8, 0x6C($sp)
/* 308C */ jalr   $t9
/* 3090 */ lw     $a3, 0x6C($sp)
/* 3094 */ mtc1   $zero, $f18
/* 3098 */ lui    $at, 0x3F80
/* 309C */ mtc1   $at, $f2
/* 30A0 */ swc1   $f18, 0x70($sp)
/* 30A4 */ swc1   $f18, 0x78($sp)
/* 30A8 */ swc1   $f2, 0x74($sp)
/* 30AC */ lb     $t2, 0x25C($s1)
/* 30B0 */ lw     $gp, 0x38($sp)
/* 30B4 */ or     $a0, $zero, $zero
/* 30B8 */ andi   $t3, $t2, 0xF
/* 30BC */ beqz   $t3, .L30D4
/* 30C0 */ or     $v1, $zero, $zero
/* 30C4 */ lbu    $t4, 0x3DD($s2)
/* 30C8 */ ori    $t5, $t4, 0x4
/* 30CC */ b      .L30E0
/* 30D0 */ sb     $t5, 0x3DD($s2)
.L30D4:
/* 30D4 */ lbu    $t6, 0x3DD($s2)
/* 30D8 */ andi   $t9, $t6, 0xFFFB
/* 30DC */ sb     $t9, 0x3DD($s2)
.L30E0:
/* 30E0 */ addiu  $a1, $zero, 0x4
/* 30E4 */ lb     $t7, 0x25C($s1)
.L30E8:
/* 30E8 */ addiu  $t8, $zero, 0x1
/* 30EC */ sllv   $t1, $t8, $v1
/* 30F0 */ and    $t2, $t7, $t1
/* 30F4 */ beqz   $t2, .L3134
/* 30F8 */ sll    $t3, $v1, 4
/* 30FC */ addu   $v0, $s1, $t3
/* 3100 */ lwc1   $f10, 0x68($v0)
/* 3104 */ lwc1   $f4, 0x70($sp)
/* 3108 */ addiu  $a0, $a0, 0x1
/* 310C */ add.s  $f6, $f10, $f4
/* 3110 */ lwc1   $f10, 0x74($sp)
/* 3114 */ swc1   $f6, 0x70($sp)
/* 3118 */ lwc1   $f8, 0x6C($v0)
/* 311C */ add.s  $f4, $f8, $f10
/* 3120 */ lwc1   $f8, 0x78($sp)
/* 3124 */ swc1   $f4, 0x74($sp)
/* 3128 */ lwc1   $f6, 0x70($v0)
/* 312C */ add.s  $f10, $f6, $f8
/* 3130 */ swc1   $f10, 0x78($sp)
.L3134:
/* 3134 */ addiu  $v1, $v1, 0x1
/* 3138 */ bnel   $v1, $a1, .L30E8
/* 313C */ lb     $t7, 0x25C($s1)
/* 3140 */ beql   $a0, $zero, .L3180
/* 3144 */ swc1   $f18, 0x70($sp)
/* 3148 */ mtc1   $a0, $f4
/* 314C */ lwc1   $f8, 0x70($sp)
/* 3150 */ cvt.s.w $f6, $f4
/* 3154 */ lwc1   $f4, 0x74($sp)
/* 3158 */ div.s  $f0, $f2, $f6
/* 315C */ mul.s  $f10, $f8, $f0
/* 3160 */ lwc1   $f8, 0x78($sp)
/* 3164 */ mul.s  $f6, $f4, $f0
/* 3168 */ swc1   $f10, 0x70($sp)
/* 316C */ mul.s  $f10, $f8, $f0
/* 3170 */ swc1   $f6, 0x74($sp)
/* 3174 */ b      .L3188
/* 3178 */ swc1   $f10, 0x78($sp)
/* 317C */ swc1   $f18, 0x70($sp)
.L3180:
/* 3180 */ swc1   $f2, 0x74($sp)
/* 3184 */ swc1   $f18, 0x78($sp)
.L3188:
/* 3188 */ lw     $a1, GOT_bss($gp)
/* 318C */ lh     $t4, 0x3CC($s2)
/* 3190 */ addiu  $s0, $sp, 0x9C
/* 3194 */ addiu  $a1, $a1, %lo(bss_8)
/* 3198 */ negu   $t5, $t4
/* 319C */ sh     $t5, 0x0($a1)
/* 31A0 */ sh     $zero, 0x2($a1)
/* 31A4 */ sh     $zero, 0x4($a1)
/* 31A8 */ lw     $t9, GOT_mtxfFromInverseTransform($gp)
/* 31AC */ or     $a0, $s0, $zero
/* 31B0 */ jalr   $t9
/* 31B4 */ nop
/* 31B8 */ lw     $gp, 0x38($sp)
/* 31BC */ addiu  $t9, $sp, 0x74
/* 31C0 */ sw     $t9, 0x14($sp)
/* 31C4 */ lw     $t9, GOT_mtxfTransformPoint($gp)
/* 31C8 */ addiu  $t6, $sp, 0x70
/* 31CC */ addiu  $t8, $sp, 0x78
/* 31D0 */ sw     $t8, 0x18($sp)
/* 31D4 */ sw     $t6, 0x10($sp)
/* 31D8 */ or     $a0, $s0, $zero
/* 31DC */ lw     $a1, 0x70($sp)
/* 31E0 */ lw     $a2, 0x74($sp)
/* 31E4 */ jalr   $t9
/* 31E8 */ lw     $a3, 0x78($sp)
/* 31EC */ lw     $gp, 0x38($sp)
/* 31F0 */ lwc1   $f12, 0x74($sp)
/* 31F4 */ lwc1   $f14, 0x78($sp)
/* 31F8 */ lw     $t9, GOT_arctan2f($gp)
/* 31FC */ jalr   $t9
/* 3200 */ nop
/* 3204 */ lw     $gp, 0x38($sp)
/* 3208 */ addiu  $s1, $zero, 0x4000
/* 320C */ subu   $s0, $s1, $v0
/* 3210 */ lw     $t9, GOT_arctan2f($gp)
/* 3214 */ lwc1   $f12, 0x74($sp)
/* 3218 */ lwc1   $f14, 0x70($sp)
/* 321C */ jalr   $t9
/* 3220 */ nop
/* 3224 */ lh     $a0, 0x3CE($s2)
/* 3228 */ ori    $a3, $zero, 0x8001
/* 322C */ subu   $a1, $s1, $v0
/* 3230 */ andi   $t7, $a0, 0xFFFF
/* 3234 */ subu   $s0, $s0, $t7
/* 3238 */ negu   $a1, $a1
/* 323C */ slt    $at, $s0, $a3
/* 3240 */ or     $v1, $a1, $zero
/* 3244 */ bnez   $at, .L3258
/* 3248 */ lw     $gp, 0x38($sp)
/* 324C */ lui    $at, 0xFFFF
/* 3250 */ ori    $at, $at, 0x1
/* 3254 */ addu   $s0, $s0, $at
.L3258:
/* 3258 */ slti   $at, $s0, -0x8000
/* 325C */ beqz   $at, .L326C
/* 3260 */ addiu  $t0, $zero, 0x3
/* 3264 */ ori    $at, $zero, 0xFFFF
/* 3268 */ addu   $s0, $s0, $at
.L326C:
/* 326C */ sra    $t2, $s0, 2
/* 3270 */ div    $zero, $t2, $t0
/* 3274 */ lwc1   $f4, 0x16C($sp)
/* 3278 */ mflo   $t3
/* 327C */ lh     $t9, 0x3D2($s2)
/* 3280 */ trunc.w.s $f6, $f4
/* 3284 */ mfc1   $a2, $f6
/* 3288 */ bnez   $t0, .L3294
/* 328C */ nop
/* 3290 */ break  7
.L3294:
/* 3294 */ addiu  $at, $zero, -0x1
/* 3298 */ bne    $t0, $at, .L32AC
/* 329C */ lui    $at, 0x8000
/* 32A0 */ bne    $t2, $at, .L32AC
/* 32A4 */ nop
/* 32A8 */ break  6
.L32AC:
/* 32AC */ multu  $t3, $a2
/* 32B0 */ mflo   $t4
/* 32B4 */ addu   $t5, $a0, $t4
/* 32B8 */ sh     $t5, 0x3CE($s2)
/* 32BC */ lh     $t6, 0x3CE($s2)
/* 32C0 */ addu   $t8, $t6, $t9
/* 32C4 */ sh     $t8, 0x2($s3)
/* 32C8 */ lh     $v0, 0x3D0($s2)
/* 32CC */ andi   $t7, $v0, 0xFFFF
/* 32D0 */ subu   $v1, $a1, $t7
/* 32D4 */ slt    $at, $v1, $a3
/* 32D8 */ bnez   $at, .L32E8
/* 32DC */ lui    $at, 0xFFFF
/* 32E0 */ ori    $at, $at, 0x1
/* 32E4 */ addu   $v1, $v1, $at
.L32E8:
/* 32E8 */ slti   $at, $v1, -0x8000
/* 32EC */ beql   $at, $zero, .L3300
/* 32F0 */ sra    $t1, $v1, 2
/* 32F4 */ ori    $at, $zero, 0xFFFF
/* 32F8 */ addu   $v1, $v1, $at
/* 32FC */ sra    $t1, $v1, 2
.L3300:
/* 3300 */ div    $zero, $t1, $t0
/* 3304 */ mflo   $t2
/* 3308 */ bnez   $t0, .L3314
/* 330C */ nop
/* 3310 */ break  7
.L3314:
/* 3314 */ addiu  $at, $zero, -0x1
/* 3318 */ bne    $t0, $at, .L332C
/* 331C */ lui    $at, 0x8000
/* 3320 */ bne    $t1, $at, .L332C
/* 3324 */ nop
/* 3328 */ break  6
.L332C:
/* 332C */ multu  $t2, $a2
/* 3330 */ mflo   $t3
/* 3334 */ addu   $t4, $v0, $t3
/* 3338 */ sh     $t4, 0x3D0($s2)
.L333C:
/* 333C */ lb     $t5, 0x2EF($s2)
/* 3340 */ lw     $at, GOT_ro($gp)
/* 3344 */ lb     $t6, 0x2EE($s2)
/* 3348 */ mtc1   $t5, $f8
/* 334C */ lwc1   $f4, %lo(ro_70)($at)
/* 3350 */ lui    $at, 0x428C
/* 3354 */ cvt.s.w $f10, $f8
/* 3358 */ mtc1   $at, $f8
/* 335C */ lw     $at, GOT_ro($gp)
/* 3360 */ lh     $t2, 0x3CC($s2)
/* 3364 */ mul.s  $f6, $f10, $f4
/* 3368 */ mtc1   $t6, $f4
/* 336C */ sub.s  $f10, $f8, $f6
/* 3370 */ cvt.s.w $f8, $f4
/* 3374 */ lwc1   $f4, %lo(ro_74)($at)
/* 3378 */ mul.s  $f6, $f8, $f10
/* 337C */ nop
/* 3380 */ mul.s  $f8, $f6, $f4
/* 3384 */ trunc.w.s $f10, $f8
/* 3388 */ mfc1   $t1, $f10
/* 338C */ nop
/* 3390 */ subu   $t3, $t2, $t1
/* 3394 */ sh     $t3, 0x3CC($s2)
/* 3398 */ lw     $ra, 0x3C($sp)
/* 339C */ lw     $s0, 0x28($sp)
/* 33A0 */ lw     $s1, 0x2C($sp)
/* 33A4 */ lw     $s2, 0x30($sp)
/* 33A8 */ lw     $s3, 0x34($sp)
/* 33AC */ jr     $ra
/* 33B0 */ addiu  $sp, $sp, 0x160

# stick x and y of the given sub-frame into 0xE/0xF
glabel IMSnow_readStick
/* 33B4 */ lui    $gp, 0x0
/* 33B8 */ ori    $gp, $gp, 0x0
/* 33BC */ nop
/* 33C0 */ addiu  $sp, $sp, -0x28
/* 33C4 */ sw     $a2, 0x30($sp)
/* 33C8 */ andi   $t6, $a2, 0xFF
/* 33CC */ or     $a2, $t6, $zero
/* 33D0 */ sw     $ra, 0x1C($sp)
/* 33D4 */ sw     $gp, 0x18($sp)
/* 33D8 */ sw     $a0, 0x28($sp)
/* 33DC */ sw     $a1, 0x2C($sp)
/* 33E0 */ sw     $a3, 0x34($sp)
/* 33E4 */ lw     $t9, GOT_joyGetStickXAt($gp)
/* 33E8 */ or     $a0, $a2, $zero
/* 33EC */ lw     $a1, 0x34($sp)
/* 33F0 */ jalr   $t9
/* 33F4 */ sw     $a2, 0x24($sp)
/* 33F8 */ lw     $t7, 0x2C($sp)
/* 33FC */ lw     $gp, 0x18($sp)
/* 3400 */ lw     $a0, 0x24($sp)
/* 3404 */ sb     $v0, 0xE($t7)
/* 3408 */ lw     $t9, GOT_joyGetStickYAt($gp)
/* 340C */ lw     $a1, 0x34($sp)
/* 3410 */ jalr   $t9
/* 3414 */ nop
/* 3418 */ lw     $t8, 0x2C($sp)
/* 341C */ lw     $gp, 0x18($sp)
/* 3420 */ sb     $v0, 0xF($t8)
/* 3424 */ lw     $ra, 0x1C($sp)
/* 3428 */ jr     $ra
/* 342C */ addiu  $sp, $sp, 0x28

# matrix from own angles and position, optional pitch, roll and steering
glabel IMSnow_buildMatrix
/* 3430 */ lui    $gp, 0x0
/* 3434 */ ori    $gp, $gp, 0x0
/* 3438 */ nop
/* 343C */ addiu  $sp, $sp, -0x38
/* 3440 */ sw     $ra, 0x1C($sp)
/* 3444 */ sw     $gp, 0x18($sp)
/* 3448 */ lw     $t7, 0x4C($sp)
/* 344C */ lh     $t6, 0x3CC($a1)
/* 3450 */ lui    $at, 0x3F80
/* 3454 */ beqz   $t7, .L3468
/* 3458 */ sh     $t6, 0x20($sp)
/* 345C */ lh     $t8, 0x2($a0)
/* 3460 */ b      .L346C
/* 3464 */ sh     $t8, 0x22($sp)
.L3468:
/* 3468 */ sh     $zero, 0x22($sp)
.L346C:
/* 346C */ lw     $t9, 0x48($sp)
/* 3470 */ mtc1   $at, $f4
/* 3474 */ beql   $t9, $zero, .L348C
/* 3478 */ sh     $zero, 0x24($sp)
/* 347C */ lh     $t0, 0x4($a0)
/* 3480 */ b      .L348C
/* 3484 */ sh     $t0, 0x24($sp)
/* 3488 */ sh     $zero, 0x24($sp)
.L348C:
/* 348C */ swc1   $f4, 0x28($sp)
/* 3490 */ lwc1   $f6, 0xC($a0)
/* 3494 */ lh     $t1, 0x20($sp)
/* 3498 */ swc1   $f6, 0x2C($sp)
/* 349C */ lwc1   $f8, 0x10($a0)
/* 34A0 */ swc1   $f8, 0x30($sp)
/* 34A4 */ lwc1   $f10, 0x14($a0)
/* 34A8 */ beqz   $a3, .L34BC
/* 34AC */ swc1   $f10, 0x34($sp)
/* 34B0 */ lh     $t2, 0x3C8($a1)
/* 34B4 */ addu   $t3, $t1, $t2
/* 34B8 */ sh     $t3, 0x20($sp)
.L34BC:
/* 34BC */ lw     $t9, GOT_mtxfFromTransform($gp)
/* 34C0 */ or     $a0, $a2, $zero
/* 34C4 */ addiu  $a1, $sp, 0x20
/* 34C8 */ jalr   $t9
/* 34CC */ nop
/* 34D0 */ lw     $gp, 0x18($sp)
/* 34D4 */ lw     $ra, 0x1C($sp)
/* 34D8 */ addiu  $sp, $sp, 0x38
/* 34DC */ jr     $ra
/* 34E0 */ nop

# hits 13 and 15 slow the bike down for 20 or 12 steps
glabel IMSnow_checkHits
/* 34E4 */ lui    $gp, 0x0
/* 34E8 */ ori    $gp, $gp, 0x0
/* 34EC */ nop
/* 34F0 */ addiu  $sp, $sp, -0x38
/* 34F4 */ sw     $ra, 0x1C($sp)
/* 34F8 */ sw     $gp, 0x18($sp)
/* 34FC */ sw     $a0, 0x38($sp)
/* 3500 */ sw     $a1, 0x3C($sp)
/* 3504 */ lw     $t9, GOT_objGetHit($gp)
/* 3508 */ lw     $a0, 0x38($sp)
/* 350C */ addiu  $a1, $sp, 0x28
/* 3510 */ addiu  $a2, $sp, 0x30
/* 3514 */ jalr   $t9
/* 3518 */ addiu  $a3, $sp, 0x2C
/* 351C */ lw     $t6, 0x38($sp)
/* 3520 */ lw     $gp, 0x18($sp)
/* 3524 */ lw     $v1, 0x3C($sp)
/* 3528 */ lw     $t7, 0x54($t6)
/* 352C */ lh     $t8, 0x58($t7)
/* 3530 */ andi   $t9, $t8, 0x1
/* 3534 */ beql   $t9, $zero, .L358C
/* 3538 */ lw     $ra, 0x1C($sp)
/* 353C */ beqz   $v0, .L3588
/* 3540 */ addiu  $at, $zero, 0xD
/* 3544 */ beq    $v0, $at, .L355C
/* 3548 */ addiu  $at, $zero, 0xF
/* 354C */ beql   $v0, $at, .L3578
/* 3550 */ lui    $at, 0x3F00
/* 3554 */ b      .L358C
/* 3558 */ lw     $ra, 0x1C($sp)
.L355C:
/* 355C */ lw     $at, GOT_ro($gp)
/* 3560 */ addiu  $t0, $zero, 0x14
/* 3564 */ sb     $t0, 0x3DA($v1)
/* 3568 */ lwc1   $f4, %lo(ro_78)($at)
/* 356C */ b      .L3588
/* 3570 */ swc1   $f4, 0x380($v1)
/* 3574 */ lui    $at, 0x3F00
.L3578:
/* 3578 */ mtc1   $at, $f6
/* 357C */ addiu  $t1, $zero, 0xC
/* 3580 */ sb     $t1, 0x3DA($v1)
/* 3584 */ swc1   $f6, 0x380($v1)
.L3588:
/* 3588 */ lw     $ra, 0x1C($sp)
.L358C:
/* 358C */ addiu  $sp, $sp, 0x38
/* 3590 */ jr     $ra
/* 3594 */ nop

# sequence callback; when ridden keeps speed and engine sound going
glabel IMSnow_seqCallback
/* 3598 */ lui    $gp, 0x0
/* 359C */ ori    $gp, $gp, 0x0
/* 35A0 */ nop
/* 35A4 */ addiu  $sp, $sp, -0xB8
/* 35A8 */ sw     $s1, 0x2C($sp)
/* 35AC */ or     $s1, $a0, $zero
/* 35B0 */ sw     $ra, 0x34($sp)
/* 35B4 */ sw     $gp, 0x30($sp)
/* 35B8 */ sw     $s0, 0x28($sp)
/* 35BC */ sw     $a1, 0xBC($sp)
/* 35C0 */ sw     $a2, 0xC0($sp)
/* 35C4 */ sw     $a3, 0xC4($sp)
/* 35C8 */ lw     $s0, 0xB8($s1)
/* 35CC */ addiu  $at, $zero, 0x2
/* 35D0 */ lb     $t6, 0x3DE($s0)
/* 35D4 */ bnel   $t6, $at, .L3740
/* 35D8 */ lwc1   $f8, 0xC($s1)
/* 35DC */ lw     $at, GOT_ro($gp)
/* 35E0 */ lwc1   $f4, 0xC($s1)
/* 35E4 */ lwc1   $f6, 0x39C($s0)
/* 35E8 */ lwc1   $f2, %lo(ro_7C)($at)
/* 35EC */ lw     $at, GOT_D_8008C960($gp)
/* 35F0 */ sub.s  $f8, $f4, $f6
/* 35F4 */ mtc1   $zero, $f12
/* 35F8 */ lwc1   $f0, 0x0($at)
/* 35FC */ lui    $at, 0x3F80
/* 3600 */ addiu  $a0, $sp, 0x48
/* 3604 */ mul.s  $f10, $f8, $f0
/* 3608 */ addiu  $a1, $sp, 0x88
/* 360C */ swc1   $f10, 0xA0($sp)
/* 3610 */ lwc1   $f18, 0x3A0($s0)
/* 3614 */ lwc1   $f16, 0x10($s1)
/* 3618 */ sub.s  $f4, $f16, $f18
/* 361C */ mul.s  $f6, $f4, $f0
/* 3620 */ swc1   $f6, 0xA4($sp)
/* 3624 */ lwc1   $f16, 0x3A4($s0)
/* 3628 */ lwc1   $f8, 0x14($s1)
/* 362C */ swc1   $f12, 0x94($sp)
/* 3630 */ swc1   $f12, 0x98($sp)
/* 3634 */ sub.s  $f18, $f8, $f16
/* 3638 */ swc1   $f12, 0x9C($sp)
/* 363C */ mul.s  $f4, $f18, $f0
/* 3640 */ nop
/* 3644 */ mul.s  $f8, $f10, $f2
/* 3648 */ mtc1   $at, $f10
/* 364C */ mul.s  $f16, $f6, $f2
/* 3650 */ swc1   $f4, 0xA8($sp)
/* 3654 */ swc1   $f10, 0x90($sp)
/* 3658 */ mul.s  $f18, $f4, $f2
/* 365C */ swc1   $f8, 0xA0($sp)
/* 3660 */ swc1   $f16, 0xA4($sp)
/* 3664 */ swc1   $f18, 0xA8($sp)
/* 3668 */ lh     $t7, 0x0($s1)
/* 366C */ negu   $t8, $t7
/* 3670 */ sh     $t8, 0x88($sp)
/* 3674 */ lh     $t9, 0x2($s1)
/* 3678 */ negu   $t0, $t9
/* 367C */ sh     $t0, 0x8A($sp)
/* 3680 */ lh     $t1, 0x4($s1)
/* 3684 */ lw     $t9, GOT_mtxfFromInverseTransform($gp)
/* 3688 */ negu   $t2, $t1
/* 368C */ jalr   $t9
/* 3690 */ sh     $t2, 0x8C($sp)
/* 3694 */ lw     $gp, 0x30($sp)
/* 3698 */ addiu  $v1, $s0, 0x2AC
/* 369C */ addiu  $t3, $v1, 0xC
/* 36A0 */ lw     $t9, GOT_mtxfTransformPoint($gp)
/* 36A4 */ addiu  $t4, $v1, 0x10
/* 36A8 */ addiu  $t5, $v1, 0x14
/* 36AC */ sw     $t5, 0x18($sp)
/* 36B0 */ sw     $t4, 0x14($sp)
/* 36B4 */ sw     $t3, 0x10($sp)
/* 36B8 */ sw     $v1, 0x44($sp)
/* 36BC */ addiu  $a0, $sp, 0x48
/* 36C0 */ lw     $a1, 0xA0($sp)
/* 36C4 */ lw     $a2, 0xA4($sp)
/* 36C8 */ jalr   $t9
/* 36CC */ lw     $a3, 0xA8($sp)
/* 36D0 */ lw     $gp, 0x30($sp)
/* 36D4 */ addiu  $v0, $s0, 0x2E0
/* 36D8 */ lb     $t6, 0xF($v0)
/* 36DC */ lw     $t7, GOT_D_8008C950($gp)
/* 36E0 */ lw     $v1, 0x44($sp)
/* 36E4 */ addiu  $t0, $zero, 0x46
/* 36E8 */ lbu    $t7, 0x0($t7)
/* 36EC */ addiu  $t1, $v0, 0x10
/* 36F0 */ or     $a0, $s1, $zero
/* 36F4 */ sll    $t8, $t7, 3
/* 36F8 */ addu   $t9, $t6, $t8
/* 36FC */ sb     $t9, 0xF($v0)
/* 3700 */ lb     $a3, 0xF($v0)
/* 3704 */ or     $a1, $s0, $zero
/* 3708 */ addiu  $t2, $zero, 0x4
/* 370C */ slti   $at, $a3, 0x47
/* 3710 */ bnez   $at, .L3720
/* 3714 */ nop
/* 3718 */ sb     $t0, 0xF($v0)
/* 371C */ lb     $a3, 0xF($v0)
.L3720:
/* 3720 */ lw     $t9, GOT_text($gp)
/* 3724 */ lw     $a2, 0x14($v1)
/* 3728 */ sw     $t2, 0x14($sp)
/* 372C */ addiu  $t9, $t9, %lo(IMSnow_updateSounds)
/* 3730 */ jalr   $t9
/* 3734 */ sw     $t1, 0x10($sp)
/* 3738 */ lw     $gp, 0x30($sp)
/* 373C */ lwc1   $f8, 0xC($s1)
.L3740:
/* 3740 */ lbu    $t3, 0x3DD($s0)
/* 3744 */ or     $v0, $zero, $zero
/* 3748 */ swc1   $f8, 0x39C($s0)
/* 374C */ lwc1   $f6, 0x10($s1)
/* 3750 */ ori    $t5, $t3, 0x10
/* 3754 */ andi   $t7, $t5, 0xFFF7
/* 3758 */ swc1   $f6, 0x3A0($s0)
/* 375C */ lwc1   $f16, 0x14($s1)
/* 3760 */ sb     $t5, 0x3DD($s0)
/* 3764 */ sb     $t7, 0x3DD($s0)
/* 3768 */ swc1   $f16, 0x3A4($s0)
/* 376C */ lw     $ra, 0x34($sp)
/* 3770 */ lw     $s0, 0x28($sp)
/* 3774 */ lw     $s1, 0x2C($sp)
/* 3778 */ jr     $ra
/* 377C */ addiu  $sp, $sp, 0xB8

# tests the corner points against walls (hitLinesMove) and pushes the bike back
glabel IMSnow_collideWalls
/* 3780 */ lui    $gp, 0x0
/* 3784 */ ori    $gp, $gp, 0x0
/* 3788 */ nop
/* 378C */ addiu  $sp, $sp, -0x120
/* 3790 */ sw     $s5, 0x40($sp)
/* 3794 */ sw     $s4, 0x3C($sp)
/* 3798 */ or     $s4, $a0, $zero
/* 379C */ or     $s5, $a1, $zero
/* 37A0 */ sw     $ra, 0x54($sp)
/* 37A4 */ sw     $fp, 0x50($sp)
/* 37A8 */ sw     $gp, 0x4C($sp)
/* 37AC */ sw     $s7, 0x48($sp)
/* 37B0 */ sw     $s6, 0x44($sp)
/* 37B4 */ sw     $s3, 0x38($sp)
/* 37B8 */ sw     $s2, 0x34($sp)
/* 37BC */ sw     $s1, 0x30($sp)
/* 37C0 */ sw     $s0, 0x2C($sp)
/* 37C4 */ sw     $a2, 0x128($sp)
/* 37C8 */ lbu    $v0, 0x3DC($s5)
/* 37CC */ addiu  $t6, $zero, 0x7
/* 37D0 */ addiu  $t8, $zero, -0x80
/* 37D4 */ subu   $t7, $t6, $v0
/* 37D8 */ srav   $t1, $t8, $t7
/* 37DC */ sb     $t1, 0x86($sp)
/* 37E0 */ not    $t2, $t1
/* 37E4 */ sb     $t2, 0x86($sp)
/* 37E8 */ lwc1   $f4, 0x2C0($s5)
/* 37EC */ addiu  $t3, $zero, -0x1
/* 37F0 */ sb     $t3, 0x3E1($s5)
/* 37F4 */ swc1   $f4, 0x398($s5)
/* 37F8 */ lb     $t4, 0x86($sp)
/* 37FC */ beqz   $t4, .L39E4
/* 3800 */ nop
/* 3804 */ lb     $t5, 0x86($sp)
.L3808:
/* 3808 */ or     $s2, $zero, $zero
/* 380C */ blez   $v0, .L39BC
/* 3810 */ sb     $t5, 0x87($sp)
/* 3814 */ lw     $t8, GOT_data($gp)
/* 3818 */ lw     $s0, GOT_data($gp)
/* 381C */ addiu  $t6, $sp, 0x90
/* 3820 */ addiu  $t8, $t8, %lo(data_7C)
/* 3824 */ sw     $t8, 0x64($sp)
/* 3828 */ sw     $t6, 0x6C($sp)
/* 382C */ addiu  $s1, $sp, 0x88
/* 3830 */ addiu  $fp, $sp, 0x8C
/* 3834 */ addiu  $s3, $s5, 0x32C
/* 3838 */ sw     $s5, 0x124($sp)
/* 383C */ addiu  $s0, $s0, %lo(data_40)
.L3840:
/* 3840 */ addiu  $t9, $zero, 0x1
/* 3844 */ sw     $t9, 0x14($sp)
/* 3848 */ lw     $t9, GOT_text($gp)
/* 384C */ addiu  $t7, $zero, 0x1
/* 3850 */ lw     $a1, 0x124($sp)
/* 3854 */ addiu  $t9, $t9, %lo(IMSnow_buildMatrix)
/* 3858 */ sw     $t7, 0x10($sp)
/* 385C */ or     $a0, $s4, $zero
/* 3860 */ addiu  $a2, $sp, 0xDC
/* 3864 */ jalr   $t9
/* 3868 */ addiu  $a3, $zero, 0x1
/* 386C */ lw     $gp, 0x4C($sp)
/* 3870 */ lw     $t0, 0x6C($sp)
/* 3874 */ addiu  $a0, $sp, 0xDC
/* 3878 */ lw     $t9, GOT_mtxfTransformPoint($gp)
/* 387C */ lw     $a1, 0x0($s0)
/* 3880 */ lw     $a2, 0x4($s0)
/* 3884 */ lw     $a3, 0x8($s0)
/* 3888 */ sw     $s1, 0x10($sp)
/* 388C */ sw     $fp, 0x14($sp)
/* 3890 */ jalr   $t9
/* 3894 */ sw     $t0, 0x18($sp)
/* 3898 */ lw     $t1, 0x64($sp)
/* 389C */ lw     $gp, 0x4C($sp)
/* 38A0 */ addiu  $t2, $zero, 0x8
/* 38A4 */ lw     $a2, 0x0($t1)
/* 38A8 */ lw     $t9, GOT_hitLinesMove($gp)
/* 38AC */ addiu  $t3, $zero, -0x1
/* 38B0 */ addiu  $t4, $zero, 0xFF
/* 38B4 */ sw     $t4, 0x20($sp)
/* 38B8 */ sw     $t3, 0x1C($sp)
/* 38BC */ sw     $zero, 0x24($sp)
/* 38C0 */ sw     $t2, 0x18($sp)
/* 38C4 */ sw     $s4, 0x14($sp)
/* 38C8 */ sw     $zero, 0x10($sp)
/* 38CC */ or     $a0, $s3, $zero
/* 38D0 */ or     $a1, $s1, $zero
/* 38D4 */ jalr   $t9
/* 38D8 */ or     $a3, $zero, $zero
/* 38DC */ bnez   $v0, .L3900
/* 38E0 */ lw     $gp, 0x4C($sp)
/* 38E4 */ lb     $t5, 0x87($sp)
/* 38E8 */ addiu  $t6, $zero, 0x1
/* 38EC */ sllv   $t8, $t6, $s2
/* 38F0 */ not    $t7, $t8
/* 38F4 */ and    $t9, $t5, $t7
/* 38F8 */ b      .L397C
/* 38FC */ sb     $t9, 0x87($sp)
.L3900:
/* 3900 */ lw     $t9, GOT_bcopy($gp)
/* 3904 */ or     $a0, $s1, $zero
/* 3908 */ or     $a1, $s3, $zero
/* 390C */ addiu  $a2, $zero, 0xC
/* 3910 */ addiu  $s5, $s4, 0xC
/* 3914 */ addiu  $s6, $s4, 0x10
/* 3918 */ jalr   $t9
/* 391C */ addiu  $s7, $s4, 0x14
/* 3920 */ lwc1   $f6, 0x0($s1)
/* 3924 */ lw     $gp, 0x4C($sp)
/* 3928 */ lwc1   $f16, 0x0($s0)
/* 392C */ swc1   $f6, 0x10C($sp)
/* 3930 */ lwc1   $f8, 0x4($s1)
/* 3934 */ lwc1   $f4, 0x4($s0)
/* 3938 */ lw     $t9, GOT_mtxfTransformPoint($gp)
/* 393C */ swc1   $f8, 0x110($sp)
/* 3940 */ lwc1   $f10, 0x8($s1)
/* 3944 */ lwc1   $f8, 0x8($s0)
/* 3948 */ neg.s  $f18, $f16
/* 394C */ swc1   $f10, 0x114($sp)
/* 3950 */ neg.s  $f6, $f4
/* 3954 */ neg.s  $f10, $f8
/* 3958 */ mfc1   $a2, $f6
/* 395C */ mfc1   $a3, $f10
/* 3960 */ mfc1   $a1, $f18
/* 3964 */ sw     $s7, 0x18($sp)
/* 3968 */ sw     $s6, 0x14($sp)
/* 396C */ sw     $s5, 0x10($sp)
/* 3970 */ jalr   $t9
/* 3974 */ addiu  $a0, $sp, 0xDC
/* 3978 */ lw     $gp, 0x4C($sp)
.L397C:
/* 397C */ lw     $t0, 0x6C($sp)
/* 3980 */ lw     $t2, 0x64($sp)
/* 3984 */ lw     $t4, 0x124($sp)
/* 3988 */ addiu  $t1, $t0, 0xC
/* 398C */ addiu  $t3, $t2, 0x4
/* 3990 */ sw     $t3, 0x64($sp)
/* 3994 */ sw     $t1, 0x6C($sp)
/* 3998 */ lbu    $v0, 0x3DC($t4)
/* 399C */ addiu  $s2, $s2, 0x1
/* 39A0 */ addiu  $s0, $s0, 0xC
/* 39A4 */ slt    $at, $s2, $v0
/* 39A8 */ addiu  $s1, $s1, 0xC
/* 39AC */ addiu  $fp, $fp, 0xC
/* 39B0 */ bnez   $at, .L3840
/* 39B4 */ addiu  $s3, $s3, 0xC
/* 39B8 */ or     $s5, $t4, $zero
.L39BC:
/* 39BC */ lb     $t6, 0x3E1($s5)
/* 39C0 */ addiu  $at, $zero, -0x1
/* 39C4 */ lb     $t8, 0x87($sp)
/* 39C8 */ bnel   $t6, $at, .L39DC
/* 39CC */ lb     $t5, 0x87($sp)
/* 39D0 */ sb     $t8, 0x3E1($s5)
/* 39D4 */ lbu    $v0, 0x3DC($s5)
/* 39D8 */ lb     $t5, 0x87($sp)
.L39DC:
/* 39DC */ bnel   $t5, $zero, .L3808
/* 39E0 */ lb     $t5, 0x86($sp)
.L39E4:
/* 39E4 */ lw     $t9, GOT_bcopy($gp)
/* 39E8 */ sll    $a2, $v0, 2
/* 39EC */ subu   $a2, $a2, $v0
/* 39F0 */ sll    $a2, $a2, 2
/* 39F4 */ addiu  $a0, $sp, 0x88
/* 39F8 */ jalr   $t9
/* 39FC */ addiu  $a1, $s5, 0x32C
/* 3A00 */ lw     $gp, 0x4C($sp)
/* 3A04 */ lw     $ra, 0x54($sp)
/* 3A08 */ lw     $s0, 0x2C($sp)
/* 3A0C */ lw     $s1, 0x30($sp)
/* 3A10 */ lw     $s2, 0x34($sp)
/* 3A14 */ lw     $s3, 0x38($sp)
/* 3A18 */ lw     $s4, 0x3C($sp)
/* 3A1C */ lw     $s5, 0x40($sp)
/* 3A20 */ lw     $s6, 0x44($sp)
/* 3A24 */ lw     $s7, 0x48($sp)
/* 3A28 */ lw     $fp, 0x50($sp)
/* 3A2C */ jr     $ra
/* 3A30 */ addiu  $sp, $sp, 0x120

# rival driver: angle to the next track point gives the stick values
glabel IMSnow_steerAlongTrack
/* 3A34 */ lui    $gp, 0x0
/* 3A38 */ ori    $gp, $gp, 0x0
/* 3A3C */ nop
/* 3A40 */ addiu  $sp, $sp, -0x50
/* 3A44 */ sw     $s1, 0x24($sp)
/* 3A48 */ sw     $s0, 0x20($sp)
/* 3A4C */ or     $s0, $a0, $zero
/* 3A50 */ or     $s1, $a2, $zero
/* 3A54 */ sw     $ra, 0x2C($sp)
/* 3A58 */ sw     $gp, 0x28($sp)
/* 3A5C */ sw     $a1, 0x54($sp)
/* 3A60 */ sw     $a3, 0x5C($sp)
/* 3A64 */ lwc1   $f4, 0xC($s0)
/* 3A68 */ lwc1   $f6, 0xC($s1)
/* 3A6C */ lwc1   $f8, 0x14($s0)
/* 3A70 */ lwc1   $f10, 0x14($s1)
/* 3A74 */ sub.s  $f0, $f4, $f6
/* 3A78 */ lw     $t9, GOT_sqrtf($gp)
/* 3A7C */ sub.s  $f14, $f8, $f10
/* 3A80 */ mul.s  $f16, $f0, $f0
/* 3A84 */ nop
/* 3A88 */ mul.s  $f18, $f14, $f14
/* 3A8C */ jalr   $t9
/* 3A90 */ add.s  $f12, $f16, $f18
/* 3A94 */ lui    $at, 0x42C8
/* 3A98 */ mtc1   $at, $f12
/* 3A9C */ lw     $gp, 0x28($sp)
/* 3AA0 */ c.lt.s $f12, $f0
/* 3AA4 */ sub.s  $f2, $f12, $f0
/* 3AA8 */ bc1f   .L3AB8
/* 3AAC */ nop
/* 3AB0 */ mtc1   $zero, $f2
/* 3AB4 */ nop
.L3AB8:
/* 3AB8 */ lw     $t6, GOT_gDLL_race($gp)
/* 3ABC */ addiu  $a1, $s1, 0x18
/* 3AC0 */ sw     $a1, 0x34($sp)
/* 3AC4 */ lw     $t6, 0x0($t6)
/* 3AC8 */ sw     $zero, 0x10($sp)
/* 3ACC */ sw     $zero, 0x14($sp)
/* 3AD0 */ lw     $t7, 0x0($t6)
/* 3AD4 */ mfc1   $a2, $f2
/* 3AD8 */ or     $a0, $s1, $zero
/* 3ADC */ lw     $t9, 0x18($t7)  # gDLL_race[5]
/* 3AE0 */ addiu  $a3, $zero, 0x1
/* 3AE4 */ jalr   $t9
/* 3AE8 */ nop
/* 3AEC */ lw     $gp, 0x28($sp)
/* 3AF0 */ sw     $v0, 0x44($sp)
/* 3AF4 */ or     $a0, $s0, $zero
/* 3AF8 */ lw     $t8, GOT_gDLL_race($gp)
/* 3AFC */ lw     $a1, 0x34($sp)
/* 3B00 */ lw     $t8, 0x0($t8)
/* 3B04 */ lw     $t0, 0x0($t8)
/* 3B08 */ lw     $t9, 0x14($t0)  # gDLL_race[4]
/* 3B0C */ jalr   $t9
/* 3B10 */ nop
/* 3B14 */ lw     $gp, 0x28($sp)
/* 3B18 */ lw     $a0, 0x34($sp)
/* 3B1C */ lw     $t1, GOT_gDLL_race($gp)
/* 3B20 */ lw     $t1, 0x0($t1)
/* 3B24 */ lw     $t2, 0x0($t1)
/* 3B28 */ lw     $t9, 0x2C($t2)  # gDLL_race[10]
/* 3B2C */ jalr   $t9
/* 3B30 */ nop
/* 3B34 */ lw     $t3, 0x44($sp)
/* 3B38 */ lw     $gp, 0x28($sp)
/* 3B3C */ lw     $v1, 0x5C($sp)
/* 3B40 */ beqz   $t3, .L3B54
/* 3B44 */ addiu  $v0, $zero, 0x1
/* 3B48 */ sb     $zero, 0xE($v1)
/* 3B4C */ b      .L3C1C
/* 3B50 */ sb     $zero, 0xF($v1)
.L3B54:
/* 3B54 */ lw     $t9, GOT_arctan2f($gp)
/* 3B58 */ lwc1   $f4, 0xC($s0)
/* 3B5C */ lwc1   $f6, 0xC($s1)
/* 3B60 */ lwc1   $f8, 0x14($s0)
/* 3B64 */ lwc1   $f10, 0x14($s1)
/* 3B68 */ sub.s  $f12, $f4, $f6
/* 3B6C */ jalr   $t9
/* 3B70 */ sub.s  $f14, $f8, $f10
/* 3B74 */ lh     $t4, 0x0($s0)
/* 3B78 */ ori    $at, $zero, 0x8001
/* 3B7C */ lw     $gp, 0x28($sp)
/* 3B80 */ andi   $t5, $t4, 0xFFFF
/* 3B84 */ subu   $v1, $v0, $t5
/* 3B88 */ slt    $at, $v1, $at
/* 3B8C */ bnez   $at, .L3B9C
/* 3B90 */ lui    $at, 0xFFFF
/* 3B94 */ ori    $at, $at, 0x1
/* 3B98 */ addu   $v1, $v1, $at
.L3B9C:
/* 3B9C */ slti   $at, $v1, -0x8000
/* 3BA0 */ beqz   $at, .L3BAC
/* 3BA4 */ ori    $at, $zero, 0xFFFF
/* 3BA8 */ addu   $v1, $v1, $at
.L3BAC:
/* 3BAC */ sra    $v0, $v1, 5
/* 3BB0 */ slti   $at, $v0, 0x42
/* 3BB4 */ bnez   $at, .L3BC4
/* 3BB8 */ or     $a0, $v0, $zero
/* 3BBC */ b      .L3BD4
/* 3BC0 */ addiu  $a0, $zero, 0x41
.L3BC4:
/* 3BC4 */ slti   $at, $v0, -0x41
/* 3BC8 */ beql   $at, $zero, .L3BD8
/* 3BCC */ lw     $v1, 0x5C($sp)
/* 3BD0 */ addiu  $a0, $zero, -0x41
.L3BD4:
/* 3BD4 */ lw     $v1, 0x5C($sp)
.L3BD8:
/* 3BD8 */ negu   $v0, $a0
/* 3BDC */ bgez   $a0, .L3BE8
/* 3BE0 */ sb     $v0, 0xE($v1)
/* 3BE4 */ or     $a0, $v0, $zero
.L3BE8:
/* 3BE8 */ mtc1   $a0, $f16
/* 3BEC */ lw     $at, GOT_ro($gp)
/* 3BF0 */ or     $v0, $zero, $zero
/* 3BF4 */ cvt.s.w $f18, $f16
/* 3BF8 */ lwc1   $f4, %lo(ro_80)($at)
/* 3BFC */ lui    $at, 0x41A0
/* 3C00 */ mtc1   $at, $f8
/* 3C04 */ mul.s  $f6, $f18, $f4
/* 3C08 */ sub.s  $f10, $f8, $f6
/* 3C0C */ trunc.w.s $f16, $f10
/* 3C10 */ mfc1   $t7, $f16
/* 3C14 */ nop
/* 3C18 */ sb     $t7, 0xF($v1)
.L3C1C:
/* 3C1C */ lw     $ra, 0x2C($sp)
/* 3C20 */ lw     $s0, 0x20($sp)
/* 3C24 */ lw     $s1, 0x24($sp)
/* 3C28 */ jr     $ra
/* 3C2C */ addiu  $sp, $sp, 0x50

# takes the corner points anew after a jump to another place
glabel IMSnow_resetCollision
/* 3C30 */ lui    $gp, 0x0
/* 3C34 */ ori    $gp, $gp, 0x0
/* 3C38 */ nop
/* 3C3C */ addiu  $sp, $sp, -0xA0
/* 3C40 */ sw     $s6, 0x3C($sp)
/* 3C44 */ sw     $s0, 0x24($sp)
/* 3C48 */ or     $s0, $a0, $zero
/* 3C4C */ or     $s6, $a1, $zero
/* 3C50 */ sw     $ra, 0x44($sp)
/* 3C54 */ sw     $gp, 0x40($sp)
/* 3C58 */ sw     $s5, 0x38($sp)
/* 3C5C */ sw     $s4, 0x34($sp)
/* 3C60 */ sw     $s3, 0x30($sp)
/* 3C64 */ sw     $s2, 0x2C($sp)
/* 3C68 */ sw     $s1, 0x28($sp)
/* 3C6C */ lw     $t6, GOT_gDLL_objcollide($gp)
/* 3C70 */ or     $a0, $s0, $zero
/* 3C74 */ addiu  $a1, $s6, 0x4C
/* 3C78 */ lw     $t6, 0x0($t6)
/* 3C7C */ lw     $t7, 0x0($t6)
/* 3C80 */ lw     $t9, 0x20($t7)  # gDLL_objcollide[7]
/* 3C84 */ jalr   $t9
/* 3C88 */ nop
/* 3C8C */ lw     $gp, 0x40($sp)
/* 3C90 */ addiu  $s5, $sp, 0x60
/* 3C94 */ or     $a2, $s5, $zero
/* 3C98 */ lw     $t9, GOT_text($gp)
/* 3C9C */ or     $a0, $s0, $zero
/* 3CA0 */ or     $a1, $s6, $zero
/* 3CA4 */ addiu  $t9, $t9, %lo(IMSnow_buildMatrix)
/* 3CA8 */ or     $a3, $zero, $zero
/* 3CAC */ sw     $zero, 0x10($sp)
/* 3CB0 */ jalr   $t9
/* 3CB4 */ sw     $zero, 0x14($sp)
/* 3CB8 */ lbu    $t8, 0x3DC($s6)
/* 3CBC */ lw     $gp, 0x40($sp)
/* 3CC0 */ or     $s1, $zero, $zero
/* 3CC4 */ blez   $t8, .L3D24
/* 3CC8 */ addiu  $s2, $s6, 0x32C
/* 3CCC */ lw     $s0, GOT_data($gp)
/* 3CD0 */ addiu  $s3, $s6, 0x330
/* 3CD4 */ addiu  $s4, $s6, 0x334
/* 3CD8 */ addiu  $s0, $s0, %lo(data_40)
.L3CDC:
/* 3CDC */ lw     $t9, GOT_mtxfTransformPoint($gp)
/* 3CE0 */ or     $a0, $s5, $zero
/* 3CE4 */ lw     $a1, 0x0($s0)
/* 3CE8 */ lw     $a2, 0x4($s0)
/* 3CEC */ lw     $a3, 0x8($s0)
/* 3CF0 */ sw     $s2, 0x10($sp)
/* 3CF4 */ sw     $s3, 0x14($sp)
/* 3CF8 */ jalr   $t9
/* 3CFC */ sw     $s4, 0x18($sp)
/* 3D00 */ lbu    $t0, 0x3DC($s6)
/* 3D04 */ addiu  $s1, $s1, 0x1
/* 3D08 */ addiu  $s0, $s0, 0xC
/* 3D0C */ slt    $at, $s1, $t0
/* 3D10 */ addiu  $s2, $s2, 0xC
/* 3D14 */ addiu  $s3, $s3, 0xC
/* 3D18 */ addiu  $s4, $s4, 0xC
/* 3D1C */ bnez   $at, .L3CDC
/* 3D20 */ lw     $gp, 0x40($sp)
.L3D24:
/* 3D24 */ lw     $ra, 0x44($sp)
/* 3D28 */ lw     $s0, 0x24($sp)
/* 3D2C */ lw     $s1, 0x28($sp)
/* 3D30 */ lw     $s2, 0x2C($sp)
/* 3D34 */ lw     $s3, 0x30($sp)
/* 3D38 */ lw     $s4, 0x34($sp)
/* 3D3C */ lw     $s5, 0x38($sp)
/* 3D40 */ lw     $s6, 0x3C($sp)
/* 3D44 */ jr     $ra
/* 3D48 */ addiu  $sp, $sp, 0xA0

# engine, skid and wind sounds by speed (bits 1, 2, 4), snow spray effects
glabel IMSnow_updateSounds
/* 3D4C */ lui    $gp, 0x0
/* 3D50 */ ori    $gp, $gp, 0x0
/* 3D54 */ nop
/* 3D58 */ addiu  $sp, $sp, -0x58
/* 3D5C */ sw     $s0, 0x24($sp)
/* 3D60 */ or     $s0, $a1, $zero
/* 3D64 */ sw     $ra, 0x2C($sp)
/* 3D68 */ sw     $gp, 0x28($sp)
/* 3D6C */ sw     $a0, 0x58($sp)
/* 3D70 */ sw     $a2, 0x60($sp)
/* 3D74 */ sw     $a3, 0x64($sp)
/* 3D78 */ lbu    $t6, 0x6F($sp)
/* 3D7C */ lui    $at, 0x3F80
/* 3D80 */ mtc1   $at, $f4
/* 3D84 */ andi   $t7, $t6, 0x1
/* 3D88 */ sw     $t6, 0x34($sp)
/* 3D8C */ beqz   $t7, .L3F18
/* 3D90 */ swc1   $f4, 0x54($sp)
/* 3D94 */ lw     $a0, 0x3B4($s0)
/* 3D98 */ bnez   $a0, .L3DDC
/* 3D9C */ nop
/* 3DA0 */ lw     $t8, GOT_gDLL_amsfx($gp)
/* 3DA4 */ sw     $zero, 0x10($sp)
/* 3DA8 */ sw     $zero, 0x14($sp)
/* 3DAC */ lw     $t8, 0x0($t8)
/* 3DB0 */ sw     $zero, 0x18($sp)
/* 3DB4 */ lw     $a0, 0x58($sp)
/* 3DB8 */ lw     $t9, 0x0($t8)
/* 3DBC */ addiu  $a1, $zero, 0x289
/* 3DC0 */ addiu  $a2, $zero, 0x7F
/* 3DC4 */ lw     $t9, 0xC($t9)  # gDLL_amsfx[2]
/* 3DC8 */ addiu  $a3, $s0, 0x3B4
/* 3DCC */ jalr   $t9
/* 3DD0 */ nop
/* 3DD4 */ lw     $gp, 0x28($sp)
/* 3DD8 */ lw     $a0, 0x3B4($s0)
.L3DDC:
/* 3DDC */ beql   $a0, $zero, .L3F1C
/* 3DE0 */ lw     $t8, 0x34($sp)
/* 3DE4 */ lw     $at, GOT_ro($gp)
/* 3DE8 */ lwc1   $f6, 0x60($sp)
/* 3DEC */ mtc1   $zero, $f10
/* 3DF0 */ lwc1   $f8, %lo(ro_84)($at)
/* 3DF4 */ lui    $at, 0x4220
/* 3DF8 */ mtc1   $at, $f2
/* 3DFC */ mul.s  $f0, $f6, $f8
/* 3E00 */ lui    $at, 0x4348
/* 3E04 */ c.lt.s $f0, $f10
/* 3E08 */ nop
/* 3E0C */ bc1fl  .L3E1C
/* 3E10 */ c.lt.s $f0, $f2
/* 3E14 */ neg.s  $f0, $f0
/* 3E18 */ c.lt.s $f0, $f2
.L3E1C:
/* 3E1C */ nop
/* 3E20 */ bc1fl  .L3E30
/* 3E24 */ mtc1   $at, $f2
/* 3E28 */ mov.s  $f0, $f2
/* 3E2C */ mtc1   $at, $f2
.L3E30:
/* 3E30 */ lui    $at, 0x428C
/* 3E34 */ mtc1   $at, $f16
/* 3E38 */ c.lt.s $f2, $f0
/* 3E3C */ nop
/* 3E40 */ bc1fl  .L3E50
/* 3E44 */ div.s  $f18, $f0, $f16
/* 3E48 */ mov.s  $f0, $f2
/* 3E4C */ div.s  $f18, $f0, $f16
.L3E50:
/* 3E50 */ lw     $at, GOT_ro($gp)
/* 3E54 */ lw     $t0, GOT_gDLL_amsfx($gp)
/* 3E58 */ lwc1   $f4, %lo(ro_88)($at)
/* 3E5C */ lw     $at, GOT_bss($gp)
/* 3E60 */ lw     $t0, 0x0($t0)
/* 3E64 */ swc1   $f0, %lo(bss_24)($at)
/* 3E68 */ lw     $t1, 0x0($t0)
/* 3E6C */ lw     $t9, 0x18($t1)  # gDLL_amsfx[5]
/* 3E70 */ add.s  $f6, $f18, $f4
/* 3E74 */ mfc1   $a1, $f6
/* 3E78 */ jalr   $t9
/* 3E7C */ nop
/* 3E80 */ lb     $t2, 0x3E0($s0)
/* 3E84 */ lw     $gp, 0x28($sp)
/* 3E88 */ lwc1   $f8, 0x60($sp)
/* 3E8C */ slti   $at, $t2, 0x12
/* 3E90 */ beqz   $at, .L3EF4
/* 3E94 */ lui    $at, 0x41F0
/* 3E98 */ mtc1   $at, $f10
/* 3E9C */ nop
/* 3EA0 */ mul.s  $f16, $f8, $f10
/* 3EA4 */ trunc.w.s $f18, $f16
/* 3EA8 */ mfc1   $v1, $f18
/* 3EAC */ nop
/* 3EB0 */ bgez   $v1, .L3EBC
/* 3EB4 */ or     $v0, $v1, $zero
/* 3EB8 */ negu   $v0, $v1
.L3EBC:
/* 3EBC */ slti   $at, $v0, 0x80
/* 3EC0 */ bnez   $at, .L3ECC
/* 3EC4 */ nop
/* 3EC8 */ addiu  $v0, $zero, 0x7F
.L3ECC:
/* 3ECC */ lw     $t4, GOT_gDLL_amsfx($gp)
/* 3ED0 */ lw     $a0, 0x3B4($s0)
/* 3ED4 */ andi   $a1, $v0, 0xFF
/* 3ED8 */ lw     $t4, 0x0($t4)
/* 3EDC */ lw     $t5, 0x0($t4)
/* 3EE0 */ lw     $t9, 0x14($t5)  # gDLL_amsfx[4]
/* 3EE4 */ jalr   $t9
/* 3EE8 */ nop
/* 3EEC */ b      .L3F18
/* 3EF0 */ lw     $gp, 0x28($sp)
.L3EF4:
/* 3EF4 */ lw     $t6, GOT_gDLL_amsfx($gp)
/* 3EF8 */ lw     $a0, 0x3B4($s0)
/* 3EFC */ or     $a1, $zero, $zero
/* 3F00 */ lw     $t6, 0x0($t6)
/* 3F04 */ lw     $t7, 0x0($t6)
/* 3F08 */ lw     $t9, 0x14($t7)  # gDLL_amsfx[4]
/* 3F0C */ jalr   $t9
/* 3F10 */ nop
/* 3F14 */ lw     $gp, 0x28($sp)
.L3F18:
/* 3F18 */ lw     $t8, 0x34($sp)
.L3F1C:
/* 3F1C */ andi   $t0, $t8, 0x2
/* 3F20 */ beql   $t0, $zero, .L4158
/* 3F24 */ lw     $t5, 0x34($sp)
/* 3F28 */ lw     $a0, 0x3BC($s0)
/* 3F2C */ bnez   $a0, .L3F70
/* 3F30 */ nop
/* 3F34 */ lw     $t1, GOT_gDLL_amsfx($gp)
/* 3F38 */ sw     $zero, 0x10($sp)
/* 3F3C */ sw     $zero, 0x14($sp)
/* 3F40 */ lw     $t1, 0x0($t1)
/* 3F44 */ sw     $zero, 0x18($sp)
/* 3F48 */ lw     $a0, 0x58($sp)
/* 3F4C */ lw     $t2, 0x0($t1)
/* 3F50 */ addiu  $a1, $zero, 0x28F
/* 3F54 */ addiu  $a2, $zero, 0x7F
/* 3F58 */ lw     $t9, 0xC($t2)  # gDLL_amsfx[2]
/* 3F5C */ addiu  $a3, $s0, 0x3BC
/* 3F60 */ jalr   $t9
/* 3F64 */ nop
/* 3F68 */ lw     $gp, 0x28($sp)
/* 3F6C */ lw     $a0, 0x3BC($s0)
.L3F70:
/* 3F70 */ beqz   $a0, .L4154
/* 3F74 */ lwc1   $f4, 0x60($sp)
/* 3F78 */ mtc1   $zero, $f2
/* 3F7C */ lw     $t3, 0x58($sp)
/* 3F80 */ c.eq.s $f4, $f2
/* 3F84 */ nop
/* 3F88 */ bc1tl  .L3FB4
/* 3F8C */ mov.s  $f0, $f2
/* 3F90 */ lh     $t4, 0x4($t3)
/* 3F94 */ lw     $at, GOT_ro($gp)
/* 3F98 */ mtc1   $t4, $f6
/* 3F9C */ lwc1   $f16, %lo(ro_8C)($at)
/* 3FA0 */ cvt.s.w $f8, $f6
/* 3FA4 */ mul.s  $f10, $f8, $f4
/* 3FA8 */ b      .L3FB4
/* 3FAC */ div.s  $f0, $f10, $f16
/* 3FB0 */ mov.s  $f0, $f2
.L3FB4:
/* 3FB4 */ c.lt.s $f0, $f2
/* 3FB8 */ lui    $at, 0x3F80
/* 3FBC */ bc1fl  .L3FD0
/* 3FC0 */ mtc1   $at, $f18
/* 3FC4 */ b      .L3FEC
/* 3FC8 */ neg.s  $f0, $f0
/* 3FCC */ mtc1   $at, $f18
.L3FD0:
/* 3FD0 */ lui    $at, 0x3F80
/* 3FD4 */ c.lt.s $f18, $f0
/* 3FD8 */ nop
/* 3FDC */ bc1f   .L3FEC
/* 3FE0 */ nop
/* 3FE4 */ mtc1   $at, $f0
/* 3FE8 */ nop
.L3FEC:
/* 3FEC */ lw     $at, GOT_ro($gp)
/* 3FF0 */ lw     $t5, GOT_gDLL_amsfx($gp)
/* 3FF4 */ lwc1   $f6, %lo(ro_90)($at)
/* 3FF8 */ lw     $at, GOT_bss($gp)
/* 3FFC */ lw     $t5, 0x0($t5)
/* 4000 */ add.s  $f8, $f6, $f0
/* 4004 */ swc1   $f0, %lo(bss_24)($at)
/* 4008 */ lw     $t6, 0x0($t5)
/* 400C */ mfc1   $a1, $f8
/* 4010 */ lw     $t9, 0x18($t6)  # gDLL_amsfx[5]
/* 4014 */ jalr   $t9
/* 4018 */ nop
/* 401C */ lb     $t7, 0x3E0($s0)
/* 4020 */ lw     $gp, 0x28($sp)
/* 4024 */ addiu  $a1, $zero, 0x1
/* 4028 */ slti   $at, $t7, 0x12
/* 402C */ beqz   $at, .L4130
/* 4030 */ nop
/* 4034 */ lw     $at, GOT_bss($gp)
/* 4038 */ lwc1   $f0, %lo(bss_24)($at)
/* 403C */ lui    $at, 0x42FE
/* 4040 */ mtc1   $at, $f2
/* 4044 */ lui    $at, 0x4F00
/* 4048 */ mul.s  $f0, $f0, $f2
/* 404C */ c.lt.s $f2, $f0
/* 4050 */ nop
/* 4054 */ bc1fl  .L4068
/* 4058 */ mtc1   $zero, $f4
/* 405C */ b      .L4084
/* 4060 */ mov.s  $f0, $f2
/* 4064 */ mtc1   $zero, $f4
.L4068:
/* 4068 */ nop
/* 406C */ c.lt.s $f0, $f4
/* 4070 */ nop
/* 4074 */ bc1fl  .L4088
/* 4078 */ cfc1   $t8, $31
/* 407C */ mtc1   $zero, $f0
/* 4080 */ nop
.L4084:
/* 4084 */ cfc1   $t8, $31
.L4088:
/* 4088 */ ctc1   $a1, $31
/* 408C */ lw     $a0, 0x3BC($s0)
/* 4090 */ cvt.w.s $f10, $f0
/* 4094 */ cfc1   $a1, $31
/* 4098 */ nop
/* 409C */ andi   $a1, $a1, 0x78
/* 40A0 */ beql   $a1, $zero, .L40F0
/* 40A4 */ mfc1   $a1, $f10
/* 40A8 */ mtc1   $at, $f10
/* 40AC */ addiu  $a1, $zero, 0x1
/* 40B0 */ sub.s  $f10, $f0, $f10
/* 40B4 */ ctc1   $a1, $31
/* 40B8 */ nop
/* 40BC */ cvt.w.s $f10, $f10
/* 40C0 */ cfc1   $a1, $31
/* 40C4 */ nop
/* 40C8 */ andi   $a1, $a1, 0x78
/* 40CC */ bnez   $a1, .L40E4
/* 40D0 */ nop
/* 40D4 */ mfc1   $a1, $f10
/* 40D8 */ lui    $at, 0x8000
/* 40DC */ b      .L40FC
/* 40E0 */ or     $a1, $a1, $at
.L40E4:
/* 40E4 */ b      .L40FC
/* 40E8 */ addiu  $a1, $zero, -0x1
/* 40EC */ mfc1   $a1, $f10
.L40F0:
/* 40F0 */ nop
/* 40F4 */ bltz   $a1, .L40E4
/* 40F8 */ nop
.L40FC:
/* 40FC */ lw     $t1, GOT_gDLL_amsfx($gp)
/* 4100 */ lw     $at, GOT_bss($gp)
/* 4104 */ ctc1   $t8, $31
/* 4108 */ lw     $t1, 0x0($t1)
/* 410C */ swc1   $f0, %lo(bss_24)($at)
/* 4110 */ andi   $t0, $a1, 0xFF
/* 4114 */ lw     $t2, 0x0($t1)
/* 4118 */ or     $a1, $t0, $zero
/* 411C */ lw     $t9, 0x14($t2)  # gDLL_amsfx[4]
/* 4120 */ jalr   $t9
/* 4124 */ nop
/* 4128 */ b      .L4154
/* 412C */ lw     $gp, 0x28($sp)
.L4130:
/* 4130 */ lw     $t3, GOT_gDLL_amsfx($gp)
/* 4134 */ lw     $a0, 0x3BC($s0)
/* 4138 */ lw     $t3, 0x0($t3)
/* 413C */ lw     $t4, 0x0($t3)
/* 4140 */ lw     $t9, 0x1C($t4)  # gDLL_amsfx[6]
/* 4144 */ jalr   $t9
/* 4148 */ nop
/* 414C */ lw     $gp, 0x28($sp)
/* 4150 */ sw     $zero, 0x3BC($s0)
.L4154:
/* 4154 */ lw     $t5, 0x34($sp)
.L4158:
/* 4158 */ andi   $t6, $t5, 0x4
/* 415C */ beql   $t6, $zero, .L4560
/* 4160 */ lw     $t3, 0x2F4($s0)
/* 4164 */ lh     $t7, 0x3D6($s0)
/* 4168 */ bgtzl  $t7, .L4234
/* 416C */ lw     $a0, 0x3B8($s0)
/* 4170 */ lw     $t8, 0x3B8($s0)
/* 4174 */ bnel   $t8, $zero, .L41F0
/* 4178 */ lw     $t4, 0x3C0($s0)
/* 417C */ lw     $t0, GOT_gDLL_amsfx($gp)
/* 4180 */ sw     $zero, 0x10($sp)
/* 4184 */ sw     $zero, 0x14($sp)
/* 4188 */ lw     $t0, 0x0($t0)
/* 418C */ sw     $zero, 0x18($sp)
/* 4190 */ lw     $a0, 0x58($sp)
/* 4194 */ lw     $t1, 0x0($t0)
/* 4198 */ addiu  $a1, $zero, 0x50D
/* 419C */ addiu  $a2, $zero, 0x7F
/* 41A0 */ lw     $t9, 0xC($t1)  # gDLL_amsfx[2]
/* 41A4 */ addiu  $a3, $s0, 0x3B8
/* 41A8 */ jalr   $t9
/* 41AC */ nop
/* 41B0 */ lw     $gp, 0x28($sp)
/* 41B4 */ sw     $zero, 0x10($sp)
/* 41B8 */ sw     $zero, 0x14($sp)
/* 41BC */ lw     $t2, GOT_gDLL_amsfx($gp)
/* 41C0 */ sw     $zero, 0x18($sp)
/* 41C4 */ lw     $a0, 0x58($sp)
/* 41C8 */ lw     $t2, 0x0($t2)
/* 41CC */ addiu  $a1, $zero, 0x28E
/* 41D0 */ addiu  $a2, $zero, 0x7F
/* 41D4 */ lw     $t3, 0x0($t2)
/* 41D8 */ or     $a3, $zero, $zero
/* 41DC */ lw     $t9, 0xC($t3)  # gDLL_amsfx[2]
/* 41E0 */ jalr   $t9
/* 41E4 */ nop
/* 41E8 */ lw     $gp, 0x28($sp)
/* 41EC */ lw     $t4, 0x3C0($s0)
.L41F0:
/* 41F0 */ bnel   $t4, $zero, .L4234
/* 41F4 */ lw     $a0, 0x3B8($s0)
/* 41F8 */ lw     $t5, GOT_gDLL_amsfx($gp)
/* 41FC */ sw     $zero, 0x10($sp)
/* 4200 */ sw     $zero, 0x14($sp)
/* 4204 */ lw     $t5, 0x0($t5)
/* 4208 */ sw     $zero, 0x18($sp)
/* 420C */ lw     $a0, 0x58($sp)
/* 4210 */ lw     $t6, 0x0($t5)
/* 4214 */ addiu  $a1, $zero, 0x50C
/* 4218 */ addiu  $a2, $zero, 0x7F
/* 421C */ lw     $t9, 0xC($t6)  # gDLL_amsfx[2]
/* 4220 */ addiu  $a3, $s0, 0x3C0
/* 4224 */ jalr   $t9
/* 4228 */ nop
/* 422C */ lw     $gp, 0x28($sp)
/* 4230 */ lw     $a0, 0x3B8($s0)
.L4234:
/* 4234 */ lui    $at, 0x3A00
/* 4238 */ beql   $a0, $zero, .L43C8
/* 423C */ lw     $a0, 0x3C0($s0)
/* 4240 */ lwc1   $f16, 0x394($s0)
/* 4244 */ mtc1   $at, $f18
/* 4248 */ lw     $t7, GOT_gDLL_amsfx($gp)
/* 424C */ lui    $at, 0x3F00
/* 4250 */ mul.s  $f6, $f16, $f18
/* 4254 */ lw     $t7, 0x0($t7)
/* 4258 */ mtc1   $at, $f8
/* 425C */ lw     $t8, 0x0($t7)
/* 4260 */ add.s  $f4, $f6, $f8
/* 4264 */ lw     $t9, 0x18($t8)  # gDLL_amsfx[5]
/* 4268 */ mfc1   $a1, $f4
/* 426C */ jalr   $t9
/* 4270 */ nop
/* 4274 */ lw     $t0, 0x64($sp)
/* 4278 */ lw     $gp, 0x28($sp)
/* 427C */ addiu  $a1, $zero, 0x1
/* 4280 */ slti   $at, $t0, 0x6
/* 4284 */ bnel   $at, $zero, .L42A8
/* 4288 */ lui    $at, 0x425C
/* 428C */ lw     $at, GOT_D_8008C958($gp)
/* 4290 */ lwc1   $f10, 0x394($s0)
/* 4294 */ lwc1   $f16, 0x0($at)
/* 4298 */ add.s  $f18, $f10, $f16
/* 429C */ b      .L42FC
/* 42A0 */ swc1   $f18, 0x394($s0)
/* 42A4 */ lui    $at, 0x425C
.L42A8:
/* 42A8 */ mtc1   $at, $f6
/* 42AC */ lwc1   $f0, 0x394($s0)
/* 42B0 */ lui    $at, 0x3F00
/* 42B4 */ c.lt.s $f6, $f0
/* 42B8 */ nop
/* 42BC */ bc1f   .L42E0
/* 42C0 */ nop
/* 42C4 */ mtc1   $at, $f8
/* 42C8 */ lw     $at, GOT_D_8008C958($gp)
/* 42CC */ lwc1   $f4, 0x0($at)
/* 42D0 */ mul.s  $f10, $f8, $f4
/* 42D4 */ sub.s  $f16, $f0, $f10
/* 42D8 */ b      .L42FC
/* 42DC */ swc1   $f16, 0x394($s0)
.L42E0:
/* 42E0 */ lw     $at, GOT_ro($gp)
/* 42E4 */ lwc1   $f18, %lo(ro_94)($at)
/* 42E8 */ lw     $at, GOT_D_8008C958($gp)
/* 42EC */ lwc1   $f6, 0x0($at)
/* 42F0 */ mul.s  $f8, $f18, $f6
/* 42F4 */ add.s  $f4, $f0, $f8
/* 42F8 */ swc1   $f4, 0x394($s0)
.L42FC:
/* 42FC */ lui    $at, 0x42B4
/* 4300 */ mtc1   $at, $f2
/* 4304 */ lwc1   $f0, 0x394($s0)
/* 4308 */ lui    $at, 0x4F00
/* 430C */ c.lt.s $f2, $f0
/* 4310 */ nop
/* 4314 */ bc1fl  .L4328
/* 4318 */ cfc1   $t1, $31
/* 431C */ swc1   $f2, 0x394($s0)
/* 4320 */ lwc1   $f0, 0x394($s0)
/* 4324 */ cfc1   $t1, $31
.L4328:
/* 4328 */ ctc1   $a1, $31
/* 432C */ lw     $a0, 0x3B8($s0)
/* 4330 */ cvt.w.s $f10, $f0
/* 4334 */ cfc1   $a1, $31
/* 4338 */ nop
/* 433C */ andi   $a1, $a1, 0x78
/* 4340 */ beql   $a1, $zero, .L4390
/* 4344 */ mfc1   $a1, $f10
/* 4348 */ mtc1   $at, $f10
/* 434C */ addiu  $a1, $zero, 0x1
/* 4350 */ sub.s  $f10, $f0, $f10
/* 4354 */ ctc1   $a1, $31
/* 4358 */ nop
/* 435C */ cvt.w.s $f10, $f10
/* 4360 */ cfc1   $a1, $31
/* 4364 */ nop
/* 4368 */ andi   $a1, $a1, 0x78
/* 436C */ bnez   $a1, .L4384
/* 4370 */ nop
/* 4374 */ mfc1   $a1, $f10
/* 4378 */ lui    $at, 0x8000
/* 437C */ b      .L439C
/* 4380 */ or     $a1, $a1, $at
.L4384:
/* 4384 */ b      .L439C
/* 4388 */ addiu  $a1, $zero, -0x1
/* 438C */ mfc1   $a1, $f10
.L4390:
/* 4390 */ nop
/* 4394 */ bltz   $a1, .L4384
/* 4398 */ nop
.L439C:
/* 439C */ lw     $t3, GOT_gDLL_amsfx($gp)
/* 43A0 */ ctc1   $t1, $31
/* 43A4 */ andi   $t2, $a1, 0xFF
/* 43A8 */ lw     $t3, 0x0($t3)
/* 43AC */ or     $a1, $t2, $zero
/* 43B0 */ lw     $t4, 0x0($t3)
/* 43B4 */ lw     $t9, 0x14($t4)  # gDLL_amsfx[4]
/* 43B8 */ jalr   $t9
/* 43BC */ nop
/* 43C0 */ lw     $gp, 0x28($sp)
/* 43C4 */ lw     $a0, 0x3C0($s0)
.L43C8:
/* 43C8 */ lui    $at, 0x4296
/* 43CC */ beql   $a0, $zero, .L4560
/* 43D0 */ lw     $t3, 0x2F4($s0)
/* 43D4 */ lwc1   $f16, 0x390($s0)
/* 43D8 */ mtc1   $at, $f18
/* 43DC */ lw     $t5, GOT_gDLL_amsfx($gp)
/* 43E0 */ lw     $at, GOT_ro($gp)
/* 43E4 */ div.s  $f6, $f16, $f18
/* 43E8 */ lw     $t5, 0x0($t5)
/* 43EC */ lwc1   $f8, %lo(ro_98)($at)
/* 43F0 */ lw     $t6, 0x0($t5)
/* 43F4 */ lw     $t9, 0x18($t6)  # gDLL_amsfx[5]
/* 43F8 */ add.s  $f4, $f6, $f8
/* 43FC */ mfc1   $a1, $f4
/* 4400 */ jalr   $t9
/* 4404 */ nop
/* 4408 */ lw     $t7, 0x64($sp)
/* 440C */ lw     $gp, 0x28($sp)
/* 4410 */ addiu  $a1, $zero, 0x1
/* 4414 */ slti   $at, $t7, 0x6
/* 4418 */ bnel   $at, $zero, .L444C
/* 441C */ lui    $at, 0x3F00
/* 4420 */ mtc1   $t7, $f10
/* 4424 */ lw     $at, GOT_ro($gp)
/* 4428 */ cvt.s.w $f16, $f10
/* 442C */ lwc1   $f18, %lo(ro_9C)($at)
/* 4430 */ lui    $at, 0x4170
/* 4434 */ mtc1   $at, $f8
/* 4438 */ mul.s  $f6, $f16, $f18
/* 443C */ add.s  $f4, $f6, $f8
/* 4440 */ b      .L4488
/* 4444 */ swc1   $f4, 0x390($s0)
/* 4448 */ lui    $at, 0x3F00
.L444C:
/* 444C */ mtc1   $at, $f10
/* 4450 */ lw     $at, GOT_D_8008C958($gp)
/* 4454 */ lwc1   $f0, 0x390($s0)
/* 4458 */ lwc1   $f16, 0x0($at)
/* 445C */ mul.s  $f2, $f10, $f16
/* 4460 */ c.lt.s $f2, $f0
/* 4464 */ nop
/* 4468 */ bc1fl  .L4480
/* 446C */ mtc1   $zero, $f6
/* 4470 */ sub.s  $f18, $f0, $f2
/* 4474 */ b      .L4488
/* 4478 */ swc1   $f18, 0x390($s0)
/* 447C */ mtc1   $zero, $f6
.L4480:
/* 4480 */ nop
/* 4484 */ swc1   $f6, 0x390($s0)
.L4488:
/* 4488 */ lui    $at, 0x42FE
/* 448C */ mtc1   $at, $f8
/* 4490 */ lwc1   $f0, 0x390($s0)
/* 4494 */ lui    $at, 0x42FE
/* 4498 */ c.lt.s $f8, $f0
/* 449C */ nop
/* 44A0 */ bc1fl  .L44BC
/* 44A4 */ cfc1   $t8, $31
/* 44A8 */ mtc1   $at, $f4
/* 44AC */ nop
/* 44B0 */ swc1   $f4, 0x390($s0)
/* 44B4 */ lwc1   $f0, 0x390($s0)
/* 44B8 */ cfc1   $t8, $31
.L44BC:
/* 44BC */ ctc1   $a1, $31
/* 44C0 */ lw     $a0, 0x3C0($s0)
/* 44C4 */ lui    $at, 0x4F00
/* 44C8 */ cvt.w.s $f10, $f0
/* 44CC */ cfc1   $a1, $31
/* 44D0 */ nop
/* 44D4 */ andi   $a1, $a1, 0x78
/* 44D8 */ beql   $a1, $zero, .L4528
/* 44DC */ mfc1   $a1, $f10
/* 44E0 */ mtc1   $at, $f10
/* 44E4 */ addiu  $a1, $zero, 0x1
/* 44E8 */ sub.s  $f10, $f0, $f10
/* 44EC */ ctc1   $a1, $31
/* 44F0 */ nop
/* 44F4 */ cvt.w.s $f10, $f10
/* 44F8 */ cfc1   $a1, $31
/* 44FC */ nop
/* 4500 */ andi   $a1, $a1, 0x78
/* 4504 */ bnez   $a1, .L451C
/* 4508 */ nop
/* 450C */ mfc1   $a1, $f10
/* 4510 */ lui    $at, 0x8000
/* 4514 */ b      .L4534
/* 4518 */ or     $a1, $a1, $at
.L451C:
/* 451C */ b      .L4534
/* 4520 */ addiu  $a1, $zero, -0x1
/* 4524 */ mfc1   $a1, $f10
.L4528:
/* 4528 */ nop
/* 452C */ bltz   $a1, .L451C
/* 4530 */ nop
.L4534:
/* 4534 */ lw     $t1, GOT_gDLL_amsfx($gp)
/* 4538 */ ctc1   $t8, $31
/* 453C */ andi   $t0, $a1, 0xFF
/* 4540 */ lw     $t1, 0x0($t1)
/* 4544 */ or     $a1, $t0, $zero
/* 4548 */ lw     $t2, 0x0($t1)
/* 454C */ lw     $t9, 0x14($t2)  # gDLL_amsfx[4]
/* 4550 */ jalr   $t9
/* 4554 */ nop
/* 4558 */ lw     $gp, 0x28($sp)
/* 455C */ lw     $t3, 0x2F4($s0)
.L4560:
/* 4560 */ bnel   $t3, $zero, .L4588
/* 4564 */ lw     $t4, 0x2F8($s0)
/* 4568 */ lw     $t9, GOT_dllLoad($gp)
/* 456C */ addiu  $a0, $zero, 0x1025
/* 4570 */ addiu  $a1, $zero, 0x1
/* 4574 */ jalr   $t9
/* 4578 */ nop
/* 457C */ lw     $gp, 0x28($sp)
/* 4580 */ sw     $v0, 0x2F4($s0)
/* 4584 */ lw     $t4, 0x2F8($s0)
.L4588:
/* 4588 */ bnel   $t4, $zero, .L45B0
/* 458C */ lh     $t5, 0x3D6($s0)
/* 4590 */ lw     $t9, GOT_dllLoad($gp)
/* 4594 */ addiu  $a0, $zero, 0x1026
/* 4598 */ addiu  $a1, $zero, 0x1
/* 459C */ jalr   $t9
/* 45A0 */ nop
/* 45A4 */ lw     $gp, 0x28($sp)
/* 45A8 */ sw     $v0, 0x2F8($s0)
/* 45AC */ lh     $t5, 0x3D6($s0)
.L45B0:
/* 45B0 */ bgtz   $t5, .L475C
/* 45B4 */ nop
/* 45B8 */ lw     $at, GOT_ro($gp)
/* 45BC */ lw     $t6, 0x64($sp)
/* 45C0 */ lwc1   $f16, %lo(ro_A0)($at)
/* 45C4 */ slti   $at, $t6, 0xB
/* 45C8 */ bnez   $at, .L4630
/* 45CC */ swc1   $f16, 0x54($sp)
/* 45D0 */ mtc1   $t6, $f18
/* 45D4 */ lw     $at, GOT_ro($gp)
/* 45D8 */ addiu  $t7, $zero, -0x1
/* 45DC */ cvt.s.w $f6, $f18
/* 45E0 */ lwc1   $f8, %lo(ro_A4)($at)
/* 45E4 */ lw     $at, GOT_ro($gp)
/* 45E8 */ addiu  $t8, $sp, 0x54
/* 45EC */ sw     $t8, 0x14($sp)
/* 45F0 */ lwc1   $f10, %lo(ro_A8)($at)
/* 45F4 */ mul.s  $f4, $f8, $f6
/* 45F8 */ swc1   $f6, 0x54($sp)
/* 45FC */ sw     $t7, 0x10($sp)
/* 4600 */ lw     $a0, 0x58($sp)
/* 4604 */ or     $a1, $zero, $zero
/* 4608 */ or     $a2, $zero, $zero
/* 460C */ addiu  $a3, $zero, 0x404
/* 4610 */ add.s  $f16, $f4, $f10
/* 4614 */ swc1   $f16, 0x54($sp)
/* 4618 */ lw     $t0, 0x2F4($s0)
/* 461C */ lw     $t1, 0x0($t0)
/* 4620 */ lw     $t9, 0x4($t1)
/* 4624 */ jalr   $t9
/* 4628 */ nop
/* 462C */ lw     $gp, 0x28($sp)
.L4630:
/* 4630 */ addiu  $t2, $zero, 0x1E
/* 4634 */ sh     $t2, 0x3D6($s0)
/* 4638 */ lw     $t3, 0x58($sp)
/* 463C */ lwc1   $f18, 0x60($sp)
/* 4640 */ lh     $v0, 0x4($t3)
/* 4644 */ slti   $at, $v0, 0x3E9
/* 4648 */ bnez   $at, .L46D0
/* 464C */ lui    $at, 0xBF80
/* 4650 */ mtc1   $at, $f8
/* 4654 */ nop
/* 4658 */ c.lt.s $f18, $f8
/* 465C */ nop
/* 4660 */ bc1fl  .L46D4
/* 4664 */ slti   $at, $v0, -0x3E8
/* 4668 */ mtc1   $v0, $f6
/* 466C */ lui    $at, 0x45FA
/* 4670 */ mtc1   $at, $f10
/* 4674 */ cvt.s.w $f4, $f6
/* 4678 */ lw     $at, GOT_ro($gp)
/* 467C */ addiu  $t4, $zero, -0x1
/* 4680 */ sw     $t4, 0x10($sp)
/* 4684 */ lwc1   $f6, %lo(ro_AC)($at)
/* 4688 */ neg.s  $f8, $f18
/* 468C */ div.s  $f16, $f4, $f10
/* 4690 */ sw     $zero, 0x14($sp)
/* 4694 */ or     $a0, $t3, $zero
/* 4698 */ or     $a1, $zero, $zero
/* 469C */ addiu  $a2, $sp, 0x3C
/* 46A0 */ addiu  $a3, $zero, 0x404
/* 46A4 */ div.s  $f4, $f8, $f6
/* 46A8 */ swc1   $f16, 0x44($sp)
/* 46AC */ mul.s  $f10, $f16, $f4
/* 46B0 */ swc1   $f10, 0x44($sp)
/* 46B4 */ lw     $t5, 0x2F8($s0)
/* 46B8 */ lw     $t6, 0x0($t5)
/* 46BC */ lw     $t9, 0x4($t6)
/* 46C0 */ jalr   $t9
/* 46C4 */ nop
/* 46C8 */ b      .L475C
/* 46CC */ lw     $gp, 0x28($sp)
.L46D0:
/* 46D0 */ slti   $at, $v0, -0x3E8
.L46D4:
/* 46D4 */ beqz   $at, .L475C
/* 46D8 */ lwc1   $f18, 0x60($sp)
/* 46DC */ lui    $at, 0xBF80
/* 46E0 */ mtc1   $at, $f8
/* 46E4 */ nop
/* 46E8 */ c.lt.s $f18, $f8
/* 46EC */ nop
/* 46F0 */ bc1f   .L475C
/* 46F4 */ nop
/* 46F8 */ mtc1   $v0, $f6
/* 46FC */ lui    $at, 0xC5FA
/* 4700 */ mtc1   $at, $f4
/* 4704 */ cvt.s.w $f16, $f6
/* 4708 */ lw     $at, GOT_ro($gp)
/* 470C */ addiu  $t7, $zero, -0x1
/* 4710 */ sw     $t7, 0x10($sp)
/* 4714 */ lwc1   $f6, %lo(ro_B0)($at)
/* 4718 */ neg.s  $f8, $f18
/* 471C */ div.s  $f10, $f16, $f4
/* 4720 */ sw     $zero, 0x14($sp)
/* 4724 */ lw     $a0, 0x58($sp)
/* 4728 */ addiu  $a1, $zero, 0x1
/* 472C */ addiu  $a2, $sp, 0x3C
/* 4730 */ addiu  $a3, $zero, 0x404
/* 4734 */ div.s  $f16, $f8, $f6
/* 4738 */ swc1   $f10, 0x44($sp)
/* 473C */ mul.s  $f4, $f10, $f16
/* 4740 */ swc1   $f4, 0x44($sp)
/* 4744 */ lw     $t8, 0x2F8($s0)
/* 4748 */ lw     $t0, 0x0($t8)
/* 474C */ lw     $t9, 0x4($t0)
/* 4750 */ jalr   $t9
/* 4754 */ nop
/* 4758 */ lw     $gp, 0x28($sp)
.L475C:
/* 475C */ lw     $t2, GOT_D_8008C950($gp)
/* 4760 */ lh     $t1, 0x3D6($s0)
/* 4764 */ lbu    $t2, 0x0($t2)
/* 4768 */ subu   $t3, $t1, $t2
/* 476C */ sh     $t3, 0x3D6($s0)
/* 4770 */ lw     $ra, 0x2C($sp)
/* 4774 */ lw     $s0, 0x24($sp)
/* 4778 */ jr     $ra
/* 477C */ addiu  $sp, $sp, 0x58

# does nothing
# export 20
glabel IMSnow_emptyExport20
/* 4780 */ sw     $a0, 0x0($sp)
/* 4784 */ sw     $a1, 0x4($sp)
/* 4788 */ sw     $a2, 0x8($sp)
/* 478C */ jr     $ra
/* 4790 */ nop
/* 4794 */ nop
/* 4798 */ nop
/* 479C */ nop

dll_rodata
ro_0:
    .asciz "Finished Is SEt for Some Reason \n"
    .balign 4
ro_24:
    .word 0x40333333  # 2.8f
ro_28:
    .word 0x40333333  # 2.8f
ro_2C:
    .word 0x3F6FFFFF  # 0.9375f
ro_30:
    .word 0x451C4000  # 2500f
ro_34:
    .word 0x3E4CCCCD  # 0.2f
ro_38:
    .word 0xC0066666  # -2.1f
ro_3C:
    .word 0xBF99999A  # -1.2f
ro_40:
    .word 0x3DA3D70A  # 0.08f
ro_44:
    .word 0x3C888885  # 0.0166667f
ro_48:
    .word 0xC0933333  # -4.6f
ro_4C:
    .word 0x3C888885  # 0.0166667f
ro_50:
    .word 0x3C888885  # 0.0166667f
ro_54:
    .word 0x3F888889  # 1.06667f
ro_58:
    .word 0x3F6FFFFF  # 0.9375f
ro_5C:
    .word 0x3D4CCCCD  # 0.05f
ro_60:
    .word 0x3D886595  # 0.0666f
ro_64:
    .word 0xC0733333  # -3.8f
ro_68:
    .word 0x3F888889  # 1.06667f
ro_6C:
    .word 0x3F6FFFFF  # 0.9375f
ro_70:
    .word 0x3D4CCCCD  # 0.05f
ro_74:
    .word 0x3D886595  # 0.0666f
ro_78:
    .word 0x3F4CCCCD  # 0.8f
ro_7C:
    .word 0x3F6FFFFF  # 0.9375f
ro_80:
    .word 0x3E4CCCCD  # 0.2f
ro_84:
    .word 0x4139999A  # 11.6f
ro_88:
    .word 0x3DCCCCCD  # 0.1f
ro_8C:
    .word 0x46EA6000  # 30000f
ro_90:
    .word 0x3DCCCCCD  # 0.1f
ro_94:
    .word 0x3E4CCCCD  # 0.2f
ro_98:
    .word 0x3E4CCCCD  # 0.2f
ro_9C:
    .word 0x3F19999A  # 0.6f
ro_A0:
    .word 0x3F333333  # 0.7f
ro_A4:
    .word 0x3C23D70A  # 0.01f
ro_A8:
    .word 0x3DCCCCCD  # 0.1f
ro_AC:
    .word 0x40733333  # 3.8f
ro_B0:
    .asciz "@s33"
    .balign 4
    .word 0x00000000
    .word 0x00000000

dll_data
data_0:
    .word 0xC0D00000  # -6.5f
    .word 0x00000000
    .word 0xC0E00000  # -7f
    .word 0x40D00000  # 6.5f
    .word 0x00000000
    .word 0xC0E00000  # -7f
    .word 0x40D00000  # 6.5f
    .word 0x00000000
    .word 0x40E00000  # 7f
    .word 0xC0D00000  # -6.5f
    .word 0x00000000
    .word 0x40E00000  # 7f
data_30:
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
data_40:
    .word 0x00000000
    .word 0x3F800000  # 1f
    .word 0xC1900000  # -18f
    .word 0xC0D00000  # -6.5f
    .word 0x3F800000  # 1f
    .word 0xC0E00000  # -7f
    .word 0x40D00000  # 6.5f
    .word 0x3F800000  # 1f
    .word 0xC0E00000  # -7f
    .word 0xC0C00000  # -6f
    .word 0x3F800000  # 1f
    .word 0x41300000  # 11f
    .word 0x40C00000  # 6f
    .word 0x3F800000  # 1f
    .word 0x41300000  # 11f
data_7C:
    .word 0x40A00000  # 5f
    .word 0x40800000  # 4f
    .word 0x40800000  # 4f
    .word 0x40900000  # 4.5f
    .word 0x40900000  # 4.5f
data_90:
    .word 0x41680000  # 14.5f
    .word 0x00000000
    .word 0x41100000  # 9f
    .word 0xC1680000  # -14.5f
    .word 0x00000000
    .word 0x41100000  # 9f
data_A8:
    .word 0x00000000
data_AC:
    .word 0x05050505
data_B0:
    .word 0x00000006
    .word 0x00000069
    .word 0x00000069
    .word 0x000000FF

dll_bss
bss_0: .space 0x4
bss_4: .space 0x4
bss_8: .space 0x18
bss_20: .space 0x4
bss_24: .space 0xC
