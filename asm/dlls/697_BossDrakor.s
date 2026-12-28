# DLL 697 (id 0x81E8): BossDrakor (objects: BossDrakor)
# text 0xD10, rodata 0x0, data 0x80, bss 0x10
.include "dll.inc"

dll_header 7, 1, 1
dll_ctor   BossDrakor_ctor
dll_dtor   BossDrakor_dtor
dll_export BossDrakor_setup  # 0
dll_export BossDrakor_control  # 1
dll_export BossDrakor_update  # 2
dll_export BossDrakor_print  # 3
dll_export BossDrakor_free  # 4
dll_export BossDrakor_getModelFlags  # 5
dll_export BossDrakor_getStateSize  # 6
dll_header_end

dll_got
got_import gDLL_baddiecontrol, 0x10
got_import objDrawModel, 0x14
got_import objGetAttachPoint, 0x18
got_import arctan2f, 0x1C
got_import sqrtf, 0x20
got_import objFreeObjectType, 0x24
got_import objNewPlacement, 0x28
got_import objSetupObject, 0x2C
got_import objGetPlayer, 0x30
got_import gDLL_animseq, 0x34
got_import D_8008C958, 0x38
got_import gDLL_objfsa, 0x3C
got_import objGetHit, 0x40
got_import objGetList, 0x44
got_import objTurnHeadTo, 0x48
got_import objSetAnim, 0x4C
dll_gp_relocs
    .word BossDrakor_initStates
    .word BossDrakor_ctor
    .word BossDrakor_setup
    .word BossDrakor_control
    .word BossDrakor_print
    .word BossDrakor_free
    .word BossDrakor_createLaser
    .word BossDrakor_updateFight
    .word BossDrakor_checkFireLaser
    .word BossDrakor_checkHit
    .word BossDrakor_setDiamondFree
    .word BossDrakor_stateAttack
    .word BossDrakor_stateHurt
    .word BossDrakor_logicAttack
    .word BossDrakor_logicHurt
dll_data_relocs
dll_got_end

dll_text

# same code as DIM_BossTonsil_initStates: fills the tables of 2 movement and 2 logic states
glabel BossDrakor_initStates
/* 0000 */ lui    $gp, 0x0
/* 0004 */ ori    $gp, $gp, 0x0
/* 0008 */ nop
/* 000C */ lw     $v0, GOT_bss($gp)
/* 0010 */ lw     $v1, GOT_bss($gp)
/* 0014 */ addiu  $v0, $v0, %lo(bss_0)
/* 0018 */ addiu  $v1, $v1, %lo(bss_8)
/* 001C */ lw     $t6, GOT_text($gp)
/* 0020 */ lw     $t7, GOT_text($gp)
/* 0024 */ lw     $t8, GOT_text($gp)
/* 0028 */ lw     $t9, GOT_text($gp)
/* 002C */ addiu  $t6, $t6, %lo(BossDrakor_stateAttack)
/* 0030 */ addiu  $t7, $t7, %lo(BossDrakor_stateHurt)
/* 0034 */ addiu  $t8, $t8, %lo(BossDrakor_logicAttack)
/* 0038 */ addiu  $t9, $t9, %lo(BossDrakor_logicHurt)
/* 003C */ sw     $t6, 0x0($v0)
/* 0040 */ sw     $t7, 0x4($v0)
/* 0044 */ sw     $t8, 0x0($v1)
/* 0048 */ sw     $t9, 0x4($v1)
/* 004C */ jr     $ra
/* 0050 */ nop

glabel BossDrakor_ctor
/* 0054 */ lui    $gp, 0x0
/* 0058 */ ori    $gp, $gp, 0x0
/* 005C */ nop
/* 0060 */ addiu  $sp, $sp, -0x20
/* 0064 */ sw     $ra, 0x1C($sp)
/* 0068 */ sw     $gp, 0x18($sp)
/* 006C */ sw     $a0, 0x20($sp)
/* 0070 */ lw     $t9, GOT_text($gp)
/* 0074 */ addiu  $t9, $t9, %lo(BossDrakor_initStates)
/* 0078 */ jalr   $t9
/* 007C */ nop
/* 0080 */ lw     $gp, 0x18($sp)
/* 0084 */ lw     $ra, 0x1C($sp)
/* 0088 */ addiu  $sp, $sp, 0x20
/* 008C */ jr     $ra
/* 0090 */ nop

glabel BossDrakor_dtor
/* 0094 */ sw     $a0, 0x0($sp)
/* 0098 */ jr     $ra
/* 009C */ nop

# export 0
glabel BossDrakor_setup
/* 00A0 */ lui    $gp, 0x0
/* 00A4 */ ori    $gp, $gp, 0x0
/* 00A8 */ nop
/* 00AC */ addiu  $sp, $sp, -0x38
/* 00B0 */ sw     $ra, 0x2C($sp)
/* 00B4 */ sw     $gp, 0x28($sp)
/* 00B8 */ lw     $t6, 0xB8($a0)
/* 00BC */ addiu  $v0, $zero, 0x6
/* 00C0 */ beqz   $a2, .LCC
/* 00C4 */ sw     $t6, 0x34($sp)
/* 00C8 */ addiu  $v0, $zero, 0x7
.LCC:
/* 00CC */ lw     $t9, GOT_gDLL_baddiecontrol($gp)
/* 00D0 */ lui    $at, 0x41A0
/* 00D4 */ mtc1   $at, $f4
/* 00D8 */ lw     $t9, 0x0($t9)
/* 00DC */ addiu  $t7, $zero, 0x2
/* 00E0 */ addiu  $t8, $zero, 0x108
/* 00E4 */ sw     $t8, 0x14($sp)
/* 00E8 */ sw     $t7, 0x10($sp)
/* 00EC */ sw     $v0, 0x18($sp)
/* 00F0 */ sw     $a0, 0x38($sp)
/* 00F4 */ swc1   $f4, 0x1C($sp)
/* 00F8 */ lw     $t0, 0x0($t9)
/* 00FC */ lw     $a2, 0x34($sp)
/* 0100 */ addiu  $a3, $zero, 0x2
/* 0104 */ lw     $t9, 0x58($t0)  # gDLL_baddiecontrol[21]
/* 0108 */ jalr   $t9
/* 010C */ nop
/* 0110 */ lw     $gp, 0x28($sp)
/* 0114 */ lw     $v1, 0x34($sp)
/* 0118 */ lw     $a0, 0x38($sp)
/* 011C */ lw     $t1, GOT_text($gp)
/* 0120 */ addiu  $t2, $zero, 0x64
/* 0124 */ addiu  $t1, $t1, %lo(BossDrakor_seqCallback)
/* 0128 */ sw     $t1, 0xBC($a0)
/* 012C */ sh     $zero, 0x26C($v1)
/* 0130 */ sh     $zero, 0x268($v1)
/* 0134 */ lw     $v0, 0x64($a0)
/* 0138 */ beql   $v0, $zero, .L154
/* 013C */ lw     $ra, 0x2C($sp)
/* 0140 */ sb     $t2, 0x3A($v0)
/* 0144 */ lw     $t4, 0x64($a0)
/* 0148 */ addiu  $t3, $zero, 0x96
/* 014C */ sb     $t3, 0x3B($t4)
/* 0150 */ lw     $ra, 0x2C($sp)
.L154:
/* 0154 */ addiu  $sp, $sp, 0x38
/* 0158 */ jr     $ra
/* 015C */ nop

# export 1
glabel BossDrakor_control
/* 0160 */ lui    $gp, 0x0
/* 0164 */ ori    $gp, $gp, 0x0
/* 0168 */ nop
/* 016C */ addiu  $sp, $sp, -0x28
/* 0170 */ sw     $s1, 0x1C($sp)
/* 0174 */ or     $s1, $a0, $zero
/* 0178 */ sw     $ra, 0x24($sp)
/* 017C */ sw     $gp, 0x20($sp)
/* 0180 */ sw     $s0, 0x18($sp)
/* 0184 */ lw     $t6, 0xDC($s1)
/* 0188 */ lw     $s0, 0xB8($s1)
/* 018C */ bnel   $t6, $zero, .L23C
/* 0190 */ lw     $ra, 0x24($sp)
/* 0194 */ lhu    $v0, 0x3B2($s0)
/* 0198 */ andi   $t7, $v0, 0x2
/* 019C */ beqz   $t7, .L1A8
/* 01A0 */ andi   $t8, $v0, 0xFFFD
/* 01A4 */ sh     $t8, 0x3B2($s0)
.L1A8:
/* 01A8 */ lw     $t9, GOT_gDLL_baddiecontrol($gp)
/* 01AC */ or     $a0, $s1, $zero
/* 01B0 */ or     $a1, $s0, $zero
/* 01B4 */ lw     $t9, 0x0($t9)
/* 01B8 */ addiu  $a2, $zero, 0x1
/* 01BC */ lw     $t0, 0x0($t9)
/* 01C0 */ lw     $t9, 0x30($t0)  # gDLL_baddiecontrol[11]
/* 01C4 */ jalr   $t9
/* 01C8 */ nop
/* 01CC */ beqz   $v0, .L238
/* 01D0 */ lw     $gp, 0x20($sp)
/* 01D4 */ lw     $a1, 0x3F4($s0)
/* 01D8 */ lw     $t1, 0x8($a1)
/* 01DC */ bnez   $t1, .L1FC
/* 01E0 */ nop
/* 01E4 */ lw     $t9, GOT_text($gp)
/* 01E8 */ or     $a0, $s1, $zero
/* 01EC */ addiu  $t9, $t9, %lo(BossDrakor_createLaser)
/* 01F0 */ jalr   $t9
/* 01F4 */ nop
/* 01F8 */ lw     $gp, 0x20($sp)
.L1FC:
/* 01FC */ lw     $t9, GOT_text($gp)
/* 0200 */ or     $a0, $s1, $zero
/* 0204 */ or     $a1, $s0, $zero
/* 0208 */ addiu  $t9, $t9, %lo(BossDrakor_checkHit)
/* 020C */ jalr   $t9
/* 0210 */ or     $a2, $s0, $zero
/* 0214 */ lw     $gp, 0x20($sp)
/* 0218 */ or     $a0, $s1, $zero
/* 021C */ or     $a1, $s0, $zero
/* 0220 */ lw     $t9, GOT_text($gp)
/* 0224 */ or     $a2, $s0, $zero
/* 0228 */ addiu  $t9, $t9, %lo(BossDrakor_updateFight)
/* 022C */ jalr   $t9
/* 0230 */ nop
/* 0234 */ lw     $gp, 0x20($sp)
.L238:
/* 0238 */ lw     $ra, 0x24($sp)
.L23C:
/* 023C */ lw     $s0, 0x18($sp)
/* 0240 */ lw     $s1, 0x1C($sp)
/* 0244 */ jr     $ra
/* 0248 */ addiu  $sp, $sp, 0x28

# export 2
glabel BossDrakor_update
/* 024C */ sw     $a0, 0x0($sp)
/* 0250 */ jr     $ra
/* 0254 */ nop

# export 3
glabel BossDrakor_print
/* 0258 */ lui    $gp, 0x0
/* 025C */ ori    $gp, $gp, 0x0
/* 0260 */ nop
/* 0264 */ addiu  $sp, $sp, -0x58
/* 0268 */ sw     $ra, 0x24($sp)
/* 026C */ sw     $gp, 0x20($sp)
/* 0270 */ sw     $s0, 0x1C($sp)
/* 0274 */ lb     $t6, 0x6F($sp)
/* 0278 */ lw     $v0, 0xB8($a0)
/* 027C */ beql   $t6, $zero, .L3E0
/* 0280 */ lw     $ra, 0x24($sp)
/* 0284 */ lw     $t7, 0xDC($a0)
/* 0288 */ lw     $t8, 0x68($sp)
/* 028C */ lui    $at, 0x3F80
/* 0290 */ bnel   $t7, $zero, .L3E0
/* 0294 */ lw     $ra, 0x24($sp)
/* 0298 */ lw     $t9, GOT_objDrawModel($gp)
/* 029C */ mtc1   $at, $f4
/* 02A0 */ sw     $t8, 0x10($sp)
/* 02A4 */ sw     $v0, 0x54($sp)
/* 02A8 */ sw     $a0, 0x58($sp)
/* 02AC */ jalr   $t9
/* 02B0 */ swc1   $f4, 0x14($sp)
/* 02B4 */ lw     $v0, 0x54($sp)
/* 02B8 */ lw     $gp, 0x20($sp)
/* 02BC */ lw     $a0, 0x58($sp)
/* 02C0 */ lw     $s0, 0x3F4($v0)
/* 02C4 */ or     $a1, $zero, $zero
/* 02C8 */ addiu  $a2, $sp, 0x4C
/* 02CC */ lw     $t9, 0x8($s0)
/* 02D0 */ addiu  $a3, $sp, 0x48
/* 02D4 */ addiu  $t0, $sp, 0x44
/* 02D8 */ beql   $t9, $zero, .L3E0
/* 02DC */ lw     $ra, 0x24($sp)
/* 02E0 */ lw     $t9, GOT_objGetAttachPoint($gp)
/* 02E4 */ sw     $t0, 0x10($sp)
/* 02E8 */ sw     $zero, 0x14($sp)
/* 02EC */ jalr   $t9
/* 02F0 */ sw     $a0, 0x58($sp)
/* 02F4 */ lw     $gp, 0x20($sp)
/* 02F8 */ addiu  $t1, $sp, 0x38
/* 02FC */ lw     $a0, 0x58($sp)
/* 0300 */ lw     $t9, GOT_objGetAttachPoint($gp)
/* 0304 */ sw     $t1, 0x10($sp)
/* 0308 */ addiu  $a1, $zero, 0x1
/* 030C */ addiu  $a2, $sp, 0x40
/* 0310 */ addiu  $a3, $sp, 0x3C
/* 0314 */ jalr   $t9
/* 0318 */ sw     $zero, 0x14($sp)
/* 031C */ lwc1   $f10, 0x3C($sp)
/* 0320 */ lwc1   $f16, 0x48($sp)
/* 0324 */ lwc1   $f6, 0x40($sp)
/* 0328 */ lwc1   $f8, 0x4C($sp)
/* 032C */ sub.s  $f18, $f10, $f16
/* 0330 */ lw     $gp, 0x20($sp)
/* 0334 */ lwc1   $f4, 0x38($sp)
/* 0338 */ sub.s  $f12, $f6, $f8
/* 033C */ swc1   $f18, 0x30($sp)
/* 0340 */ lw     $t2, 0x8($s0)
/* 0344 */ lwc1   $f8, 0x44($sp)
/* 0348 */ swc1   $f6, 0xC($t2)
/* 034C */ lw     $t3, 0x8($s0)
/* 0350 */ lwc1   $f10, 0x3C($sp)
/* 0354 */ sub.s  $f14, $f4, $f8
/* 0358 */ swc1   $f10, 0x10($t3)
/* 035C */ lw     $t4, 0x8($s0)
/* 0360 */ lwc1   $f16, 0x38($sp)
/* 0364 */ swc1   $f16, 0x14($t4)
/* 0368 */ lw     $t9, GOT_arctan2f($gp)
/* 036C */ swc1   $f14, 0x2C($sp)
/* 0370 */ swc1   $f12, 0x34($sp)
/* 0374 */ jalr   $t9
/* 0378 */ nop
/* 037C */ lwc1   $f0, 0x34($sp)
/* 0380 */ lwc1   $f14, 0x2C($sp)
/* 0384 */ lw     $t5, 0x8($s0)
/* 0388 */ mul.s  $f18, $f0, $f0
/* 038C */ lw     $gp, 0x20($sp)
/* 0390 */ sh     $v0, 0x0($t5)
/* 0394 */ mul.s  $f4, $f14, $f14
/* 0398 */ lw     $t9, GOT_sqrtf($gp)
/* 039C */ jalr   $t9
/* 03A0 */ add.s  $f12, $f18, $f4
/* 03A4 */ lw     $gp, 0x20($sp)
/* 03A8 */ mov.s  $f12, $f0
/* 03AC */ lwc1   $f14, 0x30($sp)
/* 03B0 */ lw     $t9, GOT_arctan2f($gp)
/* 03B4 */ jalr   $t9
/* 03B8 */ nop
/* 03BC */ lw     $t7, 0x8($s0)
/* 03C0 */ lw     $gp, 0x20($sp)
/* 03C4 */ addiu  $t6, $v0, -0x4000
/* 03C8 */ sh     $t6, 0x2($t7)
/* 03CC */ lw     $v1, 0x8($s0)
/* 03D0 */ lh     $t8, 0x4($v1)
/* 03D4 */ addiu  $t9, $t8, 0x1000
/* 03D8 */ sh     $t9, 0x4($v1)
/* 03DC */ lw     $ra, 0x24($sp)
.L3E0:
/* 03E0 */ lw     $s0, 0x1C($sp)
/* 03E4 */ addiu  $sp, $sp, 0x58
/* 03E8 */ jr     $ra
/* 03EC */ nop

# export 4
glabel BossDrakor_free
/* 03F0 */ lui    $gp, 0x0
/* 03F4 */ ori    $gp, $gp, 0x0
/* 03F8 */ nop
/* 03FC */ addiu  $sp, $sp, -0x20
/* 0400 */ sw     $ra, 0x1C($sp)
/* 0404 */ sw     $gp, 0x18($sp)
/* 0408 */ sw     $a1, 0x24($sp)
/* 040C */ lw     $t9, GOT_objFreeObjectType($gp)
/* 0410 */ addiu  $a1, $zero, 0x4
/* 0414 */ jalr   $t9
/* 0418 */ nop
/* 041C */ lw     $gp, 0x18($sp)
/* 0420 */ lw     $ra, 0x1C($sp)
/* 0424 */ addiu  $sp, $sp, 0x20
/* 0428 */ jr     $ra
/* 042C */ nop

# export 5
glabel BossDrakor_getModelFlags
/* 0430 */ sw     $a0, 0x0($sp)
/* 0434 */ addiu  $v0, $zero, 0x4B
/* 0438 */ jr     $ra
/* 043C */ nop

# export 6
glabel BossDrakor_getStateSize
/* 0440 */ sw     $a0, 0x0($sp)
/* 0444 */ sw     $a1, 0x4($sp)
/* 0448 */ addiu  $v0, $zero, 0x408
/* 044C */ jr     $ra
/* 0450 */ nop

# creates BossDrakor_Lase (0x4ED) at its own place
glabel BossDrakor_createLaser
/* 0454 */ lui    $gp, 0x0
/* 0458 */ ori    $gp, $gp, 0x0
/* 045C */ nop
/* 0460 */ addiu  $sp, $sp, -0x30
/* 0464 */ sw     $ra, 0x24($sp)
/* 0468 */ sw     $gp, 0x20($sp)
/* 046C */ sw     $a0, 0x30($sp)
/* 0470 */ sw     $a1, 0x34($sp)
/* 0474 */ lw     $t6, 0x30($sp)
/* 0478 */ lw     $t9, GOT_objNewPlacement($gp)
/* 047C */ addiu  $a0, $zero, 0x24
/* 0480 */ lw     $v1, 0x4C($t6)
/* 0484 */ addiu  $a1, $zero, 0x4ED
/* 0488 */ jalr   $t9
/* 048C */ sw     $v1, 0x28($sp)
/* 0490 */ lw     $t0, 0x30($sp)
/* 0494 */ lw     $gp, 0x20($sp)
/* 0498 */ lw     $v1, 0x28($sp)
/* 049C */ lwc1   $f4, 0xC($t0)
/* 04A0 */ or     $a0, $v0, $zero
/* 04A4 */ addiu  $a1, $zero, 0x5
/* 04A8 */ swc1   $f4, 0x8($v0)
/* 04AC */ lwc1   $f6, 0x10($t0)
/* 04B0 */ addiu  $a2, $zero, -0x1
/* 04B4 */ addiu  $a3, $zero, -0x1
/* 04B8 */ swc1   $f6, 0xC($v0)
/* 04BC */ lwc1   $f8, 0x14($t0)
/* 04C0 */ swc1   $f8, 0x10($v0)
/* 04C4 */ lbu    $t7, 0x4($v1)
/* 04C8 */ sb     $t7, 0x4($v0)
/* 04CC */ lbu    $t8, 0x5($v1)
/* 04D0 */ sb     $t8, 0x5($v0)
/* 04D4 */ lbu    $t9, 0x6($v1)
/* 04D8 */ sb     $t9, 0x6($v0)
/* 04DC */ lbu    $t1, 0x7($v1)
/* 04E0 */ sb     $t1, 0x7($v0)
/* 04E4 */ lw     $t9, GOT_objSetupObject($gp)
/* 04E8 */ sw     $zero, 0x10($sp)
/* 04EC */ jalr   $t9
/* 04F0 */ nop
/* 04F4 */ lw     $t2, 0x34($sp)
/* 04F8 */ lw     $gp, 0x20($sp)
/* 04FC */ sw     $v0, 0x8($t2)
/* 0500 */ lw     $ra, 0x24($sp)
/* 0504 */ jr     $ra
/* 0508 */ addiu  $sp, $sp, 0x30

# sequence callback; sets flag 2, goes over the events without using them
glabel BossDrakor_seqCallback
/* 050C */ sw     $a1, 0x4($sp)
/* 0510 */ sw     $a3, 0xC($sp)
/* 0514 */ lw     $v1, 0xB8($a0)
/* 0518 */ or     $v0, $zero, $zero
/* 051C */ lhu    $t6, 0x3B2($v1)
/* 0520 */ ori    $t7, $t6, 0x2
/* 0524 */ sh     $t7, 0x3B2($v1)
/* 0528 */ lbu    $a1, 0x98($a2)
/* 052C */ blezl  $a1, .L54C
/* 0530 */ lbu    $v0, 0x3B4($v1)
.L534:
/* 0534 */ addiu  $v0, $v0, 0x1
/* 0538 */ andi   $t9, $v0, 0xFF
/* 053C */ slt    $at, $t9, $a1
/* 0540 */ bnez   $at, .L534
/* 0544 */ or     $v0, $t9, $zero
/* 0548 */ lbu    $v0, 0x3B4($v1)
.L54C:
/* 054C */ sltu   $t1, $zero, $v0
/* 0550 */ or     $v0, $t1, $zero
/* 0554 */ jr     $ra
/* 0558 */ nop

# start sequence, target = player, objfsaUpdate, then the laser event
glabel BossDrakor_updateFight
/* 055C */ lui    $gp, 0x0
/* 0560 */ ori    $gp, $gp, 0x0
/* 0564 */ nop
/* 0568 */ addiu  $sp, $sp, -0x38
/* 056C */ sw     $s1, 0x20($sp)
/* 0570 */ sw     $s0, 0x1C($sp)
/* 0574 */ or     $s0, $a0, $zero
/* 0578 */ or     $s1, $a2, $zero
/* 057C */ sw     $ra, 0x2C($sp)
/* 0580 */ sw     $gp, 0x28($sp)
/* 0584 */ sw     $s2, 0x24($sp)
/* 0588 */ sw     $a1, 0x3C($sp)
/* 058C */ lw     $t6, 0x3C($sp)
/* 0590 */ lw     $t9, GOT_objGetPlayer($gp)
/* 0594 */ lw     $t7, 0x4C($s0)
/* 0598 */ lw     $s2, 0x3F4($t6)
/* 059C */ jalr   $t9
/* 05A0 */ sw     $t7, 0x30($sp)
/* 05A4 */ lw     $gp, 0x28($sp)
/* 05A8 */ addiu  $t8, $s2, 0x2
/* 05AC */ addiu  $t9, $s2, 0x4
/* 05B0 */ lw     $t0, GOT_gDLL_baddiecontrol($gp)
/* 05B4 */ sw     $t9, 0x14($sp)
/* 05B8 */ sw     $t8, 0x10($sp)
/* 05BC */ lw     $t0, 0x0($t0)
/* 05C0 */ or     $a0, $s0, $zero
/* 05C4 */ or     $a1, $v0, $zero
/* 05C8 */ lw     $t1, 0x0($t0)
/* 05CC */ addiu  $a2, $zero, 0x10
/* 05D0 */ or     $a3, $s2, $zero
/* 05D4 */ lw     $t9, 0x14($t1)  # gDLL_baddiecontrol[4]
/* 05D8 */ jalr   $t9
/* 05DC */ nop
/* 05E0 */ lhu    $t2, 0x4($s2)
/* 05E4 */ lw     $gp, 0x28($sp)
/* 05E8 */ lui    $at, 0x4F80
/* 05EC */ mtc1   $t2, $f4
/* 05F0 */ bgez   $t2, .L604
/* 05F4 */ cvt.s.w $f6, $f4
/* 05F8 */ mtc1   $at, $f8
/* 05FC */ nop
/* 0600 */ add.s  $f6, $f6, $f8
.L604:
/* 0604 */ swc1   $f6, 0x2B8($s1)
/* 0608 */ lw     $t3, 0xE0($s0)
/* 060C */ bnez   $t3, .L64C
/* 0610 */ nop
/* 0614 */ lw     $t5, GOT_gDLL_animseq($gp)
/* 0618 */ lw     $t4, 0x30($sp)
/* 061C */ or     $a1, $s0, $zero
/* 0620 */ lw     $t5, 0x0($t5)
/* 0624 */ addiu  $a2, $zero, -0x1
/* 0628 */ lb     $a0, 0x2E($t4)
/* 062C */ lw     $t6, 0x0($t5)
/* 0630 */ lw     $t9, 0x48($t6)  # gDLL_animseq[17]
/* 0634 */ jalr   $t9
/* 0638 */ nop
/* 063C */ lw     $gp, 0x28($sp)
/* 0640 */ addiu  $t7, $zero, 0x1
/* 0644 */ b      .L750
/* 0648 */ sw     $t7, 0xE0($s0)
.L64C:
/* 064C */ lw     $t9, GOT_objGetPlayer($gp)
/* 0650 */ jalr   $t9
/* 0654 */ nop
/* 0658 */ lh     $t8, 0x268($s1)
/* 065C */ lw     $gp, 0x28($sp)
/* 0660 */ addiu  $at, $zero, 0x1
/* 0664 */ bne    $t8, $at, .L6A0
/* 0668 */ sw     $v0, 0x2C8($s1)
/* 066C */ lw     $t0, GOT_gDLL_baddiecontrol($gp)
/* 0670 */ lui    $a2, 0x3E2E
/* 0674 */ ori    $a2, $a2, 0x147B
/* 0678 */ lw     $t0, 0x0($t0)
/* 067C */ or     $a0, $s0, $zero
/* 0680 */ or     $a1, $s1, $zero
/* 0684 */ lw     $t1, 0x0($t0)
/* 0688 */ addiu  $a3, $zero, 0x1
/* 068C */ lw     $t9, 0x2C($t1)  # gDLL_baddiecontrol[10]
/* 0690 */ jalr   $t9
/* 0694 */ nop
/* 0698 */ b      .L6CC
/* 069C */ lw     $gp, 0x28($sp)
.L6A0:
/* 06A0 */ lw     $t2, GOT_gDLL_baddiecontrol($gp)
/* 06A4 */ or     $a0, $s0, $zero
/* 06A8 */ or     $a1, $s1, $zero
/* 06AC */ lw     $t2, 0x0($t2)
/* 06B0 */ addiu  $a2, $zero, 0x0
/* 06B4 */ addiu  $a3, $zero, 0x1
/* 06B8 */ lw     $t3, 0x0($t2)
/* 06BC */ lw     $t9, 0x2C($t3)  # gDLL_baddiecontrol[10]
/* 06C0 */ jalr   $t9
/* 06C4 */ nop
/* 06C8 */ lw     $gp, 0x28($sp)
.L6CC:
/* 06CC */ lw     $t4, 0xC0($s0)
/* 06D0 */ lw     $t5, 0x3C($sp)
/* 06D4 */ lw     $t8, GOT_gDLL_objfsa($gp)
/* 06D8 */ lw     $t6, GOT_bss($gp)
/* 06DC */ lw     $t7, GOT_bss($gp)
/* 06E0 */ sw     $t4, 0x3AC($t5)
/* 06E4 */ sw     $zero, 0xC0($s0)
/* 06E8 */ lw     $t8, 0x0($t8)
/* 06EC */ lw     $at, GOT_D_8008C958($gp)
/* 06F0 */ addiu  $t6, $t6, %lo(bss_0)
/* 06F4 */ addiu  $t7, $t7, %lo(bss_8)
/* 06F8 */ sw     $t7, 0x14($sp)
/* 06FC */ sw     $t6, 0x10($sp)
/* 0700 */ lw     $t0, 0x0($t8)
/* 0704 */ lwc1   $f0, 0x0($at)
/* 0708 */ or     $a0, $s0, $zero
/* 070C */ lw     $t9, 0x8($t0)  # gDLL_objfsa[1]
/* 0710 */ mfc1   $a2, $f0
/* 0714 */ mfc1   $a3, $f0
/* 0718 */ jalr   $t9
/* 071C */ or     $a1, $s1, $zero
/* 0720 */ lw     $gp, 0x28($sp)
/* 0724 */ lw     $t1, 0x3C($sp)
/* 0728 */ or     $a0, $s0, $zero
/* 072C */ lw     $t9, GOT_text($gp)
/* 0730 */ lw     $t2, 0x3AC($t1)
/* 0734 */ or     $a2, $s2, $zero
/* 0738 */ addiu  $t9, $t9, %lo(BossDrakor_checkFireLaser)
/* 073C */ sw     $t2, 0xC0($s0)
/* 0740 */ lw     $a1, 0x3C($sp)
/* 0744 */ jalr   $t9
/* 0748 */ or     $a3, $s1, $zero
/* 074C */ lw     $gp, 0x28($sp)
.L750:
/* 0750 */ lw     $ra, 0x2C($sp)
/* 0754 */ lw     $s0, 0x1C($sp)
/* 0758 */ lw     $s1, 0x20($sp)
/* 075C */ lw     $s2, 0x24($sp)
/* 0760 */ jr     $ra
/* 0764 */ addiu  $sp, $sp, 0x38

# animation event 0x40 calls the laser's export 7 with 0x78 and 0xF0
glabel BossDrakor_checkFireLaser
/* 0768 */ lui    $gp, 0x0
/* 076C */ ori    $gp, $gp, 0x0
/* 0770 */ nop
/* 0774 */ addiu  $sp, $sp, -0x20
/* 0778 */ sw     $ra, 0x1C($sp)
/* 077C */ sw     $gp, 0x18($sp)
/* 0780 */ sw     $a0, 0x20($sp)
/* 0784 */ sw     $a1, 0x24($sp)
/* 0788 */ sw     $a2, 0x28($sp)
/* 078C */ lw     $v0, 0x308($a3)
/* 0790 */ andi   $t6, $v0, 0x40
/* 0794 */ beql   $t6, $zero, .L82C
/* 0798 */ lw     $ra, 0x1C($sp)
/* 079C */ lh     $v1, 0x26C($a3)
/* 07A0 */ lw     $t7, 0x28($sp)
/* 07A4 */ addiu  $at, $zero, 0x1
/* 07A8 */ bnez   $v1, .L7E4
/* 07AC */ nop
/* 07B0 */ lw     $a0, 0x8($t7)
/* 07B4 */ sw     $a3, 0x2C($sp)
/* 07B8 */ addiu  $a1, $zero, 0x78
/* 07BC */ lw     $t8, 0x68($a0)
/* 07C0 */ addiu  $a2, $zero, 0xF0
/* 07C4 */ lw     $t9, 0x0($t8)
/* 07C8 */ lw     $t9, 0x20($t9)
/* 07CC */ jalr   $t9
/* 07D0 */ nop
/* 07D4 */ lw     $a3, 0x2C($sp)
/* 07D8 */ lw     $gp, 0x18($sp)
/* 07DC */ b      .L81C
/* 07E0 */ lw     $v0, 0x308($a3)
.L7E4:
/* 07E4 */ bne    $v1, $at, .L81C
/* 07E8 */ lw     $t0, 0x28($sp)
/* 07EC */ lw     $a0, 0x8($t0)
/* 07F0 */ sw     $a3, 0x2C($sp)
/* 07F4 */ addiu  $a1, $zero, 0x78
/* 07F8 */ lw     $t1, 0x68($a0)
/* 07FC */ addiu  $a2, $zero, 0xF0
/* 0800 */ lw     $t2, 0x0($t1)
/* 0804 */ lw     $t9, 0x20($t2)
/* 0808 */ jalr   $t9
/* 080C */ nop
/* 0810 */ lw     $a3, 0x2C($sp)
/* 0814 */ lw     $gp, 0x18($sp)
/* 0818 */ lw     $v0, 0x308($a3)
.L81C:
/* 081C */ addiu  $at, $zero, -0x41
/* 0820 */ and    $t3, $v0, $at
/* 0824 */ sw     $t3, 0x308($a3)
/* 0828 */ lw     $ra, 0x1C($sp)
.L82C:
/* 082C */ addiu  $sp, $sp, 0x20
/* 0830 */ jr     $ra
/* 0834 */ nop

# a hit by anything but asteroid or flat rock: logic 1 and frees the diamond
glabel BossDrakor_checkHit
/* 0838 */ lui    $gp, 0x0
/* 083C */ ori    $gp, $gp, 0x0
/* 0840 */ nop
/* 0844 */ addiu  $sp, $sp, -0x38
/* 0848 */ sw     $ra, 0x1C($sp)
/* 084C */ sw     $gp, 0x18($sp)
/* 0850 */ sw     $a1, 0x3C($sp)
/* 0854 */ sw     $a2, 0x40($sp)
/* 0858 */ lw     $t6, 0x3C($sp)
/* 085C */ lw     $t9, GOT_objGetHit($gp)
/* 0860 */ addiu  $a1, $sp, 0x30
/* 0864 */ lw     $t7, 0x3F4($t6)
/* 0868 */ addiu  $a2, $sp, 0x28
/* 086C */ addiu  $a3, $sp, 0x24
/* 0870 */ jalr   $t9
/* 0874 */ sw     $t7, 0x34($sp)
/* 0878 */ lw     $gp, 0x18($sp)
/* 087C */ beqz   $v0, .L8D0
/* 0880 */ lw     $v1, 0x40($sp)
/* 0884 */ lw     $t8, 0x30($sp)
/* 0888 */ addiu  $at, $zero, 0x4DB
/* 088C */ lh     $v0, 0x46($t8)
/* 0890 */ beq    $v0, $at, .L8D0
/* 0894 */ addiu  $at, $zero, 0x4DC
/* 0898 */ beql   $v0, $at, .L8D4
/* 089C */ lw     $ra, 0x1C($sp)
/* 08A0 */ lh     $t9, 0x268($v1)
/* 08A4 */ addiu  $v0, $zero, 0x1
/* 08A8 */ addiu  $a0, $zero, 0x1
/* 08AC */ beql   $v0, $t9, .L8D4
/* 08B0 */ lw     $ra, 0x1C($sp)
/* 08B4 */ lw     $t9, GOT_text($gp)
/* 08B8 */ sh     $v0, 0x268($v1)
/* 08BC */ lw     $t0, 0x34($sp)
/* 08C0 */ addiu  $t9, $t9, %lo(BossDrakor_setDiamondFree)
/* 08C4 */ jalr   $t9
/* 08C8 */ sh     $zero, 0x6($t0)
/* 08CC */ lw     $gp, 0x18($sp)
.L8D0:
/* 08D0 */ lw     $ra, 0x1C($sp)
.L8D4:
/* 08D4 */ addiu  $sp, $sp, 0x38
/* 08D8 */ jr     $ra
/* 08DC */ nop

# finds BossDrakorLevel (0x366) and calls its export 7
glabel BossDrakor_setDiamondFree
/* 08E0 */ lui    $gp, 0x0
/* 08E4 */ ori    $gp, $gp, 0x0
/* 08E8 */ nop
/* 08EC */ addiu  $sp, $sp, -0x38
/* 08F0 */ sw     $ra, 0x1C($sp)
/* 08F4 */ sw     $gp, 0x18($sp)
/* 08F8 */ sw     $a0, 0x38($sp)
/* 08FC */ lw     $t9, GOT_objGetList($gp)
/* 0900 */ addiu  $a0, $sp, 0x30
/* 0904 */ addiu  $a1, $sp, 0x2C
/* 0908 */ jalr   $t9
/* 090C */ nop
/* 0910 */ lw     $a0, 0x30($sp)
/* 0914 */ lw     $t6, 0x2C($sp)
/* 0918 */ lw     $gp, 0x18($sp)
/* 091C */ or     $a3, $v0, $zero
/* 0920 */ slt    $at, $a0, $t6
/* 0924 */ beqz   $at, .L98C
/* 0928 */ sll    $a2, $a0, 2
/* 092C */ addu   $v1, $v0, $a2
/* 0930 */ addiu  $a1, $zero, 0x366
.L934:
/* 0934 */ lw     $t7, 0x0($v1)
/* 0938 */ lw     $a0, 0x30($sp)
/* 093C */ lh     $t8, 0x46($t7)
/* 0940 */ addiu  $a0, $a0, 0x1
/* 0944 */ bnel   $a1, $t8, .L978
/* 0948 */ lw     $t2, 0x2C($sp)
/* 094C */ addu   $t9, $a3, $a2
/* 0950 */ lw     $a0, 0x0($t9)
/* 0954 */ lbu    $a1, 0x3B($sp)
/* 0958 */ lw     $t0, 0x68($a0)
/* 095C */ lw     $t1, 0x0($t0)
/* 0960 */ lw     $t9, 0x20($t1)
/* 0964 */ jalr   $t9
/* 0968 */ nop
/* 096C */ b      .L98C
/* 0970 */ lw     $gp, 0x18($sp)
/* 0974 */ lw     $t2, 0x2C($sp)
.L978:
/* 0978 */ addiu  $a2, $a2, 0x4
/* 097C */ addiu  $v1, $v1, 0x4
/* 0980 */ slt    $at, $a0, $t2
/* 0984 */ bnez   $at, .L934
/* 0988 */ sw     $a0, 0x30($sp)
.L98C:
/* 098C */ lw     $ra, 0x1C($sp)
/* 0990 */ addiu  $sp, $sp, 0x38
/* 0994 */ jr     $ra
/* 0998 */ nop

# movement 0: animations of the 8-step list data_50, turns the head to the player
glabel BossDrakor_stateAttack
/* 099C */ lui    $gp, 0x0
/* 09A0 */ ori    $gp, $gp, 0x0
/* 09A4 */ nop
/* 09A8 */ addiu  $sp, $sp, -0x30
/* 09AC */ sw     $s0, 0x14($sp)
/* 09B0 */ or     $s0, $a1, $zero
/* 09B4 */ sw     $ra, 0x1C($sp)
/* 09B8 */ sw     $gp, 0x18($sp)
/* 09BC */ sw     $a2, 0x38($sp)
/* 09C0 */ lw     $v0, 0xB8($a0)
/* 09C4 */ lw     $t6, 0x2C8($s0)
/* 09C8 */ addiu  $a3, $zero, 0x19
/* 09CC */ lw     $v1, 0x3F4($v0)
/* 09D0 */ beqz   $t6, .L9FC
/* 09D4 */ sw     $t6, 0x24($sp)
/* 09D8 */ lw     $t9, GOT_objTurnHeadTo($gp)
/* 09DC */ or     $a1, $t6, $zero
/* 09E0 */ addiu  $a2, $v0, 0x3BC
/* 09E4 */ sw     $v1, 0x28($sp)
/* 09E8 */ jalr   $t9
/* 09EC */ sw     $a0, 0x30($sp)
/* 09F0 */ lw     $gp, 0x18($sp)
/* 09F4 */ lw     $v1, 0x28($sp)
/* 09F8 */ lw     $a0, 0x30($sp)
.L9FC:
/* 09FC */ lb     $t8, 0x272($s0)
/* 0A00 */ addiu  $a2, $zero, 0x0
/* 0A04 */ or     $a3, $zero, $zero
/* 0A08 */ bnel   $t8, $zero, .LA20
/* 0A0C */ lhu    $t0, 0x6($v1)
/* 0A10 */ lb     $t9, 0x33A($s0)
/* 0A14 */ beql   $t9, $zero, .LA54
/* 0A18 */ lhu    $t4, 0x6($v1)
/* 0A1C */ lhu    $t0, 0x6($v1)
.LA20:
/* 0A20 */ lw     $t2, GOT_data($gp)
/* 0A24 */ lw     $t9, GOT_objSetAnim($gp)
/* 0A28 */ sll    $t1, $t0, 1
/* 0A2C */ addiu  $t2, $t2, %lo(data_50)
/* 0A30 */ addu   $t3, $t1, $t2
/* 0A34 */ lh     $a1, 0x0($t3)
/* 0A38 */ sw     $a0, 0x30($sp)
/* 0A3C */ jalr   $t9
/* 0A40 */ sw     $v1, 0x28($sp)
/* 0A44 */ lw     $gp, 0x18($sp)
/* 0A48 */ lw     $v1, 0x28($sp)
/* 0A4C */ lw     $a0, 0x30($sp)
/* 0A50 */ lhu    $t4, 0x6($v1)
.LA54:
/* 0A54 */ lw     $t6, GOT_data($gp)
/* 0A58 */ lw     $t1, GOT_gDLL_objfsa($gp)
/* 0A5C */ sll    $t5, $t4, 2
/* 0A60 */ addiu  $t6, $t6, %lo(data_60)
/* 0A64 */ addu   $t7, $t5, $t6
/* 0A68 */ lwc1   $f4, 0x0($t7)
/* 0A6C */ or     $a1, $s0, $zero
/* 0A70 */ or     $a3, $zero, $zero
/* 0A74 */ swc1   $f4, 0x298($s0)
/* 0A78 */ lh     $t8, 0x0($a0)
/* 0A7C */ lh     $t9, 0x2($v1)
/* 0A80 */ addu   $t0, $t8, $t9
/* 0A84 */ sh     $t0, 0x0($a0)
/* 0A88 */ lw     $t1, 0x0($t1)
/* 0A8C */ lw     $a2, 0x38($sp)
/* 0A90 */ lw     $t2, 0x0($t1)
/* 0A94 */ lw     $t9, 0x20($t2)  # gDLL_objfsa[7]
/* 0A98 */ jalr   $t9
/* 0A9C */ nop
/* 0AA0 */ lw     $gp, 0x18($sp)
/* 0AA4 */ or     $v0, $zero, $zero
/* 0AA8 */ lw     $ra, 0x1C($sp)
/* 0AAC */ lw     $s0, 0x14($sp)
/* 0AB0 */ addiu  $sp, $sp, 0x30
/* 0AB4 */ jr     $ra
/* 0AB8 */ nop

# movement 1: animations of the 13-step list data_0 (7, 7, 8, 7, 8 ...)
glabel BossDrakor_stateHurt
/* 0ABC */ lui    $gp, 0x0
/* 0AC0 */ ori    $gp, $gp, 0x0
/* 0AC4 */ nop
/* 0AC8 */ addiu  $sp, $sp, -0x30
/* 0ACC */ sw     $s0, 0x14($sp)
/* 0AD0 */ or     $s0, $a1, $zero
/* 0AD4 */ sw     $ra, 0x1C($sp)
/* 0AD8 */ sw     $gp, 0x18($sp)
/* 0ADC */ sw     $a0, 0x30($sp)
/* 0AE0 */ sw     $a2, 0x38($sp)
/* 0AE4 */ lw     $t6, 0x30($sp)
/* 0AE8 */ lw     $v0, 0xB8($t6)
/* 0AEC */ or     $a0, $t6, $zero
/* 0AF0 */ lw     $t7, 0x3F4($v0)
/* 0AF4 */ sw     $t7, 0x28($sp)
/* 0AF8 */ lw     $t8, 0x2C8($s0)
/* 0AFC */ beqz   $t8, .LB1C
/* 0B00 */ sw     $t8, 0x24($sp)
/* 0B04 */ lw     $t9, GOT_objTurnHeadTo($gp)
/* 0B08 */ or     $a1, $t8, $zero
/* 0B0C */ addiu  $a2, $v0, 0x3BC
/* 0B10 */ jalr   $t9
/* 0B14 */ addiu  $a3, $zero, 0x19
/* 0B18 */ lw     $gp, 0x18($sp)
.LB1C:
/* 0B1C */ lb     $t0, 0x272($s0)
/* 0B20 */ lw     $a0, 0x30($sp)
/* 0B24 */ lw     $t2, 0x28($sp)
/* 0B28 */ bnez   $t0, .LB3C
/* 0B2C */ addiu  $a2, $zero, 0x0
/* 0B30 */ lb     $t1, 0x33A($s0)
/* 0B34 */ beql   $t1, $zero, .LB68
/* 0B38 */ lw     $t8, 0x28($sp)
.LB3C:
/* 0B3C */ lhu    $t3, 0x6($t2)
/* 0B40 */ lw     $t5, GOT_data($gp)
/* 0B44 */ lw     $t9, GOT_objSetAnim($gp)
/* 0B48 */ sll    $t4, $t3, 1
/* 0B4C */ addiu  $t5, $t5, %lo(data_0)
/* 0B50 */ addu   $t7, $t4, $t5
/* 0B54 */ lh     $a1, 0x0($t7)
/* 0B58 */ jalr   $t9
/* 0B5C */ or     $a3, $zero, $zero
/* 0B60 */ lw     $gp, 0x18($sp)
/* 0B64 */ lw     $t8, 0x28($sp)
.LB68:
/* 0B68 */ lw     $t0, GOT_data($gp)
/* 0B6C */ lw     $t2, GOT_gDLL_objfsa($gp)
/* 0B70 */ lhu    $t6, 0x6($t8)
/* 0B74 */ addiu  $t0, $t0, %lo(data_1C)
/* 0B78 */ or     $a1, $s0, $zero
/* 0B7C */ sll    $t9, $t6, 2
/* 0B80 */ addu   $t1, $t9, $t0
/* 0B84 */ lwc1   $f4, 0x0($t1)
/* 0B88 */ addiu  $a3, $zero, 0x1
/* 0B8C */ swc1   $f4, 0x298($s0)
/* 0B90 */ lw     $t2, 0x0($t2)
/* 0B94 */ lw     $a2, 0x38($sp)
/* 0B98 */ lw     $a0, 0x30($sp)
/* 0B9C */ lw     $t3, 0x0($t2)
/* 0BA0 */ lw     $t9, 0x20($t3)  # gDLL_objfsa[7]
/* 0BA4 */ jalr   $t9
/* 0BA8 */ nop
/* 0BAC */ lw     $gp, 0x18($sp)
/* 0BB0 */ or     $v0, $zero, $zero
/* 0BB4 */ lw     $ra, 0x1C($sp)
/* 0BB8 */ lw     $s0, 0x14($sp)
/* 0BBC */ addiu  $sp, $sp, 0x30
/* 0BC0 */ jr     $ra
/* 0BC4 */ nop

# logic 0: next of the 8 steps when an animation is over
glabel BossDrakor_logicAttack
/* 0BC8 */ lui    $gp, 0x0
/* 0BCC */ ori    $gp, $gp, 0x0
/* 0BD0 */ nop
/* 0BD4 */ addiu  $sp, $sp, -0x20
/* 0BD8 */ sw     $ra, 0x1C($sp)
/* 0BDC */ sw     $gp, 0x18($sp)
/* 0BE0 */ sw     $a2, 0x28($sp)
/* 0BE4 */ lb     $t6, 0x273($a1)
/* 0BE8 */ lw     $v1, 0xB8($a0)
/* 0BEC */ beqz   $t6, .LC18
/* 0BF0 */ lw     $v0, 0x3F4($v1)
/* 0BF4 */ lw     $t7, GOT_gDLL_objfsa($gp)
/* 0BF8 */ or     $a2, $zero, $zero
/* 0BFC */ lw     $t7, 0x0($t7)
/* 0C00 */ lw     $t8, 0x0($t7)
/* 0C04 */ lw     $t9, 0x14($t8)  # gDLL_objfsa[4]
/* 0C08 */ jalr   $t9
/* 0C0C */ nop
/* 0C10 */ b      .LC40
/* 0C14 */ lw     $gp, 0x18($sp)
.LC18:
/* 0C18 */ lb     $t0, 0x33A($a1)
/* 0C1C */ beql   $t0, $zero, .LC44
/* 0C20 */ or     $v0, $zero, $zero
/* 0C24 */ lhu    $t1, 0x6($v0)
/* 0C28 */ addiu  $t2, $t1, 0x1
/* 0C2C */ andi   $t3, $t2, 0xFFFF
/* 0C30 */ slti   $at, $t3, 0x8
/* 0C34 */ bnez   $at, .LC40
/* 0C38 */ sh     $t2, 0x6($v0)
/* 0C3C */ sh     $zero, 0x6($v0)
.LC40:
/* 0C40 */ or     $v0, $zero, $zero
.LC44:
/* 0C44 */ lw     $ra, 0x1C($sp)
/* 0C48 */ addiu  $sp, $sp, 0x20
/* 0C4C */ jr     $ra
/* 0C50 */ nop

# logic 1: 13 animation steps, then ties the diamond again and goes back to logic 0
glabel BossDrakor_logicHurt
/* 0C54 */ lui    $gp, 0x0
/* 0C58 */ ori    $gp, $gp, 0x0
/* 0C5C */ nop
/* 0C60 */ addiu  $sp, $sp, -0x28
/* 0C64 */ sw     $ra, 0x1C($sp)
/* 0C68 */ sw     $gp, 0x18($sp)
/* 0C6C */ sw     $a2, 0x30($sp)
/* 0C70 */ lb     $t6, 0x273($a1)
/* 0C74 */ lw     $v0, 0xB8($a0)
/* 0C78 */ beqz   $t6, .LCA4
/* 0C7C */ lw     $v1, 0x3F4($v0)
/* 0C80 */ lw     $t7, GOT_gDLL_objfsa($gp)
/* 0C84 */ addiu  $a2, $zero, 0x1
/* 0C88 */ lw     $t7, 0x0($t7)
/* 0C8C */ lw     $t8, 0x0($t7)
/* 0C90 */ lw     $t9, 0x14($t8)  # gDLL_objfsa[4]
/* 0C94 */ jalr   $t9
/* 0C98 */ nop
/* 0C9C */ b      .LCF4
/* 0CA0 */ lw     $gp, 0x18($sp)
.LCA4:
/* 0CA4 */ lb     $t0, 0x33A($a1)
/* 0CA8 */ beql   $t0, $zero, .LCF8
/* 0CAC */ or     $v0, $zero, $zero
/* 0CB0 */ lhu    $t1, 0x6($v1)
/* 0CB4 */ addiu  $t2, $t1, 0x1
/* 0CB8 */ andi   $t3, $t2, 0xFFFF
/* 0CBC */ slti   $at, $t3, 0xD
/* 0CC0 */ bnez   $at, .LCF4
/* 0CC4 */ sh     $t2, 0x6($v1)
/* 0CC8 */ lw     $t9, GOT_text($gp)
/* 0CCC */ or     $a0, $zero, $zero
/* 0CD0 */ sw     $v1, 0x20($sp)
/* 0CD4 */ addiu  $t9, $t9, %lo(BossDrakor_setDiamondFree)
/* 0CD8 */ jalr   $t9
/* 0CDC */ nop
/* 0CE0 */ lw     $v1, 0x20($sp)
/* 0CE4 */ lw     $gp, 0x18($sp)
/* 0CE8 */ addiu  $v0, $zero, 0x1
/* 0CEC */ b      .LCF8
/* 0CF0 */ sh     $zero, 0x6($v1)
.LCF4:
/* 0CF4 */ or     $v0, $zero, $zero
.LCF8:
/* 0CF8 */ lw     $ra, 0x1C($sp)
/* 0CFC */ addiu  $sp, $sp, 0x28
/* 0D00 */ jr     $ra
/* 0D04 */ nop
/* 0D08 */ nop
/* 0D0C */ nop

dll_data
data_0:
    .word 0x00070007
    .word 0x00080007
    .word 0x00080007
    .word 0x00080007
    .word 0x00080007
    .word 0x00080007
    .word 0x00080000
data_1C:
    .word 0x3C03126F  # 0.008f
    .word 0x3C03126F  # 0.008f
    .word 0x3C03126F  # 0.008f
    .word 0x3C03126F  # 0.008f
    .word 0x3C03126F  # 0.008f
    .word 0x3C03126F  # 0.008f
    .word 0x3C03126F  # 0.008f
    .word 0x3C03126F  # 0.008f
    .word 0x3C03126F  # 0.008f
    .word 0x3C03126F  # 0.008f
    .word 0x3C03126F  # 0.008f
    .word 0x3C03126F  # 0.008f
    .word 0x3C03126F  # 0.008f
data_50:
    .word 0x00010001
    .word 0x00060001
    .word 0x00010006
    .word 0x00010006
data_60:
    .word 0x3C03126F  # 0.008f
    .word 0x3C1374BC  # 0.009f
    .word 0x3B03126F  # 0.002f
    .word 0x3C23D70A  # 0.01f
    .word 0x3C1374BC  # 0.009f
    .word 0x3B03126F  # 0.002f
    .word 0x3C03126F  # 0.008f
    .word 0x3B03126F  # 0.002f

dll_bss
bss_0: .space 0x8
bss_8: .space 0x8
