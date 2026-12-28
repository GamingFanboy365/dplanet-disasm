# DLL 702 (id 0x81ED): KT_Rex (objects: KT_Rex)
# text 0x3C00, rodata 0x80, data 0x100, bss 0x80
.include "dll.inc"

dll_header 9, 1, 1
dll_ctor   KT_Rex_ctor
dll_dtor   KT_Rex_dtor
dll_export KT_Rex_setup  # 0
dll_export KT_Rex_control  # 1
dll_export KT_Rex_update  # 2
dll_export KT_Rex_print  # 3
dll_export KT_Rex_free  # 4
dll_export KT_Rex_getModelFlags  # 5
dll_export KT_Rex_getStateSize  # 6
dll_export KT_Rex_getState  # 7
dll_export KT_Rex_emptyExport8  # 8
dll_header_end

dll_got
got_import gDLL_baddiecontrol, 0x10
got_import gDLL_objfsa, 0x14
got_import objHitsOn, 0x18
got_import stackAlloc, 0x1C
got_import gDLL_curves, 0x20
got_import dllLoad, 0x24
got_import hitAddExtraObject, 0x28
got_import objGetPlayer, 0x2C
got_import sqrtf, 0x30
got_import objBlinkEyes, 0x34
got_import objSetAttack, 0x38
got_import D_8008C958, 0x3C
got_import objSetNextColour, 0x40
got_import objDrawModel, 0x44
got_import objGetAttachPoint, 0x48
got_import objGetAttachMatrix, 0x4C
got_import memcpy, 0x50
got_import mathRnd, 0x54
got_import mtxfTransformPoint, 0x58
got_import objRemoveFromGroup, 0x5C
got_import func_8000B090, 0x60
got_import dllFree, 0x64
got_import bitTableGet, 0x68
got_import func_8000B29C, 0x6C
got_import stackPush, 0x70
got_import func_8000B2B8, 0x74
got_import stackPop, 0x78
got_import gDLL_amsfx, 0x7C
got_import camEnableShakeOffset, 0x80
got_import camSetShake, 0x84
got_import bitTableSet, 0x88
got_import gDLL_partfx, 0x8C
got_import objGetHit, 0x90
got_import D_80092A70, 0x94
got_import D_80092A74, 0x98
got_import gDLL_camcontrol, 0x9C
got_import objSendMessage, 0xA0
got_import objSetAnim, 0xA4
got_import D_8008C960, 0xA8
got_import objCalcAnimSpeed, 0xAC
got_import mtxfFromTransform, 0xB0
got_import gDLL_screenfade, 0xB4
got_import mainReturnToTitle, 0xB8
dll_gp_relocs
    .word KT_Rex_initStates
    .word KT_Rex_ctor
    .word KT_Rex_setup
    .word KT_Rex_control
    .word KT_Rex_print
    .word KT_Rex_free
    .word KT_Rex_getState
    .word KT_Rex_getPlayerSide
    .word KT_Rex_getSideBit
    .word KT_Rex_getProgress
    .word KT_Rex_getActiveTraps
    .word KT_Rex_pushState
    .word KT_Rex_popState
    .word KT_Rex_isInTrap
    .word KT_Rex_moveAlongSide
    .word KT_Rex_seqCallback
    .word KT_Rex_updateEffects
    .word KT_Rex_takeAnimEvent
    .word KT_Rex_checkHits
    .word KT_Rex_stateStand
    .word KT_Rex_stateWalk
    .word KT_Rex_stateCorner
    .word KT_Rex_stateTurnBack
    .word KT_Rex_stateRoar
    .word KT_Rex_stateEndRun
    .word KT_Rex_stateFall
    .word KT_Rex_stateLie
    .word KT_Rex_stateGetUp
    .word KT_Rex_logicDead
    .word KT_Rex_logicWalk
    .word KT_Rex_logicCorner
    .word KT_Rex_logicRoar
    .word KT_Rex_logicRun
    .word KT_Rex_logicEndRun
    .word KT_Rex_logicFall
    .word KT_Rex_logicLie
    .word KT_Rex_logicGetUp
    .word KT_Rex_logicCharge
    .word KT_Rex_logicTurnBack
dll_data_relocs
dll_got_end

dll_text

# called by ctor: tables of 9 movement and 12 logic states
glabel KT_Rex_initStates
/* 0000 */ lui    $gp, 0x0
/* 0004 */ ori    $gp, $gp, 0x0
/* 0008 */ nop
/* 000C */ lw     $v0, GOT_bss($gp)
/* 0010 */ lw     $v1, GOT_bss($gp)
/* 0014 */ addiu  $v0, $v0, %lo(bss_28)
/* 0018 */ addiu  $v1, $v1, %lo(bss_0)
/* 001C */ lw     $t6, GOT_text($gp)
/* 0020 */ lw     $t7, GOT_text($gp)
/* 0024 */ lw     $t8, GOT_text($gp)
/* 0028 */ addiu  $t6, $t6, %lo(KT_Rex_stateStand)
/* 002C */ sw     $t6, 0x0($v1)
/* 0030 */ lw     $t9, GOT_text($gp)
/* 0034 */ lw     $t0, GOT_text($gp)
/* 0038 */ lw     $t1, GOT_text($gp)
/* 003C */ lw     $t2, GOT_text($gp)
/* 0040 */ lw     $t3, GOT_text($gp)
/* 0044 */ lw     $t4, GOT_text($gp)
/* 0048 */ lw     $t5, GOT_text($gp)
/* 004C */ lw     $t6, GOT_text($gp)
/* 0050 */ addiu  $t7, $t7, %lo(KT_Rex_stateWalk)
/* 0054 */ addiu  $t8, $t8, %lo(KT_Rex_stateCorner)
/* 0058 */ addiu  $t9, $t9, %lo(KT_Rex_stateTurnBack)
/* 005C */ addiu  $t0, $t0, %lo(KT_Rex_stateRoar)
/* 0060 */ addiu  $t1, $t1, %lo(KT_Rex_stateEndRun)
/* 0064 */ addiu  $t2, $t2, %lo(KT_Rex_stateFall)
/* 0068 */ addiu  $t3, $t3, %lo(KT_Rex_stateLie)
/* 006C */ addiu  $t4, $t4, %lo(KT_Rex_stateGetUp)
/* 0070 */ addiu  $t5, $t5, %lo(KT_Rex_logicNone)
/* 0074 */ addiu  $t6, $t6, %lo(KT_Rex_logicDead)
/* 0078 */ sw     $t7, 0x4($v1)
/* 007C */ sw     $t8, 0x8($v1)
/* 0080 */ sw     $t9, 0xC($v1)
/* 0084 */ sw     $t0, 0x10($v1)
/* 0088 */ sw     $t1, 0x14($v1)
/* 008C */ sw     $t2, 0x18($v1)
/* 0090 */ sw     $t3, 0x1C($v1)
/* 0094 */ sw     $t4, 0x20($v1)
/* 0098 */ sw     $t5, 0x0($v0)
/* 009C */ sw     $t6, 0x4($v0)
/* 00A0 */ lw     $t7, GOT_text($gp)
/* 00A4 */ lw     $t8, GOT_text($gp)
/* 00A8 */ lw     $t9, GOT_text($gp)
/* 00AC */ lw     $t0, GOT_text($gp)
/* 00B0 */ lw     $t1, GOT_text($gp)
/* 00B4 */ lw     $t2, GOT_text($gp)
/* 00B8 */ lw     $t3, GOT_text($gp)
/* 00BC */ lw     $t4, GOT_text($gp)
/* 00C0 */ lw     $t5, GOT_text($gp)
/* 00C4 */ lw     $t6, GOT_text($gp)
/* 00C8 */ addiu  $t7, $t7, %lo(KT_Rex_logicWalk)
/* 00CC */ addiu  $t8, $t8, %lo(KT_Rex_logicCorner)
/* 00D0 */ addiu  $t9, $t9, %lo(KT_Rex_logicRoar)
/* 00D4 */ addiu  $t0, $t0, %lo(KT_Rex_logicRun)
/* 00D8 */ addiu  $t1, $t1, %lo(KT_Rex_logicEndRun)
/* 00DC */ addiu  $t2, $t2, %lo(KT_Rex_logicFall)
/* 00E0 */ addiu  $t3, $t3, %lo(KT_Rex_logicLie)
/* 00E4 */ addiu  $t4, $t4, %lo(KT_Rex_logicGetUp)
/* 00E8 */ addiu  $t5, $t5, %lo(KT_Rex_logicCharge)
/* 00EC */ addiu  $t6, $t6, %lo(KT_Rex_logicTurnBack)
/* 00F0 */ sw     $t7, 0x8($v0)
/* 00F4 */ sw     $t8, 0xC($v0)
/* 00F8 */ sw     $t9, 0x10($v0)
/* 00FC */ sw     $t0, 0x14($v0)
/* 0100 */ sw     $t1, 0x18($v0)
/* 0104 */ sw     $t2, 0x1C($v0)
/* 0108 */ sw     $t3, 0x20($v0)
/* 010C */ sw     $t4, 0x24($v0)
/* 0110 */ sw     $t5, 0x28($v0)
/* 0114 */ sw     $t6, 0x2C($v0)
/* 0118 */ jr     $ra
/* 011C */ nop

glabel KT_Rex_ctor
/* 0120 */ lui    $gp, 0x0
/* 0124 */ ori    $gp, $gp, 0x0
/* 0128 */ nop
/* 012C */ addiu  $sp, $sp, -0x20
/* 0130 */ sw     $ra, 0x1C($sp)
/* 0134 */ sw     $gp, 0x18($sp)
/* 0138 */ sw     $a0, 0x20($sp)
/* 013C */ lw     $t9, GOT_text($gp)
/* 0140 */ addiu  $t9, $t9, %lo(KT_Rex_initStates)
/* 0144 */ jalr   $t9
/* 0148 */ nop
/* 014C */ lw     $gp, 0x18($sp)
/* 0150 */ lw     $ra, 0x1C($sp)
/* 0154 */ addiu  $sp, $sp, 0x20
/* 0158 */ jr     $ra
/* 015C */ nop

glabel KT_Rex_dtor
/* 0160 */ sw     $a0, 0x0($sp)
/* 0164 */ jr     $ra
/* 0168 */ nop

# export 0
glabel KT_Rex_setup
/* 016C */ lui    $gp, 0x0
/* 0170 */ ori    $gp, $gp, 0x0
/* 0174 */ nop
/* 0178 */ addiu  $sp, $sp, -0x50
/* 017C */ sw     $s1, 0x28($sp)
/* 0180 */ or     $s1, $a0, $zero
/* 0184 */ sw     $ra, 0x4C($sp)
/* 0188 */ sw     $fp, 0x48($sp)
/* 018C */ sw     $gp, 0x44($sp)
/* 0190 */ sw     $s7, 0x40($sp)
/* 0194 */ sw     $s6, 0x3C($sp)
/* 0198 */ sw     $s5, 0x38($sp)
/* 019C */ sw     $s4, 0x34($sp)
/* 01A0 */ sw     $s3, 0x30($sp)
/* 01A4 */ sw     $s2, 0x2C($sp)
/* 01A8 */ sw     $s0, 0x24($sp)
/* 01AC */ lw     $s0, 0xB8($s1)
/* 01B0 */ beqz   $a2, .L1BC
/* 01B4 */ addiu  $v0, $zero, 0x10
/* 01B8 */ addiu  $v0, $zero, 0x11
.L1BC:
/* 01BC */ lw     $t8, GOT_gDLL_baddiecontrol($gp)
/* 01C0 */ lui    $at, 0x41A0
/* 01C4 */ mtc1   $at, $f4
/* 01C8 */ lw     $t8, 0x0($t8)
/* 01CC */ addiu  $t6, $zero, 0xC
/* 01D0 */ addiu  $t7, $zero, 0x100
/* 01D4 */ sw     $t7, 0x14($sp)
/* 01D8 */ sw     $t6, 0x10($sp)
/* 01DC */ sw     $v0, 0x18($sp)
/* 01E0 */ swc1   $f4, 0x1C($sp)
/* 01E4 */ lw     $t9, 0x0($t8)
/* 01E8 */ or     $a0, $s1, $zero
/* 01EC */ or     $a2, $s0, $zero
/* 01F0 */ lw     $t9, 0x58($t9)  # gDLL_baddiecontrol[21]
/* 01F4 */ addiu  $a3, $zero, 0x9
/* 01F8 */ jalr   $t9
/* 01FC */ nop
/* 0200 */ lw     $gp, 0x44($sp)
/* 0204 */ or     $a0, $s1, $zero
/* 0208 */ or     $a1, $s0, $zero
/* 020C */ lw     $t0, GOT_text($gp)
/* 0210 */ lw     $t1, GOT_gDLL_objfsa($gp)
/* 0214 */ or     $a2, $zero, $zero
/* 0218 */ addiu  $t0, $t0, %lo(KT_Rex_seqCallback)
/* 021C */ sw     $t0, 0xBC($s1)
/* 0220 */ lw     $t1, 0x0($t1)
/* 0224 */ lw     $t2, 0x0($t1)
/* 0228 */ lw     $t9, 0x14($t2)  # gDLL_objfsa[4]
/* 022C */ jalr   $t9
/* 0230 */ nop
/* 0234 */ lw     $gp, 0x44($sp)
/* 0238 */ addiu  $t3, $zero, 0x2
/* 023C */ sh     $t3, 0x268($s0)
/* 0240 */ sw     $zero, 0x2C8($s0)
/* 0244 */ sb     $zero, 0x25B($s0)
/* 0248 */ sb     $zero, 0x33D($s0)
/* 024C */ lbu    $t4, 0xAF($s1)
/* 0250 */ or     $a0, $s1, $zero
/* 0254 */ ori    $t5, $t4, 0x88
/* 0258 */ sb     $t5, 0xAF($s1)
/* 025C */ lw     $t9, GOT_objHitsOn($gp)
/* 0260 */ jalr   $t9
/* 0264 */ nop
/* 0268 */ lw     $v0, 0x64($s1)
/* 026C */ lw     $gp, 0x44($sp)
/* 0270 */ beqz   $v0, .L284
/* 0274 */ nop
/* 0278 */ lw     $t6, 0x30($v0)
/* 027C */ ori    $t7, $t6, 0x810
/* 0280 */ sw     $t7, 0x30($v0)
.L284:
/* 0284 */ lw     $t9, GOT_stackAlloc($gp)
/* 0288 */ lw     $s6, 0x3F4($s0)
/* 028C */ addiu  $a0, $zero, 0x4
/* 0290 */ jalr   $t9
/* 0294 */ addiu  $a1, $zero, 0x4
/* 0298 */ lw     $gp, 0x44($sp)
/* 029C */ sw     $v0, 0x0($s6)
/* 02A0 */ or     $s1, $zero, $zero
/* 02A4 */ lw     $s2, GOT_data($gp)
/* 02A8 */ lw     $fp, GOT_data($gp)
/* 02AC */ lw     $s7, GOT_data($gp)
/* 02B0 */ lw     $s3, GOT_gDLL_curves($gp)
/* 02B4 */ addiu  $s2, $s2, %lo(data_A4)
/* 02B8 */ addiu  $fp, $fp, %lo(data_B4)
/* 02BC */ addiu  $s7, $s7, %lo(data_94)
.L2C0:
/* 02C0 */ lw     $t8, 0x0($s3)
/* 02C4 */ lw     $a0, 0x0($s2)
/* 02C8 */ lw     $t0, 0x0($t8)
/* 02CC */ lw     $t9, 0x1C($t0)  # gDLL_curves[6]
/* 02D0 */ jalr   $t9
/* 02D4 */ nop
/* 02D8 */ beqz   $v0, .L3B4
/* 02DC */ lw     $gp, 0x44($sp)
/* 02E0 */ lwc1   $f6, 0x8($v0)
/* 02E4 */ addu   $s0, $s6, $s1
/* 02E8 */ lw     $t2, GOT_data($gp)
/* 02EC */ swc1   $f6, 0x10($s0)
/* 02F0 */ lwc1   $f8, 0xC($v0)
/* 02F4 */ lw     $t3, GOT_data($gp)
/* 02F8 */ addu   $t1, $s7, $s1
/* 02FC */ swc1   $f8, 0x20($s0)
/* 0300 */ lwc1   $f10, 0x10($v0)
/* 0304 */ addiu  $t2, $t2, %lo(data_C4)
/* 0308 */ addiu  $t3, $t3, %lo(data_B4)
/* 030C */ swc1   $f10, 0x30($s0)
/* 0310 */ lw     $t4, 0x0($s3)
/* 0314 */ lw     $a0, 0x0($t1)
/* 0318 */ addu   $s5, $s1, $t3
/* 031C */ lw     $t5, 0x0($t4)
/* 0320 */ addu   $s4, $s1, $t2
/* 0324 */ lw     $t9, 0x1C($t5)  # gDLL_curves[6]
/* 0328 */ jalr   $t9
/* 032C */ nop
/* 0330 */ lwc1   $f16, 0x8($v0)
/* 0334 */ lw     $gp, 0x44($sp)
/* 0338 */ swc1   $f16, 0x40($s0)
/* 033C */ lwc1   $f18, 0xC($v0)
/* 0340 */ swc1   $f18, 0x50($s0)
/* 0344 */ lwc1   $f4, 0x10($v0)
/* 0348 */ swc1   $f4, 0x60($s0)
/* 034C */ lw     $t6, 0x0($s3)
/* 0350 */ lw     $a0, 0x0($s4)
/* 0354 */ lw     $t7, 0x0($t6)
/* 0358 */ lw     $t9, 0x1C($t7)  # gDLL_curves[6]
/* 035C */ jalr   $t9
/* 0360 */ nop
/* 0364 */ lwc1   $f6, 0x8($v0)
/* 0368 */ lw     $gp, 0x44($sp)
/* 036C */ swc1   $f6, 0x70($s0)
/* 0370 */ lwc1   $f8, 0xC($v0)
/* 0374 */ swc1   $f8, 0x80($s0)
/* 0378 */ lwc1   $f10, 0x10($v0)
/* 037C */ swc1   $f10, 0x90($s0)
/* 0380 */ lw     $t8, 0x0($s3)
/* 0384 */ lw     $a0, 0x0($s5)
/* 0388 */ lw     $t0, 0x0($t8)
/* 038C */ lw     $t9, 0x1C($t0)  # gDLL_curves[6]
/* 0390 */ jalr   $t9
/* 0394 */ nop
/* 0398 */ lwc1   $f16, 0x8($v0)
/* 039C */ lw     $gp, 0x44($sp)
/* 03A0 */ swc1   $f16, 0xA0($s0)
/* 03A4 */ lwc1   $f18, 0xC($v0)
/* 03A8 */ swc1   $f18, 0xB0($s0)
/* 03AC */ lwc1   $f4, 0x10($v0)
/* 03B0 */ swc1   $f4, 0xC0($s0)
.L3B4:
/* 03B4 */ addiu  $s2, $s2, 0x4
/* 03B8 */ bne    $s2, $fp, .L2C0
/* 03BC */ addiu  $s1, $s1, 0x4
/* 03C0 */ addiu  $t1, $s6, 0x10
/* 03C4 */ addiu  $t2, $s6, 0x20
/* 03C8 */ addiu  $t3, $s6, 0x30
/* 03CC */ addiu  $t4, $s6, 0x40
/* 03D0 */ addiu  $t5, $s6, 0x50
/* 03D4 */ addiu  $t6, $s6, 0x60
/* 03D8 */ addiu  $t7, $zero, 0x4
/* 03DC */ sw     $t1, 0xD0($s6)
/* 03E0 */ sw     $t2, 0xD4($s6)
/* 03E4 */ sw     $t3, 0xD8($s6)
/* 03E8 */ sw     $t4, 0xDC($s6)
/* 03EC */ sw     $t5, 0xE0($s6)
/* 03F0 */ sw     $t6, 0xE4($s6)
/* 03F4 */ sb     $t7, 0x102($s6)
/* 03F8 */ lw     $t9, GOT_dllLoad($gp)
/* 03FC */ addiu  $a0, $zero, 0x1002
/* 0400 */ addiu  $a1, $zero, 0x1
/* 0404 */ jalr   $t9
/* 0408 */ nop
/* 040C */ lw     $gp, 0x44($sp)
/* 0410 */ lw     $s0, 0x24($sp)
/* 0414 */ lw     $s1, 0x28($sp)
/* 0418 */ lw     $at, GOT_data($gp)
/* 041C */ lw     $s2, 0x2C($sp)
/* 0420 */ lw     $s3, 0x30($sp)
/* 0424 */ sw     $v0, %lo(data_E4)($at)
/* 0428 */ lw     $ra, 0x4C($sp)
/* 042C */ lw     $s4, 0x34($sp)
/* 0430 */ lw     $s5, 0x38($sp)
/* 0434 */ lw     $s6, 0x3C($sp)
/* 0438 */ lw     $s7, 0x40($sp)
/* 043C */ lw     $fp, 0x48($sp)
/* 0440 */ jr     $ra
/* 0444 */ addiu  $sp, $sp, 0x50

# export 1
glabel KT_Rex_control
/* 0448 */ lui    $gp, 0x0
/* 044C */ ori    $gp, $gp, 0x0
/* 0450 */ nop
/* 0454 */ addiu  $sp, $sp, -0x48
/* 0458 */ sw     $s0, 0x24($sp)
/* 045C */ or     $s0, $a0, $zero
/* 0460 */ sw     $ra, 0x34($sp)
/* 0464 */ sw     $gp, 0x30($sp)
/* 0468 */ sw     $s2, 0x2C($sp)
/* 046C */ sw     $s1, 0x28($sp)
/* 0470 */ lw     $t6, 0xDC($s0)
/* 0474 */ bnel   $t6, $zero, .L718
/* 0478 */ lw     $ra, 0x34($sp)
/* 047C */ lw     $v0, GOT_bss($gp)
/* 0480 */ lw     $s1, 0xB8($s0)
/* 0484 */ lw     $s2, GOT_bss($gp)
/* 0488 */ addiu  $v0, $v0, %lo(bss_58)
/* 048C */ sw     $s1, 0x0($v0)
/* 0490 */ lw     $t8, 0x3F4($s1)
/* 0494 */ addiu  $s2, $s2, %lo(bss_5C)
/* 0498 */ or     $a0, $s0, $zero
/* 049C */ sw     $t8, 0x0($s2)
/* 04A0 */ lw     $t9, GOT_hitAddExtraObject($gp)
/* 04A4 */ jalr   $t9
/* 04A8 */ nop
/* 04AC */ lw     $gp, 0x30($sp)
/* 04B0 */ lw     $t9, GOT_objGetPlayer($gp)
/* 04B4 */ jalr   $t9
/* 04B8 */ nop
/* 04BC */ lw     $gp, 0x30($sp)
/* 04C0 */ beqz   $v0, .L530
/* 04C4 */ sw     $v0, 0x2C8($s1)
/* 04C8 */ lwc1   $f4, 0x18($v0)
/* 04CC */ lwc1   $f6, 0x18($s0)
/* 04D0 */ lw     $t9, GOT_sqrtf($gp)
/* 04D4 */ sub.s  $f8, $f4, $f6
/* 04D8 */ swc1   $f8, 0x38($sp)
/* 04DC */ lw     $t0, 0x2C8($s1)
/* 04E0 */ lwc1   $f16, 0x1C($s0)
/* 04E4 */ lwc1   $f10, 0x1C($t0)
/* 04E8 */ sub.s  $f18, $f10, $f16
/* 04EC */ lwc1   $f10, 0x38($sp)
/* 04F0 */ swc1   $f18, 0x3C($sp)
/* 04F4 */ lw     $t1, 0x2C8($s1)
/* 04F8 */ lwc1   $f6, 0x20($s0)
/* 04FC */ mul.s  $f16, $f10, $f10
/* 0500 */ lwc1   $f4, 0x20($t1)
/* 0504 */ lwc1   $f18, 0x3C($sp)
/* 0508 */ sub.s  $f8, $f4, $f6
/* 050C */ mul.s  $f4, $f18, $f18
/* 0510 */ swc1   $f8, 0x40($sp)
/* 0514 */ lwc1   $f8, 0x40($sp)
/* 0518 */ mul.s  $f10, $f8, $f8
/* 051C */ add.s  $f6, $f16, $f4
/* 0520 */ jalr   $t9
/* 0524 */ add.s  $f12, $f10, $f6
/* 0528 */ lw     $gp, 0x30($sp)
/* 052C */ swc1   $f0, 0x2B8($s1)
.L530:
/* 0530 */ lw     $a1, GOT_bss($gp)
/* 0534 */ lw     $t9, GOT_objBlinkEyes($gp)
/* 0538 */ or     $a0, $s0, $zero
/* 053C */ lw     $a1, %lo(bss_58)($a1)
/* 0540 */ jalr   $t9
/* 0544 */ addiu  $a1, $a1, 0x3BC
/* 0548 */ lw     $gp, 0x30($sp)
/* 054C */ lw     $t9, GOT_text($gp)
/* 0550 */ addiu  $t9, $t9, %lo(KT_Rex_getPlayerSide)
/* 0554 */ jalr   $t9
/* 0558 */ nop
/* 055C */ lw     $gp, 0x30($sp)
/* 0560 */ lw     $t2, 0x0($s2)
/* 0564 */ lw     $t9, GOT_text($gp)
/* 0568 */ sb     $v0, 0xFF($t2)
/* 056C */ lw     $a1, 0x0($s2)
/* 0570 */ addiu  $t9, $t9, %lo(KT_Rex_getProgress)
/* 0574 */ jalr   $t9
/* 0578 */ lw     $a0, 0x2C8($s1)
/* 057C */ lw     $gp, 0x30($sp)
/* 0580 */ lw     $t3, 0x0($s2)
/* 0584 */ lw     $t9, GOT_text($gp)
/* 0588 */ swc1   $f0, 0xF4($t3)
/* 058C */ lw     $t4, 0x0($s2)
/* 0590 */ addiu  $t9, $t9, %lo(KT_Rex_getSideBit)
/* 0594 */ jalr   $t9
/* 0598 */ lhu    $a0, 0xFA($t4)
/* 059C */ lw     $gp, 0x30($sp)
/* 05A0 */ lw     $t5, 0x0($s2)
/* 05A4 */ lw     $t9, GOT_text($gp)
/* 05A8 */ sb     $v0, 0xFE($t5)
/* 05AC */ lw     $t6, 0x0($s2)
/* 05B0 */ addiu  $t9, $t9, %lo(KT_Rex_getActiveTraps)
/* 05B4 */ jalr   $t9
/* 05B8 */ lbu    $a0, 0xFE($t6)
/* 05BC */ lw     $gp, 0x30($sp)
/* 05C0 */ lw     $t7, 0x0($s2)
/* 05C4 */ addiu  $t9, $zero, 0x2
/* 05C8 */ lw     $v1, GOT_bss($gp)
/* 05CC */ sb     $v0, 0x100($t7)
/* 05D0 */ lw     $t1, GOT_gDLL_baddiecontrol($gp)
/* 05D4 */ lw     $v1, %lo(bss_58)($v1)
/* 05D8 */ addiu  $t0, $zero, 0x2
/* 05DC */ lw     $t1, 0x0($t1)
/* 05E0 */ lh     $a3, 0x39E($v1)
/* 05E4 */ addiu  $t8, $v1, 0x3B4
/* 05E8 */ sw     $t8, 0x10($sp)
/* 05EC */ sw     $zero, 0x1C($sp)
/* 05F0 */ sw     $t0, 0x18($sp)
/* 05F4 */ sw     $t9, 0x14($sp)
/* 05F8 */ lw     $t2, 0x0($t1)
/* 05FC */ or     $a0, $s0, $zero
/* 0600 */ or     $a1, $s1, $zero
/* 0604 */ lw     $t9, 0x54($t2)  # gDLL_baddiecontrol[20]
/* 0608 */ addiu  $a2, $v1, 0x34C
/* 060C */ jalr   $t9
/* 0610 */ nop
/* 0614 */ lw     $t3, 0x0($s2)
/* 0618 */ lw     $gp, 0x30($sp)
/* 061C */ addiu  $t6, $zero, 0x2
/* 0620 */ lhu    $t4, 0xFA($t3)
/* 0624 */ andi   $t5, $t4, 0x10
/* 0628 */ beql   $t5, $zero, .L63C
/* 062C */ sb     $zero, 0x348($s1)
/* 0630 */ b      .L63C
/* 0634 */ sb     $t6, 0x348($s1)
/* 0638 */ sb     $zero, 0x348($s1)
.L63C:
/* 063C */ lw     $t9, GOT_text($gp)
/* 0640 */ or     $a0, $s0, $zero
/* 0644 */ or     $a1, $s1, $zero
/* 0648 */ addiu  $t9, $t9, %lo(KT_Rex_checkHits)
/* 064C */ jalr   $t9
/* 0650 */ nop
/* 0654 */ lw     $gp, 0x30($sp)
/* 0658 */ or     $a0, $s0, $zero
/* 065C */ lw     $t9, GOT_text($gp)
/* 0660 */ addiu  $t9, $t9, %lo(KT_Rex_updateEffects)
/* 0664 */ jalr   $t9
/* 0668 */ nop
/* 066C */ lw     $gp, 0x30($sp)
/* 0670 */ or     $a0, $s0, $zero
/* 0674 */ or     $a1, $s1, $zero
/* 0678 */ lw     $t7, GOT_gDLL_baddiecontrol($gp)
/* 067C */ addiu  $a2, $zero, 0x0
/* 0680 */ or     $a3, $zero, $zero
/* 0684 */ lw     $t7, 0x0($t7)
/* 0688 */ lw     $t8, 0x0($t7)
/* 068C */ lw     $t9, 0x2C($t8)  # gDLL_baddiecontrol[10]
/* 0690 */ jalr   $t9
/* 0694 */ nop
/* 0698 */ lw     $gp, 0x30($sp)
/* 069C */ or     $a0, $s0, $zero
/* 06A0 */ addiu  $a1, $zero, 0x17
/* 06A4 */ lw     $t9, GOT_objSetAttack($gp)
/* 06A8 */ addiu  $a2, $zero, 0x1
/* 06AC */ addiu  $a3, $zero, -0x1
/* 06B0 */ jalr   $t9
/* 06B4 */ nop
/* 06B8 */ lw     $gp, 0x30($sp)
/* 06BC */ or     $a0, $s0, $zero
/* 06C0 */ or     $a1, $s1, $zero
/* 06C4 */ lw     $t2, GOT_gDLL_objfsa($gp)
/* 06C8 */ lw     $t0, GOT_bss($gp)
/* 06CC */ lw     $t1, GOT_bss($gp)
/* 06D0 */ lw     $t2, 0x0($t2)
/* 06D4 */ lw     $at, GOT_D_8008C958($gp)
/* 06D8 */ addiu  $t0, $t0, %lo(bss_0)
/* 06DC */ addiu  $t1, $t1, %lo(bss_28)
/* 06E0 */ sw     $t1, 0x14($sp)
/* 06E4 */ sw     $t0, 0x10($sp)
/* 06E8 */ lw     $t3, 0x0($t2)
/* 06EC */ lwc1   $f0, 0x0($at)
/* 06F0 */ lw     $t9, 0x8($t3)  # gDLL_objfsa[1]
/* 06F4 */ mfc1   $a2, $f0
/* 06F8 */ mfc1   $a3, $f0
/* 06FC */ jalr   $t9
/* 0700 */ nop
/* 0704 */ lw     $t4, 0x0($s2)
/* 0708 */ lw     $gp, 0x30($sp)
/* 070C */ lwc1   $f18, 0xEC($t4)
/* 0710 */ swc1   $f18, 0x10($s0)
/* 0714 */ lw     $ra, 0x34($sp)
.L718:
/* 0718 */ lw     $s0, 0x24($sp)
/* 071C */ lw     $s1, 0x28($sp)
/* 0720 */ lw     $s2, 0x2C($sp)
/* 0724 */ jr     $ra
/* 0728 */ addiu  $sp, $sp, 0x48

# export 2
glabel KT_Rex_update
/* 072C */ sw     $a0, 0x0($sp)
/* 0730 */ jr     $ra
/* 0734 */ nop

# export 3
glabel KT_Rex_print
/* 0738 */ lui    $gp, 0x0
/* 073C */ ori    $gp, $gp, 0x0
/* 0740 */ nop
/* 0744 */ addiu  $sp, $sp, -0x88
/* 0748 */ lw     $v0, GOT_bss($gp)
/* 074C */ sw     $s2, 0x2C($sp)
/* 0750 */ sw     $s1, 0x28($sp)
/* 0754 */ sw     $s0, 0x24($sp)
/* 0758 */ or     $s0, $a1, $zero
/* 075C */ or     $s1, $a0, $zero
/* 0760 */ or     $s2, $a2, $zero
/* 0764 */ sw     $ra, 0x34($sp)
/* 0768 */ sw     $gp, 0x30($sp)
/* 076C */ sw     $a3, 0x94($sp)
/* 0770 */ addiu  $v0, $v0, %lo(bss_58)
/* 0774 */ lb     $t7, 0x9F($sp)
/* 0778 */ lw     $t6, 0xB8($s1)
/* 077C */ beqz   $t7, .LA60
/* 0780 */ sw     $t6, 0x0($v0)
/* 0784 */ lw     $t8, 0xDC($s1)
/* 0788 */ bnel   $t8, $zero, .LA64
/* 078C */ lw     $ra, 0x34($sp)
/* 0790 */ lwc1   $f0, 0x3E8($t6)
/* 0794 */ mtc1   $zero, $f4
/* 0798 */ nop
/* 079C */ c.eq.s $f4, $f0
/* 07A0 */ nop
/* 07A4 */ bc1t   .L84C
/* 07A8 */ nop
/* 07AC */ cfc1   $t0, $31
/* 07B0 */ addiu  $a3, $zero, 0x1
/* 07B4 */ ctc1   $a3, $31
/* 07B8 */ addiu  $a0, $zero, 0xC8
/* 07BC */ or     $a1, $zero, $zero
/* 07C0 */ cvt.w.s $f6, $f0
/* 07C4 */ or     $a2, $zero, $zero
/* 07C8 */ lui    $at, 0x4F00
/* 07CC */ cfc1   $a3, $31
/* 07D0 */ nop
/* 07D4 */ andi   $a3, $a3, 0x78
/* 07D8 */ beql   $a3, $zero, .L828
/* 07DC */ mfc1   $a3, $f6
/* 07E0 */ mtc1   $at, $f6
/* 07E4 */ addiu  $a3, $zero, 0x1
/* 07E8 */ sub.s  $f6, $f0, $f6
/* 07EC */ ctc1   $a3, $31
/* 07F0 */ nop
/* 07F4 */ cvt.w.s $f6, $f6
/* 07F8 */ cfc1   $a3, $31
/* 07FC */ nop
/* 0800 */ andi   $a3, $a3, 0x78
/* 0804 */ bnez   $a3, .L81C
/* 0808 */ nop
/* 080C */ mfc1   $a3, $f6
/* 0810 */ lui    $at, 0x8000
/* 0814 */ b      .L834
/* 0818 */ or     $a3, $a3, $at
.L81C:
/* 081C */ b      .L834
/* 0820 */ addiu  $a3, $zero, -0x1
/* 0824 */ mfc1   $a3, $f6
.L828:
/* 0828 */ nop
/* 082C */ bltz   $a3, .L81C
/* 0830 */ nop
.L834:
/* 0834 */ lw     $t9, GOT_objSetNextColour($gp)
/* 0838 */ ctc1   $t0, $31
/* 083C */ andi   $t1, $a3, 0xFF
/* 0840 */ jalr   $t9
/* 0844 */ or     $a3, $t1, $zero
/* 0848 */ lw     $gp, 0x30($sp)
.L84C:
/* 084C */ lw     $t9, GOT_objDrawModel($gp)
/* 0850 */ lui    $at, 0x3F80
/* 0854 */ mtc1   $at, $f8
/* 0858 */ lw     $t2, 0x98($sp)
/* 085C */ or     $a0, $s1, $zero
/* 0860 */ or     $a1, $s0, $zero
/* 0864 */ or     $a2, $s2, $zero
/* 0868 */ lw     $a3, 0x94($sp)
/* 086C */ sw     $t2, 0x10($sp)
/* 0870 */ jalr   $t9
/* 0874 */ swc1   $f8, 0x14($sp)
/* 0878 */ lw     $gp, 0x30($sp)
/* 087C */ or     $a0, $s1, $zero
/* 0880 */ addiu  $a1, $zero, 0x1
/* 0884 */ lw     $s2, GOT_bss($gp)
/* 0888 */ lw     $t9, GOT_objGetAttachPoint($gp)
/* 088C */ sw     $zero, 0x14($sp)
/* 0890 */ addiu  $s2, $s2, %lo(bss_5C)
/* 0894 */ lw     $s0, 0x0($s2)
/* 0898 */ addiu  $t3, $s0, 0x138
/* 089C */ sw     $t3, 0x10($sp)
/* 08A0 */ addiu  $a2, $s0, 0x130
/* 08A4 */ jalr   $t9
/* 08A8 */ addiu  $a3, $s0, 0x134
/* 08AC */ lw     $gp, 0x30($sp)
/* 08B0 */ lw     $s0, 0x0($s2)
/* 08B4 */ or     $a0, $s1, $zero
/* 08B8 */ lw     $t9, GOT_objGetAttachPoint($gp)
/* 08BC */ addiu  $t4, $s0, 0x150
/* 08C0 */ sw     $t4, 0x10($sp)
/* 08C4 */ addiu  $a1, $zero, 0x2
/* 08C8 */ sw     $zero, 0x14($sp)
/* 08CC */ addiu  $a2, $s0, 0x148
/* 08D0 */ jalr   $t9
/* 08D4 */ addiu  $a3, $s0, 0x14C
/* 08D8 */ lw     $gp, 0x30($sp)
/* 08DC */ lw     $s0, 0x0($s2)
/* 08E0 */ or     $a0, $s1, $zero
/* 08E4 */ lw     $t9, GOT_objGetAttachPoint($gp)
/* 08E8 */ addiu  $t5, $s0, 0x168
/* 08EC */ sw     $t5, 0x10($sp)
/* 08F0 */ addiu  $a1, $zero, 0x3
/* 08F4 */ sw     $zero, 0x14($sp)
/* 08F8 */ addiu  $a2, $s0, 0x160
/* 08FC */ jalr   $t9
/* 0900 */ addiu  $a3, $s0, 0x164
/* 0904 */ lw     $gp, 0x30($sp)
/* 0908 */ lw     $s0, 0x0($s2)
/* 090C */ or     $a0, $s1, $zero
/* 0910 */ lw     $t9, GOT_objGetAttachPoint($gp)
/* 0914 */ addiu  $t6, $s0, 0x120
/* 0918 */ sw     $t6, 0x10($sp)
/* 091C */ or     $a1, $zero, $zero
/* 0920 */ sw     $zero, 0x14($sp)
/* 0924 */ addiu  $a2, $s0, 0x118
/* 0928 */ jalr   $t9
/* 092C */ addiu  $a3, $s0, 0x11C
/* 0930 */ lw     $gp, 0x30($sp)
/* 0934 */ or     $a0, $s1, $zero
/* 0938 */ addiu  $a1, $zero, 0x4
/* 093C */ lw     $t9, GOT_objGetAttachMatrix($gp)
/* 0940 */ jalr   $t9
/* 0944 */ nop
/* 0948 */ lw     $gp, 0x30($sp)
/* 094C */ addiu  $s1, $sp, 0x48
/* 0950 */ or     $a0, $s1, $zero
/* 0954 */ lw     $t9, GOT_memcpy($gp)
/* 0958 */ or     $a1, $v0, $zero
/* 095C */ addiu  $a2, $zero, 0x40
/* 0960 */ jalr   $t9
/* 0964 */ nop
/* 0968 */ lw     $gp, 0x30($sp)
/* 096C */ mtc1   $zero, $f0
/* 0970 */ addiu  $a0, $zero, -0x32
/* 0974 */ lw     $t9, GOT_mathRnd($gp)
/* 0978 */ addiu  $a1, $zero, 0x32
/* 097C */ swc1   $f0, 0x7C($sp)
/* 0980 */ swc1   $f0, 0x78($sp)
/* 0984 */ jalr   $t9
/* 0988 */ swc1   $f0, 0x80($sp)
/* 098C */ lw     $gp, 0x30($sp)
/* 0990 */ mtc1   $v0, $f10
/* 0994 */ lw     $t7, 0x0($s2)
/* 0998 */ lw     $at, GOT_ro($gp)
/* 099C */ cvt.s.w $f16, $f10
/* 09A0 */ addiu  $a0, $zero, 0x3C
/* 09A4 */ lwc1   $f18, %lo(ro_2C)($at)
/* 09A8 */ addiu  $a1, $zero, 0x78
/* 09AC */ mul.s  $f4, $f16, $f18
/* 09B0 */ swc1   $f4, 0x16C($t7)
/* 09B4 */ lw     $t9, GOT_mathRnd($gp)
/* 09B8 */ jalr   $t9
/* 09BC */ nop
/* 09C0 */ lw     $gp, 0x30($sp)
/* 09C4 */ mtc1   $v0, $f6
/* 09C8 */ lw     $t8, 0x0($s2)
/* 09CC */ lw     $at, GOT_ro($gp)
/* 09D0 */ cvt.s.w $f8, $f6
/* 09D4 */ addiu  $a0, $zero, 0x64
/* 09D8 */ lwc1   $f10, %lo(ro_30)($at)
/* 09DC */ addiu  $a1, $zero, 0x96
/* 09E0 */ mul.s  $f16, $f8, $f10
/* 09E4 */ swc1   $f16, 0x170($t8)
/* 09E8 */ lw     $t9, GOT_mathRnd($gp)
/* 09EC */ jalr   $t9
/* 09F0 */ nop
/* 09F4 */ mtc1   $v0, $f18
/* 09F8 */ lui    $at, 0xBE80
/* 09FC */ mtc1   $at, $f6
/* 0A00 */ cvt.s.w $f4, $f18
/* 0A04 */ lw     $t9, 0x0($s2)
/* 0A08 */ lw     $gp, 0x30($sp)
/* 0A0C */ or     $a0, $s1, $zero
/* 0A10 */ mul.s  $f8, $f4, $f6
/* 0A14 */ swc1   $f8, 0x174($t9)
/* 0A18 */ lw     $s0, 0x0($s2)
/* 0A1C */ lw     $t9, GOT_mtxfTransformPoint($gp)
/* 0A20 */ lw     $a1, 0x16C($s0)
/* 0A24 */ lw     $a2, 0x170($s0)
/* 0A28 */ lw     $a3, 0x174($s0)
/* 0A2C */ addiu  $t0, $s0, 0x16C
/* 0A30 */ addiu  $t1, $s0, 0x170
/* 0A34 */ addiu  $t2, $s0, 0x174
/* 0A38 */ sw     $t2, 0x18($sp)
/* 0A3C */ sw     $t1, 0x14($sp)
/* 0A40 */ jalr   $t9
/* 0A44 */ sw     $t0, 0x10($sp)
/* 0A48 */ lw     $s0, 0x0($s2)
/* 0A4C */ lui    $at, 0x10
/* 0A50 */ lw     $gp, 0x30($sp)
/* 0A54 */ lw     $t3, 0x104($s0)
/* 0A58 */ or     $t4, $t3, $at
/* 0A5C */ sw     $t4, 0x104($s0)
.LA60:
/* 0A60 */ lw     $ra, 0x34($sp)
.LA64:
/* 0A64 */ lw     $s0, 0x24($sp)
/* 0A68 */ lw     $s1, 0x28($sp)
/* 0A6C */ lw     $s2, 0x2C($sp)
/* 0A70 */ jr     $ra
/* 0A74 */ addiu  $sp, $sp, 0x88

# export 4
glabel KT_Rex_free
/* 0A78 */ lui    $gp, 0x0
/* 0A7C */ ori    $gp, $gp, 0x0
/* 0A80 */ nop
/* 0A84 */ lw     $v0, GOT_bss($gp)
/* 0A88 */ addiu  $sp, $sp, -0x20
/* 0A8C */ sw     $ra, 0x1C($sp)
/* 0A90 */ sw     $gp, 0x18($sp)
/* 0A94 */ sw     $a1, 0x24($sp)
/* 0A98 */ addiu  $v0, $v0, %lo(bss_58)
/* 0A9C */ lw     $t6, 0xB8($a0)
/* 0AA0 */ lw     $at, GOT_bss($gp)
/* 0AA4 */ addiu  $a1, $zero, 0x4
/* 0AA8 */ sw     $t6, 0x0($v0)
/* 0AAC */ lw     $t9, GOT_objRemoveFromGroup($gp)
/* 0AB0 */ lw     $t8, 0x3F4($t6)
/* 0AB4 */ sw     $a0, 0x20($sp)
/* 0AB8 */ jalr   $t9
/* 0ABC */ sw     $t8, %lo(bss_5C)($at)
/* 0AC0 */ lw     $gp, 0x18($sp)
/* 0AC4 */ lw     $a0, 0x20($sp)
/* 0AC8 */ or     $a2, $zero, $zero
/* 0ACC */ lw     $t9, GOT_gDLL_baddiecontrol($gp)
/* 0AD0 */ lw     $a1, GOT_bss($gp)
/* 0AD4 */ lw     $t9, 0x0($t9)
/* 0AD8 */ lw     $a1, %lo(bss_58)($a1)
/* 0ADC */ lw     $t0, 0x0($t9)
/* 0AE0 */ lw     $t9, 0x40($t0)  # gDLL_baddiecontrol[15]
/* 0AE4 */ jalr   $t9
/* 0AE8 */ nop
/* 0AEC */ lw     $gp, 0x18($sp)
/* 0AF0 */ lw     $t1, GOT_bss($gp)
/* 0AF4 */ lw     $t9, GOT_func_8000B090($gp)
/* 0AF8 */ lw     $t1, %lo(bss_5C)($t1)
/* 0AFC */ jalr   $t9
/* 0B00 */ lw     $a0, 0x0($t1)
/* 0B04 */ lw     $gp, 0x18($sp)
/* 0B08 */ lw     $a0, GOT_data($gp)
/* 0B0C */ lw     $a0, %lo(data_E4)($a0)
/* 0B10 */ beqz   $a0, .LB28
/* 0B14 */ nop
/* 0B18 */ lw     $t9, GOT_dllFree($gp)
/* 0B1C */ jalr   $t9
/* 0B20 */ nop
/* 0B24 */ lw     $gp, 0x18($sp)
.LB28:
/* 0B28 */ lw     $at, GOT_data($gp)
/* 0B2C */ lw     $ra, 0x1C($sp)
/* 0B30 */ sw     $zero, %lo(data_E4)($at)
/* 0B34 */ jr     $ra
/* 0B38 */ addiu  $sp, $sp, 0x20

# export 5
glabel KT_Rex_getModelFlags
/* 0B3C */ sw     $a0, 0x0($sp)
/* 0B40 */ addiu  $v0, $zero, 0x49
/* 0B44 */ jr     $ra
/* 0B48 */ nop

# export 6
glabel KT_Rex_getStateSize
/* 0B4C */ sw     $a0, 0x0($sp)
/* 0B50 */ sw     $a1, 0x4($sp)
/* 0B54 */ addiu  $v0, $zero, 0x574
/* 0B58 */ jr     $ra
/* 0B5C */ nop

# export 7; movement state (0x26C)
# export 7
glabel KT_Rex_getState
/* 0B60 */ lui    $gp, 0x0
/* 0B64 */ ori    $gp, $gp, 0x0
/* 0B68 */ nop
/* 0B6C */ lw     $a1, GOT_bss($gp)
/* 0B70 */ addiu  $a1, $a1, %lo(bss_58)
/* 0B74 */ lw     $t6, 0xB8($a0)
/* 0B78 */ sw     $t6, 0x0($a1)
/* 0B7C */ lh     $v0, 0x26C($t6)
/* 0B80 */ jr     $ra
/* 0B84 */ nop

# does nothing
# export 8
glabel KT_Rex_emptyExport8
/* 0B88 */ sw     $a0, 0x0($sp)
/* 0B8C */ sw     $a1, 0x4($sp)
/* 0B90 */ jr     $ra
/* 0B94 */ nop

# four bits from 0x566-0x569: on which side of the course the player is
glabel KT_Rex_getPlayerSide
/* 0B98 */ lui    $gp, 0x0
/* 0B9C */ ori    $gp, $gp, 0x0
/* 0BA0 */ nop
/* 0BA4 */ addiu  $sp, $sp, -0x30
/* 0BA8 */ sw     $ra, 0x2C($sp)
/* 0BAC */ sw     $gp, 0x28($sp)
/* 0BB0 */ sw     $s3, 0x24($sp)
/* 0BB4 */ sw     $s2, 0x20($sp)
/* 0BB8 */ sw     $s1, 0x1C($sp)
/* 0BBC */ sw     $s0, 0x18($sp)
/* 0BC0 */ lw     $s1, GOT_data($gp)
/* 0BC4 */ or     $s2, $zero, $zero
/* 0BC8 */ or     $s0, $zero, $zero
/* 0BCC */ addiu  $s3, $zero, 0x4
/* 0BD0 */ addiu  $s1, $s1, %lo(data_D4)
.LBD4:
/* 0BD4 */ lw     $t9, GOT_bitTableGet($gp)
/* 0BD8 */ lh     $a0, 0x0($s1)
/* 0BDC */ jalr   $t9
/* 0BE0 */ nop
/* 0BE4 */ beqz   $v0, .LC00
/* 0BE8 */ lw     $gp, 0x28($sp)
/* 0BEC */ addiu  $t6, $zero, 0x1
/* 0BF0 */ sllv   $t7, $t6, $s0
/* 0BF4 */ or     $s2, $s2, $t7
/* 0BF8 */ andi   $t8, $s2, 0xFF
/* 0BFC */ or     $s2, $t8, $zero
.LC00:
/* 0C00 */ addiu  $s0, $s0, 0x1
/* 0C04 */ bne    $s0, $s3, .LBD4
/* 0C08 */ addiu  $s1, $s1, 0x2
/* 0C0C */ or     $v0, $s2, $zero
/* 0C10 */ lw     $ra, 0x2C($sp)
/* 0C14 */ lw     $s0, 0x18($sp)
/* 0C18 */ lw     $s1, 0x1C($sp)
/* 0C1C */ lw     $s2, 0x20($sp)
/* 0C20 */ lw     $s3, 0x24($sp)
/* 0C24 */ jr     $ra
/* 0C28 */ addiu  $sp, $sp, 0x30

# bit of the side on which it walks itself (table data_E8), compared with the player's
glabel KT_Rex_getSideBit
/* 0C2C */ lui    $gp, 0x0
/* 0C30 */ ori    $gp, $gp, 0x0
/* 0C34 */ nop
/* 0C38 */ addiu  $sp, $sp, -0x8
/* 0C3C */ sw     $a0, 0x8($sp)
/* 0C40 */ andi   $t6, $a0, 0xFFFF
/* 0C44 */ or     $a0, $t6, $zero
/* 0C48 */ addiu  $v1, $sp, 0x4
/* 0C4C */ lw     $t7, GOT_data($gp)
/* 0C50 */ sra    $t1, $a0, 1
/* 0C54 */ andi   $t2, $t1, 0x3
/* 0C58 */ addiu  $t7, $t7, %lo(data_E8)
/* 0C5C */ lw     $at, 0x0($t7)
/* 0C60 */ addu   $t3, $v1, $t2
/* 0C64 */ sw     $at, 0x0($v1)
/* 0C68 */ lbu    $v0, 0x0($t3)
/* 0C6C */ jr     $ra
/* 0C70 */ addiu  $sp, $sp, 0x8

# how far an object is along the current side, 0-1
glabel KT_Rex_getProgress
/* 0C74 */ lui    $gp, 0x0
/* 0C78 */ ori    $gp, $gp, 0x0
/* 0C7C */ nop
/* 0C80 */ addiu  $sp, $sp, -0x38
/* 0C84 */ sw     $ra, 0x1C($sp)
/* 0C88 */ sw     $gp, 0x18($sp)
/* 0C8C */ sw     $a0, 0x38($sp)
/* 0C90 */ lhu    $v1, 0xFA($a1)
/* 0C94 */ lw     $t8, 0xDC($a1)
/* 0C98 */ lw     $t0, 0xD0($a1)
/* 0C9C */ sra    $t6, $v1, 1
/* 0CA0 */ andi   $t7, $t6, 0x3
/* 0CA4 */ sll    $v0, $t7, 2
/* 0CA8 */ lw     $t2, 0xE4($a1)
/* 0CAC */ lw     $t4, 0xD8($a1)
/* 0CB0 */ addu   $t9, $t8, $v0
/* 0CB4 */ addu   $t1, $t0, $v0
/* 0CB8 */ lwc1   $f6, 0x0($t1)
/* 0CBC */ lwc1   $f4, 0x0($t9)
/* 0CC0 */ addu   $t3, $t2, $v0
/* 0CC4 */ addu   $t5, $t4, $v0
/* 0CC8 */ sub.s  $f2, $f4, $f6
/* 0CCC */ lwc1   $f10, 0x0($t5)
/* 0CD0 */ lwc1   $f8, 0x0($t3)
/* 0CD4 */ lw     $t9, GOT_sqrtf($gp)
/* 0CD8 */ mul.s  $f16, $f2, $f2
/* 0CDC */ sub.s  $f14, $f8, $f10
/* 0CE0 */ sw     $a1, 0x3C($sp)
/* 0CE4 */ sw     $v0, 0x20($sp)
/* 0CE8 */ mul.s  $f18, $f14, $f14
/* 0CEC */ jalr   $t9
/* 0CF0 */ add.s  $f12, $f16, $f18
/* 0CF4 */ lw     $a1, 0x3C($sp)
/* 0CF8 */ swc1   $f0, 0x2C($sp)
/* 0CFC */ lw     $v0, 0x20($sp)
/* 0D00 */ lw     $t6, 0xD0($a1)
/* 0D04 */ lw     $v1, 0x38($sp)
/* 0D08 */ lw     $t8, 0xD8($a1)
/* 0D0C */ addu   $t7, $t6, $v0
/* 0D10 */ lwc1   $f6, 0x0($t7)
/* 0D14 */ lwc1   $f4, 0xC($v1)
/* 0D18 */ addu   $t9, $t8, $v0
/* 0D1C */ lwc1   $f10, 0x0($t9)
/* 0D20 */ sub.s  $f2, $f4, $f6
/* 0D24 */ lwc1   $f8, 0x14($v1)
/* 0D28 */ lw     $gp, 0x18($sp)
/* 0D2C */ sub.s  $f14, $f8, $f10
/* 0D30 */ mul.s  $f16, $f2, $f2
/* 0D34 */ lw     $t9, GOT_sqrtf($gp)
/* 0D38 */ mul.s  $f18, $f14, $f14
/* 0D3C */ jalr   $t9
/* 0D40 */ add.s  $f12, $f16, $f18
/* 0D44 */ lwc1   $f4, 0x2C($sp)
/* 0D48 */ lw     $gp, 0x18($sp)
/* 0D4C */ lw     $ra, 0x1C($sp)
/* 0D50 */ div.s  $f0, $f0, $f4
/* 0D54 */ jr     $ra
/* 0D58 */ addiu  $sp, $sp, 0x38

# of its own side: game bits 0x560-0x563 that are set
glabel KT_Rex_getActiveTraps
/* 0D5C */ lui    $gp, 0x0
/* 0D60 */ ori    $gp, $gp, 0x0
/* 0D64 */ nop
/* 0D68 */ addiu  $sp, $sp, -0x38
/* 0D6C */ sw     $a0, 0x38($sp)
/* 0D70 */ andi   $t6, $a0, 0xFF
/* 0D74 */ or     $a0, $t6, $zero
/* 0D78 */ sw     $ra, 0x34($sp)
/* 0D7C */ sw     $gp, 0x30($sp)
/* 0D80 */ sw     $s5, 0x2C($sp)
/* 0D84 */ sw     $s4, 0x28($sp)
/* 0D88 */ sw     $s3, 0x24($sp)
/* 0D8C */ sw     $s2, 0x20($sp)
/* 0D90 */ sw     $s1, 0x1C($sp)
/* 0D94 */ sw     $s0, 0x18($sp)
/* 0D98 */ lw     $s3, GOT_data($gp)
/* 0D9C */ or     $s2, $zero, $zero
/* 0DA0 */ or     $s0, $zero, $zero
/* 0DA4 */ or     $s5, $a0, $zero
/* 0DA8 */ addiu  $s4, $zero, 0x4
/* 0DAC */ addiu  $s3, $s3, %lo(data_DC)
/* 0DB0 */ addiu  $t7, $zero, 0x1
.LDB4:
/* 0DB4 */ sllv   $s1, $t7, $s0
/* 0DB8 */ and    $t8, $s5, $s1
/* 0DBC */ beql   $t8, $zero, .LDF4
/* 0DC0 */ addiu  $s0, $s0, 0x1
/* 0DC4 */ sll    $t9, $s0, 1
/* 0DC8 */ addu   $t0, $s3, $t9
/* 0DCC */ lw     $t9, GOT_bitTableGet($gp)
/* 0DD0 */ lh     $a0, 0x0($t0)
/* 0DD4 */ jalr   $t9
/* 0DD8 */ nop
/* 0DDC */ beqz   $v0, .LDF0
/* 0DE0 */ lw     $gp, 0x30($sp)
/* 0DE4 */ or     $s2, $s2, $s1
/* 0DE8 */ andi   $t1, $s2, 0xFF
/* 0DEC */ or     $s2, $t1, $zero
.LDF0:
/* 0DF0 */ addiu  $s0, $s0, 0x1
.LDF4:
/* 0DF4 */ bnel   $s0, $s4, .LDB4
/* 0DF8 */ addiu  $t7, $zero, 0x1
/* 0DFC */ or     $v0, $s2, $zero
/* 0E00 */ lw     $ra, 0x34($sp)
/* 0E04 */ lw     $s0, 0x18($sp)
/* 0E08 */ lw     $s1, 0x1C($sp)
/* 0E0C */ lw     $s2, 0x20($sp)
/* 0E10 */ lw     $s3, 0x24($sp)
/* 0E14 */ lw     $s4, 0x28($sp)
/* 0E18 */ lw     $s5, 0x2C($sp)
/* 0E1C */ jr     $ra
/* 0E20 */ addiu  $sp, $sp, 0x38

# puts a logic state on the stack of states to come
glabel KT_Rex_pushState
/* 0E24 */ lui    $gp, 0x0
/* 0E28 */ ori    $gp, $gp, 0x0
/* 0E2C */ nop
/* 0E30 */ addiu  $sp, $sp, -0x20
/* 0E34 */ sw     $ra, 0x1C($sp)
/* 0E38 */ sw     $gp, 0x18($sp)
/* 0E3C */ sw     $a0, 0x20($sp)
/* 0E40 */ lw     $t6, GOT_bss($gp)
/* 0E44 */ lw     $t9, GOT_func_8000B29C($gp)
/* 0E48 */ lw     $t6, %lo(bss_5C)($t6)
/* 0E4C */ jalr   $t9
/* 0E50 */ lw     $a0, 0x0($t6)
/* 0E54 */ bnez   $v0, .LE78
/* 0E58 */ lw     $gp, 0x18($sp)
/* 0E5C */ lw     $t7, GOT_bss($gp)
/* 0E60 */ lw     $t9, GOT_stackPush($gp)
/* 0E64 */ addiu  $a1, $sp, 0x20
/* 0E68 */ lw     $t7, %lo(bss_5C)($t7)
/* 0E6C */ jalr   $t9
/* 0E70 */ lw     $a0, 0x0($t7)
/* 0E74 */ lw     $gp, 0x18($sp)
.LE78:
/* 0E78 */ lw     $ra, 0x1C($sp)
/* 0E7C */ addiu  $sp, $sp, 0x20
/* 0E80 */ jr     $ra
/* 0E84 */ nop

# takes the next logic state from the stack
glabel KT_Rex_popState
/* 0E88 */ lui    $gp, 0x0
/* 0E8C */ ori    $gp, $gp, 0x0
/* 0E90 */ nop
/* 0E94 */ addiu  $sp, $sp, -0x28
/* 0E98 */ sw     $ra, 0x1C($sp)
/* 0E9C */ sw     $gp, 0x18($sp)
/* 0EA0 */ lw     $t6, GOT_bss($gp)
/* 0EA4 */ lw     $t9, GOT_func_8000B2B8($gp)
/* 0EA8 */ sw     $zero, 0x24($sp)
/* 0EAC */ lw     $t6, %lo(bss_5C)($t6)
/* 0EB0 */ jalr   $t9
/* 0EB4 */ lw     $a0, 0x0($t6)
/* 0EB8 */ bnez   $v0, .LEDC
/* 0EBC */ lw     $gp, 0x18($sp)
/* 0EC0 */ lw     $t7, GOT_bss($gp)
/* 0EC4 */ lw     $t9, GOT_stackPop($gp)
/* 0EC8 */ addiu  $a1, $sp, 0x24
/* 0ECC */ lw     $t7, %lo(bss_5C)($t7)
/* 0ED0 */ jalr   $t9
/* 0ED4 */ lw     $a0, 0x0($t7)
/* 0ED8 */ lw     $gp, 0x18($sp)
.LEDC:
/* 0EDC */ lw     $v0, 0x24($sp)
/* 0EE0 */ lw     $ra, 0x1C($sp)
/* 0EE4 */ addiu  $sp, $sp, 0x28
/* 0EE8 */ jr     $ra
/* 0EEC */ nop

# true within 150 of the middle of a side whose bit 0x560-0x563 is set
glabel KT_Rex_isInTrap
/* 0EF0 */ lui    $gp, 0x0
/* 0EF4 */ ori    $gp, $gp, 0x0
/* 0EF8 */ nop
/* 0EFC */ lw     $t6, GOT_bss($gp)
/* 0F00 */ addiu  $at, $zero, 0x1
/* 0F04 */ lw     $t6, %lo(bss_5C)($t6)
/* 0F08 */ lbu    $v0, 0x100($t6)
/* 0F0C */ bnez   $v0, .LF1C
/* 0F10 */ nop
/* 0F14 */ jr     $ra
/* 0F18 */ or     $v0, $zero, $zero
.LF1C:
/* 0F1C */ beq    $v0, $at, .LF44
/* 0F20 */ addiu  $at, $zero, 0x2
/* 0F24 */ beq    $v0, $at, .LF44
/* 0F28 */ addiu  $at, $zero, 0x4
/* 0F2C */ beq    $v0, $at, .LF90
/* 0F30 */ addiu  $at, $zero, 0x8
/* 0F34 */ beql   $v0, $at, .LF94
/* 0F38 */ lui    $at, 0x4316
/* 0F3C */ b      .LFDC
/* 0F40 */ or     $v0, $zero, $zero
.LF44:
/* 0F44 */ lui    $at, 0x4316
/* 0F48 */ mtc1   $at, $f14
/* 0F4C */ lwc1   $f2, 0x14($a0)
/* 0F50 */ lui    $at, 0xC60C
/* 0F54 */ mtc1   $at, $f16
/* 0F58 */ sub.s  $f0, $f2, $f14
/* 0F5C */ add.s  $f12, $f2, $f14
/* 0F60 */ c.lt.s $f16, $f0
/* 0F64 */ nop
/* 0F68 */ bc1t   .LF80
/* 0F6C */ nop
/* 0F70 */ c.lt.s $f12, $f16
/* 0F74 */ nop
/* 0F78 */ bc1f   .LF88
/* 0F7C */ nop
.LF80:
/* 0F80 */ jr     $ra
/* 0F84 */ or     $v0, $zero, $zero
.LF88:
/* 0F88 */ jr     $ra
/* 0F8C */ addiu  $v0, $zero, 0x1
.LF90:
/* 0F90 */ lui    $at, 0x4316
.LF94:
/* 0F94 */ mtc1   $at, $f14
/* 0F98 */ lwc1   $f2, 0xC($a0)
/* 0F9C */ lw     $at, GOT_ro($gp)
/* 0FA0 */ sub.s  $f0, $f2, $f14
/* 0FA4 */ lwc1   $f16, %lo(ro_34)($at)
/* 0FA8 */ add.s  $f12, $f2, $f14
/* 0FAC */ c.lt.s $f16, $f0
/* 0FB0 */ nop
/* 0FB4 */ bc1t   .LFCC
/* 0FB8 */ nop
/* 0FBC */ c.lt.s $f12, $f16
/* 0FC0 */ nop
/* 0FC4 */ bc1f   .LFD4
/* 0FC8 */ nop
.LFCC:
/* 0FCC */ jr     $ra
/* 0FD0 */ or     $v0, $zero, $zero
.LFD4:
/* 0FD4 */ jr     $ra
/* 0FD8 */ addiu  $v0, $zero, 0x1
.LFDC:
/* 0FDC */ jr     $ra
/* 0FE0 */ nop

# moves on along the side; 1 when at the corner, then the next side is current
glabel KT_Rex_moveAlongSide
/* 0FE4 */ lui    $gp, 0x0
/* 0FE8 */ ori    $gp, $gp, 0x0
/* 0FEC */ nop
/* 0FF0 */ lhu    $a2, 0xFA($a1)
/* 0FF4 */ or     $v1, $zero, $zero
/* 0FF8 */ sra    $a3, $a2, 1
/* 0FFC */ andi   $t6, $a3, 0x3
/* 1000 */ andi   $v0, $a2, 0x1
/* 1004 */ beqz   $v0, .L1018
/* 1008 */ or     $a3, $t6, $zero
/* 100C */ lwc1   $f0, 0x28C($a0)
/* 1010 */ b      .L101C
/* 1014 */ neg.s  $f0, $f0
.L1018:
/* 1018 */ lwc1   $f0, 0x28C($a0)
.L101C:
/* 101C */ lw     $at, GOT_D_8008C958($gp)
/* 1020 */ lwc1   $f4, 0x8($a1)
/* 1024 */ lbu    $a0, 0xFC($a1)
/* 1028 */ lwc1   $f6, 0x0($at)
/* 102C */ lw     $t8, GOT_data($gp)
/* 1030 */ sll    $t7, $a0, 2
/* 1034 */ mul.s  $f8, $f0, $f6
/* 1038 */ addiu  $t8, $t8, %lo(data_78)
/* 103C */ addu   $a2, $t7, $t8
/* 1040 */ or     $a0, $t7, $zero
/* 1044 */ add.s  $f10, $f4, $f8
/* 1048 */ swc1   $f10, 0x8($a1)
/* 104C */ lwc1   $f16, 0x0($a2)
/* 1050 */ lwc1   $f2, 0x8($a1)
/* 1054 */ c.lt.s $f16, $f2
/* 1058 */ nop
/* 105C */ bc1t   .L1084
/* 1060 */ nop
/* 1064 */ lw     $t9, GOT_data($gp)
/* 1068 */ addiu  $t9, $t9, %lo(data_6C)
/* 106C */ addu   $t0, $t7, $t9
/* 1070 */ lwc1   $f18, 0x0($t0)
/* 1074 */ c.lt.s $f2, $f18
/* 1078 */ nop
/* 107C */ bc1fl  .L1118
/* 1080 */ lw     $t8, 0xD0($a1)
.L1084:
/* 1084 */ beqz   $v0, .L10A0
/* 1088 */ addiu  $v1, $zero, 0x1
/* 108C */ addiu  $a3, $a3, -0x1
/* 1090 */ bgezl  $a3, .L10B8
/* 1094 */ lhu    $t1, 0xFA($a1)
/* 1098 */ b      .L10B4
/* 109C */ addiu  $a3, $zero, 0x3
.L10A0:
/* 10A0 */ addiu  $a3, $a3, 0x1
/* 10A4 */ slti   $at, $a3, 0x4
/* 10A8 */ bnel   $at, $zero, .L10B8
/* 10AC */ lhu    $t1, 0xFA($a1)
/* 10B0 */ or     $a3, $zero, $zero
.L10B4:
/* 10B4 */ lhu    $t1, 0xFA($a1)
.L10B8:
/* 10B8 */ sll    $t4, $a3, 1
/* 10BC */ andi   $t3, $t1, 0xFFF9
/* 10C0 */ sh     $t3, 0xFA($a1)
/* 10C4 */ or     $t5, $t3, $t4
/* 10C8 */ sh     $t5, 0xFA($a1)
/* 10CC */ lwc1   $f0, 0x0($a2)
/* 10D0 */ c.lt.s $f0, $f2
/* 10D4 */ nop
/* 10D8 */ bc1f   .L10EC
/* 10DC */ nop
/* 10E0 */ swc1   $f0, 0x8($a1)
/* 10E4 */ b      .L1114
/* 10E8 */ lwc1   $f2, 0x8($a1)
.L10EC:
/* 10EC */ lw     $t6, GOT_data($gp)
/* 10F0 */ addiu  $t6, $t6, %lo(data_6C)
/* 10F4 */ addu   $t7, $a0, $t6
/* 10F8 */ lwc1   $f0, 0x0($t7)
/* 10FC */ c.lt.s $f2, $f0
/* 1100 */ nop
/* 1104 */ bc1f   .L1114
/* 1108 */ nop
/* 110C */ swc1   $f0, 0x8($a1)
/* 1110 */ lwc1   $f2, 0x8($a1)
.L1114:
/* 1114 */ lw     $t8, 0xD0($a1)
.L1118:
/* 1118 */ lw     $t0, 0xDC($a1)
/* 111C */ sll    $v0, $a3, 2
/* 1120 */ addu   $t9, $t8, $v0
/* 1124 */ addu   $t1, $t0, $v0
/* 1128 */ lwc1   $f6, 0x0($t1)
/* 112C */ lwc1   $f0, 0x0($t9)
/* 1130 */ lw     $t2, 0xD4($a1)
/* 1134 */ lw     $t4, 0xE0($a1)
/* 1138 */ sub.s  $f4, $f6, $f0
/* 113C */ addu   $t3, $t2, $v0
/* 1140 */ addu   $t5, $t4, $v0
/* 1144 */ lw     $t8, 0xE4($a1)
/* 1148 */ mul.s  $f8, $f4, $f2
/* 114C */ lw     $t6, 0xD8($a1)
/* 1150 */ addu   $t9, $t8, $v0
/* 1154 */ addu   $t7, $t6, $v0
/* 1158 */ or     $v0, $v1, $zero
/* 115C */ add.s  $f10, $f8, $f0
/* 1160 */ swc1   $f10, 0xE8($a1)
/* 1164 */ lwc1   $f16, 0x0($t5)
/* 1168 */ lwc1   $f12, 0x0($t3)
/* 116C */ sub.s  $f18, $f16, $f12
/* 1170 */ mul.s  $f6, $f18, $f2
/* 1174 */ add.s  $f4, $f6, $f12
/* 1178 */ swc1   $f4, 0xEC($a1)
/* 117C */ lwc1   $f8, 0x0($t9)
/* 1180 */ lwc1   $f14, 0x0($t7)
/* 1184 */ sub.s  $f10, $f8, $f14
/* 1188 */ mul.s  $f16, $f10, $f2
/* 118C */ add.s  $f18, $f16, $f14
/* 1190 */ swc1   $f18, 0xF0($a1)
/* 1194 */ jr     $ra
/* 1198 */ nop

# sequence callback; events 1-5 start steps, breath on, breath off and a camera shake
glabel KT_Rex_seqCallback
/* 119C */ lui    $gp, 0x0
/* 11A0 */ ori    $gp, $gp, 0x0
/* 11A4 */ nop
/* 11A8 */ addiu  $sp, $sp, -0x20
/* 11AC */ sw     $ra, 0x1C($sp)
/* 11B0 */ sw     $gp, 0x18($sp)
/* 11B4 */ sw     $a0, 0x20($sp)
/* 11B8 */ sw     $a1, 0x24($sp)
/* 11BC */ sw     $a3, 0x2C($sp)
/* 11C0 */ lbu    $v1, 0x98($a2)
/* 11C4 */ sb     $zero, 0x62($a2)
/* 11C8 */ blez   $v1, .L12B0
/* 11CC */ nop
/* 11D0 */ lw     $a1, GOT_bss($gp)
/* 11D4 */ or     $a3, $a2, $zero
/* 11D8 */ lui    $t0, 0x2
/* 11DC */ addiu  $a1, $a1, %lo(bss_5C)
/* 11E0 */ lbu    $t6, 0x8E($a3)
.L11E4:
/* 11E4 */ addiu  $t7, $t6, -0x1
/* 11E8 */ sltiu  $at, $t7, 0x5
/* 11EC */ beql   $at, $zero, .L12A0
/* 11F0 */ addu   $a0, $v1, $a2
/* 11F4 */ lw     $at, GOT_ro($gp)
/* 11F8 */ sll    $t7, $t7, 2
/* 11FC */ addu   $at, $at, $t7
/* 1200 */ lw     $t7, %lo(jtbl_38)($at)
/* 1204 */ addu   $t7, $t7, $gp
/* 1208 */ jr     $t7
/* 120C */ nop
.L1210:
/* 1210 */ lw     $v0, 0x0($a1)
/* 1214 */ lw     $t8, 0x104($v0)
/* 1218 */ ori    $t9, $t8, 0x4
/* 121C */ sw     $t9, 0x104($v0)
/* 1220 */ lbu    $v1, 0x98($a2)
/* 1224 */ b      .L12A0
/* 1228 */ addu   $a0, $v1, $a2
.L122C:
/* 122C */ lw     $v0, 0x0($a1)
/* 1230 */ lw     $t1, 0x104($v0)
/* 1234 */ ori    $t2, $t1, 0x8
/* 1238 */ sw     $t2, 0x104($v0)
/* 123C */ lbu    $v1, 0x98($a2)
/* 1240 */ b      .L12A0
/* 1244 */ addu   $a0, $v1, $a2
.L1248:
/* 1248 */ lw     $v0, 0x0($a1)
/* 124C */ lw     $t3, 0x104($v0)
/* 1250 */ ori    $t4, $t3, 0x800
/* 1254 */ sw     $t4, 0x104($v0)
/* 1258 */ lbu    $v1, 0x98($a2)
/* 125C */ b      .L12A0
/* 1260 */ addu   $a0, $v1, $a2
.L1264:
/* 1264 */ lw     $v0, 0x0($a1)
/* 1268 */ lw     $t5, 0x104($v0)
/* 126C */ ori    $t6, $t5, 0x1000
/* 1270 */ sw     $t6, 0x104($v0)
/* 1274 */ lbu    $v1, 0x98($a2)
/* 1278 */ b      .L12A0
/* 127C */ addu   $a0, $v1, $a2
.L1280:
/* 1280 */ lw     $v0, 0x0($a1)
/* 1284 */ lw     $t7, 0x104($v0)
/* 1288 */ or     $t8, $t7, $t0
/* 128C */ sw     $t8, 0x104($v0)
/* 1290 */ lbu    $v1, 0x98($a2)
/* 1294 */ b      .L12A0
/* 1298 */ addu   $a0, $v1, $a2
/* 129C */ addu   $a0, $v1, $a2
.L12A0:
/* 12A0 */ addiu  $a3, $a3, 0x1
/* 12A4 */ sltu   $at, $a3, $a0
/* 12A8 */ bnel   $at, $zero, .L11E4
/* 12AC */ lbu    $t6, 0x8E($a3)
.L12B0:
/* 12B0 */ lw     $t9, GOT_text($gp)
/* 12B4 */ lw     $a0, 0x20($sp)
/* 12B8 */ addiu  $t9, $t9, %lo(KT_Rex_updateEffects)
/* 12BC */ jalr   $t9
/* 12C0 */ nop
/* 12C4 */ lw     $gp, 0x18($sp)
/* 12C8 */ or     $v0, $zero, $zero
/* 12CC */ lw     $ra, 0x1C($sp)
/* 12D0 */ addiu  $sp, $sp, 0x20
/* 12D4 */ jr     $ra
/* 12D8 */ nop

# bits of 0x104: sounds, camera shake by distance, foot dust, breath particle 0x487
glabel KT_Rex_updateEffects
/* 12DC */ lui    $gp, 0x0
/* 12E0 */ ori    $gp, $gp, 0x0
/* 12E4 */ nop
/* 12E8 */ addiu  $sp, $sp, -0x50
/* 12EC */ sw     $s3, 0x30($sp)
/* 12F0 */ mtc1   $zero, $f0
/* 12F4 */ or     $s3, $a0, $zero
/* 12F8 */ sw     $ra, 0x3C($sp)
/* 12FC */ sw     $gp, 0x38($sp)
/* 1300 */ sw     $s4, 0x34($sp)
/* 1304 */ sw     $s2, 0x2C($sp)
/* 1308 */ sw     $s1, 0x28($sp)
/* 130C */ sw     $s0, 0x24($sp)
/* 1310 */ lw     $t6, GOT_bss($gp)
/* 1314 */ lui    $at, 0x44FA
/* 1318 */ mtc1   $at, $f6
/* 131C */ lw     $t6, %lo(bss_58)($t6)
/* 1320 */ lui    $at, 0x3F80
/* 1324 */ mtc1   $at, $f10
/* 1328 */ lwc1   $f4, 0x2B8($t6)
/* 132C */ div.s  $f8, $f4, $f6
/* 1330 */ sub.s  $f16, $f10, $f8
/* 1334 */ c.lt.s $f16, $f0
/* 1338 */ swc1   $f16, 0x48($sp)
/* 133C */ bc1fl  .L1350
/* 1340 */ lui    $at, 0x3F80
/* 1344 */ b      .L1378
/* 1348 */ swc1   $f0, 0x48($sp)
/* 134C */ lui    $at, 0x3F80
.L1350:
/* 1350 */ mtc1   $at, $f18
/* 1354 */ lwc1   $f4, 0x48($sp)
/* 1358 */ lui    $at, 0x3F80
/* 135C */ c.lt.s $f18, $f4
/* 1360 */ nop
/* 1364 */ bc1f   .L1378
/* 1368 */ nop
/* 136C */ mtc1   $at, $f6
/* 1370 */ nop
/* 1374 */ swc1   $f6, 0x48($sp)
.L1378:
/* 1378 */ lw     $s4, GOT_bss($gp)
/* 137C */ addiu  $s4, $s4, %lo(bss_5C)
/* 1380 */ lw     $v1, 0x0($s4)
/* 1384 */ lw     $a0, 0x104($v1)
/* 1388 */ andi   $t7, $a0, 0x40
/* 138C */ beql   $t7, $zero, .L13D8
/* 1390 */ andi   $t0, $a0, 0x80
/* 1394 */ lw     $s0, GOT_gDLL_amsfx($gp)
/* 1398 */ sw     $zero, 0x10($sp)
/* 139C */ sw     $zero, 0x14($sp)
/* 13A0 */ lw     $t8, 0x0($s0)
/* 13A4 */ sw     $zero, 0x18($sp)
/* 13A8 */ or     $a0, $s3, $zero
/* 13AC */ lw     $t9, 0x0($t8)
/* 13B0 */ addiu  $a1, $zero, 0x68E
/* 13B4 */ addiu  $a2, $zero, 0x7F
/* 13B8 */ lw     $t9, 0xC($t9)  # gDLL_amsfx[2]
/* 13BC */ or     $a3, $zero, $zero
/* 13C0 */ jalr   $t9
/* 13C4 */ nop
/* 13C8 */ lw     $v1, 0x0($s4)
/* 13CC */ lw     $gp, 0x38($sp)
/* 13D0 */ lw     $a0, 0x104($v1)
/* 13D4 */ andi   $t0, $a0, 0x80
.L13D8:
/* 13D8 */ beqz   $t0, .L141C
/* 13DC */ lw     $s0, GOT_gDLL_amsfx($gp)
/* 13E0 */ lw     $t1, 0x0($s0)
/* 13E4 */ sw     $zero, 0x10($sp)
/* 13E8 */ sw     $zero, 0x14($sp)
/* 13EC */ sw     $zero, 0x18($sp)
/* 13F0 */ lw     $t2, 0x0($t1)
/* 13F4 */ or     $a0, $s3, $zero
/* 13F8 */ addiu  $a1, $zero, 0x68F
/* 13FC */ lw     $t9, 0xC($t2)  # gDLL_amsfx[2]
/* 1400 */ addiu  $a2, $zero, 0x7F
/* 1404 */ or     $a3, $zero, $zero
/* 1408 */ jalr   $t9
/* 140C */ nop
/* 1410 */ lw     $v1, 0x0($s4)
/* 1414 */ lw     $gp, 0x38($sp)
/* 1418 */ lw     $a0, 0x104($v1)
.L141C:
/* 141C */ andi   $t3, $a0, 0x100
/* 1420 */ beql   $t3, $zero, .L1468
/* 1424 */ andi   $t6, $a0, 0x200
/* 1428 */ lw     $t4, 0x0($s0)
/* 142C */ sw     $zero, 0x10($sp)
/* 1430 */ sw     $zero, 0x14($sp)
/* 1434 */ sw     $zero, 0x18($sp)
/* 1438 */ lw     $t5, 0x0($t4)
/* 143C */ or     $a0, $s3, $zero
/* 1440 */ addiu  $a1, $zero, 0x690
/* 1444 */ lw     $t9, 0xC($t5)  # gDLL_amsfx[2]
/* 1448 */ addiu  $a2, $zero, 0x7F
/* 144C */ or     $a3, $zero, $zero
/* 1450 */ jalr   $t9
/* 1454 */ nop
/* 1458 */ lw     $v1, 0x0($s4)
/* 145C */ lw     $gp, 0x38($sp)
/* 1460 */ lw     $a0, 0x104($v1)
/* 1464 */ andi   $t6, $a0, 0x200
.L1468:
/* 1468 */ beql   $t6, $zero, .L14B0
/* 146C */ sll    $t0, $a0, 15
/* 1470 */ lw     $t7, 0x0($s0)
/* 1474 */ sw     $zero, 0x10($sp)
/* 1478 */ sw     $zero, 0x14($sp)
/* 147C */ sw     $zero, 0x18($sp)
/* 1480 */ lw     $t8, 0x0($t7)
/* 1484 */ or     $a0, $s3, $zero
/* 1488 */ addiu  $a1, $zero, 0x68D
/* 148C */ lw     $t9, 0xC($t8)  # gDLL_amsfx[2]
/* 1490 */ addiu  $a2, $zero, 0x7F
/* 1494 */ or     $a3, $zero, $zero
/* 1498 */ jalr   $t9
/* 149C */ nop
/* 14A0 */ lw     $v1, 0x0($s4)
/* 14A4 */ lw     $gp, 0x38($sp)
/* 14A8 */ lw     $a0, 0x104($v1)
/* 14AC */ sll    $t0, $a0, 15
.L14B0:
/* 14B0 */ bgezl  $t0, .L14F8
/* 14B4 */ sll    $t3, $a0, 13
/* 14B8 */ lw     $t1, 0x0($s0)
/* 14BC */ sw     $zero, 0x10($sp)
/* 14C0 */ sw     $zero, 0x14($sp)
/* 14C4 */ sw     $zero, 0x18($sp)
/* 14C8 */ lw     $t2, 0x0($t1)
/* 14CC */ or     $a0, $s3, $zero
/* 14D0 */ addiu  $a1, $zero, 0x6FC
/* 14D4 */ lw     $t9, 0xC($t2)  # gDLL_amsfx[2]
/* 14D8 */ addiu  $a2, $zero, 0x7F
/* 14DC */ or     $a3, $zero, $zero
/* 14E0 */ jalr   $t9
/* 14E4 */ nop
/* 14E8 */ lw     $v1, 0x0($s4)
/* 14EC */ lw     $gp, 0x38($sp)
/* 14F0 */ lw     $a0, 0x104($v1)
/* 14F4 */ sll    $t3, $a0, 13
.L14F8:
/* 14F8 */ bgezl  $t3, .L1568
/* 14FC */ sll    $t0, $a0, 12
/* 1500 */ lw     $t9, GOT_mathRnd($gp)
/* 1504 */ or     $a0, $zero, $zero
/* 1508 */ addiu  $a1, $zero, 0x1
/* 150C */ jalr   $t9
/* 1510 */ nop
/* 1514 */ lw     $gp, 0x38($sp)
/* 1518 */ sll    $t4, $v0, 1
/* 151C */ lw     $t7, 0x0($s0)
/* 1520 */ lw     $t5, GOT_data($gp)
/* 1524 */ or     $a0, $s3, $zero
/* 1528 */ addiu  $a2, $zero, 0x7F
/* 152C */ addiu  $t5, $t5, %lo(data_84)
/* 1530 */ addu   $t6, $t4, $t5
/* 1534 */ lhu    $a1, 0x0($t6)
/* 1538 */ sw     $zero, 0x18($sp)
/* 153C */ sw     $zero, 0x14($sp)
/* 1540 */ sw     $zero, 0x10($sp)
/* 1544 */ lw     $t8, 0x0($t7)
/* 1548 */ or     $a3, $zero, $zero
/* 154C */ lw     $t9, 0xC($t8)  # gDLL_amsfx[2]
/* 1550 */ jalr   $t9
/* 1554 */ nop
/* 1558 */ lw     $v1, 0x0($s4)
/* 155C */ lw     $gp, 0x38($sp)
/* 1560 */ lw     $a0, 0x104($v1)
/* 1564 */ sll    $t0, $a0, 12
.L1568:
/* 1568 */ bgezl  $t0, .L15B0
/* 156C */ andi   $t3, $a0, 0x2000
/* 1570 */ lw     $t1, 0x0($s0)
/* 1574 */ sw     $zero, 0x10($sp)
/* 1578 */ sw     $zero, 0x14($sp)
/* 157C */ sw     $zero, 0x18($sp)
/* 1580 */ lw     $t2, 0x0($t1)
/* 1584 */ lw     $a1, GOT_data($gp)
/* 1588 */ or     $a0, $s3, $zero
/* 158C */ lw     $t9, 0xC($t2)  # gDLL_amsfx[2]
/* 1590 */ addiu  $a2, $zero, 0x7F
/* 1594 */ or     $a3, $zero, $zero
/* 1598 */ jalr   $t9
/* 159C */ lhu    $a1, %lo(data_8C)($a1)
/* 15A0 */ lw     $v1, 0x0($s4)
/* 15A4 */ lw     $gp, 0x38($sp)
/* 15A8 */ lw     $a0, 0x104($v1)
/* 15AC */ andi   $t3, $a0, 0x2000
.L15B0:
/* 15B0 */ beql   $t3, $zero, .L1620
/* 15B4 */ andi   $t0, $a0, 0x1000
/* 15B8 */ lw     $t9, GOT_mathRnd($gp)
/* 15BC */ or     $a0, $zero, $zero
/* 15C0 */ addiu  $a1, $zero, 0x2
/* 15C4 */ jalr   $t9
/* 15C8 */ nop
/* 15CC */ lw     $gp, 0x38($sp)
/* 15D0 */ sll    $t4, $v0, 1
/* 15D4 */ lw     $t7, 0x0($s0)
/* 15D8 */ lw     $t5, GOT_data($gp)
/* 15DC */ or     $a0, $s3, $zero
/* 15E0 */ addiu  $a2, $zero, 0x7F
/* 15E4 */ addiu  $t5, $t5, %lo(data_88)
/* 15E8 */ addu   $t6, $t4, $t5
/* 15EC */ lhu    $a1, 0x0($t6)
/* 15F0 */ sw     $zero, 0x18($sp)
/* 15F4 */ sw     $zero, 0x14($sp)
/* 15F8 */ sw     $zero, 0x10($sp)
/* 15FC */ lw     $t8, 0x0($t7)
/* 1600 */ or     $a3, $zero, $zero
/* 1604 */ lw     $t9, 0xC($t8)  # gDLL_amsfx[2]
/* 1608 */ jalr   $t9
/* 160C */ nop
/* 1610 */ lw     $v1, 0x0($s4)
/* 1614 */ lw     $gp, 0x38($sp)
/* 1618 */ lw     $a0, 0x104($v1)
/* 161C */ andi   $t0, $a0, 0x1000
.L1620:
/* 1620 */ beqz   $t0, .L1638
/* 1624 */ addiu  $at, $zero, -0x1801
/* 1628 */ and    $t1, $a0, $at
/* 162C */ sw     $t1, 0x104($v1)
/* 1630 */ lw     $t2, 0x0($s4)
/* 1634 */ lw     $a0, 0x104($t2)
.L1638:
/* 1638 */ sll    $t3, $a0, 14
/* 163C */ bgezl  $t3, .L16AC
/* 1640 */ andi   $t7, $a0, 0x4000
/* 1644 */ lw     $t4, 0x0($s0)
/* 1648 */ sw     $zero, 0x10($sp)
/* 164C */ sw     $zero, 0x14($sp)
/* 1650 */ sw     $zero, 0x18($sp)
/* 1654 */ lw     $t5, 0x0($t4)
/* 1658 */ or     $a0, $s3, $zero
/* 165C */ addiu  $a1, $zero, 0x6F9
/* 1660 */ lw     $t9, 0xC($t5)  # gDLL_amsfx[2]
/* 1664 */ addiu  $a2, $zero, 0x7F
/* 1668 */ or     $a3, $zero, $zero
/* 166C */ jalr   $t9
/* 1670 */ nop
/* 1674 */ lw     $gp, 0x38($sp)
/* 1678 */ lw     $t9, GOT_camEnableShakeOffset($gp)
/* 167C */ jalr   $t9
/* 1680 */ nop
/* 1684 */ lw     $gp, 0x38($sp)
/* 1688 */ lwc1   $f10, 0x48($sp)
/* 168C */ lw     $t9, GOT_camSetShake($gp)
/* 1690 */ add.s  $f12, $f10, $f10
/* 1694 */ jalr   $t9
/* 1698 */ nop
/* 169C */ lw     $t6, 0x0($s4)
/* 16A0 */ lw     $gp, 0x38($sp)
/* 16A4 */ lw     $a0, 0x104($t6)
/* 16A8 */ andi   $t7, $a0, 0x4000
.L16AC:
/* 16AC */ beql   $t7, $zero, .L1704
/* 16B0 */ andi   $t4, $a0, 0x8000
/* 16B4 */ lw     $t8, 0x0($s0)
/* 16B8 */ sw     $zero, 0x10($sp)
/* 16BC */ sw     $zero, 0x14($sp)
/* 16C0 */ sw     $zero, 0x18($sp)
/* 16C4 */ lw     $t0, 0x0($t8)
/* 16C8 */ or     $a0, $s3, $zero
/* 16CC */ addiu  $a1, $zero, 0x68B
/* 16D0 */ lw     $t9, 0xC($t0)  # gDLL_amsfx[2]
/* 16D4 */ addiu  $a2, $zero, 0x7F
/* 16D8 */ or     $a3, $zero, $zero
/* 16DC */ jalr   $t9
/* 16E0 */ nop
/* 16E4 */ lw     $v1, 0x0($s4)
/* 16E8 */ lw     $gp, 0x38($sp)
/* 16EC */ lbu    $t1, 0x108($v1)
/* 16F0 */ xori   $t2, $t1, 0x1
/* 16F4 */ sb     $t2, 0x108($v1)
/* 16F8 */ lw     $t3, 0x0($s4)
/* 16FC */ lw     $a0, 0x104($t3)
/* 1700 */ andi   $t4, $a0, 0x8000
.L1704:
/* 1704 */ beql   $t4, $zero, .L175C
/* 1708 */ andi   $t1, $a0, 0x3
/* 170C */ lw     $t5, 0x0($s0)
/* 1710 */ sw     $zero, 0x10($sp)
/* 1714 */ sw     $zero, 0x14($sp)
/* 1718 */ sw     $zero, 0x18($sp)
/* 171C */ lw     $t6, 0x0($t5)
/* 1720 */ or     $a0, $s3, $zero
/* 1724 */ addiu  $a1, $zero, 0x68C
/* 1728 */ lw     $t9, 0xC($t6)  # gDLL_amsfx[2]
/* 172C */ addiu  $a2, $zero, 0x7F
/* 1730 */ or     $a3, $zero, $zero
/* 1734 */ jalr   $t9
/* 1738 */ nop
/* 173C */ lw     $v1, 0x0($s4)
/* 1740 */ lw     $gp, 0x38($sp)
/* 1744 */ lbu    $t7, 0x108($v1)
/* 1748 */ xori   $t8, $t7, 0x1
/* 174C */ sb     $t8, 0x108($v1)
/* 1750 */ lw     $t0, 0x0($s4)
/* 1754 */ lw     $a0, 0x104($t0)
/* 1758 */ andi   $t1, $a0, 0x3
.L175C:
/* 175C */ beql   $t1, $zero, .L17F4
/* 1760 */ lw     $t4, 0x0($s4)
/* 1764 */ lw     $t2, 0x0($s0)
/* 1768 */ sw     $zero, 0x10($sp)
/* 176C */ sw     $zero, 0x14($sp)
/* 1770 */ sw     $zero, 0x18($sp)
/* 1774 */ lw     $t3, 0x0($t2)
/* 1778 */ or     $a0, $s3, $zero
/* 177C */ addiu  $a1, $zero, 0x688
/* 1780 */ lw     $t9, 0xC($t3)  # gDLL_amsfx[2]
/* 1784 */ addiu  $a2, $zero, 0x7F
/* 1788 */ or     $a3, $zero, $zero
/* 178C */ jalr   $t9
/* 1790 */ nop
/* 1794 */ lw     $gp, 0x38($sp)
/* 1798 */ lwc1   $f16, 0x48($sp)
/* 179C */ lw     $at, GOT_ro($gp)
/* 17A0 */ lwc1   $f8, %lo(ro_4C)($at)
/* 17A4 */ c.lt.s $f8, $f16
/* 17A8 */ nop
/* 17AC */ bc1fl  .L17F4
/* 17B0 */ lw     $t4, 0x0($s4)
/* 17B4 */ lw     $t9, GOT_camEnableShakeOffset($gp)
/* 17B8 */ jalr   $t9
/* 17BC */ nop
/* 17C0 */ lw     $gp, 0x38($sp)
/* 17C4 */ lwc1   $f12, 0x48($sp)
/* 17C8 */ lw     $t9, GOT_camSetShake($gp)
/* 17CC */ jalr   $t9
/* 17D0 */ nop
/* 17D4 */ lw     $gp, 0x38($sp)
/* 17D8 */ addiu  $a0, $zero, 0x554
/* 17DC */ addiu  $a1, $zero, 0x1
/* 17E0 */ lw     $t9, GOT_bitTableSet($gp)
/* 17E4 */ jalr   $t9
/* 17E8 */ nop
/* 17EC */ lw     $gp, 0x38($sp)
/* 17F0 */ lw     $t4, 0x0($s4)
.L17F4:
/* 17F4 */ lw     $t5, 0x104($t4)
/* 17F8 */ andi   $t6, $t5, 0xC
/* 17FC */ beql   $t6, $zero, .L1898
/* 1800 */ lw     $t0, 0x0($s4)
/* 1804 */ lw     $t7, 0x0($s0)
/* 1808 */ sw     $zero, 0x10($sp)
/* 180C */ sw     $zero, 0x14($sp)
/* 1810 */ sw     $zero, 0x18($sp)
/* 1814 */ lw     $t8, 0x0($t7)
/* 1818 */ or     $a0, $s3, $zero
/* 181C */ addiu  $a1, $zero, 0x689
/* 1820 */ lw     $t9, 0xC($t8)  # gDLL_amsfx[2]
/* 1824 */ addiu  $a2, $zero, 0x7F
/* 1828 */ or     $a3, $zero, $zero
/* 182C */ jalr   $t9
/* 1830 */ nop
/* 1834 */ lw     $gp, 0x38($sp)
/* 1838 */ lwc1   $f4, 0x48($sp)
/* 183C */ lw     $at, GOT_ro($gp)
/* 1840 */ lwc1   $f18, %lo(ro_50)($at)
/* 1844 */ c.lt.s $f18, $f4
/* 1848 */ nop
/* 184C */ bc1fl  .L1898
/* 1850 */ lw     $t0, 0x0($s4)
/* 1854 */ add.s  $f6, $f4, $f4
/* 1858 */ lw     $t9, GOT_camEnableShakeOffset($gp)
/* 185C */ jalr   $t9
/* 1860 */ swc1   $f6, 0x40($sp)
/* 1864 */ lw     $gp, 0x38($sp)
/* 1868 */ lwc1   $f12, 0x40($sp)
/* 186C */ lw     $t9, GOT_camSetShake($gp)
/* 1870 */ jalr   $t9
/* 1874 */ nop
/* 1878 */ lw     $gp, 0x38($sp)
/* 187C */ addiu  $a0, $zero, 0x554
/* 1880 */ addiu  $a1, $zero, 0x1
/* 1884 */ lw     $t9, GOT_bitTableSet($gp)
/* 1888 */ jalr   $t9
/* 188C */ nop
/* 1890 */ lw     $gp, 0x38($sp)
/* 1894 */ lw     $t0, 0x0($s4)
.L1898:
/* 1898 */ lw     $t1, 0x104($t0)
/* 189C */ andi   $t2, $t1, 0x30
/* 18A0 */ beql   $t2, $zero, .L1944
/* 18A4 */ lw     $v1, 0x0($s4)
/* 18A8 */ lw     $t3, 0x0($s0)
/* 18AC */ sw     $zero, 0x10($sp)
/* 18B0 */ sw     $zero, 0x14($sp)
/* 18B4 */ sw     $zero, 0x18($sp)
/* 18B8 */ lw     $t4, 0x0($t3)
/* 18BC */ or     $a0, $s3, $zero
/* 18C0 */ addiu  $a1, $zero, 0x68A
/* 18C4 */ lw     $t9, 0xC($t4)  # gDLL_amsfx[2]
/* 18C8 */ addiu  $a2, $zero, 0x7F
/* 18CC */ or     $a3, $zero, $zero
/* 18D0 */ jalr   $t9
/* 18D4 */ nop
/* 18D8 */ lw     $gp, 0x38($sp)
/* 18DC */ lwc1   $f8, 0x48($sp)
/* 18E0 */ lw     $at, GOT_ro($gp)
/* 18E4 */ lwc1   $f10, %lo(ro_54)($at)
/* 18E8 */ c.lt.s $f10, $f8
/* 18EC */ nop
/* 18F0 */ bc1fl  .L1944
/* 18F4 */ lw     $v1, 0x0($s4)
/* 18F8 */ lw     $t9, GOT_camEnableShakeOffset($gp)
/* 18FC */ jalr   $t9
/* 1900 */ nop
/* 1904 */ lw     $gp, 0x38($sp)
/* 1908 */ lui    $at, 0x4040
/* 190C */ mtc1   $at, $f16
/* 1910 */ lwc1   $f18, 0x48($sp)
/* 1914 */ lw     $t9, GOT_camSetShake($gp)
/* 1918 */ mul.s  $f12, $f16, $f18
/* 191C */ jalr   $t9
/* 1920 */ nop
/* 1924 */ lw     $gp, 0x38($sp)
/* 1928 */ addiu  $a0, $zero, 0x554
/* 192C */ addiu  $a1, $zero, 0x1
/* 1930 */ lw     $t9, GOT_bitTableSet($gp)
/* 1934 */ jalr   $t9
/* 1938 */ nop
/* 193C */ lw     $gp, 0x38($sp)
/* 1940 */ lw     $v1, 0x0($s4)
.L1944:
/* 1944 */ lw     $a0, 0x104($v1)
/* 1948 */ sll    $t5, $a0, 11
/* 194C */ bltz   $t5, .L1960
/* 1950 */ andi   $t7, $a0, 0x1
/* 1954 */ andi   $t6, $a0, 0x1800
/* 1958 */ b      .L1E7C
/* 195C */ sw     $t6, 0x104($v1)
.L1960:
/* 1960 */ beqz   $t7, .L1A30
/* 1964 */ lui    $at, 0x3F80
/* 1968 */ mtc1   $at, $f4
/* 196C */ lui    $s1, 0x20
/* 1970 */ ori    $s1, $s1, 0x1
/* 1974 */ or     $s0, $zero, $zero
/* 1978 */ lw     $s2, GOT_gDLL_partfx($gp)
/* 197C */ swc1   $f4, 0x12C($v1)
.L1980:
/* 1980 */ lw     $t0, 0x0($s2)
/* 1984 */ addiu  $t8, $zero, -0x1
/* 1988 */ sw     $t8, 0x10($sp)
/* 198C */ sw     $zero, 0x14($sp)
/* 1990 */ lw     $t1, 0x0($t0)
/* 1994 */ lw     $a2, 0x0($s4)
/* 1998 */ or     $a0, $s3, $zero
/* 199C */ lw     $t9, 0x8($t1)  # gDLL_partfx[1]
/* 19A0 */ addiu  $a1, $zero, 0x483
/* 19A4 */ or     $a3, $s1, $zero
/* 19A8 */ jalr   $t9
/* 19AC */ addiu  $a2, $a2, 0x124
/* 19B0 */ lw     $t3, 0x0($s2)
/* 19B4 */ addiu  $t2, $zero, -0x1
/* 19B8 */ sw     $t2, 0x10($sp)
/* 19BC */ sw     $zero, 0x14($sp)
/* 19C0 */ lw     $t4, 0x0($t3)
/* 19C4 */ lw     $a2, 0x0($s4)
/* 19C8 */ lw     $gp, 0x38($sp)
/* 19CC */ lw     $t9, 0x8($t4)  # gDLL_partfx[1]
/* 19D0 */ or     $a0, $s3, $zero
/* 19D4 */ addiu  $a1, $zero, 0x483
/* 19D8 */ or     $a3, $s1, $zero
/* 19DC */ jalr   $t9
/* 19E0 */ addiu  $a2, $a2, 0x124
/* 19E4 */ lw     $t6, 0x0($s2)
/* 19E8 */ addiu  $t5, $zero, -0x1
/* 19EC */ sw     $t5, 0x10($sp)
/* 19F0 */ sw     $zero, 0x14($sp)
/* 19F4 */ lw     $t7, 0x0($t6)
/* 19F8 */ lw     $a2, 0x0($s4)
/* 19FC */ lw     $gp, 0x38($sp)
/* 1A00 */ lw     $t9, 0x8($t7)  # gDLL_partfx[1]
/* 1A04 */ or     $a0, $s3, $zero
/* 1A08 */ addiu  $a1, $zero, 0x484
/* 1A0C */ or     $a3, $s1, $zero
/* 1A10 */ jalr   $t9
/* 1A14 */ addiu  $a2, $a2, 0x124
/* 1A18 */ addiu  $s0, $s0, 0x1
/* 1A1C */ addiu  $at, $zero, 0xA
/* 1A20 */ bne    $s0, $at, .L1980
/* 1A24 */ lw     $gp, 0x38($sp)
/* 1A28 */ lw     $v1, 0x0($s4)
/* 1A2C */ lw     $a0, 0x104($v1)
.L1A30:
/* 1A30 */ lui    $s1, 0x20
/* 1A34 */ andi   $t8, $a0, 0x2
/* 1A38 */ ori    $s1, $s1, 0x1
/* 1A3C */ beqz   $t8, .L1B04
/* 1A40 */ lw     $s2, GOT_gDLL_partfx($gp)
/* 1A44 */ lui    $at, 0x3F80
/* 1A48 */ mtc1   $at, $f6
/* 1A4C */ or     $s0, $zero, $zero
/* 1A50 */ swc1   $f6, 0x144($v1)
.L1A54:
/* 1A54 */ lw     $t1, 0x0($s2)
/* 1A58 */ addiu  $t0, $zero, -0x1
/* 1A5C */ sw     $t0, 0x10($sp)
/* 1A60 */ sw     $zero, 0x14($sp)
/* 1A64 */ lw     $t2, 0x0($t1)
/* 1A68 */ lw     $a2, 0x0($s4)
/* 1A6C */ or     $a0, $s3, $zero
/* 1A70 */ lw     $t9, 0x8($t2)  # gDLL_partfx[1]
/* 1A74 */ addiu  $a1, $zero, 0x483
/* 1A78 */ or     $a3, $s1, $zero
/* 1A7C */ jalr   $t9
/* 1A80 */ addiu  $a2, $a2, 0x13C
/* 1A84 */ lw     $t4, 0x0($s2)
/* 1A88 */ addiu  $t3, $zero, -0x1
/* 1A8C */ sw     $t3, 0x10($sp)
/* 1A90 */ sw     $zero, 0x14($sp)
/* 1A94 */ lw     $t5, 0x0($t4)
/* 1A98 */ lw     $a2, 0x0($s4)
/* 1A9C */ lw     $gp, 0x38($sp)
/* 1AA0 */ lw     $t9, 0x8($t5)  # gDLL_partfx[1]
/* 1AA4 */ or     $a0, $s3, $zero
/* 1AA8 */ addiu  $a1, $zero, 0x483
/* 1AAC */ or     $a3, $s1, $zero
/* 1AB0 */ jalr   $t9
/* 1AB4 */ addiu  $a2, $a2, 0x13C
/* 1AB8 */ lw     $t7, 0x0($s2)
/* 1ABC */ addiu  $t6, $zero, -0x1
/* 1AC0 */ sw     $t6, 0x10($sp)
/* 1AC4 */ sw     $zero, 0x14($sp)
/* 1AC8 */ lw     $t8, 0x0($t7)
/* 1ACC */ lw     $a2, 0x0($s4)
/* 1AD0 */ lw     $gp, 0x38($sp)
/* 1AD4 */ lw     $t9, 0x8($t8)  # gDLL_partfx[1]
/* 1AD8 */ or     $a0, $s3, $zero
/* 1ADC */ addiu  $a1, $zero, 0x484
/* 1AE0 */ or     $a3, $s1, $zero
/* 1AE4 */ jalr   $t9
/* 1AE8 */ addiu  $a2, $a2, 0x13C
/* 1AEC */ addiu  $s0, $s0, 0x1
/* 1AF0 */ addiu  $at, $zero, 0xA
/* 1AF4 */ bne    $s0, $at, .L1A54
/* 1AF8 */ lw     $gp, 0x38($sp)
/* 1AFC */ lw     $v1, 0x0($s4)
/* 1B00 */ lw     $a0, 0x104($v1)
.L1B04:
/* 1B04 */ andi   $t0, $a0, 0x4
/* 1B08 */ beqz   $t0, .L1BCC
/* 1B0C */ lui    $at, 0x3FC0
/* 1B10 */ mtc1   $at, $f10
/* 1B14 */ or     $s0, $zero, $zero
/* 1B18 */ swc1   $f10, 0x12C($v1)
.L1B1C:
/* 1B1C */ lw     $t2, 0x0($s2)
/* 1B20 */ addiu  $t1, $zero, -0x1
/* 1B24 */ sw     $t1, 0x10($sp)
/* 1B28 */ sw     $zero, 0x14($sp)
/* 1B2C */ lw     $t3, 0x0($t2)
/* 1B30 */ lw     $a2, 0x0($s4)
/* 1B34 */ or     $a0, $s3, $zero
/* 1B38 */ lw     $t9, 0x8($t3)  # gDLL_partfx[1]
/* 1B3C */ addiu  $a1, $zero, 0x483
/* 1B40 */ or     $a3, $s1, $zero
/* 1B44 */ jalr   $t9
/* 1B48 */ addiu  $a2, $a2, 0x124
/* 1B4C */ lw     $t5, 0x0($s2)
/* 1B50 */ addiu  $t4, $zero, -0x1
/* 1B54 */ sw     $t4, 0x10($sp)
/* 1B58 */ sw     $zero, 0x14($sp)
/* 1B5C */ lw     $t6, 0x0($t5)
/* 1B60 */ lw     $a2, 0x0($s4)
/* 1B64 */ lw     $gp, 0x38($sp)
/* 1B68 */ lw     $t9, 0x8($t6)  # gDLL_partfx[1]
/* 1B6C */ or     $a0, $s3, $zero
/* 1B70 */ addiu  $a1, $zero, 0x483
/* 1B74 */ or     $a3, $s1, $zero
/* 1B78 */ jalr   $t9
/* 1B7C */ addiu  $a2, $a2, 0x124
/* 1B80 */ lw     $t8, 0x0($s2)
/* 1B84 */ addiu  $t7, $zero, -0x1
/* 1B88 */ sw     $t7, 0x10($sp)
/* 1B8C */ sw     $zero, 0x14($sp)
/* 1B90 */ lw     $t0, 0x0($t8)
/* 1B94 */ lw     $a2, 0x0($s4)
/* 1B98 */ lw     $gp, 0x38($sp)
/* 1B9C */ lw     $t9, 0x8($t0)  # gDLL_partfx[1]
/* 1BA0 */ or     $a0, $s3, $zero
/* 1BA4 */ addiu  $a1, $zero, 0x484
/* 1BA8 */ or     $a3, $s1, $zero
/* 1BAC */ jalr   $t9
/* 1BB0 */ addiu  $a2, $a2, 0x124
/* 1BB4 */ addiu  $s0, $s0, 0x1
/* 1BB8 */ addiu  $at, $zero, 0xD
/* 1BBC */ bne    $s0, $at, .L1B1C
/* 1BC0 */ lw     $gp, 0x38($sp)
/* 1BC4 */ lw     $v1, 0x0($s4)
/* 1BC8 */ lw     $a0, 0x104($v1)
.L1BCC:
/* 1BCC */ andi   $t1, $a0, 0x8
/* 1BD0 */ beqz   $t1, .L1C94
/* 1BD4 */ lui    $at, 0x3FC0
/* 1BD8 */ mtc1   $at, $f8
/* 1BDC */ or     $s0, $zero, $zero
/* 1BE0 */ swc1   $f8, 0x144($v1)
.L1BE4:
/* 1BE4 */ lw     $t3, 0x0($s2)
/* 1BE8 */ addiu  $t2, $zero, -0x1
/* 1BEC */ sw     $t2, 0x10($sp)
/* 1BF0 */ sw     $zero, 0x14($sp)
/* 1BF4 */ lw     $t4, 0x0($t3)
/* 1BF8 */ lw     $a2, 0x0($s4)
/* 1BFC */ or     $a0, $s3, $zero
/* 1C00 */ lw     $t9, 0x8($t4)  # gDLL_partfx[1]
/* 1C04 */ addiu  $a1, $zero, 0x483
/* 1C08 */ or     $a3, $s1, $zero
/* 1C0C */ jalr   $t9
/* 1C10 */ addiu  $a2, $a2, 0x13C
/* 1C14 */ lw     $t6, 0x0($s2)
/* 1C18 */ addiu  $t5, $zero, -0x1
/* 1C1C */ sw     $t5, 0x10($sp)
/* 1C20 */ sw     $zero, 0x14($sp)
/* 1C24 */ lw     $t7, 0x0($t6)
/* 1C28 */ lw     $a2, 0x0($s4)
/* 1C2C */ lw     $gp, 0x38($sp)
/* 1C30 */ lw     $t9, 0x8($t7)  # gDLL_partfx[1]
/* 1C34 */ or     $a0, $s3, $zero
/* 1C38 */ addiu  $a1, $zero, 0x483
/* 1C3C */ or     $a3, $s1, $zero
/* 1C40 */ jalr   $t9
/* 1C44 */ addiu  $a2, $a2, 0x13C
/* 1C48 */ lw     $t0, 0x0($s2)
/* 1C4C */ addiu  $t8, $zero, -0x1
/* 1C50 */ sw     $t8, 0x10($sp)
/* 1C54 */ sw     $zero, 0x14($sp)
/* 1C58 */ lw     $t1, 0x0($t0)
/* 1C5C */ lw     $a2, 0x0($s4)
/* 1C60 */ lw     $gp, 0x38($sp)
/* 1C64 */ lw     $t9, 0x8($t1)  # gDLL_partfx[1]
/* 1C68 */ or     $a0, $s3, $zero
/* 1C6C */ addiu  $a1, $zero, 0x484
/* 1C70 */ or     $a3, $s1, $zero
/* 1C74 */ jalr   $t9
/* 1C78 */ addiu  $a2, $a2, 0x13C
/* 1C7C */ addiu  $s0, $s0, 0x1
/* 1C80 */ addiu  $at, $zero, 0xD
/* 1C84 */ bne    $s0, $at, .L1BE4
/* 1C88 */ lw     $gp, 0x38($sp)
/* 1C8C */ lw     $v1, 0x0($s4)
/* 1C90 */ lw     $a0, 0x104($v1)
.L1C94:
/* 1C94 */ andi   $t2, $a0, 0x10
/* 1C98 */ beqz   $t2, .L1D5C
/* 1C9C */ lui    $at, 0x4000
/* 1CA0 */ mtc1   $at, $f16
/* 1CA4 */ or     $s0, $zero, $zero
/* 1CA8 */ swc1   $f16, 0x12C($v1)
.L1CAC:
/* 1CAC */ lw     $t4, 0x0($s2)
/* 1CB0 */ addiu  $t3, $zero, -0x1
/* 1CB4 */ sw     $t3, 0x10($sp)
/* 1CB8 */ sw     $zero, 0x14($sp)
/* 1CBC */ lw     $t5, 0x0($t4)
/* 1CC0 */ lw     $a2, 0x0($s4)
/* 1CC4 */ or     $a0, $s3, $zero
/* 1CC8 */ lw     $t9, 0x8($t5)  # gDLL_partfx[1]
/* 1CCC */ addiu  $a1, $zero, 0x483
/* 1CD0 */ or     $a3, $s1, $zero
/* 1CD4 */ jalr   $t9
/* 1CD8 */ addiu  $a2, $a2, 0x124
/* 1CDC */ lw     $t7, 0x0($s2)
/* 1CE0 */ addiu  $t6, $zero, -0x1
/* 1CE4 */ sw     $t6, 0x10($sp)
/* 1CE8 */ sw     $zero, 0x14($sp)
/* 1CEC */ lw     $t8, 0x0($t7)
/* 1CF0 */ lw     $a2, 0x0($s4)
/* 1CF4 */ lw     $gp, 0x38($sp)
/* 1CF8 */ lw     $t9, 0x8($t8)  # gDLL_partfx[1]
/* 1CFC */ or     $a0, $s3, $zero
/* 1D00 */ addiu  $a1, $zero, 0x483
/* 1D04 */ or     $a3, $s1, $zero
/* 1D08 */ jalr   $t9
/* 1D0C */ addiu  $a2, $a2, 0x124
/* 1D10 */ lw     $t1, 0x0($s2)
/* 1D14 */ addiu  $t0, $zero, -0x1
/* 1D18 */ sw     $t0, 0x10($sp)
/* 1D1C */ sw     $zero, 0x14($sp)
/* 1D20 */ lw     $t2, 0x0($t1)
/* 1D24 */ lw     $a2, 0x0($s4)
/* 1D28 */ lw     $gp, 0x38($sp)
/* 1D2C */ lw     $t9, 0x8($t2)  # gDLL_partfx[1]
/* 1D30 */ or     $a0, $s3, $zero
/* 1D34 */ addiu  $a1, $zero, 0x484
/* 1D38 */ or     $a3, $s1, $zero
/* 1D3C */ jalr   $t9
/* 1D40 */ addiu  $a2, $a2, 0x124
/* 1D44 */ addiu  $s0, $s0, 0x1
/* 1D48 */ addiu  $at, $zero, 0x10
/* 1D4C */ bne    $s0, $at, .L1CAC
/* 1D50 */ lw     $gp, 0x38($sp)
/* 1D54 */ lw     $v1, 0x0($s4)
/* 1D58 */ lw     $a0, 0x104($v1)
.L1D5C:
/* 1D5C */ andi   $t3, $a0, 0x20
/* 1D60 */ beqz   $t3, .L1E28
/* 1D64 */ lui    $at, 0x4000
/* 1D68 */ mtc1   $at, $f18
/* 1D6C */ or     $s0, $zero, $zero
/* 1D70 */ swc1   $f18, 0x144($v1)
.L1D74:
/* 1D74 */ lw     $t5, 0x0($s2)
/* 1D78 */ addiu  $t4, $zero, -0x1
/* 1D7C */ sw     $t4, 0x10($sp)
/* 1D80 */ sw     $zero, 0x14($sp)
/* 1D84 */ lw     $t6, 0x0($t5)
/* 1D88 */ lw     $a2, 0x0($s4)
/* 1D8C */ or     $a0, $s3, $zero
/* 1D90 */ lw     $t9, 0x8($t6)  # gDLL_partfx[1]
/* 1D94 */ addiu  $a1, $zero, 0x483
/* 1D98 */ or     $a3, $s1, $zero
/* 1D9C */ jalr   $t9
/* 1DA0 */ addiu  $a2, $a2, 0x13C
/* 1DA4 */ lw     $t8, 0x0($s2)
/* 1DA8 */ addiu  $t7, $zero, -0x1
/* 1DAC */ sw     $t7, 0x10($sp)
/* 1DB0 */ sw     $zero, 0x14($sp)
/* 1DB4 */ lw     $t0, 0x0($t8)
/* 1DB8 */ lw     $a2, 0x0($s4)
/* 1DBC */ lw     $gp, 0x38($sp)
/* 1DC0 */ lw     $t9, 0x8($t0)  # gDLL_partfx[1]
/* 1DC4 */ or     $a0, $s3, $zero
/* 1DC8 */ addiu  $a1, $zero, 0x483
/* 1DCC */ or     $a3, $s1, $zero
/* 1DD0 */ jalr   $t9
/* 1DD4 */ addiu  $a2, $a2, 0x13C
/* 1DD8 */ lw     $t2, 0x0($s2)
/* 1DDC */ addiu  $t1, $zero, -0x1
/* 1DE0 */ sw     $t1, 0x10($sp)
/* 1DE4 */ sw     $zero, 0x14($sp)
/* 1DE8 */ lw     $t3, 0x0($t2)
/* 1DEC */ lw     $a2, 0x0($s4)
/* 1DF0 */ lw     $gp, 0x38($sp)
/* 1DF4 */ lw     $t9, 0x8($t3)  # gDLL_partfx[1]
/* 1DF8 */ or     $a0, $s3, $zero
/* 1DFC */ addiu  $a1, $zero, 0x484
/* 1E00 */ or     $a3, $s1, $zero
/* 1E04 */ jalr   $t9
/* 1E08 */ addiu  $a2, $a2, 0x13C
/* 1E0C */ addiu  $s0, $s0, 0x1
/* 1E10 */ addiu  $at, $zero, 0x10
/* 1E14 */ bne    $s0, $at, .L1D74
/* 1E18 */ lw     $gp, 0x38($sp)
/* 1E1C */ lw     $v1, GOT_bss($gp)
/* 1E20 */ lw     $v1, %lo(bss_5C)($v1)
/* 1E24 */ lw     $a0, 0x104($v1)
.L1E28:
/* 1E28 */ andi   $t4, $a0, 0x800
/* 1E2C */ beqz   $t4, .L1E74
/* 1E30 */ addiu  $t5, $zero, -0x1
/* 1E34 */ lw     $t7, 0x0($s2)
/* 1E38 */ addiu  $t6, $v1, 0x16C
/* 1E3C */ sw     $t6, 0x14($sp)
/* 1E40 */ sw     $t5, 0x10($sp)
/* 1E44 */ lw     $t8, 0x0($t7)
/* 1E48 */ or     $a0, $s3, $zero
/* 1E4C */ addiu  $a1, $zero, 0x487
/* 1E50 */ lw     $t9, 0x8($t8)  # gDLL_partfx[1]
/* 1E54 */ addiu  $a2, $v1, 0x10C
/* 1E58 */ or     $a3, $s1, $zero
/* 1E5C */ jalr   $t9
/* 1E60 */ nop
/* 1E64 */ lw     $gp, 0x38($sp)
/* 1E68 */ lw     $v1, GOT_bss($gp)
/* 1E6C */ lw     $v1, %lo(bss_5C)($v1)
/* 1E70 */ lw     $a0, 0x104($v1)
.L1E74:
/* 1E74 */ andi   $t0, $a0, 0x1800
/* 1E78 */ sw     $t0, 0x104($v1)
.L1E7C:
/* 1E7C */ lw     $ra, 0x3C($sp)
/* 1E80 */ lw     $s0, 0x24($sp)
/* 1E84 */ lw     $s1, 0x28($sp)
/* 1E88 */ lw     $s2, 0x2C($sp)
/* 1E8C */ lw     $s3, 0x30($sp)
/* 1E90 */ lw     $s4, 0x34($sp)
/* 1E94 */ jr     $ra
/* 1E98 */ addiu  $sp, $sp, 0x50

# if animation event n came, clears it and sets the given effect bit
glabel KT_Rex_takeAnimEvent
/* 1E9C */ lui    $gp, 0x0
/* 1EA0 */ ori    $gp, $gp, 0x0
/* 1EA4 */ nop
/* 1EA8 */ lw     $v1, GOT_bss($gp)
/* 1EAC */ addiu  $t6, $zero, 0x1
/* 1EB0 */ sllv   $v0, $t6, $a0
/* 1EB4 */ lw     $v1, %lo(bss_58)($v1)
/* 1EB8 */ not    $t8, $v0
/* 1EBC */ lw     $a2, 0x308($v1)
/* 1EC0 */ and    $t7, $a2, $v0
/* 1EC4 */ beqz   $t7, .L1EE8
/* 1EC8 */ nop
/* 1ECC */ lw     $a0, GOT_bss($gp)
/* 1ED0 */ and    $t9, $a2, $t8
/* 1ED4 */ sw     $t9, 0x308($v1)
/* 1ED8 */ lw     $a0, %lo(bss_5C)($a0)
/* 1EDC */ lw     $t0, 0x104($a0)
/* 1EE0 */ or     $t1, $t0, $a1
/* 1EE4 */ sw     $t1, 0x104($a0)
.L1EE8:
/* 1EE8 */ jr     $ra
/* 1EEC */ nop

# only counts when stunned and hit sphere 2 or 3 is struck, else sparks and a clank
glabel KT_Rex_checkHits
/* 1EF0 */ lui    $gp, 0x0
/* 1EF4 */ ori    $gp, $gp, 0x0
/* 1EF8 */ nop
/* 1EFC */ addiu  $sp, $sp, -0x68
/* 1F00 */ sw     $s0, 0x24($sp)
/* 1F04 */ mtc1   $zero, $f12
/* 1F08 */ or     $s0, $a0, $zero
/* 1F0C */ sw     $ra, 0x2C($sp)
/* 1F10 */ sw     $gp, 0x28($sp)
/* 1F14 */ sw     $a1, 0x6C($sp)
/* 1F18 */ lw     $t7, GOT_data($gp)
/* 1F1C */ lw     $v0, 0xB8($s0)
/* 1F20 */ addiu  $t6, $sp, 0x3C
/* 1F24 */ addiu  $t7, $t7, %lo(data_EC)
/* 1F28 */ lw     $at, 0x0($t7)
/* 1F2C */ lw     $t2, 0x4($t7)
/* 1F30 */ or     $a0, $s0, $zero
/* 1F34 */ sw     $at, 0x0($t6)
/* 1F38 */ sw     $t2, 0x4($t6)
/* 1F3C */ lw     $t2, 0xC($t7)
/* 1F40 */ lw     $at, 0x8($t7)
/* 1F44 */ sw     $t2, 0xC($t6)
/* 1F48 */ sw     $at, 0x8($t6)
/* 1F4C */ lwc1   $f0, 0x3E8($v0)
/* 1F50 */ c.lt.s $f12, $f0
/* 1F54 */ nop
/* 1F58 */ bc1f   .L1FC4
/* 1F5C */ nop
/* 1F60 */ lw     $at, GOT_D_8008C958($gp)
/* 1F64 */ lwc1   $f2, 0x3EC($v0)
/* 1F68 */ lwc1   $f4, 0x0($at)
/* 1F6C */ lui    $at, 0x42F0
/* 1F70 */ mul.s  $f6, $f4, $f2
/* 1F74 */ add.s  $f8, $f0, $f6
/* 1F78 */ swc1   $f8, 0x3E8($v0)
/* 1F7C */ lwc1   $f0, 0x3E8($v0)
/* 1F80 */ c.lt.s $f0, $f12
/* 1F84 */ nop
/* 1F88 */ bc1fl  .L1F9C
/* 1F8C */ mtc1   $at, $f12
/* 1F90 */ b      .L1FC4
/* 1F94 */ swc1   $f12, 0x3E8($v0)
/* 1F98 */ mtc1   $at, $f12
.L1F9C:
/* 1F9C */ nop
/* 1FA0 */ c.lt.s $f12, $f0
/* 1FA4 */ nop
/* 1FA8 */ bc1f   .L1FC4
/* 1FAC */ nop
/* 1FB0 */ sub.s  $f10, $f0, $f12
/* 1FB4 */ neg.s  $f18, $f2
/* 1FB8 */ sub.s  $f16, $f12, $f10
/* 1FBC */ swc1   $f18, 0x3EC($v0)
/* 1FC0 */ swc1   $f16, 0x3E8($v0)
.L1FC4:
/* 1FC4 */ lw     $t9, GOT_objGetHit($gp)
/* 1FC8 */ addiu  $a1, $sp, 0x54
/* 1FCC */ addiu  $a2, $sp, 0x5C
/* 1FD0 */ jalr   $t9
/* 1FD4 */ addiu  $a3, $sp, 0x58
/* 1FD8 */ lw     $gp, 0x28($sp)
/* 1FDC */ beqz   $v0, .L23D8
/* 1FE0 */ sw     $v0, 0x60($sp)
/* 1FE4 */ lb     $t4, 0xAD($s0)
/* 1FE8 */ lw     $t3, 0x7C($s0)
/* 1FEC */ lw     $t8, 0x6C($sp)
/* 1FF0 */ sll    $t5, $t4, 2
/* 1FF4 */ addu   $t9, $t3, $t5
/* 1FF8 */ lb     $t6, 0x348($t8)
/* 1FFC */ lw     $t0, 0x0($t9)
/* 2000 */ lw     $v0, 0x5C($sp)
/* 2004 */ beqz   $t6, .L21C4
/* 2008 */ lw     $t1, 0x24($t0)
/* 200C */ addiu  $at, $zero, 0x3
/* 2010 */ beq    $v0, $at, .L2024
/* 2014 */ lw     $t7, 0x5C($sp)
/* 2018 */ addiu  $at, $zero, 0x2
/* 201C */ bne    $v0, $at, .L21C4
/* 2020 */ nop
.L2024:
/* 2024 */ lw     $at, GOT_D_80092A70($gp)
/* 2028 */ sll    $t2, $t7, 4
/* 202C */ addu   $v1, $t1, $t2
/* 2030 */ lwc1   $f4, 0x4($v1)
/* 2034 */ lwc1   $f6, 0x0($at)
/* 2038 */ lw     $at, GOT_bss($gp)
/* 203C */ lw     $t4, GOT_gDLL_amsfx($gp)
/* 2040 */ add.s  $f8, $f4, $f6
/* 2044 */ lw     $a1, GOT_data($gp)
/* 2048 */ lw     $t4, 0x0($t4)
/* 204C */ or     $a0, $s0, $zero
/* 2050 */ swc1   $f8, %lo(bss_6C)($at)
/* 2054 */ lwc1   $f10, 0x8($v1)
/* 2058 */ lw     $at, GOT_bss($gp)
/* 205C */ addiu  $a2, $zero, 0x7F
/* 2060 */ or     $a3, $zero, $zero
/* 2064 */ swc1   $f10, %lo(bss_70)($at)
/* 2068 */ lw     $at, GOT_D_80092A74($gp)
/* 206C */ lwc1   $f16, 0xC($v1)
/* 2070 */ sw     $zero, 0x18($sp)
/* 2074 */ lwc1   $f18, 0x0($at)
/* 2078 */ lw     $at, GOT_bss($gp)
/* 207C */ sw     $zero, 0x14($sp)
/* 2080 */ add.s  $f4, $f16, $f18
/* 2084 */ sw     $zero, 0x10($sp)
/* 2088 */ lhu    $a1, %lo(data_8C)($a1)
/* 208C */ swc1   $f4, %lo(bss_74)($at)
/* 2090 */ lw     $t3, 0x0($t4)
/* 2094 */ lw     $t9, 0xC($t3)  # gDLL_amsfx[2]
/* 2098 */ jalr   $t9
/* 209C */ nop
/* 20A0 */ lw     $gp, 0x28($sp)
/* 20A4 */ sw     $zero, 0x10($sp)
/* 20A8 */ sw     $zero, 0x14($sp)
/* 20AC */ lw     $t5, GOT_gDLL_amsfx($gp)
/* 20B0 */ sw     $zero, 0x18($sp)
/* 20B4 */ or     $a0, $s0, $zero
/* 20B8 */ lw     $t5, 0x0($t5)
/* 20BC */ addiu  $a1, $zero, 0x693
/* 20C0 */ addiu  $a2, $zero, 0x7F
/* 20C4 */ lw     $t8, 0x0($t5)
/* 20C8 */ or     $a3, $zero, $zero
/* 20CC */ lw     $t9, 0xC($t8)  # gDLL_amsfx[2]
/* 20D0 */ jalr   $t9
/* 20D4 */ nop
/* 20D8 */ lw     $gp, 0x28($sp)
/* 20DC */ addiu  $a0, $zero, 0x2
/* 20E0 */ or     $a1, $zero, $zero
/* 20E4 */ lw     $t6, GOT_gDLL_camcontrol($gp)
/* 20E8 */ lw     $t6, 0x0($t6)
/* 20EC */ lw     $t7, 0x0($t6)
/* 20F0 */ lw     $t9, 0x24($t7)  # gDLL_camcontrol[8]
/* 20F4 */ jalr   $t9
/* 20F8 */ nop
/* 20FC */ lw     $gp, 0x28($sp)
/* 2100 */ addiu  $t2, $zero, -0x1
/* 2104 */ sw     $t2, 0x10($sp)
/* 2108 */ lw     $t4, GOT_gDLL_partfx($gp)
/* 210C */ sw     $zero, 0x14($sp)
/* 2110 */ lw     $a2, GOT_bss($gp)
/* 2114 */ lw     $t4, 0x0($t4)
/* 2118 */ lui    $a3, 0x20
/* 211C */ ori    $a3, $a3, 0x1
/* 2120 */ lw     $t3, 0x0($t4)
/* 2124 */ or     $a0, $s0, $zero
/* 2128 */ addiu  $a1, $zero, 0x4B2
/* 212C */ lw     $t9, 0x8($t3)  # gDLL_partfx[1]
/* 2130 */ addiu  $a2, $a2, %lo(bss_60)
/* 2134 */ jalr   $t9
/* 2138 */ nop
/* 213C */ lw     $gp, 0x28($sp)
/* 2140 */ addiu  $t5, $zero, -0x1
/* 2144 */ sw     $t5, 0x10($sp)
/* 2148 */ lw     $t8, GOT_gDLL_partfx($gp)
/* 214C */ sw     $zero, 0x14($sp)
/* 2150 */ lw     $a2, GOT_bss($gp)
/* 2154 */ lw     $t8, 0x0($t8)
/* 2158 */ lui    $a3, 0x20
/* 215C */ ori    $a3, $a3, 0x1
/* 2160 */ lw     $t6, 0x0($t8)
/* 2164 */ or     $a0, $s0, $zero
/* 2168 */ addiu  $a1, $zero, 0x4B3
/* 216C */ lw     $t9, 0x8($t6)  # gDLL_partfx[1]
/* 2170 */ addiu  $a2, $a2, %lo(bss_60)
/* 2174 */ jalr   $t9
/* 2178 */ nop
/* 217C */ lw     $gp, 0x28($sp)
/* 2180 */ lw     $a1, 0x6C($sp)
/* 2184 */ lw     $a0, GOT_bss($gp)
/* 2188 */ addiu  $a0, $a0, %lo(bss_5C)
/* 218C */ lw     $v1, 0x0($a0)
/* 2190 */ lhu    $t7, 0xFA($v1)
/* 2194 */ andi   $t2, $t7, 0xFFEF
/* 2198 */ sh     $t2, 0xFA($v1)
/* 219C */ lw     $v1, 0x0($a0)
/* 21A0 */ lhu    $t4, 0xFA($v1)
/* 21A4 */ ori    $t3, $t4, 0x8
/* 21A8 */ sh     $t3, 0xFA($v1)
/* 21AC */ lb     $t8, 0x348($a1)
/* 21B0 */ lw     $t5, 0x60($sp)
/* 21B4 */ addiu  $t6, $t8, -0x1
/* 21B8 */ sb     $t6, 0x348($a1)
/* 21BC */ b      .L23A8
/* 21C0 */ sb     $t5, 0x343($a1)
.L21C4:
/* 21C4 */ lw     $t9, GOT_mathRnd($gp)
/* 21C8 */ or     $a0, $zero, $zero
/* 21CC */ addiu  $a1, $zero, 0x1
/* 21D0 */ jalr   $t9
/* 21D4 */ nop
/* 21D8 */ lw     $gp, 0x28($sp)
/* 21DC */ sll    $t9, $v0, 1
/* 21E0 */ or     $a0, $s0, $zero
/* 21E4 */ lw     $t7, GOT_data($gp)
/* 21E8 */ lw     $t4, GOT_gDLL_amsfx($gp)
/* 21EC */ addiu  $a2, $zero, 0x7F
/* 21F0 */ addiu  $t7, $t7, %lo(data_90)
/* 21F4 */ addu   $t2, $t9, $t7
/* 21F8 */ lhu    $a1, 0x0($t2)
/* 21FC */ lw     $t4, 0x0($t4)
/* 2200 */ sw     $zero, 0x18($sp)
/* 2204 */ sw     $zero, 0x14($sp)
/* 2208 */ sw     $zero, 0x10($sp)
/* 220C */ lw     $t3, 0x0($t4)
/* 2210 */ or     $a3, $zero, $zero
/* 2214 */ lw     $t9, 0xC($t3)  # gDLL_amsfx[2]
/* 2218 */ jalr   $t9
/* 221C */ nop
/* 2220 */ lb     $t8, 0xAD($s0)
/* 2224 */ lw     $t5, 0x7C($s0)
/* 2228 */ lw     $gp, 0x28($sp)
/* 222C */ sll    $t6, $t8, 2
/* 2230 */ addu   $t7, $t5, $t6
/* 2234 */ lw     $t0, 0x0($t7)
/* 2238 */ lw     $t2, 0x5C($sp)
/* 223C */ lw     $at, GOT_D_80092A70($gp)
/* 2240 */ lw     $t1, 0x24($t0)
/* 2244 */ sll    $t4, $t2, 4
/* 2248 */ lwc1   $f8, 0x0($at)
/* 224C */ addu   $v1, $t1, $t4
/* 2250 */ lwc1   $f6, 0x4($v1)
/* 2254 */ lw     $at, GOT_bss($gp)
/* 2258 */ lw     $t9, GOT_gDLL_partfx($gp)
/* 225C */ add.s  $f10, $f6, $f8
/* 2260 */ addiu  $t3, $zero, -0x1
/* 2264 */ lw     $t9, 0x0($t9)
/* 2268 */ lw     $a2, GOT_bss($gp)
/* 226C */ swc1   $f10, %lo(bss_6C)($at)
/* 2270 */ lwc1   $f16, 0x8($v1)
/* 2274 */ lw     $at, GOT_bss($gp)
/* 2278 */ lui    $a3, 0x20
/* 227C */ ori    $a3, $a3, 0x1
/* 2280 */ swc1   $f16, %lo(bss_70)($at)
/* 2284 */ lw     $at, GOT_D_80092A74($gp)
/* 2288 */ lwc1   $f18, 0xC($v1)
/* 228C */ sw     $zero, 0x14($sp)
/* 2290 */ lwc1   $f4, 0x0($at)
/* 2294 */ lw     $at, GOT_bss($gp)
/* 2298 */ sw     $t3, 0x10($sp)
/* 229C */ add.s  $f6, $f18, $f4
/* 22A0 */ or     $a0, $s0, $zero
/* 22A4 */ addiu  $a1, $zero, 0x328
/* 22A8 */ addiu  $a2, $a2, %lo(bss_60)
/* 22AC */ swc1   $f6, %lo(bss_74)($at)
/* 22B0 */ lw     $t8, 0x0($t9)
/* 22B4 */ lw     $t9, 0x8($t8)  # gDLL_partfx[1]
/* 22B8 */ jalr   $t9
/* 22BC */ nop
/* 22C0 */ lw     $gp, 0x28($sp)
/* 22C4 */ lwc1   $f10, 0x18($s0)
/* 22C8 */ or     $a0, $zero, $zero
/* 22CC */ lw     $at, GOT_bss($gp)
/* 22D0 */ lw     $t9, GOT_mathRnd($gp)
/* 22D4 */ addiu  $a1, $zero, 0x9B
/* 22D8 */ lwc1   $f8, %lo(bss_6C)($at)
/* 22DC */ sub.s  $f16, $f8, $f10
/* 22E0 */ swc1   $f16, %lo(bss_6C)($at)
/* 22E4 */ lw     $at, GOT_bss($gp)
/* 22E8 */ lwc1   $f4, 0x1C($s0)
/* 22EC */ lwc1   $f18, %lo(bss_70)($at)
/* 22F0 */ sub.s  $f6, $f18, $f4
/* 22F4 */ swc1   $f6, %lo(bss_70)($at)
/* 22F8 */ lw     $at, GOT_bss($gp)
/* 22FC */ lwc1   $f10, 0x20($s0)
/* 2300 */ lwc1   $f8, %lo(bss_74)($at)
/* 2304 */ sub.s  $f16, $f8, $f10
/* 2308 */ swc1   $f16, %lo(bss_74)($at)
/* 230C */ lui    $at, 0x3F80
/* 2310 */ mtc1   $at, $f18
/* 2314 */ lw     $at, GOT_bss($gp)
/* 2318 */ swc1   $f18, %lo(bss_68)($at)
/* 231C */ lw     $at, GOT_bss($gp)
/* 2320 */ sh     $zero, %lo(bss_60)($at)
/* 2324 */ lw     $at, GOT_bss($gp)
/* 2328 */ sh     $zero, %lo(bss_62)($at)
/* 232C */ lw     $at, GOT_bss($gp)
/* 2330 */ jalr   $t9
/* 2334 */ sh     $zero, %lo(bss_64)($at)
/* 2338 */ lw     $gp, 0x28($sp)
/* 233C */ lw     $t5, 0x40($sp)
/* 2340 */ or     $a0, $zero, $zero
/* 2344 */ lw     $t9, GOT_mathRnd($gp)
/* 2348 */ addu   $t6, $t5, $v0
/* 234C */ sw     $t6, 0x40($sp)
/* 2350 */ jalr   $t9
/* 2354 */ addiu  $a1, $zero, 0x9B
/* 2358 */ lw     $gp, 0x28($sp)
/* 235C */ lw     $t7, 0x44($sp)
/* 2360 */ addiu  $t4, $zero, -0x1
/* 2364 */ lw     $t8, GOT_data($gp)
/* 2368 */ addiu  $t3, $sp, 0x3C
/* 236C */ addu   $t2, $t7, $v0
/* 2370 */ lw     $t8, %lo(data_E4)($t8)
/* 2374 */ sw     $t2, 0x44($sp)
/* 2378 */ sw     $t3, 0x14($sp)
/* 237C */ sw     $t4, 0x10($sp)
/* 2380 */ lw     $t9, 0x0($t8)
/* 2384 */ lw     $a2, GOT_bss($gp)
/* 2388 */ or     $a0, $s0, $zero
/* 238C */ lw     $t9, 0x4($t9)
/* 2390 */ or     $a1, $zero, $zero
/* 2394 */ addiu  $a3, $zero, 0x1
/* 2398 */ jalr   $t9
/* 239C */ addiu  $a2, $a2, %lo(bss_60)
/* 23A0 */ lw     $gp, 0x28($sp)
/* 23A4 */ lw     $a1, 0x6C($sp)
.L23A8:
/* 23A8 */ lb     $t5, 0x348($a1)
/* 23AC */ or     $a2, $s0, $zero
/* 23B0 */ or     $a3, $zero, $zero
/* 23B4 */ bgtz   $t5, .L23C0
/* 23B8 */ nop
/* 23BC */ sb     $zero, 0x348($a1)
.L23C0:
/* 23C0 */ lw     $t9, GOT_objSendMessage($gp)
/* 23C4 */ lui    $a1, 0xE
/* 23C8 */ ori    $a1, $a1, 0x1
/* 23CC */ jalr   $t9
/* 23D0 */ lw     $a0, 0x54($sp)
/* 23D4 */ lw     $gp, 0x28($sp)
.L23D8:
/* 23D8 */ lw     $ra, 0x2C($sp)
/* 23DC */ lw     $s0, 0x24($sp)
/* 23E0 */ addiu  $sp, $sp, 0x68
/* 23E4 */ jr     $ra
/* 23E8 */ nop

# movement 0, animation 0
glabel KT_Rex_stateStand
/* 23EC */ lui    $gp, 0x0
/* 23F0 */ ori    $gp, $gp, 0x0
/* 23F4 */ nop
/* 23F8 */ addiu  $sp, $sp, -0x20
/* 23FC */ sw     $ra, 0x1C($sp)
/* 2400 */ sw     $gp, 0x18($sp)
/* 2404 */ sw     $a1, 0x24($sp)
/* 2408 */ sw     $a2, 0x28($sp)
/* 240C */ lw     $t6, 0x24($sp)
/* 2410 */ lb     $t7, 0x272($t6)
/* 2414 */ beqz   $t7, .L2434
/* 2418 */ nop
/* 241C */ lw     $t9, GOT_objSetAnim($gp)
/* 2420 */ or     $a1, $zero, $zero
/* 2424 */ addiu  $a2, $zero, 0x0
/* 2428 */ jalr   $t9
/* 242C */ or     $a3, $zero, $zero
/* 2430 */ lw     $gp, 0x18($sp)
.L2434:
/* 2434 */ lw     $at, GOT_ro($gp)
/* 2438 */ lw     $t8, 0x24($sp)
/* 243C */ or     $v0, $zero, $zero
/* 2440 */ lwc1   $f4, %lo(ro_58)($at)
/* 2444 */ swc1   $f4, 0x298($t8)
/* 2448 */ lw     $ra, 0x1C($sp)
/* 244C */ jr     $ra
/* 2450 */ addiu  $sp, $sp, 0x20

# movement 1, animation 1, 2 or 3 by gait; follows the point on the side
glabel KT_Rex_stateWalk
/* 2454 */ lui    $gp, 0x0
/* 2458 */ ori    $gp, $gp, 0x0
/* 245C */ nop
/* 2460 */ addiu  $sp, $sp, -0x28
/* 2464 */ sw     $s0, 0x18($sp)
/* 2468 */ or     $s0, $a0, $zero
/* 246C */ sw     $ra, 0x24($sp)
/* 2470 */ sw     $gp, 0x20($sp)
/* 2474 */ sw     $s1, 0x1C($sp)
/* 2478 */ sw     $a1, 0x2C($sp)
/* 247C */ sw     $a2, 0x30($sp)
/* 2480 */ lw     $t6, 0x2C($sp)
/* 2484 */ lb     $t7, 0x272($t6)
/* 2488 */ beqz   $t7, .L24E0
/* 248C */ nop
/* 2490 */ lw     $s1, GOT_bss($gp)
/* 2494 */ lw     $t1, GOT_data($gp)
/* 2498 */ or     $a0, $s0, $zero
/* 249C */ addiu  $s1, $s1, %lo(bss_5C)
/* 24A0 */ lw     $t8, 0x0($s1)
/* 24A4 */ addiu  $t1, $t1, %lo(data_10)
/* 24A8 */ addiu  $a2, $zero, 0x0
/* 24AC */ lbu    $t9, 0xFC($t8)
/* 24B0 */ or     $a3, $zero, $zero
/* 24B4 */ sll    $t0, $t9, 1
/* 24B8 */ lw     $t9, GOT_objSetAnim($gp)
/* 24BC */ addu   $t2, $t0, $t1
/* 24C0 */ lh     $a1, 0x0($t2)
/* 24C4 */ jalr   $t9
/* 24C8 */ nop
/* 24CC */ lw     $v0, 0x2C($sp)
/* 24D0 */ mtc1   $zero, $f0
/* 24D4 */ lw     $gp, 0x20($sp)
/* 24D8 */ swc1   $f0, 0x278($v0)
/* 24DC */ swc1   $f0, 0x27C($v0)
.L24E0:
/* 24E0 */ lw     $s1, GOT_bss($gp)
/* 24E4 */ lw     $t6, GOT_data($gp)
/* 24E8 */ lw     $t9, GOT_text($gp)
/* 24EC */ addiu  $s1, $s1, %lo(bss_5C)
/* 24F0 */ lw     $t3, 0x0($s1)
/* 24F4 */ addiu  $t6, $t6, %lo(data_2C)
/* 24F8 */ addiu  $t9, $t9, %lo(KT_Rex_takeAnimEvent)
/* 24FC */ lbu    $t4, 0xFC($t3)
/* 2500 */ addiu  $a0, $zero, 0x2
/* 2504 */ sll    $t5, $t4, 1
/* 2508 */ addu   $t7, $t5, $t6
/* 250C */ jalr   $t9
/* 2510 */ lhu    $a1, 0x0($t7)
/* 2514 */ lw     $t8, 0x0($s1)
/* 2518 */ lw     $gp, 0x20($sp)
/* 251C */ addiu  $a0, $zero, 0x1
/* 2520 */ lbu    $t9, 0xFC($t8)
/* 2524 */ lw     $t1, GOT_data($gp)
/* 2528 */ sll    $t0, $t9, 1
/* 252C */ lw     $t9, GOT_text($gp)
/* 2530 */ addiu  $t1, $t1, %lo(data_34)
/* 2534 */ addu   $t2, $t0, $t1
/* 2538 */ addiu  $t9, $t9, %lo(KT_Rex_takeAnimEvent)
/* 253C */ jalr   $t9
/* 2540 */ lhu    $a1, 0x0($t2)
/* 2544 */ lw     $v0, 0x0($s1)
/* 2548 */ lw     $gp, 0x20($sp)
/* 254C */ lbu    $t3, 0x108($v0)
/* 2550 */ beql   $t3, $zero, .L2578
/* 2554 */ lbu    $t8, 0xFC($v0)
/* 2558 */ lbu    $t4, 0xFC($v0)
/* 255C */ lw     $t6, GOT_data($gp)
/* 2560 */ sll    $t5, $t4, 1
/* 2564 */ addiu  $t6, $t6, %lo(data_3C)
/* 2568 */ addu   $t7, $t5, $t6
/* 256C */ b      .L258C
/* 2570 */ lhu    $a1, 0x0($t7)
/* 2574 */ lbu    $t8, 0xFC($v0)
.L2578:
/* 2578 */ lw     $t0, GOT_data($gp)
/* 257C */ sll    $t9, $t8, 1
/* 2580 */ addiu  $t0, $t0, %lo(data_44)
/* 2584 */ addu   $t1, $t9, $t0
/* 2588 */ lhu    $a1, 0x0($t1)
.L258C:
/* 258C */ lw     $t9, GOT_text($gp)
/* 2590 */ or     $a0, $zero, $zero
/* 2594 */ addiu  $t9, $t9, %lo(KT_Rex_takeAnimEvent)
/* 2598 */ jalr   $t9
/* 259C */ nop
/* 25A0 */ lw     $v0, 0x0($s1)
/* 25A4 */ lw     $gp, 0x20($sp)
/* 25A8 */ lwc1   $f6, 0xC($s0)
/* 25AC */ lwc1   $f4, 0xE8($v0)
/* 25B0 */ lw     $at, GOT_D_8008C960($gp)
/* 25B4 */ lwc1   $f16, 0x14($s0)
/* 25B8 */ sub.s  $f8, $f4, $f6
/* 25BC */ lwc1   $f10, 0xF0($v0)
/* 25C0 */ lwc1   $f2, 0x0($at)
/* 25C4 */ lw     $t9, GOT_sqrtf($gp)
/* 25C8 */ sub.s  $f18, $f10, $f16
/* 25CC */ mul.s  $f0, $f8, $f2
/* 25D0 */ nop
/* 25D4 */ mul.s  $f14, $f18, $f2
/* 25D8 */ nop
/* 25DC */ mul.s  $f4, $f0, $f0
/* 25E0 */ nop
/* 25E4 */ mul.s  $f6, $f14, $f14
/* 25E8 */ jalr   $t9
/* 25EC */ add.s  $f12, $f4, $f6
/* 25F0 */ lw     $gp, 0x20($sp)
/* 25F4 */ lw     $a2, 0x2C($sp)
/* 25F8 */ mfc1   $a1, $f0
/* 25FC */ lw     $t9, GOT_objCalcAnimSpeed($gp)
/* 2600 */ or     $a0, $s0, $zero
/* 2604 */ addiu  $a2, $a2, 0x298
/* 2608 */ jalr   $t9
/* 260C */ nop
/* 2610 */ lw     $t2, 0x0($s1)
/* 2614 */ lw     $gp, 0x20($sp)
/* 2618 */ or     $v0, $zero, $zero
/* 261C */ lwc1   $f8, 0xE8($t2)
/* 2620 */ swc1   $f8, 0xC($s0)
/* 2624 */ lw     $t3, 0x0($s1)
/* 2628 */ lwc1   $f10, 0xF0($t3)
/* 262C */ swc1   $f10, 0x14($s0)
/* 2630 */ lw     $ra, 0x24($sp)
/* 2634 */ lw     $s0, 0x18($sp)
/* 2638 */ lw     $s1, 0x1C($sp)
/* 263C */ jr     $ra
/* 2640 */ addiu  $sp, $sp, 0x28

# movement 2: turns by 90 degrees at a corner, animation by gait and direction
glabel KT_Rex_stateCorner
/* 2644 */ lui    $gp, 0x0
/* 2648 */ ori    $gp, $gp, 0x0
/* 264C */ nop
/* 2650 */ addiu  $sp, $sp, -0xA0
/* 2654 */ sw     $s2, 0x2C($sp)
/* 2658 */ lw     $s2, GOT_bss($gp)
/* 265C */ sw     $s1, 0x28($sp)
/* 2660 */ sw     $s0, 0x24($sp)
/* 2664 */ or     $s0, $a0, $zero
/* 2668 */ or     $s1, $a1, $zero
/* 266C */ sw     $ra, 0x34($sp)
/* 2670 */ sw     $gp, 0x30($sp)
/* 2674 */ sw     $a2, 0xA8($sp)
/* 2678 */ addiu  $s2, $s2, %lo(bss_5C)
/* 267C */ lw     $v0, 0x0($s2)
/* 2680 */ or     $a0, $s0, $zero
/* 2684 */ addiu  $a2, $zero, 0x0
/* 2688 */ lhu    $t6, 0xFA($v0)
/* 268C */ or     $a3, $zero, $zero
/* 2690 */ andi   $t7, $t6, 0x1
/* 2694 */ sh     $t7, 0x42($sp)
/* 2698 */ lb     $t8, 0x272($s1)
/* 269C */ andi   $t2, $t7, 0xFFFF
/* 26A0 */ sll    $t3, $t2, 1
/* 26A4 */ beqz   $t8, .L2700
/* 26A8 */ nop
/* 26AC */ lbu    $t0, 0xFC($v0)
/* 26B0 */ lw     $t5, GOT_data($gp)
/* 26B4 */ lw     $t9, GOT_objSetAnim($gp)
/* 26B8 */ sll    $t1, $t0, 2
/* 26BC */ addu   $t4, $t1, $t3
/* 26C0 */ addiu  $t5, $t5, %lo(data_20)
/* 26C4 */ addu   $t6, $t4, $t5
/* 26C8 */ jalr   $t9
/* 26CC */ lh     $a1, 0x0($t6)
/* 26D0 */ lw     $gp, 0x30($sp)
/* 26D4 */ lw     $t7, 0x0($s2)
/* 26D8 */ lw     $t0, GOT_data($gp)
/* 26DC */ lbu    $t8, 0xFC($t7)
/* 26E0 */ addiu  $t0, $t0, %lo(data_60)
/* 26E4 */ sll    $t9, $t8, 2
/* 26E8 */ addu   $t2, $t9, $t0
/* 26EC */ lwc1   $f4, 0x0($t2)
/* 26F0 */ swc1   $f4, 0x298($s1)
/* 26F4 */ lw     $t3, 0x0($s2)
/* 26F8 */ lh     $t1, 0x0($s0)
/* 26FC */ sh     $t1, 0xF8($t3)
.L2700:
/* 2700 */ lw     $t9, GOT_text($gp)
/* 2704 */ addiu  $a0, $zero, 0x2
/* 2708 */ addiu  $a1, $zero, 0x1
/* 270C */ addiu  $t9, $t9, %lo(KT_Rex_takeAnimEvent)
/* 2710 */ jalr   $t9
/* 2714 */ nop
/* 2718 */ lw     $gp, 0x30($sp)
/* 271C */ addiu  $a0, $zero, 0x1
/* 2720 */ addiu  $a1, $zero, 0x2
/* 2724 */ lw     $t9, GOT_text($gp)
/* 2728 */ addiu  $t9, $t9, %lo(KT_Rex_takeAnimEvent)
/* 272C */ jalr   $t9
/* 2730 */ nop
/* 2734 */ lw     $gp, 0x30($sp)
/* 2738 */ or     $a0, $zero, $zero
/* 273C */ addiu  $a1, $zero, 0x40
/* 2740 */ lw     $t9, GOT_text($gp)
/* 2744 */ addiu  $t9, $t9, %lo(KT_Rex_takeAnimEvent)
/* 2748 */ jalr   $t9
/* 274C */ nop
/* 2750 */ lw     $gp, 0x30($sp)
/* 2754 */ addiu  $a0, $zero, 0x7
/* 2758 */ lui    $a1, 0x1
/* 275C */ lw     $t9, GOT_text($gp)
/* 2760 */ addiu  $t9, $t9, %lo(KT_Rex_takeAnimEvent)
/* 2764 */ jalr   $t9
/* 2768 */ nop
/* 276C */ lw     $gp, 0x30($sp)
/* 2770 */ lb     $t4, 0x340($s1)
/* 2774 */ or     $a0, $s0, $zero
/* 2778 */ lw     $t6, GOT_gDLL_objfsa($gp)
/* 277C */ ori    $t5, $t4, 0x1
/* 2780 */ sb     $t5, 0x340($s1)
/* 2784 */ lw     $t6, 0x0($t6)
/* 2788 */ lw     $a2, GOT_D_8008C958($gp)
/* 278C */ or     $a1, $s1, $zero
/* 2790 */ lw     $t7, 0x0($t6)
/* 2794 */ addiu  $a3, $zero, 0x3
/* 2798 */ lw     $a2, 0x0($a2)
/* 279C */ lw     $t9, 0x20($t7)  # gDLL_objfsa[7]
/* 27A0 */ jalr   $t9
/* 27A4 */ nop
/* 27A8 */ lw     $t8, 0x0($s2)
/* 27AC */ lw     $gp, 0x30($sp)
/* 27B0 */ mtc1   $zero, $f0
/* 27B4 */ lh     $t0, 0xF8($t8)
/* 27B8 */ lw     $t9, GOT_mtxfFromTransform($gp)
/* 27BC */ lui    $at, 0x3F80
/* 27C0 */ mtc1   $at, $f6
/* 27C4 */ sh     $zero, 0x46($sp)
/* 27C8 */ sh     $zero, 0x48($sp)
/* 27CC */ addiu  $a0, $sp, 0x60
/* 27D0 */ addiu  $a1, $sp, 0x44
/* 27D4 */ sh     $t0, 0x44($sp)
/* 27D8 */ swc1   $f0, 0x50($sp)
/* 27DC */ swc1   $f0, 0x54($sp)
/* 27E0 */ swc1   $f0, 0x58($sp)
/* 27E4 */ jalr   $t9
/* 27E8 */ swc1   $f6, 0x4C($sp)
/* 27EC */ lw     $gp, 0x30($sp)
/* 27F0 */ lwc1   $f8, 0x278($s1)
/* 27F4 */ lw     $a1, 0x27C($s1)
/* 27F8 */ lw     $t9, GOT_mtxfTransformPoint($gp)
/* 27FC */ neg.s  $f10, $f8
/* 2800 */ addiu  $t2, $s0, 0x24
/* 2804 */ mfc1   $a3, $f10
/* 2808 */ addiu  $t1, $sp, 0x5C
/* 280C */ addiu  $t3, $s0, 0x2C
/* 2810 */ sw     $t3, 0x18($sp)
/* 2814 */ sw     $t1, 0x14($sp)
/* 2818 */ sw     $t2, 0x10($sp)
/* 281C */ addiu  $a0, $sp, 0x60
/* 2820 */ jalr   $t9
/* 2824 */ addiu  $a2, $zero, 0x0
/* 2828 */ lhu    $t4, 0x42($sp)
/* 282C */ lw     $gp, 0x30($sp)
/* 2830 */ lui    $at, 0x4680
/* 2834 */ beqz   $t4, .L2870
/* 2838 */ or     $v0, $zero, $zero
/* 283C */ lw     $t5, 0x0($s2)
/* 2840 */ lui    $at, 0x4680
/* 2844 */ mtc1   $at, $f16
/* 2848 */ lh     $t6, 0xF8($t5)
/* 284C */ lwc1   $f18, 0x98($s0)
/* 2850 */ mtc1   $t6, $f6
/* 2854 */ mul.s  $f4, $f16, $f18
/* 2858 */ cvt.s.w $f8, $f6
/* 285C */ add.s  $f10, $f8, $f4
/* 2860 */ trunc.w.s $f16, $f10
/* 2864 */ mfc1   $t9, $f16
/* 2868 */ b      .L28A4
/* 286C */ sh     $t9, 0x0($s0)
.L2870:
/* 2870 */ lw     $t8, 0x0($s2)
/* 2874 */ mtc1   $at, $f18
/* 2878 */ lwc1   $f6, 0x98($s0)
/* 287C */ lh     $t0, 0xF8($t8)
/* 2880 */ mul.s  $f8, $f18, $f6
/* 2884 */ mtc1   $t0, $f4
/* 2888 */ nop
/* 288C */ cvt.s.w $f10, $f4
/* 2890 */ sub.s  $f16, $f10, $f8
/* 2894 */ trunc.w.s $f18, $f16
/* 2898 */ mfc1   $t1, $f18
/* 289C */ nop
/* 28A0 */ sh     $t1, 0x0($s0)
.L28A4:
/* 28A4 */ lw     $ra, 0x34($sp)
/* 28A8 */ lw     $s0, 0x24($sp)
/* 28AC */ lw     $s1, 0x28($sp)
/* 28B0 */ lw     $s2, 0x2C($sp)
/* 28B4 */ jr     $ra
/* 28B8 */ addiu  $sp, $sp, 0xA0

# movement 3, animation 0xF: turns by 180 degrees
glabel KT_Rex_stateTurnBack
/* 28BC */ lui    $gp, 0x0
/* 28C0 */ ori    $gp, $gp, 0x0
/* 28C4 */ nop
/* 28C8 */ addiu  $sp, $sp, -0x28
/* 28CC */ sw     $ra, 0x1C($sp)
/* 28D0 */ sw     $gp, 0x18($sp)
/* 28D4 */ sw     $a1, 0x2C($sp)
/* 28D8 */ sw     $a2, 0x30($sp)
/* 28DC */ lw     $v0, GOT_bss($gp)
/* 28E0 */ lw     $t8, 0x2C($sp)
/* 28E4 */ addiu  $a1, $zero, 0xF
/* 28E8 */ lw     $v0, %lo(bss_5C)($v0)
/* 28EC */ lb     $t9, 0x272($t8)
/* 28F0 */ addiu  $a2, $zero, 0x0
/* 28F4 */ lhu    $t6, 0xFA($v0)
/* 28F8 */ andi   $t7, $t6, 0x1
/* 28FC */ beqz   $t9, .L2958
/* 2900 */ or     $t0, $t7, $zero
/* 2904 */ lw     $t9, GOT_objSetAnim($gp)
/* 2908 */ or     $a3, $zero, $zero
/* 290C */ sw     $a0, 0x28($sp)
/* 2910 */ jalr   $t9
/* 2914 */ sh     $t7, 0x26($sp)
/* 2918 */ lw     $gp, 0x18($sp)
/* 291C */ lw     $v1, 0x2C($sp)
/* 2920 */ lw     $a0, 0x28($sp)
/* 2924 */ lw     $at, GOT_ro($gp)
/* 2928 */ mtc1   $zero, $f0
/* 292C */ lhu    $t0, 0x26($sp)
/* 2930 */ lwc1   $f4, %lo(ro_5C)($at)
/* 2934 */ lw     $t2, GOT_bss($gp)
/* 2938 */ swc1   $f0, 0x278($v1)
/* 293C */ swc1   $f0, 0x27C($v1)
/* 2940 */ swc1   $f4, 0x298($v1)
/* 2944 */ lh     $t1, 0x0($a0)
/* 2948 */ lw     $t2, %lo(bss_5C)($t2)
/* 294C */ lw     $v0, GOT_bss($gp)
/* 2950 */ sh     $t1, 0xF8($t2)
/* 2954 */ lw     $v0, %lo(bss_5C)($v0)
.L2958:
/* 2958 */ beqz   $t0, .L2990
/* 295C */ lui    $at, 0x4700
/* 2960 */ lh     $t3, 0xF8($v0)
/* 2964 */ lui    $at, 0x4700
/* 2968 */ mtc1   $at, $f6
/* 296C */ lwc1   $f8, 0x98($a0)
/* 2970 */ mtc1   $t3, $f16
/* 2974 */ mul.s  $f10, $f6, $f8
/* 2978 */ cvt.s.w $f18, $f16
/* 297C */ add.s  $f4, $f18, $f10
/* 2980 */ trunc.w.s $f6, $f4
/* 2984 */ mfc1   $t5, $f6
/* 2988 */ b      .L29BC
/* 298C */ sh     $t5, 0x0($a0)
.L2990:
/* 2990 */ lh     $t6, 0xF8($v0)
/* 2994 */ mtc1   $at, $f8
/* 2998 */ lwc1   $f16, 0x98($a0)
/* 299C */ mtc1   $t6, $f10
/* 29A0 */ mul.s  $f18, $f8, $f16
/* 29A4 */ cvt.s.w $f4, $f10
/* 29A8 */ sub.s  $f6, $f4, $f18
/* 29AC */ trunc.w.s $f8, $f6
/* 29B0 */ mfc1   $t8, $f8
/* 29B4 */ nop
/* 29B8 */ sh     $t8, 0x0($a0)
.L29BC:
/* 29BC */ or     $v0, $zero, $zero
/* 29C0 */ lw     $ra, 0x1C($sp)
/* 29C4 */ addiu  $sp, $sp, 0x28
/* 29C8 */ jr     $ra
/* 29CC */ nop

# movement 4, animation 4 or 6: roar sounds, events 9 and 10 switch the breath particle
glabel KT_Rex_stateRoar
/* 29D0 */ lui    $gp, 0x0
/* 29D4 */ ori    $gp, $gp, 0x0
/* 29D8 */ nop
/* 29DC */ addiu  $sp, $sp, -0x20
/* 29E0 */ sw     $ra, 0x1C($sp)
/* 29E4 */ sw     $gp, 0x18($sp)
/* 29E8 */ sw     $a1, 0x24($sp)
/* 29EC */ sw     $a2, 0x28($sp)
/* 29F0 */ lw     $t6, 0x24($sp)
/* 29F4 */ lb     $t7, 0x272($t6)
/* 29F8 */ beqz   $t7, .L2A6C
/* 29FC */ nop
/* 2A00 */ lw     $t8, GOT_bss($gp)
/* 2A04 */ lw     $t1, GOT_data($gp)
/* 2A08 */ addiu  $a2, $zero, 0x0
/* 2A0C */ lw     $t8, %lo(bss_5C)($t8)
/* 2A10 */ addiu  $t1, $t1, %lo(data_18)
/* 2A14 */ or     $a3, $zero, $zero
/* 2A18 */ lbu    $t9, 0xFD($t8)
/* 2A1C */ sll    $t0, $t9, 1
/* 2A20 */ lw     $t9, GOT_objSetAnim($gp)
/* 2A24 */ addu   $t2, $t0, $t1
/* 2A28 */ lh     $a1, 0x0($t2)
/* 2A2C */ jalr   $t9
/* 2A30 */ nop
/* 2A34 */ lw     $gp, 0x18($sp)
/* 2A38 */ lw     $v0, 0x24($sp)
/* 2A3C */ mtc1   $zero, $f0
/* 2A40 */ lw     $t3, GOT_bss($gp)
/* 2A44 */ lw     $t6, GOT_data($gp)
/* 2A48 */ lw     $t3, %lo(bss_5C)($t3)
/* 2A4C */ addiu  $t6, $t6, %lo(data_54)
/* 2A50 */ lbu    $t4, 0xFD($t3)
/* 2A54 */ sll    $t5, $t4, 2
/* 2A58 */ addu   $t7, $t5, $t6
/* 2A5C */ lwc1   $f4, 0x0($t7)
/* 2A60 */ swc1   $f0, 0x278($v0)
/* 2A64 */ swc1   $f0, 0x27C($v0)
/* 2A68 */ swc1   $f4, 0x298($v0)
.L2A6C:
/* 2A6C */ lw     $t8, GOT_bss($gp)
/* 2A70 */ lw     $t1, GOT_data($gp)
/* 2A74 */ or     $a0, $zero, $zero
/* 2A78 */ lw     $t8, %lo(bss_5C)($t8)
/* 2A7C */ addiu  $t1, $t1, %lo(data_4C)
/* 2A80 */ lbu    $t9, 0xFD($t8)
/* 2A84 */ sll    $t0, $t9, 1
/* 2A88 */ lw     $t9, GOT_text($gp)
/* 2A8C */ addu   $t2, $t0, $t1
/* 2A90 */ lhu    $a1, 0x0($t2)
/* 2A94 */ addiu  $t9, $t9, %lo(KT_Rex_takeAnimEvent)
/* 2A98 */ jalr   $t9
/* 2A9C */ nop
/* 2AA0 */ lw     $gp, 0x18($sp)
/* 2AA4 */ addiu  $a0, $zero, 0x9
/* 2AA8 */ addiu  $a1, $zero, 0x800
/* 2AAC */ lw     $t9, GOT_text($gp)
/* 2AB0 */ addiu  $t9, $t9, %lo(KT_Rex_takeAnimEvent)
/* 2AB4 */ jalr   $t9
/* 2AB8 */ nop
/* 2ABC */ lw     $gp, 0x18($sp)
/* 2AC0 */ addiu  $a0, $zero, 0xA
/* 2AC4 */ addiu  $a1, $zero, 0x1000
/* 2AC8 */ lw     $t9, GOT_text($gp)
/* 2ACC */ addiu  $t9, $t9, %lo(KT_Rex_takeAnimEvent)
/* 2AD0 */ jalr   $t9
/* 2AD4 */ nop
/* 2AD8 */ lw     $gp, 0x18($sp)
/* 2ADC */ or     $v0, $zero, $zero
/* 2AE0 */ lw     $ra, 0x1C($sp)
/* 2AE4 */ addiu  $sp, $sp, 0x20
/* 2AE8 */ jr     $ra
/* 2AEC */ nop

# movement 5, animation 9 or 0x12 by gait with sound 0x68D; comes after running
glabel KT_Rex_stateEndRun
/* 2AF0 */ lui    $gp, 0x0
/* 2AF4 */ ori    $gp, $gp, 0x0
/* 2AF8 */ nop
/* 2AFC */ addiu  $sp, $sp, -0x20
/* 2B00 */ sw     $ra, 0x1C($sp)
/* 2B04 */ sw     $gp, 0x18($sp)
/* 2B08 */ sw     $a1, 0x24($sp)
/* 2B0C */ sw     $a2, 0x28($sp)
/* 2B10 */ lw     $t6, 0x24($sp)
/* 2B14 */ lb     $t7, 0x272($t6)
/* 2B18 */ beqz   $t7, .L2B74
/* 2B1C */ nop
/* 2B20 */ lw     $t8, GOT_bss($gp)
/* 2B24 */ lw     $t1, GOT_data($gp)
/* 2B28 */ addiu  $a2, $zero, 0x0
/* 2B2C */ lw     $t8, %lo(bss_5C)($t8)
/* 2B30 */ addiu  $t1, $t1, %lo(data_8)
/* 2B34 */ or     $a3, $zero, $zero
/* 2B38 */ lbu    $t9, 0xFC($t8)
/* 2B3C */ sll    $t0, $t9, 1
/* 2B40 */ lw     $t9, GOT_objSetAnim($gp)
/* 2B44 */ addu   $t2, $t0, $t1
/* 2B48 */ lh     $a1, 0x0($t2)
/* 2B4C */ jalr   $t9
/* 2B50 */ nop
/* 2B54 */ lw     $gp, 0x18($sp)
/* 2B58 */ lw     $v0, 0x24($sp)
/* 2B5C */ mtc1   $zero, $f0
/* 2B60 */ lw     $at, GOT_ro($gp)
/* 2B64 */ lwc1   $f4, %lo(ro_60)($at)
/* 2B68 */ swc1   $f0, 0x278($v0)
/* 2B6C */ swc1   $f0, 0x27C($v0)
/* 2B70 */ swc1   $f4, 0x298($v0)
.L2B74:
/* 2B74 */ lw     $t9, GOT_text($gp)
/* 2B78 */ or     $a0, $zero, $zero
/* 2B7C */ addiu  $a1, $zero, 0x200
/* 2B80 */ addiu  $t9, $t9, %lo(KT_Rex_takeAnimEvent)
/* 2B84 */ jalr   $t9
/* 2B88 */ nop
/* 2B8C */ lw     $gp, 0x18($sp)
/* 2B90 */ or     $v0, $zero, $zero
/* 2B94 */ lw     $ra, 0x1C($sp)
/* 2B98 */ addiu  $sp, $sp, 0x20
/* 2B9C */ jr     $ra
/* 2BA0 */ nop

# movement 6, animation 0xB: falls when caught in a trap, camera shake
glabel KT_Rex_stateFall
/* 2BA4 */ lui    $gp, 0x0
/* 2BA8 */ ori    $gp, $gp, 0x0
/* 2BAC */ nop
/* 2BB0 */ addiu  $sp, $sp, -0x20
/* 2BB4 */ sw     $ra, 0x1C($sp)
/* 2BB8 */ sw     $gp, 0x18($sp)
/* 2BBC */ sw     $a1, 0x24($sp)
/* 2BC0 */ sw     $a2, 0x28($sp)
/* 2BC4 */ lw     $t6, 0x24($sp)
/* 2BC8 */ lb     $t7, 0x272($t6)
/* 2BCC */ beqz   $t7, .L2C08
/* 2BD0 */ nop
/* 2BD4 */ lw     $t9, GOT_objSetAnim($gp)
/* 2BD8 */ addiu  $a1, $zero, 0xB
/* 2BDC */ addiu  $a2, $zero, 0x0
/* 2BE0 */ jalr   $t9
/* 2BE4 */ or     $a3, $zero, $zero
/* 2BE8 */ lw     $gp, 0x18($sp)
/* 2BEC */ lw     $v0, 0x24($sp)
/* 2BF0 */ mtc1   $zero, $f0
/* 2BF4 */ lw     $at, GOT_ro($gp)
/* 2BF8 */ lwc1   $f4, %lo(ro_64)($at)
/* 2BFC */ swc1   $f0, 0x278($v0)
/* 2C00 */ swc1   $f0, 0x27C($v0)
/* 2C04 */ swc1   $f4, 0x298($v0)
.L2C08:
/* 2C08 */ lw     $t9, GOT_text($gp)
/* 2C0C */ or     $a0, $zero, $zero
/* 2C10 */ lui    $a1, 0x8
/* 2C14 */ addiu  $t9, $t9, %lo(KT_Rex_takeAnimEvent)
/* 2C18 */ jalr   $t9
/* 2C1C */ nop
/* 2C20 */ lw     $gp, 0x18($sp)
/* 2C24 */ addiu  $a0, $zero, 0x7
/* 2C28 */ lui    $a1, 0x2
/* 2C2C */ lw     $t9, GOT_text($gp)
/* 2C30 */ addiu  $t9, $t9, %lo(KT_Rex_takeAnimEvent)
/* 2C34 */ jalr   $t9
/* 2C38 */ nop
/* 2C3C */ lw     $gp, 0x18($sp)
/* 2C40 */ or     $v0, $zero, $zero
/* 2C44 */ lw     $ra, 0x1C($sp)
/* 2C48 */ addiu  $sp, $sp, 0x20
/* 2C4C */ jr     $ra
/* 2C50 */ nop

# movement 7, animation 0xC: lies stunned
glabel KT_Rex_stateLie
/* 2C54 */ lui    $gp, 0x0
/* 2C58 */ ori    $gp, $gp, 0x0
/* 2C5C */ nop
/* 2C60 */ addiu  $sp, $sp, -0x20
/* 2C64 */ sw     $ra, 0x1C($sp)
/* 2C68 */ sw     $gp, 0x18($sp)
/* 2C6C */ sw     $a1, 0x24($sp)
/* 2C70 */ sw     $a2, 0x28($sp)
/* 2C74 */ lw     $t6, 0x24($sp)
/* 2C78 */ lb     $t7, 0x272($t6)
/* 2C7C */ beqz   $t7, .L2CAC
/* 2C80 */ nop
/* 2C84 */ lw     $t9, GOT_objSetAnim($gp)
/* 2C88 */ addiu  $a1, $zero, 0xC
/* 2C8C */ addiu  $a2, $zero, 0x0
/* 2C90 */ jalr   $t9
/* 2C94 */ or     $a3, $zero, $zero
/* 2C98 */ lw     $gp, 0x18($sp)
/* 2C9C */ lw     $t8, 0x24($sp)
/* 2CA0 */ lw     $at, GOT_ro($gp)
/* 2CA4 */ lwc1   $f4, %lo(ro_68)($at)
/* 2CA8 */ swc1   $f4, 0x298($t8)
.L2CAC:
/* 2CAC */ lw     $t9, GOT_text($gp)
/* 2CB0 */ or     $a0, $zero, $zero
/* 2CB4 */ addiu  $a1, $zero, 0x2000
/* 2CB8 */ addiu  $t9, $t9, %lo(KT_Rex_takeAnimEvent)
/* 2CBC */ jalr   $t9
/* 2CC0 */ nop
/* 2CC4 */ lw     $gp, 0x18($sp)
/* 2CC8 */ addiu  $a0, $zero, 0x7
/* 2CCC */ lui    $a1, 0x4
/* 2CD0 */ lw     $t9, GOT_text($gp)
/* 2CD4 */ addiu  $t9, $t9, %lo(KT_Rex_takeAnimEvent)
/* 2CD8 */ jalr   $t9
/* 2CDC */ nop
/* 2CE0 */ lw     $gp, 0x18($sp)
/* 2CE4 */ or     $v0, $zero, $zero
/* 2CE8 */ lw     $ra, 0x1C($sp)
/* 2CEC */ addiu  $sp, $sp, 0x20
/* 2CF0 */ jr     $ra
/* 2CF4 */ nop

# movement 8, animation 0xD
glabel KT_Rex_stateGetUp
/* 2CF8 */ lui    $gp, 0x0
/* 2CFC */ ori    $gp, $gp, 0x0
/* 2D00 */ nop
/* 2D04 */ addiu  $sp, $sp, -0x20
/* 2D08 */ sw     $ra, 0x1C($sp)
/* 2D0C */ sw     $gp, 0x18($sp)
/* 2D10 */ sw     $a1, 0x24($sp)
/* 2D14 */ sw     $a2, 0x28($sp)
/* 2D18 */ lw     $t6, 0x24($sp)
/* 2D1C */ lb     $t7, 0x272($t6)
/* 2D20 */ beqz   $t7, .L2D50
/* 2D24 */ nop
/* 2D28 */ lw     $t9, GOT_objSetAnim($gp)
/* 2D2C */ addiu  $a1, $zero, 0xD
/* 2D30 */ addiu  $a2, $zero, 0x0
/* 2D34 */ jalr   $t9
/* 2D38 */ or     $a3, $zero, $zero
/* 2D3C */ lw     $gp, 0x18($sp)
/* 2D40 */ lw     $t8, 0x24($sp)
/* 2D44 */ lw     $at, GOT_ro($gp)
/* 2D48 */ lwc1   $f4, %lo(ro_6C)($at)
/* 2D4C */ swc1   $f4, 0x298($t8)
.L2D50:
/* 2D50 */ lw     $t9, GOT_text($gp)
/* 2D54 */ or     $a0, $zero, $zero
/* 2D58 */ addiu  $a1, $zero, 0x2000
/* 2D5C */ addiu  $t9, $t9, %lo(KT_Rex_takeAnimEvent)
/* 2D60 */ jalr   $t9
/* 2D64 */ nop
/* 2D68 */ lw     $gp, 0x18($sp)
/* 2D6C */ or     $v0, $zero, $zero
/* 2D70 */ lw     $ra, 0x1C($sp)
/* 2D74 */ addiu  $sp, $sp, 0x20
/* 2D78 */ jr     $ra
/* 2D7C */ nop

# logic 0: does nothing
glabel KT_Rex_logicNone
/* 2D80 */ sw     $a0, 0x0($sp)
/* 2D84 */ sw     $a1, 0x4($sp)
/* 2D88 */ sw     $a2, 0x8($sp)
/* 2D8C */ or     $v0, $zero, $zero
/* 2D90 */ jr     $ra
/* 2D94 */ nop

# logic 1: fades the screen out and goes back to the title screen
glabel KT_Rex_logicDead
/* 2D98 */ lui    $gp, 0x0
/* 2D9C */ ori    $gp, $gp, 0x0
/* 2DA0 */ nop
/* 2DA4 */ addiu  $sp, $sp, -0x20
/* 2DA8 */ sw     $a2, 0x28($sp)
/* 2DAC */ or     $a2, $a1, $zero
/* 2DB0 */ sw     $ra, 0x1C($sp)
/* 2DB4 */ sw     $gp, 0x18($sp)
/* 2DB8 */ sw     $a0, 0x20($sp)
/* 2DBC */ sw     $a1, 0x24($sp)
/* 2DC0 */ lb     $t6, 0x273($a2)
/* 2DC4 */ beql   $t6, $zero, .L2E54
/* 2DC8 */ or     $v0, $zero, $zero
/* 2DCC */ lw     $t7, GOT_gDLL_screenfade($gp)
/* 2DD0 */ sw     $a2, 0x24($sp)
/* 2DD4 */ addiu  $a0, $zero, 0x1E
/* 2DD8 */ lw     $t7, 0x0($t7)
/* 2DDC */ addiu  $a1, $zero, 0x1
/* 2DE0 */ lw     $t8, 0x0($t7)
/* 2DE4 */ lw     $t9, 0x8($t8)  # gDLL_screenfade[1]
/* 2DE8 */ jalr   $t9
/* 2DEC */ nop
/* 2DF0 */ lw     $gp, 0x18($sp)
/* 2DF4 */ lw     $t9, GOT_mainReturnToTitle($gp)
/* 2DF8 */ jalr   $t9
/* 2DFC */ nop
/* 2E00 */ lw     $v0, 0x20($sp)
/* 2E04 */ lw     $a2, 0x24($sp)
/* 2E08 */ lw     $gp, 0x18($sp)
/* 2E0C */ lbu    $t0, 0xAF($v0)
/* 2E10 */ ori    $t1, $t0, 0x8
/* 2E14 */ sb     $t1, 0xAF($v0)
/* 2E18 */ sb     $zero, 0x33D($a2)
/* 2E1C */ sb     $zero, 0x25B($a2)
/* 2E20 */ lw     $t9, GOT_objGetPlayer($gp)
/* 2E24 */ jalr   $t9
/* 2E28 */ nop
/* 2E2C */ lw     $gp, 0x18($sp)
/* 2E30 */ or     $a0, $v0, $zero
/* 2E34 */ lui    $a1, 0xE
/* 2E38 */ lw     $t9, GOT_objSendMessage($gp)
/* 2E3C */ lw     $a2, 0x20($sp)
/* 2E40 */ or     $a3, $zero, $zero
/* 2E44 */ jalr   $t9
/* 2E48 */ nop
/* 2E4C */ lw     $gp, 0x18($sp)
/* 2E50 */ or     $v0, $zero, $zero
.L2E54:
/* 2E54 */ lw     $ra, 0x1C($sp)
/* 2E58 */ addiu  $sp, $sp, 0x20
/* 2E5C */ jr     $ra
/* 2E60 */ nop

# logic 2: walks round; by chance or when it sees the player roars, runs or turns back
glabel KT_Rex_logicWalk
/* 2E64 */ lui    $gp, 0x0
/* 2E68 */ ori    $gp, $gp, 0x0
/* 2E6C */ nop
/* 2E70 */ addiu  $sp, $sp, -0x38
/* 2E74 */ sw     $ra, 0x1C($sp)
/* 2E78 */ sw     $gp, 0x18($sp)
/* 2E7C */ sw     $a2, 0x40($sp)
/* 2E80 */ or     $a3, $a1, $zero
/* 2E84 */ lw     $t6, 0x4C($a0)
/* 2E88 */ sw     $t6, 0x34($sp)
/* 2E8C */ lb     $t7, 0x273($a3)
/* 2E90 */ beqz   $t7, .L2F0C
/* 2E94 */ nop
/* 2E98 */ lw     $t8, GOT_gDLL_objfsa($gp)
/* 2E9C */ sw     $a3, 0x3C($sp)
/* 2EA0 */ or     $a1, $a3, $zero
/* 2EA4 */ lw     $t8, 0x0($t8)
/* 2EA8 */ addiu  $a2, $zero, 0x1
/* 2EAC */ lw     $t9, 0x0($t8)
/* 2EB0 */ lw     $t9, 0x14($t9)  # gDLL_objfsa[4]
/* 2EB4 */ jalr   $t9
/* 2EB8 */ nop
/* 2EBC */ lw     $gp, 0x18($sp)
/* 2EC0 */ lw     $a3, 0x3C($sp)
/* 2EC4 */ lui    $at, 0x447A
/* 2EC8 */ lw     $t0, GOT_bss($gp)
/* 2ECC */ mtc1   $at, $f6
/* 2ED0 */ addiu  $t0, $t0, %lo(bss_5C)
/* 2ED4 */ lw     $t1, 0x0($t0)
/* 2ED8 */ sb     $zero, 0xFC($t1)
/* 2EDC */ lw     $v0, 0x0($t0)
/* 2EE0 */ lhu    $t2, 0xFA($v0)
/* 2EE4 */ andi   $t3, $t2, 0xFFDF
/* 2EE8 */ sh     $t3, 0xFA($v0)
/* 2EEC */ lw     $t5, 0x0($t0)
/* 2EF0 */ lw     $t4, 0x34($sp)
/* 2EF4 */ lbu    $t6, 0xFC($t5)
/* 2EF8 */ sll    $t7, $t6, 2
/* 2EFC */ addu   $t8, $t4, $t7
/* 2F00 */ lwc1   $f4, 0x38($t8)
/* 2F04 */ div.s  $f8, $f4, $f6
/* 2F08 */ swc1   $f8, 0x28C($a3)
.L2F0C:
/* 2F0C */ lw     $t0, GOT_bss($gp)
/* 2F10 */ lw     $t9, GOT_text($gp)
/* 2F14 */ or     $a0, $a3, $zero
/* 2F18 */ addiu  $t0, $t0, %lo(bss_5C)
/* 2F1C */ addiu  $t9, $t9, %lo(KT_Rex_moveAlongSide)
/* 2F20 */ jalr   $t9
/* 2F24 */ lw     $a1, 0x0($t0)
/* 2F28 */ lw     $gp, 0x18($sp)
/* 2F2C */ lw     $t0, GOT_bss($gp)
/* 2F30 */ beqz   $v0, .L2F58
/* 2F34 */ addiu  $t0, $t0, %lo(bss_5C)
/* 2F38 */ lw     $t9, GOT_text($gp)
/* 2F3C */ addiu  $a0, $zero, 0x2
/* 2F40 */ addiu  $t9, $t9, %lo(KT_Rex_pushState)
/* 2F44 */ jalr   $t9
/* 2F48 */ nop
/* 2F4C */ lw     $gp, 0x18($sp)
/* 2F50 */ b      .L3150
/* 2F54 */ addiu  $v0, $zero, 0x4
.L2F58:
/* 2F58 */ lw     $v0, 0x0($t0)
/* 2F5C */ lbu    $t9, 0xFC($v0)
/* 2F60 */ lhu    $v1, 0xFA($v0)
/* 2F64 */ bnez   $t9, .L30C0
/* 2F68 */ andi   $a3, $v1, 0x1
/* 2F6C */ lbu    $a2, 0x101($v0)
/* 2F70 */ andi   $t1, $v1, 0x20
/* 2F74 */ slti   $at, $a2, 0x2
/* 2F78 */ bnel   $at, $zero, .L30C4
/* 2F7C */ lbu    $t6, 0xFE($v0)
/* 2F80 */ bnel   $t1, $zero, .L30C4
/* 2F84 */ lbu    $t6, 0xFE($v0)
/* 2F88 */ bnez   $a3, .L2FAC
/* 2F8C */ nop
/* 2F90 */ lw     $at, GOT_ro($gp)
/* 2F94 */ lwc1   $f10, 0x8($v0)
/* 2F98 */ lwc1   $f16, %lo(ro_70)($at)
/* 2F9C */ c.le.s $f16, $f10
/* 2FA0 */ nop
/* 2FA4 */ bc1t   .L2FD0
/* 2FA8 */ nop
.L2FAC:
/* 2FAC */ beql   $a3, $zero, .L30C4
/* 2FB0 */ lbu    $t6, 0xFE($v0)
/* 2FB4 */ lw     $at, GOT_ro($gp)
/* 2FB8 */ lwc1   $f4, 0x8($v0)
/* 2FBC */ lwc1   $f18, %lo(ro_74)($at)
/* 2FC0 */ c.le.s $f4, $f18
/* 2FC4 */ nop
/* 2FC8 */ bc1fl  .L30C4
/* 2FCC */ lbu    $t6, 0xFE($v0)
.L2FD0:
/* 2FD0 */ lw     $t9, GOT_mathRnd($gp)
/* 2FD4 */ sra    $t2, $a2, 1
/* 2FD8 */ sw     $t2, 0x30($sp)
/* 2FDC */ or     $a0, $zero, $zero
/* 2FE0 */ addiu  $a1, $zero, 0x64
/* 2FE4 */ jalr   $t9
/* 2FE8 */ sw     $a3, 0x2C($sp)
/* 2FEC */ lw     $t3, 0x34($sp)
/* 2FF0 */ lw     $t5, 0x30($sp)
/* 2FF4 */ lw     $gp, 0x18($sp)
/* 2FF8 */ lw     $a3, 0x2C($sp)
/* 2FFC */ addu   $v1, $t3, $t5
/* 3000 */ lbu    $t6, 0x56($v1)
/* 3004 */ lw     $t0, GOT_bss($gp)
/* 3008 */ or     $a0, $zero, $zero
/* 300C */ slt    $at, $t6, $v0
/* 3010 */ bnez   $at, .L3054
/* 3014 */ addiu  $t0, $t0, %lo(bss_5C)
/* 3018 */ lw     $t9, GOT_text($gp)
/* 301C */ lw     $t7, 0x0($t0)
/* 3020 */ addiu  $t4, $zero, 0x2
/* 3024 */ addiu  $t9, $t9, %lo(KT_Rex_pushState)
/* 3028 */ addiu  $a0, $zero, 0x5
/* 302C */ jalr   $t9
/* 3030 */ sb     $t4, 0x103($t7)
/* 3034 */ lw     $gp, 0x18($sp)
/* 3038 */ addiu  $t8, $zero, 0x1
/* 303C */ addiu  $v0, $zero, 0x5
/* 3040 */ lw     $t0, GOT_bss($gp)
/* 3044 */ addiu  $t0, $t0, %lo(bss_5C)
/* 3048 */ lw     $t9, 0x0($t0)
/* 304C */ b      .L3150
/* 3050 */ sb     $t8, 0xFD($t9)
.L3054:
/* 3054 */ lw     $t9, GOT_mathRnd($gp)
/* 3058 */ addiu  $a1, $zero, 0x64
/* 305C */ sw     $v1, 0x24($sp)
/* 3060 */ jalr   $t9
/* 3064 */ sw     $a3, 0x2C($sp)
/* 3068 */ lw     $v1, 0x24($sp)
/* 306C */ lw     $gp, 0x18($sp)
/* 3070 */ lw     $a3, 0x2C($sp)
/* 3074 */ lbu    $t1, 0x52($v1)
/* 3078 */ lw     $t0, GOT_bss($gp)
/* 307C */ slt    $at, $t1, $v0
/* 3080 */ bnez   $at, .L30AC
/* 3084 */ addiu  $t0, $t0, %lo(bss_5C)
/* 3088 */ lw     $t9, GOT_text($gp)
/* 308C */ lw     $t2, 0x0($t0)
/* 3090 */ addiu  $a0, $zero, 0xB
/* 3094 */ addiu  $t9, $t9, %lo(KT_Rex_pushState)
/* 3098 */ jalr   $t9
/* 309C */ sb     $zero, 0xFD($t2)
/* 30A0 */ lw     $gp, 0x18($sp)
/* 30A4 */ b      .L3150
/* 30A8 */ addiu  $v0, $zero, 0x5
.L30AC:
/* 30AC */ lw     $v0, 0x0($t0)
/* 30B0 */ lhu    $t3, 0xFA($v0)
/* 30B4 */ ori    $t5, $t3, 0x20
/* 30B8 */ sh     $t5, 0xFA($v0)
/* 30BC */ lw     $v0, 0x0($t0)
.L30C0:
/* 30C0 */ lbu    $t6, 0xFE($v0)
.L30C4:
/* 30C4 */ lbu    $t4, 0xFF($v0)
/* 30C8 */ and    $t7, $t6, $t4
/* 30CC */ beql   $t7, $zero, .L3150
/* 30D0 */ or     $v0, $zero, $zero
/* 30D4 */ bnez   $a3, .L30F4
/* 30D8 */ nop
/* 30DC */ lwc1   $f6, 0xF4($v0)
/* 30E0 */ lwc1   $f8, 0x8($v0)
/* 30E4 */ c.le.s $f8, $f6
/* 30E8 */ nop
/* 30EC */ bc1t   .L3114
/* 30F0 */ nop
.L30F4:
/* 30F4 */ beql   $a3, $zero, .L3150
/* 30F8 */ or     $v0, $zero, $zero
/* 30FC */ lwc1   $f10, 0x8($v0)
/* 3100 */ lwc1   $f16, 0xF4($v0)
/* 3104 */ c.le.s $f16, $f10
/* 3108 */ nop
/* 310C */ bc1fl  .L3150
/* 3110 */ or     $v0, $zero, $zero
.L3114:
/* 3114 */ lw     $t9, GOT_text($gp)
/* 3118 */ addiu  $t8, $zero, 0x1
/* 311C */ sb     $t8, 0x103($v0)
/* 3120 */ addiu  $t9, $t9, %lo(KT_Rex_pushState)
/* 3124 */ jalr   $t9
/* 3128 */ addiu  $a0, $zero, 0x5
/* 312C */ lw     $gp, 0x18($sp)
/* 3130 */ addiu  $t9, $zero, 0x1
/* 3134 */ addiu  $v0, $zero, 0x5
/* 3138 */ lw     $t0, GOT_bss($gp)
/* 313C */ addiu  $t0, $t0, %lo(bss_5C)
/* 3140 */ lw     $t1, 0x0($t0)
/* 3144 */ b      .L3150
/* 3148 */ sb     $t9, 0xFD($t1)
/* 314C */ or     $v0, $zero, $zero
.L3150:
/* 3150 */ lw     $ra, 0x1C($sp)
/* 3154 */ addiu  $sp, $sp, 0x38
/* 3158 */ jr     $ra
/* 315C */ nop

# logic 3: movement 2, then the next state from the stack
glabel KT_Rex_logicCorner
/* 3160 */ lui    $gp, 0x0
/* 3164 */ ori    $gp, $gp, 0x0
/* 3168 */ nop
/* 316C */ addiu  $sp, $sp, -0x20
/* 3170 */ sw     $ra, 0x1C($sp)
/* 3174 */ sw     $gp, 0x18($sp)
/* 3178 */ sw     $a2, 0x28($sp)
/* 317C */ lb     $t6, 0x273($a1)
/* 3180 */ beql   $t6, $zero, .L31B0
/* 3184 */ lb     $t0, 0x33A($a1)
/* 3188 */ lw     $t7, GOT_gDLL_objfsa($gp)
/* 318C */ addiu  $a2, $zero, 0x2
/* 3190 */ lw     $t7, 0x0($t7)
/* 3194 */ lw     $t8, 0x0($t7)
/* 3198 */ lw     $t9, 0x14($t8)  # gDLL_objfsa[4]
/* 319C */ jalr   $t9
/* 31A0 */ nop
/* 31A4 */ b      .L31F4
/* 31A8 */ lw     $gp, 0x18($sp)
/* 31AC */ lb     $t0, 0x33A($a1)
.L31B0:
/* 31B0 */ beql   $t0, $zero, .L31F8
/* 31B4 */ or     $v0, $zero, $zero
/* 31B8 */ lw     $t9, GOT_text($gp)
/* 31BC */ lw     $a1, GOT_bss($gp)
/* 31C0 */ addiu  $t9, $t9, %lo(KT_Rex_getProgress)
/* 31C4 */ jalr   $t9
/* 31C8 */ lw     $a1, %lo(bss_5C)($a1)
/* 31CC */ lw     $gp, 0x18($sp)
/* 31D0 */ lw     $t1, GOT_bss($gp)
/* 31D4 */ lw     $t9, GOT_text($gp)
/* 31D8 */ lw     $t1, %lo(bss_5C)($t1)
/* 31DC */ addiu  $t9, $t9, %lo(KT_Rex_popState)
/* 31E0 */ jalr   $t9
/* 31E4 */ swc1   $f0, 0x8($t1)
/* 31E8 */ lw     $gp, 0x18($sp)
/* 31EC */ b      .L31F8
/* 31F0 */ addiu  $v0, $v0, 0x1
.L31F4:
/* 31F4 */ or     $v0, $zero, $zero
.L31F8:
/* 31F8 */ lw     $ra, 0x1C($sp)
/* 31FC */ addiu  $sp, $sp, 0x20
/* 3200 */ jr     $ra
/* 3204 */ nop

# logic 4: movement 4 for the time in the placement (0x44), then the next from the stack
glabel KT_Rex_logicRoar
/* 3208 */ lui    $gp, 0x0
/* 320C */ ori    $gp, $gp, 0x0
/* 3210 */ nop
/* 3214 */ addiu  $sp, $sp, -0x28
/* 3218 */ sw     $ra, 0x1C($sp)
/* 321C */ sw     $gp, 0x18($sp)
/* 3220 */ sw     $a2, 0x30($sp)
/* 3224 */ lb     $t6, 0x273($a1)
/* 3228 */ lw     $v1, 0x4C($a0)
/* 322C */ beqz   $t6, .L329C
/* 3230 */ nop
/* 3234 */ lw     $t7, GOT_gDLL_objfsa($gp)
/* 3238 */ sw     $v1, 0x24($sp)
/* 323C */ addiu  $a2, $zero, 0x4
/* 3240 */ lw     $t7, 0x0($t7)
/* 3244 */ lw     $t8, 0x0($t7)
/* 3248 */ lw     $t9, 0x14($t8)  # gDLL_objfsa[4]
/* 324C */ jalr   $t9
/* 3250 */ nop
/* 3254 */ lw     $gp, 0x18($sp)
/* 3258 */ lw     $v1, 0x24($sp)
/* 325C */ lui    $at, 0x4F80
/* 3260 */ lw     $a0, GOT_bss($gp)
/* 3264 */ addiu  $a0, $a0, %lo(bss_5C)
/* 3268 */ lw     $v0, 0x0($a0)
/* 326C */ lbu    $t0, 0xFD($v0)
/* 3270 */ sll    $t1, $t0, 1
/* 3274 */ addu   $t2, $v1, $t1
/* 3278 */ lhu    $t3, 0x44($t2)
/* 327C */ mtc1   $t3, $f4
/* 3280 */ bgez   $t3, .L3294
/* 3284 */ cvt.s.w $f6, $f4
/* 3288 */ mtc1   $at, $f8
/* 328C */ nop
/* 3290 */ add.s  $f6, $f6, $f8
.L3294:
/* 3294 */ b      .L331C
/* 3298 */ swc1   $f6, 0x4($v0)
.L329C:
/* 329C */ lw     $a0, GOT_bss($gp)
/* 32A0 */ lw     $at, GOT_D_8008C958($gp)
/* 32A4 */ mtc1   $zero, $f0
/* 32A8 */ addiu  $a0, $a0, %lo(bss_5C)
/* 32AC */ lw     $v0, 0x0($a0)
/* 32B0 */ lwc1   $f16, 0x0($at)
/* 32B4 */ lwc1   $f10, 0x4($v0)
/* 32B8 */ sub.s  $f18, $f10, $f16
/* 32BC */ swc1   $f18, 0x4($v0)
/* 32C0 */ lw     $v0, 0x0($a0)
/* 32C4 */ lwc1   $f4, 0x4($v0)
/* 32C8 */ c.lt.s $f4, $f0
/* 32CC */ nop
/* 32D0 */ bc1fl  .L32E0
/* 32D4 */ lb     $t4, 0x33A($a1)
/* 32D8 */ swc1   $f0, 0x4($v0)
/* 32DC */ lb     $t4, 0x33A($a1)
.L32E0:
/* 32E0 */ beql   $t4, $zero, .L3320
/* 32E4 */ or     $v0, $zero, $zero
/* 32E8 */ lw     $t5, 0x0($a0)
/* 32EC */ lwc1   $f8, 0x4($t5)
/* 32F0 */ c.le.s $f8, $f0
/* 32F4 */ nop
/* 32F8 */ bc1fl  .L3320
/* 32FC */ or     $v0, $zero, $zero
/* 3300 */ lw     $t9, GOT_text($gp)
/* 3304 */ addiu  $t9, $t9, %lo(KT_Rex_popState)
/* 3308 */ jalr   $t9
/* 330C */ nop
/* 3310 */ lw     $gp, 0x18($sp)
/* 3314 */ b      .L3320
/* 3318 */ addiu  $v0, $v0, 0x1
.L331C:
/* 331C */ or     $v0, $zero, $zero
.L3320:
/* 3320 */ lw     $ra, 0x1C($sp)
/* 3324 */ addiu  $sp, $sp, 0x28
/* 3328 */ jr     $ra
/* 332C */ nop

# logic 5: runs one or two sides; falls when it runs into an active trap
glabel KT_Rex_logicRun
/* 3330 */ lui    $gp, 0x0
/* 3334 */ ori    $gp, $gp, 0x0
/* 3338 */ nop
/* 333C */ addiu  $sp, $sp, -0x28
/* 3340 */ sw     $ra, 0x1C($sp)
/* 3344 */ sw     $gp, 0x18($sp)
/* 3348 */ sw     $a0, 0x28($sp)
/* 334C */ sw     $a2, 0x30($sp)
/* 3350 */ or     $a3, $a1, $zero
/* 3354 */ lb     $t7, 0x273($a3)
/* 3358 */ lw     $t6, 0x28($sp)
/* 335C */ beqz   $t7, .L33D4
/* 3360 */ lw     $v0, 0x4C($t6)
/* 3364 */ lw     $t8, GOT_gDLL_objfsa($gp)
/* 3368 */ sw     $v0, 0x24($sp)
/* 336C */ sw     $a3, 0x2C($sp)
/* 3370 */ lw     $t8, 0x0($t8)
/* 3374 */ or     $a0, $t6, $zero
/* 3378 */ or     $a1, $a3, $zero
/* 337C */ lw     $t9, 0x0($t8)
/* 3380 */ addiu  $a2, $zero, 0x1
/* 3384 */ lw     $t9, 0x14($t9)  # gDLL_objfsa[4]
/* 3388 */ jalr   $t9
/* 338C */ nop
/* 3390 */ lw     $gp, 0x18($sp)
/* 3394 */ lw     $v0, 0x24($sp)
/* 3398 */ lw     $a3, 0x2C($sp)
/* 339C */ lw     $v1, GOT_bss($gp)
/* 33A0 */ addiu  $t0, $zero, 0x1
/* 33A4 */ lui    $at, 0x447A
/* 33A8 */ addiu  $v1, $v1, %lo(bss_5C)
/* 33AC */ lw     $t1, 0x0($v1)
/* 33B0 */ mtc1   $at, $f6
/* 33B4 */ sb     $t0, 0xFC($t1)
/* 33B8 */ lw     $t2, 0x0($v1)
/* 33BC */ lbu    $t3, 0xFC($t2)
/* 33C0 */ sll    $t4, $t3, 2
/* 33C4 */ addu   $t5, $v0, $t4
/* 33C8 */ lwc1   $f4, 0x38($t5)
/* 33CC */ div.s  $f8, $f4, $f6
/* 33D0 */ swc1   $f8, 0x28C($a3)
.L33D4:
/* 33D4 */ lw     $v1, GOT_bss($gp)
/* 33D8 */ lw     $t9, GOT_text($gp)
/* 33DC */ or     $a0, $a3, $zero
/* 33E0 */ addiu  $v1, $v1, %lo(bss_5C)
/* 33E4 */ addiu  $t9, $t9, %lo(KT_Rex_moveAlongSide)
/* 33E8 */ jalr   $t9
/* 33EC */ lw     $a1, 0x0($v1)
/* 33F0 */ lw     $gp, 0x18($sp)
/* 33F4 */ lw     $v1, GOT_bss($gp)
/* 33F8 */ beqz   $v0, .L3410
/* 33FC */ addiu  $v1, $v1, %lo(bss_5C)
/* 3400 */ lw     $v0, 0x0($v1)
/* 3404 */ lb     $t7, 0x103($v0)
/* 3408 */ addiu  $t6, $t7, -0x1
/* 340C */ sb     $t6, 0x103($v0)
.L3410:
/* 3410 */ lw     $t8, 0x0($v1)
/* 3414 */ lb     $t9, 0x103($t8)
/* 3418 */ bgtz   $t9, .L3458
/* 341C */ nop
/* 3420 */ lw     $t9, GOT_text($gp)
/* 3424 */ addiu  $a0, $zero, 0x2
/* 3428 */ addiu  $t9, $t9, %lo(KT_Rex_pushState)
/* 342C */ jalr   $t9
/* 3430 */ nop
/* 3434 */ lw     $gp, 0x18($sp)
/* 3438 */ addiu  $a0, $zero, 0x6
/* 343C */ lw     $t9, GOT_text($gp)
/* 3440 */ addiu  $t9, $t9, %lo(KT_Rex_pushState)
/* 3444 */ jalr   $t9
/* 3448 */ nop
/* 344C */ lw     $gp, 0x18($sp)
/* 3450 */ b      .L3480
/* 3454 */ addiu  $v0, $zero, 0x4
.L3458:
/* 3458 */ lw     $t9, GOT_text($gp)
/* 345C */ lw     $a0, 0x28($sp)
/* 3460 */ addiu  $t9, $t9, %lo(KT_Rex_isInTrap)
/* 3464 */ jalr   $t9
/* 3468 */ nop
/* 346C */ beqz   $v0, .L347C
/* 3470 */ lw     $gp, 0x18($sp)
/* 3474 */ b      .L3480
/* 3478 */ addiu  $v0, $zero, 0x8
.L347C:
/* 347C */ or     $v0, $zero, $zero
.L3480:
/* 3480 */ lw     $ra, 0x1C($sp)
/* 3484 */ addiu  $sp, $sp, 0x28
/* 3488 */ jr     $ra
/* 348C */ nop

# logic 6: movement 5, then the next state from the stack
glabel KT_Rex_logicEndRun
/* 3490 */ lui    $gp, 0x0
/* 3494 */ ori    $gp, $gp, 0x0
/* 3498 */ nop
/* 349C */ addiu  $sp, $sp, -0x20
/* 34A0 */ sw     $ra, 0x1C($sp)
/* 34A4 */ sw     $gp, 0x18($sp)
/* 34A8 */ sw     $a2, 0x28($sp)
/* 34AC */ lb     $t6, 0x273($a1)
/* 34B0 */ beql   $t6, $zero, .L34E0
/* 34B4 */ lb     $t0, 0x33A($a1)
/* 34B8 */ lw     $t7, GOT_gDLL_objfsa($gp)
/* 34BC */ addiu  $a2, $zero, 0x5
/* 34C0 */ lw     $t7, 0x0($t7)
/* 34C4 */ lw     $t8, 0x0($t7)
/* 34C8 */ lw     $t9, 0x14($t8)  # gDLL_objfsa[4]
/* 34CC */ jalr   $t9
/* 34D0 */ nop
/* 34D4 */ b      .L3504
/* 34D8 */ lw     $gp, 0x18($sp)
/* 34DC */ lb     $t0, 0x33A($a1)
.L34E0:
/* 34E0 */ beql   $t0, $zero, .L3508
/* 34E4 */ or     $v0, $zero, $zero
/* 34E8 */ lw     $t9, GOT_text($gp)
/* 34EC */ addiu  $t9, $t9, %lo(KT_Rex_popState)
/* 34F0 */ jalr   $t9
/* 34F4 */ nop
/* 34F8 */ lw     $gp, 0x18($sp)
/* 34FC */ b      .L3508
/* 3500 */ addiu  $v0, $v0, 0x1
.L3504:
/* 3504 */ or     $v0, $zero, $zero
.L3508:
/* 3508 */ lw     $ra, 0x1C($sp)
/* 350C */ addiu  $sp, $sp, 0x20
/* 3510 */ jr     $ra
/* 3514 */ nop

# logic 7: movement 6, then 8
glabel KT_Rex_logicFall
/* 3518 */ lui    $gp, 0x0
/* 351C */ ori    $gp, $gp, 0x0
/* 3520 */ nop
/* 3524 */ addiu  $sp, $sp, -0x20
/* 3528 */ sw     $ra, 0x1C($sp)
/* 352C */ sw     $gp, 0x18($sp)
/* 3530 */ sw     $a2, 0x28($sp)
/* 3534 */ lb     $t6, 0x273($a1)
/* 3538 */ beql   $t6, $zero, .L357C
/* 353C */ lb     $t2, 0x33A($a1)
/* 3540 */ lw     $t7, GOT_gDLL_objfsa($gp)
/* 3544 */ sw     $a0, 0x20($sp)
/* 3548 */ addiu  $a2, $zero, 0x6
/* 354C */ lw     $t7, 0x0($t7)
/* 3550 */ lw     $t8, 0x0($t7)
/* 3554 */ lw     $t9, 0x14($t8)  # gDLL_objfsa[4]
/* 3558 */ jalr   $t9
/* 355C */ nop
/* 3560 */ lw     $a0, 0x20($sp)
/* 3564 */ lw     $gp, 0x18($sp)
/* 3568 */ lbu    $t0, 0xAF($a0)
/* 356C */ andi   $t1, $t0, 0xFFF7
/* 3570 */ b      .L358C
/* 3574 */ sb     $t1, 0xAF($a0)
/* 3578 */ lb     $t2, 0x33A($a1)
.L357C:
/* 357C */ beql   $t2, $zero, .L3590
/* 3580 */ or     $v0, $zero, $zero
/* 3584 */ b      .L3590
/* 3588 */ addiu  $v0, $zero, 0x9
.L358C:
/* 358C */ or     $v0, $zero, $zero
.L3590:
/* 3590 */ lw     $ra, 0x1C($sp)
/* 3594 */ addiu  $sp, $sp, 0x20
/* 3598 */ jr     $ra
/* 359C */ nop

# logic 8: can be hit (2 lives) for a time; the fourth such fall ends the fight
glabel KT_Rex_logicLie
/* 35A0 */ lui    $gp, 0x0
/* 35A4 */ ori    $gp, $gp, 0x0
/* 35A8 */ nop
/* 35AC */ addiu  $sp, $sp, -0x28
/* 35B0 */ sw     $ra, 0x1C($sp)
/* 35B4 */ sw     $gp, 0x18($sp)
/* 35B8 */ sw     $a2, 0x30($sp)
/* 35BC */ lb     $t6, 0x273($a1)
/* 35C0 */ lw     $v1, 0x4C($a0)
/* 35C4 */ beqz   $t6, .L3670
/* 35C8 */ nop
/* 35CC */ lw     $t7, GOT_gDLL_objfsa($gp)
/* 35D0 */ sw     $v1, 0x24($sp)
/* 35D4 */ sw     $a0, 0x28($sp)
/* 35D8 */ lw     $t7, 0x0($t7)
/* 35DC */ addiu  $a2, $zero, 0x7
/* 35E0 */ lw     $t8, 0x0($t7)
/* 35E4 */ lw     $t9, 0x14($t8)  # gDLL_objfsa[4]
/* 35E8 */ jalr   $t9
/* 35EC */ nop
/* 35F0 */ lw     $gp, 0x18($sp)
/* 35F4 */ lw     $v1, 0x24($sp)
/* 35F8 */ lw     $a0, 0x28($sp)
/* 35FC */ lw     $a1, GOT_bss($gp)
/* 3600 */ addiu  $a2, $zero, -0x9
/* 3604 */ lui    $at, 0x4F80
/* 3608 */ addiu  $a1, $a1, %lo(bss_5C)
/* 360C */ lw     $v0, 0x0($a1)
/* 3610 */ lbu    $t0, 0x101($v0)
/* 3614 */ sra    $t1, $t0, 1
/* 3618 */ sll    $t2, $t1, 1
/* 361C */ addu   $t3, $v1, $t2
/* 3620 */ lhu    $t4, 0x4A($t3)
/* 3624 */ mtc1   $t4, $f4
/* 3628 */ bgez   $t4, .L363C
/* 362C */ cvt.s.w $f6, $f4
/* 3630 */ mtc1   $at, $f8
/* 3634 */ nop
/* 3638 */ add.s  $f6, $f6, $f8
.L363C:
/* 363C */ swc1   $f6, 0x4($v0)
/* 3640 */ lw     $v0, 0x0($a1)
/* 3644 */ lhu    $t5, 0xFA($v0)
/* 3648 */ ori    $t6, $t5, 0x10
/* 364C */ sh     $t6, 0xFA($v0)
/* 3650 */ lw     $v0, 0x0($a1)
/* 3654 */ lhu    $t7, 0xFA($v0)
/* 3658 */ and    $t8, $t7, $a2
/* 365C */ sh     $t8, 0xFA($v0)
/* 3660 */ lbu    $t9, 0xAF($a0)
/* 3664 */ and    $t0, $t9, $a2
/* 3668 */ b      .L370C
/* 366C */ sb     $t0, 0xAF($a0)
.L3670:
/* 3670 */ lw     $a1, GOT_bss($gp)
/* 3674 */ addiu  $a1, $a1, %lo(bss_5C)
/* 3678 */ lw     $v0, 0x0($a1)
/* 367C */ lhu    $v1, 0xFA($v0)
/* 3680 */ andi   $t1, $v1, 0x8
/* 3684 */ bnez   $t1, .L36C8
/* 3688 */ or     $v1, $t1, $zero
/* 368C */ lw     $at, GOT_D_8008C958($gp)
/* 3690 */ lwc1   $f10, 0x4($v0)
/* 3694 */ mtc1   $zero, $f4
/* 3698 */ lwc1   $f16, 0x0($at)
/* 369C */ sub.s  $f18, $f10, $f16
/* 36A0 */ swc1   $f18, 0x4($v0)
/* 36A4 */ lw     $v0, 0x0($a1)
/* 36A8 */ lwc1   $f8, 0x4($v0)
/* 36AC */ c.le.s $f8, $f4
/* 36B0 */ nop
/* 36B4 */ bc1fl  .L3710
/* 36B8 */ or     $v0, $zero, $zero
/* 36BC */ lhu    $v1, 0xFA($v0)
/* 36C0 */ andi   $t2, $v1, 0x8
/* 36C4 */ or     $v1, $t2, $zero
.L36C8:
/* 36C8 */ beql   $v1, $zero, .L36E8
/* 36CC */ lbu    $t5, 0x102($v0)
/* 36D0 */ lbu    $t3, 0x102($v0)
/* 36D4 */ addiu  $t4, $t3, -0x1
/* 36D8 */ sb     $t4, 0x102($v0)
/* 36DC */ lw     $v0, GOT_bss($gp)
/* 36E0 */ lw     $v0, %lo(bss_5C)($v0)
/* 36E4 */ lbu    $t5, 0x102($v0)
.L36E8:
/* 36E8 */ bgtzl  $t5, .L36FC
/* 36EC */ lbu    $t6, 0xAF($a0)
/* 36F0 */ b      .L3710
/* 36F4 */ addiu  $v0, $zero, 0x2
/* 36F8 */ lbu    $t6, 0xAF($a0)
.L36FC:
/* 36FC */ addiu  $v0, $zero, 0xA
/* 3700 */ ori    $t7, $t6, 0x8
/* 3704 */ b      .L3710
/* 3708 */ sb     $t7, 0xAF($a0)
.L370C:
/* 370C */ or     $v0, $zero, $zero
.L3710:
/* 3710 */ lw     $ra, 0x1C($sp)
/* 3714 */ addiu  $sp, $sp, 0x28
/* 3718 */ jr     $ra
/* 371C */ nop

# logic 9: after a hit raises the phase (bit 0x572), then logic 10
glabel KT_Rex_logicGetUp
/* 3720 */ lui    $gp, 0x0
/* 3724 */ ori    $gp, $gp, 0x0
/* 3728 */ nop
/* 372C */ addiu  $sp, $sp, -0x20
/* 3730 */ sw     $ra, 0x1C($sp)
/* 3734 */ sw     $gp, 0x18($sp)
/* 3738 */ sw     $a2, 0x28($sp)
/* 373C */ lb     $t6, 0x273($a1)
/* 3740 */ beql   $t6, $zero, .L3770
/* 3744 */ lb     $t0, 0x33A($a1)
/* 3748 */ lw     $t7, GOT_gDLL_objfsa($gp)
/* 374C */ addiu  $a2, $zero, 0x8
/* 3750 */ lw     $t7, 0x0($t7)
/* 3754 */ lw     $t8, 0x0($t7)
/* 3758 */ lw     $t9, 0x14($t8)  # gDLL_objfsa[4]
/* 375C */ jalr   $t9
/* 3760 */ nop
/* 3764 */ b      .L3814
/* 3768 */ lw     $gp, 0x18($sp)
/* 376C */ lb     $t0, 0x33A($a1)
.L3770:
/* 3770 */ beql   $t0, $zero, .L3818
/* 3774 */ or     $v0, $zero, $zero
/* 3778 */ lw     $a3, GOT_bss($gp)
/* 377C */ addiu  $a3, $a3, %lo(bss_5C)
/* 3780 */ lw     $v0, 0x0($a3)
/* 3784 */ lhu    $v1, 0xFA($v0)
/* 3788 */ andi   $t1, $v1, 0x8
/* 378C */ beql   $t1, $zero, .L37D0
/* 3790 */ sra    $t5, $v1, 1
/* 3794 */ lbu    $t2, 0x101($v0)
/* 3798 */ addiu  $a0, $zero, 0x572
/* 379C */ addiu  $t3, $t2, 0x1
/* 37A0 */ sb     $t3, 0x101($v0)
/* 37A4 */ lw     $t9, GOT_bitTableSet($gp)
/* 37A8 */ lw     $t4, 0x0($a3)
/* 37AC */ jalr   $t9
/* 37B0 */ lbu    $a1, 0x101($t4)
/* 37B4 */ lw     $gp, 0x18($sp)
/* 37B8 */ lw     $v0, GOT_bss($gp)
/* 37BC */ lw     $a3, GOT_bss($gp)
/* 37C0 */ lw     $v0, %lo(bss_5C)($v0)
/* 37C4 */ addiu  $a3, $a3, %lo(bss_5C)
/* 37C8 */ lhu    $v1, 0xFA($v0)
/* 37CC */ sra    $t5, $v1, 1
.L37D0:
/* 37D0 */ andi   $t6, $t5, 0x3
/* 37D4 */ sw     $t6, 0xC($v0)
/* 37D8 */ lui    $at, 0x4396
/* 37DC */ mtc1   $at, $f4
/* 37E0 */ lw     $t7, 0x0($a3)
/* 37E4 */ lw     $t8, GOT_gDLL_camcontrol($gp)
/* 37E8 */ addiu  $a0, $zero, 0x2
/* 37EC */ swc1   $f4, 0x4($t7)
/* 37F0 */ lw     $t8, 0x0($t8)
/* 37F4 */ or     $a1, $zero, $zero
/* 37F8 */ lw     $t9, 0x0($t8)
/* 37FC */ lw     $t9, 0x24($t9)  # gDLL_camcontrol[8]
/* 3800 */ jalr   $t9
/* 3804 */ nop
/* 3808 */ lw     $gp, 0x18($sp)
/* 380C */ b      .L3818
/* 3810 */ addiu  $v0, $zero, 0xB
.L3814:
/* 3814 */ or     $v0, $zero, $zero
.L3818:
/* 3818 */ lw     $ra, 0x1C($sp)
/* 381C */ addiu  $sp, $sp, 0x20
/* 3820 */ jr     $ra
/* 3824 */ nop

# logic 10: gait 2, runs at least 300 ticks and once more to the side where it fell
glabel KT_Rex_logicCharge
/* 3828 */ lui    $gp, 0x0
/* 382C */ ori    $gp, $gp, 0x0
/* 3830 */ nop
/* 3834 */ addiu  $sp, $sp, -0x30
/* 3838 */ sw     $ra, 0x1C($sp)
/* 383C */ sw     $gp, 0x18($sp)
/* 3840 */ sw     $a2, 0x38($sp)
/* 3844 */ or     $a3, $a1, $zero
/* 3848 */ lw     $a2, GOT_bss($gp)
/* 384C */ lw     $v1, 0x4C($a0)
/* 3850 */ lw     $a2, %lo(bss_5C)($a2)
/* 3854 */ lhu    $v0, 0xFA($a2)
/* 3858 */ sra    $t6, $v0, 1
/* 385C */ andi   $t7, $t6, 0x3
/* 3860 */ sw     $t7, 0x28($sp)
/* 3864 */ lb     $t8, 0x273($a3)
/* 3868 */ andi   $t0, $v0, 0x1
/* 386C */ beqz   $t8, .L38EC
/* 3870 */ nop
/* 3874 */ lw     $t9, GOT_gDLL_objfsa($gp)
/* 3878 */ sw     $v1, 0x2C($sp)
/* 387C */ sw     $a3, 0x34($sp)
/* 3880 */ lw     $t9, 0x0($t9)
/* 3884 */ sw     $t0, 0x24($sp)
/* 3888 */ or     $a1, $a3, $zero
/* 388C */ lw     $t1, 0x0($t9)
/* 3890 */ addiu  $a2, $zero, 0x1
/* 3894 */ lw     $t9, 0x14($t1)  # gDLL_objfsa[4]
/* 3898 */ jalr   $t9
/* 389C */ nop
/* 38A0 */ lw     $gp, 0x18($sp)
/* 38A4 */ lw     $v1, 0x2C($sp)
/* 38A8 */ lw     $a3, 0x34($sp)
/* 38AC */ lw     $v0, GOT_bss($gp)
/* 38B0 */ lw     $t0, 0x24($sp)
/* 38B4 */ addiu  $t2, $zero, 0x2
/* 38B8 */ addiu  $v0, $v0, %lo(bss_5C)
/* 38BC */ lw     $t3, 0x0($v0)
/* 38C0 */ lui    $at, 0x447A
/* 38C4 */ mtc1   $at, $f6
/* 38C8 */ sb     $t2, 0xFC($t3)
/* 38CC */ lw     $t4, 0x0($v0)
/* 38D0 */ lbu    $t5, 0xFC($t4)
/* 38D4 */ sll    $t6, $t5, 2
/* 38D8 */ addu   $t7, $v1, $t6
/* 38DC */ lwc1   $f4, 0x38($t7)
/* 38E0 */ div.s  $f8, $f4, $f6
/* 38E4 */ swc1   $f8, 0x28C($a3)
/* 38E8 */ lw     $a2, 0x0($v0)
.L38EC:
/* 38EC */ lw     $t9, GOT_text($gp)
/* 38F0 */ or     $a0, $a3, $zero
/* 38F4 */ or     $a1, $a2, $zero
/* 38F8 */ addiu  $t9, $t9, %lo(KT_Rex_moveAlongSide)
/* 38FC */ jalr   $t9
/* 3900 */ sw     $t0, 0x24($sp)
/* 3904 */ lw     $gp, 0x18($sp)
/* 3908 */ beqz   $v0, .L3930
/* 390C */ lw     $t0, 0x24($sp)
/* 3910 */ lw     $t9, GOT_text($gp)
/* 3914 */ addiu  $a0, $zero, 0xA
/* 3918 */ addiu  $t9, $t9, %lo(KT_Rex_pushState)
/* 391C */ jalr   $t9
/* 3920 */ nop
/* 3924 */ lw     $gp, 0x18($sp)
/* 3928 */ b      .L3A90
/* 392C */ addiu  $v0, $zero, 0x4
.L3930:
/* 3930 */ lw     $v0, GOT_bss($gp)
/* 3934 */ lw     $at, GOT_D_8008C958($gp)
/* 3938 */ mtc1   $zero, $f2
/* 393C */ addiu  $v0, $v0, %lo(bss_5C)
/* 3940 */ lw     $a2, 0x0($v0)
/* 3944 */ lwc1   $f16, 0x0($at)
/* 3948 */ lwc1   $f10, 0x4($a2)
/* 394C */ sub.s  $f18, $f10, $f16
/* 3950 */ swc1   $f18, 0x4($a2)
/* 3954 */ lw     $a2, 0x0($v0)
/* 3958 */ lwc1   $f0, 0x4($a2)
/* 395C */ c.le.s $f0, $f2
/* 3960 */ nop
/* 3964 */ bc1fl  .L397C
/* 3968 */ c.le.s $f0, $f2
/* 396C */ swc1   $f2, 0x4($a2)
/* 3970 */ lw     $a2, 0x0($v0)
/* 3974 */ lwc1   $f0, 0x4($a2)
/* 3978 */ c.le.s $f0, $f2
.L397C:
/* 397C */ lw     $t8, 0x28($sp)
/* 3980 */ bc1fl  .L3A90
/* 3984 */ or     $v0, $zero, $zero
/* 3988 */ lw     $t1, 0xC($a2)
/* 398C */ bnel   $t8, $t1, .L3A90
/* 3990 */ or     $v0, $zero, $zero
/* 3994 */ bnez   $t0, .L39B8
/* 3998 */ lui    $at, 0x3F40
/* 399C */ lwc1   $f4, 0x8($a2)
/* 39A0 */ mtc1   $at, $f6
/* 39A4 */ nop
/* 39A8 */ c.le.s $f6, $f4
/* 39AC */ nop
/* 39B0 */ bc1tl  .L39DC
/* 39B4 */ lhu    $t9, 0xFA($a2)
.L39B8:
/* 39B8 */ beqz   $t0, .L3A8C
/* 39BC */ lui    $at, 0x3E80
/* 39C0 */ mtc1   $at, $f8
/* 39C4 */ lwc1   $f10, 0x8($a2)
/* 39C8 */ c.le.s $f10, $f8
/* 39CC */ nop
/* 39D0 */ bc1fl  .L3A90
/* 39D4 */ or     $v0, $zero, $zero
/* 39D8 */ lhu    $t9, 0xFA($a2)
.L39DC:
/* 39DC */ andi   $t2, $t9, 0x8
/* 39E0 */ beqz   $t2, .L3A2C
/* 39E4 */ nop
/* 39E8 */ lbu    $t3, 0x101($a2)
/* 39EC */ lw     $t9, GOT_text($gp)
/* 39F0 */ addiu  $a0, $zero, 0xB
/* 39F4 */ addiu  $t4, $t3, 0x1
/* 39F8 */ sb     $t4, 0x101($a2)
/* 39FC */ lw     $t5, 0x0($v0)
/* 3A00 */ addiu  $t9, $t9, %lo(KT_Rex_pushState)
/* 3A04 */ jalr   $t9
/* 3A08 */ sb     $zero, 0xFD($t5)
/* 3A0C */ lw     $gp, 0x18($sp)
/* 3A10 */ addiu  $a0, $zero, 0x4
/* 3A14 */ lw     $t9, GOT_text($gp)
/* 3A18 */ addiu  $t9, $t9, %lo(KT_Rex_pushState)
/* 3A1C */ jalr   $t9
/* 3A20 */ nop
/* 3A24 */ b      .L3A44
/* 3A28 */ lw     $gp, 0x18($sp)
.L3A2C:
/* 3A2C */ lw     $t9, GOT_text($gp)
/* 3A30 */ addiu  $a0, $zero, 0x2
/* 3A34 */ addiu  $t9, $t9, %lo(KT_Rex_pushState)
/* 3A38 */ jalr   $t9
/* 3A3C */ nop
/* 3A40 */ lw     $gp, 0x18($sp)
.L3A44:
/* 3A44 */ lw     $t6, GOT_gDLL_camcontrol($gp)
/* 3A48 */ addiu  $a0, $zero, 0x3
/* 3A4C */ or     $a1, $zero, $zero
/* 3A50 */ lw     $t6, 0x0($t6)
/* 3A54 */ lw     $t7, 0x0($t6)
/* 3A58 */ lw     $t9, 0x24($t7)  # gDLL_camcontrol[8]
/* 3A5C */ jalr   $t9
/* 3A60 */ nop
/* 3A64 */ lw     $gp, 0x18($sp)
/* 3A68 */ addiu  $a0, $zero, 0x572
/* 3A6C */ lw     $t8, GOT_bss($gp)
/* 3A70 */ lw     $t9, GOT_bitTableSet($gp)
/* 3A74 */ lw     $t8, %lo(bss_5C)($t8)
/* 3A78 */ jalr   $t9
/* 3A7C */ lbu    $a1, 0x101($t8)
/* 3A80 */ lw     $gp, 0x18($sp)
/* 3A84 */ b      .L3A90
/* 3A88 */ addiu  $v0, $zero, 0x7
.L3A8C:
/* 3A8C */ or     $v0, $zero, $zero
.L3A90:
/* 3A90 */ lw     $ra, 0x1C($sp)
/* 3A94 */ addiu  $sp, $sp, 0x30
/* 3A98 */ jr     $ra
/* 3A9C */ nop

# logic 11: movement 3, then walks the other way round
glabel KT_Rex_logicTurnBack
/* 3AA0 */ lui    $gp, 0x0
/* 3AA4 */ ori    $gp, $gp, 0x0
/* 3AA8 */ nop
/* 3AAC */ addiu  $sp, $sp, -0x20
/* 3AB0 */ sw     $ra, 0x1C($sp)
/* 3AB4 */ sw     $gp, 0x18($sp)
/* 3AB8 */ sw     $a2, 0x28($sp)
/* 3ABC */ lb     $t6, 0x273($a1)
/* 3AC0 */ beql   $t6, $zero, .L3AF0
/* 3AC4 */ lb     $t0, 0x33A($a1)
/* 3AC8 */ lw     $t7, GOT_gDLL_objfsa($gp)
/* 3ACC */ addiu  $a2, $zero, 0x3
/* 3AD0 */ lw     $t7, 0x0($t7)
/* 3AD4 */ lw     $t8, 0x0($t7)
/* 3AD8 */ lw     $t9, 0x14($t8)  # gDLL_objfsa[4]
/* 3ADC */ jalr   $t9
/* 3AE0 */ nop
/* 3AE4 */ b      .L3BE0
/* 3AE8 */ lw     $gp, 0x18($sp)
/* 3AEC */ lb     $t0, 0x33A($a1)
.L3AF0:
/* 3AF0 */ beql   $t0, $zero, .L3BE4
/* 3AF4 */ or     $v0, $zero, $zero
/* 3AF8 */ lw     $v1, GOT_bss($gp)
/* 3AFC */ addiu  $v1, $v1, %lo(bss_5C)
/* 3B00 */ lw     $v0, 0x0($v1)
/* 3B04 */ lhu    $t1, 0xFA($v0)
/* 3B08 */ xori   $t2, $t1, 0x1
/* 3B0C */ sh     $t2, 0xFA($v0)
/* 3B10 */ lw     $v0, 0x0($v1)
/* 3B14 */ lhu    $t3, 0xFA($v0)
/* 3B18 */ addiu  $t5, $v0, 0x70
/* 3B1C */ addiu  $t1, $v0, 0x10
/* 3B20 */ andi   $t4, $t3, 0x1
/* 3B24 */ beql   $t4, $zero, .L3B74
/* 3B28 */ sw     $t1, 0xD0($v0)
/* 3B2C */ sw     $t5, 0xD0($v0)
/* 3B30 */ lw     $v0, 0x0($v1)
/* 3B34 */ addiu  $t6, $v0, 0x80
/* 3B38 */ sw     $t6, 0xD4($v0)
/* 3B3C */ lw     $v0, 0x0($v1)
/* 3B40 */ addiu  $t7, $v0, 0x90
/* 3B44 */ sw     $t7, 0xD8($v0)
/* 3B48 */ lw     $v0, 0x0($v1)
/* 3B4C */ addiu  $t8, $v0, 0xA0
/* 3B50 */ sw     $t8, 0xDC($v0)
/* 3B54 */ lw     $v0, 0x0($v1)
/* 3B58 */ addiu  $t9, $v0, 0xB0
/* 3B5C */ sw     $t9, 0xE0($v0)
/* 3B60 */ lw     $v0, 0x0($v1)
/* 3B64 */ addiu  $t0, $v0, 0xC0
/* 3B68 */ b      .L3BB0
/* 3B6C */ sw     $t0, 0xE4($v0)
/* 3B70 */ sw     $t1, 0xD0($v0)
.L3B74:
/* 3B74 */ lw     $v0, 0x0($v1)
/* 3B78 */ addiu  $t2, $v0, 0x20
/* 3B7C */ sw     $t2, 0xD4($v0)
/* 3B80 */ lw     $v0, 0x0($v1)
/* 3B84 */ addiu  $t3, $v0, 0x30
/* 3B88 */ sw     $t3, 0xD8($v0)
/* 3B8C */ lw     $v0, 0x0($v1)
/* 3B90 */ addiu  $t4, $v0, 0x40
/* 3B94 */ sw     $t4, 0xDC($v0)
/* 3B98 */ lw     $v0, 0x0($v1)
/* 3B9C */ addiu  $t5, $v0, 0x50
/* 3BA0 */ sw     $t5, 0xE0($v0)
/* 3BA4 */ lw     $v0, 0x0($v1)
/* 3BA8 */ addiu  $t6, $v0, 0x60
/* 3BAC */ sw     $t6, 0xE4($v0)
.L3BB0:
/* 3BB0 */ lw     $t9, GOT_text($gp)
/* 3BB4 */ lw     $a1, 0x0($v1)
/* 3BB8 */ addiu  $t9, $t9, %lo(KT_Rex_getProgress)
/* 3BBC */ jalr   $t9
/* 3BC0 */ nop
/* 3BC4 */ lw     $gp, 0x18($sp)
/* 3BC8 */ addiu  $v0, $zero, 0x3
/* 3BCC */ lw     $v1, GOT_bss($gp)
/* 3BD0 */ addiu  $v1, $v1, %lo(bss_5C)
/* 3BD4 */ lw     $t7, 0x0($v1)
/* 3BD8 */ b      .L3BE4
/* 3BDC */ swc1   $f0, 0x8($t7)
.L3BE0:
/* 3BE0 */ or     $v0, $zero, $zero
.L3BE4:
/* 3BE4 */ lw     $ra, 0x1C($sp)
/* 3BE8 */ addiu  $sp, $sp, 0x20
/* 3BEC */ jr     $ra
/* 3BF0 */ nop
/* 3BF4 */ nop
/* 3BF8 */ nop
/* 3BFC */ nop

dll_rodata
ro_0:
    .asciz "TREX: state stack overflow\n"
    .balign 4
    .asciz "State Error!!!\n"
    .balign 4
ro_2C:
    .word 0x3DCCCCCD  # 0.1f
ro_30:
    .word 0x3DCCCCCD  # 0.1f
ro_34:
    .word 0xC6527800  # -13470f
jtbl_38:
    .gpword .L1210
    .gpword .L122C
    .gpword .L1248
    .gpword .L1264
    .gpword .L1280
ro_4C:
    .word 0x3DCCCCCD  # 0.1f
ro_50:
    .word 0x3DCCCCCD  # 0.1f
ro_54:
    .word 0x3DCCCCCD  # 0.1f
ro_58:
    .word 0x3C23D70A  # 0.01f
ro_5C:
    .word 0x3BA3D70A  # 0.005f
ro_60:
    .word 0x3BA3D70A  # 0.005f
ro_64:
    .word 0x3BC49BA6  # 0.006f
ro_68:
    .word 0x3C23D70A  # 0.01f
ro_6C:
    .word 0x3ADED289  # 0.0017f
ro_70:
    .word 0x3F333333  # 0.7f
ro_74:
    .word 0x3E99999A  # 0.3f
    .word 0x00000000
    .word 0x00000000

dll_data
data_0:
    .word 0x00000002
    .word 0x00000002
data_8:
    .word 0x00090012
    .word 0x00120000
data_10:
    .word 0x00010002
    .word 0x00030000
data_18:
    .word 0x00040006
    .word 0x00060000
data_20:
    .word 0x0008000E
    .word 0x00100011
    .word 0x00100011
data_2C:
    .word 0x00010004
    .word 0x00100000
data_34:
    .word 0x00020008
    .word 0x00200000
data_3C:
    .word 0x40004000  # 2.00391f
    .word 0x40000000  # 2f
data_44:
    .word 0x80008000
    .word 0x80000000
data_4C:
    .word 0x00400080
    .word 0x01000000
data_54:
    .word 0x3BC49BA6  # 0.006f
    .word 0x3B449BA6  # 0.003f
    .word 0x3B449BA6  # 0.003f
data_60:
    .word 0x3BB43958  # 0.0055f
    .word 0x3C449BA6  # 0.012f
    .word 0x3C449BA6  # 0.012f
data_6C:
    .word 0x00000000
    .word 0x3CCCCCCD  # 0.025f
    .word 0x3CCCCCCD  # 0.025f
data_78:
    .word 0x3F800000  # 1f
    .word 0x3F79999A  # 0.975f
    .word 0x3F79999A  # 0.975f
data_84:
    .word 0x06FA06FB
data_88:
    .word 0x069106FD
data_8C:
    .word 0x06FE0000
data_90:
    .word 0x025B025C
data_94:
    .word 0x00032136
    .word 0x0003213D
    .word 0x00032128
    .word 0x0003212F
data_A4:
    .word 0x00032130
    .word 0x00032137
    .word 0x00032123
    .word 0x00032129
data_B4:
    .word 0x00032367
    .word 0x00032369
    .word 0x0003236A
    .word 0x00032365
data_C4:
    .word 0x00032132
    .word 0x00032139
    .word 0x00032124
    .word 0x0003212B
data_D4:
    .word 0x05660567
    .word 0x05680569
data_DC:
    .word 0x05600561
    .word 0x05620563
data_E4:
    .word 0x00000000
data_E8:
    .word 0x02080104
data_EC:
    .word 0x00000006
    .word 0x00000069
    .word 0x00000069
    .word 0x000000FF
    .word 0x00000000

dll_bss
bss_0: .space 0x28
bss_28: .space 0x30
bss_58: .space 0x4
bss_5C: .space 0x4
bss_60: .space 0x2
bss_62: .space 0x2
bss_64: .space 0x4
bss_68: .space 0x4
bss_6C: .space 0x4
bss_70: .space 0x4
bss_74: .space 0xC
