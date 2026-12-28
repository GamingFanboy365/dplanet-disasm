# DLL 516 (id 0x8133): SC_lightfoot (objects: SC_lightfoot, SC_lightfootSpe)
# text 0x1D90, rodata 0x20, data 0xC0, bss 0x50
.include "dll.inc"

dll_header 7, 1, 1
dll_ctor   SC_lightfoot_ctor
dll_dtor   SC_lightfoot_dtor
dll_export SC_lightfoot_setup  # 0
dll_export SC_lightfoot_control  # 1
dll_export SC_lightfoot_update  # 2
dll_export SC_lightfoot_print  # 3
dll_export SC_lightfoot_free  # 4
dll_export SC_lightfoot_getModelFlags  # 5
dll_export SC_lightfoot_getStateSize  # 6
dll_header_end

dll_got
got_import gDLL_baddiecontrol, 0x10
got_import objHitsOff, 0x14
got_import bitTableGet, 0x18
got_import mathRnd, 0x1C
got_import objDrawModel, 0x20
got_import objGetAttachPoint, 0x24
got_import gDLL_partfx, 0x28
got_import objFreeObjectType, 0x2C
got_import gDLL_expgfx, 0x30
got_import objGetPlayer, 0x34
got_import objBlinkEyes, 0x38
got_import D_8008C958, 0x3C
got_import gDLL_objfsa, 0x40
got_import gDLL_amsfx, 0x44
got_import objAddHit, 0x48
got_import objNewPlacement, 0x4C
got_import objSetupObject, 0x50
got_import osTvType, 0x54
got_import objTurnHeadTo, 0x58
got_import objSetAnim, 0x5C
got_import objFreeObject, 0x60
got_import bitTableSet, 0x64
got_import joyMaskButtons, 0x68
got_import gDLL_animseq, 0x6C
got_import objGetSidekick, 0x70
dll_gp_relocs
    .word SC_lightfoot_initStates
    .word SC_lightfoot_ctor
    .word SC_lightfoot_setup
    .word SC_lightfoot_control
    .word SC_lightfoot_print
    .word SC_lightfoot_free
    .word SC_lightfoot_updateFsm
    .word SC_lightfoot_playEventSounds
    .word SC_lightfoot_throwObject
    .word SC_lightfoot_stateIdle
    .word SC_lightfoot_stateTurn
    .word SC_lightfoot_stateFlee
    .word SC_lightfoot_stateAnimList
    .word SC_lightfoot_stateIdleAtHome
    .word SC_lightfoot_stateRunAbout
    .word SC_lightfoot_logicAvoidPlayer
    .word SC_lightfoot_logicTalk
    .word SC_lightfoot_logicWork
dll_data_relocs
dll_got_end

dll_text

# Fills the tables of six animation and three logic states.
glabel SC_lightfoot_initStates
/* 0000 */ lui    $gp, 0x0
/* 0004 */ ori    $gp, $gp, 0x0
/* 0008 */ nop
/* 000C */ lw     $v0, GOT_bss($gp)
/* 0010 */ lw     $v1, GOT_bss($gp)
/* 0014 */ addiu  $v0, $v0, %lo(bss_0)
/* 0018 */ addiu  $v1, $v1, %lo(bss_18)
/* 001C */ lw     $t6, GOT_text($gp)
/* 0020 */ lw     $t7, GOT_text($gp)
/* 0024 */ lw     $t8, GOT_text($gp)
/* 0028 */ lw     $t9, GOT_text($gp)
/* 002C */ lw     $t0, GOT_text($gp)
/* 0030 */ lw     $t1, GOT_text($gp)
/* 0034 */ lw     $t2, GOT_text($gp)
/* 0038 */ lw     $t3, GOT_text($gp)
/* 003C */ lw     $t4, GOT_text($gp)
/* 0040 */ addiu  $t6, $t6, %lo(SC_lightfoot_stateIdle)
/* 0044 */ addiu  $t7, $t7, %lo(SC_lightfoot_stateTurn)
/* 0048 */ addiu  $t8, $t8, %lo(SC_lightfoot_stateFlee)
/* 004C */ addiu  $t9, $t9, %lo(SC_lightfoot_stateAnimList)
/* 0050 */ addiu  $t0, $t0, %lo(SC_lightfoot_stateIdleAtHome)
/* 0054 */ addiu  $t1, $t1, %lo(SC_lightfoot_stateRunAbout)
/* 0058 */ addiu  $t2, $t2, %lo(SC_lightfoot_logicAvoidPlayer)
/* 005C */ addiu  $t3, $t3, %lo(SC_lightfoot_logicTalk)
/* 0060 */ addiu  $t4, $t4, %lo(SC_lightfoot_logicWork)
/* 0064 */ sw     $t6, 0x0($v0)
/* 0068 */ sw     $t7, 0x4($v0)
/* 006C */ sw     $t8, 0x8($v0)
/* 0070 */ sw     $t9, 0xC($v0)
/* 0074 */ sw     $t0, 0x10($v0)
/* 0078 */ sw     $t1, 0x14($v0)
/* 007C */ sw     $t2, 0x0($v1)
/* 0080 */ sw     $t3, 0x4($v1)
/* 0084 */ sw     $t4, 0x8($v1)
/* 0088 */ jr     $ra
/* 008C */ nop

glabel SC_lightfoot_ctor
/* 0090 */ lui    $gp, 0x0
/* 0094 */ ori    $gp, $gp, 0x0
/* 0098 */ nop
/* 009C */ addiu  $sp, $sp, -0x20
/* 00A0 */ sw     $ra, 0x1C($sp)
/* 00A4 */ sw     $gp, 0x18($sp)
/* 00A8 */ sw     $a0, 0x20($sp)
/* 00AC */ lw     $t9, GOT_text($gp)
/* 00B0 */ addiu  $t9, $t9, %lo(SC_lightfoot_initStates)
/* 00B4 */ jalr   $t9
/* 00B8 */ nop
/* 00BC */ lw     $gp, 0x18($sp)
/* 00C0 */ lw     $ra, 0x1C($sp)
/* 00C4 */ addiu  $sp, $sp, 0x20
/* 00C8 */ jr     $ra
/* 00CC */ nop

glabel SC_lightfoot_dtor
/* 00D0 */ sw     $a0, 0x0($sp)
/* 00D4 */ jr     $ra
/* 00D8 */ nop

# export 0
glabel SC_lightfoot_setup
/* 00DC */ lui    $gp, 0x0
/* 00E0 */ ori    $gp, $gp, 0x0
/* 00E4 */ nop
/* 00E8 */ addiu  $sp, $sp, -0x40
/* 00EC */ sw     $s1, 0x2C($sp)
/* 00F0 */ or     $s1, $a0, $zero
/* 00F4 */ sw     $ra, 0x34($sp)
/* 00F8 */ sw     $gp, 0x30($sp)
/* 00FC */ sw     $s0, 0x28($sp)
/* 0100 */ lw     $s0, 0xB8($s1)
/* 0104 */ beqz   $a2, .L110
/* 0108 */ addiu  $v0, $zero, 0x16
/* 010C */ addiu  $v0, $zero, 0x17
.L110:
/* 0110 */ lw     $t8, GOT_gDLL_baddiecontrol($gp)
/* 0114 */ lui    $at, 0x41A0
/* 0118 */ mtc1   $at, $f4
/* 011C */ lw     $t8, 0x0($t8)
/* 0120 */ addiu  $t6, $zero, 0x3
/* 0124 */ addiu  $t7, $zero, 0x108
/* 0128 */ sw     $t7, 0x14($sp)
/* 012C */ sw     $t6, 0x10($sp)
/* 0130 */ sw     $v0, 0x18($sp)
/* 0134 */ swc1   $f4, 0x1C($sp)
/* 0138 */ lw     $t9, 0x0($t8)
/* 013C */ or     $a0, $s1, $zero
/* 0140 */ or     $a2, $s0, $zero
/* 0144 */ lw     $t9, 0x58($t9)  # gDLL_baddiecontrol[21]
/* 0148 */ addiu  $a3, $zero, 0x6
/* 014C */ jalr   $t9
/* 0150 */ nop
/* 0154 */ lw     $gp, 0x30($sp)
/* 0158 */ lh     $t1, 0x46($s1)
/* 015C */ addiu  $at, $zero, 0x360
/* 0160 */ lw     $t0, GOT_text($gp)
/* 0164 */ addiu  $t2, $zero, 0x4
/* 0168 */ addiu  $t3, $zero, 0x2
/* 016C */ addiu  $t0, $t0, %lo(SC_lightfoot_seqCallback)
/* 0170 */ bne    $t1, $at, .L198
/* 0174 */ sw     $t0, 0xBC($s1)
/* 0178 */ sh     $t2, 0x26C($s0)
/* 017C */ sh     $t3, 0x268($s0)
/* 0180 */ lw     $t9, GOT_objHitsOff($gp)
/* 0184 */ or     $a0, $s1, $zero
/* 0188 */ jalr   $t9
/* 018C */ nop
/* 0190 */ b      .L1C4
/* 0194 */ lw     $gp, 0x30($sp)
.L198:
/* 0198 */ sh     $zero, 0x26C($s0)
/* 019C */ lw     $t9, GOT_bitTableGet($gp)
/* 01A0 */ addiu  $a0, $zero, 0x61C
/* 01A4 */ jalr   $t9
/* 01A8 */ nop
/* 01AC */ beqz   $v0, .L1C0
/* 01B0 */ lw     $gp, 0x30($sp)
/* 01B4 */ addiu  $t4, $zero, 0x1
/* 01B8 */ b      .L1C4
/* 01BC */ sh     $t4, 0x268($s0)
.L1C0:
/* 01C0 */ sh     $zero, 0x268($s0)
.L1C4:
/* 01C4 */ lw     $t9, GOT_mathRnd($gp)
/* 01C8 */ lw     $t5, 0x3F4($s0)
/* 01CC */ or     $a0, $zero, $zero
/* 01D0 */ addiu  $a1, $zero, 0x1
/* 01D4 */ jalr   $t9
/* 01D8 */ sw     $t5, 0x38($sp)
/* 01DC */ lw     $s0, 0x38($sp)
/* 01E0 */ lw     $gp, 0x30($sp)
/* 01E4 */ or     $a0, $zero, $zero
/* 01E8 */ sb     $v0, 0x9($s0)
/* 01EC */ lw     $t9, GOT_mathRnd($gp)
/* 01F0 */ addiu  $a1, $zero, 0x2
/* 01F4 */ jalr   $t9
/* 01F8 */ nop
/* 01FC */ lw     $gp, 0x30($sp)
/* 0200 */ sb     $v0, 0x14($s0)
/* 0204 */ lw     $v1, 0x64($s1)
/* 0208 */ lui    $at, 0x3F80
/* 020C */ mtc1   $at, $f6
/* 0210 */ beqz   $v1, .L22C
/* 0214 */ sw     $zero, 0xE0($s1)
/* 0218 */ addiu  $t6, $zero, 0x64
/* 021C */ sb     $t6, 0x3A($v1)
/* 0220 */ lw     $t8, 0x64($s1)
/* 0224 */ addiu  $t7, $zero, 0x96
/* 0228 */ sb     $t7, 0x3B($t8)
.L22C:
/* 022C */ swc1   $f6, 0x10($s0)
/* 0230 */ lw     $ra, 0x34($sp)
/* 0234 */ lw     $s0, 0x28($sp)
/* 0238 */ lw     $s1, 0x2C($sp)
/* 023C */ jr     $ra
/* 0240 */ addiu  $sp, $sp, 0x40

# export 1
glabel SC_lightfoot_control
/* 0244 */ lui    $gp, 0x0
/* 0248 */ ori    $gp, $gp, 0x0
/* 024C */ nop
/* 0250 */ addiu  $sp, $sp, -0x28
/* 0254 */ sw     $ra, 0x1C($sp)
/* 0258 */ sw     $gp, 0x18($sp)
/* 025C */ lw     $t6, 0xDC($a0)
/* 0260 */ lw     $a1, 0xB8($a0)
/* 0264 */ bnel   $t6, $zero, .L2F0
/* 0268 */ lw     $ra, 0x1C($sp)
/* 026C */ lw     $t7, 0xE0($a0)
/* 0270 */ beqz   $t7, .L2A0
/* 0274 */ nop
/* 0278 */ lw     $t9, GOT_text($gp)
/* 027C */ sw     $a0, 0x28($sp)
/* 0280 */ sw     $a1, 0x24($sp)
/* 0284 */ addiu  $t9, $t9, %lo(SC_lightfoot_throwObject)
/* 0288 */ jalr   $t9
/* 028C */ nop
/* 0290 */ lw     $a0, 0x28($sp)
/* 0294 */ lw     $gp, 0x18($sp)
/* 0298 */ lw     $a1, 0x24($sp)
/* 029C */ sw     $zero, 0xE0($a0)
.L2A0:
/* 02A0 */ lw     $t8, GOT_gDLL_baddiecontrol($gp)
/* 02A4 */ sw     $a0, 0x28($sp)
/* 02A8 */ sw     $a1, 0x24($sp)
/* 02AC */ lw     $t8, 0x0($t8)
/* 02B0 */ addiu  $a2, $zero, 0x1
/* 02B4 */ lw     $t9, 0x0($t8)
/* 02B8 */ lw     $t9, 0x30($t9)  # gDLL_baddiecontrol[11]
/* 02BC */ jalr   $t9
/* 02C0 */ nop
/* 02C4 */ lw     $gp, 0x18($sp)
/* 02C8 */ lw     $a0, 0x28($sp)
/* 02CC */ beqz   $v0, .L2EC
/* 02D0 */ lw     $a1, 0x24($sp)
/* 02D4 */ lw     $t9, GOT_text($gp)
/* 02D8 */ or     $a2, $a1, $zero
/* 02DC */ addiu  $t9, $t9, %lo(SC_lightfoot_updateFsm)
/* 02E0 */ jalr   $t9
/* 02E4 */ nop
/* 02E8 */ lw     $gp, 0x18($sp)
.L2EC:
/* 02EC */ lw     $ra, 0x1C($sp)
.L2F0:
/* 02F0 */ addiu  $sp, $sp, 0x28
/* 02F4 */ jr     $ra
/* 02F8 */ nop

# export 2
glabel SC_lightfoot_update
/* 02FC */ sw     $a0, 0x0($sp)
/* 0300 */ jr     $ra
/* 0304 */ nop

# export 3
glabel SC_lightfoot_print
/* 0308 */ lui    $gp, 0x0
/* 030C */ ori    $gp, $gp, 0x0
/* 0310 */ nop
/* 0314 */ addiu  $sp, $sp, -0x30
/* 0318 */ sw     $s0, 0x1C($sp)
/* 031C */ or     $s0, $a0, $zero
/* 0320 */ sw     $ra, 0x24($sp)
/* 0324 */ sw     $gp, 0x20($sp)
/* 0328 */ lb     $t6, 0x47($sp)
/* 032C */ lw     $v0, 0xB8($s0)
/* 0330 */ beql   $t6, $zero, .L474
/* 0334 */ lw     $ra, 0x24($sp)
/* 0338 */ lw     $t7, 0xDC($s0)
/* 033C */ or     $a0, $s0, $zero
/* 0340 */ lw     $t8, 0x40($sp)
/* 0344 */ bnez   $t7, .L470
/* 0348 */ lui    $at, 0x3F80
/* 034C */ lw     $t9, GOT_objDrawModel($gp)
/* 0350 */ mtc1   $at, $f4
/* 0354 */ sw     $t8, 0x10($sp)
/* 0358 */ sw     $v0, 0x2C($sp)
/* 035C */ jalr   $t9
/* 0360 */ swc1   $f4, 0x14($sp)
/* 0364 */ lw     $v0, 0x2C($sp)
/* 0368 */ lw     $gp, 0x20($sp)
/* 036C */ or     $a0, $s0, $zero
/* 0370 */ lbu    $t9, 0x3B0($v0)
/* 0374 */ or     $a1, $zero, $zero
/* 0378 */ andi   $t0, $t9, 0x1
/* 037C */ beql   $t0, $zero, .L474
/* 0380 */ lw     $ra, 0x24($sp)
/* 0384 */ lw     $t1, GOT_bss($gp)
/* 0388 */ lw     $t9, GOT_objGetAttachPoint($gp)
/* 038C */ lw     $a2, GOT_bss($gp)
/* 0390 */ lw     $a3, GOT_bss($gp)
/* 0394 */ addiu  $t1, $t1, %lo(bss_3C)
/* 0398 */ sw     $t1, 0x10($sp)
/* 039C */ sw     $zero, 0x14($sp)
/* 03A0 */ addiu  $a2, $a2, %lo(bss_34)
/* 03A4 */ jalr   $t9
/* 03A8 */ addiu  $a3, $a3, %lo(bss_38)
/* 03AC */ lw     $gp, 0x20($sp)
/* 03B0 */ addiu  $t2, $zero, -0x1
/* 03B4 */ sw     $t2, 0x10($sp)
/* 03B8 */ lw     $t3, GOT_gDLL_partfx($gp)
/* 03BC */ sw     $zero, 0x14($sp)
/* 03C0 */ lw     $a2, GOT_bss($gp)
/* 03C4 */ lw     $t3, 0x0($t3)
/* 03C8 */ lui    $a3, 0x20
/* 03CC */ ori    $a3, $a3, 0x1
/* 03D0 */ lw     $t4, 0x0($t3)
/* 03D4 */ or     $a0, $s0, $zero
/* 03D8 */ addiu  $a1, $zero, 0x425
/* 03DC */ lw     $t9, 0x8($t4)  # gDLL_partfx[1]
/* 03E0 */ addiu  $a2, $a2, %lo(bss_28)
/* 03E4 */ jalr   $t9
/* 03E8 */ nop
/* 03EC */ lw     $gp, 0x20($sp)
/* 03F0 */ addiu  $t5, $zero, -0x1
/* 03F4 */ sw     $t5, 0x10($sp)
/* 03F8 */ lw     $t6, GOT_gDLL_partfx($gp)
/* 03FC */ sw     $zero, 0x14($sp)
/* 0400 */ lw     $a2, GOT_bss($gp)
/* 0404 */ lw     $t6, 0x0($t6)
/* 0408 */ lui    $a3, 0x20
/* 040C */ ori    $a3, $a3, 0x1
/* 0410 */ lw     $t7, 0x0($t6)
/* 0414 */ or     $a0, $s0, $zero
/* 0418 */ addiu  $a1, $zero, 0x425
/* 041C */ lw     $t9, 0x8($t7)  # gDLL_partfx[1]
/* 0420 */ addiu  $a2, $a2, %lo(bss_28)
/* 0424 */ jalr   $t9
/* 0428 */ nop
/* 042C */ lw     $gp, 0x20($sp)
/* 0430 */ addiu  $t8, $zero, -0x1
/* 0434 */ sw     $t8, 0x10($sp)
/* 0438 */ lw     $t0, GOT_gDLL_partfx($gp)
/* 043C */ sw     $zero, 0x14($sp)
/* 0440 */ lw     $a2, GOT_bss($gp)
/* 0444 */ lw     $t0, 0x0($t0)
/* 0448 */ lui    $a3, 0x20
/* 044C */ ori    $a3, $a3, 0x1
/* 0450 */ lw     $t1, 0x0($t0)
/* 0454 */ or     $a0, $s0, $zero
/* 0458 */ addiu  $a1, $zero, 0x426
/* 045C */ lw     $t9, 0x8($t1)  # gDLL_partfx[1]
/* 0460 */ addiu  $a2, $a2, %lo(bss_28)
/* 0464 */ jalr   $t9
/* 0468 */ nop
/* 046C */ lw     $gp, 0x20($sp)
.L470:
/* 0470 */ lw     $ra, 0x24($sp)
.L474:
/* 0474 */ lw     $s0, 0x1C($sp)
/* 0478 */ addiu  $sp, $sp, 0x30
/* 047C */ jr     $ra
/* 0480 */ nop

# export 4
glabel SC_lightfoot_free
/* 0484 */ lui    $gp, 0x0
/* 0488 */ ori    $gp, $gp, 0x0
/* 048C */ nop
/* 0490 */ addiu  $sp, $sp, -0x28
/* 0494 */ sw     $ra, 0x1C($sp)
/* 0498 */ sw     $gp, 0x18($sp)
/* 049C */ sw     $a1, 0x2C($sp)
/* 04A0 */ lw     $t9, GOT_objFreeObjectType($gp)
/* 04A4 */ lw     $t6, 0xB8($a0)
/* 04A8 */ sw     $a0, 0x28($sp)
/* 04AC */ addiu  $a1, $zero, 0x4
/* 04B0 */ jalr   $t9
/* 04B4 */ sw     $t6, 0x24($sp)
/* 04B8 */ lw     $gp, 0x18($sp)
/* 04BC */ lw     $a0, 0x28($sp)
/* 04C0 */ lw     $a1, 0x24($sp)
/* 04C4 */ lw     $t7, GOT_gDLL_baddiecontrol($gp)
/* 04C8 */ addiu  $a2, $zero, 0x20
/* 04CC */ lw     $t7, 0x0($t7)
/* 04D0 */ lw     $t8, 0x0($t7)
/* 04D4 */ lw     $t9, 0x40($t8)  # gDLL_baddiecontrol[15]
/* 04D8 */ jalr   $t9
/* 04DC */ nop
/* 04E0 */ lw     $gp, 0x18($sp)
/* 04E4 */ lw     $a0, 0x28($sp)
/* 04E8 */ lw     $t0, GOT_gDLL_expgfx($gp)
/* 04EC */ lw     $t0, 0x0($t0)
/* 04F0 */ lw     $t1, 0x0($t0)
/* 04F4 */ lw     $t9, 0x18($t1)  # gDLL_expgfx[5]
/* 04F8 */ jalr   $t9
/* 04FC */ nop
/* 0500 */ lw     $gp, 0x18($sp)
/* 0504 */ lw     $ra, 0x1C($sp)
/* 0508 */ addiu  $sp, $sp, 0x28
/* 050C */ jr     $ra
/* 0510 */ nop

# export 5
glabel SC_lightfoot_getModelFlags
/* 0514 */ sw     $a0, 0x0($sp)
/* 0518 */ addiu  $v0, $zero, 0x4B
/* 051C */ jr     $ra
/* 0520 */ nop

# export 6
glabel SC_lightfoot_getStateSize
/* 0524 */ sw     $a0, 0x0($sp)
/* 0528 */ sw     $a1, 0x4($sp)
/* 052C */ addiu  $v0, $zero, 0x414
/* 0530 */ jr     $ra
/* 0534 */ nop

# Holds the sequence while a field of the baddie state (0x3B4) is not 0.
glabel SC_lightfoot_seqCallback
/* 0538 */ sw     $a1, 0x4($sp)
/* 053C */ sw     $a2, 0x8($sp)
/* 0540 */ sw     $a3, 0xC($sp)
/* 0544 */ lw     $t6, 0xDC($a0)
/* 0548 */ lw     $v1, 0xB8($a0)
/* 054C */ beql   $t6, $zero, .L560
/* 0550 */ lbu    $v0, 0x3B4($v1)
/* 0554 */ jr     $ra
/* 0558 */ or     $v0, $zero, $zero
/* 055C */ lbu    $v0, 0x3B4($v1)
.L560:
/* 0560 */ sltu   $t7, $zero, $v0
/* 0564 */ or     $v0, $t7, $zero
/* 0568 */ jr     $ra
/* 056C */ nop

# Finds angle and distance to the player and runs the state machine.
glabel SC_lightfoot_updateFsm
/* 0570 */ lui    $gp, 0x0
/* 0574 */ ori    $gp, $gp, 0x0
/* 0578 */ nop
/* 057C */ addiu  $sp, $sp, -0x38
/* 0580 */ sw     $s1, 0x24($sp)
/* 0584 */ sw     $s0, 0x20($sp)
/* 0588 */ or     $s0, $a0, $zero
/* 058C */ or     $s1, $a1, $zero
/* 0590 */ sw     $ra, 0x2C($sp)
/* 0594 */ sw     $gp, 0x28($sp)
/* 0598 */ sw     $a2, 0x40($sp)
/* 059C */ lw     $t9, GOT_objGetPlayer($gp)
/* 05A0 */ lw     $a3, 0x3F4($s1)
/* 05A4 */ jalr   $t9
/* 05A8 */ sw     $a3, 0x34($sp)
/* 05AC */ lw     $gp, 0x28($sp)
/* 05B0 */ lw     $a3, 0x34($sp)
/* 05B4 */ or     $a0, $s0, $zero
/* 05B8 */ lw     $t8, GOT_gDLL_baddiecontrol($gp)
/* 05BC */ addiu  $t6, $a3, 0x2
/* 05C0 */ addiu  $t7, $a3, 0x4
/* 05C4 */ lw     $t8, 0x0($t8)
/* 05C8 */ sw     $t7, 0x14($sp)
/* 05CC */ sw     $t6, 0x10($sp)
/* 05D0 */ lw     $t9, 0x0($t8)
/* 05D4 */ or     $a1, $v0, $zero
/* 05D8 */ addiu  $a2, $zero, 0x10
/* 05DC */ lw     $t9, 0x14($t9)  # gDLL_baddiecontrol[4]
/* 05E0 */ jalr   $t9
/* 05E4 */ nop
/* 05E8 */ lw     $a3, 0x34($sp)
/* 05EC */ lw     $gp, 0x28($sp)
/* 05F0 */ lw     $t1, 0x40($sp)
/* 05F4 */ lhu    $t0, 0x4($a3)
/* 05F8 */ lui    $at, 0x4F80
/* 05FC */ mtc1   $t0, $f4
/* 0600 */ bgez   $t0, .L614
/* 0604 */ cvt.s.w $f6, $f4
/* 0608 */ mtc1   $at, $f8
/* 060C */ nop
/* 0610 */ add.s  $f6, $f6, $f8
.L614:
/* 0614 */ swc1   $f6, 0x2B8($t1)
/* 0618 */ lw     $t9, GOT_objBlinkEyes($gp)
/* 061C */ or     $a0, $s0, $zero
/* 0620 */ addiu  $a1, $s1, 0x3BC
/* 0624 */ jalr   $t9
/* 0628 */ nop
/* 062C */ lw     $gp, 0x28($sp)
/* 0630 */ lw     $t9, GOT_objGetPlayer($gp)
/* 0634 */ jalr   $t9
/* 0638 */ nop
/* 063C */ lw     $gp, 0x28($sp)
/* 0640 */ lw     $a1, 0x40($sp)
/* 0644 */ lui    $a2, 0x3E2E
/* 0648 */ lw     $t2, GOT_gDLL_baddiecontrol($gp)
/* 064C */ sw     $v0, 0x2C8($a1)
/* 0650 */ ori    $a2, $a2, 0x147B
/* 0654 */ lw     $t2, 0x0($t2)
/* 0658 */ or     $a0, $s0, $zero
/* 065C */ addiu  $a3, $zero, 0x1
/* 0660 */ lw     $t3, 0x0($t2)
/* 0664 */ lw     $t9, 0x2C($t3)  # gDLL_baddiecontrol[10]
/* 0668 */ jalr   $t9
/* 066C */ nop
/* 0670 */ lw     $gp, 0x28($sp)
/* 0674 */ lw     $t4, 0xC0($s0)
/* 0678 */ or     $a0, $s0, $zero
/* 067C */ lw     $t7, GOT_gDLL_objfsa($gp)
/* 0680 */ lw     $t5, GOT_bss($gp)
/* 0684 */ lw     $t6, GOT_bss($gp)
/* 0688 */ sw     $t4, 0x3AC($s1)
/* 068C */ sw     $zero, 0xC0($s0)
/* 0690 */ lw     $t7, 0x0($t7)
/* 0694 */ lw     $at, GOT_D_8008C958($gp)
/* 0698 */ addiu  $t5, $t5, %lo(bss_0)
/* 069C */ addiu  $t6, $t6, %lo(bss_18)
/* 06A0 */ sw     $t6, 0x14($sp)
/* 06A4 */ sw     $t5, 0x10($sp)
/* 06A8 */ lw     $t8, 0x0($t7)
/* 06AC */ lwc1   $f0, 0x0($at)
/* 06B0 */ lw     $a1, 0x40($sp)
/* 06B4 */ lw     $t9, 0x8($t8)  # gDLL_objfsa[1]
/* 06B8 */ mfc1   $a2, $f0
/* 06BC */ mfc1   $a3, $f0
/* 06C0 */ jalr   $t9
/* 06C4 */ nop
/* 06C8 */ lw     $gp, 0x28($sp)
/* 06CC */ lw     $t0, 0x3AC($s1)
/* 06D0 */ or     $a0, $s0, $zero
/* 06D4 */ lw     $t9, GOT_text($gp)
/* 06D8 */ or     $a1, $s1, $zero
/* 06DC */ sw     $t0, 0xC0($s0)
/* 06E0 */ addiu  $t9, $t9, %lo(SC_lightfoot_playEventSounds)
/* 06E4 */ jalr   $t9
/* 06E8 */ nop
/* 06EC */ lw     $gp, 0x28($sp)
/* 06F0 */ lw     $ra, 0x2C($sp)
/* 06F4 */ lw     $s0, 0x20($sp)
/* 06F8 */ lw     $s1, 0x24($sp)
/* 06FC */ jr     $ra
/* 0700 */ addiu  $sp, $sp, 0x38

# Sounds 0x78F to 0x792 and 0x243 by animation events; event 0x800 hits the player.
glabel SC_lightfoot_playEventSounds
/* 0704 */ lui    $gp, 0x0
/* 0708 */ ori    $gp, $gp, 0x0
/* 070C */ nop
/* 0710 */ addiu  $sp, $sp, -0x40
/* 0714 */ sw     $s2, 0x2C($sp)
/* 0718 */ sw     $s1, 0x28($sp)
/* 071C */ or     $s1, $a1, $zero
/* 0720 */ or     $s2, $a0, $zero
/* 0724 */ sw     $ra, 0x34($sp)
/* 0728 */ sw     $gp, 0x30($sp)
/* 072C */ sw     $s0, 0x24($sp)
/* 0730 */ lw     $t6, 0x3F4($s1)
/* 0734 */ addiu  $at, $zero, -0x5
/* 0738 */ sw     $t6, 0x3C($sp)
/* 073C */ lw     $s0, 0x308($s1)
/* 0740 */ andi   $t7, $s0, 0x4
/* 0744 */ beqz   $t7, .L78C
/* 0748 */ and    $t8, $s0, $at
/* 074C */ lw     $t9, GOT_gDLL_amsfx($gp)
/* 0750 */ sw     $t8, 0x308($s1)
/* 0754 */ sw     $zero, 0x18($sp)
/* 0758 */ lw     $t9, 0x0($t9)
/* 075C */ sw     $zero, 0x14($sp)
/* 0760 */ sw     $zero, 0x10($sp)
/* 0764 */ lw     $t0, 0x0($t9)
/* 0768 */ or     $a0, $s2, $zero
/* 076C */ addiu  $a1, $zero, 0x78F
/* 0770 */ lw     $t9, 0xC($t0)  # gDLL_amsfx[2]
/* 0774 */ addiu  $a2, $zero, 0x7F
/* 0778 */ or     $a3, $zero, $zero
/* 077C */ jalr   $t9
/* 0780 */ nop
/* 0784 */ lw     $gp, 0x30($sp)
/* 0788 */ lw     $s0, 0x308($s1)
.L78C:
/* 078C */ andi   $t1, $s0, 0x2
/* 0790 */ beqz   $t1, .L7DC
/* 0794 */ addiu  $at, $zero, -0x3
/* 0798 */ lw     $t3, GOT_gDLL_amsfx($gp)
/* 079C */ and    $t2, $s0, $at
/* 07A0 */ sw     $t2, 0x308($s1)
/* 07A4 */ lw     $t3, 0x0($t3)
/* 07A8 */ sw     $zero, 0x18($sp)
/* 07AC */ sw     $zero, 0x14($sp)
/* 07B0 */ sw     $zero, 0x10($sp)
/* 07B4 */ lw     $t4, 0x0($t3)
/* 07B8 */ or     $a0, $s2, $zero
/* 07BC */ addiu  $a1, $zero, 0x790
/* 07C0 */ lw     $t9, 0xC($t4)  # gDLL_amsfx[2]
/* 07C4 */ addiu  $a2, $zero, 0x7F
/* 07C8 */ or     $a3, $zero, $zero
/* 07CC */ jalr   $t9
/* 07D0 */ nop
/* 07D4 */ lw     $gp, 0x30($sp)
/* 07D8 */ lw     $s0, 0x308($s1)
.L7DC:
/* 07DC */ andi   $t5, $s0, 0x1
/* 07E0 */ beqz   $t5, .L82C
/* 07E4 */ addiu  $at, $zero, -0x2
/* 07E8 */ lw     $t7, GOT_gDLL_amsfx($gp)
/* 07EC */ and    $t6, $s0, $at
/* 07F0 */ sw     $t6, 0x308($s1)
/* 07F4 */ lw     $t7, 0x0($t7)
/* 07F8 */ sw     $zero, 0x18($sp)
/* 07FC */ sw     $zero, 0x14($sp)
/* 0800 */ sw     $zero, 0x10($sp)
/* 0804 */ lw     $t8, 0x0($t7)
/* 0808 */ or     $a0, $s2, $zero
/* 080C */ addiu  $a1, $zero, 0x791
/* 0810 */ lw     $t9, 0xC($t8)  # gDLL_amsfx[2]
/* 0814 */ addiu  $a2, $zero, 0x7F
/* 0818 */ or     $a3, $zero, $zero
/* 081C */ jalr   $t9
/* 0820 */ nop
/* 0824 */ lw     $gp, 0x30($sp)
/* 0828 */ lw     $s0, 0x308($s1)
.L82C:
/* 082C */ andi   $t0, $s0, 0x80
/* 0830 */ beqz   $t0, .L87C
/* 0834 */ addiu  $at, $zero, -0x81
/* 0838 */ lw     $t2, GOT_gDLL_amsfx($gp)
/* 083C */ and    $t1, $s0, $at
/* 0840 */ sw     $t1, 0x308($s1)
/* 0844 */ lw     $t2, 0x0($t2)
/* 0848 */ sw     $zero, 0x18($sp)
/* 084C */ sw     $zero, 0x14($sp)
/* 0850 */ sw     $zero, 0x10($sp)
/* 0854 */ lw     $t3, 0x0($t2)
/* 0858 */ or     $a0, $s2, $zero
/* 085C */ addiu  $a1, $zero, 0x792
/* 0860 */ lw     $t9, 0xC($t3)  # gDLL_amsfx[2]
/* 0864 */ addiu  $a2, $zero, 0x7F
/* 0868 */ or     $a3, $zero, $zero
/* 086C */ jalr   $t9
/* 0870 */ nop
/* 0874 */ lw     $gp, 0x30($sp)
/* 0878 */ lw     $s0, 0x308($s1)
.L87C:
/* 087C */ andi   $t4, $s0, 0x200
/* 0880 */ beqz   $t4, .L98C
/* 0884 */ addiu  $at, $zero, -0x201
/* 0888 */ and    $t5, $s0, $at
/* 088C */ sw     $t5, 0x308($s1)
/* 0890 */ lw     $t9, GOT_mathRnd($gp)
/* 0894 */ or     $a0, $zero, $zero
/* 0898 */ addiu  $a1, $zero, 0x3
/* 089C */ jalr   $t9
/* 08A0 */ nop
/* 08A4 */ lw     $t6, 0x3C($sp)
/* 08A8 */ lw     $gp, 0x30($sp)
/* 08AC */ sll    $t0, $v0, 2
/* 08B0 */ lbu    $t7, 0x9($t6)
/* 08B4 */ lw     $t2, GOT_data($gp)
/* 08B8 */ cfc1   $t9, $31
/* 08BC */ sll    $t8, $t7, 4
/* 08C0 */ addu   $t1, $t8, $t0
/* 08C4 */ addiu  $t2, $t2, %lo(data_9C)
/* 08C8 */ addu   $t3, $t1, $t2
/* 08CC */ addiu  $a1, $zero, 0x1
/* 08D0 */ ctc1   $a1, $31
/* 08D4 */ lwc1   $f4, 0x0($t3)
/* 08D8 */ or     $a0, $s2, $zero
/* 08DC */ lui    $at, 0x4F00
/* 08E0 */ cvt.w.s $f6, $f4
/* 08E4 */ cfc1   $a1, $31
/* 08E8 */ nop
/* 08EC */ andi   $a1, $a1, 0x78
/* 08F0 */ beql   $a1, $zero, .L940
/* 08F4 */ mfc1   $a1, $f6
/* 08F8 */ mtc1   $at, $f6
/* 08FC */ addiu  $a1, $zero, 0x1
/* 0900 */ sub.s  $f6, $f4, $f6
/* 0904 */ ctc1   $a1, $31
/* 0908 */ nop
/* 090C */ cvt.w.s $f6, $f6
/* 0910 */ cfc1   $a1, $31
/* 0914 */ nop
/* 0918 */ andi   $a1, $a1, 0x78
/* 091C */ bnez   $a1, .L934
/* 0920 */ nop
/* 0924 */ mfc1   $a1, $f6
/* 0928 */ lui    $at, 0x8000
/* 092C */ b      .L94C
/* 0930 */ or     $a1, $a1, $at
.L934:
/* 0934 */ b      .L94C
/* 0938 */ addiu  $a1, $zero, -0x1
/* 093C */ mfc1   $a1, $f6
.L940:
/* 0940 */ nop
/* 0944 */ bltz   $a1, .L934
/* 0948 */ nop
.L94C:
/* 094C */ lw     $t5, GOT_gDLL_amsfx($gp)
/* 0950 */ sw     $zero, 0x10($sp)
/* 0954 */ sw     $zero, 0x14($sp)
/* 0958 */ lw     $t5, 0x0($t5)
/* 095C */ sw     $zero, 0x18($sp)
/* 0960 */ ctc1   $t9, $31
/* 0964 */ lw     $t6, 0x0($t5)
/* 0968 */ andi   $t4, $a1, 0xFFFF
/* 096C */ or     $a1, $t4, $zero
/* 0970 */ lw     $t9, 0xC($t6)  # gDLL_amsfx[2]
/* 0974 */ addiu  $a2, $zero, 0x7F
/* 0978 */ or     $a3, $zero, $zero
/* 097C */ jalr   $t9
/* 0980 */ nop
/* 0984 */ lw     $gp, 0x30($sp)
/* 0988 */ lw     $s0, 0x308($s1)
.L98C:
/* 098C */ andi   $t7, $s0, 0x40
/* 0990 */ beqz   $t7, .L9DC
/* 0994 */ addiu  $at, $zero, -0x41
/* 0998 */ lw     $t0, GOT_gDLL_amsfx($gp)
/* 099C */ and    $t8, $s0, $at
/* 09A0 */ sw     $t8, 0x308($s1)
/* 09A4 */ lw     $t0, 0x0($t0)
/* 09A8 */ sw     $zero, 0x18($sp)
/* 09AC */ sw     $zero, 0x14($sp)
/* 09B0 */ sw     $zero, 0x10($sp)
/* 09B4 */ lw     $t1, 0x0($t0)
/* 09B8 */ or     $a0, $s2, $zero
/* 09BC */ addiu  $a1, $zero, 0x243
/* 09C0 */ lw     $t9, 0xC($t1)  # gDLL_amsfx[2]
/* 09C4 */ addiu  $a2, $zero, 0x7F
/* 09C8 */ or     $a3, $zero, $zero
/* 09CC */ jalr   $t9
/* 09D0 */ nop
/* 09D4 */ lw     $gp, 0x30($sp)
/* 09D8 */ lw     $s0, 0x308($s1)
.L9DC:
/* 09DC */ andi   $t2, $s0, 0x800
/* 09E0 */ beqz   $t2, .LA5C
/* 09E4 */ addiu  $at, $zero, -0x801
/* 09E8 */ and    $t3, $s0, $at
/* 09EC */ sw     $t3, 0x308($s1)
/* 09F0 */ lw     $t9, GOT_objGetPlayer($gp)
/* 09F4 */ jalr   $t9
/* 09F8 */ nop
/* 09FC */ lw     $gp, 0x30($sp)
/* 0A00 */ addiu  $t4, $zero, 0x1
/* 0A04 */ sw     $t4, 0x10($sp)
/* 0A08 */ lw     $t9, GOT_objAddHit($gp)
/* 0A0C */ or     $a0, $v0, $zero
/* 0A10 */ or     $a1, $s2, $zero
/* 0A14 */ addiu  $a2, $zero, 0x18
/* 0A18 */ jalr   $t9
/* 0A1C */ addiu  $a3, $zero, 0x1
/* 0A20 */ lw     $gp, 0x30($sp)
/* 0A24 */ sw     $zero, 0x10($sp)
/* 0A28 */ sw     $zero, 0x14($sp)
/* 0A2C */ lw     $t5, GOT_gDLL_amsfx($gp)
/* 0A30 */ sw     $zero, 0x18($sp)
/* 0A34 */ or     $a0, $s2, $zero
/* 0A38 */ lw     $t5, 0x0($t5)
/* 0A3C */ addiu  $a1, $zero, 0x8D3
/* 0A40 */ addiu  $a2, $zero, 0x7F
/* 0A44 */ lw     $t6, 0x0($t5)
/* 0A48 */ or     $a3, $zero, $zero
/* 0A4C */ lw     $t9, 0xC($t6)  # gDLL_amsfx[2]
/* 0A50 */ jalr   $t9
/* 0A54 */ nop
/* 0A58 */ lw     $gp, 0x30($sp)
.LA5C:
/* 0A5C */ lw     $ra, 0x34($sp)
/* 0A60 */ lw     $s0, 0x24($sp)
/* 0A64 */ lw     $s1, 0x28($sp)
/* 0A68 */ lw     $s2, 0x2C($sp)
/* 0A6C */ jr     $ra
/* 0A70 */ addiu  $sp, $sp, 0x40

# Creates one of two objects and throws it to where the player is.
glabel SC_lightfoot_throwObject
/* 0A74 */ lui    $gp, 0x0
/* 0A78 */ ori    $gp, $gp, 0x0
/* 0A7C */ nop
/* 0A80 */ addiu  $sp, $sp, -0x30
/* 0A84 */ sw     $s0, 0x1C($sp)
/* 0A88 */ or     $s0, $a0, $zero
/* 0A8C */ sw     $ra, 0x24($sp)
/* 0A90 */ sw     $gp, 0x20($sp)
/* 0A94 */ lw     $t9, GOT_mathRnd($gp)
/* 0A98 */ or     $a0, $zero, $zero
/* 0A9C */ addiu  $a1, $zero, 0x1
/* 0AA0 */ jalr   $t9
/* 0AA4 */ nop
/* 0AA8 */ lw     $gp, 0x20($sp)
/* 0AAC */ sll    $t6, $v0, 1
/* 0AB0 */ addiu  $a0, $zero, 0x30
/* 0AB4 */ lw     $t7, GOT_data($gp)
/* 0AB8 */ lw     $t9, GOT_objNewPlacement($gp)
/* 0ABC */ addiu  $t7, $t7, %lo(data_BC)
/* 0AC0 */ addu   $t8, $t6, $t7
/* 0AC4 */ jalr   $t9
/* 0AC8 */ lh     $a1, 0x0($t8)
/* 0ACC */ lw     $gp, 0x20($sp)
/* 0AD0 */ addiu  $a3, $zero, -0x1
/* 0AD4 */ addiu  $t9, $zero, 0x14
/* 0AD8 */ lw     $at, GOT_bss($gp)
/* 0ADC */ or     $a0, $v0, $zero
/* 0AE0 */ addiu  $a1, $zero, 0x5
/* 0AE4 */ sw     $v0, %lo(bss_40)($at)
/* 0AE8 */ sb     $t9, 0x1A($v0)
/* 0AEC */ sh     $a3, 0x2C($v0)
/* 0AF0 */ sh     $a3, 0x1C($v0)
/* 0AF4 */ sh     $a3, 0x24($v0)
/* 0AF8 */ lwc1   $f4, 0xC($s0)
/* 0AFC */ lui    $at, 0x4120
/* 0B00 */ mtc1   $at, $f8
/* 0B04 */ swc1   $f4, 0x8($v0)
/* 0B08 */ lwc1   $f6, 0x10($s0)
/* 0B0C */ add.s  $f10, $f6, $f8
/* 0B10 */ swc1   $f10, 0xC($v0)
/* 0B14 */ lwc1   $f16, 0x14($s0)
/* 0B18 */ swc1   $f16, 0x10($v0)
/* 0B1C */ lw     $t9, GOT_objSetupObject($gp)
/* 0B20 */ lw     $t0, 0x30($s0)
/* 0B24 */ lb     $a2, 0xAC($s0)
/* 0B28 */ jalr   $t9
/* 0B2C */ sw     $t0, 0x10($sp)
/* 0B30 */ lw     $gp, 0x20($sp)
/* 0B34 */ lw     $at, GOT_bss($gp)
/* 0B38 */ beqz   $v0, .LBF4
/* 0B3C */ sw     $v0, %lo(bss_44)($at)
/* 0B40 */ lw     $t1, GOT_osTvType($gp)
/* 0B44 */ addiu  $at, $zero, 0x1
/* 0B48 */ lw     $t1, 0x0($t1)
/* 0B4C */ bne    $t1, $at, .LB60
/* 0B50 */ lui    $at, 0x4270
/* 0B54 */ mtc1   $at, $f0
/* 0B58 */ b      .LB6C
/* 0B5C */ nop
.LB60:
/* 0B60 */ lui    $at, 0x4248
/* 0B64 */ mtc1   $at, $f0
/* 0B68 */ nop
.LB6C:
/* 0B6C */ lw     $t9, GOT_objGetPlayer($gp)
/* 0B70 */ swc1   $f0, 0x2C($sp)
/* 0B74 */ jalr   $t9
/* 0B78 */ nop
/* 0B7C */ lw     $gp, 0x20($sp)
/* 0B80 */ lwc1   $f0, 0x2C($sp)
/* 0B84 */ lw     $at, GOT_bss($gp)
/* 0B88 */ lw     $a0, GOT_bss($gp)
/* 0B8C */ sw     $v0, %lo(bss_48)($at)
/* 0B90 */ lwc1   $f4, 0xC($s0)
/* 0B94 */ lwc1   $f18, 0xC($v0)
/* 0B98 */ lwc1   $f10, 0x10($s0)
/* 0B9C */ lwc1   $f8, 0x10($v0)
/* 0BA0 */ sub.s  $f6, $f18, $f4
/* 0BA4 */ lui    $at, 0x4120
/* 0BA8 */ mtc1   $at, $f18
/* 0BAC */ sub.s  $f16, $f8, $f10
/* 0BB0 */ lwc1   $f8, 0x14($s0)
/* 0BB4 */ lw     $a0, %lo(bss_44)($a0)
/* 0BB8 */ div.s  $f2, $f6, $f0
/* 0BBC */ lwc1   $f6, 0x14($v0)
/* 0BC0 */ lw     $t2, 0x68($a0)
/* 0BC4 */ add.s  $f4, $f16, $f18
/* 0BC8 */ lw     $t3, 0x0($t2)
/* 0BCC */ sub.s  $f10, $f6, $f8
/* 0BD0 */ lw     $t9, 0x2C($t3)
/* 0BD4 */ div.s  $f12, $f4, $f0
/* 0BD8 */ mfc1   $a1, $f2
/* 0BDC */ div.s  $f14, $f10, $f0
/* 0BE0 */ mfc1   $a2, $f12
/* 0BE4 */ mfc1   $a3, $f14
/* 0BE8 */ jalr   $t9
/* 0BEC */ nop
/* 0BF0 */ lw     $gp, 0x20($sp)
.LBF4:
/* 0BF4 */ lw     $ra, 0x24($sp)
/* 0BF8 */ lw     $s0, 0x1C($sp)
/* 0BFC */ addiu  $sp, $sp, 0x30
/* 0C00 */ jr     $ra
/* 0C04 */ nop

# Plays one of seven random animations and looks at the player.
glabel SC_lightfoot_stateIdle
/* 0C08 */ lui    $gp, 0x0
/* 0C0C */ ori    $gp, $gp, 0x0
/* 0C10 */ nop
/* 0C14 */ addiu  $sp, $sp, -0x30
/* 0C18 */ sw     $s0, 0x14($sp)
/* 0C1C */ or     $s0, $a1, $zero
/* 0C20 */ sw     $ra, 0x1C($sp)
/* 0C24 */ sw     $gp, 0x18($sp)
/* 0C28 */ sw     $a0, 0x30($sp)
/* 0C2C */ sw     $a2, 0x38($sp)
/* 0C30 */ lw     $t6, 0x30($sp)
/* 0C34 */ lw     $t7, 0xB8($t6)
/* 0C38 */ or     $a0, $t6, $zero
/* 0C3C */ sw     $t7, 0x2C($sp)
/* 0C40 */ lw     $t8, 0x2C8($s0)
/* 0C44 */ beqz   $t8, .LC64
/* 0C48 */ sw     $t8, 0x24($sp)
/* 0C4C */ lw     $t9, GOT_objTurnHeadTo($gp)
/* 0C50 */ or     $a1, $t8, $zero
/* 0C54 */ addiu  $a2, $t7, 0x3BC
/* 0C58 */ jalr   $t9
/* 0C5C */ addiu  $a3, $zero, 0x19
/* 0C60 */ lw     $gp, 0x18($sp)
.LC64:
/* 0C64 */ lb     $t1, 0x272($s0)
/* 0C68 */ lw     $t0, 0x2C($sp)
/* 0C6C */ bnez   $t1, .LC80
/* 0C70 */ lw     $v1, 0x3F4($t0)
/* 0C74 */ lb     $t2, 0x33A($s0)
/* 0C78 */ beql   $t2, $zero, .LCDC
/* 0C7C */ lw     $t9, 0x2C($sp)
.LC80:
/* 0C80 */ sb     $zero, 0x8($v1)
/* 0C84 */ lw     $t9, GOT_mathRnd($gp)
/* 0C88 */ sw     $v1, 0x28($sp)
/* 0C8C */ or     $a0, $zero, $zero
/* 0C90 */ jalr   $t9
/* 0C94 */ addiu  $a1, $zero, 0x6
/* 0C98 */ lw     $gp, 0x18($sp)
/* 0C9C */ lw     $v1, 0x28($sp)
/* 0CA0 */ andi   $t3, $v0, 0xFFFF
/* 0CA4 */ lw     $t5, GOT_data($gp)
/* 0CA8 */ sh     $v0, 0x6($v1)
/* 0CAC */ lw     $t9, GOT_objSetAnim($gp)
/* 0CB0 */ sll    $t4, $t3, 1
/* 0CB4 */ addiu  $t5, $t5, %lo(data_8)
/* 0CB8 */ addu   $t8, $t4, $t5
/* 0CBC */ lh     $a1, 0x0($t8)
/* 0CC0 */ lw     $a0, 0x30($sp)
/* 0CC4 */ addiu  $a2, $zero, 0x0
/* 0CC8 */ jalr   $t9
/* 0CCC */ or     $a3, $zero, $zero
/* 0CD0 */ lw     $gp, 0x18($sp)
/* 0CD4 */ lw     $v1, 0x28($sp)
/* 0CD8 */ lw     $t9, 0x2C($sp)
.LCDC:
/* 0CDC */ lhu    $t6, 0x4($v1)
/* 0CE0 */ lhu    $t7, 0x3E2($t9)
/* 0CE4 */ slt    $at, $t6, $t7
/* 0CE8 */ beql   $at, $zero, .LD3C
/* 0CEC */ lhu    $t5, 0x6($v1)
/* 0CF0 */ lh     $t0, 0x268($s0)
/* 0CF4 */ addiu  $at, $zero, 0x1
/* 0CF8 */ beql   $t0, $at, .LD3C
/* 0CFC */ lhu    $t5, 0x6($v1)
/* 0D00 */ lhu    $t1, 0x6($v1)
/* 0D04 */ lw     $t3, GOT_data($gp)
/* 0D08 */ lui    $at, 0x40A0
/* 0D0C */ sll    $t2, $t1, 2
/* 0D10 */ addiu  $t3, $t3, %lo(data_18)
/* 0D14 */ addu   $t4, $t2, $t3
/* 0D18 */ lwc1   $f4, 0x0($t4)
/* 0D1C */ mtc1   $at, $f6
/* 0D20 */ lwc1   $f10, 0x10($v1)
/* 0D24 */ mul.s  $f8, $f4, $f6
/* 0D28 */ nop
/* 0D2C */ mul.s  $f16, $f8, $f10
/* 0D30 */ b      .LD5C
/* 0D34 */ swc1   $f16, 0x298($s0)
/* 0D38 */ lhu    $t5, 0x6($v1)
.LD3C:
/* 0D3C */ lw     $t9, GOT_data($gp)
/* 0D40 */ lwc1   $f4, 0x10($v1)
/* 0D44 */ sll    $t8, $t5, 2
/* 0D48 */ addiu  $t9, $t9, %lo(data_18)
/* 0D4C */ addu   $t6, $t8, $t9
/* 0D50 */ lwc1   $f18, 0x0($t6)
/* 0D54 */ mul.s  $f6, $f18, $f4
/* 0D58 */ swc1   $f6, 0x298($s0)
.LD5C:
/* 0D5C */ lw     $t7, GOT_gDLL_objfsa($gp)
/* 0D60 */ lw     $a0, 0x30($sp)
/* 0D64 */ or     $a1, $s0, $zero
/* 0D68 */ lw     $t7, 0x0($t7)
/* 0D6C */ lw     $a2, 0x38($sp)
/* 0D70 */ or     $a3, $zero, $zero
/* 0D74 */ lw     $t0, 0x0($t7)
/* 0D78 */ lw     $t9, 0x20($t0)  # gDLL_objfsa[7]
/* 0D7C */ jalr   $t9
/* 0D80 */ nop
/* 0D84 */ lw     $gp, 0x18($sp)
/* 0D88 */ or     $v0, $zero, $zero
/* 0D8C */ lw     $ra, 0x1C($sp)
/* 0D90 */ lw     $s0, 0x14($sp)
/* 0D94 */ addiu  $sp, $sp, 0x30
/* 0D98 */ jr     $ra
/* 0D9C */ nop

# Turns to the player (animations 0x10 and 0x11).
glabel SC_lightfoot_stateTurn
/* 0DA0 */ lui    $gp, 0x0
/* 0DA4 */ ori    $gp, $gp, 0x0
/* 0DA8 */ nop
/* 0DAC */ addiu  $sp, $sp, -0x40
/* 0DB0 */ sw     $s1, 0x1C($sp)
/* 0DB4 */ sw     $s0, 0x18($sp)
/* 0DB8 */ or     $s0, $a0, $zero
/* 0DBC */ or     $s1, $a1, $zero
/* 0DC0 */ sw     $ra, 0x24($sp)
/* 0DC4 */ sw     $gp, 0x20($sp)
/* 0DC8 */ sw     $a2, 0x48($sp)
/* 0DCC */ lw     $t6, 0x2C8($s1)
/* 0DD0 */ lw     $v0, 0xB8($s0)
/* 0DD4 */ or     $a0, $s0, $zero
/* 0DD8 */ beqz   $t6, .LE00
/* 0DDC */ sw     $t6, 0x2C($sp)
/* 0DE0 */ lw     $t9, GOT_objTurnHeadTo($gp)
/* 0DE4 */ or     $a1, $t6, $zero
/* 0DE8 */ addiu  $a2, $v0, 0x3BC
/* 0DEC */ addiu  $a3, $zero, 0x19
/* 0DF0 */ jalr   $t9
/* 0DF4 */ sw     $v0, 0x3C($sp)
/* 0DF8 */ lw     $gp, 0x20($sp)
/* 0DFC */ lw     $v0, 0x3C($sp)
.LE00:
/* 0E00 */ lb     $t8, 0x272($s1)
/* 0E04 */ lw     $v1, 0x3F4($v0)
/* 0E08 */ bnez   $t8, .LE18
/* 0E0C */ lh     $t0, 0x2($v1)
/* 0E10 */ lb     $t9, 0x33A($s1)
/* 0E14 */ beqz   $t9, .LE80
.LE18:
/* 0E18 */ slti   $at, $t0, 0x7FFF
/* 0E1C */ beqz   $at, .LE54
/* 0E20 */ sb     $zero, 0x8($v1)
/* 0E24 */ lw     $t9, GOT_objSetAnim($gp)
/* 0E28 */ or     $a0, $s0, $zero
/* 0E2C */ addiu  $a1, $zero, 0x11
/* 0E30 */ addiu  $a2, $zero, 0x0
/* 0E34 */ or     $a3, $zero, $zero
/* 0E38 */ sw     $v1, 0x38($sp)
/* 0E3C */ jalr   $t9
/* 0E40 */ sh     $t0, 0x36($sp)
/* 0E44 */ lw     $gp, 0x20($sp)
/* 0E48 */ lw     $v1, 0x38($sp)
/* 0E4C */ b      .LE80
/* 0E50 */ lh     $t0, 0x36($sp)
.LE54:
/* 0E54 */ lw     $t9, GOT_objSetAnim($gp)
/* 0E58 */ or     $a0, $s0, $zero
/* 0E5C */ addiu  $a1, $zero, 0x10
/* 0E60 */ addiu  $a2, $zero, 0x0
/* 0E64 */ or     $a3, $zero, $zero
/* 0E68 */ sw     $v1, 0x38($sp)
/* 0E6C */ jalr   $t9
/* 0E70 */ sh     $t0, 0x36($sp)
/* 0E74 */ lw     $gp, 0x20($sp)
/* 0E78 */ lw     $v1, 0x38($sp)
/* 0E7C */ lh     $t0, 0x36($sp)
.LE80:
/* 0E80 */ mtc1   $t0, $f4
/* 0E84 */ mtc1   $zero, $f6
/* 0E88 */ cvt.s.w $f0, $f4
/* 0E8C */ c.lt.s $f0, $f6
/* 0E90 */ nop
/* 0E94 */ bc1fl  .LEA8
/* 0E98 */ mov.s  $f2, $f0
/* 0E9C */ b      .LEA8
/* 0EA0 */ neg.s  $f2, $f0
/* 0EA4 */ mov.s  $f2, $f0
.LEA8:
/* 0EA8 */ lw     $at, GOT_ro($gp)
/* 0EAC */ lwc1   $f4, 0x10($v1)
/* 0EB0 */ lwc1   $f12, %lo(ro_0)($at)
/* 0EB4 */ lw     $at, GOT_ro($gp)
/* 0EB8 */ lwc1   $f8, %lo(ro_4)($at)
/* 0EBC */ lw     $at, GOT_ro($gp)
/* 0EC0 */ div.s  $f10, $f2, $f8
/* 0EC4 */ lwc1   $f16, %lo(ro_8)($at)
/* 0EC8 */ mul.s  $f18, $f10, $f16
/* 0ECC */ nop
/* 0ED0 */ mul.s  $f6, $f18, $f4
/* 0ED4 */ swc1   $f6, 0x298($s1)
/* 0ED8 */ lwc1   $f8, 0x298($s1)
/* 0EDC */ c.lt.s $f8, $f12
/* 0EE0 */ nop
/* 0EE4 */ bc1f   .LEF8
/* 0EE8 */ nop
/* 0EEC */ lwc1   $f10, 0x10($v1)
/* 0EF0 */ mul.s  $f16, $f10, $f12
/* 0EF4 */ swc1   $f16, 0x298($s1)
.LEF8:
/* 0EF8 */ lw     $at, GOT_D_8008C958($gp)
/* 0EFC */ lh     $t5, 0x0($s0)
/* 0F00 */ lw     $t7, GOT_gDLL_objfsa($gp)
/* 0F04 */ lwc1   $f18, 0x0($at)
/* 0F08 */ lui    $at, 0x4140
/* 0F0C */ mtc1   $at, $f6
/* 0F10 */ mul.s  $f4, $f0, $f18
/* 0F14 */ or     $a0, $s0, $zero
/* 0F18 */ or     $a1, $s1, $zero
/* 0F1C */ or     $a3, $zero, $zero
/* 0F20 */ div.s  $f8, $f4, $f6
/* 0F24 */ trunc.w.s $f10, $f8
/* 0F28 */ mfc1   $t4, $f10
/* 0F2C */ nop
/* 0F30 */ addu   $t6, $t5, $t4
/* 0F34 */ sh     $t6, 0x0($s0)
/* 0F38 */ lw     $t7, 0x0($t7)
/* 0F3C */ lw     $a2, 0x48($sp)
/* 0F40 */ lw     $t8, 0x0($t7)
/* 0F44 */ lw     $t9, 0x20($t8)  # gDLL_objfsa[7]
/* 0F48 */ jalr   $t9
/* 0F4C */ nop
/* 0F50 */ lw     $gp, 0x20($sp)
/* 0F54 */ or     $v0, $zero, $zero
/* 0F58 */ lw     $ra, 0x24($sp)
/* 0F5C */ lw     $s0, 0x18($sp)
/* 0F60 */ lw     $s1, 0x1C($sp)
/* 0F64 */ jr     $ra
/* 0F68 */ addiu  $sp, $sp, 0x40

# Runs from the player and turns away from walls; removes itself after a time if told.
glabel SC_lightfoot_stateFlee
/* 0F6C */ lui    $gp, 0x0
/* 0F70 */ ori    $gp, $gp, 0x0
/* 0F74 */ nop
/* 0F78 */ addiu  $sp, $sp, -0x38
/* 0F7C */ lw     $at, GOT_ro($gp)
/* 0F80 */ sw     $s0, 0x24($sp)
/* 0F84 */ or     $s0, $a0, $zero
/* 0F88 */ sw     $ra, 0x2C($sp)
/* 0F8C */ sw     $gp, 0x28($sp)
/* 0F90 */ sw     $a1, 0x3C($sp)
/* 0F94 */ sw     $a2, 0x40($sp)
/* 0F98 */ lwc1   $f0, %lo(ro_C)($at)
/* 0F9C */ lw     $v0, 0xB8($s0)
/* 0FA0 */ lui    $at, 0x4F80
/* 0FA4 */ lw     $t0, 0x3F4($v0)
/* 0FA8 */ lhu    $t6, 0x4($t0)
/* 0FAC */ mtc1   $t6, $f4
/* 0FB0 */ bgez   $t6, .LFC4
/* 0FB4 */ cvt.s.w $f6, $f4
/* 0FB8 */ mtc1   $at, $f8
/* 0FBC */ nop
/* 0FC0 */ add.s  $f6, $f6, $f8
.LFC4:
/* 0FC4 */ lhu    $t7, 0x3E2($v0)
/* 0FC8 */ lui    $at, 0x4F80
/* 0FCC */ mtc1   $t7, $f10
/* 0FD0 */ bgez   $t7, .LFE4
/* 0FD4 */ cvt.s.w $f16, $f10
/* 0FD8 */ mtc1   $at, $f18
/* 0FDC */ nop
/* 0FE0 */ add.s  $f16, $f16, $f18
.LFE4:
/* 0FE4 */ div.s  $f4, $f6, $f16
/* 0FE8 */ lui    $at, 0x3F80
/* 0FEC */ mtc1   $at, $f8
/* 0FF0 */ lw     $at, GOT_ro($gp)
/* 0FF4 */ lwc1   $f16, 0x10($t0)
/* 0FF8 */ lw     $t8, 0x3C($sp)
/* 0FFC */ lwc1   $f18, %lo(ro_10)($at)
/* 1000 */ sub.s  $f10, $f8, $f4
/* 1004 */ mul.s  $f6, $f10, $f18
/* 1008 */ nop
/* 100C */ mul.s  $f8, $f6, $f16
/* 1010 */ c.lt.s $f8, $f0
/* 1014 */ swc1   $f8, 0x298($t8)
/* 1018 */ bc1f   .L102C
/* 101C */ nop
/* 1020 */ lwc1   $f4, 0x10($t0)
/* 1024 */ mul.s  $f10, $f4, $f0
/* 1028 */ swc1   $f10, 0x298($t8)
.L102C:
/* 102C */ lbu    $t9, 0x3B0($v0)
/* 1030 */ andi   $t1, $t9, 0x2
/* 1034 */ beql   $t1, $zero, .L1090
/* 1038 */ lwc1   $f0, 0xC($t0)
/* 103C */ lwc1   $f0, 0xC($t0)
/* 1040 */ mtc1   $zero, $f18
/* 1044 */ nop
/* 1048 */ c.le.s $f0, $f18
/* 104C */ nop
/* 1050 */ bc1f   .L1078
/* 1054 */ nop
/* 1058 */ lw     $t9, GOT_objFreeObject($gp)
/* 105C */ or     $a0, $s0, $zero
/* 1060 */ sw     $t0, 0x30($sp)
/* 1064 */ jalr   $t9
/* 1068 */ nop
/* 106C */ lw     $gp, 0x28($sp)
/* 1070 */ b      .L11DC
/* 1074 */ lw     $t0, 0x30($sp)
.L1078:
/* 1078 */ lw     $at, GOT_D_8008C958($gp)
/* 107C */ lwc1   $f6, 0x0($at)
/* 1080 */ sub.s  $f16, $f0, $f6
/* 1084 */ b      .L11DC
/* 1088 */ swc1   $f16, 0xC($t0)
/* 108C */ lwc1   $f0, 0xC($t0)
.L1090:
/* 1090 */ mtc1   $zero, $f8
/* 1094 */ nop
/* 1098 */ c.le.s $f0, $f8
/* 109C */ nop
/* 10A0 */ bc1f   .L11CC
/* 10A4 */ nop
/* 10A8 */ lw     $t9, GOT_mathRnd($gp)
/* 10AC */ or     $a0, $zero, $zero
/* 10B0 */ addiu  $a1, $zero, 0x3
/* 10B4 */ jalr   $t9
/* 10B8 */ sw     $t0, 0x30($sp)
/* 10BC */ lw     $t0, 0x30($sp)
/* 10C0 */ lw     $gp, 0x28($sp)
/* 10C4 */ sll    $t4, $v0, 2
/* 10C8 */ lbu    $t2, 0x9($t0)
/* 10CC */ lw     $t6, GOT_data($gp)
/* 10D0 */ cfc1   $t8, $31
/* 10D4 */ sll    $t3, $t2, 4
/* 10D8 */ addu   $t5, $t3, $t4
/* 10DC */ addiu  $t6, $t6, %lo(data_9C)
/* 10E0 */ addu   $t7, $t5, $t6
/* 10E4 */ addiu  $a1, $zero, 0x1
/* 10E8 */ ctc1   $a1, $31
/* 10EC */ lwc1   $f4, 0x0($t7)
/* 10F0 */ or     $a0, $s0, $zero
/* 10F4 */ lui    $at, 0x4F00
/* 10F8 */ cvt.w.s $f10, $f4
/* 10FC */ cfc1   $a1, $31
/* 1100 */ nop
/* 1104 */ andi   $a1, $a1, 0x78
/* 1108 */ beql   $a1, $zero, .L1158
/* 110C */ mfc1   $a1, $f10
/* 1110 */ mtc1   $at, $f10
/* 1114 */ addiu  $a1, $zero, 0x1
/* 1118 */ sub.s  $f10, $f4, $f10
/* 111C */ ctc1   $a1, $31
/* 1120 */ nop
/* 1124 */ cvt.w.s $f10, $f10
/* 1128 */ cfc1   $a1, $31
/* 112C */ nop
/* 1130 */ andi   $a1, $a1, 0x78
/* 1134 */ bnez   $a1, .L114C
/* 1138 */ nop
/* 113C */ mfc1   $a1, $f10
/* 1140 */ lui    $at, 0x8000
/* 1144 */ b      .L1164
/* 1148 */ or     $a1, $a1, $at
.L114C:
/* 114C */ b      .L1164
/* 1150 */ addiu  $a1, $zero, -0x1
/* 1154 */ mfc1   $a1, $f10
.L1158:
/* 1158 */ nop
/* 115C */ bltz   $a1, .L114C
/* 1160 */ nop
.L1164:
/* 1164 */ lw     $t1, GOT_gDLL_amsfx($gp)
/* 1168 */ sw     $zero, 0x10($sp)
/* 116C */ sw     $zero, 0x14($sp)
/* 1170 */ lw     $t1, 0x0($t1)
/* 1174 */ sw     $zero, 0x18($sp)
/* 1178 */ andi   $t9, $a1, 0xFFFF
/* 117C */ lw     $t2, 0x0($t1)
/* 1180 */ or     $a1, $t9, $zero
/* 1184 */ ctc1   $t8, $31
/* 1188 */ lw     $t9, 0xC($t2)  # gDLL_amsfx[2]
/* 118C */ addiu  $a2, $zero, 0x7F
/* 1190 */ or     $a3, $zero, $zero
/* 1194 */ jalr   $t9
/* 1198 */ nop
/* 119C */ lw     $gp, 0x28($sp)
/* 11A0 */ addiu  $a0, $zero, 0x96
/* 11A4 */ addiu  $a1, $zero, 0x190
/* 11A8 */ lw     $t9, GOT_mathRnd($gp)
/* 11AC */ jalr   $t9
/* 11B0 */ nop
/* 11B4 */ mtc1   $v0, $f18
/* 11B8 */ lw     $t0, 0x30($sp)
/* 11BC */ lw     $gp, 0x28($sp)
/* 11C0 */ cvt.s.w $f6, $f18
/* 11C4 */ b      .L11DC
/* 11C8 */ swc1   $f6, 0xC($t0)
.L11CC:
/* 11CC */ lw     $at, GOT_D_8008C958($gp)
/* 11D0 */ lwc1   $f16, 0x0($at)
/* 11D4 */ sub.s  $f8, $f0, $f16
/* 11D8 */ swc1   $f8, 0xC($t0)
.L11DC:
/* 11DC */ lw     $t3, 0x3C($sp)
/* 11E0 */ lb     $t4, 0x272($t3)
/* 11E4 */ bnel   $t4, $zero, .L11FC
/* 11E8 */ lbu    $v0, 0x8($t0)
/* 11EC */ lb     $t5, 0x33A($t3)
/* 11F0 */ beql   $t5, $zero, .L1314
/* 11F4 */ lbu    $t6, 0x8($t0)
/* 11F8 */ lbu    $v0, 0x8($t0)
.L11FC:
/* 11FC */ beqz   $v0, .L120C
/* 1200 */ addiu  $t6, $v0, -0x1
/* 1204 */ b      .L12A8
/* 1208 */ sb     $t6, 0x8($t0)
.L120C:
/* 120C */ lw     $t7, GOT_gDLL_baddiecontrol($gp)
/* 1210 */ sw     $t0, 0x30($sp)
/* 1214 */ or     $a0, $s0, $zero
/* 1218 */ lw     $t7, 0x0($t7)
/* 121C */ lw     $a1, 0x3C($sp)
/* 1220 */ lui    $a2, 0x4248
/* 1224 */ lw     $t8, 0x0($t7)
/* 1228 */ lw     $t9, 0x18($t8)  # gDLL_baddiecontrol[5]
/* 122C */ jalr   $t9
/* 1230 */ nop
/* 1234 */ andi   $t1, $v0, 0x1
/* 1238 */ lw     $gp, 0x28($sp)
/* 123C */ bnez   $t1, .L12A8
/* 1240 */ lw     $t0, 0x30($sp)
/* 1244 */ andi   $v1, $v0, 0xFF
/* 1248 */ andi   $t2, $v1, 0x4
/* 124C */ beqz   $t2, .L126C
/* 1250 */ andi   $t6, $v1, 0x2
/* 1254 */ lh     $t4, 0x0($s0)
/* 1258 */ addiu  $t5, $zero, 0x3
/* 125C */ addiu  $t3, $t4, 0x7FF8
/* 1260 */ sh     $t3, 0x0($s0)
/* 1264 */ b      .L12A8
/* 1268 */ sb     $t5, 0x8($t0)
.L126C:
/* 126C */ beqz   $t6, .L128C
/* 1270 */ andi   $t1, $v1, 0x8
/* 1274 */ lh     $t7, 0x0($s0)
/* 1278 */ addiu  $t9, $zero, 0x3
/* 127C */ addiu  $t8, $t7, -0x3FFC
/* 1280 */ sh     $t8, 0x0($s0)
/* 1284 */ b      .L12A8
/* 1288 */ sb     $t9, 0x8($t0)
.L128C:
/* 128C */ beqz   $t1, .L12A8
/* 1290 */ nop
/* 1294 */ lh     $t2, 0x0($s0)
/* 1298 */ addiu  $t3, $zero, 0x3
/* 129C */ addiu  $t4, $t2, 0x3FFC
/* 12A0 */ sh     $t4, 0x0($s0)
/* 12A4 */ sb     $t3, 0x8($t0)
.L12A8:
/* 12A8 */ lw     $at, GOT_ro($gp)
/* 12AC */ lw     $t5, 0x3C($sp)
/* 12B0 */ addiu  $a2, $zero, 0x0
/* 12B4 */ lwc1   $f4, %lo(ro_14)($at)
/* 12B8 */ lwc1   $f10, 0x298($t5)
/* 12BC */ or     $a3, $zero, $zero
/* 12C0 */ or     $a0, $s0, $zero
/* 12C4 */ c.lt.s $f4, $f10
/* 12C8 */ addiu  $a1, $zero, 0x22
/* 12CC */ bc1f   .L12F4
/* 12D0 */ nop
/* 12D4 */ lw     $t9, GOT_objSetAnim($gp)
/* 12D8 */ or     $a0, $s0, $zero
/* 12DC */ addiu  $a1, $zero, 0x23
/* 12E0 */ jalr   $t9
/* 12E4 */ sw     $t0, 0x30($sp)
/* 12E8 */ lw     $gp, 0x28($sp)
/* 12EC */ b      .L1310
/* 12F0 */ lw     $t0, 0x30($sp)
.L12F4:
/* 12F4 */ lw     $t9, GOT_objSetAnim($gp)
/* 12F8 */ addiu  $a2, $zero, 0x0
/* 12FC */ or     $a3, $zero, $zero
/* 1300 */ jalr   $t9
/* 1304 */ sw     $t0, 0x30($sp)
/* 1308 */ lw     $gp, 0x28($sp)
/* 130C */ lw     $t0, 0x30($sp)
.L1310:
/* 1310 */ lbu    $t6, 0x8($t0)
.L1314:
/* 1314 */ bnez   $t6, .L1360
/* 1318 */ nop
/* 131C */ lhu    $t7, 0x2($t0)
/* 1320 */ lw     $at, GOT_D_8008C958($gp)
/* 1324 */ lh     $t3, 0x0($s0)
/* 1328 */ addiu  $t8, $t7, -0x7FFF
/* 132C */ mtc1   $t8, $f18
/* 1330 */ lwc1   $f16, 0x0($at)
/* 1334 */ lui    $at, 0x3E80
/* 1338 */ cvt.s.w $f6, $f18
/* 133C */ mtc1   $at, $f4
/* 1340 */ mul.s  $f8, $f6, $f16
/* 1344 */ nop
/* 1348 */ mul.s  $f10, $f8, $f4
/* 134C */ trunc.w.s $f18, $f10
/* 1350 */ mfc1   $t4, $f18
/* 1354 */ nop
/* 1358 */ addu   $t5, $t3, $t4
/* 135C */ sh     $t5, 0x0($s0)
.L1360:
/* 1360 */ lw     $t6, GOT_gDLL_objfsa($gp)
/* 1364 */ or     $a0, $s0, $zero
/* 1368 */ lw     $a1, 0x3C($sp)
/* 136C */ lw     $t6, 0x0($t6)
/* 1370 */ lw     $a2, 0x40($sp)
/* 1374 */ addiu  $a3, $zero, 0x1
/* 1378 */ lw     $t7, 0x0($t6)
/* 137C */ lw     $t9, 0x20($t7)  # gDLL_objfsa[7]
/* 1380 */ jalr   $t9
/* 1384 */ nop
/* 1388 */ lw     $gp, 0x28($sp)
/* 138C */ or     $v0, $zero, $zero
/* 1390 */ lw     $ra, 0x2C($sp)
/* 1394 */ lw     $s0, 0x24($sp)
/* 1398 */ addiu  $sp, $sp, 0x38
/* 139C */ jr     $ra
/* 13A0 */ nop

# Plays 13 animations in order at its place, sets its bit, then state 4.
glabel SC_lightfoot_stateAnimList
/* 13A4 */ lui    $gp, 0x0
/* 13A8 */ ori    $gp, $gp, 0x0
/* 13AC */ nop
/* 13B0 */ addiu  $sp, $sp, -0x38
/* 13B4 */ sw     $s1, 0x1C($sp)
/* 13B8 */ sw     $s0, 0x18($sp)
/* 13BC */ or     $s0, $a0, $zero
/* 13C0 */ or     $s1, $a1, $zero
/* 13C4 */ sw     $ra, 0x24($sp)
/* 13C8 */ sw     $gp, 0x20($sp)
/* 13CC */ sw     $a2, 0x40($sp)
/* 13D0 */ lw     $v0, 0xB8($s0)
/* 13D4 */ lw     $t6, 0x2C8($s1)
/* 13D8 */ or     $a0, $s0, $zero
/* 13DC */ lw     $v1, 0x3F4($v0)
/* 13E0 */ beqz   $t6, .L1408
/* 13E4 */ sw     $t6, 0x28($sp)
/* 13E8 */ lw     $t9, GOT_objTurnHeadTo($gp)
/* 13EC */ or     $a1, $t6, $zero
/* 13F0 */ addiu  $a2, $v0, 0x3BC
/* 13F4 */ addiu  $a3, $zero, 0x19
/* 13F8 */ jalr   $t9
/* 13FC */ sw     $v1, 0x30($sp)
/* 1400 */ lw     $gp, 0x20($sp)
/* 1404 */ lw     $v1, 0x30($sp)
.L1408:
/* 1408 */ lb     $t8, 0x33A($s1)
/* 140C */ bnel   $t8, $zero, .L1424
/* 1410 */ lb     $t1, 0x272($s1)
/* 1414 */ lb     $t9, 0x272($s1)
/* 1418 */ beql   $t9, $zero, .L14E8
/* 141C */ lhu    $t7, 0x6($v1)
/* 1420 */ lb     $t1, 0x272($s1)
.L1424:
/* 1424 */ lw     $v0, 0x4C($s0)
/* 1428 */ or     $a0, $s0, $zero
/* 142C */ beqz   $t1, .L144C
/* 1430 */ addiu  $a2, $zero, 0x0
/* 1434 */ sh     $zero, 0x6($v1)
/* 1438 */ lwc1   $f4, 0x8($v0)
/* 143C */ swc1   $f4, 0xC($s0)
/* 1440 */ lwc1   $f6, 0x10($v0)
/* 1444 */ b      .L1458
/* 1448 */ swc1   $f6, 0x14($s0)
.L144C:
/* 144C */ lhu    $t2, 0x6($v1)
/* 1450 */ addiu  $t3, $t2, 0x1
/* 1454 */ sh     $t3, 0x6($v1)
.L1458:
/* 1458 */ lhu    $t0, 0x6($v1)
/* 145C */ slti   $at, $t0, 0xD
/* 1460 */ bnez   $at, .L14BC
/* 1464 */ sll    $t4, $t0, 1
/* 1468 */ sh     $zero, 0x6($v1)
/* 146C */ lwc1   $f8, 0x8($v0)
/* 1470 */ addiu  $a1, $zero, 0x1
/* 1474 */ swc1   $f8, 0xC($s0)
/* 1478 */ lwc1   $f10, 0x10($v0)
/* 147C */ swc1   $f10, 0x14($s0)
/* 1480 */ lw     $t9, GOT_bitTableSet($gp)
/* 1484 */ lh     $a0, 0x1A($v0)
/* 1488 */ sw     $v0, 0x2C($sp)
/* 148C */ jalr   $t9
/* 1490 */ nop
/* 1494 */ lw     $gp, 0x20($sp)
/* 1498 */ lw     $v0, 0x2C($sp)
/* 149C */ or     $a1, $zero, $zero
/* 14A0 */ lw     $t9, GOT_bitTableSet($gp)
/* 14A4 */ lh     $a0, 0x30($v0)
/* 14A8 */ jalr   $t9
/* 14AC */ nop
/* 14B0 */ lw     $gp, 0x20($sp)
/* 14B4 */ b      .L1538
/* 14B8 */ addiu  $v0, $zero, 0x5
.L14BC:
/* 14BC */ lw     $t5, GOT_data($gp)
/* 14C0 */ lw     $t9, GOT_objSetAnim($gp)
/* 14C4 */ or     $a3, $zero, $zero
/* 14C8 */ addiu  $t5, $t5, %lo(data_34)
/* 14CC */ addu   $t6, $t4, $t5
/* 14D0 */ lh     $a1, 0x0($t6)
/* 14D4 */ jalr   $t9
/* 14D8 */ sw     $v1, 0x30($sp)
/* 14DC */ lw     $gp, 0x20($sp)
/* 14E0 */ lw     $v1, 0x30($sp)
/* 14E4 */ lhu    $t7, 0x6($v1)
.L14E8:
/* 14E8 */ lw     $t9, GOT_data($gp)
/* 14EC */ lwc1   $f18, 0x10($v1)
/* 14F0 */ sll    $t8, $t7, 2
/* 14F4 */ addiu  $t9, $t9, %lo(data_50)
/* 14F8 */ addu   $t1, $t8, $t9
/* 14FC */ lwc1   $f16, 0x0($t1)
/* 1500 */ lw     $t2, GOT_gDLL_objfsa($gp)
/* 1504 */ or     $a0, $s0, $zero
/* 1508 */ mul.s  $f4, $f16, $f18
/* 150C */ or     $a1, $s1, $zero
/* 1510 */ addiu  $a3, $zero, 0x1
/* 1514 */ swc1   $f4, 0x298($s1)
/* 1518 */ lw     $t2, 0x0($t2)
/* 151C */ lw     $a2, 0x40($sp)
/* 1520 */ lw     $t3, 0x0($t2)
/* 1524 */ lw     $t9, 0x20($t3)  # gDLL_objfsa[7]
/* 1528 */ jalr   $t9
/* 152C */ nop
/* 1530 */ lw     $gp, 0x20($sp)
/* 1534 */ or     $v0, $zero, $zero
.L1538:
/* 1538 */ lw     $ra, 0x24($sp)
/* 153C */ lw     $s0, 0x18($sp)
/* 1540 */ lw     $s1, 0x1C($sp)
/* 1544 */ jr     $ra
/* 1548 */ addiu  $sp, $sp, 0x38

# Back at its placement; one of four random animations.
glabel SC_lightfoot_stateIdleAtHome
/* 154C */ lui    $gp, 0x0
/* 1550 */ ori    $gp, $gp, 0x0
/* 1554 */ nop
/* 1558 */ addiu  $sp, $sp, -0x38
/* 155C */ sw     $s1, 0x1C($sp)
/* 1560 */ sw     $s0, 0x18($sp)
/* 1564 */ or     $s0, $a0, $zero
/* 1568 */ or     $s1, $a1, $zero
/* 156C */ sw     $ra, 0x24($sp)
/* 1570 */ sw     $gp, 0x20($sp)
/* 1574 */ sw     $a2, 0x40($sp)
/* 1578 */ lw     $v0, 0xB8($s0)
/* 157C */ lw     $t6, 0x2C8($s1)
/* 1580 */ or     $a0, $s0, $zero
/* 1584 */ lw     $t0, 0x3F4($v0)
/* 1588 */ beqz   $t6, .L15B0
/* 158C */ sw     $t6, 0x28($sp)
/* 1590 */ lw     $t9, GOT_objTurnHeadTo($gp)
/* 1594 */ or     $a1, $t6, $zero
/* 1598 */ addiu  $a2, $v0, 0x3BC
/* 159C */ addiu  $a3, $zero, 0x19
/* 15A0 */ jalr   $t9
/* 15A4 */ sw     $t0, 0x30($sp)
/* 15A8 */ lw     $gp, 0x20($sp)
/* 15AC */ lw     $t0, 0x30($sp)
.L15B0:
/* 15B0 */ lb     $t8, 0x33A($s1)
/* 15B4 */ or     $a0, $zero, $zero
/* 15B8 */ addiu  $a1, $zero, 0x3
/* 15BC */ bnez   $t8, .L15D0
/* 15C0 */ nop
/* 15C4 */ lb     $t9, 0x272($s1)
/* 15C8 */ beql   $t9, $zero, .L163C
/* 15CC */ lhu    $t5, 0x6($t0)
.L15D0:
/* 15D0 */ lw     $t9, GOT_mathRnd($gp)
/* 15D4 */ lw     $v1, 0x4C($s0)
/* 15D8 */ sw     $t0, 0x30($sp)
/* 15DC */ jalr   $t9
/* 15E0 */ sw     $v1, 0x2C($sp)
/* 15E4 */ lw     $t0, 0x30($sp)
/* 15E8 */ lw     $v1, 0x2C($sp)
/* 15EC */ lw     $gp, 0x20($sp)
/* 15F0 */ sh     $v0, 0x6($t0)
/* 15F4 */ lwc1   $f4, 0x8($v1)
/* 15F8 */ lw     $t3, GOT_data($gp)
/* 15FC */ or     $a0, $s0, $zero
/* 1600 */ swc1   $f4, 0xC($s0)
/* 1604 */ lwc1   $f6, 0x10($v1)
/* 1608 */ addiu  $t3, $t3, %lo(data_84)
/* 160C */ addiu  $a2, $zero, 0x0
/* 1610 */ swc1   $f6, 0x14($s0)
/* 1614 */ lhu    $t1, 0x6($t0)
/* 1618 */ lw     $t9, GOT_objSetAnim($gp)
/* 161C */ or     $a3, $zero, $zero
/* 1620 */ sll    $t2, $t1, 1
/* 1624 */ addu   $t4, $t2, $t3
/* 1628 */ jalr   $t9
/* 162C */ lh     $a1, 0x0($t4)
/* 1630 */ lw     $gp, 0x20($sp)
/* 1634 */ lw     $t0, 0x30($sp)
/* 1638 */ lhu    $t5, 0x6($t0)
.L163C:
/* 163C */ lw     $t7, GOT_data($gp)
/* 1640 */ lwc1   $f10, 0x10($t0)
/* 1644 */ sll    $t6, $t5, 2
/* 1648 */ addiu  $t7, $t7, %lo(data_8C)
/* 164C */ addu   $t8, $t6, $t7
/* 1650 */ lwc1   $f8, 0x0($t8)
/* 1654 */ lw     $t9, GOT_gDLL_objfsa($gp)
/* 1658 */ or     $a0, $s0, $zero
/* 165C */ mul.s  $f16, $f8, $f10
/* 1660 */ or     $a1, $s1, $zero
/* 1664 */ addiu  $a3, $zero, 0x1
/* 1668 */ swc1   $f16, 0x298($s1)
/* 166C */ lw     $t9, 0x0($t9)
/* 1670 */ lw     $a2, 0x40($sp)
/* 1674 */ lw     $t1, 0x0($t9)
/* 1678 */ lw     $t9, 0x20($t1)  # gDLL_objfsa[7]
/* 167C */ jalr   $t9
/* 1680 */ nop
/* 1684 */ lw     $gp, 0x20($sp)
/* 1688 */ or     $v0, $zero, $zero
/* 168C */ lw     $ra, 0x24($sp)
/* 1690 */ lw     $s0, 0x18($sp)
/* 1694 */ lw     $s1, 0x1C($sp)
/* 1698 */ jr     $ra
/* 169C */ addiu  $sp, $sp, 0x38

# Cries out, turns about 195 degrees left or right and runs.
glabel SC_lightfoot_stateRunAbout
/* 16A0 */ lui    $gp, 0x0
/* 16A4 */ ori    $gp, $gp, 0x0
/* 16A8 */ nop
/* 16AC */ addiu  $sp, $sp, -0x38
/* 16B0 */ sw     $s0, 0x24($sp)
/* 16B4 */ or     $s0, $a0, $zero
/* 16B8 */ sw     $ra, 0x2C($sp)
/* 16BC */ sw     $gp, 0x28($sp)
/* 16C0 */ sw     $a1, 0x3C($sp)
/* 16C4 */ sw     $a2, 0x40($sp)
/* 16C8 */ lw     $t6, 0x3C($sp)
/* 16CC */ lw     $v0, 0xB8($s0)
/* 16D0 */ or     $a0, $zero, $zero
/* 16D4 */ lb     $t7, 0x272($t6)
/* 16D8 */ beqz   $t7, .L1838
/* 16DC */ nop
/* 16E0 */ lw     $t9, GOT_mathRnd($gp)
/* 16E4 */ lw     $t8, 0x3F4($v0)
/* 16E8 */ addiu  $a1, $zero, 0x3
/* 16EC */ jalr   $t9
/* 16F0 */ sw     $t8, 0x30($sp)
/* 16F4 */ lw     $t9, 0x30($sp)
/* 16F8 */ lw     $gp, 0x28($sp)
/* 16FC */ sll    $t2, $v0, 2
/* 1700 */ lbu    $t0, 0x9($t9)
/* 1704 */ lw     $t4, GOT_data($gp)
/* 1708 */ cfc1   $t6, $31
/* 170C */ sll    $t1, $t0, 4
/* 1710 */ addu   $t3, $t1, $t2
/* 1714 */ addiu  $t4, $t4, %lo(data_9C)
/* 1718 */ addu   $t5, $t3, $t4
/* 171C */ addiu  $a1, $zero, 0x1
/* 1720 */ ctc1   $a1, $31
/* 1724 */ lwc1   $f4, 0x0($t5)
/* 1728 */ or     $a0, $s0, $zero
/* 172C */ lui    $at, 0x4F00
/* 1730 */ cvt.w.s $f6, $f4
/* 1734 */ cfc1   $a1, $31
/* 1738 */ nop
/* 173C */ andi   $a1, $a1, 0x78
/* 1740 */ beql   $a1, $zero, .L1790
/* 1744 */ mfc1   $a1, $f6
/* 1748 */ mtc1   $at, $f6
/* 174C */ addiu  $a1, $zero, 0x1
/* 1750 */ sub.s  $f6, $f4, $f6
/* 1754 */ ctc1   $a1, $31
/* 1758 */ nop
/* 175C */ cvt.w.s $f6, $f6
/* 1760 */ cfc1   $a1, $31
/* 1764 */ nop
/* 1768 */ andi   $a1, $a1, 0x78
/* 176C */ bnez   $a1, .L1784
/* 1770 */ nop
/* 1774 */ mfc1   $a1, $f6
/* 1778 */ lui    $at, 0x8000
/* 177C */ b      .L179C
/* 1780 */ or     $a1, $a1, $at
.L1784:
/* 1784 */ b      .L179C
/* 1788 */ addiu  $a1, $zero, -0x1
/* 178C */ mfc1   $a1, $f6
.L1790:
/* 1790 */ nop
/* 1794 */ bltz   $a1, .L1784
/* 1798 */ nop
.L179C:
/* 179C */ lw     $t8, GOT_gDLL_amsfx($gp)
/* 17A0 */ sw     $zero, 0x10($sp)
/* 17A4 */ sw     $zero, 0x14($sp)
/* 17A8 */ lw     $t8, 0x0($t8)
/* 17AC */ sw     $zero, 0x18($sp)
/* 17B0 */ ctc1   $t6, $31
/* 17B4 */ lw     $t9, 0x0($t8)
/* 17B8 */ andi   $t7, $a1, 0xFFFF
/* 17BC */ or     $a1, $t7, $zero
/* 17C0 */ lw     $t9, 0xC($t9)  # gDLL_amsfx[2]
/* 17C4 */ addiu  $a2, $zero, 0x7F
/* 17C8 */ or     $a3, $zero, $zero
/* 17CC */ jalr   $t9
/* 17D0 */ nop
/* 17D4 */ lw     $gp, 0x28($sp)
/* 17D8 */ or     $a0, $zero, $zero
/* 17DC */ addiu  $a1, $zero, 0x1
/* 17E0 */ lw     $t9, GOT_mathRnd($gp)
/* 17E4 */ jalr   $t9
/* 17E8 */ nop
/* 17EC */ beqz   $v0, .L1808
/* 17F0 */ lw     $gp, 0x28($sp)
/* 17F4 */ lh     $t0, 0x0($s0)
/* 17F8 */ ori    $at, $zero, 0x8AA9
/* 17FC */ addu   $t1, $t0, $at
/* 1800 */ b      .L181C
/* 1804 */ sh     $t1, 0x0($s0)
.L1808:
/* 1808 */ lh     $t2, 0x0($s0)
/* 180C */ lui    $at, 0xFFFF
/* 1810 */ ori    $at, $at, 0x7557
/* 1814 */ addu   $t3, $t2, $at
/* 1818 */ sh     $t3, 0x0($s0)
.L181C:
/* 181C */ lw     $t9, GOT_objSetAnim($gp)
/* 1820 */ or     $a0, $s0, $zero
/* 1824 */ addiu  $a1, $zero, 0x23
/* 1828 */ addiu  $a2, $zero, 0x0
/* 182C */ jalr   $t9
/* 1830 */ or     $a3, $zero, $zero
/* 1834 */ lw     $gp, 0x28($sp)
.L1838:
/* 1838 */ lw     $at, GOT_ro($gp)
/* 183C */ lw     $a1, 0x3C($sp)
/* 1840 */ lw     $t5, GOT_gDLL_objfsa($gp)
/* 1844 */ lwc1   $f8, %lo(ro_18)($at)
/* 1848 */ or     $a0, $s0, $zero
/* 184C */ addiu  $a3, $zero, 0x1
/* 1850 */ swc1   $f8, 0x298($a1)
/* 1854 */ lw     $t5, 0x0($t5)
/* 1858 */ lw     $a2, 0x40($sp)
/* 185C */ lw     $t6, 0x0($t5)
/* 1860 */ lw     $t9, 0x20($t6)  # gDLL_objfsa[7]
/* 1864 */ jalr   $t9
/* 1868 */ nop
/* 186C */ lw     $gp, 0x28($sp)
/* 1870 */ or     $v0, $zero, $zero
/* 1874 */ lw     $ra, 0x2C($sp)
/* 1878 */ lw     $s0, 0x24($sp)
/* 187C */ addiu  $sp, $sp, 0x38
/* 1880 */ jr     $ra
/* 1884 */ nop

# Idle, turn or flee by the distance; bit 0x61C leads to logicTalk.
glabel SC_lightfoot_logicAvoidPlayer
/* 1888 */ lui    $gp, 0x0
/* 188C */ ori    $gp, $gp, 0x0
/* 1890 */ nop
/* 1894 */ addiu  $sp, $sp, -0x28
/* 1898 */ sw     $ra, 0x1C($sp)
/* 189C */ sw     $gp, 0x18($sp)
/* 18A0 */ sw     $a2, 0x30($sp)
/* 18A4 */ or     $a3, $a0, $zero
/* 18A8 */ lw     $t6, 0x2C8($a1)
/* 18AC */ lw     $a2, 0xB8($a3)
/* 18B0 */ beql   $t6, $zero, .L19DC
/* 18B4 */ or     $v0, $zero, $zero
/* 18B8 */ lb     $t7, 0x273($a1)
/* 18BC */ addiu  $a0, $zero, 0x61C
/* 18C0 */ bnez   $t7, .L18D4
/* 18C4 */ nop
/* 18C8 */ lb     $t8, 0x33A($a1)
/* 18CC */ beql   $t8, $zero, .L19DC
/* 18D0 */ or     $v0, $zero, $zero
.L18D4:
/* 18D4 */ lw     $t9, GOT_bitTableGet($gp)
/* 18D8 */ sw     $a1, 0x2C($sp)
/* 18DC */ sw     $a2, 0x24($sp)
/* 18E0 */ jalr   $t9
/* 18E4 */ sw     $a3, 0x28($sp)
/* 18E8 */ lw     $gp, 0x18($sp)
/* 18EC */ lw     $a1, 0x2C($sp)
/* 18F0 */ lw     $a2, 0x24($sp)
/* 18F4 */ beqz   $v0, .L1904
/* 18F8 */ lw     $a3, 0x28($sp)
/* 18FC */ b      .L19DC
/* 1900 */ addiu  $v0, $zero, 0x2
.L1904:
/* 1904 */ lw     $v1, 0x3F4($a2)
/* 1908 */ lhu    $t0, 0x3E2($a2)
/* 190C */ lhu    $t9, 0x4($v1)
/* 1910 */ slt    $at, $t9, $t0
/* 1914 */ beql   $at, $zero, .L1948
/* 1918 */ lh     $v0, 0x2($v1)
/* 191C */ lw     $t1, GOT_gDLL_objfsa($gp)
/* 1920 */ or     $a0, $a3, $zero
/* 1924 */ addiu  $a2, $zero, 0x2
/* 1928 */ lw     $t1, 0x0($t1)
/* 192C */ lw     $t2, 0x0($t1)
/* 1930 */ lw     $t9, 0x14($t2)  # gDLL_objfsa[4]
/* 1934 */ jalr   $t9
/* 1938 */ nop
/* 193C */ b      .L19D8
/* 1940 */ lw     $gp, 0x18($sp)
/* 1944 */ lh     $v0, 0x2($v1)
.L1948:
/* 1948 */ mtc1   $zero, $f6
/* 194C */ mtc1   $v0, $f4
/* 1950 */ nop
/* 1954 */ cvt.s.w $f0, $f4
/* 1958 */ c.lt.s $f0, $f6
/* 195C */ nop
/* 1960 */ bc1fl  .L1974
/* 1964 */ mov.s  $f2, $f0
/* 1968 */ b      .L1974
/* 196C */ neg.s  $f2, $f0
/* 1970 */ mov.s  $f2, $f0
.L1974:
/* 1974 */ lw     $at, GOT_ro($gp)
/* 1978 */ lwc1   $f8, %lo(ro_1C)($at)
/* 197C */ c.lt.s $f2, $f8
/* 1980 */ nop
/* 1984 */ bc1f   .L19B4
/* 1988 */ nop
/* 198C */ lw     $t3, GOT_gDLL_objfsa($gp)
/* 1990 */ or     $a0, $a3, $zero
/* 1994 */ or     $a2, $zero, $zero
/* 1998 */ lw     $t3, 0x0($t3)
/* 199C */ lw     $t4, 0x0($t3)
/* 19A0 */ lw     $t9, 0x14($t4)  # gDLL_objfsa[4]
/* 19A4 */ jalr   $t9
/* 19A8 */ nop
/* 19AC */ b      .L19D8
/* 19B0 */ lw     $gp, 0x18($sp)
.L19B4:
/* 19B4 */ lw     $t5, GOT_gDLL_objfsa($gp)
/* 19B8 */ or     $a0, $a3, $zero
/* 19BC */ addiu  $a2, $zero, 0x1
/* 19C0 */ lw     $t5, 0x0($t5)
/* 19C4 */ lw     $t6, 0x0($t5)
/* 19C8 */ lw     $t9, 0x14($t6)  # gDLL_objfsa[4]
/* 19CC */ jalr   $t9
/* 19D0 */ nop
/* 19D4 */ lw     $gp, 0x18($sp)
.L19D8:
/* 19D8 */ or     $v0, $zero, $zero
.L19DC:
/* 19DC */ lw     $ra, 0x1C($sp)
/* 19E0 */ addiu  $sp, $sp, 0x28
/* 19E4 */ jr     $ra
/* 19E8 */ nop

# Turns to the player; when activated plays sequences 0 to 2 in turn.
glabel SC_lightfoot_logicTalk
/* 19EC */ lui    $gp, 0x0
/* 19F0 */ ori    $gp, $gp, 0x0
/* 19F4 */ nop
/* 19F8 */ addiu  $sp, $sp, -0x30
/* 19FC */ sw     $ra, 0x1C($sp)
/* 1A00 */ sw     $gp, 0x18($sp)
/* 1A04 */ sw     $a1, 0x34($sp)
/* 1A08 */ sw     $a2, 0x38($sp)
/* 1A0C */ or     $a3, $a0, $zero
/* 1A10 */ lw     $t6, 0x34($sp)
/* 1A14 */ lw     $a2, 0xB8($a3)
/* 1A18 */ lw     $t7, 0x2C8($t6)
/* 1A1C */ beql   $t7, $zero, .L1B7C
/* 1A20 */ or     $v0, $zero, $zero
/* 1A24 */ lw     $v0, 0x3F4($a2)
/* 1A28 */ lh     $v1, 0x2($v0)
/* 1A2C */ bgez   $v1, .L1A44
/* 1A30 */ andi   $a0, $v1, 0xFFFF
/* 1A34 */ negu   $a0, $v1
/* 1A38 */ andi   $t8, $a0, 0xFFFF
/* 1A3C */ b      .L1A44
/* 1A40 */ or     $a0, $t8, $zero
.L1A44:
/* 1A44 */ slti   $at, $a0, 0x1770
/* 1A48 */ beqz   $at, .L1AFC
/* 1A4C */ or     $v1, $a0, $zero
/* 1A50 */ lbu    $t9, 0xAF($a3)
/* 1A54 */ or     $a0, $zero, $zero
/* 1A58 */ ori    $a1, $zero, 0x8000
/* 1A5C */ andi   $t0, $t9, 0x1
/* 1A60 */ beql   $t0, $zero, .L1B00
/* 1A64 */ lw     $t6, 0x34($sp)
/* 1A68 */ lw     $t9, GOT_joyMaskButtons($gp)
/* 1A6C */ sw     $v0, 0x28($sp)
/* 1A70 */ sw     $v1, 0x20($sp)
/* 1A74 */ jalr   $t9
/* 1A78 */ sw     $a3, 0x30($sp)
/* 1A7C */ lw     $v0, 0x28($sp)
/* 1A80 */ addiu  $a1, $zero, 0x1
/* 1A84 */ lw     $gp, 0x18($sp)
/* 1A88 */ lbu    $a0, 0x14($v0)
/* 1A8C */ lw     $v1, 0x20($sp)
/* 1A90 */ lw     $a3, 0x30($sp)
/* 1A94 */ beq    $a1, $a0, .L1AA4
/* 1A98 */ nop
/* 1A9C */ sw     $a1, 0xE0($a3)
/* 1AA0 */ lbu    $a0, 0x14($v0)
.L1AA4:
/* 1AA4 */ lw     $t1, GOT_gDLL_animseq($gp)
/* 1AA8 */ sw     $v0, 0x28($sp)
/* 1AAC */ sw     $v1, 0x20($sp)
/* 1AB0 */ lw     $t1, 0x0($t1)
/* 1AB4 */ sw     $a3, 0x30($sp)
/* 1AB8 */ or     $a1, $a3, $zero
/* 1ABC */ lw     $t2, 0x0($t1)
/* 1AC0 */ addiu  $a2, $zero, -0x1
/* 1AC4 */ lw     $t9, 0x48($t2)  # gDLL_animseq[17]
/* 1AC8 */ jalr   $t9
/* 1ACC */ nop
/* 1AD0 */ lw     $v0, 0x28($sp)
/* 1AD4 */ lw     $gp, 0x18($sp)
/* 1AD8 */ lw     $v1, 0x20($sp)
/* 1ADC */ lbu    $t3, 0x14($v0)
/* 1AE0 */ lw     $a3, 0x30($sp)
/* 1AE4 */ addiu  $t4, $t3, 0x1
/* 1AE8 */ andi   $t5, $t4, 0xFF
/* 1AEC */ slti   $at, $t5, 0x3
/* 1AF0 */ bnez   $at, .L1AFC
/* 1AF4 */ sb     $t4, 0x14($v0)
/* 1AF8 */ sb     $zero, 0x14($v0)
.L1AFC:
/* 1AFC */ lw     $t6, 0x34($sp)
.L1B00:
/* 1B00 */ slti   $at, $v1, 0x222
/* 1B04 */ lb     $t7, 0x273($t6)
/* 1B08 */ bnez   $t7, .L1B1C
/* 1B0C */ nop
/* 1B10 */ lb     $t8, 0x33A($t6)
/* 1B14 */ beql   $t8, $zero, .L1B7C
/* 1B18 */ or     $v0, $zero, $zero
.L1B1C:
/* 1B1C */ beqz   $at, .L1B50
/* 1B20 */ nop
/* 1B24 */ lw     $t0, GOT_gDLL_objfsa($gp)
/* 1B28 */ or     $a0, $a3, $zero
/* 1B2C */ lw     $a1, 0x34($sp)
/* 1B30 */ lw     $t0, 0x0($t0)
/* 1B34 */ or     $a2, $zero, $zero
/* 1B38 */ lw     $t1, 0x0($t0)
/* 1B3C */ lw     $t9, 0x14($t1)  # gDLL_objfsa[4]
/* 1B40 */ jalr   $t9
/* 1B44 */ nop
/* 1B48 */ b      .L1B78
/* 1B4C */ lw     $gp, 0x18($sp)
.L1B50:
/* 1B50 */ lw     $t2, GOT_gDLL_objfsa($gp)
/* 1B54 */ or     $a0, $a3, $zero
/* 1B58 */ lw     $a1, 0x34($sp)
/* 1B5C */ lw     $t2, 0x0($t2)
/* 1B60 */ addiu  $a2, $zero, 0x1
/* 1B64 */ lw     $t3, 0x0($t2)
/* 1B68 */ lw     $t9, 0x14($t3)  # gDLL_objfsa[4]
/* 1B6C */ jalr   $t9
/* 1B70 */ nop
/* 1B74 */ lw     $gp, 0x18($sp)
.L1B78:
/* 1B78 */ or     $v0, $zero, $zero
.L1B7C:
/* 1B7C */ lw     $ra, 0x1C($sp)
/* 1B80 */ addiu  $sp, $sp, 0x30
/* 1B84 */ jr     $ra
/* 1B88 */ nop

# Runs its animation list by a bit; at another bit runs about six times and vanishes.
glabel SC_lightfoot_logicWork
/* 1B8C */ lui    $gp, 0x0
/* 1B90 */ ori    $gp, $gp, 0x0
/* 1B94 */ nop
/* 1B98 */ addiu  $sp, $sp, -0x30
/* 1B9C */ sw     $a2, 0x38($sp)
/* 1BA0 */ or     $a2, $a0, $zero
/* 1BA4 */ sw     $ra, 0x1C($sp)
/* 1BA8 */ sw     $gp, 0x18($sp)
/* 1BAC */ sw     $a0, 0x30($sp)
/* 1BB0 */ lb     $t6, 0x33A($a1)
/* 1BB4 */ lw     $v1, 0xB8($a2)
/* 1BB8 */ lw     $v0, 0x4C($a2)
/* 1BBC */ beqz   $t6, .L1D74
/* 1BC0 */ lw     $a3, 0x3F4($v1)
/* 1BC4 */ lh     $a0, 0x1C($v0)
/* 1BC8 */ lw     $t9, GOT_bitTableGet($gp)
/* 1BCC */ sw     $a3, 0x24($sp)
/* 1BD0 */ sw     $a2, 0x30($sp)
/* 1BD4 */ sw     $a1, 0x34($sp)
/* 1BD8 */ sw     $v1, 0x28($sp)
/* 1BDC */ jalr   $t9
/* 1BE0 */ sw     $v0, 0x2C($sp)
/* 1BE4 */ lw     $gp, 0x18($sp)
/* 1BE8 */ lw     $v1, 0x28($sp)
/* 1BEC */ lw     $a1, 0x34($sp)
/* 1BF0 */ beqz   $v0, .L1C04
/* 1BF4 */ lw     $a3, 0x24($sp)
/* 1BF8 */ lbu    $t7, 0x3B0($v1)
/* 1BFC */ ori    $t8, $t7, 0x1
/* 1C00 */ sb     $t8, 0x3B0($v1)
.L1C04:
/* 1C04 */ lbu    $t9, 0x3B0($v1)
/* 1C08 */ andi   $t0, $t9, 0x1
/* 1C0C */ beql   $t0, $zero, .L1D20
/* 1C10 */ lh     $t4, 0x26C($a1)
/* 1C14 */ lh     $t1, 0x26C($a1)
/* 1C18 */ addiu  $at, $zero, 0x5
/* 1C1C */ beql   $t1, $at, .L1C64
/* 1C20 */ lbu    $v0, 0x8($a3)
/* 1C24 */ lw     $t3, GOT_gDLL_objfsa($gp)
/* 1C28 */ addiu  $t2, $zero, 0x6
/* 1C2C */ sb     $t2, 0x8($a3)
/* 1C30 */ lw     $t3, 0x0($t3)
/* 1C34 */ sw     $a3, 0x24($sp)
/* 1C38 */ sw     $v1, 0x28($sp)
/* 1C3C */ lw     $t4, 0x0($t3)
/* 1C40 */ lw     $a0, 0x30($sp)
/* 1C44 */ addiu  $a2, $zero, 0x5
/* 1C48 */ lw     $t9, 0x14($t4)  # gDLL_objfsa[4]
/* 1C4C */ jalr   $t9
/* 1C50 */ nop
/* 1C54 */ lw     $gp, 0x18($sp)
/* 1C58 */ lw     $v1, 0x28($sp)
/* 1C5C */ lw     $a3, 0x24($sp)
/* 1C60 */ lbu    $v0, 0x8($a3)
.L1C64:
/* 1C64 */ blez   $v0, .L1D74
/* 1C68 */ addiu  $t5, $v0, -0x1
/* 1C6C */ andi   $a0, $t5, 0xFF
/* 1C70 */ bnez   $a0, .L1CE0
/* 1C74 */ sb     $t5, 0x8($a3)
/* 1C78 */ lw     $t6, 0x2C($sp)
/* 1C7C */ lw     $t9, GOT_bitTableSet($gp)
/* 1C80 */ addiu  $a1, $zero, 0x1
/* 1C84 */ lh     $a0, 0x1A($t6)
/* 1C88 */ sw     $a3, 0x24($sp)
/* 1C8C */ jalr   $t9
/* 1C90 */ sw     $v1, 0x28($sp)
/* 1C94 */ lw     $gp, 0x18($sp)
/* 1C98 */ lw     $t7, 0x2C($sp)
/* 1C9C */ or     $a1, $zero, $zero
/* 1CA0 */ lw     $t9, GOT_bitTableSet($gp)
/* 1CA4 */ lh     $a0, 0x30($t7)
/* 1CA8 */ jalr   $t9
/* 1CAC */ nop
/* 1CB0 */ lw     $t8, 0x30($sp)
/* 1CB4 */ lw     $v1, 0x28($sp)
/* 1CB8 */ lw     $a3, 0x24($sp)
/* 1CBC */ lw     $gp, 0x18($sp)
/* 1CC0 */ sb     $zero, 0x36($t8)
/* 1CC4 */ lbu    $t0, 0x3B0($v1)
/* 1CC8 */ lui    $at, 0x42F0
/* 1CCC */ mtc1   $at, $f4
/* 1CD0 */ ori    $t1, $t0, 0x2
/* 1CD4 */ sb     $t1, 0x3B0($v1)
/* 1CD8 */ b      .L1D74
/* 1CDC */ swc1   $f4, 0xC($a3)
.L1CE0:
/* 1CE0 */ addiu  $at, $zero, 0x3
/* 1CE4 */ bnel   $a0, $at, .L1D78
/* 1CE8 */ or     $v0, $zero, $zero
/* 1CEC */ lw     $t9, GOT_objGetSidekick($gp)
/* 1CF0 */ jalr   $t9
/* 1CF4 */ nop
/* 1CF8 */ lw     $t2, 0x68($v0)
/* 1CFC */ lw     $gp, 0x18($sp)
/* 1D00 */ or     $a0, $v0, $zero
/* 1D04 */ lw     $t3, 0x0($t2)
/* 1D08 */ lw     $t9, 0x50($t3)
/* 1D0C */ jalr   $t9
/* 1D10 */ nop
/* 1D14 */ b      .L1D74
/* 1D18 */ lw     $gp, 0x18($sp)
/* 1D1C */ lh     $t4, 0x26C($a1)
.L1D20:
/* 1D20 */ addiu  $at, $zero, 0x3
/* 1D24 */ lw     $t5, 0x2C($sp)
/* 1D28 */ beql   $t4, $at, .L1D78
/* 1D2C */ or     $v0, $zero, $zero
/* 1D30 */ lw     $t9, GOT_bitTableGet($gp)
/* 1D34 */ lh     $a0, 0x30($t5)
/* 1D38 */ sw     $a1, 0x34($sp)
/* 1D3C */ jalr   $t9
/* 1D40 */ nop
/* 1D44 */ lw     $gp, 0x18($sp)
/* 1D48 */ beqz   $v0, .L1D74
/* 1D4C */ lw     $a1, 0x34($sp)
/* 1D50 */ lw     $t6, GOT_gDLL_objfsa($gp)
/* 1D54 */ lw     $a0, 0x30($sp)
/* 1D58 */ addiu  $a2, $zero, 0x3
/* 1D5C */ lw     $t6, 0x0($t6)
/* 1D60 */ lw     $t7, 0x0($t6)
/* 1D64 */ lw     $t9, 0x14($t7)  # gDLL_objfsa[4]
/* 1D68 */ jalr   $t9
/* 1D6C */ nop
/* 1D70 */ lw     $gp, 0x18($sp)
.L1D74:
/* 1D74 */ or     $v0, $zero, $zero
.L1D78:
/* 1D78 */ lw     $ra, 0x1C($sp)
/* 1D7C */ addiu  $sp, $sp, 0x30
/* 1D80 */ jr     $ra
/* 1D84 */ nop
/* 1D88 */ nop
/* 1D8C */ nop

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
    .word 0x3CCCCCCD  # 0.025f
ro_1C:
    .word 0x44088000  # 546f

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
data_34:
    .word 0x002B002D
    .word 0x002D002D
    .word 0x002D002E
    .word 0x002F002F
    .word 0x002F002F
    .word 0x002F002F
    .word 0x00350000
data_50:
    .word 0x3C75C28F  # 0.015f
    .word 0x3C75C28F  # 0.015f
    .word 0x3C75C28F  # 0.015f
    .word 0x3C75C28F  # 0.015f
    .word 0x3C75C28F  # 0.015f
    .word 0x3C75C28F  # 0.015f
    .word 0x3D0F5C29  # 0.035f
    .word 0x3D0F5C29  # 0.035f
    .word 0x3D0F5C29  # 0.035f
    .word 0x3D0F5C29  # 0.035f
    .word 0x3D0F5C29  # 0.035f
    .word 0x3D0F5C29  # 0.035f
    .word 0x3C75C28F  # 0.015f
data_84:
    .word 0x00320033
    .word 0x00320034
data_8C:
    .word 0x3BA3D70A  # 0.005f
    .word 0x3C75C28F  # 0.015f
    .word 0x3BA3D70A  # 0.005f
    .word 0x3C23D70A  # 0.01f
data_9C:
    .word 0x44F3A000  # 1949f
    .word 0x44F3C000  # 1950f
    .word 0x44F44000  # 1954f
    .word 0x44F46000  # 1955f
    .word 0x44F3E000  # 1951f
    .word 0x44F40000  # 1952f
    .word 0x44F42000  # 1953f
    .word 0x44F3E000  # 1951f
data_BC:
    .word 0x004903CD

dll_bss
bss_0: .space 0x18
bss_18: .space 0x10
bss_28: .space 0xC
bss_34: .space 0x4
bss_38: .space 0x4
bss_3C: .space 0x4
bss_40: .space 0x4
bss_44: .space 0x4
bss_48: .space 0x8
