# DLL 517 (id 0x8134): SC_babylightfoo (objects: SC_babylightfoo)
# text 0x940, rodata 0x10, data 0x40, bss 0x10
.include "dll.inc"

dll_header 7, 1, 1
dll_ctor   SC_babylightfoo_ctor
dll_dtor   SC_babylightfoo_dtor
dll_export SC_babylightfoo_setup  # 0
dll_export SC_babylightfoo_control  # 1
dll_export SC_babylightfoo_update  # 2
dll_export SC_babylightfoo_print  # 3
dll_export SC_babylightfoo_free  # 4
dll_export SC_babylightfoo_getModelFlags  # 5
dll_export SC_babylightfoo_getStateSize  # 6
dll_header_end

dll_got
got_import gDLL_baddiecontrol, 0x10
got_import mathRnd, 0x14
got_import objDrawModel, 0x18
got_import objRemoveFromGroup, 0x1C
got_import objGetPlayer, 0x20
got_import objBlinkEyes, 0x24
got_import D_8008C958, 0x28
got_import gDLL_objfsa, 0x2C
got_import objTurnHeadTo, 0x30
got_import objSetAnim, 0x34
got_import joyMaskButtons, 0x38
got_import gDLL_animseq, 0x3C
dll_gp_relocs
    .word SC_babylightfoo_initStates
    .word SC_babylightfoo_ctor
    .word SC_babylightfoo_setup
    .word SC_babylightfoo_control
    .word SC_babylightfoo_print
    .word SC_babylightfoo_free
    .word SC_babylightfoo_updateFsm
    .word SC_babylightfoo_stateIdle
    .word SC_babylightfoo_stateTurn
    .word SC_babylightfoo_logicTalk
dll_data_relocs
dll_got_end

dll_text

# Fills the tables of two animation states and one logic state.
glabel SC_babylightfoo_initStates
/* 0000 */ lui    $gp, 0x0
/* 0004 */ ori    $gp, $gp, 0x0
/* 0008 */ nop
/* 000C */ lw     $v0, GOT_bss($gp)
/* 0010 */ addiu  $v0, $v0, %lo(bss_0)
/* 0014 */ lw     $t6, GOT_text($gp)
/* 0018 */ lw     $t7, GOT_text($gp)
/* 001C */ lw     $t8, GOT_text($gp)
/* 0020 */ lw     $at, GOT_bss($gp)
/* 0024 */ addiu  $t6, $t6, %lo(SC_babylightfoo_stateIdle)
/* 0028 */ addiu  $t7, $t7, %lo(SC_babylightfoo_stateTurn)
/* 002C */ sw     $t6, 0x0($v0)
/* 0030 */ sw     $t7, 0x4($v0)
/* 0034 */ addiu  $t8, $t8, %lo(SC_babylightfoo_logicTalk)
/* 0038 */ sw     $t8, %lo(bss_8)($at)
/* 003C */ jr     $ra
/* 0040 */ nop

glabel SC_babylightfoo_ctor
/* 0044 */ lui    $gp, 0x0
/* 0048 */ ori    $gp, $gp, 0x0
/* 004C */ nop
/* 0050 */ addiu  $sp, $sp, -0x20
/* 0054 */ sw     $ra, 0x1C($sp)
/* 0058 */ sw     $gp, 0x18($sp)
/* 005C */ sw     $a0, 0x20($sp)
/* 0060 */ lw     $t9, GOT_text($gp)
/* 0064 */ addiu  $t9, $t9, %lo(SC_babylightfoo_initStates)
/* 0068 */ jalr   $t9
/* 006C */ nop
/* 0070 */ lw     $gp, 0x18($sp)
/* 0074 */ lw     $ra, 0x1C($sp)
/* 0078 */ addiu  $sp, $sp, 0x20
/* 007C */ jr     $ra
/* 0080 */ nop

glabel SC_babylightfoo_dtor
/* 0084 */ sw     $a0, 0x0($sp)
/* 0088 */ jr     $ra
/* 008C */ nop

# export 0
glabel SC_babylightfoo_setup
/* 0090 */ lui    $gp, 0x0
/* 0094 */ ori    $gp, $gp, 0x0
/* 0098 */ nop
/* 009C */ addiu  $sp, $sp, -0x40
/* 00A0 */ sw     $s1, 0x2C($sp)
/* 00A4 */ or     $s1, $a0, $zero
/* 00A8 */ sw     $ra, 0x34($sp)
/* 00AC */ sw     $gp, 0x30($sp)
/* 00B0 */ sw     $s0, 0x28($sp)
/* 00B4 */ lw     $s0, 0xB8($s1)
/* 00B8 */ beqz   $a2, .LC4
/* 00BC */ addiu  $v0, $zero, 0x16
/* 00C0 */ addiu  $v0, $zero, 0x17
.LC4:
/* 00C4 */ lw     $t8, GOT_gDLL_baddiecontrol($gp)
/* 00C8 */ lui    $at, 0x41A0
/* 00CC */ mtc1   $at, $f4
/* 00D0 */ lw     $t8, 0x0($t8)
/* 00D4 */ addiu  $t6, $zero, 0x1
/* 00D8 */ addiu  $t7, $zero, 0x108
/* 00DC */ sw     $t7, 0x14($sp)
/* 00E0 */ sw     $t6, 0x10($sp)
/* 00E4 */ sw     $v0, 0x18($sp)
/* 00E8 */ swc1   $f4, 0x1C($sp)
/* 00EC */ lw     $t9, 0x0($t8)
/* 00F0 */ or     $a0, $s1, $zero
/* 00F4 */ or     $a2, $s0, $zero
/* 00F8 */ lw     $t9, 0x58($t9)  # gDLL_baddiecontrol[21]
/* 00FC */ addiu  $a3, $zero, 0x2
/* 0100 */ jalr   $t9
/* 0104 */ nop
/* 0108 */ lw     $gp, 0x30($sp)
/* 010C */ or     $a0, $zero, $zero
/* 0110 */ addiu  $a1, $zero, 0x1
/* 0114 */ lw     $t0, GOT_text($gp)
/* 0118 */ addiu  $t0, $t0, %lo(SC_babylightfoo_seqCallback)
/* 011C */ sw     $t0, 0xBC($s1)
/* 0120 */ sh     $zero, 0x26C($s0)
/* 0124 */ sh     $zero, 0x268($s0)
/* 0128 */ lw     $t9, GOT_mathRnd($gp)
/* 012C */ lw     $t1, 0x3F4($s0)
/* 0130 */ jalr   $t9
/* 0134 */ sw     $t1, 0x38($sp)
/* 0138 */ lw     $t2, 0x38($sp)
/* 013C */ lw     $gp, 0x30($sp)
/* 0140 */ addiu  $t3, $zero, 0x64
/* 0144 */ sb     $v0, 0x8($t2)
/* 0148 */ lw     $v1, 0x64($s1)
/* 014C */ beql   $v1, $zero, .L168
/* 0150 */ lw     $ra, 0x34($sp)
/* 0154 */ sb     $t3, 0x3A($v1)
/* 0158 */ lw     $t5, 0x64($s1)
/* 015C */ addiu  $t4, $zero, 0x96
/* 0160 */ sb     $t4, 0x3B($t5)
/* 0164 */ lw     $ra, 0x34($sp)
.L168:
/* 0168 */ lw     $s0, 0x28($sp)
/* 016C */ lw     $s1, 0x2C($sp)
/* 0170 */ jr     $ra
/* 0174 */ addiu  $sp, $sp, 0x40

# export 1
glabel SC_babylightfoo_control
/* 0178 */ lui    $gp, 0x0
/* 017C */ ori    $gp, $gp, 0x0
/* 0180 */ nop
/* 0184 */ addiu  $sp, $sp, -0x28
/* 0188 */ sw     $ra, 0x1C($sp)
/* 018C */ sw     $gp, 0x18($sp)
/* 0190 */ lw     $t6, 0xDC($a0)
/* 0194 */ lw     $a1, 0xB8($a0)
/* 0198 */ bnel   $t6, $zero, .L1F0
/* 019C */ lw     $ra, 0x1C($sp)
/* 01A0 */ lw     $t7, GOT_gDLL_baddiecontrol($gp)
/* 01A4 */ sw     $a0, 0x28($sp)
/* 01A8 */ sw     $a1, 0x24($sp)
/* 01AC */ lw     $t7, 0x0($t7)
/* 01B0 */ addiu  $a2, $zero, 0x1
/* 01B4 */ lw     $t8, 0x0($t7)
/* 01B8 */ lw     $t9, 0x30($t8)  # gDLL_baddiecontrol[11]
/* 01BC */ jalr   $t9
/* 01C0 */ nop
/* 01C4 */ lw     $gp, 0x18($sp)
/* 01C8 */ lw     $a0, 0x28($sp)
/* 01CC */ beqz   $v0, .L1EC
/* 01D0 */ lw     $a1, 0x24($sp)
/* 01D4 */ lw     $t9, GOT_text($gp)
/* 01D8 */ or     $a2, $a1, $zero
/* 01DC */ addiu  $t9, $t9, %lo(SC_babylightfoo_updateFsm)
/* 01E0 */ jalr   $t9
/* 01E4 */ nop
/* 01E8 */ lw     $gp, 0x18($sp)
.L1EC:
/* 01EC */ lw     $ra, 0x1C($sp)
.L1F0:
/* 01F0 */ addiu  $sp, $sp, 0x28
/* 01F4 */ jr     $ra
/* 01F8 */ nop

# export 2
glabel SC_babylightfoo_update
/* 01FC */ sw     $a0, 0x0($sp)
/* 0200 */ jr     $ra
/* 0204 */ nop

# export 3
glabel SC_babylightfoo_print
/* 0208 */ lui    $gp, 0x0
/* 020C */ ori    $gp, $gp, 0x0
/* 0210 */ nop
/* 0214 */ addiu  $sp, $sp, -0x28
/* 0218 */ sw     $ra, 0x24($sp)
/* 021C */ sw     $gp, 0x20($sp)
/* 0220 */ lb     $t6, 0x3F($sp)
/* 0224 */ beql   $t6, $zero, .L25C
/* 0228 */ lw     $ra, 0x24($sp)
/* 022C */ lw     $t7, 0xDC($a0)
/* 0230 */ lw     $t8, 0x38($sp)
/* 0234 */ lui    $at, 0x3F80
/* 0238 */ bnel   $t7, $zero, .L25C
/* 023C */ lw     $ra, 0x24($sp)
/* 0240 */ lw     $t9, GOT_objDrawModel($gp)
/* 0244 */ mtc1   $at, $f18
/* 0248 */ sw     $t8, 0x10($sp)
/* 024C */ jalr   $t9
/* 0250 */ swc1   $f18, 0x14($sp)
/* 0254 */ lw     $gp, 0x20($sp)
/* 0258 */ lw     $ra, 0x24($sp)
.L25C:
/* 025C */ addiu  $sp, $sp, 0x28
/* 0260 */ jr     $ra
/* 0264 */ nop

# export 4
glabel SC_babylightfoo_free
/* 0268 */ lui    $gp, 0x0
/* 026C */ ori    $gp, $gp, 0x0
/* 0270 */ nop
/* 0274 */ addiu  $sp, $sp, -0x28
/* 0278 */ sw     $ra, 0x1C($sp)
/* 027C */ sw     $gp, 0x18($sp)
/* 0280 */ sw     $a1, 0x2C($sp)
/* 0284 */ lw     $t9, GOT_objRemoveFromGroup($gp)
/* 0288 */ lw     $t6, 0xB8($a0)
/* 028C */ sw     $a0, 0x28($sp)
/* 0290 */ addiu  $a1, $zero, 0x4
/* 0294 */ jalr   $t9
/* 0298 */ sw     $t6, 0x24($sp)
/* 029C */ lw     $gp, 0x18($sp)
/* 02A0 */ lw     $a0, 0x28($sp)
/* 02A4 */ lw     $a1, 0x24($sp)
/* 02A8 */ lw     $t7, GOT_gDLL_baddiecontrol($gp)
/* 02AC */ addiu  $a2, $zero, 0x20
/* 02B0 */ lw     $t7, 0x0($t7)
/* 02B4 */ lw     $t8, 0x0($t7)
/* 02B8 */ lw     $t9, 0x40($t8)  # gDLL_baddiecontrol[15]
/* 02BC */ jalr   $t9
/* 02C0 */ nop
/* 02C4 */ lw     $gp, 0x18($sp)
/* 02C8 */ lw     $ra, 0x1C($sp)
/* 02CC */ addiu  $sp, $sp, 0x28
/* 02D0 */ jr     $ra
/* 02D4 */ nop

# export 5
glabel SC_babylightfoo_getModelFlags
/* 02D8 */ sw     $a0, 0x0($sp)
/* 02DC */ addiu  $v0, $zero, 0x4B
/* 02E0 */ jr     $ra
/* 02E4 */ nop

# export 6
glabel SC_babylightfoo_getStateSize
/* 02E8 */ sw     $a0, 0x0($sp)
/* 02EC */ sw     $a1, 0x4($sp)
/* 02F0 */ addiu  $v0, $zero, 0x406
/* 02F4 */ jr     $ra
/* 02F8 */ nop

# Holds the sequence while a field of the baddie state (0x3B4) is not 0.
glabel SC_babylightfoo_seqCallback
/* 02FC */ sw     $a1, 0x4($sp)
/* 0300 */ sw     $a2, 0x8($sp)
/* 0304 */ sw     $a3, 0xC($sp)
/* 0308 */ lw     $t6, 0xDC($a0)
/* 030C */ lw     $v1, 0xB8($a0)
/* 0310 */ beql   $t6, $zero, .L324
/* 0314 */ lbu    $v0, 0x3B4($v1)
/* 0318 */ jr     $ra
/* 031C */ or     $v0, $zero, $zero
/* 0320 */ lbu    $v0, 0x3B4($v1)
.L324:
/* 0324 */ sltu   $t7, $zero, $v0
/* 0328 */ or     $v0, $t7, $zero
/* 032C */ jr     $ra
/* 0330 */ nop

# Finds angle and distance to the player and runs the state machine.
glabel SC_babylightfoo_updateFsm
/* 0334 */ lui    $gp, 0x0
/* 0338 */ ori    $gp, $gp, 0x0
/* 033C */ nop
/* 0340 */ addiu  $sp, $sp, -0x30
/* 0344 */ sw     $s0, 0x1C($sp)
/* 0348 */ or     $s0, $a0, $zero
/* 034C */ sw     $ra, 0x24($sp)
/* 0350 */ sw     $gp, 0x20($sp)
/* 0354 */ sw     $a1, 0x34($sp)
/* 0358 */ sw     $a2, 0x38($sp)
/* 035C */ lw     $t6, 0x34($sp)
/* 0360 */ lw     $t9, GOT_objGetPlayer($gp)
/* 0364 */ lw     $a3, 0x3F4($t6)
/* 0368 */ jalr   $t9
/* 036C */ sw     $a3, 0x2C($sp)
/* 0370 */ lw     $gp, 0x20($sp)
/* 0374 */ lw     $a3, 0x2C($sp)
/* 0378 */ or     $a0, $s0, $zero
/* 037C */ lw     $t9, GOT_gDLL_baddiecontrol($gp)
/* 0380 */ addiu  $t7, $a3, 0x2
/* 0384 */ addiu  $t8, $a3, 0x4
/* 0388 */ lw     $t9, 0x0($t9)
/* 038C */ sw     $t8, 0x14($sp)
/* 0390 */ sw     $t7, 0x10($sp)
/* 0394 */ lw     $t0, 0x0($t9)
/* 0398 */ or     $a1, $v0, $zero
/* 039C */ addiu  $a2, $zero, 0x10
/* 03A0 */ lw     $t9, 0x14($t0)  # gDLL_baddiecontrol[4]
/* 03A4 */ jalr   $t9
/* 03A8 */ nop
/* 03AC */ lw     $a3, 0x2C($sp)
/* 03B0 */ lw     $gp, 0x20($sp)
/* 03B4 */ lw     $t2, 0x38($sp)
/* 03B8 */ lhu    $t1, 0x4($a3)
/* 03BC */ lui    $at, 0x4F80
/* 03C0 */ mtc1   $t1, $f4
/* 03C4 */ bgez   $t1, .L3D8
/* 03C8 */ cvt.s.w $f6, $f4
/* 03CC */ mtc1   $at, $f8
/* 03D0 */ nop
/* 03D4 */ add.s  $f6, $f6, $f8
.L3D8:
/* 03D8 */ swc1   $f6, 0x2B8($t2)
/* 03DC */ lw     $t9, GOT_objBlinkEyes($gp)
/* 03E0 */ lw     $a1, 0x34($sp)
/* 03E4 */ or     $a0, $s0, $zero
/* 03E8 */ jalr   $t9
/* 03EC */ addiu  $a1, $a1, 0x3BC
/* 03F0 */ lw     $gp, 0x20($sp)
/* 03F4 */ lw     $t9, GOT_objGetPlayer($gp)
/* 03F8 */ jalr   $t9
/* 03FC */ nop
/* 0400 */ lw     $gp, 0x20($sp)
/* 0404 */ lw     $a1, 0x38($sp)
/* 0408 */ lui    $a2, 0x3E2E
/* 040C */ lw     $t3, GOT_gDLL_baddiecontrol($gp)
/* 0410 */ sw     $v0, 0x2C8($a1)
/* 0414 */ ori    $a2, $a2, 0x147B
/* 0418 */ lw     $t3, 0x0($t3)
/* 041C */ or     $a0, $s0, $zero
/* 0420 */ addiu  $a3, $zero, 0x1
/* 0424 */ lw     $t4, 0x0($t3)
/* 0428 */ lw     $t9, 0x2C($t4)  # gDLL_baddiecontrol[10]
/* 042C */ jalr   $t9
/* 0430 */ nop
/* 0434 */ lw     $gp, 0x20($sp)
/* 0438 */ lw     $t5, 0xC0($s0)
/* 043C */ lw     $t6, 0x34($sp)
/* 0440 */ lw     $t0, GOT_gDLL_objfsa($gp)
/* 0444 */ lw     $t7, GOT_bss($gp)
/* 0448 */ lw     $t8, GOT_bss($gp)
/* 044C */ sw     $t5, 0x3AC($t6)
/* 0450 */ sw     $zero, 0xC0($s0)
/* 0454 */ lw     $t0, 0x0($t0)
/* 0458 */ lw     $at, GOT_D_8008C958($gp)
/* 045C */ addiu  $t7, $t7, %lo(bss_0)
/* 0460 */ addiu  $t8, $t8, %lo(bss_8)
/* 0464 */ sw     $t8, 0x14($sp)
/* 0468 */ sw     $t7, 0x10($sp)
/* 046C */ lw     $t1, 0x0($t0)
/* 0470 */ lwc1   $f0, 0x0($at)
/* 0474 */ lw     $a1, 0x38($sp)
/* 0478 */ lw     $t9, 0x8($t1)  # gDLL_objfsa[1]
/* 047C */ mfc1   $a2, $f0
/* 0480 */ mfc1   $a3, $f0
/* 0484 */ jalr   $t9
/* 0488 */ or     $a0, $s0, $zero
/* 048C */ lw     $t2, 0x34($sp)
/* 0490 */ lw     $gp, 0x20($sp)
/* 0494 */ lw     $t3, 0x3AC($t2)
/* 0498 */ sw     $t3, 0xC0($s0)
/* 049C */ lw     $ra, 0x24($sp)
/* 04A0 */ lw     $s0, 0x1C($sp)
/* 04A4 */ jr     $ra
/* 04A8 */ addiu  $sp, $sp, 0x30

# Plays one of seven random animations and looks at the player.
glabel SC_babylightfoo_stateIdle
/* 04AC */ lui    $gp, 0x0
/* 04B0 */ ori    $gp, $gp, 0x0
/* 04B4 */ nop
/* 04B8 */ addiu  $sp, $sp, -0x30
/* 04BC */ sw     $s0, 0x14($sp)
/* 04C0 */ or     $s0, $a1, $zero
/* 04C4 */ sw     $ra, 0x1C($sp)
/* 04C8 */ sw     $gp, 0x18($sp)
/* 04CC */ sw     $a0, 0x30($sp)
/* 04D0 */ sw     $a2, 0x38($sp)
/* 04D4 */ lw     $t6, 0x30($sp)
/* 04D8 */ lw     $t7, 0xB8($t6)
/* 04DC */ or     $a0, $t6, $zero
/* 04E0 */ sw     $t7, 0x2C($sp)
/* 04E4 */ lw     $t8, 0x2C8($s0)
/* 04E8 */ beqz   $t8, .L508
/* 04EC */ sw     $t8, 0x24($sp)
/* 04F0 */ lw     $t9, GOT_objTurnHeadTo($gp)
/* 04F4 */ or     $a1, $t8, $zero
/* 04F8 */ addiu  $a2, $t7, 0x3BC
/* 04FC */ jalr   $t9
/* 0500 */ addiu  $a3, $zero, 0x19
/* 0504 */ lw     $gp, 0x18($sp)
.L508:
/* 0508 */ lb     $t1, 0x272($s0)
/* 050C */ lw     $t0, 0x2C($sp)
/* 0510 */ bnez   $t1, .L524
/* 0514 */ lw     $v1, 0x3F4($t0)
/* 0518 */ lb     $t2, 0x33A($s0)
/* 051C */ beql   $t2, $zero, .L57C
/* 0520 */ lw     $t9, 0x2C($sp)
.L524:
/* 0524 */ lw     $t9, GOT_mathRnd($gp)
/* 0528 */ or     $a0, $zero, $zero
/* 052C */ addiu  $a1, $zero, 0x6
/* 0530 */ jalr   $t9
/* 0534 */ sw     $v1, 0x28($sp)
/* 0538 */ lw     $gp, 0x18($sp)
/* 053C */ lw     $v1, 0x28($sp)
/* 0540 */ andi   $t3, $v0, 0xFFFF
/* 0544 */ lw     $t5, GOT_data($gp)
/* 0548 */ sh     $v0, 0x6($v1)
/* 054C */ lw     $t9, GOT_objSetAnim($gp)
/* 0550 */ sll    $t4, $t3, 1
/* 0554 */ addiu  $t5, $t5, %lo(data_8)
/* 0558 */ addu   $t8, $t4, $t5
/* 055C */ lh     $a1, 0x0($t8)
/* 0560 */ lw     $a0, 0x30($sp)
/* 0564 */ addiu  $a2, $zero, 0x0
/* 0568 */ jalr   $t9
/* 056C */ or     $a3, $zero, $zero
/* 0570 */ lw     $gp, 0x18($sp)
/* 0574 */ lw     $v1, 0x28($sp)
/* 0578 */ lw     $t9, 0x2C($sp)
.L57C:
/* 057C */ lhu    $t6, 0x4($v1)
/* 0580 */ lhu    $t7, 0x3E2($t9)
/* 0584 */ slt    $at, $t6, $t7
/* 0588 */ beql   $at, $zero, .L5CC
/* 058C */ lhu    $t5, 0x6($v1)
/* 0590 */ lh     $t0, 0x268($s0)
/* 0594 */ lui    $at, 0x40A0
/* 0598 */ beql   $t0, $zero, .L5CC
/* 059C */ lhu    $t5, 0x6($v1)
/* 05A0 */ lhu    $t1, 0x6($v1)
/* 05A4 */ lw     $t3, GOT_data($gp)
/* 05A8 */ mtc1   $at, $f6
/* 05AC */ sll    $t2, $t1, 2
/* 05B0 */ addiu  $t3, $t3, %lo(data_18)
/* 05B4 */ addu   $t4, $t2, $t3
/* 05B8 */ lwc1   $f4, 0x0($t4)
/* 05BC */ mul.s  $f8, $f4, $f6
/* 05C0 */ b      .L5E4
/* 05C4 */ swc1   $f8, 0x298($s0)
/* 05C8 */ lhu    $t5, 0x6($v1)
.L5CC:
/* 05CC */ lw     $t9, GOT_data($gp)
/* 05D0 */ sll    $t8, $t5, 2
/* 05D4 */ addiu  $t9, $t9, %lo(data_18)
/* 05D8 */ addu   $t6, $t8, $t9
/* 05DC */ lwc1   $f10, 0x0($t6)
/* 05E0 */ swc1   $f10, 0x298($s0)
.L5E4:
/* 05E4 */ lw     $t7, GOT_gDLL_objfsa($gp)
/* 05E8 */ lw     $a0, 0x30($sp)
/* 05EC */ or     $a1, $s0, $zero
/* 05F0 */ lw     $t7, 0x0($t7)
/* 05F4 */ lw     $a2, 0x38($sp)
/* 05F8 */ or     $a3, $zero, $zero
/* 05FC */ lw     $t0, 0x0($t7)
/* 0600 */ lw     $t9, 0x20($t0)  # gDLL_objfsa[7]
/* 0604 */ jalr   $t9
/* 0608 */ nop
/* 060C */ lw     $gp, 0x18($sp)
/* 0610 */ or     $v0, $zero, $zero
/* 0614 */ lw     $ra, 0x1C($sp)
/* 0618 */ lw     $s0, 0x14($sp)
/* 061C */ addiu  $sp, $sp, 0x30
/* 0620 */ jr     $ra
/* 0624 */ nop

# Turns to the player (animations 0xD and 0xE).
glabel SC_babylightfoo_stateTurn
/* 0628 */ lui    $gp, 0x0
/* 062C */ ori    $gp, $gp, 0x0
/* 0630 */ nop
/* 0634 */ addiu  $sp, $sp, -0x40
/* 0638 */ sw     $s1, 0x1C($sp)
/* 063C */ sw     $s0, 0x18($sp)
/* 0640 */ or     $s0, $a0, $zero
/* 0644 */ or     $s1, $a1, $zero
/* 0648 */ sw     $ra, 0x24($sp)
/* 064C */ sw     $gp, 0x20($sp)
/* 0650 */ sw     $a2, 0x48($sp)
/* 0654 */ lw     $t6, 0x2C8($s1)
/* 0658 */ lw     $v1, 0xB8($s0)
/* 065C */ or     $a0, $s0, $zero
/* 0660 */ beqz   $t6, .L688
/* 0664 */ sw     $t6, 0x2C($sp)
/* 0668 */ lw     $t9, GOT_objTurnHeadTo($gp)
/* 066C */ or     $a1, $t6, $zero
/* 0670 */ addiu  $a2, $v1, 0x3BC
/* 0674 */ addiu  $a3, $zero, 0x19
/* 0678 */ jalr   $t9
/* 067C */ sw     $v1, 0x3C($sp)
/* 0680 */ lw     $gp, 0x20($sp)
/* 0684 */ lw     $v1, 0x3C($sp)
.L688:
/* 0688 */ lb     $t8, 0x272($s1)
/* 068C */ lw     $v0, 0x3F4($v1)
/* 0690 */ bnez   $t8, .L6A0
/* 0694 */ lh     $t0, 0x2($v0)
/* 0698 */ lb     $t9, 0x33A($s1)
/* 069C */ beqz   $t9, .L6F4
.L6A0:
/* 06A0 */ slti   $at, $t0, 0x7FFF
/* 06A4 */ beqz   $at, .L6D4
/* 06A8 */ or     $a0, $s0, $zero
/* 06AC */ lw     $t9, GOT_objSetAnim($gp)
/* 06B0 */ or     $a0, $s0, $zero
/* 06B4 */ addiu  $a1, $zero, 0xE
/* 06B8 */ addiu  $a2, $zero, 0x0
/* 06BC */ or     $a3, $zero, $zero
/* 06C0 */ jalr   $t9
/* 06C4 */ sh     $t0, 0x36($sp)
/* 06C8 */ lw     $gp, 0x20($sp)
/* 06CC */ b      .L6F4
/* 06D0 */ lh     $t0, 0x36($sp)
.L6D4:
/* 06D4 */ lw     $t9, GOT_objSetAnim($gp)
/* 06D8 */ addiu  $a1, $zero, 0xD
/* 06DC */ addiu  $a2, $zero, 0x0
/* 06E0 */ or     $a3, $zero, $zero
/* 06E4 */ jalr   $t9
/* 06E8 */ sh     $t0, 0x36($sp)
/* 06EC */ lw     $gp, 0x20($sp)
/* 06F0 */ lh     $t0, 0x36($sp)
.L6F4:
/* 06F4 */ mtc1   $t0, $f4
/* 06F8 */ mtc1   $zero, $f6
/* 06FC */ cvt.s.w $f2, $f4
/* 0700 */ c.lt.s $f2, $f6
/* 0704 */ nop
/* 0708 */ bc1fl  .L71C
/* 070C */ mov.s  $f12, $f2
/* 0710 */ b      .L71C
/* 0714 */ neg.s  $f12, $f2
/* 0718 */ mov.s  $f12, $f2
.L71C:
/* 071C */ lw     $at, GOT_ro($gp)
/* 0720 */ lwc1   $f14, %lo(ro_0)($at)
/* 0724 */ lw     $at, GOT_ro($gp)
/* 0728 */ lwc1   $f8, %lo(ro_4)($at)
/* 072C */ lw     $at, GOT_ro($gp)
/* 0730 */ div.s  $f10, $f12, $f8
/* 0734 */ lwc1   $f16, %lo(ro_8)($at)
/* 0738 */ mul.s  $f0, $f10, $f16
/* 073C */ c.lt.s $f0, $f14
/* 0740 */ swc1   $f0, 0x298($s1)
/* 0744 */ bc1f   .L750
/* 0748 */ nop
/* 074C */ swc1   $f14, 0x298($s1)
.L750:
/* 0750 */ lw     $at, GOT_D_8008C958($gp)
/* 0754 */ lh     $t5, 0x0($s0)
/* 0758 */ lw     $t7, GOT_gDLL_objfsa($gp)
/* 075C */ lwc1   $f18, 0x0($at)
/* 0760 */ lui    $at, 0x4140
/* 0764 */ mtc1   $at, $f6
/* 0768 */ mul.s  $f4, $f2, $f18
/* 076C */ or     $a0, $s0, $zero
/* 0770 */ or     $a1, $s1, $zero
/* 0774 */ or     $a3, $zero, $zero
/* 0778 */ div.s  $f8, $f4, $f6
/* 077C */ trunc.w.s $f10, $f8
/* 0780 */ mfc1   $t4, $f10
/* 0784 */ nop
/* 0788 */ addu   $t6, $t5, $t4
/* 078C */ sh     $t6, 0x0($s0)
/* 0790 */ lw     $t7, 0x0($t7)
/* 0794 */ lw     $a2, 0x48($sp)
/* 0798 */ lw     $t8, 0x0($t7)
/* 079C */ lw     $t9, 0x20($t8)  # gDLL_objfsa[7]
/* 07A0 */ jalr   $t9
/* 07A4 */ nop
/* 07A8 */ lw     $gp, 0x20($sp)
/* 07AC */ or     $v0, $zero, $zero
/* 07B0 */ lw     $ra, 0x24($sp)
/* 07B4 */ lw     $s0, 0x18($sp)
/* 07B8 */ lw     $s1, 0x1C($sp)
/* 07BC */ jr     $ra
/* 07C0 */ addiu  $sp, $sp, 0x40

# Turns to the player; when activated plays sequences 0 and 1 in turn.
glabel SC_babylightfoo_logicTalk
/* 07C4 */ lui    $gp, 0x0
/* 07C8 */ ori    $gp, $gp, 0x0
/* 07CC */ nop
/* 07D0 */ addiu  $sp, $sp, -0x30
/* 07D4 */ sw     $ra, 0x1C($sp)
/* 07D8 */ sw     $gp, 0x18($sp)
/* 07DC */ sw     $a1, 0x34($sp)
/* 07E0 */ sw     $a2, 0x38($sp)
/* 07E4 */ or     $a3, $a0, $zero
/* 07E8 */ lw     $t6, 0x34($sp)
/* 07EC */ lw     $a2, 0xB8($a3)
/* 07F0 */ lw     $t7, 0x2C8($t6)
/* 07F4 */ beql   $t7, $zero, .L92C
/* 07F8 */ or     $v0, $zero, $zero
/* 07FC */ lw     $v0, 0x3F4($a2)
/* 0800 */ lh     $v1, 0x2($v0)
/* 0804 */ bgez   $v1, .L81C
/* 0808 */ andi   $a0, $v1, 0xFFFF
/* 080C */ negu   $a0, $v1
/* 0810 */ andi   $t8, $a0, 0xFFFF
/* 0814 */ b      .L81C
/* 0818 */ or     $a0, $t8, $zero
.L81C:
/* 081C */ slti   $at, $a0, 0x1770
/* 0820 */ beqz   $at, .L8AC
/* 0824 */ or     $v1, $a0, $zero
/* 0828 */ lbu    $t9, 0xAF($a3)
/* 082C */ or     $a0, $zero, $zero
/* 0830 */ ori    $a1, $zero, 0x8000
/* 0834 */ andi   $t0, $t9, 0x1
/* 0838 */ beql   $t0, $zero, .L8B0
/* 083C */ lw     $t6, 0x34($sp)
/* 0840 */ lw     $t9, GOT_joyMaskButtons($gp)
/* 0844 */ sw     $v0, 0x28($sp)
/* 0848 */ sw     $v1, 0x20($sp)
/* 084C */ jalr   $t9
/* 0850 */ sw     $a3, 0x30($sp)
/* 0854 */ lw     $gp, 0x18($sp)
/* 0858 */ lw     $v0, 0x28($sp)
/* 085C */ lw     $a1, 0x30($sp)
/* 0860 */ lw     $t1, GOT_gDLL_animseq($gp)
/* 0864 */ addiu  $a2, $zero, -0x1
/* 0868 */ lbu    $a0, 0x8($v0)
/* 086C */ lw     $t1, 0x0($t1)
/* 0870 */ lw     $t2, 0x0($t1)
/* 0874 */ lw     $t9, 0x48($t2)  # gDLL_animseq[17]
/* 0878 */ jalr   $t9
/* 087C */ nop
/* 0880 */ lw     $v0, 0x28($sp)
/* 0884 */ lw     $gp, 0x18($sp)
/* 0888 */ lw     $v1, 0x20($sp)
/* 088C */ lbu    $t3, 0x8($v0)
/* 0890 */ lw     $a3, 0x30($sp)
/* 0894 */ addiu  $t4, $t3, 0x1
/* 0898 */ andi   $t5, $t4, 0xFF
/* 089C */ slti   $at, $t5, 0x2
/* 08A0 */ bnez   $at, .L8AC
/* 08A4 */ sb     $t4, 0x8($v0)
/* 08A8 */ sb     $zero, 0x8($v0)
.L8AC:
/* 08AC */ lw     $t6, 0x34($sp)
.L8B0:
/* 08B0 */ slti   $at, $v1, 0x222
/* 08B4 */ lb     $t7, 0x273($t6)
/* 08B8 */ bnez   $t7, .L8CC
/* 08BC */ nop
/* 08C0 */ lb     $t8, 0x33A($t6)
/* 08C4 */ beql   $t8, $zero, .L92C
/* 08C8 */ or     $v0, $zero, $zero
.L8CC:
/* 08CC */ beqz   $at, .L900
/* 08D0 */ nop
/* 08D4 */ lw     $t0, GOT_gDLL_objfsa($gp)
/* 08D8 */ or     $a0, $a3, $zero
/* 08DC */ lw     $a1, 0x34($sp)
/* 08E0 */ lw     $t0, 0x0($t0)
/* 08E4 */ or     $a2, $zero, $zero
/* 08E8 */ lw     $t1, 0x0($t0)
/* 08EC */ lw     $t9, 0x14($t1)  # gDLL_objfsa[4]
/* 08F0 */ jalr   $t9
/* 08F4 */ nop
/* 08F8 */ b      .L928
/* 08FC */ lw     $gp, 0x18($sp)
.L900:
/* 0900 */ lw     $t2, GOT_gDLL_objfsa($gp)
/* 0904 */ or     $a0, $a3, $zero
/* 0908 */ lw     $a1, 0x34($sp)
/* 090C */ lw     $t2, 0x0($t2)
/* 0910 */ addiu  $a2, $zero, 0x1
/* 0914 */ lw     $t3, 0x0($t2)
/* 0918 */ lw     $t9, 0x14($t3)  # gDLL_objfsa[4]
/* 091C */ jalr   $t9
/* 0920 */ nop
/* 0924 */ lw     $gp, 0x18($sp)
.L928:
/* 0928 */ or     $v0, $zero, $zero
.L92C:
/* 092C */ lw     $ra, 0x1C($sp)
/* 0930 */ addiu  $sp, $sp, 0x30
/* 0934 */ jr     $ra
/* 0938 */ nop
/* 093C */ nop

dll_rodata
ro_0:
    .word 0x3C23D70A  # 0.01f
ro_4:
    .word 0x46FFFE00  # 32767f
ro_8:
    .word 0x3DCCCCCD  # 0.1f
    .word 0x00000000

dll_data
data_0:
    .word 0x00000002
    .word 0x00000003
data_8:
    .word 0x0007000A
    .word 0x00080009
    .word 0x000B000C
    .word 0x00070000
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
bss_0: .space 0x8
bss_8: .space 0x8
