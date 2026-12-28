# DLL 3 (id 0x3): animseq (cutscene player: "endObjSequence", "preemptSequenceTime")
# text 0x9FF0, rodata 0x420, data 0xD0, bss 0x1D90
.include "dll.inc"

dll_header 33, 1, 1
dll_ctor   animseq_ctor
dll_dtor   animseq_dtor
dll_export animseqReset  # 0
dll_export animseqQueueStart  # 1
dll_export animseqSetFlag  # 2
dll_export animseqGetFlag  # 3
dll_export animseqUpdateActor  # 4
dll_export animseqUpdateCamera  # 5
dll_export animseqLoadActor  # 6
dll_export animseqIndexCurves  # 7
dll_export animseqFreeActor  # 8
dll_export animseqUpdateAll  # 9
dll_export animseqAttachObject  # 10
dll_export animseqReturnZeroExport11  # 11
dll_export animseqIsCameraAllowed  # 12
dll_export animseqGetUnused2C  # 13
dll_export animseqSetUnused2C  # 14
dll_export animseqReturnZeroExport15  # 15
dll_export animseqEmptyExport16  # 16
dll_export animseqPlay  # 17
dll_export animseqStop  # 18
dll_export animseqSetCamera  # 19
dll_export animseqSetReplacement  # 20
dll_export animseqJumpTo  # 21
dll_export animseqGetFlag28  # 22
dll_export animseqSetFlag28  # 23
dll_export animseqGetCounter1  # 24
dll_export animseqSetCounter1  # 25
dll_export animseqGetCounter2  # 26
dll_export animseqSetCounter2  # 27
dll_export animseqSetTime  # 28
dll_export animseqTurnToPlayer  # 29
dll_export animseqSetNextObject  # 30
dll_export animseqSetNextOffset  # 31
dll_export animseqSetUsePlacedPosition  # 32
dll_header_end

dll_got
got_import mmAlloc, 0x10
got_func   animseqReset, 0x14
got_import mmFree, 0x18
got_import joyGetPressed, 0x1C
got_import D_8008C958, 0x20
got_import mapWarp, 0x24
got_import gDLL_screenfade, 0x28
got_import gDLL_subtitles, 0x2C
got_import gDLL_camcontrol, 0x30
got_import sqrtf, 0x34
got_import objCalcAnimSpeed, 0x38
got_import objAdvanceAnim, 0x3C
got_import objHandleAnimEvents, 0x40
got_import objLipSync, 0x44
got_import modelTickMorphs, 0x48
got_import gDLL_projgfx, 0x4C
got_import objSetAnim, 0x50
got_import objGetWorldPosition, 0x54
got_import gDLL_amsfx, 0x58
got_import sinCosF_A, 0x5C
got_import sinCosF_B, 0x60
got_import objGetPlayer, 0x64
got_import gDLL_newday, 0x68
got_import objFindJoint, 0x6C
got_page   1, 0x70
got_import objFindTexture, 0x74
got_func   animseqAttachObject, 0x78
got_import modelSetMorph, 0x7C
got_import gDLL_hud, 0x80
got_import envFxActionStart, 0x84
got_import gDLL_amseq2, 0x88
got_import gDLL_partfx, 0x8C
got_import envFxReturnMinusOne, 0x90
got_import dllLoad, 0x94
got_import dllFree, 0x98
got_import pictureSetEffect, 0x9C
got_import bitTableSet, 0xA0
got_func   animseqTurnToPlayer, 0xA4
got_import hitTrackGetHeights, 0xA8
got_import gDLL_curves, 0xAC
got_import curveEvalHermite, 0xB0
got_import arctan2f, 0xB4
got_import curveCoefHermite, 0xB8
got_import curveSample3, 0xBC
got_import timerIsFinished, 0xC0
got_import objSendMessageToAll, 0xC4
got_import objSendMessageInRange, 0xC8
got_import objSendMessage, 0xCC
got_import bzero, 0xD0
got_func   animseqSetCamera, 0xD4
got_import objSetModelNo, 0xD8
got_import trackGetLayer, 0xDC
got_import gDLL_gameplay, 0xE0
got_import camEnableShakeOffset, 0xE4
got_import vec3fDistanceXZ, 0xE8
got_import camSetShake, 0xEC
got_import timerStart, 0xF0
got_import timerPlaySound, 0xF4
got_import D_8008C950, 0xF8
got_func   animseqIsCameraAllowed, 0xFC
got_import queueReadFilePart, 0x100
got_func   animseqIndexCurves, 0x104
got_import objGetList, 0x108
got_func   animseqUpdateActor, 0x10C
got_import objFindByPlacementId, 0x110
got_import objGetSidekick, 0x114
got_func   animseqStop, 0x118
got_import objNewPlacement, 0x11C
got_import objCreate, 0x120
got_func   animseqQueueStart, 0x124
got_import objDelete, 0x128
got_import objGetAngleTo, 0x12C
got_import objGetSpineJoints, 0x130
dll_gp_relocs
    .word animseq_ctor
    .word animseq_dtor
    .word animseqReset
    .word animseqQueueStart
    .word animseqSetFlag
    .word animseqGetFlag
    .word animseqSetTime
    .word animseqUpdateActor
    .word animseqRunEvents
    .word animseqPlaceObject
    .word animseqApplyCurves
    .word animseqSkipTo
    .word animseqFindEvent
    .word animseqToggleObject
    .word animseqApplyRequests
    .word animseqUpdateSounds
    .word animseqStart
    .word animseqDoEvent
    .word animseqFreeSoundSlot
    .word animseqRunQueued
    .word animseqAnimateObject
    .word animseqFindCondition
    .word animseqSnapToGround
    .word animseqFindGround
    .word animseqFollowPath
    .word animseqPathPosition
    .word animseqPathInit
    .word animseqPathSeek
    .word animseqPathMeasure
    .word animseqCheckButton
    .word animseqCheckCondition
    .word animseqRunCommands
    .word animseqSetCamera
    .word animseqDoAction
    .word animseqGetCurve
    .word animseqEvalCurve
    .word animseqEndActor
    .word animseqSetCameraActor
    .word animseqUpdateCamera
    .word animseqLoadActor
    .word animseqFreeActor
    .word animseqUpdateAll
    .word animseqFindObject
    .word animseqAttachObject
    .word animseqGetUnused2C
    .word animseqSetUnused2C
    .word animseqPlay
    .word animseqStop
    .word animseqSetReplacement
    .word animseqTakeReplacement
    .word animseqGetFlag28
    .word animseqSetFlag28
    .word animseqGetCounter1
    .word animseqSetCounter1
    .word animseqGetCounter2
    .word animseqSetCounter2
    .word animseqTurnToPlayer
    .word animseqResetHead
    .word animseqClearObjects
    .word animseqGetPartner
    .word animseqAddObject
    .word animseqStartTalkCamera
    .word animseqEndTalkCamera
    .word animseqSetNextObject
    .word animseqSetNextOffset
    .word animseqTurnSpine
    .word animseqSetUsePlacedPosition
dll_data_relocs
dll_got_end

dll_text

glabel animseq_ctor
/* 0000 */ lui    $gp, 0x0
/* 0004 */ ori    $gp, $gp, 0x0
/* 0008 */ nop
/* 000C */ addiu  $sp, $sp, -0x20
/* 0010 */ sw     $ra, 0x1C($sp)
/* 0014 */ sw     $gp, 0x18($sp)
/* 0018 */ sw     $a0, 0x20($sp)
/* 001C */ lw     $t9, GOT_mmAlloc($gp)
/* 0020 */ addiu  $a0, $zero, 0x10
/* 0024 */ addiu  $a1, $zero, 0x11
/* 0028 */ jalr   $t9
/* 002C */ or     $a2, $zero, $zero
/* 0030 */ lw     $gp, 0x18($sp)
/* 0034 */ lw     $t9, GOT_animseqReset($gp)
/* 0038 */ lw     $at, GOT_bss($gp)
/* 003C */ jalr   $t9
/* 0040 */ sw     $v0, %lo(bss_5D8)($at)
/* 0044 */ lw     $gp, 0x18($sp)
/* 0048 */ lw     $ra, 0x1C($sp)
/* 004C */ addiu  $sp, $sp, 0x20
/* 0050 */ jr     $ra
/* 0054 */ nop

glabel animseq_dtor
/* 0058 */ lui    $gp, 0x0
/* 005C */ ori    $gp, $gp, 0x0
/* 0060 */ nop
/* 0064 */ addiu  $sp, $sp, -0x20
/* 0068 */ sw     $ra, 0x1C($sp)
/* 006C */ sw     $gp, 0x18($sp)
/* 0070 */ sw     $a0, 0x20($sp)
/* 0074 */ lw     $t9, GOT_mmFree($gp)
/* 0078 */ lw     $a0, GOT_bss($gp)
/* 007C */ jalr   $t9
/* 0080 */ lw     $a0, %lo(bss_5D8)($a0)
/* 0084 */ lw     $gp, 0x18($sp)
/* 0088 */ lw     $ra, 0x1C($sp)
/* 008C */ addiu  $sp, $sp, 0x20
/* 0090 */ jr     $ra
/* 0094 */ nop

# Clears the tables of the 45 sequence slots.
# export 0
glabel animseqReset
/* 0098 */ lui    $gp, 0x0
/* 009C */ ori    $gp, $gp, 0x0
/* 00A0 */ nop
/* 00A4 */ addiu  $sp, $sp, -0x18
/* 00A8 */ sw     $s1, 0xC($sp)
/* 00AC */ sw     $s0, 0x8($sp)
/* 00B0 */ lw     $at, GOT_bss($gp)
/* 00B4 */ addiu  $t6, $zero, -0x1
/* 00B8 */ lw     $v1, GOT_bss($gp)
/* 00BC */ sb     $zero, %lo(bss_108)($at)
/* 00C0 */ lw     $at, GOT_bss($gp)
/* 00C4 */ lw     $a0, GOT_bss($gp)
/* 00C8 */ lw     $a1, GOT_bss($gp)
/* 00CC */ sb     $zero, %lo(bss_138)($at)
/* 00D0 */ lw     $at, GOT_bss($gp)
/* 00D4 */ lw     $a2, GOT_bss($gp)
/* 00D8 */ lw     $a3, GOT_bss($gp)
/* 00DC */ sb     $zero, %lo(bss_168)($at)
/* 00E0 */ lw     $at, GOT_bss($gp)
/* 00E4 */ lw     $t0, GOT_bss($gp)
/* 00E8 */ lw     $t1, GOT_bss($gp)
/* 00EC */ sb     $zero, %lo(bss_A8)($at)
/* 00F0 */ lw     $at, GOT_bss($gp)
/* 00F4 */ lw     $t2, GOT_bss($gp)
/* 00F8 */ lw     $t3, GOT_bss($gp)
/* 00FC */ sb     $zero, %lo(bss_D8)($at)
/* 0100 */ lw     $at, GOT_bss($gp)
/* 0104 */ lw     $t4, GOT_bss($gp)
/* 0108 */ lw     $t5, GOT_bss($gp)
/* 010C */ sb     $zero, %lo(bss_198)($at)
/* 0110 */ lw     $at, GOT_bss($gp)
/* 0114 */ lw     $v0, GOT_bss($gp)
/* 0118 */ lw     $s1, GOT_bss($gp)
/* 011C */ sb     $zero, %lo(bss_1C8)($at)
/* 0120 */ lw     $at, GOT_bss($gp)
/* 0124 */ addiu  $t7, $zero, 0x1
/* 0128 */ sw     $t7, 0x14($sp)
/* 012C */ sh     $zero, %lo(bss_1F8)($at)
/* 0130 */ lw     $at, GOT_bss($gp)
/* 0134 */ addiu  $s0, $zero, -0x1
/* 0138 */ addiu  $v1, $v1, %lo(bss_109)
/* 013C */ sh     $t6, %lo(bss_258)($at)
/* 0140 */ lw     $at, GOT_bss($gp)
/* 0144 */ addiu  $a0, $a0, %lo(bss_139)
/* 0148 */ addiu  $a1, $a1, %lo(bss_169)
/* 014C */ sb     $zero, %lo(bss_378)($at)
/* 0150 */ lw     $at, GOT_bss($gp)
/* 0154 */ addiu  $a2, $a2, %lo(bss_A9)
/* 0158 */ addiu  $a3, $a3, %lo(bss_D9)
/* 015C */ sw     $zero, %lo(bss_3D8)($at)
/* 0160 */ lw     $at, GOT_bss($gp)
/* 0164 */ addiu  $t0, $t0, %lo(bss_199)
/* 0168 */ addiu  $t1, $t1, %lo(bss_1C9)
/* 016C */ addiu  $t2, $t2, %lo(bss_1FA)
/* 0170 */ addiu  $t3, $t3, %lo(bss_25A)
/* 0174 */ addiu  $t4, $t4, %lo(bss_379)
/* 0178 */ addiu  $t5, $t5, %lo(bss_3DC)
/* 017C */ addiu  $v0, $v0, %lo(bss_491)
/* 0180 */ addiu  $s1, $s1, %lo(bss_4BD)
/* 0184 */ sb     $zero, %lo(bss_490)($at)
.L188:
/* 0188 */ addiu  $v0, $v0, 0x4
/* 018C */ sb     $zero, 0x1($v1)
/* 0190 */ sb     $zero, 0x1($a0)
/* 0194 */ sb     $zero, 0x1($a1)
/* 0198 */ sb     $zero, 0x1($a2)
/* 019C */ sb     $zero, 0x1($a3)
/* 01A0 */ sb     $zero, 0x1($t0)
/* 01A4 */ sb     $zero, 0x1($t1)
/* 01A8 */ sh     $zero, 0x2($t2)
/* 01AC */ sh     $s0, 0x2($t3)
/* 01B0 */ sb     $zero, 0x1($t4)
/* 01B4 */ sw     $zero, 0x4($t5)
/* 01B8 */ sb     $zero, -0x3($v0)
/* 01BC */ sb     $zero, 0x2($v1)
/* 01C0 */ sb     $zero, 0x2($a0)
/* 01C4 */ sb     $zero, 0x2($a1)
/* 01C8 */ sb     $zero, 0x2($a2)
/* 01CC */ sb     $zero, 0x2($a3)
/* 01D0 */ sb     $zero, 0x2($t0)
/* 01D4 */ sb     $zero, 0x2($t1)
/* 01D8 */ sh     $zero, 0x4($t2)
/* 01DC */ sh     $s0, 0x4($t3)
/* 01E0 */ sb     $zero, 0x2($t4)
/* 01E4 */ sw     $zero, 0x8($t5)
/* 01E8 */ sb     $zero, -0x2($v0)
/* 01EC */ sb     $zero, 0x3($v1)
/* 01F0 */ sb     $zero, 0x3($a0)
/* 01F4 */ sb     $zero, 0x3($a1)
/* 01F8 */ sb     $zero, 0x3($a2)
/* 01FC */ sb     $zero, 0x3($a3)
/* 0200 */ sb     $zero, 0x3($t0)
/* 0204 */ sb     $zero, 0x3($t1)
/* 0208 */ sh     $zero, 0x6($t2)
/* 020C */ sh     $s0, 0x6($t3)
/* 0210 */ sb     $zero, 0x3($t4)
/* 0214 */ sw     $zero, 0xC($t5)
/* 0218 */ sb     $zero, -0x1($v0)
/* 021C */ addiu  $v1, $v1, 0x4
/* 0220 */ addiu  $a0, $a0, 0x4
/* 0224 */ addiu  $a1, $a1, 0x4
/* 0228 */ addiu  $a2, $a2, 0x4
/* 022C */ addiu  $a3, $a3, 0x4
/* 0230 */ addiu  $t0, $t0, 0x4
/* 0234 */ addiu  $t1, $t1, 0x4
/* 0238 */ addiu  $t2, $t2, 0x8
/* 023C */ addiu  $t3, $t3, 0x8
/* 0240 */ addiu  $t4, $t4, 0x4
/* 0244 */ addiu  $t5, $t5, 0x10
/* 0248 */ sb     $zero, -0x4($v1)
/* 024C */ sb     $zero, -0x4($a0)
/* 0250 */ sb     $zero, -0x4($a1)
/* 0254 */ sb     $zero, -0x4($a2)
/* 0258 */ sb     $zero, -0x4($a3)
/* 025C */ sb     $zero, -0x4($t0)
/* 0260 */ sb     $zero, -0x4($t1)
/* 0264 */ sh     $zero, -0x8($t2)
/* 0268 */ sh     $s0, -0x8($t3)
/* 026C */ sb     $zero, -0x4($t4)
/* 0270 */ sw     $zero, -0x10($t5)
/* 0274 */ bne    $v0, $s1, .L188
/* 0278 */ sb     $zero, -0x4($v0)
/* 027C */ lw     $at, GOT_bss($gp)
/* 0280 */ mtc1   $zero, $f4
/* 0284 */ lw     $s0, 0x8($sp)
/* 0288 */ sb     $zero, %lo(bss_20)($at)
/* 028C */ lw     $at, GOT_bss($gp)
/* 0290 */ lw     $s1, 0xC($sp)
/* 0294 */ sw     $zero, %lo(bss_8C)($at)
/* 0298 */ lw     $at, GOT_bss($gp)
/* 029C */ sb     $zero, %lo(bss_8B)($at)
/* 02A0 */ lw     $at, GOT_bss($gp)
/* 02A4 */ swc1   $f4, %lo(bss_A0)($at)
/* 02A8 */ lw     $at, GOT_bss($gp)
/* 02AC */ sw     $zero, %lo(bss_6FC)($at)
/* 02B0 */ lw     $at, GOT_bss($gp)
/* 02B4 */ sb     $zero, %lo(bss_6F8)($at)
/* 02B8 */ jr     $ra
/* 02BC */ addiu  $sp, $sp, 0x18

# Remembers a slot, a value and a time in a list of 16.
# export 1
glabel animseqQueueStart
/* 02C0 */ lui    $gp, 0x0
/* 02C4 */ ori    $gp, $gp, 0x0
/* 02C8 */ nop
/* 02CC */ bltz   $a0, .L31C
/* 02D0 */ slti   $at, $a0, 0x2D
/* 02D4 */ beqz   $at, .L31C
/* 02D8 */ nop
/* 02DC */ lw     $a3, GOT_bss($gp)
/* 02E0 */ addiu  $a3, $a3, %lo(bss_6F8)
/* 02E4 */ lb     $v0, 0x0($a3)
/* 02E8 */ slti   $at, $v0, 0x10
/* 02EC */ beqz   $at, .L31C
/* 02F0 */ sll    $t6, $v0, 2
/* 02F4 */ lw     $t7, GOT_bss($gp)
/* 02F8 */ subu   $t6, $t6, $v0
/* 02FC */ sll    $t6, $t6, 1
/* 0300 */ addiu  $t7, $t7, %lo(bss_698)
/* 0304 */ addu   $v1, $t6, $t7
/* 0308 */ addiu  $t8, $v0, 0x1
/* 030C */ sh     $a0, 0x0($v1)
/* 0310 */ sh     $a2, 0x4($v1)
/* 0314 */ sb     $t8, 0x0($a3)
/* 0318 */ sh     $a1, 0x2($v1)
.L31C:
/* 031C */ jr     $ra
/* 0320 */ nop

# Sets a byte of a slot.
# export 2
glabel animseqSetFlag
/* 0324 */ lui    $gp, 0x0
/* 0328 */ ori    $gp, $gp, 0x0
/* 032C */ nop
/* 0330 */ bltz   $a0, .L350
/* 0334 */ slti   $at, $a0, 0x2D
/* 0338 */ beqz   $at, .L350
/* 033C */ nop
/* 0340 */ lw     $t6, GOT_bss($gp)
/* 0344 */ addiu  $t6, $t6, %lo(bss_138)
/* 0348 */ addu   $t7, $a0, $t6
/* 034C */ sb     $a1, 0x0($t7)
.L350:
/* 0350 */ jr     $ra
/* 0354 */ nop

# Reads the byte of a slot.
# export 3
glabel animseqGetFlag
/* 0358 */ lui    $gp, 0x0
/* 035C */ ori    $gp, $gp, 0x0
/* 0360 */ nop
/* 0364 */ bltz   $a0, .L374
/* 0368 */ slti   $at, $a0, 0x2D
/* 036C */ bnez   $at, .L37C
/* 0370 */ nop
.L374:
/* 0374 */ jr     $ra
/* 0378 */ or     $v0, $zero, $zero
.L37C:
/* 037C */ lw     $t6, GOT_bss($gp)
/* 0380 */ addiu  $t6, $t6, %lo(bss_138)
/* 0384 */ addu   $t7, $a0, $t6
/* 0388 */ lb     $v0, 0x0($t7)
/* 038C */ jr     $ra
/* 0390 */ nop

# Asks for a jump of a slot to a frame.
# export 28
glabel animseqSetTime
/* 0394 */ lui    $gp, 0x0
/* 0398 */ ori    $gp, $gp, 0x0
/* 039C */ nop
/* 03A0 */ lw     $t7, GOT_bss($gp)
/* 03A4 */ lw     $t0, GOT_bss($gp)
/* 03A8 */ addiu  $t6, $zero, 0x1
/* 03AC */ addiu  $t7, $t7, %lo(bss_378)
/* 03B0 */ addu   $t8, $a0, $t7
/* 03B4 */ sll    $t9, $a0, 1
/* 03B8 */ addiu  $t0, $t0, %lo(bss_318)
/* 03BC */ sb     $t6, 0x0($t8)
/* 03C0 */ addu   $t1, $t9, $t0
/* 03C4 */ sh     $a1, 0x0($t1)
/* 03C8 */ jr     $ra
/* 03CC */ nop

# Runs one actor of a sequence: events, conditions, curves, position, sounds.
# export 4
glabel animseqUpdateActor
/* 03D0 */ lui    $gp, 0x0
/* 03D4 */ ori    $gp, $gp, 0x0
/* 03D8 */ nop
/* 03DC */ addiu  $sp, $sp, -0xD8
/* 03E0 */ sw     $s5, 0x68($sp)
/* 03E4 */ or     $s5, $a0, $zero
/* 03E8 */ sw     $ra, 0x7C($sp)
/* 03EC */ sw     $fp, 0x78($sp)
/* 03F0 */ sw     $gp, 0x74($sp)
/* 03F4 */ sw     $s7, 0x70($sp)
/* 03F8 */ sw     $s6, 0x6C($sp)
/* 03FC */ sw     $s4, 0x64($sp)
/* 0400 */ sw     $s3, 0x60($sp)
/* 0404 */ sw     $s2, 0x5C($sp)
/* 0408 */ sw     $s1, 0x58($sp)
/* 040C */ sw     $s0, 0x54($sp)
/* 0410 */ sdc1   $f30, 0x48($sp)
/* 0414 */ sdc1   $f28, 0x40($sp)
/* 0418 */ sdc1   $f26, 0x38($sp)
/* 041C */ sdc1   $f24, 0x30($sp)
/* 0420 */ sdc1   $f22, 0x28($sp)
/* 0424 */ sdc1   $f20, 0x20($sp)
/* 0428 */ sw     $a1, 0xDC($sp)
/* 042C */ sw     $zero, 0x94($sp)
/* 0430 */ lw     $t6, 0x4C($s5)
/* 0434 */ bnez   $t6, .L444
/* 0438 */ sw     $t6, 0xCC($sp)
/* 043C */ b      .L15B4
/* 0440 */ addiu  $v0, $zero, 0x1
.L444:
/* 0444 */ lw     $s0, 0xB8($s5)
/* 0448 */ lw     $at, GOT_bss($gp)
/* 044C */ lw     $t9, GOT_bss($gp)
/* 0450 */ lw     $t8, 0x0($s0)
/* 0454 */ sb     $zero, %lo(bss_A4)($at)
/* 0458 */ lw     $at, GOT_bss($gp)
/* 045C */ sw     $t8, 0xD0($sp)
/* 0460 */ addiu  $t9, $t9, %lo(bss_3A8)
/* 0464 */ sb     $zero, %lo(bss_32)($at)
/* 0468 */ lw     $at, GOT_bss($gp)
/* 046C */ sb     $zero, %lo(bss_89)($at)
/* 0470 */ lw     $at, GOT_bss($gp)
/* 0474 */ sb     $zero, %lo(bss_8A)($at)
/* 0478 */ lb     $v1, 0x63($s0)
/* 047C */ addu   $t0, $v1, $t9
/* 0480 */ lbu    $t1, 0x0($t0)
/* 0484 */ andi   $t2, $t1, 0x8
/* 0488 */ beql   $t2, $zero, .L87C
/* 048C */ lbu    $t1, 0x8B($s0)
/* 0490 */ lw     $s1, GOT_bss($gp)
/* 0494 */ addiu  $s1, $s1, %lo(bss_4C0)
/* 0498 */ addu   $t3, $s1, $v1
/* 049C */ lbu    $t4, 0x0($t3)
/* 04A0 */ bnel   $t4, $zero, .L4C8
/* 04A4 */ lbu    $t6, 0x8B($s0)
/* 04A8 */ lw     $t9, GOT_joyGetPressed($gp)
/* 04AC */ or     $a0, $zero, $zero
/* 04B0 */ jalr   $t9
/* 04B4 */ nop
/* 04B8 */ andi   $t5, $v0, 0x20
/* 04BC */ beqz   $t5, .L878
/* 04C0 */ lw     $gp, 0x74($sp)
/* 04C4 */ lbu    $t6, 0x8B($s0)
.L4C8:
/* 04C8 */ bnel   $t6, $zero, .L4DC
/* 04CC */ lbu    $t7, 0x9D($s0)
/* 04D0 */ b      .L15B4
/* 04D4 */ addiu  $v0, $zero, 0x1
/* 04D8 */ lbu    $t7, 0x9D($s0)
.L4DC:
/* 04DC */ ori    $t8, $t7, 0x80
/* 04E0 */ sb     $t8, 0x9D($s0)
/* 04E4 */ sw     $s5, 0xD0($sp)
/* 04E8 */ lw     $v0, 0x0($s0)
/* 04EC */ beql   $v0, $zero, .L514
/* 04F0 */ lb     $v1, 0x63($s0)
/* 04F4 */ sw     $v0, 0xD0($sp)
/* 04F8 */ sw     $s5, 0xC0($v0)
/* 04FC */ lw     $t0, 0xD0($sp)
/* 0500 */ lhu    $t1, 0xB0($t0)
/* 0504 */ ori    $t2, $t1, 0x1000
/* 0508 */ sh     $t2, 0xB0($t0)
/* 050C */ lw     $v0, 0x0($s0)
/* 0510 */ lb     $v1, 0x63($s0)
.L514:
/* 0514 */ addu   $t3, $s1, $v1
/* 0518 */ lbu    $t4, 0x0($t3)
/* 051C */ beqz   $t4, .L6DC
/* 0520 */ nop
/* 0524 */ beqz   $v0, .L654
/* 0528 */ sll    $t4, $v1, 2
/* 052C */ lh     $t5, 0xB4($v0)
/* 0530 */ addiu  $at, $zero, -0x1
/* 0534 */ beq    $t5, $at, .L654
/* 0538 */ nop
/* 053C */ lw     $a0, GOT_bss($gp)
/* 0540 */ lw     $at, GOT_D_8008C958($gp)
/* 0544 */ sll    $t6, $v1, 2
/* 0548 */ addiu  $a0, $a0, %lo(bss_4F0)
/* 054C */ addu   $v0, $a0, $t6
/* 0550 */ lwc1   $f4, 0x0($v0)
/* 0554 */ lwc1   $f6, 0x0($at)
/* 0558 */ lui    $at, 0x4270
/* 055C */ mtc1   $at, $f10
/* 0560 */ add.s  $f8, $f4, $f6
/* 0564 */ lui    $at, 0x4220
/* 0568 */ swc1   $f8, 0x0($v0)
/* 056C */ lb     $t7, 0x63($s0)
/* 0570 */ sll    $t8, $t7, 2
/* 0574 */ addu   $t9, $a0, $t8
/* 0578 */ lwc1   $f0, 0x0($t9)
/* 057C */ c.lt.s $f10, $f0
/* 0580 */ nop
/* 0584 */ bc1fl  .L604
/* 0588 */ mtc1   $at, $f16
/* 058C */ lw     $a0, GOT_bss($gp)
/* 0590 */ addiu  $at, $zero, -0x1
/* 0594 */ lh     $a0, %lo(bss_9C)($a0)
/* 0598 */ beq    $a0, $at, .L5B8
/* 059C */ nop
/* 05A0 */ lw     $t9, GOT_mapWarp($gp)
/* 05A4 */ or     $a1, $zero, $zero
/* 05A8 */ jalr   $t9
/* 05AC */ nop
/* 05B0 */ b      .L5DC
/* 05B4 */ lw     $gp, 0x74($sp)
.L5B8:
/* 05B8 */ lw     $t1, GOT_gDLL_screenfade($gp)
/* 05BC */ addiu  $a0, $zero, 0x1E
/* 05C0 */ addiu  $a1, $zero, 0x1
/* 05C4 */ lw     $t1, 0x0($t1)
/* 05C8 */ lw     $t2, 0x0($t1)
/* 05CC */ lw     $t9, 0xC($t2)  # gDLL_screenfade[2]
/* 05D0 */ jalr   $t9
/* 05D4 */ nop
/* 05D8 */ lw     $gp, 0x74($sp)
.L5DC:
/* 05DC */ lw     $t9, GOT_text($gp)
/* 05E0 */ or     $a0, $s5, $zero
/* 05E4 */ lw     $a1, 0xD0($sp)
/* 05E8 */ addiu  $t9, $t9, %lo(animseqEndActor)
/* 05EC */ jalr   $t9
/* 05F0 */ or     $a2, $s0, $zero
/* 05F4 */ lw     $gp, 0x74($sp)
/* 05F8 */ b      .L15B4
/* 05FC */ addiu  $v0, $zero, 0x1
/* 0600 */ mtc1   $at, $f16
.L604:
/* 0604 */ or     $a0, $s5, $zero
/* 0608 */ c.lt.s $f16, $f0
/* 060C */ nop
/* 0610 */ bc1f   .L750
/* 0614 */ nop
/* 0618 */ lw     $t9, GOT_text($gp)
/* 061C */ lw     $a1, 0xD0($sp)
/* 0620 */ or     $a2, $s0, $zero
/* 0624 */ addiu  $t9, $t9, %lo(animseqRunEvents)
/* 0628 */ jalr   $t9
/* 062C */ lw     $a3, 0xCC($sp)
/* 0630 */ lw     $gp, 0x74($sp)
/* 0634 */ lw     $t0, GOT_gDLL_subtitles($gp)
/* 0638 */ lw     $t0, 0x0($t0)
/* 063C */ lw     $t3, 0x0($t0)
/* 0640 */ lw     $t9, 0x14($t3)  # gDLL_subtitles[4]
/* 0644 */ jalr   $t9
/* 0648 */ nop
/* 064C */ b      .L750
/* 0650 */ lw     $gp, 0x74($sp)
.L654:
/* 0654 */ lw     $a0, GOT_bss($gp)
/* 0658 */ lui    $at, 0x4248
/* 065C */ mtc1   $at, $f18
/* 0660 */ addiu  $a0, $a0, %lo(bss_4F0)
/* 0664 */ addu   $t5, $a0, $t4
/* 0668 */ lwc1   $f0, 0x0($t5)
/* 066C */ lui    $at, 0x4220
/* 0670 */ c.lt.s $f18, $f0
/* 0674 */ nop
/* 0678 */ bc1fl  .L6A8
/* 067C */ mtc1   $at, $f4
/* 0680 */ lw     $t9, GOT_text($gp)
/* 0684 */ or     $a0, $s5, $zero
/* 0688 */ lw     $a1, 0xD0($sp)
/* 068C */ addiu  $t9, $t9, %lo(animseqEndActor)
/* 0690 */ jalr   $t9
/* 0694 */ or     $a2, $s0, $zero
/* 0698 */ lw     $gp, 0x74($sp)
/* 069C */ b      .L15B4
/* 06A0 */ addiu  $v0, $zero, 0x1
/* 06A4 */ mtc1   $at, $f4
.L6A8:
/* 06A8 */ or     $a0, $s5, $zero
/* 06AC */ c.lt.s $f4, $f0
/* 06B0 */ nop
/* 06B4 */ bc1f   .L750
/* 06B8 */ nop
/* 06BC */ lw     $t9, GOT_text($gp)
/* 06C0 */ lw     $a1, 0xD0($sp)
/* 06C4 */ or     $a2, $s0, $zero
/* 06C8 */ addiu  $t9, $t9, %lo(animseqRunEvents)
/* 06CC */ jalr   $t9
/* 06D0 */ lw     $a3, 0xCC($sp)
/* 06D4 */ b      .L750
/* 06D8 */ lw     $gp, 0x74($sp)
.L6DC:
/* 06DC */ beqz   $v0, .L750
/* 06E0 */ nop
/* 06E4 */ lh     $t6, 0xB4($v0)
/* 06E8 */ addiu  $at, $zero, -0x1
/* 06EC */ beq    $t6, $at, .L750
/* 06F0 */ nop
/* 06F4 */ lw     $t7, GOT_gDLL_screenfade($gp)
/* 06F8 */ addiu  $a0, $zero, 0x1E
/* 06FC */ addiu  $a1, $zero, 0x1
/* 0700 */ lw     $t7, 0x0($t7)
/* 0704 */ lw     $t8, 0x0($t7)
/* 0708 */ lw     $t9, 0x8($t8)  # gDLL_screenfade[1]
/* 070C */ jalr   $t9
/* 0710 */ nop
/* 0714 */ lw     $gp, 0x74($sp)
/* 0718 */ lb     $t1, 0x63($s0)
/* 071C */ mtc1   $zero, $f6
/* 0720 */ lw     $a0, GOT_bss($gp)
/* 0724 */ sll    $t2, $t1, 2
/* 0728 */ lw     $at, GOT_bss($gp)
/* 072C */ addiu  $a0, $a0, %lo(bss_4F0)
/* 0730 */ addu   $t0, $a0, $t2
/* 0734 */ swc1   $f6, 0x0($t0)
/* 0738 */ lb     $t4, 0x63($s0)
/* 073C */ addiu  $t3, $zero, 0x1
/* 0740 */ addiu  $t6, $zero, -0x1
/* 0744 */ addu   $t5, $s1, $t4
/* 0748 */ sb     $t3, 0x0($t5)
/* 074C */ sh     $t6, %lo(bss_9C)($at)
.L750:
/* 0750 */ lw     $t9, GOT_text($gp)
/* 0754 */ or     $a0, $s5, $zero
/* 0758 */ lw     $a1, 0xD0($sp)
/* 075C */ addiu  $t9, $t9, %lo(animseqApplyCurves)
/* 0760 */ or     $a2, $s0, $zero
/* 0764 */ jalr   $t9
/* 0768 */ lh     $a3, 0x64($s0)
/* 076C */ lw     $a0, 0xD0($sp)
/* 0770 */ lw     $gp, 0x74($sp)
/* 0774 */ beq    $a0, $s5, .L798
/* 0778 */ nop
/* 077C */ lw     $t9, GOT_text($gp)
/* 0780 */ or     $a1, $s5, $zero
/* 0784 */ or     $a2, $s0, $zero
/* 0788 */ addiu  $t9, $t9, %lo(animseqAnimateObject)
/* 078C */ jalr   $t9
/* 0790 */ or     $a3, $zero, $zero
/* 0794 */ lw     $gp, 0x74($sp)
.L798:
/* 0798 */ lw     $t9, GOT_text($gp)
/* 079C */ or     $a0, $s5, $zero
/* 07A0 */ or     $a1, $s0, $zero
/* 07A4 */ addiu  $t9, $t9, %lo(animseqFollowPath)
/* 07A8 */ jalr   $t9
/* 07AC */ nop
/* 07B0 */ lb     $t7, 0x86($s0)
/* 07B4 */ addiu  $at, $zero, 0x1
/* 07B8 */ lw     $gp, 0x74($sp)
/* 07BC */ bnel   $t7, $at, .L7E4
/* 07C0 */ lh     $t8, 0x0($s5)
/* 07C4 */ lw     $t9, GOT_text($gp)
/* 07C8 */ or     $a0, $s5, $zero
/* 07CC */ lw     $a1, 0xCC($sp)
/* 07D0 */ addiu  $t9, $t9, %lo(animseqSnapToGround)
/* 07D4 */ jalr   $t9
/* 07D8 */ nop
/* 07DC */ lw     $gp, 0x74($sp)
/* 07E0 */ lh     $t8, 0x0($s5)
.L7E4:
/* 07E4 */ lh     $t9, 0x1A($s0)
/* 07E8 */ or     $a0, $s5, $zero
/* 07EC */ or     $a2, $s0, $zero
/* 07F0 */ addu   $t1, $t8, $t9
/* 07F4 */ lw     $t9, GOT_text($gp)
/* 07F8 */ sh     $t1, 0x0($s5)
/* 07FC */ lw     $a1, 0xD0($sp)
/* 0800 */ addiu  $t9, $t9, %lo(animseqPlaceObject)
/* 0804 */ jalr   $t9
/* 0808 */ nop
/* 080C */ lw     $v0, 0x0($s0)
/* 0810 */ lw     $gp, 0x74($sp)
/* 0814 */ beqz   $v0, .L870
/* 0818 */ nop
/* 081C */ lh     $t2, 0xB4($v0)
/* 0820 */ addiu  $at, $zero, -0x1
/* 0824 */ beq    $t2, $at, .L870
/* 0828 */ nop
/* 082C */ lw     $t4, GOT_bss($gp)
/* 0830 */ lb     $t0, 0x63($s0)
/* 0834 */ addiu  $t4, $t4, %lo(bss_3A8)
/* 0838 */ addu   $t3, $t0, $t4
/* 083C */ lbu    $t5, 0x0($t3)
/* 0840 */ andi   $t6, $t5, 0x10
/* 0844 */ bnez   $t6, .L870
/* 0848 */ nop
/* 084C */ lw     $t7, GOT_gDLL_camcontrol($gp)
/* 0850 */ addiu  $a0, $zero, 0x1E
/* 0854 */ addiu  $a1, $zero, 0x1
/* 0858 */ lw     $t7, 0x0($t7)
/* 085C */ lw     $t8, 0x0($t7)
/* 0860 */ lw     $t9, 0x58($t8)  # gDLL_camcontrol[21]
/* 0864 */ jalr   $t9
/* 0868 */ nop
/* 086C */ lw     $gp, 0x74($sp)
.L870:
/* 0870 */ b      .L15B4
/* 0874 */ or     $v0, $zero, $zero
.L878:
/* 0878 */ lbu    $t1, 0x8B($s0)
.L87C:
/* 087C */ addiu  $at, $zero, 0x3
/* 0880 */ bne    $t1, $at, .L8B4
/* 0884 */ nop
/* 0888 */ lw     $t2, 0x0($s0)
/* 088C */ lw     $t0, 0xD0($sp)
/* 0890 */ beqz   $t2, .L8AC
/* 0894 */ nop
/* 0898 */ sw     $s5, 0xC0($t0)
/* 089C */ lw     $t4, 0xD0($sp)
/* 08A0 */ lhu    $t3, 0xB0($t4)
/* 08A4 */ ori    $t5, $t3, 0x1000
/* 08A8 */ sh     $t5, 0xB0($t4)
.L8AC:
/* 08AC */ b      .L15B4
/* 08B0 */ or     $v0, $zero, $zero
.L8B4:
/* 08B4 */ lw     $t6, GOT_bss($gp)
/* 08B8 */ lb     $v1, 0x63($s0)
/* 08BC */ addiu  $at, $zero, 0x1
/* 08C0 */ addiu  $t6, $t6, %lo(bss_490)
/* 08C4 */ addu   $t7, $v1, $t6
/* 08C8 */ lbu    $t8, 0x0($t7)
/* 08CC */ bne    $t8, $at, .L914
/* 08D0 */ nop
/* 08D4 */ lw     $t1, GOT_bss($gp)
/* 08D8 */ sll    $t9, $v1, 1
/* 08DC */ or     $a0, $s5, $zero
/* 08E0 */ addiu  $t1, $t1, %lo(bss_2B8)
/* 08E4 */ addu   $t2, $t9, $t1
/* 08E8 */ lh     $t0, 0x0($t2)
/* 08EC */ lw     $t9, GOT_text($gp)
/* 08F0 */ or     $a2, $s0, $zero
/* 08F4 */ sh     $t0, 0x64($s0)
/* 08F8 */ lh     $t3, 0x64($s0)
/* 08FC */ addiu  $t9, $t9, %lo(animseqFindEvent)
/* 0900 */ sh     $t3, 0x66($s0)
/* 0904 */ jalr   $t9
/* 0908 */ lw     $a1, 0xD0($sp)
/* 090C */ b      .L92C
/* 0910 */ lw     $gp, 0x74($sp)
.L914:
/* 0914 */ lw     $t4, GOT_bss($gp)
/* 0918 */ sll    $t5, $v1, 1
/* 091C */ addiu  $t4, $t4, %lo(bss_1F8)
/* 0920 */ addu   $t6, $t5, $t4
/* 0924 */ lh     $t7, 0x0($t6)
/* 0928 */ sh     $t7, 0x64($s0)
.L92C:
/* 092C */ lw     $t9, GOT_text($gp)
/* 0930 */ or     $a0, $s0, $zero
/* 0934 */ lw     $a1, 0xDC($sp)
/* 0938 */ addiu  $t9, $t9, %lo(animseqUpdateSounds)
/* 093C */ jalr   $t9
/* 0940 */ nop
/* 0944 */ lw     $gp, 0x74($sp)
/* 0948 */ mtc1   $zero, $f22
/* 094C */ lwc1   $f30, 0x9C($sp)
/* 0950 */ lw     $at, GOT_bss($gp)
/* 0954 */ lwc1   $f28, 0x98($sp)
/* 0958 */ addiu  $fp, $zero, 0xF
/* 095C */ sb     $zero, %lo(bss_33)($at)
/* 0960 */ lui    $at, 0x3F80
/* 0964 */ mtc1   $at, $f20
/* 0968 */ addiu  $s7, $sp, 0xBC
/* 096C */ addiu  $s6, $sp, 0xD0
.L970:
/* 0970 */ lw     $at, GOT_bss($gp)
/* 0974 */ sb     $zero, %lo(bss_88)($at)
/* 0978 */ lbu    $t8, 0x8B($s0)
/* 097C */ bnel   $t8, $zero, .L994
/* 0980 */ sw     $s5, 0xD0($sp)
/* 0984 */ sb     $zero, 0x36($s5)
/* 0988 */ b      .L15B4
/* 098C */ addiu  $v0, $zero, 0x1
/* 0990 */ sw     $s5, 0xD0($sp)
.L994:
/* 0994 */ lw     $v0, 0x0($s0)
/* 0998 */ beql   $v0, $zero, .L9C0
/* 099C */ lb     $t3, 0x87($s0)
/* 09A0 */ sw     $v0, 0xD0($sp)
/* 09A4 */ sw     $s5, 0xC0($v0)
/* 09A8 */ lw     $t1, 0xD0($sp)
/* 09AC */ lhu    $t2, 0xB0($t1)
/* 09B0 */ ori    $t0, $t2, 0x1000
/* 09B4 */ b      .L9E0
/* 09B8 */ sh     $t0, 0xB0($t1)
/* 09BC */ lb     $t3, 0x87($s0)
.L9C0:
/* 09C0 */ bnez   $t3, .L9E0
/* 09C4 */ nop
/* 09C8 */ lb     $t5, 0x62($s0)
/* 09CC */ addiu  $t4, $zero, -0x1
/* 09D0 */ slti   $at, $t5, 0x4
/* 09D4 */ beqz   $at, .L9E0
/* 09D8 */ nop
/* 09DC */ sb     $t4, 0x62($s0)
.L9E0:
/* 09E0 */ lw     $t6, GOT_bss($gp)
/* 09E4 */ lb     $v1, 0x63($s0)
/* 09E8 */ addiu  $t6, $t6, %lo(bss_A8)
/* 09EC */ addu   $t7, $v1, $t6
/* 09F0 */ lb     $t8, 0x0($t7)
/* 09F4 */ beql   $t8, $zero, .LA60
/* 09F8 */ lw     $t5, 0xD0($sp)
/* 09FC */ lw     $t9, GOT_bss($gp)
/* 0A00 */ or     $a2, $s0, $zero
/* 0A04 */ addiu  $a3, $zero, 0x1
/* 0A08 */ addiu  $t9, $t9, %lo(bss_1C8)
/* 0A0C */ addu   $t2, $v1, $t9
/* 0A10 */ lb     $a0, 0x0($t2)
/* 0A14 */ beql   $a0, $zero, .LA60
/* 0A18 */ lw     $t5, 0xD0($sp)
/* 0A1C */ lh     $t0, 0x64($s0)
/* 0A20 */ subu   $t1, $t0, $a0
/* 0A24 */ sh     $t1, 0x64($s0)
/* 0A28 */ lh     $v0, 0x64($s0)
/* 0A2C */ or     $a0, $s5, $zero
/* 0A30 */ bgez   $v0, .LA40
/* 0A34 */ nop
/* 0A38 */ sh     $zero, 0x64($s0)
/* 0A3C */ lh     $v0, 0x64($s0)
.LA40:
/* 0A40 */ lw     $t9, GOT_text($gp)
/* 0A44 */ addiu  $t3, $v0, -0x1
/* 0A48 */ sh     $t3, 0x66($s0)
/* 0A4C */ addiu  $t9, $t9, %lo(animseqSkipTo)
/* 0A50 */ jalr   $t9
/* 0A54 */ lw     $a1, 0xD0($sp)
/* 0A58 */ lw     $gp, 0x74($sp)
/* 0A5C */ lw     $t5, 0xD0($sp)
.LA60:
/* 0A60 */ lw     $at, GOT_bss($gp)
/* 0A64 */ or     $a1, $s5, $zero
/* 0A68 */ beq    $t5, $s5, .LAA8
/* 0A6C */ sb     $zero, %lo(bss_5CC)($at)
/* 0A70 */ lw     $t6, GOT_bss($gp)
/* 0A74 */ lb     $t4, 0x63($s0)
/* 0A78 */ lw     $t9, GOT_text($gp)
/* 0A7C */ addiu  $t6, $t6, %lo(bss_A8)
/* 0A80 */ addu   $t7, $t4, $t6
/* 0A84 */ addiu  $t9, $t9, %lo(animseqAnimateObject)
/* 0A88 */ lb     $a3, 0x0($t7)
/* 0A8C */ or     $a0, $t5, $zero
/* 0A90 */ jalr   $t9
/* 0A94 */ or     $a2, $s0, $zero
/* 0A98 */ lw     $gp, 0x74($sp)
/* 0A9C */ addiu  $t8, $zero, 0x1
/* 0AA0 */ lw     $at, GOT_bss($gp)
/* 0AA4 */ sb     $t8, %lo(bss_5CC)($at)
.LAA8:
/* 0AA8 */ lw     $t9, GOT_text($gp)
/* 0AAC */ or     $a0, $s5, $zero
/* 0AB0 */ lw     $a1, 0xD0($sp)
/* 0AB4 */ addiu  $t9, $t9, %lo(animseqApplyRequests)
/* 0AB8 */ jalr   $t9
/* 0ABC */ or     $a2, $s0, $zero
/* 0AC0 */ lbu    $t9, 0x8B($s0)
/* 0AC4 */ addiu  $at, $zero, 0x2
/* 0AC8 */ lw     $gp, 0x74($sp)
/* 0ACC */ bne    $t9, $at, .LB00
/* 0AD0 */ nop
/* 0AD4 */ lw     $t9, GOT_text($gp)
/* 0AD8 */ or     $a0, $s5, $zero
/* 0ADC */ or     $a1, $s6, $zero
/* 0AE0 */ addiu  $t9, $t9, %lo(animseqStart)
/* 0AE4 */ or     $a2, $s0, $zero
/* 0AE8 */ lw     $a3, 0xCC($sp)
/* 0AEC */ jalr   $t9
/* 0AF0 */ sw     $s7, 0x10($sp)
/* 0AF4 */ lw     $gp, 0x74($sp)
/* 0AF8 */ b      .L15B4
/* 0AFC */ or     $v0, $zero, $zero
.LB00:
/* 0B00 */ lw     $t0, GOT_bss($gp)
/* 0B04 */ lb     $t2, 0x63($s0)
/* 0B08 */ addiu  $v1, $zero, 0x1
/* 0B0C */ addiu  $t0, $t0, %lo(bss_A8)
/* 0B10 */ addu   $t1, $t2, $t0
/* 0B14 */ lb     $v0, 0x0($t1)
/* 0B18 */ addiu  $at, $zero, 0x2
/* 0B1C */ bne    $v1, $v0, .LB2C
/* 0B20 */ nop
/* 0B24 */ b      .LB8C
/* 0B28 */ sw     $zero, 0xDC($sp)
.LB2C:
/* 0B2C */ bnel   $v0, $at, .LB4C
/* 0B30 */ addiu  $at, $zero, 0x3
/* 0B34 */ lh     $t3, 0x68($s0)
/* 0B38 */ lw     $at, GOT_bss($gp)
/* 0B3C */ sh     $t3, 0x64($s0)
/* 0B40 */ b      .LB8C
/* 0B44 */ sb     $v1, %lo(bss_89)($at)
/* 0B48 */ addiu  $at, $zero, 0x3
.LB4C:
/* 0B4C */ bnel   $v0, $at, .LB90
/* 0B50 */ lw     $v0, 0x0($s0)
/* 0B54 */ lw     $t9, GOT_text($gp)
/* 0B58 */ or     $a0, $s0, $zero
/* 0B5C */ or     $a1, $s5, $zero
/* 0B60 */ addiu  $t9, $t9, %lo(animseqFindCondition)
/* 0B64 */ jalr   $t9
/* 0B68 */ nop
/* 0B6C */ bltz   $v0, .LB8C
/* 0B70 */ lw     $gp, 0x74($sp)
/* 0B74 */ lw     $at, GOT_bss($gp)
/* 0B78 */ addiu  $t5, $zero, 0x1
/* 0B7C */ sb     $t5, %lo(bss_33)($at)
/* 0B80 */ sh     $v0, 0x64($s0)
/* 0B84 */ lh     $t4, 0x64($s0)
/* 0B88 */ sh     $t4, 0x66($s0)
.LB8C:
/* 0B8C */ lw     $v0, 0x0($s0)
.LB90:
/* 0B90 */ lb     $v1, 0x63($s0)
/* 0B94 */ beqz   $v0, .LBF0
/* 0B98 */ nop
/* 0B9C */ lh     $t6, 0xB4($v0)
/* 0BA0 */ addiu  $at, $zero, -0x1
/* 0BA4 */ beq    $t6, $at, .LBF0
/* 0BA8 */ nop
/* 0BAC */ lw     $t7, GOT_bss($gp)
/* 0BB0 */ addiu  $t7, $t7, %lo(bss_3A8)
/* 0BB4 */ addu   $t8, $v1, $t7
/* 0BB8 */ lbu    $t9, 0x0($t8)
/* 0BBC */ andi   $t2, $t9, 0x10
/* 0BC0 */ bnez   $t2, .LBF0
/* 0BC4 */ nop
/* 0BC8 */ lw     $t0, GOT_gDLL_camcontrol($gp)
/* 0BCC */ addiu  $a0, $zero, 0x1E
/* 0BD0 */ addiu  $a1, $zero, 0x1
/* 0BD4 */ lw     $t0, 0x0($t0)
/* 0BD8 */ lw     $t1, 0x0($t0)
/* 0BDC */ lw     $t9, 0x58($t1)  # gDLL_camcontrol[21]
/* 0BE0 */ jalr   $t9
/* 0BE4 */ nop
/* 0BE8 */ lw     $gp, 0x74($sp)
/* 0BEC */ lb     $v1, 0x63($s0)
.LBF0:
/* 0BF0 */ lw     $t3, GOT_bss($gp)
/* 0BF4 */ addiu  $t3, $t3, %lo(bss_378)
/* 0BF8 */ addu   $t5, $v1, $t3
/* 0BFC */ lbu    $t4, 0x0($t5)
/* 0C00 */ beql   $t4, $zero, .LC24
/* 0C04 */ lb     $v0, 0x88($s0)
/* 0C08 */ lw     $t7, GOT_bss($gp)
/* 0C0C */ sll    $t6, $v1, 1
/* 0C10 */ addiu  $t7, $t7, %lo(bss_318)
/* 0C14 */ addu   $t8, $t6, $t7
/* 0C18 */ lh     $t2, 0x0($t8)
/* 0C1C */ sh     $t2, 0x1A($s0)
/* 0C20 */ lb     $v0, 0x88($s0)
.LC24:
/* 0C24 */ beql   $v0, $zero, .LC7C
/* 0C28 */ lh     $t4, 0x64($s0)
/* 0C2C */ lw     $t9, GOT_text($gp)
/* 0C30 */ addiu  $a0, $v0, -0x1
/* 0C34 */ or     $a1, $s0, $zero
/* 0C38 */ addiu  $t9, $t9, %lo(animseqCheckCondition)
/* 0C3C */ jalr   $t9
/* 0C40 */ lw     $a2, 0xCC($sp)
/* 0C44 */ bnez   $v0, .LC54
/* 0C48 */ lw     $gp, 0x74($sp)
/* 0C4C */ b      .LC78
/* 0C50 */ sb     $zero, 0x88($s0)
.LC54:
/* 0C54 */ lb     $t1, 0x63($s0)
/* 0C58 */ lw     $t3, GOT_bss($gp)
/* 0C5C */ lh     $t0, 0x64($s0)
/* 0C60 */ sll    $t9, $t1, 1
/* 0C64 */ addiu  $t3, $t3, %lo(bss_258)
/* 0C68 */ addu   $t5, $t9, $t3
/* 0C6C */ or     $v0, $zero, $zero
/* 0C70 */ b      .L15B4
/* 0C74 */ sh     $t0, 0x0($t5)
.LC78:
/* 0C78 */ lh     $t4, 0x64($s0)
.LC7C:
/* 0C7C */ lw     $t6, 0xDC($sp)
/* 0C80 */ lh     $v1, 0x68($s0)
/* 0C84 */ or     $s4, $zero, $zero
/* 0C88 */ addu   $t7, $t4, $t6
/* 0C8C */ sh     $t7, 0x64($s0)
/* 0C90 */ lh     $v0, 0x64($s0)
/* 0C94 */ or     $a0, $s5, $zero
/* 0C98 */ or     $a2, $s0, $zero
/* 0C9C */ slt    $at, $v1, $v0
/* 0CA0 */ beqz   $at, .LCB0
/* 0CA4 */ nop
/* 0CA8 */ sh     $v1, 0x64($s0)
/* 0CAC */ lh     $v0, 0x64($s0)
.LCB0:
/* 0CB0 */ lw     $t9, GOT_text($gp)
/* 0CB4 */ or     $s3, $v0, $zero
/* 0CB8 */ lw     $a1, 0xD0($sp)
/* 0CBC */ addiu  $t9, $t9, %lo(animseqApplyCurves)
/* 0CC0 */ jalr   $t9
/* 0CC4 */ or     $a3, $v0, $zero
/* 0CC8 */ lwc1   $f8, 0xC($s5)
/* 0CCC */ lwc1   $f10, 0x4($s0)
/* 0CD0 */ lw     $gp, 0x74($sp)
/* 0CD4 */ lwc1   $f18, 0x10($s5)
/* 0CD8 */ add.s  $f16, $f8, $f10
/* 0CDC */ lwc1   $f8, 0x14($s5)
/* 0CE0 */ lh     $t8, 0x4($s5)
/* 0CE4 */ lh     $t9, 0x2($s5)
/* 0CE8 */ swc1   $f16, 0xC($s5)
/* 0CEC */ lwc1   $f4, 0x8($s0)
/* 0CF0 */ lh     $t5, 0x0($s5)
/* 0CF4 */ lw     $at, GOT_bss($gp)
/* 0CF8 */ add.s  $f6, $f18, $f4
/* 0CFC */ swc1   $f6, 0x10($s5)
/* 0D00 */ lwc1   $f10, 0xC($s0)
/* 0D04 */ add.s  $f16, $f8, $f10
/* 0D08 */ swc1   $f16, 0x14($s5)
/* 0D0C */ lh     $t2, 0x18($s0)
/* 0D10 */ addu   $t1, $t8, $t2
/* 0D14 */ sh     $t1, 0x4($s5)
/* 0D18 */ lh     $t3, 0x16($s0)
/* 0D1C */ addu   $t0, $t9, $t3
/* 0D20 */ sh     $t0, 0x2($s5)
/* 0D24 */ lh     $t4, 0x14($s0)
/* 0D28 */ addu   $t6, $t5, $t4
/* 0D2C */ sh     $t6, 0x0($s5)
/* 0D30 */ lw     $t7, 0xD0($sp)
/* 0D34 */ lb     $t2, 0xAD($t7)
/* 0D38 */ lw     $t8, 0x7C($t7)
/* 0D3C */ sll    $t1, $t2, 2
/* 0D40 */ addu   $t9, $t8, $t1
/* 0D44 */ lw     $t3, 0x0($t9)
/* 0D48 */ sw     $zero, %lo(bss_690)($at)
/* 0D4C */ beqz   $t3, .LDA4
/* 0D50 */ sw     $t3, 0xBC($sp)
/* 0D54 */ lw     $t9, GOT_text($gp)
/* 0D58 */ or     $a0, $s0, $zero
/* 0D5C */ addiu  $a1, $zero, 0xD
/* 0D60 */ addiu  $t9, $t9, %lo(animseqGetCurve)
/* 0D64 */ jalr   $t9
/* 0D68 */ lh     $a2, 0x66($s0)
/* 0D6C */ lw     $gp, 0x74($sp)
/* 0D70 */ lw     $t0, 0xCC($sp)
/* 0D74 */ or     $a0, $s0, $zero
/* 0D78 */ lw     $t9, GOT_text($gp)
/* 0D7C */ lwc1   $f18, 0x8($t0)
/* 0D80 */ addiu  $a1, $zero, 0xB
/* 0D84 */ addiu  $t9, $t9, %lo(animseqGetCurve)
/* 0D88 */ lh     $a2, 0x66($s0)
/* 0D8C */ jalr   $t9
/* 0D90 */ add.s  $f30, $f0, $f18
/* 0D94 */ lw     $t5, 0xCC($sp)
/* 0D98 */ lw     $gp, 0x74($sp)
/* 0D9C */ lwc1   $f4, 0x10($t5)
/* 0DA0 */ add.s  $f28, $f0, $f4
.LDA4:
/* 0DA4 */ lh     $t4, 0x66($s0)
/* 0DA8 */ sh     $t4, 0x64($s0)
/* 0DAC */ lh     $v0, 0x64($s0)
/* 0DB0 */ slt    $at, $v0, $s3
/* 0DB4 */ beql   $at, $zero, .L11CC
/* 0DB8 */ or     $s1, $s0, $zero
.LDBC:
/* 0DBC */ lw     $t9, GOT_text($gp)
/* 0DC0 */ addiu  $t6, $v0, 0x1
/* 0DC4 */ sh     $t6, 0x64($s0)
/* 0DC8 */ addiu  $t9, $t9, %lo(animseqGetCurve)
/* 0DCC */ lh     $a2, 0x64($s0)
/* 0DD0 */ or     $a0, $s0, $zero
/* 0DD4 */ addiu  $a1, $zero, 0xD
/* 0DD8 */ jalr   $t9
/* 0DDC */ or     $s1, $zero, $zero
/* 0DE0 */ lw     $gp, 0x74($sp)
/* 0DE4 */ lw     $t7, 0xCC($sp)
/* 0DE8 */ or     $a0, $s0, $zero
/* 0DEC */ lw     $t9, GOT_text($gp)
/* 0DF0 */ lwc1   $f6, 0x8($t7)
/* 0DF4 */ addiu  $a1, $zero, 0xB
/* 0DF8 */ addiu  $t9, $t9, %lo(animseqGetCurve)
/* 0DFC */ lh     $a2, 0x64($s0)
/* 0E00 */ jalr   $t9
/* 0E04 */ add.s  $f26, $f0, $f6
/* 0E08 */ lw     $t2, 0xCC($sp)
/* 0E0C */ lh     $v0, 0x64($s0)
/* 0E10 */ lw     $gp, 0x74($sp)
/* 0E14 */ lwc1   $f8, 0x10($t2)
/* 0E18 */ blez   $v0, .L10B0
/* 0E1C */ add.s  $f24, $f0, $f8
/* 0E20 */ lh     $t8, 0x7A($s0)
/* 0E24 */ andi   $t1, $t8, 0x4
/* 0E28 */ beql   $t1, $zero, .L10B4
/* 0E2C */ lh     $v0, 0x72($s0)
/* 0E30 */ lb     $t9, 0x84($s0)
/* 0E34 */ addiu  $at, $zero, 0x1
/* 0E38 */ bne    $t9, $at, .LED0
/* 0E3C */ nop
/* 0E40 */ lb     $t3, 0x87($s0)
/* 0E44 */ lw     $t0, 0xBC($sp)
/* 0E48 */ bnez   $t3, .LED0
/* 0E4C */ nop
/* 0E50 */ beqz   $t0, .LED0
/* 0E54 */ nop
/* 0E58 */ sub.s  $f0, $f26, $f30
/* 0E5C */ lw     $t9, GOT_sqrtf($gp)
/* 0E60 */ sub.s  $f2, $f24, $f28
/* 0E64 */ mul.s  $f10, $f0, $f0
/* 0E68 */ nop
/* 0E6C */ mul.s  $f16, $f2, $f2
/* 0E70 */ jalr   $t9
/* 0E74 */ add.s  $f12, $f10, $f16
/* 0E78 */ lw     $gp, 0x74($sp)
/* 0E7C */ mfc1   $a1, $f0
/* 0E80 */ lw     $a0, 0xD0($sp)
/* 0E84 */ lw     $t9, GOT_objCalcAnimSpeed($gp)
/* 0E88 */ addiu  $a2, $sp, 0xB4
/* 0E8C */ jalr   $t9
/* 0E90 */ nop
/* 0E94 */ bnez   $v0, .LEFC
/* 0E98 */ lw     $gp, 0x74($sp)
/* 0E9C */ lw     $t9, GOT_text($gp)
/* 0EA0 */ lh     $a2, 0x64($s0)
/* 0EA4 */ or     $a0, $s0, $zero
/* 0EA8 */ addiu  $t9, $t9, %lo(animseqGetCurve)
/* 0EAC */ addiu  $a1, $zero, 0x9
/* 0EB0 */ jalr   $t9
/* 0EB4 */ addiu  $a2, $a2, -0x1
/* 0EB8 */ lw     $gp, 0x74($sp)
/* 0EBC */ lw     $at, GOT_ro($gp)
/* 0EC0 */ lwc1   $f18, %lo(ro_E0)($at)
/* 0EC4 */ mul.s  $f4, $f0, $f18
/* 0EC8 */ b      .LEFC
/* 0ECC */ swc1   $f4, 0xB4($sp)
.LED0:
/* 0ED0 */ lw     $t9, GOT_text($gp)
/* 0ED4 */ or     $a0, $s0, $zero
/* 0ED8 */ addiu  $a1, $zero, 0x9
/* 0EDC */ addiu  $t9, $t9, %lo(animseqGetCurve)
/* 0EE0 */ jalr   $t9
/* 0EE4 */ addiu  $a2, $v0, -0x1
/* 0EE8 */ lw     $gp, 0x74($sp)
/* 0EEC */ lw     $at, GOT_ro($gp)
/* 0EF0 */ lwc1   $f6, %lo(ro_E4)($at)
/* 0EF4 */ mul.s  $f8, $f0, $f6
/* 0EF8 */ swc1   $f8, 0xB4($sp)
.LEFC:
/* 0EFC */ lw     $t5, 0xBC($sp)
/* 0F00 */ lw     $a0, 0xD0($sp)
/* 0F04 */ lw     $t1, 0xD0($sp)
/* 0F08 */ beqz   $t5, .L1034
/* 0F0C */ lwc1   $f4, 0xB4($sp)
/* 0F10 */ lw     $t9, GOT_objAdvanceAnim($gp)
/* 0F14 */ mfc1   $a2, $f20
/* 0F18 */ addiu  $s2, $s0, 0xFC
/* 0F1C */ or     $a3, $s2, $zero
/* 0F20 */ jalr   $t9
/* 0F24 */ lw     $a1, 0xB4($sp)
/* 0F28 */ lw     $gp, 0x74($sp)
/* 0F2C */ mfc1   $a1, $f20
/* 0F30 */ lw     $a0, 0xD0($sp)
/* 0F34 */ lw     $t9, GOT_objHandleAnimEvents($gp)
/* 0F38 */ or     $a2, $s2, $zero
/* 0F3C */ or     $a3, $zero, $zero
/* 0F40 */ jalr   $t9
/* 0F44 */ nop
/* 0F48 */ lw     $a1, 0x30($s0)
/* 0F4C */ lw     $gp, 0x74($sp)
/* 0F50 */ lw     $t4, 0xBC($sp)
/* 0F54 */ beqz   $a1, .LF84
/* 0F58 */ nop
/* 0F5C */ lw     $t6, 0x0($t4)
/* 0F60 */ lbu    $t7, 0x71($t6)
/* 0F64 */ andi   $t2, $t7, 0x1
/* 0F68 */ beqz   $t2, .LF84
/* 0F6C */ nop
/* 0F70 */ lw     $t9, GOT_objLipSync($gp)
/* 0F74 */ lw     $a0, 0xD0($sp)
/* 0F78 */ jalr   $t9
/* 0F7C */ nop
/* 0F80 */ lw     $gp, 0x74($sp)
.LF84:
/* 0F84 */ lw     $t9, GOT_modelTickMorphs($gp)
/* 0F88 */ mfc1   $a1, $f20
/* 0F8C */ lw     $a0, 0xBC($sp)
/* 0F90 */ jalr   $t9
/* 0F94 */ nop
/* 0F98 */ lwc1   $f12, 0x20($s0)
/* 0F9C */ lw     $gp, 0x74($sp)
/* 0FA0 */ c.lt.s $f22, $f12
/* 0FA4 */ nop
/* 0FA8 */ bc1fl  .L10B4
/* 0FAC */ lh     $v0, 0x72($s0)
/* 0FB0 */ lh     $t8, 0xE2($s0)
/* 0FB4 */ or     $a0, $s0, $zero
/* 0FB8 */ lui    $at, 0x4100
/* 0FBC */ beql   $t8, $zero, .LFF0
/* 0FC0 */ mtc1   $at, $f2
/* 0FC4 */ lw     $t9, GOT_text($gp)
/* 0FC8 */ lh     $a2, 0x64($s0)
/* 0FCC */ addiu  $a1, $zero, 0xA
/* 0FD0 */ addiu  $t9, $t9, %lo(animseqGetCurve)
/* 0FD4 */ jalr   $t9
/* 0FD8 */ addiu  $a2, $a2, -0x1
/* 0FDC */ lw     $gp, 0x74($sp)
/* 0FE0 */ mov.s  $f2, $f0
/* 0FE4 */ b      .LFF4
/* 0FE8 */ lwc1   $f12, 0x20($s0)
/* 0FEC */ mtc1   $at, $f2
.LFF0:
/* 0FF0 */ nop
.LFF4:
/* 0FF4 */ c.lt.s $f2, $f20
/* 0FF8 */ nop
/* 0FFC */ bc1fl  .L100C
/* 1000 */ div.s  $f2, $f20, $f2
/* 1004 */ mov.s  $f2, $f20
/* 1008 */ div.s  $f2, $f20, $f2
.L100C:
/* 100C */ sub.s  $f10, $f12, $f2
/* 1010 */ swc1   $f10, 0x20($s0)
/* 1014 */ lwc1   $f16, 0x20($s0)
/* 1018 */ c.lt.s $f16, $f22
/* 101C */ nop
/* 1020 */ bc1fl  .L10B4
/* 1024 */ lh     $v0, 0x72($s0)
/* 1028 */ swc1   $f22, 0x20($s0)
/* 102C */ b      .L10B4
/* 1030 */ lh     $v0, 0x72($s0)
.L1034:
/* 1034 */ lwc1   $f18, 0x98($t1)
/* 1038 */ add.s  $f6, $f18, $f4
/* 103C */ swc1   $f6, 0x98($t1)
/* 1040 */ lw     $t9, 0xD0($sp)
/* 1044 */ lwc1   $f0, 0x98($t9)
/* 1048 */ c.lt.s $f20, $f0
/* 104C */ nop
/* 1050 */ bc1fl  .L1080
/* 1054 */ c.lt.s $f0, $f22
/* 1058 */ sub.s  $f8, $f0, $f20
.L105C:
/* 105C */ lw     $t3, 0xD0($sp)
/* 1060 */ swc1   $f8, 0x98($t3)
/* 1064 */ lw     $t0, 0xD0($sp)
/* 1068 */ lwc1   $f0, 0x98($t0)
/* 106C */ c.lt.s $f20, $f0
/* 1070 */ nop
/* 1074 */ bc1tl  .L105C
/* 1078 */ sub.s  $f8, $f0, $f20
/* 107C */ c.lt.s $f0, $f22
.L1080:
/* 1080 */ nop
/* 1084 */ bc1fl  .L10B4
/* 1088 */ lh     $v0, 0x72($s0)
/* 108C */ add.s  $f10, $f0, $f20
.L1090:
/* 1090 */ lw     $t5, 0xD0($sp)
/* 1094 */ swc1   $f10, 0x98($t5)
/* 1098 */ lw     $t4, 0xD0($sp)
/* 109C */ lwc1   $f0, 0x98($t4)
/* 10A0 */ c.lt.s $f0, $f22
/* 10A4 */ nop
/* 10A8 */ bc1tl  .L1090
/* 10AC */ add.s  $f10, $f0, $f20
.L10B0:
/* 10B0 */ lh     $v0, 0x72($s0)
.L10B4:
/* 10B4 */ lh     $t6, 0x6E($s0)
/* 10B8 */ mov.s  $f30, $f26
/* 10BC */ mov.s  $f28, $f24
/* 10C0 */ slt    $at, $v0, $t6
/* 10C4 */ beql   $at, $zero, .L11BC
/* 10C8 */ lh     $v0, 0x64($s0)
/* 10CC */ lw     $t7, 0xA0($s0)
.L10D0:
/* 10D0 */ sll    $t2, $v0, 2
/* 10D4 */ addu   $t8, $t7, $t2
/* 10D8 */ sw     $t8, 0xB8($sp)
/* 10DC */ lb     $v1, 0x0($t8)
/* 10E0 */ bnel   $v1, $zero, .L111C
/* 10E4 */ lh     $v0, 0x74($s0)
/* 10E8 */ lh     $v0, 0x2($t8)
/* 10EC */ lh     $t9, 0x64($s0)
/* 10F0 */ slt    $at, $t9, $v0
/* 10F4 */ bnez   $at, .L1110
/* 10F8 */ nop
/* 10FC */ lh     $t3, 0x72($s0)
/* 1100 */ sh     $v0, 0x74($s0)
/* 1104 */ addiu  $t0, $t3, 0x1
/* 1108 */ b      .L119C
/* 110C */ sh     $t0, 0x72($s0)
.L1110:
/* 1110 */ b      .L119C
/* 1114 */ addiu  $s1, $zero, 0x1
/* 1118 */ lh     $v0, 0x74($s0)
.L111C:
/* 111C */ lh     $t5, 0x64($s0)
/* 1120 */ or     $a0, $s5, $zero
/* 1124 */ addiu  $a2, $sp, 0xB8
/* 1128 */ slt    $at, $t5, $v0
/* 112C */ bnel   $at, $zero, .L119C
/* 1130 */ addiu  $s1, $zero, 0x1
/* 1134 */ beq    $fp, $v1, .L1148
/* 1138 */ lw     $t4, 0xB8($sp)
/* 113C */ lbu    $t6, 0x1($t4)
/* 1140 */ addu   $t7, $v0, $t6
/* 1144 */ sh     $t7, 0x74($s0)
.L1148:
/* 1148 */ lh     $t2, 0x72($s0)
/* 114C */ lw     $t9, GOT_text($gp)
/* 1150 */ or     $a3, $zero, $zero
/* 1154 */ addiu  $t8, $t2, 0x1
/* 1158 */ sh     $t8, 0x72($s0)
/* 115C */ addiu  $t9, $t9, %lo(animseqDoEvent)
/* 1160 */ sw     $zero, 0x10($sp)
/* 1164 */ jalr   $t9
/* 1168 */ lw     $a1, 0xBC($sp)
/* 116C */ beqz   $v0, .L1178
/* 1170 */ lw     $gp, 0x74($sp)
/* 1174 */ lh     $s3, 0x64($s0)
.L1178:
/* 1178 */ lw     $t9, GOT_text($gp)
/* 117C */ or     $a0, $s5, $zero
/* 1180 */ or     $a1, $s6, $zero
/* 1184 */ addiu  $t9, $t9, %lo(animseqGetActor)
/* 1188 */ jalr   $t9
/* 118C */ or     $a2, $s7, $zero
/* 1190 */ b      .L119C
/* 1194 */ lw     $gp, 0x74($sp)
/* 1198 */ addiu  $s1, $zero, 0x1
.L119C:
/* 119C */ bnel   $s1, $zero, .L11BC
/* 11A0 */ lh     $v0, 0x64($s0)
/* 11A4 */ lh     $v0, 0x72($s0)
/* 11A8 */ lh     $t1, 0x6E($s0)
/* 11AC */ slt    $at, $v0, $t1
/* 11B0 */ bnel   $at, $zero, .L10D0
/* 11B4 */ lw     $t7, 0xA0($s0)
/* 11B8 */ lh     $v0, 0x64($s0)
.L11BC:
/* 11BC */ slt    $at, $v0, $s3
/* 11C0 */ bnez   $at, .LDBC
/* 11C4 */ nop
/* 11C8 */ or     $s1, $s0, $zero
.L11CC:
/* 11CC */ lbu    $v0, 0x138($s1)
/* 11D0 */ beql   $v0, $zero, .L1258
/* 11D4 */ addiu  $s4, $s4, 0x1
/* 11D8 */ lw     $t9, GOT_text($gp)
/* 11DC */ or     $a0, $s5, $zero
/* 11E0 */ or     $a1, $v0, $zero
/* 11E4 */ addiu  $t9, $t9, %lo(animseqCheckButton)
/* 11E8 */ jalr   $t9
/* 11EC */ or     $a2, $s0, $zero
/* 11F0 */ beqz   $v0, .L1254
/* 11F4 */ lw     $gp, 0x74($sp)
/* 11F8 */ lw     $at, GOT_bss($gp)
/* 11FC */ addiu  $t9, $zero, 0x1
/* 1200 */ sll    $t3, $s4, 1
/* 1204 */ addu   $t0, $s0, $t3
/* 1208 */ sb     $t9, %lo(bss_33)($at)
/* 120C */ lh     $t5, 0x124($t0)
/* 1210 */ sb     $zero, 0x139($s0)
/* 1214 */ sb     $zero, 0x138($s0)
/* 1218 */ sh     $t5, 0x64($s0)
/* 121C */ lh     $t4, 0x64($s0)
/* 1220 */ addiu  $s4, $zero, 0x2
/* 1224 */ addiu  $s1, $s0, 0x2
/* 1228 */ addiu  $v0, $zero, 0xA
/* 122C */ sh     $t4, 0x66($s0)
.L1230:
/* 1230 */ addiu  $s4, $s4, 0x4
/* 1234 */ sb     $zero, 0x138($s1)
/* 1238 */ sb     $zero, 0x139($s1)
/* 123C */ sb     $zero, 0x13A($s1)
/* 1240 */ sb     $zero, 0x13B($s1)
/* 1244 */ bne    $s4, $v0, .L1230
/* 1248 */ addiu  $s1, $s1, 0x4
/* 124C */ b      .L1264
/* 1250 */ nop
.L1254:
/* 1254 */ addiu  $s4, $s4, 0x1
.L1258:
/* 1258 */ slti   $at, $s4, 0xA
/* 125C */ bnez   $at, .L11CC
/* 1260 */ addiu  $s1, $s1, 0x1
.L1264:
/* 1264 */ lw     $t6, GOT_bss($gp)
/* 1268 */ lw     $t7, 0xD0($sp)
/* 126C */ lb     $t6, %lo(bss_5CC)($t6)
/* 1270 */ bnel   $t6, $zero, .L12B0
/* 1274 */ lbu    $t9, 0x9D($s0)
/* 1278 */ beq    $t7, $s5, .L12AC
/* 127C */ or     $a0, $t7, $zero
/* 1280 */ lw     $t8, GOT_bss($gp)
/* 1284 */ lb     $t2, 0x63($s0)
/* 1288 */ lw     $t9, GOT_text($gp)
/* 128C */ addiu  $t8, $t8, %lo(bss_A8)
/* 1290 */ addu   $t1, $t2, $t8
/* 1294 */ addiu  $t9, $t9, %lo(animseqAnimateObject)
/* 1298 */ lb     $a3, 0x0($t1)
/* 129C */ or     $a1, $s5, $zero
/* 12A0 */ jalr   $t9
/* 12A4 */ or     $a2, $s0, $zero
/* 12A8 */ lw     $gp, 0x74($sp)
.L12AC:
/* 12AC */ lbu    $t9, 0x9D($s0)
.L12B0:
/* 12B0 */ beql   $t9, $zero, .L12E0
/* 12B4 */ sb     $zero, 0x98($s0)
/* 12B8 */ lw     $t9, GOT_text($gp)
/* 12BC */ or     $a0, $s5, $zero
/* 12C0 */ lw     $a1, 0xD0($sp)
/* 12C4 */ addiu  $t9, $t9, %lo(animseqTakeJump)
/* 12C8 */ jalr   $t9
/* 12CC */ or     $a2, $s0, $zero
/* 12D0 */ lw     $gp, 0x74($sp)
/* 12D4 */ lw     $at, GOT_bss($gp)
/* 12D8 */ sb     $v0, %lo(bss_33)($at)
/* 12DC */ sb     $zero, 0x98($s0)
.L12E0:
/* 12E0 */ sb     $zero, 0x8D($s0)
/* 12E4 */ lw     $t3, 0xBC($sp)
/* 12E8 */ beqz   $t3, .L1324
/* 12EC */ nop
/* 12F0 */ lh     $t0, 0x7A($s0)
/* 12F4 */ andi   $t5, $t0, 0x4
/* 12F8 */ beqz   $t5, .L1324
/* 12FC */ nop
/* 1300 */ lw     $at, GOT_ro($gp)
/* 1304 */ lwc1   $f16, 0x20($s0)
/* 1308 */ lw     $t7, 0x28($t3)
/* 130C */ lwc1   $f18, %lo(ro_E8)($at)
/* 1310 */ mul.s  $f4, $f16, $f18
/* 1314 */ trunc.w.s $f6, $f4
/* 1318 */ mfc1   $t6, $f6
/* 131C */ nop
/* 1320 */ sh     $t6, 0x58($t7)
.L1324:
/* 1324 */ lw     $t9, GOT_text($gp)
/* 1328 */ or     $a0, $s5, $zero
/* 132C */ or     $a1, $s0, $zero
/* 1330 */ addiu  $t9, $t9, %lo(animseqFollowPath)
/* 1334 */ jalr   $t9
/* 1338 */ nop
/* 133C */ lb     $t2, 0x86($s0)
/* 1340 */ addiu  $at, $zero, 0x1
/* 1344 */ lw     $gp, 0x74($sp)
/* 1348 */ bnel   $t2, $at, .L1370
/* 134C */ lh     $t8, 0x0($s5)
/* 1350 */ lw     $t9, GOT_text($gp)
/* 1354 */ or     $a0, $s5, $zero
/* 1358 */ lw     $a1, 0xCC($sp)
/* 135C */ addiu  $t9, $t9, %lo(animseqSnapToGround)
/* 1360 */ jalr   $t9
/* 1364 */ nop
/* 1368 */ lw     $gp, 0x74($sp)
/* 136C */ lh     $t8, 0x0($s5)
.L1370:
/* 1370 */ lh     $t1, 0x1A($s0)
/* 1374 */ or     $a0, $s5, $zero
/* 1378 */ or     $a2, $s0, $zero
/* 137C */ addu   $t9, $t8, $t1
/* 1380 */ sh     $t9, 0x0($s5)
/* 1384 */ lw     $t9, GOT_text($gp)
/* 1388 */ lw     $a1, 0xD0($sp)
/* 138C */ addiu  $t9, $t9, %lo(animseqPlaceObject)
/* 1390 */ jalr   $t9
/* 1394 */ nop
/* 1398 */ lw     $gp, 0x74($sp)
/* 139C */ or     $a0, $s0, $zero
/* 13A0 */ lw     $a1, 0xD0($sp)
/* 13A4 */ lw     $t9, GOT_text($gp)
/* 13A8 */ or     $a2, $zero, $zero
/* 13AC */ addiu  $t9, $t9, %lo(animseqRunQueued)
/* 13B0 */ jalr   $t9
/* 13B4 */ nop
/* 13B8 */ lw     $gp, 0x74($sp)
/* 13BC */ lh     $t0, 0x64($s0)
/* 13C0 */ lh     $t5, 0x66($s0)
/* 13C4 */ lw     $t4, GOT_gDLL_projgfx($gp)
/* 13C8 */ lw     $a1, 0xD0($sp)
/* 13CC */ subu   $a0, $t0, $t5
/* 13D0 */ lw     $t4, 0x0($t4)
/* 13D4 */ lw     $t3, 0x0($t4)
/* 13D8 */ lw     $t9, 0xC($t3)  # gDLL_projgfx[2]
/* 13DC */ jalr   $t9
/* 13E0 */ nop
/* 13E4 */ lw     $gp, 0x74($sp)
/* 13E8 */ or     $s4, $zero, $zero
/* 13EC */ lw     $t6, GOT_bss($gp)
/* 13F0 */ lw     $t6, %lo(bss_690)($t6)
/* 13F4 */ blezl  $t6, .L1488
/* 13F8 */ lh     $v0, 0x64($s0)
.L13FC:
/* 13FC */ lw     $t2, GOT_bss($gp)
/* 1400 */ sll    $t7, $s4, 3
/* 1404 */ lw     $t9, GOT_text($gp)
/* 1408 */ addiu  $t2, $t2, %lo(bss_5F0)
/* 140C */ addu   $v0, $t7, $t2
/* 1410 */ lh     $t8, 0x6($v0)
/* 1414 */ lh     $t1, 0x4($v0)
/* 1418 */ addiu  $t9, $t9, %lo(animseqRunCommands)
/* 141C */ lw     $a3, 0x0($v0)
/* 1420 */ or     $a0, $s5, $zero
/* 1424 */ lw     $a1, 0xD0($sp)
/* 1428 */ or     $a2, $s0, $zero
/* 142C */ sw     $zero, 0x18($sp)
/* 1430 */ sw     $zero, 0x1C($sp)
/* 1434 */ sw     $t8, 0x10($sp)
/* 1438 */ jalr   $t9
/* 143C */ sw     $t1, 0x14($sp)
/* 1440 */ beqz   $v0, .L1450
/* 1444 */ lw     $gp, 0x74($sp)
/* 1448 */ lw     $s4, GOT_bss($gp)
/* 144C */ lw     $s4, %lo(bss_690)($s4)
.L1450:
/* 1450 */ lw     $t9, GOT_text($gp)
/* 1454 */ or     $a0, $s5, $zero
/* 1458 */ or     $a1, $s6, $zero
/* 145C */ addiu  $t9, $t9, %lo(animseqGetActor)
/* 1460 */ jalr   $t9
/* 1464 */ or     $a2, $s7, $zero
/* 1468 */ lw     $gp, 0x74($sp)
/* 146C */ addiu  $s4, $s4, 0x1
/* 1470 */ lw     $t0, GOT_bss($gp)
/* 1474 */ lw     $t0, %lo(bss_690)($t0)
/* 1478 */ slt    $at, $s4, $t0
/* 147C */ bnez   $at, .L13FC
/* 1480 */ nop
/* 1484 */ lh     $v0, 0x64($s0)
.L1488:
/* 1488 */ lw     $a0, GOT_bss($gp)
/* 148C */ sh     $v0, 0x66($s0)
/* 1490 */ lb     $a0, %lo(bss_A4)($a0)
/* 1494 */ beqz   $a0, .L14E4
/* 1498 */ nop
/* 149C */ lw     $t9, GOT_text($gp)
/* 14A0 */ or     $a0, $s5, $zero
/* 14A4 */ or     $a1, $s6, $zero
/* 14A8 */ addiu  $t9, $t9, %lo(animseqGetActor)
/* 14AC */ jalr   $t9
/* 14B0 */ or     $a2, $s7, $zero
/* 14B4 */ lw     $gp, 0x74($sp)
/* 14B8 */ or     $a0, $s5, $zero
/* 14BC */ lw     $a1, 0xD0($sp)
/* 14C0 */ lw     $t9, GOT_text($gp)
/* 14C4 */ or     $a2, $s0, $zero
/* 14C8 */ addiu  $t9, $t9, %lo(animseqEndActor)
/* 14CC */ jalr   $t9
/* 14D0 */ nop
/* 14D4 */ lw     $gp, 0x74($sp)
/* 14D8 */ lw     $a0, GOT_bss($gp)
/* 14DC */ b      .L1580
/* 14E0 */ lb     $a0, %lo(bss_A4)($a0)
.L14E4:
/* 14E4 */ lw     $t5, GOT_bss($gp)
/* 14E8 */ addiu  $t7, $zero, 0x2
/* 14EC */ lb     $t5, %lo(bss_33)($t5)
/* 14F0 */ beql   $t5, $zero, .L1544
/* 14F4 */ lb     $v0, 0x63($s0)
/* 14F8 */ lb     $t4, 0x63($s0)
/* 14FC */ lw     $t9, GOT_bss($gp)
/* 1500 */ lw     $t8, GOT_bss($gp)
/* 1504 */ sll    $t3, $t4, 1
/* 1508 */ addiu  $t9, $t9, %lo(bss_2B8)
/* 150C */ addu   $t6, $t3, $t9
/* 1510 */ sh     $v0, 0x0($t6)
/* 1514 */ lb     $t2, 0x63($s0)
/* 1518 */ addiu  $t8, $t8, %lo(bss_490)
/* 151C */ lw     $t3, GOT_bss($gp)
/* 1520 */ addu   $t1, $t2, $t8
/* 1524 */ sb     $t7, 0x0($t1)
/* 1528 */ lb     $t5, 0x63($s0)
/* 152C */ lh     $t0, 0x64($s0)
/* 1530 */ addiu  $t3, $t3, %lo(bss_258)
/* 1534 */ sll    $t4, $t5, 1
/* 1538 */ addu   $t9, $t4, $t3
/* 153C */ sh     $t0, 0x0($t9)
/* 1540 */ lb     $v0, 0x63($s0)
.L1544:
/* 1544 */ lw     $t2, GOT_bss($gp)
/* 1548 */ addiu  $at, $zero, -0x1
/* 154C */ sll    $t6, $v0, 1
/* 1550 */ addiu  $t2, $t2, %lo(bss_258)
/* 1554 */ addu   $v1, $t6, $t2
/* 1558 */ lh     $t8, 0x0($v1)
/* 155C */ bne    $t8, $at, .L1580
/* 1560 */ nop
/* 1564 */ lw     $t7, GOT_bss($gp)
/* 1568 */ lw     $t4, 0xDC($sp)
/* 156C */ addiu  $t7, $t7, %lo(bss_1F8)
/* 1570 */ addu   $t1, $t6, $t7
/* 1574 */ lh     $t5, 0x0($t1)
/* 1578 */ addu   $t3, $t5, $t4
/* 157C */ sh     $t3, 0x0($v1)
.L1580:
/* 1580 */ bnez   $a0, .L15B0
/* 1584 */ lw     $t6, 0x94($sp)
/* 1588 */ lh     $t0, 0x64($s0)
/* 158C */ lh     $t9, 0x68($s0)
/* 1590 */ addiu  $t2, $t6, -0x1
/* 1594 */ slt    $at, $t0, $t9
/* 1598 */ beql   $at, $zero, .L15B4
/* 159C */ or     $v0, $zero, $zero
/* 15A0 */ bnez   $t6, .L970
/* 15A4 */ sw     $t2, 0x94($sp)
/* 15A8 */ swc1   $f30, 0x9C($sp)
/* 15AC */ swc1   $f28, 0x98($sp)
.L15B0:
/* 15B0 */ or     $v0, $zero, $zero
.L15B4:
/* 15B4 */ lw     $ra, 0x7C($sp)
/* 15B8 */ ldc1   $f20, 0x20($sp)
/* 15BC */ ldc1   $f22, 0x28($sp)
/* 15C0 */ ldc1   $f24, 0x30($sp)
/* 15C4 */ ldc1   $f26, 0x38($sp)
/* 15C8 */ ldc1   $f28, 0x40($sp)
/* 15CC */ ldc1   $f30, 0x48($sp)
/* 15D0 */ lw     $s0, 0x54($sp)
/* 15D4 */ lw     $s1, 0x58($sp)
/* 15D8 */ lw     $s2, 0x5C($sp)
/* 15DC */ lw     $s3, 0x60($sp)
/* 15E0 */ lw     $s4, 0x64($sp)
/* 15E4 */ lw     $s5, 0x68($sp)
/* 15E8 */ lw     $s6, 0x6C($sp)
/* 15EC */ lw     $s7, 0x70($sp)
/* 15F0 */ lw     $fp, 0x78($sp)
/* 15F4 */ jr     $ra
/* 15F8 */ addiu  $sp, $sp, 0xD8

# Runs all events of an actor up to the current frame.
glabel animseqRunEvents
/* 15FC */ lui    $gp, 0x0
/* 1600 */ ori    $gp, $gp, 0x0
/* 1604 */ nop
/* 1608 */ addiu  $sp, $sp, -0x80
/* 160C */ sw     $s3, 0x30($sp)
/* 1610 */ sw     $s2, 0x2C($sp)
/* 1614 */ or     $s2, $a2, $zero
/* 1618 */ or     $s3, $a0, $zero
/* 161C */ sw     $ra, 0x4C($sp)
/* 1620 */ sw     $fp, 0x48($sp)
/* 1624 */ sw     $gp, 0x44($sp)
/* 1628 */ sw     $s7, 0x40($sp)
/* 162C */ sw     $s6, 0x3C($sp)
/* 1630 */ sw     $s5, 0x38($sp)
/* 1634 */ sw     $s4, 0x34($sp)
/* 1638 */ sw     $s1, 0x28($sp)
/* 163C */ sw     $s0, 0x24($sp)
/* 1640 */ sw     $a3, 0x8C($sp)
/* 1644 */ lb     $t7, 0xAD($s3)
/* 1648 */ lw     $t6, 0x7C($s3)
/* 164C */ or     $s4, $s3, $zero
/* 1650 */ sll    $t8, $t7, 2
/* 1654 */ addu   $t9, $t6, $t8
/* 1658 */ lw     $t0, 0x0($t9)
/* 165C */ addiu  $t4, $zero, -0x1
/* 1660 */ sw     $t0, 0x5C($sp)
/* 1664 */ lw     $v0, 0x0($s2)
/* 1668 */ beql   $v0, $zero, .L1688
/* 166C */ lw     $t3, 0xA0($s2)
/* 1670 */ lhu    $t1, 0xB0($v0)
/* 1674 */ or     $s4, $v0, $zero
/* 1678 */ sw     $s3, 0xC0($v0)
/* 167C */ ori    $t2, $t1, 0x1000
/* 1680 */ sh     $t2, 0xB0($v0)
/* 1684 */ lw     $t3, 0xA0($s2)
.L1688:
/* 1688 */ beql   $t3, $zero, .L19CC
/* 168C */ lh     $t9, 0x68($s2)
/* 1690 */ lw     $fp, GOT_bss($gp)
/* 1694 */ sh     $t4, 0x78($s2)
/* 1698 */ lw     $s1, GOT_bss($gp)
/* 169C */ addiu  $fp, $fp, %lo(bss_88)
/* 16A0 */ sb     $zero, 0x0($fp)
/* 16A4 */ lb     $t5, 0x0($fp)
/* 16A8 */ addiu  $s1, $s1, %lo(bss_690)
/* 16AC */ sw     $t5, 0x0($s1)
/* 16B0 */ lh     $t7, 0x6E($s2)
/* 16B4 */ lh     $v1, 0x72($s2)
/* 16B8 */ slt    $at, $v1, $t7
/* 16BC */ beql   $at, $zero, .L18E8
/* 16C0 */ lw     $t9, 0x0($s1)
/* 16C4 */ lw     $s5, GOT_bss($gp)
/* 16C8 */ addiu  $s7, $sp, 0x60
/* 16CC */ addiu  $s6, $sp, 0x7C
/* 16D0 */ addiu  $s5, $s5, %lo(bss_5F0)
/* 16D4 */ lw     $t6, 0xA0($s2)
.L16D8:
/* 16D8 */ sll    $t8, $v1, 2
/* 16DC */ addiu  $at, $zero, 0xB
/* 16E0 */ addu   $t9, $t6, $t8
/* 16E4 */ sw     $t9, 0x7C($sp)
/* 16E8 */ lb     $v0, 0x0($t9)
/* 16EC */ bnez   $v0, .L1700
/* 16F0 */ nop
/* 16F4 */ lh     $t1, 0x2($t9)
/* 16F8 */ b      .L17E4
/* 16FC */ sh     $t1, 0x74($s2)
.L1700:
/* 1700 */ bne    $v0, $at, .L174C
/* 1704 */ lw     $t2, 0x7C($sp)
/* 1708 */ lh     $t3, 0x2($t2)
/* 170C */ or     $a0, $s3, $zero
/* 1710 */ or     $a2, $s6, $zero
/* 1714 */ blezl  $t3, .L1750
/* 1718 */ addiu  $at, $zero, 0xF
/* 171C */ lh     $t4, 0x74($s2)
/* 1720 */ lbu    $t5, 0x1($t2)
/* 1724 */ lw     $t9, GOT_text($gp)
/* 1728 */ or     $a3, $zero, $zero
/* 172C */ addu   $t7, $t4, $t5
/* 1730 */ sh     $t7, 0x74($s2)
/* 1734 */ addiu  $t9, $t9, %lo(animseqDoEvent)
/* 1738 */ sw     $s7, 0x10($sp)
/* 173C */ jalr   $t9
/* 1740 */ lw     $a1, 0x5C($sp)
/* 1744 */ b      .L17E4
/* 1748 */ lw     $gp, 0x44($sp)
.L174C:
/* 174C */ addiu  $at, $zero, 0xF
.L1750:
/* 1750 */ beq    $v0, $at, .L1770
/* 1754 */ lw     $t8, 0x7C($sp)
/* 1758 */ lh     $t6, 0x74($s2)
/* 175C */ lbu    $t9, 0x1($t8)
/* 1760 */ addu   $t0, $t6, $t9
/* 1764 */ sh     $t0, 0x74($s2)
/* 1768 */ lw     $t1, 0x7C($sp)
/* 176C */ lb     $v0, 0x0($t1)
.L1770:
/* 1770 */ addiu  $at, $zero, 0xD
/* 1774 */ bne    $v0, $at, .L17A4
/* 1778 */ lw     $t3, 0x7C($sp)
/* 177C */ lh     $v1, 0x2($t3)
/* 1780 */ addiu  $at, $zero, 0x6
/* 1784 */ sra    $t2, $v1, 12
/* 1788 */ andi   $t4, $t2, 0xF
/* 178C */ bnel   $t4, $at, .L17A8
/* 1790 */ addiu  $at, $zero, 0x2
/* 1794 */ lw     $at, GOT_bss($gp)
/* 1798 */ andi   $t5, $v1, 0xFFF
/* 179C */ sh     $t5, %lo(bss_9C)($at)
/* 17A0 */ lb     $v0, 0x0($t3)
.L17A4:
/* 17A4 */ addiu  $at, $zero, 0x2
.L17A8:
/* 17A8 */ bne    $v0, $at, .L17C4
/* 17AC */ or     $a0, $s3, $zero
/* 17B0 */ lw     $t7, 0x7C($sp)
/* 17B4 */ lh     $t8, 0x2($t7)
/* 17B8 */ andi   $t6, $t8, 0xFFF
/* 17BC */ b      .L17E4
/* 17C0 */ sh     $t6, 0x78($s2)
.L17C4:
/* 17C4 */ lw     $t9, GOT_text($gp)
/* 17C8 */ lw     $a1, 0x5C($sp)
/* 17CC */ or     $a2, $s6, $zero
/* 17D0 */ addiu  $t9, $t9, %lo(animseqDoEvent)
/* 17D4 */ addiu  $a3, $zero, 0x8
/* 17D8 */ jalr   $t9
/* 17DC */ sw     $s7, 0x10($sp)
/* 17E0 */ lw     $gp, 0x44($sp)
.L17E4:
/* 17E4 */ lh     $t9, 0x72($s2)
/* 17E8 */ addiu  $t0, $t9, 0x1
/* 17EC */ sh     $t0, 0x72($s2)
/* 17F0 */ lw     $v0, 0x0($s1)
/* 17F4 */ slti   $at, $v0, 0x14
/* 17F8 */ bnel   $at, $zero, .L1870
/* 17FC */ lb     $t7, 0x0($fp)
/* 1800 */ blez   $v0, .L1868
/* 1804 */ or     $s0, $zero, $zero
/* 1808 */ sll    $t1, $s0, 3
.L180C:
/* 180C */ lw     $t9, GOT_text($gp)
/* 1810 */ addu   $v0, $s5, $t1
/* 1814 */ lh     $t2, 0x6($v0)
/* 1818 */ lh     $t4, 0x4($v0)
/* 181C */ addiu  $t5, $zero, 0x1
/* 1820 */ addiu  $t9, $t9, %lo(animseqRunCommands)
/* 1824 */ sw     $t5, 0x1C($sp)
/* 1828 */ lw     $a3, 0x0($v0)
/* 182C */ or     $a0, $s3, $zero
/* 1830 */ or     $a1, $s4, $zero
/* 1834 */ or     $a2, $s2, $zero
/* 1838 */ sw     $zero, 0x18($sp)
/* 183C */ sw     $t2, 0x10($sp)
/* 1840 */ jalr   $t9
/* 1844 */ sw     $t4, 0x14($sp)
/* 1848 */ beqz   $v0, .L1854
/* 184C */ lw     $gp, 0x44($sp)
/* 1850 */ lw     $s0, 0x0($s1)
.L1854:
/* 1854 */ lw     $t3, 0x0($s1)
/* 1858 */ addiu  $s0, $s0, 0x1
/* 185C */ slt    $at, $s0, $t3
/* 1860 */ bnel   $at, $zero, .L180C
/* 1864 */ sll    $t1, $s0, 3
.L1868:
/* 1868 */ sw     $zero, 0x0($s1)
/* 186C */ lb     $t7, 0x0($fp)
.L1870:
/* 1870 */ slti   $at, $t7, 0xA
/* 1874 */ bnel   $at, $zero, .L18A0
/* 1878 */ lbu    $t8, 0x98($s2)
/* 187C */ lw     $t9, GOT_text($gp)
/* 1880 */ or     $a0, $s2, $zero
/* 1884 */ or     $a1, $s4, $zero
/* 1888 */ addiu  $t9, $t9, %lo(animseqRunQueued)
/* 188C */ jalr   $t9
/* 1890 */ addiu  $a2, $zero, 0x1
/* 1894 */ lw     $gp, 0x44($sp)
/* 1898 */ sb     $zero, 0x0($fp)
/* 189C */ lbu    $t8, 0x98($s2)
.L18A0:
/* 18A0 */ slti   $at, $t8, 0xA
/* 18A4 */ bnel   $at, $zero, .L18D4
/* 18A8 */ lh     $v1, 0x72($s2)
/* 18AC */ beq    $s4, $s3, .L18D0
/* 18B0 */ or     $a0, $s4, $zero
/* 18B4 */ lw     $t9, GOT_text($gp)
/* 18B8 */ or     $a1, $s3, $zero
/* 18BC */ or     $a2, $s2, $zero
/* 18C0 */ addiu  $t9, $t9, %lo(animseqAnimateObject)
/* 18C4 */ jalr   $t9
/* 18C8 */ or     $a3, $zero, $zero
/* 18CC */ lw     $gp, 0x44($sp)
.L18D0:
/* 18D0 */ lh     $v1, 0x72($s2)
.L18D4:
/* 18D4 */ lh     $t6, 0x6E($s2)
/* 18D8 */ slt    $at, $v1, $t6
/* 18DC */ bnel   $at, $zero, .L16D8
/* 18E0 */ lw     $t6, 0xA0($s2)
/* 18E4 */ lw     $t9, 0x0($s1)
.L18E8:
/* 18E8 */ lw     $s5, GOT_bss($gp)
/* 18EC */ or     $s0, $zero, $zero
/* 18F0 */ blez   $t9, .L1958
/* 18F4 */ addiu  $s5, $s5, %lo(bss_5F0)
/* 18F8 */ sll    $t0, $s0, 3
.L18FC:
/* 18FC */ lw     $t9, GOT_text($gp)
/* 1900 */ addu   $v0, $s5, $t0
/* 1904 */ lh     $t1, 0x6($v0)
/* 1908 */ lh     $t2, 0x4($v0)
/* 190C */ addiu  $t4, $zero, 0x1
/* 1910 */ addiu  $t9, $t9, %lo(animseqRunCommands)
/* 1914 */ sw     $t4, 0x1C($sp)
/* 1918 */ lw     $a3, 0x0($v0)
/* 191C */ or     $a0, $s3, $zero
/* 1920 */ or     $a1, $s4, $zero
/* 1924 */ or     $a2, $s2, $zero
/* 1928 */ sw     $zero, 0x18($sp)
/* 192C */ sw     $t1, 0x10($sp)
/* 1930 */ jalr   $t9
/* 1934 */ sw     $t2, 0x14($sp)
/* 1938 */ beqz   $v0, .L1944
/* 193C */ lw     $gp, 0x44($sp)
/* 1940 */ lw     $s0, 0x0($s1)
.L1944:
/* 1944 */ lw     $t5, 0x0($s1)
/* 1948 */ addiu  $s0, $s0, 0x1
/* 194C */ slt    $at, $s0, $t5
/* 1950 */ bnel   $at, $zero, .L18FC
/* 1954 */ sll    $t0, $s0, 3
.L1958:
/* 1958 */ lb     $t3, 0x0($fp)
/* 195C */ sw     $zero, 0x0($s1)
/* 1960 */ beql   $t3, $zero, .L198C
/* 1964 */ lw     $t7, 0x5C($sp)
/* 1968 */ lw     $t9, GOT_text($gp)
/* 196C */ or     $a0, $s2, $zero
/* 1970 */ or     $a1, $s4, $zero
/* 1974 */ addiu  $t9, $t9, %lo(animseqRunQueued)
/* 1978 */ jalr   $t9
/* 197C */ addiu  $a2, $zero, 0x1
/* 1980 */ lw     $gp, 0x44($sp)
/* 1984 */ sb     $zero, 0x0($fp)
/* 1988 */ lw     $t7, 0x5C($sp)
.L198C:
/* 198C */ beql   $t7, $zero, .L19CC
/* 1990 */ lh     $t9, 0x68($s2)
/* 1994 */ lh     $a1, 0x78($s2)
/* 1998 */ addiu  $at, $zero, -0x1
/* 199C */ beql   $a1, $at, .L19CC
/* 19A0 */ lh     $t9, 0x68($s2)
/* 19A4 */ lw     $t9, GOT_objSetAnim($gp)
/* 19A8 */ or     $a0, $s4, $zero
/* 19AC */ addiu  $a2, $zero, 0x0
/* 19B0 */ jalr   $t9
/* 19B4 */ or     $a3, $zero, $zero
/* 19B8 */ lw     $t8, 0x5C($sp)
/* 19BC */ lw     $gp, 0x44($sp)
/* 19C0 */ lw     $t6, 0x28($t8)
/* 19C4 */ sh     $zero, 0x58($t6)
/* 19C8 */ lh     $t9, 0x68($s2)
.L19CC:
/* 19CC */ addiu  $t0, $t9, -0x1
/* 19D0 */ sh     $t0, 0x64($s2)
/* 19D4 */ lw     $ra, 0x4C($sp)
/* 19D8 */ lw     $s0, 0x24($sp)
/* 19DC */ lw     $s1, 0x28($sp)
/* 19E0 */ lw     $s2, 0x2C($sp)
/* 19E4 */ lw     $s3, 0x30($sp)
/* 19E8 */ lw     $s4, 0x34($sp)
/* 19EC */ lw     $s5, 0x38($sp)
/* 19F0 */ lw     $s6, 0x3C($sp)
/* 19F4 */ lw     $s7, 0x40($sp)
/* 19F8 */ lw     $fp, 0x48($sp)
/* 19FC */ jr     $ra
/* 1A00 */ addiu  $sp, $sp, 0x80

# Gives position and turn of the actor to the object it plays.
glabel animseqPlaceObject
/* 1A04 */ lui    $gp, 0x0
/* 1A08 */ ori    $gp, $gp, 0x0
/* 1A0C */ nop
/* 1A10 */ addiu  $sp, $sp, -0x20
/* 1A14 */ sw     $s0, 0x14($sp)
/* 1A18 */ or     $s0, $a1, $zero
/* 1A1C */ sw     $ra, 0x1C($sp)
/* 1A20 */ sw     $gp, 0x18($sp)
/* 1A24 */ lw     $t6, 0x30($a0)
/* 1A28 */ lw     $t7, 0x30($s0)
/* 1A2C */ beql   $t6, $t7, .L1A48
/* 1A30 */ lwc1   $f0, 0xC($a0)
/* 1A34 */ lw     $t8, GOT_bss($gp)
/* 1A38 */ lb     $t8, %lo(bss_32)($t8)
/* 1A3C */ bnez   $t8, .L1A58
/* 1A40 */ nop
/* 1A44 */ lwc1   $f0, 0xC($a0)
.L1A48:
/* 1A48 */ lwc1   $f2, 0x10($a0)
/* 1A4C */ lwc1   $f12, 0x14($a0)
/* 1A50 */ b      .L1A78
/* 1A54 */ lh     $v1, 0x0($a0)
.L1A58:
/* 1A58 */ lw     $at, GOT_bss($gp)
/* 1A5C */ lw     $v1, GOT_bss($gp)
/* 1A60 */ lwc1   $f0, %lo(bss_24)($at)
/* 1A64 */ lw     $at, GOT_bss($gp)
/* 1A68 */ lh     $v1, %lo(bss_30)($v1)
/* 1A6C */ lwc1   $f2, %lo(bss_28)($at)
/* 1A70 */ lw     $at, GOT_bss($gp)
/* 1A74 */ lwc1   $f12, %lo(bss_2C)($at)
.L1A78:
/* 1A78 */ lh     $a1, 0x2($a0)
/* 1A7C */ beq    $s0, $a0, .L1BA8
/* 1A80 */ lh     $a3, 0x4($a0)
/* 1A84 */ lh     $v0, 0x7A($a2)
/* 1A88 */ andi   $t9, $v0, 0x1
/* 1A8C */ beql   $t9, $zero, .L1AFC
/* 1A90 */ andi   $t1, $v0, 0x2
/* 1A94 */ lb     $t0, 0x62($a2)
/* 1A98 */ addiu  $at, $zero, 0x2
/* 1A9C */ bnel   $t0, $at, .L1AEC
/* 1AA0 */ swc1   $f0, 0xC($s0)
/* 1AA4 */ lwc1   $f4, 0x4C($a2)
/* 1AA8 */ lwc1   $f6, 0x58($a2)
/* 1AAC */ mul.s  $f8, $f4, $f6
/* 1AB0 */ add.s  $f10, $f8, $f0
/* 1AB4 */ swc1   $f10, 0xC($s0)
/* 1AB8 */ lwc1   $f18, 0x58($a2)
/* 1ABC */ lwc1   $f16, 0x50($a2)
/* 1AC0 */ mul.s  $f4, $f16, $f18
/* 1AC4 */ add.s  $f6, $f4, $f2
/* 1AC8 */ swc1   $f6, 0x10($s0)
/* 1ACC */ lwc1   $f10, 0x58($a2)
/* 1AD0 */ lwc1   $f8, 0x54($a2)
/* 1AD4 */ mul.s  $f16, $f8, $f10
/* 1AD8 */ add.s  $f18, $f16, $f12
/* 1ADC */ swc1   $f18, 0x14($s0)
/* 1AE0 */ b      .L1AF8
/* 1AE4 */ lh     $v0, 0x7A($a2)
/* 1AE8 */ swc1   $f0, 0xC($s0)
.L1AEC:
/* 1AEC */ swc1   $f2, 0x10($s0)
/* 1AF0 */ swc1   $f12, 0x14($s0)
/* 1AF4 */ lh     $v0, 0x7A($a2)
.L1AF8:
/* 1AF8 */ andi   $t1, $v0, 0x2
.L1AFC:
/* 1AFC */ beql   $t1, $zero, .L1BAC
/* 1B00 */ lb     $t1, 0x87($a2)
/* 1B04 */ lb     $t2, 0x62($a2)
/* 1B08 */ addiu  $at, $zero, 0x2
/* 1B0C */ bnel   $t2, $at, .L1BA0
/* 1B10 */ sh     $v1, 0x0($s0)
/* 1B14 */ lh     $t3, 0x5C($a2)
/* 1B18 */ lwc1   $f8, 0x58($a2)
/* 1B1C */ mtc1   $t3, $f4
/* 1B20 */ nop
/* 1B24 */ cvt.s.w $f6, $f4
/* 1B28 */ mul.s  $f10, $f6, $f8
/* 1B2C */ trunc.w.s $f16, $f10
/* 1B30 */ mfc1   $t7, $f16
/* 1B34 */ nop
/* 1B38 */ addu   $t8, $v1, $t7
/* 1B3C */ sh     $t8, 0x0($s0)
/* 1B40 */ lh     $t9, 0x5E($a2)
/* 1B44 */ lwc1   $f6, 0x58($a2)
/* 1B48 */ mtc1   $t9, $f18
/* 1B4C */ nop
/* 1B50 */ cvt.s.w $f4, $f18
/* 1B54 */ mul.s  $f8, $f4, $f6
/* 1B58 */ trunc.w.s $f10, $f8
/* 1B5C */ mfc1   $t3, $f10
/* 1B60 */ nop
/* 1B64 */ addu   $t4, $a1, $t3
/* 1B68 */ sh     $t4, 0x2($s0)
/* 1B6C */ lh     $t5, 0x60($a2)
/* 1B70 */ lwc1   $f4, 0x58($a2)
/* 1B74 */ mtc1   $t5, $f16
/* 1B78 */ nop
/* 1B7C */ cvt.s.w $f18, $f16
/* 1B80 */ mul.s  $f6, $f18, $f4
/* 1B84 */ trunc.w.s $f8, $f6
/* 1B88 */ mfc1   $t9, $f8
/* 1B8C */ nop
/* 1B90 */ addu   $t0, $a3, $t9
/* 1B94 */ b      .L1BA8
/* 1B98 */ sh     $t0, 0x4($s0)
/* 1B9C */ sh     $v1, 0x0($s0)
.L1BA0:
/* 1BA0 */ sh     $a1, 0x2($s0)
/* 1BA4 */ sh     $a3, 0x4($s0)
.L1BA8:
/* 1BA8 */ lb     $t1, 0x87($a2)
.L1BAC:
/* 1BAC */ beqz   $t1, .L1BD4
/* 1BB0 */ nop
/* 1BB4 */ lb     $t2, 0x84($a2)
/* 1BB8 */ beqz   $t2, .L1BD4
/* 1BBC */ nop
/* 1BC0 */ lw     $t9, GOT_text($gp)
/* 1BC4 */ addiu  $t9, $t9, %lo(animseqSetCameraActor)
/* 1BC8 */ jalr   $t9
/* 1BCC */ nop
/* 1BD0 */ lw     $gp, 0x18($sp)
.L1BD4:
/* 1BD4 */ lw     $t9, GOT_objGetWorldPosition($gp)
/* 1BD8 */ or     $a0, $s0, $zero
/* 1BDC */ addiu  $a1, $s0, 0x18
/* 1BE0 */ addiu  $a2, $s0, 0x1C
/* 1BE4 */ jalr   $t9
/* 1BE8 */ addiu  $a3, $s0, 0x20
/* 1BEC */ lw     $gp, 0x18($sp)
/* 1BF0 */ lw     $ra, 0x1C($sp)
/* 1BF4 */ lw     $s0, 0x14($sp)
/* 1BF8 */ addiu  $sp, $sp, 0x20
/* 1BFC */ jr     $ra
/* 1C00 */ nop

# Position, turn, opacity, scale, head and light values from the curves at the current frame.
glabel animseqApplyCurves
/* 1C04 */ lui    $gp, 0x0
/* 1C08 */ ori    $gp, $gp, 0x0
/* 1C0C */ nop
/* 1C10 */ addiu  $sp, $sp, -0x60
/* 1C14 */ sw     $s1, 0x1C($sp)
/* 1C18 */ sw     $s0, 0x18($sp)
/* 1C1C */ or     $s0, $a0, $zero
/* 1C20 */ or     $s1, $a2, $zero
/* 1C24 */ sw     $ra, 0x24($sp)
/* 1C28 */ sw     $gp, 0x20($sp)
/* 1C2C */ sw     $a1, 0x64($sp)
/* 1C30 */ sw     $a3, 0x6C($sp)
/* 1C34 */ lw     $v0, 0x4C($s0)
/* 1C38 */ mtc1   $zero, $f0
/* 1C3C */ or     $a0, $s1, $zero
/* 1C40 */ lwc1   $f4, 0x8($v0)
/* 1C44 */ swc1   $f4, 0xC($s0)
/* 1C48 */ lwc1   $f6, 0xC($v0)
/* 1C4C */ swc1   $f6, 0x10($s0)
/* 1C50 */ lwc1   $f8, 0x10($v0)
/* 1C54 */ sh     $zero, 0x2($s0)
/* 1C58 */ sh     $zero, 0x0($s0)
/* 1C5C */ sh     $zero, 0x4($s0)
/* 1C60 */ swc1   $f8, 0x14($s0)
/* 1C64 */ lh     $t6, 0x7A($s1)
/* 1C68 */ andi   $t7, $t6, 0x20
/* 1C6C */ beqz   $t7, .L1C80
/* 1C70 */ nop
/* 1C74 */ lw     $t9, 0x64($sp)
/* 1C78 */ addiu  $t8, $zero, 0xFF
/* 1C7C */ sb     $t8, 0x36($t9)
.L1C80:
/* 1C80 */ lw     $v1, GOT_bss($gp)
/* 1C84 */ lw     $a3, GOT_bss($gp)
/* 1C88 */ lw     $t0, GOT_bss($gp)
/* 1C8C */ addiu  $v1, $v1, %lo(bss_5E0)
/* 1C90 */ addiu  $a3, $a3, %lo(bss_5E4)
/* 1C94 */ addiu  $t0, $t0, %lo(bss_5E8)
/* 1C98 */ swc1   $f0, 0x0($t0)
/* 1C9C */ swc1   $f0, 0x0($a3)
/* 1CA0 */ swc1   $f0, 0x0($v1)
/* 1CA4 */ lw     $t1, 0xA4($s1)
/* 1CA8 */ beql   $t1, $zero, .L2718
/* 1CAC */ lwc1   $f16, 0x0($v1)
/* 1CB0 */ lw     $t9, GOT_text($gp)
/* 1CB4 */ addiu  $a1, $zero, 0x12
/* 1CB8 */ lw     $a2, 0x6C($sp)
/* 1CBC */ addiu  $t9, $t9, %lo(animseqGetCurve)
/* 1CC0 */ jalr   $t9
/* 1CC4 */ sw     $v0, 0x3C($sp)
/* 1CC8 */ mtc1   $zero, $f10
/* 1CCC */ lw     $gp, 0x20($sp)
/* 1CD0 */ c.lt.s $f10, $f0
/* 1CD4 */ nop
/* 1CD8 */ bc1fl  .L1D94
/* 1CDC */ lbu    $t6, 0x8C($s1)
/* 1CE0 */ lw     $a0, 0x40($s1)
/* 1CE4 */ addiu  $a1, $zero, 0x1
/* 1CE8 */ beql   $a0, $zero, .L1D94
/* 1CEC */ lbu    $t6, 0x8C($s1)
/* 1CF0 */ cfc1   $t2, $31
/* 1CF4 */ ctc1   $a1, $31
/* 1CF8 */ lui    $at, 0x4F00
/* 1CFC */ cvt.w.s $f16, $f0
/* 1D00 */ cfc1   $a1, $31
/* 1D04 */ nop
/* 1D08 */ andi   $a1, $a1, 0x78
/* 1D0C */ beql   $a1, $zero, .L1D5C
/* 1D10 */ mfc1   $a1, $f16
/* 1D14 */ mtc1   $at, $f16
/* 1D18 */ addiu  $a1, $zero, 0x1
/* 1D1C */ sub.s  $f16, $f0, $f16
/* 1D20 */ ctc1   $a1, $31
/* 1D24 */ nop
/* 1D28 */ cvt.w.s $f16, $f16
/* 1D2C */ cfc1   $a1, $31
/* 1D30 */ nop
/* 1D34 */ andi   $a1, $a1, 0x78
/* 1D38 */ bnez   $a1, .L1D50
/* 1D3C */ nop
/* 1D40 */ mfc1   $a1, $f16
/* 1D44 */ lui    $at, 0x8000
/* 1D48 */ b      .L1D68
/* 1D4C */ or     $a1, $a1, $at
.L1D50:
/* 1D50 */ b      .L1D68
/* 1D54 */ addiu  $a1, $zero, -0x1
/* 1D58 */ mfc1   $a1, $f16
.L1D5C:
/* 1D5C */ nop
/* 1D60 */ bltz   $a1, .L1D50
/* 1D64 */ nop
.L1D68:
/* 1D68 */ lw     $t4, GOT_gDLL_amsfx($gp)
/* 1D6C */ ctc1   $t2, $31
/* 1D70 */ andi   $t3, $a1, 0xFF
/* 1D74 */ lw     $t4, 0x0($t4)
/* 1D78 */ or     $a1, $t3, $zero
/* 1D7C */ lw     $t5, 0x0($t4)
/* 1D80 */ lw     $t9, 0x14($t5)  # gDLL_amsfx[4]
/* 1D84 */ jalr   $t9
/* 1D88 */ nop
/* 1D8C */ lw     $gp, 0x20($sp)
/* 1D90 */ lbu    $t6, 0x8C($s1)
.L1D94:
/* 1D94 */ andi   $t7, $t6, 0x2
/* 1D98 */ bnez   $t7, .L1F34
/* 1D9C */ nop
/* 1DA0 */ lw     $t9, GOT_text($gp)
/* 1DA4 */ or     $a0, $s1, $zero
/* 1DA8 */ addiu  $a1, $zero, 0x7
/* 1DAC */ addiu  $t9, $t9, %lo(animseqGetCurve)
/* 1DB0 */ jalr   $t9
/* 1DB4 */ lw     $a2, 0x6C($sp)
/* 1DB8 */ lw     $gp, 0x20($sp)
/* 1DBC */ or     $a0, $s1, $zero
/* 1DC0 */ addiu  $a1, $zero, 0x8
/* 1DC4 */ lw     $at, GOT_ro($gp)
/* 1DC8 */ lw     $t9, GOT_text($gp)
/* 1DCC */ lwc1   $f18, %lo(ro_EC)($at)
/* 1DD0 */ addiu  $t9, $t9, %lo(animseqGetCurve)
/* 1DD4 */ mul.s  $f4, $f0, $f18
/* 1DD8 */ trunc.w.s $f6, $f4
/* 1DDC */ mfc1   $t1, $f6
/* 1DE0 */ nop
/* 1DE4 */ sh     $t1, 0x0($s0)
/* 1DE8 */ jalr   $t9
/* 1DEC */ lw     $a2, 0x6C($sp)
/* 1DF0 */ lw     $gp, 0x20($sp)
/* 1DF4 */ or     $a0, $s1, $zero
/* 1DF8 */ addiu  $a1, $zero, 0x6
/* 1DFC */ lw     $at, GOT_ro($gp)
/* 1E00 */ lw     $t9, GOT_text($gp)
/* 1E04 */ lwc1   $f8, %lo(ro_F0)($at)
/* 1E08 */ addiu  $t9, $t9, %lo(animseqGetCurve)
/* 1E0C */ mul.s  $f10, $f0, $f8
/* 1E10 */ trunc.w.s $f16, $f10
/* 1E14 */ mfc1   $t3, $f16
/* 1E18 */ nop
/* 1E1C */ sh     $t3, 0x2($s0)
/* 1E20 */ jalr   $t9
/* 1E24 */ lw     $a2, 0x6C($sp)
/* 1E28 */ lw     $gp, 0x20($sp)
/* 1E2C */ or     $a0, $s1, $zero
/* 1E30 */ addiu  $a1, $zero, 0xD
/* 1E34 */ lw     $at, GOT_ro($gp)
/* 1E38 */ lw     $t9, GOT_text($gp)
/* 1E3C */ lwc1   $f18, %lo(ro_F4)($at)
/* 1E40 */ addiu  $t9, $t9, %lo(animseqGetCurve)
/* 1E44 */ mul.s  $f4, $f0, $f18
/* 1E48 */ trunc.w.s $f6, $f4
/* 1E4C */ mfc1   $t5, $f6
/* 1E50 */ nop
/* 1E54 */ sh     $t5, 0x4($s0)
/* 1E58 */ jalr   $t9
/* 1E5C */ lw     $a2, 0x6C($sp)
/* 1E60 */ lw     $gp, 0x20($sp)
/* 1E64 */ or     $a0, $s1, $zero
/* 1E68 */ addiu  $a1, $zero, 0xC
/* 1E6C */ lw     $t9, GOT_text($gp)
/* 1E70 */ lw     $at, GOT_bss($gp)
/* 1E74 */ lw     $a2, 0x6C($sp)
/* 1E78 */ addiu  $t9, $t9, %lo(animseqGetCurve)
/* 1E7C */ jalr   $t9
/* 1E80 */ swc1   $f0, %lo(bss_5E0)($at)
/* 1E84 */ lw     $gp, 0x20($sp)
/* 1E88 */ or     $a0, $s1, $zero
/* 1E8C */ addiu  $a1, $zero, 0xB
/* 1E90 */ lw     $t9, GOT_text($gp)
/* 1E94 */ lw     $at, GOT_bss($gp)
/* 1E98 */ lw     $a2, 0x6C($sp)
/* 1E9C */ addiu  $t9, $t9, %lo(animseqGetCurve)
/* 1EA0 */ jalr   $t9
/* 1EA4 */ swc1   $f0, %lo(bss_5E4)($at)
/* 1EA8 */ lw     $gp, 0x20($sp)
/* 1EAC */ lw     $v0, 0x3C($sp)
/* 1EB0 */ addiu  $t6, $zero, 0x1
/* 1EB4 */ lw     $v1, GOT_bss($gp)
/* 1EB8 */ lw     $at, GOT_bss($gp)
/* 1EBC */ lw     $a0, GOT_bss($gp)
/* 1EC0 */ addiu  $v1, $v1, %lo(bss_5E8)
/* 1EC4 */ swc1   $f0, 0x0($v1)
/* 1EC8 */ lwc1   $f2, %lo(bss_5E0)($at)
/* 1ECC */ lw     $at, GOT_bss($gp)
/* 1ED0 */ addiu  $a0, $a0, %lo(bss_5E4)
/* 1ED4 */ swc1   $f2, %lo(bss_24)($at)
/* 1ED8 */ lwc1   $f8, 0x0($a0)
/* 1EDC */ lw     $at, GOT_bss($gp)
/* 1EE0 */ swc1   $f8, %lo(bss_28)($at)
/* 1EE4 */ lwc1   $f10, 0x0($v1)
/* 1EE8 */ lw     $at, GOT_bss($gp)
/* 1EEC */ swc1   $f10, %lo(bss_2C)($at)
/* 1EF0 */ lh     $t9, 0x0($s0)
/* 1EF4 */ lw     $at, GOT_bss($gp)
/* 1EF8 */ sh     $t9, %lo(bss_30)($at)
/* 1EFC */ lw     $at, GOT_bss($gp)
/* 1F00 */ sb     $t6, %lo(bss_32)($at)
/* 1F04 */ lwc1   $f16, 0x8($v0)
/* 1F08 */ add.s  $f18, $f16, $f2
/* 1F0C */ swc1   $f18, 0xC($s0)
/* 1F10 */ lwc1   $f6, 0x0($a0)
/* 1F14 */ lwc1   $f4, 0xC($v0)
/* 1F18 */ add.s  $f8, $f4, $f6
/* 1F1C */ swc1   $f8, 0x10($s0)
/* 1F20 */ lwc1   $f16, 0x0($v1)
/* 1F24 */ lwc1   $f10, 0x10($v0)
/* 1F28 */ add.s  $f18, $f10, $f16
/* 1F2C */ b      .L2150
/* 1F30 */ swc1   $f18, 0x14($s0)
.L1F34:
/* 1F34 */ lw     $t9, GOT_text($gp)
/* 1F38 */ or     $a0, $s1, $zero
/* 1F3C */ addiu  $a1, $zero, 0xC
/* 1F40 */ addiu  $t9, $t9, %lo(animseqGetCurve)
/* 1F44 */ jalr   $t9
/* 1F48 */ lw     $a2, 0x6C($sp)
/* 1F4C */ lw     $gp, 0x20($sp)
/* 1F50 */ or     $a0, $s1, $zero
/* 1F54 */ addiu  $a1, $zero, 0xB
/* 1F58 */ lw     $t9, GOT_text($gp)
/* 1F5C */ lw     $at, GOT_bss($gp)
/* 1F60 */ lw     $a2, 0x6C($sp)
/* 1F64 */ addiu  $t9, $t9, %lo(animseqGetCurve)
/* 1F68 */ jalr   $t9
/* 1F6C */ swc1   $f0, %lo(bss_5E4)($at)
/* 1F70 */ lw     $gp, 0x20($sp)
/* 1F74 */ or     $a0, $s1, $zero
/* 1F78 */ addiu  $a1, $zero, 0x7
/* 1F7C */ lw     $t9, GOT_text($gp)
/* 1F80 */ lw     $at, GOT_bss($gp)
/* 1F84 */ lw     $a2, 0x6C($sp)
/* 1F88 */ addiu  $t9, $t9, %lo(animseqGetCurve)
/* 1F8C */ jalr   $t9
/* 1F90 */ swc1   $f0, %lo(bss_5E8)($at)
/* 1F94 */ lw     $gp, 0x20($sp)
/* 1F98 */ or     $a0, $s1, $zero
/* 1F9C */ addiu  $a1, $zero, 0x8
/* 1FA0 */ lw     $at, GOT_ro($gp)
/* 1FA4 */ lw     $t9, GOT_text($gp)
/* 1FA8 */ lwc1   $f4, %lo(ro_F8)($at)
/* 1FAC */ addiu  $t9, $t9, %lo(animseqGetCurve)
/* 1FB0 */ mul.s  $f6, $f0, $f4
/* 1FB4 */ trunc.w.s $f8, $f6
/* 1FB8 */ mfc1   $t8, $f8
/* 1FBC */ nop
/* 1FC0 */ sh     $t8, 0x0($s0)
/* 1FC4 */ jalr   $t9
/* 1FC8 */ lw     $a2, 0x6C($sp)
/* 1FCC */ lw     $gp, 0x20($sp)
/* 1FD0 */ lh     $a0, 0x0($s0)
/* 1FD4 */ lw     $at, GOT_ro($gp)
/* 1FD8 */ addiu  $a0, $a0, -0x4000
/* 1FDC */ sll    $t3, $a0, 16
/* 1FE0 */ lwc1   $f10, %lo(ro_FC)($at)
/* 1FE4 */ sra    $a0, $t3, 16
/* 1FE8 */ mul.s  $f16, $f0, $f10
/* 1FEC */ trunc.w.s $f18, $f16
/* 1FF0 */ mfc1   $t2, $f18
/* 1FF4 */ nop
/* 1FF8 */ sh     $t2, 0x2($s0)
/* 1FFC */ lw     $t9, GOT_sinCosF_A($gp)
/* 2000 */ jalr   $t9
/* 2004 */ nop
/* 2008 */ lw     $gp, 0x20($sp)
/* 200C */ swc1   $f0, 0x58($sp)
/* 2010 */ lh     $a0, 0x0($s0)
/* 2014 */ lw     $t9, GOT_sinCosF_B($gp)
/* 2018 */ addiu  $a0, $a0, -0x4000
/* 201C */ sll    $t5, $a0, 16
/* 2020 */ jalr   $t9
/* 2024 */ sra    $a0, $t5, 16
/* 2028 */ lw     $gp, 0x20($sp)
/* 202C */ swc1   $f0, 0x50($sp)
/* 2030 */ lh     $a0, 0x2($s0)
/* 2034 */ lw     $t9, GOT_sinCosF_B($gp)
/* 2038 */ jalr   $t9
/* 203C */ nop
/* 2040 */ lw     $gp, 0x20($sp)
/* 2044 */ swc1   $f0, 0x54($sp)
/* 2048 */ lh     $a0, 0x2($s0)
/* 204C */ lw     $t9, GOT_sinCosF_A($gp)
/* 2050 */ jalr   $t9
/* 2054 */ nop
/* 2058 */ lw     $gp, 0x20($sp)
/* 205C */ lwc1   $f6, 0x54($sp)
/* 2060 */ lwc1   $f8, 0x50($sp)
/* 2064 */ lw     $at, GOT_bss($gp)
/* 2068 */ lwc1   $f16, 0x58($sp)
/* 206C */ lw     $t9, GOT_objGetPlayer($gp)
/* 2070 */ lwc1   $f2, %lo(bss_5E8)($at)
/* 2074 */ mul.s  $f4, $f2, $f0
/* 2078 */ nop
/* 207C */ mul.s  $f12, $f2, $f6
/* 2080 */ swc1   $f4, 0x44($sp)
/* 2084 */ mul.s  $f10, $f12, $f8
/* 2088 */ nop
/* 208C */ mul.s  $f12, $f12, $f16
/* 2090 */ swc1   $f10, 0x48($sp)
/* 2094 */ jalr   $t9
/* 2098 */ swc1   $f12, 0x40($sp)
/* 209C */ lwc1   $f18, 0xC($v0)
/* 20A0 */ lwc1   $f4, 0x48($sp)
/* 20A4 */ lw     $gp, 0x20($sp)
/* 20A8 */ lw     $v1, 0x3C($sp)
/* 20AC */ add.s  $f6, $f18, $f4
/* 20B0 */ lwc1   $f12, 0x40($sp)
/* 20B4 */ lw     $at, GOT_bss($gp)
/* 20B8 */ lh     $t6, 0x0($s0)
/* 20BC */ swc1   $f6, 0xC($s0)
/* 20C0 */ lwc1   $f8, 0x10($v0)
/* 20C4 */ lwc1   $f10, %lo(bss_5E4)($at)
/* 20C8 */ lwc1   $f18, 0x44($sp)
/* 20CC */ lh     $t1, 0x2($s0)
/* 20D0 */ add.s  $f16, $f8, $f10
/* 20D4 */ ori    $t7, $zero, 0x8000
/* 20D8 */ subu   $t8, $t7, $t6
/* 20DC */ negu   $t2, $t1
/* 20E0 */ add.s  $f4, $f16, $f18
/* 20E4 */ lwc1   $f10, 0xC($s0)
/* 20E8 */ lw     $at, GOT_bss($gp)
/* 20EC */ addiu  $t4, $zero, 0x1
/* 20F0 */ swc1   $f4, 0x10($s0)
/* 20F4 */ lwc1   $f6, 0x14($v0)
/* 20F8 */ sh     $t8, 0x0($s0)
/* 20FC */ sh     $t2, 0x2($s0)
/* 2100 */ add.s  $f8, $f6, $f12
/* 2104 */ swc1   $f8, 0x14($s0)
/* 2108 */ lwc1   $f16, 0x8($v1)
/* 210C */ sub.s  $f18, $f10, $f16
/* 2110 */ swc1   $f18, %lo(bss_24)($at)
/* 2114 */ lwc1   $f4, 0x10($s0)
/* 2118 */ lwc1   $f6, 0xC($v1)
/* 211C */ lw     $at, GOT_bss($gp)
/* 2120 */ sub.s  $f8, $f4, $f6
/* 2124 */ swc1   $f8, %lo(bss_28)($at)
/* 2128 */ lwc1   $f10, 0x14($s0)
/* 212C */ lwc1   $f16, 0x10($v1)
/* 2130 */ lw     $at, GOT_bss($gp)
/* 2134 */ sub.s  $f18, $f10, $f16
/* 2138 */ swc1   $f18, %lo(bss_2C)($at)
/* 213C */ lh     $t3, 0x0($s0)
/* 2140 */ lw     $at, GOT_bss($gp)
/* 2144 */ sh     $t3, %lo(bss_30)($at)
/* 2148 */ lw     $at, GOT_bss($gp)
/* 214C */ sb     $t4, %lo(bss_32)($at)
.L2150:
/* 2150 */ lh     $t5, 0xEA($s1)
/* 2154 */ beql   $t5, $zero, .L21E0
/* 2158 */ lh     $t6, 0x7A($s1)
/* 215C */ lw     $t9, GOT_text($gp)
/* 2160 */ or     $a0, $s1, $zero
/* 2164 */ addiu  $a1, $zero, 0xE
/* 2168 */ addiu  $t9, $t9, %lo(animseqGetCurve)
/* 216C */ jalr   $t9
/* 2170 */ lw     $a2, 0x6C($sp)
/* 2174 */ lb     $t9, 0x87($s1)
/* 2178 */ lw     $gp, 0x20($sp)
/* 217C */ mov.s  $f2, $f0
/* 2180 */ beqz   $t9, .L21D8
/* 2184 */ lui    $at, 0x420C
/* 2188 */ mtc1   $at, $f12
/* 218C */ lui    $at, 0x42F0
/* 2190 */ mtc1   $at, $f4
/* 2194 */ c.lt.s $f0, $f12
/* 2198 */ lui    $at, 0x42FA
/* 219C */ bc1fl  .L21AC
/* 21A0 */ c.lt.s $f4, $f2
/* 21A4 */ mov.s  $f2, $f12
/* 21A8 */ c.lt.s $f4, $f2
.L21AC:
/* 21AC */ nop
/* 21B0 */ bc1f   .L21C0
/* 21B4 */ nop
/* 21B8 */ mtc1   $at, $f2
/* 21BC */ nop
.L21C0:
/* 21C0 */ lw     $at, GOT_data($gp)
/* 21C4 */ addiu  $t7, $zero, 0x1
/* 21C8 */ sb     $t7, %lo(data_30)($at)
/* 21CC */ lw     $at, GOT_bss($gp)
/* 21D0 */ b      .L21DC
/* 21D4 */ swc1   $f2, %lo(bss_5DC)($at)
.L21D8:
/* 21D8 */ swc1   $f0, 0x10($s1)
.L21DC:
/* 21DC */ lh     $t6, 0x7A($s1)
.L21E0:
/* 21E0 */ andi   $t8, $t6, 0x20
/* 21E4 */ beql   $t8, $zero, .L22D8
/* 21E8 */ lh     $t5, 0xD6($s1)
/* 21EC */ lh     $t1, 0xD4($s1)
/* 21F0 */ beql   $t1, $zero, .L22D8
/* 21F4 */ lh     $t5, 0xD6($s1)
/* 21F8 */ lw     $t9, GOT_text($gp)
/* 21FC */ or     $a0, $s1, $zero
/* 2200 */ addiu  $a1, $zero, 0x3
/* 2204 */ addiu  $t9, $t9, %lo(animseqGetCurve)
/* 2208 */ jalr   $t9
/* 220C */ lw     $a2, 0x6C($sp)
/* 2210 */ mtc1   $zero, $f6
/* 2214 */ mov.s  $f2, $f0
/* 2218 */ lui    $at, 0x437F
/* 221C */ c.lt.s $f0, $f6
/* 2220 */ mtc1   $at, $f0
/* 2224 */ lw     $gp, 0x20($sp)
/* 2228 */ addiu  $t3, $zero, 0x1
/* 222C */ bc1f   .L223C
/* 2230 */ lw     $t4, 0x64($sp)
/* 2234 */ mtc1   $zero, $f2
/* 2238 */ nop
.L223C:
/* 223C */ c.lt.s $f0, $f2
/* 2240 */ lui    $at, 0x4F00
/* 2244 */ bc1fl  .L2254
/* 2248 */ cfc1   $t2, $31
/* 224C */ mov.s  $f2, $f0
/* 2250 */ cfc1   $t2, $31
.L2254:
/* 2254 */ ctc1   $t3, $31
/* 2258 */ nop
/* 225C */ cvt.w.s $f8, $f2
/* 2260 */ cfc1   $t3, $31
/* 2264 */ nop
/* 2268 */ andi   $t3, $t3, 0x78
/* 226C */ beql   $t3, $zero, .L22BC
/* 2270 */ mfc1   $t3, $f8
/* 2274 */ mtc1   $at, $f8
/* 2278 */ addiu  $t3, $zero, 0x1
/* 227C */ sub.s  $f8, $f2, $f8
/* 2280 */ ctc1   $t3, $31
/* 2284 */ nop
/* 2288 */ cvt.w.s $f8, $f8
/* 228C */ cfc1   $t3, $31
/* 2290 */ nop
/* 2294 */ andi   $t3, $t3, 0x78
/* 2298 */ bnez   $t3, .L22B0
/* 229C */ nop
/* 22A0 */ mfc1   $t3, $f8
/* 22A4 */ lui    $at, 0x8000
/* 22A8 */ b      .L22C8
/* 22AC */ or     $t3, $t3, $at
.L22B0:
/* 22B0 */ b      .L22C8
/* 22B4 */ addiu  $t3, $zero, -0x1
/* 22B8 */ mfc1   $t3, $f8
.L22BC:
/* 22BC */ nop
/* 22C0 */ bltz   $t3, .L22B0
/* 22C4 */ nop
.L22C8:
/* 22C8 */ ctc1   $t2, $31
/* 22CC */ sb     $t3, 0x36($t4)
/* 22D0 */ nop
/* 22D4 */ lh     $t5, 0xD6($s1)
.L22D8:
/* 22D8 */ beql   $t5, $zero, .L2328
/* 22DC */ lh     $v0, 0x7A($s1)
/* 22E0 */ lw     $t9, GOT_text($gp)
/* 22E4 */ or     $a0, $s1, $zero
/* 22E8 */ addiu  $a1, $zero, 0x4
/* 22EC */ addiu  $t9, $t9, %lo(animseqGetCurve)
/* 22F0 */ jalr   $t9
/* 22F4 */ lw     $a2, 0x6C($sp)
/* 22F8 */ lw     $gp, 0x20($sp)
/* 22FC */ lui    $at, 0x4270
/* 2300 */ mtc1   $at, $f10
/* 2304 */ lw     $t9, GOT_gDLL_newday($gp)
/* 2308 */ mul.s  $f12, $f0, $f10
/* 230C */ lw     $t9, 0x0($t9)
/* 2310 */ lw     $t7, 0x0($t9)
/* 2314 */ lw     $t9, 0x28($t7)  # gDLL_newday[9]
/* 2318 */ jalr   $t9
/* 231C */ nop
/* 2320 */ lw     $gp, 0x20($sp)
/* 2324 */ lh     $v0, 0x7A($s1)
.L2328:
/* 2328 */ andi   $t6, $v0, 0x10
/* 232C */ beql   $t6, $zero, .L2378
/* 2330 */ andi   $t3, $v0, 0x8
/* 2334 */ lh     $t8, 0xD8($s1)
/* 2338 */ beql   $t8, $zero, .L2378
/* 233C */ andi   $t3, $v0, 0x8
/* 2340 */ lw     $t9, GOT_text($gp)
/* 2344 */ or     $a0, $s1, $zero
/* 2348 */ addiu  $a1, $zero, 0x5
/* 234C */ addiu  $t9, $t9, %lo(animseqGetCurve)
/* 2350 */ jalr   $t9
/* 2354 */ lw     $a2, 0x6C($sp)
/* 2358 */ lw     $t1, 0x64($sp)
/* 235C */ lw     $gp, 0x20($sp)
/* 2360 */ lw     $t2, 0x50($t1)
/* 2364 */ lwc1   $f16, 0x4($t2)
/* 2368 */ mul.s  $f18, $f16, $f0
/* 236C */ swc1   $f18, 0x8($t1)
/* 2370 */ lh     $v0, 0x7A($s1)
/* 2374 */ andi   $t3, $v0, 0x8
.L2378:
/* 2378 */ beql   $t3, $zero, .L24F4
/* 237C */ andi   $t3, $v0, 0x200
/* 2380 */ lw     $t9, GOT_objFindJoint($gp)
/* 2384 */ lw     $a0, 0x64($sp)
/* 2388 */ or     $a1, $zero, $zero
/* 238C */ jalr   $t9
/* 2390 */ nop
/* 2394 */ lw     $gp, 0x20($sp)
/* 2398 */ beqz   $v0, .L24EC
/* 239C */ or     $s0, $v0, $zero
/* 23A0 */ lh     $t4, 0xD0($s1)
/* 23A4 */ beql   $t4, $zero, .L23D4
/* 23A8 */ mtc1   $zero, $f2
/* 23AC */ lw     $t9, GOT_text($gp)
/* 23B0 */ or     $a0, $s1, $zero
/* 23B4 */ addiu  $a1, $zero, 0x1
/* 23B8 */ addiu  $t9, $t9, %lo(animseqGetCurve)
/* 23BC */ jalr   $t9
/* 23C0 */ lw     $a2, 0x6C($sp)
/* 23C4 */ lw     $gp, 0x20($sp)
/* 23C8 */ b      .L23D8
/* 23CC */ mov.s  $f2, $f0
/* 23D0 */ mtc1   $zero, $f2
.L23D4:
/* 23D4 */ nop
.L23D8:
/* 23D8 */ lw     $at, GOT_ro($gp)
/* 23DC */ lh     $t5, 0x122($s1)
/* 23E0 */ lwc1   $f4, %lo(ro_100)($at)
/* 23E4 */ mul.s  $f6, $f2, $f4
/* 23E8 */ trunc.w.s $f8, $f6
/* 23EC */ mfc1   $t8, $f8
/* 23F0 */ nop
/* 23F4 */ addu   $t2, $t5, $t8
/* 23F8 */ sh     $t2, 0x0($s0)
/* 23FC */ lh     $t1, 0xD2($s1)
/* 2400 */ beql   $t1, $zero, .L2430
/* 2404 */ mtc1   $zero, $f2
/* 2408 */ lw     $t9, GOT_text($gp)
/* 240C */ or     $a0, $s1, $zero
/* 2410 */ addiu  $a1, $zero, 0x2
/* 2414 */ addiu  $t9, $t9, %lo(animseqGetCurve)
/* 2418 */ jalr   $t9
/* 241C */ lw     $a2, 0x6C($sp)
/* 2420 */ lw     $gp, 0x20($sp)
/* 2424 */ b      .L2434
/* 2428 */ mov.s  $f2, $f0
/* 242C */ mtc1   $zero, $f2
.L2430:
/* 2430 */ nop
.L2434:
/* 2434 */ lw     $at, GOT_ro($gp)
/* 2438 */ lh     $t3, 0x120($s1)
/* 243C */ lwc1   $f10, %lo(ro_104)($at)
/* 2440 */ mul.s  $f16, $f2, $f10
/* 2444 */ trunc.w.s $f18, $f16
/* 2448 */ mfc1   $t7, $f18
/* 244C */ nop
/* 2450 */ sll    $t9, $t7, 16
/* 2454 */ sra    $t6, $t9, 16
/* 2458 */ addu   $t5, $t3, $t6
/* 245C */ sh     $t5, 0x2($s0)
/* 2460 */ lh     $t8, 0xCE($s1)
/* 2464 */ beql   $t8, $zero, .L2494
/* 2468 */ mtc1   $zero, $f2
/* 246C */ lw     $t9, GOT_text($gp)
/* 2470 */ or     $a0, $s1, $zero
/* 2474 */ or     $a1, $zero, $zero
/* 2478 */ addiu  $t9, $t9, %lo(animseqGetCurve)
/* 247C */ jalr   $t9
/* 2480 */ lw     $a2, 0x6C($sp)
/* 2484 */ lw     $gp, 0x20($sp)
/* 2488 */ b      .L2498
/* 248C */ mov.s  $f2, $f0
/* 2490 */ mtc1   $zero, $f2
.L2494:
/* 2494 */ nop
.L2498:
/* 2498 */ lw     $at, GOT_ro($gp)
/* 249C */ lwc1   $f4, %lo(ro_108)($at)
/* 24A0 */ mul.s  $f6, $f2, $f4
/* 24A4 */ trunc.w.s $f8, $f6
/* 24A8 */ mfc1   $t1, $f8
/* 24AC */ nop
/* 24B0 */ sh     $t1, 0x4($s0)
/* 24B4 */ lh     $t4, 0x7A($s1)
/* 24B8 */ andi   $t7, $t4, 0x400
/* 24BC */ beql   $t7, $zero, .L24F0
/* 24C0 */ lh     $v0, 0x7A($s1)
/* 24C4 */ lhu    $a2, 0x142($s1)
/* 24C8 */ lw     $a0, 0x64($sp)
/* 24CC */ or     $a1, $s0, $zero
/* 24D0 */ srl    $t9, $a2, 12
/* 24D4 */ or     $a2, $t9, $zero
/* 24D8 */ lw     $t9, GOT_page1($gp)
/* 24DC */ addiu  $t9, $t9, %lo(animseqTurnSpine)
/* 24E0 */ jalr   $t9
/* 24E4 */ nop
/* 24E8 */ lw     $gp, 0x20($sp)
.L24EC:
/* 24EC */ lh     $v0, 0x7A($s1)
.L24F0:
/* 24F0 */ andi   $t3, $v0, 0x200
.L24F4:
/* 24F4 */ beql   $t3, $zero, .L2578
/* 24F8 */ andi   $t2, $v0, 0x40
/* 24FC */ lw     $t9, GOT_objFindJoint($gp)
/* 2500 */ lw     $a0, 0x64($sp)
/* 2504 */ addiu  $a1, $zero, 0x1
/* 2508 */ jalr   $t9
/* 250C */ nop
/* 2510 */ lw     $gp, 0x20($sp)
/* 2514 */ beqz   $v0, .L2570
/* 2518 */ or     $s0, $v0, $zero
/* 251C */ lh     $t6, 0xF0($s1)
/* 2520 */ beql   $t6, $zero, .L2550
/* 2524 */ mtc1   $zero, $f2
/* 2528 */ lw     $t9, GOT_text($gp)
/* 252C */ or     $a0, $s1, $zero
/* 2530 */ addiu  $a1, $zero, 0x11
/* 2534 */ addiu  $t9, $t9, %lo(animseqGetCurve)
/* 2538 */ jalr   $t9
/* 253C */ lw     $a2, 0x6C($sp)
/* 2540 */ lw     $gp, 0x20($sp)
/* 2544 */ b      .L2554
/* 2548 */ mov.s  $f2, $f0
/* 254C */ mtc1   $zero, $f2
.L2550:
/* 2550 */ nop
.L2554:
/* 2554 */ lw     $at, GOT_ro($gp)
/* 2558 */ lwc1   $f10, %lo(ro_10C)($at)
/* 255C */ mul.s  $f16, $f2, $f10
/* 2560 */ trunc.w.s $f18, $f16
/* 2564 */ mfc1   $t8, $f18
/* 2568 */ nop
/* 256C */ sh     $t8, 0x0($s0)
.L2570:
/* 2570 */ lh     $v0, 0x7A($s1)
/* 2574 */ andi   $t2, $v0, 0x40
.L2578:
/* 2578 */ beql   $t2, $zero, .L2750
/* 257C */ lw     $ra, 0x24($sp)
/* 2580 */ lw     $t9, GOT_objFindTexture($gp)
/* 2584 */ lw     $a0, 0x64($sp)
/* 2588 */ addiu  $a1, $zero, 0x1
/* 258C */ jalr   $t9
/* 2590 */ or     $a2, $zero, $zero
/* 2594 */ lw     $gp, 0x20($sp)
/* 2598 */ or     $s0, $v0, $zero
/* 259C */ lw     $a0, 0x64($sp)
/* 25A0 */ lw     $t9, GOT_objFindTexture($gp)
/* 25A4 */ or     $a1, $zero, $zero
/* 25A8 */ or     $a2, $zero, $zero
/* 25AC */ jalr   $t9
/* 25B0 */ nop
/* 25B4 */ lw     $gp, 0x20($sp)
/* 25B8 */ bnez   $s0, .L25C8
/* 25BC */ or     $v1, $v0, $zero
/* 25C0 */ beqz   $v0, .L26B0
/* 25C4 */ nop
.L25C8:
/* 25C8 */ lh     $t1, 0xEC($s1)
/* 25CC */ or     $a0, $s1, $zero
/* 25D0 */ beql   $t1, $zero, .L2604
/* 25D4 */ mtc1   $zero, $f2
/* 25D8 */ lw     $t9, GOT_text($gp)
/* 25DC */ addiu  $a1, $zero, 0xF
/* 25E0 */ lw     $a2, 0x6C($sp)
/* 25E4 */ addiu  $t9, $t9, %lo(animseqGetCurve)
/* 25E8 */ jalr   $t9
/* 25EC */ sw     $v1, 0x28($sp)
/* 25F0 */ lw     $gp, 0x20($sp)
/* 25F4 */ lw     $v1, 0x28($sp)
/* 25F8 */ b      .L2608
/* 25FC */ mov.s  $f2, $f0
/* 2600 */ mtc1   $zero, $f2
.L2604:
/* 2604 */ nop
.L2608:
/* 2608 */ beqz   $s0, .L2620
/* 260C */ or     $a0, $s1, $zero
/* 2610 */ trunc.w.s $f4, $f2
/* 2614 */ mfc1   $t7, $f4
/* 2618 */ nop
/* 261C */ sh     $t7, 0x8($s0)
.L2620:
/* 2620 */ beql   $v1, $zero, .L2640
/* 2624 */ lh     $t2, 0xEE($s1)
/* 2628 */ trunc.w.s $f6, $f2
/* 262C */ mfc1   $t5, $f6
/* 2630 */ nop
/* 2634 */ negu   $t8, $t5
/* 2638 */ sh     $t8, 0x8($v1)
/* 263C */ lh     $t2, 0xEE($s1)
.L2640:
/* 2640 */ beql   $t2, $zero, .L2674
/* 2644 */ mtc1   $zero, $f2
/* 2648 */ lw     $t9, GOT_text($gp)
/* 264C */ addiu  $a1, $zero, 0x10
/* 2650 */ lw     $a2, 0x6C($sp)
/* 2654 */ addiu  $t9, $t9, %lo(animseqGetCurve)
/* 2658 */ jalr   $t9
/* 265C */ sw     $v1, 0x28($sp)
/* 2660 */ lw     $gp, 0x20($sp)
/* 2664 */ lw     $v1, 0x28($sp)
/* 2668 */ b      .L2678
/* 266C */ mov.s  $f2, $f0
/* 2670 */ mtc1   $zero, $f2
.L2674:
/* 2674 */ nop
.L2678:
/* 2678 */ beqz   $s0, .L2694
/* 267C */ nop
/* 2680 */ trunc.w.s $f8, $f2
/* 2684 */ mfc1   $t9, $f8
/* 2688 */ nop
/* 268C */ negu   $t3, $t9
/* 2690 */ sh     $t3, 0xA($s0)
.L2694:
/* 2694 */ beqz   $v1, .L26B0
/* 2698 */ nop
/* 269C */ trunc.w.s $f10, $f2
/* 26A0 */ mfc1   $t2, $f10
/* 26A4 */ nop
/* 26A8 */ negu   $t1, $t2
/* 26AC */ sh     $t1, 0xA($v1)
.L26B0:
/* 26B0 */ lw     $t9, GOT_objFindTexture($gp)
/* 26B4 */ lw     $a0, 0x64($sp)
/* 26B8 */ addiu  $a1, $zero, 0x5
/* 26BC */ jalr   $t9
/* 26C0 */ or     $a2, $zero, $zero
/* 26C4 */ lw     $gp, 0x20($sp)
/* 26C8 */ or     $s0, $v0, $zero
/* 26CC */ lw     $a0, 0x64($sp)
/* 26D0 */ lw     $t9, GOT_objFindTexture($gp)
/* 26D4 */ addiu  $a1, $zero, 0x4
/* 26D8 */ or     $a2, $zero, $zero
/* 26DC */ jalr   $t9
/* 26E0 */ nop
/* 26E4 */ beqz   $s0, .L26F8
/* 26E8 */ lw     $gp, 0x20($sp)
/* 26EC */ lbu    $t4, 0x9A($s1)
/* 26F0 */ sll    $t7, $t4, 8
/* 26F4 */ sw     $t7, 0x0($s0)
.L26F8:
/* 26F8 */ beql   $v0, $zero, .L2750
/* 26FC */ lw     $ra, 0x24($sp)
/* 2700 */ lbu    $t9, 0x9B($s1)
/* 2704 */ sll    $t3, $t9, 8
/* 2708 */ sw     $t3, 0x0($v0)
/* 270C */ b      .L2750
/* 2710 */ lw     $ra, 0x24($sp)
/* 2714 */ lwc1   $f16, 0x0($v1)
.L2718:
/* 2718 */ lw     $at, GOT_bss($gp)
/* 271C */ addiu  $t6, $zero, 0x1
/* 2720 */ swc1   $f16, %lo(bss_24)($at)
/* 2724 */ lwc1   $f18, 0x0($a3)
/* 2728 */ lw     $at, GOT_bss($gp)
/* 272C */ swc1   $f18, %lo(bss_28)($at)
/* 2730 */ lwc1   $f4, 0x0($t0)
/* 2734 */ lw     $at, GOT_bss($gp)
/* 2738 */ swc1   $f4, %lo(bss_2C)($at)
/* 273C */ lw     $at, GOT_bss($gp)
/* 2740 */ sh     $zero, %lo(bss_30)($at)
/* 2744 */ lw     $at, GOT_bss($gp)
/* 2748 */ sb     $t6, %lo(bss_32)($at)
/* 274C */ lw     $ra, 0x24($sp)
.L2750:
/* 2750 */ lw     $s0, 0x18($sp)
/* 2754 */ lw     $s1, 0x1C($sp)
/* 2758 */ jr     $ra
/* 275C */ addiu  $sp, $sp, 0x60

# Goes through all events from the start to the wanted frame.
glabel animseqSkipTo
/* 2760 */ lui    $gp, 0x0
/* 2764 */ ori    $gp, $gp, 0x0
/* 2768 */ nop
/* 276C */ addiu  $sp, $sp, -0xC0
/* 2770 */ sw     $s2, 0x3C($sp)
/* 2774 */ sw     $s1, 0x38($sp)
/* 2778 */ or     $s1, $a2, $zero
/* 277C */ or     $s2, $a0, $zero
/* 2780 */ sw     $ra, 0x5C($sp)
/* 2784 */ sw     $fp, 0x58($sp)
/* 2788 */ sw     $gp, 0x54($sp)
/* 278C */ sw     $s7, 0x50($sp)
/* 2790 */ sw     $s6, 0x4C($sp)
/* 2794 */ sw     $s5, 0x48($sp)
/* 2798 */ sw     $s4, 0x44($sp)
/* 279C */ sw     $s3, 0x40($sp)
/* 27A0 */ sw     $s0, 0x34($sp)
/* 27A4 */ sdc1   $f22, 0x28($sp)
/* 27A8 */ sdc1   $f20, 0x20($sp)
/* 27AC */ sw     $a1, 0xC4($sp)
/* 27B0 */ sw     $a3, 0xCC($sp)
/* 27B4 */ lw     $t6, 0xA0($s1)
/* 27B8 */ beql   $t6, $zero, .L2E80
/* 27BC */ lw     $ra, 0x5C($sp)
/* 27C0 */ lw     $t8, 0xCC($sp)
/* 27C4 */ addiu  $t7, $zero, 0x1
/* 27C8 */ sb     $t7, 0x8B($sp)
/* 27CC */ beqz   $t8, .L27D8
/* 27D0 */ addiu  $t9, $zero, 0x3
/* 27D4 */ sb     $t9, 0x8B($sp)
.L27D8:
/* 27D8 */ lw     $t0, 0x4C($s2)
/* 27DC */ lw     $at, GOT_data($gp)
/* 27E0 */ mtc1   $zero, $f22
/* 27E4 */ sw     $t0, 0xB8($sp)
/* 27E8 */ lh     $t1, 0x64($s1)
/* 27EC */ addiu  $s7, $zero, -0x1
/* 27F0 */ addiu  $t3, $zero, -0x32
/* 27F4 */ sw     $t1, 0xA8($sp)
/* 27F8 */ sh     $t1, %lo(data_C4)($at)
/* 27FC */ sh     $zero, 0x72($s1)
/* 2800 */ sh     $t3, 0x74($s1)
/* 2804 */ sb     $zero, 0x84($s1)
/* 2808 */ sb     $zero, 0x86($s1)
/* 280C */ sb     $zero, 0x85($s1)
/* 2810 */ sw     $zero, 0x0($s1)
/* 2814 */ sb     $zero, 0x87($s1)
/* 2818 */ sh     $s7, 0x64($s1)
/* 281C */ swc1   $f22, 0x20($s1)
/* 2820 */ sw     $s2, 0xC4($sp)
/* 2824 */ lh     $t4, 0x6E($s1)
/* 2828 */ or     $s6, $s7, $zero
/* 282C */ lw     $t5, 0xA8($sp)
/* 2830 */ blez   $t4, .L2928
/* 2834 */ or     $s0, $zero, $zero
/* 2838 */ lh     $t6, 0x64($s1)
/* 283C */ addiu  $s5, $zero, 0xB
/* 2840 */ addiu  $s4, $zero, 0x9
/* 2844 */ slt    $at, $t5, $t6
/* 2848 */ bnez   $at, .L2928
/* 284C */ addiu  $s3, $zero, 0x3
/* 2850 */ lw     $t7, 0xA0($s1)
.L2854:
/* 2854 */ sll    $t8, $s0, 2
/* 2858 */ addu   $t9, $t7, $t8
/* 285C */ sw     $t9, 0xBC($sp)
/* 2860 */ lb     $v1, 0x0($t9)
/* 2864 */ lw     $t3, 0xBC($sp)
/* 2868 */ beql   $v1, $zero, .L28C4
/* 286C */ lh     $t4, 0x2($t3)
/* 2870 */ beq    $v1, $s3, .L2890
/* 2874 */ lb     $t1, 0x8B($sp)
/* 2878 */ beq    $v1, $s4, .L28CC
/* 287C */ nop
/* 2880 */ beq    $v1, $s5, .L28D4
/* 2884 */ lw     $t5, 0xBC($sp)
/* 2888 */ b      .L28E8
/* 288C */ addiu  $at, $zero, 0xF
.L2890:
/* 2890 */ lw     $t9, GOT_text($gp)
/* 2894 */ ori    $t2, $t1, 0x4
/* 2898 */ sb     $t2, 0x8B($sp)
/* 289C */ addiu  $t9, $t9, %lo(animseqToggleObject)
/* 28A0 */ or     $a0, $s2, $zero
/* 28A4 */ or     $a1, $s1, $zero
/* 28A8 */ jalr   $t9
/* 28AC */ lw     $a2, 0xB8($sp)
/* 28B0 */ lw     $gp, 0x54($sp)
/* 28B4 */ sw     $v0, 0xC4($sp)
/* 28B8 */ b      .L2900
/* 28BC */ sh     $s7, 0xA2($v0)
/* 28C0 */ lh     $t4, 0x2($t3)
.L28C4:
/* 28C4 */ b      .L2900
/* 28C8 */ sh     $t4, 0x64($s1)
.L28CC:
/* 28CC */ b      .L2900
/* 28D0 */ lh     $s6, 0x64($s1)
.L28D4:
/* 28D4 */ lh     $v0, 0x2($t5)
/* 28D8 */ blezl  $v0, .L2904
/* 28DC */ lh     $t0, 0x6E($s1)
/* 28E0 */ b      .L2900
/* 28E4 */ addu   $s0, $s0, $v0
.L28E8:
/* 28E8 */ beq    $v1, $at, .L2900
/* 28EC */ lw     $t7, 0xBC($sp)
/* 28F0 */ lh     $t6, 0x64($s1)
/* 28F4 */ lbu    $t8, 0x1($t7)
/* 28F8 */ addu   $t9, $t6, $t8
/* 28FC */ sh     $t9, 0x64($s1)
.L2900:
/* 2900 */ lh     $t0, 0x6E($s1)
.L2904:
/* 2904 */ addiu  $s0, $s0, 0x1
/* 2908 */ lw     $t1, 0xA8($sp)
/* 290C */ slt    $at, $s0, $t0
/* 2910 */ beql   $at, $zero, .L292C
/* 2914 */ sh     $s6, 0x64($s1)
/* 2918 */ lh     $t2, 0x64($s1)
/* 291C */ slt    $at, $t1, $t2
/* 2920 */ beql   $at, $zero, .L2854
/* 2924 */ lw     $t7, 0xA0($s1)
.L2928:
/* 2928 */ sh     $s6, 0x64($s1)
.L292C:
/* 292C */ lw     $t3, 0xC4($sp)
/* 2930 */ lb     $t5, 0xAD($t3)
/* 2934 */ lw     $t4, 0x7C($t3)
/* 2938 */ sll    $t7, $t5, 2
/* 293C */ addu   $t6, $t4, $t7
/* 2940 */ lw     $t9, 0x0($t6)
/* 2944 */ beqz   $t9, .L29A4
/* 2948 */ sw     $t9, 0xB4($sp)
/* 294C */ lw     $t9, GOT_text($gp)
/* 2950 */ or     $a0, $s1, $zero
/* 2954 */ addiu  $a1, $zero, 0xD
/* 2958 */ addiu  $t9, $t9, %lo(animseqGetCurve)
/* 295C */ jalr   $t9
/* 2960 */ addiu  $a2, $zero, -0x1
/* 2964 */ lw     $t0, 0xB8($sp)
/* 2968 */ lw     $gp, 0x54($sp)
/* 296C */ or     $a0, $s1, $zero
/* 2970 */ lwc1   $f4, 0x8($t0)
/* 2974 */ lw     $t9, GOT_text($gp)
/* 2978 */ addiu  $a1, $zero, 0xB
/* 297C */ add.s  $f6, $f0, $f4
/* 2980 */ addiu  $t9, $t9, %lo(animseqGetCurve)
/* 2984 */ addiu  $a2, $zero, -0x1
/* 2988 */ jalr   $t9
/* 298C */ swc1   $f6, 0x90($sp)
/* 2990 */ lw     $t1, 0xB8($sp)
/* 2994 */ lw     $gp, 0x54($sp)
/* 2998 */ lwc1   $f8, 0x10($t1)
/* 299C */ add.s  $f10, $f0, $f8
/* 29A0 */ swc1   $f10, 0x8C($sp)
.L29A4:
/* 29A4 */ lh     $v0, 0x64($s1)
/* 29A8 */ lw     $t2, 0xA8($sp)
/* 29AC */ addiu  $fp, $sp, 0xBC
/* 29B0 */ addiu  $s6, $sp, 0xB4
/* 29B4 */ slt    $at, $v0, $t2
/* 29B8 */ beqz   $at, .L2E7C
/* 29BC */ addiu  $s5, $sp, 0xC4
/* 29C0 */ lw     $s7, GOT_bss($gp)
/* 29C4 */ lw     $s4, GOT_bss($gp)
/* 29C8 */ lui    $at, 0x3F80
/* 29CC */ mtc1   $at, $f20
/* 29D0 */ addiu  $s7, $s7, %lo(bss_5F0)
/* 29D4 */ addiu  $s4, $s4, %lo(bss_690)
.L29D8:
/* 29D8 */ lw     $t9, GOT_text($gp)
/* 29DC */ addiu  $t3, $v0, 0x1
/* 29E0 */ sh     $t3, 0x64($s1)
/* 29E4 */ addiu  $t9, $t9, %lo(animseqGetCurve)
/* 29E8 */ lh     $a2, 0x64($s1)
/* 29EC */ or     $a0, $s1, $zero
/* 29F0 */ addiu  $a1, $zero, 0xD
/* 29F4 */ jalr   $t9
/* 29F8 */ or     $s0, $zero, $zero
/* 29FC */ lw     $t5, 0xB8($sp)
/* 2A00 */ lw     $gp, 0x54($sp)
/* 2A04 */ or     $a0, $s1, $zero
/* 2A08 */ lwc1   $f16, 0x8($t5)
/* 2A0C */ lw     $t9, GOT_text($gp)
/* 2A10 */ addiu  $a1, $zero, 0xC
/* 2A14 */ add.s  $f18, $f0, $f16
/* 2A18 */ addiu  $t9, $t9, %lo(animseqGetCurve)
/* 2A1C */ swc1   $f18, 0x7C($sp)
/* 2A20 */ jalr   $t9
/* 2A24 */ lh     $a2, 0x64($s1)
/* 2A28 */ lw     $t4, 0xB8($sp)
/* 2A2C */ lw     $gp, 0x54($sp)
/* 2A30 */ or     $a0, $s1, $zero
/* 2A34 */ lwc1   $f4, 0xC($t4)
/* 2A38 */ lw     $t9, GOT_text($gp)
/* 2A3C */ addiu  $a1, $zero, 0xB
/* 2A40 */ add.s  $f6, $f0, $f4
/* 2A44 */ addiu  $t9, $t9, %lo(animseqGetCurve)
/* 2A48 */ swc1   $f6, 0x80($sp)
/* 2A4C */ jalr   $t9
/* 2A50 */ lh     $a2, 0x64($s1)
/* 2A54 */ lw     $t7, 0xB8($sp)
/* 2A58 */ lw     $gp, 0x54($sp)
/* 2A5C */ lw     $t6, 0xCC($sp)
/* 2A60 */ lwc1   $f8, 0x10($t7)
/* 2A64 */ add.s  $f10, $f0, $f8
/* 2A68 */ swc1   $f10, 0x84($sp)
/* 2A6C */ lh     $v0, 0x64($s1)
/* 2A70 */ blezl  $v0, .L2CCC
/* 2A74 */ lwc1   $f10, 0x7C($sp)
/* 2A78 */ beql   $t6, $zero, .L2CCC
/* 2A7C */ lwc1   $f10, 0x7C($sp)
/* 2A80 */ lb     $t8, 0x84($s1)
/* 2A84 */ addiu  $at, $zero, 0x1
/* 2A88 */ bne    $t8, $at, .L2B2C
/* 2A8C */ nop
/* 2A90 */ lb     $t9, 0x87($s1)
/* 2A94 */ lw     $t0, 0xB4($sp)
/* 2A98 */ bnez   $t9, .L2B2C
/* 2A9C */ nop
/* 2AA0 */ beqz   $t0, .L2B2C
/* 2AA4 */ lwc1   $f16, 0x7C($sp)
/* 2AA8 */ lwc1   $f18, 0x90($sp)
/* 2AAC */ lwc1   $f4, 0x84($sp)
/* 2AB0 */ lwc1   $f6, 0x8C($sp)
/* 2AB4 */ sub.s  $f0, $f16, $f18
/* 2AB8 */ lw     $t9, GOT_sqrtf($gp)
/* 2ABC */ sub.s  $f2, $f4, $f6
/* 2AC0 */ mul.s  $f8, $f0, $f0
/* 2AC4 */ nop
/* 2AC8 */ mul.s  $f10, $f2, $f2
/* 2ACC */ jalr   $t9
/* 2AD0 */ add.s  $f12, $f8, $f10
/* 2AD4 */ lw     $gp, 0x54($sp)
/* 2AD8 */ mfc1   $a1, $f0
/* 2ADC */ lw     $a0, 0xC4($sp)
/* 2AE0 */ lw     $t9, GOT_objCalcAnimSpeed($gp)
/* 2AE4 */ addiu  $a2, $sp, 0xA0
/* 2AE8 */ jalr   $t9
/* 2AEC */ nop
/* 2AF0 */ bnez   $v0, .L2B58
/* 2AF4 */ lw     $gp, 0x54($sp)
/* 2AF8 */ lw     $t9, GOT_text($gp)
/* 2AFC */ lh     $a2, 0x64($s1)
/* 2B00 */ or     $a0, $s1, $zero
/* 2B04 */ addiu  $t9, $t9, %lo(animseqGetCurve)
/* 2B08 */ addiu  $a1, $zero, 0x9
/* 2B0C */ jalr   $t9
/* 2B10 */ addiu  $a2, $a2, -0x1
/* 2B14 */ lw     $gp, 0x54($sp)
/* 2B18 */ lw     $at, GOT_ro($gp)
/* 2B1C */ lwc1   $f16, %lo(ro_110)($at)
/* 2B20 */ mul.s  $f18, $f0, $f16
/* 2B24 */ b      .L2B58
/* 2B28 */ swc1   $f18, 0xA0($sp)
.L2B2C:
/* 2B2C */ lw     $t9, GOT_text($gp)
/* 2B30 */ or     $a0, $s1, $zero
/* 2B34 */ addiu  $a1, $zero, 0x9
/* 2B38 */ addiu  $t9, $t9, %lo(animseqGetCurve)
/* 2B3C */ jalr   $t9
/* 2B40 */ addiu  $a2, $v0, -0x1
/* 2B44 */ lw     $gp, 0x54($sp)
/* 2B48 */ lw     $at, GOT_ro($gp)
/* 2B4C */ lwc1   $f4, %lo(ro_114)($at)
/* 2B50 */ mul.s  $f6, $f0, $f4
/* 2B54 */ swc1   $f6, 0xA0($sp)
.L2B58:
/* 2B58 */ lw     $t1, 0xB4($sp)
/* 2B5C */ lw     $a0, 0xC4($sp)
/* 2B60 */ lw     $t5, 0xC4($sp)
/* 2B64 */ beqz   $t1, .L2C4C
/* 2B68 */ lwc1   $f18, 0xA0($sp)
/* 2B6C */ lw     $t9, GOT_objAdvanceAnim($gp)
/* 2B70 */ mfc1   $a2, $f20
/* 2B74 */ addiu  $s3, $s1, 0xFC
/* 2B78 */ or     $a3, $s3, $zero
/* 2B7C */ jalr   $t9
/* 2B80 */ lw     $a1, 0xA0($sp)
/* 2B84 */ lw     $gp, 0x54($sp)
/* 2B88 */ mfc1   $a1, $f20
/* 2B8C */ lw     $a0, 0xC4($sp)
/* 2B90 */ lw     $t9, GOT_objHandleAnimEvents($gp)
/* 2B94 */ or     $a2, $s3, $zero
/* 2B98 */ or     $a3, $zero, $zero
/* 2B9C */ jalr   $t9
/* 2BA0 */ nop
/* 2BA4 */ lw     $t2, 0xCC($sp)
/* 2BA8 */ lw     $gp, 0x54($sp)
/* 2BAC */ beql   $t2, $zero, .L2CCC
/* 2BB0 */ lwc1   $f10, 0x7C($sp)
/* 2BB4 */ lwc1   $f12, 0x20($s1)
/* 2BB8 */ c.lt.s $f22, $f12
/* 2BBC */ nop
/* 2BC0 */ bc1fl  .L2CCC
/* 2BC4 */ lwc1   $f10, 0x7C($sp)
/* 2BC8 */ lh     $t3, 0xE2($s1)
/* 2BCC */ or     $a0, $s1, $zero
/* 2BD0 */ lui    $at, 0x4100
/* 2BD4 */ beql   $t3, $zero, .L2C08
/* 2BD8 */ mtc1   $at, $f2
/* 2BDC */ lw     $t9, GOT_text($gp)
/* 2BE0 */ lh     $a2, 0x64($s1)
/* 2BE4 */ addiu  $a1, $zero, 0xA
/* 2BE8 */ addiu  $t9, $t9, %lo(animseqGetCurve)
/* 2BEC */ jalr   $t9
/* 2BF0 */ addiu  $a2, $a2, -0x1
/* 2BF4 */ lw     $gp, 0x54($sp)
/* 2BF8 */ mov.s  $f2, $f0
/* 2BFC */ b      .L2C0C
/* 2C00 */ lwc1   $f12, 0x20($s1)
/* 2C04 */ mtc1   $at, $f2
.L2C08:
/* 2C08 */ nop
.L2C0C:
/* 2C0C */ c.lt.s $f2, $f20
/* 2C10 */ nop
/* 2C14 */ bc1fl  .L2C24
/* 2C18 */ div.s  $f2, $f20, $f2
/* 2C1C */ mov.s  $f2, $f20
/* 2C20 */ div.s  $f2, $f20, $f2
.L2C24:
/* 2C24 */ sub.s  $f8, $f12, $f2
/* 2C28 */ swc1   $f8, 0x20($s1)
/* 2C2C */ lwc1   $f10, 0x20($s1)
/* 2C30 */ c.lt.s $f10, $f22
/* 2C34 */ nop
/* 2C38 */ bc1fl  .L2CCC
/* 2C3C */ lwc1   $f10, 0x7C($sp)
/* 2C40 */ swc1   $f22, 0x20($s1)
/* 2C44 */ b      .L2CCC
/* 2C48 */ lwc1   $f10, 0x7C($sp)
.L2C4C:
/* 2C4C */ lwc1   $f16, 0x98($t5)
/* 2C50 */ add.s  $f4, $f16, $f18
/* 2C54 */ swc1   $f4, 0x98($t5)
/* 2C58 */ lw     $t4, 0xC4($sp)
/* 2C5C */ lwc1   $f0, 0x98($t4)
/* 2C60 */ c.lt.s $f20, $f0
/* 2C64 */ nop
/* 2C68 */ bc1fl  .L2C98
/* 2C6C */ c.lt.s $f0, $f22
/* 2C70 */ sub.s  $f6, $f0, $f20
.L2C74:
/* 2C74 */ lw     $t7, 0xC4($sp)
/* 2C78 */ swc1   $f6, 0x98($t7)
/* 2C7C */ lw     $t6, 0xC4($sp)
/* 2C80 */ lwc1   $f0, 0x98($t6)
/* 2C84 */ c.lt.s $f20, $f0
/* 2C88 */ nop
/* 2C8C */ bc1tl  .L2C74
/* 2C90 */ sub.s  $f6, $f0, $f20
/* 2C94 */ c.lt.s $f0, $f22
.L2C98:
/* 2C98 */ nop
/* 2C9C */ bc1fl  .L2CCC
/* 2CA0 */ lwc1   $f10, 0x7C($sp)
/* 2CA4 */ add.s  $f8, $f0, $f20
.L2CA8:
/* 2CA8 */ lw     $t8, 0xC4($sp)
/* 2CAC */ swc1   $f8, 0x98($t8)
/* 2CB0 */ lw     $t9, 0xC4($sp)
/* 2CB4 */ lwc1   $f0, 0x98($t9)
/* 2CB8 */ c.lt.s $f0, $f22
/* 2CBC */ nop
/* 2CC0 */ bc1tl  .L2CA8
/* 2CC4 */ add.s  $f8, $f0, $f20
/* 2CC8 */ lwc1   $f10, 0x7C($sp)
.L2CCC:
/* 2CCC */ lwc1   $f16, 0x84($sp)
/* 2CD0 */ sw     $zero, 0x0($s4)
/* 2CD4 */ swc1   $f10, 0x90($sp)
/* 2CD8 */ swc1   $f16, 0x8C($sp)
/* 2CDC */ lh     $t0, 0x6E($s1)
/* 2CE0 */ lh     $v0, 0x72($s1)
/* 2CE4 */ slt    $at, $v0, $t0
/* 2CE8 */ beql   $at, $zero, .L2DE0
/* 2CEC */ lw     $t7, 0x0($s4)
/* 2CF0 */ lw     $t1, 0xA0($s1)
.L2CF4:
/* 2CF4 */ sll    $t2, $v0, 2
/* 2CF8 */ addu   $t3, $t1, $t2
/* 2CFC */ sw     $t3, 0xBC($sp)
/* 2D00 */ lb     $v1, 0x0($t3)
/* 2D04 */ bnel   $v1, $zero, .L2D40
/* 2D08 */ lh     $v0, 0x74($s1)
/* 2D0C */ lh     $v0, 0x2($t3)
/* 2D10 */ lh     $t4, 0x64($s1)
/* 2D14 */ slt    $at, $t4, $v0
/* 2D18 */ bnez   $at, .L2D34
/* 2D1C */ nop
/* 2D20 */ lh     $t7, 0x72($s1)
/* 2D24 */ sh     $v0, 0x74($s1)
/* 2D28 */ addiu  $t6, $t7, 0x1
/* 2D2C */ b      .L2DC0
/* 2D30 */ sh     $t6, 0x72($s1)
.L2D34:
/* 2D34 */ b      .L2DC0
/* 2D38 */ addiu  $s0, $zero, 0x1
/* 2D3C */ lh     $v0, 0x74($s1)
.L2D40:
/* 2D40 */ lh     $t8, 0x64($s1)
/* 2D44 */ or     $a0, $s2, $zero
/* 2D48 */ or     $a2, $fp, $zero
/* 2D4C */ slt    $at, $t8, $v0
/* 2D50 */ bnez   $at, .L2DBC
/* 2D54 */ addiu  $at, $zero, 0xF
/* 2D58 */ beq    $v1, $at, .L2D6C
/* 2D5C */ lw     $t9, 0xBC($sp)
/* 2D60 */ lbu    $t0, 0x1($t9)
/* 2D64 */ addu   $t1, $v0, $t0
/* 2D68 */ sh     $t1, 0x74($s1)
.L2D6C:
/* 2D6C */ lh     $t2, 0x72($s1)
/* 2D70 */ lw     $t9, GOT_text($gp)
/* 2D74 */ addiu  $t5, $sp, 0x70
/* 2D78 */ addiu  $t3, $t2, 0x1
/* 2D7C */ sh     $t3, 0x72($s1)
/* 2D80 */ addiu  $t9, $t9, %lo(animseqDoEvent)
/* 2D84 */ sw     $t5, 0x10($sp)
/* 2D88 */ lb     $a3, 0x8B($sp)
/* 2D8C */ jalr   $t9
/* 2D90 */ lw     $a1, 0xB4($sp)
/* 2D94 */ bnez   $v0, .L2E7C
/* 2D98 */ lw     $gp, 0x54($sp)
/* 2D9C */ lw     $t9, GOT_text($gp)
/* 2DA0 */ or     $a0, $s2, $zero
/* 2DA4 */ or     $a1, $s5, $zero
/* 2DA8 */ addiu  $t9, $t9, %lo(animseqGetActor)
/* 2DAC */ jalr   $t9
/* 2DB0 */ or     $a2, $s6, $zero
/* 2DB4 */ b      .L2DC0
/* 2DB8 */ lw     $gp, 0x54($sp)
.L2DBC:
/* 2DBC */ addiu  $s0, $zero, 0x1
.L2DC0:
/* 2DC0 */ bnel   $s0, $zero, .L2DE0
/* 2DC4 */ lw     $t7, 0x0($s4)
/* 2DC8 */ lh     $v0, 0x72($s1)
/* 2DCC */ lh     $t4, 0x6E($s1)
/* 2DD0 */ slt    $at, $v0, $t4
/* 2DD4 */ bnel   $at, $zero, .L2CF4
/* 2DD8 */ lw     $t1, 0xA0($s1)
/* 2DDC */ lw     $t7, 0x0($s4)
.L2DE0:
/* 2DE0 */ or     $s0, $zero, $zero
/* 2DE4 */ blez   $t7, .L2E64
/* 2DE8 */ sll    $t6, $s0, 3
.L2DEC:
/* 2DEC */ addu   $v0, $s7, $t6
/* 2DF0 */ lh     $t9, 0x4($v0)
/* 2DF4 */ lh     $t8, 0x6($v0)
/* 2DF8 */ addiu  $t0, $zero, 0x1
/* 2DFC */ sw     $t9, 0x14($sp)
/* 2E00 */ lw     $t9, GOT_text($gp)
/* 2E04 */ sw     $t0, 0x18($sp)
/* 2E08 */ lw     $a3, 0x0($v0)
/* 2E0C */ addiu  $t9, $t9, %lo(animseqRunCommands)
/* 2E10 */ or     $a0, $s2, $zero
/* 2E14 */ lw     $a1, 0xC4($sp)
/* 2E18 */ or     $a2, $s1, $zero
/* 2E1C */ sw     $zero, 0x1C($sp)
/* 2E20 */ jalr   $t9
/* 2E24 */ sw     $t8, 0x10($sp)
/* 2E28 */ beqz   $v0, .L2E34
/* 2E2C */ lw     $gp, 0x54($sp)
/* 2E30 */ lw     $s0, 0x0($s4)
.L2E34:
/* 2E34 */ lw     $t9, GOT_text($gp)
/* 2E38 */ or     $a0, $s2, $zero
/* 2E3C */ or     $a1, $s5, $zero
/* 2E40 */ addiu  $t9, $t9, %lo(animseqGetActor)
/* 2E44 */ jalr   $t9
/* 2E48 */ or     $a2, $s6, $zero
/* 2E4C */ lw     $t1, 0x0($s4)
/* 2E50 */ addiu  $s0, $s0, 0x1
/* 2E54 */ lw     $gp, 0x54($sp)
/* 2E58 */ slt    $at, $s0, $t1
/* 2E5C */ bnel   $at, $zero, .L2DEC
/* 2E60 */ sll    $t6, $s0, 3
.L2E64:
/* 2E64 */ sw     $zero, 0x0($s4)
/* 2E68 */ lh     $v0, 0x64($s1)
/* 2E6C */ lw     $t2, 0xA8($sp)
/* 2E70 */ slt    $at, $v0, $t2
/* 2E74 */ bnez   $at, .L29D8
/* 2E78 */ nop
.L2E7C:
/* 2E7C */ lw     $ra, 0x5C($sp)
.L2E80:
/* 2E80 */ ldc1   $f20, 0x20($sp)
/* 2E84 */ ldc1   $f22, 0x28($sp)
/* 2E88 */ lw     $s0, 0x34($sp)
/* 2E8C */ lw     $s1, 0x38($sp)
/* 2E90 */ lw     $s2, 0x3C($sp)
/* 2E94 */ lw     $s3, 0x40($sp)
/* 2E98 */ lw     $s4, 0x44($sp)
/* 2E9C */ lw     $s5, 0x48($sp)
/* 2EA0 */ lw     $s6, 0x4C($sp)
/* 2EA4 */ lw     $s7, 0x50($sp)
/* 2EA8 */ lw     $fp, 0x58($sp)
/* 2EAC */ jr     $ra
/* 2EB0 */ addiu  $sp, $sp, 0xC0

# Sets the event position to the current frame.
glabel animseqFindEvent
/* 2EB4 */ lui    $gp, 0x0
/* 2EB8 */ ori    $gp, $gp, 0x0
/* 2EBC */ nop
/* 2EC0 */ sw     $a0, 0x0($sp)
/* 2EC4 */ sw     $a1, 0x4($sp)
/* 2EC8 */ lw     $t6, 0xA0($a2)
/* 2ECC */ addiu  $t7, $zero, -0x1
/* 2ED0 */ or     $v0, $zero, $zero
/* 2ED4 */ beqz   $t6, .L2FE0
/* 2ED8 */ nop
/* 2EDC */ sh     $zero, 0x72($a2)
/* 2EE0 */ lh     $v1, 0x72($a2)
/* 2EE4 */ lh     $t8, 0x6E($a2)
/* 2EE8 */ mtc1   $zero, $f4
/* 2EEC */ sh     $t7, 0x74($a2)
/* 2EF0 */ slt    $at, $v1, $t8
/* 2EF4 */ beqz   $at, .L2FE0
/* 2EF8 */ swc1   $f4, 0x20($a2)
/* 2EFC */ addiu  $t2, $zero, 0xF
/* 2F00 */ addiu  $t1, $zero, 0xB
/* 2F04 */ lw     $t9, 0xA0($a2)
.L2F08:
/* 2F08 */ sll    $t3, $v1, 2
/* 2F0C */ lh     $a3, 0x64($a2)
/* 2F10 */ addu   $a0, $t9, $t3
/* 2F14 */ lb     $a1, 0x0($a0)
/* 2F18 */ bnez   $a1, .L2F48
/* 2F1C */ nop
/* 2F20 */ lh     $a1, 0x2($a0)
/* 2F24 */ addiu  $t4, $v1, 0x1
/* 2F28 */ slt    $at, $a3, $a1
/* 2F2C */ bnez   $at, .L2F40
/* 2F30 */ nop
/* 2F34 */ sh     $a1, 0x74($a2)
/* 2F38 */ b      .L2FC4
/* 2F3C */ sh     $t4, 0x72($a2)
.L2F40:
/* 2F40 */ b      .L2FC4
/* 2F44 */ addiu  $v0, $zero, 0x1
.L2F48:
/* 2F48 */ bne    $t1, $a1, .L2F90
/* 2F4C */ lh     $t0, 0x74($a2)
/* 2F50 */ lh     $t5, 0x2($a0)
/* 2F54 */ slt    $at, $a3, $t0
/* 2F58 */ blezl  $t5, .L2F94
/* 2F5C */ slt    $at, $a3, $t0
/* 2F60 */ bnez   $at, .L2F88
/* 2F64 */ nop
/* 2F68 */ lbu    $t6, 0x1($a0)
/* 2F6C */ addu   $t7, $t0, $t6
/* 2F70 */ sh     $t7, 0x74($a2)
/* 2F74 */ lh     $t8, 0x2($a0)
/* 2F78 */ addu   $t9, $v1, $t8
/* 2F7C */ addiu  $t3, $t9, 0x1
/* 2F80 */ b      .L2FC4
/* 2F84 */ sh     $t3, 0x72($a2)
.L2F88:
/* 2F88 */ b      .L2FC4
/* 2F8C */ addiu  $v0, $zero, 0x1
.L2F90:
/* 2F90 */ slt    $at, $a3, $t0
.L2F94:
/* 2F94 */ bnel   $at, $zero, .L2FC4
/* 2F98 */ addiu  $v0, $zero, 0x1
/* 2F9C */ beql   $t2, $a1, .L2FB8
/* 2FA0 */ addiu  $t6, $v1, 0x1
/* 2FA4 */ lbu    $t4, 0x1($a0)
/* 2FA8 */ lh     $v1, 0x72($a2)
/* 2FAC */ addu   $t5, $t0, $t4
/* 2FB0 */ sh     $t5, 0x74($a2)
/* 2FB4 */ addiu  $t6, $v1, 0x1
.L2FB8:
/* 2FB8 */ b      .L2FC4
/* 2FBC */ sh     $t6, 0x72($a2)
/* 2FC0 */ addiu  $v0, $zero, 0x1
.L2FC4:
/* 2FC4 */ bnez   $v0, .L2FE0
/* 2FC8 */ nop
/* 2FCC */ lh     $v1, 0x72($a2)
/* 2FD0 */ lh     $t7, 0x6E($a2)
/* 2FD4 */ slt    $at, $v1, $t7
/* 2FD8 */ bnel   $at, $zero, .L2F08
/* 2FDC */ lw     $t9, 0xA0($a2)
.L2FE0:
/* 2FE0 */ jr     $ra
/* 2FE4 */ nop

# Event 3: takes an object into the sequence or gives it back.
glabel animseqToggleObject
/* 2FE8 */ lui    $gp, 0x0
/* 2FEC */ ori    $gp, $gp, 0x0
/* 2FF0 */ nop
/* 2FF4 */ addiu  $sp, $sp, -0x28
/* 2FF8 */ sw     $s0, 0x14($sp)
/* 2FFC */ or     $s0, $a0, $zero
/* 3000 */ sw     $ra, 0x1C($sp)
/* 3004 */ sw     $gp, 0x18($sp)
/* 3008 */ sw     $a2, 0x30($sp)
/* 300C */ or     $a3, $a1, $zero
/* 3010 */ lb     $t6, 0x85($a3)
/* 3014 */ or     $v1, $s0, $zero
/* 3018 */ xori   $t7, $t6, 0x1
/* 301C */ sb     $t7, 0x85($a3)
/* 3020 */ lb     $t8, 0x85($a3)
/* 3024 */ beql   $t8, $zero, .L3098
/* 3028 */ lw     $t1, 0x0($a3)
/* 302C */ lw     $t9, GOT_animseqAttachObject($gp)
/* 3030 */ or     $a0, $s0, $zero
/* 3034 */ sw     $v1, 0x24($sp)
/* 3038 */ jalr   $t9
/* 303C */ sw     $a3, 0x2C($sp)
/* 3040 */ lw     $a3, 0x2C($sp)
/* 3044 */ lw     $gp, 0x18($sp)
/* 3048 */ lw     $v1, 0x24($sp)
/* 304C */ lw     $v0, 0x0($a3)
/* 3050 */ beql   $v0, $zero, .L315C
/* 3054 */ or     $v0, $v1, $zero
/* 3058 */ lhu    $t9, 0xB0($v0)
/* 305C */ sw     $s0, 0xC0($v0)
/* 3060 */ or     $a2, $s0, $zero
/* 3064 */ ori    $t0, $t9, 0x1000
/* 3068 */ lw     $t9, GOT_page1($gp)
/* 306C */ sh     $t0, 0xB0($v0)
/* 3070 */ sw     $v0, 0x11C($a3)
/* 3074 */ lw     $a1, 0x0($a3)
/* 3078 */ lb     $a0, 0x63($a3)
/* 307C */ addiu  $t9, $t9, %lo(animseqAddObject)
/* 3080 */ jalr   $t9
/* 3084 */ sw     $v0, 0x24($sp)
/* 3088 */ lw     $gp, 0x18($sp)
/* 308C */ b      .L3158
/* 3090 */ lw     $v1, 0x24($sp)
/* 3094 */ lw     $t1, 0x0($a3)
.L3098:
/* 3098 */ beql   $t1, $zero, .L315C
/* 309C */ or     $v0, $v1, $zero
/* 30A0 */ lh     $t2, 0x7A($a3)
/* 30A4 */ or     $a0, $s0, $zero
/* 30A8 */ or     $a1, $a3, $zero
/* 30AC */ andi   $t3, $t2, 0x1
/* 30B0 */ beql   $t3, $zero, .L30F4
/* 30B4 */ lb     $t5, 0x86($a3)
/* 30B8 */ lwc1   $f4, 0xC($s0)
/* 30BC */ lwc1   $f6, 0x10($s0)
/* 30C0 */ lwc1   $f8, 0x14($s0)
/* 30C4 */ lh     $t4, 0x4($s0)
/* 30C8 */ lw     $t9, GOT_text($gp)
/* 30CC */ swc1   $f4, 0xC($s0)
/* 30D0 */ swc1   $f6, 0x10($s0)
/* 30D4 */ swc1   $f8, 0x14($s0)
/* 30D8 */ sh     $t4, 0x4($s0)
/* 30DC */ addiu  $t9, $t9, %lo(animseqFollowPath)
/* 30E0 */ jalr   $t9
/* 30E4 */ sw     $a3, 0x2C($sp)
/* 30E8 */ lw     $gp, 0x18($sp)
/* 30EC */ lw     $a3, 0x2C($sp)
/* 30F0 */ lb     $t5, 0x86($a3)
.L30F4:
/* 30F4 */ addiu  $at, $zero, 0x1
/* 30F8 */ bnel   $t5, $at, .L3124
/* 30FC */ lh     $t6, 0x7A($a3)
/* 3100 */ lw     $t9, GOT_text($gp)
/* 3104 */ or     $a0, $s0, $zero
/* 3108 */ lw     $a1, 0x30($sp)
/* 310C */ addiu  $t9, $t9, %lo(animseqSnapToGround)
/* 3110 */ jalr   $t9
/* 3114 */ sw     $a3, 0x2C($sp)
/* 3118 */ lw     $gp, 0x18($sp)
/* 311C */ lw     $a3, 0x2C($sp)
/* 3120 */ lh     $t6, 0x7A($a3)
.L3124:
/* 3124 */ andi   $t7, $t6, 0x2
/* 3128 */ beql   $t7, $zero, .L3144
/* 312C */ lhu    $t1, 0xB0($s0)
/* 3130 */ lh     $t8, 0x0($s0)
/* 3134 */ lh     $t9, 0x1A($a3)
/* 3138 */ addu   $t0, $t8, $t9
/* 313C */ sh     $t0, 0x0($s0)
/* 3140 */ lhu    $t1, 0xB0($s0)
.L3144:
/* 3144 */ sw     $zero, 0xC0($s0)
/* 3148 */ or     $v1, $s0, $zero
/* 314C */ andi   $t2, $t1, 0xEFFF
/* 3150 */ sh     $t2, 0xB0($s0)
/* 3154 */ sw     $zero, 0x0($a3)
.L3158:
/* 3158 */ or     $v0, $v1, $zero
.L315C:
/* 315C */ lw     $ra, 0x1C($sp)
/* 3160 */ lw     $s0, 0x14($sp)
/* 3164 */ addiu  $sp, $sp, 0x28
/* 3168 */ jr     $ra
/* 316C */ nop

# Turns request bits of an actor into settings of its slot.
glabel animseqApplyRequests
/* 3170 */ lui    $gp, 0x0
/* 3174 */ ori    $gp, $gp, 0x0
/* 3178 */ nop
/* 317C */ sw     $a0, 0x0($sp)
/* 3180 */ sw     $a1, 0x4($sp)
/* 3184 */ lbu    $v0, 0x9D($a2)
/* 3188 */ andi   $t6, $v0, 0x1
/* 318C */ beql   $t6, $zero, .L31B4
/* 3190 */ andi   $t0, $v0, 0x2
/* 3194 */ lw     $t8, GOT_bss($gp)
/* 3198 */ lb     $t7, 0x63($a2)
/* 319C */ addiu  $v1, $zero, 0x1
/* 31A0 */ addiu  $t8, $t8, %lo(bss_108)
/* 31A4 */ addu   $t9, $t7, $t8
/* 31A8 */ sb     $v1, 0x0($t9)
/* 31AC */ lbu    $v0, 0x9D($a2)
/* 31B0 */ andi   $t0, $v0, 0x2
.L31B4:
/* 31B4 */ beqz   $t0, .L31D4
/* 31B8 */ addiu  $v1, $zero, 0x1
/* 31BC */ lw     $t2, GOT_bss($gp)
/* 31C0 */ lb     $t1, 0x63($a2)
/* 31C4 */ addiu  $t2, $t2, %lo(bss_108)
/* 31C8 */ addu   $t3, $t1, $t2
/* 31CC */ sb     $zero, 0x0($t3)
/* 31D0 */ lbu    $v0, 0x9D($a2)
.L31D4:
/* 31D4 */ andi   $t4, $v0, 0x4
/* 31D8 */ beql   $t4, $zero, .L31FC
/* 31DC */ andi   $t8, $v0, 0x8
/* 31E0 */ lw     $t6, GOT_bss($gp)
/* 31E4 */ lb     $t5, 0x63($a2)
/* 31E8 */ addiu  $t6, $t6, %lo(bss_138)
/* 31EC */ addu   $t7, $t5, $t6
/* 31F0 */ sb     $v1, 0x0($t7)
/* 31F4 */ lbu    $v0, 0x9D($a2)
/* 31F8 */ andi   $t8, $v0, 0x8
.L31FC:
/* 31FC */ beql   $t8, $zero, .L3220
/* 3200 */ andi   $t2, $v0, 0x10
/* 3204 */ lw     $t0, GOT_bss($gp)
/* 3208 */ lb     $t9, 0x63($a2)
/* 320C */ addiu  $t0, $t0, %lo(bss_138)
/* 3210 */ addu   $t1, $t9, $t0
/* 3214 */ sb     $zero, 0x0($t1)
/* 3218 */ lbu    $v0, 0x9D($a2)
/* 321C */ andi   $t2, $v0, 0x10
.L3220:
/* 3220 */ beql   $t2, $zero, .L3244
/* 3224 */ andi   $t6, $v0, 0x20
/* 3228 */ lw     $t4, GOT_bss($gp)
/* 322C */ lb     $t3, 0x63($a2)
/* 3230 */ addiu  $t4, $t4, %lo(bss_198)
/* 3234 */ addu   $t5, $t3, $t4
/* 3238 */ sb     $v1, 0x0($t5)
/* 323C */ lbu    $v0, 0x9D($a2)
/* 3240 */ andi   $t6, $v0, 0x20
.L3244:
/* 3244 */ beqz   $t6, .L3260
/* 3248 */ nop
/* 324C */ lw     $t8, GOT_bss($gp)
/* 3250 */ lb     $t7, 0x63($a2)
/* 3254 */ addiu  $t8, $t8, %lo(bss_198)
/* 3258 */ addu   $t9, $t7, $t8
/* 325C */ sb     $zero, 0x0($t9)
.L3260:
/* 3260 */ jr     $ra
/* 3264 */ nop

# If a jump was asked for, sets the frame.
glabel animseqTakeJump
/* 3268 */ sw     $a0, 0x0($sp)
/* 326C */ sw     $a1, 0x4($sp)
/* 3270 */ lbu    $v0, 0x9D($a2)
/* 3274 */ or     $v1, $zero, $zero
/* 3278 */ andi   $t6, $v0, 0x40
/* 327C */ beql   $t6, $zero, .L32A4
/* 3280 */ sb     $zero, 0x9D($a2)
/* 3284 */ lw     $t8, 0x80($a2)
/* 3288 */ andi   $t7, $v0, 0xFFBF
/* 328C */ addiu  $v1, $zero, 0x1
/* 3290 */ sh     $t8, 0x64($a2)
/* 3294 */ lh     $t9, 0x64($a2)
/* 3298 */ sb     $t7, 0x9D($a2)
/* 329C */ sh     $t9, 0x66($a2)
/* 32A0 */ sb     $zero, 0x9D($a2)
.L32A4:
/* 32A4 */ or     $v0, $v1, $zero
/* 32A8 */ jr     $ra
/* 32AC */ nop

# Stops sounds that have ended or whose time is over (4 places).
glabel animseqUpdateSounds
/* 32B0 */ lui    $gp, 0x0
/* 32B4 */ ori    $gp, $gp, 0x0
/* 32B8 */ nop
/* 32BC */ addiu  $sp, $sp, -0x40
/* 32C0 */ sw     $s6, 0x2C($sp)
/* 32C4 */ sw     $s4, 0x24($sp)
/* 32C8 */ or     $s4, $a0, $zero
/* 32CC */ or     $s6, $a1, $zero
/* 32D0 */ sw     $ra, 0x3C($sp)
/* 32D4 */ sw     $fp, 0x38($sp)
/* 32D8 */ sw     $gp, 0x34($sp)
/* 32DC */ sw     $s7, 0x30($sp)
/* 32E0 */ sw     $s5, 0x28($sp)
/* 32E4 */ sw     $s3, 0x20($sp)
/* 32E8 */ sw     $s2, 0x1C($sp)
/* 32EC */ sw     $s1, 0x18($sp)
/* 32F0 */ sw     $s0, 0x14($sp)
/* 32F4 */ or     $s0, $zero, $zero
/* 32F8 */ or     $s1, $s4, $zero
/* 32FC */ addiu  $fp, $zero, 0x4
/* 3300 */ addiu  $s7, $zero, 0x7D00
/* 3304 */ addiu  $s5, $zero, 0x3
/* 3308 */ lw     $s3, GOT_gDLL_amsfx($gp)
.L330C:
/* 330C */ lw     $a0, 0x34($s1)
/* 3310 */ beql   $a0, $zero, .L33DC
/* 3314 */ addiu  $s0, $s0, 0x1
/* 3318 */ lw     $t7, 0x0($s3)
/* 331C */ sll    $t6, $s0, 1
/* 3320 */ addu   $s2, $s4, $t6
/* 3324 */ lw     $t8, 0x0($t7)
/* 3328 */ lw     $t9, 0x24($t8)  # gDLL_amsfx[8]
/* 332C */ jalr   $t9
/* 3330 */ nop
/* 3334 */ bnez   $v0, .L3368
/* 3338 */ lw     $gp, 0x34($sp)
/* 333C */ lw     $t0, 0x0($s3)
/* 3340 */ lw     $a0, 0x34($s1)
/* 3344 */ lw     $t1, 0x0($t0)
/* 3348 */ lw     $t9, 0x1C($t1)  # gDLL_amsfx[6]
/* 334C */ jalr   $t9
/* 3350 */ nop
/* 3354 */ lw     $gp, 0x34($sp)
/* 3358 */ sw     $zero, 0x34($s1)
/* 335C */ beq    $s0, $s5, .L3368
/* 3360 */ sh     $zero, 0x44($s2)
/* 3364 */ sb     $s0, 0x8A($s4)
.L3368:
/* 3368 */ lw     $t2, 0x0($s3)
/* 336C */ lw     $a0, 0x34($s1)
/* 3370 */ lw     $t3, 0x0($t2)
/* 3374 */ lw     $t9, 0x24($t3)  # gDLL_amsfx[8]
/* 3378 */ jalr   $t9
/* 337C */ nop
/* 3380 */ beqz   $v0, .L33C0
/* 3384 */ lw     $gp, 0x34($sp)
/* 3388 */ lh     $t4, 0x44($s2)
/* 338C */ bgtzl  $t4, .L33C4
/* 3390 */ lh     $v0, 0x44($s2)
/* 3394 */ lw     $t5, 0x0($s3)
/* 3398 */ lw     $a0, 0x34($s1)
/* 339C */ lw     $t6, 0x0($t5)
/* 33A0 */ lw     $t9, 0x1C($t6)  # gDLL_amsfx[6]
/* 33A4 */ jalr   $t9
/* 33A8 */ nop
/* 33AC */ lw     $gp, 0x34($sp)
/* 33B0 */ sw     $zero, 0x34($s1)
/* 33B4 */ beq    $s0, $s5, .L33C0
/* 33B8 */ sh     $zero, 0x44($s2)
/* 33BC */ sb     $s0, 0x8A($s4)
.L33C0:
/* 33C0 */ lh     $v0, 0x44($s2)
.L33C4:
/* 33C4 */ blezl  $v0, .L33DC
/* 33C8 */ addiu  $s0, $s0, 0x1
/* 33CC */ beq    $s7, $v0, .L33D8
/* 33D0 */ subu   $t7, $v0, $s6
/* 33D4 */ sh     $t7, 0x44($s2)
.L33D8:
/* 33D8 */ addiu  $s0, $s0, 0x1
.L33DC:
/* 33DC */ bne    $s0, $fp, .L330C
/* 33E0 */ addiu  $s1, $s1, 0x4
/* 33E4 */ lw     $ra, 0x3C($sp)
/* 33E8 */ lw     $s0, 0x14($sp)
/* 33EC */ lw     $s1, 0x18($sp)
/* 33F0 */ lw     $s2, 0x1C($sp)
/* 33F4 */ lw     $s3, 0x20($sp)
/* 33F8 */ lw     $s4, 0x24($sp)
/* 33FC */ lw     $s5, 0x28($sp)
/* 3400 */ lw     $s6, 0x2C($sp)
/* 3404 */ lw     $s7, 0x30($sp)
/* 3408 */ lw     $fp, 0x38($sp)
/* 340C */ jr     $ra
/* 3410 */ addiu  $sp, $sp, 0x40

# First frame of an actor: curves, events and position.
glabel animseqStart
/* 3414 */ lui    $gp, 0x0
/* 3418 */ ori    $gp, $gp, 0x0
/* 341C */ nop
/* 3420 */ addiu  $sp, $sp, -0x30
/* 3424 */ sw     $s3, 0x24($sp)
/* 3428 */ sw     $s2, 0x20($sp)
/* 342C */ sw     $s1, 0x1C($sp)
/* 3430 */ sw     $s0, 0x18($sp)
/* 3434 */ or     $s0, $a2, $zero
/* 3438 */ addiu  $s1, $zero, 0x1
/* 343C */ or     $s2, $a0, $zero
/* 3440 */ or     $s3, $a1, $zero
/* 3444 */ sw     $ra, 0x2C($sp)
/* 3448 */ sw     $gp, 0x28($sp)
/* 344C */ sw     $a3, 0x3C($sp)
/* 3450 */ lw     $at, GOT_bss($gp)
/* 3454 */ addiu  $t6, $zero, 0x5A
/* 3458 */ lw     $t9, GOT_text($gp)
/* 345C */ sw     $s1, %lo(bss_90)($at)
/* 3460 */ lw     $at, GOT_bss($gp)
/* 3464 */ addiu  $t8, $zero, -0x3C
/* 3468 */ addiu  $t9, $t9, %lo(animseqApplyCurves)
/* 346C */ sw     $t6, %lo(bss_98)($at)
/* 3470 */ lh     $t7, 0x6A($s0)
/* 3474 */ sh     $t8, 0x66($s0)
/* 3478 */ or     $a0, $s2, $zero
/* 347C */ sh     $t7, 0x64($s0)
/* 3480 */ lw     $a1, 0x0($s3)
/* 3484 */ or     $a2, $s0, $zero
/* 3488 */ jalr   $t9
/* 348C */ or     $a3, $zero, $zero
/* 3490 */ lw     $gp, 0x28($sp)
/* 3494 */ or     $a0, $s2, $zero
/* 3498 */ lw     $a1, 0x0($s3)
/* 349C */ lw     $t9, GOT_text($gp)
/* 34A0 */ or     $a2, $s0, $zero
/* 34A4 */ or     $a3, $s1, $zero
/* 34A8 */ addiu  $t9, $t9, %lo(animseqSkipTo)
/* 34AC */ jalr   $t9
/* 34B0 */ nop
/* 34B4 */ lw     $gp, 0x28($sp)
/* 34B8 */ or     $a0, $s2, $zero
/* 34BC */ or     $a1, $s3, $zero
/* 34C0 */ lw     $t9, GOT_text($gp)
/* 34C4 */ lw     $a2, 0x40($sp)
/* 34C8 */ addiu  $t9, $t9, %lo(animseqGetActor)
/* 34CC */ jalr   $t9
/* 34D0 */ nop
/* 34D4 */ lw     $gp, 0x28($sp)
/* 34D8 */ or     $a0, $s2, $zero
/* 34DC */ or     $a1, $s0, $zero
/* 34E0 */ lw     $t9, GOT_text($gp)
/* 34E4 */ addiu  $t9, $t9, %lo(animseqFollowPath)
/* 34E8 */ jalr   $t9
/* 34EC */ nop
/* 34F0 */ lb     $t9, 0x86($s0)
/* 34F4 */ lw     $gp, 0x28($sp)
/* 34F8 */ bnel   $s1, $t9, .L3520
/* 34FC */ lh     $t0, 0x0($s2)
/* 3500 */ lw     $t9, GOT_text($gp)
/* 3504 */ or     $a0, $s2, $zero
/* 3508 */ lw     $a1, 0x3C($sp)
/* 350C */ addiu  $t9, $t9, %lo(animseqSnapToGround)
/* 3510 */ jalr   $t9
/* 3514 */ nop
/* 3518 */ lw     $gp, 0x28($sp)
/* 351C */ lh     $t0, 0x0($s2)
.L3520:
/* 3520 */ lh     $t1, 0x1A($s0)
/* 3524 */ addu   $t2, $t0, $t1
/* 3528 */ sh     $t2, 0x0($s2)
/* 352C */ lw     $s1, 0x0($s3)
/* 3530 */ beq    $s2, $s1, .L357C
/* 3534 */ nop
/* 3538 */ lw     $t3, GOT_bss($gp)
/* 353C */ or     $a0, $s1, $zero
/* 3540 */ or     $a1, $s2, $zero
/* 3544 */ lb     $t3, %lo(bss_5CC)($t3)
/* 3548 */ or     $a2, $s0, $zero
/* 354C */ bnez   $t3, .L357C
/* 3550 */ nop
/* 3554 */ lw     $t5, GOT_bss($gp)
/* 3558 */ lb     $t4, 0x63($s0)
/* 355C */ lw     $t9, GOT_text($gp)
/* 3560 */ addiu  $t5, $t5, %lo(bss_A8)
/* 3564 */ addu   $t6, $t4, $t5
/* 3568 */ addiu  $t9, $t9, %lo(animseqAnimateObject)
/* 356C */ jalr   $t9
/* 3570 */ lb     $a3, 0x0($t6)
/* 3574 */ lw     $gp, 0x28($sp)
/* 3578 */ lw     $s1, 0x0($s3)
.L357C:
/* 357C */ lw     $t9, GOT_text($gp)
/* 3580 */ or     $a0, $s2, $zero
/* 3584 */ or     $a1, $s1, $zero
/* 3588 */ addiu  $t9, $t9, %lo(animseqPlaceObject)
/* 358C */ jalr   $t9
/* 3590 */ or     $a2, $s0, $zero
/* 3594 */ lw     $gp, 0x28($sp)
/* 3598 */ lh     $v0, 0x64($s0)
/* 359C */ addiu  $t7, $zero, 0x1
/* 35A0 */ lw     $t8, GOT_bss($gp)
/* 35A4 */ sb     $zero, 0x9A($s0)
/* 35A8 */ sb     $zero, 0x9B($s0)
/* 35AC */ sb     $t7, 0x8B($s0)
/* 35B0 */ sh     $v0, 0x66($s0)
/* 35B4 */ lb     $t8, %lo(bss_A4)($t8)
/* 35B8 */ beql   $t8, $zero, .L35E4
/* 35BC */ lb     $t9, 0x63($s0)
/* 35C0 */ lw     $t9, GOT_text($gp)
/* 35C4 */ or     $a0, $s2, $zero
/* 35C8 */ lw     $a1, 0x0($s3)
/* 35CC */ addiu  $t9, $t9, %lo(animseqEndActor)
/* 35D0 */ jalr   $t9
/* 35D4 */ or     $a2, $s0, $zero
/* 35D8 */ lw     $gp, 0x28($sp)
/* 35DC */ lh     $v0, 0x64($s0)
/* 35E0 */ lb     $t9, 0x63($s0)
.L35E4:
/* 35E4 */ lw     $t1, GOT_bss($gp)
/* 35E8 */ sll    $t0, $t9, 1
/* 35EC */ addiu  $t1, $t1, %lo(bss_258)
/* 35F0 */ addu   $t2, $t0, $t1
/* 35F4 */ sh     $v0, 0x0($t2)
/* 35F8 */ lw     $ra, 0x2C($sp)
/* 35FC */ lw     $s0, 0x18($sp)
/* 3600 */ lw     $s1, 0x1C($sp)
/* 3604 */ lw     $s2, 0x20($sp)
/* 3608 */ lw     $s3, 0x24($sp)
/* 360C */ jr     $ra
/* 3610 */ addiu  $sp, $sp, 0x30

# Carries out one event: animation, sound, face, music, effects and others.
glabel animseqDoEvent
/* 3614 */ lui    $gp, 0x0
/* 3618 */ ori    $gp, $gp, 0x0
/* 361C */ nop
/* 3620 */ addiu  $sp, $sp, -0x70
/* 3624 */ sw     $ra, 0x2C($sp)
/* 3628 */ sw     $gp, 0x28($sp)
/* 362C */ sw     $s0, 0x24($sp)
/* 3630 */ sw     $a0, 0x70($sp)
/* 3634 */ sw     $a1, 0x74($sp)
/* 3638 */ sw     $a3, 0x7C($sp)
/* 363C */ lb     $t6, 0x7F($sp)
/* 3640 */ lw     $t1, 0x0($a2)
/* 3644 */ lw     $t4, 0x70($sp)
/* 3648 */ andi   $t9, $t6, 0x1
/* 364C */ sll    $t2, $t9, 24
/* 3650 */ andi   $t0, $t6, 0x2
/* 3654 */ sll    $t7, $t0, 24
/* 3658 */ sra    $t3, $t2, 24
/* 365C */ sra    $t0, $t7, 24
/* 3660 */ bnez   $t3, .L366C
/* 3664 */ sw     $t3, 0x30($sp)
/* 3668 */ addiu  $t0, $zero, 0x1
.L366C:
/* 366C */ lw     $s0, 0xB8($t4)
/* 3670 */ lw     $a2, 0x4C($t4)
/* 3674 */ lw     $t5, 0x0($s0)
/* 3678 */ bnez   $t5, .L3684
/* 367C */ sw     $t5, 0x54($sp)
/* 3680 */ sw     $t4, 0x54($sp)
.L3684:
/* 3684 */ lb     $t8, 0x0($t1)
/* 3688 */ addiu  $t6, $t8, -0x1
/* 368C */ sltiu  $at, $t6, 0xE
/* 3690 */ beql   $at, $zero, .L3B58
/* 3694 */ lw     $t9, 0x30($sp)
/* 3698 */ lw     $at, GOT_ro($gp)
/* 369C */ sll    $t6, $t6, 2
/* 36A0 */ addu   $at, $at, $t6
/* 36A4 */ lw     $t6, %lo(jtbl_118)($at)
/* 36A8 */ addu   $t6, $t6, $gp
/* 36AC */ jr     $t6
/* 36B0 */ nop
.L36B4:
/* 36B4 */ lb     $t9, 0x7F($sp)
/* 36B8 */ andi   $t2, $t9, 0x8
/* 36BC */ sll    $t3, $t2, 24
/* 36C0 */ sra    $t5, $t3, 24
/* 36C4 */ bnel   $t5, $zero, .L3B58
/* 36C8 */ lw     $t9, 0x30($sp)
/* 36CC */ lh     $t7, 0x2($t1)
/* 36D0 */ andi   $t4, $t7, 0xFFF
/* 36D4 */ sh     $t4, 0x78($s0)
/* 36D8 */ lh     $t8, 0x2($t1)
/* 36DC */ sra    $t6, $t8, 8
/* 36E0 */ andi   $t9, $t6, 0xF0
/* 36E4 */ sb     $t9, 0x99($s0)
/* 36E8 */ lw     $t2, 0x74($sp)
/* 36EC */ lw     $t7, 0x54($sp)
/* 36F0 */ beql   $t2, $zero, .L3B58
/* 36F4 */ lw     $t9, 0x30($sp)
/* 36F8 */ lh     $t5, 0x78($s0)
/* 36FC */ lh     $t4, 0xA0($t7)
/* 3700 */ lw     $t3, 0x74($sp)
/* 3704 */ addiu  $v0, $zero, 0x1
/* 3708 */ bne    $t5, $t4, .L372C
/* 370C */ lw     $v1, 0x28($t3)
/* 3710 */ lb     $t8, 0x60($v1)
/* 3714 */ beqz   $t8, .L3724
/* 3718 */ nop
/* 371C */ b      .L372C
/* 3720 */ or     $v0, $zero, $zero
.L3724:
/* 3724 */ b      .L372C
/* 3728 */ addiu  $v0, $zero, 0x1
.L372C:
/* 372C */ beql   $t0, $zero, .L3B58
/* 3730 */ lw     $t9, 0x30($sp)
/* 3734 */ beqz   $v0, .L3B54
/* 3738 */ lw     $t6, 0x74($sp)
/* 373C */ beqz   $t6, .L3B54
/* 3740 */ lw     $t9, 0x54($sp)
/* 3744 */ lwc1   $f4, 0x14($v1)
/* 3748 */ lwc1   $f6, 0x98($t9)
/* 374C */ or     $a0, $s0, $zero
/* 3750 */ addiu  $a1, $zero, 0xA
/* 3754 */ mul.s  $f8, $f4, $f6
/* 3758 */ lui    $at, 0x4100
/* 375C */ swc1   $f8, 0x4($v1)
/* 3760 */ lh     $t2, 0xE2($s0)
/* 3764 */ beql   $t2, $zero, .L3798
/* 3768 */ mtc1   $at, $f2
/* 376C */ lw     $t9, GOT_text($gp)
/* 3770 */ lh     $a2, 0x64($s0)
/* 3774 */ sw     $t1, 0x3C($sp)
/* 3778 */ addiu  $t9, $t9, %lo(animseqGetCurve)
/* 377C */ jalr   $t9
/* 3780 */ addiu  $a2, $a2, -0x1
/* 3784 */ lw     $gp, 0x28($sp)
/* 3788 */ lw     $t1, 0x3C($sp)
/* 378C */ b      .L379C
/* 3790 */ mov.s  $f2, $f0
/* 3794 */ mtc1   $at, $f2
.L3798:
/* 3798 */ nop
.L379C:
/* 379C */ lui    $at, 0x3F80
/* 37A0 */ mtc1   $at, $f10
/* 37A4 */ or     $v0, $zero, $zero
/* 37A8 */ lui    $at, 0x4F80
/* 37AC */ c.lt.s $f2, $f10
/* 37B0 */ nop
/* 37B4 */ bc1f   .L37C4
/* 37B8 */ nop
/* 37BC */ b      .L37C4
/* 37C0 */ addiu  $v0, $zero, 0x1
.L37C4:
/* 37C4 */ lbu    $t3, 0x99($s0)
/* 37C8 */ lw     $a0, 0x54($sp)
/* 37CC */ lh     $a1, 0x78($s0)
/* 37D0 */ mtc1   $t3, $f16
/* 37D4 */ bgez   $t3, .L37E8
/* 37D8 */ cvt.s.w $f18, $f16
/* 37DC */ mtc1   $at, $f4
/* 37E0 */ nop
/* 37E4 */ add.s  $f18, $f18, $f4
.L37E8:
/* 37E8 */ lui    $at, 0x3B80
/* 37EC */ mtc1   $at, $f6
/* 37F0 */ lw     $t9, GOT_objSetAnim($gp)
/* 37F4 */ andi   $a3, $v0, 0xFF
/* 37F8 */ mul.s  $f8, $f18, $f6
/* 37FC */ sw     $t1, 0x3C($sp)
/* 3800 */ mfc1   $a2, $f8
/* 3804 */ jalr   $t9
/* 3808 */ nop
/* 380C */ lui    $at, 0x3F80
/* 3810 */ mtc1   $at, $f10
/* 3814 */ lw     $gp, 0x28($sp)
/* 3818 */ lw     $t1, 0x3C($sp)
/* 381C */ b      .L3B54
/* 3820 */ swc1   $f10, 0x20($s0)
.L3824:
/* 3824 */ lb     $t7, 0x7F($sp)
/* 3828 */ andi   $t5, $t7, 0x8
/* 382C */ sll    $t4, $t5, 24
/* 3830 */ sra    $t8, $t4, 24
/* 3834 */ bnel   $t8, $zero, .L3B58
/* 3838 */ lw     $t9, 0x30($sp)
/* 383C */ lb     $t6, 0x87($s0)
/* 3840 */ beql   $t6, $zero, .L3870
/* 3844 */ lb     $t5, 0x84($s0)
/* 3848 */ lw     $t2, GOT_bss($gp)
/* 384C */ lb     $t9, 0x63($s0)
/* 3850 */ addiu  $t2, $t2, %lo(bss_198)
/* 3854 */ addu   $t3, $t9, $t2
/* 3858 */ lb     $t7, 0x0($t3)
/* 385C */ beql   $t7, $zero, .L3870
/* 3860 */ lb     $t5, 0x84($s0)
/* 3864 */ b      .L3B54
/* 3868 */ sb     $zero, 0x84($s0)
/* 386C */ lb     $t5, 0x84($s0)
.L3870:
/* 3870 */ addiu  $t4, $zero, 0x1
/* 3874 */ subu   $t8, $t4, $t5
/* 3878 */ b      .L3B54
/* 387C */ sb     $t8, 0x84($s0)
.L3880:
/* 3880 */ lb     $t6, 0x86($s0)
/* 3884 */ addiu  $t9, $zero, 0x1
/* 3888 */ subu   $t2, $t9, $t6
/* 388C */ b      .L3B54
/* 3890 */ sb     $t2, 0x86($s0)
.L3894:
/* 3894 */ lb     $t3, 0x7F($sp)
/* 3898 */ lb     $t8, 0x7F($sp)
/* 389C */ andi   $t7, $t3, 0x8
/* 38A0 */ sll    $t4, $t7, 24
/* 38A4 */ sra    $t5, $t4, 24
/* 38A8 */ bnez   $t5, .L3B54
/* 38AC */ andi   $t9, $t8, 0x4
/* 38B0 */ bnel   $t9, $zero, .L3B58
/* 38B4 */ lw     $t9, 0x30($sp)
/* 38B8 */ lw     $t9, GOT_text($gp)
/* 38BC */ lw     $a0, 0x70($sp)
/* 38C0 */ or     $a1, $s0, $zero
/* 38C4 */ addiu  $t9, $t9, %lo(animseqToggleObject)
/* 38C8 */ jalr   $t9
/* 38CC */ sw     $t1, 0x3C($sp)
/* 38D0 */ lw     $gp, 0x28($sp)
/* 38D4 */ lw     $t1, 0x3C($sp)
/* 38D8 */ sw     $v0, 0x54($sp)
/* 38DC */ addiu  $t6, $zero, -0x1
/* 38E0 */ b      .L3B54
/* 38E4 */ sh     $t6, 0xA2($v0)
.L38E8:
/* 38E8 */ lw     $a0, GOT_bss($gp)
/* 38EC */ addiu  $a0, $a0, %lo(bss_690)
/* 38F0 */ beqz   $t0, .L3940
/* 38F4 */ lw     $v1, 0x0($a0)
/* 38F8 */ lh     $t2, 0x2($t1)
/* 38FC */ slti   $at, $v1, 0x14
/* 3900 */ blezl  $t2, .L3944
/* 3904 */ lh     $t6, 0x72($s0)
/* 3908 */ beql   $at, $zero, .L3944
/* 390C */ lh     $t6, 0x72($s0)
/* 3910 */ lw     $t7, GOT_bss($gp)
/* 3914 */ sll    $t3, $v1, 3
/* 3918 */ addiu  $t4, $t1, 0x4
/* 391C */ addiu  $t7, $t7, %lo(bss_5F0)
/* 3920 */ addu   $v0, $t3, $t7
/* 3924 */ sw     $t4, 0x0($v0)
/* 3928 */ lh     $t5, 0x64($s0)
/* 392C */ addiu  $t9, $v1, 0x1
/* 3930 */ sh     $t5, 0x6($v0)
/* 3934 */ lh     $t8, 0x2($t1)
/* 3938 */ sw     $t9, 0x0($a0)
/* 393C */ sh     $t8, 0x4($v0)
.L3940:
/* 3940 */ lh     $t6, 0x72($s0)
.L3944:
/* 3944 */ lh     $t2, 0x2($t1)
/* 3948 */ addu   $t3, $t6, $t2
/* 394C */ b      .L3B54
/* 3950 */ sh     $t3, 0x72($s0)
.L3954:
/* 3954 */ lb     $t7, 0x7F($sp)
/* 3958 */ andi   $t4, $t7, 0x8
/* 395C */ sll    $t5, $t4, 24
/* 3960 */ sra    $t8, $t5, 24
/* 3964 */ bnel   $t8, $zero, .L3B58
/* 3968 */ lw     $t9, 0x30($sp)
/* 396C */ beqz   $t0, .L3B54
/* 3970 */ lw     $t9, 0x74($sp)
/* 3974 */ beql   $t9, $zero, .L3B58
/* 3978 */ lw     $t9, 0x30($sp)
/* 397C */ lw     $v0, 0x0($t9)
/* 3980 */ lw     $t6, 0x1C($v0)
/* 3984 */ beql   $t6, $zero, .L3B58
/* 3988 */ lw     $t9, 0x30($sp)
/* 398C */ lh     $v1, 0x2($t1)
/* 3990 */ mtc1   $zero, $f4
/* 3994 */ lui    $at, 0x3F80
/* 3998 */ sra    $t2, $v1, 8
/* 399C */ andi   $t3, $t2, 0xFF
/* 39A0 */ mtc1   $t3, $f16
/* 39A4 */ andi   $a2, $v1, 0xFF
/* 39A8 */ lw     $a0, 0x74($sp)
/* 39AC */ cvt.s.w $f0, $f16
/* 39B0 */ addiu  $a2, $a2, -0x1
/* 39B4 */ andi   $t0, $v1, 0xFF
/* 39B8 */ c.eq.s $f0, $f4
/* 39BC */ nop
/* 39C0 */ bc1tl  .L39DC
/* 39C4 */ mtc1   $at, $f0
/* 39C8 */ lui    $at, 0x3F80
/* 39CC */ mtc1   $at, $f18
/* 39D0 */ b      .L39E0
/* 39D4 */ div.s  $f0, $f18, $f0
/* 39D8 */ mtc1   $at, $f0
.L39DC:
/* 39DC */ nop
.L39E0:
/* 39E0 */ lbu    $t7, 0x71($v0)
/* 39E4 */ slti   $at, $t0, 0xF
/* 39E8 */ andi   $t4, $t7, 0x1
/* 39EC */ beql   $t4, $zero, .L3A3C
/* 39F0 */ lw     $v0, 0x30($a0)
/* 39F4 */ beql   $at, $zero, .L3A3C
/* 39F8 */ lw     $v0, 0x30($a0)
/* 39FC */ lw     $a0, 0x74($sp)
/* 3A00 */ lw     $t9, GOT_modelSetMorph($gp)
/* 3A04 */ mfc1   $a3, $f0
/* 3A08 */ lw     $v0, 0x30($a0)
/* 3A0C */ addiu  $t8, $zero, 0x2
/* 3A10 */ addiu  $a2, $t0, -0x1
/* 3A14 */ lb     $a1, 0x2D($v0)
/* 3A18 */ sw     $t1, 0x3C($sp)
/* 3A1C */ sw     $zero, 0x14($sp)
/* 3A20 */ sw     $t8, 0x10($sp)
/* 3A24 */ jalr   $t9
/* 3A28 */ addiu  $v0, $v0, 0x20
/* 3A2C */ lw     $gp, 0x28($sp)
/* 3A30 */ b      .L3B54
/* 3A34 */ lw     $t1, 0x3C($sp)
/* 3A38 */ lw     $v0, 0x30($a0)
.L3A3C:
/* 3A3C */ lw     $t9, GOT_modelSetMorph($gp)
/* 3A40 */ mfc1   $a3, $f0
/* 3A44 */ lb     $a1, 0xD($v0)
/* 3A48 */ sw     $t1, 0x3C($sp)
/* 3A4C */ sw     $zero, 0x14($sp)
/* 3A50 */ jalr   $t9
/* 3A54 */ sw     $zero, 0x10($sp)
/* 3A58 */ lw     $gp, 0x28($sp)
/* 3A5C */ b      .L3B54
/* 3A60 */ lw     $t1, 0x3C($sp)
.L3A64:
/* 3A64 */ lb     $t6, 0x7F($sp)
/* 3A68 */ andi   $t2, $t6, 0x8
/* 3A6C */ sll    $t3, $t2, 24
/* 3A70 */ sra    $t7, $t3, 24
/* 3A74 */ bnel   $t7, $zero, .L3B58
/* 3A78 */ lw     $t9, 0x30($sp)
/* 3A7C */ lw     $t4, GOT_gDLL_hud($gp)
/* 3A80 */ lh     $a0, 0x2($t1)
/* 3A84 */ sw     $t1, 0x3C($sp)
/* 3A88 */ lw     $t4, 0x0($t4)
/* 3A8C */ addiu  $a1, $zero, 0xA0
/* 3A90 */ addiu  $a2, $zero, 0x8C
/* 3A94 */ lw     $t5, 0x0($t4)
/* 3A98 */ lw     $t9, 0x38($t5)  # gDLL_hud[13]
/* 3A9C */ jalr   $t9
/* 3AA0 */ nop
/* 3AA4 */ lw     $gp, 0x28($sp)
/* 3AA8 */ b      .L3B54
/* 3AAC */ lw     $t1, 0x3C($sp)
.L3AB0:
/* 3AB0 */ lw     $t8, 0x30($sp)
/* 3AB4 */ bnel   $t8, $zero, .L3B58
/* 3AB8 */ lw     $t9, 0x30($sp)
/* 3ABC */ lh     $t6, 0x2($t1)
/* 3AC0 */ addiu  $at, $zero, 0x8
/* 3AC4 */ sra    $t2, $t6, 12
/* 3AC8 */ andi   $t3, $t2, 0xF
/* 3ACC */ beql   $t3, $at, .L3B58
/* 3AD0 */ lw     $t9, 0x30($sp)
/* 3AD4 */ lw     $a1, GOT_bss($gp)
/* 3AD8 */ addiu  $a1, $a1, %lo(bss_88)
/* 3ADC */ lb     $v1, 0x0($a1)
/* 3AE0 */ slti   $at, $v1, 0xA
/* 3AE4 */ beql   $at, $zero, .L3B58
/* 3AE8 */ lw     $t9, 0x30($sp)
/* 3AEC */ lw     $t4, GOT_bss($gp)
/* 3AF0 */ lw     $t5, 0x54($sp)
/* 3AF4 */ sll    $t7, $v1, 3
/* 3AF8 */ addiu  $t4, $t4, %lo(bss_38)
/* 3AFC */ addu   $v0, $t7, $t4
/* 3B00 */ sw     $t5, 0x0($v0)
/* 3B04 */ lh     $t9, 0x2($t1)
/* 3B08 */ addiu  $at, $zero, 0xB
/* 3B0C */ addiu  $t3, $v1, 0x1
/* 3B10 */ sra    $t8, $t9, 12
/* 3B14 */ andi   $t6, $t8, 0xF
/* 3B18 */ sb     $t6, 0x6($v0)
/* 3B1C */ lb     $a0, 0x6($v0)
/* 3B20 */ beq    $a0, $at, .L3B30
/* 3B24 */ addiu  $at, $zero, 0xC
/* 3B28 */ bnel   $a0, $at, .L3B44
/* 3B2C */ lh     $t7, 0x2($t1)
.L3B30:
/* 3B30 */ lh     $t2, 0x6($t1)
/* 3B34 */ sb     $t3, 0x0($a1)
/* 3B38 */ b      .L3B54
/* 3B3C */ sh     $t2, 0x4($v0)
/* 3B40 */ lh     $t7, 0x2($t1)
.L3B44:
/* 3B44 */ addiu  $t5, $v1, 0x1
/* 3B48 */ sb     $t5, 0x0($a1)
/* 3B4C */ andi   $t4, $t7, 0xFFF
/* 3B50 */ sh     $t4, 0x4($v0)
.L3B54:
/* 3B54 */ lw     $t9, 0x30($sp)
.L3B58:
/* 3B58 */ beqz   $t9, .L3B68
/* 3B5C */ nop
/* 3B60 */ b      .L4144
/* 3B64 */ or     $v0, $zero, $zero
.L3B68:
/* 3B68 */ lw     $t8, GOT_bss($gp)
/* 3B6C */ lb     $v0, 0x0($t1)
/* 3B70 */ lb     $t8, %lo(bss_89)($t8)
/* 3B74 */ addiu  $t4, $v0, -0x6
/* 3B78 */ sltiu  $at, $t4, 0xA
/* 3B7C */ bnel   $t8, $zero, .L3B98
/* 3B80 */ addiu  $at, $zero, 0xD
/* 3B84 */ lw     $t6, GOT_bss($gp)
/* 3B88 */ lb     $t6, %lo(bss_8A)($t6)
/* 3B8C */ beqz   $t6, .L3C14
/* 3B90 */ nop
/* 3B94 */ addiu  $at, $zero, 0xD
.L3B98:
/* 3B98 */ bne    $v0, $at, .L3C0C
/* 3B9C */ nop
/* 3BA0 */ lh     $v1, 0x2($t1)
/* 3BA4 */ lw     $a1, 0x54($sp)
/* 3BA8 */ addiu  $at, $zero, 0x2
/* 3BAC */ sra    $v0, $v1, 12
/* 3BB0 */ andi   $t2, $v0, 0xF
/* 3BB4 */ beq    $t2, $at, .L3BD0
/* 3BB8 */ or     $a0, $a1, $zero
/* 3BBC */ addiu  $at, $zero, 0x6
/* 3BC0 */ beq    $t2, $at, .L3BF4
/* 3BC4 */ nop
/* 3BC8 */ b      .L4144
/* 3BCC */ or     $v0, $zero, $zero
.L3BD0:
/* 3BD0 */ lw     $t9, GOT_envFxActionStart($gp)
/* 3BD4 */ or     $a2, $v1, $zero
/* 3BD8 */ andi   $t7, $a2, 0xFFF
/* 3BDC */ or     $a2, $t7, $zero
/* 3BE0 */ jalr   $t9
/* 3BE4 */ or     $a3, $zero, $zero
/* 3BE8 */ lw     $gp, 0x28($sp)
/* 3BEC */ b      .L4144
/* 3BF0 */ or     $v0, $zero, $zero
.L3BF4:
/* 3BF4 */ lw     $t9, GOT_mapWarp($gp)
/* 3BF8 */ andi   $a0, $v1, 0xFFF
/* 3BFC */ or     $a1, $zero, $zero
/* 3C00 */ jalr   $t9
/* 3C04 */ nop
/* 3C08 */ lw     $gp, 0x28($sp)
.L3C0C:
/* 3C0C */ b      .L4144
/* 3C10 */ or     $v0, $zero, $zero
.L3C14:
/* 3C14 */ beql   $at, $zero, .L4144
/* 3C18 */ or     $v0, $zero, $zero
/* 3C1C */ lw     $at, GOT_ro($gp)
/* 3C20 */ sll    $t4, $t4, 2
/* 3C24 */ addu   $at, $at, $t4
/* 3C28 */ lw     $t4, %lo(jtbl_150)($at)
/* 3C2C */ addu   $t4, $t4, $gp
/* 3C30 */ jr     $t4
/* 3C34 */ nop
.L3C38:
/* 3C38 */ lb     $t5, 0x7F($sp)
/* 3C3C */ andi   $t9, $t5, 0x8
/* 3C40 */ sll    $t8, $t9, 24
/* 3C44 */ sra    $t6, $t8, 24
/* 3C48 */ bnel   $t6, $zero, .L4144
/* 3C4C */ or     $v0, $zero, $zero
/* 3C50 */ lh     $v1, 0x2($t1)
/* 3C54 */ addiu  $at, $zero, 0xF
/* 3C58 */ lw     $a0, 0x70($sp)
/* 3C5C */ sra    $t0, $v1, 12
/* 3C60 */ andi   $t2, $t0, 0xF
/* 3C64 */ beq    $t2, $at, .L3CB8
/* 3C68 */ andi   $a1, $v1, 0xFFF
/* 3C6C */ lw     $t4, GOT_gDLL_amsfx($gp)
/* 3C70 */ sw     $zero, 0x10($sp)
/* 3C74 */ sw     $zero, 0x14($sp)
/* 3C78 */ lw     $t4, 0x0($t4)
/* 3C7C */ sw     $zero, 0x18($sp)
/* 3C80 */ sll    $a2, $t2, 3
/* 3C84 */ lw     $t5, 0x0($t4)
/* 3C88 */ subu   $a2, $a2, $t2
/* 3C8C */ addiu  $a2, $a2, 0x16
/* 3C90 */ lw     $t9, 0xC($t5)  # gDLL_amsfx[2]
/* 3C94 */ addiu  $a1, $a1, 0x1
/* 3C98 */ andi   $t3, $a1, 0xFFFF
/* 3C9C */ andi   $t7, $a2, 0xFF
/* 3CA0 */ or     $a2, $t7, $zero
/* 3CA4 */ or     $a1, $t3, $zero
/* 3CA8 */ jalr   $t9
/* 3CAC */ or     $a3, $zero, $zero
/* 3CB0 */ b      .L4140
/* 3CB4 */ lw     $gp, 0x28($sp)
.L3CB8:
/* 3CB8 */ lw     $t8, GOT_gDLL_amsfx($gp)
/* 3CBC */ lw     $a0, 0x40($s0)
/* 3CC0 */ sw     $t1, 0x3C($sp)
/* 3CC4 */ lw     $t8, 0x0($t8)
/* 3CC8 */ lw     $t6, 0x0($t8)
/* 3CCC */ lw     $t9, 0x24($t6)  # gDLL_amsfx[8]
/* 3CD0 */ jalr   $t9
/* 3CD4 */ nop
/* 3CD8 */ lw     $gp, 0x28($sp)
/* 3CDC */ beqz   $v0, .L3D0C
/* 3CE0 */ lw     $t1, 0x3C($sp)
/* 3CE4 */ lw     $t2, GOT_gDLL_amsfx($gp)
/* 3CE8 */ lw     $a0, 0x40($s0)
/* 3CEC */ sw     $t1, 0x3C($sp)
/* 3CF0 */ lw     $t2, 0x0($t2)
/* 3CF4 */ lw     $t3, 0x0($t2)
/* 3CF8 */ lw     $t9, 0x1C($t3)  # gDLL_amsfx[6]
/* 3CFC */ jalr   $t9
/* 3D00 */ nop
/* 3D04 */ lw     $gp, 0x28($sp)
/* 3D08 */ lw     $t1, 0x3C($sp)
.L3D0C:
/* 3D0C */ lw     $t9, GOT_text($gp)
/* 3D10 */ addiu  $t7, $zero, 0x7D00
/* 3D14 */ sh     $t7, 0x4A($s0)
/* 3D18 */ lh     $a2, 0x64($s0)
/* 3D1C */ addiu  $t9, $t9, %lo(animseqGetCurve)
/* 3D20 */ sw     $t1, 0x3C($sp)
/* 3D24 */ or     $a0, $s0, $zero
/* 3D28 */ jalr   $t9
/* 3D2C */ addiu  $a1, $zero, 0x12
/* 3D30 */ lw     $gp, 0x28($sp)
/* 3D34 */ lw     $t1, 0x3C($sp)
/* 3D38 */ trunc.w.s $f6, $f0
/* 3D3C */ lw     $t2, GOT_gDLL_amsfx($gp)
/* 3D40 */ lh     $a1, 0x2($t1)
/* 3D44 */ sw     $zero, 0x18($sp)
/* 3D48 */ lw     $t2, 0x0($t2)
/* 3D4C */ sw     $zero, 0x14($sp)
/* 3D50 */ sw     $zero, 0x10($sp)
/* 3D54 */ lw     $t3, 0x0($t2)
/* 3D58 */ mfc1   $a2, $f6
/* 3D5C */ andi   $t4, $a1, 0xFFF
/* 3D60 */ lw     $t9, 0xC($t3)  # gDLL_amsfx[2]
/* 3D64 */ addiu  $a1, $t4, 0x1
/* 3D68 */ andi   $t5, $a1, 0xFFFF
/* 3D6C */ andi   $t6, $a2, 0xFF
/* 3D70 */ or     $a2, $t6, $zero
/* 3D74 */ or     $a1, $t5, $zero
/* 3D78 */ lw     $a0, 0x70($sp)
/* 3D7C */ jalr   $t9
/* 3D80 */ addiu  $a3, $s0, 0x40
/* 3D84 */ b      .L4140
/* 3D88 */ lw     $gp, 0x28($sp)
.L3D8C:
/* 3D8C */ lh     $v1, 0x2($t1)
/* 3D90 */ lw     $at, GOT_ro($gp)
/* 3D94 */ sra    $t7, $v1, 12
/* 3D98 */ andi   $t4, $t7, 0xF
/* 3D9C */ sll    $t4, $t4, 2
/* 3DA0 */ addu   $at, $at, $t4
/* 3DA4 */ lw     $t4, %lo(jtbl_178)($at)
/* 3DA8 */ addu   $t4, $t4, $gp
/* 3DAC */ jr     $t4
/* 3DB0 */ nop
.L3DB4:
/* 3DB4 */ lb     $t5, 0x7F($sp)
/* 3DB8 */ andi   $t8, $t5, 0x8
/* 3DBC */ sll    $t6, $t8, 24
/* 3DC0 */ sra    $t2, $t6, 24
/* 3DC4 */ bnel   $t2, $zero, .L4144
/* 3DC8 */ or     $v0, $zero, $zero
/* 3DCC */ lw     $t9, GOT_gDLL_amseq2($gp)
/* 3DD0 */ sw     $zero, 0x10($sp)
/* 3DD4 */ andi   $a1, $v1, 0xFFF
/* 3DD8 */ lw     $t9, 0x0($t9)
/* 3DDC */ addiu  $a1, $a1, 0x1
/* 3DE0 */ andi   $t3, $a1, 0xFFFF
/* 3DE4 */ lw     $t7, 0x0($t9)
/* 3DE8 */ or     $a1, $t3, $zero
/* 3DEC */ lw     $a0, 0x70($sp)
/* 3DF0 */ lw     $t9, 0x4($t7)  # gDLL_amseq2[0]
/* 3DF4 */ or     $a2, $zero, $zero
/* 3DF8 */ or     $a3, $zero, $zero
/* 3DFC */ jalr   $t9
/* 3E00 */ nop
/* 3E04 */ b      .L4140
/* 3E08 */ lw     $gp, 0x28($sp)
.L3E0C:
/* 3E0C */ lw     $t9, GOT_envFxActionStart($gp)
/* 3E10 */ lw     $a1, 0x54($sp)
/* 3E14 */ or     $a2, $v1, $zero
/* 3E18 */ andi   $t5, $a2, 0xFFF
/* 3E1C */ or     $a2, $t5, $zero
/* 3E20 */ or     $a3, $zero, $zero
/* 3E24 */ jalr   $t9
/* 3E28 */ or     $a0, $a1, $zero
/* 3E2C */ b      .L4140
/* 3E30 */ lw     $gp, 0x28($sp)
.L3E34:
/* 3E34 */ lb     $t8, 0x7F($sp)
/* 3E38 */ andi   $t6, $t8, 0x8
/* 3E3C */ sll    $t2, $t6, 24
/* 3E40 */ sra    $t3, $t2, 24
/* 3E44 */ bnel   $t3, $zero, .L4144
/* 3E48 */ or     $v0, $zero, $zero
/* 3E4C */ lw     $t9, GOT_mapWarp($gp)
/* 3E50 */ andi   $a0, $v1, 0xFFF
/* 3E54 */ or     $a1, $zero, $zero
/* 3E58 */ jalr   $t9
/* 3E5C */ nop
/* 3E60 */ b      .L4140
/* 3E64 */ lw     $gp, 0x28($sp)
.L3E68:
/* 3E68 */ lb     $t7, 0x7F($sp)
/* 3E6C */ andi   $t9, $t7, 0x8
/* 3E70 */ sll    $t4, $t9, 24
/* 3E74 */ sra    $t5, $t4, 24
/* 3E78 */ bnel   $t5, $zero, .L4144
/* 3E7C */ or     $v0, $zero, $zero
/* 3E80 */ lw     $a0, 0x30($s0)
/* 3E84 */ beqz   $a0, .L3EB0
/* 3E88 */ nop
/* 3E8C */ lw     $t8, GOT_gDLL_amsfx($gp)
/* 3E90 */ sw     $t1, 0x3C($sp)
/* 3E94 */ lw     $t8, 0x0($t8)
/* 3E98 */ lw     $t6, 0x0($t8)
/* 3E9C */ lw     $t9, 0x1C($t6)  # gDLL_amsfx[6]
/* 3EA0 */ jalr   $t9
/* 3EA4 */ nop
/* 3EA8 */ lw     $gp, 0x28($sp)
/* 3EAC */ lw     $t1, 0x3C($sp)
.L3EB0:
/* 3EB0 */ lw     $t5, GOT_gDLL_amsfx($gp)
/* 3EB4 */ sw     $zero, 0x30($s0)
/* 3EB8 */ lh     $v1, 0x2($t1)
/* 3EBC */ lw     $t5, 0x0($t5)
/* 3EC0 */ sw     $zero, 0x18($sp)
/* 3EC4 */ sw     $zero, 0x14($sp)
/* 3EC8 */ sw     $zero, 0x10($sp)
/* 3ECC */ lw     $t8, 0x0($t5)
/* 3ED0 */ sra    $a2, $v1, 12
/* 3ED4 */ andi   $t3, $a2, 0xF
/* 3ED8 */ sll    $t7, $t3, 3
/* 3EDC */ lw     $t9, 0xC($t8)  # gDLL_amsfx[2]
/* 3EE0 */ subu   $t7, $t7, $t3
/* 3EE4 */ andi   $a1, $v1, 0xFFF
/* 3EE8 */ addiu  $a1, $a1, 0x1
/* 3EEC */ addiu  $a2, $t7, 0x16
/* 3EF0 */ andi   $t4, $a2, 0xFF
/* 3EF4 */ andi   $t2, $a1, 0xFFFF
/* 3EF8 */ or     $a1, $t2, $zero
/* 3EFC */ or     $a2, $t4, $zero
/* 3F00 */ lw     $a0, 0x70($sp)
/* 3F04 */ jalr   $t9
/* 3F08 */ addiu  $a3, $s0, 0x30
/* 3F0C */ b      .L4140
/* 3F10 */ lw     $gp, 0x28($sp)
.L3F14:
/* 3F14 */ lb     $t6, 0x7F($sp)
/* 3F18 */ andi   $t2, $t6, 0x8
/* 3F1C */ sll    $t3, $t2, 24
/* 3F20 */ sra    $t7, $t3, 24
/* 3F24 */ bnel   $t7, $zero, .L4144
/* 3F28 */ or     $v0, $zero, $zero
/* 3F2C */ sb     $v1, 0x9A($s0)
/* 3F30 */ b      .L4140
/* 3F34 */ sb     $v1, 0x9B($s0)
.L3F38:
/* 3F38 */ lb     $t8, 0x7F($sp)
/* 3F3C */ andi   $t9, $t8, 0x8
/* 3F40 */ sll    $t6, $t9, 24
/* 3F44 */ sra    $t2, $t6, 24
/* 3F48 */ bnel   $t2, $zero, .L4144
/* 3F4C */ or     $v0, $zero, $zero
/* 3F50 */ b      .L4140
/* 3F54 */ sb     $v1, 0x9A($s0)
.L3F58:
/* 3F58 */ lb     $t7, 0x7F($sp)
/* 3F5C */ andi   $t4, $t7, 0x8
/* 3F60 */ sll    $t5, $t4, 24
/* 3F64 */ sra    $t8, $t5, 24
/* 3F68 */ bnel   $t8, $zero, .L4144
/* 3F6C */ or     $v0, $zero, $zero
/* 3F70 */ andi   $t9, $v1, 0xFFF
/* 3F74 */ b      .L4140
/* 3F78 */ sb     $t9, 0x9B($s0)
.L3F7C:
/* 3F7C */ lb     $t6, 0x7F($sp)
/* 3F80 */ andi   $t2, $t6, 0x8
/* 3F84 */ sll    $t3, $t2, 24
/* 3F88 */ sra    $t7, $t3, 24
/* 3F8C */ bnel   $t7, $zero, .L4144
/* 3F90 */ or     $v0, $zero, $zero
/* 3F94 */ lw     $t9, GOT_text($gp)
/* 3F98 */ or     $a0, $s0, $zero
/* 3F9C */ sw     $t1, 0x3C($sp)
/* 3FA0 */ addiu  $t9, $t9, %lo(animseqFreeSoundSlot)
/* 3FA4 */ jalr   $t9
/* 3FA8 */ nop
/* 3FAC */ lw     $t1, 0x3C($sp)
/* 3FB0 */ addiu  $at, $zero, 0xF
/* 3FB4 */ lw     $gp, 0x28($sp)
/* 3FB8 */ lh     $v1, 0x2($t1)
/* 3FBC */ lw     $a0, 0x70($sp)
/* 3FC0 */ sra    $t0, $v1, 12
/* 3FC4 */ andi   $t4, $t0, 0xF
/* 3FC8 */ beq    $t4, $at, .L4050
/* 3FCC */ andi   $a1, $v1, 0xFFF
/* 3FD0 */ lw     $t2, GOT_gDLL_amsfx($gp)
/* 3FD4 */ lb     $t9, 0x8A($s0)
/* 3FD8 */ sw     $t1, 0x3C($sp)
/* 3FDC */ lw     $t2, 0x0($t2)
/* 3FE0 */ sw     $zero, 0x18($sp)
/* 3FE4 */ sw     $zero, 0x14($sp)
/* 3FE8 */ sw     $zero, 0x10($sp)
/* 3FEC */ lw     $t3, 0x0($t2)
/* 3FF0 */ sll    $a2, $t4, 3
/* 3FF4 */ sll    $t6, $t9, 2
/* 3FF8 */ lw     $t9, 0xC($t3)  # gDLL_amsfx[2]
/* 3FFC */ subu   $a2, $a2, $t4
/* 4000 */ addiu  $a2, $a2, 0x16
/* 4004 */ addiu  $a1, $a1, 0x1
/* 4008 */ andi   $t5, $a1, 0xFFFF
/* 400C */ andi   $t8, $a2, 0xFF
/* 4010 */ addu   $a3, $s0, $t6
/* 4014 */ addiu  $a3, $a3, 0x34
/* 4018 */ or     $a2, $t8, $zero
/* 401C */ jalr   $t9
/* 4020 */ or     $a1, $t5, $zero
/* 4024 */ lb     $a0, 0x8A($s0)
/* 4028 */ lw     $gp, 0x28($sp)
/* 402C */ lw     $t1, 0x3C($sp)
/* 4030 */ addiu  $t7, $a0, 0x1
/* 4034 */ sb     $t7, 0x8A($s0)
/* 4038 */ lb     $t4, 0x8A($s0)
/* 403C */ slti   $at, $t4, 0x3
/* 4040 */ bnel   $at, $zero, .L4124
/* 4044 */ lbu    $t2, 0x5($t1)
/* 4048 */ b      .L4120
/* 404C */ sb     $zero, 0x8A($s0)
.L4050:
/* 4050 */ lw     $t5, GOT_gDLL_amsfx($gp)
/* 4054 */ lw     $a0, 0x40($s0)
/* 4058 */ sw     $t1, 0x3C($sp)
/* 405C */ lw     $t5, 0x0($t5)
/* 4060 */ lw     $t8, 0x0($t5)
/* 4064 */ lw     $t9, 0x24($t8)  # gDLL_amsfx[8]
/* 4068 */ jalr   $t9
/* 406C */ nop
/* 4070 */ lw     $gp, 0x28($sp)
/* 4074 */ beqz   $v0, .L40A4
/* 4078 */ lw     $t1, 0x3C($sp)
/* 407C */ lw     $t6, GOT_gDLL_amsfx($gp)
/* 4080 */ lw     $a0, 0x40($s0)
/* 4084 */ sw     $t1, 0x3C($sp)
/* 4088 */ lw     $t6, 0x0($t6)
/* 408C */ lw     $t2, 0x0($t6)
/* 4090 */ lw     $t9, 0x1C($t2)  # gDLL_amsfx[6]
/* 4094 */ jalr   $t9
/* 4098 */ nop
/* 409C */ lw     $gp, 0x28($sp)
/* 40A0 */ lw     $t1, 0x3C($sp)
.L40A4:
/* 40A4 */ lw     $t9, GOT_text($gp)
/* 40A8 */ lh     $a2, 0x64($s0)
/* 40AC */ sw     $t1, 0x3C($sp)
/* 40B0 */ addiu  $t9, $t9, %lo(animseqGetCurve)
/* 40B4 */ or     $a0, $s0, $zero
/* 40B8 */ jalr   $t9
/* 40BC */ addiu  $a1, $zero, 0x12
/* 40C0 */ lw     $gp, 0x28($sp)
/* 40C4 */ lw     $t1, 0x3C($sp)
/* 40C8 */ trunc.w.s $f8, $f0
/* 40CC */ lw     $t8, GOT_gDLL_amsfx($gp)
/* 40D0 */ lh     $a1, 0x2($t1)
/* 40D4 */ sw     $zero, 0x18($sp)
/* 40D8 */ lw     $t8, 0x0($t8)
/* 40DC */ sw     $zero, 0x14($sp)
/* 40E0 */ sw     $zero, 0x10($sp)
/* 40E4 */ lw     $t6, 0x0($t8)
/* 40E8 */ mfc1   $a2, $f8
/* 40EC */ andi   $t3, $a1, 0xFFF
/* 40F0 */ lw     $t9, 0xC($t6)  # gDLL_amsfx[2]
/* 40F4 */ addiu  $a1, $t3, 0x1
/* 40F8 */ andi   $t7, $a1, 0xFFFF
/* 40FC */ andi   $t5, $a2, 0xFF
/* 4100 */ or     $a2, $t5, $zero
/* 4104 */ or     $a1, $t7, $zero
/* 4108 */ lw     $a0, 0x70($sp)
/* 410C */ jalr   $t9
/* 4110 */ addiu  $a3, $s0, 0x40
/* 4114 */ lw     $gp, 0x28($sp)
/* 4118 */ lw     $t1, 0x3C($sp)
/* 411C */ addiu  $a0, $zero, 0x3
.L4120:
/* 4120 */ lbu    $t2, 0x5($t1)
.L4124:
/* 4124 */ lh     $t7, 0x6($t1)
/* 4128 */ addiu  $t3, $zero, 0x63
/* 412C */ sll    $t4, $a0, 1
/* 4130 */ sb     $t3, 0x4($t1)
/* 4134 */ addu   $t5, $s0, $t4
/* 4138 */ sb     $t2, 0x1($t1)
/* 413C */ sh     $t7, 0x44($t5)
.L4140:
/* 4140 */ or     $v0, $zero, $zero
.L4144:
/* 4144 */ lw     $ra, 0x2C($sp)
/* 4148 */ lw     $s0, 0x24($sp)
/* 414C */ addiu  $sp, $sp, 0x70
/* 4150 */ jr     $ra
/* 4154 */ nop

# Finds a free sound place or stops the oldest sound.
glabel animseqFreeSoundSlot
/* 4158 */ lui    $gp, 0x0
/* 415C */ ori    $gp, $gp, 0x0
/* 4160 */ nop
/* 4164 */ addiu  $sp, $sp, -0x20
/* 4168 */ sw     $ra, 0x1C($sp)
/* 416C */ sw     $gp, 0x18($sp)
/* 4170 */ or     $a2, $a0, $zero
/* 4174 */ lb     $a1, 0x8A($a2)
/* 4178 */ or     $v1, $zero, $zero
/* 417C */ addiu  $at, $zero, 0x4
/* 4180 */ sll    $t6, $a1, 2
/* 4184 */ addu   $t7, $a2, $t6
/* 4188 */ lw     $a3, 0x34($t7)
/* 418C */ beql   $a3, $zero, .L421C
/* 4190 */ or     $v0, $a1, $zero
/* 4194 */ lw     $t8, 0x34($a2)
/* 4198 */ addiu  $a0, $zero, 0x3
/* 419C */ beqz   $t8, .L41C8
/* 41A0 */ nop
/* 41A4 */ sll    $t9, $zero, 2
/* 41A8 */ addu   $v0, $a2, $t9
/* 41AC */ lw     $t0, 0x38($v0)
.L41B0:
/* 41B0 */ addiu  $v1, $v1, 0x1
/* 41B4 */ addiu  $v0, $v0, 0x4
/* 41B8 */ beqz   $t0, .L41C8
/* 41BC */ nop
/* 41C0 */ bnel   $v1, $a0, .L41B0
/* 41C4 */ lw     $t0, 0x38($v0)
.L41C8:
/* 41C8 */ bne    $v1, $at, .L4210
/* 41CC */ addiu  $t6, $v1, -0x1
/* 41D0 */ lw     $t1, GOT_gDLL_amsfx($gp)
/* 41D4 */ sw     $a2, 0x20($sp)
/* 41D8 */ or     $a0, $a3, $zero
/* 41DC */ lw     $t1, 0x0($t1)
/* 41E0 */ lw     $t2, 0x0($t1)
/* 41E4 */ lw     $t9, 0x1C($t2)  # gDLL_amsfx[6]
/* 41E8 */ jalr   $t9
/* 41EC */ nop
/* 41F0 */ lw     $a2, 0x20($sp)
/* 41F4 */ lw     $gp, 0x18($sp)
/* 41F8 */ lb     $t3, 0x8A($a2)
/* 41FC */ sll    $t4, $t3, 2
/* 4200 */ addu   $t5, $a2, $t4
/* 4204 */ sw     $zero, 0x34($t5)
/* 4208 */ b      .L4218
/* 420C */ lb     $a1, 0x8A($a2)
.L4210:
/* 4210 */ sb     $t6, 0x8A($a2)
/* 4214 */ lb     $a1, 0x8A($a2)
.L4218:
/* 4218 */ or     $v0, $a1, $zero
.L421C:
/* 421C */ lw     $ra, 0x1C($sp)
/* 4220 */ addiu  $sp, $sp, 0x20
/* 4224 */ jr     $ra
/* 4228 */ nop

# Carries out the collected events: effects, warps, fades and others.
glabel animseqRunQueued
/* 422C */ lui    $gp, 0x0
/* 4230 */ ori    $gp, $gp, 0x0
/* 4234 */ nop
/* 4238 */ addiu  $sp, $sp, -0x48
/* 423C */ sw     $s4, 0x34($sp)
/* 4240 */ andi   $s4, $a2, 0xFF
/* 4244 */ sw     $ra, 0x44($sp)
/* 4248 */ sw     $gp, 0x40($sp)
/* 424C */ sw     $s6, 0x3C($sp)
/* 4250 */ sw     $s5, 0x38($sp)
/* 4254 */ sw     $s3, 0x30($sp)
/* 4258 */ sw     $s2, 0x2C($sp)
/* 425C */ sw     $s1, 0x28($sp)
/* 4260 */ sw     $s0, 0x24($sp)
/* 4264 */ sw     $a2, 0x50($sp)
/* 4268 */ lw     $t6, GOT_data($gp)
/* 426C */ lw     $t6, %lo(data_C8)($t6)
/* 4270 */ beqz   $t6, .L42A8
/* 4274 */ nop
/* 4278 */ lb     $t7, 0x63($a0)
/* 427C */ lh     $t8, 0xB4($a1)
/* 4280 */ beq    $t7, $t8, .L42A8
/* 4284 */ nop
/* 4288 */ lw     $t9, GOT_gDLL_hud($gp)
/* 428C */ or     $a0, $zero, $zero
/* 4290 */ lw     $t9, 0x0($t9)
/* 4294 */ lw     $t0, 0x0($t9)
/* 4298 */ lw     $t9, 0x44($t0)  # gDLL_hud[16]
/* 429C */ jalr   $t9
/* 42A0 */ nop
/* 42A4 */ lw     $gp, 0x40($sp)
.L42A8:
/* 42A8 */ lw     $s5, GOT_bss($gp)
/* 42AC */ addiu  $s5, $s5, %lo(bss_88)
/* 42B0 */ lb     $a0, 0x0($s5)
/* 42B4 */ blezl  $a0, .L4674
/* 42B8 */ lw     $ra, 0x44($sp)
/* 42BC */ lw     $s6, GOT_gDLL_subtitles($gp)
/* 42C0 */ lw     $s3, GOT_gDLL_screenfade($gp)
/* 42C4 */ addiu  $t1, $a0, -0x1
.L42C8:
/* 42C8 */ sb     $t1, 0x0($s5)
/* 42CC */ lb     $a0, 0x0($s5)
/* 42D0 */ lw     $t3, GOT_bss($gp)
/* 42D4 */ sll    $t2, $a0, 3
/* 42D8 */ addiu  $t3, $t3, %lo(bss_38)
/* 42DC */ addu   $v0, $t2, $t3
/* 42E0 */ lb     $v1, 0x6($v0)
/* 42E4 */ lh     $s0, 0x4($v0)
/* 42E8 */ lw     $s2, 0x0($v0)
/* 42EC */ addiu  $t4, $v1, -0x3
/* 42F0 */ sltiu  $at, $t4, 0xB
/* 42F4 */ beqz   $at, .L4668
/* 42F8 */ nop
/* 42FC */ lw     $at, GOT_ro($gp)
/* 4300 */ sll    $t4, $t4, 2
/* 4304 */ addu   $at, $at, $t4
/* 4308 */ lw     $t4, %lo(jtbl_1B8)($at)
/* 430C */ addu   $t4, $t4, $gp
/* 4310 */ jr     $t4
/* 4314 */ nop
.L4318:
/* 4318 */ bnez   $s4, .L4668
/* 431C */ nop
/* 4320 */ lw     $t6, GOT_gDLL_partfx($gp)
/* 4324 */ addiu  $t5, $zero, -0x1
/* 4328 */ sw     $t5, 0x10($sp)
/* 432C */ lw     $t6, 0x0($t6)
/* 4330 */ sw     $zero, 0x14($sp)
/* 4334 */ or     $a0, $s2, $zero
/* 4338 */ lw     $t7, 0x0($t6)
/* 433C */ or     $a1, $s0, $zero
/* 4340 */ or     $a2, $zero, $zero
/* 4344 */ lw     $t9, 0x8($t7)  # gDLL_partfx[1]
/* 4348 */ lui    $a3, 0x1
/* 434C */ jalr   $t9
/* 4350 */ nop
/* 4354 */ lw     $gp, 0x40($sp)
/* 4358 */ b      .L4668
/* 435C */ lb     $a0, 0x0($s5)
.L4360:
/* 4360 */ bnez   $s4, .L4668
/* 4364 */ or     $a1, $zero, $zero
/* 4368 */ lw     $t9, GOT_envFxReturnMinusOne($gp)
/* 436C */ addiu  $t8, $zero, -0x1
/* 4370 */ sw     $t8, 0x10($sp)
/* 4374 */ or     $a0, $s2, $zero
/* 4378 */ or     $a2, $zero, $zero
/* 437C */ addiu  $a3, $zero, 0x1
/* 4380 */ sw     $s0, 0x14($sp)
/* 4384 */ jalr   $t9
/* 4388 */ sw     $zero, 0x18($sp)
/* 438C */ lw     $gp, 0x40($sp)
/* 4390 */ b      .L4668
/* 4394 */ lb     $a0, 0x0($s5)
.L4398:
/* 4398 */ bnez   $s4, .L4668
/* 439C */ addiu  $a1, $zero, 0x1
/* 43A0 */ lw     $t9, GOT_dllLoad($gp)
/* 43A4 */ addiu  $a0, $s0, 0x2000
/* 43A8 */ andi   $t0, $a0, 0xFFFF
/* 43AC */ jalr   $t9
/* 43B0 */ or     $a0, $t0, $zero
/* 43B4 */ lw     $gp, 0x40($sp)
/* 43B8 */ beqz   $v0, .L43F4
/* 43BC */ or     $s1, $v0, $zero
/* 43C0 */ addiu  $t1, $zero, -0x1
/* 43C4 */ sw     $t1, 0x10($sp)
/* 43C8 */ sw     $s0, 0x14($sp)
/* 43CC */ sw     $zero, 0x18($sp)
/* 43D0 */ lw     $t2, 0x0($v0)
/* 43D4 */ or     $a0, $s2, $zero
/* 43D8 */ or     $a1, $zero, $zero
/* 43DC */ lw     $t9, 0x4($t2)
/* 43E0 */ or     $a2, $zero, $zero
/* 43E4 */ addiu  $a3, $zero, 0x1
/* 43E8 */ jalr   $t9
/* 43EC */ nop
/* 43F0 */ lw     $gp, 0x40($sp)
.L43F4:
/* 43F4 */ beqz   $s1, .L4410
/* 43F8 */ nop
/* 43FC */ lw     $t9, GOT_dllFree($gp)
/* 4400 */ or     $a0, $s1, $zero
/* 4404 */ jalr   $t9
/* 4408 */ nop
/* 440C */ lw     $gp, 0x40($sp)
.L4410:
/* 4410 */ b      .L4668
/* 4414 */ lb     $a0, 0x0($s5)
.L4418:
/* 4418 */ bnez   $s4, .L4668
/* 441C */ nop
/* 4420 */ andi   $a0, $s0, 0x2F
/* 4424 */ addiu  $t3, $a0, -0x6
/* 4428 */ sltiu  $at, $t3, 0x7
/* 442C */ beqz   $at, .L4560
/* 4430 */ nop
/* 4434 */ lw     $at, GOT_ro($gp)
/* 4438 */ sll    $t3, $t3, 2
/* 443C */ addu   $at, $at, $t3
/* 4440 */ lw     $t3, %lo(jtbl_1E4)($at)
/* 4444 */ addu   $t3, $t3, $gp
/* 4448 */ jr     $t3
/* 444C */ nop
.L4450:
/* 4450 */ lw     $t5, 0x0($s3)
/* 4454 */ andi   $a0, $s0, 0xFC0
/* 4458 */ sra    $t4, $a0, 4
/* 445C */ lw     $t6, 0x0($t5)
/* 4460 */ or     $a0, $t4, $zero
/* 4464 */ addiu  $a1, $zero, 0x3
/* 4468 */ lw     $t9, 0x8($t6)  # gDLL_screenfade[1]
/* 446C */ jalr   $t9
/* 4470 */ nop
/* 4474 */ b      .L4578
/* 4478 */ lw     $gp, 0x40($sp)
.L447C:
/* 447C */ lw     $t8, 0x0($s3)
/* 4480 */ andi   $a0, $s0, 0xFC0
/* 4484 */ sra    $t7, $a0, 4
/* 4488 */ lw     $t0, 0x0($t8)
/* 448C */ or     $a0, $t7, $zero
/* 4490 */ addiu  $a1, $zero, 0x3
/* 4494 */ lw     $t9, 0xC($t0)  # gDLL_screenfade[2]
/* 4498 */ jalr   $t9
/* 449C */ nop
/* 44A0 */ b      .L4578
/* 44A4 */ lw     $gp, 0x40($sp)
.L44A8:
/* 44A8 */ lw     $t2, 0x0($s3)
/* 44AC */ andi   $a0, $s0, 0xFC0
/* 44B0 */ sra    $t1, $a0, 4
/* 44B4 */ lw     $t3, 0x0($t2)
/* 44B8 */ or     $a0, $t1, $zero
/* 44BC */ addiu  $a1, $zero, 0x2
/* 44C0 */ lw     $t9, 0x8($t3)  # gDLL_screenfade[1]
/* 44C4 */ jalr   $t9
/* 44C8 */ nop
/* 44CC */ b      .L4578
/* 44D0 */ lw     $gp, 0x40($sp)
.L44D4:
/* 44D4 */ lw     $t5, 0x0($s3)
/* 44D8 */ andi   $a0, $s0, 0xFC0
/* 44DC */ sra    $t4, $a0, 4
/* 44E0 */ lw     $t6, 0x0($t5)
/* 44E4 */ or     $a0, $t4, $zero
/* 44E8 */ addiu  $a1, $zero, 0x2
/* 44EC */ lw     $t9, 0xC($t6)  # gDLL_screenfade[2]
/* 44F0 */ jalr   $t9
/* 44F4 */ nop
/* 44F8 */ b      .L4578
/* 44FC */ lw     $gp, 0x40($sp)
.L4500:
/* 4500 */ lw     $t8, 0x0($s3)
/* 4504 */ andi   $a0, $s0, 0xFC0
/* 4508 */ sra    $t7, $a0, 4
/* 450C */ lw     $t0, 0x0($t8)
/* 4510 */ or     $a0, $t7, $zero
/* 4514 */ addiu  $a1, $zero, 0x4
/* 4518 */ lw     $t9, 0x8($t0)  # gDLL_screenfade[1]
/* 451C */ jalr   $t9
/* 4520 */ nop
/* 4524 */ b      .L4578
/* 4528 */ lw     $gp, 0x40($sp)
.L452C:
/* 452C */ lw     $t2, 0x0($s3)
/* 4530 */ andi   $a0, $s0, 0xFC0
/* 4534 */ sra    $t1, $a0, 4
/* 4538 */ lw     $t3, 0x0($t2)
/* 453C */ lui    $a2, 0x3E4C
/* 4540 */ ori    $a2, $a2, 0xCCCD
/* 4544 */ lw     $t9, 0x10($t3)  # gDLL_screenfade[3]
/* 4548 */ or     $a0, $t1, $zero
/* 454C */ addiu  $a1, $zero, 0x4
/* 4550 */ jalr   $t9
/* 4554 */ nop
/* 4558 */ b      .L4578
/* 455C */ lw     $gp, 0x40($sp)
.L4560:
/* 4560 */ lw     $t9, GOT_pictureSetEffect($gp)
/* 4564 */ andi   $a1, $s0, 0xFC0
/* 4568 */ sra    $t4, $a1, 4
/* 456C */ jalr   $t9
/* 4570 */ or     $a1, $t4, $zero
/* 4574 */ lw     $gp, 0x40($sp)
.L4578:
/* 4578 */ b      .L4668
/* 457C */ lb     $a0, 0x0($s5)
.L4580:
/* 4580 */ bnez   $s4, .L4668
/* 4584 */ nop
/* 4588 */ lw     $t5, 0x0($s6)
/* 458C */ lw     $t6, 0x0($t5)
/* 4590 */ lw     $t9, 0x14($t6)  # gDLL_subtitles[4]
/* 4594 */ jalr   $t9
/* 4598 */ nop
/* 459C */ lw     $t7, 0x0($s6)
/* 45A0 */ lw     $gp, 0x40($sp)
/* 45A4 */ andi   $a0, $s0, 0xFFFF
/* 45A8 */ lw     $t8, 0x0($t7)
/* 45AC */ lw     $t9, 0x10($t8)  # gDLL_subtitles[3]
/* 45B0 */ jalr   $t9
/* 45B4 */ nop
/* 45B8 */ lw     $gp, 0x40($sp)
/* 45BC */ b      .L4668
/* 45C0 */ lb     $a0, 0x0($s5)
.L45C4:
/* 45C4 */ lw     $t9, GOT_bitTableSet($gp)
/* 45C8 */ or     $a0, $s0, $zero
/* 45CC */ addiu  $a1, $zero, 0x1
/* 45D0 */ jalr   $t9
/* 45D4 */ nop
/* 45D8 */ lw     $gp, 0x40($sp)
/* 45DC */ b      .L4668
/* 45E0 */ lb     $a0, 0x0($s5)
.L45E4:
/* 45E4 */ lw     $t9, GOT_bitTableSet($gp)
/* 45E8 */ or     $a0, $s0, $zero
/* 45EC */ or     $a1, $zero, $zero
/* 45F0 */ jalr   $t9
/* 45F4 */ nop
/* 45F8 */ lw     $gp, 0x40($sp)
/* 45FC */ b      .L4668
/* 4600 */ lb     $a0, 0x0($s5)
.L4604:
/* 4604 */ bnez   $s4, .L4668
/* 4608 */ nop
/* 460C */ lw     $t2, GOT_gDLL_hud($gp)
/* 4610 */ lw     $t1, GOT_data($gp)
/* 4614 */ sll    $t0, $s0, 2
/* 4618 */ lw     $t2, 0x0($t2)
/* 461C */ addiu  $t1, $t1, %lo(data_34)
/* 4620 */ addu   $s1, $t0, $t1
/* 4624 */ lw     $t3, 0x0($t2)
/* 4628 */ lw     $a0, 0x0($s1)
/* 462C */ lw     $t9, 0x44($t3)  # gDLL_hud[16]
/* 4630 */ jalr   $t9
/* 4634 */ nop
/* 4638 */ lw     $t4, 0x0($s1)
/* 463C */ addiu  $at, $zero, -0x1
/* 4640 */ lw     $gp, 0x40($sp)
/* 4644 */ beq    $t4, $at, .L465C
/* 4648 */ nop
/* 464C */ lw     $at, GOT_data($gp)
/* 4650 */ addiu  $t5, $zero, 0x1
/* 4654 */ b      .L4664
/* 4658 */ sw     $t5, %lo(data_C8)($at)
.L465C:
/* 465C */ lw     $at, GOT_data($gp)
/* 4660 */ sw     $zero, %lo(data_C8)($at)
.L4664:
/* 4664 */ lb     $a0, 0x0($s5)
.L4668:
/* 4668 */ bgtzl  $a0, .L42C8
/* 466C */ addiu  $t1, $a0, -0x1
/* 4670 */ lw     $ra, 0x44($sp)
.L4674:
/* 4674 */ lw     $s0, 0x24($sp)
/* 4678 */ lw     $s1, 0x28($sp)
/* 467C */ lw     $s2, 0x2C($sp)
/* 4680 */ lw     $s3, 0x30($sp)
/* 4684 */ lw     $s4, 0x34($sp)
/* 4688 */ lw     $s5, 0x38($sp)
/* 468C */ lw     $s6, 0x3C($sp)
/* 4690 */ jr     $ra
/* 4694 */ addiu  $sp, $sp, 0x48

# Calls the object's own sequence function and advances its animation.
glabel animseqAnimateObject
/* 4698 */ lui    $gp, 0x0
/* 469C */ ori    $gp, $gp, 0x0
/* 46A0 */ nop
/* 46A4 */ addiu  $sp, $sp, -0x30
/* 46A8 */ sw     $s0, 0x24($sp)
/* 46AC */ sw     $a3, 0x3C($sp)
/* 46B0 */ sll    $t6, $a3, 24
/* 46B4 */ sra    $a3, $t6, 24
/* 46B8 */ or     $s0, $a2, $zero
/* 46BC */ sw     $ra, 0x2C($sp)
/* 46C0 */ sw     $gp, 0x28($sp)
/* 46C4 */ lw     $t0, 0x4C($a1)
/* 46C8 */ lw     $v1, 0xBC($a0)
/* 46CC */ lwc1   $f4, 0xC($a0)
/* 46D0 */ lwc1   $f6, 0x10($a0)
/* 46D4 */ lwc1   $f8, 0x14($a0)
/* 46D8 */ lwc1   $f10, 0x18($a0)
/* 46DC */ lwc1   $f16, 0x1C($a0)
/* 46E0 */ lwc1   $f18, 0x20($a0)
/* 46E4 */ swc1   $f4, 0x80($a0)
/* 46E8 */ swc1   $f6, 0x84($a0)
/* 46EC */ swc1   $f8, 0x88($a0)
/* 46F0 */ swc1   $f10, 0x8C($a0)
/* 46F4 */ swc1   $f16, 0x90($a0)
/* 46F8 */ beqz   $v1, .L4768
/* 46FC */ swc1   $f18, 0x94($a0)
/* 4700 */ or     $a2, $s0, $zero
/* 4704 */ sw     $a0, 0x30($sp)
/* 4708 */ jalr   $v1
/* 470C */ or     $t9, $v1, $zero
/* 4710 */ addiu  $at, $zero, 0x4
/* 4714 */ lw     $gp, 0x28($sp)
/* 4718 */ bne    $v0, $at, .L4730
/* 471C */ lw     $a0, 0x30($sp)
/* 4720 */ lw     $at, GOT_bss($gp)
/* 4724 */ addiu  $v0, $zero, 0x1
/* 4728 */ b      .L475C
/* 472C */ sb     $v0, %lo(bss_A4)($at)
.L4730:
/* 4730 */ beql   $v0, $zero, .L4760
/* 4734 */ sb     $zero, 0x98($s0)
/* 4738 */ lw     $t9, GOT_bss($gp)
/* 473C */ lb     $t8, 0x63($s0)
/* 4740 */ addiu  $t9, $t9, %lo(bss_D8)
/* 4744 */ addu   $v1, $t8, $t9
/* 4748 */ lb     $t1, 0x0($v1)
/* 474C */ slti   $at, $t1, 0x2
/* 4750 */ beql   $at, $zero, .L4760
/* 4754 */ sb     $zero, 0x98($s0)
/* 4758 */ sb     $v0, 0x0($v1)
.L475C:
/* 475C */ sb     $zero, 0x98($s0)
.L4760:
/* 4760 */ b      .L48B8
/* 4764 */ sb     $zero, 0x8D($s0)
.L4768:
/* 4768 */ lb     $t2, 0x87($s0)
/* 476C */ beql   $t2, $zero, .L4780
/* 4770 */ lb     $v0, 0x62($s0)
/* 4774 */ b      .L4910
/* 4778 */ sb     $zero, 0x62($s0)
/* 477C */ lb     $v0, 0x62($s0)
.L4780:
/* 4780 */ addiu  $a2, $zero, 0x6
/* 4784 */ addiu  $a3, $zero, 0x1E
/* 4788 */ slti   $at, $v0, 0x4
/* 478C */ bnez   $at, .L47F0
/* 4790 */ addiu  $t3, $zero, 0x50
/* 4794 */ lw     $t9, GOT_animseqTurnToPlayer($gp)
/* 4798 */ addiu  $t4, $zero, -0x1
/* 479C */ addiu  $t5, $zero, -0x1
/* 47A0 */ sw     $t5, 0x18($sp)
/* 47A4 */ sw     $t4, 0x14($sp)
/* 47A8 */ or     $a1, $s0, $zero
/* 47AC */ sw     $t3, 0x10($sp)
/* 47B0 */ jalr   $t9
/* 47B4 */ sw     $a0, 0x30($sp)
/* 47B8 */ lw     $gp, 0x28($sp)
/* 47BC */ beqz   $v0, .L48B8
/* 47C0 */ lw     $a0, 0x30($sp)
/* 47C4 */ lw     $t7, GOT_bss($gp)
/* 47C8 */ lb     $t6, 0x63($s0)
/* 47CC */ addiu  $v0, $zero, 0x1
/* 47D0 */ addiu  $t7, $t7, %lo(bss_D8)
/* 47D4 */ addu   $v1, $t6, $t7
/* 47D8 */ lb     $t8, 0x0($v1)
/* 47DC */ slti   $at, $t8, 0x2
/* 47E0 */ beql   $at, $zero, .L48BC
/* 47E4 */ lbu    $t4, 0xAF($a0)
/* 47E8 */ b      .L48B8
/* 47EC */ sb     $v0, 0x0($v1)
.L47F0:
/* 47F0 */ beqz   $v0, .L48B8
/* 47F4 */ addiu  $v1, $zero, 0x2
/* 47F8 */ beq    $v1, $v0, .L4840
/* 47FC */ lui    $at, 0x3F80
/* 4800 */ mtc1   $at, $f4
/* 4804 */ nop
/* 4808 */ swc1   $f4, 0x58($s0)
/* 480C */ lwc1   $f8, 0xC($a1)
/* 4810 */ lwc1   $f6, 0xC($a0)
/* 4814 */ sub.s  $f10, $f6, $f8
/* 4818 */ swc1   $f10, 0x4C($s0)
/* 481C */ lwc1   $f18, 0x10($a1)
/* 4820 */ lwc1   $f16, 0x10($a0)
/* 4824 */ sub.s  $f4, $f16, $f18
/* 4828 */ swc1   $f4, 0x50($s0)
/* 482C */ lwc1   $f8, 0x14($a1)
/* 4830 */ lwc1   $f6, 0x14($a0)
/* 4834 */ sb     $v1, 0x62($s0)
/* 4838 */ sub.s  $f10, $f6, $f8
/* 483C */ swc1   $f10, 0x54($s0)
.L4840:
/* 4840 */ lb     $t9, 0x20($t0)
/* 4844 */ addiu  $v0, $zero, 0x1
/* 4848 */ bne    $v0, $t9, .L4880
/* 484C */ nop
/* 4850 */ lw     $at, GOT_ro($gp)
/* 4854 */ lw     $t2, GOT_bss($gp)
/* 4858 */ lb     $t1, 0x63($s0)
/* 485C */ lwc1   $f16, %lo(ro_200)($at)
/* 4860 */ addiu  $t2, $t2, %lo(bss_D8)
/* 4864 */ addu   $v1, $t1, $t2
/* 4868 */ swc1   $f16, 0x24($s0)
/* 486C */ lb     $t3, 0x0($v1)
/* 4870 */ slti   $at, $t3, 0x2
/* 4874 */ beqz   $at, .L4880
/* 4878 */ nop
/* 487C */ sb     $v0, 0x0($v1)
.L4880:
/* 4880 */ lw     $at, GOT_D_8008C958($gp)
/* 4884 */ lwc1   $f18, 0x24($s0)
/* 4888 */ lwc1   $f8, 0x58($s0)
/* 488C */ lwc1   $f4, 0x0($at)
/* 4890 */ mtc1   $zero, $f16
/* 4894 */ mul.s  $f6, $f18, $f4
/* 4898 */ sub.s  $f10, $f8, $f6
/* 489C */ swc1   $f10, 0x58($s0)
/* 48A0 */ lwc1   $f18, 0x58($s0)
/* 48A4 */ c.le.s $f18, $f16
/* 48A8 */ nop
/* 48AC */ bc1fl  .L48BC
/* 48B0 */ lbu    $t4, 0xAF($a0)
/* 48B4 */ sb     $zero, 0x62($s0)
.L48B8:
/* 48B8 */ lbu    $t4, 0xAF($a0)
.L48BC:
/* 48BC */ addiu  $a1, $a0, 0x18
/* 48C0 */ addiu  $a2, $a0, 0x1C
/* 48C4 */ andi   $t5, $t4, 0xFFF8
/* 48C8 */ sb     $t5, 0xAF($a0)
/* 48CC */ lw     $t9, GOT_objGetWorldPosition($gp)
/* 48D0 */ sw     $a0, 0x30($sp)
/* 48D4 */ addiu  $a3, $a0, 0x20
/* 48D8 */ jalr   $t9
/* 48DC */ nop
/* 48E0 */ lw     $a0, 0x30($sp)
/* 48E4 */ lw     $gp, 0x28($sp)
/* 48E8 */ lw     $v0, 0x54($a0)
/* 48EC */ beql   $v0, $zero, .L4904
/* 48F0 */ lw     $v0, 0x58($a0)
/* 48F4 */ sw     $zero, 0x48($v0)
/* 48F8 */ lw     $t6, 0x54($a0)
/* 48FC */ sb     $zero, 0x62($t6)
/* 4900 */ lw     $v0, 0x58($a0)
.L4904:
/* 4904 */ beql   $v0, $zero, .L4914
/* 4908 */ lw     $ra, 0x2C($sp)
/* 490C */ sb     $zero, 0x10F($v0)
.L4910:
/* 4910 */ lw     $ra, 0x2C($sp)
.L4914:
/* 4914 */ lw     $s0, 0x24($sp)
/* 4918 */ addiu  $sp, $sp, 0x30
/* 491C */ jr     $ra
/* 4920 */ nop

# Object that an actor controls, and its current model.
glabel animseqGetActor
/* 4924 */ lw     $v0, 0xB8($a0)
/* 4928 */ lw     $v1, 0x0($v0)
/* 492C */ bnel   $v1, $zero, .L493C
/* 4930 */ lb     $t7, 0xAD($v1)
/* 4934 */ or     $v1, $a0, $zero
/* 4938 */ lb     $t7, 0xAD($v1)
.L493C:
/* 493C */ lw     $t6, 0x7C($v1)
/* 4940 */ sll    $t8, $t7, 2
/* 4944 */ addu   $t9, $t6, $t8
/* 4948 */ lw     $t0, 0x0($t9)
/* 494C */ sw     $t0, 0x0($a2)
/* 4950 */ sw     $v1, 0x0($a1)
/* 4954 */ jr     $ra
/* 4958 */ nop

# Frame of the first event that checks a condition that is met.
glabel animseqFindCondition
/* 495C */ lui    $gp, 0x0
/* 4960 */ ori    $gp, $gp, 0x0
/* 4964 */ nop
/* 4968 */ addiu  $sp, $sp, -0x38
/* 496C */ sw     $s6, 0x2C($sp)
/* 4970 */ sw     $s2, 0x1C($sp)
/* 4974 */ or     $s2, $a0, $zero
/* 4978 */ or     $s6, $a1, $zero
/* 497C */ sw     $ra, 0x34($sp)
/* 4980 */ sw     $gp, 0x30($sp)
/* 4984 */ sw     $s5, 0x28($sp)
/* 4988 */ sw     $s4, 0x24($sp)
/* 498C */ sw     $s3, 0x20($sp)
/* 4990 */ sw     $s1, 0x18($sp)
/* 4994 */ sw     $s0, 0x14($sp)
/* 4998 */ lh     $v1, 0x6E($s2)
/* 499C */ addiu  $s3, $zero, -0x1
/* 49A0 */ or     $s1, $zero, $zero
/* 49A4 */ blez   $v1, .L4A50
/* 49A8 */ addiu  $s5, $zero, 0x4
/* 49AC */ addiu  $s4, $zero, 0xB
.L49B0:
/* 49B0 */ lw     $t6, 0xA0($s2)
/* 49B4 */ sll    $t7, $s1, 2
/* 49B8 */ addu   $s0, $t6, $t7
/* 49BC */ lb     $v0, 0x0($s0)
/* 49C0 */ bnez   $v0, .L49D0
/* 49C4 */ nop
/* 49C8 */ b      .L4A3C
/* 49CC */ lh     $s3, 0x2($s0)
.L49D0:
/* 49D0 */ bnel   $s4, $v0, .L4A40
/* 49D4 */ lbu    $t2, 0x1($s0)
/* 49D8 */ lh     $t8, 0x2($s0)
/* 49DC */ blezl  $t8, .L4A40
/* 49E0 */ lbu    $t2, 0x1($s0)
/* 49E4 */ lw     $v0, 0x4($s0)
/* 49E8 */ or     $a1, $s2, $zero
/* 49EC */ andi   $t9, $v0, 0x3F
/* 49F0 */ bne    $s5, $t9, .L4A30
/* 49F4 */ sra    $a0, $v0, 6
/* 49F8 */ lw     $t9, GOT_text($gp)
/* 49FC */ andi   $t0, $a0, 0x3FF
/* 4A00 */ or     $a0, $t0, $zero
/* 4A04 */ addiu  $t9, $t9, %lo(animseqCheckCondition)
/* 4A08 */ jalr   $t9
/* 4A0C */ lw     $a2, 0x4C($s6)
/* 4A10 */ beqz   $v0, .L4A30
/* 4A14 */ lw     $gp, 0x30($sp)
/* 4A18 */ addiu  $s3, $s3, -0xA
/* 4A1C */ bgez   $s3, .L4A28
/* 4A20 */ nop
/* 4A24 */ or     $s3, $zero, $zero
.L4A28:
/* 4A28 */ b      .L4A54
/* 4A2C */ or     $v0, $s3, $zero
.L4A30:
/* 4A30 */ lh     $t1, 0x2($s0)
/* 4A34 */ lh     $v1, 0x6E($s2)
/* 4A38 */ addu   $s1, $s1, $t1
.L4A3C:
/* 4A3C */ lbu    $t2, 0x1($s0)
.L4A40:
/* 4A40 */ addiu  $s1, $s1, 0x1
/* 4A44 */ slt    $at, $s1, $v1
/* 4A48 */ bnez   $at, .L49B0
/* 4A4C */ addu   $s3, $s3, $t2
.L4A50:
/* 4A50 */ addiu  $v0, $zero, -0x1
.L4A54:
/* 4A54 */ lw     $ra, 0x34($sp)
/* 4A58 */ lw     $s0, 0x14($sp)
/* 4A5C */ lw     $s1, 0x18($sp)
/* 4A60 */ lw     $s2, 0x1C($sp)
/* 4A64 */ lw     $s3, 0x20($sp)
/* 4A68 */ lw     $s4, 0x24($sp)
/* 4A6C */ lw     $s5, 0x28($sp)
/* 4A70 */ lw     $s6, 0x2C($sp)
/* 4A74 */ jr     $ra
/* 4A78 */ addiu  $sp, $sp, 0x38

# Frame of the event with a given label number.
glabel animseqFindLabel
/* 4A7C */ addiu  $sp, $sp, -0x8
/* 4A80 */ sw     $s0, 0x4($sp)
/* 4A84 */ or     $s0, $a1, $zero
/* 4A88 */ lh     $a2, 0x6E($a0)
/* 4A8C */ or     $v1, $zero, $zero
/* 4A90 */ or     $v0, $zero, $zero
/* 4A94 */ blez   $a2, .L4B10
/* 4A98 */ addiu  $t2, $zero, 0x9
/* 4A9C */ lw     $a1, 0xA0($a0)
/* 4AA0 */ addiu  $t1, $zero, 0xB
.L4AA4:
/* 4AA4 */ sll    $t6, $v0, 2
/* 4AA8 */ addu   $a0, $a1, $t6
/* 4AAC */ lb     $a3, 0x0($a0)
/* 4AB0 */ bnez   $a3, .L4AC0
/* 4AB4 */ nop
/* 4AB8 */ b      .L4AFC
/* 4ABC */ lh     $v1, 0x2($a0)
.L4AC0:
/* 4AC0 */ bnel   $t1, $a3, .L4B00
/* 4AC4 */ lbu    $t3, 0x1($a0)
/* 4AC8 */ lh     $a3, 0x2($a0)
/* 4ACC */ blezl  $a3, .L4B00
/* 4AD0 */ lbu    $t3, 0x1($a0)
/* 4AD4 */ lw     $t0, 0x4($a0)
/* 4AD8 */ addu   $v0, $v0, $a3
/* 4ADC */ andi   $t7, $t0, 0x3F
/* 4AE0 */ bne    $t2, $t7, .L4AFC
/* 4AE4 */ sra    $t8, $t0, 16
/* 4AE8 */ andi   $t9, $t8, 0xFFFF
/* 4AEC */ bne    $s0, $t9, .L4AFC
/* 4AF0 */ nop
/* 4AF4 */ b      .L4B14
/* 4AF8 */ or     $v0, $v1, $zero
.L4AFC:
/* 4AFC */ lbu    $t3, 0x1($a0)
.L4B00:
/* 4B00 */ addiu  $v0, $v0, 0x1
/* 4B04 */ slt    $at, $v0, $a2
/* 4B08 */ bnez   $at, .L4AA4
/* 4B0C */ addu   $v1, $v1, $t3
.L4B10:
/* 4B10 */ addiu  $v0, $zero, -0x1
.L4B14:
/* 4B14 */ lw     $s0, 0x4($sp)
/* 4B18 */ jr     $ra
/* 4B1C */ addiu  $sp, $sp, 0x8

# Moves the actor to the ground below.
glabel animseqSnapToGround
/* 4B20 */ lui    $gp, 0x0
/* 4B24 */ ori    $gp, $gp, 0x0
/* 4B28 */ nop
/* 4B2C */ addiu  $sp, $sp, -0x38
/* 4B30 */ sw     $ra, 0x2C($sp)
/* 4B34 */ sw     $gp, 0x28($sp)
/* 4B38 */ sw     $a1, 0x3C($sp)
/* 4B3C */ lwc1   $f4, 0x20($a0)
/* 4B40 */ lw     $t7, 0x3C($sp)
/* 4B44 */ lw     $a1, 0x30($a0)
/* 4B48 */ lw     $a2, 0x18($a0)
/* 4B4C */ lw     $a3, 0x1C($a0)
/* 4B50 */ lw     $t9, GOT_text($gp)
/* 4B54 */ addiu  $t6, $sp, 0x34
/* 4B58 */ sw     $t6, 0x14($sp)
/* 4B5C */ swc1   $f4, 0x10($sp)
/* 4B60 */ lwc1   $f6, 0xC($t7)
/* 4B64 */ addiu  $t9, $t9, %lo(animseqFindGround)
/* 4B68 */ sw     $a0, 0x38($sp)
/* 4B6C */ jalr   $t9
/* 4B70 */ swc1   $f6, 0x18($sp)
/* 4B74 */ lw     $gp, 0x28($sp)
/* 4B78 */ beqz   $v0, .L4B9C
/* 4B7C */ lw     $a0, 0x38($sp)
/* 4B80 */ lw     $t8, 0x3C($sp)
/* 4B84 */ lwc1   $f8, 0x34($sp)
/* 4B88 */ lwc1   $f18, 0x10($a0)
/* 4B8C */ lwc1   $f10, 0xC($t8)
/* 4B90 */ sub.s  $f16, $f8, $f10
/* 4B94 */ add.s  $f4, $f18, $f16
/* 4B98 */ swc1   $f4, 0x10($a0)
.L4B9C:
/* 4B9C */ lw     $ra, 0x2C($sp)
/* 4BA0 */ addiu  $sp, $sp, 0x38
/* 4BA4 */ jr     $ra
/* 4BA8 */ nop

# Height of the best ground near a point.
glabel animseqFindGround
/* 4BAC */ lui    $gp, 0x0
/* 4BB0 */ ori    $gp, $gp, 0x0
/* 4BB4 */ nop
/* 4BB8 */ addiu  $sp, $sp, -0x68
/* 4BBC */ sdc1   $f20, 0x20($sp)
/* 4BC0 */ sw     $s0, 0x2C($sp)
/* 4BC4 */ mtc1   $a3, $f20
/* 4BC8 */ mtc1   $a2, $f12
/* 4BCC */ or     $s0, $a1, $zero
/* 4BD0 */ sw     $ra, 0x34($sp)
/* 4BD4 */ sw     $gp, 0x30($sp)
/* 4BD8 */ lw     $t9, GOT_hitTrackGetHeights($gp)
/* 4BDC */ lw     $a2, 0x1C($a0)
/* 4BE0 */ mfc1   $a1, $f12
/* 4BE4 */ addiu  $t6, $sp, 0x5C
/* 4BE8 */ addiu  $t7, $zero, 0x1
/* 4BEC */ sw     $t7, 0x18($sp)
/* 4BF0 */ sw     $t6, 0x10($sp)
/* 4BF4 */ sw     $a0, 0x68($sp)
/* 4BF8 */ sw     $zero, 0x14($sp)
/* 4BFC */ jalr   $t9
/* 4C00 */ lw     $a3, 0x78($sp)
/* 4C04 */ lw     $gp, 0x30($sp)
/* 4C08 */ lw     $t2, 0x68($sp)
/* 4C0C */ beqz   $v0, .L4DC8
/* 4C10 */ or     $t0, $v0, $zero
/* 4C14 */ lui    $at, 0x447A
/* 4C18 */ mtc1   $at, $f16
/* 4C1C */ or     $a2, $zero, $zero
/* 4C20 */ or     $a0, $zero, $zero
/* 4C24 */ blez   $v0, .L4D94
/* 4C28 */ mov.s  $f14, $f16
/* 4C2C */ andi   $v1, $v0, 0x1
/* 4C30 */ beqz   $v1, .L4CAC
/* 4C34 */ lw     $t8, 0x5C($sp)
/* 4C38 */ lw     $v1, 0x0($t8)
/* 4C3C */ addiu  $a0, $zero, 0x1
/* 4C40 */ lw     $t9, 0x10($v1)
/* 4C44 */ bne    $s0, $t9, .L4CA4
/* 4C48 */ nop
/* 4C4C */ lb     $t3, 0x14($v1)
/* 4C50 */ addiu  $a3, $zero, 0xE
/* 4C54 */ beq    $a3, $t3, .L4CA4
/* 4C58 */ nop
/* 4C5C */ mtc1   $zero, $f12
/* 4C60 */ lwc1   $f4, 0x8($v1)
/* 4C64 */ c.lt.s $f12, $f4
/* 4C68 */ nop
/* 4C6C */ bc1f   .L4CA4
/* 4C70 */ nop
/* 4C74 */ lwc1   $f6, 0x0($v1)
/* 4C78 */ sub.s  $f2, $f20, $f6
/* 4C7C */ c.lt.s $f2, $f12
/* 4C80 */ mov.s  $f0, $f2
/* 4C84 */ bc1fl  .L4C94
/* 4C88 */ c.lt.s $f0, $f16
/* 4C8C */ neg.s  $f0, $f2
/* 4C90 */ c.lt.s $f0, $f16
.L4C94:
/* 4C94 */ nop
/* 4C98 */ bc1f   .L4CA4
/* 4C9C */ nop
/* 4CA0 */ mov.s  $f14, $f0
.L4CA4:
/* 4CA4 */ beql   $a0, $v0, .L4D98
/* 4CA8 */ lw     $t3, 0x5C($sp)
.L4CAC:
/* 4CAC */ lw     $t4, 0x5C($sp)
/* 4CB0 */ sll    $t5, $a0, 2
/* 4CB4 */ mtc1   $zero, $f12
/* 4CB8 */ addiu  $a3, $zero, 0xE
/* 4CBC */ addu   $a1, $t4, $t5
.L4CC0:
/* 4CC0 */ lw     $v1, 0x0($a1)
/* 4CC4 */ lw     $t6, 0x10($v1)
/* 4CC8 */ bnel   $s0, $t6, .L4D28
/* 4CCC */ lw     $v1, 0x4($a1)
/* 4CD0 */ lb     $t7, 0x14($v1)
/* 4CD4 */ beql   $a3, $t7, .L4D28
/* 4CD8 */ lw     $v1, 0x4($a1)
/* 4CDC */ lwc1   $f8, 0x8($v1)
/* 4CE0 */ c.lt.s $f12, $f8
/* 4CE4 */ nop
/* 4CE8 */ bc1fl  .L4D28
/* 4CEC */ lw     $v1, 0x4($a1)
/* 4CF0 */ lwc1   $f10, 0x0($v1)
/* 4CF4 */ sub.s  $f2, $f20, $f10
/* 4CF8 */ c.lt.s $f2, $f12
/* 4CFC */ mov.s  $f0, $f2
/* 4D00 */ bc1fl  .L4D10
/* 4D04 */ c.lt.s $f0, $f14
/* 4D08 */ neg.s  $f0, $f2
/* 4D0C */ c.lt.s $f0, $f14
.L4D10:
/* 4D10 */ nop
/* 4D14 */ bc1fl  .L4D28
/* 4D18 */ lw     $v1, 0x4($a1)
/* 4D1C */ or     $a2, $a0, $zero
/* 4D20 */ mov.s  $f14, $f0
/* 4D24 */ lw     $v1, 0x4($a1)
.L4D28:
/* 4D28 */ lw     $t8, 0x10($v1)
/* 4D2C */ bnel   $s0, $t8, .L4D8C
/* 4D30 */ addiu  $a0, $a0, 0x2
/* 4D34 */ lb     $t9, 0x14($v1)
/* 4D38 */ beql   $a3, $t9, .L4D8C
/* 4D3C */ addiu  $a0, $a0, 0x2
/* 4D40 */ lwc1   $f4, 0x8($v1)
/* 4D44 */ c.lt.s $f12, $f4
/* 4D48 */ nop
/* 4D4C */ bc1fl  .L4D8C
/* 4D50 */ addiu  $a0, $a0, 0x2
/* 4D54 */ lwc1   $f6, 0x0($v1)
/* 4D58 */ sub.s  $f0, $f20, $f6
/* 4D5C */ c.lt.s $f0, $f12
/* 4D60 */ nop
/* 4D64 */ bc1fl  .L4D74
/* 4D68 */ c.lt.s $f0, $f14
/* 4D6C */ neg.s  $f0, $f0
/* 4D70 */ c.lt.s $f0, $f14
.L4D74:
/* 4D74 */ nop
/* 4D78 */ bc1fl  .L4D8C
/* 4D7C */ addiu  $a0, $a0, 0x2
/* 4D80 */ addiu  $a2, $a0, 0x1
/* 4D84 */ mov.s  $f14, $f0
/* 4D88 */ addiu  $a0, $a0, 0x2
.L4D8C:
/* 4D8C */ bne    $a0, $t0, .L4CC0
/* 4D90 */ addiu  $a1, $a1, 0x8
.L4D94:
/* 4D94 */ lw     $t3, 0x5C($sp)
.L4D98:
/* 4D98 */ sll    $t4, $a2, 2
/* 4D9C */ lw     $t1, 0x7C($sp)
/* 4DA0 */ addu   $t5, $t3, $t4
/* 4DA4 */ lw     $t6, 0x0($t5)
/* 4DA8 */ lwc1   $f8, 0x0($t6)
/* 4DAC */ beqz   $s0, .L4DC8
/* 4DB0 */ swc1   $f8, 0x0($t1)
/* 4DB4 */ lw     $t7, 0x30($t2)
/* 4DB8 */ lwc1   $f10, 0x0($t1)
/* 4DBC */ lwc1   $f4, 0x10($t7)
/* 4DC0 */ sub.s  $f6, $f10, $f4
/* 4DC4 */ swc1   $f6, 0x0($t1)
.L4DC8:
/* 4DC8 */ lui    $at, 0x447A
/* 4DCC */ mtc1   $at, $f16
/* 4DD0 */ mtc1   $zero, $f12
/* 4DD4 */ addiu  $a3, $zero, 0xE
/* 4DD8 */ beqz   $v0, .L4FAC
/* 4DDC */ lw     $t1, 0x7C($sp)
/* 4DE0 */ lwc1   $f8, 0x0($t1)
/* 4DE4 */ lwc1   $f10, 0x80($sp)
/* 4DE8 */ mov.s  $f14, $f16
/* 4DEC */ or     $a2, $zero, $zero
/* 4DF0 */ sub.s  $f4, $f8, $f10
/* 4DF4 */ or     $a0, $zero, $zero
/* 4DF8 */ andi   $a1, $v0, 0x1
/* 4DFC */ blez   $v0, .L4F74
/* 4E00 */ add.s  $f20, $f20, $f4
/* 4E04 */ beqz   $a1, .L4E84
/* 4E08 */ lw     $t8, 0x5C($sp)
/* 4E0C */ lw     $v1, 0x0($t8)
/* 4E10 */ addiu  $a0, $zero, 0x1
/* 4E14 */ lw     $t9, 0x10($v1)
/* 4E18 */ bne    $s0, $t9, .L4E7C
/* 4E1C */ nop
/* 4E20 */ lb     $t3, 0x14($v1)
/* 4E24 */ beq    $a3, $t3, .L4E7C
/* 4E28 */ nop
/* 4E2C */ lwc1   $f6, 0x8($v1)
/* 4E30 */ lui    $at, 0x40A0
/* 4E34 */ c.lt.s $f12, $f6
/* 4E38 */ nop
/* 4E3C */ bc1f   .L4E7C
/* 4E40 */ nop
/* 4E44 */ mtc1   $at, $f18
/* 4E48 */ lwc1   $f10, 0x0($v1)
/* 4E4C */ add.s  $f8, $f20, $f18
/* 4E50 */ sub.s  $f2, $f8, $f10
/* 4E54 */ c.lt.s $f2, $f12
/* 4E58 */ mov.s  $f0, $f2
/* 4E5C */ bc1fl  .L4E6C
/* 4E60 */ c.lt.s $f0, $f16
/* 4E64 */ neg.s  $f0, $f2
/* 4E68 */ c.lt.s $f0, $f16
.L4E6C:
/* 4E6C */ nop
/* 4E70 */ bc1f   .L4E7C
/* 4E74 */ nop
/* 4E78 */ mov.s  $f14, $f0
.L4E7C:
/* 4E7C */ beql   $a0, $v0, .L4F78
/* 4E80 */ lw     $t3, 0x5C($sp)
.L4E84:
/* 4E84 */ lw     $t4, 0x5C($sp)
/* 4E88 */ lui    $at, 0x40A0
/* 4E8C */ sll    $t5, $a0, 2
/* 4E90 */ mtc1   $at, $f18
/* 4E94 */ addu   $a1, $t4, $t5
.L4E98:
/* 4E98 */ lw     $v1, 0x0($a1)
/* 4E9C */ lw     $t6, 0x10($v1)
/* 4EA0 */ bnel   $s0, $t6, .L4F04
/* 4EA4 */ lw     $v1, 0x4($a1)
/* 4EA8 */ lb     $t7, 0x14($v1)
/* 4EAC */ beql   $a3, $t7, .L4F04
/* 4EB0 */ lw     $v1, 0x4($a1)
/* 4EB4 */ lwc1   $f4, 0x8($v1)
/* 4EB8 */ c.lt.s $f12, $f4
/* 4EBC */ nop
/* 4EC0 */ bc1fl  .L4F04
/* 4EC4 */ lw     $v1, 0x4($a1)
/* 4EC8 */ add.s  $f6, $f20, $f18
/* 4ECC */ lwc1   $f8, 0x0($v1)
/* 4ED0 */ sub.s  $f2, $f6, $f8
/* 4ED4 */ c.lt.s $f2, $f12
/* 4ED8 */ mov.s  $f0, $f2
/* 4EDC */ bc1fl  .L4EEC
/* 4EE0 */ c.lt.s $f0, $f14
/* 4EE4 */ neg.s  $f0, $f2
/* 4EE8 */ c.lt.s $f0, $f14
.L4EEC:
/* 4EEC */ nop
/* 4EF0 */ bc1fl  .L4F04
/* 4EF4 */ lw     $v1, 0x4($a1)
/* 4EF8 */ or     $a2, $a0, $zero
/* 4EFC */ mov.s  $f14, $f0
/* 4F00 */ lw     $v1, 0x4($a1)
.L4F04:
/* 4F04 */ lw     $t8, 0x10($v1)
/* 4F08 */ bnel   $s0, $t8, .L4F6C
/* 4F0C */ addiu  $a0, $a0, 0x2
/* 4F10 */ lb     $t9, 0x14($v1)
/* 4F14 */ beql   $a3, $t9, .L4F6C
/* 4F18 */ addiu  $a0, $a0, 0x2
/* 4F1C */ lwc1   $f10, 0x8($v1)
/* 4F20 */ c.lt.s $f12, $f10
/* 4F24 */ nop
/* 4F28 */ bc1fl  .L4F6C
/* 4F2C */ addiu  $a0, $a0, 0x2
/* 4F30 */ add.s  $f4, $f20, $f18
/* 4F34 */ lwc1   $f6, 0x0($v1)
/* 4F38 */ sub.s  $f0, $f4, $f6
/* 4F3C */ c.lt.s $f0, $f12
/* 4F40 */ nop
/* 4F44 */ bc1fl  .L4F54
/* 4F48 */ c.lt.s $f0, $f14
/* 4F4C */ neg.s  $f0, $f0
/* 4F50 */ c.lt.s $f0, $f14
.L4F54:
/* 4F54 */ nop
/* 4F58 */ bc1fl  .L4F6C
/* 4F5C */ addiu  $a0, $a0, 0x2
/* 4F60 */ addiu  $a2, $a0, 0x1
/* 4F64 */ mov.s  $f14, $f0
/* 4F68 */ addiu  $a0, $a0, 0x2
.L4F6C:
/* 4F6C */ bne    $a0, $t0, .L4E98
/* 4F70 */ addiu  $a1, $a1, 0x8
.L4F74:
/* 4F74 */ lw     $t3, 0x5C($sp)
.L4F78:
/* 4F78 */ sll    $t4, $a2, 2
/* 4F7C */ addu   $t5, $t3, $t4
/* 4F80 */ lw     $t6, 0x0($t5)
/* 4F84 */ lwc1   $f8, 0x0($t6)
/* 4F88 */ beqz   $s0, .L4FA4
/* 4F8C */ swc1   $f8, 0x0($t1)
/* 4F90 */ lw     $t7, 0x30($t2)
/* 4F94 */ lwc1   $f10, 0x0($t1)
/* 4F98 */ lwc1   $f4, 0x10($t7)
/* 4F9C */ sub.s  $f6, $f10, $f4
/* 4FA0 */ swc1   $f6, 0x0($t1)
.L4FA4:
/* 4FA4 */ b      .L4FB0
/* 4FA8 */ addiu  $v0, $zero, 0x1
.L4FAC:
/* 4FAC */ or     $v0, $zero, $zero
.L4FB0:
/* 4FB0 */ lw     $ra, 0x34($sp)
/* 4FB4 */ ldc1   $f20, 0x20($sp)
/* 4FB8 */ lw     $s0, 0x2C($sp)
/* 4FBC */ jr     $ra
/* 4FC0 */ addiu  $sp, $sp, 0x68

# Turns the actor's way by the sequence's angle, or lays it along a curve.
glabel animseqFollowPath
/* 4FC4 */ lui    $gp, 0x0
/* 4FC8 */ ori    $gp, $gp, 0x0
/* 4FCC */ nop
/* 4FD0 */ addiu  $sp, $sp, -0x78
/* 4FD4 */ sw     $s2, 0x34($sp)
/* 4FD8 */ sw     $s0, 0x2C($sp)
/* 4FDC */ or     $s0, $a0, $zero
/* 4FE0 */ or     $s2, $a1, $zero
/* 4FE4 */ sw     $ra, 0x3C($sp)
/* 4FE8 */ sw     $gp, 0x38($sp)
/* 4FEC */ sw     $s1, 0x30($sp)
/* 4FF0 */ sdc1   $f22, 0x20($sp)
/* 4FF4 */ sdc1   $f20, 0x18($sp)
/* 4FF8 */ lw     $s1, 0x4C($s0)
/* 4FFC */ beql   $s1, $zero, .L51C4
/* 5000 */ lw     $ra, 0x3C($sp)
/* 5004 */ lw     $a0, 0x28($s2)
/* 5008 */ bgez   $a0, .L5088
/* 500C */ nop
/* 5010 */ lwc1   $f18, 0xC($s0)
/* 5014 */ lw     $t9, GOT_sinCosF_A($gp)
/* 5018 */ lwc1   $f16, 0x8($s1)
/* 501C */ lwc1   $f14, 0x14($s0)
/* 5020 */ lwc1   $f12, 0x10($s1)
/* 5024 */ sub.s  $f20, $f18, $f16
/* 5028 */ lh     $a0, 0x1A($s2)
/* 502C */ jalr   $t9
/* 5030 */ sub.s  $f22, $f14, $f12
/* 5034 */ lw     $gp, 0x38($sp)
/* 5038 */ lh     $a0, 0x1A($s2)
/* 503C */ swc1   $f0, 0x68($sp)
/* 5040 */ lw     $t9, GOT_sinCosF_B($gp)
/* 5044 */ jalr   $t9
/* 5048 */ nop
/* 504C */ mul.s  $f18, $f0, $f20
/* 5050 */ lwc1   $f2, 0x68($sp)
/* 5054 */ lwc1   $f16, 0x8($s1)
/* 5058 */ lw     $gp, 0x38($sp)
/* 505C */ mul.s  $f6, $f2, $f22
/* 5060 */ add.s  $f4, $f16, $f18
/* 5064 */ mul.s  $f16, $f0, $f22
/* 5068 */ add.s  $f8, $f4, $f6
/* 506C */ mul.s  $f4, $f2, $f20
/* 5070 */ swc1   $f8, 0xC($s0)
/* 5074 */ lwc1   $f10, 0x10($s1)
/* 5078 */ add.s  $f18, $f10, $f16
/* 507C */ sub.s  $f6, $f18, $f4
/* 5080 */ b      .L51C0
/* 5084 */ swc1   $f6, 0x14($s0)
.L5088:
/* 5088 */ lw     $t6, GOT_gDLL_curves($gp)
/* 508C */ lw     $t6, 0x0($t6)
/* 5090 */ lw     $t7, 0x0($t6)
/* 5094 */ lw     $t9, 0x1C($t7)  # gDLL_curves[6]
/* 5098 */ jalr   $t9
/* 509C */ nop
/* 50A0 */ beqz   $v0, .L51C0
/* 50A4 */ lw     $gp, 0x38($sp)
/* 50A8 */ lwc1   $f8, 0xC($s0)
/* 50AC */ lwc1   $f10, 0x8($s1)
/* 50B0 */ lwc1   $f16, 0x10($s0)
/* 50B4 */ lwc1   $f18, 0xC($s1)
/* 50B8 */ lwc1   $f4, 0x14($s0)
/* 50BC */ lwc1   $f6, 0x10($s1)
/* 50C0 */ sub.s  $f20, $f8, $f10
/* 50C4 */ addiu  $a1, $sp, 0x48
/* 50C8 */ addiu  $a2, $sp, 0x54
/* 50CC */ sub.s  $f0, $f16, $f18
/* 50D0 */ swc1   $f20, 0x48($sp)
/* 50D4 */ addiu  $a3, $s2, 0x1A
/* 50D8 */ sub.s  $f22, $f4, $f6
/* 50DC */ swc1   $f0, 0x4C($sp)
/* 50E0 */ swc1   $f22, 0x50($sp)
/* 50E4 */ lwc1   $f8, 0xC($s0)
/* 50E8 */ swc1   $f8, 0x54($sp)
/* 50EC */ lwc1   $f10, 0x10($s0)
/* 50F0 */ lwc1   $f18, 0x54($sp)
/* 50F4 */ swc1   $f10, 0x58($sp)
/* 50F8 */ lwc1   $f16, 0x14($s0)
/* 50FC */ swc1   $f16, 0x5C($sp)
/* 5100 */ lw     $t8, 0x1C($v0)
/* 5104 */ bgez   $t8, .L5124
/* 5108 */ nop
/* 510C */ swc1   $f18, 0xC($s0)
/* 5110 */ lwc1   $f4, 0x58($sp)
/* 5114 */ swc1   $f4, 0x10($s0)
/* 5118 */ lwc1   $f6, 0x5C($sp)
/* 511C */ b      .L51C0
/* 5120 */ swc1   $f6, 0x14($s0)
.L5124:
/* 5124 */ lw     $t9, GOT_text($gp)
/* 5128 */ lb     $t0, 0x86($s2)
/* 512C */ lw     $a0, 0x2C($s2)
/* 5130 */ addiu  $t9, $t9, %lo(animseqPathPosition)
/* 5134 */ jalr   $t9
/* 5138 */ sw     $t0, 0x10($sp)
/* 513C */ beqz   $v0, .L5160
/* 5140 */ lw     $gp, 0x38($sp)
/* 5144 */ lwc1   $f8, 0x54($sp)
/* 5148 */ swc1   $f8, 0xC($s0)
/* 514C */ lwc1   $f10, 0x58($sp)
/* 5150 */ swc1   $f10, 0x10($s0)
/* 5154 */ lwc1   $f16, 0x5C($sp)
/* 5158 */ b      .L51C0
/* 515C */ swc1   $f16, 0x14($s0)
.L5160:
/* 5160 */ lw     $t9, GOT_sinCosF_A($gp)
/* 5164 */ lh     $a0, 0x1A($s2)
/* 5168 */ jalr   $t9
/* 516C */ nop
/* 5170 */ lw     $gp, 0x38($sp)
/* 5174 */ lh     $a0, 0x1A($s2)
/* 5178 */ swc1   $f0, 0x68($sp)
/* 517C */ lw     $t9, GOT_sinCosF_B($gp)
/* 5180 */ jalr   $t9
/* 5184 */ nop
/* 5188 */ mul.s  $f4, $f0, $f20
/* 518C */ lwc1   $f2, 0x68($sp)
/* 5190 */ lwc1   $f18, 0x8($s1)
/* 5194 */ lw     $gp, 0x38($sp)
/* 5198 */ mul.s  $f8, $f2, $f22
/* 519C */ add.s  $f6, $f18, $f4
/* 51A0 */ mul.s  $f18, $f0, $f22
/* 51A4 */ add.s  $f10, $f6, $f8
/* 51A8 */ mul.s  $f6, $f2, $f20
/* 51AC */ swc1   $f10, 0xC($s0)
/* 51B0 */ lwc1   $f16, 0x10($s1)
/* 51B4 */ add.s  $f4, $f16, $f18
/* 51B8 */ sub.s  $f8, $f4, $f6
/* 51BC */ swc1   $f8, 0x14($s0)
.L51C0:
/* 51C0 */ lw     $ra, 0x3C($sp)
.L51C4:
/* 51C4 */ ldc1   $f20, 0x18($sp)
/* 51C8 */ ldc1   $f22, 0x20($sp)
/* 51CC */ lw     $s0, 0x2C($sp)
/* 51D0 */ lw     $s1, 0x30($sp)
/* 51D4 */ lw     $s2, 0x34($sp)
/* 51D8 */ jr     $ra
/* 51DC */ addiu  $sp, $sp, 0x78

# Position and angle at a distance along a curve.
glabel animseqPathPosition
/* 51E0 */ lui    $gp, 0x0
/* 51E4 */ ori    $gp, $gp, 0x0
/* 51E8 */ nop
/* 51EC */ addiu  $sp, $sp, -0x90
/* 51F0 */ sw     $s2, 0x1C($sp)
/* 51F4 */ sw     $s0, 0x14($sp)
/* 51F8 */ or     $s0, $a0, $zero
/* 51FC */ or     $s2, $a2, $zero
/* 5200 */ sw     $ra, 0x24($sp)
/* 5204 */ sw     $gp, 0x20($sp)
/* 5208 */ sw     $s1, 0x18($sp)
/* 520C */ sw     $a1, 0x94($sp)
/* 5210 */ sw     $a3, 0x9C($sp)
/* 5214 */ lw     $t6, 0x94($sp)
/* 5218 */ lw     $t9, GOT_text($gp)
/* 521C */ or     $a0, $s0, $zero
/* 5220 */ lwc1   $f0, 0x8($t6)
/* 5224 */ addiu  $t9, $t9, %lo(animseqPathSeek)
/* 5228 */ mfc1   $a1, $f0
/* 522C */ jalr   $t9
/* 5230 */ swc1   $f0, 0x80($sp)
/* 5234 */ lw     $gp, 0x20($sp)
/* 5238 */ lw     $a0, 0x0($s0)
/* 523C */ lw     $t7, GOT_gDLL_curves($gp)
/* 5240 */ lw     $t7, 0x0($t7)
/* 5244 */ lw     $t8, 0x0($t7)
/* 5248 */ lw     $t9, 0x1C($t8)  # gDLL_curves[6]
/* 524C */ jalr   $t9
/* 5250 */ nop
/* 5254 */ lw     $gp, 0x20($sp)
/* 5258 */ lwc1   $f0, 0x80($sp)
/* 525C */ or     $s1, $v0, $zero
/* 5260 */ beqz   $v0, .L55A0
/* 5264 */ lw     $v1, GOT_gDLL_curves($gp)
/* 5268 */ lw     $a0, 0x4($s0)
/* 526C */ bltz   $a0, .L55A0
/* 5270 */ nop
/* 5274 */ lw     $t0, 0x0($v1)
/* 5278 */ swc1   $f0, 0x80($sp)
/* 527C */ lw     $t1, 0x0($t0)
/* 5280 */ lw     $t9, 0x1C($t1)  # gDLL_curves[6]
/* 5284 */ jalr   $t9
/* 5288 */ nop
/* 528C */ lwc1   $f0, 0x80($sp)
/* 5290 */ lwc1   $f4, 0x8($s0)
/* 5294 */ lw     $gp, 0x20($sp)
/* 5298 */ or     $a1, $v0, $zero
/* 529C */ c.le.s $f4, $f0
/* 52A0 */ or     $v1, $zero, $zero
/* 52A4 */ bc1fl  .L52D8
/* 52A8 */ addiu  $v1, $v1, -0x1
/* 52AC */ addiu  $v1, $v1, 0x1
.L52B0:
/* 52B0 */ slti   $at, $v1, 0x9
/* 52B4 */ beqz   $at, .L52D4
/* 52B8 */ sll    $t2, $v1, 2
/* 52BC */ addu   $t3, $s0, $t2
/* 52C0 */ lwc1   $f6, 0x8($t3)
/* 52C4 */ c.le.s $f6, $f0
/* 52C8 */ nop
/* 52CC */ bc1tl  .L52B0
/* 52D0 */ addiu  $v1, $v1, 0x1
.L52D4:
/* 52D4 */ addiu  $v1, $v1, -0x1
.L52D8:
/* 52D8 */ sll    $t4, $v1, 2
/* 52DC */ addu   $v0, $s0, $t4
/* 52E0 */ lwc1   $f2, 0x8($v0)
/* 52E4 */ lwc1   $f10, 0xC($v0)
/* 52E8 */ mtc1   $v1, $f6
/* 52EC */ sub.s  $f8, $f0, $f2
/* 52F0 */ lbu    $t5, 0x2E($s1)
/* 52F4 */ lui    $at, 0x4100
/* 52F8 */ sub.s  $f18, $f10, $f2
/* 52FC */ cvt.s.w $f10, $f6
/* 5300 */ div.s  $f4, $f8, $f18
/* 5304 */ mtc1   $at, $f8
/* 5308 */ mtc1   $t5, $f18
/* 530C */ nop
/* 5310 */ cvt.s.w $f12, $f18
/* 5314 */ add.s  $f16, $f10, $f4
/* 5318 */ bgez   $t5, .L5330
/* 531C */ div.s  $f16, $f16, $f8
/* 5320 */ lui    $at, 0x4F80
/* 5324 */ mtc1   $at, $f6
/* 5328 */ nop
/* 532C */ add.s  $f12, $f12, $f6
.L5330:
/* 5330 */ add.s  $f10, $f12, $f12
/* 5334 */ swc1   $f10, 0x3C($sp)
/* 5338 */ lbu    $t6, 0x2E($a1)
/* 533C */ mtc1   $t6, $f4
/* 5340 */ bgez   $t6, .L5358
/* 5344 */ cvt.s.w $f14, $f4
/* 5348 */ lui    $at, 0x4F80
/* 534C */ mtc1   $at, $f8
/* 5350 */ nop
/* 5354 */ add.s  $f14, $f14, $f8
.L5358:
/* 5358 */ add.s  $f18, $f14, $f14
/* 535C */ lw     $t9, GOT_sinCosF_A($gp)
/* 5360 */ swc1   $f18, 0x38($sp)
/* 5364 */ lwc1   $f6, 0x8($s1)
/* 5368 */ swc1   $f6, 0x6C($sp)
/* 536C */ lb     $t7, 0x2C($s1)
/* 5370 */ swc1   $f16, 0x7C($sp)
/* 5374 */ sw     $a1, 0x84($sp)
/* 5378 */ sll    $t8, $t7, 24
/* 537C */ jalr   $t9
/* 5380 */ sra    $a0, $t8, 16
/* 5384 */ lwc1   $f10, 0x3C($sp)
/* 5388 */ lw     $s0, 0x84($sp)
/* 538C */ lw     $gp, 0x20($sp)
/* 5390 */ mul.s  $f4, $f0, $f10
/* 5394 */ swc1   $f4, 0x74($sp)
/* 5398 */ lwc1   $f8, 0x8($s0)
/* 539C */ swc1   $f8, 0x70($sp)
/* 53A0 */ lb     $t1, 0x2C($s0)
/* 53A4 */ sll    $t9, $t1, 24
/* 53A8 */ sra    $a0, $t9, 16
/* 53AC */ lw     $t9, GOT_sinCosF_A($gp)
/* 53B0 */ jalr   $t9
/* 53B4 */ nop
/* 53B8 */ lwc1   $f18, 0x38($sp)
/* 53BC */ lw     $gp, 0x20($sp)
/* 53C0 */ mul.s  $f6, $f0, $f18
/* 53C4 */ lw     $t9, GOT_sinCosF_A($gp)
/* 53C8 */ swc1   $f6, 0x78($sp)
/* 53CC */ lwc1   $f10, 0xC($s1)
/* 53D0 */ swc1   $f10, 0x5C($sp)
/* 53D4 */ lb     $t3, 0x2D($s1)
/* 53D8 */ sll    $t4, $t3, 24
/* 53DC */ jalr   $t9
/* 53E0 */ sra    $a0, $t4, 16
/* 53E4 */ lwc1   $f4, 0x3C($sp)
/* 53E8 */ lw     $gp, 0x20($sp)
/* 53EC */ mul.s  $f8, $f0, $f4
/* 53F0 */ lw     $t9, GOT_sinCosF_A($gp)
/* 53F4 */ swc1   $f8, 0x64($sp)
/* 53F8 */ lwc1   $f18, 0xC($s0)
/* 53FC */ swc1   $f18, 0x60($sp)
/* 5400 */ lb     $t6, 0x2D($s0)
/* 5404 */ sll    $t7, $t6, 24
/* 5408 */ jalr   $t9
/* 540C */ sra    $a0, $t7, 16
/* 5410 */ lwc1   $f6, 0x38($sp)
/* 5414 */ lw     $gp, 0x20($sp)
/* 5418 */ mul.s  $f10, $f0, $f6
/* 541C */ lw     $t9, GOT_sinCosF_B($gp)
/* 5420 */ swc1   $f10, 0x68($sp)
/* 5424 */ lwc1   $f4, 0x10($s1)
/* 5428 */ swc1   $f4, 0x4C($sp)
/* 542C */ lb     $t0, 0x2C($s1)
/* 5430 */ sll    $t1, $t0, 24
/* 5434 */ jalr   $t9
/* 5438 */ sra    $a0, $t1, 16
/* 543C */ lwc1   $f8, 0x3C($sp)
/* 5440 */ lw     $gp, 0x20($sp)
/* 5444 */ mul.s  $f18, $f0, $f8
/* 5448 */ lw     $t9, GOT_sinCosF_B($gp)
/* 544C */ swc1   $f18, 0x54($sp)
/* 5450 */ lwc1   $f6, 0x10($s0)
/* 5454 */ swc1   $f6, 0x50($sp)
/* 5458 */ lb     $t2, 0x2C($s0)
/* 545C */ sll    $t3, $t2, 24
/* 5460 */ jalr   $t9
/* 5464 */ sra    $a0, $t3, 16
/* 5468 */ lwc1   $f10, 0x38($sp)
/* 546C */ lw     $gp, 0x20($sp)
/* 5470 */ addiu  $a0, $sp, 0x6C
/* 5474 */ mul.s  $f4, $f0, $f10
/* 5478 */ lw     $t9, GOT_curveEvalHermite($gp)
/* 547C */ lw     $a1, 0x7C($sp)
/* 5480 */ addiu  $a2, $sp, 0x48
/* 5484 */ jalr   $t9
/* 5488 */ swc1   $f4, 0x58($sp)
/* 548C */ lb     $s0, 0xA3($sp)
/* 5490 */ lw     $gp, 0x20($sp)
/* 5494 */ swc1   $f0, 0x0($s2)
/* 5498 */ bnez   $s0, .L54BC
/* 549C */ nop
/* 54A0 */ lw     $t9, GOT_curveEvalHermite($gp)
/* 54A4 */ addiu  $a0, $sp, 0x5C
/* 54A8 */ lw     $a1, 0x7C($sp)
/* 54AC */ jalr   $t9
/* 54B0 */ addiu  $a2, $sp, 0x44
/* 54B4 */ lw     $gp, 0x20($sp)
/* 54B8 */ swc1   $f0, 0x4($s2)
.L54BC:
/* 54BC */ lw     $t9, GOT_curveEvalHermite($gp)
/* 54C0 */ addiu  $a0, $sp, 0x4C
/* 54C4 */ lw     $a1, 0x7C($sp)
/* 54C8 */ jalr   $t9
/* 54CC */ addiu  $a2, $sp, 0x40
/* 54D0 */ lw     $gp, 0x20($sp)
/* 54D4 */ swc1   $f0, 0x8($s2)
/* 54D8 */ lwc1   $f8, 0x48($sp)
/* 54DC */ lwc1   $f6, 0x40($sp)
/* 54E0 */ lw     $t9, GOT_sqrtf($gp)
/* 54E4 */ mul.s  $f18, $f8, $f8
/* 54E8 */ nop
/* 54EC */ mul.s  $f10, $f6, $f6
/* 54F0 */ jalr   $t9
/* 54F4 */ add.s  $f12, $f18, $f10
/* 54F8 */ lw     $gp, 0x20($sp)
/* 54FC */ lw     $t5, 0x94($sp)
/* 5500 */ lw     $at, GOT_ro($gp)
/* 5504 */ lwc1   $f4, %lo(ro_204)($at)
/* 5508 */ c.lt.s $f4, $f0
/* 550C */ nop
/* 5510 */ bc1fl  .L5680
/* 5514 */ addiu  $v0, $zero, 0x1
/* 5518 */ lwc1   $f8, 0x0($t5)
/* 551C */ lw     $t9, GOT_arctan2f($gp)
/* 5520 */ lwc1   $f12, 0x48($sp)
/* 5524 */ div.s  $f2, $f8, $f0
/* 5528 */ lwc1   $f14, 0x40($sp)
/* 552C */ jalr   $t9
/* 5530 */ swc1   $f2, 0x3C($sp)
/* 5534 */ lw     $t7, 0x9C($sp)
/* 5538 */ ori    $at, $zero, 0x8000
/* 553C */ addu   $t6, $v0, $at
/* 5540 */ lw     $gp, 0x20($sp)
/* 5544 */ sh     $t6, 0x0($t7)
/* 5548 */ lwc1   $f6, 0x48($sp)
/* 554C */ lwc1   $f18, 0x3C($sp)
/* 5550 */ lwc1   $f4, 0x40($sp)
/* 5554 */ mul.s  $f10, $f6, $f18
/* 5558 */ nop
/* 555C */ mul.s  $f8, $f4, $f18
/* 5560 */ swc1   $f10, 0x48($sp)
/* 5564 */ swc1   $f8, 0x40($sp)
/* 5568 */ lwc1   $f6, 0x0($s2)
/* 556C */ lwc1   $f4, 0x8($s2)
/* 5570 */ add.s  $f10, $f6, $f8
/* 5574 */ swc1   $f10, 0x0($s2)
/* 5578 */ lwc1   $f18, 0x48($sp)
/* 557C */ sub.s  $f6, $f4, $f18
/* 5580 */ bnez   $s0, .L567C
/* 5584 */ swc1   $f6, 0x8($s2)
/* 5588 */ lw     $t8, 0x94($sp)
/* 558C */ lwc1   $f8, 0x4($s2)
/* 5590 */ lwc1   $f10, 0x4($t8)
/* 5594 */ add.s  $f4, $f8, $f10
/* 5598 */ b      .L567C
/* 559C */ swc1   $f4, 0x4($s2)
.L55A0:
/* 55A0 */ bnez   $v0, .L55C8
/* 55A4 */ nop
/* 55A8 */ lw     $t0, 0x0($v1)
/* 55AC */ lw     $a0, 0x4($s0)
/* 55B0 */ lw     $t1, 0x0($t0)
/* 55B4 */ lw     $t9, 0x1C($t1)  # gDLL_curves[6]
/* 55B8 */ jalr   $t9
/* 55BC */ nop
/* 55C0 */ lw     $gp, 0x20($sp)
/* 55C4 */ or     $s1, $v0, $zero
.L55C8:
/* 55C8 */ beqz   $v0, .L5674
/* 55CC */ lb     $s0, 0xA3($sp)
/* 55D0 */ lwc1   $f18, 0x8($v0)
/* 55D4 */ bnez   $s0, .L55F0
/* 55D8 */ swc1   $f18, 0x0($s2)
/* 55DC */ lw     $t2, 0x94($sp)
/* 55E0 */ lwc1   $f8, 0xC($v0)
/* 55E4 */ lwc1   $f6, 0x4($t2)
/* 55E8 */ add.s  $f10, $f6, $f8
/* 55EC */ swc1   $f10, 0x4($s2)
.L55F0:
/* 55F0 */ lwc1   $f4, 0x10($s1)
/* 55F4 */ swc1   $f4, 0x8($s2)
/* 55F8 */ lb     $t3, 0x2C($s1)
/* 55FC */ lw     $t9, GOT_sinCosF_B($gp)
/* 5600 */ sll    $t4, $t3, 24
/* 5604 */ jalr   $t9
/* 5608 */ sra    $a0, $t4, 16
/* 560C */ lw     $t6, 0x94($sp)
/* 5610 */ lwc1   $f18, 0x0($s2)
/* 5614 */ lw     $gp, 0x20($sp)
/* 5618 */ lwc1   $f6, 0x0($t6)
/* 561C */ mul.s  $f8, $f6, $f0
/* 5620 */ add.s  $f10, $f18, $f8
/* 5624 */ swc1   $f10, 0x0($s2)
/* 5628 */ lb     $t7, 0x2C($s1)
/* 562C */ lw     $t9, GOT_sinCosF_A($gp)
/* 5630 */ sll    $t8, $t7, 24
/* 5634 */ jalr   $t9
/* 5638 */ sra    $a0, $t8, 16
/* 563C */ lw     $t1, 0x94($sp)
/* 5640 */ lwc1   $f4, 0x8($s2)
/* 5644 */ lw     $gp, 0x20($sp)
/* 5648 */ lwc1   $f6, 0x0($t1)
/* 564C */ ori    $at, $zero, 0x8000
/* 5650 */ mul.s  $f18, $f6, $f0
/* 5654 */ add.s  $f8, $f4, $f18
/* 5658 */ swc1   $f8, 0x8($s2)
/* 565C */ lb     $t9, 0x2C($s1)
/* 5660 */ lw     $t4, 0x9C($sp)
/* 5664 */ sll    $t2, $t9, 8
/* 5668 */ addu   $t3, $t2, $at
/* 566C */ b      .L567C
/* 5670 */ sh     $t3, 0x0($t4)
.L5674:
/* 5674 */ b      .L5680
/* 5678 */ or     $v0, $zero, $zero
.L567C:
/* 567C */ addiu  $v0, $zero, 0x1
.L5680:
/* 5680 */ lw     $ra, 0x24($sp)
/* 5684 */ lw     $s0, 0x14($sp)
/* 5688 */ lw     $s1, 0x18($sp)
/* 568C */ lw     $s2, 0x1C($sp)
/* 5690 */ jr     $ra
/* 5694 */ addiu  $sp, $sp, 0x90

# Sets up the first piece of a curve from its first point.
glabel animseqPathInit
/* 5698 */ lui    $gp, 0x0
/* 569C */ ori    $gp, $gp, 0x0
/* 56A0 */ nop
/* 56A4 */ addiu  $sp, $sp, -0x40
/* 56A8 */ sw     $s0, 0x1C($sp)
/* 56AC */ or     $s0, $a0, $zero
/* 56B0 */ sw     $ra, 0x24($sp)
/* 56B4 */ sw     $gp, 0x20($sp)
/* 56B8 */ lw     $t7, GOT_gDLL_curves($gp)
/* 56BC */ addiu  $t6, $zero, -0x1
/* 56C0 */ sw     $a1, 0x0($s0)
/* 56C4 */ sw     $t6, 0x4($s0)
/* 56C8 */ lw     $t7, 0x0($t7)
/* 56CC */ or     $a0, $a1, $zero
/* 56D0 */ lw     $t8, 0x0($t7)
/* 56D4 */ lw     $t9, 0x1C($t8)  # gDLL_curves[6]
/* 56D8 */ jalr   $t9
/* 56DC */ nop
/* 56E0 */ lw     $gp, 0x20($sp)
/* 56E4 */ sw     $v0, 0x3C($sp)
/* 56E8 */ addiu  $a0, $zero, 0x1
/* 56EC */ or     $v1, $zero, $zero
/* 56F0 */ lw     $a2, 0x2C($sp)
.L56F4:
/* 56F4 */ sll    $t0, $v1, 2
/* 56F8 */ addu   $t1, $v0, $t0
/* 56FC */ lw     $a1, 0x1C($t1)
/* 5700 */ sll    $t4, $a0, 1
/* 5704 */ bltzl  $a1, .L5728
/* 5708 */ addiu  $v1, $v1, 0x1
/* 570C */ lb     $t2, 0x1B($v0)
/* 5710 */ and    $t3, $t2, $a0
/* 5714 */ bnel   $t3, $zero, .L5728
/* 5718 */ addiu  $v1, $v1, 0x1
/* 571C */ or     $a2, $a1, $zero
/* 5720 */ addiu  $v1, $zero, 0x5
/* 5724 */ addiu  $v1, $v1, 0x1
.L5728:
/* 5728 */ slti   $at, $v1, 0x4
/* 572C */ bnez   $at, .L56F4
/* 5730 */ or     $a0, $t4, $zero
/* 5734 */ addiu  $at, $zero, 0x6
/* 5738 */ beq    $v1, $at, .L5748
/* 573C */ addiu  $t5, $zero, -0x1
/* 5740 */ b      .L5790
/* 5744 */ sw     $t5, 0x0($s0)
.L5748:
/* 5748 */ lw     $t6, GOT_gDLL_curves($gp)
/* 574C */ sw     $a2, 0x4($s0)
/* 5750 */ or     $a0, $a2, $zero
/* 5754 */ lw     $t6, 0x0($t6)
/* 5758 */ lw     $t7, 0x0($t6)
/* 575C */ lw     $t9, 0x1C($t7)  # gDLL_curves[6]
/* 5760 */ jalr   $t9
/* 5764 */ nop
/* 5768 */ lw     $gp, 0x20($sp)
/* 576C */ or     $a0, $s0, $zero
/* 5770 */ lw     $a1, 0x3C($sp)
/* 5774 */ lw     $t9, GOT_text($gp)
/* 5778 */ or     $a2, $v0, $zero
/* 577C */ addiu  $a3, $zero, 0x0
/* 5780 */ addiu  $t9, $t9, %lo(animseqPathMeasure)
/* 5784 */ jalr   $t9
/* 5788 */ sw     $zero, 0x10($sp)
/* 578C */ lw     $gp, 0x20($sp)
.L5790:
/* 5790 */ lw     $ra, 0x24($sp)
/* 5794 */ lw     $s0, 0x1C($sp)
/* 5798 */ addiu  $sp, $sp, 0x40
/* 579C */ jr     $ra
/* 57A0 */ nop

# Steps to the piece of the curve that has the wanted distance.
glabel animseqPathSeek
/* 57A4 */ lui    $gp, 0x0
/* 57A8 */ ori    $gp, $gp, 0x0
/* 57AC */ nop
/* 57B0 */ addiu  $sp, $sp, -0x58
/* 57B4 */ sdc1   $f20, 0x20($sp)
/* 57B8 */ sw     $s3, 0x34($sp)
/* 57BC */ mtc1   $a1, $f20
/* 57C0 */ or     $s3, $a0, $zero
/* 57C4 */ sw     $ra, 0x44($sp)
/* 57C8 */ sw     $gp, 0x40($sp)
/* 57CC */ sw     $s5, 0x3C($sp)
/* 57D0 */ sw     $s4, 0x38($sp)
/* 57D4 */ sw     $s2, 0x30($sp)
/* 57D8 */ sw     $s1, 0x2C($sp)
/* 57DC */ sw     $s0, 0x28($sp)
/* 57E0 */ lwc1   $f4, 0x8($s3)
/* 57E4 */ or     $s0, $zero, $zero
/* 57E8 */ c.lt.s $f20, $f4
/* 57EC */ nop
/* 57F0 */ bc1f   .L581C
/* 57F4 */ nop
/* 57F8 */ lw     $s5, GOT_gDLL_curves($gp)
/* 57FC */ lw     $a0, 0x0($s3)
/* 5800 */ lw     $t6, 0x0($s5)
/* 5804 */ lw     $t7, 0x0($t6)
/* 5808 */ lw     $t9, 0x1C($t7)  # gDLL_curves[6]
/* 580C */ jalr   $t9
/* 5810 */ nop
/* 5814 */ lw     $gp, 0x40($sp)
/* 5818 */ or     $s0, $v0, $zero
.L581C:
/* 581C */ beqz   $s0, .L5914
/* 5820 */ lw     $s5, GOT_gDLL_curves($gp)
/* 5824 */ lwc1   $f0, 0x8($s3)
/* 5828 */ addiu  $s4, $zero, 0x6
/* 582C */ lw     $s2, 0x4C($sp)
/* 5830 */ c.lt.s $f20, $f0
/* 5834 */ nop
/* 5838 */ bc1f   .L5914
/* 583C */ addiu  $v1, $zero, 0x1
.L5840:
/* 5840 */ or     $v0, $zero, $zero
.L5844:
/* 5844 */ sll    $t8, $v0, 2
/* 5848 */ addu   $t0, $s0, $t8
/* 584C */ lw     $a0, 0x1C($t0)
/* 5850 */ sll    $t3, $v1, 1
/* 5854 */ bltzl  $a0, .L5878
/* 5858 */ addiu  $v0, $v0, 0x1
/* 585C */ lb     $t1, 0x1B($s0)
/* 5860 */ and    $t2, $t1, $v1
/* 5864 */ beql   $t2, $zero, .L5878
/* 5868 */ addiu  $v0, $v0, 0x1
/* 586C */ or     $s2, $a0, $zero
/* 5870 */ addiu  $v0, $zero, 0x5
/* 5874 */ addiu  $v0, $v0, 0x1
.L5878:
/* 5878 */ slti   $at, $v0, 0x4
/* 587C */ bnez   $at, .L5844
/* 5880 */ or     $v1, $t3, $zero
/* 5884 */ beql   $v0, $s4, .L58A8
/* 5888 */ lw     $t6, 0x0($s3)
/* 588C */ lw     $t4, 0x0($s3)
/* 5890 */ addiu  $t5, $zero, -0x1
/* 5894 */ swc1   $f0, 0x28($s3)
/* 5898 */ sw     $t5, 0x0($s3)
/* 589C */ b      .L5A20
/* 58A0 */ sw     $t4, 0x4($s3)
/* 58A4 */ lw     $t6, 0x0($s3)
.L58A8:
/* 58A8 */ sw     $s2, 0x0($s3)
/* 58AC */ or     $s1, $s0, $zero
/* 58B0 */ sw     $t6, 0x4($s3)
/* 58B4 */ lw     $t7, 0x0($s5)
/* 58B8 */ or     $a0, $s2, $zero
/* 58BC */ lw     $t9, 0x0($t7)
/* 58C0 */ lw     $t9, 0x1C($t9)  # gDLL_curves[6]
/* 58C4 */ jalr   $t9
/* 58C8 */ nop
/* 58CC */ lw     $gp, 0x40($sp)
/* 58D0 */ lw     $a3, 0x8($s3)
/* 58D4 */ addiu  $t8, $zero, 0x1
/* 58D8 */ lw     $t9, GOT_text($gp)
/* 58DC */ or     $s0, $v0, $zero
/* 58E0 */ sw     $t8, 0x10($sp)
/* 58E4 */ addiu  $t9, $t9, %lo(animseqPathMeasure)
/* 58E8 */ or     $a0, $s3, $zero
/* 58EC */ or     $a1, $v0, $zero
/* 58F0 */ jalr   $t9
/* 58F4 */ or     $a2, $s1, $zero
/* 58F8 */ lwc1   $f0, 0x8($s3)
/* 58FC */ lw     $gp, 0x40($sp)
/* 5900 */ c.lt.s $f20, $f0
/* 5904 */ nop
/* 5908 */ bc1tl  .L5840
/* 590C */ addiu  $v1, $zero, 0x1
/* 5910 */ sw     $s2, 0x4C($sp)
.L5914:
/* 5914 */ lw     $t0, 0x0($s5)
/* 5918 */ lw     $s2, 0x4C($sp)
/* 591C */ addiu  $s4, $zero, 0x6
/* 5920 */ lw     $t1, 0x0($t0)
/* 5924 */ lw     $a0, 0x4($s3)
/* 5928 */ lw     $t9, 0x1C($t1)  # gDLL_curves[6]
/* 592C */ jalr   $t9
/* 5930 */ nop
/* 5934 */ lw     $gp, 0x40($sp)
/* 5938 */ beqz   $v0, .L5A20
/* 593C */ or     $s1, $v0, $zero
/* 5940 */ lwc1   $f0, 0x28($s3)
/* 5944 */ c.le.s $f0, $f20
/* 5948 */ nop
/* 594C */ bc1f   .L5A20
/* 5950 */ addiu  $v1, $zero, 0x1
.L5954:
/* 5954 */ or     $v0, $zero, $zero
.L5958:
/* 5958 */ sll    $t2, $v0, 2
/* 595C */ addu   $t3, $s1, $t2
/* 5960 */ lw     $a0, 0x1C($t3)
/* 5964 */ sll    $t6, $v1, 1
/* 5968 */ bltzl  $a0, .L598C
/* 596C */ addiu  $v0, $v0, 0x1
/* 5970 */ lb     $t4, 0x1B($s1)
/* 5974 */ and    $t5, $t4, $v1
/* 5978 */ bnel   $t5, $zero, .L598C
/* 597C */ addiu  $v0, $v0, 0x1
/* 5980 */ or     $s2, $a0, $zero
/* 5984 */ addiu  $v0, $zero, 0x5
/* 5988 */ addiu  $v0, $v0, 0x1
.L598C:
/* 598C */ slti   $at, $v0, 0x4
/* 5990 */ bnez   $at, .L5958
/* 5994 */ or     $v1, $t6, $zero
/* 5998 */ beql   $v0, $s4, .L59BC
/* 599C */ lw     $t0, 0x4($s3)
/* 59A0 */ lw     $t7, 0x4($s3)
/* 59A4 */ addiu  $t8, $zero, -0x1
/* 59A8 */ swc1   $f0, 0x8($s3)
/* 59AC */ sw     $t8, 0x4($s3)
/* 59B0 */ b      .L5A20
/* 59B4 */ sw     $t7, 0x0($s3)
/* 59B8 */ lw     $t0, 0x4($s3)
.L59BC:
/* 59BC */ sw     $s2, 0x4($s3)
/* 59C0 */ or     $s0, $s1, $zero
/* 59C4 */ sw     $t0, 0x0($s3)
/* 59C8 */ lw     $t1, 0x0($s5)
/* 59CC */ or     $a0, $s2, $zero
/* 59D0 */ lw     $t9, 0x0($t1)
/* 59D4 */ lw     $t9, 0x1C($t9)  # gDLL_curves[6]
/* 59D8 */ jalr   $t9
/* 59DC */ nop
/* 59E0 */ lw     $gp, 0x40($sp)
/* 59E4 */ lw     $a3, 0x28($s3)
/* 59E8 */ or     $s1, $v0, $zero
/* 59EC */ lw     $t9, GOT_text($gp)
/* 59F0 */ sw     $zero, 0x10($sp)
/* 59F4 */ or     $a0, $s3, $zero
/* 59F8 */ addiu  $t9, $t9, %lo(animseqPathMeasure)
/* 59FC */ or     $a1, $s0, $zero
/* 5A00 */ jalr   $t9
/* 5A04 */ or     $a2, $v0, $zero
/* 5A08 */ lwc1   $f0, 0x28($s3)
/* 5A0C */ lw     $gp, 0x40($sp)
/* 5A10 */ c.le.s $f0, $f20
/* 5A14 */ nop
/* 5A18 */ bc1tl  .L5954
/* 5A1C */ addiu  $v1, $zero, 0x1
.L5A20:
/* 5A20 */ lw     $ra, 0x44($sp)
/* 5A24 */ ldc1   $f20, 0x20($sp)
/* 5A28 */ lw     $s0, 0x28($sp)
/* 5A2C */ lw     $s1, 0x2C($sp)
/* 5A30 */ lw     $s2, 0x30($sp)
/* 5A34 */ lw     $s3, 0x34($sp)
/* 5A38 */ lw     $s4, 0x38($sp)
/* 5A3C */ lw     $s5, 0x3C($sp)
/* 5A40 */ jr     $ra
/* 5A44 */ addiu  $sp, $sp, 0x58

# Lengths of the 8 parts of a curve piece between two points.
glabel animseqPathMeasure
/* 5A48 */ lui    $gp, 0x0
/* 5A4C */ ori    $gp, $gp, 0x0
/* 5A50 */ nop
/* 5A54 */ addiu  $sp, $sp, -0x118
/* 5A58 */ sdc1   $f20, 0x28($sp)
/* 5A5C */ sw     $s5, 0x44($sp)
/* 5A60 */ sw     $s1, 0x34($sp)
/* 5A64 */ sw     $s0, 0x30($sp)
/* 5A68 */ mtc1   $a3, $f20
/* 5A6C */ or     $s0, $a1, $zero
/* 5A70 */ or     $s1, $a2, $zero
/* 5A74 */ or     $s5, $a0, $zero
/* 5A78 */ sw     $ra, 0x4C($sp)
/* 5A7C */ sw     $gp, 0x48($sp)
/* 5A80 */ sw     $s4, 0x40($sp)
/* 5A84 */ sw     $s3, 0x3C($sp)
/* 5A88 */ sw     $s2, 0x38($sp)
/* 5A8C */ lbu    $t6, 0x2E($s0)
/* 5A90 */ mtc1   $t6, $f4
/* 5A94 */ bgez   $t6, .L5AAC
/* 5A98 */ cvt.s.w $f0, $f4
/* 5A9C */ lui    $at, 0x4F80
/* 5AA0 */ mtc1   $at, $f6
/* 5AA4 */ nop
/* 5AA8 */ add.s  $f0, $f0, $f6
.L5AAC:
/* 5AAC */ add.s  $f8, $f0, $f0
/* 5AB0 */ swc1   $f8, 0x104($sp)
/* 5AB4 */ lbu    $t7, 0x2E($s1)
/* 5AB8 */ mtc1   $t7, $f10
/* 5ABC */ bgez   $t7, .L5AD4
/* 5AC0 */ cvt.s.w $f2, $f10
/* 5AC4 */ lui    $at, 0x4F80
/* 5AC8 */ mtc1   $at, $f16
/* 5ACC */ nop
/* 5AD0 */ add.s  $f2, $f2, $f16
.L5AD4:
/* 5AD4 */ add.s  $f18, $f2, $f2
/* 5AD8 */ swc1   $f18, 0x100($sp)
/* 5ADC */ lwc1   $f4, 0x8($s0)
/* 5AE0 */ swc1   $f4, 0xF0($sp)
/* 5AE4 */ lb     $t8, 0x2C($s0)
/* 5AE8 */ sll    $t9, $t8, 24
/* 5AEC */ sra    $a0, $t9, 16
/* 5AF0 */ lw     $t9, GOT_sinCosF_A($gp)
/* 5AF4 */ jalr   $t9
/* 5AF8 */ nop
/* 5AFC */ lwc1   $f6, 0x104($sp)
/* 5B00 */ lw     $gp, 0x48($sp)
/* 5B04 */ mul.s  $f8, $f0, $f6
/* 5B08 */ lw     $t9, GOT_sinCosF_A($gp)
/* 5B0C */ swc1   $f8, 0xF8($sp)
/* 5B10 */ lwc1   $f10, 0x8($s1)
/* 5B14 */ swc1   $f10, 0xF4($sp)
/* 5B18 */ lb     $t1, 0x2C($s1)
/* 5B1C */ sll    $t2, $t1, 24
/* 5B20 */ jalr   $t9
/* 5B24 */ sra    $a0, $t2, 16
/* 5B28 */ lwc1   $f16, 0x100($sp)
/* 5B2C */ lw     $gp, 0x48($sp)
/* 5B30 */ mul.s  $f18, $f0, $f16
/* 5B34 */ lw     $t9, GOT_sinCosF_A($gp)
/* 5B38 */ swc1   $f18, 0xFC($sp)
/* 5B3C */ lwc1   $f4, 0xC($s0)
/* 5B40 */ swc1   $f4, 0xE0($sp)
/* 5B44 */ lb     $t4, 0x2D($s0)
/* 5B48 */ sll    $t5, $t4, 24
/* 5B4C */ jalr   $t9
/* 5B50 */ sra    $a0, $t5, 16
/* 5B54 */ lwc1   $f6, 0x104($sp)
/* 5B58 */ lw     $gp, 0x48($sp)
/* 5B5C */ mul.s  $f8, $f0, $f6
/* 5B60 */ lw     $t9, GOT_sinCosF_A($gp)
/* 5B64 */ swc1   $f8, 0xE8($sp)
/* 5B68 */ lwc1   $f10, 0xC($s1)
/* 5B6C */ swc1   $f10, 0xE4($sp)
/* 5B70 */ lb     $t7, 0x2D($s1)
/* 5B74 */ sll    $t8, $t7, 24
/* 5B78 */ jalr   $t9
/* 5B7C */ sra    $a0, $t8, 16
/* 5B80 */ lwc1   $f16, 0x100($sp)
/* 5B84 */ lw     $gp, 0x48($sp)
/* 5B88 */ mul.s  $f18, $f0, $f16
/* 5B8C */ lw     $t9, GOT_sinCosF_B($gp)
/* 5B90 */ swc1   $f18, 0xEC($sp)
/* 5B94 */ lwc1   $f4, 0x10($s0)
/* 5B98 */ swc1   $f4, 0xD0($sp)
/* 5B9C */ lb     $t0, 0x2C($s0)
/* 5BA0 */ sll    $t1, $t0, 24
/* 5BA4 */ jalr   $t9
/* 5BA8 */ sra    $a0, $t1, 16
/* 5BAC */ lwc1   $f6, 0x104($sp)
/* 5BB0 */ lw     $gp, 0x48($sp)
/* 5BB4 */ mul.s  $f8, $f0, $f6
/* 5BB8 */ lw     $t9, GOT_sinCosF_B($gp)
/* 5BBC */ swc1   $f8, 0xD8($sp)
/* 5BC0 */ lwc1   $f10, 0x10($s1)
/* 5BC4 */ swc1   $f10, 0xD4($sp)
/* 5BC8 */ lb     $t3, 0x2C($s1)
/* 5BCC */ sll    $t4, $t3, 24
/* 5BD0 */ jalr   $t9
/* 5BD4 */ sra    $a0, $t4, 16
/* 5BD8 */ lw     $gp, 0x48($sp)
/* 5BDC */ lwc1   $f16, 0x100($sp)
/* 5BE0 */ addiu  $t6, $sp, 0x88
/* 5BE4 */ lw     $t9, GOT_curveCoefHermite($gp)
/* 5BE8 */ mul.s  $f18, $f0, $f16
/* 5BEC */ addiu  $t7, $sp, 0x64
/* 5BF0 */ sw     $t9, 0x1C($sp)
/* 5BF4 */ lw     $t9, GOT_curveSample3($gp)
/* 5BF8 */ addiu  $t8, $zero, 0x8
/* 5BFC */ sw     $t8, 0x18($sp)
/* 5C00 */ sw     $t7, 0x14($sp)
/* 5C04 */ swc1   $f18, 0xDC($sp)
/* 5C08 */ sw     $t6, 0x10($sp)
/* 5C0C */ addiu  $a0, $sp, 0xF0
/* 5C10 */ addiu  $a1, $sp, 0xE0
/* 5C14 */ addiu  $a2, $sp, 0xD0
/* 5C18 */ jalr   $t9
/* 5C1C */ addiu  $a3, $sp, 0xAC
/* 5C20 */ mtc1   $zero, $f4
/* 5C24 */ lw     $gp, 0x48($sp)
/* 5C28 */ addiu  $s2, $sp, 0xAC
/* 5C2C */ addiu  $s3, $sp, 0x88
/* 5C30 */ addiu  $s1, $sp, 0x64
/* 5C34 */ or     $s0, $s5, $zero
/* 5C38 */ addiu  $s4, $sp, 0x84
/* 5C3C */ swc1   $f4, 0x8($s5)
.L5C40:
/* 5C40 */ lwc1   $f6, 0x4($s2)
/* 5C44 */ lwc1   $f8, 0x0($s2)
/* 5C48 */ lwc1   $f10, 0x4($s3)
/* 5C4C */ lwc1   $f16, 0x0($s3)
/* 5C50 */ sub.s  $f0, $f6, $f8
/* 5C54 */ lwc1   $f18, 0x4($s1)
/* 5C58 */ lwc1   $f4, 0x0($s1)
/* 5C5C */ sub.s  $f2, $f10, $f16
/* 5C60 */ mul.s  $f6, $f0, $f0
/* 5C64 */ lw     $t9, GOT_sqrtf($gp)
/* 5C68 */ sub.s  $f14, $f18, $f4
/* 5C6C */ mul.s  $f8, $f2, $f2
/* 5C70 */ add.s  $f10, $f6, $f8
/* 5C74 */ mul.s  $f16, $f14, $f14
/* 5C78 */ jalr   $t9
/* 5C7C */ add.s  $f12, $f10, $f16
/* 5C80 */ lwc1   $f18, 0x8($s0)
/* 5C84 */ addiu  $s1, $s1, 0x4
/* 5C88 */ sltu   $at, $s1, $s4
/* 5C8C */ add.s  $f2, $f0, $f18
/* 5C90 */ lw     $gp, 0x48($sp)
/* 5C94 */ addiu  $s2, $s2, 0x4
/* 5C98 */ addiu  $s3, $s3, 0x4
/* 5C9C */ addiu  $s0, $s0, 0x4
/* 5CA0 */ bnez   $at, .L5C40
/* 5CA4 */ swc1   $f2, 0x8($s0)
/* 5CA8 */ lb     $t0, 0x12B($sp)
/* 5CAC */ addiu  $at, $zero, 0x1
/* 5CB0 */ bnel   $t0, $at, .L5CC4
/* 5CB4 */ lwc1   $f6, 0x8($s5)
/* 5CB8 */ lwc1   $f4, 0x28($s5)
/* 5CBC */ sub.s  $f20, $f20, $f4
/* 5CC0 */ lwc1   $f6, 0x8($s5)
.L5CC4:
/* 5CC4 */ addiu  $v0, $zero, 0x1
/* 5CC8 */ addiu  $s0, $s5, 0x4
/* 5CCC */ add.s  $f8, $f6, $f20
/* 5CD0 */ addiu  $v1, $zero, 0x9
/* 5CD4 */ swc1   $f8, 0x8($s5)
/* 5CD8 */ addiu  $v0, $v0, 0x4
/* 5CDC */ beq    $v0, $v1, .L5D20
/* 5CE0 */ lwc1   $f18, 0x8($s0)
.L5CE4:
/* 5CE4 */ add.s  $f16, $f18, $f20
/* 5CE8 */ lwc1   $f14, 0xC($s0)
/* 5CEC */ lwc1   $f12, 0x10($s0)
/* 5CF0 */ lwc1   $f10, 0x14($s0)
/* 5CF4 */ add.s  $f14, $f14, $f20
/* 5CF8 */ lwc1   $f18, 0x18($s0)
/* 5CFC */ addiu  $v0, $v0, 0x4
/* 5D00 */ add.s  $f12, $f12, $f20
/* 5D04 */ swc1   $f16, 0x8($s0)
/* 5D08 */ swc1   $f14, 0xC($s0)
/* 5D0C */ add.s  $f10, $f10, $f20
/* 5D10 */ swc1   $f12, 0x10($s0)
/* 5D14 */ addiu  $s0, $s0, 0x10
/* 5D18 */ bne    $v0, $v1, .L5CE4
/* 5D1C */ swc1   $f10, 0x4($s0)
.L5D20:
/* 5D20 */ lwc1   $f14, 0xC($s0)
/* 5D24 */ lwc1   $f12, 0x10($s0)
/* 5D28 */ lwc1   $f10, 0x14($s0)
/* 5D2C */ add.s  $f16, $f18, $f20
/* 5D30 */ addiu  $s0, $s0, 0x10
/* 5D34 */ add.s  $f14, $f14, $f20
/* 5D38 */ swc1   $f16, -0x8($s0)
/* 5D3C */ add.s  $f12, $f12, $f20
/* 5D40 */ swc1   $f14, -0x4($s0)
/* 5D44 */ add.s  $f10, $f10, $f20
/* 5D48 */ swc1   $f12, 0x0($s0)
/* 5D4C */ swc1   $f10, 0x4($s0)
/* 5D50 */ lw     $ra, 0x4C($sp)
/* 5D54 */ ldc1   $f20, 0x28($sp)
/* 5D58 */ lw     $s0, 0x30($sp)
/* 5D5C */ lw     $s1, 0x34($sp)
/* 5D60 */ lw     $s2, 0x38($sp)
/* 5D64 */ lw     $s3, 0x3C($sp)
/* 5D68 */ lw     $s4, 0x40($sp)
/* 5D6C */ lw     $s5, 0x44($sp)
/* 5D70 */ jr     $ra
/* 5D74 */ addiu  $sp, $sp, 0x118

# Was the button of this condition pressed?
glabel animseqCheckButton
/* 5D78 */ lui    $gp, 0x0
/* 5D7C */ ori    $gp, $gp, 0x0
/* 5D80 */ nop
/* 5D84 */ addiu  $sp, $sp, -0x20
/* 5D88 */ sw     $ra, 0x1C($sp)
/* 5D8C */ sw     $gp, 0x18($sp)
/* 5D90 */ sw     $a0, 0x20($sp)
/* 5D94 */ sw     $a2, 0x28($sp)
/* 5D98 */ or     $a3, $a1, $zero
/* 5D9C */ addiu  $t6, $a3, -0x12
/* 5DA0 */ sltiu  $at, $t6, 0x8
/* 5DA4 */ beql   $at, $zero, .L5E40
/* 5DA8 */ or     $v0, $zero, $zero
/* 5DAC */ lw     $at, GOT_ro($gp)
/* 5DB0 */ sll    $t6, $t6, 2
/* 5DB4 */ addu   $at, $at, $t6
/* 5DB8 */ lw     $t6, %lo(jtbl_208)($at)
/* 5DBC */ addu   $t6, $t6, $gp
/* 5DC0 */ jr     $t6
/* 5DC4 */ nop
.L5DC8:
/* 5DC8 */ lw     $t9, GOT_joyGetPressed($gp)
/* 5DCC */ or     $a0, $zero, $zero
/* 5DD0 */ jalr   $t9
/* 5DD4 */ nop
/* 5DD8 */ andi   $t7, $v0, 0x8000
/* 5DDC */ beqz   $t7, .L5E3C
/* 5DE0 */ lw     $gp, 0x18($sp)
/* 5DE4 */ b      .L5E40
/* 5DE8 */ addiu  $v0, $zero, 0x1
.L5DEC:
/* 5DEC */ lw     $t9, GOT_joyGetPressed($gp)
/* 5DF0 */ or     $a0, $zero, $zero
/* 5DF4 */ jalr   $t9
/* 5DF8 */ nop
/* 5DFC */ andi   $t8, $v0, 0x4000
/* 5E00 */ beqz   $t8, .L5E3C
/* 5E04 */ lw     $gp, 0x18($sp)
/* 5E08 */ b      .L5E40
/* 5E0C */ addiu  $v0, $zero, 0x1
.L5E10:
/* 5E10 */ lw     $t9, 0x28($sp)
/* 5E14 */ lw     $a1, 0x20($sp)
/* 5E18 */ or     $a2, $a3, $zero
/* 5E1C */ lw     $v0, 0xF8($t9)
/* 5E20 */ beql   $v0, $zero, .L5E40
/* 5E24 */ or     $v0, $zero, $zero
/* 5E28 */ lw     $a0, 0x11C($t9)
/* 5E2C */ jalr   $v0
/* 5E30 */ or     $t9, $v0, $zero
/* 5E34 */ b      .L5E40
/* 5E38 */ lw     $gp, 0x18($sp)
.L5E3C:
/* 5E3C */ or     $v0, $zero, $zero
.L5E40:
/* 5E40 */ lw     $ra, 0x1C($sp)
/* 5E44 */ addiu  $sp, $sp, 0x20
/* 5E48 */ jr     $ra
/* 5E4C */ nop

# Is a condition of a sequence met?
glabel animseqCheckCondition
/* 5E50 */ lui    $gp, 0x0
/* 5E54 */ ori    $gp, $gp, 0x0
/* 5E58 */ nop
/* 5E5C */ addiu  $sp, $sp, -0x28
/* 5E60 */ sw     $ra, 0x1C($sp)
/* 5E64 */ sw     $gp, 0x18($sp)
/* 5E68 */ sw     $a2, 0x30($sp)
/* 5E6C */ addiu  $t6, $a0, -0x1
/* 5E70 */ sltiu  $at, $t6, 0x11
/* 5E74 */ beqz   $at, .L6094
/* 5E78 */ or     $v1, $zero, $zero
/* 5E7C */ lw     $at, GOT_ro($gp)
/* 5E80 */ sll    $t6, $t6, 2
/* 5E84 */ addu   $at, $at, $t6
/* 5E88 */ lw     $t6, %lo(jtbl_228)($at)
/* 5E8C */ addu   $t6, $t6, $gp
/* 5E90 */ jr     $t6
/* 5E94 */ nop
.L5E98:
/* 5E98 */ lh     $t7, 0x6C($a1)
/* 5E9C */ bgtzl  $t7, .L609C
/* 5EA0 */ or     $v0, $v1, $zero
/* 5EA4 */ b      .L6098
/* 5EA8 */ addiu  $v1, $zero, 0x1
.L5EAC:
/* 5EAC */ lh     $t8, 0x6C($a1)
/* 5EB0 */ blezl  $t8, .L609C
/* 5EB4 */ or     $v0, $v1, $zero
/* 5EB8 */ b      .L6098
/* 5EBC */ addiu  $v1, $zero, 0x1
.L5EC0:
/* 5EC0 */ lw     $t9, GOT_gDLL_newday($gp)
/* 5EC4 */ sw     $v1, 0x24($sp)
/* 5EC8 */ addiu  $a0, $sp, 0x20
/* 5ECC */ lw     $t9, 0x0($t9)
/* 5ED0 */ lw     $t0, 0x0($t9)
/* 5ED4 */ lw     $t9, 0x24($t0)  # gDLL_newday[8]
/* 5ED8 */ jalr   $t9
/* 5EDC */ nop
/* 5EE0 */ lw     $gp, 0x18($sp)
/* 5EE4 */ bnez   $v0, .L6098
/* 5EE8 */ lw     $v1, 0x24($sp)
/* 5EEC */ b      .L6098
/* 5EF0 */ addiu  $v1, $zero, 0x1
.L5EF4:
/* 5EF4 */ lw     $t1, GOT_gDLL_newday($gp)
/* 5EF8 */ sw     $v1, 0x24($sp)
/* 5EFC */ addiu  $a0, $sp, 0x20
/* 5F00 */ lw     $t1, 0x0($t1)
/* 5F04 */ lw     $t2, 0x0($t1)
/* 5F08 */ lw     $t9, 0x24($t2)  # gDLL_newday[8]
/* 5F0C */ jalr   $t9
/* 5F10 */ nop
/* 5F14 */ lw     $gp, 0x18($sp)
/* 5F18 */ beqz   $v0, .L6098
/* 5F1C */ lw     $v1, 0x24($sp)
/* 5F20 */ b      .L6098
/* 5F24 */ addiu  $v1, $zero, 0x1
.L5F28:
/* 5F28 */ lw     $t4, GOT_bss($gp)
/* 5F2C */ lb     $t3, 0x63($a1)
/* 5F30 */ addiu  $t4, $t4, %lo(bss_138)
/* 5F34 */ addu   $t5, $t3, $t4
/* 5F38 */ lb     $t6, 0x0($t5)
/* 5F3C */ bnel   $t6, $zero, .L609C
/* 5F40 */ or     $v0, $v1, $zero
/* 5F44 */ b      .L6098
/* 5F48 */ addiu  $v1, $zero, 0x1
.L5F4C:
/* 5F4C */ lw     $t8, GOT_bss($gp)
/* 5F50 */ lb     $t7, 0x63($a1)
/* 5F54 */ addiu  $at, $zero, 0x1
/* 5F58 */ addiu  $t8, $t8, %lo(bss_138)
/* 5F5C */ addu   $t0, $t7, $t8
/* 5F60 */ lb     $t1, 0x0($t0)
/* 5F64 */ bnel   $t1, $at, .L609C
/* 5F68 */ or     $v0, $v1, $zero
/* 5F6C */ b      .L6098
/* 5F70 */ addiu  $v1, $zero, 0x1
.L5F74:
/* 5F74 */ lw     $t9, GOT_bss($gp)
/* 5F78 */ lb     $t2, 0x63($a1)
/* 5F7C */ addiu  $t9, $t9, %lo(bss_108)
/* 5F80 */ addu   $t3, $t2, $t9
/* 5F84 */ lb     $t4, 0x0($t3)
/* 5F88 */ bnel   $t4, $zero, .L609C
/* 5F8C */ or     $v0, $v1, $zero
/* 5F90 */ b      .L6098
/* 5F94 */ addiu  $v1, $zero, 0x1
.L5F98:
/* 5F98 */ lw     $t6, GOT_bss($gp)
/* 5F9C */ lb     $t5, 0x63($a1)
/* 5FA0 */ addiu  $t6, $t6, %lo(bss_108)
/* 5FA4 */ addu   $t7, $t5, $t6
/* 5FA8 */ lb     $t8, 0x0($t7)
/* 5FAC */ beql   $t8, $zero, .L609C
/* 5FB0 */ or     $v0, $v1, $zero
/* 5FB4 */ b      .L6098
/* 5FB8 */ addiu  $v1, $zero, 0x1
.L5FBC:
/* 5FBC */ lw     $t0, GOT_data($gp)
/* 5FC0 */ lh     $t0, %lo(data_14)($t0)
/* 5FC4 */ bgtzl  $t0, .L609C
/* 5FC8 */ or     $v0, $v1, $zero
/* 5FCC */ b      .L6098
/* 5FD0 */ addiu  $v1, $zero, 0x1
.L5FD4:
/* 5FD4 */ lw     $t1, GOT_data($gp)
/* 5FD8 */ lh     $t1, %lo(data_14)($t1)
/* 5FDC */ blezl  $t1, .L609C
/* 5FE0 */ or     $v0, $v1, $zero
/* 5FE4 */ b      .L6098
/* 5FE8 */ addiu  $v1, $zero, 0x1
.L5FEC:
/* 5FEC */ lw     $t2, GOT_data($gp)
/* 5FF0 */ lh     $t2, %lo(data_18)($t2)
/* 5FF4 */ bgtzl  $t2, .L609C
/* 5FF8 */ or     $v0, $v1, $zero
/* 5FFC */ b      .L6098
/* 6000 */ addiu  $v1, $zero, 0x1
.L6004:
/* 6004 */ lw     $t9, GOT_data($gp)
/* 6008 */ lh     $t9, %lo(data_18)($t9)
/* 600C */ blezl  $t9, .L609C
/* 6010 */ or     $v0, $v1, $zero
/* 6014 */ b      .L6098
/* 6018 */ addiu  $v1, $zero, 0x1
.L601C:
/* 601C */ lw     $t9, GOT_timerIsFinished($gp)
/* 6020 */ sw     $v1, 0x24($sp)
/* 6024 */ jalr   $t9
/* 6028 */ nop
/* 602C */ lw     $gp, 0x18($sp)
/* 6030 */ beqz   $v0, .L6098
/* 6034 */ lw     $v1, 0x24($sp)
/* 6038 */ b      .L6098
/* 603C */ addiu  $v1, $zero, 0x1
.L6040:
/* 6040 */ lw     $t9, GOT_timerIsFinished($gp)
/* 6044 */ sw     $v1, 0x24($sp)
/* 6048 */ jalr   $t9
/* 604C */ nop
/* 6050 */ lw     $gp, 0x18($sp)
/* 6054 */ bnez   $v0, .L6098
/* 6058 */ lw     $v1, 0x24($sp)
/* 605C */ b      .L6098
/* 6060 */ addiu  $v1, $zero, 0x1
.L6064:
/* 6064 */ lw     $t3, GOT_data($gp)
/* 6068 */ lb     $t3, %lo(data_28)($t3)
/* 606C */ beql   $t3, $zero, .L609C
/* 6070 */ or     $v0, $v1, $zero
/* 6074 */ b      .L6098
/* 6078 */ addiu  $v1, $zero, 0x1
.L607C:
/* 607C */ lw     $t4, GOT_data($gp)
/* 6080 */ lb     $t4, %lo(data_28)($t4)
/* 6084 */ bnel   $t4, $zero, .L609C
/* 6088 */ or     $v0, $v1, $zero
/* 608C */ b      .L6098
/* 6090 */ addiu  $v1, $zero, 0x1
.L6094:
/* 6094 */ addiu  $v1, $zero, 0x1
.L6098:
/* 6098 */ or     $v0, $v1, $zero
.L609C:
/* 609C */ lw     $ra, 0x1C($sp)
/* 60A0 */ addiu  $sp, $sp, 0x28
/* 60A4 */ jr     $ra
/* 60A8 */ nop

# Carries out the commands of an event: labels, jumps, conditions, bits and others.
glabel animseqRunCommands
/* 60AC */ lui    $gp, 0x0
/* 60B0 */ ori    $gp, $gp, 0x0
/* 60B4 */ nop
/* 60B8 */ addiu  $sp, $sp, -0x80
/* 60BC */ sw     $s7, 0x38($sp)
/* 60C0 */ sw     $s5, 0x30($sp)
/* 60C4 */ sw     $s2, 0x24($sp)
/* 60C8 */ or     $s2, $a2, $zero
/* 60CC */ or     $s5, $a0, $zero
/* 60D0 */ or     $s7, $a1, $zero
/* 60D4 */ sw     $ra, 0x44($sp)
/* 60D8 */ sw     $fp, 0x40($sp)
/* 60DC */ sw     $gp, 0x3C($sp)
/* 60E0 */ sw     $s6, 0x34($sp)
/* 60E4 */ sw     $s4, 0x2C($sp)
/* 60E8 */ sw     $s3, 0x28($sp)
/* 60EC */ sw     $s1, 0x20($sp)
/* 60F0 */ sw     $s0, 0x1C($sp)
/* 60F4 */ lh     $t6, 0x96($sp)
/* 60F8 */ sw     $zero, 0x6C($sp)
/* 60FC */ addiu  $s4, $zero, 0xA
/* 6100 */ blezl  $t6, .L65BC
/* 6104 */ or     $v0, $zero, $zero
/* 6108 */ sw     $a3, 0x4C($sp)
/* 610C */ lw     $fp, 0x70($sp)
/* 6110 */ lb     $s6, 0x9F($sp)
.L6114:
/* 6114 */ lw     $t7, 0x4C($sp)
/* 6118 */ addiu  $at, $zero, 0x2
/* 611C */ or     $a3, $zero, $zero
/* 6120 */ lw     $v0, 0x0($t7)
/* 6124 */ or     $a0, $s5, $zero
/* 6128 */ or     $a1, $s7, $zero
/* 612C */ sra    $s0, $v0, 6
/* 6130 */ sra    $s1, $v0, 16
/* 6134 */ andi   $t8, $s0, 0x3FF
/* 6138 */ andi   $t9, $s1, 0xFFFF
/* 613C */ andi   $s3, $v0, 0x3F
/* 6140 */ or     $s0, $t8, $zero
/* 6144 */ beq    $s3, $at, .L6154
/* 6148 */ or     $s1, $t9, $zero
/* 614C */ addiu  $at, $zero, 0x3
/* 6150 */ bne    $s3, $at, .L6170
.L6154:
/* 6154 */ andi   $t0, $s1, 0x8000
/* 6158 */ beqz   $t0, .L616C
/* 615C */ or     $fp, $s0, $zero
/* 6160 */ lui    $at, 0xFFFF
/* 6164 */ or     $t1, $s1, $at
/* 6168 */ or     $s1, $t1, $zero
.L616C:
/* 616C */ or     $s0, $zero, $zero
.L6170:
/* 6170 */ addiu  $at, $zero, 0x6
/* 6174 */ beq    $s3, $at, .L61A0
/* 6178 */ or     $a2, $s2, $zero
/* 617C */ addiu  $at, $zero, 0x7
/* 6180 */ beq    $s3, $at, .L61D4
/* 6184 */ addiu  $at, $zero, 0x8
/* 6188 */ beq    $s3, $at, .L62B8
/* 618C */ addiu  $at, $zero, 0x9
/* 6190 */ beq    $s3, $at, .L6370
/* 6194 */ nop
/* 6198 */ b      .L6350
/* 619C */ nop
.L61A0:
/* 61A0 */ lw     $t9, GOT_text($gp)
/* 61A4 */ sll    $t2, $s1, 8
/* 61A8 */ or     $a3, $t2, $s0
/* 61AC */ addiu  $t9, $t9, %lo(animseqDoAction)
/* 61B0 */ jalr   $t9
/* 61B4 */ sw     $s6, 0x10($sp)
/* 61B8 */ bnez   $v0, .L61C8
/* 61BC */ lw     $gp, 0x3C($sp)
/* 61C0 */ b      .L65BC
/* 61C4 */ addiu  $v0, $zero, 0x1
.L61C8:
/* 61C8 */ addiu  $a3, $zero, -0x1
/* 61CC */ b      .L6370
/* 61D0 */ or     $s0, $zero, $zero
.L61D4:
/* 61D4 */ beql   $s7, $s5, .L62B0
/* 61D8 */ addiu  $a3, $zero, -0x1
/* 61DC */ lw     $t3, GOT_data($gp)
/* 61E0 */ addiu  $at, $zero, 0x1
/* 61E4 */ or     $a0, $zero, $zero
/* 61E8 */ addiu  $t3, $t3, %lo(data_AC)
/* 61EC */ addu   $t4, $s0, $t3
/* 61F0 */ lb     $v0, 0x0($t4)
/* 61F4 */ addiu  $a1, $zero, 0x2
/* 61F8 */ or     $a2, $s5, $zero
/* 61FC */ beq    $v0, $at, .L6214
/* 6200 */ addiu  $at, $zero, 0x2
/* 6204 */ beq    $v0, $at, .L6244
/* 6208 */ or     $a0, $zero, $zero
/* 620C */ b      .L6284
/* 6210 */ or     $a0, $s7, $zero
.L6214:
/* 6214 */ lw     $t6, GOT_data($gp)
/* 6218 */ lw     $t9, GOT_objSendMessageToAll($gp)
/* 621C */ sll    $t5, $s0, 2
/* 6220 */ addiu  $t6, $t6, %lo(data_50)
/* 6224 */ addu   $t7, $t5, $t6
/* 6228 */ lw     $a3, 0x0($t7)
/* 622C */ jalr   $t9
/* 6230 */ sw     $s5, 0x10($sp)
/* 6234 */ lw     $gp, 0x3C($sp)
/* 6238 */ addiu  $a3, $zero, -0x1
/* 623C */ b      .L6370
/* 6240 */ or     $s0, $zero, $zero
.L6244:
/* 6244 */ lw     $t9, GOT_data($gp)
/* 6248 */ sll    $t8, $s0, 2
/* 624C */ lui    $a1, 0x4416
/* 6250 */ addiu  $t9, $t9, %lo(data_50)
/* 6254 */ addu   $t0, $t8, $t9
/* 6258 */ lw     $t9, GOT_objSendMessageInRange($gp)
/* 625C */ lw     $t1, 0x0($t0)
/* 6260 */ sw     $s5, 0x14($sp)
/* 6264 */ addiu  $a2, $zero, 0x2
/* 6268 */ or     $a3, $s5, $zero
/* 626C */ jalr   $t9
/* 6270 */ sw     $t1, 0x10($sp)
/* 6274 */ lw     $gp, 0x3C($sp)
/* 6278 */ addiu  $a3, $zero, -0x1
/* 627C */ b      .L6370
/* 6280 */ or     $s0, $zero, $zero
.L6284:
/* 6284 */ lw     $t3, GOT_data($gp)
/* 6288 */ lw     $t9, GOT_objSendMessage($gp)
/* 628C */ sll    $t2, $s0, 2
/* 6290 */ addiu  $t3, $t3, %lo(data_50)
/* 6294 */ addu   $t4, $t2, $t3
/* 6298 */ lw     $a1, 0x0($t4)
/* 629C */ or     $a2, $s5, $zero
/* 62A0 */ jalr   $t9
/* 62A4 */ or     $a3, $zero, $zero
/* 62A8 */ lw     $gp, 0x3C($sp)
/* 62AC */ addiu  $a3, $zero, -0x1
.L62B0:
/* 62B0 */ b      .L6370
/* 62B4 */ or     $s0, $zero, $zero
.L62B8:
/* 62B8 */ bnez   $s6, .L6370
/* 62BC */ or     $a1, $zero, $zero
/* 62C0 */ addiu  $a2, $zero, -0x1
/* 62C4 */ or     $v1, $zero, $zero
/* 62C8 */ or     $a0, $s2, $zero
.L62CC:
/* 62CC */ lbu    $v0, 0x138($a0)
/* 62D0 */ bne    $s0, $v0, .L62DC
/* 62D4 */ nop
/* 62D8 */ addiu  $a1, $zero, 0x1
.L62DC:
/* 62DC */ bnel   $v0, $zero, .L62EC
/* 62E0 */ addiu  $v1, $v1, 0x1
/* 62E4 */ or     $a2, $v1, $zero
/* 62E8 */ addiu  $v1, $v1, 0x1
.L62EC:
/* 62EC */ bne    $v1, $s4, .L62CC
/* 62F0 */ addiu  $a0, $a0, 0x1
/* 62F4 */ bnez   $a1, .L633C
/* 62F8 */ addiu  $at, $zero, -0x1
/* 62FC */ beq    $a2, $at, .L633C
/* 6300 */ addu   $t5, $s2, $a2
/* 6304 */ lw     $t9, GOT_text($gp)
/* 6308 */ sb     $s0, 0x138($t5)
/* 630C */ sw     $a3, 0x64($sp)
/* 6310 */ addiu  $t9, $t9, %lo(animseqFindLabel)
/* 6314 */ sw     $a2, 0x60($sp)
/* 6318 */ or     $a0, $s2, $zero
/* 631C */ jalr   $t9
/* 6320 */ or     $a1, $s1, $zero
/* 6324 */ lw     $a2, 0x60($sp)
/* 6328 */ lw     $gp, 0x3C($sp)
/* 632C */ lw     $a3, 0x64($sp)
/* 6330 */ sll    $t6, $a2, 1
/* 6334 */ addu   $t7, $s2, $t6
/* 6338 */ sh     $v0, 0x124($t7)
.L633C:
/* 633C */ addiu  $at, $zero, -0x1
/* 6340 */ bne    $a2, $at, .L6370
/* 6344 */ nop
/* 6348 */ b      .L6370
/* 634C */ nop
.L6350:
/* 6350 */ lw     $t9, GOT_text($gp)
/* 6354 */ or     $a0, $s0, $zero
/* 6358 */ or     $a1, $s2, $zero
/* 635C */ addiu  $t9, $t9, %lo(animseqCheckCondition)
/* 6360 */ jalr   $t9
/* 6364 */ lw     $a2, 0x4C($s5)
/* 6368 */ lw     $gp, 0x3C($sp)
/* 636C */ or     $a3, $v0, $zero
.L6370:
/* 6370 */ blez   $a3, .L6594
/* 6374 */ lb     $t8, 0x9B($sp)
/* 6378 */ bnel   $t8, $zero, .L6598
/* 637C */ lw     $t1, 0x4C($sp)
/* 6380 */ addiu  $t9, $s3, -0x1
/* 6384 */ sltiu  $at, $t9, 0xA
/* 6388 */ beql   $at, $zero, .L6598
/* 638C */ lw     $t1, 0x4C($sp)
/* 6390 */ lw     $at, GOT_ro($gp)
/* 6394 */ sll    $t9, $t9, 2
/* 6398 */ addu   $at, $at, $t9
/* 639C */ lw     $t9, %lo(jtbl_26C)($at)
/* 63A0 */ addu   $t9, $t9, $gp
/* 63A4 */ jr     $t9
/* 63A8 */ nop
.L63AC:
/* 63AC */ bnel   $s6, $zero, .L6598
/* 63B0 */ lw     $t1, 0x4C($sp)
/* 63B4 */ lw     $a2, GOT_bss($gp)
/* 63B8 */ addiu  $t1, $zero, 0x1
/* 63BC */ addiu  $a2, $a2, %lo(bss_33)
/* 63C0 */ lb     $t0, 0x0($a2)
/* 63C4 */ bnez   $t0, .L63DC
/* 63C8 */ nop
/* 63CC */ sb     $t1, 0x0($a2)
/* 63D0 */ sh     $s1, 0x64($s2)
/* 63D4 */ lh     $t2, 0x64($s2)
/* 63D8 */ sh     $t2, 0x66($s2)
.L63DC:
/* 63DC */ b      .L65BC
/* 63E0 */ addiu  $v0, $zero, 0x1
.L63E4:
/* 63E4 */ bnel   $s6, $zero, .L6598
/* 63E8 */ lw     $t1, 0x4C($sp)
/* 63EC */ lw     $a2, GOT_bss($gp)
/* 63F0 */ addiu  $t4, $zero, 0x1
/* 63F4 */ addiu  $a2, $a2, %lo(bss_33)
/* 63F8 */ lb     $t3, 0x0($a2)
/* 63FC */ bnez   $t3, .L642C
/* 6400 */ nop
/* 6404 */ lw     $t9, GOT_text($gp)
/* 6408 */ sb     $t4, 0x0($a2)
/* 640C */ or     $a0, $s2, $zero
/* 6410 */ addiu  $t9, $t9, %lo(animseqFindLabel)
/* 6414 */ jalr   $t9
/* 6418 */ or     $a1, $s1, $zero
/* 641C */ lw     $gp, 0x3C($sp)
/* 6420 */ sh     $v0, 0x64($s2)
/* 6424 */ lh     $t5, 0x64($s2)
/* 6428 */ sh     $t5, 0x66($s2)
.L642C:
/* 642C */ b      .L65BC
/* 6430 */ addiu  $v0, $zero, 0x1
.L6434:
/* 6434 */ sltiu  $at, $fp, 0x7
/* 6438 */ beql   $at, $zero, .L6598
/* 643C */ lw     $t1, 0x4C($sp)
/* 6440 */ lw     $at, GOT_ro($gp)
/* 6444 */ sll    $t6, $fp, 2
/* 6448 */ addu   $at, $at, $t6
/* 644C */ lw     $t6, %lo(jtbl_294)($at)
/* 6450 */ addu   $t6, $t6, $gp
/* 6454 */ jr     $t6
/* 6458 */ nop
.L645C:
/* 645C */ lui    $t7, 0xBC00
/* 6460 */ lh     $v0, 0x0($t7)
/* 6464 */ lui    $t9, 0xBC00
/* 6468 */ lh     $t0, 0x2($t9)
/* 646C */ lui    $at, 0x4C53
/* 6470 */ sll    $t8, $v0, 16
/* 6474 */ ori    $at, $at, 0x4653
/* 6478 */ or     $v0, $t8, $t0
/* 647C */ beq    $v0, $at, .L64A8
/* 6480 */ lui    $at, 0x4D50
/* 6484 */ ori    $at, $at, 0x4653
/* 6488 */ beql   $v0, $at, .L64AC
/* 648C */ lbu    $v0, 0x98($s2)
/* 6490 */ lw     $t9, GOT_bzero($gp)
/* 6494 */ or     $a0, $s7, $zero
/* 6498 */ lui    $a1, 0x10
/* 649C */ jalr   $t9
/* 64A0 */ nop
/* 64A4 */ lw     $gp, 0x3C($sp)
.L64A8:
/* 64A8 */ lbu    $v0, 0x98($s2)
.L64AC:
/* 64AC */ sb     $s1, 0x8D($s2)
/* 64B0 */ slti   $at, $v0, 0xA
/* 64B4 */ beqz   $at, .L6594
/* 64B8 */ addu   $t1, $s2, $v0
/* 64BC */ sb     $s1, 0x8E($t1)
/* 64C0 */ lbu    $t2, 0x98($s2)
/* 64C4 */ addiu  $t3, $t2, 0x1
/* 64C8 */ b      .L6594
/* 64CC */ sb     $t3, 0x98($s2)
.L64D0:
/* 64D0 */ b      .L6594
/* 64D4 */ sh     $s1, 0x6C($s2)
.L64D8:
/* 64D8 */ lw     $at, GOT_data($gp)
/* 64DC */ b      .L6594
/* 64E0 */ sh     $s1, %lo(data_14)($at)
.L64E4:
/* 64E4 */ lw     $at, GOT_data($gp)
/* 64E8 */ b      .L6594
/* 64EC */ sh     $s1, %lo(data_18)($at)
.L64F0:
/* 64F0 */ lw     $t5, GOT_bss($gp)
/* 64F4 */ lb     $t4, 0x63($s2)
/* 64F8 */ addiu  $t5, $t5, %lo(bss_138)
/* 64FC */ addu   $t6, $t4, $t5
/* 6500 */ b      .L6594
/* 6504 */ sb     $s1, 0x0($t6)
.L6508:
/* 6508 */ lw     $t9, GOT_bitTableSet($gp)
/* 650C */ lh     $a0, 0x76($s2)
/* 6510 */ sltu   $a1, $zero, $s1
/* 6514 */ jalr   $t9
/* 6518 */ nop
/* 651C */ b      .L6594
/* 6520 */ lw     $gp, 0x3C($sp)
.L6524:
/* 6524 */ bnel   $s6, $zero, .L6598
/* 6528 */ lw     $t1, 0x4C($sp)
/* 652C */ beqz   $fp, .L6544
/* 6530 */ addiu  $at, $zero, 0x1
/* 6534 */ beql   $fp, $at, .L6598
/* 6538 */ lw     $t1, 0x4C($sp)
/* 653C */ b      .L6598
/* 6540 */ lw     $t1, 0x4C($sp)
.L6544:
/* 6544 */ lh     $t7, 0x6C($s2)
/* 6548 */ addu   $t8, $t7, $s1
/* 654C */ b      .L6594
/* 6550 */ sh     $t8, 0x6C($s2)
.L6554:
/* 6554 */ bnez   $s6, .L6594
/* 6558 */ lh     $v1, 0x92($sp)
/* 655C */ lw     $a2, GOT_bss($gp)
/* 6560 */ addiu  $t9, $s0, 0x1
/* 6564 */ sh     $v1, 0x64($s2)
/* 6568 */ sh     $v1, 0x66($s2)
/* 656C */ sb     $t9, 0x88($s2)
/* 6570 */ addiu  $t0, $zero, 0x1
/* 6574 */ addiu  $a2, $a2, %lo(bss_33)
/* 6578 */ sb     $t0, 0x0($a2)
/* 657C */ b      .L65BC
/* 6580 */ addiu  $v0, $zero, 0x1
.L6584:
/* 6584 */ bnel   $s6, $zero, .L6598
/* 6588 */ lw     $t1, 0x4C($sp)
/* 658C */ b      .L65BC
/* 6590 */ or     $v0, $zero, $zero
.L6594:
/* 6594 */ lw     $t1, 0x4C($sp)
.L6598:
/* 6598 */ lw     $v0, 0x6C($sp)
/* 659C */ lh     $t3, 0x96($sp)
/* 65A0 */ addiu  $t2, $t1, 0x4
/* 65A4 */ addiu  $v0, $v0, 0x1
/* 65A8 */ sw     $v0, 0x6C($sp)
/* 65AC */ bne    $v0, $t3, .L6114
/* 65B0 */ sw     $t2, 0x4C($sp)
/* 65B4 */ sw     $fp, 0x70($sp)
/* 65B8 */ or     $v0, $zero, $zero
.L65BC:
/* 65BC */ lw     $ra, 0x44($sp)
/* 65C0 */ lw     $s0, 0x1C($sp)
/* 65C4 */ lw     $s1, 0x20($sp)
/* 65C8 */ lw     $s2, 0x24($sp)
/* 65CC */ lw     $s3, 0x28($sp)
/* 65D0 */ lw     $s4, 0x2C($sp)
/* 65D4 */ lw     $s5, 0x30($sp)
/* 65D8 */ lw     $s6, 0x34($sp)
/* 65DC */ lw     $s7, 0x38($sp)
/* 65E0 */ lw     $fp, 0x40($sp)
/* 65E4 */ jr     $ra
/* 65E8 */ addiu  $sp, $sp, 0x80

# Sets four values for the camera of the sequence.
# export 19
glabel animseqSetCamera
/* 65EC */ lui    $gp, 0x0
/* 65F0 */ ori    $gp, $gp, 0x0
/* 65F4 */ nop
/* 65F8 */ lw     $at, GOT_bss($gp)
/* 65FC */ sw     $a0, %lo(bss_8C)($at)
/* 6600 */ lw     $at, GOT_bss($gp)
/* 6604 */ sw     $a1, %lo(bss_90)($at)
/* 6608 */ lw     $at, GOT_bss($gp)
/* 660C */ sw     $a2, %lo(bss_94)($at)
/* 6610 */ lw     $at, GOT_bss($gp)
/* 6614 */ sw     $a3, %lo(bss_98)($at)
/* 6618 */ jr     $ra
/* 661C */ nop

# Command 6 of an event: a long list of actions by number.
glabel animseqDoAction
/* 6620 */ lui    $gp, 0x0
/* 6624 */ ori    $gp, $gp, 0x0
/* 6628 */ nop
/* 662C */ addiu  $sp, $sp, -0x58
/* 6630 */ sw     $ra, 0x24($sp)
/* 6634 */ sw     $gp, 0x20($sp)
/* 6638 */ sw     $a0, 0x58($sp)
/* 663C */ sw     $a1, 0x5C($sp)
/* 6640 */ sw     $a2, 0x60($sp)
/* 6644 */ andi   $t9, $a3, 0xFF
/* 6648 */ sra    $t6, $a3, 8
/* 664C */ addiu  $t0, $t9, -0x2
/* 6650 */ andi   $t7, $t6, 0xFF
/* 6654 */ sltiu  $at, $t0, 0x24
/* 6658 */ sw     $t7, 0x54($sp)
/* 665C */ beqz   $at, .L6B78
/* 6660 */ sw     $t9, 0x34($sp)
/* 6664 */ lw     $at, GOT_ro($gp)
/* 6668 */ sll    $t0, $t0, 2
/* 666C */ addu   $at, $at, $t0
/* 6670 */ lw     $t0, %lo(jtbl_2B0)($at)
/* 6674 */ addu   $t0, $t0, $gp
/* 6678 */ jr     $t0
/* 667C */ nop
.L6680:
/* 6680 */ lb     $t1, 0x6B($sp)
/* 6684 */ addiu  $t2, $zero, 0x19
/* 6688 */ addiu  $t3, $zero, 0x15
/* 668C */ beql   $t1, $zero, .L66A4
/* 6690 */ lw     $t4, 0x60($sp)
/* 6694 */ lw     $a0, GOT_bss($gp)
/* 6698 */ b      .L6B80
/* 669C */ addiu  $a0, $a0, %lo(bss_3A8)
/* 66A0 */ lw     $t4, 0x60($sp)
.L66A4:
/* 66A4 */ sw     $t2, 0x4C($sp)
/* 66A8 */ sw     $t3, 0x50($sp)
/* 66AC */ lw     $t5, 0x28($t4)
/* 66B0 */ lw     $t6, 0x58($sp)
/* 66B4 */ addiu  $t7, $zero, 0x2
/* 66B8 */ bgez   $t5, .L6778
/* 66BC */ nop
/* 66C0 */ lw     $t9, GOT_gDLL_curves($gp)
/* 66C4 */ lw     $t8, 0x54($sp)
/* 66C8 */ lwc1   $f12, 0xC($t6)
/* 66CC */ lw     $t9, 0x0($t9)
/* 66D0 */ lwc1   $f14, 0x10($t6)
/* 66D4 */ lw     $a2, 0x14($t6)
/* 66D8 */ sw     $t7, 0x10($sp)
/* 66DC */ sw     $t8, 0x14($sp)
/* 66E0 */ lw     $t0, 0x0($t9)
/* 66E4 */ addiu  $a3, $sp, 0x4C
/* 66E8 */ lw     $t9, 0x14($t0)  # gDLL_curves[4]
/* 66EC */ jalr   $t9
/* 66F0 */ nop
/* 66F4 */ lw     $t1, 0x60($sp)
/* 66F8 */ lw     $gp, 0x20($sp)
/* 66FC */ bltz   $v0, .L6778
/* 6700 */ sw     $v0, 0x28($t1)
/* 6704 */ lw     $a0, 0x2C($t1)
/* 6708 */ beqz   $a0, .L6728
/* 670C */ nop
/* 6710 */ lw     $t9, GOT_mmFree($gp)
/* 6714 */ jalr   $t9
/* 6718 */ nop
/* 671C */ lw     $t2, 0x60($sp)
/* 6720 */ lw     $gp, 0x20($sp)
/* 6724 */ sw     $zero, 0x2C($t2)
.L6728:
/* 6728 */ lw     $t9, GOT_mmAlloc($gp)
/* 672C */ addiu  $a0, $zero, 0x2C
/* 6730 */ addiu  $a1, $zero, 0x11
/* 6734 */ jalr   $t9
/* 6738 */ or     $a2, $zero, $zero
/* 673C */ lw     $t3, 0x60($sp)
/* 6740 */ lw     $gp, 0x20($sp)
/* 6744 */ beqz   $v0, .L676C
/* 6748 */ sw     $v0, 0x2C($t3)
/* 674C */ lw     $t9, GOT_text($gp)
/* 6750 */ or     $a0, $v0, $zero
/* 6754 */ lw     $a1, 0x28($t3)
/* 6758 */ addiu  $t9, $t9, %lo(animseqPathInit)
/* 675C */ jalr   $t9
/* 6760 */ nop
/* 6764 */ b      .L6778
/* 6768 */ lw     $gp, 0x20($sp)
.L676C:
/* 676C */ lw     $t5, 0x60($sp)
/* 6770 */ addiu  $t4, $zero, -0x1
/* 6774 */ sw     $t4, 0x28($t5)
.L6778:
/* 6778 */ lw     $a0, GOT_bss($gp)
/* 677C */ b      .L6B80
/* 6780 */ addiu  $a0, $a0, %lo(bss_3A8)
.L6784:
/* 6784 */ lb     $t6, 0x6B($sp)
/* 6788 */ lw     $t7, 0x60($sp)
/* 678C */ beql   $t6, $zero, .L67A4
/* 6790 */ lbu    $t8, 0x8C($t7)
/* 6794 */ lw     $a0, GOT_bss($gp)
/* 6798 */ b      .L6B80
/* 679C */ addiu  $a0, $a0, %lo(bss_3A8)
/* 67A0 */ lbu    $t8, 0x8C($t7)
.L67A4:
/* 67A4 */ lw     $a0, GOT_bss($gp)
/* 67A8 */ ori    $t0, $t8, 0x1
/* 67AC */ sb     $t0, 0x8C($t7)
/* 67B0 */ b      .L6B80
/* 67B4 */ addiu  $a0, $a0, %lo(bss_3A8)
.L67B8:
/* 67B8 */ lb     $t9, 0x6B($sp)
/* 67BC */ lw     $t1, 0x60($sp)
/* 67C0 */ beqz   $t9, .L67D4
/* 67C4 */ nop
/* 67C8 */ lw     $a0, GOT_bss($gp)
/* 67CC */ b      .L6B80
/* 67D0 */ addiu  $a0, $a0, %lo(bss_3A8)
.L67D4:
/* 67D4 */ lw     $a0, GOT_bss($gp)
/* 67D8 */ lb     $t2, 0x63($t1)
/* 67DC */ addiu  $a0, $a0, %lo(bss_3A8)
/* 67E0 */ addu   $v0, $a0, $t2
/* 67E4 */ lbu    $v1, 0x0($v0)
/* 67E8 */ andi   $t3, $v1, 0x10
/* 67EC */ beqz   $t3, .L6800
/* 67F0 */ ori    $t5, $v1, 0x10
/* 67F4 */ andi   $t4, $v1, 0xFFEF
/* 67F8 */ b      .L6B80
/* 67FC */ sb     $t4, 0x0($v0)
.L6800:
/* 6800 */ b      .L6B80
/* 6804 */ sb     $t5, 0x0($v0)
.L6808:
/* 6808 */ lb     $t6, 0x6B($sp)
/* 680C */ beql   $t6, $zero, .L6824
/* 6810 */ lw     $t8, 0x60($sp)
/* 6814 */ lw     $a0, GOT_bss($gp)
/* 6818 */ b      .L6B80
/* 681C */ addiu  $a0, $a0, %lo(bss_3A8)
/* 6820 */ lw     $t8, 0x60($sp)
.L6824:
/* 6824 */ lw     $t7, GOT_bss($gp)
/* 6828 */ lb     $t0, 0x63($t8)
/* 682C */ addiu  $t7, $t7, %lo(bss_198)
/* 6830 */ addu   $t9, $t0, $t7
/* 6834 */ lb     $t1, 0x0($t9)
/* 6838 */ bnez   $t1, .L6864
/* 683C */ nop
/* 6840 */ lw     $t2, GOT_gDLL_screenfade($gp)
/* 6844 */ lw     $a0, 0x54($sp)
/* 6848 */ addiu  $a1, $zero, 0x1
/* 684C */ lw     $t2, 0x0($t2)
/* 6850 */ lw     $t3, 0x0($t2)
/* 6854 */ lw     $t9, 0x8($t3)  # gDLL_screenfade[1]
/* 6858 */ jalr   $t9
/* 685C */ nop
/* 6860 */ lw     $gp, 0x20($sp)
.L6864:
/* 6864 */ lw     $a0, GOT_bss($gp)
/* 6868 */ b      .L6B80
/* 686C */ addiu  $a0, $a0, %lo(bss_3A8)
.L6870:
/* 6870 */ lb     $t4, 0x6B($sp)
/* 6874 */ lw     $t5, 0x60($sp)
/* 6878 */ beqz   $t4, .L688C
/* 687C */ nop
/* 6880 */ lw     $a0, GOT_bss($gp)
/* 6884 */ b      .L6B80
/* 6888 */ addiu  $a0, $a0, %lo(bss_3A8)
.L688C:
/* 688C */ lw     $t8, GOT_bss($gp)
/* 6890 */ lb     $t6, 0x63($t5)
/* 6894 */ addiu  $t8, $t8, %lo(bss_198)
/* 6898 */ addu   $t0, $t6, $t8
/* 689C */ lb     $t7, 0x0($t0)
/* 68A0 */ bnez   $t7, .L68CC
/* 68A4 */ nop
/* 68A8 */ lw     $t1, GOT_gDLL_screenfade($gp)
/* 68AC */ lw     $a0, 0x54($sp)
/* 68B0 */ addiu  $a1, $zero, 0x1
/* 68B4 */ lw     $t1, 0x0($t1)
/* 68B8 */ lw     $t2, 0x0($t1)
/* 68BC */ lw     $t9, 0xC($t2)  # gDLL_screenfade[2]
/* 68C0 */ jalr   $t9
/* 68C4 */ nop
/* 68C8 */ lw     $gp, 0x20($sp)
.L68CC:
/* 68CC */ lw     $a0, GOT_bss($gp)
/* 68D0 */ b      .L6B80
/* 68D4 */ addiu  $a0, $a0, %lo(bss_3A8)
.L68D8:
/* 68D8 */ lw     $a1, 0x54($sp)
/* 68DC */ lw     $t9, GOT_animseqSetCamera($gp)
/* 68E0 */ addiu  $a0, $zero, 0x59
/* 68E4 */ andi   $t3, $a1, 0x7F
/* 68E8 */ or     $a1, $t3, $zero
/* 68EC */ addiu  $a2, $zero, 0x1
/* 68F0 */ jalr   $t9
/* 68F4 */ addiu  $a3, $zero, 0x78
/* 68F8 */ lw     $gp, 0x20($sp)
/* 68FC */ lw     $a0, GOT_bss($gp)
/* 6900 */ b      .L6B80
/* 6904 */ addiu  $a0, $a0, %lo(bss_3A8)
.L6908:
/* 6908 */ lb     $t4, 0x6B($sp)
/* 690C */ lw     $t6, 0x5C($sp)
/* 6910 */ beql   $t4, $zero, .L6928
/* 6914 */ lw     $t8, 0x50($t6)
/* 6918 */ lw     $a0, GOT_bss($gp)
/* 691C */ b      .L6B80
/* 6920 */ addiu  $a0, $a0, %lo(bss_3A8)
/* 6924 */ lw     $t8, 0x50($t6)
.L6928:
/* 6928 */ lw     $t5, 0x54($sp)
/* 692C */ lb     $t0, 0x5D($t8)
/* 6930 */ slt    $at, $t5, $t0
/* 6934 */ beqz   $at, .L697C
/* 6938 */ nop
/* 693C */ lh     $t7, 0x44($t6)
/* 6940 */ addiu  $at, $zero, 0x1
/* 6944 */ bne    $t7, $at, .L6964
/* 6948 */ nop
/* 694C */ lb     $t1, 0xAD($t6)
/* 6950 */ addiu  $at, $zero, 0x2
/* 6954 */ bne    $t1, $at, .L6964
/* 6958 */ nop
/* 695C */ b      .L6EAC
/* 6960 */ addiu  $v0, $zero, 0x1
.L6964:
/* 6964 */ lw     $t9, GOT_objSetModelNo($gp)
/* 6968 */ lw     $a0, 0x5C($sp)
/* 696C */ lw     $a1, 0x54($sp)
/* 6970 */ jalr   $t9
/* 6974 */ nop
/* 6978 */ lw     $gp, 0x20($sp)
.L697C:
/* 697C */ lw     $a0, GOT_bss($gp)
/* 6980 */ b      .L6B80
/* 6984 */ addiu  $a0, $a0, %lo(bss_3A8)
.L6988:
/* 6988 */ lw     $t2, 0x5C($sp)
/* 698C */ addiu  $at, $zero, 0x1
/* 6990 */ lh     $t9, 0x44($t2)
/* 6994 */ bne    $t9, $at, .L69BC
/* 6998 */ nop
/* 699C */ lw     $t3, 0x68($t2)
/* 69A0 */ or     $a0, $t2, $zero
/* 69A4 */ lw     $a1, 0x54($sp)
/* 69A8 */ lw     $t4, 0x0($t3)
/* 69AC */ lw     $t9, 0x74($t4)
/* 69B0 */ jalr   $t9
/* 69B4 */ nop
/* 69B8 */ lw     $gp, 0x20($sp)
.L69BC:
/* 69BC */ lw     $a0, GOT_bss($gp)
/* 69C0 */ b      .L6B80
/* 69C4 */ addiu  $a0, $a0, %lo(bss_3A8)
.L69C8:
/* 69C8 */ lw     $t8, 0x5C($sp)
/* 69CC */ addiu  $at, $zero, 0x1
/* 69D0 */ lh     $t5, 0x44($t8)
/* 69D4 */ bne    $t5, $at, .L69FC
/* 69D8 */ nop
/* 69DC */ lw     $t0, 0x68($t8)
/* 69E0 */ or     $a0, $t8, $zero
/* 69E4 */ lw     $a1, 0x54($sp)
/* 69E8 */ lw     $t7, 0x0($t0)
/* 69EC */ lw     $t9, 0x78($t7)
/* 69F0 */ jalr   $t9
/* 69F4 */ nop
/* 69F8 */ lw     $gp, 0x20($sp)
.L69FC:
/* 69FC */ lw     $a0, GOT_bss($gp)
/* 6A00 */ b      .L6B80
/* 6A04 */ addiu  $a0, $a0, %lo(bss_3A8)
.L6A08:
/* 6A08 */ lw     $t9, GOT_animseqSetCamera($gp)
/* 6A0C */ addiu  $a0, $zero, 0x54
/* 6A10 */ addiu  $a1, $zero, 0x4
/* 6A14 */ or     $a2, $zero, $zero
/* 6A18 */ jalr   $t9
/* 6A1C */ or     $a3, $zero, $zero
/* 6A20 */ lw     $gp, 0x20($sp)
/* 6A24 */ lw     $a0, GOT_bss($gp)
/* 6A28 */ b      .L6B80
/* 6A2C */ addiu  $a0, $a0, %lo(bss_3A8)
.L6A30:
/* 6A30 */ lw     $t6, 0x60($sp)
/* 6A34 */ lw     $a0, GOT_bss($gp)
/* 6A38 */ lh     $t1, 0x7A($t6)
/* 6A3C */ lbu    $t0, 0x142($t6)
/* 6A40 */ addiu  $a0, $a0, %lo(bss_3A8)
/* 6A44 */ ori    $t2, $t1, 0x400
/* 6A48 */ sh     $t2, 0x7A($t6)
/* 6A4C */ lw     $t4, 0x54($sp)
/* 6A50 */ andi   $t7, $t0, 0xFF0F
/* 6A54 */ sll    $t5, $t4, 4
/* 6A58 */ andi   $t8, $t5, 0xF0
/* 6A5C */ or     $t9, $t8, $t7
/* 6A60 */ b      .L6B80
/* 6A64 */ sb     $t9, 0x142($t6)
.L6A68:
/* 6A68 */ lw     $t1, 0x60($sp)
/* 6A6C */ lw     $a0, GOT_bss($gp)
/* 6A70 */ lh     $t2, 0x7A($t1)
/* 6A74 */ lbu    $t4, 0x142($t1)
/* 6A78 */ addiu  $a0, $a0, %lo(bss_3A8)
/* 6A7C */ andi   $t3, $t2, 0xFBFF
/* 6A80 */ andi   $t5, $t4, 0xFF0F
/* 6A84 */ sh     $t3, 0x7A($t1)
/* 6A88 */ b      .L6B80
/* 6A8C */ sb     $t5, 0x142($t1)
.L6A90:
/* 6A90 */ lw     $t9, GOT_trackGetLayer($gp)
/* 6A94 */ jalr   $t9
/* 6A98 */ nop
/* 6A9C */ lw     $gp, 0x20($sp)
/* 6AA0 */ lw     $t0, 0x5C($sp)
/* 6AA4 */ or     $a2, $zero, $zero
/* 6AA8 */ lw     $t8, GOT_gDLL_gameplay($gp)
/* 6AAC */ or     $a3, $v0, $zero
/* 6AB0 */ addiu  $a0, $t0, 0xC
/* 6AB4 */ lw     $t8, 0x0($t8)
/* 6AB8 */ lh     $a1, 0x0($t0)
/* 6ABC */ lw     $t7, 0x0($t8)
/* 6AC0 */ lw     $t9, 0x1C($t7)  # gDLL_gameplay[6]
/* 6AC4 */ jalr   $t9
/* 6AC8 */ nop
/* 6ACC */ lw     $gp, 0x20($sp)
/* 6AD0 */ lw     $a0, GOT_bss($gp)
/* 6AD4 */ b      .L6B80
/* 6AD8 */ addiu  $a0, $a0, %lo(bss_3A8)
.L6ADC:
/* 6ADC */ lw     $t9, GOT_trackGetLayer($gp)
/* 6AE0 */ jalr   $t9
/* 6AE4 */ nop
/* 6AE8 */ lw     $gp, 0x20($sp)
/* 6AEC */ or     $a0, $zero, $zero
/* 6AF0 */ or     $a1, $zero, $zero
/* 6AF4 */ lw     $t6, GOT_gDLL_gameplay($gp)
/* 6AF8 */ addiu  $a2, $zero, 0x1
/* 6AFC */ or     $a3, $v0, $zero
/* 6B00 */ lw     $t6, 0x0($t6)
/* 6B04 */ lw     $t2, 0x0($t6)
/* 6B08 */ lw     $t9, 0x1C($t2)  # gDLL_gameplay[6]
/* 6B0C */ jalr   $t9
/* 6B10 */ nop
/* 6B14 */ lw     $gp, 0x20($sp)
/* 6B18 */ lw     $a0, GOT_bss($gp)
/* 6B1C */ b      .L6B80
/* 6B20 */ addiu  $a0, $a0, %lo(bss_3A8)
.L6B24:
/* 6B24 */ lw     $t9, GOT_objGetPlayer($gp)
/* 6B28 */ jalr   $t9
/* 6B2C */ nop
/* 6B30 */ lw     $gp, 0x20($sp)
/* 6B34 */ sw     $v0, 0x38($sp)
/* 6B38 */ lw     $t9, GOT_objGetPlayer($gp)
/* 6B3C */ jalr   $t9
/* 6B40 */ nop
/* 6B44 */ lw     $t3, 0x38($sp)
/* 6B48 */ lw     $gp, 0x20($sp)
/* 6B4C */ or     $a0, $v0, $zero
/* 6B50 */ lw     $t4, 0x68($t3)
/* 6B54 */ lw     $a1, 0x54($sp)
/* 6B58 */ lw     $t5, 0x0($t4)
/* 6B5C */ lw     $t9, 0x118($t5)
/* 6B60 */ jalr   $t9
/* 6B64 */ nop
/* 6B68 */ lw     $gp, 0x20($sp)
/* 6B6C */ lw     $a0, GOT_bss($gp)
/* 6B70 */ b      .L6B80
/* 6B74 */ addiu  $a0, $a0, %lo(bss_3A8)
.L6B78:
/* 6B78 */ lw     $a0, GOT_bss($gp)
/* 6B7C */ addiu  $a0, $a0, %lo(bss_3A8)
.L6B80:
/* 6B80 */ lw     $t1, 0x34($sp)
/* 6B84 */ sltiu  $at, $t1, 0x21
/* 6B88 */ beql   $at, $zero, .L6EAC
/* 6B8C */ addiu  $v0, $zero, 0x1
/* 6B90 */ lw     $at, GOT_ro($gp)
/* 6B94 */ sll    $t1, $t1, 2
/* 6B98 */ addu   $at, $at, $t1
/* 6B9C */ lw     $t1, %lo(jtbl_340)($at)
/* 6BA0 */ addu   $t1, $t1, $gp
/* 6BA4 */ jr     $t1
/* 6BA8 */ nop
.L6BAC:
/* 6BAC */ lw     $at, GOT_bss($gp)
/* 6BB0 */ addiu  $t0, $zero, 0x1
/* 6BB4 */ or     $v0, $zero, $zero
/* 6BB8 */ b      .L6EAC
/* 6BBC */ sb     $t0, %lo(bss_A4)($at)
.L6BC0:
/* 6BC0 */ lw     $t8, GOT_gDLL_amsfx($gp)
/* 6BC4 */ lw     $a0, 0x5C($sp)
/* 6BC8 */ lw     $t8, 0x0($t8)
/* 6BCC */ lw     $t7, 0x0($t8)
/* 6BD0 */ lw     $t9, 0x8($t7)  # gDLL_amsfx[1]
/* 6BD4 */ jalr   $t9
/* 6BD8 */ nop
/* 6BDC */ b      .L6EA8
/* 6BE0 */ lw     $gp, 0x20($sp)
.L6BE4:
/* 6BE4 */ lw     $t6, GOT_gDLL_amsfx($gp)
/* 6BE8 */ or     $a0, $zero, $zero
/* 6BEC */ lw     $t6, 0x0($t6)
/* 6BF0 */ lw     $t2, 0x0($t6)
/* 6BF4 */ lw     $t9, 0x8($t2)  # gDLL_amsfx[1]
/* 6BF8 */ jalr   $t9
/* 6BFC */ nop
/* 6C00 */ b      .L6EA8
/* 6C04 */ lw     $gp, 0x20($sp)
.L6C08:
/* 6C08 */ lb     $t3, 0x6B($sp)
/* 6C0C */ bnel   $t3, $zero, .L6EAC
/* 6C10 */ addiu  $v0, $zero, 0x1
/* 6C14 */ lw     $t9, GOT_camEnableShakeOffset($gp)
/* 6C18 */ jalr   $t9
/* 6C1C */ nop
/* 6C20 */ lw     $gp, 0x20($sp)
/* 6C24 */ lw     $t9, GOT_objGetPlayer($gp)
/* 6C28 */ jalr   $t9
/* 6C2C */ nop
/* 6C30 */ beqz   $v0, .L6EA8
/* 6C34 */ lw     $gp, 0x20($sp)
/* 6C38 */ lw     $t9, GOT_vec3fDistanceXZ($gp)
/* 6C3C */ lw     $a1, 0x58($sp)
/* 6C40 */ addiu  $a0, $v0, 0x18
/* 6C44 */ jalr   $t9
/* 6C48 */ addiu  $a1, $a1, 0x18
/* 6C4C */ lw     $t4, 0x54($sp)
/* 6C50 */ lui    $at, 0x3F80
/* 6C54 */ mtc1   $at, $f16
/* 6C58 */ addiu  $t5, $t4, -0x7
/* 6C5C */ mtc1   $t5, $f4
/* 6C60 */ lui    $at, 0x4348
/* 6C64 */ mtc1   $at, $f8
/* 6C68 */ cvt.s.w $f2, $f4
/* 6C6C */ lw     $gp, 0x20($sp)
/* 6C70 */ lui    $at, 0x4248
/* 6C74 */ c.lt.s $f0, $f8
/* 6C78 */ add.s  $f6, $f2, $f2
/* 6C7C */ bc1f   .L6EA8
/* 6C80 */ add.s  $f12, $f6, $f16
/* 6C84 */ mtc1   $at, $f2
/* 6C88 */ lui    $at, 0x4316
/* 6C8C */ c.lt.s $f2, $f0
/* 6C90 */ nop
/* 6C94 */ bc1f   .L6CB8
/* 6C98 */ nop
/* 6C9C */ sub.s  $f10, $f0, $f2
/* 6CA0 */ mtc1   $at, $f18
/* 6CA4 */ nop
/* 6CA8 */ div.s  $f14, $f10, $f18
/* 6CAC */ sub.s  $f4, $f16, $f14
/* 6CB0 */ mul.s  $f12, $f12, $f4
/* 6CB4 */ nop
.L6CB8:
/* 6CB8 */ lw     $t9, GOT_camSetShake($gp)
/* 6CBC */ jalr   $t9
/* 6CC0 */ nop
/* 6CC4 */ b      .L6EA8
/* 6CC8 */ lw     $gp, 0x20($sp)
.L6CCC:
/* 6CCC */ lw     $t9, GOT_timerStart($gp)
/* 6CD0 */ addiu  $a0, $zero, 0x12
/* 6CD4 */ lw     $a1, 0x54($sp)
/* 6CD8 */ jalr   $t9
/* 6CDC */ nop
/* 6CE0 */ b      .L6EA8
/* 6CE4 */ lw     $gp, 0x20($sp)
.L6CE8:
/* 6CE8 */ lw     $t9, GOT_timerStart($gp)
/* 6CEC */ addiu  $a0, $zero, 0x11
/* 6CF0 */ lw     $a1, 0x54($sp)
/* 6CF4 */ jalr   $t9
/* 6CF8 */ nop
/* 6CFC */ b      .L6EA8
/* 6D00 */ lw     $gp, 0x20($sp)
.L6D04:
/* 6D04 */ lw     $t9, GOT_timerPlaySound($gp)
/* 6D08 */ jalr   $t9
/* 6D0C */ nop
/* 6D10 */ b      .L6EA8
/* 6D14 */ lw     $gp, 0x20($sp)
.L6D18:
/* 6D18 */ lw     $t1, GOT_gDLL_amsfx($gp)
/* 6D1C */ lw     $a0, 0x5C($sp)
/* 6D20 */ lw     $t1, 0x0($t1)
/* 6D24 */ lw     $t0, 0x0($t1)
/* 6D28 */ lw     $t9, 0x20($t0)  # gDLL_amsfx[7]
/* 6D2C */ jalr   $t9
/* 6D30 */ nop
/* 6D34 */ b      .L6EA8
/* 6D38 */ lw     $gp, 0x20($sp)
.L6D3C:
/* 6D3C */ lw     $t8, 0x54($sp)
/* 6D40 */ lw     $t7, 0x60($sp)
/* 6D44 */ b      .L6EA8
/* 6D48 */ sb     $t8, 0x89($t7)
.L6D4C:
/* 6D4C */ lb     $t6, 0x6B($sp)
/* 6D50 */ lw     $t3, 0x5C($sp)
/* 6D54 */ bnel   $t6, $zero, .L6EAC
/* 6D58 */ addiu  $v0, $zero, 0x1
/* 6D5C */ lw     $t4, 0x50($t3)
/* 6D60 */ lw     $t2, 0x54($sp)
/* 6D64 */ lb     $t5, 0x5D($t4)
/* 6D68 */ slt    $at, $t2, $t5
/* 6D6C */ beql   $at, $zero, .L6EAC
/* 6D70 */ addiu  $v0, $zero, 0x1
/* 6D74 */ lw     $t9, GOT_objSetModelNo($gp)
/* 6D78 */ or     $a0, $t3, $zero
/* 6D7C */ or     $a1, $t2, $zero
/* 6D80 */ jalr   $t9
/* 6D84 */ nop
/* 6D88 */ b      .L6EA8
/* 6D8C */ lw     $gp, 0x20($sp)
.L6D90:
/* 6D90 */ lw     $t0, GOT_gDLL_gameplay($gp)
/* 6D94 */ lw     $t1, 0x5C($sp)
/* 6D98 */ lw     $a1, 0x54($sp)
/* 6D9C */ lw     $t0, 0x0($t0)
/* 6DA0 */ addiu  $a2, $zero, 0x1
/* 6DA4 */ lb     $a0, 0xAC($t1)
/* 6DA8 */ lw     $t9, 0x0($t0)
/* 6DAC */ lw     $t9, 0x50($t9)  # gDLL_gameplay[19]
/* 6DB0 */ jalr   $t9
/* 6DB4 */ nop
/* 6DB8 */ b      .L6EA8
/* 6DBC */ lw     $gp, 0x20($sp)
.L6DC0:
/* 6DC0 */ lw     $t7, GOT_gDLL_gameplay($gp)
/* 6DC4 */ lw     $t8, 0x5C($sp)
/* 6DC8 */ lw     $a1, 0x54($sp)
/* 6DCC */ lw     $t7, 0x0($t7)
/* 6DD0 */ or     $a2, $zero, $zero
/* 6DD4 */ lb     $a0, 0xAC($t8)
/* 6DD8 */ lw     $t6, 0x0($t7)
/* 6DDC */ lw     $t9, 0x50($t6)  # gDLL_gameplay[19]
/* 6DE0 */ jalr   $t9
/* 6DE4 */ nop
/* 6DE8 */ b      .L6EA8
/* 6DEC */ lw     $gp, 0x20($sp)
.L6DF0:
/* 6DF0 */ lw     $t5, GOT_gDLL_gameplay($gp)
/* 6DF4 */ lw     $t4, 0x5C($sp)
/* 6DF8 */ lw     $a1, 0x54($sp)
/* 6DFC */ lw     $t5, 0x0($t5)
/* 6E00 */ lb     $a0, 0xAC($t4)
/* 6E04 */ lw     $t3, 0x0($t5)
/* 6E08 */ lw     $t9, 0x44($t3)  # gDLL_gameplay[16]
/* 6E0C */ jalr   $t9
/* 6E10 */ nop
/* 6E14 */ b      .L6EA8
/* 6E18 */ lw     $gp, 0x20($sp)
.L6E1C:
/* 6E1C */ lb     $t2, 0x6B($sp)
/* 6E20 */ lw     $t1, 0x60($sp)
/* 6E24 */ bnel   $t2, $zero, .L6EAC
/* 6E28 */ addiu  $v0, $zero, 0x1
/* 6E2C */ lb     $t0, 0x63($t1)
/* 6E30 */ addu   $v0, $a0, $t0
/* 6E34 */ lbu    $t8, 0x0($v0)
/* 6E38 */ andi   $t7, $t8, 0xFFEF
/* 6E3C */ b      .L6EA8
/* 6E40 */ sb     $t7, 0x0($v0)
.L6E44:
/* 6E44 */ lb     $t6, 0x6B($sp)
/* 6E48 */ bnel   $t6, $zero, .L6EAC
/* 6E4C */ addiu  $v0, $zero, 0x1
/* 6E50 */ lw     $t4, 0x60($sp)
/* 6E54 */ lb     $t5, 0x63($t4)
/* 6E58 */ addu   $v0, $a0, $t5
/* 6E5C */ lbu    $t3, 0x0($v0)
/* 6E60 */ ori    $t9, $t3, 0x10
/* 6E64 */ b      .L6EA8
/* 6E68 */ sb     $t9, 0x0($v0)
.L6E6C:
/* 6E6C */ lw     $t2, GOT_gDLL_gameplay($gp)
/* 6E70 */ lw     $t2, 0x0($t2)
/* 6E74 */ lw     $t1, 0x0($t2)
/* 6E78 */ lw     $t9, 0x2C($t1)  # gDLL_gameplay[10]
/* 6E7C */ jalr   $t9
/* 6E80 */ nop
/* 6E84 */ b      .L6EA8
/* 6E88 */ lw     $gp, 0x20($sp)
.L6E8C:
/* 6E8C */ lw     $t0, GOT_gDLL_gameplay($gp)
/* 6E90 */ lw     $t0, 0x0($t0)
/* 6E94 */ lw     $t8, 0x0($t0)
/* 6E98 */ lw     $t9, 0x28($t8)  # gDLL_gameplay[9]
/* 6E9C */ jalr   $t9
/* 6EA0 */ nop
/* 6EA4 */ lw     $gp, 0x20($sp)
.L6EA8:
/* 6EA8 */ addiu  $v0, $zero, 0x1
.L6EAC:
/* 6EAC */ lw     $ra, 0x24($sp)
/* 6EB0 */ addiu  $sp, $sp, 0x58
/* 6EB4 */ jr     $ra
/* 6EB8 */ nop

# Value of curve n of an actor at a frame.
glabel animseqGetCurve
/* 6EBC */ lui    $gp, 0x0
/* 6EC0 */ ori    $gp, $gp, 0x0
/* 6EC4 */ nop
/* 6EC8 */ addiu  $sp, $sp, -0x20
/* 6ECC */ sw     $ra, 0x1C($sp)
/* 6ED0 */ sw     $gp, 0x18($sp)
/* 6ED4 */ lw     $v0, 0xA4($a0)
/* 6ED8 */ sll    $t6, $a1, 1
/* 6EDC */ addu   $v1, $a0, $t6
/* 6EE0 */ bnel   $v0, $zero, .L6EF8
/* 6EE4 */ lh     $a3, 0xCE($v1)
/* 6EE8 */ mtc1   $zero, $f0
/* 6EEC */ b      .L6F30
/* 6EF0 */ lw     $ra, 0x1C($sp)
/* 6EF4 */ lh     $a3, 0xCE($v1)
.L6EF8:
/* 6EF8 */ mtc1   $zero, $f2
/* 6EFC */ beql   $a3, $zero, .L6F2C
/* 6F00 */ mov.s  $f0, $f2
/* 6F04 */ lh     $t7, 0xA8($v1)
/* 6F08 */ lw     $t9, GOT_text($gp)
/* 6F0C */ andi   $a1, $a3, 0xFFF
/* 6F10 */ sll    $t8, $t7, 3
/* 6F14 */ addiu  $t9, $t9, %lo(animseqEvalCurve)
/* 6F18 */ jalr   $t9
/* 6F1C */ addu   $a0, $t8, $v0
/* 6F20 */ lw     $gp, 0x18($sp)
/* 6F24 */ mov.s  $f2, $f0
/* 6F28 */ mov.s  $f0, $f2
.L6F2C:
/* 6F2C */ lw     $ra, 0x1C($sp)
.L6F30:
/* 6F30 */ addiu  $sp, $sp, 0x20
/* 6F34 */ jr     $ra
/* 6F38 */ nop

# Value of a list of key frames: step, line or curve.
glabel animseqEvalCurve
/* 6F3C */ lui    $gp, 0x0
/* 6F40 */ ori    $gp, $gp, 0x0
/* 6F44 */ nop
/* 6F48 */ addiu  $sp, $sp, -0x58
/* 6F4C */ sw     $ra, 0x1C($sp)
/* 6F50 */ sw     $gp, 0x18($sp)
/* 6F54 */ bgtz   $a1, .L6F68
/* 6F58 */ nop
/* 6F5C */ mtc1   $zero, $f2
/* 6F60 */ b      .L71B0
/* 6F64 */ mov.s  $f0, $f2
.L6F68:
/* 6F68 */ blez   $a1, .L6FA4
/* 6F6C */ or     $v0, $zero, $zero
/* 6F70 */ lh     $t6, 0x6($a0)
/* 6F74 */ slt    $at, $t6, $a2
/* 6F78 */ beqz   $at, .L6FA4
/* 6F7C */ nop
/* 6F80 */ addiu  $v0, $v0, 0x1
.L6F84:
/* 6F84 */ slt    $at, $v0, $a1
/* 6F88 */ beqz   $at, .L6FA4
/* 6F8C */ sll    $t7, $v0, 3
/* 6F90 */ addu   $t8, $a0, $t7
/* 6F94 */ lh     $t9, 0x6($t8)
/* 6F98 */ slt    $at, $t9, $a2
/* 6F9C */ bnel   $at, $zero, .L6F84
/* 6FA0 */ addiu  $v0, $v0, 0x1
.L6FA4:
/* 6FA4 */ bne    $v0, $a1, .L6FB8
/* 6FA8 */ sll    $t1, $a1, 3
/* 6FAC */ addu   $t2, $a0, $t1
/* 6FB0 */ b      .L71AC
/* 6FB4 */ lwc1   $f2, -0x8($t2)
.L6FB8:
/* 6FB8 */ bnez   $v0, .L6FC8
/* 6FBC */ sll    $t3, $v0, 3
/* 6FC0 */ b      .L71AC
/* 6FC4 */ lwc1   $f2, 0x0($a0)
.L6FC8:
/* 6FC8 */ addu   $v1, $a0, $t3
/* 6FCC */ lh     $t4, 0x6($v1)
/* 6FD0 */ bnel   $a2, $t4, .L700C
/* 6FD4 */ lb     $t0, -0x4($v1)
/* 6FD8 */ lb     $t5, 0x4($v1)
/* 6FDC */ lwc1   $f2, 0x0($v1)
/* 6FE0 */ addiu  $t7, $a1, -0x1
/* 6FE4 */ andi   $t6, $t5, 0x3
/* 6FE8 */ slti   $at, $t6, 0x2
/* 6FEC */ bnez   $at, .L7000
/* 6FF0 */ slt    $at, $v0, $t7
/* 6FF4 */ beqz   $at, .L7000
/* 6FF8 */ nop
/* 6FFC */ lwc1   $f2, 0x8($v1)
.L7000:
/* 7000 */ b      .L71B0
/* 7004 */ mov.s  $f0, $f2
/* 7008 */ lb     $t0, -0x4($v1)
.L700C:
/* 700C */ lwc1   $f4, -0x8($v1)
/* 7010 */ addiu  $v0, $v0, -0x1
/* 7014 */ andi   $t8, $t0, 0x3
/* 7018 */ addiu  $v1, $v1, -0x8
/* 701C */ or     $t0, $t8, $zero
/* 7020 */ bnez   $t8, .L70A4
/* 7024 */ swc1   $f4, 0x2C($sp)
/* 7028 */ lwc1   $f2, 0x0($v1)
/* 702C */ lwc1   $f6, 0x8($v1)
/* 7030 */ lui    $at, 0x3D80
/* 7034 */ blez   $v0, .L7048
/* 7038 */ sub.s  $f12, $f6, $f2
/* 703C */ lwc1   $f8, -0x8($v1)
/* 7040 */ b      .L704C
/* 7044 */ sub.s  $f0, $f2, $f8
.L7048:
/* 7048 */ mov.s  $f0, $f12
.L704C:
/* 704C */ mtc1   $zero, $f2
/* 7050 */ nop
/* 7054 */ c.lt.s $f12, $f2
/* 7058 */ nop
/* 705C */ bc1fl  .L706C
/* 7060 */ c.lt.s $f0, $f2
/* 7064 */ neg.s  $f12, $f12
/* 7068 */ c.lt.s $f0, $f2
.L706C:
/* 706C */ nop
/* 7070 */ bc1fl  .L7080
/* 7074 */ lb     $t9, 0x4($v1)
/* 7078 */ neg.s  $f0, $f0
/* 707C */ lb     $t9, 0x4($v1)
.L7080:
/* 7080 */ add.s  $f10, $f12, $f0
/* 7084 */ mtc1   $at, $f16
/* 7088 */ sra    $t1, $t9, 2
/* 708C */ mtc1   $t1, $f4
/* 7090 */ mul.s  $f18, $f10, $f16
/* 7094 */ swc1   $f12, 0x4C($sp)
/* 7098 */ cvt.s.w $f6, $f4
/* 709C */ mul.s  $f8, $f6, $f18
/* 70A0 */ swc1   $f8, 0x34($sp)
.L70A4:
/* 70A4 */ lh     $a0, 0xE($v1)
/* 70A8 */ lh     $t2, 0x6($v1)
/* 70AC */ addiu  $v0, $v0, 0x1
/* 70B0 */ mtc1   $zero, $f2
/* 70B4 */ subu   $t3, $a0, $t2
/* 70B8 */ mtc1   $t3, $f10
/* 70BC */ slt    $at, $v0, $a1
/* 70C0 */ lwc1   $f12, 0x4C($sp)
/* 70C4 */ addiu  $v1, $v1, 0x8
/* 70C8 */ beqz   $at, .L7138
/* 70CC */ cvt.s.w $f14, $f10
/* 70D0 */ lwc1   $f16, 0x0($v1)
/* 70D4 */ addiu  $t4, $v0, 0x1
/* 70D8 */ bnez   $t0, .L7138
/* 70DC */ swc1   $f16, 0x30($sp)
/* 70E0 */ slt    $at, $t4, $a1
/* 70E4 */ beql   $at, $zero, .L7100
/* 70E8 */ mov.s  $f0, $f12
/* 70EC */ lwc1   $f4, 0x8($v1)
/* 70F0 */ lwc1   $f6, 0x0($v1)
/* 70F4 */ b      .L7100
/* 70F8 */ sub.s  $f0, $f4, $f6
/* 70FC */ mov.s  $f0, $f12
.L7100:
/* 7100 */ c.lt.s $f0, $f2
/* 7104 */ lui    $at, 0x3D80
/* 7108 */ bc1fl  .L7118
/* 710C */ lb     $t5, 0x4($v1)
/* 7110 */ neg.s  $f0, $f0
/* 7114 */ lb     $t5, 0x4($v1)
.L7118:
/* 7118 */ add.s  $f18, $f12, $f0
/* 711C */ mtc1   $at, $f8
/* 7120 */ sra    $t6, $t5, 2
/* 7124 */ mtc1   $t6, $f16
/* 7128 */ mul.s  $f10, $f18, $f8
/* 712C */ cvt.s.w $f4, $f16
/* 7130 */ mul.s  $f6, $f4, $f10
/* 7134 */ swc1   $f6, 0x38($sp)
.L7138:
/* 7138 */ c.lt.s $f2, $f14
/* 713C */ lwc1   $f2, 0x30($sp)
/* 7140 */ bc1f   .L71AC
/* 7144 */ nop
/* 7148 */ lh     $t7, -0x2($v1)
/* 714C */ addiu  $at, $zero, 0x1
/* 7150 */ subu   $t8, $a2, $t7
/* 7154 */ mtc1   $t8, $f18
/* 7158 */ nop
/* 715C */ cvt.s.w $f8, $f18
/* 7160 */ bnez   $t0, .L7188
/* 7164 */ div.s  $f14, $f8, $f14
/* 7168 */ lw     $t9, GOT_curveEvalHermite($gp)
/* 716C */ mfc1   $a1, $f14
/* 7170 */ addiu  $a0, $sp, 0x2C
/* 7174 */ jalr   $t9
/* 7178 */ or     $a2, $zero, $zero
/* 717C */ lw     $gp, 0x18($sp)
/* 7180 */ b      .L71AC
/* 7184 */ mov.s  $f2, $f0
.L7188:
/* 7188 */ bne    $t0, $at, .L71A4
/* 718C */ lwc1   $f0, 0x2C($sp)
/* 7190 */ lwc1   $f16, 0x30($sp)
/* 7194 */ sub.s  $f4, $f16, $f0
/* 7198 */ mul.s  $f10, $f4, $f14
/* 719C */ b      .L71AC
/* 71A0 */ add.s  $f2, $f10, $f0
.L71A4:
/* 71A4 */ b      .L71AC
/* 71A8 */ lwc1   $f2, 0x30($sp)
.L71AC:
/* 71AC */ mov.s  $f0, $f2
.L71B0:
/* 71B0 */ lw     $ra, 0x1C($sp)
/* 71B4 */ addiu  $sp, $sp, 0x58
/* 71B8 */ jr     $ra
/* 71BC */ nop

# End of an actor: calls its end function, stops sounds, frees the object.
glabel animseqEndActor
/* 71C0 */ lui    $gp, 0x0
/* 71C4 */ ori    $gp, $gp, 0x0
/* 71C8 */ nop
/* 71CC */ addiu  $sp, $sp, -0x30
/* 71D0 */ sw     $s4, 0x24($sp)
/* 71D4 */ or     $s4, $a2, $zero
/* 71D8 */ sw     $ra, 0x2C($sp)
/* 71DC */ sw     $gp, 0x28($sp)
/* 71E0 */ sw     $s3, 0x20($sp)
/* 71E4 */ sw     $s2, 0x1C($sp)
/* 71E8 */ sw     $s1, 0x18($sp)
/* 71EC */ sw     $s0, 0x14($sp)
/* 71F0 */ sw     $a1, 0x34($sp)
/* 71F4 */ or     $a3, $a0, $zero
/* 71F8 */ lw     $v0, 0xF4($s4)
/* 71FC */ or     $a1, $a3, $zero
/* 7200 */ or     $a2, $s4, $zero
/* 7204 */ beql   $v0, $zero, .L7220
/* 7208 */ or     $s1, $zero, $zero
/* 720C */ lw     $a0, 0x11C($s4)
/* 7210 */ jalr   $v0
/* 7214 */ or     $t9, $v0, $zero
/* 7218 */ lw     $gp, 0x28($sp)
/* 721C */ or     $s1, $zero, $zero
.L7220:
/* 7220 */ or     $s0, $s4, $zero
/* 7224 */ addiu  $s3, $zero, 0x10
/* 7228 */ lw     $s2, GOT_gDLL_amsfx($gp)
.L722C:
/* 722C */ lw     $a0, 0x34($s0)
/* 7230 */ beql   $a0, $zero, .L7274
/* 7234 */ addiu  $s1, $s1, 0x4
/* 7238 */ lw     $t6, 0x0($s2)
/* 723C */ lw     $t7, 0x0($t6)
/* 7240 */ lw     $t9, 0x24($t7)  # gDLL_amsfx[8]
/* 7244 */ jalr   $t9
/* 7248 */ nop
/* 724C */ bnez   $v0, .L7270
/* 7250 */ lw     $gp, 0x28($sp)
/* 7254 */ lw     $t8, 0x0($s2)
/* 7258 */ lw     $a0, 0x34($s0)
/* 725C */ lw     $t0, 0x0($t8)
/* 7260 */ lw     $t9, 0x1C($t0)  # gDLL_amsfx[6]
/* 7264 */ jalr   $t9
/* 7268 */ nop
/* 726C */ lw     $gp, 0x28($sp)
.L7270:
/* 7270 */ addiu  $s1, $s1, 0x4
.L7274:
/* 7274 */ bne    $s1, $s3, .L722C
/* 7278 */ addiu  $s0, $s0, 0x4
/* 727C */ lbu    $t1, 0x8B($s4)
/* 7280 */ beql   $t1, $zero, .L72C0
/* 7284 */ sb     $zero, 0x8B($s4)
/* 7288 */ lb     $t2, 0x87($s4)
/* 728C */ beql   $t2, $zero, .L729C
/* 7290 */ lw     $t3, 0x0($s4)
/* 7294 */ sb     $zero, 0x87($s4)
/* 7298 */ lw     $t3, 0x0($s4)
.L729C:
/* 729C */ lw     $t4, 0x34($sp)
/* 72A0 */ beql   $t3, $zero, .L72C0
/* 72A4 */ sb     $zero, 0x8B($s4)
/* 72A8 */ lhu    $t5, 0xB0($t4)
/* 72AC */ sw     $zero, 0xC0($t4)
/* 72B0 */ andi   $t6, $t5, 0xEFFF
/* 72B4 */ sh     $t6, 0xB0($t4)
/* 72B8 */ sw     $zero, 0x0($s4)
/* 72BC */ sb     $zero, 0x8B($s4)
.L72C0:
/* 72C0 */ lw     $ra, 0x2C($sp)
/* 72C4 */ lw     $s0, 0x14($sp)
/* 72C8 */ lw     $s1, 0x18($sp)
/* 72CC */ lw     $s2, 0x1C($sp)
/* 72D0 */ lw     $s3, 0x20($sp)
/* 72D4 */ lw     $s4, 0x24($sp)
/* 72D8 */ jr     $ra
/* 72DC */ addiu  $sp, $sp, 0x30

# Actor that is the camera in this frame.
glabel animseqSetCameraActor
/* 72E0 */ lui    $gp, 0x0
/* 72E4 */ ori    $gp, $gp, 0x0
/* 72E8 */ nop
/* 72EC */ lw     $at, GOT_bss($gp)
/* 72F0 */ lw     $t6, GOT_D_8008C950($gp)
/* 72F4 */ sw     $a0, %lo(bss_6FC)($at)
/* 72F8 */ lw     $at, GOT_bss($gp)
/* 72FC */ lbu    $t6, 0x0($t6)
/* 7300 */ sh     $t6, %lo(bss_700)($at)
/* 7304 */ jr     $ra
/* 7308 */ nop

# Gives the camera actor's place to camera DLL 0x5E, and ends it after the sequence.
# export 5
glabel animseqUpdateCamera
/* 730C */ lui    $gp, 0x0
/* 7310 */ ori    $gp, $gp, 0x0
/* 7314 */ nop
/* 7318 */ addiu  $sp, $sp, -0x190
/* 731C */ sw     $ra, 0x2C($sp)
/* 7320 */ sw     $gp, 0x28($sp)
/* 7324 */ lw     $t6, GOT_bss($gp)
/* 7328 */ lw     $t6, %lo(bss_6FC)($t6)
/* 732C */ beqz   $t6, .L7550
/* 7330 */ nop
/* 7334 */ lw     $t9, GOT_animseqIsCameraAllowed($gp)
/* 7338 */ jalr   $t9
/* 733C */ nop
/* 7340 */ beqz   $v0, .L7958
/* 7344 */ lw     $gp, 0x28($sp)
/* 7348 */ lw     $v0, GOT_bss($gp)
/* 734C */ ori    $t2, $zero, 0x8000
/* 7350 */ lw     $v0, %lo(bss_6FC)($v0)
/* 7354 */ lw     $a0, 0x30($v0)
/* 7358 */ lw     $t0, 0x4C($v0)
/* 735C */ lwc1   $f0, 0x18($v0)
/* 7360 */ lwc1   $f2, 0x1C($v0)
/* 7364 */ lwc1   $f12, 0x20($v0)
/* 7368 */ lh     $v1, 0x0($v0)
/* 736C */ lh     $a1, 0x2($v0)
/* 7370 */ beqz   $a0, .L7388
/* 7374 */ lh     $a2, 0x4($v0)
/* 7378 */ lh     $t7, 0x0($a0)
/* 737C */ addu   $v1, $v1, $t7
/* 7380 */ sll    $t8, $v1, 16
/* 7384 */ sra    $v1, $t8, 16
.L7388:
/* 7388 */ lw     $t1, GOT_bss($gp)
/* 738C */ lui    $at, 0x3F80
/* 7390 */ mtc1   $at, $f4
/* 7394 */ lb     $t1, %lo(bss_8B)($t1)
/* 7398 */ lw     $at, GOT_bss($gp)
/* 739C */ subu   $t3, $t2, $v1
/* 73A0 */ bnez   $t1, .L744C
/* 73A4 */ swc1   $f4, %lo(bss_A0)($at)
/* 73A8 */ lw     $t5, GOT_data($gp)
/* 73AC */ negu   $t4, $a1
/* 73B0 */ swc1   $f0, 0x60($sp)
/* 73B4 */ lb     $t5, %lo(data_30)($t5)
/* 73B8 */ swc1   $f2, 0x64($sp)
/* 73BC */ swc1   $f12, 0x68($sp)
/* 73C0 */ sh     $t3, 0x54($sp)
/* 73C4 */ sh     $t4, 0x56($sp)
/* 73C8 */ beqz   $t5, .L73EC
/* 73CC */ sh     $a2, 0x58($sp)
/* 73D0 */ lw     $v1, GOT_bss($gp)
/* 73D4 */ lw     $at, GOT_data($gp)
/* 73D8 */ addiu  $v1, $v1, %lo(bss_5DC)
/* 73DC */ lwc1   $f0, 0x0($v1)
/* 73E0 */ swc1   $f0, 0x104($sp)
/* 73E4 */ b      .L73F8
/* 73E8 */ swc1   $f0, %lo(data_C)($at)
.L73EC:
/* 73EC */ lw     $at, GOT_data($gp)
/* 73F0 */ lwc1   $f6, %lo(data_C)($at)
/* 73F4 */ swc1   $f6, 0x104($sp)
.L73F8:
/* 73F8 */ lw     $t9, GOT_gDLL_camcontrol($gp)
/* 73FC */ addiu  $t6, $sp, 0x54
/* 7400 */ sw     $t6, 0x10($sp)
/* 7404 */ lbu    $t7, 0x24($t0)
/* 7408 */ lw     $t9, 0x0($t9)
/* 740C */ addiu  $t8, $zero, 0xFF
/* 7410 */ sw     $t8, 0x18($sp)
/* 7414 */ sw     $t7, 0x14($sp)
/* 7418 */ lw     $t1, 0x0($t9)
/* 741C */ addiu  $a0, $zero, 0x5E
/* 7420 */ or     $a1, $zero, $zero
/* 7424 */ lw     $t9, 0x1C($t1)  # gDLL_camcontrol[6]
/* 7428 */ addiu  $a2, $zero, 0x1
/* 742C */ addiu  $a3, $zero, 0x11C
/* 7430 */ jalr   $t9
/* 7434 */ nop
/* 7438 */ lw     $gp, 0x28($sp)
/* 743C */ addiu  $t2, $zero, 0x1
/* 7440 */ lw     $at, GOT_bss($gp)
/* 7444 */ b      .L7958
/* 7448 */ sb     $t2, %lo(bss_8B)($at)
.L744C:
/* 744C */ lw     $t3, GOT_gDLL_camcontrol($gp)
/* 7450 */ sh     $v1, 0x17A($sp)
/* 7454 */ sh     $a1, 0x178($sp)
/* 7458 */ lw     $t3, 0x0($t3)
/* 745C */ sh     $a2, 0x176($sp)
/* 7460 */ swc1   $f0, 0x184($sp)
/* 7464 */ swc1   $f2, 0x180($sp)
/* 7468 */ swc1   $f12, 0x17C($sp)
/* 746C */ lw     $t4, 0x0($t3)
/* 7470 */ lw     $t9, 0xC($t4)  # gDLL_camcontrol[2]
/* 7474 */ jalr   $t9
/* 7478 */ nop
/* 747C */ lw     $gp, 0x28($sp)
/* 7480 */ lh     $v1, 0x17A($sp)
/* 7484 */ lh     $a1, 0x178($sp)
/* 7488 */ lh     $a2, 0x176($sp)
/* 748C */ lwc1   $f0, 0x184($sp)
/* 7490 */ lwc1   $f2, 0x180($sp)
/* 7494 */ lwc1   $f12, 0x17C($sp)
/* 7498 */ lw     $t8, GOT_data($gp)
/* 749C */ ori    $t5, $zero, 0x8000
/* 74A0 */ subu   $t6, $t5, $v1
/* 74A4 */ negu   $t7, $a1
/* 74A8 */ sh     $t6, 0x0($v0)
/* 74AC */ sh     $t7, 0x2($v0)
/* 74B0 */ sh     $a2, 0x4($v0)
/* 74B4 */ swc1   $f0, 0xC($v0)
/* 74B8 */ swc1   $f2, 0x10($v0)
/* 74BC */ swc1   $f12, 0x14($v0)
/* 74C0 */ lb     $t8, %lo(data_30)($t8)
/* 74C4 */ beqz   $t8, .L74EC
/* 74C8 */ nop
/* 74CC */ lw     $v1, GOT_bss($gp)
/* 74D0 */ lw     $at, GOT_data($gp)
/* 74D4 */ addiu  $v1, $v1, %lo(bss_5DC)
/* 74D8 */ lwc1   $f8, 0x0($v1)
/* 74DC */ swc1   $f8, 0xB0($v0)
/* 74E0 */ lwc1   $f10, 0x0($v1)
/* 74E4 */ b      .L74F8
/* 74E8 */ swc1   $f10, %lo(data_C)($at)
.L74EC:
/* 74EC */ lw     $at, GOT_data($gp)
/* 74F0 */ lwc1   $f16, %lo(data_C)($at)
/* 74F4 */ swc1   $f16, 0xB0($v0)
.L74F8:
/* 74F8 */ lwc1   $f18, 0xC($v0)
/* 74FC */ lw     $at, GOT_bss($gp)
/* 7500 */ swc1   $f18, %lo(bss_5A4)($at)
/* 7504 */ lwc1   $f4, 0x10($v0)
/* 7508 */ lw     $at, GOT_bss($gp)
/* 750C */ swc1   $f4, %lo(bss_5A8)($at)
/* 7510 */ lwc1   $f6, 0x14($v0)
/* 7514 */ lw     $at, GOT_bss($gp)
/* 7518 */ swc1   $f6, %lo(bss_5B0)($at)
/* 751C */ lh     $t1, 0x0($v0)
/* 7520 */ lw     $at, GOT_bss($gp)
/* 7524 */ sw     $t1, %lo(bss_5C8)($at)
/* 7528 */ lh     $t2, 0x2($v0)
/* 752C */ lw     $at, GOT_bss($gp)
/* 7530 */ sw     $t2, %lo(bss_5D0)($at)
/* 7534 */ lh     $t3, 0x4($v0)
/* 7538 */ lw     $at, GOT_bss($gp)
/* 753C */ sw     $t3, %lo(bss_5D4)($at)
/* 7540 */ lwc1   $f8, 0xB0($v0)
/* 7544 */ lw     $at, GOT_bss($gp)
/* 7548 */ b      .L7958
/* 754C */ swc1   $f8, %lo(bss_5C4)($at)
.L7550:
/* 7550 */ lw     $t4, GOT_bss($gp)
/* 7554 */ lb     $t4, %lo(bss_8B)($t4)
/* 7558 */ beqz   $t4, .L7958
/* 755C */ nop
/* 7560 */ lw     $t9, GOT_bss($gp)
/* 7564 */ lw     $t9, %lo(bss_8C)($t9)
/* 7568 */ addiu  $t5, $t9, -0x56
/* 756C */ sltiu  $at, $t5, 0x10
/* 7570 */ beqz   $at, .L78F4
/* 7574 */ nop
/* 7578 */ lw     $at, GOT_ro($gp)
/* 757C */ sll    $t5, $t5, 2
/* 7580 */ addu   $at, $at, $t5
/* 7584 */ lw     $t5, %lo(jtbl_3C4)($at)
/* 7588 */ addu   $t5, $t5, $gp
/* 758C */ jr     $t5
/* 7590 */ nop
.L7594:
/* 7594 */ lw     $t6, GOT_bss($gp)
/* 7598 */ lw     $t7, GOT_bss($gp)
/* 759C */ lw     $t1, GOT_bss($gp)
/* 75A0 */ lw     $t3, GOT_gDLL_camcontrol($gp)
/* 75A4 */ lw     $t6, %lo(bss_90)($t6)
/* 75A8 */ lw     $t7, %lo(bss_94)($t7)
/* 75AC */ lw     $t1, %lo(bss_98)($t1)
/* 75B0 */ lw     $t3, 0x0($t3)
/* 75B4 */ addiu  $t8, $sp, 0x4C
/* 75B8 */ addiu  $t2, $zero, 0xFF
/* 75BC */ sw     $t2, 0x18($sp)
/* 75C0 */ sw     $t8, 0x10($sp)
/* 75C4 */ sw     $t6, 0x4C($sp)
/* 75C8 */ sb     $t7, 0x50($sp)
/* 75CC */ sw     $t1, 0x14($sp)
/* 75D0 */ lw     $t4, 0x0($t3)
/* 75D4 */ addiu  $a0, $zero, 0x59
/* 75D8 */ addiu  $a1, $zero, 0x1
/* 75DC */ lw     $t9, 0x1C($t4)  # gDLL_camcontrol[6]
/* 75E0 */ addiu  $a2, $zero, 0x3
/* 75E4 */ addiu  $a3, $zero, 0x8
/* 75E8 */ jalr   $t9
/* 75EC */ nop
/* 75F0 */ lw     $gp, 0x28($sp)
/* 75F4 */ b      .L7938
/* 75F8 */ nop
.L75FC:
/* 75FC */ lw     $v0, GOT_bss($gp)
/* 7600 */ lw     $t5, GOT_bss($gp)
/* 7604 */ addiu  $t6, $zero, 0x1
/* 7608 */ lw     $v0, %lo(bss_98)($v0)
/* 760C */ lw     $t5, %lo(bss_90)($t5)
/* 7610 */ addiu  $t7, $sp, 0x44
/* 7614 */ bnez   $v0, .L7620
/* 7618 */ sw     $t5, 0x44($sp)
/* 761C */ sb     $t6, 0x48($sp)
.L7620:
/* 7620 */ lw     $t1, GOT_gDLL_camcontrol($gp)
/* 7624 */ addiu  $t8, $zero, 0xFF
/* 7628 */ sw     $t8, 0x18($sp)
/* 762C */ lw     $t1, 0x0($t1)
/* 7630 */ sw     $t7, 0x10($sp)
/* 7634 */ sw     $v0, 0x14($sp)
/* 7638 */ lw     $t2, 0x0($t1)
/* 763C */ addiu  $a0, $zero, 0x5A
/* 7640 */ addiu  $a1, $zero, 0x1
/* 7644 */ lw     $t9, 0x1C($t2)  # gDLL_camcontrol[6]
/* 7648 */ addiu  $a2, $zero, 0x3
/* 764C */ addiu  $a3, $zero, 0x8
/* 7650 */ jalr   $t9
/* 7654 */ nop
/* 7658 */ lw     $gp, 0x28($sp)
/* 765C */ b      .L7938
/* 7660 */ nop
.L7664:
/* 7664 */ lw     $t3, GOT_bss($gp)
/* 7668 */ lw     $t5, GOT_gDLL_camcontrol($gp)
/* 766C */ addiu  $t4, $zero, 0xFF
/* 7670 */ lw     $t3, %lo(bss_98)($t3)
/* 7674 */ lw     $t5, 0x0($t5)
/* 7678 */ sw     $t4, 0x18($sp)
/* 767C */ sw     $zero, 0x10($sp)
/* 7680 */ sw     $t3, 0x14($sp)
/* 7684 */ lw     $t6, 0x0($t5)
/* 7688 */ addiu  $a0, $zero, 0x5C
/* 768C */ addiu  $a1, $zero, 0x1
/* 7690 */ lw     $t9, 0x1C($t6)  # gDLL_camcontrol[6]
/* 7694 */ or     $a2, $zero, $zero
/* 7698 */ or     $a3, $zero, $zero
/* 769C */ jalr   $t9
/* 76A0 */ nop
/* 76A4 */ b      .L7938
/* 76A8 */ lw     $gp, 0x28($sp)
.L76AC:
/* 76AC */ lw     $at, GOT_bss($gp)
/* 76B0 */ lw     $t7, GOT_bss($gp)
/* 76B4 */ lw     $t8, GOT_bss($gp)
/* 76B8 */ lwc1   $f10, %lo(bss_5A4)($at)
/* 76BC */ lw     $at, GOT_bss($gp)
/* 76C0 */ lw     $t1, GOT_bss($gp)
/* 76C4 */ lw     $t4, GOT_gDLL_camcontrol($gp)
/* 76C8 */ lwc1   $f16, %lo(bss_5A8)($at)
/* 76CC */ lw     $at, GOT_bss($gp)
/* 76D0 */ lw     $t7, %lo(bss_5C8)($t7)
/* 76D4 */ lw     $t8, %lo(bss_5D0)($t8)
/* 76D8 */ lwc1   $f18, %lo(bss_5B0)($at)
/* 76DC */ lw     $at, GOT_bss($gp)
/* 76E0 */ lw     $t1, %lo(bss_5D4)($t1)
/* 76E4 */ lw     $t4, 0x0($t4)
/* 76E8 */ lwc1   $f4, %lo(bss_5C4)($at)
/* 76EC */ addiu  $t2, $sp, 0x54
/* 76F0 */ addiu  $t3, $zero, 0xFF
/* 76F4 */ sw     $t3, 0x18($sp)
/* 76F8 */ sw     $t2, 0x10($sp)
/* 76FC */ sw     $zero, 0x14($sp)
/* 7700 */ swc1   $f10, 0x60($sp)
/* 7704 */ swc1   $f16, 0x64($sp)
/* 7708 */ sh     $t7, 0x54($sp)
/* 770C */ sh     $t8, 0x56($sp)
/* 7710 */ swc1   $f18, 0x68($sp)
/* 7714 */ sh     $t1, 0x58($sp)
/* 7718 */ swc1   $f4, 0x104($sp)
/* 771C */ lw     $t5, 0x0($t4)
/* 7720 */ addiu  $a0, $zero, 0x5E
/* 7724 */ addiu  $a1, $zero, 0x1
/* 7728 */ lw     $t9, 0x1C($t5)  # gDLL_camcontrol[6]
/* 772C */ or     $a2, $zero, $zero
/* 7730 */ addiu  $a3, $zero, 0x11C
/* 7734 */ jalr   $t9
/* 7738 */ nop
/* 773C */ b      .L7938
/* 7740 */ lw     $gp, 0x28($sp)
.L7744:
/* 7744 */ lw     $t6, GOT_bss($gp)
/* 7748 */ lw     $t8, GOT_gDLL_camcontrol($gp)
/* 774C */ addiu  $t7, $zero, 0xFF
/* 7750 */ lw     $t6, %lo(bss_98)($t6)
/* 7754 */ lw     $t8, 0x0($t8)
/* 7758 */ sw     $t7, 0x18($sp)
/* 775C */ sw     $zero, 0x10($sp)
/* 7760 */ sw     $t6, 0x14($sp)
/* 7764 */ lw     $t1, 0x0($t8)
/* 7768 */ addiu  $a0, $zero, 0x57
/* 776C */ addiu  $a1, $zero, 0x1
/* 7770 */ lw     $t9, 0x1C($t1)  # gDLL_camcontrol[6]
/* 7774 */ or     $a2, $zero, $zero
/* 7778 */ or     $a3, $zero, $zero
/* 777C */ jalr   $t9
/* 7780 */ nop
/* 7784 */ b      .L7938
/* 7788 */ lw     $gp, 0x28($sp)
.L778C:
/* 778C */ lw     $t2, GOT_bss($gp)
/* 7790 */ addiu  $t3, $zero, 0x5
/* 7794 */ addiu  $t4, $sp, 0x38
/* 7798 */ lw     $t2, %lo(bss_90)($t2)
/* 779C */ lui    $at, 0x42B4
/* 77A0 */ addiu  $t8, $zero, 0x1E
/* 77A4 */ beqz   $t2, .L7808
/* 77A8 */ addiu  $t1, $sp, 0x38
/* 77AC */ lui    $at, 0x42B4
/* 77B0 */ mtc1   $at, $f6
/* 77B4 */ lw     $t6, GOT_gDLL_camcontrol($gp)
/* 77B8 */ lui    $at, 0x41A0
/* 77BC */ mtc1   $at, $f8
/* 77C0 */ lw     $t6, 0x0($t6)
/* 77C4 */ addiu  $t5, $zero, 0xFF
/* 77C8 */ sh     $t3, 0x40($sp)
/* 77CC */ sw     $t5, 0x18($sp)
/* 77D0 */ sw     $t4, 0x10($sp)
/* 77D4 */ sw     $zero, 0x14($sp)
/* 77D8 */ swc1   $f6, 0x38($sp)
/* 77DC */ swc1   $f8, 0x3C($sp)
/* 77E0 */ lw     $t7, 0x0($t6)
/* 77E4 */ addiu  $a0, $zero, 0x56
/* 77E8 */ addiu  $a1, $zero, 0x1
/* 77EC */ lw     $t9, 0x1C($t7)  # gDLL_camcontrol[6]
/* 77F0 */ addiu  $a2, $zero, 0x1
/* 77F4 */ addiu  $a3, $zero, 0xC
/* 77F8 */ jalr   $t9
/* 77FC */ nop
/* 7800 */ b      .L7938
/* 7804 */ lw     $gp, 0x28($sp)
.L7808:
/* 7808 */ mtc1   $at, $f10
/* 780C */ lw     $t3, GOT_gDLL_camcontrol($gp)
/* 7810 */ lui    $at, 0x41A0
/* 7814 */ mtc1   $at, $f16
/* 7818 */ lw     $t3, 0x0($t3)
/* 781C */ addiu  $t2, $zero, 0xFF
/* 7820 */ sh     $t8, 0x40($sp)
/* 7824 */ sw     $t2, 0x18($sp)
/* 7828 */ sw     $t1, 0x10($sp)
/* 782C */ sw     $zero, 0x14($sp)
/* 7830 */ swc1   $f10, 0x38($sp)
/* 7834 */ swc1   $f16, 0x3C($sp)
/* 7838 */ lw     $t4, 0x0($t3)
/* 783C */ addiu  $a0, $zero, 0x56
/* 7840 */ addiu  $a1, $zero, 0x1
/* 7844 */ lw     $t9, 0x1C($t4)  # gDLL_camcontrol[6]
/* 7848 */ or     $a2, $zero, $zero
/* 784C */ addiu  $a3, $zero, 0xC
/* 7850 */ jalr   $t9
/* 7854 */ nop
/* 7858 */ lw     $gp, 0x28($sp)
/* 785C */ b      .L7938
/* 7860 */ nop
.L7864:
/* 7864 */ lw     $t6, GOT_bss($gp)
/* 7868 */ lw     $t8, GOT_gDLL_camcontrol($gp)
/* 786C */ lw     $t5, GOT_bss($gp)
/* 7870 */ lw     $t6, %lo(bss_98)($t6)
/* 7874 */ lw     $t8, 0x0($t8)
/* 7878 */ addiu  $t7, $zero, 0xFF
/* 787C */ addiu  $t5, $t5, %lo(bss_94)
/* 7880 */ sw     $t5, 0x10($sp)
/* 7884 */ sw     $t7, 0x18($sp)
/* 7888 */ sw     $t6, 0x14($sp)
/* 788C */ lw     $t1, 0x0($t8)
/* 7890 */ lw     $a3, GOT_bss($gp)
/* 7894 */ addiu  $a0, $zero, 0x5B
/* 7898 */ lw     $t9, 0x1C($t1)  # gDLL_camcontrol[6]
/* 789C */ addiu  $a1, $zero, 0x1
/* 78A0 */ or     $a2, $zero, $zero
/* 78A4 */ jalr   $t9
/* 78A8 */ lw     $a3, %lo(bss_90)($a3)
/* 78AC */ b      .L7938
/* 78B0 */ lw     $gp, 0x28($sp)
.L78B4:
/* 78B4 */ lw     $t3, GOT_gDLL_camcontrol($gp)
/* 78B8 */ addiu  $t2, $zero, 0xFF
/* 78BC */ sw     $t2, 0x18($sp)
/* 78C0 */ lw     $t3, 0x0($t3)
/* 78C4 */ sw     $zero, 0x10($sp)
/* 78C8 */ sw     $zero, 0x14($sp)
/* 78CC */ lw     $t4, 0x0($t3)
/* 78D0 */ addiu  $a0, $zero, 0x65
/* 78D4 */ addiu  $a1, $zero, 0x1
/* 78D8 */ lw     $t9, 0x1C($t4)  # gDLL_camcontrol[6]
/* 78DC */ or     $a2, $zero, $zero
/* 78E0 */ or     $a3, $zero, $zero
/* 78E4 */ jalr   $t9
/* 78E8 */ nop
/* 78EC */ b      .L7938
/* 78F0 */ lw     $gp, 0x28($sp)
.L78F4:
/* 78F4 */ lw     $t5, GOT_bss($gp)
/* 78F8 */ lw     $t7, GOT_gDLL_camcontrol($gp)
/* 78FC */ addiu  $t6, $zero, 0xFF
/* 7900 */ lw     $t5, %lo(bss_98)($t5)
/* 7904 */ lw     $t7, 0x0($t7)
/* 7908 */ sw     $t6, 0x18($sp)
/* 790C */ sw     $zero, 0x10($sp)
/* 7910 */ sw     $t5, 0x14($sp)
/* 7914 */ lw     $t8, 0x0($t7)
/* 7918 */ lw     $a2, GOT_bss($gp)
/* 791C */ addiu  $a0, $zero, 0x54
/* 7920 */ lw     $t9, 0x1C($t8)  # gDLL_camcontrol[6]
/* 7924 */ or     $a1, $zero, $zero
/* 7928 */ or     $a3, $zero, $zero
/* 792C */ jalr   $t9
/* 7930 */ lw     $a2, %lo(bss_90)($a2)
/* 7934 */ lw     $gp, 0x28($sp)
.L7938:
/* 7938 */ lw     $at, GOT_bss($gp)
/* 793C */ sw     $zero, %lo(bss_8C)($at)
/* 7940 */ lw     $at, GOT_bss($gp)
/* 7944 */ sb     $zero, %lo(bss_8B)($at)
/* 7948 */ lui    $at, 0x4270
/* 794C */ mtc1   $at, $f18
/* 7950 */ lw     $at, GOT_data($gp)
/* 7954 */ swc1   $f18, %lo(data_C)($at)
.L7958:
/* 7958 */ lw     $at, GOT_data($gp)
/* 795C */ lw     $ra, 0x2C($sp)
/* 7960 */ sb     $zero, %lo(data_30)($at)
/* 7964 */ lw     $at, GOT_bss($gp)
/* 7968 */ sw     $zero, %lo(bss_6FC)($at)
/* 796C */ jr     $ra
/* 7970 */ addiu  $sp, $sp, 0x190

# Loads the events and key frames of a sequence from files 0xF, 0xE and 0xD.
# export 6
glabel animseqLoadActor
/* 7974 */ lui    $gp, 0x0
/* 7978 */ ori    $gp, $gp, 0x0
/* 797C */ nop
/* 7980 */ addiu  $sp, $sp, -0x30
/* 7984 */ sw     $s0, 0x14($sp)
/* 7988 */ or     $s0, $a0, $zero
/* 798C */ sw     $ra, 0x1C($sp)
/* 7990 */ sw     $gp, 0x18($sp)
/* 7994 */ sw     $a1, 0x34($sp)
/* 7998 */ lw     $t6, 0x34($sp)
/* 799C */ addiu  $at, $zero, -0x1
/* 79A0 */ lh     $t7, 0x18($t6)
/* 79A4 */ beql   $t7, $at, .L7B54
/* 79A8 */ lw     $ra, 0x1C($sp)
/* 79AC */ sh     $zero, 0x70($s0)
/* 79B0 */ sh     $zero, 0x6E($s0)
/* 79B4 */ lw     $t8, 0x34($sp)
/* 79B8 */ addiu  $a1, $zero, 0xF
/* 79BC */ addiu  $a3, $zero, 0x8
/* 79C0 */ lh     $v0, 0x18($t8)
/* 79C4 */ andi   $t9, $v0, 0x8000
/* 79C8 */ beqz   $t9, .L7A0C
/* 79CC */ andi   $a2, $v0, 0x7FF0
/* 79D0 */ lw     $t9, GOT_queueReadFilePart($gp)
/* 79D4 */ lw     $a0, GOT_bss($gp)
/* 79D8 */ sra    $t0, $a2, 4
/* 79DC */ sll    $a2, $t0, 1
/* 79E0 */ sw     $v0, 0x24($sp)
/* 79E4 */ jalr   $t9
/* 79E8 */ lw     $a0, %lo(bss_5D8)($a0)
/* 79EC */ lw     $gp, 0x18($sp)
/* 79F0 */ lw     $v0, 0x24($sp)
/* 79F4 */ lw     $a0, GOT_bss($gp)
/* 79F8 */ andi   $t3, $v0, 0xF
/* 79FC */ lw     $a0, %lo(bss_5D8)($a0)
/* 7A00 */ lh     $t2, 0x0($a0)
/* 7A04 */ b      .L7A18
/* 7A08 */ addu   $v0, $t2, $t3
.L7A0C:
/* 7A0C */ lw     $a0, GOT_bss($gp)
/* 7A10 */ addiu  $v0, $v0, 0x1
/* 7A14 */ lw     $a0, %lo(bss_5D8)($a0)
.L7A18:
/* 7A18 */ lw     $t9, GOT_queueReadFilePart($gp)
/* 7A1C */ addiu  $a1, $zero, 0xE
/* 7A20 */ sll    $a2, $v0, 3
/* 7A24 */ jalr   $t9
/* 7A28 */ addiu  $a3, $zero, 0x10
/* 7A2C */ lw     $gp, 0x18($sp)
/* 7A30 */ lw     $a0, GOT_bss($gp)
/* 7A34 */ lw     $a0, %lo(bss_5D8)($a0)
/* 7A38 */ lw     $t4, 0x4($a0)
/* 7A3C */ sw     $t4, 0x2C($sp)
/* 7A40 */ lw     $a3, 0x0($a0)
/* 7A44 */ sra    $t5, $a3, 16
/* 7A48 */ andi   $t6, $t5, 0xFFFF
/* 7A4C */ beqz   $t6, .L7B50
/* 7A50 */ or     $a0, $t6, $zero
/* 7A54 */ lw     $t9, GOT_mmAlloc($gp)
/* 7A58 */ addiu  $a1, $zero, 0x11
/* 7A5C */ or     $a2, $zero, $zero
/* 7A60 */ jalr   $t9
/* 7A64 */ sw     $t6, 0x28($sp)
/* 7A68 */ lw     $gp, 0x18($sp)
/* 7A6C */ lw     $a3, 0x28($sp)
/* 7A70 */ beqz   $v0, .L7B50
/* 7A74 */ sw     $v0, 0xA0($s0)
/* 7A78 */ lw     $t9, GOT_queueReadFilePart($gp)
/* 7A7C */ or     $a0, $v0, $zero
/* 7A80 */ addiu  $a1, $zero, 0xD
/* 7A84 */ lw     $a2, 0x2C($sp)
/* 7A88 */ jalr   $t9
/* 7A8C */ sw     $a3, 0x28($sp)
/* 7A90 */ lw     $gp, 0x18($sp)
/* 7A94 */ lw     $a3, 0x28($sp)
/* 7A98 */ lw     $t3, 0xA0($s0)
/* 7A9C */ lw     $t7, GOT_bss($gp)
/* 7AA0 */ sra    $t0, $a3, 2
/* 7AA4 */ lw     $t7, %lo(bss_5D8)($t7)
/* 7AA8 */ lw     $t9, 0x0($t7)
/* 7AAC */ sh     $t9, 0x6E($s0)
/* 7AB0 */ lh     $v0, 0x6E($s0)
/* 7AB4 */ subu   $t1, $t0, $v0
/* 7AB8 */ sll    $t4, $v0, 2
/* 7ABC */ sra    $t2, $t1, 1
/* 7AC0 */ addu   $t5, $t3, $t4
/* 7AC4 */ sh     $t2, 0x70($s0)
/* 7AC8 */ sw     $t5, 0xA4($s0)
/* 7ACC */ lw     $t6, 0x34($sp)
/* 7AD0 */ lb     $t7, 0x1F($t6)
/* 7AD4 */ sb     $t7, 0x63($s0)
/* 7AD8 */ lb     $v1, 0x63($s0)
/* 7ADC */ bltzl  $v1, .L7B20
/* 7AE0 */ lw     $t6, 0x34($sp)
/* 7AE4 */ lw     $t8, GOT_bss($gp)
/* 7AE8 */ lw     $t1, GOT_bss($gp)
/* 7AEC */ lw     $t4, GOT_bss($gp)
/* 7AF0 */ addiu  $t8, $t8, %lo(bss_108)
/* 7AF4 */ addu   $t9, $v1, $t8
/* 7AF8 */ sb     $zero, 0x0($t9)
/* 7AFC */ lb     $t0, 0x63($s0)
/* 7B00 */ addiu  $t1, $t1, %lo(bss_138)
/* 7B04 */ addiu  $t4, $t4, %lo(bss_198)
/* 7B08 */ addu   $t2, $t0, $t1
/* 7B0C */ sb     $zero, 0x0($t2)
/* 7B10 */ lb     $t3, 0x63($s0)
/* 7B14 */ addu   $t5, $t3, $t4
/* 7B18 */ sb     $zero, 0x0($t5)
/* 7B1C */ lw     $t6, 0x34($sp)
.L7B20:
/* 7B20 */ addiu  $t8, $zero, 0x2
/* 7B24 */ lb     $t7, 0x22($t6)
/* 7B28 */ beql   $t7, $zero, .L7B3C
/* 7B2C */ sb     $zero, 0x8B($s0)
/* 7B30 */ b      .L7B3C
/* 7B34 */ sb     $t8, 0x8B($s0)
/* 7B38 */ sb     $zero, 0x8B($s0)
.L7B3C:
/* 7B3C */ lw     $t9, GOT_animseqIndexCurves($gp)
/* 7B40 */ or     $a0, $s0, $zero
/* 7B44 */ jalr   $t9
/* 7B48 */ nop
/* 7B4C */ lw     $gp, 0x18($sp)
.L7B50:
/* 7B50 */ lw     $ra, 0x1C($sp)
.L7B54:
/* 7B54 */ lw     $s0, 0x14($sp)
/* 7B58 */ addiu  $sp, $sp, 0x30
/* 7B5C */ jr     $ra
/* 7B60 */ nop

# Finds the start and number of key frames of each of the 19 curves.
# export 7
glabel animseqIndexCurves
/* 7B64 */ or     $v0, $zero, $zero
/* 7B68 */ or     $v1, $a0, $zero
.L7B6C:
/* 7B6C */ addiu  $v0, $v0, 0x1
/* 7B70 */ slti   $at, $v0, 0x13
/* 7B74 */ sh     $zero, 0xCE($v1)
/* 7B78 */ bnez   $at, .L7B6C
/* 7B7C */ addiu  $v1, $v1, 0x2
/* 7B80 */ lh     $a1, 0x70($a0)
/* 7B84 */ or     $v1, $zero, $zero
/* 7B88 */ or     $v0, $zero, $zero
/* 7B8C */ blez   $a1, .L7C08
/* 7B90 */ or     $t1, $a0, $zero
.L7B94:
/* 7B94 */ slt    $at, $v0, $a1
/* 7B98 */ beqz   $at, .L7BE4
/* 7B9C */ or     $a2, $zero, $zero
/* 7BA0 */ lw     $t6, 0xA4($a0)
/* 7BA4 */ sll    $t7, $v0, 3
/* 7BA8 */ addu   $t0, $v0, $zero
/* 7BAC */ addu   $a3, $t6, $t7
/* 7BB0 */ lb     $t8, 0x5($a3)
/* 7BB4 */ andi   $t9, $t8, 0x1F
/* 7BB8 */ bne    $v1, $t9, .L7BE4
/* 7BBC */ addiu  $t0, $t0, 0x1
.L7BC0:
/* 7BC0 */ slt    $at, $t0, $a1
/* 7BC4 */ beqz   $at, .L7BE4
/* 7BC8 */ addiu  $a2, $a2, 0x1
/* 7BCC */ sll    $t2, $a2, 3
/* 7BD0 */ addu   $t3, $a3, $t2
/* 7BD4 */ lb     $t4, 0x5($t3)
/* 7BD8 */ andi   $t5, $t4, 0x1F
/* 7BDC */ beql   $v1, $t5, .L7BC0
/* 7BE0 */ addiu  $t0, $t0, 0x1
.L7BE4:
/* 7BE4 */ sh     $a2, 0xCE($t1)
/* 7BE8 */ sh     $v0, 0xA8($t1)
/* 7BEC */ lh     $a1, 0x70($a0)
/* 7BF0 */ addu   $v0, $v0, $a2
/* 7BF4 */ addiu  $v1, $v1, 0x1
/* 7BF8 */ slt    $at, $v0, $a1
/* 7BFC */ bnez   $at, .L7B94
/* 7C00 */ addiu  $t1, $t1, 0x2
/* 7C04 */ or     $v0, $zero, $zero
.L7C08:
/* 7C08 */ lh     $t7, 0x6E($a0)
/* 7C0C */ addiu  $t6, $zero, 0x3E8
/* 7C10 */ sh     $t6, 0x68($a0)
/* 7C14 */ blez   $t7, .L7C64
/* 7C18 */ nop
/* 7C1C */ lw     $t8, 0xA0($a0)
/* 7C20 */ sll    $t9, $v0, 2
/* 7C24 */ addiu  $a1, $zero, -0x1
/* 7C28 */ addu   $v1, $t8, $t9
/* 7C2C */ lb     $t2, 0x0($v1)
.L7C30:
/* 7C30 */ addiu  $v0, $v0, 0x1
/* 7C34 */ slti   $at, $v0, 0x2
/* 7C38 */ bne    $a1, $t2, .L7C4C
/* 7C3C */ nop
/* 7C40 */ lh     $t3, 0x2($v1)
/* 7C44 */ addiu  $t4, $t3, 0x1
/* 7C48 */ sh     $t4, 0x68($a0)
.L7C4C:
/* 7C4C */ beqz   $at, .L7C64
/* 7C50 */ addiu  $v1, $v1, 0x4
/* 7C54 */ lh     $t5, 0x6E($a0)
/* 7C58 */ slt    $at, $v0, $t5
/* 7C5C */ bnel   $at, $zero, .L7C30
/* 7C60 */ lb     $t2, 0x0($v1)
.L7C64:
/* 7C64 */ jr     $ra
/* 7C68 */ nop

# Frees the event data and the path of an actor.
# export 8
glabel animseqFreeActor
/* 7C6C */ lui    $gp, 0x0
/* 7C70 */ ori    $gp, $gp, 0x0
/* 7C74 */ nop
/* 7C78 */ addiu  $sp, $sp, -0x20
/* 7C7C */ sw     $ra, 0x1C($sp)
/* 7C80 */ sw     $gp, 0x18($sp)
/* 7C84 */ or     $a1, $a0, $zero
/* 7C88 */ lw     $a2, 0xA0($a1)
/* 7C8C */ beql   $a2, $zero, .L7CBC
/* 7C90 */ lw     $a0, 0x2C($a1)
/* 7C94 */ lw     $t9, GOT_mmFree($gp)
/* 7C98 */ or     $a0, $a2, $zero
/* 7C9C */ sw     $a1, 0x20($sp)
/* 7CA0 */ jalr   $t9
/* 7CA4 */ nop
/* 7CA8 */ lw     $a1, 0x20($sp)
/* 7CAC */ lw     $gp, 0x18($sp)
/* 7CB0 */ sw     $zero, 0xA0($a1)
/* 7CB4 */ sw     $zero, 0xA4($a1)
/* 7CB8 */ lw     $a0, 0x2C($a1)
.L7CBC:
/* 7CBC */ beql   $a0, $zero, .L7CE4
/* 7CC0 */ lw     $ra, 0x1C($sp)
/* 7CC4 */ lw     $t9, GOT_mmFree($gp)
/* 7CC8 */ sw     $a1, 0x20($sp)
/* 7CCC */ jalr   $t9
/* 7CD0 */ nop
/* 7CD4 */ lw     $a1, 0x20($sp)
/* 7CD8 */ lw     $gp, 0x18($sp)
/* 7CDC */ sw     $zero, 0x2C($a1)
/* 7CE0 */ lw     $ra, 0x1C($sp)
.L7CE4:
/* 7CE4 */ addiu  $sp, $sp, 0x20
/* 7CE8 */ jr     $ra
/* 7CEC */ nop

# Per frame: advances all slots and starts the queued ones.
# export 9
glabel animseqUpdateAll
/* 7CF0 */ lui    $gp, 0x0
/* 7CF4 */ ori    $gp, $gp, 0x0
/* 7CF8 */ nop
/* 7CFC */ addiu  $sp, $sp, -0x148
/* 7D00 */ sw     $ra, 0x3C($sp)
/* 7D04 */ sw     $fp, 0x38($sp)
/* 7D08 */ sw     $gp, 0x34($sp)
/* 7D0C */ sw     $s7, 0x30($sp)
/* 7D10 */ sw     $s6, 0x2C($sp)
/* 7D14 */ sw     $s5, 0x28($sp)
/* 7D18 */ sw     $s4, 0x24($sp)
/* 7D1C */ sw     $s3, 0x20($sp)
/* 7D20 */ sw     $s2, 0x1C($sp)
/* 7D24 */ sw     $s1, 0x18($sp)
/* 7D28 */ sw     $s0, 0x14($sp)
/* 7D2C */ lw     $t9, GOT_objGetList($gp)
/* 7D30 */ addiu  $a0, $sp, 0x60
/* 7D34 */ addiu  $a1, $sp, 0x64
/* 7D38 */ jalr   $t9
/* 7D3C */ nop
/* 7D40 */ lw     $gp, 0x34($sp)
/* 7D44 */ sw     $v0, 0x68($sp)
/* 7D48 */ addiu  $t2, $zero, 0x1
/* 7D4C */ lw     $a0, GOT_data($gp)
/* 7D50 */ lw     $v1, GOT_data($gp)
/* 7D54 */ addiu  $t1, $zero, -0x1
/* 7D58 */ addiu  $a0, $a0, %lo(data_4)
/* 7D5C */ lh     $t6, 0x0($a0)
/* 7D60 */ lh     $v1, %lo(data_0)($v1)
/* 7D64 */ beq    $t6, $v1, .L7D70
/* 7D68 */ nop
/* 7D6C */ sh     $v1, 0x0($a0)
.L7D70:
/* 7D70 */ lw     $v0, GOT_bss($gp)
/* 7D74 */ lw     $at, GOT_bss($gp)
/* 7D78 */ lb     $v0, %lo(bss_D8)($v0)
/* 7D7C */ sb     $zero, %lo(bss_1C8)($at)
/* 7D80 */ beqz   $v0, .L7DA8
/* 7D84 */ nop
/* 7D88 */ lw     $t7, GOT_bss($gp)
/* 7D8C */ lb     $t7, %lo(bss_A8)($t7)
/* 7D90 */ bnez   $t7, .L7DA8
/* 7D94 */ nop
/* 7D98 */ lw     $t4, GOT_D_8008C950($gp)
/* 7D9C */ lw     $at, GOT_bss($gp)
/* 7DA0 */ lbu    $t8, 0x0($t4)
/* 7DA4 */ sb     $t8, %lo(bss_1C8)($at)
.L7DA8:
/* 7DA8 */ lw     $at, GOT_bss($gp)
/* 7DAC */ lw     $t9, GOT_bss($gp)
/* 7DB0 */ lw     $t7, GOT_bss($gp)
/* 7DB4 */ sb     $v0, %lo(bss_A8)($at)
/* 7DB8 */ lw     $at, GOT_bss($gp)
/* 7DBC */ lh     $t9, %lo(bss_258)($t9)
/* 7DC0 */ addiu  $t6, $zero, -0x1
/* 7DC4 */ lbu    $t7, %lo(bss_490)($t7)
/* 7DC8 */ sh     $t9, %lo(bss_1F8)($at)
/* 7DCC */ lw     $at, GOT_bss($gp)
/* 7DD0 */ addiu  $t3, $zero, 0x2
/* 7DD4 */ lw     $t4, GOT_D_8008C950($gp)
/* 7DD8 */ sh     $t6, %lo(bss_258)($at)
/* 7DDC */ lw     $at, GOT_bss($gp)
/* 7DE0 */ bne    $t3, $t7, .L7DF8
/* 7DE4 */ sb     $zero, %lo(bss_D8)($at)
/* 7DE8 */ lw     $at, GOT_bss($gp)
/* 7DEC */ addiu  $t8, $zero, 0x1
/* 7DF0 */ b      .L7E00
/* 7DF4 */ sb     $t8, %lo(bss_490)($at)
.L7DF8:
/* 7DF8 */ lw     $at, GOT_bss($gp)
/* 7DFC */ sb     $zero, %lo(bss_490)($at)
.L7E00:
/* 7E00 */ lw     $a0, GOT_bss($gp)
/* 7E04 */ lw     $a1, GOT_bss($gp)
/* 7E08 */ lw     $a2, GOT_bss($gp)
/* 7E0C */ lw     $t0, GOT_bss($gp)
/* 7E10 */ lw     $a3, GOT_bss($gp)
/* 7E14 */ lw     $v0, GOT_bss($gp)
/* 7E18 */ lw     $t5, GOT_bss($gp)
/* 7E1C */ addiu  $a0, $a0, %lo(bss_1C9)
/* 7E20 */ addiu  $a1, $a1, %lo(bss_D9)
/* 7E24 */ addiu  $a2, $a2, %lo(bss_A9)
/* 7E28 */ addiu  $t0, $t0, %lo(bss_1FA)
/* 7E2C */ addiu  $a3, $a3, %lo(bss_25A)
/* 7E30 */ addiu  $v0, $v0, %lo(bss_491)
/* 7E34 */ addiu  $t5, $t5, %lo(bss_4BD)
.L7E38:
/* 7E38 */ lb     $v1, 0x0($a1)
/* 7E3C */ sb     $zero, 0x0($a0)
/* 7E40 */ beql   $v1, $zero, .L7E60
/* 7E44 */ lbu    $t8, 0x0($v0)
/* 7E48 */ lb     $t9, 0x0($a2)
/* 7E4C */ bnel   $t9, $zero, .L7E60
/* 7E50 */ lbu    $t8, 0x0($v0)
/* 7E54 */ lbu    $t6, 0x0($t4)
/* 7E58 */ sb     $t6, 0x0($a0)
/* 7E5C */ lbu    $t8, 0x0($v0)
.L7E60:
/* 7E60 */ lh     $t7, 0x0($a3)
/* 7E64 */ sb     $v1, 0x0($a2)
/* 7E68 */ sb     $zero, 0x0($a1)
/* 7E6C */ sh     $t1, 0x0($a3)
/* 7E70 */ bne    $t3, $t8, .L7E80
/* 7E74 */ sh     $t7, 0x0($t0)
/* 7E78 */ b      .L7E84
/* 7E7C */ sb     $t2, 0x0($v0)
.L7E80:
/* 7E80 */ sb     $zero, 0x0($v0)
.L7E84:
/* 7E84 */ lb     $v1, 0x1($a1)
/* 7E88 */ sb     $zero, 0x1($a0)
/* 7E8C */ beql   $v1, $zero, .L7EAC
/* 7E90 */ lbu    $t8, 0x1($v0)
/* 7E94 */ lb     $t9, 0x1($a2)
/* 7E98 */ bnel   $t9, $zero, .L7EAC
/* 7E9C */ lbu    $t8, 0x1($v0)
/* 7EA0 */ lbu    $t6, 0x0($t4)
/* 7EA4 */ sb     $t6, 0x1($a0)
/* 7EA8 */ lbu    $t8, 0x1($v0)
.L7EAC:
/* 7EAC */ lh     $t7, 0x2($a3)
/* 7EB0 */ sh     $t1, 0x2($a3)
/* 7EB4 */ sb     $v1, 0x1($a2)
/* 7EB8 */ sb     $zero, 0x1($a1)
/* 7EBC */ bne    $t3, $t8, .L7ECC
/* 7EC0 */ sh     $t7, 0x2($t0)
/* 7EC4 */ b      .L7ED0
/* 7EC8 */ sb     $t2, 0x1($v0)
.L7ECC:
/* 7ECC */ sb     $zero, 0x1($v0)
.L7ED0:
/* 7ED0 */ addiu  $v0, $v0, 0x2
/* 7ED4 */ addiu  $a0, $a0, 0x2
/* 7ED8 */ addiu  $a1, $a1, 0x2
/* 7EDC */ addiu  $a2, $a2, 0x2
/* 7EE0 */ addiu  $t0, $t0, 0x4
/* 7EE4 */ bne    $v0, $t5, .L7E38
/* 7EE8 */ addiu  $a3, $a3, 0x4
/* 7EEC */ lw     $v0, GOT_bss($gp)
/* 7EF0 */ sw     $zero, 0xCC($sp)
/* 7EF4 */ lb     $v0, %lo(bss_6F8)($v0)
/* 7EF8 */ blez   $v0, .L80D8
/* 7EFC */ sll    $t9, $v0, 2
/* 7F00 */ lw     $t6, GOT_bss($gp)
/* 7F04 */ subu   $t9, $t9, $v0
/* 7F08 */ sll    $t9, $t9, 1
/* 7F0C */ addiu  $t6, $t6, %lo(bss_698)
/* 7F10 */ addu   $t7, $t9, $t6
/* 7F14 */ sw     $t7, 0x58($sp)
/* 7F18 */ lw     $t8, 0x58($sp)
.L7F1C:
/* 7F1C */ lw     $t6, GOT_bss($gp)
/* 7F20 */ or     $s5, $zero, $zero
/* 7F24 */ addiu  $t9, $t8, -0x6
/* 7F28 */ sw     $t9, 0x58($sp)
/* 7F2C */ lh     $s7, 0x0($t9)
/* 7F30 */ addiu  $t6, $t6, %lo(bss_138)
/* 7F34 */ lw     $t8, GOT_bss($gp)
/* 7F38 */ addu   $t7, $s7, $t6
/* 7F3C */ lw     $t6, GOT_bss($gp)
/* 7F40 */ lh     $fp, 0x2($t9)
/* 7F44 */ sb     $zero, 0x0($t7)
/* 7F48 */ addiu  $t8, $t8, %lo(bss_108)
/* 7F4C */ addu   $t9, $s7, $t8
/* 7F50 */ addiu  $t6, $t6, %lo(bss_198)
/* 7F54 */ sb     $zero, 0x0($t9)
/* 7F58 */ addu   $t7, $s7, $t6
/* 7F5C */ sb     $zero, 0x0($t7)
/* 7F60 */ lw     $t8, 0x64($sp)
/* 7F64 */ addiu  $s6, $zero, 0x1
/* 7F68 */ lw     $s3, 0x68($sp)
/* 7F6C */ blez   $t8, .L8008
/* 7F70 */ or     $s4, $zero, $zero
/* 7F74 */ lw     $s0, 0x0($s3)
.L7F78:
/* 7F78 */ addiu  $at, $zero, 0x10
/* 7F7C */ lh     $t9, 0x44($s0)
/* 7F80 */ bnel   $t9, $at, .L7FF0
/* 7F84 */ lw     $t6, 0x64($sp)
/* 7F88 */ lw     $v0, 0x4C($s0)
/* 7F8C */ lw     $s1, 0xB8($s0)
/* 7F90 */ beql   $v0, $zero, .L7FF0
/* 7F94 */ lw     $t6, 0x64($sp)
/* 7F98 */ lb     $t6, 0x1F($v0)
/* 7F9C */ bnel   $s7, $t6, .L7FF0
/* 7FA0 */ lw     $t6, 0x64($sp)
/* 7FA4 */ lh     $t9, 0x1C($v0)
/* 7FA8 */ sll    $t7, $s5, 2
/* 7FAC */ addiu  $t8, $sp, 0xE0
/* 7FB0 */ slti   $at, $t9, 0x4
/* 7FB4 */ bnez   $at, .L7FE0
/* 7FB8 */ addu   $s2, $t7, $t8
/* 7FBC */ lw     $t9, GOT_page1($gp)
/* 7FC0 */ or     $a0, $s0, $zero
/* 7FC4 */ addiu  $t9, $t9, %lo(animseqFindObject)
/* 7FC8 */ jalr   $t9
/* 7FCC */ nop
/* 7FD0 */ bnez   $v0, .L7FE0
/* 7FD4 */ lw     $gp, 0x34($sp)
/* 7FD8 */ b      .L7FE4
/* 7FDC */ or     $s6, $zero, $zero
.L7FE0:
/* 7FE0 */ sw     $zero, 0x0($s1)
.L7FE4:
/* 7FE4 */ sw     $s0, 0x0($s2)
/* 7FE8 */ addiu  $s5, $s5, 0x1
/* 7FEC */ lw     $t6, 0x64($sp)
.L7FF0:
/* 7FF0 */ addiu  $s4, $s4, 0x1
/* 7FF4 */ addiu  $s3, $s3, 0x4
/* 7FF8 */ slt    $at, $s4, $t6
/* 7FFC */ bnel   $at, $zero, .L7F78
/* 8000 */ lw     $s0, 0x0($s3)
/* 8004 */ or     $s4, $zero, $zero
.L8008:
/* 8008 */ blez   $s5, .L8090
/* 800C */ addiu  $s2, $sp, 0xE0
.L8010:
/* 8010 */ lw     $s0, 0x0($s2)
/* 8014 */ lw     $v0, 0x4C($s0)
/* 8018 */ beql   $v0, $zero, .L8088
/* 801C */ addiu  $s4, $s4, 0x1
/* 8020 */ lb     $t7, 0x1F($v0)
/* 8024 */ bnel   $s7, $t7, .L8088
/* 8028 */ addiu  $s4, $s4, 0x1
/* 802C */ beqz   $s6, .L807C
/* 8030 */ lw     $s1, 0xB8($s0)
/* 8034 */ addiu  $t8, $zero, 0x2
/* 8038 */ sb     $t8, 0x8B($s1)
/* 803C */ sh     $fp, 0x6A($s1)
/* 8040 */ lw     $t9, GOT_animseqUpdateActor($gp)
/* 8044 */ or     $a0, $s0, $zero
/* 8048 */ addiu  $a1, $zero, 0x1
/* 804C */ jalr   $t9
/* 8050 */ nop
/* 8054 */ lw     $gp, 0x34($sp)
/* 8058 */ or     $a0, $s0, $zero
/* 805C */ addiu  $a1, $s0, 0x18
/* 8060 */ lw     $t9, GOT_objGetWorldPosition($gp)
/* 8064 */ addiu  $a2, $s0, 0x1C
/* 8068 */ addiu  $a3, $s0, 0x20
/* 806C */ jalr   $t9
/* 8070 */ nop
/* 8074 */ b      .L8084
/* 8078 */ lw     $gp, 0x34($sp)
.L807C:
/* 807C */ addiu  $t9, $zero, 0x3
/* 8080 */ sb     $t9, 0x8B($s1)
.L8084:
/* 8084 */ addiu  $s4, $s4, 0x1
.L8088:
/* 8088 */ bne    $s4, $s5, .L8010
/* 808C */ addiu  $s2, $s2, 0x4
.L8090:
/* 8090 */ bnez   $s6, .L80C0
/* 8094 */ lw     $t6, 0xCC($sp)
/* 8098 */ sll    $t7, $t6, 2
/* 809C */ subu   $t7, $t7, $t6
/* 80A0 */ sll    $t7, $t7, 1
/* 80A4 */ addiu  $t8, $sp, 0x6C
/* 80A8 */ addu   $v0, $t7, $t8
/* 80AC */ sh     $s7, 0x0($v0)
/* 80B0 */ sh     $fp, 0x2($v0)
/* 80B4 */ lw     $t9, 0xCC($sp)
/* 80B8 */ addiu  $t6, $t9, 0x1
/* 80BC */ sw     $t6, 0xCC($sp)
.L80C0:
/* 80C0 */ lw     $t8, GOT_bss($gp)
/* 80C4 */ lw     $t7, 0x58($sp)
/* 80C8 */ addiu  $t8, $t8, %lo(bss_69E)
/* 80CC */ sltu   $at, $t7, $t8
/* 80D0 */ beql   $at, $zero, .L7F1C
/* 80D4 */ lw     $t8, 0x58($sp)
.L80D8:
/* 80D8 */ lw     $t9, 0xCC($sp)
/* 80DC */ or     $s4, $zero, $zero
/* 80E0 */ blez   $t9, .L81BC
/* 80E4 */ andi   $a2, $t9, 0x3
/* 80E8 */ beqz   $a2, .L813C
/* 80EC */ or     $a0, $a2, $zero
/* 80F0 */ lw     $t6, GOT_bss($gp)
/* 80F4 */ sll    $a1, $zero, 2
/* 80F8 */ subu   $a1, $a1, $zero
/* 80FC */ sll    $a1, $a1, 1
/* 8100 */ addiu  $t7, $sp, 0x6C
/* 8104 */ addiu  $t6, $t6, %lo(bss_698)
/* 8108 */ addu   $v1, $a1, $t6
/* 810C */ addu   $v0, $a1, $t7
.L8110:
/* 8110 */ lh     $t8, 0x0($v0)
/* 8114 */ lh     $t9, 0x2($v0)
/* 8118 */ addiu  $s4, $s4, 0x1
/* 811C */ addiu  $v1, $v1, 0x6
/* 8120 */ addiu  $v0, $v0, 0x6
/* 8124 */ sh     $t8, -0x6($v1)
/* 8128 */ bne    $a0, $s4, .L8110
/* 812C */ sh     $t9, -0x4($v1)
/* 8130 */ lw     $t6, 0xCC($sp)
/* 8134 */ beql   $s4, $t6, .L81C0
/* 8138 */ lw     $t7, 0xCC($sp)
.L813C:
/* 813C */ lw     $t9, 0xCC($sp)
/* 8140 */ lw     $t7, GOT_bss($gp)
/* 8144 */ sll    $a1, $s4, 2
/* 8148 */ subu   $a1, $a1, $s4
/* 814C */ sll    $t6, $t9, 2
/* 8150 */ sll    $a1, $a1, 1
/* 8154 */ addiu  $t8, $sp, 0x6C
/* 8158 */ subu   $t6, $t6, $t9
/* 815C */ sll    $t6, $t6, 1
/* 8160 */ addiu  $t7, $t7, %lo(bss_698)
/* 8164 */ addu   $v1, $a1, $t7
/* 8168 */ addu   $a0, $t6, $t8
/* 816C */ addu   $v0, $a1, $t8
.L8170:
/* 8170 */ lh     $t6, 0x6($v0)
/* 8174 */ lh     $t8, 0x8($v0)
/* 8178 */ lh     $t7, 0x0($v0)
/* 817C */ lh     $t9, 0x2($v0)
/* 8180 */ sh     $t6, 0x6($v1)
/* 8184 */ sh     $t8, 0x8($v1)
/* 8188 */ sh     $t7, 0x0($v1)
/* 818C */ sh     $t9, 0x2($v1)
/* 8190 */ lh     $t9, 0xE($v0)
/* 8194 */ lh     $t7, 0xC($v0)
/* 8198 */ lh     $t8, 0x14($v0)
/* 819C */ lh     $t6, 0x12($v0)
/* 81A0 */ addiu  $v0, $v0, 0x18
/* 81A4 */ addiu  $v1, $v1, 0x18
/* 81A8 */ sh     $t9, -0xA($v1)
/* 81AC */ sh     $t7, -0xC($v1)
/* 81B0 */ sh     $t8, -0x4($v1)
/* 81B4 */ bne    $v0, $a0, .L8170
/* 81B8 */ sh     $t6, -0x6($v1)
.L81BC:
/* 81BC */ lw     $t7, 0xCC($sp)
.L81C0:
/* 81C0 */ lw     $at, GOT_bss($gp)
/* 81C4 */ lw     $s0, 0x14($sp)
/* 81C8 */ lw     $s1, 0x18($sp)
/* 81CC */ sb     $t7, %lo(bss_6F8)($at)
/* 81D0 */ lw     $ra, 0x3C($sp)
/* 81D4 */ lw     $s2, 0x1C($sp)
/* 81D8 */ lw     $s3, 0x20($sp)
/* 81DC */ lw     $s4, 0x24($sp)
/* 81E0 */ lw     $s5, 0x28($sp)
/* 81E4 */ lw     $s6, 0x2C($sp)
/* 81E8 */ lw     $s7, 0x30($sp)
/* 81EC */ lw     $fp, 0x38($sp)
/* 81F0 */ jr     $ra
/* 81F4 */ addiu  $sp, $sp, 0x148

# Finds the object an actor should play.
glabel animseqFindObject
/* 81F8 */ lui    $gp, 0x0
/* 81FC */ ori    $gp, $gp, 0x0
/* 8200 */ nop
/* 8204 */ addiu  $sp, $sp, -0x78
/* 8208 */ sw     $ra, 0x1C($sp)
/* 820C */ sw     $gp, 0x18($sp)
/* 8210 */ or     $a2, $a0, $zero
/* 8214 */ lw     $v0, 0xB8($a2)
/* 8218 */ lw     $a1, 0x118($v0)
/* 821C */ beqz   $a1, .L823C
/* 8220 */ nop
/* 8224 */ lw     $t9, GOT_objFindByPlacementId($gp)
/* 8228 */ or     $a0, $a1, $zero
/* 822C */ jalr   $t9
/* 8230 */ nop
/* 8234 */ b      .L8588
/* 8238 */ lw     $gp, 0x18($sp)
.L823C:
/* 823C */ lw     $t9, GOT_objGetList($gp)
/* 8240 */ addiu  $a0, $sp, 0x6C
/* 8244 */ addiu  $a1, $sp, 0x70
/* 8248 */ jalr   $t9
/* 824C */ sw     $a2, 0x78($sp)
/* 8250 */ lw     $a2, 0x78($sp)
/* 8254 */ addiu  $at, $zero, 0x1F
/* 8258 */ lw     $gp, 0x18($sp)
/* 825C */ lw     $v1, 0x4C($a2)
/* 8260 */ lh     $t0, 0x1C($v1)
/* 8264 */ addiu  $t0, $t0, -0x4
/* 8268 */ beq    $t0, $at, .L8278
/* 826C */ nop
/* 8270 */ bnez   $t0, .L828C
/* 8274 */ addiu  $at, $zero, 0x24
.L8278:
/* 8278 */ lw     $t9, GOT_objGetPlayer($gp)
/* 827C */ jalr   $t9
/* 8280 */ nop
/* 8284 */ b      .L8588
/* 8288 */ lw     $gp, 0x18($sp)
.L828C:
/* 828C */ beq    $t0, $at, .L829C
/* 8290 */ addiu  $at, $zero, 0x25
/* 8294 */ bne    $t0, $at, .L82B0
/* 8298 */ or     $t1, $zero, $zero
.L829C:
/* 829C */ lw     $t9, GOT_objGetSidekick($gp)
/* 82A0 */ jalr   $t9
/* 82A4 */ nop
/* 82A8 */ b      .L8588
/* 82AC */ lw     $gp, 0x18($sp)
.L82B0:
/* 82B0 */ lw     $t6, 0x70($sp)
/* 82B4 */ lui    $at, 0xBF80
/* 82B8 */ mtc1   $at, $f14
/* 82BC */ blez   $t6, .L8584
/* 82C0 */ or     $a3, $zero, $zero
/* 82C4 */ andi   $v1, $t6, 0x3
/* 82C8 */ beqz   $v1, .L8370
/* 82CC */ or     $t2, $v1, $zero
/* 82D0 */ sll    $t7, $zero, 2
/* 82D4 */ mtc1   $zero, $f16
/* 82D8 */ addu   $a1, $v0, $t7
.L82DC:
/* 82DC */ lw     $a0, 0x0($a1)
/* 82E0 */ addiu  $a3, $a3, 0x1
/* 82E4 */ lh     $t8, 0x46($a0)
/* 82E8 */ bne    $t0, $t8, .L835C
/* 82EC */ nop
/* 82F0 */ lwc1   $f4, 0xC($a2)
/* 82F4 */ lwc1   $f6, 0xC($a0)
/* 82F8 */ c.lt.s $f14, $f16
/* 82FC */ lwc1   $f8, 0x10($a2)
/* 8300 */ sub.s  $f0, $f4, $f6
/* 8304 */ lwc1   $f4, 0x14($a0)
/* 8308 */ lwc1   $f10, 0x10($a0)
/* 830C */ lwc1   $f18, 0x14($a2)
/* 8310 */ sub.s  $f2, $f8, $f10
/* 8314 */ bc1t   .L8344
/* 8318 */ sub.s  $f12, $f18, $f4
/* 831C */ mul.s  $f6, $f0, $f0
/* 8320 */ nop
/* 8324 */ mul.s  $f8, $f2, $f2
/* 8328 */ add.s  $f10, $f6, $f8
/* 832C */ mul.s  $f18, $f12, $f12
/* 8330 */ add.s  $f4, $f10, $f18
/* 8334 */ c.lt.s $f4, $f14
/* 8338 */ nop
/* 833C */ bc1f   .L835C
/* 8340 */ nop
.L8344:
/* 8344 */ mul.s  $f6, $f0, $f0
/* 8348 */ or     $t1, $a0, $zero
/* 834C */ mul.s  $f8, $f2, $f2
/* 8350 */ add.s  $f10, $f6, $f8
/* 8354 */ mul.s  $f18, $f12, $f12
/* 8358 */ add.s  $f14, $f10, $f18
.L835C:
/* 835C */ bne    $t2, $a3, .L82DC
/* 8360 */ addiu  $a1, $a1, 0x4
/* 8364 */ lw     $t9, 0x70($sp)
/* 8368 */ beql   $a3, $t9, .L8588
/* 836C */ or     $v0, $t1, $zero
.L8370:
/* 8370 */ lw     $t3, 0x70($sp)
/* 8374 */ sll    $t2, $a3, 2
/* 8378 */ mtc1   $zero, $f16
/* 837C */ sll    $t4, $t3, 2
/* 8380 */ or     $t3, $t4, $zero
/* 8384 */ addu   $a1, $v0, $t2
.L8388:
/* 8388 */ lw     $a0, 0x0($a1)
/* 838C */ addiu  $t2, $t2, 0x10
/* 8390 */ lh     $t5, 0x46($a0)
/* 8394 */ bnel   $t0, $t5, .L840C
/* 8398 */ lw     $v1, 0x4($a1)
/* 839C */ lwc1   $f4, 0xC($a2)
/* 83A0 */ lwc1   $f6, 0xC($a0)
/* 83A4 */ c.lt.s $f14, $f16
/* 83A8 */ lwc1   $f8, 0x10($a2)
/* 83AC */ sub.s  $f0, $f4, $f6
/* 83B0 */ lwc1   $f10, 0x10($a0)
/* 83B4 */ lwc1   $f4, 0x14($a0)
/* 83B8 */ lwc1   $f18, 0x14($a2)
/* 83BC */ sub.s  $f2, $f8, $f10
/* 83C0 */ bc1t   .L83F0
/* 83C4 */ sub.s  $f12, $f18, $f4
/* 83C8 */ mul.s  $f6, $f0, $f0
/* 83CC */ nop
/* 83D0 */ mul.s  $f8, $f2, $f2
/* 83D4 */ add.s  $f10, $f6, $f8
/* 83D8 */ mul.s  $f18, $f12, $f12
/* 83DC */ add.s  $f4, $f10, $f18
/* 83E0 */ c.lt.s $f4, $f14
/* 83E4 */ nop
/* 83E8 */ bc1f   .L8408
/* 83EC */ nop
.L83F0:
/* 83F0 */ mul.s  $f6, $f0, $f0
/* 83F4 */ or     $t1, $a0, $zero
/* 83F8 */ mul.s  $f8, $f2, $f2
/* 83FC */ add.s  $f10, $f6, $f8
/* 8400 */ mul.s  $f18, $f12, $f12
/* 8404 */ add.s  $f14, $f10, $f18
.L8408:
/* 8408 */ lw     $v1, 0x4($a1)
.L840C:
/* 840C */ lh     $t6, 0x46($v1)
/* 8410 */ bnel   $t0, $t6, .L8488
/* 8414 */ lw     $v1, 0x8($a1)
/* 8418 */ lwc1   $f4, 0xC($a2)
/* 841C */ lwc1   $f6, 0xC($v1)
/* 8420 */ c.lt.s $f14, $f16
/* 8424 */ lwc1   $f8, 0x10($a2)
/* 8428 */ sub.s  $f0, $f4, $f6
/* 842C */ lwc1   $f4, 0x14($v1)
/* 8430 */ lwc1   $f10, 0x10($v1)
/* 8434 */ lwc1   $f18, 0x14($a2)
/* 8438 */ sub.s  $f2, $f8, $f10
/* 843C */ bc1t   .L846C
/* 8440 */ sub.s  $f12, $f18, $f4
/* 8444 */ mul.s  $f6, $f0, $f0
/* 8448 */ nop
/* 844C */ mul.s  $f8, $f2, $f2
/* 8450 */ add.s  $f10, $f6, $f8
/* 8454 */ mul.s  $f18, $f12, $f12
/* 8458 */ add.s  $f4, $f10, $f18
/* 845C */ c.lt.s $f4, $f14
/* 8460 */ nop
/* 8464 */ bc1f   .L8484
/* 8468 */ nop
.L846C:
/* 846C */ mul.s  $f6, $f0, $f0
/* 8470 */ or     $t1, $v1, $zero
/* 8474 */ mul.s  $f8, $f2, $f2
/* 8478 */ add.s  $f10, $f6, $f8
/* 847C */ mul.s  $f18, $f12, $f12
/* 8480 */ add.s  $f14, $f10, $f18
.L8484:
/* 8484 */ lw     $v1, 0x8($a1)
.L8488:
/* 8488 */ lh     $t7, 0x46($v1)
/* 848C */ bnel   $t0, $t7, .L8504
/* 8490 */ lw     $v1, 0xC($a1)
/* 8494 */ lwc1   $f4, 0xC($a2)
/* 8498 */ lwc1   $f6, 0xC($v1)
/* 849C */ c.lt.s $f14, $f16
/* 84A0 */ lwc1   $f8, 0x10($a2)
/* 84A4 */ sub.s  $f0, $f4, $f6
/* 84A8 */ lwc1   $f4, 0x14($v1)
/* 84AC */ lwc1   $f10, 0x10($v1)
/* 84B0 */ lwc1   $f18, 0x14($a2)
/* 84B4 */ sub.s  $f2, $f8, $f10
/* 84B8 */ bc1t   .L84E8
/* 84BC */ sub.s  $f12, $f18, $f4
/* 84C0 */ mul.s  $f6, $f0, $f0
/* 84C4 */ nop
/* 84C8 */ mul.s  $f8, $f2, $f2
/* 84CC */ add.s  $f10, $f6, $f8
/* 84D0 */ mul.s  $f18, $f12, $f12
/* 84D4 */ add.s  $f4, $f10, $f18
/* 84D8 */ c.lt.s $f4, $f14
/* 84DC */ nop
/* 84E0 */ bc1f   .L8500
/* 84E4 */ nop
.L84E8:
/* 84E8 */ mul.s  $f6, $f0, $f0
/* 84EC */ or     $t1, $v1, $zero
/* 84F0 */ mul.s  $f8, $f2, $f2
/* 84F4 */ add.s  $f10, $f6, $f8
/* 84F8 */ mul.s  $f18, $f12, $f12
/* 84FC */ add.s  $f14, $f10, $f18
.L8500:
/* 8500 */ lw     $v1, 0xC($a1)
.L8504:
/* 8504 */ lh     $t8, 0x46($v1)
/* 8508 */ bne    $t0, $t8, .L857C
/* 850C */ nop
/* 8510 */ lwc1   $f4, 0xC($a2)
/* 8514 */ lwc1   $f6, 0xC($v1)
/* 8518 */ c.lt.s $f14, $f16
/* 851C */ lwc1   $f8, 0x10($a2)
/* 8520 */ sub.s  $f0, $f4, $f6
/* 8524 */ lwc1   $f4, 0x14($v1)
/* 8528 */ lwc1   $f10, 0x10($v1)
/* 852C */ lwc1   $f18, 0x14($a2)
/* 8530 */ sub.s  $f2, $f8, $f10
/* 8534 */ bc1t   .L8564
/* 8538 */ sub.s  $f12, $f18, $f4
/* 853C */ mul.s  $f6, $f0, $f0
/* 8540 */ nop
/* 8544 */ mul.s  $f8, $f2, $f2
/* 8548 */ add.s  $f10, $f6, $f8
/* 854C */ mul.s  $f18, $f12, $f12
/* 8550 */ add.s  $f4, $f10, $f18
/* 8554 */ c.lt.s $f4, $f14
/* 8558 */ nop
/* 855C */ bc1f   .L857C
/* 8560 */ nop
.L8564:
/* 8564 */ mul.s  $f6, $f0, $f0
/* 8568 */ or     $t1, $v1, $zero
/* 856C */ mul.s  $f8, $f2, $f2
/* 8570 */ add.s  $f10, $f6, $f8
/* 8574 */ mul.s  $f18, $f12, $f12
/* 8578 */ add.s  $f14, $f10, $f18
.L857C:
/* 857C */ bne    $t2, $t3, .L8388
/* 8580 */ addiu  $a1, $a1, 0x10
.L8584:
/* 8584 */ or     $v0, $t1, $zero
.L8588:
/* 8588 */ lw     $ra, 0x1C($sp)
/* 858C */ addiu  $sp, $sp, 0x78
/* 8590 */ jr     $ra
/* 8594 */ nop

# Links an actor to its object: none, player, sidekick or by number.
# export 10
glabel animseqAttachObject
/* 8598 */ lui    $gp, 0x0
/* 859C */ ori    $gp, $gp, 0x0
/* 85A0 */ nop
/* 85A4 */ addiu  $sp, $sp, -0x78
/* 85A8 */ sw     $s2, 0x20($sp)
/* 85AC */ or     $s2, $a0, $zero
/* 85B0 */ sw     $ra, 0x2C($sp)
/* 85B4 */ sw     $gp, 0x28($sp)
/* 85B8 */ sw     $s3, 0x24($sp)
/* 85BC */ sw     $s1, 0x1C($sp)
/* 85C0 */ sw     $s0, 0x18($sp)
/* 85C4 */ lw     $t9, GOT_objGetList($gp)
/* 85C8 */ addiu  $a0, $sp, 0x40
/* 85CC */ addiu  $a1, $sp, 0x44
/* 85D0 */ jalr   $t9
/* 85D4 */ nop
/* 85D8 */ lh     $t6, 0x44($s2)
/* 85DC */ addiu  $at, $zero, 0x11
/* 85E0 */ lw     $gp, 0x28($sp)
/* 85E4 */ or     $a1, $v0, $zero
/* 85E8 */ lw     $s3, 0xB8($s2)
/* 85EC */ bne    $t6, $at, .L8600
/* 85F0 */ lw     $v1, 0x4C($s2)
/* 85F4 */ sw     $zero, 0x0($s3)
/* 85F8 */ b      .L885C
/* 85FC */ addiu  $v0, $zero, -0x1
.L8600:
/* 8600 */ lh     $v0, 0x1C($v1)
/* 8604 */ addiu  $at, $zero, 0x1
/* 8608 */ beqz   $v0, .L8630
/* 860C */ nop
/* 8610 */ beq    $v0, $at, .L8638
/* 8614 */ addiu  $at, $zero, 0x2
/* 8618 */ beq    $v0, $at, .L8650
/* 861C */ addiu  $at, $zero, 0x3
/* 8620 */ beql   $v0, $at, .L866C
/* 8624 */ sw     $zero, 0x0($s3)
/* 8628 */ b      .L86C4
/* 862C */ sw     $zero, 0x0($s3)
.L8630:
/* 8630 */ b      .L8810
/* 8634 */ sw     $zero, 0x0($s3)
.L8638:
/* 8638 */ lw     $t9, GOT_objGetPlayer($gp)
/* 863C */ jalr   $t9
/* 8640 */ nop
/* 8644 */ lw     $gp, 0x28($sp)
/* 8648 */ b      .L8810
/* 864C */ sw     $v0, 0x0($s3)
.L8650:
/* 8650 */ lw     $t9, GOT_objGetSidekick($gp)
/* 8654 */ jalr   $t9
/* 8658 */ nop
/* 865C */ lw     $gp, 0x28($sp)
/* 8660 */ b      .L8810
/* 8664 */ sw     $v0, 0x0($s3)
/* 8668 */ sw     $zero, 0x0($s3)
.L866C:
/* 866C */ lh     $t7, 0x1C($v1)
/* 8670 */ lw     $t0, GOT_bss($gp)
/* 8674 */ lb     $t9, 0x63($s3)
/* 8678 */ addiu  $t8, $t7, -0x2
/* 867C */ addiu  $t0, $t0, %lo(bss_3A8)
/* 8680 */ sb     $t8, 0x87($s3)
/* 8684 */ addu   $t1, $t9, $t0
/* 8688 */ lbu    $t2, 0x0($t1)
/* 868C */ andi   $t3, $t2, 0x10
/* 8690 */ bnel   $t3, $zero, .L8814
/* 8694 */ lw     $v1, 0x0($s3)
/* 8698 */ lw     $t4, GOT_gDLL_camcontrol($gp)
/* 869C */ addiu  $a0, $zero, 0x1E
/* 86A0 */ addiu  $a1, $zero, 0x1
/* 86A4 */ lw     $t4, 0x0($t4)
/* 86A8 */ lw     $t5, 0x0($t4)
/* 86AC */ lw     $t9, 0x58($t5)  # gDLL_camcontrol[21]
/* 86B0 */ jalr   $t9
/* 86B4 */ nop
/* 86B8 */ b      .L8810
/* 86BC */ lw     $gp, 0x28($sp)
/* 86C0 */ sw     $zero, 0x0($s3)
.L86C4:
/* 86C4 */ lh     $a2, 0x1C($v1)
/* 86C8 */ addiu  $at, $zero, 0x1F
/* 86CC */ addiu  $a2, $a2, -0x4
/* 86D0 */ beq    $a2, $at, .L86E0
/* 86D4 */ nop
/* 86D8 */ bnel   $a2, $zero, .L86FC
/* 86DC */ lw     $a0, 0x118($s3)
.L86E0:
/* 86E0 */ lw     $t9, GOT_objGetPlayer($gp)
/* 86E4 */ jalr   $t9
/* 86E8 */ nop
/* 86EC */ lw     $gp, 0x28($sp)
/* 86F0 */ b      .L8810
/* 86F4 */ sw     $v0, 0x0($s3)
/* 86F8 */ lw     $a0, 0x118($s3)
.L86FC:
/* 86FC */ lw     $t6, 0x44($sp)
/* 8700 */ beql   $a0, $zero, .L8724
/* 8704 */ lui    $at, 0xBF80
/* 8708 */ lw     $t9, GOT_objFindByPlacementId($gp)
/* 870C */ jalr   $t9
/* 8710 */ nop
/* 8714 */ lw     $gp, 0x28($sp)
/* 8718 */ b      .L8810
/* 871C */ sw     $v0, 0x0($s3)
/* 8720 */ lui    $at, 0xBF80
.L8724:
/* 8724 */ mtc1   $at, $f14
/* 8728 */ blez   $t6, .L8810
/* 872C */ or     $v1, $zero, $zero
/* 8730 */ or     $s1, $a1, $zero
.L8734:
/* 8734 */ lw     $t9, GOT_page1($gp)
/* 8738 */ lw     $s0, 0x0($s1)
/* 873C */ lb     $a0, 0x63($s3)
/* 8740 */ addiu  $t9, $t9, %lo(animseqGetPartner)
/* 8744 */ swc1   $f14, 0x58($sp)
/* 8748 */ sw     $a2, 0x64($sp)
/* 874C */ sw     $v1, 0x60($sp)
/* 8750 */ jalr   $t9
/* 8754 */ or     $a1, $s0, $zero
/* 8758 */ lw     $gp, 0x28($sp)
/* 875C */ lw     $v1, 0x60($sp)
/* 8760 */ lw     $a2, 0x64($sp)
/* 8764 */ bne    $v0, $s2, .L8774
/* 8768 */ lwc1   $f14, 0x58($sp)
/* 876C */ b      .L8810
/* 8770 */ sw     $s0, 0x0($s3)
.L8774:
/* 8774 */ bnel   $v0, $zero, .L87FC
/* 8778 */ lw     $t8, 0x44($sp)
/* 877C */ lh     $t7, 0x46($s0)
/* 8780 */ bnel   $a2, $t7, .L87FC
/* 8784 */ lw     $t8, 0x44($sp)
/* 8788 */ lwc1   $f4, 0xC($s2)
/* 878C */ lwc1   $f6, 0xC($s0)
/* 8790 */ lwc1   $f8, 0x10($s2)
/* 8794 */ lwc1   $f10, 0x10($s0)
/* 8798 */ sub.s  $f0, $f4, $f6
/* 879C */ mtc1   $zero, $f4
/* 87A0 */ lwc1   $f16, 0x14($s2)
/* 87A4 */ lwc1   $f18, 0x14($s0)
/* 87A8 */ c.lt.s $f14, $f4
/* 87AC */ sub.s  $f2, $f8, $f10
/* 87B0 */ bc1t   .L87E0
/* 87B4 */ sub.s  $f12, $f16, $f18
/* 87B8 */ mul.s  $f6, $f0, $f0
/* 87BC */ nop
/* 87C0 */ mul.s  $f8, $f2, $f2
/* 87C4 */ add.s  $f10, $f6, $f8
/* 87C8 */ mul.s  $f16, $f12, $f12
/* 87CC */ add.s  $f18, $f10, $f16
/* 87D0 */ c.lt.s $f18, $f14
/* 87D4 */ nop
/* 87D8 */ bc1f   .L87F8
/* 87DC */ nop
.L87E0:
/* 87E0 */ mul.s  $f4, $f0, $f0
/* 87E4 */ sw     $s0, 0x0($s3)
/* 87E8 */ mul.s  $f6, $f2, $f2
/* 87EC */ add.s  $f8, $f4, $f6
/* 87F0 */ mul.s  $f10, $f12, $f12
/* 87F4 */ add.s  $f14, $f8, $f10
.L87F8:
/* 87F8 */ lw     $t8, 0x44($sp)
.L87FC:
/* 87FC */ addiu  $v1, $v1, 0x1
/* 8800 */ addiu  $s1, $s1, 0x4
/* 8804 */ slt    $at, $v1, $t8
/* 8808 */ bnez   $at, .L8734
/* 880C */ nop
.L8810:
/* 8810 */ lw     $v1, 0x0($s3)
.L8814:
/* 8814 */ addiu  $v0, $zero, -0x1
/* 8818 */ beqz   $v1, .L885C
/* 881C */ nop
/* 8820 */ lb     $t0, 0x63($s3)
/* 8824 */ slti   $at, $t0, 0x19
/* 8828 */ beqz   $at, .L8854
/* 882C */ nop
/* 8830 */ lh     $a0, 0xB4($v1)
/* 8834 */ addiu  $at, $zero, -0x1
/* 8838 */ beq    $a0, $at, .L8854
/* 883C */ nop
/* 8840 */ lw     $t9, GOT_animseqStop($gp)
/* 8844 */ jalr   $t9
/* 8848 */ nop
/* 884C */ lw     $gp, 0x28($sp)
/* 8850 */ lw     $v1, 0x0($s3)
.L8854:
/* 8854 */ b      .L885C
/* 8858 */ lh     $v0, 0x48($v1)
.L885C:
/* 885C */ lw     $ra, 0x2C($sp)
/* 8860 */ lw     $s0, 0x18($sp)
/* 8864 */ lw     $s1, 0x1C($sp)
/* 8868 */ lw     $s2, 0x20($sp)
/* 886C */ lw     $s3, 0x24($sp)
/* 8870 */ jr     $ra
/* 8874 */ addiu  $sp, $sp, 0x78

# always 1; animseqUpdateCamera moves the camera only if it is not 0
# export 12
glabel animseqIsCameraAllowed
/* 8878 */ addiu  $v0, $zero, 0x1
/* 887C */ jr     $ra
/* 8880 */ nop

# returns a value that only the setter next to it writes
# export 13
glabel animseqGetUnused2C
/* 8884 */ lui    $gp, 0x0
/* 8888 */ ori    $gp, $gp, 0x0
/* 888C */ nop
/* 8890 */ lw     $v0, GOT_data($gp)
/* 8894 */ lw     $v0, %lo(data_2C)($v0)
/* 8898 */ jr     $ra
/* 889C */ nop

# sets that value; nobody calls it
# export 14
glabel animseqSetUnused2C
/* 88A0 */ lui    $gp, 0x0
/* 88A4 */ ori    $gp, $gp, 0x0
/* 88A8 */ nop
/* 88AC */ lw     $at, GOT_data($gp)
/* 88B0 */ sw     $a0, %lo(data_2C)($at)
/* 88B4 */ jr     $ra
/* 88B8 */ nop

# returns 0, ignores its argument
# export 11
glabel animseqReturnZeroExport11
/* 88BC */ sw     $a0, 0x0($sp)
/* 88C0 */ or     $v0, $zero, $zero
/* 88C4 */ jr     $ra
/* 88C8 */ nop

# returns 0, ignores its four arguments
# export 15
glabel animseqReturnZeroExport15
/* 88CC */ sw     $a0, 0x0($sp)
/* 88D0 */ sw     $a1, 0x4($sp)
/* 88D4 */ sw     $a2, 0x8($sp)
/* 88D8 */ sw     $a3, 0xC($sp)
/* 88DC */ or     $v0, $zero, $zero
/* 88E0 */ jr     $ra
/* 88E4 */ nop

# does nothing
# export 16
glabel animseqEmptyExport16
/* 88E8 */ sw     $a0, 0x0($sp)
/* 88EC */ sw     $a1, 0x4($sp)
/* 88F0 */ sw     $a2, 0x8($sp)
/* 88F4 */ sw     $a3, 0xC($sp)
/* 88F8 */ jr     $ra
/* 88FC */ nop

# Starts sequence n of an object: takes a free slot and creates the actors.
# export 17
glabel animseqPlay
/* 8900 */ lui    $gp, 0x0
/* 8904 */ ori    $gp, $gp, 0x0
/* 8908 */ nop
/* 890C */ addiu  $sp, $sp, -0x98
/* 8910 */ sw     $s3, 0x28($sp)
/* 8914 */ sw     $s2, 0x24($sp)
/* 8918 */ or     $s2, $a1, $zero
/* 891C */ addiu  $s3, $zero, -0x1
/* 8920 */ sw     $ra, 0x34($sp)
/* 8924 */ sw     $gp, 0x30($sp)
/* 8928 */ sw     $s4, 0x2C($sp)
/* 892C */ sw     $s1, 0x20($sp)
/* 8930 */ sw     $s0, 0x1C($sp)
/* 8934 */ sw     $a0, 0x98($sp)
/* 8938 */ sw     $a2, 0xA0($sp)
/* 893C */ lw     $t6, 0x98($sp)
/* 8940 */ sw     $zero, 0x48($sp)
/* 8944 */ bne    $t6, $s3, .L8954
/* 8948 */ nop
/* 894C */ b      .L904C
/* 8950 */ addiu  $v0, $zero, -0x1
.L8954:
/* 8954 */ lw     $s0, GOT_bss($gp)
/* 8958 */ addiu  $s1, $zero, 0x19
/* 895C */ addiu  $s4, $zero, 0x1
/* 8960 */ addiu  $s0, $s0, %lo(bss_168)
/* 8964 */ addu   $v0, $s0, $s1
.L8968:
/* 8968 */ lb     $t7, 0x0($v0)
/* 896C */ bnel   $t7, $zero, .L8998
/* 8970 */ addiu  $s1, $s1, 0x1
/* 8974 */ lw     $t9, GOT_page1($gp)
/* 8978 */ sw     $s1, 0x7C($sp)
/* 897C */ sb     $s4, 0x0($v0)
/* 8980 */ addiu  $t9, $t9, %lo(animseqClearObjects)
/* 8984 */ jalr   $t9
/* 8988 */ or     $a0, $s1, $zero
/* 898C */ lw     $gp, 0x30($sp)
/* 8990 */ addiu  $s1, $zero, 0x2E
/* 8994 */ addiu  $s1, $s1, 0x1
.L8998:
/* 8998 */ slti   $at, $s1, 0x2D
/* 899C */ bnel   $at, $zero, .L8968
/* 89A0 */ addu   $v0, $s0, $s1
/* 89A4 */ addiu  $at, $zero, 0x2D
/* 89A8 */ bne    $s1, $at, .L89B8
/* 89AC */ lw     $t8, 0x98($sp)
/* 89B0 */ b      .L904C
/* 89B4 */ addiu  $v0, $zero, -0x1
.L89B8:
/* 89B8 */ bltz   $t8, .L89D4
/* 89BC */ nop
/* 89C0 */ lw     $v0, 0x50($s2)
/* 89C4 */ lh     $t9, 0x7A($v0)
/* 89C8 */ slt    $at, $t8, $t9
/* 89CC */ bnel   $at, $zero, .L89E0
/* 89D0 */ lw     $v1, 0x1C($v0)
.L89D4:
/* 89D4 */ b      .L904C
/* 89D8 */ addiu  $v0, $zero, -0x1
/* 89DC */ lw     $v1, 0x1C($v0)
.L89E0:
/* 89E0 */ beql   $v1, $zero, .L8A00
/* 89E4 */ lh     $a0, 0xB4($s2)
/* 89E8 */ lw     $t2, 0x98($sp)
/* 89EC */ sll    $t3, $t2, 1
/* 89F0 */ addu   $t4, $v1, $t3
/* 89F4 */ lh     $t5, 0x0($t4)
/* 89F8 */ sw     $t5, 0x98($sp)
/* 89FC */ lh     $a0, 0xB4($s2)
.L8A00:
/* 8A00 */ beq    $s3, $a0, .L8A28
/* 8A04 */ nop
/* 8A08 */ lw     $t6, GOT_data($gp)
/* 8A0C */ lw     $t6, %lo(data_24)($t6)
/* 8A10 */ bnez   $t6, .L8A28
/* 8A14 */ nop
/* 8A18 */ lw     $t9, GOT_animseqStop($gp)
/* 8A1C */ jalr   $t9
/* 8A20 */ nop
/* 8A24 */ lw     $gp, 0x30($sp)
.L8A28:
/* 8A28 */ lw     $t9, GOT_mmAlloc($gp)
/* 8A2C */ addiu  $a0, $zero, 0x80
/* 8A30 */ addiu  $a1, $zero, 0x11
/* 8A34 */ jalr   $t9
/* 8A38 */ or     $a2, $zero, $zero
/* 8A3C */ lw     $gp, 0x30($sp)
/* 8A40 */ lw     $a2, 0x98($sp)
/* 8A44 */ sw     $v0, 0x70($sp)
/* 8A48 */ lw     $t9, GOT_queueReadFilePart($gp)
/* 8A4C */ sll    $t7, $a2, 1
/* 8A50 */ or     $s0, $v0, $zero
/* 8A54 */ or     $a2, $t7, $zero
/* 8A58 */ or     $a0, $v0, $zero
/* 8A5C */ addiu  $a1, $zero, 0x40
/* 8A60 */ jalr   $t9
/* 8A64 */ addiu  $a3, $zero, 0x8
/* 8A68 */ lw     $gp, 0x30($sp)
/* 8A6C */ lh     $v0, 0x0($s0)
/* 8A70 */ lh     $t8, 0x2($s0)
/* 8A74 */ lw     $t9, GOT_queueReadFilePart($gp)
/* 8A78 */ lw     $a0, 0x70($sp)
/* 8A7C */ subu   $v1, $t8, $v0
/* 8A80 */ sll    $a3, $v1, 3
/* 8A84 */ sw     $v1, 0x88($sp)
/* 8A88 */ addiu  $a1, $zero, 0x3F
/* 8A8C */ jalr   $t9
/* 8A90 */ sll    $a2, $v0, 3
/* 8A94 */ lw     $gp, 0x30($sp)
/* 8A98 */ lw     $t9, 0x7C($sp)
/* 8A9C */ lw     $v0, GOT_data($gp)
/* 8AA0 */ lw     $v0, %lo(data_24)($v0)
/* 8AA4 */ beqz   $v0, .L8AB0
/* 8AA8 */ nop
/* 8AAC */ or     $s2, $v0, $zero
.L8AB0:
/* 8AB0 */ lw     $t3, GOT_bss($gp)
/* 8AB4 */ lw     $t2, 0x30($s2)
/* 8AB8 */ sh     $t9, 0xB4($s2)
/* 8ABC */ lw     $t3, %lo(bss_1D88)($t3)
/* 8AC0 */ sw     $t2, 0x68($sp)
/* 8AC4 */ lwc1   $f12, 0x14($s2)
/* 8AC8 */ srl    $t4, $t3, 31
/* 8ACC */ lwc1   $f14, 0x10($s2)
/* 8AD0 */ beqz   $t4, .L8AE8
/* 8AD4 */ lwc1   $f2, 0xC($s2)
/* 8AD8 */ sw     $zero, 0x68($sp)
/* 8ADC */ lwc1   $f12, 0x20($s2)
/* 8AE0 */ lwc1   $f14, 0x1C($s2)
/* 8AE4 */ lwc1   $f2, 0x18($s2)
.L8AE8:
/* 8AE8 */ lw     $t5, GOT_data($gp)
/* 8AEC */ lh     $a0, 0x0($s2)
/* 8AF0 */ lbu    $t5, %lo(data_1C)($t5)
/* 8AF4 */ sh     $a0, 0x52($sp)
/* 8AF8 */ beqz   $t5, .L8B54
/* 8AFC */ nop
/* 8B00 */ lw     $t9, GOT_sinCosF_A($gp)
/* 8B04 */ swc1   $f2, 0x5C($sp)
/* 8B08 */ swc1   $f12, 0x54($sp)
/* 8B0C */ jalr   $t9
/* 8B10 */ swc1   $f14, 0x58($sp)
/* 8B14 */ lwc1   $f4, 0xA8($s2)
/* 8B18 */ lw     $gp, 0x30($sp)
/* 8B1C */ lwc1   $f2, 0x5C($sp)
/* 8B20 */ mul.s  $f6, $f0, $f4
/* 8B24 */ lw     $t9, GOT_sinCosF_B($gp)
/* 8B28 */ lh     $a0, 0x0($s2)
/* 8B2C */ sub.s  $f2, $f2, $f6
/* 8B30 */ jalr   $t9
/* 8B34 */ swc1   $f2, 0x5C($sp)
/* 8B38 */ lwc1   $f8, 0xA8($s2)
/* 8B3C */ lwc1   $f12, 0x54($sp)
/* 8B40 */ lw     $gp, 0x30($sp)
/* 8B44 */ mul.s  $f10, $f0, $f8
/* 8B48 */ lwc1   $f2, 0x5C($sp)
/* 8B4C */ lwc1   $f14, 0x58($sp)
/* 8B50 */ sub.s  $f12, $f12, $f10
.L8B54:
/* 8B54 */ lw     $t7, GOT_bss($gp)
/* 8B58 */ lh     $t6, 0xB4($s2)
/* 8B5C */ lw     $t2, GOT_bss($gp)
/* 8B60 */ addiu  $t7, $t7, %lo(bss_3A8)
/* 8B64 */ addu   $t8, $t6, $t7
/* 8B68 */ sb     $zero, 0x0($t8)
/* 8B6C */ lh     $t9, 0xB4($s2)
/* 8B70 */ addiu  $t2, $t2, %lo(bss_4C0)
/* 8B74 */ lw     $t7, GOT_bss($gp)
/* 8B78 */ addu   $t3, $t9, $t2
/* 8B7C */ sb     $zero, 0x0($t3)
/* 8B80 */ lh     $t5, 0xB4($s2)
/* 8B84 */ lh     $t4, 0x46($s2)
/* 8B88 */ addiu  $t7, $t7, %lo(bss_3D8)
/* 8B8C */ sll    $t6, $t5, 2
/* 8B90 */ addu   $t8, $t6, $t7
/* 8B94 */ sw     $t4, 0x0($t8)
/* 8B98 */ lw     $t9, 0x88($sp)
/* 8B9C */ or     $s1, $zero, $zero
/* 8BA0 */ blezl  $t9, .L8F64
/* 8BA4 */ lh     $t4, 0xB4($s2)
/* 8BA8 */ lw     $t5, 0xA0($sp)
.L8BAC:
/* 8BAC */ addiu  $t2, $zero, 0x1
/* 8BB0 */ sllv   $t3, $t2, $s1
/* 8BB4 */ and    $t6, $t3, $t5
/* 8BB8 */ beqz   $t6, .L8F50
/* 8BBC */ addiu  $a0, $zero, 0x28
/* 8BC0 */ lw     $t8, 0x98($sp)
/* 8BC4 */ lw     $t7, 0x70($sp)
/* 8BC8 */ sll    $t4, $s1, 3
/* 8BCC */ andi   $t9, $t8, 0x7FF
/* 8BD0 */ sll    $t2, $t9, 4
/* 8BD4 */ lw     $t9, GOT_objNewPlacement($gp)
/* 8BD8 */ ori    $t3, $t2, 0x8000
/* 8BDC */ sw     $t3, 0x38($sp)
/* 8BE0 */ addiu  $a1, $zero, 0x6
/* 8BE4 */ swc1   $f2, 0x5C($sp)
/* 8BE8 */ swc1   $f12, 0x54($sp)
/* 8BEC */ swc1   $f14, 0x58($sp)
/* 8BF0 */ jalr   $t9
/* 8BF4 */ addu   $s0, $t7, $t4
/* 8BF8 */ lw     $gp, 0x30($sp)
/* 8BFC */ lhu    $v1, 0x6($s0)
/* 8C00 */ ori    $at, $zero, 0xFFFF
/* 8C04 */ lw     $t1, GOT_bss($gp)
/* 8C08 */ addiu  $t0, $zero, 0x1E
/* 8C0C */ lwc1   $f2, 0x5C($sp)
/* 8C10 */ lwc1   $f12, 0x54($sp)
/* 8C14 */ lwc1   $f14, 0x58($sp)
/* 8C18 */ or     $a0, $v0, $zero
/* 8C1C */ bne    $v1, $at, .L8C6C
/* 8C20 */ addiu  $t1, $t1, %lo(bss_5B8)
/* 8C24 */ addiu  $t5, $zero, 0x6
/* 8C28 */ sh     $t5, 0x0($v0)
/* 8C2C */ lh     $t6, 0x46($s2)
/* 8C30 */ addiu  $at, $zero, 0x443
/* 8C34 */ addiu  $t7, $t6, 0x4
/* 8C38 */ sh     $t7, 0x1C($v0)
/* 8C3C */ lh     $t4, 0x46($s2)
/* 8C40 */ bnel   $t4, $at, .L8C60
/* 8C44 */ lhu    $t9, 0x4($s0)
/* 8C48 */ lw     $v1, GOT_data($gp)
/* 8C4C */ lw     $v1, %lo(data_20)($v1)
/* 8C50 */ beq    $s3, $v1, .L8C5C
/* 8C54 */ addiu  $t8, $v1, 0x4
/* 8C58 */ sh     $t8, 0x1C($v0)
.L8C5C:
/* 8C5C */ lhu    $t9, 0x4($s0)
.L8C60:
/* 8C60 */ ori    $t2, $t9, 0x8000
/* 8C64 */ b      .L8CB0
/* 8C68 */ sh     $t2, 0x4($s0)
.L8C6C:
/* 8C6C */ ori    $at, $zero, 0xFFFE
/* 8C70 */ bne    $v1, $at, .L8C84
/* 8C74 */ addiu  $t3, $zero, 0x3
/* 8C78 */ sh     $t0, 0x0($v0)
/* 8C7C */ b      .L8CB0
/* 8C80 */ sh     $t3, 0x1C($v0)
.L8C84:
/* 8C84 */ lhu    $t5, 0x4($s0)
/* 8C88 */ addiu  $t7, $zero, 0x6
/* 8C8C */ addiu  $t4, $v1, 0x4
/* 8C90 */ andi   $t6, $t5, 0x4000
/* 8C94 */ beql   $t6, $zero, .L8CAC
/* 8C98 */ sh     $v1, 0x0($v0)
/* 8C9C */ sh     $t7, 0x0($v0)
/* 8CA0 */ b      .L8CB0
/* 8CA4 */ sh     $t4, 0x1C($v0)
/* 8CA8 */ sh     $v1, 0x0($v0)
.L8CAC:
/* 8CAC */ sh     $zero, 0x1C($v0)
.L8CB0:
/* 8CB0 */ lhu    $t8, 0x4($s0)
/* 8CB4 */ addiu  $a1, $zero, 0x5
/* 8CB8 */ or     $a2, $s3, $zero
/* 8CBC */ andi   $t9, $t8, 0x8000
/* 8CC0 */ beqz   $t9, .L8CD4
/* 8CC4 */ or     $a3, $s3, $zero
/* 8CC8 */ sb     $zero, 0x20($v0)
/* 8CCC */ b      .L8CDC
/* 8CD0 */ sb     $zero, 0x21($v0)
.L8CD4:
/* 8CD4 */ sb     $s4, 0x20($v0)
/* 8CD8 */ sb     $s4, 0x21($v0)
.L8CDC:
/* 8CDC */ lw     $t2, 0x38($sp)
/* 8CE0 */ andi   $t3, $s1, 0xF
/* 8CE4 */ sh     $s3, 0x1A($v0)
/* 8CE8 */ or     $t5, $t2, $t3
/* 8CEC */ beqz   $s1, .L8D50
/* 8CF0 */ sh     $t5, 0x18($v0)
/* 8CF4 */ lw     $t6, GOT_bss($gp)
/* 8CF8 */ lbu    $t6, %lo(bss_5AC)($t6)
/* 8CFC */ beql   $t6, $zero, .L8D44
/* 8D00 */ swc1   $f2, 0x8($v0)
/* 8D04 */ lh     $t7, 0x0($v0)
/* 8D08 */ bnel   $t0, $t7, .L8D44
/* 8D0C */ swc1   $f2, 0x8($v0)
/* 8D10 */ lwc1   $f16, 0x0($t1)
/* 8D14 */ lw     $at, GOT_bss($gp)
/* 8D18 */ add.s  $f18, $f2, $f16
/* 8D1C */ swc1   $f18, 0x8($v0)
/* 8D20 */ lwc1   $f4, 0x4($t1)
/* 8D24 */ add.s  $f6, $f14, $f4
/* 8D28 */ swc1   $f6, 0xC($v0)
/* 8D2C */ lwc1   $f8, 0x8($t1)
/* 8D30 */ add.s  $f10, $f12, $f8
/* 8D34 */ swc1   $f10, 0x10($v0)
/* 8D38 */ b      .L8D68
/* 8D3C */ sb     $zero, %lo(bss_5AC)($at)
/* 8D40 */ swc1   $f2, 0x8($v0)
.L8D44:
/* 8D44 */ swc1   $f14, 0xC($v0)
/* 8D48 */ b      .L8D68
/* 8D4C */ swc1   $f12, 0x10($v0)
.L8D50:
/* 8D50 */ lwc1   $f16, 0xC($s2)
/* 8D54 */ swc1   $f16, 0x8($v0)
/* 8D58 */ lwc1   $f18, 0x10($s2)
/* 8D5C */ swc1   $f18, 0xC($v0)
/* 8D60 */ lwc1   $f4, 0x14($s2)
/* 8D64 */ swc1   $f4, 0x10($v0)
.L8D68:
/* 8D68 */ lw     $t4, 0x7C($sp)
/* 8D6C */ sb     $s4, 0x22($v0)
/* 8D70 */ lh     $v1, 0x0($v0)
/* 8D74 */ sb     $t4, 0x1F($v0)
/* 8D78 */ lhu    $t8, 0x4($s0)
/* 8D7C */ addiu  $t2, $zero, 0x2
/* 8D80 */ addiu  $t3, $zero, 0x1
/* 8D84 */ andi   $t9, $t8, 0x7F
/* 8D88 */ sb     $t9, 0x24($v0)
/* 8D8C */ sb     $t2, 0x4($v0)
/* 8D90 */ bne    $t0, $v1, .L8DA4
/* 8D94 */ sb     $t3, 0x5($v0)
/* 8D98 */ addiu  $t5, $zero, 0x1
/* 8D9C */ sb     $t5, 0x4($v0)
/* 8DA0 */ lh     $v1, 0x0($v0)
.L8DA4:
/* 8DA4 */ addiu  $at, $zero, 0x443
/* 8DA8 */ bne    $v1, $at, .L8DC4
/* 8DAC */ nop
/* 8DB0 */ lw     $v1, GOT_data($gp)
/* 8DB4 */ lw     $v1, %lo(data_20)($v1)
/* 8DB8 */ beq    $s3, $v1, .L8DC4
/* 8DBC */ nop
/* 8DC0 */ sh     $v1, 0x0($v0)
.L8DC4:
/* 8DC4 */ lw     $t9, GOT_objCreate($gp)
/* 8DC8 */ lw     $t6, 0x68($sp)
/* 8DCC */ swc1   $f2, 0x5C($sp)
/* 8DD0 */ swc1   $f12, 0x54($sp)
/* 8DD4 */ swc1   $f14, 0x58($sp)
/* 8DD8 */ jalr   $t9
/* 8DDC */ sw     $t6, 0x10($sp)
/* 8DE0 */ lw     $a0, 0xB8($v0)
/* 8DE4 */ lw     $gp, 0x30($sp)
/* 8DE8 */ lwc1   $f2, 0x5C($sp)
/* 8DEC */ lwc1   $f12, 0x54($sp)
/* 8DF0 */ lwc1   $f14, 0x58($sp)
/* 8DF4 */ addiu  $t7, $zero, -0x2
/* 8DF8 */ sh     $t7, 0xB4($v0)
/* 8DFC */ lh     $t4, 0x52($sp)
/* 8E00 */ sh     $s3, 0x7A($a0)
/* 8E04 */ lh     $t8, 0x7A($a0)
/* 8E08 */ sb     $zero, 0x13B($a0)
/* 8E0C */ sb     $zero, 0x13A($a0)
/* 8E10 */ andi   $t9, $t8, 0xFBFF
/* 8E14 */ sh     $t9, 0x7A($a0)
/* 8E18 */ sb     $zero, 0x139($a0)
/* 8E1C */ sb     $zero, 0x138($a0)
/* 8E20 */ sh     $t4, 0x1A($a0)
/* 8E24 */ lhu    $t2, 0x4($s0)
/* 8E28 */ mtc1   $zero, $f0
/* 8E2C */ addiu  $t5, $zero, 0x4
/* 8E30 */ andi   $t3, $t2, 0x80
/* 8E34 */ beql   $t3, $zero, .L8E6C
/* 8E38 */ sb     $s3, 0x62($a0)
/* 8E3C */ sb     $t5, 0x62($a0)
/* 8E40 */ lhu    $v1, 0x4($s0)
/* 8E44 */ addiu  $t7, $zero, 0x1
/* 8E48 */ sw     $t7, 0x48($sp)
/* 8E4C */ andi   $t6, $v1, 0x7F
/* 8E50 */ beqz   $t6, .L8E60
/* 8E54 */ nop
/* 8E58 */ b      .L8E6C
/* 8E5C */ sw     $t6, 0x4C($sp)
.L8E60:
/* 8E60 */ b      .L8E6C
/* 8E64 */ sw     $zero, 0x4C($sp)
/* 8E68 */ sb     $s3, 0x62($a0)
.L8E6C:
/* 8E6C */ lw     $t4, 0x0($s0)
/* 8E70 */ sw     $t4, 0x118($a0)
/* 8E74 */ lhu    $v1, 0x4($s0)
/* 8E78 */ sra    $t8, $v1, 8
/* 8E7C */ andi   $v1, $t8, 0x3F
/* 8E80 */ andi   $t2, $v1, 0x1
/* 8E84 */ beqz   $t2, .L8E98
/* 8E88 */ andi   $t6, $v1, 0x2
/* 8E8C */ lh     $t3, 0x7A($a0)
/* 8E90 */ andi   $t5, $t3, 0xFFFE
/* 8E94 */ sh     $t5, 0x7A($a0)
.L8E98:
/* 8E98 */ beqz   $t6, .L8EAC
/* 8E9C */ andi   $t8, $v1, 0x4
/* 8EA0 */ lh     $t7, 0x7A($a0)
/* 8EA4 */ andi   $t4, $t7, 0xFFFD
/* 8EA8 */ sh     $t4, 0x7A($a0)
.L8EAC:
/* 8EAC */ beqz   $t8, .L8EB8
/* 8EB0 */ andi   $t9, $v1, 0x8
/* 8EB4 */ sh     $zero, 0x1A($a0)
.L8EB8:
/* 8EB8 */ beqz   $t9, .L8ECC
/* 8EBC */ andi   $t5, $v1, 0x20
/* 8EC0 */ lh     $t2, 0x7A($a0)
/* 8EC4 */ andi   $t3, $t2, 0xFEFF
/* 8EC8 */ sh     $t3, 0x7A($a0)
.L8ECC:
/* 8ECC */ beql   $t5, $zero, .L8EE4
/* 8ED0 */ lh     $t4, 0x7A($a0)
/* 8ED4 */ lbu    $t6, 0x8C($a0)
/* 8ED8 */ ori    $t7, $t6, 0x2
/* 8EDC */ sb     $t7, 0x8C($a0)
/* 8EE0 */ lh     $t4, 0x7A($a0)
.L8EE4:
/* 8EE4 */ bnez   $s1, .L8F50
/* 8EE8 */ sh     $t4, 0x7C($a0)
/* 8EEC */ lw     $t9, GOT_bss($gp)
/* 8EF0 */ lh     $t8, 0xB4($s2)
/* 8EF4 */ lw     $t4, GOT_bss($gp)
/* 8EF8 */ addiu  $t9, $t9, %lo(bss_3A8)
/* 8EFC */ addu   $t2, $t8, $t9
/* 8F00 */ sb     $v1, 0x0($t2)
/* 8F04 */ lw     $t3, 0x4C($v0)
/* 8F08 */ lh     $t6, 0xB4($s2)
/* 8F0C */ addiu  $t4, $t4, %lo(bss_3D8)
/* 8F10 */ lw     $t5, 0x14($t3)
/* 8F14 */ sll    $t7, $t6, 2
/* 8F18 */ addu   $t8, $t7, $t4
/* 8F1C */ sw     $t5, 0x0($t8)
/* 8F20 */ lw     $t9, 0x50($s2)
/* 8F24 */ lw     $a0, 0x44($t9)
/* 8F28 */ andi   $t2, $a0, 0x40
/* 8F2C */ beqz   $t2, .L8F50
/* 8F30 */ andi   $t3, $a0, 0x8000
/* 8F34 */ bnel   $t3, $zero, .L8F54
/* 8F38 */ lw     $t6, 0x88($sp)
/* 8F3C */ sw     $s2, 0x68($sp)
/* 8F40 */ mov.s  $f2, $f0
/* 8F44 */ mov.s  $f14, $f0
/* 8F48 */ mov.s  $f12, $f0
/* 8F4C */ sh     $zero, 0x52($sp)
.L8F50:
/* 8F50 */ lw     $t6, 0x88($sp)
.L8F54:
/* 8F54 */ addiu  $s1, $s1, 0x1
/* 8F58 */ bnel   $s1, $t6, .L8BAC
/* 8F5C */ lw     $t5, 0xA0($sp)
/* 8F60 */ lh     $t4, 0xB4($s2)
.L8F64:
/* 8F64 */ lw     $t8, GOT_bss($gp)
/* 8F68 */ lh     $t7, 0x52($sp)
/* 8F6C */ sll    $t5, $t4, 1
/* 8F70 */ addiu  $t8, $t8, %lo(bss_318)
/* 8F74 */ addu   $t9, $t5, $t8
/* 8F78 */ lw     $t3, GOT_bss($gp)
/* 8F7C */ sh     $t7, 0x0($t9)
/* 8F80 */ lh     $t2, 0xB4($s2)
/* 8F84 */ addiu  $t3, $t3, %lo(bss_378)
/* 8F88 */ lw     $t5, GOT_bss($gp)
/* 8F8C */ addu   $t6, $t2, $t3
/* 8F90 */ sb     $zero, 0x0($t6)
/* 8F94 */ lh     $t4, 0xB4($s2)
/* 8F98 */ lw     $t9, GOT_page1($gp)
/* 8F9C */ addiu  $t5, $t5, %lo(bss_490)
/* 8FA0 */ addu   $t8, $t4, $t5
/* 8FA4 */ addiu  $t9, $t9, %lo(animseqTakeReplacement)
/* 8FA8 */ sb     $zero, 0x0($t8)
/* 8FAC */ jalr   $t9
/* 8FB0 */ or     $a0, $s2, $zero
/* 8FB4 */ lw     $gp, 0x30($sp)
/* 8FB8 */ beqz   $v0, .L8FDC
/* 8FBC */ or     $a1, $v0, $zero
/* 8FC0 */ lw     $t9, GOT_bss($gp)
/* 8FC4 */ lh     $t7, 0xB4($s2)
/* 8FC8 */ addiu  $t9, $t9, %lo(bss_3A8)
/* 8FCC */ addu   $v0, $t7, $t9
/* 8FD0 */ lbu    $t2, 0x0($v0)
/* 8FD4 */ ori    $t3, $t2, 0x10
/* 8FD8 */ sb     $t3, 0x0($v0)
.L8FDC:
/* 8FDC */ lw     $t9, GOT_animseqQueueStart($gp)
/* 8FE0 */ lw     $a0, 0x7C($sp)
/* 8FE4 */ lw     $a2, 0x88($sp)
/* 8FE8 */ jalr   $t9
/* 8FEC */ nop
/* 8FF0 */ lw     $t6, 0x48($sp)
/* 8FF4 */ lw     $gp, 0x30($sp)
/* 8FF8 */ beqz   $t6, .L9018
/* 8FFC */ nop
/* 9000 */ lw     $t9, GOT_page1($gp)
/* 9004 */ lw     $a0, 0x4C($sp)
/* 9008 */ addiu  $t9, $t9, %lo(animseqStartTalkCamera)
/* 900C */ jalr   $t9
/* 9010 */ nop
/* 9014 */ lw     $gp, 0x30($sp)
.L9018:
/* 9018 */ lw     $t9, GOT_mmFree($gp)
/* 901C */ lw     $a0, 0x70($sp)
/* 9020 */ jalr   $t9
/* 9024 */ nop
/* 9028 */ lw     $gp, 0x30($sp)
/* 902C */ lw     $v0, 0x7C($sp)
/* 9030 */ lw     $at, GOT_data($gp)
/* 9034 */ lw     $t4, GOT_bss($gp)
/* 9038 */ sb     $zero, %lo(data_1C)($at)
/* 903C */ lbu    $t4, %lo(bss_1D88)($t4)
/* 9040 */ lw     $at, GOT_bss($gp)
/* 9044 */ andi   $t5, $t4, 0xFF7F
/* 9048 */ sb     $t5, %lo(bss_1D88)($at)
.L904C:
/* 904C */ lw     $ra, 0x34($sp)
/* 9050 */ lw     $s0, 0x1C($sp)
/* 9054 */ lw     $s1, 0x20($sp)
/* 9058 */ lw     $s2, 0x24($sp)
/* 905C */ lw     $s3, 0x28($sp)
/* 9060 */ lw     $s4, 0x2C($sp)
/* 9064 */ jr     $ra
/* 9068 */ addiu  $sp, $sp, 0x98

# Ends the sequence in a slot and removes its actors.
# export 18
glabel animseqStop
/* 906C */ lui    $gp, 0x0
/* 9070 */ ori    $gp, $gp, 0x0
/* 9074 */ nop
/* 9078 */ addiu  $sp, $sp, -0x88
/* 907C */ sw     $s1, 0x1C($sp)
/* 9080 */ or     $s1, $a0, $zero
/* 9084 */ sw     $ra, 0x24($sp)
/* 9088 */ sw     $gp, 0x20($sp)
/* 908C */ sw     $s0, 0x18($sp)
/* 9090 */ lw     $t9, GOT_objGetList($gp)
/* 9094 */ addiu  $a0, $sp, 0x40
/* 9098 */ addiu  $a1, $sp, 0x44
/* 909C */ jalr   $t9
/* 90A0 */ nop
/* 90A4 */ lw     $t6, 0x44($sp)
/* 90A8 */ lw     $gp, 0x20($sp)
/* 90AC */ or     $a1, $zero, $zero
/* 90B0 */ blez   $t6, .L92E4
/* 90B4 */ or     $a2, $zero, $zero
/* 90B8 */ andi   $v1, $t6, 0x3
/* 90BC */ beqz   $v1, .L9150
/* 90C0 */ or     $t4, $v1, $zero
/* 90C4 */ lw     $t0, GOT_bss($gp)
/* 90C8 */ sll    $t7, $zero, 2
/* 90CC */ addu   $a3, $v0, $t7
/* 90D0 */ addiu  $t3, $zero, 0xC
/* 90D4 */ addiu  $t2, $zero, 0x10
/* 90D8 */ addiu  $t1, $zero, -0x1
/* 90DC */ addiu  $t0, $t0, %lo(bss_6FC)
.L90E0:
/* 90E0 */ lw     $a0, 0x0($a3)
/* 90E4 */ addiu  $a2, $a2, 0x1
/* 90E8 */ lh     $t8, 0xB4($a0)
/* 90EC */ bnel   $s1, $t8, .L90FC
/* 90F0 */ lh     $t9, 0x44($a0)
/* 90F4 */ sh     $t1, 0xB4($a0)
/* 90F8 */ lh     $t9, 0x44($a0)
.L90FC:
/* 90FC */ bne    $t2, $t9, .L913C
/* 9100 */ nop
/* 9104 */ lw     $v1, 0xB8($a0)
/* 9108 */ lb     $t5, 0x63($v1)
/* 910C */ bne    $s1, $t5, .L913C
/* 9110 */ nop
/* 9114 */ lw     $t8, 0x0($t0)
/* 9118 */ sll    $t6, $a1, 2
/* 911C */ addiu  $t7, $sp, 0x48
/* 9120 */ bne    $a0, $t8, .L912C
/* 9124 */ addu   $v1, $t6, $t7
/* 9128 */ sw     $zero, 0x0($t0)
.L912C:
/* 912C */ addiu  $a1, $a1, 0x1
/* 9130 */ bne    $a1, $t3, .L913C
/* 9134 */ sw     $a0, 0x0($v1)
/* 9138 */ addiu  $a1, $zero, 0xB
.L913C:
/* 913C */ bne    $t4, $a2, .L90E0
/* 9140 */ addiu  $a3, $a3, 0x4
/* 9144 */ lw     $t9, 0x44($sp)
/* 9148 */ beql   $a2, $t9, .L92E4
/* 914C */ or     $a2, $zero, $zero
.L9150:
/* 9150 */ lw     $t0, GOT_bss($gp)
/* 9154 */ sll    $t5, $a2, 2
/* 9158 */ addu   $a3, $v0, $t5
/* 915C */ addiu  $t1, $zero, -0x1
/* 9160 */ addiu  $t2, $zero, 0x10
/* 9164 */ addiu  $t3, $zero, 0xC
/* 9168 */ addiu  $t0, $t0, %lo(bss_6FC)
/* 916C */ lw     $a0, 0x0($a3)
.L9170:
/* 9170 */ lh     $t6, 0xB4($a0)
/* 9174 */ bnel   $s1, $t6, .L9184
/* 9178 */ lh     $t7, 0x44($a0)
/* 917C */ sh     $t1, 0xB4($a0)
/* 9180 */ lh     $t7, 0x44($a0)
.L9184:
/* 9184 */ bnel   $t2, $t7, .L91C8
/* 9188 */ lw     $a0, 0x4($a3)
/* 918C */ lw     $v1, 0xB8($a0)
/* 9190 */ lb     $t8, 0x63($v1)
/* 9194 */ bnel   $s1, $t8, .L91C8
/* 9198 */ lw     $a0, 0x4($a3)
/* 919C */ lw     $t6, 0x0($t0)
/* 91A0 */ sll    $t9, $a1, 2
/* 91A4 */ addiu  $t5, $sp, 0x48
/* 91A8 */ bne    $a0, $t6, .L91B4
/* 91AC */ addu   $v1, $t9, $t5
/* 91B0 */ sw     $zero, 0x0($t0)
.L91B4:
/* 91B4 */ addiu  $a1, $a1, 0x1
/* 91B8 */ bne    $a1, $t3, .L91C4
/* 91BC */ sw     $a0, 0x0($v1)
/* 91C0 */ addiu  $a1, $zero, 0xB
.L91C4:
/* 91C4 */ lw     $a0, 0x4($a3)
.L91C8:
/* 91C8 */ lh     $t7, 0xB4($a0)
/* 91CC */ bnel   $s1, $t7, .L91DC
/* 91D0 */ lh     $t8, 0x44($a0)
/* 91D4 */ sh     $t1, 0xB4($a0)
/* 91D8 */ lh     $t8, 0x44($a0)
.L91DC:
/* 91DC */ bnel   $t2, $t8, .L9220
/* 91E0 */ lw     $a0, 0x8($a3)
/* 91E4 */ lw     $v1, 0xB8($a0)
/* 91E8 */ lb     $t9, 0x63($v1)
/* 91EC */ bnel   $s1, $t9, .L9220
/* 91F0 */ lw     $a0, 0x8($a3)
/* 91F4 */ lw     $t7, 0x0($t0)
/* 91F8 */ sll    $t5, $a1, 2
/* 91FC */ addiu  $t6, $sp, 0x48
/* 9200 */ bne    $a0, $t7, .L920C
/* 9204 */ addu   $v1, $t5, $t6
/* 9208 */ sw     $zero, 0x0($t0)
.L920C:
/* 920C */ addiu  $a1, $a1, 0x1
/* 9210 */ bne    $a1, $t3, .L921C
/* 9214 */ sw     $a0, 0x0($v1)
/* 9218 */ addiu  $a1, $zero, 0xB
.L921C:
/* 921C */ lw     $a0, 0x8($a3)
.L9220:
/* 9220 */ lh     $t8, 0xB4($a0)
/* 9224 */ bnel   $s1, $t8, .L9234
/* 9228 */ lh     $t9, 0x44($a0)
/* 922C */ sh     $t1, 0xB4($a0)
/* 9230 */ lh     $t9, 0x44($a0)
.L9234:
/* 9234 */ bnel   $t2, $t9, .L9278
/* 9238 */ lw     $a0, 0xC($a3)
/* 923C */ lw     $v1, 0xB8($a0)
/* 9240 */ lb     $t5, 0x63($v1)
/* 9244 */ bnel   $s1, $t5, .L9278
/* 9248 */ lw     $a0, 0xC($a3)
/* 924C */ lw     $t8, 0x0($t0)
/* 9250 */ sll    $t6, $a1, 2
/* 9254 */ addiu  $t7, $sp, 0x48
/* 9258 */ bne    $a0, $t8, .L9264
/* 925C */ addu   $v1, $t6, $t7
/* 9260 */ sw     $zero, 0x0($t0)
.L9264:
/* 9264 */ addiu  $a1, $a1, 0x1
/* 9268 */ bne    $a1, $t3, .L9274
/* 926C */ sw     $a0, 0x0($v1)
/* 9270 */ addiu  $a1, $zero, 0xB
.L9274:
/* 9274 */ lw     $a0, 0xC($a3)
.L9278:
/* 9278 */ addiu  $a3, $a3, 0x10
/* 927C */ lh     $t9, 0xB4($a0)
/* 9280 */ bnel   $s1, $t9, .L9290
/* 9284 */ lw     $t5, 0x44($sp)
/* 9288 */ sh     $t1, 0xB4($a0)
/* 928C */ lw     $t5, 0x44($sp)
.L9290:
/* 9290 */ lh     $t7, 0x44($a0)
/* 9294 */ sll    $t6, $t5, 2
/* 9298 */ bne    $t2, $t7, .L92D8
/* 929C */ addu   $a2, $t6, $v0
/* 92A0 */ lw     $v1, 0xB8($a0)
/* 92A4 */ lb     $t8, 0x63($v1)
/* 92A8 */ bne    $s1, $t8, .L92D8
/* 92AC */ nop
/* 92B0 */ lw     $t6, 0x0($t0)
/* 92B4 */ sll    $t9, $a1, 2
/* 92B8 */ addiu  $t5, $sp, 0x48
/* 92BC */ bne    $a0, $t6, .L92C8
/* 92C0 */ addu   $v1, $t9, $t5
/* 92C4 */ sw     $zero, 0x0($t0)
.L92C8:
/* 92C8 */ addiu  $a1, $a1, 0x1
/* 92CC */ bne    $a1, $t3, .L92D8
/* 92D0 */ sw     $a0, 0x0($v1)
/* 92D4 */ addiu  $a1, $zero, 0xB
.L92D8:
/* 92D8 */ bnel   $a3, $a2, .L9170
/* 92DC */ lw     $a0, 0x0($a3)
/* 92E0 */ or     $a2, $zero, $zero
.L92E4:
/* 92E4 */ blez   $a1, .L9318
/* 92E8 */ addiu  $s0, $sp, 0x48
.L92EC:
/* 92EC */ lw     $t9, GOT_objDelete($gp)
/* 92F0 */ lw     $a0, 0x0($s0)
/* 92F4 */ sw     $a2, 0x84($sp)
/* 92F8 */ jalr   $t9
/* 92FC */ sw     $a1, 0x3C($sp)
/* 9300 */ lw     $a2, 0x84($sp)
/* 9304 */ lw     $a1, 0x3C($sp)
/* 9308 */ addiu  $s0, $s0, 0x4
/* 930C */ addiu  $a2, $a2, 0x1
/* 9310 */ bne    $a2, $a1, .L92EC
/* 9314 */ lw     $gp, 0x20($sp)
.L9318:
/* 9318 */ lw     $t9, GOT_page1($gp)
/* 931C */ addiu  $t9, $t9, %lo(animseqEndTalkCamera)
/* 9320 */ jalr   $t9
/* 9324 */ nop
/* 9328 */ lw     $gp, 0x20($sp)
/* 932C */ lw     $t7, GOT_bss($gp)
/* 9330 */ lw     $at, GOT_data($gp)
/* 9334 */ addiu  $t7, $t7, %lo(bss_168)
/* 9338 */ addu   $t8, $s1, $t7
/* 933C */ sw     $zero, %lo(data_24)($at)
/* 9340 */ sb     $zero, 0x0($t8)
/* 9344 */ lw     $ra, 0x24($sp)
/* 9348 */ lw     $s0, 0x18($sp)
/* 934C */ lw     $s1, 0x1C($sp)
/* 9350 */ jr     $ra
/* 9354 */ addiu  $sp, $sp, 0x88

# Remembers an object in a list of 4.
# export 20
glabel animseqSetReplacement
/* 9358 */ lui    $gp, 0x0
/* 935C */ ori    $gp, $gp, 0x0
/* 9360 */ nop
/* 9364 */ lw     $a2, GOT_bss($gp)
/* 9368 */ addiu  $a2, $a2, %lo(bss_20)
/* 936C */ lb     $v0, 0x0($a2)
/* 9370 */ slti   $at, $v0, 0x4
/* 9374 */ beqz   $at, .L9398
/* 9378 */ sll    $t6, $v0, 3
/* 937C */ lw     $t7, GOT_bss($gp)
/* 9380 */ addiu  $t8, $v0, 0x1
/* 9384 */ sb     $t8, 0x0($a2)
/* 9388 */ addiu  $t7, $t7, %lo(bss_0)
/* 938C */ addu   $v1, $t6, $t7
/* 9390 */ sw     $a0, 0x0($v1)
/* 9394 */ sw     $a1, 0x4($v1)
.L9398:
/* 9398 */ jr     $ra
/* 939C */ nop

# Looks up and removes an entry of that list.
glabel animseqTakeReplacement
/* 93A0 */ lui    $gp, 0x0
/* 93A4 */ ori    $gp, $gp, 0x0
/* 93A8 */ nop
/* 93AC */ lw     $a2, GOT_bss($gp)
/* 93B0 */ addiu  $a2, $a2, %lo(bss_20)
/* 93B4 */ lb     $v1, 0x0($a2)
/* 93B8 */ or     $v0, $zero, $zero
/* 93BC */ blez   $v1, .L9434
/* 93C0 */ addiu  $t7, $v1, -0x1
/* 93C4 */ lw     $a1, GOT_bss($gp)
/* 93C8 */ addiu  $a1, $a1, %lo(bss_0)
.L93CC:
/* 93CC */ lw     $t6, 0x0($a1)
/* 93D0 */ bnel   $a0, $t6, .L9428
/* 93D4 */ addiu  $v0, $v0, 0x1
/* 93D8 */ sb     $t7, 0x0($a2)
/* 93DC */ lb     $v1, 0x0($a2)
/* 93E0 */ lw     $a0, 0x4($a1)
/* 93E4 */ slt    $at, $v0, $v1
/* 93E8 */ beqz   $at, .L941C
/* 93EC */ nop
/* 93F0 */ lw     $t9, GOT_bss($gp)
/* 93F4 */ sll    $t8, $v1, 3
/* 93F8 */ addiu  $t9, $t9, %lo(bss_0)
/* 93FC */ addu   $v0, $t8, $t9
.L9400:
/* 9400 */ lw     $t0, 0x8($a1)
/* 9404 */ lw     $t1, 0xC($a1)
/* 9408 */ addiu  $a1, $a1, 0x8
/* 940C */ sltu   $at, $a1, $v0
/* 9410 */ sw     $t0, -0x8($a1)
/* 9414 */ bnez   $at, .L9400
/* 9418 */ sw     $t1, -0x4($a1)
.L941C:
/* 941C */ jr     $ra
/* 9420 */ or     $v0, $a0, $zero
/* 9424 */ addiu  $v0, $v0, 0x1
.L9428:
/* 9428 */ slt    $at, $v0, $v1
/* 942C */ bnez   $at, .L93CC
/* 9430 */ addiu  $a1, $a1, 0x8
.L9434:
/* 9434 */ or     $v0, $zero, $zero
/* 9438 */ jr     $ra
/* 943C */ nop

# Asks an actor to jump to a frame.
# export 21
glabel animseqJumpTo
/* 9440 */ lbu    $t6, 0x9D($a0)
/* 9444 */ sw     $a1, 0x80($a0)
/* 9448 */ ori    $t7, $t6, 0x40
/* 944C */ sb     $t7, 0x9D($a0)
/* 9450 */ jr     $ra
/* 9454 */ nop

# returns the value that conditions 16 and 17 of a sequence test
# export 22
glabel animseqGetFlag28
/* 9458 */ lui    $gp, 0x0
/* 945C */ ori    $gp, $gp, 0x0
/* 9460 */ nop
/* 9464 */ lw     $v0, GOT_data($gp)
/* 9468 */ lb     $v0, %lo(data_28)($v0)
/* 946C */ jr     $ra
/* 9470 */ nop

# sets the value that conditions 16 and 17 of a sequence test
# export 23
glabel animseqSetFlag28
/* 9474 */ lui    $gp, 0x0
/* 9478 */ ori    $gp, $gp, 0x0
/* 947C */ nop
/* 9480 */ sw     $a0, 0x0($sp)
/* 9484 */ sll    $t6, $a0, 24
/* 9488 */ sra    $a0, $t6, 24
/* 948C */ lw     $at, GOT_data($gp)
/* 9490 */ sb     $a0, %lo(data_28)($at)
/* 9494 */ jr     $ra
/* 9498 */ nop

# returns the counter that conditions 9 and 10 test for being above 0; Cannon counts it down
# export 24
glabel animseqGetCounter1
/* 949C */ lui    $gp, 0x0
/* 94A0 */ ori    $gp, $gp, 0x0
/* 94A4 */ nop
/* 94A8 */ lw     $v0, GOT_data($gp)
/* 94AC */ lh     $v0, %lo(data_14)($v0)
/* 94B0 */ jr     $ra
/* 94B4 */ nop

# sets the counter that conditions 9 and 10 of a sequence test
# export 25
glabel animseqSetCounter1
/* 94B8 */ lui    $gp, 0x0
/* 94BC */ ori    $gp, $gp, 0x0
/* 94C0 */ nop
/* 94C4 */ sw     $a0, 0x0($sp)
/* 94C8 */ sll    $t6, $a0, 16
/* 94CC */ sra    $a0, $t6, 16
/* 94D0 */ lw     $at, GOT_data($gp)
/* 94D4 */ sh     $a0, %lo(data_14)($at)
/* 94D8 */ jr     $ra
/* 94DC */ nop

# returns the counter that conditions 11 and 12 test for being above 0; Cannon counts it down
# export 26
glabel animseqGetCounter2
/* 94E0 */ lui    $gp, 0x0
/* 94E4 */ ori    $gp, $gp, 0x0
/* 94E8 */ nop
/* 94EC */ lw     $v0, GOT_data($gp)
/* 94F0 */ lh     $v0, %lo(data_18)($v0)
/* 94F4 */ jr     $ra
/* 94F8 */ nop

# sets the counter that conditions 11 and 12 of a sequence test
# export 27
glabel animseqSetCounter2
/* 94FC */ lui    $gp, 0x0
/* 9500 */ ori    $gp, $gp, 0x0
/* 9504 */ nop
/* 9508 */ sw     $a0, 0x0($sp)
/* 950C */ sll    $t6, $a0, 16
/* 9510 */ sra    $a0, $t6, 16
/* 9514 */ lw     $at, GOT_data($gp)
/* 9518 */ sh     $a0, %lo(data_18)($at)
/* 951C */ jr     $ra
/* 9520 */ nop

# Stops the object's way and turns it or its head to the player.
# export 29
glabel animseqTurnToPlayer
/* 9524 */ lui    $gp, 0x0
/* 9528 */ ori    $gp, $gp, 0x0
/* 952C */ nop
/* 9530 */ addiu  $sp, $sp, -0x58
/* 9534 */ sw     $s0, 0x14($sp)
/* 9538 */ sw     $a3, 0x64($sp)
/* 953C */ sll    $t6, $a3, 16
/* 9540 */ sra    $a3, $t6, 16
/* 9544 */ or     $s0, $a1, $zero
/* 9548 */ sw     $ra, 0x1C($sp)
/* 954C */ sw     $gp, 0x18($sp)
/* 9550 */ sw     $a0, 0x58($sp)
/* 9554 */ sw     $a2, 0x60($sp)
/* 9558 */ lw     $t9, GOT_objGetPlayer($gp)
/* 955C */ sh     $a3, 0x66($sp)
/* 9560 */ jalr   $t9
/* 9564 */ nop
/* 9568 */ lh     $a3, 0x66($sp)
/* 956C */ lw     $gp, 0x18($sp)
/* 9570 */ lh     $t0, 0x6A($sp)
/* 9574 */ mtc1   $a3, $f4
/* 9578 */ lw     $at, GOT_ro($gp)
/* 957C */ lh     $t5, 0x62($sp)
/* 9580 */ cvt.s.w $f6, $f4
/* 9584 */ lwc1   $f0, %lo(ro_404)($at)
/* 9588 */ mtc1   $t0, $f18
/* 958C */ sw     $v0, 0x30($sp)
/* 9590 */ addiu  $at, $zero, 0x4
/* 9594 */ cvt.s.w $f4, $f18
/* 9598 */ mul.s  $f8, $f6, $f0
/* 959C */ trunc.w.s $f10, $f8
/* 95A0 */ mul.s  $f6, $f4, $f0
/* 95A4 */ mfc1   $a3, $f10
/* 95A8 */ mtc1   $t5, $f10
/* 95AC */ sll    $t9, $a3, 16
/* 95B0 */ cvt.s.w $f18, $f10
/* 95B4 */ sra    $t1, $t9, 16
/* 95B8 */ trunc.w.s $f8, $f6
/* 95BC */ mul.s  $f4, $f18, $f0
/* 95C0 */ mfc1   $t0, $f8
/* 95C4 */ nop
/* 95C8 */ sll    $t3, $t0, 16
/* 95CC */ trunc.w.s $f6, $f4
/* 95D0 */ sra    $t0, $t3, 16
/* 95D4 */ mfc1   $t7, $f6
/* 95D8 */ nop
/* 95DC */ sh     $t7, 0x62($sp)
/* 95E0 */ lb     $v1, 0x62($s0)
/* 95E4 */ bnel   $v1, $at, .L9898
/* 95E8 */ addiu  $at, $zero, 0x5
/* 95EC */ lh     $t8, 0x7A($s0)
/* 95F0 */ or     $a1, $zero, $zero
/* 95F4 */ andi   $t9, $t8, 0xFFFD
/* 95F8 */ sh     $t9, 0x7A($s0)
/* 95FC */ lw     $t9, GOT_objFindJoint($gp)
/* 9600 */ sh     $t1, 0x66($sp)
/* 9604 */ lw     $a0, 0x58($sp)
/* 9608 */ jalr   $t9
/* 960C */ nop
/* 9610 */ lw     $gp, 0x18($sp)
/* 9614 */ lw     $a1, 0x30($sp)
/* 9618 */ beqz   $v0, .L962C
/* 961C */ lh     $a3, 0x66($sp)
/* 9620 */ lh     $t1, 0x7A($s0)
/* 9624 */ andi   $t2, $t1, 0xFFF7
/* 9628 */ sh     $t2, 0x7A($s0)
.L962C:
/* 962C */ mtc1   $zero, $f16
/* 9630 */ lw     $v0, GOT_page1($gp)
/* 9634 */ or     $a2, $zero, $zero
/* 9638 */ swc1   $f16, 0x4C($s0)
/* 963C */ addiu  $v0, $v0, %lo(animseqResetHead)
/* 9640 */ sw     $v0, 0xF4($s0)
/* 9644 */ swc1   $f16, 0x50($s0)
/* 9648 */ swc1   $f16, 0x54($s0)
/* 964C */ lw     $t9, GOT_objGetAngleTo($gp)
/* 9650 */ sh     $a3, 0x66($sp)
/* 9654 */ sw     $v0, 0x24($sp)
/* 9658 */ jalr   $t9
/* 965C */ lw     $a0, 0x58($sp)
/* 9660 */ lw     $gp, 0x18($sp)
/* 9664 */ lw     $a1, 0x30($sp)
/* 9668 */ bltz   $v0, .L9680
/* 966C */ lh     $a3, 0x66($sp)
/* 9670 */ sll    $v1, $v0, 16
/* 9674 */ sra    $a0, $v1, 16
/* 9678 */ b      .L9690
/* 967C */ or     $v1, $a0, $zero
.L9680:
/* 9680 */ sll    $v1, $v0, 16
/* 9684 */ sra    $t4, $v1, 16
/* 9688 */ or     $v1, $t4, $zero
/* 968C */ negu   $a0, $t4
.L9690:
/* 9690 */ slt    $at, $a0, $a3
/* 9694 */ beqz   $at, .L96A4
/* 9698 */ lw     $v0, 0x58($sp)
/* 969C */ b      .L96C4
/* 96A0 */ or     $a0, $zero, $zero
.L96A4:
/* 96A4 */ blez   $v1, .L96BC
/* 96A8 */ addu   $a0, $v1, $a3
/* 96AC */ subu   $a0, $v1, $a3
/* 96B0 */ sll    $t5, $a0, 16
/* 96B4 */ b      .L96C4
/* 96B8 */ sra    $a0, $t5, 16
.L96BC:
/* 96BC */ sll    $t7, $a0, 16
/* 96C0 */ sra    $a0, $t7, 16
.L96C4:
/* 96C4 */ sh     $a0, 0x5C($s0)
/* 96C8 */ lw     $t9, 0x74($v0)
/* 96CC */ lwc1   $f8, 0xC($a1)
/* 96D0 */ lui    $at, 0x41F0
/* 96D4 */ lwc1   $f10, 0x0($t9)
/* 96D8 */ lw     $t9, GOT_sqrtf($gp)
/* 96DC */ sub.s  $f18, $f8, $f10
/* 96E0 */ swc1   $f18, 0x34($sp)
/* 96E4 */ lw     $t1, 0x74($v0)
/* 96E8 */ lwc1   $f4, 0x10($a1)
/* 96EC */ lwc1   $f6, 0x4($t1)
/* 96F0 */ sub.s  $f8, $f4, $f6
/* 96F4 */ swc1   $f8, 0x38($sp)
/* 96F8 */ lw     $t2, 0x74($v0)
/* 96FC */ lwc1   $f10, 0x14($a1)
/* 9700 */ lwc1   $f6, 0x38($sp)
/* 9704 */ lwc1   $f18, 0x8($t2)
/* 9708 */ mtc1   $at, $f8
/* 970C */ sh     $a0, 0x56($sp)
/* 9710 */ sub.s  $f4, $f10, $f18
/* 9714 */ lwc1   $f18, 0x34($sp)
/* 9718 */ add.s  $f10, $f6, $f8
/* 971C */ swc1   $f4, 0x3C($sp)
/* 9720 */ mul.s  $f4, $f18, $f18
/* 9724 */ lwc1   $f6, 0x3C($sp)
/* 9728 */ swc1   $f10, 0x38($sp)
/* 972C */ mul.s  $f8, $f6, $f6
/* 9730 */ jalr   $t9
/* 9734 */ add.s  $f12, $f4, $f8
/* 9738 */ lw     $gp, 0x18($sp)
/* 973C */ lwc1   $f12, 0x38($sp)
/* 9740 */ mov.s  $f14, $f0
/* 9744 */ lw     $t9, GOT_arctan2f($gp)
/* 9748 */ jalr   $t9
/* 974C */ nop
/* 9750 */ lh     $a0, 0x56($sp)
/* 9754 */ lw     $gp, 0x18($sp)
/* 9758 */ mtc1   $zero, $f16
/* 975C */ addiu  $t3, $zero, 0x5
/* 9760 */ sh     $v0, 0x5E($s0)
/* 9764 */ sh     $zero, 0x60($s0)
/* 9768 */ sb     $t3, 0x62($s0)
/* 976C */ beqz   $a0, .L97B4
/* 9770 */ swc1   $f16, 0x58($s0)
/* 9774 */ lh     $t4, 0x62($sp)
/* 9778 */ mtc1   $a0, $f6
/* 977C */ mtc1   $zero, $f8
/* 9780 */ mtc1   $t4, $f10
/* 9784 */ cvt.s.w $f4, $f6
/* 9788 */ cvt.s.w $f18, $f10
/* 978C */ div.s  $f0, $f18, $f4
/* 9790 */ c.le.s $f8, $f0
/* 9794 */ nop
/* 9798 */ bc1fl  .L97AC
/* 979C */ neg.s  $f10, $f0
/* 97A0 */ b      .L97C4
/* 97A4 */ swc1   $f0, 0x24($s0)
/* 97A8 */ neg.s  $f10, $f0
.L97AC:
/* 97AC */ b      .L97C4
/* 97B0 */ swc1   $f10, 0x24($s0)
.L97B4:
/* 97B4 */ lui    $at, 0x3F80
/* 97B8 */ mtc1   $at, $f6
/* 97BC */ nop
/* 97C0 */ swc1   $f6, 0x24($s0)
.L97C4:
/* 97C4 */ lwc1   $f0, 0x24($s0)
/* 97C8 */ lui    $at, 0x3E80
/* 97CC */ c.lt.s $f0, $f16
/* 97D0 */ nop
/* 97D4 */ bc1fl  .L97E8
/* 97D8 */ mtc1   $at, $f12
/* 97DC */ b      .L980C
/* 97E0 */ swc1   $f16, 0x24($s0)
/* 97E4 */ mtc1   $at, $f12
.L97E8:
/* 97E8 */ nop
/* 97EC */ c.lt.s $f12, $f0
/* 97F0 */ nop
/* 97F4 */ bc1fl  .L9808
/* 97F8 */ mov.s  $f2, $f0
/* 97FC */ b      .L9808
/* 9800 */ mov.s  $f2, $f12
/* 9804 */ mov.s  $f2, $f0
.L9808:
/* 9808 */ swc1   $f2, 0x24($s0)
.L980C:
/* 980C */ lh     $t5, 0x6E($sp)
/* 9810 */ addiu  $v0, $zero, -0x1
/* 9814 */ lh     $a1, 0x72($sp)
/* 9818 */ beql   $t5, $v0, .L9888
/* 981C */ lw     $t1, 0x24($sp)
/* 9820 */ beql   $a1, $v0, .L9888
/* 9824 */ lw     $t1, 0x24($sp)
/* 9828 */ lh     $t6, 0x7A($s0)
/* 982C */ lh     $t8, 0x5C($s0)
/* 9830 */ andi   $t7, $t6, 0xFFFB
/* 9834 */ bgez   $t8, .L9860
/* 9838 */ sh     $t7, 0x7A($s0)
/* 983C */ beql   $a1, $v0, .L9888
/* 9840 */ lw     $t1, 0x24($sp)
/* 9844 */ lw     $t9, GOT_objSetAnim($gp)
/* 9848 */ mfc1   $a2, $f16
/* 984C */ lw     $a0, 0x58($sp)
/* 9850 */ jalr   $t9
/* 9854 */ or     $a3, $zero, $zero
/* 9858 */ b      .L9884
/* 985C */ lw     $gp, 0x18($sp)
.L9860:
/* 9860 */ lh     $t9, 0x6E($sp)
/* 9864 */ beq    $t9, $v0, .L9884
/* 9868 */ or     $a1, $t9, $zero
/* 986C */ lw     $t9, GOT_objSetAnim($gp)
/* 9870 */ mfc1   $a2, $f16
/* 9874 */ lw     $a0, 0x58($sp)
/* 9878 */ jalr   $t9
/* 987C */ or     $a3, $zero, $zero
/* 9880 */ lw     $gp, 0x18($sp)
.L9884:
/* 9884 */ lw     $t1, 0x24($sp)
.L9888:
/* 9888 */ addiu  $v0, $zero, 0x1
/* 988C */ b      .L9B5C
/* 9890 */ sw     $t1, 0xF4($s0)
/* 9894 */ addiu  $at, $zero, 0x5
.L9898:
/* 9898 */ bne    $v1, $at, .L9B5C
/* 989C */ or     $v0, $zero, $zero
/* 98A0 */ lwc1   $f0, 0x24($s0)
/* 98A4 */ lwc1   $f18, 0x58($s0)
/* 98A8 */ lui    $at, 0x3F80
/* 98AC */ mtc1   $at, $f8
/* 98B0 */ add.s  $f4, $f18, $f0
/* 98B4 */ swc1   $f4, 0x58($s0)
/* 98B8 */ lwc1   $f10, 0x58($s0)
/* 98BC */ c.lt.s $f8, $f10
/* 98C0 */ nop
/* 98C4 */ bc1fl  .L98E0
/* 98C8 */ lh     $t3, 0x5C($s0)
/* 98CC */ lw     $at, GOT_ro($gp)
/* 98D0 */ lwc1   $f0, 0x24($s0)
/* 98D4 */ lwc1   $f6, %lo(ro_408)($at)
/* 98D8 */ swc1   $f6, 0x58($s0)
/* 98DC */ lh     $t3, 0x5C($s0)
.L98E0:
/* 98E0 */ lw     $a0, 0x58($sp)
/* 98E4 */ or     $a1, $zero, $zero
/* 98E8 */ mtc1   $t3, $f18
/* 98EC */ lh     $t2, 0x0($a0)
/* 98F0 */ cvt.s.w $f4, $f18
/* 98F4 */ mul.s  $f8, $f0, $f4
/* 98F8 */ trunc.w.s $f10, $f8
/* 98FC */ mfc1   $t7, $f10
/* 9900 */ nop
/* 9904 */ addu   $t8, $t2, $t7
/* 9908 */ sh     $t8, 0x0($a0)
/* 990C */ lw     $t9, GOT_objFindJoint($gp)
/* 9910 */ sh     $t0, 0x6A($sp)
/* 9914 */ jalr   $t9
/* 9918 */ nop
/* 991C */ lw     $gp, 0x18($sp)
/* 9920 */ lw     $a1, 0x30($sp)
/* 9924 */ beqz   $v0, .L9A28
/* 9928 */ lh     $t0, 0x6A($sp)
/* 992C */ lh     $t9, 0x7A($s0)
/* 9930 */ or     $a2, $zero, $zero
/* 9934 */ andi   $t1, $t9, 0xFFF7
/* 9938 */ sh     $t1, 0x7A($s0)
/* 993C */ lw     $t9, GOT_objGetAngleTo($gp)
/* 9940 */ sh     $t0, 0x6A($sp)
/* 9944 */ sw     $v0, 0x50($sp)
/* 9948 */ jalr   $t9
/* 994C */ lw     $a0, 0x58($sp)
/* 9950 */ lw     $v1, 0x50($sp)
/* 9954 */ lui    $at, 0x3F80
/* 9958 */ mtc1   $at, $f4
/* 995C */ lh     $t3, 0x2($v1)
/* 9960 */ lwc1   $f2, 0x58($s0)
/* 9964 */ lh     $t0, 0x6A($sp)
/* 9968 */ mtc1   $t3, $f6
/* 996C */ sub.s  $f8, $f4, $f2
/* 9970 */ negu   $t4, $t0
/* 9974 */ lw     $gp, 0x18($sp)
/* 9978 */ cvt.s.w $f18, $f6
/* 997C */ mtc1   $v0, $f6
/* 9980 */ nop
/* 9984 */ cvt.s.w $f4, $f6
/* 9988 */ mul.s  $f10, $f18, $f8
/* 998C */ mtc1   $t4, $f8
/* 9990 */ mul.s  $f18, $f4, $f2
/* 9994 */ cvt.s.w $f12, $f8
/* 9998 */ add.s  $f0, $f10, $f18
/* 999C */ c.lt.s $f0, $f12
/* 99A0 */ nop
/* 99A4 */ bc1fl  .L99B8
/* 99A8 */ mtc1   $t0, $f6
/* 99AC */ b      .L99E0
/* 99B0 */ mov.s  $f0, $f12
/* 99B4 */ mtc1   $t0, $f6
.L99B8:
/* 99B8 */ nop
/* 99BC */ cvt.s.w $f12, $f6
/* 99C0 */ c.lt.s $f12, $f0
/* 99C4 */ nop
/* 99C8 */ bc1fl  .L99DC
/* 99CC */ mov.s  $f2, $f0
/* 99D0 */ b      .L99DC
/* 99D4 */ mov.s  $f2, $f12
/* 99D8 */ mov.s  $f2, $f0
.L99DC:
/* 99DC */ mov.s  $f0, $f2
.L99E0:
/* 99E0 */ trunc.w.s $f4, $f0
/* 99E4 */ sra    $v0, $t0, 1
/* 99E8 */ negu   $t9, $v0
/* 99EC */ mfc1   $t6, $f4
/* 99F0 */ mtc1   $t9, $f4
/* 99F4 */ sh     $t6, 0x2($v1)
/* 99F8 */ lh     $t2, 0x5E($s0)
/* 99FC */ lwc1   $f8, 0x58($s0)
/* 9A00 */ mtc1   $t2, $f10
/* 9A04 */ nop
/* 9A08 */ cvt.s.w $f18, $f10
/* 9A0C */ cvt.s.w $f10, $f4
/* 9A10 */ mul.s  $f0, $f18, $f8
/* 9A14 */ trunc.w.s $f6, $f0
/* 9A18 */ c.lt.s $f0, $f10
/* 9A1C */ mfc1   $t8, $f6
/* 9A20 */ bc1t   .L9A28
/* 9A24 */ sh     $t8, 0x0($v1)
.L9A28:
/* 9A28 */ lh     $t1, 0x6E($sp)
/* 9A2C */ addiu  $v0, $zero, -0x1
/* 9A30 */ lh     $a1, 0x72($sp)
/* 9A34 */ beql   $t1, $v0, .L9AE4
/* 9A38 */ lui    $at, 0x3F80
/* 9A3C */ beql   $a1, $v0, .L9AE4
/* 9A40 */ lui    $at, 0x3F80
/* 9A44 */ lh     $v0, 0x5C($s0)
/* 9A48 */ bltz   $v0, .L9A5C
/* 9A4C */ negu   $t3, $v0
/* 9A50 */ mtc1   $v0, $f8
/* 9A54 */ b      .L9A68
/* 9A58 */ cvt.s.w $f0, $f8
.L9A5C:
/* 9A5C */ mtc1   $t3, $f6
/* 9A60 */ nop
/* 9A64 */ cvt.s.w $f0, $f6
.L9A68:
/* 9A68 */ lw     $at, GOT_ro($gp)
/* 9A6C */ lw     $t9, GOT_objCalcAnimSpeed($gp)
/* 9A70 */ lw     $a0, 0x58($sp)
/* 9A74 */ lwc1   $f4, %lo(ro_40C)($at)
/* 9A78 */ lw     $at, GOT_ro($gp)
/* 9A7C */ addiu  $a2, $sp, 0x4C
/* 9A80 */ mul.s  $f10, $f0, $f4
/* 9A84 */ lwc1   $f18, %lo(ro_410)($at)
/* 9A88 */ div.s  $f0, $f10, $f18
/* 9A8C */ mfc1   $a1, $f0
/* 9A90 */ jalr   $t9
/* 9A94 */ nop
/* 9A98 */ lw     $gp, 0x18($sp)
/* 9A9C */ lw     $a0, 0x58($sp)
/* 9AA0 */ lw     $a1, 0x4C($sp)
/* 9AA4 */ lw     $t4, GOT_D_8008C950($gp)
/* 9AA8 */ lui    $at, 0x4F80
/* 9AAC */ lbu    $t4, 0x0($t4)
/* 9AB0 */ mtc1   $t4, $f8
/* 9AB4 */ bgez   $t4, .L9AC8
/* 9AB8 */ cvt.s.w $f8, $f8
/* 9ABC */ mtc1   $at, $f6
/* 9AC0 */ nop
/* 9AC4 */ add.s  $f8, $f8, $f6
.L9AC8:
/* 9AC8 */ lw     $t9, GOT_objAdvanceAnim($gp)
/* 9ACC */ mfc1   $a2, $f8
/* 9AD0 */ or     $a3, $zero, $zero
/* 9AD4 */ jalr   $t9
/* 9AD8 */ nop
/* 9ADC */ lw     $gp, 0x18($sp)
/* 9AE0 */ lui    $at, 0x3F80
.L9AE4:
/* 9AE4 */ mtc1   $at, $f4
/* 9AE8 */ lwc1   $f10, 0x58($s0)
/* 9AEC */ c.lt.s $f4, $f10
/* 9AF0 */ nop
/* 9AF4 */ bc1f   .L9B54
/* 9AF8 */ nop
/* 9AFC */ lh     $t5, 0x7A($s0)
/* 9B00 */ sb     $zero, 0x62($s0)
/* 9B04 */ or     $a1, $zero, $zero
/* 9B08 */ ori    $t6, $t5, 0x8
/* 9B0C */ sh     $t6, 0x7A($s0)
/* 9B10 */ lw     $t9, GOT_objFindJoint($gp)
/* 9B14 */ lw     $a0, 0x58($sp)
/* 9B18 */ jalr   $t9
/* 9B1C */ nop
/* 9B20 */ lui    $at, 0x3F80
/* 9B24 */ mtc1   $at, $f18
/* 9B28 */ lwc1   $f8, 0x58($s0)
/* 9B2C */ lh     $t2, 0x2($v0)
/* 9B30 */ lw     $gp, 0x18($sp)
/* 9B34 */ c.lt.s $f18, $f8
/* 9B38 */ sh     $t2, 0x120($s0)
/* 9B3C */ lh     $t7, 0x0($v0)
/* 9B40 */ bc1f   .L9B54
/* 9B44 */ sh     $t7, 0x122($s0)
/* 9B48 */ lh     $t8, 0x7A($s0)
/* 9B4C */ ori    $t9, $t8, 0x4
/* 9B50 */ sh     $t9, 0x7A($s0)
.L9B54:
/* 9B54 */ b      .L9B5C
/* 9B58 */ addiu  $v0, $zero, 0x1
.L9B5C:
/* 9B5C */ lw     $ra, 0x1C($sp)
/* 9B60 */ lw     $s0, 0x14($sp)
/* 9B64 */ addiu  $sp, $sp, 0x58
/* 9B68 */ jr     $ra
/* 9B6C */ nop

# Sets the head joint back to 0.
glabel animseqResetHead
/* 9B70 */ lui    $gp, 0x0
/* 9B74 */ ori    $gp, $gp, 0x0
/* 9B78 */ nop
/* 9B7C */ addiu  $sp, $sp, -0x20
/* 9B80 */ sw     $ra, 0x1C($sp)
/* 9B84 */ sw     $gp, 0x18($sp)
/* 9B88 */ sw     $a1, 0x24($sp)
/* 9B8C */ sw     $a2, 0x28($sp)
/* 9B90 */ lw     $t9, GOT_objFindJoint($gp)
/* 9B94 */ or     $a1, $zero, $zero
/* 9B98 */ jalr   $t9
/* 9B9C */ nop
/* 9BA0 */ beqz   $v0, .L9BB0
/* 9BA4 */ lw     $gp, 0x18($sp)
/* 9BA8 */ sh     $zero, 0x2($v0)
/* 9BAC */ sh     $zero, 0x0($v0)
.L9BB0:
/* 9BB0 */ lw     $ra, 0x1C($sp)
/* 9BB4 */ addiu  $sp, $sp, 0x20
/* 9BB8 */ jr     $ra
/* 9BBC */ nop

# Clears the object pairs of a slot.
glabel animseqClearObjects
/* 9BC0 */ lui    $gp, 0x0
/* 9BC4 */ ori    $gp, $gp, 0x0
/* 9BC8 */ nop
/* 9BCC */ lw     $t7, GOT_bss($gp)
/* 9BD0 */ sll    $t6, $a0, 7
/* 9BD4 */ addiu  $a0, $zero, 0x10
/* 9BD8 */ addiu  $t7, $t7, %lo(bss_708)
/* 9BDC */ addu   $v1, $t6, $t7
/* 9BE0 */ or     $v0, $zero, $zero
.L9BE4:
/* 9BE4 */ addiu  $v0, $v0, 0x4
/* 9BE8 */ sw     $zero, 0x8($v1)
/* 9BEC */ sw     $zero, 0x10($v1)
/* 9BF0 */ sw     $zero, 0x18($v1)
/* 9BF4 */ addiu  $v1, $v1, 0x20
/* 9BF8 */ bne    $v0, $a0, .L9BE4
/* 9BFC */ sw     $zero, -0x20($v1)
/* 9C00 */ jr     $ra
/* 9C04 */ nop

# Second object of a pair in a slot.
glabel animseqGetPartner
/* 9C08 */ lui    $gp, 0x0
/* 9C0C */ ori    $gp, $gp, 0x0
/* 9C10 */ nop
/* 9C14 */ lw     $t7, GOT_bss($gp)
/* 9C18 */ sll    $t6, $a0, 7
/* 9C1C */ or     $v1, $zero, $zero
/* 9C20 */ addiu  $t7, $t7, %lo(bss_708)
/* 9C24 */ addu   $a2, $t6, $t7
/* 9C28 */ addiu  $v0, $zero, 0x80
.L9C2C:
/* 9C2C */ lw     $t8, 0x0($a2)
/* 9C30 */ addiu  $v1, $v1, 0x20
/* 9C34 */ bnel   $a1, $t8, .L9C48
/* 9C38 */ lw     $t9, 0x8($a2)
/* 9C3C */ jr     $ra
/* 9C40 */ lw     $v0, 0x4($a2)
/* 9C44 */ lw     $t9, 0x8($a2)
.L9C48:
/* 9C48 */ bnel   $a1, $t9, .L9C5C
/* 9C4C */ lw     $t0, 0x10($a2)
/* 9C50 */ jr     $ra
/* 9C54 */ lw     $v0, 0xC($a2)
/* 9C58 */ lw     $t0, 0x10($a2)
.L9C5C:
/* 9C5C */ bnel   $a1, $t0, .L9C70
/* 9C60 */ lw     $t1, 0x18($a2)
/* 9C64 */ jr     $ra
/* 9C68 */ lw     $v0, 0x14($a2)
/* 9C6C */ lw     $t1, 0x18($a2)
.L9C70:
/* 9C70 */ bne    $a1, $t1, .L9C80
/* 9C74 */ nop
/* 9C78 */ jr     $ra
/* 9C7C */ lw     $v0, 0x1C($a2)
.L9C80:
/* 9C80 */ bne    $v1, $v0, .L9C2C
/* 9C84 */ addiu  $a2, $a2, 0x20
/* 9C88 */ or     $v0, $zero, $zero
/* 9C8C */ jr     $ra
/* 9C90 */ nop

# Adds a pair of object and actor to a slot.
glabel animseqAddObject
/* 9C94 */ lui    $gp, 0x0
/* 9C98 */ ori    $gp, $gp, 0x0
/* 9C9C */ nop
/* 9CA0 */ lw     $t7, GOT_bss($gp)
/* 9CA4 */ sll    $t6, $a0, 7
/* 9CA8 */ addiu  $a0, $zero, 0x80
/* 9CAC */ addiu  $t7, $t7, %lo(bss_708)
/* 9CB0 */ addu   $a3, $t6, $t7
/* 9CB4 */ or     $v1, $zero, $zero
.L9CB8:
/* 9CB8 */ lw     $v0, 0x0($a3)
/* 9CBC */ addiu  $v1, $v1, 0x8
/* 9CC0 */ beql   $v0, $zero, .L9CDC
/* 9CC4 */ sw     $a1, 0x0($a3)
/* 9CC8 */ beql   $a1, $v0, .L9CDC
/* 9CCC */ sw     $a1, 0x0($a3)
/* 9CD0 */ bne    $v1, $a0, .L9CB8
/* 9CD4 */ addiu  $a3, $a3, 0x8
/* 9CD8 */ sw     $a1, 0x0($a3)
.L9CDC:
/* 9CDC */ sw     $a2, 0x4($a3)
/* 9CE0 */ jr     $ra
/* 9CE4 */ nop

# Starts camera 0x5F at the target object.
glabel animseqStartTalkCamera
/* 9CE8 */ lui    $gp, 0x0
/* 9CEC */ ori    $gp, $gp, 0x0
/* 9CF0 */ nop
/* 9CF4 */ addiu  $sp, $sp, -0x48
/* 9CF8 */ sw     $ra, 0x2C($sp)
/* 9CFC */ sw     $gp, 0x28($sp)
/* 9D00 */ sw     $a0, 0x48($sp)
/* 9D04 */ lw     $t6, GOT_gDLL_camcontrol($gp)
/* 9D08 */ lw     $t6, 0x0($t6)
/* 9D0C */ lw     $t7, 0x0($t6)
/* 9D10 */ lw     $t9, 0x10($t7)  # gDLL_camcontrol[3]
/* 9D14 */ jalr   $t9
/* 9D18 */ nop
/* 9D1C */ addiu  $at, $zero, 0x5F
/* 9D20 */ beq    $v0, $at, .L9DC4
/* 9D24 */ lw     $gp, 0x28($sp)
/* 9D28 */ lw     $t8, GOT_gDLL_camcontrol($gp)
/* 9D2C */ lw     $t8, 0x0($t8)
/* 9D30 */ lw     $t0, 0x0($t8)
/* 9D34 */ lw     $t9, 0x40($t0)  # gDLL_camcontrol[15]
/* 9D38 */ jalr   $t9
/* 9D3C */ nop
/* 9D40 */ beqz   $v0, .L9DC4
/* 9D44 */ lw     $gp, 0x28($sp)
/* 9D48 */ lw     $t1, 0x74($v0)
/* 9D4C */ beql   $t1, $zero, .L9DC8
/* 9D50 */ lw     $ra, 0x2C($sp)
/* 9D54 */ lw     $t2, 0x74($v0)
/* 9D58 */ lw     $t0, GOT_gDLL_camcontrol($gp)
/* 9D5C */ lw     $t5, 0x48($sp)
/* 9D60 */ lwc1   $f4, 0x0($t2)
/* 9D64 */ lw     $t0, 0x0($t0)
/* 9D68 */ addiu  $t6, $sp, 0x34
/* 9D6C */ swc1   $f4, 0x34($sp)
/* 9D70 */ lw     $t3, 0x74($v0)
/* 9D74 */ addiu  $t7, $zero, 0x3C
/* 9D78 */ addiu  $t8, $zero, 0xFF
/* 9D7C */ lwc1   $f6, 0x4($t3)
/* 9D80 */ addiu  $a0, $zero, 0x5F
/* 9D84 */ addiu  $a1, $zero, 0x1
/* 9D88 */ swc1   $f6, 0x38($sp)
/* 9D8C */ lw     $t4, 0x74($v0)
/* 9D90 */ or     $a2, $zero, $zero
/* 9D94 */ addiu  $a3, $zero, 0x10
/* 9D98 */ lwc1   $f8, 0x8($t4)
/* 9D9C */ sw     $t8, 0x18($sp)
/* 9DA0 */ sw     $t7, 0x14($sp)
/* 9DA4 */ sw     $t6, 0x10($sp)
/* 9DA8 */ sb     $t5, 0x40($sp)
/* 9DAC */ swc1   $f8, 0x3C($sp)
/* 9DB0 */ lw     $t9, 0x0($t0)
/* 9DB4 */ lw     $t9, 0x1C($t9)  # gDLL_camcontrol[6]
/* 9DB8 */ jalr   $t9
/* 9DBC */ nop
/* 9DC0 */ lw     $gp, 0x28($sp)
.L9DC4:
/* 9DC4 */ lw     $ra, 0x2C($sp)
.L9DC8:
/* 9DC8 */ addiu  $sp, $sp, 0x48
/* 9DCC */ jr     $ra
/* 9DD0 */ nop

# From camera 0x5F back to camera 0x54.
glabel animseqEndTalkCamera
/* 9DD4 */ lui    $gp, 0x0
/* 9DD8 */ ori    $gp, $gp, 0x0
/* 9DDC */ nop
/* 9DE0 */ addiu  $sp, $sp, -0x30
/* 9DE4 */ sw     $ra, 0x2C($sp)
/* 9DE8 */ sw     $gp, 0x28($sp)
/* 9DEC */ lw     $t6, GOT_gDLL_camcontrol($gp)
/* 9DF0 */ lw     $t6, 0x0($t6)
/* 9DF4 */ lw     $t7, 0x0($t6)
/* 9DF8 */ lw     $t9, 0x10($t7)  # gDLL_camcontrol[3]
/* 9DFC */ jalr   $t9
/* 9E00 */ nop
/* 9E04 */ addiu  $at, $zero, 0x5F
/* 9E08 */ bne    $v0, $at, .L9E48
/* 9E0C */ lw     $gp, 0x28($sp)
/* 9E10 */ lw     $t8, GOT_gDLL_camcontrol($gp)
/* 9E14 */ sw     $zero, 0x10($sp)
/* 9E18 */ sw     $zero, 0x14($sp)
/* 9E1C */ lw     $t8, 0x0($t8)
/* 9E20 */ sw     $zero, 0x18($sp)
/* 9E24 */ addiu  $a0, $zero, 0x54
/* 9E28 */ lw     $t0, 0x0($t8)
/* 9E2C */ or     $a1, $zero, $zero
/* 9E30 */ addiu  $a2, $zero, 0x3
/* 9E34 */ lw     $t9, 0x1C($t0)  # gDLL_camcontrol[6]
/* 9E38 */ or     $a3, $zero, $zero
/* 9E3C */ jalr   $t9
/* 9E40 */ nop
/* 9E44 */ lw     $gp, 0x28($sp)
.L9E48:
/* 9E48 */ lw     $ra, 0x2C($sp)
/* 9E4C */ addiu  $sp, $sp, 0x30
/* 9E50 */ jr     $ra
/* 9E54 */ nop

# object number that takes the place of the stand-in 0x443 in the next sequence, and the object to play it
# export 30
glabel animseqSetNextObject
/* 9E58 */ lui    $gp, 0x0
/* 9E5C */ ori    $gp, $gp, 0x0
/* 9E60 */ nop
/* 9E64 */ lw     $at, GOT_data($gp)
/* 9E68 */ addiu  $v0, $zero, 0x1
/* 9E6C */ sw     $a0, %lo(data_20)($at)
/* 9E70 */ lw     $at, GOT_data($gp)
/* 9E74 */ sw     $a1, %lo(data_24)($at)
/* 9E78 */ lw     $at, GOT_data($gp)
/* 9E7C */ sb     $a2, %lo(data_1C)($at)
/* 9E80 */ jr     $ra
/* 9E84 */ nop

# offset for the place of the camera actor (object 0x1E) in the next sequence
# export 31
glabel animseqSetNextOffset
/* 9E88 */ lui    $gp, 0x0
/* 9E8C */ ori    $gp, $gp, 0x0
/* 9E90 */ nop
/* 9E94 */ lw     $v1, GOT_bss($gp)
/* 9E98 */ sw     $a2, 0x8($sp)
/* 9E9C */ addiu  $t6, $zero, 0x1
/* 9EA0 */ addiu  $v1, $v1, %lo(bss_5B8)
/* 9EA4 */ lw     $at, GOT_bss($gp)
/* 9EA8 */ lwc1   $f4, 0x8($sp)
/* 9EAC */ addiu  $v0, $zero, 0x1
/* 9EB0 */ sb     $t6, %lo(bss_5AC)($at)
/* 9EB4 */ swc1   $f12, 0x0($v1)
/* 9EB8 */ swc1   $f14, 0x4($v1)
/* 9EBC */ swc1   $f4, 0x8($v1)
/* 9EC0 */ jr     $ra
/* 9EC4 */ nop

# Gives several joints of the actor the same angle.
glabel animseqTurnSpine
/* 9EC8 */ lui    $gp, 0x0
/* 9ECC */ ori    $gp, $gp, 0x0
/* 9ED0 */ nop
/* 9ED4 */ addiu  $sp, $sp, -0x30
/* 9ED8 */ sw     $s4, 0x24($sp)
/* 9EDC */ sw     $s3, 0x20($sp)
/* 9EE0 */ sw     $s2, 0x1C($sp)
/* 9EE4 */ or     $s2, $a1, $zero
/* 9EE8 */ or     $s3, $a2, $zero
/* 9EEC */ or     $s4, $a0, $zero
/* 9EF0 */ sw     $ra, 0x2C($sp)
/* 9EF4 */ sw     $gp, 0x28($sp)
/* 9EF8 */ sw     $s1, 0x18($sp)
/* 9EFC */ sw     $s0, 0x14($sp)
/* 9F00 */ lw     $t9, GOT_objGetSpineJoints($gp)
/* 9F04 */ jalr   $t9
/* 9F08 */ nop
/* 9F0C */ lw     $gp, 0x28($sp)
/* 9F10 */ bnez   $s3, .L9F1C
/* 9F14 */ or     $v1, $v0, $zero
/* 9F18 */ addiu  $s3, $zero, 0x9
.L9F1C:
/* 9F1C */ beqz   $s2, .L9F70
/* 9F20 */ slti   $at, $s3, 0x2
/* 9F24 */ bnez   $at, .L9F70
/* 9F28 */ addiu  $s1, $zero, 0x1
/* 9F2C */ addiu  $s0, $v1, 0x4
.L9F30:
/* 9F30 */ lw     $t9, GOT_objFindJoint($gp)
/* 9F34 */ or     $a0, $s4, $zero
/* 9F38 */ lw     $a1, 0x0($s0)
/* 9F3C */ jalr   $t9
/* 9F40 */ nop
/* 9F44 */ beqz   $v0, .L9F64
/* 9F48 */ lw     $gp, 0x28($sp)
/* 9F4C */ lh     $t6, 0x2($s2)
/* 9F50 */ sh     $t6, 0x2($v0)
/* 9F54 */ lh     $t7, 0x0($s2)
/* 9F58 */ sh     $t7, 0x0($v0)
/* 9F5C */ lh     $t8, 0x4($s2)
/* 9F60 */ sh     $t8, 0x4($v0)
.L9F64:
/* 9F64 */ addiu  $s1, $s1, 0x1
/* 9F68 */ bne    $s1, $s3, .L9F30
/* 9F6C */ addiu  $s0, $s0, 0x4
.L9F70:
/* 9F70 */ lw     $ra, 0x2C($sp)
/* 9F74 */ lw     $s0, 0x14($sp)
/* 9F78 */ lw     $s1, 0x18($sp)
/* 9F7C */ lw     $s2, 0x1C($sp)
/* 9F80 */ lw     $s3, 0x20($sp)
/* 9F84 */ lw     $s4, 0x24($sp)
/* 9F88 */ jr     $ra
/* 9F8C */ addiu  $sp, $sp, 0x30

# 0: next sequence uses the object's own values at 0x18, not those relative to its carrier; 1: undo
# export 32
glabel animseqSetUsePlacedPosition
/* 9F90 */ lui    $gp, 0x0
/* 9F94 */ ori    $gp, $gp, 0x0
/* 9F98 */ nop
/* 9F9C */ sw     $a0, 0x0($sp)
/* 9FA0 */ beqz   $a1, .L9FB8
/* 9FA4 */ addiu  $at, $zero, 0x1
/* 9FA8 */ beq    $a1, $at, .L9FD0
/* 9FAC */ nop
/* 9FB0 */ b      .L9FE8
/* 9FB4 */ or     $v0, $zero, $zero
.L9FB8:
/* 9FB8 */ lw     $v0, GOT_bss($gp)
/* 9FBC */ addiu  $v0, $v0, %lo(bss_1D88)
/* 9FC0 */ lbu    $t7, 0x0($v0)
/* 9FC4 */ ori    $t8, $t7, 0x80
/* 9FC8 */ b      .L9FE4
/* 9FCC */ sb     $t8, 0x0($v0)
.L9FD0:
/* 9FD0 */ lw     $v0, GOT_bss($gp)
/* 9FD4 */ addiu  $v0, $v0, %lo(bss_1D88)
/* 9FD8 */ lbu    $t9, 0x0($v0)
/* 9FDC */ andi   $t0, $t9, 0xFF7F
/* 9FE0 */ sb     $t0, 0x0($v0)
.L9FE4:
/* 9FE4 */ or     $v0, $zero, $zero
.L9FE8:
/* 9FE8 */ jr     $ra
/* 9FEC */ nop

dll_rodata
ro_0:
    .asciz "Max activates reached\n"
    .balign 4
    .asciz "CODE OVERFLOW\n"
    .balign 4
    .asciz "MAX_DECISION reached\n"
    .balign 4
    .asciz "st->messages overflow\n"
    .balign 4
    .asciz " MODEL NO %i \n"
    .balign 4
    .asciz " Could Not FInd Obj %i  over %i \n"
    .balign 4
    .word 0x2A2A2A2A
    .asciz "END\n"
    .balign 4
    .asciz "endObjSequence: too many obj frees\n"
    .balign 4
    .asciz "preemptSequenceTime() Overflow!!\n"
    .balign 4
ro_E0:
    .word 0x39D1B717  # 0.0004f
ro_E4:
    .word 0x39D1B717  # 0.0004f
ro_E8:
    .word 0x447FC000  # 1023f
ro_EC:
    .word 0x43360B44  # 182.044f
ro_F0:
    .word 0x43360B44  # 182.044f
ro_F4:
    .word 0x43360B44  # 182.044f
ro_F8:
    .word 0x43360B44  # 182.044f
ro_FC:
    .word 0x43360B44  # 182.044f
ro_100:
    .word 0x43360B44  # 182.044f
ro_104:
    .word 0x43360B44  # 182.044f
ro_108:
    .word 0x43360B44  # 182.044f
ro_10C:
    .word 0x43360B44  # 182.044f
ro_110:
    .word 0x39D1B717  # 0.0004f
ro_114:
    .word 0x39D1B717  # 0.0004f
jtbl_118:
    .gpword .L3824
    .gpword .L36B4
    .gpword .L3894
    .gpword .L3954
    .gpword .L3B54
    .gpword .L3B54
    .gpword .L3880
    .gpword .L3B54
    .gpword .L3B54
    .gpword .L3B54
    .gpword .L38E8
    .gpword .L3B54
    .gpword .L3AB0
    .gpword .L3A64
jtbl_150:
    .gpword .L3C38
    .gpword .L4140
    .gpword .L4140
    .gpword .L4140
    .gpword .L4140
    .gpword .L4140
    .gpword .L4140
    .gpword .L3D8C
    .gpword .L4140
    .gpword .L3F7C
jtbl_178:
    .gpword .L3DB4
    .gpword .L4140
    .gpword .L3E0C
    .gpword .L4140
    .gpword .L4140
    .gpword .L4140
    .gpword .L3E34
    .gpword .L3E68
    .gpword .L3F14
    .gpword .L4140
    .gpword .L4140
    .gpword .L4140
    .gpword .L4140
    .gpword .L4140
    .gpword .L3F38
    .gpword .L3F58
jtbl_1B8:
    .gpword .L4318
    .gpword .L4360
    .gpword .L4398
    .gpword .L4668
    .gpword .L4668
    .gpword .L4668
    .gpword .L4418
    .gpword .L4580
    .gpword .L45C4
    .gpword .L45E4
    .gpword .L4604
jtbl_1E4:
    .gpword .L4450
    .gpword .L447C
    .gpword .L44A8
    .gpword .L44D4
    .gpword .L4560
    .gpword .L4500
    .gpword .L452C
ro_200:
    .word 0x3C888889  # 0.0166667f
ro_204:
    .word 0x3DCCCCCD  # 0.1f
jtbl_208:
    .gpword .L5DC8
    .gpword .L5DEC
    .gpword .L5E10
    .gpword .L5E10
    .gpword .L5E10
    .gpword .L5E10
    .gpword .L5E10
    .gpword .L5E10
jtbl_228:
    .gpword .L5E98
    .gpword .L5EAC
    .gpword .L5EC0
    .gpword .L5EF4
    .gpword .L5F28
    .gpword .L5F4C
    .gpword .L5F74
    .gpword .L5F98
    .gpword .L5FBC
    .gpword .L5FD4
    .gpword .L5FEC
    .gpword .L6004
    .gpword .L601C
    .gpword .L6040
    .gpword .L6094
    .gpword .L6064
    .gpword .L607C
jtbl_26C:
    .gpword .L63AC
    .gpword .L6434
    .gpword .L6524
    .gpword .L6554
    .gpword .L6584
    .gpword .L6594
    .gpword .L6594
    .gpword .L6594
    .gpword .L6594
    .gpword .L63E4
jtbl_294:
    .gpword .L645C
    .gpword .L64D0
    .gpword .L6594
    .gpword .L64D8
    .gpword .L64E4
    .gpword .L64F0
    .gpword .L6508
jtbl_2B0:
    .gpword .L6680
    .gpword .L6B78
    .gpword .L6B78
    .gpword .L6B78
    .gpword .L6B78
    .gpword .L6B78
    .gpword .L6B78
    .gpword .L6784
    .gpword .L6B78
    .gpword .L6B78
    .gpword .L6B78
    .gpword .L6B78
    .gpword .L6808
    .gpword .L6870
    .gpword .L6B78
    .gpword .L6B78
    .gpword .L67B8
    .gpword .L6B78
    .gpword .L68D8
    .gpword .L6B78
    .gpword .L6B78
    .gpword .L6908
    .gpword .L6988
    .gpword .L69C8
    .gpword .L6A08
    .gpword .L6B78
    .gpword .L6B78
    .gpword .L6B78
    .gpword .L6B78
    .gpword .L6B78
    .gpword .L6B78
    .gpword .L6A30
    .gpword .L6A68
    .gpword .L6A90
    .gpword .L6ADC
    .gpword .L6B24
jtbl_340:
    .gpword .L6BAC
    .gpword .L6EA8
    .gpword .L6EA8
    .gpword .L6EA8
    .gpword .L6EA8
    .gpword .L6BC0
    .gpword .L6BE4
    .gpword .L6C08
    .gpword .L6EA8
    .gpword .L6EA8
    .gpword .L6CCC
    .gpword .L6CE8
    .gpword .L6D04
    .gpword .L6D18
    .gpword .L6EA8
    .gpword .L6EA8
    .gpword .L6D3C
    .gpword .L6EA8
    .gpword .L6EA8
    .gpword .L6E1C
    .gpword .L6EA8
    .gpword .L6EA8
    .gpword .L6EA8
    .gpword .L6D4C
    .gpword .L6EA8
    .gpword .L6EA8
    .gpword .L6EA8
    .gpword .L6D90
    .gpword .L6DC0
    .gpword .L6DF0
    .gpword .L6E44
    .gpword .L6E6C
    .gpword .L6E8C
jtbl_3C4:
    .gpword .L778C
    .gpword .L7744
    .gpword .L78F4
    .gpword .L7594
    .gpword .L75FC
    .gpword .L7864
    .gpword .L7664
    .gpword .L78F4
    .gpword .L76AC
    .gpword .L78F4
    .gpword .L78F4
    .gpword .L78F4
    .gpword .L78F4
    .gpword .L78F4
    .gpword .L78F4
    .gpword .L78B4
ro_404:
    .word 0x43360A3D  # 182.04f
ro_408:
    .word 0x3F800347  # 1.0001f
ro_40C:
    .word 0x40491687  # 3.142f
ro_410:
    .word 0x489F10E0  # 325767f
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000

dll_data
data_0:
    .word 0x00000000
data_4:
    .word 0x00000000
    .word 0xFF000000
data_C:
    .word 0x42700000  # 60f
    .word 0x00000000
data_14:
    .word 0x00000000
data_18:
    .word 0x00000000
data_1C:
    .word 0x00000000
data_20:
    .word 0xFFFFFFFF
data_24:
    .word 0x00000000
data_28:
    .word 0x00000000
data_2C:
    .word 0x00000000
data_30:
    .word 0x00000000
data_34:
    .word 0x00008000
    .word 0x00004000
    .word 0x00000002
    .word 0x00000001
    .word 0x00000004
    .word 0x00000008
    .word 0xFFFFFFFF
data_50:
    .word 0x00050001
    .word 0x00050002
    .word 0x00050003
    .word 0x00060001
    .word 0x00060002
    .word 0x000A0001
    .word 0x000A0002
    .word 0x000A0003
    .word 0x00000008
    .word 0x00000009
    .word 0x00030002
    .word 0x00030003
    .word 0x000A0004
    .word 0x000A0005
    .word 0x000A0006
    .word 0x000F000B
    .word 0x000F000C
    .word 0x000F000D
    .word 0x000F000E
    .word 0x000F000F
    .word 0x000F0010
    .word 0x00130001
    .word 0x00130002
data_AC:
    .word 0x00000000
    .word 0x00000000
    .word 0x00000202
    .word 0x00000001
    .word 0x01010101
    .word 0x01000000
data_C4:
    .word 0x00000000
data_C8:
    .word 0x00000000
    .word 0x00000000

dll_bss
bss_0: .space 0x20
bss_20: .space 0x4
bss_24: .space 0x4
bss_28: .space 0x4
bss_2C: .space 0x4
bss_30: .space 0x2
bss_32: .space 0x1
bss_33: .space 0x5
bss_38: .space 0x50
bss_88: .space 0x1
bss_89: .space 0x1
bss_8A: .space 0x1
bss_8B: .space 0x1
bss_8C: .space 0x4
bss_90: .space 0x4
bss_94: .space 0x4
bss_98: .space 0x4
bss_9C: .space 0x4
bss_A0: .space 0x4
bss_A4: .space 0x4
bss_A8: .space 0x1
bss_A9: .space 0x2F
bss_D8: .space 0x1
bss_D9: .space 0x2F
bss_108: .space 0x1
bss_109: .space 0x2F
bss_138: .space 0x1
bss_139: .space 0x2F
bss_168: .space 0x1
bss_169: .space 0x2F
bss_198: .space 0x1
bss_199: .space 0x2F
bss_1C8: .space 0x1
bss_1C9: .space 0x2F
bss_1F8: .space 0x2
bss_1FA: .space 0x5E
bss_258: .space 0x2
bss_25A: .space 0x5E
bss_2B8: .space 0x60
bss_318: .space 0x60
bss_378: .space 0x1
bss_379: .space 0x2F
bss_3A8: .space 0x30
bss_3D8: .space 0x4
bss_3DC: .space 0xB4
bss_490: .space 0x1
bss_491: .space 0x2C
bss_4BD: .space 0x3
bss_4C0: .space 0x30
bss_4F0: .space 0xB4
bss_5A4: .space 0x4
bss_5A8: .space 0x4
bss_5AC: .space 0x4
bss_5B0: .space 0x8
bss_5B8: .space 0xC
bss_5C4: .space 0x4
bss_5C8: .space 0x4
bss_5CC: .space 0x4
bss_5D0: .space 0x4
bss_5D4: .space 0x4
bss_5D8: .space 0x4
bss_5DC: .space 0x4
bss_5E0: .space 0x4
bss_5E4: .space 0x4
bss_5E8: .space 0x8
bss_5F0: .space 0xA0
bss_690: .space 0x8
bss_698: .space 0x6
bss_69E: .space 0x5A
bss_6F8: .space 0x4
bss_6FC: .space 0x4
bss_700: .space 0x8
bss_708: .space 0x1680
bss_1D88: .space 0x8
