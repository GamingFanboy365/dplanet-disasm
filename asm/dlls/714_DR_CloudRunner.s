# DLL 714 (id 0x81F9): DR_CloudRunner (objects: DR_CloudRunner)
# text 0x38F0, rodata 0x70, data 0x160, bss 0x70
.include "dll.inc"

dll_header 21, 1, 1
dll_ctor   DR_CloudRunner_ctor
dll_dtor   DR_CloudRunner_dtor
dll_export DR_CloudRunner_setup  # 0
dll_export DR_CloudRunner_control  # 1
dll_export DR_CloudRunner_update  # 2
dll_export DR_CloudRunner_print  # 3
dll_export DR_CloudRunner_free  # 4
dll_export DR_CloudRunner_getModelFlags  # 5
dll_export DR_CloudRunner_getStateSize  # 6
dll_export DR_CloudRunner_tryMount  # 7
dll_export DR_CloudRunner_getMountSide  # 8
dll_export DR_CloudRunner_getSeatPos  # 9
dll_export DR_CloudRunner_checkDismount  # 10
dll_export DR_CloudRunner_getDismountSide  # 11
dll_export DR_CloudRunner_getCameraFocus  # 12
dll_export DR_CloudRunner_getRideState  # 13
dll_export DR_CloudRunner_setRideState  # 14
dll_export DR_CloudRunner_getSteerLean  # 15
dll_export DR_CloudRunner_getRiderAnimSpeed  # 16
dll_export DR_CloudRunner_getRacePlace  # 17
dll_export DR_CloudRunner_emptyExport18  # 18
dll_export DR_CloudRunner_applyRiderMatrix  # 19
dll_export DR_CloudRunner_emptyExport20  # 20
dll_header_end

dll_got
got_import objAddObjectType, 0x10
got_import bitTableGet, 0x14
got_import menuSet, 0x18
got_import D_8008CA24, 0x1C
got_import gDLL_objfsa, 0x20
got_import texLoad, 0x24
got_import objGetPlayer, 0x28
got_import D_8008C950, 0x2C
got_import hitAddExtraObject, 0x30
got_import D_8008C958, 0x34
got_import gDLL_objcollide, 0x38
got_import objUpdateJawSound, 0x3C
got_import objLookUpdate, 0x40
got_import objBlinkEyes, 0x44
got_import joyMaskButtons, 0x48
got_import gDLL_animseq, 0x4C
got_import gDLL_amseq2, 0x50
got_import gDLL_hud, 0x54
got_import objGetAngleTo, 0x58
got_import mathRnd, 0x5C
got_import objStartJawSoundFrom, 0x60
got_import vec3fDistanceXZ, 0x64
got_import gDLL_gameplay, 0x68
got_import hitTrackHeightBelow, 0x6C
got_import camGetActive, 0x70
got_import joyGetStickXAt, 0x74
got_import joyGetStickYAt, 0x78
got_import joyGetPressedAt, 0x7C
got_import joyGetButtonsAt, 0x80
got_import objGetHit, 0x84
got_import objDrawModel, 0x88
got_import objGetAttachPoint, 0x8C
got_import gDLL_amsfx, 0x90
got_import bitTableSet, 0x94
got_import objFreeObjectType, 0x98
got_import texFreeTexture, 0x9C
got_import menuUnset, 0xA0
got_import vec3fDistance, 0xA4
got_import joyGetPressed, 0xA8
got_import objGetNearestType, 0xAC
got_import mtxfFromTransform, 0xB0
got_import mtxfTransformPoint, 0xB4
got_import objGetAttachMatrix, 0xB8
got_import objGetDefPoint, 0xBC
got_import mtxfMulAffine, 0xC0
got_import objSetNextMatrix, 0xC4
got_import objHitsOn, 0xC8
got_import objHitsOff, 0xCC
got_import hitTrackHeightNearest, 0xD0
got_import objSetAnim, 0xD4
got_import sqrtf, 0xD8
got_import vec3fRotate, 0xDC
got_import vec3fNormalise, 0xE0
got_import arctan2f, 0xE4
got_import objMove, 0xE8
got_import objNewPlacement, 0xEC
got_import objSetupObject, 0xF0
got_import gDLL_partfx, 0xF4
got_import voxWorldToCell, 0xF8
got_import voxLineOfSight, 0xFC
got_import voxCellToWorld, 0x100
dll_gp_relocs
    .word DR_CloudRunner_fillStateTable
    .word DR_CloudRunner_ctor
    .word DR_CloudRunner_setup
    .word DR_CloudRunner_control
    .word DR_CloudRunner_unloadFarFromPlayer
    .word DR_CloudRunner_placeShadow
    .word DR_CloudRunner_runStates
    .word DR_CloudRunner_update
    .word DR_CloudRunner_print
    .word DR_CloudRunner_free
    .word DR_CloudRunner_tryMount
    .word DR_CloudRunner_checkDismount
    .word DR_CloudRunner_getCameraFocus
    .word DR_CloudRunner_setRideState
    .word DR_CloudRunner_getSteerLean
    .word DR_CloudRunner_getRiderAnimSpeed
    .word DR_CloudRunner_applyRiderMatrix
    .word DR_CloudRunner_seqCallback
    .word DR_CloudRunner_stopMoving
    .word DR_CloudRunner_stateStart
    .word DR_CloudRunner_stateCaged
    .word DR_CloudRunner_stateStand
    .word DR_CloudRunner_stateExhausted
    .word DR_CloudRunner_stateFly
    .word DR_CloudRunner_stateShoot
    .word DR_CloudRunner_stateHurt
    .word DR_CloudRunner_stateDead
    .word DR_CloudRunner_fireShot
    .word DR_CloudRunner_setCollisionShape
    .word DR_CloudRunner_createHelperD4
    .word DR_CloudRunner_animEvents
dll_data_relocs
dll_got_end

dll_text

# called by ctor: writes the 8 state functions into the table
glabel DR_CloudRunner_fillStateTable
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
/* 0038 */ lw     $at, GOT_bss($gp)
/* 003C */ addiu  $t6, $t6, %lo(DR_CloudRunner_stateStart)
/* 0040 */ addiu  $t7, $t7, %lo(DR_CloudRunner_stateCaged)
/* 0044 */ addiu  $t8, $t8, %lo(DR_CloudRunner_stateStand)
/* 0048 */ addiu  $t9, $t9, %lo(DR_CloudRunner_stateExhausted)
/* 004C */ addiu  $t0, $t0, %lo(DR_CloudRunner_stateFly)
/* 0050 */ addiu  $t1, $t1, %lo(DR_CloudRunner_stateShoot)
/* 0054 */ addiu  $t2, $t2, %lo(DR_CloudRunner_stateHurt)
/* 0058 */ addiu  $t3, $t3, %lo(DR_CloudRunner_stateDead)
/* 005C */ sw     $t6, 0x0($v0)
/* 0060 */ sw     $t7, 0x4($v0)
/* 0064 */ sw     $t8, 0x8($v0)
/* 0068 */ sw     $t9, 0xC($v0)
/* 006C */ sw     $t0, 0x10($v0)
/* 0070 */ sw     $t1, 0x14($v0)
/* 0074 */ sw     $t2, 0x18($v0)
/* 0078 */ sw     $t3, 0x1C($v0)
/* 007C */ addiu  $t4, $t4, %lo(DR_CloudRunner_emptyState)
/* 0080 */ sw     $t4, %lo(bss_20)($at)
/* 0084 */ jr     $ra
/* 0088 */ nop

glabel DR_CloudRunner_ctor
/* 008C */ lui    $gp, 0x0
/* 0090 */ ori    $gp, $gp, 0x0
/* 0094 */ nop
/* 0098 */ addiu  $sp, $sp, -0x20
/* 009C */ sw     $ra, 0x1C($sp)
/* 00A0 */ sw     $gp, 0x18($sp)
/* 00A4 */ sw     $a0, 0x20($sp)
/* 00A8 */ lw     $t9, GOT_text($gp)
/* 00AC */ addiu  $t9, $t9, %lo(DR_CloudRunner_fillStateTable)
/* 00B0 */ jalr   $t9
/* 00B4 */ nop
/* 00B8 */ lw     $gp, 0x18($sp)
/* 00BC */ lw     $ra, 0x1C($sp)
/* 00C0 */ addiu  $sp, $sp, 0x20
/* 00C4 */ jr     $ra
/* 00C8 */ nop

glabel DR_CloudRunner_dtor
/* 00CC */ sw     $a0, 0x0($sp)
/* 00D0 */ jr     $ra
/* 00D4 */ nop

# export 0
glabel DR_CloudRunner_setup
/* 00D8 */ lui    $gp, 0x0
/* 00DC */ ori    $gp, $gp, 0x0
/* 00E0 */ nop
/* 00E4 */ addiu  $sp, $sp, -0x58
/* 00E8 */ sw     $s0, 0x20($sp)
/* 00EC */ or     $s0, $a0, $zero
/* 00F0 */ sw     $ra, 0x2C($sp)
/* 00F4 */ sw     $gp, 0x28($sp)
/* 00F8 */ sw     $s1, 0x24($sp)
/* 00FC */ sw     $a1, 0x5C($sp)
/* 0100 */ sw     $a2, 0x60($sp)
/* 0104 */ lw     $t6, 0x5C($sp)
/* 0108 */ lw     $t9, GOT_text($gp)
/* 010C */ or     $a0, $s0, $zero
/* 0110 */ lb     $t7, 0x18($t6)
/* 0114 */ addiu  $t9, $t9, %lo(DR_CloudRunner_seqCallback)
/* 0118 */ sw     $t9, 0xBC($s0)
/* 011C */ sll    $t8, $t7, 8
/* 0120 */ sh     $t8, 0x0($s0)
/* 0124 */ lw     $t9, GOT_objAddObjectType($gp)
/* 0128 */ addiu  $a1, $zero, 0xB
/* 012C */ jalr   $t9
/* 0130 */ nop
/* 0134 */ lw     $t0, 0x5C($sp)
/* 0138 */ lw     $s1, 0xB8($s0)
/* 013C */ lw     $gp, 0x28($sp)
/* 0140 */ lb     $t1, 0x19($t0)
/* 0144 */ addiu  $t2, $zero, 0x5
/* 0148 */ sh     $t2, 0x90E($s1)
/* 014C */ sb     $t1, 0x914($s1)
/* 0150 */ lw     $t9, GOT_bitTableGet($gp)
/* 0154 */ addiu  $a0, $zero, 0x7AA
/* 0158 */ jalr   $t9
/* 015C */ nop
/* 0160 */ lw     $gp, 0x28($sp)
/* 0164 */ addiu  $t3, $zero, -0x1
/* 0168 */ sh     $v0, 0x910($s1)
/* 016C */ sb     $t3, 0x923($s1)
/* 0170 */ lw     $t9, GOT_menuSet($gp)
/* 0174 */ addiu  $a0, $zero, 0x35
/* 0178 */ jalr   $t9
/* 017C */ nop
/* 0180 */ lw     $v1, 0x64($s0)
/* 0184 */ lw     $gp, 0x28($sp)
/* 0188 */ beqz   $v1, .L1B4
/* 018C */ nop
/* 0190 */ lw     $t4, 0x30($v1)
/* 0194 */ lw     $at, GOT_ro($gp)
/* 0198 */ ori    $t5, $t4, 0xA10
/* 019C */ sw     $t5, 0x30($v1)
/* 01A0 */ lw     $v1, 0x64($s0)
/* 01A4 */ lwc1   $f6, %lo(ro_0)($at)
/* 01A8 */ lwc1   $f4, 0x0($v1)
/* 01AC */ mul.s  $f8, $f4, $f6
/* 01B0 */ swc1   $f8, 0x2C($v1)
.L1B4:
/* 01B4 */ lw     $t9, GOT_bitTableGet($gp)
/* 01B8 */ addiu  $a0, $zero, 0x7A9
/* 01BC */ jalr   $t9
/* 01C0 */ nop
/* 01C4 */ beqz   $v0, .L210
/* 01C8 */ lw     $gp, 0x28($sp)
/* 01CC */ lw     $t6, GOT_D_8008CA24($gp)
/* 01D0 */ addiu  $a0, $v0, 0x13
/* 01D4 */ addiu  $a1, $sp, 0x34
/* 01D8 */ lw     $t6, 0x4($t6)
/* 01DC */ lw     $t7, 0x0($t6)
/* 01E0 */ lw     $t9, 0x20($t7)
/* 01E4 */ jalr   $t9
/* 01E8 */ nop
/* 01EC */ lwc1   $f10, 0x40($sp)
/* 01F0 */ lw     $gp, 0x28($sp)
/* 01F4 */ swc1   $f10, 0xC($s0)
/* 01F8 */ lwc1   $f16, 0x44($sp)
/* 01FC */ swc1   $f16, 0x10($s0)
/* 0200 */ lwc1   $f18, 0x48($sp)
/* 0204 */ swc1   $f18, 0x14($s0)
/* 0208 */ lh     $t8, 0x34($sp)
/* 020C */ sh     $t8, 0x0($s0)
.L210:
/* 0210 */ lw     $t0, GOT_gDLL_objfsa($gp)
/* 0214 */ or     $a0, $s0, $zero
/* 0218 */ or     $a1, $s1, $zero
/* 021C */ lw     $t0, 0x0($t0)
/* 0220 */ addiu  $a2, $zero, 0x8
/* 0224 */ addiu  $a3, $zero, 0x1
/* 0228 */ lw     $t1, 0x0($t0)
/* 022C */ lw     $t9, 0x4($t1)  # gDLL_objfsa[0]
/* 0230 */ jalr   $t9
/* 0234 */ nop
/* 0238 */ lw     $gp, 0x28($sp)
/* 023C */ lw     $a2, 0x920($s1)
/* 0240 */ or     $a0, $s0, $zero
/* 0244 */ lw     $at, GOT_ro($gp)
/* 0248 */ lw     $t9, GOT_text($gp)
/* 024C */ sll    $t2, $a2, 2
/* 0250 */ lwc1   $f4, %lo(ro_4)($at)
/* 0254 */ srl    $t3, $t2, 31
/* 0258 */ addiu  $t9, $t9, %lo(DR_CloudRunner_setCollisionShape)
/* 025C */ andi   $a2, $t3, 0xFF
/* 0260 */ or     $a1, $s1, $zero
/* 0264 */ jalr   $t9
/* 0268 */ swc1   $f4, 0x29C($s1)
/* 026C */ lw     $gp, 0x28($sp)
/* 0270 */ addiu  $a1, $s1, 0x394
/* 0274 */ addiu  $t5, $zero, 0x1
/* 0278 */ lw     $t6, GOT_D_8008CA24($gp)
/* 027C */ sw     $t5, 0x10($sp)
/* 0280 */ sw     $a1, 0x30($sp)
/* 0284 */ lw     $t6, 0x4($t6)
/* 0288 */ or     $a0, $s0, $zero
/* 028C */ addiu  $a2, $zero, -0x11C7
/* 0290 */ lw     $t7, 0x0($t6)
/* 0294 */ addiu  $a3, $zero, 0x1555
/* 0298 */ lw     $t9, 0xC($t7)
/* 029C */ jalr   $t9
/* 02A0 */ nop
/* 02A4 */ lw     $gp, 0x28($sp)
/* 02A8 */ lw     $a0, 0x30($sp)
/* 02AC */ addiu  $a1, $zero, 0x12C
/* 02B0 */ lw     $t8, GOT_D_8008CA24($gp)
/* 02B4 */ addiu  $a2, $zero, 0x78
/* 02B8 */ lw     $t8, 0x4($t8)
/* 02BC */ lw     $t0, 0x0($t8)
/* 02C0 */ lw     $t9, 0x18($t0)
/* 02C4 */ jalr   $t9
/* 02C8 */ nop
/* 02CC */ lw     $gp, 0x28($sp)
/* 02D0 */ addiu  $a0, $zero, 0x156
/* 02D4 */ lw     $t9, GOT_texLoad($gp)
/* 02D8 */ jalr   $t9
/* 02DC */ nop
/* 02E0 */ lw     $gp, 0x28($sp)
/* 02E4 */ addiu  $a0, $zero, 0x47
/* 02E8 */ lw     $t9, GOT_texLoad($gp)
/* 02EC */ lw     $at, GOT_data($gp)
/* 02F0 */ jalr   $t9
/* 02F4 */ sw     $v0, %lo(data_18)($at)
/* 02F8 */ lw     $gp, 0x28($sp)
/* 02FC */ lw     $ra, 0x2C($sp)
/* 0300 */ lw     $at, GOT_data($gp)
/* 0304 */ sw     $v0, %lo(data_1C)($at)
/* 0308 */ lw     $s0, 0x20($sp)
/* 030C */ lw     $s1, 0x24($sp)
/* 0310 */ jr     $ra
/* 0314 */ addiu  $sp, $sp, 0x58

# export 1
glabel DR_CloudRunner_control
/* 0318 */ lui    $gp, 0x0
/* 031C */ ori    $gp, $gp, 0x0
/* 0320 */ nop
/* 0324 */ addiu  $sp, $sp, -0x60
/* 0328 */ sw     $s1, 0x20($sp)
/* 032C */ or     $s1, $a0, $zero
/* 0330 */ sw     $ra, 0x2C($sp)
/* 0334 */ sw     $gp, 0x28($sp)
/* 0338 */ sw     $s2, 0x24($sp)
/* 033C */ sw     $s0, 0x1C($sp)
/* 0340 */ lw     $t9, GOT_objGetPlayer($gp)
/* 0344 */ jalr   $t9
/* 0348 */ nop
/* 034C */ sw     $v0, 0x48($sp)
/* 0350 */ lw     $t6, 0x4C($s1)
/* 0354 */ lw     $gp, 0x28($sp)
/* 0358 */ addiu  $t7, $zero, 0x5
/* 035C */ sw     $t6, 0x44($sp)
/* 0360 */ lw     $s2, 0xB8($s1)
/* 0364 */ addiu  $at, $zero, -0x9
/* 0368 */ sw     $s2, 0x54($sp)
/* 036C */ sh     $t7, 0x90E($s2)
/* 0370 */ lbu    $t8, 0xAF($s1)
/* 0374 */ and    $t9, $t8, $at
/* 0378 */ sb     $t9, 0xAF($s1)
/* 037C */ lbu    $t0, 0x912($s2)
/* 0380 */ addiu  $at, $zero, 0x2
/* 0384 */ bne    $t0, $at, .L3EC
/* 0388 */ ori    $t2, $t9, 0x8
/* 038C */ sb     $t2, 0xAF($s1)
/* 0390 */ lw     $t4, 0x54($sp)
/* 0394 */ lw     $t5, GOT_D_8008C950($gp)
/* 0398 */ addiu  $t3, $zero, 0x1
/* 039C */ sb     $t3, 0x25B($t4)
/* 03A0 */ lbu    $t5, 0x0($t5)
/* 03A4 */ or     $s0, $zero, $zero
/* 03A8 */ blez   $t5, .L414
/* 03AC */ nop
.L3B0:
/* 03B0 */ lw     $t9, GOT_text($gp)
/* 03B4 */ or     $a0, $s1, $zero
/* 03B8 */ addiu  $a1, $zero, 0x1
/* 03BC */ addiu  $t9, $t9, %lo(DR_CloudRunner_runStates)
/* 03C0 */ jalr   $t9
/* 03C4 */ or     $a2, $s0, $zero
/* 03C8 */ lw     $gp, 0x28($sp)
/* 03CC */ addiu  $s0, $s0, 0x1
/* 03D0 */ lw     $t6, GOT_D_8008C950($gp)
/* 03D4 */ lbu    $t6, 0x0($t6)
/* 03D8 */ slt    $at, $s0, $t6
/* 03DC */ bnez   $at, .L3B0
/* 03E0 */ nop
/* 03E4 */ b      .L414
/* 03E8 */ nop
.L3EC:
/* 03EC */ lw     $t7, 0x54($sp)
/* 03F0 */ lw     $t9, GOT_text($gp)
/* 03F4 */ lw     $a1, GOT_D_8008C950($gp)
/* 03F8 */ sb     $zero, 0x25B($t7)
/* 03FC */ addiu  $t9, $t9, %lo(DR_CloudRunner_runStates)
/* 0400 */ or     $a0, $s1, $zero
/* 0404 */ addiu  $a2, $zero, -0x1
/* 0408 */ jalr   $t9
/* 040C */ lbu    $a1, 0x0($a1)
/* 0410 */ lw     $gp, 0x28($sp)
.L414:
/* 0414 */ lw     $t9, GOT_hitAddExtraObject($gp)
/* 0418 */ or     $a0, $s1, $zero
/* 041C */ jalr   $t9
/* 0420 */ nop
/* 0424 */ lb     $v0, 0x922($s2)
/* 0428 */ lw     $gp, 0x28($sp)
/* 042C */ beqz   $v0, .L454
/* 0430 */ nop
/* 0434 */ lw     $t8, GOT_D_8008C950($gp)
/* 0438 */ lbu    $t8, 0x0($t8)
/* 043C */ subu   $t9, $v0, $t8
/* 0440 */ sb     $t9, 0x922($s2)
/* 0444 */ lb     $t0, 0x922($s2)
/* 0448 */ bgez   $t0, .L454
/* 044C */ nop
/* 0450 */ sb     $zero, 0x922($s2)
.L454:
/* 0454 */ lw     $t1, GOT_gDLL_objcollide($gp)
/* 0458 */ lw     $s0, 0x54($sp)
/* 045C */ lw     $a2, GOT_D_8008C958($gp)
/* 0460 */ lw     $t1, 0x0($t1)
/* 0464 */ addiu  $s0, $s0, 0x4
/* 0468 */ or     $a1, $s0, $zero
/* 046C */ lw     $t2, 0x0($t1)
/* 0470 */ or     $a0, $s1, $zero
/* 0474 */ lw     $a2, 0x0($a2)
/* 0478 */ lw     $t9, 0x10($t2)  # gDLL_objcollide[3]
/* 047C */ jalr   $t9
/* 0480 */ nop
/* 0484 */ lw     $gp, 0x28($sp)
/* 0488 */ or     $a0, $s1, $zero
/* 048C */ or     $a1, $s0, $zero
/* 0490 */ lw     $t3, GOT_gDLL_objcollide($gp)
/* 0494 */ lw     $t3, 0x0($t3)
/* 0498 */ lw     $t4, 0x0($t3)
/* 049C */ lw     $t9, 0x14($t4)  # gDLL_objcollide[4]
/* 04A0 */ jalr   $t9
/* 04A4 */ nop
/* 04A8 */ lw     $gp, 0x28($sp)
/* 04AC */ or     $a0, $s1, $zero
/* 04B0 */ or     $a1, $s0, $zero
/* 04B4 */ lw     $t5, GOT_gDLL_objcollide($gp)
/* 04B8 */ lw     $a2, GOT_D_8008C958($gp)
/* 04BC */ lw     $t5, 0x0($t5)
/* 04C0 */ lw     $a2, 0x0($a2)
/* 04C4 */ lw     $t6, 0x0($t5)
/* 04C8 */ lw     $t9, 0x18($t6)  # gDLL_objcollide[5]
/* 04CC */ jalr   $t9
/* 04D0 */ nop
/* 04D4 */ lw     $gp, 0x28($sp)
/* 04D8 */ or     $a0, $s1, $zero
/* 04DC */ lw     $t9, GOT_text($gp)
/* 04E0 */ addiu  $t9, $t9, %lo(DR_CloudRunner_placeShadow)
/* 04E4 */ jalr   $t9
/* 04E8 */ nop
/* 04EC */ lbu    $t7, 0x912($s2)
/* 04F0 */ addiu  $at, $zero, 0x2
/* 04F4 */ lw     $gp, 0x28($sp)
/* 04F8 */ bnel   $t7, $at, .L514
/* 04FC */ lbu    $t1, 0x83D($s2)
/* 0500 */ lbu    $t8, 0x83D($s2)
/* 0504 */ ori    $t0, $t8, 0x1
/* 0508 */ b      .L51C
/* 050C */ sb     $t0, 0x83D($s2)
/* 0510 */ lbu    $t1, 0x83D($s2)
.L514:
/* 0514 */ andi   $t2, $t1, 0xFFFE
/* 0518 */ sb     $t2, 0x83D($s2)
.L51C:
/* 051C */ lw     $t3, GOT_D_8008CA24($gp)
/* 0520 */ or     $a0, $s1, $zero
/* 0524 */ addiu  $a1, $s2, 0x394
/* 0528 */ lw     $t3, 0x4($t3)
/* 052C */ lw     $t4, 0x0($t3)
/* 0530 */ lw     $t9, 0x4($t4)
/* 0534 */ jalr   $t9
/* 0538 */ nop
/* 053C */ lw     $gp, 0x28($sp)
/* 0540 */ addiu  $a1, $s2, 0x370
/* 0544 */ sw     $a1, 0x38($sp)
/* 0548 */ lw     $t9, GOT_objUpdateJawSound($gp)
/* 054C */ or     $a0, $s1, $zero
/* 0550 */ jalr   $t9
/* 0554 */ nop
/* 0558 */ lw     $gp, 0x28($sp)
/* 055C */ addiu  $s0, $s2, 0x34C
/* 0560 */ or     $a1, $s0, $zero
/* 0564 */ lw     $t9, GOT_objLookUpdate($gp)
/* 0568 */ or     $a0, $s1, $zero
/* 056C */ addiu  $a2, $zero, 0x0
/* 0570 */ jalr   $t9
/* 0574 */ nop
/* 0578 */ lw     $gp, 0x28($sp)
/* 057C */ or     $a0, $s1, $zero
/* 0580 */ or     $a1, $s0, $zero
/* 0584 */ lw     $t9, GOT_objBlinkEyes($gp)
/* 0588 */ jalr   $t9
/* 058C */ nop
/* 0590 */ lbu    $t5, 0xAF($s1)
/* 0594 */ lw     $gp, 0x28($sp)
/* 0598 */ andi   $t6, $t5, 0x1
/* 059C */ beqz   $t6, .L7B8
/* 05A0 */ nop
/* 05A4 */ lbu    $t7, 0x912($s2)
/* 05A8 */ bnez   $t7, .L7B8
/* 05AC */ nop
/* 05B0 */ lw     $t8, 0x920($s2)
/* 05B4 */ sll    $t1, $t8, 3
/* 05B8 */ bgez   $t1, .L6A0
/* 05BC */ nop
/* 05C0 */ lw     $t9, GOT_joyMaskButtons($gp)
/* 05C4 */ or     $a0, $zero, $zero
/* 05C8 */ ori    $a1, $zero, 0x8000
/* 05CC */ jalr   $t9
/* 05D0 */ nop
/* 05D4 */ lw     $t3, 0x48($sp)
/* 05D8 */ lh     $t2, 0x0($s1)
/* 05DC */ ori    $at, $zero, 0x8001
/* 05E0 */ lh     $t9, 0x0($t3)
/* 05E4 */ lw     $gp, 0x28($sp)
/* 05E8 */ subu   $v0, $t2, $t9
/* 05EC */ sll    $t5, $v0, 16
/* 05F0 */ sra    $t6, $t5, 16
/* 05F4 */ slt    $at, $t6, $at
/* 05F8 */ bnez   $at, .L600
/* 05FC */ nop
.L600:
/* 0600 */ lw     $t0, GOT_gDLL_animseq($gp)
/* 0604 */ addiu  $a0, $zero, 0x4
/* 0608 */ or     $a1, $s1, $zero
/* 060C */ lw     $t0, 0x0($t0)
/* 0610 */ addiu  $a2, $zero, -0x1
/* 0614 */ lw     $t1, 0x0($t0)
/* 0618 */ lw     $t9, 0x48($t1)  # gDLL_animseq[17]
/* 061C */ jalr   $t9
/* 0620 */ nop
/* 0624 */ lw     $gp, 0x28($sp)
/* 0628 */ lbu    $t3, 0x916($s2)
/* 062C */ lbu    $t2, 0x83D($s2)
/* 0630 */ lw     $t6, GOT_gDLL_objfsa($gp)
/* 0634 */ ori    $t4, $t3, 0x4
/* 0638 */ ori    $t5, $t2, 0x1
/* 063C */ sw     $zero, 0x868($s2)
/* 0640 */ sb     $t4, 0x916($s2)
/* 0644 */ sb     $t5, 0x83D($s2)
/* 0648 */ lw     $t6, 0x0($t6)
/* 064C */ lw     $a1, 0x54($sp)
/* 0650 */ or     $a0, $s1, $zero
/* 0654 */ lw     $t7, 0x0($t6)
/* 0658 */ addiu  $a2, $zero, 0x4
/* 065C */ lw     $t9, 0x14($t7)  # gDLL_objfsa[4]
/* 0660 */ jalr   $t9
/* 0664 */ nop
/* 0668 */ lw     $gp, 0x28($sp)
/* 066C */ sw     $zero, 0x10($sp)
/* 0670 */ or     $a0, $s1, $zero
/* 0674 */ lw     $t8, GOT_gDLL_amseq2($gp)
/* 0678 */ addiu  $a1, $zero, 0xF9
/* 067C */ or     $a2, $zero, $zero
/* 0680 */ lw     $t8, 0x0($t8)
/* 0684 */ or     $a3, $zero, $zero
/* 0688 */ lw     $t0, 0x0($t8)
/* 068C */ lw     $t9, 0x4($t0)  # gDLL_amseq2[0]
/* 0690 */ jalr   $t9
/* 0694 */ nop
/* 0698 */ b      .L844
/* 069C */ lw     $gp, 0x28($sp)
.L6A0:
/* 06A0 */ lw     $t9, GOT_joyMaskButtons($gp)
/* 06A4 */ or     $a0, $zero, $zero
/* 06A8 */ ori    $a1, $zero, 0x8000
/* 06AC */ jalr   $t9
/* 06B0 */ nop
/* 06B4 */ lw     $gp, 0x28($sp)
/* 06B8 */ addiu  $a0, $zero, 0xC1
/* 06BC */ lw     $t1, GOT_gDLL_hud($gp)
/* 06C0 */ lw     $t1, 0x0($t1)
/* 06C4 */ lw     $t3, 0x0($t1)
/* 06C8 */ lw     $t9, 0x20($t3)  # gDLL_hud[7]
/* 06CC */ jalr   $t9
/* 06D0 */ nop
/* 06D4 */ beqz   $v0, .L784
/* 06D8 */ lw     $gp, 0x28($sp)
/* 06DC */ lw     $t4, 0x54($sp)
/* 06E0 */ addiu  $at, $zero, 0x3
/* 06E4 */ lh     $t2, 0x26C($t4)
/* 06E8 */ bne    $t2, $at, .L71C
/* 06EC */ nop
/* 06F0 */ lw     $t5, GOT_gDLL_animseq($gp)
/* 06F4 */ addiu  $a0, $zero, 0x5
/* 06F8 */ or     $a1, $s1, $zero
/* 06FC */ lw     $t5, 0x0($t5)
/* 0700 */ addiu  $a2, $zero, -0x1
/* 0704 */ lw     $t6, 0x0($t5)
/* 0708 */ lw     $t9, 0x48($t6)  # gDLL_animseq[17]
/* 070C */ jalr   $t9
/* 0710 */ nop
/* 0714 */ b      .L768
/* 0718 */ lw     $gp, 0x28($sp)
.L71C:
/* 071C */ lw     $t9, GOT_objGetAngleTo($gp)
/* 0720 */ or     $a0, $s1, $zero
/* 0724 */ lw     $a1, 0x48($sp)
/* 0728 */ jalr   $t9
/* 072C */ addiu  $a2, $sp, 0x50
/* 0730 */ lw     $gp, 0x28($sp)
/* 0734 */ lh     $t7, 0x0($s1)
/* 0738 */ addiu  $a0, $zero, 0x6
/* 073C */ lw     $t0, GOT_gDLL_animseq($gp)
/* 0740 */ addu   $t8, $t7, $v0
/* 0744 */ sh     $t8, 0x0($s1)
/* 0748 */ lw     $t0, 0x0($t0)
/* 074C */ or     $a1, $s1, $zero
/* 0750 */ addiu  $a2, $zero, -0x1
/* 0754 */ lw     $t1, 0x0($t0)
/* 0758 */ lw     $t9, 0x48($t1)  # gDLL_animseq[17]
/* 075C */ jalr   $t9
/* 0760 */ nop
/* 0764 */ lw     $gp, 0x28($sp)
.L768:
/* 0768 */ lbu    $t4, 0x920($s2)
/* 076C */ lh     $t5, 0x910($s2)
/* 0770 */ ori    $t2, $t4, 0x10
/* 0774 */ addiu  $t6, $t5, 0x5
/* 0778 */ sb     $t2, 0x920($s2)
/* 077C */ b      .L7B8
/* 0780 */ sh     $t6, 0x910($s2)
.L784:
/* 0784 */ lb     $a0, 0x923($s2)
/* 0788 */ addiu  $at, $zero, -0x1
/* 078C */ beq    $a0, $at, .L7B8
/* 0790 */ nop
/* 0794 */ lw     $t7, GOT_gDLL_animseq($gp)
/* 0798 */ or     $a1, $s1, $zero
/* 079C */ addiu  $a2, $zero, -0x1
/* 07A0 */ lw     $t7, 0x0($t7)
/* 07A4 */ lw     $t8, 0x0($t7)
/* 07A8 */ lw     $t9, 0x48($t8)  # gDLL_animseq[17]
/* 07AC */ jalr   $t9
/* 07B0 */ nop
/* 07B4 */ lw     $gp, 0x28($sp)
.L7B8:
/* 07B8 */ lw     $t9, GOT_mathRnd($gp)
/* 07BC */ or     $a0, $zero, $zero
/* 07C0 */ addiu  $a1, $zero, 0x3C
/* 07C4 */ jalr   $t9
/* 07C8 */ nop
/* 07CC */ bnez   $v0, .L814
/* 07D0 */ lw     $gp, 0x28($sp)
/* 07D4 */ lw     $t9, GOT_mathRnd($gp)
/* 07D8 */ or     $a0, $zero, $zero
/* 07DC */ addiu  $a1, $zero, 0x3
/* 07E0 */ jalr   $t9
/* 07E4 */ nop
/* 07E8 */ lw     $gp, 0x28($sp)
/* 07EC */ sll    $t0, $v0, 2
/* 07F0 */ or     $a0, $s1, $zero
/* 07F4 */ lw     $t1, GOT_data($gp)
/* 07F8 */ lw     $t9, GOT_objStartJawSoundFrom($gp)
/* 07FC */ lw     $a1, 0x38($sp)
/* 0800 */ addiu  $t1, $t1, %lo(data_8)
/* 0804 */ addu   $a2, $t0, $t1
/* 0808 */ jalr   $t9
/* 080C */ or     $a3, $zero, $zero
/* 0810 */ lw     $gp, 0x28($sp)
.L814:
/* 0814 */ lw     $t9, GOT_bitTableGet($gp)
/* 0818 */ lw     $t3, 0x44($sp)
/* 081C */ jalr   $t9
/* 0820 */ lh     $a0, 0x1E($t3)
/* 0824 */ beqz   $v0, .L844
/* 0828 */ lw     $gp, 0x28($sp)
/* 082C */ lw     $t9, GOT_text($gp)
/* 0830 */ or     $a0, $s1, $zero
/* 0834 */ addiu  $t9, $t9, %lo(DR_CloudRunner_unloadFarFromPlayer)
/* 0838 */ jalr   $t9
/* 083C */ nop
/* 0840 */ lw     $gp, 0x28($sp)
.L844:
/* 0844 */ lw     $ra, 0x2C($sp)
/* 0848 */ lw     $s0, 0x1C($sp)
/* 084C */ lw     $s1, 0x20($sp)
/* 0850 */ lw     $s2, 0x24($sp)
/* 0854 */ jr     $ra
/* 0858 */ addiu  $sp, $sp, 0x60

# player farther than 600: switches object group 12 off
glabel DR_CloudRunner_unloadFarFromPlayer
/* 085C */ lui    $gp, 0x0
/* 0860 */ ori    $gp, $gp, 0x0
/* 0864 */ nop
/* 0868 */ addiu  $sp, $sp, -0x20
/* 086C */ sw     $ra, 0x1C($sp)
/* 0870 */ sw     $gp, 0x18($sp)
/* 0874 */ sw     $a0, 0x20($sp)
/* 0878 */ lw     $t9, GOT_objGetPlayer($gp)
/* 087C */ jalr   $t9
/* 0880 */ nop
/* 0884 */ lw     $gp, 0x18($sp)
/* 0888 */ lw     $a1, 0x20($sp)
/* 088C */ addiu  $a0, $v0, 0x18
/* 0890 */ lw     $t9, GOT_vec3fDistanceXZ($gp)
/* 0894 */ addiu  $a1, $a1, 0x18
/* 0898 */ jalr   $t9
/* 089C */ nop
/* 08A0 */ lui    $at, 0x4416
/* 08A4 */ mtc1   $at, $f4
/* 08A8 */ lw     $gp, 0x18($sp)
/* 08AC */ c.lt.s $f4, $f0
/* 08B0 */ nop
/* 08B4 */ bc1fl  .L8EC
/* 08B8 */ lw     $ra, 0x1C($sp)
/* 08BC */ lw     $t7, GOT_gDLL_gameplay($gp)
/* 08C0 */ lw     $t6, 0x20($sp)
/* 08C4 */ addiu  $a1, $zero, 0xC
/* 08C8 */ lw     $t7, 0x0($t7)
/* 08CC */ or     $a2, $zero, $zero
/* 08D0 */ lb     $a0, 0xAC($t6)
/* 08D4 */ lw     $t8, 0x0($t7)
/* 08D8 */ lw     $t9, 0x50($t8)  # gDLL_gameplay[19]
/* 08DC */ jalr   $t9
/* 08E0 */ nop
/* 08E4 */ lw     $gp, 0x18($sp)
/* 08E8 */ lw     $ra, 0x1C($sp)
.L8EC:
/* 08EC */ addiu  $sp, $sp, 0x20
/* 08F0 */ jr     $ra
/* 08F4 */ nop

# same code as Kyte_placeShadow: puts the shadow under the object: place of the object, height over the ground
glabel DR_CloudRunner_placeShadow
/* 08F8 */ lui    $gp, 0x0
/* 08FC */ ori    $gp, $gp, 0x0
/* 0900 */ nop
/* 0904 */ addiu  $sp, $sp, -0x30
/* 0908 */ sw     $ra, 0x24($sp)
/* 090C */ sw     $gp, 0x20($sp)
/* 0910 */ mtc1   $zero, $f4
/* 0914 */ lw     $v1, 0x64($a0)
/* 0918 */ addiu  $t6, $sp, 0x28
/* 091C */ swc1   $f4, 0x28($sp)
/* 0920 */ lwc1   $f6, 0xC($a0)
/* 0924 */ swc1   $f6, 0x20($v1)
/* 0928 */ lwc1   $f8, 0x14($a0)
/* 092C */ swc1   $f8, 0x28($v1)
/* 0930 */ lw     $t9, GOT_hitTrackHeightBelow($gp)
/* 0934 */ lw     $a3, 0x14($a0)
/* 0938 */ lw     $a2, 0x10($a0)
/* 093C */ lw     $a1, 0xC($a0)
/* 0940 */ sw     $a0, 0x30($sp)
/* 0944 */ sw     $zero, 0x14($sp)
/* 0948 */ sw     $t6, 0x10($sp)
/* 094C */ jalr   $t9
/* 0950 */ sw     $v1, 0x2C($sp)
/* 0954 */ lw     $gp, 0x20($sp)
/* 0958 */ lw     $v1, 0x2C($sp)
/* 095C */ beqz   $v0, .L974
/* 0960 */ lw     $a0, 0x30($sp)
/* 0964 */ lwc1   $f10, 0x10($a0)
/* 0968 */ lwc1   $f16, 0x28($sp)
/* 096C */ sub.s  $f18, $f10, $f16
/* 0970 */ swc1   $f18, 0x24($v1)
.L974:
/* 0974 */ lw     $ra, 0x24($sp)
/* 0978 */ addiu  $sp, $sp, 0x30
/* 097C */ jr     $ra
/* 0980 */ nop

# input from the pad when ridden, else none, then runs objfsa
glabel DR_CloudRunner_runStates
/* 0984 */ lui    $gp, 0x0
/* 0988 */ ori    $gp, $gp, 0x0
/* 098C */ nop
/* 0990 */ addiu  $sp, $sp, -0x40
/* 0994 */ sw     $s1, 0x24($sp)
/* 0998 */ or     $s1, $a2, $zero
/* 099C */ sw     $ra, 0x2C($sp)
/* 09A0 */ sw     $gp, 0x28($sp)
/* 09A4 */ sw     $s0, 0x20($sp)
/* 09A8 */ sw     $a0, 0x40($sp)
/* 09AC */ sw     $a1, 0x44($sp)
/* 09B0 */ addiu  $at, $zero, -0x1
/* 09B4 */ beq    $s1, $at, .L9D8
/* 09B8 */ addiu  $t9, $zero, 0x1
/* 09BC */ lw     $t7, GOT_D_8008C950($gp)
/* 09C0 */ addiu  $t6, $s1, 0x1
/* 09C4 */ lbu    $t7, 0x0($t7)
/* 09C8 */ xor    $t8, $t6, $t7
/* 09CC */ sltiu  $t8, $t8, 0x1
/* 09D0 */ b      .L9DC
/* 09D4 */ sw     $t8, 0x30($sp)
.L9D8:
/* 09D8 */ sw     $t9, 0x30($sp)
.L9DC:
/* 09DC */ lw     $t9, GOT_camGetActive($gp)
/* 09E0 */ jalr   $t9
/* 09E4 */ nop
/* 09E8 */ lw     $t0, 0x40($sp)
/* 09EC */ sw     $v0, 0x34($sp)
/* 09F0 */ lui    $at, 0xFFFF
/* 09F4 */ lw     $s0, 0xB8($t0)
/* 09F8 */ ori    $at, $at, 0x7FFF
/* 09FC */ lw     $gp, 0x28($sp)
/* 0A00 */ lw     $t1, 0x0($s0)
/* 0A04 */ lbu    $t3, 0x912($s0)
/* 0A08 */ sb     $zero, 0x348($s0)
/* 0A0C */ and    $t2, $t1, $at
/* 0A10 */ addiu  $at, $zero, 0x2
/* 0A14 */ bne    $t3, $at, .LAAC
/* 0A18 */ sw     $t2, 0x0($s0)
/* 0A1C */ lw     $t9, GOT_joyGetStickXAt($gp)
/* 0A20 */ or     $a0, $zero, $zero
/* 0A24 */ or     $a1, $s1, $zero
/* 0A28 */ jalr   $t9
/* 0A2C */ nop
/* 0A30 */ mtc1   $v0, $f4
/* 0A34 */ lw     $gp, 0x28($sp)
/* 0A38 */ or     $a0, $zero, $zero
/* 0A3C */ cvt.s.w $f6, $f4
/* 0A40 */ or     $a1, $s1, $zero
/* 0A44 */ swc1   $f6, 0x288($s0)
/* 0A48 */ lw     $t9, GOT_joyGetStickYAt($gp)
/* 0A4C */ jalr   $t9
/* 0A50 */ nop
/* 0A54 */ mtc1   $v0, $f8
/* 0A58 */ lw     $gp, 0x28($sp)
/* 0A5C */ or     $a0, $zero, $zero
/* 0A60 */ cvt.s.w $f10, $f8
/* 0A64 */ or     $a1, $s1, $zero
/* 0A68 */ swc1   $f10, 0x284($s0)
/* 0A6C */ lw     $t9, GOT_joyGetPressedAt($gp)
/* 0A70 */ jalr   $t9
/* 0A74 */ nop
/* 0A78 */ lw     $gp, 0x28($sp)
/* 0A7C */ sw     $v0, 0x310($s0)
/* 0A80 */ or     $a0, $zero, $zero
/* 0A84 */ lw     $t9, GOT_joyGetButtonsAt($gp)
/* 0A88 */ or     $a1, $s1, $zero
/* 0A8C */ jalr   $t9
/* 0A90 */ nop
/* 0A94 */ lw     $gp, 0x28($sp)
/* 0A98 */ sw     $v0, 0x30C($s0)
/* 0A9C */ lw     $t4, 0x34($sp)
/* 0AA0 */ lh     $t5, 0x0($t4)
/* 0AA4 */ b      .LAC4
/* 0AA8 */ sh     $t5, 0x324($s0)
.LAAC:
/* 0AAC */ mtc1   $zero, $f0
/* 0AB0 */ sw     $zero, 0x310($s0)
/* 0AB4 */ sw     $zero, 0x30C($s0)
/* 0AB8 */ sh     $zero, 0x324($s0)
/* 0ABC */ swc1   $f0, 0x288($s0)
/* 0AC0 */ swc1   $f0, 0x284($s0)
.LAC4:
/* 0AC4 */ lw     $t6, 0x0($s0)
/* 0AC8 */ lui    $at, 0x40
/* 0ACC */ or     $t7, $t6, $at
/* 0AD0 */ sw     $t7, 0x0($s0)
/* 0AD4 */ lw     $t8, 0x30($sp)
/* 0AD8 */ lui    $at, 0xFFBF
/* 0ADC */ ori    $at, $at, 0xFFFF
/* 0AE0 */ beqz   $t8, .LAEC
/* 0AE4 */ and    $t0, $t7, $at
/* 0AE8 */ sw     $t0, 0x0($s0)
.LAEC:
/* 0AEC */ lw     $t1, 0x44($sp)
/* 0AF0 */ lw     $t4, GOT_gDLL_objfsa($gp)
/* 0AF4 */ lw     $t2, GOT_bss($gp)
/* 0AF8 */ lw     $t3, GOT_bss($gp)
/* 0AFC */ mtc1   $t1, $f16
/* 0B00 */ lw     $t4, 0x0($t4)
/* 0B04 */ addiu  $t2, $t2, %lo(bss_0)
/* 0B08 */ addiu  $t3, $t3, %lo(bss_20)
/* 0B0C */ cvt.s.w $f16, $f16
/* 0B10 */ sw     $t3, 0x14($sp)
/* 0B14 */ sw     $t2, 0x10($sp)
/* 0B18 */ lw     $t5, 0x0($t4)
/* 0B1C */ lw     $a3, GOT_D_8008C958($gp)
/* 0B20 */ lw     $a0, 0x40($sp)
/* 0B24 */ lw     $t9, 0x8($t5)  # gDLL_objfsa[1]
/* 0B28 */ mfc1   $a2, $f16
/* 0B2C */ or     $a1, $s0, $zero
/* 0B30 */ jalr   $t9
/* 0B34 */ lw     $a3, 0x0($a3)
/* 0B38 */ lw     $gp, 0x28($sp)
/* 0B3C */ lw     $a0, 0x40($sp)
/* 0B40 */ or     $a1, $s0, $zero
/* 0B44 */ lw     $t9, GOT_text($gp)
/* 0B48 */ or     $a2, $s0, $zero
/* 0B4C */ addiu  $t9, $t9, %lo(DR_CloudRunner_animEvents)
/* 0B50 */ jalr   $t9
/* 0B54 */ nop
/* 0B58 */ lw     $gp, 0x28($sp)
/* 0B5C */ lw     $ra, 0x2C($sp)
/* 0B60 */ lw     $s0, 0x20($sp)
/* 0B64 */ lw     $s1, 0x24($sp)
/* 0B68 */ jr     $ra
/* 0B6C */ addiu  $sp, $sp, 0x40

# export 2
glabel DR_CloudRunner_update
/* 0B70 */ lui    $gp, 0x0
/* 0B74 */ ori    $gp, $gp, 0x0
/* 0B78 */ nop
/* 0B7C */ addiu  $sp, $sp, -0x38
/* 0B80 */ sw     $ra, 0x1C($sp)
/* 0B84 */ sw     $gp, 0x18($sp)
/* 0B88 */ lw     $v0, 0xB8($a0)
/* 0B8C */ sw     $v0, 0x30($sp)
/* 0B90 */ lh     $t6, 0x910($v0)
/* 0B94 */ beql   $t6, $zero, .LC80
/* 0B98 */ lw     $ra, 0x1C($sp)
/* 0B9C */ lh     $t7, 0xA0($a0)
/* 0BA0 */ addiu  $at, $zero, 0xF
/* 0BA4 */ addiu  $a1, $sp, 0x28
/* 0BA8 */ beq    $t7, $at, .LC7C
/* 0BAC */ or     $a2, $zero, $zero
/* 0BB0 */ lw     $t9, GOT_objGetHit($gp)
/* 0BB4 */ or     $a3, $zero, $zero
/* 0BB8 */ sw     $v0, 0x34($sp)
/* 0BBC */ jalr   $t9
/* 0BC0 */ sw     $a0, 0x38($sp)
/* 0BC4 */ lw     $gp, 0x18($sp)
/* 0BC8 */ lw     $v1, 0x34($sp)
/* 0BCC */ beqz   $v0, .LC7C
/* 0BD0 */ lw     $a0, 0x38($sp)
/* 0BD4 */ lw     $t9, 0x28($sp)
/* 0BD8 */ lh     $t8, 0x0($a0)
/* 0BDC */ ori    $at, $zero, 0x8001
/* 0BE0 */ lh     $t1, 0x0($t9)
/* 0BE4 */ subu   $v0, $t8, $t1
/* 0BE8 */ sll    $t2, $v0, 16
/* 0BEC */ sra    $t3, $t2, 16
/* 0BF0 */ slt    $at, $t3, $at
/* 0BF4 */ bnez   $at, .LC10
/* 0BF8 */ or     $v0, $t3, $zero
/* 0BFC */ lui    $at, 0xFFFF
/* 0C00 */ ori    $at, $at, 0x1
/* 0C04 */ addu   $v0, $t3, $at
/* 0C08 */ sll    $t4, $v0, 16
/* 0C0C */ sra    $v0, $t4, 16
.LC10:
/* 0C10 */ slti   $at, $v0, -0x8000
/* 0C14 */ beqz   $at, .LC28
/* 0C18 */ ori    $at, $zero, 0xFFFF
/* 0C1C */ addu   $v0, $v0, $at
/* 0C20 */ sll    $t6, $v0, 16
/* 0C24 */ sra    $v0, $t6, 16
.LC28:
/* 0C28 */ slti   $at, $v0, 0x4001
/* 0C2C */ beqz   $at, .LC3C
/* 0C30 */ slti   $at, $v0, -0x4000
/* 0C34 */ beql   $at, $zero, .LC50
/* 0C38 */ lbu    $t1, 0x920($v1)
.LC3C:
/* 0C3C */ lbu    $t9, 0x920($v1)
/* 0C40 */ andi   $t0, $t9, 0xFFBF
/* 0C44 */ b      .LC58
/* 0C48 */ sb     $t0, 0x920($v1)
/* 0C4C */ lbu    $t1, 0x920($v1)
.LC50:
/* 0C50 */ ori    $t2, $t1, 0x40
/* 0C54 */ sb     $t2, 0x920($v1)
.LC58:
/* 0C58 */ lw     $t3, GOT_gDLL_objfsa($gp)
/* 0C5C */ lw     $a1, 0x30($sp)
/* 0C60 */ addiu  $a2, $zero, 0x6
/* 0C64 */ lw     $t3, 0x0($t3)
/* 0C68 */ lw     $t4, 0x0($t3)
/* 0C6C */ lw     $t9, 0x14($t4)  # gDLL_objfsa[4]
/* 0C70 */ jalr   $t9
/* 0C74 */ nop
/* 0C78 */ lw     $gp, 0x18($sp)
.LC7C:
/* 0C7C */ lw     $ra, 0x1C($sp)
.LC80:
/* 0C80 */ addiu  $sp, $sp, 0x38
/* 0C84 */ jr     $ra
/* 0C88 */ nop

# export 3
glabel DR_CloudRunner_print
/* 0C8C */ lui    $gp, 0x0
/* 0C90 */ ori    $gp, $gp, 0x0
/* 0C94 */ nop
/* 0C98 */ addiu  $sp, $sp, -0x70
/* 0C9C */ sw     $s1, 0x24($sp)
/* 0CA0 */ or     $s1, $a0, $zero
/* 0CA4 */ sw     $ra, 0x2C($sp)
/* 0CA8 */ sw     $gp, 0x28($sp)
/* 0CAC */ sw     $s0, 0x20($sp)
/* 0CB0 */ sw     $a1, 0x74($sp)
/* 0CB4 */ sw     $a2, 0x78($sp)
/* 0CB8 */ sw     $a3, 0x7C($sp)
/* 0CBC */ lw     $t7, GOT_data($gp)
/* 0CC0 */ addiu  $t6, $sp, 0x64
/* 0CC4 */ lw     $t2, GOT_data($gp)
/* 0CC8 */ addiu  $t7, $t7, %lo(data_90)
/* 0CCC */ lw     $at, 0x0($t7)
/* 0CD0 */ lw     $t0, 0x4($t7)
/* 0CD4 */ addiu  $t2, $t2, %lo(data_9C)
/* 0CD8 */ sw     $at, 0x0($t6)
/* 0CDC */ lw     $at, 0x8($t7)
/* 0CE0 */ sw     $t0, 0x4($t6)
/* 0CE4 */ addiu  $t1, $sp, 0x58
/* 0CE8 */ sw     $at, 0x8($t6)
/* 0CEC */ lw     $at, 0x0($t2)
/* 0CF0 */ lw     $t5, 0x4($t2)
/* 0CF4 */ sw     $at, 0x0($t1)
/* 0CF8 */ lw     $at, 0x8($t2)
/* 0CFC */ sw     $t5, 0x4($t1)
/* 0D00 */ sw     $at, 0x8($t1)
/* 0D04 */ lw     $t9, 0xC4($s1)
/* 0D08 */ lw     $s0, 0xB8($s1)
/* 0D0C */ lb     $t8, 0x87($sp)
/* 0D10 */ bnez   $t9, .LE4C
/* 0D14 */ addiu  $at, $zero, -0x1
/* 0D18 */ bne    $t8, $at, .LD9C
/* 0D1C */ or     $a0, $s1, $zero
/* 0D20 */ lw     $t9, GOT_objDrawModel($gp)
/* 0D24 */ lui    $at, 0x3F80
/* 0D28 */ mtc1   $at, $f4
/* 0D2C */ lw     $t6, 0x80($sp)
/* 0D30 */ lw     $a1, 0x74($sp)
/* 0D34 */ lw     $a2, 0x78($sp)
/* 0D38 */ lw     $a3, 0x7C($sp)
/* 0D3C */ sw     $t6, 0x10($sp)
/* 0D40 */ jalr   $t9
/* 0D44 */ swc1   $f4, 0x14($sp)
/* 0D48 */ lw     $gp, 0x28($sp)
/* 0D4C */ addiu  $t7, $s0, 0x874
/* 0D50 */ sw     $t7, 0x10($sp)
/* 0D54 */ lw     $t9, GOT_objGetAttachPoint($gp)
/* 0D58 */ or     $a0, $s1, $zero
/* 0D5C */ addiu  $a1, $zero, 0x2
/* 0D60 */ addiu  $a2, $s0, 0x86C
/* 0D64 */ addiu  $a3, $s0, 0x870
/* 0D68 */ jalr   $t9
/* 0D6C */ sw     $zero, 0x14($sp)
/* 0D70 */ lw     $gp, 0x28($sp)
/* 0D74 */ addiu  $t0, $s0, 0x854
/* 0D78 */ sw     $t0, 0x10($sp)
/* 0D7C */ lw     $t9, GOT_objGetAttachPoint($gp)
/* 0D80 */ or     $a0, $s1, $zero
/* 0D84 */ addiu  $a1, $zero, 0x3
/* 0D88 */ addiu  $a2, $s0, 0x84C
/* 0D8C */ addiu  $a3, $s0, 0x850
/* 0D90 */ jalr   $t9
/* 0D94 */ sw     $zero, 0x14($sp)
/* 0D98 */ lw     $gp, 0x28($sp)
.LD9C:
/* 0D9C */ lbu    $t4, 0x912($s0)
/* 0DA0 */ addiu  $at, $zero, 0x2
/* 0DA4 */ lb     $t3, 0x87($sp)
/* 0DA8 */ beql   $t4, $at, .LE50
/* 0DAC */ lw     $ra, 0x2C($sp)
/* 0DB0 */ beqz   $t3, .LE4C
/* 0DB4 */ or     $a0, $s1, $zero
/* 0DB8 */ addiu  $t9, $s0, 0x874
/* 0DBC */ sw     $t9, 0x30($sp)
/* 0DC0 */ lw     $t9, GOT_objDrawModel($gp)
/* 0DC4 */ lui    $at, 0x3F80
/* 0DC8 */ mtc1   $at, $f6
/* 0DCC */ lw     $t1, 0x80($sp)
/* 0DD0 */ addiu  $t2, $s0, 0x86C
/* 0DD4 */ addiu  $t5, $s0, 0x870
/* 0DD8 */ sw     $t5, 0x34($sp)
/* 0DDC */ sw     $t2, 0x38($sp)
/* 0DE0 */ lw     $a1, 0x74($sp)
/* 0DE4 */ lw     $a2, 0x78($sp)
/* 0DE8 */ lw     $a3, 0x7C($sp)
/* 0DEC */ sw     $t1, 0x10($sp)
/* 0DF0 */ jalr   $t9
/* 0DF4 */ swc1   $f6, 0x14($sp)
/* 0DF8 */ lw     $gp, 0x28($sp)
/* 0DFC */ lw     $t8, 0x30($sp)
/* 0E00 */ or     $a0, $s1, $zero
/* 0E04 */ lw     $t9, GOT_objGetAttachPoint($gp)
/* 0E08 */ addiu  $a1, $zero, 0x2
/* 0E0C */ lw     $a2, 0x38($sp)
/* 0E10 */ lw     $a3, 0x34($sp)
/* 0E14 */ sw     $zero, 0x14($sp)
/* 0E18 */ jalr   $t9
/* 0E1C */ sw     $t8, 0x10($sp)
/* 0E20 */ lw     $gp, 0x28($sp)
/* 0E24 */ or     $a0, $s1, $zero
/* 0E28 */ addiu  $a1, $s0, 0x394
/* 0E2C */ lw     $t6, GOT_D_8008CA24($gp)
/* 0E30 */ or     $a2, $zero, $zero
/* 0E34 */ lw     $t6, 0x4($t6)
/* 0E38 */ lw     $t7, 0x0($t6)
/* 0E3C */ lw     $t9, 0x10($t7)
/* 0E40 */ jalr   $t9
/* 0E44 */ nop
/* 0E48 */ lw     $gp, 0x28($sp)
.LE4C:
/* 0E4C */ lw     $ra, 0x2C($sp)
.LE50:
/* 0E50 */ lw     $s0, 0x20($sp)
/* 0E54 */ lw     $s1, 0x24($sp)
/* 0E58 */ jr     $ra
/* 0E5C */ addiu  $sp, $sp, 0x70

# export 4
glabel DR_CloudRunner_free
/* 0E60 */ lui    $gp, 0x0
/* 0E64 */ ori    $gp, $gp, 0x0
/* 0E68 */ nop
/* 0E6C */ addiu  $sp, $sp, -0x28
/* 0E70 */ sw     $ra, 0x1C($sp)
/* 0E74 */ sw     $gp, 0x18($sp)
/* 0E78 */ sw     $a0, 0x28($sp)
/* 0E7C */ sw     $a1, 0x2C($sp)
/* 0E80 */ lw     $t6, 0x28($sp)
/* 0E84 */ lw     $v0, 0xB8($t6)
/* 0E88 */ lw     $a1, 0x908($v0)
/* 0E8C */ beqz   $a1, .LEBC
/* 0E90 */ nop
/* 0E94 */ lw     $t7, GOT_gDLL_amsfx($gp)
/* 0E98 */ sw     $v0, 0x24($sp)
/* 0E9C */ or     $a0, $a1, $zero
/* 0EA0 */ lw     $t7, 0x0($t7)
/* 0EA4 */ lw     $t8, 0x0($t7)
/* 0EA8 */ lw     $t9, 0x1C($t8)  # gDLL_amsfx[6]
/* 0EAC */ jalr   $t9
/* 0EB0 */ nop
/* 0EB4 */ lw     $gp, 0x18($sp)
/* 0EB8 */ lw     $v0, 0x24($sp)
.LEBC:
/* 0EBC */ lw     $t9, GOT_bitTableSet($gp)
/* 0EC0 */ addiu  $a0, $zero, 0x7AA
/* 0EC4 */ lh     $a1, 0x910($v0)
/* 0EC8 */ jalr   $t9
/* 0ECC */ nop
/* 0ED0 */ lw     $gp, 0x18($sp)
/* 0ED4 */ lw     $a0, 0x28($sp)
/* 0ED8 */ addiu  $a1, $zero, 0xB
/* 0EDC */ lw     $t9, GOT_objFreeObjectType($gp)
/* 0EE0 */ jalr   $t9
/* 0EE4 */ nop
/* 0EE8 */ lw     $gp, 0x18($sp)
/* 0EEC */ lw     $a0, GOT_data($gp)
/* 0EF0 */ lw     $a0, %lo(data_18)($a0)
/* 0EF4 */ beqz   $a0, .LF0C
/* 0EF8 */ nop
/* 0EFC */ lw     $t9, GOT_texFreeTexture($gp)
/* 0F00 */ jalr   $t9
/* 0F04 */ nop
/* 0F08 */ lw     $gp, 0x18($sp)
.LF0C:
/* 0F0C */ lw     $a0, GOT_data($gp)
/* 0F10 */ lw     $a0, %lo(data_1C)($a0)
/* 0F14 */ beqz   $a0, .LF2C
/* 0F18 */ nop
/* 0F1C */ lw     $t9, GOT_texFreeTexture($gp)
/* 0F20 */ jalr   $t9
/* 0F24 */ nop
/* 0F28 */ lw     $gp, 0x18($sp)
.LF2C:
/* 0F2C */ lw     $t9, GOT_menuUnset($gp)
/* 0F30 */ addiu  $a0, $zero, 0x35
/* 0F34 */ jalr   $t9
/* 0F38 */ nop
/* 0F3C */ lw     $gp, 0x18($sp)
/* 0F40 */ lw     $ra, 0x1C($sp)
/* 0F44 */ addiu  $sp, $sp, 0x28
/* 0F48 */ jr     $ra
/* 0F4C */ nop

# export 5
glabel DR_CloudRunner_getModelFlags
/* 0F50 */ sw     $a0, 0x0($sp)
/* 0F54 */ addiu  $v0, $zero, 0x43
/* 0F58 */ jr     $ra
/* 0F5C */ nop

# export 6
glabel DR_CloudRunner_getStateSize
/* 0F60 */ sw     $a0, 0x0($sp)
/* 0F64 */ sw     $a1, 0x4($sp)
/* 0F68 */ addiu  $v0, $zero, 0x924
/* 0F6C */ jr     $ra
/* 0F70 */ nop

# true when standing (state 2) and player nearer than 80; finds out the side
# export 7
glabel DR_CloudRunner_tryMount
/* 0F74 */ lui    $gp, 0x0
/* 0F78 */ ori    $gp, $gp, 0x0
/* 0F7C */ nop
/* 0F80 */ addiu  $sp, $sp, -0x30
/* 0F84 */ sw     $s0, 0x1C($sp)
/* 0F88 */ or     $s0, $a0, $zero
/* 0F8C */ sw     $ra, 0x24($sp)
/* 0F90 */ sw     $gp, 0x20($sp)
/* 0F94 */ sw     $a1, 0x34($sp)
/* 0F98 */ lw     $v1, 0xB8($s0)
/* 0F9C */ addiu  $at, $zero, 0x2
/* 0FA0 */ lh     $t6, 0x26C($v1)
/* 0FA4 */ beql   $t6, $at, .LFB8
/* 0FA8 */ lw     $t7, 0xC0($s0)
/* 0FAC */ b      .L10A8
/* 0FB0 */ or     $v0, $zero, $zero
/* 0FB4 */ lw     $t7, 0xC0($s0)
.LFB8:
/* 0FB8 */ lw     $a0, 0x34($sp)
/* 0FBC */ beqz   $t7, .LFCC
/* 0FC0 */ nop
/* 0FC4 */ b      .L10A8
/* 0FC8 */ or     $v0, $zero, $zero
.LFCC:
/* 0FCC */ lw     $t9, GOT_vec3fDistance($gp)
/* 0FD0 */ addiu  $a0, $a0, 0x18
/* 0FD4 */ addiu  $a1, $s0, 0x18
/* 0FD8 */ jalr   $t9
/* 0FDC */ sw     $v1, 0x28($sp)
/* 0FE0 */ lui    $at, 0x42A0
/* 0FE4 */ mtc1   $at, $f4
/* 0FE8 */ lw     $gp, 0x20($sp)
/* 0FEC */ lw     $v1, 0x28($sp)
/* 0FF0 */ c.lt.s $f0, $f4
/* 0FF4 */ or     $v0, $zero, $zero
/* 0FF8 */ bc1f   .L10A8
/* 0FFC */ nop
/* 1000 */ lw     $t8, GOT_gDLL_amseq2($gp)
/* 1004 */ sw     $zero, 0x10($sp)
/* 1008 */ sw     $v1, 0x28($sp)
/* 100C */ lw     $t8, 0x0($t8)
/* 1010 */ or     $a0, $s0, $zero
/* 1014 */ addiu  $a1, $zero, 0xF9
/* 1018 */ lw     $t9, 0x0($t8)
/* 101C */ or     $a2, $zero, $zero
/* 1020 */ or     $a3, $zero, $zero
/* 1024 */ lw     $t9, 0x4($t9)  # gDLL_amseq2[0]
/* 1028 */ jalr   $t9
/* 102C */ nop
/* 1030 */ lw     $t1, 0x34($sp)
/* 1034 */ lh     $t0, 0x0($s0)
/* 1038 */ ori    $at, $zero, 0x8001
/* 103C */ lh     $t2, 0x0($t1)
/* 1040 */ lw     $gp, 0x20($sp)
/* 1044 */ lw     $v1, 0x28($sp)
/* 1048 */ andi   $t3, $t2, 0xFFFF
/* 104C */ subu   $v0, $t0, $t3
/* 1050 */ slt    $at, $v0, $at
/* 1054 */ bnez   $at, .L1064
/* 1058 */ lui    $at, 0xFFFF
/* 105C */ ori    $at, $at, 0x1
/* 1060 */ addu   $v0, $v0, $at
.L1064:
/* 1064 */ slti   $at, $v0, -0x8000
/* 1068 */ beqz   $at, .L1074
/* 106C */ ori    $at, $zero, 0xFFFF
/* 1070 */ addu   $v0, $v0, $at
.L1074:
/* 1074 */ slti   $at, $v0, 0x4001
/* 1078 */ beqz   $at, .L1088
/* 107C */ slti   $at, $v0, -0x4000
/* 1080 */ beqz   $at, .L1090
/* 1084 */ addiu  $t4, $zero, 0x1
.L1088:
/* 1088 */ b      .L1094
/* 108C */ sb     $zero, 0x918($v1)
.L1090:
/* 1090 */ sb     $t4, 0x918($v1)
.L1094:
/* 1094 */ lbu    $t5, 0x916($v1)
/* 1098 */ addiu  $v0, $zero, 0x1
/* 109C */ ori    $t6, $t5, 0x4
/* 10A0 */ b      .L10A8
/* 10A4 */ sb     $t6, 0x916($v1)
.L10A8:
/* 10A8 */ lw     $ra, 0x24($sp)
/* 10AC */ lw     $s0, 0x1C($sp)
/* 10B0 */ addiu  $sp, $sp, 0x30
/* 10B4 */ jr     $ra
/* 10B8 */ nop

# 1 or 2 from field 0x918
# export 8
glabel DR_CloudRunner_getMountSide
/* 10BC */ lw     $v0, 0xB8($a0)
/* 10C0 */ addiu  $v1, $zero, 0x2
/* 10C4 */ lbu    $t6, 0x918($v0)
/* 10C8 */ beqz   $t6, .L10D8
/* 10CC */ nop
/* 10D0 */ b      .L10D8
/* 10D4 */ addiu  $v1, $zero, 0x1
.L10D8:
/* 10D8 */ or     $v0, $v1, $zero
/* 10DC */ jr     $ra
/* 10E0 */ nop

# returns the saved attach point of the rider
# export 9
glabel DR_CloudRunner_getSeatPos
/* 10E4 */ lw     $v0, 0xB8($a0)
/* 10E8 */ lwc1   $f4, 0x86C($v0)
/* 10EC */ swc1   $f4, 0x0($a1)
/* 10F0 */ lwc1   $f6, 0x870($v0)
/* 10F4 */ swc1   $f6, 0x0($a2)
/* 10F8 */ lwc1   $f8, 0x874($v0)
/* 10FC */ swc1   $f8, 0x0($a3)
/* 1100 */ jr     $ra
/* 1104 */ nop

# B on the ground, or energy 0; B in the air near a perch lands there instead
# export 10
glabel DR_CloudRunner_checkDismount
/* 1108 */ lui    $gp, 0x0
/* 110C */ ori    $gp, $gp, 0x0
/* 1110 */ nop
/* 1114 */ addiu  $sp, $sp, -0x38
/* 1118 */ sw     $ra, 0x24($sp)
/* 111C */ sw     $gp, 0x20($sp)
/* 1120 */ sw     $s0, 0x1C($sp)
/* 1124 */ sw     $a0, 0x38($sp)
/* 1128 */ sw     $a1, 0x3C($sp)
/* 112C */ lw     $t6, 0x38($sp)
/* 1130 */ lw     $t9, GOT_joyGetPressed($gp)
/* 1134 */ or     $a0, $zero, $zero
/* 1138 */ lw     $s0, 0xB8($t6)
/* 113C */ jalr   $t9
/* 1140 */ sw     $s0, 0x2C($sp)
/* 1144 */ andi   $t7, $v0, 0x4000
/* 1148 */ beqz   $t7, .L119C
/* 114C */ lw     $gp, 0x20($sp)
/* 1150 */ lw     $t8, 0x2C($sp)
/* 1154 */ addiu  $at, $zero, 0x2
/* 1158 */ lh     $t9, 0x26C($t8)
/* 115C */ bnel   $t9, $at, .L11A0
/* 1160 */ lh     $t2, 0x910($s0)
/* 1164 */ lw     $t0, GOT_gDLL_amseq2($gp)
/* 1168 */ sw     $zero, 0x10($sp)
/* 116C */ lw     $a0, 0x38($sp)
/* 1170 */ lw     $t0, 0x0($t0)
/* 1174 */ addiu  $a1, $zero, 0xF6
/* 1178 */ or     $a2, $zero, $zero
/* 117C */ lw     $t1, 0x0($t0)
/* 1180 */ or     $a3, $zero, $zero
/* 1184 */ lw     $t9, 0x4($t1)  # gDLL_amseq2[0]
/* 1188 */ jalr   $t9
/* 118C */ nop
/* 1190 */ lw     $gp, 0x20($sp)
/* 1194 */ b      .L1304
/* 1198 */ addiu  $v0, $zero, 0x1
.L119C:
/* 119C */ lh     $t2, 0x910($s0)
.L11A0:
/* 11A0 */ bnel   $t2, $zero, .L1204
/* 11A4 */ lw     $t7, 0x868($s0)
/* 11A8 */ lw     $t3, GOT_gDLL_amseq2($gp)
/* 11AC */ sw     $zero, 0x10($sp)
/* 11B0 */ lw     $a0, 0x38($sp)
/* 11B4 */ lw     $t3, 0x0($t3)
/* 11B8 */ addiu  $a1, $zero, 0xF6
/* 11BC */ or     $a2, $zero, $zero
/* 11C0 */ lw     $t4, 0x0($t3)
/* 11C4 */ or     $a3, $zero, $zero
/* 11C8 */ lw     $t9, 0x4($t4)  # gDLL_amseq2[0]
/* 11CC */ jalr   $t9
/* 11D0 */ nop
/* 11D4 */ lw     $a0, 0x908($s0)
/* 11D8 */ lw     $gp, 0x20($sp)
/* 11DC */ beql   $a0, $zero, .L1204
/* 11E0 */ lw     $t7, 0x868($s0)
/* 11E4 */ lw     $t5, GOT_gDLL_amsfx($gp)
/* 11E8 */ lw     $t5, 0x0($t5)
/* 11EC */ lw     $t6, 0x0($t5)
/* 11F0 */ lw     $t9, 0x1C($t6)  # gDLL_amsfx[6]
/* 11F4 */ jalr   $t9
/* 11F8 */ nop
/* 11FC */ lw     $gp, 0x20($sp)
/* 1200 */ lw     $t7, 0x868($s0)
.L1204:
/* 1204 */ bnel   $t7, $zero, .L12FC
/* 1208 */ lh     $v0, 0x910($s0)
/* 120C */ lw     $t9, GOT_joyGetPressed($gp)
/* 1210 */ or     $a0, $zero, $zero
/* 1214 */ jalr   $t9
/* 1218 */ nop
/* 121C */ andi   $t8, $v0, 0x4000
/* 1220 */ beqz   $t8, .L12F8
/* 1224 */ lw     $gp, 0x20($sp)
/* 1228 */ lw     $t9, GOT_objGetNearestType($gp)
/* 122C */ lui    $at, 0x437A
/* 1230 */ mtc1   $at, $f4
/* 1234 */ addiu  $a0, $zero, 0x15
/* 1238 */ lw     $a1, 0x38($sp)
/* 123C */ addiu  $a2, $sp, 0x30
/* 1240 */ jalr   $t9
/* 1244 */ swc1   $f4, 0x30($sp)
/* 1248 */ lw     $gp, 0x20($sp)
/* 124C */ beqz   $v0, .L12F0
/* 1250 */ sw     $v0, 0x868($s0)
/* 1254 */ lw     $a0, 0x908($s0)
/* 1258 */ beqz   $a0, .L127C
/* 125C */ nop
/* 1260 */ lw     $t0, GOT_gDLL_amsfx($gp)
/* 1264 */ lw     $t0, 0x0($t0)
/* 1268 */ lw     $t1, 0x0($t0)
/* 126C */ lw     $t9, 0x1C($t1)  # gDLL_amsfx[6]
/* 1270 */ jalr   $t9
/* 1274 */ nop
/* 1278 */ lw     $gp, 0x20($sp)
.L127C:
/* 127C */ lw     $t2, GOT_gDLL_amseq2($gp)
/* 1280 */ sw     $zero, 0x10($sp)
/* 1284 */ lw     $a0, 0x38($sp)
/* 1288 */ lw     $t2, 0x0($t2)
/* 128C */ addiu  $a1, $zero, 0xF6
/* 1290 */ or     $a2, $zero, $zero
/* 1294 */ lw     $t3, 0x0($t2)
/* 1298 */ or     $a3, $zero, $zero
/* 129C */ lw     $t9, 0x4($t3)  # gDLL_amseq2[0]
/* 12A0 */ jalr   $t9
/* 12A4 */ nop
/* 12A8 */ lw     $gp, 0x20($sp)
/* 12AC */ lw     $a0, 0x38($sp)
/* 12B0 */ lw     $a1, 0x2C($sp)
/* 12B4 */ lw     $t4, GOT_gDLL_objfsa($gp)
/* 12B8 */ addiu  $a2, $zero, 0x2
/* 12BC */ lw     $t4, 0x0($t4)
/* 12C0 */ lw     $t5, 0x0($t4)
/* 12C4 */ lw     $t9, 0x14($t5)  # gDLL_objfsa[4]
/* 12C8 */ jalr   $t9
/* 12CC */ nop
/* 12D0 */ lw     $a0, 0x868($s0)
/* 12D4 */ lw     $gp, 0x20($sp)
/* 12D8 */ lw     $t6, 0x68($a0)
/* 12DC */ lw     $t7, 0x0($t6)
/* 12E0 */ lw     $t9, 0x24($t7)
/* 12E4 */ jalr   $t9
/* 12E8 */ nop
/* 12EC */ lw     $gp, 0x20($sp)
.L12F0:
/* 12F0 */ b      .L1304
/* 12F4 */ or     $v0, $zero, $zero
.L12F8:
/* 12F8 */ lh     $v0, 0x910($s0)
.L12FC:
/* 12FC */ sltiu  $t8, $v0, 0x1
/* 1300 */ or     $v0, $t8, $zero
.L1304:
/* 1304 */ lw     $ra, 0x24($sp)
/* 1308 */ lw     $s0, 0x1C($sp)
/* 130C */ addiu  $sp, $sp, 0x38
/* 1310 */ jr     $ra
/* 1314 */ nop

# 1 or 2 from field 0x917
# export 11
glabel DR_CloudRunner_getDismountSide
/* 1318 */ lw     $v0, 0xB8($a0)
/* 131C */ addiu  $v1, $zero, 0x1
/* 1320 */ lbu    $t6, 0x917($v0)
/* 1324 */ beqz   $t6, .L1334
/* 1328 */ nop
/* 132C */ b      .L1334
/* 1330 */ addiu  $v1, $zero, 0x2
.L1334:
/* 1334 */ or     $v0, $v1, $zero
/* 1338 */ jr     $ra
/* 133C */ nop

# point (0, 16, -16) in the animal's space for the camera
# export 12
glabel DR_CloudRunner_getCameraFocus
/* 1340 */ lui    $gp, 0x0
/* 1344 */ ori    $gp, $gp, 0x0
/* 1348 */ nop
/* 134C */ addiu  $sp, $sp, -0x88
/* 1350 */ sw     $s0, 0x24($sp)
/* 1354 */ or     $s0, $a0, $zero
/* 1358 */ sw     $ra, 0x2C($sp)
/* 135C */ sw     $gp, 0x28($sp)
/* 1360 */ sw     $a1, 0x8C($sp)
/* 1364 */ sw     $a2, 0x90($sp)
/* 1368 */ sw     $a3, 0x94($sp)
/* 136C */ lwc1   $f4, 0xC($s0)
/* 1370 */ lw     $t9, GOT_mtxfFromTransform($gp)
/* 1374 */ lui    $at, 0x3F80
/* 1378 */ swc1   $f4, 0x3C($sp)
/* 137C */ lwc1   $f6, 0x10($s0)
/* 1380 */ mtc1   $at, $f10
/* 1384 */ addiu  $a0, $sp, 0x48
/* 1388 */ swc1   $f6, 0x40($sp)
/* 138C */ lwc1   $f8, 0x14($s0)
/* 1390 */ addiu  $a1, $sp, 0x30
/* 1394 */ swc1   $f8, 0x44($sp)
/* 1398 */ lh     $t6, 0x0($s0)
/* 139C */ sh     $t6, 0x30($sp)
/* 13A0 */ lh     $t7, 0x2($s0)
/* 13A4 */ sh     $t7, 0x32($sp)
/* 13A8 */ lh     $t8, 0x4($s0)
/* 13AC */ swc1   $f10, 0x38($sp)
/* 13B0 */ jalr   $t9
/* 13B4 */ sh     $t8, 0x34($sp)
/* 13B8 */ lw     $t9, 0x8C($sp)
/* 13BC */ lw     $gp, 0x28($sp)
/* 13C0 */ lw     $t0, 0x90($sp)
/* 13C4 */ sw     $t9, 0x10($sp)
/* 13C8 */ lw     $t9, GOT_mtxfTransformPoint($gp)
/* 13CC */ lw     $t1, 0x94($sp)
/* 13D0 */ addiu  $a0, $sp, 0x48
/* 13D4 */ addiu  $a1, $zero, 0x0
/* 13D8 */ lui    $a2, 0x4180
/* 13DC */ lui    $a3, 0xC180
/* 13E0 */ sw     $t0, 0x14($sp)
/* 13E4 */ jalr   $t9
/* 13E8 */ sw     $t1, 0x18($sp)
/* 13EC */ lw     $gp, 0x28($sp)
/* 13F0 */ lw     $ra, 0x2C($sp)
/* 13F4 */ lw     $s0, 0x24($sp)
/* 13F8 */ addiu  $sp, $sp, 0x88
/* 13FC */ jr     $ra
/* 1400 */ nop

# always 0
# export 13
glabel DR_CloudRunner_getRideState
/* 1404 */ sw     $a0, 0x0($sp)
/* 1408 */ or     $v0, $zero, $zero
/* 140C */ jr     $ra
/* 1410 */ nop

# stores ride state in 0x912; mounting stops its sequence
# export 14
glabel DR_CloudRunner_setRideState
/* 1414 */ lui    $gp, 0x0
/* 1418 */ ori    $gp, $gp, 0x0
/* 141C */ nop
/* 1420 */ addiu  $sp, $sp, -0x20
/* 1424 */ sw     $ra, 0x1C($sp)
/* 1428 */ sw     $gp, 0x18($sp)
/* 142C */ or     $a2, $a0, $zero
/* 1430 */ addiu  $v1, $zero, 0x1
/* 1434 */ lw     $v0, 0xB8($a2)
/* 1438 */ bne    $a1, $v1, .L1474
/* 143C */ sb     $a1, 0x912($v0)
/* 1440 */ sb     $zero, 0x34C($v0)
/* 1444 */ lh     $a0, 0xB4($a2)
/* 1448 */ addiu  $at, $zero, -0x1
/* 144C */ beql   $a0, $at, .L147C
/* 1450 */ lw     $ra, 0x1C($sp)
/* 1454 */ lw     $t6, GOT_gDLL_animseq($gp)
/* 1458 */ lw     $t6, 0x0($t6)
/* 145C */ lw     $t7, 0x0($t6)
/* 1460 */ lw     $t9, 0x4C($t7)  # gDLL_animseq[18]
/* 1464 */ jalr   $t9
/* 1468 */ nop
/* 146C */ b      .L1478
/* 1470 */ lw     $gp, 0x18($sp)
.L1474:
/* 1474 */ sb     $v1, 0x34C($v0)
.L1478:
/* 1478 */ lw     $ra, 0x1C($sp)
.L147C:
/* 147C */ addiu  $sp, $sp, 0x20
/* 1480 */ jr     $ra
/* 1484 */ nop

# same code as DIMSnowHorn1_getSteerLean: always 0: no lean for the rider's blend animation
# export 15
glabel DR_CloudRunner_getSteerLean
/* 1488 */ lui    $gp, 0x0
/* 148C */ ori    $gp, $gp, 0x0
/* 1490 */ nop
/* 1494 */ sw     $a0, 0x0($sp)
/* 1498 */ mtc1   $zero, $f4
/* 149C */ nop
/* 14A0 */ swc1   $f4, 0x0($a1)
/* 14A4 */ sw     $zero, 0x0($a2)
/* 14A8 */ jr     $ra
/* 14AC */ nop

# same code as DR_EarthWarrior_getRiderAnimSpeed: returns 5.0 and 0: rider copies the animal's animation progress
# export 16
glabel DR_CloudRunner_getRiderAnimSpeed
/* 14B0 */ lui    $gp, 0x0
/* 14B4 */ ori    $gp, $gp, 0x0
/* 14B8 */ nop
/* 14BC */ sw     $a0, 0x0($sp)
/* 14C0 */ lui    $at, 0x40A0
/* 14C4 */ mtc1   $at, $f4
/* 14C8 */ mtc1   $zero, $f0
/* 14CC */ swc1   $f4, 0x0($a1)
/* 14D0 */ jr     $ra
/* 14D4 */ nop

# always 0
# export 17
glabel DR_CloudRunner_getRacePlace
/* 14D8 */ sw     $a0, 0x0($sp)
/* 14DC */ or     $v0, $zero, $zero
/* 14E0 */ jr     $ra
/* 14E4 */ nop

# does nothing
# export 18
glabel DR_CloudRunner_emptyExport18
/* 14E8 */ sw     $a0, 0x0($sp)
/* 14EC */ jr     $ra
/* 14F0 */ nop

# same code as DR_EarthWarrior_applyRiderMatrix: matrix of attach point 2 at the given scale made current for the rider
# export 19
glabel DR_CloudRunner_applyRiderMatrix
/* 14F4 */ lui    $gp, 0x0
/* 14F8 */ ori    $gp, $gp, 0x0
/* 14FC */ nop
/* 1500 */ addiu  $sp, $sp, -0x50
/* 1504 */ sw     $ra, 0x24($sp)
/* 1508 */ sw     $gp, 0x20($sp)
/* 150C */ sw     $a0, 0x50($sp)
/* 1510 */ sw     $a1, 0x54($sp)
/* 1514 */ lw     $t9, GOT_objGetAttachMatrix($gp)
/* 1518 */ lw     $a0, 0x50($sp)
/* 151C */ addiu  $a1, $zero, 0x2
/* 1520 */ jalr   $t9
/* 1524 */ nop
/* 1528 */ lw     $gp, 0x20($sp)
/* 152C */ addiu  $t6, $sp, 0x40
/* 1530 */ sw     $v0, 0x4C($sp)
/* 1534 */ lw     $t9, GOT_objGetDefPoint($gp)
/* 1538 */ sw     $t6, 0x10($sp)
/* 153C */ lw     $a0, 0x50($sp)
/* 1540 */ addiu  $a1, $zero, 0x2
/* 1544 */ addiu  $a2, $sp, 0x48
/* 1548 */ jalr   $t9
/* 154C */ addiu  $a3, $sp, 0x44
/* 1550 */ lwc1   $f4, 0x48($sp)
/* 1554 */ lwc1   $f6, 0x44($sp)
/* 1558 */ lwc1   $f8, 0x40($sp)
/* 155C */ lw     $t7, 0x50($sp)
/* 1560 */ sh     $zero, 0x28($sp)
/* 1564 */ sh     $zero, 0x2A($sp)
/* 1568 */ sh     $zero, 0x2C($sp)
/* 156C */ swc1   $f4, 0x34($sp)
/* 1570 */ swc1   $f6, 0x38($sp)
/* 1574 */ swc1   $f8, 0x3C($sp)
/* 1578 */ lw     $t8, 0x50($t7)
/* 157C */ lwc1   $f10, 0x54($sp)
/* 1580 */ lw     $gp, 0x20($sp)
/* 1584 */ lwc1   $f16, 0x4($t8)
/* 1588 */ addiu  $a1, $sp, 0x28
/* 158C */ lw     $t9, GOT_mtxfFromTransform($gp)
/* 1590 */ div.s  $f18, $f10, $f16
/* 1594 */ lw     $a0, GOT_bss($gp)
/* 1598 */ addiu  $a0, $a0, %lo(bss_28)
/* 159C */ jalr   $t9
/* 15A0 */ swc1   $f18, 0x30($sp)
/* 15A4 */ lw     $gp, 0x20($sp)
/* 15A8 */ lw     $a1, 0x4C($sp)
/* 15AC */ lw     $a0, GOT_bss($gp)
/* 15B0 */ lw     $t9, GOT_mtxfMulAffine($gp)
/* 15B4 */ addiu  $a0, $a0, %lo(bss_28)
/* 15B8 */ jalr   $t9
/* 15BC */ or     $a2, $a0, $zero
/* 15C0 */ lw     $gp, 0x20($sp)
/* 15C4 */ lw     $t9, GOT_objSetNextMatrix($gp)
/* 15C8 */ lw     $a0, GOT_bss($gp)
/* 15CC */ jalr   $t9
/* 15D0 */ addiu  $a0, $a0, %lo(bss_28)
/* 15D4 */ lw     $gp, 0x20($sp)
/* 15D8 */ lw     $ra, 0x24($sp)
/* 15DC */ addiu  $sp, $sp, 0x50
/* 15E0 */ jr     $ra
/* 15E4 */ nop

# sequence callback; command 1 lets it fall to the ground, 2 ends the fall
glabel DR_CloudRunner_seqCallback
/* 15E8 */ lui    $gp, 0x0
/* 15EC */ ori    $gp, $gp, 0x0
/* 15F0 */ nop
/* 15F4 */ addiu  $sp, $sp, -0x70
/* 15F8 */ sw     $s2, 0x2C($sp)
/* 15FC */ sw     $s0, 0x24($sp)
/* 1600 */ or     $s0, $a0, $zero
/* 1604 */ or     $s2, $a2, $zero
/* 1608 */ sw     $ra, 0x4C($sp)
/* 160C */ sw     $fp, 0x48($sp)
/* 1610 */ sw     $gp, 0x44($sp)
/* 1614 */ sw     $s7, 0x40($sp)
/* 1618 */ sw     $s6, 0x3C($sp)
/* 161C */ sw     $s5, 0x38($sp)
/* 1620 */ sw     $s4, 0x34($sp)
/* 1624 */ sw     $s3, 0x30($sp)
/* 1628 */ sw     $s1, 0x28($sp)
/* 162C */ sdc1   $f20, 0x18($sp)
/* 1630 */ sw     $a1, 0x74($sp)
/* 1634 */ sw     $a3, 0x7C($sp)
/* 1638 */ lbu    $t6, 0xAF($s0)
/* 163C */ lw     $s5, 0xB8($s0)
/* 1640 */ or     $s1, $s2, $zero
/* 1644 */ ori    $t7, $t6, 0x8
/* 1648 */ sb     $t7, 0xAF($s0)
/* 164C */ lbu    $v1, 0x98($s2)
/* 1650 */ addiu  $s7, $zero, 0x2
/* 1654 */ addiu  $s6, $zero, 0x1
/* 1658 */ blez   $v1, .L1728
/* 165C */ or     $s4, $s5, $zero
/* 1660 */ mtc1   $zero, $f20
/* 1664 */ addiu  $fp, $zero, 0x1
/* 1668 */ lbu    $v0, 0x8E($s1)
.L166C:
/* 166C */ beql   $v0, $s6, .L1688
/* 1670 */ swc1   $f20, 0x28($s0)
/* 1674 */ beql   $v0, $s7, .L16F8
/* 1678 */ swc1   $f20, 0x28($s0)
/* 167C */ b      .L1718
/* 1680 */ addu   $v0, $v1, $s2
/* 1684 */ swc1   $f20, 0x28($s0)
.L1688:
/* 1688 */ sb     $fp, 0x921($s5)
/* 168C */ lw     $t9, GOT_objHitsOn($gp)
/* 1690 */ or     $a0, $s0, $zero
/* 1694 */ addiu  $s3, $s4, 0x4
/* 1698 */ jalr   $t9
/* 169C */ nop
/* 16A0 */ lw     $gp, 0x44($sp)
/* 16A4 */ or     $a0, $s0, $zero
/* 16A8 */ or     $a1, $s4, $zero
/* 16AC */ lw     $t9, GOT_text($gp)
/* 16B0 */ addiu  $a2, $zero, 0x2
/* 16B4 */ addiu  $t9, $t9, %lo(DR_CloudRunner_setCollisionShape)
/* 16B8 */ jalr   $t9
/* 16BC */ nop
/* 16C0 */ lw     $gp, 0x44($sp)
/* 16C4 */ or     $a0, $s0, $zero
/* 16C8 */ or     $a1, $s3, $zero
/* 16CC */ lw     $t8, GOT_gDLL_objcollide($gp)
/* 16D0 */ lw     $t8, 0x0($t8)
/* 16D4 */ lw     $t9, 0x0($t8)
/* 16D8 */ lw     $t9, 0x20($t9)  # gDLL_objcollide[7]
/* 16DC */ jalr   $t9
/* 16E0 */ nop
/* 16E4 */ lbu    $v1, 0x98($s2)
/* 16E8 */ lw     $gp, 0x44($sp)
/* 16EC */ b      .L1718
/* 16F0 */ addu   $v0, $v1, $s2
/* 16F4 */ swc1   $f20, 0x28($s0)
.L16F8:
/* 16F8 */ sb     $zero, 0x921($s5)
/* 16FC */ lw     $t9, GOT_objHitsOff($gp)
/* 1700 */ or     $a0, $s0, $zero
/* 1704 */ jalr   $t9
/* 1708 */ nop
/* 170C */ lbu    $v1, 0x98($s2)
/* 1710 */ lw     $gp, 0x44($sp)
/* 1714 */ addu   $v0, $v1, $s2
.L1718:
/* 1718 */ addiu  $s1, $s1, 0x1
/* 171C */ sltu   $at, $s1, $v0
/* 1720 */ bnel   $at, $zero, .L166C
/* 1724 */ lbu    $v0, 0x8E($s1)
.L1728:
/* 1728 */ lbu    $t0, 0x921($s5)
/* 172C */ addiu  $s6, $zero, 0x1
/* 1730 */ beqz   $t0, .L185C
/* 1734 */ nop
/* 1738 */ lw     $t1, GOT_D_8008C950($gp)
/* 173C */ lw     $s1, GOT_D_8008C958($gp)
/* 1740 */ lwc1   $f0, 0x28($s0)
/* 1744 */ lbu    $t1, 0x0($t1)
/* 1748 */ lwc1   $f4, 0x10($s0)
/* 174C */ lui    $at, 0x4F80
/* 1750 */ mtc1   $t1, $f6
/* 1754 */ bgez   $t1, .L1768
/* 1758 */ cvt.s.w $f8, $f6
/* 175C */ mtc1   $at, $f10
/* 1760 */ nop
/* 1764 */ add.s  $f8, $f8, $f10
.L1768:
/* 1768 */ mul.s  $f16, $f0, $f8
/* 176C */ lw     $at, GOT_ro($gp)
/* 1770 */ lw     $t2, GOT_gDLL_objcollide($gp)
/* 1774 */ addiu  $s3, $s4, 0x4
/* 1778 */ or     $a1, $s3, $zero
/* 177C */ or     $a0, $s0, $zero
/* 1780 */ sub.s  $f18, $f4, $f16
/* 1784 */ swc1   $f18, 0x10($s0)
/* 1788 */ lwc1   $f6, %lo(ro_8)($at)
/* 178C */ add.s  $f10, $f0, $f6
/* 1790 */ swc1   $f10, 0x28($s0)
/* 1794 */ sb     $s6, 0x25B($s4)
/* 1798 */ lw     $t2, 0x0($t2)
/* 179C */ lw     $a2, 0x0($s1)
/* 17A0 */ lw     $t3, 0x0($t2)
/* 17A4 */ lw     $t9, 0x10($t3)  # gDLL_objcollide[3]
/* 17A8 */ jalr   $t9
/* 17AC */ nop
/* 17B0 */ lw     $gp, 0x44($sp)
/* 17B4 */ or     $a0, $s0, $zero
/* 17B8 */ or     $a1, $s3, $zero
/* 17BC */ lw     $t4, GOT_gDLL_objcollide($gp)
/* 17C0 */ lw     $t4, 0x0($t4)
/* 17C4 */ lw     $t5, 0x0($t4)
/* 17C8 */ lw     $t9, 0x14($t5)  # gDLL_objcollide[4]
/* 17CC */ jalr   $t9
/* 17D0 */ nop
/* 17D4 */ lw     $gp, 0x44($sp)
/* 17D8 */ or     $a0, $s0, $zero
/* 17DC */ or     $a1, $s3, $zero
/* 17E0 */ lw     $t6, GOT_gDLL_objcollide($gp)
/* 17E4 */ lw     $a2, 0x0($s1)
/* 17E8 */ lw     $t6, 0x0($t6)
/* 17EC */ lw     $t7, 0x0($t6)
/* 17F0 */ lw     $t9, 0x18($t7)  # gDLL_objcollide[5]
/* 17F4 */ jalr   $t9
/* 17F8 */ nop
/* 17FC */ lb     $t8, 0x260($s4)
/* 1800 */ lw     $gp, 0x44($sp)
/* 1804 */ andi   $t0, $t8, 0x10
/* 1808 */ beqz   $t0, .L185C
/* 180C */ nop
/* 1810 */ lbu    $t1, 0x9D($s2)
/* 1814 */ addiu  $t3, $sp, 0x60
/* 1818 */ or     $a0, $s0, $zero
/* 181C */ ori    $t2, $t1, 0x4
/* 1820 */ sb     $t2, 0x9D($s2)
/* 1824 */ sh     $zero, 0x910($s5)
/* 1828 */ sb     $zero, 0x921($s5)
/* 182C */ lw     $t9, GOT_hitTrackHeightNearest($gp)
/* 1830 */ lw     $a3, 0x14($s0)
/* 1834 */ lw     $a2, 0x10($s0)
/* 1838 */ lw     $a1, 0xC($s0)
/* 183C */ sw     $zero, 0x14($sp)
/* 1840 */ jalr   $t9
/* 1844 */ sw     $t3, 0x10($sp)
/* 1848 */ lwc1   $f8, 0x10($s0)
/* 184C */ lwc1   $f4, 0x60($sp)
/* 1850 */ lw     $gp, 0x44($sp)
/* 1854 */ sub.s  $f16, $f8, $f4
/* 1858 */ swc1   $f16, 0x10($s0)
.L185C:
/* 185C */ lw     $t9, GOT_text($gp)
/* 1860 */ or     $a0, $s0, $zero
/* 1864 */ addiu  $t9, $t9, %lo(DR_CloudRunner_placeShadow)
/* 1868 */ jalr   $t9
/* 186C */ nop
/* 1870 */ lw     $gp, 0x44($sp)
/* 1874 */ or     $v0, $zero, $zero
/* 1878 */ lw     $ra, 0x4C($sp)
/* 187C */ ldc1   $f20, 0x18($sp)
/* 1880 */ lw     $s0, 0x24($sp)
/* 1884 */ lw     $s1, 0x28($sp)
/* 1888 */ lw     $s2, 0x2C($sp)
/* 188C */ lw     $s3, 0x30($sp)
/* 1890 */ lw     $s4, 0x34($sp)
/* 1894 */ lw     $s5, 0x38($sp)
/* 1898 */ lw     $s6, 0x3C($sp)
/* 189C */ lw     $s7, 0x40($sp)
/* 18A0 */ lw     $fp, 0x48($sp)
/* 18A4 */ jr     $ra
/* 18A8 */ addiu  $sp, $sp, 0x70

# same code as Sabre_stopMoving: sets all speeds to 0
glabel DR_CloudRunner_stopMoving
/* 18AC */ lui    $gp, 0x0
/* 18B0 */ ori    $gp, $gp, 0x0
/* 18B4 */ nop
/* 18B8 */ mtc1   $zero, $f0
/* 18BC */ nop
/* 18C0 */ swc1   $f0, 0x28C($a1)
/* 18C4 */ swc1   $f0, 0x27C($a1)
/* 18C8 */ swc1   $f0, 0x278($a1)
/* 18CC */ swc1   $f0, 0x24($a0)
/* 18D0 */ swc1   $f0, 0x28($a0)
/* 18D4 */ swc1   $f0, 0x2C($a0)
/* 18D8 */ jr     $ra
/* 18DC */ nop

# state 0: goes to state 1 (variant 0) or 2
glabel DR_CloudRunner_stateStart
/* 18E0 */ lui    $gp, 0x0
/* 18E4 */ ori    $gp, $gp, 0x0
/* 18E8 */ nop
/* 18EC */ addiu  $sp, $sp, -0x28
/* 18F0 */ sw     $ra, 0x1C($sp)
/* 18F4 */ sw     $gp, 0x18($sp)
/* 18F8 */ sw     $a1, 0x2C($sp)
/* 18FC */ sw     $a2, 0x30($sp)
/* 1900 */ lw     $v1, 0xB8($a0)
/* 1904 */ lbu    $t6, 0x914($v1)
/* 1908 */ bnez   $t6, .L1918
/* 190C */ nop
/* 1910 */ b      .L1958
/* 1914 */ addiu  $v0, $zero, 0x2
.L1918:
/* 1918 */ lw     $t9, GOT_objHitsOn($gp)
/* 191C */ sw     $v1, 0x24($sp)
/* 1920 */ jalr   $t9
/* 1924 */ nop
/* 1928 */ lw     $v1, 0x24($sp)
/* 192C */ lw     $gp, 0x18($sp)
/* 1930 */ addiu  $v0, $zero, 0x3
/* 1934 */ lh     $t7, 0x910($v1)
/* 1938 */ lbu    $t2, 0x920($v1)
/* 193C */ slt    $t8, $zero, $t7
/* 1940 */ andi   $t9, $t8, 0x1
/* 1944 */ sll    $t0, $t9, 4
/* 1948 */ andi   $t1, $t0, 0x10
/* 194C */ andi   $t3, $t2, 0xFFEF
/* 1950 */ or     $t4, $t1, $t3
/* 1954 */ sb     $t4, 0x920($v1)
.L1958:
/* 1958 */ lw     $ra, 0x1C($sp)
/* 195C */ addiu  $sp, $sp, 0x28
/* 1960 */ jr     $ra
/* 1964 */ nop

# state 1: random sequences while hanging on object 0x472, until its placement bit is set
glabel DR_CloudRunner_stateCaged
/* 1968 */ lui    $gp, 0x0
/* 196C */ ori    $gp, $gp, 0x0
/* 1970 */ nop
/* 1974 */ addiu  $sp, $sp, -0x30
/* 1978 */ sw     $s0, 0x14($sp)
/* 197C */ or     $s0, $a0, $zero
/* 1980 */ sw     $ra, 0x1C($sp)
/* 1984 */ sw     $gp, 0x18($sp)
/* 1988 */ sw     $a2, 0x38($sp)
/* 198C */ lw     $t6, 0x4C($s0)
/* 1990 */ or     $a0, $zero, $zero
/* 1994 */ sw     $t6, 0x24($sp)
/* 1998 */ lb     $t7, 0x272($a1)
/* 199C */ beqz   $t7, .L19CC
/* 19A0 */ nop
/* 19A4 */ lw     $t9, GOT_objHitsOff($gp)
/* 19A8 */ or     $a0, $s0, $zero
/* 19AC */ sw     $a1, 0x34($sp)
/* 19B0 */ jalr   $t9
/* 19B4 */ nop
/* 19B8 */ lw     $a1, 0x34($sp)
/* 19BC */ lw     $gp, 0x18($sp)
/* 19C0 */ or     $v0, $zero, $zero
/* 19C4 */ b      .L1B0C
/* 19C8 */ sb     $zero, 0x25B($a1)
.L19CC:
/* 19CC */ lw     $t9, GOT_mathRnd($gp)
/* 19D0 */ lw     $t8, 0xB8($s0)
/* 19D4 */ addiu  $a1, $zero, 0x78
/* 19D8 */ jalr   $t9
/* 19DC */ sw     $t8, 0x2C($sp)
/* 19E0 */ bnez   $v0, .L1A54
/* 19E4 */ lw     $gp, 0x18($sp)
/* 19E8 */ lw     $a0, 0xC4($s0)
/* 19EC */ beqz   $a0, .L1AC0
/* 19F0 */ nop
/* 19F4 */ lw     $a0, 0xC4($a0)
/* 19F8 */ beqz   $a0, .L1AC0
/* 19FC */ nop
/* 1A00 */ lh     $t9, 0x46($a0)
/* 1A04 */ addiu  $at, $zero, 0x472
/* 1A08 */ bne    $t9, $at, .L1AC0
/* 1A0C */ nop
/* 1A10 */ lw     $t9, GOT_mathRnd($gp)
/* 1A14 */ or     $a0, $zero, $zero
/* 1A18 */ addiu  $a1, $zero, 0x1
/* 1A1C */ jalr   $t9
/* 1A20 */ nop
/* 1A24 */ lw     $gp, 0x18($sp)
/* 1A28 */ or     $a0, $v0, $zero
/* 1A2C */ or     $a1, $s0, $zero
/* 1A30 */ lw     $t0, GOT_gDLL_animseq($gp)
/* 1A34 */ addiu  $a2, $zero, -0x1
/* 1A38 */ lw     $t0, 0x0($t0)
/* 1A3C */ lw     $t1, 0x0($t0)
/* 1A40 */ lw     $t9, 0x48($t1)  # gDLL_animseq[17]
/* 1A44 */ jalr   $t9
/* 1A48 */ nop
/* 1A4C */ b      .L1AC0
/* 1A50 */ lw     $gp, 0x18($sp)
.L1A54:
/* 1A54 */ lw     $a0, 0xC4($s0)
/* 1A58 */ beqz   $a0, .L1AC0
/* 1A5C */ nop
/* 1A60 */ lw     $a0, 0xC4($a0)
/* 1A64 */ beqz   $a0, .L1AC0
/* 1A68 */ nop
/* 1A6C */ lh     $t2, 0x46($a0)
/* 1A70 */ addiu  $at, $zero, 0x472
/* 1A74 */ bne    $t2, $at, .L1AC0
/* 1A78 */ nop
/* 1A7C */ lw     $t3, 0x68($a0)
/* 1A80 */ lw     $t4, 0x0($t3)
/* 1A84 */ lw     $t9, 0x20($t4)
/* 1A88 */ jalr   $t9
/* 1A8C */ nop
/* 1A90 */ beqz   $v0, .L1AC0
/* 1A94 */ lw     $gp, 0x18($sp)
/* 1A98 */ lw     $t5, GOT_gDLL_animseq($gp)
/* 1A9C */ addiu  $a0, $zero, 0x2
/* 1AA0 */ or     $a1, $s0, $zero
/* 1AA4 */ lw     $t5, 0x0($t5)
/* 1AA8 */ addiu  $a2, $zero, -0x1
/* 1AAC */ lw     $t6, 0x0($t5)
/* 1AB0 */ lw     $t9, 0x48($t6)  # gDLL_animseq[17]
/* 1AB4 */ jalr   $t9
/* 1AB8 */ nop
/* 1ABC */ lw     $gp, 0x18($sp)
.L1AC0:
/* 1AC0 */ lw     $t9, GOT_bitTableGet($gp)
/* 1AC4 */ lw     $t7, 0x24($sp)
/* 1AC8 */ jalr   $t9
/* 1ACC */ lh     $a0, 0x1E($t7)
/* 1AD0 */ beqz   $v0, .L1B08
/* 1AD4 */ lw     $gp, 0x18($sp)
/* 1AD8 */ lw     $v1, 0x2C($sp)
/* 1ADC */ sw     $zero, 0xC4($s0)
/* 1AE0 */ addiu  $v0, $zero, 0x3
/* 1AE4 */ lh     $t8, 0x910($v1)
/* 1AE8 */ lbu    $t4, 0x920($v1)
/* 1AEC */ slt    $t1, $zero, $t8
/* 1AF0 */ sll    $t2, $t1, 4
/* 1AF4 */ andi   $t3, $t2, 0x10
/* 1AF8 */ andi   $t5, $t4, 0xFFEF
/* 1AFC */ or     $t6, $t3, $t5
/* 1B00 */ b      .L1B0C
/* 1B04 */ sb     $t6, 0x920($v1)
.L1B08:
/* 1B08 */ or     $v0, $zero, $zero
.L1B0C:
/* 1B0C */ lw     $ra, 0x1C($sp)
/* 1B10 */ lw     $s0, 0x14($sp)
/* 1B14 */ addiu  $sp, $sp, 0x30
/* 1B18 */ jr     $ra
/* 1B1C */ nop

# state 2: stands still on the ground
glabel DR_CloudRunner_stateStand
/* 1B20 */ lui    $gp, 0x0
/* 1B24 */ ori    $gp, $gp, 0x0
/* 1B28 */ nop
/* 1B2C */ addiu  $sp, $sp, -0x28
/* 1B30 */ sw     $s0, 0x14($sp)
/* 1B34 */ or     $s0, $a1, $zero
/* 1B38 */ sw     $ra, 0x1C($sp)
/* 1B3C */ sw     $gp, 0x18($sp)
/* 1B40 */ sw     $a2, 0x30($sp)
/* 1B44 */ lw     $t6, 0x0($s0)
/* 1B48 */ lb     $t8, 0x272($s0)
/* 1B4C */ lui    $at, 0x20
/* 1B50 */ lw     $v1, 0xB8($a0)
/* 1B54 */ or     $t7, $t6, $at
/* 1B58 */ beqz   $t8, .L1C20
/* 1B5C */ sw     $t7, 0x0($s0)
/* 1B60 */ lw     $t9, GOT_text($gp)
/* 1B64 */ or     $a1, $s0, $zero
/* 1B68 */ sw     $v1, 0x24($sp)
/* 1B6C */ addiu  $t9, $t9, %lo(DR_CloudRunner_stopMoving)
/* 1B70 */ jalr   $t9
/* 1B74 */ sw     $a0, 0x28($sp)
/* 1B78 */ lw     $gp, 0x18($sp)
/* 1B7C */ lw     $a0, 0x28($sp)
/* 1B80 */ lw     $v1, 0x24($sp)
/* 1B84 */ lw     $at, GOT_ro($gp)
/* 1B88 */ sh     $zero, 0x32C($s0)
/* 1B8C */ or     $a1, $zero, $zero
/* 1B90 */ lwc1   $f4, %lo(ro_C)($at)
/* 1B94 */ lui    $at, 0x4140
/* 1B98 */ mtc1   $at, $f6
/* 1B9C */ swc1   $f4, 0x298($s0)
/* 1BA0 */ swc1   $f6, 0x2B0($s0)
/* 1BA4 */ lh     $t9, 0xA0($a0)
/* 1BA8 */ beql   $t9, $zero, .L1BD0
/* 1BAC */ lw     $t0, 0x920($v1)
/* 1BB0 */ lw     $t9, GOT_objSetAnim($gp)
/* 1BB4 */ addiu  $a2, $zero, 0x0
/* 1BB8 */ or     $a3, $zero, $zero
/* 1BBC */ jalr   $t9
/* 1BC0 */ sw     $v1, 0x24($sp)
/* 1BC4 */ lw     $gp, 0x18($sp)
/* 1BC8 */ lw     $v1, 0x24($sp)
/* 1BCC */ lw     $t0, 0x920($v1)
.L1BD0:
/* 1BD0 */ sll    $t2, $t0, 2
/* 1BD4 */ bgezl  $t2, .L1BF0
/* 1BD8 */ lw     $a0, 0x908($v1)
/* 1BDC */ lbu    $t3, 0x920($v1)
/* 1BE0 */ andi   $t4, $t3, 0xFFDF
/* 1BE4 */ sb     $t4, 0x920($v1)
/* 1BE8 */ sb     $zero, 0x25B($s0)
/* 1BEC */ lw     $a0, 0x908($v1)
.L1BF0:
/* 1BF0 */ beqz   $a0, .L1C20
/* 1BF4 */ nop
/* 1BF8 */ lw     $t5, GOT_gDLL_amsfx($gp)
/* 1BFC */ sw     $v1, 0x24($sp)
/* 1C00 */ lw     $t5, 0x0($t5)
/* 1C04 */ lw     $t6, 0x0($t5)
/* 1C08 */ lw     $t9, 0x1C($t6)  # gDLL_amsfx[6]
/* 1C0C */ jalr   $t9
/* 1C10 */ nop
/* 1C14 */ lw     $v1, 0x24($sp)
/* 1C18 */ lw     $gp, 0x18($sp)
/* 1C1C */ sw     $zero, 0x908($v1)
.L1C20:
/* 1C20 */ lw     $at, GOT_ro($gp)
/* 1C24 */ lwc1   $f8, 0x290($s0)
/* 1C28 */ addiu  $t7, $zero, 0x8
/* 1C2C */ lwc1   $f10, %lo(ro_10)($at)
/* 1C30 */ or     $v0, $zero, $zero
/* 1C34 */ c.lt.s $f8, $f10
/* 1C38 */ nop
/* 1C3C */ bc1fl  .L1C58
/* 1C40 */ sb     $t7, 0x923($v1)
/* 1C44 */ mtc1   $zero, $f16
/* 1C48 */ sh     $zero, 0x328($s0)
/* 1C4C */ sh     $zero, 0x32A($s0)
/* 1C50 */ swc1   $f16, 0x290($s0)
/* 1C54 */ sb     $t7, 0x923($v1)
.L1C58:
/* 1C58 */ lw     $ra, 0x1C($sp)
/* 1C5C */ lw     $s0, 0x14($sp)
/* 1C60 */ addiu  $sp, $sp, 0x28
/* 1C64 */ jr     $ra
/* 1C68 */ nop

# state 3: lies until energy is not 0, then gets up
glabel DR_CloudRunner_stateExhausted
/* 1C6C */ lui    $gp, 0x0
/* 1C70 */ ori    $gp, $gp, 0x0
/* 1C74 */ nop
/* 1C78 */ addiu  $sp, $sp, -0x28
/* 1C7C */ sw     $s1, 0x1C($sp)
/* 1C80 */ or     $s1, $a1, $zero
/* 1C84 */ sw     $ra, 0x24($sp)
/* 1C88 */ sw     $gp, 0x20($sp)
/* 1C8C */ sw     $s0, 0x18($sp)
/* 1C90 */ sw     $a2, 0x30($sp)
/* 1C94 */ lb     $t6, 0x272($s1)
/* 1C98 */ lw     $s0, 0xB8($a0)
/* 1C9C */ beql   $t6, $zero, .L1D04
/* 1CA0 */ lh     $v0, 0xA0($a0)
/* 1CA4 */ lbu    $t7, 0x920($s0)
/* 1CA8 */ mtc1   $zero, $f0
/* 1CAC */ andi   $t8, $t7, 0xFFEF
/* 1CB0 */ sb     $t8, 0x920($s0)
/* 1CB4 */ swc1   $f0, 0x28($a0)
/* 1CB8 */ lw     $t9, 0x920($s0)
/* 1CBC */ sll    $t1, $t9, 2
/* 1CC0 */ bgezl  $t1, .L1D04
/* 1CC4 */ lh     $v0, 0xA0($a0)
/* 1CC8 */ lbu    $t2, 0x920($s0)
/* 1CCC */ lw     $t9, GOT_text($gp)
/* 1CD0 */ or     $a1, $s1, $zero
/* 1CD4 */ andi   $t3, $t2, 0xFFDF
/* 1CD8 */ sb     $t3, 0x920($s0)
/* 1CDC */ lw     $a2, 0x920($s0)
/* 1CE0 */ addiu  $t9, $t9, %lo(DR_CloudRunner_setCollisionShape)
/* 1CE4 */ sw     $a0, 0x28($sp)
/* 1CE8 */ sll    $t4, $a2, 2
/* 1CEC */ srl    $t5, $t4, 31
/* 1CF0 */ jalr   $t9
/* 1CF4 */ andi   $a2, $t5, 0xFF
/* 1CF8 */ lw     $gp, 0x20($sp)
/* 1CFC */ lw     $a0, 0x28($sp)
/* 1D00 */ lh     $v0, 0xA0($a0)
.L1D04:
/* 1D04 */ mtc1   $zero, $f0
/* 1D08 */ addiu  $at, $zero, 0x203
/* 1D0C */ beq    $v0, $at, .L1D24
/* 1D10 */ addiu  $at, $zero, 0x20C
/* 1D14 */ beq    $v0, $at, .L1D58
/* 1D18 */ addiu  $a1, $zero, 0x203
/* 1D1C */ b      .L1D78
/* 1D20 */ nop
.L1D24:
/* 1D24 */ lh     $t7, 0x910($s0)
/* 1D28 */ beql   $t7, $zero, .L1DC4
/* 1D2C */ addiu  $t3, $zero, 0x8
/* 1D30 */ lw     $t9, GOT_objSetAnim($gp)
/* 1D34 */ mfc1   $a2, $f0
/* 1D38 */ addiu  $a1, $zero, 0x20C
/* 1D3C */ jalr   $t9
/* 1D40 */ or     $a3, $zero, $zero
/* 1D44 */ lw     $gp, 0x20($sp)
/* 1D48 */ lw     $at, GOT_ro($gp)
/* 1D4C */ lwc1   $f4, %lo(ro_14)($at)
/* 1D50 */ b      .L1DC0
/* 1D54 */ swc1   $f4, 0x298($s1)
.L1D58:
/* 1D58 */ lb     $t8, 0x33A($s1)
/* 1D5C */ beql   $t8, $zero, .L1DC4
/* 1D60 */ addiu  $t3, $zero, 0x8
/* 1D64 */ lbu    $t9, 0x83D($s0)
/* 1D68 */ addiu  $v0, $zero, 0x3
/* 1D6C */ andi   $t0, $t9, 0xFFFD
/* 1D70 */ b      .L1DCC
/* 1D74 */ sb     $t0, 0x83D($s0)
.L1D78:
/* 1D78 */ lw     $t9, GOT_objSetAnim($gp)
/* 1D7C */ mfc1   $a2, $f0
/* 1D80 */ or     $a3, $zero, $zero
/* 1D84 */ jalr   $t9
/* 1D88 */ sw     $a0, 0x28($sp)
/* 1D8C */ lw     $gp, 0x20($sp)
/* 1D90 */ lbu    $t1, 0x83D($s0)
/* 1D94 */ lw     $a0, 0x28($sp)
/* 1D98 */ lw     $t9, GOT_text($gp)
/* 1D9C */ ori    $t2, $t1, 0x2
/* 1DA0 */ sb     $t2, 0x83D($s0)
/* 1DA4 */ addiu  $t9, $t9, %lo(DR_CloudRunner_stopMoving)
/* 1DA8 */ jalr   $t9
/* 1DAC */ or     $a1, $s1, $zero
/* 1DB0 */ lw     $gp, 0x20($sp)
/* 1DB4 */ lw     $at, GOT_ro($gp)
/* 1DB8 */ lwc1   $f6, %lo(ro_18)($at)
/* 1DBC */ swc1   $f6, 0x298($s1)
.L1DC0:
/* 1DC0 */ addiu  $t3, $zero, 0x8
.L1DC4:
/* 1DC4 */ sb     $t3, 0x923($s0)
/* 1DC8 */ or     $v0, $zero, $zero
.L1DCC:
/* 1DCC */ lw     $ra, 0x24($sp)
/* 1DD0 */ lw     $s0, 0x18($sp)
/* 1DD4 */ lw     $s1, 0x1C($sp)
/* 1DD8 */ jr     $ra
/* 1DDC */ addiu  $sp, $sp, 0x28

# state 4: whole flight: wing beats, gliding, steering, walls
glabel DR_CloudRunner_stateFly
/* 1DE0 */ lui    $gp, 0x0
/* 1DE4 */ ori    $gp, $gp, 0x0
/* 1DE8 */ nop
/* 1DEC */ addiu  $sp, $sp, -0xD8
/* 1DF0 */ sw     $s2, 0x2C($sp)
/* 1DF4 */ sw     $s0, 0x24($sp)
/* 1DF8 */ or     $s0, $a0, $zero
/* 1DFC */ or     $s2, $a1, $zero
/* 1E00 */ sw     $ra, 0x34($sp)
/* 1E04 */ sw     $gp, 0x30($sp)
/* 1E08 */ sw     $s1, 0x28($sp)
/* 1E0C */ sw     $a2, 0xE0($sp)
/* 1E10 */ lw     $t7, GOT_data($gp)
/* 1E14 */ addiu  $t6, $sp, 0xB4
/* 1E18 */ lw     $t3, GOT_data($gp)
/* 1E1C */ addiu  $t7, $t7, %lo(data_138)
/* 1E20 */ lw     $at, 0x0($t7)
/* 1E24 */ lw     $t1, 0x4($t7)
/* 1E28 */ addiu  $t3, $t3, %lo(data_144)
/* 1E2C */ sw     $at, 0x0($t6)
/* 1E30 */ lw     $at, 0x8($t7)
/* 1E34 */ sw     $t1, 0x4($t6)
/* 1E38 */ addiu  $t2, $sp, 0xA8
/* 1E3C */ sw     $at, 0x8($t6)
/* 1E40 */ lw     $at, 0x0($t3)
/* 1E44 */ lw     $t9, 0x4($t3)
/* 1E48 */ lw     $t6, GOT_data($gp)
/* 1E4C */ sw     $at, 0x0($t2)
/* 1E50 */ lw     $at, 0x8($t3)
/* 1E54 */ sw     $t9, 0x4($t2)
/* 1E58 */ addiu  $t6, $t6, %lo(data_150)
/* 1E5C */ sw     $at, 0x8($t2)
/* 1E60 */ lw     $at, 0x0($t6)
/* 1E64 */ addiu  $t8, $sp, 0x90
/* 1E68 */ lw     $t5, 0x4($t6)
/* 1E6C */ sw     $at, 0x0($t8)
/* 1E70 */ lw     $at, 0x8($t6)
/* 1E74 */ addiu  $t4, $zero, -0x1
/* 1E78 */ sw     $t5, 0x4($t8)
/* 1E7C */ sw     $at, 0x8($t8)
/* 1E80 */ sw     $t4, 0x54($sp)
/* 1E84 */ lw     $t2, 0x0($s2)
/* 1E88 */ lb     $t9, 0x33A($s2)
/* 1E8C */ lui    $at, 0x20
/* 1E90 */ lw     $s1, 0xB8($s0)
/* 1E94 */ or     $t3, $t2, $at
/* 1E98 */ or     $v0, $zero, $zero
/* 1E9C */ beqz   $t9, .L1EBC
/* 1EA0 */ sw     $t3, 0x0($s2)
/* 1EA4 */ lbu    $t1, 0x920($s1)
/* 1EA8 */ addiu  $v0, $zero, 0x1
/* 1EAC */ andi   $t8, $t1, 0xFF7F
/* 1EB0 */ sb     $t8, 0x920($s1)
/* 1EB4 */ andi   $t6, $t8, 0xF7
/* 1EB8 */ sb     $t6, 0x920($s1)
.L1EBC:
/* 1EBC */ lw     $t9, GOT_hitAddExtraObject($gp)
/* 1EC0 */ or     $a0, $s0, $zero
/* 1EC4 */ sw     $v0, 0xD0($sp)
/* 1EC8 */ jalr   $t9
/* 1ECC */ nop
/* 1ED0 */ lb     $t5, 0x272($s2)
/* 1ED4 */ lw     $gp, 0x30($sp)
/* 1ED8 */ beqz   $t5, .L1FDC
/* 1EDC */ addiu  $t4, $zero, 0x1
/* 1EE0 */ sw     $t4, 0xD0($sp)
/* 1EE4 */ lw     $t2, 0x920($s1)
/* 1EE8 */ sll    $t9, $t2, 2
/* 1EEC */ bltz   $t9, .L1F28
/* 1EF0 */ nop
/* 1EF4 */ lbu    $t7, 0x920($s1)
/* 1EF8 */ lw     $t9, GOT_text($gp)
/* 1EFC */ or     $a0, $s0, $zero
/* 1F00 */ ori    $t8, $t7, 0x20
/* 1F04 */ sb     $t8, 0x920($s1)
/* 1F08 */ lw     $a2, 0x920($s1)
/* 1F0C */ addiu  $t9, $t9, %lo(DR_CloudRunner_setCollisionShape)
/* 1F10 */ or     $a1, $s2, $zero
/* 1F14 */ sll    $t6, $a2, 2
/* 1F18 */ srl    $t5, $t6, 31
/* 1F1C */ jalr   $t9
/* 1F20 */ andi   $a2, $t5, 0xFF
/* 1F24 */ lw     $gp, 0x30($sp)
.L1F28:
/* 1F28 */ lw     $t9, GOT_objSetAnim($gp)
/* 1F2C */ lw     $a1, GOT_data($gp)
/* 1F30 */ or     $a0, $s0, $zero
/* 1F34 */ addiu  $a2, $zero, 0x0
/* 1F38 */ or     $a3, $zero, $zero
/* 1F3C */ jalr   $t9
/* 1F40 */ lh     $a1, %lo(data_BC)($a1)
/* 1F44 */ lw     $gp, 0x30($sp)
/* 1F48 */ or     $a0, $s0, $zero
/* 1F4C */ or     $a1, $s2, $zero
/* 1F50 */ lw     $t2, GOT_data($gp)
/* 1F54 */ lh     $t2, %lo(data_D4)($t2)
/* 1F58 */ sh     $t2, 0x91C($s1)
/* 1F5C */ lh     $t3, 0x0($s0)
/* 1F60 */ sh     $t3, 0x91A($s1)
/* 1F64 */ lh     $t9, 0x4($s0)
/* 1F68 */ sh     $t9, 0x91E($s1)
/* 1F6C */ lw     $t9, GOT_text($gp)
/* 1F70 */ addiu  $t9, $t9, %lo(DR_CloudRunner_stopMoving)
/* 1F74 */ jalr   $t9
/* 1F78 */ nop
/* 1F7C */ lw     $gp, 0x30($sp)
/* 1F80 */ sw     $zero, 0x10($sp)
/* 1F84 */ sw     $zero, 0x14($sp)
/* 1F88 */ lw     $t1, GOT_gDLL_amsfx($gp)
/* 1F8C */ sw     $zero, 0x18($sp)
/* 1F90 */ or     $a0, $s0, $zero
/* 1F94 */ lw     $t1, 0x0($t1)
/* 1F98 */ addiu  $a1, $zero, 0x920
/* 1F9C */ addiu  $a2, $zero, 0x7F
/* 1FA0 */ lw     $t7, 0x0($t1)
/* 1FA4 */ addiu  $a3, $s1, 0x908
/* 1FA8 */ lw     $t9, 0xC($t7)  # gDLL_amsfx[2]
/* 1FAC */ jalr   $t9
/* 1FB0 */ nop
/* 1FB4 */ lbu    $t6, 0x920($s1)
/* 1FB8 */ lw     $gp, 0x30($sp)
/* 1FBC */ ori    $t5, $t6, 0x80
/* 1FC0 */ sb     $t5, 0x920($s1)
/* 1FC4 */ lwc1   $f4, 0xC($s0)
/* 1FC8 */ swc1   $f4, 0x858($s1)
/* 1FCC */ lwc1   $f6, 0x10($s0)
/* 1FD0 */ swc1   $f6, 0x85C($s1)
/* 1FD4 */ lwc1   $f8, 0x14($s0)
/* 1FD8 */ swc1   $f8, 0x860($s1)
.L1FDC:
/* 1FDC */ lw     $t4, 0x0($s2)
/* 1FE0 */ lui    $at, 0x100
/* 1FE4 */ lwc1   $f10, 0x290($s2)
/* 1FE8 */ or     $t2, $t4, $at
/* 1FEC */ lw     $at, GOT_ro($gp)
/* 1FF0 */ sw     $t2, 0x0($s2)
/* 1FF4 */ lwc1   $f4, %lo(ro_1C)($at)
/* 1FF8 */ c.lt.s $f10, $f4
/* 1FFC */ nop
/* 2000 */ bc1fl  .L202C
/* 2004 */ lwc1   $f4, 0x98($s0)
/* 2008 */ mtc1   $zero, $f6
/* 200C */ mtc1   $zero, $f8
/* 2010 */ mtc1   $zero, $f10
/* 2014 */ sh     $zero, 0x328($s2)
/* 2018 */ sh     $zero, 0x32A($s2)
/* 201C */ swc1   $f6, 0x288($s2)
/* 2020 */ swc1   $f8, 0x284($s2)
/* 2024 */ swc1   $f10, 0x290($s2)
/* 2028 */ lwc1   $f4, 0x98($s0)
.L202C:
/* 202C */ lw     $t3, GOT_data($gp)
/* 2030 */ or     $t0, $zero, $zero
/* 2034 */ swc1   $f4, 0xCC($sp)
/* 2038 */ lh     $v1, 0xA0($s0)
/* 203C */ lh     $t3, %lo(data_B4)($t3)
/* 2040 */ beql   $v1, $t3, .L207C
/* 2044 */ sltiu  $at, $t0, 0x6
/* 2048 */ lw     $t7, GOT_data($gp)
/* 204C */ sll    $t1, $zero, 1
/* 2050 */ addiu  $a0, $zero, 0x6
/* 2054 */ addiu  $t7, $t7, %lo(data_B4)
/* 2058 */ addu   $v0, $t1, $t7
/* 205C */ lh     $t9, 0x2($v0)
.L2060:
/* 2060 */ addiu  $t0, $t0, 0x1
/* 2064 */ addiu  $v0, $v0, 0x2
/* 2068 */ beql   $v1, $t9, .L207C
/* 206C */ sltiu  $at, $t0, 0x6
/* 2070 */ bnel   $t0, $a0, .L2060
/* 2074 */ lh     $t9, 0x2($v0)
/* 2078 */ sltiu  $at, $t0, 0x6
.L207C:
/* 207C */ bnel   $at, $zero, .L208C
/* 2080 */ lwc1   $f0, 0x24($s0)
/* 2084 */ addiu  $t0, $zero, 0x4
/* 2088 */ lwc1   $f0, 0x24($s0)
.L208C:
/* 208C */ lwc1   $f2, 0x2C($s0)
/* 2090 */ lw     $t9, GOT_sqrtf($gp)
/* 2094 */ mul.s  $f6, $f0, $f0
/* 2098 */ sw     $t0, 0xD4($sp)
/* 209C */ mul.s  $f8, $f2, $f2
/* 20A0 */ jalr   $t9
/* 20A4 */ add.s  $f12, $f6, $f8
/* 20A8 */ mtc1   $zero, $f16
/* 20AC */ lw     $gp, 0x30($sp)
/* 20B0 */ lw     $t0, 0xD4($sp)
/* 20B4 */ c.lt.s $f0, $f16
/* 20B8 */ nop
/* 20BC */ bc1f   .L20CC
/* 20C0 */ nop
/* 20C4 */ b      .L20F8
/* 20C8 */ mov.s  $f18, $f16
.L20CC:
/* 20CC */ lw     $at, GOT_ro($gp)
/* 20D0 */ lwc1   $f10, %lo(ro_20)($at)
/* 20D4 */ c.lt.s $f10, $f0
/* 20D8 */ nop
/* 20DC */ bc1fl  .L20F4
/* 20E0 */ mov.s  $f2, $f0
/* 20E4 */ lw     $at, GOT_ro($gp)
/* 20E8 */ b      .L20F4
/* 20EC */ lwc1   $f2, %lo(ro_24)($at)
/* 20F0 */ mov.s  $f2, $f0
.L20F4:
/* 20F4 */ mov.s  $f18, $f2
.L20F8:
/* 20F8 */ lw     $at, GOT_ro($gp)
/* 20FC */ lwc1   $f8, 0x28($s0)
/* 2100 */ lwc1   $f2, %lo(ro_28)($at)
/* 2104 */ lw     $at, GOT_ro($gp)
/* 2108 */ mul.s  $f4, $f2, $f18
/* 210C */ lwc1   $f6, %lo(ro_2C)($at)
/* 2110 */ slti   $at, $t0, 0x4
/* 2114 */ div.s  $f0, $f4, $f6
/* 2118 */ add.s  $f10, $f8, $f0
/* 211C */ mtc1   $zero, $f8
/* 2120 */ swc1   $f10, 0x28($s0)
/* 2124 */ lwc1   $f4, 0x28($s0)
/* 2128 */ c.lt.s $f8, $f18
/* 212C */ sub.s  $f6, $f4, $f2
/* 2130 */ bc1f   .L2360
/* 2134 */ swc1   $f6, 0x28($s0)
/* 2138 */ bnez   $at, .L2204
/* 213C */ addiu  $a0, $sp, 0x78
/* 2140 */ lh     $t8, 0x4($s0)
/* 2144 */ lui    $at, 0x3F80
/* 2148 */ mtc1   $at, $f10
/* 214C */ sh     $t8, 0x7C($sp)
/* 2150 */ lh     $t6, 0x91C($s1)
/* 2154 */ lw     $t9, GOT_vec3fRotate($gp)
/* 2158 */ lui    $at, 0xBF80
/* 215C */ addiu  $t5, $t6, -0x3FFF
/* 2160 */ sh     $t5, 0x7A($sp)
/* 2164 */ lh     $t4, 0x0($s0)
/* 2168 */ mtc1   $at, $f4
/* 216C */ swc1   $f16, 0x8C($sp)
/* 2170 */ swc1   $f16, 0x88($sp)
/* 2174 */ swc1   $f16, 0x84($sp)
/* 2178 */ swc1   $f0, 0x48($sp)
/* 217C */ sw     $t0, 0xD4($sp)
/* 2180 */ addiu  $a0, $sp, 0x78
/* 2184 */ addiu  $a1, $sp, 0xA8
/* 2188 */ swc1   $f10, 0x80($sp)
/* 218C */ sh     $t4, 0x78($sp)
/* 2190 */ jalr   $t9
/* 2194 */ swc1   $f4, 0x98($sp)
/* 2198 */ lw     $gp, 0x30($sp)
/* 219C */ addiu  $a0, $sp, 0x78
/* 21A0 */ addiu  $a1, $sp, 0x90
/* 21A4 */ lw     $t9, GOT_vec3fRotate($gp)
/* 21A8 */ jalr   $t9
/* 21AC */ nop
/* 21B0 */ lwc1   $f0, 0x48($sp)
/* 21B4 */ lwc1   $f6, 0xA8($sp)
/* 21B8 */ lwc1   $f10, 0xAC($sp)
/* 21BC */ lw     $gp, 0x30($sp)
/* 21C0 */ mul.s  $f8, $f6, $f0
/* 21C4 */ lwc1   $f6, 0xB0($sp)
/* 21C8 */ lw     $t0, 0xD4($sp)
/* 21CC */ mul.s  $f4, $f10, $f0
/* 21D0 */ mtc1   $zero, $f16
/* 21D4 */ mul.s  $f10, $f6, $f0
/* 21D8 */ swc1   $f8, 0xA8($sp)
/* 21DC */ swc1   $f4, 0xAC($sp)
/* 21E0 */ swc1   $f10, 0xB0($sp)
/* 21E4 */ lwc1   $f4, 0x24($s0)
/* 21E8 */ lwc1   $f10, 0x2C($s0)
/* 21EC */ add.s  $f6, $f4, $f8
/* 21F0 */ swc1   $f6, 0x24($s0)
/* 21F4 */ lwc1   $f4, 0xB0($sp)
/* 21F8 */ add.s  $f8, $f10, $f4
/* 21FC */ b      .L2360
/* 2200 */ swc1   $f8, 0x2C($s0)
.L2204:
/* 2204 */ lh     $t2, 0x4($s0)
/* 2208 */ lw     $t9, GOT_vec3fRotate($gp)
/* 220C */ lui    $at, 0x3F80
/* 2210 */ sh     $t2, 0x7C($sp)
/* 2214 */ lh     $t3, 0x91C($s1)
/* 2218 */ mtc1   $at, $f6
/* 221C */ addiu  $a1, $sp, 0x90
/* 2220 */ sh     $t3, 0x7A($sp)
/* 2224 */ lh     $t1, 0x0($s0)
/* 2228 */ swc1   $f16, 0x8C($sp)
/* 222C */ swc1   $f16, 0x88($sp)
/* 2230 */ swc1   $f16, 0x84($sp)
/* 2234 */ sw     $t0, 0xD4($sp)
/* 2238 */ swc1   $f6, 0x80($sp)
/* 223C */ jalr   $t9
/* 2240 */ sh     $t1, 0x78($sp)
/* 2244 */ lwc1   $f10, 0x24($s0)
/* 2248 */ lw     $gp, 0x30($sp)
/* 224C */ lw     $t0, 0xD4($sp)
/* 2250 */ neg.s  $f4, $f10
/* 2254 */ swc1   $f4, 0x9C($sp)
/* 2258 */ lwc1   $f8, 0x28($s0)
/* 225C */ neg.s  $f6, $f8
/* 2260 */ lwc1   $f8, 0x90($sp)
/* 2264 */ swc1   $f6, 0xA0($sp)
/* 2268 */ lwc1   $f10, 0x2C($s0)
/* 226C */ lwc1   $f6, 0x9C($sp)
/* 2270 */ neg.s  $f4, $f10
/* 2274 */ mul.s  $f10, $f8, $f6
/* 2278 */ swc1   $f4, 0xA4($sp)
/* 227C */ lwc1   $f4, 0x94($sp)
/* 2280 */ lwc1   $f8, 0xA0($sp)
/* 2284 */ mul.s  $f6, $f4, $f8
/* 2288 */ lwc1   $f8, 0xA4($sp)
/* 228C */ add.s  $f4, $f10, $f6
/* 2290 */ lwc1   $f10, 0x98($sp)
/* 2294 */ mul.s  $f6, $f8, $f10
/* 2298 */ mtc1   $zero, $f8
/* 229C */ add.s  $f0, $f6, $f4
/* 22A0 */ c.le.s $f8, $f0
/* 22A4 */ mov.s  $f12, $f0
/* 22A8 */ bc1t   .L22B4
/* 22AC */ nop
/* 22B0 */ neg.s  $f12, $f0
.L22B4:
/* 22B4 */ lw     $t9, GOT_vec3fNormalise($gp)
/* 22B8 */ addiu  $a0, $sp, 0x9C
/* 22BC */ sw     $t0, 0xD4($sp)
/* 22C0 */ jalr   $t9
/* 22C4 */ swc1   $f12, 0xC4($sp)
/* 22C8 */ lw     $gp, 0x30($sp)
/* 22CC */ lwc1   $f12, 0xC4($sp)
/* 22D0 */ lw     $t0, 0xD4($sp)
/* 22D4 */ lw     $at, GOT_ro($gp)
/* 22D8 */ mtc1   $zero, $f16
/* 22DC */ lwc1   $f10, %lo(ro_30)($at)
/* 22E0 */ lw     $at, GOT_ro($gp)
/* 22E4 */ mul.s  $f6, $f12, $f10
/* 22E8 */ lwc1   $f4, %lo(ro_34)($at)
/* 22EC */ lw     $at, GOT_ro($gp)
/* 22F0 */ lwc1   $f10, %lo(ro_38)($at)
/* 22F4 */ lw     $at, GOT_ro($gp)
/* 22F8 */ div.s  $f8, $f6, $f4
/* 22FC */ lwc1   $f4, %lo(ro_3C)($at)
/* 2300 */ mul.s  $f6, $f8, $f10
/* 2304 */ lwc1   $f10, 0x9C($sp)
/* 2308 */ mul.s  $f8, $f12, $f4
/* 230C */ add.s  $f2, $f8, $f6
/* 2310 */ lwc1   $f8, 0xA0($sp)
/* 2314 */ mul.s  $f4, $f10, $f2
/* 2318 */ lwc1   $f10, 0xA4($sp)
/* 231C */ mul.s  $f6, $f8, $f2
/* 2320 */ nop
/* 2324 */ mul.s  $f8, $f10, $f2
/* 2328 */ swc1   $f4, 0x9C($sp)
/* 232C */ swc1   $f6, 0xA0($sp)
/* 2330 */ swc1   $f8, 0xA4($sp)
/* 2334 */ lwc1   $f6, 0x24($s0)
/* 2338 */ add.s  $f10, $f4, $f6
/* 233C */ lwc1   $f4, 0x28($s0)
/* 2340 */ swc1   $f10, 0x24($s0)
/* 2344 */ lwc1   $f8, 0xA0($sp)
/* 2348 */ add.s  $f6, $f8, $f4
/* 234C */ lwc1   $f8, 0x2C($s0)
/* 2350 */ swc1   $f6, 0x28($s0)
/* 2354 */ lwc1   $f10, 0xA4($sp)
/* 2358 */ add.s  $f4, $f10, $f8
/* 235C */ swc1   $f4, 0x2C($s0)
.L2360:
/* 2360 */ lw     $at, GOT_ro($gp)
/* 2364 */ lwc1   $f10, 0x290($s2)
/* 2368 */ lwc1   $f6, %lo(ro_40)($at)
/* 236C */ lui    $at, 0x3C80
/* 2370 */ c.lt.s $f6, $f10
/* 2374 */ nop
/* 2378 */ bc1fl  .L2454
/* 237C */ sra    $t2, $t0, 1
/* 2380 */ sh     $zero, 0x7C($sp)
/* 2384 */ sh     $zero, 0x7A($sp)
/* 2388 */ mtc1   $at, $f0
/* 238C */ lh     $t7, 0x0($s0)
/* 2390 */ lui    $at, 0x3F80
/* 2394 */ mtc1   $at, $f8
/* 2398 */ swc1   $f16, 0x8C($sp)
/* 239C */ swc1   $f16, 0x88($sp)
/* 23A0 */ swc1   $f16, 0x84($sp)
/* 23A4 */ sh     $t7, 0x78($sp)
/* 23A8 */ swc1   $f8, 0x80($sp)
/* 23AC */ lwc1   $f6, 0x288($s2)
/* 23B0 */ lw     $t8, GOT_data($gp)
/* 23B4 */ sra    $v1, $t0, 1
/* 23B8 */ mul.s  $f10, $f6, $f0
/* 23BC */ sll    $t9, $v1, 2
/* 23C0 */ addiu  $t8, $t8, %lo(data_F8)
/* 23C4 */ addu   $t6, $t9, $t8
/* 23C8 */ lwc1   $f4, 0x0($t6)
/* 23CC */ lw     $t5, GOT_data($gp)
/* 23D0 */ addiu  $a0, $sp, 0x78
/* 23D4 */ mul.s  $f8, $f4, $f10
/* 23D8 */ addiu  $t5, $t5, %lo(data_104)
/* 23DC */ addu   $t4, $t9, $t5
/* 23E0 */ lw     $t9, GOT_vec3fRotate($gp)
/* 23E4 */ addiu  $a1, $sp, 0xA8
/* 23E8 */ swc1   $f8, 0xA8($sp)
/* 23EC */ lwc1   $f4, 0x284($s2)
/* 23F0 */ lwc1   $f6, 0x0($t4)
/* 23F4 */ swc1   $f16, 0xB0($sp)
/* 23F8 */ neg.s  $f10, $f4
/* 23FC */ sw     $t0, 0xD4($sp)
/* 2400 */ mul.s  $f8, $f10, $f0
/* 2404 */ nop
/* 2408 */ mul.s  $f4, $f6, $f8
/* 240C */ jalr   $t9
/* 2410 */ swc1   $f4, 0xAC($sp)
/* 2414 */ lwc1   $f10, 0xA8($sp)
/* 2418 */ lwc1   $f6, 0x24($s0)
/* 241C */ lw     $gp, 0x30($sp)
/* 2420 */ lw     $t0, 0xD4($sp)
/* 2424 */ add.s  $f8, $f10, $f6
/* 2428 */ lwc1   $f10, 0x28($s0)
/* 242C */ mtc1   $zero, $f16
/* 2430 */ swc1   $f8, 0x24($s0)
/* 2434 */ lwc1   $f4, 0xAC($sp)
/* 2438 */ add.s  $f6, $f4, $f10
/* 243C */ lwc1   $f4, 0x2C($s0)
/* 2440 */ swc1   $f6, 0x28($s0)
/* 2444 */ lwc1   $f8, 0xB0($sp)
/* 2448 */ add.s  $f10, $f8, $f4
/* 244C */ swc1   $f10, 0x2C($s0)
/* 2450 */ sra    $t2, $t0, 1
.L2454:
/* 2454 */ sw     $t2, 0x48($sp)
/* 2458 */ lui    $at, 0x3F00
/* 245C */ mtc1   $at, $f8
/* 2460 */ lwc1   $f6, 0x98($s0)
/* 2464 */ sll    $v1, $t2, 2
/* 2468 */ or     $t1, $zero, $zero
/* 246C */ c.lt.s $f6, $f8
/* 2470 */ lui    $at, 0x3F80
/* 2474 */ bc1fl  .L2484
/* 2478 */ lw     $t7, 0x920($s1)
/* 247C */ addiu  $t1, $zero, 0x1
/* 2480 */ lw     $t7, 0x920($s1)
.L2484:
/* 2484 */ srl    $t9, $t7, 31
/* 2488 */ and    $t8, $t9, $t1
/* 248C */ beql   $t8, $zero, .L2518
/* 2490 */ lwc1   $f0, 0x24($s0)
/* 2494 */ lh     $t6, 0x4($s0)
/* 2498 */ lw     $t9, GOT_vec3fRotate($gp)
/* 249C */ mtc1   $at, $f4
/* 24A0 */ sh     $t6, 0x7C($sp)
/* 24A4 */ lh     $t5, 0x91C($s1)
/* 24A8 */ addiu  $a0, $sp, 0x78
/* 24AC */ addiu  $a1, $sp, 0xB4
/* 24B0 */ sh     $t5, 0x7A($sp)
/* 24B4 */ lh     $t4, 0x0($s0)
/* 24B8 */ swc1   $f16, 0x8C($sp)
/* 24BC */ swc1   $f16, 0x88($sp)
/* 24C0 */ swc1   $f16, 0x84($sp)
/* 24C4 */ sw     $t0, 0xD4($sp)
/* 24C8 */ sw     $v1, 0x44($sp)
/* 24CC */ swc1   $f4, 0x80($sp)
/* 24D0 */ jalr   $t9
/* 24D4 */ sh     $t4, 0x78($sp)
/* 24D8 */ lwc1   $f10, 0xB4($sp)
/* 24DC */ lwc1   $f6, 0x24($s0)
/* 24E0 */ lw     $gp, 0x30($sp)
/* 24E4 */ lw     $v1, 0x44($sp)
/* 24E8 */ add.s  $f8, $f10, $f6
/* 24EC */ lw     $t0, 0xD4($sp)
/* 24F0 */ lwc1   $f10, 0x28($s0)
/* 24F4 */ swc1   $f8, 0x24($s0)
/* 24F8 */ lwc1   $f4, 0xB8($sp)
/* 24FC */ add.s  $f6, $f4, $f10
/* 2500 */ lwc1   $f4, 0x2C($s0)
/* 2504 */ swc1   $f6, 0x28($s0)
/* 2508 */ lwc1   $f8, 0xBC($sp)
/* 250C */ add.s  $f10, $f8, $f4
/* 2510 */ swc1   $f10, 0x2C($s0)
/* 2514 */ lwc1   $f0, 0x24($s0)
.L2518:
/* 2518 */ lwc1   $f14, 0x28($s0)
/* 251C */ lwc1   $f2, 0x2C($s0)
/* 2520 */ mul.s  $f6, $f0, $f0
/* 2524 */ lw     $t9, GOT_sqrtf($gp)
/* 2528 */ sw     $t0, 0xD4($sp)
/* 252C */ mul.s  $f8, $f14, $f14
/* 2530 */ sw     $v1, 0x44($sp)
/* 2534 */ mul.s  $f10, $f2, $f2
/* 2538 */ add.s  $f4, $f6, $f8
/* 253C */ jalr   $t9
/* 2540 */ add.s  $f12, $f10, $f4
/* 2544 */ lw     $gp, 0x30($sp)
/* 2548 */ lw     $v1, 0x44($sp)
/* 254C */ lw     $t0, 0xD4($sp)
/* 2550 */ lw     $t2, GOT_data($gp)
/* 2554 */ mov.s  $f18, $f0
/* 2558 */ addiu  $a0, $s0, 0x24
/* 255C */ addiu  $t2, $t2, %lo(data_110)
/* 2560 */ addu   $v0, $v1, $t2
/* 2564 */ lwc1   $f6, 0x0($v0)
/* 2568 */ c.lt.s $f6, $f0
/* 256C */ nop
/* 2570 */ bc1f   .L25FC
/* 2574 */ nop
/* 2578 */ lw     $t9, GOT_vec3fNormalise($gp)
/* 257C */ sw     $v0, 0x40($sp)
/* 2580 */ sw     $t0, 0xD4($sp)
/* 2584 */ jalr   $t9
/* 2588 */ swc1   $f18, 0xC0($sp)
/* 258C */ lw     $v0, 0x40($sp)
/* 2590 */ lwc1   $f18, 0xC0($sp)
/* 2594 */ lui    $at, 0x3F00
/* 2598 */ lwc1   $f8, 0x0($v0)
/* 259C */ mtc1   $at, $f2
/* 25A0 */ lwc1   $f6, 0x24($s0)
/* 25A4 */ add.s  $f10, $f8, $f18
/* 25A8 */ lw     $gp, 0x30($sp)
/* 25AC */ lw     $t0, 0xD4($sp)
/* 25B0 */ mul.s  $f4, $f10, $f2
/* 25B4 */ nop
/* 25B8 */ mul.s  $f8, $f4, $f6
/* 25BC */ swc1   $f8, 0x24($s0)
/* 25C0 */ lwc1   $f10, 0x0($v0)
/* 25C4 */ lwc1   $f8, 0x28($s0)
/* 25C8 */ add.s  $f4, $f10, $f18
/* 25CC */ mul.s  $f6, $f4, $f2
/* 25D0 */ nop
/* 25D4 */ mul.s  $f10, $f6, $f8
/* 25D8 */ swc1   $f10, 0x28($s0)
/* 25DC */ lwc1   $f4, 0x0($v0)
/* 25E0 */ lwc1   $f10, 0x2C($s0)
/* 25E4 */ add.s  $f6, $f4, $f18
/* 25E8 */ mul.s  $f8, $f6, $f2
/* 25EC */ nop
/* 25F0 */ mul.s  $f4, $f8, $f10
/* 25F4 */ b      .L26A0
/* 25F8 */ swc1   $f4, 0x2C($s0)
.L25FC:
/* 25FC */ lw     $t3, GOT_data($gp)
/* 2600 */ addiu  $t3, $t3, %lo(data_11C)
/* 2604 */ addu   $v0, $v1, $t3
/* 2608 */ lwc1   $f6, 0x0($v0)
/* 260C */ c.lt.s $f0, $f6
/* 2610 */ nop
/* 2614 */ bc1fl  .L26A4
/* 2618 */ slti   $at, $t0, 0x4
/* 261C */ lw     $t9, GOT_vec3fNormalise($gp)
/* 2620 */ addiu  $a0, $s0, 0x24
/* 2624 */ sw     $v0, 0x40($sp)
/* 2628 */ sw     $t0, 0xD4($sp)
/* 262C */ jalr   $t9
/* 2630 */ swc1   $f18, 0xC0($sp)
/* 2634 */ lw     $v0, 0x40($sp)
/* 2638 */ lwc1   $f18, 0xC0($sp)
/* 263C */ lui    $at, 0x3F00
/* 2640 */ lwc1   $f8, 0x0($v0)
/* 2644 */ mtc1   $at, $f2
/* 2648 */ lwc1   $f6, 0x24($s0)
/* 264C */ add.s  $f10, $f8, $f18
/* 2650 */ lw     $gp, 0x30($sp)
/* 2654 */ lw     $t0, 0xD4($sp)
/* 2658 */ mul.s  $f4, $f10, $f2
/* 265C */ nop
/* 2660 */ mul.s  $f8, $f4, $f6
/* 2664 */ swc1   $f8, 0x24($s0)
/* 2668 */ lwc1   $f10, 0x0($v0)
/* 266C */ lwc1   $f8, 0x28($s0)
/* 2670 */ add.s  $f4, $f10, $f18
/* 2674 */ mul.s  $f6, $f4, $f2
/* 2678 */ nop
/* 267C */ mul.s  $f10, $f6, $f8
/* 2680 */ swc1   $f10, 0x28($s0)
/* 2684 */ lwc1   $f4, 0x0($v0)
/* 2688 */ lwc1   $f10, 0x2C($s0)
/* 268C */ add.s  $f6, $f4, $f18
/* 2690 */ mul.s  $f8, $f6, $f2
/* 2694 */ nop
/* 2698 */ mul.s  $f4, $f8, $f10
/* 269C */ swc1   $f4, 0x2C($s0)
.L26A0:
/* 26A0 */ slti   $at, $t0, 0x4
.L26A4:
/* 26A4 */ bnel   $at, $zero, .L273C
/* 26A8 */ lwc1   $f6, 0x288($s2)
/* 26AC */ lwc1   $f6, 0x288($s2)
/* 26B0 */ lh     $t7, 0x91A($s1)
/* 26B4 */ lh     $t6, 0x91E($s1)
/* 26B8 */ trunc.w.s $f8, $f6
/* 26BC */ addiu  $v0, $zero, 0x3
/* 26C0 */ mfc1   $t1, $f8
/* 26C4 */ nop
/* 26C8 */ subu   $t8, $t7, $t1
/* 26CC */ sh     $t8, 0x91A($s1)
/* 26D0 */ lwc1   $f10, 0x288($s2)
/* 26D4 */ trunc.w.s $f4, $f10
/* 26D8 */ mfc1   $t4, $f4
/* 26DC */ nop
/* 26E0 */ sll    $t2, $t4, 3
/* 26E4 */ subu   $t3, $t6, $t2
/* 26E8 */ sh     $t3, 0x91E($s1)
/* 26EC */ lwc1   $f6, 0x284($s2)
/* 26F0 */ lh     $t9, 0x2($s0)
/* 26F4 */ trunc.w.s $f8, $f6
/* 26F8 */ mfc1   $t1, $f8
/* 26FC */ nop
/* 2700 */ multu  $t1, $v0
/* 2704 */ mflo   $t8
/* 2708 */ subu   $t5, $t9, $t8
/* 270C */ sh     $t5, 0x2($s0)
/* 2710 */ lwc1   $f10, 0x284($s2)
/* 2714 */ lh     $t4, 0x91C($s1)
/* 2718 */ trunc.w.s $f4, $f10
/* 271C */ mfc1   $t2, $f4
/* 2720 */ nop
/* 2724 */ multu  $t2, $v0
/* 2728 */ mflo   $t3
/* 272C */ subu   $t7, $t4, $t3
/* 2730 */ b      .L27BC
/* 2734 */ sh     $t7, 0x91C($s1)
/* 2738 */ lwc1   $f6, 0x288($s2)
.L273C:
/* 273C */ lh     $t1, 0x91A($s1)
/* 2740 */ lh     $t2, 0x91E($s1)
/* 2744 */ trunc.w.s $f8, $f6
/* 2748 */ mfc1   $t8, $f8
/* 274C */ nop
/* 2750 */ sll    $t5, $t8, 3
/* 2754 */ subu   $t6, $t1, $t5
/* 2758 */ sh     $t6, 0x91A($s1)
/* 275C */ lwc1   $f10, 0x288($s2)
/* 2760 */ trunc.w.s $f4, $f10
/* 2764 */ mfc1   $t3, $f4
/* 2768 */ nop
/* 276C */ subu   $t7, $t2, $t3
/* 2770 */ sh     $t7, 0x91E($s1)
/* 2774 */ lwc1   $f6, 0x284($s2)
/* 2778 */ lh     $t9, 0x2($s0)
/* 277C */ trunc.w.s $f8, $f6
/* 2780 */ mfc1   $t1, $f8
/* 2784 */ nop
/* 2788 */ sll    $t5, $t1, 2
/* 278C */ subu   $t5, $t5, $t1
/* 2790 */ sll    $t5, $t5, 1
/* 2794 */ subu   $t6, $t9, $t5
/* 2798 */ sh     $t6, 0x2($s0)
/* 279C */ lwc1   $f10, 0x284($s2)
/* 27A0 */ lh     $t4, 0x91C($s1)
/* 27A4 */ trunc.w.s $f4, $f10
/* 27A8 */ mfc1   $t3, $f4
/* 27AC */ nop
/* 27B0 */ sll    $t7, $t3, 2
/* 27B4 */ subu   $t8, $t4, $t7
/* 27B8 */ sh     $t8, 0x91C($s1)
.L27BC:
/* 27BC */ slti   $at, $t0, 0x4
/* 27C0 */ bnel   $at, $zero, .L2870
/* 27C4 */ lw     $t4, 0x48($sp)
/* 27C8 */ lw     $t9, GOT_arctan2f($gp)
/* 27CC */ lwc1   $f12, 0x24($s0)
/* 27D0 */ lwc1   $f14, 0x2C($s0)
/* 27D4 */ jalr   $t9
/* 27D8 */ sw     $t0, 0xD4($sp)
/* 27DC */ lh     $a0, 0x91A($s1)
/* 27E0 */ ori    $at, $zero, 0x8000
/* 27E4 */ addu   $t5, $v0, $at
/* 27E8 */ subu   $v1, $t5, $a0
/* 27EC */ sll    $t2, $v1, 16
/* 27F0 */ sra    $t3, $t2, 16
/* 27F4 */ ori    $at, $zero, 0x8001
/* 27F8 */ slt    $at, $t3, $at
/* 27FC */ lw     $gp, 0x30($sp)
/* 2800 */ lw     $t0, 0xD4($sp)
/* 2804 */ bnez   $at, .L2820
/* 2808 */ or     $v1, $t3, $zero
/* 280C */ lui    $at, 0xFFFF
/* 2810 */ ori    $at, $at, 0x1
/* 2814 */ addu   $v1, $t3, $at
/* 2818 */ sll    $t4, $v1, 16
/* 281C */ sra    $v1, $t4, 16
.L2820:
/* 2820 */ slti   $at, $v1, -0x8000
/* 2824 */ beqz   $at, .L2838
/* 2828 */ ori    $at, $zero, 0xFFFF
/* 282C */ addu   $v1, $v1, $at
/* 2830 */ sll    $t8, $v1, 16
/* 2834 */ sra    $v1, $t8, 16
.L2838:
/* 2838 */ bgez   $v1, .L2848
/* 283C */ sra    $t9, $v1, 6
/* 2840 */ addiu  $at, $v1, 0x3F
/* 2844 */ sra    $t9, $at, 6
.L2848:
/* 2848 */ lh     $t6, 0x91E($s1)
/* 284C */ addu   $t5, $a0, $t9
/* 2850 */ sh     $t5, 0x91A($s1)
/* 2854 */ bgez   $v1, .L2864
/* 2858 */ sra    $t2, $v1, 7
/* 285C */ addiu  $at, $v1, 0x7F
/* 2860 */ sra    $t2, $at, 7
.L2864:
/* 2864 */ addu   $t3, $t6, $t2
/* 2868 */ sh     $t3, 0x91E($s1)
/* 286C */ lw     $t4, 0x48($sp)
.L2870:
/* 2870 */ lw     $t8, GOT_data($gp)
/* 2874 */ lh     $v1, 0x91E($s1)
/* 2878 */ sll    $t7, $t4, 1
/* 287C */ addiu  $t8, $t8, %lo(data_F0)
/* 2880 */ addu   $t1, $t7, $t8
/* 2884 */ lh     $v0, 0x0($t1)
/* 2888 */ slt    $at, $v0, $v1
/* 288C */ beql   $at, $zero, .L28A0
/* 2890 */ negu   $a0, $v0
/* 2894 */ b      .L28B0
/* 2898 */ sh     $v0, 0x91E($s1)
/* 289C */ negu   $a0, $v0
.L28A0:
/* 28A0 */ slt    $at, $v1, $a0
/* 28A4 */ beql   $at, $zero, .L28B4
/* 28A8 */ lh     $v0, 0x91C($s1)
/* 28AC */ sh     $a0, 0x91E($s1)
.L28B0:
/* 28B0 */ lh     $v0, 0x91C($s1)
.L28B4:
/* 28B4 */ slti   $at, $v0, 0x4001
/* 28B8 */ bnez   $at, .L28C8
/* 28BC */ addiu  $t9, $zero, 0x4000
/* 28C0 */ b      .L28D8
/* 28C4 */ sh     $t9, 0x91C($s1)
.L28C8:
/* 28C8 */ slti   $at, $v0, -0x4000
/* 28CC */ beqz   $at, .L28D8
/* 28D0 */ addiu  $t5, $zero, -0x4000
/* 28D4 */ sh     $t5, 0x91C($s1)
.L28D8:
/* 28D8 */ lwc1   $f0, 0x24($s0)
/* 28DC */ lwc1   $f14, 0x28($s0)
/* 28E0 */ lh     $t6, 0x91A($s1)
/* 28E4 */ mul.s  $f6, $f0, $f0
/* 28E8 */ lwc1   $f2, 0x2C($s0)
/* 28EC */ sh     $t6, 0x0($s0)
/* 28F0 */ mul.s  $f8, $f14, $f14
/* 28F4 */ lh     $t2, 0x91E($s1)
/* 28F8 */ mul.s  $f4, $f2, $f2
/* 28FC */ sh     $t2, 0x4($s0)
/* 2900 */ lw     $t9, GOT_sqrtf($gp)
/* 2904 */ sw     $t0, 0xD4($sp)
/* 2908 */ add.s  $f10, $f6, $f8
/* 290C */ jalr   $t9
/* 2910 */ add.s  $f12, $f4, $f10
/* 2914 */ lw     $t0, 0xD4($sp)
/* 2918 */ lw     $t4, 0x920($s1)
/* 291C */ lw     $gp, 0x30($sp)
/* 2920 */ andi   $t3, $t0, 0xFE
/* 2924 */ srl    $t7, $t4, 31
/* 2928 */ mov.s  $f18, $f0
/* 292C */ bnez   $t7, .L29A8
/* 2930 */ or     $t0, $t3, $zero
/* 2934 */ lw     $t8, 0x310($s2)
/* 2938 */ addiu  $t9, $zero, 0x1
/* 293C */ andi   $t1, $t8, 0x4000
/* 2940 */ beql   $t1, $zero, .L29AC
/* 2944 */ lw     $t7, 0x0($s2)
/* 2948 */ lw     $t5, GOT_gDLL_amsfx($gp)
/* 294C */ sw     $zero, 0x10($sp)
/* 2950 */ sw     $zero, 0x14($sp)
/* 2954 */ lw     $t5, 0x0($t5)
/* 2958 */ sw     $zero, 0x18($sp)
/* 295C */ sw     $t9, 0xD0($sp)
/* 2960 */ sw     $t3, 0xD4($sp)
/* 2964 */ swc1   $f18, 0xC0($sp)
/* 2968 */ lw     $t6, 0x0($t5)
/* 296C */ lw     $a1, GOT_data($gp)
/* 2970 */ or     $a0, $s0, $zero
/* 2974 */ lw     $t9, 0xC($t6)  # gDLL_amsfx[2]
/* 2978 */ addiu  $a2, $zero, 0x7F
/* 297C */ or     $a3, $zero, $zero
/* 2980 */ jalr   $t9
/* 2984 */ lhu    $a1, %lo(data_0+2)($a1)
/* 2988 */ lbu    $t3, 0x920($s1)
/* 298C */ mtc1   $zero, $f6
/* 2990 */ lw     $gp, 0x30($sp)
/* 2994 */ lw     $t0, 0xD4($sp)
/* 2998 */ lwc1   $f18, 0xC0($sp)
/* 299C */ ori    $t4, $t3, 0x80
/* 29A0 */ sb     $t4, 0x920($s1)
/* 29A4 */ swc1   $f6, 0xCC($sp)
.L29A8:
/* 29A8 */ lw     $t7, 0x0($s2)
.L29AC:
/* 29AC */ sll    $t8, $t7, 9
/* 29B0 */ bgez   $t8, .L2C40
/* 29B4 */ nop
/* 29B8 */ lwc1   $f8, 0x80($s0)
/* 29BC */ lwc1   $f4, 0x858($s1)
/* 29C0 */ lw     $t9, GOT_sqrtf($gp)
/* 29C4 */ sub.s  $f10, $f8, $f4
/* 29C8 */ swc1   $f10, 0x60($sp)
/* 29CC */ lwc1   $f8, 0x85C($s1)
/* 29D0 */ lwc1   $f6, 0x84($s0)
/* 29D4 */ sub.s  $f4, $f6, $f8
/* 29D8 */ swc1   $f4, 0x64($sp)
/* 29DC */ lwc1   $f6, 0x860($s1)
/* 29E0 */ lwc1   $f10, 0x88($s0)
/* 29E4 */ lwc1   $f4, 0x60($sp)
/* 29E8 */ swc1   $f18, 0xC0($sp)
/* 29EC */ sub.s  $f8, $f10, $f6
/* 29F0 */ mul.s  $f10, $f4, $f4
/* 29F4 */ lwc1   $f6, 0x64($sp)
/* 29F8 */ sw     $t0, 0xD4($sp)
/* 29FC */ swc1   $f8, 0x68($sp)
/* 2A00 */ mul.s  $f8, $f6, $f6
/* 2A04 */ lwc1   $f6, 0x68($sp)
/* 2A08 */ add.s  $f4, $f10, $f8
/* 2A0C */ mul.s  $f10, $f6, $f6
/* 2A10 */ jalr   $t9
/* 2A14 */ add.s  $f12, $f10, $f4
/* 2A18 */ mtc1   $zero, $f14
/* 2A1C */ lw     $gp, 0x30($sp)
/* 2A20 */ lw     $t0, 0xD4($sp)
/* 2A24 */ c.lt.s $f0, $f14
/* 2A28 */ lwc1   $f18, 0xC0($sp)
/* 2A2C */ lui    $at, 0x41F0
/* 2A30 */ addiu  $a0, $sp, 0x60
/* 2A34 */ bc1fl  .L2A48
/* 2A38 */ mtc1   $at, $f8
/* 2A3C */ b      .L2A70
/* 2A40 */ mov.s  $f12, $f14
/* 2A44 */ mtc1   $at, $f8
.L2A48:
/* 2A48 */ lui    $at, 0x41F0
/* 2A4C */ c.lt.s $f8, $f0
/* 2A50 */ nop
/* 2A54 */ bc1fl  .L2A6C
/* 2A58 */ mov.s  $f2, $f0
/* 2A5C */ mtc1   $at, $f2
/* 2A60 */ b      .L2A70
/* 2A64 */ mov.s  $f12, $f2
/* 2A68 */ mov.s  $f2, $f0
.L2A6C:
/* 2A6C */ mov.s  $f12, $f2
.L2A70:
/* 2A70 */ lw     $t9, GOT_vec3fNormalise($gp)
/* 2A74 */ sw     $t0, 0xD4($sp)
/* 2A78 */ swc1   $f12, 0x70($sp)
/* 2A7C */ jalr   $t9
/* 2A80 */ swc1   $f18, 0xC0($sp)
/* 2A84 */ lw     $gp, 0x30($sp)
/* 2A88 */ lwc1   $f18, 0xC0($sp)
/* 2A8C */ lwc1   $f12, 0x70($sp)
/* 2A90 */ lw     $at, GOT_ro($gp)
/* 2A94 */ lwc1   $f14, 0x64($sp)
/* 2A98 */ lw     $t0, 0xD4($sp)
/* 2A9C */ lwc1   $f6, %lo(ro_44)($at)
/* 2AA0 */ lw     $at, GOT_ro($gp)
/* 2AA4 */ div.s  $f16, $f18, $f6
/* 2AA8 */ lwc1   $f10, %lo(ro_48)($at)
/* 2AAC */ lui    $at, 0x41F0
/* 2AB0 */ mtc1   $at, $f6
/* 2AB4 */ mul.s  $f4, $f16, $f16
/* 2AB8 */ add.s  $f8, $f10, $f4
/* 2ABC */ lwc1   $f4, 0xE0($sp)
/* 2AC0 */ div.s  $f10, $f12, $f6
/* 2AC4 */ lwc1   $f6, 0x60($sp)
/* 2AC8 */ mul.s  $f12, $f10, $f8
/* 2ACC */ lwc1   $f8, 0x68($sp)
/* 2AD0 */ div.s  $f2, $f12, $f4
/* 2AD4 */ mul.s  $f10, $f6, $f2
/* 2AD8 */ mtc1   $zero, $f6
/* 2ADC */ mul.s  $f14, $f14, $f2
/* 2AE0 */ swc1   $f10, 0x60($sp)
/* 2AE4 */ mul.s  $f4, $f8, $f2
/* 2AE8 */ c.lt.s $f14, $f6
/* 2AEC */ nop
/* 2AF0 */ bc1f   .L2B00
/* 2AF4 */ swc1   $f4, 0x68($sp)
/* 2AF8 */ mtc1   $zero, $f14
/* 2AFC */ nop
.L2B00:
/* 2B00 */ lw     $at, GOT_ro($gp)
/* 2B04 */ mtc1   $zero, $f8
/* 2B08 */ lwc1   $f10, %lo(ro_4C)($at)
/* 2B0C */ lui    $at, 0x40A0
/* 2B10 */ mul.s  $f14, $f14, $f10
/* 2B14 */ c.le.s $f8, $f14
/* 2B18 */ nop
/* 2B1C */ bc1fl  .L2B34
/* 2B20 */ neg.s  $f2, $f14
/* 2B24 */ mov.s  $f2, $f14
/* 2B28 */ b      .L2B38
/* 2B2C */ swc1   $f14, 0x64($sp)
/* 2B30 */ neg.s  $f2, $f14
.L2B34:
/* 2B34 */ swc1   $f14, 0x64($sp)
.L2B38:
/* 2B38 */ mtc1   $at, $f14
/* 2B3C */ mtc1   $zero, $f6
/* 2B40 */ lwc1   $f10, 0x60($sp)
/* 2B44 */ sub.s  $f4, $f14, $f2
/* 2B48 */ div.s  $f12, $f4, $f14
/* 2B4C */ c.lt.s $f12, $f6
/* 2B50 */ nop
/* 2B54 */ bc1f   .L2B64
/* 2B58 */ nop
/* 2B5C */ mtc1   $zero, $f12
/* 2B60 */ nop
.L2B64:
/* 2B64 */ mul.s  $f8, $f10, $f12
/* 2B68 */ lwc1   $f4, 0x64($sp)
/* 2B6C */ lwc1   $f10, 0x68($sp)
/* 2B70 */ or     $a0, $s0, $zero
/* 2B74 */ mul.s  $f6, $f4, $f12
/* 2B78 */ nop
/* 2B7C */ mul.s  $f4, $f10, $f12
/* 2B80 */ swc1   $f8, 0x60($sp)
/* 2B84 */ swc1   $f6, 0x64($sp)
/* 2B88 */ swc1   $f4, 0x68($sp)
/* 2B8C */ lwc1   $f6, 0x24($s0)
/* 2B90 */ lwc1   $f4, 0x28($s0)
/* 2B94 */ add.s  $f10, $f6, $f8
/* 2B98 */ swc1   $f10, 0x24($s0)
/* 2B9C */ lwc1   $f6, 0x64($sp)
/* 2BA0 */ lwc1   $f10, 0x2C($s0)
/* 2BA4 */ lw     $a1, 0x24($s0)
/* 2BA8 */ add.s  $f8, $f4, $f6
/* 2BAC */ swc1   $f8, 0x28($s0)
/* 2BB0 */ lwc1   $f4, 0x68($sp)
/* 2BB4 */ lw     $a2, 0x28($s0)
/* 2BB8 */ add.s  $f6, $f10, $f4
/* 2BBC */ swc1   $f6, 0x2C($s0)
/* 2BC0 */ lwc1   $f8, 0x858($s1)
/* 2BC4 */ lw     $a3, 0x2C($s0)
/* 2BC8 */ swc1   $f8, 0xC($s0)
/* 2BCC */ lwc1   $f10, 0x85C($s1)
/* 2BD0 */ swc1   $f10, 0x10($s0)
/* 2BD4 */ lwc1   $f4, 0x860($s1)
/* 2BD8 */ swc1   $f4, 0x14($s0)
/* 2BDC */ lw     $t9, GOT_objMove($gp)
/* 2BE0 */ swc1   $f18, 0xC0($sp)
/* 2BE4 */ sw     $t0, 0xD4($sp)
/* 2BE8 */ jalr   $t9
/* 2BEC */ nop
/* 2BF0 */ lb     $t1, 0x260($s2)
/* 2BF4 */ lw     $gp, 0x30($sp)
/* 2BF8 */ lw     $t0, 0xD4($sp)
/* 2BFC */ andi   $t5, $t1, 0x10
/* 2C00 */ beqz   $t5, .L2C24
/* 2C04 */ lwc1   $f18, 0xC0($sp)
/* 2C08 */ bnel   $t0, $zero, .L2C28
/* 2C0C */ lwc1   $f8, 0xC($s0)
/* 2C10 */ lw     $at, GOT_ro($gp)
/* 2C14 */ addiu  $v0, $zero, 0x3
/* 2C18 */ lwc1   $f6, %lo(ro_50)($at)
/* 2C1C */ b      .L2DF4
/* 2C20 */ swc1   $f6, 0x28($s0)
.L2C24:
/* 2C24 */ lwc1   $f8, 0xC($s0)
.L2C28:
/* 2C28 */ swc1   $f8, 0x858($s1)
/* 2C2C */ lwc1   $f10, 0x10($s0)
/* 2C30 */ swc1   $f10, 0x85C($s1)
/* 2C34 */ lwc1   $f4, 0x14($s0)
/* 2C38 */ b      .L2C6C
/* 2C3C */ swc1   $f4, 0x860($s1)
.L2C40:
/* 2C40 */ lw     $t9, GOT_objMove($gp)
/* 2C44 */ lw     $a1, 0x24($s0)
/* 2C48 */ lw     $a2, 0x28($s0)
/* 2C4C */ lw     $a3, 0x2C($s0)
/* 2C50 */ swc1   $f18, 0xC0($sp)
/* 2C54 */ sw     $t0, 0xD4($sp)
/* 2C58 */ jalr   $t9
/* 2C5C */ or     $a0, $s0, $zero
/* 2C60 */ lw     $gp, 0x30($sp)
/* 2C64 */ lw     $t0, 0xD4($sp)
/* 2C68 */ lwc1   $f18, 0xC0($sp)
.L2C6C:
/* 2C6C */ lw     $t6, 0x920($s1)
/* 2C70 */ sll    $t2, $t6, 4
/* 2C74 */ bltzl  $t2, .L2CE0
/* 2C78 */ lw     $t6, 0xD0($sp)
/* 2C7C */ lw     $t3, 0x310($s2)
/* 2C80 */ or     $a0, $zero, $zero
/* 2C84 */ ori    $a1, $zero, 0x8000
/* 2C88 */ andi   $t4, $t3, 0x8000
/* 2C8C */ beqz   $t4, .L2CDC
/* 2C90 */ addiu  $t7, $zero, 0x1
/* 2C94 */ lw     $t9, GOT_joyMaskButtons($gp)
/* 2C98 */ mtc1   $zero, $f6
/* 2C9C */ sw     $t7, 0xD0($sp)
/* 2CA0 */ sw     $t0, 0xD4($sp)
/* 2CA4 */ swc1   $f18, 0xC0($sp)
/* 2CA8 */ jalr   $t9
/* 2CAC */ swc1   $f6, 0xCC($sp)
/* 2CB0 */ lw     $gp, 0x30($sp)
/* 2CB4 */ lw     $t0, 0xD4($sp)
/* 2CB8 */ lwc1   $f18, 0xC0($sp)
/* 2CBC */ lw     $at, GOT_ro($gp)
/* 2CC0 */ addiu  $a1, $zero, 0x20D
/* 2CC4 */ lwc1   $f8, %lo(ro_54)($at)
/* 2CC8 */ swc1   $f8, 0x6C($sp)
/* 2CCC */ lbu    $t1, 0x920($s1)
/* 2CD0 */ ori    $t5, $t1, 0x8
/* 2CD4 */ sb     $t5, 0x920($s1)
/* 2CD8 */ sw     $a1, 0x54($sp)
.L2CDC:
/* 2CDC */ lw     $t6, 0xD0($sp)
.L2CE0:
/* 2CE0 */ lw     $a1, 0x54($sp)
/* 2CE4 */ beqz   $t6, .L2D84
/* 2CE8 */ addiu  $at, $zero, -0x1
/* 2CEC */ bne    $a1, $at, .L2D60
/* 2CF0 */ or     $a0, $s0, $zero
/* 2CF4 */ lw     $t2, 0x920($s1)
/* 2CF8 */ lw     $t8, GOT_data($gp)
/* 2CFC */ sll    $t9, $t0, 1
/* 2D00 */ srl    $t3, $t2, 31
/* 2D04 */ sll    $t4, $t3, 1
/* 2D08 */ addu   $t7, $t9, $t4
/* 2D0C */ lw     $t9, GOT_objSetAnim($gp)
/* 2D10 */ addiu  $t8, $t8, %lo(data_B4)
/* 2D14 */ addu   $t1, $t7, $t8
/* 2D18 */ lh     $a1, 0x0($t1)
/* 2D1C */ swc1   $f18, 0xC0($sp)
/* 2D20 */ sw     $t0, 0xD4($sp)
/* 2D24 */ or     $a0, $s0, $zero
/* 2D28 */ lw     $a2, 0xCC($sp)
/* 2D2C */ jalr   $t9
/* 2D30 */ or     $a3, $zero, $zero
/* 2D34 */ lw     $gp, 0x30($sp)
/* 2D38 */ lw     $t0, 0xD4($sp)
/* 2D3C */ lwc1   $f18, 0xC0($sp)
/* 2D40 */ lw     $t2, GOT_data($gp)
/* 2D44 */ sra    $t5, $t0, 1
/* 2D48 */ sll    $t6, $t5, 2
/* 2D4C */ addiu  $t2, $t2, %lo(data_128)
/* 2D50 */ addu   $t3, $t6, $t2
/* 2D54 */ lwc1   $f10, 0x0($t3)
/* 2D58 */ b      .L2D84
/* 2D5C */ swc1   $f10, 0x298($s2)
.L2D60:
/* 2D60 */ lw     $t9, GOT_objSetAnim($gp)
/* 2D64 */ lw     $a2, 0xCC($sp)
/* 2D68 */ or     $a3, $zero, $zero
/* 2D6C */ jalr   $t9
/* 2D70 */ swc1   $f18, 0xC0($sp)
/* 2D74 */ lwc1   $f4, 0x6C($sp)
/* 2D78 */ lw     $gp, 0x30($sp)
/* 2D7C */ lwc1   $f18, 0xC0($sp)
/* 2D80 */ swc1   $f4, 0x298($s2)
.L2D84:
/* 2D84 */ lui    $at, 0x4220
/* 2D88 */ mtc1   $at, $f6
/* 2D8C */ nop
/* 2D90 */ mul.s  $f8, $f18, $f6
/* 2D94 */ trunc.w.s $f10, $f8
/* 2D98 */ mfc1   $v0, $f10
/* 2D9C */ nop
/* 2DA0 */ slti   $at, $v0, 0x14
/* 2DA4 */ beql   $at, $zero, .L2DB8
/* 2DA8 */ slti   $at, $v0, 0x80
/* 2DAC */ b      .L2DCC
/* 2DB0 */ addiu  $v0, $zero, 0x14
/* 2DB4 */ slti   $at, $v0, 0x80
.L2DB8:
/* 2DB8 */ bnez   $at, .L2DC8
/* 2DBC */ or     $v1, $v0, $zero
/* 2DC0 */ b      .L2DC8
/* 2DC4 */ addiu  $v1, $zero, 0x7F
.L2DC8:
/* 2DC8 */ or     $v0, $v1, $zero
.L2DCC:
/* 2DCC */ lw     $t4, GOT_gDLL_amsfx($gp)
/* 2DD0 */ lw     $a0, 0x908($s1)
/* 2DD4 */ andi   $a1, $v0, 0xFF
/* 2DD8 */ lw     $t4, 0x0($t4)
/* 2DDC */ lw     $t7, 0x0($t4)
/* 2DE0 */ lw     $t9, 0x14($t7)  # gDLL_amsfx[4]
/* 2DE4 */ jalr   $t9
/* 2DE8 */ nop
/* 2DEC */ lw     $gp, 0x30($sp)
/* 2DF0 */ or     $v0, $zero, $zero
.L2DF4:
/* 2DF4 */ lw     $ra, 0x34($sp)
/* 2DF8 */ lw     $s0, 0x24($sp)
/* 2DFC */ lw     $s1, 0x28($sp)
/* 2E00 */ lw     $s2, 0x2C($sp)
/* 2E04 */ jr     $ra
/* 2E08 */ addiu  $sp, $sp, 0xD8

# state 5: shoots fireball object 0x42A forwards
glabel DR_CloudRunner_stateShoot
/* 2E0C */ lui    $gp, 0x0
/* 2E10 */ ori    $gp, $gp, 0x0
/* 2E14 */ nop
/* 2E18 */ addiu  $sp, $sp, -0x78
/* 2E1C */ sw     $s1, 0x34($sp)
/* 2E20 */ or     $s1, $a0, $zero
/* 2E24 */ sw     $ra, 0x3C($sp)
/* 2E28 */ sw     $gp, 0x38($sp)
/* 2E2C */ sw     $s0, 0x30($sp)
/* 2E30 */ sdc1   $f20, 0x28($sp)
/* 2E34 */ sw     $a1, 0x7C($sp)
/* 2E38 */ sw     $a2, 0x80($sp)
/* 2E3C */ lw     $t6, 0x7C($sp)
/* 2E40 */ lui    $at, 0x20
/* 2E44 */ lw     $s0, 0xB8($s1)
/* 2E48 */ lw     $t7, 0x0($t6)
/* 2E4C */ lb     $t9, 0x272($t6)
/* 2E50 */ lw     $v0, 0x54($s1)
/* 2E54 */ or     $t8, $t7, $at
/* 2E58 */ beqz   $t9, .L3020
/* 2E5C */ sw     $t8, 0x0($t6)
/* 2E60 */ lbu    $t0, 0x916($s0)
/* 2E64 */ mtc1   $zero, $f20
/* 2E68 */ or     $a0, $s1, $zero
/* 2E6C */ andi   $t1, $t0, 0xFFF7
/* 2E70 */ sb     $t1, 0x916($s0)
/* 2E74 */ lh     $t2, 0x58($v0)
/* 2E78 */ mfc1   $a2, $f20
/* 2E7C */ addiu  $a1, $zero, 0xD
/* 2E80 */ ori    $t3, $t2, 0x200
/* 2E84 */ sh     $t3, 0x58($v0)
/* 2E88 */ lw     $t9, GOT_objSetAnim($gp)
/* 2E8C */ or     $a3, $zero, $zero
/* 2E90 */ jalr   $t9
/* 2E94 */ nop
/* 2E98 */ lw     $gp, 0x38($sp)
/* 2E9C */ lw     $t4, 0x7C($sp)
/* 2EA0 */ or     $a0, $s1, $zero
/* 2EA4 */ lw     $at, GOT_ro($gp)
/* 2EA8 */ lw     $t5, GOT_gDLL_amsfx($gp)
/* 2EAC */ addiu  $a1, $zero, 0x17D
/* 2EB0 */ lwc1   $f4, %lo(ro_58)($at)
/* 2EB4 */ addiu  $a2, $zero, 0x7F
/* 2EB8 */ or     $a3, $zero, $zero
/* 2EBC */ swc1   $f4, 0x298($t4)
/* 2EC0 */ lw     $t5, 0x0($t5)
/* 2EC4 */ sw     $zero, 0x18($sp)
/* 2EC8 */ sw     $zero, 0x14($sp)
/* 2ECC */ sw     $zero, 0x10($sp)
/* 2ED0 */ lw     $t7, 0x0($t5)
/* 2ED4 */ lw     $t9, 0xC($t7)  # gDLL_amsfx[2]
/* 2ED8 */ jalr   $t9
/* 2EDC */ nop
/* 2EE0 */ lw     $gp, 0x38($sp)
/* 2EE4 */ addiu  $a0, $zero, 0x18
/* 2EE8 */ addiu  $a1, $zero, 0x42A
/* 2EEC */ lw     $t9, GOT_objNewPlacement($gp)
/* 2EF0 */ jalr   $t9
/* 2EF4 */ nop
/* 2EF8 */ lw     $gp, 0x38($sp)
/* 2EFC */ addiu  $v1, $zero, 0xFF
/* 2F00 */ addiu  $t8, $zero, 0x2
/* 2F04 */ addiu  $t6, $zero, 0x1
/* 2F08 */ sb     $v1, 0x6($v0)
/* 2F0C */ sb     $v1, 0x7($v0)
/* 2F10 */ sb     $t8, 0x4($v0)
/* 2F14 */ sb     $t6, 0x5($v0)
/* 2F18 */ lwc1   $f6, 0x84C($s0)
/* 2F1C */ or     $a0, $v0, $zero
/* 2F20 */ addiu  $a1, $zero, 0x5
/* 2F24 */ swc1   $f6, 0x8($v0)
/* 2F28 */ lwc1   $f8, 0x850($s0)
/* 2F2C */ addiu  $a2, $zero, -0x1
/* 2F30 */ addiu  $a3, $zero, -0x1
/* 2F34 */ swc1   $f8, 0xC($v0)
/* 2F38 */ lwc1   $f10, 0x854($s0)
/* 2F3C */ swc1   $f10, 0x10($v0)
/* 2F40 */ lw     $t9, GOT_objSetupObject($gp)
/* 2F44 */ sw     $zero, 0x10($sp)
/* 2F48 */ jalr   $t9
/* 2F4C */ nop
/* 2F50 */ lw     $gp, 0x38($sp)
/* 2F54 */ beqz   $v0, .L3020
/* 2F58 */ or     $s0, $v0, $zero
/* 2F5C */ lui    $at, 0x3F80
/* 2F60 */ mtc1   $at, $f16
/* 2F64 */ swc1   $f20, 0x5C($sp)
/* 2F68 */ swc1   $f20, 0x60($sp)
/* 2F6C */ swc1   $f20, 0x64($sp)
/* 2F70 */ swc1   $f16, 0x58($sp)
/* 2F74 */ lh     $t0, 0x0($s1)
/* 2F78 */ lw     $t9, GOT_vec3fRotate($gp)
/* 2F7C */ lui    $at, 0xC180
/* 2F80 */ sh     $t0, 0x50($sp)
/* 2F84 */ lh     $t1, 0x2($s1)
/* 2F88 */ mtc1   $at, $f18
/* 2F8C */ sh     $zero, 0x54($sp)
/* 2F90 */ addiu  $t2, $t1, -0x190
/* 2F94 */ sra    $t3, $t2, 1
/* 2F98 */ sh     $t3, 0x52($sp)
/* 2F9C */ swc1   $f20, 0x44($sp)
/* 2FA0 */ swc1   $f20, 0x48($sp)
/* 2FA4 */ addiu  $a0, $sp, 0x50
/* 2FA8 */ addiu  $a1, $sp, 0x44
/* 2FAC */ jalr   $t9
/* 2FB0 */ swc1   $f18, 0x4C($sp)
/* 2FB4 */ lwc1   $f4, 0x44($sp)
/* 2FB8 */ lw     $gp, 0x38($sp)
/* 2FBC */ addiu  $t4, $zero, 0xB4
/* 2FC0 */ swc1   $f4, 0x24($s0)
/* 2FC4 */ lwc1   $f6, 0x48($sp)
/* 2FC8 */ lw     $t7, GOT_gDLL_partfx($gp)
/* 2FCC */ addiu  $t5, $zero, -0x1
/* 2FD0 */ swc1   $f6, 0x28($s0)
/* 2FD4 */ lwc1   $f8, 0x4C($sp)
/* 2FD8 */ sw     $t4, 0xDC($s0)
/* 2FDC */ sw     $s1, 0xE0($s0)
/* 2FE0 */ sh     $zero, 0x4($s0)
/* 2FE4 */ sh     $zero, 0x2($s0)
/* 2FE8 */ sh     $zero, 0x0($s0)
/* 2FEC */ swc1   $f8, 0x2C($s0)
/* 2FF0 */ lw     $t7, 0x0($t7)
/* 2FF4 */ sw     $zero, 0x14($sp)
/* 2FF8 */ sw     $t5, 0x10($sp)
/* 2FFC */ lw     $t9, 0x0($t7)
/* 3000 */ or     $a0, $s0, $zero
/* 3004 */ addiu  $a1, $zero, 0x66
/* 3008 */ lw     $t9, 0x8($t9)  # gDLL_partfx[1]
/* 300C */ or     $a2, $zero, $zero
/* 3010 */ addiu  $a3, $zero, 0x2
/* 3014 */ jalr   $t9
/* 3018 */ nop
/* 301C */ lw     $gp, 0x38($sp)
.L3020:
/* 3020 */ or     $v0, $zero, $zero
/* 3024 */ lw     $ra, 0x3C($sp)
/* 3028 */ ldc1   $f20, 0x28($sp)
/* 302C */ lw     $s0, 0x30($sp)
/* 3030 */ lw     $s1, 0x34($sp)
/* 3034 */ jr     $ra
/* 3038 */ addiu  $sp, $sp, 0x78

# state 6: hurt, energy minus one; at 0 sequence 7 and state 7
glabel DR_CloudRunner_stateHurt
/* 303C */ lui    $gp, 0x0
/* 3040 */ ori    $gp, $gp, 0x0
/* 3044 */ nop
/* 3048 */ addiu  $sp, $sp, -0x38
/* 304C */ sw     $s0, 0x28($sp)
/* 3050 */ or     $s0, $a0, $zero
/* 3054 */ sw     $ra, 0x34($sp)
/* 3058 */ sw     $gp, 0x30($sp)
/* 305C */ sw     $s1, 0x2C($sp)
/* 3060 */ sw     $a1, 0x3C($sp)
/* 3064 */ sw     $a2, 0x40($sp)
/* 3068 */ lw     $t9, GOT_text($gp)
/* 306C */ lw     $s1, 0xB8($s0)
/* 3070 */ or     $a0, $s0, $zero
/* 3074 */ addiu  $t9, $t9, %lo(DR_CloudRunner_stopMoving)
/* 3078 */ jalr   $t9
/* 307C */ lw     $a1, 0x3C($sp)
/* 3080 */ lw     $t6, 0x3C($sp)
/* 3084 */ lw     $gp, 0x30($sp)
/* 3088 */ lb     $t7, 0x272($t6)
/* 308C */ beqz   $t7, .L3124
/* 3090 */ nop
/* 3094 */ lh     $t8, 0x910($s1)
/* 3098 */ addiu  $a1, $zero, 0xF
/* 309C */ or     $a0, $s0, $zero
/* 30A0 */ blez   $t8, .L30C4
/* 30A4 */ nop
/* 30A8 */ lw     $t9, GOT_objSetAnim($gp)
/* 30AC */ or     $a0, $s0, $zero
/* 30B0 */ addiu  $a2, $zero, 0x0
/* 30B4 */ jalr   $t9
/* 30B8 */ or     $a3, $zero, $zero
/* 30BC */ b      .L30DC
/* 30C0 */ lw     $gp, 0x30($sp)
.L30C4:
/* 30C4 */ lw     $t9, GOT_objSetAnim($gp)
/* 30C8 */ addiu  $a1, $zero, 0x10A
/* 30CC */ addiu  $a2, $zero, 0x0
/* 30D0 */ jalr   $t9
/* 30D4 */ or     $a3, $zero, $zero
/* 30D8 */ lw     $gp, 0x30($sp)
.L30DC:
/* 30DC */ lw     $at, GOT_ro($gp)
/* 30E0 */ lw     $t9, 0x3C($sp)
/* 30E4 */ lw     $t0, GOT_gDLL_amsfx($gp)
/* 30E8 */ lwc1   $f4, %lo(ro_5C)($at)
/* 30EC */ or     $a0, $s0, $zero
/* 30F0 */ addiu  $a1, $zero, 0x253
/* 30F4 */ swc1   $f4, 0x298($t9)
/* 30F8 */ lw     $t0, 0x0($t0)
/* 30FC */ sw     $zero, 0x18($sp)
/* 3100 */ sw     $zero, 0x14($sp)
/* 3104 */ sw     $zero, 0x10($sp)
/* 3108 */ lw     $t1, 0x0($t0)
/* 310C */ addiu  $a2, $zero, 0x7F
/* 3110 */ or     $a3, $zero, $zero
/* 3114 */ lw     $t9, 0xC($t1)  # gDLL_amsfx[2]
/* 3118 */ jalr   $t9
/* 311C */ nop
/* 3120 */ lw     $gp, 0x30($sp)
.L3124:
/* 3124 */ lw     $at, GOT_ro($gp)
/* 3128 */ lwc1   $f8, 0x98($s0)
/* 312C */ or     $v0, $zero, $zero
/* 3130 */ lwc1   $f6, %lo(ro_60)($at)
/* 3134 */ c.lt.s $f6, $f8
/* 3138 */ nop
/* 313C */ bc1f   .L31B8
/* 3140 */ nop
/* 3144 */ lh     $t2, 0x910($s1)
/* 3148 */ addiu  $t3, $t2, -0x1
/* 314C */ sh     $t3, 0x910($s1)
/* 3150 */ lh     $t4, 0x910($s1)
/* 3154 */ bgtz   $t4, .L31B0
/* 3158 */ nop
/* 315C */ lw     $t9, GOT_text($gp)
/* 3160 */ or     $a0, $s0, $zero
/* 3164 */ addiu  $a1, $zero, 0x675
/* 3168 */ addiu  $t9, $t9, %lo(DR_CloudRunner_createHelperD4)
/* 316C */ jalr   $t9
/* 3170 */ nop
/* 3174 */ lw     $gp, 0x30($sp)
/* 3178 */ addiu  $a0, $zero, 0x7
/* 317C */ or     $a1, $s0, $zero
/* 3180 */ lw     $t5, GOT_gDLL_animseq($gp)
/* 3184 */ addiu  $a2, $zero, -0x1
/* 3188 */ lw     $t5, 0x0($t5)
/* 318C */ lw     $t6, 0x0($t5)
/* 3190 */ lw     $t9, 0x48($t6)  # gDLL_animseq[17]
/* 3194 */ jalr   $t9
/* 3198 */ nop
/* 319C */ lw     $gp, 0x30($sp)
/* 31A0 */ addiu  $t7, $zero, 0x1
/* 31A4 */ sh     $t7, 0x910($s1)
/* 31A8 */ b      .L31B8
/* 31AC */ addiu  $v0, $zero, 0x8
.L31B0:
/* 31B0 */ b      .L31B8
/* 31B4 */ addiu  $v0, $zero, 0x5
.L31B8:
/* 31B8 */ lw     $ra, 0x34($sp)
/* 31BC */ lw     $s0, 0x28($sp)
/* 31C0 */ lw     $s1, 0x2C($sp)
/* 31C4 */ jr     $ra
/* 31C8 */ addiu  $sp, $sp, 0x38

# state 7: without energy, counts down and switches object group 12 off
glabel DR_CloudRunner_stateDead
/* 31CC */ lui    $gp, 0x0
/* 31D0 */ ori    $gp, $gp, 0x0
/* 31D4 */ nop
/* 31D8 */ addiu  $sp, $sp, -0x28
/* 31DC */ sw     $ra, 0x1C($sp)
/* 31E0 */ sw     $gp, 0x18($sp)
/* 31E4 */ sw     $a1, 0x2C($sp)
/* 31E8 */ sw     $a2, 0x30($sp)
/* 31EC */ or     $a3, $a0, $zero
/* 31F0 */ lw     $v0, 0xB8($a3)
/* 31F4 */ lh     $t6, 0x910($v0)
/* 31F8 */ bnel   $t6, $zero, .L3258
/* 31FC */ or     $v0, $zero, $zero
/* 3200 */ lw     $t7, GOT_D_8008C950($gp)
/* 3204 */ lbu    $v0, 0x36($a3)
/* 3208 */ lbu    $t7, 0x0($t7)
/* 320C */ subu   $v0, $v0, $t7
/* 3210 */ bgezl  $v0, .L3254
/* 3214 */ sb     $v0, 0x36($a3)
/* 3218 */ lw     $t8, GOT_gDLL_gameplay($gp)
/* 321C */ lb     $a0, 0xAC($a3)
/* 3220 */ sw     $a3, 0x28($sp)
/* 3224 */ lw     $t8, 0x0($t8)
/* 3228 */ sw     $v0, 0x20($sp)
/* 322C */ addiu  $a1, $zero, 0xC
/* 3230 */ lw     $t9, 0x0($t8)
/* 3234 */ or     $a2, $zero, $zero
/* 3238 */ lw     $t9, 0x50($t9)  # gDLL_gameplay[19]
/* 323C */ jalr   $t9
/* 3240 */ nop
/* 3244 */ lw     $gp, 0x18($sp)
/* 3248 */ lw     $v0, 0x20($sp)
/* 324C */ lw     $a3, 0x28($sp)
/* 3250 */ sb     $v0, 0x36($a3)
.L3254:
/* 3254 */ or     $v0, $zero, $zero
.L3258:
/* 3258 */ lw     $ra, 0x1C($sp)
/* 325C */ addiu  $sp, $sp, 0x28
/* 3260 */ jr     $ra
/* 3264 */ nop

# the only entry of the second table; returns 0
glabel DR_CloudRunner_emptyState
/* 3268 */ sw     $a0, 0x0($sp)
/* 326C */ sw     $a1, 0x4($sp)
/* 3270 */ sw     $a2, 0x8($sp)
/* 3274 */ or     $v0, $zero, $zero
/* 3278 */ jr     $ra
/* 327C */ nop

# creates fireball 0x42A and sets its range by a line of sight test 300 ahead
glabel DR_CloudRunner_fireShot
/* 3280 */ lui    $gp, 0x0
/* 3284 */ ori    $gp, $gp, 0x0
/* 3288 */ nop
/* 328C */ addiu  $sp, $sp, -0xA0
/* 3290 */ sw     $s1, 0x2C($sp)
/* 3294 */ or     $s1, $a0, $zero
/* 3298 */ sw     $ra, 0x34($sp)
/* 329C */ sw     $gp, 0x30($sp)
/* 32A0 */ sw     $s0, 0x28($sp)
/* 32A4 */ lw     $t6, GOT_gDLL_amsfx($gp)
/* 32A8 */ lw     $s0, 0xB8($s1)
/* 32AC */ sw     $zero, 0x18($sp)
/* 32B0 */ lw     $t6, 0x0($t6)
/* 32B4 */ sw     $zero, 0x14($sp)
/* 32B8 */ sw     $zero, 0x10($sp)
/* 32BC */ lw     $t7, 0x0($t6)
/* 32C0 */ or     $a0, $s1, $zero
/* 32C4 */ addiu  $a1, $zero, 0x17D
/* 32C8 */ lw     $t9, 0xC($t7)  # gDLL_amsfx[2]
/* 32CC */ addiu  $a2, $zero, 0x7F
/* 32D0 */ or     $a3, $zero, $zero
/* 32D4 */ jalr   $t9
/* 32D8 */ nop
/* 32DC */ lw     $gp, 0x30($sp)
/* 32E0 */ addiu  $a0, $zero, 0x24
/* 32E4 */ addiu  $a1, $zero, 0x42A
/* 32E8 */ lw     $t9, GOT_objNewPlacement($gp)
/* 32EC */ jalr   $t9
/* 32F0 */ nop
/* 32F4 */ lw     $gp, 0x30($sp)
/* 32F8 */ addiu  $v1, $zero, 0xFF
/* 32FC */ addiu  $t8, $zero, 0x2
/* 3300 */ addiu  $t0, $zero, 0x1
/* 3304 */ sb     $v1, 0x6($v0)
/* 3308 */ sb     $v1, 0x7($v0)
/* 330C */ sb     $t8, 0x4($v0)
/* 3310 */ sb     $t0, 0x5($v0)
/* 3314 */ lwc1   $f4, 0x84C($s0)
/* 3318 */ or     $a0, $v0, $zero
/* 331C */ addiu  $a1, $zero, 0x5
/* 3320 */ swc1   $f4, 0x8($v0)
/* 3324 */ lwc1   $f6, 0x850($s0)
/* 3328 */ addiu  $a2, $zero, -0x1
/* 332C */ addiu  $a3, $zero, -0x1
/* 3330 */ swc1   $f6, 0xC($v0)
/* 3334 */ lwc1   $f8, 0x854($s0)
/* 3338 */ swc1   $f8, 0x10($v0)
/* 333C */ lw     $t9, GOT_objSetupObject($gp)
/* 3340 */ sw     $zero, 0x10($sp)
/* 3344 */ jalr   $t9
/* 3348 */ nop
/* 334C */ lw     $gp, 0x30($sp)
/* 3350 */ beqz   $v0, .L354C
/* 3354 */ or     $s0, $v0, $zero
/* 3358 */ mtc1   $zero, $f0
/* 335C */ lui    $at, 0x3F80
/* 3360 */ mtc1   $at, $f10
/* 3364 */ swc1   $f0, 0x88($sp)
/* 3368 */ swc1   $f0, 0x8C($sp)
/* 336C */ swc1   $f0, 0x90($sp)
/* 3370 */ swc1   $f10, 0x84($sp)
/* 3374 */ lh     $t1, 0x0($s1)
/* 3378 */ lw     $t9, GOT_vec3fRotate($gp)
/* 337C */ lui    $at, 0xC180
/* 3380 */ sh     $t1, 0x7C($sp)
/* 3384 */ lh     $t2, 0x2($s1)
/* 3388 */ mtc1   $at, $f16
/* 338C */ sh     $zero, 0x80($sp)
/* 3390 */ addiu  $t3, $t2, -0x190
/* 3394 */ sra    $t4, $t3, 1
/* 3398 */ sh     $t4, 0x7E($sp)
/* 339C */ addiu  $a0, $sp, 0x7C
/* 33A0 */ addiu  $a1, $sp, 0x70
/* 33A4 */ swc1   $f0, 0x70($sp)
/* 33A8 */ swc1   $f0, 0x74($sp)
/* 33AC */ jalr   $t9
/* 33B0 */ swc1   $f16, 0x78($sp)
/* 33B4 */ lwc1   $f18, 0x70($sp)
/* 33B8 */ lw     $gp, 0x30($sp)
/* 33BC */ lui    $at, 0x4396
/* 33C0 */ swc1   $f18, 0x24($s0)
/* 33C4 */ mtc1   $at, $f0
/* 33C8 */ lwc1   $f8, 0x24($s0)
/* 33CC */ lwc1   $f4, 0x74($sp)
/* 33D0 */ addiu  $a0, $s1, 0x18
/* 33D4 */ mul.s  $f10, $f8, $f0
/* 33D8 */ swc1   $f4, 0x28($s0)
/* 33DC */ lwc1   $f6, 0x78($sp)
/* 33E0 */ addiu  $a1, $sp, 0x4C
/* 33E4 */ swc1   $f6, 0x2C($s0)
/* 33E8 */ lw     $t9, GOT_voxWorldToCell($gp)
/* 33EC */ swc1   $f10, 0x54($sp)
/* 33F0 */ lwc1   $f16, 0x28($s0)
/* 33F4 */ lwc1   $f8, 0x54($sp)
/* 33F8 */ mul.s  $f18, $f16, $f0
/* 33FC */ swc1   $f18, 0x58($sp)
/* 3400 */ lwc1   $f4, 0x2C($s0)
/* 3404 */ lwc1   $f18, 0x58($sp)
/* 3408 */ mul.s  $f6, $f4, $f0
/* 340C */ swc1   $f6, 0x5C($sp)
/* 3410 */ lwc1   $f10, 0xC($s0)
/* 3414 */ add.s  $f16, $f8, $f10
/* 3418 */ lwc1   $f8, 0x5C($sp)
/* 341C */ swc1   $f16, 0x54($sp)
/* 3420 */ lwc1   $f4, 0x10($s0)
/* 3424 */ add.s  $f6, $f18, $f4
/* 3428 */ swc1   $f6, 0x58($sp)
/* 342C */ lwc1   $f10, 0x14($s0)
/* 3430 */ add.s  $f16, $f8, $f10
/* 3434 */ jalr   $t9
/* 3438 */ swc1   $f16, 0x5C($sp)
/* 343C */ lw     $gp, 0x30($sp)
/* 3440 */ addiu  $a0, $sp, 0x54
/* 3444 */ addiu  $a1, $sp, 0x44
/* 3448 */ lw     $t9, GOT_voxWorldToCell($gp)
/* 344C */ jalr   $t9
/* 3450 */ nop
/* 3454 */ lw     $gp, 0x30($sp)
/* 3458 */ addiu  $a0, $sp, 0x4C
/* 345C */ addiu  $a1, $sp, 0x44
/* 3460 */ lw     $t9, GOT_voxLineOfSight($gp)
/* 3464 */ addiu  $a2, $sp, 0x3C
/* 3468 */ or     $a3, $zero, $zero
/* 346C */ jalr   $t9
/* 3470 */ sw     $zero, 0x10($sp)
/* 3474 */ bnez   $v0, .L34EC
/* 3478 */ lw     $gp, 0x30($sp)
/* 347C */ lw     $t9, GOT_voxCellToWorld($gp)
/* 3480 */ addiu  $a0, $sp, 0x54
/* 3484 */ addiu  $a1, $sp, 0x3C
/* 3488 */ jalr   $t9
/* 348C */ nop
/* 3490 */ lwc1   $f18, 0x54($sp)
/* 3494 */ lwc1   $f4, 0xC($s0)
/* 3498 */ lwc1   $f8, 0x58($sp)
/* 349C */ lw     $gp, 0x30($sp)
/* 34A0 */ sub.s  $f6, $f18, $f4
/* 34A4 */ lwc1   $f18, 0x5C($sp)
/* 34A8 */ lw     $t9, GOT_sqrtf($gp)
/* 34AC */ swc1   $f6, 0x60($sp)
/* 34B0 */ lwc1   $f10, 0x10($s0)
/* 34B4 */ sub.s  $f16, $f8, $f10
/* 34B8 */ mul.s  $f10, $f6, $f6
/* 34BC */ swc1   $f16, 0x64($sp)
/* 34C0 */ lwc1   $f4, 0x14($s0)
/* 34C4 */ sub.s  $f8, $f18, $f4
/* 34C8 */ mul.s  $f18, $f16, $f16
/* 34CC */ swc1   $f8, 0x68($sp)
/* 34D0 */ mul.s  $f6, $f8, $f8
/* 34D4 */ add.s  $f4, $f10, $f18
/* 34D8 */ jalr   $t9
/* 34DC */ add.s  $f12, $f6, $f4
/* 34E0 */ lw     $gp, 0x30($sp)
/* 34E4 */ b      .L34F8
/* 34E8 */ mov.s  $f2, $f0
.L34EC:
/* 34EC */ lui    $at, 0x4348
/* 34F0 */ mtc1   $at, $f2
/* 34F4 */ nop
.L34F8:
/* 34F8 */ trunc.w.s $f16, $f2
/* 34FC */ lw     $t9, GOT_gDLL_partfx($gp)
/* 3500 */ sw     $s1, 0xE0($s0)
/* 3504 */ sh     $zero, 0x4($s0)
/* 3508 */ mfc1   $t6, $f16
/* 350C */ sh     $zero, 0x2($s0)
/* 3510 */ sh     $zero, 0x0($s0)
/* 3514 */ sw     $t6, 0xDC($s0)
/* 3518 */ lw     $t9, 0x0($t9)
/* 351C */ addiu  $t7, $zero, -0x1
/* 3520 */ sw     $t7, 0x10($sp)
/* 3524 */ sw     $zero, 0x14($sp)
/* 3528 */ lw     $t8, 0x0($t9)
/* 352C */ or     $a0, $s0, $zero
/* 3530 */ addiu  $a1, $zero, 0x66
/* 3534 */ lw     $t9, 0x8($t8)  # gDLL_partfx[1]
/* 3538 */ or     $a2, $zero, $zero
/* 353C */ addiu  $a3, $zero, 0x2
/* 3540 */ jalr   $t9
/* 3544 */ nop
/* 3548 */ lw     $gp, 0x30($sp)
.L354C:
/* 354C */ lw     $ra, 0x34($sp)
/* 3550 */ lw     $s0, 0x28($sp)
/* 3554 */ lw     $s1, 0x2C($sp)
/* 3558 */ jr     $ra
/* 355C */ addiu  $sp, $sp, 0xA0

# does nothing
# export 20
glabel DR_CloudRunner_emptyExport20
/* 3560 */ sw     $a0, 0x0($sp)
/* 3564 */ sw     $a1, 0x4($sp)
/* 3568 */ sw     $a2, 0x8($sp)
/* 356C */ jr     $ra
/* 3570 */ nop

# mode 0 ground, 1 flying, 2 falling: different line points and sphere
glabel DR_CloudRunner_setCollisionShape
/* 3574 */ lui    $gp, 0x0
/* 3578 */ ori    $gp, $gp, 0x0
/* 357C */ nop
/* 3580 */ addiu  $sp, $sp, -0x40
/* 3584 */ sw     $s2, 0x24($sp)
/* 3588 */ sw     $a2, 0x48($sp)
/* 358C */ andi   $t6, $a2, 0xFF
/* 3590 */ or     $a2, $t6, $zero
/* 3594 */ or     $s2, $a1, $zero
/* 3598 */ sw     $ra, 0x2C($sp)
/* 359C */ sw     $gp, 0x28($sp)
/* 35A0 */ sw     $s1, 0x20($sp)
/* 35A4 */ sw     $s0, 0x1C($sp)
/* 35A8 */ sw     $a0, 0x40($sp)
/* 35AC */ addiu  $v1, $zero, 0x1
/* 35B0 */ lw     $t7, GOT_data($gp)
/* 35B4 */ or     $v0, $a2, $zero
/* 35B8 */ lw     $t7, %lo(data_15C)($t7)
/* 35BC */ sw     $t7, 0x3C($sp)
/* 35C0 */ bne    $v1, $a2, .L3668
/* 35C4 */ sb     $v1, 0x25B($s2)
/* 35C8 */ lw     $s1, GOT_gDLL_objcollide($gp)
/* 35CC */ addiu  $s0, $s2, 0x4
/* 35D0 */ lui    $a2, 0x4
/* 35D4 */ lw     $t8, 0x0($s1)
/* 35D8 */ ori    $a2, $a2, 0x2087
/* 35DC */ or     $a0, $s0, $zero
/* 35E0 */ lw     $t9, 0x0($t8)
/* 35E4 */ or     $a1, $zero, $zero
/* 35E8 */ or     $a3, $zero, $zero
/* 35EC */ lw     $t9, 0x4($t9)  # gDLL_objcollide[0]
/* 35F0 */ jalr   $t9
/* 35F4 */ nop
/* 35F8 */ lw     $t1, 0x0($s1)
/* 35FC */ addiu  $t0, $zero, 0x8
/* 3600 */ sw     $t0, 0x10($sp)
/* 3604 */ lw     $gp, 0x28($sp)
/* 3608 */ lw     $t2, 0x0($t1)
/* 360C */ or     $a0, $s0, $zero
/* 3610 */ lw     $a2, GOT_data($gp)
/* 3614 */ lw     $t9, 0x8($t2)  # gDLL_objcollide[1]
/* 3618 */ lw     $a3, GOT_data($gp)
/* 361C */ addiu  $a1, $zero, 0x1
/* 3620 */ addiu  $a2, $a2, %lo(data_30)
/* 3624 */ jalr   $t9
/* 3628 */ addiu  $a3, $a3, %lo(data_3C)
/* 362C */ lw     $t4, 0x0($s1)
/* 3630 */ addiu  $t3, $sp, 0x3C
/* 3634 */ sw     $t3, 0x10($sp)
/* 3638 */ lw     $gp, 0x28($sp)
/* 363C */ lw     $t5, 0x0($t4)
/* 3640 */ or     $a0, $s0, $zero
/* 3644 */ lw     $a2, GOT_data($gp)
/* 3648 */ lw     $t9, 0xC($t5)  # gDLL_objcollide[2]
/* 364C */ lw     $a3, GOT_data($gp)
/* 3650 */ addiu  $a1, $zero, 0x1
/* 3654 */ addiu  $a2, $a2, %lo(data_20)
/* 3658 */ jalr   $t9
/* 365C */ addiu  $a3, $a3, %lo(data_2C)
/* 3660 */ b      .L37B8
/* 3664 */ lw     $gp, 0x28($sp)
.L3668:
/* 3668 */ addiu  $at, $zero, 0x2
/* 366C */ bne    $v0, $at, .L3714
/* 3670 */ nop
/* 3674 */ lw     $s1, GOT_gDLL_objcollide($gp)
/* 3678 */ addiu  $s0, $s2, 0x4
/* 367C */ lui    $a2, 0x4
/* 3680 */ lw     $t6, 0x0($s1)
/* 3684 */ ori    $a2, $a2, 0x2087
/* 3688 */ or     $a0, $s0, $zero
/* 368C */ lw     $t7, 0x0($t6)
/* 3690 */ lui    $a1, 0x600
/* 3694 */ or     $a3, $zero, $zero
/* 3698 */ lw     $t9, 0x4($t7)  # gDLL_objcollide[0]
/* 369C */ jalr   $t9
/* 36A0 */ nop
/* 36A4 */ lw     $t0, 0x0($s1)
/* 36A8 */ addiu  $t8, $zero, 0x8
/* 36AC */ sw     $t8, 0x10($sp)
/* 36B0 */ lw     $gp, 0x28($sp)
/* 36B4 */ lw     $t1, 0x0($t0)
/* 36B8 */ or     $a0, $s0, $zero
/* 36BC */ lw     $a2, GOT_data($gp)
/* 36C0 */ lw     $t9, 0x8($t1)  # gDLL_objcollide[1]
/* 36C4 */ lw     $a3, GOT_data($gp)
/* 36C8 */ addiu  $a1, $zero, 0x2
/* 36CC */ addiu  $a2, $a2, %lo(data_50)
/* 36D0 */ jalr   $t9
/* 36D4 */ addiu  $a3, $a3, %lo(data_5C)
/* 36D8 */ lw     $t3, 0x0($s1)
/* 36DC */ addiu  $t2, $sp, 0x3C
/* 36E0 */ sw     $t2, 0x10($sp)
/* 36E4 */ lw     $gp, 0x28($sp)
/* 36E8 */ lw     $t4, 0x0($t3)
/* 36EC */ or     $a0, $s0, $zero
/* 36F0 */ lw     $a2, GOT_data($gp)
/* 36F4 */ lw     $t9, 0xC($t4)  # gDLL_objcollide[2]
/* 36F8 */ lw     $a3, GOT_data($gp)
/* 36FC */ addiu  $a1, $zero, 0x1
/* 3700 */ addiu  $a2, $a2, %lo(data_40)
/* 3704 */ jalr   $t9
/* 3708 */ addiu  $a3, $a3, %lo(data_4C)
/* 370C */ b      .L37B8
/* 3710 */ lw     $gp, 0x28($sp)
.L3714:
/* 3714 */ bnez   $v0, .L37B8
/* 3718 */ nop
/* 371C */ lw     $s1, GOT_gDLL_objcollide($gp)
/* 3720 */ addiu  $s0, $s2, 0x4
/* 3724 */ lui    $a2, 0x4
/* 3728 */ lw     $t5, 0x0($s1)
/* 372C */ ori    $a2, $a2, 0x2087
/* 3730 */ or     $a0, $s0, $zero
/* 3734 */ lw     $t6, 0x0($t5)
/* 3738 */ lui    $a1, 0x600
/* 373C */ or     $a3, $zero, $zero
/* 3740 */ lw     $t9, 0x4($t6)  # gDLL_objcollide[0]
/* 3744 */ jalr   $t9
/* 3748 */ nop
/* 374C */ lw     $t8, 0x0($s1)
/* 3750 */ addiu  $t7, $zero, 0x8
/* 3754 */ sw     $t7, 0x10($sp)
/* 3758 */ lw     $gp, 0x28($sp)
/* 375C */ lw     $t0, 0x0($t8)
/* 3760 */ or     $a0, $s0, $zero
/* 3764 */ lw     $a2, GOT_data($gp)
/* 3768 */ lw     $t9, 0x8($t0)  # gDLL_objcollide[1]
/* 376C */ lw     $a3, GOT_data($gp)
/* 3770 */ addiu  $a1, $zero, 0x2
/* 3774 */ addiu  $a2, $a2, %lo(data_70)
/* 3778 */ jalr   $t9
/* 377C */ addiu  $a3, $a3, %lo(data_88)
/* 3780 */ lw     $t2, 0x0($s1)
/* 3784 */ addiu  $t1, $sp, 0x3C
/* 3788 */ sw     $t1, 0x10($sp)
/* 378C */ lw     $gp, 0x28($sp)
/* 3790 */ lw     $t3, 0x0($t2)
/* 3794 */ or     $a0, $s0, $zero
/* 3798 */ lw     $a2, GOT_data($gp)
/* 379C */ lw     $t9, 0xC($t3)  # gDLL_objcollide[2]
/* 37A0 */ lw     $a3, GOT_data($gp)
/* 37A4 */ addiu  $a1, $zero, 0x1
/* 37A8 */ addiu  $a2, $a2, %lo(data_60)
/* 37AC */ jalr   $t9
/* 37B0 */ addiu  $a3, $a3, %lo(data_6C)
/* 37B4 */ lw     $gp, 0x28($sp)
.L37B8:
/* 37B8 */ lw     $s1, GOT_gDLL_objcollide($gp)
/* 37BC */ lw     $a0, 0x40($sp)
/* 37C0 */ addiu  $a1, $s2, 0x4
/* 37C4 */ lw     $t4, 0x0($s1)
/* 37C8 */ lw     $t5, 0x0($t4)
/* 37CC */ lw     $t9, 0x20($t5)  # gDLL_objcollide[7]
/* 37D0 */ jalr   $t9
/* 37D4 */ nop
/* 37D8 */ lw     $gp, 0x28($sp)
/* 37DC */ lw     $ra, 0x2C($sp)
/* 37E0 */ lw     $s0, 0x1C($sp)
/* 37E4 */ lw     $s1, 0x20($sp)
/* 37E8 */ lw     $s2, 0x24($sp)
/* 37EC */ jr     $ra
/* 37F0 */ addiu  $sp, $sp, 0x40

# creates object 0xD4 at its place with the given number
glabel DR_CloudRunner_createHelperD4
/* 37F4 */ lui    $gp, 0x0
/* 37F8 */ ori    $gp, $gp, 0x0
/* 37FC */ nop
/* 3800 */ addiu  $sp, $sp, -0x28
/* 3804 */ sw     $s0, 0x1C($sp)
/* 3808 */ or     $s0, $a0, $zero
/* 380C */ sw     $ra, 0x24($sp)
/* 3810 */ sw     $gp, 0x20($sp)
/* 3814 */ sw     $a1, 0x2C($sp)
/* 3818 */ lw     $t9, GOT_objNewPlacement($gp)
/* 381C */ addiu  $a0, $zero, 0x2C
/* 3820 */ addiu  $a1, $zero, 0xD4
/* 3824 */ jalr   $t9
/* 3828 */ nop
/* 382C */ lw     $gp, 0x20($sp)
/* 3830 */ addiu  $t6, $zero, 0x2
/* 3834 */ sb     $t6, 0x4($v0)
/* 3838 */ lwc1   $f4, 0xC($s0)
/* 383C */ addiu  $t8, $zero, -0x1
/* 3840 */ or     $a0, $v0, $zero
/* 3844 */ swc1   $f4, 0x8($v0)
/* 3848 */ lwc1   $f6, 0x10($s0)
/* 384C */ addiu  $a1, $zero, 0x5
/* 3850 */ addiu  $a3, $zero, -0x1
/* 3854 */ swc1   $f6, 0xC($v0)
/* 3858 */ lwc1   $f8, 0x14($s0)
/* 385C */ swc1   $f8, 0x10($v0)
/* 3860 */ lw     $t7, 0x2C($sp)
/* 3864 */ sh     $zero, 0x1C($v0)
/* 3868 */ sh     $t8, 0x1E($v0)
/* 386C */ sh     $t7, 0x1A($v0)
/* 3870 */ lw     $t9, 0x30($s0)
/* 3874 */ lb     $a2, 0xAC($s0)
/* 3878 */ sw     $t9, 0x10($sp)
/* 387C */ lw     $t9, GOT_objSetupObject($gp)
/* 3880 */ jalr   $t9
/* 3884 */ nop
/* 3888 */ lw     $gp, 0x20($sp)
/* 388C */ lw     $ra, 0x24($sp)
/* 3890 */ lw     $s0, 0x1C($sp)
/* 3894 */ addiu  $sp, $sp, 0x28
/* 3898 */ jr     $ra
/* 389C */ nop

# animation event bit 1: fires a shot
glabel DR_CloudRunner_animEvents
/* 38A0 */ lui    $gp, 0x0
/* 38A4 */ ori    $gp, $gp, 0x0
/* 38A8 */ nop
/* 38AC */ addiu  $sp, $sp, -0x20
/* 38B0 */ sw     $ra, 0x1C($sp)
/* 38B4 */ sw     $gp, 0x18($sp)
/* 38B8 */ sw     $a1, 0x24($sp)
/* 38BC */ lw     $t6, 0x308($a2)
/* 38C0 */ andi   $t7, $t6, 0x1
/* 38C4 */ beql   $t7, $zero, .L38E4
/* 38C8 */ lw     $ra, 0x1C($sp)
/* 38CC */ lw     $t9, GOT_text($gp)
/* 38D0 */ addiu  $t9, $t9, %lo(DR_CloudRunner_fireShot)
/* 38D4 */ jalr   $t9
/* 38D8 */ nop
/* 38DC */ lw     $gp, 0x18($sp)
/* 38E0 */ lw     $ra, 0x1C($sp)
.L38E4:
/* 38E4 */ addiu  $sp, $sp, 0x20
/* 38E8 */ jr     $ra
/* 38EC */ nop

dll_rodata
ro_0:
    .word 0x3ECCCCCD  # 0.4f
ro_4:
    .word 0x3E2E147B  # 0.17f
ro_8:
    .word 0x3E99999A  # 0.3f
ro_C:
    .word 0x3BA3D70A  # 0.005f
ro_10:
    .word 0x3D4CCCCD  # 0.05f
ro_14:
    .word 0x3C23D70A  # 0.01f
ro_18:
    .word 0x3C23D70A  # 0.01f
ro_1C:
    .word 0x3D4CCCCD  # 0.05f
ro_20:
    .word 0x40966666  # 4.7f
ro_24:
    .word 0x40966666  # 4.7f
ro_28:
    .word 0x3CA3D70A  # 0.02f
ro_2C:
    .word 0x40966666  # 4.7f
ro_30:
    .word 0x3EB33333  # 0.35f
ro_34:
    .word 0x40966666  # 4.7f
ro_38:
    .word 0x3CA3D70A  # 0.02f
ro_3C:
    .word 0x3A83126F  # 0.001f
ro_40:
    .word 0x3D4CCCCD  # 0.05f
ro_44:
    .word 0x40966666  # 4.7f
ro_48:
    .word 0x3E99999A  # 0.3f
ro_4C:
    .word 0x3E4CCCCD  # 0.2f
ro_50:
    .word 0xBDCCCCCD  # -0.1f
ro_54:
    .word 0x3CCCCCCD  # 0.025f
ro_58:
    .word 0x3C343958  # 0.011f
ro_5C:
    .word 0x3CA3D70A  # 0.02f
ro_60:
    .asciz "?fff"
    .balign 4
    .word 0x00000000
    .word 0x00000000

dll_data
data_0:
    .word 0x091D091E
    .word 0x091F0000
data_8:
    .word 0x09391000
    .word 0x093A1000
    .word 0x093B1000
    .word 0x093C1000
data_18:
    .word 0x00000000
data_1C:
    .word 0x00000000
data_20:
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
data_2C:
    .word 0x42200000  # 40f
data_30:
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
data_3C:
    .word 0x42200000  # 40f
data_40:
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
data_4C:
    .word 0x41A00000  # 20f
data_50:
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
data_5C:
    .word 0x41A00000  # 20f
data_60:
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
data_6C:
    .word 0x00000000
data_70:
    .word 0x00000000
    .word 0x00000000
    .word 0x41A00000  # 20f
    .word 0x00000000
    .word 0x00000000
    .word 0xC1A00000  # -20f
data_88:
    .word 0x41700000  # 15f
    .word 0x41700000  # 15f
data_90:
    .word 0x00000000
    .word 0x00000000
    .word 0x41700000  # 15f
data_9C:
    .word 0x00000000
    .word 0x00000000
    .word 0x41F00000  # 30f
    .word 0x000D000D
    .word 0x3B4B295F  # 0.0031f
    .word 0x3BA3D70A  # 0.005f
data_B4:
    .word 0x0117011C
    .word 0x0118011B
data_BC:
    .word 0x0116011E
    .word 0x01170118
    .word 0x011D0000
    .word 0x000D0001
    .word 0x238EF8E4
    .word 0x038ECE3A
data_D4:
    .word 0xF556B8E4
    .word 0x00000000
    .word 0x3FC3D70A  # 1.53f
    .word 0x3FC3D70A  # 1.53f
    .word 0x40228F5C  # 2.54f
    .word 0x4019999A  # 2.4f
    .word 0x40966666  # 4.7f
data_F0:
    .word 0x071C0E38
    .word 0x38E30000  # 0.000108242f
data_F8:
    .word 0x3CA3D70A  # 0.02f
    .word 0x3CF5C28F  # 0.03f
    .word 0x3D75C28F  # 0.06f
data_104:
    .word 0x3CA3D70A  # 0.02f
    .word 0x3CF5C28F  # 0.03f
    .word 0x3DCCCCCD  # 0.1f
data_110:
    .word 0x3FC00000  # 1.5f
    .word 0x40866666  # 4.2f
    .word 0x40933333  # 4.6f
data_11C:
    .word 0x00000000
    .word 0x3F333333  # 0.7f
    .word 0x3F800000  # 1f
data_128:
    .word 0x3CA3D70A  # 0.02f
    .word 0x3CA3D70A  # 0.02f
    .word 0x3D23D70A  # 0.04f
    .word 0x3C23D70A  # 0.01f
data_138:
    .word 0x00000000
    .word 0x3EB33333  # 0.35f
    .word 0x00000000
data_144:
    .word 0x00000000
    .word 0x3F800000  # 1f
    .word 0x00000000
data_150:
    .word 0x00000000
    .word 0x00000000
    .word 0x3F800000  # 1f
data_15C:
    .word 0x00010101

dll_bss
bss_0: .space 0x20
bss_20: .space 0x8
bss_28: .space 0x48
