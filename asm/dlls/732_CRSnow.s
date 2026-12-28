# DLL 732 (id 0x820B): CRSnow (objects: CRSnowBike, CRSnowClawBike, CRSnowClawBike2, CRSnowClawBike3)
# text 0x4B50, rodata 0x160, data 0x120, bss 0x30
.include "dll.inc"

dll_header 21, 1, 1
dll_ctor   CRSnow_ctor
dll_dtor   CRSnow_dtor
dll_export CRSnow_setup  # 0
dll_export CRSnow_control  # 1
dll_export CRSnow_update  # 2
dll_export CRSnow_print  # 3
dll_export CRSnow_free  # 4
dll_export CRSnow_getModelFlags  # 5
dll_export CRSnow_getStateSize  # 6
dll_export CRSnow_tryMount  # 7
dll_export CRSnow_getMountSide  # 8
dll_export CRSnow_getSeatPos  # 9
dll_export CRSnow_checkDismount  # 10
dll_export CRSnow_getDismountSide  # 11
dll_export CRSnow_getCameraFocus  # 12
dll_export CRSnow_getRideState  # 13
dll_export CRSnow_setRideState  # 14
dll_export CRSnow_getSteerLean  # 15
dll_export CRSnow_getRiderAnimSpeed  # 16
dll_export CRSnow_getRacePlace  # 17
dll_export CRSnow_placeOnTrackStart  # 18
dll_export CRSnow_emptyExport19  # 19
dll_export CRSnow_emptyExport20  # 20
dll_header_end

dll_got
got_import gDLL_race, 0x10
got_import mathRnd, 0x14
got_import bzero, 0x18
got_import gDLL_objcollide, 0x1C
got_import objSetAnim, 0x20
got_import objAddObjectType, 0x24
got_import texLoad, 0x28
got_import bitTableGet, 0x2C
got_import objGetPlayer, 0x30
got_import vec3fDistance, 0x34
got_import mtxfTransformPoint, 0x38
got_import gDLL_amsfx, 0x3C
got_import dllFree, 0x40
got_func   CRSnow_placeOnTrackStart, 0x44
got_import trackFindBlock, 0x48
got_import D_8008C958, 0x4C
got_import arctan2f, 0x50
got_import hitTrackHeightNearest, 0x54
got_import D_8008C950, 0x58
got_import sqrtf, 0x5C
got_import diPrintf, 0x60
got_import gDLL_hud, 0x64
got_import gDLL_animseq, 0x68
got_import camEnableShakeOffset, 0x6C
got_import camSetShake, 0x70
got_import gDLL_partfx, 0x74
got_import mtxfFromInverseTransform, 0x78
got_import D_8008C960, 0x7C
got_import gDLL_expgfx, 0x80
got_import objDrawModel, 0x84
got_import objGetAttachPoint, 0x88
got_import objFreeObjectType, 0x8C
got_import texFreeTexture, 0x90
got_import joyGetPressed, 0x94
got_import trackFindRecord, 0x98
got_import dlSetPrimColour, 0x9C
got_import mtxfFromTransform, 0xA0
got_import objMove, 0xA4
got_import joyGetStickXAt, 0xA8
got_import joyGetStickYAt, 0xAC
got_import objGetHit, 0xB0
got_import bitTableSet, 0xB4
got_import hitLinesMove, 0xB8
got_import bcopy, 0xBC
got_import dllLoad, 0xC0
dll_gp_relocs
    .word CRSnow_moveAlongTrack
    .word CRSnow_setup
    .word CRSnow_control
    .word CRSnow_update
    .word CRSnow_print
    .word CRSnow_free
    .word CRSnow_tryMount
    .word CRSnow_checkDismount
    .word CRSnow_setRideState
    .word CRSnow_getSteerLean
    .word CRSnow_getRiderAnimSpeed
    .word CRSnow_placeOnTrackStart
    .word CRSnow_driveFx
    .word CRSnow_initDriveValues
    .word CRSnow_movePlayerBike
    .word CRSnow_moveRivalBike
    .word CRSnow_readStick
    .word CRSnow_buildMatrix
    .word CRSnow_checkHits
    .word CRSnow_seqCallback
    .word CRSnow_collideWalls
    .word CRSnow_steerAlongTrack
    .word CRSnow_resetCollision
    .word CRSnow_updateSounds
dll_data_relocs
dll_got_end

dll_text

# advances the race position by a distance; random branch where the track forks
glabel CRSnow_moveAlongTrack
/* 0000 */ lui    $gp, 0x0
/* 0004 */ ori    $gp, $gp, 0x0
/* 0008 */ nop
/* 000C */ addiu  $sp, $sp, -0x38
/* 0010 */ sw     $a2, 0x40($sp)
/* 0014 */ or     $a2, $a0, $zero
/* 0018 */ sw     $ra, 0x24($sp)
/* 001C */ sw     $gp, 0x20($sp)
/* 0020 */ sw     $a0, 0x38($sp)
/* 0024 */ sw     $a1, 0x3C($sp)
/* 0028 */ lw     $t7, GOT_gDLL_race($gp)
/* 002C */ lw     $t6, 0x3C($sp)
/* 0030 */ lw     $v1, 0xB8($a2)
/* 0034 */ lw     $t7, 0x0($t7)
/* 0038 */ lw     $a0, 0x28($t6)
/* 003C */ sw     $v1, 0x2C($sp)
/* 0040 */ lw     $t8, 0x0($t7)
/* 0044 */ addiu  $a1, $sp, 0x30
/* 0048 */ lw     $t9, 0x24($t8)  # gDLL_race[8]
/* 004C */ jalr   $t9
/* 0050 */ nop
/* 0054 */ lw     $t0, 0x24($v0)
/* 0058 */ addiu  $at, $zero, -0x1
/* 005C */ lw     $gp, 0x20($sp)
/* 0060 */ bne    $t0, $at, .L98
/* 0064 */ lw     $v1, 0x2C($sp)
/* 0068 */ lw     $t9, GOT_mathRnd($gp)
/* 006C */ or     $a0, $zero, $zero
/* 0070 */ addiu  $a1, $zero, 0x1
/* 0074 */ jalr   $t9
/* 0078 */ sw     $v1, 0x2C($sp)
/* 007C */ lw     $v1, 0x2C($sp)
/* 0080 */ sll    $t3, $v0, 7
/* 0084 */ lw     $gp, 0x20($sp)
/* 0088 */ lbu    $t4, 0x3F4($v1)
/* 008C */ andi   $t5, $t4, 0xFF7F
/* 0090 */ or     $t6, $t3, $t5
/* 0094 */ sb     $t6, 0x3F4($v1)
.L98:
/* 0098 */ lw     $t9, GOT_gDLL_race($gp)
/* 009C */ sw     $zero, 0x10($sp)
/* 00A0 */ lw     $t7, 0x3F4($v1)
/* 00A4 */ lw     $t9, 0x0($t9)
/* 00A8 */ lw     $a0, 0x3C($sp)
/* 00AC */ srl    $t8, $t7, 31
/* 00B0 */ sw     $t8, 0x14($sp)
/* 00B4 */ lw     $t0, 0x0($t9)
/* 00B8 */ lw     $a2, 0x40($sp)
/* 00BC */ addiu  $a3, $zero, 0x1
/* 00C0 */ lw     $t9, 0x18($t0)  # gDLL_race[5]
/* 00C4 */ addiu  $a1, $a0, 0x18
/* 00C8 */ jalr   $t9
/* 00CC */ nop
/* 00D0 */ lw     $gp, 0x20($sp)
/* 00D4 */ lw     $ra, 0x24($sp)
/* 00D8 */ addiu  $sp, $sp, 0x38
/* 00DC */ jr     $ra
/* 00E0 */ nop

glabel CRSnow_ctor
/* 00E4 */ sw     $a0, 0x0($sp)
/* 00E8 */ jr     $ra
/* 00EC */ nop

glabel CRSnow_dtor
/* 00F0 */ sw     $a0, 0x0($sp)
/* 00F4 */ jr     $ra
/* 00F8 */ nop

# export 0
glabel CRSnow_setup
/* 00FC */ lui    $gp, 0x0
/* 0100 */ ori    $gp, $gp, 0x0
/* 0104 */ nop
/* 0108 */ addiu  $sp, $sp, -0x50
/* 010C */ sw     $s2, 0x24($sp)
/* 0110 */ sw     $s1, 0x20($sp)
/* 0114 */ or     $s1, $a0, $zero
/* 0118 */ or     $s2, $a1, $zero
/* 011C */ sw     $ra, 0x2C($sp)
/* 0120 */ sw     $gp, 0x28($sp)
/* 0124 */ sw     $s0, 0x1C($sp)
/* 0128 */ sw     $a2, 0x58($sp)
/* 012C */ lw     $t6, GOT_data($gp)
/* 0130 */ lw     $t9, GOT_bzero($gp)
/* 0134 */ addiu  $a1, $zero, 0x3F8
/* 0138 */ lw     $t6, %lo(data_108)($t6)
/* 013C */ sw     $t6, 0x3C($sp)
/* 0140 */ lw     $t7, 0x4C($s1)
/* 0144 */ sw     $t7, 0x40($sp)
/* 0148 */ lw     $s0, 0xB8($s1)
/* 014C */ jalr   $t9
/* 0150 */ or     $a0, $s0, $zero
/* 0154 */ lbu    $t9, 0x18($s2)
/* 0158 */ lw     $gp, 0x28($sp)
/* 015C */ sw     $zero, 0x2F4($s0)
/* 0160 */ sll    $t0, $t9, 8
/* 0164 */ lw     $t2, GOT_text($gp)
/* 0168 */ sh     $t0, 0x3E0($s0)
/* 016C */ lh     $t1, 0x3E0($s0)
/* 0170 */ lw     $t3, GOT_gDLL_objcollide($gp)
/* 0174 */ sw     $zero, 0x2F8($s0)
/* 0178 */ addiu  $t2, $t2, %lo(CRSnow_seqCallback)
/* 017C */ sw     $t2, 0xBC($s1)
/* 0180 */ sh     $t1, 0x0($s1)
/* 0184 */ lw     $t3, 0x0($t3)
/* 0188 */ addiu  $a0, $s0, 0x4C
/* 018C */ sw     $a0, 0x34($sp)
/* 0190 */ lw     $t4, 0x0($t3)
/* 0194 */ lui    $a2, 0x104
/* 0198 */ ori    $a2, $a2, 0x7
/* 019C */ lw     $t9, 0x4($t4)  # gDLL_objcollide[0]
/* 01A0 */ or     $a1, $zero, $zero
/* 01A4 */ addiu  $a3, $zero, 0x1
/* 01A8 */ jalr   $t9
/* 01AC */ nop
/* 01B0 */ lw     $gp, 0x28($sp)
/* 01B4 */ addiu  $t5, $sp, 0x3C
/* 01B8 */ sw     $t5, 0x10($sp)
/* 01BC */ lw     $t6, GOT_gDLL_objcollide($gp)
/* 01C0 */ lw     $a2, GOT_data($gp)
/* 01C4 */ lw     $a3, GOT_data($gp)
/* 01C8 */ lw     $t6, 0x0($t6)
/* 01CC */ lw     $a0, 0x34($sp)
/* 01D0 */ addiu  $a1, $zero, 0x4
/* 01D4 */ lw     $t7, 0x0($t6)
/* 01D8 */ addiu  $a2, $a2, %lo(data_24)
/* 01DC */ addiu  $a3, $a3, %lo(data_54)
/* 01E0 */ lw     $t9, 0xC($t7)  # gDLL_objcollide[2]
/* 01E4 */ jalr   $t9
/* 01E8 */ nop
/* 01EC */ lbu    $t8, 0x19($s2)
/* 01F0 */ lw     $gp, 0x28($sp)
/* 01F4 */ beqz   $t8, .L204
/* 01F8 */ addiu  $t0, $zero, 0x3
/* 01FC */ b      .L20C
/* 0200 */ sb     $t0, 0x3EE($s0)
.L204:
/* 0204 */ addiu  $t1, $zero, 0x5
/* 0208 */ sb     $t1, 0x3EE($s0)
.L20C:
/* 020C */ lw     $t9, GOT_text($gp)
/* 0210 */ or     $a0, $s1, $zero
/* 0214 */ or     $a1, $s0, $zero
/* 0218 */ addiu  $t9, $t9, %lo(CRSnow_resetCollision)
/* 021C */ jalr   $t9
/* 0220 */ nop
/* 0224 */ lw     $gp, 0x28($sp)
/* 0228 */ or     $a0, $s1, $zero
/* 022C */ addiu  $a1, $s0, 0x2AC
/* 0230 */ lw     $t9, GOT_text($gp)
/* 0234 */ addiu  $t9, $t9, %lo(CRSnow_initDriveValues)
/* 0238 */ jalr   $t9
/* 023C */ nop
/* 0240 */ lw     $gp, 0x28($sp)
/* 0244 */ or     $a0, $s1, $zero
/* 0248 */ or     $a1, $zero, $zero
/* 024C */ lw     $t9, GOT_objSetAnim($gp)
/* 0250 */ addiu  $a2, $zero, 0x0
/* 0254 */ or     $a3, $zero, $zero
/* 0258 */ jalr   $t9
/* 025C */ nop
/* 0260 */ lw     $v1, 0x64($s1)
/* 0264 */ lw     $gp, 0x28($sp)
/* 0268 */ addiu  $v0, $zero, -0x1
/* 026C */ beql   $v1, $zero, .L284
/* 0270 */ lbu    $t4, 0x19($s2)
/* 0274 */ lw     $t2, 0x30($v1)
/* 0278 */ ori    $t3, $t2, 0x4A10
/* 027C */ sw     $t3, 0x30($v1)
/* 0280 */ lbu    $t4, 0x19($s2)
.L284:
/* 0284 */ beql   $t4, $zero, .L29C
/* 0288 */ sw     $v0, 0x28($s0)
/* 028C */ lbu    $t5, 0x3EF($s0)
/* 0290 */ ori    $t6, $t5, 0x20
/* 0294 */ sb     $t6, 0x3EF($s0)
/* 0298 */ sw     $v0, 0x28($s0)
.L29C:
/* 029C */ sw     $v0, 0x2C($s0)
/* 02A0 */ sw     $v0, 0x30($s0)
/* 02A4 */ lbu    $t7, 0x1C($s2)
/* 02A8 */ or     $a0, $s1, $zero
/* 02AC */ addiu  $a1, $zero, 0xB
/* 02B0 */ sb     $t7, 0x48($s0)
/* 02B4 */ lbu    $t9, 0x1D($s2)
/* 02B8 */ sb     $t9, 0x49($s0)
/* 02BC */ lwc1   $f4, 0xC($s1)
/* 02C0 */ swc1   $f4, 0xC($s0)
/* 02C4 */ lwc1   $f6, 0x10($s1)
/* 02C8 */ swc1   $f6, 0x10($s0)
/* 02CC */ lwc1   $f8, 0x14($s1)
/* 02D0 */ swc1   $f8, 0x14($s0)
/* 02D4 */ lw     $t9, GOT_objAddObjectType($gp)
/* 02D8 */ jalr   $t9
/* 02DC */ nop
/* 02E0 */ lw     $gp, 0x28($sp)
/* 02E4 */ addiu  $a0, $zero, 0x186
/* 02E8 */ lw     $t9, GOT_texLoad($gp)
/* 02EC */ jalr   $t9
/* 02F0 */ nop
/* 02F4 */ lw     $gp, 0x28($sp)
/* 02F8 */ addiu  $a0, $zero, 0x89
/* 02FC */ lw     $t9, GOT_texLoad($gp)
/* 0300 */ lw     $at, GOT_bss($gp)
/* 0304 */ jalr   $t9
/* 0308 */ sw     $v0, %lo(bss_0)($at)
/* 030C */ lw     $gp, 0x28($sp)
/* 0310 */ addiu  $a0, $zero, 0x3C
/* 0314 */ lw     $t9, GOT_texLoad($gp)
/* 0318 */ lw     $at, GOT_bss($gp)
/* 031C */ jalr   $t9
/* 0320 */ sw     $v0, %lo(bss_4)($at)
/* 0324 */ lw     $gp, 0x28($sp)
/* 0328 */ lw     $t8, 0x40($sp)
/* 032C */ lw     $at, GOT_bss($gp)
/* 0330 */ lw     $t9, GOT_bitTableGet($gp)
/* 0334 */ sw     $v0, %lo(bss_8)($at)
/* 0338 */ jalr   $t9
/* 033C */ lh     $a0, 0x1E($t8)
/* 0340 */ beqz   $v0, .L350
/* 0344 */ lw     $gp, 0x28($sp)
/* 0348 */ b      .L354
/* 034C */ addiu  $v0, $zero, 0x1
.L350:
/* 0350 */ or     $v0, $zero, $zero
.L354:
/* 0354 */ lbu    $t0, 0x3EF($s0)
/* 0358 */ lw     $t4, GOT_data($gp)
/* 035C */ or     $t1, $t0, $v0
/* 0360 */ sb     $t1, 0x3EF($s0)
/* 0364 */ lbu    $t2, 0x1C($s2)
/* 0368 */ addiu  $t4, $t4, %lo(data_0)
/* 036C */ sll    $t3, $t2, 2
/* 0370 */ subu   $t3, $t3, $t2
/* 0374 */ sll    $t3, $t3, 1
/* 0378 */ addu   $t5, $t3, $t4
/* 037C */ sw     $t5, 0x2FC($s0)
/* 0380 */ lw     $ra, 0x2C($sp)
/* 0384 */ lw     $s0, 0x1C($sp)
/* 0388 */ lw     $s1, 0x20($sp)
/* 038C */ lw     $s2, 0x24($sp)
/* 0390 */ jr     $ra
/* 0394 */ addiu  $sp, $sp, 0x50

# export 1
glabel CRSnow_control
/* 0398 */ lui    $gp, 0x0
/* 039C */ ori    $gp, $gp, 0x0
/* 03A0 */ nop
/* 03A4 */ addiu  $sp, $sp, -0xD0
/* 03A8 */ sw     $s2, 0x2C($sp)
/* 03AC */ or     $s2, $a0, $zero
/* 03B0 */ sw     $ra, 0x34($sp)
/* 03B4 */ sw     $gp, 0x30($sp)
/* 03B8 */ sw     $s1, 0x28($sp)
/* 03BC */ sw     $s0, 0x24($sp)
/* 03C0 */ mtc1   $zero, $f4
/* 03C4 */ lw     $s1, 0xB8($s2)
/* 03C8 */ lw     $v0, 0x4C($s2)
/* 03CC */ swc1   $f4, 0xC0($sp)
/* 03D0 */ lbu    $t6, 0x3EF($s1)
/* 03D4 */ andi   $t7, $t6, 0x1
/* 03D8 */ bnel   $t7, $zero, .L1228
/* 03DC */ lw     $ra, 0x34($sp)
/* 03E0 */ lw     $t9, GOT_bitTableGet($gp)
/* 03E4 */ lh     $a0, 0x1E($v0)
/* 03E8 */ sw     $v0, 0xCC($sp)
/* 03EC */ jalr   $t9
/* 03F0 */ nop
/* 03F4 */ beqz   $v0, .L40C
/* 03F8 */ lw     $gp, 0x30($sp)
/* 03FC */ lbu    $t8, 0x3EF($s1)
/* 0400 */ ori    $t9, $t8, 0x1
/* 0404 */ b      .L1224
/* 0408 */ sb     $t9, 0x3EF($s1)
.L40C:
/* 040C */ lw     $t9, GOT_objGetPlayer($gp)
/* 0410 */ jalr   $t9
/* 0414 */ nop
/* 0418 */ sw     $v0, 0xC8($sp)
/* 041C */ lbu    $t1, 0xAF($s2)
/* 0420 */ lwc1   $f6, 0xC($s2)
/* 0424 */ lw     $gp, 0x30($sp)
/* 0428 */ ori    $t2, $t1, 0x8
/* 042C */ sb     $t2, 0xAF($s2)
/* 0430 */ swc1   $f6, 0x3A0($s1)
/* 0434 */ lwc1   $f8, 0x10($s2)
/* 0438 */ lbu    $v1, 0x3EF($s1)
/* 043C */ swc1   $f8, 0x3A4($s1)
/* 0440 */ lwc1   $f10, 0x14($s2)
/* 0444 */ andi   $t3, $v1, 0x10
/* 0448 */ beqz   $t3, .L4C4
/* 044C */ swc1   $f10, 0x3A8($s1)
/* 0450 */ andi   $t4, $v1, 0xFFEF
/* 0454 */ andi   $v1, $t4, 0xFF
/* 0458 */ andi   $t5, $v1, 0x20
/* 045C */ bnez   $t5, .L4C4
/* 0460 */ sb     $t4, 0x3EF($s1)
/* 0464 */ mtc1   $zero, $f0
/* 0468 */ lui    $at, 0xC000
/* 046C */ mtc1   $at, $f16
/* 0470 */ addiu  $v0, $s1, 0x2AC
/* 0474 */ swc1   $f0, 0xC($v0)
/* 0478 */ swc1   $f0, 0x10($v0)
/* 047C */ swc1   $f16, 0x14($v0)
/* 0480 */ sh     $zero, 0x3DC($s1)
/* 0484 */ sh     $zero, 0x3DE($s1)
/* 0488 */ sb     $zero, 0x3F2($s1)
/* 048C */ sh     $zero, 0x3E6($s1)
/* 0490 */ lh     $t6, 0x0($s2)
/* 0494 */ lw     $t9, GOT_text($gp)
/* 0498 */ or     $a0, $s2, $zero
/* 049C */ sh     $t6, 0x3E0($s1)
/* 04A0 */ lh     $t7, 0x2($s2)
/* 04A4 */ addiu  $t9, $t9, %lo(CRSnow_resetCollision)
/* 04A8 */ or     $a1, $s1, $zero
/* 04AC */ sh     $t7, 0x3E2($s1)
/* 04B0 */ lh     $t8, 0x4($s2)
/* 04B4 */ jalr   $t9
/* 04B8 */ sh     $t8, 0x3E4($s1)
/* 04BC */ lw     $gp, 0x30($sp)
/* 04C0 */ lbu    $v1, 0x3EF($s1)
.L4C4:
/* 04C4 */ lb     $v0, 0x3F0($s1)
/* 04C8 */ addiu  $at, $zero, 0x1
/* 04CC */ beql   $v0, $zero, .L4F0
/* 04D0 */ andi   $t9, $v1, 0x20
/* 04D4 */ beq    $v0, $at, .L117C
/* 04D8 */ addiu  $at, $zero, 0x2
/* 04DC */ beq    $v0, $at, .L7C4
/* 04E0 */ andi   $t1, $v1, 0x8
/* 04E4 */ b      .L1180
/* 04E8 */ andi   $v0, $v1, 0x20
/* 04EC */ andi   $t9, $v1, 0x20
.L4F0:
/* 04F0 */ bnel   $t9, $zero, .L6F0
/* 04F4 */ lw     $a0, 0x3BC($s1)
/* 04F8 */ lw     $t1, 0x54($s2)
/* 04FC */ addiu  $v0, $zero, -0x1
/* 0500 */ sb     $zero, 0x5B($t1)
/* 0504 */ lw     $t2, 0x54($s2)
/* 0508 */ sb     $zero, 0x5C($t2)
/* 050C */ sb     $zero, 0x3ED($s1)
/* 0510 */ lbu    $t3, 0xAF($s2)
/* 0514 */ andi   $t4, $t3, 0xFFF7
/* 0518 */ sb     $t4, 0xAF($s2)
/* 051C */ lw     $t5, 0xCC($sp)
/* 0520 */ lh     $a0, 0x1A($t5)
/* 0524 */ beql   $v0, $a0, .L544
/* 0528 */ lbu    $t6, 0xAF($s2)
/* 052C */ lw     $t9, GOT_bitTableGet($gp)
/* 0530 */ jalr   $t9
/* 0534 */ nop
/* 0538 */ beqz   $v0, .L550
/* 053C */ lw     $gp, 0x30($sp)
/* 0540 */ lbu    $t6, 0xAF($s2)
.L544:
/* 0544 */ andi   $t7, $t6, 0xFFEF
/* 0548 */ b      .L55C
/* 054C */ sb     $t7, 0xAF($s2)
.L550:
/* 0550 */ lbu    $t8, 0xAF($s2)
/* 0554 */ ori    $t9, $t8, 0x10
/* 0558 */ sb     $t9, 0xAF($s2)
.L55C:
/* 055C */ lw     $t1, 0xC8($sp)
/* 0560 */ beql   $t1, $zero, .L6F0
/* 0564 */ lw     $a0, 0x3BC($s1)
/* 0568 */ lw     $t9, GOT_vec3fDistance($gp)
/* 056C */ addiu  $a0, $t1, 0x18
/* 0570 */ addiu  $a1, $s2, 0x18
/* 0574 */ jalr   $t9
/* 0578 */ nop
/* 057C */ lui    $at, 0x42C8
/* 0580 */ mtc1   $at, $f18
/* 0584 */ lw     $gp, 0x30($sp)
/* 0588 */ addiu  $t2, $zero, 0x1
/* 058C */ c.lt.s $f0, $f18
/* 0590 */ or     $a0, $s2, $zero
/* 0594 */ or     $a1, $s1, $zero
/* 0598 */ addiu  $a2, $sp, 0x80
/* 059C */ bc1f   .L6EC
/* 05A0 */ or     $a3, $zero, $zero
/* 05A4 */ lw     $t9, GOT_text($gp)
/* 05A8 */ sb     $t2, 0x3ED($s1)
/* 05AC */ addiu  $t3, $zero, 0x1
/* 05B0 */ addiu  $t4, $zero, 0x1
/* 05B4 */ addiu  $t9, $t9, %lo(CRSnow_buildMatrix)
/* 05B8 */ sw     $t4, 0x14($sp)
/* 05BC */ jalr   $t9
/* 05C0 */ sw     $t3, 0x10($sp)
/* 05C4 */ lw     $gp, 0x30($sp)
/* 05C8 */ addiu  $t5, $sp, 0x7C
/* 05CC */ addiu  $t6, $sp, 0x78
/* 05D0 */ lw     $s0, GOT_data($gp)
/* 05D4 */ lw     $t9, GOT_mtxfTransformPoint($gp)
/* 05D8 */ addiu  $t7, $sp, 0x74
/* 05DC */ addiu  $s0, $s0, %lo(data_F0)
/* 05E0 */ lw     $a1, 0x0($s0)
/* 05E4 */ lw     $a2, 0x4($s0)
/* 05E8 */ lw     $a3, 0x8($s0)
/* 05EC */ sw     $t7, 0x18($sp)
/* 05F0 */ sw     $t6, 0x14($sp)
/* 05F4 */ sw     $t5, 0x10($sp)
/* 05F8 */ jalr   $t9
/* 05FC */ addiu  $a0, $sp, 0x80
/* 0600 */ lw     $v0, 0xC8($sp)
/* 0604 */ lwc1   $f6, 0x7C($sp)
/* 0608 */ lwc1   $f10, 0x74($sp)
/* 060C */ lwc1   $f4, 0xC($v0)
/* 0610 */ lwc1   $f8, 0x14($v0)
/* 0614 */ lui    $at, 0x42C8
/* 0618 */ sub.s  $f0, $f4, $f6
/* 061C */ mtc1   $at, $f6
/* 0620 */ lw     $gp, 0x30($sp)
/* 0624 */ sub.s  $f2, $f8, $f10
/* 0628 */ mul.s  $f16, $f0, $f0
/* 062C */ addiu  $a0, $sp, 0x80
/* 0630 */ addiu  $t2, $sp, 0x7C
/* 0634 */ mul.s  $f18, $f2, $f2
/* 0638 */ addiu  $t3, $sp, 0x78
/* 063C */ addiu  $t4, $sp, 0x74
/* 0640 */ add.s  $f4, $f16, $f18
/* 0644 */ c.lt.s $f4, $f6
/* 0648 */ nop
/* 064C */ bc1f   .L670
/* 0650 */ nop
/* 0654 */ lbu    $t8, 0xAF($s2)
/* 0658 */ addiu  $at, $zero, -0x9
/* 065C */ addiu  $t1, $zero, 0x2
/* 0660 */ and    $t9, $t8, $at
/* 0664 */ sb     $t9, 0xAF($s2)
/* 0668 */ b      .L6EC
/* 066C */ sb     $t1, 0x3ED($s1)
.L670:
/* 0670 */ lw     $t9, GOT_mtxfTransformPoint($gp)
/* 0674 */ lw     $a1, 0xC($s0)
/* 0678 */ lw     $a2, 0x10($s0)
/* 067C */ lw     $a3, 0x14($s0)
/* 0680 */ sw     $t2, 0x10($sp)
/* 0684 */ sw     $t3, 0x14($sp)
/* 0688 */ jalr   $t9
/* 068C */ sw     $t4, 0x18($sp)
/* 0690 */ lw     $t5, 0xC8($sp)
/* 0694 */ lwc1   $f10, 0x7C($sp)
/* 0698 */ lwc1   $f18, 0x74($sp)
/* 069C */ lwc1   $f8, 0xC($t5)
/* 06A0 */ lwc1   $f16, 0x14($t5)
/* 06A4 */ lui    $at, 0x42C8
/* 06A8 */ sub.s  $f0, $f8, $f10
/* 06AC */ mtc1   $at, $f10
/* 06B0 */ lw     $gp, 0x30($sp)
/* 06B4 */ sub.s  $f2, $f16, $f18
/* 06B8 */ mul.s  $f4, $f0, $f0
/* 06BC */ nop
/* 06C0 */ mul.s  $f6, $f2, $f2
/* 06C4 */ add.s  $f8, $f4, $f6
/* 06C8 */ c.lt.s $f8, $f10
/* 06CC */ nop
/* 06D0 */ bc1f   .L6EC
/* 06D4 */ nop
/* 06D8 */ lbu    $t6, 0xAF($s2)
/* 06DC */ addiu  $t8, $zero, 0x1
/* 06E0 */ andi   $t7, $t6, 0xFFF7
/* 06E4 */ sb     $t7, 0xAF($s2)
/* 06E8 */ sb     $t8, 0x3ED($s1)
.L6EC:
/* 06EC */ lw     $a0, 0x3BC($s1)
.L6F0:
/* 06F0 */ beql   $a0, $zero, .L71C
/* 06F4 */ lw     $a0, 0x3C0($s1)
/* 06F8 */ lw     $s0, GOT_gDLL_amsfx($gp)
/* 06FC */ lw     $t9, 0x0($s0)
/* 0700 */ lw     $t1, 0x0($t9)
/* 0704 */ lw     $t9, 0x1C($t1)  # gDLL_amsfx[6]
/* 0708 */ jalr   $t9
/* 070C */ nop
/* 0710 */ lw     $gp, 0x30($sp)
/* 0714 */ sw     $zero, 0x3BC($s1)
/* 0718 */ lw     $a0, 0x3C0($s1)
.L71C:
/* 071C */ lw     $s0, GOT_gDLL_amsfx($gp)
/* 0720 */ beql   $a0, $zero, .L748
/* 0724 */ lw     $a0, 0x3C4($s1)
/* 0728 */ lw     $t2, 0x0($s0)
/* 072C */ lw     $t3, 0x0($t2)
/* 0730 */ lw     $t9, 0x1C($t3)  # gDLL_amsfx[6]
/* 0734 */ jalr   $t9
/* 0738 */ nop
/* 073C */ lw     $gp, 0x30($sp)
/* 0740 */ sw     $zero, 0x3C0($s1)
/* 0744 */ lw     $a0, 0x3C4($s1)
.L748:
/* 0748 */ beql   $a0, $zero, .L770
/* 074C */ lw     $a0, 0x2F4($s1)
/* 0750 */ lw     $t4, 0x0($s0)
/* 0754 */ lw     $t5, 0x0($t4)
/* 0758 */ lw     $t9, 0x1C($t5)  # gDLL_amsfx[6]
/* 075C */ jalr   $t9
/* 0760 */ nop
/* 0764 */ lw     $gp, 0x30($sp)
/* 0768 */ sw     $zero, 0x3C4($s1)
/* 076C */ lw     $a0, 0x2F4($s1)
.L770:
/* 0770 */ beql   $a0, $zero, .L790
/* 0774 */ lw     $a0, 0x2F8($s1)
/* 0778 */ lw     $t9, GOT_dllFree($gp)
/* 077C */ jalr   $t9
/* 0780 */ nop
/* 0784 */ lw     $gp, 0x30($sp)
/* 0788 */ sw     $zero, 0x2F4($s1)
/* 078C */ lw     $a0, 0x2F8($s1)
.L790:
/* 0790 */ beql   $a0, $zero, .L7B0
/* 0794 */ lbu    $t6, 0x3EF($s1)
/* 0798 */ lw     $t9, GOT_dllFree($gp)
/* 079C */ jalr   $t9
/* 07A0 */ nop
/* 07A4 */ lw     $gp, 0x30($sp)
/* 07A8 */ sw     $zero, 0x2F8($s1)
/* 07AC */ lbu    $t6, 0x3EF($s1)
.L7B0:
/* 07B0 */ andi   $v0, $t6, 0xFFF7
/* 07B4 */ sb     $v0, 0x3EF($s1)
/* 07B8 */ andi   $t8, $v0, 0x20
/* 07BC */ b      .L1180
/* 07C0 */ or     $v0, $t8, $zero
.L7C4:
/* 07C4 */ bnez   $t1, .L894
/* 07C8 */ addiu  $v0, $zero, -0x1
/* 07CC */ sw     $v0, 0x28($s1)
/* 07D0 */ sw     $v0, 0x2C($s1)
/* 07D4 */ sw     $v0, 0x30($s1)
/* 07D8 */ sw     $zero, 0x34($s1)
/* 07DC */ lw     $t9, GOT_bitTableGet($gp)
/* 07E0 */ lw     $t2, 0x2FC($s1)
/* 07E4 */ jalr   $t9
/* 07E8 */ lh     $a0, 0x0($t2)
/* 07EC */ beqz   $v0, .L7FC
/* 07F0 */ lw     $gp, 0x30($sp)
/* 07F4 */ b      .L800
/* 07F8 */ addiu  $v0, $zero, 0x8
.L7FC:
/* 07FC */ or     $v0, $zero, $zero
.L800:
/* 0800 */ lbu    $t3, 0x3EF($s1)
/* 0804 */ or     $t4, $t3, $v0
/* 0808 */ andi   $v1, $t4, 0xFF
/* 080C */ andi   $t5, $v1, 0x8
/* 0810 */ beqz   $t5, .L8B8
/* 0814 */ sb     $t4, 0x3EF($s1)
/* 0818 */ andi   $t9, $v1, 0x20
/* 081C */ beqz   $t9, .L840
/* 0820 */ nop
/* 0824 */ lw     $t9, GOT_CRSnow_placeOnTrackStart($gp)
/* 0828 */ or     $a0, $s2, $zero
/* 082C */ jalr   $t9
/* 0830 */ nop
/* 0834 */ lw     $gp, 0x30($sp)
/* 0838 */ b      .L870
/* 083C */ addiu  $s0, $s1, 0x18
.L840:
/* 0840 */ lw     $t7, GOT_gDLL_race($gp)
/* 0844 */ lw     $t6, 0xCC($sp)
/* 0848 */ addiu  $s0, $s1, 0x18
/* 084C */ lw     $t7, 0x0($t7)
/* 0850 */ or     $a1, $s0, $zero
/* 0854 */ or     $a0, $s2, $zero
/* 0858 */ lw     $t8, 0x0($t7)
/* 085C */ lbu    $a2, 0x1C($t6)
/* 0860 */ lw     $t9, 0x10($t8)  # gDLL_race[3]
/* 0864 */ jalr   $t9
/* 0868 */ nop
/* 086C */ lw     $gp, 0x30($sp)
.L870:
/* 0870 */ lw     $t1, GOT_gDLL_race($gp)
/* 0874 */ or     $a0, $s0, $zero
/* 0878 */ lw     $t1, 0x0($t1)
/* 087C */ lw     $t2, 0x0($t1)
/* 0880 */ lw     $t9, 0x28($t2)  # gDLL_race[9]
/* 0884 */ jalr   $t9
/* 0888 */ nop
/* 088C */ b      .L8B8
/* 0890 */ lw     $gp, 0x30($sp)
.L894:
/* 0894 */ lw     $t9, GOT_bitTableGet($gp)
/* 0898 */ lw     $t3, 0x2FC($s1)
/* 089C */ jalr   $t9
/* 08A0 */ lh     $a0, 0x2($t3)
/* 08A4 */ beqz   $v0, .L8B8
/* 08A8 */ lw     $gp, 0x30($sp)
/* 08AC */ lbu    $t4, 0x3EF($s1)
/* 08B0 */ andi   $t5, $t4, 0xFFF7
/* 08B4 */ sb     $t5, 0x3EF($s1)
.L8B8:
/* 08B8 */ lw     $t9, GOT_text($gp)
/* 08BC */ or     $a0, $s2, $zero
/* 08C0 */ or     $a1, $s1, $zero
/* 08C4 */ addiu  $t9, $t9, %lo(CRSnow_checkHits)
/* 08C8 */ jalr   $t9
/* 08CC */ nop
/* 08D0 */ lbu    $v1, 0x3EF($s1)
/* 08D4 */ lw     $gp, 0x30($sp)
/* 08D8 */ andi   $t6, $v1, 0x20
/* 08DC */ beqz   $t6, .LBA0
/* 08E0 */ andi   $t7, $v1, 0x8
/* 08E4 */ beql   $t7, $zero, .L1228
/* 08E8 */ lw     $ra, 0x34($sp)
/* 08EC */ lw     $t9, GOT_trackFindBlock($gp)
/* 08F0 */ lwc1   $f12, 0xC($s2)
/* 08F4 */ lwc1   $f14, 0x10($s2)
/* 08F8 */ jalr   $t9
/* 08FC */ lw     $a2, 0x14($s2)
/* 0900 */ bltz   $v0, .LAC4
/* 0904 */ lw     $gp, 0x30($sp)
/* 0908 */ lbu    $t8, 0x3EF($s1)
/* 090C */ or     $a0, $s2, $zero
/* 0910 */ andi   $t1, $t8, 0x2
/* 0914 */ beqz   $t1, .LA9C
/* 0918 */ nop
/* 091C */ lw     $at, GOT_ro($gp)
/* 0920 */ lw     $t9, GOT_text($gp)
/* 0924 */ or     $a0, $s2, $zero
/* 0928 */ lwc1   $f16, %lo(ro_B8)($at)
/* 092C */ lw     $at, GOT_D_8008C958($gp)
/* 0930 */ addiu  $t9, $t9, %lo(CRSnow_moveAlongTrack)
/* 0934 */ or     $a1, $s1, $zero
/* 0938 */ lwc1   $f18, 0x0($at)
/* 093C */ addiu  $s0, $s1, 0x18
/* 0940 */ mul.s  $f4, $f16, $f18
/* 0944 */ mfc1   $a2, $f4
/* 0948 */ jalr   $t9
/* 094C */ nop
/* 0950 */ lw     $gp, 0x30($sp)
/* 0954 */ sw     $v0, 0x5C($sp)
/* 0958 */ or     $a0, $s2, $zero
/* 095C */ lw     $t2, GOT_gDLL_race($gp)
/* 0960 */ or     $a1, $s0, $zero
/* 0964 */ lw     $t2, 0x0($t2)
/* 0968 */ lw     $t9, 0x0($t2)
/* 096C */ lw     $t9, 0x14($t9)  # gDLL_race[4]
/* 0970 */ jalr   $t9
/* 0974 */ nop
/* 0978 */ lw     $gp, 0x30($sp)
/* 097C */ or     $a0, $s0, $zero
/* 0980 */ lw     $t3, GOT_gDLL_race($gp)
/* 0984 */ lw     $t3, 0x0($t3)
/* 0988 */ lw     $t4, 0x0($t3)
/* 098C */ lw     $t9, 0x2C($t4)  # gDLL_race[10]
/* 0990 */ jalr   $t9
/* 0994 */ nop
/* 0998 */ lw     $t5, 0x5C($sp)
/* 099C */ lw     $gp, 0x30($sp)
/* 09A0 */ addiu  $t6, $s1, 0x2AC
/* 09A4 */ bnel   $t5, $zero, .L1228
/* 09A8 */ lw     $ra, 0x34($sp)
/* 09AC */ lw     $t9, GOT_arctan2f($gp)
/* 09B0 */ lwc1   $f6, 0xC($s2)
/* 09B4 */ lwc1   $f8, 0xC($s1)
/* 09B8 */ lwc1   $f10, 0x14($s2)
/* 09BC */ lwc1   $f16, 0x14($s1)
/* 09C0 */ sw     $t6, 0x44($sp)
/* 09C4 */ sub.s  $f12, $f6, $f8
/* 09C8 */ jalr   $t9
/* 09CC */ sub.s  $f14, $f10, $f16
/* 09D0 */ lw     $gp, 0x30($sp)
/* 09D4 */ sh     $v0, 0x0($s2)
/* 09D8 */ lwc1   $f18, 0xC($s1)
/* 09DC */ lui    $at, 0xC000
/* 09E0 */ mtc1   $zero, $f8
/* 09E4 */ swc1   $f18, 0xC($s2)
/* 09E8 */ lwc1   $f4, 0x10($s1)
/* 09EC */ mtc1   $zero, $f10
/* 09F0 */ mtc1   $at, $f16
/* 09F4 */ swc1   $f4, 0x10($s2)
/* 09F8 */ lwc1   $f6, 0x14($s1)
/* 09FC */ lw     $t9, GOT_text($gp)
/* 0A00 */ or     $a0, $s2, $zero
/* 0A04 */ swc1   $f6, 0x14($s2)
/* 0A08 */ lw     $t7, 0x44($sp)
/* 0A0C */ addiu  $t9, $t9, %lo(CRSnow_resetCollision)
/* 0A10 */ or     $a1, $s1, $zero
/* 0A14 */ swc1   $f8, 0xC($t7)
/* 0A18 */ swc1   $f10, 0x10($t7)
/* 0A1C */ swc1   $f16, 0x14($t7)
/* 0A20 */ sh     $zero, 0x3DC($s1)
/* 0A24 */ sh     $zero, 0x3DE($s1)
/* 0A28 */ sb     $zero, 0x3F2($s1)
/* 0A2C */ sh     $zero, 0x3E6($s1)
/* 0A30 */ lh     $t8, 0x0($s2)
/* 0A34 */ sh     $t8, 0x3E0($s1)
/* 0A38 */ lh     $t1, 0x2($s2)
/* 0A3C */ sh     $t1, 0x3E2($s1)
/* 0A40 */ lh     $t2, 0x4($s2)
/* 0A44 */ jalr   $t9
/* 0A48 */ sh     $t2, 0x3E4($s1)
/* 0A4C */ lw     $gp, 0x30($sp)
/* 0A50 */ lw     $a1, 0xC($s2)
/* 0A54 */ lw     $a2, 0x10($s2)
/* 0A58 */ lw     $t9, GOT_hitTrackHeightNearest($gp)
/* 0A5C */ lw     $a3, 0x14($s2)
/* 0A60 */ addiu  $t3, $sp, 0xC0
/* 0A64 */ sw     $t3, 0x10($sp)
/* 0A68 */ sw     $zero, 0x14($sp)
/* 0A6C */ jalr   $t9
/* 0A70 */ or     $a0, $s2, $zero
/* 0A74 */ lwc1   $f18, 0x10($s2)
/* 0A78 */ lwc1   $f4, 0xC0($sp)
/* 0A7C */ lw     $gp, 0x30($sp)
/* 0A80 */ addiu  $at, $zero, -0x3
/* 0A84 */ sub.s  $f6, $f18, $f4
/* 0A88 */ swc1   $f6, 0x10($s2)
/* 0A8C */ lbu    $t4, 0x3EF($s1)
/* 0A90 */ and    $t9, $t4, $at
/* 0A94 */ b      .L1224
/* 0A98 */ sb     $t9, 0x3EF($s1)
.LA9C:
/* 0A9C */ lw     $t9, GOT_text($gp)
/* 0AA0 */ or     $a1, $s1, $zero
/* 0AA4 */ or     $a2, $s1, $zero
/* 0AA8 */ addiu  $t9, $t9, %lo(CRSnow_steerAlongTrack)
/* 0AAC */ jalr   $t9
/* 0AB0 */ addiu  $a3, $s1, 0x2E0
/* 0AB4 */ beqz   $v0, .LBB4
/* 0AB8 */ lw     $gp, 0x30($sp)
/* 0ABC */ b      .L1228
/* 0AC0 */ lw     $ra, 0x34($sp)
.LAC4:
/* 0AC4 */ lw     $at, GOT_ro($gp)
/* 0AC8 */ lw     $t9, GOT_text($gp)
/* 0ACC */ or     $a0, $s2, $zero
/* 0AD0 */ lwc1   $f8, %lo(ro_BC)($at)
/* 0AD4 */ lw     $at, GOT_D_8008C958($gp)
/* 0AD8 */ addiu  $t9, $t9, %lo(CRSnow_moveAlongTrack)
/* 0ADC */ or     $a1, $s1, $zero
/* 0AE0 */ lwc1   $f10, 0x0($at)
/* 0AE4 */ addiu  $s0, $s1, 0x18
/* 0AE8 */ mul.s  $f16, $f8, $f10
/* 0AEC */ mfc1   $a2, $f16
/* 0AF0 */ jalr   $t9
/* 0AF4 */ nop
/* 0AF8 */ lw     $gp, 0x30($sp)
/* 0AFC */ sw     $v0, 0x5C($sp)
/* 0B00 */ or     $a0, $s2, $zero
/* 0B04 */ lw     $t5, GOT_gDLL_race($gp)
/* 0B08 */ or     $a1, $s0, $zero
/* 0B0C */ lw     $t5, 0x0($t5)
/* 0B10 */ lw     $t6, 0x0($t5)
/* 0B14 */ lw     $t9, 0x14($t6)  # gDLL_race[4]
/* 0B18 */ jalr   $t9
/* 0B1C */ nop
/* 0B20 */ lw     $gp, 0x30($sp)
/* 0B24 */ or     $a0, $s0, $zero
/* 0B28 */ lw     $t7, GOT_gDLL_race($gp)
/* 0B2C */ lw     $t7, 0x0($t7)
/* 0B30 */ lw     $t8, 0x0($t7)
/* 0B34 */ lw     $t9, 0x2C($t8)  # gDLL_race[10]
/* 0B38 */ jalr   $t9
/* 0B3C */ nop
/* 0B40 */ lw     $t1, 0x5C($sp)
/* 0B44 */ lw     $gp, 0x30($sp)
/* 0B48 */ bnel   $t1, $zero, .L1228
/* 0B4C */ lw     $ra, 0x34($sp)
/* 0B50 */ lw     $t9, GOT_arctan2f($gp)
/* 0B54 */ lwc1   $f18, 0xC($s2)
/* 0B58 */ lwc1   $f4, 0xC($s1)
/* 0B5C */ lwc1   $f6, 0x14($s2)
/* 0B60 */ lwc1   $f8, 0x14($s1)
/* 0B64 */ sub.s  $f12, $f18, $f4
/* 0B68 */ jalr   $t9
/* 0B6C */ sub.s  $f14, $f6, $f8
/* 0B70 */ lw     $gp, 0x30($sp)
/* 0B74 */ sh     $v0, 0x0($s2)
/* 0B78 */ lwc1   $f10, 0xC($s1)
/* 0B7C */ swc1   $f10, 0xC($s2)
/* 0B80 */ lwc1   $f16, 0x10($s1)
/* 0B84 */ swc1   $f16, 0x10($s2)
/* 0B88 */ lwc1   $f18, 0x14($s1)
/* 0B8C */ swc1   $f18, 0x14($s2)
/* 0B90 */ lbu    $t2, 0x3EF($s1)
/* 0B94 */ ori    $t3, $t2, 0x2
/* 0B98 */ b      .L1224
/* 0B9C */ sb     $t3, 0x3EF($s1)
.LBA0:
/* 0BA0 */ lw     $t4, 0x54($s2)
/* 0BA4 */ addiu  $v0, $zero, 0xA
/* 0BA8 */ sb     $v0, 0x5B($t4)
/* 0BAC */ lw     $t5, 0x54($s2)
/* 0BB0 */ sb     $v0, 0x5C($t5)
.LBB4:
/* 0BB4 */ lbu    $v1, 0x3EF($s1)
/* 0BB8 */ andi   $v0, $v1, 0x20
/* 0BBC */ bnez   $v0, .LF74
/* 0BC0 */ andi   $t6, $v1, 0x8
/* 0BC4 */ beqz   $t6, .LC38
/* 0BC8 */ nop
/* 0BCC */ lw     $t7, GOT_gDLL_race($gp)
/* 0BD0 */ addiu  $s0, $s1, 0x18
/* 0BD4 */ or     $a1, $s0, $zero
/* 0BD8 */ lw     $t7, 0x0($t7)
/* 0BDC */ or     $a0, $s2, $zero
/* 0BE0 */ lw     $t8, 0x0($t7)
/* 0BE4 */ lw     $t9, 0x14($t8)  # gDLL_race[4]
/* 0BE8 */ jalr   $t9
/* 0BEC */ nop
/* 0BF0 */ lw     $gp, 0x30($sp)
/* 0BF4 */ or     $a0, $s0, $zero
/* 0BF8 */ lw     $t1, GOT_gDLL_race($gp)
/* 0BFC */ lw     $t1, 0x0($t1)
/* 0C00 */ lw     $t2, 0x0($t1)
/* 0C04 */ lw     $t9, 0x2C($t2)  # gDLL_race[10]
/* 0C08 */ jalr   $t9
/* 0C0C */ nop
/* 0C10 */ lw     $gp, 0x30($sp)
/* 0C14 */ or     $a0, $s0, $zero
/* 0C18 */ lw     $t3, GOT_gDLL_race($gp)
/* 0C1C */ lw     $t3, 0x0($t3)
/* 0C20 */ lw     $t4, 0x0($t3)
/* 0C24 */ lw     $t9, 0x34($t4)  # gDLL_race[12]
/* 0C28 */ jalr   $t9
/* 0C2C */ nop
/* 0C30 */ lw     $gp, 0x30($sp)
/* 0C34 */ sb     $v0, 0x3F1($s1)
.LC38:
/* 0C38 */ lw     $t5, GOT_D_8008C950($gp)
/* 0C3C */ or     $s0, $zero, $zero
/* 0C40 */ addiu  $t6, $s1, 0x2AC
/* 0C44 */ lbu    $t5, 0x0($t5)
/* 0C48 */ addiu  $a1, $s1, 0x2E0
/* 0C4C */ blezl  $t5, .LD7C
/* 0C50 */ lw     $t9, 0x3C8($s1)
/* 0C54 */ sw     $t6, 0x44($sp)
/* 0C58 */ sw     $a1, 0x40($sp)
.LC5C:
/* 0C5C */ lw     $t9, GOT_text($gp)
/* 0C60 */ lw     $a1, 0x40($sp)
/* 0C64 */ or     $a0, $s2, $zero
/* 0C68 */ addiu  $t9, $t9, %lo(CRSnow_readStick)
/* 0C6C */ or     $a2, $zero, $zero
/* 0C70 */ jalr   $t9
/* 0C74 */ or     $a3, $s0, $zero
/* 0C78 */ lw     $gp, 0x30($sp)
/* 0C7C */ addiu  $t7, $s0, 0x1
/* 0C80 */ or     $a0, $s2, $zero
/* 0C84 */ lw     $t8, GOT_D_8008C950($gp)
/* 0C88 */ lw     $t9, GOT_text($gp)
/* 0C8C */ lw     $a3, GOT_D_8008C958($gp)
/* 0C90 */ lbu    $t8, 0x0($t8)
/* 0C94 */ addiu  $t9, $t9, %lo(CRSnow_movePlayerBike)
/* 0C98 */ or     $a1, $s1, $zero
/* 0C9C */ xor    $t1, $t7, $t8
/* 0CA0 */ sltiu  $t1, $t1, 0x1
/* 0CA4 */ sw     $t1, 0x10($sp)
/* 0CA8 */ lw     $a2, 0x44($sp)
/* 0CAC */ jalr   $t9
/* 0CB0 */ lw     $a3, 0x0($a3)
/* 0CB4 */ lb     $t2, 0x2EE($s1)
/* 0CB8 */ lh     $v0, 0x3DC($s1)
/* 0CBC */ lui    $at, 0x4270
/* 0CC0 */ negu   $t3, $t2
/* 0CC4 */ mtc1   $t3, $f4
/* 0CC8 */ mtc1   $at, $f6
/* 0CCC */ mtc1   $v0, $f10
/* 0CD0 */ cvt.s.w $f0, $f4
/* 0CD4 */ lh     $v1, 0x3DE($s1)
/* 0CD8 */ lui    $at, 0x42D2
/* 0CDC */ lw     $gp, 0x30($sp)
/* 0CE0 */ addiu  $s0, $s0, 0x1
/* 0CE4 */ cvt.s.w $f16, $f10
/* 0CE8 */ mul.s  $f8, $f0, $f6
/* 0CEC */ mtc1   $at, $f6
/* 0CF0 */ nop
/* 0CF4 */ mul.s  $f10, $f0, $f6
/* 0CF8 */ sub.s  $f18, $f8, $f16
/* 0CFC */ mtc1   $v1, $f8
/* 0D00 */ nop
/* 0D04 */ cvt.s.w $f16, $f8
/* 0D08 */ trunc.w.s $f4, $f18
/* 0D0C */ sub.s  $f18, $f10, $f16
/* 0D10 */ mfc1   $t9, $f4
/* 0D14 */ trunc.w.s $f4, $f18
/* 0D18 */ sll    $t5, $t9, 16
/* 0D1C */ sra    $t6, $t5, 16
/* 0D20 */ sra    $t7, $t6, 4
/* 0D24 */ mfc1   $t2, $f4
/* 0D28 */ addu   $t8, $v0, $t7
/* 0D2C */ sh     $t8, 0x3DC($s1)
/* 0D30 */ sll    $t3, $t2, 16
/* 0D34 */ lh     $t7, 0x3DC($s1)
/* 0D38 */ lh     $t6, 0x3E0($s1)
/* 0D3C */ sra    $t4, $t3, 16
/* 0D40 */ sra    $t9, $t4, 4
/* 0D44 */ addu   $t5, $v1, $t9
/* 0D48 */ sh     $t5, 0x3DE($s1)
/* 0D4C */ addu   $t8, $t6, $t7
/* 0D50 */ sh     $t8, 0x0($s2)
/* 0D54 */ lh     $t2, 0x3DE($s1)
/* 0D58 */ lh     $t1, 0x3E4($s1)
/* 0D5C */ lw     $t4, GOT_D_8008C950($gp)
/* 0D60 */ addu   $t3, $t1, $t2
/* 0D64 */ sh     $t3, 0x4($s2)
/* 0D68 */ lbu    $t4, 0x0($t4)
/* 0D6C */ slt    $at, $s0, $t4
/* 0D70 */ bnez   $at, .LC5C
/* 0D74 */ nop
/* 0D78 */ lw     $t9, 0x3C8($s1)
.LD7C:
/* 0D7C */ addiu  $v0, $s1, 0x2AC
/* 0D80 */ bltz   $t9, .LE38
/* 0D84 */ nop
/* 0D88 */ lwc1   $f2, 0xC($v0)
/* 0D8C */ lwc1   $f14, 0x10($v0)
/* 0D90 */ lwc1   $f0, 0x14($v0)
/* 0D94 */ mul.s  $f6, $f2, $f2
/* 0D98 */ lw     $t9, GOT_sqrtf($gp)
/* 0D9C */ mul.s  $f8, $f14, $f14
/* 0DA0 */ add.s  $f10, $f6, $f8
/* 0DA4 */ mul.s  $f16, $f0, $f0
/* 0DA8 */ jalr   $t9
/* 0DAC */ add.s  $f12, $f16, $f10
/* 0DB0 */ lw     $gp, 0x30($sp)
/* 0DB4 */ lw     $t7, 0x3C8($s1)
/* 0DB8 */ lw     $at, GOT_D_8008C958($gp)
/* 0DBC */ lw     $t1, GOT_D_8008C950($gp)
/* 0DC0 */ lw     $a0, GOT_ro($gp)
/* 0DC4 */ lwc1   $f18, 0x0($at)
/* 0DC8 */ lui    $at, 0x3FC0
/* 0DCC */ mtc1   $at, $f6
/* 0DD0 */ mul.s  $f4, $f0, $f18
/* 0DD4 */ lbu    $t1, 0x0($t1)
/* 0DD8 */ addiu  $at, $zero, 0xA
/* 0DDC */ addiu  $a0, $a0, %lo(ro_48)
/* 0DE0 */ mul.s  $f8, $f4, $f6
/* 0DE4 */ trunc.w.s $f16, $f8
/* 0DE8 */ mfc1   $t6, $f16
/* 0DEC */ nop
/* 0DF0 */ subu   $t8, $t7, $t6
/* 0DF4 */ subu   $t2, $t8, $t1
/* 0DF8 */ div    $zero, $t2, $at
/* 0DFC */ sw     $t2, 0x3C8($s1)
/* 0E00 */ lw     $t9, GOT_diPrintf($gp)
/* 0E04 */ mflo   $a1
/* 0E08 */ jalr   $t9
/* 0E0C */ nop
/* 0E10 */ lw     $gp, 0x30($sp)
/* 0E14 */ lw     $a0, 0x3C8($s1)
/* 0E18 */ lw     $t4, GOT_gDLL_hud($gp)
/* 0E1C */ lw     $t4, 0x0($t4)
/* 0E20 */ lw     $t9, 0x0($t4)
/* 0E24 */ lw     $t9, 0x58($t9)  # gDLL_hud[21]
/* 0E28 */ jalr   $t9
/* 0E2C */ nop
/* 0E30 */ b      .LF64
/* 0E34 */ lw     $gp, 0x30($sp)
.LE38:
/* 0E38 */ lw     $at, GOT_ro($gp)
/* 0E3C */ lwc1   $f18, 0x3CC($s1)
/* 0E40 */ lwc1   $f10, %lo(ro_C0)($at)
/* 0E44 */ c.lt.s $f10, $f18
/* 0E48 */ nop
/* 0E4C */ bc1fl  .LF68
/* 0E50 */ lbu    $v0, 0x3EF($s1)
/* 0E54 */ lw     $t9, GOT_diPrintf($gp)
/* 0E58 */ lw     $a0, GOT_ro($gp)
/* 0E5C */ jalr   $t9
/* 0E60 */ addiu  $a0, $a0, %lo(ro_58)
/* 0E64 */ lw     $gp, 0x30($sp)
/* 0E68 */ or     $a0, $zero, $zero
/* 0E6C */ addiu  $a1, $zero, 0xA
/* 0E70 */ lw     $t9, GOT_mathRnd($gp)
/* 0E74 */ jalr   $t9
/* 0E78 */ nop
/* 0E7C */ bnez   $v0, .LEBC
/* 0E80 */ lw     $gp, 0x30($sp)
/* 0E84 */ lw     $s0, GOT_gDLL_amsfx($gp)
/* 0E88 */ sw     $zero, 0x10($sp)
/* 0E8C */ sw     $zero, 0x14($sp)
/* 0E90 */ lw     $t5, 0x0($s0)
/* 0E94 */ sw     $zero, 0x18($sp)
/* 0E98 */ or     $a0, $s2, $zero
/* 0E9C */ lw     $t7, 0x0($t5)
/* 0EA0 */ addiu  $a1, $zero, 0xB38
/* 0EA4 */ addiu  $a2, $zero, 0x7F
/* 0EA8 */ lw     $t9, 0xC($t7)  # gDLL_amsfx[2]
/* 0EAC */ or     $a3, $zero, $zero
/* 0EB0 */ jalr   $t9
/* 0EB4 */ nop
/* 0EB8 */ lw     $gp, 0x30($sp)
.LEBC:
/* 0EBC */ lw     $at, GOT_ro($gp)
/* 0EC0 */ lwc1   $f4, 0x3CC($s1)
/* 0EC4 */ lwc1   $f8, 0x3D0($s1)
/* 0EC8 */ lwc1   $f0, %lo(ro_C4)($at)
/* 0ECC */ lwc1   $f10, 0x3D4($s1)
/* 0ED0 */ lw     $at, GOT_ro($gp)
/* 0ED4 */ mul.s  $f6, $f4, $f0
/* 0ED8 */ nop
/* 0EDC */ mul.s  $f16, $f8, $f0
/* 0EE0 */ nop
/* 0EE4 */ mul.s  $f18, $f10, $f0
/* 0EE8 */ swc1   $f6, 0x3CC($s1)
/* 0EEC */ lwc1   $f4, 0x3CC($s1)
/* 0EF0 */ swc1   $f16, 0x3D0($s1)
/* 0EF4 */ swc1   $f18, 0x3D4($s1)
/* 0EF8 */ lwc1   $f6, %lo(ro_C8)($at)
/* 0EFC */ c.lt.s $f4, $f6
/* 0F00 */ nop
/* 0F04 */ bc1f   .LF64
/* 0F08 */ nop
/* 0F0C */ lw     $t6, GOT_gDLL_hud($gp)
/* 0F10 */ lw     $t6, 0x0($t6)
/* 0F14 */ lw     $t8, 0x0($t6)
/* 0F18 */ lw     $t9, 0x5C($t8)  # gDLL_hud[22]
/* 0F1C */ jalr   $t9
/* 0F20 */ nop
/* 0F24 */ lw     $gp, 0x30($sp)
/* 0F28 */ or     $a0, $zero, $zero
/* 0F2C */ or     $a1, $s2, $zero
/* 0F30 */ lw     $t1, GOT_gDLL_animseq($gp)
/* 0F34 */ addiu  $a2, $zero, -0x1
/* 0F38 */ lw     $t1, 0x0($t1)
/* 0F3C */ lw     $t2, 0x0($t1)
/* 0F40 */ lw     $t9, 0x48($t2)  # gDLL_animseq[17]
/* 0F44 */ jalr   $t9
/* 0F48 */ nop
/* 0F4C */ lw     $gp, 0x30($sp)
/* 0F50 */ lw     $at, GOT_ro($gp)
/* 0F54 */ lwc1   $f0, %lo(ro_CC)($at)
/* 0F58 */ swc1   $f0, 0x3CC($s1)
/* 0F5C */ swc1   $f0, 0x3D0($s1)
/* 0F60 */ swc1   $f0, 0x3D4($s1)
.LF64:
/* 0F64 */ lbu    $v0, 0x3EF($s1)
.LF68:
/* 0F68 */ andi   $t3, $v0, 0x20
/* 0F6C */ b      .L1088
/* 0F70 */ or     $v0, $t3, $zero
.LF74:
/* 0F74 */ lw     $t0, GOT_D_8008C950($gp)
/* 0F78 */ or     $s0, $zero, $zero
/* 0F7C */ lbu    $t0, 0x0($t0)
/* 0F80 */ blez   $t0, .L1088
/* 0F84 */ addiu  $a2, $s1, 0x2AC
/* 0F88 */ sw     $a2, 0x44($sp)
.LF8C:
/* 0F8C */ lw     $t9, GOT_text($gp)
/* 0F90 */ addiu  $t4, $s0, 0x1
/* 0F94 */ lw     $a3, GOT_D_8008C958($gp)
/* 0F98 */ xor    $t5, $t4, $t0
/* 0F9C */ sltiu  $t5, $t5, 0x1
/* 0FA0 */ addiu  $t9, $t9, %lo(CRSnow_moveRivalBike)
/* 0FA4 */ lw     $a2, 0x44($sp)
/* 0FA8 */ sw     $t5, 0x10($sp)
/* 0FAC */ or     $a0, $s2, $zero
/* 0FB0 */ or     $a1, $s1, $zero
/* 0FB4 */ jalr   $t9
/* 0FB8 */ lw     $a3, 0x0($a3)
/* 0FBC */ lb     $t7, 0x2EE($s1)
/* 0FC0 */ lh     $v0, 0x3DC($s1)
/* 0FC4 */ lui    $at, 0x4270
/* 0FC8 */ negu   $t6, $t7
/* 0FCC */ mtc1   $t6, $f8
/* 0FD0 */ mtc1   $at, $f16
/* 0FD4 */ mtc1   $v0, $f18
/* 0FD8 */ cvt.s.w $f0, $f8
/* 0FDC */ lh     $v1, 0x3DE($s1)
/* 0FE0 */ lui    $at, 0x42D2
/* 0FE4 */ lw     $gp, 0x30($sp)
/* 0FE8 */ addiu  $s0, $s0, 0x1
/* 0FEC */ cvt.s.w $f4, $f18
/* 0FF0 */ mul.s  $f10, $f0, $f16
/* 0FF4 */ mtc1   $at, $f16
/* 0FF8 */ lw     $t0, GOT_D_8008C950($gp)
/* 0FFC */ mul.s  $f18, $f0, $f16
/* 1000 */ sub.s  $f6, $f10, $f4
/* 1004 */ mtc1   $v1, $f10
/* 1008 */ nop
/* 100C */ cvt.s.w $f4, $f10
/* 1010 */ trunc.w.s $f8, $f6
/* 1014 */ sub.s  $f6, $f18, $f4
/* 1018 */ mfc1   $t1, $f8
/* 101C */ trunc.w.s $f8, $f6
/* 1020 */ sll    $t2, $t1, 16
/* 1024 */ sra    $t9, $t2, 16
/* 1028 */ sra    $t3, $t9, 4
/* 102C */ mfc1   $t7, $f8
/* 1030 */ addu   $t4, $v0, $t3
/* 1034 */ sh     $t4, 0x3DC($s1)
/* 1038 */ sll    $t6, $t7, 16
/* 103C */ lh     $t3, 0x3DC($s1)
/* 1040 */ lh     $t9, 0x3E0($s1)
/* 1044 */ sra    $t8, $t6, 16
/* 1048 */ sra    $t1, $t8, 4
/* 104C */ addu   $t2, $v1, $t1
/* 1050 */ sh     $t2, 0x3DE($s1)
/* 1054 */ addu   $t4, $t9, $t3
/* 1058 */ sh     $t4, 0x0($s2)
/* 105C */ lh     $t7, 0x3DE($s1)
/* 1060 */ lh     $t5, 0x3E4($s1)
/* 1064 */ addu   $t6, $t5, $t7
/* 1068 */ sh     $t6, 0x4($s2)
/* 106C */ lbu    $t0, 0x0($t0)
/* 1070 */ slt    $at, $s0, $t0
/* 1074 */ bnez   $at, .LF8C
/* 1078 */ nop
/* 107C */ lbu    $v0, 0x3EF($s1)
/* 1080 */ andi   $t8, $v0, 0x20
/* 1084 */ or     $v0, $t8, $zero
.L1088:
/* 1088 */ bnez   $v0, .L10CC
/* 108C */ lw     $s0, GOT_gDLL_amsfx($gp)
/* 1090 */ addiu  $t1, $s1, 0x2E0
/* 1094 */ lw     $a2, 0x2C0($s1)
/* 1098 */ sw     $t1, 0x44($sp)
/* 109C */ lb     $a3, 0xF($t1)
/* 10A0 */ addiu  $t9, $t1, 0x10
/* 10A4 */ sw     $t9, 0x10($sp)
/* 10A8 */ lw     $t9, GOT_text($gp)
/* 10AC */ addiu  $t3, $zero, 0x7
/* 10B0 */ sw     $t3, 0x14($sp)
/* 10B4 */ addiu  $t9, $t9, %lo(CRSnow_updateSounds)
/* 10B8 */ or     $a0, $s2, $zero
/* 10BC */ jalr   $t9
/* 10C0 */ or     $a1, $s1, $zero
/* 10C4 */ b      .L116C
/* 10C8 */ lw     $gp, 0x30($sp)
.L10CC:
/* 10CC */ lw     $a0, 0x3B8($s1)
/* 10D0 */ beql   $a0, $zero, .L10F8
/* 10D4 */ lw     $a0, 0x3BC($s1)
/* 10D8 */ lw     $t4, 0x0($s0)
/* 10DC */ lw     $t5, 0x0($t4)
/* 10E0 */ lw     $t9, 0x1C($t5)  # gDLL_amsfx[6]
/* 10E4 */ jalr   $t9
/* 10E8 */ nop
/* 10EC */ lw     $gp, 0x30($sp)
/* 10F0 */ sw     $zero, 0x3B8($s1)
/* 10F4 */ lw     $a0, 0x3BC($s1)
.L10F8:
/* 10F8 */ beql   $a0, $zero, .L1120
/* 10FC */ lw     $a0, 0x3C0($s1)
/* 1100 */ lw     $t7, 0x0($s0)
/* 1104 */ lw     $t6, 0x0($t7)
/* 1108 */ lw     $t9, 0x1C($t6)  # gDLL_amsfx[6]
/* 110C */ jalr   $t9
/* 1110 */ nop
/* 1114 */ lw     $gp, 0x30($sp)
/* 1118 */ sw     $zero, 0x3BC($s1)
/* 111C */ lw     $a0, 0x3C0($s1)
.L1120:
/* 1120 */ beql   $a0, $zero, .L1148
/* 1124 */ lw     $a0, 0x3C4($s1)
/* 1128 */ lw     $t8, 0x0($s0)
/* 112C */ lw     $t1, 0x0($t8)
/* 1130 */ lw     $t9, 0x1C($t1)  # gDLL_amsfx[6]
/* 1134 */ jalr   $t9
/* 1138 */ nop
/* 113C */ lw     $gp, 0x30($sp)
/* 1140 */ sw     $zero, 0x3C0($s1)
/* 1144 */ lw     $a0, 0x3C4($s1)
.L1148:
/* 1148 */ beql   $a0, $zero, .L1170
/* 114C */ lbu    $v0, 0x3EF($s1)
/* 1150 */ lw     $t2, 0x0($s0)
/* 1154 */ lw     $t3, 0x0($t2)
/* 1158 */ lw     $t9, 0x1C($t3)  # gDLL_amsfx[6]
/* 115C */ jalr   $t9
/* 1160 */ nop
/* 1164 */ lw     $gp, 0x30($sp)
/* 1168 */ sw     $zero, 0x3C4($s1)
.L116C:
/* 116C */ lbu    $v0, 0x3EF($s1)
.L1170:
/* 1170 */ andi   $t4, $v0, 0x20
/* 1174 */ b      .L1180
/* 1178 */ or     $v0, $t4, $zero
.L117C:
/* 117C */ andi   $v0, $v1, 0x20
.L1180:
/* 1180 */ bnel   $v0, $zero, .L1228
/* 1184 */ lw     $ra, 0x34($sp)
/* 1188 */ lb     $t5, 0x3F0($s1)
/* 118C */ addiu  $at, $zero, 0x2
/* 1190 */ bnel   $t5, $at, .L1228
/* 1194 */ lw     $ra, 0x34($sp)
/* 1198 */ lwc1   $f0, 0x39C($s1)
/* 119C */ mtc1   $zero, $f16
/* 11A0 */ lui    $at, 0x4000
/* 11A4 */ mtc1   $at, $f10
/* 11A8 */ c.le.s $f16, $f0
/* 11AC */ nop
/* 11B0 */ bc1fl  .L11C4
/* 11B4 */ neg.s  $f2, $f0
/* 11B8 */ b      .L11C4
/* 11BC */ mov.s  $f2, $f0
/* 11C0 */ neg.s  $f2, $f0
.L11C4:
/* 11C4 */ c.lt.s $f10, $f2
/* 11C8 */ nop
/* 11CC */ bc1fl  .L1228
/* 11D0 */ lw     $ra, 0x34($sp)
/* 11D4 */ lw     $t6, 0x54($s2)
/* 11D8 */ addiu  $t7, $zero, 0x14
/* 11DC */ addiu  $t8, $zero, 0x1
/* 11E0 */ sb     $t7, 0x5F($t6)
/* 11E4 */ lw     $t1, 0x54($s2)
/* 11E8 */ addiu  $t9, $zero, 0x10
/* 11EC */ sb     $t8, 0x60($t1)
/* 11F0 */ lw     $v0, 0x54($s2)
/* 11F4 */ lh     $t2, 0x58($v0)
/* 11F8 */ ori    $t3, $t2, 0x1
/* 11FC */ sh     $t3, 0x58($v0)
/* 1200 */ lw     $t4, 0x54($s2)
/* 1204 */ sw     $t9, 0x40($t4)
/* 1208 */ lw     $v0, 0x54($s2)
/* 120C */ lh     $t5, 0x58($v0)
/* 1210 */ ori    $t7, $t5, 0x4
/* 1214 */ sh     $t7, 0x58($v0)
/* 1218 */ lh     $t6, 0x6($s2)
/* 121C */ andi   $t8, $t6, 0xBFFF
/* 1220 */ sh     $t8, 0x6($s2)
.L1224:
/* 1224 */ lw     $ra, 0x34($sp)
.L1228:
/* 1228 */ lw     $s0, 0x24($sp)
/* 122C */ lw     $s1, 0x28($sp)
/* 1230 */ lw     $s2, 0x2C($sp)
/* 1234 */ jr     $ra
/* 1238 */ addiu  $sp, $sp, 0xD0

# export 2
glabel CRSnow_update
/* 123C */ lui    $gp, 0x0
/* 1240 */ ori    $gp, $gp, 0x0
/* 1244 */ nop
/* 1248 */ addiu  $sp, $sp, -0xF0
/* 124C */ sw     $s1, 0x2C($sp)
/* 1250 */ or     $s1, $a0, $zero
/* 1254 */ sw     $ra, 0x3C($sp)
/* 1258 */ sw     $gp, 0x38($sp)
/* 125C */ sw     $s3, 0x34($sp)
/* 1260 */ sw     $s2, 0x30($sp)
/* 1264 */ sw     $s0, 0x28($sp)
/* 1268 */ lw     $v0, 0x54($s1)
/* 126C */ lw     $s3, 0xB8($s1)
/* 1270 */ lw     $v1, 0x48($v0)
/* 1274 */ beql   $v1, $zero, .L13B0
/* 1278 */ lbu    $t1, 0x3EF($s3)
/* 127C */ lh     $a0, 0x46($v1)
/* 1280 */ addiu  $at, $zero, 0x389
/* 1284 */ beq    $a0, $at, .L1294
/* 1288 */ addiu  $at, $zero, 0x38A
/* 128C */ bnel   $a0, $at, .L13B0
/* 1290 */ lbu    $t1, 0x3EF($s3)
.L1294:
/* 1294 */ lw     $t9, GOT_camEnableShakeOffset($gp)
/* 1298 */ jalr   $t9
/* 129C */ nop
/* 12A0 */ lw     $gp, 0x38($sp)
/* 12A4 */ lui    $at, 0x3F80
/* 12A8 */ mtc1   $at, $f12
/* 12AC */ lw     $t9, GOT_camSetShake($gp)
/* 12B0 */ jalr   $t9
/* 12B4 */ nop
/* 12B8 */ lw     $gp, 0x38($sp)
/* 12BC */ addiu  $t6, $zero, -0x1
/* 12C0 */ sw     $t6, 0x10($sp)
/* 12C4 */ lw     $s2, GOT_gDLL_partfx($gp)
/* 12C8 */ sw     $zero, 0x14($sp)
/* 12CC */ or     $a0, $s1, $zero
/* 12D0 */ lw     $t7, 0x0($s2)
/* 12D4 */ addiu  $a1, $zero, 0x551
/* 12D8 */ or     $a2, $zero, $zero
/* 12DC */ lw     $t8, 0x0($t7)
/* 12E0 */ addiu  $a3, $zero, 0x4
/* 12E4 */ lw     $t9, 0x8($t8)  # gDLL_partfx[1]
/* 12E8 */ jalr   $t9
/* 12EC */ nop
/* 12F0 */ lw     $t1, 0x0($s2)
/* 12F4 */ addiu  $t0, $zero, -0x1
/* 12F8 */ sw     $t0, 0x10($sp)
/* 12FC */ sw     $zero, 0x14($sp)
/* 1300 */ lw     $t2, 0x0($t1)
/* 1304 */ lw     $gp, 0x38($sp)
/* 1308 */ or     $a0, $s1, $zero
/* 130C */ lw     $t9, 0x8($t2)  # gDLL_partfx[1]
/* 1310 */ addiu  $a1, $zero, 0x552
/* 1314 */ or     $a2, $zero, $zero
/* 1318 */ jalr   $t9
/* 131C */ addiu  $a3, $zero, 0x4
/* 1320 */ lw     $t4, 0x0($s2)
/* 1324 */ addiu  $t3, $zero, -0x1
/* 1328 */ sw     $t3, 0x10($sp)
/* 132C */ sw     $zero, 0x14($sp)
/* 1330 */ lw     $t5, 0x0($t4)
/* 1334 */ lw     $gp, 0x38($sp)
/* 1338 */ or     $a0, $s1, $zero
/* 133C */ lw     $t9, 0x8($t5)  # gDLL_partfx[1]
/* 1340 */ addiu  $a1, $zero, 0x554
/* 1344 */ or     $a2, $zero, $zero
/* 1348 */ jalr   $t9
/* 134C */ addiu  $a3, $zero, 0x4
/* 1350 */ lw     $gp, 0x38($sp)
/* 1354 */ addiu  $s0, $zero, 0x9
.L1358:
/* 1358 */ lw     $t7, 0x0($s2)
/* 135C */ addiu  $t6, $zero, -0x1
/* 1360 */ sw     $t6, 0x10($sp)
/* 1364 */ sw     $zero, 0x14($sp)
/* 1368 */ lw     $t8, 0x0($t7)
/* 136C */ or     $a0, $s1, $zero
/* 1370 */ addiu  $a1, $zero, 0x553
/* 1374 */ lw     $t9, 0x8($t8)  # gDLL_partfx[1]
/* 1378 */ or     $a2, $zero, $zero
/* 137C */ addiu  $a3, $zero, 0x2
/* 1380 */ jalr   $t9
/* 1384 */ nop
/* 1388 */ or     $v0, $s0, $zero
/* 138C */ lw     $gp, 0x38($sp)
/* 1390 */ bnez   $s0, .L1358
/* 1394 */ addiu  $s0, $s0, -0x1
/* 1398 */ lw     $at, GOT_ro($gp)
/* 139C */ addiu  $t0, $zero, 0x5
/* 13A0 */ sb     $t0, 0x3EC($s3)
/* 13A4 */ lwc1   $f4, %lo(ro_D0)($at)
/* 13A8 */ swc1   $f4, 0x384($s3)
/* 13AC */ lbu    $t1, 0x3EF($s3)
.L13B0:
/* 13B0 */ andi   $t2, $t1, 0x20
/* 13B4 */ bnel   $t2, $zero, .L151C
/* 13B8 */ lw     $ra, 0x3C($sp)
/* 13BC */ lw     $a1, GOT_bss($gp)
/* 13C0 */ lh     $t3, 0x3E0($s3)
/* 13C4 */ addiu  $s0, $sp, 0x9C
/* 13C8 */ addiu  $a1, $a1, %lo(bss_10)
/* 13CC */ negu   $t4, $t3
/* 13D0 */ sh     $t4, 0x0($a1)
/* 13D4 */ lh     $t5, 0x3E2($s3)
/* 13D8 */ or     $a0, $s0, $zero
/* 13DC */ negu   $t6, $t5
/* 13E0 */ sh     $t6, 0x2($a1)
/* 13E4 */ lh     $t7, 0x3E4($s3)
/* 13E8 */ negu   $t8, $t7
/* 13EC */ sh     $t8, 0x4($a1)
/* 13F0 */ lw     $t9, GOT_mtxfFromInverseTransform($gp)
/* 13F4 */ jalr   $t9
/* 13F8 */ nop
/* 13FC */ lw     $gp, 0x38($sp)
/* 1400 */ lwc1   $f6, 0xC($s1)
/* 1404 */ lwc1   $f8, 0x80($s1)
/* 1408 */ lw     $v1, GOT_D_8008C960($gp)
/* 140C */ lw     $at, GOT_ro($gp)
/* 1410 */ sub.s  $f10, $f6, $f8
/* 1414 */ lwc1   $f16, 0x0($v1)
/* 1418 */ lwc1   $f6, 0x84($s1)
/* 141C */ lwc1   $f4, 0x10($s1)
/* 1420 */ mul.s  $f18, $f10, $f16
/* 1424 */ lwc1   $f0, %lo(ro_D4)($at)
/* 1428 */ sub.s  $f8, $f4, $f6
/* 142C */ lwc1   $f4, 0x88($s1)
/* 1430 */ addiu  $v0, $s3, 0x2AC
/* 1434 */ addiu  $t9, $v0, 0xC
/* 1438 */ addiu  $t0, $v0, 0x10
/* 143C */ swc1   $f18, 0x24($s1)
/* 1440 */ lwc1   $f10, 0x0($v1)
/* 1444 */ lwc1   $f18, 0x14($s1)
/* 1448 */ addiu  $t1, $v0, 0x14
/* 144C */ mul.s  $f16, $f8, $f10
/* 1450 */ sub.s  $f6, $f18, $f4
/* 1454 */ or     $a0, $s0, $zero
/* 1458 */ swc1   $f16, 0x28($s1)
/* 145C */ lwc1   $f8, 0x0($v1)
/* 1460 */ lwc1   $f16, 0x24($s1)
/* 1464 */ mul.s  $f10, $f6, $f8
/* 1468 */ nop
/* 146C */ mul.s  $f18, $f16, $f0
/* 1470 */ swc1   $f10, 0x2C($s1)
/* 1474 */ swc1   $f18, 0xDC($sp)
/* 1478 */ lwc1   $f4, 0x28($s1)
/* 147C */ lw     $a1, 0xDC($sp)
/* 1480 */ mul.s  $f6, $f4, $f0
/* 1484 */ swc1   $f6, 0xE0($sp)
/* 1488 */ lwc1   $f8, 0x2C($s1)
/* 148C */ sw     $t9, 0x10($sp)
/* 1490 */ lw     $t9, GOT_mtxfTransformPoint($gp)
/* 1494 */ mul.s  $f10, $f8, $f0
/* 1498 */ sw     $t1, 0x18($sp)
/* 149C */ sw     $t0, 0x14($sp)
/* 14A0 */ lw     $a2, 0xE0($sp)
/* 14A4 */ swc1   $f10, 0xE4($sp)
/* 14A8 */ jalr   $t9
/* 14AC */ lw     $a3, 0xE4($sp)
/* 14B0 */ lw     $gp, 0x38($sp)
/* 14B4 */ addiu  $s0, $sp, 0x5C
/* 14B8 */ or     $a2, $s0, $zero
/* 14BC */ lw     $t9, GOT_text($gp)
/* 14C0 */ or     $a0, $s1, $zero
/* 14C4 */ or     $a1, $s3, $zero
/* 14C8 */ addiu  $t9, $t9, %lo(CRSnow_buildMatrix)
/* 14CC */ or     $a3, $zero, $zero
/* 14D0 */ sw     $zero, 0x10($sp)
/* 14D4 */ jalr   $t9
/* 14D8 */ sw     $zero, 0x14($sp)
/* 14DC */ lw     $gp, 0x38($sp)
/* 14E0 */ mtc1   $zero, $f0
/* 14E4 */ addiu  $t2, $s3, 0x3AC
/* 14E8 */ lw     $t9, GOT_mtxfTransformPoint($gp)
/* 14EC */ addiu  $t3, $s3, 0x3B0
/* 14F0 */ addiu  $t4, $s3, 0x3B4
/* 14F4 */ mfc1   $a1, $f0
/* 14F8 */ mfc1   $a2, $f0
/* 14FC */ sw     $t4, 0x18($sp)
/* 1500 */ sw     $t3, 0x14($sp)
/* 1504 */ sw     $t2, 0x10($sp)
/* 1508 */ or     $a0, $s0, $zero
/* 150C */ jalr   $t9
/* 1510 */ lui    $a3, 0xC120
/* 1514 */ lw     $gp, 0x38($sp)
/* 1518 */ lw     $ra, 0x3C($sp)
.L151C:
/* 151C */ lw     $s0, 0x28($sp)
/* 1520 */ lw     $s1, 0x2C($sp)
/* 1524 */ lw     $s2, 0x30($sp)
/* 1528 */ lw     $s3, 0x34($sp)
/* 152C */ jr     $ra
/* 1530 */ addiu  $sp, $sp, 0xF0

# export 3
glabel CRSnow_print
/* 1534 */ lui    $gp, 0x0
/* 1538 */ ori    $gp, $gp, 0x0
/* 153C */ nop
/* 1540 */ addiu  $sp, $sp, -0x40
/* 1544 */ sw     $s1, 0x2C($sp)
/* 1548 */ or     $s1, $a0, $zero
/* 154C */ sw     $ra, 0x34($sp)
/* 1550 */ sw     $gp, 0x30($sp)
/* 1554 */ sw     $s0, 0x28($sp)
/* 1558 */ sw     $a1, 0x44($sp)
/* 155C */ sw     $a2, 0x48($sp)
/* 1560 */ sw     $a3, 0x4C($sp)
/* 1564 */ lw     $s0, 0xB8($s1)
/* 1568 */ lb     $v0, 0x57($sp)
/* 156C */ addiu  $at, $zero, -0x1
/* 1570 */ lbu    $t6, 0x3EF($s0)
/* 1574 */ andi   $t7, $t6, 0x1
/* 1578 */ bnel   $t7, $zero, .L1714
/* 157C */ lw     $ra, 0x34($sp)
/* 1580 */ bnel   $v0, $at, .L168C
/* 1584 */ lb     $t0, 0x3F0($s0)
/* 1588 */ lw     $t8, GOT_gDLL_expgfx($gp)
/* 158C */ or     $a0, $s1, $zero
/* 1590 */ lw     $t8, 0x0($t8)
/* 1594 */ lw     $t9, 0x0($t8)
/* 1598 */ lw     $t9, 0x2C($t9)  # gDLL_expgfx[10]
/* 159C */ jalr   $t9
/* 15A0 */ nop
/* 15A4 */ sw     $v0, 0x38($sp)
/* 15A8 */ lbu    $t0, 0x3EF($s0)
/* 15AC */ lw     $gp, 0x30($sp)
/* 15B0 */ or     $a0, $s1, $zero
/* 15B4 */ andi   $t1, $t0, 0x20
/* 15B8 */ bnez   $t1, .L15E8
/* 15BC */ or     $a1, $s0, $zero
/* 15C0 */ lw     $t9, GOT_text($gp)
/* 15C4 */ lw     $t2, 0x4C($sp)
/* 15C8 */ lw     $t3, 0x50($sp)
/* 15CC */ addiu  $t9, $t9, %lo(CRSnow_driveFx)
/* 15D0 */ lw     $a2, 0x44($sp)
/* 15D4 */ lw     $a3, 0x48($sp)
/* 15D8 */ sw     $t2, 0x10($sp)
/* 15DC */ jalr   $t9
/* 15E0 */ sw     $t3, 0x14($sp)
/* 15E4 */ lw     $gp, 0x30($sp)
.L15E8:
/* 15E8 */ lw     $t9, GOT_objDrawModel($gp)
/* 15EC */ lui    $at, 0x3F80
/* 15F0 */ mtc1   $at, $f4
/* 15F4 */ lw     $t4, 0x50($sp)
/* 15F8 */ or     $a0, $s1, $zero
/* 15FC */ lw     $a1, 0x44($sp)
/* 1600 */ lw     $a2, 0x48($sp)
/* 1604 */ lw     $a3, 0x4C($sp)
/* 1608 */ sw     $t4, 0x10($sp)
/* 160C */ jalr   $t9
/* 1610 */ swc1   $f4, 0x14($sp)
/* 1614 */ lw     $gp, 0x30($sp)
/* 1618 */ addiu  $t5, $s0, 0x390
/* 161C */ sw     $t5, 0x10($sp)
/* 1620 */ lw     $t9, GOT_objGetAttachPoint($gp)
/* 1624 */ or     $a0, $s1, $zero
/* 1628 */ or     $a1, $zero, $zero
/* 162C */ addiu  $a2, $s0, 0x388
/* 1630 */ addiu  $a3, $s0, 0x38C
/* 1634 */ jalr   $t9
/* 1638 */ sw     $zero, 0x14($sp)
/* 163C */ lw     $t6, 0x38($sp)
/* 1640 */ lw     $gp, 0x30($sp)
/* 1644 */ beql   $t6, $zero, .L1714
/* 1648 */ lw     $ra, 0x34($sp)
/* 164C */ lw     $t7, GOT_gDLL_expgfx($gp)
/* 1650 */ sw     $zero, 0x10($sp)
/* 1654 */ sw     $zero, 0x14($sp)
/* 1658 */ lw     $t7, 0x0($t7)
/* 165C */ sw     $zero, 0x18($sp)
/* 1660 */ or     $a0, $s1, $zero
/* 1664 */ lw     $t8, 0x0($t7)
/* 1668 */ lw     $a1, 0x44($sp)
/* 166C */ lw     $a2, 0x48($sp)
/* 1670 */ lw     $t9, 0x1C($t8)  # gDLL_expgfx[6]
/* 1674 */ or     $a3, $zero, $zero
/* 1678 */ jalr   $t9
/* 167C */ nop
/* 1680 */ b      .L1710
/* 1684 */ lw     $gp, 0x30($sp)
/* 1688 */ lb     $t0, 0x3F0($s0)
.L168C:
/* 168C */ addiu  $at, $zero, 0x2
/* 1690 */ bne    $t0, $at, .L16B4
/* 1694 */ nop
/* 1698 */ lwc1   $f6, 0xC($s1)
/* 169C */ swc1   $f6, 0x388($s0)
/* 16A0 */ lwc1   $f8, 0x10($s1)
/* 16A4 */ swc1   $f8, 0x38C($s0)
/* 16A8 */ lwc1   $f10, 0x14($s1)
/* 16AC */ b      .L1710
/* 16B0 */ swc1   $f10, 0x390($s0)
.L16B4:
/* 16B4 */ beqz   $v0, .L1710
/* 16B8 */ or     $a0, $s1, $zero
/* 16BC */ lw     $t9, GOT_objDrawModel($gp)
/* 16C0 */ lui    $at, 0x3F80
/* 16C4 */ mtc1   $at, $f16
/* 16C8 */ lw     $t1, 0x50($sp)
/* 16CC */ lw     $a1, 0x44($sp)
/* 16D0 */ lw     $a2, 0x48($sp)
/* 16D4 */ lw     $a3, 0x4C($sp)
/* 16D8 */ sw     $t1, 0x10($sp)
/* 16DC */ jalr   $t9
/* 16E0 */ swc1   $f16, 0x14($sp)
/* 16E4 */ lw     $gp, 0x30($sp)
/* 16E8 */ addiu  $t2, $s0, 0x390
/* 16EC */ sw     $t2, 0x10($sp)
/* 16F0 */ lw     $t9, GOT_objGetAttachPoint($gp)
/* 16F4 */ or     $a0, $s1, $zero
/* 16F8 */ or     $a1, $zero, $zero
/* 16FC */ addiu  $a2, $s0, 0x388
/* 1700 */ addiu  $a3, $s0, 0x38C
/* 1704 */ jalr   $t9
/* 1708 */ sw     $zero, 0x14($sp)
/* 170C */ lw     $gp, 0x30($sp)
.L1710:
/* 1710 */ lw     $ra, 0x34($sp)
.L1714:
/* 1714 */ lw     $s0, 0x28($sp)
/* 1718 */ lw     $s1, 0x2C($sp)
/* 171C */ jr     $ra
/* 1720 */ addiu  $sp, $sp, 0x40

# export 4
glabel CRSnow_free
/* 1724 */ lui    $gp, 0x0
/* 1728 */ ori    $gp, $gp, 0x0
/* 172C */ nop
/* 1730 */ addiu  $sp, $sp, -0x20
/* 1734 */ sw     $ra, 0x1C($sp)
/* 1738 */ sw     $gp, 0x18($sp)
/* 173C */ sw     $s0, 0x14($sp)
/* 1740 */ sw     $a0, 0x20($sp)
/* 1744 */ sw     $a1, 0x24($sp)
/* 1748 */ lw     $t6, 0x20($sp)
/* 174C */ lw     $s0, 0xB8($t6)
/* 1750 */ lw     $a1, 0x3B8($s0)
/* 1754 */ beql   $a1, $zero, .L1784
/* 1758 */ lw     $a0, 0x3BC($s0)
/* 175C */ lw     $t7, GOT_gDLL_amsfx($gp)
/* 1760 */ or     $a0, $a1, $zero
/* 1764 */ lw     $t7, 0x0($t7)
/* 1768 */ lw     $t8, 0x0($t7)
/* 176C */ lw     $t9, 0x1C($t8)  # gDLL_amsfx[6]
/* 1770 */ jalr   $t9
/* 1774 */ nop
/* 1778 */ lw     $gp, 0x18($sp)
/* 177C */ sw     $zero, 0x3B8($s0)
/* 1780 */ lw     $a0, 0x3BC($s0)
.L1784:
/* 1784 */ beql   $a0, $zero, .L17B0
/* 1788 */ lw     $a0, 0x3C0($s0)
/* 178C */ lw     $t0, GOT_gDLL_amsfx($gp)
/* 1790 */ lw     $t0, 0x0($t0)
/* 1794 */ lw     $t1, 0x0($t0)
/* 1798 */ lw     $t9, 0x1C($t1)  # gDLL_amsfx[6]
/* 179C */ jalr   $t9
/* 17A0 */ nop
/* 17A4 */ lw     $gp, 0x18($sp)
/* 17A8 */ sw     $zero, 0x3BC($s0)
/* 17AC */ lw     $a0, 0x3C0($s0)
.L17B0:
/* 17B0 */ beql   $a0, $zero, .L17DC
/* 17B4 */ lw     $a0, 0x3C4($s0)
/* 17B8 */ lw     $t2, GOT_gDLL_amsfx($gp)
/* 17BC */ lw     $t2, 0x0($t2)
/* 17C0 */ lw     $t3, 0x0($t2)
/* 17C4 */ lw     $t9, 0x1C($t3)  # gDLL_amsfx[6]
/* 17C8 */ jalr   $t9
/* 17CC */ nop
/* 17D0 */ lw     $gp, 0x18($sp)
/* 17D4 */ sw     $zero, 0x3C0($s0)
/* 17D8 */ lw     $a0, 0x3C4($s0)
.L17DC:
/* 17DC */ beql   $a0, $zero, .L1808
/* 17E0 */ lw     $a0, 0x2F4($s0)
/* 17E4 */ lw     $t4, GOT_gDLL_amsfx($gp)
/* 17E8 */ lw     $t4, 0x0($t4)
/* 17EC */ lw     $t5, 0x0($t4)
/* 17F0 */ lw     $t9, 0x1C($t5)  # gDLL_amsfx[6]
/* 17F4 */ jalr   $t9
/* 17F8 */ nop
/* 17FC */ lw     $gp, 0x18($sp)
/* 1800 */ sw     $zero, 0x3C4($s0)
/* 1804 */ lw     $a0, 0x2F4($s0)
.L1808:
/* 1808 */ beql   $a0, $zero, .L1824
/* 180C */ lw     $a0, 0x2F8($s0)
/* 1810 */ lw     $t9, GOT_dllFree($gp)
/* 1814 */ jalr   $t9
/* 1818 */ nop
/* 181C */ lw     $gp, 0x18($sp)
/* 1820 */ lw     $a0, 0x2F8($s0)
.L1824:
/* 1824 */ sw     $zero, 0x2F4($s0)
/* 1828 */ beql   $a0, $zero, .L1844
/* 182C */ sw     $zero, 0x2F8($s0)
/* 1830 */ lw     $t9, GOT_dllFree($gp)
/* 1834 */ jalr   $t9
/* 1838 */ nop
/* 183C */ lw     $gp, 0x18($sp)
/* 1840 */ sw     $zero, 0x2F8($s0)
.L1844:
/* 1844 */ lw     $t9, GOT_objFreeObjectType($gp)
/* 1848 */ lw     $a0, 0x20($sp)
/* 184C */ addiu  $a1, $zero, 0xB
/* 1850 */ jalr   $t9
/* 1854 */ nop
/* 1858 */ lbu    $t6, 0x3EF($s0)
/* 185C */ lw     $gp, 0x18($sp)
/* 1860 */ andi   $t7, $t6, 0x20
/* 1864 */ bnez   $t7, .L1888
/* 1868 */ nop
/* 186C */ lw     $t8, GOT_gDLL_hud($gp)
/* 1870 */ lw     $t8, 0x0($t8)
/* 1874 */ lw     $t0, 0x0($t8)
/* 1878 */ lw     $t9, 0x5C($t0)  # gDLL_hud[22]
/* 187C */ jalr   $t9
/* 1880 */ nop
/* 1884 */ lw     $gp, 0x18($sp)
.L1888:
/* 1888 */ lw     $t9, GOT_texFreeTexture($gp)
/* 188C */ lw     $a0, GOT_bss($gp)
/* 1890 */ jalr   $t9
/* 1894 */ lw     $a0, %lo(bss_0)($a0)
/* 1898 */ lw     $gp, 0x18($sp)
/* 189C */ lw     $t9, GOT_texFreeTexture($gp)
/* 18A0 */ lw     $a0, GOT_bss($gp)
/* 18A4 */ jalr   $t9
/* 18A8 */ lw     $a0, %lo(bss_4)($a0)
/* 18AC */ lw     $gp, 0x18($sp)
/* 18B0 */ lw     $t9, GOT_texFreeTexture($gp)
/* 18B4 */ lw     $a0, GOT_bss($gp)
/* 18B8 */ jalr   $t9
/* 18BC */ lw     $a0, %lo(bss_8)($a0)
/* 18C0 */ lw     $gp, 0x18($sp)
/* 18C4 */ lw     $ra, 0x1C($sp)
/* 18C8 */ lw     $s0, 0x14($sp)
/* 18CC */ addiu  $sp, $sp, 0x20
/* 18D0 */ jr     $ra
/* 18D4 */ nop

# export 5
glabel CRSnow_getModelFlags
/* 18D8 */ sw     $a0, 0x0($sp)
/* 18DC */ addiu  $v0, $zero, 0x3
/* 18E0 */ jr     $ra
/* 18E4 */ nop

# export 6
glabel CRSnow_getStateSize
/* 18E8 */ sw     $a0, 0x0($sp)
/* 18EC */ sw     $a1, 0x4($sp)
/* 18F0 */ addiu  $v0, $zero, 0x3F8
/* 18F4 */ jr     $ra
/* 18F8 */ nop

# gives the mounting side if its bit is set and it is no rival's bike
# export 7
glabel CRSnow_tryMount
/* 18FC */ lui    $gp, 0x0
/* 1900 */ ori    $gp, $gp, 0x0
/* 1904 */ nop
/* 1908 */ addiu  $sp, $sp, -0x28
/* 190C */ sw     $ra, 0x1C($sp)
/* 1910 */ sw     $gp, 0x18($sp)
/* 1914 */ sw     $a1, 0x2C($sp)
/* 1918 */ lw     $v1, 0xB8($a0)
/* 191C */ lw     $v0, 0x4C($a0)
/* 1920 */ lbu    $t6, 0x3EF($v1)
/* 1924 */ andi   $t7, $t6, 0x20
/* 1928 */ beql   $t7, $zero, .L193C
/* 192C */ lh     $a0, 0x1A($v0)
/* 1930 */ b      .L1970
/* 1934 */ or     $v0, $zero, $zero
/* 1938 */ lh     $a0, 0x1A($v0)
.L193C:
/* 193C */ addiu  $at, $zero, -0x1
/* 1940 */ beql   $a0, $at, .L1970
/* 1944 */ lbu    $v0, 0x3ED($v1)
/* 1948 */ lw     $t9, GOT_bitTableGet($gp)
/* 194C */ sw     $v1, 0x24($sp)
/* 1950 */ jalr   $t9
/* 1954 */ nop
/* 1958 */ lw     $gp, 0x18($sp)
/* 195C */ bnez   $v0, .L196C
/* 1960 */ lw     $v1, 0x24($sp)
/* 1964 */ b      .L1970
/* 1968 */ or     $v0, $zero, $zero
.L196C:
/* 196C */ lbu    $v0, 0x3ED($v1)
.L1970:
/* 1970 */ lw     $ra, 0x1C($sp)
/* 1974 */ addiu  $sp, $sp, 0x28
/* 1978 */ jr     $ra
/* 197C */ nop

# field 0x3ED
# export 8
glabel CRSnow_getMountSide
/* 1980 */ lw     $v1, 0xB8($a0)
/* 1984 */ lbu    $v0, 0x3ED($v1)
/* 1988 */ jr     $ra
/* 198C */ nop

# returns the saved seat point
# export 9
glabel CRSnow_getSeatPos
/* 1990 */ lw     $v0, 0xB8($a0)
/* 1994 */ lwc1   $f4, 0x388($v0)
/* 1998 */ swc1   $f4, 0x0($a1)
/* 199C */ lwc1   $f6, 0x38C($v0)
/* 19A0 */ swc1   $f6, 0x0($a2)
/* 19A4 */ lwc1   $f8, 0x390($v0)
/* 19A8 */ swc1   $f8, 0x0($a3)
/* 19AC */ jr     $ra
/* 19B0 */ nop

# 2 when B is pressed and flag 8 is off
# export 10
glabel CRSnow_checkDismount
/* 19B4 */ lui    $gp, 0x0
/* 19B8 */ ori    $gp, $gp, 0x0
/* 19BC */ nop
/* 19C0 */ addiu  $sp, $sp, -0x20
/* 19C4 */ sw     $ra, 0x1C($sp)
/* 19C8 */ sw     $gp, 0x18($sp)
/* 19CC */ sw     $a1, 0x24($sp)
/* 19D0 */ lw     $v0, 0xB8($a0)
/* 19D4 */ lbu    $t6, 0x3EF($v0)
/* 19D8 */ andi   $t7, $t6, 0x8
/* 19DC */ beqz   $t7, .L19EC
/* 19E0 */ nop
/* 19E4 */ b      .L1A14
/* 19E8 */ or     $v0, $zero, $zero
.L19EC:
/* 19EC */ lw     $t9, GOT_joyGetPressed($gp)
/* 19F0 */ or     $a0, $zero, $zero
/* 19F4 */ jalr   $t9
/* 19F8 */ nop
/* 19FC */ andi   $t8, $v0, 0x4000
/* 1A00 */ bnez   $t8, .L1A10
/* 1A04 */ lw     $gp, 0x18($sp)
/* 1A08 */ b      .L1A14
/* 1A0C */ or     $v0, $zero, $zero
.L1A10:
/* 1A10 */ addiu  $v0, $zero, 0x2
.L1A14:
/* 1A14 */ lw     $ra, 0x1C($sp)
/* 1A18 */ addiu  $sp, $sp, 0x20
/* 1A1C */ jr     $ra
/* 1A20 */ nop

# always 2
# export 11
glabel CRSnow_getDismountSide
/* 1A24 */ sw     $a0, 0x0($sp)
/* 1A28 */ addiu  $v0, $zero, 0x2
/* 1A2C */ jr     $ra
/* 1A30 */ nop

# returns the saved focus point for the camera
# export 12
glabel CRSnow_getCameraFocus
/* 1A34 */ lw     $v0, 0xB8($a0)
/* 1A38 */ lwc1   $f4, 0x3AC($v0)
/* 1A3C */ swc1   $f4, 0x0($a1)
/* 1A40 */ lwc1   $f6, 0x3B0($v0)
/* 1A44 */ swc1   $f6, 0x0($a2)
/* 1A48 */ lwc1   $f8, 0x3B4($v0)
/* 1A4C */ swc1   $f8, 0x0($a3)
/* 1A50 */ jr     $ra
/* 1A54 */ nop

# ride state the rider set last
# export 13
glabel CRSnow_getRideState
/* 1A58 */ lw     $v1, 0xB8($a0)
/* 1A5C */ lb     $v0, 0x3F0($v1)
/* 1A60 */ jr     $ra
/* 1A64 */ nop

# stores ride state; 2 gives the player full energy, top speeds and the energy bar
# export 14
glabel CRSnow_setRideState
/* 1A68 */ lui    $gp, 0x0
/* 1A6C */ ori    $gp, $gp, 0x0
/* 1A70 */ nop
/* 1A74 */ addiu  $sp, $sp, -0x28
/* 1A78 */ sw     $ra, 0x24($sp)
/* 1A7C */ sw     $gp, 0x20($sp)
/* 1A80 */ lw     $v0, 0xB8($a0)
/* 1A84 */ addiu  $at, $zero, 0x2
/* 1A88 */ bne    $a1, $at, .L1B00
/* 1A8C */ sb     $a1, 0x3F0($v0)
/* 1A90 */ lbu    $t6, 0x3EF($v0)
/* 1A94 */ addiu  $t8, $zero, 0x2710
/* 1A98 */ lui    $at, 0x4000
/* 1A9C */ andi   $t7, $t6, 0x20
/* 1AA0 */ bnel   $t7, $zero, .L1B04
/* 1AA4 */ lw     $ra, 0x24($sp)
/* 1AA8 */ mtc1   $at, $f4
/* 1AAC */ lui    $at, 0x4080
/* 1AB0 */ mtc1   $at, $f6
/* 1AB4 */ lw     $at, GOT_ro($gp)
/* 1AB8 */ sw     $t8, 0x3C8($v0)
/* 1ABC */ swc1   $f4, 0x3CC($v0)
/* 1AC0 */ swc1   $f6, 0x3D0($v0)
/* 1AC4 */ lwc1   $f8, %lo(ro_D8)($at)
/* 1AC8 */ lw     $t0, GOT_gDLL_hud($gp)
/* 1ACC */ addiu  $t9, $zero, 0x1
/* 1AD0 */ swc1   $f8, 0x3D4($v0)
/* 1AD4 */ lw     $t0, 0x0($t0)
/* 1AD8 */ sw     $t9, 0x10($sp)
/* 1ADC */ or     $a0, $zero, $zero
/* 1AE0 */ lw     $t1, 0x0($t0)
/* 1AE4 */ addiu  $a1, $zero, 0x32C8
/* 1AE8 */ addiu  $a2, $zero, 0x569
/* 1AEC */ lw     $t9, 0x54($t1)  # gDLL_hud[20]
/* 1AF0 */ addiu  $a3, $zero, 0x56A
/* 1AF4 */ jalr   $t9
/* 1AF8 */ nop
/* 1AFC */ lw     $gp, 0x20($sp)
.L1B00:
/* 1B00 */ lw     $ra, 0x24($sp)
.L1B04:
/* 1B04 */ addiu  $sp, $sp, 0x28
/* 1B08 */ jr     $ra
/* 1B0C */ nop

# steering angle / 2500 limited to 1, and its side
# export 15
glabel CRSnow_getSteerLean
/* 1B10 */ lui    $gp, 0x0
/* 1B14 */ ori    $gp, $gp, 0x0
/* 1B18 */ nop
/* 1B1C */ lui    $at, 0x3F80
/* 1B20 */ mtc1   $at, $f2
/* 1B24 */ nop
/* 1B28 */ lw     $v0, 0xB8($a0)
/* 1B2C */ lw     $at, GOT_ro($gp)
/* 1B30 */ lh     $t6, 0x3DC($v0)
/* 1B34 */ lwc1   $f8, %lo(ro_DC)($at)
/* 1B38 */ lui    $at, 0xBF80
/* 1B3C */ mtc1   $t6, $f4
/* 1B40 */ nop
/* 1B44 */ cvt.s.w $f6, $f4
/* 1B48 */ div.s  $f10, $f6, $f8
/* 1B4C */ swc1   $f10, 0x0($a1)
/* 1B50 */ lwc1   $f0, 0x0($a1)
/* 1B54 */ c.lt.s $f2, $f0
/* 1B58 */ nop
/* 1B5C */ bc1fl  .L1B70
/* 1B60 */ mtc1   $at, $f2
/* 1B64 */ b      .L1B88
/* 1B68 */ swc1   $f2, 0x0($a1)
/* 1B6C */ mtc1   $at, $f2
.L1B70:
/* 1B70 */ nop
/* 1B74 */ c.lt.s $f0, $f2
/* 1B78 */ nop
/* 1B7C */ bc1fl  .L1B8C
/* 1B80 */ lh     $t7, 0x3DC($v0)
/* 1B84 */ swc1   $f2, 0x0($a1)
.L1B88:
/* 1B88 */ lh     $t7, 0x3DC($v0)
.L1B8C:
/* 1B8C */ slti   $t8, $t7, 0x0
/* 1B90 */ sw     $t8, 0x0($a2)
/* 1B94 */ jr     $ra
/* 1B98 */ nop

# same code as IMSnow_getRiderAnimSpeed
# export 16
glabel CRSnow_getRiderAnimSpeed
/* 1B9C */ lui    $gp, 0x0
/* 1BA0 */ ori    $gp, $gp, 0x0
/* 1BA4 */ nop
/* 1BA8 */ addiu  $sp, $sp, -0x20
/* 1BAC */ sw     $ra, 0x1C($sp)
/* 1BB0 */ sw     $gp, 0x18($sp)
/* 1BB4 */ lui    $at, 0x40A0
/* 1BB8 */ mtc1   $at, $f4
/* 1BBC */ lw     $v0, 0xB8($a0)
/* 1BC0 */ swc1   $f4, 0x0($a1)
/* 1BC4 */ lwc1   $f2, 0x2B8($v0)
/* 1BC8 */ lwc1   $f14, 0x2BC($v0)
/* 1BCC */ lwc1   $f0, 0x2C0($v0)
/* 1BD0 */ mul.s  $f6, $f2, $f2
/* 1BD4 */ lw     $t9, GOT_sqrtf($gp)
/* 1BD8 */ mul.s  $f8, $f14, $f14
/* 1BDC */ add.s  $f10, $f6, $f8
/* 1BE0 */ mul.s  $f16, $f0, $f0
/* 1BE4 */ jalr   $t9
/* 1BE8 */ add.s  $f12, $f16, $f10
/* 1BEC */ lw     $gp, 0x18($sp)
/* 1BF0 */ lui    $at, 0x3F80
/* 1BF4 */ mtc1   $at, $f14
/* 1BF8 */ lw     $at, GOT_ro($gp)
/* 1BFC */ lw     $ra, 0x1C($sp)
/* 1C00 */ lwc1   $f18, %lo(ro_E0)($at)
/* 1C04 */ mul.s  $f2, $f0, $f18
/* 1C08 */ c.lt.s $f14, $f2
/* 1C0C */ mov.s  $f12, $f2
/* 1C10 */ bc1fl  .L1C20
/* 1C14 */ mov.s  $f0, $f12
/* 1C18 */ mov.s  $f12, $f14
/* 1C1C */ mov.s  $f0, $f12
.L1C20:
/* 1C20 */ jr     $ra
/* 1C24 */ addiu  $sp, $sp, 0x20

# field 0x3F1; map control compares it with 1 at the end of the race
# export 17
glabel CRSnow_getRacePlace
/* 1C28 */ lw     $v1, 0xB8($a0)
/* 1C2C */ lb     $v0, 0x3F1($v1)
/* 1C30 */ jr     $ra
/* 1C34 */ nop

# puts the bike on the start point of its track and resets it
# export 18
glabel CRSnow_placeOnTrackStart
/* 1C38 */ lui    $gp, 0x0
/* 1C3C */ ori    $gp, $gp, 0x0
/* 1C40 */ nop
/* 1C44 */ addiu  $sp, $sp, -0x40
/* 1C48 */ sw     $s0, 0x20($sp)
/* 1C4C */ or     $s0, $a0, $zero
/* 1C50 */ sw     $ra, 0x2C($sp)
/* 1C54 */ sw     $gp, 0x28($sp)
/* 1C58 */ sw     $s1, 0x24($sp)
/* 1C5C */ lh     $v0, 0x46($s0)
/* 1C60 */ addiu  $at, $zero, 0x38D
/* 1C64 */ lw     $t0, 0x4C($s0)
/* 1C68 */ beq    $v0, $at, .L1C84
/* 1C6C */ lw     $s1, 0xB8($s0)
/* 1C70 */ addiu  $at, $zero, 0x38E
/* 1C74 */ beq    $v0, $at, .L1CA8
/* 1C78 */ addiu  $at, $zero, 0x4D4
/* 1C7C */ beql   $v0, $at, .L1CD0
/* 1C80 */ lbu    $t5, 0x1C($t0)
.L1C84:
/* 1C84 */ lbu    $t6, 0x1C($t0)
/* 1C88 */ lw     $t8, GOT_data($gp)
/* 1C8C */ sll    $t7, $t6, 2
/* 1C90 */ subu   $t7, $t7, $t6
/* 1C94 */ sll    $t7, $t7, 2
/* 1C98 */ addiu  $t8, $t8, %lo(data_C)
/* 1C9C */ addu   $t9, $t7, $t8
/* 1CA0 */ b      .L1CEC
/* 1CA4 */ lw     $a0, 0x0($t9)
.L1CA8:
/* 1CA8 */ lbu    $t1, 0x1C($t0)
/* 1CAC */ lw     $t3, GOT_data($gp)
/* 1CB0 */ sll    $t2, $t1, 2
/* 1CB4 */ subu   $t2, $t2, $t1
/* 1CB8 */ sll    $t2, $t2, 2
/* 1CBC */ addiu  $t3, $t3, %lo(data_C)
/* 1CC0 */ addu   $t4, $t2, $t3
/* 1CC4 */ b      .L1CEC
/* 1CC8 */ lw     $a0, 0x4($t4)
/* 1CCC */ lbu    $t5, 0x1C($t0)
.L1CD0:
/* 1CD0 */ lw     $t7, GOT_data($gp)
/* 1CD4 */ sll    $t6, $t5, 2
/* 1CD8 */ subu   $t6, $t6, $t5
/* 1CDC */ sll    $t6, $t6, 2
/* 1CE0 */ addiu  $t7, $t7, %lo(data_C)
/* 1CE4 */ addu   $t8, $t6, $t7
/* 1CE8 */ lw     $a0, 0x8($t8)
.L1CEC:
/* 1CEC */ lw     $t9, GOT_trackFindRecord($gp)
/* 1CF0 */ or     $a1, $zero, $zero
/* 1CF4 */ or     $a2, $zero, $zero
/* 1CF8 */ or     $a3, $zero, $zero
/* 1CFC */ sw     $zero, 0x10($sp)
/* 1D00 */ jalr   $t9
/* 1D04 */ sw     $t0, 0x30($sp)
/* 1D08 */ lw     $gp, 0x28($sp)
/* 1D0C */ beqz   $v0, .L1DA4
/* 1D10 */ lw     $t0, 0x30($sp)
/* 1D14 */ lwc1   $f4, 0x8($v0)
/* 1D18 */ or     $a0, $s0, $zero
/* 1D1C */ or     $a1, $s1, $zero
/* 1D20 */ swc1   $f4, 0xC($s0)
/* 1D24 */ lwc1   $f6, 0xC($v0)
/* 1D28 */ swc1   $f6, 0x10($s0)
/* 1D2C */ lwc1   $f8, 0x10($v0)
/* 1D30 */ swc1   $f8, 0x14($s0)
/* 1D34 */ lbu    $t9, 0x29($v0)
/* 1D38 */ sll    $t1, $t9, 8
/* 1D3C */ lw     $t9, GOT_text($gp)
/* 1D40 */ sh     $t1, 0x0($s0)
/* 1D44 */ sw     $t0, 0x30($sp)
/* 1D48 */ addiu  $t9, $t9, %lo(CRSnow_resetCollision)
/* 1D4C */ jalr   $t9
/* 1D50 */ nop
/* 1D54 */ lw     $gp, 0x28($sp)
/* 1D58 */ lw     $t0, 0x30($sp)
/* 1D5C */ or     $a0, $s0, $zero
/* 1D60 */ lw     $t2, GOT_gDLL_race($gp)
/* 1D64 */ addiu  $a1, $s1, 0x18
/* 1D68 */ lbu    $a2, 0x1C($t0)
/* 1D6C */ lw     $t2, 0x0($t2)
/* 1D70 */ lw     $t3, 0x0($t2)
/* 1D74 */ lw     $t9, 0x10($t3)  # gDLL_race[3]
/* 1D78 */ jalr   $t9
/* 1D7C */ nop
/* 1D80 */ lwc1   $f10, 0xC($s0)
/* 1D84 */ lw     $gp, 0x28($sp)
/* 1D88 */ swc1   $f10, 0xC($s1)
/* 1D8C */ lwc1   $f16, 0x10($s0)
/* 1D90 */ swc1   $f16, 0x10($s1)
/* 1D94 */ lwc1   $f18, 0x14($s0)
/* 1D98 */ swc1   $f18, 0x14($s1)
/* 1D9C */ lh     $t4, 0x0($s0)
/* 1DA0 */ sh     $t4, 0x0($s1)
.L1DA4:
/* 1DA4 */ lw     $ra, 0x2C($sp)
/* 1DA8 */ lw     $s0, 0x20($sp)
/* 1DAC */ lw     $s1, 0x24($sp)
/* 1DB0 */ jr     $ra
/* 1DB4 */ addiu  $sp, $sp, 0x40

# does nothing
# export 19
glabel CRSnow_emptyExport19
/* 1DB8 */ sw     $a0, 0x0($sp)
/* 1DBC */ sw     $a1, 0x4($sp)
/* 1DC0 */ jr     $ra
/* 1DC4 */ nop

# called by print: exhaust and snow particles by speed, wall scraping sound
glabel CRSnow_driveFx
/* 1DC8 */ lui    $gp, 0x0
/* 1DCC */ ori    $gp, $gp, 0x0
/* 1DD0 */ nop
/* 1DD4 */ addiu  $sp, $sp, -0xA8
/* 1DD8 */ sw     $s1, 0x2C($sp)
/* 1DDC */ sw     $s0, 0x28($sp)
/* 1DE0 */ mtc1   $zero, $f2
/* 1DE4 */ or     $s0, $a1, $zero
/* 1DE8 */ or     $s1, $a0, $zero
/* 1DEC */ sw     $ra, 0x34($sp)
/* 1DF0 */ sw     $gp, 0x30($sp)
/* 1DF4 */ sw     $a2, 0xB0($sp)
/* 1DF8 */ sw     $a3, 0xB4($sp)
/* 1DFC */ lw     $t7, GOT_data($gp)
/* 1E00 */ addiu  $t6, $sp, 0x4C
/* 1E04 */ mov.s  $f0, $f2
/* 1E08 */ addiu  $t7, $t7, %lo(data_10C)
/* 1E0C */ lw     $at, 0x0($t7)
/* 1E10 */ lw     $t0, 0x4($t7)
/* 1E14 */ addiu  $v1, $s0, 0x2AC
/* 1E18 */ sw     $at, 0x0($t6)
/* 1E1C */ sw     $t0, 0x4($t6)
/* 1E20 */ lw     $t0, 0xC($t7)
/* 1E24 */ lw     $at, 0x8($t7)
/* 1E28 */ addiu  $a0, $sp, 0xA0
/* 1E2C */ sw     $t0, 0xC($t6)
/* 1E30 */ sw     $at, 0x8($t6)
/* 1E34 */ lw     $t1, 0xB0($sp)
/* 1E38 */ lw     $t3, 0xB8($sp)
/* 1E3C */ lw     $t5, 0xBC($sp)
/* 1E40 */ lw     $t2, 0x0($t1)
/* 1E44 */ addiu  $a1, $zero, 0xFF
/* 1E48 */ addiu  $a2, $zero, 0xFF
/* 1E4C */ sw     $t2, 0xA0($sp)
/* 1E50 */ lw     $t4, 0x0($t3)
/* 1E54 */ addiu  $a3, $zero, 0xFF
/* 1E58 */ addiu  $t8, $zero, 0xFF
/* 1E5C */ sw     $t4, 0xA4($sp)
/* 1E60 */ lw     $t9, 0x0($t5)
/* 1E64 */ sw     $t9, 0x9C($sp)
/* 1E68 */ lwc1   $f4, 0x2C0($s0)
/* 1E6C */ c.lt.s $f4, $f2
/* 1E70 */ nop
/* 1E74 */ bc1fl  .L1E84
/* 1E78 */ swc1   $f0, 0x80($sp)
/* 1E7C */ lwc1   $f0, 0x2C0($s0)
/* 1E80 */ swc1   $f0, 0x80($sp)
.L1E84:
/* 1E84 */ lwc1   $f6, 0x14($v1)
/* 1E88 */ c.lt.s $f6, $f2
/* 1E8C */ nop
/* 1E90 */ bc1f   .L1E9C
/* 1E94 */ nop
/* 1E98 */ lwc1   $f0, 0xC($v1)
.L1E9C:
/* 1E9C */ lw     $t9, GOT_dlSetPrimColour($gp)
/* 1EA0 */ swc1   $f0, 0x78($sp)
/* 1EA4 */ sw     $t8, 0x10($sp)
/* 1EA8 */ sw     $v1, 0x3C($sp)
/* 1EAC */ jalr   $t9
/* 1EB0 */ sw     $s0, 0xAC($sp)
/* 1EB4 */ lw     $v1, 0x3C($sp)
/* 1EB8 */ lui    $at, 0xBF00
/* 1EBC */ mtc1   $at, $f8
/* 1EC0 */ lwc1   $f0, 0x14($v1)
/* 1EC4 */ lw     $gp, 0x30($sp)
/* 1EC8 */ c.lt.s $f0, $f8
/* 1ECC */ nop
/* 1ED0 */ bc1fl  .L1F20
/* 1ED4 */ lui    $at, 0xBFC0
/* 1ED8 */ lw     $s0, GOT_gDLL_partfx($gp)
/* 1EDC */ addiu  $t6, $zero, -0x1
/* 1EE0 */ sw     $t6, 0x10($sp)
/* 1EE4 */ lw     $t7, 0x0($s0)
/* 1EE8 */ sw     $zero, 0x14($sp)
/* 1EEC */ sw     $v1, 0x3C($sp)
/* 1EF0 */ lw     $t0, 0x0($t7)
/* 1EF4 */ or     $a0, $s1, $zero
/* 1EF8 */ addiu  $a1, $zero, 0x12E
/* 1EFC */ lw     $t9, 0x8($t0)  # gDLL_partfx[1]
/* 1F00 */ addiu  $a2, $sp, 0x6C
/* 1F04 */ addiu  $a3, $zero, 0x4
/* 1F08 */ jalr   $t9
/* 1F0C */ nop
/* 1F10 */ lw     $v1, 0x3C($sp)
/* 1F14 */ lw     $gp, 0x30($sp)
/* 1F18 */ lwc1   $f0, 0x14($v1)
/* 1F1C */ lui    $at, 0xBFC0
.L1F20:
/* 1F20 */ mtc1   $at, $f10
/* 1F24 */ lw     $s0, GOT_gDLL_partfx($gp)
/* 1F28 */ addiu  $t1, $zero, -0x1
/* 1F2C */ c.lt.s $f0, $f10
/* 1F30 */ nop
/* 1F34 */ bc1f   .L1F78
/* 1F38 */ nop
/* 1F3C */ lw     $t2, 0x0($s0)
/* 1F40 */ sw     $t1, 0x10($sp)
/* 1F44 */ sw     $zero, 0x14($sp)
/* 1F48 */ sw     $v1, 0x3C($sp)
/* 1F4C */ lw     $t3, 0x0($t2)
/* 1F50 */ or     $a0, $s1, $zero
/* 1F54 */ addiu  $a1, $zero, 0x12F
/* 1F58 */ lw     $t9, 0x8($t3)  # gDLL_partfx[1]
/* 1F5C */ addiu  $a2, $sp, 0x6C
/* 1F60 */ addiu  $a3, $zero, 0x4
/* 1F64 */ jalr   $t9
/* 1F68 */ nop
/* 1F6C */ lw     $v1, 0x3C($sp)
/* 1F70 */ lw     $gp, 0x30($sp)
/* 1F74 */ lwc1   $f0, 0x14($v1)
.L1F78:
/* 1F78 */ lw     $at, GOT_ro($gp)
/* 1F7C */ addiu  $t4, $zero, -0x1
/* 1F80 */ lwc1   $f16, %lo(ro_E4)($at)
/* 1F84 */ c.lt.s $f0, $f16
/* 1F88 */ nop
/* 1F8C */ bc1fl  .L1FC8
/* 1F90 */ lw     $t6, 0xAC($sp)
/* 1F94 */ lw     $t5, 0x0($s0)
/* 1F98 */ sw     $t4, 0x10($sp)
/* 1F9C */ sw     $zero, 0x14($sp)
/* 1FA0 */ lw     $t8, 0x0($t5)
/* 1FA4 */ or     $a0, $s1, $zero
/* 1FA8 */ addiu  $a1, $zero, 0x130
/* 1FAC */ lw     $t9, 0x8($t8)  # gDLL_partfx[1]
/* 1FB0 */ addiu  $a2, $sp, 0x6C
/* 1FB4 */ addiu  $a3, $zero, 0x4
/* 1FB8 */ jalr   $t9
/* 1FBC */ nop
/* 1FC0 */ lw     $gp, 0x30($sp)
/* 1FC4 */ lw     $t6, 0xAC($sp)
.L1FC8:
/* 1FC8 */ or     $v1, $zero, $zero
/* 1FCC */ lb     $t7, 0x2EF($t6)
/* 1FD0 */ blez   $t7, .L1FDC
/* 1FD4 */ nop
/* 1FD8 */ addiu  $v1, $zero, 0x2
.L1FDC:
/* 1FDC */ beql   $v1, $zero, .L2030
/* 1FE0 */ lui    $at, 0x3F80
/* 1FE4 */ lw     $t1, 0x0($s0)
.L1FE8:
/* 1FE8 */ addiu  $t0, $zero, -0x1
/* 1FEC */ sw     $t0, 0x10($sp)
/* 1FF0 */ sw     $zero, 0x14($sp)
/* 1FF4 */ sw     $v1, 0x68($sp)
/* 1FF8 */ lw     $t2, 0x0($t1)
/* 1FFC */ or     $a0, $s1, $zero
/* 2000 */ addiu  $a1, $zero, 0x131
/* 2004 */ lw     $t9, 0x8($t2)  # gDLL_partfx[1]
/* 2008 */ or     $a2, $zero, $zero
/* 200C */ addiu  $a3, $zero, 0x4
/* 2010 */ jalr   $t9
/* 2014 */ nop
/* 2018 */ lw     $v1, 0x68($sp)
/* 201C */ lw     $gp, 0x30($sp)
/* 2020 */ addiu  $v1, $v1, -0x1
/* 2024 */ bnel   $v1, $zero, .L1FE8
/* 2028 */ lw     $t1, 0x0($s0)
/* 202C */ lui    $at, 0x3F80
.L2030:
/* 2030 */ mtc1   $at, $f18
/* 2034 */ lw     $at, GOT_ro($gp)
/* 2038 */ lw     $t3, 0xAC($sp)
/* 203C */ sh     $zero, 0x6C($sp)
/* 2040 */ sh     $zero, 0x6E($sp)
/* 2044 */ sh     $zero, 0x70($sp)
/* 2048 */ swc1   $f18, 0x74($sp)
/* 204C */ lwc1   $f6, %lo(ro_E8)($at)
/* 2050 */ lwc1   $f4, 0x39C($t3)
/* 2054 */ c.lt.s $f4, $f6
/* 2058 */ nop
/* 205C */ bc1fl  .L2288
/* 2060 */ lw     $t8, 0xA0($sp)
/* 2064 */ lw     $t9, GOT_mathRnd($gp)
/* 2068 */ or     $a0, $zero, $zero
/* 206C */ addiu  $a1, $zero, 0x9B
/* 2070 */ jalr   $t9
/* 2074 */ nop
/* 2078 */ lw     $gp, 0x30($sp)
/* 207C */ lw     $t4, 0x50($sp)
/* 2080 */ or     $a0, $zero, $zero
/* 2084 */ lw     $t9, GOT_mathRnd($gp)
/* 2088 */ addu   $t5, $t4, $v0
/* 208C */ sw     $t5, 0x50($sp)
/* 2090 */ jalr   $t9
/* 2094 */ addiu  $a1, $zero, 0x9B
/* 2098 */ lw     $t8, 0x54($sp)
/* 209C */ lw     $t7, 0xAC($sp)
/* 20A0 */ mtc1   $zero, $f8
/* 20A4 */ addu   $t6, $t8, $v0
/* 20A8 */ sw     $t6, 0x54($sp)
/* 20AC */ lwc1   $f10, 0x39C($t7)
/* 20B0 */ lui    $at, 0x41A8
/* 20B4 */ mtc1   $at, $f18
/* 20B8 */ sub.s  $f16, $f8, $f10
/* 20BC */ lb     $a0, 0x3F3($t7)
/* 20C0 */ lw     $gp, 0x30($sp)
/* 20C4 */ mul.s  $f4, $f16, $f18
/* 20C8 */ andi   $t1, $a0, 0x1
/* 20CC */ andi   $t5, $a0, 0x2
/* 20D0 */ trunc.w.s $f6, $f4
/* 20D4 */ mfc1   $v1, $f6
/* 20D8 */ beqz   $t1, .L2168
/* 20DC */ nop
/* 20E0 */ lw     $s0, GOT_gDLL_amsfx($gp)
/* 20E4 */ sw     $zero, 0x10($sp)
/* 20E8 */ sw     $zero, 0x14($sp)
/* 20EC */ lw     $t2, 0x0($s0)
/* 20F0 */ sw     $zero, 0x18($sp)
/* 20F4 */ sw     $v1, 0x48($sp)
/* 20F8 */ lw     $t9, 0x0($t2)
/* 20FC */ lw     $a3, GOT_bss($gp)
/* 2100 */ or     $a0, $s1, $zero
/* 2104 */ lw     $t9, 0xC($t9)  # gDLL_amsfx[2]
/* 2108 */ addiu  $a1, $zero, 0x292
/* 210C */ andi   $a2, $v1, 0xFF
/* 2110 */ jalr   $t9
/* 2114 */ addiu  $a3, $a3, %lo(bss_28)
/* 2118 */ lw     $v1, 0x48($sp)
/* 211C */ lui    $at, 0x42FE
/* 2120 */ mtc1   $at, $f16
/* 2124 */ mtc1   $v1, $f8
/* 2128 */ lw     $t3, 0x0($s0)
/* 212C */ lui    $at, 0x3F00
/* 2130 */ cvt.s.w $f10, $f8
/* 2134 */ mtc1   $at, $f4
/* 2138 */ lw     $t4, 0x0($t3)
/* 213C */ lw     $gp, 0x30($sp)
/* 2140 */ lw     $t9, 0x18($t4)  # gDLL_amsfx[5]
/* 2144 */ div.s  $f18, $f10, $f16
/* 2148 */ lw     $a0, GOT_bss($gp)
/* 214C */ lw     $a0, %lo(bss_28)($a0)
/* 2150 */ add.s  $f6, $f18, $f4
/* 2154 */ mfc1   $a1, $f6
/* 2158 */ jalr   $t9
/* 215C */ nop
/* 2160 */ b      .L2284
/* 2164 */ lw     $gp, 0x30($sp)
.L2168:
/* 2168 */ beqz   $t5, .L21F8
/* 216C */ andi   $t1, $a0, 0x4
/* 2170 */ lw     $s0, GOT_gDLL_amsfx($gp)
/* 2174 */ sw     $zero, 0x10($sp)
/* 2178 */ sw     $zero, 0x14($sp)
/* 217C */ lw     $t8, 0x0($s0)
/* 2180 */ sw     $zero, 0x18($sp)
/* 2184 */ sw     $v1, 0x48($sp)
/* 2188 */ lw     $t6, 0x0($t8)
/* 218C */ lw     $a3, GOT_bss($gp)
/* 2190 */ or     $a0, $s1, $zero
/* 2194 */ lw     $t9, 0xC($t6)  # gDLL_amsfx[2]
/* 2198 */ addiu  $a1, $zero, 0x292
/* 219C */ andi   $a2, $v1, 0xFF
/* 21A0 */ jalr   $t9
/* 21A4 */ addiu  $a3, $a3, %lo(bss_28)
/* 21A8 */ lw     $v1, 0x48($sp)
/* 21AC */ lui    $at, 0x42FE
/* 21B0 */ mtc1   $at, $f16
/* 21B4 */ mtc1   $v1, $f8
/* 21B8 */ lw     $t0, 0x0($s0)
/* 21BC */ lui    $at, 0x3F00
/* 21C0 */ cvt.s.w $f10, $f8
/* 21C4 */ mtc1   $at, $f4
/* 21C8 */ lw     $t7, 0x0($t0)
/* 21CC */ lw     $gp, 0x30($sp)
/* 21D0 */ lw     $t9, 0x18($t7)  # gDLL_amsfx[5]
/* 21D4 */ div.s  $f18, $f10, $f16
/* 21D8 */ lw     $a0, GOT_bss($gp)
/* 21DC */ lw     $a0, %lo(bss_28)($a0)
/* 21E0 */ add.s  $f6, $f18, $f4
/* 21E4 */ mfc1   $a1, $f6
/* 21E8 */ jalr   $t9
/* 21EC */ nop
/* 21F0 */ b      .L2284
/* 21F4 */ lw     $gp, 0x30($sp)
.L21F8:
/* 21F8 */ beql   $t1, $zero, .L2288
/* 21FC */ lw     $t8, 0xA0($sp)
/* 2200 */ lw     $s0, GOT_gDLL_amsfx($gp)
/* 2204 */ sw     $zero, 0x10($sp)
/* 2208 */ sw     $zero, 0x14($sp)
/* 220C */ lw     $t2, 0x0($s0)
/* 2210 */ sw     $zero, 0x18($sp)
/* 2214 */ sw     $v1, 0x48($sp)
/* 2218 */ lw     $t3, 0x0($t2)
/* 221C */ lw     $a3, GOT_bss($gp)
/* 2220 */ or     $a0, $s1, $zero
/* 2224 */ lw     $t9, 0xC($t3)  # gDLL_amsfx[2]
/* 2228 */ addiu  $a1, $zero, 0x292
/* 222C */ andi   $a2, $v1, 0xFF
/* 2230 */ jalr   $t9
/* 2234 */ addiu  $a3, $a3, %lo(bss_28)
/* 2238 */ lw     $v1, 0x48($sp)
/* 223C */ lui    $at, 0x42FE
/* 2240 */ mtc1   $at, $f16
/* 2244 */ mtc1   $v1, $f8
/* 2248 */ lw     $t4, 0x0($s0)
/* 224C */ lui    $at, 0x3F00
/* 2250 */ cvt.s.w $f10, $f8
/* 2254 */ mtc1   $at, $f4
/* 2258 */ lw     $t5, 0x0($t4)
/* 225C */ lw     $gp, 0x30($sp)
/* 2260 */ lw     $t9, 0x18($t5)  # gDLL_amsfx[5]
/* 2264 */ div.s  $f18, $f10, $f16
/* 2268 */ lw     $a0, GOT_bss($gp)
/* 226C */ lw     $a0, %lo(bss_28)($a0)
/* 2270 */ add.s  $f6, $f18, $f4
/* 2274 */ mfc1   $a1, $f6
/* 2278 */ jalr   $t9
/* 227C */ nop
/* 2280 */ lw     $gp, 0x30($sp)
.L2284:
/* 2284 */ lw     $t8, 0xA0($sp)
.L2288:
/* 2288 */ lw     $t6, 0xB0($sp)
/* 228C */ sw     $t8, 0x0($t6)
/* 2290 */ lw     $t7, 0xB8($sp)
/* 2294 */ lw     $t0, 0xA4($sp)
/* 2298 */ sw     $t0, 0x0($t7)
/* 229C */ lw     $t2, 0xBC($sp)
/* 22A0 */ lw     $t1, 0x9C($sp)
/* 22A4 */ sw     $t1, 0x0($t2)
/* 22A8 */ lw     $ra, 0x34($sp)
/* 22AC */ lw     $s0, 0x28($sp)
/* 22B0 */ lw     $s1, 0x2C($sp)
/* 22B4 */ jr     $ra
/* 22B8 */ addiu  $sp, $sp, 0xA8

# same code as IMSnow_initDriveValues: sets mass 90, gravity -11, friction and drag values used by the movement step
glabel CRSnow_initDriveValues
/* 22BC */ lui    $gp, 0x0
/* 22C0 */ ori    $gp, $gp, 0x0
/* 22C4 */ nop
/* 22C8 */ lui    $at, 0x42B4
/* 22CC */ lw     $v0, GOT_bss($gp)
/* 22D0 */ mtc1   $at, $f2
/* 22D4 */ lui    $at, 0x3F80
/* 22D8 */ mtc1   $at, $f12
/* 22DC */ mtc1   $zero, $f14
/* 22E0 */ sw     $a0, 0x0($sp)
/* 22E4 */ addiu  $v0, $v0, %lo(bss_10)
/* 22E8 */ div.s  $f0, $f12, $f2
/* 22EC */ lui    $at, 0xC130
/* 22F0 */ mtc1   $at, $f4
/* 22F4 */ lw     $at, GOT_ro($gp)
/* 22F8 */ swc1   $f2, 0x1C($a1)
/* 22FC */ swc1   $f4, 0x28($a1)
/* 2300 */ swc1   $f0, 0x20($a1)
/* 2304 */ lwc1   $f6, %lo(ro_EC)($at)
/* 2308 */ lui    $at, 0x4150
/* 230C */ mtc1   $at, $f8
/* 2310 */ lw     $at, GOT_ro($gp)
/* 2314 */ swc1   $f6, 0x2C($a1)
/* 2318 */ swc1   $f8, 0x30($a1)
/* 231C */ lwc1   $f10, %lo(ro_F0)($at)
/* 2320 */ mul.s  $f16, $f0, $f10
/* 2324 */ swc1   $f16, 0x18($a1)
/* 2328 */ swc1   $f14, 0xC($v0)
/* 232C */ swc1   $f14, 0x10($v0)
/* 2330 */ swc1   $f14, 0x14($v0)
/* 2334 */ swc1   $f12, 0x8($v0)
/* 2338 */ jr     $ra
/* 233C */ nop

# player bike: acceleration, drag, slope and wall handling of one step
glabel CRSnow_movePlayerBike
/* 2340 */ lui    $gp, 0x0
/* 2344 */ ori    $gp, $gp, 0x0
/* 2348 */ nop
/* 234C */ addiu  $sp, $sp, -0x170
/* 2350 */ sw     $s1, 0x2C($sp)
/* 2354 */ sw     $s0, 0x28($sp)
/* 2358 */ or     $s0, $a2, $zero
/* 235C */ or     $s1, $a1, $zero
/* 2360 */ sw     $ra, 0x34($sp)
/* 2364 */ sw     $gp, 0x30($sp)
/* 2368 */ sw     $a0, 0x170($sp)
/* 236C */ sw     $a3, 0x17C($sp)
/* 2370 */ lb     $t6, 0x3EC($s1)
/* 2374 */ beql   $t6, $zero, .L23CC
/* 2378 */ lwc1   $f2, 0x3CC($s1)
/* 237C */ lwc1   $f4, 0xC($s0)
/* 2380 */ lwc1   $f6, 0x384($s1)
/* 2384 */ lwc1   $f10, 0x10($s0)
/* 2388 */ mul.s  $f8, $f4, $f6
/* 238C */ swc1   $f8, 0xC($s0)
/* 2390 */ lwc1   $f4, 0x384($s1)
/* 2394 */ lwc1   $f8, 0x14($s0)
/* 2398 */ mul.s  $f6, $f10, $f4
/* 239C */ swc1   $f6, 0x10($s0)
/* 23A0 */ lwc1   $f10, 0x384($s1)
/* 23A4 */ mul.s  $f4, $f8, $f10
/* 23A8 */ swc1   $f4, 0x14($s0)
/* 23AC */ lb     $t7, 0x3EC($s1)
/* 23B0 */ addiu  $t8, $t7, -0x1
/* 23B4 */ sb     $t8, 0x3EC($s1)
/* 23B8 */ lb     $t9, 0x3EC($s1)
/* 23BC */ bgezl  $t9, .L23CC
/* 23C0 */ lwc1   $f2, 0x3CC($s1)
/* 23C4 */ sb     $zero, 0x3EC($s1)
/* 23C8 */ lwc1   $f2, 0x3CC($s1)
.L23CC:
/* 23CC */ lwc1   $f14, 0xC($s0)
/* 23D0 */ neg.s  $f0, $f2
/* 23D4 */ c.lt.s $f14, $f0
/* 23D8 */ nop
/* 23DC */ bc1fl  .L23F0
/* 23E0 */ c.lt.s $f2, $f14
/* 23E4 */ b      .L240C
/* 23E8 */ swc1   $f0, 0xC($s0)
/* 23EC */ c.lt.s $f2, $f14
.L23F0:
/* 23F0 */ nop
/* 23F4 */ bc1fl  .L2408
/* 23F8 */ mov.s  $f0, $f14
/* 23FC */ b      .L2408
/* 2400 */ mov.s  $f0, $f2
/* 2404 */ mov.s  $f0, $f14
.L2408:
/* 2408 */ swc1   $f0, 0xC($s0)
.L240C:
/* 240C */ lwc1   $f12, 0x3D0($s1)
/* 2410 */ lwc1   $f2, 0x10($s0)
/* 2414 */ neg.s  $f0, $f12
/* 2418 */ c.lt.s $f2, $f0
/* 241C */ nop
/* 2420 */ bc1fl  .L2434
/* 2424 */ c.lt.s $f12, $f2
/* 2428 */ b      .L2450
/* 242C */ swc1   $f0, 0x10($s0)
/* 2430 */ c.lt.s $f12, $f2
.L2434:
/* 2434 */ nop
/* 2438 */ bc1fl  .L244C
/* 243C */ mov.s  $f0, $f2
/* 2440 */ b      .L244C
/* 2444 */ mov.s  $f0, $f12
/* 2448 */ mov.s  $f0, $f2
.L244C:
/* 244C */ swc1   $f0, 0x10($s0)
.L2450:
/* 2450 */ lwc1   $f12, 0x3D4($s1)
/* 2454 */ lwc1   $f2, 0x14($s0)
/* 2458 */ neg.s  $f0, $f12
/* 245C */ c.lt.s $f2, $f0
/* 2460 */ nop
/* 2464 */ bc1fl  .L2478
/* 2468 */ c.lt.s $f12, $f2
/* 246C */ b      .L2494
/* 2470 */ swc1   $f0, 0x14($s0)
/* 2474 */ c.lt.s $f12, $f2
.L2478:
/* 2478 */ nop
/* 247C */ bc1fl  .L2490
/* 2480 */ mov.s  $f0, $f2
/* 2484 */ b      .L2490
/* 2488 */ mov.s  $f0, $f12
/* 248C */ mov.s  $f0, $f2
.L2490:
/* 2490 */ swc1   $f0, 0x14($s0)
.L2494:
/* 2494 */ lw     $a1, GOT_bss($gp)
/* 2498 */ lh     $t2, 0x3E0($s1)
/* 249C */ addiu  $a0, $sp, 0x130
/* 24A0 */ addiu  $a1, $a1, %lo(bss_10)
/* 24A4 */ sh     $t2, 0x0($a1)
/* 24A8 */ lh     $t3, 0x3E2($s1)
/* 24AC */ sh     $t3, 0x2($a1)
/* 24B0 */ lh     $t4, 0x3E4($s1)
/* 24B4 */ sh     $t4, 0x4($a1)
/* 24B8 */ lw     $t9, GOT_mtxfFromTransform($gp)
/* 24BC */ jalr   $t9
/* 24C0 */ nop
/* 24C4 */ lw     $gp, 0x30($sp)
/* 24C8 */ lh     $t5, 0x3E0($s1)
/* 24CC */ addiu  $a0, $sp, 0xF0
/* 24D0 */ lw     $a1, GOT_bss($gp)
/* 24D4 */ negu   $t6, $t5
/* 24D8 */ addiu  $a1, $a1, %lo(bss_10)
/* 24DC */ sh     $t6, 0x0($a1)
/* 24E0 */ lh     $t7, 0x3E2($s1)
/* 24E4 */ negu   $t8, $t7
/* 24E8 */ sh     $t8, 0x2($a1)
/* 24EC */ lh     $t9, 0x3E4($s1)
/* 24F0 */ negu   $t2, $t9
/* 24F4 */ sh     $t2, 0x4($a1)
/* 24F8 */ lw     $t9, GOT_mtxfFromInverseTransform($gp)
/* 24FC */ jalr   $t9
/* 2500 */ nop
/* 2504 */ lbu    $t3, 0x3EF($s1)
/* 2508 */ mtc1   $zero, $f16
/* 250C */ lw     $gp, 0x30($sp)
/* 2510 */ andi   $t4, $t3, 0x4
/* 2514 */ bnez   $t4, .L25B0
/* 2518 */ addiu  $a0, $sp, 0xF0
/* 251C */ lb     $t5, 0x2EF($s1)
/* 2520 */ lui    $at, 0x4270
/* 2524 */ mtc1   $at, $f10
/* 2528 */ negu   $t6, $t5
/* 252C */ mtc1   $t6, $f6
/* 2530 */ lui    $at, 0x3F80
/* 2534 */ mtc1   $at, $f4
/* 2538 */ cvt.s.w $f8, $f6
/* 253C */ lui    $at, 0xBF80
/* 2540 */ div.s  $f0, $f8, $f10
/* 2544 */ c.lt.s $f4, $f0
/* 2548 */ nop
/* 254C */ bc1fl  .L2568
/* 2550 */ mtc1   $at, $f2
/* 2554 */ lui    $at, 0x3F80
/* 2558 */ mtc1   $at, $f0
/* 255C */ b      .L2584
/* 2560 */ lui    $at, 0x45C0
/* 2564 */ mtc1   $at, $f2
.L2568:
/* 2568 */ nop
/* 256C */ c.lt.s $f0, $f2
/* 2570 */ nop
/* 2574 */ bc1fl  .L2584
/* 2578 */ lui    $at, 0x45C0
/* 257C */ mov.s  $f0, $f2
/* 2580 */ lui    $at, 0x45C0
.L2584:
/* 2584 */ mtc1   $at, $f6
/* 2588 */ lh     $v0, 0x3E6($s1)
/* 258C */ mul.s  $f0, $f0, $f6
/* 2590 */ trunc.w.s $f8, $f0
/* 2594 */ mfc1   $t8, $f8
/* 2598 */ nop
/* 259C */ subu   $t9, $t8, $v0
/* 25A0 */ sra    $t2, $t9, 5
/* 25A4 */ addu   $t3, $v0, $t2
/* 25A8 */ b      .L25C8
/* 25AC */ sh     $t3, 0x3E6($s1)
.L25B0:
/* 25B0 */ lh     $v0, 0x3E6($s1)
/* 25B4 */ beqz   $v0, .L25C8
/* 25B8 */ negu   $t4, $v0
/* 25BC */ sra    $t5, $t4, 5
/* 25C0 */ subu   $t6, $v0, $t5
/* 25C4 */ sh     $t6, 0x3E6($s1)
.L25C8:
/* 25C8 */ lwc1   $f10, 0x28($s0)
/* 25CC */ lwc1   $f4, 0x1C($s0)
/* 25D0 */ addiu  $t9, $sp, 0x8C
/* 25D4 */ sw     $t9, 0x18($sp)
/* 25D8 */ mul.s  $f6, $f10, $f4
/* 25DC */ lw     $t9, GOT_mtxfTransformPoint($gp)
/* 25E0 */ mfc1   $a1, $f16
/* 25E4 */ mfc1   $a3, $f16
/* 25E8 */ addiu  $t7, $sp, 0x84
/* 25EC */ addiu  $t8, $sp, 0x88
/* 25F0 */ sw     $t8, 0x14($sp)
/* 25F4 */ mfc1   $a2, $f6
/* 25F8 */ jalr   $t9
/* 25FC */ sw     $t7, 0x10($sp)
/* 2600 */ lb     $v0, 0x2EF($s1)
/* 2604 */ mtc1   $zero, $f16
/* 2608 */ lw     $gp, 0x30($sp)
/* 260C */ bgez   $v0, .L2634
/* 2610 */ addiu  $a0, $sp, 0x130
/* 2614 */ mtc1   $v0, $f8
/* 2618 */ lui    $at, 0x4080
/* 261C */ mtc1   $at, $f6
/* 2620 */ cvt.s.w $f10, $f8
/* 2624 */ neg.s  $f4, $f10
/* 2628 */ mul.s  $f2, $f4, $f6
/* 262C */ b      .L2654
/* 2630 */ lwc1   $f8, 0x20($s0)
.L2634:
/* 2634 */ mtc1   $v0, $f8
/* 2638 */ lui    $at, 0x4120
/* 263C */ mtc1   $at, $f6
/* 2640 */ cvt.s.w $f10, $f8
/* 2644 */ neg.s  $f4, $f10
/* 2648 */ mul.s  $f2, $f4, $f6
/* 264C */ nop
/* 2650 */ lwc1   $f8, 0x20($s0)
.L2654:
/* 2654 */ mul.s  $f0, $f8, $f2
/* 2658 */ c.lt.s $f0, $f16
/* 265C */ nop
/* 2660 */ bc1fl  .L268C
/* 2664 */ lwc1   $f2, 0x14($s0)
/* 2668 */ lw     $at, GOT_ro($gp)
/* 266C */ lwc1   $f10, 0x14($s0)
/* 2670 */ lwc1   $f4, %lo(ro_F4)($at)
/* 2674 */ mul.s  $f6, $f0, $f4
/* 2678 */ add.s  $f8, $f10, $f6
/* 267C */ swc1   $f8, 0x14($s0)
/* 2680 */ b      .L26CC
/* 2684 */ lwc1   $f2, 0x14($s0)
/* 2688 */ lwc1   $f2, 0x14($s0)
.L268C:
/* 268C */ c.le.s $f2, $f16
/* 2690 */ nop
/* 2694 */ bc1fl  .L26D0
/* 2698 */ lwc1   $f14, 0x18($s0)
/* 269C */ lw     $at, GOT_ro($gp)
/* 26A0 */ lwc1   $f4, %lo(ro_F8)($at)
/* 26A4 */ mul.s  $f10, $f0, $f4
/* 26A8 */ add.s  $f6, $f2, $f10
/* 26AC */ swc1   $f6, 0x14($s0)
/* 26B0 */ lwc1   $f2, 0x14($s0)
/* 26B4 */ c.lt.s $f16, $f2
/* 26B8 */ nop
/* 26BC */ bc1fl  .L26D0
/* 26C0 */ lwc1   $f14, 0x18($s0)
/* 26C4 */ swc1   $f16, 0x14($s0)
/* 26C8 */ lwc1   $f2, 0x14($s0)
.L26CC:
/* 26CC */ lwc1   $f14, 0x18($s0)
.L26D0:
/* 26D0 */ lwc1   $f8, 0x84($sp)
/* 26D4 */ addiu  $v1, $s1, 0x4C
/* 26D8 */ mul.s  $f4, $f8, $f14
/* 26DC */ swc1   $f4, 0x0($s0)
/* 26E0 */ lwc1   $f10, 0x88($sp)
/* 26E4 */ mul.s  $f6, $f10, $f14
/* 26E8 */ lwc1   $f10, 0x0($s0)
/* 26EC */ swc1   $f6, 0x4($s0)
/* 26F0 */ lwc1   $f8, 0x8C($sp)
/* 26F4 */ lwc1   $f6, 0xC($s0)
/* 26F8 */ mul.s  $f4, $f8, $f14
/* 26FC */ add.s  $f8, $f10, $f6
/* 2700 */ lwc1   $f10, 0x10($s0)
/* 2704 */ swc1   $f8, 0xC($s0)
/* 2708 */ swc1   $f4, 0x8($s0)
/* 270C */ lwc1   $f4, 0x4($s0)
/* 2710 */ lwc1   $f8, 0x8($s0)
/* 2714 */ add.s  $f6, $f4, $f10
/* 2718 */ add.s  $f4, $f8, $f2
/* 271C */ swc1   $f6, 0x10($s0)
/* 2720 */ swc1   $f4, 0x14($s0)
/* 2724 */ lb     $t2, 0x25D($v1)
/* 2728 */ beql   $t2, $zero, .L28A4
/* 272C */ lb     $t3, 0x3F2($s1)
/* 2730 */ lwc1   $f2, 0x14($s0)
/* 2734 */ lwc1   $f10, 0x2C($s0)
/* 2738 */ lwc1   $f6, 0x88($sp)
/* 273C */ c.lt.s $f2, $f16
/* 2740 */ mul.s  $f0, $f10, $f6
/* 2744 */ bc1fl  .L2768
/* 2748 */ c.lt.s $f16, $f0
/* 274C */ c.lt.s $f0, $f16
/* 2750 */ nop
/* 2754 */ bc1f   .L2778
/* 2758 */ nop
/* 275C */ b      .L2778
/* 2760 */ neg.s  $f0, $f0
/* 2764 */ c.lt.s $f16, $f0
.L2768:
/* 2768 */ nop
/* 276C */ bc1f   .L2778
/* 2770 */ nop
/* 2774 */ neg.s  $f0, $f0
.L2778:
/* 2778 */ mul.s  $f0, $f0, $f14
/* 277C */ c.lt.s $f2, $f16
/* 2780 */ nop
/* 2784 */ bc1f   .L27AC
/* 2788 */ add.s  $f12, $f2, $f0
/* 278C */ c.lt.s $f16, $f12
/* 2790 */ nop
/* 2794 */ bc1f   .L27A4
/* 2798 */ nop
/* 279C */ b      .L27C8
/* 27A0 */ swc1   $f16, 0x14($s0)
.L27A4:
/* 27A4 */ b      .L27C8
/* 27A8 */ swc1   $f12, 0x14($s0)
.L27AC:
/* 27AC */ c.lt.s $f12, $f16
/* 27B0 */ nop
/* 27B4 */ bc1fl  .L27C8
/* 27B8 */ swc1   $f12, 0x14($s0)
/* 27BC */ b      .L27C8
/* 27C0 */ swc1   $f16, 0x14($s0)
/* 27C4 */ swc1   $f12, 0x14($s0)
.L27C8:
/* 27C8 */ lwc1   $f2, 0x14($s0)
/* 27CC */ lwc1   $f4, 0x88($sp)
/* 27D0 */ c.lt.s $f2, $f16
/* 27D4 */ nop
/* 27D8 */ bc1fl  .L27EC
/* 27DC */ mov.s  $f12, $f2
/* 27E0 */ b      .L27EC
/* 27E4 */ neg.s  $f12, $f2
/* 27E8 */ mov.s  $f12, $f2
.L27EC:
/* 27EC */ lwc1   $f8, 0x2C($s0)
/* 27F0 */ lui    $at, 0x4080
/* 27F4 */ mtc1   $at, $f6
/* 27F8 */ mul.s  $f10, $f8, $f4
/* 27FC */ lwc1   $f14, 0xC($s0)
/* 2800 */ mul.s  $f8, $f12, $f12
/* 2804 */ c.lt.s $f14, $f16
/* 2808 */ add.s  $f4, $f6, $f8
/* 280C */ mul.s  $f0, $f10, $f4
/* 2810 */ bc1fl  .L2834
/* 2814 */ c.lt.s $f16, $f0
/* 2818 */ c.lt.s $f0, $f16
/* 281C */ nop
/* 2820 */ bc1fl  .L2848
/* 2824 */ lwc1   $f6, 0x18($s0)
/* 2828 */ b      .L2844
/* 282C */ neg.s  $f0, $f0
/* 2830 */ c.lt.s $f16, $f0
.L2834:
/* 2834 */ nop
/* 2838 */ bc1fl  .L2848
/* 283C */ lwc1   $f6, 0x18($s0)
/* 2840 */ neg.s  $f0, $f0
.L2844:
/* 2844 */ lwc1   $f6, 0x18($s0)
.L2848:
/* 2848 */ c.lt.s $f14, $f16
/* 284C */ mul.s  $f0, $f0, $f6
/* 2850 */ bc1f   .L2878
/* 2854 */ add.s  $f2, $f14, $f0
/* 2858 */ c.lt.s $f16, $f2
/* 285C */ nop
/* 2860 */ bc1f   .L2870
/* 2864 */ nop
/* 2868 */ b      .L2894
/* 286C */ swc1   $f16, 0xC($s0)
.L2870:
/* 2870 */ b      .L2894
/* 2874 */ swc1   $f2, 0xC($s0)
.L2878:
/* 2878 */ c.lt.s $f2, $f16
/* 287C */ nop
/* 2880 */ bc1fl  .L2894
/* 2884 */ swc1   $f2, 0xC($s0)
/* 2888 */ b      .L2894
/* 288C */ swc1   $f16, 0xC($s0)
/* 2890 */ swc1   $f2, 0xC($s0)
.L2894:
/* 2894 */ sb     $zero, 0x3F2($s1)
/* 2898 */ b      .L28C4
/* 289C */ sh     $zero, 0x3E6($s1)
/* 28A0 */ lb     $t3, 0x3F2($s1)
.L28A4:
/* 28A4 */ addiu  $t6, $zero, 0x64
/* 28A8 */ addiu  $t4, $t3, 0x1
/* 28AC */ sb     $t4, 0x3F2($s1)
/* 28B0 */ lb     $t5, 0x3F2($s1)
/* 28B4 */ slti   $at, $t5, 0x65
/* 28B8 */ bnel   $at, $zero, .L28C8
/* 28BC */ lwc1   $f2, 0x14($s0)
/* 28C0 */ sb     $t6, 0x3F2($s1)
.L28C4:
/* 28C4 */ lwc1   $f2, 0x14($s0)
.L28C8:
/* 28C8 */ lwc1   $f8, 0x30($s0)
/* 28CC */ mul.s  $f12, $f2, $f2
/* 28D0 */ c.lt.s $f16, $f2
/* 28D4 */ mul.s  $f0, $f8, $f12
/* 28D8 */ bc1fl  .L28E8
/* 28DC */ lwc1   $f10, 0x18($s0)
/* 28E0 */ neg.s  $f0, $f0
/* 28E4 */ lwc1   $f10, 0x18($s0)
.L28E8:
/* 28E8 */ c.lt.s $f2, $f16
/* 28EC */ mul.s  $f0, $f0, $f10
/* 28F0 */ bc1f   .L2918
/* 28F4 */ add.s  $f12, $f2, $f0
/* 28F8 */ c.lt.s $f16, $f12
/* 28FC */ nop
/* 2900 */ bc1f   .L2910
/* 2904 */ nop
/* 2908 */ b      .L2934
/* 290C */ swc1   $f16, 0x14($s0)
.L2910:
/* 2910 */ b      .L2934
/* 2914 */ swc1   $f12, 0x14($s0)
.L2918:
/* 2918 */ c.lt.s $f12, $f16
/* 291C */ nop
/* 2920 */ bc1fl  .L2934
/* 2924 */ swc1   $f12, 0x14($s0)
/* 2928 */ b      .L2934
/* 292C */ swc1   $f16, 0x14($s0)
/* 2930 */ swc1   $f12, 0x14($s0)
.L2934:
/* 2934 */ lw     $v0, 0x170($sp)
/* 2938 */ lw     $a1, 0xC($s0)
/* 293C */ lw     $a2, 0x10($s0)
/* 2940 */ lw     $a3, 0x14($s0)
/* 2944 */ addiu  $t9, $v0, 0x2C
/* 2948 */ sw     $t9, 0x18($sp)
/* 294C */ lw     $t9, GOT_mtxfTransformPoint($gp)
/* 2950 */ addiu  $t7, $v0, 0x24
/* 2954 */ addiu  $t8, $v0, 0x28
/* 2958 */ sw     $t8, 0x14($sp)
/* 295C */ sw     $t7, 0x10($sp)
/* 2960 */ jalr   $t9
/* 2964 */ sw     $v1, 0x44($sp)
/* 2968 */ lw     $gp, 0x30($sp)
/* 296C */ lw     $a0, 0x170($sp)
/* 2970 */ lw     $at, GOT_ro($gp)
/* 2974 */ lwc1   $f4, 0x24($a0)
/* 2978 */ lwc1   $f8, 0x28($a0)
/* 297C */ lwc1   $f0, %lo(ro_FC)($at)
/* 2980 */ mul.s  $f6, $f4, $f0
/* 2984 */ lwc1   $f4, 0x2C($a0)
/* 2988 */ mul.s  $f10, $f8, $f0
/* 298C */ swc1   $f6, 0x24($a0)
/* 2990 */ mul.s  $f6, $f4, $f0
/* 2994 */ lw     $a1, 0x24($a0)
/* 2998 */ swc1   $f10, 0x28($a0)
/* 299C */ lw     $a2, 0x28($a0)
/* 29A0 */ swc1   $f6, 0x2C($a0)
/* 29A4 */ lw     $t9, GOT_objMove($gp)
/* 29A8 */ lw     $a3, 0x2C($a0)
/* 29AC */ jalr   $t9
/* 29B0 */ nop
/* 29B4 */ lw     $t3, 0x180($sp)
/* 29B8 */ lw     $gp, 0x30($sp)
/* 29BC */ lw     $t2, 0x44($sp)
/* 29C0 */ beqz   $t3, .L2DEC
/* 29C4 */ lui    $at, 0x3F80
/* 29C8 */ mtc1   $at, $f8
/* 29CC */ lwc1   $f10, 0x17C($sp)
/* 29D0 */ lw     $t9, GOT_text($gp)
/* 29D4 */ lw     $a0, 0x170($sp)
/* 29D8 */ div.s  $f4, $f8, $f10
/* 29DC */ addiu  $t9, $t9, %lo(CRSnow_collideWalls)
/* 29E0 */ or     $a1, $s1, $zero
/* 29E4 */ or     $a2, $t2, $zero
/* 29E8 */ jalr   $t9
/* 29EC */ swc1   $f4, 0x94($sp)
/* 29F0 */ lw     $gp, 0x30($sp)
/* 29F4 */ lw     $a0, 0x170($sp)
/* 29F8 */ lw     $a1, 0x44($sp)
/* 29FC */ lw     $t4, GOT_gDLL_objcollide($gp)
/* 2A00 */ lw     $a2, GOT_D_8008C958($gp)
/* 2A04 */ lw     $t4, 0x0($t4)
/* 2A08 */ lw     $a2, 0x0($a2)
/* 2A0C */ lw     $t5, 0x0($t4)
/* 2A10 */ lw     $t9, 0x10($t5)  # gDLL_objcollide[3]
/* 2A14 */ jalr   $t9
/* 2A18 */ nop
/* 2A1C */ lw     $gp, 0x30($sp)
/* 2A20 */ lw     $a0, 0x170($sp)
/* 2A24 */ lw     $a1, 0x44($sp)
/* 2A28 */ lw     $t6, GOT_gDLL_objcollide($gp)
/* 2A2C */ lw     $t6, 0x0($t6)
/* 2A30 */ lw     $t7, 0x0($t6)
/* 2A34 */ lw     $t9, 0x14($t7)  # gDLL_objcollide[4]
/* 2A38 */ jalr   $t9
/* 2A3C */ nop
/* 2A40 */ lw     $gp, 0x30($sp)
/* 2A44 */ lw     $a0, 0x170($sp)
/* 2A48 */ lw     $a1, 0x44($sp)
/* 2A4C */ lw     $t8, GOT_gDLL_objcollide($gp)
/* 2A50 */ lw     $a2, 0x17C($sp)
/* 2A54 */ lw     $t8, 0x0($t8)
/* 2A58 */ lw     $t3, 0x0($t8)
/* 2A5C */ lw     $t9, 0x18($t3)  # gDLL_objcollide[5]
/* 2A60 */ jalr   $t9
/* 2A64 */ nop
/* 2A68 */ lw     $v0, 0x170($sp)
/* 2A6C */ lwc1   $f12, 0x94($sp)
/* 2A70 */ lw     $gp, 0x30($sp)
/* 2A74 */ lwc1   $f6, 0xC($v0)
/* 2A78 */ lwc1   $f8, 0x80($v0)
/* 2A7C */ lwc1   $f4, 0x10($v0)
/* 2A80 */ lw     $at, GOT_ro($gp)
/* 2A84 */ sub.s  $f10, $f6, $f8
/* 2A88 */ lwc1   $f6, 0x84($v0)
/* 2A8C */ lwc1   $f2, %lo(ro_100)($at)
/* 2A90 */ addiu  $t2, $s0, 0xC
/* 2A94 */ sub.s  $f8, $f4, $f6
/* 2A98 */ mul.s  $f0, $f10, $f12
/* 2A9C */ lwc1   $f6, 0x88($v0)
/* 2AA0 */ lwc1   $f4, 0x14($v0)
/* 2AA4 */ mul.s  $f10, $f8, $f12
/* 2AA8 */ addiu  $t4, $s0, 0x10
/* 2AAC */ sub.s  $f8, $f4, $f6
/* 2AB0 */ addiu  $t5, $s0, 0x14
/* 2AB4 */ swc1   $f0, 0x24($v0)
/* 2AB8 */ addiu  $a0, $sp, 0xF0
/* 2ABC */ swc1   $f10, 0x28($v0)
/* 2AC0 */ mul.s  $f10, $f8, $f12
/* 2AC4 */ nop
/* 2AC8 */ mul.s  $f4, $f0, $f2
/* 2ACC */ swc1   $f10, 0x2C($v0)
/* 2AD0 */ lw     $t9, GOT_mtxfTransformPoint($gp)
/* 2AD4 */ swc1   $f4, 0x60($sp)
/* 2AD8 */ lwc1   $f6, 0x28($v0)
/* 2ADC */ lw     $a1, 0x60($sp)
/* 2AE0 */ mul.s  $f8, $f6, $f2
/* 2AE4 */ swc1   $f8, 0x64($sp)
/* 2AE8 */ lwc1   $f10, 0x2C($v0)
/* 2AEC */ sw     $t5, 0x18($sp)
/* 2AF0 */ sw     $t4, 0x14($sp)
/* 2AF4 */ mul.s  $f4, $f10, $f2
/* 2AF8 */ sw     $t2, 0x10($sp)
/* 2AFC */ lw     $a2, 0x64($sp)
/* 2B00 */ swc1   $f4, 0x68($sp)
/* 2B04 */ jalr   $t9
/* 2B08 */ lw     $a3, 0x68($sp)
/* 2B0C */ mtc1   $zero, $f16
/* 2B10 */ lui    $at, 0x3F80
/* 2B14 */ mtc1   $at, $f18
/* 2B18 */ lw     $t0, 0x44($sp)
/* 2B1C */ swc1   $f16, 0x6C($sp)
/* 2B20 */ swc1   $f16, 0x74($sp)
/* 2B24 */ swc1   $f18, 0x70($sp)
/* 2B28 */ lb     $t6, 0x25C($t0)
/* 2B2C */ lw     $gp, 0x30($sp)
/* 2B30 */ or     $a0, $zero, $zero
/* 2B34 */ andi   $t7, $t6, 0xF
/* 2B38 */ beqz   $t7, .L2B50
/* 2B3C */ or     $v1, $zero, $zero
/* 2B40 */ lbu    $t8, 0x3EF($s1)
/* 2B44 */ ori    $t3, $t8, 0x4
/* 2B48 */ b      .L2B5C
/* 2B4C */ sb     $t3, 0x3EF($s1)
.L2B50:
/* 2B50 */ lbu    $t9, 0x3EF($s1)
/* 2B54 */ andi   $t2, $t9, 0xFFFB
/* 2B58 */ sb     $t2, 0x3EF($s1)
.L2B5C:
/* 2B5C */ addiu  $a1, $zero, 0x4
/* 2B60 */ lb     $t4, 0x25C($t0)
.L2B64:
/* 2B64 */ addiu  $t5, $zero, 0x1
/* 2B68 */ sllv   $t6, $t5, $v1
/* 2B6C */ and    $t7, $t4, $t6
/* 2B70 */ beqz   $t7, .L2BB0
/* 2B74 */ sll    $t8, $v1, 4
/* 2B78 */ addu   $v0, $t0, $t8
/* 2B7C */ lwc1   $f6, 0x68($v0)
/* 2B80 */ lwc1   $f8, 0x6C($sp)
/* 2B84 */ addiu  $a0, $a0, 0x1
/* 2B88 */ add.s  $f10, $f6, $f8
/* 2B8C */ lwc1   $f6, 0x70($sp)
/* 2B90 */ swc1   $f10, 0x6C($sp)
/* 2B94 */ lwc1   $f4, 0x6C($v0)
/* 2B98 */ add.s  $f8, $f4, $f6
/* 2B9C */ lwc1   $f4, 0x74($sp)
/* 2BA0 */ swc1   $f8, 0x70($sp)
/* 2BA4 */ lwc1   $f10, 0x70($v0)
/* 2BA8 */ add.s  $f6, $f10, $f4
/* 2BAC */ swc1   $f6, 0x74($sp)
.L2BB0:
/* 2BB0 */ addiu  $v1, $v1, 0x1
/* 2BB4 */ bnel   $v1, $a1, .L2B64
/* 2BB8 */ lb     $t4, 0x25C($t0)
/* 2BBC */ lui    $at, 0x3E80
/* 2BC0 */ mtc1   $at, $f0
/* 2BC4 */ lwc1   $f14, 0x6C($sp)
/* 2BC8 */ lwc1   $f12, 0x70($sp)
/* 2BCC */ lwc1   $f2, 0x74($sp)
/* 2BD0 */ mul.s  $f14, $f14, $f0
/* 2BD4 */ nop
/* 2BD8 */ mul.s  $f12, $f12, $f0
/* 2BDC */ nop
/* 2BE0 */ mul.s  $f2, $f2, $f0
/* 2BE4 */ beqz   $a0, .L2C20
/* 2BE8 */ nop
/* 2BEC */ mtc1   $a0, $f8
/* 2BF0 */ nop
/* 2BF4 */ cvt.s.w $f10, $f8
/* 2BF8 */ div.s  $f0, $f18, $f10
/* 2BFC */ mul.s  $f14, $f14, $f0
/* 2C00 */ nop
/* 2C04 */ mul.s  $f12, $f12, $f0
/* 2C08 */ nop
/* 2C0C */ mul.s  $f2, $f2, $f0
/* 2C10 */ swc1   $f14, 0x6C($sp)
/* 2C14 */ swc1   $f12, 0x70($sp)
/* 2C18 */ b      .L2C2C
/* 2C1C */ swc1   $f2, 0x74($sp)
.L2C20:
/* 2C20 */ swc1   $f18, 0x70($sp)
/* 2C24 */ swc1   $f16, 0x74($sp)
/* 2C28 */ swc1   $f16, 0x6C($sp)
.L2C2C:
/* 2C2C */ lw     $a1, GOT_bss($gp)
/* 2C30 */ lh     $t3, 0x3E0($s1)
/* 2C34 */ addiu  $s0, $sp, 0xB0
/* 2C38 */ addiu  $a1, $a1, %lo(bss_10)
/* 2C3C */ negu   $t9, $t3
/* 2C40 */ sh     $t9, 0x0($a1)
/* 2C44 */ sh     $zero, 0x2($a1)
/* 2C48 */ sh     $zero, 0x4($a1)
/* 2C4C */ lw     $t9, GOT_mtxfFromInverseTransform($gp)
/* 2C50 */ or     $a0, $s0, $zero
/* 2C54 */ jalr   $t9
/* 2C58 */ nop
/* 2C5C */ lw     $gp, 0x30($sp)
/* 2C60 */ lwc1   $f14, 0x6C($sp)
/* 2C64 */ addiu  $t2, $sp, 0x6C
/* 2C68 */ lw     $t9, GOT_mtxfTransformPoint($gp)
/* 2C6C */ addiu  $t5, $sp, 0x70
/* 2C70 */ addiu  $t4, $sp, 0x74
/* 2C74 */ mfc1   $a1, $f14
/* 2C78 */ sw     $t4, 0x18($sp)
/* 2C7C */ sw     $t5, 0x14($sp)
/* 2C80 */ sw     $t2, 0x10($sp)
/* 2C84 */ or     $a0, $s0, $zero
/* 2C88 */ lw     $a2, 0x70($sp)
/* 2C8C */ jalr   $t9
/* 2C90 */ lw     $a3, 0x74($sp)
/* 2C94 */ lw     $gp, 0x30($sp)
/* 2C98 */ lwc1   $f12, 0x70($sp)
/* 2C9C */ lwc1   $f14, 0x74($sp)
/* 2CA0 */ lw     $t9, GOT_arctan2f($gp)
/* 2CA4 */ jalr   $t9
/* 2CA8 */ nop
/* 2CAC */ lw     $gp, 0x30($sp)
/* 2CB0 */ addiu  $s0, $zero, 0x4000
/* 2CB4 */ subu   $v1, $s0, $v0
/* 2CB8 */ lw     $t9, GOT_arctan2f($gp)
/* 2CBC */ lwc1   $f14, 0x6C($sp)
/* 2CC0 */ sw     $v1, 0x54($sp)
/* 2CC4 */ jalr   $t9
/* 2CC8 */ lwc1   $f12, 0x70($sp)
/* 2CCC */ lh     $a1, 0x3E2($s1)
/* 2CD0 */ lw     $v1, 0x54($sp)
/* 2CD4 */ ori    $t0, $zero, 0x8001
/* 2CD8 */ andi   $t6, $a1, 0xFFFF
/* 2CDC */ subu   $a2, $s0, $v0
/* 2CE0 */ subu   $v1, $v1, $t6
/* 2CE4 */ negu   $a2, $a2
/* 2CE8 */ slt    $at, $v1, $t0
/* 2CEC */ or     $a0, $a2, $zero
/* 2CF0 */ bnez   $at, .L2D04
/* 2CF4 */ lw     $gp, 0x30($sp)
/* 2CF8 */ lui    $at, 0xFFFF
/* 2CFC */ ori    $at, $at, 0x1
/* 2D00 */ addu   $v1, $v1, $at
.L2D04:
/* 2D04 */ slti   $at, $v1, -0x8000
/* 2D08 */ beqz   $at, .L2D18
/* 2D0C */ addiu  $t1, $zero, 0x3
/* 2D10 */ ori    $at, $zero, 0xFFFF
/* 2D14 */ addu   $v1, $v1, $at
.L2D18:
/* 2D18 */ sra    $t8, $v1, 2
/* 2D1C */ div    $zero, $t8, $t1
/* 2D20 */ lwc1   $f4, 0x17C($sp)
/* 2D24 */ mflo   $t3
/* 2D28 */ lh     $t4, 0x3E6($s1)
/* 2D2C */ trunc.w.s $f6, $f4
/* 2D30 */ mfc1   $a3, $f6
/* 2D34 */ bnez   $t1, .L2D40
/* 2D38 */ nop
/* 2D3C */ break  7
.L2D40:
/* 2D40 */ addiu  $at, $zero, -0x1
/* 2D44 */ bne    $t1, $at, .L2D58
/* 2D48 */ lui    $at, 0x8000
/* 2D4C */ bne    $t8, $at, .L2D58
/* 2D50 */ nop
/* 2D54 */ break  6
.L2D58:
/* 2D58 */ multu  $t3, $a3
/* 2D5C */ mflo   $t9
/* 2D60 */ addu   $t2, $a1, $t9
/* 2D64 */ sh     $t2, 0x3E2($s1)
/* 2D68 */ lh     $t5, 0x3E2($s1)
/* 2D6C */ lw     $t7, 0x170($sp)
/* 2D70 */ addu   $t6, $t5, $t4
/* 2D74 */ sh     $t6, 0x2($t7)
/* 2D78 */ lh     $v0, 0x3E4($s1)
/* 2D7C */ andi   $t8, $v0, 0xFFFF
/* 2D80 */ subu   $a0, $a2, $t8
/* 2D84 */ slt    $at, $a0, $t0
/* 2D88 */ bnez   $at, .L2D98
/* 2D8C */ lui    $at, 0xFFFF
/* 2D90 */ ori    $at, $at, 0x1
/* 2D94 */ addu   $a0, $a0, $at
.L2D98:
/* 2D98 */ slti   $at, $a0, -0x8000
/* 2D9C */ beql   $at, $zero, .L2DB0
/* 2DA0 */ sra    $t3, $a0, 2
/* 2DA4 */ ori    $at, $zero, 0xFFFF
/* 2DA8 */ addu   $a0, $a0, $at
/* 2DAC */ sra    $t3, $a0, 2
.L2DB0:
/* 2DB0 */ div    $zero, $t3, $t1
/* 2DB4 */ mflo   $t9
/* 2DB8 */ bnez   $t1, .L2DC4
/* 2DBC */ nop
/* 2DC0 */ break  7
.L2DC4:
/* 2DC4 */ addiu  $at, $zero, -0x1
/* 2DC8 */ bne    $t1, $at, .L2DDC
/* 2DCC */ lui    $at, 0x8000
/* 2DD0 */ bne    $t3, $at, .L2DDC
/* 2DD4 */ nop
/* 2DD8 */ break  6
.L2DDC:
/* 2DDC */ multu  $t9, $a3
/* 2DE0 */ mflo   $t2
/* 2DE4 */ addu   $t5, $v0, $t2
/* 2DE8 */ sh     $t5, 0x3E4($s1)
.L2DEC:
/* 2DEC */ lb     $t4, 0x2EF($s1)
/* 2DF0 */ lw     $at, GOT_ro($gp)
/* 2DF4 */ lb     $t6, 0x2EE($s1)
/* 2DF8 */ mtc1   $t4, $f8
/* 2DFC */ lwc1   $f4, %lo(ro_104)($at)
/* 2E00 */ lui    $at, 0x428C
/* 2E04 */ cvt.s.w $f10, $f8
/* 2E08 */ mtc1   $at, $f8
/* 2E0C */ lw     $at, GOT_ro($gp)
/* 2E10 */ lh     $t2, 0x3E0($s1)
/* 2E14 */ mul.s  $f6, $f10, $f4
/* 2E18 */ mtc1   $t6, $f4
/* 2E1C */ sub.s  $f10, $f8, $f6
/* 2E20 */ cvt.s.w $f8, $f4
/* 2E24 */ lwc1   $f4, %lo(ro_108)($at)
/* 2E28 */ mul.s  $f6, $f8, $f10
/* 2E2C */ nop
/* 2E30 */ mul.s  $f8, $f6, $f4
/* 2E34 */ trunc.w.s $f10, $f8
/* 2E38 */ mfc1   $t8, $f10
/* 2E3C */ nop
/* 2E40 */ sll    $t3, $t8, 16
/* 2E44 */ sra    $t9, $t3, 16
/* 2E48 */ subu   $t5, $t2, $t9
/* 2E4C */ sh     $t5, 0x3E0($s1)
/* 2E50 */ lw     $ra, 0x34($sp)
/* 2E54 */ lw     $s0, 0x28($sp)
/* 2E58 */ lw     $s1, 0x2C($sp)
/* 2E5C */ jr     $ra
/* 2E60 */ addiu  $sp, $sp, 0x170

# rival bike: shorter version of the same step, no wall test, fixed speed limits
glabel CRSnow_moveRivalBike
/* 2E64 */ lui    $gp, 0x0
/* 2E68 */ ori    $gp, $gp, 0x0
/* 2E6C */ nop
/* 2E70 */ addiu  $sp, $sp, -0x160
/* 2E74 */ lui    $at, 0x4080
/* 2E78 */ sw     $s3, 0x34($sp)
/* 2E7C */ sw     $s2, 0x30($sp)
/* 2E80 */ sw     $s0, 0x28($sp)
/* 2E84 */ mtc1   $at, $f2
/* 2E88 */ or     $s0, $a2, $zero
/* 2E8C */ or     $s2, $a0, $zero
/* 2E90 */ or     $s3, $a1, $zero
/* 2E94 */ sw     $ra, 0x3C($sp)
/* 2E98 */ sw     $gp, 0x38($sp)
/* 2E9C */ sw     $s1, 0x2C($sp)
/* 2EA0 */ sw     $a3, 0x16C($sp)
/* 2EA4 */ lwc1   $f0, 0xC($s0)
/* 2EA8 */ lui    $at, 0xC080
/* 2EAC */ mtc1   $at, $f12
/* 2EB0 */ c.lt.s $f2, $f0
/* 2EB4 */ lui    $at, 0x40A0
/* 2EB8 */ bc1fl  .L2ECC
/* 2EBC */ c.lt.s $f0, $f12
/* 2EC0 */ swc1   $f2, 0xC($s0)
/* 2EC4 */ lwc1   $f0, 0xC($s0)
/* 2EC8 */ c.lt.s $f0, $f12
.L2ECC:
/* 2ECC */ nop
/* 2ED0 */ bc1fl  .L2EE0
/* 2ED4 */ lwc1   $f0, 0x10($s0)
/* 2ED8 */ swc1   $f12, 0xC($s0)
/* 2EDC */ lwc1   $f0, 0x10($s0)
.L2EE0:
/* 2EE0 */ c.lt.s $f2, $f0
/* 2EE4 */ nop
/* 2EE8 */ bc1fl  .L2EFC
/* 2EEC */ c.lt.s $f0, $f12
/* 2EF0 */ swc1   $f2, 0x10($s0)
/* 2EF4 */ lwc1   $f0, 0x10($s0)
/* 2EF8 */ c.lt.s $f0, $f12
.L2EFC:
/* 2EFC */ mtc1   $at, $f0
/* 2F00 */ bc1fl  .L2F10
/* 2F04 */ lwc1   $f14, 0x14($s0)
/* 2F08 */ swc1   $f12, 0x10($s0)
/* 2F0C */ lwc1   $f14, 0x14($s0)
.L2F10:
/* 2F10 */ c.lt.s $f0, $f14
/* 2F14 */ nop
/* 2F18 */ bc1f   .L2F28
/* 2F1C */ nop
/* 2F20 */ swc1   $f0, 0x14($s0)
/* 2F24 */ lwc1   $f14, 0x14($s0)
.L2F28:
/* 2F28 */ lw     $at, GOT_ro($gp)
/* 2F2C */ lwc1   $f0, %lo(ro_10C)($at)
/* 2F30 */ c.lt.s $f14, $f0
/* 2F34 */ nop
/* 2F38 */ bc1f   .L2F44
/* 2F3C */ nop
/* 2F40 */ swc1   $f0, 0x14($s0)
.L2F44:
/* 2F44 */ lw     $a1, GOT_bss($gp)
/* 2F48 */ lh     $t6, 0x3E0($s3)
/* 2F4C */ addiu  $a0, $sp, 0x120
/* 2F50 */ addiu  $a1, $a1, %lo(bss_10)
/* 2F54 */ sh     $t6, 0x0($a1)
/* 2F58 */ lh     $t7, 0x3E2($s3)
/* 2F5C */ sh     $t7, 0x2($a1)
/* 2F60 */ lh     $t8, 0x3E4($s3)
/* 2F64 */ sh     $t8, 0x4($a1)
/* 2F68 */ lw     $t9, GOT_mtxfFromTransform($gp)
/* 2F6C */ jalr   $t9
/* 2F70 */ nop
/* 2F74 */ lw     $gp, 0x38($sp)
/* 2F78 */ lh     $t9, 0x3E0($s3)
/* 2F7C */ addiu  $a0, $sp, 0xE0
/* 2F80 */ lw     $a1, GOT_bss($gp)
/* 2F84 */ negu   $t1, $t9
/* 2F88 */ addiu  $a1, $a1, %lo(bss_10)
/* 2F8C */ sh     $t1, 0x0($a1)
/* 2F90 */ lh     $t2, 0x3E2($s3)
/* 2F94 */ negu   $t3, $t2
/* 2F98 */ sh     $t3, 0x2($a1)
/* 2F9C */ lh     $t4, 0x3E4($s3)
/* 2FA0 */ negu   $t5, $t4
/* 2FA4 */ sh     $t5, 0x4($a1)
/* 2FA8 */ lw     $t9, GOT_mtxfFromInverseTransform($gp)
/* 2FAC */ jalr   $t9
/* 2FB0 */ nop
/* 2FB4 */ lwc1   $f4, 0x28($s0)
/* 2FB8 */ lwc1   $f6, 0x1C($s0)
/* 2FBC */ lw     $gp, 0x38($sp)
/* 2FC0 */ mtc1   $zero, $f18
/* 2FC4 */ mul.s  $f8, $f4, $f6
/* 2FC8 */ lw     $t9, GOT_mtxfTransformPoint($gp)
/* 2FCC */ addiu  $t6, $sp, 0x80
/* 2FD0 */ addiu  $t7, $sp, 0x84
/* 2FD4 */ addiu  $t8, $sp, 0x88
/* 2FD8 */ mfc1   $a1, $f18
/* 2FDC */ mfc1   $a3, $f18
/* 2FE0 */ mfc1   $a2, $f8
/* 2FE4 */ sw     $t8, 0x18($sp)
/* 2FE8 */ sw     $t7, 0x14($sp)
/* 2FEC */ sw     $t6, 0x10($sp)
/* 2FF0 */ jalr   $t9
/* 2FF4 */ addiu  $a0, $sp, 0xE0
/* 2FF8 */ lb     $t9, 0x2EF($s3)
/* 2FFC */ lui    $at, 0x4248
/* 3000 */ mtc1   $at, $f8
/* 3004 */ mtc1   $t9, $f10
/* 3008 */ lwc1   $f12, 0x18($s0)
/* 300C */ lw     $gp, 0x38($sp)
/* 3010 */ cvt.s.w $f4, $f10
/* 3014 */ lwc1   $f10, 0x14($s0)
/* 3018 */ addiu  $s1, $s3, 0x4C
/* 301C */ mtc1   $zero, $f18
/* 3020 */ addiu  $a0, $sp, 0x120
/* 3024 */ addiu  $t2, $s2, 0x24
/* 3028 */ neg.s  $f6, $f4
/* 302C */ addiu  $t3, $s2, 0x28
/* 3030 */ mul.s  $f0, $f6, $f8
/* 3034 */ addiu  $t4, $s2, 0x2C
/* 3038 */ mul.s  $f0, $f0, $f12
/* 303C */ add.s  $f4, $f10, $f0
/* 3040 */ swc1   $f4, 0x14($s0)
/* 3044 */ lwc1   $f6, 0x80($sp)
/* 3048 */ mul.s  $f8, $f6, $f12
/* 304C */ swc1   $f8, 0x0($s0)
/* 3050 */ lwc1   $f10, 0x84($sp)
/* 3054 */ mul.s  $f4, $f10, $f12
/* 3058 */ lwc1   $f10, 0x0($s0)
/* 305C */ swc1   $f4, 0x4($s0)
/* 3060 */ lwc1   $f6, 0x88($sp)
/* 3064 */ lwc1   $f4, 0xC($s0)
/* 3068 */ mul.s  $f8, $f6, $f12
/* 306C */ add.s  $f6, $f10, $f4
/* 3070 */ lwc1   $f10, 0x10($s0)
/* 3074 */ swc1   $f6, 0xC($s0)
/* 3078 */ swc1   $f8, 0x8($s0)
/* 307C */ lwc1   $f8, 0x4($s0)
/* 3080 */ lwc1   $f6, 0x8($s0)
/* 3084 */ add.s  $f4, $f8, $f10
/* 3088 */ lwc1   $f8, 0x14($s0)
/* 308C */ add.s  $f10, $f6, $f8
/* 3090 */ swc1   $f4, 0x10($s0)
/* 3094 */ swc1   $f10, 0x14($s0)
/* 3098 */ lb     $t1, 0x25D($s1)
/* 309C */ beql   $t1, $zero, .L3124
/* 30A0 */ lwc1   $f14, 0x14($s0)
/* 30A4 */ lwc1   $f14, 0x14($s0)
/* 30A8 */ swc1   $f18, 0xC($s0)
/* 30AC */ lwc1   $f6, 0x84($sp)
/* 30B0 */ c.lt.s $f14, $f18
/* 30B4 */ lwc1   $f4, 0x2C($s0)
/* 30B8 */ mul.s  $f2, $f4, $f6
/* 30BC */ bc1fl  .L30E0
/* 30C0 */ c.lt.s $f18, $f2
/* 30C4 */ c.lt.s $f2, $f18
/* 30C8 */ nop
/* 30CC */ bc1fl  .L30F4
/* 30D0 */ lwc1   $f8, 0x18($s0)
/* 30D4 */ b      .L30F0
/* 30D8 */ neg.s  $f2, $f2
/* 30DC */ c.lt.s $f18, $f2
.L30E0:
/* 30E0 */ nop
/* 30E4 */ bc1fl  .L30F4
/* 30E8 */ lwc1   $f8, 0x18($s0)
/* 30EC */ neg.s  $f2, $f2
.L30F0:
/* 30F0 */ lwc1   $f8, 0x18($s0)
.L30F4:
/* 30F4 */ mul.s  $f2, $f2, $f8
/* 30F8 */ add.s  $f0, $f14, $f2
/* 30FC */ c.lt.s $f18, $f0
/* 3100 */ nop
/* 3104 */ bc1fl  .L311C
/* 3108 */ swc1   $f0, 0x14($s0)
/* 310C */ swc1   $f18, 0x14($s0)
/* 3110 */ b      .L3120
/* 3114 */ lwc1   $f12, 0x18($s0)
/* 3118 */ swc1   $f0, 0x14($s0)
.L311C:
/* 311C */ lwc1   $f12, 0x18($s0)
.L3120:
/* 3120 */ lwc1   $f14, 0x14($s0)
.L3124:
/* 3124 */ lwc1   $f10, 0x30($s0)
/* 3128 */ mul.s  $f16, $f14, $f14
/* 312C */ nop
/* 3130 */ mul.s  $f2, $f10, $f16
/* 3134 */ nop
/* 3138 */ mul.s  $f2, $f2, $f12
/* 313C */ add.s  $f0, $f14, $f2
/* 3140 */ c.lt.s $f18, $f0
/* 3144 */ nop
/* 3148 */ bc1f   .L3158
/* 314C */ nop
/* 3150 */ b      .L315C
/* 3154 */ swc1   $f18, 0x14($s0)
.L3158:
/* 3158 */ swc1   $f0, 0x14($s0)
.L315C:
/* 315C */ lw     $t9, GOT_mtxfTransformPoint($gp)
/* 3160 */ lw     $a1, 0xC($s0)
/* 3164 */ lw     $a2, 0x10($s0)
/* 3168 */ lw     $a3, 0x14($s0)
/* 316C */ sw     $t4, 0x18($sp)
/* 3170 */ sw     $t3, 0x14($sp)
/* 3174 */ jalr   $t9
/* 3178 */ sw     $t2, 0x10($sp)
/* 317C */ lw     $gp, 0x38($sp)
/* 3180 */ lwc1   $f4, 0x24($s2)
/* 3184 */ lwc1   $f8, 0x28($s2)
/* 3188 */ lw     $at, GOT_ro($gp)
/* 318C */ or     $a0, $s2, $zero
/* 3190 */ lwc1   $f0, %lo(ro_110)($at)
/* 3194 */ mul.s  $f6, $f4, $f0
/* 3198 */ lwc1   $f4, 0x2C($s2)
/* 319C */ mul.s  $f10, $f8, $f0
/* 31A0 */ swc1   $f6, 0x24($s2)
/* 31A4 */ mul.s  $f6, $f4, $f0
/* 31A8 */ lw     $a1, 0x24($s2)
/* 31AC */ swc1   $f10, 0x28($s2)
/* 31B0 */ lw     $a2, 0x28($s2)
/* 31B4 */ swc1   $f6, 0x2C($s2)
/* 31B8 */ lw     $t9, GOT_objMove($gp)
/* 31BC */ lw     $a3, 0x2C($s2)
/* 31C0 */ jalr   $t9
/* 31C4 */ nop
/* 31C8 */ lw     $t5, 0x170($sp)
/* 31CC */ lw     $gp, 0x38($sp)
/* 31D0 */ lui    $at, 0x3F80
/* 31D4 */ beqz   $t5, .L35A0
/* 31D8 */ lwc1   $f10, 0x16C($sp)
/* 31DC */ mtc1   $at, $f8
/* 31E0 */ lw     $t6, GOT_gDLL_objcollide($gp)
/* 31E4 */ lw     $a2, GOT_D_8008C958($gp)
/* 31E8 */ div.s  $f4, $f8, $f10
/* 31EC */ lw     $t6, 0x0($t6)
/* 31F0 */ or     $a0, $s2, $zero
/* 31F4 */ or     $a1, $s1, $zero
/* 31F8 */ lw     $a2, 0x0($a2)
/* 31FC */ swc1   $f4, 0x90($sp)
/* 3200 */ lw     $t7, 0x0($t6)
/* 3204 */ lw     $t9, 0x10($t7)  # gDLL_objcollide[3]
/* 3208 */ jalr   $t9
/* 320C */ nop
/* 3210 */ lw     $gp, 0x38($sp)
/* 3214 */ or     $a0, $s2, $zero
/* 3218 */ or     $a1, $s1, $zero
/* 321C */ lw     $t8, GOT_gDLL_objcollide($gp)
/* 3220 */ lw     $t8, 0x0($t8)
/* 3224 */ lw     $t1, 0x0($t8)
/* 3228 */ lw     $t9, 0x14($t1)  # gDLL_objcollide[4]
/* 322C */ jalr   $t9
/* 3230 */ nop
/* 3234 */ lw     $gp, 0x38($sp)
/* 3238 */ or     $a0, $s2, $zero
/* 323C */ or     $a1, $s1, $zero
/* 3240 */ lw     $t2, GOT_gDLL_objcollide($gp)
/* 3244 */ lw     $a2, 0x16C($sp)
/* 3248 */ lw     $t2, 0x0($t2)
/* 324C */ lw     $t3, 0x0($t2)
/* 3250 */ lw     $t9, 0x18($t3)  # gDLL_objcollide[5]
/* 3254 */ jalr   $t9
/* 3258 */ nop
/* 325C */ lwc1   $f6, 0xC($s2)
/* 3260 */ lwc1   $f8, 0x80($s2)
/* 3264 */ lwc1   $f4, 0x10($s2)
/* 3268 */ lwc1   $f12, 0x90($sp)
/* 326C */ sub.s  $f10, $f6, $f8
/* 3270 */ lwc1   $f6, 0x84($s2)
/* 3274 */ lw     $gp, 0x38($sp)
/* 3278 */ addiu  $t4, $s0, 0xC
/* 327C */ sub.s  $f8, $f4, $f6
/* 3280 */ mul.s  $f0, $f10, $f12
/* 3284 */ lwc1   $f6, 0x88($s2)
/* 3288 */ lwc1   $f4, 0x14($s2)
/* 328C */ mul.s  $f10, $f8, $f12
/* 3290 */ lw     $at, GOT_ro($gp)
/* 3294 */ sub.s  $f8, $f4, $f6
/* 3298 */ addiu  $t5, $s0, 0x10
/* 329C */ lwc1   $f2, %lo(ro_114)($at)
/* 32A0 */ swc1   $f0, 0x24($s2)
/* 32A4 */ addiu  $t6, $s0, 0x14
/* 32A8 */ swc1   $f10, 0x28($s2)
/* 32AC */ mul.s  $f10, $f8, $f12
/* 32B0 */ addiu  $a0, $sp, 0xE0
/* 32B4 */ mul.s  $f4, $f0, $f2
/* 32B8 */ swc1   $f10, 0x2C($s2)
/* 32BC */ lw     $t9, GOT_mtxfTransformPoint($gp)
/* 32C0 */ swc1   $f4, 0x68($sp)
/* 32C4 */ lwc1   $f6, 0x28($s2)
/* 32C8 */ lw     $a1, 0x68($sp)
/* 32CC */ mul.s  $f8, $f6, $f2
/* 32D0 */ swc1   $f8, 0x6C($sp)
/* 32D4 */ lwc1   $f10, 0x2C($s2)
/* 32D8 */ sw     $t6, 0x18($sp)
/* 32DC */ sw     $t5, 0x14($sp)
/* 32E0 */ mul.s  $f4, $f10, $f2
/* 32E4 */ sw     $t4, 0x10($sp)
/* 32E8 */ lw     $a2, 0x6C($sp)
/* 32EC */ swc1   $f4, 0x70($sp)
/* 32F0 */ jalr   $t9
/* 32F4 */ lw     $a3, 0x70($sp)
/* 32F8 */ mtc1   $zero, $f18
/* 32FC */ lui    $at, 0x3F80
/* 3300 */ mtc1   $at, $f2
/* 3304 */ swc1   $f18, 0x74($sp)
/* 3308 */ swc1   $f18, 0x7C($sp)
/* 330C */ swc1   $f2, 0x78($sp)
/* 3310 */ lb     $t7, 0x25C($s1)
/* 3314 */ lw     $gp, 0x38($sp)
/* 3318 */ or     $a0, $zero, $zero
/* 331C */ andi   $t8, $t7, 0xF
/* 3320 */ beqz   $t8, .L3338
/* 3324 */ or     $v1, $zero, $zero
/* 3328 */ lbu    $t1, 0x3EF($s3)
/* 332C */ ori    $t2, $t1, 0x4
/* 3330 */ b      .L3344
/* 3334 */ sb     $t2, 0x3EF($s3)
.L3338:
/* 3338 */ lbu    $t3, 0x3EF($s3)
/* 333C */ andi   $t9, $t3, 0xFFFB
/* 3340 */ sb     $t9, 0x3EF($s3)
.L3344:
/* 3344 */ addiu  $a1, $zero, 0x4
/* 3348 */ lb     $t4, 0x25C($s1)
.L334C:
/* 334C */ addiu  $t5, $zero, 0x1
/* 3350 */ sllv   $t6, $t5, $v1
/* 3354 */ and    $t7, $t4, $t6
/* 3358 */ beqz   $t7, .L3398
/* 335C */ sll    $t8, $v1, 4
/* 3360 */ addu   $v0, $s1, $t8
/* 3364 */ lwc1   $f6, 0x68($v0)
/* 3368 */ lwc1   $f8, 0x74($sp)
/* 336C */ addiu  $a0, $a0, 0x1
/* 3370 */ add.s  $f10, $f6, $f8
/* 3374 */ lwc1   $f6, 0x78($sp)
/* 3378 */ swc1   $f10, 0x74($sp)
/* 337C */ lwc1   $f4, 0x6C($v0)
/* 3380 */ add.s  $f8, $f4, $f6
/* 3384 */ lwc1   $f4, 0x7C($sp)
/* 3388 */ swc1   $f8, 0x78($sp)
/* 338C */ lwc1   $f10, 0x70($v0)
/* 3390 */ add.s  $f6, $f10, $f4
/* 3394 */ swc1   $f6, 0x7C($sp)
.L3398:
/* 3398 */ addiu  $v1, $v1, 0x1
/* 339C */ bnel   $v1, $a1, .L334C
/* 33A0 */ lb     $t4, 0x25C($s1)
/* 33A4 */ beql   $a0, $zero, .L33E4
/* 33A8 */ swc1   $f18, 0x74($sp)
/* 33AC */ mtc1   $a0, $f8
/* 33B0 */ lwc1   $f4, 0x74($sp)
/* 33B4 */ cvt.s.w $f10, $f8
/* 33B8 */ lwc1   $f8, 0x78($sp)
/* 33BC */ div.s  $f0, $f2, $f10
/* 33C0 */ mul.s  $f6, $f4, $f0
/* 33C4 */ lwc1   $f4, 0x7C($sp)
/* 33C8 */ mul.s  $f10, $f8, $f0
/* 33CC */ swc1   $f6, 0x74($sp)
/* 33D0 */ mul.s  $f6, $f4, $f0
/* 33D4 */ swc1   $f10, 0x78($sp)
/* 33D8 */ b      .L33EC
/* 33DC */ swc1   $f6, 0x7C($sp)
/* 33E0 */ swc1   $f18, 0x74($sp)
.L33E4:
/* 33E4 */ swc1   $f2, 0x78($sp)
/* 33E8 */ swc1   $f18, 0x7C($sp)
.L33EC:
/* 33EC */ lw     $a1, GOT_bss($gp)
/* 33F0 */ lh     $t1, 0x3E0($s3)
/* 33F4 */ addiu  $s0, $sp, 0xA0
/* 33F8 */ addiu  $a1, $a1, %lo(bss_10)
/* 33FC */ negu   $t2, $t1
/* 3400 */ sh     $t2, 0x0($a1)
/* 3404 */ sh     $zero, 0x2($a1)
/* 3408 */ sh     $zero, 0x4($a1)
/* 340C */ lw     $t9, GOT_mtxfFromInverseTransform($gp)
/* 3410 */ or     $a0, $s0, $zero
/* 3414 */ jalr   $t9
/* 3418 */ nop
/* 341C */ lw     $gp, 0x38($sp)
/* 3420 */ addiu  $t9, $sp, 0x78
/* 3424 */ sw     $t9, 0x14($sp)
/* 3428 */ lw     $t9, GOT_mtxfTransformPoint($gp)
/* 342C */ addiu  $t3, $sp, 0x74
/* 3430 */ addiu  $t5, $sp, 0x7C
/* 3434 */ sw     $t5, 0x18($sp)
/* 3438 */ sw     $t3, 0x10($sp)
/* 343C */ or     $a0, $s0, $zero
/* 3440 */ lw     $a1, 0x74($sp)
/* 3444 */ lw     $a2, 0x78($sp)
/* 3448 */ jalr   $t9
/* 344C */ lw     $a3, 0x7C($sp)
/* 3450 */ lw     $gp, 0x38($sp)
/* 3454 */ lwc1   $f12, 0x78($sp)
/* 3458 */ lwc1   $f14, 0x7C($sp)
/* 345C */ lw     $t9, GOT_arctan2f($gp)
/* 3460 */ jalr   $t9
/* 3464 */ nop
/* 3468 */ lw     $gp, 0x38($sp)
/* 346C */ addiu  $s1, $zero, 0x4000
/* 3470 */ subu   $s0, $s1, $v0
/* 3474 */ lw     $t9, GOT_arctan2f($gp)
/* 3478 */ lwc1   $f12, 0x78($sp)
/* 347C */ lwc1   $f14, 0x74($sp)
/* 3480 */ jalr   $t9
/* 3484 */ nop
/* 3488 */ lh     $a0, 0x3E2($s3)
/* 348C */ ori    $a3, $zero, 0x8001
/* 3490 */ subu   $a1, $s1, $v0
/* 3494 */ andi   $t4, $a0, 0xFFFF
/* 3498 */ subu   $s0, $s0, $t4
/* 349C */ negu   $a1, $a1
/* 34A0 */ slt    $at, $s0, $a3
/* 34A4 */ or     $v1, $a1, $zero
/* 34A8 */ bnez   $at, .L34BC
/* 34AC */ lw     $gp, 0x38($sp)
/* 34B0 */ lui    $at, 0xFFFF
/* 34B4 */ ori    $at, $at, 0x1
/* 34B8 */ addu   $s0, $s0, $at
.L34BC:
/* 34BC */ slti   $at, $s0, -0x8000
/* 34C0 */ beqz   $at, .L34D0
/* 34C4 */ addiu  $t0, $zero, 0x3
/* 34C8 */ ori    $at, $zero, 0xFFFF
/* 34CC */ addu   $s0, $s0, $at
.L34D0:
/* 34D0 */ sra    $t7, $s0, 2
/* 34D4 */ div    $zero, $t7, $t0
/* 34D8 */ lwc1   $f8, 0x16C($sp)
/* 34DC */ mflo   $t8
/* 34E0 */ lh     $t9, 0x3E6($s3)
/* 34E4 */ trunc.w.s $f10, $f8
/* 34E8 */ mfc1   $a2, $f10
/* 34EC */ bnez   $t0, .L34F8
/* 34F0 */ nop
/* 34F4 */ break  7
.L34F8:
/* 34F8 */ addiu  $at, $zero, -0x1
/* 34FC */ bne    $t0, $at, .L3510
/* 3500 */ lui    $at, 0x8000
/* 3504 */ bne    $t7, $at, .L3510
/* 3508 */ nop
/* 350C */ break  6
.L3510:
/* 3510 */ multu  $t8, $a2
/* 3514 */ mflo   $t1
/* 3518 */ addu   $t2, $a0, $t1
/* 351C */ sh     $t2, 0x3E2($s3)
/* 3520 */ lh     $t3, 0x3E2($s3)
/* 3524 */ addu   $t5, $t3, $t9
/* 3528 */ sh     $t5, 0x2($s2)
/* 352C */ lh     $v0, 0x3E4($s3)
/* 3530 */ andi   $t4, $v0, 0xFFFF
/* 3534 */ subu   $v1, $a1, $t4
/* 3538 */ slt    $at, $v1, $a3
/* 353C */ bnez   $at, .L354C
/* 3540 */ lui    $at, 0xFFFF
/* 3544 */ ori    $at, $at, 0x1
/* 3548 */ addu   $v1, $v1, $at
.L354C:
/* 354C */ slti   $at, $v1, -0x8000
/* 3550 */ beql   $at, $zero, .L3564
/* 3554 */ sra    $t6, $v1, 2
/* 3558 */ ori    $at, $zero, 0xFFFF
/* 355C */ addu   $v1, $v1, $at
/* 3560 */ sra    $t6, $v1, 2
.L3564:
/* 3564 */ div    $zero, $t6, $t0
/* 3568 */ mflo   $t7
/* 356C */ bnez   $t0, .L3578
/* 3570 */ nop
/* 3574 */ break  7
.L3578:
/* 3578 */ addiu  $at, $zero, -0x1
/* 357C */ bne    $t0, $at, .L3590
/* 3580 */ lui    $at, 0x8000
/* 3584 */ bne    $t6, $at, .L3590
/* 3588 */ nop
/* 358C */ break  6
.L3590:
/* 3590 */ multu  $t7, $a2
/* 3594 */ mflo   $t8
/* 3598 */ addu   $t1, $v0, $t8
/* 359C */ sh     $t1, 0x3E4($s3)
.L35A0:
/* 35A0 */ lb     $t2, 0x2EF($s3)
/* 35A4 */ lw     $at, GOT_ro($gp)
/* 35A8 */ lb     $t3, 0x2EE($s3)
/* 35AC */ mtc1   $t2, $f4
/* 35B0 */ lwc1   $f8, %lo(ro_118)($at)
/* 35B4 */ lui    $at, 0x428C
/* 35B8 */ cvt.s.w $f6, $f4
/* 35BC */ mtc1   $at, $f4
/* 35C0 */ lw     $at, GOT_ro($gp)
/* 35C4 */ lh     $t7, 0x3E0($s3)
/* 35C8 */ mul.s  $f10, $f6, $f8
/* 35CC */ mtc1   $t3, $f8
/* 35D0 */ sub.s  $f6, $f4, $f10
/* 35D4 */ cvt.s.w $f4, $f8
/* 35D8 */ lwc1   $f8, %lo(ro_11C)($at)
/* 35DC */ mul.s  $f10, $f4, $f6
/* 35E0 */ nop
/* 35E4 */ mul.s  $f4, $f10, $f8
/* 35E8 */ trunc.w.s $f6, $f4
/* 35EC */ mfc1   $t6, $f6
/* 35F0 */ nop
/* 35F4 */ subu   $t8, $t7, $t6
/* 35F8 */ sh     $t8, 0x3E0($s3)
/* 35FC */ lw     $ra, 0x3C($sp)
/* 3600 */ lw     $s0, 0x28($sp)
/* 3604 */ lw     $s1, 0x2C($sp)
/* 3608 */ lw     $s2, 0x30($sp)
/* 360C */ lw     $s3, 0x34($sp)
/* 3610 */ jr     $ra
/* 3614 */ addiu  $sp, $sp, 0x160

# same code as IMSnow_readStick: stick x and y of the given sub-frame into 0xE/0xF
glabel CRSnow_readStick
/* 3618 */ lui    $gp, 0x0
/* 361C */ ori    $gp, $gp, 0x0
/* 3620 */ nop
/* 3624 */ addiu  $sp, $sp, -0x28
/* 3628 */ sw     $a2, 0x30($sp)
/* 362C */ andi   $t6, $a2, 0xFF
/* 3630 */ or     $a2, $t6, $zero
/* 3634 */ sw     $ra, 0x1C($sp)
/* 3638 */ sw     $gp, 0x18($sp)
/* 363C */ sw     $a0, 0x28($sp)
/* 3640 */ sw     $a1, 0x2C($sp)
/* 3644 */ sw     $a3, 0x34($sp)
/* 3648 */ lw     $t9, GOT_joyGetStickXAt($gp)
/* 364C */ or     $a0, $a2, $zero
/* 3650 */ lw     $a1, 0x34($sp)
/* 3654 */ jalr   $t9
/* 3658 */ sw     $a2, 0x24($sp)
/* 365C */ lw     $t7, 0x2C($sp)
/* 3660 */ lw     $gp, 0x18($sp)
/* 3664 */ lw     $a0, 0x24($sp)
/* 3668 */ sb     $v0, 0xE($t7)
/* 366C */ lw     $t9, GOT_joyGetStickYAt($gp)
/* 3670 */ lw     $a1, 0x34($sp)
/* 3674 */ jalr   $t9
/* 3678 */ nop
/* 367C */ lw     $t8, 0x2C($sp)
/* 3680 */ lw     $gp, 0x18($sp)
/* 3684 */ sb     $v0, 0xF($t8)
/* 3688 */ lw     $ra, 0x1C($sp)
/* 368C */ jr     $ra
/* 3690 */ addiu  $sp, $sp, 0x28

# matrix from own angles and position, optional pitch, roll and steering
glabel CRSnow_buildMatrix
/* 3694 */ lui    $gp, 0x0
/* 3698 */ ori    $gp, $gp, 0x0
/* 369C */ nop
/* 36A0 */ addiu  $sp, $sp, -0x38
/* 36A4 */ sw     $ra, 0x1C($sp)
/* 36A8 */ sw     $gp, 0x18($sp)
/* 36AC */ lw     $t7, 0x4C($sp)
/* 36B0 */ lh     $t6, 0x3E0($a1)
/* 36B4 */ lui    $at, 0x3F80
/* 36B8 */ beqz   $t7, .L36CC
/* 36BC */ sh     $t6, 0x20($sp)
/* 36C0 */ lh     $t8, 0x2($a0)
/* 36C4 */ b      .L36D0
/* 36C8 */ sh     $t8, 0x22($sp)
.L36CC:
/* 36CC */ sh     $zero, 0x22($sp)
.L36D0:
/* 36D0 */ lw     $t9, 0x48($sp)
/* 36D4 */ mtc1   $at, $f4
/* 36D8 */ beql   $t9, $zero, .L36F0
/* 36DC */ sh     $zero, 0x24($sp)
/* 36E0 */ lh     $t0, 0x4($a0)
/* 36E4 */ b      .L36F0
/* 36E8 */ sh     $t0, 0x24($sp)
/* 36EC */ sh     $zero, 0x24($sp)
.L36F0:
/* 36F0 */ swc1   $f4, 0x28($sp)
/* 36F4 */ lwc1   $f6, 0xC($a0)
/* 36F8 */ lh     $t1, 0x20($sp)
/* 36FC */ swc1   $f6, 0x2C($sp)
/* 3700 */ lwc1   $f8, 0x10($a0)
/* 3704 */ swc1   $f8, 0x30($sp)
/* 3708 */ lwc1   $f10, 0x14($a0)
/* 370C */ beqz   $a3, .L3720
/* 3710 */ swc1   $f10, 0x34($sp)
/* 3714 */ lh     $t2, 0x3DC($a1)
/* 3718 */ addu   $t3, $t1, $t2
/* 371C */ sh     $t3, 0x20($sp)
.L3720:
/* 3720 */ lw     $t9, GOT_mtxfFromTransform($gp)
/* 3724 */ or     $a0, $a2, $zero
/* 3728 */ addiu  $a1, $sp, 0x20
/* 372C */ jalr   $t9
/* 3730 */ nop
/* 3734 */ lw     $gp, 0x18($sp)
/* 3738 */ lw     $ra, 0x1C($sp)
/* 373C */ addiu  $sp, $sp, 0x38
/* 3740 */ jr     $ra
/* 3744 */ nop

# hits 13 and 20 slow it down for a while, hit 29 gives energy
glabel CRSnow_checkHits
/* 3748 */ lui    $gp, 0x0
/* 374C */ ori    $gp, $gp, 0x0
/* 3750 */ nop
/* 3754 */ addiu  $sp, $sp, -0x38
/* 3758 */ sw     $s0, 0x14($sp)
/* 375C */ or     $s0, $a1, $zero
/* 3760 */ sw     $ra, 0x1C($sp)
/* 3764 */ sw     $gp, 0x18($sp)
/* 3768 */ sw     $a0, 0x38($sp)
/* 376C */ lw     $t9, GOT_objGetHit($gp)
/* 3770 */ lw     $a0, 0x38($sp)
/* 3774 */ addiu  $a1, $sp, 0x28
/* 3778 */ addiu  $a2, $sp, 0x30
/* 377C */ jalr   $t9
/* 3780 */ addiu  $a3, $sp, 0x2C
/* 3784 */ lw     $t6, 0x38($sp)
/* 3788 */ lw     $gp, 0x18($sp)
/* 378C */ lw     $t7, 0x54($t6)
/* 3790 */ lh     $t8, 0x58($t7)
/* 3794 */ andi   $t9, $t8, 0x1
/* 3798 */ beql   $t9, $zero, .L3850
/* 379C */ lw     $ra, 0x1C($sp)
/* 37A0 */ beqz   $v0, .L384C
/* 37A4 */ addiu  $at, $zero, 0xD
/* 37A8 */ beq    $v0, $at, .L37CC
/* 37AC */ addiu  $at, $zero, 0x14
/* 37B0 */ beq    $v0, $at, .L37E4
/* 37B4 */ addiu  $t1, $zero, 0x5
/* 37B8 */ addiu  $at, $zero, 0x1D
/* 37BC */ beq    $v0, $at, .L37F8
/* 37C0 */ lw     $t3, 0x2C($sp)
/* 37C4 */ b      .L3850
/* 37C8 */ lw     $ra, 0x1C($sp)
.L37CC:
/* 37CC */ lw     $at, GOT_ro($gp)
/* 37D0 */ addiu  $t0, $zero, 0x14
/* 37D4 */ sb     $t0, 0x3EC($s0)
/* 37D8 */ lwc1   $f4, %lo(ro_120)($at)
/* 37DC */ b      .L384C
/* 37E0 */ swc1   $f4, 0x384($s0)
.L37E4:
/* 37E4 */ lui    $at, 0x3F40
/* 37E8 */ mtc1   $at, $f6
/* 37EC */ sb     $t1, 0x3EC($s0)
/* 37F0 */ b      .L384C
/* 37F4 */ swc1   $f6, 0x384($s0)
.L37F8:
/* 37F8 */ lui    $at, 0x4000
/* 37FC */ mtc1   $at, $f8
/* 3800 */ sll    $t4, $t3, 2
/* 3804 */ subu   $t4, $t4, $t3
/* 3808 */ lui    $at, 0x4080
/* 380C */ lw     $t2, 0x3C8($s0)
/* 3810 */ mtc1   $at, $f10
/* 3814 */ sll    $t4, $t4, 3
/* 3818 */ addu   $t4, $t4, $t3
/* 381C */ lw     $at, GOT_ro($gp)
/* 3820 */ sll    $t4, $t4, 2
/* 3824 */ addu   $t5, $t2, $t4
/* 3828 */ sw     $t5, 0x3C8($s0)
/* 382C */ swc1   $f8, 0x3CC($s0)
/* 3830 */ swc1   $f10, 0x3D0($s0)
/* 3834 */ lwc1   $f16, %lo(ro_124)($at)
/* 3838 */ slti   $at, $t5, 0x32C9
/* 383C */ bnez   $at, .L384C
/* 3840 */ swc1   $f16, 0x3D4($s0)
/* 3844 */ addiu  $t7, $zero, 0x32C8
/* 3848 */ sw     $t7, 0x3C8($s0)
.L384C:
/* 384C */ lw     $ra, 0x1C($sp)
.L3850:
/* 3850 */ lw     $s0, 0x14($sp)
/* 3854 */ addiu  $sp, $sp, 0x38
/* 3858 */ jr     $ra
/* 385C */ nop

# commands 2 (bit 0x499) and 3 (frees the bar); keeps speed and engine sound going
glabel CRSnow_seqCallback
/* 3860 */ lui    $gp, 0x0
/* 3864 */ ori    $gp, $gp, 0x0
/* 3868 */ nop
/* 386C */ addiu  $sp, $sp, -0xD0
/* 3870 */ sw     $s6, 0x3C($sp)
/* 3874 */ sw     $s1, 0x28($sp)
/* 3878 */ or     $s1, $a2, $zero
/* 387C */ or     $s6, $a0, $zero
/* 3880 */ sw     $ra, 0x44($sp)
/* 3884 */ sw     $gp, 0x40($sp)
/* 3888 */ sw     $s5, 0x38($sp)
/* 388C */ sw     $s4, 0x34($sp)
/* 3890 */ sw     $s3, 0x30($sp)
/* 3894 */ sw     $s2, 0x2C($sp)
/* 3898 */ sw     $s0, 0x24($sp)
/* 389C */ sw     $a1, 0xD4($sp)
/* 38A0 */ sw     $a3, 0xDC($sp)
/* 38A4 */ lbu    $v1, 0x98($s1)
/* 38A8 */ lw     $s4, 0xB8($s6)
/* 38AC */ or     $s0, $s1, $zero
/* 38B0 */ blez   $v1, .L3930
/* 38B4 */ addiu  $s5, $zero, 0x2
/* 38B8 */ lw     $s3, GOT_gDLL_hud($gp)
/* 38BC */ addiu  $s2, $zero, 0x3
/* 38C0 */ lbu    $v0, 0x8E($s0)
.L38C4:
/* 38C4 */ beq    $v0, $s5, .L38DC
/* 38C8 */ nop
/* 38CC */ beql   $v0, $s2, .L3904
/* 38D0 */ lw     $t6, 0x0($s3)
/* 38D4 */ b      .L3920
/* 38D8 */ addu   $v0, $v1, $s1
.L38DC:
/* 38DC */ lw     $t9, GOT_bitTableSet($gp)
/* 38E0 */ addiu  $a0, $zero, 0x499
/* 38E4 */ addiu  $a1, $zero, 0x1
/* 38E8 */ jalr   $t9
/* 38EC */ nop
/* 38F0 */ lbu    $v1, 0x98($s1)
/* 38F4 */ lw     $gp, 0x40($sp)
/* 38F8 */ b      .L3920
/* 38FC */ addu   $v0, $v1, $s1
/* 3900 */ lw     $t6, 0x0($s3)
.L3904:
/* 3904 */ lw     $t7, 0x0($t6)
/* 3908 */ lw     $t9, 0x5C($t7)  # gDLL_hud[22]
/* 390C */ jalr   $t9
/* 3910 */ nop
/* 3914 */ lbu    $v1, 0x98($s1)
/* 3918 */ lw     $gp, 0x40($sp)
/* 391C */ addu   $v0, $v1, $s1
.L3920:
/* 3920 */ addiu  $s0, $s0, 0x1
/* 3924 */ sltu   $at, $s0, $v0
/* 3928 */ bnel   $at, $zero, .L38C4
/* 392C */ lbu    $v0, 0x8E($s0)
.L3930:
/* 3930 */ lb     $t8, 0x3F0($s4)
/* 3934 */ addiu  $s5, $zero, 0x2
/* 3938 */ bnel   $s5, $t8, .L3AA0
/* 393C */ lwc1   $f8, 0xC($s6)
/* 3940 */ lw     $at, GOT_ro($gp)
/* 3944 */ lwc1   $f4, 0xC($s6)
/* 3948 */ lwc1   $f6, 0x3A0($s4)
/* 394C */ lwc1   $f2, %lo(ro_128)($at)
/* 3950 */ lw     $at, GOT_D_8008C960($gp)
/* 3954 */ sub.s  $f8, $f4, $f6
/* 3958 */ mtc1   $zero, $f12
/* 395C */ lwc1   $f0, 0x0($at)
/* 3960 */ lui    $at, 0x3F80
/* 3964 */ lw     $t9, GOT_mtxfFromInverseTransform($gp)
/* 3968 */ mul.s  $f10, $f8, $f0
/* 396C */ addiu  $s1, $sp, 0x5C
/* 3970 */ or     $a0, $s1, $zero
/* 3974 */ addiu  $a1, $sp, 0xA0
/* 3978 */ swc1   $f10, 0xB8($sp)
/* 397C */ lwc1   $f18, 0x3A4($s4)
/* 3980 */ lwc1   $f16, 0x10($s6)
/* 3984 */ sub.s  $f4, $f16, $f18
/* 3988 */ mul.s  $f6, $f4, $f0
/* 398C */ swc1   $f6, 0xBC($sp)
/* 3990 */ lwc1   $f16, 0x3A8($s4)
/* 3994 */ lwc1   $f8, 0x14($s6)
/* 3998 */ swc1   $f12, 0xAC($sp)
/* 399C */ swc1   $f12, 0xB0($sp)
/* 39A0 */ sub.s  $f18, $f8, $f16
/* 39A4 */ swc1   $f12, 0xB4($sp)
/* 39A8 */ mul.s  $f4, $f18, $f0
/* 39AC */ nop
/* 39B0 */ mul.s  $f8, $f10, $f2
/* 39B4 */ mtc1   $at, $f10
/* 39B8 */ mul.s  $f16, $f6, $f2
/* 39BC */ swc1   $f4, 0xC0($sp)
/* 39C0 */ swc1   $f10, 0xA8($sp)
/* 39C4 */ mul.s  $f18, $f4, $f2
/* 39C8 */ swc1   $f8, 0xB8($sp)
/* 39CC */ swc1   $f16, 0xBC($sp)
/* 39D0 */ swc1   $f18, 0xC0($sp)
/* 39D4 */ lh     $t0, 0x0($s6)
/* 39D8 */ negu   $t1, $t0
/* 39DC */ sh     $t1, 0xA0($sp)
/* 39E0 */ lh     $t2, 0x2($s6)
/* 39E4 */ negu   $t3, $t2
/* 39E8 */ sh     $t3, 0xA2($sp)
/* 39EC */ lh     $t4, 0x4($s6)
/* 39F0 */ negu   $t5, $t4
/* 39F4 */ jalr   $t9
/* 39F8 */ sh     $t5, 0xA4($sp)
/* 39FC */ lw     $gp, 0x40($sp)
/* 3A00 */ addiu  $s0, $s4, 0x2AC
/* 3A04 */ addiu  $t9, $s0, 0x14
/* 3A08 */ sw     $t9, 0x18($sp)
/* 3A0C */ lw     $t9, GOT_mtxfTransformPoint($gp)
/* 3A10 */ addiu  $t6, $s0, 0xC
/* 3A14 */ addiu  $t7, $s0, 0x10
/* 3A18 */ sw     $t7, 0x14($sp)
/* 3A1C */ sw     $t6, 0x10($sp)
/* 3A20 */ or     $a0, $s1, $zero
/* 3A24 */ lw     $a1, 0xB8($sp)
/* 3A28 */ lw     $a2, 0xBC($sp)
/* 3A2C */ jalr   $t9
/* 3A30 */ lw     $a3, 0xC0($sp)
/* 3A34 */ lw     $gp, 0x40($sp)
/* 3A38 */ addiu  $v0, $s4, 0x2E0
/* 3A3C */ lb     $t8, 0xF($v0)
/* 3A40 */ lw     $t0, GOT_D_8008C950($gp)
/* 3A44 */ addiu  $t3, $zero, 0x46
/* 3A48 */ addiu  $t4, $v0, 0x10
/* 3A4C */ lbu    $t0, 0x0($t0)
/* 3A50 */ or     $a0, $s6, $zero
/* 3A54 */ or     $a1, $s4, $zero
/* 3A58 */ sll    $t1, $t0, 3
/* 3A5C */ addu   $t2, $t8, $t1
/* 3A60 */ sb     $t2, 0xF($v0)
/* 3A64 */ lb     $a3, 0xF($v0)
/* 3A68 */ addiu  $t5, $zero, 0x4
/* 3A6C */ slti   $at, $a3, 0x47
/* 3A70 */ bnez   $at, .L3A80
/* 3A74 */ nop
/* 3A78 */ sb     $t3, 0xF($v0)
/* 3A7C */ lb     $a3, 0xF($v0)
.L3A80:
/* 3A80 */ lw     $t9, GOT_text($gp)
/* 3A84 */ lw     $a2, 0x14($s0)
/* 3A88 */ sw     $t5, 0x14($sp)
/* 3A8C */ addiu  $t9, $t9, %lo(CRSnow_updateSounds)
/* 3A90 */ jalr   $t9
/* 3A94 */ sw     $t4, 0x10($sp)
/* 3A98 */ lw     $gp, 0x40($sp)
/* 3A9C */ lwc1   $f8, 0xC($s6)
.L3AA0:
/* 3AA0 */ lbu    $t6, 0x3EF($s4)
/* 3AA4 */ or     $v0, $zero, $zero
/* 3AA8 */ swc1   $f8, 0x3A0($s4)
/* 3AAC */ lwc1   $f6, 0x10($s6)
/* 3AB0 */ ori    $t7, $t6, 0x10
/* 3AB4 */ andi   $t9, $t7, 0xFF
/* 3AB8 */ swc1   $f6, 0x3A4($s4)
/* 3ABC */ lwc1   $f16, 0x14($s6)
/* 3AC0 */ sb     $t7, 0x3EF($s4)
/* 3AC4 */ andi   $t0, $t9, 0xFFF7
/* 3AC8 */ sb     $t0, 0x3EF($s4)
/* 3ACC */ swc1   $f16, 0x3A8($s4)
/* 3AD0 */ lw     $ra, 0x44($sp)
/* 3AD4 */ lw     $s0, 0x24($sp)
/* 3AD8 */ lw     $s1, 0x28($sp)
/* 3ADC */ lw     $s2, 0x2C($sp)
/* 3AE0 */ lw     $s3, 0x30($sp)
/* 3AE4 */ lw     $s4, 0x34($sp)
/* 3AE8 */ lw     $s5, 0x38($sp)
/* 3AEC */ lw     $s6, 0x3C($sp)
/* 3AF0 */ jr     $ra
/* 3AF4 */ addiu  $sp, $sp, 0xD0

# tests the corner points against walls and pushes the bike back
glabel CRSnow_collideWalls
/* 3AF8 */ lui    $gp, 0x0
/* 3AFC */ ori    $gp, $gp, 0x0
/* 3B00 */ nop
/* 3B04 */ addiu  $sp, $sp, -0x120
/* 3B08 */ sw     $s5, 0x40($sp)
/* 3B0C */ sw     $s4, 0x3C($sp)
/* 3B10 */ or     $s4, $a0, $zero
/* 3B14 */ or     $s5, $a1, $zero
/* 3B18 */ sw     $ra, 0x54($sp)
/* 3B1C */ sw     $fp, 0x50($sp)
/* 3B20 */ sw     $gp, 0x4C($sp)
/* 3B24 */ sw     $s7, 0x48($sp)
/* 3B28 */ sw     $s6, 0x44($sp)
/* 3B2C */ sw     $s3, 0x38($sp)
/* 3B30 */ sw     $s2, 0x34($sp)
/* 3B34 */ sw     $s1, 0x30($sp)
/* 3B38 */ sw     $s0, 0x2C($sp)
/* 3B3C */ sw     $a2, 0x128($sp)
/* 3B40 */ lbu    $v0, 0x3EE($s5)
/* 3B44 */ addiu  $t6, $zero, 0x7
/* 3B48 */ addiu  $t8, $zero, -0x80
/* 3B4C */ subu   $t7, $t6, $v0
/* 3B50 */ srav   $t1, $t8, $t7
/* 3B54 */ sb     $t1, 0x86($sp)
/* 3B58 */ not    $t2, $t1
/* 3B5C */ sb     $t2, 0x86($sp)
/* 3B60 */ lwc1   $f4, 0x2C0($s5)
/* 3B64 */ addiu  $t3, $zero, -0x1
/* 3B68 */ sb     $t3, 0x3F3($s5)
/* 3B6C */ swc1   $f4, 0x39C($s5)
/* 3B70 */ lb     $t4, 0x86($sp)
/* 3B74 */ beqz   $t4, .L3D5C
/* 3B78 */ nop
/* 3B7C */ lb     $t5, 0x86($sp)
.L3B80:
/* 3B80 */ or     $s2, $zero, $zero
/* 3B84 */ blez   $v0, .L3D34
/* 3B88 */ sb     $t5, 0x87($sp)
/* 3B8C */ lw     $t8, GOT_data($gp)
/* 3B90 */ lw     $s0, GOT_data($gp)
/* 3B94 */ addiu  $t6, $sp, 0x90
/* 3B98 */ addiu  $t8, $t8, %lo(data_A0)
/* 3B9C */ sw     $t8, 0x64($sp)
/* 3BA0 */ sw     $t6, 0x6C($sp)
/* 3BA4 */ addiu  $s1, $sp, 0x88
/* 3BA8 */ addiu  $fp, $sp, 0x8C
/* 3BAC */ addiu  $s3, $s5, 0x330
/* 3BB0 */ sw     $s5, 0x124($sp)
/* 3BB4 */ addiu  $s0, $s0, %lo(data_64)
.L3BB8:
/* 3BB8 */ addiu  $t9, $zero, 0x1
/* 3BBC */ sw     $t9, 0x14($sp)
/* 3BC0 */ lw     $t9, GOT_text($gp)
/* 3BC4 */ addiu  $t7, $zero, 0x1
/* 3BC8 */ lw     $a1, 0x124($sp)
/* 3BCC */ addiu  $t9, $t9, %lo(CRSnow_buildMatrix)
/* 3BD0 */ sw     $t7, 0x10($sp)
/* 3BD4 */ or     $a0, $s4, $zero
/* 3BD8 */ addiu  $a2, $sp, 0xDC
/* 3BDC */ jalr   $t9
/* 3BE0 */ addiu  $a3, $zero, 0x1
/* 3BE4 */ lw     $gp, 0x4C($sp)
/* 3BE8 */ lw     $t0, 0x6C($sp)
/* 3BEC */ addiu  $a0, $sp, 0xDC
/* 3BF0 */ lw     $t9, GOT_mtxfTransformPoint($gp)
/* 3BF4 */ lw     $a1, 0x0($s0)
/* 3BF8 */ lw     $a2, 0x4($s0)
/* 3BFC */ lw     $a3, 0x8($s0)
/* 3C00 */ sw     $s1, 0x10($sp)
/* 3C04 */ sw     $fp, 0x14($sp)
/* 3C08 */ jalr   $t9
/* 3C0C */ sw     $t0, 0x18($sp)
/* 3C10 */ lw     $t1, 0x64($sp)
/* 3C14 */ lw     $gp, 0x4C($sp)
/* 3C18 */ addiu  $t2, $zero, 0x8
/* 3C1C */ lw     $a2, 0x0($t1)
/* 3C20 */ lw     $t9, GOT_hitLinesMove($gp)
/* 3C24 */ addiu  $t3, $zero, 0x1
/* 3C28 */ addiu  $t4, $zero, 0xFF
/* 3C2C */ sw     $t4, 0x20($sp)
/* 3C30 */ sw     $t3, 0x1C($sp)
/* 3C34 */ sw     $zero, 0x24($sp)
/* 3C38 */ sw     $t2, 0x18($sp)
/* 3C3C */ sw     $s4, 0x14($sp)
/* 3C40 */ sw     $zero, 0x10($sp)
/* 3C44 */ or     $a0, $s3, $zero
/* 3C48 */ or     $a1, $s1, $zero
/* 3C4C */ jalr   $t9
/* 3C50 */ or     $a3, $zero, $zero
/* 3C54 */ bnez   $v0, .L3C78
/* 3C58 */ lw     $gp, 0x4C($sp)
/* 3C5C */ lb     $t5, 0x87($sp)
/* 3C60 */ addiu  $t6, $zero, 0x1
/* 3C64 */ sllv   $t8, $t6, $s2
/* 3C68 */ not    $t7, $t8
/* 3C6C */ and    $t9, $t5, $t7
/* 3C70 */ b      .L3CF4
/* 3C74 */ sb     $t9, 0x87($sp)
.L3C78:
/* 3C78 */ lw     $t9, GOT_bcopy($gp)
/* 3C7C */ or     $a0, $s1, $zero
/* 3C80 */ or     $a1, $s3, $zero
/* 3C84 */ addiu  $a2, $zero, 0xC
/* 3C88 */ addiu  $s5, $s4, 0xC
/* 3C8C */ addiu  $s6, $s4, 0x10
/* 3C90 */ jalr   $t9
/* 3C94 */ addiu  $s7, $s4, 0x14
/* 3C98 */ lwc1   $f6, 0x0($s1)
/* 3C9C */ lw     $gp, 0x4C($sp)
/* 3CA0 */ lwc1   $f16, 0x0($s0)
/* 3CA4 */ swc1   $f6, 0x10C($sp)
/* 3CA8 */ lwc1   $f8, 0x4($s1)
/* 3CAC */ lwc1   $f4, 0x4($s0)
/* 3CB0 */ lw     $t9, GOT_mtxfTransformPoint($gp)
/* 3CB4 */ swc1   $f8, 0x110($sp)
/* 3CB8 */ lwc1   $f10, 0x8($s1)
/* 3CBC */ lwc1   $f8, 0x8($s0)
/* 3CC0 */ neg.s  $f18, $f16
/* 3CC4 */ swc1   $f10, 0x114($sp)
/* 3CC8 */ neg.s  $f6, $f4
/* 3CCC */ neg.s  $f10, $f8
/* 3CD0 */ mfc1   $a2, $f6
/* 3CD4 */ mfc1   $a3, $f10
/* 3CD8 */ mfc1   $a1, $f18
/* 3CDC */ sw     $s7, 0x18($sp)
/* 3CE0 */ sw     $s6, 0x14($sp)
/* 3CE4 */ sw     $s5, 0x10($sp)
/* 3CE8 */ jalr   $t9
/* 3CEC */ addiu  $a0, $sp, 0xDC
/* 3CF0 */ lw     $gp, 0x4C($sp)
.L3CF4:
/* 3CF4 */ lw     $t0, 0x6C($sp)
/* 3CF8 */ lw     $t2, 0x64($sp)
/* 3CFC */ lw     $t4, 0x124($sp)
/* 3D00 */ addiu  $t1, $t0, 0xC
/* 3D04 */ addiu  $t3, $t2, 0x4
/* 3D08 */ sw     $t3, 0x64($sp)
/* 3D0C */ sw     $t1, 0x6C($sp)
/* 3D10 */ lbu    $v0, 0x3EE($t4)
/* 3D14 */ addiu  $s2, $s2, 0x1
/* 3D18 */ addiu  $s0, $s0, 0xC
/* 3D1C */ slt    $at, $s2, $v0
/* 3D20 */ addiu  $s1, $s1, 0xC
/* 3D24 */ addiu  $fp, $fp, 0xC
/* 3D28 */ bnez   $at, .L3BB8
/* 3D2C */ addiu  $s3, $s3, 0xC
/* 3D30 */ or     $s5, $t4, $zero
.L3D34:
/* 3D34 */ lb     $t6, 0x3F3($s5)
/* 3D38 */ addiu  $at, $zero, -0x1
/* 3D3C */ lb     $t8, 0x87($sp)
/* 3D40 */ bnel   $t6, $at, .L3D54
/* 3D44 */ lb     $t5, 0x87($sp)
/* 3D48 */ sb     $t8, 0x3F3($s5)
/* 3D4C */ lbu    $v0, 0x3EE($s5)
/* 3D50 */ lb     $t5, 0x87($sp)
.L3D54:
/* 3D54 */ bnel   $t5, $zero, .L3B80
/* 3D58 */ lb     $t5, 0x86($sp)
.L3D5C:
/* 3D5C */ lw     $t9, GOT_bcopy($gp)
/* 3D60 */ sll    $a2, $v0, 2
/* 3D64 */ subu   $a2, $a2, $v0
/* 3D68 */ sll    $a2, $a2, 2
/* 3D6C */ addiu  $a0, $sp, 0x88
/* 3D70 */ jalr   $t9
/* 3D74 */ addiu  $a1, $s5, 0x330
/* 3D78 */ lw     $gp, 0x4C($sp)
/* 3D7C */ lw     $ra, 0x54($sp)
/* 3D80 */ lw     $s0, 0x2C($sp)
/* 3D84 */ lw     $s1, 0x30($sp)
/* 3D88 */ lw     $s2, 0x34($sp)
/* 3D8C */ lw     $s3, 0x38($sp)
/* 3D90 */ lw     $s4, 0x3C($sp)
/* 3D94 */ lw     $s5, 0x40($sp)
/* 3D98 */ lw     $s6, 0x44($sp)
/* 3D9C */ lw     $s7, 0x48($sp)
/* 3DA0 */ lw     $fp, 0x50($sp)
/* 3DA4 */ jr     $ra
/* 3DA8 */ addiu  $sp, $sp, 0x120

# rival driver: angle to the next track point gives stick values (" YJOY %i ")
glabel CRSnow_steerAlongTrack
/* 3DAC */ lui    $gp, 0x0
/* 3DB0 */ ori    $gp, $gp, 0x0
/* 3DB4 */ nop
/* 3DB8 */ addiu  $sp, $sp, -0x48
/* 3DBC */ sw     $s1, 0x1C($sp)
/* 3DC0 */ sw     $s0, 0x18($sp)
/* 3DC4 */ or     $s0, $a0, $zero
/* 3DC8 */ or     $s1, $a2, $zero
/* 3DCC */ sw     $ra, 0x24($sp)
/* 3DD0 */ sw     $gp, 0x20($sp)
/* 3DD4 */ sw     $a1, 0x4C($sp)
/* 3DD8 */ sw     $a3, 0x54($sp)
/* 3DDC */ lw     $t6, 0x4C($s0)
/* 3DE0 */ lw     $t9, GOT_sqrtf($gp)
/* 3DE4 */ sw     $t6, 0x2C($sp)
/* 3DE8 */ lwc1   $f6, 0xC($s1)
/* 3DEC */ lwc1   $f4, 0xC($s0)
/* 3DF0 */ lwc1   $f10, 0x14($s1)
/* 3DF4 */ lwc1   $f8, 0x14($s0)
/* 3DF8 */ sub.s  $f0, $f4, $f6
/* 3DFC */ sub.s  $f14, $f8, $f10
/* 3E00 */ mul.s  $f16, $f0, $f0
/* 3E04 */ nop
/* 3E08 */ mul.s  $f18, $f14, $f14
/* 3E0C */ jalr   $t9
/* 3E10 */ add.s  $f12, $f16, $f18
/* 3E14 */ lui    $at, 0x42C8
/* 3E18 */ mtc1   $at, $f12
/* 3E1C */ lw     $gp, 0x20($sp)
/* 3E20 */ c.lt.s $f12, $f0
/* 3E24 */ sub.s  $f2, $f12, $f0
/* 3E28 */ bc1f   .L3E38
/* 3E2C */ nop
/* 3E30 */ mtc1   $zero, $f2
/* 3E34 */ nop
.L3E38:
/* 3E38 */ lw     $t9, GOT_text($gp)
/* 3E3C */ mfc1   $a2, $f2
/* 3E40 */ or     $a0, $s0, $zero
/* 3E44 */ addiu  $t9, $t9, %lo(CRSnow_moveAlongTrack)
/* 3E48 */ jalr   $t9
/* 3E4C */ or     $a1, $s1, $zero
/* 3E50 */ lw     $gp, 0x20($sp)
/* 3E54 */ addiu  $a1, $s1, 0x18
/* 3E58 */ sw     $v0, 0x3C($sp)
/* 3E5C */ lw     $t7, GOT_gDLL_race($gp)
/* 3E60 */ sw     $a1, 0x28($sp)
/* 3E64 */ or     $a0, $s0, $zero
/* 3E68 */ lw     $t7, 0x0($t7)
/* 3E6C */ lw     $t8, 0x0($t7)
/* 3E70 */ lw     $t9, 0x14($t8)  # gDLL_race[4]
/* 3E74 */ jalr   $t9
/* 3E78 */ nop
/* 3E7C */ lw     $gp, 0x20($sp)
/* 3E80 */ lw     $a0, 0x28($sp)
/* 3E84 */ lw     $t0, GOT_gDLL_race($gp)
/* 3E88 */ lw     $t0, 0x0($t0)
/* 3E8C */ lw     $t1, 0x0($t0)
/* 3E90 */ lw     $t9, 0x2C($t1)  # gDLL_race[10]
/* 3E94 */ jalr   $t9
/* 3E98 */ nop
/* 3E9C */ lw     $t2, 0x3C($sp)
/* 3EA0 */ lw     $gp, 0x20($sp)
/* 3EA4 */ lw     $v1, 0x54($sp)
/* 3EA8 */ beqz   $t2, .L3EBC
/* 3EAC */ addiu  $v0, $zero, 0x1
/* 3EB0 */ sb     $zero, 0xE($v1)
/* 3EB4 */ b      .L3FCC
/* 3EB8 */ sb     $zero, 0xF($v1)
.L3EBC:
/* 3EBC */ lw     $t9, GOT_arctan2f($gp)
/* 3EC0 */ lwc1   $f4, 0xC($s0)
/* 3EC4 */ lwc1   $f6, 0xC($s1)
/* 3EC8 */ lwc1   $f8, 0x14($s0)
/* 3ECC */ lwc1   $f10, 0x14($s1)
/* 3ED0 */ sub.s  $f12, $f4, $f6
/* 3ED4 */ jalr   $t9
/* 3ED8 */ sub.s  $f14, $f8, $f10
/* 3EDC */ lh     $t3, 0x0($s0)
/* 3EE0 */ ori    $at, $zero, 0x8001
/* 3EE4 */ lw     $gp, 0x20($sp)
/* 3EE8 */ andi   $t4, $t3, 0xFFFF
/* 3EEC */ subu   $v1, $v0, $t4
/* 3EF0 */ slt    $at, $v1, $at
/* 3EF4 */ bnez   $at, .L3F08
/* 3EF8 */ lw     $a2, 0x54($sp)
/* 3EFC */ lui    $at, 0xFFFF
/* 3F00 */ ori    $at, $at, 0x1
/* 3F04 */ addu   $v1, $v1, $at
.L3F08:
/* 3F08 */ slti   $at, $v1, -0x8000
/* 3F0C */ beqz   $at, .L3F18
/* 3F10 */ ori    $at, $zero, 0xFFFF
/* 3F14 */ addu   $v1, $v1, $at
.L3F18:
/* 3F18 */ sra    $a0, $v1, 5
/* 3F1C */ slti   $at, $a0, 0x42
/* 3F20 */ bnez   $at, .L3F30
/* 3F24 */ or     $v0, $a0, $zero
/* 3F28 */ b      .L3F40
/* 3F2C */ addiu  $v0, $zero, 0x41
.L3F30:
/* 3F30 */ slti   $at, $a0, -0x41
/* 3F34 */ beql   $at, $zero, .L3F44
/* 3F38 */ negu   $v1, $v0
/* 3F3C */ addiu  $v0, $zero, -0x41
.L3F40:
/* 3F40 */ negu   $v1, $v0
.L3F44:
/* 3F44 */ bgez   $v0, .L3F50
/* 3F48 */ sb     $v1, 0xE($a2)
/* 3F4C */ or     $v0, $v1, $zero
.L3F50:
/* 3F50 */ lw     $t5, 0x2C($sp)
/* 3F54 */ lui    $at, 0x4F80
/* 3F58 */ lbu    $t6, 0x20($t5)
/* 3F5C */ mtc1   $t6, $f16
/* 3F60 */ bgez   $t6, .L3F74
/* 3F64 */ cvt.s.w $f0, $f16
/* 3F68 */ mtc1   $at, $f18
/* 3F6C */ nop
/* 3F70 */ add.s  $f0, $f0, $f18
.L3F74:
/* 3F74 */ lw     $at, GOT_ro($gp)
/* 3F78 */ mtc1   $v0, $f4
/* 3F7C */ lw     $a0, GOT_ro($gp)
/* 3F80 */ lwc1   $f8, %lo(ro_12C)($at)
/* 3F84 */ cvt.s.w $f6, $f4
/* 3F88 */ lui    $at, 0x4100
/* 3F8C */ mul.s  $f10, $f0, $f8
/* 3F90 */ mtc1   $at, $f18
/* 3F94 */ addiu  $a0, $a0, %lo(ro_AC)
/* 3F98 */ sub.s  $f4, $f0, $f18
/* 3F9C */ mul.s  $f16, $f6, $f10
/* 3FA0 */ sub.s  $f8, $f4, $f16
/* 3FA4 */ trunc.w.s $f6, $f8
/* 3FA8 */ mfc1   $t8, $f6
/* 3FAC */ nop
/* 3FB0 */ sb     $t8, 0xF($a2)
/* 3FB4 */ lw     $t9, GOT_diPrintf($gp)
/* 3FB8 */ lb     $a1, 0xF($a2)
/* 3FBC */ jalr   $t9
/* 3FC0 */ nop
/* 3FC4 */ lw     $gp, 0x20($sp)
/* 3FC8 */ or     $v0, $zero, $zero
.L3FCC:
/* 3FCC */ lw     $ra, 0x24($sp)
/* 3FD0 */ lw     $s0, 0x18($sp)
/* 3FD4 */ lw     $s1, 0x1C($sp)
/* 3FD8 */ jr     $ra
/* 3FDC */ addiu  $sp, $sp, 0x48

# takes the corner points anew after a jump to another place
glabel CRSnow_resetCollision
/* 3FE0 */ lui    $gp, 0x0
/* 3FE4 */ ori    $gp, $gp, 0x0
/* 3FE8 */ nop
/* 3FEC */ addiu  $sp, $sp, -0xA0
/* 3FF0 */ sw     $s6, 0x3C($sp)
/* 3FF4 */ sw     $s0, 0x24($sp)
/* 3FF8 */ or     $s0, $a0, $zero
/* 3FFC */ or     $s6, $a1, $zero
/* 4000 */ sw     $ra, 0x44($sp)
/* 4004 */ sw     $gp, 0x40($sp)
/* 4008 */ sw     $s5, 0x38($sp)
/* 400C */ sw     $s4, 0x34($sp)
/* 4010 */ sw     $s3, 0x30($sp)
/* 4014 */ sw     $s2, 0x2C($sp)
/* 4018 */ sw     $s1, 0x28($sp)
/* 401C */ lw     $t6, GOT_gDLL_objcollide($gp)
/* 4020 */ or     $a0, $s0, $zero
/* 4024 */ addiu  $a1, $s6, 0x4C
/* 4028 */ lw     $t6, 0x0($t6)
/* 402C */ lw     $t7, 0x0($t6)
/* 4030 */ lw     $t9, 0x20($t7)  # gDLL_objcollide[7]
/* 4034 */ jalr   $t9
/* 4038 */ nop
/* 403C */ lw     $gp, 0x40($sp)
/* 4040 */ addiu  $s5, $sp, 0x60
/* 4044 */ or     $a2, $s5, $zero
/* 4048 */ lw     $t9, GOT_text($gp)
/* 404C */ or     $a0, $s0, $zero
/* 4050 */ or     $a1, $s6, $zero
/* 4054 */ addiu  $t9, $t9, %lo(CRSnow_buildMatrix)
/* 4058 */ or     $a3, $zero, $zero
/* 405C */ sw     $zero, 0x10($sp)
/* 4060 */ jalr   $t9
/* 4064 */ sw     $zero, 0x14($sp)
/* 4068 */ lbu    $t8, 0x3EE($s6)
/* 406C */ lw     $gp, 0x40($sp)
/* 4070 */ or     $s1, $zero, $zero
/* 4074 */ blez   $t8, .L40D4
/* 4078 */ addiu  $s2, $s6, 0x330
/* 407C */ lw     $s0, GOT_data($gp)
/* 4080 */ addiu  $s3, $s6, 0x334
/* 4084 */ addiu  $s4, $s6, 0x338
/* 4088 */ addiu  $s0, $s0, %lo(data_64)
.L408C:
/* 408C */ lw     $t9, GOT_mtxfTransformPoint($gp)
/* 4090 */ or     $a0, $s5, $zero
/* 4094 */ lw     $a1, 0x0($s0)
/* 4098 */ lw     $a2, 0x4($s0)
/* 409C */ lw     $a3, 0x8($s0)
/* 40A0 */ sw     $s2, 0x10($sp)
/* 40A4 */ sw     $s3, 0x14($sp)
/* 40A8 */ jalr   $t9
/* 40AC */ sw     $s4, 0x18($sp)
/* 40B0 */ lbu    $t0, 0x3EE($s6)
/* 40B4 */ addiu  $s1, $s1, 0x1
/* 40B8 */ addiu  $s0, $s0, 0xC
/* 40BC */ slt    $at, $s1, $t0
/* 40C0 */ addiu  $s2, $s2, 0xC
/* 40C4 */ addiu  $s3, $s3, 0xC
/* 40C8 */ addiu  $s4, $s4, 0xC
/* 40CC */ bnez   $at, .L408C
/* 40D0 */ lw     $gp, 0x40($sp)
.L40D4:
/* 40D4 */ lw     $ra, 0x44($sp)
/* 40D8 */ lw     $s0, 0x24($sp)
/* 40DC */ lw     $s1, 0x28($sp)
/* 40E0 */ lw     $s2, 0x2C($sp)
/* 40E4 */ lw     $s3, 0x30($sp)
/* 40E8 */ lw     $s4, 0x34($sp)
/* 40EC */ lw     $s5, 0x38($sp)
/* 40F0 */ lw     $s6, 0x3C($sp)
/* 40F4 */ jr     $ra
/* 40F8 */ addiu  $sp, $sp, 0xA0

# engine, skid and wind sounds by speed, and snow spray effects
glabel CRSnow_updateSounds
/* 40FC */ lui    $gp, 0x0
/* 4100 */ ori    $gp, $gp, 0x0
/* 4104 */ nop
/* 4108 */ addiu  $sp, $sp, -0x58
/* 410C */ sw     $s0, 0x24($sp)
/* 4110 */ or     $s0, $a1, $zero
/* 4114 */ sw     $ra, 0x2C($sp)
/* 4118 */ sw     $gp, 0x28($sp)
/* 411C */ sw     $a0, 0x58($sp)
/* 4120 */ sw     $a2, 0x60($sp)
/* 4124 */ sw     $a3, 0x64($sp)
/* 4128 */ lbu    $t6, 0x6F($sp)
/* 412C */ lui    $at, 0x3F80
/* 4130 */ mtc1   $at, $f4
/* 4134 */ andi   $t7, $t6, 0x1
/* 4138 */ sw     $t6, 0x34($sp)
/* 413C */ beqz   $t7, .L42C8
/* 4140 */ swc1   $f4, 0x54($sp)
/* 4144 */ lw     $a0, 0x3B8($s0)
/* 4148 */ bnez   $a0, .L418C
/* 414C */ nop
/* 4150 */ lw     $t8, GOT_gDLL_amsfx($gp)
/* 4154 */ sw     $zero, 0x10($sp)
/* 4158 */ sw     $zero, 0x14($sp)
/* 415C */ lw     $t8, 0x0($t8)
/* 4160 */ sw     $zero, 0x18($sp)
/* 4164 */ lw     $a0, 0x58($sp)
/* 4168 */ lw     $t9, 0x0($t8)
/* 416C */ addiu  $a1, $zero, 0x289
/* 4170 */ addiu  $a2, $zero, 0x7F
/* 4174 */ lw     $t9, 0xC($t9)  # gDLL_amsfx[2]
/* 4178 */ addiu  $a3, $s0, 0x3B8
/* 417C */ jalr   $t9
/* 4180 */ nop
/* 4184 */ lw     $gp, 0x28($sp)
/* 4188 */ lw     $a0, 0x3B8($s0)
.L418C:
/* 418C */ beql   $a0, $zero, .L42CC
/* 4190 */ lw     $t8, 0x34($sp)
/* 4194 */ lw     $at, GOT_ro($gp)
/* 4198 */ lwc1   $f6, 0x60($sp)
/* 419C */ mtc1   $zero, $f10
/* 41A0 */ lwc1   $f8, %lo(ro_130)($at)
/* 41A4 */ lui    $at, 0x4220
/* 41A8 */ mtc1   $at, $f2
/* 41AC */ mul.s  $f0, $f6, $f8
/* 41B0 */ lui    $at, 0x4348
/* 41B4 */ c.lt.s $f0, $f10
/* 41B8 */ nop
/* 41BC */ bc1fl  .L41CC
/* 41C0 */ c.lt.s $f0, $f2
/* 41C4 */ neg.s  $f0, $f0
/* 41C8 */ c.lt.s $f0, $f2
.L41CC:
/* 41CC */ nop
/* 41D0 */ bc1fl  .L41E0
/* 41D4 */ mtc1   $at, $f2
/* 41D8 */ mov.s  $f0, $f2
/* 41DC */ mtc1   $at, $f2
.L41E0:
/* 41E0 */ lui    $at, 0x428C
/* 41E4 */ mtc1   $at, $f16
/* 41E8 */ c.lt.s $f2, $f0
/* 41EC */ nop
/* 41F0 */ bc1fl  .L4200
/* 41F4 */ div.s  $f18, $f0, $f16
/* 41F8 */ mov.s  $f0, $f2
/* 41FC */ div.s  $f18, $f0, $f16
.L4200:
/* 4200 */ lw     $at, GOT_ro($gp)
/* 4204 */ lw     $t0, GOT_gDLL_amsfx($gp)
/* 4208 */ lwc1   $f4, %lo(ro_134)($at)
/* 420C */ lw     $at, GOT_bss($gp)
/* 4210 */ lw     $t0, 0x0($t0)
/* 4214 */ swc1   $f0, %lo(bss_2C)($at)
/* 4218 */ lw     $t1, 0x0($t0)
/* 421C */ lw     $t9, 0x18($t1)  # gDLL_amsfx[5]
/* 4220 */ add.s  $f6, $f18, $f4
/* 4224 */ mfc1   $a1, $f6
/* 4228 */ jalr   $t9
/* 422C */ nop
/* 4230 */ lb     $t2, 0x3F2($s0)
/* 4234 */ lw     $gp, 0x28($sp)
/* 4238 */ lwc1   $f8, 0x60($sp)
/* 423C */ slti   $at, $t2, 0x12
/* 4240 */ beqz   $at, .L42A4
/* 4244 */ lui    $at, 0x41F0
/* 4248 */ mtc1   $at, $f10
/* 424C */ nop
/* 4250 */ mul.s  $f16, $f8, $f10
/* 4254 */ trunc.w.s $f18, $f16
/* 4258 */ mfc1   $v1, $f18
/* 425C */ nop
/* 4260 */ bgez   $v1, .L426C
/* 4264 */ or     $v0, $v1, $zero
/* 4268 */ negu   $v0, $v1
.L426C:
/* 426C */ slti   $at, $v0, 0x80
/* 4270 */ bnez   $at, .L427C
/* 4274 */ nop
/* 4278 */ addiu  $v0, $zero, 0x7F
.L427C:
/* 427C */ lw     $t4, GOT_gDLL_amsfx($gp)
/* 4280 */ lw     $a0, 0x3B8($s0)
/* 4284 */ andi   $a1, $v0, 0xFF
/* 4288 */ lw     $t4, 0x0($t4)
/* 428C */ lw     $t5, 0x0($t4)
/* 4290 */ lw     $t9, 0x14($t5)  # gDLL_amsfx[4]
/* 4294 */ jalr   $t9
/* 4298 */ nop
/* 429C */ b      .L42C8
/* 42A0 */ lw     $gp, 0x28($sp)
.L42A4:
/* 42A4 */ lw     $t6, GOT_gDLL_amsfx($gp)
/* 42A8 */ lw     $a0, 0x3B8($s0)
/* 42AC */ or     $a1, $zero, $zero
/* 42B0 */ lw     $t6, 0x0($t6)
/* 42B4 */ lw     $t7, 0x0($t6)
/* 42B8 */ lw     $t9, 0x14($t7)  # gDLL_amsfx[4]
/* 42BC */ jalr   $t9
/* 42C0 */ nop
/* 42C4 */ lw     $gp, 0x28($sp)
.L42C8:
/* 42C8 */ lw     $t8, 0x34($sp)
.L42CC:
/* 42CC */ andi   $t0, $t8, 0x2
/* 42D0 */ beql   $t0, $zero, .L4508
/* 42D4 */ lw     $t5, 0x34($sp)
/* 42D8 */ lw     $a0, 0x3C0($s0)
/* 42DC */ bnez   $a0, .L4320
/* 42E0 */ nop
/* 42E4 */ lw     $t1, GOT_gDLL_amsfx($gp)
/* 42E8 */ sw     $zero, 0x10($sp)
/* 42EC */ sw     $zero, 0x14($sp)
/* 42F0 */ lw     $t1, 0x0($t1)
/* 42F4 */ sw     $zero, 0x18($sp)
/* 42F8 */ lw     $a0, 0x58($sp)
/* 42FC */ lw     $t2, 0x0($t1)
/* 4300 */ addiu  $a1, $zero, 0x28F
/* 4304 */ addiu  $a2, $zero, 0x7F
/* 4308 */ lw     $t9, 0xC($t2)  # gDLL_amsfx[2]
/* 430C */ addiu  $a3, $s0, 0x3C0
/* 4310 */ jalr   $t9
/* 4314 */ nop
/* 4318 */ lw     $gp, 0x28($sp)
/* 431C */ lw     $a0, 0x3C0($s0)
.L4320:
/* 4320 */ beqz   $a0, .L4504
/* 4324 */ lwc1   $f4, 0x60($sp)
/* 4328 */ mtc1   $zero, $f2
/* 432C */ lw     $t3, 0x58($sp)
/* 4330 */ c.eq.s $f4, $f2
/* 4334 */ nop
/* 4338 */ bc1tl  .L4364
/* 433C */ mov.s  $f0, $f2
/* 4340 */ lh     $t4, 0x4($t3)
/* 4344 */ lw     $at, GOT_ro($gp)
/* 4348 */ mtc1   $t4, $f6
/* 434C */ lwc1   $f16, %lo(ro_138)($at)
/* 4350 */ cvt.s.w $f8, $f6
/* 4354 */ mul.s  $f10, $f8, $f4
/* 4358 */ b      .L4364
/* 435C */ div.s  $f0, $f10, $f16
/* 4360 */ mov.s  $f0, $f2
.L4364:
/* 4364 */ c.lt.s $f0, $f2
/* 4368 */ lui    $at, 0x3F80
/* 436C */ bc1fl  .L4380
/* 4370 */ mtc1   $at, $f18
/* 4374 */ b      .L439C
/* 4378 */ neg.s  $f0, $f0
/* 437C */ mtc1   $at, $f18
.L4380:
/* 4380 */ lui    $at, 0x3F80
/* 4384 */ c.lt.s $f18, $f0
/* 4388 */ nop
/* 438C */ bc1f   .L439C
/* 4390 */ nop
/* 4394 */ mtc1   $at, $f0
/* 4398 */ nop
.L439C:
/* 439C */ lw     $at, GOT_ro($gp)
/* 43A0 */ lw     $t5, GOT_gDLL_amsfx($gp)
/* 43A4 */ lwc1   $f6, %lo(ro_13C)($at)
/* 43A8 */ lw     $at, GOT_bss($gp)
/* 43AC */ lw     $t5, 0x0($t5)
/* 43B0 */ add.s  $f8, $f6, $f0
/* 43B4 */ swc1   $f0, %lo(bss_2C)($at)
/* 43B8 */ lw     $t6, 0x0($t5)
/* 43BC */ mfc1   $a1, $f8
/* 43C0 */ lw     $t9, 0x18($t6)  # gDLL_amsfx[5]
/* 43C4 */ jalr   $t9
/* 43C8 */ nop
/* 43CC */ lb     $t7, 0x3F2($s0)
/* 43D0 */ lw     $gp, 0x28($sp)
/* 43D4 */ addiu  $a1, $zero, 0x1
/* 43D8 */ slti   $at, $t7, 0x12
/* 43DC */ beqz   $at, .L44E0
/* 43E0 */ nop
/* 43E4 */ lw     $at, GOT_bss($gp)
/* 43E8 */ lwc1   $f0, %lo(bss_2C)($at)
/* 43EC */ lui    $at, 0x42FE
/* 43F0 */ mtc1   $at, $f2
/* 43F4 */ lui    $at, 0x4F00
/* 43F8 */ mul.s  $f0, $f0, $f2
/* 43FC */ c.lt.s $f2, $f0
/* 4400 */ nop
/* 4404 */ bc1fl  .L4418
/* 4408 */ mtc1   $zero, $f4
/* 440C */ b      .L4434
/* 4410 */ mov.s  $f0, $f2
/* 4414 */ mtc1   $zero, $f4
.L4418:
/* 4418 */ nop
/* 441C */ c.lt.s $f0, $f4
/* 4420 */ nop
/* 4424 */ bc1fl  .L4438
/* 4428 */ cfc1   $t8, $31
/* 442C */ mtc1   $zero, $f0
/* 4430 */ nop
.L4434:
/* 4434 */ cfc1   $t8, $31
.L4438:
/* 4438 */ ctc1   $a1, $31
/* 443C */ lw     $a0, 0x3C0($s0)
/* 4440 */ cvt.w.s $f10, $f0
/* 4444 */ cfc1   $a1, $31
/* 4448 */ nop
/* 444C */ andi   $a1, $a1, 0x78
/* 4450 */ beql   $a1, $zero, .L44A0
/* 4454 */ mfc1   $a1, $f10
/* 4458 */ mtc1   $at, $f10
/* 445C */ addiu  $a1, $zero, 0x1
/* 4460 */ sub.s  $f10, $f0, $f10
/* 4464 */ ctc1   $a1, $31
/* 4468 */ nop
/* 446C */ cvt.w.s $f10, $f10
/* 4470 */ cfc1   $a1, $31
/* 4474 */ nop
/* 4478 */ andi   $a1, $a1, 0x78
/* 447C */ bnez   $a1, .L4494
/* 4480 */ nop
/* 4484 */ mfc1   $a1, $f10
/* 4488 */ lui    $at, 0x8000
/* 448C */ b      .L44AC
/* 4490 */ or     $a1, $a1, $at
.L4494:
/* 4494 */ b      .L44AC
/* 4498 */ addiu  $a1, $zero, -0x1
/* 449C */ mfc1   $a1, $f10
.L44A0:
/* 44A0 */ nop
/* 44A4 */ bltz   $a1, .L4494
/* 44A8 */ nop
.L44AC:
/* 44AC */ lw     $t1, GOT_gDLL_amsfx($gp)
/* 44B0 */ lw     $at, GOT_bss($gp)
/* 44B4 */ ctc1   $t8, $31
/* 44B8 */ lw     $t1, 0x0($t1)
/* 44BC */ swc1   $f0, %lo(bss_2C)($at)
/* 44C0 */ andi   $t0, $a1, 0xFF
/* 44C4 */ lw     $t2, 0x0($t1)
/* 44C8 */ or     $a1, $t0, $zero
/* 44CC */ lw     $t9, 0x14($t2)  # gDLL_amsfx[4]
/* 44D0 */ jalr   $t9
/* 44D4 */ nop
/* 44D8 */ b      .L4504
/* 44DC */ lw     $gp, 0x28($sp)
.L44E0:
/* 44E0 */ lw     $t3, GOT_gDLL_amsfx($gp)
/* 44E4 */ lw     $a0, 0x3C0($s0)
/* 44E8 */ lw     $t3, 0x0($t3)
/* 44EC */ lw     $t4, 0x0($t3)
/* 44F0 */ lw     $t9, 0x1C($t4)  # gDLL_amsfx[6]
/* 44F4 */ jalr   $t9
/* 44F8 */ nop
/* 44FC */ lw     $gp, 0x28($sp)
/* 4500 */ sw     $zero, 0x3C0($s0)
.L4504:
/* 4504 */ lw     $t5, 0x34($sp)
.L4508:
/* 4508 */ andi   $t6, $t5, 0x4
/* 450C */ beql   $t6, $zero, .L4910
/* 4510 */ lw     $t3, 0x2F4($s0)
/* 4514 */ lh     $t7, 0x3EA($s0)
/* 4518 */ bgtzl  $t7, .L45E4
/* 451C */ lw     $a0, 0x3BC($s0)
/* 4520 */ lw     $t8, 0x3BC($s0)
/* 4524 */ bnel   $t8, $zero, .L45A0
/* 4528 */ lw     $t4, 0x3C4($s0)
/* 452C */ lw     $t0, GOT_gDLL_amsfx($gp)
/* 4530 */ sw     $zero, 0x10($sp)
/* 4534 */ sw     $zero, 0x14($sp)
/* 4538 */ lw     $t0, 0x0($t0)
/* 453C */ sw     $zero, 0x18($sp)
/* 4540 */ lw     $a0, 0x58($sp)
/* 4544 */ lw     $t1, 0x0($t0)
/* 4548 */ addiu  $a1, $zero, 0x50D
/* 454C */ addiu  $a2, $zero, 0x7F
/* 4550 */ lw     $t9, 0xC($t1)  # gDLL_amsfx[2]
/* 4554 */ addiu  $a3, $s0, 0x3BC
/* 4558 */ jalr   $t9
/* 455C */ nop
/* 4560 */ lw     $gp, 0x28($sp)
/* 4564 */ sw     $zero, 0x10($sp)
/* 4568 */ sw     $zero, 0x14($sp)
/* 456C */ lw     $t2, GOT_gDLL_amsfx($gp)
/* 4570 */ sw     $zero, 0x18($sp)
/* 4574 */ lw     $a0, 0x58($sp)
/* 4578 */ lw     $t2, 0x0($t2)
/* 457C */ addiu  $a1, $zero, 0x28E
/* 4580 */ addiu  $a2, $zero, 0x7F
/* 4584 */ lw     $t3, 0x0($t2)
/* 4588 */ or     $a3, $zero, $zero
/* 458C */ lw     $t9, 0xC($t3)  # gDLL_amsfx[2]
/* 4590 */ jalr   $t9
/* 4594 */ nop
/* 4598 */ lw     $gp, 0x28($sp)
/* 459C */ lw     $t4, 0x3C4($s0)
.L45A0:
/* 45A0 */ bnel   $t4, $zero, .L45E4
/* 45A4 */ lw     $a0, 0x3BC($s0)
/* 45A8 */ lw     $t5, GOT_gDLL_amsfx($gp)
/* 45AC */ sw     $zero, 0x10($sp)
/* 45B0 */ sw     $zero, 0x14($sp)
/* 45B4 */ lw     $t5, 0x0($t5)
/* 45B8 */ sw     $zero, 0x18($sp)
/* 45BC */ lw     $a0, 0x58($sp)
/* 45C0 */ lw     $t6, 0x0($t5)
/* 45C4 */ addiu  $a1, $zero, 0x50C
/* 45C8 */ addiu  $a2, $zero, 0x7F
/* 45CC */ lw     $t9, 0xC($t6)  # gDLL_amsfx[2]
/* 45D0 */ addiu  $a3, $s0, 0x3C4
/* 45D4 */ jalr   $t9
/* 45D8 */ nop
/* 45DC */ lw     $gp, 0x28($sp)
/* 45E0 */ lw     $a0, 0x3BC($s0)
.L45E4:
/* 45E4 */ lui    $at, 0x3A00
/* 45E8 */ beql   $a0, $zero, .L4778
/* 45EC */ lw     $a0, 0x3C4($s0)
/* 45F0 */ lwc1   $f16, 0x398($s0)
/* 45F4 */ mtc1   $at, $f18
/* 45F8 */ lw     $t7, GOT_gDLL_amsfx($gp)
/* 45FC */ lui    $at, 0x3F00
/* 4600 */ mul.s  $f6, $f16, $f18
/* 4604 */ lw     $t7, 0x0($t7)
/* 4608 */ mtc1   $at, $f8
/* 460C */ lw     $t8, 0x0($t7)
/* 4610 */ add.s  $f4, $f6, $f8
/* 4614 */ lw     $t9, 0x18($t8)  # gDLL_amsfx[5]
/* 4618 */ mfc1   $a1, $f4
/* 461C */ jalr   $t9
/* 4620 */ nop
/* 4624 */ lw     $t0, 0x64($sp)
/* 4628 */ lw     $gp, 0x28($sp)
/* 462C */ addiu  $a1, $zero, 0x1
/* 4630 */ slti   $at, $t0, 0x6
/* 4634 */ bnel   $at, $zero, .L4658
/* 4638 */ lui    $at, 0x425C
/* 463C */ lw     $at, GOT_D_8008C958($gp)
/* 4640 */ lwc1   $f10, 0x398($s0)
/* 4644 */ lwc1   $f16, 0x0($at)
/* 4648 */ add.s  $f18, $f10, $f16
/* 464C */ b      .L46AC
/* 4650 */ swc1   $f18, 0x398($s0)
/* 4654 */ lui    $at, 0x425C
.L4658:
/* 4658 */ mtc1   $at, $f6
/* 465C */ lwc1   $f0, 0x398($s0)
/* 4660 */ lui    $at, 0x3F00
/* 4664 */ c.lt.s $f6, $f0
/* 4668 */ nop
/* 466C */ bc1f   .L4690
/* 4670 */ nop
/* 4674 */ mtc1   $at, $f8
/* 4678 */ lw     $at, GOT_D_8008C958($gp)
/* 467C */ lwc1   $f4, 0x0($at)
/* 4680 */ mul.s  $f10, $f8, $f4
/* 4684 */ sub.s  $f16, $f0, $f10
/* 4688 */ b      .L46AC
/* 468C */ swc1   $f16, 0x398($s0)
.L4690:
/* 4690 */ lw     $at, GOT_ro($gp)
/* 4694 */ lwc1   $f18, %lo(ro_140)($at)
/* 4698 */ lw     $at, GOT_D_8008C958($gp)
/* 469C */ lwc1   $f6, 0x0($at)
/* 46A0 */ mul.s  $f8, $f18, $f6
/* 46A4 */ add.s  $f4, $f0, $f8
/* 46A8 */ swc1   $f4, 0x398($s0)
.L46AC:
/* 46AC */ lui    $at, 0x42B4
/* 46B0 */ mtc1   $at, $f2
/* 46B4 */ lwc1   $f0, 0x398($s0)
/* 46B8 */ lui    $at, 0x4F00
/* 46BC */ c.lt.s $f2, $f0
/* 46C0 */ nop
/* 46C4 */ bc1fl  .L46D8
/* 46C8 */ cfc1   $t1, $31
/* 46CC */ swc1   $f2, 0x398($s0)
/* 46D0 */ lwc1   $f0, 0x398($s0)
/* 46D4 */ cfc1   $t1, $31
.L46D8:
/* 46D8 */ ctc1   $a1, $31
/* 46DC */ lw     $a0, 0x3BC($s0)
/* 46E0 */ cvt.w.s $f10, $f0
/* 46E4 */ cfc1   $a1, $31
/* 46E8 */ nop
/* 46EC */ andi   $a1, $a1, 0x78
/* 46F0 */ beql   $a1, $zero, .L4740
/* 46F4 */ mfc1   $a1, $f10
/* 46F8 */ mtc1   $at, $f10
/* 46FC */ addiu  $a1, $zero, 0x1
/* 4700 */ sub.s  $f10, $f0, $f10
/* 4704 */ ctc1   $a1, $31
/* 4708 */ nop
/* 470C */ cvt.w.s $f10, $f10
/* 4710 */ cfc1   $a1, $31
/* 4714 */ nop
/* 4718 */ andi   $a1, $a1, 0x78
/* 471C */ bnez   $a1, .L4734
/* 4720 */ nop
/* 4724 */ mfc1   $a1, $f10
/* 4728 */ lui    $at, 0x8000
/* 472C */ b      .L474C
/* 4730 */ or     $a1, $a1, $at
.L4734:
/* 4734 */ b      .L474C
/* 4738 */ addiu  $a1, $zero, -0x1
/* 473C */ mfc1   $a1, $f10
.L4740:
/* 4740 */ nop
/* 4744 */ bltz   $a1, .L4734
/* 4748 */ nop
.L474C:
/* 474C */ lw     $t3, GOT_gDLL_amsfx($gp)
/* 4750 */ ctc1   $t1, $31
/* 4754 */ andi   $t2, $a1, 0xFF
/* 4758 */ lw     $t3, 0x0($t3)
/* 475C */ or     $a1, $t2, $zero
/* 4760 */ lw     $t4, 0x0($t3)
/* 4764 */ lw     $t9, 0x14($t4)  # gDLL_amsfx[4]
/* 4768 */ jalr   $t9
/* 476C */ nop
/* 4770 */ lw     $gp, 0x28($sp)
/* 4774 */ lw     $a0, 0x3C4($s0)
.L4778:
/* 4778 */ lui    $at, 0x4296
/* 477C */ beql   $a0, $zero, .L4910
/* 4780 */ lw     $t3, 0x2F4($s0)
/* 4784 */ lwc1   $f16, 0x394($s0)
/* 4788 */ mtc1   $at, $f18
/* 478C */ lw     $t5, GOT_gDLL_amsfx($gp)
/* 4790 */ lw     $at, GOT_ro($gp)
/* 4794 */ div.s  $f6, $f16, $f18
/* 4798 */ lw     $t5, 0x0($t5)
/* 479C */ lwc1   $f8, %lo(ro_144)($at)
/* 47A0 */ lw     $t6, 0x0($t5)
/* 47A4 */ lw     $t9, 0x18($t6)  # gDLL_amsfx[5]
/* 47A8 */ add.s  $f4, $f6, $f8
/* 47AC */ mfc1   $a1, $f4
/* 47B0 */ jalr   $t9
/* 47B4 */ nop
/* 47B8 */ lw     $t7, 0x64($sp)
/* 47BC */ lw     $gp, 0x28($sp)
/* 47C0 */ addiu  $a1, $zero, 0x1
/* 47C4 */ slti   $at, $t7, 0x6
/* 47C8 */ bnel   $at, $zero, .L47FC
/* 47CC */ lui    $at, 0x3F00
/* 47D0 */ mtc1   $t7, $f10
/* 47D4 */ lw     $at, GOT_ro($gp)
/* 47D8 */ cvt.s.w $f16, $f10
/* 47DC */ lwc1   $f18, %lo(ro_148)($at)
/* 47E0 */ lui    $at, 0x4170
/* 47E4 */ mtc1   $at, $f8
/* 47E8 */ mul.s  $f6, $f16, $f18
/* 47EC */ add.s  $f4, $f6, $f8
/* 47F0 */ b      .L4838
/* 47F4 */ swc1   $f4, 0x394($s0)
/* 47F8 */ lui    $at, 0x3F00
.L47FC:
/* 47FC */ mtc1   $at, $f10
/* 4800 */ lw     $at, GOT_D_8008C958($gp)
/* 4804 */ lwc1   $f0, 0x394($s0)
/* 4808 */ lwc1   $f16, 0x0($at)
/* 480C */ mul.s  $f2, $f10, $f16
/* 4810 */ c.lt.s $f2, $f0
/* 4814 */ nop
/* 4818 */ bc1fl  .L4830
/* 481C */ mtc1   $zero, $f6
/* 4820 */ sub.s  $f18, $f0, $f2
/* 4824 */ b      .L4838
/* 4828 */ swc1   $f18, 0x394($s0)
/* 482C */ mtc1   $zero, $f6
.L4830:
/* 4830 */ nop
/* 4834 */ swc1   $f6, 0x394($s0)
.L4838:
/* 4838 */ lui    $at, 0x42FE
/* 483C */ mtc1   $at, $f8
/* 4840 */ lwc1   $f0, 0x394($s0)
/* 4844 */ lui    $at, 0x42FE
/* 4848 */ c.lt.s $f8, $f0
/* 484C */ nop
/* 4850 */ bc1fl  .L486C
/* 4854 */ cfc1   $t8, $31
/* 4858 */ mtc1   $at, $f4
/* 485C */ nop
/* 4860 */ swc1   $f4, 0x394($s0)
/* 4864 */ lwc1   $f0, 0x394($s0)
/* 4868 */ cfc1   $t8, $31
.L486C:
/* 486C */ ctc1   $a1, $31
/* 4870 */ lw     $a0, 0x3C4($s0)
/* 4874 */ lui    $at, 0x4F00
/* 4878 */ cvt.w.s $f10, $f0
/* 487C */ cfc1   $a1, $31
/* 4880 */ nop
/* 4884 */ andi   $a1, $a1, 0x78
/* 4888 */ beql   $a1, $zero, .L48D8
/* 488C */ mfc1   $a1, $f10
/* 4890 */ mtc1   $at, $f10
/* 4894 */ addiu  $a1, $zero, 0x1
/* 4898 */ sub.s  $f10, $f0, $f10
/* 489C */ ctc1   $a1, $31
/* 48A0 */ nop
/* 48A4 */ cvt.w.s $f10, $f10
/* 48A8 */ cfc1   $a1, $31
/* 48AC */ nop
/* 48B0 */ andi   $a1, $a1, 0x78
/* 48B4 */ bnez   $a1, .L48CC
/* 48B8 */ nop
/* 48BC */ mfc1   $a1, $f10
/* 48C0 */ lui    $at, 0x8000
/* 48C4 */ b      .L48E4
/* 48C8 */ or     $a1, $a1, $at
.L48CC:
/* 48CC */ b      .L48E4
/* 48D0 */ addiu  $a1, $zero, -0x1
/* 48D4 */ mfc1   $a1, $f10
.L48D8:
/* 48D8 */ nop
/* 48DC */ bltz   $a1, .L48CC
/* 48E0 */ nop
.L48E4:
/* 48E4 */ lw     $t1, GOT_gDLL_amsfx($gp)
/* 48E8 */ ctc1   $t8, $31
/* 48EC */ andi   $t0, $a1, 0xFF
/* 48F0 */ lw     $t1, 0x0($t1)
/* 48F4 */ or     $a1, $t0, $zero
/* 48F8 */ lw     $t2, 0x0($t1)
/* 48FC */ lw     $t9, 0x14($t2)  # gDLL_amsfx[4]
/* 4900 */ jalr   $t9
/* 4904 */ nop
/* 4908 */ lw     $gp, 0x28($sp)
/* 490C */ lw     $t3, 0x2F4($s0)
.L4910:
/* 4910 */ bnel   $t3, $zero, .L4938
/* 4914 */ lw     $t4, 0x2F8($s0)
/* 4918 */ lw     $t9, GOT_dllLoad($gp)
/* 491C */ addiu  $a0, $zero, 0x1025
/* 4920 */ addiu  $a1, $zero, 0x1
/* 4924 */ jalr   $t9
/* 4928 */ nop
/* 492C */ lw     $gp, 0x28($sp)
/* 4930 */ sw     $v0, 0x2F4($s0)
/* 4934 */ lw     $t4, 0x2F8($s0)
.L4938:
/* 4938 */ bnel   $t4, $zero, .L4960
/* 493C */ lh     $t5, 0x3EA($s0)
/* 4940 */ lw     $t9, GOT_dllLoad($gp)
/* 4944 */ addiu  $a0, $zero, 0x1026
/* 4948 */ addiu  $a1, $zero, 0x1
/* 494C */ jalr   $t9
/* 4950 */ nop
/* 4954 */ lw     $gp, 0x28($sp)
/* 4958 */ sw     $v0, 0x2F8($s0)
/* 495C */ lh     $t5, 0x3EA($s0)
.L4960:
/* 4960 */ bgtz   $t5, .L4B0C
/* 4964 */ nop
/* 4968 */ lw     $at, GOT_ro($gp)
/* 496C */ lw     $t6, 0x64($sp)
/* 4970 */ lwc1   $f16, %lo(ro_14C)($at)
/* 4974 */ slti   $at, $t6, 0xB
/* 4978 */ bnez   $at, .L49E0
/* 497C */ swc1   $f16, 0x54($sp)
/* 4980 */ mtc1   $t6, $f18
/* 4984 */ lw     $at, GOT_ro($gp)
/* 4988 */ addiu  $t7, $zero, -0x1
/* 498C */ cvt.s.w $f6, $f18
/* 4990 */ lwc1   $f8, %lo(ro_150)($at)
/* 4994 */ lw     $at, GOT_ro($gp)
/* 4998 */ addiu  $t8, $sp, 0x54
/* 499C */ sw     $t8, 0x14($sp)
/* 49A0 */ lwc1   $f10, %lo(ro_154)($at)
/* 49A4 */ mul.s  $f4, $f8, $f6
/* 49A8 */ swc1   $f6, 0x54($sp)
/* 49AC */ sw     $t7, 0x10($sp)
/* 49B0 */ lw     $a0, 0x58($sp)
/* 49B4 */ or     $a1, $zero, $zero
/* 49B8 */ or     $a2, $zero, $zero
/* 49BC */ addiu  $a3, $zero, 0x404
/* 49C0 */ add.s  $f16, $f4, $f10
/* 49C4 */ swc1   $f16, 0x54($sp)
/* 49C8 */ lw     $t0, 0x2F4($s0)
/* 49CC */ lw     $t1, 0x0($t0)
/* 49D0 */ lw     $t9, 0x4($t1)
/* 49D4 */ jalr   $t9
/* 49D8 */ nop
/* 49DC */ lw     $gp, 0x28($sp)
.L49E0:
/* 49E0 */ addiu  $t2, $zero, 0x1E
/* 49E4 */ sh     $t2, 0x3EA($s0)
/* 49E8 */ lw     $t3, 0x58($sp)
/* 49EC */ lwc1   $f18, 0x60($sp)
/* 49F0 */ lh     $v0, 0x4($t3)
/* 49F4 */ slti   $at, $v0, 0x3E9
/* 49F8 */ bnez   $at, .L4A80
/* 49FC */ lui    $at, 0xBF80
/* 4A00 */ mtc1   $at, $f8
/* 4A04 */ nop
/* 4A08 */ c.lt.s $f18, $f8
/* 4A0C */ nop
/* 4A10 */ bc1fl  .L4A84
/* 4A14 */ slti   $at, $v0, -0x3E8
/* 4A18 */ mtc1   $v0, $f6
/* 4A1C */ lui    $at, 0x45FA
/* 4A20 */ mtc1   $at, $f10
/* 4A24 */ cvt.s.w $f4, $f6
/* 4A28 */ lw     $at, GOT_ro($gp)
/* 4A2C */ addiu  $t4, $zero, -0x1
/* 4A30 */ sw     $t4, 0x10($sp)
/* 4A34 */ lwc1   $f6, %lo(ro_158)($at)
/* 4A38 */ neg.s  $f8, $f18
/* 4A3C */ div.s  $f16, $f4, $f10
/* 4A40 */ sw     $zero, 0x14($sp)
/* 4A44 */ or     $a0, $t3, $zero
/* 4A48 */ or     $a1, $zero, $zero
/* 4A4C */ addiu  $a2, $sp, 0x3C
/* 4A50 */ addiu  $a3, $zero, 0x404
/* 4A54 */ div.s  $f4, $f8, $f6
/* 4A58 */ swc1   $f16, 0x44($sp)
/* 4A5C */ mul.s  $f10, $f16, $f4
/* 4A60 */ swc1   $f10, 0x44($sp)
/* 4A64 */ lw     $t5, 0x2F8($s0)
/* 4A68 */ lw     $t6, 0x0($t5)
/* 4A6C */ lw     $t9, 0x4($t6)
/* 4A70 */ jalr   $t9
/* 4A74 */ nop
/* 4A78 */ b      .L4B0C
/* 4A7C */ lw     $gp, 0x28($sp)
.L4A80:
/* 4A80 */ slti   $at, $v0, -0x3E8
.L4A84:
/* 4A84 */ beqz   $at, .L4B0C
/* 4A88 */ lwc1   $f18, 0x60($sp)
/* 4A8C */ lui    $at, 0xBF80
/* 4A90 */ mtc1   $at, $f8
/* 4A94 */ nop
/* 4A98 */ c.lt.s $f18, $f8
/* 4A9C */ nop
/* 4AA0 */ bc1f   .L4B0C
/* 4AA4 */ nop
/* 4AA8 */ mtc1   $v0, $f6
/* 4AAC */ lui    $at, 0xC5FA
/* 4AB0 */ mtc1   $at, $f4
/* 4AB4 */ cvt.s.w $f16, $f6
/* 4AB8 */ lw     $at, GOT_ro($gp)
/* 4ABC */ addiu  $t7, $zero, -0x1
/* 4AC0 */ sw     $t7, 0x10($sp)
/* 4AC4 */ lwc1   $f6, %lo(ro_15C)($at)
/* 4AC8 */ neg.s  $f8, $f18
/* 4ACC */ div.s  $f10, $f16, $f4
/* 4AD0 */ sw     $zero, 0x14($sp)
/* 4AD4 */ lw     $a0, 0x58($sp)
/* 4AD8 */ addiu  $a1, $zero, 0x1
/* 4ADC */ addiu  $a2, $sp, 0x3C
/* 4AE0 */ addiu  $a3, $zero, 0x404
/* 4AE4 */ div.s  $f16, $f8, $f6
/* 4AE8 */ swc1   $f10, 0x44($sp)
/* 4AEC */ mul.s  $f4, $f10, $f16
/* 4AF0 */ swc1   $f4, 0x44($sp)
/* 4AF4 */ lw     $t8, 0x2F8($s0)
/* 4AF8 */ lw     $t0, 0x0($t8)
/* 4AFC */ lw     $t9, 0x4($t0)
/* 4B00 */ jalr   $t9
/* 4B04 */ nop
/* 4B08 */ lw     $gp, 0x28($sp)
.L4B0C:
/* 4B0C */ lw     $t2, GOT_D_8008C950($gp)
/* 4B10 */ lh     $t1, 0x3EA($s0)
/* 4B14 */ lbu    $t2, 0x0($t2)
/* 4B18 */ subu   $t3, $t1, $t2
/* 4B1C */ sh     $t3, 0x3EA($s0)
/* 4B20 */ lw     $ra, 0x2C($sp)
/* 4B24 */ lw     $s0, 0x24($sp)
/* 4B28 */ jr     $ra
/* 4B2C */ addiu  $sp, $sp, 0x58

# same code as IMSnow_emptyExport20: does nothing
# export 20
glabel CRSnow_emptyExport20
/* 4B30 */ sw     $a0, 0x0($sp)
/* 4B34 */ sw     $a1, 0x4($sp)
/* 4B38 */ sw     $a2, 0x8($sp)
/* 4B3C */ jr     $ra
/* 4B40 */ nop
/* 4B44 */ nop
/* 4B48 */ nop
/* 4B4C */ nop

dll_rodata
ro_0:
    .asciz " FInished Is SEt for Some Reason \n"
    .balign 4
    .asciz " FInished Is SEt for Some Reason \n"
    .balign 4
ro_48:
    .asciz " FUEL AMT %i \n"
    .balign 4
ro_58:
    .asciz " \tRAN OUT OF FUEL \t"
    .balign 4
    .asciz " HIT OBJECT %i \n"
    .balign 4
    .asciz " Bike Can Mount %i "
    .balign 4
    .asciz "tracks %d\n"
    .balign 4
    .asciz "ident %d\n"
    .balign 4
ro_AC:
    .asciz " YJOY %i "
    .balign 4
ro_B8:
    .word 0x40333333  # 2.8f
ro_BC:
    .word 0x40333333  # 2.8f
ro_C0:
    .word 0x3DCCCCCD  # 0.1f
ro_C4:
    .word 0x3F733333  # 0.95f
ro_C8:
    .word 0x3DCCCCCD  # 0.1f
ro_CC:
    .word 0x3C23D70A  # 0.01f
ro_D0:
    .word 0x3E4CCCCD  # 0.2f
ro_D4:
    .word 0x3F6FFFFF  # 0.9375f
ro_D8:
    .word 0x40933333  # 4.6f
ro_DC:
    .word 0x451C4000  # 2500f
ro_E0:
    .word 0x3E4CCCCD  # 0.2f
ro_E4:
    .word 0xC0066666  # -2.1f
ro_E8:
    .word 0xBF99999A  # -1.2f
ro_EC:
    .word 0x3DCCCCCD  # 0.1f
ro_F0:
    .word 0x3C888885  # 0.0166667f
ro_F4:
    .word 0x3C888885  # 0.0166667f
ro_F8:
    .word 0x3C888885  # 0.0166667f
ro_FC:
    .word 0x3F888889  # 1.06667f
ro_100:
    .word 0x3F6FFFFF  # 0.9375f
ro_104:
    .word 0x3D4CCCCD  # 0.05f
ro_108:
    .word 0x3D886595  # 0.0666f
ro_10C:
    .word 0xC0B9999A  # -5.8f
ro_110:
    .word 0x3F888889  # 1.06667f
ro_114:
    .word 0x3F6FFFFF  # 0.9375f
ro_118:
    .word 0x3D4CCCCD  # 0.05f
ro_11C:
    .word 0x3D886595  # 0.0666f
ro_120:
    .word 0x3F4CCCCD  # 0.8f
ro_124:
    .word 0x40933333  # 4.6f
ro_128:
    .word 0x3F6FFFFF  # 0.9375f
ro_12C:
    .word 0x3CA3D70A  # 0.02f
ro_130:
    .word 0x4139999A  # 11.6f
ro_134:
    .word 0x3DCCCCCD  # 0.1f
ro_138:
    .word 0x46EA6000  # 30000f
ro_13C:
    .word 0x3DCCCCCD  # 0.1f
ro_140:
    .word 0x3E4CCCCD  # 0.2f
ro_144:
    .word 0x3E4CCCCD  # 0.2f
ro_148:
    .word 0x3F19999A  # 0.6f
ro_14C:
    .word 0x3F333333  # 0.7f
ro_150:
    .word 0x3C23D70A  # 0.01f
ro_154:
    .word 0x3DCCCCCD  # 0.1f
ro_158:
    .word 0x40733333  # 3.8f
ro_15C:
    .word 0x40733333  # 3.8f

dll_data
data_0:
    .word 0x04970498
    .word 0x049C0479
    .word 0x077E077F
data_C:
    .word 0x00030C60
    .word 0x00030C60
    .word 0x00030C60
    .word 0x00034DD3
    .word 0x00034DC7
    .word 0x00034DC9
data_24:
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
data_54:
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
data_64:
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
data_A0:
    .word 0x40A00000  # 5f
    .word 0x40800000  # 4f
    .word 0x40800000  # 4f
    .word 0x40900000  # 4.5f
    .word 0x40900000  # 4.5f
    .word 0xC0A00000  # -5f
    .word 0x00000000
    .word 0x00000000
    .word 0x40A00000  # 5f
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x40000201  # 2.00012f
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x40010203  # 2.01575f
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
data_F0:
    .word 0x41680000  # 14.5f
    .word 0x00000000
    .word 0x41100000  # 9f
    .word 0xC1680000  # -14.5f
    .word 0x00000000
    .word 0x41100000  # 9f
data_108:
    .word 0x05050505
data_10C:
    .word 0x00000006
    .word 0x00000069
    .word 0x00000069
    .word 0x000000FF
    .word 0x00000000

dll_bss
bss_0: .space 0x4
bss_4: .space 0x4
bss_8: .space 0x8
bss_10: .space 0x18
bss_28: .space 0x4
bss_2C: .space 0x4
