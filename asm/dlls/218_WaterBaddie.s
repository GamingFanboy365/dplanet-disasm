# DLL 218 (id 0x8009): WaterBaddie (objects: WaterBaddie)
# text 0x24A0, rodata 0x40, data 0xC0, bss 0x50
.include "dll.inc"

dll_header 9, 1, 1
dll_ctor   WaterBaddie_ctor
dll_dtor   WaterBaddie_dtor
dll_export WaterBaddie_setup  # 0
dll_export WaterBaddie_control  # 1
dll_export WaterBaddie_update  # 2
dll_export WaterBaddie_print  # 3
dll_export WaterBaddie_free  # 4
dll_export WaterBaddie_getModelFlags  # 5
dll_export WaterBaddie_getStateSize  # 6
dll_export WaterBaddie_getMoveState  # 7
dll_export WaterBaddie_emptyExport8  # 8
dll_header_end

dll_got
got_import gDLL_baddiecontrol, 0x10
got_import gDLL_objfsa, 0x14
got_import hitTrackGetHeights, 0x18
got_import gDLL_gameplay, 0x1C
got_import gDLL_amsfx, 0x20
got_import gDLL_animseq, 0x24
got_import objSetNextColour, 0x28
got_import objDrawModel, 0x2C
got_import gDLL_partpoints, 0x30
got_import objRemoveFromGroup, 0x34
got_import objDelete, 0x38
got_import bitTableGet, 0x3C
got_import objGetPlayer, 0x40
got_import sqrtf, 0x44
got_import objBlinkEyes, 0x48
got_import gDLL_partfx, 0x4C
got_import D_8008C958, 0x50
got_import sins, 0x54
got_import sinCosF_A, 0x58
got_import sinCosF_B, 0x5C
got_import mathRnd, 0x60
got_import objSendMessage, 0x64
got_import func_800267A4, 0x68
got_import bitTableSet, 0x6C
got_import curveMoveAdvance, 0x70
got_import gDLL_curves, 0x74
dll_gp_relocs
    .word WaterBaddie_initStates
    .word WaterBaddie_ctor
    .word WaterBaddie_setup
    .word WaterBaddie_control
    .word WaterBaddie_update
    .word WaterBaddie_print
    .word WaterBaddie_free
    .word WaterBaddie_seqCallback
    .word WaterBaddie_updateCommon
    .word WaterBaddie_updateFight
    .word WaterBaddie_updatePatrol
    .word WaterBaddie_floatOnWater
    .word WaterBaddie_waterEffects
    .word WaterBaddie_moveStateFaceEnemy
    .word WaterBaddie_moveStateSwim
    .word WaterBaddie_moveStatePushed
    .word WaterBaddie_stateHurt
    .word WaterBaddie_stateDie
    .word WaterBaddie_stateDead
    .word WaterBaddie_statePatrol
dll_data_relocs
dll_got_end

dll_text

# fills the tables of 3 move states and 5 logic states
glabel WaterBaddie_initStates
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
/* 003C */ addiu  $t6, $t6, %lo(WaterBaddie_moveStateFaceEnemy)
/* 0040 */ addiu  $t7, $t7, %lo(WaterBaddie_moveStateSwim)
/* 0044 */ addiu  $t8, $t8, %lo(WaterBaddie_moveStatePushed)
/* 0048 */ addiu  $t9, $t9, %lo(WaterBaddie_stateHurt)
/* 004C */ addiu  $t0, $t0, %lo(WaterBaddie_stateDie)
/* 0050 */ addiu  $t1, $t1, %lo(WaterBaddie_stateDead)
/* 0054 */ addiu  $t2, $t2, %lo(WaterBaddie_statePatrol)
/* 0058 */ addiu  $t3, $t3, %lo(WaterBaddie_stateToPatrol)
/* 005C */ sw     $t6, 0x0($v0)
/* 0060 */ sw     $t7, 0x4($v0)
/* 0064 */ sw     $t8, 0x8($v0)
/* 0068 */ sw     $t9, 0x0($v1)
/* 006C */ sw     $t0, 0x4($v1)
/* 0070 */ sw     $t1, 0x8($v1)
/* 0074 */ sw     $t2, 0xC($v1)
/* 0078 */ sw     $t3, 0x10($v1)
/* 007C */ jr     $ra
/* 0080 */ nop

glabel WaterBaddie_ctor
/* 0084 */ lui    $gp, 0x0
/* 0088 */ ori    $gp, $gp, 0x0
/* 008C */ nop
/* 0090 */ addiu  $sp, $sp, -0x20
/* 0094 */ sw     $ra, 0x1C($sp)
/* 0098 */ sw     $gp, 0x18($sp)
/* 009C */ sw     $a0, 0x20($sp)
/* 00A0 */ lw     $t9, GOT_text($gp)
/* 00A4 */ addiu  $t9, $t9, %lo(WaterBaddie_initStates)
/* 00A8 */ jalr   $t9
/* 00AC */ nop
/* 00B0 */ lw     $gp, 0x18($sp)
/* 00B4 */ lw     $ra, 0x1C($sp)
/* 00B8 */ addiu  $sp, $sp, 0x20
/* 00BC */ jr     $ra
/* 00C0 */ nop

glabel WaterBaddie_dtor
/* 00C4 */ sw     $a0, 0x0($sp)
/* 00C8 */ jr     $ra
/* 00CC */ nop

# export 0
glabel WaterBaddie_setup
/* 00D0 */ lui    $gp, 0x0
/* 00D4 */ ori    $gp, $gp, 0x0
/* 00D8 */ nop
/* 00DC */ addiu  $sp, $sp, -0x68
/* 00E0 */ sw     $s0, 0x24($sp)
/* 00E4 */ or     $s0, $a0, $zero
/* 00E8 */ sw     $ra, 0x2C($sp)
/* 00EC */ sw     $gp, 0x28($sp)
/* 00F0 */ lw     $t6, 0xB8($s0)
/* 00F4 */ addiu  $v0, $zero, 0x10
/* 00F8 */ beqz   $a2, .L104
/* 00FC */ sw     $t6, 0x64($sp)
/* 0100 */ addiu  $v0, $zero, 0x11
.L104:
/* 0104 */ lbu    $t7, 0x2B($a1)
/* 0108 */ addiu  $t3, $zero, 0x5
/* 010C */ addiu  $t4, $zero, 0x100
/* 0110 */ andi   $t8, $t7, 0x1
/* 0114 */ bnez   $t8, .L124
/* 0118 */ lui    $at, 0x41A0
/* 011C */ ori    $t9, $v0, 0x8
/* 0120 */ andi   $v0, $t9, 0xFF
.L124:
/* 0124 */ lw     $t5, GOT_gDLL_baddiecontrol($gp)
/* 0128 */ mtc1   $at, $f4
/* 012C */ sw     $t3, 0x10($sp)
/* 0130 */ lw     $t5, 0x0($t5)
/* 0134 */ sw     $t4, 0x14($sp)
/* 0138 */ sw     $v0, 0x18($sp)
/* 013C */ sw     $a1, 0x6C($sp)
/* 0140 */ swc1   $f4, 0x1C($sp)
/* 0144 */ lw     $t6, 0x0($t5)
/* 0148 */ or     $a0, $s0, $zero
/* 014C */ lw     $a2, 0x64($sp)
/* 0150 */ lw     $t9, 0x58($t6)  # gDLL_baddiecontrol[21]
/* 0154 */ addiu  $a3, $zero, 0x3
/* 0158 */ jalr   $t9
/* 015C */ nop
/* 0160 */ lw     $gp, 0x28($sp)
/* 0164 */ or     $a0, $s0, $zero
/* 0168 */ or     $a2, $zero, $zero
/* 016C */ lw     $t7, GOT_text($gp)
/* 0170 */ lw     $t8, GOT_gDLL_objfsa($gp)
/* 0174 */ addiu  $t7, $t7, %lo(WaterBaddie_seqCallback)
/* 0178 */ sw     $t7, 0xBC($s0)
/* 017C */ lw     $t8, 0x0($t8)
/* 0180 */ lw     $a1, 0x64($sp)
/* 0184 */ lw     $t2, 0x0($t8)
/* 0188 */ lw     $t9, 0x14($t2)  # gDLL_objfsa[4]
/* 018C */ jalr   $t9
/* 0190 */ nop
/* 0194 */ lw     $v0, 0x64($sp)
/* 0198 */ lw     $gp, 0x28($sp)
/* 019C */ addiu  $t3, $zero, 0x4
/* 01A0 */ sh     $t3, 0x268($v0)
/* 01A4 */ lh     $t4, 0x0($s0)
/* 01A8 */ lw     $t0, 0x3F4($v0)
/* 01AC */ lui    $at, 0x4F80
/* 01B0 */ sh     $t4, 0x1E($t0)
/* 01B4 */ lw     $t5, 0x6C($sp)
/* 01B8 */ lbu    $t6, 0x2F($t5)
/* 01BC */ mtc1   $t6, $f6
/* 01C0 */ bgez   $t6, .L1D4
/* 01C4 */ cvt.s.w $f8, $f6
/* 01C8 */ mtc1   $at, $f10
/* 01CC */ nop
/* 01D0 */ add.s  $f8, $f8, $f10
.L1D4:
/* 01D4 */ lui    $at, 0x42C8
/* 01D8 */ mtc1   $at, $f16
/* 01DC */ addiu  $t7, $sp, 0x50
/* 01E0 */ or     $a0, $s0, $zero
/* 01E4 */ div.s  $f18, $f8, $f16
/* 01E8 */ swc1   $f18, 0x14($t0)
/* 01EC */ lw     $t9, GOT_hitTrackGetHeights($gp)
/* 01F0 */ lw     $a3, 0x14($s0)
/* 01F4 */ lw     $a2, 0x10($s0)
/* 01F8 */ lw     $a1, 0xC($s0)
/* 01FC */ sw     $t0, 0x60($sp)
/* 0200 */ sw     $zero, 0x18($sp)
/* 0204 */ sw     $zero, 0x14($sp)
/* 0208 */ jalr   $t9
/* 020C */ sw     $t7, 0x10($sp)
/* 0210 */ lw     $t0, 0x60($sp)
/* 0214 */ mtc1   $zero, $f4
/* 0218 */ lw     $gp, 0x28($sp)
/* 021C */ or     $t1, $v0, $zero
/* 0220 */ beqz   $v0, .L398
/* 0224 */ swc1   $f4, 0xC($t0)
/* 0228 */ lw     $at, GOT_ro($gp)
/* 022C */ or     $a0, $zero, $zero
/* 0230 */ andi   $v1, $v0, 0x3
/* 0234 */ lwc1   $f6, %lo(ro_0)($at)
/* 0238 */ blez   $v0, .L398
/* 023C */ swc1   $f6, 0xC($t0)
/* 0240 */ beqz   $v1, .L29C
/* 0244 */ or     $a3, $v1, $zero
/* 0248 */ sll    $a1, $zero, 2
/* 024C */ addiu  $a2, $zero, 0xE
.L250:
/* 0250 */ lw     $t8, 0x50($sp)
/* 0254 */ lwc1   $f8, 0x10($s0)
/* 0258 */ addiu  $a0, $a0, 0x1
/* 025C */ addu   $t2, $t8, $a1
/* 0260 */ lw     $v1, 0x0($t2)
/* 0264 */ lwc1   $f10, 0x0($v1)
/* 0268 */ lb     $t9, 0x14($v1)
/* 026C */ sub.s  $f0, $f10, $f8
/* 0270 */ bne    $a2, $t9, .L290
/* 0274 */ mov.s  $f2, $f0
/* 0278 */ lwc1   $f16, 0xC($t0)
/* 027C */ c.lt.s $f16, $f0
/* 0280 */ nop
/* 0284 */ bc1f   .L290
/* 0288 */ nop
/* 028C */ swc1   $f2, 0xC($t0)
.L290:
/* 0290 */ bne    $a3, $a0, .L250
/* 0294 */ addiu  $a1, $a1, 0x4
/* 0298 */ beq    $a0, $v0, .L398
.L29C:
/* 029C */ addiu  $a2, $zero, 0xE
/* 02A0 */ sll    $a1, $a0, 2
/* 02A4 */ sll    $a3, $t1, 2
/* 02A8 */ lw     $t3, 0x50($sp)
.L2AC:
/* 02AC */ lwc1   $f12, 0x10($s0)
/* 02B0 */ addu   $a0, $t3, $a1
/* 02B4 */ lw     $v1, 0x0($a0)
/* 02B8 */ lwc1   $f18, 0x0($v1)
/* 02BC */ lb     $t4, 0x14($v1)
/* 02C0 */ sub.s  $f0, $f18, $f12
/* 02C4 */ bne    $a2, $t4, .L2F0
/* 02C8 */ mov.s  $f2, $f0
/* 02CC */ lwc1   $f4, 0xC($t0)
/* 02D0 */ c.lt.s $f4, $f0
/* 02D4 */ nop
/* 02D8 */ bc1fl  .L2F4
/* 02DC */ lw     $v0, 0x4($a0)
/* 02E0 */ swc1   $f2, 0xC($t0)
/* 02E4 */ lw     $t5, 0x50($sp)
/* 02E8 */ lwc1   $f12, 0x10($s0)
/* 02EC */ addu   $a0, $t5, $a1
.L2F0:
/* 02F0 */ lw     $v0, 0x4($a0)
.L2F4:
/* 02F4 */ lb     $t6, 0x14($v0)
/* 02F8 */ lwc1   $f6, 0x0($v0)
/* 02FC */ bne    $a2, $t6, .L328
/* 0300 */ sub.s  $f2, $f6, $f12
/* 0304 */ lwc1   $f10, 0xC($t0)
/* 0308 */ c.lt.s $f10, $f2
/* 030C */ nop
/* 0310 */ bc1fl  .L32C
/* 0314 */ lw     $v0, 0x8($a0)
/* 0318 */ swc1   $f2, 0xC($t0)
/* 031C */ lw     $t7, 0x50($sp)
/* 0320 */ lwc1   $f12, 0x10($s0)
/* 0324 */ addu   $a0, $t7, $a1
.L328:
/* 0328 */ lw     $v0, 0x8($a0)
.L32C:
/* 032C */ lb     $t8, 0x14($v0)
/* 0330 */ lwc1   $f8, 0x0($v0)
/* 0334 */ bne    $a2, $t8, .L360
/* 0338 */ sub.s  $f2, $f8, $f12
/* 033C */ lwc1   $f16, 0xC($t0)
/* 0340 */ c.lt.s $f16, $f2
/* 0344 */ nop
/* 0348 */ bc1fl  .L364
/* 034C */ lw     $v0, 0xC($a0)
/* 0350 */ swc1   $f2, 0xC($t0)
/* 0354 */ lw     $t2, 0x50($sp)
/* 0358 */ lwc1   $f12, 0x10($s0)
/* 035C */ addu   $a0, $t2, $a1
.L360:
/* 0360 */ lw     $v0, 0xC($a0)
.L364:
/* 0364 */ addiu  $a1, $a1, 0x10
/* 0368 */ lb     $t9, 0x14($v0)
/* 036C */ lwc1   $f18, 0x0($v0)
/* 0370 */ bne    $a2, $t9, .L390
/* 0374 */ sub.s  $f2, $f18, $f12
/* 0378 */ lwc1   $f4, 0xC($t0)
/* 037C */ c.lt.s $f4, $f2
/* 0380 */ nop
/* 0384 */ bc1f   .L390
/* 0388 */ nop
/* 038C */ swc1   $f2, 0xC($t0)
.L390:
/* 0390 */ bnel   $a1, $a3, .L2AC
/* 0394 */ lw     $t3, 0x50($sp)
.L398:
/* 0398 */ lwc1   $f6, 0xC($t0)
/* 039C */ lwc1   $f10, 0x10($s0)
/* 03A0 */ lw     $at, GOT_ro($gp)
/* 03A4 */ add.s  $f8, $f6, $f10
/* 03A8 */ swc1   $f8, 0xC($t0)
/* 03AC */ lwc1   $f16, %lo(ro_4)($at)
/* 03B0 */ swc1   $f16, 0x18($t0)
/* 03B4 */ lw     $ra, 0x2C($sp)
/* 03B8 */ lw     $s0, 0x24($sp)
/* 03BC */ jr     $ra
/* 03C0 */ addiu  $sp, $sp, 0x68

# export 1
glabel WaterBaddie_control
/* 03C4 */ lui    $gp, 0x0
/* 03C8 */ ori    $gp, $gp, 0x0
/* 03CC */ nop
/* 03D0 */ addiu  $sp, $sp, -0x40
/* 03D4 */ sw     $s1, 0x30($sp)
/* 03D8 */ or     $s1, $a0, $zero
/* 03DC */ sw     $ra, 0x3C($sp)
/* 03E0 */ sw     $gp, 0x38($sp)
/* 03E4 */ sw     $s2, 0x34($sp)
/* 03E8 */ sw     $s0, 0x2C($sp)
/* 03EC */ lw     $t6, 0xDC($s1)
/* 03F0 */ lw     $s0, 0xB8($s1)
/* 03F4 */ lw     $s2, 0x4C($s1)
/* 03F8 */ beql   $t6, $zero, .L4D8
/* 03FC */ lw     $t3, 0xE0($s1)
/* 0400 */ lw     $t7, GOT_gDLL_gameplay($gp)
/* 0404 */ lw     $a0, 0x14($s2)
/* 0408 */ lw     $t7, 0x0($t7)
/* 040C */ lw     $t8, 0x0($t7)
/* 0410 */ lw     $t9, 0x68($t8)  # gDLL_gameplay[25]
/* 0414 */ jalr   $t9
/* 0418 */ nop
/* 041C */ beqz   $v0, .L630
/* 0420 */ lw     $gp, 0x38($sp)
/* 0424 */ lw     $t3, GOT_gDLL_baddiecontrol($gp)
/* 0428 */ lui    $at, 0x41A0
/* 042C */ mtc1   $at, $f4
/* 0430 */ lw     $t3, 0x0($t3)
/* 0434 */ addiu  $t0, $zero, 0x5
/* 0438 */ addiu  $t1, $zero, 0x100
/* 043C */ addiu  $t2, $zero, 0x30
/* 0440 */ sw     $t2, 0x18($sp)
/* 0444 */ sw     $t1, 0x14($sp)
/* 0448 */ sw     $t0, 0x10($sp)
/* 044C */ swc1   $f4, 0x1C($sp)
/* 0450 */ lw     $t4, 0x0($t3)
/* 0454 */ or     $a0, $s1, $zero
/* 0458 */ or     $a1, $s2, $zero
/* 045C */ lw     $t9, 0x58($t4)  # gDLL_baddiecontrol[21]
/* 0460 */ or     $a2, $s0, $zero
/* 0464 */ addiu  $a3, $zero, 0x3
/* 0468 */ jalr   $t9
/* 046C */ nop
/* 0470 */ lw     $gp, 0x38($sp)
/* 0474 */ sw     $zero, 0x10($sp)
/* 0478 */ sw     $zero, 0x14($sp)
/* 047C */ lw     $t5, GOT_gDLL_amsfx($gp)
/* 0480 */ sw     $zero, 0x18($sp)
/* 0484 */ or     $a0, $s1, $zero
/* 0488 */ lw     $t5, 0x0($t5)
/* 048C */ addiu  $a1, $zero, 0xB20
/* 0490 */ addiu  $a2, $zero, 0x7F
/* 0494 */ lw     $t6, 0x0($t5)
/* 0498 */ or     $a3, $zero, $zero
/* 049C */ lw     $t9, 0xC($t6)  # gDLL_amsfx[2]
/* 04A0 */ jalr   $t9
/* 04A4 */ nop
/* 04A8 */ lw     $gp, 0x38($sp)
/* 04AC */ sb     $zero, 0x33A($s0)
/* 04B0 */ lbu    $t8, 0xAF($s1)
/* 04B4 */ addiu  $t7, $zero, 0xFF
/* 04B8 */ sb     $t7, 0x36($s1)
/* 04BC */ ori    $t0, $t8, 0x8
/* 04C0 */ sb     $t0, 0xAF($s1)
/* 04C4 */ lhu    $t1, 0x3B2($s0)
/* 04C8 */ ori    $t2, $t1, 0x100
/* 04CC */ b      .L630
/* 04D0 */ sh     $t2, 0x3B2($s0)
/* 04D4 */ lw     $t3, 0xE0($s1)
.L4D8:
/* 04D8 */ bnel   $t3, $zero, .L530
/* 04DC */ lhu    $t7, 0x3B2($s0)
/* 04E0 */ lwc1   $f6, 0x8($s2)
/* 04E4 */ lw     $t4, GOT_gDLL_animseq($gp)
/* 04E8 */ or     $a1, $s1, $zero
/* 04EC */ swc1   $f6, 0xC($s1)
/* 04F0 */ lwc1   $f8, 0xC($s2)
/* 04F4 */ addiu  $a2, $zero, -0x1
/* 04F8 */ swc1   $f8, 0x10($s1)
/* 04FC */ lwc1   $f10, 0x10($s2)
/* 0500 */ swc1   $f10, 0x14($s1)
/* 0504 */ lw     $t4, 0x0($t4)
/* 0508 */ lb     $a0, 0x2E($s2)
/* 050C */ lw     $t5, 0x0($t4)
/* 0510 */ lw     $t9, 0x48($t5)  # gDLL_animseq[17]
/* 0514 */ jalr   $t9
/* 0518 */ nop
/* 051C */ lw     $gp, 0x38($sp)
/* 0520 */ addiu  $t6, $zero, 0x1
/* 0524 */ b      .L630
/* 0528 */ sw     $t6, 0xE0($s1)
/* 052C */ lhu    $t7, 0x3B2($s0)
.L530:
/* 0530 */ addiu  $t0, $s0, 0x3B4
/* 0534 */ addiu  $t1, $zero, 0x4
/* 0538 */ andi   $t8, $t7, 0x2
/* 053C */ beqz   $t8, .L590
/* 0540 */ addiu  $t2, $zero, 0x1
/* 0544 */ lw     $t3, GOT_gDLL_baddiecontrol($gp)
/* 0548 */ lh     $a3, 0x39E($s0)
/* 054C */ sw     $t2, 0x20($sp)
/* 0550 */ lw     $t3, 0x0($t3)
/* 0554 */ sw     $zero, 0x1C($sp)
/* 0558 */ sw     $zero, 0x18($sp)
/* 055C */ sw     $t1, 0x14($sp)
/* 0560 */ sw     $t0, 0x10($sp)
/* 0564 */ lw     $t4, 0x0($t3)
/* 0568 */ or     $a0, $s1, $zero
/* 056C */ or     $a1, $s0, $zero
/* 0570 */ lw     $t9, 0x28($t4)  # gDLL_baddiecontrol[9]
/* 0574 */ addiu  $a2, $s0, 0x34C
/* 0578 */ jalr   $t9
/* 057C */ nop
/* 0580 */ lhu    $t5, 0x3B2($s0)
/* 0584 */ lw     $gp, 0x38($sp)
/* 0588 */ andi   $t6, $t5, 0xFFFD
/* 058C */ sh     $t6, 0x3B2($s0)
.L590:
/* 0590 */ lw     $t7, GOT_gDLL_baddiecontrol($gp)
/* 0594 */ or     $a0, $s1, $zero
/* 0598 */ or     $a1, $s0, $zero
/* 059C */ lw     $t7, 0x0($t7)
/* 05A0 */ addiu  $a2, $zero, 0x1
/* 05A4 */ lw     $t8, 0x0($t7)
/* 05A8 */ lw     $t9, 0x30($t8)  # gDLL_baddiecontrol[11]
/* 05AC */ jalr   $t9
/* 05B0 */ nop
/* 05B4 */ beqz   $v0, .L630
/* 05B8 */ lw     $gp, 0x38($sp)
/* 05BC */ lw     $t9, GOT_text($gp)
/* 05C0 */ or     $a0, $s1, $zero
/* 05C4 */ or     $a1, $s0, $zero
/* 05C8 */ addiu  $t9, $t9, %lo(WaterBaddie_updateCommon)
/* 05CC */ jalr   $t9
/* 05D0 */ or     $a2, $s0, $zero
/* 05D4 */ lw     $t0, 0x2C8($s0)
/* 05D8 */ lw     $gp, 0x38($sp)
/* 05DC */ beqz   $t0, .L614
/* 05E0 */ nop
/* 05E4 */ lb     $t1, 0x348($s0)
/* 05E8 */ or     $a0, $s1, $zero
/* 05EC */ beqz   $t1, .L614
/* 05F0 */ nop
/* 05F4 */ lw     $t9, GOT_text($gp)
/* 05F8 */ or     $a1, $zero, $zero
/* 05FC */ or     $a2, $s0, $zero
/* 0600 */ addiu  $t9, $t9, %lo(WaterBaddie_updateFight)
/* 0604 */ jalr   $t9
/* 0608 */ or     $a3, $s0, $zero
/* 060C */ b      .L630
/* 0610 */ lw     $gp, 0x38($sp)
.L614:
/* 0614 */ lw     $t9, GOT_text($gp)
/* 0618 */ or     $a0, $s1, $zero
/* 061C */ or     $a1, $s0, $zero
/* 0620 */ addiu  $t9, $t9, %lo(WaterBaddie_updatePatrol)
/* 0624 */ jalr   $t9
/* 0628 */ or     $a2, $s0, $zero
/* 062C */ lw     $gp, 0x38($sp)
.L630:
/* 0630 */ lw     $ra, 0x3C($sp)
/* 0634 */ lw     $s0, 0x2C($sp)
/* 0638 */ lw     $s1, 0x30($sp)
/* 063C */ lw     $s2, 0x34($sp)
/* 0640 */ jr     $ra
/* 0644 */ addiu  $sp, $sp, 0x40

# export 2
glabel WaterBaddie_update
/* 0648 */ lui    $gp, 0x0
/* 064C */ ori    $gp, $gp, 0x0
/* 0650 */ nop
/* 0654 */ addiu  $sp, $sp, -0x20
/* 0658 */ sw     $ra, 0x1C($sp)
/* 065C */ sw     $gp, 0x18($sp)
/* 0660 */ lw     $t6, GOT_gDLL_objfsa($gp)
/* 0664 */ lw     $a2, GOT_bss($gp)
/* 0668 */ lw     $a1, 0xB8($a0)
/* 066C */ lw     $t6, 0x0($t6)
/* 0670 */ addiu  $a2, $a2, %lo(bss_0)
/* 0674 */ lw     $t7, 0x0($t6)
/* 0678 */ lw     $t9, 0xC($t7)  # gDLL_objfsa[2]
/* 067C */ jalr   $t9
/* 0680 */ nop
/* 0684 */ lw     $gp, 0x18($sp)
/* 0688 */ lw     $ra, 0x1C($sp)
/* 068C */ addiu  $sp, $sp, 0x20
/* 0690 */ jr     $ra
/* 0694 */ nop

# export 3
glabel WaterBaddie_print
/* 0698 */ lui    $gp, 0x0
/* 069C */ ori    $gp, $gp, 0x0
/* 06A0 */ nop
/* 06A4 */ addiu  $sp, $sp, -0x38
/* 06A8 */ sw     $s1, 0x24($sp)
/* 06AC */ or     $s1, $a0, $zero
/* 06B0 */ sw     $ra, 0x2C($sp)
/* 06B4 */ sw     $gp, 0x28($sp)
/* 06B8 */ sw     $s0, 0x20($sp)
/* 06BC */ sw     $a1, 0x3C($sp)
/* 06C0 */ sw     $a2, 0x40($sp)
/* 06C4 */ sw     $a3, 0x44($sp)
/* 06C8 */ lb     $t6, 0x4F($sp)
/* 06CC */ lw     $s0, 0xB8($s1)
/* 06D0 */ beql   $t6, $zero, .L8D8
/* 06D4 */ lw     $ra, 0x2C($sp)
/* 06D8 */ lw     $t7, 0xDC($s1)
/* 06DC */ bnel   $t7, $zero, .L8D8
/* 06E0 */ lw     $ra, 0x2C($sp)
/* 06E4 */ lwc1   $f0, 0x3E8($s0)
/* 06E8 */ mtc1   $zero, $f4
/* 06EC */ addiu  $a3, $zero, 0x1
/* 06F0 */ c.eq.s $f4, $f0
/* 06F4 */ nop
/* 06F8 */ bc1t   .L7A0
/* 06FC */ nop
/* 0700 */ cfc1   $t8, $31
/* 0704 */ ctc1   $a3, $31
/* 0708 */ addiu  $a0, $zero, 0xC8
/* 070C */ or     $a1, $zero, $zero
/* 0710 */ cvt.w.s $f6, $f0
/* 0714 */ or     $a2, $zero, $zero
/* 0718 */ lui    $at, 0x4F00
/* 071C */ cfc1   $a3, $31
/* 0720 */ nop
/* 0724 */ andi   $a3, $a3, 0x78
/* 0728 */ beql   $a3, $zero, .L778
/* 072C */ mfc1   $a3, $f6
/* 0730 */ mtc1   $at, $f6
/* 0734 */ addiu  $a3, $zero, 0x1
/* 0738 */ sub.s  $f6, $f0, $f6
/* 073C */ ctc1   $a3, $31
/* 0740 */ nop
/* 0744 */ cvt.w.s $f6, $f6
/* 0748 */ cfc1   $a3, $31
/* 074C */ nop
/* 0750 */ andi   $a3, $a3, 0x78
/* 0754 */ bnez   $a3, .L76C
/* 0758 */ nop
/* 075C */ mfc1   $a3, $f6
/* 0760 */ lui    $at, 0x8000
/* 0764 */ b      .L784
/* 0768 */ or     $a3, $a3, $at
.L76C:
/* 076C */ b      .L784
/* 0770 */ addiu  $a3, $zero, -0x1
/* 0774 */ mfc1   $a3, $f6
.L778:
/* 0778 */ nop
/* 077C */ bltz   $a3, .L76C
/* 0780 */ nop
.L784:
/* 0784 */ andi   $t9, $a3, 0xFF
/* 0788 */ or     $a3, $t9, $zero
/* 078C */ lw     $t9, GOT_objSetNextColour($gp)
/* 0790 */ ctc1   $t8, $31
/* 0794 */ jalr   $t9
/* 0798 */ nop
/* 079C */ lw     $gp, 0x28($sp)
.L7A0:
/* 07A0 */ lw     $t9, GOT_objDrawModel($gp)
/* 07A4 */ lui    $at, 0x3F80
/* 07A8 */ mtc1   $at, $f8
/* 07AC */ lw     $t0, 0x48($sp)
/* 07B0 */ or     $a0, $s1, $zero
/* 07B4 */ lw     $a1, 0x3C($sp)
/* 07B8 */ lw     $a2, 0x40($sp)
/* 07BC */ lw     $a3, 0x44($sp)
/* 07C0 */ sw     $t0, 0x10($sp)
/* 07C4 */ jalr   $t9
/* 07C8 */ swc1   $f8, 0x14($sp)
/* 07CC */ lhu    $v0, 0x3B2($s0)
/* 07D0 */ lw     $gp, 0x28($sp)
/* 07D4 */ andi   $t1, $v0, 0x60
/* 07D8 */ beqz   $t1, .L868
/* 07DC */ andi   $t2, $v0, 0x20
/* 07E0 */ beqz   $t2, .L83C
/* 07E4 */ nop
/* 07E8 */ lw     $t3, GOT_gDLL_partpoints($gp)
/* 07EC */ addiu  $a2, $s0, 0x3E8
/* 07F0 */ sw     $a2, 0x30($sp)
/* 07F4 */ lw     $t3, 0x0($t3)
/* 07F8 */ or     $a0, $s1, $zero
/* 07FC */ addiu  $a1, $zero, 0x330
/* 0800 */ lw     $t4, 0x0($t3)
/* 0804 */ lw     $t9, 0xC($t4)  # gDLL_partpoints[2]
/* 0808 */ jalr   $t9
/* 080C */ nop
/* 0810 */ lw     $gp, 0x28($sp)
/* 0814 */ lw     $a2, 0x30($sp)
/* 0818 */ or     $a0, $s1, $zero
/* 081C */ lw     $t5, GOT_gDLL_partpoints($gp)
/* 0820 */ addiu  $a1, $zero, 0x330
/* 0824 */ lw     $t5, 0x0($t5)
/* 0828 */ lw     $t6, 0x0($t5)
/* 082C */ lw     $t9, 0xC($t6)  # gDLL_partpoints[2]
/* 0830 */ jalr   $t9
/* 0834 */ nop
/* 0838 */ lw     $gp, 0x28($sp)
.L83C:
/* 083C */ lw     $t7, GOT_gDLL_partpoints($gp)
/* 0840 */ or     $a0, $s1, $zero
/* 0844 */ addiu  $a1, $zero, 0x32F
/* 0848 */ lw     $t7, 0x0($t7)
/* 084C */ addiu  $a2, $s0, 0x3E8
/* 0850 */ lw     $t8, 0x0($t7)
/* 0854 */ lw     $t9, 0xC($t8)  # gDLL_partpoints[2]
/* 0858 */ jalr   $t9
/* 085C */ nop
/* 0860 */ lw     $gp, 0x28($sp)
/* 0864 */ lhu    $v0, 0x3B2($s0)
.L868:
/* 0868 */ andi   $t0, $v0, 0x100
/* 086C */ beql   $t0, $zero, .L8D8
/* 0870 */ lw     $ra, 0x2C($sp)
/* 0874 */ lw     $t1, GOT_gDLL_partpoints($gp)
/* 0878 */ addiu  $a2, $s0, 0x3E8
/* 087C */ sw     $a2, 0x30($sp)
/* 0880 */ lw     $t1, 0x0($t1)
/* 0884 */ or     $a0, $s1, $zero
/* 0888 */ addiu  $a1, $zero, 0x333
/* 088C */ lw     $t2, 0x0($t1)
/* 0890 */ lw     $t9, 0xC($t2)  # gDLL_partpoints[2]
/* 0894 */ jalr   $t9
/* 0898 */ nop
/* 089C */ lw     $gp, 0x28($sp)
/* 08A0 */ lw     $a2, 0x30($sp)
/* 08A4 */ or     $a0, $s1, $zero
/* 08A8 */ lw     $t3, GOT_gDLL_partpoints($gp)
/* 08AC */ addiu  $a1, $zero, 0x334
/* 08B0 */ lw     $t3, 0x0($t3)
/* 08B4 */ lw     $t4, 0x0($t3)
/* 08B8 */ lw     $t9, 0xC($t4)  # gDLL_partpoints[2]
/* 08BC */ jalr   $t9
/* 08C0 */ nop
/* 08C4 */ lhu    $t5, 0x3B2($s0)
/* 08C8 */ lw     $gp, 0x28($sp)
/* 08CC */ andi   $t6, $t5, 0xFEFF
/* 08D0 */ sh     $t6, 0x3B2($s0)
/* 08D4 */ lw     $ra, 0x2C($sp)
.L8D8:
/* 08D8 */ lw     $s0, 0x20($sp)
/* 08DC */ lw     $s1, 0x24($sp)
/* 08E0 */ jr     $ra
/* 08E4 */ addiu  $sp, $sp, 0x38

# export 4
glabel WaterBaddie_free
/* 08E8 */ lui    $gp, 0x0
/* 08EC */ ori    $gp, $gp, 0x0
/* 08F0 */ nop
/* 08F4 */ addiu  $sp, $sp, -0x28
/* 08F8 */ sw     $ra, 0x1C($sp)
/* 08FC */ sw     $gp, 0x18($sp)
/* 0900 */ sw     $a1, 0x2C($sp)
/* 0904 */ or     $a3, $a0, $zero
/* 0908 */ lw     $t9, GOT_objRemoveFromGroup($gp)
/* 090C */ lw     $t6, 0xB8($a3)
/* 0910 */ sw     $a3, 0x28($sp)
/* 0914 */ or     $a0, $a3, $zero
/* 0918 */ addiu  $a1, $zero, 0x4
/* 091C */ jalr   $t9
/* 0920 */ sw     $t6, 0x24($sp)
/* 0924 */ lw     $a3, 0x28($sp)
/* 0928 */ lw     $gp, 0x18($sp)
/* 092C */ lw     $a0, 0xC8($a3)
/* 0930 */ beqz   $a0, .L954
/* 0934 */ nop
/* 0938 */ lw     $t9, GOT_objDelete($gp)
/* 093C */ sw     $a3, 0x28($sp)
/* 0940 */ jalr   $t9
/* 0944 */ nop
/* 0948 */ lw     $a3, 0x28($sp)
/* 094C */ lw     $gp, 0x18($sp)
/* 0950 */ sw     $zero, 0xC8($a3)
.L954:
/* 0954 */ lw     $t7, GOT_gDLL_baddiecontrol($gp)
/* 0958 */ or     $a0, $a3, $zero
/* 095C */ lw     $a1, 0x24($sp)
/* 0960 */ lw     $t7, 0x0($t7)
/* 0964 */ addiu  $a2, $zero, 0x1
/* 0968 */ lw     $t8, 0x0($t7)
/* 096C */ lw     $t9, 0x40($t8)  # gDLL_baddiecontrol[15]
/* 0970 */ jalr   $t9
/* 0974 */ nop
/* 0978 */ lw     $gp, 0x18($sp)
/* 097C */ lw     $ra, 0x1C($sp)
/* 0980 */ addiu  $sp, $sp, 0x28
/* 0984 */ jr     $ra
/* 0988 */ nop

# export 5
glabel WaterBaddie_getModelFlags
/* 098C */ sw     $a0, 0x0($sp)
/* 0990 */ addiu  $v0, $zero, 0x14B
/* 0994 */ jr     $ra
/* 0998 */ nop

# export 6
glabel WaterBaddie_getStateSize
/* 099C */ sw     $a0, 0x0($sp)
/* 09A0 */ sw     $a1, 0x4($sp)
/* 09A4 */ addiu  $v0, $zero, 0x428
/* 09A8 */ jr     $ra
/* 09AC */ nop

# returns the number of the move state
# export 7
glabel WaterBaddie_getMoveState
/* 09B0 */ lw     $v1, 0xB8($a0)
/* 09B4 */ lh     $v0, 0x26C($v1)
/* 09B8 */ jr     $ra
/* 09BC */ nop

# does nothing; orders from outside go here in other enemies
# export 8
glabel WaterBaddie_emptyExport8
/* 09C0 */ sw     $a0, 0x0($sp)
/* 09C4 */ sw     $a1, 0x4($sp)
/* 09C8 */ jr     $ra
/* 09CC */ nop

# at 0xBC of the object: runs in sequences, looks for a target, walks to its place
glabel WaterBaddie_seqCallback
/* 09D0 */ lui    $gp, 0x0
/* 09D4 */ ori    $gp, $gp, 0x0
/* 09D8 */ nop
/* 09DC */ addiu  $sp, $sp, -0x38
/* 09E0 */ sw     $s1, 0x24($sp)
/* 09E4 */ or     $s1, $a0, $zero
/* 09E8 */ sw     $ra, 0x2C($sp)
/* 09EC */ sw     $gp, 0x28($sp)
/* 09F0 */ sw     $s0, 0x20($sp)
/* 09F4 */ sw     $a1, 0x3C($sp)
/* 09F8 */ sw     $a2, 0x40($sp)
/* 09FC */ sw     $a3, 0x44($sp)
/* 0A00 */ lw     $t6, 0x4C($s1)
/* 0A04 */ sw     $t6, 0x34($sp)
/* 0A08 */ lw     $t7, 0xDC($s1)
/* 0A0C */ lw     $s0, 0xB8($s1)
/* 0A10 */ beql   $t7, $zero, .LA24
/* 0A14 */ lh     $v0, 0xB4($s1)
/* 0A18 */ b      .LC58
/* 0A1C */ or     $v0, $zero, $zero
/* 0A20 */ lh     $v0, 0xB4($s1)
.LA24:
/* 0A24 */ addiu  $at, $zero, -0x1
/* 0A28 */ beql   $v0, $at, .LC30
/* 0A2C */ addiu  $at, $zero, -0x1
/* 0A30 */ lw     $t8, GOT_gDLL_baddiecontrol($gp)
/* 0A34 */ or     $a0, $s1, $zero
/* 0A38 */ or     $a1, $s0, $zero
/* 0A3C */ lw     $t8, 0x0($t8)
/* 0A40 */ addiu  $a2, $zero, 0x1
/* 0A44 */ lw     $t9, 0x0($t8)
/* 0A48 */ lw     $t9, 0x30($t9)  # gDLL_baddiecontrol[11]
/* 0A4C */ jalr   $t9
/* 0A50 */ nop
/* 0A54 */ bnez   $v0, .LA64
/* 0A58 */ lw     $gp, 0x28($sp)
/* 0A5C */ b      .LC58
/* 0A60 */ addiu  $v0, $zero, 0x1
.LA64:
/* 0A64 */ lw     $t9, GOT_text($gp)
/* 0A68 */ or     $a0, $s1, $zero
/* 0A6C */ or     $a1, $s0, $zero
/* 0A70 */ addiu  $t9, $t9, %lo(WaterBaddie_updateCommon)
/* 0A74 */ jalr   $t9
/* 0A78 */ or     $a2, $s0, $zero
/* 0A7C */ lh     $a0, 0x3A0($s0)
/* 0A80 */ addiu  $at, $zero, -0x1
/* 0A84 */ lw     $gp, 0x28($sp)
/* 0A88 */ beql   $a0, $at, .LAD8
/* 0A8C */ lbu    $v0, 0x3B4($s0)
/* 0A90 */ lw     $t9, GOT_bitTableGet($gp)
/* 0A94 */ jalr   $t9
/* 0A98 */ nop
/* 0A9C */ beqz   $v0, .LAD4
/* 0AA0 */ lw     $gp, 0x28($sp)
/* 0AA4 */ lw     $t1, GOT_gDLL_animseq($gp)
/* 0AA8 */ lw     $t0, 0x34($sp)
/* 0AAC */ lw     $a0, 0x40($sp)
/* 0AB0 */ lw     $t1, 0x0($t1)
/* 0AB4 */ lh     $a1, 0x2C($t0)
/* 0AB8 */ lw     $t2, 0x0($t1)
/* 0ABC */ lw     $t9, 0x58($t2)  # gDLL_animseq[21]
/* 0AC0 */ jalr   $t9
/* 0AC4 */ nop
/* 0AC8 */ lw     $gp, 0x28($sp)
/* 0ACC */ addiu  $t3, $zero, -0x1
/* 0AD0 */ sh     $t3, 0x3A0($s0)
.LAD4:
/* 0AD4 */ lbu    $v0, 0x3B4($s0)
.LAD8:
/* 0AD8 */ addiu  $at, $zero, 0x1
/* 0ADC */ addiu  $t7, $zero, -0x1
/* 0AE0 */ beqz   $v0, .LBFC
/* 0AE4 */ or     $a0, $s1, $zero
/* 0AE8 */ beq    $v0, $at, .LB84
/* 0AEC */ addiu  $at, $zero, 0x2
/* 0AF0 */ bne    $v0, $at, .LBFC
/* 0AF4 */ lw     $a1, 0x40($sp)
/* 0AF8 */ lw     $t9, GOT_text($gp)
/* 0AFC */ sh     $zero, 0x7A($a1)
/* 0B00 */ or     $a0, $s1, $zero
/* 0B04 */ addiu  $t9, $t9, %lo(WaterBaddie_updateFight)
/* 0B08 */ or     $a2, $s0, $zero
/* 0B0C */ jalr   $t9
/* 0B10 */ or     $a3, $s0, $zero
/* 0B14 */ lbu    $t4, 0x3B4($s0)
/* 0B18 */ addiu  $at, $zero, 0x1
/* 0B1C */ lw     $gp, 0x28($sp)
/* 0B20 */ bne    $t4, $at, .LB7C
/* 0B24 */ addiu  $t5, $zero, 0x4
/* 0B28 */ lw     $t8, GOT_gDLL_objfsa($gp)
/* 0B2C */ lw     $t6, GOT_bss($gp)
/* 0B30 */ lw     $t7, GOT_bss($gp)
/* 0B34 */ sh     $t5, 0x268($s0)
/* 0B38 */ lw     $t8, 0x0($t8)
/* 0B3C */ addiu  $t6, $t6, %lo(bss_0)
/* 0B40 */ addiu  $t7, $t7, %lo(bss_10)
/* 0B44 */ sw     $t7, 0x14($sp)
/* 0B48 */ sw     $t6, 0x10($sp)
/* 0B4C */ lw     $t0, 0x0($t8)
/* 0B50 */ lui    $at, 0x3F80
/* 0B54 */ mtc1   $at, $f0
/* 0B58 */ lw     $t9, 0x8($t0)  # gDLL_objfsa[1]
/* 0B5C */ or     $a0, $s1, $zero
/* 0B60 */ mfc1   $a2, $f0
/* 0B64 */ mfc1   $a3, $f0
/* 0B68 */ jalr   $t9
/* 0B6C */ or     $a1, $s0, $zero
/* 0B70 */ lw     $t1, 0x40($sp)
/* 0B74 */ lw     $gp, 0x28($sp)
/* 0B78 */ sb     $zero, 0x62($t1)
.LB7C:
/* 0B7C */ b      .LC2C
/* 0B80 */ lh     $v0, 0xB4($s1)
.LB84:
/* 0B84 */ lw     $t3, GOT_gDLL_baddiecontrol($gp)
/* 0B88 */ lw     $t2, GOT_bss($gp)
/* 0B8C */ sw     $zero, 0x14($sp)
/* 0B90 */ lw     $t3, 0x0($t3)
/* 0B94 */ addiu  $t2, $t2, %lo(bss_10)
/* 0B98 */ sw     $t2, 0x10($sp)
/* 0B9C */ lw     $t4, 0x0($t3)
/* 0BA0 */ lw     $a3, GOT_bss($gp)
/* 0BA4 */ or     $a0, $s1, $zero
/* 0BA8 */ lw     $t9, 0x34($t4)  # gDLL_baddiecontrol[12]
/* 0BAC */ lw     $a1, 0x40($sp)
/* 0BB0 */ or     $a2, $s0, $zero
/* 0BB4 */ jalr   $t9
/* 0BB8 */ addiu  $a3, $a3, %lo(bss_0)
/* 0BBC */ beqz   $v0, .LBF4
/* 0BC0 */ lw     $gp, 0x28($sp)
/* 0BC4 */ lw     $t5, GOT_gDLL_baddiecontrol($gp)
/* 0BC8 */ lui    $a2, 0x3E2E
/* 0BCC */ ori    $a2, $a2, 0x147B
/* 0BD0 */ lw     $t5, 0x0($t5)
/* 0BD4 */ or     $a0, $s1, $zero
/* 0BD8 */ or     $a1, $s0, $zero
/* 0BDC */ lw     $t6, 0x0($t5)
/* 0BE0 */ addiu  $a3, $zero, 0x1
/* 0BE4 */ lw     $t9, 0x2C($t6)  # gDLL_baddiecontrol[10]
/* 0BE8 */ jalr   $t9
/* 0BEC */ nop
/* 0BF0 */ lw     $gp, 0x28($sp)
.LBF4:
/* 0BF4 */ b      .LC2C
/* 0BF8 */ lh     $v0, 0xB4($s1)
.LBFC:
/* 0BFC */ lw     $v0, 0x40($sp)
/* 0C00 */ lw     $t9, GOT_text($gp)
/* 0C04 */ or     $a1, $s0, $zero
/* 0C08 */ sh     $t7, 0x7A($v0)
/* 0C0C */ lh     $t8, 0x7A($v0)
/* 0C10 */ addiu  $t9, $t9, %lo(WaterBaddie_updatePatrol)
/* 0C14 */ or     $a2, $s0, $zero
/* 0C18 */ andi   $t0, $t8, 0xFFBF
/* 0C1C */ jalr   $t9
/* 0C20 */ sh     $t0, 0x7A($v0)
/* 0C24 */ lw     $gp, 0x28($sp)
/* 0C28 */ lh     $v0, 0xB4($s1)
.LC2C:
/* 0C2C */ addiu  $at, $zero, -0x1
.LC30:
/* 0C30 */ bnel   $v0, $at, .LC50
/* 0C34 */ lbu    $v0, 0x3B4($s0)
/* 0C38 */ lhu    $t1, 0x3B2($s0)
/* 0C3C */ or     $v0, $zero, $zero
/* 0C40 */ ori    $t2, $t1, 0x2
/* 0C44 */ b      .LC58
/* 0C48 */ sh     $t2, 0x3B2($s0)
/* 0C4C */ lbu    $v0, 0x3B4($s0)
.LC50:
/* 0C50 */ sltu   $t3, $zero, $v0
/* 0C54 */ or     $v0, $t3, $zero
.LC58:
/* 0C58 */ lw     $ra, 0x2C($sp)
/* 0C5C */ lw     $s0, 0x20($sp)
/* 0C60 */ lw     $s1, 0x24($sp)
/* 0C64 */ jr     $ra
/* 0C68 */ addiu  $sp, $sp, 0x38

# every frame: distance, blinking, floating, water effects, messages, hits with particles
glabel WaterBaddie_updateCommon
/* 0C6C */ lui    $gp, 0x0
/* 0C70 */ ori    $gp, $gp, 0x0
/* 0C74 */ nop
/* 0C78 */ addiu  $sp, $sp, -0x78
/* 0C7C */ sw     $s3, 0x38($sp)
/* 0C80 */ sw     $s1, 0x30($sp)
/* 0C84 */ sw     $s0, 0x2C($sp)
/* 0C88 */ or     $s0, $a1, $zero
/* 0C8C */ or     $s1, $a2, $zero
/* 0C90 */ or     $s3, $a0, $zero
/* 0C94 */ sw     $ra, 0x44($sp)
/* 0C98 */ sw     $gp, 0x40($sp)
/* 0C9C */ sw     $s4, 0x3C($sp)
/* 0CA0 */ sw     $s2, 0x34($sp)
/* 0CA4 */ lw     $t9, GOT_objGetPlayer($gp)
/* 0CA8 */ jalr   $t9
/* 0CAC */ nop
/* 0CB0 */ lw     $gp, 0x40($sp)
/* 0CB4 */ sw     $v0, 0x74($sp)
/* 0CB8 */ addiu  $t6, $sp, 0x6C
/* 0CBC */ lw     $t7, GOT_data($gp)
/* 0CC0 */ lw     $t2, GOT_data($gp)
/* 0CC4 */ addiu  $t1, $sp, 0x64
/* 0CC8 */ addiu  $t7, $t7, %lo(data_A4)
/* 0CCC */ lw     $at, 0x0($t7)
/* 0CD0 */ lw     $t0, 0x4($t7)
/* 0CD4 */ addiu  $t2, $t2, %lo(data_AC)
/* 0CD8 */ sw     $at, 0x0($t6)
/* 0CDC */ sw     $t0, 0x4($t6)
/* 0CE0 */ lw     $t5, 0x4($t2)
/* 0CE4 */ lw     $at, 0x0($t2)
/* 0CE8 */ sw     $t5, 0x4($t1)
/* 0CEC */ sw     $at, 0x0($t1)
/* 0CF0 */ lw     $v1, 0xC8($s3)
/* 0CF4 */ beql   $v1, $zero, .LD08
/* 0CF8 */ lw     $v0, 0x2C8($s1)
/* 0CFC */ lw     $t9, 0x30($s3)
/* 0D00 */ sw     $t9, 0x30($v1)
/* 0D04 */ lw     $v0, 0x2C8($s1)
.LD08:
/* 0D08 */ beqz   $v0, .LD78
/* 0D0C */ nop
/* 0D10 */ lwc1   $f4, 0x18($v0)
/* 0D14 */ lwc1   $f6, 0x18($s3)
/* 0D18 */ lw     $t9, GOT_sqrtf($gp)
/* 0D1C */ sub.s  $f8, $f4, $f6
/* 0D20 */ swc1   $f8, 0x58($sp)
/* 0D24 */ lw     $t8, 0x2C8($s1)
/* 0D28 */ lwc1   $f16, 0x1C($s3)
/* 0D2C */ lwc1   $f10, 0x1C($t8)
/* 0D30 */ sub.s  $f18, $f10, $f16
/* 0D34 */ lwc1   $f10, 0x58($sp)
/* 0D38 */ swc1   $f18, 0x5C($sp)
/* 0D3C */ lw     $t6, 0x2C8($s1)
/* 0D40 */ lwc1   $f6, 0x20($s3)
/* 0D44 */ mul.s  $f16, $f10, $f10
/* 0D48 */ lwc1   $f4, 0x20($t6)
/* 0D4C */ lwc1   $f18, 0x5C($sp)
/* 0D50 */ sub.s  $f8, $f4, $f6
/* 0D54 */ mul.s  $f4, $f18, $f18
/* 0D58 */ swc1   $f8, 0x60($sp)
/* 0D5C */ lwc1   $f8, 0x60($sp)
/* 0D60 */ mul.s  $f10, $f8, $f8
/* 0D64 */ add.s  $f6, $f16, $f4
/* 0D68 */ jalr   $t9
/* 0D6C */ add.s  $f12, $f10, $f6
/* 0D70 */ lw     $gp, 0x40($sp)
/* 0D74 */ swc1   $f0, 0x2B8($s1)
.LD78:
/* 0D78 */ lw     $t9, GOT_objBlinkEyes($gp)
/* 0D7C */ or     $a0, $s3, $zero
/* 0D80 */ addiu  $a1, $s0, 0x3BC
/* 0D84 */ jalr   $t9
/* 0D88 */ nop
/* 0D8C */ lw     $gp, 0x40($sp)
/* 0D90 */ or     $a0, $s3, $zero
/* 0D94 */ or     $a1, $s0, $zero
/* 0D98 */ lw     $t9, GOT_text($gp)
/* 0D9C */ or     $a2, $s1, $zero
/* 0DA0 */ addiu  $t9, $t9, %lo(WaterBaddie_floatOnWater)
/* 0DA4 */ jalr   $t9
/* 0DA8 */ nop
/* 0DAC */ lw     $gp, 0x40($sp)
/* 0DB0 */ or     $a0, $s3, $zero
/* 0DB4 */ or     $a1, $s0, $zero
/* 0DB8 */ lw     $t9, GOT_text($gp)
/* 0DBC */ or     $a2, $s1, $zero
/* 0DC0 */ addiu  $t9, $t9, %lo(WaterBaddie_waterEffects)
/* 0DC4 */ jalr   $t9
/* 0DC8 */ nop
/* 0DCC */ lbu    $t7, 0x3B0($s0)
/* 0DD0 */ lw     $gp, 0x40($sp)
/* 0DD4 */ addiu  $t4, $zero, 0x2
/* 0DD8 */ andi   $t0, $t7, 0x1
/* 0DDC */ bnez   $t0, .LE24
/* 0DE0 */ nop
/* 0DE4 */ sw     $t4, 0x10($sp)
/* 0DE8 */ lh     $t3, 0x3A6($s0)
/* 0DEC */ lw     $t2, GOT_gDLL_baddiecontrol($gp)
/* 0DF0 */ or     $a0, $s3, $zero
/* 0DF4 */ sw     $t3, 0x14($sp)
/* 0DF8 */ lh     $t1, 0x3A4($s0)
/* 0DFC */ lw     $t2, 0x0($t2)
/* 0E00 */ or     $a1, $s1, $zero
/* 0E04 */ sw     $t1, 0x18($sp)
/* 0E08 */ lw     $t5, 0x0($t2)
/* 0E0C */ addiu  $a2, $s0, 0x3B2
/* 0E10 */ addiu  $a3, $zero, 0x1
/* 0E14 */ lw     $t9, 0x3C($t5)  # gDLL_baddiecontrol[14]
/* 0E18 */ jalr   $t9
/* 0E1C */ nop
/* 0E20 */ lw     $gp, 0x40($sp)
.LE24:
/* 0E24 */ lw     $t0, GOT_gDLL_baddiecontrol($gp)
/* 0E28 */ lh     $a3, 0x39E($s0)
/* 0E2C */ addiu  $t8, $s0, 0x3B4
/* 0E30 */ lw     $t0, 0x0($t0)
/* 0E34 */ addiu  $t6, $zero, 0x4
/* 0E38 */ addiu  $t7, $zero, 0x4
/* 0E3C */ sw     $t7, 0x18($sp)
/* 0E40 */ sw     $t6, 0x14($sp)
/* 0E44 */ sw     $t8, 0x10($sp)
/* 0E48 */ sw     $zero, 0x1C($sp)
/* 0E4C */ lw     $t4, 0x0($t0)
/* 0E50 */ addiu  $s2, $s0, 0x34C
/* 0E54 */ or     $a2, $s2, $zero
/* 0E58 */ lw     $t9, 0x54($t4)  # gDLL_baddiecontrol[20]
/* 0E5C */ or     $a0, $s3, $zero
/* 0E60 */ or     $a1, $s1, $zero
/* 0E64 */ jalr   $t9
/* 0E68 */ nop
/* 0E6C */ lw     $gp, 0x40($sp)
/* 0E70 */ lh     $a3, 0x39E($s0)
/* 0E74 */ addiu  $t2, $s0, 0x3A8
/* 0E78 */ lw     $t5, GOT_gDLL_baddiecontrol($gp)
/* 0E7C */ lw     $s4, GOT_bss($gp)
/* 0E80 */ lw     $t3, GOT_data($gp)
/* 0E84 */ lw     $t1, GOT_data($gp)
/* 0E88 */ lw     $t5, 0x0($t5)
/* 0E8C */ addiu  $s4, $s4, %lo(bss_28)
/* 0E90 */ addiu  $t3, $t3, %lo(data_18)
/* 0E94 */ addiu  $t1, $t1, %lo(data_88)
/* 0E98 */ sw     $t1, 0x14($sp)
/* 0E9C */ sw     $t3, 0x10($sp)
/* 0EA0 */ sw     $s4, 0x20($sp)
/* 0EA4 */ sw     $t2, 0x1C($sp)
/* 0EA8 */ sw     $zero, 0x18($sp)
/* 0EAC */ lw     $t8, 0x0($t5)
/* 0EB0 */ or     $a0, $s3, $zero
/* 0EB4 */ or     $a1, $s1, $zero
/* 0EB8 */ lw     $t9, 0x50($t8)  # gDLL_baddiecontrol[19]
/* 0EBC */ or     $a2, $s2, $zero
/* 0EC0 */ jalr   $t9
/* 0EC4 */ nop
/* 0EC8 */ beqz   $v0, .L1068
/* 0ECC */ lw     $gp, 0x40($sp)
/* 0ED0 */ lw     $t6, 0x74($sp)
/* 0ED4 */ lw     $a0, 0xC8($t6)
/* 0ED8 */ lw     $t7, 0x68($a0)
/* 0EDC */ lw     $t0, 0x0($t7)
/* 0EE0 */ lw     $t9, 0x50($t0)
/* 0EE4 */ jalr   $t9
/* 0EE8 */ nop
/* 0EEC */ slti   $at, $v0, 0x4
/* 0EF0 */ lw     $gp, 0x40($sp)
/* 0EF4 */ bnez   $at, .LF00
/* 0EF8 */ or     $v1, $v0, $zero
/* 0EFC */ addiu  $v1, $zero, 0x3
.LF00:
/* 0F00 */ sll    $s2, $v1, 1
/* 0F04 */ addiu  $t4, $sp, 0x6C
/* 0F08 */ addu   $t3, $s2, $t4
/* 0F0C */ lh     $t1, 0x0($t3)
/* 0F10 */ lw     $at, GOT_bss($gp)
/* 0F14 */ lw     $s1, GOT_gDLL_partfx($gp)
/* 0F18 */ mtc1   $t1, $f18
/* 0F1C */ addiu  $t2, $zero, -0x1
/* 0F20 */ sw     $t2, 0x10($sp)
/* 0F24 */ cvt.s.w $f16, $f18
/* 0F28 */ sw     $zero, 0x14($sp)
/* 0F2C */ lui    $a3, 0x20
/* 0F30 */ ori    $a3, $a3, 0x1
/* 0F34 */ or     $a0, $s3, $zero
/* 0F38 */ addiu  $a1, $zero, 0x323
/* 0F3C */ swc1   $f16, %lo(bss_30)($at)
/* 0F40 */ lw     $t5, 0x0($s1)
/* 0F44 */ or     $a2, $s4, $zero
/* 0F48 */ lw     $t8, 0x0($t5)
/* 0F4C */ lw     $t9, 0x8($t8)  # gDLL_partfx[1]
/* 0F50 */ jalr   $t9
/* 0F54 */ nop
/* 0F58 */ lw     $gp, 0x40($sp)
/* 0F5C */ lwc1   $f8, 0xC($s3)
/* 0F60 */ addiu  $t6, $sp, 0x64
/* 0F64 */ lw     $at, GOT_bss($gp)
/* 0F68 */ addu   $t7, $s2, $t6
/* 0F6C */ addiu  $s2, $zero, 0x4
/* 0F70 */ lwc1   $f4, %lo(bss_34)($at)
/* 0F74 */ or     $s0, $zero, $zero
/* 0F78 */ sub.s  $f10, $f4, $f8
/* 0F7C */ swc1   $f10, %lo(bss_34)($at)
/* 0F80 */ lw     $at, GOT_bss($gp)
/* 0F84 */ lwc1   $f18, 0x10($s3)
/* 0F88 */ lwc1   $f6, %lo(bss_38)($at)
/* 0F8C */ sub.s  $f16, $f6, $f18
/* 0F90 */ swc1   $f16, %lo(bss_38)($at)
/* 0F94 */ lw     $at, GOT_bss($gp)
/* 0F98 */ lwc1   $f8, 0x14($s3)
/* 0F9C */ lwc1   $f4, %lo(bss_3C)($at)
/* 0FA0 */ sub.s  $f10, $f4, $f8
/* 0FA4 */ swc1   $f10, %lo(bss_3C)($at)
/* 0FA8 */ lh     $t0, 0x0($t7)
/* 0FAC */ lw     $at, GOT_bss($gp)
/* 0FB0 */ mtc1   $t0, $f6
/* 0FB4 */ nop
/* 0FB8 */ cvt.s.w $f18, $f6
/* 0FBC */ swc1   $f18, %lo(bss_30)($at)
.LFC0:
/* 0FC0 */ lw     $t3, 0x0($s1)
/* 0FC4 */ addiu  $t4, $zero, -0x1
/* 0FC8 */ sw     $t4, 0x10($sp)
/* 0FCC */ sw     $zero, 0x14($sp)
/* 0FD0 */ lw     $t1, 0x0($t3)
/* 0FD4 */ or     $a0, $s3, $zero
/* 0FD8 */ addiu  $a1, $zero, 0x324
/* 0FDC */ lw     $t9, 0x8($t1)  # gDLL_partfx[1]
/* 0FE0 */ or     $a2, $s4, $zero
/* 0FE4 */ addiu  $a3, $zero, 0x2
/* 0FE8 */ jalr   $t9
/* 0FEC */ nop
/* 0FF0 */ addiu  $s0, $s0, 0x1
/* 0FF4 */ bne    $s0, $s2, .LFC0
/* 0FF8 */ lw     $gp, 0x40($sp)
/* 0FFC */ lw     $s1, GOT_gDLL_amsfx($gp)
/* 1000 */ sw     $zero, 0x10($sp)
/* 1004 */ sw     $zero, 0x14($sp)
/* 1008 */ lw     $t2, 0x0($s1)
/* 100C */ sw     $zero, 0x18($sp)
/* 1010 */ lw     $s0, GOT_data($gp)
/* 1014 */ lw     $t5, 0x0($t2)
/* 1018 */ or     $a0, $s3, $zero
/* 101C */ addiu  $s0, $s0, %lo(data_C)
/* 1020 */ lw     $t9, 0xC($t5)  # gDLL_amsfx[2]
/* 1024 */ lhu    $a1, 0x4($s0)
/* 1028 */ addiu  $a2, $zero, 0x7F
/* 102C */ jalr   $t9
/* 1030 */ or     $a3, $zero, $zero
/* 1034 */ lw     $t8, 0x0($s1)
/* 1038 */ sw     $zero, 0x10($sp)
/* 103C */ sw     $zero, 0x14($sp)
/* 1040 */ sw     $zero, 0x18($sp)
/* 1044 */ lw     $t6, 0x0($t8)
/* 1048 */ lw     $gp, 0x40($sp)
/* 104C */ or     $a0, $s3, $zero
/* 1050 */ lw     $t9, 0xC($t6)  # gDLL_amsfx[2]
/* 1054 */ lhu    $a1, 0x8($s0)
/* 1058 */ addiu  $a2, $zero, 0x7F
/* 105C */ jalr   $t9
/* 1060 */ or     $a3, $zero, $zero
/* 1064 */ lw     $gp, 0x40($sp)
.L1068:
/* 1068 */ lw     $ra, 0x44($sp)
/* 106C */ lw     $s0, 0x2C($sp)
/* 1070 */ lw     $s1, 0x30($sp)
/* 1074 */ lw     $s2, 0x34($sp)
/* 1078 */ lw     $s3, 0x38($sp)
/* 107C */ lw     $s4, 0x3C($sp)
/* 1080 */ jr     $ra
/* 1084 */ addiu  $sp, $sp, 0x78

# with a target: drops it if lost, runs the state machines
glabel WaterBaddie_updateFight
/* 1088 */ lui    $gp, 0x0
/* 108C */ ori    $gp, $gp, 0x0
/* 1090 */ nop
/* 1094 */ addiu  $sp, $sp, -0x38
/* 1098 */ sw     $s2, 0x24($sp)
/* 109C */ sw     $s1, 0x20($sp)
/* 10A0 */ sw     $s0, 0x1C($sp)
/* 10A4 */ or     $s0, $a0, $zero
/* 10A8 */ or     $s1, $a3, $zero
/* 10AC */ or     $s2, $a2, $zero
/* 10B0 */ sw     $ra, 0x2C($sp)
/* 10B4 */ sw     $gp, 0x28($sp)
/* 10B8 */ sw     $a1, 0x3C($sp)
/* 10BC */ lw     $v0, 0x54($s0)
/* 10C0 */ lw     $v1, 0x4C($s0)
/* 10C4 */ addiu  $t9, $zero, 0x1
/* 10C8 */ lh     $t6, 0x58($v0)
/* 10CC */ ori    $t7, $t6, 0x1
/* 10D0 */ sh     $t7, 0x58($v0)
/* 10D4 */ lb     $t8, 0x348($s1)
/* 10D8 */ beql   $t8, $zero, .L11C8
/* 10DC */ lw     $t0, 0xC0($s0)
/* 10E0 */ sb     $t9, 0x33A($s1)
/* 10E4 */ lhu    $t0, 0x3E2($s2)
/* 10E8 */ or     $a0, $s0, $zero
/* 10EC */ or     $a1, $s1, $zero
/* 10F0 */ mtc1   $t0, $f4
/* 10F4 */ lui    $at, 0x4F80
/* 10F8 */ bgez   $t0, .L110C
/* 10FC */ cvt.s.w $f6, $f4
/* 1100 */ mtc1   $at, $f8
/* 1104 */ nop
/* 1108 */ add.s  $f6, $f6, $f8
.L110C:
/* 110C */ lw     $t1, GOT_gDLL_baddiecontrol($gp)
/* 1110 */ lui    $at, 0x4248
/* 1114 */ mtc1   $at, $f10
/* 1118 */ lw     $t1, 0x0($t1)
/* 111C */ sw     $v1, 0x34($sp)
/* 1120 */ add.s  $f16, $f6, $f10
/* 1124 */ lw     $t2, 0x0($t1)
/* 1128 */ addiu  $a3, $zero, 0x1
/* 112C */ lw     $t9, 0x44($t2)  # gDLL_baddiecontrol[16]
/* 1130 */ mfc1   $a2, $f16
/* 1134 */ jalr   $t9
/* 1138 */ nop
/* 113C */ lw     $gp, 0x28($sp)
/* 1140 */ lw     $v1, 0x34($sp)
/* 1144 */ beqz   $v0, .L1198
/* 1148 */ lw     $a0, 0x3C($sp)
/* 114C */ lw     $t3, 0x3AC($s2)
/* 1150 */ sb     $zero, 0x33D($s1)
/* 1154 */ sw     $t3, 0x2C8($s1)
/* 1158 */ lh     $a1, 0x24($v1)
/* 115C */ bltzl  $a1, .L1198
/* 1160 */ sw     $zero, 0x2C8($s1)
/* 1164 */ beql   $a0, $zero, .L118C
/* 1168 */ addiu  $t6, $zero, 0x1
/* 116C */ lw     $t4, GOT_gDLL_animseq($gp)
/* 1170 */ lw     $t4, 0x0($t4)
/* 1174 */ lw     $t5, 0x0($t4)
/* 1178 */ lw     $t9, 0x58($t5)  # gDLL_animseq[21]
/* 117C */ jalr   $t9
/* 1180 */ nop
/* 1184 */ lw     $gp, 0x28($sp)
/* 1188 */ addiu  $t6, $zero, 0x1
.L118C:
/* 118C */ b      .L1198
/* 1190 */ sb     $t6, 0x3B4($s2)
/* 1194 */ sw     $zero, 0x2C8($s1)
.L1198:
/* 1198 */ lw     $t7, GOT_gDLL_baddiecontrol($gp)
/* 119C */ or     $a0, $s0, $zero
/* 11A0 */ or     $a1, $s1, $zero
/* 11A4 */ lw     $t7, 0x0($t7)
/* 11A8 */ addiu  $a2, $zero, 0x0
/* 11AC */ or     $a3, $zero, $zero
/* 11B0 */ lw     $t8, 0x0($t7)
/* 11B4 */ lw     $t9, 0x2C($t8)  # gDLL_baddiecontrol[10]
/* 11B8 */ jalr   $t9
/* 11BC */ nop
/* 11C0 */ lw     $gp, 0x28($sp)
/* 11C4 */ lw     $t0, 0xC0($s0)
.L11C8:
/* 11C8 */ lw     $t3, GOT_gDLL_objfsa($gp)
/* 11CC */ lw     $t1, GOT_bss($gp)
/* 11D0 */ lw     $t2, GOT_bss($gp)
/* 11D4 */ sw     $t0, 0x3AC($s2)
/* 11D8 */ sw     $zero, 0xC0($s0)
/* 11DC */ lw     $t3, 0x0($t3)
/* 11E0 */ lw     $at, GOT_D_8008C958($gp)
/* 11E4 */ addiu  $t1, $t1, %lo(bss_0)
/* 11E8 */ addiu  $t2, $t2, %lo(bss_10)
/* 11EC */ sw     $t2, 0x14($sp)
/* 11F0 */ sw     $t1, 0x10($sp)
/* 11F4 */ lw     $t4, 0x0($t3)
/* 11F8 */ lwc1   $f0, 0x0($at)
/* 11FC */ or     $a0, $s0, $zero
/* 1200 */ lw     $t9, 0x8($t4)  # gDLL_objfsa[1]
/* 1204 */ mfc1   $a2, $f0
/* 1208 */ mfc1   $a3, $f0
/* 120C */ jalr   $t9
/* 1210 */ or     $a1, $s1, $zero
/* 1214 */ lw     $t5, 0x3AC($s2)
/* 1218 */ lw     $gp, 0x28($sp)
/* 121C */ sw     $t5, 0xC0($s0)
/* 1220 */ lw     $ra, 0x2C($sp)
/* 1224 */ lw     $s0, 0x1C($sp)
/* 1228 */ lw     $s1, 0x20($sp)
/* 122C */ lw     $s2, 0x24($sp)
/* 1230 */ jr     $ra
/* 1234 */ addiu  $sp, $sp, 0x38

# without a target: patrol state 3 if it has a curve, looks for a target
glabel WaterBaddie_updatePatrol
/* 1238 */ lui    $gp, 0x0
/* 123C */ ori    $gp, $gp, 0x0
/* 1240 */ nop
/* 1244 */ addiu  $sp, $sp, -0x48
/* 1248 */ sw     $s2, 0x34($sp)
/* 124C */ sw     $s1, 0x30($sp)
/* 1250 */ sw     $s0, 0x2C($sp)
/* 1254 */ or     $s0, $a2, $zero
/* 1258 */ or     $s1, $a1, $zero
/* 125C */ or     $s2, $a0, $zero
/* 1260 */ sw     $ra, 0x3C($sp)
/* 1264 */ sw     $gp, 0x38($sp)
/* 1268 */ lw     $v0, 0x54($s2)
/* 126C */ lw     $v1, 0x3F4($s1)
/* 1270 */ lh     $t6, 0x58($v0)
/* 1274 */ andi   $t7, $t6, 0xFFFE
/* 1278 */ sh     $t7, 0x58($v0)
/* 127C */ lb     $t8, 0x348($s0)
/* 1280 */ beql   $t8, $zero, .L136C
/* 1284 */ lw     $t3, 0xC0($s2)
/* 1288 */ lhu    $t9, 0x3B2($s1)
/* 128C */ addiu  $t2, $zero, 0x3
/* 1290 */ lui    $at, 0x4F80
/* 1294 */ andi   $t1, $t9, 0x8
/* 1298 */ beql   $t1, $zero, .L12A8
/* 129C */ lhu    $t3, 0x3E2($s1)
/* 12A0 */ sh     $t2, 0x268($s0)
/* 12A4 */ lhu    $t3, 0x3E2($s1)
.L12A8:
/* 12A8 */ or     $a0, $s2, $zero
/* 12AC */ or     $a1, $s0, $zero
/* 12B0 */ mtc1   $t3, $f4
/* 12B4 */ bgez   $t3, .L12C8
/* 12B8 */ cvt.s.w $f4, $f4
/* 12BC */ mtc1   $at, $f6
/* 12C0 */ nop
/* 12C4 */ add.s  $f4, $f4, $f6
.L12C8:
/* 12C8 */ lw     $t4, GOT_gDLL_baddiecontrol($gp)
/* 12CC */ sw     $v1, 0x44($sp)
/* 12D0 */ mfc1   $a2, $f4
/* 12D4 */ lw     $t4, 0x0($t4)
/* 12D8 */ ori    $a3, $zero, 0x8000
/* 12DC */ lw     $t5, 0x0($t4)
/* 12E0 */ lw     $t9, 0x48($t5)  # gDLL_baddiecontrol[17]
/* 12E4 */ jalr   $t9
/* 12E8 */ nop
/* 12EC */ lw     $gp, 0x38($sp)
/* 12F0 */ beqz   $v0, .L1368
/* 12F4 */ lw     $v1, 0x44($sp)
/* 12F8 */ lh     $a3, 0x39E($s1)
/* 12FC */ lw     $t1, GOT_gDLL_baddiecontrol($gp)
/* 1300 */ addiu  $t6, $s1, 0x3B4
/* 1304 */ addiu  $t7, $zero, 0x4
/* 1308 */ lw     $t1, 0x0($t1)
/* 130C */ addiu  $t8, $zero, 0x1
/* 1310 */ sw     $t8, 0x20($sp)
/* 1314 */ sw     $t7, 0x14($sp)
/* 1318 */ sw     $t6, 0x10($sp)
/* 131C */ sw     $v0, 0x40($sp)
/* 1320 */ sw     $v1, 0x44($sp)
/* 1324 */ sw     $zero, 0x1C($sp)
/* 1328 */ sw     $zero, 0x18($sp)
/* 132C */ lw     $t2, 0x0($t1)
/* 1330 */ or     $a0, $s2, $zero
/* 1334 */ or     $a1, $s0, $zero
/* 1338 */ lw     $t9, 0x28($t2)  # gDLL_baddiecontrol[9]
/* 133C */ addiu  $a2, $s1, 0x34C
/* 1340 */ jalr   $t9
/* 1344 */ nop
/* 1348 */ lw     $v1, 0x44($sp)
/* 134C */ lw     $t0, 0x40($sp)
/* 1350 */ lw     $gp, 0x38($sp)
/* 1354 */ mtc1   $zero, $f8
/* 1358 */ sb     $zero, 0x33D($s0)
/* 135C */ sw     $t0, 0x2C8($s0)
/* 1360 */ sw     $zero, 0x28($v1)
/* 1364 */ swc1   $f8, 0x8($v1)
.L1368:
/* 1368 */ lw     $t3, 0xC0($s2)
.L136C:
/* 136C */ lw     $t6, GOT_gDLL_objfsa($gp)
/* 1370 */ lw     $t4, GOT_bss($gp)
/* 1374 */ lw     $t5, GOT_bss($gp)
/* 1378 */ sw     $t3, 0x3AC($s1)
/* 137C */ sw     $zero, 0xC0($s2)
/* 1380 */ lw     $t6, 0x0($t6)
/* 1384 */ lw     $at, GOT_D_8008C958($gp)
/* 1388 */ addiu  $t4, $t4, %lo(bss_0)
/* 138C */ addiu  $t5, $t5, %lo(bss_10)
/* 1390 */ sw     $t5, 0x14($sp)
/* 1394 */ sw     $t4, 0x10($sp)
/* 1398 */ lw     $t7, 0x0($t6)
/* 139C */ lwc1   $f0, 0x0($at)
/* 13A0 */ or     $a0, $s2, $zero
/* 13A4 */ lw     $t9, 0x8($t7)  # gDLL_objfsa[1]
/* 13A8 */ mfc1   $a2, $f0
/* 13AC */ mfc1   $a3, $f0
/* 13B0 */ jalr   $t9
/* 13B4 */ or     $a1, $s0, $zero
/* 13B8 */ lw     $t8, 0x3AC($s1)
/* 13BC */ lw     $gp, 0x38($sp)
/* 13C0 */ sw     $t8, 0xC0($s2)
/* 13C4 */ lw     $ra, 0x3C($sp)
/* 13C8 */ lw     $s0, 0x2C($sp)
/* 13CC */ lw     $s1, 0x30($sp)
/* 13D0 */ lw     $s2, 0x34($sp)
/* 13D4 */ jr     $ra
/* 13D8 */ addiu  $sp, $sp, 0x48

# bobs around the water height, leans in turns, tilts when it rises or sinks
glabel WaterBaddie_floatOnWater
/* 13DC */ lui    $gp, 0x0
/* 13E0 */ ori    $gp, $gp, 0x0
/* 13E4 */ nop
/* 13E8 */ addiu  $sp, $sp, -0x28
/* 13EC */ sw     $a2, 0x30($sp)
/* 13F0 */ mtc1   $zero, $f2
/* 13F4 */ or     $a2, $a0, $zero
/* 13F8 */ sw     $ra, 0x1C($sp)
/* 13FC */ sw     $gp, 0x18($sp)
/* 1400 */ sw     $a0, 0x28($sp)
/* 1404 */ lw     $v1, 0x3F4($a1)
/* 1408 */ swc1   $f2, 0x28($a2)
/* 140C */ lh     $a3, 0x0($a2)
/* 1410 */ lh     $t7, 0x1E($v1)
/* 1414 */ ori    $at, $zero, 0x8001
/* 1418 */ subu   $v0, $a3, $t7
/* 141C */ sll    $t8, $v0, 16
/* 1420 */ sra    $t9, $t8, 16
/* 1424 */ slt    $at, $t9, $at
/* 1428 */ bnez   $at, .L1444
/* 142C */ or     $v0, $t9, $zero
/* 1430 */ lui    $at, 0xFFFF
/* 1434 */ ori    $at, $at, 0x1
/* 1438 */ addu   $v0, $t9, $at
/* 143C */ sll    $t0, $v0, 16
/* 1440 */ sra    $v0, $t0, 16
.L1444:
/* 1444 */ slti   $at, $v0, -0x8000
/* 1448 */ beqz   $at, .L145C
/* 144C */ ori    $at, $zero, 0xFFFF
/* 1450 */ addu   $v0, $v0, $at
/* 1454 */ sll    $t2, $v0, 16
/* 1458 */ sra    $v0, $t2, 16
.L145C:
/* 145C */ slti   $at, $v0, -0x9C4
/* 1460 */ beql   $at, $zero, .L1470
/* 1464 */ slti   $at, $v0, 0x9C5
/* 1468 */ addiu  $v0, $zero, -0x9C4
/* 146C */ slti   $at, $v0, 0x9C5
.L1470:
/* 1470 */ bnel   $at, $zero, .L1480
/* 1474 */ addiu  $at, $zero, 0xB6
/* 1478 */ addiu  $v0, $zero, 0x9C4
/* 147C */ addiu  $at, $zero, 0xB6
.L1480:
/* 1480 */ div    $zero, $v0, $at
/* 1484 */ sra    $t4, $v0, 1
/* 1488 */ mtc1   $t4, $f6
/* 148C */ lwc1   $f4, 0x4($v1)
/* 1490 */ mflo   $a0
/* 1494 */ cvt.s.w $f8, $f6
/* 1498 */ sh     $a3, 0x1E($v1)
/* 149C */ or     $v0, $a0, $zero
/* 14A0 */ add.s  $f10, $f4, $f8
/* 14A4 */ bgez   $a0, .L14B4
/* 14A8 */ swc1   $f10, 0x4($v1)
/* 14AC */ b      .L14B4
/* 14B0 */ negu   $v0, $a0
.L14B4:
/* 14B4 */ mtc1   $v0, $f16
/* 14B8 */ lui    $at, 0x3E80
/* 14BC */ mtc1   $at, $f6
/* 14C0 */ cvt.s.w $f18, $f16
/* 14C4 */ lui    $at, 0x3F80
/* 14C8 */ mtc1   $at, $f4
/* 14CC */ addiu  $t5, $zero, 0x1
/* 14D0 */ mul.s  $f0, $f18, $f6
/* 14D4 */ c.lt.s $f4, $f0
/* 14D8 */ swc1   $f0, 0x10($v1)
/* 14DC */ bc1fl  .L1520
/* 14E0 */ lh     $t6, 0x1C($v1)
/* 14E4 */ lw     $at, GOT_ro($gp)
/* 14E8 */ lwc1   $f0, 0x8($v1)
/* 14EC */ lwc1   $f8, %lo(ro_8)($at)
/* 14F0 */ c.lt.s $f0, $f8
/* 14F4 */ nop
/* 14F8 */ bc1fl  .L1518
/* 14FC */ swc1   $f2, 0x8($v1)
/* 1500 */ lw     $at, GOT_ro($gp)
/* 1504 */ lwc1   $f10, %lo(ro_C)($at)
/* 1508 */ add.s  $f16, $f0, $f10
/* 150C */ b      .L1518
/* 1510 */ swc1   $f16, 0x8($v1)
/* 1514 */ swc1   $f2, 0x8($v1)
.L1518:
/* 1518 */ sb     $t5, 0x24($v1)
/* 151C */ lh     $t6, 0x1C($v1)
.L1520:
/* 1520 */ lwc1   $f18, 0xC($v1)
/* 1524 */ lwc1   $f6, 0x10($a2)
/* 1528 */ addiu  $t7, $t6, 0x400
/* 152C */ sh     $t7, 0x1C($v1)
/* 1530 */ sub.s  $f2, $f18, $f6
/* 1534 */ lw     $t9, GOT_sins($gp)
/* 1538 */ lh     $a0, 0x1C($v1)
/* 153C */ sw     $a2, 0x28($sp)
/* 1540 */ swc1   $f2, 0x20($sp)
/* 1544 */ jalr   $t9
/* 1548 */ sw     $v1, 0x24($sp)
/* 154C */ mtc1   $v0, $f4
/* 1550 */ lui    $at, 0x4120
/* 1554 */ mtc1   $at, $f12
/* 1558 */ cvt.s.w $f8, $f4
/* 155C */ lui    $at, 0x4800
/* 1560 */ mtc1   $at, $f10
/* 1564 */ lwc1   $f2, 0x20($sp)
/* 1568 */ lui    $at, 0x4248
/* 156C */ mtc1   $at, $f18
/* 1570 */ div.s  $f16, $f8, $f10
/* 1574 */ lw     $v1, 0x24($sp)
/* 1578 */ lw     $gp, 0x18($sp)
/* 157C */ lw     $a2, 0x28($sp)
/* 1580 */ lwc1   $f4, 0x8($v1)
/* 1584 */ lw     $a1, GOT_D_8008C958($gp)
/* 1588 */ lui    $at, 0xC120
/* 158C */ lwc1   $f10, 0x0($a1)
/* 1590 */ add.s  $f2, $f2, $f16
/* 1594 */ div.s  $f6, $f2, $f18
/* 1598 */ lwc1   $f18, 0x0($v1)
/* 159C */ mtc1   $at, $f2
/* 15A0 */ lui    $at, 0x4500
/* 15A4 */ sub.s  $f8, $f6, $f4
/* 15A8 */ mul.s  $f16, $f8, $f10
/* 15AC */ add.s  $f6, $f18, $f16
/* 15B0 */ mtc1   $at, $f18
/* 15B4 */ swc1   $f6, 0x0($v1)
/* 15B8 */ lwc1   $f8, 0x0($v1)
/* 15BC */ lwc1   $f4, 0x10($a2)
/* 15C0 */ add.s  $f10, $f4, $f8
/* 15C4 */ swc1   $f10, 0x10($a2)
/* 15C8 */ lwc1   $f0, 0x0($v1)
/* 15CC */ c.lt.s $f12, $f0
/* 15D0 */ nop
/* 15D4 */ bc1fl  .L15E8
/* 15D8 */ c.lt.s $f0, $f2
/* 15DC */ swc1   $f12, 0x0($v1)
/* 15E0 */ lwc1   $f0, 0x0($v1)
/* 15E4 */ c.lt.s $f0, $f2
.L15E8:
/* 15E8 */ addiu  $t4, $zero, -0x4000
/* 15EC */ bc1f   .L15FC
/* 15F0 */ nop
/* 15F4 */ swc1   $f2, 0x0($v1)
/* 15F8 */ lwc1   $f0, 0x0($v1)
.L15FC:
/* 15FC */ mul.s  $f16, $f0, $f18
/* 1600 */ lh     $t0, 0x4($a2)
/* 1604 */ ori    $at, $zero, 0x8001
/* 1608 */ negu   $v0, $t0
/* 160C */ sll    $t1, $v0, 16
/* 1610 */ sra    $t2, $t1, 16
/* 1614 */ trunc.w.s $f6, $f16
/* 1618 */ slt    $at, $t2, $at
/* 161C */ or     $v0, $t2, $zero
/* 1620 */ mfc1   $t9, $f6
/* 1624 */ bnez   $at, .L1640
/* 1628 */ sh     $t9, 0x2($a2)
/* 162C */ lui    $at, 0xFFFF
/* 1630 */ ori    $at, $at, 0x1
/* 1634 */ addu   $v0, $t2, $at
/* 1638 */ sll    $t3, $v0, 16
/* 163C */ sra    $v0, $t3, 16
.L1640:
/* 1640 */ slti   $at, $v0, -0x8000
/* 1644 */ beqz   $at, .L1658
/* 1648 */ ori    $at, $zero, 0xFFFF
/* 164C */ addu   $v0, $v0, $at
/* 1650 */ sll    $t5, $v0, 16
/* 1654 */ sra    $v0, $t5, 16
.L1658:
/* 1658 */ addiu  $at, $zero, 0xB6
/* 165C */ div    $zero, $v0, $at
/* 1660 */ mflo   $t7
/* 1664 */ mtc1   $t7, $f4
/* 1668 */ lwc1   $f10, 0x0($a1)
/* 166C */ lwc1   $f16, 0x4($v1)
/* 1670 */ cvt.s.w $f8, $f4
/* 1674 */ addiu  $t5, $zero, 0x4000
/* 1678 */ mul.s  $f18, $f8, $f10
/* 167C */ add.s  $f6, $f16, $f18
/* 1680 */ swc1   $f6, 0x4($v1)
/* 1684 */ lwc1   $f4, 0x4($v1)
/* 1688 */ lh     $t8, 0x4($a2)
/* 168C */ trunc.w.s $f8, $f4
/* 1690 */ mfc1   $t2, $f8
/* 1694 */ nop
/* 1698 */ addu   $t3, $t8, $t2
/* 169C */ sh     $t3, 0x4($a2)
/* 16A0 */ lh     $a0, 0x4($a2)
/* 16A4 */ slti   $at, $a0, -0x4000
/* 16A8 */ beql   $at, $zero, .L16BC
/* 16AC */ slti   $at, $a0, 0x4001
/* 16B0 */ sh     $t4, 0x4($a2)
/* 16B4 */ lh     $a0, 0x4($a2)
/* 16B8 */ slti   $at, $a0, 0x4001
.L16BC:
/* 16BC */ bnez   $at, .L16C8
/* 16C0 */ nop
/* 16C4 */ sh     $t5, 0x4($a2)
.L16C8:
/* 16C8 */ lw     $at, GOT_ro($gp)
/* 16CC */ lwc1   $f10, 0x0($v1)
/* 16D0 */ lwc1   $f6, 0x4($v1)
/* 16D4 */ lwc1   $f16, %lo(ro_10)($at)
/* 16D8 */ lw     $at, GOT_ro($gp)
/* 16DC */ div.s  $f18, $f10, $f16
/* 16E0 */ swc1   $f18, 0x0($v1)
/* 16E4 */ lwc1   $f4, %lo(ro_14)($at)
/* 16E8 */ div.s  $f8, $f6, $f4
/* 16EC */ swc1   $f8, 0x4($v1)
/* 16F0 */ lw     $ra, 0x1C($sp)
/* 16F4 */ jr     $ra
/* 16F8 */ addiu  $sp, $sp, 0x28

# wake while swimming, rings and splash sounds when it bobs, only near the surface
glabel WaterBaddie_waterEffects
/* 16FC */ lui    $gp, 0x0
/* 1700 */ ori    $gp, $gp, 0x0
/* 1704 */ nop
/* 1708 */ addiu  $sp, $sp, -0x78
/* 170C */ sw     $s0, 0x28($sp)
/* 1710 */ or     $s0, $a0, $zero
/* 1714 */ sw     $ra, 0x34($sp)
/* 1718 */ sw     $gp, 0x30($sp)
/* 171C */ sw     $s1, 0x2C($sp)
/* 1720 */ sw     $a2, 0x80($sp)
/* 1724 */ lw     $s1, 0x3F4($a1)
/* 1728 */ lw     $at, GOT_ro($gp)
/* 172C */ mtc1   $zero, $f10
/* 1730 */ lwc1   $f0, 0x0($s1)
/* 1734 */ lwc1   $f4, %lo(ro_18)($at)
/* 1738 */ or     $v1, $zero, $zero
/* 173C */ lui    $at, 0x3E80
/* 1740 */ c.lt.s $f0, $f4
/* 1744 */ lw     $t6, 0x80($sp)
/* 1748 */ lbu    $a3, 0x24($s1)
/* 174C */ bc1fl  .L1778
/* 1750 */ c.lt.s $f0, $f10
/* 1754 */ lwc1   $f6, 0x278($t6)
/* 1758 */ mtc1   $at, $f8
/* 175C */ nop
/* 1760 */ c.lt.s $f6, $f8
/* 1764 */ nop
/* 1768 */ bc1fl  .L1778
/* 176C */ c.lt.s $f0, $f10
/* 1770 */ addiu  $a3, $zero, 0x1
/* 1774 */ c.lt.s $f0, $f10
.L1778:
/* 1778 */ lui    $at, 0x3F80
/* 177C */ mtc1   $at, $f12
/* 1780 */ bc1fl  .L1794
/* 1784 */ mov.s  $f2, $f0
/* 1788 */ b      .L1794
/* 178C */ neg.s  $f2, $f0
/* 1790 */ mov.s  $f2, $f0
.L1794:
/* 1794 */ c.lt.s $f12, $f2
/* 1798 */ lw     $t7, 0x80($sp)
/* 179C */ bc1fl  .L17AC
/* 17A0 */ lhu    $v0, 0x22($s1)
/* 17A4 */ addiu  $a3, $zero, 0x2
/* 17A8 */ lhu    $v0, 0x22($s1)
.L17AC:
/* 17AC */ slti   $at, $v0, 0x7
/* 17B0 */ bnez   $at, .L17D8
/* 17B4 */ nop
/* 17B8 */ lw     $at, GOT_ro($gp)
/* 17BC */ lwc1   $f18, 0x278($t7)
/* 17C0 */ lwc1   $f16, %lo(ro_1C)($at)
/* 17C4 */ c.lt.s $f16, $f18
/* 17C8 */ nop
/* 17CC */ bc1f   .L17D8
/* 17D0 */ nop
/* 17D4 */ addiu  $v1, $zero, 0x1
.L17D8:
/* 17D8 */ bnez   $v1, .L17E8
/* 17DC */ lui    $at, 0x4160
/* 17E0 */ beql   $a3, $zero, .L1AD8
/* 17E4 */ lhu    $t2, 0x20($s1)
.L17E8:
/* 17E8 */ lwc1   $f0, 0xC($s1)
/* 17EC */ lwc1   $f2, 0x10($s0)
/* 17F0 */ c.lt.s $f0, $f2
/* 17F4 */ nop
/* 17F8 */ bc1fl  .L1814
/* 17FC */ sub.s  $f8, $f0, $f2
/* 1800 */ sub.s  $f4, $f0, $f2
/* 1804 */ neg.s  $f6, $f4
/* 1808 */ b      .L1818
/* 180C */ swc1   $f6, 0x54($sp)
/* 1810 */ sub.s  $f8, $f0, $f2
.L1814:
/* 1814 */ swc1   $f8, 0x54($sp)
.L1818:
/* 1818 */ mtc1   $at, $f2
/* 181C */ lwc1   $f10, 0x54($sp)
/* 1820 */ c.lt.s $f10, $f2
/* 1824 */ nop
/* 1828 */ bc1fl  .L1AD0
/* 182C */ sb     $zero, 0x24($s1)
/* 1830 */ beqz   $v1, .L1910
/* 1834 */ swc1   $f0, 0x6C($sp)
/* 1838 */ div.s  $f16, $f10, $f2
/* 183C */ lui    $at, 0x4140
/* 1840 */ mtc1   $at, $f4
/* 1844 */ lw     $t8, 0x80($sp)
/* 1848 */ lui    $at, 0x4080
/* 184C */ mtc1   $at, $f10
/* 1850 */ lwc1   $f8, 0x278($t8)
/* 1854 */ lw     $t9, GOT_sinCosF_A($gp)
/* 1858 */ sub.s  $f18, $f12, $f16
/* 185C */ mul.s  $f6, $f18, $f4
/* 1860 */ nop
/* 1864 */ mul.s  $f16, $f8, $f10
/* 1868 */ add.s  $f18, $f6, $f16
/* 186C */ swc1   $f18, 0x58($sp)
/* 1870 */ lh     $a0, 0x0($s0)
/* 1874 */ jalr   $t9
/* 1878 */ sw     $a3, 0x50($sp)
/* 187C */ lwc1   $f8, 0x58($sp)
/* 1880 */ lwc1   $f4, 0xC($s0)
/* 1884 */ lw     $gp, 0x30($sp)
/* 1888 */ mul.s  $f10, $f0, $f8
/* 188C */ lw     $t9, GOT_sinCosF_B($gp)
/* 1890 */ sub.s  $f6, $f4, $f10
/* 1894 */ swc1   $f6, 0x68($sp)
/* 1898 */ jalr   $t9
/* 189C */ lh     $a0, 0x0($s0)
/* 18A0 */ lwc1   $f18, 0x58($sp)
/* 18A4 */ lwc1   $f16, 0x14($s0)
/* 18A8 */ lw     $t9, 0x80($sp)
/* 18AC */ mul.s  $f8, $f0, $f18
/* 18B0 */ lw     $gp, 0x30($sp)
/* 18B4 */ addiu  $t1, $zero, -0x1
/* 18B8 */ lui    $a3, 0x20
/* 18BC */ lw     $t2, GOT_gDLL_partfx($gp)
/* 18C0 */ ori    $a3, $a3, 0x1
/* 18C4 */ or     $a0, $s0, $zero
/* 18C8 */ sub.s  $f4, $f16, $f8
/* 18CC */ lw     $t2, 0x0($t2)
/* 18D0 */ addiu  $a1, $zero, 0x32A
/* 18D4 */ addiu  $a2, $sp, 0x5C
/* 18D8 */ swc1   $f4, 0x70($sp)
/* 18DC */ lwc1   $f10, 0x278($t9)
/* 18E0 */ swc1   $f10, 0x64($sp)
/* 18E4 */ lh     $t0, 0x0($s0)
/* 18E8 */ sw     $zero, 0x14($sp)
/* 18EC */ sw     $t1, 0x10($sp)
/* 18F0 */ sh     $t0, 0x5C($sp)
/* 18F4 */ lw     $t3, 0x0($t2)
/* 18F8 */ lw     $t9, 0x8($t3)  # gDLL_partfx[1]
/* 18FC */ jalr   $t9
/* 1900 */ nop
/* 1904 */ lw     $gp, 0x30($sp)
/* 1908 */ sh     $zero, 0x22($s1)
/* 190C */ lw     $a3, 0x50($sp)
.L1910:
/* 1910 */ beql   $a3, $zero, .L1AD0
/* 1914 */ sb     $zero, 0x24($s1)
/* 1918 */ lw     $t9, GOT_mathRnd($gp)
/* 191C */ addiu  $a0, $zero, 0x1E
/* 1920 */ addiu  $a1, $zero, 0x3C
/* 1924 */ jalr   $t9
/* 1928 */ sw     $a3, 0x50($sp)
/* 192C */ lhu    $t4, 0x20($s1)
/* 1930 */ lw     $gp, 0x30($sp)
/* 1934 */ slt    $at, $v0, $t4
/* 1938 */ beqz   $at, .L1ACC
/* 193C */ lui    $at, 0x41A0
/* 1940 */ mtc1   $at, $f18
/* 1944 */ lui    $at, 0x4160
/* 1948 */ mtc1   $at, $f4
/* 194C */ lwc1   $f8, 0x54($sp)
/* 1950 */ lw     $t5, 0x80($sp)
/* 1954 */ lui    $at, 0x3F80
/* 1958 */ div.s  $f10, $f8, $f4
/* 195C */ lwc1   $f6, 0x278($t5)
/* 1960 */ lw     $t9, GOT_sinCosF_A($gp)
/* 1964 */ mul.s  $f16, $f6, $f18
/* 1968 */ mtc1   $at, $f6
/* 196C */ swc1   $f16, 0x58($sp)
/* 1970 */ lh     $a0, 0x0($s0)
/* 1974 */ sub.s  $f18, $f6, $f10
/* 1978 */ jalr   $t9
/* 197C */ swc1   $f18, 0x40($sp)
/* 1980 */ lwc1   $f8, 0x58($sp)
/* 1984 */ lwc1   $f16, 0xC($s0)
/* 1988 */ lw     $gp, 0x30($sp)
/* 198C */ mul.s  $f4, $f0, $f8
/* 1990 */ lw     $t9, GOT_sinCosF_B($gp)
/* 1994 */ sub.s  $f6, $f16, $f4
/* 1998 */ swc1   $f6, 0x68($sp)
/* 199C */ jalr   $t9
/* 19A0 */ lh     $a0, 0x0($s0)
/* 19A4 */ lwc1   $f18, 0x58($sp)
/* 19A8 */ lw     $gp, 0x30($sp)
/* 19AC */ lwc1   $f10, 0x14($s0)
/* 19B0 */ mul.s  $f8, $f0, $f18
/* 19B4 */ lw     $t9, GOT_mathRnd($gp)
/* 19B8 */ lwc1   $f4, 0x40($sp)
/* 19BC */ or     $a0, $zero, $zero
/* 19C0 */ addiu  $a1, $zero, 0x1
/* 19C4 */ swc1   $f4, 0x64($sp)
/* 19C8 */ sub.s  $f16, $f10, $f8
/* 19CC */ jalr   $t9
/* 19D0 */ swc1   $f16, 0x70($sp)
/* 19D4 */ lui    $at, 0x4270
/* 19D8 */ mtc1   $at, $f18
/* 19DC */ lwc1   $f6, 0x64($sp)
/* 19E0 */ lw     $gp, 0x30($sp)
/* 19E4 */ sll    $t6, $v0, 1
/* 19E8 */ mul.s  $f10, $f6, $f18
/* 19EC */ lw     $t7, GOT_data($gp)
/* 19F0 */ lw     $t2, GOT_gDLL_amsfx($gp)
/* 19F4 */ or     $a0, $s0, $zero
/* 19F8 */ addiu  $t7, $t7, %lo(data_8)
/* 19FC */ addu   $t8, $t6, $t7
/* 1A00 */ lhu    $a1, 0x0($t8)
/* 1A04 */ trunc.w.s $f8, $f10
/* 1A08 */ lw     $t2, 0x0($t2)
/* 1A0C */ sw     $zero, 0x18($sp)
/* 1A10 */ sw     $zero, 0x14($sp)
/* 1A14 */ sw     $zero, 0x10($sp)
/* 1A18 */ lw     $t3, 0x0($t2)
/* 1A1C */ mfc1   $a2, $f8
/* 1A20 */ or     $a3, $zero, $zero
/* 1A24 */ lw     $t9, 0xC($t3)  # gDLL_amsfx[2]
/* 1A28 */ addiu  $a2, $a2, 0x3F
/* 1A2C */ andi   $t1, $a2, 0xFF
/* 1A30 */ jalr   $t9
/* 1A34 */ or     $a2, $t1, $zero
/* 1A38 */ lw     $t4, 0x50($sp)
/* 1A3C */ addiu  $at, $zero, 0x2
/* 1A40 */ lw     $gp, 0x30($sp)
/* 1A44 */ bne    $t4, $at, .L1A8C
/* 1A48 */ nop
/* 1A4C */ lw     $t6, GOT_gDLL_partfx($gp)
/* 1A50 */ addiu  $t5, $zero, -0x1
/* 1A54 */ sw     $t5, 0x10($sp)
/* 1A58 */ lw     $t6, 0x0($t6)
/* 1A5C */ sw     $zero, 0x14($sp)
/* 1A60 */ lui    $a3, 0x20
/* 1A64 */ lw     $t7, 0x0($t6)
/* 1A68 */ ori    $a3, $a3, 0x1
/* 1A6C */ or     $a0, $s0, $zero
/* 1A70 */ lw     $t9, 0x8($t7)  # gDLL_partfx[1]
/* 1A74 */ addiu  $a1, $zero, 0x32C
/* 1A78 */ addiu  $a2, $sp, 0x5C
/* 1A7C */ jalr   $t9
/* 1A80 */ nop
/* 1A84 */ b      .L1AC8
/* 1A88 */ lw     $gp, 0x30($sp)
.L1A8C:
/* 1A8C */ lw     $t0, GOT_gDLL_partfx($gp)
/* 1A90 */ addiu  $t8, $zero, -0x1
/* 1A94 */ sw     $t8, 0x10($sp)
/* 1A98 */ lw     $t0, 0x0($t0)
/* 1A9C */ sw     $zero, 0x14($sp)
/* 1AA0 */ lui    $a3, 0x20
/* 1AA4 */ lw     $t1, 0x0($t0)
/* 1AA8 */ ori    $a3, $a3, 0x1
/* 1AAC */ or     $a0, $s0, $zero
/* 1AB0 */ lw     $t9, 0x8($t1)  # gDLL_partfx[1]
/* 1AB4 */ addiu  $a1, $zero, 0x32B
/* 1AB8 */ addiu  $a2, $sp, 0x5C
/* 1ABC */ jalr   $t9
/* 1AC0 */ nop
/* 1AC4 */ lw     $gp, 0x30($sp)
.L1AC8:
/* 1AC8 */ sh     $zero, 0x20($s1)
.L1ACC:
/* 1ACC */ sb     $zero, 0x24($s1)
.L1AD0:
/* 1AD0 */ lhu    $v0, 0x22($s1)
/* 1AD4 */ lhu    $t2, 0x20($s1)
.L1AD8:
/* 1AD8 */ lw     $v1, GOT_D_8008C958($gp)
/* 1ADC */ lui    $at, 0x4F80
/* 1AE0 */ mtc1   $t2, $f16
/* 1AE4 */ bgez   $t2, .L1AF8
/* 1AE8 */ cvt.s.w $f4, $f16
/* 1AEC */ mtc1   $at, $f6
/* 1AF0 */ nop
/* 1AF4 */ add.s  $f4, $f4, $f6
.L1AF8:
/* 1AF8 */ lwc1   $f18, 0x0($v1)
/* 1AFC */ addiu  $t4, $zero, 0x1
/* 1B00 */ lui    $at, 0x4F00
/* 1B04 */ add.s  $f10, $f4, $f18
/* 1B08 */ cfc1   $t3, $31
/* 1B0C */ ctc1   $t4, $31
/* 1B10 */ nop
/* 1B14 */ cvt.w.s $f8, $f10
/* 1B18 */ cfc1   $t4, $31
/* 1B1C */ nop
/* 1B20 */ andi   $t4, $t4, 0x78
/* 1B24 */ beql   $t4, $zero, .L1B74
/* 1B28 */ mfc1   $t4, $f8
/* 1B2C */ mtc1   $at, $f8
/* 1B30 */ addiu  $t4, $zero, 0x1
/* 1B34 */ sub.s  $f8, $f10, $f8
/* 1B38 */ ctc1   $t4, $31
/* 1B3C */ nop
/* 1B40 */ cvt.w.s $f8, $f8
/* 1B44 */ cfc1   $t4, $31
/* 1B48 */ nop
/* 1B4C */ andi   $t4, $t4, 0x78
/* 1B50 */ bnez   $t4, .L1B68
/* 1B54 */ nop
/* 1B58 */ mfc1   $t4, $f8
/* 1B5C */ lui    $at, 0x8000
/* 1B60 */ b      .L1B80
/* 1B64 */ or     $t4, $t4, $at
.L1B68:
/* 1B68 */ b      .L1B80
/* 1B6C */ addiu  $t4, $zero, -0x1
/* 1B70 */ mfc1   $t4, $f8
.L1B74:
/* 1B74 */ nop
/* 1B78 */ bltz   $t4, .L1B68
/* 1B7C */ nop
.L1B80:
/* 1B80 */ ctc1   $t3, $31
/* 1B84 */ mtc1   $v0, $f16
/* 1B88 */ sh     $t4, 0x20($s1)
/* 1B8C */ bgez   $v0, .L1BA4
/* 1B90 */ cvt.s.w $f6, $f16
/* 1B94 */ lui    $at, 0x4F80
/* 1B98 */ mtc1   $at, $f4
/* 1B9C */ nop
/* 1BA0 */ add.s  $f6, $f6, $f4
.L1BA4:
/* 1BA4 */ lwc1   $f18, 0x0($v1)
/* 1BA8 */ addiu  $t6, $zero, 0x1
/* 1BAC */ lui    $at, 0x4F00
/* 1BB0 */ add.s  $f10, $f6, $f18
/* 1BB4 */ cfc1   $t5, $31
/* 1BB8 */ ctc1   $t6, $31
/* 1BBC */ nop
/* 1BC0 */ cvt.w.s $f8, $f10
/* 1BC4 */ cfc1   $t6, $31
/* 1BC8 */ nop
/* 1BCC */ andi   $t6, $t6, 0x78
/* 1BD0 */ beql   $t6, $zero, .L1C20
/* 1BD4 */ mfc1   $t6, $f8
/* 1BD8 */ mtc1   $at, $f8
/* 1BDC */ addiu  $t6, $zero, 0x1
/* 1BE0 */ sub.s  $f8, $f10, $f8
/* 1BE4 */ ctc1   $t6, $31
/* 1BE8 */ nop
/* 1BEC */ cvt.w.s $f8, $f8
/* 1BF0 */ cfc1   $t6, $31
/* 1BF4 */ nop
/* 1BF8 */ andi   $t6, $t6, 0x78
/* 1BFC */ bnez   $t6, .L1C14
/* 1C00 */ nop
/* 1C04 */ mfc1   $t6, $f8
/* 1C08 */ lui    $at, 0x8000
/* 1C0C */ b      .L1C2C
/* 1C10 */ or     $t6, $t6, $at
.L1C14:
/* 1C14 */ b      .L1C2C
/* 1C18 */ addiu  $t6, $zero, -0x1
/* 1C1C */ mfc1   $t6, $f8
.L1C20:
/* 1C20 */ nop
/* 1C24 */ bltz   $t6, .L1C14
/* 1C28 */ nop
.L1C2C:
/* 1C2C */ ctc1   $t5, $31
/* 1C30 */ sh     $t6, 0x22($s1)
/* 1C34 */ lw     $ra, 0x34($sp)
/* 1C38 */ lw     $s0, 0x28($sp)
/* 1C3C */ lw     $s1, 0x2C($sp)
/* 1C40 */ jr     $ra
/* 1C44 */ addiu  $sp, $sp, 0x78

# move state 0: no side speed, turns to the enemy
glabel WaterBaddie_moveStateFaceEnemy
/* 1C48 */ lui    $gp, 0x0
/* 1C4C */ ori    $gp, $gp, 0x0
/* 1C50 */ nop
/* 1C54 */ addiu  $sp, $sp, -0x20
/* 1C58 */ mtc1   $a2, $f12
/* 1C5C */ sw     $ra, 0x1C($sp)
/* 1C60 */ sw     $gp, 0x18($sp)
/* 1C64 */ mtc1   $zero, $f4
/* 1C68 */ lw     $t6, GOT_gDLL_objfsa($gp)
/* 1C6C */ mfc1   $a2, $f12
/* 1C70 */ swc1   $f4, 0x27C($a1)
/* 1C74 */ lw     $t6, 0x0($t6)
/* 1C78 */ addiu  $a3, $zero, 0x5
/* 1C7C */ lw     $t7, 0x0($t6)
/* 1C80 */ lw     $t9, 0x30($t7)  # gDLL_objfsa[11]
/* 1C84 */ jalr   $t9
/* 1C88 */ nop
/* 1C8C */ lw     $gp, 0x18($sp)
/* 1C90 */ or     $v0, $zero, $zero
/* 1C94 */ lw     $ra, 0x1C($sp)
/* 1C98 */ addiu  $sp, $sp, 0x20
/* 1C9C */ jr     $ra
/* 1CA0 */ nop

# move state 1: turn and speed from the stick
glabel WaterBaddie_moveStateSwim
/* 1CA4 */ lui    $gp, 0x0
/* 1CA8 */ ori    $gp, $gp, 0x0
/* 1CAC */ nop
/* 1CB0 */ addiu  $sp, $sp, -0x28
/* 1CB4 */ sw     $ra, 0x24($sp)
/* 1CB8 */ sw     $gp, 0x20($sp)
/* 1CBC */ sw     $a2, 0x30($sp)
/* 1CC0 */ lw     $t6, GOT_gDLL_baddiecontrol($gp)
/* 1CC4 */ lui    $at, 0x4140
/* 1CC8 */ mtc1   $at, $f4
/* 1CCC */ lw     $t6, 0x0($t6)
/* 1CD0 */ lw     $a2, 0xB8($a0)
/* 1CD4 */ swc1   $f4, 0x10($sp)
/* 1CD8 */ lw     $t7, 0x0($t6)
/* 1CDC */ lui    $a3, 0x3F80
/* 1CE0 */ lw     $t9, 0x10($t7)  # gDLL_baddiecontrol[3]
/* 1CE4 */ jalr   $t9
/* 1CE8 */ nop
/* 1CEC */ lw     $gp, 0x20($sp)
/* 1CF0 */ or     $v0, $zero, $zero
/* 1CF4 */ lw     $ra, 0x24($sp)
/* 1CF8 */ addiu  $sp, $sp, 0x28
/* 1CFC */ jr     $ra
/* 1D00 */ nop

# move state 2: once gets a push of 4 up or down
glabel WaterBaddie_moveStatePushed
/* 1D04 */ lui    $gp, 0x0
/* 1D08 */ ori    $gp, $gp, 0x0
/* 1D0C */ nop
/* 1D10 */ sw     $a2, 0x8($sp)
/* 1D14 */ lb     $t6, 0x272($a1)
/* 1D18 */ lw     $v0, 0xB8($a0)
/* 1D1C */ beql   $t6, $zero, .L1D84
/* 1D20 */ or     $v0, $zero, $zero
/* 1D24 */ mtc1   $zero, $f0
/* 1D28 */ lw     $at, GOT_ro($gp)
/* 1D2C */ lw     $v1, 0x3F4($v0)
/* 1D30 */ swc1   $f0, 0x27C($a1)
/* 1D34 */ lwc1   $f6, 0x98($a0)
/* 1D38 */ lwc1   $f4, %lo(ro_20)($at)
/* 1D3C */ lui    $at, 0x4080
/* 1D40 */ c.lt.s $f4, $f6
/* 1D44 */ nop
/* 1D48 */ bc1fl  .L1D6C
/* 1D4C */ lwc1   $f18, 0x0($v1)
/* 1D50 */ lui    $at, 0x4080
/* 1D54 */ mtc1   $at, $f10
/* 1D58 */ lwc1   $f8, 0x0($v1)
/* 1D5C */ add.s  $f16, $f8, $f10
/* 1D60 */ b      .L1D7C
/* 1D64 */ swc1   $f16, 0x0($v1)
/* 1D68 */ lwc1   $f18, 0x0($v1)
.L1D6C:
/* 1D6C */ mtc1   $at, $f4
/* 1D70 */ nop
/* 1D74 */ sub.s  $f6, $f18, $f4
/* 1D78 */ swc1   $f6, 0x0($v1)
.L1D7C:
/* 1D7C */ swc1   $f0, 0x98($a0)
/* 1D80 */ or     $v0, $zero, $zero
.L1D84:
/* 1D84 */ jr     $ra
/* 1D88 */ nop

# state 0: move state 2 for 200 ticks, then state 4; no life left: state 1
glabel WaterBaddie_stateHurt
/* 1D8C */ lui    $gp, 0x0
/* 1D90 */ ori    $gp, $gp, 0x0
/* 1D94 */ nop
/* 1D98 */ addiu  $sp, $sp, -0x20
/* 1D9C */ sw     $ra, 0x1C($sp)
/* 1DA0 */ sw     $gp, 0x18($sp)
/* 1DA4 */ sw     $a2, 0x28($sp)
/* 1DA8 */ lb     $t6, 0x273($a1)
/* 1DAC */ beql   $t6, $zero, .L1DEC
/* 1DB0 */ lb     $t0, 0x348($a1)
/* 1DB4 */ lw     $t7, GOT_gDLL_objfsa($gp)
/* 1DB8 */ mtc1   $zero, $f0
/* 1DBC */ lw     $at, GOT_bss($gp)
/* 1DC0 */ lw     $t7, 0x0($t7)
/* 1DC4 */ sw     $a1, 0x24($sp)
/* 1DC8 */ swc1   $f0, %lo(bss_40)($at)
/* 1DCC */ lw     $t8, 0x0($t7)
/* 1DD0 */ addiu  $a2, $zero, 0x2
/* 1DD4 */ lw     $t9, 0x14($t8)  # gDLL_objfsa[4]
/* 1DD8 */ jalr   $t9
/* 1DDC */ nop
/* 1DE0 */ lw     $gp, 0x18($sp)
/* 1DE4 */ lw     $a1, 0x24($sp)
/* 1DE8 */ lb     $t0, 0x348($a1)
.L1DEC:
/* 1DEC */ bgtz   $t0, .L1DFC
/* 1DF0 */ nop
/* 1DF4 */ b      .L1E40
/* 1DF8 */ addiu  $v0, $zero, 0x2
.L1DFC:
/* 1DFC */ lw     $at, GOT_bss($gp)
/* 1E00 */ lwc1   $f0, %lo(bss_40)($at)
/* 1E04 */ lui    $at, 0x4348
/* 1E08 */ mtc1   $at, $f4
/* 1E0C */ nop
/* 1E10 */ c.lt.s $f4, $f0
/* 1E14 */ nop
/* 1E18 */ bc1f   .L1E28
/* 1E1C */ nop
/* 1E20 */ b      .L1E40
/* 1E24 */ addiu  $v0, $zero, 0x5
.L1E28:
/* 1E28 */ lw     $at, GOT_D_8008C958($gp)
/* 1E2C */ or     $v0, $zero, $zero
/* 1E30 */ lwc1   $f6, 0x0($at)
/* 1E34 */ lw     $at, GOT_bss($gp)
/* 1E38 */ add.s  $f0, $f0, $f6
/* 1E3C */ swc1   $f0, %lo(bss_40)($at)
.L1E40:
/* 1E40 */ lw     $ra, 0x1C($sp)
/* 1E44 */ addiu  $sp, $sp, 0x20
/* 1E48 */ jr     $ra
/* 1E4C */ nop

# state 1: tells the player, sounds, fades; then state 2
glabel WaterBaddie_stateDie
/* 1E50 */ lui    $gp, 0x0
/* 1E54 */ ori    $gp, $gp, 0x0
/* 1E58 */ nop
/* 1E5C */ addiu  $sp, $sp, -0x30
/* 1E60 */ sw     $s0, 0x24($sp)
/* 1E64 */ or     $s0, $a0, $zero
/* 1E68 */ sw     $ra, 0x2C($sp)
/* 1E6C */ sw     $gp, 0x28($sp)
/* 1E70 */ sw     $a1, 0x34($sp)
/* 1E74 */ sw     $a2, 0x38($sp)
/* 1E78 */ lw     $t6, 0x34($sp)
/* 1E7C */ lb     $t7, 0x273($t6)
/* 1E80 */ beql   $t7, $zero, .L1F5C
/* 1E84 */ addiu  $v0, $zero, 0x3
/* 1E88 */ lw     $t9, GOT_objGetPlayer($gp)
/* 1E8C */ jalr   $t9
/* 1E90 */ nop
/* 1E94 */ lw     $gp, 0x28($sp)
/* 1E98 */ or     $a0, $v0, $zero
/* 1E9C */ lui    $a1, 0xE
/* 1EA0 */ lw     $t9, GOT_objSendMessage($gp)
/* 1EA4 */ or     $a2, $s0, $zero
/* 1EA8 */ or     $a3, $zero, $zero
/* 1EAC */ jalr   $t9
/* 1EB0 */ nop
/* 1EB4 */ lw     $v1, 0x34($sp)
/* 1EB8 */ lw     $gp, 0x28($sp)
/* 1EBC */ or     $a0, $s0, $zero
/* 1EC0 */ sw     $zero, 0x2C8($v1)
/* 1EC4 */ sb     $zero, 0x25B($v1)
/* 1EC8 */ sb     $zero, 0x33D($v1)
/* 1ECC */ lw     $t9, GOT_func_800267A4($gp)
/* 1ED0 */ jalr   $t9
/* 1ED4 */ nop
/* 1ED8 */ lw     $gp, 0x28($sp)
/* 1EDC */ lbu    $t8, 0xAF($s0)
/* 1EE0 */ or     $a0, $s0, $zero
/* 1EE4 */ lw     $t0, GOT_gDLL_amsfx($gp)
/* 1EE8 */ ori    $t9, $t8, 0x8
/* 1EEC */ sb     $t9, 0xAF($s0)
/* 1EF0 */ lw     $t0, 0x0($t0)
/* 1EF4 */ sw     $zero, 0x18($sp)
/* 1EF8 */ sw     $zero, 0x14($sp)
/* 1EFC */ sw     $zero, 0x10($sp)
/* 1F00 */ lw     $t1, 0x0($t0)
/* 1F04 */ addiu  $a1, $zero, 0xB21
/* 1F08 */ addiu  $a2, $zero, 0x7F
/* 1F0C */ lw     $t9, 0xC($t1)  # gDLL_amsfx[2]
/* 1F10 */ or     $a3, $zero, $zero
/* 1F14 */ jalr   $t9
/* 1F18 */ nop
/* 1F1C */ lw     $gp, 0x28($sp)
/* 1F20 */ sw     $zero, 0x10($sp)
/* 1F24 */ sw     $zero, 0x14($sp)
/* 1F28 */ lw     $t2, GOT_gDLL_amsfx($gp)
/* 1F2C */ sw     $zero, 0x18($sp)
/* 1F30 */ or     $a0, $s0, $zero
/* 1F34 */ lw     $t2, 0x0($t2)
/* 1F38 */ addiu  $a1, $zero, 0xB1F
/* 1F3C */ addiu  $a2, $zero, 0x7F
/* 1F40 */ lw     $t3, 0x0($t2)
/* 1F44 */ or     $a3, $zero, $zero
/* 1F48 */ lw     $t9, 0xC($t3)  # gDLL_amsfx[2]
/* 1F4C */ jalr   $t9
/* 1F50 */ nop
/* 1F54 */ lw     $gp, 0x28($sp)
/* 1F58 */ addiu  $v0, $zero, 0x3
.L1F5C:
/* 1F5C */ lw     $ra, 0x2C($sp)
/* 1F60 */ lw     $s0, 0x24($sp)
/* 1F64 */ addiu  $sp, $sp, 0x30
/* 1F68 */ jr     $ra
/* 1F6C */ nop

# state 2: sets its game bits and drops the item
glabel WaterBaddie_stateDead
/* 1F70 */ lui    $gp, 0x0
/* 1F74 */ ori    $gp, $gp, 0x0
/* 1F78 */ nop
/* 1F7C */ addiu  $sp, $sp, -0x28
/* 1F80 */ sw     $ra, 0x1C($sp)
/* 1F84 */ sw     $gp, 0x18($sp)
/* 1F88 */ sw     $a0, 0x28($sp)
/* 1F8C */ sw     $a2, 0x30($sp)
/* 1F90 */ lb     $t6, 0x273($a1)
/* 1F94 */ lw     $t7, 0x28($sp)
/* 1F98 */ beql   $t6, $zero, .L202C
/* 1F9C */ or     $v0, $zero, $zero
/* 1FA0 */ lw     $v0, 0xB8($t7)
/* 1FA4 */ addiu  $at, $zero, -0x1
/* 1FA8 */ lh     $a0, 0x39E($v0)
/* 1FAC */ beql   $a0, $at, .L1FD4
/* 1FB0 */ lh     $a0, 0x39C($v0)
/* 1FB4 */ lw     $t9, GOT_bitTableSet($gp)
/* 1FB8 */ or     $a1, $zero, $zero
/* 1FBC */ sw     $v0, 0x24($sp)
/* 1FC0 */ jalr   $t9
/* 1FC4 */ nop
/* 1FC8 */ lw     $gp, 0x18($sp)
/* 1FCC */ lw     $v0, 0x24($sp)
/* 1FD0 */ lh     $a0, 0x39C($v0)
.L1FD4:
/* 1FD4 */ addiu  $at, $zero, -0x1
/* 1FD8 */ beq    $a0, $at, .L1FFC
/* 1FDC */ nop
/* 1FE0 */ lw     $t9, GOT_bitTableSet($gp)
/* 1FE4 */ addiu  $a1, $zero, 0x1
/* 1FE8 */ sw     $v0, 0x24($sp)
/* 1FEC */ jalr   $t9
/* 1FF0 */ nop
/* 1FF4 */ lw     $gp, 0x18($sp)
/* 1FF8 */ lw     $v0, 0x24($sp)
.L1FFC:
/* 1FFC */ lw     $t8, GOT_gDLL_baddiecontrol($gp)
/* 2000 */ lw     $a0, 0x28($sp)
/* 2004 */ lh     $a1, 0x3E0($v0)
/* 2008 */ lw     $t8, 0x0($t8)
/* 200C */ addiu  $a2, $zero, -0x1
/* 2010 */ or     $a3, $zero, $zero
/* 2014 */ lw     $t9, 0x0($t8)
/* 2018 */ lw     $t9, 0x4C($t9)  # gDLL_baddiecontrol[18]
/* 201C */ jalr   $t9
/* 2020 */ nop
/* 2024 */ lw     $gp, 0x18($sp)
/* 2028 */ or     $v0, $zero, $zero
.L202C:
/* 202C */ lw     $ra, 0x1C($sp)
/* 2030 */ addiu  $sp, $sp, 0x28
/* 2034 */ jr     $ra
/* 2038 */ nop

# state 3: swims along its curve, dives slightly at times with a sound
glabel WaterBaddie_statePatrol
/* 203C */ lui    $gp, 0x0
/* 2040 */ ori    $gp, $gp, 0x0
/* 2044 */ nop
/* 2048 */ addiu  $sp, $sp, -0x48
/* 204C */ sw     $s1, 0x2C($sp)
/* 2050 */ or     $s1, $a0, $zero
/* 2054 */ sw     $ra, 0x34($sp)
/* 2058 */ sw     $gp, 0x30($sp)
/* 205C */ sw     $s0, 0x28($sp)
/* 2060 */ sw     $a1, 0x4C($sp)
/* 2064 */ sw     $a2, 0x50($sp)
/* 2068 */ lw     $t7, GOT_gDLL_objfsa($gp)
/* 206C */ lw     $t6, 0xB8($s1)
/* 2070 */ or     $a0, $s1, $zero
/* 2074 */ lw     $t7, 0x0($t7)
/* 2078 */ sw     $t6, 0x44($sp)
/* 207C */ lw     $a1, 0x4C($sp)
/* 2080 */ lw     $t8, 0x0($t7)
/* 2084 */ addiu  $a2, $zero, 0x1
/* 2088 */ lw     $t9, 0x14($t8)  # gDLL_objfsa[4]
/* 208C */ jalr   $t9
/* 2090 */ nop
/* 2094 */ lw     $v0, 0x44($sp)
/* 2098 */ lwc1   $f6, 0xC($s1)
/* 209C */ lwc1   $f10, 0x14($s1)
/* 20A0 */ lw     $v1, 0x3F8($v0)
/* 20A4 */ lw     $gp, 0x30($sp)
/* 20A8 */ lw     $s0, 0x3F4($v0)
/* 20AC */ lwc1   $f4, 0x68($v1)
/* 20B0 */ lwc1   $f8, 0x70($v1)
/* 20B4 */ lw     $t9, GOT_sqrtf($gp)
/* 20B8 */ sub.s  $f0, $f4, $f6
/* 20BC */ sw     $v1, 0x3C($sp)
/* 20C0 */ sub.s  $f2, $f8, $f10
/* 20C4 */ mul.s  $f16, $f0, $f0
/* 20C8 */ nop
/* 20CC */ mul.s  $f18, $f2, $f2
/* 20D0 */ jalr   $t9
/* 20D4 */ add.s  $f12, $f16, $f18
/* 20D8 */ lw     $gp, 0x30($sp)
/* 20DC */ lwc1   $f2, 0x98($s1)
/* 20E0 */ lw     $at, GOT_ro($gp)
/* 20E4 */ lwc1   $f14, %lo(ro_24)($at)
/* 20E8 */ lui    $at, 0x4120
/* 20EC */ mtc1   $at, $f4
/* 20F0 */ c.lt.s $f14, $f2
/* 20F4 */ div.s  $f12, $f4, $f0
/* 20F8 */ bc1fl  .L2110
/* 20FC */ mtc1   $zero, $f8
/* 2100 */ sub.s  $f6, $f2, $f14
/* 2104 */ b      .L2118
/* 2108 */ swc1   $f6, 0x98($s1)
/* 210C */ mtc1   $zero, $f8
.L2110:
/* 2110 */ nop
/* 2114 */ swc1   $f8, 0x98($s1)
.L2118:
/* 2118 */ lw     $t9, GOT_curveMoveAdvance($gp)
/* 211C */ mfc1   $a1, $f12
/* 2120 */ lw     $a0, 0x3C($sp)
/* 2124 */ jalr   $t9
/* 2128 */ nop
/* 212C */ bnez   $v0, .L214C
/* 2130 */ lw     $gp, 0x30($sp)
/* 2134 */ lw     $t0, GOT_bss($gp)
/* 2138 */ lw     $t1, 0x3C($sp)
/* 213C */ lw     $t0, %lo(bss_44)($t0)
/* 2140 */ lw     $t2, 0x10($t1)
/* 2144 */ beql   $t0, $t2, .L21C4
/* 2148 */ lw     $t3, 0x3C($sp)
.L214C:
/* 214C */ lw     $t3, GOT_gDLL_curves($gp)
/* 2150 */ lw     $a0, 0x3C($sp)
/* 2154 */ lw     $t3, 0x0($t3)
/* 2158 */ lw     $t4, 0x0($t3)
/* 215C */ lw     $t9, 0x90($t4)  # gDLL_curves[35]
/* 2160 */ jalr   $t9
/* 2164 */ nop
/* 2168 */ beqz   $v0, .L21C0
/* 216C */ lw     $gp, 0x30($sp)
/* 2170 */ lw     $t7, GOT_gDLL_curves($gp)
/* 2174 */ lw     $t5, 0x44($sp)
/* 2178 */ addiu  $t6, $zero, -0x1
/* 217C */ lw     $t7, 0x0($t7)
/* 2180 */ lw     $a0, 0x3F8($t5)
/* 2184 */ sw     $t6, 0x10($sp)
/* 2188 */ lw     $t8, 0x0($t7)
/* 218C */ lw     $a3, GOT_data($gp)
/* 2190 */ or     $a1, $s1, $zero
/* 2194 */ lw     $t9, 0x8C($t8)  # gDLL_curves[34]
/* 2198 */ lui    $a2, 0x43C8
/* 219C */ addiu  $a3, $a3, %lo(data_0)
/* 21A0 */ jalr   $t9
/* 21A4 */ nop
/* 21A8 */ beqz   $v0, .L21C0
/* 21AC */ lw     $gp, 0x30($sp)
/* 21B0 */ lw     $t1, 0x44($sp)
/* 21B4 */ lhu    $t0, 0x3B2($t1)
/* 21B8 */ andi   $t2, $t0, 0xFFF7
/* 21BC */ sh     $t2, 0x3B2($t1)
.L21C0:
/* 21C0 */ lw     $t3, 0x3C($sp)
.L21C4:
/* 21C4 */ lw     $at, GOT_bss($gp)
/* 21C8 */ lw     $t5, 0x4C($sp)
/* 21CC */ lw     $t4, 0x10($t3)
/* 21D0 */ sw     $t4, %lo(bss_44)($at)
/* 21D4 */ lw     $at, GOT_ro($gp)
/* 21D8 */ lwc1   $f16, 0x278($t5)
/* 21DC */ lwc1   $f10, %lo(ro_28)($at)
/* 21E0 */ c.lt.s $f10, $f16
/* 21E4 */ nop
/* 21E8 */ bc1fl  .L22B8
/* 21EC */ lw     $v0, 0x28($s0)
/* 21F0 */ lw     $t6, 0x28($s0)
/* 21F4 */ bnel   $t6, $zero, .L22B8
/* 21F8 */ lw     $v0, 0x28($s0)
/* 21FC */ lwc1   $f0, 0x0($s0)
/* 2200 */ mtc1   $zero, $f18
/* 2204 */ nop
/* 2208 */ c.lt.s $f0, $f18
/* 220C */ nop
/* 2210 */ bc1fl  .L2224
/* 2214 */ mov.s  $f2, $f0
/* 2218 */ b      .L2224
/* 221C */ neg.s  $f2, $f0
/* 2220 */ mov.s  $f2, $f0
.L2224:
/* 2224 */ lw     $at, GOT_ro($gp)
/* 2228 */ lwc1   $f4, %lo(ro_2C)($at)
/* 222C */ lui    $at, 0x3F80
/* 2230 */ c.lt.s $f2, $f4
/* 2234 */ nop
/* 2238 */ bc1fl  .L22B8
/* 223C */ lw     $v0, 0x28($s0)
/* 2240 */ lwc1   $f0, 0xC($s0)
/* 2244 */ lwc1   $f12, 0x10($s1)
/* 2248 */ mtc1   $at, $f6
/* 224C */ c.lt.s $f0, $f12
/* 2250 */ nop
/* 2254 */ bc1fl  .L226C
/* 2258 */ sub.s  $f2, $f0, $f12
/* 225C */ sub.s  $f2, $f0, $f12
/* 2260 */ b      .L226C
/* 2264 */ neg.s  $f2, $f2
/* 2268 */ sub.s  $f2, $f0, $f12
.L226C:
/* 226C */ c.lt.s $f2, $f6
/* 2270 */ nop
/* 2274 */ bc1fl  .L22B8
/* 2278 */ lw     $v0, 0x28($s0)
/* 227C */ lw     $t9, GOT_mathRnd($gp)
/* 2280 */ or     $a0, $zero, $zero
/* 2284 */ addiu  $a1, $zero, 0x64
/* 2288 */ jalr   $t9
/* 228C */ nop
/* 2290 */ beqz   $v0, .L22B4
/* 2294 */ lw     $gp, 0x30($sp)
/* 2298 */ lw     $t9, GOT_mathRnd($gp)
/* 229C */ addiu  $a0, $zero, 0x19
/* 22A0 */ addiu  $a1, $zero, 0x4B
/* 22A4 */ jalr   $t9
/* 22A8 */ nop
/* 22AC */ lw     $gp, 0x30($sp)
/* 22B0 */ sw     $v0, 0x28($s0)
.L22B4:
/* 22B4 */ lw     $v0, 0x28($s0)
.L22B8:
/* 22B8 */ beql   $v0, $zero, .L2390
/* 22BC */ lwc1   $f0, 0x8($s0)
/* 22C0 */ lw     $at, GOT_ro($gp)
/* 22C4 */ lwc1   $f0, 0x8($s0)
/* 22C8 */ lwc1   $f8, %lo(ro_30)($at)
/* 22CC */ c.lt.s $f8, $f0
/* 22D0 */ nop
/* 22D4 */ bc1fl  .L2370
/* 22D8 */ mtc1   $v0, $f18
/* 22DC */ lw     $t9, GOT_mathRnd($gp)
/* 22E0 */ or     $a0, $zero, $zero
/* 22E4 */ addiu  $a1, $zero, 0x1
/* 22E8 */ jalr   $t9
/* 22EC */ nop
/* 22F0 */ beqz   $v0, .L2304
/* 22F4 */ lw     $gp, 0x30($sp)
/* 22F8 */ mtc1   $zero, $f10
/* 22FC */ nop
/* 2300 */ swc1   $f10, 0x8($s0)
.L2304:
/* 2304 */ sw     $zero, 0x28($s0)
/* 2308 */ lw     $t9, GOT_mathRnd($gp)
/* 230C */ or     $a0, $zero, $zero
/* 2310 */ addiu  $a1, $zero, 0x1
/* 2314 */ jalr   $t9
/* 2318 */ nop
/* 231C */ lw     $gp, 0x30($sp)
/* 2320 */ sll    $t7, $v0, 1
/* 2324 */ or     $a0, $s1, $zero
/* 2328 */ lw     $t8, GOT_data($gp)
/* 232C */ lw     $t0, GOT_gDLL_amsfx($gp)
/* 2330 */ addiu  $a2, $zero, 0x7F
/* 2334 */ addiu  $t8, $t8, %lo(data_C)
/* 2338 */ addu   $t9, $t7, $t8
/* 233C */ lhu    $a1, 0x0($t9)
/* 2340 */ lw     $t0, 0x0($t0)
/* 2344 */ sw     $zero, 0x18($sp)
/* 2348 */ sw     $zero, 0x14($sp)
/* 234C */ sw     $zero, 0x10($sp)
/* 2350 */ lw     $t2, 0x0($t0)
/* 2354 */ or     $a3, $zero, $zero
/* 2358 */ lw     $t9, 0xC($t2)  # gDLL_amsfx[2]
/* 235C */ jalr   $t9
/* 2360 */ nop
/* 2364 */ b      .L23B8
/* 2368 */ lw     $gp, 0x30($sp)
/* 236C */ mtc1   $v0, $f18
.L2370:
/* 2370 */ lw     $at, GOT_ro($gp)
/* 2374 */ cvt.s.w $f4, $f18
/* 2378 */ lwc1   $f16, %lo(ro_34)($at)
/* 237C */ mul.s  $f6, $f16, $f4
/* 2380 */ add.s  $f8, $f0, $f6
/* 2384 */ b      .L23B8
/* 2388 */ swc1   $f8, 0x8($s0)
/* 238C */ lwc1   $f0, 0x8($s0)
.L2390:
/* 2390 */ mtc1   $zero, $f10
/* 2394 */ nop
/* 2398 */ c.lt.s $f10, $f0
/* 239C */ nop
/* 23A0 */ bc1fl  .L23BC
/* 23A4 */ lw     $t1, 0x3C($sp)
/* 23A8 */ lw     $at, GOT_ro($gp)
/* 23AC */ lwc1   $f18, %lo(ro_38)($at)
/* 23B0 */ div.s  $f16, $f0, $f18
/* 23B4 */ swc1   $f16, 0x8($s0)
.L23B8:
/* 23B8 */ lw     $t1, 0x3C($sp)
.L23BC:
/* 23BC */ lw     $t3, GOT_gDLL_objfsa($gp)
/* 23C0 */ mtc1   $zero, $f0
/* 23C4 */ lui    $at, 0x4270
/* 23C8 */ mtc1   $at, $f4
/* 23CC */ lw     $a2, 0x68($t1)
/* 23D0 */ lw     $a3, 0x70($t1)
/* 23D4 */ lw     $t3, 0x0($t3)
/* 23D8 */ swc1   $f0, 0x14($sp)
/* 23DC */ swc1   $f0, 0x10($sp)
/* 23E0 */ swc1   $f4, 0x18($sp)
/* 23E4 */ lw     $t4, 0x0($t3)
/* 23E8 */ or     $a0, $s1, $zero
/* 23EC */ lw     $a1, 0x4C($sp)
/* 23F0 */ lw     $t9, 0x1C($t4)  # gDLL_objfsa[6]
/* 23F4 */ jalr   $t9
/* 23F8 */ nop
/* 23FC */ lwc1   $f0, 0x10($s0)
/* 2400 */ mtc1   $zero, $f6
/* 2404 */ lw     $gp, 0x30($sp)
/* 2408 */ lw     $t5, 0x4C($sp)
/* 240C */ c.eq.s $f6, $f0
/* 2410 */ or     $v0, $zero, $zero
/* 2414 */ bc1tl  .L242C
/* 2418 */ lwc1   $f12, 0x14($s0)
/* 241C */ lwc1   $f8, 0x14($s0)
/* 2420 */ b      .L242C
/* 2424 */ div.s  $f12, $f8, $f0
/* 2428 */ lwc1   $f12, 0x14($s0)
.L242C:
/* 242C */ lwc1   $f10, 0x288($t5)
/* 2430 */ lwc1   $f16, 0x284($t5)
/* 2434 */ lw     $at, GOT_ro($gp)
/* 2438 */ mul.s  $f18, $f10, $f12
/* 243C */ lwc1   $f0, %lo(ro_3C)($at)
/* 2440 */ mul.s  $f4, $f16, $f12
/* 2444 */ swc1   $f18, 0x288($t5)
/* 2448 */ swc1   $f4, 0x284($t5)
/* 244C */ lwc1   $f2, 0x98($s1)
/* 2450 */ c.lt.s $f0, $f2
/* 2454 */ nop
/* 2458 */ bc1f   .L2468
/* 245C */ nop
/* 2460 */ sub.s  $f6, $f2, $f0
/* 2464 */ swc1   $f6, 0x98($s1)
.L2468:
/* 2468 */ lw     $ra, 0x34($sp)
/* 246C */ lw     $s0, 0x28($sp)
/* 2470 */ lw     $s1, 0x2C($sp)
/* 2474 */ jr     $ra
/* 2478 */ addiu  $sp, $sp, 0x48

# state 4: goes to state 3 at once
glabel WaterBaddie_stateToPatrol
/* 247C */ sw     $a0, 0x0($sp)
/* 2480 */ sw     $a1, 0x4($sp)
/* 2484 */ sw     $a2, 0x8($sp)
/* 2488 */ addiu  $v0, $zero, 0x4
/* 248C */ jr     $ra
/* 2490 */ nop
/* 2494 */ nop
/* 2498 */ nop
/* 249C */ nop

dll_rodata
ro_0:
    .word 0xC61C3C00  # -9999f
ro_4:
    .word 0x3D99999A  # 0.075f
ro_8:
    .word 0x3ECCCCCD  # 0.4f
ro_C:
    .word 0x3C23D70A  # 0.01f
ro_10:
    .word 0x3F88F5C3  # 1.07f
ro_14:
    .word 0x3F851EB8  # 1.04f
ro_18:
    .word 0xBCCCCCCD  # -0.025f
ro_1C:
    .word 0x3DCCCCCD  # 0.1f
ro_20:
    .word 0x3EB33333  # 0.35f
ro_24:
    .word 0x3C23D70A  # 0.01f
ro_28:
    .word 0x3E19999A  # 0.15f
ro_2C:
    .word 0x3C75C28F  # 0.015f
ro_30:
    .word 0x3ECCCCCD  # 0.4f
ro_34:
    .word 0x38D1B717  # 0.0001f
ro_38:
    .word 0x3F851EB8  # 1.04f
ro_3C:
    .word 0x3C23D70A  # 0.01f

dll_data
data_0:
    .word 0x00000002
    .word 0x00000003
data_8:
    .word 0x053F0540
data_C:
    .word 0x05410542
    .word 0x05430547
    .word 0x053E0000
data_18:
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
    .word 0x00000002
    .word 0x00000002
data_88:
    .word 0xFFFFFFFF
    .word 0xFFFFFFFF
    .word 0xFFFFFFFF
    .word 0xFFFFFFFF
    .word 0xFFFFFFFF
    .word 0xFFFFFFFF
    .word 0xFFFFFFFF
data_A4:
    .word 0x02060167
    .word 0x01650206
data_AC:
    .word 0x02060167
    .word 0x01650206
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000

dll_bss
bss_0: .space 0x10
bss_10: .space 0x18
bss_28: .space 0x8
bss_30: .space 0x4
bss_34: .space 0x4
bss_38: .space 0x4
bss_3C: .space 0x4
bss_40: .space 0x4
bss_44: .space 0xC
