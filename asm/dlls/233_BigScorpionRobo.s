# DLL 233 (id 0x8018): BigScorpionRobo (objects: BigScorpionRobo)
# text 0x1900, rodata 0x30, data 0x30, bss 0x20
.include "dll.inc"

dll_header 7, 1, 1
dll_ctor   BigScorpionRobo_ctor
dll_dtor   BigScorpionRobo_dtor
dll_export BigScorpionRobo_setup  # 0
dll_export BigScorpionRobo_control  # 1
dll_export BigScorpionRobo_update  # 2
dll_export BigScorpionRobo_print  # 3
dll_export BigScorpionRobo_free  # 4
dll_export BigScorpionRobo_getModelFlags  # 5
dll_export BigScorpionRobo_getStateSize  # 6
dll_header_end

dll_got
got_import gDLL_baddiecontrol, 0x10
got_import bzero, 0x14
got_import objSetAnim, 0x18
got_import objHitsOn, 0x1C
got_import gDLL_animseq, 0x20
got_import D_8008C958, 0x24
got_import objAdvanceAnim, 0x28
got_import D_8008C950, 0x2C
got_import sqrtf, 0x30
got_import objGetHit, 0x34
got_import mathRnd, 0x38
got_import gDLL_amsfx, 0x3C
got_import camEnableShakeOffset, 0x40
got_import camSetShake, 0x44
got_import gDLL_objfsa, 0x48
got_import objDrawModel, 0x4C
got_import dllLoad, 0x50
got_import D_80092A70, 0x54
got_import D_80092A74, 0x58
got_import playerTrailGet, 0x5C
got_import dllFree, 0x60
got_import objFreeObjectType, 0x64
got_import objFreeObject, 0x68
got_import objGetPlayer, 0x6C
got_import objSetAttack, 0x70
got_import hitAddExtraObject, 0x74
got_import arctan2f, 0x78
got_import angleDiff, 0x7C
got_import gDLL_partfx, 0x80
got_import bitTableSet, 0x84
got_import objSendMessageToAll, 0x88
dll_gp_relocs
    .word BigScorpionRobo_initStates
    .word BigScorpionRobo_ctor
    .word BigScorpionRobo_setup
    .word BigScorpionRobo_control
    .word BigScorpionRobo_print
    .word BigScorpionRobo_free
    .word BigScorpionRobo_spinUp
    .word BigScorpionRobo_spinDown
    .word BigScorpionRobo_moveStateWait
    .word BigScorpionRobo_moveStateOpen
    .word BigScorpionRobo_moveStateFight
    .word BigScorpionRobo_moveStateClose
    .word BigScorpionRobo_moveStateHurt
    .word BigScorpionRobo_moveStateDie
    .word BigScorpionRobo_moveStateDead
dll_data_relocs
dll_got_end

dll_text

# fills the tables of 7 move states and 1 logic state
glabel BigScorpionRobo_initStates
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
/* 0038 */ addiu  $t6, $t6, %lo(BigScorpionRobo_moveStateWait)
/* 003C */ addiu  $t7, $t7, %lo(BigScorpionRobo_moveStateOpen)
/* 0040 */ addiu  $t8, $t8, %lo(BigScorpionRobo_moveStateFight)
/* 0044 */ addiu  $t9, $t9, %lo(BigScorpionRobo_moveStateClose)
/* 0048 */ addiu  $t0, $t0, %lo(BigScorpionRobo_moveStateHurt)
/* 004C */ addiu  $t1, $t1, %lo(BigScorpionRobo_moveStateDie)
/* 0050 */ addiu  $t2, $t2, %lo(BigScorpionRobo_moveStateDead)
/* 0054 */ sw     $t6, 0x0($v0)
/* 0058 */ sw     $t7, 0x4($v0)
/* 005C */ sw     $t8, 0x8($v0)
/* 0060 */ sw     $t9, 0xC($v0)
/* 0064 */ sw     $t0, 0x10($v0)
/* 0068 */ sw     $t1, 0x14($v0)
/* 006C */ sw     $t2, 0x18($v0)
/* 0070 */ addiu  $t3, $t3, %lo(BigScorpionRobo_stateEmpty)
/* 0074 */ sw     $t3, %lo(bss_1C)($at)
/* 0078 */ jr     $ra
/* 007C */ nop

glabel BigScorpionRobo_ctor
/* 0080 */ lui    $gp, 0x0
/* 0084 */ ori    $gp, $gp, 0x0
/* 0088 */ nop
/* 008C */ addiu  $sp, $sp, -0x20
/* 0090 */ sw     $ra, 0x1C($sp)
/* 0094 */ sw     $gp, 0x18($sp)
/* 0098 */ sw     $a0, 0x20($sp)
/* 009C */ lw     $t9, GOT_text($gp)
/* 00A0 */ addiu  $t9, $t9, %lo(BigScorpionRobo_initStates)
/* 00A4 */ jalr   $t9
/* 00A8 */ nop
/* 00AC */ lw     $gp, 0x18($sp)
/* 00B0 */ lw     $ra, 0x1C($sp)
/* 00B4 */ addiu  $sp, $sp, 0x20
/* 00B8 */ jr     $ra
/* 00BC */ nop

glabel BigScorpionRobo_dtor
/* 00C0 */ sw     $a0, 0x0($sp)
/* 00C4 */ jr     $ra
/* 00C8 */ nop

# export 0
glabel BigScorpionRobo_setup
/* 00CC */ lui    $gp, 0x0
/* 00D0 */ ori    $gp, $gp, 0x0
/* 00D4 */ nop
/* 00D8 */ addiu  $sp, $sp, -0x38
/* 00DC */ sw     $s2, 0x2C($sp)
/* 00E0 */ or     $s2, $a0, $zero
/* 00E4 */ sw     $ra, 0x34($sp)
/* 00E8 */ sw     $gp, 0x30($sp)
/* 00EC */ sw     $s1, 0x28($sp)
/* 00F0 */ sw     $s0, 0x24($sp)
/* 00F4 */ lw     $s0, 0xB8($s2)
/* 00F8 */ beqz   $a2, .L104
/* 00FC */ addiu  $v0, $zero, 0x6
/* 0100 */ addiu  $v0, $zero, 0x7
.L104:
/* 0104 */ lbu    $t6, 0x2B($a1)
/* 0108 */ lui    $at, 0x41A0
/* 010C */ mtc1   $at, $f4
/* 0110 */ andi   $t7, $t6, 0x20
/* 0114 */ bnez   $t7, .L124
/* 0118 */ addiu  $t0, $zero, 0x1
/* 011C */ ori    $t8, $v0, 0x8
/* 0120 */ andi   $v0, $t8, 0xFF
.L124:
/* 0124 */ lw     $t1, GOT_gDLL_baddiecontrol($gp)
/* 0128 */ sw     $t0, 0x10($sp)
/* 012C */ sw     $zero, 0x14($sp)
/* 0130 */ lw     $t1, 0x0($t1)
/* 0134 */ sw     $v0, 0x18($sp)
/* 0138 */ swc1   $f4, 0x1C($sp)
/* 013C */ lw     $t2, 0x0($t1)
/* 0140 */ or     $a0, $s2, $zero
/* 0144 */ or     $a2, $s0, $zero
/* 0148 */ lw     $t9, 0x58($t2)  # gDLL_baddiecontrol[21]
/* 014C */ addiu  $a3, $zero, 0x7
/* 0150 */ jalr   $t9
/* 0154 */ nop
/* 0158 */ lw     $gp, 0x30($sp)
/* 015C */ sw     $zero, 0xBC($s2)
/* 0160 */ lw     $s1, 0x3F4($s0)
/* 0164 */ lw     $t9, GOT_bzero($gp)
/* 0168 */ addiu  $a1, $zero, 0x10
/* 016C */ or     $a0, $s1, $zero
/* 0170 */ jalr   $t9
/* 0174 */ nop
/* 0178 */ lw     $gp, 0x30($sp)
/* 017C */ lbu    $t4, 0xF($s1)
/* 0180 */ addiu  $t6, $zero, 0x10E1
/* 0184 */ sh     $zero, 0x8($s1)
/* 0188 */ ori    $t5, $t4, 0x80
/* 018C */ sb     $t5, 0xF($s1)
/* 0190 */ sh     $t6, 0xA($s1)
/* 0194 */ lw     $t9, GOT_objSetAnim($gp)
/* 0198 */ or     $a0, $s2, $zero
/* 019C */ addiu  $a1, $zero, 0x2
/* 01A0 */ lui    $a2, 0x3F80
/* 01A4 */ jalr   $t9
/* 01A8 */ or     $a3, $zero, $zero
/* 01AC */ lw     $gp, 0x30($sp)
/* 01B0 */ lw     $t7, 0x0($s0)
/* 01B4 */ lui    $at, 0x100
/* 01B8 */ addiu  $t0, $zero, 0x32
/* 01BC */ or     $t8, $t7, $at
/* 01C0 */ sh     $zero, 0x26C($s0)
/* 01C4 */ sh     $zero, 0x268($s0)
/* 01C8 */ sw     $t8, 0x0($s0)
/* 01CC */ sb     $t0, 0x348($s0)
/* 01D0 */ sh     $zero, 0x3B6($s0)
/* 01D4 */ sb     $zero, 0x3B4($s0)
/* 01D8 */ lw     $t9, GOT_objHitsOn($gp)
/* 01DC */ or     $a0, $s2, $zero
/* 01E0 */ jalr   $t9
/* 01E4 */ nop
/* 01E8 */ lw     $gp, 0x30($sp)
/* 01EC */ lw     $ra, 0x34($sp)
/* 01F0 */ lw     $s0, 0x24($sp)
/* 01F4 */ lw     $s1, 0x28($sp)
/* 01F8 */ lw     $s2, 0x2C($sp)
/* 01FC */ jr     $ra
/* 0200 */ addiu  $sp, $sp, 0x38

# export 1
glabel BigScorpionRobo_control
/* 0204 */ lui    $gp, 0x0
/* 0208 */ ori    $gp, $gp, 0x0
/* 020C */ nop
/* 0210 */ addiu  $sp, $sp, -0x70
/* 0214 */ sw     $s0, 0x24($sp)
/* 0218 */ or     $s0, $a0, $zero
/* 021C */ sw     $ra, 0x34($sp)
/* 0220 */ sw     $gp, 0x30($sp)
/* 0224 */ sw     $s2, 0x2C($sp)
/* 0228 */ sw     $s1, 0x28($sp)
/* 022C */ lw     $t7, GOT_data($gp)
/* 0230 */ addiu  $t6, $sp, 0x68
/* 0234 */ addiu  $t7, $t7, %lo(data_24)
/* 0238 */ lw     $at, 0x0($t7)
/* 023C */ lw     $t0, 0x4($t7)
/* 0240 */ sw     $at, 0x0($t6)
/* 0244 */ sw     $t0, 0x4($t6)
/* 0248 */ lw     $s1, 0xB8($s0)
/* 024C */ lw     $v0, 0x4C($s0)
/* 0250 */ lw     $s2, 0x3F4($s1)
/* 0254 */ sw     $zero, 0x48($sp)
/* 0258 */ lw     $t1, 0xDC($s0)
/* 025C */ bnel   $t1, $zero, .L79C
/* 0260 */ lw     $ra, 0x34($sp)
/* 0264 */ lw     $t2, 0xE0($s0)
/* 0268 */ bnez   $t2, .L2BC
/* 026C */ nop
/* 0270 */ lwc1   $f4, 0x8($v0)
/* 0274 */ lw     $t3, GOT_gDLL_animseq($gp)
/* 0278 */ or     $a1, $s0, $zero
/* 027C */ swc1   $f4, 0xC($s0)
/* 0280 */ lwc1   $f6, 0xC($v0)
/* 0284 */ addiu  $a2, $zero, -0x1
/* 0288 */ swc1   $f6, 0x10($s0)
/* 028C */ lwc1   $f8, 0x10($v0)
/* 0290 */ swc1   $f8, 0x14($s0)
/* 0294 */ lw     $t3, 0x0($t3)
/* 0298 */ lb     $a0, 0x2E($v0)
/* 029C */ lw     $t4, 0x0($t3)
/* 02A0 */ lw     $t9, 0x48($t4)  # gDLL_animseq[17]
/* 02A4 */ jalr   $t9
/* 02A8 */ nop
/* 02AC */ lw     $gp, 0x30($sp)
/* 02B0 */ addiu  $t5, $zero, 0x1
/* 02B4 */ b      .L798
/* 02B8 */ sw     $t5, 0xE0($s0)
.L2BC:
/* 02BC */ lw     $t8, GOT_gDLL_baddiecontrol($gp)
/* 02C0 */ or     $a0, $s0, $zero
/* 02C4 */ or     $a1, $s1, $zero
/* 02C8 */ lw     $t8, 0x0($t8)
/* 02CC */ or     $a2, $zero, $zero
/* 02D0 */ lw     $t6, 0x0($t8)
/* 02D4 */ lw     $t9, 0x30($t6)  # gDLL_baddiecontrol[11]
/* 02D8 */ jalr   $t9
/* 02DC */ nop
/* 02E0 */ beqz   $v0, .L798
/* 02E4 */ lw     $gp, 0x30($sp)
/* 02E8 */ lh     $t7, 0x8($s2)
/* 02EC */ lh     $t0, 0xA($s2)
/* 02F0 */ lw     $at, GOT_ro($gp)
/* 02F4 */ lwc1   $f10, 0x0($s2)
/* 02F8 */ addu   $t1, $t7, $t0
/* 02FC */ sh     $t1, 0x8($s2)
/* 0300 */ lwc1   $f16, %lo(ro_0)($at)
/* 0304 */ lw     $t9, GOT_objAdvanceAnim($gp)
/* 0308 */ lw     $a2, GOT_D_8008C958($gp)
/* 030C */ mul.s  $f18, $f10, $f16
/* 0310 */ or     $a0, $s0, $zero
/* 0314 */ or     $a3, $zero, $zero
/* 0318 */ lw     $a2, 0x0($a2)
/* 031C */ mfc1   $a1, $f18
/* 0320 */ jalr   $t9
/* 0324 */ nop
/* 0328 */ lw     $gp, 0x30($sp)
/* 032C */ lbu    $t5, 0xF($s2)
/* 0330 */ sll    $t3, $v0, 5
/* 0334 */ lw     $v1, GOT_D_8008C950($gp)
/* 0338 */ andi   $t4, $t3, 0x20
/* 033C */ andi   $t8, $t5, 0xFFDF
/* 0340 */ or     $t6, $t4, $t8
/* 0344 */ sb     $t6, 0xF($s2)
/* 0348 */ lhu    $a0, 0xC($s2)
/* 034C */ lbu    $v1, 0x0($v1)
/* 0350 */ slt    $at, $v1, $a0
/* 0354 */ beqz   $at, .L364
/* 0358 */ subu   $t9, $a0, $v1
/* 035C */ b      .L368
/* 0360 */ sh     $t9, 0xC($s2)
.L364:
/* 0364 */ sh     $zero, 0xC($s2)
.L368:
/* 0368 */ lw     $v0, 0x2C8($s1)
/* 036C */ beql   $v0, $zero, .L3E0
/* 0370 */ lbu    $t1, 0x3B0($s1)
/* 0374 */ lwc1   $f4, 0x18($v0)
/* 0378 */ lwc1   $f6, 0x18($s0)
/* 037C */ lw     $t9, GOT_sqrtf($gp)
/* 0380 */ sub.s  $f8, $f4, $f6
/* 0384 */ swc1   $f8, 0x4C($sp)
/* 0388 */ lw     $t7, 0x2C8($s1)
/* 038C */ lwc1   $f16, 0x1C($s0)
/* 0390 */ lwc1   $f10, 0x1C($t7)
/* 0394 */ sub.s  $f18, $f10, $f16
/* 0398 */ lwc1   $f10, 0x4C($sp)
/* 039C */ swc1   $f18, 0x50($sp)
/* 03A0 */ lw     $t0, 0x2C8($s1)
/* 03A4 */ lwc1   $f6, 0x20($s0)
/* 03A8 */ mul.s  $f16, $f10, $f10
/* 03AC */ lwc1   $f4, 0x20($t0)
/* 03B0 */ lwc1   $f18, 0x50($sp)
/* 03B4 */ sub.s  $f8, $f4, $f6
/* 03B8 */ mul.s  $f4, $f18, $f18
/* 03BC */ swc1   $f8, 0x54($sp)
/* 03C0 */ lwc1   $f8, 0x54($sp)
/* 03C4 */ mul.s  $f10, $f8, $f8
/* 03C8 */ add.s  $f6, $f16, $f4
/* 03CC */ jalr   $t9
/* 03D0 */ add.s  $f12, $f10, $f6
/* 03D4 */ lw     $gp, 0x30($sp)
/* 03D8 */ swc1   $f0, 0x2B8($s1)
/* 03DC */ lbu    $t1, 0x3B0($s1)
.L3E0:
/* 03E0 */ addiu  $t3, $zero, -0x1
/* 03E4 */ andi   $t2, $t1, 0x20
/* 03E8 */ bnez   $t2, .L430
/* 03EC */ nop
/* 03F0 */ sw     $t3, 0x10($sp)
/* 03F4 */ lh     $t5, 0x3A6($s1)
/* 03F8 */ lw     $t8, GOT_gDLL_baddiecontrol($gp)
/* 03FC */ or     $a0, $s0, $zero
/* 0400 */ sw     $t5, 0x14($sp)
/* 0404 */ lh     $t4, 0x3A4($s1)
/* 0408 */ lw     $t8, 0x0($t8)
/* 040C */ or     $a1, $s1, $zero
/* 0410 */ sw     $t4, 0x18($sp)
/* 0414 */ lw     $t6, 0x0($t8)
/* 0418 */ addiu  $a2, $s1, 0x3B2
/* 041C */ addiu  $a3, $zero, -0x1
/* 0420 */ lw     $t9, 0x3C($t6)  # gDLL_baddiecontrol[14]
/* 0424 */ jalr   $t9
/* 0428 */ nop
/* 042C */ lw     $gp, 0x30($sp)
.L430:
/* 0430 */ lw     $t7, GOT_gDLL_baddiecontrol($gp)
/* 0434 */ lh     $a3, 0x39E($s1)
/* 0438 */ sw     $zero, 0x1C($sp)
/* 043C */ lw     $t7, 0x0($t7)
/* 0440 */ sw     $zero, 0x18($sp)
/* 0444 */ sw     $zero, 0x14($sp)
/* 0448 */ sw     $zero, 0x10($sp)
/* 044C */ lw     $t0, 0x0($t7)
/* 0450 */ or     $a0, $s0, $zero
/* 0454 */ or     $a1, $s1, $zero
/* 0458 */ lw     $t9, 0x54($t0)  # gDLL_baddiecontrol[20]
/* 045C */ addiu  $a2, $s1, 0x34C
/* 0460 */ jalr   $t9
/* 0464 */ nop
/* 0468 */ lh     $v1, 0x26C($s1)
/* 046C */ addiu  $at, $zero, 0x6
/* 0470 */ lw     $gp, 0x30($sp)
/* 0474 */ beq    $v1, $at, .L70C
/* 0478 */ addiu  $at, $zero, 0x5
/* 047C */ beq    $v1, $at, .L70C
/* 0480 */ or     $a0, $s0, $zero
/* 0484 */ lw     $t9, GOT_objGetHit($gp)
/* 0488 */ addiu  $a1, $sp, 0x48
/* 048C */ addiu  $a2, $sp, 0x44
/* 0490 */ jalr   $t9
/* 0494 */ or     $a3, $zero, $zero
/* 0498 */ beqz   $v0, .L664
/* 049C */ lw     $gp, 0x30($sp)
/* 04A0 */ lw     $t1, 0x48($sp)
/* 04A4 */ beql   $t1, $zero, .L668
/* 04A8 */ lbu    $t8, 0xE($s2)
/* 04AC */ lh     $t2, 0x46($t1)
/* 04B0 */ addiu  $at, $zero, 0x14B
/* 04B4 */ lw     $t3, 0x44($sp)
/* 04B8 */ bne    $t2, $at, .L664
/* 04BC */ addiu  $at, $zero, 0x1
/* 04C0 */ bne    $t3, $at, .L62C
/* 04C4 */ nop
/* 04C8 */ lbu    $t5, 0xE($s2)
/* 04CC */ or     $a0, $zero, $zero
/* 04D0 */ addiu  $a1, $zero, 0x3
/* 04D4 */ addiu  $t4, $t5, 0x1
/* 04D8 */ sb     $t4, 0xE($s2)
/* 04DC */ lw     $t9, GOT_mathRnd($gp)
/* 04E0 */ jalr   $t9
/* 04E4 */ nop
/* 04E8 */ lw     $gp, 0x30($sp)
/* 04EC */ sll    $t8, $v0, 1
/* 04F0 */ lw     $a0, 0x48($sp)
/* 04F4 */ lw     $t6, GOT_data($gp)
/* 04F8 */ lw     $t0, GOT_gDLL_amsfx($gp)
/* 04FC */ addiu  $a2, $zero, 0x7F
/* 0500 */ addiu  $t6, $t6, %lo(data_1C)
/* 0504 */ addu   $t7, $t8, $t6
/* 0508 */ lhu    $a1, 0x0($t7)
/* 050C */ lw     $t0, 0x0($t0)
/* 0510 */ sw     $zero, 0x18($sp)
/* 0514 */ sw     $zero, 0x14($sp)
/* 0518 */ sw     $zero, 0x10($sp)
/* 051C */ lw     $t9, 0x0($t0)
/* 0520 */ or     $a3, $zero, $zero
/* 0524 */ lw     $t9, 0xC($t9)  # gDLL_amsfx[2]
/* 0528 */ jalr   $t9
/* 052C */ nop
/* 0530 */ lw     $gp, 0x30($sp)
/* 0534 */ or     $a0, $zero, $zero
/* 0538 */ addiu  $a1, $zero, 0x3
/* 053C */ lw     $t9, GOT_mathRnd($gp)
/* 0540 */ jalr   $t9
/* 0544 */ nop
/* 0548 */ lw     $gp, 0x30($sp)
/* 054C */ sll    $t1, $v0, 1
/* 0550 */ lw     $a0, 0x48($sp)
/* 0554 */ lw     $t2, GOT_data($gp)
/* 0558 */ lw     $t5, GOT_gDLL_amsfx($gp)
/* 055C */ addiu  $a2, $zero, 0x7F
/* 0560 */ addiu  $t2, $t2, %lo(data_1C)
/* 0564 */ addu   $t3, $t1, $t2
/* 0568 */ lhu    $a1, 0x0($t3)
/* 056C */ lw     $t5, 0x0($t5)
/* 0570 */ sw     $zero, 0x18($sp)
/* 0574 */ sw     $zero, 0x14($sp)
/* 0578 */ sw     $zero, 0x10($sp)
/* 057C */ lw     $t4, 0x0($t5)
/* 0580 */ or     $a3, $zero, $zero
/* 0584 */ lw     $t9, 0xC($t4)  # gDLL_amsfx[2]
/* 0588 */ jalr   $t9
/* 058C */ nop
/* 0590 */ lw     $gp, 0x30($sp)
/* 0594 */ sw     $zero, 0x10($sp)
/* 0598 */ sw     $zero, 0x14($sp)
/* 059C */ lw     $t8, GOT_gDLL_amsfx($gp)
/* 05A0 */ sw     $zero, 0x18($sp)
/* 05A4 */ or     $a0, $s0, $zero
/* 05A8 */ lw     $t8, 0x0($t8)
/* 05AC */ addiu  $a1, $zero, 0x6E7
/* 05B0 */ addiu  $a2, $zero, 0x7F
/* 05B4 */ lw     $t6, 0x0($t8)
/* 05B8 */ or     $a3, $zero, $zero
/* 05BC */ lw     $t9, 0xC($t6)  # gDLL_amsfx[2]
/* 05C0 */ jalr   $t9
/* 05C4 */ nop
/* 05C8 */ lw     $gp, 0x30($sp)
/* 05CC */ lw     $t9, GOT_camEnableShakeOffset($gp)
/* 05D0 */ jalr   $t9
/* 05D4 */ nop
/* 05D8 */ lw     $gp, 0x30($sp)
/* 05DC */ lui    $at, 0x3F80
/* 05E0 */ mtc1   $at, $f12
/* 05E4 */ lw     $t9, GOT_camSetShake($gp)
/* 05E8 */ jalr   $t9
/* 05EC */ nop
/* 05F0 */ lw     $gp, 0x30($sp)
/* 05F4 */ or     $a0, $s0, $zero
/* 05F8 */ or     $a1, $s1, $zero
/* 05FC */ lw     $t7, GOT_gDLL_objfsa($gp)
/* 0600 */ addiu  $a2, $zero, 0x4
/* 0604 */ lw     $t7, 0x0($t7)
/* 0608 */ lw     $t0, 0x0($t7)
/* 060C */ lw     $t9, 0x14($t0)  # gDLL_objfsa[4]
/* 0610 */ jalr   $t9
/* 0614 */ nop
/* 0618 */ lbu    $t2, 0xF($s2)
/* 061C */ lw     $gp, 0x30($sp)
/* 0620 */ ori    $t3, $t2, 0x80
/* 0624 */ b      .L664
/* 0628 */ sb     $t3, 0xF($s2)
.L62C:
/* 062C */ lw     $t5, GOT_gDLL_amsfx($gp)
/* 0630 */ sw     $zero, 0x10($sp)
/* 0634 */ sw     $zero, 0x14($sp)
/* 0638 */ lw     $t5, 0x0($t5)
/* 063C */ sw     $zero, 0x18($sp)
/* 0640 */ or     $a0, $s0, $zero
/* 0644 */ lw     $t4, 0x0($t5)
/* 0648 */ addiu  $a1, $zero, 0x6E7
/* 064C */ addiu  $a2, $zero, 0x7F
/* 0650 */ lw     $t9, 0xC($t4)  # gDLL_amsfx[2]
/* 0654 */ or     $a3, $zero, $zero
/* 0658 */ jalr   $t9
/* 065C */ nop
/* 0660 */ lw     $gp, 0x30($sp)
.L664:
/* 0664 */ lbu    $t8, 0xE($s2)
.L668:
/* 0668 */ slti   $at, $t8, 0x6
/* 066C */ bnez   $at, .L70C
/* 0670 */ nop
/* 0674 */ lw     $t6, GOT_gDLL_amsfx($gp)
/* 0678 */ sw     $zero, 0x10($sp)
/* 067C */ sw     $zero, 0x14($sp)
/* 0680 */ lw     $t6, 0x0($t6)
/* 0684 */ sw     $zero, 0x18($sp)
/* 0688 */ or     $a0, $s0, $zero
/* 068C */ lw     $t7, 0x0($t6)
/* 0690 */ addiu  $a1, $zero, 0x6F8
/* 0694 */ addiu  $a2, $zero, 0x7F
/* 0698 */ lw     $t9, 0xC($t7)  # gDLL_amsfx[2]
/* 069C */ or     $a3, $zero, $zero
/* 06A0 */ jalr   $t9
/* 06A4 */ nop
/* 06A8 */ lw     $gp, 0x30($sp)
/* 06AC */ lw     $t9, GOT_camEnableShakeOffset($gp)
/* 06B0 */ jalr   $t9
/* 06B4 */ nop
/* 06B8 */ lw     $gp, 0x30($sp)
/* 06BC */ lui    $at, 0x40C0
/* 06C0 */ mtc1   $at, $f12
/* 06C4 */ lw     $t9, GOT_camSetShake($gp)
/* 06C8 */ jalr   $t9
/* 06CC */ nop
/* 06D0 */ lw     $gp, 0x30($sp)
/* 06D4 */ or     $a0, $s0, $zero
/* 06D8 */ or     $a1, $s1, $zero
/* 06DC */ lw     $t0, GOT_gDLL_objfsa($gp)
/* 06E0 */ addiu  $a2, $zero, 0x5
/* 06E4 */ lw     $t0, 0x0($t0)
/* 06E8 */ lw     $t1, 0x0($t0)
/* 06EC */ lw     $t9, 0x14($t1)  # gDLL_objfsa[4]
/* 06F0 */ jalr   $t9
/* 06F4 */ nop
/* 06F8 */ lbu    $t3, 0xF($s2)
/* 06FC */ lw     $gp, 0x30($sp)
/* 0700 */ ori    $t5, $t3, 0x80
/* 0704 */ sb     $t5, 0xF($s2)
/* 0708 */ sw     $zero, 0x2C8($s1)
.L70C:
/* 070C */ lw     $t4, GOT_gDLL_baddiecontrol($gp)
/* 0710 */ or     $a0, $s0, $zero
/* 0714 */ or     $a1, $s1, $zero
/* 0718 */ lw     $t4, 0x0($t4)
/* 071C */ addiu  $a2, $zero, 0x0
/* 0720 */ addiu  $a3, $zero, -0x1
/* 0724 */ lw     $t8, 0x0($t4)
/* 0728 */ lw     $t9, 0x2C($t8)  # gDLL_baddiecontrol[10]
/* 072C */ jalr   $t9
/* 0730 */ nop
/* 0734 */ lw     $gp, 0x30($sp)
/* 0738 */ lw     $t6, 0xC0($s0)
/* 073C */ or     $a0, $s0, $zero
/* 0740 */ lw     $t1, GOT_gDLL_objfsa($gp)
/* 0744 */ lw     $t7, GOT_bss($gp)
/* 0748 */ lw     $t0, GOT_bss($gp)
/* 074C */ sw     $t6, 0x3AC($s1)
/* 0750 */ sw     $zero, 0xC0($s0)
/* 0754 */ lw     $t1, 0x0($t1)
/* 0758 */ lw     $at, GOT_D_8008C958($gp)
/* 075C */ addiu  $t7, $t7, %lo(bss_0)
/* 0760 */ addiu  $t0, $t0, %lo(bss_1C)
/* 0764 */ sw     $t0, 0x14($sp)
/* 0768 */ sw     $t7, 0x10($sp)
/* 076C */ lw     $t2, 0x0($t1)
/* 0770 */ lwc1   $f0, 0x0($at)
/* 0774 */ or     $a1, $s1, $zero
/* 0778 */ lw     $t9, 0x8($t2)  # gDLL_objfsa[1]
/* 077C */ mfc1   $a2, $f0
/* 0780 */ mfc1   $a3, $f0
/* 0784 */ jalr   $t9
/* 0788 */ nop
/* 078C */ lw     $t3, 0x3AC($s1)
/* 0790 */ lw     $gp, 0x30($sp)
/* 0794 */ sw     $t3, 0xC0($s0)
.L798:
/* 0798 */ lw     $ra, 0x34($sp)
.L79C:
/* 079C */ lw     $s0, 0x24($sp)
/* 07A0 */ lw     $s1, 0x28($sp)
/* 07A4 */ lw     $s2, 0x2C($sp)
/* 07A8 */ jr     $ra
/* 07AC */ addiu  $sp, $sp, 0x70

# export 2
glabel BigScorpionRobo_update
/* 07B0 */ sw     $a0, 0x0($sp)
/* 07B4 */ jr     $ra
/* 07B8 */ nop

# export 3
glabel BigScorpionRobo_print
/* 07BC */ lui    $gp, 0x0
/* 07C0 */ ori    $gp, $gp, 0x0
/* 07C4 */ nop
/* 07C8 */ addiu  $sp, $sp, -0x80
/* 07CC */ sw     $s0, 0x24($sp)
/* 07D0 */ or     $s0, $a0, $zero
/* 07D4 */ sw     $ra, 0x2C($sp)
/* 07D8 */ sw     $gp, 0x28($sp)
/* 07DC */ lw     $v0, 0xB8($s0)
/* 07E0 */ lb     $t7, 0x97($sp)
/* 07E4 */ lw     $t6, 0x3F4($v0)
/* 07E8 */ beqz   $t7, .L9D0
/* 07EC */ sw     $t6, 0x74($sp)
/* 07F0 */ lw     $t8, 0xDC($s0)
/* 07F4 */ bnel   $t8, $zero, .L9D4
/* 07F8 */ lw     $ra, 0x2C($sp)
/* 07FC */ lw     $t9, 0x90($sp)
/* 0800 */ lui    $at, 0x3F80
/* 0804 */ mtc1   $at, $f4
/* 0808 */ sw     $t9, 0x10($sp)
/* 080C */ lw     $t9, GOT_objDrawModel($gp)
/* 0810 */ or     $a0, $s0, $zero
/* 0814 */ sw     $v0, 0x7C($sp)
/* 0818 */ jalr   $t9
/* 081C */ swc1   $f4, 0x14($sp)
/* 0820 */ lw     $a3, 0x74($sp)
/* 0824 */ lw     $gp, 0x28($sp)
/* 0828 */ lw     $t4, 0x7C($sp)
/* 082C */ lw     $t1, 0xC($a3)
/* 0830 */ sll    $t3, $t1, 25
/* 0834 */ bgezl  $t3, .L9C8
/* 0838 */ lbu    $t7, 0xF($a3)
/* 083C */ lw     $t5, 0x2C8($t4)
/* 0840 */ beql   $t5, $zero, .L9C8
/* 0844 */ lbu    $t7, 0xF($a3)
/* 0848 */ lb     $v1, 0xAD($s0)
/* 084C */ lw     $t6, 0x7C($s0)
/* 0850 */ lw     $t9, 0x50($s0)
/* 0854 */ sll    $t7, $v1, 2
/* 0858 */ addu   $t8, $t6, $t7
/* 085C */ lw     $v0, 0x0($t8)
/* 0860 */ lw     $t1, 0x2C($t9)
/* 0864 */ addiu  $a0, $zero, 0x2007
/* 0868 */ lhu    $t3, 0x34($v0)
/* 086C */ addu   $t2, $t1, $v1
/* 0870 */ lb     $t8, 0x12($t2)
/* 0874 */ andi   $t4, $t3, 0x1
/* 0878 */ sll    $t5, $t4, 2
/* 087C */ addu   $t6, $v0, $t5
/* 0880 */ lw     $t7, 0xC($t6)
/* 0884 */ sll    $t9, $t8, 6
/* 0888 */ addiu  $a1, $zero, 0x1
/* 088C */ addu   $t0, $t7, $t9
/* 0890 */ lw     $t9, GOT_dllLoad($gp)
/* 0894 */ sw     $t0, 0x68($sp)
/* 0898 */ jalr   $t9
/* 089C */ nop
/* 08A0 */ lw     $gp, 0x28($sp)
/* 08A4 */ sw     $v0, 0x64($sp)
/* 08A8 */ sw     $zero, 0x10($sp)
/* 08AC */ lw     $t1, GOT_gDLL_amsfx($gp)
/* 08B0 */ sw     $zero, 0x14($sp)
/* 08B4 */ sw     $zero, 0x18($sp)
/* 08B8 */ lw     $t1, 0x0($t1)
/* 08BC */ or     $a0, $s0, $zero
/* 08C0 */ addiu  $a1, $zero, 0x115
/* 08C4 */ lw     $t2, 0x0($t1)
/* 08C8 */ addiu  $a2, $zero, 0x7F
/* 08CC */ or     $a3, $zero, $zero
/* 08D0 */ lw     $t9, 0xC($t2)  # gDLL_amsfx[2]
/* 08D4 */ jalr   $t9
/* 08D8 */ nop
/* 08DC */ lw     $gp, 0x28($sp)
/* 08E0 */ lw     $t0, 0x68($sp)
/* 08E4 */ lw     $s0, 0x64($sp)
/* 08E8 */ lw     $at, GOT_D_80092A70($gp)
/* 08EC */ lwc1   $f6, 0x30($t0)
/* 08F0 */ lw     $t9, GOT_playerTrailGet($gp)
/* 08F4 */ lwc1   $f8, 0x0($at)
/* 08F8 */ lw     $at, GOT_D_80092A74($gp)
/* 08FC */ addiu  $a1, $sp, 0x40
/* 0900 */ add.s  $f10, $f6, $f8
/* 0904 */ lwc1   $f4, 0x0($at)
/* 0908 */ lui    $at, 0x3F80
/* 090C */ mtc1   $at, $f8
/* 0910 */ swc1   $f10, 0x58($sp)
/* 0914 */ lwc1   $f16, 0x34($t0)
/* 0918 */ lui    $at, 0x3F00
/* 091C */ mtc1   $at, $f12
/* 0920 */ swc1   $f16, 0x5C($sp)
/* 0924 */ lwc1   $f18, 0x38($t0)
/* 0928 */ sh     $zero, 0x4C($sp)
/* 092C */ sh     $zero, 0x50($sp)
/* 0930 */ add.s  $f6, $f18, $f4
/* 0934 */ sh     $zero, 0x4E($sp)
/* 0938 */ addiu  $a2, $sp, 0x44
/* 093C */ addiu  $a3, $sp, 0x48
/* 0940 */ swc1   $f6, 0x60($sp)
/* 0944 */ jalr   $t9
/* 0948 */ swc1   $f8, 0x54($sp)
/* 094C */ lui    $at, 0x3F80
/* 0950 */ mtc1   $at, $f10
/* 0954 */ lw     $t3, 0x7C($sp)
/* 0958 */ sh     $zero, 0x34($sp)
/* 095C */ sh     $zero, 0x38($sp)
/* 0960 */ sh     $zero, 0x36($sp)
/* 0964 */ swc1   $f10, 0x3C($sp)
/* 0968 */ lw     $a0, 0x2C8($t3)
/* 096C */ addiu  $t4, $zero, -0x1
/* 0970 */ addiu  $t5, $zero, 0x7
/* 0974 */ addiu  $t6, $sp, 0x34
/* 0978 */ sw     $t6, 0x18($sp)
/* 097C */ sw     $t5, 0x14($sp)
/* 0980 */ sw     $t4, 0x10($sp)
/* 0984 */ lw     $t8, 0x0($s0)
/* 0988 */ lw     $gp, 0x28($sp)
/* 098C */ or     $a1, $zero, $zero
/* 0990 */ lw     $t9, 0x4($t8)
/* 0994 */ addiu  $a2, $sp, 0x4C
/* 0998 */ addiu  $a3, $zero, 0x1
/* 099C */ jalr   $t9
/* 09A0 */ nop
/* 09A4 */ beqz   $s0, .L9C0
/* 09A8 */ lw     $gp, 0x28($sp)
/* 09AC */ lw     $t9, GOT_dllFree($gp)
/* 09B0 */ or     $a0, $s0, $zero
/* 09B4 */ jalr   $t9
/* 09B8 */ nop
/* 09BC */ lw     $gp, 0x28($sp)
.L9C0:
/* 09C0 */ lw     $a3, 0x74($sp)
/* 09C4 */ lbu    $t7, 0xF($a3)
.L9C8:
/* 09C8 */ andi   $t1, $t7, 0xFFBF
/* 09CC */ sb     $t1, 0xF($a3)
.L9D0:
/* 09D0 */ lw     $ra, 0x2C($sp)
.L9D4:
/* 09D4 */ lw     $s0, 0x24($sp)
/* 09D8 */ addiu  $sp, $sp, 0x80
/* 09DC */ jr     $ra
/* 09E0 */ nop

# export 4
glabel BigScorpionRobo_free
/* 09E4 */ lui    $gp, 0x0
/* 09E8 */ ori    $gp, $gp, 0x0
/* 09EC */ nop
/* 09F0 */ addiu  $sp, $sp, -0x28
/* 09F4 */ sw     $ra, 0x1C($sp)
/* 09F8 */ sw     $gp, 0x18($sp)
/* 09FC */ sw     $a1, 0x2C($sp)
/* 0A00 */ or     $a3, $a0, $zero
/* 0A04 */ lw     $t9, GOT_objFreeObjectType($gp)
/* 0A08 */ lw     $t6, 0xB8($a3)
/* 0A0C */ sw     $a3, 0x28($sp)
/* 0A10 */ or     $a0, $a3, $zero
/* 0A14 */ addiu  $a1, $zero, 0x4
/* 0A18 */ jalr   $t9
/* 0A1C */ sw     $t6, 0x24($sp)
/* 0A20 */ lw     $a3, 0x28($sp)
/* 0A24 */ lw     $gp, 0x18($sp)
/* 0A28 */ lw     $a0, 0xC8($a3)
/* 0A2C */ beqz   $a0, .LA50
/* 0A30 */ nop
/* 0A34 */ lw     $t9, GOT_objFreeObject($gp)
/* 0A38 */ sw     $a3, 0x28($sp)
/* 0A3C */ jalr   $t9
/* 0A40 */ nop
/* 0A44 */ lw     $a3, 0x28($sp)
/* 0A48 */ lw     $gp, 0x18($sp)
/* 0A4C */ sw     $zero, 0xC8($a3)
.LA50:
/* 0A50 */ lw     $t7, GOT_gDLL_baddiecontrol($gp)
/* 0A54 */ or     $a0, $a3, $zero
/* 0A58 */ lw     $a1, 0x24($sp)
/* 0A5C */ lw     $t7, 0x0($t7)
/* 0A60 */ addiu  $a2, $zero, 0x20
/* 0A64 */ lw     $t8, 0x0($t7)
/* 0A68 */ lw     $t9, 0x40($t8)  # gDLL_baddiecontrol[15]
/* 0A6C */ jalr   $t9
/* 0A70 */ nop
/* 0A74 */ lw     $gp, 0x18($sp)
/* 0A78 */ lw     $ra, 0x1C($sp)
/* 0A7C */ addiu  $sp, $sp, 0x28
/* 0A80 */ jr     $ra
/* 0A84 */ nop

# export 5
glabel BigScorpionRobo_getModelFlags
/* 0A88 */ sw     $a0, 0x0($sp)
/* 0A8C */ addiu  $v0, $zero, 0x9
/* 0A90 */ jr     $ra
/* 0A94 */ nop

# export 6
glabel BigScorpionRobo_getStateSize
/* 0A98 */ sw     $a0, 0x0($sp)
/* 0A9C */ sw     $a1, 0x4($sp)
/* 0AA0 */ addiu  $v0, $zero, 0x40C
/* 0AA4 */ jr     $ra
/* 0AA8 */ nop

# 1 if two objects are not further apart than arg2
glabel BigScorpionRobo_isInRange
/* 0AAC */ mtc1   $a2, $f14
/* 0AB0 */ nop
/* 0AB4 */ beqz   $a0, .LAC4
/* 0AB8 */ nop
/* 0ABC */ bnel   $a1, $zero, .LAD0
/* 0AC0 */ lwc1   $f4, 0xC($a0)
.LAC4:
/* 0AC4 */ jr     $ra
/* 0AC8 */ or     $v0, $zero, $zero
/* 0ACC */ lwc1   $f4, 0xC($a0)
.LAD0:
/* 0AD0 */ lwc1   $f6, 0xC($a1)
/* 0AD4 */ lwc1   $f8, 0x10($a0)
/* 0AD8 */ lwc1   $f10, 0x10($a1)
/* 0ADC */ sub.s  $f0, $f4, $f6
/* 0AE0 */ lwc1   $f16, 0x14($a0)
/* 0AE4 */ lwc1   $f18, 0x14($a1)
/* 0AE8 */ sub.s  $f2, $f8, $f10
/* 0AEC */ mul.s  $f4, $f0, $f0
/* 0AF0 */ or     $v0, $zero, $zero
/* 0AF4 */ sub.s  $f12, $f16, $f18
/* 0AF8 */ mul.s  $f6, $f2, $f2
/* 0AFC */ add.s  $f8, $f4, $f6
/* 0B00 */ mul.s  $f10, $f12, $f12
/* 0B04 */ add.s  $f16, $f8, $f10
/* 0B08 */ mul.s  $f18, $f14, $f14
/* 0B0C */ c.le.s $f16, $f18
/* 0B10 */ nop
/* 0B14 */ bc1f   .LB20
/* 0B18 */ nop
/* 0B1C */ addiu  $v0, $zero, 0x1
.LB20:
/* 0B20 */ jr     $ra
/* 0B24 */ nop

# raises the spin speed (added to an angle every frame) up to 0x10E1
glabel BigScorpionRobo_spinUp
/* 0B28 */ lui    $gp, 0x0
/* 0B2C */ ori    $gp, $gp, 0x0
/* 0B30 */ nop
/* 0B34 */ lh     $v0, 0xA($a0)
/* 0B38 */ slti   $at, $v0, 0x10E1
/* 0B3C */ beqz   $at, .LB80
/* 0B40 */ nop
/* 0B44 */ lw     $t6, GOT_D_8008C950($gp)
/* 0B48 */ addiu  $t0, $zero, 0x10E1
/* 0B4C */ lbu    $t6, 0x0($t6)
/* 0B50 */ sll    $t7, $t6, 3
/* 0B54 */ addu   $t7, $t7, $t6
/* 0B58 */ sll    $t7, $t7, 2
/* 0B5C */ subu   $t7, $t7, $t6
/* 0B60 */ sll    $t7, $t7, 1
/* 0B64 */ addu   $t8, $v0, $t7
/* 0B68 */ sh     $t8, 0xA($a0)
/* 0B6C */ lh     $t9, 0xA($a0)
/* 0B70 */ slti   $at, $t9, 0x10E2
/* 0B74 */ bnez   $at, .LB80
/* 0B78 */ nop
/* 0B7C */ sh     $t0, 0xA($a0)
.LB80:
/* 0B80 */ jr     $ra
/* 0B84 */ nop

# lowers the spin speed by 40 a frame down to 0
glabel BigScorpionRobo_spinDown
/* 0B88 */ lui    $gp, 0x0
/* 0B8C */ ori    $gp, $gp, 0x0
/* 0B90 */ nop
/* 0B94 */ lw     $v1, GOT_D_8008C950($gp)
/* 0B98 */ lh     $v0, 0xA($a0)
/* 0B9C */ lbu    $v1, 0x0($v1)
/* 0BA0 */ sll    $t6, $v1, 2
/* 0BA4 */ addu   $t6, $t6, $v1
/* 0BA8 */ sll    $t6, $t6, 3
/* 0BAC */ slt    $at, $v0, $t6
/* 0BB0 */ bnez   $at, .LBC0
/* 0BB4 */ subu   $t7, $v0, $t6
/* 0BB8 */ jr     $ra
/* 0BBC */ sh     $t7, 0xA($a0)
.LBC0:
/* 0BC0 */ sh     $zero, 0xA($a0)
/* 0BC4 */ jr     $ra
/* 0BC8 */ nop

# move state 0: closed; player in range becomes its target, then state 1
glabel BigScorpionRobo_moveStateWait
/* 0BCC */ lui    $gp, 0x0
/* 0BD0 */ ori    $gp, $gp, 0x0
/* 0BD4 */ nop
/* 0BD8 */ addiu  $sp, $sp, -0x30
/* 0BDC */ sw     $ra, 0x1C($sp)
/* 0BE0 */ sw     $gp, 0x18($sp)
/* 0BE4 */ sw     $a0, 0x30($sp)
/* 0BE8 */ sw     $a1, 0x34($sp)
/* 0BEC */ sw     $a2, 0x38($sp)
/* 0BF0 */ lw     $t6, 0x30($sp)
/* 0BF4 */ lw     $t9, GOT_objGetPlayer($gp)
/* 0BF8 */ lw     $v1, 0xB8($t6)
/* 0BFC */ lw     $t7, 0x3F4($v1)
/* 0C00 */ sw     $v1, 0x2C($sp)
/* 0C04 */ jalr   $t9
/* 0C08 */ sw     $t7, 0x28($sp)
/* 0C0C */ lw     $t8, 0x34($sp)
/* 0C10 */ lw     $v1, 0x2C($sp)
/* 0C14 */ lw     $gp, 0x18($sp)
/* 0C18 */ sw     $v0, 0x24($sp)
/* 0C1C */ sb     $zero, 0x341($t8)
/* 0C20 */ lhu    $t9, 0x3E2($v1)
/* 0C24 */ lw     $a0, 0x30($sp)
/* 0C28 */ or     $a1, $v0, $zero
/* 0C2C */ mtc1   $t9, $f4
/* 0C30 */ lui    $at, 0x4F80
/* 0C34 */ bgez   $t9, .LC48
/* 0C38 */ cvt.s.w $f4, $f4
/* 0C3C */ mtc1   $at, $f6
/* 0C40 */ nop
/* 0C44 */ add.s  $f4, $f4, $f6
.LC48:
/* 0C48 */ lw     $t9, GOT_text($gp)
/* 0C4C */ mfc1   $a2, $f4
/* 0C50 */ addiu  $t9, $t9, %lo(BigScorpionRobo_isInRange)
/* 0C54 */ jalr   $t9
/* 0C58 */ nop
/* 0C5C */ beqz   $v0, .LCA8
/* 0C60 */ lw     $gp, 0x18($sp)
/* 0C64 */ lw     $t0, GOT_gDLL_objfsa($gp)
/* 0C68 */ lw     $a0, 0x30($sp)
/* 0C6C */ lw     $a1, 0x34($sp)
/* 0C70 */ lw     $t0, 0x0($t0)
/* 0C74 */ addiu  $a2, $zero, 0x1
/* 0C78 */ lw     $t1, 0x0($t0)
/* 0C7C */ lw     $t9, 0x14($t1)  # gDLL_objfsa[4]
/* 0C80 */ jalr   $t9
/* 0C84 */ nop
/* 0C88 */ lw     $v1, 0x28($sp)
/* 0C8C */ lw     $gp, 0x18($sp)
/* 0C90 */ lbu    $t3, 0xF($v1)
/* 0C94 */ ori    $t4, $t3, 0x80
/* 0C98 */ sb     $t4, 0xF($v1)
/* 0C9C */ lw     $t6, 0x34($sp)
/* 0CA0 */ lw     $t5, 0x24($sp)
/* 0CA4 */ sw     $t5, 0x2C8($t6)
.LCA8:
/* 0CA8 */ lw     $v1, 0x28($sp)
/* 0CAC */ or     $v0, $zero, $zero
/* 0CB0 */ sh     $zero, 0xA($v1)
/* 0CB4 */ lw     $ra, 0x1C($sp)
/* 0CB8 */ jr     $ra
/* 0CBC */ addiu  $sp, $sp, 0x30

# move state 1: animation 0 with sound 0x6E4, then state 2
glabel BigScorpionRobo_moveStateOpen
/* 0CC0 */ lui    $gp, 0x0
/* 0CC4 */ ori    $gp, $gp, 0x0
/* 0CC8 */ nop
/* 0CCC */ addiu  $sp, $sp, -0x38
/* 0CD0 */ sw     $s0, 0x28($sp)
/* 0CD4 */ or     $s0, $a0, $zero
/* 0CD8 */ sw     $ra, 0x34($sp)
/* 0CDC */ sw     $gp, 0x30($sp)
/* 0CE0 */ sw     $s1, 0x2C($sp)
/* 0CE4 */ sw     $a1, 0x3C($sp)
/* 0CE8 */ sw     $a2, 0x40($sp)
/* 0CEC */ lw     $v0, 0xB8($s0)
/* 0CF0 */ lw     $t7, 0x3C($sp)
/* 0CF4 */ addiu  $t6, $zero, 0x1
/* 0CF8 */ lw     $s1, 0x3F4($v0)
/* 0CFC */ sb     $t6, 0x341($t7)
/* 0D00 */ or     $a0, $s0, $zero
/* 0D04 */ lbu    $v1, 0xF($s1)
/* 0D08 */ srl    $t8, $v1, 7
/* 0D0C */ beqz   $t8, .LD74
/* 0D10 */ andi   $t9, $v1, 0xFF7F
/* 0D14 */ sb     $t9, 0xF($s1)
/* 0D18 */ lw     $t9, GOT_objSetAnim($gp)
/* 0D1C */ or     $a1, $zero, $zero
/* 0D20 */ addiu  $a2, $zero, 0x0
/* 0D24 */ jalr   $t9
/* 0D28 */ or     $a3, $zero, $zero
/* 0D2C */ lw     $gp, 0x30($sp)
/* 0D30 */ or     $a0, $s0, $zero
/* 0D34 */ addiu  $a1, $zero, 0x6E4
/* 0D38 */ lw     $at, GOT_ro($gp)
/* 0D3C */ lw     $t0, GOT_gDLL_amsfx($gp)
/* 0D40 */ addiu  $a2, $zero, 0x7F
/* 0D44 */ lwc1   $f4, %lo(ro_4)($at)
/* 0D48 */ or     $a3, $zero, $zero
/* 0D4C */ swc1   $f4, 0x0($s1)
/* 0D50 */ lw     $t0, 0x0($t0)
/* 0D54 */ sw     $zero, 0x18($sp)
/* 0D58 */ sw     $zero, 0x14($sp)
/* 0D5C */ sw     $zero, 0x10($sp)
/* 0D60 */ lw     $t1, 0x0($t0)
/* 0D64 */ lw     $t9, 0xC($t1)  # gDLL_amsfx[2]
/* 0D68 */ jalr   $t9
/* 0D6C */ nop
/* 0D70 */ lw     $gp, 0x30($sp)
.LD74:
/* 0D74 */ lw     $t9, GOT_objSetAttack($gp)
/* 0D78 */ or     $a0, $s0, $zero
/* 0D7C */ addiu  $a1, $zero, 0xA
/* 0D80 */ addiu  $a2, $zero, 0x1
/* 0D84 */ jalr   $t9
/* 0D88 */ addiu  $a3, $zero, -0x1
/* 0D8C */ lw     $t3, 0x54($s0)
/* 0D90 */ lw     $gp, 0x30($sp)
/* 0D94 */ addiu  $t2, $zero, 0xA
/* 0D98 */ sb     $t2, 0x5D($t3)
/* 0D9C */ lw     $t5, 0x54($s0)
/* 0DA0 */ addiu  $t4, $zero, 0x1
/* 0DA4 */ or     $a0, $s0, $zero
/* 0DA8 */ sb     $t4, 0x5E($t5)
/* 0DAC */ lw     $t9, GOT_hitAddExtraObject($gp)
/* 0DB0 */ jalr   $t9
/* 0DB4 */ nop
/* 0DB8 */ lh     $t6, 0xA0($s0)
/* 0DBC */ lw     $gp, 0x30($sp)
/* 0DC0 */ lui    $at, 0x3F80
/* 0DC4 */ bnez   $t6, .LE18
/* 0DC8 */ nop
/* 0DCC */ mtc1   $at, $f6
/* 0DD0 */ lwc1   $f8, 0x98($s0)
/* 0DD4 */ c.eq.s $f6, $f8
/* 0DD8 */ nop
/* 0DDC */ bc1f   .LE18
/* 0DE0 */ nop
/* 0DE4 */ lw     $t7, GOT_gDLL_objfsa($gp)
/* 0DE8 */ or     $a0, $s0, $zero
/* 0DEC */ lw     $a1, 0x3C($sp)
/* 0DF0 */ lw     $t7, 0x0($t7)
/* 0DF4 */ addiu  $a2, $zero, 0x2
/* 0DF8 */ lw     $t8, 0x0($t7)
/* 0DFC */ lw     $t9, 0x14($t8)  # gDLL_objfsa[4]
/* 0E00 */ jalr   $t9
/* 0E04 */ nop
/* 0E08 */ lbu    $t1, 0xF($s1)
/* 0E0C */ lw     $gp, 0x30($sp)
/* 0E10 */ ori    $t2, $t1, 0x80
/* 0E14 */ sb     $t2, 0xF($s1)
.LE18:
/* 0E18 */ lw     $t9, GOT_text($gp)
/* 0E1C */ or     $a0, $s1, $zero
/* 0E20 */ addiu  $t9, $t9, %lo(BigScorpionRobo_spinDown)
/* 0E24 */ jalr   $t9
/* 0E28 */ nop
/* 0E2C */ lw     $gp, 0x30($sp)
/* 0E30 */ or     $v0, $zero, $zero
/* 0E34 */ lw     $ra, 0x34($sp)
/* 0E38 */ lw     $s0, 0x28($sp)
/* 0E3C */ lw     $s1, 0x2C($sp)
/* 0E40 */ jr     $ra
/* 0E44 */ addiu  $sp, $sp, 0x38

# move state 2: turns to the target (animations 6, 7) and shoots at random times; out of range: 3
glabel BigScorpionRobo_moveStateFight
/* 0E48 */ lui    $gp, 0x0
/* 0E4C */ ori    $gp, $gp, 0x0
/* 0E50 */ nop
/* 0E54 */ addiu  $sp, $sp, -0x40
/* 0E58 */ sw     $s0, 0x28($sp)
/* 0E5C */ or     $s0, $a0, $zero
/* 0E60 */ sw     $ra, 0x34($sp)
/* 0E64 */ sw     $gp, 0x30($sp)
/* 0E68 */ sw     $s1, 0x2C($sp)
/* 0E6C */ sw     $a1, 0x44($sp)
/* 0E70 */ sw     $a2, 0x48($sp)
/* 0E74 */ lw     $v1, 0xB8($s0)
/* 0E78 */ lw     $t7, 0x44($sp)
/* 0E7C */ addiu  $t6, $zero, 0x1
/* 0E80 */ lw     $s1, 0x3F4($v1)
/* 0E84 */ sb     $t6, 0x341($t7)
/* 0E88 */ or     $a0, $s0, $zero
/* 0E8C */ lbu    $v0, 0xF($s1)
/* 0E90 */ addiu  $a1, $zero, 0xA
/* 0E94 */ srl    $t8, $v0, 7
/* 0E98 */ beqz   $t8, .LEA4
/* 0E9C */ andi   $t9, $v0, 0xFF7F
/* 0EA0 */ sb     $t9, 0xF($s1)
.LEA4:
/* 0EA4 */ lw     $t9, GOT_objSetAttack($gp)
/* 0EA8 */ addiu  $a2, $zero, 0x1
/* 0EAC */ addiu  $a3, $zero, -0x1
/* 0EB0 */ jalr   $t9
/* 0EB4 */ sw     $v1, 0x3C($sp)
/* 0EB8 */ lw     $t1, 0x54($s0)
/* 0EBC */ lw     $gp, 0x30($sp)
/* 0EC0 */ addiu  $t0, $zero, 0xA
/* 0EC4 */ sb     $t0, 0x5D($t1)
/* 0EC8 */ lw     $t3, 0x54($s0)
/* 0ECC */ addiu  $t2, $zero, 0x1
/* 0ED0 */ or     $a0, $s0, $zero
/* 0ED4 */ sb     $t2, 0x5E($t3)
/* 0ED8 */ lw     $t9, GOT_hitAddExtraObject($gp)
/* 0EDC */ jalr   $t9
/* 0EE0 */ nop
/* 0EE4 */ lw     $t4, 0xC($s1)
/* 0EE8 */ lw     $gp, 0x30($sp)
/* 0EEC */ or     $a0, $s0, $zero
/* 0EF0 */ sll    $t6, $t4, 26
/* 0EF4 */ bgezl  $t6, .LF20
/* 0EF8 */ lh     $v0, 0xA0($s0)
/* 0EFC */ lw     $t9, GOT_objSetAnim($gp)
/* 0F00 */ or     $a1, $zero, $zero
/* 0F04 */ lui    $a2, 0x3F80
/* 0F08 */ jalr   $t9
/* 0F0C */ or     $a3, $zero, $zero
/* 0F10 */ mtc1   $zero, $f4
/* 0F14 */ lw     $gp, 0x30($sp)
/* 0F18 */ swc1   $f4, 0x0($s1)
/* 0F1C */ lh     $v0, 0xA0($s0)
.LF20:
/* 0F20 */ addiu  $at, $zero, 0x7
/* 0F24 */ beq    $v0, $at, .LF34
/* 0F28 */ addiu  $at, $zero, 0x6
/* 0F2C */ bne    $v0, $at, .LF78
/* 0F30 */ nop
.LF34:
/* 0F34 */ lh     $t7, 0x6($s1)
/* 0F38 */ lw     $at, GOT_ro($gp)
/* 0F3C */ lh     $t8, 0x4($s1)
/* 0F40 */ mtc1   $t7, $f8
/* 0F44 */ lwc1   $f6, %lo(ro_8)($at)
/* 0F48 */ lwc1   $f18, 0x98($s0)
/* 0F4C */ cvt.s.w $f10, $f8
/* 0F50 */ mtc1   $t8, $f8
/* 0F54 */ lh     $v0, 0xA0($s0)
/* 0F58 */ mul.s  $f16, $f6, $f10
/* 0F5C */ cvt.s.w $f6, $f8
/* 0F60 */ mul.s  $f4, $f16, $f18
/* 0F64 */ add.s  $f10, $f6, $f4
/* 0F68 */ trunc.w.s $f16, $f10
/* 0F6C */ mfc1   $t0, $f16
/* 0F70 */ nop
/* 0F74 */ sh     $t0, 0x0($s0)
.LF78:
/* 0F78 */ bnez   $v0, .L1108
/* 0F7C */ lui    $at, 0x3F80
/* 0F80 */ mtc1   $at, $f18
/* 0F84 */ lwc1   $f8, 0x98($s0)
/* 0F88 */ lw     $t1, 0x44($sp)
/* 0F8C */ c.eq.s $f18, $f8
/* 0F90 */ nop
/* 0F94 */ bc1fl  .L110C
/* 0F98 */ lw     $t6, 0x3C($sp)
/* 0F9C */ lw     $v0, 0x2C8($t1)
/* 0FA0 */ beql   $v0, $zero, .L110C
/* 0FA4 */ lw     $t6, 0x3C($sp)
/* 0FA8 */ lw     $t9, GOT_arctan2f($gp)
/* 0FAC */ lwc1   $f6, 0xC($s0)
/* 0FB0 */ lwc1   $f4, 0xC($v0)
/* 0FB4 */ lwc1   $f10, 0x14($s0)
/* 0FB8 */ lwc1   $f16, 0x14($v0)
/* 0FBC */ sub.s  $f12, $f6, $f4
/* 0FC0 */ jalr   $t9
/* 0FC4 */ sub.s  $f14, $f10, $f16
/* 0FC8 */ lw     $gp, 0x30($sp)
/* 0FCC */ lh     $t3, 0x0($s0)
/* 0FD0 */ lh     $t4, 0x8($s1)
/* 0FD4 */ lw     $t9, GOT_angleDiff($gp)
/* 0FD8 */ sll    $a0, $v0, 16
/* 0FDC */ sra    $t2, $a0, 16
/* 0FE0 */ or     $a0, $t2, $zero
/* 0FE4 */ jalr   $t9
/* 0FE8 */ addu   $a1, $t3, $t4
/* 0FEC */ sll    $v1, $v0, 16
/* 0FF0 */ sra    $t5, $v1, 16
/* 0FF4 */ slti   $at, $t5, 0x2001
/* 0FF8 */ lw     $gp, 0x30($sp)
/* 0FFC */ bnez   $at, .L1014
/* 1000 */ or     $v1, $t5, $zero
/* 1004 */ addiu  $t6, $zero, -0x1
/* 1008 */ addiu  $a1, $zero, 0x6
/* 100C */ b      .L1030
/* 1010 */ sh     $t6, 0x6($s1)
.L1014:
/* 1014 */ slti   $at, $v1, -0x2000
/* 1018 */ beqz   $at, .L1030
/* 101C */ addiu  $a1, $zero, -0x1
/* 1020 */ addiu  $t7, $zero, 0x1
/* 1024 */ addiu  $a1, $zero, 0x7
/* 1028 */ b      .L1030
/* 102C */ sh     $t7, 0x6($s1)
.L1030:
/* 1030 */ addiu  $at, $zero, -0x1
/* 1034 */ beql   $a1, $at, .L10AC
/* 1038 */ lhu    $t1, 0xC($s1)
/* 103C */ lw     $at, GOT_ro($gp)
/* 1040 */ or     $a0, $s0, $zero
/* 1044 */ addiu  $a2, $zero, 0x0
/* 1048 */ lwc1   $f18, %lo(ro_C)($at)
/* 104C */ or     $a3, $zero, $zero
/* 1050 */ swc1   $f18, 0x0($s1)
/* 1054 */ lh     $t8, 0x0($s0)
/* 1058 */ sh     $t8, 0x4($s1)
/* 105C */ lw     $t9, GOT_objSetAnim($gp)
/* 1060 */ jalr   $t9
/* 1064 */ nop
/* 1068 */ lw     $gp, 0x30($sp)
/* 106C */ sw     $zero, 0x10($sp)
/* 1070 */ sw     $zero, 0x14($sp)
/* 1074 */ lw     $t9, GOT_gDLL_amsfx($gp)
/* 1078 */ sw     $zero, 0x18($sp)
/* 107C */ or     $a0, $s0, $zero
/* 1080 */ lw     $t9, 0x0($t9)
/* 1084 */ addiu  $a1, $zero, 0x6E5
/* 1088 */ addiu  $a2, $zero, 0x7F
/* 108C */ lw     $t0, 0x0($t9)
/* 1090 */ or     $a3, $zero, $zero
/* 1094 */ lw     $t9, 0xC($t0)  # gDLL_amsfx[2]
/* 1098 */ jalr   $t9
/* 109C */ nop
/* 10A0 */ b      .L1108
/* 10A4 */ lw     $gp, 0x30($sp)
/* 10A8 */ lhu    $t1, 0xC($s1)
.L10AC:
/* 10AC */ bnel   $t1, $zero, .L110C
/* 10B0 */ lw     $t6, 0x3C($sp)
/* 10B4 */ lw     $t9, GOT_mathRnd($gp)
/* 10B8 */ addiu  $a0, $zero, 0x96
/* 10BC */ addiu  $a1, $zero, 0x138
/* 10C0 */ jalr   $t9
/* 10C4 */ nop
/* 10C8 */ lw     $gp, 0x30($sp)
/* 10CC */ lbu    $t3, 0xF($s1)
/* 10D0 */ sh     $v0, 0xC($s1)
/* 10D4 */ lw     $at, GOT_ro($gp)
/* 10D8 */ ori    $t4, $t3, 0x40
/* 10DC */ sb     $t4, 0xF($s1)
/* 10E0 */ lwc1   $f8, %lo(ro_10)($at)
/* 10E4 */ or     $a0, $s0, $zero
/* 10E8 */ addiu  $a1, $zero, 0x3
/* 10EC */ swc1   $f8, 0x0($s1)
/* 10F0 */ lw     $t9, GOT_objSetAnim($gp)
/* 10F4 */ addiu  $a2, $zero, 0x0
/* 10F8 */ or     $a3, $zero, $zero
/* 10FC */ jalr   $t9
/* 1100 */ nop
/* 1104 */ lw     $gp, 0x30($sp)
.L1108:
/* 1108 */ lw     $t6, 0x3C($sp)
.L110C:
/* 110C */ lw     $t5, 0x44($sp)
/* 1110 */ or     $a0, $s0, $zero
/* 1114 */ lhu    $t7, 0x3E2($t6)
/* 1118 */ lui    $at, 0x4F80
/* 111C */ lw     $a1, 0x2C8($t5)
/* 1120 */ mtc1   $t7, $f6
/* 1124 */ bgez   $t7, .L1138
/* 1128 */ cvt.s.w $f4, $f6
/* 112C */ mtc1   $at, $f10
/* 1130 */ nop
/* 1134 */ add.s  $f4, $f4, $f10
.L1138:
/* 1138 */ lw     $at, GOT_ro($gp)
/* 113C */ lw     $t9, GOT_text($gp)
/* 1140 */ lwc1   $f16, %lo(ro_14)($at)
/* 1144 */ addiu  $t9, $t9, %lo(BigScorpionRobo_isInRange)
/* 1148 */ mul.s  $f18, $f4, $f16
/* 114C */ mfc1   $a2, $f18
/* 1150 */ jalr   $t9
/* 1154 */ nop
/* 1158 */ bnez   $v0, .L119C
/* 115C */ lw     $gp, 0x30($sp)
/* 1160 */ lw     $t8, GOT_gDLL_objfsa($gp)
/* 1164 */ or     $a0, $s0, $zero
/* 1168 */ lw     $a1, 0x44($sp)
/* 116C */ lw     $t8, 0x0($t8)
/* 1170 */ addiu  $a2, $zero, 0x3
/* 1174 */ lw     $t0, 0x0($t8)
/* 1178 */ lw     $t9, 0x14($t0)  # gDLL_objfsa[4]
/* 117C */ jalr   $t9
/* 1180 */ nop
/* 1184 */ lbu    $t2, 0xF($s1)
/* 1188 */ lw     $gp, 0x30($sp)
/* 118C */ ori    $t3, $t2, 0x80
/* 1190 */ sb     $t3, 0xF($s1)
/* 1194 */ lw     $t4, 0x44($sp)
/* 1198 */ sw     $zero, 0x2C8($t4)
.L119C:
/* 119C */ lw     $t9, GOT_text($gp)
/* 11A0 */ or     $a0, $s1, $zero
/* 11A4 */ addiu  $t9, $t9, %lo(BigScorpionRobo_spinDown)
/* 11A8 */ jalr   $t9
/* 11AC */ nop
/* 11B0 */ lw     $gp, 0x30($sp)
/* 11B4 */ or     $v0, $zero, $zero
/* 11B8 */ lw     $ra, 0x34($sp)
/* 11BC */ lw     $s0, 0x28($sp)
/* 11C0 */ lw     $s1, 0x2C($sp)
/* 11C4 */ jr     $ra
/* 11C8 */ addiu  $sp, $sp, 0x40

# move state 3: animation 2 with sound 0x6E4, then state 0
glabel BigScorpionRobo_moveStateClose
/* 11CC */ lui    $gp, 0x0
/* 11D0 */ ori    $gp, $gp, 0x0
/* 11D4 */ nop
/* 11D8 */ addiu  $sp, $sp, -0x38
/* 11DC */ sw     $s0, 0x28($sp)
/* 11E0 */ or     $s0, $a0, $zero
/* 11E4 */ sw     $ra, 0x34($sp)
/* 11E8 */ sw     $gp, 0x30($sp)
/* 11EC */ sw     $s1, 0x2C($sp)
/* 11F0 */ sw     $a1, 0x3C($sp)
/* 11F4 */ sw     $a2, 0x40($sp)
/* 11F8 */ lw     $v0, 0xB8($s0)
/* 11FC */ lw     $t6, 0x3C($sp)
/* 1200 */ or     $a0, $s0, $zero
/* 1204 */ lw     $s1, 0x3F4($v0)
/* 1208 */ sb     $zero, 0x341($t6)
/* 120C */ lbu    $v1, 0xF($s1)
/* 1210 */ srl    $t7, $v1, 7
/* 1214 */ beqz   $t7, .L127C
/* 1218 */ andi   $t8, $v1, 0xFF7F
/* 121C */ sb     $t8, 0xF($s1)
/* 1220 */ lw     $t9, GOT_objSetAnim($gp)
/* 1224 */ addiu  $a1, $zero, 0x2
/* 1228 */ addiu  $a2, $zero, 0x0
/* 122C */ jalr   $t9
/* 1230 */ or     $a3, $zero, $zero
/* 1234 */ lw     $gp, 0x30($sp)
/* 1238 */ or     $a0, $s0, $zero
/* 123C */ addiu  $a1, $zero, 0x6E4
/* 1240 */ lw     $at, GOT_ro($gp)
/* 1244 */ lw     $t9, GOT_gDLL_amsfx($gp)
/* 1248 */ addiu  $a2, $zero, 0x7F
/* 124C */ lwc1   $f4, %lo(ro_18)($at)
/* 1250 */ or     $a3, $zero, $zero
/* 1254 */ swc1   $f4, 0x0($s1)
/* 1258 */ lw     $t9, 0x0($t9)
/* 125C */ sw     $zero, 0x18($sp)
/* 1260 */ sw     $zero, 0x14($sp)
/* 1264 */ sw     $zero, 0x10($sp)
/* 1268 */ lw     $t0, 0x0($t9)
/* 126C */ lw     $t9, 0xC($t0)  # gDLL_amsfx[2]
/* 1270 */ jalr   $t9
/* 1274 */ nop
/* 1278 */ lw     $gp, 0x30($sp)
.L127C:
/* 127C */ lw     $t9, GOT_objSetAttack($gp)
/* 1280 */ or     $a0, $s0, $zero
/* 1284 */ addiu  $a1, $zero, 0xA
/* 1288 */ addiu  $a2, $zero, 0x1
/* 128C */ jalr   $t9
/* 1290 */ addiu  $a3, $zero, -0x1
/* 1294 */ lw     $t2, 0x54($s0)
/* 1298 */ lw     $gp, 0x30($sp)
/* 129C */ addiu  $t1, $zero, 0xA
/* 12A0 */ sb     $t1, 0x5D($t2)
/* 12A4 */ lw     $t4, 0x54($s0)
/* 12A8 */ addiu  $t3, $zero, 0x1
/* 12AC */ or     $a0, $s0, $zero
/* 12B0 */ sb     $t3, 0x5E($t4)
/* 12B4 */ lw     $t9, GOT_hitAddExtraObject($gp)
/* 12B8 */ jalr   $t9
/* 12BC */ nop
/* 12C0 */ lh     $t5, 0xA0($s0)
/* 12C4 */ addiu  $at, $zero, 0x2
/* 12C8 */ lw     $gp, 0x30($sp)
/* 12CC */ bne    $t5, $at, .L1328
/* 12D0 */ lui    $at, 0x3F80
/* 12D4 */ mtc1   $at, $f6
/* 12D8 */ lwc1   $f8, 0x98($s0)
/* 12DC */ c.eq.s $f6, $f8
/* 12E0 */ nop
/* 12E4 */ bc1f   .L1328
/* 12E8 */ nop
/* 12EC */ lw     $t6, GOT_gDLL_objfsa($gp)
/* 12F0 */ or     $a0, $s0, $zero
/* 12F4 */ lw     $a1, 0x3C($sp)
/* 12F8 */ lw     $t6, 0x0($t6)
/* 12FC */ or     $a2, $zero, $zero
/* 1300 */ lw     $t7, 0x0($t6)
/* 1304 */ lw     $t9, 0x14($t7)  # gDLL_objfsa[4]
/* 1308 */ jalr   $t9
/* 130C */ nop
/* 1310 */ lbu    $t0, 0xF($s1)
/* 1314 */ lw     $gp, 0x30($sp)
/* 1318 */ ori    $t1, $t0, 0x80
/* 131C */ sb     $t1, 0xF($s1)
/* 1320 */ lw     $t2, 0x3C($sp)
/* 1324 */ sw     $zero, 0x2C8($t2)
.L1328:
/* 1328 */ lw     $t9, GOT_text($gp)
/* 132C */ or     $a0, $s1, $zero
/* 1330 */ addiu  $t9, $t9, %lo(BigScorpionRobo_spinUp)
/* 1334 */ jalr   $t9
/* 1338 */ nop
/* 133C */ lw     $gp, 0x30($sp)
/* 1340 */ or     $v0, $zero, $zero
/* 1344 */ lw     $ra, 0x34($sp)
/* 1348 */ lw     $s0, 0x28($sp)
/* 134C */ lw     $s1, 0x2C($sp)
/* 1350 */ jr     $ra
/* 1354 */ addiu  $sp, $sp, 0x38

# move state 4: set by a hit; animation 4, then state 2
glabel BigScorpionRobo_moveStateHurt
/* 1358 */ lui    $gp, 0x0
/* 135C */ ori    $gp, $gp, 0x0
/* 1360 */ nop
/* 1364 */ addiu  $sp, $sp, -0x28
/* 1368 */ sw     $s0, 0x18($sp)
/* 136C */ or     $s0, $a0, $zero
/* 1370 */ sw     $ra, 0x24($sp)
/* 1374 */ sw     $gp, 0x20($sp)
/* 1378 */ sw     $s1, 0x1C($sp)
/* 137C */ sw     $a1, 0x2C($sp)
/* 1380 */ sw     $a2, 0x30($sp)
/* 1384 */ lw     $v0, 0xB8($s0)
/* 1388 */ lw     $t6, 0x2C($sp)
/* 138C */ or     $a0, $s0, $zero
/* 1390 */ lw     $s1, 0x3F4($v0)
/* 1394 */ sb     $zero, 0x341($t6)
/* 1398 */ lbu    $v1, 0xF($s1)
/* 139C */ srl    $t7, $v1, 7
/* 13A0 */ beqz   $t7, .L13D0
/* 13A4 */ andi   $t8, $v1, 0xFF7F
/* 13A8 */ sb     $t8, 0xF($s1)
/* 13AC */ lw     $t9, GOT_objSetAnim($gp)
/* 13B0 */ addiu  $a1, $zero, 0x4
/* 13B4 */ addiu  $a2, $zero, 0x0
/* 13B8 */ jalr   $t9
/* 13BC */ or     $a3, $zero, $zero
/* 13C0 */ lw     $gp, 0x20($sp)
/* 13C4 */ lw     $at, GOT_ro($gp)
/* 13C8 */ lwc1   $f4, %lo(ro_1C)($at)
/* 13CC */ swc1   $f4, 0x0($s1)
.L13D0:
/* 13D0 */ lw     $t9, GOT_objSetAttack($gp)
/* 13D4 */ or     $a0, $s0, $zero
/* 13D8 */ addiu  $a1, $zero, 0xA
/* 13DC */ addiu  $a2, $zero, 0x1
/* 13E0 */ jalr   $t9
/* 13E4 */ addiu  $a3, $zero, -0x1
/* 13E8 */ lw     $t0, 0x54($s0)
/* 13EC */ lw     $gp, 0x20($sp)
/* 13F0 */ addiu  $t9, $zero, 0xA
/* 13F4 */ sb     $t9, 0x5D($t0)
/* 13F8 */ lw     $t2, 0x54($s0)
/* 13FC */ addiu  $t1, $zero, 0x1
/* 1400 */ or     $a0, $s0, $zero
/* 1404 */ sb     $t1, 0x5E($t2)
/* 1408 */ lw     $t9, GOT_hitAddExtraObject($gp)
/* 140C */ jalr   $t9
/* 1410 */ nop
/* 1414 */ lh     $t3, 0xA0($s0)
/* 1418 */ addiu  $at, $zero, 0x4
/* 141C */ lw     $gp, 0x20($sp)
/* 1420 */ bne    $t3, $at, .L1474
/* 1424 */ lui    $at, 0x3F80
/* 1428 */ mtc1   $at, $f6
/* 142C */ lwc1   $f8, 0x98($s0)
/* 1430 */ c.eq.s $f6, $f8
/* 1434 */ nop
/* 1438 */ bc1f   .L1474
/* 143C */ nop
/* 1440 */ lw     $t4, GOT_gDLL_objfsa($gp)
/* 1444 */ or     $a0, $s0, $zero
/* 1448 */ lw     $a1, 0x2C($sp)
/* 144C */ lw     $t4, 0x0($t4)
/* 1450 */ addiu  $a2, $zero, 0x2
/* 1454 */ lw     $t5, 0x0($t4)
/* 1458 */ lw     $t9, 0x14($t5)  # gDLL_objfsa[4]
/* 145C */ jalr   $t9
/* 1460 */ nop
/* 1464 */ lbu    $t7, 0xF($s1)
/* 1468 */ lw     $gp, 0x20($sp)
/* 146C */ ori    $t8, $t7, 0x80
/* 1470 */ sb     $t8, 0xF($s1)
.L1474:
/* 1474 */ lw     $t9, GOT_text($gp)
/* 1478 */ or     $a0, $s1, $zero
/* 147C */ addiu  $t9, $t9, %lo(BigScorpionRobo_spinDown)
/* 1480 */ jalr   $t9
/* 1484 */ nop
/* 1488 */ lw     $gp, 0x20($sp)
/* 148C */ or     $v0, $zero, $zero
/* 1490 */ lw     $ra, 0x24($sp)
/* 1494 */ lw     $s0, 0x18($sp)
/* 1498 */ lw     $s1, 0x1C($sp)
/* 149C */ jr     $ra
/* 14A0 */ addiu  $sp, $sp, 0x28

# move state 5: set after 6 hits; animation 5, then state 6
glabel BigScorpionRobo_moveStateDie
/* 14A4 */ lui    $gp, 0x0
/* 14A8 */ ori    $gp, $gp, 0x0
/* 14AC */ nop
/* 14B0 */ addiu  $sp, $sp, -0x30
/* 14B4 */ sw     $ra, 0x2C($sp)
/* 14B8 */ sw     $gp, 0x28($sp)
/* 14BC */ sw     $s0, 0x24($sp)
/* 14C0 */ sw     $a1, 0x34($sp)
/* 14C4 */ sw     $a2, 0x38($sp)
/* 14C8 */ lw     $v0, 0xB8($a0)
/* 14CC */ lw     $t6, 0x34($sp)
/* 14D0 */ addiu  $a1, $zero, 0x5
/* 14D4 */ lw     $s0, 0x3F4($v0)
/* 14D8 */ sb     $zero, 0x341($t6)
/* 14DC */ lbu    $v1, 0xF($s0)
/* 14E0 */ srl    $t7, $v1, 7
/* 14E4 */ beqz   $t7, .L1518
/* 14E8 */ andi   $t8, $v1, 0xFF7F
/* 14EC */ sb     $t8, 0xF($s0)
/* 14F0 */ lw     $t9, GOT_objSetAnim($gp)
/* 14F4 */ sw     $a0, 0x30($sp)
/* 14F8 */ addiu  $a2, $zero, 0x0
/* 14FC */ jalr   $t9
/* 1500 */ or     $a3, $zero, $zero
/* 1504 */ lw     $gp, 0x28($sp)
/* 1508 */ lw     $a0, 0x30($sp)
/* 150C */ lw     $at, GOT_ro($gp)
/* 1510 */ lwc1   $f4, %lo(ro_20)($at)
/* 1514 */ swc1   $f4, 0x0($s0)
.L1518:
/* 1518 */ lw     $at, GOT_ro($gp)
/* 151C */ lwc1   $f8, 0x98($a0)
/* 1520 */ lwc1   $f6, %lo(ro_24)($at)
/* 1524 */ c.lt.s $f6, $f8
/* 1528 */ nop
/* 152C */ bc1fl  .L1590
/* 1530 */ lh     $t7, 0xA0($a0)
/* 1534 */ lw     $t9, 0xC($s0)
/* 1538 */ sll    $t1, $t9, 27
/* 153C */ bltzl  $t1, .L1590
/* 1540 */ lh     $t7, 0xA0($a0)
/* 1544 */ lw     $t2, GOT_gDLL_amsfx($gp)
/* 1548 */ sw     $zero, 0x10($sp)
/* 154C */ sw     $zero, 0x14($sp)
/* 1550 */ lw     $t2, 0x0($t2)
/* 1554 */ sw     $zero, 0x18($sp)
/* 1558 */ sw     $a0, 0x30($sp)
/* 155C */ lw     $t3, 0x0($t2)
/* 1560 */ addiu  $a1, $zero, 0x6F8
/* 1564 */ addiu  $a2, $zero, 0x7F
/* 1568 */ lw     $t9, 0xC($t3)  # gDLL_amsfx[2]
/* 156C */ or     $a3, $zero, $zero
/* 1570 */ jalr   $t9
/* 1574 */ nop
/* 1578 */ lbu    $t5, 0xF($s0)
/* 157C */ lw     $gp, 0x28($sp)
/* 1580 */ lw     $a0, 0x30($sp)
/* 1584 */ ori    $t6, $t5, 0x10
/* 1588 */ sb     $t6, 0xF($s0)
/* 158C */ lh     $t7, 0xA0($a0)
.L1590:
/* 1590 */ addiu  $at, $zero, 0x5
/* 1594 */ bne    $t7, $at, .L15EC
/* 1598 */ lui    $at, 0x3F80
/* 159C */ mtc1   $at, $f10
/* 15A0 */ lwc1   $f16, 0x98($a0)
/* 15A4 */ c.eq.s $f10, $f16
/* 15A8 */ nop
/* 15AC */ bc1f   .L15EC
/* 15B0 */ nop
/* 15B4 */ lw     $t8, GOT_gDLL_objfsa($gp)
/* 15B8 */ lw     $a1, 0x34($sp)
/* 15BC */ addiu  $a2, $zero, 0x6
/* 15C0 */ lw     $t8, 0x0($t8)
/* 15C4 */ lw     $t0, 0x0($t8)
/* 15C8 */ lw     $t9, 0x14($t0)  # gDLL_objfsa[4]
/* 15CC */ jalr   $t9
/* 15D0 */ nop
/* 15D4 */ lbu    $t2, 0xF($s0)
/* 15D8 */ lw     $gp, 0x28($sp)
/* 15DC */ ori    $t3, $t2, 0x80
/* 15E0 */ sb     $t3, 0xF($s0)
/* 15E4 */ lw     $t4, 0x34($sp)
/* 15E8 */ sw     $zero, 0x2C8($t4)
.L15EC:
/* 15EC */ lw     $t9, GOT_text($gp)
/* 15F0 */ or     $a0, $s0, $zero
/* 15F4 */ addiu  $t9, $t9, %lo(BigScorpionRobo_spinDown)
/* 15F8 */ jalr   $t9
/* 15FC */ nop
/* 1600 */ lw     $gp, 0x28($sp)
/* 1604 */ or     $v0, $zero, $zero
/* 1608 */ lw     $ra, 0x2C($sp)
/* 160C */ lw     $s0, 0x24($sp)
/* 1610 */ addiu  $sp, $sp, 0x30
/* 1614 */ jr     $ra
/* 1618 */ nop

# move state 6: explosion, item, game bit, message to all, camera shake, fades out
glabel BigScorpionRobo_moveStateDead
/* 161C */ lui    $gp, 0x0
/* 1620 */ ori    $gp, $gp, 0x0
/* 1624 */ nop
/* 1628 */ addiu  $sp, $sp, -0x40
/* 162C */ sw     $s2, 0x2C($sp)
/* 1630 */ or     $s2, $a0, $zero
/* 1634 */ sw     $ra, 0x34($sp)
/* 1638 */ sw     $gp, 0x30($sp)
/* 163C */ sw     $s1, 0x28($sp)
/* 1640 */ sw     $s0, 0x24($sp)
/* 1644 */ sw     $a2, 0x48($sp)
/* 1648 */ lw     $t6, 0xB8($s2)
/* 164C */ addiu  $t9, $zero, 0x3
/* 1650 */ addiu  $v1, $zero, 0x1E
/* 1654 */ sw     $t6, 0x3C($sp)
/* 1658 */ lw     $t8, 0x3F4($t6)
/* 165C */ sw     $t8, 0x38($sp)
/* 1660 */ sb     $t9, 0x341($a1)
/* 1664 */ lw     $t0, 0x38($sp)
/* 1668 */ lb     $t2, 0xF($t0)
/* 166C */ bgez   $t2, .L187C
/* 1670 */ nop
/* 1674 */ beqz   $v1, .L16C8
/* 1678 */ addiu  $s0, $zero, 0x1D
/* 167C */ lw     $s1, GOT_gDLL_partfx($gp)
.L1680:
/* 1680 */ lw     $t4, 0x0($s1)
/* 1684 */ addiu  $t3, $zero, -0x1
/* 1688 */ sw     $t3, 0x10($sp)
/* 168C */ sw     $zero, 0x14($sp)
/* 1690 */ lw     $t5, 0x0($t4)
/* 1694 */ or     $a0, $s2, $zero
/* 1698 */ addiu  $a1, $zero, 0x555
/* 169C */ lw     $t9, 0x8($t5)  # gDLL_partfx[1]
/* 16A0 */ or     $a2, $zero, $zero
/* 16A4 */ addiu  $a3, $zero, 0x2
/* 16A8 */ jalr   $t9
/* 16AC */ nop
/* 16B0 */ or     $v1, $s0, $zero
/* 16B4 */ addiu  $s0, $s0, -0x1
/* 16B8 */ andi   $t6, $s0, 0xFF
/* 16BC */ or     $s0, $t6, $zero
/* 16C0 */ bnez   $v1, .L1680
/* 16C4 */ lw     $gp, 0x30($sp)
.L16C8:
/* 16C8 */ lw     $t9, GOT_dllLoad($gp)
/* 16CC */ addiu  $a0, $zero, 0x1003
/* 16D0 */ addiu  $a1, $zero, 0x1
/* 16D4 */ jalr   $t9
/* 16D8 */ nop
/* 16DC */ lw     $t7, 0x38($sp)
/* 16E0 */ lw     $gp, 0x30($sp)
/* 16E4 */ or     $s0, $v0, $zero
/* 16E8 */ lbu    $t8, 0xF($t7)
/* 16EC */ lw     $t2, GOT_gDLL_baddiecontrol($gp)
/* 16F0 */ or     $a0, $s2, $zero
/* 16F4 */ andi   $t0, $t8, 0xFF7F
/* 16F8 */ sb     $t0, 0xF($t7)
/* 16FC */ lw     $t2, 0x0($t2)
/* 1700 */ lw     $t1, 0x3C($sp)
/* 1704 */ addiu  $a2, $zero, -0x1
/* 1708 */ lw     $t3, 0x0($t2)
/* 170C */ or     $a3, $zero, $zero
/* 1710 */ lh     $a1, 0x3E0($t1)
/* 1714 */ lw     $t9, 0x4C($t3)  # gDLL_baddiecontrol[18]
/* 1718 */ jalr   $t9
/* 171C */ nop
/* 1720 */ addiu  $t4, $zero, -0x1
/* 1724 */ sw     $t4, 0x10($sp)
/* 1728 */ sw     $zero, 0x14($sp)
/* 172C */ lw     $t5, 0x0($s0)
/* 1730 */ lw     $gp, 0x30($sp)
/* 1734 */ or     $a0, $s2, $zero
/* 1738 */ lw     $t9, 0x4($t5)
/* 173C */ addiu  $a1, $zero, 0x11
/* 1740 */ or     $a2, $zero, $zero
/* 1744 */ jalr   $t9
/* 1748 */ addiu  $a3, $zero, 0x2
/* 174C */ addiu  $t6, $zero, -0x1
/* 1750 */ sw     $t6, 0x10($sp)
/* 1754 */ sw     $zero, 0x14($sp)
/* 1758 */ lw     $t8, 0x0($s0)
/* 175C */ lw     $gp, 0x30($sp)
/* 1760 */ or     $a0, $s2, $zero
/* 1764 */ lw     $t9, 0x4($t8)
/* 1768 */ addiu  $a1, $zero, 0x11
/* 176C */ or     $a2, $zero, $zero
/* 1770 */ jalr   $t9
/* 1774 */ addiu  $a3, $zero, 0x2
/* 1778 */ addiu  $t0, $zero, -0x1
/* 177C */ sw     $t0, 0x10($sp)
/* 1780 */ sw     $zero, 0x14($sp)
/* 1784 */ lw     $t7, 0x0($s0)
/* 1788 */ lw     $gp, 0x30($sp)
/* 178C */ or     $a0, $s2, $zero
/* 1790 */ lw     $t9, 0x4($t7)
/* 1794 */ addiu  $a1, $zero, 0x11
/* 1798 */ or     $a2, $zero, $zero
/* 179C */ jalr   $t9
/* 17A0 */ addiu  $a3, $zero, 0x2
/* 17A4 */ lw     $t1, 0x3C($sp)
/* 17A8 */ lw     $gp, 0x30($sp)
/* 17AC */ addiu  $a1, $zero, 0x1
/* 17B0 */ sb     $zero, 0x3B4($t1)
/* 17B4 */ lw     $t9, GOT_bitTableSet($gp)
/* 17B8 */ lh     $a0, 0x39C($t1)
/* 17BC */ jalr   $t9
/* 17C0 */ nop
/* 17C4 */ lw     $gp, 0x30($sp)
/* 17C8 */ or     $a0, $s0, $zero
/* 17CC */ lw     $t9, GOT_dllFree($gp)
/* 17D0 */ jalr   $t9
/* 17D4 */ nop
/* 17D8 */ lw     $t2, 0x4C($s2)
/* 17DC */ lw     $gp, 0x30($sp)
/* 17E0 */ bnez   $t2, .L17FC
/* 17E4 */ nop
/* 17E8 */ lw     $t9, GOT_objFreeObject($gp)
/* 17EC */ or     $a0, $s2, $zero
/* 17F0 */ jalr   $t9
/* 17F4 */ nop
/* 17F8 */ lw     $gp, 0x30($sp)
.L17FC:
/* 17FC */ lw     $t3, GOT_gDLL_amsfx($gp)
/* 1800 */ sw     $zero, 0x10($sp)
/* 1804 */ sw     $zero, 0x14($sp)
/* 1808 */ lw     $t3, 0x0($t3)
/* 180C */ sw     $zero, 0x18($sp)
/* 1810 */ or     $a0, $s2, $zero
/* 1814 */ lw     $t4, 0x0($t3)
/* 1818 */ addiu  $a1, $zero, 0x6F8
/* 181C */ addiu  $a2, $zero, 0x7F
/* 1820 */ lw     $t9, 0xC($t4)  # gDLL_amsfx[2]
/* 1824 */ or     $a3, $zero, $zero
/* 1828 */ jalr   $t9
/* 182C */ nop
/* 1830 */ lw     $gp, 0x30($sp)
/* 1834 */ lw     $t9, GOT_camEnableShakeOffset($gp)
/* 1838 */ jalr   $t9
/* 183C */ nop
/* 1840 */ lw     $gp, 0x30($sp)
/* 1844 */ lui    $at, 0x40C0
/* 1848 */ mtc1   $at, $f12
/* 184C */ lw     $t9, GOT_camSetShake($gp)
/* 1850 */ jalr   $t9
/* 1854 */ nop
/* 1858 */ lw     $gp, 0x30($sp)
/* 185C */ or     $a0, $zero, $zero
/* 1860 */ addiu  $a1, $zero, 0x3
/* 1864 */ lw     $t9, GOT_objSendMessageToAll($gp)
/* 1868 */ or     $a2, $s2, $zero
/* 186C */ lui    $a3, 0xE
/* 1870 */ jalr   $t9
/* 1874 */ sw     $s2, 0x10($sp)
/* 1878 */ lw     $gp, 0x30($sp)
.L187C:
/* 187C */ lw     $v1, GOT_D_8008C950($gp)
/* 1880 */ lbu    $v0, 0x36($s2)
/* 1884 */ lbu    $v1, 0x0($v1)
/* 1888 */ sll    $t5, $v1, 2
/* 188C */ subu   $t5, $t5, $v1
/* 1890 */ slt    $at, $v0, $t5
/* 1894 */ bnez   $at, .L18A4
/* 1898 */ subu   $t6, $v0, $t5
/* 189C */ b      .L18A8
/* 18A0 */ sb     $t6, 0x36($s2)
.L18A4:
/* 18A4 */ sb     $zero, 0x36($s2)
.L18A8:
/* 18A8 */ lw     $t9, GOT_text($gp)
/* 18AC */ lw     $a0, 0x38($sp)
/* 18B0 */ addiu  $t9, $t9, %lo(BigScorpionRobo_spinDown)
/* 18B4 */ jalr   $t9
/* 18B8 */ nop
/* 18BC */ lw     $gp, 0x30($sp)
/* 18C0 */ or     $v0, $zero, $zero
/* 18C4 */ lw     $ra, 0x34($sp)
/* 18C8 */ lw     $s0, 0x24($sp)
/* 18CC */ lw     $s1, 0x28($sp)
/* 18D0 */ lw     $s2, 0x2C($sp)
/* 18D4 */ jr     $ra
/* 18D8 */ addiu  $sp, $sp, 0x40

# only logic state: returns 0
glabel BigScorpionRobo_stateEmpty
/* 18DC */ sw     $a0, 0x0($sp)
/* 18E0 */ sw     $a1, 0x4($sp)
/* 18E4 */ sw     $a2, 0x8($sp)
/* 18E8 */ or     $v0, $zero, $zero
/* 18EC */ jr     $ra
/* 18F0 */ nop
/* 18F4 */ nop
/* 18F8 */ nop
/* 18FC */ nop

dll_rodata
ro_0:
    .word 0x3E99999A  # 0.3f
ro_4:
    .word 0x3CC49BA6  # 0.024f
ro_8:
    .word 0x45AAAAAB  # 5461.33f
ro_C:
    .word 0x3D23D70A  # 0.04f
ro_10:
    .word 0x3D23D70A  # 0.04f
ro_14:
    .word 0x3F99999A  # 1.2f
ro_18:
    .word 0x3CC49BA6  # 0.024f
ro_1C:
    .word 0x3CA3D70A  # 0.02f
ro_20:
    .word 0x3C449BA6  # 0.012f
ro_24:
    .word 0x3E3E76C9  # 0.186f
    .word 0x00000000
    .word 0x00000000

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
    .word 0x025B025C
    .word 0x03750376
data_24:
    .word 0x02060167
    .word 0x01650206
    .word 0x00000000

dll_bss
bss_0: .space 0x1C
bss_1C: .space 0x4
