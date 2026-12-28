# DLL 219 (id 0x800A): WallCrawler (objects: WallCrawler)
# text 0x12F0, rodata 0x10, data 0x90, bss 0x30
.include "dll.inc"

dll_header 9, 1, 1
dll_ctor   WallCrawler_ctor
dll_dtor   WallCrawler_dtor
dll_export WallCrawler_setup  # 0
dll_export WallCrawler_control  # 1
dll_export WallCrawler_update  # 2
dll_export WallCrawler_print  # 3
dll_export WallCrawler_free  # 4
dll_export WallCrawler_getModelFlags  # 5
dll_export WallCrawler_getStateSize  # 6
dll_export WallCrawler_getMoveState  # 7
dll_export WallCrawler_emptyExport8  # 8
dll_header_end

dll_got
got_import gDLL_baddiecontrol, 0x10
got_import gDLL_objfsa, 0x14
got_import objDrawModel, 0x18
got_import objFreeObjectType, 0x1C
got_import objFreeObject, 0x20
got_import bitTableGet, 0x24
got_import gDLL_animseq, 0x28
got_import sqrtf, 0x2C
got_import objBlinkEyes, 0x30
got_import objGetPlayer, 0x34
got_import D_8008C958, 0x38
got_import curveMoveAdvance, 0x3C
got_import gDLL_curves, 0x40
got_import arctan2f, 0x44
got_import objSetAnim, 0x48
got_import D_8008C950, 0x4C
got_import bitTableSet, 0x50
got_import objSendMessage, 0x54
got_import bcopy, 0x58
got_import voxPathUpdate, 0x5C
dll_gp_relocs
    .word WallCrawler_initStates
    .word WallCrawler_ctor
    .word WallCrawler_setup
    .word WallCrawler_control
    .word WallCrawler_update
    .word WallCrawler_print
    .word WallCrawler_free
    .word WallCrawler_seqCallback
    .word WallCrawler_updateCommon
    .word WallCrawler_updateFight
    .word WallCrawler_followCurve
    .word WallCrawler_moveStateStand
    .word WallCrawler_moveStateCrawl
    .word WallCrawler_moveStateStop
    .word WallCrawler_moveStateFadeOut
    .word WallCrawler_stateDie
    .word WallCrawler_stateDead
    .word WallCrawler_statePounce
    .word WallCrawler_stateChase
dll_data_relocs
dll_got_end

dll_text

# fills the tables of 4 move states and 6 logic states
glabel WallCrawler_initStates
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
/* 0030 */ lw     $t1, GOT_text($gp)
/* 0034 */ lw     $t2, GOT_text($gp)
/* 0038 */ lw     $t3, GOT_text($gp)
/* 003C */ lw     $t4, GOT_text($gp)
/* 0040 */ lw     $t5, GOT_text($gp)
/* 0044 */ addiu  $t6, $t6, %lo(WallCrawler_moveStateStand)
/* 0048 */ addiu  $t7, $t7, %lo(WallCrawler_moveStateCrawl)
/* 004C */ addiu  $t8, $t8, %lo(WallCrawler_moveStateStop)
/* 0050 */ addiu  $t9, $t9, %lo(WallCrawler_moveStateFadeOut)
/* 0054 */ addiu  $t0, $t0, %lo(WallCrawler_stateStart)
/* 0058 */ addiu  $t1, $t1, %lo(WallCrawler_stateHurt)
/* 005C */ addiu  $t2, $t2, %lo(WallCrawler_stateDie)
/* 0060 */ addiu  $t3, $t3, %lo(WallCrawler_stateDead)
/* 0064 */ addiu  $t4, $t4, %lo(WallCrawler_statePounce)
/* 0068 */ addiu  $t5, $t5, %lo(WallCrawler_stateChase)
/* 006C */ sw     $t6, 0x0($v0)
/* 0070 */ sw     $t7, 0x4($v0)
/* 0074 */ sw     $t8, 0x8($v0)
/* 0078 */ sw     $t9, 0xC($v0)
/* 007C */ sw     $t0, 0x0($v1)
/* 0080 */ sw     $t1, 0x4($v1)
/* 0084 */ sw     $t2, 0x8($v1)
/* 0088 */ sw     $t3, 0xC($v1)
/* 008C */ sw     $t4, 0x10($v1)
/* 0090 */ sw     $t5, 0x14($v1)
/* 0094 */ jr     $ra
/* 0098 */ nop

glabel WallCrawler_ctor
/* 009C */ lui    $gp, 0x0
/* 00A0 */ ori    $gp, $gp, 0x0
/* 00A4 */ nop
/* 00A8 */ addiu  $sp, $sp, -0x20
/* 00AC */ sw     $ra, 0x1C($sp)
/* 00B0 */ sw     $gp, 0x18($sp)
/* 00B4 */ sw     $a0, 0x20($sp)
/* 00B8 */ lw     $t9, GOT_text($gp)
/* 00BC */ addiu  $t9, $t9, %lo(WallCrawler_initStates)
/* 00C0 */ jalr   $t9
/* 00C4 */ nop
/* 00C8 */ lw     $gp, 0x18($sp)
/* 00CC */ lw     $ra, 0x1C($sp)
/* 00D0 */ addiu  $sp, $sp, 0x20
/* 00D4 */ jr     $ra
/* 00D8 */ nop

glabel WallCrawler_dtor
/* 00DC */ sw     $a0, 0x0($sp)
/* 00E0 */ jr     $ra
/* 00E4 */ nop

# export 0
glabel WallCrawler_setup
/* 00E8 */ lui    $gp, 0x0
/* 00EC */ ori    $gp, $gp, 0x0
/* 00F0 */ nop
/* 00F4 */ addiu  $sp, $sp, -0x30
/* 00F8 */ sw     $ra, 0x2C($sp)
/* 00FC */ sw     $gp, 0x28($sp)
/* 0100 */ sw     $s0, 0x24($sp)
/* 0104 */ lw     $s0, 0xB8($a0)
/* 0108 */ beqz   $a2, .L114
/* 010C */ addiu  $v0, $zero, 0x16
/* 0110 */ addiu  $v0, $zero, 0x17
.L114:
/* 0114 */ lbu    $t6, 0x2B($a1)
/* 0118 */ ori    $t8, $v0, 0x8
/* 011C */ addiu  $t4, $zero, 0x6
/* 0120 */ andi   $t7, $t6, 0x1
/* 0124 */ bnel   $t7, $zero, .L134
/* 0128 */ lb     $t0, 0x28($a1)
/* 012C */ andi   $v0, $t8, 0xFF
/* 0130 */ lb     $t0, 0x28($a1)
.L134:
/* 0134 */ lw     $t6, GOT_gDLL_baddiecontrol($gp)
/* 0138 */ lui    $at, 0x41A0
/* 013C */ sll    $t1, $t0, 8
/* 0140 */ sh     $t1, 0x2($a0)
/* 0144 */ lb     $t2, 0x27($a1)
/* 0148 */ mtc1   $at, $f4
/* 014C */ addiu  $t5, $zero, 0x82
/* 0150 */ sll    $t3, $t2, 8
/* 0154 */ sh     $t3, 0x4($a0)
/* 0158 */ lw     $t6, 0x0($t6)
/* 015C */ sw     $a0, 0x30($sp)
/* 0160 */ sw     $v0, 0x18($sp)
/* 0164 */ sw     $t5, 0x14($sp)
/* 0168 */ sw     $t4, 0x10($sp)
/* 016C */ swc1   $f4, 0x1C($sp)
/* 0170 */ lw     $t7, 0x0($t6)
/* 0174 */ or     $a2, $s0, $zero
/* 0178 */ addiu  $a3, $zero, 0x4
/* 017C */ lw     $t9, 0x58($t7)  # gDLL_baddiecontrol[21]
/* 0180 */ jalr   $t9
/* 0184 */ nop
/* 0188 */ lw     $gp, 0x28($sp)
/* 018C */ lw     $a0, 0x30($sp)
/* 0190 */ or     $a1, $s0, $zero
/* 0194 */ lw     $t8, GOT_text($gp)
/* 0198 */ lw     $t0, GOT_gDLL_objfsa($gp)
/* 019C */ or     $a2, $zero, $zero
/* 01A0 */ addiu  $t8, $t8, %lo(WallCrawler_seqCallback)
/* 01A4 */ sw     $t8, 0xBC($a0)
/* 01A8 */ lw     $t0, 0x0($t0)
/* 01AC */ lw     $t1, 0x0($t0)
/* 01B0 */ lw     $t9, 0x14($t1)  # gDLL_objfsa[4]
/* 01B4 */ jalr   $t9
/* 01B8 */ nop
/* 01BC */ lhu    $t2, 0x3E2($s0)
/* 01C0 */ lw     $gp, 0x28($sp)
/* 01C4 */ sh     $zero, 0x268($s0)
/* 01C8 */ slti   $at, $t2, 0x32
/* 01CC */ beqz   $at, .L1D8
/* 01D0 */ addiu  $t3, $zero, 0x32
/* 01D4 */ sh     $t3, 0x3E2($s0)
.L1D8:
/* 01D8 */ lw     $ra, 0x2C($sp)
/* 01DC */ lw     $s0, 0x24($sp)
/* 01E0 */ addiu  $sp, $sp, 0x30
/* 01E4 */ jr     $ra
/* 01E8 */ nop

# export 1
glabel WallCrawler_control
/* 01EC */ lui    $gp, 0x0
/* 01F0 */ ori    $gp, $gp, 0x0
/* 01F4 */ nop
/* 01F8 */ addiu  $sp, $sp, -0x40
/* 01FC */ sw     $s1, 0x34($sp)
/* 0200 */ or     $s1, $a0, $zero
/* 0204 */ sw     $ra, 0x3C($sp)
/* 0208 */ sw     $gp, 0x38($sp)
/* 020C */ sw     $s0, 0x30($sp)
/* 0210 */ lw     $t6, 0xDC($s1)
/* 0214 */ lw     $s0, 0xB8($s1)
/* 0218 */ lw     $v0, 0x4C($s1)
/* 021C */ bnel   $t6, $zero, .L324
/* 0220 */ lw     $ra, 0x3C($sp)
/* 0224 */ lw     $t7, 0xE0($s1)
/* 0228 */ bnel   $t7, $zero, .L258
/* 022C */ lhu    $t9, 0x3B2($s0)
/* 0230 */ lwc1   $f4, 0x8($v0)
/* 0234 */ addiu  $t8, $zero, 0x1
/* 0238 */ swc1   $f4, 0xC($s1)
/* 023C */ lwc1   $f6, 0xC($v0)
/* 0240 */ swc1   $f6, 0x10($s1)
/* 0244 */ lwc1   $f8, 0x10($v0)
/* 0248 */ sw     $t8, 0xE0($s1)
/* 024C */ b      .L320
/* 0250 */ swc1   $f8, 0x14($s1)
/* 0254 */ lhu    $t9, 0x3B2($s0)
.L258:
/* 0258 */ addiu  $t1, $s0, 0x3B4
/* 025C */ addiu  $t2, $zero, 0x1
/* 0260 */ andi   $t0, $t9, 0x2
/* 0264 */ beqz   $t0, .L2B8
/* 0268 */ nop
/* 026C */ lw     $t3, GOT_gDLL_baddiecontrol($gp)
/* 0270 */ lh     $a3, 0x39E($s0)
/* 0274 */ sw     $t2, 0x20($sp)
/* 0278 */ lw     $t3, 0x0($t3)
/* 027C */ sw     $zero, 0x1C($sp)
/* 0280 */ sw     $zero, 0x18($sp)
/* 0284 */ sw     $zero, 0x14($sp)
/* 0288 */ sw     $t1, 0x10($sp)
/* 028C */ lw     $t4, 0x0($t3)
/* 0290 */ or     $a0, $s1, $zero
/* 0294 */ or     $a1, $s0, $zero
/* 0298 */ lw     $t9, 0x28($t4)  # gDLL_baddiecontrol[9]
/* 029C */ addiu  $a2, $s0, 0x34C
/* 02A0 */ jalr   $t9
/* 02A4 */ nop
/* 02A8 */ lhu    $t5, 0x3B2($s0)
/* 02AC */ lw     $gp, 0x38($sp)
/* 02B0 */ andi   $t6, $t5, 0xFFFD
/* 02B4 */ sh     $t6, 0x3B2($s0)
.L2B8:
/* 02B8 */ lw     $t7, GOT_gDLL_baddiecontrol($gp)
/* 02BC */ or     $a0, $s1, $zero
/* 02C0 */ or     $a1, $s0, $zero
/* 02C4 */ lw     $t7, 0x0($t7)
/* 02C8 */ addiu  $a2, $zero, 0x1
/* 02CC */ lw     $t8, 0x0($t7)
/* 02D0 */ lw     $t9, 0x30($t8)  # gDLL_baddiecontrol[11]
/* 02D4 */ jalr   $t9
/* 02D8 */ nop
/* 02DC */ beqz   $v0, .L320
/* 02E0 */ lw     $gp, 0x38($sp)
/* 02E4 */ lw     $t9, GOT_text($gp)
/* 02E8 */ or     $a0, $s1, $zero
/* 02EC */ or     $a1, $s0, $zero
/* 02F0 */ addiu  $t9, $t9, %lo(WallCrawler_updateCommon)
/* 02F4 */ jalr   $t9
/* 02F8 */ or     $a2, $s0, $zero
/* 02FC */ lw     $gp, 0x38($sp)
/* 0300 */ or     $a0, $s1, $zero
/* 0304 */ or     $a1, $s0, $zero
/* 0308 */ lw     $t9, GOT_text($gp)
/* 030C */ or     $a2, $s0, $zero
/* 0310 */ addiu  $t9, $t9, %lo(WallCrawler_followCurve)
/* 0314 */ jalr   $t9
/* 0318 */ nop
/* 031C */ lw     $gp, 0x38($sp)
.L320:
/* 0320 */ lw     $ra, 0x3C($sp)
.L324:
/* 0324 */ lw     $s0, 0x30($sp)
/* 0328 */ lw     $s1, 0x34($sp)
/* 032C */ jr     $ra
/* 0330 */ addiu  $sp, $sp, 0x40

# export 2
glabel WallCrawler_update
/* 0334 */ lui    $gp, 0x0
/* 0338 */ ori    $gp, $gp, 0x0
/* 033C */ nop
/* 0340 */ addiu  $sp, $sp, -0x20
/* 0344 */ sw     $ra, 0x1C($sp)
/* 0348 */ sw     $gp, 0x18($sp)
/* 034C */ lw     $t6, GOT_gDLL_objfsa($gp)
/* 0350 */ lw     $a2, GOT_bss($gp)
/* 0354 */ lw     $a1, 0xB8($a0)
/* 0358 */ lw     $t6, 0x0($t6)
/* 035C */ addiu  $a2, $a2, %lo(bss_0)
/* 0360 */ lw     $t7, 0x0($t6)
/* 0364 */ lw     $t9, 0xC($t7)  # gDLL_objfsa[2]
/* 0368 */ jalr   $t9
/* 036C */ nop
/* 0370 */ lw     $gp, 0x18($sp)
/* 0374 */ lw     $ra, 0x1C($sp)
/* 0378 */ addiu  $sp, $sp, 0x20
/* 037C */ jr     $ra
/* 0380 */ nop

# export 3
glabel WallCrawler_print
/* 0384 */ lui    $gp, 0x0
/* 0388 */ ori    $gp, $gp, 0x0
/* 038C */ nop
/* 0390 */ addiu  $sp, $sp, -0x28
/* 0394 */ sw     $ra, 0x24($sp)
/* 0398 */ sw     $gp, 0x20($sp)
/* 039C */ lb     $t6, 0x3F($sp)
/* 03A0 */ beql   $t6, $zero, .L3D8
/* 03A4 */ lw     $ra, 0x24($sp)
/* 03A8 */ lw     $t7, 0xDC($a0)
/* 03AC */ lw     $t8, 0x38($sp)
/* 03B0 */ lui    $at, 0x3F80
/* 03B4 */ bnel   $t7, $zero, .L3D8
/* 03B8 */ lw     $ra, 0x24($sp)
/* 03BC */ lw     $t9, GOT_objDrawModel($gp)
/* 03C0 */ mtc1   $at, $f18
/* 03C4 */ sw     $t8, 0x10($sp)
/* 03C8 */ jalr   $t9
/* 03CC */ swc1   $f18, 0x14($sp)
/* 03D0 */ lw     $gp, 0x20($sp)
/* 03D4 */ lw     $ra, 0x24($sp)
.L3D8:
/* 03D8 */ addiu  $sp, $sp, 0x28
/* 03DC */ jr     $ra
/* 03E0 */ nop

# export 4
glabel WallCrawler_free
/* 03E4 */ lui    $gp, 0x0
/* 03E8 */ ori    $gp, $gp, 0x0
/* 03EC */ nop
/* 03F0 */ addiu  $sp, $sp, -0x28
/* 03F4 */ sw     $ra, 0x1C($sp)
/* 03F8 */ sw     $gp, 0x18($sp)
/* 03FC */ sw     $a1, 0x2C($sp)
/* 0400 */ or     $a3, $a0, $zero
/* 0404 */ lw     $t9, GOT_objFreeObjectType($gp)
/* 0408 */ lw     $t6, 0xB8($a3)
/* 040C */ sw     $a3, 0x28($sp)
/* 0410 */ or     $a0, $a3, $zero
/* 0414 */ addiu  $a1, $zero, 0x4
/* 0418 */ jalr   $t9
/* 041C */ sw     $t6, 0x24($sp)
/* 0420 */ lw     $a3, 0x28($sp)
/* 0424 */ lw     $gp, 0x18($sp)
/* 0428 */ lw     $a0, 0xC8($a3)
/* 042C */ beqz   $a0, .L450
/* 0430 */ nop
/* 0434 */ lw     $t9, GOT_objFreeObject($gp)
/* 0438 */ sw     $a3, 0x28($sp)
/* 043C */ jalr   $t9
/* 0440 */ nop
/* 0444 */ lw     $a3, 0x28($sp)
/* 0448 */ lw     $gp, 0x18($sp)
/* 044C */ sw     $zero, 0xC8($a3)
.L450:
/* 0450 */ lw     $t7, GOT_gDLL_baddiecontrol($gp)
/* 0454 */ or     $a0, $a3, $zero
/* 0458 */ lw     $a1, 0x24($sp)
/* 045C */ lw     $t7, 0x0($t7)
/* 0460 */ addiu  $a2, $zero, 0x1
/* 0464 */ lw     $t8, 0x0($t7)
/* 0468 */ lw     $t9, 0x40($t8)  # gDLL_baddiecontrol[15]
/* 046C */ jalr   $t9
/* 0470 */ nop
/* 0474 */ lw     $gp, 0x18($sp)
/* 0478 */ lw     $ra, 0x1C($sp)
/* 047C */ addiu  $sp, $sp, 0x28
/* 0480 */ jr     $ra
/* 0484 */ nop

# export 5
glabel WallCrawler_getModelFlags
/* 0488 */ sw     $a0, 0x0($sp)
/* 048C */ addiu  $v0, $zero, 0x14B
/* 0490 */ jr     $ra
/* 0494 */ nop

# export 6
glabel WallCrawler_getStateSize
/* 0498 */ sw     $a0, 0x0($sp)
/* 049C */ sw     $a1, 0x4($sp)
/* 04A0 */ addiu  $v0, $zero, 0x3FC
/* 04A4 */ jr     $ra
/* 04A8 */ nop

# returns the number of the move state
# export 7
glabel WallCrawler_getMoveState
/* 04AC */ lw     $v1, 0xB8($a0)
/* 04B0 */ lh     $v0, 0x26C($v1)
/* 04B4 */ jr     $ra
/* 04B8 */ nop

# does nothing; orders from outside go here in other enemies
# export 8
glabel WallCrawler_emptyExport8
/* 04BC */ sw     $a0, 0x0($sp)
/* 04C0 */ sw     $a1, 0x4($sp)
/* 04C4 */ jr     $ra
/* 04C8 */ nop

# at 0xBC of the object: runs in sequences, crawls, fights or walks to its place
glabel WallCrawler_seqCallback
/* 04CC */ lui    $gp, 0x0
/* 04D0 */ ori    $gp, $gp, 0x0
/* 04D4 */ nop
/* 04D8 */ addiu  $sp, $sp, -0x38
/* 04DC */ sw     $s1, 0x24($sp)
/* 04E0 */ or     $s1, $a0, $zero
/* 04E4 */ sw     $ra, 0x2C($sp)
/* 04E8 */ sw     $gp, 0x28($sp)
/* 04EC */ sw     $s0, 0x20($sp)
/* 04F0 */ sw     $a1, 0x3C($sp)
/* 04F4 */ sw     $a2, 0x40($sp)
/* 04F8 */ sw     $a3, 0x44($sp)
/* 04FC */ lw     $t6, 0x4C($s1)
/* 0500 */ sw     $t6, 0x34($sp)
/* 0504 */ lw     $t7, 0xDC($s1)
/* 0508 */ lw     $s0, 0xB8($s1)
/* 050C */ beql   $t7, $zero, .L520
/* 0510 */ lh     $v0, 0xB4($s1)
/* 0514 */ b      .L754
/* 0518 */ or     $v0, $zero, $zero
/* 051C */ lh     $v0, 0xB4($s1)
.L520:
/* 0520 */ addiu  $at, $zero, -0x1
/* 0524 */ beql   $v0, $at, .L72C
/* 0528 */ addiu  $at, $zero, -0x1
/* 052C */ lw     $t8, GOT_gDLL_baddiecontrol($gp)
/* 0530 */ or     $a0, $s1, $zero
/* 0534 */ or     $a1, $s0, $zero
/* 0538 */ lw     $t8, 0x0($t8)
/* 053C */ addiu  $a2, $zero, 0x1
/* 0540 */ lw     $t9, 0x0($t8)
/* 0544 */ lw     $t9, 0x30($t9)  # gDLL_baddiecontrol[11]
/* 0548 */ jalr   $t9
/* 054C */ nop
/* 0550 */ bnez   $v0, .L560
/* 0554 */ lw     $gp, 0x28($sp)
/* 0558 */ b      .L754
/* 055C */ addiu  $v0, $zero, 0x1
.L560:
/* 0560 */ lw     $t9, GOT_text($gp)
/* 0564 */ or     $a0, $s1, $zero
/* 0568 */ or     $a1, $s0, $zero
/* 056C */ addiu  $t9, $t9, %lo(WallCrawler_updateCommon)
/* 0570 */ jalr   $t9
/* 0574 */ or     $a2, $s0, $zero
/* 0578 */ lh     $a0, 0x3A0($s0)
/* 057C */ addiu  $at, $zero, -0x1
/* 0580 */ lw     $gp, 0x28($sp)
/* 0584 */ beql   $a0, $at, .L5D4
/* 0588 */ lbu    $v0, 0x3B4($s0)
/* 058C */ lw     $t9, GOT_bitTableGet($gp)
/* 0590 */ jalr   $t9
/* 0594 */ nop
/* 0598 */ beqz   $v0, .L5D0
/* 059C */ lw     $gp, 0x28($sp)
/* 05A0 */ lw     $t1, GOT_gDLL_animseq($gp)
/* 05A4 */ lw     $t0, 0x34($sp)
/* 05A8 */ lw     $a0, 0x40($sp)
/* 05AC */ lw     $t1, 0x0($t1)
/* 05B0 */ lh     $a1, 0x2C($t0)
/* 05B4 */ lw     $t2, 0x0($t1)
/* 05B8 */ lw     $t9, 0x58($t2)  # gDLL_animseq[21]
/* 05BC */ jalr   $t9
/* 05C0 */ nop
/* 05C4 */ lw     $gp, 0x28($sp)
/* 05C8 */ addiu  $t3, $zero, -0x1
/* 05CC */ sh     $t3, 0x3A0($s0)
.L5D0:
/* 05D0 */ lbu    $v0, 0x3B4($s0)
.L5D4:
/* 05D4 */ addiu  $at, $zero, 0x1
/* 05D8 */ addiu  $t7, $zero, -0x1
/* 05DC */ beqz   $v0, .L6F8
/* 05E0 */ or     $a0, $s1, $zero
/* 05E4 */ beq    $v0, $at, .L680
/* 05E8 */ addiu  $at, $zero, 0x2
/* 05EC */ bne    $v0, $at, .L6F8
/* 05F0 */ lw     $a1, 0x40($sp)
/* 05F4 */ lw     $t9, GOT_text($gp)
/* 05F8 */ sh     $zero, 0x7A($a1)
/* 05FC */ or     $a0, $s1, $zero
/* 0600 */ addiu  $t9, $t9, %lo(WallCrawler_updateFight)
/* 0604 */ or     $a2, $s0, $zero
/* 0608 */ jalr   $t9
/* 060C */ or     $a3, $s0, $zero
/* 0610 */ lbu    $t4, 0x3B4($s0)
/* 0614 */ addiu  $at, $zero, 0x1
/* 0618 */ lw     $gp, 0x28($sp)
/* 061C */ bne    $t4, $at, .L678
/* 0620 */ addiu  $t5, $zero, 0x5
/* 0624 */ lw     $t8, GOT_gDLL_objfsa($gp)
/* 0628 */ lw     $t6, GOT_bss($gp)
/* 062C */ lw     $t7, GOT_bss($gp)
/* 0630 */ sh     $t5, 0x268($s0)
/* 0634 */ lw     $t8, 0x0($t8)
/* 0638 */ addiu  $t6, $t6, %lo(bss_0)
/* 063C */ addiu  $t7, $t7, %lo(bss_10)
/* 0640 */ sw     $t7, 0x14($sp)
/* 0644 */ sw     $t6, 0x10($sp)
/* 0648 */ lw     $t0, 0x0($t8)
/* 064C */ lui    $at, 0x3F80
/* 0650 */ mtc1   $at, $f0
/* 0654 */ lw     $t9, 0x8($t0)  # gDLL_objfsa[1]
/* 0658 */ or     $a0, $s1, $zero
/* 065C */ mfc1   $a2, $f0
/* 0660 */ mfc1   $a3, $f0
/* 0664 */ jalr   $t9
/* 0668 */ or     $a1, $s0, $zero
/* 066C */ lw     $t1, 0x40($sp)
/* 0670 */ lw     $gp, 0x28($sp)
/* 0674 */ sb     $zero, 0x62($t1)
.L678:
/* 0678 */ b      .L728
/* 067C */ lh     $v0, 0xB4($s1)
.L680:
/* 0680 */ lw     $t3, GOT_gDLL_baddiecontrol($gp)
/* 0684 */ lw     $t2, GOT_bss($gp)
/* 0688 */ sw     $zero, 0x14($sp)
/* 068C */ lw     $t3, 0x0($t3)
/* 0690 */ addiu  $t2, $t2, %lo(bss_10)
/* 0694 */ sw     $t2, 0x10($sp)
/* 0698 */ lw     $t4, 0x0($t3)
/* 069C */ lw     $a3, GOT_bss($gp)
/* 06A0 */ or     $a0, $s1, $zero
/* 06A4 */ lw     $t9, 0x34($t4)  # gDLL_baddiecontrol[12]
/* 06A8 */ lw     $a1, 0x40($sp)
/* 06AC */ or     $a2, $s0, $zero
/* 06B0 */ jalr   $t9
/* 06B4 */ addiu  $a3, $a3, %lo(bss_0)
/* 06B8 */ beqz   $v0, .L6F0
/* 06BC */ lw     $gp, 0x28($sp)
/* 06C0 */ lw     $t5, GOT_gDLL_baddiecontrol($gp)
/* 06C4 */ lui    $a2, 0x3E2E
/* 06C8 */ ori    $a2, $a2, 0x147B
/* 06CC */ lw     $t5, 0x0($t5)
/* 06D0 */ or     $a0, $s1, $zero
/* 06D4 */ or     $a1, $s0, $zero
/* 06D8 */ lw     $t6, 0x0($t5)
/* 06DC */ addiu  $a3, $zero, 0x1
/* 06E0 */ lw     $t9, 0x2C($t6)  # gDLL_baddiecontrol[10]
/* 06E4 */ jalr   $t9
/* 06E8 */ nop
/* 06EC */ lw     $gp, 0x28($sp)
.L6F0:
/* 06F0 */ b      .L728
/* 06F4 */ lh     $v0, 0xB4($s1)
.L6F8:
/* 06F8 */ lw     $v0, 0x40($sp)
/* 06FC */ lw     $t9, GOT_text($gp)
/* 0700 */ or     $a1, $s0, $zero
/* 0704 */ sh     $t7, 0x7A($v0)
/* 0708 */ lh     $t8, 0x7A($v0)
/* 070C */ addiu  $t9, $t9, %lo(WallCrawler_followCurve)
/* 0710 */ or     $a2, $s0, $zero
/* 0714 */ andi   $t0, $t8, 0xFFBF
/* 0718 */ jalr   $t9
/* 071C */ sh     $t0, 0x7A($v0)
/* 0720 */ lw     $gp, 0x28($sp)
/* 0724 */ lh     $v0, 0xB4($s1)
.L728:
/* 0728 */ addiu  $at, $zero, -0x1
.L72C:
/* 072C */ bnel   $v0, $at, .L74C
/* 0730 */ lbu    $v0, 0x3B4($s0)
/* 0734 */ lhu    $t1, 0x3B2($s0)
/* 0738 */ or     $v0, $zero, $zero
/* 073C */ ori    $t2, $t1, 0x2
/* 0740 */ b      .L754
/* 0744 */ sh     $t2, 0x3B2($s0)
/* 0748 */ lbu    $v0, 0x3B4($s0)
.L74C:
/* 074C */ sltu   $t3, $zero, $v0
/* 0750 */ or     $v0, $t3, $zero
.L754:
/* 0754 */ lw     $ra, 0x2C($sp)
/* 0758 */ lw     $s0, 0x20($sp)
/* 075C */ lw     $s1, 0x24($sp)
/* 0760 */ jr     $ra
/* 0764 */ addiu  $sp, $sp, 0x38

# every frame: distance, blinking, music, messages, hits; a hit makes the player its target
glabel WallCrawler_updateCommon
/* 0768 */ lui    $gp, 0x0
/* 076C */ ori    $gp, $gp, 0x0
/* 0770 */ nop
/* 0774 */ addiu  $sp, $sp, -0x58
/* 0778 */ sw     $s2, 0x34($sp)
/* 077C */ sw     $s1, 0x30($sp)
/* 0780 */ sw     $s0, 0x2C($sp)
/* 0784 */ or     $s0, $a1, $zero
/* 0788 */ or     $s1, $a0, $zero
/* 078C */ or     $s2, $a2, $zero
/* 0790 */ sw     $ra, 0x3C($sp)
/* 0794 */ sw     $gp, 0x38($sp)
/* 0798 */ lw     $v0, 0xC8($s1)
/* 079C */ beql   $v0, $zero, .L7B0
/* 07A0 */ lw     $v0, 0x2C8($s2)
/* 07A4 */ lw     $t6, 0x30($s1)
/* 07A8 */ sw     $t6, 0x30($v0)
/* 07AC */ lw     $v0, 0x2C8($s2)
.L7B0:
/* 07B0 */ beqz   $v0, .L820
/* 07B4 */ nop
/* 07B8 */ lwc1   $f4, 0x18($v0)
/* 07BC */ lwc1   $f6, 0x18($s1)
/* 07C0 */ lw     $t9, GOT_sqrtf($gp)
/* 07C4 */ sub.s  $f8, $f4, $f6
/* 07C8 */ swc1   $f8, 0x4C($sp)
/* 07CC */ lw     $t7, 0x2C8($s2)
/* 07D0 */ lwc1   $f16, 0x1C($s1)
/* 07D4 */ lwc1   $f10, 0x1C($t7)
/* 07D8 */ sub.s  $f18, $f10, $f16
/* 07DC */ lwc1   $f10, 0x4C($sp)
/* 07E0 */ swc1   $f18, 0x50($sp)
/* 07E4 */ lw     $t8, 0x2C8($s2)
/* 07E8 */ lwc1   $f6, 0x20($s1)
/* 07EC */ mul.s  $f16, $f10, $f10
/* 07F0 */ lwc1   $f4, 0x20($t8)
/* 07F4 */ lwc1   $f18, 0x50($sp)
/* 07F8 */ sub.s  $f8, $f4, $f6
/* 07FC */ mul.s  $f4, $f18, $f18
/* 0800 */ swc1   $f8, 0x54($sp)
/* 0804 */ lwc1   $f8, 0x54($sp)
/* 0808 */ mul.s  $f10, $f8, $f8
/* 080C */ add.s  $f6, $f16, $f4
/* 0810 */ jalr   $t9
/* 0814 */ add.s  $f12, $f10, $f6
/* 0818 */ lw     $gp, 0x38($sp)
/* 081C */ swc1   $f0, 0x2B8($s2)
.L820:
/* 0820 */ lw     $t9, GOT_objBlinkEyes($gp)
/* 0824 */ or     $a0, $s1, $zero
/* 0828 */ addiu  $a1, $s0, 0x3BC
/* 082C */ jalr   $t9
/* 0830 */ nop
/* 0834 */ lbu    $t9, 0x3B0($s0)
/* 0838 */ lw     $gp, 0x38($sp)
/* 083C */ addiu  $t1, $zero, 0x3
/* 0840 */ andi   $t0, $t9, 0x1
/* 0844 */ bnez   $t0, .L88C
/* 0848 */ nop
/* 084C */ sw     $t1, 0x10($sp)
/* 0850 */ lh     $t2, 0x3A6($s0)
/* 0854 */ lw     $t4, GOT_gDLL_baddiecontrol($gp)
/* 0858 */ or     $a0, $s1, $zero
/* 085C */ sw     $t2, 0x14($sp)
/* 0860 */ lh     $t3, 0x3A4($s0)
/* 0864 */ lw     $t4, 0x0($t4)
/* 0868 */ or     $a1, $s2, $zero
/* 086C */ sw     $t3, 0x18($sp)
/* 0870 */ lw     $t5, 0x0($t4)
/* 0874 */ addiu  $a2, $s0, 0x3B2
/* 0878 */ addiu  $a3, $zero, 0x2
/* 087C */ lw     $t9, 0x3C($t5)  # gDLL_baddiecontrol[14]
/* 0880 */ jalr   $t9
/* 0884 */ nop
/* 0888 */ lw     $gp, 0x38($sp)
.L88C:
/* 088C */ lw     $t7, GOT_gDLL_baddiecontrol($gp)
/* 0890 */ lh     $a3, 0x39E($s0)
/* 0894 */ addiu  $a2, $s0, 0x34C
/* 0898 */ lw     $t7, 0x0($t7)
/* 089C */ addiu  $t6, $s0, 0x3B4
/* 08A0 */ sw     $t6, 0x10($sp)
/* 08A4 */ sw     $a2, 0x44($sp)
/* 08A8 */ sw     $zero, 0x1C($sp)
/* 08AC */ sw     $zero, 0x18($sp)
/* 08B0 */ sw     $zero, 0x14($sp)
/* 08B4 */ lw     $t8, 0x0($t7)
/* 08B8 */ or     $a0, $s1, $zero
/* 08BC */ or     $a1, $s2, $zero
/* 08C0 */ lw     $t9, 0x54($t8)  # gDLL_baddiecontrol[20]
/* 08C4 */ jalr   $t9
/* 08C8 */ nop
/* 08CC */ lw     $gp, 0x38($sp)
/* 08D0 */ lh     $a3, 0x39E($s0)
/* 08D4 */ addiu  $t2, $zero, 0x1
/* 08D8 */ lw     $t4, GOT_gDLL_baddiecontrol($gp)
/* 08DC */ lw     $t0, GOT_data($gp)
/* 08E0 */ lw     $t1, GOT_data($gp)
/* 08E4 */ lw     $t4, 0x0($t4)
/* 08E8 */ addiu  $t3, $s0, 0x3A8
/* 08EC */ addiu  $t0, $t0, %lo(data_0)
/* 08F0 */ addiu  $t1, $t1, %lo(data_68)
/* 08F4 */ sw     $t1, 0x14($sp)
/* 08F8 */ sw     $t0, 0x10($sp)
/* 08FC */ sw     $t3, 0x1C($sp)
/* 0900 */ sw     $t2, 0x18($sp)
/* 0904 */ sw     $zero, 0x20($sp)
/* 0908 */ lw     $t5, 0x0($t4)
/* 090C */ lw     $a2, 0x44($sp)
/* 0910 */ or     $a0, $s1, $zero
/* 0914 */ lw     $t9, 0x50($t5)  # gDLL_baddiecontrol[19]
/* 0918 */ or     $a1, $s2, $zero
/* 091C */ jalr   $t9
/* 0920 */ nop
/* 0924 */ slti   $at, $v0, 0x4
/* 0928 */ bnez   $at, .L94C
/* 092C */ lw     $gp, 0x38($sp)
/* 0930 */ addiu  $t6, $zero, 0x2
/* 0934 */ sb     $t6, 0x3B4($s0)
/* 0938 */ lw     $t9, GOT_objGetPlayer($gp)
/* 093C */ jalr   $t9
/* 0940 */ nop
/* 0944 */ lw     $gp, 0x38($sp)
/* 0948 */ sw     $v0, 0x2C8($s2)
.L94C:
/* 094C */ lw     $ra, 0x3C($sp)
/* 0950 */ lw     $s0, 0x2C($sp)
/* 0954 */ lw     $s1, 0x30($sp)
/* 0958 */ lw     $s2, 0x34($sp)
/* 095C */ jr     $ra
/* 0960 */ addiu  $sp, $sp, 0x58

# drops a lost target, runs the state machines; called from sequences only
glabel WallCrawler_updateFight
/* 0964 */ lui    $gp, 0x0
/* 0968 */ ori    $gp, $gp, 0x0
/* 096C */ nop
/* 0970 */ addiu  $sp, $sp, -0x38
/* 0974 */ sw     $s2, 0x24($sp)
/* 0978 */ sw     $s1, 0x20($sp)
/* 097C */ sw     $s0, 0x1C($sp)
/* 0980 */ or     $s0, $a0, $zero
/* 0984 */ or     $s1, $a3, $zero
/* 0988 */ or     $s2, $a2, $zero
/* 098C */ sw     $ra, 0x2C($sp)
/* 0990 */ sw     $gp, 0x28($sp)
/* 0994 */ sw     $a1, 0x3C($sp)
/* 0998 */ lw     $v1, 0x4C($s0)
/* 099C */ addiu  $t6, $zero, 0x1
/* 09A0 */ sb     $t6, 0x33A($s1)
/* 09A4 */ lhu    $t7, 0x3E2($s2)
/* 09A8 */ or     $a0, $s0, $zero
/* 09AC */ or     $a1, $s1, $zero
/* 09B0 */ mtc1   $t7, $f4
/* 09B4 */ lui    $at, 0x4F80
/* 09B8 */ bgez   $t7, .L9CC
/* 09BC */ cvt.s.w $f4, $f4
/* 09C0 */ mtc1   $at, $f6
/* 09C4 */ nop
/* 09C8 */ add.s  $f4, $f4, $f6
.L9CC:
/* 09CC */ lw     $t8, GOT_gDLL_baddiecontrol($gp)
/* 09D0 */ sw     $v1, 0x34($sp)
/* 09D4 */ mfc1   $a2, $f4
/* 09D8 */ lw     $t8, 0x0($t8)
/* 09DC */ addiu  $a3, $zero, 0x1
/* 09E0 */ lw     $t9, 0x0($t8)
/* 09E4 */ lw     $t9, 0x44($t9)  # gDLL_baddiecontrol[16]
/* 09E8 */ jalr   $t9
/* 09EC */ nop
/* 09F0 */ lw     $gp, 0x28($sp)
/* 09F4 */ lw     $v1, 0x34($sp)
/* 09F8 */ beqz   $v0, .LA54
/* 09FC */ lw     $a0, 0x3C($sp)
/* 0A00 */ lw     $t0, 0x3AC($s2)
/* 0A04 */ sb     $zero, 0x33D($s1)
/* 0A08 */ addiu  $at, $zero, -0x1
/* 0A0C */ sw     $t0, 0x2C8($s1)
/* 0A10 */ lb     $t1, 0x2E($v1)
/* 0A14 */ beql   $t1, $at, .LA54
/* 0A18 */ sw     $zero, 0x2C8($s1)
/* 0A1C */ beql   $a0, $zero, .LA48
/* 0A20 */ addiu  $t4, $zero, 0x1
/* 0A24 */ lw     $t2, GOT_gDLL_animseq($gp)
/* 0A28 */ lh     $a1, 0x24($v1)
/* 0A2C */ lw     $t2, 0x0($t2)
/* 0A30 */ lw     $t3, 0x0($t2)
/* 0A34 */ lw     $t9, 0x58($t3)  # gDLL_animseq[21]
/* 0A38 */ jalr   $t9
/* 0A3C */ nop
/* 0A40 */ lw     $gp, 0x28($sp)
/* 0A44 */ addiu  $t4, $zero, 0x1
.LA48:
/* 0A48 */ b      .LA54
/* 0A4C */ sb     $t4, 0x3B4($s2)
/* 0A50 */ sw     $zero, 0x2C8($s1)
.LA54:
/* 0A54 */ lw     $t5, GOT_gDLL_baddiecontrol($gp)
/* 0A58 */ lui    $a2, 0x3E2E
/* 0A5C */ ori    $a2, $a2, 0x147B
/* 0A60 */ lw     $t5, 0x0($t5)
/* 0A64 */ or     $a0, $s0, $zero
/* 0A68 */ or     $a1, $s1, $zero
/* 0A6C */ lw     $t6, 0x0($t5)
/* 0A70 */ addiu  $a3, $zero, 0x1
/* 0A74 */ lw     $t9, 0x2C($t6)  # gDLL_baddiecontrol[10]
/* 0A78 */ jalr   $t9
/* 0A7C */ nop
/* 0A80 */ lw     $gp, 0x28($sp)
/* 0A84 */ lw     $t7, 0xC0($s0)
/* 0A88 */ or     $a0, $s0, $zero
/* 0A8C */ lw     $t1, GOT_gDLL_objfsa($gp)
/* 0A90 */ lw     $t8, GOT_bss($gp)
/* 0A94 */ lw     $t0, GOT_bss($gp)
/* 0A98 */ sw     $t7, 0x3AC($s2)
/* 0A9C */ sw     $zero, 0xC0($s0)
/* 0AA0 */ lw     $t1, 0x0($t1)
/* 0AA4 */ lw     $at, GOT_D_8008C958($gp)
/* 0AA8 */ addiu  $t8, $t8, %lo(bss_0)
/* 0AAC */ addiu  $t0, $t0, %lo(bss_10)
/* 0AB0 */ sw     $t0, 0x14($sp)
/* 0AB4 */ sw     $t8, 0x10($sp)
/* 0AB8 */ lw     $t2, 0x0($t1)
/* 0ABC */ lwc1   $f0, 0x0($at)
/* 0AC0 */ or     $a1, $s1, $zero
/* 0AC4 */ lw     $t9, 0x8($t2)  # gDLL_objfsa[1]
/* 0AC8 */ mfc1   $a2, $f0
/* 0ACC */ mfc1   $a3, $f0
/* 0AD0 */ jalr   $t9
/* 0AD4 */ nop
/* 0AD8 */ lw     $t3, 0x3AC($s2)
/* 0ADC */ lw     $gp, 0x28($sp)
/* 0AE0 */ sw     $t3, 0xC0($s0)
/* 0AE4 */ lw     $ra, 0x2C($sp)
/* 0AE8 */ lw     $s0, 0x1C($sp)
/* 0AEC */ lw     $s1, 0x20($sp)
/* 0AF0 */ lw     $s2, 0x24($sp)
/* 0AF4 */ jr     $ra
/* 0AF8 */ addiu  $sp, $sp, 0x38

# moves along its curve at speed 0.1 with all three angles from the curve's direction
glabel WallCrawler_followCurve
/* 0AFC */ lui    $gp, 0x0
/* 0B00 */ ori    $gp, $gp, 0x0
/* 0B04 */ nop
/* 0B08 */ addiu  $sp, $sp, -0x28
/* 0B0C */ sw     $s1, 0x1C($sp)
/* 0B10 */ or     $s1, $a0, $zero
/* 0B14 */ sw     $ra, 0x24($sp)
/* 0B18 */ sw     $gp, 0x20($sp)
/* 0B1C */ sw     $s0, 0x18($sp)
/* 0B20 */ sw     $a2, 0x30($sp)
/* 0B24 */ or     $a3, $a1, $zero
/* 0B28 */ lhu    $t6, 0x3B2($a3)
/* 0B2C */ lw     $s0, 0x3F8($a3)
/* 0B30 */ lw     $t8, 0x30($sp)
/* 0B34 */ andi   $t7, $t6, 0x8
/* 0B38 */ beql   $t7, $zero, .LC34
/* 0B3C */ lw     $ra, 0x24($sp)
/* 0B40 */ lw     $t9, GOT_curveMoveAdvance($gp)
/* 0B44 */ lw     $a1, 0x278($t8)
/* 0B48 */ sw     $a3, 0x2C($sp)
/* 0B4C */ jalr   $t9
/* 0B50 */ or     $a0, $s0, $zero
/* 0B54 */ lw     $gp, 0x20($sp)
/* 0B58 */ bnez   $v0, .LB6C
/* 0B5C */ lw     $a3, 0x2C($sp)
/* 0B60 */ lw     $t9, 0x10($s0)
/* 0B64 */ beqz   $t9, .LBA4
/* 0B68 */ nop
.LB6C:
/* 0B6C */ lw     $t0, GOT_gDLL_curves($gp)
/* 0B70 */ sw     $a3, 0x2C($sp)
/* 0B74 */ or     $a0, $s0, $zero
/* 0B78 */ lw     $t0, 0x0($t0)
/* 0B7C */ lw     $t1, 0x0($t0)
/* 0B80 */ lw     $t9, 0x90($t1)  # gDLL_curves[35]
/* 0B84 */ jalr   $t9
/* 0B88 */ nop
/* 0B8C */ lw     $gp, 0x20($sp)
/* 0B90 */ beqz   $v0, .LBA4
/* 0B94 */ lw     $a3, 0x2C($sp)
/* 0B98 */ lhu    $t2, 0x3B2($a3)
/* 0B9C */ andi   $t3, $t2, 0xFFF7
/* 0BA0 */ sh     $t3, 0x3B2($a3)
.LBA4:
/* 0BA4 */ lw     $at, GOT_ro($gp)
/* 0BA8 */ lw     $t4, 0x30($sp)
/* 0BAC */ lwc1   $f4, %lo(ro_0)($at)
/* 0BB0 */ swc1   $f4, 0x278($t4)
/* 0BB4 */ lw     $t9, GOT_arctan2f($gp)
/* 0BB8 */ lwc1   $f14, 0x7C($s0)
/* 0BBC */ lwc1   $f12, 0x74($s0)
/* 0BC0 */ jalr   $t9
/* 0BC4 */ nop
/* 0BC8 */ lw     $gp, 0x20($sp)
/* 0BCC */ ori    $at, $zero, 0x8000
/* 0BD0 */ addu   $t5, $v0, $at
/* 0BD4 */ sh     $t5, 0x0($s1)
/* 0BD8 */ lw     $t9, GOT_arctan2f($gp)
/* 0BDC */ lwc1   $f14, 0x78($s0)
/* 0BE0 */ lwc1   $f12, 0x7C($s0)
/* 0BE4 */ jalr   $t9
/* 0BE8 */ nop
/* 0BEC */ lw     $gp, 0x20($sp)
/* 0BF0 */ addiu  $t6, $v0, 0x4000
/* 0BF4 */ sh     $t6, 0x2($s1)
/* 0BF8 */ lw     $t9, GOT_arctan2f($gp)
/* 0BFC */ lwc1   $f14, 0x74($s0)
/* 0C00 */ lwc1   $f12, 0x78($s0)
/* 0C04 */ jalr   $t9
/* 0C08 */ nop
/* 0C0C */ lw     $gp, 0x20($sp)
/* 0C10 */ addiu  $t7, $v0, 0x4000
/* 0C14 */ sh     $t7, 0x4($s1)
/* 0C18 */ lwc1   $f6, 0x68($s0)
/* 0C1C */ swc1   $f6, 0xC($s1)
/* 0C20 */ lwc1   $f8, 0x6C($s0)
/* 0C24 */ swc1   $f8, 0x10($s1)
/* 0C28 */ lwc1   $f10, 0x70($s0)
/* 0C2C */ swc1   $f10, 0x14($s1)
/* 0C30 */ lw     $ra, 0x24($sp)
.LC34:
/* 0C34 */ lw     $s0, 0x18($sp)
/* 0C38 */ lw     $s1, 0x1C($sp)
/* 0C3C */ jr     $ra
/* 0C40 */ addiu  $sp, $sp, 0x28

# move state 0: no speed, leans with the ground, turns to the enemy
glabel WallCrawler_moveStateStand
/* 0C44 */ lui    $gp, 0x0
/* 0C48 */ ori    $gp, $gp, 0x0
/* 0C4C */ nop
/* 0C50 */ addiu  $sp, $sp, -0x20
/* 0C54 */ mtc1   $a2, $f12
/* 0C58 */ mtc1   $zero, $f0
/* 0C5C */ sw     $ra, 0x1C($sp)
/* 0C60 */ sw     $gp, 0x18($sp)
/* 0C64 */ mtc1   $zero, $f4
/* 0C68 */ lh     $t7, 0x19A($a1)
/* 0C6C */ addiu  $t6, $zero, 0x1
/* 0C70 */ swc1   $f0, 0x278($a1)
/* 0C74 */ swc1   $f0, 0x27C($a1)
/* 0C78 */ sb     $t6, 0x25B($a1)
/* 0C7C */ swc1   $f4, 0x298($a1)
/* 0C80 */ sh     $t7, 0x4($a0)
/* 0C84 */ lh     $t8, 0x198($a1)
/* 0C88 */ lw     $t9, GOT_gDLL_objfsa($gp)
/* 0C8C */ mfc1   $a2, $f12
/* 0C90 */ sh     $t8, 0x2($a0)
/* 0C94 */ lw     $t9, 0x0($t9)
/* 0C98 */ addiu  $a3, $zero, 0x5
/* 0C9C */ lw     $t0, 0x0($t9)
/* 0CA0 */ lw     $t9, 0x30($t0)  # gDLL_objfsa[11]
/* 0CA4 */ jalr   $t9
/* 0CA8 */ nop
/* 0CAC */ lw     $gp, 0x18($sp)
/* 0CB0 */ or     $v0, $zero, $zero
/* 0CB4 */ lw     $ra, 0x1C($sp)
/* 0CB8 */ addiu  $sp, $sp, 0x20
/* 0CBC */ jr     $ra
/* 0CC0 */ nop

# move state 1: animation 0, turn and speed from the stick, leans with the ground
glabel WallCrawler_moveStateCrawl
/* 0CC4 */ lui    $gp, 0x0
/* 0CC8 */ ori    $gp, $gp, 0x0
/* 0CCC */ nop
/* 0CD0 */ addiu  $sp, $sp, -0x30
/* 0CD4 */ sw     $s0, 0x1C($sp)
/* 0CD8 */ or     $s0, $a1, $zero
/* 0CDC */ sw     $ra, 0x24($sp)
/* 0CE0 */ sw     $gp, 0x20($sp)
/* 0CE4 */ sw     $a2, 0x38($sp)
/* 0CE8 */ lw     $t6, 0xB8($a0)
/* 0CEC */ or     $a1, $zero, $zero
/* 0CF0 */ sw     $t6, 0x2C($sp)
/* 0CF4 */ lb     $t7, 0x272($s0)
/* 0CF8 */ beql   $t7, $zero, .LD24
/* 0CFC */ lh     $t9, 0x19A($s0)
/* 0D00 */ lw     $t9, GOT_objSetAnim($gp)
/* 0D04 */ addiu  $a2, $zero, 0x0
/* 0D08 */ or     $a3, $zero, $zero
/* 0D0C */ jalr   $t9
/* 0D10 */ sw     $a0, 0x30($sp)
/* 0D14 */ lw     $gp, 0x20($sp)
/* 0D18 */ lw     $a0, 0x30($sp)
/* 0D1C */ sb     $zero, 0x33A($s0)
/* 0D20 */ lh     $t9, 0x19A($s0)
.LD24:
/* 0D24 */ addiu  $t8, $zero, 0x1
/* 0D28 */ sb     $t8, 0x25B($s0)
/* 0D2C */ sh     $t9, 0x4($a0)
/* 0D30 */ lh     $t0, 0x198($s0)
/* 0D34 */ lw     $t1, GOT_gDLL_baddiecontrol($gp)
/* 0D38 */ lui    $at, 0x4140
/* 0D3C */ mtc1   $at, $f4
/* 0D40 */ sh     $t0, 0x2($a0)
/* 0D44 */ lw     $t1, 0x0($t1)
/* 0D48 */ swc1   $f4, 0x10($sp)
/* 0D4C */ lw     $a2, 0x2C($sp)
/* 0D50 */ lw     $t2, 0x0($t1)
/* 0D54 */ or     $a1, $s0, $zero
/* 0D58 */ lui    $a3, 0x3F80
/* 0D5C */ lw     $t9, 0x10($t2)  # gDLL_baddiecontrol[3]
/* 0D60 */ jalr   $t9
/* 0D64 */ nop
/* 0D68 */ lw     $gp, 0x20($sp)
/* 0D6C */ lwc1   $f6, 0x278($s0)
/* 0D70 */ or     $v0, $zero, $zero
/* 0D74 */ lw     $at, GOT_ro($gp)
/* 0D78 */ lwc1   $f8, %lo(ro_4)($at)
/* 0D7C */ mul.s  $f10, $f6, $f8
/* 0D80 */ swc1   $f10, 0x298($s0)
/* 0D84 */ lw     $ra, 0x24($sp)
/* 0D88 */ lw     $s0, 0x1C($sp)
/* 0D8C */ jr     $ra
/* 0D90 */ addiu  $sp, $sp, 0x30

# move state 2: no speed, leans with the ground
glabel WallCrawler_moveStateStop
/* 0D94 */ lui    $gp, 0x0
/* 0D98 */ ori    $gp, $gp, 0x0
/* 0D9C */ nop
/* 0DA0 */ mtc1   $zero, $f0
/* 0DA4 */ sw     $a2, 0x8($sp)
/* 0DA8 */ lh     $t7, 0x19A($a1)
/* 0DAC */ addiu  $t6, $zero, 0x1
/* 0DB0 */ swc1   $f0, 0x278($a1)
/* 0DB4 */ swc1   $f0, 0x27C($a1)
/* 0DB8 */ sb     $t6, 0x25B($a1)
/* 0DBC */ sh     $t7, 0x4($a0)
/* 0DC0 */ lh     $t8, 0x198($a1)
/* 0DC4 */ or     $v0, $zero, $zero
/* 0DC8 */ sh     $t8, 0x2($a0)
/* 0DCC */ jr     $ra
/* 0DD0 */ nop

# move state 3: lowers its visibility to 0, then sets its game bits
glabel WallCrawler_moveStateFadeOut
/* 0DD4 */ lui    $gp, 0x0
/* 0DD8 */ ori    $gp, $gp, 0x0
/* 0DDC */ nop
/* 0DE0 */ addiu  $sp, $sp, -0x28
/* 0DE4 */ sw     $ra, 0x1C($sp)
/* 0DE8 */ sw     $gp, 0x18($sp)
/* 0DEC */ sw     $a1, 0x2C($sp)
/* 0DF0 */ sw     $a2, 0x30($sp)
/* 0DF4 */ lw     $v1, GOT_D_8008C950($gp)
/* 0DF8 */ lbu    $v0, 0x36($a0)
/* 0DFC */ lw     $a2, 0xB8($a0)
/* 0E00 */ lbu    $v1, 0x0($v1)
/* 0E04 */ slt    $at, $v0, $v1
/* 0E08 */ bnez   $at, .LE18
/* 0E0C */ subu   $t6, $v0, $v1
/* 0E10 */ b      .LE1C
/* 0E14 */ sb     $t6, 0x36($a0)
.LE18:
/* 0E18 */ sb     $zero, 0x36($a0)
.LE1C:
/* 0E1C */ lbu    $t7, 0x36($a0)
/* 0E20 */ bnel   $t7, $zero, .LE60
/* 0E24 */ or     $v0, $zero, $zero
/* 0E28 */ lw     $t9, GOT_bitTableSet($gp)
/* 0E2C */ lh     $a0, 0x39E($a2)
/* 0E30 */ sw     $a2, 0x24($sp)
/* 0E34 */ jalr   $t9
/* 0E38 */ or     $a1, $zero, $zero
/* 0E3C */ lw     $gp, 0x18($sp)
/* 0E40 */ lw     $a2, 0x24($sp)
/* 0E44 */ addiu  $a1, $zero, 0x1
/* 0E48 */ lw     $t9, GOT_bitTableSet($gp)
/* 0E4C */ lh     $a0, 0x39C($a2)
/* 0E50 */ jalr   $t9
/* 0E54 */ nop
/* 0E58 */ lw     $gp, 0x18($sp)
/* 0E5C */ or     $v0, $zero, $zero
.LE60:
/* 0E60 */ lw     $ra, 0x1C($sp)
/* 0E64 */ addiu  $sp, $sp, 0x28
/* 0E68 */ jr     $ra
/* 0E6C */ nop

# state 0: goes to state 5 at once
glabel WallCrawler_stateStart
/* 0E70 */ sw     $a0, 0x0($sp)
/* 0E74 */ sw     $a1, 0x4($sp)
/* 0E78 */ sw     $a2, 0x8($sp)
/* 0E7C */ addiu  $v0, $zero, 0x6
/* 0E80 */ jr     $ra
/* 0E84 */ nop

# state 1: no life left: state 2, else state 5
glabel WallCrawler_stateHurt
/* 0E88 */ sw     $a0, 0x0($sp)
/* 0E8C */ sw     $a2, 0x8($sp)
/* 0E90 */ lb     $t6, 0x348($a1)
/* 0E94 */ addiu  $v0, $zero, 0x6
/* 0E98 */ bgtz   $t6, .LEA8
/* 0E9C */ nop
/* 0EA0 */ jr     $ra
/* 0EA4 */ addiu  $v0, $zero, 0x3
.LEA8:
/* 0EA8 */ jr     $ra
/* 0EAC */ nop

# state 2: starts fading out, tells the player, then state 3
glabel WallCrawler_stateDie
/* 0EB0 */ lui    $gp, 0x0
/* 0EB4 */ ori    $gp, $gp, 0x0
/* 0EB8 */ nop
/* 0EBC */ addiu  $sp, $sp, -0x20
/* 0EC0 */ sw     $s0, 0x14($sp)
/* 0EC4 */ or     $s0, $a0, $zero
/* 0EC8 */ sw     $ra, 0x1C($sp)
/* 0ECC */ sw     $gp, 0x18($sp)
/* 0ED0 */ sw     $a2, 0x28($sp)
/* 0ED4 */ lb     $t6, 0x273($a1)
/* 0ED8 */ beql   $t6, $zero, .LF40
/* 0EDC */ lw     $t4, 0x4C($s0)
/* 0EE0 */ lw     $t7, GOT_gDLL_objfsa($gp)
/* 0EE4 */ sw     $a1, 0x24($sp)
/* 0EE8 */ or     $a0, $s0, $zero
/* 0EEC */ lw     $t7, 0x0($t7)
/* 0EF0 */ addiu  $a2, $zero, 0x3
/* 0EF4 */ lw     $t8, 0x0($t7)
/* 0EF8 */ lw     $t9, 0x14($t8)  # gDLL_objfsa[4]
/* 0EFC */ jalr   $t9
/* 0F00 */ nop
/* 0F04 */ lw     $a1, 0x24($sp)
/* 0F08 */ lw     $gp, 0x18($sp)
/* 0F0C */ sw     $zero, 0x2C8($a1)
/* 0F10 */ sb     $zero, 0x25B($a1)
/* 0F14 */ sb     $zero, 0x33D($a1)
/* 0F18 */ lw     $v0, 0x54($s0)
/* 0F1C */ lh     $t0, 0x58($v0)
/* 0F20 */ andi   $t1, $t0, 0xFFFE
/* 0F24 */ sh     $t1, 0x58($v0)
/* 0F28 */ lbu    $t2, 0xAF($s0)
/* 0F2C */ or     $v0, $zero, $zero
/* 0F30 */ ori    $t3, $t2, 0x8
/* 0F34 */ b      .LF94
/* 0F38 */ sb     $t3, 0xAF($s0)
/* 0F3C */ lw     $t4, 0x4C($s0)
.LF40:
/* 0F40 */ bnez   $t4, .LF5C
/* 0F44 */ nop
/* 0F48 */ lw     $t9, GOT_objFreeObject($gp)
/* 0F4C */ or     $a0, $s0, $zero
/* 0F50 */ jalr   $t9
/* 0F54 */ nop
/* 0F58 */ lw     $gp, 0x18($sp)
.LF5C:
/* 0F5C */ lw     $t9, GOT_objGetPlayer($gp)
/* 0F60 */ jalr   $t9
/* 0F64 */ nop
/* 0F68 */ lw     $gp, 0x18($sp)
/* 0F6C */ or     $a0, $v0, $zero
/* 0F70 */ lui    $a1, 0xE
/* 0F74 */ lw     $t9, GOT_objSendMessage($gp)
/* 0F78 */ or     $a2, $s0, $zero
/* 0F7C */ or     $a3, $zero, $zero
/* 0F80 */ jalr   $t9
/* 0F84 */ nop
/* 0F88 */ lw     $gp, 0x18($sp)
/* 0F8C */ b      .LF94
/* 0F90 */ addiu  $v0, $zero, 0x4
.LF94:
/* 0F94 */ lw     $ra, 0x1C($sp)
/* 0F98 */ lw     $s0, 0x14($sp)
/* 0F9C */ addiu  $sp, $sp, 0x20
/* 0FA0 */ jr     $ra
/* 0FA4 */ nop

# state 3: drops the item once, does nothing more
glabel WallCrawler_stateDead
/* 0FA8 */ lui    $gp, 0x0
/* 0FAC */ ori    $gp, $gp, 0x0
/* 0FB0 */ nop
/* 0FB4 */ addiu  $sp, $sp, -0x20
/* 0FB8 */ sw     $ra, 0x1C($sp)
/* 0FBC */ sw     $gp, 0x18($sp)
/* 0FC0 */ sw     $a2, 0x28($sp)
/* 0FC4 */ lb     $t6, 0x273($a1)
/* 0FC8 */ lw     $v0, 0xB8($a0)
/* 0FCC */ beql   $t6, $zero, .L1000
/* 0FD0 */ or     $v0, $zero, $zero
/* 0FD4 */ lw     $t7, GOT_gDLL_baddiecontrol($gp)
/* 0FD8 */ lh     $a1, 0x3E0($v0)
/* 0FDC */ addiu  $a2, $zero, -0x1
/* 0FE0 */ lw     $t7, 0x0($t7)
/* 0FE4 */ or     $a3, $zero, $zero
/* 0FE8 */ lw     $t8, 0x0($t7)
/* 0FEC */ lw     $t9, 0x4C($t8)  # gDLL_baddiecontrol[18]
/* 0FF0 */ jalr   $t9
/* 0FF4 */ nop
/* 0FF8 */ lw     $gp, 0x18($sp)
/* 0FFC */ or     $v0, $zero, $zero
.L1000:
/* 1000 */ lw     $ra, 0x1C($sp)
/* 1004 */ addiu  $sp, $sp, 0x20
/* 1008 */ jr     $ra
/* 100C */ nop

# state 4: speed 5 up and forward from within 50 of the enemy, dying away; then state 5
glabel WallCrawler_statePounce
/* 1010 */ lui    $gp, 0x0
/* 1014 */ ori    $gp, $gp, 0x0
/* 1018 */ nop
/* 101C */ addiu  $sp, $sp, -0x20
/* 1020 */ sw     $ra, 0x1C($sp)
/* 1024 */ sw     $gp, 0x18($sp)
/* 1028 */ sw     $a2, 0x28($sp)
/* 102C */ lb     $t6, 0x273($a1)
/* 1030 */ beql   $t6, $zero, .L1080
/* 1034 */ lwc1   $f2, 0x28($a0)
/* 1038 */ lw     $t7, GOT_gDLL_objfsa($gp)
/* 103C */ sw     $a0, 0x20($sp)
/* 1040 */ sw     $a1, 0x24($sp)
/* 1044 */ lw     $t7, 0x0($t7)
/* 1048 */ or     $a2, $zero, $zero
/* 104C */ lw     $t8, 0x0($t7)
/* 1050 */ lw     $t9, 0x14($t8)  # gDLL_objfsa[4]
/* 1054 */ jalr   $t9
/* 1058 */ nop
/* 105C */ lui    $at, 0x40A0
/* 1060 */ mtc1   $at, $f0
/* 1064 */ lw     $a0, 0x20($sp)
/* 1068 */ lw     $a1, 0x24($sp)
/* 106C */ lw     $gp, 0x18($sp)
/* 1070 */ swc1   $f0, 0x28($a0)
/* 1074 */ swc1   $f0, 0x278($a1)
/* 1078 */ swc1   $f0, 0x28C($a1)
/* 107C */ lwc1   $f2, 0x28($a0)
.L1080:
/* 1080 */ lui    $at, 0x3FD0
/* 1084 */ mtc1   $at, $f7
/* 1088 */ mtc1   $zero, $f6
/* 108C */ cvt.d.s $f4, $f2
/* 1090 */ c.lt.d $f4, $f6
/* 1094 */ nop
/* 1098 */ bc1f   .L10B8
/* 109C */ nop
/* 10A0 */ mtc1   $zero, $f0
/* 10A4 */ addiu  $v0, $zero, 0x6
/* 10A8 */ swc1   $f0, 0x28($a0)
/* 10AC */ swc1   $f0, 0x278($a1)
/* 10B0 */ b      .L10E4
/* 10B4 */ swc1   $f0, 0x28C($a1)
.L10B8:
/* 10B8 */ lw     $at, GOT_ro($gp)
/* 10BC */ or     $v0, $zero, $zero
/* 10C0 */ lwc1   $f0, %lo(ro_8)($at)
/* 10C4 */ div.s  $f8, $f2, $f0
/* 10C8 */ swc1   $f8, 0x28($a0)
/* 10CC */ lwc1   $f10, 0x278($a1)
/* 10D0 */ lwc1   $f18, 0x28C($a1)
/* 10D4 */ div.s  $f16, $f10, $f0
/* 10D8 */ div.s  $f4, $f18, $f0
/* 10DC */ swc1   $f16, 0x278($a1)
/* 10E0 */ swc1   $f4, 0x28C($a1)
.L10E4:
/* 10E4 */ lw     $ra, 0x1C($sp)
/* 10E8 */ addiu  $sp, $sp, 0x20
/* 10EC */ jr     $ra
/* 10F0 */ nop

# state 5: follows the enemy by a voxel path; within 50 state 4
glabel WallCrawler_stateChase
/* 10F4 */ lui    $gp, 0x0
/* 10F8 */ ori    $gp, $gp, 0x0
/* 10FC */ nop
/* 1100 */ addiu  $sp, $sp, -0x40
/* 1104 */ sw     $s3, 0x34($sp)
/* 1108 */ sw     $s1, 0x2C($sp)
/* 110C */ or     $s1, $a1, $zero
/* 1110 */ or     $s3, $a0, $zero
/* 1114 */ sw     $ra, 0x3C($sp)
/* 1118 */ sw     $gp, 0x38($sp)
/* 111C */ sw     $s2, 0x30($sp)
/* 1120 */ sw     $s0, 0x28($sp)
/* 1124 */ sw     $a2, 0x48($sp)
/* 1128 */ lw     $t6, 0x2C8($s1)
/* 112C */ lw     $s2, 0xB8($s3)
/* 1130 */ beqz   $t6, .L129C
/* 1134 */ nop
/* 1138 */ lw     $t7, GOT_gDLL_objfsa($gp)
/* 113C */ or     $a0, $s3, $zero
/* 1140 */ or     $a1, $s1, $zero
/* 1144 */ lw     $t7, 0x0($t7)
/* 1148 */ addiu  $a2, $zero, 0x1
/* 114C */ lw     $t8, 0x0($t7)
/* 1150 */ lw     $t9, 0x14($t8)  # gDLL_objfsa[4]
/* 1154 */ jalr   $t9
/* 1158 */ nop
/* 115C */ mtc1   $zero, $f0
/* 1160 */ lw     $gp, 0x38($sp)
/* 1164 */ addiu  $s0, $s2, 0x34C
/* 1168 */ swc1   $f0, 0x288($s1)
/* 116C */ swc1   $f0, 0x284($s1)
/* 1170 */ lw     $t9, GOT_bcopy($gp)
/* 1174 */ or     $a1, $s0, $zero
/* 1178 */ addiu  $a0, $s3, 0xC
/* 117C */ jalr   $t9
/* 1180 */ addiu  $a2, $zero, 0xC
/* 1184 */ lw     $gp, 0x38($sp)
/* 1188 */ lw     $a0, 0x2C8($s1)
/* 118C */ addiu  $a1, $s2, 0x358
/* 1190 */ lw     $t9, GOT_bcopy($gp)
/* 1194 */ addiu  $a2, $zero, 0xC
/* 1198 */ addiu  $a0, $a0, 0xC
/* 119C */ jalr   $t9
/* 11A0 */ nop
/* 11A4 */ lw     $gp, 0x38($sp)
/* 11A8 */ or     $a0, $s0, $zero
/* 11AC */ addiu  $a1, $s2, 0x374
/* 11B0 */ lw     $t9, GOT_voxPathUpdate($gp)
/* 11B4 */ jalr   $t9
/* 11B8 */ nop
/* 11BC */ lui    $at, 0x4248
/* 11C0 */ mtc1   $at, $f6
/* 11C4 */ lwc1   $f4, 0x2B8($s1)
/* 11C8 */ lw     $gp, 0x38($sp)
/* 11CC */ c.lt.s $f4, $f6
/* 11D0 */ nop
/* 11D4 */ bc1fl  .L11F8
/* 11D8 */ lbu    $t1, 0x25($s0)
/* 11DC */ lbu    $t0, 0x3B4($s2)
/* 11E0 */ addiu  $at, $zero, 0x2
/* 11E4 */ bnel   $t0, $at, .L11F8
/* 11E8 */ lbu    $t1, 0x25($s0)
/* 11EC */ b      .L12CC
/* 11F0 */ addiu  $v0, $zero, 0x5
/* 11F4 */ lbu    $t1, 0x25($s0)
.L11F8:
/* 11F8 */ lui    $at, 0x4170
/* 11FC */ bnel   $t1, $zero, .L1250
/* 1200 */ mtc1   $at, $f10
/* 1204 */ lw     $t2, GOT_gDLL_objfsa($gp)
/* 1208 */ mtc1   $zero, $f0
/* 120C */ lui    $at, 0x4270
/* 1210 */ mtc1   $at, $f8
/* 1214 */ lw     $a2, 0x18($s0)
/* 1218 */ lw     $a3, 0x20($s0)
/* 121C */ lw     $t2, 0x0($t2)
/* 1220 */ swc1   $f0, 0x14($sp)
/* 1224 */ swc1   $f0, 0x10($sp)
/* 1228 */ swc1   $f8, 0x18($sp)
/* 122C */ lw     $t3, 0x0($t2)
/* 1230 */ or     $a0, $s3, $zero
/* 1234 */ or     $a1, $s1, $zero
/* 1238 */ lw     $t9, 0x1C($t3)  # gDLL_objfsa[6]
/* 123C */ jalr   $t9
/* 1240 */ nop
/* 1244 */ b      .L12C8
/* 1248 */ lw     $gp, 0x38($sp)
/* 124C */ mtc1   $at, $f10
.L1250:
/* 1250 */ lui    $at, 0x41F0
/* 1254 */ mtc1   $at, $f16
/* 1258 */ lw     $t4, GOT_gDLL_objfsa($gp)
/* 125C */ lui    $at, 0x4270
/* 1260 */ mtc1   $at, $f18
/* 1264 */ lw     $a2, 0x18($s0)
/* 1268 */ lw     $a3, 0x20($s0)
/* 126C */ lw     $t4, 0x0($t4)
/* 1270 */ swc1   $f10, 0x10($sp)
/* 1274 */ swc1   $f16, 0x14($sp)
/* 1278 */ swc1   $f18, 0x18($sp)
/* 127C */ lw     $t5, 0x0($t4)
/* 1280 */ or     $a0, $s3, $zero
/* 1284 */ or     $a1, $s1, $zero
/* 1288 */ lw     $t9, 0x1C($t5)  # gDLL_objfsa[6]
/* 128C */ jalr   $t9
/* 1290 */ nop
/* 1294 */ b      .L12C8
/* 1298 */ lw     $gp, 0x38($sp)
.L129C:
/* 129C */ lw     $t6, GOT_gDLL_objfsa($gp)
/* 12A0 */ or     $a0, $s3, $zero
/* 12A4 */ or     $a1, $s1, $zero
/* 12A8 */ lw     $t6, 0x0($t6)
/* 12AC */ or     $a2, $zero, $zero
/* 12B0 */ lw     $t7, 0x0($t6)
/* 12B4 */ lw     $t9, 0x14($t7)  # gDLL_objfsa[4]
/* 12B8 */ jalr   $t9
/* 12BC */ nop
/* 12C0 */ lw     $gp, 0x38($sp)
/* 12C4 */ sb     $zero, 0x33A($s1)
.L12C8:
/* 12C8 */ or     $v0, $zero, $zero
.L12CC:
/* 12CC */ lw     $ra, 0x3C($sp)
/* 12D0 */ lw     $s0, 0x28($sp)
/* 12D4 */ lw     $s1, 0x2C($sp)
/* 12D8 */ lw     $s2, 0x30($sp)
/* 12DC */ lw     $s3, 0x34($sp)
/* 12E0 */ jr     $ra
/* 12E4 */ addiu  $sp, $sp, 0x40
/* 12E8 */ nop
/* 12EC */ nop

dll_rodata
ro_0:
    .word 0x3DCCCCCD  # 0.1f
ro_4:
    .word 0x3D99999A  # 0.075f
ro_8:
    .word 0x3F8CCCCD  # 1.1f
    .word 0x00000000

dll_data
data_0:
    .word 0x00000002
    .word 0x00000002
    .word 0x00000002
    .word 0x00000002
    .word 0x00000002
    .word 0x00000002
    .word 0x00000002
    .word 0x00000002
    .word 0x00000002
    .word 0x00000002
    .word 0x00000002
    .word 0x00000002
    .word 0x00000002
    .word 0x00000002
    .word 0x00000002
    .word 0x00000002
    .word 0x00000002
    .word 0x00000002
    .word 0x00000002
    .word 0x00000002
    .word 0x00000002
    .word 0x00000002
    .word 0x00000002
    .word 0x00000002
    .word 0x00000002
    .word 0x00000002
data_68:
    .word 0xFFFFFFFF
    .word 0xFFFFFFFF
    .word 0xFFFFFFFF
    .word 0xFFFFFFFF
    .word 0xFFFFFFFF
    .word 0xFFFFFFFF
    .word 0xFFFF0000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000

dll_bss
bss_0: .space 0x10
bss_10: .space 0x20
