# DLL 222 (id 0x800D): SnowWormSmall (objects: SnowWormSmall)
# text 0x25E0, rodata 0x60, data 0xE0, bss 0x50
.include "dll.inc"

dll_header 9, 1, 1
dll_ctor   SnowWormSmall_ctor
dll_dtor   SnowWormSmall_dtor
dll_export SnowWormSmall_setup  # 0
dll_export SnowWormSmall_control  # 1
dll_export SnowWormSmall_update  # 2
dll_export SnowWormSmall_print  # 3
dll_export SnowWormSmall_free  # 4
dll_export SnowWormSmall_getModelFlags  # 5
dll_export SnowWormSmall_getStateSize  # 6
dll_export SnowWormSmall_getMoveState  # 7
dll_export SnowWormSmall_receiveOrder  # 8
dll_header_end

dll_got
got_import gDLL_baddiecontrol, 0x10
got_import mathRnd, 0x14
got_import objSetAnim, 0x18
got_import gDLL_objfsa, 0x1C
got_import objHitsOff, 0x20
got_import gDLL_gameplay, 0x24
got_import gDLL_amsfx, 0x28
got_import gDLL_animseq, 0x2C
got_import gDLL_newday, 0x30
got_import objSetNextColour, 0x34
got_import objDrawModel, 0x38
got_import gDLL_partpoints, 0x3C
got_import objFreeObjectType, 0x40
got_import objFreeObject, 0x44
got_import objGetPlayer, 0x48
got_import sqrtf, 0x4C
got_import gDLL_partfx, 0x50
got_import D_8008C958, 0x54
got_import objNewPlacement, 0x58
got_import objSetupObject, 0x5C
got_import osTvType, 0x60
got_import objGetList, 0x64
got_import bitTableSet, 0x68
got_import objHitsOn, 0x6C
got_import objSetAttack, 0x70
got_import hitAddExtraObject, 0x74
got_import objSendMessageToAll, 0x78
dll_gp_relocs
    .word SnowWormSmall_initStates
    .word SnowWormSmall_ctor
    .word SnowWormSmall_setup
    .word SnowWormSmall_control
    .word SnowWormSmall_print
    .word SnowWormSmall_free
    .word SnowWormSmall_receiveOrder
    .word SnowWormSmall_updateCommon
    .word SnowWormSmall_updateFight
    .word SnowWormSmall_lookForTarget
    .word SnowWormSmall_doEffects
    .word SnowWormSmall_createSpit
    .word SnowWormSmall_countOthers
    .word SnowWormSmall_wakeOthers
    .word SnowWormSmall_moveStateRise
    .word SnowWormSmall_moveStateWithdraw
    .word SnowWormSmall_moveStateBite
    .word SnowWormSmall_moveStateWait
    .word SnowWormSmall_moveStateSpit
    .word SnowWormSmall_moveStateHurt
    .word SnowWormSmall_moveStateDie
    .word SnowWormSmall_stateRise
    .word SnowWormSmall_stateDie
    .word SnowWormSmall_stateDead
    .word SnowWormSmall_stateWithdraw
    .word SnowWormSmall_stateFight
dll_data_relocs
dll_got_end

dll_text

# fills the tables of 7 move states and 6 logic states
glabel SnowWormSmall_initStates
/* 0000 */ lui    $gp, 0x0
/* 0004 */ ori    $gp, $gp, 0x0
/* 0008 */ nop
/* 000C */ lw     $v0, GOT_bss($gp)
/* 0010 */ lw     $v1, GOT_bss($gp)
/* 0014 */ addiu  $v0, $v0, %lo(bss_0)
/* 0018 */ addiu  $v1, $v1, %lo(bss_20)
/* 001C */ lw     $t6, GOT_text($gp)
/* 0020 */ lw     $t7, GOT_text($gp)
/* 0024 */ lw     $t8, GOT_text($gp)
/* 0028 */ addiu  $t6, $t6, %lo(SnowWormSmall_moveStateRise)
/* 002C */ addiu  $t7, $t7, %lo(SnowWormSmall_moveStateWithdraw)
/* 0030 */ addiu  $t8, $t8, %lo(SnowWormSmall_moveStateBite)
/* 0034 */ sw     $t6, 0x0($v0)
/* 0038 */ sw     $t7, 0x4($v0)
/* 003C */ sw     $t8, 0x8($v0)
/* 0040 */ lw     $t9, GOT_text($gp)
/* 0044 */ lw     $t0, GOT_text($gp)
/* 0048 */ lw     $t1, GOT_text($gp)
/* 004C */ lw     $t2, GOT_text($gp)
/* 0050 */ lw     $t3, GOT_text($gp)
/* 0054 */ lw     $t4, GOT_text($gp)
/* 0058 */ lw     $t5, GOT_text($gp)
/* 005C */ lw     $t6, GOT_text($gp)
/* 0060 */ lw     $t7, GOT_text($gp)
/* 0064 */ lw     $t8, GOT_text($gp)
/* 0068 */ addiu  $t9, $t9, %lo(SnowWormSmall_moveStateWait)
/* 006C */ addiu  $t0, $t0, %lo(SnowWormSmall_moveStateSpit)
/* 0070 */ addiu  $t1, $t1, %lo(SnowWormSmall_moveStateHurt)
/* 0074 */ addiu  $t2, $t2, %lo(SnowWormSmall_moveStateDie)
/* 0078 */ addiu  $t3, $t3, %lo(SnowWormSmall_stateRise)
/* 007C */ addiu  $t4, $t4, %lo(SnowWormSmall_stateHurt)
/* 0080 */ addiu  $t5, $t5, %lo(SnowWormSmall_stateDie)
/* 0084 */ addiu  $t6, $t6, %lo(SnowWormSmall_stateDead)
/* 0088 */ addiu  $t7, $t7, %lo(SnowWormSmall_stateWithdraw)
/* 008C */ addiu  $t8, $t8, %lo(SnowWormSmall_stateFight)
/* 0090 */ sw     $t9, 0xC($v0)
/* 0094 */ sw     $t0, 0x10($v0)
/* 0098 */ sw     $t1, 0x14($v0)
/* 009C */ sw     $t2, 0x18($v0)
/* 00A0 */ sw     $t3, 0x0($v1)
/* 00A4 */ sw     $t4, 0x4($v1)
/* 00A8 */ sw     $t5, 0x8($v1)
/* 00AC */ sw     $t6, 0xC($v1)
/* 00B0 */ sw     $t7, 0x10($v1)
/* 00B4 */ sw     $t8, 0x14($v1)
/* 00B8 */ jr     $ra
/* 00BC */ nop

glabel SnowWormSmall_ctor
/* 00C0 */ lui    $gp, 0x0
/* 00C4 */ ori    $gp, $gp, 0x0
/* 00C8 */ nop
/* 00CC */ addiu  $sp, $sp, -0x20
/* 00D0 */ sw     $ra, 0x1C($sp)
/* 00D4 */ sw     $gp, 0x18($sp)
/* 00D8 */ sw     $a0, 0x20($sp)
/* 00DC */ lw     $t9, GOT_text($gp)
/* 00E0 */ addiu  $t9, $t9, %lo(SnowWormSmall_initStates)
/* 00E4 */ jalr   $t9
/* 00E8 */ nop
/* 00EC */ lw     $gp, 0x18($sp)
/* 00F0 */ lw     $ra, 0x1C($sp)
/* 00F4 */ addiu  $sp, $sp, 0x20
/* 00F8 */ jr     $ra
/* 00FC */ nop

glabel SnowWormSmall_dtor
/* 0100 */ sw     $a0, 0x0($sp)
/* 0104 */ jr     $ra
/* 0108 */ nop

# export 0
glabel SnowWormSmall_setup
/* 010C */ lui    $gp, 0x0
/* 0110 */ ori    $gp, $gp, 0x0
/* 0114 */ nop
/* 0118 */ addiu  $sp, $sp, -0x40
/* 011C */ sw     $s0, 0x28($sp)
/* 0120 */ or     $s0, $a0, $zero
/* 0124 */ sw     $ra, 0x34($sp)
/* 0128 */ sw     $gp, 0x30($sp)
/* 012C */ sw     $s1, 0x2C($sp)
/* 0130 */ lw     $s1, 0xB8($s0)
/* 0134 */ beqz   $a2, .L140
/* 0138 */ addiu  $v0, $zero, 0x6
/* 013C */ addiu  $v0, $zero, 0x7
.L140:
/* 0140 */ lbu    $t6, 0x2B($a1)
/* 0144 */ addiu  $t0, $zero, 0x6
/* 0148 */ addiu  $t1, $zero, 0x102
/* 014C */ andi   $t7, $t6, 0x20
/* 0150 */ bnez   $t7, .L160
/* 0154 */ lui    $at, 0x41A0
/* 0158 */ ori    $t8, $v0, 0x8
/* 015C */ andi   $v0, $t8, 0xFF
.L160:
/* 0160 */ lw     $t2, GOT_gDLL_baddiecontrol($gp)
/* 0164 */ mtc1   $at, $f4
/* 0168 */ sw     $t0, 0x10($sp)
/* 016C */ lw     $t2, 0x0($t2)
/* 0170 */ sw     $t1, 0x14($sp)
/* 0174 */ sw     $v0, 0x18($sp)
/* 0178 */ swc1   $f4, 0x1C($sp)
/* 017C */ lw     $t3, 0x0($t2)
/* 0180 */ or     $a0, $s0, $zero
/* 0184 */ or     $a2, $s1, $zero
/* 0188 */ lw     $t9, 0x58($t3)  # gDLL_baddiecontrol[21]
/* 018C */ addiu  $a3, $zero, 0x7
/* 0190 */ jalr   $t9
/* 0194 */ nop
/* 0198 */ lw     $gp, 0x30($sp)
/* 019C */ sw     $zero, 0xBC($s0)
/* 01A0 */ lw     $t4, 0x3F4($s1)
/* 01A4 */ lw     $t9, GOT_mathRnd($gp)
/* 01A8 */ addiu  $a0, $zero, 0xA
/* 01AC */ addiu  $a1, $zero, 0x12C
/* 01B0 */ jalr   $t9
/* 01B4 */ sw     $t4, 0x38($sp)
/* 01B8 */ mtc1   $v0, $f6
/* 01BC */ lw     $t5, 0x38($sp)
/* 01C0 */ lw     $gp, 0x30($sp)
/* 01C4 */ cvt.s.w $f8, $f6
/* 01C8 */ or     $a0, $s0, $zero
/* 01CC */ addiu  $a1, $zero, 0x8
/* 01D0 */ addiu  $a2, $zero, 0x0
/* 01D4 */ or     $a3, $zero, $zero
/* 01D8 */ swc1   $f8, 0x0($t5)
/* 01DC */ lw     $t9, GOT_objSetAnim($gp)
/* 01E0 */ jalr   $t9
/* 01E4 */ nop
/* 01E8 */ lw     $gp, 0x30($sp)
/* 01EC */ lbu    $t6, 0xAF($s0)
/* 01F0 */ or     $a0, $s0, $zero
/* 01F4 */ lw     $t8, GOT_gDLL_objfsa($gp)
/* 01F8 */ ori    $t7, $t6, 0x8
/* 01FC */ sb     $t7, 0xAF($s0)
/* 0200 */ lw     $t8, 0x0($t8)
/* 0204 */ or     $a1, $s1, $zero
/* 0208 */ or     $a2, $zero, $zero
/* 020C */ lw     $t0, 0x0($t8)
/* 0210 */ lw     $t9, 0x14($t0)  # gDLL_objfsa[4]
/* 0214 */ jalr   $t9
/* 0218 */ nop
/* 021C */ lw     $gp, 0x30($sp)
/* 0220 */ sh     $zero, 0x268($s1)
/* 0224 */ sb     $zero, 0x25B($s1)
/* 0228 */ lw     $t9, GOT_objHitsOff($gp)
/* 022C */ or     $a0, $s0, $zero
/* 0230 */ jalr   $t9
/* 0234 */ nop
/* 0238 */ lw     $gp, 0x30($sp)
/* 023C */ lw     $ra, 0x34($sp)
/* 0240 */ lw     $s0, 0x28($sp)
/* 0244 */ lw     $s1, 0x2C($sp)
/* 0248 */ jr     $ra
/* 024C */ addiu  $sp, $sp, 0x40

# export 1
glabel SnowWormSmall_control
/* 0250 */ lui    $gp, 0x0
/* 0254 */ ori    $gp, $gp, 0x0
/* 0258 */ nop
/* 025C */ addiu  $sp, $sp, -0x48
/* 0260 */ sw     $s0, 0x24($sp)
/* 0264 */ or     $s0, $a0, $zero
/* 0268 */ sw     $ra, 0x34($sp)
/* 026C */ sw     $gp, 0x30($sp)
/* 0270 */ sw     $s2, 0x2C($sp)
/* 0274 */ sw     $s1, 0x28($sp)
/* 0278 */ lw     $t6, 0xDC($s0)
/* 027C */ lw     $s1, 0xB8($s0)
/* 0280 */ lw     $s2, 0x4C($s0)
/* 0284 */ beql   $t6, $zero, .L39C
/* 0288 */ lw     $t3, 0xE0($s0)
/* 028C */ lh     $t7, 0x268($s1)
/* 0290 */ addiu  $at, $zero, 0x3
/* 0294 */ bne    $t7, $at, .L2AC
/* 0298 */ nop
/* 029C */ lbu    $t8, 0x3B0($s1)
/* 02A0 */ andi   $t9, $t8, 0x1
/* 02A4 */ beql   $t9, $zero, .L4DC
/* 02A8 */ lw     $ra, 0x34($sp)
.L2AC:
/* 02AC */ lw     $t0, GOT_gDLL_gameplay($gp)
/* 02B0 */ lw     $a0, 0x14($s2)
/* 02B4 */ lw     $t0, 0x0($t0)
/* 02B8 */ lw     $t1, 0x0($t0)
/* 02BC */ lw     $t9, 0x68($t1)  # gDLL_gameplay[25]
/* 02C0 */ jalr   $t9
/* 02C4 */ nop
/* 02C8 */ beqz   $v0, .L4D8
/* 02CC */ lw     $gp, 0x30($sp)
/* 02D0 */ lw     $t5, GOT_gDLL_baddiecontrol($gp)
/* 02D4 */ lui    $at, 0x41A0
/* 02D8 */ mtc1   $at, $f4
/* 02DC */ lw     $t5, 0x0($t5)
/* 02E0 */ addiu  $t2, $zero, 0x6
/* 02E4 */ addiu  $t3, $zero, 0x102
/* 02E8 */ addiu  $t4, $zero, 0x26
/* 02EC */ sw     $t4, 0x18($sp)
/* 02F0 */ sw     $t3, 0x14($sp)
/* 02F4 */ sw     $t2, 0x10($sp)
/* 02F8 */ swc1   $f4, 0x1C($sp)
/* 02FC */ lw     $t6, 0x0($t5)
/* 0300 */ or     $a0, $s0, $zero
/* 0304 */ or     $a1, $s2, $zero
/* 0308 */ lw     $t9, 0x58($t6)  # gDLL_baddiecontrol[21]
/* 030C */ or     $a2, $s1, $zero
/* 0310 */ addiu  $a3, $zero, 0x7
/* 0314 */ jalr   $t9
/* 0318 */ nop
/* 031C */ lw     $gp, 0x30($sp)
/* 0320 */ sh     $zero, 0x3B6($s1)
/* 0324 */ sw     $zero, 0x18($sp)
/* 0328 */ lw     $t7, GOT_gDLL_amsfx($gp)
/* 032C */ sw     $zero, 0x14($sp)
/* 0330 */ sw     $zero, 0x10($sp)
/* 0334 */ lw     $t7, 0x0($t7)
/* 0338 */ or     $a0, $s0, $zero
/* 033C */ addiu  $a1, $zero, 0xB20
/* 0340 */ lw     $t8, 0x0($t7)
/* 0344 */ addiu  $a2, $zero, 0x7F
/* 0348 */ or     $a3, $zero, $zero
/* 034C */ lw     $t9, 0xC($t8)  # gDLL_amsfx[2]
/* 0350 */ jalr   $t9
/* 0354 */ nop
/* 0358 */ lw     $gp, 0x30($sp)
/* 035C */ or     $a0, $s0, $zero
/* 0360 */ addiu  $a1, $zero, 0x8
/* 0364 */ lw     $t9, GOT_objSetAnim($gp)
/* 0368 */ addiu  $a2, $zero, 0x0
/* 036C */ addiu  $a3, $zero, 0x10
/* 0370 */ jalr   $t9
/* 0374 */ nop
/* 0378 */ lw     $gp, 0x30($sp)
/* 037C */ sb     $zero, 0x33A($s1)
/* 0380 */ lbu    $t1, 0xAF($s0)
/* 0384 */ addiu  $t0, $zero, 0xFF
/* 0388 */ sb     $t0, 0x36($s0)
/* 038C */ ori    $t2, $t1, 0x8
/* 0390 */ b      .L4D8
/* 0394 */ sb     $t2, 0xAF($s0)
/* 0398 */ lw     $t3, 0xE0($s0)
.L39C:
/* 039C */ bnez   $t3, .L3F0
/* 03A0 */ nop
/* 03A4 */ lwc1   $f6, 0x8($s2)
/* 03A8 */ lw     $t4, GOT_gDLL_animseq($gp)
/* 03AC */ or     $a1, $s0, $zero
/* 03B0 */ swc1   $f6, 0xC($s0)
/* 03B4 */ lwc1   $f8, 0xC($s2)
/* 03B8 */ addiu  $a2, $zero, -0x1
/* 03BC */ swc1   $f8, 0x10($s0)
/* 03C0 */ lwc1   $f10, 0x10($s2)
/* 03C4 */ swc1   $f10, 0x14($s0)
/* 03C8 */ lw     $t4, 0x0($t4)
/* 03CC */ lb     $a0, 0x2E($s2)
/* 03D0 */ lw     $t5, 0x0($t4)
/* 03D4 */ lw     $t9, 0x48($t5)  # gDLL_animseq[17]
/* 03D8 */ jalr   $t9
/* 03DC */ nop
/* 03E0 */ lw     $gp, 0x30($sp)
/* 03E4 */ addiu  $t6, $zero, 0x1
/* 03E8 */ b      .L4D8
/* 03EC */ sw     $t6, 0xE0($s0)
.L3F0:
/* 03F0 */ lw     $t7, GOT_gDLL_baddiecontrol($gp)
/* 03F4 */ or     $a0, $s0, $zero
/* 03F8 */ or     $a1, $s1, $zero
/* 03FC */ lw     $t7, 0x0($t7)
/* 0400 */ or     $a2, $zero, $zero
/* 0404 */ lw     $t8, 0x0($t7)
/* 0408 */ lw     $t9, 0x30($t8)  # gDLL_baddiecontrol[11]
/* 040C */ jalr   $t9
/* 0410 */ nop
/* 0414 */ bnez   $v0, .L424
/* 0418 */ lw     $gp, 0x30($sp)
/* 041C */ b      .L4D8
/* 0420 */ sh     $zero, 0x3B6($s1)
.L424:
/* 0424 */ lbu    $t0, 0x3B0($s1)
/* 0428 */ andi   $t1, $t0, 0x10
/* 042C */ beqz   $t1, .L460
/* 0430 */ nop
/* 0434 */ lw     $t2, GOT_gDLL_newday($gp)
/* 0438 */ addiu  $a0, $sp, 0x38
/* 043C */ lw     $t2, 0x0($t2)
/* 0440 */ lw     $t3, 0x0($t2)
/* 0444 */ lw     $t9, 0x24($t3)  # gDLL_newday[8]
/* 0448 */ jalr   $t9
/* 044C */ nop
/* 0450 */ bnez   $v0, .L460
/* 0454 */ lw     $gp, 0x30($sp)
/* 0458 */ b      .L4D8
/* 045C */ sh     $zero, 0x3B6($s1)
.L460:
/* 0460 */ lw     $t9, GOT_text($gp)
/* 0464 */ or     $a0, $s0, $zero
/* 0468 */ or     $a1, $s1, $zero
/* 046C */ addiu  $t9, $t9, %lo(SnowWormSmall_updateCommon)
/* 0470 */ jalr   $t9
/* 0474 */ or     $a2, $s1, $zero
/* 0478 */ lh     $t4, 0x3B6($s1)
/* 047C */ lw     $gp, 0x30($sp)
/* 0480 */ bnez   $t4, .L4A8
/* 0484 */ nop
/* 0488 */ lw     $t9, GOT_text($gp)
/* 048C */ or     $a0, $s0, $zero
/* 0490 */ or     $a1, $s1, $zero
/* 0494 */ addiu  $t9, $t9, %lo(SnowWormSmall_lookForTarget)
/* 0498 */ jalr   $t9
/* 049C */ or     $a2, $s1, $zero
/* 04A0 */ b      .L4C4
/* 04A4 */ lw     $gp, 0x30($sp)
.L4A8:
/* 04A8 */ lw     $t9, GOT_text($gp)
/* 04AC */ or     $a0, $s0, $zero
/* 04B0 */ or     $a1, $s1, $zero
/* 04B4 */ addiu  $t9, $t9, %lo(SnowWormSmall_updateFight)
/* 04B8 */ jalr   $t9
/* 04BC */ or     $a2, $s1, $zero
/* 04C0 */ lw     $gp, 0x30($sp)
.L4C4:
/* 04C4 */ lui    $at, 0x4000
/* 04C8 */ mtc1   $at, $f18
/* 04CC */ lwc1   $f16, 0xC($s2)
/* 04D0 */ sub.s  $f4, $f16, $f18
/* 04D4 */ swc1   $f4, 0x10($s0)
.L4D8:
/* 04D8 */ lw     $ra, 0x34($sp)
.L4DC:
/* 04DC */ lw     $s0, 0x24($sp)
/* 04E0 */ lw     $s1, 0x28($sp)
/* 04E4 */ lw     $s2, 0x2C($sp)
/* 04E8 */ jr     $ra
/* 04EC */ addiu  $sp, $sp, 0x48

# export 2
glabel SnowWormSmall_update
/* 04F0 */ sw     $a0, 0x0($sp)
/* 04F4 */ jr     $ra
/* 04F8 */ nop

# export 3
glabel SnowWormSmall_print
/* 04FC */ lui    $gp, 0x0
/* 0500 */ ori    $gp, $gp, 0x0
/* 0504 */ nop
/* 0508 */ addiu  $sp, $sp, -0x38
/* 050C */ sw     $s1, 0x24($sp)
/* 0510 */ or     $s1, $a0, $zero
/* 0514 */ sw     $ra, 0x2C($sp)
/* 0518 */ sw     $gp, 0x28($sp)
/* 051C */ sw     $s0, 0x20($sp)
/* 0520 */ sw     $a1, 0x3C($sp)
/* 0524 */ sw     $a2, 0x40($sp)
/* 0528 */ sw     $a3, 0x44($sp)
/* 052C */ lb     $t6, 0x4F($sp)
/* 0530 */ lw     $s0, 0xB8($s1)
/* 0534 */ beql   $t6, $zero, .L6D8
/* 0538 */ lw     $ra, 0x2C($sp)
/* 053C */ lw     $t7, 0xDC($s1)
/* 0540 */ bnel   $t7, $zero, .L6D8
/* 0544 */ lw     $ra, 0x2C($sp)
/* 0548 */ lh     $t8, 0x3B6($s0)
/* 054C */ beql   $t8, $zero, .L6D8
/* 0550 */ lw     $ra, 0x2C($sp)
/* 0554 */ lwc1   $f0, 0x3E8($s0)
/* 0558 */ mtc1   $zero, $f4
/* 055C */ addiu  $a3, $zero, 0x1
/* 0560 */ c.eq.s $f4, $f0
/* 0564 */ nop
/* 0568 */ bc1t   .L610
/* 056C */ nop
/* 0570 */ cfc1   $t9, $31
/* 0574 */ ctc1   $a3, $31
/* 0578 */ addiu  $a0, $zero, 0xC8
/* 057C */ or     $a1, $zero, $zero
/* 0580 */ cvt.w.s $f6, $f0
/* 0584 */ or     $a2, $zero, $zero
/* 0588 */ lui    $at, 0x4F00
/* 058C */ cfc1   $a3, $31
/* 0590 */ nop
/* 0594 */ andi   $a3, $a3, 0x78
/* 0598 */ beql   $a3, $zero, .L5E8
/* 059C */ mfc1   $a3, $f6
/* 05A0 */ mtc1   $at, $f6
/* 05A4 */ addiu  $a3, $zero, 0x1
/* 05A8 */ sub.s  $f6, $f0, $f6
/* 05AC */ ctc1   $a3, $31
/* 05B0 */ nop
/* 05B4 */ cvt.w.s $f6, $f6
/* 05B8 */ cfc1   $a3, $31
/* 05BC */ nop
/* 05C0 */ andi   $a3, $a3, 0x78
/* 05C4 */ bnez   $a3, .L5DC
/* 05C8 */ nop
/* 05CC */ mfc1   $a3, $f6
/* 05D0 */ lui    $at, 0x8000
/* 05D4 */ b      .L5F4
/* 05D8 */ or     $a3, $a3, $at
.L5DC:
/* 05DC */ b      .L5F4
/* 05E0 */ addiu  $a3, $zero, -0x1
/* 05E4 */ mfc1   $a3, $f6
.L5E8:
/* 05E8 */ nop
/* 05EC */ bltz   $a3, .L5DC
/* 05F0 */ nop
.L5F4:
/* 05F4 */ ctc1   $t9, $31
/* 05F8 */ lw     $t9, GOT_objSetNextColour($gp)
/* 05FC */ andi   $t0, $a3, 0xFF
/* 0600 */ or     $a3, $t0, $zero
/* 0604 */ jalr   $t9
/* 0608 */ nop
/* 060C */ lw     $gp, 0x28($sp)
.L610:
/* 0610 */ lw     $t9, GOT_objDrawModel($gp)
/* 0614 */ lui    $at, 0x3F80
/* 0618 */ mtc1   $at, $f8
/* 061C */ lw     $t1, 0x48($sp)
/* 0620 */ or     $a0, $s1, $zero
/* 0624 */ lw     $a1, 0x3C($sp)
/* 0628 */ lw     $a2, 0x40($sp)
/* 062C */ lw     $a3, 0x44($sp)
/* 0630 */ sw     $t1, 0x10($sp)
/* 0634 */ jalr   $t9
/* 0638 */ swc1   $f8, 0x14($sp)
/* 063C */ lhu    $v0, 0x3B2($s0)
/* 0640 */ lw     $gp, 0x28($sp)
/* 0644 */ andi   $t2, $v0, 0x60
/* 0648 */ beqz   $t2, .L6D4
/* 064C */ andi   $t3, $v0, 0x20
/* 0650 */ beqz   $t3, .L6AC
/* 0654 */ nop
/* 0658 */ lw     $t4, GOT_gDLL_partpoints($gp)
/* 065C */ addiu  $a2, $s0, 0x3E8
/* 0660 */ sw     $a2, 0x30($sp)
/* 0664 */ lw     $t4, 0x0($t4)
/* 0668 */ or     $a0, $s1, $zero
/* 066C */ addiu  $a1, $zero, 0x330
/* 0670 */ lw     $t5, 0x0($t4)
/* 0674 */ lw     $t9, 0xC($t5)  # gDLL_partpoints[2]
/* 0678 */ jalr   $t9
/* 067C */ nop
/* 0680 */ lw     $gp, 0x28($sp)
/* 0684 */ lw     $a2, 0x30($sp)
/* 0688 */ or     $a0, $s1, $zero
/* 068C */ lw     $t6, GOT_gDLL_partpoints($gp)
/* 0690 */ addiu  $a1, $zero, 0x330
/* 0694 */ lw     $t6, 0x0($t6)
/* 0698 */ lw     $t7, 0x0($t6)
/* 069C */ lw     $t9, 0xC($t7)  # gDLL_partpoints[2]
/* 06A0 */ jalr   $t9
/* 06A4 */ nop
/* 06A8 */ lw     $gp, 0x28($sp)
.L6AC:
/* 06AC */ lw     $t8, GOT_gDLL_partpoints($gp)
/* 06B0 */ or     $a0, $s1, $zero
/* 06B4 */ addiu  $a1, $zero, 0x32F
/* 06B8 */ lw     $t8, 0x0($t8)
/* 06BC */ addiu  $a2, $s0, 0x3E8
/* 06C0 */ lw     $t0, 0x0($t8)
/* 06C4 */ lw     $t9, 0xC($t0)  # gDLL_partpoints[2]
/* 06C8 */ jalr   $t9
/* 06CC */ nop
/* 06D0 */ lw     $gp, 0x28($sp)
.L6D4:
/* 06D4 */ lw     $ra, 0x2C($sp)
.L6D8:
/* 06D8 */ lw     $s0, 0x20($sp)
/* 06DC */ lw     $s1, 0x24($sp)
/* 06E0 */ jr     $ra
/* 06E4 */ addiu  $sp, $sp, 0x38

# export 4
glabel SnowWormSmall_free
/* 06E8 */ lui    $gp, 0x0
/* 06EC */ ori    $gp, $gp, 0x0
/* 06F0 */ nop
/* 06F4 */ addiu  $sp, $sp, -0x28
/* 06F8 */ sw     $ra, 0x1C($sp)
/* 06FC */ sw     $gp, 0x18($sp)
/* 0700 */ sw     $a1, 0x2C($sp)
/* 0704 */ or     $a3, $a0, $zero
/* 0708 */ lw     $t9, GOT_objFreeObjectType($gp)
/* 070C */ lw     $t6, 0xB8($a3)
/* 0710 */ sw     $a3, 0x28($sp)
/* 0714 */ or     $a0, $a3, $zero
/* 0718 */ addiu  $a1, $zero, 0x4
/* 071C */ jalr   $t9
/* 0720 */ sw     $t6, 0x24($sp)
/* 0724 */ lw     $a3, 0x28($sp)
/* 0728 */ lw     $gp, 0x18($sp)
/* 072C */ lw     $a0, 0xC8($a3)
/* 0730 */ beqz   $a0, .L754
/* 0734 */ nop
/* 0738 */ lw     $t9, GOT_objFreeObject($gp)
/* 073C */ sw     $a3, 0x28($sp)
/* 0740 */ jalr   $t9
/* 0744 */ nop
/* 0748 */ lw     $a3, 0x28($sp)
/* 074C */ lw     $gp, 0x18($sp)
/* 0750 */ sw     $zero, 0xC8($a3)
.L754:
/* 0754 */ lw     $t7, GOT_gDLL_baddiecontrol($gp)
/* 0758 */ or     $a0, $a3, $zero
/* 075C */ lw     $a1, 0x24($sp)
/* 0760 */ lw     $t7, 0x0($t7)
/* 0764 */ addiu  $a2, $zero, 0x20
/* 0768 */ lw     $t8, 0x0($t7)
/* 076C */ lw     $t9, 0x40($t8)  # gDLL_baddiecontrol[15]
/* 0770 */ jalr   $t9
/* 0774 */ nop
/* 0778 */ lw     $gp, 0x18($sp)
/* 077C */ lw     $ra, 0x1C($sp)
/* 0780 */ addiu  $sp, $sp, 0x28
/* 0784 */ jr     $ra
/* 0788 */ nop

# export 5
glabel SnowWormSmall_getModelFlags
/* 078C */ sw     $a0, 0x0($sp)
/* 0790 */ addiu  $v0, $zero, 0x49
/* 0794 */ jr     $ra
/* 0798 */ nop

# export 6
glabel SnowWormSmall_getStateSize
/* 079C */ sw     $a0, 0x0($sp)
/* 07A0 */ sw     $a1, 0x4($sp)
/* 07A4 */ addiu  $v0, $zero, 0x408
/* 07A8 */ jr     $ra
/* 07AC */ nop

# returns the number of the move state
# export 7
glabel SnowWormSmall_getMoveState
/* 07B0 */ sw     $a1, 0x4($sp)
/* 07B4 */ lw     $v1, 0xB8($a0)
/* 07B8 */ lh     $v0, 0x26C($v1)
/* 07BC */ jr     $ra
/* 07C0 */ nop

# 0x80 = its spit hit: sound and back into the ground; 0x81 = may come out (clears flag 4)
# export 8
glabel SnowWormSmall_receiveOrder
/* 07C4 */ lui    $gp, 0x0
/* 07C8 */ ori    $gp, $gp, 0x0
/* 07CC */ nop
/* 07D0 */ addiu  $sp, $sp, -0x30
/* 07D4 */ sw     $a1, 0x34($sp)
/* 07D8 */ andi   $t6, $a1, 0xFF
/* 07DC */ or     $a1, $t6, $zero
/* 07E0 */ sw     $ra, 0x2C($sp)
/* 07E4 */ sw     $gp, 0x28($sp)
/* 07E8 */ sw     $s0, 0x24($sp)
/* 07EC */ sw     $a2, 0x38($sp)
/* 07F0 */ addiu  $at, $zero, 0x80
/* 07F4 */ beq    $a1, $at, .L810
/* 07F8 */ lw     $s0, 0xB8($a0)
/* 07FC */ addiu  $at, $zero, 0x81
/* 0800 */ beql   $a1, $at, .L89C
/* 0804 */ lbu    $t5, 0x3B0($s0)
/* 0808 */ b      .L8A8
/* 080C */ lw     $ra, 0x2C($sp)
.L810:
/* 0810 */ lw     $v0, 0x3F4($s0)
/* 0814 */ lw     $t9, GOT_gDLL_amsfx($gp)
/* 0818 */ lw     $a1, GOT_data($gp)
/* 081C */ lbu    $t7, 0x9($v0)
/* 0820 */ addiu  $a2, $zero, 0x7F
/* 0824 */ or     $a3, $zero, $zero
/* 0828 */ ori    $t8, $t7, 0x2
/* 082C */ sb     $t8, 0x9($v0)
/* 0830 */ lw     $t9, 0x0($t9)
/* 0834 */ sw     $a0, 0x30($sp)
/* 0838 */ sw     $zero, 0x18($sp)
/* 083C */ sw     $zero, 0x14($sp)
/* 0840 */ sw     $zero, 0x10($sp)
/* 0844 */ lw     $t0, 0x0($t9)
/* 0848 */ lhu    $a1, %lo(data_20+2)($a1)
/* 084C */ lw     $t9, 0xC($t0)  # gDLL_amsfx[2]
/* 0850 */ jalr   $t9
/* 0854 */ nop
/* 0858 */ lw     $gp, 0x28($sp)
/* 085C */ lw     $a0, 0x30($sp)
/* 0860 */ or     $a1, $s0, $zero
/* 0864 */ lw     $t1, GOT_gDLL_objfsa($gp)
/* 0868 */ addiu  $a2, $zero, 0x1
/* 086C */ lw     $t1, 0x0($t1)
/* 0870 */ lw     $t2, 0x0($t1)
/* 0874 */ lw     $t9, 0x14($t2)  # gDLL_objfsa[4]
/* 0878 */ jalr   $t9
/* 087C */ nop
/* 0880 */ lw     $gp, 0x28($sp)
/* 0884 */ addiu  $t3, $zero, 0x4
/* 0888 */ addiu  $t4, $zero, 0x1
/* 088C */ sh     $t3, 0x268($s0)
/* 0890 */ b      .L8A4
/* 0894 */ sb     $t4, 0x273($s0)
/* 0898 */ lbu    $t5, 0x3B0($s0)
.L89C:
/* 089C */ andi   $t6, $t5, 0xFFFB
/* 08A0 */ sb     $t6, 0x3B0($s0)
.L8A4:
/* 08A4 */ lw     $ra, 0x2C($sp)
.L8A8:
/* 08A8 */ lw     $s0, 0x24($sp)
/* 08AC */ addiu  $sp, $sp, 0x30
/* 08B0 */ jr     $ra
/* 08B4 */ nop

# every frame: distance, music, messages, hits with particles
glabel SnowWormSmall_updateCommon
/* 08B8 */ lui    $gp, 0x0
/* 08BC */ ori    $gp, $gp, 0x0
/* 08C0 */ nop
/* 08C4 */ addiu  $sp, $sp, -0x78
/* 08C8 */ sw     $s3, 0x38($sp)
/* 08CC */ sw     $s1, 0x30($sp)
/* 08D0 */ sw     $s0, 0x2C($sp)
/* 08D4 */ or     $s0, $a1, $zero
/* 08D8 */ or     $s1, $a2, $zero
/* 08DC */ or     $s3, $a0, $zero
/* 08E0 */ sw     $ra, 0x44($sp)
/* 08E4 */ sw     $gp, 0x40($sp)
/* 08E8 */ sw     $s4, 0x3C($sp)
/* 08EC */ sw     $s2, 0x34($sp)
/* 08F0 */ lw     $t7, GOT_data($gp)
/* 08F4 */ lw     $t2, GOT_data($gp)
/* 08F8 */ addiu  $t6, $sp, 0x5C
/* 08FC */ addiu  $t7, $t7, %lo(data_CC)
/* 0900 */ lw     $at, 0x0($t7)
/* 0904 */ lw     $t0, 0x4($t7)
/* 0908 */ addiu  $t2, $t2, %lo(data_D4)
/* 090C */ sw     $at, 0x0($t6)
/* 0910 */ sw     $t0, 0x4($t6)
/* 0914 */ lw     $t5, 0x4($t2)
/* 0918 */ lw     $at, 0x0($t2)
/* 091C */ addiu  $t1, $sp, 0x54
/* 0920 */ sw     $t5, 0x4($t1)
/* 0924 */ sw     $at, 0x0($t1)
/* 0928 */ lw     $t9, GOT_objGetPlayer($gp)
/* 092C */ jalr   $t9
/* 0930 */ nop
/* 0934 */ sw     $v0, 0x50($sp)
/* 0938 */ lw     $v1, 0x2C8($s1)
/* 093C */ lw     $gp, 0x40($sp)
/* 0940 */ beql   $v1, $zero, .L9B4
/* 0944 */ lbu    $t6, 0x3B0($s0)
/* 0948 */ lwc1   $f4, 0x18($v1)
/* 094C */ lwc1   $f6, 0x18($s3)
/* 0950 */ sub.s  $f8, $f4, $f6
/* 0954 */ swc1   $f8, 0x6C($sp)
/* 0958 */ lw     $t9, 0x2C8($s1)
/* 095C */ lwc1   $f16, 0x1C($s3)
/* 0960 */ lwc1   $f10, 0x1C($t9)
/* 0964 */ lw     $t9, GOT_sqrtf($gp)
/* 0968 */ sub.s  $f18, $f10, $f16
/* 096C */ lwc1   $f10, 0x6C($sp)
/* 0970 */ swc1   $f18, 0x70($sp)
/* 0974 */ lw     $t8, 0x2C8($s1)
/* 0978 */ lwc1   $f6, 0x20($s3)
/* 097C */ mul.s  $f16, $f10, $f10
/* 0980 */ lwc1   $f4, 0x20($t8)
/* 0984 */ lwc1   $f18, 0x70($sp)
/* 0988 */ sub.s  $f8, $f4, $f6
/* 098C */ mul.s  $f4, $f18, $f18
/* 0990 */ swc1   $f8, 0x74($sp)
/* 0994 */ lwc1   $f8, 0x74($sp)
/* 0998 */ mul.s  $f10, $f8, $f8
/* 099C */ add.s  $f6, $f16, $f4
/* 09A0 */ jalr   $t9
/* 09A4 */ add.s  $f12, $f10, $f6
/* 09A8 */ lw     $gp, 0x40($sp)
/* 09AC */ swc1   $f0, 0x2B8($s1)
/* 09B0 */ lbu    $t6, 0x3B0($s0)
.L9B4:
/* 09B4 */ addiu  $t0, $zero, 0x3
/* 09B8 */ andi   $t7, $t6, 0x20
/* 09BC */ bnez   $t7, .LA04
/* 09C0 */ nop
/* 09C4 */ sw     $t0, 0x10($sp)
/* 09C8 */ lh     $t4, 0x3A4($s0)
/* 09CC */ lw     $t1, GOT_gDLL_baddiecontrol($gp)
/* 09D0 */ or     $a0, $s3, $zero
/* 09D4 */ sw     $t4, 0x14($sp)
/* 09D8 */ lh     $t3, 0x3A6($s0)
/* 09DC */ lw     $t1, 0x0($t1)
/* 09E0 */ or     $a1, $s1, $zero
/* 09E4 */ sw     $t3, 0x18($sp)
/* 09E8 */ lw     $t2, 0x0($t1)
/* 09EC */ addiu  $a2, $s0, 0x3B2
/* 09F0 */ addiu  $a3, $zero, 0x2
/* 09F4 */ lw     $t9, 0x3C($t2)  # gDLL_baddiecontrol[14]
/* 09F8 */ jalr   $t9
/* 09FC */ nop
/* 0A00 */ lw     $gp, 0x40($sp)
.LA04:
/* 0A04 */ lw     $t8, GOT_gDLL_baddiecontrol($gp)
/* 0A08 */ lh     $a3, 0x39E($s0)
/* 0A0C */ addiu  $t5, $zero, 0x8
/* 0A10 */ lw     $t8, 0x0($t8)
/* 0A14 */ sw     $t5, 0x1C($sp)
/* 0A18 */ sw     $zero, 0x18($sp)
/* 0A1C */ sw     $zero, 0x14($sp)
/* 0A20 */ sw     $zero, 0x10($sp)
/* 0A24 */ lw     $t6, 0x0($t8)
/* 0A28 */ addiu  $s2, $s0, 0x34C
/* 0A2C */ or     $a2, $s2, $zero
/* 0A30 */ lw     $t9, 0x54($t6)  # gDLL_baddiecontrol[20]
/* 0A34 */ or     $a0, $s3, $zero
/* 0A38 */ or     $a1, $s1, $zero
/* 0A3C */ jalr   $t9
/* 0A40 */ nop
/* 0A44 */ lw     $gp, 0x40($sp)
/* 0A48 */ lh     $a3, 0x39E($s0)
/* 0A4C */ addiu  $t4, $zero, 0x1
/* 0A50 */ lw     $t1, GOT_gDLL_baddiecontrol($gp)
/* 0A54 */ lw     $s4, GOT_bss($gp)
/* 0A58 */ lw     $t7, GOT_data($gp)
/* 0A5C */ lw     $t0, GOT_data($gp)
/* 0A60 */ lw     $t1, 0x0($t1)
/* 0A64 */ addiu  $t3, $s0, 0x3A8
/* 0A68 */ addiu  $s4, $s4, %lo(bss_38)
/* 0A6C */ addiu  $t7, $t7, %lo(data_40)
/* 0A70 */ addiu  $t0, $t0, %lo(data_B0)
/* 0A74 */ sw     $t0, 0x14($sp)
/* 0A78 */ sw     $t7, 0x10($sp)
/* 0A7C */ sw     $s4, 0x20($sp)
/* 0A80 */ sw     $t3, 0x1C($sp)
/* 0A84 */ sw     $t4, 0x18($sp)
/* 0A88 */ lw     $t2, 0x0($t1)
/* 0A8C */ or     $a0, $s3, $zero
/* 0A90 */ or     $a1, $s1, $zero
/* 0A94 */ lw     $t9, 0x50($t2)  # gDLL_baddiecontrol[19]
/* 0A98 */ or     $a2, $s2, $zero
/* 0A9C */ jalr   $t9
/* 0AA0 */ nop
/* 0AA4 */ beqz   $v0, .LBD8
/* 0AA8 */ lw     $gp, 0x40($sp)
/* 0AAC */ lw     $t5, 0x50($sp)
/* 0AB0 */ lw     $a0, 0xC8($t5)
/* 0AB4 */ lw     $t8, 0x68($a0)
/* 0AB8 */ lw     $t6, 0x0($t8)
/* 0ABC */ lw     $t9, 0x50($t6)
/* 0AC0 */ jalr   $t9
/* 0AC4 */ nop
/* 0AC8 */ slti   $at, $v0, 0x4
/* 0ACC */ lw     $gp, 0x40($sp)
/* 0AD0 */ bnez   $at, .LADC
/* 0AD4 */ or     $v1, $v0, $zero
/* 0AD8 */ addiu  $v1, $zero, 0x3
.LADC:
/* 0ADC */ sll    $s2, $v1, 1
/* 0AE0 */ addiu  $t7, $sp, 0x5C
/* 0AE4 */ addu   $t0, $s2, $t7
/* 0AE8 */ lh     $t4, 0x0($t0)
/* 0AEC */ lw     $at, GOT_bss($gp)
/* 0AF0 */ lw     $s1, GOT_gDLL_partfx($gp)
/* 0AF4 */ mtc1   $t4, $f18
/* 0AF8 */ addiu  $t3, $zero, -0x1
/* 0AFC */ sw     $t3, 0x10($sp)
/* 0B00 */ cvt.s.w $f16, $f18
/* 0B04 */ sw     $zero, 0x14($sp)
/* 0B08 */ lui    $a3, 0x20
/* 0B0C */ ori    $a3, $a3, 0x1
/* 0B10 */ or     $a0, $s3, $zero
/* 0B14 */ addiu  $a1, $zero, 0x323
/* 0B18 */ swc1   $f16, %lo(bss_40)($at)
/* 0B1C */ lw     $t1, 0x0($s1)
/* 0B20 */ or     $a2, $s4, $zero
/* 0B24 */ lw     $t2, 0x0($t1)
/* 0B28 */ lw     $t9, 0x8($t2)  # gDLL_partfx[1]
/* 0B2C */ jalr   $t9
/* 0B30 */ nop
/* 0B34 */ lw     $gp, 0x40($sp)
/* 0B38 */ lwc1   $f8, 0xC($s3)
/* 0B3C */ addiu  $t5, $sp, 0x54
/* 0B40 */ lw     $at, GOT_bss($gp)
/* 0B44 */ addu   $t8, $s2, $t5
/* 0B48 */ addiu  $s2, $zero, 0x4
/* 0B4C */ lwc1   $f4, %lo(bss_44)($at)
/* 0B50 */ or     $s0, $zero, $zero
/* 0B54 */ sub.s  $f10, $f4, $f8
/* 0B58 */ swc1   $f10, %lo(bss_44)($at)
/* 0B5C */ lw     $at, GOT_bss($gp)
/* 0B60 */ lwc1   $f18, 0x10($s3)
/* 0B64 */ lwc1   $f6, %lo(bss_48)($at)
/* 0B68 */ sub.s  $f16, $f6, $f18
/* 0B6C */ swc1   $f16, %lo(bss_48)($at)
/* 0B70 */ lw     $at, GOT_bss($gp)
/* 0B74 */ lwc1   $f8, 0x14($s3)
/* 0B78 */ lwc1   $f4, %lo(bss_4C)($at)
/* 0B7C */ sub.s  $f10, $f4, $f8
/* 0B80 */ swc1   $f10, %lo(bss_4C)($at)
/* 0B84 */ lh     $t6, 0x0($t8)
/* 0B88 */ lw     $at, GOT_bss($gp)
/* 0B8C */ mtc1   $t6, $f6
/* 0B90 */ nop
/* 0B94 */ cvt.s.w $f18, $f6
/* 0B98 */ swc1   $f18, %lo(bss_40)($at)
.LB9C:
/* 0B9C */ lw     $t0, 0x0($s1)
/* 0BA0 */ addiu  $t7, $zero, -0x1
/* 0BA4 */ sw     $t7, 0x10($sp)
/* 0BA8 */ sw     $zero, 0x14($sp)
/* 0BAC */ lw     $t4, 0x0($t0)
/* 0BB0 */ or     $a0, $s3, $zero
/* 0BB4 */ addiu  $a1, $zero, 0x324
/* 0BB8 */ lw     $t9, 0x8($t4)  # gDLL_partfx[1]
/* 0BBC */ or     $a2, $s4, $zero
/* 0BC0 */ addiu  $a3, $zero, 0x2
/* 0BC4 */ jalr   $t9
/* 0BC8 */ nop
/* 0BCC */ addiu  $s0, $s0, 0x1
/* 0BD0 */ bne    $s0, $s2, .LB9C
/* 0BD4 */ lw     $gp, 0x40($sp)
.LBD8:
/* 0BD8 */ lw     $ra, 0x44($sp)
/* 0BDC */ lw     $s0, 0x2C($sp)
/* 0BE0 */ lw     $s1, 0x30($sp)
/* 0BE4 */ lw     $s2, 0x34($sp)
/* 0BE8 */ lw     $s3, 0x38($sp)
/* 0BEC */ lw     $s4, 0x3C($sp)
/* 0BF0 */ jr     $ra
/* 0BF4 */ addiu  $sp, $sp, 0x78

# out of the ground: effects, stays in place, turns to the enemy, runs the state machines
glabel SnowWormSmall_updateFight
/* 0BF8 */ lui    $gp, 0x0
/* 0BFC */ ori    $gp, $gp, 0x0
/* 0C00 */ nop
/* 0C04 */ addiu  $sp, $sp, -0x28
/* 0C08 */ sw     $s0, 0x1C($sp)
/* 0C0C */ or     $s0, $a0, $zero
/* 0C10 */ sw     $ra, 0x24($sp)
/* 0C14 */ sw     $gp, 0x20($sp)
/* 0C18 */ sw     $a1, 0x2C($sp)
/* 0C1C */ sw     $a2, 0x30($sp)
/* 0C20 */ lw     $t9, GOT_text($gp)
/* 0C24 */ or     $a0, $s0, $zero
/* 0C28 */ lw     $a1, 0x2C($sp)
/* 0C2C */ addiu  $t9, $t9, %lo(SnowWormSmall_doEffects)
/* 0C30 */ jalr   $t9
/* 0C34 */ nop
/* 0C38 */ lw     $gp, 0x20($sp)
/* 0C3C */ or     $a0, $s0, $zero
/* 0C40 */ lw     $a1, 0x30($sp)
/* 0C44 */ lw     $t6, GOT_gDLL_baddiecontrol($gp)
/* 0C48 */ addiu  $a2, $zero, 0x0
/* 0C4C */ addiu  $a3, $zero, -0x1
/* 0C50 */ lw     $t6, 0x0($t6)
/* 0C54 */ lw     $t7, 0x0($t6)
/* 0C58 */ lw     $t9, 0x2C($t7)  # gDLL_baddiecontrol[10]
/* 0C5C */ jalr   $t9
/* 0C60 */ nop
/* 0C64 */ lw     $gp, 0x20($sp)
/* 0C68 */ or     $a0, $s0, $zero
/* 0C6C */ lw     $a1, 0x30($sp)
/* 0C70 */ lw     $t8, GOT_gDLL_objfsa($gp)
/* 0C74 */ lw     $a2, GOT_D_8008C958($gp)
/* 0C78 */ addiu  $a3, $zero, 0x4
/* 0C7C */ lw     $t8, 0x0($t8)
/* 0C80 */ lw     $a2, 0x0($a2)
/* 0C84 */ lw     $t0, 0x0($t8)
/* 0C88 */ lw     $t9, 0x30($t0)  # gDLL_objfsa[11]
/* 0C8C */ jalr   $t9
/* 0C90 */ nop
/* 0C94 */ lw     $gp, 0x20($sp)
/* 0C98 */ lw     $t1, 0xC0($s0)
/* 0C9C */ lw     $t2, 0x2C($sp)
/* 0CA0 */ lw     $t5, GOT_gDLL_objfsa($gp)
/* 0CA4 */ lw     $t3, GOT_bss($gp)
/* 0CA8 */ lw     $t4, GOT_bss($gp)
/* 0CAC */ sw     $t1, 0x3AC($t2)
/* 0CB0 */ sw     $zero, 0xC0($s0)
/* 0CB4 */ lw     $t5, 0x0($t5)
/* 0CB8 */ lw     $at, GOT_D_8008C958($gp)
/* 0CBC */ addiu  $t3, $t3, %lo(bss_0)
/* 0CC0 */ addiu  $t4, $t4, %lo(bss_20)
/* 0CC4 */ sw     $t4, 0x14($sp)
/* 0CC8 */ sw     $t3, 0x10($sp)
/* 0CCC */ lw     $t6, 0x0($t5)
/* 0CD0 */ lwc1   $f0, 0x0($at)
/* 0CD4 */ lw     $a1, 0x30($sp)
/* 0CD8 */ lw     $t9, 0x8($t6)  # gDLL_objfsa[1]
/* 0CDC */ mfc1   $a2, $f0
/* 0CE0 */ mfc1   $a3, $f0
/* 0CE4 */ jalr   $t9
/* 0CE8 */ or     $a0, $s0, $zero
/* 0CEC */ lw     $t7, 0x2C($sp)
/* 0CF0 */ lw     $gp, 0x20($sp)
/* 0CF4 */ lw     $t8, 0x3AC($t7)
/* 0CF8 */ sw     $t8, 0xC0($s0)
/* 0CFC */ lw     $ra, 0x24($sp)
/* 0D00 */ lw     $s0, 0x1C($sp)
/* 0D04 */ jr     $ra
/* 0D08 */ addiu  $sp, $sp, 0x28

# hidden: comes out if it finds a target; else a quiet noise now and then if the player is within 400
glabel SnowWormSmall_lookForTarget
/* 0D0C */ lui    $gp, 0x0
/* 0D10 */ ori    $gp, $gp, 0x0
/* 0D14 */ nop
/* 0D18 */ addiu  $sp, $sp, -0x58
/* 0D1C */ sw     $s1, 0x30($sp)
/* 0D20 */ sw     $s0, 0x2C($sp)
/* 0D24 */ or     $s0, $a1, $zero
/* 0D28 */ or     $s1, $a0, $zero
/* 0D2C */ sw     $ra, 0x3C($sp)
/* 0D30 */ sw     $gp, 0x38($sp)
/* 0D34 */ sw     $s2, 0x34($sp)
/* 0D38 */ sw     $a2, 0x60($sp)
/* 0D3C */ lhu    $t6, 0x3E2($s0)
/* 0D40 */ lw     $s2, 0x3F4($s0)
/* 0D44 */ or     $a0, $s1, $zero
/* 0D48 */ mtc1   $t6, $f4
/* 0D4C */ lw     $a1, 0x60($sp)
/* 0D50 */ bgez   $t6, .LD68
/* 0D54 */ cvt.s.w $f4, $f4
/* 0D58 */ lui    $at, 0x4F80
/* 0D5C */ mtc1   $at, $f6
/* 0D60 */ nop
/* 0D64 */ add.s  $f4, $f4, $f6
.LD68:
/* 0D68 */ lw     $t7, GOT_gDLL_baddiecontrol($gp)
/* 0D6C */ mfc1   $a2, $f4
/* 0D70 */ ori    $a3, $zero, 0x8000
/* 0D74 */ lw     $t7, 0x0($t7)
/* 0D78 */ lw     $t8, 0x0($t7)
/* 0D7C */ lw     $t9, 0x48($t8)  # gDLL_baddiecontrol[17]
/* 0D80 */ jalr   $t9
/* 0D84 */ nop
/* 0D88 */ beqz   $v0, .LE08
/* 0D8C */ lw     $gp, 0x38($sp)
/* 0D90 */ lbu    $t0, 0x3B0($s0)
/* 0D94 */ addiu  $t2, $zero, 0x8
/* 0D98 */ addiu  $t3, $zero, -0x1
/* 0D9C */ andi   $t1, $t0, 0x4
/* 0DA0 */ bnez   $t1, .LE08
/* 0DA4 */ nop
/* 0DA8 */ lh     $a3, 0x39E($s0)
/* 0DAC */ lw     $t4, GOT_gDLL_baddiecontrol($gp)
/* 0DB0 */ sw     $v0, 0x50($sp)
/* 0DB4 */ sw     $t3, 0x20($sp)
/* 0DB8 */ lw     $t4, 0x0($t4)
/* 0DBC */ sw     $t2, 0x1C($sp)
/* 0DC0 */ sw     $zero, 0x18($sp)
/* 0DC4 */ sw     $zero, 0x14($sp)
/* 0DC8 */ sw     $zero, 0x10($sp)
/* 0DCC */ lw     $t5, 0x0($t4)
/* 0DD0 */ or     $a0, $s1, $zero
/* 0DD4 */ lw     $a1, 0x60($sp)
/* 0DD8 */ lw     $t9, 0x28($t5)  # gDLL_baddiecontrol[9]
/* 0DDC */ addiu  $a2, $s0, 0x34C
/* 0DE0 */ jalr   $t9
/* 0DE4 */ nop
/* 0DE8 */ lw     $t6, 0x60($sp)
/* 0DEC */ lw     $v1, 0x50($sp)
/* 0DF0 */ lw     $gp, 0x38($sp)
/* 0DF4 */ addiu  $t7, $zero, 0x1
/* 0DF8 */ sb     $zero, 0x33D($t6)
/* 0DFC */ sw     $v1, 0x2C8($t6)
/* 0E00 */ b      .LF38
/* 0E04 */ sh     $t7, 0x3B6($s0)
.LE08:
/* 0E08 */ lw     $t9, GOT_objGetPlayer($gp)
/* 0E0C */ jalr   $t9
/* 0E10 */ nop
/* 0E14 */ beqz   $v0, .LE80
/* 0E18 */ lw     $gp, 0x38($sp)
/* 0E1C */ lwc1   $f8, 0x18($v0)
/* 0E20 */ lwc1   $f10, 0x18($s1)
/* 0E24 */ lw     $t9, GOT_sqrtf($gp)
/* 0E28 */ sub.s  $f16, $f8, $f10
/* 0E2C */ swc1   $f16, 0x44($sp)
/* 0E30 */ lwc1   $f4, 0x1C($s1)
/* 0E34 */ lwc1   $f18, 0x1C($v0)
/* 0E38 */ sub.s  $f6, $f18, $f4
/* 0E3C */ lwc1   $f18, 0x44($sp)
/* 0E40 */ swc1   $f6, 0x48($sp)
/* 0E44 */ lwc1   $f10, 0x20($s1)
/* 0E48 */ lwc1   $f8, 0x20($v0)
/* 0E4C */ mul.s  $f4, $f18, $f18
/* 0E50 */ lwc1   $f6, 0x48($sp)
/* 0E54 */ sub.s  $f16, $f8, $f10
/* 0E58 */ mul.s  $f8, $f6, $f6
/* 0E5C */ swc1   $f16, 0x4C($sp)
/* 0E60 */ lwc1   $f16, 0x4C($sp)
/* 0E64 */ mul.s  $f18, $f16, $f16
/* 0E68 */ add.s  $f10, $f4, $f8
/* 0E6C */ jalr   $t9
/* 0E70 */ add.s  $f12, $f18, $f10
/* 0E74 */ lw     $gp, 0x38($sp)
/* 0E78 */ b      .LE88
/* 0E7C */ mov.s  $f2, $f0
.LE80:
/* 0E80 */ lw     $at, GOT_ro($gp)
/* 0E84 */ lwc1   $f2, %lo(ro_28)($at)
.LE88:
/* 0E88 */ lwc1   $f0, 0x0($s2)
/* 0E8C */ lwc1   $f6, 0x4($s2)
/* 0E90 */ lui    $at, 0x43C8
/* 0E94 */ c.lt.s $f6, $f0
/* 0E98 */ nop
/* 0E9C */ bc1f   .LF28
/* 0EA0 */ nop
/* 0EA4 */ mtc1   $at, $f4
/* 0EA8 */ nop
/* 0EAC */ c.lt.s $f2, $f4
/* 0EB0 */ nop
/* 0EB4 */ bc1f   .LF28
/* 0EB8 */ nop
/* 0EBC */ lw     $t8, GOT_gDLL_amsfx($gp)
/* 0EC0 */ sw     $zero, 0x10($sp)
/* 0EC4 */ sw     $zero, 0x14($sp)
/* 0EC8 */ lw     $t8, 0x0($t8)
/* 0ECC */ sw     $zero, 0x18($sp)
/* 0ED0 */ lw     $a1, GOT_data($gp)
/* 0ED4 */ lw     $t0, 0x0($t8)
/* 0ED8 */ or     $a0, $s1, $zero
/* 0EDC */ addiu  $a2, $zero, 0x1E
/* 0EE0 */ lw     $t9, 0xC($t0)  # gDLL_amsfx[2]
/* 0EE4 */ or     $a3, $zero, $zero
/* 0EE8 */ lhu    $a1, %lo(data_20+2)($a1)
/* 0EEC */ jalr   $t9
/* 0EF0 */ nop
/* 0EF4 */ lw     $gp, 0x38($sp)
/* 0EF8 */ addiu  $a0, $zero, 0x32
/* 0EFC */ addiu  $a1, $zero, 0xFA
/* 0F00 */ lw     $t9, GOT_mathRnd($gp)
/* 0F04 */ jalr   $t9
/* 0F08 */ nop
/* 0F0C */ mtc1   $v0, $f16
/* 0F10 */ lwc1   $f8, 0x4($s2)
/* 0F14 */ lw     $gp, 0x38($sp)
/* 0F18 */ cvt.s.w $f18, $f16
/* 0F1C */ lwc1   $f0, 0x0($s2)
/* 0F20 */ add.s  $f10, $f8, $f18
/* 0F24 */ swc1   $f10, 0x4($s2)
.LF28:
/* 0F28 */ lw     $at, GOT_D_8008C958($gp)
/* 0F2C */ lwc1   $f6, 0x0($at)
/* 0F30 */ add.s  $f4, $f0, $f6
/* 0F34 */ swc1   $f4, 0x0($s2)
.LF38:
/* 0F38 */ lw     $ra, 0x3C($sp)
/* 0F3C */ lw     $s0, 0x2C($sp)
/* 0F40 */ lw     $s1, 0x30($sp)
/* 0F44 */ lw     $s2, 0x34($sp)
/* 0F48 */ jr     $ra
/* 0F4C */ addiu  $sp, $sp, 0x58

# carries out the effect bits: spit, snow particles, burst of particles
glabel SnowWormSmall_doEffects
/* 0F50 */ lui    $gp, 0x0
/* 0F54 */ ori    $gp, $gp, 0x0
/* 0F58 */ nop
/* 0F5C */ addiu  $sp, $sp, -0x38
/* 0F60 */ sw     $s2, 0x24($sp)
/* 0F64 */ or     $s2, $a0, $zero
/* 0F68 */ sw     $ra, 0x34($sp)
/* 0F6C */ sw     $gp, 0x30($sp)
/* 0F70 */ sw     $s4, 0x2C($sp)
/* 0F74 */ sw     $s3, 0x28($sp)
/* 0F78 */ sw     $s1, 0x20($sp)
/* 0F7C */ sw     $s0, 0x1C($sp)
/* 0F80 */ lw     $s4, 0x3F4($a1)
/* 0F84 */ lbu    $v0, 0x8($s4)
/* 0F88 */ andi   $t6, $v0, 0x1
/* 0F8C */ beql   $t6, $zero, .LFB4
/* 0F90 */ andi   $t7, $v0, 0x2
/* 0F94 */ lw     $t9, GOT_text($gp)
/* 0F98 */ or     $a0, $s2, $zero
/* 0F9C */ addiu  $t9, $t9, %lo(SnowWormSmall_createSpit)
/* 0FA0 */ jalr   $t9
/* 0FA4 */ nop
/* 0FA8 */ lw     $gp, 0x30($sp)
/* 0FAC */ lbu    $v0, 0x8($s4)
/* 0FB0 */ andi   $t7, $v0, 0x2
.LFB4:
/* 0FB4 */ beql   $t7, $zero, .LFFC
/* 0FB8 */ andi   $t1, $v0, 0x4
/* 0FBC */ lw     $s3, GOT_gDLL_partfx($gp)
/* 0FC0 */ addiu  $t8, $zero, -0x1
/* 0FC4 */ sw     $t8, 0x10($sp)
/* 0FC8 */ lw     $t9, 0x0($s3)
/* 0FCC */ sw     $zero, 0x14($sp)
/* 0FD0 */ or     $a0, $s2, $zero
/* 0FD4 */ lw     $t0, 0x0($t9)
/* 0FD8 */ addiu  $a1, $zero, 0x345
/* 0FDC */ or     $a2, $zero, $zero
/* 0FE0 */ lw     $t9, 0x8($t0)  # gDLL_partfx[1]
/* 0FE4 */ addiu  $a3, $zero, 0x1
/* 0FE8 */ jalr   $t9
/* 0FEC */ nop
/* 0FF0 */ lw     $gp, 0x30($sp)
/* 0FF4 */ lbu    $v0, 0x8($s4)
/* 0FF8 */ andi   $t1, $v0, 0x4
.LFFC:
/* 0FFC */ beqz   $t1, .L1048
/* 1000 */ lw     $s3, GOT_gDLL_partfx($gp)
/* 1004 */ or     $s0, $zero, $zero
/* 1008 */ addiu  $s1, $zero, 0xA
.L100C:
/* 100C */ lw     $t3, 0x0($s3)
/* 1010 */ addiu  $t2, $zero, -0x1
/* 1014 */ sw     $t2, 0x10($sp)
/* 1018 */ sw     $zero, 0x14($sp)
/* 101C */ lw     $t4, 0x0($t3)
/* 1020 */ or     $a0, $s2, $zero
/* 1024 */ addiu  $a1, $zero, 0x343
/* 1028 */ lw     $t9, 0x8($t4)  # gDLL_partfx[1]
/* 102C */ or     $a2, $zero, $zero
/* 1030 */ addiu  $a3, $zero, 0x1
/* 1034 */ jalr   $t9
/* 1038 */ nop
/* 103C */ addiu  $s0, $s0, 0x1
/* 1040 */ bne    $s0, $s1, .L100C
/* 1044 */ lw     $gp, 0x30($sp)
.L1048:
/* 1048 */ sb     $zero, 0x8($s4)
/* 104C */ lw     $ra, 0x34($sp)
/* 1050 */ lw     $s0, 0x1C($sp)
/* 1054 */ lw     $s1, 0x20($sp)
/* 1058 */ lw     $s2, 0x24($sp)
/* 105C */ lw     $s3, 0x28($sp)
/* 1060 */ lw     $s4, 0x2C($sp)
/* 1064 */ jr     $ra
/* 1068 */ addiu  $sp, $sp, 0x38

# creates object 0x30A flying in an arc to the target, time by distance; allows for PAL (50 frames)
glabel SnowWormSmall_createSpit
/* 106C */ lui    $gp, 0x0
/* 1070 */ ori    $gp, $gp, 0x0
/* 1074 */ nop
/* 1078 */ addiu  $sp, $sp, -0x30
/* 107C */ sw     $s1, 0x24($sp)
/* 1080 */ sw     $s0, 0x20($sp)
/* 1084 */ or     $s0, $a0, $zero
/* 1088 */ or     $s1, $a1, $zero
/* 108C */ sw     $ra, 0x2C($sp)
/* 1090 */ sw     $gp, 0x28($sp)
/* 1094 */ lw     $t9, GOT_objNewPlacement($gp)
/* 1098 */ addiu  $a0, $zero, 0x24
/* 109C */ addiu  $a1, $zero, 0x30A
/* 10A0 */ jalr   $t9
/* 10A4 */ nop
/* 10A8 */ lwc1   $f4, 0xC($s0)
/* 10AC */ lw     $gp, 0x28($sp)
/* 10B0 */ lui    $at, 0x4170
/* 10B4 */ swc1   $f4, 0x8($v0)
/* 10B8 */ lwc1   $f6, 0x10($s0)
/* 10BC */ mtc1   $at, $f8
/* 10C0 */ addiu  $v1, $zero, 0x1
/* 10C4 */ addiu  $t0, $zero, 0xFF
/* 10C8 */ add.s  $f10, $f6, $f8
/* 10CC */ or     $a0, $v0, $zero
/* 10D0 */ addiu  $a1, $zero, 0x5
/* 10D4 */ addiu  $a2, $zero, -0x1
/* 10D8 */ swc1   $f10, 0xC($v0)
/* 10DC */ lwc1   $f16, 0x14($s0)
/* 10E0 */ sb     $v1, 0x4($v0)
/* 10E4 */ sb     $v1, 0x5($v0)
/* 10E8 */ sb     $t0, 0x6($v0)
/* 10EC */ sb     $t0, 0x7($v0)
/* 10F0 */ swc1   $f16, 0x10($v0)
/* 10F4 */ lw     $t9, GOT_objSetupObject($gp)
/* 10F8 */ sw     $zero, 0x10($sp)
/* 10FC */ addiu  $a3, $zero, -0x1
/* 1100 */ jalr   $t9
/* 1104 */ nop
/* 1108 */ beqz   $v0, .L11D0
/* 110C */ lw     $gp, 0x28($sp)
/* 1110 */ lhu    $t6, 0x3E2($s1)
/* 1114 */ lwc1   $f18, 0x2B8($s1)
/* 1118 */ lui    $at, 0x4F80
/* 111C */ mtc1   $t6, $f4
/* 1120 */ bgez   $t6, .L1134
/* 1124 */ cvt.s.w $f6, $f4
/* 1128 */ mtc1   $at, $f8
/* 112C */ nop
/* 1130 */ add.s  $f6, $f6, $f8
.L1134:
/* 1134 */ lw     $t7, GOT_osTvType($gp)
/* 1138 */ addiu  $at, $zero, 0x1
/* 113C */ div.s  $f2, $f18, $f6
/* 1140 */ lw     $t7, 0x0($t7)
/* 1144 */ bne    $t7, $at, .L1160
/* 1148 */ lui    $at, 0x4270
/* 114C */ mtc1   $at, $f10
/* 1150 */ nop
/* 1154 */ mul.s  $f0, $f2, $f10
/* 1158 */ b      .L1178
/* 115C */ lw     $t8, 0x2C8($s1)
.L1160:
/* 1160 */ lui    $at, 0x4248
/* 1164 */ mtc1   $at, $f16
/* 1168 */ nop
/* 116C */ mul.s  $f0, $f2, $f16
/* 1170 */ nop
/* 1174 */ lw     $t8, 0x2C8($s1)
.L1178:
/* 1178 */ lwc1   $f8, 0xC($s0)
/* 117C */ lui    $at, 0x42B4
/* 1180 */ lwc1   $f4, 0xC($t8)
/* 1184 */ mtc1   $at, $f16
/* 1188 */ sub.s  $f18, $f4, $f8
/* 118C */ mul.s  $f4, $f16, $f2
/* 1190 */ div.s  $f6, $f18, $f0
/* 1194 */ swc1   $f6, 0x24($v0)
/* 1198 */ lw     $t9, 0x2C8($s1)
/* 119C */ lwc1   $f18, 0x10($s0)
/* 11A0 */ lwc1   $f10, 0x10($t9)
/* 11A4 */ add.s  $f8, $f10, $f4
/* 11A8 */ sub.s  $f6, $f8, $f18
/* 11AC */ div.s  $f16, $f6, $f0
/* 11B0 */ swc1   $f16, 0x28($v0)
/* 11B4 */ lw     $t1, 0x2C8($s1)
/* 11B8 */ lwc1   $f4, 0x14($s0)
/* 11BC */ lwc1   $f10, 0x14($t1)
/* 11C0 */ sw     $s0, 0xC4($v0)
/* 11C4 */ sub.s  $f8, $f10, $f4
/* 11C8 */ div.s  $f18, $f8, $f0
/* 11CC */ swc1   $f18, 0x2C($v0)
.L11D0:
/* 11D0 */ lw     $ra, 0x2C($sp)
/* 11D4 */ lw     $s0, 0x20($sp)
/* 11D8 */ lw     $s1, 0x24($sp)
/* 11DC */ jr     $ra
/* 11E0 */ addiu  $sp, $sp, 0x30

# other objects 0x306: how many, highest move state, how many spit (state 4)
glabel SnowWormSmall_countOthers
/* 11E4 */ lui    $gp, 0x0
/* 11E8 */ ori    $gp, $gp, 0x0
/* 11EC */ nop
/* 11F0 */ addiu  $sp, $sp, -0x50
/* 11F4 */ sw     $s6, 0x2C($sp)
/* 11F8 */ sw     $s2, 0x1C($sp)
/* 11FC */ sw     $s1, 0x18($sp)
/* 1200 */ sw     $s0, 0x14($sp)
/* 1204 */ or     $s0, $a2, $zero
/* 1208 */ or     $s1, $a3, $zero
/* 120C */ or     $s2, $a1, $zero
/* 1210 */ or     $s6, $a0, $zero
/* 1214 */ sw     $ra, 0x34($sp)
/* 1218 */ sw     $gp, 0x30($sp)
/* 121C */ sw     $s5, 0x28($sp)
/* 1220 */ sw     $s4, 0x24($sp)
/* 1224 */ sw     $s3, 0x20($sp)
/* 1228 */ sw     $zero, 0x0($s0)
/* 122C */ sw     $zero, 0x0($s1)
/* 1230 */ sw     $zero, 0x0($s2)
/* 1234 */ lw     $t9, GOT_objGetList($gp)
/* 1238 */ addiu  $a0, $sp, 0x4C
/* 123C */ addiu  $a1, $sp, 0x48
/* 1240 */ jalr   $t9
/* 1244 */ nop
/* 1248 */ lw     $v1, 0x4C($sp)
/* 124C */ lw     $t6, 0x48($sp)
/* 1250 */ lw     $gp, 0x30($sp)
/* 1254 */ or     $s3, $v0, $zero
/* 1258 */ slt    $at, $v1, $t6
/* 125C */ beqz   $at, .L1304
/* 1260 */ addiu  $s5, $zero, 0x4
/* 1264 */ addiu  $s4, $zero, 0x306
.L1268:
/* 1268 */ lw     $t7, 0x4C($sp)
/* 126C */ sll    $t8, $t7, 2
/* 1270 */ addu   $t9, $s3, $t8
/* 1274 */ lw     $a0, 0x0($t9)
/* 1278 */ beql   $s6, $a0, .L12F0
/* 127C */ lw     $v1, 0x4C($sp)
/* 1280 */ lh     $t0, 0x46($a0)
/* 1284 */ bnel   $s4, $t0, .L12F0
/* 1288 */ lw     $v1, 0x4C($sp)
/* 128C */ lw     $t1, 0x0($s0)
/* 1290 */ or     $a1, $zero, $zero
/* 1294 */ addiu  $t2, $t1, 0x1
/* 1298 */ sw     $t2, 0x0($s0)
/* 129C */ lw     $t3, 0x4C($sp)
/* 12A0 */ sll    $t4, $t3, 2
/* 12A4 */ addu   $t5, $s3, $t4
/* 12A8 */ lw     $a0, 0x0($t5)
/* 12AC */ lw     $t6, 0x68($a0)
/* 12B0 */ lw     $t7, 0x0($t6)
/* 12B4 */ lw     $t9, 0x20($t7)
/* 12B8 */ jalr   $t9
/* 12BC */ nop
/* 12C0 */ lw     $t8, 0x0($s2)
/* 12C4 */ lw     $gp, 0x30($sp)
/* 12C8 */ slt    $at, $t8, $v0
/* 12CC */ beqz   $at, .L12D8
/* 12D0 */ nop
/* 12D4 */ sw     $v0, 0x0($s2)
.L12D8:
/* 12D8 */ bnel   $v0, $s5, .L12F0
/* 12DC */ lw     $v1, 0x4C($sp)
/* 12E0 */ lw     $t0, 0x0($s1)
/* 12E4 */ addiu  $t1, $t0, 0x1
/* 12E8 */ sw     $t1, 0x0($s1)
/* 12EC */ lw     $v1, 0x4C($sp)
.L12F0:
/* 12F0 */ lw     $t2, 0x48($sp)
/* 12F4 */ addiu  $v1, $v1, 0x1
/* 12F8 */ slt    $at, $v1, $t2
/* 12FC */ bnez   $at, .L1268
/* 1300 */ sw     $v1, 0x4C($sp)
.L1304:
/* 1304 */ lw     $ra, 0x34($sp)
/* 1308 */ lw     $s0, 0x14($sp)
/* 130C */ lw     $s1, 0x18($sp)
/* 1310 */ lw     $s2, 0x1C($sp)
/* 1314 */ lw     $s3, 0x20($sp)
/* 1318 */ lw     $s4, 0x24($sp)
/* 131C */ lw     $s5, 0x28($sp)
/* 1320 */ lw     $s6, 0x2C($sp)
/* 1324 */ jr     $ra
/* 1328 */ addiu  $sp, $sp, 0x50

# sends order 0x81 to all other objects 0x306
glabel SnowWormSmall_wakeOthers
/* 132C */ lui    $gp, 0x0
/* 1330 */ ori    $gp, $gp, 0x0
/* 1334 */ nop
/* 1338 */ addiu  $sp, $sp, -0x38
/* 133C */ sw     $s2, 0x1C($sp)
/* 1340 */ or     $s2, $a0, $zero
/* 1344 */ sw     $ra, 0x24($sp)
/* 1348 */ sw     $gp, 0x20($sp)
/* 134C */ sw     $s1, 0x18($sp)
/* 1350 */ sw     $s0, 0x14($sp)
/* 1354 */ lw     $t9, GOT_objGetList($gp)
/* 1358 */ addiu  $a0, $sp, 0x34
/* 135C */ addiu  $a1, $sp, 0x30
/* 1360 */ jalr   $t9
/* 1364 */ nop
/* 1368 */ lw     $v1, 0x34($sp)
/* 136C */ lw     $t6, 0x30($sp)
/* 1370 */ lw     $gp, 0x20($sp)
/* 1374 */ or     $s1, $v0, $zero
/* 1378 */ slt    $at, $v1, $t6
/* 137C */ beqz   $at, .L13E0
/* 1380 */ addiu  $s0, $zero, 0x306
.L1384:
/* 1384 */ lw     $t7, 0x34($sp)
/* 1388 */ sll    $t8, $t7, 2
/* 138C */ addu   $t9, $s1, $t8
/* 1390 */ lw     $a0, 0x0($t9)
/* 1394 */ beql   $s2, $a0, .L13CC
/* 1398 */ lw     $v1, 0x34($sp)
/* 139C */ lh     $t0, 0x46($a0)
/* 13A0 */ bnel   $s0, $t0, .L13CC
/* 13A4 */ lw     $v1, 0x34($sp)
/* 13A8 */ lw     $t1, 0x68($a0)
/* 13AC */ addiu  $a1, $zero, 0x81
/* 13B0 */ or     $a2, $zero, $zero
/* 13B4 */ lw     $t2, 0x0($t1)
/* 13B8 */ lw     $t9, 0x24($t2)
/* 13BC */ jalr   $t9
/* 13C0 */ nop
/* 13C4 */ lw     $gp, 0x20($sp)
/* 13C8 */ lw     $v1, 0x34($sp)
.L13CC:
/* 13CC */ lw     $t3, 0x30($sp)
/* 13D0 */ addiu  $v1, $v1, 0x1
/* 13D4 */ slt    $at, $v1, $t3
/* 13D8 */ bnez   $at, .L1384
/* 13DC */ sw     $v1, 0x34($sp)
.L13E0:
/* 13E0 */ lw     $ra, 0x24($sp)
/* 13E4 */ lw     $s0, 0x14($sp)
/* 13E8 */ lw     $s1, 0x18($sp)
/* 13EC */ lw     $s2, 0x1C($sp)
/* 13F0 */ jr     $ra
/* 13F4 */ addiu  $sp, $sp, 0x38

# move state 0: animation 11, comes out with snow particles, becomes visible and can be hit
glabel SnowWormSmall_moveStateRise
/* 13F8 */ lui    $gp, 0x0
/* 13FC */ ori    $gp, $gp, 0x0
/* 1400 */ nop
/* 1404 */ addiu  $sp, $sp, -0x40
/* 1408 */ sw     $s1, 0x24($sp)
/* 140C */ sw     $s0, 0x20($sp)
/* 1410 */ or     $s0, $a0, $zero
/* 1414 */ or     $s1, $a1, $zero
/* 1418 */ sw     $ra, 0x2C($sp)
/* 141C */ sw     $gp, 0x28($sp)
/* 1420 */ sw     $a2, 0x48($sp)
/* 1424 */ lw     $t6, 0xB8($s0)
/* 1428 */ or     $a0, $s0, $zero
/* 142C */ sw     $t6, 0x38($sp)
/* 1430 */ lw     $t8, 0x3F4($t6)
/* 1434 */ sw     $t8, 0x34($sp)
/* 1438 */ lb     $v1, 0x272($s1)
/* 143C */ beqz   $v1, .L1464
/* 1440 */ nop
/* 1444 */ lw     $t9, GOT_objSetAnim($gp)
/* 1448 */ addiu  $a1, $zero, 0xB
/* 144C */ addiu  $a2, $zero, 0x0
/* 1450 */ jalr   $t9
/* 1454 */ or     $a3, $zero, $zero
/* 1458 */ lw     $gp, 0x28($sp)
/* 145C */ sb     $zero, 0x33A($s1)
/* 1460 */ lb     $v1, 0x272($s1)
.L1464:
/* 1464 */ beqz   $v1, .L1500
/* 1468 */ or     $a0, $s0, $zero
/* 146C */ addiu  $t9, $zero, 0x1
/* 1470 */ sb     $t9, 0x25B($s1)
/* 1474 */ lw     $t9, GOT_bitTableSet($gp)
/* 1478 */ lw     $t0, 0x38($sp)
/* 147C */ addiu  $a1, $zero, 0x1
/* 1480 */ jalr   $t9
/* 1484 */ lh     $a0, 0x39E($t0)
/* 1488 */ lbu    $t1, 0xAF($s0)
/* 148C */ lw     $gp, 0x28($sp)
/* 1490 */ addiu  $t3, $zero, 0xFF
/* 1494 */ andi   $t2, $t1, 0xFFF7
/* 1498 */ sb     $t2, 0xAF($s0)
/* 149C */ sb     $t3, 0x36($s0)
/* 14A0 */ addiu  $t4, $zero, 0x1
/* 14A4 */ sb     $t4, 0x341($s1)
/* 14A8 */ lw     $t5, 0x38($sp)
/* 14AC */ lui    $at, 0x4F80
/* 14B0 */ lbu    $t6, 0x3B8($t5)
/* 14B4 */ mtc1   $t6, $f4
/* 14B8 */ bgez   $t6, .L14CC
/* 14BC */ cvt.s.w $f6, $f4
/* 14C0 */ mtc1   $at, $f8
/* 14C4 */ nop
/* 14C8 */ add.s  $f6, $f6, $f8
.L14CC:
/* 14CC */ lw     $at, GOT_ro($gp)
/* 14D0 */ or     $a0, $s0, $zero
/* 14D4 */ lwc1   $f10, %lo(ro_2C)($at)
/* 14D8 */ lw     $at, GOT_ro($gp)
/* 14DC */ div.s  $f16, $f6, $f10
/* 14E0 */ lwc1   $f18, %lo(ro_30)($at)
/* 14E4 */ add.s  $f4, $f16, $f18
/* 14E8 */ swc1   $f4, 0x298($s1)
/* 14EC */ lw     $t9, GOT_objHitsOn($gp)
/* 14F0 */ jalr   $t9
/* 14F4 */ nop
/* 14F8 */ b      .L1544
/* 14FC */ lw     $gp, 0x28($sp)
.L1500:
/* 1500 */ lw     $t9, GOT_objSetAttack($gp)
/* 1504 */ addiu  $a1, $zero, 0xA
/* 1508 */ addiu  $a2, $zero, 0x1
/* 150C */ jalr   $t9
/* 1510 */ addiu  $a3, $zero, -0x1
/* 1514 */ lw     $t8, 0x54($s0)
/* 1518 */ lw     $gp, 0x28($sp)
/* 151C */ addiu  $t7, $zero, 0xA
/* 1520 */ sb     $t7, 0x5D($t8)
/* 1524 */ lw     $t0, 0x54($s0)
/* 1528 */ addiu  $t9, $zero, 0x1
/* 152C */ or     $a0, $s0, $zero
/* 1530 */ sb     $t9, 0x5E($t0)
/* 1534 */ lw     $t9, GOT_hitAddExtraObject($gp)
/* 1538 */ jalr   $t9
/* 153C */ nop
/* 1540 */ lw     $gp, 0x28($sp)
.L1544:
/* 1544 */ lb     $t1, 0x33A($s1)
/* 1548 */ lw     $t3, 0x38($sp)
/* 154C */ addiu  $at, $zero, -0x201
/* 1550 */ beqz   $t1, .L155C
/* 1554 */ addiu  $t2, $zero, 0x1
/* 1558 */ sh     $t2, 0x3B6($t3)
.L155C:
/* 155C */ lw     $v0, 0x308($s1)
/* 1560 */ lw     $v1, 0x34($sp)
/* 1564 */ andi   $t4, $v0, 0x200
/* 1568 */ beqz   $t4, .L1580
/* 156C */ and    $t5, $v0, $at
/* 1570 */ sw     $t5, 0x308($s1)
/* 1574 */ lbu    $t6, 0x8($v1)
/* 1578 */ ori    $t7, $t6, 0x4
/* 157C */ sb     $t7, 0x8($v1)
.L1580:
/* 1580 */ lw     $at, GOT_ro($gp)
/* 1584 */ lwc1   $f8, 0x98($s0)
/* 1588 */ lw     $v1, 0x34($sp)
/* 158C */ lwc1   $f6, %lo(ro_34)($at)
/* 1590 */ c.lt.s $f8, $f6
/* 1594 */ nop
/* 1598 */ bc1f   .L15AC
/* 159C */ nop
/* 15A0 */ lbu    $t8, 0x8($v1)
/* 15A4 */ ori    $t9, $t8, 0x2
/* 15A8 */ sb     $t9, 0x8($v1)
.L15AC:
/* 15AC */ lw     $t9, GOT_mathRnd($gp)
/* 15B0 */ or     $a0, $zero, $zero
/* 15B4 */ addiu  $a1, $zero, 0x1
/* 15B8 */ jalr   $t9
/* 15BC */ nop
/* 15C0 */ lw     $gp, 0x28($sp)
/* 15C4 */ or     $a0, $s0, $zero
/* 15C8 */ or     $a1, $s1, $zero
/* 15CC */ lw     $t1, GOT_gDLL_objfsa($gp)
/* 15D0 */ lw     $t0, GOT_data($gp)
/* 15D4 */ or     $a2, $zero, $zero
/* 15D8 */ lw     $t1, 0x0($t1)
/* 15DC */ addiu  $t0, $t0, %lo(data_C)
/* 15E0 */ sw     $t0, 0x10($sp)
/* 15E4 */ lw     $t2, 0x0($t1)
/* 15E8 */ or     $a3, $v0, $zero
/* 15EC */ lw     $t9, 0x34($t2)  # gDLL_objfsa[12]
/* 15F0 */ jalr   $t9
/* 15F4 */ nop
/* 15F8 */ lw     $gp, 0x28($sp)
/* 15FC */ or     $a0, $s0, $zero
/* 1600 */ or     $a1, $s1, $zero
/* 1604 */ lw     $t4, GOT_gDLL_objfsa($gp)
/* 1608 */ lw     $t3, GOT_data($gp)
/* 160C */ addiu  $a2, $zero, 0x7
/* 1610 */ lw     $t4, 0x0($t4)
/* 1614 */ addiu  $t3, $t3, %lo(data_1C)
/* 1618 */ sw     $t3, 0x10($sp)
/* 161C */ lw     $t5, 0x0($t4)
/* 1620 */ or     $a3, $zero, $zero
/* 1624 */ lw     $t9, 0x34($t5)  # gDLL_objfsa[12]
/* 1628 */ jalr   $t9
/* 162C */ nop
/* 1630 */ lw     $gp, 0x28($sp)
/* 1634 */ or     $v0, $zero, $zero
/* 1638 */ lw     $ra, 0x2C($sp)
/* 163C */ lw     $s0, 0x20($sp)
/* 1640 */ lw     $s1, 0x24($sp)
/* 1644 */ jr     $ra
/* 1648 */ addiu  $sp, $sp, 0x40

# move state 1: animation 14, goes into the ground, forgets the target
glabel SnowWormSmall_moveStateWithdraw
/* 164C */ lui    $gp, 0x0
/* 1650 */ ori    $gp, $gp, 0x0
/* 1654 */ nop
/* 1658 */ addiu  $sp, $sp, -0x38
/* 165C */ sw     $s1, 0x24($sp)
/* 1660 */ sw     $s0, 0x20($sp)
/* 1664 */ or     $s0, $a1, $zero
/* 1668 */ or     $s1, $a0, $zero
/* 166C */ sw     $ra, 0x2C($sp)
/* 1670 */ sw     $gp, 0x28($sp)
/* 1674 */ sw     $a2, 0x40($sp)
/* 1678 */ lw     $t6, 0xB8($s1)
/* 167C */ or     $a0, $s1, $zero
/* 1680 */ sw     $t6, 0x34($sp)
/* 1684 */ lb     $t7, 0x272($s0)
/* 1688 */ beql   $t7, $zero, .L16B0
/* 168C */ lui    $at, 0x3E80
/* 1690 */ lw     $t9, GOT_objSetAnim($gp)
/* 1694 */ addiu  $a1, $zero, 0xE
/* 1698 */ addiu  $a2, $zero, 0x0
/* 169C */ jalr   $t9
/* 16A0 */ or     $a3, $zero, $zero
/* 16A4 */ lw     $gp, 0x28($sp)
/* 16A8 */ sb     $zero, 0x33A($s0)
/* 16AC */ lui    $at, 0x3E80
.L16B0:
/* 16B0 */ mtc1   $at, $f4
/* 16B4 */ lwc1   $f6, 0x98($s1)
/* 16B8 */ lw     $t8, 0x34($sp)
/* 16BC */ c.lt.s $f4, $f6
/* 16C0 */ nop
/* 16C4 */ bc1fl  .L16E4
/* 16C8 */ lb     $t2, 0x272($s0)
/* 16CC */ lw     $t9, 0x3F4($t8)
/* 16D0 */ sw     $t9, 0x30($sp)
/* 16D4 */ lbu    $t0, 0x8($t9)
/* 16D8 */ ori    $t1, $t0, 0x2
/* 16DC */ sb     $t1, 0x8($t9)
/* 16E0 */ lb     $t2, 0x272($s0)
.L16E4:
/* 16E4 */ beql   $t2, $zero, .L1718
/* 16E8 */ lb     $t3, 0x33A($s0)
/* 16EC */ lw     $t9, GOT_objHitsOff($gp)
/* 16F0 */ or     $a0, $s1, $zero
/* 16F4 */ jalr   $t9
/* 16F8 */ nop
/* 16FC */ lw     $gp, 0x28($sp)
/* 1700 */ mtc1   $zero, $f10
/* 1704 */ lw     $at, GOT_ro($gp)
/* 1708 */ lwc1   $f8, %lo(ro_38)($at)
/* 170C */ swc1   $f10, 0x278($s0)
/* 1710 */ swc1   $f8, 0x298($s0)
/* 1714 */ lb     $t3, 0x33A($s0)
.L1718:
/* 1718 */ beqz   $t3, .L178C
/* 171C */ nop
/* 1720 */ lw     $t9, GOT_bitTableSet($gp)
/* 1724 */ lw     $t4, 0x34($sp)
/* 1728 */ or     $a1, $zero, $zero
/* 172C */ jalr   $t9
/* 1730 */ lh     $a0, 0x39E($t4)
/* 1734 */ lw     $gp, 0x28($sp)
/* 1738 */ or     $a0, $s1, $zero
/* 173C */ addiu  $a1, $zero, 0x8
/* 1740 */ lw     $t9, GOT_objSetAnim($gp)
/* 1744 */ addiu  $a2, $zero, 0x0
/* 1748 */ or     $a3, $zero, $zero
/* 174C */ jalr   $t9
/* 1750 */ nop
/* 1754 */ lw     $gp, 0x28($sp)
/* 1758 */ sw     $zero, 0x2C8($s0)
/* 175C */ sb     $zero, 0x25B($s0)
/* 1760 */ sb     $zero, 0x33D($s0)
/* 1764 */ lw     $t5, 0x34($sp)
/* 1768 */ sh     $zero, 0x3B6($t5)
/* 176C */ lw     $t6, 0x30($sp)
/* 1770 */ lbu    $t7, 0x9($t6)
/* 1774 */ andi   $t8, $t7, 0x2
/* 1778 */ bnez   $t8, .L178C
/* 177C */ nop
/* 1780 */ lbu    $t0, 0xAF($s1)
/* 1784 */ ori    $t1, $t0, 0x8
/* 1788 */ sb     $t1, 0xAF($s1)
.L178C:
/* 178C */ lw     $t2, GOT_gDLL_objfsa($gp)
/* 1790 */ lw     $t9, GOT_data($gp)
/* 1794 */ or     $a0, $s1, $zero
/* 1798 */ lw     $t2, 0x0($t2)
/* 179C */ addiu  $t9, $t9, %lo(data_1C)
/* 17A0 */ sw     $t9, 0x10($sp)
/* 17A4 */ lw     $t3, 0x0($t2)
/* 17A8 */ or     $a1, $s0, $zero
/* 17AC */ addiu  $a2, $zero, 0x7
/* 17B0 */ lw     $t9, 0x34($t3)  # gDLL_objfsa[12]
/* 17B4 */ or     $a3, $zero, $zero
/* 17B8 */ jalr   $t9
/* 17BC */ nop
/* 17C0 */ lw     $gp, 0x28($sp)
/* 17C4 */ or     $v0, $zero, $zero
/* 17C8 */ lw     $ra, 0x2C($sp)
/* 17CC */ lw     $s0, 0x20($sp)
/* 17D0 */ lw     $s1, 0x24($sp)
/* 17D4 */ jr     $ra
/* 17D8 */ addiu  $sp, $sp, 0x38

# move state 2: attack with animation 6 or 7; wakes the others
glabel SnowWormSmall_moveStateBite
/* 17DC */ lui    $gp, 0x0
/* 17E0 */ ori    $gp, $gp, 0x0
/* 17E4 */ nop
/* 17E8 */ addiu  $sp, $sp, -0x38
/* 17EC */ sw     $s1, 0x24($sp)
/* 17F0 */ sw     $s0, 0x20($sp)
/* 17F4 */ or     $s0, $a0, $zero
/* 17F8 */ or     $s1, $a1, $zero
/* 17FC */ sw     $ra, 0x2C($sp)
/* 1800 */ sw     $gp, 0x28($sp)
/* 1804 */ sw     $a2, 0x40($sp)
/* 1808 */ lw     $t6, 0xB8($s0)
/* 180C */ sw     $t6, 0x34($sp)
/* 1810 */ lb     $t7, 0x272($s1)
/* 1814 */ beqz   $t7, .L1830
/* 1818 */ nop
/* 181C */ lw     $t9, GOT_objHitsOn($gp)
/* 1820 */ or     $a0, $s0, $zero
/* 1824 */ jalr   $t9
/* 1828 */ nop
/* 182C */ lw     $gp, 0x28($sp)
.L1830:
/* 1830 */ lw     $t9, GOT_objSetAttack($gp)
/* 1834 */ or     $a0, $s0, $zero
/* 1838 */ addiu  $a1, $zero, 0xA
/* 183C */ addiu  $a2, $zero, 0x1
/* 1840 */ jalr   $t9
/* 1844 */ addiu  $a3, $zero, -0x1
/* 1848 */ lw     $t9, 0x54($s0)
/* 184C */ lw     $gp, 0x28($sp)
/* 1850 */ addiu  $t8, $zero, 0xA
/* 1854 */ sb     $t8, 0x5D($t9)
/* 1858 */ lw     $t1, 0x54($s0)
/* 185C */ addiu  $t0, $zero, 0x1
/* 1860 */ or     $a0, $s0, $zero
/* 1864 */ sb     $t0, 0x5E($t1)
/* 1868 */ lw     $t9, GOT_hitAddExtraObject($gp)
/* 186C */ jalr   $t9
/* 1870 */ nop
/* 1874 */ lb     $t2, 0x272($s1)
/* 1878 */ lw     $gp, 0x28($sp)
/* 187C */ beql   $t2, $zero, .L1960
/* 1880 */ mtc1   $zero, $f8
/* 1884 */ lw     $t9, GOT_text($gp)
/* 1888 */ or     $a0, $s0, $zero
/* 188C */ addiu  $t9, $t9, %lo(SnowWormSmall_wakeOthers)
/* 1890 */ jalr   $t9
/* 1894 */ nop
/* 1898 */ lw     $gp, 0x28($sp)
/* 189C */ or     $a0, $zero, $zero
/* 18A0 */ addiu  $a1, $zero, 0x1
/* 18A4 */ lw     $t9, GOT_mathRnd($gp)
/* 18A8 */ jalr   $t9
/* 18AC */ nop
/* 18B0 */ beqz   $v0, .L18E8
/* 18B4 */ lw     $gp, 0x28($sp)
/* 18B8 */ lb     $t3, 0x272($s1)
/* 18BC */ or     $a0, $s0, $zero
/* 18C0 */ beql   $t3, $zero, .L1918
/* 18C4 */ addiu  $t5, $zero, 0x1
/* 18C8 */ lw     $t9, GOT_objSetAnim($gp)
/* 18CC */ addiu  $a1, $zero, 0x6
/* 18D0 */ addiu  $a2, $zero, 0x0
/* 18D4 */ jalr   $t9
/* 18D8 */ or     $a3, $zero, $zero
/* 18DC */ lw     $gp, 0x28($sp)
/* 18E0 */ b      .L1914
/* 18E4 */ sb     $zero, 0x33A($s1)
.L18E8:
/* 18E8 */ lb     $t4, 0x272($s1)
/* 18EC */ or     $a0, $s0, $zero
/* 18F0 */ beql   $t4, $zero, .L1918
/* 18F4 */ addiu  $t5, $zero, 0x1
/* 18F8 */ lw     $t9, GOT_objSetAnim($gp)
/* 18FC */ addiu  $a1, $zero, 0x7
/* 1900 */ addiu  $a2, $zero, 0x0
/* 1904 */ jalr   $t9
/* 1908 */ or     $a3, $zero, $zero
/* 190C */ lw     $gp, 0x28($sp)
/* 1910 */ sb     $zero, 0x33A($s1)
.L1914:
/* 1914 */ addiu  $t5, $zero, 0x1
.L1918:
/* 1918 */ sb     $t5, 0x341($s1)
/* 191C */ lw     $t6, 0x34($sp)
/* 1920 */ lui    $at, 0x4F80
/* 1924 */ lbu    $t7, 0x3B8($t6)
/* 1928 */ mtc1   $t7, $f4
/* 192C */ bgez   $t7, .L1940
/* 1930 */ cvt.s.w $f6, $f4
/* 1934 */ mtc1   $at, $f8
/* 1938 */ nop
/* 193C */ add.s  $f6, $f6, $f8
.L1940:
/* 1940 */ lw     $at, GOT_ro($gp)
/* 1944 */ lwc1   $f10, %lo(ro_3C)($at)
/* 1948 */ lw     $at, GOT_ro($gp)
/* 194C */ div.s  $f16, $f6, $f10
/* 1950 */ lwc1   $f18, %lo(ro_40)($at)
/* 1954 */ add.s  $f4, $f16, $f18
/* 1958 */ swc1   $f4, 0x298($s1)
/* 195C */ mtc1   $zero, $f8
.L1960:
/* 1960 */ or     $a0, $zero, $zero
/* 1964 */ addiu  $a1, $zero, 0x2
/* 1968 */ swc1   $f8, 0x278($s1)
/* 196C */ lw     $t9, GOT_mathRnd($gp)
/* 1970 */ jalr   $t9
/* 1974 */ nop
/* 1978 */ lw     $gp, 0x28($sp)
/* 197C */ or     $a0, $s0, $zero
/* 1980 */ or     $a1, $s1, $zero
/* 1984 */ lw     $t9, GOT_gDLL_objfsa($gp)
/* 1988 */ lw     $t8, GOT_data($gp)
/* 198C */ or     $a2, $zero, $zero
/* 1990 */ lw     $t9, 0x0($t9)
/* 1994 */ addiu  $t8, $t8, %lo(data_C)
/* 1998 */ sw     $t8, 0x10($sp)
/* 199C */ lw     $t0, 0x0($t9)
/* 19A0 */ or     $a3, $v0, $zero
/* 19A4 */ lw     $t9, 0x34($t0)  # gDLL_objfsa[12]
/* 19A8 */ jalr   $t9
/* 19AC */ nop
/* 19B0 */ lw     $gp, 0x28($sp)
/* 19B4 */ or     $a0, $zero, $zero
/* 19B8 */ addiu  $a1, $zero, 0x2
/* 19BC */ lw     $t9, GOT_mathRnd($gp)
/* 19C0 */ jalr   $t9
/* 19C4 */ nop
/* 19C8 */ lw     $gp, 0x28($sp)
/* 19CC */ or     $a0, $s0, $zero
/* 19D0 */ or     $a1, $s1, $zero
/* 19D4 */ lw     $t2, GOT_gDLL_objfsa($gp)
/* 19D8 */ lw     $t1, GOT_data($gp)
/* 19DC */ addiu  $a2, $zero, 0x7
/* 19E0 */ lw     $t2, 0x0($t2)
/* 19E4 */ addiu  $t1, $t1, %lo(data_C)
/* 19E8 */ sw     $t1, 0x10($sp)
/* 19EC */ lw     $t3, 0x0($t2)
/* 19F0 */ or     $a3, $v0, $zero
/* 19F4 */ lw     $t9, 0x34($t3)  # gDLL_objfsa[12]
/* 19F8 */ jalr   $t9
/* 19FC */ nop
/* 1A00 */ lw     $gp, 0x28($sp)
/* 1A04 */ or     $v0, $zero, $zero
/* 1A08 */ lw     $ra, 0x2C($sp)
/* 1A0C */ lw     $s0, 0x20($sp)
/* 1A10 */ lw     $s1, 0x24($sp)
/* 1A14 */ jr     $ra
/* 1A18 */ addiu  $sp, $sp, 0x38

# move state 3: animation 5, stands
glabel SnowWormSmall_moveStateWait
/* 1A1C */ lui    $gp, 0x0
/* 1A20 */ ori    $gp, $gp, 0x0
/* 1A24 */ nop
/* 1A28 */ addiu  $sp, $sp, -0x28
/* 1A2C */ sw     $s1, 0x1C($sp)
/* 1A30 */ sw     $s0, 0x18($sp)
/* 1A34 */ or     $s0, $a0, $zero
/* 1A38 */ or     $s1, $a1, $zero
/* 1A3C */ sw     $ra, 0x24($sp)
/* 1A40 */ sw     $gp, 0x20($sp)
/* 1A44 */ sw     $a2, 0x30($sp)
/* 1A48 */ lb     $t6, 0x272($s1)
/* 1A4C */ beqz   $t6, .L1A68
/* 1A50 */ nop
/* 1A54 */ lw     $t9, GOT_objHitsOn($gp)
/* 1A58 */ or     $a0, $s0, $zero
/* 1A5C */ jalr   $t9
/* 1A60 */ nop
/* 1A64 */ lw     $gp, 0x20($sp)
.L1A68:
/* 1A68 */ lw     $t9, GOT_objSetAttack($gp)
/* 1A6C */ or     $a0, $s0, $zero
/* 1A70 */ addiu  $a1, $zero, 0xA
/* 1A74 */ addiu  $a2, $zero, 0x1
/* 1A78 */ jalr   $t9
/* 1A7C */ addiu  $a3, $zero, -0x1
/* 1A80 */ lw     $t8, 0x54($s0)
/* 1A84 */ lw     $gp, 0x20($sp)
/* 1A88 */ addiu  $t7, $zero, 0xA
/* 1A8C */ sb     $t7, 0x5D($t8)
/* 1A90 */ lw     $t0, 0x54($s0)
/* 1A94 */ addiu  $t9, $zero, 0x1
/* 1A98 */ or     $a0, $s0, $zero
/* 1A9C */ sb     $t9, 0x5E($t0)
/* 1AA0 */ lw     $t9, GOT_hitAddExtraObject($gp)
/* 1AA4 */ jalr   $t9
/* 1AA8 */ nop
/* 1AAC */ lw     $gp, 0x20($sp)
/* 1AB0 */ lb     $t1, 0x272($s1)
/* 1AB4 */ or     $a0, $s0, $zero
/* 1AB8 */ lw     $at, GOT_ro($gp)
/* 1ABC */ lwc1   $f4, %lo(ro_44)($at)
/* 1AC0 */ beqz   $t1, .L1AE4
/* 1AC4 */ swc1   $f4, 0x298($s1)
/* 1AC8 */ lw     $t9, GOT_objSetAnim($gp)
/* 1ACC */ addiu  $a1, $zero, 0x5
/* 1AD0 */ addiu  $a2, $zero, 0x0
/* 1AD4 */ jalr   $t9
/* 1AD8 */ or     $a3, $zero, $zero
/* 1ADC */ lw     $gp, 0x20($sp)
/* 1AE0 */ sb     $zero, 0x33A($s1)
.L1AE4:
/* 1AE4 */ addiu  $t2, $zero, 0x1
/* 1AE8 */ sb     $t2, 0x341($s1)
/* 1AEC */ or     $v0, $zero, $zero
/* 1AF0 */ lw     $ra, 0x24($sp)
/* 1AF4 */ lw     $s0, 0x18($sp)
/* 1AF8 */ lw     $s1, 0x1C($sp)
/* 1AFC */ jr     $ra
/* 1B00 */ addiu  $sp, $sp, 0x28

# move state 4: animation 10; its event lets a spit object go; wakes the others
glabel SnowWormSmall_moveStateSpit
/* 1B04 */ lui    $gp, 0x0
/* 1B08 */ ori    $gp, $gp, 0x0
/* 1B0C */ nop
/* 1B10 */ addiu  $sp, $sp, -0x40
/* 1B14 */ sw     $s1, 0x2C($sp)
/* 1B18 */ sw     $s0, 0x28($sp)
/* 1B1C */ or     $s0, $a0, $zero
/* 1B20 */ or     $s1, $a1, $zero
/* 1B24 */ sw     $ra, 0x34($sp)
/* 1B28 */ sw     $gp, 0x30($sp)
/* 1B2C */ sw     $a2, 0x48($sp)
/* 1B30 */ lw     $t6, 0xB8($s0)
/* 1B34 */ sw     $t6, 0x38($sp)
/* 1B38 */ lb     $t7, 0x272($s1)
/* 1B3C */ beqz   $t7, .L1B58
/* 1B40 */ nop
/* 1B44 */ lw     $t9, GOT_objHitsOn($gp)
/* 1B48 */ or     $a0, $s0, $zero
/* 1B4C */ jalr   $t9
/* 1B50 */ nop
/* 1B54 */ lw     $gp, 0x30($sp)
.L1B58:
/* 1B58 */ lw     $t9, GOT_objSetAttack($gp)
/* 1B5C */ or     $a0, $s0, $zero
/* 1B60 */ addiu  $a1, $zero, 0xA
/* 1B64 */ addiu  $a2, $zero, 0x1
/* 1B68 */ jalr   $t9
/* 1B6C */ addiu  $a3, $zero, -0x1
/* 1B70 */ lw     $t9, 0x54($s0)
/* 1B74 */ lw     $gp, 0x30($sp)
/* 1B78 */ addiu  $t8, $zero, 0xA
/* 1B7C */ sb     $t8, 0x5D($t9)
/* 1B80 */ lw     $t1, 0x54($s0)
/* 1B84 */ addiu  $t0, $zero, 0x1
/* 1B88 */ or     $a0, $s0, $zero
/* 1B8C */ sb     $t0, 0x5E($t1)
/* 1B90 */ lw     $t9, GOT_hitAddExtraObject($gp)
/* 1B94 */ jalr   $t9
/* 1B98 */ nop
/* 1B9C */ lb     $v0, 0x272($s1)
/* 1BA0 */ lw     $gp, 0x30($sp)
/* 1BA4 */ beqz   $v0, .L1BC8
/* 1BA8 */ nop
/* 1BAC */ lw     $t9, GOT_text($gp)
/* 1BB0 */ or     $a0, $s0, $zero
/* 1BB4 */ addiu  $t9, $t9, %lo(SnowWormSmall_wakeOthers)
/* 1BB8 */ jalr   $t9
/* 1BBC */ nop
/* 1BC0 */ lw     $gp, 0x30($sp)
/* 1BC4 */ lb     $v0, 0x272($s1)
.L1BC8:
/* 1BC8 */ lw     $at, GOT_ro($gp)
/* 1BCC */ or     $a0, $s0, $zero
/* 1BD0 */ lwc1   $f4, %lo(ro_48)($at)
/* 1BD4 */ beqz   $v0, .L1BF8
/* 1BD8 */ swc1   $f4, 0x298($s1)
/* 1BDC */ lw     $t9, GOT_objSetAnim($gp)
/* 1BE0 */ addiu  $a1, $zero, 0xA
/* 1BE4 */ addiu  $a2, $zero, 0x0
/* 1BE8 */ jalr   $t9
/* 1BEC */ or     $a3, $zero, $zero
/* 1BF0 */ lw     $gp, 0x30($sp)
/* 1BF4 */ sb     $zero, 0x33A($s1)
.L1BF8:
/* 1BF8 */ lw     $v1, 0x308($s1)
/* 1BFC */ addiu  $t2, $zero, 0x1
/* 1C00 */ sb     $t2, 0x341($s1)
/* 1C04 */ andi   $t3, $v1, 0x1
/* 1C08 */ beqz   $t3, .L1C68
/* 1C0C */ lw     $t4, 0x38($sp)
/* 1C10 */ lw     $v0, 0x3F4($t4)
/* 1C14 */ addiu  $at, $zero, -0x2
/* 1C18 */ and    $t5, $v1, $at
/* 1C1C */ sw     $t5, 0x308($s1)
/* 1C20 */ lbu    $t6, 0x8($v0)
/* 1C24 */ lw     $t8, GOT_gDLL_amsfx($gp)
/* 1C28 */ lw     $a1, GOT_data($gp)
/* 1C2C */ ori    $t7, $t6, 0x1
/* 1C30 */ sb     $t7, 0x8($v0)
/* 1C34 */ lw     $t8, 0x0($t8)
/* 1C38 */ sw     $zero, 0x18($sp)
/* 1C3C */ sw     $zero, 0x14($sp)
/* 1C40 */ sw     $zero, 0x10($sp)
/* 1C44 */ lw     $t9, 0x0($t8)
/* 1C48 */ or     $a0, $s0, $zero
/* 1C4C */ addiu  $a2, $zero, 0x7F
/* 1C50 */ lw     $t9, 0xC($t9)  # gDLL_amsfx[2]
/* 1C54 */ or     $a3, $zero, $zero
/* 1C58 */ lhu    $a1, %lo(data_18+2)($a1)
/* 1C5C */ jalr   $t9
/* 1C60 */ nop
/* 1C64 */ lw     $gp, 0x30($sp)
.L1C68:
/* 1C68 */ or     $v0, $zero, $zero
/* 1C6C */ lw     $ra, 0x34($sp)
/* 1C70 */ lw     $s0, 0x28($sp)
/* 1C74 */ lw     $s1, 0x2C($sp)
/* 1C78 */ jr     $ra
/* 1C7C */ addiu  $sp, $sp, 0x40

# move state 5: animation 0 with hit and voice sounds; wakes the others
glabel SnowWormSmall_moveStateHurt
/* 1C80 */ lui    $gp, 0x0
/* 1C84 */ ori    $gp, $gp, 0x0
/* 1C88 */ nop
/* 1C8C */ addiu  $sp, $sp, -0x30
/* 1C90 */ sw     $s0, 0x24($sp)
/* 1C94 */ or     $s0, $a1, $zero
/* 1C98 */ sw     $ra, 0x2C($sp)
/* 1C9C */ sw     $gp, 0x28($sp)
/* 1CA0 */ sw     $a0, 0x30($sp)
/* 1CA4 */ sw     $a2, 0x38($sp)
/* 1CA8 */ lb     $v1, 0x272($s0)
/* 1CAC */ lw     $a0, 0x30($sp)
/* 1CB0 */ beqz   $v1, .L1CD8
/* 1CB4 */ nop
/* 1CB8 */ lw     $t9, GOT_objSetAnim($gp)
/* 1CBC */ or     $a1, $zero, $zero
/* 1CC0 */ addiu  $a2, $zero, 0x0
/* 1CC4 */ jalr   $t9
/* 1CC8 */ or     $a3, $zero, $zero
/* 1CCC */ lw     $gp, 0x28($sp)
/* 1CD0 */ sb     $zero, 0x33A($s0)
/* 1CD4 */ lb     $v1, 0x272($s0)
.L1CD8:
/* 1CD8 */ beqz   $v1, .L1E4C
/* 1CDC */ nop
/* 1CE0 */ lw     $t9, GOT_text($gp)
/* 1CE4 */ lw     $a0, 0x30($sp)
/* 1CE8 */ addiu  $t9, $t9, %lo(SnowWormSmall_wakeOthers)
/* 1CEC */ jalr   $t9
/* 1CF0 */ nop
/* 1CF4 */ lw     $gp, 0x28($sp)
/* 1CF8 */ lw     $t9, GOT_objGetPlayer($gp)
/* 1CFC */ jalr   $t9
/* 1D00 */ nop
/* 1D04 */ lw     $a0, 0xC8($v0)
/* 1D08 */ lw     $gp, 0x28($sp)
/* 1D0C */ lw     $t6, 0x68($a0)
/* 1D10 */ lw     $t7, 0x0($t6)
/* 1D14 */ lw     $t9, 0x44($t7)
/* 1D18 */ jalr   $t9
/* 1D1C */ nop
/* 1D20 */ beqz   $v0, .L1D8C
/* 1D24 */ lw     $gp, 0x28($sp)
/* 1D28 */ lw     $t9, GOT_mathRnd($gp)
/* 1D2C */ addiu  $a0, $zero, 0x3
/* 1D30 */ addiu  $a1, $zero, 0x4
/* 1D34 */ jalr   $t9
/* 1D38 */ nop
/* 1D3C */ lw     $gp, 0x28($sp)
/* 1D40 */ sll    $t8, $v0, 2
/* 1D44 */ lw     $a0, 0x30($sp)
/* 1D48 */ lw     $t0, GOT_data($gp)
/* 1D4C */ lw     $t2, GOT_gDLL_amsfx($gp)
/* 1D50 */ addiu  $a2, $zero, 0x7F
/* 1D54 */ addiu  $t0, $t0, %lo(data_2C)
/* 1D58 */ addu   $t1, $t8, $t0
/* 1D5C */ lhu    $a1, 0x2($t1)
/* 1D60 */ lw     $t2, 0x0($t2)
/* 1D64 */ sw     $zero, 0x18($sp)
/* 1D68 */ sw     $zero, 0x14($sp)
/* 1D6C */ sw     $zero, 0x10($sp)
/* 1D70 */ lw     $t3, 0x0($t2)
/* 1D74 */ or     $a3, $zero, $zero
/* 1D78 */ lw     $t9, 0xC($t3)  # gDLL_amsfx[2]
/* 1D7C */ jalr   $t9
/* 1D80 */ nop
/* 1D84 */ b      .L1DEC
/* 1D88 */ lw     $gp, 0x28($sp)
.L1D8C:
/* 1D8C */ lw     $t9, GOT_mathRnd($gp)
/* 1D90 */ or     $a0, $zero, $zero
/* 1D94 */ addiu  $a1, $zero, 0x2
/* 1D98 */ jalr   $t9
/* 1D9C */ nop
/* 1DA0 */ lw     $gp, 0x28($sp)
/* 1DA4 */ sll    $t4, $v0, 2
/* 1DA8 */ lw     $a0, 0x30($sp)
/* 1DAC */ lw     $t5, GOT_data($gp)
/* 1DB0 */ lw     $t7, GOT_gDLL_amsfx($gp)
/* 1DB4 */ addiu  $a2, $zero, 0x7F
/* 1DB8 */ addiu  $t5, $t5, %lo(data_2C)
/* 1DBC */ addu   $t6, $t4, $t5
/* 1DC0 */ lhu    $a1, 0x2($t6)
/* 1DC4 */ lw     $t7, 0x0($t7)
/* 1DC8 */ sw     $zero, 0x18($sp)
/* 1DCC */ sw     $zero, 0x14($sp)
/* 1DD0 */ sw     $zero, 0x10($sp)
/* 1DD4 */ lw     $t8, 0x0($t7)
/* 1DD8 */ or     $a3, $zero, $zero
/* 1DDC */ lw     $t9, 0xC($t8)  # gDLL_amsfx[2]
/* 1DE0 */ jalr   $t9
/* 1DE4 */ nop
/* 1DE8 */ lw     $gp, 0x28($sp)
.L1DEC:
/* 1DEC */ lw     $t9, GOT_mathRnd($gp)
/* 1DF0 */ or     $a0, $zero, $zero
/* 1DF4 */ addiu  $a1, $zero, 0x1
/* 1DF8 */ jalr   $t9
/* 1DFC */ nop
/* 1E00 */ lw     $gp, 0x28($sp)
/* 1E04 */ sll    $t0, $v0, 2
/* 1E08 */ lw     $a0, 0x30($sp)
/* 1E0C */ lw     $t1, GOT_data($gp)
/* 1E10 */ lw     $t3, GOT_gDLL_amsfx($gp)
/* 1E14 */ addiu  $a2, $zero, 0x7F
/* 1E18 */ addiu  $t1, $t1, %lo(data_0)
/* 1E1C */ addu   $t2, $t0, $t1
/* 1E20 */ lhu    $a1, 0x2($t2)
/* 1E24 */ lw     $t3, 0x0($t3)
/* 1E28 */ sw     $zero, 0x18($sp)
/* 1E2C */ sw     $zero, 0x14($sp)
/* 1E30 */ sw     $zero, 0x10($sp)
/* 1E34 */ lw     $t4, 0x0($t3)
/* 1E38 */ or     $a3, $zero, $zero
/* 1E3C */ lw     $t9, 0xC($t4)  # gDLL_amsfx[2]
/* 1E40 */ jalr   $t9
/* 1E44 */ nop
/* 1E48 */ lw     $gp, 0x28($sp)
.L1E4C:
/* 1E4C */ lw     $at, GOT_ro($gp)
/* 1E50 */ addiu  $t5, $zero, 0x3
/* 1E54 */ sb     $t5, 0x341($s0)
/* 1E58 */ mtc1   $zero, $f6
/* 1E5C */ lwc1   $f4, %lo(ro_4C)($at)
/* 1E60 */ or     $v0, $zero, $zero
/* 1E64 */ swc1   $f6, 0x278($s0)
/* 1E68 */ swc1   $f4, 0x298($s0)
/* 1E6C */ lw     $ra, 0x2C($sp)
/* 1E70 */ lw     $s0, 0x24($sp)
/* 1E74 */ addiu  $sp, $sp, 0x30
/* 1E78 */ jr     $ra
/* 1E7C */ nop

# same code as SandEels_moveStateDie
glabel SnowWormSmall_moveStateDie
/* 1E80 */ lui    $gp, 0x0
/* 1E84 */ ori    $gp, $gp, 0x0
/* 1E88 */ nop
/* 1E8C */ addiu  $sp, $sp, -0x40
/* 1E90 */ sw     $s1, 0x2C($sp)
/* 1E94 */ sw     $s0, 0x28($sp)
/* 1E98 */ mtc1   $zero, $f0
/* 1E9C */ or     $s0, $a1, $zero
/* 1EA0 */ or     $s1, $a0, $zero
/* 1EA4 */ sw     $ra, 0x34($sp)
/* 1EA8 */ sw     $gp, 0x30($sp)
/* 1EAC */ sw     $a2, 0x48($sp)
/* 1EB0 */ lw     $t6, 0xB8($s1)
/* 1EB4 */ lw     $at, GOT_ro($gp)
/* 1EB8 */ addiu  $t7, $zero, 0x3
/* 1EBC */ sw     $t6, 0x3C($sp)
/* 1EC0 */ lb     $t8, 0x272($s0)
/* 1EC4 */ sb     $t7, 0x341($s0)
/* 1EC8 */ lwc1   $f4, %lo(ro_50)($at)
/* 1ECC */ swc1   $f0, 0x278($s0)
/* 1ED0 */ swc1   $f0, 0x27C($s0)
/* 1ED4 */ beqz   $t8, .L1EFC
/* 1ED8 */ swc1   $f4, 0x298($s0)
/* 1EDC */ lw     $t9, GOT_objSetAnim($gp)
/* 1EE0 */ mfc1   $a2, $f0
/* 1EE4 */ or     $a0, $s1, $zero
/* 1EE8 */ addiu  $a1, $zero, 0x1
/* 1EEC */ jalr   $t9
/* 1EF0 */ or     $a3, $zero, $zero
/* 1EF4 */ lw     $gp, 0x30($sp)
/* 1EF8 */ sb     $zero, 0x33A($s0)
.L1EFC:
/* 1EFC */ lbu    $v1, 0x34A($s0)
/* 1F00 */ andi   $t9, $v1, 0x1
/* 1F04 */ bnel   $t9, $zero, .L1FF4
/* 1F08 */ andi   $t2, $v1, 0x2
/* 1F0C */ lw     $t9, GOT_mathRnd($gp)
/* 1F10 */ or     $a0, $zero, $zero
/* 1F14 */ addiu  $a1, $zero, 0x2
/* 1F18 */ jalr   $t9
/* 1F1C */ nop
/* 1F20 */ lw     $gp, 0x30($sp)
/* 1F24 */ sll    $t0, $v0, 2
/* 1F28 */ or     $a0, $s1, $zero
/* 1F2C */ lw     $t1, GOT_data($gp)
/* 1F30 */ lw     $t3, GOT_gDLL_amsfx($gp)
/* 1F34 */ addiu  $a2, $zero, 0x7F
/* 1F38 */ addiu  $t1, $t1, %lo(data_2C)
/* 1F3C */ addu   $t2, $t0, $t1
/* 1F40 */ lhu    $a1, 0x2($t2)
/* 1F44 */ lw     $t3, 0x0($t3)
/* 1F48 */ sw     $zero, 0x18($sp)
/* 1F4C */ sw     $zero, 0x14($sp)
/* 1F50 */ sw     $zero, 0x10($sp)
/* 1F54 */ lw     $t4, 0x0($t3)
/* 1F58 */ or     $a3, $zero, $zero
/* 1F5C */ lw     $t9, 0xC($t4)  # gDLL_amsfx[2]
/* 1F60 */ jalr   $t9
/* 1F64 */ nop
/* 1F68 */ lw     $gp, 0x30($sp)
/* 1F6C */ sw     $zero, 0x10($sp)
/* 1F70 */ sw     $zero, 0x14($sp)
/* 1F74 */ lw     $t5, GOT_gDLL_amsfx($gp)
/* 1F78 */ sw     $zero, 0x18($sp)
/* 1F7C */ or     $a0, $s1, $zero
/* 1F80 */ lw     $t5, 0x0($t5)
/* 1F84 */ addiu  $a1, $zero, 0xB21
/* 1F88 */ addiu  $a2, $zero, 0x7F
/* 1F8C */ lw     $t6, 0x0($t5)
/* 1F90 */ or     $a3, $zero, $zero
/* 1F94 */ lw     $t9, 0xC($t6)  # gDLL_amsfx[2]
/* 1F98 */ jalr   $t9
/* 1F9C */ nop
/* 1FA0 */ lw     $gp, 0x30($sp)
/* 1FA4 */ sw     $zero, 0x10($sp)
/* 1FA8 */ sw     $zero, 0x14($sp)
/* 1FAC */ lw     $t7, GOT_gDLL_amsfx($gp)
/* 1FB0 */ sw     $zero, 0x18($sp)
/* 1FB4 */ lw     $a1, GOT_data($gp)
/* 1FB8 */ lw     $t7, 0x0($t7)
/* 1FBC */ or     $a0, $s1, $zero
/* 1FC0 */ addiu  $a2, $zero, 0x7F
/* 1FC4 */ lw     $t8, 0x0($t7)
/* 1FC8 */ or     $a3, $zero, $zero
/* 1FCC */ lhu    $a1, %lo(data_8+2)($a1)
/* 1FD0 */ lw     $t9, 0xC($t8)  # gDLL_amsfx[2]
/* 1FD4 */ jalr   $t9
/* 1FD8 */ nop
/* 1FDC */ lbu    $t0, 0x34A($s0)
/* 1FE0 */ lw     $gp, 0x30($sp)
/* 1FE4 */ ori    $t1, $t0, 0x1
/* 1FE8 */ sb     $t1, 0x34A($s0)
/* 1FEC */ andi   $v1, $t1, 0xFF
/* 1FF0 */ andi   $t2, $v1, 0x2
.L1FF4:
/* 1FF4 */ bnel   $t2, $zero, .L2090
/* 1FF8 */ or     $v0, $zero, $zero
/* 1FFC */ lw     $at, GOT_ro($gp)
/* 2000 */ lwc1   $f8, 0x98($s1)
/* 2004 */ lwc1   $f6, %lo(ro_54)($at)
/* 2008 */ c.lt.s $f6, $f8
/* 200C */ nop
/* 2010 */ bc1fl  .L2090
/* 2014 */ or     $v0, $zero, $zero
/* 2018 */ lw     $t3, GOT_gDLL_amsfx($gp)
/* 201C */ sw     $zero, 0x10($sp)
/* 2020 */ sw     $zero, 0x14($sp)
/* 2024 */ lw     $t3, 0x0($t3)
/* 2028 */ sw     $zero, 0x18($sp)
/* 202C */ or     $a0, $s1, $zero
/* 2030 */ lw     $t4, 0x0($t3)
/* 2034 */ addiu  $a1, $zero, 0xB1F
/* 2038 */ addiu  $a2, $zero, 0x7F
/* 203C */ lw     $t9, 0xC($t4)  # gDLL_amsfx[2]
/* 2040 */ or     $a3, $zero, $zero
/* 2044 */ jalr   $t9
/* 2048 */ nop
/* 204C */ lw     $gp, 0x30($sp)
/* 2050 */ lbu    $t5, 0x34A($s0)
/* 2054 */ or     $a0, $s1, $zero
/* 2058 */ lw     $t8, GOT_gDLL_baddiecontrol($gp)
/* 205C */ ori    $t6, $t5, 0x2
/* 2060 */ sb     $t6, 0x34A($s0)
/* 2064 */ lw     $t8, 0x0($t8)
/* 2068 */ lw     $t7, 0x3C($sp)
/* 206C */ addiu  $a2, $zero, -0x1
/* 2070 */ lw     $t0, 0x0($t8)
/* 2074 */ or     $a3, $zero, $zero
/* 2078 */ lh     $a1, 0x3E0($t7)
/* 207C */ lw     $t9, 0x4C($t0)  # gDLL_baddiecontrol[18]
/* 2080 */ jalr   $t9
/* 2084 */ nop
/* 2088 */ lw     $gp, 0x30($sp)
/* 208C */ or     $v0, $zero, $zero
.L2090:
/* 2090 */ lw     $ra, 0x34($sp)
/* 2094 */ lw     $s0, 0x28($sp)
/* 2098 */ lw     $s1, 0x2C($sp)
/* 209C */ jr     $ra
/* 20A0 */ addiu  $sp, $sp, 0x40

# state 0: runs move state 0, then fight state 5
glabel SnowWormSmall_stateRise
/* 20A4 */ lui    $gp, 0x0
/* 20A8 */ ori    $gp, $gp, 0x0
/* 20AC */ nop
/* 20B0 */ addiu  $sp, $sp, -0x20
/* 20B4 */ sw     $ra, 0x1C($sp)
/* 20B8 */ sw     $gp, 0x18($sp)
/* 20BC */ sw     $a2, 0x28($sp)
/* 20C0 */ lw     $t6, 0x2C8($a1)
/* 20C4 */ beql   $t6, $zero, .L2124
/* 20C8 */ or     $v0, $zero, $zero
/* 20CC */ lb     $t7, 0x273($a1)
/* 20D0 */ beql   $t7, $zero, .L2110
/* 20D4 */ lb     $t0, 0x33A($a1)
/* 20D8 */ mtc1   $zero, $f0
/* 20DC */ lw     $t8, GOT_gDLL_objfsa($gp)
/* 20E0 */ or     $a2, $zero, $zero
/* 20E4 */ swc1   $f0, 0x27C($a1)
/* 20E8 */ swc1   $f0, 0x278($a1)
/* 20EC */ lw     $t8, 0x0($t8)
/* 20F0 */ sw     $a1, 0x24($sp)
/* 20F4 */ lw     $t9, 0x0($t8)
/* 20F8 */ lw     $t9, 0x14($t9)  # gDLL_objfsa[4]
/* 20FC */ jalr   $t9
/* 2100 */ nop
/* 2104 */ lw     $gp, 0x18($sp)
/* 2108 */ lw     $a1, 0x24($sp)
/* 210C */ lb     $t0, 0x33A($a1)
.L2110:
/* 2110 */ beql   $t0, $zero, .L2124
/* 2114 */ or     $v0, $zero, $zero
/* 2118 */ b      .L2124
/* 211C */ addiu  $v0, $zero, 0x6
/* 2120 */ or     $v0, $zero, $zero
.L2124:
/* 2124 */ lw     $ra, 0x1C($sp)
/* 2128 */ addiu  $sp, $sp, 0x20
/* 212C */ jr     $ra
/* 2130 */ nop

# state 1: no life left: state 2; else after the animation fight state 5
glabel SnowWormSmall_stateHurt
/* 2134 */ sw     $a0, 0x0($sp)
/* 2138 */ sw     $a2, 0x8($sp)
/* 213C */ lb     $t6, 0x348($a1)
/* 2140 */ bgtzl  $t6, .L2154
/* 2144 */ lb     $t7, 0x33A($a1)
/* 2148 */ jr     $ra
/* 214C */ addiu  $v0, $zero, 0x3
/* 2150 */ lb     $t7, 0x33A($a1)
.L2154:
/* 2154 */ or     $v0, $zero, $zero
/* 2158 */ beqz   $t7, .L2168
/* 215C */ nop
/* 2160 */ jr     $ra
/* 2164 */ addiu  $v0, $zero, 0x6
.L2168:
/* 2168 */ jr     $ra
/* 216C */ nop

# state 2: runs move state 6, tells all others, then state 3
glabel SnowWormSmall_stateDie
/* 2170 */ lui    $gp, 0x0
/* 2174 */ ori    $gp, $gp, 0x0
/* 2178 */ nop
/* 217C */ addiu  $sp, $sp, -0x28
/* 2180 */ sw     $s0, 0x1C($sp)
/* 2184 */ or     $s0, $a0, $zero
/* 2188 */ sw     $ra, 0x24($sp)
/* 218C */ sw     $gp, 0x20($sp)
/* 2190 */ sw     $a2, 0x30($sp)
/* 2194 */ lb     $t6, 0x273($a1)
/* 2198 */ lw     $v1, 0xB8($s0)
/* 219C */ beql   $t6, $zero, .L2214
/* 21A0 */ lb     $t2, 0x33A($a1)
/* 21A4 */ mtc1   $zero, $f0
/* 21A8 */ lw     $v0, 0x3F4($v1)
/* 21AC */ lw     $t7, GOT_gDLL_objfsa($gp)
/* 21B0 */ or     $a0, $s0, $zero
/* 21B4 */ swc1   $f0, 0x0($v0)
/* 21B8 */ swc1   $f0, 0x4($v0)
/* 21BC */ lw     $t7, 0x0($t7)
/* 21C0 */ sw     $a1, 0x2C($sp)
/* 21C4 */ addiu  $a2, $zero, 0x6
/* 21C8 */ lw     $t8, 0x0($t7)
/* 21CC */ lw     $t9, 0x14($t8)  # gDLL_objfsa[4]
/* 21D0 */ jalr   $t9
/* 21D4 */ nop
/* 21D8 */ lw     $a1, 0x2C($sp)
/* 21DC */ lw     $gp, 0x20($sp)
/* 21E0 */ or     $a0, $s0, $zero
/* 21E4 */ sw     $zero, 0x2C8($a1)
/* 21E8 */ sb     $zero, 0x25B($a1)
/* 21EC */ sb     $zero, 0x33D($a1)
/* 21F0 */ lw     $t9, GOT_objHitsOff($gp)
/* 21F4 */ jalr   $t9
/* 21F8 */ nop
/* 21FC */ lbu    $t0, 0xAF($s0)
/* 2200 */ lw     $gp, 0x20($sp)
/* 2204 */ ori    $t1, $t0, 0x8
/* 2208 */ b      .L2264
/* 220C */ sb     $t1, 0xAF($s0)
/* 2210 */ lb     $t2, 0x33A($a1)
.L2214:
/* 2214 */ addiu  $a1, $zero, 0x3
/* 2218 */ or     $a0, $zero, $zero
/* 221C */ beql   $t2, $zero, .L2268
/* 2220 */ or     $v0, $zero, $zero
/* 2224 */ lw     $t9, GOT_objSendMessageToAll($gp)
/* 2228 */ or     $a2, $s0, $zero
/* 222C */ lui    $a3, 0xE
/* 2230 */ jalr   $t9
/* 2234 */ sw     $s0, 0x10($sp)
/* 2238 */ lw     $t3, 0x4C($s0)
/* 223C */ lw     $gp, 0x20($sp)
/* 2240 */ bnez   $t3, .L225C
/* 2244 */ nop
/* 2248 */ lw     $t9, GOT_objFreeObject($gp)
/* 224C */ or     $a0, $s0, $zero
/* 2250 */ jalr   $t9
/* 2254 */ nop
/* 2258 */ lw     $gp, 0x20($sp)
.L225C:
/* 225C */ b      .L2268
/* 2260 */ addiu  $v0, $zero, 0x4
.L2264:
/* 2264 */ or     $v0, $zero, $zero
.L2268:
/* 2268 */ lw     $ra, 0x24($sp)
/* 226C */ lw     $s0, 0x1C($sp)
/* 2270 */ addiu  $sp, $sp, 0x28
/* 2274 */ jr     $ra
/* 2278 */ nop

# state 3: sets its game bits
glabel SnowWormSmall_stateDead
/* 227C */ lui    $gp, 0x0
/* 2280 */ ori    $gp, $gp, 0x0
/* 2284 */ nop
/* 2288 */ addiu  $sp, $sp, -0x28
/* 228C */ sw     $a2, 0x30($sp)
/* 2290 */ or     $a2, $a0, $zero
/* 2294 */ sw     $ra, 0x1C($sp)
/* 2298 */ sw     $gp, 0x18($sp)
/* 229C */ sw     $a0, 0x28($sp)
/* 22A0 */ lb     $t6, 0x273($a1)
/* 22A4 */ beql   $t6, $zero, .L2308
/* 22A8 */ or     $v0, $zero, $zero
/* 22AC */ lw     $v0, 0xB8($a2)
/* 22B0 */ addiu  $at, $zero, -0x1
/* 22B4 */ lh     $a0, 0x39E($v0)
/* 22B8 */ sb     $zero, 0x3B4($v0)
/* 22BC */ beql   $a0, $at, .L22E4
/* 22C0 */ lh     $a0, 0x39C($v0)
/* 22C4 */ lw     $t9, GOT_bitTableSet($gp)
/* 22C8 */ or     $a1, $zero, $zero
/* 22CC */ sw     $v0, 0x24($sp)
/* 22D0 */ jalr   $t9
/* 22D4 */ nop
/* 22D8 */ lw     $gp, 0x18($sp)
/* 22DC */ lw     $v0, 0x24($sp)
/* 22E0 */ lh     $a0, 0x39C($v0)
.L22E4:
/* 22E4 */ addiu  $at, $zero, -0x1
/* 22E8 */ beql   $a0, $at, .L2308
/* 22EC */ or     $v0, $zero, $zero
/* 22F0 */ lw     $t9, GOT_bitTableSet($gp)
/* 22F4 */ addiu  $a1, $zero, 0x1
/* 22F8 */ jalr   $t9
/* 22FC */ nop
/* 2300 */ lw     $gp, 0x18($sp)
/* 2304 */ or     $v0, $zero, $zero
.L2308:
/* 2308 */ lw     $ra, 0x1C($sp)
/* 230C */ addiu  $sp, $sp, 0x28
/* 2310 */ jr     $ra
/* 2314 */ nop

# state 4: starts move state 1, back into the ground
glabel SnowWormSmall_stateWithdraw
/* 2318 */ lui    $gp, 0x0
/* 231C */ ori    $gp, $gp, 0x0
/* 2320 */ nop
/* 2324 */ addiu  $sp, $sp, -0x28
/* 2328 */ sw     $ra, 0x1C($sp)
/* 232C */ sw     $gp, 0x18($sp)
/* 2330 */ sw     $a2, 0x30($sp)
/* 2334 */ lb     $t6, 0x273($a1)
/* 2338 */ lw     $v1, 0xB8($a0)
/* 233C */ beql   $t6, $zero, .L2380
/* 2340 */ or     $v0, $zero, $zero
/* 2344 */ lw     $t7, GOT_gDLL_objfsa($gp)
/* 2348 */ sw     $v1, 0x24($sp)
/* 234C */ addiu  $a2, $zero, 0x1
/* 2350 */ lw     $t7, 0x0($t7)
/* 2354 */ lw     $t8, 0x0($t7)
/* 2358 */ lw     $t9, 0x14($t8)  # gDLL_objfsa[4]
/* 235C */ jalr   $t9
/* 2360 */ nop
/* 2364 */ lw     $v1, 0x24($sp)
/* 2368 */ mtc1   $zero, $f0
/* 236C */ lw     $gp, 0x18($sp)
/* 2370 */ lw     $v0, 0x3F4($v1)
/* 2374 */ swc1   $f0, 0x0($v0)
/* 2378 */ swc1   $f0, 0x4($v0)
/* 237C */ or     $v0, $zero, $zero
.L2380:
/* 2380 */ lw     $ra, 0x1C($sp)
/* 2384 */ addiu  $sp, $sp, 0x28
/* 2388 */ jr     $ra
/* 238C */ nop

# state 5: target lost: state 4; else spits, bites or waits by chance and by what the others do
glabel SnowWormSmall_stateFight
/* 2390 */ lui    $gp, 0x0
/* 2394 */ ori    $gp, $gp, 0x0
/* 2398 */ nop
/* 239C */ addiu  $sp, $sp, -0x40
/* 23A0 */ sw     $s1, 0x1C($sp)
/* 23A4 */ sw     $s0, 0x18($sp)
/* 23A8 */ or     $s0, $a0, $zero
/* 23AC */ or     $s1, $a1, $zero
/* 23B0 */ sw     $ra, 0x24($sp)
/* 23B4 */ sw     $gp, 0x20($sp)
/* 23B8 */ sw     $a2, 0x48($sp)
/* 23BC */ lb     $t6, 0x33A($s1)
/* 23C0 */ lw     $v0, 0xB8($s0)
/* 23C4 */ bnel   $t6, $zero, .L23DC
/* 23C8 */ lhu    $t8, 0x3E2($v0)
/* 23CC */ lb     $t7, 0x273($s1)
/* 23D0 */ beql   $t7, $zero, .L25CC
/* 23D4 */ or     $v0, $zero, $zero
/* 23D8 */ lhu    $t8, 0x3E2($v0)
.L23DC:
/* 23DC */ lw     $v1, 0x3F4($v0)
/* 23E0 */ or     $a0, $s0, $zero
/* 23E4 */ mtc1   $t8, $f4
/* 23E8 */ or     $a1, $s1, $zero
/* 23EC */ bgez   $t8, .L2404
/* 23F0 */ cvt.s.w $f4, $f4
/* 23F4 */ lui    $at, 0x4F80
/* 23F8 */ mtc1   $at, $f6
/* 23FC */ nop
/* 2400 */ add.s  $f4, $f4, $f6
.L2404:
/* 2404 */ lw     $t9, GOT_gDLL_baddiecontrol($gp)
/* 2408 */ sw     $v0, 0x3C($sp)
/* 240C */ sw     $v1, 0x38($sp)
/* 2410 */ lw     $t9, 0x0($t9)
/* 2414 */ mfc1   $a2, $f4
/* 2418 */ addiu  $a3, $zero, 0x1
/* 241C */ lw     $t0, 0x0($t9)
/* 2420 */ lw     $t9, 0x44($t0)  # gDLL_baddiecontrol[16]
/* 2424 */ jalr   $t9
/* 2428 */ nop
/* 242C */ lw     $gp, 0x20($sp)
/* 2430 */ beqz   $v0, .L244C
/* 2434 */ lw     $v1, 0x38($sp)
/* 2438 */ lbu    $t1, 0x9($v1)
/* 243C */ addiu  $v0, $zero, 0x5
/* 2440 */ andi   $t2, $t1, 0xFFFD
/* 2444 */ b      .L25CC
/* 2448 */ sb     $t2, 0x9($v1)
.L244C:
/* 244C */ lw     $t9, GOT_text($gp)
/* 2450 */ or     $a0, $s0, $zero
/* 2454 */ addiu  $a1, $sp, 0x30
/* 2458 */ addiu  $t9, $t9, %lo(SnowWormSmall_countOthers)
/* 245C */ addiu  $a2, $sp, 0x2C
/* 2460 */ addiu  $a3, $sp, 0x28
/* 2464 */ jalr   $t9
/* 2468 */ sw     $v1, 0x38($sp)
/* 246C */ lw     $gp, 0x20($sp)
/* 2470 */ lw     $t3, 0x3C($sp)
/* 2474 */ or     $a0, $zero, $zero
/* 2478 */ lw     $t9, GOT_mathRnd($gp)
/* 247C */ lbu    $a1, 0x3B8($t3)
/* 2480 */ jalr   $t9
/* 2484 */ nop
/* 2488 */ lw     $t4, 0x30($sp)
/* 248C */ lw     $gp, 0x20($sp)
/* 2490 */ lw     $v1, 0x38($sp)
/* 2494 */ slti   $at, $t4, 0x5
/* 2498 */ beqz   $at, .L24B4
/* 249C */ lw     $t7, 0x3C($sp)
/* 24A0 */ lbu    $t5, 0x9($v1)
/* 24A4 */ slti   $at, $v0, 0x21
/* 24A8 */ andi   $t6, $t5, 0x1
/* 24AC */ beqz   $t6, .L24FC
/* 24B0 */ nop
.L24B4:
/* 24B4 */ lbu    $t8, 0x3B0($t7)
/* 24B8 */ andi   $t0, $t8, 0x2
/* 24BC */ beqz   $t0, .L24D0
/* 24C0 */ nop
/* 24C4 */ lbu    $t9, 0x9($v1)
/* 24C8 */ ori    $t1, $t9, 0x1
/* 24CC */ sb     $t1, 0x9($v1)
.L24D0:
/* 24D0 */ lw     $t2, GOT_gDLL_objfsa($gp)
/* 24D4 */ or     $a0, $s0, $zero
/* 24D8 */ or     $a1, $s1, $zero
/* 24DC */ lw     $t2, 0x0($t2)
/* 24E0 */ addiu  $a2, $zero, 0x4
/* 24E4 */ lw     $t3, 0x0($t2)
/* 24E8 */ lw     $t9, 0x14($t3)  # gDLL_objfsa[4]
/* 24EC */ jalr   $t9
/* 24F0 */ nop
/* 24F4 */ b      .L25C8
/* 24F8 */ lw     $gp, 0x20($sp)
.L24FC:
/* 24FC */ bnez   $at, .L2568
/* 2500 */ lw     $t4, 0x28($sp)
/* 2504 */ slti   $at, $t4, 0x2
/* 2508 */ bnez   $at, .L253C
/* 250C */ nop
/* 2510 */ lw     $t5, GOT_gDLL_objfsa($gp)
/* 2514 */ or     $a0, $s0, $zero
/* 2518 */ or     $a1, $s1, $zero
/* 251C */ lw     $t5, 0x0($t5)
/* 2520 */ addiu  $a2, $zero, 0x2
/* 2524 */ lw     $t6, 0x0($t5)
/* 2528 */ lw     $t9, 0x14($t6)  # gDLL_objfsa[4]
/* 252C */ jalr   $t9
/* 2530 */ nop
/* 2534 */ b      .L25C8
/* 2538 */ lw     $gp, 0x20($sp)
.L253C:
/* 253C */ lw     $t7, GOT_gDLL_objfsa($gp)
/* 2540 */ or     $a0, $s0, $zero
/* 2544 */ or     $a1, $s1, $zero
/* 2548 */ lw     $t7, 0x0($t7)
/* 254C */ addiu  $a2, $zero, 0x4
/* 2550 */ lw     $t8, 0x0($t7)
/* 2554 */ lw     $t9, 0x14($t8)  # gDLL_objfsa[4]
/* 2558 */ jalr   $t9
/* 255C */ nop
/* 2560 */ b      .L25C8
/* 2564 */ lw     $gp, 0x20($sp)
.L2568:
/* 2568 */ slti   $at, $v0, 0x11
/* 256C */ bnez   $at, .L25A0
/* 2570 */ nop
/* 2574 */ lw     $t0, GOT_gDLL_objfsa($gp)
/* 2578 */ or     $a0, $s0, $zero
/* 257C */ or     $a1, $s1, $zero
/* 2580 */ lw     $t0, 0x0($t0)
/* 2584 */ addiu  $a2, $zero, 0x2
/* 2588 */ lw     $t1, 0x0($t0)
/* 258C */ lw     $t9, 0x14($t1)  # gDLL_objfsa[4]
/* 2590 */ jalr   $t9
/* 2594 */ nop
/* 2598 */ b      .L25C8
/* 259C */ lw     $gp, 0x20($sp)
.L25A0:
/* 25A0 */ lw     $t2, GOT_gDLL_objfsa($gp)
/* 25A4 */ or     $a0, $s0, $zero
/* 25A8 */ or     $a1, $s1, $zero
/* 25AC */ lw     $t2, 0x0($t2)
/* 25B0 */ addiu  $a2, $zero, 0x3
/* 25B4 */ lw     $t3, 0x0($t2)
/* 25B8 */ lw     $t9, 0x14($t3)  # gDLL_objfsa[4]
/* 25BC */ jalr   $t9
/* 25C0 */ nop
/* 25C4 */ lw     $gp, 0x20($sp)
.L25C8:
/* 25C8 */ or     $v0, $zero, $zero
.L25CC:
/* 25CC */ lw     $ra, 0x24($sp)
/* 25D0 */ lw     $s0, 0x18($sp)
/* 25D4 */ lw     $s1, 0x1C($sp)
/* 25D8 */ jr     $ra
/* 25DC */ addiu  $sp, $sp, 0x40

dll_rodata
ro_0:
    .asciz "BADDIE:SnowWorm Unknown message [%d]\n"
    .balign 4
ro_28:
    .word 0x461C4000  # 10000f
ro_2C:
    .word 0x461C4000  # 10000f
ro_30:
    .word 0x3C449BA6  # 0.012f
ro_34:
    .word 0x3F333333  # 0.7f
ro_38:
    .word 0x3C23D70A  # 0.01f
ro_3C:
    .word 0x469C4000  # 20000f
ro_40:
    .word 0x3BA3D70A  # 0.005f
ro_44:
    .word 0x3C23D70A  # 0.01f
ro_48:
    .word 0x3C23D70A  # 0.01f
ro_4C:
    .word 0x3C75C28F  # 0.015f
ro_50:
    .word 0x3C03126F  # 0.008f
ro_54:
    .word 0x3E99999A  # 0.3f
    .word 0x00000000
    .word 0x00000000

dll_data
data_0:
    .word 0x000005FF
    .word 0x00000600
data_8:
    .word 0x00000601
data_C:
    .word 0x000005FB
    .word 0x000005FC
    .word 0x000005FD
data_18:
    .word 0x000005FE
data_1C:
    .word 0x00000602
data_20:
    .word 0x0000033A
    .word 0x0000033C
    .word 0x0000033D
data_2C:
    .word 0x00000374
    .word 0x00000375
    .word 0x00000376
    .word 0x0000025B
    .word 0x0000025C
data_40:
    .word 0x00000005
    .word 0x00000005
    .word 0x00000005
    .word 0x00000005
    .word 0x00000005
    .word 0x00000005
    .word 0x00000005
    .word 0x00000005
    .word 0x00000005
    .word 0x00000005
    .word 0x00000005
    .word 0x00000005
    .word 0x00000005
    .word 0x00000005
    .word 0x00000002
    .word 0x00000005
    .word 0x00000005
    .word 0x00000005
    .word 0x00000005
    .word 0x00000005
    .word 0x00000005
    .word 0x00000005
    .word 0x00000005
    .word 0x00000005
    .word 0x00000005
    .word 0x00000005
    .word 0x00000005
    .word 0x00000005
data_B0:
    .word 0xFFFFFFFF
    .word 0xFFFFFFFF
    .word 0xFFFFFFFF
    .word 0xFFFFFFFF
    .word 0xFFFFFFFF
    .word 0xFFFFFFFF
    .word 0xFFFFFFFF
data_CC:
    .word 0x02060167
    .word 0x01650206
data_D4:
    .word 0x02060167
    .word 0x01650206
    .word 0x00000000

dll_bss
bss_0: .space 0x20
bss_20: .space 0x18
bss_38: .space 0x8
bss_40: .space 0x4
bss_44: .space 0x4
bss_48: .space 0x4
bss_4C: .space 0x4
