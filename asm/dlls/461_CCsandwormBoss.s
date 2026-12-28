# DLL 461 (id 0x80FC): CCsandwormBoss (objects: CCsandwormBoss)
# text 0x1BF0, rodata 0x220, data 0x20, bss 0x0
.include "dll.inc"

dll_header 7, 1, 1
dll_ctor   CCsandwormBoss_ctor
dll_dtor   CCsandwormBoss_dtor
dll_export CCsandwormBoss_setup  # 0
dll_export CCsandwormBoss_control  # 1
dll_export CCsandwormBoss_update  # 2
dll_export CCsandwormBoss_print  # 3
dll_export CCsandwormBoss_free  # 4
dll_export CCsandwormBoss_getModelFlags  # 5
dll_export CCsandwormBoss_getStateSize  # 6
dll_header_end

dll_got
got_import func_800267A4, 0x10
got_import objAddToGroup, 0x14
got_import bitTableGet, 0x18
got_import bitTableSet, 0x1C
got_import gDLL_gameplay, 0x20
got_import objGetPlayer, 0x24
got_import func_8002394C, 0x28
got_import objFindNearestInGroup, 0x2C
got_import gDLL_animseq, 0x30
got_import objHitsOn, 0x34
got_import objSetAttack, 0x38
got_import D_8008C958, 0x3C
got_import vec3fDistanceXZ, 0x40
got_import func_80060B20, 0x44
got_import vec3fDistanceSquaredXZ, 0x48
got_import objSetAnim, 0x4C
got_import objCalcAnimSpeed, 0x50
got_import mathRnd, 0x54
got_import gDLL_amsfx, 0x58
got_import gDLL_carryable, 0x5C
got_import func_80026160, 0x60
got_import objAdvanceAnim, 0x64
got_import arctan2f, 0x68
got_import sqrtf, 0x6C
got_import objGetHit, 0x70
got_import gDLL_partfx, 0x74
got_import objSetNextColour, 0x78
got_import objDrawModel, 0x7C
got_import objGetAttachPoint, 0x80
got_import sinCosF_A, 0x84
got_import sinCosF_B, 0x88
got_import objRemoveFromGroup, 0x8C
dll_gp_relocs
    .word CCsandwormBoss_setup
    .word CCsandwormBoss_control
    .word CCsandwormBoss_updateIntro
    .word CCsandwormBoss_startFight
    .word CCsandwormBoss_updateFight
    .word CCsandwormBoss_startIdle
    .word CCsandwormBoss_startAttack
    .word CCsandwormBoss_startHunt
    .word CCsandwormBoss_turnTo
    .word CCsandwormBoss_moveTo
    .word CCsandwormBoss_checkExplosion
    .word CCsandwormBoss_throwSand
    .word CCsandwormBoss_print
    .word CCsandwormBoss_free
    .word CCsandwormBoss_seqCallback
dll_data_relocs
dll_got_end

dll_text

glabel CCsandwormBoss_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel CCsandwormBoss_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel CCsandwormBoss_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x28
/* 0028 */ sw     $s0, 0x14($sp)
/* 002C */ or     $s0, $a0, $zero
/* 0030 */ sw     $ra, 0x1C($sp)
/* 0034 */ sw     $gp, 0x18($sp)
/* 0038 */ sw     $a1, 0x2C($sp)
/* 003C */ sw     $a2, 0x30($sp)
/* 0040 */ lw     $t6, 0xB8($s0)
/* 0044 */ or     $a0, $s0, $zero
/* 0048 */ sw     $t6, 0x24($sp)
/* 004C */ lh     $t7, 0x6($s0)
/* 0050 */ lhu    $t9, 0xB0($s0)
/* 0054 */ ori    $t8, $t7, 0x4000
/* 0058 */ ori    $t0, $t9, 0x2000
/* 005C */ sh     $t8, 0x6($s0)
/* 0060 */ sh     $t0, 0xB0($s0)
/* 0064 */ lw     $t9, GOT_func_800267A4($gp)
/* 0068 */ jalr   $t9
/* 006C */ nop
/* 0070 */ lw     $gp, 0x18($sp)
/* 0074 */ or     $a0, $s0, $zero
/* 0078 */ addiu  $a1, $zero, 0x4
/* 007C */ lw     $t1, GOT_text($gp)
/* 0080 */ addiu  $t1, $t1, %lo(CCsandwormBoss_seqCallback)
/* 0084 */ sw     $t1, 0xBC($s0)
/* 0088 */ lw     $t9, GOT_objAddToGroup($gp)
/* 008C */ jalr   $t9
/* 0090 */ nop
/* 0094 */ lw     $gp, 0x18($sp)
/* 0098 */ addiu  $a0, $zero, 0x3FB
/* 009C */ lw     $t9, GOT_bitTableGet($gp)
/* 00A0 */ jalr   $t9
/* 00A4 */ nop
/* 00A8 */ beqz   $v0, .LE8
/* 00AC */ lw     $gp, 0x18($sp)
/* 00B0 */ lw     $t9, GOT_bitTableGet($gp)
/* 00B4 */ addiu  $a0, $zero, 0x3D4
/* 00B8 */ jalr   $t9
/* 00BC */ nop
/* 00C0 */ bnez   $v0, .LD8
/* 00C4 */ lw     $gp, 0x18($sp)
/* 00C8 */ lw     $t3, 0x24($sp)
/* 00CC */ addiu  $t2, $zero, 0x3
/* 00D0 */ b      .L2B4
/* 00D4 */ sb     $t2, 0x0($t3)
.LD8:
/* 00D8 */ lw     $t5, 0x24($sp)
/* 00DC */ addiu  $t4, $zero, 0xF
/* 00E0 */ b      .L2B4
/* 00E4 */ sb     $t4, 0x0($t5)
.LE8:
/* 00E8 */ lw     $t9, GOT_bitTableGet($gp)
/* 00EC */ addiu  $a0, $zero, 0x1EB
/* 00F0 */ jalr   $t9
/* 00F4 */ nop
/* 00F8 */ beqz   $v0, .L284
/* 00FC */ lw     $gp, 0x18($sp)
/* 0100 */ lw     $t9, GOT_bitTableGet($gp)
/* 0104 */ addiu  $a0, $zero, 0x1EC
/* 0108 */ jalr   $t9
/* 010C */ nop
/* 0110 */ beqz   $v0, .L1A4
/* 0114 */ lw     $gp, 0x18($sp)
/* 0118 */ lw     $t9, GOT_bitTableGet($gp)
/* 011C */ addiu  $a0, $zero, 0x22A
/* 0120 */ jalr   $t9
/* 0124 */ nop
/* 0128 */ beqz   $v0, .L140
/* 012C */ lw     $gp, 0x18($sp)
/* 0130 */ lw     $t7, 0x24($sp)
/* 0134 */ addiu  $t6, $zero, 0x2
/* 0138 */ b      .L2B4
/* 013C */ sb     $t6, 0x0($t7)
.L140:
/* 0140 */ lw     $t9, GOT_bitTableSet($gp)
/* 0144 */ addiu  $a0, $zero, 0x1EB
/* 0148 */ or     $a1, $zero, $zero
/* 014C */ jalr   $t9
/* 0150 */ nop
/* 0154 */ lw     $gp, 0x18($sp)
/* 0158 */ addiu  $a0, $zero, 0x22A
/* 015C */ addiu  $a1, $zero, 0x1
/* 0160 */ lw     $t9, GOT_bitTableSet($gp)
/* 0164 */ jalr   $t9
/* 0168 */ nop
/* 016C */ lw     $gp, 0x18($sp)
/* 0170 */ lw     $t8, 0x24($sp)
/* 0174 */ addiu  $a1, $zero, 0xC
/* 0178 */ lw     $t9, GOT_gDLL_gameplay($gp)
/* 017C */ sb     $zero, 0x0($t8)
/* 0180 */ lb     $a0, 0xAC($s0)
/* 0184 */ lw     $t9, 0x0($t9)
/* 0188 */ addiu  $a2, $zero, 0x1
/* 018C */ lw     $t0, 0x0($t9)
/* 0190 */ lw     $t9, 0x50($t0)  # gDLL_gameplay[19]
/* 0194 */ jalr   $t9
/* 0198 */ nop
/* 019C */ b      .L2B4
/* 01A0 */ lw     $gp, 0x18($sp)
.L1A4:
/* 01A4 */ lw     $t9, GOT_bitTableGet($gp)
/* 01A8 */ addiu  $a0, $zero, 0x22A
/* 01AC */ jalr   $t9
/* 01B0 */ nop
/* 01B4 */ beqz   $v0, .L220
/* 01B8 */ lw     $gp, 0x18($sp)
/* 01BC */ lw     $t9, GOT_bitTableSet($gp)
/* 01C0 */ addiu  $a0, $zero, 0x1EB
/* 01C4 */ or     $a1, $zero, $zero
/* 01C8 */ jalr   $t9
/* 01CC */ nop
/* 01D0 */ lw     $gp, 0x18($sp)
/* 01D4 */ addiu  $a0, $zero, 0x1EC
/* 01D8 */ addiu  $a1, $zero, 0x1
/* 01DC */ lw     $t9, GOT_bitTableSet($gp)
/* 01E0 */ jalr   $t9
/* 01E4 */ nop
/* 01E8 */ lw     $gp, 0x18($sp)
/* 01EC */ lw     $t1, 0x24($sp)
/* 01F0 */ addiu  $a1, $zero, 0xC
/* 01F4 */ lw     $t2, GOT_gDLL_gameplay($gp)
/* 01F8 */ sb     $zero, 0x0($t1)
/* 01FC */ lb     $a0, 0xAC($s0)
/* 0200 */ lw     $t2, 0x0($t2)
/* 0204 */ addiu  $a2, $zero, 0x1
/* 0208 */ lw     $t3, 0x0($t2)
/* 020C */ lw     $t9, 0x50($t3)  # gDLL_gameplay[19]
/* 0210 */ jalr   $t9
/* 0214 */ nop
/* 0218 */ b      .L2B4
/* 021C */ lw     $gp, 0x18($sp)
.L220:
/* 0220 */ lw     $t9, GOT_bitTableSet($gp)
/* 0224 */ addiu  $a0, $zero, 0x1EB
/* 0228 */ or     $a1, $zero, $zero
/* 022C */ jalr   $t9
/* 0230 */ nop
/* 0234 */ lw     $gp, 0x18($sp)
/* 0238 */ addiu  $a0, $zero, 0x22A
/* 023C */ addiu  $a1, $zero, 0x1
/* 0240 */ lw     $t9, GOT_bitTableSet($gp)
/* 0244 */ jalr   $t9
/* 0248 */ nop
/* 024C */ lw     $gp, 0x18($sp)
/* 0250 */ lw     $t4, 0x24($sp)
/* 0254 */ addiu  $a1, $zero, 0xC
/* 0258 */ lw     $t5, GOT_gDLL_gameplay($gp)
/* 025C */ sb     $zero, 0x0($t4)
/* 0260 */ lb     $a0, 0xAC($s0)
/* 0264 */ lw     $t5, 0x0($t5)
/* 0268 */ addiu  $a2, $zero, 0x1
/* 026C */ lw     $t6, 0x0($t5)
/* 0270 */ lw     $t9, 0x50($t6)  # gDLL_gameplay[19]
/* 0274 */ jalr   $t9
/* 0278 */ nop
/* 027C */ b      .L2B4
/* 0280 */ lw     $gp, 0x18($sp)
.L284:
/* 0284 */ lw     $t7, 0x24($sp)
/* 0288 */ lw     $t8, GOT_gDLL_gameplay($gp)
/* 028C */ addiu  $a1, $zero, 0xC
/* 0290 */ sb     $zero, 0x0($t7)
/* 0294 */ lw     $t8, 0x0($t8)
/* 0298 */ lb     $a0, 0xAC($s0)
/* 029C */ addiu  $a2, $zero, 0x1
/* 02A0 */ lw     $t0, 0x0($t8)
/* 02A4 */ lw     $t9, 0x50($t0)  # gDLL_gameplay[19]
/* 02A8 */ jalr   $t9
/* 02AC */ nop
/* 02B0 */ lw     $gp, 0x18($sp)
.L2B4:
/* 02B4 */ lw     $ra, 0x1C($sp)
/* 02B8 */ lw     $s0, 0x14($sp)
/* 02BC */ addiu  $sp, $sp, 0x28
/* 02C0 */ jr     $ra
/* 02C4 */ nop

# export 1
glabel CCsandwormBoss_control
/* 02C8 */ lui    $gp, 0x0
/* 02CC */ ori    $gp, $gp, 0x0
/* 02D0 */ nop
/* 02D4 */ addiu  $sp, $sp, -0x20
/* 02D8 */ sw     $ra, 0x1C($sp)
/* 02DC */ sw     $gp, 0x18($sp)
/* 02E0 */ lw     $a1, 0xB8($a0)
/* 02E4 */ lbu    $t6, 0x0($a1)
/* 02E8 */ slti   $at, $t6, 0x3
/* 02EC */ beqz   $at, .L30C
/* 02F0 */ nop
/* 02F4 */ lw     $t9, GOT_text($gp)
/* 02F8 */ addiu  $t9, $t9, %lo(CCsandwormBoss_updateIntro)
/* 02FC */ jalr   $t9
/* 0300 */ nop
/* 0304 */ b      .L320
/* 0308 */ lw     $gp, 0x18($sp)
.L30C:
/* 030C */ lw     $t9, GOT_text($gp)
/* 0310 */ addiu  $t9, $t9, %lo(CCsandwormBoss_updateFight)
/* 0314 */ jalr   $t9
/* 0318 */ nop
/* 031C */ lw     $gp, 0x18($sp)
.L320:
/* 0320 */ lw     $ra, 0x1C($sp)
/* 0324 */ addiu  $sp, $sp, 0x20
/* 0328 */ jr     $ra
/* 032C */ nop

# Finds its partners; bits 0x1EB and 0x1EC switch groups and start the fight with sequence 4.
glabel CCsandwormBoss_updateIntro
/* 0330 */ lui    $gp, 0x0
/* 0334 */ ori    $gp, $gp, 0x0
/* 0338 */ nop
/* 033C */ addiu  $sp, $sp, -0x20
/* 0340 */ sw     $s0, 0x14($sp)
/* 0344 */ or     $s0, $a1, $zero
/* 0348 */ sw     $ra, 0x1C($sp)
/* 034C */ sw     $gp, 0x18($sp)
/* 0350 */ sw     $a0, 0x20($sp)
/* 0354 */ lw     $t6, 0x4($s0)
/* 0358 */ bnel   $t6, $zero, .L378
/* 035C */ lw     $t7, 0x8($s0)
/* 0360 */ lw     $t9, GOT_objGetPlayer($gp)
/* 0364 */ jalr   $t9
/* 0368 */ nop
/* 036C */ lw     $gp, 0x18($sp)
/* 0370 */ sw     $v0, 0x4($s0)
/* 0374 */ lw     $t7, 0x8($s0)
.L378:
/* 0378 */ bnel   $t7, $zero, .L398
/* 037C */ lw     $t8, 0xC($s0)
/* 0380 */ lw     $t9, GOT_func_8002394C($gp)
/* 0384 */ jalr   $t9
/* 0388 */ nop
/* 038C */ lw     $gp, 0x18($sp)
/* 0390 */ sw     $v0, 0x8($s0)
/* 0394 */ lw     $t8, 0xC($s0)
.L398:
/* 0398 */ bnel   $t8, $zero, .L3C0
/* 039C */ lbu    $v0, 0x0($s0)
/* 03A0 */ lw     $t9, GOT_objFindNearestInGroup($gp)
/* 03A4 */ addiu  $a0, $zero, 0x11
/* 03A8 */ lw     $a1, 0x20($sp)
/* 03AC */ jalr   $t9
/* 03B0 */ or     $a2, $zero, $zero
/* 03B4 */ lw     $gp, 0x18($sp)
/* 03B8 */ sw     $v0, 0xC($s0)
/* 03BC */ lbu    $v0, 0x0($s0)
.L3C0:
/* 03C0 */ addiu  $at, $zero, 0x1
/* 03C4 */ beqz   $v0, .L3EC
/* 03C8 */ nop
/* 03CC */ beq    $v0, $at, .L468
/* 03D0 */ addiu  $at, $zero, 0x2
/* 03D4 */ beq    $v0, $at, .L50C
/* 03D8 */ addiu  $at, $zero, 0x3
/* 03DC */ beql   $v0, $at, .L554
/* 03E0 */ lw     $ra, 0x1C($sp)
/* 03E4 */ b      .L554
/* 03E8 */ lw     $ra, 0x1C($sp)
.L3EC:
/* 03EC */ lw     $t9, GOT_bitTableGet($gp)
/* 03F0 */ addiu  $a0, $zero, 0x1EB
/* 03F4 */ jalr   $t9
/* 03F8 */ nop
/* 03FC */ beqz   $v0, .L550
/* 0400 */ lw     $gp, 0x18($sp)
/* 0404 */ lw     $t0, GOT_gDLL_gameplay($gp)
/* 0408 */ lw     $t9, 0x20($sp)
/* 040C */ addiu  $a1, $zero, 0xB
/* 0410 */ lw     $t0, 0x0($t0)
/* 0414 */ lb     $a0, 0xAC($t9)
/* 0418 */ addiu  $a2, $zero, 0x1
/* 041C */ lw     $t1, 0x0($t0)
/* 0420 */ lw     $t9, 0x50($t1)  # gDLL_gameplay[19]
/* 0424 */ jalr   $t9
/* 0428 */ nop
/* 042C */ lw     $gp, 0x18($sp)
/* 0430 */ lw     $t2, 0x20($sp)
/* 0434 */ addiu  $a1, $zero, 0xC
/* 0438 */ lw     $t3, GOT_gDLL_gameplay($gp)
/* 043C */ or     $a2, $zero, $zero
/* 0440 */ lb     $a0, 0xAC($t2)
/* 0444 */ lw     $t3, 0x0($t3)
/* 0448 */ lw     $t4, 0x0($t3)
/* 044C */ lw     $t9, 0x50($t4)  # gDLL_gameplay[19]
/* 0450 */ jalr   $t9
/* 0454 */ nop
/* 0458 */ lw     $gp, 0x18($sp)
/* 045C */ addiu  $t5, $zero, 0x1
/* 0460 */ b      .L550
/* 0464 */ sb     $t5, 0x0($s0)
.L468:
/* 0468 */ lw     $t9, GOT_bitTableGet($gp)
/* 046C */ addiu  $a0, $zero, 0x1EC
/* 0470 */ jalr   $t9
/* 0474 */ nop
/* 0478 */ beqz   $v0, .L550
/* 047C */ lw     $gp, 0x18($sp)
/* 0480 */ lw     $t9, GOT_bitTableGet($gp)
/* 0484 */ addiu  $a0, $zero, 0x22A
/* 0488 */ jalr   $t9
/* 048C */ nop
/* 0490 */ beqz   $v0, .L550
/* 0494 */ lw     $gp, 0x18($sp)
/* 0498 */ lw     $t7, GOT_gDLL_gameplay($gp)
/* 049C */ lw     $t6, 0x20($sp)
/* 04A0 */ addiu  $a1, $zero, 0xB
/* 04A4 */ lw     $t7, 0x0($t7)
/* 04A8 */ or     $a2, $zero, $zero
/* 04AC */ lb     $a0, 0xAC($t6)
/* 04B0 */ lw     $t8, 0x0($t7)
/* 04B4 */ lw     $t9, 0x50($t8)  # gDLL_gameplay[19]
/* 04B8 */ jalr   $t9
/* 04BC */ nop
/* 04C0 */ lw     $gp, 0x18($sp)
/* 04C4 */ lw     $a0, 0x20($sp)
/* 04C8 */ or     $a1, $s0, $zero
/* 04CC */ lw     $t9, GOT_text($gp)
/* 04D0 */ addiu  $t9, $t9, %lo(CCsandwormBoss_startFight)
/* 04D4 */ jalr   $t9
/* 04D8 */ nop
/* 04DC */ lw     $gp, 0x18($sp)
/* 04E0 */ addiu  $a0, $zero, 0x4
/* 04E4 */ lw     $a1, 0xC($s0)
/* 04E8 */ lw     $t0, GOT_gDLL_animseq($gp)
/* 04EC */ addiu  $a2, $zero, -0x1
/* 04F0 */ lw     $t0, 0x0($t0)
/* 04F4 */ lw     $t1, 0x0($t0)
/* 04F8 */ lw     $t9, 0x48($t1)  # gDLL_animseq[17]
/* 04FC */ jalr   $t9
/* 0500 */ nop
/* 0504 */ b      .L550
/* 0508 */ lw     $gp, 0x18($sp)
.L50C:
/* 050C */ lw     $t9, GOT_text($gp)
/* 0510 */ lw     $a0, 0x20($sp)
/* 0514 */ or     $a1, $s0, $zero
/* 0518 */ addiu  $t9, $t9, %lo(CCsandwormBoss_startFight)
/* 051C */ jalr   $t9
/* 0520 */ nop
/* 0524 */ lw     $gp, 0x18($sp)
/* 0528 */ addiu  $a0, $zero, 0x4
/* 052C */ lw     $a1, 0xC($s0)
/* 0530 */ lw     $t2, GOT_gDLL_animseq($gp)
/* 0534 */ addiu  $a2, $zero, 0x2
/* 0538 */ lw     $t2, 0x0($t2)
/* 053C */ lw     $t3, 0x0($t2)
/* 0540 */ lw     $t9, 0x48($t3)  # gDLL_animseq[17]
/* 0544 */ jalr   $t9
/* 0548 */ nop
/* 054C */ lw     $gp, 0x18($sp)
.L550:
/* 0550 */ lw     $ra, 0x1C($sp)
.L554:
/* 0554 */ lw     $s0, 0x14($sp)
/* 0558 */ addiu  $sp, $sp, 0x20
/* 055C */ jr     $ra
/* 0560 */ nop

# State 4, visible, can be hit and does damage.
glabel CCsandwormBoss_startFight
/* 0564 */ lui    $gp, 0x0
/* 0568 */ ori    $gp, $gp, 0x0
/* 056C */ nop
/* 0570 */ addiu  $sp, $sp, -0x20
/* 0574 */ sw     $ra, 0x1C($sp)
/* 0578 */ sw     $gp, 0x18($sp)
/* 057C */ lw     $at, GOT_ro($gp)
/* 0580 */ addiu  $t6, $zero, 0x4
/* 0584 */ sb     $t6, 0x0($a1)
/* 0588 */ lwc1   $f4, %lo(ro_174)($at)
/* 058C */ swc1   $f4, 0x14($a1)
/* 0590 */ lh     $t7, 0x6($a0)
/* 0594 */ andi   $t8, $t7, 0xBFFF
/* 0598 */ sh     $t8, 0x6($a0)
/* 059C */ lw     $t9, GOT_objHitsOn($gp)
/* 05A0 */ sw     $a0, 0x20($sp)
/* 05A4 */ jalr   $t9
/* 05A8 */ nop
/* 05AC */ lw     $gp, 0x18($sp)
/* 05B0 */ lw     $a0, 0x20($sp)
/* 05B4 */ addiu  $a1, $zero, 0xA
/* 05B8 */ lw     $t9, GOT_objSetAttack($gp)
/* 05BC */ addiu  $a2, $zero, 0x1
/* 05C0 */ addiu  $a3, $zero, -0x1
/* 05C4 */ jalr   $t9
/* 05C8 */ nop
/* 05CC */ lw     $gp, 0x18($sp)
/* 05D0 */ lw     $ra, 0x1C($sp)
/* 05D4 */ addiu  $sp, $sp, 0x20
/* 05D8 */ jr     $ra
/* 05DC */ nop

# States 4 to 15: watches, attacks the player, hunts Kyte, eats barrels, dies.
glabel CCsandwormBoss_updateFight
/* 05E0 */ lui    $gp, 0x0
/* 05E4 */ ori    $gp, $gp, 0x0
/* 05E8 */ nop
/* 05EC */ addiu  $sp, $sp, -0x50
/* 05F0 */ sw     $s1, 0x2C($sp)
/* 05F4 */ sw     $s0, 0x28($sp)
/* 05F8 */ or     $s0, $a1, $zero
/* 05FC */ or     $s1, $a0, $zero
/* 0600 */ sw     $ra, 0x34($sp)
/* 0604 */ sw     $gp, 0x30($sp)
/* 0608 */ lw     $t6, 0x4C($s1)
/* 060C */ lw     $at, GOT_D_8008C958($gp)
/* 0610 */ addiu  $a0, $zero, 0x12
/* 0614 */ sw     $t6, 0x4C($sp)
/* 0618 */ lwc1   $f4, 0x18($s0)
/* 061C */ lwc1   $f6, 0x0($at)
/* 0620 */ lw     $at, GOT_ro($gp)
/* 0624 */ or     $a1, $s1, $zero
/* 0628 */ add.s  $f8, $f4, $f6
/* 062C */ addiu  $a2, $sp, 0x48
/* 0630 */ swc1   $f8, 0x18($s0)
/* 0634 */ lw     $t9, GOT_objFindNearestInGroup($gp)
/* 0638 */ lwc1   $f10, %lo(ro_178)($at)
/* 063C */ jalr   $t9
/* 0640 */ swc1   $f10, 0x48($sp)
/* 0644 */ lw     $gp, 0x30($sp)
/* 0648 */ lw     $a1, 0x4($s0)
/* 064C */ addiu  $a0, $s1, 0x18
/* 0650 */ lw     $t9, GOT_vec3fDistanceXZ($gp)
/* 0654 */ sw     $a0, 0x3C($sp)
/* 0658 */ addiu  $a1, $a1, 0x18
/* 065C */ jalr   $t9
/* 0660 */ nop
/* 0664 */ lwc1   $f18, 0x48($sp)
/* 0668 */ lw     $gp, 0x30($sp)
/* 066C */ trunc.w.s $f16, $f0
/* 0670 */ lw     $t9, GOT_func_80060B20($gp)
/* 0674 */ trunc.w.s $f4, $f18
/* 0678 */ lw     $a0, GOT_ro($gp)
/* 067C */ mfc1   $a1, $f16
/* 0680 */ mfc1   $a2, $f4
/* 0684 */ jalr   $t9
/* 0688 */ addiu  $a0, $a0, %lo(ro_34)
/* 068C */ lbu    $t9, 0x0($s0)
/* 0690 */ lw     $gp, 0x30($sp)
/* 0694 */ addiu  $t0, $t9, -0x4
/* 0698 */ sltiu  $at, $t0, 0xC
/* 069C */ beqz   $at, .LFE0
/* 06A0 */ nop
/* 06A4 */ lw     $at, GOT_ro($gp)
/* 06A8 */ sll    $t0, $t0, 2
/* 06AC */ addu   $at, $at, $t0
/* 06B0 */ lw     $t0, %lo(jtbl_17C)($at)
/* 06B4 */ addu   $t0, $t0, $gp
/* 06B8 */ jr     $t0
/* 06BC */ nop
.L6C0:
/* 06C0 */ lw     $t9, GOT_text($gp)
/* 06C4 */ or     $a0, $s1, $zero
/* 06C8 */ lw     $a1, 0x4($s0)
/* 06CC */ addiu  $t9, $t9, %lo(CCsandwormBoss_turnTo)
/* 06D0 */ jalr   $t9
/* 06D4 */ nop
/* 06D8 */ lw     $gp, 0x30($sp)
/* 06DC */ lw     $a1, 0x4($s0)
/* 06E0 */ lw     $a0, 0x3C($sp)
/* 06E4 */ lw     $t9, GOT_vec3fDistanceSquaredXZ($gp)
/* 06E8 */ addiu  $a1, $a1, 0x18
/* 06EC */ jalr   $t9
/* 06F0 */ nop
/* 06F4 */ lw     $gp, 0x30($sp)
/* 06F8 */ or     $a0, $s1, $zero
/* 06FC */ lw     $at, GOT_ro($gp)
/* 0700 */ lwc1   $f6, %lo(ro_1AC)($at)
/* 0704 */ c.lt.s $f0, $f6
/* 0708 */ nop
/* 070C */ bc1fl  .L738
/* 0710 */ lw     $a0, 0x8($s0)
/* 0714 */ lw     $t9, GOT_text($gp)
/* 0718 */ lw     $a1, 0x4($s0)
/* 071C */ or     $a2, $s0, $zero
/* 0720 */ addiu  $t9, $t9, %lo(CCsandwormBoss_startAttack)
/* 0724 */ jalr   $t9
/* 0728 */ addiu  $a3, $zero, 0x5
/* 072C */ b      .LFE0
/* 0730 */ lw     $gp, 0x30($sp)
/* 0734 */ lw     $a0, 0x8($s0)
.L738:
/* 0738 */ lw     $t1, 0x68($a0)
/* 073C */ lw     $t2, 0x0($t1)
/* 0740 */ lw     $t9, 0x64($t2)
/* 0744 */ jalr   $t9
/* 0748 */ nop
/* 074C */ beqz   $v0, .LFE0
/* 0750 */ lw     $gp, 0x30($sp)
/* 0754 */ lw     $t9, GOT_vec3fDistanceXZ($gp)
/* 0758 */ lw     $a1, 0x8($s0)
/* 075C */ lw     $a0, 0x3C($sp)
/* 0760 */ jalr   $t9
/* 0764 */ addiu  $a1, $a1, 0x18
/* 0768 */ lw     $gp, 0x30($sp)
/* 076C */ trunc.w.s $f8, $f0
/* 0770 */ lw     $t9, GOT_func_80060B20($gp)
/* 0774 */ lw     $a0, GOT_ro($gp)
/* 0778 */ mfc1   $a1, $f8
/* 077C */ jalr   $t9
/* 0780 */ addiu  $a0, $a0, %lo(ro_48)
/* 0784 */ lw     $gp, 0x30($sp)
/* 0788 */ lw     $a1, 0x8($s0)
/* 078C */ lw     $a0, 0x3C($sp)
/* 0790 */ lw     $t9, GOT_vec3fDistanceSquaredXZ($gp)
/* 0794 */ addiu  $a1, $a1, 0x18
/* 0798 */ jalr   $t9
/* 079C */ nop
/* 07A0 */ lui    $at, 0x4561
/* 07A4 */ mtc1   $at, $f10
/* 07A8 */ lw     $gp, 0x30($sp)
/* 07AC */ c.lt.s $f0, $f10
/* 07B0 */ nop
/* 07B4 */ bc1f   .LFE0
/* 07B8 */ nop
/* 07BC */ lw     $t9, GOT_text($gp)
/* 07C0 */ or     $a0, $s1, $zero
/* 07C4 */ or     $a1, $s0, $zero
/* 07C8 */ addiu  $t9, $t9, %lo(CCsandwormBoss_startHunt)
/* 07CC */ jalr   $t9
/* 07D0 */ nop
/* 07D4 */ mtc1   $zero, $f16
/* 07D8 */ lw     $gp, 0x30($sp)
/* 07DC */ b      .LFE0
/* 07E0 */ swc1   $f16, 0x18($s0)
.L7E4:
/* 07E4 */ lw     $t9, GOT_text($gp)
/* 07E8 */ or     $a0, $s1, $zero
/* 07EC */ lw     $a1, 0x4($s0)
/* 07F0 */ addiu  $t9, $t9, %lo(CCsandwormBoss_turnTo)
/* 07F4 */ jalr   $t9
/* 07F8 */ nop
/* 07FC */ lw     $gp, 0x30($sp)
/* 0800 */ lwc1   $f4, 0x98($s1)
/* 0804 */ lw     $at, GOT_ro($gp)
/* 0808 */ lwc1   $f18, %lo(ro_1B0)($at)
/* 080C */ c.lt.s $f18, $f4
/* 0810 */ nop
/* 0814 */ bc1f   .LFE0
/* 0818 */ nop
/* 081C */ lw     $t9, GOT_text($gp)
/* 0820 */ or     $a0, $s1, $zero
/* 0824 */ or     $a1, $s0, $zero
/* 0828 */ addiu  $t9, $t9, %lo(CCsandwormBoss_startIdle)
/* 082C */ jalr   $t9
/* 0830 */ nop
/* 0834 */ b      .LFE0
/* 0838 */ lw     $gp, 0x30($sp)
.L83C:
/* 083C */ lw     $t9, GOT_text($gp)
/* 0840 */ or     $a0, $s1, $zero
/* 0844 */ lw     $a1, 0x4($s0)
/* 0848 */ addiu  $t9, $t9, %lo(CCsandwormBoss_turnTo)
/* 084C */ jalr   $t9
/* 0850 */ nop
/* 0854 */ lw     $gp, 0x30($sp)
/* 0858 */ lwc1   $f8, 0x98($s1)
/* 085C */ lw     $at, GOT_ro($gp)
/* 0860 */ lwc1   $f6, %lo(ro_1B4)($at)
/* 0864 */ c.lt.s $f6, $f8
/* 0868 */ nop
/* 086C */ bc1f   .LFE0
/* 0870 */ nop
/* 0874 */ lw     $t9, GOT_text($gp)
/* 0878 */ or     $a0, $s1, $zero
/* 087C */ or     $a1, $s0, $zero
/* 0880 */ addiu  $t9, $t9, %lo(CCsandwormBoss_startHunt)
/* 0884 */ jalr   $t9
/* 0888 */ nop
/* 088C */ b      .LFE0
/* 0890 */ lw     $gp, 0x30($sp)
.L894:
/* 0894 */ lw     $t9, GOT_text($gp)
/* 0898 */ or     $a0, $s1, $zero
/* 089C */ lw     $a1, 0x8($s0)
/* 08A0 */ addiu  $t9, $t9, %lo(CCsandwormBoss_turnTo)
/* 08A4 */ jalr   $t9
/* 08A8 */ nop
/* 08AC */ lw     $gp, 0x30($sp)
/* 08B0 */ lwc1   $f16, 0x98($s1)
/* 08B4 */ lw     $at, GOT_ro($gp)
/* 08B8 */ lwc1   $f10, %lo(ro_1B8)($at)
/* 08BC */ c.lt.s $f10, $f16
/* 08C0 */ nop
/* 08C4 */ bc1f   .LFE0
/* 08C8 */ nop
/* 08CC */ lw     $t9, GOT_text($gp)
/* 08D0 */ or     $a0, $s1, $zero
/* 08D4 */ or     $a1, $s0, $zero
/* 08D8 */ addiu  $t9, $t9, %lo(CCsandwormBoss_startHunt)
/* 08DC */ jalr   $t9
/* 08E0 */ nop
/* 08E4 */ b      .LFE0
/* 08E8 */ lw     $gp, 0x30($sp)
.L8EC:
/* 08EC */ lw     $t9, GOT_text($gp)
/* 08F0 */ or     $a0, $s1, $zero
/* 08F4 */ lw     $a1, 0x4($s0)
/* 08F8 */ addiu  $t9, $t9, %lo(CCsandwormBoss_turnTo)
/* 08FC */ jalr   $t9
/* 0900 */ nop
/* 0904 */ lw     $gp, 0x30($sp)
/* 0908 */ lwc1   $f4, 0x98($s1)
/* 090C */ lw     $at, GOT_ro($gp)
/* 0910 */ lwc1   $f18, %lo(ro_1BC)($at)
/* 0914 */ c.lt.s $f18, $f4
/* 0918 */ nop
/* 091C */ bc1f   .L958
/* 0920 */ nop
/* 0924 */ lw     $at, GOT_ro($gp)
/* 0928 */ addiu  $t4, $zero, 0xD
/* 092C */ sb     $t4, 0x0($s0)
/* 0930 */ lwc1   $f6, %lo(ro_1C0)($at)
/* 0934 */ or     $a0, $s1, $zero
/* 0938 */ addiu  $a1, $zero, 0x5
/* 093C */ swc1   $f6, 0x14($s0)
/* 0940 */ lw     $t9, GOT_objSetAnim($gp)
/* 0944 */ addiu  $a2, $zero, 0x0
/* 0948 */ or     $a3, $zero, $zero
/* 094C */ jalr   $t9
/* 0950 */ nop
/* 0954 */ lw     $gp, 0x30($sp)
.L958:
/* 0958 */ lw     $t9, GOT_text($gp)
/* 095C */ or     $a0, $s1, $zero
/* 0960 */ or     $a1, $s0, $zero
/* 0964 */ addiu  $t9, $t9, %lo(CCsandwormBoss_checkExplosion)
/* 0968 */ jalr   $t9
/* 096C */ nop
/* 0970 */ b      .LFE0
/* 0974 */ lw     $gp, 0x30($sp)
.L978:
/* 0978 */ lw     $t9, GOT_text($gp)
/* 097C */ or     $a0, $s1, $zero
/* 0980 */ lw     $a1, 0x8($s0)
/* 0984 */ addiu  $t9, $t9, %lo(CCsandwormBoss_turnTo)
/* 0988 */ jalr   $t9
/* 098C */ nop
/* 0990 */ lui    $at, 0x4396
/* 0994 */ mtc1   $at, $f8
/* 0998 */ lwc1   $f10, 0x18($s0)
/* 099C */ lw     $gp, 0x30($sp)
/* 09A0 */ c.lt.s $f8, $f10
/* 09A4 */ nop
/* 09A8 */ bc1f   .L9CC
/* 09AC */ nop
/* 09B0 */ lw     $t9, GOT_bitTableSet($gp)
/* 09B4 */ addiu  $a0, $zero, 0x46E
/* 09B8 */ addiu  $a1, $zero, 0x65
/* 09BC */ jalr   $t9
/* 09C0 */ nop
/* 09C4 */ b      .L9E4
/* 09C8 */ lw     $gp, 0x30($sp)
.L9CC:
/* 09CC */ lw     $t9, GOT_bitTableSet($gp)
/* 09D0 */ addiu  $a0, $zero, 0x46E
/* 09D4 */ addiu  $a1, $zero, 0xC3
/* 09D8 */ jalr   $t9
/* 09DC */ nop
/* 09E0 */ lw     $gp, 0x30($sp)
.L9E4:
/* 09E4 */ lw     $t9, GOT_vec3fDistanceSquaredXZ($gp)
/* 09E8 */ lw     $a1, 0x4($s0)
/* 09EC */ lw     $a0, 0x3C($sp)
/* 09F0 */ jalr   $t9
/* 09F4 */ addiu  $a1, $a1, 0x18
/* 09F8 */ lw     $gp, 0x30($sp)
/* 09FC */ or     $a0, $s1, $zero
/* 0A00 */ lw     $at, GOT_ro($gp)
/* 0A04 */ lwc1   $f16, %lo(ro_1C4)($at)
/* 0A08 */ c.lt.s $f0, $f16
/* 0A0C */ nop
/* 0A10 */ bc1f   .LA38
/* 0A14 */ nop
/* 0A18 */ lw     $t9, GOT_text($gp)
/* 0A1C */ lw     $a1, 0x4($s0)
/* 0A20 */ or     $a2, $s0, $zero
/* 0A24 */ addiu  $t9, $t9, %lo(CCsandwormBoss_startAttack)
/* 0A28 */ jalr   $t9
/* 0A2C */ addiu  $a3, $zero, 0x6
/* 0A30 */ b      .LFE0
/* 0A34 */ lw     $gp, 0x30($sp)
.LA38:
/* 0A38 */ lw     $t9, GOT_vec3fDistanceSquaredXZ($gp)
/* 0A3C */ lw     $a1, 0x8($s0)
/* 0A40 */ lw     $a0, 0x3C($sp)
/* 0A44 */ jalr   $t9
/* 0A48 */ addiu  $a1, $a1, 0x18
/* 0A4C */ lw     $gp, 0x30($sp)
/* 0A50 */ or     $a0, $s1, $zero
/* 0A54 */ lw     $at, GOT_ro($gp)
/* 0A58 */ lwc1   $f18, %lo(ro_1C8)($at)
/* 0A5C */ c.lt.s $f0, $f18
/* 0A60 */ nop
/* 0A64 */ bc1fl  .LA90
/* 0A68 */ lw     $a0, 0x8($s0)
/* 0A6C */ lw     $t9, GOT_text($gp)
/* 0A70 */ lw     $a1, 0x8($s0)
/* 0A74 */ or     $a2, $s0, $zero
/* 0A78 */ addiu  $t9, $t9, %lo(CCsandwormBoss_startAttack)
/* 0A7C */ jalr   $t9
/* 0A80 */ addiu  $a3, $zero, 0x7
/* 0A84 */ b      .LFE0
/* 0A88 */ lw     $gp, 0x30($sp)
/* 0A8C */ lw     $a0, 0x8($s0)
.LA90:
/* 0A90 */ lw     $t5, 0x68($a0)
/* 0A94 */ lw     $t6, 0x0($t5)
/* 0A98 */ lw     $t9, 0x64($t6)
/* 0A9C */ jalr   $t9
/* 0AA0 */ nop
/* 0AA4 */ bnez   $v0, .LADC
/* 0AA8 */ lw     $gp, 0x30($sp)
/* 0AAC */ lw     $t9, GOT_vec3fDistanceSquaredXZ($gp)
/* 0AB0 */ lw     $a1, 0x8($s0)
/* 0AB4 */ lw     $a0, 0x3C($sp)
/* 0AB8 */ jalr   $t9
/* 0ABC */ addiu  $a1, $a1, 0x18
/* 0AC0 */ lw     $gp, 0x30($sp)
/* 0AC4 */ lw     $at, GOT_ro($gp)
/* 0AC8 */ lwc1   $f4, %lo(ro_1CC)($at)
/* 0ACC */ c.lt.s $f0, $f4
/* 0AD0 */ nop
/* 0AD4 */ bc1f   .LB1C
/* 0AD8 */ nop
.LADC:
/* 0ADC */ lw     $t9, GOT_objCalcAnimSpeed($gp)
/* 0AE0 */ or     $a0, $s1, $zero
/* 0AE4 */ lui    $a1, 0x3FC0
/* 0AE8 */ jalr   $t9
/* 0AEC */ addiu  $a2, $s0, 0x14
/* 0AF0 */ lw     $gp, 0x30($sp)
/* 0AF4 */ lw     $a1, 0x8($s0)
/* 0AF8 */ or     $a0, $s1, $zero
/* 0AFC */ lw     $t9, GOT_text($gp)
/* 0B00 */ lui    $a2, 0x3FC0
/* 0B04 */ addiu  $a1, $a1, 0xC
/* 0B08 */ addiu  $t9, $t9, %lo(CCsandwormBoss_moveTo)
/* 0B0C */ jalr   $t9
/* 0B10 */ nop
/* 0B14 */ b      .LFE0
/* 0B18 */ lw     $gp, 0x30($sp)
.LB1C:
/* 0B1C */ lw     $t9, GOT_vec3fDistanceSquaredXZ($gp)
/* 0B20 */ lw     $a1, 0x4C($sp)
/* 0B24 */ lw     $a0, 0x3C($sp)
/* 0B28 */ jalr   $t9
/* 0B2C */ addiu  $a1, $a1, 0x8
/* 0B30 */ lw     $gp, 0x30($sp)
/* 0B34 */ lw     $at, GOT_ro($gp)
/* 0B38 */ lwc1   $f6, %lo(ro_1D0)($at)
/* 0B3C */ c.lt.s $f0, $f6
/* 0B40 */ nop
/* 0B44 */ bc1f   .LB6C
/* 0B48 */ nop
/* 0B4C */ lw     $t9, GOT_text($gp)
/* 0B50 */ or     $a0, $s1, $zero
/* 0B54 */ or     $a1, $s0, $zero
/* 0B58 */ addiu  $t9, $t9, %lo(CCsandwormBoss_startIdle)
/* 0B5C */ jalr   $t9
/* 0B60 */ nop
/* 0B64 */ b      .LFE0
/* 0B68 */ lw     $gp, 0x30($sp)
.LB6C:
/* 0B6C */ lw     $at, GOT_ro($gp)
/* 0B70 */ addiu  $t7, $zero, 0xA
/* 0B74 */ sb     $t7, 0x0($s0)
/* 0B78 */ lwc1   $f8, %lo(ro_1D4)($at)
/* 0B7C */ or     $a0, $s1, $zero
/* 0B80 */ addiu  $a1, $zero, 0x2
/* 0B84 */ swc1   $f8, 0x14($s0)
/* 0B88 */ lw     $t9, GOT_objSetAnim($gp)
/* 0B8C */ addiu  $a2, $zero, 0x0
/* 0B90 */ or     $a3, $zero, $zero
/* 0B94 */ jalr   $t9
/* 0B98 */ nop
/* 0B9C */ b      .LFE0
/* 0BA0 */ lw     $gp, 0x30($sp)
.LBA4:
/* 0BA4 */ lw     $at, GOT_ro($gp)
/* 0BA8 */ lwc1   $f16, 0x98($s1)
/* 0BAC */ addiu  $t8, $zero, 0xB
/* 0BB0 */ lwc1   $f10, %lo(ro_1D8)($at)
/* 0BB4 */ c.lt.s $f10, $f16
/* 0BB8 */ nop
/* 0BBC */ bc1f   .LFE0
/* 0BC0 */ nop
/* 0BC4 */ b      .LFE0
/* 0BC8 */ sb     $t8, 0x0($s0)
.LBCC:
/* 0BCC */ lw     $v0, 0x4C($sp)
/* 0BD0 */ lwc1   $f6, 0xC($s1)
/* 0BD4 */ or     $a0, $s1, $zero
/* 0BD8 */ lwc1   $f18, 0x8($v0)
/* 0BDC */ trunc.w.s $f8, $f6
/* 0BE0 */ trunc.w.s $f4, $f18
/* 0BE4 */ mfc1   $t3, $f8
/* 0BE8 */ mfc1   $t1, $f4
/* 0BEC */ nop
/* 0BF0 */ bne    $t1, $t3, .LE10
/* 0BF4 */ nop
/* 0BF8 */ lwc1   $f10, 0x10($v0)
/* 0BFC */ lwc1   $f18, 0x14($s1)
/* 0C00 */ trunc.w.s $f16, $f10
/* 0C04 */ trunc.w.s $f4, $f18
/* 0C08 */ mfc1   $t5, $f16
/* 0C0C */ mfc1   $t9, $f4
/* 0C10 */ nop
/* 0C14 */ bne    $t5, $t9, .LE10
/* 0C18 */ nop
/* 0C1C */ lw     $t9, GOT_vec3fDistanceSquaredXZ($gp)
/* 0C20 */ lw     $a1, 0x4($s0)
/* 0C24 */ lw     $a0, 0x3C($sp)
/* 0C28 */ jalr   $t9
/* 0C2C */ addiu  $a1, $a1, 0x18
/* 0C30 */ lw     $gp, 0x30($sp)
/* 0C34 */ swc1   $f0, 0x48($sp)
/* 0C38 */ lw     $at, GOT_ro($gp)
/* 0C3C */ lwc1   $f6, %lo(ro_1DC)($at)
/* 0C40 */ c.lt.s $f0, $f6
/* 0C44 */ nop
/* 0C48 */ bc1f   .LC80
/* 0C4C */ nop
/* 0C50 */ lw     $t7, GOT_gDLL_animseq($gp)
/* 0C54 */ sb     $zero, 0x3($s0)
/* 0C58 */ addiu  $a0, $zero, 0x8
/* 0C5C */ lw     $t7, 0x0($t7)
/* 0C60 */ lw     $a1, 0xC($s0)
/* 0C64 */ addiu  $a2, $zero, -0x1
/* 0C68 */ lw     $t8, 0x0($t7)
/* 0C6C */ lw     $t9, 0x48($t8)  # gDLL_animseq[17]
/* 0C70 */ jalr   $t9
/* 0C74 */ nop
/* 0C78 */ b      .LFE0
/* 0C7C */ lw     $gp, 0x30($sp)
.LC80:
/* 0C80 */ lw     $at, GOT_ro($gp)
/* 0C84 */ addiu  $a0, $zero, 0x12
/* 0C88 */ or     $a1, $s1, $zero
/* 0C8C */ lwc1   $f8, %lo(ro_1E0)($at)
/* 0C90 */ lui    $at, 0x4248
/* 0C94 */ c.lt.s $f0, $f8
/* 0C98 */ nop
/* 0C9C */ bc1f   .LD48
/* 0CA0 */ nop
/* 0CA4 */ lw     $at, GOT_ro($gp)
/* 0CA8 */ addiu  $t0, $zero, 0xC
/* 0CAC */ sb     $t0, 0x0($s0)
/* 0CB0 */ lwc1   $f10, %lo(ro_1E4)($at)
/* 0CB4 */ or     $a0, $s1, $zero
/* 0CB8 */ addiu  $a1, $zero, 0x8
/* 0CBC */ swc1   $f10, 0x14($s0)
/* 0CC0 */ lw     $t9, GOT_objSetAnim($gp)
/* 0CC4 */ addiu  $a2, $zero, 0x0
/* 0CC8 */ or     $a3, $zero, $zero
/* 0CCC */ jalr   $t9
/* 0CD0 */ nop
/* 0CD4 */ lw     $gp, 0x30($sp)
/* 0CD8 */ or     $a0, $zero, $zero
/* 0CDC */ addiu  $a1, $zero, 0x3
/* 0CE0 */ lw     $t9, GOT_mathRnd($gp)
/* 0CE4 */ jalr   $t9
/* 0CE8 */ nop
/* 0CEC */ lw     $gp, 0x30($sp)
/* 0CF0 */ sll    $t2, $v0, 2
/* 0CF4 */ or     $a0, $s1, $zero
/* 0CF8 */ lw     $t1, GOT_data($gp)
/* 0CFC */ lw     $t4, GOT_gDLL_amsfx($gp)
/* 0D00 */ addiu  $a2, $zero, 0x7F
/* 0D04 */ addiu  $t1, $t1, %lo(data_C)
/* 0D08 */ addu   $t3, $t2, $t1
/* 0D0C */ lhu    $a1, 0x2($t3)
/* 0D10 */ lw     $t4, 0x0($t4)
/* 0D14 */ sw     $zero, 0x18($sp)
/* 0D18 */ sw     $zero, 0x14($sp)
/* 0D1C */ sw     $zero, 0x10($sp)
/* 0D20 */ lw     $t6, 0x0($t4)
/* 0D24 */ or     $a3, $zero, $zero
/* 0D28 */ lw     $t9, 0xC($t6)  # gDLL_amsfx[2]
/* 0D2C */ jalr   $t9
/* 0D30 */ nop
/* 0D34 */ lw     $gp, 0x30($sp)
/* 0D38 */ addiu  $t5, $zero, 0x3
/* 0D3C */ sb     $zero, 0x2($s0)
/* 0D40 */ b      .LFE0
/* 0D44 */ sb     $t5, 0x1($s0)
.LD48:
/* 0D48 */ lw     $t9, GOT_objFindNearestInGroup($gp)
/* 0D4C */ mtc1   $at, $f16
/* 0D50 */ addiu  $a2, $sp, 0x48
/* 0D54 */ jalr   $t9
/* 0D58 */ swc1   $f16, 0x48($sp)
/* 0D5C */ lw     $gp, 0x30($sp)
/* 0D60 */ beqz   $v0, .LDCC
/* 0D64 */ sw     $v0, 0x10($s0)
/* 0D68 */ lw     $t8, GOT_gDLL_carryable($gp)
/* 0D6C */ lw     $a0, 0xB8($v0)
/* 0D70 */ lw     $t8, 0x0($t8)
/* 0D74 */ lw     $t0, 0x0($t8)
/* 0D78 */ lw     $t9, 0x14($t0)  # gDLL_carryable[4]
/* 0D7C */ jalr   $t9
/* 0D80 */ nop
/* 0D84 */ bnez   $v0, .LDCC
/* 0D88 */ lw     $gp, 0x30($sp)
/* 0D8C */ mtc1   $zero, $f18
/* 0D90 */ lw     $t1, GOT_gDLL_animseq($gp)
/* 0D94 */ addiu  $t2, $zero, 0xD
/* 0D98 */ sb     $t2, 0x0($s0)
/* 0D9C */ sb     $zero, 0x3($s0)
/* 0DA0 */ swc1   $f18, 0x18($s0)
/* 0DA4 */ lw     $t1, 0x0($t1)
/* 0DA8 */ addiu  $a0, $zero, 0x5
/* 0DAC */ lw     $a1, 0xC($s0)
/* 0DB0 */ lw     $t3, 0x0($t1)
/* 0DB4 */ addiu  $a2, $zero, -0x1
/* 0DB8 */ lw     $t9, 0x48($t3)  # gDLL_animseq[17]
/* 0DBC */ jalr   $t9
/* 0DC0 */ nop
/* 0DC4 */ b      .LFE0
/* 0DC8 */ lw     $gp, 0x30($sp)
.LDCC:
/* 0DCC */ lw     $at, GOT_ro($gp)
/* 0DD0 */ addiu  $t4, $zero, 0xC
/* 0DD4 */ sb     $t4, 0x0($s0)
/* 0DD8 */ lwc1   $f4, %lo(ro_1E8)($at)
/* 0DDC */ or     $a0, $s1, $zero
/* 0DE0 */ addiu  $a1, $zero, 0xB
/* 0DE4 */ swc1   $f4, 0x14($s0)
/* 0DE8 */ lw     $t9, GOT_objSetAnim($gp)
/* 0DEC */ addiu  $a2, $zero, 0x0
/* 0DF0 */ or     $a3, $zero, $zero
/* 0DF4 */ jalr   $t9
/* 0DF8 */ nop
/* 0DFC */ lw     $gp, 0x30($sp)
/* 0E00 */ addiu  $t6, $zero, 0x3
/* 0E04 */ sb     $zero, 0x2($s0)
/* 0E08 */ b      .LFE0
/* 0E0C */ sb     $t6, 0x1($s0)
.LE10:
/* 0E10 */ lw     $t9, GOT_text($gp)
/* 0E14 */ addiu  $a1, $v0, 0x8
/* 0E18 */ sw     $a1, 0x38($sp)
/* 0E1C */ addiu  $t9, $t9, %lo(CCsandwormBoss_moveTo)
/* 0E20 */ jalr   $t9
/* 0E24 */ lui    $a2, 0x4040
/* 0E28 */ lw     $gp, 0x30($sp)
/* 0E2C */ lw     $a1, 0x38($sp)
/* 0E30 */ lw     $a0, 0x3C($sp)
/* 0E34 */ lw     $t9, GOT_vec3fDistanceSquaredXZ($gp)
/* 0E38 */ jalr   $t9
/* 0E3C */ nop
/* 0E40 */ lw     $gp, 0x30($sp)
/* 0E44 */ addiu  $t5, $zero, 0x1
/* 0E48 */ lw     $at, GOT_ro($gp)
/* 0E4C */ lwc1   $f6, %lo(ro_1EC)($at)
/* 0E50 */ c.lt.s $f0, $f6
/* 0E54 */ nop
/* 0E58 */ bc1f   .LFE0
/* 0E5C */ nop
/* 0E60 */ b      .LFE0
/* 0E64 */ sb     $t5, 0x2($s0)
.LE68:
/* 0E68 */ lw     $t9, GOT_text($gp)
/* 0E6C */ or     $a0, $s1, $zero
/* 0E70 */ lw     $a1, 0x4($s0)
/* 0E74 */ addiu  $t9, $t9, %lo(CCsandwormBoss_turnTo)
/* 0E78 */ jalr   $t9
/* 0E7C */ nop
/* 0E80 */ lw     $gp, 0x30($sp)
/* 0E84 */ lwc1   $f10, 0x98($s1)
/* 0E88 */ lw     $at, GOT_ro($gp)
/* 0E8C */ lwc1   $f8, %lo(ro_1F0)($at)
/* 0E90 */ c.lt.s $f8, $f10
/* 0E94 */ nop
/* 0E98 */ bc1f   .LFE0
/* 0E9C */ nop
/* 0EA0 */ lw     $t9, GOT_text($gp)
/* 0EA4 */ or     $a0, $s1, $zero
/* 0EA8 */ or     $a1, $s0, $zero
/* 0EAC */ addiu  $t9, $t9, %lo(CCsandwormBoss_startIdle)
/* 0EB0 */ jalr   $t9
/* 0EB4 */ nop
/* 0EB8 */ b      .LFE0
/* 0EBC */ lw     $gp, 0x30($sp)
.LEC0:
/* 0EC0 */ lw     $v0, 0x10($s0)
/* 0EC4 */ addiu  $t0, $zero, 0x4
/* 0EC8 */ beqz   $v0, .LEF8
/* 0ECC */ nop
/* 0ED0 */ lw     $v1, 0x4C($v0)
/* 0ED4 */ lwc1   $f16, 0x8($v1)
/* 0ED8 */ swc1   $f16, 0xC($v0)
/* 0EDC */ lw     $t7, 0x10($s0)
/* 0EE0 */ lwc1   $f18, 0xC($v1)
/* 0EE4 */ swc1   $f18, 0x10($t7)
/* 0EE8 */ lw     $t8, 0x10($s0)
/* 0EEC */ lwc1   $f4, 0x10($v1)
/* 0EF0 */ swc1   $f4, 0x14($t8)
/* 0EF4 */ sw     $zero, 0x10($s0)
.LEF8:
/* 0EF8 */ lw     $at, GOT_ro($gp)
/* 0EFC */ lwc1   $f8, 0x18($s0)
/* 0F00 */ lwc1   $f6, %lo(ro_1F4)($at)
/* 0F04 */ c.lt.s $f6, $f8
/* 0F08 */ nop
/* 0F0C */ bc1f   .LF1C
/* 0F10 */ nop
/* 0F14 */ b      .LF6C
/* 0F18 */ sb     $t0, 0x0($s0)
.LF1C:
/* 0F1C */ lw     $t9, GOT_vec3fDistanceSquaredXZ($gp)
/* 0F20 */ lw     $a1, 0x4($s0)
/* 0F24 */ lw     $a0, 0x3C($sp)
/* 0F28 */ jalr   $t9
/* 0F2C */ addiu  $a1, $a1, 0x18
/* 0F30 */ lw     $gp, 0x30($sp)
/* 0F34 */ or     $a0, $s1, $zero
/* 0F38 */ lw     $at, GOT_ro($gp)
/* 0F3C */ lwc1   $f10, %lo(ro_1F8)($at)
/* 0F40 */ c.lt.s $f0, $f10
/* 0F44 */ nop
/* 0F48 */ bc1f   .LF6C
/* 0F4C */ nop
/* 0F50 */ lw     $t9, GOT_text($gp)
/* 0F54 */ lw     $a1, 0x4($s0)
/* 0F58 */ or     $a2, $s0, $zero
/* 0F5C */ addiu  $t9, $t9, %lo(CCsandwormBoss_startAttack)
/* 0F60 */ jalr   $t9
/* 0F64 */ addiu  $a3, $zero, 0x8
/* 0F68 */ lw     $gp, 0x30($sp)
.LF6C:
/* 0F6C */ lw     $t9, GOT_text($gp)
/* 0F70 */ or     $a0, $s1, $zero
/* 0F74 */ or     $a1, $s0, $zero
/* 0F78 */ addiu  $t9, $t9, %lo(CCsandwormBoss_checkExplosion)
/* 0F7C */ jalr   $t9
/* 0F80 */ nop
/* 0F84 */ b      .LFE0
/* 0F88 */ lw     $gp, 0x30($sp)
.LF8C:
/* 0F8C */ addiu  $t2, $zero, 0xF
/* 0F90 */ sb     $t2, 0x0($s0)
/* 0F94 */ lh     $t1, 0x6($s1)
/* 0F98 */ or     $a0, $s1, $zero
/* 0F9C */ ori    $t3, $t1, 0x4000
/* 0FA0 */ sh     $t3, 0x6($s1)
/* 0FA4 */ lw     $t9, GOT_func_800267A4($gp)
/* 0FA8 */ jalr   $t9
/* 0FAC */ nop
/* 0FB0 */ lw     $gp, 0x30($sp)
/* 0FB4 */ or     $a0, $s1, $zero
/* 0FB8 */ lw     $t9, GOT_func_80026160($gp)
/* 0FBC */ jalr   $t9
/* 0FC0 */ nop
/* 0FC4 */ lw     $gp, 0x30($sp)
/* 0FC8 */ addiu  $a0, $zero, 0x3FB
/* 0FCC */ addiu  $a1, $zero, 0x1
/* 0FD0 */ lw     $t9, GOT_bitTableSet($gp)
/* 0FD4 */ jalr   $t9
/* 0FD8 */ nop
/* 0FDC */ lw     $gp, 0x30($sp)
.LFE0:
/* 0FE0 */ lw     $t9, GOT_objAdvanceAnim($gp)
/* 0FE4 */ lw     $a2, GOT_D_8008C958($gp)
/* 0FE8 */ or     $a0, $s1, $zero
/* 0FEC */ lw     $a1, 0x14($s0)
/* 0FF0 */ or     $a3, $zero, $zero
/* 0FF4 */ jalr   $t9
/* 0FF8 */ lw     $a2, 0x0($a2)
/* 0FFC */ lw     $gp, 0x30($sp)
/* 1000 */ or     $a0, $s1, $zero
/* 1004 */ or     $a1, $s0, $zero
/* 1008 */ lw     $t9, GOT_text($gp)
/* 100C */ addiu  $t9, $t9, %lo(CCsandwormBoss_throwSand)
/* 1010 */ jalr   $t9
/* 1014 */ nop
/* 1018 */ lw     $gp, 0x30($sp)
.L101C:
/* 101C */ lw     $ra, 0x34($sp)
/* 1020 */ lw     $s0, 0x28($sp)
/* 1024 */ lw     $s1, 0x2C($sp)
/* 1028 */ jr     $ra
/* 102C */ addiu  $sp, $sp, 0x50

# State 4 with animation 5.
glabel CCsandwormBoss_startIdle
/* 1030 */ lui    $gp, 0x0
/* 1034 */ ori    $gp, $gp, 0x0
/* 1038 */ nop
/* 103C */ addiu  $sp, $sp, -0x20
/* 1040 */ sw     $ra, 0x1C($sp)
/* 1044 */ sw     $gp, 0x18($sp)
/* 1048 */ sw     $a1, 0x24($sp)
/* 104C */ lw     $t7, 0x24($sp)
/* 1050 */ lw     $at, GOT_ro($gp)
/* 1054 */ addiu  $t6, $zero, 0x4
/* 1058 */ sb     $t6, 0x0($t7)
/* 105C */ lwc1   $f4, %lo(ro_1FC)($at)
/* 1060 */ addiu  $a1, $zero, 0x5
/* 1064 */ addiu  $a2, $zero, 0x0
/* 1068 */ swc1   $f4, 0x14($t7)
/* 106C */ lw     $t9, GOT_objSetAnim($gp)
/* 1070 */ or     $a3, $zero, $zero
/* 1074 */ jalr   $t9
/* 1078 */ nop
/* 107C */ lw     $gp, 0x18($sp)
/* 1080 */ lw     $ra, 0x1C($sp)
/* 1084 */ addiu  $sp, $sp, 0x20
/* 1088 */ jr     $ra
/* 108C */ nop

# Attack animation: 0x100 within 90 units, else one of three; one of four sounds.
glabel CCsandwormBoss_startAttack
/* 1090 */ lui    $gp, 0x0
/* 1094 */ ori    $gp, $gp, 0x0
/* 1098 */ nop
/* 109C */ addiu  $sp, $sp, -0x30
/* 10A0 */ sw     $s0, 0x24($sp)
/* 10A4 */ or     $s0, $a0, $zero
/* 10A8 */ sw     $ra, 0x2C($sp)
/* 10AC */ sw     $gp, 0x28($sp)
/* 10B0 */ sw     $a1, 0x34($sp)
/* 10B4 */ sw     $a2, 0x38($sp)
/* 10B8 */ sw     $a3, 0x3C($sp)
/* 10BC */ lw     $t9, GOT_vec3fDistanceSquaredXZ($gp)
/* 10C0 */ lw     $a1, 0x34($sp)
/* 10C4 */ addiu  $a0, $s0, 0x18
/* 10C8 */ jalr   $t9
/* 10CC */ addiu  $a1, $a1, 0x18
/* 10D0 */ lw     $gp, 0x28($sp)
/* 10D4 */ lw     $v0, 0x38($sp)
/* 10D8 */ lw     $v1, 0x3C($sp)
/* 10DC */ lw     $at, GOT_ro($gp)
/* 10E0 */ lwc1   $f4, %lo(ro_200)($at)
/* 10E4 */ c.lt.s $f0, $f4
/* 10E8 */ nop
/* 10EC */ bc1f   .L1188
/* 10F0 */ nop
/* 10F4 */ lw     $at, GOT_ro($gp)
/* 10F8 */ sb     $v1, 0x0($v0)
/* 10FC */ or     $a0, $s0, $zero
/* 1100 */ lwc1   $f6, %lo(ro_204)($at)
/* 1104 */ addiu  $a1, $zero, 0x100
/* 1108 */ addiu  $a2, $zero, 0x0
/* 110C */ swc1   $f6, 0x14($v0)
/* 1110 */ lw     $t9, GOT_objSetAnim($gp)
/* 1114 */ or     $a3, $zero, $zero
/* 1118 */ jalr   $t9
/* 111C */ nop
/* 1120 */ lw     $gp, 0x28($sp)
/* 1124 */ or     $a0, $zero, $zero
/* 1128 */ addiu  $a1, $zero, 0x3
/* 112C */ lw     $t9, GOT_mathRnd($gp)
/* 1130 */ jalr   $t9
/* 1134 */ nop
/* 1138 */ lw     $gp, 0x28($sp)
/* 113C */ sll    $t6, $v0, 2
/* 1140 */ or     $a0, $s0, $zero
/* 1144 */ lw     $t7, GOT_data($gp)
/* 1148 */ lw     $t9, GOT_gDLL_amsfx($gp)
/* 114C */ addiu  $a2, $zero, 0x7F
/* 1150 */ addiu  $t7, $t7, %lo(data_C)
/* 1154 */ addu   $t8, $t6, $t7
/* 1158 */ lhu    $a1, 0x2($t8)
/* 115C */ lw     $t9, 0x0($t9)
/* 1160 */ sw     $zero, 0x18($sp)
/* 1164 */ sw     $zero, 0x14($sp)
/* 1168 */ sw     $zero, 0x10($sp)
/* 116C */ lw     $t0, 0x0($t9)
/* 1170 */ or     $a3, $zero, $zero
/* 1174 */ lw     $t9, 0xC($t0)  # gDLL_amsfx[2]
/* 1178 */ jalr   $t9
/* 117C */ nop
/* 1180 */ b      .L123C
/* 1184 */ lw     $gp, 0x28($sp)
.L1188:
/* 1188 */ lw     $at, GOT_ro($gp)
/* 118C */ sb     $v1, 0x0($v0)
/* 1190 */ or     $a0, $zero, $zero
/* 1194 */ lwc1   $f8, %lo(ro_208)($at)
/* 1198 */ addiu  $a1, $zero, 0x2
/* 119C */ swc1   $f8, 0x14($v0)
/* 11A0 */ lw     $t9, GOT_mathRnd($gp)
/* 11A4 */ jalr   $t9
/* 11A8 */ nop
/* 11AC */ lw     $gp, 0x28($sp)
/* 11B0 */ sll    $t1, $v0, 2
/* 11B4 */ or     $a0, $s0, $zero
/* 11B8 */ lw     $t2, GOT_data($gp)
/* 11BC */ lw     $t9, GOT_objSetAnim($gp)
/* 11C0 */ addiu  $a2, $zero, 0x0
/* 11C4 */ addiu  $t2, $t2, %lo(data_0)
/* 11C8 */ addu   $t3, $t1, $t2
/* 11CC */ lw     $a1, 0x0($t3)
/* 11D0 */ jalr   $t9
/* 11D4 */ or     $a3, $zero, $zero
/* 11D8 */ lw     $gp, 0x28($sp)
/* 11DC */ or     $a0, $zero, $zero
/* 11E0 */ addiu  $a1, $zero, 0x3
/* 11E4 */ lw     $t9, GOT_mathRnd($gp)
/* 11E8 */ jalr   $t9
/* 11EC */ nop
/* 11F0 */ lw     $gp, 0x28($sp)
/* 11F4 */ sll    $t4, $v0, 2
/* 11F8 */ or     $a0, $s0, $zero
/* 11FC */ lw     $t5, GOT_data($gp)
/* 1200 */ lw     $t7, GOT_gDLL_amsfx($gp)
/* 1204 */ addiu  $a2, $zero, 0x7F
/* 1208 */ addiu  $t5, $t5, %lo(data_C)
/* 120C */ addu   $t6, $t4, $t5
/* 1210 */ lhu    $a1, 0x2($t6)
/* 1214 */ lw     $t7, 0x0($t7)
/* 1218 */ sw     $zero, 0x18($sp)
/* 121C */ sw     $zero, 0x14($sp)
/* 1220 */ sw     $zero, 0x10($sp)
/* 1224 */ lw     $t8, 0x0($t7)
/* 1228 */ or     $a3, $zero, $zero
/* 122C */ lw     $t9, 0xC($t8)  # gDLL_amsfx[2]
/* 1230 */ jalr   $t9
/* 1234 */ nop
/* 1238 */ lw     $gp, 0x28($sp)
.L123C:
/* 123C */ lw     $ra, 0x2C($sp)
/* 1240 */ lw     $s0, 0x24($sp)
/* 1244 */ addiu  $sp, $sp, 0x30
/* 1248 */ jr     $ra
/* 124C */ nop

# State 9 with animation 15: goes after the sidekick.
glabel CCsandwormBoss_startHunt
/* 1250 */ lui    $gp, 0x0
/* 1254 */ ori    $gp, $gp, 0x0
/* 1258 */ nop
/* 125C */ addiu  $sp, $sp, -0x20
/* 1260 */ sw     $ra, 0x1C($sp)
/* 1264 */ sw     $gp, 0x18($sp)
/* 1268 */ sw     $a1, 0x24($sp)
/* 126C */ lw     $t7, 0x24($sp)
/* 1270 */ lw     $at, GOT_ro($gp)
/* 1274 */ addiu  $t6, $zero, 0x9
/* 1278 */ sb     $t6, 0x0($t7)
/* 127C */ lwc1   $f4, %lo(ro_20C)($at)
/* 1280 */ addiu  $a1, $zero, 0xF
/* 1284 */ addiu  $a2, $zero, 0x0
/* 1288 */ swc1   $f4, 0x14($t7)
/* 128C */ lw     $t9, GOT_objSetAnim($gp)
/* 1290 */ or     $a3, $zero, $zero
/* 1294 */ jalr   $t9
/* 1298 */ nop
/* 129C */ lw     $gp, 0x18($sp)
/* 12A0 */ lw     $ra, 0x1C($sp)
/* 12A4 */ addiu  $sp, $sp, 0x20
/* 12A8 */ jr     $ra
/* 12AC */ nop

# Turns by at most 0x1000 a frame towards an object.
glabel CCsandwormBoss_turnTo
/* 12B0 */ lui    $gp, 0x0
/* 12B4 */ ori    $gp, $gp, 0x0
/* 12B8 */ nop
/* 12BC */ addiu  $sp, $sp, -0x20
/* 12C0 */ sw     $ra, 0x1C($sp)
/* 12C4 */ sw     $gp, 0x18($sp)
/* 12C8 */ or     $a2, $a0, $zero
/* 12CC */ lwc1   $f18, 0xC($a2)
/* 12D0 */ lw     $t9, GOT_arctan2f($gp)
/* 12D4 */ lwc1   $f16, 0xC($a1)
/* 12D8 */ lwc1   $f10, 0x14($a2)
/* 12DC */ lwc1   $f8, 0x14($a1)
/* 12E0 */ sub.s  $f12, $f18, $f16
/* 12E4 */ sw     $a2, 0x20($sp)
/* 12E8 */ jalr   $t9
/* 12EC */ sub.s  $f14, $f10, $f8
/* 12F0 */ lw     $a2, 0x20($sp)
/* 12F4 */ sll    $a3, $v0, 16
/* 12F8 */ sra    $t6, $a3, 16
/* 12FC */ lh     $a1, 0x0($a2)
/* 1300 */ andi   $t7, $t6, 0xFFFF
/* 1304 */ ori    $at, $zero, 0x8001
/* 1308 */ subu   $a0, $a1, $t7
/* 130C */ slt    $at, $a0, $at
/* 1310 */ lw     $gp, 0x18($sp)
/* 1314 */ or     $v1, $a0, $zero
/* 1318 */ bnez   $at, .L132C
/* 131C */ or     $a3, $t6, $zero
/* 1320 */ lui    $at, 0xFFFF
/* 1324 */ ori    $at, $at, 0x1
/* 1328 */ addu   $v1, $a0, $at
.L132C:
/* 132C */ slti   $at, $v1, -0x8000
/* 1330 */ beqz   $at, .L1340
/* 1334 */ addiu  $t8, $a1, -0x1000
/* 1338 */ ori    $at, $zero, 0xFFFF
/* 133C */ addu   $v1, $v1, $at
.L1340:
/* 1340 */ sra    $v0, $v1, 8
/* 1344 */ slti   $at, $v0, 0x11
/* 1348 */ bnel   $at, $zero, .L135C
/* 134C */ slti   $at, $v0, -0x10
/* 1350 */ b      .L1374
/* 1354 */ sh     $t8, 0x0($a2)
/* 1358 */ slti   $at, $v0, -0x10
.L135C:
/* 135C */ beql   $at, $zero, .L1374
/* 1360 */ sh     $a3, 0x0($a2)
/* 1364 */ addiu  $t9, $a1, 0x1000
/* 1368 */ b      .L1374
/* 136C */ sh     $t9, 0x0($a2)
/* 1370 */ sh     $a3, 0x0($a2)
.L1374:
/* 1374 */ lw     $ra, 0x1C($sp)
/* 1378 */ addiu  $sp, $sp, 0x20
/* 137C */ jr     $ra
/* 1380 */ nop

# Moves at a speed towards a point and stops on it.
glabel CCsandwormBoss_moveTo
/* 1384 */ lui    $gp, 0x0
/* 1388 */ ori    $gp, $gp, 0x0
/* 138C */ nop
/* 1390 */ addiu  $sp, $sp, -0x40
/* 1394 */ sw     $s1, 0x1C($sp)
/* 1398 */ sw     $s0, 0x18($sp)
/* 139C */ or     $s0, $a0, $zero
/* 13A0 */ or     $s1, $a1, $zero
/* 13A4 */ sw     $ra, 0x24($sp)
/* 13A8 */ sw     $gp, 0x20($sp)
/* 13AC */ sw     $a2, 0x48($sp)
/* 13B0 */ lw     $t9, GOT_vec3fDistanceSquaredXZ($gp)
/* 13B4 */ addiu  $a0, $s0, 0xC
/* 13B8 */ sw     $a0, 0x28($sp)
/* 13BC */ jalr   $t9
/* 13C0 */ or     $a1, $s1, $zero
/* 13C4 */ swc1   $f0, 0x30($sp)
/* 13C8 */ lwc1   $f6, 0xC($s0)
/* 13CC */ lwc1   $f4, 0x0($s1)
/* 13D0 */ lw     $gp, 0x20($sp)
/* 13D4 */ sub.s  $f8, $f4, $f6
/* 13D8 */ lw     $t9, GOT_sqrtf($gp)
/* 13DC */ swc1   $f8, 0x38($sp)
/* 13E0 */ lwc1   $f16, 0x14($s0)
/* 13E4 */ lwc1   $f10, 0x8($s1)
/* 13E8 */ lwc1   $f8, 0x38($sp)
/* 13EC */ sub.s  $f18, $f10, $f16
/* 13F0 */ swc1   $f18, 0x3C($sp)
/* 13F4 */ lwc1   $f4, 0x3C($sp)
/* 13F8 */ mul.s  $f6, $f4, $f4
/* 13FC */ nop
/* 1400 */ mul.s  $f10, $f8, $f8
/* 1404 */ jalr   $t9
/* 1408 */ add.s  $f12, $f6, $f10
/* 140C */ lwc1   $f16, 0x38($sp)
/* 1410 */ lwc1   $f2, 0x48($sp)
/* 1414 */ lw     $gp, 0x20($sp)
/* 1418 */ div.s  $f18, $f16, $f0
/* 141C */ lwc1   $f10, 0xC($s0)
/* 1420 */ lw     $v0, GOT_D_8008C958($gp)
/* 1424 */ or     $a1, $s1, $zero
/* 1428 */ lwc1   $f8, 0x0($v0)
/* 142C */ mul.s  $f4, $f18, $f2
/* 1430 */ nop
/* 1434 */ mul.s  $f6, $f4, $f8
/* 1438 */ add.s  $f16, $f10, $f6
/* 143C */ swc1   $f16, 0xC($s0)
/* 1440 */ lwc1   $f18, 0x3C($sp)
/* 1444 */ lwc1   $f10, 0x0($v0)
/* 1448 */ lwc1   $f16, 0x14($s0)
/* 144C */ div.s  $f4, $f18, $f0
/* 1450 */ mul.s  $f8, $f4, $f2
/* 1454 */ nop
/* 1458 */ mul.s  $f6, $f8, $f10
/* 145C */ add.s  $f18, $f16, $f6
/* 1460 */ swc1   $f18, 0x14($s0)
/* 1464 */ lw     $t9, GOT_vec3fDistanceSquaredXZ($gp)
/* 1468 */ lw     $a0, 0x28($sp)
/* 146C */ jalr   $t9
/* 1470 */ nop
/* 1474 */ lwc1   $f4, 0x30($sp)
/* 1478 */ lw     $gp, 0x20($sp)
/* 147C */ c.lt.s $f4, $f0
/* 1480 */ nop
/* 1484 */ bc1fl  .L14A0
/* 1488 */ lw     $ra, 0x24($sp)
/* 148C */ lwc1   $f8, 0x0($s1)
/* 1490 */ swc1   $f8, 0xC($s0)
/* 1494 */ lwc1   $f10, 0x8($s1)
/* 1498 */ swc1   $f10, 0x14($s0)
/* 149C */ lw     $ra, 0x24($sp)
.L14A0:
/* 14A0 */ lw     $s0, 0x18($sp)
/* 14A4 */ lw     $s1, 0x1C($sp)
/* 14A8 */ jr     $ra
/* 14AC */ addiu  $sp, $sp, 0x40

# Hit by an explosion (type 15): sequence 0 and the death state 14.
glabel CCsandwormBoss_checkExplosion
/* 14B0 */ lui    $gp, 0x0
/* 14B4 */ ori    $gp, $gp, 0x0
/* 14B8 */ nop
/* 14BC */ addiu  $sp, $sp, -0x20
/* 14C0 */ sw     $ra, 0x1C($sp)
/* 14C4 */ sw     $gp, 0x18($sp)
/* 14C8 */ sw     $a0, 0x20($sp)
/* 14CC */ sw     $a1, 0x24($sp)
/* 14D0 */ lw     $t9, GOT_objGetHit($gp)
/* 14D4 */ lw     $a0, 0x20($sp)
/* 14D8 */ or     $a1, $zero, $zero
/* 14DC */ or     $a2, $zero, $zero
/* 14E0 */ jalr   $t9
/* 14E4 */ or     $a3, $zero, $zero
/* 14E8 */ addiu  $at, $zero, 0xF
/* 14EC */ bne    $v0, $at, .L1530
/* 14F0 */ lw     $gp, 0x18($sp)
/* 14F4 */ lw     $t6, 0x24($sp)
/* 14F8 */ lw     $t7, GOT_gDLL_animseq($gp)
/* 14FC */ or     $a0, $zero, $zero
/* 1500 */ sb     $zero, 0x3($t6)
/* 1504 */ lw     $t7, 0x0($t7)
/* 1508 */ lw     $a1, 0x20($sp)
/* 150C */ addiu  $a2, $zero, -0x1
/* 1510 */ lw     $t8, 0x0($t7)
/* 1514 */ lw     $t9, 0x48($t8)  # gDLL_animseq[17]
/* 1518 */ jalr   $t9
/* 151C */ nop
/* 1520 */ lw     $t1, 0x24($sp)
/* 1524 */ lw     $gp, 0x18($sp)
/* 1528 */ addiu  $t0, $zero, 0xE
/* 152C */ sb     $t0, 0x0($t1)
.L1530:
/* 1530 */ lw     $ra, 0x1C($sp)
/* 1534 */ addiu  $sp, $sp, 0x20
/* 1538 */ jr     $ra
/* 153C */ nop

# Two particles 0x3DE around it while flag 2 is 0.
glabel CCsandwormBoss_throwSand
/* 1540 */ lui    $gp, 0x0
/* 1544 */ ori    $gp, $gp, 0x0
/* 1548 */ nop
/* 154C */ addiu  $sp, $sp, -0x40
/* 1550 */ sw     $ra, 0x24($sp)
/* 1554 */ sw     $gp, 0x20($sp)
/* 1558 */ sw     $a0, 0x40($sp)
/* 155C */ lbu    $t6, 0x2($a1)
/* 1560 */ lui    $at, 0x4170
/* 1564 */ addiu  $a0, $zero, -0x28
/* 1568 */ bnel   $t6, $zero, .L1628
/* 156C */ lw     $ra, 0x24($sp)
/* 1570 */ lw     $t9, GOT_mathRnd($gp)
/* 1574 */ mtc1   $at, $f4
/* 1578 */ addiu  $a1, $zero, 0x28
/* 157C */ jalr   $t9
/* 1580 */ swc1   $f4, 0x38($sp)
/* 1584 */ mtc1   $v0, $f6
/* 1588 */ lw     $gp, 0x20($sp)
/* 158C */ addiu  $a0, $zero, -0x28
/* 1590 */ cvt.s.w $f8, $f6
/* 1594 */ lw     $t9, GOT_mathRnd($gp)
/* 1598 */ addiu  $a1, $zero, 0x28
/* 159C */ jalr   $t9
/* 15A0 */ swc1   $f8, 0x34($sp)
/* 15A4 */ mtc1   $v0, $f10
/* 15A8 */ lw     $gp, 0x20($sp)
/* 15AC */ addiu  $t7, $zero, -0x1
/* 15B0 */ cvt.s.w $f16, $f10
/* 15B4 */ lw     $t8, GOT_gDLL_partfx($gp)
/* 15B8 */ sw     $t7, 0x10($sp)
/* 15BC */ sw     $zero, 0x14($sp)
/* 15C0 */ lw     $t8, 0x0($t8)
/* 15C4 */ lw     $a0, 0x40($sp)
/* 15C8 */ swc1   $f16, 0x3C($sp)
/* 15CC */ lw     $t9, 0x0($t8)
/* 15D0 */ addiu  $a1, $zero, 0x3DE
/* 15D4 */ addiu  $a2, $sp, 0x28
/* 15D8 */ lw     $t9, 0x8($t9)  # gDLL_partfx[1]
/* 15DC */ or     $a3, $zero, $zero
/* 15E0 */ jalr   $t9
/* 15E4 */ nop
/* 15E8 */ lw     $gp, 0x20($sp)
/* 15EC */ addiu  $t0, $zero, -0x1
/* 15F0 */ sw     $t0, 0x10($sp)
/* 15F4 */ lw     $t1, GOT_gDLL_partfx($gp)
/* 15F8 */ sw     $zero, 0x14($sp)
/* 15FC */ lw     $a0, 0x40($sp)
/* 1600 */ lw     $t1, 0x0($t1)
/* 1604 */ addiu  $a1, $zero, 0x3DE
/* 1608 */ addiu  $a2, $sp, 0x28
/* 160C */ lw     $t2, 0x0($t1)
/* 1610 */ or     $a3, $zero, $zero
/* 1614 */ lw     $t9, 0x8($t2)  # gDLL_partfx[1]
/* 1618 */ jalr   $t9
/* 161C */ nop
/* 1620 */ lw     $gp, 0x20($sp)
/* 1624 */ lw     $ra, 0x24($sp)
.L1628:
/* 1628 */ addiu  $sp, $sp, 0x40
/* 162C */ jr     $ra
/* 1630 */ nop

# export 2
glabel CCsandwormBoss_update
/* 1634 */ sw     $a0, 0x0($sp)
/* 1638 */ jr     $ra
/* 163C */ nop

# export 3
glabel CCsandwormBoss_print
/* 1640 */ lui    $gp, 0x0
/* 1644 */ ori    $gp, $gp, 0x0
/* 1648 */ nop
/* 164C */ addiu  $sp, $sp, -0x58
/* 1650 */ sw     $s1, 0x24($sp)
/* 1654 */ or     $s1, $a0, $zero
/* 1658 */ sw     $ra, 0x2C($sp)
/* 165C */ sw     $gp, 0x28($sp)
/* 1660 */ sw     $s0, 0x20($sp)
/* 1664 */ sw     $a1, 0x5C($sp)
/* 1668 */ sw     $a2, 0x60($sp)
/* 166C */ sw     $a3, 0x64($sp)
/* 1670 */ lw     $t7, GOT_data($gp)
/* 1674 */ lw     $s0, 0xB8($s1)
/* 1678 */ addiu  $t6, $sp, 0x50
/* 167C */ addiu  $t7, $t7, %lo(data_1C)
/* 1680 */ lwr    $at, 0x2($t7)
/* 1684 */ swr    $at, 0x2($t6)
/* 1688 */ lb     $t1, 0x6F($sp)
/* 168C */ beql   $t1, $zero, .L1A10
/* 1690 */ lw     $ra, 0x2C($sp)
/* 1694 */ lbu    $t2, 0x0($s0)
/* 1698 */ addiu  $at, $zero, 0xD
/* 169C */ bne    $t2, $at, .L17E0
/* 16A0 */ lui    $at, 0x43BF
/* 16A4 */ mtc1   $at, $f2
/* 16A8 */ lw     $at, GOT_D_8008C958($gp)
/* 16AC */ lwc1   $f10, 0x1C($s0)
/* 16B0 */ lwc1   $f4, 0x0($at)
/* 16B4 */ lui    $at, 0x40A0
/* 16B8 */ mtc1   $at, $f6
/* 16BC */ nop
/* 16C0 */ mul.s  $f8, $f4, $f6
/* 16C4 */ add.s  $f16, $f10, $f8
/* 16C8 */ swc1   $f16, 0x1C($s0)
/* 16CC */ lwc1   $f0, 0x1C($s0)
/* 16D0 */ c.lt.s $f2, $f0
/* 16D4 */ nop
/* 16D8 */ bc1f   .L16EC
/* 16DC */ nop
/* 16E0 */ sub.s  $f18, $f0, $f2
/* 16E4 */ swc1   $f18, 0x1C($s0)
/* 16E8 */ lwc1   $f0, 0x1C($s0)
.L16EC:
/* 16EC */ lw     $at, GOT_ro($gp)
/* 16F0 */ lwc1   $f4, %lo(ro_210)($at)
/* 16F4 */ lui    $at, 0x43BF
/* 16F8 */ c.le.s $f4, $f0
/* 16FC */ nop
/* 1700 */ bc1fl  .L17B8
/* 1704 */ trunc.w.s $f16, $f0
/* 1708 */ mtc1   $at, $f6
/* 170C */ addiu  $a3, $zero, 0x1
/* 1710 */ lui    $at, 0x4F00
/* 1714 */ sub.s  $f10, $f6, $f0
/* 1718 */ cfc1   $t3, $31
/* 171C */ ctc1   $a3, $31
/* 1720 */ nop
/* 1724 */ cvt.w.s $f8, $f10
/* 1728 */ cfc1   $a3, $31
/* 172C */ nop
/* 1730 */ andi   $a3, $a3, 0x78
/* 1734 */ beql   $a3, $zero, .L179C
/* 1738 */ mfc1   $a3, $f8
/* 173C */ mtc1   $at, $f8
/* 1740 */ addiu  $a3, $zero, 0x1
/* 1744 */ sub.s  $f8, $f10, $f8
/* 1748 */ ctc1   $a3, $31
/* 174C */ nop
/* 1750 */ cvt.w.s $f8, $f8
/* 1754 */ cfc1   $a3, $31
/* 1758 */ nop
/* 175C */ andi   $a3, $a3, 0x78
/* 1760 */ bnel   $a3, $zero, .L1788
/* 1764 */ addiu  $a3, $zero, -0x1
/* 1768 */ mfc1   $a3, $f8
/* 176C */ lui    $at, 0x8000
/* 1770 */ ctc1   $t3, $31
/* 1774 */ or     $a3, $a3, $at
/* 1778 */ andi   $t4, $a3, 0xFF
/* 177C */ b      .L17C8
/* 1780 */ or     $a3, $t4, $zero
.L1784:
/* 1784 */ addiu  $a3, $zero, -0x1
.L1788:
/* 1788 */ andi   $t4, $a3, 0xFF
/* 178C */ ctc1   $t3, $31
/* 1790 */ b      .L17C8
/* 1794 */ or     $a3, $t4, $zero
/* 1798 */ mfc1   $a3, $f8
.L179C:
/* 179C */ nop
/* 17A0 */ bltz   $a3, .L1784
/* 17A4 */ andi   $t4, $a3, 0xFF
/* 17A8 */ ctc1   $t3, $31
/* 17AC */ b      .L17C8
/* 17B0 */ or     $a3, $t4, $zero
/* 17B4 */ trunc.w.s $f16, $f0
.L17B8:
/* 17B8 */ mfc1   $a3, $f16
/* 17BC */ nop
/* 17C0 */ andi   $t9, $a3, 0xFF
/* 17C4 */ or     $a3, $t9, $zero
.L17C8:
/* 17C8 */ lw     $t9, GOT_objSetNextColour($gp)
/* 17CC */ addiu  $a0, $zero, 0xC8
/* 17D0 */ or     $a1, $zero, $zero
/* 17D4 */ jalr   $t9
/* 17D8 */ or     $a2, $zero, $zero
/* 17DC */ lw     $gp, 0x28($sp)
.L17E0:
/* 17E0 */ lw     $t9, GOT_objDrawModel($gp)
/* 17E4 */ lui    $at, 0x3F80
/* 17E8 */ mtc1   $at, $f18
/* 17EC */ lw     $t8, 0x68($sp)
/* 17F0 */ or     $a0, $s1, $zero
/* 17F4 */ lw     $a1, 0x5C($sp)
/* 17F8 */ lw     $a2, 0x60($sp)
/* 17FC */ lw     $a3, 0x64($sp)
/* 1800 */ sw     $t8, 0x10($sp)
/* 1804 */ jalr   $t9
/* 1808 */ swc1   $f18, 0x14($sp)
/* 180C */ lbu    $t6, 0x2($s0)
/* 1810 */ lw     $gp, 0x28($sp)
/* 1814 */ bnel   $t6, $zero, .L1A10
/* 1818 */ lw     $ra, 0x2C($sp)
/* 181C */ lbu    $t7, 0x0($s0)
/* 1820 */ addiu  $at, $zero, 0xB
/* 1824 */ or     $a0, $s1, $zero
/* 1828 */ bne    $t7, $at, .L185C
/* 182C */ or     $a1, $zero, $zero
/* 1830 */ lw     $t9, GOT_objGetAttachPoint($gp)
/* 1834 */ addiu  $t0, $sp, 0x4C
/* 1838 */ sw     $t0, 0x10($sp)
/* 183C */ or     $a0, $s1, $zero
/* 1840 */ addiu  $a1, $zero, 0x2
/* 1844 */ addiu  $a2, $sp, 0x44
/* 1848 */ addiu  $a3, $sp, 0x48
/* 184C */ jalr   $t9
/* 1850 */ sw     $zero, 0x14($sp)
/* 1854 */ b      .L187C
/* 1858 */ lw     $gp, 0x28($sp)
.L185C:
/* 185C */ lw     $t9, GOT_objGetAttachPoint($gp)
/* 1860 */ addiu  $t1, $sp, 0x4C
/* 1864 */ sw     $t1, 0x10($sp)
/* 1868 */ addiu  $a2, $sp, 0x44
/* 186C */ addiu  $a3, $sp, 0x48
/* 1870 */ jalr   $t9
/* 1874 */ sw     $zero, 0x14($sp)
/* 1878 */ lw     $gp, 0x28($sp)
.L187C:
/* 187C */ sh     $zero, 0x38($sp)
/* 1880 */ sh     $zero, 0x3A($sp)
/* 1884 */ sh     $zero, 0x3C($sp)
/* 1888 */ sh     $zero, 0x3E($sp)
/* 188C */ lui    $at, 0x4170
/* 1890 */ mtc1   $at, $f6
/* 1894 */ lwc1   $f4, 0x10($s1)
/* 1898 */ lw     $t9, GOT_sinCosF_A($gp)
/* 189C */ add.s  $f10, $f4, $f6
/* 18A0 */ swc1   $f10, 0x48($sp)
/* 18A4 */ jalr   $t9
/* 18A8 */ lh     $a0, 0x0($s1)
/* 18AC */ lui    $at, 0x4120
/* 18B0 */ mtc1   $at, $f16
/* 18B4 */ lwc1   $f8, 0x44($sp)
/* 18B8 */ lw     $gp, 0x28($sp)
/* 18BC */ mul.s  $f18, $f0, $f16
/* 18C0 */ lw     $t9, GOT_sinCosF_B($gp)
/* 18C4 */ sub.s  $f4, $f8, $f18
/* 18C8 */ swc1   $f4, 0x44($sp)
/* 18CC */ jalr   $t9
/* 18D0 */ lh     $a0, 0x0($s1)
/* 18D4 */ lui    $at, 0x4120
/* 18D8 */ mtc1   $at, $f10
/* 18DC */ lw     $gp, 0x28($sp)
/* 18E0 */ lwc1   $f6, 0x4C($sp)
/* 18E4 */ mul.s  $f16, $f0, $f10
/* 18E8 */ lw     $at, GOT_ro($gp)
/* 18EC */ lw     $t4, GOT_gDLL_partfx($gp)
/* 18F0 */ addiu  $t2, $zero, -0x1
/* 18F4 */ lwc1   $f18, %lo(ro_214)($at)
/* 18F8 */ lw     $t4, 0x0($t4)
/* 18FC */ addiu  $t3, $sp, 0x50
/* 1900 */ sub.s  $f8, $f6, $f16
/* 1904 */ sw     $t3, 0x14($sp)
/* 1908 */ sw     $t2, 0x10($sp)
/* 190C */ swc1   $f18, 0x40($sp)
/* 1910 */ swc1   $f8, 0x4C($sp)
/* 1914 */ lw     $t5, 0x0($t4)
/* 1918 */ lui    $a3, 0x20
/* 191C */ ori    $a3, $a3, 0x1
/* 1920 */ lw     $t9, 0x8($t5)  # gDLL_partfx[1]
/* 1924 */ or     $a0, $s1, $zero
/* 1928 */ addiu  $a1, $zero, 0x56
/* 192C */ jalr   $t9
/* 1930 */ addiu  $a2, $sp, 0x38
/* 1934 */ lw     $gp, 0x28($sp)
/* 1938 */ addiu  $t8, $zero, -0x1
/* 193C */ addiu  $t6, $sp, 0x50
/* 1940 */ lw     $t7, GOT_gDLL_partfx($gp)
/* 1944 */ sw     $t6, 0x14($sp)
/* 1948 */ sw     $t8, 0x10($sp)
/* 194C */ lw     $t7, 0x0($t7)
/* 1950 */ lui    $a3, 0x20
/* 1954 */ ori    $a3, $a3, 0x1
/* 1958 */ lw     $t0, 0x0($t7)
/* 195C */ or     $a0, $s1, $zero
/* 1960 */ addiu  $a1, $zero, 0x56
/* 1964 */ lw     $t9, 0x8($t0)  # gDLL_partfx[1]
/* 1968 */ addiu  $a2, $sp, 0x38
/* 196C */ jalr   $t9
/* 1970 */ nop
/* 1974 */ lw     $gp, 0x28($sp)
/* 1978 */ addiu  $t1, $zero, -0x1
/* 197C */ addiu  $t2, $sp, 0x50
/* 1980 */ lw     $t3, GOT_gDLL_partfx($gp)
/* 1984 */ sw     $t2, 0x14($sp)
/* 1988 */ sw     $t1, 0x10($sp)
/* 198C */ lw     $t3, 0x0($t3)
/* 1990 */ lui    $a3, 0x20
/* 1994 */ ori    $a3, $a3, 0x1
/* 1998 */ lw     $t4, 0x0($t3)
/* 199C */ or     $a0, $s1, $zero
/* 19A0 */ addiu  $a1, $zero, 0x57
/* 19A4 */ lw     $t9, 0x8($t4)  # gDLL_partfx[1]
/* 19A8 */ addiu  $a2, $sp, 0x38
/* 19AC */ jalr   $t9
/* 19B0 */ nop
/* 19B4 */ lbu    $t5, 0x1($s0)
/* 19B8 */ lw     $gp, 0x28($sp)
/* 19BC */ beql   $t5, $zero, .L1A10
/* 19C0 */ lw     $ra, 0x2C($sp)
/* 19C4 */ lw     $t7, GOT_gDLL_partfx($gp)
/* 19C8 */ addiu  $t8, $zero, -0x1
/* 19CC */ addiu  $t6, $sp, 0x50
/* 19D0 */ lw     $t7, 0x0($t7)
/* 19D4 */ sw     $t6, 0x14($sp)
/* 19D8 */ sw     $t8, 0x10($sp)
/* 19DC */ lw     $t0, 0x0($t7)
/* 19E0 */ lui    $a3, 0x20
/* 19E4 */ ori    $a3, $a3, 0x1
/* 19E8 */ lw     $t9, 0x8($t0)  # gDLL_partfx[1]
/* 19EC */ or     $a0, $s1, $zero
/* 19F0 */ addiu  $a1, $zero, 0x58
/* 19F4 */ jalr   $t9
/* 19F8 */ addiu  $a2, $sp, 0x38
/* 19FC */ lbu    $t1, 0x1($s0)
/* 1A00 */ lw     $gp, 0x28($sp)
/* 1A04 */ addiu  $t2, $t1, -0x1
/* 1A08 */ sb     $t2, 0x1($s0)
/* 1A0C */ lw     $ra, 0x2C($sp)
.L1A10:
/* 1A10 */ lw     $s0, 0x20($sp)
/* 1A14 */ lw     $s1, 0x24($sp)
/* 1A18 */ jr     $ra
/* 1A1C */ addiu  $sp, $sp, 0x58

# export 4
glabel CCsandwormBoss_free
/* 1A20 */ lui    $gp, 0x0
/* 1A24 */ ori    $gp, $gp, 0x0
/* 1A28 */ nop
/* 1A2C */ addiu  $sp, $sp, -0x20
/* 1A30 */ sw     $ra, 0x1C($sp)
/* 1A34 */ sw     $gp, 0x18($sp)
/* 1A38 */ sw     $a0, 0x20($sp)
/* 1A3C */ sw     $a1, 0x24($sp)
/* 1A40 */ lw     $t7, GOT_gDLL_gameplay($gp)
/* 1A44 */ lw     $t6, 0x20($sp)
/* 1A48 */ addiu  $a1, $zero, 0xB
/* 1A4C */ lw     $t7, 0x0($t7)
/* 1A50 */ or     $a2, $zero, $zero
/* 1A54 */ lb     $a0, 0xAC($t6)
/* 1A58 */ lw     $t8, 0x0($t7)
/* 1A5C */ lw     $t9, 0x50($t8)  # gDLL_gameplay[19]
/* 1A60 */ jalr   $t9
/* 1A64 */ nop
/* 1A68 */ lw     $gp, 0x18($sp)
/* 1A6C */ lw     $t0, 0x20($sp)
/* 1A70 */ addiu  $a1, $zero, 0xC
/* 1A74 */ lw     $t1, GOT_gDLL_gameplay($gp)
/* 1A78 */ or     $a2, $zero, $zero
/* 1A7C */ lb     $a0, 0xAC($t0)
/* 1A80 */ lw     $t1, 0x0($t1)
/* 1A84 */ lw     $t2, 0x0($t1)
/* 1A88 */ lw     $t9, 0x50($t2)  # gDLL_gameplay[19]
/* 1A8C */ jalr   $t9
/* 1A90 */ nop
/* 1A94 */ lw     $gp, 0x18($sp)
/* 1A98 */ lw     $a0, 0x20($sp)
/* 1A9C */ addiu  $a1, $zero, 0x4
/* 1AA0 */ lw     $t9, GOT_objRemoveFromGroup($gp)
/* 1AA4 */ jalr   $t9
/* 1AA8 */ nop
/* 1AAC */ lw     $gp, 0x18($sp)
/* 1AB0 */ lw     $ra, 0x1C($sp)
/* 1AB4 */ addiu  $sp, $sp, 0x20
/* 1AB8 */ jr     $ra
/* 1ABC */ nop

# export 5
glabel CCsandwormBoss_getModelFlags
/* 1AC0 */ sw     $a0, 0x0($sp)
/* 1AC4 */ or     $v0, $zero, $zero
/* 1AC8 */ jr     $ra
/* 1ACC */ nop

# export 6
glabel CCsandwormBoss_getStateSize
/* 1AD0 */ sw     $a0, 0x0($sp)
/* 1AD4 */ sw     $a1, 0x4($sp)
/* 1AD8 */ addiu  $v0, $zero, 0x20
/* 1ADC */ jr     $ra
/* 1AE0 */ nop

# Events 1 to 3: sand on, value 3, turn to the player.
glabel CCsandwormBoss_seqCallback
/* 1AE4 */ lui    $gp, 0x0
/* 1AE8 */ ori    $gp, $gp, 0x0
/* 1AEC */ nop
/* 1AF0 */ addiu  $sp, $sp, -0x28
/* 1AF4 */ sw     $ra, 0x1C($sp)
/* 1AF8 */ sw     $gp, 0x18($sp)
/* 1AFC */ sw     $a0, 0x28($sp)
/* 1B00 */ sw     $a1, 0x2C($sp)
/* 1B04 */ sw     $a3, 0x34($sp)
/* 1B08 */ lw     $t6, 0x28($sp)
/* 1B0C */ lbu    $v1, 0x98($a2)
/* 1B10 */ or     $a0, $a2, $zero
/* 1B14 */ lw     $a1, 0xB8($t6)
/* 1B18 */ addiu  $t3, $zero, 0x3
/* 1B1C */ blez   $v1, .L1B90
/* 1B20 */ or     $a3, $a1, $zero
/* 1B24 */ addiu  $t2, $zero, 0x1
/* 1B28 */ addiu  $t1, $zero, 0x3
/* 1B2C */ addiu  $t0, $zero, 0x2
/* 1B30 */ addiu  $a1, $zero, 0x1
/* 1B34 */ lbu    $v0, 0x8E($a0)
.L1B38:
/* 1B38 */ addiu  $a0, $a0, 0x1
/* 1B3C */ beql   $v0, $a1, .L1B60
/* 1B40 */ sb     $zero, 0x2($a3)
/* 1B44 */ beql   $v0, $t0, .L1B64
/* 1B48 */ sb     $t3, 0x1($a3)
/* 1B4C */ beql   $v0, $t1, .L1B74
/* 1B50 */ sb     $t2, 0x3($a3)
/* 1B54 */ b      .L1B7C
/* 1B58 */ addu   $v0, $v1, $a2
/* 1B5C */ sb     $zero, 0x2($a3)
.L1B60:
/* 1B60 */ sb     $t3, 0x1($a3)
.L1B64:
/* 1B64 */ lbu    $v1, 0x98($a2)
/* 1B68 */ b      .L1B7C
/* 1B6C */ addu   $v0, $v1, $a2
/* 1B70 */ sb     $t2, 0x3($a3)
.L1B74:
/* 1B74 */ lbu    $v1, 0x98($a2)
/* 1B78 */ addu   $v0, $v1, $a2
.L1B7C:
/* 1B7C */ sltu   $at, $a0, $v0
/* 1B80 */ bnel   $at, $zero, .L1B38
/* 1B84 */ lbu    $v0, 0x8E($a0)
/* 1B88 */ lw     $t7, 0x28($sp)
/* 1B8C */ lw     $a1, 0xB8($t7)
.L1B90:
/* 1B90 */ lw     $t9, GOT_text($gp)
/* 1B94 */ lw     $a0, 0x28($sp)
/* 1B98 */ sw     $a3, 0x24($sp)
/* 1B9C */ addiu  $t9, $t9, %lo(CCsandwormBoss_throwSand)
/* 1BA0 */ jalr   $t9
/* 1BA4 */ nop
/* 1BA8 */ lw     $a3, 0x24($sp)
/* 1BAC */ lw     $gp, 0x18($sp)
/* 1BB0 */ lbu    $t8, 0x3($a3)
/* 1BB4 */ beql   $t8, $zero, .L1BDC
/* 1BB8 */ or     $v0, $zero, $zero
/* 1BBC */ lw     $t9, GOT_text($gp)
/* 1BC0 */ lw     $a0, 0x28($sp)
/* 1BC4 */ lw     $a1, 0x4($a3)
/* 1BC8 */ addiu  $t9, $t9, %lo(CCsandwormBoss_turnTo)
/* 1BCC */ jalr   $t9
/* 1BD0 */ nop
/* 1BD4 */ lw     $gp, 0x18($sp)
/* 1BD8 */ or     $v0, $zero, $zero
.L1BDC:
/* 1BDC */ lw     $ra, 0x1C($sp)
/* 1BE0 */ addiu  $sp, $sp, 0x28
/* 1BE4 */ jr     $ra
/* 1BE8 */ nop
/* 1BEC */ nop

dll_rodata
ro_0:
    .asciz "need to prempt fire crystal into correct position\n"
    .balign 4
ro_34:
    .asciz "worm %d, barrel %d\n"
    .balign 4
ro_48:
    .asciz "kyte dist %d interest range 50.0F\n"
    .balign 4
    .asciz "setting flight group to %d\n"
    .balign 4
    .asciz "setting flight group to %d\n"
    .balign 4
    .asciz "eat player sequence\n"
    .balign 4
    .asciz "attack player from under ground\n"
    .balign 4
    .asciz "eat barrel\n"
    .balign 4
    .asciz "get up without attack\n"
    .balign 4
    .asciz "barrel %x put to %f %f %f\n"
    .balign 4
    .asciz "worm at %f %f %f\n"
    .balign 4
    .asciz "boss dead\n"
    .balign 4
    .asciz "turning on parts\n"
    .balign 4
    .asciz "Parts all over\n"
    .balign 4
    .asciz "yaw to player\n"
    .balign 4
ro_174:
    .word 0x3BA3D70A  # 0.005f
ro_178:
    .word 0x7F7FFFFF  # 3.40282e+38f
jtbl_17C:
    .gpword .L6C0
    .gpword .L7E4
    .gpword .L83C
    .gpword .L894
    .gpword .L8EC
    .gpword .L978
    .gpword .LBA4
    .gpword .LBCC
    .gpword .LE68
    .gpword .LEC0
    .gpword .LF8C
    .gpword .L101C
ro_1AC:
    .word 0x46FD2000  # 32400f
ro_1B0:
    .word 0x3F733333  # 0.95f
ro_1B4:
    .word 0x3F733333  # 0.95f
ro_1B8:
    .word 0x3F733333  # 0.95f
ro_1BC:
    .word 0x3F733333  # 0.95f
ro_1C0:
    .word 0x3BA3D70A  # 0.005f
ro_1C4:
    .word 0x46FD2000  # 32400f
ro_1C8:
    .word 0x46FD2000  # 32400f
ro_1CC:
    .word 0x47AFC800  # 90000f
ro_1D0:
    .word 0x461C4000  # 10000f
ro_1D4:
    .word 0x3C23D70A  # 0.01f
ro_1D8:
    .word 0x3F733333  # 0.95f
ro_1DC:
    .word 0x451C4000  # 2500f
ro_1E0:
    .word 0x46FD2000  # 32400f
ro_1E4:
    .word 0x3BA3D70A  # 0.005f
ro_1E8:
    .word 0x3C23D70A  # 0.01f
ro_1EC:
    .word 0x461C4000  # 10000f
ro_1F0:
    .word 0x3F733333  # 0.95f
ro_1F4:
    .word 0x453B8000  # 3000f
ro_1F8:
    .word 0x46FD2000  # 32400f
ro_1FC:
    .word 0x3BA3D70A  # 0.005f
ro_200:
    .word 0x45FD2000  # 8100f
ro_204:
    .word 0x3CA3D70A  # 0.02f
ro_208:
    .word 0x3C1374BC  # 0.009f
ro_20C:
    .word 0x3BA3D70A  # 0.005f
ro_210:
    .word 0x433F8000  # 191.5f
ro_214:
    .word 0x3FD9999A  # 1.7f
    .word 0x00000000
    .word 0x00000000

dll_data
data_0:
    .word 0x00000003
    .word 0x00000006
    .word 0x00000007
data_C:
    .word 0x0000005A
    .word 0x0000005B
    .word 0x0000032B
    .word 0x00000335
data_1C:
    .word 0xFFC09600
