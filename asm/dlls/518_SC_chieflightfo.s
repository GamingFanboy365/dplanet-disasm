# DLL 518 (id 0x8135): SC_chieflightfo (objects: SC_chieflightfo)
# text 0x12F0, rodata 0x20, data 0x40, bss 0x20
.include "dll.inc"

dll_header 7, 1, 1
dll_ctor   SC_chieflightfo_ctor
dll_dtor   SC_chieflightfo_dtor
dll_export SC_chieflightfo_setup  # 0
dll_export SC_chieflightfo_control  # 1
dll_export SC_chieflightfo_update  # 2
dll_export SC_chieflightfo_print  # 3
dll_export SC_chieflightfo_free  # 4
dll_export SC_chieflightfo_getModelFlags  # 5
dll_export SC_chieflightfo_getStateSize  # 6
dll_header_end

dll_got
got_import gDLL_baddiecontrol, 0x10
got_import bitTableGet, 0x14
got_import gDLL_gameplay, 0x18
got_import func_800267A4, 0x1C
got_import bitTableSet, 0x20
got_import objDrawModel, 0x24
got_import objRemoveFromGroup, 0x28
got_import joyMaskButtons, 0x2C
got_import objGetPlayer, 0x30
got_import gDLL_animseq, 0x34
got_import objBlinkEyes, 0x38
got_import D_8008C958, 0x3C
got_import gDLL_objfsa, 0x40
got_import gDLL_amsfx, 0x44
got_import objGetList, 0x48
got_import objTurnHeadTo, 0x4C
got_import mathRnd, 0x50
got_import objSetAnim, 0x54
got_import timerIsFinished, 0x58
dll_gp_relocs
    .word SC_chieflightfo_initStates
    .word SC_chieflightfo_ctor
    .word SC_chieflightfo_setup
    .word SC_chieflightfo_control
    .word SC_chieflightfo_print
    .word SC_chieflightfo_free
    .word SC_chieflightfo_seqCallback
    .word SC_chieflightfo_updateFsm
    .word SC_chieflightfo_playEventSounds
    .word SC_chieflightfo_setLevelState
    .word SC_chieflightfo_stateIdle
    .word SC_chieflightfo_stateTurn
    .word SC_chieflightfo_stateFlee
    .word SC_chieflightfo_logicAvoidPlayer
    .word SC_chieflightfo_logicTalk
dll_data_relocs
dll_got_end

dll_text

# Fills the tables of three animation and two logic states.
glabel SC_chieflightfo_initStates
/* 0000 */ lui    $gp, 0x0
/* 0004 */ ori    $gp, $gp, 0x0
/* 0008 */ nop
/* 000C */ lw     $v0, GOT_bss($gp)
/* 0010 */ lw     $v1, GOT_bss($gp)
/* 0014 */ addiu  $v0, $v0, %lo(bss_0)
/* 0018 */ addiu  $v1, $v1, %lo(bss_10)
/* 001C */ lw     $t6, GOT_text($gp)
/* 0020 */ lw     $t7, GOT_text($gp)
/* 0024 */ lw     $t8, GOT_text($gp)
/* 0028 */ lw     $t9, GOT_text($gp)
/* 002C */ lw     $t0, GOT_text($gp)
/* 0030 */ addiu  $t6, $t6, %lo(SC_chieflightfo_stateIdle)
/* 0034 */ addiu  $t7, $t7, %lo(SC_chieflightfo_stateTurn)
/* 0038 */ addiu  $t8, $t8, %lo(SC_chieflightfo_stateFlee)
/* 003C */ addiu  $t9, $t9, %lo(SC_chieflightfo_logicAvoidPlayer)
/* 0040 */ addiu  $t0, $t0, %lo(SC_chieflightfo_logicTalk)
/* 0044 */ sw     $t6, 0x0($v0)
/* 0048 */ sw     $t7, 0x4($v0)
/* 004C */ sw     $t8, 0x8($v0)
/* 0050 */ sw     $t9, 0x0($v1)
/* 0054 */ sw     $t0, 0x4($v1)
/* 0058 */ jr     $ra
/* 005C */ nop

glabel SC_chieflightfo_ctor
/* 0060 */ lui    $gp, 0x0
/* 0064 */ ori    $gp, $gp, 0x0
/* 0068 */ nop
/* 006C */ addiu  $sp, $sp, -0x20
/* 0070 */ sw     $ra, 0x1C($sp)
/* 0074 */ sw     $gp, 0x18($sp)
/* 0078 */ sw     $a0, 0x20($sp)
/* 007C */ lw     $t9, GOT_text($gp)
/* 0080 */ addiu  $t9, $t9, %lo(SC_chieflightfo_initStates)
/* 0084 */ jalr   $t9
/* 0088 */ nop
/* 008C */ lw     $gp, 0x18($sp)
/* 0090 */ lw     $ra, 0x1C($sp)
/* 0094 */ addiu  $sp, $sp, 0x20
/* 0098 */ jr     $ra
/* 009C */ nop

glabel SC_chieflightfo_dtor
/* 00A0 */ sw     $a0, 0x0($sp)
/* 00A4 */ jr     $ra
/* 00A8 */ nop

# export 0
glabel SC_chieflightfo_setup
/* 00AC */ lui    $gp, 0x0
/* 00B0 */ ori    $gp, $gp, 0x0
/* 00B4 */ nop
/* 00B8 */ addiu  $sp, $sp, -0x38
/* 00BC */ sw     $s0, 0x28($sp)
/* 00C0 */ or     $s0, $a0, $zero
/* 00C4 */ sw     $ra, 0x34($sp)
/* 00C8 */ sw     $gp, 0x30($sp)
/* 00CC */ sw     $s1, 0x2C($sp)
/* 00D0 */ lw     $s1, 0xB8($s0)
/* 00D4 */ beqz   $a2, .LE0
/* 00D8 */ addiu  $v0, $zero, 0x16
/* 00DC */ addiu  $v0, $zero, 0x17
.LE0:
/* 00E0 */ lw     $t8, GOT_gDLL_baddiecontrol($gp)
/* 00E4 */ lui    $at, 0x41A0
/* 00E8 */ mtc1   $at, $f4
/* 00EC */ lw     $t8, 0x0($t8)
/* 00F0 */ addiu  $t6, $zero, 0x2
/* 00F4 */ addiu  $t7, $zero, 0x108
/* 00F8 */ sw     $t7, 0x14($sp)
/* 00FC */ sw     $t6, 0x10($sp)
/* 0100 */ sw     $v0, 0x18($sp)
/* 0104 */ swc1   $f4, 0x1C($sp)
/* 0108 */ lw     $t9, 0x0($t8)
/* 010C */ or     $a0, $s0, $zero
/* 0110 */ or     $a2, $s1, $zero
/* 0114 */ lw     $t9, 0x58($t9)  # gDLL_baddiecontrol[21]
/* 0118 */ addiu  $a3, $zero, 0x3
/* 011C */ jalr   $t9
/* 0120 */ nop
/* 0124 */ lw     $gp, 0x30($sp)
/* 0128 */ addiu  $a0, $zero, 0x61C
/* 012C */ lw     $t0, GOT_text($gp)
/* 0130 */ addiu  $t0, $t0, %lo(SC_chieflightfo_seqCallback)
/* 0134 */ sw     $t0, 0xBC($s0)
/* 0138 */ sh     $zero, 0x26C($s1)
/* 013C */ lw     $t9, GOT_bitTableGet($gp)
/* 0140 */ jalr   $t9
/* 0144 */ nop
/* 0148 */ bnez   $v0, .L178
/* 014C */ lw     $gp, 0x30($sp)
/* 0150 */ lw     $t1, GOT_gDLL_gameplay($gp)
/* 0154 */ addiu  $a0, $zero, 0xE
/* 0158 */ lw     $t1, 0x0($t1)
/* 015C */ lw     $t2, 0x0($t1)
/* 0160 */ lw     $t9, 0x40($t2)  # gDLL_gameplay[15]
/* 0164 */ jalr   $t9
/* 0168 */ nop
/* 016C */ addiu  $at, $zero, 0x6
/* 0170 */ bne    $v0, $at, .L184
/* 0174 */ lw     $gp, 0x30($sp)
.L178:
/* 0178 */ addiu  $t3, $zero, 0x1
/* 017C */ b      .L188
/* 0180 */ sh     $t3, 0x268($s1)
.L184:
/* 0184 */ sh     $zero, 0x268($s1)
.L188:
/* 0188 */ lw     $v0, 0x64($s0)
/* 018C */ addiu  $t4, $zero, 0x64
/* 0190 */ beql   $v0, $zero, .L1AC
/* 0194 */ lw     $t7, 0xDC($s0)
/* 0198 */ sb     $t4, 0x3A($v0)
/* 019C */ lw     $t6, 0x64($s0)
/* 01A0 */ addiu  $t5, $zero, 0x96
/* 01A4 */ sb     $t5, 0x3B($t6)
/* 01A8 */ lw     $t7, 0xDC($s0)
.L1AC:
/* 01AC */ beql   $t7, $zero, .L1D8
/* 01B0 */ lhu    $t1, 0xB0($s0)
/* 01B4 */ lw     $t9, GOT_func_800267A4($gp)
/* 01B8 */ or     $a0, $s0, $zero
/* 01BC */ jalr   $t9
/* 01C0 */ nop
/* 01C4 */ lbu    $t8, 0xAF($s0)
/* 01C8 */ lw     $gp, 0x30($sp)
/* 01CC */ ori    $t0, $t8, 0x8
/* 01D0 */ sb     $t0, 0xAF($s0)
/* 01D4 */ lhu    $t1, 0xB0($s0)
.L1D8:
/* 01D8 */ ori    $t2, $t1, 0x6000
/* 01DC */ sh     $t2, 0xB0($s0)
/* 01E0 */ lw     $ra, 0x34($sp)
/* 01E4 */ lw     $s0, 0x28($sp)
/* 01E8 */ lw     $s1, 0x2C($sp)
/* 01EC */ jr     $ra
/* 01F0 */ addiu  $sp, $sp, 0x38

# export 1
glabel SC_chieflightfo_control
/* 01F4 */ lui    $gp, 0x0
/* 01F8 */ ori    $gp, $gp, 0x0
/* 01FC */ nop
/* 0200 */ addiu  $sp, $sp, -0x28
/* 0204 */ sw     $s1, 0x1C($sp)
/* 0208 */ or     $s1, $a0, $zero
/* 020C */ sw     $ra, 0x24($sp)
/* 0210 */ sw     $gp, 0x20($sp)
/* 0214 */ sw     $s0, 0x18($sp)
/* 0218 */ lw     $t6, 0xDC($s1)
/* 021C */ lw     $s0, 0xB8($s1)
/* 0220 */ bnel   $t6, $zero, .L314
/* 0224 */ lw     $ra, 0x24($sp)
/* 0228 */ lhu    $t7, 0x3B2($s0)
/* 022C */ andi   $t8, $t7, 0x2
/* 0230 */ beqz   $t8, .L2C8
/* 0234 */ nop
/* 0238 */ lbu    $v0, 0x3B0($s0)
/* 023C */ andi   $t9, $v0, 0x1
/* 0240 */ beqz   $t9, .L268
/* 0244 */ andi   $t0, $v0, 0xFFFE
/* 0248 */ sb     $t0, 0x3B0($s0)
/* 024C */ lw     $t9, GOT_bitTableSet($gp)
/* 0250 */ addiu  $a0, $zero, 0x2B3
/* 0254 */ addiu  $a1, $zero, 0x1
/* 0258 */ jalr   $t9
/* 025C */ nop
/* 0260 */ lw     $gp, 0x20($sp)
/* 0264 */ lbu    $v0, 0x3B0($s0)
.L268:
/* 0268 */ andi   $t1, $v0, 0x2
/* 026C */ beqz   $t1, .L294
/* 0270 */ andi   $t2, $v0, 0xFFFD
/* 0274 */ lw     $t9, GOT_text($gp)
/* 0278 */ sb     $t2, 0x3B0($s0)
/* 027C */ or     $a0, $s1, $zero
/* 0280 */ addiu  $t9, $t9, %lo(SC_chieflightfo_setLevelState)
/* 0284 */ jalr   $t9
/* 0288 */ addiu  $a1, $zero, 0x5
/* 028C */ lw     $gp, 0x20($sp)
/* 0290 */ lbu    $v0, 0x3B0($s0)
.L294:
/* 0294 */ andi   $t3, $v0, 0x4
/* 0298 */ beqz   $t3, .L2BC
/* 029C */ andi   $t4, $v0, 0xFFFB
/* 02A0 */ sb     $t4, 0x3B0($s0)
/* 02A4 */ lw     $t9, GOT_bitTableSet($gp)
/* 02A8 */ addiu  $a0, $zero, 0x781
/* 02AC */ addiu  $a1, $zero, 0x1
/* 02B0 */ jalr   $t9
/* 02B4 */ nop
/* 02B8 */ lw     $gp, 0x20($sp)
.L2BC:
/* 02BC */ lhu    $t5, 0x3B2($s0)
/* 02C0 */ andi   $t6, $t5, 0xFFFD
/* 02C4 */ sh     $t6, 0x3B2($s0)
.L2C8:
/* 02C8 */ lw     $t7, GOT_gDLL_baddiecontrol($gp)
/* 02CC */ or     $a0, $s1, $zero
/* 02D0 */ or     $a1, $s0, $zero
/* 02D4 */ lw     $t7, 0x0($t7)
/* 02D8 */ addiu  $a2, $zero, 0x1
/* 02DC */ lw     $t8, 0x0($t7)
/* 02E0 */ lw     $t9, 0x30($t8)  # gDLL_baddiecontrol[11]
/* 02E4 */ jalr   $t9
/* 02E8 */ nop
/* 02EC */ beqz   $v0, .L310
/* 02F0 */ lw     $gp, 0x20($sp)
/* 02F4 */ lw     $t9, GOT_text($gp)
/* 02F8 */ or     $a0, $s1, $zero
/* 02FC */ or     $a1, $s0, $zero
/* 0300 */ addiu  $t9, $t9, %lo(SC_chieflightfo_updateFsm)
/* 0304 */ jalr   $t9
/* 0308 */ or     $a2, $s0, $zero
/* 030C */ lw     $gp, 0x20($sp)
.L310:
/* 0310 */ lw     $ra, 0x24($sp)
.L314:
/* 0314 */ lw     $s0, 0x18($sp)
/* 0318 */ lw     $s1, 0x1C($sp)
/* 031C */ jr     $ra
/* 0320 */ addiu  $sp, $sp, 0x28

# export 2
glabel SC_chieflightfo_update
/* 0324 */ sw     $a0, 0x0($sp)
/* 0328 */ jr     $ra
/* 032C */ nop

# export 3
glabel SC_chieflightfo_print
/* 0330 */ lui    $gp, 0x0
/* 0334 */ ori    $gp, $gp, 0x0
/* 0338 */ nop
/* 033C */ addiu  $sp, $sp, -0x28
/* 0340 */ sw     $ra, 0x24($sp)
/* 0344 */ sw     $gp, 0x20($sp)
/* 0348 */ lb     $t6, 0x3F($sp)
/* 034C */ beql   $t6, $zero, .L384
/* 0350 */ lw     $ra, 0x24($sp)
/* 0354 */ lw     $t7, 0xDC($a0)
/* 0358 */ lw     $t8, 0x38($sp)
/* 035C */ lui    $at, 0x3F80
/* 0360 */ bnel   $t7, $zero, .L384
/* 0364 */ lw     $ra, 0x24($sp)
/* 0368 */ lw     $t9, GOT_objDrawModel($gp)
/* 036C */ mtc1   $at, $f18
/* 0370 */ sw     $t8, 0x10($sp)
/* 0374 */ jalr   $t9
/* 0378 */ swc1   $f18, 0x14($sp)
/* 037C */ lw     $gp, 0x20($sp)
/* 0380 */ lw     $ra, 0x24($sp)
.L384:
/* 0384 */ addiu  $sp, $sp, 0x28
/* 0388 */ jr     $ra
/* 038C */ nop

# export 4
glabel SC_chieflightfo_free
/* 0390 */ lui    $gp, 0x0
/* 0394 */ ori    $gp, $gp, 0x0
/* 0398 */ nop
/* 039C */ addiu  $sp, $sp, -0x28
/* 03A0 */ sw     $ra, 0x1C($sp)
/* 03A4 */ sw     $gp, 0x18($sp)
/* 03A8 */ sw     $a1, 0x2C($sp)
/* 03AC */ lw     $t9, GOT_objRemoveFromGroup($gp)
/* 03B0 */ lw     $t6, 0xB8($a0)
/* 03B4 */ sw     $a0, 0x28($sp)
/* 03B8 */ addiu  $a1, $zero, 0x4
/* 03BC */ jalr   $t9
/* 03C0 */ sw     $t6, 0x24($sp)
/* 03C4 */ lw     $gp, 0x18($sp)
/* 03C8 */ lw     $a0, 0x28($sp)
/* 03CC */ lw     $a1, 0x24($sp)
/* 03D0 */ lw     $t7, GOT_gDLL_baddiecontrol($gp)
/* 03D4 */ addiu  $a2, $zero, 0x20
/* 03D8 */ lw     $t7, 0x0($t7)
/* 03DC */ lw     $t8, 0x0($t7)
/* 03E0 */ lw     $t9, 0x40($t8)  # gDLL_baddiecontrol[15]
/* 03E4 */ jalr   $t9
/* 03E8 */ nop
/* 03EC */ lw     $gp, 0x18($sp)
/* 03F0 */ lw     $ra, 0x1C($sp)
/* 03F4 */ addiu  $sp, $sp, 0x28
/* 03F8 */ jr     $ra
/* 03FC */ nop

# export 5
glabel SC_chieflightfo_getModelFlags
/* 0400 */ sw     $a0, 0x0($sp)
/* 0404 */ addiu  $v0, $zero, 0x4B
/* 0408 */ jr     $ra
/* 040C */ nop

# export 6
glabel SC_chieflightfo_getStateSize
/* 0410 */ sw     $a0, 0x0($sp)
/* 0414 */ sw     $a1, 0x4($sp)
/* 0418 */ addiu  $v0, $zero, 0x406
/* 041C */ jr     $ra
/* 0420 */ nop

# Event 1 sets a flag; in act 9 the A button ends it and sets bit 0x60E.
glabel SC_chieflightfo_seqCallback
/* 0424 */ lui    $gp, 0x0
/* 0428 */ ori    $gp, $gp, 0x0
/* 042C */ nop
/* 0430 */ addiu  $sp, $sp, -0x28
/* 0434 */ sw     $s0, 0x14($sp)
/* 0438 */ or     $s0, $a0, $zero
/* 043C */ sw     $ra, 0x1C($sp)
/* 0440 */ sw     $gp, 0x18($sp)
/* 0444 */ sw     $a1, 0x2C($sp)
/* 0448 */ sw     $a3, 0x34($sp)
/* 044C */ lw     $t6, GOT_gDLL_gameplay($gp)
/* 0450 */ lb     $a0, 0xAC($s0)
/* 0454 */ sw     $a2, 0x30($sp)
/* 0458 */ lw     $t6, 0x0($t6)
/* 045C */ lw     $t7, 0x0($t6)
/* 0460 */ lw     $t9, 0x40($t7)  # gDLL_gameplay[15]
/* 0464 */ jalr   $t9
/* 0468 */ nop
/* 046C */ lw     $a1, 0xB8($s0)
/* 0470 */ lw     $gp, 0x18($sp)
/* 0474 */ lw     $a2, 0x30($sp)
/* 0478 */ lhu    $t8, 0x3B2($a1)
/* 047C */ lh     $a0, 0x39C($a1)
/* 0480 */ addiu  $at, $zero, -0x1
/* 0484 */ ori    $t1, $t8, 0x2
/* 0488 */ or     $t0, $v0, $zero
/* 048C */ beq    $a0, $at, .L4BC
/* 0490 */ sh     $t1, 0x3B2($a1)
/* 0494 */ lw     $t9, GOT_bitTableGet($gp)
/* 0498 */ sw     $a1, 0x20($sp)
/* 049C */ sw     $a2, 0x30($sp)
/* 04A0 */ jalr   $t9
/* 04A4 */ sw     $v0, 0x24($sp)
/* 04A8 */ lw     $gp, 0x18($sp)
/* 04AC */ lw     $a1, 0x20($sp)
/* 04B0 */ lw     $a2, 0x30($sp)
/* 04B4 */ lw     $t0, 0x24($sp)
/* 04B8 */ sw     $v0, 0xDC($s0)
.L4BC:
/* 04BC */ lw     $t2, 0xDC($s0)
/* 04C0 */ beql   $t2, $zero, .L4F4
/* 04C4 */ lbu    $v1, 0x98($a2)
/* 04C8 */ lw     $t9, GOT_func_800267A4($gp)
/* 04CC */ or     $a0, $s0, $zero
/* 04D0 */ jalr   $t9
/* 04D4 */ nop
/* 04D8 */ lbu    $t3, 0xAF($s0)
/* 04DC */ lw     $gp, 0x18($sp)
/* 04E0 */ or     $v0, $zero, $zero
/* 04E4 */ ori    $t4, $t3, 0x8
/* 04E8 */ b      .L5BC
/* 04EC */ sb     $t4, 0xAF($s0)
/* 04F0 */ lbu    $v1, 0x98($a2)
.L4F4:
/* 04F4 */ or     $v0, $zero, $zero
/* 04F8 */ addiu  $a3, $zero, 0x1
/* 04FC */ blez   $v1, .L534
.L500:
/* 0500 */ addu   $t5, $a2, $v0
/* 0504 */ lbu    $t6, 0x8E($t5)
/* 0508 */ addiu  $v0, $v0, 0x1
/* 050C */ andi   $t8, $v0, 0xFF
/* 0510 */ bnel   $a3, $t6, .L52C
/* 0514 */ slt    $at, $t8, $v1
/* 0518 */ lbu    $t7, 0x3B0($a1)
/* 051C */ ori    $t9, $t7, 0x2
/* 0520 */ sb     $t9, 0x3B0($a1)
/* 0524 */ lbu    $v1, 0x98($a2)
/* 0528 */ slt    $at, $t8, $v1
.L52C:
/* 052C */ bnez   $at, .L500
/* 0530 */ or     $v0, $t8, $zero
.L534:
/* 0534 */ addiu  $at, $zero, 0x9
/* 0538 */ bnel   $t0, $at, .L5B4
/* 053C */ lbu    $v0, 0x3B4($a1)
/* 0540 */ lw     $t9, GOT_bitTableGet($gp)
/* 0544 */ addiu  $a0, $zero, 0x60E
/* 0548 */ sw     $a1, 0x20($sp)
/* 054C */ jalr   $t9
/* 0550 */ nop
/* 0554 */ lw     $gp, 0x18($sp)
/* 0558 */ bnez   $v0, .L5B0
/* 055C */ lw     $a1, 0x20($sp)
/* 0560 */ lbu    $t1, 0xAF($s0)
/* 0564 */ andi   $t2, $t1, 0x1
/* 0568 */ beql   $t2, $zero, .L5B4
/* 056C */ lbu    $v0, 0x3B4($a1)
/* 0570 */ lw     $t9, GOT_joyMaskButtons($gp)
/* 0574 */ or     $a0, $zero, $zero
/* 0578 */ ori    $a1, $zero, 0x8000
/* 057C */ jalr   $t9
/* 0580 */ nop
/* 0584 */ lw     $gp, 0x18($sp)
/* 0588 */ addiu  $a0, $zero, 0x60E
/* 058C */ addiu  $a1, $zero, 0x1
/* 0590 */ lw     $t9, GOT_bitTableSet($gp)
/* 0594 */ jalr   $t9
/* 0598 */ nop
/* 059C */ lw     $gp, 0x18($sp)
/* 05A0 */ addiu  $a3, $zero, 0x1
/* 05A4 */ sw     $a3, 0xE0($s0)
/* 05A8 */ b      .L5BC
/* 05AC */ addiu  $v0, $zero, 0x4
.L5B0:
/* 05B0 */ lbu    $v0, 0x3B4($a1)
.L5B4:
/* 05B4 */ sltu   $t3, $zero, $v0
/* 05B8 */ or     $v0, $t3, $zero
.L5BC:
/* 05BC */ lw     $ra, 0x1C($sp)
/* 05C0 */ lw     $s0, 0x14($sp)
/* 05C4 */ addiu  $sp, $sp, 0x28
/* 05C8 */ jr     $ra
/* 05CC */ nop

# Starts its sequence once, then runs the state machine.
glabel SC_chieflightfo_updateFsm
/* 05D0 */ lui    $gp, 0x0
/* 05D4 */ ori    $gp, $gp, 0x0
/* 05D8 */ nop
/* 05DC */ addiu  $sp, $sp, -0x38
/* 05E0 */ sw     $s1, 0x24($sp)
/* 05E4 */ sw     $s0, 0x20($sp)
/* 05E8 */ or     $s0, $a0, $zero
/* 05EC */ or     $s1, $a1, $zero
/* 05F0 */ sw     $ra, 0x2C($sp)
/* 05F4 */ sw     $gp, 0x28($sp)
/* 05F8 */ sw     $a2, 0x40($sp)
/* 05FC */ lw     $t9, GOT_objGetPlayer($gp)
/* 0600 */ lw     $a3, 0x3F4($s1)
/* 0604 */ lw     $t6, 0x4C($s0)
/* 0608 */ sw     $a3, 0x34($sp)
/* 060C */ jalr   $t9
/* 0610 */ sw     $t6, 0x30($sp)
/* 0614 */ lw     $gp, 0x28($sp)
/* 0618 */ lw     $a3, 0x34($sp)
/* 061C */ or     $a0, $s0, $zero
/* 0620 */ lw     $t9, GOT_gDLL_baddiecontrol($gp)
/* 0624 */ addiu  $t7, $a3, 0x2
/* 0628 */ addiu  $t8, $a3, 0x4
/* 062C */ lw     $t9, 0x0($t9)
/* 0630 */ sw     $t8, 0x14($sp)
/* 0634 */ sw     $t7, 0x10($sp)
/* 0638 */ lw     $t0, 0x0($t9)
/* 063C */ or     $a1, $v0, $zero
/* 0640 */ addiu  $a2, $zero, 0x10
/* 0644 */ lw     $t9, 0x14($t0)  # gDLL_baddiecontrol[4]
/* 0648 */ jalr   $t9
/* 064C */ nop
/* 0650 */ lw     $a3, 0x34($sp)
/* 0654 */ lw     $gp, 0x28($sp)
/* 0658 */ lw     $t2, 0x40($sp)
/* 065C */ lhu    $t1, 0x4($a3)
/* 0660 */ lui    $at, 0x4F80
/* 0664 */ mtc1   $t1, $f4
/* 0668 */ bgez   $t1, .L67C
/* 066C */ cvt.s.w $f6, $f4
/* 0670 */ mtc1   $at, $f8
/* 0674 */ nop
/* 0678 */ add.s  $f6, $f6, $f8
.L67C:
/* 067C */ swc1   $f6, 0x2B8($t2)
/* 0680 */ lw     $t3, 0xE0($s0)
/* 0684 */ bnez   $t3, .L6C4
/* 0688 */ nop
/* 068C */ lw     $t5, GOT_gDLL_animseq($gp)
/* 0690 */ lw     $t4, 0x30($sp)
/* 0694 */ or     $a1, $s0, $zero
/* 0698 */ lw     $t5, 0x0($t5)
/* 069C */ addiu  $a2, $zero, -0x1
/* 06A0 */ lb     $a0, 0x2E($t4)
/* 06A4 */ lw     $t6, 0x0($t5)
/* 06A8 */ lw     $t9, 0x48($t6)  # gDLL_animseq[17]
/* 06AC */ jalr   $t9
/* 06B0 */ nop
/* 06B4 */ lw     $gp, 0x28($sp)
/* 06B8 */ addiu  $t7, $zero, 0x1
/* 06BC */ b      .L79C
/* 06C0 */ sw     $t7, 0xE0($s0)
.L6C4:
/* 06C4 */ lw     $t9, GOT_objBlinkEyes($gp)
/* 06C8 */ or     $a0, $s0, $zero
/* 06CC */ addiu  $a1, $s1, 0x3BC
/* 06D0 */ jalr   $t9
/* 06D4 */ nop
/* 06D8 */ lw     $gp, 0x28($sp)
/* 06DC */ lw     $t9, GOT_objGetPlayer($gp)
/* 06E0 */ jalr   $t9
/* 06E4 */ nop
/* 06E8 */ lw     $gp, 0x28($sp)
/* 06EC */ lw     $a1, 0x40($sp)
/* 06F0 */ lui    $a2, 0x3E2E
/* 06F4 */ lw     $t8, GOT_gDLL_baddiecontrol($gp)
/* 06F8 */ sw     $v0, 0x2C8($a1)
/* 06FC */ ori    $a2, $a2, 0x147B
/* 0700 */ lw     $t8, 0x0($t8)
/* 0704 */ or     $a0, $s0, $zero
/* 0708 */ addiu  $a3, $zero, 0x1
/* 070C */ lw     $t0, 0x0($t8)
/* 0710 */ lw     $t9, 0x2C($t0)  # gDLL_baddiecontrol[10]
/* 0714 */ jalr   $t9
/* 0718 */ nop
/* 071C */ lw     $gp, 0x28($sp)
/* 0720 */ lw     $t1, 0xC0($s0)
/* 0724 */ or     $a0, $s0, $zero
/* 0728 */ lw     $t4, GOT_gDLL_objfsa($gp)
/* 072C */ lw     $t2, GOT_bss($gp)
/* 0730 */ lw     $t3, GOT_bss($gp)
/* 0734 */ sw     $t1, 0x3AC($s1)
/* 0738 */ sw     $zero, 0xC0($s0)
/* 073C */ lw     $t4, 0x0($t4)
/* 0740 */ lw     $at, GOT_D_8008C958($gp)
/* 0744 */ addiu  $t2, $t2, %lo(bss_0)
/* 0748 */ addiu  $t3, $t3, %lo(bss_10)
/* 074C */ sw     $t3, 0x14($sp)
/* 0750 */ sw     $t2, 0x10($sp)
/* 0754 */ lw     $t5, 0x0($t4)
/* 0758 */ lwc1   $f0, 0x0($at)
/* 075C */ lw     $a1, 0x40($sp)
/* 0760 */ lw     $t9, 0x8($t5)  # gDLL_objfsa[1]
/* 0764 */ mfc1   $a2, $f0
/* 0768 */ mfc1   $a3, $f0
/* 076C */ jalr   $t9
/* 0770 */ nop
/* 0774 */ lw     $gp, 0x28($sp)
/* 0778 */ lw     $t6, 0x3AC($s1)
/* 077C */ or     $a0, $s0, $zero
/* 0780 */ lw     $t9, GOT_text($gp)
/* 0784 */ or     $a1, $s1, $zero
/* 0788 */ sw     $t6, 0xC0($s0)
/* 078C */ addiu  $t9, $t9, %lo(SC_chieflightfo_playEventSounds)
/* 0790 */ jalr   $t9
/* 0794 */ nop
/* 0798 */ lw     $gp, 0x28($sp)
.L79C:
/* 079C */ lw     $ra, 0x2C($sp)
/* 07A0 */ lw     $s0, 0x20($sp)
/* 07A4 */ lw     $s1, 0x24($sp)
/* 07A8 */ jr     $ra
/* 07AC */ addiu  $sp, $sp, 0x38

# Sounds 0x78F to 0x792 by animation events.
glabel SC_chieflightfo_playEventSounds
/* 07B0 */ lui    $gp, 0x0
/* 07B4 */ ori    $gp, $gp, 0x0
/* 07B8 */ nop
/* 07BC */ addiu  $sp, $sp, -0x38
/* 07C0 */ sw     $s1, 0x2C($sp)
/* 07C4 */ or     $s1, $a1, $zero
/* 07C8 */ sw     $ra, 0x34($sp)
/* 07CC */ sw     $gp, 0x30($sp)
/* 07D0 */ sw     $s0, 0x28($sp)
/* 07D4 */ sw     $a0, 0x38($sp)
/* 07D8 */ lw     $s0, 0x308($s1)
/* 07DC */ addiu  $at, $zero, -0x5
/* 07E0 */ andi   $t6, $s0, 0x4
/* 07E4 */ beqz   $t6, .L82C
/* 07E8 */ and    $t7, $s0, $at
/* 07EC */ lw     $t8, GOT_gDLL_amsfx($gp)
/* 07F0 */ sw     $t7, 0x308($s1)
/* 07F4 */ sw     $zero, 0x18($sp)
/* 07F8 */ lw     $t8, 0x0($t8)
/* 07FC */ sw     $zero, 0x14($sp)
/* 0800 */ sw     $zero, 0x10($sp)
/* 0804 */ lw     $t9, 0x0($t8)
/* 0808 */ lw     $a0, 0x38($sp)
/* 080C */ addiu  $a1, $zero, 0x78F
/* 0810 */ lw     $t9, 0xC($t9)  # gDLL_amsfx[2]
/* 0814 */ addiu  $a2, $zero, 0x7F
/* 0818 */ or     $a3, $zero, $zero
/* 081C */ jalr   $t9
/* 0820 */ nop
/* 0824 */ lw     $gp, 0x30($sp)
/* 0828 */ lw     $s0, 0x308($s1)
.L82C:
/* 082C */ andi   $t0, $s0, 0x2
/* 0830 */ beqz   $t0, .L87C
/* 0834 */ addiu  $at, $zero, -0x3
/* 0838 */ lw     $t2, GOT_gDLL_amsfx($gp)
/* 083C */ and    $t1, $s0, $at
/* 0840 */ sw     $t1, 0x308($s1)
/* 0844 */ lw     $t2, 0x0($t2)
/* 0848 */ sw     $zero, 0x18($sp)
/* 084C */ sw     $zero, 0x14($sp)
/* 0850 */ sw     $zero, 0x10($sp)
/* 0854 */ lw     $t3, 0x0($t2)
/* 0858 */ lw     $a0, 0x38($sp)
/* 085C */ addiu  $a1, $zero, 0x790
/* 0860 */ lw     $t9, 0xC($t3)  # gDLL_amsfx[2]
/* 0864 */ addiu  $a2, $zero, 0x7F
/* 0868 */ or     $a3, $zero, $zero
/* 086C */ jalr   $t9
/* 0870 */ nop
/* 0874 */ lw     $gp, 0x30($sp)
/* 0878 */ lw     $s0, 0x308($s1)
.L87C:
/* 087C */ andi   $t4, $s0, 0x1
/* 0880 */ beqz   $t4, .L8CC
/* 0884 */ addiu  $at, $zero, -0x2
/* 0888 */ lw     $t6, GOT_gDLL_amsfx($gp)
/* 088C */ and    $t5, $s0, $at
/* 0890 */ sw     $t5, 0x308($s1)
/* 0894 */ lw     $t6, 0x0($t6)
/* 0898 */ sw     $zero, 0x18($sp)
/* 089C */ sw     $zero, 0x14($sp)
/* 08A0 */ sw     $zero, 0x10($sp)
/* 08A4 */ lw     $t7, 0x0($t6)
/* 08A8 */ lw     $a0, 0x38($sp)
/* 08AC */ addiu  $a1, $zero, 0x791
/* 08B0 */ lw     $t9, 0xC($t7)  # gDLL_amsfx[2]
/* 08B4 */ addiu  $a2, $zero, 0x7F
/* 08B8 */ or     $a3, $zero, $zero
/* 08BC */ jalr   $t9
/* 08C0 */ nop
/* 08C4 */ lw     $gp, 0x30($sp)
/* 08C8 */ lw     $s0, 0x308($s1)
.L8CC:
/* 08CC */ andi   $t8, $s0, 0x80
/* 08D0 */ beqz   $t8, .L918
/* 08D4 */ addiu  $at, $zero, -0x81
/* 08D8 */ lw     $t1, GOT_gDLL_amsfx($gp)
/* 08DC */ and    $t0, $s0, $at
/* 08E0 */ sw     $t0, 0x308($s1)
/* 08E4 */ lw     $t1, 0x0($t1)
/* 08E8 */ sw     $zero, 0x18($sp)
/* 08EC */ sw     $zero, 0x14($sp)
/* 08F0 */ sw     $zero, 0x10($sp)
/* 08F4 */ lw     $t2, 0x0($t1)
/* 08F8 */ lw     $a0, 0x38($sp)
/* 08FC */ addiu  $a1, $zero, 0x792
/* 0900 */ lw     $t9, 0xC($t2)  # gDLL_amsfx[2]
/* 0904 */ addiu  $a2, $zero, 0x7F
/* 0908 */ or     $a3, $zero, $zero
/* 090C */ jalr   $t9
/* 0910 */ nop
/* 0914 */ lw     $gp, 0x30($sp)
.L918:
/* 0918 */ lw     $ra, 0x34($sp)
/* 091C */ lw     $s0, 0x28($sp)
/* 0920 */ lw     $s1, 0x2C($sp)
/* 0924 */ jr     $ra
/* 0928 */ addiu  $sp, $sp, 0x38

# Finds SC_levelcontrol and passes the state to its export 7.
glabel SC_chieflightfo_setLevelState
/* 092C */ lui    $gp, 0x0
/* 0930 */ ori    $gp, $gp, 0x0
/* 0934 */ nop
/* 0938 */ addiu  $sp, $sp, -0x38
/* 093C */ sw     $ra, 0x1C($sp)
/* 0940 */ sw     $gp, 0x18($sp)
/* 0944 */ sw     $a1, 0x3C($sp)
/* 0948 */ or     $a3, $a0, $zero
/* 094C */ lw     $t9, GOT_objGetList($gp)
/* 0950 */ addiu  $a0, $sp, 0x30
/* 0954 */ addiu  $a1, $sp, 0x2C
/* 0958 */ jalr   $t9
/* 095C */ sw     $a3, 0x38($sp)
/* 0960 */ lw     $a0, 0x30($sp)
/* 0964 */ lw     $t6, 0x2C($sp)
/* 0968 */ lw     $gp, 0x18($sp)
/* 096C */ lw     $a3, 0x38($sp)
/* 0970 */ slt    $at, $a0, $t6
/* 0974 */ beqz   $at, .L9E4
/* 0978 */ or     $t0, $v0, $zero
/* 097C */ sll    $a2, $a0, 2
/* 0980 */ addu   $v1, $v0, $a2
/* 0984 */ addiu  $a1, $zero, 0x282
.L988:
/* 0988 */ lw     $a0, 0x0($v1)
/* 098C */ addiu  $v1, $v1, 0x4
/* 0990 */ beql   $a3, $a0, .L9CC
/* 0994 */ lw     $a0, 0x30($sp)
/* 0998 */ lh     $t7, 0x46($a0)
/* 099C */ bne    $a1, $t7, .L9C8
/* 09A0 */ addu   $t8, $t0, $a2
/* 09A4 */ lw     $a0, 0x0($t8)
/* 09A8 */ lbu    $a1, 0x3F($sp)
/* 09AC */ lw     $t9, 0x68($a0)
/* 09B0 */ lw     $t1, 0x0($t9)
/* 09B4 */ lw     $t9, 0x20($t1)
/* 09B8 */ jalr   $t9
/* 09BC */ nop
/* 09C0 */ b      .L9E4
/* 09C4 */ lw     $gp, 0x18($sp)
.L9C8:
/* 09C8 */ lw     $a0, 0x30($sp)
.L9CC:
/* 09CC */ lw     $t2, 0x2C($sp)
/* 09D0 */ addiu  $a2, $a2, 0x4
/* 09D4 */ addiu  $a0, $a0, 0x1
/* 09D8 */ slt    $at, $a0, $t2
/* 09DC */ bnez   $at, .L988
/* 09E0 */ sw     $a0, 0x30($sp)
.L9E4:
/* 09E4 */ lw     $ra, 0x1C($sp)
/* 09E8 */ addiu  $sp, $sp, 0x38
/* 09EC */ jr     $ra
/* 09F0 */ nop

# Plays one of seven random animations and looks at the player.
glabel SC_chieflightfo_stateIdle
/* 09F4 */ lui    $gp, 0x0
/* 09F8 */ ori    $gp, $gp, 0x0
/* 09FC */ nop
/* 0A00 */ addiu  $sp, $sp, -0x30
/* 0A04 */ sw     $s0, 0x14($sp)
/* 0A08 */ or     $s0, $a1, $zero
/* 0A0C */ sw     $ra, 0x1C($sp)
/* 0A10 */ sw     $gp, 0x18($sp)
/* 0A14 */ sw     $a0, 0x30($sp)
/* 0A18 */ sw     $a2, 0x38($sp)
/* 0A1C */ lw     $t6, 0x30($sp)
/* 0A20 */ lw     $t7, 0xB8($t6)
/* 0A24 */ or     $a0, $t6, $zero
/* 0A28 */ sw     $t7, 0x2C($sp)
/* 0A2C */ lw     $t8, 0x2C8($s0)
/* 0A30 */ beqz   $t8, .LA50
/* 0A34 */ sw     $t8, 0x24($sp)
/* 0A38 */ lw     $t9, GOT_objTurnHeadTo($gp)
/* 0A3C */ or     $a1, $t8, $zero
/* 0A40 */ addiu  $a2, $t7, 0x3BC
/* 0A44 */ jalr   $t9
/* 0A48 */ addiu  $a3, $zero, 0x19
/* 0A4C */ lw     $gp, 0x18($sp)
.LA50:
/* 0A50 */ lb     $t1, 0x272($s0)
/* 0A54 */ lw     $t0, 0x2C($sp)
/* 0A58 */ bnez   $t1, .LA6C
/* 0A5C */ lw     $v1, 0x3F4($t0)
/* 0A60 */ lb     $t2, 0x33A($s0)
/* 0A64 */ beql   $t2, $zero, .LAC8
/* 0A68 */ lw     $t9, 0x2C($sp)
.LA6C:
/* 0A6C */ sb     $zero, 0x8($v1)
/* 0A70 */ lw     $t9, GOT_mathRnd($gp)
/* 0A74 */ sw     $v1, 0x28($sp)
/* 0A78 */ or     $a0, $zero, $zero
/* 0A7C */ jalr   $t9
/* 0A80 */ addiu  $a1, $zero, 0x6
/* 0A84 */ lw     $gp, 0x18($sp)
/* 0A88 */ lw     $v1, 0x28($sp)
/* 0A8C */ andi   $t3, $v0, 0xFFFF
/* 0A90 */ lw     $t5, GOT_data($gp)
/* 0A94 */ sh     $v0, 0x6($v1)
/* 0A98 */ lw     $t9, GOT_objSetAnim($gp)
/* 0A9C */ sll    $t4, $t3, 1
/* 0AA0 */ addiu  $t5, $t5, %lo(data_8)
/* 0AA4 */ addu   $t8, $t4, $t5
/* 0AA8 */ lh     $a1, 0x0($t8)
/* 0AAC */ lw     $a0, 0x30($sp)
/* 0AB0 */ addiu  $a2, $zero, 0x0
/* 0AB4 */ jalr   $t9
/* 0AB8 */ or     $a3, $zero, $zero
/* 0ABC */ lw     $gp, 0x18($sp)
/* 0AC0 */ lw     $v1, 0x28($sp)
/* 0AC4 */ lw     $t9, 0x2C($sp)
.LAC8:
/* 0AC8 */ lhu    $t6, 0x4($v1)
/* 0ACC */ lhu    $t7, 0x3E2($t9)
/* 0AD0 */ slt    $at, $t6, $t7
/* 0AD4 */ beql   $at, $zero, .LB20
/* 0AD8 */ lhu    $t5, 0x6($v1)
/* 0ADC */ lh     $t0, 0x268($s0)
/* 0AE0 */ addiu  $at, $zero, 0x1
/* 0AE4 */ beql   $t0, $at, .LB20
/* 0AE8 */ lhu    $t5, 0x6($v1)
/* 0AEC */ lhu    $t1, 0x6($v1)
/* 0AF0 */ lw     $t3, GOT_data($gp)
/* 0AF4 */ lui    $at, 0x40A0
/* 0AF8 */ sll    $t2, $t1, 2
/* 0AFC */ addiu  $t3, $t3, %lo(data_18)
/* 0B00 */ addu   $t4, $t2, $t3
/* 0B04 */ lwc1   $f4, 0x0($t4)
/* 0B08 */ mtc1   $at, $f6
/* 0B0C */ nop
/* 0B10 */ mul.s  $f8, $f4, $f6
/* 0B14 */ b      .LB38
/* 0B18 */ swc1   $f8, 0x298($s0)
/* 0B1C */ lhu    $t5, 0x6($v1)
.LB20:
/* 0B20 */ lw     $t9, GOT_data($gp)
/* 0B24 */ sll    $t8, $t5, 2
/* 0B28 */ addiu  $t9, $t9, %lo(data_18)
/* 0B2C */ addu   $t6, $t8, $t9
/* 0B30 */ lwc1   $f10, 0x0($t6)
/* 0B34 */ swc1   $f10, 0x298($s0)
.LB38:
/* 0B38 */ lw     $t7, GOT_gDLL_objfsa($gp)
/* 0B3C */ lw     $a0, 0x30($sp)
/* 0B40 */ or     $a1, $s0, $zero
/* 0B44 */ lw     $t7, 0x0($t7)
/* 0B48 */ lw     $a2, 0x38($sp)
/* 0B4C */ or     $a3, $zero, $zero
/* 0B50 */ lw     $t0, 0x0($t7)
/* 0B54 */ lw     $t9, 0x20($t0)  # gDLL_objfsa[7]
/* 0B58 */ jalr   $t9
/* 0B5C */ nop
/* 0B60 */ lw     $gp, 0x18($sp)
/* 0B64 */ or     $v0, $zero, $zero
/* 0B68 */ lw     $ra, 0x1C($sp)
/* 0B6C */ lw     $s0, 0x14($sp)
/* 0B70 */ addiu  $sp, $sp, 0x30
/* 0B74 */ jr     $ra
/* 0B78 */ nop

# Turns to the player (animations 0x10 and 0x11).
glabel SC_chieflightfo_stateTurn
/* 0B7C */ lui    $gp, 0x0
/* 0B80 */ ori    $gp, $gp, 0x0
/* 0B84 */ nop
/* 0B88 */ addiu  $sp, $sp, -0x40
/* 0B8C */ sw     $s1, 0x1C($sp)
/* 0B90 */ sw     $s0, 0x18($sp)
/* 0B94 */ or     $s0, $a1, $zero
/* 0B98 */ or     $s1, $a0, $zero
/* 0B9C */ sw     $ra, 0x24($sp)
/* 0BA0 */ sw     $gp, 0x20($sp)
/* 0BA4 */ sw     $a2, 0x48($sp)
/* 0BA8 */ lw     $t6, 0x2C8($s0)
/* 0BAC */ lw     $v0, 0xB8($s1)
/* 0BB0 */ or     $a0, $s1, $zero
/* 0BB4 */ beqz   $t6, .LBDC
/* 0BB8 */ sw     $t6, 0x2C($sp)
/* 0BBC */ lw     $t9, GOT_objTurnHeadTo($gp)
/* 0BC0 */ or     $a1, $t6, $zero
/* 0BC4 */ addiu  $a2, $v0, 0x3BC
/* 0BC8 */ addiu  $a3, $zero, 0x19
/* 0BCC */ jalr   $t9
/* 0BD0 */ sw     $v0, 0x3C($sp)
/* 0BD4 */ lw     $gp, 0x20($sp)
/* 0BD8 */ lw     $v0, 0x3C($sp)
.LBDC:
/* 0BDC */ lw     $v1, 0x3F4($v0)
/* 0BE0 */ lhu    $a0, 0x2($v1)
/* 0BE4 */ sh     $a0, 0x36($sp)
/* 0BE8 */ lb     $t8, 0x272($s0)
/* 0BEC */ slti   $at, $a0, 0x7FFF
/* 0BF0 */ bnez   $t8, .LC04
/* 0BF4 */ nop
/* 0BF8 */ lb     $t9, 0x33A($s0)
/* 0BFC */ beql   $t9, $zero, .LC4C
/* 0C00 */ lh     $t0, 0x36($sp)
.LC04:
/* 0C04 */ beqz   $at, .LC2C
/* 0C08 */ sb     $zero, 0x8($v1)
/* 0C0C */ lw     $t9, GOT_objSetAnim($gp)
/* 0C10 */ or     $a0, $s1, $zero
/* 0C14 */ addiu  $a1, $zero, 0x11
/* 0C18 */ addiu  $a2, $zero, 0x0
/* 0C1C */ jalr   $t9
/* 0C20 */ or     $a3, $zero, $zero
/* 0C24 */ b      .LC48
/* 0C28 */ lw     $gp, 0x20($sp)
.LC2C:
/* 0C2C */ lw     $t9, GOT_objSetAnim($gp)
/* 0C30 */ or     $a0, $s1, $zero
/* 0C34 */ addiu  $a1, $zero, 0x10
/* 0C38 */ addiu  $a2, $zero, 0x0
/* 0C3C */ jalr   $t9
/* 0C40 */ or     $a3, $zero, $zero
/* 0C44 */ lw     $gp, 0x20($sp)
.LC48:
/* 0C48 */ lh     $t0, 0x36($sp)
.LC4C:
/* 0C4C */ mtc1   $zero, $f6
/* 0C50 */ mtc1   $t0, $f4
/* 0C54 */ nop
/* 0C58 */ cvt.s.w $f0, $f4
/* 0C5C */ c.lt.s $f0, $f6
/* 0C60 */ nop
/* 0C64 */ bc1fl  .LC78
/* 0C68 */ mov.s  $f2, $f0
/* 0C6C */ b      .LC78
/* 0C70 */ neg.s  $f2, $f0
/* 0C74 */ mov.s  $f2, $f0
.LC78:
/* 0C78 */ lw     $at, GOT_ro($gp)
/* 0C7C */ lwc1   $f12, %lo(ro_0)($at)
/* 0C80 */ lw     $at, GOT_ro($gp)
/* 0C84 */ lwc1   $f8, %lo(ro_4)($at)
/* 0C88 */ lw     $at, GOT_ro($gp)
/* 0C8C */ div.s  $f10, $f2, $f8
/* 0C90 */ lwc1   $f16, %lo(ro_8)($at)
/* 0C94 */ mul.s  $f0, $f10, $f16
/* 0C98 */ c.lt.s $f0, $f12
/* 0C9C */ swc1   $f0, 0x298($s0)
/* 0CA0 */ bc1f   .LCAC
/* 0CA4 */ nop
/* 0CA8 */ swc1   $f12, 0x298($s0)
.LCAC:
/* 0CAC */ lw     $t1, GOT_gDLL_objfsa($gp)
/* 0CB0 */ or     $a0, $s1, $zero
/* 0CB4 */ or     $a1, $s0, $zero
/* 0CB8 */ lw     $t1, 0x0($t1)
/* 0CBC */ lw     $a2, 0x48($sp)
/* 0CC0 */ addiu  $a3, $zero, 0x8
/* 0CC4 */ lw     $t2, 0x0($t1)
/* 0CC8 */ lw     $t9, 0x30($t2)  # gDLL_objfsa[11]
/* 0CCC */ jalr   $t9
/* 0CD0 */ nop
/* 0CD4 */ lw     $gp, 0x20($sp)
/* 0CD8 */ or     $a0, $s1, $zero
/* 0CDC */ or     $a1, $s0, $zero
/* 0CE0 */ lw     $t3, GOT_gDLL_objfsa($gp)
/* 0CE4 */ lw     $a2, 0x48($sp)
/* 0CE8 */ or     $a3, $zero, $zero
/* 0CEC */ lw     $t3, 0x0($t3)
/* 0CF0 */ lw     $t4, 0x0($t3)
/* 0CF4 */ lw     $t9, 0x20($t4)  # gDLL_objfsa[7]
/* 0CF8 */ jalr   $t9
/* 0CFC */ nop
/* 0D00 */ lw     $gp, 0x20($sp)
/* 0D04 */ or     $v0, $zero, $zero
/* 0D08 */ lw     $ra, 0x24($sp)
/* 0D0C */ lw     $s0, 0x18($sp)
/* 0D10 */ lw     $s1, 0x1C($sp)
/* 0D14 */ jr     $ra
/* 0D18 */ addiu  $sp, $sp, 0x40

# Runs from the player and turns away from walls.
glabel SC_chieflightfo_stateFlee
/* 0D1C */ lui    $gp, 0x0
/* 0D20 */ ori    $gp, $gp, 0x0
/* 0D24 */ nop
/* 0D28 */ addiu  $sp, $sp, -0x28
/* 0D2C */ lw     $at, GOT_ro($gp)
/* 0D30 */ sw     $s0, 0x14($sp)
/* 0D34 */ or     $s0, $a1, $zero
/* 0D38 */ sw     $ra, 0x1C($sp)
/* 0D3C */ sw     $gp, 0x18($sp)
/* 0D40 */ sw     $a2, 0x30($sp)
/* 0D44 */ lwc1   $f0, %lo(ro_C)($at)
/* 0D48 */ lw     $v0, 0xB8($a0)
/* 0D4C */ lui    $at, 0x4F80
/* 0D50 */ lw     $t0, 0x3F4($v0)
/* 0D54 */ lhu    $t6, 0x4($t0)
/* 0D58 */ mtc1   $t6, $f4
/* 0D5C */ bgez   $t6, .LD70
/* 0D60 */ cvt.s.w $f6, $f4
/* 0D64 */ mtc1   $at, $f8
/* 0D68 */ nop
/* 0D6C */ add.s  $f6, $f6, $f8
.LD70:
/* 0D70 */ lhu    $t7, 0x3E2($v0)
/* 0D74 */ lui    $at, 0x4F80
/* 0D78 */ mtc1   $t7, $f10
/* 0D7C */ bgez   $t7, .LD90
/* 0D80 */ cvt.s.w $f16, $f10
/* 0D84 */ mtc1   $at, $f18
/* 0D88 */ nop
/* 0D8C */ add.s  $f16, $f16, $f18
.LD90:
/* 0D90 */ div.s  $f4, $f6, $f16
/* 0D94 */ lui    $at, 0x3F80
/* 0D98 */ mtc1   $at, $f8
/* 0D9C */ lw     $at, GOT_ro($gp)
/* 0DA0 */ lwc1   $f18, %lo(ro_10)($at)
/* 0DA4 */ sub.s  $f10, $f8, $f4
/* 0DA8 */ mul.s  $f6, $f10, $f18
/* 0DAC */ swc1   $f6, 0x298($s0)
/* 0DB0 */ lwc1   $f16, 0x298($s0)
/* 0DB4 */ c.lt.s $f16, $f0
/* 0DB8 */ nop
/* 0DBC */ bc1fl  .LDCC
/* 0DC0 */ lb     $t8, 0x272($s0)
/* 0DC4 */ swc1   $f0, 0x298($s0)
/* 0DC8 */ lb     $t8, 0x272($s0)
.LDCC:
/* 0DCC */ bnel   $t8, $zero, .LDE4
/* 0DD0 */ lbu    $v0, 0x8($t0)
/* 0DD4 */ lb     $t9, 0x33A($s0)
/* 0DD8 */ beql   $t9, $zero, .LF08
/* 0DDC */ lbu    $t8, 0x8($t0)
/* 0DE0 */ lbu    $v0, 0x8($t0)
.LDE4:
/* 0DE4 */ beqz   $v0, .LDF4
/* 0DE8 */ addiu  $t1, $v0, -0x1
/* 0DEC */ b      .LE94
/* 0DF0 */ sb     $t1, 0x8($t0)
.LDF4:
/* 0DF4 */ lw     $t2, GOT_gDLL_baddiecontrol($gp)
/* 0DF8 */ sw     $a0, 0x28($sp)
/* 0DFC */ sw     $t0, 0x20($sp)
/* 0E00 */ lw     $t2, 0x0($t2)
/* 0E04 */ or     $a1, $s0, $zero
/* 0E08 */ lui    $a2, 0x4248
/* 0E0C */ lw     $t3, 0x0($t2)
/* 0E10 */ lw     $t9, 0x18($t3)  # gDLL_baddiecontrol[5]
/* 0E14 */ jalr   $t9
/* 0E18 */ nop
/* 0E1C */ andi   $t4, $v0, 0x1
/* 0E20 */ lw     $gp, 0x18($sp)
/* 0E24 */ lw     $a0, 0x28($sp)
/* 0E28 */ lw     $t0, 0x20($sp)
/* 0E2C */ bnez   $t4, .LE94
/* 0E30 */ or     $v1, $v0, $zero
/* 0E34 */ andi   $t5, $v0, 0x4
/* 0E38 */ beqz   $t5, .LE58
/* 0E3C */ andi   $t1, $v1, 0x2
/* 0E40 */ lh     $t6, 0x0($a0)
/* 0E44 */ addiu  $t8, $zero, 0x3
/* 0E48 */ addiu  $t7, $t6, 0x7FF8
/* 0E4C */ sh     $t7, 0x0($a0)
/* 0E50 */ b      .LE94
/* 0E54 */ sb     $t8, 0x8($t0)
.LE58:
/* 0E58 */ beqz   $t1, .LE78
/* 0E5C */ andi   $t4, $v1, 0x8
/* 0E60 */ lh     $t2, 0x0($a0)
/* 0E64 */ addiu  $t9, $zero, 0x3
/* 0E68 */ addiu  $t3, $t2, -0x3FFC
/* 0E6C */ sh     $t3, 0x0($a0)
/* 0E70 */ b      .LE94
/* 0E74 */ sb     $t9, 0x8($t0)
.LE78:
/* 0E78 */ beqz   $t4, .LE94
/* 0E7C */ nop
/* 0E80 */ lh     $t5, 0x0($a0)
/* 0E84 */ addiu  $t7, $zero, 0x3
/* 0E88 */ addiu  $t6, $t5, 0x3FFC
/* 0E8C */ sh     $t6, 0x0($a0)
/* 0E90 */ sb     $t7, 0x8($t0)
.LE94:
/* 0E94 */ lw     $at, GOT_ro($gp)
/* 0E98 */ lwc1   $f4, 0x298($s0)
/* 0E9C */ or     $a3, $zero, $zero
/* 0EA0 */ lwc1   $f8, %lo(ro_14)($at)
/* 0EA4 */ addiu  $a1, $zero, 0x10F
/* 0EA8 */ addiu  $a2, $zero, 0x0
/* 0EAC */ c.lt.s $f8, $f4
/* 0EB0 */ nop
/* 0EB4 */ bc1f   .LEE4
/* 0EB8 */ nop
/* 0EBC */ lw     $t9, GOT_objSetAnim($gp)
/* 0EC0 */ addiu  $a1, $zero, 0x110
/* 0EC4 */ addiu  $a2, $zero, 0x0
/* 0EC8 */ sw     $a0, 0x28($sp)
/* 0ECC */ jalr   $t9
/* 0ED0 */ sw     $t0, 0x20($sp)
/* 0ED4 */ lw     $gp, 0x18($sp)
/* 0ED8 */ lw     $a0, 0x28($sp)
/* 0EDC */ b      .LF04
/* 0EE0 */ lw     $t0, 0x20($sp)
.LEE4:
/* 0EE4 */ lw     $t9, GOT_objSetAnim($gp)
/* 0EE8 */ or     $a3, $zero, $zero
/* 0EEC */ sw     $a0, 0x28($sp)
/* 0EF0 */ jalr   $t9
/* 0EF4 */ sw     $t0, 0x20($sp)
/* 0EF8 */ lw     $gp, 0x18($sp)
/* 0EFC */ lw     $a0, 0x28($sp)
/* 0F00 */ lw     $t0, 0x20($sp)
.LF04:
/* 0F04 */ lbu    $t8, 0x8($t0)
.LF08:
/* 0F08 */ bnez   $t8, .LF54
/* 0F0C */ nop
/* 0F10 */ lhu    $t1, 0x2($t0)
/* 0F14 */ lw     $at, GOT_D_8008C958($gp)
/* 0F18 */ lh     $t6, 0x0($a0)
/* 0F1C */ addiu  $t2, $t1, -0x7FFF
/* 0F20 */ mtc1   $t2, $f10
/* 0F24 */ lwc1   $f6, 0x0($at)
/* 0F28 */ lui    $at, 0x3E80
/* 0F2C */ cvt.s.w $f18, $f10
/* 0F30 */ mtc1   $at, $f8
/* 0F34 */ mul.s  $f16, $f18, $f6
/* 0F38 */ nop
/* 0F3C */ mul.s  $f4, $f16, $f8
/* 0F40 */ trunc.w.s $f10, $f4
/* 0F44 */ mfc1   $t5, $f10
/* 0F48 */ nop
/* 0F4C */ addu   $t7, $t6, $t5
/* 0F50 */ sh     $t7, 0x0($a0)
.LF54:
/* 0F54 */ lw     $t8, GOT_gDLL_objfsa($gp)
/* 0F58 */ or     $a1, $s0, $zero
/* 0F5C */ lw     $a2, 0x30($sp)
/* 0F60 */ lw     $t8, 0x0($t8)
/* 0F64 */ addiu  $a3, $zero, 0x1
/* 0F68 */ lw     $t1, 0x0($t8)
/* 0F6C */ lw     $t9, 0x20($t1)  # gDLL_objfsa[7]
/* 0F70 */ jalr   $t9
/* 0F74 */ nop
/* 0F78 */ lw     $gp, 0x18($sp)
/* 0F7C */ or     $v0, $zero, $zero
/* 0F80 */ lw     $ra, 0x1C($sp)
/* 0F84 */ lw     $s0, 0x14($sp)
/* 0F88 */ addiu  $sp, $sp, 0x28
/* 0F8C */ jr     $ra
/* 0F90 */ nop

# Idle, turn or flee by the distance; bit 0x61C leads to logicTalk.
glabel SC_chieflightfo_logicAvoidPlayer
/* 0F94 */ lui    $gp, 0x0
/* 0F98 */ ori    $gp, $gp, 0x0
/* 0F9C */ nop
/* 0FA0 */ addiu  $sp, $sp, -0x28
/* 0FA4 */ sw     $ra, 0x1C($sp)
/* 0FA8 */ sw     $gp, 0x18($sp)
/* 0FAC */ sw     $a2, 0x30($sp)
/* 0FB0 */ or     $a3, $a0, $zero
/* 0FB4 */ lw     $t6, 0x2C8($a1)
/* 0FB8 */ lw     $a2, 0xB8($a3)
/* 0FBC */ beql   $t6, $zero, .L10F0
/* 0FC0 */ or     $v0, $zero, $zero
/* 0FC4 */ lb     $t7, 0x273($a1)
/* 0FC8 */ addiu  $a0, $zero, 0x61C
/* 0FCC */ bnel   $t7, $zero, .LFE4
/* 0FD0 */ lw     $v1, 0x3F4($a2)
/* 0FD4 */ lb     $t8, 0x33A($a1)
/* 0FD8 */ beql   $t8, $zero, .L10F0
/* 0FDC */ or     $v0, $zero, $zero
/* 0FE0 */ lw     $v1, 0x3F4($a2)
.LFE4:
/* 0FE4 */ lw     $t9, GOT_bitTableGet($gp)
/* 0FE8 */ sw     $a3, 0x28($sp)
/* 0FEC */ sw     $a2, 0x24($sp)
/* 0FF0 */ sw     $a1, 0x2C($sp)
/* 0FF4 */ jalr   $t9
/* 0FF8 */ sw     $v1, 0x20($sp)
/* 0FFC */ lw     $gp, 0x18($sp)
/* 1000 */ lw     $v1, 0x20($sp)
/* 1004 */ lw     $a1, 0x2C($sp)
/* 1008 */ lw     $a2, 0x24($sp)
/* 100C */ beqz   $v0, .L101C
/* 1010 */ lw     $a3, 0x28($sp)
/* 1014 */ b      .L10F0
/* 1018 */ addiu  $v0, $zero, 0x2
.L101C:
/* 101C */ lhu    $t9, 0x4($v1)
/* 1020 */ lhu    $t0, 0x3E2($a2)
/* 1024 */ slt    $at, $t9, $t0
/* 1028 */ beql   $at, $zero, .L105C
/* 102C */ lh     $v0, 0x2($v1)
/* 1030 */ lw     $t1, GOT_gDLL_objfsa($gp)
/* 1034 */ or     $a0, $a3, $zero
/* 1038 */ addiu  $a2, $zero, 0x2
/* 103C */ lw     $t1, 0x0($t1)
/* 1040 */ lw     $t2, 0x0($t1)
/* 1044 */ lw     $t9, 0x14($t2)  # gDLL_objfsa[4]
/* 1048 */ jalr   $t9
/* 104C */ nop
/* 1050 */ b      .L10EC
/* 1054 */ lw     $gp, 0x18($sp)
/* 1058 */ lh     $v0, 0x2($v1)
.L105C:
/* 105C */ mtc1   $zero, $f6
/* 1060 */ mtc1   $v0, $f4
/* 1064 */ nop
/* 1068 */ cvt.s.w $f0, $f4
/* 106C */ c.lt.s $f0, $f6
/* 1070 */ nop
/* 1074 */ bc1fl  .L1088
/* 1078 */ mov.s  $f2, $f0
/* 107C */ b      .L1088
/* 1080 */ neg.s  $f2, $f0
/* 1084 */ mov.s  $f2, $f0
.L1088:
/* 1088 */ lw     $at, GOT_ro($gp)
/* 108C */ lwc1   $f8, %lo(ro_18)($at)
/* 1090 */ c.lt.s $f2, $f8
/* 1094 */ nop
/* 1098 */ bc1f   .L10C8
/* 109C */ nop
/* 10A0 */ lw     $t3, GOT_gDLL_objfsa($gp)
/* 10A4 */ or     $a0, $a3, $zero
/* 10A8 */ or     $a2, $zero, $zero
/* 10AC */ lw     $t3, 0x0($t3)
/* 10B0 */ lw     $t4, 0x0($t3)
/* 10B4 */ lw     $t9, 0x14($t4)  # gDLL_objfsa[4]
/* 10B8 */ jalr   $t9
/* 10BC */ nop
/* 10C0 */ b      .L10EC
/* 10C4 */ lw     $gp, 0x18($sp)
.L10C8:
/* 10C8 */ lw     $t5, GOT_gDLL_objfsa($gp)
/* 10CC */ or     $a0, $a3, $zero
/* 10D0 */ addiu  $a2, $zero, 0x1
/* 10D4 */ lw     $t5, 0x0($t5)
/* 10D8 */ lw     $t6, 0x0($t5)
/* 10DC */ lw     $t9, 0x14($t6)  # gDLL_objfsa[4]
/* 10E0 */ jalr   $t9
/* 10E4 */ nop
/* 10E8 */ lw     $gp, 0x18($sp)
.L10EC:
/* 10EC */ or     $v0, $zero, $zero
.L10F0:
/* 10F0 */ lw     $ra, 0x1C($sp)
/* 10F4 */ addiu  $sp, $sp, 0x28
/* 10F8 */ jr     $ra
/* 10FC */ nop

# When activated plays sequence 1, or 2 once bit 0x7CF is set.
glabel SC_chieflightfo_logicTalk
/* 1100 */ lui    $gp, 0x0
/* 1104 */ ori    $gp, $gp, 0x0
/* 1108 */ nop
/* 110C */ addiu  $sp, $sp, -0x30
/* 1110 */ sw     $ra, 0x1C($sp)
/* 1114 */ sw     $gp, 0x18($sp)
/* 1118 */ sw     $a0, 0x30($sp)
/* 111C */ sw     $a2, 0x38($sp)
/* 1120 */ or     $a3, $a1, $zero
/* 1124 */ lw     $t7, 0x2C8($a3)
/* 1128 */ lw     $t6, 0x30($sp)
/* 112C */ beqz   $t7, .L12D4
/* 1130 */ lw     $a2, 0xB8($t6)
/* 1134 */ lw     $v0, 0x3F4($a2)
/* 1138 */ lh     $v1, 0x2($v0)
/* 113C */ bgez   $v1, .L1154
/* 1140 */ andi   $v0, $v1, 0xFFFF
/* 1144 */ negu   $v0, $v1
/* 1148 */ andi   $t8, $v0, 0xFFFF
/* 114C */ b      .L1154
/* 1150 */ or     $v0, $t8, $zero
.L1154:
/* 1154 */ slti   $at, $v0, 0x1770
/* 1158 */ sw     $v0, 0x20($sp)
/* 115C */ sw     $a3, 0x34($sp)
/* 1160 */ beqz   $at, .L1254
/* 1164 */ or     $t9, $v0, $zero
/* 1168 */ lw     $t0, 0x30($sp)
/* 116C */ sw     $a3, 0x34($sp)
/* 1170 */ or     $a0, $zero, $zero
/* 1174 */ lbu    $t1, 0xAF($t0)
/* 1178 */ andi   $t2, $t1, 0x1
/* 117C */ beql   $t2, $zero, .L1258
/* 1180 */ lw     $a3, 0x34($sp)
/* 1184 */ lw     $t9, GOT_joyMaskButtons($gp)
/* 1188 */ ori    $a1, $zero, 0x8000
/* 118C */ sw     $a2, 0x2C($sp)
/* 1190 */ jalr   $t9
/* 1194 */ sw     $a3, 0x34($sp)
/* 1198 */ lw     $gp, 0x18($sp)
/* 119C */ addiu  $a0, $zero, 0x61C
/* 11A0 */ lw     $t9, GOT_bitTableGet($gp)
/* 11A4 */ jalr   $t9
/* 11A8 */ nop
/* 11AC */ bnez   $v0, .L1254
/* 11B0 */ lw     $gp, 0x18($sp)
/* 11B4 */ lw     $t9, GOT_timerIsFinished($gp)
/* 11B8 */ jalr   $t9
/* 11BC */ nop
/* 11C0 */ beqz   $v0, .L1254
/* 11C4 */ lw     $gp, 0x18($sp)
/* 11C8 */ lw     $t9, GOT_bitTableGet($gp)
/* 11CC */ addiu  $a0, $zero, 0x7CF
/* 11D0 */ jalr   $t9
/* 11D4 */ nop
/* 11D8 */ beqz   $v0, .L121C
/* 11DC */ lw     $gp, 0x18($sp)
/* 11E0 */ lw     $t3, GOT_gDLL_animseq($gp)
/* 11E4 */ addiu  $a0, $zero, 0x2
/* 11E8 */ lw     $a1, 0x30($sp)
/* 11EC */ lw     $t3, 0x0($t3)
/* 11F0 */ addiu  $a2, $zero, -0x1
/* 11F4 */ lw     $t4, 0x0($t3)
/* 11F8 */ lw     $t9, 0x48($t4)  # gDLL_animseq[17]
/* 11FC */ jalr   $t9
/* 1200 */ nop
/* 1204 */ lw     $v1, 0x2C($sp)
/* 1208 */ lw     $gp, 0x18($sp)
/* 120C */ lbu    $t5, 0x3B0($v1)
/* 1210 */ ori    $t6, $t5, 0x4
/* 1214 */ b      .L1254
/* 1218 */ sb     $t6, 0x3B0($v1)
.L121C:
/* 121C */ lw     $t7, GOT_gDLL_animseq($gp)
/* 1220 */ addiu  $a0, $zero, 0x1
/* 1224 */ lw     $a1, 0x30($sp)
/* 1228 */ lw     $t7, 0x0($t7)
/* 122C */ addiu  $a2, $zero, -0x1
/* 1230 */ lw     $t8, 0x0($t7)
/* 1234 */ lw     $t9, 0x48($t8)  # gDLL_animseq[17]
/* 1238 */ jalr   $t9
/* 123C */ nop
/* 1240 */ lw     $v1, 0x2C($sp)
/* 1244 */ lw     $gp, 0x18($sp)
/* 1248 */ lbu    $t0, 0x3B0($v1)
/* 124C */ ori    $t1, $t0, 0x1
/* 1250 */ sb     $t1, 0x3B0($v1)
.L1254:
/* 1254 */ lw     $a3, 0x34($sp)
.L1258:
/* 1258 */ lw     $t4, 0x20($sp)
/* 125C */ lb     $t2, 0x273($a3)
/* 1260 */ slti   $at, $t4, 0x222
/* 1264 */ bnez   $t2, .L1278
/* 1268 */ nop
/* 126C */ lb     $t3, 0x33A($a3)
/* 1270 */ beql   $t3, $zero, .L12D8
/* 1274 */ or     $v0, $zero, $zero
.L1278:
/* 1278 */ beqz   $at, .L12AC
/* 127C */ nop
/* 1280 */ lw     $t5, GOT_gDLL_objfsa($gp)
/* 1284 */ lw     $a0, 0x30($sp)
/* 1288 */ or     $a1, $a3, $zero
/* 128C */ lw     $t5, 0x0($t5)
/* 1290 */ or     $a2, $zero, $zero
/* 1294 */ lw     $t6, 0x0($t5)
/* 1298 */ lw     $t9, 0x14($t6)  # gDLL_objfsa[4]
/* 129C */ jalr   $t9
/* 12A0 */ nop
/* 12A4 */ b      .L12D4
/* 12A8 */ lw     $gp, 0x18($sp)
.L12AC:
/* 12AC */ lw     $t7, GOT_gDLL_objfsa($gp)
/* 12B0 */ lw     $a0, 0x30($sp)
/* 12B4 */ or     $a1, $a3, $zero
/* 12B8 */ lw     $t7, 0x0($t7)
/* 12BC */ addiu  $a2, $zero, 0x1
/* 12C0 */ lw     $t8, 0x0($t7)
/* 12C4 */ lw     $t9, 0x14($t8)  # gDLL_objfsa[4]
/* 12C8 */ jalr   $t9
/* 12CC */ nop
/* 12D0 */ lw     $gp, 0x18($sp)
.L12D4:
/* 12D4 */ or     $v0, $zero, $zero
.L12D8:
/* 12D8 */ lw     $ra, 0x1C($sp)
/* 12DC */ addiu  $sp, $sp, 0x30
/* 12E0 */ jr     $ra
/* 12E4 */ nop
/* 12E8 */ nop
/* 12EC */ nop

dll_rodata
ro_0:
    .word 0x3C23D70A  # 0.01f
ro_4:
    .word 0x46FFFE00  # 32767f
ro_8:
    .word 0x3DCCCCCD  # 0.1f
ro_C:
    .word 0x3C23D70A  # 0.01f
ro_10:
    .word 0x3D23D70A  # 0.04f
ro_14:
    .word 0x3CA3D70A  # 0.02f
ro_18:
    .word 0x44088000  # 546f
    .word 0x00000000

dll_data
data_0:
    .word 0x00000002
    .word 0x00000003
data_8:
    .word 0x000A000B
    .word 0x000C0000
    .word 0x000B000A
    .word 0x000A0000
data_18:
    .word 0x3C23D70A  # 0.01f
    .word 0x3C23D70A  # 0.01f
    .word 0x3BA3D70A  # 0.005f
    .word 0x3B449BA6  # 0.003f
    .word 0x3C23D70A  # 0.01f
    .word 0x3C23D70A  # 0.01f
    .word 0x3C23D70A  # 0.01f
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000

dll_bss
bss_0: .space 0x10
bss_10: .space 0x10
