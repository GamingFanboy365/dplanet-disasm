# DLL 211 (id 0x8002): Tricky (objects: Tricky)
# text 0x96F0, rodata 0xB50, data 0x180, bss 0x50
.include "dll.inc"

dll_header 27, 1, 1
dll_ctor   Tricky_ctor
dll_dtor   Tricky_dtor
dll_export Tricky_setup  # 0
dll_export Tricky_control  # 1
dll_export Tricky_update  # 2
dll_export Tricky_print  # 3
dll_export Tricky_free  # 4
dll_export Tricky_getModelFlags  # 5
dll_export Tricky_getStateSize  # 6
dll_export Tricky_returnZeroExport7  # 7
dll_export Tricky_emptyExport8  # 8
dll_export Tricky_emptyExport9  # 9
dll_export Tricky_emptyExport10  # 10
dll_export Tricky_getSpeed  # 11
dll_export Tricky_returnZeroExport12  # 12
dll_export Tricky_getCommands  # 13
dll_export Tricky_offerCommand  # 14
dll_export Tricky_getFood  # 15
dll_export Tricky_getFlameEnergy  # 16
dll_export Tricky_getFoodAndFlameEnergy  # 17
dll_export Tricky_setFlameEnergy  # 18
dll_export Tricky_returnOneExport19  # 19
dll_export Tricky_emptyExport20  # 20
dll_export Tricky_setDistract  # 21
dll_export Tricky_waitAtObject  # 22
dll_export Tricky_callBack  # 23
dll_export Tricky_isDistracting  # 24
dll_export Tricky_isGuarding  # 25
dll_export Tricky_getCommand  # 26
dll_header_end

dll_got
got_import bitTableSet, 0x10
got_import bitTableGet, 0x14
got_import objAddToGroup, 0x18
got_import func_80039590, 0x1C
got_import gDLL_gameplay, 0x20
got_import objGetPlayer, 0x24
got_import func_80045D58, 0x28
got_import gDLL_objcollide, 0x2C
got_import gDLL_walkgroups, 0x30
got_import trackGetMapAt, 0x34
got_page   1, 0x38
got_import gDLL_hud, 0x3C
got_import mathRnd, 0x40
got_import gDLL_amsfx, 0x44
got_import objFindNearestInGroup, 0x48
got_import objNewPlacement, 0x4C
got_import objCreate, 0x50
got_import D_8008C958, 0x54
got_import objAdvanceAnim, 0x58
got_import objLookUpdate, 0x5C
got_import objBlinkEyes, 0x60
got_import objUpdateJawSound, 0x64
got_import objDrawModel, 0x68
got_import func_800395D8, 0x6C
got_import objRemoveFromGroup, 0x70
got_import gDLL_expgfx, 0x74
got_import gDLL_modgfx, 0x78
got_import gDLL_animseq, 0x7C
got_import objSetAnim, 0x80
got_import vec3fDistanceSquaredXZ, 0x84
got_import gDLL_subtitles, 0x88
got_import gDLL_curves, 0x8C
got_import vec3fDistanceXZ, 0x90
got_import curveMoveAdvance, 0x94
got_import trackFindRecord, 0x98
got_import objGetGroup, 0x9C
got_import sinCosF_A, 0xA0
got_import sinCosF_B, 0xA4
got_import arctan2Table, 0xA8
got_import sinTable, 0xAC
got_import func_800162F4, 0xB0
got_import arctan2f, 0xB4
got_import vec3fRotate, 0xB8
got_import routeInit, 0xBC
got_import routeSearch, 0xC0
got_import objCalcAnimSpeed, 0xC4
got_import sqrtf, 0xC8
got_import objSetAnimProgress, 0xCC
got_import objGetAttachPoint, 0xD0
got_import gDLL_partfx, 0xD4
got_import dlSetPrimColour, 0xD8
got_import dlSetGeometryMode, 0xDC
got_import dlSetCombine, 0xE0
got_import dlSetOtherMode, 0xE4
got_import camPushTransform, 0xE8
got_import dlTriangles, 0xEC
got_import func_80039870, 0xF0
got_import routeBuild, 0xF4
got_import trackFindBlock, 0xF8
got_import hitTrackHeightNearest, 0xFC
got_import objHitsOn, 0x100
got_import func_800267A4, 0x104
got_import objGetHit, 0x108
got_import dllLoad, 0x10C
got_import dllFree, 0x110
got_import objDelete, 0x114
got_import gDLL_baddiecontrol, 0x118
got_import objIsInGroup, 0x11C
got_import vec3fDistanceSquared, 0x120
got_import objStartJawSound, 0x124
got_import func_80034B54, 0x128
dll_gp_relocs
    .word Tricky_ctor
    .word Tricky_setup
    .word Tricky_control
    .word Tricky_print
    .word Tricky_free
    .word Tricky_getCommands
    .word Tricky_setDistract
    .word Tricky_waitAtObject
    .word Tricky_startDistract
    .word Tricky_callBack
    .word Tricky_seqCallback
    .word Tricky_stateStart
    .word Tricky_stateFollow
    .word Tricky_stateDigGround
    .word Tricky_stateDigWall
    .word Tricky_stateDistractStand
    .word Tricky_stateDistractSequence
    .word Tricky_stateDistractRun
    .word Tricky_stateWarp
    .word Tricky_updateFlame
    .word Tricky_stateFlame
    .word Tricky_findEnemyToGuard
    .word Tricky_isEnemyLeft
    .word Tricky_stateGuard
    .word Tricky_stateFind
    .word Tricky_stateWait
    .word Tricky_stateFetchBall
    .word Tricky_stateCircle
    .word Tricky_stateGrowlAtEnemy
    .word Tricky_stateGrowlAtSandGrabber
    .word Tricky_walkStraight
    .word Tricky_startJump
    .word Tricky_startClimbUp
    .word Tricky_startClimbDown
    .word Tricky_moveToTarget
    .word Tricky_storeJointPositions
    .word Tricky_emitDigParticles
    .word Tricky_drawWarpTube
    .word Tricky_findRouteStarts
    .word Tricky_getNextRoutePoint
    .word Tricky_chooseRouteStart
    .word Tricky_getSearchedPoint
    .word Tricky_getNeighbourPoint
    .word Tricky_checkPointBits
    .word Tricky_getTargetSpeed
    .word Tricky_resetToFollow
    .word Tricky_setAnim
    .word Tricky_stand
    .word Tricky_stepTowards
    .word Tricky_turnAlongPoint
    .word Tricky_turnToMovement
    .word Tricky_turnToTarget
    .word Tricky_advanceCurve
    .word Tricky_finishCurve
    .word Tricky_playSequence
    .word Tricky_updateCollision
    .word Tricky_speedUp
    .word Tricky_takeCommandTarget
    .word Tricky_getDirection
    .word Tricky_startFlame
    .word Tricky_drawFlame
    .word Tricky_endFlame
    .word Tricky_findEnemyNear
    .word Tricky_playVoice
    .word Tricky_isSwimming
dll_data_relocs
dll_got_end

dll_text

glabel Tricky_ctor
/* 0000 */ lui    $gp, 0x0
/* 0004 */ ori    $gp, $gp, 0x0
/* 0008 */ nop
/* 000C */ lw     $v0, GOT_bss($gp)
/* 0010 */ sw     $a0, 0x0($sp)
/* 0014 */ addiu  $v0, $v0, %lo(bss_8)
/* 0018 */ lw     $t6, GOT_text($gp)
/* 001C */ lw     $t7, GOT_text($gp)
/* 0020 */ lw     $t8, GOT_text($gp)
/* 0024 */ lw     $t9, GOT_text($gp)
/* 0028 */ lw     $t0, GOT_text($gp)
/* 002C */ lw     $t1, GOT_text($gp)
/* 0030 */ lw     $t2, GOT_text($gp)
/* 0034 */ lw     $t3, GOT_text($gp)
/* 0038 */ addiu  $t6, $t6, %lo(Tricky_stateStart)
/* 003C */ addiu  $t7, $t7, %lo(Tricky_stateFollow)
/* 0040 */ addiu  $t8, $t8, %lo(Tricky_stateDigGround)
/* 0044 */ addiu  $t9, $t9, %lo(Tricky_stateDigWall)
/* 0048 */ addiu  $t0, $t0, %lo(Tricky_emptyState4)
/* 004C */ addiu  $t1, $t1, %lo(Tricky_stateDistractStand)
/* 0050 */ addiu  $t2, $t2, %lo(Tricky_stateDistractSequence)
/* 0054 */ addiu  $t3, $t3, %lo(Tricky_stateDistractRun)
/* 0058 */ sw     $t6, 0x0($v0)
/* 005C */ sw     $t7, 0x4($v0)
/* 0060 */ sw     $t8, 0x8($v0)
/* 0064 */ sw     $t9, 0xC($v0)
/* 0068 */ sw     $t0, 0x10($v0)
/* 006C */ sw     $t1, 0x14($v0)
/* 0070 */ sw     $t2, 0x18($v0)
/* 0074 */ sw     $t3, 0x1C($v0)
/* 0078 */ lw     $t4, GOT_text($gp)
/* 007C */ lw     $t5, GOT_text($gp)
/* 0080 */ lw     $t6, GOT_text($gp)
/* 0084 */ lw     $t7, GOT_text($gp)
/* 0088 */ lw     $t8, GOT_text($gp)
/* 008C */ lw     $t9, GOT_text($gp)
/* 0090 */ lw     $t0, GOT_text($gp)
/* 0094 */ lw     $t1, GOT_text($gp)
/* 0098 */ lw     $t2, GOT_text($gp)
/* 009C */ lw     $t3, GOT_text($gp)
/* 00A0 */ addiu  $t4, $t4, %lo(Tricky_stateWarp)
/* 00A4 */ addiu  $t5, $t5, %lo(Tricky_emptyState9)
/* 00A8 */ addiu  $t6, $t6, %lo(Tricky_stateFlame)
/* 00AC */ addiu  $t7, $t7, %lo(Tricky_stateGuard)
/* 00B0 */ addiu  $t8, $t8, %lo(Tricky_stateFind)
/* 00B4 */ addiu  $t9, $t9, %lo(Tricky_stateWait)
/* 00B8 */ addiu  $t0, $t0, %lo(Tricky_stateFetchBall)
/* 00BC */ addiu  $t1, $t1, %lo(Tricky_stateCircle)
/* 00C0 */ addiu  $t2, $t2, %lo(Tricky_stateGrowlAtEnemy)
/* 00C4 */ addiu  $t3, $t3, %lo(Tricky_stateGrowlAtSandGrabber)
/* 00C8 */ sw     $t4, 0x20($v0)
/* 00CC */ sw     $t5, 0x24($v0)
/* 00D0 */ sw     $t6, 0x28($v0)
/* 00D4 */ sw     $t7, 0x2C($v0)
/* 00D8 */ sw     $t8, 0x30($v0)
/* 00DC */ sw     $t9, 0x34($v0)
/* 00E0 */ sw     $t0, 0x38($v0)
/* 00E4 */ sw     $t1, 0x3C($v0)
/* 00E8 */ sw     $t2, 0x40($v0)
/* 00EC */ sw     $t3, 0x44($v0)
/* 00F0 */ jr     $ra
/* 00F4 */ nop

glabel Tricky_dtor
/* 00F8 */ sw     $a0, 0x0($sp)
/* 00FC */ jr     $ra
/* 0100 */ nop

# export 0
glabel Tricky_setup
/* 0104 */ lui    $gp, 0x0
/* 0108 */ ori    $gp, $gp, 0x0
/* 010C */ nop
/* 0110 */ addiu  $sp, $sp, -0x70
/* 0114 */ sw     $ra, 0x3C($sp)
/* 0118 */ sw     $gp, 0x38($sp)
/* 011C */ sw     $s0, 0x34($sp)
/* 0120 */ sdc1   $f24, 0x28($sp)
/* 0124 */ sdc1   $f22, 0x20($sp)
/* 0128 */ sdc1   $f20, 0x18($sp)
/* 012C */ sw     $a0, 0x70($sp)
/* 0130 */ sw     $a1, 0x74($sp)
/* 0134 */ sw     $a2, 0x78($sp)
/* 0138 */ lw     $t7, GOT_data($gp)
/* 013C */ lw     $t6, 0x70($sp)
/* 0140 */ lw     $t9, GOT_bitTableSet($gp)
/* 0144 */ lhu    $t7, %lo(data_164)($t7)
/* 0148 */ lw     $s0, 0xB8($t6)
/* 014C */ addiu  $a0, $zero, 0x4E3
/* 0150 */ addiu  $a1, $zero, 0xFF
/* 0154 */ jalr   $t9
/* 0158 */ sh     $t7, 0x50($sp)
/* 015C */ lw     $gp, 0x38($sp)
/* 0160 */ addiu  $a0, $zero, 0x25
/* 0164 */ lw     $t9, GOT_bitTableGet($gp)
/* 0168 */ jalr   $t9
/* 016C */ nop
/* 0170 */ beqz   $v0, .L190
/* 0174 */ lw     $gp, 0x38($sp)
/* 0178 */ lw     $t9, GOT_bitTableSet($gp)
/* 017C */ addiu  $a0, $zero, 0x3F8
/* 0180 */ addiu  $a1, $zero, 0x1
/* 0184 */ jalr   $t9
/* 0188 */ nop
/* 018C */ lw     $gp, 0x38($sp)
.L190:
/* 0190 */ lw     $t8, GOT_text($gp)
/* 0194 */ lw     $a0, 0x70($sp)
/* 0198 */ addiu  $a1, $zero, 0x1
/* 019C */ addiu  $t8, $t8, %lo(Tricky_seqCallback)
/* 01A0 */ sw     $t8, 0xBC($a0)
/* 01A4 */ lw     $t9, GOT_objAddToGroup($gp)
/* 01A8 */ jalr   $t9
/* 01AC */ nop
/* 01B0 */ lw     $gp, 0x38($sp)
/* 01B4 */ addiu  $a0, $s0, 0x4DC
/* 01B8 */ lw     $t9, GOT_func_80039590($gp)
/* 01BC */ jalr   $t9
/* 01C0 */ nop
/* 01C4 */ lw     $gp, 0x38($sp)
/* 01C8 */ addiu  $a0, $s0, 0x50C
/* 01CC */ lw     $t9, GOT_func_80039590($gp)
/* 01D0 */ jalr   $t9
/* 01D4 */ nop
/* 01D8 */ lw     $gp, 0x38($sp)
/* 01DC */ addiu  $a0, $s0, 0x53C
/* 01E0 */ lw     $t9, GOT_func_80039590($gp)
/* 01E4 */ jalr   $t9
/* 01E8 */ nop
/* 01EC */ lw     $gp, 0x38($sp)
/* 01F0 */ addiu  $a0, $s0, 0x56C
/* 01F4 */ lw     $t9, GOT_func_80039590($gp)
/* 01F8 */ jalr   $t9
/* 01FC */ nop
/* 0200 */ lw     $gp, 0x38($sp)
/* 0204 */ addiu  $a0, $s0, 0x59C
/* 0208 */ lw     $t9, GOT_func_80039590($gp)
/* 020C */ jalr   $t9
/* 0210 */ nop
/* 0214 */ lw     $gp, 0x38($sp)
/* 0218 */ lw     $t9, GOT_gDLL_gameplay($gp)
/* 021C */ lw     $t9, 0x0($t9)
/* 0220 */ lw     $t0, 0x0($t9)
/* 0224 */ lw     $t9, 0x94($t0)  # gDLL_gameplay[36]
/* 0228 */ jalr   $t9
/* 022C */ nop
/* 0230 */ lw     $gp, 0x38($sp)
/* 0234 */ sw     $v0, 0x4($s0)
/* 0238 */ lw     $t9, GOT_objGetPlayer($gp)
/* 023C */ jalr   $t9
/* 0240 */ nop
/* 0244 */ lw     $gp, 0x38($sp)
/* 0248 */ sw     $v0, 0x8($s0)
/* 024C */ lw     $t9, GOT_func_80045D58($gp)
/* 0250 */ jalr   $t9
/* 0254 */ nop
/* 0258 */ lw     $gp, 0x38($sp)
/* 025C */ addiu  $a0, $s0, 0xCC
/* 0260 */ lui    $a1, 0x200
/* 0264 */ lw     $t1, GOT_data($gp)
/* 0268 */ lw     $t3, GOT_gDLL_objcollide($gp)
/* 026C */ addiu  $a2, $zero, 0xA7
/* 0270 */ addiu  $t1, $t1, %lo(data_EC)
/* 0274 */ addu   $t2, $v0, $t1
/* 0278 */ lbu    $v1, 0x0($t2)
/* 027C */ sb     $zero, 0x18($s0)
/* 0280 */ sb     $zero, 0x1B($s0)
/* 0284 */ sw     $zero, 0x5D4($s0)
/* 0288 */ sh     $zero, 0xA4($s0)
/* 028C */ sw     $v1, 0x14($s0)
/* 0290 */ sw     $v1, 0x10($s0)
/* 0294 */ sw     $v1, 0xC($s0)
/* 0298 */ lw     $t3, 0x0($t3)
/* 029C */ sw     $a0, 0x40($sp)
/* 02A0 */ addiu  $a3, $zero, 0x1
/* 02A4 */ lw     $t4, 0x0($t3)
/* 02A8 */ lw     $t9, 0x4($t4)  # gDLL_objcollide[0]
/* 02AC */ jalr   $t9
/* 02B0 */ nop
/* 02B4 */ lw     $gp, 0x38($sp)
/* 02B8 */ addiu  $t5, $zero, 0x2
/* 02BC */ sw     $t5, 0x10($sp)
/* 02C0 */ lw     $t6, GOT_gDLL_objcollide($gp)
/* 02C4 */ lw     $s0, 0x40($sp)
/* 02C8 */ lw     $a2, GOT_data($gp)
/* 02CC */ lw     $t6, 0x0($t6)
/* 02D0 */ lw     $a3, GOT_data($gp)
/* 02D4 */ addiu  $a1, $zero, 0x1
/* 02D8 */ lw     $t7, 0x0($t6)
/* 02DC */ or     $a0, $s0, $zero
/* 02E0 */ addiu  $a2, $a2, %lo(data_94)
/* 02E4 */ lw     $t9, 0x8($t7)  # gDLL_objcollide[1]
/* 02E8 */ addiu  $a3, $a3, %lo(data_A0)
/* 02EC */ jalr   $t9
/* 02F0 */ nop
/* 02F4 */ lw     $gp, 0x38($sp)
/* 02F8 */ addiu  $t8, $sp, 0x50
/* 02FC */ sw     $t8, 0x10($sp)
/* 0300 */ lw     $t0, GOT_gDLL_objcollide($gp)
/* 0304 */ lw     $a2, GOT_data($gp)
/* 0308 */ lw     $a3, GOT_data($gp)
/* 030C */ lw     $t0, 0x0($t0)
/* 0310 */ or     $a0, $s0, $zero
/* 0314 */ addiu  $a1, $zero, 0x2
/* 0318 */ lw     $t1, 0x0($t0)
/* 031C */ addiu  $a2, $a2, %lo(data_74)
/* 0320 */ addiu  $a3, $a3, %lo(data_8C)
/* 0324 */ lw     $t9, 0xC($t1)  # gDLL_objcollide[2]
/* 0328 */ jalr   $t9
/* 032C */ nop
/* 0330 */ lw     $gp, 0x38($sp)
/* 0334 */ lw     $t2, GOT_gDLL_walkgroups($gp)
/* 0338 */ lw     $t2, 0x0($t2)
/* 033C */ lw     $t3, 0x0($t2)
/* 0340 */ lw     $t9, 0x4($t3)  # gDLL_walkgroups[0]
/* 0344 */ jalr   $t9
/* 0348 */ nop
/* 034C */ lw     $gp, 0x38($sp)
/* 0350 */ mtc1   $zero, $f18
/* 0354 */ lw     $at, GOT_ro($gp)
/* 0358 */ lwc1   $f24, %lo(ro_924)($at)
/* 035C */ c.lt.s $f18, $f24
/* 0360 */ nop
/* 0364 */ bc1fl  .L3E4
/* 0368 */ lw     $ra, 0x3C($sp)
/* 036C */ lw     $at, GOT_ro($gp)
/* 0370 */ lw     $v0, GOT_data($gp)
/* 0374 */ mtc1   $zero, $f12
/* 0378 */ lwc1   $f22, %lo(ro_928)($at)
/* 037C */ lui    $at, 0x3FE0
/* 0380 */ mtc1   $at, $f20
/* 0384 */ lw     $at, GOT_ro($gp)
/* 0388 */ addiu  $v0, $v0, %lo(data_A4)
/* 038C */ lwc1   $f16, %lo(ro_92C)($at)
/* 0390 */ lui    $at, 0x4040
/* 0394 */ mtc1   $at, $f14
/* 0398 */ nop
.L39C:
/* 039C */ c.lt.s $f12, $f18
/* 03A0 */ mov.s  $f0, $f18
/* 03A4 */ add.s  $f18, $f18, $f22
/* 03A8 */ mov.s  $f2, $f12
/* 03AC */ bc1f   .L3CC
/* 03B0 */ nop
.L3B4:
/* 03B4 */ mul.s  $f4, $f0, $f14
/* 03B8 */ sub.s  $f0, $f0, $f16
/* 03BC */ c.lt.s $f12, $f0
/* 03C0 */ add.s  $f2, $f2, $f4
/* 03C4 */ bc1t   .L3B4
/* 03C8 */ nop
.L3CC:
/* 03CC */ mul.s  $f6, $f2, $f20
/* 03D0 */ c.lt.s $f18, $f24
/* 03D4 */ addiu  $v0, $v0, 0x4
/* 03D8 */ bc1t   .L39C
/* 03DC */ swc1   $f6, -0x4($v0)
/* 03E0 */ lw     $ra, 0x3C($sp)
.L3E4:
/* 03E4 */ ldc1   $f20, 0x18($sp)
/* 03E8 */ ldc1   $f22, 0x20($sp)
/* 03EC */ ldc1   $f24, 0x28($sp)
/* 03F0 */ lw     $s0, 0x34($sp)
/* 03F4 */ jr     $ra
/* 03F8 */ addiu  $sp, $sp, 0x70

# export 1
glabel Tricky_control
/* 03FC */ lui    $gp, 0x0
/* 0400 */ ori    $gp, $gp, 0x0
/* 0404 */ nop
/* 0408 */ addiu  $sp, $sp, -0x98
/* 040C */ sw     $s1, 0x2C($sp)
/* 0410 */ or     $s1, $a0, $zero
/* 0414 */ sw     $ra, 0x34($sp)
/* 0418 */ sw     $gp, 0x30($sp)
/* 041C */ sw     $s0, 0x28($sp)
/* 0420 */ lw     $t7, GOT_data($gp)
/* 0424 */ lw     $s0, 0xB8($s1)
/* 0428 */ addiu  $t6, $sp, 0x50
/* 042C */ addiu  $t7, $t7, %lo(data_168)
/* 0430 */ lw     $at, 0x0($t7)
/* 0434 */ lw     $t0, 0x4($t7)
/* 0438 */ sw     $at, 0x0($t6)
/* 043C */ sw     $t0, 0x4($t6)
/* 0440 */ lw     $t0, 0xC($t7)
/* 0444 */ lw     $at, 0x8($t7)
/* 0448 */ sw     $t0, 0xC($t6)
/* 044C */ sw     $at, 0x8($t6)
/* 0450 */ lw     $at, 0x10($t7)
/* 0454 */ lw     $t0, 0x14($t7)
/* 0458 */ sw     $at, 0x10($t6)
/* 045C */ sw     $t0, 0x14($t6)
/* 0460 */ lw     $t9, GOT_func_80045D58($gp)
/* 0464 */ jalr   $t9
/* 0468 */ nop
/* 046C */ lw     $gp, 0x30($sp)
/* 0470 */ lw     $v1, 0x8($s0)
/* 0474 */ lw     $t1, GOT_data($gp)
/* 0478 */ lw     $t9, GOT_trackGetMapAt($gp)
/* 047C */ lwc1   $f12, 0x18($v1)
/* 0480 */ addiu  $t1, $t1, %lo(data_EC)
/* 0484 */ addu   $t2, $v0, $t1
/* 0488 */ lbu    $a0, 0x0($t2)
/* 048C */ lwc1   $f14, 0x20($v1)
/* 0490 */ jalr   $t9
/* 0494 */ sw     $a0, 0x90($sp)
/* 0498 */ lw     $gp, 0x30($sp)
/* 049C */ lw     $a0, 0x90($sp)
/* 04A0 */ lw     $v1, 0xC($s0)
/* 04A4 */ lw     $t3, GOT_data($gp)
/* 04A8 */ addiu  $t3, $t3, %lo(data_EC)
/* 04AC */ addu   $t4, $v0, $t3
/* 04B0 */ lbu    $t5, 0x0($t4)
/* 04B4 */ beq    $a0, $v1, .L4F8
/* 04B8 */ sw     $t5, 0x14($s0)
/* 04BC */ lw     $t9, 0x10($s0)
/* 04C0 */ beql   $a0, $t9, .L4FC
/* 04C4 */ lw     $v1, 0x4C($s0)
/* 04C8 */ bnel   $t5, $v1, .L4DC
/* 04CC */ sw     $a0, 0xC($s0)
/* 04D0 */ b      .L4DC
/* 04D4 */ sw     $a0, 0x10($s0)
/* 04D8 */ sw     $a0, 0xC($s0)
.L4DC:
/* 04DC */ lw     $t6, GOT_gDLL_walkgroups($gp)
/* 04E0 */ lw     $t6, 0x0($t6)
/* 04E4 */ lw     $t7, 0x0($t6)
/* 04E8 */ lw     $t9, 0x4($t7)  # gDLL_walkgroups[0]
/* 04EC */ jalr   $t9
/* 04F0 */ nop
/* 04F4 */ lw     $gp, 0x30($sp)
.L4F8:
/* 04F8 */ lw     $v1, 0x4C($s0)
.L4FC:
/* 04FC */ andi   $t0, $v1, 0x200
/* 0500 */ beqz   $t0, .L568
/* 0504 */ andi   $t1, $v1, 0x4000
/* 0508 */ bnel   $t1, $zero, .L560
/* 050C */ addiu  $at, $zero, -0x4201
/* 0510 */ lw     $t2, GOT_gDLL_objcollide($gp)
/* 0514 */ or     $a0, $s1, $zero
/* 0518 */ addiu  $a1, $s0, 0xCC
/* 051C */ lw     $t2, 0x0($t2)
/* 0520 */ lw     $t3, 0x0($t2)
/* 0524 */ lw     $t9, 0x20($t3)  # gDLL_objcollide[7]
/* 0528 */ jalr   $t9
/* 052C */ nop
/* 0530 */ lw     $gp, 0x30($sp)
/* 0534 */ or     $a0, $s0, $zero
/* 0538 */ lw     $t9, GOT_page1($gp)
/* 053C */ addiu  $t9, $t9, %lo(Tricky_resetToFollow)
/* 0540 */ jalr   $t9
/* 0544 */ nop
/* 0548 */ mtc1   $zero, $f4
/* 054C */ lw     $gp, 0x30($sp)
/* 0550 */ sb     $zero, 0x19($s0)
/* 0554 */ lw     $v1, 0x4C($s0)
/* 0558 */ swc1   $f4, 0x20($s0)
/* 055C */ addiu  $at, $zero, -0x4201
.L560:
/* 0560 */ and    $t4, $v1, $at
/* 0564 */ sw     $t4, 0x4C($s0)
.L568:
/* 0568 */ lw     $a0, 0x28($s0)
/* 056C */ beqz   $a0, .L5A0
/* 0570 */ nop
/* 0574 */ lhu    $t5, 0xB0($a0)
/* 0578 */ andi   $t8, $t5, 0x40
/* 057C */ beqz   $t8, .L5A0
/* 0580 */ nop
/* 0584 */ lw     $t9, GOT_page1($gp)
/* 0588 */ or     $a0, $s0, $zero
/* 058C */ addiu  $t9, $t9, %lo(Tricky_resetToFollow)
/* 0590 */ jalr   $t9
/* 0594 */ nop
/* 0598 */ lw     $gp, 0x30($sp)
/* 059C */ sw     $zero, 0x28($s0)
.L5A0:
/* 05A0 */ lw     $t6, GOT_gDLL_hud($gp)
/* 05A4 */ addiu  $a0, $sp, 0x50
/* 05A8 */ addiu  $a1, $zero, 0x6
/* 05AC */ lw     $t6, 0x0($t6)
/* 05B0 */ lw     $t7, 0x0($t6)
/* 05B4 */ lw     $t9, 0x24($t7)  # gDLL_hud[8]
/* 05B8 */ jalr   $t9
/* 05BC */ nop
/* 05C0 */ lbu    $v1, 0x18($s0)
/* 05C4 */ addiu  $at, $zero, 0xB
/* 05C8 */ lw     $gp, 0x30($sp)
/* 05CC */ bne    $v1, $at, .L5EC
/* 05D0 */ addiu  $a0, $zero, 0x4
/* 05D4 */ bnel   $v0, $a0, .L5F0
/* 05D8 */ addiu  $at, $zero, 0x10
/* 05DC */ lbu    $t0, 0x60C($s0)
/* 05E0 */ xori   $t1, $t0, 0x1
/* 05E4 */ b      .LAC4
/* 05E8 */ sb     $t1, 0x60C($s0)
.L5EC:
/* 05EC */ addiu  $at, $zero, 0x10
.L5F0:
/* 05F0 */ bne    $v1, $at, .L608
/* 05F4 */ addiu  $a0, $zero, 0x4
/* 05F8 */ bne    $v0, $a0, .L608
/* 05FC */ addiu  $t2, $zero, 0x1
/* 0600 */ b      .LAC4
/* 0604 */ sw     $t2, 0x5F8($s0)
.L608:
/* 0608 */ addiu  $at, $zero, 0x11
/* 060C */ bnel   $v1, $at, .L628
/* 0610 */ lw     $t4, 0x4C($s0)
/* 0614 */ bne    $v0, $a0, .L624
/* 0618 */ addiu  $t3, $zero, 0x1
/* 061C */ b      .LAC4
/* 0620 */ sw     $t3, 0x5F8($s0)
.L624:
/* 0624 */ lw     $t4, 0x4C($s0)
.L628:
/* 0628 */ sltiu  $at, $v0, 0x6
/* 062C */ andi   $t5, $t4, 0x10
/* 0630 */ bnez   $t5, .LA88
/* 0634 */ nop
/* 0638 */ beql   $at, $zero, .LA30
/* 063C */ addiu  $at, $zero, 0x1
/* 0640 */ lw     $at, GOT_ro($gp)
/* 0644 */ sll    $t8, $v0, 2
/* 0648 */ addu   $at, $at, $t8
/* 064C */ lw     $t8, %lo(jtbl_930)($at)
/* 0650 */ addu   $t8, $t8, $gp
/* 0654 */ jr     $t8
/* 0658 */ nop
.L65C:
/* 065C */ lw     $t9, GOT_page1($gp)
/* 0660 */ or     $a0, $s0, $zero
/* 0664 */ addiu  $t9, $t9, %lo(Tricky_resetToFollow)
/* 0668 */ jalr   $t9
/* 066C */ nop
/* 0670 */ lui    $at, 0x4416
/* 0674 */ mtc1   $at, $f6
/* 0678 */ lw     $gp, 0x30($sp)
/* 067C */ b      .LAC4
/* 0680 */ swc1   $f6, 0x5F4($s0)
.L684:
/* 0684 */ lw     $t9, GOT_page1($gp)
/* 0688 */ addiu  $t6, $zero, 0x1
/* 068C */ sb     $t6, 0x1D($s0)
/* 0690 */ addiu  $t9, $t9, %lo(Tricky_takeCommandTarget)
/* 0694 */ jalr   $t9
/* 0698 */ or     $a0, $s0, $zero
/* 069C */ lw     $gp, 0x30($sp)
/* 06A0 */ addiu  $a0, $zero, 0x32
/* 06A4 */ addiu  $a1, $zero, 0x33
/* 06A8 */ lw     $t9, GOT_mathRnd($gp)
/* 06AC */ jalr   $t9
/* 06B0 */ nop
/* 06B4 */ lw     $gp, 0x30($sp)
/* 06B8 */ sw     $zero, 0x10($sp)
/* 06BC */ sw     $zero, 0x14($sp)
/* 06C0 */ lw     $t7, GOT_gDLL_amsfx($gp)
/* 06C4 */ sw     $zero, 0x18($sp)
/* 06C8 */ or     $a0, $s1, $zero
/* 06CC */ lw     $t7, 0x0($t7)
/* 06D0 */ andi   $a1, $v0, 0xFFFF
/* 06D4 */ addiu  $a2, $zero, 0x7F
/* 06D8 */ lw     $t9, 0x0($t7)
/* 06DC */ or     $a3, $zero, $zero
/* 06E0 */ lw     $t9, 0xC($t9)  # gDLL_amsfx[2]
/* 06E4 */ jalr   $t9
/* 06E8 */ nop
/* 06EC */ lw     $a0, 0x28($s0)
/* 06F0 */ addiu  $at, $zero, 0x6A
/* 06F4 */ lw     $gp, 0x30($sp)
/* 06F8 */ lh     $v1, 0x46($a0)
/* 06FC */ addiu  $t5, $zero, 0xC
/* 0700 */ beq    $v1, $at, .L780
/* 0704 */ addiu  $at, $zero, 0x160
/* 0708 */ beq    $v1, $at, .L770
/* 070C */ addiu  $t3, $zero, 0x3
/* 0710 */ addiu  $at, $zero, 0x1CA
/* 0714 */ beq    $v1, $at, .L754
/* 0718 */ addiu  $t0, $zero, 0x2
/* 071C */ addiu  $at, $zero, 0x31C
/* 0720 */ beq    $v1, $at, .L778
/* 0724 */ addiu  $t4, $zero, 0x8
/* 0728 */ addiu  $at, $zero, 0x352
/* 072C */ beq    $v1, $at, .L788
/* 0730 */ addiu  $t8, $zero, 0x2
/* 0734 */ addiu  $at, $zero, 0x358
/* 0738 */ beq    $v1, $at, .L79C
/* 073C */ addiu  $t7, $zero, 0x11
/* 0740 */ addiu  $at, $zero, 0x3FB
/* 0744 */ beq    $v1, $at, .L780
/* 0748 */ nop
/* 074C */ b      .L7A4
/* 0750 */ nop
.L754:
/* 0754 */ sb     $t0, 0x18($s0)
/* 0758 */ lw     $v0, 0x4C($a0)
/* 075C */ lh     $t1, 0x1A($v0)
/* 0760 */ sw     $t1, 0x5F8($s0)
/* 0764 */ lh     $t2, 0x1C($v0)
/* 0768 */ b      .LAC4
/* 076C */ sw     $t2, 0x5FC($s0)
.L770:
/* 0770 */ b      .LAC4
/* 0774 */ sb     $t3, 0x18($s0)
.L778:
/* 0778 */ b      .LAC4
/* 077C */ sb     $t4, 0x18($s0)
.L780:
/* 0780 */ b      .LAC4
/* 0784 */ sb     $t5, 0x18($s0)
.L788:
/* 0788 */ addiu  $t6, $zero, 0x1
/* 078C */ sb     $t8, 0x18($s0)
/* 0790 */ sw     $zero, 0x5F8($s0)
/* 0794 */ b      .LAC4
/* 0798 */ sw     $t6, 0x5FC($s0)
.L79C:
/* 079C */ b      .LAC4
/* 07A0 */ sb     $t7, 0x18($s0)
.L7A4:
/* 07A4 */ lw     $t9, GOT_page1($gp)
/* 07A8 */ or     $a0, $s0, $zero
/* 07AC */ addiu  $t9, $t9, %lo(Tricky_resetToFollow)
/* 07B0 */ jalr   $t9
/* 07B4 */ nop
/* 07B8 */ b      .LAC4
/* 07BC */ lw     $gp, 0x30($sp)
.L7C0:
/* 07C0 */ lw     $at, GOT_ro($gp)
/* 07C4 */ addiu  $t9, $zero, 0x2
/* 07C8 */ sb     $t9, 0x1D($s0)
/* 07CC */ lw     $t9, GOT_objFindNearestInGroup($gp)
/* 07D0 */ lwc1   $f8, %lo(ro_948)($at)
/* 07D4 */ addiu  $a0, $zero, 0x4
/* 07D8 */ or     $a1, $s1, $zero
/* 07DC */ addiu  $a2, $sp, 0x84
/* 07E0 */ jalr   $t9
/* 07E4 */ swc1   $f8, 0x84($sp)
/* 07E8 */ lw     $gp, 0x30($sp)
/* 07EC */ sw     $v0, 0x4C($sp)
/* 07F0 */ addiu  $a0, $zero, 0x28
/* 07F4 */ lw     $t9, GOT_objFindNearestInGroup($gp)
/* 07F8 */ or     $a1, $s1, $zero
/* 07FC */ addiu  $a2, $sp, 0x84
/* 0800 */ jalr   $t9
/* 0804 */ nop
/* 0808 */ lw     $gp, 0x30($sp)
/* 080C */ beqz   $v0, .L830
/* 0810 */ or     $a1, $v0, $zero
/* 0814 */ lw     $t9, GOT_text($gp)
/* 0818 */ or     $a0, $s1, $zero
/* 081C */ addiu  $t9, $t9, %lo(Tricky_startDistract)
/* 0820 */ jalr   $t9
/* 0824 */ nop
/* 0828 */ b      .LAC4
/* 082C */ lw     $gp, 0x30($sp)
.L830:
/* 0830 */ lw     $t9, GOT_text($gp)
/* 0834 */ or     $a0, $s1, $zero
/* 0838 */ lw     $a1, 0x4C($sp)
/* 083C */ addiu  $t9, $t9, %lo(Tricky_startDistract)
/* 0840 */ jalr   $t9
/* 0844 */ nop
/* 0848 */ b      .LAC4
/* 084C */ lw     $gp, 0x30($sp)
.L850:
/* 0850 */ lw     $t9, GOT_page1($gp)
/* 0854 */ addiu  $t0, $zero, 0x3
/* 0858 */ sb     $t0, 0x1D($s0)
/* 085C */ addiu  $t9, $t9, %lo(Tricky_takeCommandTarget)
/* 0860 */ jalr   $t9
/* 0864 */ or     $a0, $s0, $zero
/* 0868 */ lw     $t1, 0x28($s0)
/* 086C */ addiu  $at, $zero, 0x475
/* 0870 */ lw     $gp, 0x30($sp)
/* 0874 */ lh     $v1, 0x46($t1)
/* 0878 */ addiu  $t2, $zero, 0xD
/* 087C */ beq    $v1, $at, .L894
/* 0880 */ addiu  $at, $zero, 0x546
/* 0884 */ beq    $v1, $at, .L89C
/* 0888 */ addiu  $t3, $zero, 0xD
/* 088C */ b      .L8A4
/* 0890 */ addiu  $t4, $zero, 0xB
.L894:
/* 0894 */ b      .LAC4
/* 0898 */ sb     $t2, 0x18($s0)
.L89C:
/* 089C */ b      .LAC4
/* 08A0 */ sb     $t3, 0x18($s0)
.L8A4:
/* 08A4 */ b      .LAC4
/* 08A8 */ sb     $t4, 0x18($s0)
.L8AC:
/* 08AC */ lw     $t9, GOT_page1($gp)
/* 08B0 */ addiu  $t5, $zero, 0x4
/* 08B4 */ sb     $t5, 0x1D($s0)
/* 08B8 */ addiu  $t9, $t9, %lo(Tricky_takeCommandTarget)
/* 08BC */ jalr   $t9
/* 08C0 */ or     $a0, $s0, $zero
/* 08C4 */ lw     $a0, 0x28($s0)
/* 08C8 */ lw     $gp, 0x30($sp)
/* 08CC */ addiu  $t8, $zero, 0xA
/* 08D0 */ sb     $t8, 0x18($s0)
/* 08D4 */ lh     $v1, 0x46($a0)
/* 08D8 */ addiu  $at, $zero, 0x191
/* 08DC */ beq    $v1, $at, .L944
/* 08E0 */ addiu  $at, $zero, 0x194
/* 08E4 */ beq    $v1, $at, .L96C
/* 08E8 */ addiu  $at, $zero, 0x1C9
/* 08EC */ beq    $v1, $at, .L91C
/* 08F0 */ addiu  $at, $zero, 0x46B
/* 08F4 */ beq    $v1, $at, .L96C
/* 08F8 */ addiu  $at, $zero, 0x470
/* 08FC */ beq    $v1, $at, .L958
/* 0900 */ addiu  $at, $zero, 0x542
/* 0904 */ beq    $v1, $at, .L96C
/* 0908 */ addiu  $at, $zero, 0x551
/* 090C */ beql   $v1, $at, .L934
/* 0910 */ lw     $t0, 0x68($a0)
/* 0914 */ b      .L974
/* 0918 */ nop
.L91C:
/* 091C */ lw     $t6, 0x68($a0)
/* 0920 */ lw     $t7, 0x0($t6)
/* 0924 */ lw     $t9, 0x20($t7)
/* 0928 */ b      .LAC4
/* 092C */ sw     $t9, 0x5FC($s0)
/* 0930 */ lw     $t0, 0x68($a0)
.L934:
/* 0934 */ lw     $t1, 0x0($t0)
/* 0938 */ lw     $t2, 0x20($t1)
/* 093C */ b      .LAC4
/* 0940 */ sw     $t2, 0x5FC($s0)
.L944:
/* 0944 */ lw     $t3, 0x68($a0)
/* 0948 */ lw     $t4, 0x0($t3)
/* 094C */ lw     $t5, 0x20($t4)
/* 0950 */ b      .LAC4
/* 0954 */ sw     $t5, 0x5FC($s0)
.L958:
/* 0958 */ lw     $t8, 0x68($a0)
/* 095C */ lw     $t6, 0x0($t8)
/* 0960 */ lw     $t7, 0x20($t6)
/* 0964 */ b      .LAC4
/* 0968 */ sw     $t7, 0x5FC($s0)
.L96C:
/* 096C */ b      .LAC4
/* 0970 */ sw     $zero, 0x5FC($s0)
.L974:
/* 0974 */ lw     $t9, GOT_page1($gp)
/* 0978 */ or     $a0, $s0, $zero
/* 097C */ addiu  $t9, $t9, %lo(Tricky_resetToFollow)
/* 0980 */ jalr   $t9
/* 0984 */ nop
/* 0988 */ b      .LAC4
/* 098C */ lw     $gp, 0x30($sp)
.L990:
/* 0990 */ addiu  $t9, $zero, 0x5
/* 0994 */ sb     $t9, 0x1D($s0)
/* 0998 */ lw     $t9, GOT_objNewPlacement($gp)
/* 099C */ addiu  $a0, $zero, 0x18
/* 09A0 */ addiu  $a1, $zero, 0x112
/* 09A4 */ jalr   $t9
/* 09A8 */ nop
/* 09AC */ lw     $gp, 0x30($sp)
/* 09B0 */ addiu  $t0, $zero, 0x96
/* 09B4 */ addiu  $t1, $zero, 0x2
/* 09B8 */ sb     $t0, 0x7($v0)
/* 09BC */ sb     $t1, 0x4($v0)
/* 09C0 */ lwc1   $f10, 0x18($s1)
/* 09C4 */ or     $a0, $v0, $zero
/* 09C8 */ addiu  $a1, $zero, 0x5
/* 09CC */ swc1   $f10, 0x8($v0)
/* 09D0 */ lwc1   $f16, 0x1C($s1)
/* 09D4 */ addiu  $a2, $zero, -0x1
/* 09D8 */ addiu  $a3, $zero, -0x1
/* 09DC */ swc1   $f16, 0xC($v0)
/* 09E0 */ lwc1   $f18, 0x20($s1)
/* 09E4 */ swc1   $f18, 0x10($v0)
/* 09E8 */ lw     $t9, GOT_objCreate($gp)
/* 09EC */ lw     $t2, 0x30($s1)
/* 09F0 */ jalr   $t9
/* 09F4 */ sw     $t2, 0x10($sp)
/* 09F8 */ lw     $gp, 0x30($sp)
/* 09FC */ sw     $v0, 0x28($s0)
/* 0A00 */ or     $a0, $s0, $zero
/* 0A04 */ lw     $t9, GOT_page1($gp)
/* 0A08 */ addiu  $a1, $v0, 0x18
/* 0A0C */ addiu  $t9, $t9, %lo(Tricky_setTargetPlace)
/* 0A10 */ jalr   $t9
/* 0A14 */ nop
/* 0A18 */ lw     $gp, 0x30($sp)
/* 0A1C */ addiu  $t3, $zero, 0xE
/* 0A20 */ sb     $zero, 0x1A($s0)
/* 0A24 */ b      .LAC4
/* 0A28 */ sb     $t3, 0x18($s0)
/* 0A2C */ addiu  $at, $zero, 0x1
.LA30:
/* 0A30 */ bnel   $v1, $at, .LAC8
/* 0A34 */ lbu    $t0, 0xAF($s1)
/* 0A38 */ mtc1   $zero, $f4
/* 0A3C */ lwc1   $f6, 0x5F4($s0)
/* 0A40 */ lui    $at, 0x4316
/* 0A44 */ c.le.s $f6, $f4
/* 0A48 */ nop
/* 0A4C */ bc1fl  .LAC8
/* 0A50 */ lbu    $t0, 0xAF($s1)
/* 0A54 */ mtc1   $at, $f0
/* 0A58 */ lw     $t9, GOT_page1($gp)
/* 0A5C */ swc1   $f0, 0x84($sp)
/* 0A60 */ addiu  $t9, $t9, %lo(Tricky_findEnemyNear)
/* 0A64 */ mfc1   $a1, $f0
/* 0A68 */ jalr   $t9
/* 0A6C */ lw     $a0, 0x8($s0)
/* 0A70 */ beqz   $v0, .LAC4
/* 0A74 */ lw     $gp, 0x30($sp)
/* 0A78 */ addiu  $t4, $zero, 0x10
/* 0A7C */ sb     $t4, 0x18($s0)
/* 0A80 */ b      .LAC4
/* 0A84 */ sb     $zero, 0x1A($s0)
.LA88:
/* 0A88 */ lw     $t5, GOT_gDLL_hud($gp)
/* 0A8C */ or     $a0, $zero, $zero
/* 0A90 */ lw     $t5, 0x0($t5)
/* 0A94 */ lw     $t8, 0x0($t5)
/* 0A98 */ lw     $t9, 0x20($t8)  # gDLL_hud[7]
/* 0A9C */ jalr   $t9
/* 0AA0 */ nop
/* 0AA4 */ beqz   $v0, .LAC4
/* 0AA8 */ lw     $gp, 0x30($sp)
/* 0AAC */ lbu    $t6, 0x18($s0)
/* 0AB0 */ addiu  $at, $zero, 0x7
/* 0AB4 */ addiu  $t7, $zero, 0x1
/* 0AB8 */ bnel   $t6, $at, .LAC8
/* 0ABC */ lbu    $t0, 0xAF($s1)
/* 0AC0 */ sh     $t7, 0x5E4($s0)
.LAC4:
/* 0AC4 */ lbu    $t0, 0xAF($s1)
.LAC8:
/* 0AC8 */ lw     $at, GOT_D_8008C958($gp)
/* 0ACC */ addiu  $t2, $zero, 0x1
/* 0AD0 */ ori    $t1, $t0, 0x8
/* 0AD4 */ sb     $t1, 0xAF($s1)
/* 0AD8 */ sb     $t2, 0x323($s0)
/* 0ADC */ lwc1   $f8, 0x24($s0)
/* 0AE0 */ lwc1   $f10, 0x0($at)
/* 0AE4 */ lbu    $t3, 0x18($s0)
/* 0AE8 */ lw     $t5, GOT_bss($gp)
/* 0AEC */ add.s  $f16, $f8, $f10
/* 0AF0 */ sll    $t4, $t3, 2
/* 0AF4 */ addiu  $t5, $t5, %lo(bss_8)
/* 0AF8 */ addu   $t8, $t4, $t5
/* 0AFC */ swc1   $f16, 0x24($s0)
/* 0B00 */ lw     $t9, 0x0($t8)
/* 0B04 */ or     $a0, $s1, $zero
/* 0B08 */ or     $a1, $s0, $zero
/* 0B0C */ jalr   $t9
/* 0B10 */ nop
/* 0B14 */ lw     $gp, 0x30($sp)
/* 0B18 */ or     $a0, $s1, $zero
/* 0B1C */ lw     $a1, 0x38($s0)
/* 0B20 */ lw     $t9, GOT_objAdvanceAnim($gp)
/* 0B24 */ lw     $a2, GOT_D_8008C958($gp)
/* 0B28 */ addiu  $a3, $sp, 0x68
/* 0B2C */ jalr   $t9
/* 0B30 */ lw     $a2, 0x0($a2)
/* 0B34 */ lw     $v1, 0x4C($s0)
/* 0B38 */ lw     $gp, 0x30($sp)
/* 0B3C */ addiu  $a1, $s0, 0x33C
/* 0B40 */ andi   $t6, $v1, 0x40
/* 0B44 */ beql   $t6, $zero, .LBA4
/* 0B48 */ andi   $t7, $v1, 0x80
/* 0B4C */ lwc1   $f4, 0x70($sp)
/* 0B50 */ lwc1   $f18, 0x30($s0)
/* 0B54 */ lwc1   $f10, 0x40($s0)
/* 0B58 */ neg.s  $f6, $f4
/* 0B5C */ lwc1   $f4, 0xC($s1)
/* 0B60 */ mul.s  $f8, $f18, $f6
/* 0B64 */ nop
/* 0B68 */ mul.s  $f16, $f8, $f10
/* 0B6C */ add.s  $f18, $f4, $f16
/* 0B70 */ swc1   $f18, 0xC($s1)
/* 0B74 */ lwc1   $f8, 0x70($sp)
/* 0B78 */ lwc1   $f6, 0x34($s0)
/* 0B7C */ lwc1   $f16, 0x40($s0)
/* 0B80 */ neg.s  $f10, $f8
/* 0B84 */ lwc1   $f8, 0x14($s1)
/* 0B88 */ mul.s  $f4, $f6, $f10
/* 0B8C */ nop
/* 0B90 */ mul.s  $f18, $f4, $f16
/* 0B94 */ add.s  $f6, $f8, $f18
/* 0B98 */ swc1   $f6, 0x14($s1)
/* 0B9C */ lw     $v1, 0x4C($s0)
/* 0BA0 */ andi   $t7, $v1, 0x80
.LBA4:
/* 0BA4 */ beqz   $t7, .LBC4
/* 0BA8 */ lwc1   $f10, 0x6C($sp)
/* 0BAC */ lwc1   $f4, 0x44($s0)
/* 0BB0 */ lwc1   $f8, 0x10($s1)
/* 0BB4 */ mul.s  $f16, $f10, $f4
/* 0BB8 */ add.s  $f18, $f8, $f16
/* 0BBC */ swc1   $f18, 0x10($s1)
/* 0BC0 */ lw     $v1, 0x4C($s0)
.LBC4:
/* 0BC4 */ andi   $t0, $v1, 0x20
/* 0BC8 */ beqz   $t0, .LC1C
/* 0BCC */ lwc1   $f10, 0x68($sp)
/* 0BD0 */ lwc1   $f6, 0x34($s0)
/* 0BD4 */ lwc1   $f8, 0x3C($s0)
/* 0BD8 */ lwc1   $f18, 0xC($s1)
/* 0BDC */ mul.s  $f4, $f6, $f10
/* 0BE0 */ nop
/* 0BE4 */ mul.s  $f16, $f4, $f8
/* 0BE8 */ add.s  $f6, $f18, $f16
/* 0BEC */ swc1   $f6, 0xC($s1)
/* 0BF0 */ lwc1   $f4, 0x68($sp)
/* 0BF4 */ lwc1   $f10, 0x30($s0)
/* 0BF8 */ lwc1   $f16, 0x3C($s0)
/* 0BFC */ neg.s  $f8, $f4
/* 0C00 */ lwc1   $f4, 0x14($s1)
/* 0C04 */ mul.s  $f18, $f10, $f8
/* 0C08 */ nop
/* 0C0C */ mul.s  $f6, $f18, $f16
/* 0C10 */ add.s  $f10, $f4, $f6
/* 0C14 */ swc1   $f10, 0x14($s1)
/* 0C18 */ lw     $v1, 0x4C($s0)
.LC1C:
/* 0C1C */ andi   $t1, $v1, 0x100
/* 0C20 */ beqz   $t1, .LC5C
/* 0C24 */ lh     $t2, 0x76($sp)
/* 0C28 */ mtc1   $t2, $f8
/* 0C2C */ lh     $t3, 0x0($s1)
/* 0C30 */ lwc1   $f16, 0x48($s0)
/* 0C34 */ cvt.s.w $f18, $f8
/* 0C38 */ mtc1   $t3, $f6
/* 0C3C */ nop
/* 0C40 */ cvt.s.w $f10, $f6
/* 0C44 */ mul.s  $f4, $f18, $f16
/* 0C48 */ add.s  $f8, $f10, $f4
/* 0C4C */ trunc.w.s $f18, $f8
/* 0C50 */ mfc1   $t5, $f18
/* 0C54 */ nop
/* 0C58 */ sh     $t5, 0x0($s1)
.LC5C:
/* 0C5C */ lw     $a0, 0x28($s0)
/* 0C60 */ addiu  $t8, $zero, 0x1
/* 0C64 */ beql   $a0, $zero, .LC90
/* 0C68 */ sb     $zero, 0x33C($s0)
/* 0C6C */ sb     $t8, 0x33C($s0)
/* 0C70 */ lwc1   $f16, 0xC($a0)
/* 0C74 */ swc1   $f16, 0x340($s0)
/* 0C78 */ lwc1   $f6, 0x10($a0)
/* 0C7C */ swc1   $f6, 0x344($s0)
/* 0C80 */ lwc1   $f10, 0x14($a0)
/* 0C84 */ b      .LC90
/* 0C88 */ swc1   $f10, 0x348($s0)
/* 0C8C */ sb     $zero, 0x33C($s0)
.LC90:
/* 0C90 */ lw     $t9, GOT_objLookUpdate($gp)
/* 0C94 */ or     $a0, $s1, $zero
/* 0C98 */ addiu  $a2, $zero, 0x0
/* 0C9C */ jalr   $t9
/* 0CA0 */ sw     $a1, 0x3C($sp)
/* 0CA4 */ lw     $gp, 0x30($sp)
/* 0CA8 */ lw     $a1, 0x3C($sp)
/* 0CAC */ or     $a0, $s1, $zero
/* 0CB0 */ lw     $t9, GOT_objBlinkEyes($gp)
/* 0CB4 */ jalr   $t9
/* 0CB8 */ nop
/* 0CBC */ lw     $gp, 0x30($sp)
/* 0CC0 */ or     $a0, $s1, $zero
/* 0CC4 */ addiu  $a1, $s0, 0x360
/* 0CC8 */ lw     $t9, GOT_objUpdateJawSound($gp)
/* 0CCC */ jalr   $t9
/* 0CD0 */ nop
/* 0CD4 */ lw     $gp, 0x30($sp)
/* 0CD8 */ or     $a0, $s1, $zero
/* 0CDC */ lw     $t9, GOT_page1($gp)
/* 0CE0 */ addiu  $t9, $t9, %lo(Tricky_rememberTarget)
/* 0CE4 */ jalr   $t9
/* 0CE8 */ nop
/* 0CEC */ lw     $gp, 0x30($sp)
/* 0CF0 */ or     $a0, $s1, $zero
/* 0CF4 */ lw     $t9, GOT_page1($gp)
/* 0CF8 */ addiu  $t9, $t9, %lo(Tricky_updateCollision)
/* 0CFC */ jalr   $t9
/* 0D00 */ nop
/* 0D04 */ lw     $gp, 0x30($sp)
/* 0D08 */ lw     $ra, 0x34($sp)
/* 0D0C */ lw     $s0, 0x28($sp)
/* 0D10 */ lw     $s1, 0x2C($sp)
/* 0D14 */ jr     $ra
/* 0D18 */ addiu  $sp, $sp, 0x98

# export 2
glabel Tricky_update
/* 0D1C */ sw     $a0, 0x0($sp)
/* 0D20 */ jr     $ra
/* 0D24 */ nop

# export 3
glabel Tricky_print
/* 0D28 */ lui    $gp, 0x0
/* 0D2C */ ori    $gp, $gp, 0x0
/* 0D30 */ nop
/* 0D34 */ addiu  $sp, $sp, -0x28
/* 0D38 */ sw     $ra, 0x24($sp)
/* 0D3C */ sw     $gp, 0x20($sp)
/* 0D40 */ sw     $s0, 0x1C($sp)
/* 0D44 */ sw     $a1, 0x2C($sp)
/* 0D48 */ sw     $a2, 0x30($sp)
/* 0D4C */ sw     $a3, 0x34($sp)
/* 0D50 */ lb     $t6, 0x3F($sp)
/* 0D54 */ lw     $a1, 0x2C($sp)
/* 0D58 */ lw     $a2, 0x30($sp)
/* 0D5C */ beqz   $t6, .LF0C
/* 0D60 */ lw     $a3, 0x34($sp)
/* 0D64 */ lw     $t9, GOT_objDrawModel($gp)
/* 0D68 */ lui    $at, 0x3F80
/* 0D6C */ mtc1   $at, $f4
/* 0D70 */ lw     $t7, 0x38($sp)
/* 0D74 */ lw     $s0, 0xB8($a0)
/* 0D78 */ sw     $a0, 0x28($sp)
/* 0D7C */ swc1   $f4, 0x14($sp)
/* 0D80 */ jalr   $t9
/* 0D84 */ sw     $t7, 0x10($sp)
/* 0D88 */ lw     $gp, 0x20($sp)
/* 0D8C */ lw     $a0, 0x28($sp)
/* 0D90 */ lw     $t9, GOT_text($gp)
/* 0D94 */ addiu  $t9, $t9, %lo(Tricky_storeJointPositions)
/* 0D98 */ jalr   $t9
/* 0D9C */ nop
/* 0DA0 */ lw     $t8, 0x4C($s0)
/* 0DA4 */ lw     $gp, 0x20($sp)
/* 0DA8 */ andi   $t9, $t8, 0x10
/* 0DAC */ beqz   $t9, .LEF0
/* 0DB0 */ nop
/* 0DB4 */ lbu    $v1, 0x18($s0)
/* 0DB8 */ addiu  $a0, $zero, 0x2
/* 0DBC */ addiu  $at, $zero, 0x3
/* 0DC0 */ beq    $v1, $a0, .LDE0
/* 0DC4 */ or     $v0, $v1, $zero
/* 0DC8 */ beq    $v1, $at, .LE00
/* 0DCC */ addiu  $at, $zero, 0x8
/* 0DD0 */ beql   $v0, $at, .LE34
/* 0DD4 */ lbu    $v0, 0x1A($s0)
/* 0DD8 */ b      .LE7C
/* 0DDC */ addiu  $at, $zero, 0xE
.LDE0:
/* 0DE0 */ lw     $t9, GOT_text($gp)
/* 0DE4 */ lw     $a0, 0x28($sp)
/* 0DE8 */ addiu  $t9, $t9, %lo(Tricky_emitDigParticles)
/* 0DEC */ jalr   $t9
/* 0DF0 */ nop
/* 0DF4 */ lw     $gp, 0x20($sp)
/* 0DF8 */ b      .LE78
/* 0DFC */ lbu    $v1, 0x18($s0)
.LE00:
/* 0E00 */ lbu    $t0, 0x1A($s0)
/* 0E04 */ addiu  $at, $zero, 0x4
/* 0E08 */ bnel   $t0, $at, .LE7C
/* 0E0C */ addiu  $at, $zero, 0xE
/* 0E10 */ lw     $t9, GOT_text($gp)
/* 0E14 */ lw     $a0, 0x28($sp)
/* 0E18 */ addiu  $t9, $t9, %lo(Tricky_emitDigParticles)
/* 0E1C */ jalr   $t9
/* 0E20 */ nop
/* 0E24 */ lw     $gp, 0x20($sp)
/* 0E28 */ b      .LE78
/* 0E2C */ lbu    $v1, 0x18($s0)
/* 0E30 */ lbu    $v0, 0x1A($s0)
.LE34:
/* 0E34 */ addiu  $at, $zero, 0x3
/* 0E38 */ lw     $a1, 0x2C($sp)
/* 0E3C */ beq    $v0, $at, .LE4C
/* 0E40 */ lw     $a2, 0x30($sp)
/* 0E44 */ bne    $a0, $v0, .LE74
/* 0E48 */ addiu  $at, $zero, 0x4
.LE4C:
/* 0E4C */ lw     $t9, GOT_text($gp)
/* 0E50 */ lw     $t1, 0x38($sp)
/* 0E54 */ lw     $a0, 0x28($sp)
/* 0E58 */ addiu  $t9, $t9, %lo(Tricky_drawWarpTube)
/* 0E5C */ lw     $a3, 0x34($sp)
/* 0E60 */ jalr   $t9
/* 0E64 */ sw     $t1, 0x10($sp)
/* 0E68 */ lw     $gp, 0x20($sp)
/* 0E6C */ b      .LE78
/* 0E70 */ lbu    $v1, 0x18($s0)
.LE74:
/* 0E74 */ beq    $v0, $at, .LF0C
.LE78:
/* 0E78 */ addiu  $at, $zero, 0xE
.LE7C:
/* 0E7C */ bne    $v1, $at, .LEF0
/* 0E80 */ nop
/* 0E84 */ lbu    $v0, 0x1A($s0)
/* 0E88 */ slti   $at, $v0, 0x3
/* 0E8C */ bnez   $at, .LEF0
/* 0E90 */ addiu  $at, $zero, 0x3
/* 0E94 */ beq    $v0, $at, .LEC0
/* 0E98 */ nop
/* 0E9C */ lwc1   $f6, 0x3B4($s0)
/* 0EA0 */ lw     $t2, 0x5E4($s0)
/* 0EA4 */ swc1   $f6, 0xC($t2)
/* 0EA8 */ lw     $t3, 0x5E4($s0)
/* 0EAC */ lwc1   $f8, 0x3B8($s0)
/* 0EB0 */ swc1   $f8, 0x10($t3)
/* 0EB4 */ lw     $t4, 0x5E4($s0)
/* 0EB8 */ lwc1   $f10, 0x3BC($s0)
/* 0EBC */ swc1   $f10, 0x14($t4)
.LEC0:
/* 0EC0 */ lw     $t9, GOT_objDrawModel($gp)
/* 0EC4 */ lui    $at, 0x3F80
/* 0EC8 */ mtc1   $at, $f16
/* 0ECC */ lw     $t5, 0x38($sp)
/* 0ED0 */ lw     $a0, 0x5E4($s0)
/* 0ED4 */ lw     $a1, 0x2C($sp)
/* 0ED8 */ lw     $a2, 0x30($sp)
/* 0EDC */ lw     $a3, 0x34($sp)
/* 0EE0 */ swc1   $f16, 0x14($sp)
/* 0EE4 */ jalr   $t9
/* 0EE8 */ sw     $t5, 0x10($sp)
/* 0EEC */ lw     $gp, 0x20($sp)
.LEF0:
/* 0EF0 */ lw     $t9, GOT_page1($gp)
/* 0EF4 */ lw     $a0, 0x28($sp)
/* 0EF8 */ or     $a1, $s0, $zero
/* 0EFC */ addiu  $t9, $t9, %lo(Tricky_drawFlame)
/* 0F00 */ jalr   $t9
/* 0F04 */ nop
/* 0F08 */ lw     $gp, 0x20($sp)
.LF0C:
/* 0F0C */ lw     $ra, 0x24($sp)
/* 0F10 */ lw     $s0, 0x1C($sp)
/* 0F14 */ addiu  $sp, $sp, 0x28
/* 0F18 */ jr     $ra
/* 0F1C */ nop

# export 4
glabel Tricky_free
/* 0F20 */ lui    $gp, 0x0
/* 0F24 */ ori    $gp, $gp, 0x0
/* 0F28 */ nop
/* 0F2C */ addiu  $sp, $sp, -0x28
/* 0F30 */ sw     $s1, 0x1C($sp)
/* 0F34 */ or     $s1, $a0, $zero
/* 0F38 */ sw     $ra, 0x24($sp)
/* 0F3C */ sw     $gp, 0x20($sp)
/* 0F40 */ sw     $s0, 0x18($sp)
/* 0F44 */ sw     $a1, 0x2C($sp)
/* 0F48 */ lw     $t9, GOT_func_800395D8($gp)
/* 0F4C */ lw     $s0, 0xB8($s1)
/* 0F50 */ jalr   $t9
/* 0F54 */ addiu  $a0, $s0, 0x4DC
/* 0F58 */ lw     $gp, 0x20($sp)
/* 0F5C */ addiu  $a0, $s0, 0x50C
/* 0F60 */ lw     $t9, GOT_func_800395D8($gp)
/* 0F64 */ jalr   $t9
/* 0F68 */ nop
/* 0F6C */ lw     $gp, 0x20($sp)
/* 0F70 */ addiu  $a0, $s0, 0x53C
/* 0F74 */ lw     $t9, GOT_func_800395D8($gp)
/* 0F78 */ jalr   $t9
/* 0F7C */ nop
/* 0F80 */ lw     $gp, 0x20($sp)
/* 0F84 */ addiu  $a0, $s0, 0x56C
/* 0F88 */ lw     $t9, GOT_func_800395D8($gp)
/* 0F8C */ jalr   $t9
/* 0F90 */ nop
/* 0F94 */ lw     $gp, 0x20($sp)
/* 0F98 */ addiu  $a0, $s0, 0x59C
/* 0F9C */ lw     $t9, GOT_func_800395D8($gp)
/* 0FA0 */ jalr   $t9
/* 0FA4 */ nop
/* 0FA8 */ lw     $gp, 0x20($sp)
/* 0FAC */ or     $a0, $s1, $zero
/* 0FB0 */ addiu  $a1, $zero, 0x1
/* 0FB4 */ lw     $t9, GOT_objRemoveFromGroup($gp)
/* 0FB8 */ jalr   $t9
/* 0FBC */ nop
/* 0FC0 */ lw     $gp, 0x20($sp)
/* 0FC4 */ or     $a0, $s1, $zero
/* 0FC8 */ lw     $t6, GOT_gDLL_expgfx($gp)
/* 0FCC */ lw     $t6, 0x0($t6)
/* 0FD0 */ lw     $t7, 0x0($t6)
/* 0FD4 */ lw     $t9, 0x14($t7)  # gDLL_expgfx[4]
/* 0FD8 */ jalr   $t9
/* 0FDC */ nop
/* 0FE0 */ lw     $gp, 0x20($sp)
/* 0FE4 */ or     $a0, $s1, $zero
/* 0FE8 */ lw     $t8, GOT_gDLL_modgfx($gp)
/* 0FEC */ lw     $t8, 0x0($t8)
/* 0FF0 */ lw     $t0, 0x0($t8)
/* 0FF4 */ lw     $t9, 0x14($t0)  # gDLL_modgfx[4]
/* 0FF8 */ jalr   $t9
/* 0FFC */ nop
/* 1000 */ lw     $t1, 0x2C($sp)
/* 1004 */ lw     $gp, 0x20($sp)
/* 1008 */ bnel   $t1, $zero, .L1030
/* 100C */ lw     $ra, 0x24($sp)
/* 1010 */ lw     $t9, GOT_page1($gp)
/* 1014 */ or     $a0, $s1, $zero
/* 1018 */ or     $a1, $s0, $zero
/* 101C */ addiu  $t9, $t9, %lo(Tricky_endFlame)
/* 1020 */ jalr   $t9
/* 1024 */ nop
/* 1028 */ lw     $gp, 0x20($sp)
/* 102C */ lw     $ra, 0x24($sp)
.L1030:
/* 1030 */ lw     $s0, 0x18($sp)
/* 1034 */ lw     $s1, 0x1C($sp)
/* 1038 */ jr     $ra
/* 103C */ addiu  $sp, $sp, 0x28

# export 5
glabel Tricky_getModelFlags
/* 1040 */ sw     $a0, 0x0($sp)
/* 1044 */ or     $v0, $zero, $zero
/* 1048 */ jr     $ra
/* 104C */ nop

# export 6
glabel Tricky_getStateSize
/* 1050 */ sw     $a0, 0x0($sp)
/* 1054 */ sw     $a1, 0x4($sp)
/* 1058 */ addiu  $v0, $zero, 0x610
/* 105C */ jr     $ra
/* 1060 */ nop

# returns 0
# export 7
glabel Tricky_returnZeroExport7
/* 1064 */ sw     $a0, 0x0($sp)
/* 1068 */ or     $v0, $zero, $zero
/* 106C */ jr     $ra
/* 1070 */ nop

# empty
# export 8
glabel Tricky_emptyExport8
/* 1074 */ sw     $a0, 0x0($sp)
/* 1078 */ sw     $a1, 0x4($sp)
/* 107C */ sw     $a2, 0x8($sp)
/* 1080 */ sw     $a3, 0xC($sp)
/* 1084 */ jr     $ra
/* 1088 */ nop

# empty
# export 9
glabel Tricky_emptyExport9
/* 108C */ sw     $a0, 0x0($sp)
/* 1090 */ sw     $a1, 0x4($sp)
/* 1094 */ jr     $ra
/* 1098 */ nop

# empty
# export 10
glabel Tricky_emptyExport10
/* 109C */ sw     $a0, 0x0($sp)
/* 10A0 */ sw     $a1, 0x4($sp)
/* 10A4 */ sw     $a2, 0x8($sp)
/* 10A8 */ sw     $a3, 0xC($sp)
/* 10AC */ jr     $ra
/* 10B0 */ nop

# export: walking speed; read by expgfxUpdate
# export 11
glabel Tricky_getSpeed
/* 10B4 */ lw     $v0, 0xB8($a0)
/* 10B8 */ lwc1   $f0, 0x20($v0)
/* 10BC */ jr     $ra
/* 10C0 */ nop

# returns 0
# export 12
glabel Tricky_returnZeroExport12
/* 10C4 */ sw     $a0, 0x0($sp)
/* 10C8 */ or     $v0, $zero, $zero
/* 10CC */ jr     $ra
/* 10D0 */ nop

# export: bits of the commands possible now, by game bits and offers of objects; -1 without Tricky
# export 13
glabel Tricky_getCommands
/* 10D4 */ lui    $gp, 0x0
/* 10D8 */ ori    $gp, $gp, 0x0
/* 10DC */ nop
/* 10E0 */ addiu  $sp, $sp, -0x28
/* 10E4 */ sw     $ra, 0x1C($sp)
/* 10E8 */ sw     $gp, 0x18($sp)
/* 10EC */ or     $a1, $a0, $zero
/* 10F0 */ lw     $t9, GOT_bitTableGet($gp)
/* 10F4 */ lw     $t6, 0xB8($a1)
/* 10F8 */ addiu  $a0, $zero, 0x4E4
/* 10FC */ jalr   $t9
/* 1100 */ sw     $t6, 0x24($sp)
/* 1104 */ beqz   $v0, .L121C
/* 1108 */ lw     $gp, 0x18($sp)
/* 110C */ lw     $a1, 0x24($sp)
/* 1110 */ addiu  $at, $zero, 0xB
/* 1114 */ lbu    $v1, 0x1B($a1)
/* 1118 */ lbu    $v0, 0x18($a1)
/* 111C */ ori    $t7, $v1, 0x1
/* 1120 */ beq    $v0, $at, .L1158
/* 1124 */ or     $v1, $t7, $zero
/* 1128 */ addiu  $at, $zero, 0x10
/* 112C */ bnel   $v0, $at, .L1144
/* 1130 */ addiu  $at, $zero, 0x11
/* 1134 */ lbu    $t8, 0x1A($a1)
/* 1138 */ addiu  $at, $zero, 0x1
/* 113C */ beq    $t8, $at, .L1158
/* 1140 */ addiu  $at, $zero, 0x11
.L1144:
/* 1144 */ bne    $v0, $at, .L1160
/* 1148 */ nop
/* 114C */ lbu    $t9, 0x1A($a1)
/* 1150 */ addiu  $at, $zero, 0x1
/* 1154 */ bne    $t9, $at, .L1160
.L1158:
/* 1158 */ ori    $t0, $v1, 0x10
/* 115C */ or     $v1, $t0, $zero
.L1160:
/* 1160 */ lw     $t9, GOT_bitTableGet($gp)
/* 1164 */ addiu  $a0, $zero, 0x3F8
/* 1168 */ sw     $v1, 0x20($sp)
/* 116C */ jalr   $t9
/* 1170 */ nop
/* 1174 */ lw     $gp, 0x18($sp)
/* 1178 */ beqz   $v0, .L1188
/* 117C */ lw     $v1, 0x20($sp)
/* 1180 */ ori    $t1, $v1, 0x20
/* 1184 */ or     $v1, $t1, $zero
.L1188:
/* 1188 */ lw     $t9, GOT_bitTableGet($gp)
/* 118C */ addiu  $a0, $zero, 0xDD
/* 1190 */ sw     $v1, 0x20($sp)
/* 1194 */ jalr   $t9
/* 1198 */ nop
/* 119C */ lw     $gp, 0x18($sp)
/* 11A0 */ bnez   $v0, .L11B4
/* 11A4 */ lw     $v1, 0x20($sp)
/* 11A8 */ addiu  $at, $zero, -0x9
/* 11AC */ and    $t2, $v1, $at
/* 11B0 */ or     $v1, $t2, $zero
.L11B4:
/* 11B4 */ lw     $t9, GOT_bitTableGet($gp)
/* 11B8 */ addiu  $a0, $zero, 0x9E
/* 11BC */ sw     $v1, 0x20($sp)
/* 11C0 */ jalr   $t9
/* 11C4 */ nop
/* 11C8 */ lw     $gp, 0x18($sp)
/* 11CC */ bnez   $v0, .L11E0
/* 11D0 */ lw     $v1, 0x20($sp)
/* 11D4 */ addiu  $at, $zero, -0x5
/* 11D8 */ and    $t3, $v1, $at
/* 11DC */ or     $v1, $t3, $zero
.L11E0:
/* 11E0 */ lw     $t9, GOT_bitTableGet($gp)
/* 11E4 */ addiu  $a0, $zero, 0x245
/* 11E8 */ sw     $v1, 0x20($sp)
/* 11EC */ jalr   $t9
/* 11F0 */ nop
/* 11F4 */ lw     $gp, 0x18($sp)
/* 11F8 */ bnez   $v0, .L120C
/* 11FC */ lw     $v1, 0x20($sp)
/* 1200 */ addiu  $at, $zero, -0x11
/* 1204 */ and    $t4, $v1, $at
/* 1208 */ or     $v1, $t4, $zero
.L120C:
/* 120C */ lw     $t5, 0x24($sp)
/* 1210 */ or     $v0, $v1, $zero
/* 1214 */ b      .L1220
/* 1218 */ sb     $zero, 0x1B($t5)
.L121C:
/* 121C */ addiu  $v0, $zero, -0x1
.L1220:
/* 1220 */ lw     $ra, 0x1C($sp)
/* 1224 */ addiu  $sp, $sp, 0x28
/* 1228 */ jr     $ra
/* 122C */ nop

# export: number of the command he carries out, shown by the HUD
# export 26
glabel Tricky_getCommand
/* 1230 */ lw     $v1, 0xB8($a0)
/* 1234 */ addiu  $v0, $zero, 0x1
/* 1238 */ lbu    $t6, 0x1D($v1)
/* 123C */ sw     $t6, 0x0($a1)
/* 1240 */ jr     $ra
/* 1244 */ nop

# export: an object near the hero makes command 0-5 possible for this frame
# export 14
glabel Tricky_offerCommand
/* 1248 */ slti   $at, $a1, 0x6
/* 124C */ beqz   $at, .L1268
/* 1250 */ lw     $v0, 0xB8($a0)
/* 1254 */ lbu    $t6, 0x1B($v0)
/* 1258 */ addiu  $t7, $zero, 0x1
/* 125C */ sllv   $t8, $t7, $a1
/* 1260 */ or     $t9, $t6, $t8
/* 1264 */ sb     $t9, 0x1B($v0)
.L1268:
/* 1268 */ jr     $ra
/* 126C */ nop

# export: byte 0 of the helper record: food, 2 more per meal, used up by digging
# export 15
glabel Tricky_getFood
/* 1270 */ lw     $v1, 0xB8($a0)
/* 1274 */ lw     $t6, 0x4($v1)
/* 1278 */ lbu    $v0, 0x0($t6)
/* 127C */ jr     $ra
/* 1280 */ nop

# export: byte 1 of the helper record, one less for each flame
# export 16
glabel Tricky_getFlameEnergy
/* 1284 */ lw     $v1, 0xB8($a0)
/* 1288 */ lw     $t6, 0x4($v1)
/* 128C */ lbu    $v0, 0x1($t6)
/* 1290 */ jr     $ra
/* 1294 */ nop

# export: sum of the first two bytes of the helper record
# export 17
glabel Tricky_getFoodAndFlameEnergy
/* 1298 */ lw     $v1, 0xB8($a0)
/* 129C */ lw     $a1, 0x4($v1)
/* 12A0 */ lbu    $t6, 0x0($a1)
/* 12A4 */ lbu    $t7, 0x1($a1)
/* 12A8 */ addu   $v0, $t6, $t7
/* 12AC */ jr     $ra
/* 12B0 */ nop

# export: sets byte 1 of the helper record
# export 18
glabel Tricky_setFlameEnergy
/* 12B4 */ lw     $v0, 0xB8($a0)
/* 12B8 */ lw     $t6, 0x4($v0)
/* 12BC */ sb     $a1, 0x1($t6)
/* 12C0 */ jr     $ra
/* 12C4 */ nop

# returns 1
# export 19
glabel Tricky_returnOneExport19
/* 12C8 */ sw     $a0, 0x0($sp)
/* 12CC */ addiu  $v0, $zero, 0x1
/* 12D0 */ jr     $ra
/* 12D4 */ nop

# empty
# export 20
glabel Tricky_emptyExport20
/* 12D8 */ sw     $a0, 0x0($sp)
/* 12DC */ sw     $a1, 0x4($sp)
/* 12E0 */ sw     $a2, 0x8($sp)
/* 12E4 */ sw     $a3, 0xC($sp)
/* 12E8 */ jr     $ra
/* 12EC */ nop

# export: starts distracting the given object, or ends it; used by enemies and cannons
# export 21
glabel Tricky_setDistract
/* 12F0 */ lui    $gp, 0x0
/* 12F4 */ ori    $gp, $gp, 0x0
/* 12F8 */ nop
/* 12FC */ addiu  $sp, $sp, -0x20
/* 1300 */ sw     $ra, 0x1C($sp)
/* 1304 */ sw     $gp, 0x18($sp)
/* 1308 */ beqz   $a1, .L133C
/* 130C */ lw     $a3, 0xB8($a0)
/* 1310 */ lw     $t6, 0x4C($a3)
/* 1314 */ andi   $t7, $t6, 0x10
/* 1318 */ bnel   $t7, $zero, .L138C
/* 131C */ lw     $ra, 0x1C($sp)
/* 1320 */ lw     $t9, GOT_text($gp)
/* 1324 */ or     $a1, $a2, $zero
/* 1328 */ addiu  $t9, $t9, %lo(Tricky_startDistract)
/* 132C */ jalr   $t9
/* 1330 */ nop
/* 1334 */ b      .L1388
/* 1338 */ lw     $gp, 0x18($sp)
.L133C:
/* 133C */ lbu    $v0, 0x18($a3)
/* 1340 */ slti   $at, $v0, 0x5
/* 1344 */ bnez   $at, .L1388
/* 1348 */ slti   $at, $v0, 0x8
/* 134C */ beql   $at, $zero, .L138C
/* 1350 */ lw     $ra, 0x1C($sp)
/* 1354 */ lw     $t8, 0x4C($a3)
/* 1358 */ addiu  $t0, $zero, 0x1
/* 135C */ andi   $t9, $t8, 0x10
/* 1360 */ beqz   $t9, .L1370
/* 1364 */ nop
/* 1368 */ b      .L1388
/* 136C */ sh     $t0, 0x5E4($a3)
.L1370:
/* 1370 */ lw     $t9, GOT_page1($gp)
/* 1374 */ or     $a0, $a3, $zero
/* 1378 */ addiu  $t9, $t9, %lo(Tricky_resetToFollow)
/* 137C */ jalr   $t9
/* 1380 */ nop
/* 1384 */ lw     $gp, 0x18($sp)
.L1388:
/* 1388 */ lw     $ra, 0x1C($sp)
.L138C:
/* 138C */ addiu  $sp, $sp, 0x20
/* 1390 */ jr     $ra
/* 1394 */ nop

# export: goes to an object and waits there (state 13)
# export 22
glabel Tricky_waitAtObject
/* 1398 */ lui    $gp, 0x0
/* 139C */ ori    $gp, $gp, 0x0
/* 13A0 */ nop
/* 13A4 */ addiu  $sp, $sp, -0x28
/* 13A8 */ sw     $ra, 0x1C($sp)
/* 13AC */ sw     $gp, 0x18($sp)
/* 13B0 */ or     $a3, $a1, $zero
/* 13B4 */ lw     $a2, 0xB8($a0)
/* 13B8 */ lw     $t6, 0x4C($a2)
/* 13BC */ or     $a0, $a2, $zero
/* 13C0 */ andi   $t7, $t6, 0x10
/* 13C4 */ bnel   $t7, $zero, .L13FC
/* 13C8 */ lw     $ra, 0x1C($sp)
/* 13CC */ lw     $t9, GOT_page1($gp)
/* 13D0 */ sw     $a3, 0x28($a2)
/* 13D4 */ sw     $a2, 0x24($sp)
/* 13D8 */ addiu  $t9, $t9, %lo(Tricky_setTargetPlace)
/* 13DC */ jalr   $t9
/* 13E0 */ addiu  $a1, $a3, 0x18
/* 13E4 */ lw     $a2, 0x24($sp)
/* 13E8 */ lw     $gp, 0x18($sp)
/* 13EC */ addiu  $t8, $zero, 0xD
/* 13F0 */ sb     $zero, 0x1A($a2)
/* 13F4 */ sb     $t8, 0x18($a2)
/* 13F8 */ lw     $ra, 0x1C($sp)
.L13FC:
/* 13FC */ addiu  $sp, $sp, 0x28
/* 1400 */ jr     $ra
/* 1404 */ nop

# looks for a route point of kind 3 near the object and picks state 5, 6 or 7 by it
glabel Tricky_startDistract
/* 1408 */ lui    $gp, 0x0
/* 140C */ ori    $gp, $gp, 0x0
/* 1410 */ nop
/* 1414 */ addiu  $sp, $sp, -0x28
/* 1418 */ sw     $ra, 0x1C($sp)
/* 141C */ sw     $gp, 0x18($sp)
/* 1420 */ sw     $a0, 0x28($sp)
/* 1424 */ sw     $a1, 0x2C($sp)
/* 1428 */ lw     $t6, 0x28($sp)
/* 142C */ lw     $t7, GOT_gDLL_walkgroups($gp)
/* 1430 */ lw     $a0, 0x2C($sp)
/* 1434 */ lw     $a3, 0xB8($t6)
/* 1438 */ lw     $t7, 0x0($t7)
/* 143C */ addiu  $a1, $zero, -0x1
/* 1440 */ sw     $a3, 0x24($sp)
/* 1444 */ lw     $t8, 0x0($t7)
/* 1448 */ addiu  $a2, $zero, 0x3
/* 144C */ addiu  $a0, $a0, 0xC
/* 1450 */ lw     $t9, 0x18($t8)  # gDLL_walkgroups[5]
/* 1454 */ jalr   $t9
/* 1458 */ nop
/* 145C */ lw     $a3, 0x24($sp)
/* 1460 */ lw     $gp, 0x18($sp)
/* 1464 */ beqz   $v0, .L14D8
/* 1468 */ sw     $v0, 0x5E8($a3)
/* 146C */ sh     $zero, 0x5E4($a3)
/* 1470 */ lbu    $t0, 0x3($v0)
/* 1474 */ addiu  $t4, $zero, 0x5
/* 1478 */ or     $a0, $a3, $zero
/* 147C */ beql   $t0, $zero, .L14AC
/* 1480 */ sb     $t4, 0x18($a3)
/* 1484 */ lw     $t1, 0x1C($v0)
/* 1488 */ addiu  $at, $zero, -0x1
/* 148C */ addiu  $t2, $zero, 0x6
/* 1490 */ bne    $t1, $at, .L14A0
/* 1494 */ addiu  $t3, $zero, 0x7
/* 1498 */ b      .L14AC
/* 149C */ sb     $t2, 0x18($a3)
.L14A0:
/* 14A0 */ b      .L14AC
/* 14A4 */ sb     $t3, 0x18($a3)
/* 14A8 */ sb     $t4, 0x18($a3)
.L14AC:
/* 14AC */ lw     $t5, 0x2C($sp)
/* 14B0 */ lw     $t9, GOT_page1($gp)
/* 14B4 */ lw     $a1, 0x5E8($a3)
/* 14B8 */ sw     $t5, 0x28($a3)
/* 14BC */ addiu  $t9, $t9, %lo(Tricky_setTargetPlace)
/* 14C0 */ sw     $a3, 0x24($sp)
/* 14C4 */ jalr   $t9
/* 14C8 */ addiu  $a1, $a1, 0x8
/* 14CC */ lw     $a3, 0x24($sp)
/* 14D0 */ lw     $gp, 0x18($sp)
/* 14D4 */ sb     $zero, 0x1A($a3)
.L14D8:
/* 14D8 */ lw     $ra, 0x1C($sp)
/* 14DC */ addiu  $sp, $sp, 0x28
/* 14E0 */ jr     $ra
/* 14E4 */ nop

# export: true when he has reached the place in the states 5 to 7
# export 24
glabel Tricky_isDistracting
/* 14E8 */ lw     $v0, 0xB8($a0)
/* 14EC */ addiu  $at, $zero, 0x5
/* 14F0 */ lbu    $v1, 0x18($v0)
/* 14F4 */ beq    $v1, $at, .L1514
/* 14F8 */ addiu  $at, $zero, 0x6
/* 14FC */ beq    $v1, $at, .L1514
/* 1500 */ addiu  $at, $zero, 0x7
/* 1504 */ beql   $v1, $at, .L1530
/* 1508 */ lw     $t8, 0x4C($v0)
/* 150C */ b      .L1548
/* 1510 */ or     $v0, $zero, $zero
.L1514:
/* 1514 */ lw     $t6, 0x4C($v0)
/* 1518 */ andi   $t7, $t6, 0x200
/* 151C */ beql   $t7, $zero, .L1548
/* 1520 */ or     $v0, $zero, $zero
/* 1524 */ jr     $ra
/* 1528 */ addiu  $v0, $zero, 0x1
/* 152C */ lw     $t8, 0x4C($v0)
.L1530:
/* 1530 */ andi   $t9, $t8, 0x10
/* 1534 */ beql   $t9, $zero, .L1548
/* 1538 */ or     $v0, $zero, $zero
/* 153C */ jr     $ra
/* 1540 */ addiu  $v0, $zero, 0x1
/* 1544 */ or     $v0, $zero, $zero
.L1548:
/* 1548 */ jr     $ra
/* 154C */ nop

# export: true in state 11; used by TrickyGuard
# export 25
glabel Tricky_isGuarding
/* 1550 */ lw     $v0, 0xB8($a0)
/* 1554 */ addiu  $at, $zero, 0xB
/* 1558 */ lbu    $t6, 0x18($v0)
/* 155C */ or     $v0, $zero, $zero
/* 1560 */ bne    $t6, $at, .L1570
/* 1564 */ nop
/* 1568 */ jr     $ra
/* 156C */ addiu  $v0, $zero, 0x1
.L1570:
/* 1570 */ jr     $ra
/* 1574 */ nop

# export: ends the command and returns to the hero
# export 23
glabel Tricky_callBack
/* 1578 */ lui    $gp, 0x0
/* 157C */ ori    $gp, $gp, 0x0
/* 1580 */ nop
/* 1584 */ addiu  $sp, $sp, -0x28
/* 1588 */ sw     $ra, 0x1C($sp)
/* 158C */ sw     $gp, 0x18($sp)
/* 1590 */ lw     $a1, 0xB8($a0)
/* 1594 */ lw     $t6, 0x4C($a1)
/* 1598 */ andi   $t7, $t6, 0x10
/* 159C */ bnel   $t7, $zero, .L15D8
/* 15A0 */ lbu    $v0, 0x18($a1)
/* 15A4 */ lw     $t9, GOT_page1($gp)
/* 15A8 */ or     $a0, $a1, $zero
/* 15AC */ sw     $a1, 0x24($sp)
/* 15B0 */ addiu  $t9, $t9, %lo(Tricky_resetToFollow)
/* 15B4 */ jalr   $t9
/* 15B8 */ nop
/* 15BC */ lui    $at, 0x4416
/* 15C0 */ lw     $a1, 0x24($sp)
/* 15C4 */ mtc1   $at, $f4
/* 15C8 */ lw     $gp, 0x18($sp)
/* 15CC */ b      .L1614
/* 15D0 */ swc1   $f4, 0x5F4($a1)
/* 15D4 */ lbu    $v0, 0x18($a1)
.L15D8:
/* 15D8 */ slti   $at, $v0, 0x5
/* 15DC */ bnez   $at, .L1614
/* 15E0 */ slti   $at, $v0, 0x8
/* 15E4 */ beql   $at, $zero, .L1618
/* 15E8 */ lw     $ra, 0x1C($sp)
/* 15EC */ lw     $t9, GOT_bitTableGet($gp)
/* 15F0 */ addiu  $a0, $zero, 0x4E4
/* 15F4 */ sw     $a1, 0x24($sp)
/* 15F8 */ jalr   $t9
/* 15FC */ nop
/* 1600 */ lw     $gp, 0x18($sp)
/* 1604 */ beqz   $v0, .L1614
/* 1608 */ lw     $a1, 0x24($sp)
/* 160C */ addiu  $t8, $zero, 0x1
/* 1610 */ sh     $t8, 0x5E4($a1)
.L1614:
/* 1614 */ lw     $ra, 0x1C($sp)
.L1618:
/* 1618 */ addiu  $sp, $sp, 0x28
/* 161C */ jr     $ra
/* 1620 */ nop

# runs while animseq controls him: flame on and off, call button ends states 5 and 6
glabel Tricky_seqCallback
/* 1624 */ lui    $gp, 0x0
/* 1628 */ ori    $gp, $gp, 0x0
/* 162C */ nop
/* 1630 */ addiu  $sp, $sp, -0x40
/* 1634 */ sw     $s3, 0x34($sp)
/* 1638 */ sw     $s2, 0x30($sp)
/* 163C */ or     $s2, $a2, $zero
/* 1640 */ or     $s3, $a0, $zero
/* 1644 */ sw     $ra, 0x3C($sp)
/* 1648 */ sw     $gp, 0x38($sp)
/* 164C */ sw     $s1, 0x2C($sp)
/* 1650 */ sw     $s0, 0x28($sp)
/* 1654 */ sw     $a1, 0x44($sp)
/* 1658 */ sw     $a3, 0x4C($sp)
/* 165C */ lw     $s1, 0xB8($s3)
/* 1660 */ lw     $a1, 0x4C($s1)
/* 1664 */ andi   $t6, $a1, 0x200
/* 1668 */ bnez   $t6, .L16B8
/* 166C */ andi   $t7, $a1, 0x800
/* 1670 */ beql   $t7, $zero, .L169C
/* 1674 */ ori    $t8, $a1, 0x200
/* 1678 */ lw     $t9, GOT_page1($gp)
/* 167C */ or     $a0, $s3, $zero
/* 1680 */ or     $a1, $s1, $zero
/* 1684 */ addiu  $t9, $t9, %lo(Tricky_endFlame)
/* 1688 */ jalr   $t9
/* 168C */ nop
/* 1690 */ lw     $gp, 0x38($sp)
/* 1694 */ lw     $a1, 0x4C($s1)
/* 1698 */ ori    $t8, $a1, 0x200
.L169C:
/* 169C */ sw     $t8, 0x4C($s1)
/* 16A0 */ lh     $t9, 0x7A($s2)
/* 16A4 */ ori    $t2, $t8, 0x4000
/* 16A8 */ andi   $t0, $t9, 0x3
/* 16AC */ bnel   $t0, $zero, .L16BC
/* 16B0 */ lw     $t3, 0x4C($s1)
/* 16B4 */ sw     $t2, 0x4C($s1)
.L16B8:
/* 16B8 */ lw     $t3, 0x4C($s1)
.L16BC:
/* 16BC */ andi   $t4, $t3, 0x4000
/* 16C0 */ beql   $t4, $zero, .L1748
/* 16C4 */ lbu    $v1, 0x98($s2)
/* 16C8 */ lbu    $v0, 0x18($s1)
/* 16CC */ addiu  $at, $zero, 0x5
/* 16D0 */ beq    $v0, $at, .L16E0
/* 16D4 */ addiu  $at, $zero, 0x6
/* 16D8 */ bnel   $v0, $at, .L1748
/* 16DC */ lbu    $v1, 0x98($s2)
.L16E0:
/* 16E0 */ lw     $t5, GOT_gDLL_hud($gp)
/* 16E4 */ or     $a0, $zero, $zero
/* 16E8 */ lw     $t5, 0x0($t5)
/* 16EC */ lw     $t6, 0x0($t5)
/* 16F0 */ lw     $t9, 0x20($t6)  # gDLL_hud[7]
/* 16F4 */ jalr   $t9
/* 16F8 */ nop
/* 16FC */ beqz   $v0, .L170C
/* 1700 */ lw     $gp, 0x38($sp)
/* 1704 */ addiu  $t7, $zero, 0x1
/* 1708 */ sh     $t7, 0x5E4($s1)
.L170C:
/* 170C */ lh     $t8, 0x5E4($s1)
/* 1710 */ beql   $t8, $zero, .L1748
/* 1714 */ lbu    $v1, 0x98($s2)
/* 1718 */ lh     $t0, 0xA0($s3)
/* 171C */ bnel   $t0, $zero, .L1748
/* 1720 */ lbu    $v1, 0x98($s2)
/* 1724 */ lw     $t1, GOT_gDLL_animseq($gp)
/* 1728 */ lb     $a0, 0x63($s2)
/* 172C */ lw     $t1, 0x0($t1)
/* 1730 */ lw     $t2, 0x0($t1)
/* 1734 */ lw     $t9, 0x4C($t2)  # gDLL_animseq[18]
/* 1738 */ jalr   $t9
/* 173C */ nop
/* 1740 */ lw     $gp, 0x38($sp)
/* 1744 */ lbu    $v1, 0x98($s2)
.L1748:
/* 1748 */ lw     $a1, 0x4C($s1)
/* 174C */ or     $s0, $s2, $zero
/* 1750 */ blezl  $v1, .L17D4
/* 1754 */ andi   $t5, $a1, 0x1
/* 1758 */ lbu    $t3, 0x8E($s0)
.L175C:
/* 175C */ addiu  $at, $zero, 0x1
/* 1760 */ andi   $t4, $a1, 0x800
/* 1764 */ bne    $t3, $at, .L17C0
/* 1768 */ addu   $v0, $v1, $s2
/* 176C */ beqz   $t4, .L1794
/* 1770 */ nop
/* 1774 */ lw     $t9, GOT_page1($gp)
/* 1778 */ or     $a0, $s3, $zero
/* 177C */ or     $a1, $s1, $zero
/* 1780 */ addiu  $t9, $t9, %lo(Tricky_endFlame)
/* 1784 */ jalr   $t9
/* 1788 */ nop
/* 178C */ b      .L17B0
/* 1790 */ lw     $gp, 0x38($sp)
.L1794:
/* 1794 */ lw     $t9, GOT_page1($gp)
/* 1798 */ or     $a0, $s3, $zero
/* 179C */ or     $a1, $s1, $zero
/* 17A0 */ addiu  $t9, $t9, %lo(Tricky_startFlame)
/* 17A4 */ jalr   $t9
/* 17A8 */ nop
/* 17AC */ lw     $gp, 0x38($sp)
.L17B0:
/* 17B0 */ lbu    $v1, 0x98($s2)
/* 17B4 */ lw     $a1, 0x4C($s1)
/* 17B8 */ b      .L17C0
/* 17BC */ addu   $v0, $v1, $s2
.L17C0:
/* 17C0 */ addiu  $s0, $s0, 0x1
/* 17C4 */ sltu   $at, $s0, $v0
/* 17C8 */ bnel   $at, $zero, .L175C
/* 17CC */ lbu    $t3, 0x8E($s0)
/* 17D0 */ andi   $t5, $a1, 0x1
.L17D4:
/* 17D4 */ beqz   $t5, .L17E4
/* 17D8 */ addiu  $t6, $zero, 0x1
/* 17DC */ b      .L1820
/* 17E0 */ or     $v0, $zero, $zero
.L17E4:
/* 17E4 */ lw     $t8, GOT_gDLL_animseq($gp)
/* 17E8 */ addiu  $t7, $zero, 0x1
/* 17EC */ sw     $t7, 0x18($sp)
/* 17F0 */ lw     $t8, 0x0($t8)
/* 17F4 */ sw     $zero, 0x10($sp)
/* 17F8 */ sw     $t6, 0x14($sp)
/* 17FC */ lw     $t0, 0x0($t8)
/* 1800 */ or     $a0, $s3, $zero
/* 1804 */ or     $a1, $s2, $zero
/* 1808 */ lw     $t9, 0x78($t0)  # gDLL_animseq[29]
/* 180C */ addiu  $a2, $zero, 0x2
/* 1810 */ or     $a3, $zero, $zero
/* 1814 */ jalr   $t9
/* 1818 */ nop
/* 181C */ lw     $gp, 0x38($sp)
.L1820:
/* 1820 */ lw     $ra, 0x3C($sp)
/* 1824 */ lw     $s0, 0x28($sp)
/* 1828 */ lw     $s1, 0x2C($sp)
/* 182C */ lw     $s2, 0x30($sp)
/* 1830 */ lw     $s3, 0x34($sp)
/* 1834 */ jr     $ra
/* 1838 */ addiu  $sp, $sp, 0x40

# state 0: waits until he stands in a walk group, then follows
glabel Tricky_stateStart
/* 183C */ lui    $gp, 0x0
/* 1840 */ ori    $gp, $gp, 0x0
/* 1844 */ nop
/* 1848 */ addiu  $sp, $sp, -0x20
/* 184C */ sw     $ra, 0x1C($sp)
/* 1850 */ sw     $gp, 0x18($sp)
/* 1854 */ sw     $a1, 0x24($sp)
/* 1858 */ or     $a2, $a0, $zero
/* 185C */ lw     $t6, GOT_gDLL_walkgroups($gp)
/* 1860 */ addiu  $a0, $a2, 0xC
/* 1864 */ or     $a1, $zero, $zero
/* 1868 */ lw     $t6, 0x0($t6)
/* 186C */ lw     $t7, 0x0($t6)
/* 1870 */ lw     $t9, 0x8($t7)  # gDLL_walkgroups[1]
/* 1874 */ jalr   $t9
/* 1878 */ nop
/* 187C */ lw     $gp, 0x18($sp)
/* 1880 */ beqz   $v0, .L18B4
/* 1884 */ or     $a1, $v0, $zero
/* 1888 */ lw     $t9, GOT_bitTableSet($gp)
/* 188C */ addiu  $a0, $zero, 0x4E2
/* 1890 */ jalr   $t9
/* 1894 */ nop
/* 1898 */ lw     $gp, 0x18($sp)
/* 189C */ lw     $a0, 0x24($sp)
/* 18A0 */ lw     $t9, GOT_page1($gp)
/* 18A4 */ addiu  $t9, $t9, %lo(Tricky_resetToFollow)
/* 18A8 */ jalr   $t9
/* 18AC */ nop
/* 18B0 */ lw     $gp, 0x18($sp)
.L18B4:
/* 18B4 */ lw     $ra, 0x1C($sp)
/* 18B8 */ addiu  $sp, $sp, 0x20
/* 18BC */ jr     $ra
/* 18C0 */ nop

# state 1: follows the hero, eats, whines when hungry; flames after long hitting with the sword
glabel Tricky_stateFollow
/* 18C4 */ lui    $gp, 0x0
/* 18C8 */ ori    $gp, $gp, 0x0
/* 18CC */ nop
/* 18D0 */ addiu  $sp, $sp, -0x30
/* 18D4 */ sw     $s1, 0x1C($sp)
/* 18D8 */ sw     $s0, 0x18($sp)
/* 18DC */ or     $s0, $a1, $zero
/* 18E0 */ or     $s1, $a0, $zero
/* 18E4 */ sw     $ra, 0x24($sp)
/* 18E8 */ sw     $gp, 0x20($sp)
/* 18EC */ lbu    $v0, 0x1A($s0)
/* 18F0 */ addiu  $at, $zero, 0x1
/* 18F4 */ beqz   $v0, .L1914
/* 18F8 */ nop
/* 18FC */ beq    $v0, $at, .L1CB8
/* 1900 */ addiu  $at, $zero, 0x2
/* 1904 */ beql   $v0, $at, .L1E1C
/* 1908 */ lui    $at, 0x3E80
/* 190C */ b      .L1F2C
/* 1910 */ lw     $ra, 0x24($sp)
.L1914:
/* 1914 */ lw     $t9, GOT_page1($gp)
/* 1918 */ lw     $a2, 0x8($s0)
/* 191C */ or     $a0, $s0, $zero
/* 1920 */ addiu  $t9, $t9, %lo(Tricky_setTargetPlace)
/* 1924 */ sw     $a2, 0x28($s0)
/* 1928 */ jalr   $t9
/* 192C */ addiu  $a1, $a2, 0x18
/* 1930 */ lw     $gp, 0x20($sp)
/* 1934 */ lwc1   $f4, 0x5F4($s0)
/* 1938 */ mtc1   $zero, $f16
/* 193C */ lw     $at, GOT_D_8008C958($gp)
/* 1940 */ lwc1   $f6, 0x0($at)
/* 1944 */ sub.s  $f8, $f4, $f6
/* 1948 */ swc1   $f8, 0x5F4($s0)
/* 194C */ lwc1   $f10, 0x5F4($s0)
/* 1950 */ c.lt.s $f10, $f16
/* 1954 */ nop
/* 1958 */ bc1f   .L1988
/* 195C */ nop
/* 1960 */ lw     $t9, GOT_text($gp)
/* 1964 */ or     $a0, $s1, $zero
/* 1968 */ lui    $a1, 0x4248
/* 196C */ addiu  $t9, $t9, %lo(Tricky_moveToTarget)
/* 1970 */ jalr   $t9
/* 1974 */ or     $a2, $s0, $zero
/* 1978 */ mtc1   $zero, $f18
/* 197C */ lw     $gp, 0x20($sp)
/* 1980 */ b      .L19A4
/* 1984 */ swc1   $f18, 0x5F4($s0)
.L1988:
/* 1988 */ lw     $t9, GOT_text($gp)
/* 198C */ or     $a0, $s1, $zero
/* 1990 */ lui    $a1, 0x41C8
/* 1994 */ addiu  $t9, $t9, %lo(Tricky_moveToTarget)
/* 1998 */ jalr   $t9
/* 199C */ or     $a2, $s0, $zero
/* 19A0 */ lw     $gp, 0x20($sp)
.L19A4:
/* 19A4 */ andi   $t6, $v0, 0xFF
/* 19A8 */ addiu  $at, $zero, 0x1
/* 19AC */ beql   $t6, $at, .L1F2C
/* 19B0 */ lw     $ra, 0x24($sp)
/* 19B4 */ lw     $t9, GOT_page1($gp)
/* 19B8 */ or     $a0, $s1, $zero
/* 19BC */ or     $a1, $s0, $zero
/* 19C0 */ addiu  $t9, $t9, %lo(Tricky_stand)
/* 19C4 */ jalr   $t9
/* 19C8 */ nop
/* 19CC */ lw     $t7, 0x334($s0)
/* 19D0 */ lw     $gp, 0x20($sp)
/* 19D4 */ beql   $t7, $zero, .L1A78
/* 19D8 */ lw     $t5, 0x4($s0)
/* 19DC */ lw     $t8, 0x338($s0)
/* 19E0 */ addiu  $at, $zero, 0x23
/* 19E4 */ lh     $t9, 0x46($t8)
/* 19E8 */ bne    $t9, $at, .L1A74
/* 19EC */ lui    $at, 0x4396
/* 19F0 */ mtc1   $at, $f4
/* 19F4 */ addiu  $a0, $zero, 0xA
/* 19F8 */ addiu  $a1, $zero, 0xC
/* 19FC */ swc1   $f4, 0x5F8($s0)
/* 1A00 */ lw     $t9, GOT_mathRnd($gp)
/* 1A04 */ jalr   $t9
/* 1A08 */ nop
/* 1A0C */ lw     $gp, 0x20($sp)
/* 1A10 */ sll    $t0, $v0, 2
/* 1A14 */ subu   $t0, $t0, $v0
/* 1A18 */ lw     $t1, GOT_data($gp)
/* 1A1C */ lw     $t9, GOT_page1($gp)
/* 1A20 */ sll    $t0, $t0, 1
/* 1A24 */ addiu  $t1, $t1, %lo(data_0)
/* 1A28 */ addiu  $t9, $t9, %lo(Tricky_playVoice)
/* 1A2C */ addu   $a2, $t0, $t1
/* 1A30 */ or     $a0, $s1, $zero
/* 1A34 */ jalr   $t9
/* 1A38 */ or     $a1, $s0, $zero
/* 1A3C */ lw     $t3, 0x4C($s0)
/* 1A40 */ lw     $gp, 0x20($sp)
/* 1A44 */ addiu  $t2, $zero, 0x1
/* 1A48 */ ori    $t4, $t3, 0x10
/* 1A4C */ sb     $t2, 0x1A($s0)
/* 1A50 */ sw     $t4, 0x4C($s0)
/* 1A54 */ lw     $t9, GOT_objSetAnim($gp)
/* 1A58 */ or     $a0, $s1, $zero
/* 1A5C */ addiu  $a1, $zero, 0x106
/* 1A60 */ addiu  $a2, $zero, 0x0
/* 1A64 */ jalr   $t9
/* 1A68 */ or     $a3, $zero, $zero
/* 1A6C */ b      .L1F28
/* 1A70 */ lw     $gp, 0x20($sp)
.L1A74:
/* 1A74 */ lw     $t5, 0x4($s0)
.L1A78:
/* 1A78 */ lbu    $t6, 0x0($t5)
/* 1A7C */ bnel   $t6, $zero, .L1B08
/* 1A80 */ lw     $a2, 0x8($s0)
/* 1A84 */ lw     $at, GOT_D_8008C958($gp)
/* 1A88 */ lwc1   $f6, 0x600($s0)
/* 1A8C */ mtc1   $zero, $f18
/* 1A90 */ lwc1   $f8, 0x0($at)
/* 1A94 */ sub.s  $f10, $f6, $f8
/* 1A98 */ swc1   $f10, 0x600($s0)
/* 1A9C */ lwc1   $f16, 0x600($s0)
/* 1AA0 */ c.lt.s $f16, $f18
/* 1AA4 */ nop
/* 1AA8 */ bc1fl  .L1B08
/* 1AAC */ lw     $a2, 0x8($s0)
/* 1AB0 */ lw     $t9, GOT_mathRnd($gp)
/* 1AB4 */ addiu  $a0, $zero, 0xD
/* 1AB8 */ addiu  $a1, $zero, 0x11
/* 1ABC */ jalr   $t9
/* 1AC0 */ nop
/* 1AC4 */ lw     $gp, 0x20($sp)
/* 1AC8 */ sll    $t7, $v0, 2
/* 1ACC */ subu   $t7, $t7, $v0
/* 1AD0 */ lw     $t8, GOT_data($gp)
/* 1AD4 */ lw     $t9, GOT_page1($gp)
/* 1AD8 */ sll    $t7, $t7, 1
/* 1ADC */ addiu  $t8, $t8, %lo(data_0)
/* 1AE0 */ addiu  $t9, $t9, %lo(Tricky_playVoice)
/* 1AE4 */ addu   $a2, $t7, $t8
/* 1AE8 */ or     $a0, $s1, $zero
/* 1AEC */ jalr   $t9
/* 1AF0 */ or     $a1, $s0, $zero
/* 1AF4 */ lui    $at, 0x4416
/* 1AF8 */ mtc1   $at, $f4
/* 1AFC */ lw     $gp, 0x20($sp)
/* 1B00 */ swc1   $f4, 0x600($s0)
/* 1B04 */ lw     $a2, 0x8($s0)
.L1B08:
/* 1B08 */ addiu  $a1, $zero, 0x10
/* 1B0C */ lw     $t9, 0x68($a2)
/* 1B10 */ or     $a0, $a2, $zero
/* 1B14 */ lw     $t0, 0x0($t9)
/* 1B18 */ lw     $t9, 0x10C($t0)
/* 1B1C */ jalr   $t9
/* 1B20 */ nop
/* 1B24 */ lw     $t1, 0x68($v0)
/* 1B28 */ lw     $gp, 0x20($sp)
/* 1B2C */ or     $a0, $v0, $zero
/* 1B30 */ lw     $t2, 0x0($t1)
/* 1B34 */ lw     $t9, 0x20($t2)
/* 1B38 */ jalr   $t9
/* 1B3C */ nop
/* 1B40 */ beqz   $v0, .L1B54
/* 1B44 */ lw     $gp, 0x20($sp)
/* 1B48 */ addiu  $a0, $zero, 0x12E
/* 1B4C */ b      .L1B5C
/* 1B50 */ addiu  $v1, $zero, 0x6
.L1B54:
/* 1B54 */ addiu  $a0, $zero, 0xC1
/* 1B58 */ addiu  $v1, $zero, 0x3
.L1B5C:
/* 1B5C */ lw     $t9, GOT_bitTableGet($gp)
/* 1B60 */ sh     $v1, 0x28($sp)
/* 1B64 */ sh     $a0, 0x2A($sp)
/* 1B68 */ jalr   $t9
/* 1B6C */ nop
/* 1B70 */ andi   $t3, $v0, 0xFF
/* 1B74 */ lw     $gp, 0x20($sp)
/* 1B78 */ lh     $v1, 0x28($sp)
/* 1B7C */ lh     $a0, 0x2A($sp)
/* 1B80 */ beqz   $t3, .L1C44
/* 1B84 */ sb     $v0, 0x2E($sp)
/* 1B88 */ lw     $t4, GOT_gDLL_hud($gp)
/* 1B8C */ sh     $v1, 0x28($sp)
/* 1B90 */ sh     $a0, 0x2A($sp)
/* 1B94 */ lw     $t4, 0x0($t4)
/* 1B98 */ lw     $t5, 0x0($t4)
/* 1B9C */ lw     $t9, 0x28($t5)  # gDLL_hud[9]
/* 1BA0 */ jalr   $t9
/* 1BA4 */ nop
/* 1BA8 */ lh     $v1, 0x28($sp)
/* 1BAC */ lw     $gp, 0x20($sp)
/* 1BB0 */ lh     $a0, 0x2A($sp)
/* 1BB4 */ bne    $v0, $v1, .L1C44
/* 1BB8 */ nop
/* 1BBC */ lbu    $v0, 0xAF($s1)
/* 1BC0 */ andi   $t6, $v0, 0x1
/* 1BC4 */ beqz   $t6, .L1C3C
/* 1BC8 */ andi   $t4, $v0, 0xFFF7
/* 1BCC */ lw     $t7, GOT_gDLL_hud($gp)
/* 1BD0 */ lw     $t7, 0x0($t7)
/* 1BD4 */ lw     $t8, 0x0($t7)
/* 1BD8 */ lw     $t9, 0x20($t8)  # gDLL_hud[7]
/* 1BDC */ jalr   $t9
/* 1BE0 */ nop
/* 1BE4 */ beqz   $v0, .L1F28
/* 1BE8 */ lw     $gp, 0x20($sp)
/* 1BEC */ lw     $t9, GOT_bitTableSet($gp)
/* 1BF0 */ lbu    $a1, 0x2E($sp)
/* 1BF4 */ addiu  $a0, $zero, 0xC1
/* 1BF8 */ jalr   $t9
/* 1BFC */ addiu  $a1, $a1, -0x1
/* 1C00 */ lw     $gp, 0x20($sp)
/* 1C04 */ lw     $v0, 0x4($s0)
/* 1C08 */ or     $a0, $s1, $zero
/* 1C0C */ lw     $t9, GOT_page1($gp)
/* 1C10 */ lbu    $t0, 0x0($v0)
/* 1C14 */ addiu  $a1, $zero, 0x2
/* 1C18 */ addiu  $t9, $t9, %lo(Tricky_playSequence)
/* 1C1C */ addiu  $t1, $t0, 0x2
/* 1C20 */ jalr   $t9
/* 1C24 */ sb     $t1, 0x0($v0)
/* 1C28 */ lw     $t2, 0x4C($s0)
/* 1C2C */ lw     $gp, 0x20($sp)
/* 1C30 */ ori    $t3, $t2, 0x1
/* 1C34 */ b      .L1F28
/* 1C38 */ sw     $t3, 0x4C($s0)
.L1C3C:
/* 1C3C */ b      .L1F28
/* 1C40 */ sb     $t4, 0xAF($s1)
.L1C44:
/* 1C44 */ lw     $t9, GOT_bitTableGet($gp)
/* 1C48 */ addiu  $a0, $zero, 0x4E3
/* 1C4C */ jalr   $t9
/* 1C50 */ nop
/* 1C54 */ andi   $t5, $v0, 0xFF
/* 1C58 */ addiu  $at, $zero, 0xFF
/* 1C5C */ lw     $gp, 0x20($sp)
/* 1C60 */ beq    $t5, $at, .L1F28
/* 1C64 */ andi   $s0, $v0, 0xFF
/* 1C68 */ lbu    $v0, 0xAF($s1)
/* 1C6C */ andi   $t6, $v0, 0x1
/* 1C70 */ beqz   $t6, .L1CB0
/* 1C74 */ andi   $t7, $v0, 0xFFF7
/* 1C78 */ lw     $t9, GOT_bitTableSet($gp)
/* 1C7C */ addiu  $a0, $zero, 0x4E3
/* 1C80 */ addiu  $a1, $zero, 0xFF
/* 1C84 */ jalr   $t9
/* 1C88 */ nop
/* 1C8C */ lw     $gp, 0x20($sp)
/* 1C90 */ or     $a0, $s1, $zero
/* 1C94 */ or     $a1, $s0, $zero
/* 1C98 */ lw     $t9, GOT_page1($gp)
/* 1C9C */ addiu  $t9, $t9, %lo(Tricky_playSequence)
/* 1CA0 */ jalr   $t9
/* 1CA4 */ nop
/* 1CA8 */ b      .L1F28
/* 1CAC */ lw     $gp, 0x20($sp)
.L1CB0:
/* 1CB0 */ b      .L1F28
/* 1CB4 */ sb     $t7, 0xAF($s1)
.L1CB8:
/* 1CB8 */ lw     $v0, GOT_D_8008C958($gp)
/* 1CBC */ lwc1   $f6, 0x5F8($s0)
/* 1CC0 */ lwc1   $f16, 0x5FC($s0)
/* 1CC4 */ lwc1   $f8, 0x0($v0)
/* 1CC8 */ sub.s  $f10, $f6, $f8
/* 1CCC */ mtc1   $zero, $f8
/* 1CD0 */ swc1   $f10, 0x5F8($s0)
/* 1CD4 */ lwc1   $f6, 0x5F8($s0)
/* 1CD8 */ lwc1   $f18, 0x0($v0)
/* 1CDC */ c.lt.s $f6, $f8
/* 1CE0 */ add.s  $f4, $f16, $f18
/* 1CE4 */ bc1f   .L1D20
/* 1CE8 */ swc1   $f4, 0x5FC($s0)
/* 1CEC */ lw     $t8, 0x4C($s0)
/* 1CF0 */ addiu  $at, $zero, -0x11
/* 1CF4 */ sb     $zero, 0x1A($s0)
/* 1CF8 */ and    $t9, $t8, $at
/* 1CFC */ sw     $t9, 0x4C($s0)
/* 1D00 */ lw     $t9, GOT_page1($gp)
/* 1D04 */ or     $a0, $s1, $zero
/* 1D08 */ or     $a1, $s0, $zero
/* 1D0C */ addiu  $t9, $t9, %lo(Tricky_stand)
/* 1D10 */ jalr   $t9
/* 1D14 */ nop
/* 1D18 */ b      .L1F28
/* 1D1C */ lw     $gp, 0x20($sp)
.L1D20:
/* 1D20 */ lw     $t9, GOT_page1($gp)
/* 1D24 */ or     $a0, $s1, $zero
/* 1D28 */ addiu  $t9, $t9, %lo(Tricky_turnToTarget)
/* 1D2C */ jalr   $t9
/* 1D30 */ nop
/* 1D34 */ lw     $gp, 0x20($sp)
/* 1D38 */ or     $a0, $zero, $zero
/* 1D3C */ addiu  $a1, $zero, 0xA
/* 1D40 */ lw     $t9, GOT_mathRnd($gp)
/* 1D44 */ jalr   $t9
/* 1D48 */ nop
/* 1D4C */ bnez   $v0, .L1D9C
/* 1D50 */ lw     $gp, 0x20($sp)
/* 1D54 */ lw     $t9, GOT_mathRnd($gp)
/* 1D58 */ addiu  $a0, $zero, 0xA
/* 1D5C */ addiu  $a1, $zero, 0xC
/* 1D60 */ jalr   $t9
/* 1D64 */ nop
/* 1D68 */ lw     $gp, 0x20($sp)
/* 1D6C */ sll    $t0, $v0, 2
/* 1D70 */ subu   $t0, $t0, $v0
/* 1D74 */ lw     $t1, GOT_data($gp)
/* 1D78 */ lw     $t9, GOT_page1($gp)
/* 1D7C */ sll    $t0, $t0, 1
/* 1D80 */ addiu  $t1, $t1, %lo(data_0)
/* 1D84 */ addiu  $t9, $t9, %lo(Tricky_playVoice)
/* 1D88 */ addu   $a2, $t0, $t1
/* 1D8C */ or     $a0, $s1, $zero
/* 1D90 */ jalr   $t9
/* 1D94 */ or     $a1, $s0, $zero
/* 1D98 */ lw     $gp, 0x20($sp)
.L1D9C:
/* 1D9C */ lw     $t2, 0x334($s0)
/* 1DA0 */ addiu  $t5, $zero, 0x2
/* 1DA4 */ or     $a0, $s1, $zero
/* 1DA8 */ beqz   $t2, .L1DD0
/* 1DAC */ nop
/* 1DB0 */ lw     $t3, 0x338($s0)
/* 1DB4 */ addiu  $at, $zero, 0x23
/* 1DB8 */ lh     $t4, 0x46($t3)
/* 1DBC */ bne    $t4, $at, .L1DD0
/* 1DC0 */ lui    $at, 0x4396
/* 1DC4 */ mtc1   $at, $f10
/* 1DC8 */ nop
/* 1DCC */ swc1   $f10, 0x5F8($s0)
.L1DD0:
/* 1DD0 */ lw     $at, GOT_ro($gp)
/* 1DD4 */ lwc1   $f18, 0x5FC($s0)
/* 1DD8 */ lwc1   $f16, %lo(ro_94C)($at)
/* 1DDC */ c.lt.s $f16, $f18
/* 1DE0 */ nop
/* 1DE4 */ bc1fl  .L1F2C
/* 1DE8 */ lw     $ra, 0x24($sp)
/* 1DEC */ sb     $t5, 0x1A($s0)
/* 1DF0 */ lw     $t9, GOT_objSetAnim($gp)
/* 1DF4 */ addiu  $a1, $zero, 0x1A
/* 1DF8 */ addiu  $a2, $zero, 0x0
/* 1DFC */ jalr   $t9
/* 1E00 */ or     $a3, $zero, $zero
/* 1E04 */ lw     $gp, 0x20($sp)
/* 1E08 */ lw     $at, GOT_ro($gp)
/* 1E0C */ lwc1   $f4, %lo(ro_950)($at)
/* 1E10 */ b      .L1F28
/* 1E14 */ swc1   $f4, 0x38($s0)
/* 1E18 */ lui    $at, 0x3E80
.L1E1C:
/* 1E1C */ mtc1   $at, $f6
/* 1E20 */ lwc1   $f0, 0x98($s1)
/* 1E24 */ c.lt.s $f6, $f0
/* 1E28 */ nop
/* 1E2C */ bc1f   .L1E64
/* 1E30 */ nop
/* 1E34 */ lw     $t6, 0x4C($s0)
/* 1E38 */ andi   $t7, $t6, 0x800
/* 1E3C */ bnez   $t7, .L1E64
/* 1E40 */ nop
/* 1E44 */ lw     $t9, GOT_page1($gp)
/* 1E48 */ or     $a0, $s1, $zero
/* 1E4C */ or     $a1, $s0, $zero
/* 1E50 */ addiu  $t9, $t9, %lo(Tricky_startFlame)
/* 1E54 */ jalr   $t9
/* 1E58 */ nop
/* 1E5C */ b      .L1F28
/* 1E60 */ lw     $gp, 0x20($sp)
.L1E64:
/* 1E64 */ lw     $at, GOT_ro($gp)
/* 1E68 */ lwc1   $f8, %lo(ro_954)($at)
/* 1E6C */ c.lt.s $f8, $f0
/* 1E70 */ nop
/* 1E74 */ bc1fl  .L1F2C
/* 1E78 */ lw     $ra, 0x24($sp)
/* 1E7C */ lw     $t9, GOT_page1($gp)
/* 1E80 */ or     $a0, $s1, $zero
/* 1E84 */ or     $a1, $s0, $zero
/* 1E88 */ addiu  $t9, $t9, %lo(Tricky_endFlame)
/* 1E8C */ jalr   $t9
/* 1E90 */ nop
/* 1E94 */ lui    $at, 0x4396
/* 1E98 */ lw     $gp, 0x20($sp)
/* 1E9C */ mtc1   $at, $f10
/* 1EA0 */ mtc1   $zero, $f16
/* 1EA4 */ addiu  $a0, $zero, 0xA
/* 1EA8 */ swc1   $f10, 0x5F8($s0)
/* 1EAC */ swc1   $f16, 0x5FC($s0)
/* 1EB0 */ lw     $t9, GOT_mathRnd($gp)
/* 1EB4 */ addiu  $a1, $zero, 0xC
/* 1EB8 */ jalr   $t9
/* 1EBC */ nop
/* 1EC0 */ lw     $gp, 0x20($sp)
/* 1EC4 */ sll    $t8, $v0, 2
/* 1EC8 */ subu   $t8, $t8, $v0
/* 1ECC */ lw     $t9, GOT_data($gp)
/* 1ED0 */ sll    $t8, $t8, 1
/* 1ED4 */ or     $a0, $s1, $zero
/* 1ED8 */ addiu  $t9, $t9, %lo(data_0)
/* 1EDC */ addu   $a2, $t8, $t9
/* 1EE0 */ lw     $t9, GOT_page1($gp)
/* 1EE4 */ or     $a1, $s0, $zero
/* 1EE8 */ addiu  $t9, $t9, %lo(Tricky_playVoice)
/* 1EEC */ jalr   $t9
/* 1EF0 */ nop
/* 1EF4 */ lw     $t1, 0x4C($s0)
/* 1EF8 */ lw     $gp, 0x20($sp)
/* 1EFC */ addiu  $t0, $zero, 0x1
/* 1F00 */ ori    $t2, $t1, 0x10
/* 1F04 */ sb     $t0, 0x1A($s0)
/* 1F08 */ sw     $t2, 0x4C($s0)
/* 1F0C */ lw     $t9, GOT_objSetAnim($gp)
/* 1F10 */ or     $a0, $s1, $zero
/* 1F14 */ addiu  $a1, $zero, 0x106
/* 1F18 */ addiu  $a2, $zero, 0x0
/* 1F1C */ jalr   $t9
/* 1F20 */ or     $a3, $zero, $zero
/* 1F24 */ lw     $gp, 0x20($sp)
.L1F28:
/* 1F28 */ lw     $ra, 0x24($sp)
.L1F2C:
/* 1F2C */ lw     $s0, 0x18($sp)
/* 1F30 */ lw     $s1, 0x1C($sp)
/* 1F34 */ jr     $ra
/* 1F38 */ addiu  $sp, $sp, 0x30

# state 2: digs at a GroundAnimator; needs enough digs before (byte 2 of the record) and food
glabel Tricky_stateDigGround
/* 1F3C */ lui    $gp, 0x0
/* 1F40 */ ori    $gp, $gp, 0x0
/* 1F44 */ nop
/* 1F48 */ addiu  $sp, $sp, -0x40
/* 1F4C */ sw     $s0, 0x24($sp)
/* 1F50 */ or     $s0, $a1, $zero
/* 1F54 */ sw     $ra, 0x2C($sp)
/* 1F58 */ sw     $gp, 0x28($sp)
/* 1F5C */ sw     $a0, 0x40($sp)
/* 1F60 */ lbu    $v0, 0x1A($s0)
/* 1F64 */ lw     $v1, 0x28($s0)
/* 1F68 */ addiu  $at, $zero, 0x1
/* 1F6C */ beqz   $v0, .L1F94
/* 1F70 */ or     $a2, $v1, $zero
/* 1F74 */ beq    $v0, $at, .L2040
/* 1F78 */ addiu  $at, $zero, 0x2
/* 1F7C */ beq    $v0, $at, .L2108
/* 1F80 */ addiu  $at, $zero, 0x3
/* 1F84 */ beql   $v0, $at, .L22B8
/* 1F88 */ sw     $a2, 0x34($sp)
/* 1F8C */ b      .L23A8
/* 1F90 */ lw     $ra, 0x2C($sp)
.L1F94:
/* 1F94 */ lw     $t6, GOT_gDLL_walkgroups($gp)
/* 1F98 */ addiu  $a0, $v1, 0xC
/* 1F9C */ addiu  $a1, $zero, -0x1
/* 1FA0 */ lw     $t6, 0x0($t6)
/* 1FA4 */ addiu  $a2, $zero, 0x2
/* 1FA8 */ lw     $t7, 0x0($t6)
/* 1FAC */ lw     $t9, 0x18($t7)  # gDLL_walkgroups[5]
/* 1FB0 */ jalr   $t9
/* 1FB4 */ nop
/* 1FB8 */ lui    $at, 0x3F80
/* 1FBC */ mtc1   $at, $f4
/* 1FC0 */ lw     $gp, 0x28($sp)
/* 1FC4 */ sw     $v0, 0x5F4($s0)
/* 1FC8 */ beqz   $v0, .L2010
/* 1FCC */ swc1   $f4, 0x600($s0)
/* 1FD0 */ lw     $t9, GOT_vec3fDistanceSquaredXZ($gp)
/* 1FD4 */ lw     $a0, 0x28($s0)
/* 1FD8 */ addiu  $a1, $v0, 0x8
/* 1FDC */ jalr   $t9
/* 1FE0 */ addiu  $a0, $a0, 0x18
/* 1FE4 */ lw     $gp, 0x28($sp)
/* 1FE8 */ lw     $at, GOT_ro($gp)
/* 1FEC */ lwc1   $f6, %lo(ro_958)($at)
/* 1FF0 */ lui    $at, 0x4000
/* 1FF4 */ c.lt.s $f6, $f0
/* 1FF8 */ nop
/* 1FFC */ bc1fl  .L2014
/* 2000 */ lw     $v1, 0x5F4($s0)
/* 2004 */ mtc1   $at, $f8
/* 2008 */ sw     $zero, 0x5F4($s0)
/* 200C */ swc1   $f8, 0x600($s0)
.L2010:
/* 2010 */ lw     $v1, 0x5F4($s0)
.L2014:
/* 2014 */ beql   $v1, $zero, .L203C
/* 2018 */ addiu  $t8, $zero, 0x1
/* 201C */ lw     $t9, GOT_page1($gp)
/* 2020 */ or     $a0, $s0, $zero
/* 2024 */ addiu  $a1, $v1, 0x8
/* 2028 */ addiu  $t9, $t9, %lo(Tricky_setTargetPlace)
/* 202C */ jalr   $t9
/* 2030 */ nop
/* 2034 */ lw     $gp, 0x28($sp)
/* 2038 */ addiu  $t8, $zero, 0x1
.L203C:
/* 203C */ sb     $t8, 0x1A($s0)
.L2040:
/* 2040 */ lw     $t9, GOT_text($gp)
/* 2044 */ lw     $a0, 0x40($sp)
/* 2048 */ lui    $a1, 0x40A0
/* 204C */ addiu  $t9, $t9, %lo(Tricky_moveToTarget)
/* 2050 */ jalr   $t9
/* 2054 */ or     $a2, $s0, $zero
/* 2058 */ bnez   $v0, .L23A4
/* 205C */ lw     $gp, 0x28($sp)
/* 2060 */ lw     $t0, 0x4C($s0)
/* 2064 */ mtc1   $zero, $f10
/* 2068 */ lw     $t3, GOT_gDLL_amsfx($gp)
/* 206C */ addiu  $t2, $zero, 0x2
/* 2070 */ ori    $t1, $t0, 0x10
/* 2074 */ sw     $t1, 0x4C($s0)
/* 2078 */ sb     $t2, 0x1A($s0)
/* 207C */ swc1   $f10, 0x5E4($s0)
/* 2080 */ lw     $t3, 0x0($t3)
/* 2084 */ sw     $zero, 0x18($sp)
/* 2088 */ sw     $zero, 0x14($sp)
/* 208C */ sw     $zero, 0x10($sp)
/* 2090 */ lw     $t4, 0x0($t3)
/* 2094 */ lw     $a0, 0x40($sp)
/* 2098 */ addiu  $a1, $zero, 0x48
/* 209C */ lw     $t9, 0xC($t4)  # gDLL_amsfx[2]
/* 20A0 */ addiu  $a2, $zero, 0x7F
/* 20A4 */ or     $a3, $zero, $zero
/* 20A8 */ jalr   $t9
/* 20AC */ nop
/* 20B0 */ lw     $gp, 0x28($sp)
/* 20B4 */ sw     $v0, 0x5E8($s0)
/* 20B8 */ lw     $a0, 0x40($sp)
/* 20BC */ lw     $t9, GOT_objSetAnim($gp)
/* 20C0 */ addiu  $a1, $zero, 0xE
/* 20C4 */ addiu  $a2, $zero, 0x0
/* 20C8 */ jalr   $t9
/* 20CC */ or     $a3, $zero, $zero
/* 20D0 */ lw     $gp, 0x28($sp)
/* 20D4 */ lw     $v1, 0x5F4($s0)
/* 20D8 */ lw     $at, GOT_ro($gp)
/* 20DC */ lwc1   $f16, %lo(ro_95C)($at)
/* 20E0 */ beqz   $v1, .L23A4
/* 20E4 */ swc1   $f16, 0x38($s0)
/* 20E8 */ lw     $t9, GOT_page1($gp)
/* 20EC */ lw     $a0, 0x28($s0)
/* 20F0 */ addiu  $a1, $v1, 0x8
/* 20F4 */ addiu  $t9, $t9, %lo(Tricky_getDirection)
/* 20F8 */ jalr   $t9
/* 20FC */ addiu  $a2, $s0, 0x30
/* 2100 */ b      .L23A4
/* 2104 */ lw     $gp, 0x28($sp)
.L2108:
/* 2108 */ lw     $at, GOT_D_8008C958($gp)
/* 210C */ lwc1   $f18, 0x5E4($s0)
/* 2110 */ lw     $t9, GOT_page1($gp)
/* 2114 */ lwc1   $f4, 0x0($at)
/* 2118 */ addiu  $t9, $t9, %lo(Tricky_turnToMovement)
/* 211C */ add.s  $f6, $f18, $f4
/* 2120 */ swc1   $f6, 0x5E4($s0)
/* 2124 */ jalr   $t9
/* 2128 */ lw     $a0, 0x40($sp)
/* 212C */ lui    $at, 0x4270
/* 2130 */ mtc1   $at, $f10
/* 2134 */ lwc1   $f8, 0x5E4($s0)
/* 2138 */ lw     $gp, 0x28($sp)
/* 213C */ c.le.s $f10, $f8
/* 2140 */ nop
/* 2144 */ bc1fl  .L23A8
/* 2148 */ lw     $ra, 0x2C($sp)
/* 214C */ lw     $v0, 0x4($s0)
/* 2150 */ lw     $t6, 0x5F8($s0)
/* 2154 */ lbu    $t5, 0x2($v0)
/* 2158 */ slt    $at, $t5, $t6
/* 215C */ beql   $at, $zero, .L21E4
/* 2160 */ lbu    $t2, 0x0($v0)
/* 2164 */ lw     $t7, GOT_gDLL_amsfx($gp)
/* 2168 */ lw     $a0, 0x5E8($s0)
/* 216C */ lw     $t7, 0x0($t7)
/* 2170 */ lw     $t8, 0x0($t7)
/* 2174 */ lw     $t9, 0x1C($t8)  # gDLL_amsfx[6]
/* 2178 */ jalr   $t9
/* 217C */ nop
/* 2180 */ lw     $gp, 0x28($sp)
/* 2184 */ lw     $a0, 0x40($sp)
/* 2188 */ or     $a1, $s0, $zero
/* 218C */ lw     $t9, GOT_page1($gp)
/* 2190 */ lw     $a2, GOT_data($gp)
/* 2194 */ addiu  $t9, $t9, %lo(Tricky_playVoice)
/* 2198 */ jalr   $t9
/* 219C */ addiu  $a2, $a2, %lo(data_4+2)
/* 21A0 */ lw     $gp, 0x28($sp)
/* 21A4 */ addiu  $a0, $zero, 0xBD
/* 21A8 */ lw     $t0, GOT_gDLL_subtitles($gp)
/* 21AC */ lw     $t0, 0x0($t0)
/* 21B0 */ lw     $t1, 0x0($t0)
/* 21B4 */ lw     $t9, 0x10($t1)  # gDLL_subtitles[3]
/* 21B8 */ jalr   $t9
/* 21BC */ nop
/* 21C0 */ lw     $gp, 0x28($sp)
/* 21C4 */ or     $a0, $s0, $zero
/* 21C8 */ lw     $t9, GOT_page1($gp)
/* 21CC */ addiu  $t9, $t9, %lo(Tricky_resetToFollow)
/* 21D0 */ jalr   $t9
/* 21D4 */ nop
/* 21D8 */ b      .L23A4
/* 21DC */ lw     $gp, 0x28($sp)
/* 21E0 */ lbu    $t2, 0x0($v0)
.L21E4:
/* 21E4 */ lw     $t3, 0x5FC($s0)
/* 21E8 */ lw     $v0, 0x40($sp)
/* 21EC */ addiu  $t8, $zero, 0x3
/* 21F0 */ slt    $at, $t2, $t3
/* 21F4 */ beql   $at, $zero, .L227C
/* 21F8 */ sb     $t8, 0x1A($s0)
/* 21FC */ lw     $t4, GOT_gDLL_amsfx($gp)
/* 2200 */ lw     $a0, 0x5E8($s0)
/* 2204 */ lw     $t4, 0x0($t4)
/* 2208 */ lw     $t5, 0x0($t4)
/* 220C */ lw     $t9, 0x1C($t5)  # gDLL_amsfx[6]
/* 2210 */ jalr   $t9
/* 2214 */ nop
/* 2218 */ lw     $gp, 0x28($sp)
/* 221C */ lw     $a0, 0x40($sp)
/* 2220 */ or     $a1, $s0, $zero
/* 2224 */ lw     $t9, GOT_page1($gp)
/* 2228 */ lw     $a2, GOT_data($gp)
/* 222C */ addiu  $t9, $t9, %lo(Tricky_playVoice)
/* 2230 */ jalr   $t9
/* 2234 */ addiu  $a2, $a2, %lo(data_0)
/* 2238 */ lw     $gp, 0x28($sp)
/* 223C */ addiu  $a0, $zero, 0xBC
/* 2240 */ lw     $t6, GOT_gDLL_subtitles($gp)
/* 2244 */ lw     $t6, 0x0($t6)
/* 2248 */ lw     $t7, 0x0($t6)
/* 224C */ lw     $t9, 0x10($t7)  # gDLL_subtitles[3]
/* 2250 */ jalr   $t9
/* 2254 */ nop
/* 2258 */ lw     $gp, 0x28($sp)
/* 225C */ or     $a0, $s0, $zero
/* 2260 */ lw     $t9, GOT_page1($gp)
/* 2264 */ addiu  $t9, $t9, %lo(Tricky_resetToFollow)
/* 2268 */ jalr   $t9
/* 226C */ nop
/* 2270 */ b      .L23A4
/* 2274 */ lw     $gp, 0x28($sp)
/* 2278 */ sb     $t8, 0x1A($s0)
.L227C:
/* 227C */ lwc1   $f16, 0xC($v0)
/* 2280 */ lw     $v1, 0x5F4($s0)
/* 2284 */ swc1   $f16, 0x5EC($s0)
/* 2288 */ lwc1   $f18, 0x14($v0)
/* 228C */ beqz   $v1, .L23A4
/* 2290 */ swc1   $f18, 0x5F0($s0)
/* 2294 */ lw     $t9, GOT_page1($gp)
/* 2298 */ lw     $a0, 0x28($s0)
/* 229C */ addiu  $a1, $v1, 0x8
/* 22A0 */ addiu  $t9, $t9, %lo(Tricky_getDirection)
/* 22A4 */ jalr   $t9
/* 22A8 */ addiu  $a2, $s0, 0x30
/* 22AC */ b      .L23A4
/* 22B0 */ lw     $gp, 0x28($sp)
/* 22B4 */ sw     $a2, 0x34($sp)
.L22B8:
/* 22B8 */ lw     $t0, 0x68($a2)
/* 22BC */ or     $a0, $a2, $zero
/* 22C0 */ lw     $a1, 0x40($sp)
/* 22C4 */ lw     $t1, 0x0($t0)
/* 22C8 */ lw     $t9, 0x20($t1)
/* 22CC */ jalr   $t9
/* 22D0 */ nop
/* 22D4 */ lwc1   $f6, 0x600($s0)
/* 22D8 */ addiu  $v0, $s0, 0x30
/* 22DC */ lwc1   $f4, 0x0($v0)
/* 22E0 */ div.s  $f8, $f0, $f6
/* 22E4 */ lwc1   $f16, 0x5EC($s0)
/* 22E8 */ lw     $a0, 0x40($sp)
/* 22EC */ lw     $gp, 0x28($sp)
/* 22F0 */ lw     $t9, GOT_page1($gp)
/* 22F4 */ addiu  $t9, $t9, %lo(Tricky_turnToMovement)
/* 22F8 */ mul.s  $f10, $f4, $f8
/* 22FC */ sub.s  $f18, $f16, $f10
/* 2300 */ swc1   $f18, 0xC($a0)
/* 2304 */ lwc1   $f4, 0x600($s0)
/* 2308 */ lwc1   $f6, 0x4($v0)
/* 230C */ lwc1   $f10, 0x5F0($s0)
/* 2310 */ div.s  $f8, $f0, $f4
/* 2314 */ mul.s  $f16, $f6, $f8
/* 2318 */ sub.s  $f18, $f10, $f16
/* 231C */ jalr   $t9
/* 2320 */ swc1   $f18, 0x14($a0)
/* 2324 */ lw     $a0, 0x34($sp)
/* 2328 */ lw     $gp, 0x28($sp)
/* 232C */ lw     $t2, 0x68($a0)
/* 2330 */ lw     $t3, 0x0($t2)
/* 2334 */ lw     $t9, 0x24($t3)
/* 2338 */ jalr   $t9
/* 233C */ nop
/* 2340 */ beqz   $v0, .L23A4
/* 2344 */ lw     $gp, 0x28($sp)
/* 2348 */ lw     $v0, 0x4($s0)
/* 234C */ lw     $t5, 0x5FC($s0)
/* 2350 */ lw     $t0, GOT_gDLL_amsfx($gp)
/* 2354 */ lbu    $t4, 0x0($v0)
/* 2358 */ subu   $t6, $t4, $t5
/* 235C */ sb     $t6, 0x0($v0)
/* 2360 */ lw     $v0, 0x4($s0)
/* 2364 */ lbu    $t7, 0x2($v0)
/* 2368 */ addiu  $t8, $t7, 0x1
/* 236C */ sb     $t8, 0x2($v0)
/* 2370 */ lw     $t0, 0x0($t0)
/* 2374 */ lw     $a0, 0x5E8($s0)
/* 2378 */ lw     $t1, 0x0($t0)
/* 237C */ lw     $t9, 0x1C($t1)  # gDLL_amsfx[6]
/* 2380 */ jalr   $t9
/* 2384 */ nop
/* 2388 */ lw     $gp, 0x28($sp)
/* 238C */ or     $a0, $s0, $zero
/* 2390 */ lw     $t9, GOT_page1($gp)
/* 2394 */ addiu  $t9, $t9, %lo(Tricky_resetToFollow)
/* 2398 */ jalr   $t9
/* 239C */ nop
/* 23A0 */ lw     $gp, 0x28($sp)
.L23A4:
/* 23A4 */ lw     $ra, 0x2C($sp)
.L23A8:
/* 23A8 */ lw     $s0, 0x24($sp)
/* 23AC */ addiu  $sp, $sp, 0x40
/* 23B0 */ jr     $ra
/* 23B4 */ nop

# state 3: digs through a WallAnimator and walks out on the other side
glabel Tricky_stateDigWall
/* 23B8 */ lui    $gp, 0x0
/* 23BC */ ori    $gp, $gp, 0x0
/* 23C0 */ nop
/* 23C4 */ addiu  $sp, $sp, -0x40
/* 23C8 */ sw     $s0, 0x24($sp)
/* 23CC */ or     $s0, $a1, $zero
/* 23D0 */ sw     $ra, 0x2C($sp)
/* 23D4 */ sw     $gp, 0x28($sp)
/* 23D8 */ sw     $a0, 0x40($sp)
/* 23DC */ lbu    $t6, 0x1A($s0)
/* 23E0 */ sltiu  $at, $t6, 0x8
/* 23E4 */ beql   $at, $zero, .L2918
/* 23E8 */ lw     $ra, 0x2C($sp)
/* 23EC */ lw     $at, GOT_ro($gp)
/* 23F0 */ sll    $t6, $t6, 2
/* 23F4 */ addu   $at, $at, $t6
/* 23F8 */ lw     $t6, %lo(jtbl_960)($at)
/* 23FC */ addu   $t6, $t6, $gp
/* 2400 */ jr     $t6
/* 2404 */ nop
.L2408:
/* 2408 */ lw     $t7, GOT_gDLL_walkgroups($gp)
/* 240C */ lw     $a0, 0x2C($s0)
/* 2410 */ addiu  $a1, $zero, -0x1
/* 2414 */ lw     $t7, 0x0($t7)
/* 2418 */ addiu  $a2, $zero, 0x2
/* 241C */ lw     $t8, 0x0($t7)
/* 2420 */ lw     $t9, 0x1C($t8)  # gDLL_walkgroups[6]
/* 2424 */ jalr   $t9
/* 2428 */ nop
/* 242C */ lw     $gp, 0x28($sp)
/* 2430 */ lw     $a0, 0x1C($v0)
/* 2434 */ sw     $v0, 0x38($sp)
/* 2438 */ lw     $t1, GOT_gDLL_curves($gp)
/* 243C */ lw     $t1, 0x0($t1)
/* 2440 */ lw     $t2, 0x0($t1)
/* 2444 */ lw     $t9, 0x1C($t2)  # gDLL_curves[6]
/* 2448 */ jalr   $t9
/* 244C */ nop
/* 2450 */ lw     $gp, 0x28($sp)
/* 2454 */ lw     $v1, 0x38($sp)
/* 2458 */ sw     $v0, 0x5EC($s0)
/* 245C */ lw     $t3, GOT_gDLL_curves($gp)
/* 2460 */ sw     $v1, 0x5E4($s0)
/* 2464 */ lw     $a0, 0x20($v1)
/* 2468 */ lw     $t3, 0x0($t3)
/* 246C */ lw     $t4, 0x0($t3)
/* 2470 */ lw     $t9, 0x1C($t4)  # gDLL_curves[6]
/* 2474 */ jalr   $t9
/* 2478 */ nop
/* 247C */ lw     $gp, 0x28($sp)
/* 2480 */ sw     $v0, 0x5E8($s0)
/* 2484 */ lbu    $t5, 0x3($v0)
/* 2488 */ beqz   $t5, .L24AC
/* 248C */ nop
/* 2490 */ lw     $v1, 0x5EC($s0)
/* 2494 */ xor    $t7, $v0, $v1
/* 2498 */ xor    $t8, $v1, $t7
/* 249C */ xor    $t2, $t7, $t8
/* 24A0 */ sw     $t7, 0x5E8($s0)
/* 24A4 */ sw     $t2, 0x5E8($s0)
/* 24A8 */ sw     $t8, 0x5EC($s0)
.L24AC:
/* 24AC */ lw     $t9, GOT_page1($gp)
/* 24B0 */ lw     $a1, 0x5EC($s0)
/* 24B4 */ or     $a0, $s0, $zero
/* 24B8 */ addiu  $t9, $t9, %lo(Tricky_setTargetPlace)
/* 24BC */ jalr   $t9
/* 24C0 */ addiu  $a1, $a1, 0x8
/* 24C4 */ lw     $gp, 0x28($sp)
/* 24C8 */ addiu  $t3, $zero, 0x1
/* 24CC */ sb     $t3, 0x1A($s0)
.L24D0:
/* 24D0 */ lw     $t9, GOT_text($gp)
/* 24D4 */ lw     $a0, 0x40($sp)
/* 24D8 */ lui    $a1, 0x40A0
/* 24DC */ addiu  $t9, $t9, %lo(Tricky_moveToTarget)
/* 24E0 */ jalr   $t9
/* 24E4 */ or     $a2, $s0, $zero
/* 24E8 */ lw     $gp, 0x28($sp)
/* 24EC */ lw     $a0, 0x40($sp)
/* 24F0 */ or     $a1, $zero, $zero
/* 24F4 */ lw     $t4, GOT_gDLL_walkgroups($gp)
/* 24F8 */ addiu  $a0, $a0, 0xC
/* 24FC */ lw     $t4, 0x0($t4)
/* 2500 */ lw     $t9, 0x0($t4)
/* 2504 */ lw     $t9, 0x8($t9)  # gDLL_walkgroups[1]
/* 2508 */ jalr   $t9
/* 250C */ nop
/* 2510 */ lw     $t5, 0x5EC($s0)
/* 2514 */ lw     $gp, 0x28($sp)
/* 2518 */ addiu  $t7, $zero, 0x1
/* 251C */ lbu    $t6, 0x3($t5)
/* 2520 */ addiu  $t8, $zero, 0x2
/* 2524 */ bnel   $v0, $t6, .L2918
/* 2528 */ lw     $ra, 0x2C($sp)
/* 252C */ sb     $t7, 0x19($s0)
/* 2530 */ b      .L2914
/* 2534 */ sb     $t8, 0x1A($s0)
.L2538:
/* 2538 */ lw     $t9, GOT_text($gp)
/* 253C */ lw     $a3, 0x5E4($s0)
/* 2540 */ lw     $a0, 0x40($sp)
/* 2544 */ addiu  $t9, $t9, %lo(Tricky_walkStraight)
/* 2548 */ lui    $a1, 0x4020
/* 254C */ or     $a2, $s0, $zero
/* 2550 */ jalr   $t9
/* 2554 */ addiu  $a3, $a3, 0x8
/* 2558 */ bnez   $v0, .L25C0
/* 255C */ lw     $gp, 0x28($sp)
/* 2560 */ lw     $t9, GOT_vec3fDistanceXZ($gp)
/* 2564 */ lw     $a0, 0x40($sp)
/* 2568 */ lw     $a1, 0x5E4($s0)
/* 256C */ addiu  $a0, $a0, 0x18
/* 2570 */ jalr   $t9
/* 2574 */ addiu  $a1, $a1, 0x8
/* 2578 */ lw     $gp, 0x28($sp)
/* 257C */ lw     $a1, 0x5E4($s0)
/* 2580 */ lw     $at, GOT_D_8008C958($gp)
/* 2584 */ lw     $t9, GOT_page1($gp)
/* 2588 */ addiu  $a1, $a1, 0x8
/* 258C */ lwc1   $f4, 0x0($at)
/* 2590 */ addiu  $t9, $t9, %lo(Tricky_stepTowards)
/* 2594 */ div.s  $f6, $f0, $f4
/* 2598 */ swc1   $f6, 0x20($s0)
/* 259C */ jalr   $t9
/* 25A0 */ lw     $a0, 0x40($sp)
/* 25A4 */ lw     $t1, 0x4C($s0)
/* 25A8 */ lw     $gp, 0x28($sp)
/* 25AC */ addiu  $t3, $zero, 0x3
/* 25B0 */ ori    $t2, $t1, 0x10
/* 25B4 */ sw     $t2, 0x4C($s0)
/* 25B8 */ b      .L2914
/* 25BC */ sb     $t3, 0x1A($s0)
.L25C0:
/* 25C0 */ lw     $t4, GOT_gDLL_walkgroups($gp)
/* 25C4 */ lw     $a0, 0x40($sp)
/* 25C8 */ or     $a1, $zero, $zero
/* 25CC */ lw     $t4, 0x0($t4)
/* 25D0 */ addiu  $a0, $a0, 0xC
/* 25D4 */ lw     $t9, 0x0($t4)
/* 25D8 */ lw     $t9, 0x8($t9)  # gDLL_walkgroups[1]
/* 25DC */ jalr   $t9
/* 25E0 */ nop
/* 25E4 */ bnez   $v0, .L2914
/* 25E8 */ lw     $gp, 0x28($sp)
/* 25EC */ lw     $t5, 0x4C($s0)
/* 25F0 */ ori    $t6, $t5, 0x2010
/* 25F4 */ b      .L2914
/* 25F8 */ sw     $t6, 0x4C($s0)
.L25FC:
/* 25FC */ lw     $t9, GOT_objSetAnim($gp)
/* 2600 */ lw     $a0, 0x40($sp)
/* 2604 */ addiu  $a1, $zero, 0xE
/* 2608 */ addiu  $a2, $zero, 0x0
/* 260C */ jalr   $t9
/* 2610 */ or     $a3, $zero, $zero
/* 2614 */ lw     $gp, 0x28($sp)
/* 2618 */ lw     $t0, 0x5E8($s0)
/* 261C */ lw     $v1, 0x5E4($s0)
/* 2620 */ lw     $at, GOT_ro($gp)
/* 2624 */ lw     $t7, GOT_gDLL_amsfx($gp)
/* 2628 */ addiu  $a1, $zero, 0x48
/* 262C */ lwc1   $f8, %lo(ro_980)($at)
/* 2630 */ addiu  $a2, $zero, 0x7F
/* 2634 */ or     $a3, $zero, $zero
/* 2638 */ swc1   $f8, 0x38($s0)
/* 263C */ lwc1   $f10, 0x8($t0)
/* 2640 */ lwc1   $f16, 0x8($v1)
/* 2644 */ sub.s  $f18, $f10, $f16
/* 2648 */ swc1   $f18, 0x30($s0)
/* 264C */ lwc1   $f4, 0x10($t0)
/* 2650 */ lwc1   $f6, 0x10($v1)
/* 2654 */ sub.s  $f8, $f4, $f6
/* 2658 */ swc1   $f8, 0x34($s0)
/* 265C */ lw     $t7, 0x0($t7)
/* 2660 */ sw     $zero, 0x18($sp)
/* 2664 */ sw     $zero, 0x14($sp)
/* 2668 */ sw     $zero, 0x10($sp)
/* 266C */ lw     $t8, 0x0($t7)
/* 2670 */ lw     $a0, 0x40($sp)
/* 2674 */ lw     $t9, 0xC($t8)  # gDLL_amsfx[2]
/* 2678 */ jalr   $t9
/* 267C */ nop
/* 2680 */ lw     $gp, 0x28($sp)
/* 2684 */ addiu  $t1, $zero, 0x4
/* 2688 */ sw     $v0, 0x5F0($s0)
/* 268C */ sb     $t1, 0x1A($s0)
.L2690:
/* 2690 */ lw     $a0, 0x28($s0)
/* 2694 */ lw     $a1, 0x40($sp)
/* 2698 */ lw     $t2, 0x68($a0)
/* 269C */ lw     $t3, 0x0($t2)
/* 26A0 */ lw     $t9, 0x20($t3)
/* 26A4 */ jalr   $t9
/* 26A8 */ nop
/* 26AC */ lwc1   $f10, 0x30($s0)
/* 26B0 */ lw     $t4, 0x5E4($s0)
/* 26B4 */ lw     $a0, 0x40($sp)
/* 26B8 */ mul.s  $f16, $f10, $f0
/* 26BC */ lwc1   $f18, 0x8($t4)
/* 26C0 */ lw     $gp, 0x28($sp)
/* 26C4 */ lw     $t9, GOT_page1($gp)
/* 26C8 */ add.s  $f4, $f16, $f18
/* 26CC */ addiu  $t9, $t9, %lo(Tricky_turnToMovement)
/* 26D0 */ swc1   $f4, 0xC($a0)
/* 26D4 */ lwc1   $f6, 0x34($s0)
/* 26D8 */ lw     $t5, 0x5E4($s0)
/* 26DC */ mul.s  $f8, $f6, $f0
/* 26E0 */ lwc1   $f10, 0x10($t5)
/* 26E4 */ add.s  $f16, $f8, $f10
/* 26E8 */ jalr   $t9
/* 26EC */ swc1   $f16, 0x14($a0)
/* 26F0 */ lw     $a0, 0x28($s0)
/* 26F4 */ lw     $gp, 0x28($sp)
/* 26F8 */ lw     $t6, 0x68($a0)
/* 26FC */ lw     $t7, 0x0($t6)
/* 2700 */ lw     $t9, 0x24($t7)
/* 2704 */ jalr   $t9
/* 2708 */ nop
/* 270C */ beqz   $v0, .L2914
/* 2710 */ lw     $gp, 0x28($sp)
/* 2714 */ lw     $t0, 0x5E8($s0)
/* 2718 */ or     $v1, $zero, $zero
/* 271C */ addiu  $a0, $zero, 0x10
/* 2720 */ or     $a1, $t0, $zero
.L2724:
/* 2724 */ lw     $v0, 0x1C($a1)
/* 2728 */ addiu  $v1, $v1, 0x4
/* 272C */ bltz   $v0, .L2770
/* 2730 */ nop
/* 2734 */ lw     $t8, 0x5E4($s0)
/* 2738 */ lw     $t1, 0x14($t8)
/* 273C */ beq    $t1, $v0, .L2770
/* 2740 */ nop
/* 2744 */ lw     $t2, GOT_gDLL_curves($gp)
/* 2748 */ sw     $t0, 0x5E4($s0)
/* 274C */ lw     $a0, 0x1C($a1)
/* 2750 */ lw     $t2, 0x0($t2)
/* 2754 */ lw     $t3, 0x0($t2)
/* 2758 */ lw     $t9, 0x1C($t3)  # gDLL_curves[6]
/* 275C */ jalr   $t9
/* 2760 */ nop
/* 2764 */ lw     $gp, 0x28($sp)
/* 2768 */ b      .L2778
/* 276C */ sw     $v0, 0x5E8($s0)
.L2770:
/* 2770 */ bne    $v1, $a0, .L2724
/* 2774 */ addiu  $a1, $a1, 0x4
.L2778:
/* 2778 */ lw     $t4, GOT_gDLL_amsfx($gp)
/* 277C */ lw     $a0, 0x5F0($s0)
/* 2780 */ lw     $t4, 0x0($t4)
/* 2784 */ lw     $t5, 0x0($t4)
/* 2788 */ lw     $t9, 0x1C($t5)  # gDLL_amsfx[6]
/* 278C */ jalr   $t9
/* 2790 */ nop
/* 2794 */ lw     $gp, 0x28($sp)
/* 2798 */ addiu  $t6, $zero, 0x5
/* 279C */ b      .L2914
/* 27A0 */ sb     $t6, 0x1A($s0)
.L27A4:
/* 27A4 */ lw     $t9, GOT_text($gp)
/* 27A8 */ lw     $a3, 0x5E8($s0)
/* 27AC */ lw     $a0, 0x40($sp)
/* 27B0 */ addiu  $t9, $t9, %lo(Tricky_walkStraight)
/* 27B4 */ lui    $a1, 0x4020
/* 27B8 */ or     $a2, $s0, $zero
/* 27BC */ jalr   $t9
/* 27C0 */ addiu  $a3, $a3, 0x8
/* 27C4 */ bnez   $v0, .L2914
/* 27C8 */ lw     $gp, 0x28($sp)
/* 27CC */ lw     $t0, 0x5E8($s0)
/* 27D0 */ or     $v1, $zero, $zero
/* 27D4 */ addiu  $a0, $zero, 0x10
/* 27D8 */ or     $a1, $t0, $zero
.L27DC:
/* 27DC */ lw     $v0, 0x1C($a1)
/* 27E0 */ addiu  $v1, $v1, 0x4
/* 27E4 */ bltz   $v0, .L2828
/* 27E8 */ nop
/* 27EC */ lw     $t7, 0x5E4($s0)
/* 27F0 */ lw     $t8, 0x14($t7)
/* 27F4 */ beq    $t8, $v0, .L2828
/* 27F8 */ nop
/* 27FC */ lw     $t1, GOT_gDLL_curves($gp)
/* 2800 */ sw     $t0, 0x5E4($s0)
/* 2804 */ lw     $a0, 0x1C($a1)
/* 2808 */ lw     $t1, 0x0($t1)
/* 280C */ lw     $t2, 0x0($t1)
/* 2810 */ lw     $t9, 0x1C($t2)  # gDLL_curves[6]
/* 2814 */ jalr   $t9
/* 2818 */ nop
/* 281C */ lw     $gp, 0x28($sp)
/* 2820 */ b      .L2830
/* 2824 */ sw     $v0, 0x5E8($s0)
.L2828:
/* 2828 */ bne    $v1, $a0, .L27DC
/* 282C */ addiu  $a1, $a1, 0x4
.L2830:
/* 2830 */ addiu  $t3, $zero, 0x6
/* 2834 */ b      .L2914
/* 2838 */ sb     $t3, 0x1A($s0)
.L283C:
/* 283C */ lw     $t9, GOT_text($gp)
/* 2840 */ lw     $a3, 0x5E8($s0)
/* 2844 */ lw     $a0, 0x40($sp)
/* 2848 */ addiu  $t9, $t9, %lo(Tricky_walkStraight)
/* 284C */ lui    $a1, 0x4020
/* 2850 */ or     $a2, $s0, $zero
/* 2854 */ jalr   $t9
/* 2858 */ addiu  $a3, $a3, 0x8
/* 285C */ bnez   $v0, .L2914
/* 2860 */ lw     $gp, 0x28($sp)
/* 2864 */ lw     $t9, GOT_page1($gp)
/* 2868 */ lw     $a0, 0x40($sp)
/* 286C */ or     $a1, $s0, $zero
/* 2870 */ addiu  $t9, $t9, %lo(Tricky_stand)
/* 2874 */ jalr   $t9
/* 2878 */ nop
/* 287C */ lw     $t4, 0x4C($s0)
/* 2880 */ addiu  $at, $zero, -0x2011
/* 2884 */ lw     $gp, 0x28($sp)
/* 2888 */ addiu  $t6, $zero, 0x7
/* 288C */ and    $t5, $t4, $at
/* 2890 */ sw     $t5, 0x4C($s0)
/* 2894 */ b      .L2914
/* 2898 */ sb     $t6, 0x1A($s0)
.L289C:
/* 289C */ lw     $t7, GOT_gDLL_walkgroups($gp)
/* 28A0 */ lw     $a0, 0x40($sp)
/* 28A4 */ or     $a1, $zero, $zero
/* 28A8 */ lw     $t7, 0x0($t7)
/* 28AC */ addiu  $a0, $a0, 0xC
/* 28B0 */ lw     $t8, 0x0($t7)
/* 28B4 */ lw     $t9, 0x8($t8)  # gDLL_walkgroups[1]
/* 28B8 */ jalr   $t9
/* 28BC */ nop
/* 28C0 */ lw     $gp, 0x28($sp)
/* 28C4 */ sw     $v0, 0x30($sp)
/* 28C8 */ lw     $a0, 0x8($s0)
/* 28CC */ lw     $t1, GOT_gDLL_walkgroups($gp)
/* 28D0 */ or     $a1, $zero, $zero
/* 28D4 */ addiu  $a0, $a0, 0xC
/* 28D8 */ lw     $t1, 0x0($t1)
/* 28DC */ lw     $t2, 0x0($t1)
/* 28E0 */ lw     $t9, 0x8($t2)  # gDLL_walkgroups[1]
/* 28E4 */ jalr   $t9
/* 28E8 */ nop
/* 28EC */ lw     $t3, 0x30($sp)
/* 28F0 */ lw     $gp, 0x28($sp)
/* 28F4 */ bnel   $v0, $t3, .L2918
/* 28F8 */ lw     $ra, 0x2C($sp)
/* 28FC */ lw     $t9, GOT_page1($gp)
/* 2900 */ or     $a0, $s0, $zero
/* 2904 */ addiu  $t9, $t9, %lo(Tricky_resetToFollow)
/* 2908 */ jalr   $t9
/* 290C */ nop
/* 2910 */ lw     $gp, 0x28($sp)
.L2914:
/* 2914 */ lw     $ra, 0x2C($sp)
.L2918:
/* 2918 */ lw     $s0, 0x24($sp)
/* 291C */ addiu  $sp, $sp, 0x40
/* 2920 */ jr     $ra
/* 2924 */ nop

# state 4, never set
glabel Tricky_emptyState4
/* 2928 */ sw     $a0, 0x0($sp)
/* 292C */ sw     $a1, 0x4($sp)
/* 2930 */ jr     $ra
/* 2934 */ nop

# state 5: leaves the walk group to stand at the point, until called back
glabel Tricky_stateDistractStand
/* 2938 */ lui    $gp, 0x0
/* 293C */ ori    $gp, $gp, 0x0
/* 2940 */ nop
/* 2944 */ addiu  $sp, $sp, -0x20
/* 2948 */ sw     $s0, 0x14($sp)
/* 294C */ or     $s0, $a1, $zero
/* 2950 */ sw     $ra, 0x1C($sp)
/* 2954 */ sw     $gp, 0x18($sp)
/* 2958 */ sw     $a0, 0x20($sp)
/* 295C */ lbu    $t6, 0x1A($s0)
/* 2960 */ sltiu  $at, $t6, 0x5
/* 2964 */ beql   $at, $zero, .L2B40
/* 2968 */ lw     $ra, 0x1C($sp)
/* 296C */ lw     $at, GOT_ro($gp)
/* 2970 */ sll    $t6, $t6, 2
/* 2974 */ addu   $at, $at, $t6
/* 2978 */ lw     $t6, %lo(jtbl_984)($at)
/* 297C */ addu   $t6, $t6, $gp
/* 2980 */ jr     $t6
/* 2984 */ nop
.L2988:
/* 2988 */ lw     $t8, GOT_gDLL_curves($gp)
/* 298C */ lw     $t7, 0x5E8($s0)
/* 2990 */ lw     $t8, 0x0($t8)
/* 2994 */ lw     $a0, 0x1C($t7)
/* 2998 */ lw     $t9, 0x0($t8)
/* 299C */ lw     $t9, 0x1C($t9)  # gDLL_curves[6]
/* 29A0 */ jalr   $t9
/* 29A4 */ nop
/* 29A8 */ lw     $gp, 0x18($sp)
/* 29AC */ sw     $v0, 0x5EC($s0)
/* 29B0 */ or     $a0, $s0, $zero
/* 29B4 */ lw     $t9, GOT_page1($gp)
/* 29B8 */ addiu  $a1, $v0, 0x8
/* 29BC */ addiu  $t9, $t9, %lo(Tricky_setTargetPlace)
/* 29C0 */ jalr   $t9
/* 29C4 */ nop
/* 29C8 */ lw     $gp, 0x18($sp)
/* 29CC */ addiu  $t0, $zero, 0x1
/* 29D0 */ sb     $t0, 0x1A($s0)
.L29D4:
/* 29D4 */ lw     $t1, GOT_gDLL_walkgroups($gp)
/* 29D8 */ lw     $a0, 0x20($sp)
/* 29DC */ or     $a1, $zero, $zero
/* 29E0 */ lw     $t1, 0x0($t1)
/* 29E4 */ addiu  $a0, $a0, 0xC
/* 29E8 */ lw     $t2, 0x0($t1)
/* 29EC */ lw     $t9, 0x8($t2)  # gDLL_walkgroups[1]
/* 29F0 */ jalr   $t9
/* 29F4 */ nop
/* 29F8 */ lw     $t3, 0x5EC($s0)
/* 29FC */ lw     $gp, 0x18($sp)
/* 2A00 */ addiu  $t5, $zero, 0x2
/* 2A04 */ lbu    $t4, 0x3($t3)
/* 2A08 */ bne    $v0, $t4, .L2A18
/* 2A0C */ nop
/* 2A10 */ b      .L2A38
/* 2A14 */ sb     $t5, 0x1A($s0)
.L2A18:
/* 2A18 */ lw     $t9, GOT_text($gp)
/* 2A1C */ lw     $a0, 0x20($sp)
/* 2A20 */ lui    $a1, 0x40A0
/* 2A24 */ addiu  $t9, $t9, %lo(Tricky_moveToTarget)
/* 2A28 */ jalr   $t9
/* 2A2C */ or     $a2, $s0, $zero
/* 2A30 */ b      .L2B3C
/* 2A34 */ lw     $gp, 0x18($sp)
.L2A38:
/* 2A38 */ lw     $t9, GOT_text($gp)
/* 2A3C */ lw     $a3, 0x5E8($s0)
/* 2A40 */ lw     $a0, 0x20($sp)
/* 2A44 */ addiu  $t9, $t9, %lo(Tricky_walkStraight)
/* 2A48 */ lui    $a1, 0x4020
/* 2A4C */ or     $a2, $s0, $zero
/* 2A50 */ jalr   $t9
/* 2A54 */ addiu  $a3, $a3, 0x8
/* 2A58 */ bnez   $v0, .L2A80
/* 2A5C */ lw     $gp, 0x18($sp)
/* 2A60 */ lw     $t6, 0x4C($s0)
/* 2A64 */ mtc1   $zero, $f4
/* 2A68 */ addiu  $t8, $zero, 0x3
/* 2A6C */ ori    $t7, $t6, 0x10
/* 2A70 */ sw     $t7, 0x4C($s0)
/* 2A74 */ sb     $t8, 0x1A($s0)
/* 2A78 */ b      .L2ABC
/* 2A7C */ swc1   $f4, 0x5F0($s0)
.L2A80:
/* 2A80 */ lw     $t0, GOT_gDLL_walkgroups($gp)
/* 2A84 */ lw     $a0, 0x20($sp)
/* 2A88 */ or     $a1, $zero, $zero
/* 2A8C */ lw     $t0, 0x0($t0)
/* 2A90 */ addiu  $a0, $a0, 0xC
/* 2A94 */ lw     $t1, 0x0($t0)
/* 2A98 */ lw     $t9, 0x8($t1)  # gDLL_walkgroups[1]
/* 2A9C */ jalr   $t9
/* 2AA0 */ nop
/* 2AA4 */ bnez   $v0, .L2B3C
/* 2AA8 */ lw     $gp, 0x18($sp)
/* 2AAC */ lw     $t2, 0x4C($s0)
/* 2AB0 */ ori    $t3, $t2, 0x10
/* 2AB4 */ b      .L2B3C
/* 2AB8 */ sw     $t3, 0x4C($s0)
.L2ABC:
/* 2ABC */ lw     $t4, 0x4C($s0)
/* 2AC0 */ addiu  $t6, $zero, 0x4
/* 2AC4 */ sb     $t6, 0x1A($s0)
/* 2AC8 */ ori    $t5, $t4, 0x4010
/* 2ACC */ b      .L2B3C
/* 2AD0 */ sw     $t5, 0x4C($s0)
.L2AD4:
/* 2AD4 */ lw     $t9, GOT_text($gp)
/* 2AD8 */ lw     $a3, 0x5EC($s0)
/* 2ADC */ lw     $a0, 0x20($sp)
/* 2AE0 */ addiu  $t9, $t9, %lo(Tricky_walkStraight)
/* 2AE4 */ lui    $a1, 0x4020
/* 2AE8 */ or     $a2, $s0, $zero
/* 2AEC */ jalr   $t9
/* 2AF0 */ addiu  $a3, $a3, 0x8
/* 2AF4 */ lw     $gp, 0x18($sp)
/* 2AF8 */ lw     $a0, 0x20($sp)
/* 2AFC */ or     $a1, $zero, $zero
/* 2B00 */ lw     $t7, GOT_gDLL_walkgroups($gp)
/* 2B04 */ addiu  $a0, $a0, 0xC
/* 2B08 */ lw     $t7, 0x0($t7)
/* 2B0C */ lw     $t8, 0x0($t7)
/* 2B10 */ lw     $t9, 0x8($t8)  # gDLL_walkgroups[1]
/* 2B14 */ jalr   $t9
/* 2B18 */ nop
/* 2B1C */ beqz   $v0, .L2B3C
/* 2B20 */ lw     $gp, 0x18($sp)
/* 2B24 */ lw     $t9, GOT_page1($gp)
/* 2B28 */ or     $a0, $s0, $zero
/* 2B2C */ addiu  $t9, $t9, %lo(Tricky_resetToFollow)
/* 2B30 */ jalr   $t9
/* 2B34 */ nop
/* 2B38 */ lw     $gp, 0x18($sp)
.L2B3C:
/* 2B3C */ lw     $ra, 0x1C($sp)
.L2B40:
/* 2B40 */ lw     $s0, 0x14($sp)
/* 2B44 */ addiu  $sp, $sp, 0x20
/* 2B48 */ jr     $ra
/* 2B4C */ nop

# state 6: goes to the point and plays sequence 4 there
glabel Tricky_stateDistractSequence
/* 2B50 */ lui    $gp, 0x0
/* 2B54 */ ori    $gp, $gp, 0x0
/* 2B58 */ nop
/* 2B5C */ addiu  $sp, $sp, -0x20
/* 2B60 */ sw     $s0, 0x14($sp)
/* 2B64 */ or     $s0, $a1, $zero
/* 2B68 */ sw     $ra, 0x1C($sp)
/* 2B6C */ sw     $gp, 0x18($sp)
/* 2B70 */ sw     $a0, 0x20($sp)
/* 2B74 */ lbu    $v0, 0x1A($s0)
/* 2B78 */ addiu  $at, $zero, 0x1
/* 2B7C */ beqz   $v0, .L2BA4
/* 2B80 */ nop
/* 2B84 */ beq    $v0, $at, .L2BC8
/* 2B88 */ addiu  $at, $zero, 0x3
/* 2B8C */ beq    $v0, $at, .L2BF8
/* 2B90 */ addiu  $at, $zero, 0x4
/* 2B94 */ beq    $v0, $at, .L2C38
/* 2B98 */ nop
/* 2B9C */ b      .L2C54
/* 2BA0 */ lw     $ra, 0x1C($sp)
.L2BA4:
/* 2BA4 */ lw     $t9, GOT_page1($gp)
/* 2BA8 */ lw     $a1, 0x5E8($s0)
/* 2BAC */ or     $a0, $s0, $zero
/* 2BB0 */ addiu  $t9, $t9, %lo(Tricky_setTargetPlace)
/* 2BB4 */ jalr   $t9
/* 2BB8 */ addiu  $a1, $a1, 0x8
/* 2BBC */ lw     $gp, 0x18($sp)
/* 2BC0 */ addiu  $t6, $zero, 0x1
/* 2BC4 */ sb     $t6, 0x1A($s0)
.L2BC8:
/* 2BC8 */ lw     $t9, GOT_text($gp)
/* 2BCC */ lw     $a0, 0x20($sp)
/* 2BD0 */ lui    $a1, 0x40A0
/* 2BD4 */ addiu  $t9, $t9, %lo(Tricky_moveToTarget)
/* 2BD8 */ jalr   $t9
/* 2BDC */ or     $a2, $s0, $zero
/* 2BE0 */ bnez   $v0, .L2C50
/* 2BE4 */ lw     $gp, 0x18($sp)
/* 2BE8 */ mtc1   $zero, $f4
/* 2BEC */ addiu  $t7, $zero, 0x3
/* 2BF0 */ sb     $t7, 0x1A($s0)
/* 2BF4 */ swc1   $f4, 0x5F0($s0)
.L2BF8:
/* 2BF8 */ lw     $t8, 0x4C($s0)
/* 2BFC */ lw     $t0, GOT_gDLL_animseq($gp)
/* 2C00 */ addiu  $a0, $zero, 0x4
/* 2C04 */ ori    $t9, $t8, 0x4010
/* 2C08 */ sw     $t9, 0x4C($s0)
/* 2C0C */ lw     $t0, 0x0($t0)
/* 2C10 */ lw     $a1, 0x20($sp)
/* 2C14 */ addiu  $a2, $zero, -0x1
/* 2C18 */ lw     $t1, 0x0($t0)
/* 2C1C */ lw     $t9, 0x48($t1)  # gDLL_animseq[17]
/* 2C20 */ jalr   $t9
/* 2C24 */ nop
/* 2C28 */ lw     $gp, 0x18($sp)
/* 2C2C */ addiu  $t2, $zero, 0x4
/* 2C30 */ b      .L2C50
/* 2C34 */ sb     $t2, 0x1A($s0)
.L2C38:
/* 2C38 */ lw     $t9, GOT_page1($gp)
/* 2C3C */ or     $a0, $s0, $zero
/* 2C40 */ addiu  $t9, $t9, %lo(Tricky_resetToFollow)
/* 2C44 */ jalr   $t9
/* 2C48 */ nop
/* 2C4C */ lw     $gp, 0x18($sp)
.L2C50:
/* 2C50 */ lw     $ra, 0x1C($sp)
.L2C54:
/* 2C54 */ lw     $s0, 0x14($sp)
/* 2C58 */ addiu  $sp, $sp, 0x20
/* 2C5C */ jr     $ra
/* 2C60 */ nop

# state 7: runs round a circle of route points with voices, until called back
glabel Tricky_stateDistractRun
/* 2C64 */ lui    $gp, 0x0
/* 2C68 */ ori    $gp, $gp, 0x0
/* 2C6C */ nop
/* 2C70 */ addiu  $sp, $sp, -0x48
/* 2C74 */ sw     $s0, 0x14($sp)
/* 2C78 */ or     $s0, $a1, $zero
/* 2C7C */ sw     $ra, 0x1C($sp)
/* 2C80 */ sw     $gp, 0x18($sp)
/* 2C84 */ sw     $a0, 0x48($sp)
/* 2C88 */ lw     $t6, 0x4C($s0)
/* 2C8C */ andi   $t7, $t6, 0x10
/* 2C90 */ beqz   $t7, .L2EE0
/* 2C94 */ nop
/* 2C98 */ lw     $t8, 0x448($s0)
/* 2C9C */ bnel   $t8, $zero, .L2D20
/* 2CA0 */ lw     $t6, 0x3D8($s0)
/* 2CA4 */ lw     $t9, 0x3D8($s0)
/* 2CA8 */ beqz   $t9, .L2D90
/* 2CAC */ nop
/* 2CB0 */ lw     $t0, GOT_gDLL_curves($gp)
/* 2CB4 */ lw     $a0, 0x46C($s0)
/* 2CB8 */ or     $a1, $zero, $zero
/* 2CBC */ lw     $t0, 0x0($t0)
/* 2CC0 */ lw     $t1, 0x0($t0)
/* 2CC4 */ lw     $t9, 0x54($t1)  # gDLL_curves[20]
/* 2CC8 */ jalr   $t9
/* 2CCC */ nop
/* 2CD0 */ lw     $gp, 0x18($sp)
/* 2CD4 */ or     $a0, $v0, $zero
/* 2CD8 */ lw     $t2, GOT_gDLL_curves($gp)
/* 2CDC */ lw     $t2, 0x0($t2)
/* 2CE0 */ lw     $t3, 0x0($t2)
/* 2CE4 */ lw     $t9, 0x1C($t3)  # gDLL_curves[6]
/* 2CE8 */ jalr   $t9
/* 2CEC */ nop
/* 2CF0 */ lw     $gp, 0x18($sp)
/* 2CF4 */ addiu  $a0, $s0, 0x3C8
/* 2CF8 */ or     $a1, $v0, $zero
/* 2CFC */ lw     $t4, GOT_gDLL_walkgroups($gp)
/* 2D00 */ lw     $t4, 0x0($t4)
/* 2D04 */ lw     $t5, 0x0($t4)
/* 2D08 */ lw     $t9, 0x28($t5)  # gDLL_walkgroups[9]
/* 2D0C */ jalr   $t9
/* 2D10 */ nop
/* 2D14 */ b      .L2D90
/* 2D18 */ lw     $gp, 0x18($sp)
/* 2D1C */ lw     $t6, 0x3D8($s0)
.L2D20:
/* 2D20 */ bnez   $t6, .L2D90
/* 2D24 */ nop
/* 2D28 */ lw     $t7, GOT_gDLL_curves($gp)
/* 2D2C */ lw     $a0, 0x46C($s0)
/* 2D30 */ or     $a1, $zero, $zero
/* 2D34 */ lw     $t7, 0x0($t7)
/* 2D38 */ lw     $t8, 0x0($t7)
/* 2D3C */ lw     $t9, 0x60($t8)  # gDLL_curves[23]
/* 2D40 */ jalr   $t9
/* 2D44 */ nop
/* 2D48 */ lw     $gp, 0x18($sp)
/* 2D4C */ or     $a0, $v0, $zero
/* 2D50 */ lw     $t0, GOT_gDLL_curves($gp)
/* 2D54 */ lw     $t0, 0x0($t0)
/* 2D58 */ lw     $t1, 0x0($t0)
/* 2D5C */ lw     $t9, 0x1C($t1)  # gDLL_curves[6]
/* 2D60 */ jalr   $t9
/* 2D64 */ nop
/* 2D68 */ lw     $gp, 0x18($sp)
/* 2D6C */ addiu  $a0, $s0, 0x3C8
/* 2D70 */ or     $a1, $v0, $zero
/* 2D74 */ lw     $t2, GOT_gDLL_walkgroups($gp)
/* 2D78 */ lw     $t2, 0x0($t2)
/* 2D7C */ lw     $t3, 0x0($t2)
/* 2D80 */ lw     $t9, 0x28($t3)  # gDLL_walkgroups[9]
/* 2D84 */ jalr   $t9
/* 2D88 */ nop
/* 2D8C */ lw     $gp, 0x18($sp)
.L2D90:
/* 2D90 */ lw     $t9, GOT_page1($gp)
/* 2D94 */ lw     $at, GOT_ro($gp)
/* 2D98 */ lwc1   $f12, 0x20($s0)
/* 2D9C */ addiu  $t4, $s0, 0x3C8
/* 2DA0 */ addiu  $t9, $t9, %lo(Tricky_speedUp)
/* 2DA4 */ sw     $t4, 0x24($sp)
/* 2DA8 */ addiu  $a2, $s0, 0x20
/* 2DAC */ jalr   $t9
/* 2DB0 */ lwc1   $f14, %lo(ro_998)($at)
/* 2DB4 */ lw     $gp, 0x18($sp)
/* 2DB8 */ lw     $a1, 0x24($sp)
/* 2DBC */ lw     $a0, 0x48($sp)
/* 2DC0 */ lw     $t9, GOT_page1($gp)
/* 2DC4 */ lw     $a2, 0x20($s0)
/* 2DC8 */ addiu  $t9, $t9, %lo(Tricky_advanceCurve)
/* 2DCC */ jalr   $t9
/* 2DD0 */ nop
/* 2DD4 */ lw     $gp, 0x18($sp)
/* 2DD8 */ lw     $a0, 0x48($sp)
/* 2DDC */ addiu  $a1, $s0, 0x430
/* 2DE0 */ lw     $t9, GOT_page1($gp)
/* 2DE4 */ addiu  $t9, $t9, %lo(Tricky_stepTowards)
/* 2DE8 */ jalr   $t9
/* 2DEC */ nop
/* 2DF0 */ lh     $t5, 0x5E4($s0)
/* 2DF4 */ lw     $gp, 0x18($sp)
/* 2DF8 */ beqz   $t5, .L2E44
/* 2DFC */ nop
/* 2E00 */ lw     $t6, GOT_gDLL_walkgroups($gp)
/* 2E04 */ lw     $a0, 0x48($sp)
/* 2E08 */ or     $a1, $zero, $zero
/* 2E0C */ lw     $t6, 0x0($t6)
/* 2E10 */ addiu  $a0, $a0, 0xC
/* 2E14 */ lw     $t7, 0x0($t6)
/* 2E18 */ lw     $t9, 0x8($t7)  # gDLL_walkgroups[1]
/* 2E1C */ jalr   $t9
/* 2E20 */ nop
/* 2E24 */ beqz   $v0, .L2E44
/* 2E28 */ lw     $gp, 0x18($sp)
/* 2E2C */ lw     $t9, GOT_page1($gp)
/* 2E30 */ or     $a0, $s0, $zero
/* 2E34 */ addiu  $t9, $t9, %lo(Tricky_resetToFollow)
/* 2E38 */ jalr   $t9
/* 2E3C */ nop
/* 2E40 */ lw     $gp, 0x18($sp)
.L2E44:
/* 2E44 */ lw     $at, GOT_D_8008C958($gp)
/* 2E48 */ lwc1   $f4, 0x5F0($s0)
/* 2E4C */ mtc1   $zero, $f16
/* 2E50 */ lwc1   $f6, 0x0($at)
/* 2E54 */ sub.s  $f8, $f4, $f6
/* 2E58 */ swc1   $f8, 0x5F0($s0)
/* 2E5C */ lwc1   $f10, 0x5F0($s0)
/* 2E60 */ c.lt.s $f10, $f16
/* 2E64 */ nop
/* 2E68 */ bc1fl  .L3178
/* 2E6C */ lw     $ra, 0x1C($sp)
/* 2E70 */ lw     $t9, GOT_mathRnd($gp)
/* 2E74 */ addiu  $a0, $zero, 0xC8
/* 2E78 */ addiu  $a1, $zero, 0x258
/* 2E7C */ jalr   $t9
/* 2E80 */ nop
/* 2E84 */ mtc1   $v0, $f18
/* 2E88 */ lw     $gp, 0x18($sp)
/* 2E8C */ addiu  $a0, $zero, 0x3
/* 2E90 */ cvt.s.w $f4, $f18
/* 2E94 */ addiu  $a1, $zero, 0x5
/* 2E98 */ swc1   $f4, 0x5F0($s0)
/* 2E9C */ lw     $t9, GOT_mathRnd($gp)
/* 2EA0 */ jalr   $t9
/* 2EA4 */ nop
/* 2EA8 */ lw     $gp, 0x18($sp)
/* 2EAC */ sll    $t8, $v0, 2
/* 2EB0 */ subu   $t8, $t8, $v0
/* 2EB4 */ lw     $t0, GOT_data($gp)
/* 2EB8 */ lw     $t9, GOT_page1($gp)
/* 2EBC */ sll    $t8, $t8, 1
/* 2EC0 */ addiu  $t0, $t0, %lo(data_0)
/* 2EC4 */ addiu  $t9, $t9, %lo(Tricky_playVoice)
/* 2EC8 */ addu   $a2, $t8, $t0
/* 2ECC */ lw     $a0, 0x48($sp)
/* 2ED0 */ jalr   $t9
/* 2ED4 */ or     $a1, $s0, $zero
/* 2ED8 */ b      .L3174
/* 2EDC */ lw     $gp, 0x18($sp)
.L2EE0:
/* 2EE0 */ lw     $t9, GOT_text($gp)
/* 2EE4 */ lw     $a0, 0x48($sp)
/* 2EE8 */ lui    $a1, 0x40A0
/* 2EEC */ addiu  $t9, $t9, %lo(Tricky_moveToTarget)
/* 2EF0 */ jalr   $t9
/* 2EF4 */ or     $a2, $s0, $zero
/* 2EF8 */ lw     $gp, 0x18($sp)
/* 2EFC */ lw     $a0, 0x48($sp)
/* 2F00 */ or     $a1, $zero, $zero
/* 2F04 */ lw     $t1, GOT_gDLL_walkgroups($gp)
/* 2F08 */ addiu  $a0, $a0, 0xC
/* 2F0C */ lw     $t1, 0x0($t1)
/* 2F10 */ lw     $t2, 0x0($t1)
/* 2F14 */ lw     $t9, 0x8($t2)  # gDLL_walkgroups[1]
/* 2F18 */ jalr   $t9
/* 2F1C */ nop
/* 2F20 */ lw     $gp, 0x18($sp)
/* 2F24 */ sw     $v0, 0x2C($sp)
/* 2F28 */ lw     $a0, 0x5E8($s0)
/* 2F2C */ lw     $t3, GOT_gDLL_walkgroups($gp)
/* 2F30 */ or     $a1, $zero, $zero
/* 2F34 */ addiu  $a0, $a0, 0x8
/* 2F38 */ lw     $t3, 0x0($t3)
/* 2F3C */ lw     $t4, 0x0($t3)
/* 2F40 */ lw     $t9, 0x8($t4)  # gDLL_walkgroups[1]
/* 2F44 */ jalr   $t9
/* 2F48 */ nop
/* 2F4C */ lw     $t5, 0x2C($sp)
/* 2F50 */ lw     $gp, 0x18($sp)
/* 2F54 */ bnel   $v0, $t5, .L3178
/* 2F58 */ lw     $ra, 0x1C($sp)
/* 2F5C */ lw     $t6, 0x4C($s0)
/* 2F60 */ lw     $t8, GOT_gDLL_curves($gp)
/* 2F64 */ lw     $a0, 0x5E8($s0)
/* 2F68 */ ori    $t7, $t6, 0x10
/* 2F6C */ sw     $t7, 0x4C($s0)
/* 2F70 */ lw     $t8, 0x0($t8)
/* 2F74 */ sw     $a0, 0x44($sp)
/* 2F78 */ or     $a1, $zero, $zero
/* 2F7C */ lw     $t0, 0x0($t8)
/* 2F80 */ lw     $t9, 0x54($t0)  # gDLL_curves[20]
/* 2F84 */ jalr   $t9
/* 2F88 */ nop
/* 2F8C */ lw     $gp, 0x18($sp)
/* 2F90 */ or     $a0, $v0, $zero
/* 2F94 */ lw     $t1, GOT_gDLL_curves($gp)
/* 2F98 */ lw     $t1, 0x0($t1)
/* 2F9C */ lw     $t2, 0x0($t1)
/* 2FA0 */ lw     $t9, 0x1C($t2)  # gDLL_curves[6]
/* 2FA4 */ jalr   $t9
/* 2FA8 */ nop
/* 2FAC */ lw     $gp, 0x18($sp)
/* 2FB0 */ sw     $v0, 0x38($sp)
/* 2FB4 */ lw     $a0, 0x44($sp)
/* 2FB8 */ lw     $t3, GOT_gDLL_curves($gp)
/* 2FBC */ or     $a1, $zero, $zero
/* 2FC0 */ lw     $t3, 0x0($t3)
/* 2FC4 */ lw     $t4, 0x0($t3)
/* 2FC8 */ lw     $t9, 0x60($t4)  # gDLL_curves[23]
/* 2FCC */ jalr   $t9
/* 2FD0 */ nop
/* 2FD4 */ lw     $gp, 0x18($sp)
/* 2FD8 */ or     $a0, $v0, $zero
/* 2FDC */ lw     $t5, GOT_gDLL_curves($gp)
/* 2FE0 */ lw     $t5, 0x0($t5)
/* 2FE4 */ lw     $t6, 0x0($t5)
/* 2FE8 */ lw     $t9, 0x1C($t6)  # gDLL_curves[6]
/* 2FEC */ jalr   $t9
/* 2FF0 */ nop
/* 2FF4 */ lw     $gp, 0x18($sp)
/* 2FF8 */ lw     $a0, 0x48($sp)
/* 2FFC */ lw     $a1, 0x38($sp)
/* 3000 */ lw     $t9, GOT_vec3fDistanceSquaredXZ($gp)
/* 3004 */ addiu  $a0, $a0, 0x18
/* 3008 */ sw     $v0, 0x34($sp)
/* 300C */ sw     $a0, 0x24($sp)
/* 3010 */ jalr   $t9
/* 3014 */ addiu  $a1, $a1, 0x8
/* 3018 */ lw     $gp, 0x18($sp)
/* 301C */ lw     $a1, 0x34($sp)
/* 3020 */ lw     $a0, 0x24($sp)
/* 3024 */ lw     $t9, GOT_vec3fDistanceSquaredXZ($gp)
/* 3028 */ swc1   $f0, 0x28($sp)
/* 302C */ addiu  $a1, $a1, 0x8
/* 3030 */ jalr   $t9
/* 3034 */ nop
/* 3038 */ lwc1   $f6, 0x28($sp)
/* 303C */ lw     $gp, 0x18($sp)
/* 3040 */ lw     $a0, 0x34($sp)
/* 3044 */ c.lt.s $f0, $f6
/* 3048 */ nop
/* 304C */ bc1f   .L30A8
/* 3050 */ nop
/* 3054 */ lw     $t8, GOT_gDLL_curves($gp)
/* 3058 */ lw     $a0, 0x38($sp)
/* 305C */ or     $a1, $zero, $zero
/* 3060 */ lw     $t8, 0x0($t8)
/* 3064 */ sw     $a0, 0x40($sp)
/* 3068 */ lw     $t0, 0x0($t8)
/* 306C */ lw     $t9, 0x54($t0)  # gDLL_curves[20]
/* 3070 */ jalr   $t9
/* 3074 */ nop
/* 3078 */ lw     $gp, 0x18($sp)
/* 307C */ or     $a0, $v0, $zero
/* 3080 */ lw     $t1, GOT_gDLL_curves($gp)
/* 3084 */ lw     $t1, 0x0($t1)
/* 3088 */ lw     $t2, 0x0($t1)
/* 308C */ lw     $t9, 0x1C($t2)  # gDLL_curves[6]
/* 3090 */ jalr   $t9
/* 3094 */ nop
/* 3098 */ lw     $gp, 0x18($sp)
/* 309C */ or     $a3, $v0, $zero
/* 30A0 */ b      .L30F8
/* 30A4 */ sw     $zero, 0x448($s0)
.L30A8:
/* 30A8 */ lw     $t3, GOT_gDLL_curves($gp)
/* 30AC */ sw     $a0, 0x40($sp)
/* 30B0 */ or     $a1, $zero, $zero
/* 30B4 */ lw     $t3, 0x0($t3)
/* 30B8 */ lw     $t4, 0x0($t3)
/* 30BC */ lw     $t9, 0x60($t4)  # gDLL_curves[23]
/* 30C0 */ jalr   $t9
/* 30C4 */ nop
/* 30C8 */ lw     $gp, 0x18($sp)
/* 30CC */ or     $a0, $v0, $zero
/* 30D0 */ lw     $t5, GOT_gDLL_curves($gp)
/* 30D4 */ lw     $t5, 0x0($t5)
/* 30D8 */ lw     $t6, 0x0($t5)
/* 30DC */ lw     $t9, 0x1C($t6)  # gDLL_curves[6]
/* 30E0 */ jalr   $t9
/* 30E4 */ nop
/* 30E8 */ lw     $gp, 0x18($sp)
/* 30EC */ addiu  $t7, $zero, 0x1
/* 30F0 */ or     $a3, $v0, $zero
/* 30F4 */ sw     $t7, 0x448($s0)
.L30F8:
/* 30F8 */ lw     $t8, GOT_gDLL_walkgroups($gp)
/* 30FC */ addiu  $a0, $s0, 0x3C8
/* 3100 */ sw     $a0, 0x24($sp)
/* 3104 */ lw     $t8, 0x0($t8)
/* 3108 */ lw     $a1, 0x44($sp)
/* 310C */ lw     $a2, 0x40($sp)
/* 3110 */ lw     $t0, 0x0($t8)
/* 3114 */ lw     $t9, 0x24($t0)  # gDLL_walkgroups[8]
/* 3118 */ jalr   $t9
/* 311C */ nop
/* 3120 */ lw     $t1, 0x448($s0)
/* 3124 */ lw     $gp, 0x18($sp)
/* 3128 */ lw     $a3, 0x24($sp)
/* 312C */ beqz   $t1, .L3150
/* 3130 */ nop
/* 3134 */ lw     $t9, GOT_curveMoveAdvance($gp)
/* 3138 */ or     $a0, $a3, $zero
/* 313C */ lui    $a1, 0xC120
/* 3140 */ jalr   $t9
/* 3144 */ nop
/* 3148 */ b      .L3168
/* 314C */ lw     $gp, 0x18($sp)
.L3150:
/* 3150 */ lw     $t9, GOT_curveMoveAdvance($gp)
/* 3154 */ or     $a0, $a3, $zero
/* 3158 */ lui    $a1, 0xC120
/* 315C */ jalr   $t9
/* 3160 */ nop
/* 3164 */ lw     $gp, 0x18($sp)
.L3168:
/* 3168 */ mtc1   $zero, $f8
/* 316C */ nop
/* 3170 */ swc1   $f8, 0x5F0($s0)
.L3174:
/* 3174 */ lw     $ra, 0x1C($sp)
.L3178:
/* 3178 */ lw     $s0, 0x14($sp)
/* 317C */ addiu  $sp, $sp, 0x48
/* 3180 */ jr     $ra
/* 3184 */ nop

# state 8: goes to a TrickyWarp, sinks away and rises at the place of its record
glabel Tricky_stateWarp
/* 3188 */ lui    $gp, 0x0
/* 318C */ ori    $gp, $gp, 0x0
/* 3190 */ nop
/* 3194 */ addiu  $sp, $sp, -0x40
/* 3198 */ sw     $s1, 0x2C($sp)
/* 319C */ sw     $s0, 0x28($sp)
/* 31A0 */ or     $s0, $a1, $zero
/* 31A4 */ or     $s1, $a0, $zero
/* 31A8 */ sw     $ra, 0x34($sp)
/* 31AC */ sw     $gp, 0x30($sp)
/* 31B0 */ lw     $t6, 0x4C($s0)
/* 31B4 */ andi   $t7, $t6, 0x10
/* 31B8 */ beqz   $t7, .L3390
/* 31BC */ nop
/* 31C0 */ lbu    $v0, 0x1A($s0)
/* 31C4 */ addiu  $at, $zero, 0x2
/* 31C8 */ beq    $v0, $at, .L3290
/* 31CC */ addiu  $at, $zero, 0x3
/* 31D0 */ beq    $v0, $at, .L31E8
/* 31D4 */ addiu  $at, $zero, 0x4
/* 31D8 */ beq    $v0, $at, .L331C
/* 31DC */ nop
/* 31E0 */ b      .L3540
/* 31E4 */ nop
.L31E8:
/* 31E8 */ lw     $v0, 0x64($s1)
/* 31EC */ lui    $at, 0x41A0
/* 31F0 */ mtc1   $at, $f0
/* 31F4 */ lw     $t8, 0x30($v0)
/* 31F8 */ lw     $at, GOT_ro($gp)
/* 31FC */ addiu  $t0, $zero, 0x4
/* 3200 */ ori    $t9, $t8, 0x1000
/* 3204 */ sw     $t9, 0x30($v0)
/* 3208 */ lwc1   $f4, %lo(ro_99C)($at)
/* 320C */ lw     $at, GOT_D_8008C958($gp)
/* 3210 */ lwc1   $f10, 0x5E4($s0)
/* 3214 */ lwc1   $f6, 0x0($at)
/* 3218 */ lui    $at, 0x41F0
/* 321C */ mul.s  $f8, $f4, $f6
/* 3220 */ add.s  $f16, $f10, $f8
/* 3224 */ swc1   $f16, 0x5E4($s0)
/* 3228 */ lwc1   $f18, 0x5E4($s0)
/* 322C */ c.lt.s $f0, $f18
/* 3230 */ nop
/* 3234 */ bc1f   .L3540
/* 3238 */ nop
/* 323C */ mtc1   $at, $f4
/* 3240 */ lw     $t1, GOT_gDLL_amsfx($gp)
/* 3244 */ swc1   $f0, 0x5E4($s0)
/* 3248 */ sb     $t0, 0x1A($s0)
/* 324C */ swc1   $f4, 0x5F0($s0)
/* 3250 */ lw     $t1, 0x0($t1)
/* 3254 */ lw     $a0, 0x5F4($s0)
/* 3258 */ lw     $t2, 0x0($t1)
/* 325C */ lw     $t9, 0x1C($t2)  # gDLL_amsfx[6]
/* 3260 */ jalr   $t9
/* 3264 */ nop
/* 3268 */ lw     $v0, 0x5E8($s0)
/* 326C */ lw     $gp, 0x30($sp)
/* 3270 */ lwc1   $f6, 0x8($v0)
/* 3274 */ swc1   $f6, 0xC($s1)
/* 3278 */ lwc1   $f10, 0xC($v0)
/* 327C */ swc1   $f10, 0x10($s1)
/* 3280 */ lwc1   $f8, 0x10($v0)
/* 3284 */ swc1   $f8, 0x14($s1)
/* 3288 */ b      .L3540
/* 328C */ sb     $zero, 0x323($s0)
.L3290:
/* 3290 */ lw     $at, GOT_ro($gp)
/* 3294 */ lwc1   $f6, 0x5E4($s0)
/* 3298 */ lwc1   $f16, %lo(ro_9A0)($at)
/* 329C */ lw     $at, GOT_D_8008C958($gp)
/* 32A0 */ lwc1   $f18, 0x0($at)
/* 32A4 */ lui    $at, 0xC0A0
/* 32A8 */ mul.s  $f4, $f16, $f18
/* 32AC */ mtc1   $at, $f16
/* 32B0 */ sub.s  $f10, $f6, $f4
/* 32B4 */ swc1   $f10, 0x5E4($s0)
/* 32B8 */ lwc1   $f8, 0x5E4($s0)
/* 32BC */ c.lt.s $f8, $f16
/* 32C0 */ nop
/* 32C4 */ bc1f   .L3540
/* 32C8 */ nop
/* 32CC */ lw     $t9, GOT_page1($gp)
/* 32D0 */ or     $a0, $s0, $zero
/* 32D4 */ addiu  $t9, $t9, %lo(Tricky_resetToFollow)
/* 32D8 */ jalr   $t9
/* 32DC */ nop
/* 32E0 */ lw     $gp, 0x30($sp)
/* 32E4 */ lw     $a0, 0x5F4($s0)
/* 32E8 */ lw     $t3, GOT_gDLL_amsfx($gp)
/* 32EC */ lw     $t3, 0x0($t3)
/* 32F0 */ lw     $t4, 0x0($t3)
/* 32F4 */ lw     $t9, 0x1C($t4)  # gDLL_amsfx[6]
/* 32F8 */ jalr   $t9
/* 32FC */ nop
/* 3300 */ lw     $v0, 0x64($s1)
/* 3304 */ addiu  $at, $zero, -0x1001
/* 3308 */ lw     $gp, 0x30($sp)
/* 330C */ lw     $t5, 0x30($v0)
/* 3310 */ and    $t6, $t5, $at
/* 3314 */ b      .L3540
/* 3318 */ sw     $t6, 0x30($v0)
.L331C:
/* 331C */ lw     $at, GOT_D_8008C958($gp)
/* 3320 */ lwc1   $f18, 0x5F0($s0)
/* 3324 */ mtc1   $zero, $f10
/* 3328 */ lwc1   $f6, 0x0($at)
/* 332C */ addiu  $t7, $zero, 0x2
/* 3330 */ sub.s  $f4, $f18, $f6
/* 3334 */ swc1   $f4, 0x5F0($s0)
/* 3338 */ lwc1   $f8, 0x5F0($s0)
/* 333C */ c.le.s $f8, $f10
/* 3340 */ nop
/* 3344 */ bc1f   .L3540
/* 3348 */ nop
/* 334C */ lw     $t8, GOT_gDLL_amsfx($gp)
/* 3350 */ sb     $t7, 0x1A($s0)
/* 3354 */ sw     $zero, 0x18($sp)
/* 3358 */ lw     $t8, 0x0($t8)
/* 335C */ sw     $zero, 0x14($sp)
/* 3360 */ sw     $zero, 0x10($sp)
/* 3364 */ lw     $t0, 0x0($t8)
/* 3368 */ or     $a0, $s1, $zero
/* 336C */ addiu  $a1, $zero, 0x4BB
/* 3370 */ lw     $t9, 0xC($t0)  # gDLL_amsfx[2]
/* 3374 */ addiu  $a2, $zero, 0x7F
/* 3378 */ or     $a3, $zero, $zero
/* 337C */ jalr   $t9
/* 3380 */ nop
/* 3384 */ lw     $gp, 0x30($sp)
/* 3388 */ b      .L3540
/* 338C */ sw     $v0, 0x5F4($s0)
.L3390:
/* 3390 */ lw     $t9, GOT_text($gp)
/* 3394 */ or     $a0, $s1, $zero
/* 3398 */ lui    $a1, 0x40A0
/* 339C */ addiu  $t9, $t9, %lo(Tricky_moveToTarget)
/* 33A0 */ jalr   $t9
/* 33A4 */ or     $a2, $s0, $zero
/* 33A8 */ bnez   $v0, .L354C
/* 33AC */ lw     $gp, 0x30($sp)
/* 33B0 */ lui    $at, 0xC0A0
/* 33B4 */ lw     $v1, 0x28($s0)
/* 33B8 */ mtc1   $at, $f16
/* 33BC */ lw     $at, GOT_ro($gp)
/* 33C0 */ lw     $v0, 0x4C($v1)
/* 33C4 */ swc1   $f16, 0x5E4($s0)
/* 33C8 */ lw     $t9, GOT_page1($gp)
/* 33CC */ lwc1   $f18, %lo(ro_9A4)($at)
/* 33D0 */ or     $a0, $s1, $zero
/* 33D4 */ addiu  $t9, $t9, %lo(Tricky_stand)
/* 33D8 */ swc1   $f18, 0x5EC($s0)
/* 33DC */ or     $a1, $s0, $zero
/* 33E0 */ jalr   $t9
/* 33E4 */ sw     $v0, 0x38($sp)
/* 33E8 */ lbu    $t1, 0x1A($s0)
/* 33EC */ lw     $gp, 0x30($sp)
/* 33F0 */ lw     $v0, 0x38($sp)
/* 33F4 */ bnez   $t1, .L34EC
/* 33F8 */ addiu  $a0, $s1, 0x18
/* 33FC */ lw     $t9, GOT_vec3fDistanceSquaredXZ($gp)
/* 3400 */ lw     $a1, 0x28($s0)
/* 3404 */ sw     $v0, 0x38($sp)
/* 3408 */ jalr   $t9
/* 340C */ addiu  $a1, $a1, 0x18
/* 3410 */ lui    $at, 0x43C8
/* 3414 */ mtc1   $at, $f6
/* 3418 */ lw     $gp, 0x30($sp)
/* 341C */ lw     $v0, 0x38($sp)
/* 3420 */ c.lt.s $f6, $f0
/* 3424 */ or     $a3, $zero, $zero
/* 3428 */ or     $a1, $zero, $zero
/* 342C */ or     $a2, $zero, $zero
/* 3430 */ bc1f   .L347C
/* 3434 */ nop
/* 3438 */ lw     $t9, GOT_trackFindRecord($gp)
/* 343C */ lw     $a0, 0x1C($v0)
/* 3440 */ sw     $zero, 0x10($sp)
/* 3444 */ or     $a1, $zero, $zero
/* 3448 */ jalr   $t9
/* 344C */ or     $a2, $zero, $zero
/* 3450 */ lw     $gp, 0x30($sp)
/* 3454 */ or     $a0, $s0, $zero
/* 3458 */ addiu  $a1, $v0, 0x8
/* 345C */ lw     $t9, GOT_page1($gp)
/* 3460 */ addiu  $t9, $t9, %lo(Tricky_setTargetPlace)
/* 3464 */ jalr   $t9
/* 3468 */ nop
/* 346C */ lw     $gp, 0x30($sp)
/* 3470 */ addiu  $t2, $zero, 0x1
/* 3474 */ b      .L3540
/* 3478 */ sb     $t2, 0x1A($s0)
.L347C:
/* 347C */ lw     $t9, GOT_trackFindRecord($gp)
/* 3480 */ lw     $a0, 0x1C($v0)
/* 3484 */ sw     $zero, 0x10($sp)
/* 3488 */ jalr   $t9
/* 348C */ or     $a3, $zero, $zero
/* 3490 */ lw     $gp, 0x30($sp)
/* 3494 */ lw     $t3, 0x4C($s0)
/* 3498 */ addiu  $t5, $zero, 0x3
/* 349C */ lw     $t6, GOT_gDLL_amsfx($gp)
/* 34A0 */ ori    $t4, $t3, 0x10
/* 34A4 */ sw     $v0, 0x5E8($s0)
/* 34A8 */ sw     $t4, 0x4C($s0)
/* 34AC */ sb     $t5, 0x1A($s0)
/* 34B0 */ lw     $t6, 0x0($t6)
/* 34B4 */ sw     $zero, 0x18($sp)
/* 34B8 */ sw     $zero, 0x14($sp)
/* 34BC */ sw     $zero, 0x10($sp)
/* 34C0 */ lw     $t7, 0x0($t6)
/* 34C4 */ or     $a0, $s1, $zero
/* 34C8 */ addiu  $a1, $zero, 0x4B9
/* 34CC */ lw     $t9, 0xC($t7)  # gDLL_amsfx[2]
/* 34D0 */ addiu  $a2, $zero, 0x7F
/* 34D4 */ or     $a3, $zero, $zero
/* 34D8 */ jalr   $t9
/* 34DC */ nop
/* 34E0 */ lw     $gp, 0x30($sp)
/* 34E4 */ b      .L3540
/* 34E8 */ sw     $v0, 0x5F4($s0)
.L34EC:
/* 34EC */ lw     $t8, 0x4C($s0)
/* 34F0 */ lw     $t2, GOT_gDLL_amsfx($gp)
/* 34F4 */ addiu  $t1, $zero, 0x3
/* 34F8 */ ori    $t0, $t8, 0x10
/* 34FC */ sw     $v0, 0x5E8($s0)
/* 3500 */ sw     $t0, 0x4C($s0)
/* 3504 */ sb     $t1, 0x1A($s0)
/* 3508 */ lw     $t2, 0x0($t2)
/* 350C */ sw     $zero, 0x18($sp)
/* 3510 */ sw     $zero, 0x14($sp)
/* 3514 */ sw     $zero, 0x10($sp)
/* 3518 */ lw     $t3, 0x0($t2)
/* 351C */ or     $a0, $s1, $zero
/* 3520 */ addiu  $a1, $zero, 0x4B9
/* 3524 */ lw     $t9, 0xC($t3)  # gDLL_amsfx[2]
/* 3528 */ addiu  $a2, $zero, 0x7F
/* 352C */ or     $a3, $zero, $zero
/* 3530 */ jalr   $t9
/* 3534 */ nop
/* 3538 */ lw     $gp, 0x30($sp)
/* 353C */ sw     $v0, 0x5F4($s0)
.L3540:
/* 3540 */ lw     $at, GOT_ro($gp)
/* 3544 */ lwc1   $f4, %lo(ro_9A8)($at)
/* 3548 */ swc1   $f4, 0x38($s0)
.L354C:
/* 354C */ lw     $ra, 0x34($sp)
/* 3550 */ lw     $s0, 0x28($sp)
/* 3554 */ lw     $s1, 0x2C($sp)
/* 3558 */ jr     $ra
/* 355C */ addiu  $sp, $sp, 0x40

# state 9, never set
glabel Tricky_emptyState9
/* 3560 */ sw     $a0, 0x0($sp)
/* 3564 */ sw     $a1, 0x4($sp)
/* 3568 */ jr     $ra
/* 356C */ nop

# flame on at a quarter of the animation, asks the target if it burns, off at 80 percent
glabel Tricky_updateFlame
/* 3570 */ lui    $gp, 0x0
/* 3574 */ ori    $gp, $gp, 0x0
/* 3578 */ nop
/* 357C */ addiu  $sp, $sp, -0x20
/* 3580 */ sw     $ra, 0x1C($sp)
/* 3584 */ sw     $gp, 0x18($sp)
/* 3588 */ or     $a3, $a0, $zero
/* 358C */ or     $a2, $a1, $zero
/* 3590 */ lui    $at, 0x3E80
/* 3594 */ mtc1   $at, $f4
/* 3598 */ lwc1   $f0, 0x98($a3)
/* 359C */ c.lt.s $f4, $f0
/* 35A0 */ nop
/* 35A4 */ bc1fl  .L3654
/* 35A8 */ addiu  $v0, $zero, 0x1
/* 35AC */ lw     $t6, 0x4C($a2)
/* 35B0 */ andi   $t7, $t6, 0x800
/* 35B4 */ bnel   $t7, $zero, .L35E0
/* 35B8 */ lw     $v0, 0x5FC($a2)
/* 35BC */ lw     $t9, GOT_page1($gp)
/* 35C0 */ or     $a0, $a3, $zero
/* 35C4 */ or     $a1, $a2, $zero
/* 35C8 */ addiu  $t9, $t9, %lo(Tricky_startFlame)
/* 35CC */ jalr   $t9
/* 35D0 */ nop
/* 35D4 */ b      .L3650
/* 35D8 */ lw     $gp, 0x18($sp)
/* 35DC */ lw     $v0, 0x5FC($a2)
.L35E0:
/* 35E0 */ addiu  $a1, $zero, 0x1
/* 35E4 */ beqz   $v0, .L3614
/* 35E8 */ nop
/* 35EC */ lw     $a0, 0x28($a2)
/* 35F0 */ sw     $a3, 0x20($sp)
/* 35F4 */ sw     $a2, 0x24($sp)
/* 35F8 */ jalr   $v0
/* 35FC */ or     $t9, $v0, $zero
/* 3600 */ lw     $gp, 0x18($sp)
/* 3604 */ lw     $a2, 0x24($sp)
/* 3608 */ beqz   $v0, .L3650
/* 360C */ lw     $a3, 0x20($sp)
/* 3610 */ lwc1   $f0, 0x98($a3)
.L3614:
/* 3614 */ lw     $at, GOT_ro($gp)
/* 3618 */ lwc1   $f6, %lo(ro_9AC)($at)
/* 361C */ c.lt.s $f6, $f0
/* 3620 */ nop
/* 3624 */ bc1fl  .L3654
/* 3628 */ addiu  $v0, $zero, 0x1
/* 362C */ lw     $t9, GOT_page1($gp)
/* 3630 */ or     $a0, $a3, $zero
/* 3634 */ or     $a1, $a2, $zero
/* 3638 */ addiu  $t9, $t9, %lo(Tricky_endFlame)
/* 363C */ jalr   $t9
/* 3640 */ nop
/* 3644 */ lw     $gp, 0x18($sp)
/* 3648 */ b      .L3654
/* 364C */ or     $v0, $zero, $zero
.L3650:
/* 3650 */ addiu  $v0, $zero, 0x1
.L3654:
/* 3654 */ lw     $ra, 0x1C($sp)
/* 3658 */ addiu  $sp, $sp, 0x20
/* 365C */ jr     $ra
/* 3660 */ nop

# state 10: goes to an object that burns or melts and breathes fire at it
glabel Tricky_stateFlame
/* 3664 */ lui    $gp, 0x0
/* 3668 */ ori    $gp, $gp, 0x0
/* 366C */ nop
/* 3670 */ addiu  $sp, $sp, -0x28
/* 3674 */ sw     $s1, 0x1C($sp)
/* 3678 */ sw     $s0, 0x18($sp)
/* 367C */ or     $s0, $a1, $zero
/* 3680 */ or     $s1, $a0, $zero
/* 3684 */ sw     $ra, 0x24($sp)
/* 3688 */ sw     $gp, 0x20($sp)
/* 368C */ lbu    $t6, 0x1A($s0)
/* 3690 */ sltiu  $at, $t6, 0x8
/* 3694 */ beql   $at, $zero, .L3A68
/* 3698 */ lw     $ra, 0x24($sp)
/* 369C */ lw     $at, GOT_ro($gp)
/* 36A0 */ sll    $t6, $t6, 2
/* 36A4 */ addu   $at, $at, $t6
/* 36A8 */ lw     $t6, %lo(jtbl_9B0)($at)
/* 36AC */ addu   $t6, $t6, $gp
/* 36B0 */ jr     $t6
/* 36B4 */ nop
.L36B8:
/* 36B8 */ lw     $t7, GOT_gDLL_walkgroups($gp)
/* 36BC */ lw     $a0, 0x8($s0)
/* 36C0 */ addiu  $a1, $zero, -0x1
/* 36C4 */ lw     $t7, 0x0($t7)
/* 36C8 */ addiu  $a2, $zero, 0x4
/* 36CC */ addiu  $a0, $a0, 0xC
/* 36D0 */ lw     $t8, 0x0($t7)
/* 36D4 */ lw     $t9, 0x1C($t8)  # gDLL_walkgroups[6]
/* 36D8 */ jalr   $t9
/* 36DC */ nop
/* 36E0 */ lw     $gp, 0x20($sp)
/* 36E4 */ sw     $v0, 0x5F4($s0)
/* 36E8 */ lbu    $t0, 0x3($v0)
/* 36EC */ beqz   $t0, .L371C
/* 36F0 */ nop
/* 36F4 */ lw     $t9, GOT_page1($gp)
/* 36F8 */ or     $a0, $s0, $zero
/* 36FC */ addiu  $a1, $v0, 0x8
/* 3700 */ addiu  $t9, $t9, %lo(Tricky_setTargetPlace)
/* 3704 */ jalr   $t9
/* 3708 */ nop
/* 370C */ lw     $gp, 0x20($sp)
/* 3710 */ addiu  $t1, $zero, 0x1
/* 3714 */ b      .L3768
/* 3718 */ sb     $t1, 0x1A($s0)
.L371C:
/* 371C */ lw     $t3, GOT_gDLL_curves($gp)
/* 3720 */ lw     $t2, 0x5F4($s0)
/* 3724 */ lw     $t3, 0x0($t3)
/* 3728 */ lw     $a0, 0x1C($t2)
/* 372C */ lw     $t4, 0x0($t3)
/* 3730 */ lw     $t9, 0x1C($t4)  # gDLL_curves[6]
/* 3734 */ jalr   $t9
/* 3738 */ nop
/* 373C */ lw     $gp, 0x20($sp)
/* 3740 */ sw     $v0, 0x5F8($s0)
/* 3744 */ or     $a0, $s0, $zero
/* 3748 */ lw     $t9, GOT_page1($gp)
/* 374C */ addiu  $a1, $v0, 0x8
/* 3750 */ addiu  $t9, $t9, %lo(Tricky_setTargetPlace)
/* 3754 */ jalr   $t9
/* 3758 */ nop
/* 375C */ lw     $gp, 0x20($sp)
/* 3760 */ addiu  $t5, $zero, 0x2
/* 3764 */ sb     $t5, 0x1A($s0)
.L3768:
/* 3768 */ lw     $t9, GOT_text($gp)
/* 376C */ or     $a0, $s1, $zero
/* 3770 */ lui    $a1, 0x40A0
/* 3774 */ addiu  $t9, $t9, %lo(Tricky_moveToTarget)
/* 3778 */ jalr   $t9
/* 377C */ or     $a2, $s0, $zero
/* 3780 */ b      .L3A64
/* 3784 */ lw     $gp, 0x20($sp)
.L3788:
/* 3788 */ lw     $t9, GOT_text($gp)
/* 378C */ or     $a0, $s1, $zero
/* 3790 */ lui    $a1, 0x40A0
/* 3794 */ addiu  $t9, $t9, %lo(Tricky_moveToTarget)
/* 3798 */ jalr   $t9
/* 379C */ or     $a2, $s0, $zero
/* 37A0 */ lw     $gp, 0x20($sp)
/* 37A4 */ addiu  $a0, $s1, 0xC
/* 37A8 */ or     $a1, $zero, $zero
/* 37AC */ lw     $t6, GOT_gDLL_walkgroups($gp)
/* 37B0 */ lw     $t6, 0x0($t6)
/* 37B4 */ lw     $t7, 0x0($t6)
/* 37B8 */ lw     $t9, 0x8($t7)  # gDLL_walkgroups[1]
/* 37BC */ jalr   $t9
/* 37C0 */ nop
/* 37C4 */ lw     $t8, 0x5F8($s0)
/* 37C8 */ lw     $gp, 0x20($sp)
/* 37CC */ addiu  $t1, $zero, 0x1
/* 37D0 */ lbu    $t0, 0x3($t8)
/* 37D4 */ addiu  $t2, $zero, 0x3
/* 37D8 */ bnel   $v0, $t0, .L3A68
/* 37DC */ lw     $ra, 0x24($sp)
/* 37E0 */ sb     $t1, 0x19($s0)
/* 37E4 */ b      .L3A64
/* 37E8 */ sb     $t2, 0x1A($s0)
.L37EC:
/* 37EC */ lw     $t9, GOT_text($gp)
/* 37F0 */ lw     $a3, 0x5F4($s0)
/* 37F4 */ or     $a0, $s1, $zero
/* 37F8 */ addiu  $t9, $t9, %lo(Tricky_walkStraight)
/* 37FC */ lui    $a1, 0x4020
/* 3800 */ or     $a2, $s0, $zero
/* 3804 */ jalr   $t9
/* 3808 */ addiu  $a3, $a3, 0x8
/* 380C */ lw     $gp, 0x20($sp)
/* 3810 */ addiu  $a0, $s1, 0xC
/* 3814 */ or     $a1, $zero, $zero
/* 3818 */ lw     $t3, GOT_gDLL_walkgroups($gp)
/* 381C */ lw     $t3, 0x0($t3)
/* 3820 */ lw     $t4, 0x0($t3)
/* 3824 */ lw     $t9, 0x8($t4)  # gDLL_walkgroups[1]
/* 3828 */ jalr   $t9
/* 382C */ nop
/* 3830 */ bnez   $v0, .L3A64
/* 3834 */ lw     $gp, 0x20($sp)
/* 3838 */ lw     $t5, 0x4C($s0)
/* 383C */ addiu  $t7, $zero, 0x4
/* 3840 */ sb     $t7, 0x1A($s0)
/* 3844 */ ori    $t6, $t5, 0x10
/* 3848 */ b      .L3A64
/* 384C */ sw     $t6, 0x4C($s0)
.L3850:
/* 3850 */ lw     $t9, GOT_text($gp)
/* 3854 */ lw     $a3, 0x5F4($s0)
/* 3858 */ or     $a0, $s1, $zero
/* 385C */ addiu  $t9, $t9, %lo(Tricky_walkStraight)
/* 3860 */ lui    $a1, 0x4020
/* 3864 */ or     $a2, $s0, $zero
/* 3868 */ jalr   $t9
/* 386C */ addiu  $a3, $a3, 0x8
/* 3870 */ bnez   $v0, .L3A64
/* 3874 */ lw     $gp, 0x20($sp)
/* 3878 */ lw     $t9, GOT_objSetAnim($gp)
/* 387C */ or     $a0, $s1, $zero
/* 3880 */ addiu  $a1, $zero, 0x1A
/* 3884 */ addiu  $a2, $zero, 0x0
/* 3888 */ jalr   $t9
/* 388C */ or     $a3, $zero, $zero
/* 3890 */ lw     $gp, 0x20($sp)
/* 3894 */ addiu  $t8, $zero, 0x6
/* 3898 */ lw     $at, GOT_ro($gp)
/* 389C */ lwc1   $f4, %lo(ro_9D0)($at)
/* 38A0 */ sb     $t8, 0x1A($s0)
/* 38A4 */ swc1   $f4, 0x38($s0)
.L38A8:
/* 38A8 */ lw     $t9, GOT_page1($gp)
/* 38AC */ or     $a0, $s1, $zero
/* 38B0 */ lw     $a1, 0x5F4($s0)
/* 38B4 */ addiu  $t9, $t9, %lo(Tricky_turnAlongPoint)
/* 38B8 */ jalr   $t9
/* 38BC */ nop
/* 38C0 */ lw     $gp, 0x20($sp)
/* 38C4 */ or     $a0, $s1, $zero
/* 38C8 */ or     $a1, $s0, $zero
/* 38CC */ lw     $t9, GOT_text($gp)
/* 38D0 */ addiu  $t9, $t9, %lo(Tricky_updateFlame)
/* 38D4 */ jalr   $t9
/* 38D8 */ nop
/* 38DC */ bnez   $v0, .L3A64
/* 38E0 */ lw     $gp, 0x20($sp)
/* 38E4 */ lui    $at, 0x4270
/* 38E8 */ mtc1   $at, $f6
/* 38EC */ addiu  $t0, $zero, 0x7
/* 38F0 */ sb     $t0, 0x1A($s0)
/* 38F4 */ b      .L3A64
/* 38F8 */ swc1   $f6, 0x600($s0)
.L38FC:
/* 38FC */ lw     $t9, GOT_text($gp)
/* 3900 */ or     $a0, $s1, $zero
/* 3904 */ lui    $a1, 0x40A0
/* 3908 */ addiu  $t9, $t9, %lo(Tricky_moveToTarget)
/* 390C */ jalr   $t9
/* 3910 */ or     $a2, $s0, $zero
/* 3914 */ bnez   $v0, .L3A64
/* 3918 */ lw     $gp, 0x20($sp)
/* 391C */ lw     $t9, GOT_objSetAnim($gp)
/* 3920 */ or     $a0, $s1, $zero
/* 3924 */ addiu  $a1, $zero, 0x1A
/* 3928 */ addiu  $a2, $zero, 0x0
/* 392C */ jalr   $t9
/* 3930 */ or     $a3, $zero, $zero
/* 3934 */ lw     $gp, 0x20($sp)
/* 3938 */ lw     $t1, 0x4C($s0)
/* 393C */ lw     $v1, 0x28($s0)
/* 3940 */ lw     $at, GOT_ro($gp)
/* 3944 */ addiu  $t3, $zero, 0x5
/* 3948 */ ori    $t2, $t1, 0x10
/* 394C */ lwc1   $f8, %lo(ro_9D4)($at)
/* 3950 */ sw     $t2, 0x4C($s0)
/* 3954 */ sb     $t3, 0x1A($s0)
/* 3958 */ swc1   $f8, 0x38($s0)
/* 395C */ lwc1   $f16, 0xC($s1)
/* 3960 */ lwc1   $f10, 0xC($v1)
/* 3964 */ sub.s  $f18, $f10, $f16
/* 3968 */ swc1   $f18, 0x30($s0)
/* 396C */ lwc1   $f6, 0x14($s1)
/* 3970 */ lwc1   $f4, 0x14($v1)
/* 3974 */ sub.s  $f8, $f4, $f6
/* 3978 */ b      .L3A64
/* 397C */ swc1   $f8, 0x34($s0)
.L3980:
/* 3980 */ lw     $t9, GOT_page1($gp)
/* 3984 */ or     $a0, $s1, $zero
/* 3988 */ addiu  $t9, $t9, %lo(Tricky_turnToMovement)
/* 398C */ jalr   $t9
/* 3990 */ nop
/* 3994 */ lw     $gp, 0x20($sp)
/* 3998 */ or     $a0, $s1, $zero
/* 399C */ or     $a1, $s0, $zero
/* 39A0 */ lw     $t9, GOT_text($gp)
/* 39A4 */ addiu  $t9, $t9, %lo(Tricky_updateFlame)
/* 39A8 */ jalr   $t9
/* 39AC */ nop
/* 39B0 */ bnez   $v0, .L3A64
/* 39B4 */ lw     $gp, 0x20($sp)
/* 39B8 */ lw     $t9, GOT_page1($gp)
/* 39BC */ or     $a0, $s0, $zero
/* 39C0 */ addiu  $t9, $t9, %lo(Tricky_resetToFollow)
/* 39C4 */ jalr   $t9
/* 39C8 */ nop
/* 39CC */ b      .L3A64
/* 39D0 */ lw     $gp, 0x20($sp)
.L39D4:
/* 39D4 */ lw     $at, GOT_D_8008C958($gp)
/* 39D8 */ lwc1   $f10, 0x600($s0)
/* 39DC */ mtc1   $zero, $f4
/* 39E0 */ lwc1   $f16, 0x0($at)
/* 39E4 */ or     $a0, $s1, $zero
/* 39E8 */ lui    $a1, 0x4020
/* 39EC */ sub.s  $f18, $f10, $f16
/* 39F0 */ swc1   $f18, 0x600($s0)
/* 39F4 */ lwc1   $f6, 0x600($s0)
/* 39F8 */ c.le.s $f6, $f4
/* 39FC */ nop
/* 3A00 */ bc1fl  .L3A68
/* 3A04 */ lw     $ra, 0x24($sp)
/* 3A08 */ lw     $t9, GOT_text($gp)
/* 3A0C */ lw     $a3, 0x5F8($s0)
/* 3A10 */ or     $a2, $s0, $zero
/* 3A14 */ addiu  $t9, $t9, %lo(Tricky_walkStraight)
/* 3A18 */ jalr   $t9
/* 3A1C */ addiu  $a3, $a3, 0x8
/* 3A20 */ lw     $gp, 0x20($sp)
/* 3A24 */ addiu  $a0, $s1, 0xC
/* 3A28 */ or     $a1, $zero, $zero
/* 3A2C */ lw     $t4, GOT_gDLL_walkgroups($gp)
/* 3A30 */ lw     $t4, 0x0($t4)
/* 3A34 */ lw     $t9, 0x0($t4)
/* 3A38 */ lw     $t9, 0x8($t9)  # gDLL_walkgroups[1]
/* 3A3C */ jalr   $t9
/* 3A40 */ nop
/* 3A44 */ beqz   $v0, .L3A64
/* 3A48 */ lw     $gp, 0x20($sp)
/* 3A4C */ lw     $t9, GOT_page1($gp)
/* 3A50 */ or     $a0, $s0, $zero
/* 3A54 */ addiu  $t9, $t9, %lo(Tricky_resetToFollow)
/* 3A58 */ jalr   $t9
/* 3A5C */ nop
/* 3A60 */ lw     $gp, 0x20($sp)
.L3A64:
/* 3A64 */ lw     $ra, 0x24($sp)
.L3A68:
/* 3A68 */ lw     $s0, 0x18($sp)
/* 3A6C */ lw     $s1, 0x1C($sp)
/* 3A70 */ jr     $ra
/* 3A74 */ addiu  $sp, $sp, 0x28

# enemy in the guarded walk group that is nearest to the guard place
glabel Tricky_findEnemyToGuard
/* 3A78 */ lui    $gp, 0x0
/* 3A7C */ ori    $gp, $gp, 0x0
/* 3A80 */ nop
/* 3A84 */ addiu  $sp, $sp, -0x68
/* 3A88 */ sw     $s4, 0x34($sp)
/* 3A8C */ or     $s4, $a0, $zero
/* 3A90 */ sw     $ra, 0x44($sp)
/* 3A94 */ sw     $gp, 0x40($sp)
/* 3A98 */ sw     $s6, 0x3C($sp)
/* 3A9C */ sw     $s5, 0x38($sp)
/* 3AA0 */ sw     $s3, 0x30($sp)
/* 3AA4 */ sw     $s2, 0x2C($sp)
/* 3AA8 */ sw     $s1, 0x28($sp)
/* 3AAC */ sw     $s0, 0x24($sp)
/* 3AB0 */ sdc1   $f22, 0x18($sp)
/* 3AB4 */ sdc1   $f20, 0x10($sp)
/* 3AB8 */ lw     $t9, GOT_objGetGroup($gp)
/* 3ABC */ or     $s2, $zero, $zero
/* 3AC0 */ addiu  $a0, $zero, 0x4
/* 3AC4 */ jalr   $t9
/* 3AC8 */ addiu  $a1, $sp, 0x64
/* 3ACC */ lw     $t6, 0x64($sp)
/* 3AD0 */ lw     $gp, 0x40($sp)
/* 3AD4 */ or     $s5, $v0, $zero
/* 3AD8 */ blez   $t6, .L3BB8
/* 3ADC */ or     $s1, $zero, $zero
/* 3AE0 */ addiu  $s6, $s4, 0x5F4
/* 3AE4 */ lwc1   $f22, 0x58($sp)
/* 3AE8 */ lw     $s3, GOT_gDLL_walkgroups($gp)
/* 3AEC */ sll    $t7, $s1, 2
.L3AF0:
/* 3AF0 */ lw     $t9, GOT_vec3fDistanceSquaredXZ($gp)
/* 3AF4 */ addu   $s0, $s5, $t7
/* 3AF8 */ lw     $a0, 0x0($s0)
/* 3AFC */ or     $a1, $s6, $zero
/* 3B00 */ jalr   $t9
/* 3B04 */ addiu  $a0, $a0, 0x18
/* 3B08 */ lw     $gp, 0x40($sp)
/* 3B0C */ bnez   $s2, .L3B50
/* 3B10 */ mov.s  $f20, $f0
/* 3B14 */ lw     $t8, 0x0($s3)
/* 3B18 */ lw     $a0, 0x0($s0)
/* 3B1C */ or     $a1, $zero, $zero
/* 3B20 */ lw     $t9, 0x0($t8)
/* 3B24 */ addiu  $a0, $a0, 0x18
/* 3B28 */ lw     $t9, 0x8($t9)  # gDLL_walkgroups[1]
/* 3B2C */ jalr   $t9
/* 3B30 */ nop
/* 3B34 */ lw     $t0, 0x608($s4)
/* 3B38 */ lw     $gp, 0x40($sp)
/* 3B3C */ bnel   $v0, $t0, .L3B9C
/* 3B40 */ lw     $t6, 0x64($sp)
/* 3B44 */ mov.s  $f22, $f20
/* 3B48 */ b      .L3B98
/* 3B4C */ lw     $s2, 0x0($s0)
.L3B50:
/* 3B50 */ c.lt.s $f0, $f22
/* 3B54 */ nop
/* 3B58 */ bc1fl  .L3B9C
/* 3B5C */ lw     $t6, 0x64($sp)
/* 3B60 */ lw     $t1, 0x0($s3)
/* 3B64 */ lw     $a0, 0x0($s0)
/* 3B68 */ or     $a1, $zero, $zero
/* 3B6C */ lw     $t2, 0x0($t1)
/* 3B70 */ addiu  $a0, $a0, 0x18
/* 3B74 */ lw     $t9, 0x8($t2)  # gDLL_walkgroups[1]
/* 3B78 */ jalr   $t9
/* 3B7C */ nop
/* 3B80 */ lw     $t3, 0x608($s4)
/* 3B84 */ lw     $gp, 0x40($sp)
/* 3B88 */ bnel   $v0, $t3, .L3B9C
/* 3B8C */ lw     $t6, 0x64($sp)
/* 3B90 */ mov.s  $f22, $f20
/* 3B94 */ lw     $s2, 0x0($s0)
.L3B98:
/* 3B98 */ lw     $t6, 0x64($sp)
.L3B9C:
/* 3B9C */ addiu  $s1, $s1, 0x1
/* 3BA0 */ sll    $t4, $s1, 16
/* 3BA4 */ sra    $s1, $t4, 16
/* 3BA8 */ slt    $at, $s1, $t6
/* 3BAC */ bnel   $at, $zero, .L3AF0
/* 3BB0 */ sll    $t7, $s1, 2
/* 3BB4 */ swc1   $f22, 0x58($sp)
.L3BB8:
/* 3BB8 */ beqz   $s2, .L3BEC
/* 3BBC */ or     $v0, $zero, $zero
/* 3BC0 */ lw     $t9, GOT_page1($gp)
/* 3BC4 */ sw     $s2, 0x604($s4)
/* 3BC8 */ or     $a0, $s4, $zero
/* 3BCC */ addiu  $t9, $t9, %lo(Tricky_setTargetPlace)
/* 3BD0 */ jalr   $t9
/* 3BD4 */ addiu  $a1, $s2, 0x18
/* 3BD8 */ lw     $gp, 0x40($sp)
/* 3BDC */ addiu  $t7, $zero, 0x4
/* 3BE0 */ sb     $t7, 0x1A($s4)
/* 3BE4 */ b      .L3BEC
/* 3BE8 */ addiu  $v0, $zero, 0x1
.L3BEC:
/* 3BEC */ lw     $ra, 0x44($sp)
/* 3BF0 */ ldc1   $f20, 0x10($sp)
/* 3BF4 */ ldc1   $f22, 0x18($sp)
/* 3BF8 */ lw     $s0, 0x24($sp)
/* 3BFC */ lw     $s1, 0x28($sp)
/* 3C00 */ lw     $s2, 0x2C($sp)
/* 3C04 */ lw     $s3, 0x30($sp)
/* 3C08 */ lw     $s4, 0x34($sp)
/* 3C0C */ lw     $s5, 0x38($sp)
/* 3C10 */ lw     $s6, 0x3C($sp)
/* 3C14 */ jr     $ra
/* 3C18 */ addiu  $sp, $sp, 0x68

# is the object still in the group of enemies?
glabel Tricky_isEnemyLeft
/* 3C1C */ lui    $gp, 0x0
/* 3C20 */ ori    $gp, $gp, 0x0
/* 3C24 */ nop
/* 3C28 */ addiu  $sp, $sp, -0x30
/* 3C2C */ sw     $ra, 0x1C($sp)
/* 3C30 */ sw     $gp, 0x18($sp)
/* 3C34 */ or     $a2, $a0, $zero
/* 3C38 */ lw     $t9, GOT_objGetGroup($gp)
/* 3C3C */ addiu  $a0, $zero, 0x4
/* 3C40 */ addiu  $a1, $sp, 0x2C
/* 3C44 */ jalr   $t9
/* 3C48 */ sw     $a2, 0x30($sp)
/* 3C4C */ lw     $t6, 0x2C($sp)
/* 3C50 */ lw     $gp, 0x18($sp)
/* 3C54 */ lw     $a2, 0x30($sp)
/* 3C58 */ blez   $t6, .L3C98
/* 3C5C */ or     $v1, $zero, $zero
/* 3C60 */ sll    $t7, $v1, 2
.L3C64:
/* 3C64 */ addu   $t8, $v0, $t7
/* 3C68 */ lw     $t9, 0x0($t8)
/* 3C6C */ addiu  $v1, $v1, 0x1
/* 3C70 */ lw     $t2, 0x2C($sp)
/* 3C74 */ bnel   $a2, $t9, .L3C88
/* 3C78 */ sll    $t0, $v1, 16
/* 3C7C */ b      .L3C9C
/* 3C80 */ addiu  $v0, $zero, 0x1
/* 3C84 */ sll    $t0, $v1, 16
.L3C88:
/* 3C88 */ sra    $v1, $t0, 16
/* 3C8C */ slt    $at, $v1, $t2
/* 3C90 */ bnel   $at, $zero, .L3C64
/* 3C94 */ sll    $t7, $v1, 2
.L3C98:
/* 3C98 */ or     $v0, $zero, $zero
.L3C9C:
/* 3C9C */ lw     $ra, 0x1C($sp)
/* 3CA0 */ addiu  $sp, $sp, 0x30
/* 3CA4 */ jr     $ra
/* 3CA8 */ nop

# state 11: guards a place: goes to enemies in it, growls or flames, comes back
glabel Tricky_stateGuard
/* 3CAC */ lui    $gp, 0x0
/* 3CB0 */ ori    $gp, $gp, 0x0
/* 3CB4 */ nop
/* 3CB8 */ addiu  $sp, $sp, -0x20
/* 3CBC */ sw     $s0, 0x14($sp)
/* 3CC0 */ or     $s0, $a1, $zero
/* 3CC4 */ sw     $ra, 0x1C($sp)
/* 3CC8 */ sw     $gp, 0x18($sp)
/* 3CCC */ sw     $a0, 0x20($sp)
/* 3CD0 */ lbu    $t6, 0x1A($s0)
/* 3CD4 */ sltiu  $at, $t6, 0x9
/* 3CD8 */ beql   $at, $zero, .L4330
/* 3CDC */ lw     $ra, 0x1C($sp)
/* 3CE0 */ lw     $at, GOT_ro($gp)
/* 3CE4 */ sll    $t6, $t6, 2
/* 3CE8 */ addu   $at, $at, $t6
/* 3CEC */ lw     $t6, %lo(jtbl_9D8)($at)
/* 3CF0 */ addu   $t6, $t6, $gp
/* 3CF4 */ jr     $t6
/* 3CF8 */ nop
.L3CFC:
/* 3CFC */ lw     $t7, GOT_gDLL_walkgroups($gp)
/* 3D00 */ lw     $a0, 0x2C($s0)
/* 3D04 */ or     $a1, $zero, $zero
/* 3D08 */ lw     $t7, 0x0($t7)
/* 3D0C */ lw     $t8, 0x0($t7)
/* 3D10 */ lw     $t9, 0x8($t8)  # gDLL_walkgroups[1]
/* 3D14 */ jalr   $t9
/* 3D18 */ nop
/* 3D1C */ lw     $gp, 0x18($sp)
/* 3D20 */ sw     $v0, 0x608($s0)
/* 3D24 */ lw     $t0, 0x28($s0)
/* 3D28 */ lw     $t9, GOT_sinCosF_A($gp)
/* 3D2C */ lh     $a0, 0x0($t0)
/* 3D30 */ jalr   $t9
/* 3D34 */ nop
/* 3D38 */ lui    $at, 0x4170
/* 3D3C */ mtc1   $at, $f6
/* 3D40 */ lw     $v0, 0x28($s0)
/* 3D44 */ lw     $gp, 0x18($sp)
/* 3D48 */ mul.s  $f8, $f0, $f6
/* 3D4C */ lwc1   $f4, 0x18($v0)
/* 3D50 */ sub.s  $f10, $f4, $f8
/* 3D54 */ swc1   $f10, 0x5F4($s0)
/* 3D58 */ lwc1   $f16, 0x1C($v0)
/* 3D5C */ swc1   $f16, 0x5F8($s0)
/* 3D60 */ lw     $t9, GOT_sinCosF_B($gp)
/* 3D64 */ lh     $a0, 0x0($v0)
/* 3D68 */ jalr   $t9
/* 3D6C */ nop
/* 3D70 */ lui    $at, 0x4170
/* 3D74 */ mtc1   $at, $f6
/* 3D78 */ lw     $t1, 0x28($s0)
/* 3D7C */ lw     $gp, 0x18($sp)
/* 3D80 */ mul.s  $f4, $f0, $f6
/* 3D84 */ lwc1   $f18, 0x20($t1)
/* 3D88 */ addiu  $t2, $zero, 0x1
/* 3D8C */ sb     $zero, 0x60C($s0)
/* 3D90 */ sb     $t2, 0x1A($s0)
/* 3D94 */ sub.s  $f8, $f18, $f4
/* 3D98 */ b      .L432C
/* 3D9C */ swc1   $f8, 0x5FC($s0)
.L3DA0:
/* 3DA0 */ lw     $t9, GOT_text($gp)
/* 3DA4 */ lw     $a0, 0x20($sp)
/* 3DA8 */ lui    $a1, 0x40A0
/* 3DAC */ addiu  $t9, $t9, %lo(Tricky_moveToTarget)
/* 3DB0 */ jalr   $t9
/* 3DB4 */ or     $a2, $s0, $zero
/* 3DB8 */ lw     $gp, 0x18($sp)
/* 3DBC */ lw     $a0, 0x20($sp)
/* 3DC0 */ or     $a1, $zero, $zero
/* 3DC4 */ lw     $t3, GOT_gDLL_walkgroups($gp)
/* 3DC8 */ addiu  $a0, $a0, 0xC
/* 3DCC */ lw     $t3, 0x0($t3)
/* 3DD0 */ lw     $t4, 0x0($t3)
/* 3DD4 */ lw     $t9, 0x8($t4)  # gDLL_walkgroups[1]
/* 3DD8 */ jalr   $t9
/* 3DDC */ nop
/* 3DE0 */ lw     $t5, 0x608($s0)
/* 3DE4 */ lw     $gp, 0x18($sp)
/* 3DE8 */ addiu  $t6, $zero, 0x2
/* 3DEC */ bnel   $v0, $t5, .L4330
/* 3DF0 */ lw     $ra, 0x1C($sp)
/* 3DF4 */ b      .L432C
/* 3DF8 */ sb     $t6, 0x1A($s0)
.L3DFC:
/* 3DFC */ lw     $t9, GOT_text($gp)
/* 3E00 */ lw     $a0, 0x20($sp)
/* 3E04 */ lui    $a1, 0x40A0
/* 3E08 */ addiu  $t9, $t9, %lo(Tricky_moveToTarget)
/* 3E0C */ jalr   $t9
/* 3E10 */ or     $a2, $s0, $zero
/* 3E14 */ bnez   $v0, .L3E44
/* 3E18 */ lw     $gp, 0x18($sp)
/* 3E1C */ lw     $t9, GOT_page1($gp)
/* 3E20 */ or     $a0, $s0, $zero
/* 3E24 */ addiu  $a1, $s0, 0x5F4
/* 3E28 */ addiu  $t9, $t9, %lo(Tricky_setTargetPlace)
/* 3E2C */ jalr   $t9
/* 3E30 */ nop
/* 3E34 */ lw     $gp, 0x18($sp)
/* 3E38 */ addiu  $t7, $zero, 0x3
/* 3E3C */ b      .L3E60
/* 3E40 */ sb     $t7, 0x1A($s0)
.L3E44:
/* 3E44 */ lw     $t9, GOT_text($gp)
/* 3E48 */ or     $a0, $s0, $zero
/* 3E4C */ addiu  $t9, $t9, %lo(Tricky_findEnemyToGuard)
/* 3E50 */ jalr   $t9
/* 3E54 */ nop
/* 3E58 */ b      .L432C
/* 3E5C */ lw     $gp, 0x18($sp)
.L3E60:
/* 3E60 */ lw     $t9, GOT_text($gp)
/* 3E64 */ lw     $a0, 0x20($sp)
/* 3E68 */ lui    $a1, 0x40A0
/* 3E6C */ addiu  $t9, $t9, %lo(Tricky_moveToTarget)
/* 3E70 */ jalr   $t9
/* 3E74 */ or     $a2, $s0, $zero
/* 3E78 */ bnez   $v0, .L3E9C
/* 3E7C */ lw     $gp, 0x18($sp)
/* 3E80 */ lw     $t9, GOT_page1($gp)
/* 3E84 */ lw     $a0, 0x20($sp)
/* 3E88 */ or     $a1, $s0, $zero
/* 3E8C */ addiu  $t9, $t9, %lo(Tricky_stand)
/* 3E90 */ jalr   $t9
/* 3E94 */ nop
/* 3E98 */ lw     $gp, 0x18($sp)
.L3E9C:
/* 3E9C */ lw     $t9, GOT_text($gp)
/* 3EA0 */ or     $a0, $s0, $zero
/* 3EA4 */ addiu  $t9, $t9, %lo(Tricky_findEnemyToGuard)
/* 3EA8 */ jalr   $t9
/* 3EAC */ nop
/* 3EB0 */ b      .L432C
/* 3EB4 */ lw     $gp, 0x18($sp)
.L3EB8:
/* 3EB8 */ lw     $t9, GOT_text($gp)
/* 3EBC */ lw     $a0, 0x20($sp)
/* 3EC0 */ lui    $a1, 0x4170
/* 3EC4 */ addiu  $t9, $t9, %lo(Tricky_moveToTarget)
/* 3EC8 */ jalr   $t9
/* 3ECC */ or     $a2, $s0, $zero
/* 3ED0 */ bnez   $v0, .L3F98
/* 3ED4 */ lw     $gp, 0x18($sp)
/* 3ED8 */ lw     $t8, 0x4C($s0)
/* 3EDC */ lw     $t1, 0x4($s0)
/* 3EE0 */ ori    $t0, $t8, 0x10
/* 3EE4 */ sw     $t0, 0x4C($s0)
/* 3EE8 */ lbu    $t2, 0x1($t1)
/* 3EEC */ lw     $a0, 0x20($sp)
/* 3EF0 */ beqz   $t2, .L3F68
/* 3EF4 */ nop
/* 3EF8 */ lbu    $t3, 0x60C($s0)
/* 3EFC */ beqz   $t3, .L3F68
/* 3F00 */ nop
/* 3F04 */ lw     $t9, GOT_page1($gp)
/* 3F08 */ lw     $a0, 0x20($sp)
/* 3F0C */ or     $a1, $s0, $zero
/* 3F10 */ addiu  $t9, $t9, %lo(Tricky_startFlame)
/* 3F14 */ jalr   $t9
/* 3F18 */ nop
/* 3F1C */ lw     $v0, 0x4($s0)
/* 3F20 */ lw     $gp, 0x18($sp)
/* 3F24 */ addiu  $a1, $zero, 0x205
/* 3F28 */ lbu    $t4, 0x1($v0)
/* 3F2C */ addiu  $a2, $zero, 0x0
/* 3F30 */ or     $a3, $zero, $zero
/* 3F34 */ addiu  $t9, $t4, -0x1
/* 3F38 */ sb     $t9, 0x1($v0)
/* 3F3C */ lw     $t9, GOT_objSetAnim($gp)
/* 3F40 */ lw     $a0, 0x20($sp)
/* 3F44 */ jalr   $t9
/* 3F48 */ nop
/* 3F4C */ lw     $gp, 0x18($sp)
/* 3F50 */ addiu  $t5, $zero, 0x5
/* 3F54 */ lw     $at, GOT_ro($gp)
/* 3F58 */ lwc1   $f10, %lo(ro_9FC)($at)
/* 3F5C */ sb     $t5, 0x1A($s0)
/* 3F60 */ b      .L3FF0
/* 3F64 */ swc1   $f10, 0x38($s0)
.L3F68:
/* 3F68 */ lw     $t9, GOT_objSetAnim($gp)
/* 3F6C */ addiu  $a1, $zero, 0x105
/* 3F70 */ addiu  $a2, $zero, 0x0
/* 3F74 */ jalr   $t9
/* 3F78 */ or     $a3, $zero, $zero
/* 3F7C */ lw     $gp, 0x18($sp)
/* 3F80 */ addiu  $t6, $zero, 0x6
/* 3F84 */ lw     $at, GOT_ro($gp)
/* 3F88 */ lwc1   $f16, %lo(ro_A00)($at)
/* 3F8C */ sb     $t6, 0x1A($s0)
/* 3F90 */ b      .L3FF0
/* 3F94 */ swc1   $f16, 0x38($s0)
.L3F98:
/* 3F98 */ lw     $t7, GOT_gDLL_walkgroups($gp)
/* 3F9C */ lw     $a0, 0x2C($s0)
/* 3FA0 */ or     $a1, $zero, $zero
/* 3FA4 */ lw     $t7, 0x0($t7)
/* 3FA8 */ lw     $t8, 0x0($t7)
/* 3FAC */ lw     $t9, 0x8($t8)  # gDLL_walkgroups[1]
/* 3FB0 */ jalr   $t9
/* 3FB4 */ nop
/* 3FB8 */ lw     $t0, 0x608($s0)
/* 3FBC */ lw     $gp, 0x18($sp)
/* 3FC0 */ beql   $v0, $t0, .L4330
/* 3FC4 */ lw     $ra, 0x1C($sp)
/* 3FC8 */ lw     $t9, GOT_page1($gp)
/* 3FCC */ lw     $a1, 0x28($s0)
/* 3FD0 */ or     $a0, $s0, $zero
/* 3FD4 */ addiu  $t9, $t9, %lo(Tricky_setTargetPlace)
/* 3FD8 */ jalr   $t9
/* 3FDC */ addiu  $a1, $a1, 0x18
/* 3FE0 */ lw     $gp, 0x18($sp)
/* 3FE4 */ addiu  $t1, $zero, 0x2
/* 3FE8 */ b      .L432C
/* 3FEC */ sb     $t1, 0x1A($s0)
.L3FF0:
/* 3FF0 */ lw     $t2, 0x20($sp)
/* 3FF4 */ lw     $at, GOT_ro($gp)
/* 3FF8 */ lwc1   $f6, 0x98($t2)
/* 3FFC */ lwc1   $f18, %lo(ro_A04)($at)
/* 4000 */ c.le.s $f18, $f6
/* 4004 */ nop
/* 4008 */ bc1f   .L407C
/* 400C */ nop
/* 4010 */ lw     $t9, GOT_page1($gp)
/* 4014 */ or     $a0, $t2, $zero
/* 4018 */ or     $a1, $s0, $zero
/* 401C */ addiu  $t9, $t9, %lo(Tricky_endFlame)
/* 4020 */ jalr   $t9
/* 4024 */ nop
/* 4028 */ lw     $gp, 0x18($sp)
/* 402C */ lw     $t3, 0x4C($s0)
/* 4030 */ addiu  $at, $zero, -0x11
/* 4034 */ lw     $t9, GOT_text($gp)
/* 4038 */ and    $t4, $t3, $at
/* 403C */ sw     $t4, 0x4C($s0)
/* 4040 */ addiu  $t9, $t9, %lo(Tricky_findEnemyToGuard)
/* 4044 */ jalr   $t9
/* 4048 */ or     $a0, $s0, $zero
/* 404C */ bnez   $v0, .L432C
/* 4050 */ lw     $gp, 0x18($sp)
/* 4054 */ lw     $t9, GOT_page1($gp)
/* 4058 */ lw     $a1, 0x28($s0)
/* 405C */ or     $a0, $s0, $zero
/* 4060 */ addiu  $t9, $t9, %lo(Tricky_setTargetPlace)
/* 4064 */ jalr   $t9
/* 4068 */ addiu  $a1, $a1, 0x18
/* 406C */ lw     $gp, 0x18($sp)
/* 4070 */ addiu  $t5, $zero, 0x2
/* 4074 */ b      .L432C
/* 4078 */ sb     $t5, 0x1A($s0)
.L407C:
/* 407C */ lw     $t9, GOT_text($gp)
/* 4080 */ lw     $a0, 0x604($s0)
/* 4084 */ addiu  $t9, $t9, %lo(Tricky_isEnemyLeft)
/* 4088 */ jalr   $t9
/* 408C */ nop
/* 4090 */ beqz   $v0, .L432C
/* 4094 */ lw     $gp, 0x18($sp)
/* 4098 */ lw     $t9, GOT_page1($gp)
/* 409C */ lw     $a0, 0x20($sp)
/* 40A0 */ addiu  $t9, $t9, %lo(Tricky_turnToTarget)
/* 40A4 */ jalr   $t9
/* 40A8 */ nop
/* 40AC */ b      .L432C
/* 40B0 */ lw     $gp, 0x18($sp)
.L40B4:
/* 40B4 */ lw     $t6, 0x20($sp)
/* 40B8 */ lw     $at, GOT_ro($gp)
/* 40BC */ lwc1   $f4, 0x98($t6)
/* 40C0 */ lwc1   $f8, %lo(ro_A08)($at)
/* 40C4 */ or     $a0, $t6, $zero
/* 40C8 */ c.le.s $f8, $f4
/* 40CC */ nop
/* 40D0 */ bc1f   .L4158
/* 40D4 */ nop
/* 40D8 */ lw     $t9, GOT_objSetAnim($gp)
/* 40DC */ addiu  $a1, $zero, 0x106
/* 40E0 */ addiu  $a2, $zero, 0x0
/* 40E4 */ jalr   $t9
/* 40E8 */ or     $a3, $zero, $zero
/* 40EC */ lw     $gp, 0x18($sp)
/* 40F0 */ mtc1   $zero, $f16
/* 40F4 */ addiu  $a0, $zero, 0xA
/* 40F8 */ lw     $at, GOT_ro($gp)
/* 40FC */ addiu  $a1, $zero, 0xC
/* 4100 */ lwc1   $f10, %lo(ro_A0C)($at)
/* 4104 */ swc1   $f16, 0x600($s0)
/* 4108 */ swc1   $f10, 0x38($s0)
/* 410C */ lw     $t9, GOT_mathRnd($gp)
/* 4110 */ jalr   $t9
/* 4114 */ nop
/* 4118 */ lw     $gp, 0x18($sp)
/* 411C */ sll    $t7, $v0, 2
/* 4120 */ subu   $t7, $t7, $v0
/* 4124 */ lw     $t8, GOT_data($gp)
/* 4128 */ lw     $t9, GOT_page1($gp)
/* 412C */ sll    $t7, $t7, 1
/* 4130 */ addiu  $t8, $t8, %lo(data_0)
/* 4134 */ addiu  $t9, $t9, %lo(Tricky_playVoice)
/* 4138 */ addu   $a2, $t7, $t8
/* 413C */ lw     $a0, 0x20($sp)
/* 4140 */ jalr   $t9
/* 4144 */ or     $a1, $s0, $zero
/* 4148 */ lw     $gp, 0x18($sp)
/* 414C */ addiu  $t9, $zero, 0x7
/* 4150 */ b      .L432C
/* 4154 */ sb     $t9, 0x1A($s0)
.L4158:
/* 4158 */ lw     $t9, GOT_text($gp)
/* 415C */ lw     $a0, 0x604($s0)
/* 4160 */ addiu  $t9, $t9, %lo(Tricky_isEnemyLeft)
/* 4164 */ jalr   $t9
/* 4168 */ nop
/* 416C */ beqz   $v0, .L432C
/* 4170 */ lw     $gp, 0x18($sp)
/* 4174 */ lw     $t9, GOT_page1($gp)
/* 4178 */ lw     $a0, 0x20($sp)
/* 417C */ addiu  $t9, $t9, %lo(Tricky_turnToTarget)
/* 4180 */ jalr   $t9
/* 4184 */ nop
/* 4188 */ b      .L432C
/* 418C */ lw     $gp, 0x18($sp)
.L4190:
/* 4190 */ lw     $t9, GOT_mathRnd($gp)
/* 4194 */ or     $a0, $zero, $zero
/* 4198 */ addiu  $a1, $zero, 0xA
/* 419C */ jalr   $t9
/* 41A0 */ nop
/* 41A4 */ bnez   $v0, .L41F4
/* 41A8 */ lw     $gp, 0x18($sp)
/* 41AC */ lw     $t9, GOT_mathRnd($gp)
/* 41B0 */ addiu  $a0, $zero, 0xA
/* 41B4 */ addiu  $a1, $zero, 0xC
/* 41B8 */ jalr   $t9
/* 41BC */ nop
/* 41C0 */ lw     $gp, 0x18($sp)
/* 41C4 */ sll    $t0, $v0, 2
/* 41C8 */ subu   $t0, $t0, $v0
/* 41CC */ lw     $t1, GOT_data($gp)
/* 41D0 */ lw     $t9, GOT_page1($gp)
/* 41D4 */ sll    $t0, $t0, 1
/* 41D8 */ addiu  $t1, $t1, %lo(data_0)
/* 41DC */ addiu  $t9, $t9, %lo(Tricky_playVoice)
/* 41E0 */ addu   $a2, $t0, $t1
/* 41E4 */ lw     $a0, 0x20($sp)
/* 41E8 */ jalr   $t9
/* 41EC */ or     $a1, $s0, $zero
/* 41F0 */ lw     $gp, 0x18($sp)
.L41F4:
/* 41F4 */ lw     $at, GOT_D_8008C958($gp)
/* 41F8 */ lwc1   $f6, 0x600($s0)
/* 41FC */ lwc1   $f18, 0x0($at)
/* 4200 */ lui    $at, 0x4316
/* 4204 */ mtc1   $at, $f10
/* 4208 */ add.s  $f4, $f6, $f18
/* 420C */ swc1   $f4, 0x600($s0)
/* 4210 */ lwc1   $f8, 0x600($s0)
/* 4214 */ c.le.s $f10, $f8
/* 4218 */ nop
/* 421C */ bc1f   .L4254
/* 4220 */ nop
/* 4224 */ lw     $t9, GOT_vec3fDistanceSquaredXZ($gp)
/* 4228 */ lw     $a1, 0x20($sp)
/* 422C */ lw     $a0, 0x2C($s0)
/* 4230 */ jalr   $t9
/* 4234 */ addiu  $a1, $a1, 0xC
/* 4238 */ lw     $gp, 0x18($sp)
/* 423C */ lw     $at, GOT_ro($gp)
/* 4240 */ lwc1   $f16, %lo(ro_A10)($at)
/* 4244 */ c.le.s $f16, $f0
/* 4248 */ nop
/* 424C */ bc1t   .L4270
/* 4250 */ nop
.L4254:
/* 4254 */ lw     $t9, GOT_text($gp)
/* 4258 */ lw     $a0, 0x604($s0)
/* 425C */ addiu  $t9, $t9, %lo(Tricky_isEnemyLeft)
/* 4260 */ jalr   $t9
/* 4264 */ nop
/* 4268 */ bnez   $v0, .L42A4
/* 426C */ lw     $gp, 0x18($sp)
.L4270:
/* 4270 */ lw     $t9, GOT_objSetAnim($gp)
/* 4274 */ lw     $a0, 0x20($sp)
/* 4278 */ addiu  $a1, $zero, 0x105
/* 427C */ lui    $a2, 0x3F80
/* 4280 */ jalr   $t9
/* 4284 */ or     $a3, $zero, $zero
/* 4288 */ lw     $gp, 0x18($sp)
/* 428C */ addiu  $t2, $zero, 0x8
/* 4290 */ lw     $at, GOT_ro($gp)
/* 4294 */ lwc1   $f6, %lo(ro_A14)($at)
/* 4298 */ sb     $t2, 0x1A($s0)
/* 429C */ b      .L432C
/* 42A0 */ swc1   $f6, 0x38($s0)
.L42A4:
/* 42A4 */ lw     $t9, GOT_page1($gp)
/* 42A8 */ lw     $a0, 0x20($sp)
/* 42AC */ addiu  $t9, $t9, %lo(Tricky_turnToTarget)
/* 42B0 */ jalr   $t9
/* 42B4 */ nop
/* 42B8 */ b      .L432C
/* 42BC */ lw     $gp, 0x18($sp)
.L42C0:
/* 42C0 */ lw     $at, GOT_ro($gp)
/* 42C4 */ lw     $t3, 0x20($sp)
/* 42C8 */ lwc1   $f18, %lo(ro_A18)($at)
/* 42CC */ lwc1   $f4, 0x98($t3)
/* 42D0 */ addiu  $at, $zero, -0x11
/* 42D4 */ c.le.s $f4, $f18
/* 42D8 */ nop
/* 42DC */ bc1fl  .L4330
/* 42E0 */ lw     $ra, 0x1C($sp)
/* 42E4 */ lw     $t4, 0x4C($s0)
/* 42E8 */ lw     $t9, GOT_text($gp)
/* 42EC */ or     $a0, $s0, $zero
/* 42F0 */ and    $t5, $t4, $at
/* 42F4 */ addiu  $t9, $t9, %lo(Tricky_findEnemyToGuard)
/* 42F8 */ jalr   $t9
/* 42FC */ sw     $t5, 0x4C($s0)
/* 4300 */ bnez   $v0, .L432C
/* 4304 */ lw     $gp, 0x18($sp)
/* 4308 */ lw     $t9, GOT_page1($gp)
/* 430C */ lw     $a1, 0x28($s0)
/* 4310 */ or     $a0, $s0, $zero
/* 4314 */ addiu  $t9, $t9, %lo(Tricky_setTargetPlace)
/* 4318 */ jalr   $t9
/* 431C */ addiu  $a1, $a1, 0x18
/* 4320 */ lw     $gp, 0x18($sp)
/* 4324 */ addiu  $t6, $zero, 0x2
/* 4328 */ sb     $t6, 0x1A($s0)
.L432C:
/* 432C */ lw     $ra, 0x1C($sp)
.L4330:
/* 4330 */ lw     $s0, 0x14($sp)
/* 4334 */ addiu  $sp, $sp, 0x20
/* 4338 */ jr     $ra
/* 433C */ nop

# state 12: goes within 15 units of a mushroom or tumbleweed and stands
glabel Tricky_stateFind
/* 4340 */ lui    $gp, 0x0
/* 4344 */ ori    $gp, $gp, 0x0
/* 4348 */ nop
/* 434C */ addiu  $sp, $sp, -0x20
/* 4350 */ sw     $ra, 0x1C($sp)
/* 4354 */ sw     $gp, 0x18($sp)
/* 4358 */ sw     $a0, 0x20($sp)
/* 435C */ sw     $a1, 0x24($sp)
/* 4360 */ lw     $t9, GOT_text($gp)
/* 4364 */ lw     $a0, 0x20($sp)
/* 4368 */ lui    $a1, 0x4170
/* 436C */ addiu  $t9, $t9, %lo(Tricky_moveToTarget)
/* 4370 */ jalr   $t9
/* 4374 */ lw     $a2, 0x24($sp)
/* 4378 */ bnez   $v0, .L439C
/* 437C */ lw     $gp, 0x18($sp)
/* 4380 */ lw     $t9, GOT_page1($gp)
/* 4384 */ lw     $a0, 0x20($sp)
/* 4388 */ lw     $a1, 0x24($sp)
/* 438C */ addiu  $t9, $t9, %lo(Tricky_stand)
/* 4390 */ jalr   $t9
/* 4394 */ nop
/* 4398 */ lw     $gp, 0x18($sp)
.L439C:
/* 439C */ lw     $ra, 0x1C($sp)
/* 43A0 */ addiu  $sp, $sp, 0x20
/* 43A4 */ jr     $ra
/* 43A8 */ nop

# state 13: goes to a pressure pad and waits on it
glabel Tricky_stateWait
/* 43AC */ lui    $gp, 0x0
/* 43B0 */ ori    $gp, $gp, 0x0
/* 43B4 */ nop
/* 43B8 */ addiu  $sp, $sp, -0x20
/* 43BC */ sw     $ra, 0x1C($sp)
/* 43C0 */ sw     $gp, 0x18($sp)
/* 43C4 */ sw     $a0, 0x20($sp)
/* 43C8 */ sw     $a1, 0x24($sp)
/* 43CC */ lw     $t9, GOT_text($gp)
/* 43D0 */ lw     $a0, 0x20($sp)
/* 43D4 */ lui    $a1, 0x40A0
/* 43D8 */ addiu  $t9, $t9, %lo(Tricky_moveToTarget)
/* 43DC */ jalr   $t9
/* 43E0 */ lw     $a2, 0x24($sp)
/* 43E4 */ bnez   $v0, .L4408
/* 43E8 */ lw     $gp, 0x18($sp)
/* 43EC */ lw     $t9, GOT_page1($gp)
/* 43F0 */ lw     $a0, 0x20($sp)
/* 43F4 */ lw     $a1, 0x24($sp)
/* 43F8 */ addiu  $t9, $t9, %lo(Tricky_stand)
/* 43FC */ jalr   $t9
/* 4400 */ nop
/* 4404 */ lw     $gp, 0x18($sp)
.L4408:
/* 4408 */ lw     $ra, 0x1C($sp)
/* 440C */ addiu  $sp, $sp, 0x20
/* 4410 */ jr     $ra
/* 4414 */ nop

# state 14: runs after the SidekickBall, brings it to the hero and throws it back
glabel Tricky_stateFetchBall
/* 4418 */ lui    $gp, 0x0
/* 441C */ ori    $gp, $gp, 0x0
/* 4420 */ nop
/* 4424 */ addiu  $sp, $sp, -0x38
/* 4428 */ sw     $s2, 0x24($sp)
/* 442C */ sw     $s1, 0x20($sp)
/* 4430 */ or     $s1, $a1, $zero
/* 4434 */ or     $s2, $a0, $zero
/* 4438 */ sw     $ra, 0x2C($sp)
/* 443C */ sw     $gp, 0x28($sp)
/* 4440 */ sw     $s0, 0x1C($sp)
/* 4444 */ lbu    $t6, 0x1A($s1)
/* 4448 */ sltiu  $at, $t6, 0x7
/* 444C */ beql   $at, $zero, .L47D4
/* 4450 */ lw     $ra, 0x2C($sp)
/* 4454 */ lw     $at, GOT_ro($gp)
/* 4458 */ sll    $t6, $t6, 2
/* 445C */ addu   $at, $at, $t6
/* 4460 */ lw     $t6, %lo(jtbl_A1C)($at)
/* 4464 */ addu   $t6, $t6, $gp
/* 4468 */ jr     $t6
/* 446C */ nop
.L4470:
/* 4470 */ lui    $at, 0x4334
/* 4474 */ lw     $t7, 0x28($s1)
/* 4478 */ mtc1   $at, $f4
/* 447C */ addiu  $t8, $zero, 0x1
/* 4480 */ sb     $t8, 0x1A($s1)
/* 4484 */ sw     $t7, 0x5E4($s1)
/* 4488 */ swc1   $f4, 0x5E8($s1)
.L448C:
/* 448C */ lw     $s0, 0x5E4($s1)
/* 4490 */ lw     $t9, 0x68($s0)
/* 4494 */ or     $a0, $s0, $zero
/* 4498 */ lw     $t0, 0x0($t9)
/* 449C */ lw     $t9, 0x28($t0)
/* 44A0 */ jalr   $t9
/* 44A4 */ nop
/* 44A8 */ beqz   $v0, .L4534
/* 44AC */ lw     $gp, 0x28($sp)
/* 44B0 */ lw     $t9, GOT_text($gp)
/* 44B4 */ or     $a0, $s2, $zero
/* 44B8 */ lui    $a1, 0x4150
/* 44BC */ addiu  $t9, $t9, %lo(Tricky_moveToTarget)
/* 44C0 */ jalr   $t9
/* 44C4 */ or     $a2, $s1, $zero
/* 44C8 */ bnez   $v0, .L47D0
/* 44CC */ lw     $gp, 0x28($sp)
/* 44D0 */ lw     $t9, GOT_objSetAnim($gp)
/* 44D4 */ or     $a0, $s2, $zero
/* 44D8 */ addiu  $a1, $zero, 0x11
/* 44DC */ addiu  $a2, $zero, 0x0
/* 44E0 */ jalr   $t9
/* 44E4 */ or     $a3, $zero, $zero
/* 44E8 */ lw     $gp, 0x28($sp)
/* 44EC */ lw     $t1, 0x4C($s1)
/* 44F0 */ lw     $s0, 0x5E4($s1)
/* 44F4 */ lw     $at, GOT_ro($gp)
/* 44F8 */ addiu  $t3, $zero, 0x3
/* 44FC */ ori    $t2, $t1, 0x10
/* 4500 */ lwc1   $f6, %lo(ro_A38)($at)
/* 4504 */ sw     $t2, 0x4C($s1)
/* 4508 */ sb     $t3, 0x1A($s1)
/* 450C */ swc1   $f6, 0x38($s1)
/* 4510 */ lw     $t4, 0x68($s0)
/* 4514 */ or     $a1, $s2, $zero
/* 4518 */ or     $a0, $s0, $zero
/* 451C */ lw     $t5, 0x0($t4)
/* 4520 */ lw     $t9, 0x24($t5)
/* 4524 */ jalr   $t9
/* 4528 */ nop
/* 452C */ b      .L47D0
/* 4530 */ lw     $gp, 0x28($sp)
.L4534:
/* 4534 */ lw     $t9, GOT_text($gp)
/* 4538 */ or     $a0, $s2, $zero
/* 453C */ lui    $a1, 0x41C8
/* 4540 */ addiu  $t9, $t9, %lo(Tricky_moveToTarget)
/* 4544 */ jalr   $t9
/* 4548 */ or     $a2, $s1, $zero
/* 454C */ bnez   $v0, .L47D0
/* 4550 */ lw     $gp, 0x28($sp)
/* 4554 */ mtc1   $zero, $f8
/* 4558 */ lwc1   $f10, 0x5E8($s1)
/* 455C */ c.lt.s $f8, $f10
/* 4560 */ nop
/* 4564 */ bc1f   .L45D0
/* 4568 */ nop
/* 456C */ lw     $t9, GOT_page1($gp)
/* 4570 */ or     $a0, $s2, $zero
/* 4574 */ or     $a1, $s1, $zero
/* 4578 */ addiu  $t9, $t9, %lo(Tricky_stand)
/* 457C */ jalr   $t9
/* 4580 */ nop
/* 4584 */ lw     $gp, 0x28($sp)
/* 4588 */ lwc1   $f18, 0x5E8($s1)
/* 458C */ mtc1   $zero, $f8
/* 4590 */ lw     $at, GOT_ro($gp)
/* 4594 */ lwc1   $f16, %lo(ro_A3C)($at)
/* 4598 */ lw     $at, GOT_D_8008C958($gp)
/* 459C */ swc1   $f16, 0x38($s1)
/* 45A0 */ lwc1   $f4, 0x0($at)
/* 45A4 */ lui    $at, 0x4270
/* 45A8 */ sub.s  $f6, $f18, $f4
/* 45AC */ swc1   $f6, 0x5E8($s1)
/* 45B0 */ lwc1   $f10, 0x5E8($s1)
/* 45B4 */ c.le.s $f10, $f8
/* 45B8 */ nop
/* 45BC */ bc1fl  .L47D4
/* 45C0 */ lw     $ra, 0x2C($sp)
/* 45C4 */ mtc1   $at, $f16
/* 45C8 */ b      .L47D0
/* 45CC */ swc1   $f16, 0x5EC($s1)
.L45D0:
/* 45D0 */ lw     $t9, GOT_page1($gp)
/* 45D4 */ or     $a0, $s2, $zero
/* 45D8 */ addiu  $a1, $zero, 0x10
/* 45DC */ addiu  $t9, $t9, %lo(Tricky_setAnim)
/* 45E0 */ jalr   $t9
/* 45E4 */ nop
/* 45E8 */ lw     $gp, 0x28($sp)
/* 45EC */ lwc1   $f4, 0x5EC($s1)
/* 45F0 */ mtc1   $zero, $f10
/* 45F4 */ lw     $at, GOT_ro($gp)
/* 45F8 */ lwc1   $f18, %lo(ro_A40)($at)
/* 45FC */ lw     $at, GOT_D_8008C958($gp)
/* 4600 */ swc1   $f18, 0x38($s1)
/* 4604 */ lwc1   $f6, 0x0($at)
/* 4608 */ lui    $at, 0x4334
/* 460C */ sub.s  $f8, $f4, $f6
/* 4610 */ swc1   $f8, 0x5EC($s1)
/* 4614 */ lwc1   $f16, 0x5EC($s1)
/* 4618 */ c.le.s $f16, $f10
/* 461C */ nop
/* 4620 */ bc1fl  .L47D4
/* 4624 */ lw     $ra, 0x2C($sp)
/* 4628 */ mtc1   $at, $f18
/* 462C */ b      .L47D0
/* 4630 */ swc1   $f18, 0x5E8($s1)
.L4634:
/* 4634 */ lw     $at, GOT_ro($gp)
/* 4638 */ lwc1   $f4, 0x98($s2)
/* 463C */ lwc1   $f6, %lo(ro_A44)($at)
/* 4640 */ c.le.s $f6, $f4
/* 4644 */ nop
/* 4648 */ bc1fl  .L47D4
/* 464C */ lw     $ra, 0x2C($sp)
/* 4650 */ lw     $s0, 0x5E4($s1)
/* 4654 */ lui    $at, 0x40A0
/* 4658 */ mtc1   $at, $f10
/* 465C */ lwc1   $f8, 0x10($s0)
/* 4660 */ add.s  $f16, $f8, $f10
/* 4664 */ swc1   $f16, 0x10($s0)
/* 4668 */ lw     $t9, GOT_sinCosF_A($gp)
/* 466C */ lh     $a0, 0x0($s2)
/* 4670 */ jalr   $t9
/* 4674 */ nop
/* 4678 */ lw     $gp, 0x28($sp)
/* 467C */ swc1   $f0, 0x30($sp)
/* 4680 */ lh     $a0, 0x0($s2)
/* 4684 */ lw     $t9, GOT_sinCosF_B($gp)
/* 4688 */ jalr   $t9
/* 468C */ nop
/* 4690 */ lw     $s0, 0x5E4($s1)
/* 4694 */ neg.s  $f6, $f0
/* 4698 */ lwc1   $f18, 0x30($sp)
/* 469C */ swc1   $f6, 0x10($sp)
/* 46A0 */ lw     $t6, 0x68($s0)
/* 46A4 */ neg.s  $f4, $f18
/* 46A8 */ lw     $gp, 0x28($sp)
/* 46AC */ lw     $t7, 0x0($t6)
/* 46B0 */ mfc1   $a2, $f4
/* 46B4 */ or     $a1, $s2, $zero
/* 46B8 */ lw     $t9, 0x20($t7)
/* 46BC */ lui    $a3, 0x3F80
/* 46C0 */ or     $a0, $s0, $zero
/* 46C4 */ jalr   $t9
/* 46C8 */ nop
/* 46CC */ lw     $gp, 0x28($sp)
/* 46D0 */ addiu  $t8, $zero, 0x2
/* 46D4 */ b      .L47D0
/* 46D8 */ sb     $t8, 0x1A($s1)
.L46DC:
/* 46DC */ lw     $at, GOT_ro($gp)
/* 46E0 */ lwc1   $f8, 0x98($s2)
/* 46E4 */ lwc1   $f10, %lo(ro_A48)($at)
/* 46E8 */ c.le.s $f10, $f8
/* 46EC */ nop
/* 46F0 */ bc1fl  .L47D4
/* 46F4 */ lw     $ra, 0x2C($sp)
/* 46F8 */ lw     $t9, GOT_page1($gp)
/* 46FC */ or     $a0, $s1, $zero
/* 4700 */ addiu  $t9, $t9, %lo(Tricky_resetToFollow)
/* 4704 */ jalr   $t9
/* 4708 */ nop
/* 470C */ b      .L47D0
/* 4710 */ lw     $gp, 0x28($sp)
.L4714:
/* 4714 */ lui    $at, 0x3F00
/* 4718 */ mtc1   $at, $f18
/* 471C */ lwc1   $f16, 0x98($s2)
/* 4720 */ addiu  $t0, $zero, 0x4
/* 4724 */ c.le.s $f18, $f16
/* 4728 */ nop
/* 472C */ bc1fl  .L47D4
/* 4730 */ lw     $ra, 0x2C($sp)
/* 4734 */ b      .L47D0
/* 4738 */ sb     $t0, 0x1A($s1)
.L473C:
/* 473C */ lw     $at, GOT_ro($gp)
/* 4740 */ lwc1   $f4, 0x98($s2)
/* 4744 */ lwc1   $f6, %lo(ro_A4C)($at)
/* 4748 */ c.le.s $f6, $f4
/* 474C */ nop
/* 4750 */ bc1fl  .L47D4
/* 4754 */ lw     $ra, 0x2C($sp)
/* 4758 */ lw     $t9, GOT_page1($gp)
/* 475C */ lw     $v0, 0x8($s1)
/* 4760 */ or     $a0, $s1, $zero
/* 4764 */ addiu  $t9, $t9, %lo(Tricky_setTargetPlace)
/* 4768 */ sw     $v0, 0x28($s1)
/* 476C */ jalr   $t9
/* 4770 */ addiu  $a1, $v0, 0x18
/* 4774 */ lw     $gp, 0x28($sp)
/* 4778 */ addiu  $t1, $zero, 0x5
/* 477C */ sb     $t1, 0x1A($s1)
.L4780:
/* 4780 */ lw     $t9, GOT_text($gp)
/* 4784 */ or     $a0, $s2, $zero
/* 4788 */ lui    $a1, 0x4248
/* 478C */ addiu  $t9, $t9, %lo(Tricky_moveToTarget)
/* 4790 */ jalr   $t9
/* 4794 */ or     $a2, $s1, $zero
/* 4798 */ bnez   $v0, .L47D0
/* 479C */ lw     $gp, 0x28($sp)
/* 47A0 */ lw     $t9, GOT_objSetAnim($gp)
/* 47A4 */ or     $a0, $s2, $zero
/* 47A8 */ addiu  $a1, $zero, 0x13
/* 47AC */ addiu  $a2, $zero, 0x0
/* 47B0 */ jalr   $t9
/* 47B4 */ or     $a3, $zero, $zero
/* 47B8 */ lw     $gp, 0x28($sp)
/* 47BC */ addiu  $t2, $zero, 0x6
/* 47C0 */ lw     $at, GOT_ro($gp)
/* 47C4 */ lwc1   $f8, %lo(ro_A50)($at)
/* 47C8 */ sb     $t2, 0x1A($s1)
/* 47CC */ swc1   $f8, 0x38($s1)
.L47D0:
/* 47D0 */ lw     $ra, 0x2C($sp)
.L47D4:
/* 47D4 */ lw     $s0, 0x1C($sp)
/* 47D8 */ lw     $s1, 0x20($sp)
/* 47DC */ lw     $s2, 0x24($sp)
/* 47E0 */ jr     $ra
/* 47E4 */ addiu  $sp, $sp, 0x38

# state 15: walks round an object at 50 units, never set
glabel Tricky_stateCircle
/* 47E8 */ lui    $gp, 0x0
/* 47EC */ ori    $gp, $gp, 0x0
/* 47F0 */ nop
/* 47F4 */ addiu  $sp, $sp, -0x28
/* 47F8 */ sw     $s0, 0x14($sp)
/* 47FC */ or     $s0, $a1, $zero
/* 4800 */ sw     $ra, 0x1C($sp)
/* 4804 */ sw     $gp, 0x18($sp)
/* 4808 */ lw     $v0, 0x28($s0)
/* 480C */ lw     $t9, GOT_arctan2Table($gp)
/* 4810 */ lwc1   $f18, 0xC($a0)
/* 4814 */ lwc1   $f16, 0xC($v0)
/* 4818 */ lwc1   $f10, 0x14($v0)
/* 481C */ lwc1   $f8, 0x14($a0)
/* 4820 */ sub.s  $f12, $f16, $f18
/* 4824 */ sw     $a0, 0x28($sp)
/* 4828 */ jalr   $t9
/* 482C */ sub.s  $f14, $f10, $f8
/* 4830 */ lbu    $t6, 0x1A($s0)
/* 4834 */ lw     $gp, 0x18($sp)
/* 4838 */ or     $v1, $v0, $zero
/* 483C */ bnel   $t6, $zero, .L4880
/* 4840 */ lw     $a0, 0x5E8($s0)
/* 4844 */ lw     $t9, GOT_mathRnd($gp)
/* 4848 */ or     $a0, $zero, $zero
/* 484C */ addiu  $a1, $zero, 0x1
/* 4850 */ jalr   $t9
/* 4854 */ sw     $v0, 0x24($sp)
/* 4858 */ lw     $gp, 0x18($sp)
/* 485C */ lw     $v1, 0x24($sp)
/* 4860 */ bnez   $v0, .L4870
/* 4864 */ sw     $v0, 0x5E4($s0)
/* 4868 */ addiu  $t7, $zero, -0x1
/* 486C */ sw     $t7, 0x5E4($s0)
.L4870:
/* 4870 */ addiu  $t8, $zero, 0x1
/* 4874 */ sw     $v1, 0x5E8($s0)
/* 4878 */ sb     $t8, 0x1A($s0)
/* 487C */ lw     $a0, 0x5E8($s0)
.L4880:
/* 4880 */ ori    $at, $zero, 0x8001
/* 4884 */ andi   $t9, $a0, 0xFFFF
/* 4888 */ subu   $v0, $v1, $t9
/* 488C */ slt    $at, $v0, $at
/* 4890 */ bnez   $at, .L48A0
/* 4894 */ lui    $at, 0xFFFF
/* 4898 */ ori    $at, $at, 0x1
/* 489C */ addu   $v0, $v0, $at
.L48A0:
/* 48A0 */ slti   $at, $v0, -0x8000
/* 48A4 */ beqz   $at, .L48B0
/* 48A8 */ ori    $at, $zero, 0xFFFF
/* 48AC */ addu   $v0, $v0, $at
.L48B0:
/* 48B0 */ bltz   $v0, .L48C0
/* 48B4 */ negu   $v1, $v0
/* 48B8 */ b      .L48C0
/* 48BC */ or     $v1, $v0, $zero
.L48C0:
/* 48C0 */ slti   $at, $v1, 0x2000
/* 48C4 */ beqz   $at, .L48E0
/* 48C8 */ nop
/* 48CC */ lw     $t0, 0x5E4($s0)
/* 48D0 */ sll    $t1, $t0, 11
/* 48D4 */ addu   $t2, $a0, $t1
/* 48D8 */ sw     $t2, 0x5E8($s0)
/* 48DC */ or     $a0, $t2, $zero
.L48E0:
/* 48E0 */ lw     $t9, GOT_sinTable($gp)
/* 48E4 */ jalr   $t9
/* 48E8 */ nop
/* 48EC */ lui    $at, 0x4248
/* 48F0 */ mtc1   $at, $f18
/* 48F4 */ lw     $v0, 0x28($s0)
/* 48F8 */ lw     $gp, 0x18($sp)
/* 48FC */ mul.s  $f4, $f0, $f18
/* 4900 */ lwc1   $f16, 0xC($v0)
/* 4904 */ lw     $a0, 0x5E8($s0)
/* 4908 */ sub.s  $f6, $f16, $f4
/* 490C */ swc1   $f6, 0x5EC($s0)
/* 4910 */ lwc1   $f8, 0x10($v0)
/* 4914 */ swc1   $f8, 0x5F0($s0)
/* 4918 */ lw     $t9, GOT_func_800162F4($gp)
/* 491C */ jalr   $t9
/* 4920 */ nop
/* 4924 */ lui    $at, 0x4248
/* 4928 */ mtc1   $at, $f18
/* 492C */ lw     $t3, 0x28($s0)
/* 4930 */ lw     $gp, 0x18($sp)
/* 4934 */ mul.s  $f16, $f0, $f18
/* 4938 */ lwc1   $f10, 0x14($t3)
/* 493C */ lw     $t9, GOT_text($gp)
/* 4940 */ lui    $a1, 0x40A0
/* 4944 */ or     $a2, $s0, $zero
/* 4948 */ addiu  $t9, $t9, %lo(Tricky_moveToTarget)
/* 494C */ sub.s  $f4, $f10, $f16
/* 4950 */ swc1   $f4, 0x5F4($s0)
/* 4954 */ jalr   $t9
/* 4958 */ lw     $a0, 0x28($sp)
/* 495C */ lw     $gp, 0x18($sp)
/* 4960 */ lw     $ra, 0x1C($sp)
/* 4964 */ lw     $s0, 0x14($sp)
/* 4968 */ addiu  $sp, $sp, 0x28
/* 496C */ jr     $ra
/* 4970 */ nop

# state 16: an enemy within 150 units of the hero: goes to it, growls, flames by command
glabel Tricky_stateGrowlAtEnemy
/* 4974 */ lui    $gp, 0x0
/* 4978 */ ori    $gp, $gp, 0x0
/* 497C */ nop
/* 4980 */ addiu  $sp, $sp, -0x20
/* 4984 */ sw     $s0, 0x14($sp)
/* 4988 */ or     $s0, $a1, $zero
/* 498C */ sw     $ra, 0x1C($sp)
/* 4990 */ sw     $gp, 0x18($sp)
/* 4994 */ sw     $a0, 0x20($sp)
/* 4998 */ lw     $t9, GOT_page1($gp)
/* 499C */ lw     $a0, 0x8($s0)
/* 49A0 */ lui    $a1, 0x4316
/* 49A4 */ addiu  $t9, $t9, %lo(Tricky_findEnemyNear)
/* 49A8 */ jalr   $t9
/* 49AC */ nop
/* 49B0 */ lw     $gp, 0x18($sp)
/* 49B4 */ beqz   $v0, .L49DC
/* 49B8 */ sw     $v0, 0x28($s0)
/* 49BC */ lw     $t9, GOT_page1($gp)
/* 49C0 */ or     $a0, $s0, $zero
/* 49C4 */ addiu  $a1, $v0, 0xC
/* 49C8 */ addiu  $t9, $t9, %lo(Tricky_setTargetPlace)
/* 49CC */ jalr   $t9
/* 49D0 */ nop
/* 49D4 */ b      .L4A04
/* 49D8 */ lw     $gp, 0x18($sp)
.L49DC:
/* 49DC */ lw     $t6, 0x4C($s0)
/* 49E0 */ andi   $t7, $t6, 0x10
/* 49E4 */ bnel   $t7, $zero, .L4A08
/* 49E8 */ lbu    $v0, 0x1A($s0)
/* 49EC */ lw     $t9, GOT_page1($gp)
/* 49F0 */ or     $a0, $s0, $zero
/* 49F4 */ addiu  $t9, $t9, %lo(Tricky_resetToFollow)
/* 49F8 */ jalr   $t9
/* 49FC */ nop
/* 4A00 */ lw     $gp, 0x18($sp)
.L4A04:
/* 4A04 */ lbu    $v0, 0x1A($s0)
.L4A08:
/* 4A08 */ addiu  $at, $zero, 0x1
/* 4A0C */ beqz   $v0, .L4A34
/* 4A10 */ nop
/* 4A14 */ beq    $v0, $at, .L4A84
/* 4A18 */ addiu  $at, $zero, 0x2
/* 4A1C */ beq    $v0, $at, .L4B80
/* 4A20 */ addiu  $at, $zero, 0x3
/* 4A24 */ beq    $v0, $at, .L4C14
/* 4A28 */ lw     $a0, 0x20($sp)
/* 4A2C */ b      .L4C84
/* 4A30 */ lw     $ra, 0x1C($sp)
.L4A34:
/* 4A34 */ lw     $t9, GOT_text($gp)
/* 4A38 */ lw     $a0, 0x20($sp)
/* 4A3C */ lui    $a1, 0x4248
/* 4A40 */ addiu  $t9, $t9, %lo(Tricky_moveToTarget)
/* 4A44 */ jalr   $t9
/* 4A48 */ or     $a2, $s0, $zero
/* 4A4C */ bnez   $v0, .L4C80
/* 4A50 */ lw     $gp, 0x18($sp)
/* 4A54 */ mtc1   $zero, $f4
/* 4A58 */ lw     $t9, GOT_page1($gp)
/* 4A5C */ addiu  $t8, $zero, 0x1
/* 4A60 */ sb     $t8, 0x1A($s0)
/* 4A64 */ sw     $zero, 0x5F8($s0)
/* 4A68 */ swc1   $f4, 0x5F4($s0)
/* 4A6C */ addiu  $t9, $t9, %lo(Tricky_stand)
/* 4A70 */ lw     $a0, 0x20($sp)
/* 4A74 */ jalr   $t9
/* 4A78 */ or     $a1, $s0, $zero
/* 4A7C */ b      .L4C80
/* 4A80 */ lw     $gp, 0x18($sp)
.L4A84:
/* 4A84 */ lw     $t9, GOT_page1($gp)
/* 4A88 */ lw     $a0, 0x20($sp)
/* 4A8C */ addiu  $t9, $t9, %lo(Tricky_turnToTarget)
/* 4A90 */ jalr   $t9
/* 4A94 */ nop
/* 4A98 */ lw     $gp, 0x18($sp)
/* 4A9C */ lw     $a0, 0x20($sp)
/* 4AA0 */ lw     $a1, 0x2C($s0)
/* 4AA4 */ lw     $t9, GOT_vec3fDistanceSquaredXZ($gp)
/* 4AA8 */ addiu  $a0, $a0, 0xC
/* 4AAC */ jalr   $t9
/* 4AB0 */ nop
/* 4AB4 */ lw     $gp, 0x18($sp)
/* 4AB8 */ lw     $at, GOT_ro($gp)
/* 4ABC */ lwc1   $f6, %lo(ro_A54)($at)
/* 4AC0 */ c.lt.s $f6, $f0
/* 4AC4 */ nop
/* 4AC8 */ bc1fl  .L4ADC
/* 4ACC */ lw     $t9, 0x4($s0)
/* 4AD0 */ b      .L4C80
/* 4AD4 */ sb     $zero, 0x1A($s0)
/* 4AD8 */ lw     $t9, 0x4($s0)
.L4ADC:
/* 4ADC */ lbu    $t0, 0x1($t9)
/* 4AE0 */ beqz   $t0, .L4B00
/* 4AE4 */ nop
/* 4AE8 */ lw     $t1, 0x5F8($s0)
/* 4AEC */ addiu  $t2, $zero, 0x2
/* 4AF0 */ beqz   $t1, .L4B00
/* 4AF4 */ nop
/* 4AF8 */ b      .L4C80
/* 4AFC */ sb     $t2, 0x1A($s0)
.L4B00:
/* 4B00 */ lw     $at, GOT_D_8008C958($gp)
/* 4B04 */ lwc1   $f8, 0x5F4($s0)
/* 4B08 */ mtc1   $zero, $f4
/* 4B0C */ lwc1   $f10, 0x0($at)
/* 4B10 */ sub.s  $f16, $f8, $f10
/* 4B14 */ swc1   $f16, 0x5F4($s0)
/* 4B18 */ lwc1   $f18, 0x5F4($s0)
/* 4B1C */ c.lt.s $f18, $f4
/* 4B20 */ nop
/* 4B24 */ bc1fl  .L4C84
/* 4B28 */ lw     $ra, 0x1C($sp)
/* 4B2C */ lw     $t9, GOT_mathRnd($gp)
/* 4B30 */ addiu  $a0, $zero, 0xC8
/* 4B34 */ addiu  $a1, $zero, 0x258
/* 4B38 */ jalr   $t9
/* 4B3C */ nop
/* 4B40 */ mtc1   $v0, $f6
/* 4B44 */ lui    $at, 0x3F00
/* 4B48 */ mtc1   $at, $f10
/* 4B4C */ cvt.s.w $f8, $f6
/* 4B50 */ lw     $gp, 0x18($sp)
/* 4B54 */ or     $a1, $s0, $zero
/* 4B58 */ lw     $t9, GOT_page1($gp)
/* 4B5C */ lw     $a2, GOT_data($gp)
/* 4B60 */ mul.s  $f16, $f8, $f10
/* 4B64 */ addiu  $t9, $t9, %lo(Tricky_playVoice)
/* 4B68 */ addiu  $a2, $a2, %lo(data_24)
/* 4B6C */ swc1   $f16, 0x5F4($s0)
/* 4B70 */ jalr   $t9
/* 4B74 */ lw     $a0, 0x20($sp)
/* 4B78 */ b      .L4C80
/* 4B7C */ lw     $gp, 0x18($sp)
.L4B80:
/* 4B80 */ lw     $t9, GOT_text($gp)
/* 4B84 */ lw     $a0, 0x20($sp)
/* 4B88 */ lui    $a1, 0x41C8
/* 4B8C */ addiu  $t9, $t9, %lo(Tricky_moveToTarget)
/* 4B90 */ jalr   $t9
/* 4B94 */ or     $a2, $s0, $zero
/* 4B98 */ bnez   $v0, .L4C80
/* 4B9C */ lw     $gp, 0x18($sp)
/* 4BA0 */ lw     $t9, GOT_page1($gp)
/* 4BA4 */ lw     $a0, 0x20($sp)
/* 4BA8 */ or     $a1, $s0, $zero
/* 4BAC */ addiu  $t9, $t9, %lo(Tricky_startFlame)
/* 4BB0 */ jalr   $t9
/* 4BB4 */ nop
/* 4BB8 */ lw     $v0, 0x4($s0)
/* 4BBC */ lw     $gp, 0x18($sp)
/* 4BC0 */ addiu  $a1, $zero, 0x205
/* 4BC4 */ lbu    $t3, 0x1($v0)
/* 4BC8 */ addiu  $a2, $zero, 0x0
/* 4BCC */ or     $a3, $zero, $zero
/* 4BD0 */ addiu  $t4, $t3, -0x1
/* 4BD4 */ sb     $t4, 0x1($v0)
/* 4BD8 */ lw     $t9, GOT_objSetAnim($gp)
/* 4BDC */ lw     $a0, 0x20($sp)
/* 4BE0 */ jalr   $t9
/* 4BE4 */ nop
/* 4BE8 */ lw     $gp, 0x18($sp)
/* 4BEC */ lw     $t5, 0x4C($s0)
/* 4BF0 */ addiu  $t7, $zero, 0x3
/* 4BF4 */ lw     $at, GOT_ro($gp)
/* 4BF8 */ ori    $t6, $t5, 0x10
/* 4BFC */ lwc1   $f18, %lo(ro_A58)($at)
/* 4C00 */ sw     $t6, 0x4C($s0)
/* 4C04 */ sb     $t7, 0x1A($s0)
/* 4C08 */ sw     $zero, 0x5F8($s0)
/* 4C0C */ b      .L4C80
/* 4C10 */ swc1   $f18, 0x38($s0)
.L4C14:
/* 4C14 */ lw     $at, GOT_ro($gp)
/* 4C18 */ lwc1   $f4, 0x98($a0)
/* 4C1C */ lwc1   $f6, %lo(ro_A5C)($at)
/* 4C20 */ c.le.s $f6, $f4
/* 4C24 */ nop
/* 4C28 */ bc1fl  .L4C64
/* 4C2C */ lw     $t0, 0x28($s0)
/* 4C30 */ lw     $t9, GOT_page1($gp)
/* 4C34 */ or     $a1, $s0, $zero
/* 4C38 */ addiu  $t9, $t9, %lo(Tricky_endFlame)
/* 4C3C */ jalr   $t9
/* 4C40 */ nop
/* 4C44 */ lw     $t8, 0x4C($s0)
/* 4C48 */ addiu  $at, $zero, -0x11
/* 4C4C */ lw     $gp, 0x18($sp)
/* 4C50 */ and    $t9, $t8, $at
/* 4C54 */ sw     $t9, 0x4C($s0)
/* 4C58 */ b      .L4C80
/* 4C5C */ sb     $zero, 0x1A($s0)
/* 4C60 */ lw     $t0, 0x28($s0)
.L4C64:
/* 4C64 */ beql   $t0, $zero, .L4C84
/* 4C68 */ lw     $ra, 0x1C($sp)
/* 4C6C */ lw     $t9, GOT_page1($gp)
/* 4C70 */ addiu  $t9, $t9, %lo(Tricky_turnToTarget)
/* 4C74 */ jalr   $t9
/* 4C78 */ nop
/* 4C7C */ lw     $gp, 0x18($sp)
.L4C80:
/* 4C80 */ lw     $ra, 0x1C($sp)
.L4C84:
/* 4C84 */ lw     $s0, 0x14($sp)
/* 4C88 */ addiu  $sp, $sp, 0x20
/* 4C8C */ jr     $ra
/* 4C90 */ nop

# state 17: growls at a SandGrabber, flames by command, then follows again
glabel Tricky_stateGrowlAtSandGrabber
/* 4C94 */ lui    $gp, 0x0
/* 4C98 */ ori    $gp, $gp, 0x0
/* 4C9C */ nop
/* 4CA0 */ addiu  $sp, $sp, -0x28
/* 4CA4 */ sw     $s1, 0x1C($sp)
/* 4CA8 */ sw     $s0, 0x18($sp)
/* 4CAC */ or     $s0, $a1, $zero
/* 4CB0 */ or     $s1, $a0, $zero
/* 4CB4 */ sw     $ra, 0x24($sp)
/* 4CB8 */ sw     $gp, 0x20($sp)
/* 4CBC */ lbu    $v0, 0x1A($s0)
/* 4CC0 */ addiu  $at, $zero, 0x1
/* 4CC4 */ beqz   $v0, .L4CEC
/* 4CC8 */ nop
/* 4CCC */ beq    $v0, $at, .L4D80
/* 4CD0 */ addiu  $at, $zero, 0x2
/* 4CD4 */ beq    $v0, $at, .L4E28
/* 4CD8 */ addiu  $at, $zero, 0x3
/* 4CDC */ beq    $v0, $at, .L4EBC
/* 4CE0 */ nop
/* 4CE4 */ b      .L4F2C
/* 4CE8 */ lw     $ra, 0x24($sp)
.L4CEC:
/* 4CEC */ lw     $t9, GOT_text($gp)
/* 4CF0 */ or     $a0, $s1, $zero
/* 4CF4 */ lui    $a1, 0x4248
/* 4CF8 */ addiu  $t9, $t9, %lo(Tricky_moveToTarget)
/* 4CFC */ jalr   $t9
/* 4D00 */ or     $a2, $s0, $zero
/* 4D04 */ bnez   $v0, .L4F28
/* 4D08 */ lw     $gp, 0x20($sp)
/* 4D0C */ lw     $t9, GOT_mathRnd($gp)
/* 4D10 */ addiu  $a0, $zero, 0xA
/* 4D14 */ addiu  $a1, $zero, 0xC
/* 4D18 */ jalr   $t9
/* 4D1C */ nop
/* 4D20 */ lw     $gp, 0x20($sp)
/* 4D24 */ sll    $t6, $v0, 2
/* 4D28 */ subu   $t6, $t6, $v0
/* 4D2C */ lw     $t7, GOT_data($gp)
/* 4D30 */ lw     $t9, GOT_page1($gp)
/* 4D34 */ sll    $t6, $t6, 1
/* 4D38 */ addiu  $t7, $t7, %lo(data_0)
/* 4D3C */ addiu  $t9, $t9, %lo(Tricky_playVoice)
/* 4D40 */ addu   $a2, $t6, $t7
/* 4D44 */ or     $a0, $s1, $zero
/* 4D48 */ jalr   $t9
/* 4D4C */ or     $a1, $s0, $zero
/* 4D50 */ lw     $gp, 0x20($sp)
/* 4D54 */ addiu  $t8, $zero, 0x1
/* 4D58 */ sb     $t8, 0x1A($s0)
/* 4D5C */ lw     $t9, GOT_objSetAnim($gp)
/* 4D60 */ or     $a0, $s1, $zero
/* 4D64 */ addiu  $a1, $zero, 0x106
/* 4D68 */ addiu  $a2, $zero, 0x0
/* 4D6C */ jalr   $t9
/* 4D70 */ or     $a3, $zero, $zero
/* 4D74 */ lw     $gp, 0x20($sp)
/* 4D78 */ b      .L4F28
/* 4D7C */ sw     $zero, 0x5F8($s0)
.L4D80:
/* 4D80 */ lw     $t9, 0x4($s0)
/* 4D84 */ lbu    $t0, 0x1($t9)
/* 4D88 */ beqz   $t0, .L4DA8
/* 4D8C */ nop
/* 4D90 */ lw     $t1, 0x5F8($s0)
/* 4D94 */ addiu  $t2, $zero, 0x2
/* 4D98 */ beqz   $t1, .L4DA8
/* 4D9C */ nop
/* 4DA0 */ b      .L4F28
/* 4DA4 */ sb     $t2, 0x1A($s0)
.L4DA8:
/* 4DA8 */ lw     $t9, GOT_page1($gp)
/* 4DAC */ or     $a0, $s1, $zero
/* 4DB0 */ addiu  $t9, $t9, %lo(Tricky_turnToTarget)
/* 4DB4 */ jalr   $t9
/* 4DB8 */ nop
/* 4DBC */ lw     $gp, 0x20($sp)
/* 4DC0 */ or     $a0, $zero, $zero
/* 4DC4 */ addiu  $a1, $zero, 0xA
/* 4DC8 */ lw     $t9, GOT_mathRnd($gp)
/* 4DCC */ jalr   $t9
/* 4DD0 */ nop
/* 4DD4 */ bnez   $v0, .L4F28
/* 4DD8 */ lw     $gp, 0x20($sp)
/* 4DDC */ lw     $t9, GOT_mathRnd($gp)
/* 4DE0 */ addiu  $a0, $zero, 0xA
/* 4DE4 */ addiu  $a1, $zero, 0xC
/* 4DE8 */ jalr   $t9
/* 4DEC */ nop
/* 4DF0 */ lw     $gp, 0x20($sp)
/* 4DF4 */ sll    $t3, $v0, 2
/* 4DF8 */ subu   $t3, $t3, $v0
/* 4DFC */ lw     $t4, GOT_data($gp)
/* 4E00 */ lw     $t9, GOT_page1($gp)
/* 4E04 */ sll    $t3, $t3, 1
/* 4E08 */ addiu  $t4, $t4, %lo(data_0)
/* 4E0C */ addiu  $t9, $t9, %lo(Tricky_playVoice)
/* 4E10 */ addu   $a2, $t3, $t4
/* 4E14 */ or     $a0, $s1, $zero
/* 4E18 */ jalr   $t9
/* 4E1C */ or     $a1, $s0, $zero
/* 4E20 */ b      .L4F28
/* 4E24 */ lw     $gp, 0x20($sp)
.L4E28:
/* 4E28 */ lw     $t9, GOT_text($gp)
/* 4E2C */ or     $a0, $s1, $zero
/* 4E30 */ lui    $a1, 0x41C8
/* 4E34 */ addiu  $t9, $t9, %lo(Tricky_moveToTarget)
/* 4E38 */ jalr   $t9
/* 4E3C */ or     $a2, $s0, $zero
/* 4E40 */ bnez   $v0, .L4F28
/* 4E44 */ lw     $gp, 0x20($sp)
/* 4E48 */ lw     $t9, GOT_page1($gp)
/* 4E4C */ or     $a0, $s1, $zero
/* 4E50 */ or     $a1, $s0, $zero
/* 4E54 */ addiu  $t9, $t9, %lo(Tricky_startFlame)
/* 4E58 */ jalr   $t9
/* 4E5C */ nop
/* 4E60 */ lw     $v0, 0x4($s0)
/* 4E64 */ lw     $gp, 0x20($sp)
/* 4E68 */ or     $a0, $s1, $zero
/* 4E6C */ lbu    $t5, 0x1($v0)
/* 4E70 */ addiu  $a1, $zero, 0x205
/* 4E74 */ addiu  $a2, $zero, 0x0
/* 4E78 */ addiu  $t6, $t5, -0x1
/* 4E7C */ sb     $t6, 0x1($v0)
/* 4E80 */ lw     $t9, GOT_objSetAnim($gp)
/* 4E84 */ or     $a3, $zero, $zero
/* 4E88 */ jalr   $t9
/* 4E8C */ nop
/* 4E90 */ lw     $gp, 0x20($sp)
/* 4E94 */ lw     $t7, 0x4C($s0)
/* 4E98 */ addiu  $t9, $zero, 0x3
/* 4E9C */ lw     $at, GOT_ro($gp)
/* 4EA0 */ ori    $t8, $t7, 0x10
/* 4EA4 */ lwc1   $f4, %lo(ro_A60)($at)
/* 4EA8 */ sw     $t8, 0x4C($s0)
/* 4EAC */ sb     $t9, 0x1A($s0)
/* 4EB0 */ sw     $zero, 0x5F8($s0)
/* 4EB4 */ b      .L4F28
/* 4EB8 */ swc1   $f4, 0x38($s0)
.L4EBC:
/* 4EBC */ lw     $at, GOT_ro($gp)
/* 4EC0 */ lwc1   $f6, 0x98($s1)
/* 4EC4 */ lwc1   $f8, %lo(ro_A64)($at)
/* 4EC8 */ c.le.s $f8, $f6
/* 4ECC */ nop
/* 4ED0 */ bc1f   .L4F10
/* 4ED4 */ nop
/* 4ED8 */ lw     $t9, GOT_page1($gp)
/* 4EDC */ or     $a0, $s1, $zero
/* 4EE0 */ or     $a1, $s0, $zero
/* 4EE4 */ addiu  $t9, $t9, %lo(Tricky_endFlame)
/* 4EE8 */ jalr   $t9
/* 4EEC */ nop
/* 4EF0 */ lw     $gp, 0x20($sp)
/* 4EF4 */ or     $a0, $s0, $zero
/* 4EF8 */ lw     $t9, GOT_page1($gp)
/* 4EFC */ addiu  $t9, $t9, %lo(Tricky_resetToFollow)
/* 4F00 */ jalr   $t9
/* 4F04 */ nop
/* 4F08 */ b      .L4F28
/* 4F0C */ lw     $gp, 0x20($sp)
.L4F10:
/* 4F10 */ lw     $t9, GOT_page1($gp)
/* 4F14 */ or     $a0, $s1, $zero
/* 4F18 */ addiu  $t9, $t9, %lo(Tricky_turnToTarget)
/* 4F1C */ jalr   $t9
/* 4F20 */ nop
/* 4F24 */ lw     $gp, 0x20($sp)
.L4F28:
/* 4F28 */ lw     $ra, 0x24($sp)
.L4F2C:
/* 4F2C */ lw     $s0, 0x18($sp)
/* 4F30 */ lw     $s1, 0x1C($sp)
/* 4F34 */ jr     $ra
/* 4F38 */ addiu  $sp, $sp, 0x28

# walks to a point without route search; returns 0 when there
glabel Tricky_walkStraight
/* 4F3C */ lui    $gp, 0x0
/* 4F40 */ ori    $gp, $gp, 0x0
/* 4F44 */ nop
/* 4F48 */ addiu  $sp, $sp, -0x38
/* 4F4C */ mtc1   $a1, $f14
/* 4F50 */ or     $a1, $a2, $zero
/* 4F54 */ sw     $ra, 0x1C($sp)
/* 4F58 */ sw     $gp, 0x18($sp)
/* 4F5C */ lwc1   $f4, 0x0($a3)
/* 4F60 */ lwc1   $f6, 0xC($a0)
/* 4F64 */ lwc1   $f16, 0x20($a1)
/* 4F68 */ lwc1   $f8, 0x8($a3)
/* 4F6C */ lwc1   $f10, 0x14($a0)
/* 4F70 */ sub.s  $f2, $f4, $f6
/* 4F74 */ lui    $at, 0x4120
/* 4F78 */ swc1   $f16, 0x20($sp)
/* 4F7C */ lwc1   $f18, 0x20($sp)
/* 4F80 */ mtc1   $at, $f4
/* 4F84 */ sub.s  $f12, $f8, $f10
/* 4F88 */ lw     $t8, GOT_data($gp)
/* 4F8C */ mul.s  $f6, $f18, $f4
/* 4F90 */ lui    $at, 0x3FC0
/* 4F94 */ addiu  $t8, $t8, %lo(data_A4)
/* 4F98 */ addiu  $a2, $a1, 0x20
/* 4F9C */ trunc.w.s $f8, $f6
/* 4FA0 */ mfc1   $v0, $f8
/* 4FA4 */ nop
/* 4FA8 */ sll    $t7, $v0, 2
/* 4FAC */ addu   $t9, $t7, $t8
/* 4FB0 */ lwc1   $f10, 0x0($t9)
/* 4FB4 */ add.s  $f0, $f10, $f14
/* 4FB8 */ mul.s  $f0, $f0, $f0
/* 4FBC */ nop
/* 4FC0 */ mul.s  $f16, $f2, $f2
/* 4FC4 */ nop
/* 4FC8 */ mul.s  $f4, $f12, $f12
/* 4FCC */ add.s  $f6, $f16, $f4
/* 4FD0 */ c.lt.s $f0, $f6
/* 4FD4 */ nop
/* 4FD8 */ bc1f   .L500C
/* 4FDC */ nop
/* 4FE0 */ lw     $t9, GOT_page1($gp)
/* 4FE4 */ mtc1   $at, $f14
/* 4FE8 */ mov.s  $f12, $f18
/* 4FEC */ addiu  $t9, $t9, %lo(Tricky_speedUp)
/* 4FF0 */ sw     $a0, 0x38($sp)
/* 4FF4 */ jalr   $t9
/* 4FF8 */ sw     $a3, 0x44($sp)
/* 4FFC */ lw     $gp, 0x18($sp)
/* 5000 */ lw     $a0, 0x38($sp)
/* 5004 */ b      .L5050
/* 5008 */ lw     $a3, 0x44($sp)
.L500C:
/* 500C */ lw     $at, GOT_ro($gp)
/* 5010 */ lwc1   $f4, 0x20($sp)
/* 5014 */ mtc1   $zero, $f0
/* 5018 */ lwc1   $f8, %lo(ro_A68)($at)
/* 501C */ lw     $at, GOT_D_8008C958($gp)
/* 5020 */ or     $v0, $zero, $zero
/* 5024 */ lwc1   $f10, 0x0($at)
/* 5028 */ mul.s  $f16, $f8, $f10
/* 502C */ add.s  $f6, $f4, $f16
/* 5030 */ swc1   $f6, 0x20($a1)
/* 5034 */ lwc1   $f18, 0x20($a1)
/* 5038 */ c.lt.s $f18, $f0
/* 503C */ nop
/* 5040 */ bc1f   .L5050
/* 5044 */ nop
/* 5048 */ b      .L506C
/* 504C */ swc1   $f0, 0x20($a1)
.L5050:
/* 5050 */ lw     $t9, GOT_page1($gp)
/* 5054 */ or     $a1, $a3, $zero
/* 5058 */ addiu  $t9, $t9, %lo(Tricky_stepTowards)
/* 505C */ jalr   $t9
/* 5060 */ nop
/* 5064 */ lw     $gp, 0x18($sp)
/* 5068 */ addiu  $v0, $zero, 0x1
.L506C:
/* 506C */ lw     $ra, 0x1C($sp)
/* 5070 */ addiu  $sp, $sp, 0x38
/* 5074 */ jr     $ra
/* 5078 */ nop

# animation 15h towards the next route point, speed 1.5, voice
glabel Tricky_startJump
/* 507C */ lui    $gp, 0x0
/* 5080 */ ori    $gp, $gp, 0x0
/* 5084 */ nop
/* 5088 */ addiu  $sp, $sp, -0x20
/* 508C */ sw     $s0, 0x14($sp)
/* 5090 */ or     $s0, $a1, $zero
/* 5094 */ sw     $ra, 0x1C($sp)
/* 5098 */ sw     $gp, 0x18($sp)
/* 509C */ sw     $a0, 0x20($sp)
/* 50A0 */ lw     $t9, GOT_page1($gp)
/* 50A4 */ lw     $a1, 0x468($s0)
/* 50A8 */ lw     $a0, 0x20($sp)
/* 50AC */ addiu  $t9, $t9, %lo(Tricky_getDirection)
/* 50B0 */ addiu  $a2, $s0, 0x30
/* 50B4 */ jalr   $t9
/* 50B8 */ addiu  $a1, $a1, 0x8
/* 50BC */ lui    $at, 0x3FC0
/* 50C0 */ mtc1   $at, $f4
/* 50C4 */ lw     $gp, 0x18($sp)
/* 50C8 */ addiu  $a1, $zero, 0x15
/* 50CC */ swc1   $f4, 0x20($s0)
/* 50D0 */ lw     $t9, GOT_objSetAnim($gp)
/* 50D4 */ lw     $a0, 0x20($sp)
/* 50D8 */ addiu  $a2, $zero, 0x0
/* 50DC */ jalr   $t9
/* 50E0 */ or     $a3, $zero, $zero
/* 50E4 */ lw     $gp, 0x18($sp)
/* 50E8 */ addiu  $t6, $zero, 0x9
/* 50EC */ sb     $t6, 0x19($s0)
/* 50F0 */ lw     $t9, GOT_mathRnd($gp)
/* 50F4 */ addiu  $a0, $zero, 0x7
/* 50F8 */ addiu  $a1, $zero, 0x9
/* 50FC */ jalr   $t9
/* 5100 */ nop
/* 5104 */ lw     $gp, 0x18($sp)
/* 5108 */ sll    $t7, $v0, 2
/* 510C */ subu   $t7, $t7, $v0
/* 5110 */ lw     $t8, GOT_data($gp)
/* 5114 */ lw     $t9, GOT_page1($gp)
/* 5118 */ sll    $t7, $t7, 1
/* 511C */ addiu  $t8, $t8, %lo(data_0)
/* 5120 */ addiu  $t9, $t9, %lo(Tricky_playVoice)
/* 5124 */ addu   $a2, $t7, $t8
/* 5128 */ lw     $a0, 0x20($sp)
/* 512C */ jalr   $t9
/* 5130 */ or     $a1, $s0, $zero
/* 5134 */ lw     $gp, 0x18($sp)
/* 5138 */ lw     $ra, 0x1C($sp)
/* 513C */ lw     $s0, 0x14($sp)
/* 5140 */ addiu  $sp, $sp, 0x20
/* 5144 */ jr     $ra
/* 5148 */ nop

# animation 17h or 18h, movement scaled to the height of the next route point
glabel Tricky_startClimbUp
/* 514C */ lui    $gp, 0x0
/* 5150 */ ori    $gp, $gp, 0x0
/* 5154 */ nop
/* 5158 */ addiu  $sp, $sp, -0x28
/* 515C */ sw     $s1, 0x1C($sp)
/* 5160 */ sw     $s0, 0x18($sp)
/* 5164 */ or     $s0, $a1, $zero
/* 5168 */ or     $s1, $a0, $zero
/* 516C */ sw     $ra, 0x24($sp)
/* 5170 */ sw     $gp, 0x20($sp)
/* 5174 */ lw     $t9, GOT_page1($gp)
/* 5178 */ lw     $a1, 0x468($s0)
/* 517C */ or     $a0, $s1, $zero
/* 5180 */ addiu  $t9, $t9, %lo(Tricky_getDirection)
/* 5184 */ addiu  $a2, $s0, 0x30
/* 5188 */ jalr   $t9
/* 518C */ addiu  $a1, $a1, 0x8
/* 5190 */ lw     $t6, 0x4C($s0)
/* 5194 */ lw     $gp, 0x20($sp)
/* 5198 */ lw     $t8, 0x468($s0)
/* 519C */ ori    $t7, $t6, 0xC0
/* 51A0 */ sw     $t7, 0x4C($s0)
/* 51A4 */ lwc1   $f6, 0x10($s1)
/* 51A8 */ lwc1   $f4, 0xC($t8)
/* 51AC */ lw     $at, GOT_ro($gp)
/* 51B0 */ addiu  $a1, $zero, 0x17
/* 51B4 */ sub.s  $f8, $f4, $f6
/* 51B8 */ lwc1   $f10, %lo(ro_A6C)($at)
/* 51BC */ lui    $at, 0x3F80
/* 51C0 */ mtc1   $at, $f18
/* 51C4 */ div.s  $f16, $f8, $f10
/* 51C8 */ lui    $at, 0x3FC0
/* 51CC */ mtc1   $at, $f4
/* 51D0 */ lwc1   $f6, 0x20($s0)
/* 51D4 */ or     $a0, $s1, $zero
/* 51D8 */ swc1   $f18, 0x40($s0)
/* 51DC */ c.eq.s $f4, $f6
/* 51E0 */ nop
/* 51E4 */ bc1f   .L5214
/* 51E8 */ swc1   $f16, 0x44($s0)
/* 51EC */ lw     $t9, GOT_objSetAnim($gp)
/* 51F0 */ or     $a0, $s1, $zero
/* 51F4 */ addiu  $a2, $zero, 0x0
/* 51F8 */ jalr   $t9
/* 51FC */ or     $a3, $zero, $zero
/* 5200 */ lw     $gp, 0x20($sp)
/* 5204 */ lw     $at, GOT_ro($gp)
/* 5208 */ lwc1   $f8, %lo(ro_A70)($at)
/* 520C */ b      .L5238
/* 5210 */ swc1   $f8, 0x38($s0)
.L5214:
/* 5214 */ lw     $t9, GOT_objSetAnim($gp)
/* 5218 */ addiu  $a1, $zero, 0x18
/* 521C */ addiu  $a2, $zero, 0x0
/* 5220 */ jalr   $t9
/* 5224 */ or     $a3, $zero, $zero
/* 5228 */ lw     $gp, 0x20($sp)
/* 522C */ lw     $at, GOT_ro($gp)
/* 5230 */ lwc1   $f10, %lo(ro_A74)($at)
/* 5234 */ swc1   $f10, 0x38($s0)
.L5238:
/* 5238 */ addiu  $t9, $zero, 0xC
/* 523C */ sb     $t9, 0x19($s0)
/* 5240 */ lw     $t9, GOT_page1($gp)
/* 5244 */ or     $a0, $s1, $zero
/* 5248 */ addiu  $a1, $s0, 0x3C8
/* 524C */ addiu  $t9, $t9, %lo(Tricky_finishCurve)
/* 5250 */ jalr   $t9
/* 5254 */ nop
/* 5258 */ lw     $gp, 0x20($sp)
/* 525C */ addiu  $a0, $zero, 0x7
/* 5260 */ addiu  $a1, $zero, 0x9
/* 5264 */ lw     $t9, GOT_mathRnd($gp)
/* 5268 */ jalr   $t9
/* 526C */ nop
/* 5270 */ lw     $gp, 0x20($sp)
/* 5274 */ sll    $t0, $v0, 2
/* 5278 */ subu   $t0, $t0, $v0
/* 527C */ lw     $t1, GOT_data($gp)
/* 5280 */ lw     $t9, GOT_page1($gp)
/* 5284 */ sll    $t0, $t0, 1
/* 5288 */ addiu  $t1, $t1, %lo(data_0)
/* 528C */ addiu  $t9, $t9, %lo(Tricky_playVoice)
/* 5290 */ addu   $a2, $t0, $t1
/* 5294 */ or     $a0, $s1, $zero
/* 5298 */ jalr   $t9
/* 529C */ or     $a1, $s0, $zero
/* 52A0 */ lw     $gp, 0x20($sp)
/* 52A4 */ lw     $ra, 0x24($sp)
/* 52A8 */ lw     $s0, 0x18($sp)
/* 52AC */ lw     $s1, 0x1C($sp)
/* 52B0 */ jr     $ra
/* 52B4 */ addiu  $sp, $sp, 0x28

# animation 19h, movement scaled to the depth of the next route point
glabel Tricky_startClimbDown
/* 52B8 */ lui    $gp, 0x0
/* 52BC */ ori    $gp, $gp, 0x0
/* 52C0 */ nop
/* 52C4 */ addiu  $sp, $sp, -0x28
/* 52C8 */ sw     $s1, 0x1C($sp)
/* 52CC */ sw     $s0, 0x18($sp)
/* 52D0 */ or     $s0, $a1, $zero
/* 52D4 */ or     $s1, $a0, $zero
/* 52D8 */ sw     $ra, 0x24($sp)
/* 52DC */ sw     $gp, 0x20($sp)
/* 52E0 */ lw     $t9, GOT_page1($gp)
/* 52E4 */ lw     $a1, 0x468($s0)
/* 52E8 */ or     $a0, $s1, $zero
/* 52EC */ addiu  $t9, $t9, %lo(Tricky_getDirection)
/* 52F0 */ addiu  $a2, $s0, 0x30
/* 52F4 */ jalr   $t9
/* 52F8 */ addiu  $a1, $a1, 0x8
/* 52FC */ lw     $t6, 0x4C($s0)
/* 5300 */ lw     $gp, 0x20($sp)
/* 5304 */ lw     $t8, 0x468($s0)
/* 5308 */ ori    $t7, $t6, 0xC0
/* 530C */ sw     $t7, 0x4C($s0)
/* 5310 */ lwc1   $f4, 0x10($s1)
/* 5314 */ lwc1   $f6, 0xC($t8)
/* 5318 */ lw     $at, GOT_ro($gp)
/* 531C */ or     $a0, $s1, $zero
/* 5320 */ sub.s  $f8, $f4, $f6
/* 5324 */ lwc1   $f10, %lo(ro_A78)($at)
/* 5328 */ lui    $at, 0x3F80
/* 532C */ mtc1   $at, $f18
/* 5330 */ div.s  $f16, $f8, $f10
/* 5334 */ addiu  $a1, $zero, 0x19
/* 5338 */ swc1   $f18, 0x40($s0)
/* 533C */ addiu  $a2, $zero, 0x0
/* 5340 */ or     $a3, $zero, $zero
/* 5344 */ swc1   $f16, 0x44($s0)
/* 5348 */ lw     $t9, GOT_objSetAnim($gp)
/* 534C */ jalr   $t9
/* 5350 */ nop
/* 5354 */ lw     $gp, 0x20($sp)
/* 5358 */ addiu  $t9, $zero, 0xE
/* 535C */ or     $a0, $s1, $zero
/* 5360 */ lw     $at, GOT_ro($gp)
/* 5364 */ addiu  $a1, $s0, 0x3C8
/* 5368 */ lwc1   $f4, %lo(ro_A7C)($at)
/* 536C */ sb     $t9, 0x19($s0)
/* 5370 */ lw     $t9, GOT_page1($gp)
/* 5374 */ swc1   $f4, 0x38($s0)
/* 5378 */ addiu  $t9, $t9, %lo(Tricky_finishCurve)
/* 537C */ jalr   $t9
/* 5380 */ nop
/* 5384 */ lw     $gp, 0x20($sp)
/* 5388 */ addiu  $a0, $zero, 0x7
/* 538C */ addiu  $a1, $zero, 0x9
/* 5390 */ lw     $t9, GOT_mathRnd($gp)
/* 5394 */ jalr   $t9
/* 5398 */ nop
/* 539C */ lw     $gp, 0x20($sp)
/* 53A0 */ sll    $t0, $v0, 2
/* 53A4 */ subu   $t0, $t0, $v0
/* 53A8 */ lw     $t1, GOT_data($gp)
/* 53AC */ lw     $t9, GOT_page1($gp)
/* 53B0 */ sll    $t0, $t0, 1
/* 53B4 */ addiu  $t1, $t1, %lo(data_0)
/* 53B8 */ addiu  $t9, $t9, %lo(Tricky_playVoice)
/* 53BC */ addu   $a2, $t0, $t1
/* 53C0 */ or     $a0, $s1, $zero
/* 53C4 */ jalr   $t9
/* 53C8 */ or     $a1, $s0, $zero
/* 53CC */ lw     $gp, 0x20($sp)
/* 53D0 */ lw     $ra, 0x24($sp)
/* 53D4 */ lw     $s0, 0x18($sp)
/* 53D8 */ lw     $s1, 0x1C($sp)
/* 53DC */ jr     $ra
/* 53E0 */ addiu  $sp, $sp, 0x28

# walks by walk groups and route points, jumps and climbs; 0 arrived, 1 on the way, 2 no way
glabel Tricky_moveToTarget
/* 53E4 */ lui    $gp, 0x0
/* 53E8 */ ori    $gp, $gp, 0x0
/* 53EC */ nop
/* 53F0 */ addiu  $sp, $sp, -0xC8
/* 53F4 */ sw     $s2, 0x24($sp)
/* 53F8 */ sw     $s0, 0x1C($sp)
/* 53FC */ or     $s0, $a2, $zero
/* 5400 */ or     $s2, $a0, $zero
/* 5404 */ sw     $ra, 0x2C($sp)
/* 5408 */ sw     $gp, 0x28($sp)
/* 540C */ sw     $s1, 0x20($sp)
/* 5410 */ sw     $a1, 0xCC($sp)
/* 5414 */ lw     $t6, GOT_gDLL_walkgroups($gp)
/* 5418 */ lw     $s1, 0x2C($s0)
/* 541C */ addiu  $a0, $s2, 0xC
/* 5420 */ lw     $t6, 0x0($t6)
/* 5424 */ sw     $a0, 0x3C($sp)
/* 5428 */ or     $a1, $zero, $zero
/* 542C */ lw     $t7, 0x0($t6)
/* 5430 */ lw     $t9, 0x8($t7)  # gDLL_walkgroups[1]
/* 5434 */ jalr   $t9
/* 5438 */ nop
/* 543C */ lw     $gp, 0x28($sp)
/* 5440 */ beqz   $v0, .L5478
/* 5444 */ sw     $v0, 0xC0($sp)
/* 5448 */ lhu    $t8, 0xA4($s0)
/* 544C */ addiu  $at, $zero, -0x401
/* 5450 */ beq    $v0, $t8, .L5478
/* 5454 */ nop
/* 5458 */ lw     $t3, 0x4C($s0)
/* 545C */ sh     $v0, 0xA4($s0)
/* 5460 */ sh     $zero, 0x6C($s0)
/* 5464 */ and    $t4, $t3, $at
/* 5468 */ sw     $t4, 0x4C($s0)
/* 546C */ sh     $zero, 0x6E($s0)
/* 5470 */ sh     $zero, 0x70($s0)
/* 5474 */ sh     $zero, 0x72($s0)
.L5478:
/* 5478 */ lw     $t5, GOT_gDLL_walkgroups($gp)
/* 547C */ or     $a0, $s1, $zero
/* 5480 */ addiu  $a1, $sp, 0x44
/* 5484 */ lw     $t5, 0x0($t5)
/* 5488 */ lw     $t6, 0x0($t5)
/* 548C */ lw     $t9, 0x8($t6)  # gDLL_walkgroups[1]
/* 5490 */ jalr   $t9
/* 5494 */ nop
/* 5498 */ lw     $gp, 0x28($sp)
/* 549C */ sw     $v0, 0xBC($sp)
/* 54A0 */ addiu  $a0, $zero, 0x4E2
/* 54A4 */ lw     $t9, GOT_bitTableGet($gp)
/* 54A8 */ jalr   $t9
/* 54AC */ nop
/* 54B0 */ lw     $a2, 0xBC($sp)
/* 54B4 */ lw     $gp, 0x28($sp)
/* 54B8 */ sw     $v0, 0xB8($sp)
/* 54BC */ beqz   $a2, .L54E4
/* 54C0 */ nop
/* 54C4 */ beq    $a2, $v0, .L54E4
/* 54C8 */ nop
/* 54CC */ lw     $t9, GOT_bitTableSet($gp)
/* 54D0 */ sw     $a2, 0xB8($sp)
/* 54D4 */ addiu  $a0, $zero, 0x4E2
/* 54D8 */ jalr   $t9
/* 54DC */ or     $a1, $a2, $zero
/* 54E0 */ lw     $gp, 0x28($sp)
.L54E4:
/* 54E4 */ lw     $at, GOT_ro($gp)
/* 54E8 */ lwc1   $f0, 0x20($s0)
/* 54EC */ mtc1   $zero, $f2
/* 54F0 */ lwc1   $f4, %lo(ro_A80)($at)
/* 54F4 */ lw     $at, GOT_D_8008C958($gp)
/* 54F8 */ swc1   $f0, 0x84($sp)
/* 54FC */ lwc1   $f6, 0x0($at)
/* 5500 */ mul.s  $f8, $f4, $f6
/* 5504 */ add.s  $f10, $f0, $f8
/* 5508 */ swc1   $f10, 0x20($s0)
/* 550C */ lwc1   $f18, 0x20($s0)
/* 5510 */ c.lt.s $f18, $f2
/* 5514 */ nop
/* 5518 */ bc1f   .L5524
/* 551C */ nop
/* 5520 */ swc1   $f2, 0x20($s0)
.L5524:
/* 5524 */ lw     $t9, GOT_vec3fDistanceSquaredXZ($gp)
/* 5528 */ or     $a0, $s1, $zero
/* 552C */ lw     $a1, 0x3C($sp)
/* 5530 */ jalr   $t9
/* 5534 */ nop
/* 5538 */ lui    $at, 0x4120
/* 553C */ mtc1   $at, $f6
/* 5540 */ lwc1   $f4, 0x20($s0)
/* 5544 */ lw     $gp, 0x28($sp)
/* 5548 */ addiu  $t1, $sp, 0x44
/* 554C */ mul.s  $f8, $f4, $f6
/* 5550 */ trunc.w.s $f10, $f8
/* 5554 */ mfc1   $a0, $f10
/* 5558 */ nop
/* 555C */ slti   $at, $a0, 0x12
/* 5560 */ bnez   $at, .L5574
/* 5564 */ lui    $at, 0x42C8
/* 5568 */ mtc1   $at, $f2
/* 556C */ b      .L559C
/* 5570 */ c.lt.s $f2, $f0
.L5574:
/* 5574 */ lw     $t3, GOT_data($gp)
/* 5578 */ sll    $t8, $a0, 2
/* 557C */ lwc1   $f4, 0xCC($sp)
/* 5580 */ addiu  $t3, $t3, %lo(data_A4)
/* 5584 */ addu   $t4, $t8, $t3
/* 5588 */ lwc1   $f18, 0x0($t4)
/* 558C */ add.s  $f2, $f18, $f4
/* 5590 */ mul.s  $f2, $f2, $f2
/* 5594 */ nop
/* 5598 */ c.lt.s $f2, $f0
.L559C:
/* 559C */ lwc1   $f12, 0x84($sp)
/* 55A0 */ lui    $at, 0x43C8
/* 55A4 */ bc1fl  .L55D4
/* 55A8 */ mtc1   $at, $f6
/* 55AC */ lw     $t9, GOT_page1($gp)
/* 55B0 */ lui    $at, 0x3FC0
/* 55B4 */ mtc1   $at, $f14
/* 55B8 */ addiu  $t9, $t9, %lo(Tricky_speedUp)
/* 55BC */ jalr   $t9
/* 55C0 */ addiu  $a2, $s0, 0x20
/* 55C4 */ lw     $gp, 0x28($sp)
/* 55C8 */ b      .L562C
/* 55CC */ addiu  $t1, $sp, 0x44
/* 55D0 */ mtc1   $at, $f6
.L55D4:
/* 55D4 */ nop
/* 55D8 */ c.lt.s $f6, $f0
/* 55DC */ nop
/* 55E0 */ bc1fl  .L5630
/* 55E4 */ lw     $t2, 0xBC($sp)
/* 55E8 */ lw     $t9, GOT_page1($gp)
/* 55EC */ or     $a0, $s2, $zero
/* 55F0 */ addiu  $t9, $t9, %lo(Tricky_getTargetSpeed)
/* 55F4 */ jalr   $t9
/* 55F8 */ nop
/* 55FC */ lwc1   $f8, 0x20($s0)
/* 5600 */ lw     $gp, 0x28($sp)
/* 5604 */ addiu  $t1, $sp, 0x44
/* 5608 */ c.lt.s $f8, $f0
/* 560C */ lwc1   $f10, 0x84($sp)
/* 5610 */ bc1fl  .L5630
/* 5614 */ lw     $t2, 0xBC($sp)
/* 5618 */ c.lt.s $f0, $f10
/* 561C */ nop
/* 5620 */ bc1fl  .L5630
/* 5624 */ lw     $t2, 0xBC($sp)
/* 5628 */ swc1   $f0, 0x20($s0)
.L562C:
/* 562C */ lw     $t2, 0xBC($sp)
.L5630:
/* 5630 */ lhu    $v0, 0xA4($s0)
/* 5634 */ or     $a0, $zero, $zero
/* 5638 */ addiu  $t0, $zero, 0x4
/* 563C */ bne    $t2, $v0, .L570C
/* 5640 */ nop
/* 5644 */ lw     $t5, 0x4C($s0)
/* 5648 */ addiu  $v0, $zero, 0x1
/* 564C */ addiu  $a3, $zero, 0xC
/* 5650 */ ori    $t6, $t5, 0x400
/* 5654 */ sw     $t6, 0x4C($s0)
.L5658:
/* 5658 */ lbu    $a1, 0x45($sp)
/* 565C */ or     $v1, $v0, $zero
/* 5660 */ and    $t9, $a1, $v0
/* 5664 */ beql   $t9, $zero, .L56AC
/* 5668 */ sll    $v0, $v1, 1
/* 566C */ multu  $a0, $a3
/* 5670 */ sll    $a2, $a0, 1
/* 5674 */ addu   $t7, $t1, $a2
/* 5678 */ lhu    $t8, 0x2($t7)
/* 567C */ addu   $t3, $s0, $a2
/* 5680 */ sh     $t8, 0x6C($t3)
/* 5684 */ lwc1   $f18, 0x0($s1)
/* 5688 */ mflo   $t4
/* 568C */ addu   $v0, $s0, $t4
/* 5690 */ swc1   $f18, 0x74($v0)
/* 5694 */ lwc1   $f4, 0x4($s1)
/* 5698 */ swc1   $f4, 0x78($v0)
/* 569C */ lwc1   $f6, 0x8($s1)
/* 56A0 */ swc1   $f6, 0x7C($v0)
/* 56A4 */ lbu    $a1, 0x45($sp)
/* 56A8 */ sll    $v0, $v1, 1
.L56AC:
/* 56AC */ andi   $v1, $v0, 0xFF
/* 56B0 */ and    $t6, $a1, $v1
/* 56B4 */ beql   $t6, $zero, .L56F8
/* 56B8 */ sll    $v0, $v1, 1
/* 56BC */ multu  $a0, $a3
/* 56C0 */ sll    $a2, $a0, 1
/* 56C4 */ addu   $t9, $t1, $a2
/* 56C8 */ lhu    $t7, 0x4($t9)
/* 56CC */ addu   $t8, $s0, $a2
/* 56D0 */ sh     $t7, 0x6E($t8)
/* 56D4 */ lwc1   $f8, 0x0($s1)
/* 56D8 */ mflo   $t3
/* 56DC */ addu   $v0, $s0, $t3
/* 56E0 */ swc1   $f8, 0x80($v0)
/* 56E4 */ lwc1   $f10, 0x4($s1)
/* 56E8 */ swc1   $f10, 0x84($v0)
/* 56EC */ lwc1   $f18, 0x8($s1)
/* 56F0 */ swc1   $f18, 0x88($v0)
/* 56F4 */ sll    $v0, $v1, 1
.L56F8:
/* 56F8 */ andi   $t4, $v0, 0xFF
/* 56FC */ addiu  $a0, $a0, 0x2
/* 5700 */ bne    $a0, $t0, .L5658
/* 5704 */ or     $v0, $t4, $zero
/* 5708 */ lhu    $v0, 0xA4($s0)
.L570C:
/* 570C */ beqz   $t2, .L5724
/* 5710 */ nop
/* 5714 */ bne    $t2, $v0, .L5724
/* 5718 */ nop
/* 571C */ b      .L580C
/* 5720 */ sh     $zero, 0xA6($s0)
.L5724:
/* 5724 */ multu  $v0, $t2
/* 5728 */ lhu    $t9, 0x46($sp)
/* 572C */ mflo   $a3
/* 5730 */ sll    $t5, $a3, 16
/* 5734 */ sra    $t6, $t5, 16
/* 5738 */ beqz   $t6, .L580C
/* 573C */ or     $a3, $t6, $zero
/* 5740 */ bne    $t6, $t9, .L5770
/* 5744 */ lbu    $t7, 0x45($sp)
/* 5748 */ andi   $t8, $t7, 0x1
/* 574C */ beql   $t8, $zero, .L5774
/* 5750 */ lhu    $t3, 0x48($sp)
/* 5754 */ sh     $t6, 0xA6($s0)
/* 5758 */ lwc1   $f4, 0x0($s1)
/* 575C */ swc1   $f4, 0xA8($s0)
/* 5760 */ lwc1   $f6, 0x4($s1)
/* 5764 */ swc1   $f6, 0xAC($s0)
/* 5768 */ lwc1   $f8, 0x8($s1)
/* 576C */ swc1   $f8, 0xB0($s0)
.L5770:
/* 5770 */ lhu    $t3, 0x48($sp)
.L5774:
/* 5774 */ lbu    $t4, 0x45($sp)
/* 5778 */ bne    $a3, $t3, .L57A4
/* 577C */ andi   $t5, $t4, 0x2
/* 5780 */ beql   $t5, $zero, .L57A8
/* 5784 */ lhu    $t6, 0x4A($sp)
/* 5788 */ sh     $a3, 0xA6($s0)
/* 578C */ lwc1   $f10, 0x0($s1)
/* 5790 */ swc1   $f10, 0xA8($s0)
/* 5794 */ lwc1   $f18, 0x4($s1)
/* 5798 */ swc1   $f18, 0xAC($s0)
/* 579C */ lwc1   $f4, 0x8($s1)
/* 57A0 */ swc1   $f4, 0xB0($s0)
.L57A4:
/* 57A4 */ lhu    $t6, 0x4A($sp)
.L57A8:
/* 57A8 */ lbu    $t9, 0x45($sp)
/* 57AC */ bne    $a3, $t6, .L57D8
/* 57B0 */ andi   $t7, $t9, 0x4
/* 57B4 */ beql   $t7, $zero, .L57DC
/* 57B8 */ lhu    $t8, 0x4C($sp)
/* 57BC */ sh     $a3, 0xA6($s0)
/* 57C0 */ lwc1   $f6, 0x0($s1)
/* 57C4 */ swc1   $f6, 0xA8($s0)
/* 57C8 */ lwc1   $f8, 0x4($s1)
/* 57CC */ swc1   $f8, 0xAC($s0)
/* 57D0 */ lwc1   $f10, 0x8($s1)
/* 57D4 */ swc1   $f10, 0xB0($s0)
.L57D8:
/* 57D8 */ lhu    $t8, 0x4C($sp)
.L57DC:
/* 57DC */ lbu    $t3, 0x45($sp)
/* 57E0 */ bne    $a3, $t8, .L580C
/* 57E4 */ andi   $t4, $t3, 0x8
/* 57E8 */ beqz   $t4, .L580C
/* 57EC */ nop
/* 57F0 */ sh     $a3, 0xA6($s0)
/* 57F4 */ lwc1   $f18, 0x0($s1)
/* 57F8 */ swc1   $f18, 0xA8($s0)
/* 57FC */ lwc1   $f4, 0x4($s1)
/* 5800 */ swc1   $f4, 0xAC($s0)
/* 5804 */ lwc1   $f6, 0x8($s1)
/* 5808 */ swc1   $f6, 0xB0($s0)
.L580C:
/* 580C */ lw     $t5, GOT_gDLL_walkgroups($gp)
/* 5810 */ or     $a0, $s1, $zero
/* 5814 */ lw     $t5, 0x0($t5)
/* 5818 */ lw     $t6, 0x0($t5)
/* 581C */ lw     $t9, 0xC($t6)  # gDLL_walkgroups[2]
/* 5820 */ jalr   $t9
/* 5824 */ nop
/* 5828 */ lw     $gp, 0x28($sp)
/* 582C */ or     $a0, $s1, $zero
/* 5830 */ lhu    $a1, 0xA4($s0)
/* 5834 */ lw     $t7, GOT_gDLL_walkgroups($gp)
/* 5838 */ lw     $t7, 0x0($t7)
/* 583C */ lw     $t8, 0x0($t7)
/* 5840 */ lw     $t9, 0x10($t8)  # gDLL_walkgroups[3]
/* 5844 */ jalr   $t9
/* 5848 */ nop
/* 584C */ lw     $t3, 0x4C($s0)
/* 5850 */ lw     $gp, 0x28($sp)
/* 5854 */ andi   $t4, $t3, 0x400
/* 5858 */ beqz   $t4, .L5860
/* 585C */ nop
.L5860:
/* 5860 */ lw     $t5, GOT_gDLL_walkgroups($gp)
/* 5864 */ or     $a0, $s1, $zero
/* 5868 */ lhu    $a1, 0xA4($s0)
/* 586C */ lw     $t5, 0x0($t5)
/* 5870 */ lw     $t6, 0x0($t5)
/* 5874 */ lw     $t9, 0x10($t6)  # gDLL_walkgroups[3]
/* 5878 */ jalr   $t9
/* 587C */ nop
/* 5880 */ lbu    $t8, 0x19($s0)
/* 5884 */ sll    $a3, $v0, 16
/* 5888 */ sra    $t7, $a3, 16
/* 588C */ addiu  $at, $zero, 0xF
/* 5890 */ or     $a3, $t7, $zero
/* 5894 */ beq    $t8, $at, .L58FC
/* 5898 */ lw     $gp, 0x28($sp)
/* 589C */ lw     $t3, 0xBC($sp)
/* 58A0 */ sll    $t5, $v0, 16
/* 58A4 */ sra    $t6, $t5, 16
/* 58A8 */ beqz   $t3, .L58B8
/* 58AC */ lw     $t4, 0xC0($sp)
/* 58B0 */ beql   $t4, $t3, .L58F0
/* 58B4 */ addiu  $t8, $zero, 0x1
.L58B8:
/* 58B8 */ beql   $t6, $zero, .L5900
/* 58BC */ lbu    $v0, 0x19($s0)
/* 58C0 */ lw     $t9, GOT_gDLL_walkgroups($gp)
/* 58C4 */ lw     $a0, 0x3C($sp)
/* 58C8 */ lhu    $a1, 0xA4($s0)
/* 58CC */ lw     $t9, 0x0($t9)
/* 58D0 */ or     $a2, $a3, $zero
/* 58D4 */ lw     $t7, 0x0($t9)
/* 58D8 */ lw     $t9, 0x14($t7)  # gDLL_walkgroups[4]
/* 58DC */ jalr   $t9
/* 58E0 */ nop
/* 58E4 */ beqz   $v0, .L58FC
/* 58E8 */ lw     $gp, 0x28($sp)
/* 58EC */ addiu  $t8, $zero, 0x1
.L58F0:
/* 58F0 */ sb     $t8, 0x19($s0)
/* 58F4 */ b      .L5CD8
/* 58F8 */ andi   $v0, $t8, 0xFF
.L58FC:
/* 58FC */ lbu    $v0, 0x19($s0)
.L5900:
/* 5900 */ slti   $at, $v0, 0x5
/* 5904 */ beql   $at, $zero, .L5CDC
/* 5908 */ sltiu  $at, $v0, 0x10
/* 590C */ lw     $t4, GOT_gDLL_walkgroups($gp)
/* 5910 */ or     $a0, $s1, $zero
/* 5914 */ lhu    $a1, 0xA4($s0)
/* 5918 */ lw     $t4, 0x0($t4)
/* 591C */ lw     $t3, 0x0($t4)
/* 5920 */ lw     $t9, 0x10($t3)  # gDLL_walkgroups[3]
/* 5924 */ jalr   $t9
/* 5928 */ nop
/* 592C */ sll    $a3, $v0, 16
/* 5930 */ sll    $v1, $v0, 16
/* 5934 */ sra    $t6, $v1, 16
/* 5938 */ sra    $t5, $a3, 16
/* 593C */ or     $a3, $t5, $zero
/* 5940 */ or     $v1, $t6, $zero
/* 5944 */ lw     $gp, 0x28($sp)
/* 5948 */ beqz   $t6, .L5AC4
/* 594C */ addiu  $t0, $zero, 0x4
/* 5950 */ lw     $t7, 0xBC($sp)
/* 5954 */ or     $a0, $zero, $zero
/* 5958 */ or     $a2, $zero, $zero
/* 595C */ bnez   $t7, .L59A8
/* 5960 */ lw     $t3, 0xC0($sp)
/* 5964 */ or     $v0, $s0, $zero
.L5968:
/* 5968 */ lh     $t8, 0x6C($v0)
/* 596C */ addiu  $v0, $v0, 0x2
/* 5970 */ bnel   $v1, $t8, .L598C
/* 5974 */ addiu  $a0, $a0, 0x1
/* 5978 */ sb     $a0, 0x5B($sp)
/* 597C */ addiu  $t4, $zero, 0x2
/* 5980 */ b      .L5994
/* 5984 */ sb     $t4, 0x19($s0)
/* 5988 */ addiu  $a0, $a0, 0x1
.L598C:
/* 598C */ bne    $a0, $t0, .L5968
/* 5990 */ addiu  $a2, $a2, 0x2
.L5994:
/* 5994 */ addiu  $at, $zero, 0x8
/* 5998 */ bne    $a2, $at, .L5ABC
/* 599C */ nop
/* 59A0 */ b      .L5ABC
/* 59A4 */ sb     $zero, 0x19($s0)
.L59A8:
/* 59A8 */ beqz   $t3, .L59FC
/* 59AC */ lw     $t7, 0xC0($sp)
/* 59B0 */ or     $a0, $zero, $zero
/* 59B4 */ or     $a2, $zero, $zero
/* 59B8 */ or     $v0, $s0, $zero
.L59BC:
/* 59BC */ lh     $t9, 0x6C($v0)
/* 59C0 */ addiu  $v0, $v0, 0x2
/* 59C4 */ bnel   $v1, $t9, .L59E0
/* 59C8 */ addiu  $a0, $a0, 0x1
/* 59CC */ sb     $a0, 0x5B($sp)
/* 59D0 */ addiu  $t5, $zero, 0x2
/* 59D4 */ b      .L59E8
/* 59D8 */ sb     $t5, 0x19($s0)
/* 59DC */ addiu  $a0, $a0, 0x1
.L59E0:
/* 59E0 */ bne    $a0, $t0, .L59BC
/* 59E4 */ addiu  $a2, $a2, 0x2
.L59E8:
/* 59E8 */ addiu  $at, $zero, 0x8
/* 59EC */ bne    $a2, $at, .L5ABC
/* 59F0 */ addiu  $t6, $zero, 0x5
/* 59F4 */ b      .L5ABC
/* 59F8 */ sb     $t6, 0x19($s0)
.L59FC:
/* 59FC */ bnez   $t7, .L5A90
/* 5A00 */ nop
/* 5A04 */ lw     $t8, GOT_gDLL_walkgroups($gp)
/* 5A08 */ lw     $a0, 0x3C($sp)
/* 5A0C */ lhu    $a1, 0xA4($s0)
/* 5A10 */ lw     $t8, 0x0($t8)
/* 5A14 */ lw     $t4, 0x0($t8)
/* 5A18 */ lw     $t9, 0x10($t4)  # gDLL_walkgroups[3]
/* 5A1C */ jalr   $t9
/* 5A20 */ nop
/* 5A24 */ sll    $a3, $v0, 16
/* 5A28 */ sll    $v1, $v0, 16
/* 5A2C */ sra    $t5, $v1, 16
/* 5A30 */ sra    $t3, $a3, 16
/* 5A34 */ or     $a3, $t3, $zero
/* 5A38 */ beqz   $t5, .L5A90
/* 5A3C */ lw     $gp, 0x28($sp)
/* 5A40 */ lh     $t6, 0xA6($s0)
/* 5A44 */ addiu  $t7, $zero, 0x3
/* 5A48 */ bne    $t5, $t6, .L5A58
/* 5A4C */ nop
/* 5A50 */ b      .L5ABC
/* 5A54 */ sb     $t7, 0x19($s0)
.L5A58:
/* 5A58 */ lw     $t8, GOT_gDLL_walkgroups($gp)
/* 5A5C */ lw     $a0, 0x8($s0)
/* 5A60 */ addiu  $a1, $s0, 0xC0
/* 5A64 */ lw     $t8, 0x0($t8)
/* 5A68 */ or     $a2, $a3, $zero
/* 5A6C */ addiu  $a0, $a0, 0xC
/* 5A70 */ lw     $t4, 0x0($t8)
/* 5A74 */ lw     $t9, 0x20($t4)  # gDLL_walkgroups[7]
/* 5A78 */ jalr   $t9
/* 5A7C */ nop
/* 5A80 */ lw     $gp, 0x28($sp)
/* 5A84 */ addiu  $t3, $zero, 0x4
/* 5A88 */ b      .L5ABC
/* 5A8C */ sb     $t3, 0x19($s0)
.L5A90:
/* 5A90 */ lw     $t5, GOT_gDLL_walkgroups($gp)
/* 5A94 */ sb     $zero, 0x19($s0)
/* 5A98 */ lw     $a0, 0x3C($sp)
/* 5A9C */ lw     $t5, 0x0($t5)
/* 5AA0 */ lhu    $a1, 0xA4($s0)
/* 5AA4 */ or     $a2, $a3, $zero
/* 5AA8 */ lw     $t6, 0x0($t5)
/* 5AAC */ lw     $t9, 0x14($t6)  # gDLL_walkgroups[4]
/* 5AB0 */ jalr   $t9
/* 5AB4 */ nop
/* 5AB8 */ lw     $gp, 0x28($sp)
.L5ABC:
/* 5ABC */ b      .L5CD8
/* 5AC0 */ lbu    $v0, 0x19($s0)
.L5AC4:
/* 5AC4 */ lw     $t7, 0xBC($sp)
/* 5AC8 */ andi   $v0, $zero, 0xFF
/* 5ACC */ lw     $t8, 0xC0($sp)
/* 5AD0 */ bnez   $t7, .L5AE0
/* 5AD4 */ nop
/* 5AD8 */ b      .L5CD8
/* 5ADC */ sb     $zero, 0x19($s0)
.L5AE0:
/* 5AE0 */ beqz   $t8, .L5BB4
/* 5AE4 */ lw     $t4, 0xBC($sp)
/* 5AE8 */ multu  $t4, $t8
/* 5AEC */ lw     $t6, GOT_gDLL_walkgroups($gp)
/* 5AF0 */ lhu    $a1, 0xA4($s0)
/* 5AF4 */ lw     $a0, 0x3C($sp)
/* 5AF8 */ lw     $t6, 0x0($t6)
/* 5AFC */ mflo   $a3
/* 5B00 */ sll    $t3, $a3, 16
/* 5B04 */ sra    $a2, $t3, 16
/* 5B08 */ sw     $a2, 0x30($sp)
/* 5B0C */ lw     $t9, 0x0($t6)
/* 5B10 */ or     $a3, $a2, $zero
/* 5B14 */ lw     $t9, 0x14($t9)  # gDLL_walkgroups[4]
/* 5B18 */ jalr   $t9
/* 5B1C */ nop
/* 5B20 */ lw     $gp, 0x28($sp)
/* 5B24 */ lw     $a3, 0x30($sp)
/* 5B28 */ beqz   $v0, .L5B54
/* 5B2C */ addiu  $t0, $zero, 0x4
/* 5B30 */ lh     $t7, 0xA6($s0)
/* 5B34 */ addiu  $t4, $zero, 0x3
/* 5B38 */ addiu  $t8, $zero, 0x5
/* 5B3C */ bne    $a3, $t7, .L5B4C
/* 5B40 */ nop
/* 5B44 */ b      .L5BAC
/* 5B48 */ sb     $t4, 0x19($s0)
.L5B4C:
/* 5B4C */ b      .L5BAC
/* 5B50 */ sb     $t8, 0x19($s0)
.L5B54:
/* 5B54 */ or     $a0, $zero, $zero
/* 5B58 */ or     $a2, $zero, $zero
/* 5B5C */ or     $v0, $s0, $zero
.L5B60:
/* 5B60 */ lh     $t3, 0x6C($v0)
/* 5B64 */ addiu  $v0, $v0, 0x2
/* 5B68 */ bnel   $a3, $t3, .L5B84
/* 5B6C */ addiu  $a0, $a0, 0x1
/* 5B70 */ sb     $a0, 0x5B($sp)
/* 5B74 */ addiu  $t5, $zero, 0x2
/* 5B78 */ b      .L5B8C
/* 5B7C */ sb     $t5, 0x19($s0)
/* 5B80 */ addiu  $a0, $a0, 0x1
.L5B84:
/* 5B84 */ bne    $a0, $t0, .L5B60
/* 5B88 */ addiu  $a2, $a2, 0x2
.L5B8C:
/* 5B8C */ addiu  $at, $zero, 0x8
/* 5B90 */ beql   $a2, $at, .L5BA8
/* 5B94 */ addiu  $t9, $zero, 0x5
/* 5B98 */ lh     $t6, 0xA6($s0)
/* 5B9C */ beq    $a3, $t6, .L5BAC
/* 5BA0 */ nop
/* 5BA4 */ addiu  $t9, $zero, 0x5
.L5BA8:
/* 5BA8 */ sb     $t9, 0x19($s0)
.L5BAC:
/* 5BAC */ b      .L5CD8
/* 5BB0 */ lbu    $v0, 0x19($s0)
.L5BB4:
/* 5BB4 */ lw     $t7, GOT_gDLL_walkgroups($gp)
/* 5BB8 */ lw     $a0, 0x3C($sp)
/* 5BBC */ lhu    $a1, 0xA4($s0)
/* 5BC0 */ lw     $t7, 0x0($t7)
/* 5BC4 */ lw     $t4, 0x0($t7)
/* 5BC8 */ lw     $t9, 0x10($t4)  # gDLL_walkgroups[3]
/* 5BCC */ jalr   $t9
/* 5BD0 */ nop
/* 5BD4 */ sll    $a3, $v0, 16
/* 5BD8 */ sll    $v1, $v0, 16
/* 5BDC */ sra    $t3, $v1, 16
/* 5BE0 */ sra    $t8, $a3, 16
/* 5BE4 */ or     $a3, $t8, $zero
/* 5BE8 */ or     $v1, $t3, $zero
/* 5BEC */ lw     $gp, 0x28($sp)
/* 5BF0 */ beqz   $t3, .L5CD4
/* 5BF4 */ addiu  $t0, $zero, 0x4
/* 5BF8 */ lw     $t5, 0xBC($sp)
/* 5BFC */ lhu    $t6, 0xA4($s0)
/* 5C00 */ or     $a0, $zero, $zero
/* 5C04 */ or     $a2, $zero, $zero
/* 5C08 */ bne    $t5, $t6, .L5C80
/* 5C0C */ or     $v0, $s0, $zero
.L5C10:
/* 5C10 */ lh     $t7, 0x6C($v0)
/* 5C14 */ addiu  $v0, $v0, 0x2
/* 5C18 */ bnel   $v1, $t7, .L5C34
/* 5C1C */ addiu  $a0, $a0, 0x1
/* 5C20 */ sb     $a0, 0x5B($sp)
/* 5C24 */ addiu  $t4, $zero, 0x2
/* 5C28 */ b      .L5C3C
/* 5C2C */ sb     $t4, 0x19($s0)
/* 5C30 */ addiu  $a0, $a0, 0x1
.L5C34:
/* 5C34 */ bne    $a0, $t0, .L5C10
/* 5C38 */ addiu  $a2, $a2, 0x2
.L5C3C:
/* 5C3C */ addiu  $at, $zero, 0x8
/* 5C40 */ bne    $a2, $at, .L5CCC
/* 5C44 */ nop
/* 5C48 */ lw     $t9, GOT_gDLL_walkgroups($gp)
/* 5C4C */ lw     $a0, 0x8($s0)
/* 5C50 */ addiu  $a1, $s0, 0xC0
/* 5C54 */ lw     $t9, 0x0($t9)
/* 5C58 */ or     $a2, $a3, $zero
/* 5C5C */ addiu  $a0, $a0, 0xC
/* 5C60 */ lw     $t8, 0x0($t9)
/* 5C64 */ lw     $t9, 0x20($t8)  # gDLL_walkgroups[7]
/* 5C68 */ jalr   $t9
/* 5C6C */ nop
/* 5C70 */ lw     $gp, 0x28($sp)
/* 5C74 */ addiu  $t3, $zero, 0x4
/* 5C78 */ b      .L5CCC
/* 5C7C */ sb     $t3, 0x19($s0)
.L5C80:
/* 5C80 */ lh     $t5, 0xA6($s0)
/* 5C84 */ addiu  $t6, $zero, 0x3
/* 5C88 */ bne    $v1, $t5, .L5C98
/* 5C8C */ nop
/* 5C90 */ b      .L5CCC
/* 5C94 */ sb     $t6, 0x19($s0)
.L5C98:
/* 5C98 */ lw     $t7, GOT_gDLL_walkgroups($gp)
/* 5C9C */ lw     $a0, 0x8($s0)
/* 5CA0 */ addiu  $a1, $s0, 0xC0
/* 5CA4 */ lw     $t7, 0x0($t7)
/* 5CA8 */ or     $a2, $a3, $zero
/* 5CAC */ addiu  $a0, $a0, 0xC
/* 5CB0 */ lw     $t4, 0x0($t7)
/* 5CB4 */ lw     $t9, 0x20($t4)  # gDLL_walkgroups[7]
/* 5CB8 */ jalr   $t9
/* 5CBC */ nop
/* 5CC0 */ lw     $gp, 0x28($sp)
/* 5CC4 */ addiu  $t8, $zero, 0x4
/* 5CC8 */ sb     $t8, 0x19($s0)
.L5CCC:
/* 5CCC */ b      .L5CD8
/* 5CD0 */ lbu    $v0, 0x19($s0)
.L5CD4:
/* 5CD4 */ lbu    $v0, 0x19($s0)
.L5CD8:
/* 5CD8 */ sltiu  $at, $v0, 0x10
.L5CDC:
/* 5CDC */ beql   $at, $zero, .L70D4
/* 5CE0 */ slti   $at, $v0, 0x5
/* 5CE4 */ lw     $at, GOT_ro($gp)
/* 5CE8 */ sll    $t3, $v0, 2
/* 5CEC */ addu   $at, $at, $t3
/* 5CF0 */ lw     $t3, %lo(jtbl_A84)($at)
/* 5CF4 */ addu   $t3, $t3, $gp
/* 5CF8 */ jr     $t3
/* 5CFC */ nop
.L5D00:
/* 5D00 */ lw     $at, GOT_ro($gp)
/* 5D04 */ lwc1   $f4, 0x84($sp)
/* 5D08 */ mtc1   $zero, $f0
/* 5D0C */ lwc1   $f8, %lo(ro_AC4)($at)
/* 5D10 */ lw     $at, GOT_D_8008C958($gp)
/* 5D14 */ lwc1   $f10, 0x0($at)
/* 5D18 */ mul.s  $f18, $f8, $f10
/* 5D1C */ add.s  $f6, $f18, $f4
/* 5D20 */ swc1   $f6, 0x20($s0)
/* 5D24 */ lwc1   $f8, 0x20($s0)
/* 5D28 */ c.lt.s $f8, $f0
/* 5D2C */ nop
/* 5D30 */ bc1f   .L5D3C
/* 5D34 */ nop
/* 5D38 */ swc1   $f0, 0x20($s0)
.L5D3C:
/* 5D3C */ lw     $t9, GOT_page1($gp)
/* 5D40 */ or     $a0, $s2, $zero
/* 5D44 */ or     $a1, $s1, $zero
/* 5D48 */ addiu  $t9, $t9, %lo(Tricky_stepTowards)
/* 5D4C */ jalr   $t9
/* 5D50 */ nop
/* 5D54 */ lw     $gp, 0x28($sp)
/* 5D58 */ b      .L70D0
/* 5D5C */ lbu    $v0, 0x19($s0)
.L5D60:
/* 5D60 */ lwc1   $f10, 0x84($sp)
/* 5D64 */ mtc1   $zero, $f18
/* 5D68 */ nop
/* 5D6C */ c.eq.s $f10, $f18
/* 5D70 */ nop
/* 5D74 */ bc1tl  .L5DA4
/* 5D78 */ lwc1   $f4, 0x84($sp)
/* 5D7C */ lw     $t9, GOT_page1($gp)
/* 5D80 */ or     $a0, $s2, $zero
/* 5D84 */ or     $a1, $s1, $zero
/* 5D88 */ addiu  $t9, $t9, %lo(Tricky_stepTowards)
/* 5D8C */ jalr   $t9
/* 5D90 */ nop
/* 5D94 */ lw     $gp, 0x28($sp)
/* 5D98 */ b      .L70D0
/* 5D9C */ lbu    $v0, 0x19($s0)
.L5DA0:
/* 5DA0 */ lwc1   $f4, 0x84($sp)
.L5DA4:
/* 5DA4 */ mtc1   $zero, $f6
/* 5DA8 */ lbu    $t5, 0x5B($sp)
/* 5DAC */ c.eq.s $f4, $f6
/* 5DB0 */ sll    $t6, $t5, 2
/* 5DB4 */ subu   $t6, $t6, $t5
/* 5DB8 */ sll    $t6, $t6, 2
/* 5DBC */ bc1tl  .L5DEC
/* 5DC0 */ lwc1   $f8, 0x84($sp)
/* 5DC4 */ lw     $t9, GOT_page1($gp)
/* 5DC8 */ addu   $a1, $s0, $t6
/* 5DCC */ addiu  $a1, $a1, 0x74
/* 5DD0 */ addiu  $t9, $t9, %lo(Tricky_stepTowards)
/* 5DD4 */ jalr   $t9
/* 5DD8 */ or     $a0, $s2, $zero
/* 5DDC */ lw     $gp, 0x28($sp)
/* 5DE0 */ b      .L70D0
/* 5DE4 */ lbu    $v0, 0x19($s0)
.L5DE8:
/* 5DE8 */ lwc1   $f8, 0x84($sp)
.L5DEC:
/* 5DEC */ mtc1   $zero, $f10
/* 5DF0 */ nop
/* 5DF4 */ c.eq.s $f8, $f10
/* 5DF8 */ nop
/* 5DFC */ bc1tl  .L70D4
/* 5E00 */ slti   $at, $v0, 0x5
/* 5E04 */ lw     $t9, GOT_page1($gp)
/* 5E08 */ or     $a0, $s2, $zero
/* 5E0C */ addiu  $a1, $s0, 0xC0
/* 5E10 */ addiu  $t9, $t9, %lo(Tricky_stepTowards)
/* 5E14 */ jalr   $t9
/* 5E18 */ nop
/* 5E1C */ lw     $gp, 0x28($sp)
/* 5E20 */ b      .L70D0
/* 5E24 */ lbu    $v0, 0x19($s0)
.L5E28:
/* 5E28 */ lwc1   $f18, 0x84($sp)
/* 5E2C */ mtc1   $zero, $f4
/* 5E30 */ nop
/* 5E34 */ c.eq.s $f18, $f4
/* 5E38 */ nop
/* 5E3C */ bc1t   .L5E68
/* 5E40 */ nop
/* 5E44 */ lw     $t9, GOT_page1($gp)
/* 5E48 */ or     $a0, $s2, $zero
/* 5E4C */ addiu  $a1, $s0, 0xA8
/* 5E50 */ addiu  $t9, $t9, %lo(Tricky_stepTowards)
/* 5E54 */ jalr   $t9
/* 5E58 */ nop
/* 5E5C */ lw     $gp, 0x28($sp)
/* 5E60 */ b      .L70D0
/* 5E64 */ lbu    $v0, 0x19($s0)
.L5E68:
/* 5E68 */ lw     $t9, GOT_page1($gp)
/* 5E6C */ addiu  $a0, $s0, 0xCC
/* 5E70 */ addiu  $t9, $t9, %lo(Tricky_isSwimming)
/* 5E74 */ jalr   $t9
/* 5E78 */ nop
/* 5E7C */ bnez   $v0, .L60FC
/* 5E80 */ lw     $gp, 0x28($sp)
/* 5E84 */ lw     $t7, 0x2C($s0)
/* 5E88 */ lwc1   $f8, 0xC($s2)
/* 5E8C */ lw     $t9, GOT_arctan2f($gp)
/* 5E90 */ lwc1   $f6, 0x0($t7)
/* 5E94 */ sub.s  $f10, $f6, $f8
/* 5E98 */ swc1   $f10, 0x6C($sp)
/* 5E9C */ lw     $t4, 0x2C($s0)
/* 5EA0 */ lwc1   $f4, 0x14($s2)
/* 5EA4 */ lwc1   $f12, 0x6C($sp)
/* 5EA8 */ lwc1   $f18, 0x8($t4)
/* 5EAC */ neg.s  $f12, $f12
/* 5EB0 */ sub.s  $f6, $f18, $f4
/* 5EB4 */ swc1   $f6, 0x70($sp)
/* 5EB8 */ lwc1   $f14, 0x70($sp)
/* 5EBC */ jalr   $t9
/* 5EC0 */ neg.s  $f14, $f14
/* 5EC4 */ lh     $t9, 0x0($s2)
/* 5EC8 */ ori    $at, $zero, 0x8001
/* 5ECC */ lw     $gp, 0x28($sp)
/* 5ED0 */ subu   $s1, $t9, $v0
/* 5ED4 */ sll    $t6, $s1, 16
/* 5ED8 */ sra    $t7, $t6, 16
/* 5EDC */ slt    $at, $t7, $at
/* 5EE0 */ bnez   $at, .L5EFC
/* 5EE4 */ or     $s1, $t7, $zero
/* 5EE8 */ lui    $at, 0xFFFF
/* 5EEC */ ori    $at, $at, 0x1
/* 5EF0 */ addu   $s1, $t7, $at
/* 5EF4 */ sll    $t4, $s1, 16
/* 5EF8 */ sra    $s1, $t4, 16
.L5EFC:
/* 5EFC */ slti   $at, $s1, -0x8000
/* 5F00 */ beqz   $at, .L5F18
/* 5F04 */ ori    $at, $zero, 0xFFFF
/* 5F08 */ addu   $s1, $s1, $at
/* 5F0C */ sll    $t3, $s1, 16
/* 5F10 */ sra    $t9, $t3, 16
/* 5F14 */ or     $s1, $t9, $zero
.L5F18:
/* 5F18 */ bltz   $s1, .L5F28
/* 5F1C */ negu   $v1, $s1
/* 5F20 */ b      .L5F28
/* 5F24 */ or     $v1, $s1, $zero
.L5F28:
/* 5F28 */ slti   $at, $v1, 0x1A17
/* 5F2C */ bnez   $at, .L60FC
/* 5F30 */ sll    $t5, $s1, 2
/* 5F34 */ addu   $t5, $t5, $s1
/* 5F38 */ or     $s1, $t5, $zero
/* 5F3C */ bgez   $s1, .L5F4C
/* 5F40 */ sra    $t6, $s1, 2
/* 5F44 */ addiu  $at, $s1, 0x3
/* 5F48 */ sra    $t6, $at, 2
.L5F4C:
/* 5F4C */ sll    $t7, $t6, 16
/* 5F50 */ sra    $t4, $t7, 16
/* 5F54 */ blez   $t4, .L600C
/* 5F58 */ or     $s1, $t4, $zero
/* 5F5C */ slti   $at, $t4, 0x342F
/* 5F60 */ bnez   $at, .L5FBC
/* 5F64 */ or     $a0, $s2, $zero
/* 5F68 */ lw     $t9, GOT_objSetAnim($gp)
/* 5F6C */ or     $a0, $s2, $zero
/* 5F70 */ addiu  $a1, $zero, 0xC
/* 5F74 */ addiu  $a2, $zero, 0x0
/* 5F78 */ jalr   $t9
/* 5F7C */ or     $a3, $zero, $zero
/* 5F80 */ bltz   $s1, .L5F90
/* 5F84 */ lw     $gp, 0x28($sp)
/* 5F88 */ b      .L5F94
/* 5F8C */ or     $v1, $s1, $zero
.L5F90:
/* 5F90 */ negu   $v1, $s1
.L5F94:
/* 5F94 */ mtc1   $v1, $f8
/* 5F98 */ lw     $at, GOT_ro($gp)
/* 5F9C */ cvt.s.w $f10, $f8
/* 5FA0 */ lwc1   $f18, %lo(ro_AC8)($at)
/* 5FA4 */ lw     $at, GOT_ro($gp)
/* 5FA8 */ div.s  $f4, $f10, $f18
/* 5FAC */ swc1   $f4, 0x48($s0)
/* 5FB0 */ lwc1   $f6, %lo(ro_ACC)($at)
/* 5FB4 */ b      .L60B8
/* 5FB8 */ swc1   $f6, 0x38($s0)
.L5FBC:
/* 5FBC */ lw     $t9, GOT_objSetAnim($gp)
/* 5FC0 */ addiu  $a1, $zero, 0xA
/* 5FC4 */ addiu  $a2, $zero, 0x0
/* 5FC8 */ jalr   $t9
/* 5FCC */ or     $a3, $zero, $zero
/* 5FD0 */ bltz   $s1, .L5FE0
/* 5FD4 */ lw     $gp, 0x28($sp)
/* 5FD8 */ b      .L5FE4
/* 5FDC */ or     $v1, $s1, $zero
.L5FE0:
/* 5FE0 */ negu   $v1, $s1
.L5FE4:
/* 5FE4 */ mtc1   $v1, $f8
/* 5FE8 */ lw     $at, GOT_ro($gp)
/* 5FEC */ cvt.s.w $f10, $f8
/* 5FF0 */ lwc1   $f18, %lo(ro_AD0)($at)
/* 5FF4 */ lw     $at, GOT_ro($gp)
/* 5FF8 */ div.s  $f4, $f10, $f18
/* 5FFC */ swc1   $f4, 0x48($s0)
/* 6000 */ lwc1   $f6, %lo(ro_AD4)($at)
/* 6004 */ b      .L60B8
/* 6008 */ swc1   $f6, 0x38($s0)
.L600C:
/* 600C */ slti   $at, $s1, 0x342F
/* 6010 */ bnez   $at, .L606C
/* 6014 */ or     $a0, $s2, $zero
/* 6018 */ lw     $t9, GOT_objSetAnim($gp)
/* 601C */ or     $a0, $s2, $zero
/* 6020 */ addiu  $a1, $zero, 0xB
/* 6024 */ addiu  $a2, $zero, 0x0
/* 6028 */ jalr   $t9
/* 602C */ or     $a3, $zero, $zero
/* 6030 */ bltz   $s1, .L6040
/* 6034 */ lw     $gp, 0x28($sp)
/* 6038 */ b      .L6044
/* 603C */ or     $v1, $s1, $zero
.L6040:
/* 6040 */ negu   $v1, $s1
.L6044:
/* 6044 */ mtc1   $v1, $f8
/* 6048 */ lw     $at, GOT_ro($gp)
/* 604C */ cvt.s.w $f10, $f8
/* 6050 */ lwc1   $f18, %lo(ro_AD8)($at)
/* 6054 */ lw     $at, GOT_ro($gp)
/* 6058 */ div.s  $f4, $f10, $f18
/* 605C */ swc1   $f4, 0x48($s0)
/* 6060 */ lwc1   $f6, %lo(ro_ADC)($at)
/* 6064 */ b      .L60B8
/* 6068 */ swc1   $f6, 0x38($s0)
.L606C:
/* 606C */ lw     $t9, GOT_objSetAnim($gp)
/* 6070 */ addiu  $a1, $zero, 0x9
/* 6074 */ addiu  $a2, $zero, 0x0
/* 6078 */ jalr   $t9
/* 607C */ or     $a3, $zero, $zero
/* 6080 */ bltz   $s1, .L6090
/* 6084 */ lw     $gp, 0x28($sp)
/* 6088 */ b      .L6094
/* 608C */ or     $v1, $s1, $zero
.L6090:
/* 6090 */ negu   $v1, $s1
.L6094:
/* 6094 */ mtc1   $v1, $f8
/* 6098 */ lw     $at, GOT_ro($gp)
/* 609C */ cvt.s.w $f10, $f8
/* 60A0 */ lwc1   $f18, %lo(ro_AE0)($at)
/* 60A4 */ lw     $at, GOT_ro($gp)
/* 60A8 */ div.s  $f4, $f10, $f18
/* 60AC */ swc1   $f4, 0x48($s0)
/* 60B0 */ lwc1   $f6, %lo(ro_AE4)($at)
/* 60B4 */ swc1   $f6, 0x38($s0)
.L60B8:
/* 60B8 */ lwc1   $f8, 0x38($s0)
/* 60BC */ lwc1   $f10, 0x48($s0)
/* 60C0 */ lw     $t3, 0x4C($s0)
/* 60C4 */ lui    $at, 0x3F80
/* 60C8 */ div.s  $f18, $f8, $f10
/* 60CC */ mtc1   $at, $f16
/* 60D0 */ ori    $t9, $t3, 0x20
/* 60D4 */ ori    $t6, $t9, 0x40
/* 60D8 */ sw     $t9, 0x4C($s0)
/* 60DC */ addiu  $t8, $zero, 0xF
/* 60E0 */ sw     $t6, 0x4C($s0)
/* 60E4 */ ori    $t4, $t6, 0x100
/* 60E8 */ sb     $t8, 0x19($s0)
/* 60EC */ sw     $t4, 0x4C($s0)
/* 60F0 */ swc1   $f16, 0x3C($s0)
/* 60F4 */ swc1   $f16, 0x40($s0)
/* 60F8 */ swc1   $f18, 0x38($s0)
.L60FC:
/* 60FC */ b      .L70D0
/* 6100 */ lbu    $v0, 0x19($s0)
.L6104:
/* 6104 */ lw     $t9, GOT_vec3fDistanceSquaredXZ($gp)
/* 6108 */ lw     $a0, 0x3C0($s0)
/* 610C */ lw     $a1, 0x3C($sp)
/* 6110 */ jalr   $t9
/* 6114 */ addiu  $a0, $a0, 0x8
/* 6118 */ lw     $gp, 0x28($sp)
/* 611C */ lw     $a0, 0x3C0($s0)
/* 6120 */ lw     $a1, 0x3C($sp)
/* 6124 */ lw     $t9, GOT_vec3fDistanceSquaredXZ($gp)
/* 6128 */ addiu  $a0, $a0, 0x8
/* 612C */ jalr   $t9
/* 6130 */ nop
/* 6134 */ lui    $at, 0x4270
/* 6138 */ mtc1   $at, $f4
/* 613C */ lw     $gp, 0x28($sp)
/* 6140 */ or     $a0, $s0, $zero
/* 6144 */ c.lt.s $f0, $f4
/* 6148 */ nop
/* 614C */ bc1f   .L62CC
/* 6150 */ nop
/* 6154 */ lbu    $a3, 0x3C4($s0)
/* 6158 */ lw     $t9, GOT_text($gp)
/* 615C */ lw     $s1, 0x3C0($s0)
/* 6160 */ sw     $a3, 0x448($s0)
/* 6164 */ addiu  $t9, $t9, %lo(Tricky_getNextRoutePoint)
/* 6168 */ lw     $a2, 0xB8($sp)
/* 616C */ jalr   $t9
/* 6170 */ or     $a1, $s1, $zero
/* 6174 */ lw     $gp, 0x28($sp)
/* 6178 */ sw     $v0, 0xA0($sp)
/* 617C */ lbu    $a3, 0x3C4($s0)
/* 6180 */ lw     $t9, GOT_text($gp)
/* 6184 */ or     $a0, $s0, $zero
/* 6188 */ or     $a1, $v0, $zero
/* 618C */ addiu  $t9, $t9, %lo(Tricky_getNextRoutePoint)
/* 6190 */ jalr   $t9
/* 6194 */ lw     $a2, 0xB8($sp)
/* 6198 */ lw     $gp, 0x28($sp)
/* 619C */ addiu  $a0, $s0, 0x3C8
/* 61A0 */ sw     $a0, 0x34($sp)
/* 61A4 */ lw     $t8, GOT_gDLL_walkgroups($gp)
/* 61A8 */ or     $a1, $s1, $zero
/* 61AC */ lw     $a2, 0xA0($sp)
/* 61B0 */ lw     $t8, 0x0($t8)
/* 61B4 */ or     $a3, $v0, $zero
/* 61B8 */ lw     $t3, 0x0($t8)
/* 61BC */ lw     $t9, 0x24($t3)  # gDLL_walkgroups[8]
/* 61C0 */ jalr   $t9
/* 61C4 */ nop
/* 61C8 */ lw     $gp, 0x28($sp)
/* 61CC */ lui    $a1, 0x3DCC
/* 61D0 */ ori    $a1, $a1, 0xCCCD
/* 61D4 */ lw     $t9, GOT_curveMoveAdvance($gp)
/* 61D8 */ lw     $a0, 0x34($sp)
/* 61DC */ jalr   $t9
/* 61E0 */ nop
/* 61E4 */ lw     $gp, 0x28($sp)
/* 61E8 */ or     $a0, $s2, $zero
/* 61EC */ lw     $a1, 0x34($sp)
/* 61F0 */ lw     $t9, GOT_page1($gp)
/* 61F4 */ lw     $a2, 0x20($s0)
/* 61F8 */ addiu  $t9, $t9, %lo(Tricky_advanceCurve)
/* 61FC */ jalr   $t9
/* 6200 */ nop
/* 6204 */ lw     $gp, 0x28($sp)
/* 6208 */ or     $a0, $s2, $zero
/* 620C */ addiu  $a1, $s0, 0x430
/* 6210 */ lw     $t9, GOT_page1($gp)
/* 6214 */ addiu  $t9, $t9, %lo(Tricky_stepTowards)
/* 6218 */ jalr   $t9
/* 621C */ nop
/* 6220 */ lb     $t5, 0x1A($s1)
/* 6224 */ lw     $gp, 0x28($sp)
/* 6228 */ addiu  $t6, $t5, -0x1
/* 622C */ sltiu  $at, $t6, 0x7
/* 6230 */ beql   $at, $zero, .L62C4
/* 6234 */ addiu  $t8, $zero, 0x7
/* 6238 */ lw     $at, GOT_ro($gp)
/* 623C */ sll    $t6, $t6, 2
/* 6240 */ addu   $at, $at, $t6
/* 6244 */ lw     $t6, %lo(jtbl_AE8)($at)
/* 6248 */ addu   $t6, $t6, $gp
/* 624C */ jr     $t6
/* 6250 */ nop
.L6254:
/* 6254 */ lw     $t9, GOT_text($gp)
/* 6258 */ or     $a0, $s2, $zero
/* 625C */ or     $a1, $s0, $zero
/* 6260 */ addiu  $t9, $t9, %lo(Tricky_startJump)
/* 6264 */ jalr   $t9
/* 6268 */ nop
/* 626C */ b      .L62E8
/* 6270 */ lw     $gp, 0x28($sp)
.L6274:
/* 6274 */ lw     $t9, GOT_text($gp)
/* 6278 */ or     $a0, $s2, $zero
/* 627C */ or     $a1, $s0, $zero
/* 6280 */ addiu  $t9, $t9, %lo(Tricky_startClimbUp)
/* 6284 */ jalr   $t9
/* 6288 */ nop
/* 628C */ b      .L62E8
/* 6290 */ lw     $gp, 0x28($sp)
.L6294:
/* 6294 */ lw     $t9, GOT_text($gp)
/* 6298 */ or     $a0, $s2, $zero
/* 629C */ or     $a1, $s0, $zero
/* 62A0 */ addiu  $t9, $t9, %lo(Tricky_startClimbDown)
/* 62A4 */ jalr   $t9
/* 62A8 */ nop
/* 62AC */ b      .L62E8
/* 62B0 */ lw     $gp, 0x28($sp)
.L62B4:
/* 62B4 */ lw     $t7, 0x4C($s0)
/* 62B8 */ ori    $t4, $t7, 0x2000
/* 62BC */ sw     $t4, 0x4C($s0)
.L62C0:
/* 62C0 */ addiu  $t8, $zero, 0x7
.L62C4:
/* 62C4 */ b      .L62E8
/* 62C8 */ sb     $t8, 0x19($s0)
.L62CC:
/* 62CC */ lw     $t9, GOT_page1($gp)
/* 62D0 */ lw     $a1, 0x3C0($s0)
/* 62D4 */ or     $a0, $s2, $zero
/* 62D8 */ addiu  $t9, $t9, %lo(Tricky_stepTowards)
/* 62DC */ jalr   $t9
/* 62E0 */ addiu  $a1, $a1, 0x8
/* 62E4 */ lw     $gp, 0x28($sp)
.L62E8:
/* 62E8 */ b      .L70D0
/* 62EC */ lbu    $v0, 0x19($s0)
.L62F0:
/* 62F0 */ lw     $t9, GOT_text($gp)
/* 62F4 */ addiu  $s1, $sp, 0xA8
/* 62F8 */ or     $a1, $s1, $zero
/* 62FC */ addiu  $t9, $t9, %lo(Tricky_findRouteStarts)
/* 6300 */ or     $a0, $s2, $zero
/* 6304 */ lh     $a2, 0xC2($sp)
/* 6308 */ jalr   $t9
/* 630C */ addiu  $a3, $sp, 0x88
/* 6310 */ lw     $gp, 0x28($sp)
/* 6314 */ or     $a0, $s0, $zero
/* 6318 */ addiu  $a1, $sp, 0x88
/* 631C */ lw     $t9, GOT_text($gp)
/* 6320 */ or     $a2, $s1, $zero
/* 6324 */ lw     $a3, 0xB8($sp)
/* 6328 */ addiu  $t9, $t9, %lo(Tricky_chooseRouteStart)
/* 632C */ jalr   $t9
/* 6330 */ nop
/* 6334 */ addiu  $at, $zero, -0x1
/* 6338 */ bne    $v0, $at, .L6350
/* 633C */ lw     $gp, 0x28($sp)
/* 6340 */ lwc1   $f6, 0x84($sp)
/* 6344 */ addiu  $v0, $zero, 0x2
/* 6348 */ b      .L7170
/* 634C */ swc1   $f6, 0x20($s0)
.L6350:
/* 6350 */ addu   $t3, $s1, $v0
/* 6354 */ lbu    $t9, 0x0($t3)
/* 6358 */ sll    $t5, $v0, 2
/* 635C */ addiu  $t6, $sp, 0x88
/* 6360 */ sb     $t9, 0x3C4($s0)
/* 6364 */ lw     $t9, GOT_page1($gp)
/* 6368 */ addu   $t7, $t5, $t6
/* 636C */ lw     $t4, 0x0($t7)
/* 6370 */ addiu  $t9, $t9, %lo(Tricky_stepTowards)
/* 6374 */ or     $a0, $s2, $zero
/* 6378 */ sw     $t4, 0x3C0($s0)
/* 637C */ jalr   $t9
/* 6380 */ addiu  $a1, $t4, 0x8
/* 6384 */ lw     $gp, 0x28($sp)
/* 6388 */ addiu  $t8, $zero, 0x6
/* 638C */ sb     $t8, 0x19($s0)
/* 6390 */ b      .L70D0
/* 6394 */ andi   $v0, $t8, 0xFF
.L6398:
/* 6398 */ lw     $t3, 0x2C($s0)
/* 639C */ lwc1   $f10, 0xC($s2)
/* 63A0 */ addiu  $a0, $sp, 0x60
/* 63A4 */ lwc1   $f8, 0x0($t3)
/* 63A8 */ addiu  $a1, $sp, 0x74
/* 63AC */ sub.s  $f18, $f8, $f10
/* 63B0 */ swc1   $f18, 0x74($sp)
/* 63B4 */ lw     $t9, 0x2C($s0)
/* 63B8 */ lwc1   $f6, 0x10($s2)
/* 63BC */ lwc1   $f4, 0x4($t9)
/* 63C0 */ lw     $t9, GOT_vec3fRotate($gp)
/* 63C4 */ sub.s  $f8, $f4, $f6
/* 63C8 */ swc1   $f8, 0x78($sp)
/* 63CC */ lw     $t5, 0x2C($s0)
/* 63D0 */ lwc1   $f18, 0x14($s2)
/* 63D4 */ lwc1   $f10, 0x8($t5)
/* 63D8 */ sub.s  $f4, $f10, $f18
/* 63DC */ swc1   $f4, 0x7C($sp)
/* 63E0 */ lh     $t6, 0x0($s2)
/* 63E4 */ sh     $zero, 0x62($sp)
/* 63E8 */ sh     $zero, 0x64($sp)
/* 63EC */ negu   $t7, $t6
/* 63F0 */ jalr   $t9
/* 63F4 */ sh     $t7, 0x60($sp)
/* 63F8 */ mtc1   $zero, $f6
/* 63FC */ lwc1   $f8, 0x7C($sp)
/* 6400 */ lw     $gp, 0x28($sp)
/* 6404 */ lui    $at, 0x42F0
/* 6408 */ c.lt.s $f6, $f8
/* 640C */ addiu  $t5, $s0, 0x3C8
/* 6410 */ bc1fl  .L6650
/* 6414 */ mtc1   $at, $f6
/* 6418 */ mtc1   $zero, $f10
/* 641C */ lwc1   $f18, 0x20($s0)
/* 6420 */ c.eq.s $f10, $f18
/* 6424 */ nop
/* 6428 */ bc1tl  .L6650
/* 642C */ mtc1   $at, $f6
/* 6430 */ lw     $v1, 0x4C($s0)
/* 6434 */ lw     $t8, 0xB8($sp)
/* 6438 */ addiu  $at, $zero, -0x5
/* 643C */ andi   $t4, $v1, 0x2
/* 6440 */ beqz   $t4, .L6470
/* 6444 */ addiu  $a0, $s0, 0x4DC
/* 6448 */ lh     $t3, 0x64($s0)
/* 644C */ bnel   $t8, $t3, .L6474
/* 6450 */ ori    $t4, $v1, 0x2
/* 6454 */ lw     $t9, 0x2C($s0)
/* 6458 */ lw     $t5, 0x68($s0)
/* 645C */ bnel   $t9, $t5, .L6474
/* 6460 */ ori    $t4, $v1, 0x2
/* 6464 */ lw     $t6, 0x448($s0)
/* 6468 */ lh     $t7, 0x66($s0)
/* 646C */ beq    $t6, $t7, .L64DC
.L6470:
/* 6470 */ ori    $t4, $v1, 0x2
.L6474:
/* 6474 */ sw     $t4, 0x4C($s0)
/* 6478 */ and    $t3, $t4, $at
/* 647C */ sw     $t3, 0x4C($s0)
/* 6480 */ lw     $t9, 0xB8($sp)
/* 6484 */ lw     $a2, 0x2C($s0)
/* 6488 */ lw     $v0, 0x448($s0)
/* 648C */ sh     $t9, 0x64($s0)
/* 6490 */ sw     $a2, 0x68($s0)
/* 6494 */ sh     $v0, 0x66($s0)
/* 6498 */ lw     $t9, GOT_routeInit($gp)
/* 649C */ lw     $a1, 0x468($s0)
/* 64A0 */ xori   $t5, $v0, 0x1
/* 64A4 */ sw     $t5, 0x10($sp)
/* 64A8 */ jalr   $t9
/* 64AC */ lw     $a3, 0xB8($sp)
/* 64B0 */ lw     $gp, 0x28($sp)
/* 64B4 */ lw     $t6, 0x448($s0)
/* 64B8 */ lw     $a1, 0x468($s0)
/* 64BC */ lw     $t9, GOT_routeInit($gp)
/* 64C0 */ lw     $a2, 0x2C($s0)
/* 64C4 */ addiu  $a0, $s0, 0x50C
/* 64C8 */ lw     $a3, 0xB8($sp)
/* 64CC */ jalr   $t9
/* 64D0 */ sw     $t6, 0x10($sp)
/* 64D4 */ lw     $gp, 0x28($sp)
/* 64D8 */ lw     $v1, 0x4C($s0)
.L64DC:
/* 64DC */ andi   $t7, $v1, 0x4
/* 64E0 */ bnez   $t7, .L6590
/* 64E4 */ nop
/* 64E8 */ lw     $t9, GOT_routeSearch($gp)
/* 64EC */ addiu  $a0, $s0, 0x50C
/* 64F0 */ addiu  $a1, $zero, 0xA
/* 64F4 */ jalr   $t9
/* 64F8 */ nop
/* 64FC */ andi   $v1, $v0, 0xFF
/* 6500 */ addiu  $at, $zero, -0x1
/* 6504 */ beq    $v1, $at, .L6534
/* 6508 */ lw     $gp, 0x28($sp)
/* 650C */ addiu  $at, $zero, 0x1
/* 6510 */ beql   $v1, $at, .L6524
/* 6514 */ lw     $t4, 0x4C($s0)
/* 6518 */ b      .L6544
/* 651C */ addiu  $a0, $s0, 0x4DC
/* 6520 */ lw     $t4, 0x4C($s0)
.L6524:
/* 6524 */ addiu  $at, $zero, -0x3
/* 6528 */ and    $t8, $t4, $at
/* 652C */ b      .L6590
/* 6530 */ sw     $t8, 0x4C($s0)
.L6534:
/* 6534 */ lw     $t3, 0x4C($s0)
/* 6538 */ ori    $t9, $t3, 0x4
/* 653C */ b      .L6590
/* 6540 */ sw     $t9, 0x4C($s0)
.L6544:
/* 6544 */ lw     $t9, GOT_routeSearch($gp)
/* 6548 */ addiu  $a1, $zero, 0xA
/* 654C */ jalr   $t9
/* 6550 */ nop
/* 6554 */ andi   $v1, $v0, 0xFF
/* 6558 */ addiu  $at, $zero, -0x1
/* 655C */ beq    $v1, $at, .L6580
/* 6560 */ lw     $gp, 0x28($sp)
/* 6564 */ addiu  $at, $zero, 0x1
/* 6568 */ bne    $v1, $at, .L6590
/* 656C */ nop
/* 6570 */ lw     $t5, 0x4C($s0)
/* 6574 */ ori    $t6, $t5, 0x4
/* 6578 */ b      .L6590
/* 657C */ sw     $t6, 0x4C($s0)
.L6580:
/* 6580 */ lw     $t7, 0x4C($s0)
/* 6584 */ addiu  $at, $zero, -0x3
/* 6588 */ and    $t4, $t7, $at
/* 658C */ sw     $t4, 0x4C($s0)
.L6590:
/* 6590 */ lw     $at, GOT_D_8008C958($gp)
/* 6594 */ lwc1   $f4, 0x50($s0)
/* 6598 */ mtc1   $zero, $f10
/* 659C */ lwc1   $f6, 0x0($at)
/* 65A0 */ sub.s  $f8, $f4, $f6
/* 65A4 */ swc1   $f8, 0x50($s0)
/* 65A8 */ lwc1   $f18, 0x50($s0)
/* 65AC */ c.le.s $f18, $f10
/* 65B0 */ nop
/* 65B4 */ bc1fl  .L6644
/* 65B8 */ addiu  $t4, $s0, 0x3C8
/* 65BC */ lw     $t8, 0x4C($s0)
/* 65C0 */ andi   $t3, $t8, 0x4
/* 65C4 */ beql   $t3, $zero, .L6644
/* 65C8 */ addiu  $t4, $s0, 0x3C8
/* 65CC */ lw     $s1, 0x448($s0)
/* 65D0 */ lui    $at, 0x42F0
/* 65D4 */ mtc1   $at, $f4
/* 65D8 */ xori   $t9, $s1, 0x1
/* 65DC */ andi   $s1, $t9, 0xFF
/* 65E0 */ bnez   $s1, .L6604
/* 65E4 */ swc1   $f4, 0x50($s0)
/* 65E8 */ lw     $t9, GOT_curveMoveAdvance($gp)
/* 65EC */ addiu  $a0, $s0, 0x3C8
/* 65F0 */ sw     $a0, 0x34($sp)
/* 65F4 */ jalr   $t9
/* 65F8 */ lui    $a1, 0x4000
/* 65FC */ b      .L661C
/* 6600 */ lw     $gp, 0x28($sp)
.L6604:
/* 6604 */ lw     $t9, GOT_curveMoveAdvance($gp)
/* 6608 */ addiu  $a0, $s0, 0x3C8
/* 660C */ sw     $a0, 0x34($sp)
/* 6610 */ jalr   $t9
/* 6614 */ lui    $a1, 0xC000
/* 6618 */ lw     $gp, 0x28($sp)
.L661C:
/* 661C */ lw     $t6, GOT_gDLL_walkgroups($gp)
/* 6620 */ sw     $s1, 0x448($s0)
/* 6624 */ lw     $a0, 0x34($sp)
/* 6628 */ lw     $t6, 0x0($t6)
/* 662C */ lw     $t7, 0x0($t6)
/* 6630 */ lw     $t9, 0x30($t7)  # gDLL_walkgroups[11]
/* 6634 */ jalr   $t9
/* 6638 */ nop
/* 663C */ lw     $gp, 0x28($sp)
/* 6640 */ addiu  $t4, $s0, 0x3C8
.L6644:
/* 6644 */ b      .L6668
/* 6648 */ sw     $t4, 0x34($sp)
/* 664C */ mtc1   $at, $f6
.L6650:
/* 6650 */ lw     $t8, 0x4C($s0)
/* 6654 */ addiu  $at, $zero, -0x3
/* 6658 */ swc1   $f6, 0x50($s0)
/* 665C */ and    $t3, $t8, $at
/* 6660 */ sw     $t3, 0x4C($s0)
/* 6664 */ sw     $t5, 0x34($sp)
.L6668:
/* 6668 */ lw     $v0, 0x448($s0)
/* 666C */ bnez   $v0, .L6680
/* 6670 */ nop
/* 6674 */ lw     $t6, 0x3D8($s0)
/* 6678 */ bnez   $t6, .L6694
/* 667C */ nop
.L6680:
/* 6680 */ beqz   $v0, .L6784
/* 6684 */ or     $a0, $s0, $zero
/* 6688 */ lw     $t7, 0x3D8($s0)
/* 668C */ bnez   $t7, .L6784
/* 6690 */ nop
.L6694:
/* 6694 */ lw     $t9, GOT_text($gp)
/* 6698 */ or     $a0, $s0, $zero
/* 669C */ lw     $a1, 0x46C($s0)
/* 66A0 */ addiu  $t9, $t9, %lo(Tricky_getNextRoutePoint)
/* 66A4 */ lw     $a2, 0xB8($sp)
/* 66A8 */ jalr   $t9
/* 66AC */ andi   $a3, $v0, 0xFF
/* 66B0 */ lw     $gp, 0x28($sp)
/* 66B4 */ beqz   $v0, .L6720
/* 66B8 */ or     $a1, $v0, $zero
/* 66BC */ lw     $t9, GOT_gDLL_walkgroups($gp)
/* 66C0 */ lw     $a0, 0x34($sp)
/* 66C4 */ lw     $t9, 0x0($t9)
/* 66C8 */ lw     $t4, 0x0($t9)
/* 66CC */ lw     $t9, 0x28($t4)  # gDLL_walkgroups[9]
/* 66D0 */ jalr   $t9
/* 66D4 */ nop
/* 66D8 */ lw     $t8, 0x464($s0)
/* 66DC */ addiu  $at, $zero, 0x2
/* 66E0 */ lw     $gp, 0x28($sp)
/* 66E4 */ lb     $v1, 0x1A($t8)
/* 66E8 */ beq    $v1, $at, .L66F8
/* 66EC */ addiu  $at, $zero, 0x7
/* 66F0 */ bne    $v1, $at, .L67D0
/* 66F4 */ nop
.L66F8:
/* 66F8 */ lw     $v1, 0x4C($s0)
/* 66FC */ addiu  $at, $zero, -0x2001
/* 6700 */ andi   $t3, $v1, 0x2000
/* 6704 */ beqz   $t3, .L6718
/* 6708 */ ori    $t6, $v1, 0x2000
/* 670C */ and    $t5, $v1, $at
/* 6710 */ b      .L67D0
/* 6714 */ sw     $t5, 0x4C($s0)
.L6718:
/* 6718 */ b      .L67D0
/* 671C */ sw     $t6, 0x4C($s0)
.L6720:
/* 6720 */ lw     $t7, 0x448($s0)
/* 6724 */ beqz   $t7, .L6748
/* 6728 */ nop
/* 672C */ lw     $t9, GOT_curveMoveAdvance($gp)
/* 6730 */ lw     $a0, 0x34($sp)
/* 6734 */ lui    $a1, 0x4000
/* 6738 */ jalr   $t9
/* 673C */ nop
/* 6740 */ b      .L6760
/* 6744 */ lw     $gp, 0x28($sp)
.L6748:
/* 6748 */ lw     $t9, GOT_curveMoveAdvance($gp)
/* 674C */ lw     $a0, 0x34($sp)
/* 6750 */ lui    $a1, 0xC000
/* 6754 */ jalr   $t9
/* 6758 */ nop
/* 675C */ lw     $gp, 0x28($sp)
.L6760:
/* 6760 */ lw     $v1, 0x46C($s0)
/* 6764 */ lw     $t4, 0x464($s0)
/* 6768 */ xor    $t9, $t4, $v1
/* 676C */ xor    $t8, $v1, $t9
/* 6770 */ xor    $t5, $t9, $t8
/* 6774 */ sw     $t9, 0x464($s0)
/* 6778 */ sw     $t5, 0x464($s0)
/* 677C */ b      .L67D0
/* 6780 */ sw     $t8, 0x46C($s0)
.L6784:
/* 6784 */ lw     $t9, GOT_text($gp)
/* 6788 */ lw     $a1, 0x468($s0)
/* 678C */ lw     $a2, 0xB8($sp)
/* 6790 */ addiu  $t9, $t9, %lo(Tricky_getNextRoutePoint)
/* 6794 */ jalr   $t9
/* 6798 */ andi   $a3, $v0, 0xFF
/* 679C */ lw     $t6, 0x46C($s0)
/* 67A0 */ lw     $gp, 0x28($sp)
/* 67A4 */ or     $a1, $v0, $zero
/* 67A8 */ beq    $v0, $t6, .L67D0
/* 67AC */ nop
/* 67B0 */ lw     $t7, GOT_gDLL_walkgroups($gp)
/* 67B4 */ lw     $a0, 0x34($sp)
/* 67B8 */ lw     $t7, 0x0($t7)
/* 67BC */ lw     $t4, 0x0($t7)
/* 67C0 */ lw     $t9, 0x2C($t4)  # gDLL_walkgroups[10]
/* 67C4 */ jalr   $t9
/* 67C8 */ nop
/* 67CC */ lw     $gp, 0x28($sp)
.L67D0:
/* 67D0 */ lw     $t9, GOT_page1($gp)
/* 67D4 */ or     $a0, $s2, $zero
/* 67D8 */ lw     $a1, 0x34($sp)
/* 67DC */ addiu  $t9, $t9, %lo(Tricky_advanceCurve)
/* 67E0 */ jalr   $t9
/* 67E4 */ lw     $a2, 0x20($s0)
/* 67E8 */ lw     $gp, 0x28($sp)
/* 67EC */ or     $a0, $s2, $zero
/* 67F0 */ addiu  $a1, $s0, 0x430
/* 67F4 */ lw     $t9, GOT_page1($gp)
/* 67F8 */ addiu  $t9, $t9, %lo(Tricky_stepTowards)
/* 67FC */ jalr   $t9
/* 6800 */ nop
/* 6804 */ lw     $t8, 0x468($s0)
/* 6808 */ addiu  $at, $zero, 0x1
/* 680C */ lw     $gp, 0x28($sp)
/* 6810 */ lb     $v1, 0x1A($t8)
/* 6814 */ addiu  $t3, $zero, 0x8
/* 6818 */ beq    $v1, $at, .L683C
/* 681C */ addiu  $at, $zero, 0x5
/* 6820 */ beq    $v1, $at, .L6844
/* 6824 */ addiu  $t5, $zero, 0xB
/* 6828 */ addiu  $at, $zero, 0x6
/* 682C */ beq    $v1, $at, .L684C
/* 6830 */ addiu  $t6, $zero, 0xD
/* 6834 */ b      .L6850
/* 6838 */ nop
.L683C:
/* 683C */ b      .L6850
/* 6840 */ sb     $t3, 0x19($s0)
.L6844:
/* 6844 */ b      .L6850
/* 6848 */ sb     $t5, 0x19($s0)
.L684C:
/* 684C */ sb     $t6, 0x19($s0)
.L6850:
/* 6850 */ b      .L70D0
/* 6854 */ lbu    $v0, 0x19($s0)
.L6858:
/* 6858 */ lw     $t9, GOT_page1($gp)
/* 685C */ lui    $at, 0x3FC0
/* 6860 */ mtc1   $at, $f14
/* 6864 */ addiu  $t9, $t9, %lo(Tricky_speedUp)
/* 6868 */ lwc1   $f12, 0x84($sp)
/* 686C */ jalr   $t9
/* 6870 */ addiu  $a2, $s0, 0x20
/* 6874 */ lw     $gp, 0x28($sp)
/* 6878 */ addiu  $a1, $s0, 0x3C8
/* 687C */ lw     $a2, 0x20($s0)
/* 6880 */ lw     $t9, GOT_page1($gp)
/* 6884 */ sw     $a1, 0x34($sp)
/* 6888 */ or     $a0, $s2, $zero
/* 688C */ addiu  $t9, $t9, %lo(Tricky_advanceCurve)
/* 6890 */ jalr   $t9
/* 6894 */ nop
/* 6898 */ lw     $gp, 0x28($sp)
/* 689C */ or     $a0, $s2, $zero
/* 68A0 */ addiu  $a1, $s0, 0x430
/* 68A4 */ lw     $t9, GOT_page1($gp)
/* 68A8 */ addiu  $t9, $t9, %lo(Tricky_stepTowards)
/* 68AC */ jalr   $t9
/* 68B0 */ nop
/* 68B4 */ lw     $v0, 0x448($s0)
/* 68B8 */ lw     $gp, 0x28($sp)
/* 68BC */ bnez   $v0, .L68D0
/* 68C0 */ nop
/* 68C4 */ lw     $t7, 0x3D8($s0)
/* 68C8 */ bnez   $t7, .L68E4
/* 68CC */ nop
.L68D0:
/* 68D0 */ beqz   $v0, .L6944
/* 68D4 */ nop
/* 68D8 */ lw     $t4, 0x3D8($s0)
/* 68DC */ bnez   $t4, .L6944
/* 68E0 */ nop
.L68E4:
/* 68E4 */ lw     $t9, GOT_text($gp)
/* 68E8 */ or     $a0, $s0, $zero
/* 68EC */ lw     $a1, 0x46C($s0)
/* 68F0 */ addiu  $t9, $t9, %lo(Tricky_getNextRoutePoint)
/* 68F4 */ lw     $a2, 0xB8($sp)
/* 68F8 */ jalr   $t9
/* 68FC */ andi   $a3, $v0, 0xFF
/* 6900 */ lw     $gp, 0x28($sp)
/* 6904 */ lw     $a0, 0x34($sp)
/* 6908 */ or     $a1, $v0, $zero
/* 690C */ lw     $t9, GOT_gDLL_walkgroups($gp)
/* 6910 */ lw     $t9, 0x0($t9)
/* 6914 */ lw     $t8, 0x0($t9)
/* 6918 */ lw     $t9, 0x28($t8)  # gDLL_walkgroups[9]
/* 691C */ jalr   $t9
/* 6920 */ nop
/* 6924 */ lw     $gp, 0x28($sp)
/* 6928 */ or     $a0, $s2, $zero
/* 692C */ or     $a1, $s0, $zero
/* 6930 */ lw     $t9, GOT_text($gp)
/* 6934 */ addiu  $t9, $t9, %lo(Tricky_startJump)
/* 6938 */ jalr   $t9
/* 693C */ nop
/* 6940 */ lw     $gp, 0x28($sp)
.L6944:
/* 6944 */ b      .L70D0
/* 6948 */ lbu    $v0, 0x19($s0)
.L694C:
/* 694C */ lw     $t9, GOT_page1($gp)
/* 6950 */ lw     $at, GOT_ro($gp)
/* 6954 */ lwc1   $f12, 0x84($sp)
/* 6958 */ addiu  $t9, $t9, %lo(Tricky_speedUp)
/* 695C */ addiu  $a2, $s0, 0x20
/* 6960 */ jalr   $t9
/* 6964 */ lwc1   $f14, %lo(ro_B04)($at)
/* 6968 */ lw     $gp, 0x28($sp)
/* 696C */ or     $a0, $s2, $zero
/* 6970 */ lw     $t9, GOT_page1($gp)
/* 6974 */ addiu  $t9, $t9, %lo(Tricky_turnToMovement)
/* 6978 */ jalr   $t9
/* 697C */ nop
/* 6980 */ lui    $at, 0x3F00
/* 6984 */ mtc1   $at, $f10
/* 6988 */ lwc1   $f8, 0x98($s2)
/* 698C */ lw     $gp, 0x28($sp)
/* 6990 */ c.lt.s $f8, $f10
/* 6994 */ nop
/* 6998 */ bc1fl  .L6A04
/* 699C */ lui    $at, 0x3E80
/* 69A0 */ lw     $t9, GOT_objCalcAnimSpeed($gp)
/* 69A4 */ or     $a0, $s2, $zero
/* 69A8 */ lw     $a1, 0x20($s0)
/* 69AC */ jalr   $t9
/* 69B0 */ addiu  $a2, $sp, 0x54
/* 69B4 */ lwc1   $f18, 0x30($s0)
/* 69B8 */ lwc1   $f4, 0x20($s0)
/* 69BC */ lw     $gp, 0x28($sp)
/* 69C0 */ mul.s  $f6, $f18, $f4
/* 69C4 */ lw     $v1, GOT_D_8008C958($gp)
/* 69C8 */ lwc1   $f18, 0xC($s2)
/* 69CC */ lwc1   $f8, 0x0($v1)
/* 69D0 */ mul.s  $f10, $f6, $f8
/* 69D4 */ add.s  $f4, $f18, $f10
/* 69D8 */ swc1   $f4, 0xC($s2)
/* 69DC */ lwc1   $f8, 0x20($s0)
/* 69E0 */ lwc1   $f6, 0x34($s0)
/* 69E4 */ lwc1   $f10, 0x0($v1)
/* 69E8 */ mul.s  $f18, $f6, $f8
/* 69EC */ lwc1   $f6, 0x14($s2)
/* 69F0 */ mul.s  $f4, $f18, $f10
/* 69F4 */ add.s  $f8, $f6, $f4
/* 69F8 */ b      .L6A8C
/* 69FC */ swc1   $f8, 0x14($s2)
/* 6A00 */ lui    $at, 0x3E80
.L6A04:
/* 6A04 */ mtc1   $at, $f10
/* 6A08 */ lwc1   $f18, 0x20($s0)
/* 6A0C */ lw     $t9, GOT_objCalcAnimSpeed($gp)
/* 6A10 */ or     $a0, $s2, $zero
/* 6A14 */ mul.s  $f6, $f18, $f10
/* 6A18 */ addiu  $a2, $sp, 0x54
/* 6A1C */ mfc1   $a1, $f6
/* 6A20 */ jalr   $t9
/* 6A24 */ nop
/* 6A28 */ lui    $at, 0x3E80
/* 6A2C */ mtc1   $at, $f0
/* 6A30 */ lwc1   $f8, 0x20($s0)
/* 6A34 */ lwc1   $f4, 0x30($s0)
/* 6A38 */ lw     $gp, 0x28($sp)
/* 6A3C */ mul.s  $f18, $f8, $f0
/* 6A40 */ lw     $at, GOT_D_8008C958($gp)
/* 6A44 */ lw     $v1, GOT_D_8008C958($gp)
/* 6A48 */ lwc1   $f6, 0x0($at)
/* 6A4C */ lw     $at, GOT_D_8008C958($gp)
/* 6A50 */ mul.s  $f10, $f4, $f18
/* 6A54 */ lwc1   $f4, 0xC($s2)
/* 6A58 */ mul.s  $f8, $f10, $f6
/* 6A5C */ add.s  $f18, $f4, $f8
/* 6A60 */ swc1   $f18, 0xC($s2)
/* 6A64 */ lwc1   $f6, 0x20($s0)
/* 6A68 */ lwc1   $f10, 0x34($s0)
/* 6A6C */ lwc1   $f18, 0x0($at)
/* 6A70 */ mul.s  $f4, $f6, $f0
/* 6A74 */ nop
/* 6A78 */ mul.s  $f8, $f10, $f4
/* 6A7C */ lwc1   $f10, 0x14($s2)
/* 6A80 */ mul.s  $f6, $f8, $f18
/* 6A84 */ add.s  $f4, $f10, $f6
/* 6A88 */ swc1   $f4, 0x14($s2)
.L6A8C:
/* 6A8C */ lw     $t9, GOT_objAdvanceAnim($gp)
/* 6A90 */ or     $a0, $s2, $zero
/* 6A94 */ lw     $a1, 0x54($sp)
/* 6A98 */ lw     $a2, 0x0($v1)
/* 6A9C */ jalr   $t9
/* 6AA0 */ or     $a3, $zero, $zero
/* 6AA4 */ beqz   $v0, .L6B9C
/* 6AA8 */ lw     $gp, 0x28($sp)
/* 6AAC */ lw     $s1, 0x468($s0)
/* 6AB0 */ lwc1   $f18, 0xC($s2)
/* 6AB4 */ lwc1   $f6, 0x14($s2)
/* 6AB8 */ lwc1   $f8, 0x8($s1)
/* 6ABC */ lwc1   $f10, 0x10($s1)
/* 6AC0 */ lw     $t9, GOT_sqrtf($gp)
/* 6AC4 */ sub.s  $f0, $f8, $f18
/* 6AC8 */ sub.s  $f2, $f10, $f6
/* 6ACC */ mul.s  $f4, $f0, $f0
/* 6AD0 */ nop
/* 6AD4 */ mul.s  $f8, $f2, $f2
/* 6AD8 */ jalr   $t9
/* 6ADC */ add.s  $f12, $f4, $f8
/* 6AE0 */ lw     $gp, 0x28($sp)
/* 6AE4 */ mtc1   $zero, $f12
/* 6AE8 */ or     $a0, $s2, $zero
/* 6AEC */ lw     $at, GOT_ro($gp)
/* 6AF0 */ mfc1   $a2, $f12
/* 6AF4 */ addiu  $a1, $zero, 0x16
/* 6AF8 */ lwc1   $f18, %lo(ro_B08)($at)
/* 6AFC */ swc1   $f12, 0x58($s0)
/* 6B00 */ lw     $at, GOT_ro($gp)
/* 6B04 */ div.s  $f2, $f0, $f18
/* 6B08 */ or     $a3, $zero, $zero
/* 6B0C */ swc1   $f2, 0x54($s0)
/* 6B10 */ lwc1   $f10, 0x10($s2)
/* 6B14 */ swc1   $f10, 0x60($s0)
/* 6B18 */ lwc1   $f18, %lo(ro_B0C)($at)
/* 6B1C */ lwc1   $f4, 0x10($s2)
/* 6B20 */ lwc1   $f6, 0xC($s1)
/* 6B24 */ mul.s  $f10, $f18, $f2
/* 6B28 */ sub.s  $f8, $f6, $f4
/* 6B2C */ mul.s  $f6, $f10, $f2
/* 6B30 */ sub.s  $f4, $f8, $f6
/* 6B34 */ div.s  $f18, $f4, $f2
/* 6B38 */ swc1   $f18, 0x5C($s0)
/* 6B3C */ lw     $t9, GOT_objSetAnim($gp)
/* 6B40 */ jalr   $t9
/* 6B44 */ nop
/* 6B48 */ lwc1   $f10, 0x58($s0)
/* 6B4C */ lwc1   $f8, 0x54($s0)
/* 6B50 */ lw     $gp, 0x28($sp)
/* 6B54 */ or     $a0, $s2, $zero
/* 6B58 */ div.s  $f6, $f10, $f8
/* 6B5C */ lw     $t9, GOT_objSetAnimProgress($gp)
/* 6B60 */ mfc1   $a1, $f6
/* 6B64 */ jalr   $t9
/* 6B68 */ nop
/* 6B6C */ lw     $gp, 0x28($sp)
/* 6B70 */ addiu  $t3, $zero, 0xA
/* 6B74 */ or     $a0, $s2, $zero
/* 6B78 */ lw     $at, GOT_ro($gp)
/* 6B7C */ lw     $t9, GOT_page1($gp)
/* 6B80 */ addiu  $a1, $s0, 0x3C8
/* 6B84 */ lwc1   $f4, %lo(ro_B10)($at)
/* 6B88 */ addiu  $t9, $t9, %lo(Tricky_finishCurve)
/* 6B8C */ sb     $t3, 0x19($s0)
/* 6B90 */ jalr   $t9
/* 6B94 */ swc1   $f4, 0x20($s0)
/* 6B98 */ lw     $gp, 0x28($sp)
.L6B9C:
/* 6B9C */ mtc1   $zero, $f18
/* 6BA0 */ lbu    $v0, 0x19($s0)
/* 6BA4 */ b      .L70D0
/* 6BA8 */ swc1   $f18, 0x38($s0)
.L6BAC:
/* 6BAC */ lw     $at, GOT_D_8008C958($gp)
/* 6BB0 */ lwc1   $f10, 0x58($s0)
/* 6BB4 */ lwc1   $f4, 0x54($s0)
/* 6BB8 */ lwc1   $f8, 0x0($at)
/* 6BBC */ lui    $at, 0x41C0
/* 6BC0 */ add.s  $f6, $f10, $f8
/* 6BC4 */ swc1   $f6, 0x58($s0)
/* 6BC8 */ lwc1   $f0, 0x58($s0)
/* 6BCC */ c.le.s $f4, $f0
/* 6BD0 */ nop
/* 6BD4 */ bc1fl  .L6C20
/* 6BD8 */ mtc1   $at, $f12
/* 6BDC */ lw     $t5, 0x468($s0)
/* 6BE0 */ lui    $at, 0x3F80
/* 6BE4 */ mtc1   $at, $f16
/* 6BE8 */ lwc1   $f18, 0xC($t5)
/* 6BEC */ or     $a0, $s2, $zero
/* 6BF0 */ mfc1   $a1, $f16
/* 6BF4 */ swc1   $f18, 0x10($s2)
/* 6BF8 */ lw     $t9, GOT_objSetAnimProgress($gp)
/* 6BFC */ jalr   $t9
/* 6C00 */ nop
/* 6C04 */ mtc1   $zero, $f10
/* 6C08 */ lw     $gp, 0x28($sp)
/* 6C0C */ addiu  $t6, $zero, 0x7
/* 6C10 */ sb     $t6, 0x19($s0)
/* 6C14 */ b      .L6DE4
/* 6C18 */ swc1   $f10, 0x38($s0)
/* 6C1C */ mtc1   $at, $f12
.L6C20:
/* 6C20 */ lw     $at, GOT_ro($gp)
/* 6C24 */ lwc1   $f6, 0x5C($s0)
/* 6C28 */ lwc1   $f8, 0x60($s0)
/* 6C2C */ lwc1   $f10, %lo(ro_B14)($at)
/* 6C30 */ mul.s  $f4, $f6, $f0
/* 6C34 */ lui    $at, 0x40C0
/* 6C38 */ mul.s  $f6, $f10, $f0
/* 6C3C */ add.s  $f18, $f8, $f4
/* 6C40 */ mul.s  $f8, $f6, $f0
/* 6C44 */ add.s  $f4, $f18, $f8
/* 6C48 */ swc1   $f4, 0x10($s2)
/* 6C4C */ lwc1   $f2, 0x54($s0)
/* 6C50 */ c.le.s $f2, $f12
/* 6C54 */ nop
/* 6C58 */ bc1fl  .L6C88
/* 6C5C */ mtc1   $at, $f14
/* 6C60 */ lwc1   $f10, 0x58($s0)
/* 6C64 */ lw     $t9, GOT_objSetAnimProgress($gp)
/* 6C68 */ or     $a0, $s2, $zero
/* 6C6C */ div.s  $f6, $f10, $f2
/* 6C70 */ mfc1   $a1, $f6
/* 6C74 */ jalr   $t9
/* 6C78 */ nop
/* 6C7C */ b      .L6D80
/* 6C80 */ lw     $gp, 0x28($sp)
/* 6C84 */ mtc1   $at, $f14
.L6C88:
/* 6C88 */ lui    $at, 0x3F80
/* 6C8C */ mtc1   $at, $f16
/* 6C90 */ nop
/* 6C94 */ swc1   $f16, 0x50($sp)
/* 6C98 */ lwc1   $f0, 0x58($s0)
/* 6C9C */ c.le.s $f0, $f14
/* 6CA0 */ nop
/* 6CA4 */ bc1fl  .L6CD0
/* 6CA8 */ sub.s  $f8, $f2, $f14
/* 6CAC */ div.s  $f18, $f0, $f12
/* 6CB0 */ lw     $t9, GOT_objSetAnimProgress($gp)
/* 6CB4 */ or     $a0, $s2, $zero
/* 6CB8 */ mfc1   $a1, $f18
/* 6CBC */ jalr   $t9
/* 6CC0 */ nop
/* 6CC4 */ b      .L6D80
/* 6CC8 */ lw     $gp, 0x28($sp)
/* 6CCC */ sub.s  $f8, $f2, $f14
.L6CD0:
/* 6CD0 */ lui    $at, 0x4140
/* 6CD4 */ c.le.s $f8, $f0
/* 6CD8 */ nop
/* 6CDC */ bc1fl  .L6D44
/* 6CE0 */ mtc1   $at, $f6
/* 6CE4 */ sub.s  $f4, $f12, $f2
/* 6CE8 */ lw     $t9, GOT_objSetAnimProgress($gp)
/* 6CEC */ or     $a0, $s2, $zero
/* 6CF0 */ add.s  $f10, $f4, $f0
/* 6CF4 */ div.s  $f6, $f10, $f12
/* 6CF8 */ mfc1   $a1, $f6
/* 6CFC */ jalr   $t9
/* 6D00 */ nop
/* 6D04 */ lwc1   $f18, 0x54($s0)
/* 6D08 */ lwc1   $f8, 0x58($s0)
/* 6D0C */ lui    $at, 0x40C0
/* 6D10 */ mtc1   $at, $f14
/* 6D14 */ sub.s  $f4, $f18, $f8
/* 6D18 */ lui    $at, 0x3F40
/* 6D1C */ mtc1   $at, $f6
/* 6D20 */ lui    $at, 0x3E80
/* 6D24 */ div.s  $f10, $f4, $f14
/* 6D28 */ mtc1   $at, $f8
/* 6D2C */ lw     $gp, 0x28($sp)
/* 6D30 */ mul.s  $f18, $f10, $f6
/* 6D34 */ add.s  $f4, $f18, $f8
/* 6D38 */ b      .L6D80
/* 6D3C */ swc1   $f4, 0x50($sp)
/* 6D40 */ mtc1   $at, $f6
.L6D44:
/* 6D44 */ sub.s  $f10, $f0, $f14
/* 6D48 */ lui    $at, 0x3F00
/* 6D4C */ mtc1   $at, $f4
/* 6D50 */ sub.s  $f18, $f2, $f6
/* 6D54 */ lui    $at, 0x3E80
/* 6D58 */ lw     $t9, GOT_objSetAnimProgress($gp)
/* 6D5C */ or     $a0, $s2, $zero
/* 6D60 */ div.s  $f8, $f10, $f18
/* 6D64 */ mtc1   $at, $f10
/* 6D68 */ mul.s  $f6, $f8, $f4
/* 6D6C */ add.s  $f18, $f6, $f10
/* 6D70 */ mfc1   $a1, $f18
/* 6D74 */ jalr   $t9
/* 6D78 */ nop
/* 6D7C */ lw     $gp, 0x28($sp)
.L6D80:
/* 6D80 */ lw     $at, GOT_ro($gp)
/* 6D84 */ lwc1   $f4, 0x30($s0)
/* 6D88 */ mtc1   $zero, $f8
/* 6D8C */ lwc1   $f0, %lo(ro_B18)($at)
/* 6D90 */ lw     $v0, GOT_D_8008C958($gp)
/* 6D94 */ sb     $zero, 0x323($s0)
/* 6D98 */ mul.s  $f6, $f4, $f0
/* 6D9C */ swc1   $f8, 0x38($s0)
/* 6DA0 */ lwc1   $f10, 0x0($v0)
/* 6DA4 */ lwc1   $f8, 0x50($sp)
/* 6DA8 */ mul.s  $f18, $f6, $f10
/* 6DAC */ lwc1   $f6, 0xC($s2)
/* 6DB0 */ mul.s  $f4, $f18, $f8
/* 6DB4 */ add.s  $f10, $f6, $f4
/* 6DB8 */ swc1   $f10, 0xC($s2)
/* 6DBC */ lwc1   $f18, 0x34($s0)
/* 6DC0 */ lwc1   $f6, 0x0($v0)
/* 6DC4 */ lwc1   $f10, 0x50($sp)
/* 6DC8 */ mul.s  $f8, $f18, $f0
/* 6DCC */ nop
/* 6DD0 */ mul.s  $f4, $f8, $f6
/* 6DD4 */ lwc1   $f8, 0x14($s2)
/* 6DD8 */ mul.s  $f18, $f4, $f10
/* 6DDC */ add.s  $f6, $f8, $f18
/* 6DE0 */ swc1   $f6, 0x14($s2)
.L6DE4:
/* 6DE4 */ b      .L70D0
/* 6DE8 */ lbu    $v0, 0x19($s0)
.L6DEC:
/* 6DEC */ lw     $t9, GOT_page1($gp)
/* 6DF0 */ lui    $at, 0x3FC0
/* 6DF4 */ mtc1   $at, $f14
/* 6DF8 */ addiu  $t9, $t9, %lo(Tricky_speedUp)
/* 6DFC */ lwc1   $f12, 0x84($sp)
/* 6E00 */ jalr   $t9
/* 6E04 */ addiu  $a2, $s0, 0x20
/* 6E08 */ lw     $gp, 0x28($sp)
/* 6E0C */ addiu  $a1, $s0, 0x3C8
/* 6E10 */ lw     $a2, 0x20($s0)
/* 6E14 */ lw     $t9, GOT_page1($gp)
/* 6E18 */ sw     $a1, 0x34($sp)
/* 6E1C */ or     $a0, $s2, $zero
/* 6E20 */ addiu  $t9, $t9, %lo(Tricky_advanceCurve)
/* 6E24 */ jalr   $t9
/* 6E28 */ nop
/* 6E2C */ lw     $gp, 0x28($sp)
/* 6E30 */ or     $a0, $s2, $zero
/* 6E34 */ addiu  $a1, $s0, 0x430
/* 6E38 */ lw     $t9, GOT_page1($gp)
/* 6E3C */ addiu  $t9, $t9, %lo(Tricky_stepTowards)
/* 6E40 */ jalr   $t9
/* 6E44 */ nop
/* 6E48 */ lw     $v0, 0x448($s0)
/* 6E4C */ lw     $gp, 0x28($sp)
/* 6E50 */ bnez   $v0, .L6E64
/* 6E54 */ nop
/* 6E58 */ lw     $t7, 0x3D8($s0)
/* 6E5C */ bnez   $t7, .L6E78
/* 6E60 */ nop
.L6E64:
/* 6E64 */ beqz   $v0, .L6ED8
/* 6E68 */ nop
/* 6E6C */ lw     $t4, 0x3D8($s0)
/* 6E70 */ bnez   $t4, .L6ED8
/* 6E74 */ nop
.L6E78:
/* 6E78 */ lw     $t9, GOT_text($gp)
/* 6E7C */ or     $a0, $s0, $zero
/* 6E80 */ lw     $a1, 0x46C($s0)
/* 6E84 */ addiu  $t9, $t9, %lo(Tricky_getNextRoutePoint)
/* 6E88 */ lw     $a2, 0xB8($sp)
/* 6E8C */ jalr   $t9
/* 6E90 */ andi   $a3, $v0, 0xFF
/* 6E94 */ lw     $gp, 0x28($sp)
/* 6E98 */ lw     $a0, 0x34($sp)
/* 6E9C */ or     $a1, $v0, $zero
/* 6EA0 */ lw     $t8, GOT_gDLL_walkgroups($gp)
/* 6EA4 */ lw     $t8, 0x0($t8)
/* 6EA8 */ lw     $t9, 0x0($t8)
/* 6EAC */ lw     $t9, 0x28($t9)  # gDLL_walkgroups[9]
/* 6EB0 */ jalr   $t9
/* 6EB4 */ nop
/* 6EB8 */ lw     $gp, 0x28($sp)
/* 6EBC */ or     $a0, $s2, $zero
/* 6EC0 */ or     $a1, $s0, $zero
/* 6EC4 */ lw     $t9, GOT_text($gp)
/* 6EC8 */ addiu  $t9, $t9, %lo(Tricky_startClimbUp)
/* 6ECC */ jalr   $t9
/* 6ED0 */ nop
/* 6ED4 */ lw     $gp, 0x28($sp)
.L6ED8:
/* 6ED8 */ b      .L70D0
/* 6EDC */ lbu    $v0, 0x19($s0)
.L6EE0:
/* 6EE0 */ lw     $t9, GOT_page1($gp)
/* 6EE4 */ sb     $zero, 0x323($s0)
/* 6EE8 */ or     $a0, $s2, $zero
/* 6EEC */ addiu  $t9, $t9, %lo(Tricky_advanceCurve)
/* 6EF0 */ addiu  $a1, $s0, 0x3C8
/* 6EF4 */ jalr   $t9
/* 6EF8 */ lw     $a2, 0x20($s0)
/* 6EFC */ lw     $gp, 0x28($sp)
/* 6F00 */ or     $a0, $s2, $zero
/* 6F04 */ lw     $t9, GOT_page1($gp)
/* 6F08 */ addiu  $t9, $t9, %lo(Tricky_turnToMovement)
/* 6F0C */ jalr   $t9
/* 6F10 */ nop
/* 6F14 */ lw     $gp, 0x28($sp)
/* 6F18 */ lwc1   $f4, 0x98($s2)
/* 6F1C */ or     $a0, $s2, $zero
/* 6F20 */ lw     $at, GOT_ro($gp)
/* 6F24 */ lwc1   $f10, %lo(ro_B1C)($at)
/* 6F28 */ lui    $at, 0x3EC0
/* 6F2C */ c.le.s $f10, $f4
/* 6F30 */ nop
/* 6F34 */ bc1f   .L6F60
/* 6F38 */ nop
/* 6F3C */ lw     $t9, GOT_page1($gp)
/* 6F40 */ mtc1   $at, $f8
/* 6F44 */ addiu  $a1, $s0, 0x430
/* 6F48 */ addiu  $t9, $t9, %lo(Tricky_stepTowards)
/* 6F4C */ jalr   $t9
/* 6F50 */ swc1   $f8, 0x20($s0)
/* 6F54 */ lw     $gp, 0x28($sp)
/* 6F58 */ addiu  $t3, $zero, 0x7
/* 6F5C */ sb     $t3, 0x19($s0)
.L6F60:
/* 6F60 */ b      .L70D0
/* 6F64 */ lbu    $v0, 0x19($s0)
.L6F68:
/* 6F68 */ lw     $t9, GOT_page1($gp)
/* 6F6C */ lui    $at, 0x3FC0
/* 6F70 */ mtc1   $at, $f14
/* 6F74 */ addiu  $t9, $t9, %lo(Tricky_speedUp)
/* 6F78 */ lwc1   $f12, 0x84($sp)
/* 6F7C */ jalr   $t9
/* 6F80 */ addiu  $a2, $s0, 0x20
/* 6F84 */ lw     $gp, 0x28($sp)
/* 6F88 */ addiu  $a1, $s0, 0x3C8
/* 6F8C */ lw     $a2, 0x20($s0)
/* 6F90 */ lw     $t9, GOT_page1($gp)
/* 6F94 */ sw     $a1, 0x34($sp)
/* 6F98 */ or     $a0, $s2, $zero
/* 6F9C */ addiu  $t9, $t9, %lo(Tricky_advanceCurve)
/* 6FA0 */ jalr   $t9
/* 6FA4 */ nop
/* 6FA8 */ lw     $gp, 0x28($sp)
/* 6FAC */ or     $a0, $s2, $zero
/* 6FB0 */ addiu  $a1, $s0, 0x430
/* 6FB4 */ lw     $t9, GOT_page1($gp)
/* 6FB8 */ addiu  $t9, $t9, %lo(Tricky_stepTowards)
/* 6FBC */ jalr   $t9
/* 6FC0 */ nop
/* 6FC4 */ lw     $v0, 0x448($s0)
/* 6FC8 */ lw     $gp, 0x28($sp)
/* 6FCC */ bnez   $v0, .L6FE0
/* 6FD0 */ nop
/* 6FD4 */ lw     $t5, 0x3D8($s0)
/* 6FD8 */ bnez   $t5, .L6FF4
/* 6FDC */ nop
.L6FE0:
/* 6FE0 */ beqz   $v0, .L7054
/* 6FE4 */ nop
/* 6FE8 */ lw     $t6, 0x3D8($s0)
/* 6FEC */ bnez   $t6, .L7054
/* 6FF0 */ nop
.L6FF4:
/* 6FF4 */ lw     $t9, GOT_text($gp)
/* 6FF8 */ or     $a0, $s0, $zero
/* 6FFC */ lw     $a1, 0x46C($s0)
/* 7000 */ addiu  $t9, $t9, %lo(Tricky_getNextRoutePoint)
/* 7004 */ lw     $a2, 0xB8($sp)
/* 7008 */ jalr   $t9
/* 700C */ andi   $a3, $v0, 0xFF
/* 7010 */ lw     $gp, 0x28($sp)
/* 7014 */ lw     $a0, 0x34($sp)
/* 7018 */ or     $a1, $v0, $zero
/* 701C */ lw     $t7, GOT_gDLL_walkgroups($gp)
/* 7020 */ lw     $t7, 0x0($t7)
/* 7024 */ lw     $t4, 0x0($t7)
/* 7028 */ lw     $t9, 0x28($t4)  # gDLL_walkgroups[9]
/* 702C */ jalr   $t9
/* 7030 */ nop
/* 7034 */ lw     $gp, 0x28($sp)
/* 7038 */ or     $a0, $s2, $zero
/* 703C */ or     $a1, $s0, $zero
/* 7040 */ lw     $t9, GOT_text($gp)
/* 7044 */ addiu  $t9, $t9, %lo(Tricky_startClimbDown)
/* 7048 */ jalr   $t9
/* 704C */ nop
/* 7050 */ lw     $gp, 0x28($sp)
.L7054:
/* 7054 */ b      .L70D0
/* 7058 */ lbu    $v0, 0x19($s0)
.L705C:
/* 705C */ lw     $at, GOT_ro($gp)
/* 7060 */ lwc1   $f18, 0x98($s2)
/* 7064 */ or     $a0, $s2, $zero
/* 7068 */ lwc1   $f6, %lo(ro_B20)($at)
/* 706C */ addiu  $at, $zero, -0x21
/* 7070 */ or     $a1, $s1, $zero
/* 7074 */ c.le.s $f6, $f18
/* 7078 */ addiu  $a2, $s0, 0x30
/* 707C */ bc1fl  .L70D4
/* 7080 */ slti   $at, $v0, 0x5
/* 7084 */ lw     $t8, 0x4C($s0)
/* 7088 */ lw     $t9, GOT_page1($gp)
/* 708C */ mtc1   $zero, $f4
/* 7090 */ and    $t3, $t8, $at
/* 7094 */ addiu  $at, $zero, -0x41
/* 7098 */ and    $t6, $t3, $at
/* 709C */ sw     $t3, 0x4C($s0)
/* 70A0 */ addiu  $at, $zero, -0x101
/* 70A4 */ sw     $t6, 0x4C($s0)
/* 70A8 */ and    $t4, $t6, $at
/* 70AC */ addiu  $t9, $t9, %lo(Tricky_getDirection)
/* 70B0 */ sw     $t4, 0x4C($s0)
/* 70B4 */ jalr   $t9
/* 70B8 */ swc1   $f4, 0x20($s0)
/* 70BC */ lw     $gp, 0x28($sp)
/* 70C0 */ addiu  $t9, $zero, 0x1
/* 70C4 */ sb     $t9, 0x19($s0)
/* 70C8 */ b      .L7170
/* 70CC */ addiu  $v0, $zero, 0x1
.L70D0:
/* 70D0 */ slti   $at, $v0, 0x5
.L70D4:
/* 70D4 */ beql   $at, $zero, .L711C
/* 70D8 */ lwc1   $f6, 0xC($s2)
/* 70DC */ lw     $t8, GOT_gDLL_walkgroups($gp)
/* 70E0 */ lw     $a0, 0x3C($sp)
/* 70E4 */ lw     $t8, 0x0($t8)
/* 70E8 */ lw     $t3, 0x0($t8)
/* 70EC */ lw     $t9, 0xC($t3)  # gDLL_walkgroups[2]
/* 70F0 */ jalr   $t9
/* 70F4 */ nop
/* 70F8 */ bnez   $v0, .L7118
/* 70FC */ lw     $gp, 0x28($sp)
/* 7100 */ lwc1   $f10, 0xB4($s0)
/* 7104 */ swc1   $f10, 0xC($s2)
/* 7108 */ lwc1   $f8, 0xB8($s0)
/* 710C */ swc1   $f8, 0x10($s2)
/* 7110 */ lwc1   $f18, 0xBC($s0)
/* 7114 */ swc1   $f18, 0x14($s2)
.L7118:
/* 7118 */ lwc1   $f6, 0xC($s2)
.L711C:
/* 711C */ lbu    $v0, 0x19($s0)
/* 7120 */ swc1   $f6, 0xB4($s0)
/* 7124 */ lwc1   $f4, 0x10($s2)
/* 7128 */ swc1   $f4, 0xB8($s0)
/* 712C */ lwc1   $f10, 0x14($s2)
/* 7130 */ bnez   $v0, .L7140
/* 7134 */ swc1   $f10, 0xBC($s0)
/* 7138 */ b      .L7170
/* 713C */ addiu  $v0, $zero, 0x2
.L7140:
/* 7140 */ mtc1   $zero, $f8
/* 7144 */ lwc1   $f18, 0x20($s0)
/* 7148 */ slti   $at, $v0, 0x8
/* 714C */ addiu  $v0, $zero, 0x1
/* 7150 */ c.eq.s $f8, $f18
/* 7154 */ nop
/* 7158 */ bc1f   .L7170
/* 715C */ nop
/* 7160 */ beqz   $at, .L7170
/* 7164 */ nop
/* 7168 */ b      .L7170
/* 716C */ or     $v0, $zero, $zero
.L7170:
/* 7170 */ lw     $ra, 0x2C($sp)
/* 7174 */ lw     $s0, 0x1C($sp)
/* 7178 */ lw     $s1, 0x20($sp)
/* 717C */ lw     $s2, 0x24($sp)
/* 7180 */ jr     $ra
/* 7184 */ addiu  $sp, $sp, 0xC8

# positions of the attach points 1 to 4 and of the mouth (5)
glabel Tricky_storeJointPositions
/* 7188 */ lui    $gp, 0x0
/* 718C */ ori    $gp, $gp, 0x0
/* 7190 */ nop
/* 7194 */ addiu  $sp, $sp, -0x48
/* 7198 */ sw     $s5, 0x34($sp)
/* 719C */ or     $s5, $a0, $zero
/* 71A0 */ sw     $ra, 0x44($sp)
/* 71A4 */ sw     $gp, 0x40($sp)
/* 71A8 */ sw     $s7, 0x3C($sp)
/* 71AC */ sw     $s6, 0x38($sp)
/* 71B0 */ sw     $s4, 0x30($sp)
/* 71B4 */ sw     $s3, 0x2C($sp)
/* 71B8 */ sw     $s2, 0x28($sp)
/* 71BC */ sw     $s1, 0x24($sp)
/* 71C0 */ sw     $s0, 0x20($sp)
/* 71C4 */ lw     $s7, 0xB8($s5)
/* 71C8 */ or     $s0, $zero, $zero
/* 71CC */ addiu  $s6, $zero, 0x4
/* 71D0 */ addiu  $s1, $s7, 0x384
/* 71D4 */ addiu  $s2, $s7, 0x388
/* 71D8 */ addiu  $s3, $s7, 0x38C
.L71DC:
/* 71DC */ lw     $t9, GOT_objGetAttachPoint($gp)
/* 71E0 */ addiu  $s4, $s0, 0x1
/* 71E4 */ or     $a1, $s4, $zero
/* 71E8 */ or     $a0, $s5, $zero
/* 71EC */ or     $a2, $s1, $zero
/* 71F0 */ or     $a3, $s2, $zero
/* 71F4 */ sw     $s3, 0x10($sp)
/* 71F8 */ jalr   $t9
/* 71FC */ sw     $zero, 0x14($sp)
/* 7200 */ or     $s0, $s4, $zero
/* 7204 */ addiu  $s1, $s1, 0xC
/* 7208 */ addiu  $s2, $s2, 0xC
/* 720C */ addiu  $s3, $s3, 0xC
/* 7210 */ bne    $s4, $s6, .L71DC
/* 7214 */ lw     $gp, 0x40($sp)
/* 7218 */ lw     $t9, GOT_objGetAttachPoint($gp)
/* 721C */ addiu  $t6, $s7, 0x3BC
/* 7220 */ sw     $t6, 0x10($sp)
/* 7224 */ or     $a0, $s5, $zero
/* 7228 */ addiu  $a1, $zero, 0x5
/* 722C */ addiu  $a2, $s7, 0x3B4
/* 7230 */ addiu  $a3, $s7, 0x3B8
/* 7234 */ jalr   $t9
/* 7238 */ sw     $zero, 0x14($sp)
/* 723C */ lw     $gp, 0x40($sp)
/* 7240 */ lw     $ra, 0x44($sp)
/* 7244 */ lw     $s0, 0x20($sp)
/* 7248 */ lw     $s1, 0x24($sp)
/* 724C */ lw     $s2, 0x28($sp)
/* 7250 */ lw     $s3, 0x2C($sp)
/* 7254 */ lw     $s4, 0x30($sp)
/* 7258 */ lw     $s5, 0x34($sp)
/* 725C */ lw     $s6, 0x38($sp)
/* 7260 */ lw     $s7, 0x3C($sp)
/* 7264 */ jr     $ra
/* 7268 */ addiu  $sp, $sp, 0x48

# particles CA and CB at the two front feet
glabel Tricky_emitDigParticles
/* 726C */ lui    $gp, 0x0
/* 7270 */ ori    $gp, $gp, 0x0
/* 7274 */ nop
/* 7278 */ addiu  $sp, $sp, -0x50
/* 727C */ sw     $s0, 0x1C($sp)
/* 7280 */ or     $s0, $a0, $zero
/* 7284 */ sw     $ra, 0x24($sp)
/* 7288 */ sw     $gp, 0x20($sp)
/* 728C */ lw     $v1, 0xB8($s0)
/* 7290 */ addiu  $at, $zero, 0x1CA
/* 7294 */ lwc1   $f4, 0x384($v1)
/* 7298 */ lw     $a1, 0x28($v1)
/* 729C */ swc1   $f4, 0x3C($sp)
/* 72A0 */ lwc1   $f6, 0x388($v1)
/* 72A4 */ swc1   $f6, 0x40($sp)
/* 72A8 */ lwc1   $f8, 0x38C($v1)
/* 72AC */ swc1   $f8, 0x44($sp)
/* 72B0 */ lh     $t6, 0x0($s0)
/* 72B4 */ sh     $t6, 0x30($sp)
/* 72B8 */ lh     $v0, 0x46($a1)
/* 72BC */ bnel   $v0, $at, .L72F4
/* 72C0 */ addiu  $at, $zero, 0x160
/* 72C4 */ sw     $v1, 0x4C($sp)
/* 72C8 */ lw     $t7, 0x68($a1)
/* 72CC */ or     $a0, $a1, $zero
/* 72D0 */ lw     $t8, 0x0($t7)
/* 72D4 */ lw     $t9, 0x28($t8)
/* 72D8 */ jalr   $t9
/* 72DC */ nop
/* 72E0 */ lw     $gp, 0x20($sp)
/* 72E4 */ lw     $v1, 0x4C($sp)
/* 72E8 */ b      .L732C
/* 72EC */ sh     $v0, 0x34($sp)
/* 72F0 */ addiu  $at, $zero, 0x160
.L72F4:
/* 72F4 */ bnel   $v0, $at, .L732C
/* 72F8 */ sh     $zero, 0x34($sp)
/* 72FC */ sw     $v1, 0x4C($sp)
/* 7300 */ lw     $t0, 0x68($a1)
/* 7304 */ or     $a0, $a1, $zero
/* 7308 */ lw     $t1, 0x0($t0)
/* 730C */ lw     $t9, 0x28($t1)
/* 7310 */ jalr   $t9
/* 7314 */ nop
/* 7318 */ lw     $gp, 0x20($sp)
/* 731C */ lw     $v1, 0x4C($sp)
/* 7320 */ b      .L732C
/* 7324 */ sh     $v0, 0x34($sp)
/* 7328 */ sh     $zero, 0x34($sp)
.L732C:
/* 732C */ lw     $t9, GOT_mathRnd($gp)
/* 7330 */ or     $a0, $zero, $zero
/* 7334 */ addiu  $a1, $zero, 0x4
/* 7338 */ jalr   $t9
/* 733C */ sw     $v1, 0x4C($sp)
/* 7340 */ lw     $gp, 0x20($sp)
/* 7344 */ bnez   $v0, .L738C
/* 7348 */ lw     $v1, 0x4C($sp)
/* 734C */ lw     $t3, GOT_gDLL_partfx($gp)
/* 7350 */ addiu  $t2, $zero, -0x1
/* 7354 */ sw     $t2, 0x10($sp)
/* 7358 */ lw     $t3, 0x0($t3)
/* 735C */ sw     $zero, 0x14($sp)
/* 7360 */ sw     $v1, 0x4C($sp)
/* 7364 */ lw     $t4, 0x0($t3)
/* 7368 */ or     $a0, $s0, $zero
/* 736C */ addiu  $a1, $zero, 0xCA
/* 7370 */ lw     $t9, 0x8($t4)  # gDLL_partfx[1]
/* 7374 */ addiu  $a2, $sp, 0x30
/* 7378 */ addiu  $a3, $zero, 0x1
/* 737C */ jalr   $t9
/* 7380 */ nop
/* 7384 */ lw     $gp, 0x20($sp)
/* 7388 */ lw     $v1, 0x4C($sp)
.L738C:
/* 738C */ lw     $t9, GOT_mathRnd($gp)
/* 7390 */ or     $a0, $zero, $zero
/* 7394 */ addiu  $a1, $zero, 0x4
/* 7398 */ jalr   $t9
/* 739C */ sw     $v1, 0x4C($sp)
/* 73A0 */ lw     $gp, 0x20($sp)
/* 73A4 */ bnez   $v0, .L73EC
/* 73A8 */ lw     $v1, 0x4C($sp)
/* 73AC */ lw     $t6, GOT_gDLL_partfx($gp)
/* 73B0 */ addiu  $t5, $zero, -0x1
/* 73B4 */ sw     $t5, 0x10($sp)
/* 73B8 */ lw     $t6, 0x0($t6)
/* 73BC */ sw     $zero, 0x14($sp)
/* 73C0 */ sw     $v1, 0x4C($sp)
/* 73C4 */ lw     $t7, 0x0($t6)
/* 73C8 */ or     $a0, $s0, $zero
/* 73CC */ addiu  $a1, $zero, 0xCB
/* 73D0 */ lw     $t9, 0x8($t7)  # gDLL_partfx[1]
/* 73D4 */ addiu  $a2, $sp, 0x30
/* 73D8 */ addiu  $a3, $zero, 0x1
/* 73DC */ jalr   $t9
/* 73E0 */ nop
/* 73E4 */ lw     $gp, 0x20($sp)
/* 73E8 */ lw     $v1, 0x4C($sp)
.L73EC:
/* 73EC */ lwc1   $f10, 0x390($v1)
/* 73F0 */ lw     $t9, GOT_mathRnd($gp)
/* 73F4 */ or     $a0, $zero, $zero
/* 73F8 */ swc1   $f10, 0x3C($sp)
/* 73FC */ lwc1   $f16, 0x394($v1)
/* 7400 */ addiu  $a1, $zero, 0x4
/* 7404 */ swc1   $f16, 0x40($sp)
/* 7408 */ lwc1   $f18, 0x398($v1)
/* 740C */ swc1   $f18, 0x44($sp)
/* 7410 */ lh     $t8, 0x0($s0)
/* 7414 */ jalr   $t9
/* 7418 */ sh     $t8, 0x30($sp)
/* 741C */ bnez   $v0, .L745C
/* 7420 */ lw     $gp, 0x20($sp)
/* 7424 */ lw     $t1, GOT_gDLL_partfx($gp)
/* 7428 */ addiu  $t0, $zero, -0x1
/* 742C */ sw     $t0, 0x10($sp)
/* 7430 */ lw     $t1, 0x0($t1)
/* 7434 */ sw     $zero, 0x14($sp)
/* 7438 */ or     $a0, $s0, $zero
/* 743C */ lw     $t2, 0x0($t1)
/* 7440 */ addiu  $a1, $zero, 0xCA
/* 7444 */ addiu  $a2, $sp, 0x30
/* 7448 */ lw     $t9, 0x8($t2)  # gDLL_partfx[1]
/* 744C */ addiu  $a3, $zero, 0x1
/* 7450 */ jalr   $t9
/* 7454 */ nop
/* 7458 */ lw     $gp, 0x20($sp)
.L745C:
/* 745C */ lw     $t9, GOT_mathRnd($gp)
/* 7460 */ or     $a0, $zero, $zero
/* 7464 */ addiu  $a1, $zero, 0x4
/* 7468 */ jalr   $t9
/* 746C */ nop
/* 7470 */ bnez   $v0, .L74B0
/* 7474 */ lw     $gp, 0x20($sp)
/* 7478 */ lw     $t4, GOT_gDLL_partfx($gp)
/* 747C */ addiu  $t3, $zero, -0x1
/* 7480 */ sw     $t3, 0x10($sp)
/* 7484 */ lw     $t4, 0x0($t4)
/* 7488 */ sw     $zero, 0x14($sp)
/* 748C */ or     $a0, $s0, $zero
/* 7490 */ lw     $t5, 0x0($t4)
/* 7494 */ addiu  $a1, $zero, 0xCB
/* 7498 */ addiu  $a2, $sp, 0x30
/* 749C */ lw     $t9, 0x8($t5)  # gDLL_partfx[1]
/* 74A0 */ addiu  $a3, $zero, 0x1
/* 74A4 */ jalr   $t9
/* 74A8 */ nop
/* 74AC */ lw     $gp, 0x20($sp)
.L74B0:
/* 74B0 */ lw     $ra, 0x24($sp)
/* 74B4 */ lw     $s0, 0x1C($sp)
/* 74B8 */ addiu  $sp, $sp, 0x50
/* 74BC */ jr     $ra
/* 74C0 */ nop

# red see-through tube and particle 1B6 while he warps
glabel Tricky_drawWarpTube
/* 74C4 */ lui    $gp, 0x0
/* 74C8 */ ori    $gp, $gp, 0x0
/* 74CC */ nop
/* 74D0 */ addiu  $sp, $sp, -0x70
/* 74D4 */ sw     $s2, 0x24($sp)
/* 74D8 */ sw     $s1, 0x20($sp)
/* 74DC */ or     $s1, $a1, $zero
/* 74E0 */ or     $s2, $a0, $zero
/* 74E4 */ sw     $ra, 0x2C($sp)
/* 74E8 */ sw     $gp, 0x28($sp)
/* 74EC */ sw     $s0, 0x1C($sp)
/* 74F0 */ sw     $a2, 0x78($sp)
/* 74F4 */ sw     $a3, 0x7C($sp)
/* 74F8 */ lw     $v0, 0xB8($s2)
/* 74FC */ lw     $t6, 0x7C($sp)
/* 7500 */ lwc1   $f4, 0xC($s2)
/* 7504 */ lwc1   $f2, 0x5E4($v0)
/* 7508 */ lw     $v1, 0x0($t6)
/* 750C */ swc1   $f4, 0x54($sp)
/* 7510 */ lwc1   $f6, 0x10($s2)
/* 7514 */ addiu  $at, $zero, 0x2
/* 7518 */ addiu  $t8, $zero, -0x1
/* 751C */ add.s  $f8, $f6, $f2
/* 7520 */ or     $s0, $v1, $zero
/* 7524 */ swc1   $f8, 0x58($sp)
/* 7528 */ lbu    $t7, 0x1A($v0)
/* 752C */ beq    $t7, $at, .L7544
/* 7530 */ lui    $at, 0x40A0
/* 7534 */ mtc1   $at, $f16
/* 7538 */ lwc1   $f10, 0x58($sp)
/* 753C */ add.s  $f18, $f10, $f16
/* 7540 */ swc1   $f18, 0x58($sp)
.L7544:
/* 7544 */ lwc1   $f4, 0x14($s2)
/* 7548 */ lw     $at, GOT_ro($gp)
/* 754C */ lw     $t9, GOT_gDLL_partfx($gp)
/* 7550 */ swc1   $f2, 0x60($sp)
/* 7554 */ lwc1   $f6, %lo(ro_B24)($at)
/* 7558 */ lw     $t9, 0x0($t9)
/* 755C */ sw     $v1, 0x6C($sp)
/* 7560 */ sw     $zero, 0x14($sp)
/* 7564 */ sw     $t8, 0x10($sp)
/* 7568 */ swc1   $f4, 0x5C($sp)
/* 756C */ swc1   $f6, 0x50($sp)
/* 7570 */ lw     $t0, 0x0($t9)
/* 7574 */ lui    $a3, 0x20
/* 7578 */ ori    $a3, $a3, 0x1
/* 757C */ lw     $t9, 0x8($t0)  # gDLL_partfx[1]
/* 7580 */ or     $a0, $s2, $zero
/* 7584 */ addiu  $a1, $zero, 0x1B6
/* 7588 */ jalr   $t9
/* 758C */ addiu  $a2, $sp, 0x48
/* 7590 */ lw     $gp, 0x28($sp)
/* 7594 */ addiu  $t1, $zero, 0x80
/* 7598 */ sw     $t1, 0x10($sp)
/* 759C */ lw     $t9, GOT_dlSetPrimColour($gp)
/* 75A0 */ or     $a0, $s1, $zero
/* 75A4 */ addiu  $a1, $zero, 0xFF
/* 75A8 */ addiu  $a2, $zero, 0xFF
/* 75AC */ jalr   $t9
/* 75B0 */ addiu  $a3, $zero, 0xFF
/* 75B4 */ lw     $gp, 0x28($sp)
/* 75B8 */ lw     $v0, 0x0($s1)
/* 75BC */ lui    $t3, 0x21
/* 75C0 */ ori    $t3, $t3, 0x405
/* 75C4 */ lui    $t2, 0xD900
/* 75C8 */ sw     $t2, 0x0($v0)
/* 75CC */ sw     $t3, 0x4($v0)
/* 75D0 */ lw     $t9, GOT_dlSetGeometryMode($gp)
/* 75D4 */ or     $a0, $s1, $zero
/* 75D8 */ jalr   $t9
/* 75DC */ nop
/* 75E0 */ lw     $gp, 0x28($sp)
/* 75E4 */ lw     $v0, 0x0($s1)
/* 75E8 */ lui    $t4, 0xFC12
/* 75EC */ ori    $t4, $t4, 0x1603
/* 75F0 */ addiu  $t5, $zero, -0x8
/* 75F4 */ sw     $t5, 0x4($v0)
/* 75F8 */ sw     $t4, 0x0($v0)
/* 75FC */ lw     $t9, GOT_dlSetCombine($gp)
/* 7600 */ or     $a0, $s1, $zero
/* 7604 */ jalr   $t9
/* 7608 */ nop
/* 760C */ lw     $gp, 0x28($sp)
/* 7610 */ lui    $at, 0x41A0
/* 7614 */ mtc1   $at, $f0
/* 7618 */ lw     $v0, GOT_ro($gp)
/* 761C */ lw     $a2, GOT_ro($gp)
/* 7620 */ lw     $v1, GOT_ro($gp)
/* 7624 */ lwc1   $f2, 0x60($sp)
/* 7628 */ addiu  $a3, $zero, -0x8C
/* 762C */ addiu  $a1, $zero, 0x40
/* 7630 */ addiu  $a0, $zero, 0xFF
/* 7634 */ addiu  $v0, $v0, %lo(ro_838)
/* 7638 */ addiu  $a2, $a2, %lo(ro_898)
/* 763C */ addiu  $v1, $v1, %lo(ro_868)
.L7640:
/* 7640 */ lwc1   $f8, 0x0($v0)
/* 7644 */ sltu   $at, $v0, $v1
/* 7648 */ mul.s  $f10, $f8, $f0
/* 764C */ trunc.w.s $f16, $f10
/* 7650 */ mfc1   $t7, $f16
/* 7654 */ beqz   $at, .L7670
/* 7658 */ sh     $t7, 0x0($s0)
/* 765C */ mul.s  $f18, $f2, $f0
/* 7660 */ trunc.w.s $f4, $f18
/* 7664 */ mfc1   $t0, $f4
/* 7668 */ b      .L7674
/* 766C */ sh     $t0, 0x2($s0)
.L7670:
/* 7670 */ sh     $a3, 0x2($s0)
.L7674:
/* 7674 */ lwc1   $f6, 0x8($v0)
/* 7678 */ addiu  $v0, $v0, 0xC
/* 767C */ sb     $a0, 0xC($s0)
/* 7680 */ mul.s  $f8, $f6, $f0
/* 7684 */ sb     $zero, 0xD($s0)
/* 7688 */ sb     $zero, 0xE($s0)
/* 768C */ sb     $a1, 0xF($s0)
/* 7690 */ addiu  $s0, $s0, 0x10
/* 7694 */ trunc.w.s $f10, $f8
/* 7698 */ mfc1   $t1, $f10
/* 769C */ bne    $v0, $a2, .L7640
/* 76A0 */ sh     $t1, -0xC($s0)
/* 76A4 */ lw     $v0, 0x0($s1)
/* 76A8 */ lui    $t2, 0xEF18
/* 76AC */ lui    $t3, 0xCB10
/* 76B0 */ ori    $t3, $t3, 0x4B70
/* 76B4 */ ori    $t2, $t2, 0x2C00
/* 76B8 */ sw     $t2, 0x0($v0)
/* 76BC */ sw     $t3, 0x4($v0)
/* 76C0 */ lw     $t9, GOT_dlSetOtherMode($gp)
/* 76C4 */ or     $a0, $s1, $zero
/* 76C8 */ jalr   $t9
/* 76CC */ nop
/* 76D0 */ lwc1   $f16, 0xC($s2)
/* 76D4 */ lw     $gp, 0x28($sp)
/* 76D8 */ mtc1   $zero, $f8
/* 76DC */ swc1   $f16, 0x54($sp)
/* 76E0 */ lwc1   $f18, 0x10($s2)
/* 76E4 */ lw     $at, GOT_ro($gp)
/* 76E8 */ lw     $t9, GOT_camPushTransform($gp)
/* 76EC */ swc1   $f18, 0x58($sp)
/* 76F0 */ lwc1   $f4, 0x14($s2)
/* 76F4 */ lwc1   $f6, %lo(ro_B28)($at)
/* 76F8 */ or     $a0, $s1, $zero
/* 76FC */ swc1   $f4, 0x5C($sp)
/* 7700 */ lh     $t4, 0x0($s2)
/* 7704 */ sh     $zero, 0x4A($sp)
/* 7708 */ sh     $zero, 0x4C($sp)
/* 770C */ sw     $zero, 0x14($sp)
/* 7710 */ lw     $a1, 0x78($sp)
/* 7714 */ addiu  $a2, $sp, 0x48
/* 7718 */ lui    $a3, 0x3F80
/* 771C */ swc1   $f8, 0x10($sp)
/* 7720 */ swc1   $f6, 0x50($sp)
/* 7724 */ jalr   $t9
/* 7728 */ sh     $t4, 0x48($sp)
/* 772C */ lw     $gp, 0x28($sp)
/* 7730 */ lw     $v0, 0x0($s1)
/* 7734 */ lui    $t6, 0x100
/* 7738 */ ori    $t6, $t6, 0x8010
/* 773C */ addiu  $t5, $v0, 0x8
/* 7740 */ sw     $t5, 0x0($s1)
/* 7744 */ sw     $t6, 0x0($v0)
/* 7748 */ lw     $t7, 0x6C($sp)
/* 774C */ lui    $at, 0x8000
/* 7750 */ or     $a0, $s1, $zero
/* 7754 */ addu   $t8, $t7, $at
/* 7758 */ sw     $t8, 0x4($v0)
/* 775C */ lw     $t9, GOT_dlTriangles($gp)
/* 7760 */ lw     $a1, GOT_ro($gp)
/* 7764 */ addiu  $a2, $zero, 0xC
/* 7768 */ jalr   $t9
/* 776C */ addiu  $a1, $a1, %lo(ro_778)
/* 7770 */ lw     $t0, 0x7C($sp)
/* 7774 */ lw     $gp, 0x28($sp)
/* 7778 */ sw     $s0, 0x0($t0)
/* 777C */ lw     $ra, 0x2C($sp)
/* 7780 */ lw     $s0, 0x1C($sp)
/* 7784 */ lw     $s1, 0x20($sp)
/* 7788 */ lw     $s2, 0x24($sp)
/* 778C */ jr     $ra
/* 7790 */ addiu  $sp, $sp, 0x70

# the four nearest route points that belong to the given walk group
glabel Tricky_findRouteStarts
/* 7794 */ lui    $gp, 0x0
/* 7798 */ ori    $gp, $gp, 0x0
/* 779C */ nop
/* 77A0 */ addiu  $sp, $sp, -0x90
/* 77A4 */ sw     $s4, 0x2C($sp)
/* 77A8 */ sll    $s4, $a2, 16
/* 77AC */ sra    $t6, $s4, 16
/* 77B0 */ sw     $fp, 0x40($sp)
/* 77B4 */ sw     $s3, 0x28($sp)
/* 77B8 */ sw     $s2, 0x24($sp)
/* 77BC */ or     $s2, $a3, $zero
/* 77C0 */ or     $s3, $a1, $zero
/* 77C4 */ or     $fp, $a0, $zero
/* 77C8 */ or     $s4, $t6, $zero
/* 77CC */ sw     $ra, 0x44($sp)
/* 77D0 */ sw     $gp, 0x3C($sp)
/* 77D4 */ sw     $s7, 0x38($sp)
/* 77D8 */ sw     $s6, 0x34($sp)
/* 77DC */ sw     $s5, 0x30($sp)
/* 77E0 */ sw     $s1, 0x20($sp)
/* 77E4 */ sw     $s0, 0x1C($sp)
/* 77E8 */ sdc1   $f20, 0x10($sp)
/* 77EC */ sw     $a2, 0x98($sp)
/* 77F0 */ lw     $t8, GOT_gDLL_curves($gp)
/* 77F4 */ lw     $t7, 0xB8($fp)
/* 77F8 */ addiu  $a0, $sp, 0x74
/* 77FC */ lw     $t8, 0x0($t8)
/* 7800 */ sw     $t7, 0x64($sp)
/* 7804 */ lw     $t9, 0x0($t8)
/* 7808 */ lw     $t9, 0x10($t9)  # gDLL_curves[3]
/* 780C */ jalr   $t9
/* 7810 */ nop
/* 7814 */ lw     $gp, 0x3C($sp)
/* 7818 */ or     $a1, $v0, $zero
/* 781C */ addiu  $v0, $sp, 0x8C
/* 7820 */ lw     $at, GOT_ro($gp)
/* 7824 */ addiu  $v1, $sp, 0x7C
/* 7828 */ or     $a0, $s2, $zero
/* 782C */ lwc1   $f0, %lo(ro_B2C)($at)
.L7830:
/* 7830 */ addiu  $v1, $v1, 0x4
/* 7834 */ sltu   $at, $v1, $v0
/* 7838 */ swc1   $f0, -0x4($v1)
/* 783C */ addiu  $a0, $a0, 0x4
/* 7840 */ bnez   $at, .L7830
/* 7844 */ sw     $zero, -0x4($a0)
/* 7848 */ beqz   $s4, .L7A48
/* 784C */ lw     $t3, 0x74($sp)
/* 7850 */ blez   $t3, .L7A48
/* 7854 */ or     $s6, $zero, $zero
/* 7858 */ or     $s5, $a1, $zero
/* 785C */ addiu  $s7, $zero, -0x1
/* 7860 */ addiu  $s0, $sp, 0x7C
/* 7864 */ lw     $s1, 0x4($s5)
.L7868:
/* 7868 */ addiu  $at, $zero, 0x24
/* 786C */ lb     $t4, 0x19($s1)
/* 7870 */ bnel   $t4, $at, .L7A34
/* 7874 */ lw     $t8, 0x74($sp)
/* 7878 */ lbu    $t5, 0x3($s1)
/* 787C */ bnel   $t5, $zero, .L7A34
/* 7880 */ lw     $t8, 0x74($sp)
/* 7884 */ lh     $a0, 0x30($s1)
/* 7888 */ beql   $s7, $a0, .L78A8
/* 788C */ lh     $a0, 0x32($s1)
/* 7890 */ lw     $t9, GOT_bitTableGet($gp)
/* 7894 */ jalr   $t9
/* 7898 */ nop
/* 789C */ beqz   $v0, .L7A30
/* 78A0 */ lw     $gp, 0x3C($sp)
/* 78A4 */ lh     $a0, 0x32($s1)
.L78A8:
/* 78A8 */ beql   $s7, $a0, .L78C8
/* 78AC */ lw     $t6, 0x64($sp)
/* 78B0 */ lw     $t9, GOT_bitTableGet($gp)
/* 78B4 */ jalr   $t9
/* 78B8 */ nop
/* 78BC */ bnez   $v0, .L7A30
/* 78C0 */ lw     $gp, 0x3C($sp)
/* 78C4 */ lw     $t6, 0x64($sp)
.L78C8:
/* 78C8 */ lwc1   $f12, 0x8($s1)
/* 78CC */ lwc1   $f6, 0x18($fp)
/* 78D0 */ lw     $v0, 0x2C($t6)
/* 78D4 */ lwc1   $f0, 0x10($s1)
/* 78D8 */ sub.s  $f14, $f6, $f12
/* 78DC */ lwc1   $f8, 0x20($fp)
/* 78E0 */ lwc1   $f4, 0x8($v0)
/* 78E4 */ lwc1   $f10, 0x0($v0)
/* 78E8 */ sub.s  $f16, $f8, $f0
/* 78EC */ or     $a1, $zero, $zero
/* 78F0 */ sub.s  $f2, $f4, $f0
/* 78F4 */ mul.s  $f4, $f14, $f14
/* 78F8 */ sub.s  $f18, $f10, $f12
/* 78FC */ mul.s  $f6, $f16, $f16
/* 7900 */ add.s  $f8, $f4, $f6
/* 7904 */ mul.s  $f10, $f18, $f18
/* 7908 */ add.s  $f4, $f8, $f10
/* 790C */ mul.s  $f6, $f2, $f2
/* 7910 */ lwc1   $f8, 0x88($sp)
/* 7914 */ add.s  $f20, $f6, $f4
/* 7918 */ c.lt.s $f20, $f8
/* 791C */ nop
/* 7920 */ bc1f   .L7A30
.L7924:
/* 7924 */ sll    $t7, $a1, 2
/* 7928 */ addu   $t8, $s1, $t7
/* 792C */ lw     $t9, 0x1C($t8)
/* 7930 */ addu   $t3, $s1, $a1
/* 7934 */ bltzl  $t9, .L7960
/* 7938 */ addiu  $a1, $a1, 0x1
/* 793C */ lbu    $t4, 0x4($t3)
/* 7940 */ bnel   $s4, $t4, .L7960
/* 7944 */ addiu  $a1, $a1, 0x1
/* 7948 */ lb     $t5, 0x1B($s1)
/* 794C */ or     $a3, $a1, $zero
/* 7950 */ srav   $t6, $t5, $a1
/* 7954 */ b      .L7970
/* 7958 */ sb     $t6, 0x6A($sp)
/* 795C */ addiu  $a1, $a1, 0x1
.L7960:
/* 7960 */ andi   $a3, $a1, 0xFF
/* 7964 */ slti   $at, $a3, 0x4
/* 7968 */ bnez   $at, .L7924
/* 796C */ or     $a1, $a3, $zero
.L7970:
/* 7970 */ addiu  $at, $zero, 0x4
/* 7974 */ beq    $a3, $at, .L7A30
/* 7978 */ or     $a1, $zero, $zero
.L797C:
/* 797C */ sll    $t0, $a1, 2
/* 7980 */ addu   $t1, $s0, $t0
/* 7984 */ lwc1   $f10, 0x0($t1)
/* 7988 */ lbu    $t2, 0x6A($sp)
/* 798C */ addiu  $a0, $zero, 0x3
/* 7990 */ c.lt.s $f20, $f10
/* 7994 */ slti   $at, $a1, 0x3
/* 7998 */ andi   $t8, $t2, 0x1
/* 799C */ bc1fl  .L7A20
/* 79A0 */ addiu  $a1, $a1, 0x1
/* 79A4 */ xori   $t9, $t8, 0x1
/* 79A8 */ or     $t2, $t9, $zero
/* 79AC */ beqz   $at, .L7A04
/* 79B0 */ or     $a3, $a1, $zero
/* 79B4 */ addiu  $a2, $zero, 0x3
.L79B8:
/* 79B8 */ addu   $t3, $a2, $s3
/* 79BC */ lbu    $t4, -0x1($t3)
/* 79C0 */ addu   $t5, $s3, $a0
/* 79C4 */ sll    $v1, $a2, 2
/* 79C8 */ addu   $t6, $s2, $v1
/* 79CC */ sb     $t4, 0x0($t5)
/* 79D0 */ lw     $t7, -0x4($t6)
/* 79D4 */ sll    $v0, $a0, 2
/* 79D8 */ addu   $t8, $s2, $v0
/* 79DC */ addiu  $a0, $a0, -0x1
/* 79E0 */ addu   $t9, $s0, $v1
/* 79E4 */ sw     $t7, 0x0($t8)
/* 79E8 */ lwc1   $f6, -0x4($t9)
/* 79EC */ andi   $a2, $a0, 0xFF
/* 79F0 */ slt    $at, $a3, $a2
/* 79F4 */ addu   $t3, $s0, $v0
/* 79F8 */ or     $a0, $a2, $zero
/* 79FC */ bnez   $at, .L79B8
/* 7A00 */ swc1   $f6, 0x0($t3)
.L7A04:
/* 7A04 */ addu   $t5, $s3, $a1
/* 7A08 */ sb     $t2, 0x0($t5)
/* 7A0C */ addu   $t6, $s2, $t0
/* 7A10 */ sw     $s1, 0x0($t6)
/* 7A14 */ b      .L7A30
/* 7A18 */ swc1   $f20, 0x0($t1)
/* 7A1C */ addiu  $a1, $a1, 0x1
.L7A20:
/* 7A20 */ andi   $t7, $a1, 0xFF
/* 7A24 */ slti   $at, $t7, 0x4
/* 7A28 */ bnez   $at, .L797C
/* 7A2C */ or     $a1, $t7, $zero
.L7A30:
/* 7A30 */ lw     $t8, 0x74($sp)
.L7A34:
/* 7A34 */ addiu  $s6, $s6, 0x1
/* 7A38 */ addiu  $s5, $s5, 0x8
/* 7A3C */ slt    $at, $s6, $t8
/* 7A40 */ bnel   $at, $zero, .L7868
/* 7A44 */ lw     $s1, 0x4($s5)
.L7A48:
/* 7A48 */ lw     $ra, 0x44($sp)
/* 7A4C */ ldc1   $f20, 0x10($sp)
/* 7A50 */ lw     $s0, 0x1C($sp)
/* 7A54 */ lw     $s1, 0x20($sp)
/* 7A58 */ lw     $s2, 0x24($sp)
/* 7A5C */ lw     $s3, 0x28($sp)
/* 7A60 */ lw     $s4, 0x2C($sp)
/* 7A64 */ lw     $s5, 0x30($sp)
/* 7A68 */ lw     $s6, 0x34($sp)
/* 7A6C */ lw     $s7, 0x38($sp)
/* 7A70 */ lw     $fp, 0x40($sp)
/* 7A74 */ jr     $ra
/* 7A78 */ addiu  $sp, $sp, 0x90

# next point on the way to the walk group of the target; keeps the last answer
glabel Tricky_getNextRoutePoint
/* 7A7C */ lui    $gp, 0x0
/* 7A80 */ ori    $gp, $gp, 0x0
/* 7A84 */ nop
/* 7A88 */ addiu  $sp, $sp, -0x30
/* 7A8C */ sw     $s1, 0x1C($sp)
/* 7A90 */ sw     $s0, 0x18($sp)
/* 7A94 */ or     $s0, $a0, $zero
/* 7A98 */ or     $s1, $a1, $zero
/* 7A9C */ sw     $ra, 0x24($sp)
/* 7AA0 */ sw     $gp, 0x20($sp)
/* 7AA4 */ sw     $a2, 0x38($sp)
/* 7AA8 */ sw     $a3, 0x3C($sp)
/* 7AAC */ lw     $t6, 0x4D0($s0)
/* 7AB0 */ or     $v1, $zero, $zero
/* 7AB4 */ lw     $t7, 0x38($sp)
/* 7AB8 */ bne    $s1, $t6, .L7AF8
/* 7ABC */ nop
/* 7AC0 */ lhu    $t8, 0x4D8($s0)
/* 7AC4 */ bne    $t7, $t8, .L7AF8
/* 7AC8 */ nop
/* 7ACC */ lbu    $t9, 0x3F($sp)
/* 7AD0 */ lbu    $t0, 0x4DA($s0)
/* 7AD4 */ bne    $t9, $t0, .L7AF8
/* 7AD8 */ nop
/* 7ADC */ lw     $t9, GOT_page1($gp)
/* 7AE0 */ lw     $a0, 0x4D4($s0)
/* 7AE4 */ addiu  $t9, $t9, %lo(Tricky_checkPointBits)
/* 7AE8 */ jalr   $t9
/* 7AEC */ nop
/* 7AF0 */ lw     $gp, 0x20($sp)
/* 7AF4 */ or     $v1, $v0, $zero
.L7AF8:
/* 7AF8 */ bnez   $v1, .L7B7C
/* 7AFC */ or     $a0, $s0, $zero
/* 7B00 */ lw     $t9, GOT_text($gp)
/* 7B04 */ lbu    $a3, 0x3F($sp)
/* 7B08 */ or     $a1, $s1, $zero
/* 7B0C */ addiu  $t9, $t9, %lo(Tricky_getNeighbourPoint)
/* 7B10 */ lw     $a2, 0x38($sp)
/* 7B14 */ jalr   $t9
/* 7B18 */ sw     $a3, 0x28($sp)
/* 7B1C */ lw     $gp, 0x20($sp)
/* 7B20 */ bnez   $v0, .L7B7C
/* 7B24 */ or     $v1, $v0, $zero
/* 7B28 */ lw     $t9, GOT_text($gp)
/* 7B2C */ or     $a0, $s0, $zero
/* 7B30 */ or     $a1, $s1, $zero
/* 7B34 */ addiu  $t9, $t9, %lo(Tricky_getSearchedPoint)
/* 7B38 */ jalr   $t9
/* 7B3C */ lw     $a2, 0x38($sp)
/* 7B40 */ lw     $gp, 0x20($sp)
/* 7B44 */ bnez   $v0, .L7B7C
/* 7B48 */ or     $v1, $v0, $zero
/* 7B4C */ lw     $t9, GOT_text($gp)
/* 7B50 */ or     $a0, $s0, $zero
/* 7B54 */ or     $a1, $s1, $zero
/* 7B58 */ addiu  $t9, $t9, %lo(Tricky_getNeighbourPoint)
/* 7B5C */ or     $a2, $zero, $zero
/* 7B60 */ jalr   $t9
/* 7B64 */ lw     $a3, 0x28($sp)
/* 7B68 */ lw     $gp, 0x20($sp)
/* 7B6C */ bnez   $v0, .L7B7C
/* 7B70 */ or     $v1, $v0, $zero
/* 7B74 */ b      .L7B98
/* 7B78 */ or     $v0, $zero, $zero
.L7B7C:
/* 7B7C */ sw     $s1, 0x4D0($s0)
/* 7B80 */ sw     $v1, 0x4D4($s0)
/* 7B84 */ lw     $t1, 0x38($sp)
/* 7B88 */ or     $v0, $v1, $zero
/* 7B8C */ sh     $t1, 0x4D8($s0)
/* 7B90 */ lbu    $t2, 0x3F($sp)
/* 7B94 */ sb     $t2, 0x4DA($s0)
.L7B98:
/* 7B98 */ lw     $ra, 0x24($sp)
/* 7B9C */ lw     $s0, 0x18($sp)
/* 7BA0 */ lw     $s1, 0x1C($sp)
/* 7BA4 */ jr     $ra
/* 7BA8 */ addiu  $sp, $sp, 0x30

# searches a route from all four points in turns; number of the first that reaches the target
glabel Tricky_chooseRouteStart
/* 7BAC */ lui    $gp, 0x0
/* 7BB0 */ ori    $gp, $gp, 0x0
/* 7BB4 */ nop
/* 7BB8 */ addiu  $sp, $sp, -0x60
/* 7BBC */ sw     $fp, 0x40($sp)
/* 7BC0 */ sw     $s6, 0x34($sp)
/* 7BC4 */ sw     $s1, 0x20($sp)
/* 7BC8 */ sw     $s0, 0x1C($sp)
/* 7BCC */ or     $s0, $a3, $zero
/* 7BD0 */ or     $s1, $a2, $zero
/* 7BD4 */ or     $s6, $a0, $zero
/* 7BD8 */ or     $fp, $a1, $zero
/* 7BDC */ sw     $ra, 0x44($sp)
/* 7BE0 */ sw     $gp, 0x3C($sp)
/* 7BE4 */ sw     $s7, 0x38($sp)
/* 7BE8 */ sw     $s5, 0x30($sp)
/* 7BEC */ sw     $s4, 0x2C($sp)
/* 7BF0 */ sw     $s3, 0x28($sp)
/* 7BF4 */ sw     $s2, 0x24($sp)
/* 7BF8 */ or     $v0, $zero, $zero
/* 7BFC */ addiu  $s5, $zero, 0x30
/* 7C00 */ sll    $t6, $v0, 2
.L7C04:
/* 7C04 */ addu   $t7, $fp, $t6
/* 7C08 */ lw     $a1, 0x0($t7)
/* 7C0C */ beql   $a1, $zero, .L7C50
/* 7C10 */ addiu  $v0, $v0, 0x1
/* 7C14 */ multu  $v0, $s5
/* 7C18 */ addu   $t9, $v0, $s1
/* 7C1C */ lbu    $t0, 0x0($t9)
/* 7C20 */ lw     $t9, GOT_routeInit($gp)
/* 7C24 */ lw     $a2, 0x2C($s6)
/* 7C28 */ sb     $v0, 0x5B($sp)
/* 7C2C */ or     $a3, $s0, $zero
/* 7C30 */ sw     $t0, 0x10($sp)
/* 7C34 */ mflo   $t8
/* 7C38 */ addu   $a0, $s6, $t8
/* 7C3C */ jalr   $t9
/* 7C40 */ addiu  $a0, $a0, 0x4DC
/* 7C44 */ lw     $gp, 0x3C($sp)
/* 7C48 */ lb     $v0, 0x5B($sp)
/* 7C4C */ addiu  $v0, $v0, 0x1
.L7C50:
/* 7C50 */ sll    $t1, $v0, 24
/* 7C54 */ sra    $v0, $t1, 24
/* 7C58 */ slti   $at, $v0, 0x4
/* 7C5C */ bnel   $at, $zero, .L7C04
/* 7C60 */ sll    $t6, $v0, 2
/* 7C64 */ sb     $zero, 0x5B($sp)
/* 7C68 */ addiu  $s7, $zero, 0x1
/* 7C6C */ addiu  $s4, $zero, -0x1
/* 7C70 */ addiu  $s3, $sp, 0x5C
.L7C74:
/* 7C74 */ or     $s2, $zero, $zero
/* 7C78 */ or     $s0, $zero, $zero
.L7C7C:
/* 7C7C */ sll    $t3, $s0, 2
/* 7C80 */ addu   $s1, $fp, $t3
/* 7C84 */ lw     $t4, 0x0($s1)
/* 7C88 */ addu   $v1, $s3, $s0
/* 7C8C */ beql   $t4, $zero, .L7CC4
/* 7C90 */ sb     $s4, 0x0($v1)
/* 7C94 */ multu  $s0, $s5
/* 7C98 */ lw     $t9, GOT_routeSearch($gp)
/* 7C9C */ addiu  $a1, $zero, 0x5
/* 7CA0 */ mflo   $t5
/* 7CA4 */ addu   $a0, $s6, $t5
/* 7CA8 */ jalr   $t9
/* 7CAC */ addiu  $a0, $a0, 0x4DC
/* 7CB0 */ lw     $gp, 0x3C($sp)
/* 7CB4 */ addu   $v1, $s3, $s0
/* 7CB8 */ b      .L7CC4
/* 7CBC */ sb     $v0, 0x0($v1)
/* 7CC0 */ sb     $s4, 0x0($v1)
.L7CC4:
/* 7CC4 */ lb     $v0, 0x0($v1)
/* 7CC8 */ beql   $v0, $s4, .L7CE4
/* 7CCC */ addiu  $s2, $s2, 0x1
/* 7CD0 */ bnel   $v0, $s7, .L7CF4
/* 7CD4 */ addiu  $s0, $s0, 0x1
/* 7CD8 */ b      .L7D88
/* 7CDC */ or     $v0, $s0, $zero
/* 7CE0 */ addiu  $s2, $s2, 0x1
.L7CE4:
/* 7CE4 */ sll    $t6, $s2, 24
/* 7CE8 */ sw     $zero, 0x0($s1)
/* 7CEC */ sra    $s2, $t6, 24
/* 7CF0 */ addiu  $s0, $s0, 0x1
.L7CF4:
/* 7CF4 */ sll    $t8, $s0, 24
/* 7CF8 */ sra    $t9, $t8, 24
/* 7CFC */ slti   $at, $t9, 0x4
/* 7D00 */ bnez   $at, .L7C7C
/* 7D04 */ or     $s0, $t9, $zero
/* 7D08 */ addiu  $at, $zero, 0x3
/* 7D0C */ beq    $s2, $at, .L7D28
/* 7D10 */ lb     $t2, 0x5B($sp)
/* 7D14 */ addiu  $at, $zero, 0x4
/* 7D18 */ beq    $s2, $at, .L7D6C
/* 7D1C */ addiu  $t3, $t2, 0x1
/* 7D20 */ b      .L7D74
/* 7D24 */ sll    $t4, $t3, 24
.L7D28:
/* 7D28 */ lw     $t0, 0x0($fp)
/* 7D2C */ beql   $t0, $zero, .L7D54
/* 7D30 */ lb     $t1, 0x5C($sp)
/* 7D34 */ lw     $t9, GOT_routeSearch($gp)
/* 7D38 */ addiu  $a0, $s6, 0x4DC
/* 7D3C */ addiu  $a1, $zero, 0x1F4
/* 7D40 */ jalr   $t9
/* 7D44 */ nop
/* 7D48 */ lw     $gp, 0x3C($sp)
/* 7D4C */ sb     $v0, 0x5C($sp)
/* 7D50 */ lb     $t1, 0x5C($sp)
.L7D54:
/* 7D54 */ bne    $s7, $t1, .L7D64
/* 7D58 */ nop
/* 7D5C */ b      .L7D88
/* 7D60 */ or     $v0, $zero, $zero
.L7D64:
/* 7D64 */ b      .L7D88
/* 7D68 */ addiu  $v0, $zero, -0x1
.L7D6C:
/* 7D6C */ b      .L7D88
/* 7D70 */ addiu  $v0, $zero, -0x1
.L7D74:
/* 7D74 */ sra    $t5, $t4, 24
/* 7D78 */ slti   $at, $t5, 0x64
/* 7D7C */ bnez   $at, .L7C74
/* 7D80 */ sb     $t3, 0x5B($sp)
/* 7D84 */ addiu  $v0, $zero, -0x1
.L7D88:
/* 7D88 */ lw     $ra, 0x44($sp)
/* 7D8C */ lw     $s0, 0x1C($sp)
/* 7D90 */ lw     $s1, 0x20($sp)
/* 7D94 */ lw     $s2, 0x24($sp)
/* 7D98 */ lw     $s3, 0x28($sp)
/* 7D9C */ lw     $s4, 0x2C($sp)
/* 7DA0 */ lw     $s5, 0x30($sp)
/* 7DA4 */ lw     $s6, 0x34($sp)
/* 7DA8 */ lw     $s7, 0x38($sp)
/* 7DAC */ lw     $fp, 0x40($sp)
/* 7DB0 */ jr     $ra
/* 7DB4 */ addiu  $sp, $sp, 0x60

# next point out of a complete route search
glabel Tricky_getSearchedPoint
/* 7DB8 */ lui    $gp, 0x0
/* 7DBC */ ori    $gp, $gp, 0x0
/* 7DC0 */ nop
/* 7DC4 */ addiu  $sp, $sp, -0x30
/* 7DC8 */ sw     $s1, 0x24($sp)
/* 7DCC */ or     $s1, $a0, $zero
/* 7DD0 */ sw     $ra, 0x2C($sp)
/* 7DD4 */ sw     $gp, 0x28($sp)
/* 7DD8 */ sw     $s0, 0x20($sp)
/* 7DDC */ sw     $a1, 0x34($sp)
/* 7DE0 */ sw     $a2, 0x38($sp)
/* 7DE4 */ lw     $t6, 0x38($sp)
/* 7DE8 */ lw     $t7, 0x38($sp)
/* 7DEC */ bnel   $t6, $zero, .L7E00
/* 7DF0 */ lw     $t8, 0x5D0($s1)
/* 7DF4 */ b      .L7EE8
/* 7DF8 */ or     $v0, $zero, $zero
/* 7DFC */ lw     $t8, 0x5D0($s1)
.L7E00:
/* 7E00 */ lw     $t9, 0x34($sp)
/* 7E04 */ bne    $t7, $t8, .L7E64
/* 7E08 */ nop
/* 7E0C */ lw     $t0, 0x5CC($s1)
/* 7E10 */ bne    $t9, $t0, .L7E64
/* 7E14 */ nop
/* 7E18 */ lw     $t9, GOT_func_80039870($gp)
/* 7E1C */ addiu  $a0, $s1, 0x59C
/* 7E20 */ jalr   $t9
/* 7E24 */ nop
/* 7E28 */ lw     $gp, 0x28($sp)
/* 7E2C */ bnez   $v0, .L7E3C
/* 7E30 */ sw     $v0, 0x5CC($s1)
/* 7E34 */ b      .L7EE8
/* 7E38 */ or     $v0, $zero, $zero
.L7E3C:
/* 7E3C */ lw     $t9, GOT_page1($gp)
/* 7E40 */ lw     $a0, 0x5CC($s1)
/* 7E44 */ addiu  $t9, $t9, %lo(Tricky_checkPointBits)
/* 7E48 */ jalr   $t9
/* 7E4C */ nop
/* 7E50 */ lw     $gp, 0x28($sp)
/* 7E54 */ beqz   $v0, .L7E64
/* 7E58 */ sw     $v0, 0x5CC($s1)
/* 7E5C */ b      .L7EEC
/* 7E60 */ lw     $ra, 0x2C($sp)
.L7E64:
/* 7E64 */ lw     $t9, GOT_routeInit($gp)
/* 7E68 */ lw     $t1, 0x448($s1)
/* 7E6C */ addiu  $s0, $s1, 0x59C
/* 7E70 */ lw     $a2, 0x2C($s1)
/* 7E74 */ or     $a0, $s0, $zero
/* 7E78 */ lw     $a1, 0x34($sp)
/* 7E7C */ lw     $a3, 0x38($sp)
/* 7E80 */ jalr   $t9
/* 7E84 */ sw     $t1, 0x10($sp)
/* 7E88 */ lw     $gp, 0x28($sp)
/* 7E8C */ or     $a0, $s0, $zero
/* 7E90 */ addiu  $a1, $zero, 0x1F4
/* 7E94 */ lw     $t9, GOT_routeSearch($gp)
/* 7E98 */ jalr   $t9
/* 7E9C */ nop
/* 7EA0 */ addiu  $at, $zero, 0x1
/* 7EA4 */ beq    $v0, $at, .L7EB4
/* 7EA8 */ lw     $gp, 0x28($sp)
/* 7EAC */ b      .L7EE8
/* 7EB0 */ or     $v0, $zero, $zero
.L7EB4:
/* 7EB4 */ lw     $t9, GOT_routeBuild($gp)
/* 7EB8 */ or     $a0, $s0, $zero
/* 7EBC */ jalr   $t9
/* 7EC0 */ nop
/* 7EC4 */ lw     $gp, 0x28($sp)
/* 7EC8 */ or     $a0, $s0, $zero
/* 7ECC */ lw     $t9, GOT_func_80039870($gp)
/* 7ED0 */ jalr   $t9
/* 7ED4 */ nop
/* 7ED8 */ lw     $gp, 0x28($sp)
/* 7EDC */ sw     $v0, 0x5CC($s1)
/* 7EE0 */ lw     $t2, 0x38($sp)
/* 7EE4 */ sw     $t2, 0x5D0($s1)
.L7EE8:
/* 7EE8 */ lw     $ra, 0x2C($sp)
.L7EEC:
/* 7EEC */ lw     $s0, 0x20($sp)
/* 7EF0 */ lw     $s1, 0x24($sp)
/* 7EF4 */ jr     $ra
/* 7EF8 */ addiu  $sp, $sp, 0x30

# linked point in the wanted walk group, the nearest to the hero of several
glabel Tricky_getNeighbourPoint
/* 7EFC */ lui    $gp, 0x0
/* 7F00 */ ori    $gp, $gp, 0x0
/* 7F04 */ nop
/* 7F08 */ addiu  $sp, $sp, -0x78
/* 7F0C */ sw     $s6, 0x34($sp)
/* 7F10 */ sw     $s5, 0x30($sp)
/* 7F14 */ sw     $s4, 0x2C($sp)
/* 7F18 */ or     $s4, $a1, $zero
/* 7F1C */ or     $s5, $a3, $zero
/* 7F20 */ or     $s6, $a2, $zero
/* 7F24 */ sw     $ra, 0x44($sp)
/* 7F28 */ sw     $fp, 0x40($sp)
/* 7F2C */ sw     $gp, 0x3C($sp)
/* 7F30 */ sw     $s7, 0x38($sp)
/* 7F34 */ sw     $s3, 0x28($sp)
/* 7F38 */ sw     $s2, 0x24($sp)
/* 7F3C */ sw     $s1, 0x20($sp)
/* 7F40 */ sw     $s0, 0x1C($sp)
/* 7F44 */ sdc1   $f20, 0x10($sp)
/* 7F48 */ sw     $a0, 0x78($sp)
/* 7F4C */ or     $s0, $zero, $zero
/* 7F50 */ or     $s2, $zero, $zero
/* 7F54 */ addiu  $s3, $zero, 0x1
/* 7F58 */ lw     $fp, GOT_gDLL_curves($gp)
/* 7F5C */ addiu  $s7, $zero, -0x1
.L7F60:
/* 7F60 */ sll    $t6, $s0, 2
/* 7F64 */ addu   $t7, $s4, $t6
/* 7F68 */ lw     $a0, 0x1C($t7)
/* 7F6C */ bltzl  $a0, .L8018
/* 7F70 */ addiu  $s0, $s0, 0x1
/* 7F74 */ lb     $t8, 0x1B($s4)
/* 7F78 */ and    $t9, $t8, $s3
/* 7F7C */ bnel   $t9, $s5, .L8018
/* 7F80 */ addiu  $s0, $s0, 0x1
/* 7F84 */ lw     $t3, 0x0($fp)
/* 7F88 */ sll    $t1, $s2, 2
/* 7F8C */ addiu  $t2, $sp, 0x68
/* 7F90 */ lw     $t4, 0x0($t3)
/* 7F94 */ addu   $s1, $t1, $t2
/* 7F98 */ lw     $t9, 0x1C($t4)  # gDLL_curves[6]
/* 7F9C */ jalr   $t9
/* 7FA0 */ nop
/* 7FA4 */ lw     $gp, 0x3C($sp)
/* 7FA8 */ beqz   $v0, .L8014
/* 7FAC */ sw     $v0, 0x0($s1)
/* 7FB0 */ beqz   $s6, .L7FC4
/* 7FB4 */ addu   $t5, $s4, $s2
/* 7FB8 */ lbu    $t6, 0x4($t5)
/* 7FBC */ bnel   $s6, $t6, .L8018
/* 7FC0 */ addiu  $s0, $s0, 0x1
.L7FC4:
/* 7FC4 */ lh     $a0, 0x30($v0)
/* 7FC8 */ beql   $s7, $a0, .L7FEC
/* 7FCC */ lh     $a0, 0x32($v0)
/* 7FD0 */ lw     $t9, GOT_bitTableGet($gp)
/* 7FD4 */ jalr   $t9
/* 7FD8 */ nop
/* 7FDC */ beqz   $v0, .L8014
/* 7FE0 */ lw     $gp, 0x3C($sp)
/* 7FE4 */ lw     $v0, 0x0($s1)
/* 7FE8 */ lh     $a0, 0x32($v0)
.L7FEC:
/* 7FEC */ beql   $s7, $a0, .L800C
/* 7FF0 */ addiu  $s2, $s2, 0x1
/* 7FF4 */ lw     $t9, GOT_bitTableGet($gp)
/* 7FF8 */ jalr   $t9
/* 7FFC */ nop
/* 8000 */ bnez   $v0, .L8014
/* 8004 */ lw     $gp, 0x3C($sp)
/* 8008 */ addiu  $s2, $s2, 0x1
.L800C:
/* 800C */ andi   $t7, $s2, 0xFFFF
/* 8010 */ or     $s2, $t7, $zero
.L8014:
/* 8014 */ addiu  $s0, $s0, 0x1
.L8018:
/* 8018 */ andi   $t8, $s0, 0xFFFF
/* 801C */ slti   $at, $t8, 0x4
/* 8020 */ sll    $t0, $s3, 1
/* 8024 */ sll    $t2, $s5, 1
/* 8028 */ or     $s5, $t2, $zero
/* 802C */ andi   $s3, $t0, 0xFFFF
/* 8030 */ bnez   $at, .L7F60
/* 8034 */ or     $s0, $t8, $zero
/* 8038 */ beqz   $s2, .L80DC
/* 803C */ lw     $t3, 0x78($sp)
/* 8040 */ lw     $t9, GOT_vec3fDistanceSquaredXZ($gp)
/* 8044 */ lw     $a0, 0x8($t3)
/* 8048 */ lw     $a1, 0x68($sp)
/* 804C */ addiu  $a0, $a0, 0x18
/* 8050 */ jalr   $t9
/* 8054 */ addiu  $a1, $a1, 0x8
/* 8058 */ slti   $at, $s2, 0x2
/* 805C */ lw     $gp, 0x3C($sp)
/* 8060 */ mov.s  $f20, $f0
/* 8064 */ or     $s1, $zero, $zero
/* 8068 */ addiu  $s0, $zero, 0x1
/* 806C */ bnez   $at, .L80C8
/* 8070 */ or     $s3, $s2, $zero
/* 8074 */ addiu  $s2, $sp, 0x68
.L8078:
/* 8078 */ lw     $t4, 0x78($sp)
/* 807C */ sll    $t9, $s0, 2
/* 8080 */ addu   $t5, $s2, $t9
/* 8084 */ lw     $t9, GOT_vec3fDistanceSquaredXZ($gp)
/* 8088 */ lw     $a1, 0x0($t5)
/* 808C */ lw     $a0, 0x8($t4)
/* 8090 */ addiu  $a1, $a1, 0x8
/* 8094 */ jalr   $t9
/* 8098 */ addiu  $a0, $a0, 0x18
/* 809C */ c.lt.s $f0, $f20
/* 80A0 */ lw     $gp, 0x3C($sp)
/* 80A4 */ bc1fl  .L80B8
/* 80A8 */ addiu  $s0, $s0, 0x1
/* 80AC */ mov.s  $f20, $f0
/* 80B0 */ andi   $s1, $s0, 0xFFFF
/* 80B4 */ addiu  $s0, $s0, 0x1
.L80B8:
/* 80B8 */ andi   $t6, $s0, 0xFFFF
/* 80BC */ slt    $at, $t6, $s3
/* 80C0 */ bnez   $at, .L8078
/* 80C4 */ or     $s0, $t6, $zero
.L80C8:
/* 80C8 */ addiu  $s2, $sp, 0x68
/* 80CC */ sll    $t7, $s1, 2
/* 80D0 */ addu   $t8, $s2, $t7
/* 80D4 */ b      .L80E0
/* 80D8 */ lw     $v0, 0x0($t8)
.L80DC:
/* 80DC */ or     $v0, $zero, $zero
.L80E0:
/* 80E0 */ lw     $ra, 0x44($sp)
/* 80E4 */ ldc1   $f20, 0x10($sp)
/* 80E8 */ lw     $s0, 0x1C($sp)
/* 80EC */ lw     $s1, 0x20($sp)
/* 80F0 */ lw     $s2, 0x24($sp)
/* 80F4 */ lw     $s3, 0x28($sp)
/* 80F8 */ lw     $s4, 0x2C($sp)
/* 80FC */ lw     $s5, 0x30($sp)
/* 8100 */ lw     $s6, 0x34($sp)
/* 8104 */ lw     $s7, 0x38($sp)
/* 8108 */ lw     $fp, 0x40($sp)
/* 810C */ jr     $ra
/* 8110 */ addiu  $sp, $sp, 0x78

# returns the route point if its two game bits allow it, else 0
glabel Tricky_checkPointBits
/* 8114 */ lui    $gp, 0x0
/* 8118 */ ori    $gp, $gp, 0x0
/* 811C */ nop
/* 8120 */ addiu  $sp, $sp, -0x20
/* 8124 */ sw     $ra, 0x1C($sp)
/* 8128 */ sw     $gp, 0x18($sp)
/* 812C */ or     $a2, $a0, $zero
/* 8130 */ lh     $a1, 0x30($a2)
/* 8134 */ addiu  $at, $zero, -0x1
/* 8138 */ beql   $a1, $at, .L8164
/* 813C */ lh     $a0, 0x32($a2)
/* 8140 */ lw     $t9, GOT_bitTableGet($gp)
/* 8144 */ or     $a0, $a1, $zero
/* 8148 */ sw     $a2, 0x20($sp)
/* 814C */ jalr   $t9
/* 8150 */ nop
/* 8154 */ lw     $gp, 0x18($sp)
/* 8158 */ beqz   $v0, .L8194
/* 815C */ lw     $a2, 0x20($sp)
/* 8160 */ lh     $a0, 0x32($a2)
.L8164:
/* 8164 */ addiu  $at, $zero, -0x1
/* 8168 */ beq    $a0, $at, .L818C
/* 816C */ nop
/* 8170 */ lw     $t9, GOT_bitTableGet($gp)
/* 8174 */ sw     $a2, 0x20($sp)
/* 8178 */ jalr   $t9
/* 817C */ nop
/* 8180 */ lw     $gp, 0x18($sp)
/* 8184 */ bnez   $v0, .L8194
/* 8188 */ lw     $a2, 0x20($sp)
.L818C:
/* 818C */ b      .L8198
/* 8190 */ or     $v0, $a2, $zero
.L8194:
/* 8194 */ or     $v0, $zero, $zero
.L8198:
/* 8198 */ lw     $ra, 0x1C($sp)
/* 819C */ addiu  $sp, $sp, 0x20
/* 81A0 */ jr     $ra
/* 81A4 */ nop

# keeps the target place of this frame
glabel Tricky_rememberTarget
/* 81A8 */ lw     $v0, 0xB8($a0)
/* 81AC */ lw     $v1, 0x2C($v0)
/* 81B0 */ beqz   $v1, .L81D0
/* 81B4 */ sw     $v1, 0x5D4($v0)
/* 81B8 */ lwc1   $f4, 0x0($v1)
/* 81BC */ swc1   $f4, 0x5D8($v0)
/* 81C0 */ lwc1   $f6, 0x4($v1)
/* 81C4 */ swc1   $f6, 0x5DC($v0)
/* 81C8 */ lwc1   $f8, 0x8($v1)
/* 81CC */ swc1   $f8, 0x5E0($v0)
.L81D0:
/* 81D0 */ jr     $ra
/* 81D4 */ nop

# how fast the target moves away, from the place of the last frame
glabel Tricky_getTargetSpeed
/* 81D8 */ lui    $gp, 0x0
/* 81DC */ ori    $gp, $gp, 0x0
/* 81E0 */ nop
/* 81E4 */ addiu  $sp, $sp, -0x30
/* 81E8 */ sw     $ra, 0x1C($sp)
/* 81EC */ sw     $gp, 0x18($sp)
/* 81F0 */ lw     $v0, 0xB8($a0)
/* 81F4 */ lw     $v1, 0x2C($v0)
/* 81F8 */ lw     $t6, 0x5D4($v0)
/* 81FC */ bnel   $v1, $t6, .L82A4
/* 8200 */ mtc1   $zero, $f0
/* 8204 */ lwc1   $f4, 0x5D8($v0)
/* 8208 */ lwc1   $f6, 0xC($a0)
/* 820C */ lwc1   $f8, 0x5E0($v0)
/* 8210 */ lwc1   $f10, 0x14($a0)
/* 8214 */ sub.s  $f2, $f4, $f6
/* 8218 */ lw     $t9, GOT_sqrtf($gp)
/* 821C */ sw     $a0, 0x30($sp)
/* 8220 */ sub.s  $f14, $f8, $f10
/* 8224 */ mul.s  $f16, $f2, $f2
/* 8228 */ sw     $v1, 0x28($sp)
/* 822C */ mul.s  $f18, $f14, $f14
/* 8230 */ jalr   $t9
/* 8234 */ add.s  $f12, $f16, $f18
/* 8238 */ lw     $gp, 0x18($sp)
/* 823C */ lw     $v1, 0x28($sp)
/* 8240 */ lw     $a0, 0x30($sp)
/* 8244 */ lw     $at, GOT_D_8008C958($gp)
/* 8248 */ lw     $t9, GOT_sqrtf($gp)
/* 824C */ lwc1   $f4, 0x0($at)
/* 8250 */ div.s  $f6, $f0, $f4
/* 8254 */ swc1   $f6, 0x24($sp)
/* 8258 */ lwc1   $f8, 0x0($v1)
/* 825C */ lwc1   $f10, 0xC($a0)
/* 8260 */ lwc1   $f16, 0x8($v1)
/* 8264 */ lwc1   $f18, 0x14($a0)
/* 8268 */ sub.s  $f2, $f8, $f10
/* 826C */ sub.s  $f14, $f16, $f18
/* 8270 */ mul.s  $f4, $f2, $f2
/* 8274 */ nop
/* 8278 */ mul.s  $f6, $f14, $f14
/* 827C */ jalr   $t9
/* 8280 */ add.s  $f12, $f4, $f6
/* 8284 */ lw     $gp, 0x18($sp)
/* 8288 */ lwc1   $f10, 0x24($sp)
/* 828C */ lw     $at, GOT_D_8008C958($gp)
/* 8290 */ lwc1   $f8, 0x0($at)
/* 8294 */ div.s  $f2, $f0, $f8
/* 8298 */ b      .L82A8
/* 829C */ sub.s  $f0, $f2, $f10
/* 82A0 */ mtc1   $zero, $f0
.L82A4:
/* 82A4 */ nop
.L82A8:
/* 82A8 */ lw     $ra, 0x1C($sp)
/* 82AC */ addiu  $sp, $sp, 0x30
/* 82B0 */ jr     $ra
/* 82B4 */ nop

# state 1, no command
glabel Tricky_resetToFollow
/* 82B8 */ lui    $gp, 0x0
/* 82BC */ ori    $gp, $gp, 0x0
/* 82C0 */ nop
/* 82C4 */ mtc1   $zero, $f0
/* 82C8 */ addiu  $t6, $zero, 0x1
/* 82CC */ lui    $at, 0x4416
/* 82D0 */ mtc1   $at, $f4
/* 82D4 */ lw     $t7, 0x4C($a0)
/* 82D8 */ addiu  $at, $zero, -0x11
/* 82DC */ sb     $t6, 0x18($a0)
/* 82E0 */ and    $t8, $t7, $at
/* 82E4 */ sb     $zero, 0x1A($a0)
/* 82E8 */ swc1   $f0, 0x5F4($a0)
/* 82EC */ swc1   $f0, 0x5F8($a0)
/* 82F0 */ swc1   $f0, 0x5FC($a0)
/* 82F4 */ sw     $t8, 0x4C($a0)
/* 82F8 */ sb     $zero, 0x1D($a0)
/* 82FC */ swc1   $f4, 0x600($a0)
/* 8300 */ jr     $ra
/* 8304 */ nop

# changes the animation; between the running ones at most every 20 frames
glabel Tricky_setAnim
/* 8308 */ lui    $gp, 0x0
/* 830C */ ori    $gp, $gp, 0x0
/* 8310 */ nop
/* 8314 */ addiu  $sp, $sp, -0x20
/* 8318 */ sw     $ra, 0x1C($sp)
/* 831C */ sw     $gp, 0x18($sp)
/* 8320 */ lh     $v0, 0xA0($a0)
/* 8324 */ lw     $v1, 0xB8($a0)
/* 8328 */ beql   $a1, $v0, .L83B0
/* 832C */ lw     $ra, 0x1C($sp)
/* 8330 */ blez   $v0, .L838C
/* 8334 */ slti   $at, $v0, 0x6
/* 8338 */ beql   $at, $zero, .L8390
/* 833C */ mtc1   $zero, $f10
/* 8340 */ blez   $a1, .L838C
/* 8344 */ slti   $at, $a1, 0x6
/* 8348 */ beqz   $at, .L838C
/* 834C */ lui    $at, 0x41A0
/* 8350 */ mtc1   $at, $f4
/* 8354 */ lwc1   $f6, 0x24($v1)
/* 8358 */ c.lt.s $f4, $f6
/* 835C */ nop
/* 8360 */ bc1fl  .L83B0
/* 8364 */ lw     $ra, 0x1C($sp)
/* 8368 */ mtc1   $zero, $f8
/* 836C */ or     $a3, $zero, $zero
/* 8370 */ swc1   $f8, 0x24($v1)
/* 8374 */ lw     $t9, GOT_objSetAnim($gp)
/* 8378 */ lw     $a2, 0x98($a0)
/* 837C */ jalr   $t9
/* 8380 */ nop
/* 8384 */ b      .L83AC
/* 8388 */ lw     $gp, 0x18($sp)
.L838C:
/* 838C */ mtc1   $zero, $f10
.L8390:
/* 8390 */ or     $a3, $zero, $zero
/* 8394 */ swc1   $f10, 0x24($v1)
/* 8398 */ lw     $t9, GOT_objSetAnim($gp)
/* 839C */ lw     $a2, 0x98($a0)
/* 83A0 */ jalr   $t9
/* 83A4 */ nop
/* 83A8 */ lw     $gp, 0x18($sp)
.L83AC:
/* 83AC */ lw     $ra, 0x1C($sp)
.L83B0:
/* 83B0 */ addiu  $sp, $sp, 0x20
/* 83B4 */ jr     $ra
/* 83B8 */ nop

# standing animation, in deep water the swimming one
glabel Tricky_stand
/* 83BC */ lui    $gp, 0x0
/* 83C0 */ ori    $gp, $gp, 0x0
/* 83C4 */ nop
/* 83C8 */ addiu  $sp, $sp, -0x20
/* 83CC */ sw     $ra, 0x1C($sp)
/* 83D0 */ sw     $gp, 0x18($sp)
/* 83D4 */ sw     $a0, 0x20($sp)
/* 83D8 */ sw     $a1, 0x24($sp)
/* 83DC */ lw     $t9, GOT_page1($gp)
/* 83E0 */ lw     $a0, 0x24($sp)
/* 83E4 */ addiu  $t9, $t9, %lo(Tricky_isSwimming)
/* 83E8 */ jalr   $t9
/* 83EC */ addiu  $a0, $a0, 0xCC
/* 83F0 */ beqz   $v0, .L8434
/* 83F4 */ lw     $gp, 0x18($sp)
/* 83F8 */ lw     $t9, GOT_page1($gp)
/* 83FC */ lw     $a0, 0x20($sp)
/* 8400 */ addiu  $a1, $zero, 0x8
/* 8404 */ addiu  $t9, $t9, %lo(Tricky_setAnim)
/* 8408 */ jalr   $t9
/* 840C */ nop
/* 8410 */ lw     $v0, 0x24($sp)
/* 8414 */ lw     $gp, 0x18($sp)
/* 8418 */ lw     $t6, 0x20($sp)
/* 841C */ lwc1   $f4, 0x284($v0)
/* 8420 */ lw     $at, GOT_ro($gp)
/* 8424 */ swc1   $f4, 0x10($t6)
/* 8428 */ lwc1   $f6, %lo(ro_B30)($at)
/* 842C */ b      .L8460
/* 8430 */ swc1   $f6, 0x38($v0)
.L8434:
/* 8434 */ lw     $t9, GOT_page1($gp)
/* 8438 */ lw     $a0, 0x20($sp)
/* 843C */ or     $a1, $zero, $zero
/* 8440 */ addiu  $t9, $t9, %lo(Tricky_setAnim)
/* 8444 */ jalr   $t9
/* 8448 */ nop
/* 844C */ lw     $gp, 0x18($sp)
/* 8450 */ lw     $t7, 0x24($sp)
/* 8454 */ lw     $at, GOT_ro($gp)
/* 8458 */ lwc1   $f8, %lo(ro_B34)($at)
/* 845C */ swc1   $f8, 0x38($t7)
.L8460:
/* 8460 */ lw     $ra, 0x1C($sp)
/* 8464 */ addiu  $sp, $sp, 0x20
/* 8468 */ jr     $ra
/* 846C */ nop

# one step to a point, animation by speed, swims in deep water
glabel Tricky_stepTowards
/* 8470 */ lui    $gp, 0x0
/* 8474 */ ori    $gp, $gp, 0x0
/* 8478 */ nop
/* 847C */ addiu  $sp, $sp, -0x40
/* 8480 */ sw     $s0, 0x14($sp)
/* 8484 */ or     $s0, $a0, $zero
/* 8488 */ sw     $ra, 0x1C($sp)
/* 848C */ sw     $gp, 0x18($sp)
/* 8490 */ lw     $v0, 0xB8($s0)
/* 8494 */ lw     $t9, GOT_page1($gp)
/* 8498 */ or     $a0, $s0, $zero
/* 849C */ lwc1   $f4, 0x20($v0)
/* 84A0 */ addiu  $a2, $v0, 0x30
/* 84A4 */ addiu  $t9, $t9, %lo(Tricky_getDirection)
/* 84A8 */ sw     $a2, 0x20($sp)
/* 84AC */ sw     $v0, 0x30($sp)
/* 84B0 */ jalr   $t9
/* 84B4 */ swc1   $f4, 0x38($sp)
/* 84B8 */ mtc1   $zero, $f6
/* 84BC */ lwc1   $f8, 0x38($sp)
/* 84C0 */ lw     $gp, 0x18($sp)
/* 84C4 */ lw     $a0, 0x30($sp)
/* 84C8 */ c.lt.s $f6, $f8
/* 84CC */ nop
/* 84D0 */ bc1f   .L8690
/* 84D4 */ nop
/* 84D8 */ lw     $t9, GOT_page1($gp)
/* 84DC */ lh     $t6, 0x0($s0)
/* 84E0 */ or     $a0, $s0, $zero
/* 84E4 */ addiu  $t9, $t9, %lo(Tricky_turnToMovement)
/* 84E8 */ jalr   $t9
/* 84EC */ sh     $t6, 0x2E($sp)
/* 84F0 */ lh     $t8, 0x0($s0)
/* 84F4 */ lh     $t7, 0x2E($sp)
/* 84F8 */ ori    $at, $zero, 0x8001
/* 84FC */ andi   $t9, $t8, 0xFFFF
/* 8500 */ subu   $v0, $t7, $t9
/* 8504 */ slt    $at, $v0, $at
/* 8508 */ bnez   $at, .L8510
/* 850C */ lw     $gp, 0x18($sp)
.L8510:
/* 8510 */ lw     $a0, 0x30($sp)
/* 8514 */ lw     $t9, GOT_page1($gp)
/* 8518 */ addiu  $a0, $a0, 0xCC
/* 851C */ addiu  $t9, $t9, %lo(Tricky_isSwimming)
/* 8520 */ jalr   $t9
/* 8524 */ sw     $a0, 0x24($sp)
/* 8528 */ beqz   $v0, .L855C
/* 852C */ lw     $gp, 0x18($sp)
/* 8530 */ lw     $t9, GOT_page1($gp)
/* 8534 */ or     $a0, $s0, $zero
/* 8538 */ addiu  $a1, $zero, 0x7
/* 853C */ addiu  $t9, $t9, %lo(Tricky_setAnim)
/* 8540 */ jalr   $t9
/* 8544 */ nop
/* 8548 */ lw     $t0, 0x24($sp)
/* 854C */ lw     $gp, 0x18($sp)
/* 8550 */ lwc1   $f10, 0x1B8($t0)
/* 8554 */ b      .L8628
/* 8558 */ swc1   $f10, 0x10($s0)
.L855C:
/* 855C */ lui    $at, 0x3F80
/* 8560 */ lwc1   $f0, 0x38($sp)
/* 8564 */ mtc1   $at, $f16
/* 8568 */ nop
/* 856C */ c.lt.s $f16, $f0
/* 8570 */ nop
/* 8574 */ bc1f   .L859C
/* 8578 */ nop
/* 857C */ lw     $t9, GOT_page1($gp)
/* 8580 */ or     $a0, $s0, $zero
/* 8584 */ addiu  $a1, $zero, 0x5
/* 8588 */ addiu  $t9, $t9, %lo(Tricky_setAnim)
/* 858C */ jalr   $t9
/* 8590 */ nop
/* 8594 */ b      .L8628
/* 8598 */ lw     $gp, 0x18($sp)
.L859C:
/* 859C */ lw     $at, GOT_ro($gp)
/* 85A0 */ lwc1   $f18, %lo(ro_B38)($at)
/* 85A4 */ c.lt.s $f18, $f0
/* 85A8 */ nop
/* 85AC */ bc1f   .L85D4
/* 85B0 */ nop
/* 85B4 */ lw     $t9, GOT_page1($gp)
/* 85B8 */ or     $a0, $s0, $zero
/* 85BC */ addiu  $a1, $zero, 0x4
/* 85C0 */ addiu  $t9, $t9, %lo(Tricky_setAnim)
/* 85C4 */ jalr   $t9
/* 85C8 */ nop
/* 85CC */ b      .L8628
/* 85D0 */ lw     $gp, 0x18($sp)
.L85D4:
/* 85D4 */ lw     $at, GOT_ro($gp)
/* 85D8 */ lwc1   $f4, %lo(ro_B3C)($at)
/* 85DC */ c.lt.s $f4, $f0
/* 85E0 */ nop
/* 85E4 */ bc1f   .L860C
/* 85E8 */ nop
/* 85EC */ lw     $t9, GOT_page1($gp)
/* 85F0 */ or     $a0, $s0, $zero
/* 85F4 */ addiu  $a1, $zero, 0x2
/* 85F8 */ addiu  $t9, $t9, %lo(Tricky_setAnim)
/* 85FC */ jalr   $t9
/* 8600 */ nop
/* 8604 */ b      .L8628
/* 8608 */ lw     $gp, 0x18($sp)
.L860C:
/* 860C */ lw     $t9, GOT_page1($gp)
/* 8610 */ or     $a0, $s0, $zero
/* 8614 */ addiu  $a1, $zero, 0x1
/* 8618 */ addiu  $t9, $t9, %lo(Tricky_setAnim)
/* 861C */ jalr   $t9
/* 8620 */ nop
/* 8624 */ lw     $gp, 0x18($sp)
.L8628:
/* 8628 */ lw     $v1, 0x20($sp)
/* 862C */ lwc1   $f0, 0x38($sp)
/* 8630 */ lw     $v0, GOT_D_8008C958($gp)
/* 8634 */ lwc1   $f6, 0x0($v1)
/* 8638 */ lwc1   $f18, 0xC($s0)
/* 863C */ lwc1   $f10, 0x0($v0)
/* 8640 */ mul.s  $f8, $f6, $f0
/* 8644 */ mfc1   $a1, $f0
/* 8648 */ or     $a0, $s0, $zero
/* 864C */ mul.s  $f16, $f8, $f10
/* 8650 */ add.s  $f4, $f18, $f16
/* 8654 */ lwc1   $f16, 0x14($s0)
/* 8658 */ swc1   $f4, 0xC($s0)
/* 865C */ lwc1   $f6, 0x4($v1)
/* 8660 */ lwc1   $f10, 0x0($v0)
/* 8664 */ mul.s  $f8, $f6, $f0
/* 8668 */ nop
/* 866C */ mul.s  $f18, $f8, $f10
/* 8670 */ add.s  $f4, $f16, $f18
/* 8674 */ swc1   $f4, 0x14($s0)
/* 8678 */ lw     $t9, GOT_objCalcAnimSpeed($gp)
/* 867C */ lw     $a2, 0x30($sp)
/* 8680 */ jalr   $t9
/* 8684 */ addiu  $a2, $a2, 0x38
/* 8688 */ b      .L8708
/* 868C */ lw     $gp, 0x18($sp)
.L8690:
/* 8690 */ lw     $t9, GOT_page1($gp)
/* 8694 */ addiu  $a0, $a0, 0xCC
/* 8698 */ sw     $a0, 0x24($sp)
/* 869C */ addiu  $t9, $t9, %lo(Tricky_isSwimming)
/* 86A0 */ jalr   $t9
/* 86A4 */ nop
/* 86A8 */ beqz   $v0, .L86DC
/* 86AC */ lw     $gp, 0x18($sp)
/* 86B0 */ lw     $t9, GOT_page1($gp)
/* 86B4 */ or     $a0, $s0, $zero
/* 86B8 */ addiu  $a1, $zero, 0x7
/* 86BC */ addiu  $t9, $t9, %lo(Tricky_setAnim)
/* 86C0 */ jalr   $t9
/* 86C4 */ nop
/* 86C8 */ lw     $t1, 0x24($sp)
/* 86CC */ lw     $gp, 0x18($sp)
/* 86D0 */ lwc1   $f6, 0x1B8($t1)
/* 86D4 */ b      .L8708
/* 86D8 */ swc1   $f6, 0x10($s0)
.L86DC:
/* 86DC */ lw     $t9, GOT_page1($gp)
/* 86E0 */ or     $a0, $s0, $zero
/* 86E4 */ or     $a1, $zero, $zero
/* 86E8 */ addiu  $t9, $t9, %lo(Tricky_setAnim)
/* 86EC */ jalr   $t9
/* 86F0 */ nop
/* 86F4 */ lw     $gp, 0x18($sp)
/* 86F8 */ lw     $t2, 0x30($sp)
/* 86FC */ lw     $at, GOT_ro($gp)
/* 8700 */ lwc1   $f8, %lo(ro_B40)($at)
/* 8704 */ swc1   $f8, 0x38($t2)
.L8708:
/* 8708 */ lw     $ra, 0x1C($sp)
/* 870C */ lw     $s0, 0x14($sp)
/* 8710 */ addiu  $sp, $sp, 0x40
/* 8714 */ jr     $ra
/* 8718 */ nop

# turns along the direction of a route point, whichever way is nearer
glabel Tricky_turnAlongPoint
/* 871C */ lui    $gp, 0x0
/* 8720 */ ori    $gp, $gp, 0x0
/* 8724 */ nop
/* 8728 */ addiu  $sp, $sp, -0x20
/* 872C */ sw     $ra, 0x1C($sp)
/* 8730 */ sw     $gp, 0x18($sp)
/* 8734 */ lb     $t6, 0x2C($a1)
/* 8738 */ lh     $t0, 0x0($a0)
/* 873C */ ori    $at, $zero, 0x8001
/* 8740 */ sll    $t7, $t6, 24
/* 8744 */ sra    $a2, $t7, 16
/* 8748 */ subu   $v0, $a2, $t0
/* 874C */ sll    $t1, $v0, 16
/* 8750 */ sra    $t2, $t1, 16
/* 8754 */ slt    $at, $t2, $at
/* 8758 */ bnez   $at, .L8774
/* 875C */ or     $v0, $t2, $zero
/* 8760 */ lui    $at, 0xFFFF
/* 8764 */ ori    $at, $at, 0x1
/* 8768 */ addu   $v0, $t2, $at
/* 876C */ sll    $t3, $v0, 16
/* 8770 */ sra    $v0, $t3, 16
.L8774:
/* 8774 */ slti   $at, $v0, -0x8000
/* 8778 */ beqz   $at, .L8790
/* 877C */ sll    $a1, $a2, 16
/* 8780 */ ori    $at, $zero, 0xFFFF
/* 8784 */ addu   $v0, $v0, $at
/* 8788 */ sll    $t5, $v0, 16
/* 878C */ sra    $v0, $t5, 16
.L8790:
/* 8790 */ sra    $t7, $a1, 16
/* 8794 */ bltz   $v0, .L87A4
/* 8798 */ or     $a1, $t7, $zero
/* 879C */ b      .L87A8
/* 87A0 */ or     $v1, $v0, $zero
.L87A4:
/* 87A4 */ negu   $v1, $v0
.L87A8:
/* 87A8 */ slti   $at, $v1, 0x4000
/* 87AC */ bnez   $at, .L87C0
/* 87B0 */ ori    $at, $zero, 0x8000
/* 87B4 */ addu   $a1, $a2, $at
/* 87B8 */ sll    $t8, $a1, 16
/* 87BC */ sra    $a1, $t8, 16
.L87C0:
/* 87C0 */ lw     $t9, GOT_page1($gp)
/* 87C4 */ addiu  $t9, $t9, %lo(Tricky_turnToAngle)
/* 87C8 */ jalr   $t9
/* 87CC */ nop
/* 87D0 */ lw     $gp, 0x18($sp)
/* 87D4 */ lw     $ra, 0x1C($sp)
/* 87D8 */ addiu  $sp, $sp, 0x20
/* 87DC */ jr     $ra
/* 87E0 */ nop

# turns to the direction of the movement
glabel Tricky_turnToMovement
/* 87E4 */ lui    $gp, 0x0
/* 87E8 */ ori    $gp, $gp, 0x0
/* 87EC */ nop
/* 87F0 */ addiu  $sp, $sp, -0x20
/* 87F4 */ sw     $ra, 0x1C($sp)
/* 87F8 */ sw     $gp, 0x18($sp)
/* 87FC */ sw     $a0, 0x20($sp)
/* 8800 */ lw     $t6, 0x20($sp)
/* 8804 */ lw     $t9, GOT_arctan2f($gp)
/* 8808 */ lw     $v0, 0xB8($t6)
/* 880C */ lwc1   $f14, 0x34($v0)
/* 8810 */ lwc1   $f12, 0x30($v0)
/* 8814 */ addiu  $v0, $v0, 0x30
/* 8818 */ neg.s  $f14, $f14
/* 881C */ jalr   $t9
/* 8820 */ neg.s  $f12, $f12
/* 8824 */ lw     $gp, 0x18($sp)
/* 8828 */ sll    $a1, $v0, 16
/* 882C */ sra    $t7, $a1, 16
/* 8830 */ lw     $t9, GOT_page1($gp)
/* 8834 */ or     $a1, $t7, $zero
/* 8838 */ lw     $a0, 0x20($sp)
/* 883C */ addiu  $t9, $t9, %lo(Tricky_turnToAngle)
/* 8840 */ jalr   $t9
/* 8844 */ nop
/* 8848 */ lw     $gp, 0x18($sp)
/* 884C */ lw     $ra, 0x1C($sp)
/* 8850 */ addiu  $sp, $sp, 0x20
/* 8854 */ jr     $ra
/* 8858 */ nop

# turns to the target place
glabel Tricky_turnToTarget
/* 885C */ lui    $gp, 0x0
/* 8860 */ ori    $gp, $gp, 0x0
/* 8864 */ nop
/* 8868 */ addiu  $sp, $sp, -0x30
/* 886C */ sw     $ra, 0x1C($sp)
/* 8870 */ sw     $gp, 0x18($sp)
/* 8874 */ lw     $v0, 0xB8($a0)
/* 8878 */ lwc1   $f6, 0xC($a0)
/* 887C */ lw     $t9, GOT_arctan2f($gp)
/* 8880 */ lw     $t6, 0x2C($v0)
/* 8884 */ lwc1   $f4, 0x0($t6)
/* 8888 */ sub.s  $f8, $f4, $f6
/* 888C */ swc1   $f8, 0x24($sp)
/* 8890 */ lw     $t7, 0x2C($v0)
/* 8894 */ lwc1   $f16, 0x14($a0)
/* 8898 */ lwc1   $f12, 0x24($sp)
/* 889C */ lwc1   $f10, 0x8($t7)
/* 88A0 */ sw     $a0, 0x30($sp)
/* 88A4 */ neg.s  $f12, $f12
/* 88A8 */ sub.s  $f18, $f10, $f16
/* 88AC */ swc1   $f18, 0x28($sp)
/* 88B0 */ lwc1   $f14, 0x28($sp)
/* 88B4 */ jalr   $t9
/* 88B8 */ neg.s  $f14, $f14
/* 88BC */ lw     $gp, 0x18($sp)
/* 88C0 */ sll    $a1, $v0, 16
/* 88C4 */ sra    $t8, $a1, 16
/* 88C8 */ lw     $t9, GOT_page1($gp)
/* 88CC */ or     $a1, $t8, $zero
/* 88D0 */ lw     $a0, 0x30($sp)
/* 88D4 */ addiu  $t9, $t9, %lo(Tricky_turnToAngle)
/* 88D8 */ jalr   $t9
/* 88DC */ nop
/* 88E0 */ lw     $gp, 0x18($sp)
/* 88E4 */ lw     $ra, 0x1C($sp)
/* 88E8 */ addiu  $sp, $sp, 0x30
/* 88EC */ jr     $ra
/* 88F0 */ nop

# turns by at most 1000h per call
glabel Tricky_turnToAngle
/* 88F4 */ sw     $a1, 0x4($sp)
/* 88F8 */ sll    $t6, $a1, 16
/* 88FC */ sra    $a1, $t6, 16
/* 8900 */ lh     $v0, 0x0($a0)
/* 8904 */ andi   $t8, $a1, 0xFFFF
/* 8908 */ ori    $at, $zero, 0x8001
/* 890C */ subu   $a2, $v0, $t8
/* 8910 */ slt    $at, $a2, $at
/* 8914 */ bnez   $at, .L8928
/* 8918 */ or     $v1, $a2, $zero
/* 891C */ lui    $at, 0xFFFF
/* 8920 */ ori    $at, $at, 0x1
/* 8924 */ addu   $v1, $a2, $at
.L8928:
/* 8928 */ slti   $at, $v1, -0x8000
/* 892C */ beqz   $at, .L8938
/* 8930 */ ori    $at, $zero, 0xFFFF
/* 8934 */ addu   $v1, $v1, $at
.L8938:
/* 8938 */ sra    $a2, $v1, 8
/* 893C */ slti   $at, $a2, 0x11
/* 8940 */ bnel   $at, $zero, .L8958
/* 8944 */ slti   $at, $a2, -0x10
/* 8948 */ addiu  $t9, $v0, -0x1000
/* 894C */ jr     $ra
/* 8950 */ sh     $t9, 0x0($a0)
/* 8954 */ slti   $at, $a2, -0x10
.L8958:
/* 8958 */ beqz   $at, .L8968
/* 895C */ addiu  $t0, $v0, 0x1000
/* 8960 */ jr     $ra
/* 8964 */ sh     $t0, 0x0($a0)
.L8968:
/* 8968 */ sh     $a1, 0x0($a0)
/* 896C */ jr     $ra
/* 8970 */ nop

# moves the point on the curve on until it is far enough ahead
glabel Tricky_advanceCurve
/* 8974 */ lui    $gp, 0x0
/* 8978 */ ori    $gp, $gp, 0x0
/* 897C */ nop
/* 8980 */ addiu  $sp, $sp, -0x40
/* 8984 */ sw     $s2, 0x2C($sp)
/* 8988 */ mtc1   $a2, $f12
/* 898C */ or     $a2, $a0, $zero
/* 8990 */ or     $s2, $a1, $zero
/* 8994 */ sw     $ra, 0x3C($sp)
/* 8998 */ sw     $gp, 0x38($sp)
/* 899C */ sw     $s4, 0x34($sp)
/* 89A0 */ sw     $s3, 0x30($sp)
/* 89A4 */ sw     $s1, 0x28($sp)
/* 89A8 */ sw     $s0, 0x24($sp)
/* 89AC */ sdc1   $f22, 0x18($sp)
/* 89B0 */ sdc1   $f20, 0x10($sp)
/* 89B4 */ sw     $a0, 0x40($sp)
/* 89B8 */ lw     $at, GOT_D_8008C958($gp)
/* 89BC */ lw     $t9, GOT_vec3fDistanceSquaredXZ($gp)
/* 89C0 */ addiu  $s3, $s2, 0x68
/* 89C4 */ lwc1   $f4, 0x0($at)
/* 89C8 */ lui    $at, 0x3FC0
/* 89CC */ mtc1   $at, $f8
/* 89D0 */ mul.s  $f6, $f12, $f4
/* 89D4 */ addiu  $s4, $a2, 0xC
/* 89D8 */ or     $a1, $s4, $zero
/* 89DC */ or     $a0, $s3, $zero
/* 89E0 */ mul.s  $f0, $f6, $f8
/* 89E4 */ nop
/* 89E8 */ mul.s  $f22, $f0, $f0
/* 89EC */ jalr   $t9
/* 89F0 */ nop
/* 89F4 */ lw     $t6, 0x80($s2)
/* 89F8 */ lw     $gp, 0x38($sp)
/* 89FC */ or     $s0, $zero, $zero
/* 8A00 */ beqz   $t6, .L8A18
/* 8A04 */ addiu  $s1, $zero, 0x5
/* 8A08 */ lui    $at, 0xC000
/* 8A0C */ mtc1   $at, $f20
/* 8A10 */ b      .L8A24
/* 8A14 */ nop
.L8A18:
/* 8A18 */ lui    $at, 0x4000
/* 8A1C */ mtc1   $at, $f20
/* 8A20 */ nop
.L8A24:
/* 8A24 */ c.lt.s $f22, $f0
/* 8A28 */ nop
/* 8A2C */ bc1tl  .L8A70
/* 8A30 */ lw     $ra, 0x3C($sp)
/* 8A34 */ lw     $t9, GOT_curveMoveAdvance($gp)
/* 8A38 */ mfc1   $a1, $f20
/* 8A3C */ or     $a0, $s2, $zero
/* 8A40 */ jalr   $t9
/* 8A44 */ nop
/* 8A48 */ lw     $gp, 0x38($sp)
/* 8A4C */ or     $a0, $s3, $zero
/* 8A50 */ or     $a1, $s4, $zero
/* 8A54 */ lw     $t9, GOT_vec3fDistanceSquaredXZ($gp)
/* 8A58 */ jalr   $t9
/* 8A5C */ nop
/* 8A60 */ addiu  $s0, $s0, 0x1
/* 8A64 */ bne    $s0, $s1, .L8A24
/* 8A68 */ lw     $gp, 0x38($sp)
/* 8A6C */ lw     $ra, 0x3C($sp)
.L8A70:
/* 8A70 */ ldc1   $f20, 0x10($sp)
/* 8A74 */ ldc1   $f22, 0x18($sp)
/* 8A78 */ lw     $s0, 0x24($sp)
/* 8A7C */ lw     $s1, 0x28($sp)
/* 8A80 */ lw     $s2, 0x2C($sp)
/* 8A84 */ lw     $s3, 0x30($sp)
/* 8A88 */ lw     $s4, 0x34($sp)
/* 8A8C */ jr     $ra
/* 8A90 */ addiu  $sp, $sp, 0x40

# moves the point on the curve to the end of the piece
glabel Tricky_finishCurve
/* 8A94 */ lui    $gp, 0x0
/* 8A98 */ ori    $gp, $gp, 0x0
/* 8A9C */ nop
/* 8AA0 */ addiu  $sp, $sp, -0x28
/* 8AA4 */ sw     $s0, 0x1C($sp)
/* 8AA8 */ or     $s0, $a1, $zero
/* 8AAC */ sw     $ra, 0x24($sp)
/* 8AB0 */ sw     $gp, 0x20($sp)
/* 8AB4 */ sdc1   $f20, 0x10($sp)
/* 8AB8 */ sw     $a0, 0x28($sp)
/* 8ABC */ lw     $t6, 0x80($s0)
/* 8AC0 */ beql   $t6, $zero, .L8B10
/* 8AC4 */ lw     $t9, 0x10($s0)
/* 8AC8 */ lw     $t7, 0x10($s0)
/* 8ACC */ lui    $at, 0xC000
/* 8AD0 */ beql   $t7, $zero, .L8B4C
/* 8AD4 */ lw     $ra, 0x24($sp)
/* 8AD8 */ mtc1   $at, $f20
/* 8ADC */ nop
.L8AE0:
/* 8AE0 */ lw     $t9, GOT_curveMoveAdvance($gp)
/* 8AE4 */ mfc1   $a1, $f20
/* 8AE8 */ or     $a0, $s0, $zero
/* 8AEC */ jalr   $t9
/* 8AF0 */ nop
/* 8AF4 */ lw     $t8, 0x10($s0)
/* 8AF8 */ lw     $gp, 0x20($sp)
/* 8AFC */ bnez   $t8, .L8AE0
/* 8B00 */ nop
/* 8B04 */ b      .L8B4C
/* 8B08 */ lw     $ra, 0x24($sp)
/* 8B0C */ lw     $t9, 0x10($s0)
.L8B10:
/* 8B10 */ lui    $at, 0x4000
/* 8B14 */ bnel   $t9, $zero, .L8B4C
/* 8B18 */ lw     $ra, 0x24($sp)
/* 8B1C */ mtc1   $at, $f20
/* 8B20 */ nop
.L8B24:
/* 8B24 */ lw     $t9, GOT_curveMoveAdvance($gp)
/* 8B28 */ mfc1   $a1, $f20
/* 8B2C */ or     $a0, $s0, $zero
/* 8B30 */ jalr   $t9
/* 8B34 */ nop
/* 8B38 */ lw     $t0, 0x10($s0)
/* 8B3C */ lw     $gp, 0x20($sp)
/* 8B40 */ beqz   $t0, .L8B24
/* 8B44 */ nop
/* 8B48 */ lw     $ra, 0x24($sp)
.L8B4C:
/* 8B4C */ ldc1   $f20, 0x10($sp)
/* 8B50 */ lw     $s0, 0x1C($sp)
/* 8B54 */ jr     $ra
/* 8B58 */ addiu  $sp, $sp, 0x28

# stands and plays one of his sequences
glabel Tricky_playSequence
/* 8B5C */ lui    $gp, 0x0
/* 8B60 */ ori    $gp, $gp, 0x0
/* 8B64 */ nop
/* 8B68 */ addiu  $sp, $sp, -0x20
/* 8B6C */ sw     $ra, 0x1C($sp)
/* 8B70 */ sw     $gp, 0x18($sp)
/* 8B74 */ sw     $a1, 0x24($sp)
/* 8B78 */ or     $a3, $a0, $zero
/* 8B7C */ lw     $a1, 0xB8($a3)
/* 8B80 */ addiu  $at, $zero, -0x2
/* 8B84 */ or     $a0, $a3, $zero
/* 8B88 */ lw     $t6, 0x4C($a1)
/* 8B8C */ and    $t7, $t6, $at
/* 8B90 */ ori    $t9, $t7, 0x4000
/* 8B94 */ sw     $t7, 0x4C($a1)
/* 8B98 */ sw     $t9, 0x4C($a1)
/* 8B9C */ lw     $t9, GOT_page1($gp)
/* 8BA0 */ sw     $a3, 0x20($sp)
/* 8BA4 */ addiu  $t9, $t9, %lo(Tricky_stand)
/* 8BA8 */ jalr   $t9
/* 8BAC */ nop
/* 8BB0 */ lw     $gp, 0x18($sp)
/* 8BB4 */ lw     $a1, 0x20($sp)
/* 8BB8 */ lw     $a0, 0x24($sp)
/* 8BBC */ lw     $t0, GOT_gDLL_animseq($gp)
/* 8BC0 */ addiu  $a2, $zero, -0x1
/* 8BC4 */ lw     $t0, 0x0($t0)
/* 8BC8 */ lw     $t1, 0x0($t0)
/* 8BCC */ lw     $t9, 0x48($t1)  # gDLL_animseq[17]
/* 8BD0 */ jalr   $t9
/* 8BD4 */ nop
/* 8BD8 */ lw     $gp, 0x18($sp)
/* 8BDC */ lw     $ra, 0x1C($sp)
/* 8BE0 */ addiu  $sp, $sp, 0x20
/* 8BE4 */ jr     $ra
/* 8BE8 */ nop

# falling, hits, collision; walks through an object that blocks him for 20 frames
glabel Tricky_updateCollision
/* 8BEC */ lui    $gp, 0x0
/* 8BF0 */ ori    $gp, $gp, 0x0
/* 8BF4 */ nop
/* 8BF8 */ addiu  $sp, $sp, -0x40
/* 8BFC */ sw     $s1, 0x24($sp)
/* 8C00 */ or     $s1, $a0, $zero
/* 8C04 */ sw     $ra, 0x2C($sp)
/* 8C08 */ sw     $gp, 0x28($sp)
/* 8C0C */ sw     $s0, 0x20($sp)
/* 8C10 */ lw     $t9, GOT_trackFindBlock($gp)
/* 8C14 */ lw     $s0, 0xB8($s1)
/* 8C18 */ lwc1   $f12, 0xC($s1)
/* 8C1C */ lwc1   $f14, 0x10($s1)
/* 8C20 */ jalr   $t9
/* 8C24 */ lw     $a2, 0x14($s1)
/* 8C28 */ addiu  $at, $zero, -0x1
/* 8C2C */ bne    $v0, $at, .L8C4C
/* 8C30 */ lw     $gp, 0x28($sp)
/* 8C34 */ lw     $v0, 0x28($s0)
/* 8C38 */ sb     $zero, 0x323($s0)
/* 8C3C */ beql   $v0, $zero, .L8C50
/* 8C40 */ lw     $t6, 0x4C($s0)
/* 8C44 */ lwc1   $f4, 0x10($v0)
/* 8C48 */ swc1   $f4, 0x10($s1)
.L8C4C:
/* 8C4C */ lw     $t6, 0x4C($s0)
.L8C50:
/* 8C50 */ or     $a0, $s1, $zero
/* 8C54 */ addiu  $t8, $sp, 0x38
/* 8C58 */ andi   $t7, $t6, 0x2000
/* 8C5C */ beql   $t7, $zero, .L8C9C
/* 8C60 */ lb     $t9, 0x323($s0)
/* 8C64 */ lw     $t9, GOT_hitTrackHeightNearest($gp)
/* 8C68 */ lw     $a1, 0xC($s1)
/* 8C6C */ lw     $a2, 0x10($s1)
/* 8C70 */ lw     $a3, 0x14($s1)
/* 8C74 */ sw     $zero, 0x14($sp)
/* 8C78 */ jalr   $t9
/* 8C7C */ sw     $t8, 0x10($sp)
/* 8C80 */ lwc1   $f6, 0x10($s1)
/* 8C84 */ lwc1   $f8, 0x38($sp)
/* 8C88 */ lw     $gp, 0x28($sp)
/* 8C8C */ sub.s  $f10, $f6, $f8
/* 8C90 */ swc1   $f10, 0x10($s1)
/* 8C94 */ sb     $zero, 0x323($s0)
/* 8C98 */ lb     $t9, 0x323($s0)
.L8C9C:
/* 8C9C */ or     $v1, $zero, $zero
/* 8CA0 */ beql   $t9, $zero, .L8CEC
/* 8CA4 */ mtc1   $zero, $f8
/* 8CA8 */ lw     $at, GOT_ro($gp)
/* 8CAC */ lwc1   $f6, 0x28($s1)
/* 8CB0 */ lwc1   $f16, %lo(ro_B44)($at)
/* 8CB4 */ lw     $at, GOT_D_8008C958($gp)
/* 8CB8 */ lwc1   $f18, 0x0($at)
/* 8CBC */ lw     $at, GOT_D_8008C958($gp)
/* 8CC0 */ mul.s  $f4, $f16, $f18
/* 8CC4 */ add.s  $f8, $f6, $f4
/* 8CC8 */ lwc1   $f6, 0x10($s1)
/* 8CCC */ swc1   $f8, 0x28($s1)
/* 8CD0 */ lwc1   $f10, 0x28($s1)
/* 8CD4 */ lwc1   $f16, 0x0($at)
/* 8CD8 */ mul.s  $f18, $f10, $f16
/* 8CDC */ add.s  $f4, $f6, $f18
/* 8CE0 */ b      .L8CF4
/* 8CE4 */ swc1   $f4, 0x10($s1)
/* 8CE8 */ mtc1   $zero, $f8
.L8CEC:
/* 8CEC */ nop
/* 8CF0 */ swc1   $f8, 0x28($s1)
.L8CF4:
/* 8CF4 */ lw     $v0, 0x54($s1)
/* 8CF8 */ lui    $at, 0x4220
/* 8CFC */ lh     $t0, 0x58($v0)
/* 8D00 */ andi   $t1, $t0, 0x8
/* 8D04 */ beqz   $t1, .L8D14
/* 8D08 */ nop
/* 8D0C */ b      .L8D14
/* 8D10 */ lw     $v1, 0x0($v0)
.L8D14:
/* 8D14 */ lw     $t2, 0x4C($s0)
/* 8D18 */ andi   $t3, $t2, 0x8
/* 8D1C */ beql   $t3, $zero, .L8D8C
/* 8D20 */ lw     $v0, 0x32C($s0)
/* 8D24 */ mtc1   $at, $f2
/* 8D28 */ lw     $at, GOT_D_8008C958($gp)
/* 8D2C */ lwc1   $f10, 0x330($s0)
/* 8D30 */ lwc1   $f16, 0x0($at)
/* 8D34 */ add.s  $f6, $f10, $f16
/* 8D38 */ swc1   $f6, 0x330($s0)
/* 8D3C */ lwc1   $f0, 0x330($s0)
/* 8D40 */ c.le.s $f2, $f0
/* 8D44 */ nop
/* 8D48 */ bc1fl  .L8E0C
/* 8D4C */ sw     $v1, 0x32C($s0)
/* 8D50 */ sub.s  $f18, $f0, $f2
/* 8D54 */ or     $a0, $s1, $zero
/* 8D58 */ swc1   $f18, 0x330($s0)
/* 8D5C */ lw     $t9, GOT_objHitsOn($gp)
/* 8D60 */ sw     $v1, 0x34($sp)
/* 8D64 */ jalr   $t9
/* 8D68 */ nop
/* 8D6C */ lw     $t4, 0x4C($s0)
/* 8D70 */ addiu  $at, $zero, -0x9
/* 8D74 */ lw     $gp, 0x28($sp)
/* 8D78 */ lw     $v1, 0x34($sp)
/* 8D7C */ and    $t5, $t4, $at
/* 8D80 */ b      .L8E08
/* 8D84 */ sw     $t5, 0x4C($s0)
/* 8D88 */ lw     $v0, 0x32C($s0)
.L8D8C:
/* 8D8C */ beql   $v0, $zero, .L8E00
/* 8D90 */ mtc1   $zero, $f6
/* 8D94 */ bne    $v1, $v0, .L8DFC
/* 8D98 */ lui    $at, 0x41A0
/* 8D9C */ mtc1   $at, $f2
/* 8DA0 */ lw     $at, GOT_D_8008C958($gp)
/* 8DA4 */ lwc1   $f4, 0x330($s0)
/* 8DA8 */ lwc1   $f8, 0x0($at)
/* 8DAC */ add.s  $f10, $f4, $f8
/* 8DB0 */ swc1   $f10, 0x330($s0)
/* 8DB4 */ lwc1   $f0, 0x330($s0)
/* 8DB8 */ c.le.s $f2, $f0
/* 8DBC */ nop
/* 8DC0 */ bc1fl  .L8E0C
/* 8DC4 */ sw     $v1, 0x32C($s0)
/* 8DC8 */ sub.s  $f16, $f0, $f2
/* 8DCC */ lw     $t6, 0x4C($s0)
/* 8DD0 */ or     $a0, $s1, $zero
/* 8DD4 */ ori    $t7, $t6, 0x8
/* 8DD8 */ swc1   $f16, 0x330($s0)
/* 8DDC */ sw     $t7, 0x4C($s0)
/* 8DE0 */ lw     $t9, GOT_func_800267A4($gp)
/* 8DE4 */ sw     $v1, 0x34($sp)
/* 8DE8 */ jalr   $t9
/* 8DEC */ nop
/* 8DF0 */ lw     $gp, 0x28($sp)
/* 8DF4 */ b      .L8E08
/* 8DF8 */ lw     $v1, 0x34($sp)
.L8DFC:
/* 8DFC */ mtc1   $zero, $f6
.L8E00:
/* 8E00 */ nop
/* 8E04 */ swc1   $f6, 0x330($s0)
.L8E08:
/* 8E08 */ sw     $v1, 0x32C($s0)
.L8E0C:
/* 8E0C */ lw     $t9, GOT_objGetHit($gp)
/* 8E10 */ or     $a0, $s1, $zero
/* 8E14 */ addiu  $a1, $s0, 0x338
/* 8E18 */ or     $a2, $zero, $zero
/* 8E1C */ jalr   $t9
/* 8E20 */ or     $a3, $zero, $zero
/* 8E24 */ lw     $gp, 0x28($sp)
/* 8E28 */ sw     $v0, 0x334($s0)
/* 8E2C */ addiu  $a1, $s0, 0xCC
/* 8E30 */ lw     $t8, GOT_gDLL_objcollide($gp)
/* 8E34 */ sw     $a1, 0x30($sp)
/* 8E38 */ lw     $a2, GOT_D_8008C958($gp)
/* 8E3C */ lw     $t8, 0x0($t8)
/* 8E40 */ or     $a0, $s1, $zero
/* 8E44 */ lw     $a2, 0x0($a2)
/* 8E48 */ lw     $t9, 0x0($t8)
/* 8E4C */ lw     $t9, 0x10($t9)  # gDLL_objcollide[3]
/* 8E50 */ jalr   $t9
/* 8E54 */ nop
/* 8E58 */ lw     $gp, 0x28($sp)
/* 8E5C */ or     $a0, $s1, $zero
/* 8E60 */ lw     $a1, 0x30($sp)
/* 8E64 */ lw     $t0, GOT_gDLL_objcollide($gp)
/* 8E68 */ lw     $t0, 0x0($t0)
/* 8E6C */ lw     $t1, 0x0($t0)
/* 8E70 */ lw     $t9, 0x14($t1)  # gDLL_objcollide[4]
/* 8E74 */ jalr   $t9
/* 8E78 */ nop
/* 8E7C */ lw     $gp, 0x28($sp)
/* 8E80 */ or     $a0, $s1, $zero
/* 8E84 */ lw     $a1, 0x30($sp)
/* 8E88 */ lw     $t2, GOT_gDLL_objcollide($gp)
/* 8E8C */ lw     $a2, GOT_D_8008C958($gp)
/* 8E90 */ lw     $t2, 0x0($t2)
/* 8E94 */ lw     $a2, 0x0($a2)
/* 8E98 */ lw     $t3, 0x0($t2)
/* 8E9C */ lw     $t9, 0x18($t3)  # gDLL_objcollide[5]
/* 8EA0 */ jalr   $t9
/* 8EA4 */ nop
/* 8EA8 */ lh     $t4, 0x260($s0)
/* 8EAC */ lw     $gp, 0x28($sp)
/* 8EB0 */ sh     $t4, 0x2($s1)
/* 8EB4 */ lh     $t5, 0x262($s0)
/* 8EB8 */ sh     $t5, 0x4($s1)
/* 8EBC */ lw     $ra, 0x2C($sp)
/* 8EC0 */ lw     $s0, 0x20($sp)
/* 8EC4 */ lw     $s1, 0x24($sp)
/* 8EC8 */ jr     $ra
/* 8ECC */ addiu  $sp, $sp, 0x40

# speed plus 0.02 per frame up to a limit
glabel Tricky_speedUp
/* 8ED0 */ lui    $gp, 0x0
/* 8ED4 */ ori    $gp, $gp, 0x0
/* 8ED8 */ nop
/* 8EDC */ lw     $at, GOT_ro($gp)
/* 8EE0 */ lwc1   $f4, %lo(ro_B48)($at)
/* 8EE4 */ lw     $at, GOT_D_8008C958($gp)
/* 8EE8 */ lwc1   $f6, 0x0($at)
/* 8EEC */ mul.s  $f8, $f4, $f6
/* 8EF0 */ add.s  $f10, $f8, $f12
/* 8EF4 */ swc1   $f10, 0x0($a2)
/* 8EF8 */ lwc1   $f16, 0x0($a2)
/* 8EFC */ c.lt.s $f14, $f16
/* 8F00 */ nop
/* 8F04 */ bc1f   .L8F10
/* 8F08 */ nop
/* 8F0C */ swc1   $f14, 0x0($a2)
.L8F10:
/* 8F10 */ jr     $ra
/* 8F14 */ nop

# target: the object of group 33h nearest to the hero
glabel Tricky_takeCommandTarget
/* 8F18 */ lui    $gp, 0x0
/* 8F1C */ ori    $gp, $gp, 0x0
/* 8F20 */ nop
/* 8F24 */ addiu  $sp, $sp, -0x20
/* 8F28 */ sw     $ra, 0x1C($sp)
/* 8F2C */ sw     $gp, 0x18($sp)
/* 8F30 */ sw     $a0, 0x20($sp)
/* 8F34 */ lw     $t9, GOT_objFindNearestInGroup($gp)
/* 8F38 */ lw     $t6, 0x20($sp)
/* 8F3C */ addiu  $a0, $zero, 0x33
/* 8F40 */ or     $a2, $zero, $zero
/* 8F44 */ jalr   $t9
/* 8F48 */ lw     $a1, 0x8($t6)
/* 8F4C */ lw     $gp, 0x18($sp)
/* 8F50 */ lw     $a0, 0x20($sp)
/* 8F54 */ addiu  $a1, $v0, 0x18
/* 8F58 */ lw     $t9, GOT_page1($gp)
/* 8F5C */ sw     $v0, 0x28($a0)
/* 8F60 */ addiu  $t9, $t9, %lo(Tricky_setTargetPlace)
/* 8F64 */ jalr   $t9
/* 8F68 */ nop
/* 8F6C */ lw     $t7, 0x20($sp)
/* 8F70 */ lw     $gp, 0x18($sp)
/* 8F74 */ sb     $zero, 0x1A($t7)
/* 8F78 */ lw     $ra, 0x1C($sp)
/* 8F7C */ jr     $ra
/* 8F80 */ addiu  $sp, $sp, 0x20

# direction from an object to a point on the ground plane
glabel Tricky_getDirection
/* 8F84 */ lui    $gp, 0x0
/* 8F88 */ ori    $gp, $gp, 0x0
/* 8F8C */ nop
/* 8F90 */ addiu  $sp, $sp, -0x20
/* 8F94 */ sw     $ra, 0x1C($sp)
/* 8F98 */ sw     $gp, 0x18($sp)
/* 8F9C */ lwc1   $f4, 0x0($a1)
/* 8FA0 */ lwc1   $f6, 0xC($a0)
/* 8FA4 */ sub.s  $f8, $f4, $f6
/* 8FA8 */ swc1   $f8, 0x0($a2)
/* 8FAC */ lwc1   $f16, 0x14($a0)
/* 8FB0 */ lwc1   $f10, 0x8($a1)
/* 8FB4 */ lwc1   $f2, 0x0($a2)
/* 8FB8 */ sub.s  $f18, $f10, $f16
/* 8FBC */ swc1   $f18, 0x4($a2)
/* 8FC0 */ lwc1   $f0, 0x4($a2)
/* 8FC4 */ lw     $t9, GOT_sqrtf($gp)
/* 8FC8 */ sw     $a2, 0x28($sp)
/* 8FCC */ mul.s  $f4, $f0, $f0
/* 8FD0 */ nop
/* 8FD4 */ mul.s  $f6, $f2, $f2
/* 8FD8 */ jalr   $t9
/* 8FDC */ add.s  $f12, $f4, $f6
/* 8FE0 */ mtc1   $zero, $f8
/* 8FE4 */ lw     $gp, 0x18($sp)
/* 8FE8 */ lw     $a2, 0x28($sp)
/* 8FEC */ c.eq.s $f0, $f8
/* 8FF0 */ nop
/* 8FF4 */ bc1tl  .L9018
/* 8FF8 */ lw     $ra, 0x1C($sp)
/* 8FFC */ lwc1   $f10, 0x0($a2)
/* 9000 */ lwc1   $f18, 0x4($a2)
/* 9004 */ div.s  $f16, $f10, $f0
/* 9008 */ div.s  $f4, $f18, $f0
/* 900C */ swc1   $f16, 0x0($a2)
/* 9010 */ swc1   $f4, 0x4($a2)
/* 9014 */ lw     $ra, 0x1C($sp)
.L9018:
/* 9018 */ addiu  $sp, $sp, 0x20
/* 901C */ jr     $ra
/* 9020 */ nop

# sets the place to go to
glabel Tricky_setTargetPlace
/* 9024 */ lw     $t6, 0x2C($a0)
/* 9028 */ addiu  $at, $zero, -0x401
/* 902C */ beq    $a1, $t6, .L9048
/* 9030 */ nop
/* 9034 */ lw     $t7, 0x4C($a0)
/* 9038 */ sw     $a1, 0x2C($a0)
/* 903C */ sh     $zero, 0xA6($a0)
/* 9040 */ and    $t8, $t7, $at
/* 9044 */ sw     $t8, 0x4C($a0)
.L9048:
/* 9048 */ jr     $ra
/* 904C */ nop

# loads a modgfx DLL, creates three flameblast objects and an FXEmit
glabel Tricky_startFlame
/* 9050 */ lui    $gp, 0x0
/* 9054 */ ori    $gp, $gp, 0x0
/* 9058 */ nop
/* 905C */ addiu  $sp, $sp, -0x40
/* 9060 */ sw     $s6, 0x34($sp)
/* 9064 */ sw     $s1, 0x20($sp)
/* 9068 */ or     $s1, $a0, $zero
/* 906C */ or     $s6, $a1, $zero
/* 9070 */ sw     $ra, 0x3C($sp)
/* 9074 */ sw     $gp, 0x38($sp)
/* 9078 */ sw     $s5, 0x30($sp)
/* 907C */ sw     $s4, 0x2C($sp)
/* 9080 */ sw     $s3, 0x28($sp)
/* 9084 */ sw     $s2, 0x24($sp)
/* 9088 */ sw     $s0, 0x1C($sp)
/* 908C */ lw     $t6, 0x4C($s6)
/* 9090 */ addiu  $a0, $zero, 0x104A
/* 9094 */ addiu  $a1, $zero, 0x1
/* 9098 */ ori    $t7, $t6, 0x800
/* 909C */ sw     $t7, 0x4C($s6)
/* 90A0 */ lw     $t9, GOT_dllLoad($gp)
/* 90A4 */ jalr   $t9
/* 90A8 */ nop
/* 90AC */ lw     $gp, 0x38($sp)
/* 90B0 */ sw     $v0, 0x0($s6)
/* 90B4 */ or     $s0, $zero, $zero
/* 90B8 */ or     $s2, $s6, $zero
/* 90BC */ addiu  $s5, $zero, 0x2
/* 90C0 */ addiu  $s4, $zero, 0x1
/* 90C4 */ addiu  $s3, $zero, 0x1E
.L90C8:
/* 90C8 */ lw     $t9, GOT_objNewPlacement($gp)
/* 90CC */ addiu  $a0, $zero, 0x24
/* 90D0 */ addiu  $a1, $zero, 0x4F0
/* 90D4 */ jalr   $t9
/* 90D8 */ nop
/* 90DC */ lwc1   $f4, 0xC($s1)
/* 90E0 */ lw     $gp, 0x38($sp)
/* 90E4 */ or     $a0, $v0, $zero
/* 90E8 */ swc1   $f4, 0x8($v0)
/* 90EC */ lwc1   $f6, 0x10($s1)
/* 90F0 */ addiu  $a1, $zero, 0x5
/* 90F4 */ addiu  $a3, $zero, -0x1
/* 90F8 */ swc1   $f6, 0xC($v0)
/* 90FC */ lwc1   $f8, 0x14($s1)
/* 9100 */ sb     $s5, 0x4($v0)
/* 9104 */ sb     $s4, 0x5($v0)
/* 9108 */ sh     $s0, 0x1A($v0)
/* 910C */ swc1   $f8, 0x10($v0)
/* 9110 */ lw     $t9, GOT_objCreate($gp)
/* 9114 */ lw     $t8, 0x30($s1)
/* 9118 */ lb     $a2, 0xAC($s1)
/* 911C */ jalr   $t9
/* 9120 */ sw     $t8, 0x10($sp)
/* 9124 */ addiu  $s0, $s0, 0xA
/* 9128 */ lw     $gp, 0x38($sp)
/* 912C */ addiu  $s2, $s2, 0x4
/* 9130 */ bne    $s0, $s3, .L90C8
/* 9134 */ sw     $v0, 0x5E0($s2)
/* 9138 */ lw     $t9, GOT_objNewPlacement($gp)
/* 913C */ addiu  $a0, $zero, 0x2C
/* 9140 */ addiu  $a1, $zero, 0xD4
/* 9144 */ jalr   $t9
/* 9148 */ nop
/* 914C */ lw     $gp, 0x38($sp)
/* 9150 */ sb     $s5, 0x4($v0)
/* 9154 */ sb     $s4, 0x5($v0)
/* 9158 */ lwc1   $f10, 0xC($s1)
/* 915C */ addiu  $a3, $zero, -0x1
/* 9160 */ addiu  $t9, $zero, 0x1
/* 9164 */ swc1   $f10, 0x8($v0)
/* 9168 */ lwc1   $f16, 0x10($s1)
/* 916C */ addiu  $t0, $zero, 0x4A
/* 9170 */ addiu  $t1, $zero, -0x1E
/* 9174 */ swc1   $f16, 0xC($v0)
/* 9178 */ lwc1   $f18, 0x14($s1)
/* 917C */ sh     $a3, 0x1E($v0)
/* 9180 */ sh     $a3, 0x20($v0)
/* 9184 */ sb     $zero, 0x24($v0)
/* 9188 */ sb     $s4, 0x28($v0)
/* 918C */ sb     $zero, 0x23($v0)
/* 9190 */ sb     $zero, 0x22($v0)
/* 9194 */ sb     $zero, 0x25($v0)
/* 9198 */ sb     $zero, 0x26($v0)
/* 919C */ sb     $zero, 0x27($v0)
/* 91A0 */ sb     $zero, 0x18($v0)
/* 91A4 */ sb     $t9, 0x19($v0)
/* 91A8 */ sh     $t0, 0x1A($v0)
/* 91AC */ sh     $t1, 0x1C($v0)
/* 91B0 */ swc1   $f18, 0x10($v0)
/* 91B4 */ lw     $t9, GOT_objCreate($gp)
/* 91B8 */ lw     $t2, 0x30($s1)
/* 91BC */ lb     $a2, 0xAC($s1)
/* 91C0 */ or     $a0, $v0, $zero
/* 91C4 */ addiu  $a1, $zero, 0x5
/* 91C8 */ jalr   $t9
/* 91CC */ sw     $t2, 0x10($sp)
/* 91D0 */ lw     $gp, 0x38($sp)
/* 91D4 */ sw     $v0, 0x5F0($s6)
/* 91D8 */ lw     $ra, 0x3C($sp)
/* 91DC */ lw     $s0, 0x1C($sp)
/* 91E0 */ lw     $s1, 0x20($sp)
/* 91E4 */ lw     $s2, 0x24($sp)
/* 91E8 */ lw     $s3, 0x28($sp)
/* 91EC */ lw     $s4, 0x2C($sp)
/* 91F0 */ lw     $s5, 0x30($sp)
/* 91F4 */ lw     $s6, 0x34($sp)
/* 91F8 */ jr     $ra
/* 91FC */ addiu  $sp, $sp, 0x40

# flame particles at the mouth; at the end voice and 20 particles 533
glabel Tricky_drawFlame
/* 9200 */ lui    $gp, 0x0
/* 9204 */ ori    $gp, $gp, 0x0
/* 9208 */ nop
/* 920C */ addiu  $sp, $sp, -0x58
/* 9210 */ sw     $s4, 0x2C($sp)
/* 9214 */ sw     $s1, 0x20($sp)
/* 9218 */ or     $s1, $a0, $zero
/* 921C */ or     $s4, $a1, $zero
/* 9220 */ sw     $ra, 0x34($sp)
/* 9224 */ sw     $gp, 0x30($sp)
/* 9228 */ sw     $s3, 0x28($sp)
/* 922C */ sw     $s2, 0x24($sp)
/* 9230 */ sw     $s0, 0x1C($sp)
/* 9234 */ lw     $t6, 0x4C($s4)
/* 9238 */ andi   $t7, $t6, 0x1800
/* 923C */ beql   $t7, $zero, .L93F0
/* 9240 */ lw     $ra, 0x34($sp)
/* 9244 */ lwc1   $f4, 0x3B4($s4)
/* 9248 */ lwc1   $f6, 0xC($s1)
/* 924C */ lui    $at, 0x3F80
/* 9250 */ or     $a0, $s1, $zero
/* 9254 */ sub.s  $f8, $f4, $f6
/* 9258 */ swc1   $f8, 0x4C($sp)
/* 925C */ lwc1   $f16, 0x10($s1)
/* 9260 */ lwc1   $f10, 0x3B8($s4)
/* 9264 */ sub.s  $f18, $f10, $f16
/* 9268 */ mtc1   $at, $f10
/* 926C */ swc1   $f18, 0x50($sp)
/* 9270 */ lwc1   $f6, 0x14($s1)
/* 9274 */ lwc1   $f4, 0x3BC($s4)
/* 9278 */ swc1   $f10, 0x48($sp)
/* 927C */ sub.s  $f8, $f4, $f6
/* 9280 */ swc1   $f8, 0x54($sp)
/* 9284 */ lh     $t8, 0x0($s1)
/* 9288 */ sh     $t8, 0x40($sp)
/* 928C */ lh     $t9, 0x2($s1)
/* 9290 */ sh     $t9, 0x42($sp)
/* 9294 */ lh     $t0, 0x4($s1)
/* 9298 */ sh     $t0, 0x44($sp)
/* 929C */ lw     $t1, 0x4C($s4)
/* 92A0 */ andi   $t2, $t1, 0x800
/* 92A4 */ beqz   $t2, .L9364
/* 92A8 */ nop
/* 92AC */ lwc1   $f16, 0x3B4($s4)
/* 92B0 */ lw     $t3, 0x5F0($s4)
/* 92B4 */ lw     $s3, GOT_gDLL_partfx($gp)
/* 92B8 */ addiu  $t2, $zero, -0x1
/* 92BC */ swc1   $f16, 0xC($t3)
/* 92C0 */ lw     $t4, 0x5F0($s4)
/* 92C4 */ lwc1   $f18, 0x3B8($s4)
/* 92C8 */ addiu  $s2, $sp, 0x40
/* 92CC */ or     $a2, $s2, $zero
/* 92D0 */ swc1   $f18, 0x10($t4)
/* 92D4 */ lw     $t5, 0x5F0($s4)
/* 92D8 */ lwc1   $f4, 0x3BC($s4)
/* 92DC */ or     $a0, $s1, $zero
/* 92E0 */ addiu  $a1, $zero, 0x535
/* 92E4 */ swc1   $f4, 0x14($t5)
/* 92E8 */ lw     $t7, 0x5F0($s4)
/* 92EC */ lh     $t6, 0x4($s1)
/* 92F0 */ addiu  $a3, $zero, 0x2
/* 92F4 */ sh     $t6, 0x4($t7)
/* 92F8 */ lw     $t9, 0x5F0($s4)
/* 92FC */ lh     $t8, 0x2($s1)
/* 9300 */ sh     $t8, 0x2($t9)
/* 9304 */ lw     $t1, 0x5F0($s4)
/* 9308 */ lh     $t0, 0x0($s1)
/* 930C */ sh     $t0, 0x0($t1)
/* 9310 */ lw     $t3, 0x0($s3)
/* 9314 */ sw     $zero, 0x14($sp)
/* 9318 */ sw     $t2, 0x10($sp)
/* 931C */ lw     $t4, 0x0($t3)
/* 9320 */ lw     $t9, 0x8($t4)  # gDLL_partfx[1]
/* 9324 */ jalr   $t9
/* 9328 */ nop
/* 932C */ lw     $t6, 0x0($s3)
/* 9330 */ addiu  $t5, $zero, -0x1
/* 9334 */ sw     $t5, 0x10($sp)
/* 9338 */ sw     $zero, 0x14($sp)
/* 933C */ lw     $t7, 0x0($t6)
/* 9340 */ lw     $gp, 0x30($sp)
/* 9344 */ or     $a0, $s1, $zero
/* 9348 */ lw     $t9, 0x8($t7)  # gDLL_partfx[1]
/* 934C */ addiu  $a1, $zero, 0x532
/* 9350 */ or     $a2, $s2, $zero
/* 9354 */ jalr   $t9
/* 9358 */ addiu  $a3, $zero, 0x2
/* 935C */ b      .L93EC
/* 9360 */ lw     $gp, 0x30($sp)
.L9364:
/* 9364 */ lw     $t9, GOT_page1($gp)
/* 9368 */ lw     $a2, GOT_data($gp)
/* 936C */ or     $a1, $s4, $zero
/* 9370 */ addiu  $t9, $t9, %lo(Tricky_playVoice)
/* 9374 */ jalr   $t9
/* 9378 */ addiu  $a2, $a2, %lo(data_C)
/* 937C */ addiu  $v0, $zero, 0x14
/* 9380 */ lw     $gp, 0x30($sp)
/* 9384 */ beqz   $v0, .L93DC
/* 9388 */ addiu  $s0, $zero, 0x13
/* 938C */ lw     $s3, GOT_gDLL_partfx($gp)
/* 9390 */ addiu  $s2, $sp, 0x40
.L9394:
/* 9394 */ lw     $t0, 0x0($s3)
/* 9398 */ addiu  $t8, $zero, -0x1
/* 939C */ sw     $t8, 0x10($sp)
/* 93A0 */ sw     $zero, 0x14($sp)
/* 93A4 */ lw     $t1, 0x0($t0)
/* 93A8 */ or     $a0, $s1, $zero
/* 93AC */ addiu  $a1, $zero, 0x533
/* 93B0 */ lw     $t9, 0x8($t1)  # gDLL_partfx[1]
/* 93B4 */ or     $a2, $s2, $zero
/* 93B8 */ addiu  $a3, $zero, 0x2
/* 93BC */ jalr   $t9
/* 93C0 */ nop
/* 93C4 */ or     $v0, $s0, $zero
/* 93C8 */ addiu  $s0, $s0, -0x1
/* 93CC */ andi   $t2, $s0, 0xFF
/* 93D0 */ or     $s0, $t2, $zero
/* 93D4 */ bnez   $v0, .L9394
/* 93D8 */ lw     $gp, 0x30($sp)
.L93DC:
/* 93DC */ lw     $t3, 0x4C($s4)
/* 93E0 */ addiu  $at, $zero, -0x1001
/* 93E4 */ and    $t4, $t3, $at
/* 93E8 */ sw     $t4, 0x4C($s4)
.L93EC:
/* 93EC */ lw     $ra, 0x34($sp)
.L93F0:
/* 93F0 */ lw     $s0, 0x1C($sp)
/* 93F4 */ lw     $s1, 0x20($sp)
/* 93F8 */ lw     $s2, 0x24($sp)
/* 93FC */ lw     $s3, 0x28($sp)
/* 9400 */ lw     $s4, 0x2C($sp)
/* 9404 */ jr     $ra
/* 9408 */ addiu  $sp, $sp, 0x58

# deletes the flame objects again
glabel Tricky_endFlame
/* 940C */ lui    $gp, 0x0
/* 9410 */ ori    $gp, $gp, 0x0
/* 9414 */ nop
/* 9418 */ addiu  $sp, $sp, -0x28
/* 941C */ sw     $s2, 0x1C($sp)
/* 9420 */ or     $s2, $a1, $zero
/* 9424 */ sw     $ra, 0x24($sp)
/* 9428 */ sw     $gp, 0x20($sp)
/* 942C */ sw     $s1, 0x18($sp)
/* 9430 */ sw     $s0, 0x14($sp)
/* 9434 */ sw     $a0, 0x28($sp)
/* 9438 */ lw     $t6, 0x4C($s2)
/* 943C */ addiu  $at, $zero, -0x801
/* 9440 */ lw     $a0, 0x0($s2)
/* 9444 */ and    $t7, $t6, $at
/* 9448 */ sw     $t7, 0x4C($s2)
/* 944C */ ori    $t9, $t7, 0x1000
/* 9450 */ sw     $t9, 0x4C($s2)
/* 9454 */ lw     $t9, GOT_dllFree($gp)
/* 9458 */ jalr   $t9
/* 945C */ nop
/* 9460 */ lw     $gp, 0x20($sp)
/* 9464 */ lw     $a0, 0x5F0($s2)
/* 9468 */ lw     $t9, GOT_objDelete($gp)
/* 946C */ jalr   $t9
/* 9470 */ nop
/* 9474 */ or     $s1, $s2, $zero
/* 9478 */ lw     $gp, 0x20($sp)
/* 947C */ addiu  $s2, $zero, 0xC
/* 9480 */ or     $s0, $zero, $zero
.L9484:
/* 9484 */ lw     $t9, GOT_objDelete($gp)
/* 9488 */ lw     $a0, 0x5E4($s1)
/* 948C */ jalr   $t9
/* 9490 */ nop
/* 9494 */ addiu  $s0, $s0, 0x4
/* 9498 */ lw     $gp, 0x20($sp)
/* 949C */ bne    $s0, $s2, .L9484
/* 94A0 */ addiu  $s1, $s1, 0x4
/* 94A4 */ lw     $ra, 0x24($sp)
/* 94A8 */ lw     $s0, 0x14($sp)
/* 94AC */ lw     $s1, 0x18($sp)
/* 94B0 */ lw     $s2, 0x1C($sp)
/* 94B4 */ jr     $ra
/* 94B8 */ addiu  $sp, $sp, 0x28

# nearest living enemy within a distance that is no command target itself
glabel Tricky_findEnemyNear
/* 94BC */ lui    $gp, 0x0
/* 94C0 */ ori    $gp, $gp, 0x0
/* 94C4 */ nop
/* 94C8 */ addiu  $sp, $sp, -0x58
/* 94CC */ sdc1   $f20, 0x10($sp)
/* 94D0 */ sw     $s4, 0x34($sp)
/* 94D4 */ mtc1   $a1, $f20
/* 94D8 */ or     $s4, $a0, $zero
/* 94DC */ sw     $ra, 0x3C($sp)
/* 94E0 */ sw     $gp, 0x38($sp)
/* 94E4 */ sw     $s3, 0x30($sp)
/* 94E8 */ sw     $s2, 0x2C($sp)
/* 94EC */ sw     $s1, 0x28($sp)
/* 94F0 */ sw     $s0, 0x24($sp)
/* 94F4 */ sdc1   $f22, 0x18($sp)
/* 94F8 */ lw     $t9, GOT_objGetGroup($gp)
/* 94FC */ or     $s3, $zero, $zero
/* 9500 */ addiu  $a0, $zero, 0x4
/* 9504 */ jalr   $t9
/* 9508 */ addiu  $a1, $sp, 0x48
/* 950C */ lw     $t6, 0x48($sp)
/* 9510 */ mul.s  $f20, $f20, $f20
/* 9514 */ lw     $gp, 0x38($sp)
/* 9518 */ blez   $t6, .L95B4
/* 951C */ or     $s1, $zero, $zero
/* 9520 */ mtc1   $zero, $f22
/* 9524 */ or     $s0, $v0, $zero
/* 9528 */ lw     $s2, GOT_gDLL_baddiecontrol($gp)
.L952C:
/* 952C */ lw     $t9, GOT_objIsInGroup($gp)
/* 9530 */ lw     $a0, 0x0($s0)
/* 9534 */ addiu  $a1, $zero, 0x33
/* 9538 */ jalr   $t9
/* 953C */ nop
/* 9540 */ bnez   $v0, .L959C
/* 9544 */ lw     $gp, 0x38($sp)
/* 9548 */ lw     $t7, 0x0($s2)
/* 954C */ lw     $a0, 0x0($s0)
/* 9550 */ lw     $t8, 0x0($t7)
/* 9554 */ lw     $t9, 0x60($t8)  # gDLL_baddiecontrol[23]
/* 9558 */ jalr   $t9
/* 955C */ nop
/* 9560 */ c.lt.s $f22, $f0
/* 9564 */ lw     $gp, 0x38($sp)
/* 9568 */ bc1fl  .L95A0
/* 956C */ lw     $t0, 0x48($sp)
/* 9570 */ lw     $t9, GOT_vec3fDistanceSquared($gp)
/* 9574 */ lw     $a1, 0x0($s0)
/* 9578 */ addiu  $a0, $s4, 0x18
/* 957C */ jalr   $t9
/* 9580 */ addiu  $a1, $a1, 0x18
/* 9584 */ c.lt.s $f0, $f20
/* 9588 */ lw     $gp, 0x38($sp)
/* 958C */ bc1fl  .L95A0
/* 9590 */ lw     $t0, 0x48($sp)
/* 9594 */ mov.s  $f20, $f0
/* 9598 */ lw     $s3, 0x0($s0)
.L959C:
/* 959C */ lw     $t0, 0x48($sp)
.L95A0:
/* 95A0 */ addiu  $s1, $s1, 0x1
/* 95A4 */ addiu  $s0, $s0, 0x4
/* 95A8 */ slt    $at, $s1, $t0
/* 95AC */ bnez   $at, .L952C
/* 95B0 */ nop
.L95B4:
/* 95B4 */ or     $v0, $s3, $zero
/* 95B8 */ lw     $ra, 0x3C($sp)
/* 95BC */ ldc1   $f20, 0x10($sp)
/* 95C0 */ ldc1   $f22, 0x18($sp)
/* 95C4 */ lw     $s0, 0x24($sp)
/* 95C8 */ lw     $s1, 0x28($sp)
/* 95CC */ lw     $s2, 0x2C($sp)
/* 95D0 */ lw     $s3, 0x30($sp)
/* 95D4 */ lw     $s4, 0x34($sp)
/* 95D8 */ jr     $ra
/* 95DC */ addiu  $sp, $sp, 0x58

# sound with movement of the jaw
glabel Tricky_playVoice
/* 95E0 */ lui    $gp, 0x0
/* 95E4 */ ori    $gp, $gp, 0x0
/* 95E8 */ nop
/* 95EC */ addiu  $sp, $sp, -0x28
/* 95F0 */ sw     $ra, 0x24($sp)
/* 95F4 */ sw     $gp, 0x20($sp)
/* 95F8 */ sw     $a1, 0x2C($sp)
/* 95FC */ sw     $a2, 0x30($sp)
/* 9600 */ lw     $t6, 0x30($sp)
/* 9604 */ addiu  $t7, $zero, 0x1
/* 9608 */ lw     $a1, 0x2C($sp)
/* 960C */ lh     $v0, 0x4($t6)
/* 9610 */ beqz   $v0, .L9640
/* 9614 */ nop
/* 9618 */ lw     $t9, GOT_objStartJawSound($gp)
/* 961C */ lw     $a1, 0x2C($sp)
/* 9620 */ lh     $a2, 0x0($t6)
/* 9624 */ lh     $a3, 0x2($t6)
/* 9628 */ sw     $t7, 0x14($sp)
/* 962C */ sw     $v0, 0x10($sp)
/* 9630 */ jalr   $t9
/* 9634 */ addiu  $a1, $a1, 0x360
/* 9638 */ b      .L9658
/* 963C */ lw     $gp, 0x20($sp)
.L9640:
/* 9640 */ lw     $t9, GOT_func_80034B54($gp)
/* 9644 */ addiu  $a1, $a1, 0x360
/* 9648 */ lw     $a2, 0x30($sp)
/* 964C */ jalr   $t9
/* 9650 */ addiu  $a3, $zero, 0x1
/* 9654 */ lw     $gp, 0x20($sp)
.L9658:
/* 9658 */ lw     $ra, 0x24($sp)
/* 965C */ addiu  $sp, $sp, 0x28
/* 9660 */ jr     $ra
/* 9664 */ nop

# is the water deeper than 5 units?
glabel Tricky_isSwimming
/* 9668 */ lui    $gp, 0x0
/* 966C */ ori    $gp, $gp, 0x0
/* 9670 */ nop
/* 9674 */ lwc1   $f0, 0x1B0($a0)
/* 9678 */ mtc1   $zero, $f4
/* 967C */ nop
/* 9680 */ c.eq.s $f4, $f0
/* 9684 */ nop
/* 9688 */ bc1f   .L9698
/* 968C */ nop
/* 9690 */ jr     $ra
/* 9694 */ or     $v0, $zero, $zero
.L9698:
/* 9698 */ lw     $at, GOT_ro($gp)
/* 969C */ lwc1   $f2, 0x1B4($a0)
/* 96A0 */ lwc1   $f6, %lo(ro_B4C)($at)
/* 96A4 */ lui    $at, 0x40A0
/* 96A8 */ c.eq.s $f6, $f2
/* 96AC */ nop
/* 96B0 */ bc1fl  .L96C4
/* 96B4 */ sub.s  $f10, $f0, $f2
/* 96B8 */ jr     $ra
/* 96BC */ addiu  $v0, $zero, 0x1
/* 96C0 */ sub.s  $f10, $f0, $f2
.L96C4:
/* 96C4 */ mtc1   $at, $f8
/* 96C8 */ or     $v0, $zero, $zero
/* 96CC */ c.lt.s $f8, $f10
/* 96D0 */ nop
/* 96D4 */ bc1f   .L96E4
/* 96D8 */ nop
/* 96DC */ jr     $ra
/* 96E0 */ addiu  $v0, $zero, 0x1
.L96E4:
/* 96E4 */ jr     $ra
/* 96E8 */ nop
/* 96EC */ nop

dll_rodata
ro_0:
    .asciz "%d %d %d %d\n"
    .balign 4
    .asciz "hits: %d %d %d %d %d %d %d %d"
    .balign 4
    .asciz "\nEnergy: %d, Skill %d\n"
    .balign 4
    .asciz "find command used on the wrong object\n"
    .balign 4
    .asciz "find command used on the wrong object\n"
    .balign 4
    .asciz "sideCommandEnable error, command number too high\n"
    .balign 4
    .asciz "sideFind 1\n"
    .balign 4
    .asciz "sideFind 2\n"
    .balign 4
    .asciz "Couldn't find a distract node\n"
    .balign 4
    .asciz "DISTRACT_SPOTFINDING (1)\n"
    .balign 4
    .asciz "DISTRACT_SPOTTOSPOT (1)\n"
    .balign 4
    .asciz "DISTRACT_SPOTDISTRACTING (1)\n"
    .balign 4
    .asciz "DISTRACT_SPOTRETURING (1)\n"
    .balign 4
    .asciz "DISTRACT_SPOTFINDING (2)\n"
    .balign 4
    .asciz "DISTRACT_SPOTDISTRACTING (2)\n"
    .balign 4
    .asciz "FLAME_NONE\n"
    .balign 4
    .asciz "FLAME_FINDING_OUT\n"
    .balign 4
    .asciz "FLAME_GOINGTOEDGE\n"
    .balign 4
    .asciz "FLAME_TOSTART\n"
    .balign 4
    .asciz "FLAME_OUT\n"
    .balign 4
    .asciz "FLAME_FINDING_IN\n"
    .balign 4
    .asciz "FLAME_IN\n"
    .balign 4
    .asciz "FLAME_TOEND\n"
    .balign 4
    .asciz "GUARD_INIT\n"
    .balign 4
    .asciz "GUARD_FINDING\n"
    .balign 4
    .asciz "GUARD_TOSPOT\n"
    .balign 4
    .asciz "GUARD_TOFRONT\n"
    .balign 4
    .asciz "GUARD_TOBADDIE\n"
    .balign 4
    .asciz "GUARD_FLAME\n"
    .balign 4
    .asciz "GUARD_DOWNTOGROWL\n"
    .balign 4
    .asciz "GUARD_GROWL\n"
    .balign 4
    .asciz "GUARD_UPFROMGROWL\n"
    .balign 4
    .asciz "error tricky should never stop when circling\n"
    .balign 4
    .asciz "BADDIEALERT_GOTO\n"
    .balign 4
    .asciz "BADDIEALERT_BARK %d %d\n"
    .balign 4
    .asciz "BADDIEALLERT_GOTOFLAME\n"
    .balign 4
    .asciz "BADDIEALLERT_FLAME\n"
    .balign 4
    .asciz "GROWLAT_GOTO\n"
    .balign 4
    .asciz "GROWLAT_GROWLING\n"
    .balign 4
    .asciz "GROWLAT_GOTOFLAME\n"
    .balign 4
    .asciz "GROWLAT_FLAME\n"
    .balign 4
    .asciz "tricky wg %d->%d target wg %d, dest wg %d\n"
    .balign 4
    .asciz "tricky last walk group is zero. Has he been loaded within a walk group? %f %f %f\n"
    .balign 4
    .asciz "target is within a walkGroup or its patch\n"
    .balign 4
    .asciz "target is not within a walkGroup or any patches\n"
    .balign 4
    .asciz "target is within patch group %d\n"
    .balign 4
    .asciz "Patch %d: Last xyz %f %f %f\n"
    .balign 4
    .asciz "Last Patch Point %f %f %f\n"
    .balign 4
    .asciz "tricky error, target patch %d, targetWalkGroup %d, trickyWalkGroup %d, tricky last walkGroup %d, tricky in patch %d\n"
    .balign 4
    .asciz "tricky error 2!!!!!\n"
    .balign 4
    .asciz "walk wait\n"
    .balign 4
    .asciz "walk free\n"
    .balign 4
    .asciz "walk start patch\n"
    .balign 4
    .asciz "walk patch exit\n"
    .balign 4
    .asciz "walk end patch\n"
    .balign 4
    .asciz "about to turn\n"
    .balign 4
    .asciz "large turn\n"
    .balign 4
    .asciz "large turn\n"
    .balign 4
    .asciz "standing\n"
    .balign 4
    .asciz "walk to node %d %d\n"
    .balign 4
    .asciz "walk types are %d %d %d\n"
    .balign 4
    .asciz "curve setup\n"
    .balign 4
    .asciz "walk nodes\n"
    .balign 4
    .asciz "No route exists in the forward direction\n"
    .balign 4
    .asciz "Reverse direction is quicker\n"
    .balign 4
    .asciz "Reversing direction\n"
    .balign 4
    .asciz "Jump run up\n"
    .balign 4
    .asciz "Jump prep\n"
    .balign 4
    .asciz "Jumping\n"
    .balign 4
    .asciz "Jump up run up\n"
    .balign 4
    .asciz "i before %d\n"
    .balign 4
    .asciz "i now %d\n"
    .balign 4
    .asciz "JUMPDOWN or JUMPUP\n"
    .balign 4
    .asciz "JUMPDOWN_RUNUP\n"
    .balign 4
    .asciz "TURNING\n"
    .balign 4
    .asciz "entered a non valid movementstate\n"
    .balign 4
    .asciz "tricky left a valid area, pushing him back...\n"
    .balign 4
    .word 0x00000000
ro_778:
    .word 0x40020100  # 2.03131f
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x40030102  # 2.04694f
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x40040506  # 2.06281f
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x40060507  # 2.09406f
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x40060302  # 2.09393f
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x40030607  # 2.04724f
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x40030701  # 2.0473f
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x40070501  # 2.10968f
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x40040001  # 2.0625f
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x40040105  # 2.06256f
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x40000402  # 2.00024f
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x40020406  # 2.0315f
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
ro_838:
    .word 0xC1400000  # -12f
    .word 0x41A00000  # 20f
    .word 0xC1A00000  # -20f
    .word 0x41400000  # 12f
    .word 0x41A00000  # 20f
    .word 0xC1A00000  # -20f
    .word 0xC1400000  # -12f
    .word 0x41A00000  # 20f
    .word 0x41A00000  # 20f
    .word 0x41400000  # 12f
    .word 0x41A00000  # 20f
    .word 0x41A00000  # 20f
ro_868:
    .word 0xC1400000  # -12f
    .word 0xC0E00000  # -7f
    .word 0xC1A00000  # -20f
    .word 0x41400000  # 12f
    .word 0xC0E00000  # -7f
    .word 0xC1A00000  # -20f
    .word 0xC1400000  # -12f
    .word 0xC0E00000  # -7f
    .word 0x41A00000  # 20f
    .word 0x41400000  # 12f
    .word 0xC0E00000  # -7f
    .word 0x41A00000  # 20f
ro_898:
    .asciz "Reached end of network, curve %d at (%f,%f)\n"
    .balign 4
    .asciz "in water\n"
    .balign 4
    .asciz "out of water\n"
    .balign 4
    .asciz "Vel %f\n"
    .balign 4
    .asciz "in water\n"
    .balign 4
    .asciz "out of water\n"
    .balign 4
    .asciz "in water\n"
    .balign 4
    .asciz "out of water\n"
    .balign 4
ro_924:
    .word 0x3FE66666  # 1.8f
ro_928:
    .word 0x3DCCCCCD  # 0.1f
ro_92C:
    .word 0x3DB851EC  # 0.09f
jtbl_930:
    .gpword .L65C
    .gpword .L684
    .gpword .L7C0
    .gpword .L850
    .gpword .L8AC
    .gpword .L990
ro_948:
    .word 0x7F7FFFFF  # 3.40282e+38f
ro_94C:
    .word 0x453B8000  # 3000f
ro_950:
    .word 0x3B83126F  # 0.004f
ro_954:
    .word 0x3F7D70A4  # 0.99f
ro_958:
    .word 0x461C4000  # 10000f
ro_95C:
    .word 0x3D072B02  # 0.033f
jtbl_960:
    .gpword .L2408
    .gpword .L24D0
    .gpword .L2538
    .gpword .L25FC
    .gpword .L2690
    .gpword .L27A4
    .gpword .L283C
    .gpword .L289C
ro_980:
    .word 0x3D072B02  # 0.033f
jtbl_984:
    .gpword .L2988
    .gpword .L29D4
    .gpword .L2A38
    .gpword .L2ABC
    .gpword .L2AD4
ro_998:
    .word 0x3F4CCCCD  # 0.8f
ro_99C:
    .word 0x3DCCCCCD  # 0.1f
ro_9A0:
    .word 0x3DCCCCCD  # 0.1f
ro_9A4:
    .word 0x38D1B717  # 0.0001f
ro_9A8:
    .word 0x3BA3D70A  # 0.005f
ro_9AC:
    .word 0x3F4CCCCD  # 0.8f
jtbl_9B0:
    .gpword .L36B8
    .gpword .L38FC
    .gpword .L3788
    .gpword .L37EC
    .gpword .L3850
    .gpword .L3980
    .gpword .L38A8
    .gpword .L39D4
ro_9D0:
    .word 0x3B83126F  # 0.004f
ro_9D4:
    .word 0x3B83126F  # 0.004f
jtbl_9D8:
    .gpword .L3CFC
    .gpword .L3DA0
    .gpword .L3DFC
    .gpword .L3E60
    .gpword .L3EB8
    .gpword .L3FF0
    .gpword .L40B4
    .gpword .L4190
    .gpword .L42C0
ro_9FC:
    .word 0x3BA3D70A  # 0.005f
ro_A00:
    .word 0x3C23D70A  # 0.01f
ro_A04:
    .word 0x3F733333  # 0.95f
ro_A08:
    .word 0x3F733333  # 0.95f
ro_A0C:
    .word 0x3BA3D70A  # 0.005f
ro_A10:
    .word 0x451C4000  # 2500f
ro_A14:
    .word 0xBC23D70A  # -0.01f
ro_A18:
    .word 0x3D4CCCCD  # 0.05f
jtbl_A1C:
    .gpword .L4470
    .gpword .L448C
    .gpword .L46DC
    .gpword .L4714
    .gpword .L473C
    .gpword .L4780
    .gpword .L4634
ro_A38:
    .word 0x3CF5C28F  # 0.03f
ro_A3C:
    .word 0x3BA3D70A  # 0.005f
ro_A40:
    .word 0x3CA3D70A  # 0.02f
ro_A44:
    .word 0x3F266666  # 0.65f
ro_A48:
    .word 0x3F733333  # 0.95f
ro_A4C:
    .word 0x3F733333  # 0.95f
ro_A50:
    .word 0x3CF5C28F  # 0.03f
ro_A54:
    .word 0x45AFC800  # 5625f
ro_A58:
    .word 0x3BA3D70A  # 0.005f
ro_A5C:
    .word 0x3F733333  # 0.95f
ro_A60:
    .word 0x3BA3D70A  # 0.005f
ro_A64:
    .word 0x3F733333  # 0.95f
ro_A68:
    .word 0xBCF5C28F  # -0.03f
ro_A6C:
    .word 0x420375C3  # 32.865f
ro_A70:
    .word 0x3C5D2F1B  # 0.0135f
ro_A74:
    .word 0x3C1FBE77  # 0.00975f
ro_A78:
    .word 0x420474BC  # 33.114f
ro_A7C:
    .word 0x3C4CCCCD  # 0.0125f
ro_A80:
    .word 0xBCF5C28F  # -0.03f
jtbl_A84:
    .gpword .L5D00
    .gpword .L5D60
    .gpword .L5DA0
    .gpword .L5E28
    .gpword .L5DE8
    .gpword .L62F0
    .gpword .L6104
    .gpword .L6398
    .gpword .L6858
    .gpword .L694C
    .gpword .L6BAC
    .gpword .L6DEC
    .gpword .L6EE0
    .gpword .L6F68
    .gpword .L6EE0
    .gpword .L705C
ro_AC4:
    .word 0xBCF5C28F  # -0.03f
ro_AC8:
    .word 0x46BF5400  # 24490f
ro_ACC:
    .word 0x3C23D70A  # 0.01f
ro_AD0:
    .word 0x45D0B800  # 6679f
ro_AD4:
    .word 0x3D75C28F  # 0.06f
ro_AD8:
    .word 0x46BF5400  # 24490f
ro_ADC:
    .word 0x3C23D70A  # 0.01f
ro_AE0:
    .word 0x45D0B800  # 6679f
ro_AE4:
    .word 0x3D75C28F  # 0.06f
jtbl_AE8:
    .gpword .L6254
    .gpword .L62B4
    .gpword .L62C0
    .gpword .L62C0
    .gpword .L6274
    .gpword .L6294
    .gpword .L62B4
ro_B04:
    .word 0x40133333  # 2.3f
ro_B08:
    .word 0x40133333  # 2.3f
ro_B0C:
    .word 0xBC8B4396  # -0.017f
ro_B10:
    .word 0x40133333  # 2.3f
ro_B14:
    .word 0xBC8B4396  # -0.017f
ro_B18:
    .word 0x40133333  # 2.3f
ro_B1C:
    .word 0x3F733333  # 0.95f
ro_B20:
    .word 0x3F733333  # 0.95f
ro_B24:
    .word 0x3A83126F  # 0.001f
ro_B28:
    .word 0x3D4CCCCD  # 0.05f
ro_B2C:
    .word 0x7F7FFFFF  # 3.40282e+38f
ro_B30:
    .word 0x3CA3D70A  # 0.02f
ro_B34:
    .word 0x3BA3D70A  # 0.005f
ro_B38:
    .word 0x3F28F5C3  # 0.66f
ro_B3C:
    .word 0x3EA8F5C3  # 0.33f
ro_B40:
    .word 0x3BA3D70A  # 0.005f
ro_B44:
    .word 0xBE2E147B  # -0.17f
ro_B48:
    .word 0x3CA3D70A  # 0.02f
ro_B4C:
    .word 0xC7C35000  # -100000f

dll_data
data_0:
    .word 0x06D70500
data_4:
    .word 0x000001DC
    .word 0x05000000
data_C:
    .word 0x095B0100
    .word 0x00000037
    .word 0x10000000
    .word 0x00381000
    .word 0x00000039
    .word 0x10000000
data_24:
    .word 0x04B81500
    .word 0x0014002A
    .word 0x01000000
    .word 0x002B0100
    .word 0x0000002C
    .word 0x01000000
    .word 0x00340100
    .word 0x00000035
    .word 0x01000000
    .word 0x00360100
    .word 0x0000003A
    .word 0x01000000
    .word 0x003B0100
    .word 0x0000003C
    .word 0x01000000
    .word 0x003D0100
    .word 0x0000003E
    .word 0x01000000
    .word 0x003F1500
    .word 0x00000000
data_74:
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x41880000  # 17f
    .word 0x00000000
data_8C:
    .word 0x00000000
    .word 0x41080000  # 8.5f
data_94:
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
data_A0:
    .word 0x41000000  # 8f
data_A4:
    .word 0x00000000
    .word 0x3EA8F5C3  # 0.33f
    .word 0x3F7D70A4  # 0.99f
    .word 0x3FFD70A4  # 1.98f
    .word 0x40533333  # 3.3f
    .word 0x409E6666  # 4.95f
    .word 0x40DDC28F  # 6.93f
    .word 0x4113D70A  # 9.24f
    .word 0x413E147B  # 11.88f
    .word 0x416D999A  # 14.85f
    .word 0x419170A4  # 18.18f
    .word 0x41AEB852  # 21.84f
    .word 0x41CEA3D7  # 25.83f
    .word 0x41F13333  # 30.15f
    .word 0x420B3333  # 34.8f
    .word 0x421F1EB8  # 39.78f
    .word 0x42345C29  # 45.09f
    .word 0x424AEB85  # 50.73f
data_EC:
    .word 0x00000200
    .word 0x04000007
    .word 0x07000A00
    .word 0x000D0000
    .word 0x00000013
    .word 0x00000000
    .word 0x00001A1C
    .word 0x1C000000
    .word 0x00000023
    .word 0x00000000
    .word 0x00000000
    .word 0x00001313
    .word 0x00000000
    .word 0x02000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
data_164:
    .word 0x01020000
data_168:
    .word 0x00000000
    .word 0x00000001
    .word 0x00000002
    .word 0x00000003
    .word 0x00000004
    .word 0x00000005

dll_bss
bss_0: .space 0x8
bss_8: .space 0x48
