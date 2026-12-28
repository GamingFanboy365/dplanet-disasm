# DLL 217 (id 0x8008): GuardClaw (objects: GuardClaw, SCguardclaw)
# text 0x2E40, rodata 0x80, data 0xD0, bss 0x50
.include "dll.inc"

dll_header 11, 1, 1
dll_ctor   GuardClaw_ctor
dll_dtor   GuardClaw_dtor
dll_export GuardClaw_setup  # 0
dll_export GuardClaw_control  # 1
dll_export GuardClaw_update  # 2
dll_export GuardClaw_print  # 3
dll_export GuardClaw_free  # 4
dll_export GuardClaw_getModelFlags  # 5
dll_export GuardClaw_getStateSize  # 6
dll_export GuardClaw_getMoveState  # 7
dll_export GuardClaw_receiveOrder  # 8
dll_export GuardClaw_setDrawCallback  # 9
dll_export GuardClaw_setLetPass  # 10
dll_header_end

dll_got
got_import gDLL_baddiecontrol, 0x10
got_import gDLL_objfsa, 0x14
got_import bzero, 0x18
got_import bitTableGet, 0x1C
got_import gDLL_animseq, 0x20
got_import gDLL_hud, 0x24
got_import bitTableSet, 0x28
got_import objDrawModel, 0x2C
got_import gDLL_partpoints, 0x30
got_import objRemoveFromGroup, 0x34
got_import objDelete, 0x38
got_import D_8008C958, 0x3C
got_import gDLL_objcollide, 0x40
got_import objGetSidekick, 0x44
got_func   GuardClaw_receiveOrder, 0x48
got_import objGetPlayer, 0x4C
got_import sqrtf, 0x50
got_import gDLL_amseq2, 0x54
got_import objLookUpdate, 0x58
got_import objBlinkEyes, 0x5C
got_import gDLL_amsfx, 0x60
got_import sinCosF_A, 0x64
got_import sinCosF_B, 0x68
got_import objSetAnim, 0x6C
got_import hitAddExtraObject, 0x70
got_import mathRnd, 0x74
dll_gp_relocs
    .word GuardClaw_initStates
    .word GuardClaw_ctor
    .word GuardClaw_setup
    .word GuardClaw_control
    .word GuardClaw_update
    .word GuardClaw_print
    .word GuardClaw_free
    .word GuardClaw_receiveOrder
    .word GuardClaw_seqCallback
    .word GuardClaw_setState
    .word GuardClaw_updateCommon
    .word GuardClaw_updateGuard
    .word GuardClaw_updateIdle
    .word GuardClaw_moveStateStand
    .word GuardClaw_moveStateIdleA
    .word GuardClaw_moveStateIdleB
    .word GuardClaw_moveStateStepRight
    .word GuardClaw_moveStateStepLeft
    .word GuardClaw_moveStateLeapRight
    .word GuardClaw_moveStateLeapLeft
    .word GuardClaw_moveStateTaunt
    .word GuardClaw_moveStateStrikeLeft
    .word GuardClaw_moveStateStrikeRight
    .word GuardClaw_moveStateStepAside
    .word GuardClaw_moveStateDistractStart
    .word GuardClaw_moveStateDistracted
    .word GuardClaw_moveStateDistractEnd
    .word GuardClaw_stateIdle
    .word GuardClaw_stateGuard
    .word GuardClaw_stateDistracted
    .word GuardClaw_stateLetPass
dll_data_relocs
dll_got_end

dll_text

# fills the tables of 14 move states and 4 logic states
glabel GuardClaw_initStates
/* 0000 */ lui    $gp, 0x0
/* 0004 */ ori    $gp, $gp, 0x0
/* 0008 */ nop
/* 000C */ lw     $v0, GOT_bss($gp)
/* 0010 */ lw     $v1, GOT_bss($gp)
/* 0014 */ addiu  $v0, $v0, %lo(bss_0)
/* 0018 */ addiu  $v1, $v1, %lo(bss_38)
/* 001C */ lw     $t6, GOT_text($gp)
/* 0020 */ lw     $t7, GOT_text($gp)
/* 0024 */ lw     $t8, GOT_text($gp)
/* 0028 */ lw     $t9, GOT_text($gp)
/* 002C */ lw     $t0, GOT_text($gp)
/* 0030 */ lw     $t1, GOT_text($gp)
/* 0034 */ lw     $t2, GOT_text($gp)
/* 0038 */ lw     $t3, GOT_text($gp)
/* 003C */ addiu  $t6, $t6, %lo(GuardClaw_moveStateStand)
/* 0040 */ addiu  $t7, $t7, %lo(GuardClaw_moveStateIdleA)
/* 0044 */ addiu  $t8, $t8, %lo(GuardClaw_moveStateIdleB)
/* 0048 */ addiu  $t9, $t9, %lo(GuardClaw_moveStateStepRight)
/* 004C */ addiu  $t0, $t0, %lo(GuardClaw_moveStateStepLeft)
/* 0050 */ addiu  $t1, $t1, %lo(GuardClaw_moveStateLeapRight)
/* 0054 */ addiu  $t2, $t2, %lo(GuardClaw_moveStateLeapLeft)
/* 0058 */ addiu  $t3, $t3, %lo(GuardClaw_moveStateTaunt)
/* 005C */ sw     $t6, 0x0($v0)
/* 0060 */ sw     $t7, 0x4($v0)
/* 0064 */ sw     $t8, 0x8($v0)
/* 0068 */ sw     $t9, 0xC($v0)
/* 006C */ sw     $t0, 0x10($v0)
/* 0070 */ sw     $t1, 0x14($v0)
/* 0074 */ sw     $t2, 0x18($v0)
/* 0078 */ sw     $t3, 0x1C($v0)
/* 007C */ lw     $t4, GOT_text($gp)
/* 0080 */ lw     $t5, GOT_text($gp)
/* 0084 */ lw     $t6, GOT_text($gp)
/* 0088 */ lw     $t7, GOT_text($gp)
/* 008C */ lw     $t8, GOT_text($gp)
/* 0090 */ lw     $t9, GOT_text($gp)
/* 0094 */ lw     $t0, GOT_text($gp)
/* 0098 */ lw     $t1, GOT_text($gp)
/* 009C */ lw     $t2, GOT_text($gp)
/* 00A0 */ lw     $t3, GOT_text($gp)
/* 00A4 */ addiu  $t4, $t4, %lo(GuardClaw_moveStateStrikeLeft)
/* 00A8 */ addiu  $t5, $t5, %lo(GuardClaw_moveStateStrikeRight)
/* 00AC */ addiu  $t6, $t6, %lo(GuardClaw_moveStateStepAside)
/* 00B0 */ addiu  $t7, $t7, %lo(GuardClaw_moveStateDistractStart)
/* 00B4 */ addiu  $t8, $t8, %lo(GuardClaw_moveStateDistracted)
/* 00B8 */ addiu  $t9, $t9, %lo(GuardClaw_moveStateDistractEnd)
/* 00BC */ addiu  $t0, $t0, %lo(GuardClaw_stateIdle)
/* 00C0 */ addiu  $t1, $t1, %lo(GuardClaw_stateGuard)
/* 00C4 */ addiu  $t2, $t2, %lo(GuardClaw_stateDistracted)
/* 00C8 */ addiu  $t3, $t3, %lo(GuardClaw_stateLetPass)
/* 00CC */ sw     $t4, 0x20($v0)
/* 00D0 */ sw     $t5, 0x24($v0)
/* 00D4 */ sw     $t6, 0x28($v0)
/* 00D8 */ sw     $t7, 0x2C($v0)
/* 00DC */ sw     $t8, 0x30($v0)
/* 00E0 */ sw     $t9, 0x34($v0)
/* 00E4 */ sw     $t0, 0x0($v1)
/* 00E8 */ sw     $t1, 0x4($v1)
/* 00EC */ sw     $t2, 0x8($v1)
/* 00F0 */ sw     $t3, 0xC($v1)
/* 00F4 */ jr     $ra
/* 00F8 */ nop

glabel GuardClaw_ctor
/* 00FC */ lui    $gp, 0x0
/* 0100 */ ori    $gp, $gp, 0x0
/* 0104 */ nop
/* 0108 */ addiu  $sp, $sp, -0x20
/* 010C */ sw     $ra, 0x1C($sp)
/* 0110 */ sw     $gp, 0x18($sp)
/* 0114 */ sw     $a0, 0x20($sp)
/* 0118 */ lw     $t9, GOT_text($gp)
/* 011C */ addiu  $t9, $t9, %lo(GuardClaw_initStates)
/* 0120 */ jalr   $t9
/* 0124 */ nop
/* 0128 */ lw     $gp, 0x18($sp)
/* 012C */ lw     $ra, 0x1C($sp)
/* 0130 */ addiu  $sp, $sp, 0x20
/* 0134 */ jr     $ra
/* 0138 */ nop

glabel GuardClaw_dtor
/* 013C */ sw     $a0, 0x0($sp)
/* 0140 */ jr     $ra
/* 0144 */ nop

# export 0
glabel GuardClaw_setup
/* 0148 */ lui    $gp, 0x0
/* 014C */ ori    $gp, $gp, 0x0
/* 0150 */ nop
/* 0154 */ addiu  $sp, $sp, -0x40
/* 0158 */ sw     $s0, 0x28($sp)
/* 015C */ or     $s0, $a0, $zero
/* 0160 */ sw     $ra, 0x34($sp)
/* 0164 */ sw     $gp, 0x30($sp)
/* 0168 */ sw     $s1, 0x2C($sp)
/* 016C */ lw     $s1, 0xB8($s0)
/* 0170 */ beqz   $a2, .L17C
/* 0174 */ addiu  $v0, $zero, 0x6
/* 0178 */ addiu  $v0, $zero, 0x7
.L17C:
/* 017C */ lbu    $t6, 0x2B($a1)
/* 0180 */ addiu  $t0, $zero, 0x4
/* 0184 */ addiu  $t1, $zero, 0x102
/* 0188 */ andi   $t7, $t6, 0x20
/* 018C */ bnez   $t7, .L19C
/* 0190 */ lui    $at, 0x41A0
/* 0194 */ ori    $t8, $v0, 0x8
/* 0198 */ andi   $v0, $t8, 0xFF
.L19C:
/* 019C */ lw     $t2, GOT_gDLL_baddiecontrol($gp)
/* 01A0 */ mtc1   $at, $f4
/* 01A4 */ sw     $t0, 0x10($sp)
/* 01A8 */ lw     $t2, 0x0($t2)
/* 01AC */ sw     $t1, 0x14($sp)
/* 01B0 */ sw     $v0, 0x18($sp)
/* 01B4 */ sw     $a1, 0x44($sp)
/* 01B8 */ swc1   $f4, 0x1C($sp)
/* 01BC */ lw     $t3, 0x0($t2)
/* 01C0 */ or     $a0, $s0, $zero
/* 01C4 */ or     $a2, $s1, $zero
/* 01C8 */ lw     $t9, 0x58($t3)  # gDLL_baddiecontrol[21]
/* 01CC */ addiu  $a3, $zero, 0xE
/* 01D0 */ jalr   $t9
/* 01D4 */ nop
/* 01D8 */ lw     $gp, 0x30($sp)
/* 01DC */ or     $a0, $s0, $zero
/* 01E0 */ or     $a1, $s1, $zero
/* 01E4 */ lw     $t4, GOT_text($gp)
/* 01E8 */ lw     $t5, GOT_gDLL_objfsa($gp)
/* 01EC */ or     $a2, $zero, $zero
/* 01F0 */ addiu  $t4, $t4, %lo(GuardClaw_seqCallback)
/* 01F4 */ sw     $t4, 0xBC($s0)
/* 01F8 */ sh     $zero, 0x268($s1)
/* 01FC */ lw     $t5, 0x0($t5)
/* 0200 */ lw     $t6, 0x0($t5)
/* 0204 */ lw     $t9, 0x14($t6)  # gDLL_objfsa[4]
/* 0208 */ jalr   $t9
/* 020C */ nop
/* 0210 */ lw     $gp, 0x30($sp)
/* 0214 */ sh     $zero, 0x3B6($s1)
/* 0218 */ lw     $a0, 0x3F4($s1)
/* 021C */ lw     $t9, GOT_bzero($gp)
/* 0220 */ addiu  $a1, $zero, 0x18
/* 0224 */ sw     $a0, 0x38($sp)
/* 0228 */ jalr   $t9
/* 022C */ nop
/* 0230 */ lw     $t7, 0x44($sp)
/* 0234 */ lw     $a2, 0x38($sp)
/* 0238 */ lw     $gp, 0x30($sp)
/* 023C */ lb     $t8, 0x28($t7)
/* 0240 */ addiu  $at, $zero, 0x281
/* 0244 */ sb     $t8, 0xC($a2)
/* 0248 */ lh     $t0, 0x46($s0)
/* 024C */ bnel   $t0, $at, .L280
/* 0250 */ lbu    $t1, 0xAF($s0)
/* 0254 */ lw     $t9, GOT_bitTableGet($gp)
/* 0258 */ addiu  $a0, $zero, 0x2B9
/* 025C */ sw     $a2, 0x38($sp)
/* 0260 */ jalr   $t9
/* 0264 */ nop
/* 0268 */ lw     $gp, 0x30($sp)
/* 026C */ beqz   $v0, .L288
/* 0270 */ lw     $a2, 0x38($sp)
/* 0274 */ b      .L288
/* 0278 */ sh     $zero, 0x3E2($s1)
/* 027C */ lbu    $t1, 0xAF($s0)
.L280:
/* 0280 */ ori    $t2, $t1, 0x8
/* 0284 */ sb     $t2, 0xAF($s0)
.L288:
/* 0288 */ sw     $zero, 0x0($a2)
/* 028C */ lw     $ra, 0x34($sp)
/* 0290 */ lw     $s0, 0x28($sp)
/* 0294 */ lw     $s1, 0x2C($sp)
/* 0298 */ jr     $ra
/* 029C */ addiu  $sp, $sp, 0x40

# export 1
glabel GuardClaw_control
/* 02A0 */ lui    $gp, 0x0
/* 02A4 */ ori    $gp, $gp, 0x0
/* 02A8 */ nop
/* 02AC */ addiu  $sp, $sp, -0x28
/* 02B0 */ sw     $s0, 0x18($sp)
/* 02B4 */ or     $s0, $a0, $zero
/* 02B8 */ sw     $ra, 0x24($sp)
/* 02BC */ sw     $gp, 0x20($sp)
/* 02C0 */ sw     $s1, 0x1C($sp)
/* 02C4 */ lw     $t6, 0xDC($s0)
/* 02C8 */ lw     $s1, 0xB8($s0)
/* 02CC */ lw     $v0, 0x4C($s0)
/* 02D0 */ bnel   $t6, $zero, .L540
/* 02D4 */ lw     $ra, 0x24($sp)
/* 02D8 */ lw     $t7, 0xE0($s0)
/* 02DC */ bnel   $t7, $zero, .L334
/* 02E0 */ lhu    $t1, 0x3B2($s1)
/* 02E4 */ lwc1   $f4, 0x8($v0)
/* 02E8 */ lw     $t8, GOT_gDLL_animseq($gp)
/* 02EC */ or     $a1, $s0, $zero
/* 02F0 */ swc1   $f4, 0xC($s0)
/* 02F4 */ lwc1   $f6, 0xC($v0)
/* 02F8 */ addiu  $a2, $zero, -0x1
/* 02FC */ swc1   $f6, 0x10($s0)
/* 0300 */ lwc1   $f8, 0x10($v0)
/* 0304 */ swc1   $f8, 0x14($s0)
/* 0308 */ lw     $t8, 0x0($t8)
/* 030C */ lb     $a0, 0x2E($v0)
/* 0310 */ lw     $t9, 0x0($t8)
/* 0314 */ lw     $t9, 0x48($t9)  # gDLL_animseq[17]
/* 0318 */ jalr   $t9
/* 031C */ nop
/* 0320 */ lw     $gp, 0x20($sp)
/* 0324 */ addiu  $t0, $zero, 0x1
/* 0328 */ b      .L53C
/* 032C */ sw     $t0, 0xE0($s0)
/* 0330 */ lhu    $t1, 0x3B2($s1)
.L334:
/* 0334 */ or     $a0, $s0, $zero
/* 0338 */ andi   $t2, $t1, 0x2
/* 033C */ beql   $t2, $zero, .L370
/* 0340 */ lh     $t5, 0x46($s0)
/* 0344 */ lw     $t9, GOT_text($gp)
/* 0348 */ or     $a1, $s1, $zero
/* 034C */ or     $a2, $s1, $zero
/* 0350 */ addiu  $t9, $t9, %lo(GuardClaw_setState)
/* 0354 */ jalr   $t9
/* 0358 */ or     $a3, $zero, $zero
/* 035C */ lhu    $t3, 0x3B2($s1)
/* 0360 */ lw     $gp, 0x20($sp)
/* 0364 */ andi   $t4, $t3, 0xFFFD
/* 0368 */ sh     $t4, 0x3B2($s1)
/* 036C */ lh     $t5, 0x46($s0)
.L370:
/* 0370 */ addiu  $at, $zero, 0x281
/* 0374 */ bne    $t5, $at, .L46C
/* 0378 */ nop
/* 037C */ lbu    $t6, 0xAF($s0)
/* 0380 */ addiu  $a0, $zero, 0x2B8
/* 0384 */ andi   $t7, $t6, 0xFFF7
/* 0388 */ sb     $t7, 0xAF($s0)
/* 038C */ lw     $t9, GOT_bitTableGet($gp)
/* 0390 */ jalr   $t9
/* 0394 */ nop
/* 0398 */ beqz   $v0, .L3B0
/* 039C */ lw     $gp, 0x20($sp)
/* 03A0 */ lbu    $t8, 0xAF($s0)
/* 03A4 */ andi   $t9, $t8, 0xFFEF
/* 03A8 */ b      .L3BC
/* 03AC */ sb     $t9, 0xAF($s0)
.L3B0:
/* 03B0 */ lbu    $t0, 0xAF($s0)
/* 03B4 */ ori    $t1, $t0, 0x10
/* 03B8 */ sb     $t1, 0xAF($s0)
.L3BC:
/* 03BC */ lbu    $t2, 0xAF($s0)
/* 03C0 */ andi   $t3, $t2, 0x1
/* 03C4 */ beqz   $t3, .L46C
/* 03C8 */ nop
/* 03CC */ lw     $t4, GOT_gDLL_hud($gp)
/* 03D0 */ addiu  $a0, $zero, 0x2B8
/* 03D4 */ lw     $t4, 0x0($t4)
/* 03D8 */ lw     $t5, 0x0($t4)
/* 03DC */ lw     $t9, 0x20($t5)  # gDLL_hud[7]
/* 03E0 */ jalr   $t9
/* 03E4 */ nop
/* 03E8 */ beqz   $v0, .L438
/* 03EC */ lw     $gp, 0x20($sp)
/* 03F0 */ lw     $t6, GOT_gDLL_animseq($gp)
/* 03F4 */ addiu  $a0, $zero, 0x1
/* 03F8 */ or     $a1, $s0, $zero
/* 03FC */ lw     $t6, 0x0($t6)
/* 0400 */ addiu  $a2, $zero, -0x1
/* 0404 */ lw     $t7, 0x0($t6)
/* 0408 */ lw     $t9, 0x48($t7)  # gDLL_animseq[17]
/* 040C */ jalr   $t9
/* 0410 */ nop
/* 0414 */ lw     $gp, 0x20($sp)
/* 0418 */ addiu  $a0, $zero, 0x2B9
/* 041C */ addiu  $a1, $zero, 0x1
/* 0420 */ lw     $t9, GOT_bitTableSet($gp)
/* 0424 */ jalr   $t9
/* 0428 */ nop
/* 042C */ lw     $gp, 0x20($sp)
/* 0430 */ b      .L46C
/* 0434 */ sh     $zero, 0x3E2($s1)
.L438:
/* 0438 */ lbu    $t8, 0xAF($s0)
/* 043C */ lw     $t1, GOT_gDLL_animseq($gp)
/* 0440 */ or     $a0, $zero, $zero
/* 0444 */ andi   $t0, $t8, 0xFFFE
/* 0448 */ sb     $t0, 0xAF($s0)
/* 044C */ lw     $t1, 0x0($t1)
/* 0450 */ or     $a1, $s0, $zero
/* 0454 */ addiu  $a2, $zero, -0x1
/* 0458 */ lw     $t2, 0x0($t1)
/* 045C */ lw     $t9, 0x48($t2)  # gDLL_animseq[17]
/* 0460 */ jalr   $t9
/* 0464 */ nop
/* 0468 */ lw     $gp, 0x20($sp)
.L46C:
/* 046C */ lw     $t3, GOT_gDLL_baddiecontrol($gp)
/* 0470 */ or     $a0, $s0, $zero
/* 0474 */ or     $a1, $s1, $zero
/* 0478 */ lw     $t3, 0x0($t3)
/* 047C */ addiu  $a2, $zero, 0x1
/* 0480 */ lw     $t4, 0x0($t3)
/* 0484 */ lw     $t9, 0x30($t4)  # gDLL_baddiecontrol[11]
/* 0488 */ jalr   $t9
/* 048C */ nop
/* 0490 */ bnez   $v0, .L4A0
/* 0494 */ lw     $gp, 0x20($sp)
/* 0498 */ b      .L53C
/* 049C */ sh     $zero, 0x3B6($s1)
.L4A0:
/* 04A0 */ lw     $t9, GOT_text($gp)
/* 04A4 */ or     $a0, $s0, $zero
/* 04A8 */ or     $a1, $s1, $zero
/* 04AC */ addiu  $t9, $t9, %lo(GuardClaw_updateCommon)
/* 04B0 */ jalr   $t9
/* 04B4 */ or     $a2, $s1, $zero
/* 04B8 */ lhu    $t5, 0x3E2($s1)
/* 04BC */ lw     $gp, 0x20($sp)
/* 04C0 */ lwc1   $f10, 0x2B8($s1)
/* 04C4 */ mtc1   $t5, $f16
/* 04C8 */ lui    $at, 0x4F80
/* 04CC */ bgez   $t5, .L4E0
/* 04D0 */ cvt.s.w $f18, $f16
/* 04D4 */ mtc1   $at, $f4
/* 04D8 */ nop
/* 04DC */ add.s  $f18, $f18, $f4
.L4E0:
/* 04E0 */ c.lt.s $f10, $f18
/* 04E4 */ nop
/* 04E8 */ bc1t   .L500
/* 04EC */ nop
/* 04F0 */ lbu    $t6, 0x3B0($s1)
/* 04F4 */ andi   $t7, $t6, 0x10
/* 04F8 */ beqz   $t7, .L520
/* 04FC */ nop
.L500:
/* 0500 */ lw     $t9, GOT_text($gp)
/* 0504 */ or     $a0, $s0, $zero
/* 0508 */ or     $a1, $s1, $zero
/* 050C */ addiu  $t9, $t9, %lo(GuardClaw_updateGuard)
/* 0510 */ jalr   $t9
/* 0514 */ or     $a2, $s1, $zero
/* 0518 */ b      .L53C
/* 051C */ lw     $gp, 0x20($sp)
.L520:
/* 0520 */ lw     $t9, GOT_text($gp)
/* 0524 */ or     $a0, $s0, $zero
/* 0528 */ or     $a1, $s1, $zero
/* 052C */ addiu  $t9, $t9, %lo(GuardClaw_updateIdle)
/* 0530 */ jalr   $t9
/* 0534 */ or     $a2, $s1, $zero
/* 0538 */ lw     $gp, 0x20($sp)
.L53C:
/* 053C */ lw     $ra, 0x24($sp)
.L540:
/* 0540 */ lw     $s0, 0x18($sp)
/* 0544 */ lw     $s1, 0x1C($sp)
/* 0548 */ jr     $ra
/* 054C */ addiu  $sp, $sp, 0x28

# export 2
glabel GuardClaw_update
/* 0550 */ lui    $gp, 0x0
/* 0554 */ ori    $gp, $gp, 0x0
/* 0558 */ nop
/* 055C */ addiu  $sp, $sp, -0x20
/* 0560 */ sw     $ra, 0x1C($sp)
/* 0564 */ sw     $gp, 0x18($sp)
/* 0568 */ lw     $t6, GOT_gDLL_objfsa($gp)
/* 056C */ lw     $a2, GOT_bss($gp)
/* 0570 */ lw     $a1, 0xB8($a0)
/* 0574 */ lw     $t6, 0x0($t6)
/* 0578 */ addiu  $a2, $a2, %lo(bss_0)
/* 057C */ lw     $t7, 0x0($t6)
/* 0580 */ lw     $t9, 0xC($t7)  # gDLL_objfsa[2]
/* 0584 */ jalr   $t9
/* 0588 */ nop
/* 058C */ lw     $gp, 0x18($sp)
/* 0590 */ lw     $ra, 0x1C($sp)
/* 0594 */ addiu  $sp, $sp, 0x20
/* 0598 */ jr     $ra
/* 059C */ nop

# export 3
glabel GuardClaw_print
/* 05A0 */ lui    $gp, 0x0
/* 05A4 */ ori    $gp, $gp, 0x0
/* 05A8 */ nop
/* 05AC */ addiu  $sp, $sp, -0x40
/* 05B0 */ sw     $s0, 0x20($sp)
/* 05B4 */ or     $s0, $a0, $zero
/* 05B8 */ sw     $ra, 0x2C($sp)
/* 05BC */ sw     $gp, 0x28($sp)
/* 05C0 */ sw     $s1, 0x24($sp)
/* 05C4 */ sw     $a1, 0x44($sp)
/* 05C8 */ sw     $a2, 0x48($sp)
/* 05CC */ sw     $a3, 0x4C($sp)
/* 05D0 */ lb     $t6, 0x57($sp)
/* 05D4 */ lw     $v0, 0xB8($s0)
/* 05D8 */ or     $a0, $s0, $zero
/* 05DC */ beqz   $t6, .L6F4
/* 05E0 */ lw     $a1, 0x44($sp)
/* 05E4 */ lw     $t9, GOT_objDrawModel($gp)
/* 05E8 */ lui    $at, 0x3F80
/* 05EC */ mtc1   $at, $f4
/* 05F0 */ lw     $t7, 0x50($sp)
/* 05F4 */ lw     $s1, 0x3F4($v0)
/* 05F8 */ sw     $v0, 0x3C($sp)
/* 05FC */ lw     $a2, 0x48($sp)
/* 0600 */ lw     $a3, 0x4C($sp)
/* 0604 */ swc1   $f4, 0x14($sp)
/* 0608 */ jalr   $t9
/* 060C */ sw     $t7, 0x10($sp)
/* 0610 */ lw     $v0, 0x3C($sp)
/* 0614 */ lw     $gp, 0x28($sp)
/* 0618 */ lhu    $v1, 0x3B2($v0)
/* 061C */ andi   $t8, $v1, 0x60
/* 0620 */ beql   $t8, $zero, .L6C8
/* 0624 */ lw     $v0, 0x0($s1)
/* 0628 */ andi   $t9, $v1, 0x20
/* 062C */ beqz   $t9, .L69C
/* 0630 */ nop
/* 0634 */ lw     $t0, GOT_gDLL_partpoints($gp)
/* 0638 */ addiu  $a2, $s1, 0x10
/* 063C */ sw     $a2, 0x30($sp)
/* 0640 */ lw     $t0, 0x0($t0)
/* 0644 */ sw     $v0, 0x3C($sp)
/* 0648 */ or     $a0, $s0, $zero
/* 064C */ lw     $t1, 0x0($t0)
/* 0650 */ addiu  $a1, $zero, 0x330
/* 0654 */ lw     $t9, 0xC($t1)  # gDLL_partpoints[2]
/* 0658 */ jalr   $t9
/* 065C */ nop
/* 0660 */ lw     $gp, 0x28($sp)
/* 0664 */ lw     $a2, 0x30($sp)
/* 0668 */ or     $a0, $s0, $zero
/* 066C */ lw     $t2, GOT_gDLL_partpoints($gp)
/* 0670 */ addiu  $a1, $zero, 0x330
/* 0674 */ lw     $t2, 0x0($t2)
/* 0678 */ lw     $t3, 0x0($t2)
/* 067C */ lw     $t9, 0xC($t3)  # gDLL_partpoints[2]
/* 0680 */ jalr   $t9
/* 0684 */ nop
/* 0688 */ lw     $v0, 0x3C($sp)
/* 068C */ lw     $gp, 0x28($sp)
/* 0690 */ lhu    $t4, 0x3B2($v0)
/* 0694 */ andi   $t5, $t4, 0xFFDF
/* 0698 */ sh     $t5, 0x3B2($v0)
.L69C:
/* 069C */ lw     $t6, GOT_gDLL_partpoints($gp)
/* 06A0 */ or     $a0, $s0, $zero
/* 06A4 */ addiu  $a1, $zero, 0x32F
/* 06A8 */ lw     $t6, 0x0($t6)
/* 06AC */ addiu  $a2, $s1, 0x10
/* 06B0 */ lw     $t7, 0x0($t6)
/* 06B4 */ lw     $t9, 0xC($t7)  # gDLL_partpoints[2]
/* 06B8 */ jalr   $t9
/* 06BC */ nop
/* 06C0 */ lw     $gp, 0x28($sp)
/* 06C4 */ lw     $v0, 0x0($s1)
.L6C8:
/* 06C8 */ lw     $a0, 0x44($sp)
/* 06CC */ lw     $a1, 0x48($sp)
/* 06D0 */ beqz   $v0, .L6F4
/* 06D4 */ lw     $a2, 0x4C($sp)
/* 06D8 */ lw     $t8, 0x4($s1)
/* 06DC */ sw     $s0, 0x14($sp)
/* 06E0 */ lw     $a3, 0x50($sp)
/* 06E4 */ or     $t9, $v0, $zero
/* 06E8 */ jalr   $v0
/* 06EC */ sw     $t8, 0x10($sp)
/* 06F0 */ lw     $gp, 0x28($sp)
.L6F4:
/* 06F4 */ lw     $ra, 0x2C($sp)
/* 06F8 */ lw     $s0, 0x20($sp)
/* 06FC */ lw     $s1, 0x24($sp)
/* 0700 */ jr     $ra
/* 0704 */ addiu  $sp, $sp, 0x40

# export 4
glabel GuardClaw_free
/* 0708 */ lui    $gp, 0x0
/* 070C */ ori    $gp, $gp, 0x0
/* 0710 */ nop
/* 0714 */ addiu  $sp, $sp, -0x28
/* 0718 */ sw     $ra, 0x1C($sp)
/* 071C */ sw     $gp, 0x18($sp)
/* 0720 */ sw     $a1, 0x2C($sp)
/* 0724 */ or     $a3, $a0, $zero
/* 0728 */ lw     $t9, GOT_objRemoveFromGroup($gp)
/* 072C */ lw     $t6, 0xB8($a3)
/* 0730 */ sw     $a3, 0x28($sp)
/* 0734 */ or     $a0, $a3, $zero
/* 0738 */ addiu  $a1, $zero, 0x4
/* 073C */ jalr   $t9
/* 0740 */ sw     $t6, 0x24($sp)
/* 0744 */ lw     $a3, 0x28($sp)
/* 0748 */ lw     $gp, 0x18($sp)
/* 074C */ lw     $a0, 0xC8($a3)
/* 0750 */ beqz   $a0, .L774
/* 0754 */ nop
/* 0758 */ lw     $t9, GOT_objDelete($gp)
/* 075C */ sw     $a3, 0x28($sp)
/* 0760 */ jalr   $t9
/* 0764 */ nop
/* 0768 */ lw     $a3, 0x28($sp)
/* 076C */ lw     $gp, 0x18($sp)
/* 0770 */ sw     $zero, 0xC8($a3)
.L774:
/* 0774 */ lw     $t7, GOT_gDLL_baddiecontrol($gp)
/* 0778 */ or     $a0, $a3, $zero
/* 077C */ lw     $a1, 0x24($sp)
/* 0780 */ lw     $t7, 0x0($t7)
/* 0784 */ addiu  $a2, $zero, 0x20
/* 0788 */ lw     $t8, 0x0($t7)
/* 078C */ lw     $t9, 0x40($t8)  # gDLL_baddiecontrol[15]
/* 0790 */ jalr   $t9
/* 0794 */ nop
/* 0798 */ lw     $gp, 0x18($sp)
/* 079C */ lw     $ra, 0x1C($sp)
/* 07A0 */ addiu  $sp, $sp, 0x28
/* 07A4 */ jr     $ra
/* 07A8 */ nop

# export 5
glabel GuardClaw_getModelFlags
/* 07AC */ sw     $a0, 0x0($sp)
/* 07B0 */ addiu  $v0, $zero, 0x4B
/* 07B4 */ jr     $ra
/* 07B8 */ nop

# export 6
glabel GuardClaw_getStateSize
/* 07BC */ sw     $a0, 0x0($sp)
/* 07C0 */ sw     $a1, 0x4($sp)
/* 07C4 */ addiu  $v0, $zero, 0x414
/* 07C8 */ jr     $ra
/* 07CC */ nop

# returns the number of the move state
# export 7
glabel GuardClaw_getMoveState
/* 07D0 */ lw     $v1, 0xB8($a0)
/* 07D4 */ lh     $v0, 0x26C($v1)
/* 07D8 */ jr     $ra
/* 07DC */ nop

# order 0x80 = distracted, 0x81 = distraction over (move state 13), 0x82 = life 0
# export 8
glabel GuardClaw_receiveOrder
/* 07E0 */ lui    $gp, 0x0
/* 07E4 */ ori    $gp, $gp, 0x0
/* 07E8 */ nop
/* 07EC */ addiu  $sp, $sp, -0x20
/* 07F0 */ sw     $a1, 0x24($sp)
/* 07F4 */ andi   $t6, $a1, 0xFF
/* 07F8 */ or     $a1, $t6, $zero
/* 07FC */ sw     $ra, 0x1C($sp)
/* 0800 */ sw     $gp, 0x18($sp)
/* 0804 */ addiu  $at, $zero, 0x80
/* 0808 */ beq    $a1, $at, .L82C
/* 080C */ lw     $a3, 0xB8($a0)
/* 0810 */ addiu  $at, $zero, 0x81
/* 0814 */ beq    $a1, $at, .L844
/* 0818 */ addiu  $at, $zero, 0x82
/* 081C */ beq    $a1, $at, .L83C
/* 0820 */ nop
/* 0824 */ b      .L878
/* 0828 */ lw     $ra, 0x1C($sp)
.L82C:
/* 082C */ lbu    $t7, 0x3B0($a3)
/* 0830 */ ori    $t8, $t7, 0x80
/* 0834 */ b      .L874
/* 0838 */ sb     $t8, 0x3B0($a3)
.L83C:
/* 083C */ b      .L874
/* 0840 */ sb     $zero, 0x348($a3)
.L844:
/* 0844 */ lbu    $t9, 0x3B0($a3)
/* 0848 */ lw     $t1, GOT_gDLL_objfsa($gp)
/* 084C */ or     $a1, $a3, $zero
/* 0850 */ andi   $t0, $t9, 0xFF7F
/* 0854 */ sb     $t0, 0x3B0($a3)
/* 0858 */ lw     $t1, 0x0($t1)
/* 085C */ addiu  $a2, $zero, 0xD
/* 0860 */ lw     $t2, 0x0($t1)
/* 0864 */ lw     $t9, 0x14($t2)  # gDLL_objfsa[4]
/* 0868 */ jalr   $t9
/* 086C */ nop
/* 0870 */ lw     $gp, 0x18($sp)
.L874:
/* 0874 */ lw     $ra, 0x1C($sp)
.L878:
/* 0878 */ addiu  $sp, $sp, 0x20
/* 087C */ jr     $ra
/* 0880 */ nop

# sets or clears flag 0x10, with which it steps aside and stays there
# export 10
glabel GuardClaw_setLetPass
/* 0884 */ beqz   $a1, .L89C
/* 0888 */ lw     $v0, 0xB8($a0)
/* 088C */ lbu    $t6, 0x3B0($v0)
/* 0890 */ ori    $t7, $t6, 0x10
/* 0894 */ jr     $ra
/* 0898 */ sb     $t7, 0x3B0($v0)
.L89C:
/* 089C */ lbu    $t8, 0x3B0($v0)
/* 08A0 */ addiu  $at, $zero, -0x11
/* 08A4 */ and    $t9, $t8, $at
/* 08A8 */ sb     $t9, 0x3B0($v0)
/* 08AC */ jr     $ra
/* 08B0 */ nop

# at 0xBC of the object: runs in sequences, reads events 1 and 2, guards or walks to its place
glabel GuardClaw_seqCallback
/* 08B4 */ lui    $gp, 0x0
/* 08B8 */ ori    $gp, $gp, 0x0
/* 08BC */ nop
/* 08C0 */ addiu  $sp, $sp, -0x38
/* 08C4 */ sw     $s2, 0x24($sp)
/* 08C8 */ sw     $s0, 0x1C($sp)
/* 08CC */ or     $s0, $a2, $zero
/* 08D0 */ or     $s2, $a0, $zero
/* 08D4 */ sw     $ra, 0x2C($sp)
/* 08D8 */ sw     $gp, 0x28($sp)
/* 08DC */ sw     $s1, 0x20($sp)
/* 08E0 */ sw     $a1, 0x3C($sp)
/* 08E4 */ sw     $a3, 0x44($sp)
/* 08E8 */ lw     $t6, 0x4C($s2)
/* 08EC */ sw     $t6, 0x34($sp)
/* 08F0 */ lw     $t7, 0xDC($s2)
/* 08F4 */ lw     $s1, 0xB8($s2)
/* 08F8 */ beql   $t7, $zero, .L90C
/* 08FC */ lw     $a1, 0x3F4($s1)
/* 0900 */ b      .LC1C
/* 0904 */ or     $v0, $zero, $zero
/* 0908 */ lw     $a1, 0x3F4($s1)
.L90C:
/* 090C */ mtc1   $zero, $f2
/* 0910 */ or     $a0, $s0, $zero
/* 0914 */ lwc1   $f0, 0x10($a1)
/* 0918 */ addiu  $t0, $zero, 0x1
/* 091C */ c.lt.s $f2, $f0
/* 0920 */ nop
/* 0924 */ bc1fl  .L97C
/* 0928 */ lbu    $v1, 0x98($s0)
/* 092C */ lw     $at, GOT_D_8008C958($gp)
/* 0930 */ lwc1   $f4, 0x0($at)
/* 0934 */ lw     $at, GOT_ro($gp)
/* 0938 */ lwc1   $f6, %lo(ro_28)($at)
/* 093C */ lui    $at, 0x4000
/* 0940 */ mtc1   $at, $f16
/* 0944 */ mul.s  $f8, $f4, $f6
/* 0948 */ add.s  $f10, $f0, $f8
/* 094C */ swc1   $f10, 0x10($a1)
/* 0950 */ lwc1   $f18, 0x10($a1)
/* 0954 */ c.lt.s $f16, $f18
/* 0958 */ nop
/* 095C */ bc1fl  .L97C
/* 0960 */ lbu    $v1, 0x98($s0)
/* 0964 */ swc1   $f2, 0x10($a1)
/* 0968 */ lhu    $t8, 0x3B2($s1)
/* 096C */ addiu  $at, $zero, -0x61
/* 0970 */ and    $t9, $t8, $at
/* 0974 */ sh     $t9, 0x3B2($s1)
/* 0978 */ lbu    $v1, 0x98($s0)
.L97C:
/* 097C */ lui    $at, 0x3F80
/* 0980 */ blezl  $v1, .L9E8
/* 0984 */ lh     $v0, 0xB4($s2)
/* 0988 */ mtc1   $at, $f0
/* 098C */ addiu  $a3, $zero, 0x2
/* 0990 */ lbu    $v0, 0x8E($a0)
.L994:
/* 0994 */ addiu  $a0, $a0, 0x1
/* 0998 */ beql   $v0, $t0, .L9B4
/* 099C */ sb     $zero, 0x348($s1)
/* 09A0 */ beql   $v0, $a3, .L9C4
/* 09A4 */ swc1   $f0, 0x10($a1)
/* 09A8 */ b      .L9D8
/* 09AC */ addu   $v0, $v1, $s0
/* 09B0 */ sb     $zero, 0x348($s1)
.L9B4:
/* 09B4 */ lbu    $v1, 0x98($s0)
/* 09B8 */ b      .L9D8
/* 09BC */ addu   $v0, $v1, $s0
/* 09C0 */ swc1   $f0, 0x10($a1)
.L9C4:
/* 09C4 */ lhu    $t1, 0x3B2($s1)
/* 09C8 */ ori    $t2, $t1, 0x60
/* 09CC */ sh     $t2, 0x3B2($s1)
/* 09D0 */ lbu    $v1, 0x98($s0)
/* 09D4 */ addu   $v0, $v1, $s0
.L9D8:
/* 09D8 */ sltu   $at, $a0, $v0
/* 09DC */ bnel   $at, $zero, .L994
/* 09E0 */ lbu    $v0, 0x8E($a0)
/* 09E4 */ lh     $v0, 0xB4($s2)
.L9E8:
/* 09E8 */ addiu  $at, $zero, -0x1
/* 09EC */ beql   $v0, $at, .LBF4
/* 09F0 */ addiu  $at, $zero, -0x1
/* 09F4 */ lw     $t3, GOT_gDLL_baddiecontrol($gp)
/* 09F8 */ or     $a0, $s2, $zero
/* 09FC */ or     $a1, $s1, $zero
/* 0A00 */ lw     $t3, 0x0($t3)
/* 0A04 */ addiu  $a2, $zero, 0x1
/* 0A08 */ lw     $t4, 0x0($t3)
/* 0A0C */ lw     $t9, 0x30($t4)  # gDLL_baddiecontrol[11]
/* 0A10 */ jalr   $t9
/* 0A14 */ nop
/* 0A18 */ bnez   $v0, .LA28
/* 0A1C */ lw     $gp, 0x28($sp)
/* 0A20 */ b      .LC1C
/* 0A24 */ addiu  $v0, $zero, 0x1
.LA28:
/* 0A28 */ lw     $t9, GOT_text($gp)
/* 0A2C */ or     $a0, $s2, $zero
/* 0A30 */ or     $a1, $s1, $zero
/* 0A34 */ addiu  $t9, $t9, %lo(GuardClaw_updateCommon)
/* 0A38 */ jalr   $t9
/* 0A3C */ or     $a2, $s1, $zero
/* 0A40 */ lh     $a0, 0x3A0($s1)
/* 0A44 */ addiu  $at, $zero, -0x1
/* 0A48 */ lw     $gp, 0x28($sp)
/* 0A4C */ addiu  $a3, $zero, 0x2
/* 0A50 */ beq    $a0, $at, .LAAC
/* 0A54 */ addiu  $t0, $zero, 0x1
/* 0A58 */ lw     $t9, GOT_bitTableGet($gp)
/* 0A5C */ jalr   $t9
/* 0A60 */ nop
/* 0A64 */ lw     $gp, 0x28($sp)
/* 0A68 */ addiu  $a3, $zero, 0x2
/* 0A6C */ beqz   $v0, .LAAC
/* 0A70 */ addiu  $t0, $zero, 0x1
/* 0A74 */ lw     $t6, GOT_gDLL_animseq($gp)
/* 0A78 */ lw     $t5, 0x34($sp)
/* 0A7C */ or     $a0, $s0, $zero
/* 0A80 */ lw     $t6, 0x0($t6)
/* 0A84 */ lh     $a1, 0x2C($t5)
/* 0A88 */ lw     $t7, 0x0($t6)
/* 0A8C */ lw     $t9, 0x58($t7)  # gDLL_animseq[21]
/* 0A90 */ jalr   $t9
/* 0A94 */ nop
/* 0A98 */ lw     $gp, 0x28($sp)
/* 0A9C */ addiu  $t8, $zero, -0x1
/* 0AA0 */ addiu  $a3, $zero, 0x2
/* 0AA4 */ addiu  $t0, $zero, 0x1
/* 0AA8 */ sh     $t8, 0x3A0($s1)
.LAAC:
/* 0AAC */ lbu    $v0, 0x3B4($s1)
/* 0AB0 */ addiu  $t3, $zero, -0x1
/* 0AB4 */ or     $a0, $s2, $zero
/* 0AB8 */ beqz   $v0, .LBC8
/* 0ABC */ or     $a1, $s1, $zero
/* 0AC0 */ beq    $v0, $t0, .LB54
/* 0AC4 */ nop
/* 0AC8 */ bne    $v0, $a3, .LBC8
/* 0ACC */ or     $a2, $s1, $zero
/* 0AD0 */ lw     $t9, GOT_text($gp)
/* 0AD4 */ sh     $zero, 0x7A($s0)
/* 0AD8 */ or     $a0, $s2, $zero
/* 0ADC */ addiu  $t9, $t9, %lo(GuardClaw_updateGuard)
/* 0AE0 */ jalr   $t9
/* 0AE4 */ or     $a1, $s1, $zero
/* 0AE8 */ lbu    $t1, 0x3B4($s1)
/* 0AEC */ lui    $at, 0x3F80
/* 0AF0 */ mtc1   $at, $f0
/* 0AF4 */ addiu  $t0, $zero, 0x1
/* 0AF8 */ bne    $t0, $t1, .LB4C
/* 0AFC */ lw     $gp, 0x28($sp)
/* 0B00 */ lw     $t4, GOT_gDLL_objfsa($gp)
/* 0B04 */ lw     $t2, GOT_bss($gp)
/* 0B08 */ lw     $t3, GOT_bss($gp)
/* 0B0C */ sh     $zero, 0x268($s1)
/* 0B10 */ lw     $t4, 0x0($t4)
/* 0B14 */ addiu  $t2, $t2, %lo(bss_0)
/* 0B18 */ addiu  $t3, $t3, %lo(bss_38)
/* 0B1C */ sw     $t3, 0x14($sp)
/* 0B20 */ sw     $t2, 0x10($sp)
/* 0B24 */ lw     $t5, 0x0($t4)
/* 0B28 */ mfc1   $a2, $f0
/* 0B2C */ mfc1   $a3, $f0
/* 0B30 */ lw     $t9, 0x8($t5)  # gDLL_objfsa[1]
/* 0B34 */ or     $a0, $s2, $zero
/* 0B38 */ or     $a1, $s1, $zero
/* 0B3C */ jalr   $t9
/* 0B40 */ nop
/* 0B44 */ lw     $gp, 0x28($sp)
/* 0B48 */ sb     $zero, 0x62($s0)
.LB4C:
/* 0B4C */ b      .LBF0
/* 0B50 */ lh     $v0, 0xB4($s2)
.LB54:
/* 0B54 */ lw     $t7, GOT_gDLL_baddiecontrol($gp)
/* 0B58 */ lw     $t6, GOT_bss($gp)
/* 0B5C */ sw     $zero, 0x14($sp)
/* 0B60 */ lw     $t7, 0x0($t7)
/* 0B64 */ addiu  $t6, $t6, %lo(bss_38)
/* 0B68 */ sw     $t6, 0x10($sp)
/* 0B6C */ lw     $t8, 0x0($t7)
/* 0B70 */ lw     $a3, GOT_bss($gp)
/* 0B74 */ or     $a0, $s2, $zero
/* 0B78 */ lw     $t9, 0x34($t8)  # gDLL_baddiecontrol[12]
/* 0B7C */ or     $a1, $s0, $zero
/* 0B80 */ or     $a2, $s1, $zero
/* 0B84 */ jalr   $t9
/* 0B88 */ addiu  $a3, $a3, %lo(bss_0)
/* 0B8C */ beqz   $v0, .LBC0
/* 0B90 */ lw     $gp, 0x28($sp)
/* 0B94 */ lw     $t1, GOT_gDLL_baddiecontrol($gp)
/* 0B98 */ or     $a0, $s2, $zero
/* 0B9C */ or     $a1, $s1, $zero
/* 0BA0 */ lw     $t1, 0x0($t1)
/* 0BA4 */ addiu  $a2, $zero, 0x0
/* 0BA8 */ addiu  $a3, $zero, -0x1
/* 0BAC */ lw     $t2, 0x0($t1)
/* 0BB0 */ lw     $t9, 0x2C($t2)  # gDLL_baddiecontrol[10]
/* 0BB4 */ jalr   $t9
/* 0BB8 */ nop
/* 0BBC */ lw     $gp, 0x28($sp)
.LBC0:
/* 0BC0 */ b      .LBF0
/* 0BC4 */ lh     $v0, 0xB4($s2)
.LBC8:
/* 0BC8 */ sh     $t3, 0x7A($s0)
/* 0BCC */ lh     $t4, 0x7A($s0)
/* 0BD0 */ lw     $t9, GOT_text($gp)
/* 0BD4 */ or     $a2, $s1, $zero
/* 0BD8 */ andi   $t5, $t4, 0xFFBF
/* 0BDC */ addiu  $t9, $t9, %lo(GuardClaw_updateIdle)
/* 0BE0 */ jalr   $t9
/* 0BE4 */ sh     $t5, 0x7A($s0)
/* 0BE8 */ lw     $gp, 0x28($sp)
/* 0BEC */ lh     $v0, 0xB4($s2)
.LBF0:
/* 0BF0 */ addiu  $at, $zero, -0x1
.LBF4:
/* 0BF4 */ bnel   $v0, $at, .LC14
/* 0BF8 */ lbu    $v0, 0x3B4($s1)
/* 0BFC */ lhu    $t6, 0x3B2($s1)
/* 0C00 */ or     $v0, $zero, $zero
/* 0C04 */ ori    $t7, $t6, 0x2
/* 0C08 */ b      .LC1C
/* 0C0C */ sh     $t7, 0x3B2($s1)
/* 0C10 */ lbu    $v0, 0x3B4($s1)
.LC14:
/* 0C14 */ sltu   $t8, $zero, $v0
/* 0C18 */ or     $v0, $t8, $zero
.LC1C:
/* 0C1C */ lw     $ra, 0x2C($sp)
/* 0C20 */ lw     $s0, 0x1C($sp)
/* 0C24 */ lw     $s1, 0x20($sp)
/* 0C28 */ lw     $s2, 0x24($sp)
/* 0C2C */ jr     $ra
/* 0C30 */ addiu  $sp, $sp, 0x38

# sets the logic state 0-3 with its collision flag, target flag and game bit
glabel GuardClaw_setState
/* 0C34 */ lui    $gp, 0x0
/* 0C38 */ ori    $gp, $gp, 0x0
/* 0C3C */ nop
/* 0C40 */ addiu  $sp, $sp, -0x28
/* 0C44 */ sw     $s2, 0x1C($sp)
/* 0C48 */ sw     $s1, 0x18($sp)
/* 0C4C */ sw     $s0, 0x14($sp)
/* 0C50 */ or     $s0, $a2, $zero
/* 0C54 */ or     $s1, $a0, $zero
/* 0C58 */ or     $s2, $a1, $zero
/* 0C5C */ sw     $ra, 0x24($sp)
/* 0C60 */ sw     $gp, 0x20($sp)
/* 0C64 */ bnez   $a3, .LC9C
/* 0C68 */ addiu  $v0, $zero, 0x1
/* 0C6C */ sb     $zero, 0x25B($s0)
/* 0C70 */ sh     $zero, 0x268($s0)
/* 0C74 */ lbu    $t6, 0xAF($s1)
/* 0C78 */ or     $a1, $zero, $zero
/* 0C7C */ ori    $t7, $t6, 0x8
/* 0C80 */ sb     $t7, 0xAF($s1)
/* 0C84 */ lw     $t9, GOT_bitTableSet($gp)
/* 0C88 */ lh     $a0, 0x39E($s2)
/* 0C8C */ jalr   $t9
/* 0C90 */ nop
/* 0C94 */ b      .LD38
/* 0C98 */ lw     $gp, 0x20($sp)
.LC9C:
/* 0C9C */ bne    $a3, $v0, .LCD4
/* 0CA0 */ addiu  $v1, $zero, 0x2
/* 0CA4 */ sb     $v0, 0x25B($s0)
/* 0CA8 */ sh     $v0, 0x268($s0)
/* 0CAC */ lbu    $t8, 0xAF($s1)
/* 0CB0 */ addiu  $a1, $zero, 0x1
/* 0CB4 */ andi   $t9, $t8, 0xFFF7
/* 0CB8 */ sb     $t9, 0xAF($s1)
/* 0CBC */ lw     $t9, GOT_bitTableSet($gp)
/* 0CC0 */ lh     $a0, 0x39E($s2)
/* 0CC4 */ jalr   $t9
/* 0CC8 */ nop
/* 0CCC */ b      .LD38
/* 0CD0 */ lw     $gp, 0x20($sp)
.LCD4:
/* 0CD4 */ bne    $a3, $v1, .LD0C
/* 0CD8 */ addiu  $t2, $zero, 0x3
/* 0CDC */ sb     $v0, 0x25B($s0)
/* 0CE0 */ sh     $v1, 0x268($s0)
/* 0CE4 */ lbu    $t0, 0xAF($s1)
/* 0CE8 */ addiu  $a1, $zero, 0x1
/* 0CEC */ ori    $t1, $t0, 0x8
/* 0CF0 */ sb     $t1, 0xAF($s1)
/* 0CF4 */ lw     $t9, GOT_bitTableSet($gp)
/* 0CF8 */ lh     $a0, 0x39E($s2)
/* 0CFC */ jalr   $t9
/* 0D00 */ nop
/* 0D04 */ b      .LD38
/* 0D08 */ lw     $gp, 0x20($sp)
.LD0C:
/* 0D0C */ sb     $v0, 0x25B($s0)
/* 0D10 */ sh     $t2, 0x268($s0)
/* 0D14 */ lbu    $t3, 0xAF($s1)
/* 0D18 */ addiu  $a1, $zero, 0x1
/* 0D1C */ ori    $t4, $t3, 0x8
/* 0D20 */ sb     $t4, 0xAF($s1)
/* 0D24 */ lw     $t9, GOT_bitTableSet($gp)
/* 0D28 */ lh     $a0, 0x39E($s2)
/* 0D2C */ jalr   $t9
/* 0D30 */ nop
/* 0D34 */ lw     $gp, 0x20($sp)
.LD38:
/* 0D38 */ mtc1   $zero, $f0
/* 0D3C */ lw     $t5, GOT_gDLL_objcollide($gp)
/* 0D40 */ or     $a0, $s1, $zero
/* 0D44 */ swc1   $f0, 0x278($s0)
/* 0D48 */ swc1   $f0, 0x27C($s0)
/* 0D4C */ lw     $t5, 0x0($t5)
/* 0D50 */ addiu  $a1, $s2, 0x4
/* 0D54 */ lw     $t6, 0x0($t5)
/* 0D58 */ lw     $t9, 0x20($t6)  # gDLL_objcollide[7]
/* 0D5C */ jalr   $t9
/* 0D60 */ nop
/* 0D64 */ lw     $gp, 0x20($sp)
/* 0D68 */ lw     $ra, 0x24($sp)
/* 0D6C */ lw     $s0, 0x14($sp)
/* 0D70 */ lw     $s1, 0x18($sp)
/* 0D74 */ lw     $s2, 0x1C($sp)
/* 0D78 */ jr     $ra
/* 0D7C */ addiu  $sp, $sp, 0x28

# every frame: messages, distraction by Tricky or Kyte, target, distance to its post, music, head and eyes
glabel GuardClaw_updateCommon
/* 0D80 */ lui    $gp, 0x0
/* 0D84 */ ori    $gp, $gp, 0x0
/* 0D88 */ nop
/* 0D8C */ addiu  $sp, $sp, -0x60
/* 0D90 */ sw     $s1, 0x2C($sp)
/* 0D94 */ sw     $s0, 0x28($sp)
/* 0D98 */ or     $s0, $a1, $zero
/* 0D9C */ or     $s1, $a2, $zero
/* 0DA0 */ sw     $ra, 0x34($sp)
/* 0DA4 */ sw     $gp, 0x30($sp)
/* 0DA8 */ lw     $t6, 0x3F4($s0)
/* 0DAC */ lw     $t9, GOT_gDLL_baddiecontrol($gp)
/* 0DB0 */ addiu  $t8, $s0, 0x3B4
/* 0DB4 */ sw     $t6, 0x5C($sp)
/* 0DB8 */ lw     $t7, 0x4C($a0)
/* 0DBC */ lw     $t9, 0x0($t9)
/* 0DC0 */ or     $a1, $s1, $zero
/* 0DC4 */ sw     $t7, 0x58($sp)
/* 0DC8 */ lh     $a3, 0x39E($s0)
/* 0DCC */ sw     $a0, 0x60($sp)
/* 0DD0 */ sw     $zero, 0x1C($sp)
/* 0DD4 */ sw     $zero, 0x18($sp)
/* 0DD8 */ sw     $zero, 0x14($sp)
/* 0DDC */ sw     $t8, 0x10($sp)
/* 0DE0 */ lw     $t0, 0x0($t9)
/* 0DE4 */ addiu  $a2, $s0, 0x34C
/* 0DE8 */ lw     $t9, 0x54($t0)  # gDLL_baddiecontrol[20]
/* 0DEC */ jalr   $t9
/* 0DF0 */ nop
/* 0DF4 */ lw     $gp, 0x30($sp)
/* 0DF8 */ lw     $t9, GOT_objGetSidekick($gp)
/* 0DFC */ jalr   $t9
/* 0E00 */ nop
/* 0E04 */ lw     $gp, 0x30($sp)
/* 0E08 */ beqz   $v0, .LE30
/* 0E0C */ or     $a0, $v0, $zero
/* 0E10 */ lw     $t1, 0x68($v0)
/* 0E14 */ lw     $t2, 0x0($t1)
/* 0E18 */ lw     $t9, 0x64($t2)
/* 0E1C */ jalr   $t9
/* 0E20 */ nop
/* 0E24 */ lw     $gp, 0x30($sp)
/* 0E28 */ b      .LE34
/* 0E2C */ andi   $v1, $v0, 0xFF
.LE30:
/* 0E30 */ or     $v1, $zero, $zero
.LE34:
/* 0E34 */ beqz   $v1, .LE68
/* 0E38 */ lw     $t3, 0x5C($sp)
/* 0E3C */ lbu    $t4, 0xD($t3)
/* 0E40 */ bnez   $t4, .LE68
/* 0E44 */ nop
/* 0E48 */ lw     $t9, GOT_GuardClaw_receiveOrder($gp)
/* 0E4C */ lw     $a0, 0x60($sp)
/* 0E50 */ addiu  $a1, $zero, 0x80
/* 0E54 */ jalr   $t9
/* 0E58 */ sb     $v1, 0x4B($sp)
/* 0E5C */ lw     $gp, 0x30($sp)
/* 0E60 */ b      .LE98
/* 0E64 */ lbu    $v1, 0x4B($sp)
.LE68:
/* 0E68 */ bnez   $v1, .LE98
/* 0E6C */ lw     $t5, 0x5C($sp)
/* 0E70 */ lbu    $t6, 0xD($t5)
/* 0E74 */ beql   $t6, $zero, .LE9C
/* 0E78 */ lw     $t7, 0x5C($sp)
/* 0E7C */ lw     $t9, GOT_GuardClaw_receiveOrder($gp)
/* 0E80 */ lw     $a0, 0x60($sp)
/* 0E84 */ addiu  $a1, $zero, 0x81
/* 0E88 */ jalr   $t9
/* 0E8C */ sb     $v1, 0x4B($sp)
/* 0E90 */ lw     $gp, 0x30($sp)
/* 0E94 */ lbu    $v1, 0x4B($sp)
.LE98:
/* 0E98 */ lw     $t7, 0x5C($sp)
.LE9C:
/* 0E9C */ sb     $v1, 0xD($t7)
/* 0EA0 */ lbu    $t8, 0x3B0($s0)
/* 0EA4 */ andi   $t0, $t8, 0xFFBF
/* 0EA8 */ sb     $t0, 0x3B0($s0)
/* 0EAC */ lw     $t9, GOT_objGetPlayer($gp)
/* 0EB0 */ jalr   $t9
/* 0EB4 */ nop
/* 0EB8 */ lw     $t1, 0x68($v0)
/* 0EBC */ lw     $gp, 0x30($sp)
/* 0EC0 */ or     $a0, $v0, $zero
/* 0EC4 */ lw     $t2, 0x0($t1)
/* 0EC8 */ lw     $t9, 0xCC($t2)
/* 0ECC */ jalr   $t9
/* 0ED0 */ nop
/* 0ED4 */ addiu  $at, $zero, 0x8
/* 0ED8 */ bne    $v0, $at, .LEF0
/* 0EDC */ lw     $gp, 0x30($sp)
/* 0EE0 */ lbu    $t3, 0x3B0($s0)
/* 0EE4 */ ori    $t4, $t3, 0x40
/* 0EE8 */ b      .LF44
/* 0EEC */ sb     $t4, 0x3B0($s0)
.LEF0:
/* 0EF0 */ lbu    $t5, 0x3B0($s0)
/* 0EF4 */ andi   $t6, $t5, 0x80
/* 0EF8 */ beqz   $t6, .LF30
/* 0EFC */ nop
/* 0F00 */ lw     $t9, GOT_objGetSidekick($gp)
/* 0F04 */ jalr   $t9
/* 0F08 */ nop
/* 0F0C */ lw     $gp, 0x30($sp)
/* 0F10 */ bnez   $v0, .LF44
/* 0F14 */ sw     $v0, 0x2C8($s1)
/* 0F18 */ lw     $t9, GOT_objGetPlayer($gp)
/* 0F1C */ jalr   $t9
/* 0F20 */ nop
/* 0F24 */ lw     $gp, 0x30($sp)
/* 0F28 */ b      .LF44
/* 0F2C */ sw     $v0, 0x2C8($s1)
.LF30:
/* 0F30 */ lw     $t9, GOT_objGetPlayer($gp)
/* 0F34 */ jalr   $t9
/* 0F38 */ nop
/* 0F3C */ lw     $gp, 0x30($sp)
/* 0F40 */ sw     $v0, 0x2C8($s1)
.LF44:
/* 0F44 */ lbu    $t7, 0x3B0($s0)
/* 0F48 */ lw     $v0, 0x58($sp)
/* 0F4C */ lw     $t3, 0x60($sp)
/* 0F50 */ andi   $t8, $t7, 0x1
/* 0F54 */ beql   $t8, $zero, .LFA0
/* 0F58 */ lw     $t9, 0x2C8($s1)
/* 0F5C */ lw     $t0, 0x2C8($s1)
/* 0F60 */ lwc1   $f6, 0x8($v0)
/* 0F64 */ lwc1   $f4, 0x18($t0)
/* 0F68 */ sub.s  $f8, $f4, $f6
/* 0F6C */ swc1   $f8, 0x4C($sp)
/* 0F70 */ lw     $t1, 0x2C8($s1)
/* 0F74 */ lwc1   $f16, 0xC($v0)
/* 0F78 */ lwc1   $f10, 0x1C($t1)
/* 0F7C */ sub.s  $f18, $f10, $f16
/* 0F80 */ swc1   $f18, 0x50($sp)
/* 0F84 */ lw     $t2, 0x2C8($s1)
/* 0F88 */ lwc1   $f6, 0x10($v0)
/* 0F8C */ lwc1   $f4, 0x20($t2)
/* 0F90 */ sub.s  $f8, $f4, $f6
/* 0F94 */ b      .LFD8
/* 0F98 */ swc1   $f8, 0x54($sp)
/* 0F9C */ lw     $t9, 0x2C8($s1)
.LFA0:
/* 0FA0 */ lwc1   $f16, 0x18($t3)
/* 0FA4 */ lwc1   $f10, 0x18($t9)
/* 0FA8 */ sub.s  $f18, $f10, $f16
/* 0FAC */ swc1   $f18, 0x4C($sp)
/* 0FB0 */ lw     $t4, 0x2C8($s1)
/* 0FB4 */ lwc1   $f6, 0x1C($t3)
/* 0FB8 */ lwc1   $f4, 0x1C($t4)
/* 0FBC */ sub.s  $f8, $f4, $f6
/* 0FC0 */ swc1   $f8, 0x50($sp)
/* 0FC4 */ lw     $t5, 0x2C8($s1)
/* 0FC8 */ lwc1   $f16, 0x20($t3)
/* 0FCC */ lwc1   $f10, 0x20($t5)
/* 0FD0 */ sub.s  $f18, $f10, $f16
/* 0FD4 */ swc1   $f18, 0x54($sp)
.LFD8:
/* 0FD8 */ lwc1   $f0, 0x4C($sp)
/* 0FDC */ lwc1   $f2, 0x50($sp)
/* 0FE0 */ lwc1   $f14, 0x54($sp)
/* 0FE4 */ mul.s  $f4, $f0, $f0
/* 0FE8 */ lw     $t9, GOT_sqrtf($gp)
/* 0FEC */ mul.s  $f6, $f2, $f2
/* 0FF0 */ add.s  $f8, $f4, $f6
/* 0FF4 */ mul.s  $f10, $f14, $f14
/* 0FF8 */ jalr   $t9
/* 0FFC */ add.s  $f12, $f10, $f8
/* 1000 */ lw     $gp, 0x30($sp)
/* 1004 */ swc1   $f0, 0x2B8($s1)
/* 1008 */ lbu    $t6, 0x3B0($s0)
/* 100C */ andi   $t7, $t6, 0x20
/* 1010 */ bnez   $t7, .L10E0
/* 1014 */ nop
/* 1018 */ lhu    $t8, 0x3E2($s0)
/* 101C */ lui    $at, 0x4F80
/* 1020 */ lw     $t0, 0x5C($sp)
/* 1024 */ mtc1   $t8, $f16
/* 1028 */ lw     $t5, 0x5C($sp)
/* 102C */ bgez   $t8, .L1040
/* 1030 */ cvt.s.w $f0, $f16
/* 1034 */ mtc1   $at, $f18
/* 1038 */ nop
/* 103C */ add.s  $f0, $f0, $f18
.L1040:
/* 1040 */ add.s  $f6, $f0, $f0
/* 1044 */ lwc1   $f4, 0x2B8($s1)
/* 1048 */ c.lt.s $f4, $f6
/* 104C */ nop
/* 1050 */ bc1fl  .L10A4
/* 1054 */ lbu    $t3, 0x14($t5)
/* 1058 */ lbu    $t1, 0x14($t0)
/* 105C */ bnez   $t1, .L10E0
/* 1060 */ nop
/* 1064 */ lw     $t9, GOT_gDLL_amseq2($gp)
/* 1068 */ addiu  $t2, $zero, 0x1
/* 106C */ sb     $t2, 0x14($t0)
/* 1070 */ lw     $t9, 0x0($t9)
/* 1074 */ sw     $zero, 0x10($sp)
/* 1078 */ lw     $a0, 0x60($sp)
/* 107C */ lw     $t4, 0x0($t9)
/* 1080 */ addiu  $a1, $zero, 0x132
/* 1084 */ or     $a2, $zero, $zero
/* 1088 */ lw     $t9, 0x4($t4)  # gDLL_amseq2[0]
/* 108C */ or     $a3, $zero, $zero
/* 1090 */ jalr   $t9
/* 1094 */ nop
/* 1098 */ b      .L10E0
/* 109C */ lw     $gp, 0x30($sp)
/* 10A0 */ lbu    $t3, 0x14($t5)
.L10A4:
/* 10A4 */ beqz   $t3, .L10E0
/* 10A8 */ nop
/* 10AC */ lw     $t6, GOT_gDLL_amseq2($gp)
/* 10B0 */ sb     $zero, 0x14($t5)
/* 10B4 */ lhu    $a1, 0x3A6($s0)
/* 10B8 */ lw     $t6, 0x0($t6)
/* 10BC */ sw     $zero, 0x10($sp)
/* 10C0 */ lw     $a0, 0x60($sp)
/* 10C4 */ lw     $t7, 0x0($t6)
/* 10C8 */ or     $a2, $zero, $zero
/* 10CC */ or     $a3, $zero, $zero
/* 10D0 */ lw     $t9, 0x4($t7)  # gDLL_amseq2[0]
/* 10D4 */ jalr   $t9
/* 10D8 */ nop
/* 10DC */ lw     $gp, 0x30($sp)
.L10E0:
/* 10E0 */ lw     $t9, GOT_objLookUpdate($gp)
/* 10E4 */ addiu  $a1, $s0, 0x3BC
/* 10E8 */ lw     $a2, 0x278($s1)
/* 10EC */ sw     $a1, 0x3C($sp)
/* 10F0 */ jalr   $t9
/* 10F4 */ lw     $a0, 0x60($sp)
/* 10F8 */ lw     $gp, 0x30($sp)
/* 10FC */ lw     $a1, 0x3C($sp)
/* 1100 */ lw     $a0, 0x60($sp)
/* 1104 */ lw     $t9, GOT_objBlinkEyes($gp)
/* 1108 */ jalr   $t9
/* 110C */ nop
/* 1110 */ lw     $gp, 0x30($sp)
/* 1114 */ lw     $ra, 0x34($sp)
/* 1118 */ lw     $s0, 0x28($sp)
/* 111C */ lw     $s1, 0x2C($sp)
/* 1120 */ jr     $ra
/* 1124 */ addiu  $sp, $sp, 0x60

# target in range: picks the logic state by the flags, blocks the way, offers the distract command
glabel GuardClaw_updateGuard
/* 1128 */ lui    $gp, 0x0
/* 112C */ ori    $gp, $gp, 0x0
/* 1130 */ nop
/* 1134 */ addiu  $sp, $sp, -0x60
/* 1138 */ sw     $s2, 0x34($sp)
/* 113C */ sw     $s1, 0x30($sp)
/* 1140 */ sw     $s0, 0x2C($sp)
/* 1144 */ or     $s0, $a0, $zero
/* 1148 */ or     $s1, $a1, $zero
/* 114C */ or     $s2, $a2, $zero
/* 1150 */ sw     $ra, 0x3C($sp)
/* 1154 */ sw     $gp, 0x38($sp)
/* 1158 */ lw     $t6, 0x3F4($s1)
/* 115C */ lw     $t9, GOT_objGetSidekick($gp)
/* 1160 */ sw     $t6, 0x5C($sp)
/* 1164 */ lw     $t7, 0x4C($s0)
/* 1168 */ jalr   $t9
/* 116C */ sw     $t7, 0x58($sp)
/* 1170 */ lw     $gp, 0x38($sp)
/* 1174 */ sw     $v0, 0x54($sp)
/* 1178 */ or     $a0, $s0, $zero
/* 117C */ lw     $t8, GOT_gDLL_baddiecontrol($gp)
/* 1180 */ or     $a1, $s2, $zero
/* 1184 */ addiu  $a2, $zero, 0x0
/* 1188 */ lw     $t8, 0x0($t8)
/* 118C */ addiu  $a3, $zero, -0x1
/* 1190 */ lw     $t9, 0x0($t8)
/* 1194 */ lw     $t9, 0x2C($t9)  # gDLL_baddiecontrol[10]
/* 1198 */ jalr   $t9
/* 119C */ nop
/* 11A0 */ lw     $gp, 0x38($sp)
/* 11A4 */ lh     $a3, 0x39E($s1)
/* 11A8 */ addiu  $v0, $s1, 0x3A8
/* 11AC */ lw     $t3, GOT_gDLL_baddiecontrol($gp)
/* 11B0 */ lw     $t0, GOT_data($gp)
/* 11B4 */ lw     $t1, GOT_data($gp)
/* 11B8 */ lw     $t3, 0x0($t3)
/* 11BC */ addiu  $t2, $zero, 0x1
/* 11C0 */ addiu  $t0, $t0, %lo(data_28)
/* 11C4 */ addiu  $t1, $t1, %lo(data_98)
/* 11C8 */ sw     $t1, 0x14($sp)
/* 11CC */ sw     $t0, 0x10($sp)
/* 11D0 */ sw     $t2, 0x18($sp)
/* 11D4 */ sw     $v0, 0x1C($sp)
/* 11D8 */ sw     $v0, 0x40($sp)
/* 11DC */ sw     $zero, 0x20($sp)
/* 11E0 */ lw     $t4, 0x0($t3)
/* 11E4 */ or     $a0, $s0, $zero
/* 11E8 */ or     $a1, $s2, $zero
/* 11EC */ lw     $t9, 0x50($t4)  # gDLL_baddiecontrol[19]
/* 11F0 */ or     $a2, $zero, $zero
/* 11F4 */ jalr   $t9
/* 11F8 */ nop
/* 11FC */ slti   $at, $v0, 0x2
/* 1200 */ bnez   $at, .L1244
/* 1204 */ lw     $gp, 0x38($sp)
/* 1208 */ lw     $t5, GOT_gDLL_amsfx($gp)
/* 120C */ sw     $zero, 0x10($sp)
/* 1210 */ sw     $zero, 0x14($sp)
/* 1214 */ lw     $t5, 0x0($t5)
/* 1218 */ sw     $zero, 0x18($sp)
/* 121C */ lw     $a1, GOT_data($gp)
/* 1220 */ lw     $t6, 0x0($t5)
/* 1224 */ or     $a0, $s0, $zero
/* 1228 */ addiu  $a2, $zero, 0x7F
/* 122C */ lw     $t9, 0xC($t6)  # gDLL_amsfx[2]
/* 1230 */ lw     $a3, 0x40($sp)
/* 1234 */ lhu    $a1, %lo(data_1C+2)($a1)
/* 1238 */ jalr   $t9
/* 123C */ nop
/* 1240 */ lw     $gp, 0x38($sp)
.L1244:
/* 1244 */ lbu    $v0, 0x3B0($s1)
/* 1248 */ andi   $t7, $v0, 0x50
/* 124C */ beqz   $t7, .L128C
/* 1250 */ andi   $t0, $v0, 0x80
/* 1254 */ lh     $t8, 0x268($s2)
/* 1258 */ addiu  $at, $zero, 0x3
/* 125C */ or     $a0, $s0, $zero
/* 1260 */ beq    $t8, $at, .L1284
/* 1264 */ nop
/* 1268 */ lw     $t9, GOT_text($gp)
/* 126C */ or     $a1, $s1, $zero
/* 1270 */ or     $a2, $s2, $zero
/* 1274 */ addiu  $t9, $t9, %lo(GuardClaw_setState)
/* 1278 */ jalr   $t9
/* 127C */ addiu  $a3, $zero, 0x3
/* 1280 */ lw     $gp, 0x38($sp)
.L1284:
/* 1284 */ b      .L1460
/* 1288 */ sb     $zero, 0x3BC($s1)
.L128C:
/* 128C */ beql   $t0, $zero, .L12D0
/* 1290 */ lh     $t2, 0x268($s2)
/* 1294 */ lh     $t1, 0x268($s2)
/* 1298 */ addiu  $at, $zero, 0x2
/* 129C */ or     $a0, $s0, $zero
/* 12A0 */ beq    $t1, $at, .L12C4
/* 12A4 */ nop
/* 12A8 */ lw     $t9, GOT_text($gp)
/* 12AC */ or     $a1, $s1, $zero
/* 12B0 */ or     $a2, $s2, $zero
/* 12B4 */ addiu  $t9, $t9, %lo(GuardClaw_setState)
/* 12B8 */ jalr   $t9
/* 12BC */ addiu  $a3, $zero, 0x2
/* 12C0 */ lw     $gp, 0x38($sp)
.L12C4:
/* 12C4 */ b      .L1460
/* 12C8 */ sb     $zero, 0x3BC($s1)
/* 12CC */ lh     $t2, 0x268($s2)
.L12D0:
/* 12D0 */ addiu  $at, $zero, 0x1
/* 12D4 */ or     $a0, $s0, $zero
/* 12D8 */ beql   $t2, $at, .L1304
/* 12DC */ andi   $t3, $v0, 0x1
/* 12E0 */ lw     $t9, GOT_text($gp)
/* 12E4 */ or     $a1, $s1, $zero
/* 12E8 */ or     $a2, $s2, $zero
/* 12EC */ addiu  $t9, $t9, %lo(GuardClaw_setState)
/* 12F0 */ jalr   $t9
/* 12F4 */ addiu  $a3, $zero, 0x1
/* 12F8 */ lw     $gp, 0x38($sp)
/* 12FC */ lbu    $v0, 0x3B0($s1)
/* 1300 */ andi   $t3, $v0, 0x1
.L1304:
/* 1304 */ beqz   $t3, .L1380
/* 1308 */ nop
/* 130C */ lw     $t9, GOT_sinCosF_A($gp)
/* 1310 */ lh     $a0, 0x0($s0)
/* 1314 */ jalr   $t9
/* 1318 */ nop
/* 131C */ lw     $t5, 0x5C($sp)
/* 1320 */ lw     $t4, 0x58($sp)
/* 1324 */ lw     $gp, 0x38($sp)
/* 1328 */ lb     $t6, 0xC($t5)
/* 132C */ lwc1   $f4, 0x8($t4)
/* 1330 */ lw     $t9, GOT_sinCosF_B($gp)
/* 1334 */ mtc1   $t6, $f6
/* 1338 */ nop
/* 133C */ cvt.s.w $f8, $f6
/* 1340 */ mul.s  $f10, $f0, $f8
/* 1344 */ sub.s  $f16, $f4, $f10
/* 1348 */ swc1   $f16, 0x4C($sp)
/* 134C */ jalr   $t9
/* 1350 */ lh     $a0, 0x0($s0)
/* 1354 */ lw     $t7, 0x5C($sp)
/* 1358 */ lw     $t9, 0x58($sp)
/* 135C */ lw     $gp, 0x38($sp)
/* 1360 */ lb     $t8, 0xC($t7)
/* 1364 */ lwc1   $f18, 0x10($t9)
/* 1368 */ mtc1   $t8, $f6
/* 136C */ nop
/* 1370 */ cvt.s.w $f8, $f6
/* 1374 */ mul.s  $f4, $f0, $f8
/* 1378 */ b      .L13E8
/* 137C */ sub.s  $f2, $f18, $f4
.L1380:
/* 1380 */ lw     $t9, GOT_sinCosF_A($gp)
/* 1384 */ lh     $a0, 0x0($s0)
/* 1388 */ jalr   $t9
/* 138C */ nop
/* 1390 */ lw     $t0, 0x5C($sp)
/* 1394 */ lwc1   $f10, 0xC($s0)
/* 1398 */ lw     $gp, 0x38($sp)
/* 139C */ lb     $t1, 0xC($t0)
/* 13A0 */ lw     $t9, GOT_sinCosF_B($gp)
/* 13A4 */ mtc1   $t1, $f16
/* 13A8 */ nop
/* 13AC */ cvt.s.w $f6, $f16
/* 13B0 */ mul.s  $f8, $f0, $f6
/* 13B4 */ sub.s  $f18, $f10, $f8
/* 13B8 */ swc1   $f18, 0x4C($sp)
/* 13BC */ jalr   $t9
/* 13C0 */ lh     $a0, 0x0($s0)
/* 13C4 */ lw     $t2, 0x5C($sp)
/* 13C8 */ lwc1   $f4, 0x14($s0)
/* 13CC */ lw     $gp, 0x38($sp)
/* 13D0 */ lb     $t3, 0xC($t2)
/* 13D4 */ mtc1   $t3, $f16
/* 13D8 */ nop
/* 13DC */ cvt.s.w $f6, $f16
/* 13E0 */ mul.s  $f10, $f0, $f6
/* 13E4 */ sub.s  $f2, $f4, $f10
.L13E8:
/* 13E8 */ lw     $t9, GOT_objGetPlayer($gp)
/* 13EC */ swc1   $f2, 0x48($sp)
/* 13F0 */ jalr   $t9
/* 13F4 */ nop
/* 13F8 */ lhu    $t4, 0x3E2($s1)
/* 13FC */ lwc1   $f2, 0x48($sp)
/* 1400 */ lw     $gp, 0x38($sp)
/* 1404 */ mtc1   $t4, $f8
/* 1408 */ mfc1   $a2, $f2
/* 140C */ or     $a0, $s0, $zero
/* 1410 */ lw     $a1, 0x4C($sp)
/* 1414 */ bgez   $t4, .L142C
/* 1418 */ cvt.s.w $f8, $f8
/* 141C */ lui    $at, 0x4F80
/* 1420 */ mtc1   $at, $f18
/* 1424 */ nop
/* 1428 */ add.s  $f8, $f8, $f18
.L142C:
/* 142C */ lw     $t5, GOT_gDLL_baddiecontrol($gp)
/* 1430 */ sw     $v0, 0x10($sp)
/* 1434 */ mfc1   $a3, $f8
/* 1438 */ lw     $t5, 0x0($t5)
/* 143C */ lw     $t6, 0x0($t5)
/* 1440 */ lw     $t9, 0xC($t6)  # gDLL_baddiecontrol[2]
/* 1444 */ jalr   $t9
/* 1448 */ nop
/* 144C */ lw     $t7, 0x5C($sp)
/* 1450 */ lw     $gp, 0x38($sp)
/* 1454 */ addiu  $t8, $zero, 0x1
/* 1458 */ swc1   $f0, 0x8($t7)
/* 145C */ sb     $t8, 0x3BC($s1)
.L1460:
/* 1460 */ lw     $t0, 0x2C8($s2)
/* 1464 */ lw     $t6, GOT_gDLL_objfsa($gp)
/* 1468 */ lw     $t4, GOT_bss($gp)
/* 146C */ lwc1   $f16, 0x18($t0)
/* 1470 */ lw     $t5, GOT_bss($gp)
/* 1474 */ lw     $at, GOT_D_8008C958($gp)
/* 1478 */ swc1   $f16, 0x3C0($s1)
/* 147C */ lw     $t1, 0x2C8($s2)
/* 1480 */ addiu  $t4, $t4, %lo(bss_0)
/* 1484 */ addiu  $t5, $t5, %lo(bss_38)
/* 1488 */ lwc1   $f6, 0x1C($t1)
/* 148C */ or     $a0, $s0, $zero
/* 1490 */ or     $a1, $s2, $zero
/* 1494 */ swc1   $f6, 0x3C4($s1)
/* 1498 */ lw     $t2, 0x2C8($s2)
/* 149C */ lwc1   $f4, 0x20($t2)
/* 14A0 */ swc1   $f4, 0x3C8($s1)
/* 14A4 */ lw     $t3, 0xC0($s0)
/* 14A8 */ sw     $t3, 0x3AC($s1)
/* 14AC */ sw     $zero, 0xC0($s0)
/* 14B0 */ lw     $t6, 0x0($t6)
/* 14B4 */ sw     $t5, 0x14($sp)
/* 14B8 */ sw     $t4, 0x10($sp)
/* 14BC */ lw     $t9, 0x0($t6)
/* 14C0 */ lwc1   $f0, 0x0($at)
/* 14C4 */ lw     $t9, 0x8($t9)  # gDLL_objfsa[1]
/* 14C8 */ mfc1   $a2, $f0
/* 14CC */ mfc1   $a3, $f0
/* 14D0 */ jalr   $t9
/* 14D4 */ nop
/* 14D8 */ lw     $a0, 0x54($sp)
/* 14DC */ lw     $t7, 0x3AC($s1)
/* 14E0 */ lw     $gp, 0x38($sp)
/* 14E4 */ beqz   $a0, .L1508
/* 14E8 */ sw     $t7, 0xC0($s0)
/* 14EC */ lw     $t8, 0x68($a0)
/* 14F0 */ addiu  $a1, $zero, 0x2
/* 14F4 */ lw     $t0, 0x0($t8)
/* 14F8 */ lw     $t9, 0x3C($t0)
/* 14FC */ jalr   $t9
/* 1500 */ nop
/* 1504 */ lw     $gp, 0x38($sp)
.L1508:
/* 1508 */ lw     $ra, 0x3C($sp)
/* 150C */ lw     $s0, 0x2C($sp)
/* 1510 */ lw     $s1, 0x30($sp)
/* 1514 */ lw     $s2, 0x34($sp)
/* 1518 */ jr     $ra
/* 151C */ addiu  $sp, $sp, 0x60

# target out of range: logic state 0, measures how far beside its post it stands
glabel GuardClaw_updateIdle
/* 1520 */ lui    $gp, 0x0
/* 1524 */ ori    $gp, $gp, 0x0
/* 1528 */ nop
/* 152C */ addiu  $sp, $sp, -0x60
/* 1530 */ sw     $s2, 0x34($sp)
/* 1534 */ sw     $s1, 0x30($sp)
/* 1538 */ sw     $s0, 0x2C($sp)
/* 153C */ or     $s0, $a0, $zero
/* 1540 */ or     $s1, $a1, $zero
/* 1544 */ or     $s2, $a2, $zero
/* 1548 */ sw     $ra, 0x3C($sp)
/* 154C */ sw     $gp, 0x38($sp)
/* 1550 */ lw     $t6, 0x3F4($s1)
/* 1554 */ lw     $t8, GOT_gDLL_baddiecontrol($gp)
/* 1558 */ or     $a0, $s0, $zero
/* 155C */ sw     $t6, 0x5C($sp)
/* 1560 */ lw     $t7, 0x4C($s0)
/* 1564 */ lw     $t8, 0x0($t8)
/* 1568 */ or     $a1, $s2, $zero
/* 156C */ sw     $t7, 0x58($sp)
/* 1570 */ lw     $t9, 0x0($t8)
/* 1574 */ addiu  $a2, $zero, 0x0
/* 1578 */ addiu  $a3, $zero, -0x1
/* 157C */ lw     $t9, 0x2C($t9)  # gDLL_baddiecontrol[10]
/* 1580 */ jalr   $t9
/* 1584 */ nop
/* 1588 */ lw     $gp, 0x38($sp)
/* 158C */ lh     $a3, 0x39E($s1)
/* 1590 */ addiu  $v0, $s1, 0x3A8
/* 1594 */ lw     $t3, GOT_gDLL_baddiecontrol($gp)
/* 1598 */ lw     $t0, GOT_data($gp)
/* 159C */ lw     $t1, GOT_data($gp)
/* 15A0 */ lw     $t3, 0x0($t3)
/* 15A4 */ addiu  $t2, $zero, 0x1
/* 15A8 */ addiu  $t0, $t0, %lo(data_28)
/* 15AC */ addiu  $t1, $t1, %lo(data_98)
/* 15B0 */ sw     $t1, 0x14($sp)
/* 15B4 */ sw     $t0, 0x10($sp)
/* 15B8 */ sw     $t2, 0x18($sp)
/* 15BC */ sw     $v0, 0x1C($sp)
/* 15C0 */ sw     $v0, 0x44($sp)
/* 15C4 */ sw     $zero, 0x20($sp)
/* 15C8 */ lw     $t4, 0x0($t3)
/* 15CC */ or     $a0, $s0, $zero
/* 15D0 */ or     $a1, $s2, $zero
/* 15D4 */ lw     $t9, 0x50($t4)  # gDLL_baddiecontrol[19]
/* 15D8 */ or     $a2, $zero, $zero
/* 15DC */ jalr   $t9
/* 15E0 */ nop
/* 15E4 */ slti   $at, $v0, 0x2
/* 15E8 */ bnez   $at, .L162C
/* 15EC */ lw     $gp, 0x38($sp)
/* 15F0 */ lw     $t5, GOT_gDLL_amsfx($gp)
/* 15F4 */ sw     $zero, 0x10($sp)
/* 15F8 */ sw     $zero, 0x14($sp)
/* 15FC */ lw     $t5, 0x0($t5)
/* 1600 */ sw     $zero, 0x18($sp)
/* 1604 */ lw     $a1, GOT_data($gp)
/* 1608 */ lw     $t6, 0x0($t5)
/* 160C */ or     $a0, $s0, $zero
/* 1610 */ addiu  $a2, $zero, 0x7F
/* 1614 */ lw     $t9, 0xC($t6)  # gDLL_amsfx[2]
/* 1618 */ lw     $a3, 0x44($sp)
/* 161C */ lhu    $a1, %lo(data_1C+2)($a1)
/* 1620 */ jalr   $t9
/* 1624 */ nop
/* 1628 */ lw     $gp, 0x38($sp)
.L162C:
/* 162C */ lb     $t7, 0x33A($s2)
/* 1630 */ beql   $t7, $zero, .L1668
/* 1634 */ lh     $a0, 0x0($s0)
/* 1638 */ lh     $t8, 0x268($s2)
/* 163C */ or     $a0, $s0, $zero
/* 1640 */ beql   $t8, $zero, .L1668
/* 1644 */ lh     $a0, 0x0($s0)
/* 1648 */ lw     $t9, GOT_text($gp)
/* 164C */ or     $a1, $s1, $zero
/* 1650 */ or     $a2, $s2, $zero
/* 1654 */ addiu  $t9, $t9, %lo(GuardClaw_setState)
/* 1658 */ jalr   $t9
/* 165C */ or     $a3, $zero, $zero
/* 1660 */ lw     $gp, 0x38($sp)
/* 1664 */ lh     $a0, 0x0($s0)
.L1668:
/* 1668 */ lw     $t9, GOT_sinCosF_A($gp)
/* 166C */ addiu  $a0, $a0, 0x4000
/* 1670 */ sll    $t0, $a0, 16
/* 1674 */ jalr   $t9
/* 1678 */ sra    $a0, $t0, 16
/* 167C */ lw     $gp, 0x38($sp)
/* 1680 */ lh     $a0, 0x0($s0)
/* 1684 */ swc1   $f0, 0x50($sp)
/* 1688 */ lw     $t9, GOT_sinCosF_B($gp)
/* 168C */ addiu  $a0, $a0, 0x4000
/* 1690 */ sll    $t2, $a0, 16
/* 1694 */ jalr   $t9
/* 1698 */ sra    $a0, $t2, 16
/* 169C */ lwc1   $f14, 0x50($sp)
/* 16A0 */ lwc1   $f4, 0xC($s0)
/* 16A4 */ lw     $v0, 0x58($sp)
/* 16A8 */ lwc1   $f8, 0x14($s0)
/* 16AC */ mul.s  $f6, $f4, $f14
/* 16B0 */ lwc1   $f16, 0x8($v0)
/* 16B4 */ lwc1   $f4, 0x10($v0)
/* 16B8 */ mul.s  $f10, $f8, $f0
/* 16BC */ lw     $t4, 0x5C($sp)
/* 16C0 */ lw     $gp, 0x38($sp)
/* 16C4 */ mul.s  $f18, $f16, $f14
/* 16C8 */ or     $a0, $s0, $zero
/* 16CC */ lw     $t7, GOT_gDLL_objfsa($gp)
/* 16D0 */ mul.s  $f8, $f0, $f4
/* 16D4 */ lw     $t6, GOT_bss($gp)
/* 16D8 */ add.s  $f12, $f6, $f10
/* 16DC */ lw     $t9, GOT_bss($gp)
/* 16E0 */ lw     $at, GOT_D_8008C958($gp)
/* 16E4 */ addiu  $t6, $t6, %lo(bss_0)
/* 16E8 */ neg.s  $f12, $f12
/* 16EC */ add.s  $f6, $f18, $f8
/* 16F0 */ addiu  $t9, $t9, %lo(bss_38)
/* 16F4 */ or     $a1, $s2, $zero
/* 16F8 */ add.s  $f10, $f6, $f12
/* 16FC */ neg.s  $f16, $f10
/* 1700 */ swc1   $f16, 0x8($t4)
/* 1704 */ sb     $zero, 0x3BC($s1)
/* 1708 */ lw     $t5, 0xC0($s0)
/* 170C */ sw     $t5, 0x3AC($s1)
/* 1710 */ sw     $zero, 0xC0($s0)
/* 1714 */ lw     $t7, 0x0($t7)
/* 1718 */ sw     $t9, 0x14($sp)
/* 171C */ sw     $t6, 0x10($sp)
/* 1720 */ lw     $t8, 0x0($t7)
/* 1724 */ lwc1   $f2, 0x0($at)
/* 1728 */ lw     $t9, 0x8($t8)  # gDLL_objfsa[1]
/* 172C */ mfc1   $a2, $f2
/* 1730 */ mfc1   $a3, $f2
/* 1734 */ jalr   $t9
/* 1738 */ nop
/* 173C */ lw     $t0, 0x3AC($s1)
/* 1740 */ lw     $gp, 0x38($sp)
/* 1744 */ sw     $t0, 0xC0($s0)
/* 1748 */ lw     $ra, 0x3C($sp)
/* 174C */ lw     $s0, 0x2C($sp)
/* 1750 */ lw     $s1, 0x30($sp)
/* 1754 */ lw     $s2, 0x34($sp)
/* 1758 */ jr     $ra
/* 175C */ addiu  $sp, $sp, 0x60

# move state 0: animation 4, no movement
glabel GuardClaw_moveStateStand
/* 1760 */ lui    $gp, 0x0
/* 1764 */ ori    $gp, $gp, 0x0
/* 1768 */ nop
/* 176C */ addiu  $sp, $sp, -0x20
/* 1770 */ sw     $s0, 0x14($sp)
/* 1774 */ or     $s0, $a1, $zero
/* 1778 */ sw     $ra, 0x1C($sp)
/* 177C */ sw     $gp, 0x18($sp)
/* 1780 */ sw     $a2, 0x28($sp)
/* 1784 */ lb     $t6, 0x272($s0)
/* 1788 */ beqz   $t6, .L17AC
/* 178C */ nop
/* 1790 */ lw     $t9, GOT_objSetAnim($gp)
/* 1794 */ addiu  $a1, $zero, 0x4
/* 1798 */ addiu  $a2, $zero, 0x0
/* 179C */ jalr   $t9
/* 17A0 */ or     $a3, $zero, $zero
/* 17A4 */ lw     $gp, 0x18($sp)
/* 17A8 */ sb     $zero, 0x33A($s0)
.L17AC:
/* 17AC */ lw     $at, GOT_ro($gp)
/* 17B0 */ mtc1   $zero, $f6
/* 17B4 */ mtc1   $zero, $f8
/* 17B8 */ lwc1   $f4, %lo(ro_2C)($at)
/* 17BC */ or     $v0, $zero, $zero
/* 17C0 */ swc1   $f6, 0x278($s0)
/* 17C4 */ swc1   $f4, 0x298($s0)
/* 17C8 */ swc1   $f8, 0x27C($s0)
/* 17CC */ lw     $ra, 0x1C($sp)
/* 17D0 */ lw     $s0, 0x14($sp)
/* 17D4 */ addiu  $sp, $sp, 0x20
/* 17D8 */ jr     $ra
/* 17DC */ nop

# move state 1: animation 5, one of 7 times when idle
glabel GuardClaw_moveStateIdleA
/* 17E0 */ lui    $gp, 0x0
/* 17E4 */ ori    $gp, $gp, 0x0
/* 17E8 */ nop
/* 17EC */ addiu  $sp, $sp, -0x20
/* 17F0 */ sw     $s0, 0x14($sp)
/* 17F4 */ or     $s0, $a1, $zero
/* 17F8 */ sw     $ra, 0x1C($sp)
/* 17FC */ sw     $gp, 0x18($sp)
/* 1800 */ sw     $a2, 0x28($sp)
/* 1804 */ lb     $t6, 0x272($s0)
/* 1808 */ beqz   $t6, .L182C
/* 180C */ nop
/* 1810 */ lw     $t9, GOT_objSetAnim($gp)
/* 1814 */ addiu  $a1, $zero, 0x5
/* 1818 */ addiu  $a2, $zero, 0x0
/* 181C */ jalr   $t9
/* 1820 */ or     $a3, $zero, $zero
/* 1824 */ lw     $gp, 0x18($sp)
/* 1828 */ sb     $zero, 0x33A($s0)
.L182C:
/* 182C */ lw     $at, GOT_ro($gp)
/* 1830 */ mtc1   $zero, $f6
/* 1834 */ mtc1   $zero, $f8
/* 1838 */ lwc1   $f4, %lo(ro_30)($at)
/* 183C */ or     $v0, $zero, $zero
/* 1840 */ swc1   $f6, 0x278($s0)
/* 1844 */ swc1   $f4, 0x298($s0)
/* 1848 */ swc1   $f8, 0x27C($s0)
/* 184C */ lw     $ra, 0x1C($sp)
/* 1850 */ lw     $s0, 0x14($sp)
/* 1854 */ addiu  $sp, $sp, 0x20
/* 1858 */ jr     $ra
/* 185C */ nop

# move state 2: animation 6 with a sound, one of 7 times when idle
glabel GuardClaw_moveStateIdleB
/* 1860 */ lui    $gp, 0x0
/* 1864 */ ori    $gp, $gp, 0x0
/* 1868 */ nop
/* 186C */ addiu  $sp, $sp, -0x28
/* 1870 */ sw     $s0, 0x1C($sp)
/* 1874 */ or     $s0, $a1, $zero
/* 1878 */ sw     $ra, 0x24($sp)
/* 187C */ sw     $gp, 0x20($sp)
/* 1880 */ sw     $a0, 0x28($sp)
/* 1884 */ sw     $a2, 0x30($sp)
/* 1888 */ lb     $t6, 0x272($s0)
/* 188C */ lw     $a0, 0x28($sp)
/* 1890 */ beqz   $t6, .L18B4
/* 1894 */ nop
/* 1898 */ lw     $t9, GOT_objSetAnim($gp)
/* 189C */ addiu  $a1, $zero, 0x6
/* 18A0 */ addiu  $a2, $zero, 0x0
/* 18A4 */ jalr   $t9
/* 18A8 */ or     $a3, $zero, $zero
/* 18AC */ lw     $gp, 0x20($sp)
/* 18B0 */ sb     $zero, 0x33A($s0)
.L18B4:
/* 18B4 */ lw     $t8, GOT_gDLL_objfsa($gp)
/* 18B8 */ lw     $t7, GOT_data($gp)
/* 18BC */ lw     $a0, 0x28($sp)
/* 18C0 */ lw     $t8, 0x0($t8)
/* 18C4 */ addiu  $t7, $t7, %lo(data_C)
/* 18C8 */ sw     $t7, 0x10($sp)
/* 18CC */ lw     $t9, 0x0($t8)
/* 18D0 */ or     $a1, $s0, $zero
/* 18D4 */ or     $a2, $zero, $zero
/* 18D8 */ lw     $t9, 0x34($t9)  # gDLL_objfsa[12]
/* 18DC */ or     $a3, $zero, $zero
/* 18E0 */ jalr   $t9
/* 18E4 */ nop
/* 18E8 */ lw     $gp, 0x20($sp)
/* 18EC */ mtc1   $zero, $f6
/* 18F0 */ mtc1   $zero, $f8
/* 18F4 */ lw     $at, GOT_ro($gp)
/* 18F8 */ or     $v0, $zero, $zero
/* 18FC */ lwc1   $f4, %lo(ro_34)($at)
/* 1900 */ swc1   $f6, 0x278($s0)
/* 1904 */ swc1   $f8, 0x27C($s0)
/* 1908 */ swc1   $f4, 0x298($s0)
/* 190C */ lw     $ra, 0x24($sp)
/* 1910 */ lw     $s0, 0x1C($sp)
/* 1914 */ jr     $ra
/* 1918 */ addiu  $sp, $sp, 0x28

# move state 3: sideways to angle -90, faster the further away its place is
glabel GuardClaw_moveStateStepRight
/* 191C */ lui    $gp, 0x0
/* 1920 */ ori    $gp, $gp, 0x0
/* 1924 */ nop
/* 1928 */ addiu  $sp, $sp, -0x38
/* 192C */ sw     $s1, 0x24($sp)
/* 1930 */ sw     $s0, 0x20($sp)
/* 1934 */ or     $s0, $a1, $zero
/* 1938 */ or     $s1, $a0, $zero
/* 193C */ sw     $ra, 0x2C($sp)
/* 1940 */ sw     $gp, 0x28($sp)
/* 1944 */ sw     $a2, 0x40($sp)
/* 1948 */ lb     $t6, 0x272($s0)
/* 194C */ lw     $v1, 0xB8($s1)
/* 1950 */ or     $a0, $s1, $zero
/* 1954 */ beqz   $t6, .L197C
/* 1958 */ or     $a1, $zero, $zero
/* 195C */ lw     $t9, GOT_objSetAnim($gp)
/* 1960 */ addiu  $a2, $zero, 0x0
/* 1964 */ or     $a3, $zero, $zero
/* 1968 */ jalr   $t9
/* 196C */ sw     $v1, 0x34($sp)
/* 1970 */ lw     $gp, 0x28($sp)
/* 1974 */ lw     $v1, 0x34($sp)
/* 1978 */ sb     $zero, 0x33A($s0)
.L197C:
/* 197C */ lw     $v0, 0x3F4($v1)
/* 1980 */ mtc1   $zero, $f4
/* 1984 */ mtc1   $zero, $f16
/* 1988 */ lwc1   $f2, 0x8($v0)
/* 198C */ lui    $at, 0x44FA
/* 1990 */ c.lt.s $f2, $f4
/* 1994 */ nop
/* 1998 */ bc1fl  .L19B4
/* 199C */ mtc1   $at, $f6
/* 19A0 */ lw     $at, GOT_ro($gp)
/* 19A4 */ lwc1   $f2, %lo(ro_38)($at)
/* 19A8 */ b      .L1A1C
/* 19AC */ swc1   $f2, 0x298($s0)
/* 19B0 */ mtc1   $at, $f6
.L19B4:
/* 19B4 */ mtc1   $zero, $f8
/* 19B8 */ div.s  $f0, $f2, $f6
/* 19BC */ c.lt.s $f0, $f8
/* 19C0 */ nop
/* 19C4 */ bc1fl  .L19DC
/* 19C8 */ swc1   $f0, 0x298($s0)
/* 19CC */ neg.s  $f10, $f0
/* 19D0 */ b      .L19DC
/* 19D4 */ swc1   $f10, 0x298($s0)
/* 19D8 */ swc1   $f0, 0x298($s0)
.L19DC:
/* 19DC */ lw     $at, GOT_ro($gp)
/* 19E0 */ lwc1   $f0, 0x298($s0)
/* 19E4 */ lwc1   $f2, %lo(ro_3C)($at)
/* 19E8 */ c.lt.s $f0, $f2
/* 19EC */ nop
/* 19F0 */ bc1f   .L1A00
/* 19F4 */ nop
/* 19F8 */ b      .L1A1C
/* 19FC */ swc1   $f2, 0x298($s0)
.L1A00:
/* 1A00 */ lw     $at, GOT_ro($gp)
/* 1A04 */ lwc1   $f2, %lo(ro_40)($at)
/* 1A08 */ c.lt.s $f2, $f0
/* 1A0C */ nop
/* 1A10 */ bc1f   .L1A1C
/* 1A14 */ nop
/* 1A18 */ swc1   $f2, 0x298($s0)
.L1A1C:
/* 1A1C */ lw     $t8, GOT_gDLL_objfsa($gp)
/* 1A20 */ lw     $t7, GOT_data($gp)
/* 1A24 */ swc1   $f16, 0x278($s0)
/* 1A28 */ lw     $t8, 0x0($t8)
/* 1A2C */ addiu  $t7, $t7, %lo(data_0)
/* 1A30 */ sw     $t7, 0x10($sp)
/* 1A34 */ lw     $t9, 0x0($t8)
/* 1A38 */ or     $a0, $s1, $zero
/* 1A3C */ or     $a1, $s0, $zero
/* 1A40 */ lw     $t9, 0x34($t9)  # gDLL_objfsa[12]
/* 1A44 */ addiu  $a2, $zero, 0x1
/* 1A48 */ or     $a3, $zero, $zero
/* 1A4C */ jalr   $t9
/* 1A50 */ nop
/* 1A54 */ lw     $gp, 0x28($sp)
/* 1A58 */ or     $a0, $s1, $zero
/* 1A5C */ or     $a1, $s0, $zero
/* 1A60 */ lw     $t1, GOT_gDLL_objfsa($gp)
/* 1A64 */ lw     $t0, GOT_data($gp)
/* 1A68 */ addiu  $a2, $zero, 0x2
/* 1A6C */ lw     $t1, 0x0($t1)
/* 1A70 */ addiu  $t0, $t0, %lo(data_0)
/* 1A74 */ sw     $t0, 0x10($sp)
/* 1A78 */ lw     $t2, 0x0($t1)
/* 1A7C */ addiu  $a3, $zero, 0x1
/* 1A80 */ lw     $t9, 0x34($t2)  # gDLL_objfsa[12]
/* 1A84 */ jalr   $t9
/* 1A88 */ nop
/* 1A8C */ lw     $gp, 0x28($sp)
/* 1A90 */ or     $a0, $s1, $zero
/* 1A94 */ or     $a1, $s0, $zero
/* 1A98 */ lw     $t3, GOT_gDLL_objfsa($gp)
/* 1A9C */ lw     $a2, 0x40($sp)
/* 1AA0 */ addiu  $a3, $zero, 0x2
/* 1AA4 */ lw     $t3, 0x0($t3)
/* 1AA8 */ lw     $t4, 0x0($t3)
/* 1AAC */ lw     $t9, 0x20($t4)  # gDLL_objfsa[7]
/* 1AB0 */ jalr   $t9
/* 1AB4 */ nop
/* 1AB8 */ lw     $gp, 0x28($sp)
/* 1ABC */ or     $v0, $zero, $zero
/* 1AC0 */ lw     $ra, 0x2C($sp)
/* 1AC4 */ lw     $s0, 0x20($sp)
/* 1AC8 */ lw     $s1, 0x24($sp)
/* 1ACC */ jr     $ra
/* 1AD0 */ addiu  $sp, $sp, 0x38

# move state 4: sideways to angle +90, faster the further away its place is
glabel GuardClaw_moveStateStepLeft
/* 1AD4 */ lui    $gp, 0x0
/* 1AD8 */ ori    $gp, $gp, 0x0
/* 1ADC */ nop
/* 1AE0 */ addiu  $sp, $sp, -0x38
/* 1AE4 */ sw     $s1, 0x24($sp)
/* 1AE8 */ sw     $s0, 0x20($sp)
/* 1AEC */ or     $s0, $a1, $zero
/* 1AF0 */ or     $s1, $a0, $zero
/* 1AF4 */ sw     $ra, 0x2C($sp)
/* 1AF8 */ sw     $gp, 0x28($sp)
/* 1AFC */ sw     $a2, 0x40($sp)
/* 1B00 */ lb     $t6, 0x272($s0)
/* 1B04 */ lw     $v1, 0xB8($s1)
/* 1B08 */ or     $a0, $s1, $zero
/* 1B0C */ beqz   $t6, .L1B34
/* 1B10 */ addiu  $a1, $zero, 0x1
/* 1B14 */ lw     $t9, GOT_objSetAnim($gp)
/* 1B18 */ addiu  $a2, $zero, 0x0
/* 1B1C */ or     $a3, $zero, $zero
/* 1B20 */ jalr   $t9
/* 1B24 */ sw     $v1, 0x34($sp)
/* 1B28 */ lw     $gp, 0x28($sp)
/* 1B2C */ lw     $v1, 0x34($sp)
/* 1B30 */ sb     $zero, 0x33A($s0)
.L1B34:
/* 1B34 */ lw     $v0, 0x3F4($v1)
/* 1B38 */ mtc1   $zero, $f4
/* 1B3C */ mtc1   $zero, $f16
/* 1B40 */ lwc1   $f2, 0x8($v0)
/* 1B44 */ lui    $at, 0x44FA
/* 1B48 */ c.lt.s $f4, $f2
/* 1B4C */ nop
/* 1B50 */ bc1fl  .L1B6C
/* 1B54 */ mtc1   $at, $f6
/* 1B58 */ lw     $at, GOT_ro($gp)
/* 1B5C */ lwc1   $f2, %lo(ro_44)($at)
/* 1B60 */ b      .L1BD4
/* 1B64 */ swc1   $f2, 0x298($s0)
/* 1B68 */ mtc1   $at, $f6
.L1B6C:
/* 1B6C */ mtc1   $zero, $f8
/* 1B70 */ div.s  $f0, $f2, $f6
/* 1B74 */ c.lt.s $f0, $f8
/* 1B78 */ nop
/* 1B7C */ bc1fl  .L1B94
/* 1B80 */ swc1   $f0, 0x298($s0)
/* 1B84 */ neg.s  $f10, $f0
/* 1B88 */ b      .L1B94
/* 1B8C */ swc1   $f10, 0x298($s0)
/* 1B90 */ swc1   $f0, 0x298($s0)
.L1B94:
/* 1B94 */ lw     $at, GOT_ro($gp)
/* 1B98 */ lwc1   $f0, 0x298($s0)
/* 1B9C */ lwc1   $f2, %lo(ro_48)($at)
/* 1BA0 */ c.lt.s $f0, $f2
/* 1BA4 */ nop
/* 1BA8 */ bc1f   .L1BB8
/* 1BAC */ nop
/* 1BB0 */ b      .L1BD4
/* 1BB4 */ swc1   $f2, 0x298($s0)
.L1BB8:
/* 1BB8 */ lw     $at, GOT_ro($gp)
/* 1BBC */ lwc1   $f2, %lo(ro_4C)($at)
/* 1BC0 */ c.lt.s $f2, $f0
/* 1BC4 */ nop
/* 1BC8 */ bc1f   .L1BD4
/* 1BCC */ nop
/* 1BD0 */ swc1   $f2, 0x298($s0)
.L1BD4:
/* 1BD4 */ lw     $t8, GOT_gDLL_objfsa($gp)
/* 1BD8 */ lw     $t7, GOT_data($gp)
/* 1BDC */ swc1   $f16, 0x278($s0)
/* 1BE0 */ lw     $t8, 0x0($t8)
/* 1BE4 */ addiu  $t7, $t7, %lo(data_0)
/* 1BE8 */ sw     $t7, 0x10($sp)
/* 1BEC */ lw     $t9, 0x0($t8)
/* 1BF0 */ or     $a0, $s1, $zero
/* 1BF4 */ or     $a1, $s0, $zero
/* 1BF8 */ lw     $t9, 0x34($t9)  # gDLL_objfsa[12]
/* 1BFC */ addiu  $a2, $zero, 0x1
/* 1C00 */ or     $a3, $zero, $zero
/* 1C04 */ jalr   $t9
/* 1C08 */ nop
/* 1C0C */ lw     $gp, 0x28($sp)
/* 1C10 */ or     $a0, $s1, $zero
/* 1C14 */ or     $a1, $s0, $zero
/* 1C18 */ lw     $t1, GOT_gDLL_objfsa($gp)
/* 1C1C */ lw     $t0, GOT_data($gp)
/* 1C20 */ addiu  $a2, $zero, 0x2
/* 1C24 */ lw     $t1, 0x0($t1)
/* 1C28 */ addiu  $t0, $t0, %lo(data_0)
/* 1C2C */ sw     $t0, 0x10($sp)
/* 1C30 */ lw     $t2, 0x0($t1)
/* 1C34 */ addiu  $a3, $zero, 0x1
/* 1C38 */ lw     $t9, 0x34($t2)  # gDLL_objfsa[12]
/* 1C3C */ jalr   $t9
/* 1C40 */ nop
/* 1C44 */ lw     $gp, 0x28($sp)
/* 1C48 */ or     $a0, $s1, $zero
/* 1C4C */ or     $a1, $s0, $zero
/* 1C50 */ lw     $t3, GOT_gDLL_objfsa($gp)
/* 1C54 */ lw     $a2, 0x40($sp)
/* 1C58 */ addiu  $a3, $zero, 0x2
/* 1C5C */ lw     $t3, 0x0($t3)
/* 1C60 */ lw     $t4, 0x0($t3)
/* 1C64 */ lw     $t9, 0x20($t4)  # gDLL_objfsa[7]
/* 1C68 */ jalr   $t9
/* 1C6C */ nop
/* 1C70 */ lw     $gp, 0x28($sp)
/* 1C74 */ or     $v0, $zero, $zero
/* 1C78 */ lw     $ra, 0x2C($sp)
/* 1C7C */ lw     $s0, 0x20($sp)
/* 1C80 */ lw     $s1, 0x24($sp)
/* 1C84 */ jr     $ra
/* 1C88 */ addiu  $sp, $sp, 0x38

# move state 5: long step sideways with attack kind 12, if more than 65 away from its place
glabel GuardClaw_moveStateLeapRight
/* 1C8C */ lui    $gp, 0x0
/* 1C90 */ ori    $gp, $gp, 0x0
/* 1C94 */ nop
/* 1C98 */ addiu  $sp, $sp, -0x30
/* 1C9C */ sw     $s1, 0x24($sp)
/* 1CA0 */ sw     $s0, 0x20($sp)
/* 1CA4 */ or     $s0, $a1, $zero
/* 1CA8 */ or     $s1, $a0, $zero
/* 1CAC */ sw     $ra, 0x2C($sp)
/* 1CB0 */ sw     $gp, 0x28($sp)
/* 1CB4 */ sw     $a2, 0x38($sp)
/* 1CB8 */ lb     $t6, 0x272($s0)
/* 1CBC */ or     $a0, $s1, $zero
/* 1CC0 */ beql   $t6, $zero, .L1CE8
/* 1CC4 */ lw     $t8, 0x54($s1)
/* 1CC8 */ lw     $t9, GOT_objSetAnim($gp)
/* 1CCC */ addiu  $a1, $zero, 0x2
/* 1CD0 */ addiu  $a2, $zero, 0x0
/* 1CD4 */ jalr   $t9
/* 1CD8 */ or     $a3, $zero, $zero
/* 1CDC */ lw     $gp, 0x28($sp)
/* 1CE0 */ sb     $zero, 0x33A($s0)
/* 1CE4 */ lw     $t8, 0x54($s1)
.L1CE8:
/* 1CE8 */ addiu  $t7, $zero, 0xC
/* 1CEC */ addiu  $t9, $zero, 0x1
/* 1CF0 */ sb     $t7, 0x5F($t8)
/* 1CF4 */ lw     $t0, 0x54($s1)
/* 1CF8 */ or     $a0, $s1, $zero
/* 1CFC */ sb     $t9, 0x60($t0)
/* 1D00 */ lw     $t9, GOT_hitAddExtraObject($gp)
/* 1D04 */ jalr   $t9
/* 1D08 */ nop
/* 1D0C */ lw     $gp, 0x28($sp)
/* 1D10 */ mtc1   $zero, $f6
/* 1D14 */ or     $a0, $s1, $zero
/* 1D18 */ lw     $at, GOT_ro($gp)
/* 1D1C */ lw     $t2, GOT_gDLL_objfsa($gp)
/* 1D20 */ lw     $t1, GOT_data($gp)
/* 1D24 */ lwc1   $f4, %lo(ro_50)($at)
/* 1D28 */ swc1   $f6, 0x278($s0)
/* 1D2C */ addiu  $t1, $t1, %lo(data_0)
/* 1D30 */ swc1   $f4, 0x298($s0)
/* 1D34 */ lw     $t2, 0x0($t2)
/* 1D38 */ sw     $t1, 0x10($sp)
/* 1D3C */ or     $a1, $s0, $zero
/* 1D40 */ lw     $t3, 0x0($t2)
/* 1D44 */ addiu  $a2, $zero, 0x1
/* 1D48 */ or     $a3, $zero, $zero
/* 1D4C */ lw     $t9, 0x34($t3)  # gDLL_objfsa[12]
/* 1D50 */ jalr   $t9
/* 1D54 */ nop
/* 1D58 */ lw     $gp, 0x28($sp)
/* 1D5C */ or     $a0, $s1, $zero
/* 1D60 */ or     $a1, $s0, $zero
/* 1D64 */ lw     $t5, GOT_gDLL_objfsa($gp)
/* 1D68 */ lw     $t4, GOT_data($gp)
/* 1D6C */ addiu  $a2, $zero, 0x2
/* 1D70 */ lw     $t5, 0x0($t5)
/* 1D74 */ addiu  $t4, $t4, %lo(data_0)
/* 1D78 */ sw     $t4, 0x10($sp)
/* 1D7C */ lw     $t6, 0x0($t5)
/* 1D80 */ addiu  $a3, $zero, 0x1
/* 1D84 */ lw     $t9, 0x34($t6)  # gDLL_objfsa[12]
/* 1D88 */ jalr   $t9
/* 1D8C */ nop
/* 1D90 */ lw     $gp, 0x28($sp)
/* 1D94 */ or     $a0, $s1, $zero
/* 1D98 */ or     $a1, $s0, $zero
/* 1D9C */ lw     $t7, GOT_gDLL_objfsa($gp)
/* 1DA0 */ lw     $a2, 0x38($sp)
/* 1DA4 */ addiu  $a3, $zero, 0x2
/* 1DA8 */ lw     $t7, 0x0($t7)
/* 1DAC */ lw     $t8, 0x0($t7)
/* 1DB0 */ lw     $t9, 0x20($t8)  # gDLL_objfsa[7]
/* 1DB4 */ jalr   $t9
/* 1DB8 */ nop
/* 1DBC */ lw     $gp, 0x28($sp)
/* 1DC0 */ or     $v0, $zero, $zero
/* 1DC4 */ lw     $ra, 0x2C($sp)
/* 1DC8 */ lw     $s0, 0x20($sp)
/* 1DCC */ lw     $s1, 0x24($sp)
/* 1DD0 */ jr     $ra
/* 1DD4 */ addiu  $sp, $sp, 0x30

# move state 6: long step sideways with attack kind 11, if more than 65 away from its place
glabel GuardClaw_moveStateLeapLeft
/* 1DD8 */ lui    $gp, 0x0
/* 1DDC */ ori    $gp, $gp, 0x0
/* 1DE0 */ nop
/* 1DE4 */ addiu  $sp, $sp, -0x30
/* 1DE8 */ sw     $s1, 0x24($sp)
/* 1DEC */ sw     $s0, 0x20($sp)
/* 1DF0 */ or     $s0, $a1, $zero
/* 1DF4 */ or     $s1, $a0, $zero
/* 1DF8 */ sw     $ra, 0x2C($sp)
/* 1DFC */ sw     $gp, 0x28($sp)
/* 1E00 */ sw     $a2, 0x38($sp)
/* 1E04 */ lb     $t6, 0x272($s0)
/* 1E08 */ or     $a0, $s1, $zero
/* 1E0C */ beql   $t6, $zero, .L1E34
/* 1E10 */ lw     $t8, 0x54($s1)
/* 1E14 */ lw     $t9, GOT_objSetAnim($gp)
/* 1E18 */ addiu  $a1, $zero, 0x3
/* 1E1C */ addiu  $a2, $zero, 0x0
/* 1E20 */ jalr   $t9
/* 1E24 */ or     $a3, $zero, $zero
/* 1E28 */ lw     $gp, 0x28($sp)
/* 1E2C */ sb     $zero, 0x33A($s0)
/* 1E30 */ lw     $t8, 0x54($s1)
.L1E34:
/* 1E34 */ addiu  $t7, $zero, 0xB
/* 1E38 */ addiu  $t9, $zero, 0x1
/* 1E3C */ sb     $t7, 0x5F($t8)
/* 1E40 */ lw     $t0, 0x54($s1)
/* 1E44 */ or     $a0, $s1, $zero
/* 1E48 */ sb     $t9, 0x60($t0)
/* 1E4C */ lw     $t9, GOT_hitAddExtraObject($gp)
/* 1E50 */ jalr   $t9
/* 1E54 */ nop
/* 1E58 */ lw     $gp, 0x28($sp)
/* 1E5C */ mtc1   $zero, $f6
/* 1E60 */ or     $a0, $s1, $zero
/* 1E64 */ lw     $at, GOT_ro($gp)
/* 1E68 */ lw     $t2, GOT_gDLL_objfsa($gp)
/* 1E6C */ lw     $t1, GOT_data($gp)
/* 1E70 */ lwc1   $f4, %lo(ro_54)($at)
/* 1E74 */ swc1   $f6, 0x278($s0)
/* 1E78 */ addiu  $t1, $t1, %lo(data_0)
/* 1E7C */ swc1   $f4, 0x298($s0)
/* 1E80 */ lw     $t2, 0x0($t2)
/* 1E84 */ sw     $t1, 0x10($sp)
/* 1E88 */ or     $a1, $s0, $zero
/* 1E8C */ lw     $t3, 0x0($t2)
/* 1E90 */ addiu  $a2, $zero, 0x1
/* 1E94 */ or     $a3, $zero, $zero
/* 1E98 */ lw     $t9, 0x34($t3)  # gDLL_objfsa[12]
/* 1E9C */ jalr   $t9
/* 1EA0 */ nop
/* 1EA4 */ lw     $gp, 0x28($sp)
/* 1EA8 */ or     $a0, $s1, $zero
/* 1EAC */ or     $a1, $s0, $zero
/* 1EB0 */ lw     $t5, GOT_gDLL_objfsa($gp)
/* 1EB4 */ lw     $t4, GOT_data($gp)
/* 1EB8 */ addiu  $a2, $zero, 0x2
/* 1EBC */ lw     $t5, 0x0($t5)
/* 1EC0 */ addiu  $t4, $t4, %lo(data_0)
/* 1EC4 */ sw     $t4, 0x10($sp)
/* 1EC8 */ lw     $t6, 0x0($t5)
/* 1ECC */ addiu  $a3, $zero, 0x1
/* 1ED0 */ lw     $t9, 0x34($t6)  # gDLL_objfsa[12]
/* 1ED4 */ jalr   $t9
/* 1ED8 */ nop
/* 1EDC */ lw     $gp, 0x28($sp)
/* 1EE0 */ or     $a0, $s1, $zero
/* 1EE4 */ or     $a1, $s0, $zero
/* 1EE8 */ lw     $t7, GOT_gDLL_objfsa($gp)
/* 1EEC */ lw     $a2, 0x38($sp)
/* 1EF0 */ addiu  $a3, $zero, 0x2
/* 1EF4 */ lw     $t7, 0x0($t7)
/* 1EF8 */ lw     $t8, 0x0($t7)
/* 1EFC */ lw     $t9, 0x20($t8)  # gDLL_objfsa[7]
/* 1F00 */ jalr   $t9
/* 1F04 */ nop
/* 1F08 */ lw     $gp, 0x28($sp)
/* 1F0C */ or     $v0, $zero, $zero
/* 1F10 */ lw     $ra, 0x2C($sp)
/* 1F14 */ lw     $s0, 0x20($sp)
/* 1F18 */ lw     $s1, 0x24($sp)
/* 1F1C */ jr     $ra
/* 1F20 */ addiu  $sp, $sp, 0x30

# move state 7: animation 7 with one of three voices, once when it stands in the way
glabel GuardClaw_moveStateTaunt
/* 1F24 */ lui    $gp, 0x0
/* 1F28 */ ori    $gp, $gp, 0x0
/* 1F2C */ nop
/* 1F30 */ addiu  $sp, $sp, -0x28
/* 1F34 */ sw     $s0, 0x1C($sp)
/* 1F38 */ or     $s0, $a1, $zero
/* 1F3C */ sw     $ra, 0x24($sp)
/* 1F40 */ sw     $gp, 0x20($sp)
/* 1F44 */ sw     $a0, 0x28($sp)
/* 1F48 */ sw     $a2, 0x30($sp)
/* 1F4C */ lb     $t6, 0x272($s0)
/* 1F50 */ lw     $a0, 0x28($sp)
/* 1F54 */ beqz   $t6, .L1F78
/* 1F58 */ nop
/* 1F5C */ lw     $t9, GOT_objSetAnim($gp)
/* 1F60 */ addiu  $a1, $zero, 0x7
/* 1F64 */ addiu  $a2, $zero, 0x0
/* 1F68 */ jalr   $t9
/* 1F6C */ or     $a3, $zero, $zero
/* 1F70 */ lw     $gp, 0x20($sp)
/* 1F74 */ sb     $zero, 0x33A($s0)
.L1F78:
/* 1F78 */ lw     $t9, GOT_mathRnd($gp)
/* 1F7C */ addiu  $a0, $zero, 0x1
/* 1F80 */ addiu  $a1, $zero, 0x3
/* 1F84 */ jalr   $t9
/* 1F88 */ nop
/* 1F8C */ lw     $gp, 0x20($sp)
/* 1F90 */ lw     $a0, 0x28($sp)
/* 1F94 */ or     $a1, $s0, $zero
/* 1F98 */ lw     $t8, GOT_gDLL_objfsa($gp)
/* 1F9C */ lw     $t7, GOT_data($gp)
/* 1FA0 */ or     $a2, $zero, $zero
/* 1FA4 */ lw     $t8, 0x0($t8)
/* 1FA8 */ addiu  $t7, $t7, %lo(data_C)
/* 1FAC */ sw     $t7, 0x10($sp)
/* 1FB0 */ lw     $t9, 0x0($t8)
/* 1FB4 */ or     $a3, $v0, $zero
/* 1FB8 */ lw     $t9, 0x34($t9)  # gDLL_objfsa[12]
/* 1FBC */ jalr   $t9
/* 1FC0 */ nop
/* 1FC4 */ lw     $gp, 0x20($sp)
/* 1FC8 */ mtc1   $zero, $f6
/* 1FCC */ mtc1   $zero, $f8
/* 1FD0 */ lw     $at, GOT_ro($gp)
/* 1FD4 */ or     $v0, $zero, $zero
/* 1FD8 */ lwc1   $f4, %lo(ro_58)($at)
/* 1FDC */ swc1   $f6, 0x278($s0)
/* 1FE0 */ swc1   $f8, 0x27C($s0)
/* 1FE4 */ swc1   $f4, 0x298($s0)
/* 1FE8 */ lw     $ra, 0x24($sp)
/* 1FEC */ lw     $s0, 0x1C($sp)
/* 1FF0 */ jr     $ra
/* 1FF4 */ addiu  $sp, $sp, 0x28

# move state 8: attack kind 11 of strength 4, target within 56 on the side of angle +
glabel GuardClaw_moveStateStrikeLeft
/* 1FF8 */ lui    $gp, 0x0
/* 1FFC */ ori    $gp, $gp, 0x0
/* 2000 */ nop
/* 2004 */ addiu  $sp, $sp, -0x28
/* 2008 */ sw     $s0, 0x1C($sp)
/* 200C */ or     $s0, $a1, $zero
/* 2010 */ sw     $ra, 0x24($sp)
/* 2014 */ sw     $gp, 0x20($sp)
/* 2018 */ sw     $a2, 0x30($sp)
/* 201C */ lb     $t6, 0x272($s0)
/* 2020 */ addiu  $a1, $zero, 0x9
/* 2024 */ beql   $t6, $zero, .L2050
/* 2028 */ lw     $t8, 0x54($a0)
/* 202C */ lw     $t9, GOT_objSetAnim($gp)
/* 2030 */ addiu  $a2, $zero, 0x0
/* 2034 */ or     $a3, $zero, $zero
/* 2038 */ jalr   $t9
/* 203C */ sw     $a0, 0x28($sp)
/* 2040 */ lw     $gp, 0x20($sp)
/* 2044 */ lw     $a0, 0x28($sp)
/* 2048 */ sb     $zero, 0x33A($s0)
/* 204C */ lw     $t8, 0x54($a0)
.L2050:
/* 2050 */ addiu  $t7, $zero, 0xB
/* 2054 */ addiu  $t9, $zero, 0x4
/* 2058 */ sb     $t7, 0x5F($t8)
/* 205C */ lw     $t0, 0x54($a0)
/* 2060 */ sb     $t9, 0x60($t0)
/* 2064 */ lw     $t9, GOT_hitAddExtraObject($gp)
/* 2068 */ sw     $a0, 0x28($sp)
/* 206C */ jalr   $t9
/* 2070 */ nop
/* 2074 */ lw     $gp, 0x20($sp)
/* 2078 */ lw     $a0, 0x28($sp)
/* 207C */ or     $a1, $s0, $zero
/* 2080 */ lw     $t2, GOT_gDLL_objfsa($gp)
/* 2084 */ lw     $t1, GOT_data($gp)
/* 2088 */ or     $a2, $zero, $zero
/* 208C */ lw     $t2, 0x0($t2)
/* 2090 */ addiu  $t1, $t1, %lo(data_0)
/* 2094 */ sw     $t1, 0x10($sp)
/* 2098 */ lw     $t3, 0x0($t2)
/* 209C */ addiu  $a3, $zero, 0x2
/* 20A0 */ lw     $t9, 0x34($t3)  # gDLL_objfsa[12]
/* 20A4 */ jalr   $t9
/* 20A8 */ nop
/* 20AC */ lw     $gp, 0x20($sp)
/* 20B0 */ mtc1   $zero, $f6
/* 20B4 */ mtc1   $zero, $f8
/* 20B8 */ lw     $at, GOT_ro($gp)
/* 20BC */ or     $v0, $zero, $zero
/* 20C0 */ lwc1   $f4, %lo(ro_5C)($at)
/* 20C4 */ swc1   $f6, 0x278($s0)
/* 20C8 */ swc1   $f8, 0x27C($s0)
/* 20CC */ swc1   $f4, 0x298($s0)
/* 20D0 */ lw     $ra, 0x24($sp)
/* 20D4 */ lw     $s0, 0x1C($sp)
/* 20D8 */ jr     $ra
/* 20DC */ addiu  $sp, $sp, 0x28

# move state 9: attack kind 12 of strength 4, target within 56 on the side of angle -
glabel GuardClaw_moveStateStrikeRight
/* 20E0 */ lui    $gp, 0x0
/* 20E4 */ ori    $gp, $gp, 0x0
/* 20E8 */ nop
/* 20EC */ addiu  $sp, $sp, -0x28
/* 20F0 */ sw     $s0, 0x1C($sp)
/* 20F4 */ or     $s0, $a1, $zero
/* 20F8 */ sw     $ra, 0x24($sp)
/* 20FC */ sw     $gp, 0x20($sp)
/* 2100 */ sw     $a2, 0x30($sp)
/* 2104 */ lb     $t6, 0x272($s0)
/* 2108 */ addiu  $a1, $zero, 0x8
/* 210C */ beql   $t6, $zero, .L2138
/* 2110 */ lw     $t8, 0x54($a0)
/* 2114 */ lw     $t9, GOT_objSetAnim($gp)
/* 2118 */ addiu  $a2, $zero, 0x0
/* 211C */ or     $a3, $zero, $zero
/* 2120 */ jalr   $t9
/* 2124 */ sw     $a0, 0x28($sp)
/* 2128 */ lw     $gp, 0x20($sp)
/* 212C */ lw     $a0, 0x28($sp)
/* 2130 */ sb     $zero, 0x33A($s0)
/* 2134 */ lw     $t8, 0x54($a0)
.L2138:
/* 2138 */ addiu  $t7, $zero, 0xC
/* 213C */ addiu  $t9, $zero, 0x4
/* 2140 */ sb     $t7, 0x5F($t8)
/* 2144 */ lw     $t0, 0x54($a0)
/* 2148 */ sb     $t9, 0x60($t0)
/* 214C */ lw     $t9, GOT_hitAddExtraObject($gp)
/* 2150 */ sw     $a0, 0x28($sp)
/* 2154 */ jalr   $t9
/* 2158 */ nop
/* 215C */ lw     $gp, 0x20($sp)
/* 2160 */ lw     $a0, 0x28($sp)
/* 2164 */ or     $a1, $s0, $zero
/* 2168 */ lw     $t2, GOT_gDLL_objfsa($gp)
/* 216C */ lw     $t1, GOT_data($gp)
/* 2170 */ or     $a2, $zero, $zero
/* 2174 */ lw     $t2, 0x0($t2)
/* 2178 */ addiu  $t1, $t1, %lo(data_0)
/* 217C */ sw     $t1, 0x10($sp)
/* 2180 */ lw     $t3, 0x0($t2)
/* 2184 */ addiu  $a3, $zero, 0x2
/* 2188 */ lw     $t9, 0x34($t3)  # gDLL_objfsa[12]
/* 218C */ jalr   $t9
/* 2190 */ nop
/* 2194 */ lw     $gp, 0x20($sp)
/* 2198 */ mtc1   $zero, $f6
/* 219C */ mtc1   $zero, $f8
/* 21A0 */ lw     $at, GOT_ro($gp)
/* 21A4 */ or     $v0, $zero, $zero
/* 21A8 */ lwc1   $f4, %lo(ro_60)($at)
/* 21AC */ swc1   $f6, 0x278($s0)
/* 21B0 */ swc1   $f8, 0x27C($s0)
/* 21B4 */ swc1   $f4, 0x298($s0)
/* 21B8 */ lw     $ra, 0x24($sp)
/* 21BC */ lw     $s0, 0x1C($sp)
/* 21C0 */ jr     $ra
/* 21C4 */ addiu  $sp, $sp, 0x28

# move state 10: steps to the free side, towards the helper if there is one
glabel GuardClaw_moveStateStepAside
/* 21C8 */ lui    $gp, 0x0
/* 21CC */ ori    $gp, $gp, 0x0
/* 21D0 */ nop
/* 21D4 */ addiu  $sp, $sp, -0x50
/* 21D8 */ sw     $s1, 0x24($sp)
/* 21DC */ sw     $s0, 0x20($sp)
/* 21E0 */ or     $s0, $a0, $zero
/* 21E4 */ or     $s1, $a1, $zero
/* 21E8 */ sw     $ra, 0x2C($sp)
/* 21EC */ sw     $gp, 0x28($sp)
/* 21F0 */ sw     $a2, 0x58($sp)
/* 21F4 */ lw     $t6, 0xB8($s0)
/* 21F8 */ lw     $t9, GOT_objGetSidekick($gp)
/* 21FC */ sw     $t6, 0x3C($sp)
/* 2200 */ lw     $t7, 0x4C($s0)
/* 2204 */ jalr   $t9
/* 2208 */ sw     $t7, 0x38($sp)
/* 220C */ lw     $v1, 0x3C($sp)
/* 2210 */ sw     $v0, 0x34($sp)
/* 2214 */ lw     $gp, 0x28($sp)
/* 2218 */ lw     $t8, 0x3F4($v1)
/* 221C */ sw     $t8, 0x30($sp)
/* 2220 */ lb     $t9, 0x272($s1)
/* 2224 */ beqz   $t9, .L24B0
/* 2228 */ nop
/* 222C */ lbu    $t0, 0x3B0($v1)
/* 2230 */ andi   $t1, $t0, 0x1
/* 2234 */ beqz   $t1, .L22B0
/* 2238 */ nop
/* 223C */ lw     $t9, GOT_sinCosF_A($gp)
/* 2240 */ lh     $a0, 0x0($s0)
/* 2244 */ jalr   $t9
/* 2248 */ nop
/* 224C */ lw     $t3, 0x30($sp)
/* 2250 */ lw     $t2, 0x38($sp)
/* 2254 */ lw     $gp, 0x28($sp)
/* 2258 */ lb     $t4, 0xC($t3)
/* 225C */ lwc1   $f4, 0x8($t2)
/* 2260 */ lw     $t9, GOT_sinCosF_B($gp)
/* 2264 */ mtc1   $t4, $f6
/* 2268 */ nop
/* 226C */ cvt.s.w $f8, $f6
/* 2270 */ mul.s  $f10, $f0, $f8
/* 2274 */ sub.s  $f16, $f4, $f10
/* 2278 */ swc1   $f16, 0x48($sp)
/* 227C */ jalr   $t9
/* 2280 */ lh     $a0, 0x0($s0)
/* 2284 */ lw     $t6, 0x30($sp)
/* 2288 */ lw     $t5, 0x38($sp)
/* 228C */ lw     $gp, 0x28($sp)
/* 2290 */ lb     $t7, 0xC($t6)
/* 2294 */ lwc1   $f18, 0x10($t5)
/* 2298 */ mtc1   $t7, $f6
/* 229C */ nop
/* 22A0 */ cvt.s.w $f8, $f6
/* 22A4 */ mul.s  $f4, $f0, $f8
/* 22A8 */ b      .L2314
/* 22AC */ sub.s  $f2, $f18, $f4
.L22B0:
/* 22B0 */ lw     $t9, GOT_sinCosF_A($gp)
/* 22B4 */ lh     $a0, 0x0($s0)
/* 22B8 */ jalr   $t9
/* 22BC */ nop
/* 22C0 */ lw     $t8, 0x30($sp)
/* 22C4 */ lwc1   $f10, 0x18($s0)
/* 22C8 */ lw     $gp, 0x28($sp)
/* 22CC */ lb     $t9, 0xC($t8)
/* 22D0 */ mtc1   $t9, $f16
/* 22D4 */ lw     $t9, GOT_sinCosF_B($gp)
/* 22D8 */ cvt.s.w $f6, $f16
/* 22DC */ mul.s  $f8, $f0, $f6
/* 22E0 */ sub.s  $f18, $f10, $f8
/* 22E4 */ swc1   $f18, 0x48($sp)
/* 22E8 */ jalr   $t9
/* 22EC */ lh     $a0, 0x0($s0)
/* 22F0 */ lw     $t0, 0x30($sp)
/* 22F4 */ lwc1   $f4, 0x20($s0)
/* 22F8 */ lw     $gp, 0x28($sp)
/* 22FC */ lb     $t1, 0xC($t0)
/* 2300 */ mtc1   $t1, $f16
/* 2304 */ nop
/* 2308 */ cvt.s.w $f6, $f16
/* 230C */ mul.s  $f10, $f0, $f6
/* 2310 */ sub.s  $f2, $f4, $f10
.L2314:
/* 2314 */ lw     $t2, GOT_gDLL_baddiecontrol($gp)
/* 2318 */ swc1   $f2, 0x44($sp)
/* 231C */ or     $a0, $s0, $zero
/* 2320 */ lw     $t2, 0x0($t2)
/* 2324 */ or     $a1, $s1, $zero
/* 2328 */ lui    $a2, 0x4220
/* 232C */ lw     $t3, 0x0($t2)
/* 2330 */ lw     $t9, 0x18($t3)  # gDLL_baddiecontrol[5]
/* 2334 */ jalr   $t9
/* 2338 */ nop
/* 233C */ lw     $t4, 0x34($sp)
/* 2340 */ lw     $gp, 0x28($sp)
/* 2344 */ lwc1   $f2, 0x44($sp)
/* 2348 */ beqz   $t4, .L23B4
/* 234C */ or     $v1, $v0, $zero
/* 2350 */ lw     $t5, 0x3C($sp)
/* 2354 */ mfc1   $a2, $f2
/* 2358 */ or     $a0, $s0, $zero
/* 235C */ lhu    $t6, 0x3E2($t5)
/* 2360 */ lw     $a1, 0x48($sp)
/* 2364 */ lui    $at, 0x4F80
/* 2368 */ mtc1   $t6, $f8
/* 236C */ bgez   $t6, .L2380
/* 2370 */ cvt.s.w $f8, $f8
/* 2374 */ mtc1   $at, $f18
/* 2378 */ nop
/* 237C */ add.s  $f8, $f8, $f18
.L2380:
/* 2380 */ lw     $t7, GOT_gDLL_baddiecontrol($gp)
/* 2384 */ sw     $t4, 0x10($sp)
/* 2388 */ sw     $v1, 0x4C($sp)
/* 238C */ lw     $t7, 0x0($t7)
/* 2390 */ mfc1   $a3, $f8
/* 2394 */ lw     $t8, 0x0($t7)
/* 2398 */ lw     $t9, 0xC($t8)  # gDLL_baddiecontrol[2]
/* 239C */ jalr   $t9
/* 23A0 */ nop
/* 23A4 */ lw     $gp, 0x28($sp)
/* 23A8 */ lw     $v1, 0x4C($sp)
/* 23AC */ b      .L23D8
/* 23B0 */ mov.s  $f2, $f0
.L23B4:
/* 23B4 */ lw     $t9, GOT_mathRnd($gp)
/* 23B8 */ addiu  $a0, $zero, -0x1
/* 23BC */ addiu  $a1, $zero, 0x1
/* 23C0 */ jalr   $t9
/* 23C4 */ sw     $v1, 0x4C($sp)
/* 23C8 */ mtc1   $v0, $f16
/* 23CC */ lw     $gp, 0x28($sp)
/* 23D0 */ lw     $v1, 0x4C($sp)
/* 23D4 */ cvt.s.w $f2, $f16
.L23D8:
/* 23D8 */ mtc1   $zero, $f0
/* 23DC */ andi   $t0, $v1, 0x8
/* 23E0 */ andi   $t2, $v1, 0x2
/* 23E4 */ c.lt.s $f2, $f0
/* 23E8 */ nop
/* 23EC */ bc1f   .L2430
/* 23F0 */ nop
/* 23F4 */ beqz   $t0, .L2430
/* 23F8 */ nop
/* 23FC */ lb     $t1, 0x272($s1)
/* 2400 */ or     $a0, $s0, $zero
/* 2404 */ beqz   $t1, .L249C
/* 2408 */ nop
/* 240C */ lw     $t9, GOT_objSetAnim($gp)
/* 2410 */ mfc1   $a2, $f0
/* 2414 */ or     $a1, $zero, $zero
/* 2418 */ jalr   $t9
/* 241C */ or     $a3, $zero, $zero
/* 2420 */ lw     $gp, 0x28($sp)
/* 2424 */ mtc1   $zero, $f0
/* 2428 */ b      .L249C
/* 242C */ sb     $zero, 0x33A($s1)
.L2430:
/* 2430 */ beql   $t2, $zero, .L2470
/* 2434 */ lb     $t5, 0x272($s1)
/* 2438 */ lb     $t3, 0x272($s1)
/* 243C */ or     $a0, $s0, $zero
/* 2440 */ beqz   $t3, .L249C
/* 2444 */ nop
/* 2448 */ lw     $t9, GOT_objSetAnim($gp)
/* 244C */ mfc1   $a2, $f0
/* 2450 */ addiu  $a1, $zero, 0x1
/* 2454 */ jalr   $t9
/* 2458 */ or     $a3, $zero, $zero
/* 245C */ lw     $gp, 0x28($sp)
/* 2460 */ mtc1   $zero, $f0
/* 2464 */ b      .L249C
/* 2468 */ sb     $zero, 0x33A($s1)
/* 246C */ lb     $t5, 0x272($s1)
.L2470:
/* 2470 */ or     $a0, $s0, $zero
/* 2474 */ beqz   $t5, .L249C
/* 2478 */ nop
/* 247C */ lw     $t9, GOT_objSetAnim($gp)
/* 2480 */ mfc1   $a2, $f0
/* 2484 */ addiu  $a1, $zero, 0x5
/* 2488 */ jalr   $t9
/* 248C */ or     $a3, $zero, $zero
/* 2490 */ lw     $gp, 0x28($sp)
/* 2494 */ mtc1   $zero, $f0
/* 2498 */ sb     $zero, 0x33A($s1)
.L249C:
/* 249C */ lw     $at, GOT_ro($gp)
/* 24A0 */ lwc1   $f6, %lo(ro_64)($at)
/* 24A4 */ swc1   $f0, 0x278($s1)
/* 24A8 */ swc1   $f0, 0x27C($s1)
/* 24AC */ swc1   $f6, 0x298($s1)
.L24B0:
/* 24B0 */ lw     $t4, GOT_gDLL_objfsa($gp)
/* 24B4 */ lw     $t6, GOT_data($gp)
/* 24B8 */ or     $a0, $s0, $zero
/* 24BC */ lw     $t4, 0x0($t4)
/* 24C0 */ addiu  $t6, $t6, %lo(data_0)
/* 24C4 */ sw     $t6, 0x10($sp)
/* 24C8 */ lw     $t7, 0x0($t4)
/* 24CC */ or     $a1, $s1, $zero
/* 24D0 */ addiu  $a2, $zero, 0x1
/* 24D4 */ lw     $t9, 0x34($t7)  # gDLL_objfsa[12]
/* 24D8 */ or     $a3, $zero, $zero
/* 24DC */ jalr   $t9
/* 24E0 */ nop
/* 24E4 */ lw     $gp, 0x28($sp)
/* 24E8 */ or     $a0, $s0, $zero
/* 24EC */ or     $a1, $s1, $zero
/* 24F0 */ lw     $t0, GOT_gDLL_objfsa($gp)
/* 24F4 */ lw     $t8, GOT_data($gp)
/* 24F8 */ addiu  $a2, $zero, 0x2
/* 24FC */ lw     $t0, 0x0($t0)
/* 2500 */ addiu  $t8, $t8, %lo(data_0)
/* 2504 */ sw     $t8, 0x10($sp)
/* 2508 */ lw     $t1, 0x0($t0)
/* 250C */ addiu  $a3, $zero, 0x1
/* 2510 */ lw     $t9, 0x34($t1)  # gDLL_objfsa[12]
/* 2514 */ jalr   $t9
/* 2518 */ nop
/* 251C */ lw     $gp, 0x28($sp)
/* 2520 */ or     $a0, $s0, $zero
/* 2524 */ or     $a1, $s1, $zero
/* 2528 */ lw     $t2, GOT_gDLL_objfsa($gp)
/* 252C */ lw     $a2, 0x58($sp)
/* 2530 */ addiu  $a3, $zero, 0x2
/* 2534 */ lw     $t2, 0x0($t2)
/* 2538 */ lw     $t3, 0x0($t2)
/* 253C */ lw     $t9, 0x20($t3)  # gDLL_objfsa[7]
/* 2540 */ jalr   $t9
/* 2544 */ nop
/* 2548 */ lw     $gp, 0x28($sp)
/* 254C */ or     $v0, $zero, $zero
/* 2550 */ lw     $ra, 0x2C($sp)
/* 2554 */ lw     $s0, 0x20($sp)
/* 2558 */ lw     $s1, 0x24($sp)
/* 255C */ jr     $ra
/* 2560 */ addiu  $sp, $sp, 0x50

# move state 11: animation 12 after stepping aside for the helper
glabel GuardClaw_moveStateDistractStart
/* 2564 */ lui    $gp, 0x0
/* 2568 */ ori    $gp, $gp, 0x0
/* 256C */ nop
/* 2570 */ addiu  $sp, $sp, -0x20
/* 2574 */ sw     $s0, 0x14($sp)
/* 2578 */ or     $s0, $a1, $zero
/* 257C */ sw     $ra, 0x1C($sp)
/* 2580 */ sw     $gp, 0x18($sp)
/* 2584 */ sw     $a2, 0x28($sp)
/* 2588 */ lb     $t6, 0x272($s0)
/* 258C */ beqz   $t6, .L25B0
/* 2590 */ nop
/* 2594 */ lw     $t9, GOT_objSetAnim($gp)
/* 2598 */ addiu  $a1, $zero, 0xC
/* 259C */ addiu  $a2, $zero, 0x0
/* 25A0 */ jalr   $t9
/* 25A4 */ or     $a3, $zero, $zero
/* 25A8 */ lw     $gp, 0x18($sp)
/* 25AC */ sb     $zero, 0x33A($s0)
.L25B0:
/* 25B0 */ lw     $at, GOT_ro($gp)
/* 25B4 */ mtc1   $zero, $f6
/* 25B8 */ mtc1   $zero, $f8
/* 25BC */ lwc1   $f4, %lo(ro_68)($at)
/* 25C0 */ or     $v0, $zero, $zero
/* 25C4 */ swc1   $f6, 0x278($s0)
/* 25C8 */ swc1   $f4, 0x298($s0)
/* 25CC */ swc1   $f8, 0x27C($s0)
/* 25D0 */ lw     $ra, 0x1C($sp)
/* 25D4 */ lw     $s0, 0x14($sp)
/* 25D8 */ addiu  $sp, $sp, 0x20
/* 25DC */ jr     $ra
/* 25E0 */ nop

# move state 12: animation 11, repeated while the helper distracts it
glabel GuardClaw_moveStateDistracted
/* 25E4 */ lui    $gp, 0x0
/* 25E8 */ ori    $gp, $gp, 0x0
/* 25EC */ nop
/* 25F0 */ addiu  $sp, $sp, -0x20
/* 25F4 */ sw     $s0, 0x14($sp)
/* 25F8 */ or     $s0, $a1, $zero
/* 25FC */ sw     $ra, 0x1C($sp)
/* 2600 */ sw     $gp, 0x18($sp)
/* 2604 */ sw     $a2, 0x28($sp)
/* 2608 */ lb     $t6, 0x272($s0)
/* 260C */ beqz   $t6, .L2630
/* 2610 */ nop
/* 2614 */ lw     $t9, GOT_objSetAnim($gp)
/* 2618 */ addiu  $a1, $zero, 0xB
/* 261C */ addiu  $a2, $zero, 0x0
/* 2620 */ jalr   $t9
/* 2624 */ or     $a3, $zero, $zero
/* 2628 */ lw     $gp, 0x18($sp)
/* 262C */ sb     $zero, 0x33A($s0)
.L2630:
/* 2630 */ lw     $at, GOT_ro($gp)
/* 2634 */ mtc1   $zero, $f6
/* 2638 */ mtc1   $zero, $f8
/* 263C */ lwc1   $f4, %lo(ro_6C)($at)
/* 2640 */ or     $v0, $zero, $zero
/* 2644 */ swc1   $f6, 0x278($s0)
/* 2648 */ swc1   $f4, 0x298($s0)
/* 264C */ swc1   $f8, 0x27C($s0)
/* 2650 */ lw     $ra, 0x1C($sp)
/* 2654 */ lw     $s0, 0x14($sp)
/* 2658 */ addiu  $sp, $sp, 0x20
/* 265C */ jr     $ra
/* 2660 */ nop

# move state 13: animation 12 from its end, when the distraction is over
glabel GuardClaw_moveStateDistractEnd
/* 2664 */ lui    $gp, 0x0
/* 2668 */ ori    $gp, $gp, 0x0
/* 266C */ nop
/* 2670 */ addiu  $sp, $sp, -0x20
/* 2674 */ sw     $s0, 0x14($sp)
/* 2678 */ or     $s0, $a1, $zero
/* 267C */ sw     $ra, 0x1C($sp)
/* 2680 */ sw     $gp, 0x18($sp)
/* 2684 */ sw     $a2, 0x28($sp)
/* 2688 */ lb     $t6, 0x272($s0)
/* 268C */ beqz   $t6, .L26B0
/* 2690 */ nop
/* 2694 */ lw     $t9, GOT_objSetAnim($gp)
/* 2698 */ addiu  $a1, $zero, 0xC
/* 269C */ lui    $a2, 0x3F80
/* 26A0 */ jalr   $t9
/* 26A4 */ or     $a3, $zero, $zero
/* 26A8 */ lw     $gp, 0x18($sp)
/* 26AC */ sb     $zero, 0x33A($s0)
.L26B0:
/* 26B0 */ lw     $at, GOT_ro($gp)
/* 26B4 */ mtc1   $zero, $f0
/* 26B8 */ or     $v0, $zero, $zero
/* 26BC */ lwc1   $f4, %lo(ro_70)($at)
/* 26C0 */ swc1   $f0, 0x278($s0)
/* 26C4 */ swc1   $f0, 0x27C($s0)
/* 26C8 */ swc1   $f4, 0x298($s0)
/* 26CC */ lw     $ra, 0x1C($sp)
/* 26D0 */ lw     $s0, 0x14($sp)
/* 26D4 */ addiu  $sp, $sp, 0x20
/* 26D8 */ jr     $ra
/* 26DC */ nop

# state 0: steps back to its post, now and then another idle animation
glabel GuardClaw_stateIdle
/* 26E0 */ lui    $gp, 0x0
/* 26E4 */ ori    $gp, $gp, 0x0
/* 26E8 */ nop
/* 26EC */ addiu  $sp, $sp, -0x20
/* 26F0 */ sw     $s0, 0x14($sp)
/* 26F4 */ or     $s0, $a1, $zero
/* 26F8 */ sw     $ra, 0x1C($sp)
/* 26FC */ sw     $gp, 0x18($sp)
/* 2700 */ sw     $a2, 0x28($sp)
/* 2704 */ or     $a3, $a0, $zero
/* 2708 */ lw     $v0, 0x54($a3)
/* 270C */ lw     $v1, 0xB8($a3)
/* 2710 */ lh     $t6, 0x58($v0)
/* 2714 */ andi   $t7, $t6, 0xFFFE
/* 2718 */ sh     $t7, 0x58($v0)
/* 271C */ sh     $zero, 0x3B6($v1)
/* 2720 */ lb     $t8, 0x33A($s0)
/* 2724 */ beql   $t8, $zero, .L287C
/* 2728 */ or     $v0, $zero, $zero
/* 272C */ lw     $v0, 0x3F4($v1)
/* 2730 */ lui    $at, 0xC120
/* 2734 */ mtc1   $at, $f4
/* 2738 */ lwc1   $f0, 0x8($v0)
/* 273C */ lui    $at, 0x4120
/* 2740 */ c.lt.s $f0, $f4
/* 2744 */ nop
/* 2748 */ bc1fl  .L2780
/* 274C */ mtc1   $at, $f6
/* 2750 */ lw     $t9, GOT_gDLL_objfsa($gp)
/* 2754 */ or     $a0, $a3, $zero
/* 2758 */ or     $a1, $s0, $zero
/* 275C */ lw     $t9, 0x0($t9)
/* 2760 */ addiu  $a2, $zero, 0x3
/* 2764 */ lw     $t0, 0x0($t9)
/* 2768 */ lw     $t9, 0x14($t0)  # gDLL_objfsa[4]
/* 276C */ jalr   $t9
/* 2770 */ nop
/* 2774 */ b      .L2878
/* 2778 */ lw     $gp, 0x18($sp)
/* 277C */ mtc1   $at, $f6
.L2780:
/* 2780 */ nop
/* 2784 */ c.lt.s $f6, $f0
/* 2788 */ nop
/* 278C */ bc1f   .L27C0
/* 2790 */ nop
/* 2794 */ lw     $t1, GOT_gDLL_objfsa($gp)
/* 2798 */ or     $a0, $a3, $zero
/* 279C */ or     $a1, $s0, $zero
/* 27A0 */ lw     $t1, 0x0($t1)
/* 27A4 */ addiu  $a2, $zero, 0x4
/* 27A8 */ lw     $t2, 0x0($t1)
/* 27AC */ lw     $t9, 0x14($t2)  # gDLL_objfsa[4]
/* 27B0 */ jalr   $t9
/* 27B4 */ nop
/* 27B8 */ b      .L2878
/* 27BC */ lw     $gp, 0x18($sp)
.L27C0:
/* 27C0 */ lw     $t9, GOT_mathRnd($gp)
/* 27C4 */ or     $a0, $zero, $zero
/* 27C8 */ addiu  $a1, $zero, 0x6
/* 27CC */ jalr   $t9
/* 27D0 */ sw     $a3, 0x20($sp)
/* 27D4 */ andi   $v1, $v0, 0xFF
/* 27D8 */ lw     $gp, 0x18($sp)
/* 27DC */ beqz   $v1, .L27F8
/* 27E0 */ lw     $a3, 0x20($sp)
/* 27E4 */ addiu  $at, $zero, 0x1
/* 27E8 */ beq    $v1, $at, .L2824
/* 27EC */ nop
/* 27F0 */ b      .L2850
/* 27F4 */ nop
.L27F8:
/* 27F8 */ lw     $t3, GOT_gDLL_objfsa($gp)
/* 27FC */ or     $a0, $a3, $zero
/* 2800 */ or     $a1, $s0, $zero
/* 2804 */ lw     $t3, 0x0($t3)
/* 2808 */ addiu  $a2, $zero, 0x1
/* 280C */ lw     $t4, 0x0($t3)
/* 2810 */ lw     $t9, 0x14($t4)  # gDLL_objfsa[4]
/* 2814 */ jalr   $t9
/* 2818 */ nop
/* 281C */ b      .L2878
/* 2820 */ lw     $gp, 0x18($sp)
.L2824:
/* 2824 */ lw     $t5, GOT_gDLL_objfsa($gp)
/* 2828 */ or     $a0, $a3, $zero
/* 282C */ or     $a1, $s0, $zero
/* 2830 */ lw     $t5, 0x0($t5)
/* 2834 */ addiu  $a2, $zero, 0x2
/* 2838 */ lw     $t6, 0x0($t5)
/* 283C */ lw     $t9, 0x14($t6)  # gDLL_objfsa[4]
/* 2840 */ jalr   $t9
/* 2844 */ nop
/* 2848 */ b      .L2878
/* 284C */ lw     $gp, 0x18($sp)
.L2850:
/* 2850 */ lw     $t7, GOT_gDLL_objfsa($gp)
/* 2854 */ or     $a0, $a3, $zero
/* 2858 */ or     $a1, $s0, $zero
/* 285C */ lw     $t7, 0x0($t7)
/* 2860 */ or     $a2, $zero, $zero
/* 2864 */ lw     $t8, 0x0($t7)
/* 2868 */ lw     $t9, 0x14($t8)  # gDLL_objfsa[4]
/* 286C */ jalr   $t9
/* 2870 */ nop
/* 2874 */ lw     $gp, 0x18($sp)
.L2878:
/* 2878 */ or     $v0, $zero, $zero
.L287C:
/* 287C */ lw     $ra, 0x1C($sp)
/* 2880 */ lw     $s0, 0x14($sp)
/* 2884 */ addiu  $sp, $sp, 0x20
/* 2888 */ jr     $ra
/* 288C */ nop

# state 1: steps so that it stands in the target's way; strikes if near, taunts once
glabel GuardClaw_stateGuard
/* 2890 */ lui    $gp, 0x0
/* 2894 */ ori    $gp, $gp, 0x0
/* 2898 */ nop
/* 289C */ addiu  $sp, $sp, -0x48
/* 28A0 */ sw     $s1, 0x24($sp)
/* 28A4 */ sw     $s0, 0x20($sp)
/* 28A8 */ or     $s0, $a0, $zero
/* 28AC */ or     $s1, $a1, $zero
/* 28B0 */ sw     $ra, 0x2C($sp)
/* 28B4 */ sw     $gp, 0x28($sp)
/* 28B8 */ sw     $a2, 0x50($sp)
/* 28BC */ lw     $t6, 0xB8($s0)
/* 28C0 */ sw     $t6, 0x44($sp)
/* 28C4 */ lw     $v0, 0x54($s0)
/* 28C8 */ lh     $t7, 0x58($v0)
/* 28CC */ ori    $t8, $t7, 0x1
/* 28D0 */ sh     $t8, 0x58($v0)
/* 28D4 */ lb     $t9, 0x33A($s1)
/* 28D8 */ lw     $t1, 0x44($sp)
/* 28DC */ bnel   $t9, $zero, .L28F4
/* 28E0 */ lw     $v0, 0x3F4($t1)
/* 28E4 */ lh     $t0, 0x26C($s1)
/* 28E8 */ bnel   $t0, $zero, .L2C58
/* 28EC */ or     $v0, $zero, $zero
/* 28F0 */ lw     $v0, 0x3F4($t1)
.L28F4:
/* 28F4 */ lui    $at, 0xC170
/* 28F8 */ mtc1   $at, $f4
/* 28FC */ lwc1   $f0, 0x8($v0)
/* 2900 */ or     $v1, $zero, $zero
/* 2904 */ lui    $at, 0x4170
/* 2908 */ c.lt.s $f0, $f4
/* 290C */ nop
/* 2910 */ bc1fl  .L2A08
/* 2914 */ mtc1   $at, $f8
/* 2918 */ lui    $at, 0xC282
/* 291C */ mtc1   $at, $f6
/* 2920 */ nop
/* 2924 */ c.lt.s $f0, $f6
/* 2928 */ nop
/* 292C */ bc1f   .L299C
/* 2930 */ nop
/* 2934 */ lw     $t2, GOT_gDLL_baddiecontrol($gp)
/* 2938 */ sb     $zero, 0x39($sp)
/* 293C */ or     $a0, $s0, $zero
/* 2940 */ lw     $t2, 0x0($t2)
/* 2944 */ or     $a1, $s1, $zero
/* 2948 */ lui    $a2, 0x4296
/* 294C */ lw     $t3, 0x0($t2)
/* 2950 */ lw     $t9, 0x18($t3)  # gDLL_baddiecontrol[5]
/* 2954 */ jalr   $t9
/* 2958 */ nop
/* 295C */ andi   $t4, $v0, 0x8
/* 2960 */ lw     $gp, 0x28($sp)
/* 2964 */ beqz   $t4, .L299C
/* 2968 */ lbu    $v1, 0x39($sp)
/* 296C */ lw     $t5, GOT_gDLL_objfsa($gp)
/* 2970 */ or     $a0, $s0, $zero
/* 2974 */ or     $a1, $s1, $zero
/* 2978 */ lw     $t5, 0x0($t5)
/* 297C */ addiu  $a2, $zero, 0x5
/* 2980 */ lw     $t6, 0x0($t5)
/* 2984 */ lw     $t9, 0x14($t6)  # gDLL_objfsa[4]
/* 2988 */ jalr   $t9
/* 298C */ nop
/* 2990 */ lw     $gp, 0x28($sp)
/* 2994 */ b      .L2B00
/* 2998 */ addiu  $v1, $zero, 0x1
.L299C:
/* 299C */ lw     $t7, GOT_gDLL_baddiecontrol($gp)
/* 29A0 */ sb     $v1, 0x39($sp)
/* 29A4 */ or     $a0, $s0, $zero
/* 29A8 */ lw     $t7, 0x0($t7)
/* 29AC */ or     $a1, $s1, $zero
/* 29B0 */ lui    $a2, 0x4220
/* 29B4 */ lw     $t8, 0x0($t7)
/* 29B8 */ lw     $t9, 0x18($t8)  # gDLL_baddiecontrol[5]
/* 29BC */ jalr   $t9
/* 29C0 */ nop
/* 29C4 */ andi   $t0, $v0, 0x8
/* 29C8 */ lw     $gp, 0x28($sp)
/* 29CC */ beqz   $t0, .L2B00
/* 29D0 */ lbu    $v1, 0x39($sp)
/* 29D4 */ lw     $t1, GOT_gDLL_objfsa($gp)
/* 29D8 */ or     $a0, $s0, $zero
/* 29DC */ or     $a1, $s1, $zero
/* 29E0 */ lw     $t1, 0x0($t1)
/* 29E4 */ addiu  $a2, $zero, 0x3
/* 29E8 */ lw     $t2, 0x0($t1)
/* 29EC */ lw     $t9, 0x14($t2)  # gDLL_objfsa[4]
/* 29F0 */ jalr   $t9
/* 29F4 */ nop
/* 29F8 */ lw     $gp, 0x28($sp)
/* 29FC */ b      .L2B00
/* 2A00 */ addiu  $v1, $zero, 0x1
/* 2A04 */ mtc1   $at, $f8
.L2A08:
/* 2A08 */ lui    $at, 0x4282
/* 2A0C */ c.lt.s $f8, $f0
/* 2A10 */ nop
/* 2A14 */ bc1f   .L2B00
/* 2A18 */ nop
/* 2A1C */ mtc1   $at, $f10
/* 2A20 */ nop
/* 2A24 */ c.lt.s $f10, $f0
/* 2A28 */ nop
/* 2A2C */ bc1f   .L2A9C
/* 2A30 */ nop
/* 2A34 */ lw     $t3, GOT_gDLL_baddiecontrol($gp)
/* 2A38 */ sb     $v1, 0x39($sp)
/* 2A3C */ or     $a0, $s0, $zero
/* 2A40 */ lw     $t3, 0x0($t3)
/* 2A44 */ or     $a1, $s1, $zero
/* 2A48 */ lui    $a2, 0x4296
/* 2A4C */ lw     $t4, 0x0($t3)
/* 2A50 */ lw     $t9, 0x18($t4)  # gDLL_baddiecontrol[5]
/* 2A54 */ jalr   $t9
/* 2A58 */ nop
/* 2A5C */ andi   $t5, $v0, 0x2
/* 2A60 */ lw     $gp, 0x28($sp)
/* 2A64 */ beqz   $t5, .L2A9C
/* 2A68 */ lbu    $v1, 0x39($sp)
/* 2A6C */ lw     $t6, GOT_gDLL_objfsa($gp)
/* 2A70 */ or     $a0, $s0, $zero
/* 2A74 */ or     $a1, $s1, $zero
/* 2A78 */ lw     $t6, 0x0($t6)
/* 2A7C */ addiu  $a2, $zero, 0x6
/* 2A80 */ lw     $t7, 0x0($t6)
/* 2A84 */ lw     $t9, 0x14($t7)  # gDLL_objfsa[4]
/* 2A88 */ jalr   $t9
/* 2A8C */ nop
/* 2A90 */ lw     $gp, 0x28($sp)
/* 2A94 */ b      .L2B00
/* 2A98 */ addiu  $v1, $zero, 0x1
.L2A9C:
/* 2A9C */ lw     $t8, GOT_gDLL_baddiecontrol($gp)
/* 2AA0 */ sb     $v1, 0x39($sp)
/* 2AA4 */ or     $a0, $s0, $zero
/* 2AA8 */ lw     $t8, 0x0($t8)
/* 2AAC */ or     $a1, $s1, $zero
/* 2AB0 */ lui    $a2, 0x4220
/* 2AB4 */ lw     $t0, 0x0($t8)
/* 2AB8 */ lw     $t9, 0x18($t0)  # gDLL_baddiecontrol[5]
/* 2ABC */ jalr   $t9
/* 2AC0 */ nop
/* 2AC4 */ andi   $t1, $v0, 0x2
/* 2AC8 */ lw     $gp, 0x28($sp)
/* 2ACC */ beqz   $t1, .L2B00
/* 2AD0 */ lbu    $v1, 0x39($sp)
/* 2AD4 */ lw     $t2, GOT_gDLL_objfsa($gp)
/* 2AD8 */ or     $a0, $s0, $zero
/* 2ADC */ or     $a1, $s1, $zero
/* 2AE0 */ lw     $t2, 0x0($t2)
/* 2AE4 */ addiu  $a2, $zero, 0x4
/* 2AE8 */ lw     $t3, 0x0($t2)
/* 2AEC */ lw     $t9, 0x14($t3)  # gDLL_objfsa[4]
/* 2AF0 */ jalr   $t9
/* 2AF4 */ nop
/* 2AF8 */ lw     $gp, 0x28($sp)
/* 2AFC */ addiu  $v1, $zero, 0x1
.L2B00:
/* 2B00 */ bnez   $v1, .L2C54
/* 2B04 */ addiu  $t4, $sp, 0x3C
/* 2B08 */ lw     $t6, GOT_gDLL_baddiecontrol($gp)
/* 2B0C */ lw     $a1, 0x2C8($s1)
/* 2B10 */ addiu  $t5, $sp, 0x3A
/* 2B14 */ lw     $t6, 0x0($t6)
/* 2B18 */ sw     $t5, 0x14($sp)
/* 2B1C */ sw     $t4, 0x10($sp)
/* 2B20 */ lw     $t7, 0x0($t6)
/* 2B24 */ or     $a0, $s0, $zero
/* 2B28 */ addiu  $a2, $zero, 0x8
/* 2B2C */ lw     $t9, 0x14($t7)  # gDLL_baddiecontrol[4]
/* 2B30 */ addiu  $a3, $sp, 0x3E
/* 2B34 */ jalr   $t9
/* 2B38 */ nop
/* 2B3C */ lhu    $t8, 0x3A($sp)
/* 2B40 */ lw     $gp, 0x28($sp)
/* 2B44 */ lw     $t0, 0x44($sp)
/* 2B48 */ slti   $at, $t8, 0x38
/* 2B4C */ beql   $at, $zero, .L2BD8
/* 2B50 */ lw     $t1, 0x44($sp)
/* 2B54 */ lbu    $t1, 0x3B0($t0)
/* 2B58 */ lhu    $t3, 0x3E($sp)
/* 2B5C */ andi   $t2, $t1, 0x4
/* 2B60 */ beqz   $t2, .L2BD4
/* 2B64 */ slti   $at, $t3, 0x4
/* 2B68 */ beqz   $at, .L2B9C
/* 2B6C */ nop
/* 2B70 */ lw     $t4, GOT_gDLL_objfsa($gp)
/* 2B74 */ or     $a0, $s0, $zero
/* 2B78 */ or     $a1, $s1, $zero
/* 2B7C */ lw     $t4, 0x0($t4)
/* 2B80 */ addiu  $a2, $zero, 0x8
/* 2B84 */ lw     $t5, 0x0($t4)
/* 2B88 */ lw     $t9, 0x14($t5)  # gDLL_objfsa[4]
/* 2B8C */ jalr   $t9
/* 2B90 */ nop
/* 2B94 */ b      .L2BC4
/* 2B98 */ lw     $gp, 0x28($sp)
.L2B9C:
/* 2B9C */ lw     $t6, GOT_gDLL_objfsa($gp)
/* 2BA0 */ or     $a0, $s0, $zero
/* 2BA4 */ or     $a1, $s1, $zero
/* 2BA8 */ lw     $t6, 0x0($t6)
/* 2BAC */ addiu  $a2, $zero, 0x9
/* 2BB0 */ lw     $t7, 0x0($t6)
/* 2BB4 */ lw     $t9, 0x14($t7)  # gDLL_objfsa[4]
/* 2BB8 */ jalr   $t9
/* 2BBC */ nop
/* 2BC0 */ lw     $gp, 0x28($sp)
.L2BC4:
/* 2BC4 */ lw     $t0, 0x44($sp)
/* 2BC8 */ addiu  $t8, $zero, 0x2
/* 2BCC */ b      .L2C54
/* 2BD0 */ sh     $t8, 0x3B6($t0)
.L2BD4:
/* 2BD4 */ lw     $t1, 0x44($sp)
.L2BD8:
/* 2BD8 */ lh     $t2, 0x3B6($t1)
/* 2BDC */ bnez   $t2, .L2C2C
/* 2BE0 */ nop
/* 2BE4 */ lbu    $t3, 0x3B0($t1)
/* 2BE8 */ andi   $t4, $t3, 0x2
/* 2BEC */ beqz   $t4, .L2C2C
/* 2BF0 */ nop
/* 2BF4 */ lw     $t5, GOT_gDLL_objfsa($gp)
/* 2BF8 */ or     $a0, $s0, $zero
/* 2BFC */ or     $a1, $s1, $zero
/* 2C00 */ lw     $t5, 0x0($t5)
/* 2C04 */ addiu  $a2, $zero, 0x7
/* 2C08 */ lw     $t6, 0x0($t5)
/* 2C0C */ lw     $t9, 0x14($t6)  # gDLL_objfsa[4]
/* 2C10 */ jalr   $t9
/* 2C14 */ nop
/* 2C18 */ lw     $t8, 0x44($sp)
/* 2C1C */ lw     $gp, 0x28($sp)
/* 2C20 */ addiu  $t7, $zero, 0x1
/* 2C24 */ b      .L2C54
/* 2C28 */ sh     $t7, 0x3B6($t8)
.L2C2C:
/* 2C2C */ lw     $t0, GOT_gDLL_objfsa($gp)
/* 2C30 */ or     $a0, $s0, $zero
/* 2C34 */ or     $a1, $s1, $zero
/* 2C38 */ lw     $t0, 0x0($t0)
/* 2C3C */ or     $a2, $zero, $zero
/* 2C40 */ lw     $t2, 0x0($t0)
/* 2C44 */ lw     $t9, 0x14($t2)  # gDLL_objfsa[4]
/* 2C48 */ jalr   $t9
/* 2C4C */ nop
/* 2C50 */ lw     $gp, 0x28($sp)
.L2C54:
/* 2C54 */ or     $v0, $zero, $zero
.L2C58:
/* 2C58 */ lw     $ra, 0x2C($sp)
/* 2C5C */ lw     $s0, 0x20($sp)
/* 2C60 */ lw     $s1, 0x24($sp)
/* 2C64 */ jr     $ra
/* 2C68 */ addiu  $sp, $sp, 0x48

# state 2: steps aside once, then move states 11 and 12
glabel GuardClaw_stateDistracted
/* 2C6C */ lui    $gp, 0x0
/* 2C70 */ ori    $gp, $gp, 0x0
/* 2C74 */ nop
/* 2C78 */ addiu  $sp, $sp, -0x28
/* 2C7C */ sw     $ra, 0x1C($sp)
/* 2C80 */ sw     $gp, 0x18($sp)
/* 2C84 */ sw     $a2, 0x30($sp)
/* 2C88 */ lw     $t6, 0xB8($a0)
/* 2C8C */ sw     $t6, 0x24($sp)
/* 2C90 */ lw     $v0, 0x54($a0)
/* 2C94 */ lh     $t7, 0x58($v0)
/* 2C98 */ ori    $t8, $t7, 0x1
/* 2C9C */ sh     $t8, 0x58($v0)
/* 2CA0 */ lb     $t9, 0x33A($a1)
/* 2CA4 */ bnel   $t9, $zero, .L2CBC
/* 2CA8 */ lh     $v0, 0x26C($a1)
/* 2CAC */ lh     $t0, 0x26C($a1)
/* 2CB0 */ bnel   $t0, $zero, .L2D64
/* 2CB4 */ or     $v0, $zero, $zero
/* 2CB8 */ lh     $v0, 0x26C($a1)
.L2CBC:
/* 2CBC */ addiu  $v1, $zero, 0xA
/* 2CC0 */ lw     $t1, 0x24($sp)
/* 2CC4 */ beq    $v1, $v0, .L2D00
/* 2CC8 */ nop
/* 2CCC */ lh     $t2, 0x3B6($t1)
/* 2CD0 */ addiu  $at, $zero, 0x3
/* 2CD4 */ beq    $t2, $at, .L2D00
/* 2CD8 */ nop
/* 2CDC */ lw     $t3, GOT_gDLL_objfsa($gp)
/* 2CE0 */ addiu  $a2, $zero, 0xA
/* 2CE4 */ lw     $t3, 0x0($t3)
/* 2CE8 */ lw     $t4, 0x0($t3)
/* 2CEC */ lw     $t9, 0x14($t4)  # gDLL_objfsa[4]
/* 2CF0 */ jalr   $t9
/* 2CF4 */ nop
/* 2CF8 */ b      .L2D54
/* 2CFC */ lw     $gp, 0x18($sp)
.L2D00:
/* 2D00 */ bne    $v1, $v0, .L2D2C
/* 2D04 */ addiu  $at, $zero, 0xB
/* 2D08 */ lw     $t5, GOT_gDLL_objfsa($gp)
/* 2D0C */ addiu  $a2, $zero, 0xB
/* 2D10 */ lw     $t5, 0x0($t5)
/* 2D14 */ lw     $t6, 0x0($t5)
/* 2D18 */ lw     $t9, 0x14($t6)  # gDLL_objfsa[4]
/* 2D1C */ jalr   $t9
/* 2D20 */ nop
/* 2D24 */ b      .L2D54
/* 2D28 */ lw     $gp, 0x18($sp)
.L2D2C:
/* 2D2C */ bnel   $v0, $at, .L2D58
/* 2D30 */ lw     $t1, 0x24($sp)
/* 2D34 */ lw     $t7, GOT_gDLL_objfsa($gp)
/* 2D38 */ addiu  $a2, $zero, 0xC
/* 2D3C */ lw     $t7, 0x0($t7)
/* 2D40 */ lw     $t8, 0x0($t7)
/* 2D44 */ lw     $t9, 0x14($t8)  # gDLL_objfsa[4]
/* 2D48 */ jalr   $t9
/* 2D4C */ nop
/* 2D50 */ lw     $gp, 0x18($sp)
.L2D54:
/* 2D54 */ lw     $t1, 0x24($sp)
.L2D58:
/* 2D58 */ addiu  $t0, $zero, 0x3
/* 2D5C */ sh     $t0, 0x3B6($t1)
/* 2D60 */ or     $v0, $zero, $zero
.L2D64:
/* 2D64 */ lw     $ra, 0x1C($sp)
/* 2D68 */ addiu  $sp, $sp, 0x28
/* 2D6C */ jr     $ra
/* 2D70 */ nop

# stores a function and a value; print calls the function after drawing
# export 9
glabel GuardClaw_setDrawCallback
/* 2D74 */ lw     $v0, 0xB8($a0)
/* 2D78 */ lw     $v1, 0x3F4($v0)
/* 2D7C */ sw     $a1, 0x4($v1)
/* 2D80 */ sw     $a2, 0x0($v1)
/* 2D84 */ jr     $ra
/* 2D88 */ nop

# state 3: steps aside once and stays there
glabel GuardClaw_stateLetPass
/* 2D8C */ lui    $gp, 0x0
/* 2D90 */ ori    $gp, $gp, 0x0
/* 2D94 */ nop
/* 2D98 */ addiu  $sp, $sp, -0x28
/* 2D9C */ sw     $ra, 0x1C($sp)
/* 2DA0 */ sw     $gp, 0x18($sp)
/* 2DA4 */ sw     $a2, 0x30($sp)
/* 2DA8 */ lw     $v0, 0x54($a0)
/* 2DAC */ lw     $v1, 0xB8($a0)
/* 2DB0 */ lh     $t6, 0x58($v0)
/* 2DB4 */ ori    $t7, $t6, 0x1
/* 2DB8 */ sh     $t7, 0x58($v0)
/* 2DBC */ lb     $t8, 0x33A($a1)
/* 2DC0 */ bnel   $t8, $zero, .L2DD8
/* 2DC4 */ lh     $t0, 0x26C($a1)
/* 2DC8 */ lh     $t9, 0x26C($a1)
/* 2DCC */ bnel   $t9, $zero, .L2E28
/* 2DD0 */ or     $v0, $zero, $zero
/* 2DD4 */ lh     $t0, 0x26C($a1)
.L2DD8:
/* 2DD8 */ addiu  $at, $zero, 0xA
/* 2DDC */ beql   $t0, $at, .L2E20
/* 2DE0 */ addiu  $t4, $zero, 0x4
/* 2DE4 */ lh     $t1, 0x3B6($v1)
/* 2DE8 */ addiu  $at, $zero, 0x4
/* 2DEC */ beql   $t1, $at, .L2E20
/* 2DF0 */ addiu  $t4, $zero, 0x4
/* 2DF4 */ lw     $t2, GOT_gDLL_objfsa($gp)
/* 2DF8 */ sw     $v1, 0x24($sp)
/* 2DFC */ addiu  $a2, $zero, 0xA
/* 2E00 */ lw     $t2, 0x0($t2)
/* 2E04 */ lw     $t3, 0x0($t2)
/* 2E08 */ lw     $t9, 0x14($t3)  # gDLL_objfsa[4]
/* 2E0C */ jalr   $t9
/* 2E10 */ nop
/* 2E14 */ lw     $gp, 0x18($sp)
/* 2E18 */ lw     $v1, 0x24($sp)
/* 2E1C */ addiu  $t4, $zero, 0x4
.L2E20:
/* 2E20 */ sh     $t4, 0x3B6($v1)
/* 2E24 */ or     $v0, $zero, $zero
.L2E28:
/* 2E28 */ lw     $ra, 0x1C($sp)
/* 2E2C */ addiu  $sp, $sp, 0x28
/* 2E30 */ jr     $ra
/* 2E34 */ nop
/* 2E38 */ nop
/* 2E3C */ nop

dll_rodata
ro_0:
    .asciz "BADDIE:GuardClaw Unknown message [%d]\n"
    .balign 4
ro_28:
    .word 0x3C23D70A  # 0.01f
ro_2C:
    .word 0x3BA3D70A  # 0.005f
ro_30:
    .word 0x3BA3D70A  # 0.005f
ro_34:
    .word 0x3BA3D70A  # 0.005f
ro_38:
    .word 0x3CCCCCCD  # 0.025f
ro_3C:
    .word 0x3C343958  # 0.011f
ro_40:
    .word 0x3CCCCCCD  # 0.025f
ro_44:
    .word 0x3CCCCCCD  # 0.025f
ro_48:
    .word 0x3C343958  # 0.011f
ro_4C:
    .word 0x3CCCCCCD  # 0.025f
ro_50:
    .word 0x3C0B4396  # 0.0085f
ro_54:
    .word 0x3C0B4396  # 0.0085f
ro_58:
    .word 0x3C23D70A  # 0.01f
ro_5C:
    .word 0x3C343958  # 0.011f
ro_60:
    .word 0x3C343958  # 0.011f
ro_64:
    .word 0x3C343958  # 0.011f
ro_68:
    .word 0x3C343958  # 0.011f
ro_6C:
    .word 0x3C343958  # 0.011f
ro_70:
    .word 0xBC343958  # -0.011f
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000

dll_data
data_0:
    .word 0x0000035F
    .word 0x00000360
    .word 0x0000035E
data_C:
    .word 0x0000035D
    .word 0x00000361
    .word 0x00000366
    .word 0x00000367
data_1C:
    .word 0x00000362
    .word 0x00000363
    .word 0x00000365
data_28:
    .word 0x00000009
    .word 0x00000009
    .word 0x00000009
    .word 0x00000008
    .word 0x00000009
    .word 0x00000008
    .word 0x00000009
    .word 0x00000008
    .word 0x00000009
    .word 0x00000008
    .word 0x00000009
    .word 0x00000008
    .word 0x00000009
    .word 0x00000008
    .word 0x00000000
    .word 0x00000008
    .word 0x00000009
    .word 0x00000008
    .word 0x00000009
    .word 0x00000008
    .word 0x00000009
    .word 0x00000008
    .word 0x00000008
    .word 0x00000009
    .word 0x00000008
    .word 0x00000008
    .word 0x00000008
    .word 0x00000008
data_98:
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x41C80000  # 25f
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000

dll_bss
bss_0: .space 0x38
bss_38: .space 0x18
