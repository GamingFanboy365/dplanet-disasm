# DLL 235 (id 0x801A): Swoop (objects: Swoop)
# text 0x2E80, rodata 0x50, data 0x50, bss 0x20
.include "dll.inc"

dll_header 7, 1, 1
dll_ctor   Swoop_ctor
dll_dtor   Swoop_dtor
dll_export Swoop_setup  # 0
dll_export Swoop_control  # 1
dll_export Swoop_update  # 2
dll_export Swoop_print  # 3
dll_export Swoop_free  # 4
dll_export Swoop_getModelFlags  # 5
dll_export Swoop_getStateSize  # 6
dll_header_end

dll_got
got_import gDLL_baddiecontrol, 0x10
got_import objSetAnim, 0x14
got_import bzero, 0x18
got_import objHitsOff, 0x1C
got_import objPopMessage, 0x20
got_import gDLL_partfx, 0x24
got_import objFindNearestById, 0x28
got_import objGetPlayer, 0x2C
got_import gDLL_animseq, 0x30
got_import D_8008C958, 0x34
got_import objAdvanceAnim, 0x38
got_import gDLL_objfsa, 0x3C
got_import dlTriangles, 0x40
got_import curveCardinal, 0x44
got_import sqrtf, 0x48
got_import camGetActive, 0x4C
got_import camPushTransform, 0x50
got_import objDrawModel, 0x54
got_import dlSetPrimColour, 0x58
got_import texSetup, 0x5C
got_import D_80092A70, 0x60
got_import D_80092A74, 0x64
got_import objFreeObjectType, 0x68
got_import objFreeObject, 0x6C
got_import gDLL_curves, 0x70
got_import curveMoveAdvance, 0x74
got_import arctan2Table, 0x78
got_import angleDiff, 0x7C
got_import D_8008C950, 0x80
got_import cosTable, 0x84
got_import sinTable, 0x88
got_import objSetAttack, 0x8C
got_import hitAddExtraObject, 0x90
got_import objMove, 0x94
got_import objHitsOn, 0x98
got_import bitTableGet, 0x9C
got_import bitTableSet, 0xA0
got_import mathRnd, 0xA4
got_import objAddHit, 0xA8
got_import objSendMessageToAll, 0xAC
dll_gp_relocs
    .word Swoop_initStates
    .word Swoop_ctor
    .word Swoop_setup
    .word Swoop_handleMessages
    .word Swoop_hitEffect
    .word Swoop_control
    .word Swoop_update
    .word Swoop_drawPathPiece
    .word Swoop_curveLength
    .word Swoop_drawPath
    .word Swoop_print
    .word Swoop_free
    .word Swoop_flyAlongCurve
    .word Swoop_isMovingAway
    .word Swoop_flyToPoint
    .word Swoop_drift
    .word Swoop_moveStateFlyRound
    .word Swoop_moveStateAttackPlayer
    .word Swoop_moveStateAttackHighTop
    .word Swoop_moveStateCarryPlayer
    .word Swoop_moveStateLetGo
    .word Swoop_moveStateDie
    .word Swoop_moveStateDead
dll_data_relocs
dll_got_end

dll_text

# same code as BigScorpionRobo_initStates: fills the tables of 7 move states and 1 logic state
glabel Swoop_initStates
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
/* 0034 */ lw     $at, GOT_bss($gp)
/* 0038 */ addiu  $t6, $t6, %lo(Swoop_moveStateFlyRound)
/* 003C */ addiu  $t7, $t7, %lo(Swoop_moveStateAttackPlayer)
/* 0040 */ addiu  $t8, $t8, %lo(Swoop_moveStateCarryPlayer)
/* 0044 */ addiu  $t9, $t9, %lo(Swoop_moveStateLetGo)
/* 0048 */ addiu  $t0, $t0, %lo(Swoop_moveStateDie)
/* 004C */ addiu  $t1, $t1, %lo(Swoop_moveStateDead)
/* 0050 */ addiu  $t2, $t2, %lo(Swoop_moveStateAttackHighTop)
/* 0054 */ sw     $t6, 0x0($v0)
/* 0058 */ sw     $t7, 0x4($v0)
/* 005C */ sw     $t8, 0x8($v0)
/* 0060 */ sw     $t9, 0xC($v0)
/* 0064 */ sw     $t0, 0x10($v0)
/* 0068 */ sw     $t1, 0x14($v0)
/* 006C */ sw     $t2, 0x18($v0)
/* 0070 */ addiu  $t3, $t3, %lo(Swoop_stateEmpty)
/* 0074 */ sw     $t3, %lo(bss_1C)($at)
/* 0078 */ jr     $ra
/* 007C */ nop

glabel Swoop_ctor
/* 0080 */ lui    $gp, 0x0
/* 0084 */ ori    $gp, $gp, 0x0
/* 0088 */ nop
/* 008C */ addiu  $sp, $sp, -0x20
/* 0090 */ sw     $ra, 0x1C($sp)
/* 0094 */ sw     $gp, 0x18($sp)
/* 0098 */ sw     $a0, 0x20($sp)
/* 009C */ lw     $t9, GOT_text($gp)
/* 00A0 */ addiu  $t9, $t9, %lo(Swoop_initStates)
/* 00A4 */ jalr   $t9
/* 00A8 */ nop
/* 00AC */ lw     $gp, 0x18($sp)
/* 00B0 */ lw     $ra, 0x1C($sp)
/* 00B4 */ addiu  $sp, $sp, 0x20
/* 00B8 */ jr     $ra
/* 00BC */ nop

glabel Swoop_dtor
/* 00C0 */ sw     $a0, 0x0($sp)
/* 00C4 */ jr     $ra
/* 00C8 */ nop

# export 0
glabel Swoop_setup
/* 00CC */ lui    $gp, 0x0
/* 00D0 */ ori    $gp, $gp, 0x0
/* 00D4 */ nop
/* 00D8 */ addiu  $sp, $sp, -0x48
/* 00DC */ sw     $s1, 0x2C($sp)
/* 00E0 */ or     $s1, $a0, $zero
/* 00E4 */ sw     $ra, 0x34($sp)
/* 00E8 */ sw     $gp, 0x30($sp)
/* 00EC */ sw     $s0, 0x28($sp)
/* 00F0 */ lw     $s0, 0xB8($s1)
/* 00F4 */ beqz   $a2, .L100
/* 00F8 */ addiu  $v0, $zero, 0x16
/* 00FC */ addiu  $v0, $zero, 0x17
.L100:
/* 0100 */ lbu    $t6, 0x2B($a1)
/* 0104 */ addiu  $t0, $zero, 0x1
/* 0108 */ addiu  $t1, $zero, 0x108
/* 010C */ andi   $t7, $t6, 0x20
/* 0110 */ bnez   $t7, .L120
/* 0114 */ lui    $at, 0x41A0
/* 0118 */ ori    $t8, $v0, 0x8
/* 011C */ andi   $v0, $t8, 0xFF
.L120:
/* 0120 */ lw     $t2, GOT_gDLL_baddiecontrol($gp)
/* 0124 */ mtc1   $at, $f4
/* 0128 */ sw     $t0, 0x10($sp)
/* 012C */ lw     $t2, 0x0($t2)
/* 0130 */ sw     $t1, 0x14($sp)
/* 0134 */ sw     $v0, 0x18($sp)
/* 0138 */ swc1   $f4, 0x1C($sp)
/* 013C */ lw     $t3, 0x0($t2)
/* 0140 */ or     $a0, $s1, $zero
/* 0144 */ or     $a2, $s0, $zero
/* 0148 */ lw     $t9, 0x58($t3)  # gDLL_baddiecontrol[21]
/* 014C */ addiu  $a3, $zero, 0x7
/* 0150 */ jalr   $t9
/* 0154 */ nop
/* 0158 */ lw     $gp, 0x30($sp)
/* 015C */ sw     $zero, 0xBC($s1)
/* 0160 */ or     $a0, $s1, $zero
/* 0164 */ lw     $t9, GOT_objSetAnim($gp)
/* 0168 */ or     $a1, $zero, $zero
/* 016C */ lui    $a2, 0x3F80
/* 0170 */ jalr   $t9
/* 0174 */ or     $a3, $zero, $zero
/* 0178 */ lw     $gp, 0x30($sp)
/* 017C */ lw     $a0, 0x3F4($s0)
/* 0180 */ addiu  $a1, $zero, 0x90
/* 0184 */ lw     $t9, GOT_bzero($gp)
/* 0188 */ sw     $a0, 0x3C($sp)
/* 018C */ jalr   $t9
/* 0190 */ nop
/* 0194 */ lw     $a2, 0x3C($sp)
/* 0198 */ lw     $gp, 0x30($sp)
/* 019C */ lui    $at, 0x4120
/* 01A0 */ lbu    $t5, 0x8C($a2)
/* 01A4 */ mtc1   $at, $f6
/* 01A8 */ lw     $at, GOT_ro($gp)
/* 01AC */ ori    $t7, $t5, 0x80
/* 01B0 */ andi   $t8, $t7, 0xCF
/* 01B4 */ sb     $t7, 0x8C($a2)
/* 01B8 */ sh     $zero, 0x7E($a2)
/* 01BC */ sb     $t8, 0x8C($a2)
/* 01C0 */ swc1   $f6, 0x4($a2)
/* 01C4 */ lwc1   $f8, %lo(ro_0)($at)
/* 01C8 */ lw     $at, GOT_ro($gp)
/* 01CC */ addiu  $t2, $zero, 0xC
/* 01D0 */ swc1   $f8, 0x18($a2)
/* 01D4 */ lwc1   $f10, %lo(ro_4)($at)
/* 01D8 */ sh     $zero, 0x82($a2)
/* 01DC */ lui    $at, 0x100
/* 01E0 */ swc1   $f10, 0x10($a2)
/* 01E4 */ lw     $t0, 0x0($s0)
/* 01E8 */ sh     $zero, 0x26C($s0)
/* 01EC */ sh     $zero, 0x268($s0)
/* 01F0 */ or     $t1, $t0, $at
/* 01F4 */ sw     $t1, 0x0($s0)
/* 01F8 */ sb     $t2, 0x348($s0)
/* 01FC */ sh     $zero, 0x3B6($s0)
/* 0200 */ sb     $zero, 0x3B4($s0)
/* 0204 */ sb     $zero, 0x25B($s0)
/* 0208 */ lw     $t9, GOT_objHitsOff($gp)
/* 020C */ or     $a0, $s1, $zero
/* 0210 */ jalr   $t9
/* 0214 */ nop
/* 0218 */ lw     $gp, 0x30($sp)
/* 021C */ lw     $ra, 0x34($sp)
/* 0220 */ lw     $s0, 0x28($sp)
/* 0224 */ lw     $s1, 0x2C($sp)
/* 0228 */ jr     $ra
/* 022C */ addiu  $sp, $sp, 0x48

# messages of a trigger (object 0x230): 0x80 allows the attack on the player, 0x81 ends it
glabel Swoop_handleMessages
/* 0230 */ lui    $gp, 0x0
/* 0234 */ ori    $gp, $gp, 0x0
/* 0238 */ nop
/* 023C */ addiu  $sp, $sp, -0x50
/* 0240 */ sw     $s7, 0x34($sp)
/* 0244 */ sw     $s6, 0x30($sp)
/* 0248 */ sw     $s5, 0x2C($sp)
/* 024C */ sw     $s4, 0x28($sp)
/* 0250 */ sw     $s0, 0x18($sp)
/* 0254 */ or     $s0, $a1, $zero
/* 0258 */ or     $s4, $a0, $zero
/* 025C */ addiu  $s5, $sp, 0x48
/* 0260 */ addiu  $s6, $sp, 0x4C
/* 0264 */ addiu  $s7, $sp, 0x44
/* 0268 */ sw     $ra, 0x3C($sp)
/* 026C */ sw     $gp, 0x38($sp)
/* 0270 */ sw     $s3, 0x24($sp)
/* 0274 */ sw     $s2, 0x20($sp)
/* 0278 */ sw     $s1, 0x1C($sp)
/* 027C */ lw     $t9, GOT_objPopMessage($gp)
/* 0280 */ sw     $zero, 0x44($sp)
/* 0284 */ or     $a0, $s4, $zero
/* 0288 */ or     $a1, $s5, $zero
/* 028C */ or     $a2, $s6, $zero
/* 0290 */ jalr   $t9
/* 0294 */ or     $a3, $s7, $zero
/* 0298 */ beqz   $v0, .L318
/* 029C */ lw     $gp, 0x38($sp)
/* 02A0 */ addiu  $s3, $zero, 0x81
/* 02A4 */ addiu  $s2, $zero, 0x80
/* 02A8 */ addiu  $s1, $zero, 0x230
.L2AC:
/* 02AC */ lw     $t6, 0x4C($sp)
/* 02B0 */ lw     $v0, 0x48($sp)
/* 02B4 */ or     $a0, $s4, $zero
/* 02B8 */ lh     $t7, 0x46($t6)
/* 02BC */ bne    $s1, $t7, .L2FC
/* 02C0 */ nop
/* 02C4 */ beql   $v0, $s2, .L2E0
/* 02C8 */ lbu    $t8, 0x8C($s0)
/* 02CC */ beql   $v0, $s3, .L2F4
/* 02D0 */ lbu    $t1, 0x8C($s0)
/* 02D4 */ b      .L2FC
/* 02D8 */ nop
/* 02DC */ lbu    $t8, 0x8C($s0)
.L2E0:
/* 02E0 */ andi   $t9, $t8, 0xFFCF
/* 02E4 */ ori    $t0, $t9, 0x10
/* 02E8 */ b      .L2FC
/* 02EC */ sb     $t0, 0x8C($s0)
/* 02F0 */ lbu    $t1, 0x8C($s0)
.L2F4:
/* 02F4 */ andi   $t2, $t1, 0xFFCF
/* 02F8 */ sb     $t2, 0x8C($s0)
.L2FC:
/* 02FC */ lw     $t9, GOT_objPopMessage($gp)
/* 0300 */ or     $a1, $s5, $zero
/* 0304 */ or     $a2, $s6, $zero
/* 0308 */ jalr   $t9
/* 030C */ or     $a3, $s7, $zero
/* 0310 */ bnez   $v0, .L2AC
/* 0314 */ lw     $gp, 0x38($sp)
.L318:
/* 0318 */ lw     $ra, 0x3C($sp)
/* 031C */ lw     $s0, 0x18($sp)
/* 0320 */ lw     $s1, 0x1C($sp)
/* 0324 */ lw     $s2, 0x20($sp)
/* 0328 */ lw     $s3, 0x24($sp)
/* 032C */ lw     $s4, 0x28($sp)
/* 0330 */ lw     $s5, 0x2C($sp)
/* 0334 */ lw     $s6, 0x30($sp)
/* 0338 */ lw     $s7, 0x34($sp)
/* 033C */ jr     $ra
/* 0340 */ addiu  $sp, $sp, 0x50

# particles 0x323 and 0x324 at the hit point, kind chosen by the player's export 19 (0 to 3)
glabel Swoop_hitEffect
/* 0344 */ lui    $gp, 0x0
/* 0348 */ ori    $gp, $gp, 0x0
/* 034C */ nop
/* 0350 */ addiu  $sp, $sp, -0x48
/* 0354 */ sw     $s2, 0x28($sp)
/* 0358 */ sw     $s1, 0x24($sp)
/* 035C */ sw     $s0, 0x20($sp)
/* 0360 */ or     $s0, $a0, $zero
/* 0364 */ or     $s1, $a1, $zero
/* 0368 */ or     $s2, $a2, $zero
/* 036C */ sw     $ra, 0x34($sp)
/* 0370 */ sw     $gp, 0x30($sp)
/* 0374 */ sw     $s3, 0x2C($sp)
/* 0378 */ beqz   $s2, .L478
/* 037C */ slti   $at, $s0, 0x4
/* 0380 */ bnez   $at, .L38C
/* 0384 */ nop
/* 0388 */ addiu  $s0, $zero, 0x3
.L38C:
/* 038C */ lw     $t7, GOT_data($gp)
/* 0390 */ sll    $t6, $s0, 1
/* 0394 */ lw     $s3, GOT_gDLL_partfx($gp)
/* 0398 */ addiu  $t7, $t7, %lo(data_20)
/* 039C */ addu   $v0, $t6, $t7
/* 03A0 */ lh     $t8, 0x0($v0)
/* 03A4 */ addiu  $t9, $zero, -0x1
/* 03A8 */ lui    $a3, 0x20
/* 03AC */ mtc1   $t8, $f4
/* 03B0 */ ori    $a3, $a3, 0x1
/* 03B4 */ or     $a0, $s2, $zero
/* 03B8 */ cvt.s.w $f6, $f4
/* 03BC */ addiu  $a1, $zero, 0x323
/* 03C0 */ or     $a2, $s1, $zero
/* 03C4 */ swc1   $f6, 0x8($s1)
/* 03C8 */ lw     $t0, 0x0($s3)
/* 03CC */ sw     $v0, 0x3C($sp)
/* 03D0 */ sw     $zero, 0x14($sp)
/* 03D4 */ sw     $t9, 0x10($sp)
/* 03D8 */ lw     $t1, 0x0($t0)
/* 03DC */ lw     $t9, 0x8($t1)  # gDLL_partfx[1]
/* 03E0 */ jalr   $t9
/* 03E4 */ nop
/* 03E8 */ lwc1   $f8, 0xC($s1)
/* 03EC */ lwc1   $f10, 0xC($s2)
/* 03F0 */ lw     $v0, 0x3C($sp)
/* 03F4 */ lw     $gp, 0x30($sp)
/* 03F8 */ sub.s  $f16, $f8, $f10
/* 03FC */ lwc1   $f18, 0x10($s1)
/* 0400 */ lwc1   $f8, 0x14($s1)
/* 0404 */ addiu  $s0, $zero, 0x3
/* 0408 */ swc1   $f16, 0xC($s1)
/* 040C */ lwc1   $f4, 0x10($s2)
/* 0410 */ sub.s  $f6, $f18, $f4
/* 0414 */ swc1   $f6, 0x10($s1)
/* 0418 */ lwc1   $f10, 0x14($s2)
/* 041C */ sub.s  $f16, $f8, $f10
/* 0420 */ swc1   $f16, 0x14($s1)
/* 0424 */ lh     $t2, 0x0($v0)
/* 0428 */ mtc1   $t2, $f18
/* 042C */ nop
/* 0430 */ cvt.s.w $f4, $f18
/* 0434 */ swc1   $f4, 0x8($s1)
.L438:
/* 0438 */ lw     $t4, 0x0($s3)
/* 043C */ addiu  $t3, $zero, -0x1
/* 0440 */ sw     $t3, 0x10($sp)
/* 0444 */ sw     $zero, 0x14($sp)
/* 0448 */ lw     $t5, 0x0($t4)
/* 044C */ or     $a0, $s2, $zero
/* 0450 */ addiu  $a1, $zero, 0x324
/* 0454 */ lw     $t9, 0x8($t5)  # gDLL_partfx[1]
/* 0458 */ or     $a2, $s1, $zero
/* 045C */ addiu  $a3, $zero, 0x2
/* 0460 */ jalr   $t9
/* 0464 */ nop
/* 0468 */ or     $v0, $s0, $zero
/* 046C */ lw     $gp, 0x30($sp)
/* 0470 */ bnez   $s0, .L438
/* 0474 */ addiu  $s0, $s0, -0x1
.L478:
/* 0478 */ lw     $ra, 0x34($sp)
/* 047C */ lw     $s0, 0x20($sp)
/* 0480 */ lw     $s1, 0x24($sp)
/* 0484 */ lw     $s2, 0x28($sp)
/* 0488 */ lw     $s3, 0x2C($sp)
/* 048C */ jr     $ra
/* 0490 */ addiu  $sp, $sp, 0x48

# export 1
glabel Swoop_control
/* 0494 */ lui    $gp, 0x0
/* 0498 */ ori    $gp, $gp, 0x0
/* 049C */ nop
/* 04A0 */ addiu  $sp, $sp, -0x78
/* 04A4 */ sw     $s0, 0x2C($sp)
/* 04A8 */ or     $s0, $a0, $zero
/* 04AC */ sw     $ra, 0x3C($sp)
/* 04B0 */ sw     $gp, 0x38($sp)
/* 04B4 */ sw     $s2, 0x34($sp)
/* 04B8 */ sw     $s1, 0x30($sp)
/* 04BC */ lw     $at, GOT_ro($gp)
/* 04C0 */ lw     $s1, 0xB8($s0)
/* 04C4 */ lw     $v1, 0x4C($s0)
/* 04C8 */ lwc1   $f4, %lo(ro_8)($at)
/* 04CC */ lw     $s2, 0x3F4($s1)
/* 04D0 */ or     $a0, $s0, $zero
/* 04D4 */ swc1   $f4, 0x64($sp)
/* 04D8 */ lw     $t6, 0x74($s2)
/* 04DC */ bnel   $t6, $zero, .L508
/* 04E0 */ lw     $t7, 0x78($s2)
/* 04E4 */ lw     $t9, GOT_objFindNearestById($gp)
/* 04E8 */ addiu  $a1, $zero, 0x484
/* 04EC */ addiu  $a2, $sp, 0x64
/* 04F0 */ jalr   $t9
/* 04F4 */ sw     $v1, 0x74($sp)
/* 04F8 */ lw     $gp, 0x38($sp)
/* 04FC */ lw     $v1, 0x74($sp)
/* 0500 */ sw     $v0, 0x74($s2)
/* 0504 */ lw     $t7, 0x78($s2)
.L508:
/* 0508 */ bnel   $t7, $zero, .L530
/* 050C */ lw     $t8, 0xDC($s0)
/* 0510 */ lw     $t9, GOT_objGetPlayer($gp)
/* 0514 */ sw     $v1, 0x74($sp)
/* 0518 */ jalr   $t9
/* 051C */ nop
/* 0520 */ lw     $gp, 0x38($sp)
/* 0524 */ lw     $v1, 0x74($sp)
/* 0528 */ sw     $v0, 0x78($s2)
/* 052C */ lw     $t8, 0xDC($s0)
.L530:
/* 0530 */ bnel   $t8, $zero, .L7B8
/* 0534 */ lw     $ra, 0x3C($sp)
/* 0538 */ lw     $t9, 0xE0($s0)
/* 053C */ or     $a0, $s0, $zero
/* 0540 */ or     $a3, $zero, $zero
/* 0544 */ bnez   $t9, .L598
/* 0548 */ nop
/* 054C */ lwc1   $f6, 0x8($v1)
/* 0550 */ lw     $t0, GOT_gDLL_animseq($gp)
/* 0554 */ or     $a1, $s0, $zero
/* 0558 */ swc1   $f6, 0xC($s0)
/* 055C */ lwc1   $f8, 0xC($v1)
/* 0560 */ addiu  $a2, $zero, -0x1
/* 0564 */ swc1   $f8, 0x10($s0)
/* 0568 */ lwc1   $f10, 0x10($v1)
/* 056C */ swc1   $f10, 0x14($s0)
/* 0570 */ lw     $t0, 0x0($t0)
/* 0574 */ lb     $a0, 0x2E($v1)
/* 0578 */ lw     $t1, 0x0($t0)
/* 057C */ lw     $t9, 0x48($t1)  # gDLL_animseq[17]
/* 0580 */ jalr   $t9
/* 0584 */ nop
/* 0588 */ lw     $gp, 0x38($sp)
/* 058C */ addiu  $t2, $zero, 0x1
/* 0590 */ b      .L7B4
/* 0594 */ sw     $t2, 0xE0($s0)
.L598:
/* 0598 */ lw     $t9, GOT_objAdvanceAnim($gp)
/* 059C */ lw     $a2, GOT_D_8008C958($gp)
/* 05A0 */ lw     $a1, 0x0($s2)
/* 05A4 */ jalr   $t9
/* 05A8 */ lw     $a2, 0x0($a2)
/* 05AC */ lbu    $t6, 0x8C($s2)
/* 05B0 */ sll    $t4, $v0, 6
/* 05B4 */ andi   $t5, $t4, 0x40
/* 05B8 */ andi   $t7, $t6, 0xFFBF
/* 05BC */ or     $t8, $t5, $t7
/* 05C0 */ lw     $gp, 0x38($sp)
/* 05C4 */ sb     $t8, 0x8C($s2)
/* 05C8 */ lbu    $t0, 0x3B0($s1)
/* 05CC */ addiu  $t9, $zero, -0x1
/* 05D0 */ andi   $t1, $t0, 0x20
/* 05D4 */ bnez   $t1, .L61C
/* 05D8 */ nop
/* 05DC */ sw     $t9, 0x10($sp)
/* 05E0 */ lh     $t2, 0x3A6($s1)
/* 05E4 */ lw     $t4, GOT_gDLL_baddiecontrol($gp)
/* 05E8 */ or     $a0, $s0, $zero
/* 05EC */ sw     $t2, 0x14($sp)
/* 05F0 */ lh     $t3, 0x3A4($s1)
/* 05F4 */ lw     $t4, 0x0($t4)
/* 05F8 */ or     $a1, $s1, $zero
/* 05FC */ sw     $t3, 0x18($sp)
/* 0600 */ lw     $t6, 0x0($t4)
/* 0604 */ addiu  $a2, $s1, 0x3B2
/* 0608 */ addiu  $a3, $zero, -0x1
/* 060C */ lw     $t9, 0x3C($t6)  # gDLL_baddiecontrol[14]
/* 0610 */ jalr   $t9
/* 0614 */ nop
/* 0618 */ lw     $gp, 0x38($sp)
.L61C:
/* 061C */ lw     $t9, GOT_text($gp)
/* 0620 */ or     $a0, $s0, $zero
/* 0624 */ or     $a1, $s2, $zero
/* 0628 */ addiu  $t9, $t9, %lo(Swoop_handleMessages)
/* 062C */ jalr   $t9
/* 0630 */ nop
/* 0634 */ lb     $t5, 0x348($s1)
/* 0638 */ lw     $gp, 0x38($sp)
/* 063C */ addiu  $t8, $s1, 0x3A8
/* 0640 */ blez   $t5, .L6D8
/* 0644 */ addiu  $t0, $sp, 0x4C
/* 0648 */ lw     $t1, GOT_gDLL_baddiecontrol($gp)
/* 064C */ lh     $a3, 0x39E($s1)
/* 0650 */ lw     $t7, GOT_data($gp)
/* 0654 */ lw     $t1, 0x0($t1)
/* 0658 */ sw     $t0, 0x20($sp)
/* 065C */ addiu  $t7, $t7, %lo(data_0)
/* 0660 */ sw     $t7, 0x14($sp)
/* 0664 */ sw     $t8, 0x1C($sp)
/* 0668 */ sw     $zero, 0x18($sp)
/* 066C */ sw     $zero, 0x10($sp)
/* 0670 */ lw     $t2, 0x0($t1)
/* 0674 */ or     $a0, $s0, $zero
/* 0678 */ or     $a1, $s1, $zero
/* 067C */ lw     $t9, 0x50($t2)  # gDLL_baddiecontrol[19]
/* 0680 */ addiu  $a2, $s1, 0x34C
/* 0684 */ jalr   $t9
/* 0688 */ nop
/* 068C */ beqz   $v0, .L728
/* 0690 */ lw     $gp, 0x38($sp)
/* 0694 */ lw     $t3, 0x78($s2)
/* 0698 */ lw     $a0, 0xC8($t3)
/* 069C */ lw     $t4, 0x68($a0)
/* 06A0 */ lw     $t6, 0x0($t4)
/* 06A4 */ lw     $t9, 0x50($t6)
/* 06A8 */ jalr   $t9
/* 06AC */ nop
/* 06B0 */ lw     $gp, 0x38($sp)
/* 06B4 */ or     $a0, $v0, $zero
/* 06B8 */ addiu  $a1, $sp, 0x4C
/* 06BC */ lw     $t9, GOT_text($gp)
/* 06C0 */ or     $a2, $s0, $zero
/* 06C4 */ addiu  $t9, $t9, %lo(Swoop_hitEffect)
/* 06C8 */ jalr   $t9
/* 06CC */ nop
/* 06D0 */ b      .L728
/* 06D4 */ lw     $gp, 0x38($sp)
.L6D8:
/* 06D8 */ lh     $v0, 0x26C($s1)
/* 06DC */ addiu  $at, $zero, 0x5
/* 06E0 */ beq    $v0, $at, .L728
/* 06E4 */ addiu  $at, $zero, 0x4
/* 06E8 */ beq    $v0, $at, .L728
/* 06EC */ nop
/* 06F0 */ lw     $t5, GOT_gDLL_objfsa($gp)
/* 06F4 */ or     $a0, $s0, $zero
/* 06F8 */ or     $a1, $s1, $zero
/* 06FC */ lw     $t5, 0x0($t5)
/* 0700 */ addiu  $a2, $zero, 0x4
/* 0704 */ lw     $t7, 0x0($t5)
/* 0708 */ lw     $t9, 0x14($t7)  # gDLL_objfsa[4]
/* 070C */ jalr   $t9
/* 0710 */ nop
/* 0714 */ lbu    $t0, 0x8C($s2)
/* 0718 */ lw     $gp, 0x38($sp)
/* 071C */ ori    $t1, $t0, 0x80
/* 0720 */ sb     $t1, 0x8C($s2)
/* 0724 */ sw     $zero, 0x2C8($s1)
.L728:
/* 0728 */ lw     $t2, GOT_gDLL_baddiecontrol($gp)
/* 072C */ or     $a0, $s0, $zero
/* 0730 */ or     $a1, $s1, $zero
/* 0734 */ lw     $t2, 0x0($t2)
/* 0738 */ addiu  $a2, $zero, 0x0
/* 073C */ addiu  $a3, $zero, -0x1
/* 0740 */ lw     $t3, 0x0($t2)
/* 0744 */ lw     $t9, 0x2C($t3)  # gDLL_baddiecontrol[10]
/* 0748 */ jalr   $t9
/* 074C */ nop
/* 0750 */ lw     $gp, 0x38($sp)
/* 0754 */ lw     $t4, 0xC0($s0)
/* 0758 */ or     $a0, $s0, $zero
/* 075C */ lw     $t7, GOT_gDLL_objfsa($gp)
/* 0760 */ lw     $t6, GOT_bss($gp)
/* 0764 */ lw     $t5, GOT_bss($gp)
/* 0768 */ sw     $t4, 0x3AC($s1)
/* 076C */ sw     $zero, 0xC0($s0)
/* 0770 */ lw     $t7, 0x0($t7)
/* 0774 */ lw     $at, GOT_D_8008C958($gp)
/* 0778 */ addiu  $t6, $t6, %lo(bss_0)
/* 077C */ addiu  $t5, $t5, %lo(bss_1C)
/* 0780 */ sw     $t5, 0x14($sp)
/* 0784 */ sw     $t6, 0x10($sp)
/* 0788 */ lw     $t8, 0x0($t7)
/* 078C */ lwc1   $f0, 0x0($at)
/* 0790 */ or     $a1, $s1, $zero
/* 0794 */ lw     $t9, 0x8($t8)  # gDLL_objfsa[1]
/* 0798 */ mfc1   $a2, $f0
/* 079C */ mfc1   $a3, $f0
/* 07A0 */ jalr   $t9
/* 07A4 */ nop
/* 07A8 */ lw     $t0, 0x3AC($s1)
/* 07AC */ lw     $gp, 0x38($sp)
/* 07B0 */ sw     $t0, 0xC0($s0)
.L7B4:
/* 07B4 */ lw     $ra, 0x3C($sp)
.L7B8:
/* 07B8 */ lw     $s0, 0x2C($sp)
/* 07BC */ lw     $s1, 0x30($sp)
/* 07C0 */ lw     $s2, 0x34($sp)
/* 07C4 */ jr     $ra
/* 07C8 */ addiu  $sp, $sp, 0x78

# export 2
glabel Swoop_update
/* 07CC */ lui    $gp, 0x0
/* 07D0 */ ori    $gp, $gp, 0x0
/* 07D4 */ nop
/* 07D8 */ addiu  $sp, $sp, -0x20
/* 07DC */ sw     $ra, 0x1C($sp)
/* 07E0 */ sw     $gp, 0x18($sp)
/* 07E4 */ lw     $v0, 0x54($a0)
/* 07E8 */ lb     $t6, 0x9D($v0)
/* 07EC */ beql   $t6, $zero, .L834
/* 07F0 */ lw     $ra, 0x1C($sp)
/* 07F4 */ lwc1   $f4, 0x34($v0)
/* 07F8 */ mtc1   $zero, $f0
/* 07FC */ swc1   $f4, 0xC($a0)
/* 0800 */ lwc1   $f6, 0x38($v0)
/* 0804 */ swc1   $f6, 0x10($a0)
/* 0808 */ lwc1   $f8, 0x3C($v0)
/* 080C */ sb     $zero, 0x36($a0)
/* 0810 */ swc1   $f0, 0x24($a0)
/* 0814 */ swc1   $f0, 0x28($a0)
/* 0818 */ swc1   $f0, 0x2C($a0)
/* 081C */ swc1   $f8, 0x14($a0)
/* 0820 */ lw     $t9, GOT_objHitsOff($gp)
/* 0824 */ jalr   $t9
/* 0828 */ nop
/* 082C */ lw     $gp, 0x18($sp)
/* 0830 */ lw     $ra, 0x1C($sp)
.L834:
/* 0834 */ addiu  $sp, $sp, 0x20
/* 0838 */ jr     $ra
/* 083C */ nop

# draws one yellow strip, 10 high, between two points
glabel Swoop_drawPathPiece
/* 0840 */ lui    $gp, 0x0
/* 0844 */ ori    $gp, $gp, 0x0
/* 0848 */ nop
/* 084C */ addiu  $sp, $sp, -0x48
/* 0850 */ mtc1   $a2, $f14
/* 0854 */ mtc1   $a3, $f12
/* 0858 */ sw     $ra, 0x1C($sp)
/* 085C */ sw     $gp, 0x18($sp)
/* 0860 */ sw     $a0, 0x48($sp)
/* 0864 */ sw     $a1, 0x4C($sp)
/* 0868 */ lw     $t6, 0x48($sp)
/* 086C */ lw     $t8, 0x4C($sp)
/* 0870 */ lui    $t1, 0x100
/* 0874 */ lw     $t7, 0x0($t6)
/* 0878 */ ori    $t1, $t1, 0x4008
/* 087C */ lui    $at, 0x8000
/* 0880 */ sw     $t7, 0x44($sp)
/* 0884 */ lw     $a3, 0x0($t8)
/* 0888 */ addiu  $t9, $t7, 0x8
/* 088C */ sw     $t9, 0x44($sp)
/* 0890 */ addu   $t2, $a3, $at
/* 0894 */ sw     $t2, 0x4($t7)
/* 0898 */ sw     $t1, 0x0($t7)
/* 089C */ addiu  $a3, $a3, 0x40
/* 08A0 */ addiu  $v0, $a3, 0x30
/* 08A4 */ addiu  $a2, $zero, 0x3
/* 08A8 */ addiu  $a1, $zero, 0x7F
/* 08AC */ addiu  $a0, $zero, 0xFF
.L8B0:
/* 08B0 */ or     $v1, $a2, $zero
/* 08B4 */ sb     $a0, 0xC($v0)
/* 08B8 */ sb     $a0, 0xD($v0)
/* 08BC */ sb     $zero, 0xE($v0)
/* 08C0 */ sb     $a1, 0xF($v0)
/* 08C4 */ sh     $zero, 0x6($v0)
/* 08C8 */ addiu  $v0, $v0, -0x10
/* 08CC */ bnez   $a2, .L8B0
/* 08D0 */ addiu  $a2, $a2, -0x1
/* 08D4 */ trunc.w.s $f4, $f14
/* 08D8 */ lwc1   $f0, 0x60($sp)
/* 08DC */ lui    $at, 0x4120
/* 08E0 */ trunc.w.s $f6, $f12
/* 08E4 */ mfc1   $v0, $f4
/* 08E8 */ mtc1   $at, $f2
/* 08EC */ trunc.w.s $f4, $f0
/* 08F0 */ mfc1   $t5, $f6
/* 08F4 */ sh     $v0, 0x0($a3)
/* 08F8 */ lw     $a1, GOT_data($gp)
/* 08FC */ sh     $t5, 0x2($a3)
/* 0900 */ lwc1   $f8, 0x58($sp)
/* 0904 */ mfc1   $t9, $f4
/* 0908 */ addiu  $a2, $zero, 0x2
/* 090C */ trunc.w.s $f10, $f8
/* 0910 */ addiu  $a1, $a1, %lo(data_28)
/* 0914 */ mfc1   $v1, $f10
/* 0918 */ add.s  $f10, $f12, $f2
/* 091C */ sh     $v1, 0x4($a3)
/* 0920 */ lwc1   $f16, 0x5C($sp)
/* 0924 */ sh     $t9, 0x12($a3)
/* 0928 */ trunc.w.s $f18, $f16
/* 092C */ trunc.w.s $f16, $f10
/* 0930 */ mfc1   $a0, $f18
/* 0934 */ add.s  $f18, $f0, $f2
/* 0938 */ sh     $a0, 0x10($a3)
/* 093C */ lwc1   $f6, 0x64($sp)
/* 0940 */ mfc1   $t3, $f16
/* 0944 */ trunc.w.s $f4, $f18
/* 0948 */ sh     $v0, 0x20($a3)
/* 094C */ sh     $v1, 0x24($a3)
/* 0950 */ trunc.w.s $f8, $f6
/* 0954 */ mfc1   $t5, $f4
/* 0958 */ sh     $a0, 0x30($a3)
/* 095C */ sh     $t3, 0x22($a3)
/* 0960 */ mfc1   $t0, $f8
/* 0964 */ sh     $t5, 0x32($a3)
/* 0968 */ addiu  $a0, $sp, 0x44
/* 096C */ sh     $t0, 0x14($a3)
/* 0970 */ sh     $t0, 0x34($a3)
/* 0974 */ lw     $t9, GOT_dlTriangles($gp)
/* 0978 */ sw     $a3, 0x40($sp)
/* 097C */ jalr   $t9
/* 0980 */ nop
/* 0984 */ lw     $t6, 0x44($sp)
/* 0988 */ lw     $t8, 0x48($sp)
/* 098C */ lw     $a3, 0x40($sp)
/* 0990 */ lw     $gp, 0x18($sp)
/* 0994 */ sw     $t6, 0x0($t8)
/* 0998 */ lw     $t7, 0x4C($sp)
/* 099C */ sw     $a3, 0x0($t7)
/* 09A0 */ lw     $ra, 0x1C($sp)
/* 09A4 */ jr     $ra
/* 09A8 */ addiu  $sp, $sp, 0x48

# length of a curve piece with 4 control points, measured in arg4 steps
glabel Swoop_curveLength
/* 09AC */ lui    $gp, 0x0
/* 09B0 */ ori    $gp, $gp, 0x0
/* 09B4 */ nop
/* 09B8 */ addiu  $sp, $sp, -0xA0
/* 09BC */ sdc1   $f20, 0x18($sp)
/* 09C0 */ sw     $s4, 0x5C($sp)
/* 09C4 */ sw     $s3, 0x58($sp)
/* 09C8 */ sw     $s2, 0x54($sp)
/* 09CC */ sw     $s1, 0x50($sp)
/* 09D0 */ mtc1   $zero, $f20
/* 09D4 */ or     $s1, $a0, $zero
/* 09D8 */ or     $s2, $a1, $zero
/* 09DC */ or     $s3, $a2, $zero
/* 09E0 */ or     $s4, $a3, $zero
/* 09E4 */ sw     $ra, 0x64($sp)
/* 09E8 */ sw     $gp, 0x60($sp)
/* 09EC */ sw     $s0, 0x4C($sp)
/* 09F0 */ sdc1   $f30, 0x40($sp)
/* 09F4 */ sdc1   $f28, 0x38($sp)
/* 09F8 */ sdc1   $f26, 0x30($sp)
/* 09FC */ sdc1   $f24, 0x28($sp)
/* 0A00 */ sdc1   $f22, 0x20($sp)
/* 0A04 */ swc1   $f20, 0x88($sp)
/* 0A08 */ lw     $t9, GOT_curveCardinal($gp)
/* 0A0C */ lw     $a3, 0x0($s4)
/* 0A10 */ lw     $a2, 0x0($s3)
/* 0A14 */ lwc1   $f14, 0x0($s2)
/* 0A18 */ lwc1   $f12, 0x0($s1)
/* 0A1C */ mov.s  $f22, $f20
/* 0A20 */ jalr   $t9
/* 0A24 */ swc1   $f20, 0x10($sp)
/* 0A28 */ lw     $gp, 0x60($sp)
/* 0A2C */ lwc1   $f12, 0x4($s1)
/* 0A30 */ lwc1   $f14, 0x4($s2)
/* 0A34 */ lw     $t9, GOT_curveCardinal($gp)
/* 0A38 */ lw     $a2, 0x4($s3)
/* 0A3C */ lw     $a3, 0x4($s4)
/* 0A40 */ mov.s  $f28, $f0
/* 0A44 */ jalr   $t9
/* 0A48 */ swc1   $f20, 0x10($sp)
/* 0A4C */ lw     $gp, 0x60($sp)
/* 0A50 */ swc1   $f0, 0x80($sp)
/* 0A54 */ lw     $a3, 0x8($s4)
/* 0A58 */ lw     $t9, GOT_curveCardinal($gp)
/* 0A5C */ lw     $a2, 0x8($s3)
/* 0A60 */ lwc1   $f14, 0x8($s2)
/* 0A64 */ lwc1   $f12, 0x8($s1)
/* 0A68 */ jalr   $t9
/* 0A6C */ swc1   $f20, 0x10($sp)
/* 0A70 */ lw     $v0, 0xB0($sp)
/* 0A74 */ lw     $gp, 0x60($sp)
/* 0A78 */ mov.s  $f30, $f0
/* 0A7C */ beqz   $v0, .LB60
/* 0A80 */ addiu  $s0, $v0, -0x1
/* 0A84 */ mtc1   $v0, $f6
/* 0A88 */ lui    $at, 0x3F80
/* 0A8C */ mtc1   $at, $f4
/* 0A90 */ cvt.s.w $f8, $f6
/* 0A94 */ div.s  $f0, $f4, $f8
/* 0A98 */ swc1   $f0, 0x6C($sp)
.LA9C:
/* 0A9C */ lwc1   $f0, 0x6C($sp)
/* 0AA0 */ lw     $t9, GOT_curveCardinal($gp)
/* 0AA4 */ lwc1   $f12, 0x0($s1)
/* 0AA8 */ add.s  $f22, $f22, $f0
/* 0AAC */ lwc1   $f14, 0x0($s2)
/* 0AB0 */ lw     $a2, 0x0($s3)
/* 0AB4 */ lw     $a3, 0x0($s4)
/* 0AB8 */ jalr   $t9
/* 0ABC */ swc1   $f22, 0x10($sp)
/* 0AC0 */ lw     $gp, 0x60($sp)
/* 0AC4 */ lwc1   $f12, 0x4($s1)
/* 0AC8 */ lwc1   $f14, 0x4($s2)
/* 0ACC */ lw     $t9, GOT_curveCardinal($gp)
/* 0AD0 */ lw     $a2, 0x4($s3)
/* 0AD4 */ lw     $a3, 0x4($s4)
/* 0AD8 */ mov.s  $f20, $f0
/* 0ADC */ jalr   $t9
/* 0AE0 */ swc1   $f22, 0x10($sp)
/* 0AE4 */ lw     $gp, 0x60($sp)
/* 0AE8 */ lwc1   $f12, 0x8($s1)
/* 0AEC */ lwc1   $f14, 0x8($s2)
/* 0AF0 */ lw     $t9, GOT_curveCardinal($gp)
/* 0AF4 */ lw     $a2, 0x8($s3)
/* 0AF8 */ lw     $a3, 0x8($s4)
/* 0AFC */ mov.s  $f24, $f0
/* 0B00 */ jalr   $t9
/* 0B04 */ swc1   $f22, 0x10($sp)
/* 0B08 */ sub.s  $f2, $f20, $f28
/* 0B0C */ lwc1   $f10, 0x80($sp)
/* 0B10 */ lw     $gp, 0x60($sp)
/* 0B14 */ sub.s  $f16, $f0, $f30
/* 0B18 */ mul.s  $f18, $f2, $f2
/* 0B1C */ lw     $t9, GOT_sqrtf($gp)
/* 0B20 */ sub.s  $f14, $f24, $f10
/* 0B24 */ mov.s  $f26, $f0
/* 0B28 */ mul.s  $f6, $f14, $f14
/* 0B2C */ add.s  $f4, $f18, $f6
/* 0B30 */ mul.s  $f8, $f16, $f16
/* 0B34 */ jalr   $t9
/* 0B38 */ add.s  $f12, $f4, $f8
/* 0B3C */ lwc1   $f10, 0x88($sp)
/* 0B40 */ or     $v0, $s0, $zero
/* 0B44 */ lw     $gp, 0x60($sp)
/* 0B48 */ add.s  $f18, $f10, $f0
/* 0B4C */ mov.s  $f28, $f20
/* 0B50 */ mov.s  $f30, $f26
/* 0B54 */ swc1   $f18, 0x88($sp)
/* 0B58 */ bnez   $s0, .LA9C
/* 0B5C */ addiu  $s0, $s0, -0x1
.LB60:
/* 0B60 */ lwc1   $f0, 0x88($sp)
/* 0B64 */ lw     $ra, 0x64($sp)
/* 0B68 */ ldc1   $f20, 0x18($sp)
/* 0B6C */ ldc1   $f22, 0x20($sp)
/* 0B70 */ ldc1   $f24, 0x28($sp)
/* 0B74 */ ldc1   $f26, 0x30($sp)
/* 0B78 */ ldc1   $f28, 0x38($sp)
/* 0B7C */ ldc1   $f30, 0x40($sp)
/* 0B80 */ lw     $s0, 0x4C($sp)
/* 0B84 */ lw     $s1, 0x50($sp)
/* 0B88 */ lw     $s2, 0x54($sp)
/* 0B8C */ lw     $s3, 0x58($sp)
/* 0B90 */ lw     $s4, 0x5C($sp)
/* 0B94 */ jr     $ra
/* 0B98 */ addiu  $sp, $sp, 0xA0

# draws a cross at the start and the curve piece in 2 to 16 strips, more when the camera is near
glabel Swoop_drawPath
/* 0B9C */ lui    $gp, 0x0
/* 0BA0 */ ori    $gp, $gp, 0x0
/* 0BA4 */ nop
/* 0BA8 */ addiu  $sp, $sp, -0xD8
/* 0BAC */ sw     $s0, 0x58($sp)
/* 0BB0 */ or     $s0, $a1, $zero
/* 0BB4 */ sw     $ra, 0x6C($sp)
/* 0BB8 */ sw     $gp, 0x68($sp)
/* 0BBC */ sw     $s3, 0x64($sp)
/* 0BC0 */ sw     $s2, 0x60($sp)
/* 0BC4 */ sw     $s1, 0x5C($sp)
/* 0BC8 */ sdc1   $f30, 0x50($sp)
/* 0BCC */ sdc1   $f28, 0x48($sp)
/* 0BD0 */ sdc1   $f26, 0x40($sp)
/* 0BD4 */ sdc1   $f24, 0x38($sp)
/* 0BD8 */ sdc1   $f22, 0x30($sp)
/* 0BDC */ sdc1   $f20, 0x28($sp)
/* 0BE0 */ sw     $a0, 0xD8($sp)
/* 0BE4 */ sw     $a2, 0xE0($sp)
/* 0BE8 */ sw     $a3, 0xE4($sp)
/* 0BEC */ lw     $t6, 0xD8($sp)
/* 0BF0 */ lw     $t8, 0xE0($sp)
/* 0BF4 */ lw     $t7, 0x0($t6)
/* 0BF8 */ sw     $t7, 0xD4($sp)
/* 0BFC */ lw     $t9, 0x0($t8)
/* 0C00 */ sw     $t9, 0xD0($sp)
/* 0C04 */ lw     $t9, GOT_camGetActive($gp)
/* 0C08 */ jalr   $t9
/* 0C0C */ nop
/* 0C10 */ lwc1   $f4, 0xC($v0)
/* 0C14 */ lwc1   $f6, 0xF0($sp)
/* 0C18 */ lwc1   $f8, 0x10($v0)
/* 0C1C */ lwc1   $f10, 0xF4($sp)
/* 0C20 */ sub.s  $f0, $f4, $f6
/* 0C24 */ lwc1   $f16, 0x14($v0)
/* 0C28 */ lwc1   $f18, 0xF8($sp)
/* 0C2C */ sub.s  $f2, $f8, $f10
/* 0C30 */ mul.s  $f4, $f0, $f0
/* 0C34 */ lw     $gp, 0x68($sp)
/* 0C38 */ sub.s  $f14, $f16, $f18
/* 0C3C */ mul.s  $f6, $f2, $f2
/* 0C40 */ lw     $t9, GOT_sqrtf($gp)
/* 0C44 */ mul.s  $f10, $f14, $f14
/* 0C48 */ add.s  $f8, $f4, $f6
/* 0C4C */ jalr   $t9
/* 0C50 */ add.s  $f12, $f8, $f10
/* 0C54 */ lw     $gp, 0x68($sp)
/* 0C58 */ lui    $at, 0x3F80
/* 0C5C */ mtc1   $at, $f2
/* 0C60 */ lw     $at, GOT_ro($gp)
/* 0C64 */ mtc1   $zero, $f20
/* 0C68 */ lw     $t9, GOT_camPushTransform($gp)
/* 0C6C */ lwc1   $f16, %lo(ro_C)($at)
/* 0C70 */ mtc1   $zero, $f6
/* 0C74 */ addiu  $s1, $sp, 0xD4
/* 0C78 */ div.s  $f18, $f16, $f0
/* 0C7C */ mfc1   $a3, $f2
/* 0C80 */ sh     $zero, 0x7C($sp)
/* 0C84 */ sh     $zero, 0x7E($sp)
/* 0C88 */ sh     $zero, 0x80($sp)
/* 0C8C */ or     $a0, $s1, $zero
/* 0C90 */ or     $a1, $s0, $zero
/* 0C94 */ addiu  $a2, $sp, 0x7C
/* 0C98 */ sw     $zero, 0x14($sp)
/* 0C9C */ swc1   $f2, 0x84($sp)
/* 0CA0 */ swc1   $f20, 0x88($sp)
/* 0CA4 */ swc1   $f20, 0x8C($sp)
/* 0CA8 */ swc1   $f20, 0x90($sp)
/* 0CAC */ swc1   $f6, 0x10($sp)
/* 0CB0 */ trunc.w.s $f4, $f18
/* 0CB4 */ mfc1   $s3, $f4
/* 0CB8 */ jalr   $t9
/* 0CBC */ nop
/* 0CC0 */ lui    $at, 0x41A0
/* 0CC4 */ mtc1   $at, $f22
/* 0CC8 */ lwc1   $f0, 0xF0($sp)
/* 0CCC */ lw     $gp, 0x68($sp)
/* 0CD0 */ lwc1   $f2, 0xF4($sp)
/* 0CD4 */ sub.s  $f8, $f0, $f22
/* 0CD8 */ lw     $t9, GOT_text($gp)
/* 0CDC */ lwc1   $f12, 0xF8($sp)
/* 0CE0 */ add.s  $f10, $f0, $f22
/* 0CE4 */ addiu  $s2, $sp, 0xD0
/* 0CE8 */ mfc1   $a2, $f8
/* 0CEC */ mfc1   $a3, $f2
/* 0CF0 */ addiu  $t9, $t9, %lo(Swoop_drawPathPiece)
/* 0CF4 */ or     $a1, $s2, $zero
/* 0CF8 */ swc1   $f10, 0x14($sp)
/* 0CFC */ or     $a0, $s1, $zero
/* 0D00 */ swc1   $f2, 0x18($sp)
/* 0D04 */ swc1   $f12, 0x10($sp)
/* 0D08 */ jalr   $t9
/* 0D0C */ swc1   $f12, 0x1C($sp)
/* 0D10 */ lw     $gp, 0x68($sp)
/* 0D14 */ lwc1   $f12, 0xF8($sp)
/* 0D18 */ lwc1   $f0, 0xF0($sp)
/* 0D1C */ lwc1   $f2, 0xF4($sp)
/* 0D20 */ lw     $t9, GOT_text($gp)
/* 0D24 */ sub.s  $f16, $f12, $f22
/* 0D28 */ mfc1   $a2, $f0
/* 0D2C */ mfc1   $a3, $f2
/* 0D30 */ add.s  $f18, $f12, $f22
/* 0D34 */ addiu  $t9, $t9, %lo(Swoop_drawPathPiece)
/* 0D38 */ swc1   $f16, 0x10($sp)
/* 0D3C */ or     $a0, $s1, $zero
/* 0D40 */ swc1   $f18, 0x1C($sp)
/* 0D44 */ or     $a1, $s2, $zero
/* 0D48 */ swc1   $f0, 0x14($sp)
/* 0D4C */ jalr   $t9
/* 0D50 */ swc1   $f2, 0x18($sp)
/* 0D54 */ slti   $at, $s3, 0x2
/* 0D58 */ beqz   $at, .LD64
/* 0D5C */ lw     $gp, 0x68($sp)
/* 0D60 */ addiu  $s3, $zero, 0x2
.LD64:
/* 0D64 */ slti   $at, $s3, 0x11
/* 0D68 */ bnez   $at, .LD74
/* 0D6C */ mov.s  $f24, $f20
/* 0D70 */ addiu  $s3, $zero, 0x10
.LD74:
/* 0D74 */ lw     $t9, GOT_curveCardinal($gp)
/* 0D78 */ lwc1   $f12, 0xE4($sp)
/* 0D7C */ lwc1   $f14, 0xF0($sp)
/* 0D80 */ lw     $a2, 0xFC($sp)
/* 0D84 */ lw     $a3, 0x108($sp)
/* 0D88 */ jalr   $t9
/* 0D8C */ swc1   $f20, 0x10($sp)
/* 0D90 */ lw     $gp, 0x68($sp)
/* 0D94 */ mov.s  $f28, $f0
/* 0D98 */ lwc1   $f12, 0xE8($sp)
/* 0D9C */ lw     $t9, GOT_curveCardinal($gp)
/* 0DA0 */ lwc1   $f14, 0xF4($sp)
/* 0DA4 */ lw     $a2, 0x100($sp)
/* 0DA8 */ lw     $a3, 0x10C($sp)
/* 0DAC */ jalr   $t9
/* 0DB0 */ swc1   $f20, 0x10($sp)
/* 0DB4 */ lw     $gp, 0x68($sp)
/* 0DB8 */ mov.s  $f30, $f0
/* 0DBC */ lwc1   $f12, 0xEC($sp)
/* 0DC0 */ lw     $t9, GOT_curveCardinal($gp)
/* 0DC4 */ lwc1   $f14, 0xF8($sp)
/* 0DC8 */ lw     $a2, 0x104($sp)
/* 0DCC */ lw     $a3, 0x110($sp)
/* 0DD0 */ jalr   $t9
/* 0DD4 */ swc1   $f20, 0x10($sp)
/* 0DD8 */ lw     $gp, 0x68($sp)
/* 0DDC */ swc1   $f0, 0xA0($sp)
/* 0DE0 */ beqz   $s3, .LEC0
/* 0DE4 */ addiu  $s0, $s3, -0x1
/* 0DE8 */ mtc1   $s3, $f6
/* 0DEC */ lui    $at, 0x3F80
/* 0DF0 */ mtc1   $at, $f4
/* 0DF4 */ cvt.s.w $f8, $f6
/* 0DF8 */ div.s  $f10, $f4, $f8
/* 0DFC */ swc1   $f10, 0x74($sp)
.LE00:
/* 0E00 */ lwc1   $f16, 0x74($sp)
/* 0E04 */ lw     $t9, GOT_curveCardinal($gp)
/* 0E08 */ lwc1   $f12, 0xE4($sp)
/* 0E0C */ add.s  $f24, $f24, $f16
/* 0E10 */ lwc1   $f14, 0xF0($sp)
/* 0E14 */ lw     $a2, 0xFC($sp)
/* 0E18 */ lw     $a3, 0x108($sp)
/* 0E1C */ jalr   $t9
/* 0E20 */ swc1   $f24, 0x10($sp)
/* 0E24 */ lw     $gp, 0x68($sp)
/* 0E28 */ mov.s  $f20, $f0
/* 0E2C */ lwc1   $f12, 0xE8($sp)
/* 0E30 */ lw     $t9, GOT_curveCardinal($gp)
/* 0E34 */ lwc1   $f14, 0xF4($sp)
/* 0E38 */ lw     $a2, 0x100($sp)
/* 0E3C */ lw     $a3, 0x10C($sp)
/* 0E40 */ jalr   $t9
/* 0E44 */ swc1   $f24, 0x10($sp)
/* 0E48 */ lw     $gp, 0x68($sp)
/* 0E4C */ mov.s  $f22, $f0
/* 0E50 */ lwc1   $f12, 0xEC($sp)
/* 0E54 */ lw     $t9, GOT_curveCardinal($gp)
/* 0E58 */ lwc1   $f14, 0xF8($sp)
/* 0E5C */ lw     $a2, 0x104($sp)
/* 0E60 */ lw     $a3, 0x110($sp)
/* 0E64 */ jalr   $t9
/* 0E68 */ swc1   $f24, 0x10($sp)
/* 0E6C */ lw     $gp, 0x68($sp)
/* 0E70 */ lwc1   $f18, 0xA0($sp)
/* 0E74 */ mfc1   $a2, $f28
/* 0E78 */ lw     $t9, GOT_text($gp)
/* 0E7C */ mfc1   $a3, $f30
/* 0E80 */ mov.s  $f26, $f0
/* 0E84 */ addiu  $t9, $t9, %lo(Swoop_drawPathPiece)
/* 0E88 */ or     $a0, $s1, $zero
/* 0E8C */ or     $a1, $s2, $zero
/* 0E90 */ swc1   $f20, 0x14($sp)
/* 0E94 */ swc1   $f22, 0x18($sp)
/* 0E98 */ swc1   $f0, 0x1C($sp)
/* 0E9C */ jalr   $t9
/* 0EA0 */ swc1   $f18, 0x10($sp)
/* 0EA4 */ or     $v0, $s0, $zero
/* 0EA8 */ lw     $gp, 0x68($sp)
/* 0EAC */ mov.s  $f28, $f20
/* 0EB0 */ mov.s  $f30, $f22
/* 0EB4 */ swc1   $f26, 0xA0($sp)
/* 0EB8 */ bnez   $s0, .LE00
/* 0EBC */ addiu  $s0, $s0, -0x1
.LEC0:
/* 0EC0 */ lw     $t1, 0xD4($sp)
/* 0EC4 */ lw     $t2, 0xD8($sp)
/* 0EC8 */ sw     $t1, 0x0($t2)
/* 0ECC */ lw     $t4, 0xE0($sp)
/* 0ED0 */ lw     $t3, 0xD0($sp)
/* 0ED4 */ sw     $t3, 0x0($t4)
/* 0ED8 */ lw     $ra, 0x6C($sp)
/* 0EDC */ ldc1   $f20, 0x28($sp)
/* 0EE0 */ ldc1   $f22, 0x30($sp)
/* 0EE4 */ ldc1   $f24, 0x38($sp)
/* 0EE8 */ ldc1   $f26, 0x40($sp)
/* 0EEC */ ldc1   $f28, 0x48($sp)
/* 0EF0 */ ldc1   $f30, 0x50($sp)
/* 0EF4 */ lw     $s0, 0x58($sp)
/* 0EF8 */ lw     $s1, 0x5C($sp)
/* 0EFC */ lw     $s2, 0x60($sp)
/* 0F00 */ lw     $s3, 0x64($sp)
/* 0F04 */ jr     $ra
/* 0F08 */ addiu  $sp, $sp, 0xD8

# export 3
glabel Swoop_print
/* 0F0C */ lui    $gp, 0x0
/* 0F10 */ ori    $gp, $gp, 0x0
/* 0F14 */ nop
/* 0F18 */ addiu  $sp, $sp, -0xB0
/* 0F1C */ sw     $s5, 0x58($sp)
/* 0F20 */ sw     $s4, 0x54($sp)
/* 0F24 */ sw     $s3, 0x50($sp)
/* 0F28 */ sw     $s2, 0x4C($sp)
/* 0F2C */ or     $s2, $a1, $zero
/* 0F30 */ or     $s3, $a2, $zero
/* 0F34 */ or     $s4, $a3, $zero
/* 0F38 */ or     $s5, $a0, $zero
/* 0F3C */ sw     $ra, 0x64($sp)
/* 0F40 */ sw     $gp, 0x60($sp)
/* 0F44 */ sw     $s6, 0x5C($sp)
/* 0F48 */ sw     $s1, 0x48($sp)
/* 0F4C */ sw     $s0, 0x44($sp)
/* 0F50 */ lb     $t6, 0xC7($sp)
/* 0F54 */ lw     $v0, 0xB8($s5)
/* 0F58 */ beqz   $t6, .L11AC
/* 0F5C */ lw     $s6, 0x3F4($v0)
/* 0F60 */ lw     $t7, 0xDC($s5)
/* 0F64 */ or     $a0, $s5, $zero
/* 0F68 */ or     $a1, $s2, $zero
/* 0F6C */ bnez   $t7, .L11AC
/* 0F70 */ or     $a2, $s3, $zero
/* 0F74 */ lw     $t9, GOT_objDrawModel($gp)
/* 0F78 */ lui    $at, 0x3F80
/* 0F7C */ mtc1   $at, $f4
/* 0F80 */ lw     $t8, 0xC0($sp)
/* 0F84 */ or     $a3, $s4, $zero
/* 0F88 */ swc1   $f4, 0x14($sp)
/* 0F8C */ jalr   $t9
/* 0F90 */ sw     $t8, 0x10($sp)
/* 0F94 */ lw     $gp, 0x60($sp)
/* 0F98 */ addiu  $t9, $s6, 0x30
/* 0F9C */ sw     $t9, 0x70($sp)
/* 0FA0 */ lw     $t9, GOT_dlSetPrimColour($gp)
/* 0FA4 */ addiu  $v0, $s6, 0x3C
/* 0FA8 */ addiu  $t2, $s6, 0x48
/* 0FAC */ addiu  $t3, $s6, 0x24
/* 0FB0 */ addiu  $t4, $s6, 0x54
/* 0FB4 */ addiu  $t5, $s6, 0x60
/* 0FB8 */ addiu  $t6, $zero, 0x7F
/* 0FBC */ sw     $v0, 0x74($sp)
/* 0FC0 */ sw     $t2, 0x78($sp)
/* 0FC4 */ sw     $t3, 0x7C($sp)
/* 0FC8 */ sw     $t4, 0x80($sp)
/* 0FCC */ sw     $v0, 0x84($sp)
/* 0FD0 */ sw     $t5, 0x88($sp)
/* 0FD4 */ sw     $t6, 0x10($sp)
/* 0FD8 */ or     $a0, $s2, $zero
/* 0FDC */ addiu  $a1, $zero, 0xFF
/* 0FE0 */ addiu  $a2, $zero, 0xFF
/* 0FE4 */ jalr   $t9
/* 0FE8 */ or     $a3, $zero, $zero
/* 0FEC */ lw     $gp, 0x60($sp)
/* 0FF0 */ lui    $a3, 0x8000
/* 0FF4 */ addiu  $t7, $zero, 0x1
/* 0FF8 */ lw     $t9, GOT_texSetup($gp)
/* 0FFC */ sw     $t7, 0x18($sp)
/* 1000 */ ori    $a3, $a3, 0x406
/* 1004 */ or     $a0, $s2, $zero
/* 1008 */ or     $a1, $zero, $zero
/* 100C */ or     $a2, $zero, $zero
/* 1010 */ sw     $zero, 0x10($sp)
/* 1014 */ jalr   $t9
/* 1018 */ sw     $zero, 0x14($sp)
/* 101C */ lw     $gp, 0x60($sp)
/* 1020 */ addiu  $s0, $sp, 0x70
/* 1024 */ addiu  $s1, $sp, 0x80
.L1028:
/* 1028 */ lw     $v0, 0x0($s0)
/* 102C */ lw     $t9, GOT_text($gp)
/* 1030 */ or     $a0, $s2, $zero
/* 1034 */ lwc1   $f6, 0x4($v0)
/* 1038 */ lw     $a3, 0x0($v0)
/* 103C */ addiu  $t9, $t9, %lo(Swoop_drawPath)
/* 1040 */ swc1   $f6, 0x10($sp)
/* 1044 */ lwc1   $f8, 0x8($v0)
/* 1048 */ or     $a1, $s3, $zero
/* 104C */ or     $a2, $s4, $zero
/* 1050 */ swc1   $f8, 0x14($sp)
/* 1054 */ lw     $v1, 0x4($s0)
/* 1058 */ lwc1   $f10, 0x0($v1)
/* 105C */ swc1   $f10, 0x18($sp)
/* 1060 */ lwc1   $f18, 0x4($v1)
/* 1064 */ swc1   $f18, 0x1C($sp)
/* 1068 */ lwc1   $f4, 0x8($v1)
/* 106C */ swc1   $f4, 0x20($sp)
/* 1070 */ lw     $t0, 0x8($s0)
/* 1074 */ lwc1   $f6, 0x0($t0)
/* 1078 */ swc1   $f6, 0x24($sp)
/* 107C */ lwc1   $f8, 0x4($t0)
/* 1080 */ swc1   $f8, 0x28($sp)
/* 1084 */ lwc1   $f10, 0x8($t0)
/* 1088 */ swc1   $f10, 0x2C($sp)
/* 108C */ lw     $t1, 0xC($s0)
/* 1090 */ lwc1   $f18, 0x0($t1)
/* 1094 */ swc1   $f18, 0x30($sp)
/* 1098 */ lwc1   $f4, 0x4($t1)
/* 109C */ swc1   $f4, 0x34($sp)
/* 10A0 */ lwc1   $f6, 0x8($t1)
/* 10A4 */ jalr   $t9
/* 10A8 */ swc1   $f6, 0x38($sp)
/* 10AC */ addiu  $s0, $s0, 0x4
/* 10B0 */ bne    $s0, $s1, .L1028
/* 10B4 */ lw     $gp, 0x60($sp)
/* 10B8 */ lui    $at, 0x3F00
/* 10BC */ mtc1   $at, $f14
/* 10C0 */ nop
/* 10C4 */ lb     $a2, 0xAD($s5)
/* 10C8 */ lw     $t8, 0x7C($s5)
/* 10CC */ lw     $t3, 0x50($s5)
/* 10D0 */ sll    $t9, $a2, 2
/* 10D4 */ addu   $t2, $t8, $t9
/* 10D8 */ lw     $a1, 0x0($t2)
/* 10DC */ lw     $t4, 0x2C($t3)
/* 10E0 */ lw     $at, GOT_D_80092A70($gp)
/* 10E4 */ lhu    $t5, 0x34($a1)
/* 10E8 */ addu   $a3, $t4, $a2
/* 10EC */ lb     $v0, 0x12($a3)
/* 10F0 */ andi   $t6, $t5, 0x1
/* 10F4 */ sll    $t7, $t6, 2
/* 10F8 */ addu   $t8, $a1, $t7
/* 10FC */ lw     $t0, 0xC($t8)
/* 1100 */ lb     $t3, 0x2A($a3)
/* 1104 */ sll    $t9, $v0, 4
/* 1108 */ sll    $t2, $t9, 2
/* 110C */ sll    $t4, $t3, 6
/* 1110 */ addu   $v1, $t0, $t2
/* 1114 */ addu   $a0, $t0, $t4
/* 1118 */ lwc1   $f8, 0x30($a0)
/* 111C */ lwc1   $f10, 0x30($v1)
/* 1120 */ lwc1   $f6, 0x0($at)
/* 1124 */ lw     $at, GOT_D_80092A74($gp)
/* 1128 */ add.s  $f18, $f8, $f10
/* 112C */ lwc1   $f10, 0x34($v1)
/* 1130 */ lwc1   $f8, 0x34($a0)
/* 1134 */ lwc1   $f16, 0xC($s5)
/* 1138 */ mul.s  $f4, $f18, $f14
/* 113C */ add.s  $f18, $f8, $f10
/* 1140 */ mul.s  $f2, $f18, $f14
/* 1144 */ lwc1   $f18, 0x0($at)
/* 1148 */ add.s  $f0, $f4, $f6
/* 114C */ lwc1   $f6, 0x38($v1)
/* 1150 */ lwc1   $f4, 0x38($a0)
/* 1154 */ lw     $at, GOT_ro($gp)
/* 1158 */ sub.s  $f0, $f0, $f16
/* 115C */ add.s  $f8, $f4, $f6
/* 1160 */ lwc1   $f4, 0x10($s5)
/* 1164 */ lwc1   $f6, 0x14($s5)
/* 1168 */ mul.s  $f10, $f8, $f14
/* 116C */ lwc1   $f14, %lo(ro_10)($at)
/* 1170 */ sub.s  $f2, $f2, $f4
/* 1174 */ mul.s  $f8, $f0, $f14
/* 1178 */ nop
/* 117C */ mul.s  $f4, $f2, $f14
/* 1180 */ add.s  $f12, $f10, $f18
/* 1184 */ add.s  $f10, $f16, $f8
/* 1188 */ sub.s  $f12, $f12, $f6
/* 118C */ swc1   $f10, 0x18($s6)
/* 1190 */ lwc1   $f18, 0x10($s5)
/* 1194 */ mul.s  $f10, $f12, $f14
/* 1198 */ add.s  $f6, $f18, $f4
/* 119C */ swc1   $f6, 0x1C($s6)
/* 11A0 */ lwc1   $f8, 0x14($s5)
/* 11A4 */ add.s  $f18, $f8, $f10
/* 11A8 */ swc1   $f18, 0x20($s6)
.L11AC:
/* 11AC */ lw     $ra, 0x64($sp)
/* 11B0 */ lw     $s0, 0x44($sp)
/* 11B4 */ lw     $s1, 0x48($sp)
/* 11B8 */ lw     $s2, 0x4C($sp)
/* 11BC */ lw     $s3, 0x50($sp)
/* 11C0 */ lw     $s4, 0x54($sp)
/* 11C4 */ lw     $s5, 0x58($sp)
/* 11C8 */ lw     $s6, 0x5C($sp)
/* 11CC */ jr     $ra
/* 11D0 */ addiu  $sp, $sp, 0xB0

# export 4
glabel Swoop_free
/* 11D4 */ lui    $gp, 0x0
/* 11D8 */ ori    $gp, $gp, 0x0
/* 11DC */ nop
/* 11E0 */ addiu  $sp, $sp, -0x28
/* 11E4 */ sw     $ra, 0x1C($sp)
/* 11E8 */ sw     $gp, 0x18($sp)
/* 11EC */ sw     $a1, 0x2C($sp)
/* 11F0 */ or     $a3, $a0, $zero
/* 11F4 */ lw     $t9, GOT_objFreeObjectType($gp)
/* 11F8 */ lw     $t6, 0xB8($a3)
/* 11FC */ sw     $a3, 0x28($sp)
/* 1200 */ or     $a0, $a3, $zero
/* 1204 */ addiu  $a1, $zero, 0x4
/* 1208 */ jalr   $t9
/* 120C */ sw     $t6, 0x24($sp)
/* 1210 */ lw     $a3, 0x28($sp)
/* 1214 */ lw     $gp, 0x18($sp)
/* 1218 */ lw     $a0, 0xC8($a3)
/* 121C */ beqz   $a0, .L1240
/* 1220 */ nop
/* 1224 */ lw     $t9, GOT_objFreeObject($gp)
/* 1228 */ sw     $a3, 0x28($sp)
/* 122C */ jalr   $t9
/* 1230 */ nop
/* 1234 */ lw     $a3, 0x28($sp)
/* 1238 */ lw     $gp, 0x18($sp)
/* 123C */ sw     $zero, 0xC8($a3)
.L1240:
/* 1240 */ lw     $t7, GOT_gDLL_baddiecontrol($gp)
/* 1244 */ or     $a0, $a3, $zero
/* 1248 */ lw     $a1, 0x24($sp)
/* 124C */ lw     $t7, 0x0($t7)
/* 1250 */ addiu  $a2, $zero, 0x20
/* 1254 */ lw     $t8, 0x0($t7)
/* 1258 */ lw     $t9, 0x40($t8)  # gDLL_baddiecontrol[15]
/* 125C */ jalr   $t9
/* 1260 */ nop
/* 1264 */ lw     $gp, 0x18($sp)
/* 1268 */ lw     $ra, 0x1C($sp)
/* 126C */ addiu  $sp, $sp, 0x28
/* 1270 */ jr     $ra
/* 1274 */ nop

# export 5
glabel Swoop_getModelFlags
/* 1278 */ sw     $a0, 0x0($sp)
/* 127C */ addiu  $v0, $zero, 0x9
/* 1280 */ jr     $ra
/* 1284 */ nop

# export 6
glabel Swoop_getStateSize
/* 1288 */ sw     $a0, 0x0($sp)
/* 128C */ sw     $a1, 0x4($sp)
/* 1290 */ addiu  $v0, $zero, 0x48C
/* 1294 */ jr     $ra
/* 1298 */ nop

# follows the placed curve with banking; faster when going down
glabel Swoop_flyAlongCurve
/* 129C */ lui    $gp, 0x0
/* 12A0 */ ori    $gp, $gp, 0x0
/* 12A4 */ nop
/* 12A8 */ addiu  $sp, $sp, -0x60
/* 12AC */ sw     $s1, 0x24($sp)
/* 12B0 */ sw     $s0, 0x20($sp)
/* 12B4 */ or     $s0, $a0, $zero
/* 12B8 */ or     $s1, $a2, $zero
/* 12BC */ sw     $ra, 0x2C($sp)
/* 12C0 */ sw     $gp, 0x28($sp)
/* 12C4 */ sw     $a1, 0x64($sp)
/* 12C8 */ sw     $a3, 0x6C($sp)
/* 12CC */ lw     $t6, 0x64($sp)
/* 12D0 */ lw     $t7, 0x3F8($t6)
/* 12D4 */ sw     $t7, 0x34($sp)
/* 12D8 */ sw     $t7, 0x58($sp)
/* 12DC */ lw     $t8, 0x8C($s1)
/* 12E0 */ srl    $t9, $t8, 31
/* 12E4 */ beql   $t9, $zero, .L1338
/* 12E8 */ lw     $t5, 0x64($sp)
/* 12EC */ lw     $t1, GOT_gDLL_curves($gp)
/* 12F0 */ addiu  $t0, $zero, -0x1
/* 12F4 */ sw     $t0, 0x10($sp)
/* 12F8 */ lw     $t1, 0x0($t1)
/* 12FC */ lw     $a3, GOT_data($gp)
/* 1300 */ or     $a0, $t7, $zero
/* 1304 */ lw     $t2, 0x0($t1)
/* 1308 */ or     $a1, $s0, $zero
/* 130C */ lui    $a2, 0x43FA
/* 1310 */ lw     $t9, 0x8C($t2)  # gDLL_curves[34]
/* 1314 */ addiu  $a3, $a3, %lo(data_1C)
/* 1318 */ jalr   $t9
/* 131C */ nop
/* 1320 */ lw     $v1, 0x64($sp)
/* 1324 */ lw     $gp, 0x28($sp)
/* 1328 */ lhu    $t3, 0x3B2($v1)
/* 132C */ ori    $t4, $t3, 0x8
/* 1330 */ sh     $t4, 0x3B2($v1)
/* 1334 */ lw     $t5, 0x64($sp)
.L1338:
/* 1338 */ lw     $t7, 0x58($sp)
/* 133C */ lhu    $t6, 0x3B2($t5)
/* 1340 */ andi   $t8, $t6, 0x8
/* 1344 */ beql   $t8, $zero, .L1694
/* 1348 */ lw     $t0, 0x6C($sp)
/* 134C */ lwc1   $f4, 0x68($t7)
/* 1350 */ lwc1   $f6, 0xC($s0)
/* 1354 */ lwc1   $f8, 0x70($t7)
/* 1358 */ lwc1   $f10, 0x14($s0)
/* 135C */ sub.s  $f0, $f4, $f6
/* 1360 */ lw     $t9, GOT_sqrtf($gp)
/* 1364 */ sub.s  $f14, $f8, $f10
/* 1368 */ mul.s  $f16, $f0, $f0
/* 136C */ nop
/* 1370 */ mul.s  $f18, $f14, $f14
/* 1374 */ jalr   $t9
/* 1378 */ add.s  $f12, $f16, $f18
/* 137C */ lui    $at, 0x4248
/* 1380 */ mtc1   $at, $f4
/* 1384 */ lw     $gp, 0x28($sp)
/* 1388 */ lw     $a0, 0x58($sp)
/* 138C */ div.s  $f6, $f4, $f0
/* 1390 */ lw     $t9, GOT_curveMoveAdvance($gp)
/* 1394 */ mfc1   $a1, $f6
/* 1398 */ jalr   $t9
/* 139C */ nop
/* 13A0 */ bnez   $v0, .L13B8
/* 13A4 */ lw     $gp, 0x28($sp)
/* 13A8 */ lw     $a0, 0x58($sp)
/* 13AC */ lw     $t0, 0x10($a0)
/* 13B0 */ beql   $t0, $zero, .L141C
/* 13B4 */ lw     $a0, 0x58($sp)
.L13B8:
/* 13B8 */ lw     $t1, GOT_gDLL_curves($gp)
/* 13BC */ lw     $a0, 0x58($sp)
/* 13C0 */ lw     $t1, 0x0($t1)
/* 13C4 */ lw     $t2, 0x0($t1)
/* 13C8 */ lw     $t9, 0x90($t2)  # gDLL_curves[35]
/* 13CC */ jalr   $t9
/* 13D0 */ nop
/* 13D4 */ beqz   $v0, .L1418
/* 13D8 */ lw     $gp, 0x28($sp)
/* 13DC */ lw     $t5, GOT_gDLL_curves($gp)
/* 13E0 */ lw     $t3, 0x64($sp)
/* 13E4 */ addiu  $t4, $zero, -0x1
/* 13E8 */ lw     $t5, 0x0($t5)
/* 13EC */ lw     $a0, 0x3F8($t3)
/* 13F0 */ sw     $t4, 0x10($sp)
/* 13F4 */ lw     $t6, 0x0($t5)
/* 13F8 */ lw     $a3, GOT_data($gp)
/* 13FC */ or     $a1, $s0, $zero
/* 1400 */ lw     $t9, 0x8C($t6)  # gDLL_curves[34]
/* 1404 */ lui    $a2, 0x43FA
/* 1408 */ addiu  $a3, $a3, %lo(data_1C)
/* 140C */ jalr   $t9
/* 1410 */ nop
/* 1414 */ lw     $gp, 0x28($sp)
.L1418:
/* 1418 */ lw     $a0, 0x58($sp)
.L141C:
/* 141C */ lwc1   $f18, 0x10($s0)
/* 1420 */ lwc1   $f10, 0xC($s0)
/* 1424 */ lwc1   $f16, 0x6C($a0)
/* 1428 */ lw     $t8, 0x64($sp)
/* 142C */ lwc1   $f8, 0x68($a0)
/* 1430 */ sub.s  $f4, $f16, $f18
/* 1434 */ sub.s  $f12, $f8, $f10
/* 1438 */ swc1   $f4, 0x48($sp)
/* 143C */ lw     $t7, 0x0($t8)
/* 1440 */ lwc1   $f8, 0x14($s0)
/* 1444 */ lwc1   $f6, 0x70($a0)
/* 1448 */ ori    $t0, $t7, 0x4000
/* 144C */ sw     $t0, 0x0($t8)
/* 1450 */ sub.s  $f14, $f6, $f8
/* 1454 */ lw     $t9, GOT_arctan2Table($gp)
/* 1458 */ swc1   $f12, 0x4C($sp)
/* 145C */ jalr   $t9
/* 1460 */ swc1   $f14, 0x44($sp)
/* 1464 */ lw     $gp, 0x28($sp)
/* 1468 */ lh     $a0, 0x0($s0)
/* 146C */ or     $a1, $v0, $zero
/* 1470 */ lw     $t9, GOT_angleDiff($gp)
/* 1474 */ jalr   $t9
/* 1478 */ nop
/* 147C */ sra    $v1, $v0, 3
/* 1480 */ sll    $a0, $v1, 16
/* 1484 */ sll    $a2, $v1, 16
/* 1488 */ sra    $t2, $a0, 16
/* 148C */ sra    $t1, $a2, 16
/* 1490 */ slti   $at, $t2, 0x801
/* 1494 */ or     $a2, $t1, $zero
/* 1498 */ lw     $gp, 0x28($sp)
/* 149C */ lwc1   $f14, 0x44($sp)
/* 14A0 */ bnez   $at, .L14B0
/* 14A4 */ or     $a0, $t2, $zero
/* 14A8 */ b      .L14C0
/* 14AC */ addiu  $a2, $zero, 0x800
.L14B0:
/* 14B0 */ slti   $at, $a0, -0x800
/* 14B4 */ beql   $at, $zero, .L14C4
/* 14B8 */ lh     $t3, 0x0($s0)
/* 14BC */ addiu  $a2, $zero, -0x800
.L14C0:
/* 14C0 */ lh     $t3, 0x0($s0)
.L14C4:
/* 14C4 */ addu   $t4, $t3, $a2
/* 14C8 */ sh     $t4, 0x7C($s1)
/* 14CC */ lw     $t9, GOT_angleDiff($gp)
/* 14D0 */ lh     $a1, 0x7C($s1)
/* 14D4 */ lh     $a0, 0x0($s0)
/* 14D8 */ jalr   $t9
/* 14DC */ swc1   $f14, 0x44($sp)
/* 14E0 */ lw     $gp, 0x28($sp)
/* 14E4 */ sll    $t5, $v0, 4
/* 14E8 */ negu   $t6, $t5
/* 14EC */ lw     $v1, GOT_D_8008C950($gp)
/* 14F0 */ lwc1   $f14, 0x44($sp)
/* 14F4 */ sh     $t6, 0x7E($s1)
/* 14F8 */ lbu    $a0, 0x8B($s1)
/* 14FC */ lbu    $v1, 0x0($v1)
/* 1500 */ lwc1   $f0, 0x4C($sp)
/* 1504 */ addiu  $t7, $zero, -0x2000
/* 1508 */ slt    $at, $v1, $a0
/* 150C */ beqz   $at, .L1520
/* 1510 */ subu   $t9, $a0, $v1
/* 1514 */ sb     $t9, 0x8B($s1)
/* 1518 */ b      .L1564
/* 151C */ sh     $t7, 0x80($s1)
.L1520:
/* 1520 */ mul.s  $f10, $f0, $f0
/* 1524 */ sb     $zero, 0x8B($s1)
/* 1528 */ lw     $t9, GOT_sqrtf($gp)
/* 152C */ mul.s  $f16, $f10, $f14
/* 1530 */ nop
/* 1534 */ mul.s  $f12, $f16, $f14
/* 1538 */ jalr   $t9
/* 153C */ nop
/* 1540 */ lw     $gp, 0x28($sp)
/* 1544 */ lwc1   $f12, 0x48($sp)
/* 1548 */ mov.s  $f14, $f0
/* 154C */ lw     $t9, GOT_arctan2Table($gp)
/* 1550 */ jalr   $t9
/* 1554 */ nop
/* 1558 */ lw     $gp, 0x28($sp)
/* 155C */ negu   $t0, $v0
/* 1560 */ sh     $t0, 0x80($s1)
.L1564:
/* 1564 */ lh     $t8, 0x7C($s1)
/* 1568 */ lh     $v0, 0x4($s0)
/* 156C */ lh     $v1, 0x2($s0)
/* 1570 */ sh     $t8, 0x0($s0)
/* 1574 */ lh     $t1, 0x7E($s1)
/* 1578 */ subu   $t2, $t1, $v0
/* 157C */ sra    $t3, $t2, 4
/* 1580 */ addu   $t4, $v0, $t3
/* 1584 */ sh     $t4, 0x4($s0)
/* 1588 */ lh     $t5, 0x80($s1)
/* 158C */ subu   $t6, $t5, $v1
/* 1590 */ sra    $t9, $t6, 5
/* 1594 */ addu   $t7, $v1, $t9
/* 1598 */ sh     $t7, 0x2($s0)
/* 159C */ lw     $t9, GOT_cosTable($gp)
/* 15A0 */ lh     $a0, 0x2($s0)
/* 15A4 */ jalr   $t9
/* 15A8 */ negu   $a0, $a0
/* 15AC */ lw     $gp, 0x28($sp)
/* 15B0 */ swc1   $f0, 0x38($sp)
/* 15B4 */ lh     $a0, 0x0($s0)
/* 15B8 */ lw     $t9, GOT_sinTable($gp)
/* 15BC */ jalr   $t9
/* 15C0 */ nop
/* 15C4 */ lwc1   $f18, 0x38($sp)
/* 15C8 */ lwc1   $f6, 0x4($s1)
/* 15CC */ lw     $gp, 0x28($sp)
/* 15D0 */ mul.s  $f4, $f0, $f18
/* 15D4 */ lh     $a0, 0x2($s0)
/* 15D8 */ negu   $a0, $a0
/* 15DC */ mul.s  $f8, $f4, $f6
/* 15E0 */ swc1   $f8, 0x24($s0)
/* 15E4 */ lw     $t9, GOT_sinTable($gp)
/* 15E8 */ jalr   $t9
/* 15EC */ nop
/* 15F0 */ lwc1   $f10, 0x4($s1)
/* 15F4 */ lw     $gp, 0x28($sp)
/* 15F8 */ lh     $a0, 0x2($s0)
/* 15FC */ mul.s  $f16, $f0, $f10
/* 1600 */ negu   $a0, $a0
/* 1604 */ swc1   $f16, 0x28($s0)
/* 1608 */ lw     $t9, GOT_cosTable($gp)
/* 160C */ jalr   $t9
/* 1610 */ nop
/* 1614 */ lw     $gp, 0x28($sp)
/* 1618 */ swc1   $f0, 0x38($sp)
/* 161C */ lh     $a0, 0x0($s0)
/* 1620 */ lw     $t9, GOT_cosTable($gp)
/* 1624 */ jalr   $t9
/* 1628 */ nop
/* 162C */ lwc1   $f18, 0x38($sp)
/* 1630 */ lwc1   $f6, 0x4($s1)
/* 1634 */ lw     $gp, 0x28($sp)
/* 1638 */ mul.s  $f4, $f0, $f18
/* 163C */ lwc1   $f10, 0x28($s0)
/* 1640 */ lw     $at, GOT_ro($gp)
/* 1644 */ mul.s  $f8, $f4, $f6
/* 1648 */ swc1   $f8, 0x2C($s0)
/* 164C */ lwc1   $f16, %lo(ro_14)($at)
/* 1650 */ lwc1   $f4, 0x4($s1)
/* 1654 */ lui    $at, 0x4120
/* 1658 */ mul.s  $f18, $f10, $f16
/* 165C */ mtc1   $at, $f8
/* 1660 */ lui    $at, 0x3F00
/* 1664 */ add.s  $f6, $f4, $f18
/* 1668 */ swc1   $f6, 0x4($s1)
/* 166C */ lwc1   $f2, 0x4($s1)
/* 1670 */ c.lt.s $f8, $f2
/* 1674 */ nop
/* 1678 */ bc1fl  .L1694
/* 167C */ lw     $t0, 0x6C($sp)
/* 1680 */ mtc1   $at, $f10
/* 1684 */ nop
/* 1688 */ sub.s  $f16, $f2, $f10
/* 168C */ swc1   $f16, 0x4($s1)
/* 1690 */ lw     $t0, 0x6C($sp)
.L1694:
/* 1694 */ or     $a0, $s0, $zero
/* 1698 */ beqz   $t0, .L16E4
/* 169C */ nop
/* 16A0 */ lw     $t9, GOT_objSetAttack($gp)
/* 16A4 */ addiu  $a1, $zero, 0xA
/* 16A8 */ addiu  $a2, $zero, 0x1
/* 16AC */ jalr   $t9
/* 16B0 */ addiu  $a3, $zero, -0x1
/* 16B4 */ lw     $t1, 0x54($s0)
/* 16B8 */ lw     $gp, 0x28($sp)
/* 16BC */ addiu  $t8, $zero, 0xA
/* 16C0 */ sb     $t8, 0x5D($t1)
/* 16C4 */ lw     $t3, 0x54($s0)
/* 16C8 */ addiu  $t2, $zero, 0x1
/* 16CC */ or     $a0, $s0, $zero
/* 16D0 */ sb     $t2, 0x5E($t3)
/* 16D4 */ lw     $t9, GOT_hitAddExtraObject($gp)
/* 16D8 */ jalr   $t9
/* 16DC */ nop
/* 16E0 */ lw     $gp, 0x28($sp)
.L16E4:
/* 16E4 */ lw     $t9, GOT_objMove($gp)
/* 16E8 */ or     $a0, $s0, $zero
/* 16EC */ lw     $a1, 0x24($s0)
/* 16F0 */ lw     $a2, 0x28($s0)
/* 16F4 */ jalr   $t9
/* 16F8 */ lw     $a3, 0x2C($s0)
/* 16FC */ lw     $gp, 0x28($sp)
/* 1700 */ lw     $ra, 0x2C($sp)
/* 1704 */ lw     $s0, 0x20($sp)
/* 1708 */ lw     $s1, 0x24($sp)
/* 170C */ jr     $ra
/* 1710 */ addiu  $sp, $sp, 0x60

# keeps the distance of its claws to the target point; 1 if it got longer
glabel Swoop_isMovingAway
/* 1714 */ lui    $gp, 0x0
/* 1718 */ ori    $gp, $gp, 0x0
/* 171C */ nop
/* 1720 */ addiu  $sp, $sp, -0x30
/* 1724 */ sw     $ra, 0x1C($sp)
/* 1728 */ sw     $gp, 0x18($sp)
/* 172C */ sw     $a0, 0x30($sp)
/* 1730 */ sw     $a1, 0x34($sp)
/* 1734 */ lw     $at, GOT_ro($gp)
/* 1738 */ lwc1   $f0, 0x18($a2)
/* 173C */ lwc1   $f4, %lo(ro_18)($at)
/* 1740 */ c.eq.s $f4, $f0
/* 1744 */ nop
/* 1748 */ bc1fl  .L175C
/* 174C */ lwc1   $f8, 0x24($a2)
/* 1750 */ b      .L17E0
/* 1754 */ or     $v0, $zero, $zero
/* 1758 */ lwc1   $f8, 0x24($a2)
.L175C:
/* 175C */ lwc1   $f6, 0x10($a2)
/* 1760 */ sub.s  $f10, $f0, $f8
/* 1764 */ swc1   $f6, 0x14($a2)
/* 1768 */ lw     $t9, GOT_sqrtf($gp)
/* 176C */ swc1   $f10, 0x24($sp)
/* 1770 */ lwc1   $f18, 0x28($a2)
/* 1774 */ lwc1   $f16, 0x1C($a2)
/* 1778 */ sub.s  $f4, $f16, $f18
/* 177C */ lwc1   $f16, 0x24($sp)
/* 1780 */ swc1   $f4, 0x28($sp)
/* 1784 */ lwc1   $f8, 0x2C($a2)
/* 1788 */ lwc1   $f6, 0x20($a2)
/* 178C */ mul.s  $f18, $f16, $f16
/* 1790 */ lwc1   $f4, 0x28($sp)
/* 1794 */ sub.s  $f10, $f6, $f8
/* 1798 */ sw     $a2, 0x38($sp)
/* 179C */ mul.s  $f6, $f4, $f4
/* 17A0 */ swc1   $f10, 0x2C($sp)
/* 17A4 */ lwc1   $f10, 0x2C($sp)
/* 17A8 */ mul.s  $f16, $f10, $f10
/* 17AC */ add.s  $f8, $f18, $f6
/* 17B0 */ jalr   $t9
/* 17B4 */ add.s  $f12, $f16, $f8
/* 17B8 */ lw     $a2, 0x38($sp)
/* 17BC */ lw     $gp, 0x18($sp)
/* 17C0 */ or     $v0, $zero, $zero
/* 17C4 */ lwc1   $f4, 0x14($a2)
/* 17C8 */ swc1   $f0, 0x10($a2)
/* 17CC */ c.lt.s $f4, $f0
/* 17D0 */ nop
/* 17D4 */ bc1f   .L17E0
/* 17D8 */ nop
/* 17DC */ addiu  $v0, $zero, 0x1
.L17E0:
/* 17E0 */ lw     $ra, 0x1C($sp)
/* 17E4 */ addiu  $sp, $sp, 0x30
/* 17E8 */ jr     $ra
/* 17EC */ nop

# steers to a point, speeds up to 17; missed after it was within 350: state 0
glabel Swoop_flyToPoint
/* 17F0 */ lui    $gp, 0x0
/* 17F4 */ ori    $gp, $gp, 0x0
/* 17F8 */ nop
/* 17FC */ addiu  $sp, $sp, -0x50
/* 1800 */ sw     $s1, 0x1C($sp)
/* 1804 */ sw     $s0, 0x18($sp)
/* 1808 */ or     $s0, $a2, $zero
/* 180C */ or     $s1, $a0, $zero
/* 1810 */ sw     $ra, 0x24($sp)
/* 1814 */ sw     $gp, 0x20($sp)
/* 1818 */ sw     $a1, 0x54($sp)
/* 181C */ lwc1   $f8, 0x4($a3)
/* 1820 */ lwc1   $f10, 0x1C($s0)
/* 1824 */ lwc1   $f4, 0x0($a3)
/* 1828 */ lwc1   $f6, 0x18($s0)
/* 182C */ sub.s  $f16, $f8, $f10
/* 1830 */ lw     $t9, GOT_sqrtf($gp)
/* 1834 */ sub.s  $f0, $f4, $f6
/* 1838 */ swc1   $f16, 0x40($sp)
/* 183C */ lwc1   $f4, 0x20($s0)
/* 1840 */ lwc1   $f18, 0x8($a3)
/* 1844 */ mul.s  $f6, $f0, $f0
/* 1848 */ swc1   $f0, 0x44($sp)
/* 184C */ sub.s  $f14, $f18, $f4
/* 1850 */ mul.s  $f8, $f14, $f14
/* 1854 */ swc1   $f14, 0x3C($sp)
/* 1858 */ jalr   $t9
/* 185C */ add.s  $f12, $f6, $f8
/* 1860 */ lw     $v0, 0x54($sp)
/* 1864 */ swc1   $f0, 0x48($sp)
/* 1868 */ lw     $gp, 0x20($sp)
/* 186C */ lw     $t6, 0x0($v0)
/* 1870 */ lwc1   $f14, 0x3C($sp)
/* 1874 */ ori    $t7, $t6, 0x4000
/* 1878 */ sw     $t7, 0x0($v0)
/* 187C */ lw     $t9, GOT_arctan2Table($gp)
/* 1880 */ lwc1   $f12, 0x44($sp)
/* 1884 */ jalr   $t9
/* 1888 */ nop
/* 188C */ lw     $gp, 0x20($sp)
/* 1890 */ lh     $a0, 0x0($s1)
/* 1894 */ or     $a1, $v0, $zero
/* 1898 */ lw     $t9, GOT_angleDiff($gp)
/* 189C */ jalr   $t9
/* 18A0 */ nop
/* 18A4 */ lui    $at, 0x3F80
/* 18A8 */ mtc1   $at, $f2
/* 18AC */ lw     $gp, 0x20($sp)
/* 18B0 */ lui    $at, 0x3D80
/* 18B4 */ mtc1   $at, $f12
/* 18B8 */ lw     $at, GOT_ro($gp)
/* 18BC */ lwc1   $f10, 0x10($s0)
/* 18C0 */ sll    $t9, $v0, 16
/* 18C4 */ lwc1   $f16, %lo(ro_1C)($at)
/* 18C8 */ lui    $at, 0x3F70
/* 18CC */ mtc1   $at, $f18
/* 18D0 */ mul.s  $f0, $f10, $f16
/* 18D4 */ sra    $t0, $t9, 16
/* 18D8 */ mtc1   $t0, $f6
/* 18DC */ nop
/* 18E0 */ cvt.s.w $f8, $f6
/* 18E4 */ mul.s  $f4, $f18, $f0
/* 18E8 */ sub.s  $f0, $f2, $f4
/* 18EC */ c.lt.s $f0, $f12
/* 18F0 */ nop
/* 18F4 */ bc1fl  .L1908
/* 18F8 */ c.lt.s $f2, $f0
/* 18FC */ b      .L1918
/* 1900 */ mov.s  $f0, $f12
/* 1904 */ c.lt.s $f2, $f0
.L1908:
/* 1908 */ nop
/* 190C */ bc1f   .L1918
/* 1910 */ nop
/* 1914 */ mov.s  $f0, $f2
.L1918:
/* 1918 */ mul.s  $f10, $f8, $f0
/* 191C */ trunc.w.s $f16, $f10
/* 1920 */ mfc1   $v1, $f16
/* 1924 */ nop
/* 1928 */ sll    $t2, $v1, 16
/* 192C */ sra    $v1, $t2, 16
/* 1930 */ slti   $at, $v1, 0x401
/* 1934 */ bnel   $at, $zero, .L1948
/* 1938 */ slti   $at, $v1, -0x400
/* 193C */ b      .L1954
/* 1940 */ addiu  $v1, $zero, 0x400
/* 1944 */ slti   $at, $v1, -0x400
.L1948:
/* 1948 */ beql   $at, $zero, .L1958
/* 194C */ lh     $t4, 0x0($s1)
/* 1950 */ addiu  $v1, $zero, -0x400
.L1954:
/* 1954 */ lh     $t4, 0x0($s1)
.L1958:
/* 1958 */ addu   $t5, $t4, $v1
/* 195C */ sh     $t5, 0x7C($s0)
/* 1960 */ lw     $t9, GOT_angleDiff($gp)
/* 1964 */ lh     $a1, 0x7C($s0)
/* 1968 */ lh     $a0, 0x0($s1)
/* 196C */ jalr   $t9
/* 1970 */ nop
/* 1974 */ lw     $gp, 0x20($sp)
/* 1978 */ sll    $t6, $v0, 4
/* 197C */ negu   $t7, $t6
/* 1980 */ sh     $t7, 0x7E($s0)
/* 1984 */ lw     $t9, GOT_arctan2Table($gp)
/* 1988 */ lwc1   $f14, 0x48($sp)
/* 198C */ lwc1   $f12, 0x40($sp)
/* 1990 */ jalr   $t9
/* 1994 */ nop
/* 1998 */ lh     $t9, 0x7C($s0)
/* 199C */ lw     $gp, 0x20($sp)
/* 19A0 */ negu   $t8, $v0
/* 19A4 */ sh     $t8, 0x80($s0)
/* 19A8 */ sh     $t9, 0x0($s1)
/* 19AC */ lh     $t0, 0x7E($s0)
/* 19B0 */ lh     $v1, 0x4($s1)
/* 19B4 */ lui    $at, 0x43AF
/* 19B8 */ mtc1   $at, $f18
/* 19BC */ subu   $t1, $t0, $v1
/* 19C0 */ sra    $t2, $t1, 4
/* 19C4 */ addu   $t3, $v1, $t2
/* 19C8 */ sh     $t3, 0x4($s1)
/* 19CC */ lh     $t4, 0x80($s0)
/* 19D0 */ sh     $t4, 0x2($s1)
/* 19D4 */ lwc1   $f2, 0x10($s0)
/* 19D8 */ c.lt.s $f2, $f18
/* 19DC */ nop
/* 19E0 */ bc1fl  .L1A24
/* 19E4 */ lw     $t1, 0x8C($s0)
/* 19E8 */ lw     $at, GOT_ro($gp)
/* 19EC */ lh     $t5, 0x4($s1)
/* 19F0 */ lwc1   $f4, %lo(ro_20)($at)
/* 19F4 */ mtc1   $t5, $f6
/* 19F8 */ mul.s  $f0, $f2, $f4
/* 19FC */ cvt.s.w $f8, $f6
/* 1A00 */ mul.s  $f10, $f8, $f0
/* 1A04 */ trunc.w.s $f16, $f10
/* 1A08 */ mfc1   $t7, $f16
/* 1A0C */ nop
/* 1A10 */ sh     $t7, 0x4($s1)
/* 1A14 */ lbu    $t9, 0x8C($s0)
/* 1A18 */ ori    $t0, $t9, 0x8
/* 1A1C */ sb     $t0, 0x8C($s0)
/* 1A20 */ lw     $t1, 0x8C($s0)
.L1A24:
/* 1A24 */ sll    $t3, $t1, 4
/* 1A28 */ bgez   $t3, .L1A8C
/* 1A2C */ nop
/* 1A30 */ lwc1   $f18, 0x14($s0)
/* 1A34 */ lwc1   $f4, 0x10($s0)
/* 1A38 */ c.lt.s $f18, $f4
/* 1A3C */ nop
/* 1A40 */ bc1f   .L1A8C
/* 1A44 */ nop
/* 1A48 */ lw     $t4, GOT_gDLL_objfsa($gp)
/* 1A4C */ or     $a0, $s1, $zero
/* 1A50 */ lw     $a1, 0x54($sp)
/* 1A54 */ lw     $t4, 0x0($t4)
/* 1A58 */ or     $a2, $zero, $zero
/* 1A5C */ lw     $t5, 0x0($t4)
/* 1A60 */ lw     $t9, 0x14($t5)  # gDLL_objfsa[4]
/* 1A64 */ jalr   $t9
/* 1A68 */ nop
/* 1A6C */ lbu    $t7, 0x8C($s0)
/* 1A70 */ lw     $gp, 0x20($sp)
/* 1A74 */ addiu  $t0, $zero, 0x12C
/* 1A78 */ ori    $t8, $t7, 0x80
/* 1A7C */ sb     $t8, 0x8C($s0)
/* 1A80 */ sh     $t0, 0x82($s0)
/* 1A84 */ lw     $t1, 0x54($sp)
/* 1A88 */ sw     $zero, 0x2C8($t1)
.L1A8C:
/* 1A8C */ lw     $t9, GOT_cosTable($gp)
/* 1A90 */ lh     $a0, 0x2($s1)
/* 1A94 */ jalr   $t9
/* 1A98 */ negu   $a0, $a0
/* 1A9C */ lw     $gp, 0x20($sp)
/* 1AA0 */ swc1   $f0, 0x2C($sp)
/* 1AA4 */ lh     $a0, 0x0($s1)
/* 1AA8 */ lw     $t9, GOT_sinTable($gp)
/* 1AAC */ jalr   $t9
/* 1AB0 */ nop
/* 1AB4 */ lwc1   $f6, 0x2C($sp)
/* 1AB8 */ lwc1   $f10, 0x4($s0)
/* 1ABC */ lw     $gp, 0x20($sp)
/* 1AC0 */ mul.s  $f8, $f0, $f6
/* 1AC4 */ lh     $a0, 0x2($s1)
/* 1AC8 */ negu   $a0, $a0
/* 1ACC */ mul.s  $f16, $f8, $f10
/* 1AD0 */ swc1   $f16, 0x24($s1)
/* 1AD4 */ lw     $t9, GOT_sinTable($gp)
/* 1AD8 */ jalr   $t9
/* 1ADC */ nop
/* 1AE0 */ lwc1   $f18, 0x4($s0)
/* 1AE4 */ lw     $gp, 0x20($sp)
/* 1AE8 */ lh     $a0, 0x2($s1)
/* 1AEC */ mul.s  $f4, $f0, $f18
/* 1AF0 */ negu   $a0, $a0
/* 1AF4 */ swc1   $f4, 0x28($s1)
/* 1AF8 */ lw     $t9, GOT_cosTable($gp)
/* 1AFC */ jalr   $t9
/* 1B00 */ nop
/* 1B04 */ lw     $gp, 0x20($sp)
/* 1B08 */ swc1   $f0, 0x2C($sp)
/* 1B0C */ lh     $a0, 0x0($s1)
/* 1B10 */ lw     $t9, GOT_cosTable($gp)
/* 1B14 */ jalr   $t9
/* 1B18 */ nop
/* 1B1C */ lwc1   $f6, 0x2C($sp)
/* 1B20 */ lwc1   $f10, 0x4($s0)
/* 1B24 */ lw     $gp, 0x20($sp)
/* 1B28 */ mul.s  $f8, $f0, $f6
/* 1B2C */ lwc1   $f18, 0x28($s1)
/* 1B30 */ lw     $at, GOT_ro($gp)
/* 1B34 */ or     $a0, $s1, $zero
/* 1B38 */ mul.s  $f16, $f8, $f10
/* 1B3C */ swc1   $f16, 0x2C($s1)
/* 1B40 */ lwc1   $f4, %lo(ro_24)($at)
/* 1B44 */ lwc1   $f8, 0x4($s0)
/* 1B48 */ lui    $at, 0x4188
/* 1B4C */ mul.s  $f6, $f18, $f4
/* 1B50 */ mtc1   $at, $f16
/* 1B54 */ lui    $at, 0x3F00
/* 1B58 */ add.s  $f10, $f8, $f6
/* 1B5C */ swc1   $f10, 0x4($s0)
/* 1B60 */ lwc1   $f2, 0x4($s0)
/* 1B64 */ c.lt.s $f2, $f16
/* 1B68 */ nop
/* 1B6C */ bc1f   .L1B84
/* 1B70 */ nop
/* 1B74 */ mtc1   $at, $f18
/* 1B78 */ nop
/* 1B7C */ add.s  $f4, $f2, $f18
/* 1B80 */ swc1   $f4, 0x4($s0)
.L1B84:
/* 1B84 */ lw     $t9, GOT_objMove($gp)
/* 1B88 */ lw     $a1, 0x24($s1)
/* 1B8C */ lw     $a2, 0x28($s1)
/* 1B90 */ jalr   $t9
/* 1B94 */ lw     $a3, 0x2C($s1)
/* 1B98 */ lw     $gp, 0x20($sp)
/* 1B9C */ or     $a0, $s1, $zero
/* 1BA0 */ lw     $a1, 0x54($sp)
/* 1BA4 */ lw     $t9, GOT_text($gp)
/* 1BA8 */ or     $a2, $s0, $zero
/* 1BAC */ addiu  $t9, $t9, %lo(Swoop_isMovingAway)
/* 1BB0 */ jalr   $t9
/* 1BB4 */ nop
/* 1BB8 */ beqz   $v0, .L1BC8
/* 1BBC */ lw     $gp, 0x20($sp)
/* 1BC0 */ b      .L1BCC
/* 1BC4 */ addiu  $v0, $zero, 0x1
.L1BC8:
/* 1BC8 */ or     $v0, $zero, $zero
.L1BCC:
/* 1BCC */ lw     $ra, 0x24($sp)
/* 1BD0 */ lw     $s0, 0x18($sp)
/* 1BD4 */ lw     $s1, 0x1C($sp)
/* 1BD8 */ jr     $ra
/* 1BDC */ addiu  $sp, $sp, 0x50

# dead: slows down sideways, vertical speed plus 0.1 a frame
glabel Swoop_drift
/* 1BE0 */ lui    $gp, 0x0
/* 1BE4 */ ori    $gp, $gp, 0x0
/* 1BE8 */ nop
/* 1BEC */ addiu  $sp, $sp, -0x20
/* 1BF0 */ sw     $ra, 0x1C($sp)
/* 1BF4 */ sw     $gp, 0x18($sp)
/* 1BF8 */ sw     $a1, 0x24($sp)
/* 1BFC */ sw     $a2, 0x28($sp)
/* 1C00 */ beqz   $a3, .L1C50
/* 1C04 */ addiu  $a1, $zero, 0xA
/* 1C08 */ lw     $t9, GOT_objSetAttack($gp)
/* 1C0C */ addiu  $a2, $zero, 0x1
/* 1C10 */ addiu  $a3, $zero, -0x1
/* 1C14 */ jalr   $t9
/* 1C18 */ sw     $a0, 0x20($sp)
/* 1C1C */ lw     $a0, 0x20($sp)
/* 1C20 */ lw     $gp, 0x18($sp)
/* 1C24 */ addiu  $t6, $zero, 0xA
/* 1C28 */ lw     $t7, 0x54($a0)
/* 1C2C */ addiu  $t8, $zero, 0x1
/* 1C30 */ sb     $t6, 0x5D($t7)
/* 1C34 */ lw     $t9, 0x54($a0)
/* 1C38 */ sb     $t8, 0x5E($t9)
/* 1C3C */ lw     $t9, GOT_hitAddExtraObject($gp)
/* 1C40 */ jalr   $t9
/* 1C44 */ nop
/* 1C48 */ lw     $gp, 0x18($sp)
/* 1C4C */ lw     $a0, 0x20($sp)
.L1C50:
/* 1C50 */ lw     $at, GOT_ro($gp)
/* 1C54 */ lwc1   $f4, 0x28($a0)
/* 1C58 */ lwc1   $f10, 0x24($a0)
/* 1C5C */ lwc1   $f0, %lo(ro_28)($at)
/* 1C60 */ lw     $at, GOT_ro($gp)
/* 1C64 */ mul.s  $f16, $f10, $f0
/* 1C68 */ lwc1   $f6, %lo(ro_2C)($at)
/* 1C6C */ add.s  $f8, $f4, $f6
/* 1C70 */ lwc1   $f6, 0x2C($a0)
/* 1C74 */ swc1   $f16, 0x24($a0)
/* 1C78 */ lw     $a1, 0x24($a0)
/* 1C7C */ swc1   $f8, 0x28($a0)
/* 1C80 */ lwc1   $f18, 0x28($a0)
/* 1C84 */ mul.s  $f4, $f18, $f0
/* 1C88 */ nop
/* 1C8C */ mul.s  $f8, $f6, $f0
/* 1C90 */ swc1   $f4, 0x28($a0)
/* 1C94 */ lw     $a2, 0x28($a0)
/* 1C98 */ swc1   $f8, 0x2C($a0)
/* 1C9C */ lw     $t9, GOT_objMove($gp)
/* 1CA0 */ lw     $a3, 0x2C($a0)
/* 1CA4 */ jalr   $t9
/* 1CA8 */ nop
/* 1CAC */ lw     $gp, 0x18($sp)
/* 1CB0 */ lw     $ra, 0x1C($sp)
/* 1CB4 */ addiu  $sp, $sp, 0x20
/* 1CB8 */ jr     $ra
/* 1CBC */ nop

# move state 0: follows its curve; after a wait attacks the player (1, once by bit 0x779) or object 0x484 (6)
glabel Swoop_moveStateFlyRound
/* 1CC0 */ lui    $gp, 0x0
/* 1CC4 */ ori    $gp, $gp, 0x0
/* 1CC8 */ nop
/* 1CCC */ addiu  $sp, $sp, -0x30
/* 1CD0 */ sw     $s2, 0x1C($sp)
/* 1CD4 */ sw     $s1, 0x18($sp)
/* 1CD8 */ or     $s1, $a0, $zero
/* 1CDC */ or     $s2, $a1, $zero
/* 1CE0 */ sw     $ra, 0x24($sp)
/* 1CE4 */ sw     $gp, 0x20($sp)
/* 1CE8 */ sw     $s0, 0x14($sp)
/* 1CEC */ sw     $a2, 0x38($sp)
/* 1CF0 */ lw     $a1, 0xB8($s1)
/* 1CF4 */ lw     $t9, GOT_text($gp)
/* 1CF8 */ or     $a0, $s1, $zero
/* 1CFC */ lw     $s0, 0x3F4($a1)
/* 1D00 */ sb     $zero, 0x341($s2)
/* 1D04 */ addiu  $t9, $t9, %lo(Swoop_flyAlongCurve)
/* 1D08 */ sb     $zero, 0x8B($s0)
/* 1D0C */ addiu  $a3, $zero, 0x1
/* 1D10 */ sw     $a1, 0x2C($sp)
/* 1D14 */ jalr   $t9
/* 1D18 */ or     $a2, $s0, $zero
/* 1D1C */ lw     $t6, 0x8C($s0)
/* 1D20 */ lw     $gp, 0x20($sp)
/* 1D24 */ lw     $a1, 0x2C($sp)
/* 1D28 */ srl    $t7, $t6, 31
/* 1D2C */ beql   $t7, $zero, .L1D8C
/* 1D30 */ lhu    $v0, 0x82($s0)
/* 1D34 */ lbu    $t8, 0x8C($s0)
/* 1D38 */ lw     $at, GOT_ro($gp)
/* 1D3C */ or     $a0, $s1, $zero
/* 1D40 */ andi   $t9, $t8, 0xFF7F
/* 1D44 */ sb     $t9, 0x8C($s0)
/* 1D48 */ sb     $zero, 0x3B4($a1)
/* 1D4C */ sh     $zero, 0x3B6($a1)
/* 1D50 */ lwc1   $f4, %lo(ro_30)($at)
/* 1D54 */ swc1   $f4, 0x0($s0)
/* 1D58 */ lw     $t9, GOT_objHitsOn($gp)
/* 1D5C */ jalr   $t9
/* 1D60 */ nop
/* 1D64 */ lw     $gp, 0x20($sp)
/* 1D68 */ or     $a0, $s1, $zero
/* 1D6C */ or     $a1, $zero, $zero
/* 1D70 */ lw     $t9, GOT_objSetAnim($gp)
/* 1D74 */ addiu  $a2, $zero, 0x0
/* 1D78 */ or     $a3, $zero, $zero
/* 1D7C */ jalr   $t9
/* 1D80 */ nop
/* 1D84 */ lw     $gp, 0x20($sp)
/* 1D88 */ lhu    $v0, 0x82($s0)
.L1D8C:
/* 1D8C */ beqz   $v0, .L1DB8
/* 1D90 */ nop
/* 1D94 */ lw     $v1, GOT_D_8008C950($gp)
/* 1D98 */ lbu    $v1, 0x0($v1)
/* 1D9C */ slt    $at, $v1, $v0
/* 1DA0 */ beqz   $at, .L1DB0
/* 1DA4 */ subu   $t0, $v0, $v1
/* 1DA8 */ b      .L1E58
/* 1DAC */ sh     $t0, 0x82($s0)
.L1DB0:
/* 1DB0 */ b      .L1E58
/* 1DB4 */ sh     $zero, 0x82($s0)
.L1DB8:
/* 1DB8 */ lw     $t9, GOT_bitTableGet($gp)
/* 1DBC */ addiu  $a0, $zero, 0x779
/* 1DC0 */ jalr   $t9
/* 1DC4 */ nop
/* 1DC8 */ bnez   $v0, .L1E1C
/* 1DCC */ lw     $gp, 0x20($sp)
/* 1DD0 */ lw     $t9, GOT_bitTableSet($gp)
/* 1DD4 */ addiu  $a0, $zero, 0x779
/* 1DD8 */ addiu  $a1, $zero, 0x1
/* 1DDC */ jalr   $t9
/* 1DE0 */ nop
/* 1DE4 */ lw     $gp, 0x20($sp)
/* 1DE8 */ or     $a0, $s1, $zero
/* 1DEC */ or     $a1, $s2, $zero
/* 1DF0 */ lw     $t1, GOT_gDLL_objfsa($gp)
/* 1DF4 */ addiu  $a2, $zero, 0x1
/* 1DF8 */ lw     $t1, 0x0($t1)
/* 1DFC */ lw     $t2, 0x0($t1)
/* 1E00 */ lw     $t9, 0x14($t2)  # gDLL_objfsa[4]
/* 1E04 */ jalr   $t9
/* 1E08 */ nop
/* 1E0C */ lw     $t3, 0x78($s0)
/* 1E10 */ lw     $gp, 0x20($sp)
/* 1E14 */ b      .L1E4C
/* 1E18 */ sw     $t3, 0x2C8($s2)
.L1E1C:
/* 1E1C */ lw     $t4, GOT_gDLL_objfsa($gp)
/* 1E20 */ or     $a0, $s1, $zero
/* 1E24 */ or     $a1, $s2, $zero
/* 1E28 */ lw     $t4, 0x0($t4)
/* 1E2C */ addiu  $a2, $zero, 0x6
/* 1E30 */ lw     $t5, 0x0($t4)
/* 1E34 */ lw     $t9, 0x14($t5)  # gDLL_objfsa[4]
/* 1E38 */ jalr   $t9
/* 1E3C */ nop
/* 1E40 */ lw     $t6, 0x74($s0)
/* 1E44 */ lw     $gp, 0x20($sp)
/* 1E48 */ sw     $t6, 0x2C8($s2)
.L1E4C:
/* 1E4C */ lbu    $t8, 0x8C($s0)
/* 1E50 */ ori    $t0, $t8, 0x80
/* 1E54 */ sb     $t0, 0x8C($s0)
.L1E58:
/* 1E58 */ or     $v0, $zero, $zero
/* 1E5C */ lw     $ra, 0x24($sp)
/* 1E60 */ lw     $s0, 0x14($sp)
/* 1E64 */ lw     $s1, 0x18($sp)
/* 1E68 */ lw     $s2, 0x1C($sp)
/* 1E6C */ jr     $ra
/* 1E70 */ addiu  $sp, $sp, 0x30

# move state 1: flies at the player; closer than 20: state 2; not allowed any more: state 0
glabel Swoop_moveStateAttackPlayer
/* 1E74 */ lui    $gp, 0x0
/* 1E78 */ ori    $gp, $gp, 0x0
/* 1E7C */ nop
/* 1E80 */ addiu  $sp, $sp, -0x30
/* 1E84 */ sw     $s2, 0x1C($sp)
/* 1E88 */ sw     $s1, 0x18($sp)
/* 1E8C */ or     $s1, $a0, $zero
/* 1E90 */ or     $s2, $a1, $zero
/* 1E94 */ sw     $ra, 0x24($sp)
/* 1E98 */ sw     $gp, 0x20($sp)
/* 1E9C */ sw     $s0, 0x14($sp)
/* 1EA0 */ sw     $a2, 0x38($sp)
/* 1EA4 */ lw     $t6, 0xB8($s1)
/* 1EA8 */ addiu  $t8, $zero, 0x1
/* 1EAC */ sw     $t6, 0x2C($sp)
/* 1EB0 */ lw     $s0, 0x3F4($t6)
/* 1EB4 */ sb     $t8, 0x341($s2)
/* 1EB8 */ lw     $t9, 0x8C($s0)
/* 1EBC */ srl    $t0, $t9, 31
/* 1EC0 */ beql   $t0, $zero, .L1F68
/* 1EC4 */ lw     $v0, 0x78($s0)
/* 1EC8 */ lbu    $t1, 0x8C($s0)
/* 1ECC */ lw     $at, GOT_ro($gp)
/* 1ED0 */ addiu  $a0, $zero, 0xF0
/* 1ED4 */ andi   $t3, $t1, 0xFF7F
/* 1ED8 */ sb     $t3, 0x8C($s0)
/* 1EDC */ andi   $t4, $t3, 0xF7
/* 1EE0 */ sb     $t4, 0x8C($s0)
/* 1EE4 */ lwc1   $f4, %lo(ro_34)($at)
/* 1EE8 */ addiu  $a1, $zero, 0x1A4
/* 1EEC */ swc1   $f4, 0x0($s0)
/* 1EF0 */ lw     $t9, GOT_mathRnd($gp)
/* 1EF4 */ jalr   $t9
/* 1EF8 */ nop
/* 1EFC */ lw     $gp, 0x20($sp)
/* 1F00 */ sh     $v0, 0x88($s0)
/* 1F04 */ lwc1   $f6, 0x1C($s1)
/* 1F08 */ swc1   $f6, 0x8($s0)
/* 1F0C */ lw     $v1, 0x2C8($s2)
/* 1F10 */ lwc1   $f8, 0x18($s1)
/* 1F14 */ lwc1   $f16, 0x20($s1)
/* 1F18 */ lwc1   $f10, 0x18($v1)
/* 1F1C */ lwc1   $f18, 0x20($v1)
/* 1F20 */ lw     $t9, GOT_sqrtf($gp)
/* 1F24 */ sub.s  $f0, $f8, $f10
/* 1F28 */ sub.s  $f2, $f16, $f18
/* 1F2C */ mul.s  $f4, $f0, $f0
/* 1F30 */ nop
/* 1F34 */ mul.s  $f6, $f2, $f2
/* 1F38 */ jalr   $t9
/* 1F3C */ add.s  $f12, $f4, $f6
/* 1F40 */ lw     $gp, 0x20($sp)
/* 1F44 */ swc1   $f0, 0xC($s0)
/* 1F48 */ or     $a0, $s1, $zero
/* 1F4C */ lw     $t9, GOT_objSetAnim($gp)
/* 1F50 */ addiu  $a1, $zero, 0x6
/* 1F54 */ addiu  $a2, $zero, 0x0
/* 1F58 */ jalr   $t9
/* 1F5C */ or     $a3, $zero, $zero
/* 1F60 */ lw     $gp, 0x20($sp)
/* 1F64 */ lw     $v0, 0x78($s0)
.L1F68:
/* 1F68 */ lw     $t9, GOT_text($gp)
/* 1F6C */ or     $a0, $s1, $zero
/* 1F70 */ lwc1   $f8, 0x18($v0)
/* 1F74 */ addiu  $t9, $t9, %lo(Swoop_flyToPoint)
/* 1F78 */ or     $a2, $s0, $zero
/* 1F7C */ swc1   $f8, 0x24($s0)
/* 1F80 */ lwc1   $f10, 0x1C($v0)
/* 1F84 */ addiu  $a3, $s0, 0x24
/* 1F88 */ swc1   $f10, 0x28($s0)
/* 1F8C */ lwc1   $f16, 0x20($v0)
/* 1F90 */ swc1   $f16, 0x2C($s0)
/* 1F94 */ jalr   $t9
/* 1F98 */ lw     $a1, 0x2C($sp)
/* 1F9C */ lw     $t5, 0x8C($s0)
/* 1FA0 */ lw     $gp, 0x20($sp)
/* 1FA4 */ sll    $t6, $t5, 2
/* 1FA8 */ srl    $t7, $t6, 30
/* 1FAC */ bnel   $t7, $zero, .L1FF0
/* 1FB0 */ lui    $at, 0x41A0
/* 1FB4 */ lw     $t8, GOT_gDLL_objfsa($gp)
/* 1FB8 */ or     $a0, $s1, $zero
/* 1FBC */ or     $a1, $s2, $zero
/* 1FC0 */ lw     $t8, 0x0($t8)
/* 1FC4 */ or     $a2, $zero, $zero
/* 1FC8 */ lw     $t9, 0x0($t8)
/* 1FCC */ lw     $t9, 0x14($t9)  # gDLL_objfsa[4]
/* 1FD0 */ jalr   $t9
/* 1FD4 */ nop
/* 1FD8 */ lbu    $t1, 0x8C($s0)
/* 1FDC */ lw     $gp, 0x20($sp)
/* 1FE0 */ ori    $t2, $t1, 0x80
/* 1FE4 */ sb     $t2, 0x8C($s0)
/* 1FE8 */ sw     $zero, 0x2C8($s2)
/* 1FEC */ lui    $at, 0x41A0
.L1FF0:
/* 1FF0 */ mtc1   $at, $f4
/* 1FF4 */ lwc1   $f18, 0x10($s0)
/* 1FF8 */ c.lt.s $f18, $f4
/* 1FFC */ nop
/* 2000 */ bc1fl  .L2040
/* 2004 */ or     $v0, $zero, $zero
/* 2008 */ lw     $t3, GOT_gDLL_objfsa($gp)
/* 200C */ or     $a0, $s1, $zero
/* 2010 */ or     $a1, $s2, $zero
/* 2014 */ lw     $t3, 0x0($t3)
/* 2018 */ addiu  $a2, $zero, 0x2
/* 201C */ lw     $t4, 0x0($t3)
/* 2020 */ lw     $t9, 0x14($t4)  # gDLL_objfsa[4]
/* 2024 */ jalr   $t9
/* 2028 */ nop
/* 202C */ lbu    $t6, 0x8C($s0)
/* 2030 */ lw     $gp, 0x20($sp)
/* 2034 */ ori    $t7, $t6, 0x80
/* 2038 */ sb     $t7, 0x8C($s0)
/* 203C */ or     $v0, $zero, $zero
.L2040:
/* 2040 */ lw     $ra, 0x24($sp)
/* 2044 */ lw     $s0, 0x14($sp)
/* 2048 */ lw     $s1, 0x18($sp)
/* 204C */ lw     $s2, 0x1C($sp)
/* 2050 */ jr     $ra
/* 2054 */ addiu  $sp, $sp, 0x30

# move state 6: dives on a computed curve to object 0x484, hits it, flies off to state 0
glabel Swoop_moveStateAttackHighTop
/* 2058 */ lui    $gp, 0x0
/* 205C */ ori    $gp, $gp, 0x0
/* 2060 */ nop
/* 2064 */ addiu  $sp, $sp, -0xC8
/* 2068 */ sw     $s5, 0x50($sp)
/* 206C */ or     $s5, $a0, $zero
/* 2070 */ sw     $ra, 0x64($sp)
/* 2074 */ sw     $fp, 0x60($sp)
/* 2078 */ sw     $gp, 0x5C($sp)
/* 207C */ sw     $s7, 0x58($sp)
/* 2080 */ sw     $s6, 0x54($sp)
/* 2084 */ sw     $s4, 0x4C($sp)
/* 2088 */ sw     $s3, 0x48($sp)
/* 208C */ sw     $s2, 0x44($sp)
/* 2090 */ sw     $s1, 0x40($sp)
/* 2094 */ sw     $s0, 0x3C($sp)
/* 2098 */ sdc1   $f26, 0x30($sp)
/* 209C */ sdc1   $f24, 0x28($sp)
/* 20A0 */ sdc1   $f22, 0x20($sp)
/* 20A4 */ sdc1   $f20, 0x18($sp)
/* 20A8 */ sw     $a1, 0xCC($sp)
/* 20AC */ sw     $a2, 0xD0($sp)
/* 20B0 */ lw     $v0, 0xB8($s5)
/* 20B4 */ lw     $t7, 0xCC($sp)
/* 20B8 */ addiu  $t6, $zero, 0x1
/* 20BC */ lw     $s0, 0x3F4($v0)
/* 20C0 */ or     $fp, $zero, $zero
/* 20C4 */ lw     $s1, 0x74($s0)
/* 20C8 */ sb     $t6, 0x341($t7)
/* 20CC */ addiu  $s7, $s0, 0x24
/* 20D0 */ lw     $t8, 0x68($s1)
/* 20D4 */ or     $a1, $s7, $zero
/* 20D8 */ or     $a0, $s1, $zero
/* 20DC */ lw     $t9, 0x0($t8)
/* 20E0 */ lw     $t9, 0x20($t9)
/* 20E4 */ jalr   $t9
/* 20E8 */ nop
/* 20EC */ lui    $at, 0x42BE
/* 20F0 */ mtc1   $at, $f6
/* 20F4 */ lwc1   $f4, 0x28($s0)
/* 20F8 */ lw     $t0, 0x8C($s0)
/* 20FC */ lw     $gp, 0x5C($sp)
/* 2100 */ add.s  $f8, $f4, $f6
/* 2104 */ srl    $t1, $t0, 31
/* 2108 */ ori    $s3, $zero, 0x8000
/* 210C */ beqz   $t1, .L22A0
/* 2110 */ swc1   $f8, 0x28($s0)
/* 2114 */ lbu    $t2, 0x8C($s0)
/* 2118 */ lui    $at, 0x4040
/* 211C */ mtc1   $zero, $f24
/* 2120 */ andi   $t4, $t2, 0xFF7F
/* 2124 */ mtc1   $at, $f10
/* 2128 */ andi   $t6, $t4, 0xF7
/* 212C */ sb     $t4, 0x8C($s0)
/* 2130 */ sb     $t6, 0x8C($s0)
/* 2134 */ andi   $t7, $t6, 0xF8
/* 2138 */ sb     $t7, 0x8C($s0)
/* 213C */ swc1   $f24, 0x70($s0)
/* 2140 */ swc1   $f10, 0x6C($s0)
/* 2144 */ lh     $t8, 0x0($s1)
/* 2148 */ lwc1   $f16, 0x18($s5)
/* 214C */ lwc1   $f18, 0x24($s0)
/* 2150 */ addu   $s2, $t8, $s3
/* 2154 */ sll    $t9, $s2, 16
/* 2158 */ sra    $s2, $t9, 16
/* 215C */ lw     $t9, GOT_arctan2Table($gp)
/* 2160 */ lwc1   $f4, 0x20($s5)
/* 2164 */ lwc1   $f6, 0x2C($s0)
/* 2168 */ sub.s  $f12, $f16, $f18
/* 216C */ jalr   $t9
/* 2170 */ sub.s  $f14, $f4, $f6
/* 2174 */ lw     $gp, 0x5C($sp)
/* 2178 */ sll    $a1, $v0, 16
/* 217C */ sra    $t1, $a1, 16
/* 2180 */ lw     $t9, GOT_angleDiff($gp)
/* 2184 */ or     $a1, $t1, $zero
/* 2188 */ or     $a0, $s2, $zero
/* 218C */ jalr   $t9
/* 2190 */ nop
/* 2194 */ lw     $gp, 0x5C($sp)
/* 2198 */ bgez   $v0, .L21A8
/* 219C */ sra    $t2, $v0, 1
/* 21A0 */ addiu  $at, $v0, 0x1
/* 21A4 */ sra    $t2, $at, 1
.L21A8:
/* 21A8 */ addu   $t5, $s2, $t2
/* 21AC */ sh     $t5, 0x84($s0)
/* 21B0 */ lw     $t9, GOT_mathRnd($gp)
/* 21B4 */ addiu  $a0, $zero, -0x800
/* 21B8 */ addiu  $a1, $zero, 0x800
/* 21BC */ jalr   $t9
/* 21C0 */ nop
/* 21C4 */ addu   $t6, $v0, $s2
/* 21C8 */ addu   $t7, $t6, $s3
/* 21CC */ lw     $gp, 0x5C($sp)
/* 21D0 */ sh     $t7, 0x86($s0)
/* 21D4 */ lwc1   $f8, 0x18($s5)
/* 21D8 */ lui    $at, 0x41A0
/* 21DC */ mtc1   $at, $f0
/* 21E0 */ swc1   $f8, 0x3C($s0)
/* 21E4 */ lwc1   $f10, 0x1C($s5)
/* 21E8 */ or     $a0, $s5, $zero
/* 21EC */ swc1   $f10, 0x40($s0)
/* 21F0 */ lwc1   $f16, 0x20($s5)
/* 21F4 */ swc1   $f16, 0x44($s0)
/* 21F8 */ lwc1   $f4, 0x24($s5)
/* 21FC */ lwc1   $f18, 0x18($s5)
/* 2200 */ mul.s  $f6, $f4, $f0
/* 2204 */ sub.s  $f8, $f18, $f6
/* 2208 */ swc1   $f8, 0x30($s0)
/* 220C */ lwc1   $f16, 0x28($s5)
/* 2210 */ lwc1   $f10, 0x1C($s5)
/* 2214 */ mul.s  $f4, $f16, $f0
/* 2218 */ sub.s  $f18, $f10, $f4
/* 221C */ swc1   $f18, 0x34($s0)
/* 2220 */ lwc1   $f8, 0x2C($s5)
/* 2224 */ lwc1   $f6, 0x20($s5)
/* 2228 */ mul.s  $f16, $f8, $f0
/* 222C */ sub.s  $f10, $f6, $f16
/* 2230 */ swc1   $f10, 0x38($s0)
/* 2234 */ lwc1   $f18, 0x24($s5)
/* 2238 */ lwc1   $f4, 0x18($s5)
/* 223C */ mul.s  $f8, $f18, $f0
/* 2240 */ add.s  $f6, $f4, $f8
/* 2244 */ swc1   $f6, 0x60($s0)
/* 2248 */ lwc1   $f10, 0x28($s5)
/* 224C */ lwc1   $f16, 0x1C($s5)
/* 2250 */ mul.s  $f18, $f10, $f0
/* 2254 */ add.s  $f4, $f16, $f18
/* 2258 */ swc1   $f4, 0x64($s0)
/* 225C */ lwc1   $f6, 0x2C($s5)
/* 2260 */ lwc1   $f8, 0x20($s5)
/* 2264 */ mul.s  $f10, $f6, $f0
/* 2268 */ add.s  $f16, $f8, $f10
/* 226C */ swc1   $f16, 0x68($s0)
/* 2270 */ lh     $t8, 0xA0($s5)
/* 2274 */ beqz   $t8, .L22A0
/* 2278 */ nop
/* 227C */ lw     $t9, GOT_objSetAnim($gp)
/* 2280 */ mfc1   $a2, $f24
/* 2284 */ or     $a1, $zero, $zero
/* 2288 */ jalr   $t9
/* 228C */ or     $a3, $zero, $zero
/* 2290 */ lw     $gp, 0x5C($sp)
/* 2294 */ lw     $at, GOT_ro($gp)
/* 2298 */ lwc1   $f26, %lo(ro_38)($at)
/* 229C */ swc1   $f26, 0x0($s0)
.L22A0:
/* 22A0 */ lw     $t9, GOT_sinTable($gp)
/* 22A4 */ lw     $at, GOT_ro($gp)
/* 22A8 */ mtc1   $zero, $f24
/* 22AC */ lh     $a0, 0x84($s0)
/* 22B0 */ jalr   $t9
/* 22B4 */ lwc1   $f26, %lo(ro_3C)($at)
/* 22B8 */ lui    $at, 0x437A
/* 22BC */ mtc1   $at, $f20
/* 22C0 */ lwc1   $f4, 0x24($s0)
/* 22C4 */ lw     $gp, 0x5C($sp)
/* 22C8 */ mul.s  $f18, $f0, $f20
/* 22CC */ lwc1   $f8, 0x28($s0)
/* 22D0 */ lh     $a0, 0x84($s0)
/* 22D4 */ swc1   $f8, 0x4C($s0)
/* 22D8 */ add.s  $f6, $f18, $f4
/* 22DC */ swc1   $f6, 0x48($s0)
/* 22E0 */ lw     $t9, GOT_cosTable($gp)
/* 22E4 */ jalr   $t9
/* 22E8 */ nop
/* 22EC */ mul.s  $f10, $f0, $f20
/* 22F0 */ lwc1   $f16, 0x2C($s0)
/* 22F4 */ lw     $v0, 0x78($s0)
/* 22F8 */ lw     $gp, 0x5C($sp)
/* 22FC */ lui    $at, 0x41C8
/* 2300 */ mtc1   $at, $f8
/* 2304 */ lui    $at, 0x4270
/* 2308 */ add.s  $f18, $f10, $f16
/* 230C */ mtc1   $at, $f16
/* 2310 */ lui    $at, 0x3F80
/* 2314 */ mtc1   $at, $f20
/* 2318 */ swc1   $f18, 0x50($s0)
/* 231C */ lwc1   $f4, 0x18($v0)
/* 2320 */ lwc1   $f2, 0x70($s0)
/* 2324 */ addiu  $s2, $zero, 0x4
/* 2328 */ swc1   $f4, 0x54($s0)
/* 232C */ lwc1   $f6, 0x1C($v0)
/* 2330 */ addiu  $s1, $zero, 0x2
/* 2334 */ add.s  $f10, $f6, $f8
/* 2338 */ add.s  $f18, $f10, $f16
/* 233C */ swc1   $f18, 0x58($s0)
/* 2340 */ lwc1   $f4, 0x20($v0)
/* 2344 */ swc1   $f4, 0x5C($s0)
/* 2348 */ c.le.s $f20, $f2
.L234C:
/* 234C */ nop
/* 2350 */ bc1fl  .L2414
/* 2354 */ lbu    $v1, 0x8C($s0)
/* 2358 */ addiu  $fp, $zero, 0x1
/* 235C */ lbu    $t9, 0x8C($s0)
.L2360:
/* 2360 */ sub.s  $f6, $f2, $f20
/* 2364 */ or     $a1, $zero, $zero
/* 2368 */ addiu  $t0, $t9, 0x1
/* 236C */ andi   $t1, $t0, 0x7
/* 2370 */ andi   $t2, $t9, 0xFFF8
/* 2374 */ or     $v1, $t1, $t2
/* 2378 */ andi   $t4, $v1, 0x7
/* 237C */ swc1   $f6, 0x70($s0)
/* 2380 */ beq    $t4, $s1, .L2398
/* 2384 */ sb     $v1, 0x8C($s0)
/* 2388 */ beq    $t4, $s2, .L23B8
/* 238C */ nop
/* 2390 */ b      .L2400
/* 2394 */ lwc1   $f2, 0x70($s0)
.L2398:
/* 2398 */ lw     $t9, GOT_objAddHit($gp)
/* 239C */ lw     $a0, 0x74($s0)
/* 23A0 */ sw     $zero, 0x10($sp)
/* 23A4 */ addiu  $a2, $zero, 0xF
/* 23A8 */ jalr   $t9
/* 23AC */ addiu  $a3, $zero, 0x1
/* 23B0 */ b      .L23FC
/* 23B4 */ lw     $gp, 0x5C($sp)
.L23B8:
/* 23B8 */ lw     $t5, GOT_gDLL_objfsa($gp)
/* 23BC */ or     $a0, $s5, $zero
/* 23C0 */ lw     $a1, 0xCC($sp)
/* 23C4 */ lw     $t5, 0x0($t5)
/* 23C8 */ or     $a2, $zero, $zero
/* 23CC */ lw     $t6, 0x0($t5)
/* 23D0 */ lw     $t9, 0x14($t6)  # gDLL_objfsa[4]
/* 23D4 */ jalr   $t9
/* 23D8 */ nop
/* 23DC */ lbu    $t8, 0x8C($s0)
/* 23E0 */ lw     $gp, 0x5C($sp)
/* 23E4 */ addiu  $t1, $zero, 0x12C
/* 23E8 */ ori    $t0, $t8, 0x80
/* 23EC */ sb     $t0, 0x8C($s0)
/* 23F0 */ sh     $t1, 0x82($s0)
/* 23F4 */ b      .L2840
/* 23F8 */ or     $v0, $zero, $zero
.L23FC:
/* 23FC */ lwc1   $f2, 0x70($s0)
.L2400:
/* 2400 */ c.le.s $f20, $f2
/* 2404 */ nop
/* 2408 */ bc1tl  .L2360
/* 240C */ lbu    $t9, 0x8C($s0)
/* 2410 */ lbu    $v1, 0x8C($s0)
.L2414:
/* 2414 */ addiu  $t3, $s0, 0x30
/* 2418 */ addiu  $t4, $s0, 0x3C
/* 241C */ andi   $t2, $v1, 0x7
/* 2420 */ beqz   $t2, .L2450
/* 2424 */ addiu  $t5, $s0, 0x48
/* 2428 */ addiu  $at, $zero, 0x1
/* 242C */ beql   $t2, $at, .L2468
/* 2430 */ lui    $at, 0x3F40
/* 2434 */ beq    $t2, $s1, .L2508
/* 2438 */ addiu  $t9, $s0, 0x48
/* 243C */ addiu  $at, $zero, 0x3
/* 2440 */ beql   $t2, $at, .L2528
/* 2444 */ lh     $t0, 0xA0($s5)
/* 2448 */ b      .L2570
/* 244C */ nop
.L2450:
/* 2450 */ sw     $t3, 0xA8($sp)
/* 2454 */ sw     $t4, 0xAC($sp)
/* 2458 */ sw     $t5, 0xB0($sp)
/* 245C */ b      .L2570
/* 2460 */ sw     $s7, 0xB4($sp)
/* 2464 */ lui    $at, 0x3F40
.L2468:
/* 2468 */ mtc1   $at, $f8
/* 246C */ addiu  $s3, $s0, 0x3C
/* 2470 */ addiu  $s6, $s0, 0x48
/* 2474 */ c.lt.s $f2, $f8
/* 2478 */ addiu  $s4, $s0, 0x54
/* 247C */ bc1fl  .L24C0
/* 2480 */ lh     $t6, 0xA0($s5)
/* 2484 */ lh     $v0, 0xA0($s5)
/* 2488 */ addiu  $at, $zero, 0x4
/* 248C */ beq    $v0, $at, .L24F4
/* 2490 */ addiu  $at, $zero, 0x5
/* 2494 */ beq    $v0, $at, .L24F4
/* 2498 */ or     $a0, $s5, $zero
/* 249C */ lw     $t9, GOT_objSetAnim($gp)
/* 24A0 */ mfc1   $a2, $f24
/* 24A4 */ addiu  $a1, $zero, 0x4
/* 24A8 */ jalr   $t9
/* 24AC */ or     $a3, $zero, $zero
/* 24B0 */ lw     $gp, 0x5C($sp)
/* 24B4 */ b      .L24F4
/* 24B8 */ swc1   $f26, 0x0($s0)
/* 24BC */ lh     $t6, 0xA0($s5)
.L24C0:
/* 24C0 */ addiu  $at, $zero, 0x6
/* 24C4 */ or     $a0, $s5, $zero
/* 24C8 */ beql   $t6, $at, .L24F8
/* 24CC */ sw     $s3, 0xA8($sp)
/* 24D0 */ lw     $t9, GOT_objSetAnim($gp)
/* 24D4 */ mfc1   $a2, $f24
/* 24D8 */ addiu  $a1, $zero, 0x6
/* 24DC */ jalr   $t9
/* 24E0 */ or     $a3, $zero, $zero
/* 24E4 */ lw     $gp, 0x5C($sp)
/* 24E8 */ lw     $at, GOT_ro($gp)
/* 24EC */ lwc1   $f10, %lo(ro_40)($at)
/* 24F0 */ swc1   $f10, 0x0($s0)
.L24F4:
/* 24F4 */ sw     $s3, 0xA8($sp)
.L24F8:
/* 24F8 */ sw     $s6, 0xAC($sp)
/* 24FC */ sw     $s7, 0xB0($sp)
/* 2500 */ b      .L2570
/* 2504 */ sw     $s4, 0xB4($sp)
.L2508:
/* 2508 */ addiu  $t7, $s0, 0x54
/* 250C */ addiu  $t8, $s0, 0x3C
/* 2510 */ sw     $t9, 0xA8($sp)
/* 2514 */ sw     $s7, 0xAC($sp)
/* 2518 */ sw     $t7, 0xB0($sp)
/* 251C */ b      .L2570
/* 2520 */ sw     $t8, 0xB4($sp)
/* 2524 */ lh     $t0, 0xA0($s5)
.L2528:
/* 2528 */ addiu  $s3, $s0, 0x3C
/* 252C */ addiu  $s4, $s0, 0x54
/* 2530 */ beqz   $t0, .L2560
/* 2534 */ addiu  $v1, $s0, 0x60
/* 2538 */ lw     $t9, GOT_objSetAnim($gp)
/* 253C */ mfc1   $a2, $f24
/* 2540 */ or     $a0, $s5, $zero
/* 2544 */ or     $a1, $zero, $zero
/* 2548 */ or     $a3, $zero, $zero
/* 254C */ jalr   $t9
/* 2550 */ sw     $v1, 0x6C($sp)
/* 2554 */ lw     $gp, 0x5C($sp)
/* 2558 */ lw     $v1, 0x6C($sp)
/* 255C */ swc1   $f26, 0x0($s0)
.L2560:
/* 2560 */ sw     $s7, 0xA8($sp)
/* 2564 */ sw     $s4, 0xAC($sp)
/* 2568 */ sw     $s3, 0xB0($sp)
/* 256C */ sw     $v1, 0xB4($sp)
.L2570:
/* 2570 */ bnez   $fp, .L261C
/* 2574 */ lw     $t1, 0xA8($sp)
/* 2578 */ lw     $t2, 0xAC($sp)
/* 257C */ lw     $t3, 0xB0($sp)
/* 2580 */ lw     $t4, 0xB4($sp)
/* 2584 */ lw     $t9, GOT_curveCardinal($gp)
/* 2588 */ lwc1   $f16, 0x70($s0)
/* 258C */ lwc1   $f12, 0x0($t1)
/* 2590 */ lwc1   $f14, 0x0($t2)
/* 2594 */ lw     $a2, 0x0($t3)
/* 2598 */ lw     $a3, 0x0($t4)
/* 259C */ jalr   $t9
/* 25A0 */ swc1   $f16, 0x10($sp)
/* 25A4 */ lw     $t9, 0xB0($sp)
/* 25A8 */ lw     $gp, 0x5C($sp)
/* 25AC */ swc1   $f0, 0x84($sp)
/* 25B0 */ lw     $t5, 0xA8($sp)
/* 25B4 */ lw     $t6, 0xAC($sp)
/* 25B8 */ lw     $t7, 0xB4($sp)
/* 25BC */ lw     $a2, 0x4($t9)
/* 25C0 */ lw     $t9, GOT_curveCardinal($gp)
/* 25C4 */ lwc1   $f18, 0x70($s0)
/* 25C8 */ lwc1   $f12, 0x4($t5)
/* 25CC */ lwc1   $f14, 0x4($t6)
/* 25D0 */ lw     $a3, 0x4($t7)
/* 25D4 */ jalr   $t9
/* 25D8 */ swc1   $f18, 0x10($sp)
/* 25DC */ lw     $gp, 0x5C($sp)
/* 25E0 */ swc1   $f0, 0x80($sp)
/* 25E4 */ lw     $t8, 0xA8($sp)
/* 25E8 */ lw     $t0, 0xAC($sp)
/* 25EC */ lw     $t1, 0xB0($sp)
/* 25F0 */ lw     $t2, 0xB4($sp)
/* 25F4 */ lw     $t9, GOT_curveCardinal($gp)
/* 25F8 */ lwc1   $f4, 0x70($s0)
/* 25FC */ lwc1   $f12, 0x8($t8)
/* 2600 */ lwc1   $f14, 0x8($t0)
/* 2604 */ lw     $a2, 0x8($t1)
/* 2608 */ lw     $a3, 0x8($t2)
/* 260C */ jalr   $t9
/* 2610 */ swc1   $f4, 0x10($sp)
/* 2614 */ lw     $gp, 0x5C($sp)
/* 2618 */ swc1   $f0, 0x7C($sp)
.L261C:
/* 261C */ lw     $at, GOT_D_8008C958($gp)
/* 2620 */ lwc1   $f6, 0x6C($s0)
/* 2624 */ lw     $t9, GOT_text($gp)
/* 2628 */ lwc1   $f8, 0x0($at)
/* 262C */ addiu  $t3, $zero, 0x8
/* 2630 */ addiu  $t9, $t9, %lo(Swoop_curveLength)
/* 2634 */ mul.s  $f22, $f6, $f8
/* 2638 */ sw     $t3, 0x10($sp)
/* 263C */ lw     $a0, 0xA8($sp)
/* 2640 */ lw     $a1, 0xAC($sp)
/* 2644 */ lw     $a2, 0xB0($sp)
/* 2648 */ jalr   $t9
/* 264C */ lw     $a3, 0xB4($sp)
/* 2650 */ div.s  $f16, $f22, $f0
/* 2654 */ lwc1   $f10, 0x70($s0)
/* 2658 */ lw     $gp, 0x5C($sp)
/* 265C */ add.s  $f18, $f10, $f16
/* 2660 */ swc1   $f18, 0x70($s0)
/* 2664 */ lwc1   $f2, 0x70($s0)
/* 2668 */ c.le.s $f20, $f2
/* 266C */ nop
/* 2670 */ bc1fl  .L2684
/* 2674 */ lwc1   $f4, 0x98($s5)
/* 2678 */ beql   $fp, $zero, .L234C
/* 267C */ c.le.s $f20, $f2
/* 2680 */ lwc1   $f4, 0x98($s5)
.L2684:
/* 2684 */ c.eq.s $f20, $f4
/* 2688 */ nop
/* 268C */ bc1fl  .L2700
/* 2690 */ lw     $t9, 0xB4($sp)
/* 2694 */ lh     $v1, 0xA0($s5)
/* 2698 */ addiu  $at, $zero, 0x4
/* 269C */ or     $a0, $s5, $zero
/* 26A0 */ beq    $v1, $at, .L26B8
/* 26A4 */ addiu  $at, $zero, 0x6
/* 26A8 */ beq    $v1, $at, .L26DC
/* 26AC */ or     $a0, $s5, $zero
/* 26B0 */ b      .L2700
/* 26B4 */ lw     $t9, 0xB4($sp)
.L26B8:
/* 26B8 */ lw     $t9, GOT_objSetAnim($gp)
/* 26BC */ mfc1   $a2, $f24
/* 26C0 */ addiu  $a1, $zero, 0x5
/* 26C4 */ jalr   $t9
/* 26C8 */ or     $a3, $zero, $zero
/* 26CC */ lw     $gp, 0x5C($sp)
/* 26D0 */ swc1   $f26, 0x0($s0)
/* 26D4 */ b      .L26FC
/* 26D8 */ lwc1   $f2, 0x70($s0)
.L26DC:
/* 26DC */ lw     $t9, GOT_objSetAnim($gp)
/* 26E0 */ mfc1   $a2, $f24
/* 26E4 */ or     $a1, $zero, $zero
/* 26E8 */ jalr   $t9
/* 26EC */ or     $a3, $zero, $zero
/* 26F0 */ lw     $gp, 0x5C($sp)
/* 26F4 */ swc1   $f26, 0x0($s0)
/* 26F8 */ lwc1   $f2, 0x70($s0)
.L26FC:
/* 26FC */ lw     $t9, 0xB4($sp)
.L2700:
/* 2700 */ lw     $t4, 0xA8($sp)
/* 2704 */ lw     $t5, 0xAC($sp)
/* 2708 */ lw     $t6, 0xB0($sp)
/* 270C */ lw     $a3, 0x0($t9)
/* 2710 */ lw     $t9, GOT_curveCardinal($gp)
/* 2714 */ lwc1   $f12, 0x0($t4)
/* 2718 */ lwc1   $f14, 0x0($t5)
/* 271C */ lw     $a2, 0x0($t6)
/* 2720 */ jalr   $t9
/* 2724 */ swc1   $f2, 0x10($sp)
/* 2728 */ lw     $gp, 0x5C($sp)
/* 272C */ lw     $t7, 0xA8($sp)
/* 2730 */ lw     $t8, 0xAC($sp)
/* 2734 */ lw     $t0, 0xB0($sp)
/* 2738 */ lw     $t1, 0xB4($sp)
/* 273C */ lw     $t9, GOT_curveCardinal($gp)
/* 2740 */ lwc1   $f6, 0x70($s0)
/* 2744 */ lwc1   $f12, 0x4($t7)
/* 2748 */ lwc1   $f14, 0x4($t8)
/* 274C */ lw     $a2, 0x4($t0)
/* 2750 */ lw     $a3, 0x4($t1)
/* 2754 */ mov.s  $f26, $f0
/* 2758 */ jalr   $t9
/* 275C */ swc1   $f6, 0x10($sp)
/* 2760 */ lw     $gp, 0x5C($sp)
/* 2764 */ lw     $t2, 0xA8($sp)
/* 2768 */ lw     $t3, 0xAC($sp)
/* 276C */ lw     $t4, 0xB0($sp)
/* 2770 */ lw     $t5, 0xB4($sp)
/* 2774 */ lw     $t9, GOT_curveCardinal($gp)
/* 2778 */ lwc1   $f8, 0x70($s0)
/* 277C */ lwc1   $f12, 0x8($t2)
/* 2780 */ lwc1   $f14, 0x8($t3)
/* 2784 */ lw     $a2, 0x8($t4)
/* 2788 */ lw     $a3, 0x8($t5)
/* 278C */ mov.s  $f22, $f0
/* 2790 */ jalr   $t9
/* 2794 */ swc1   $f8, 0x10($sp)
/* 2798 */ swc1   $f0, 0x8C($sp)
/* 279C */ lwc1   $f10, 0xC($s5)
/* 27A0 */ lwc1   $f18, 0x14($s5)
/* 27A4 */ lw     $gp, 0x5C($sp)
/* 27A8 */ sub.s  $f16, $f26, $f10
/* 27AC */ sub.s  $f4, $f0, $f18
/* 27B0 */ swc1   $f16, 0x24($s5)
/* 27B4 */ swc1   $f4, 0x2C($s5)
/* 27B8 */ lwc1   $f6, 0x7C($sp)
/* 27BC */ lwc1   $f8, 0x84($sp)
/* 27C0 */ lw     $t9, GOT_arctan2Table($gp)
/* 27C4 */ sub.s  $f14, $f0, $f6
/* 27C8 */ sub.s  $f24, $f26, $f8
/* 27CC */ mov.s  $f20, $f14
/* 27D0 */ jalr   $t9
/* 27D4 */ mov.s  $f12, $f24
/* 27D8 */ lwc1   $f10, 0x10($s5)
/* 27DC */ mul.s  $f18, $f24, $f24
/* 27E0 */ lw     $gp, 0x5C($sp)
/* 27E4 */ sub.s  $f16, $f22, $f10
/* 27E8 */ mul.s  $f4, $f20, $f20
/* 27EC */ sh     $v0, 0x0($s5)
/* 27F0 */ swc1   $f16, 0x28($s5)
/* 27F4 */ lw     $t9, GOT_sqrtf($gp)
/* 27F8 */ jalr   $t9
/* 27FC */ add.s  $f12, $f18, $f4
/* 2800 */ lw     $gp, 0x5C($sp)
/* 2804 */ lwc1   $f6, 0x80($sp)
/* 2808 */ mov.s  $f14, $f0
/* 280C */ lw     $t9, GOT_arctan2Table($gp)
/* 2810 */ sub.s  $f12, $f22, $f6
/* 2814 */ jalr   $t9
/* 2818 */ nop
/* 281C */ lw     $gp, 0x5C($sp)
/* 2820 */ negu   $t6, $v0
/* 2824 */ sh     $t6, 0x2($s5)
/* 2828 */ sh     $zero, 0x4($s5)
/* 282C */ swc1   $f26, 0xC($s5)
/* 2830 */ swc1   $f22, 0x10($s5)
/* 2834 */ lwc1   $f8, 0x8C($sp)
/* 2838 */ or     $v0, $zero, $zero
/* 283C */ swc1   $f8, 0x14($s5)
.L2840:
/* 2840 */ lw     $ra, 0x64($sp)
/* 2844 */ ldc1   $f20, 0x18($sp)
/* 2848 */ ldc1   $f22, 0x20($sp)
/* 284C */ ldc1   $f24, 0x28($sp)
/* 2850 */ ldc1   $f26, 0x30($sp)
/* 2854 */ lw     $s0, 0x3C($sp)
/* 2858 */ lw     $s1, 0x40($sp)
/* 285C */ lw     $s2, 0x44($sp)
/* 2860 */ lw     $s3, 0x48($sp)
/* 2864 */ lw     $s4, 0x4C($sp)
/* 2868 */ lw     $s5, 0x50($sp)
/* 286C */ lw     $s6, 0x54($sp)
/* 2870 */ lw     $s7, 0x58($sp)
/* 2874 */ lw     $fp, 0x60($sp)
/* 2878 */ jr     $ra
/* 287C */ addiu  $sp, $sp, 0xC8

# move state 2: holds the player at its claws along the curve until the time is up, then state 3
glabel Swoop_moveStateCarryPlayer
/* 2880 */ lui    $gp, 0x0
/* 2884 */ ori    $gp, $gp, 0x0
/* 2888 */ nop
/* 288C */ addiu  $sp, $sp, -0x30
/* 2890 */ sw     $s2, 0x1C($sp)
/* 2894 */ sw     $s1, 0x18($sp)
/* 2898 */ or     $s1, $a0, $zero
/* 289C */ or     $s2, $a1, $zero
/* 28A0 */ sw     $ra, 0x24($sp)
/* 28A4 */ sw     $gp, 0x20($sp)
/* 28A8 */ sw     $s0, 0x14($sp)
/* 28AC */ sw     $a2, 0x38($sp)
/* 28B0 */ lw     $t6, 0xB8($s1)
/* 28B4 */ addiu  $t8, $zero, 0x1
/* 28B8 */ sw     $t6, 0x2C($sp)
/* 28BC */ lw     $s0, 0x3F4($t6)
/* 28C0 */ sb     $t8, 0x341($s2)
/* 28C4 */ lw     $t9, 0x8C($s0)
/* 28C8 */ srl    $t0, $t9, 31
/* 28CC */ beqz   $t0, .L2964
/* 28D0 */ nop
/* 28D4 */ lbu    $t1, 0x8C($s0)
/* 28D8 */ addiu  $t3, $zero, 0x3C
/* 28DC */ sb     $t3, 0x8B($s0)
/* 28E0 */ andi   $t2, $t1, 0xFF7F
/* 28E4 */ sb     $t2, 0x8C($s0)
/* 28E8 */ lw     $a0, 0x2C8($s2)
/* 28EC */ lw     $t4, 0x68($a0)
/* 28F0 */ lw     $t5, 0x0($t4)
/* 28F4 */ lw     $t9, 0x90($t5)
/* 28F8 */ jalr   $t9
/* 28FC */ nop
/* 2900 */ beqz   $v0, .L292C
/* 2904 */ lw     $gp, 0x20($sp)
/* 2908 */ lw     $a0, 0x2C8($s2)
/* 290C */ addiu  $a1, $zero, 0x1
/* 2910 */ lw     $t6, 0x68($a0)
/* 2914 */ lw     $t7, 0x0($t6)
/* 2918 */ lw     $t9, 0x88($t7)
/* 291C */ jalr   $t9
/* 2920 */ nop
/* 2924 */ b      .L2964
/* 2928 */ lw     $gp, 0x20($sp)
.L292C:
/* 292C */ lw     $t8, GOT_gDLL_objfsa($gp)
/* 2930 */ sw     $zero, 0x2C8($s2)
/* 2934 */ or     $a0, $s1, $zero
/* 2938 */ lw     $t8, 0x0($t8)
/* 293C */ or     $a1, $s2, $zero
/* 2940 */ or     $a2, $zero, $zero
/* 2944 */ lw     $t0, 0x0($t8)
/* 2948 */ lw     $t9, 0x14($t0)  # gDLL_objfsa[4]
/* 294C */ jalr   $t9
/* 2950 */ nop
/* 2954 */ lbu    $t2, 0x8C($s0)
/* 2958 */ lw     $gp, 0x20($sp)
/* 295C */ ori    $t3, $t2, 0x80
/* 2960 */ sb     $t3, 0x8C($s0)
.L2964:
/* 2964 */ lw     $t9, GOT_text($gp)
/* 2968 */ or     $a0, $s1, $zero
/* 296C */ lw     $a1, 0x2C($sp)
/* 2970 */ addiu  $t9, $t9, %lo(Swoop_flyAlongCurve)
/* 2974 */ or     $a2, $s0, $zero
/* 2978 */ jalr   $t9
/* 297C */ or     $a3, $zero, $zero
/* 2980 */ lw     $a0, 0x2C8($s2)
/* 2984 */ lw     $gp, 0x20($sp)
/* 2988 */ beql   $a0, $zero, .L29E8
/* 298C */ lw     $t7, 0x8C($s0)
/* 2990 */ mtc1   $zero, $f0
/* 2994 */ nop
/* 2998 */ lwc1   $f4, 0x18($s0)
/* 299C */ lw     $v1, 0xB8($a0)
/* 29A0 */ swc1   $f4, 0xC($a0)
/* 29A4 */ lwc1   $f6, 0x1C($s0)
/* 29A8 */ swc1   $f6, 0x10($a0)
/* 29AC */ lwc1   $f8, 0x20($s0)
/* 29B0 */ swc1   $f8, 0x14($a0)
/* 29B4 */ lh     $t4, 0x0($s1)
/* 29B8 */ sh     $t4, 0x0($a0)
/* 29BC */ lh     $t5, 0x2($s1)
/* 29C0 */ sh     $t5, 0x2($a0)
/* 29C4 */ lh     $t6, 0x4($s1)
/* 29C8 */ swc1   $f0, 0x24($a0)
/* 29CC */ swc1   $f0, 0x28($a0)
/* 29D0 */ swc1   $f0, 0x2C($a0)
/* 29D4 */ sh     $t6, 0x4($a0)
/* 29D8 */ swc1   $f0, 0x28C($v1)
/* 29DC */ swc1   $f0, 0x27C($v1)
/* 29E0 */ swc1   $f0, 0x278($v1)
/* 29E4 */ lw     $t7, 0x8C($s0)
.L29E8:
/* 29E8 */ sll    $t0, $t7, 1
/* 29EC */ bgez   $t0, .L2A20
/* 29F0 */ nop
/* 29F4 */ lw     $at, GOT_ro($gp)
/* 29F8 */ or     $a0, $s1, $zero
/* 29FC */ or     $a1, $zero, $zero
/* 2A00 */ lwc1   $f10, %lo(ro_44)($at)
/* 2A04 */ lui    $a2, 0x3F80
/* 2A08 */ or     $a3, $zero, $zero
/* 2A0C */ swc1   $f10, 0x0($s0)
/* 2A10 */ lw     $t9, GOT_objSetAnim($gp)
/* 2A14 */ jalr   $t9
/* 2A18 */ nop
/* 2A1C */ lw     $gp, 0x20($sp)
.L2A20:
/* 2A20 */ lw     $v0, GOT_D_8008C950($gp)
/* 2A24 */ lhu    $v1, 0x88($s0)
/* 2A28 */ lbu    $v0, 0x0($v0)
/* 2A2C */ slt    $at, $v0, $v1
/* 2A30 */ beqz   $at, .L2A40
/* 2A34 */ subu   $t9, $v1, $v0
/* 2A38 */ b      .L2A78
/* 2A3C */ sh     $t9, 0x88($s0)
.L2A40:
/* 2A40 */ lw     $t1, GOT_gDLL_objfsa($gp)
/* 2A44 */ or     $a0, $s1, $zero
/* 2A48 */ or     $a1, $s2, $zero
/* 2A4C */ lw     $t1, 0x0($t1)
/* 2A50 */ addiu  $a2, $zero, 0x3
/* 2A54 */ lw     $t2, 0x0($t1)
/* 2A58 */ lw     $t9, 0x14($t2)  # gDLL_objfsa[4]
/* 2A5C */ jalr   $t9
/* 2A60 */ nop
/* 2A64 */ lbu    $t4, 0x8C($s0)
/* 2A68 */ lw     $gp, 0x20($sp)
/* 2A6C */ sh     $zero, 0x88($s0)
/* 2A70 */ ori    $t5, $t4, 0x80
/* 2A74 */ sb     $t5, 0x8C($s0)
.L2A78:
/* 2A78 */ or     $v0, $zero, $zero
/* 2A7C */ lw     $ra, 0x24($sp)
/* 2A80 */ lw     $s0, 0x14($sp)
/* 2A84 */ lw     $s1, 0x18($sp)
/* 2A88 */ lw     $s2, 0x1C($sp)
/* 2A8C */ jr     $ra
/* 2A90 */ addiu  $sp, $sp, 0x30

# move state 3: frees the player (export 33 with 0), then state 0
glabel Swoop_moveStateLetGo
/* 2A94 */ lui    $gp, 0x0
/* 2A98 */ ori    $gp, $gp, 0x0
/* 2A9C */ nop
/* 2AA0 */ addiu  $sp, $sp, -0x28
/* 2AA4 */ sw     $ra, 0x1C($sp)
/* 2AA8 */ sw     $gp, 0x18($sp)
/* 2AAC */ sw     $s0, 0x14($sp)
/* 2AB0 */ sw     $a0, 0x28($sp)
/* 2AB4 */ sw     $a1, 0x2C($sp)
/* 2AB8 */ sw     $a2, 0x30($sp)
/* 2ABC */ lw     $t6, 0x28($sp)
/* 2AC0 */ lw     $t8, 0x2C($sp)
/* 2AC4 */ lw     $t7, 0xB8($t6)
/* 2AC8 */ sw     $t7, 0x24($sp)
/* 2ACC */ lw     $s0, 0x3F4($t7)
/* 2AD0 */ sb     $zero, 0x341($t8)
/* 2AD4 */ lw     $t9, 0x8C($s0)
/* 2AD8 */ srl    $t0, $t9, 31
/* 2ADC */ beqz   $t0, .L2B40
/* 2AE0 */ nop
/* 2AE4 */ lbu    $t1, 0x8C($s0)
/* 2AE8 */ lw     $at, GOT_ro($gp)
/* 2AEC */ or     $a1, $zero, $zero
/* 2AF0 */ andi   $t2, $t1, 0xFF7F
/* 2AF4 */ sb     $t2, 0x8C($s0)
/* 2AF8 */ lwc1   $f4, %lo(ro_48)($at)
/* 2AFC */ addiu  $a2, $zero, 0x0
/* 2B00 */ or     $a3, $zero, $zero
/* 2B04 */ swc1   $f4, 0x0($s0)
/* 2B08 */ lw     $t9, GOT_objSetAnim($gp)
/* 2B0C */ lw     $a0, 0x28($sp)
/* 2B10 */ jalr   $t9
/* 2B14 */ nop
/* 2B18 */ lw     $t3, 0x2C($sp)
/* 2B1C */ lw     $gp, 0x18($sp)
/* 2B20 */ or     $a1, $zero, $zero
/* 2B24 */ lw     $a0, 0x2C8($t3)
/* 2B28 */ lw     $t4, 0x68($a0)
/* 2B2C */ lw     $t5, 0x0($t4)
/* 2B30 */ lw     $t9, 0x88($t5)
/* 2B34 */ jalr   $t9
/* 2B38 */ nop
/* 2B3C */ lw     $gp, 0x18($sp)
.L2B40:
/* 2B40 */ lw     $t9, GOT_text($gp)
/* 2B44 */ lw     $a0, 0x28($sp)
/* 2B48 */ lw     $a1, 0x24($sp)
/* 2B4C */ addiu  $t9, $t9, %lo(Swoop_flyAlongCurve)
/* 2B50 */ or     $a2, $s0, $zero
/* 2B54 */ jalr   $t9
/* 2B58 */ or     $a3, $zero, $zero
/* 2B5C */ lw     $t6, 0x8C($s0)
/* 2B60 */ lw     $gp, 0x18($sp)
/* 2B64 */ sll    $t8, $t6, 1
/* 2B68 */ bgezl  $t8, .L2BB0
/* 2B6C */ or     $v0, $zero, $zero
/* 2B70 */ lw     $t0, GOT_gDLL_objfsa($gp)
/* 2B74 */ lw     $a0, 0x28($sp)
/* 2B78 */ lw     $a1, 0x2C($sp)
/* 2B7C */ lw     $t0, 0x0($t0)
/* 2B80 */ or     $a2, $zero, $zero
/* 2B84 */ lw     $t1, 0x0($t0)
/* 2B88 */ lw     $t9, 0x14($t1)  # gDLL_objfsa[4]
/* 2B8C */ jalr   $t9
/* 2B90 */ nop
/* 2B94 */ lbu    $t3, 0x8C($s0)
/* 2B98 */ lw     $gp, 0x18($sp)
/* 2B9C */ ori    $t4, $t3, 0x80
/* 2BA0 */ sb     $t4, 0x8C($s0)
/* 2BA4 */ lw     $t5, 0x2C($sp)
/* 2BA8 */ sw     $zero, 0x2C8($t5)
/* 2BAC */ or     $v0, $zero, $zero
.L2BB0:
/* 2BB0 */ lw     $ra, 0x1C($sp)
/* 2BB4 */ lw     $s0, 0x14($sp)
/* 2BB8 */ addiu  $sp, $sp, 0x28
/* 2BBC */ jr     $ra
/* 2BC0 */ nop

# move state 4: life 0; animation 3, then state 5
glabel Swoop_moveStateDie
/* 2BC4 */ lui    $gp, 0x0
/* 2BC8 */ ori    $gp, $gp, 0x0
/* 2BCC */ nop
/* 2BD0 */ addiu  $sp, $sp, -0x30
/* 2BD4 */ sw     $s1, 0x1C($sp)
/* 2BD8 */ or     $s1, $a0, $zero
/* 2BDC */ sw     $ra, 0x24($sp)
/* 2BE0 */ sw     $gp, 0x20($sp)
/* 2BE4 */ sw     $s0, 0x18($sp)
/* 2BE8 */ sw     $a1, 0x34($sp)
/* 2BEC */ sw     $a2, 0x38($sp)
/* 2BF0 */ lw     $t6, 0xB8($s1)
/* 2BF4 */ lw     $t8, 0x34($sp)
/* 2BF8 */ sw     $t6, 0x2C($sp)
/* 2BFC */ lw     $s0, 0x3F4($t6)
/* 2C00 */ sb     $zero, 0x341($t8)
/* 2C04 */ lw     $t9, 0x8C($s0)
/* 2C08 */ srl    $t0, $t9, 31
/* 2C0C */ beqz   $t0, .L2C60
/* 2C10 */ nop
/* 2C14 */ lbu    $t1, 0x8C($s0)
/* 2C18 */ lw     $at, GOT_ro($gp)
/* 2C1C */ or     $a0, $s1, $zero
/* 2C20 */ andi   $t2, $t1, 0xFF7F
/* 2C24 */ sb     $t2, 0x8C($s0)
/* 2C28 */ lwc1   $f4, %lo(ro_4C)($at)
/* 2C2C */ addiu  $a1, $zero, 0x3
/* 2C30 */ addiu  $a2, $zero, 0x0
/* 2C34 */ swc1   $f4, 0x0($s0)
/* 2C38 */ lw     $t9, GOT_objSetAnim($gp)
/* 2C3C */ or     $a3, $zero, $zero
/* 2C40 */ jalr   $t9
/* 2C44 */ nop
/* 2C48 */ lw     $gp, 0x20($sp)
/* 2C4C */ or     $a0, $s1, $zero
/* 2C50 */ lw     $t9, GOT_objHitsOn($gp)
/* 2C54 */ jalr   $t9
/* 2C58 */ nop
/* 2C5C */ lw     $gp, 0x20($sp)
.L2C60:
/* 2C60 */ lw     $t9, GOT_text($gp)
/* 2C64 */ or     $a0, $s1, $zero
/* 2C68 */ lw     $a1, 0x2C($sp)
/* 2C6C */ addiu  $t9, $t9, %lo(Swoop_drift)
/* 2C70 */ or     $a2, $s0, $zero
/* 2C74 */ jalr   $t9
/* 2C78 */ or     $a3, $zero, $zero
/* 2C7C */ lh     $t3, 0xA0($s1)
/* 2C80 */ addiu  $at, $zero, 0x3
/* 2C84 */ lw     $gp, 0x20($sp)
/* 2C88 */ bne    $t3, $at, .L2CE4
/* 2C8C */ lui    $at, 0x3F80
/* 2C90 */ mtc1   $at, $f6
/* 2C94 */ lwc1   $f8, 0x98($s1)
/* 2C98 */ c.eq.s $f6, $f8
/* 2C9C */ nop
/* 2CA0 */ bc1fl  .L2CE8
/* 2CA4 */ or     $v0, $zero, $zero
/* 2CA8 */ lw     $t4, GOT_gDLL_objfsa($gp)
/* 2CAC */ or     $a0, $s1, $zero
/* 2CB0 */ lw     $a1, 0x34($sp)
/* 2CB4 */ lw     $t4, 0x0($t4)
/* 2CB8 */ addiu  $a2, $zero, 0x5
/* 2CBC */ lw     $t5, 0x0($t4)
/* 2CC0 */ lw     $t9, 0x14($t5)  # gDLL_objfsa[4]
/* 2CC4 */ jalr   $t9
/* 2CC8 */ nop
/* 2CCC */ lbu    $t7, 0x8C($s0)
/* 2CD0 */ lw     $gp, 0x20($sp)
/* 2CD4 */ ori    $t8, $t7, 0x80
/* 2CD8 */ sb     $t8, 0x8C($s0)
/* 2CDC */ lw     $t0, 0x34($sp)
/* 2CE0 */ sw     $zero, 0x2C8($t0)
.L2CE4:
/* 2CE4 */ or     $v0, $zero, $zero
.L2CE8:
/* 2CE8 */ lw     $ra, 0x24($sp)
/* 2CEC */ lw     $s0, 0x18($sp)
/* 2CF0 */ lw     $s1, 0x1C($sp)
/* 2CF4 */ jr     $ra
/* 2CF8 */ addiu  $sp, $sp, 0x30

# move state 5: drops the item, particles, message to all, fades out
glabel Swoop_moveStateDead
/* 2CFC */ lui    $gp, 0x0
/* 2D00 */ ori    $gp, $gp, 0x0
/* 2D04 */ nop
/* 2D08 */ addiu  $sp, $sp, -0x30
/* 2D0C */ sw     $s0, 0x1C($sp)
/* 2D10 */ or     $s0, $a0, $zero
/* 2D14 */ sw     $ra, 0x2C($sp)
/* 2D18 */ sw     $gp, 0x28($sp)
/* 2D1C */ sw     $s2, 0x24($sp)
/* 2D20 */ sw     $s1, 0x20($sp)
/* 2D24 */ sw     $a1, 0x34($sp)
/* 2D28 */ sw     $a2, 0x38($sp)
/* 2D2C */ lw     $s1, 0xB8($s0)
/* 2D30 */ lw     $t7, 0x34($sp)
/* 2D34 */ addiu  $t6, $zero, 0x3
/* 2D38 */ lw     $s2, 0x3F4($s1)
/* 2D3C */ sb     $t6, 0x341($t7)
/* 2D40 */ lw     $t8, 0x8C($s2)
/* 2D44 */ srl    $t9, $t8, 31
/* 2D48 */ beqz   $t9, .L2DFC
/* 2D4C */ nop
/* 2D50 */ lbu    $t0, 0x8C($s2)
/* 2D54 */ lw     $t2, GOT_gDLL_baddiecontrol($gp)
/* 2D58 */ or     $a0, $s0, $zero
/* 2D5C */ andi   $t1, $t0, 0xFF7F
/* 2D60 */ sb     $t1, 0x8C($s2)
/* 2D64 */ lw     $t2, 0x0($t2)
/* 2D68 */ lh     $a1, 0x3E0($s1)
/* 2D6C */ addiu  $a2, $zero, -0x1
/* 2D70 */ lw     $t3, 0x0($t2)
/* 2D74 */ or     $a3, $zero, $zero
/* 2D78 */ lw     $t9, 0x4C($t3)  # gDLL_baddiecontrol[18]
/* 2D7C */ jalr   $t9
/* 2D80 */ nop
/* 2D84 */ lw     $gp, 0x28($sp)
/* 2D88 */ sw     $zero, 0x10($sp)
/* 2D8C */ or     $a0, $s0, $zero
/* 2D90 */ lw     $t4, GOT_gDLL_objfsa($gp)
/* 2D94 */ lw     $a1, 0x34($sp)
/* 2D98 */ addiu  $a2, $zero, 0x3C
/* 2D9C */ lw     $t4, 0x0($t4)
/* 2DA0 */ addiu  $a3, $zero, 0xA
/* 2DA4 */ lw     $t5, 0x0($t4)
/* 2DA8 */ lw     $t9, 0x58($t5)  # gDLL_objfsa[21]
/* 2DAC */ jalr   $t9
/* 2DB0 */ nop
/* 2DB4 */ lw     $gp, 0x28($sp)
/* 2DB8 */ sb     $zero, 0x3B4($s1)
/* 2DBC */ lw     $t6, 0x4C($s0)
/* 2DC0 */ bnez   $t6, .L2DDC
/* 2DC4 */ nop
/* 2DC8 */ lw     $t9, GOT_objFreeObject($gp)
/* 2DCC */ or     $a0, $s0, $zero
/* 2DD0 */ jalr   $t9
/* 2DD4 */ nop
/* 2DD8 */ lw     $gp, 0x28($sp)
.L2DDC:
/* 2DDC */ lw     $t9, GOT_objSendMessageToAll($gp)
/* 2DE0 */ or     $a0, $zero, $zero
/* 2DE4 */ addiu  $a1, $zero, 0x3
/* 2DE8 */ or     $a2, $s0, $zero
/* 2DEC */ lui    $a3, 0xE
/* 2DF0 */ jalr   $t9
/* 2DF4 */ sw     $s0, 0x10($sp)
/* 2DF8 */ lw     $gp, 0x28($sp)
.L2DFC:
/* 2DFC */ lw     $t9, GOT_text($gp)
/* 2E00 */ or     $a0, $s0, $zero
/* 2E04 */ or     $a1, $s1, $zero
/* 2E08 */ addiu  $t9, $t9, %lo(Swoop_drift)
/* 2E0C */ or     $a2, $s2, $zero
/* 2E10 */ jalr   $t9
/* 2E14 */ or     $a3, $zero, $zero
/* 2E18 */ lw     $gp, 0x28($sp)
/* 2E1C */ lbu    $v0, 0x36($s0)
/* 2E20 */ lw     $v1, GOT_D_8008C950($gp)
/* 2E24 */ lbu    $v1, 0x0($v1)
/* 2E28 */ sll    $t7, $v1, 2
/* 2E2C */ subu   $t7, $t7, $v1
/* 2E30 */ slt    $at, $v0, $t7
/* 2E34 */ bnez   $at, .L2E44
/* 2E38 */ subu   $t8, $v0, $t7
/* 2E3C */ b      .L2E48
/* 2E40 */ sb     $t8, 0x36($s0)
.L2E44:
/* 2E44 */ sb     $zero, 0x36($s0)
.L2E48:
/* 2E48 */ or     $v0, $zero, $zero
/* 2E4C */ lw     $ra, 0x2C($sp)
/* 2E50 */ lw     $s0, 0x1C($sp)
/* 2E54 */ lw     $s1, 0x20($sp)
/* 2E58 */ lw     $s2, 0x24($sp)
/* 2E5C */ jr     $ra
/* 2E60 */ addiu  $sp, $sp, 0x30

# same code as SandGrabber_emptyState
glabel Swoop_stateEmpty
/* 2E64 */ sw     $a0, 0x0($sp)
/* 2E68 */ sw     $a1, 0x4($sp)
/* 2E6C */ sw     $a2, 0x8($sp)
/* 2E70 */ or     $v0, $zero, $zero
/* 2E74 */ jr     $ra
/* 2E78 */ nop
/* 2E7C */ nop

dll_rodata
ro_0:
    .word 0xC426AAA0  # -666.666f
ro_4:
    .word 0x49742400  # 1e+06f
ro_8:
    .word 0x49742400  # 1e+06f
ro_C:
    .word 0x45BB8000  # 6000f
ro_10:
    .word 0x3FE66666  # 1.8f
ro_14:
    .word 0xBCA3D70A  # -0.02f
ro_18:
    .word 0xC426AAA0  # -666.666f
ro_1C:
    .word 0x3ABB3EE7  # 0.00142857f
ro_20:
    .word 0x3B3B3EE7  # 0.00285714f
ro_24:
    .word 0xBCA3D70A  # -0.02f
ro_28:
    .word 0x3F7AE148  # 0.98f
ro_2C:
    .word 0x3DCCCCCD  # 0.1f
ro_30:
    .word 0x3BE56042  # 0.007f
ro_34:
    .word 0x3C23D70A  # 0.01f
ro_38:
    .word 0x3BE56042  # 0.007f
ro_3C:
    .word 0x3BE56042  # 0.007f
ro_40:
    .word 0x3C23D70A  # 0.01f
ro_44:
    .word 0x3CA3D70A  # 0.02f
ro_48:
    .word 0x3BE56042  # 0.007f
ro_4C:
    .word 0x3B89A027  # 0.0042f

dll_data
data_0:
    .word 0xFFFFFFFF
    .word 0xFFFFFFFF
    .word 0xFFFFFFFF
    .word 0xFFFFFFFF
    .word 0xFFFFFFFF
    .word 0xFFFFFFFF
    .word 0xFFFF0000
data_1C:
    .word 0x00000002
data_20:
    .word 0x02060167
    .word 0x01650206
data_28:
    .word 0x40020100  # 2.03131f
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x40030102  # 2.04694f
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000

dll_bss
bss_0: .space 0x1C
bss_1C: .space 0x4
