# DLL 688 (id 0x81DF): DBstealerworm (objects: DBstealerworm)
# text 0x3000, rodata 0x310, data 0x120, bss 0x60
.include "dll.inc"

dll_header 9, 1, 1
dll_ctor   DBstealerworm_ctor
dll_dtor   DBstealerworm_dtor
dll_export DBstealerworm_setup  # 0
dll_export DBstealerworm_control  # 1
dll_export DBstealerworm_update  # 2
dll_export DBstealerworm_print  # 3
dll_export DBstealerworm_free  # 4
dll_export DBstealerworm_getModelFlags  # 5
dll_export DBstealerworm_getStateSize  # 6
dll_export DBstealerworm_getState  # 7
dll_export DBstealerworm_receiveOrder  # 8
dll_header_end

dll_got
got_import gDLL_baddiecontrol, 0x10
got_import objAddObjectType, 0x14
got_import bzero, 0x18
got_import mathRnd, 0x1C
got_import objSetAnim, 0x20
got_import gDLL_objfsa, 0x24
got_import objHitsOn, 0x28
got_import objAllocMessages, 0x2C
got_import gDLL_animseq, 0x30
got_import gDLL_newday, 0x34
got_import objDrawModel, 0x38
got_import objGetAttachPoint, 0x3C
got_import objFreeObjectType, 0x40
got_import objFreeObject, 0x44
got_import objGetPlayer, 0x48
got_import sqrtf, 0x4C
got_import gDLL_partfx, 0x50
got_import D_8008C958, 0x54
got_import objGetNearestType, 0x58
got_import gDLL_amsfx, 0x5C
got_import objNewPlacement, 0x60
got_import objSetupObject, 0x64
got_import osTvType, 0x68
got_import objGetSpineJoints, 0x6C
got_import objFindJoint, 0x70
got_import objGetAngleTo, 0x74
got_import objFindNearestOtherInGroup, 0x78
got_import diPrintf, 0x7C
got_import mathSinF, 0x80
got_import mathCosF, 0x84
got_import bitTableSet, 0x88
got_import objSetAttack, 0x8C
got_import hitAddExtraObject, 0x90
got_import objSendMessage, 0x94
got_import objHitsOff, 0x98
got_import objClearAttack, 0x9C
got_import objIsInGroup, 0xA0
got_import objCalcAnimSpeed, 0xA4
got_import objSendMessageToAll, 0xA8
dll_gp_relocs
    .word DBstealerworm_initStates
    .word DBstealerworm_ctor
    .word DBstealerworm_setup
    .word DBstealerworm_control
    .word DBstealerworm_update
    .word DBstealerworm_print
    .word DBstealerworm_free
    .word DBstealerworm_handleHit
    .word DBstealerworm_updateActive
    .word DBstealerworm_updateBuried
    .word DBstealerworm_updateEffects
    .word DBstealerworm_createSpit
    .word DBstealerworm_bendBody
    .word DBstealerworm_moveToTarget
    .word DBstealerworm_avoidObjects
    .word DBstealerworm_findNearestInGroups
    .word DBstealerworm_stateAppear
    .word DBstealerworm_stateDigIn
    .word DBstealerworm_stateAttack
    .word DBstealerworm_stateAttackAnim5
    .word DBstealerworm_stateShoot
    .word DBstealerworm_stateHit
    .word DBstealerworm_stateDie
    .word DBstealerworm_stateCrawl
    .word DBstealerworm_statePickUpEgg
    .word DBstealerworm_stateThrowEgg
    .word DBstealerworm_logicStart
    .word DBstealerworm_logicHit
    .word DBstealerworm_logicDie
    .word DBstealerworm_logicDead
    .word DBstealerworm_logicDigIn
    .word DBstealerworm_logicStealEgg
dll_data_relocs
dll_got_end

dll_text

# same code as RopeBaddie_initStates: fills the tables of 10 move states and 6 logic states
glabel DBstealerworm_initStates
/* 0000 */ lui    $gp, 0x0
/* 0004 */ ori    $gp, $gp, 0x0
/* 0008 */ nop
/* 000C */ lw     $v0, GOT_bss($gp)
/* 0010 */ lw     $v1, GOT_bss($gp)
/* 0014 */ addiu  $v0, $v0, %lo(bss_0)
/* 0018 */ addiu  $v1, $v1, %lo(bss_28)
/* 001C */ lw     $t6, GOT_text($gp)
/* 0020 */ lw     $t7, GOT_text($gp)
/* 0024 */ lw     $t8, GOT_text($gp)
/* 0028 */ lw     $t9, GOT_text($gp)
/* 002C */ lw     $t0, GOT_text($gp)
/* 0030 */ lw     $t1, GOT_text($gp)
/* 0034 */ addiu  $t6, $t6, %lo(DBstealerworm_stateAppear)
/* 0038 */ addiu  $t7, $t7, %lo(DBstealerworm_stateDigIn)
/* 003C */ addiu  $t8, $t8, %lo(DBstealerworm_stateAttack)
/* 0040 */ addiu  $t9, $t9, %lo(DBstealerworm_stateAttackAnim5)
/* 0044 */ addiu  $t0, $t0, %lo(DBstealerworm_stateShoot)
/* 0048 */ addiu  $t1, $t1, %lo(DBstealerworm_stateHit)
/* 004C */ sw     $t6, 0x0($v0)
/* 0050 */ sw     $t7, 0x4($v0)
/* 0054 */ sw     $t8, 0x8($v0)
/* 0058 */ sw     $t9, 0xC($v0)
/* 005C */ sw     $t0, 0x10($v0)
/* 0060 */ sw     $t1, 0x14($v0)
/* 0064 */ lw     $t2, GOT_text($gp)
/* 0068 */ lw     $t3, GOT_text($gp)
/* 006C */ lw     $t4, GOT_text($gp)
/* 0070 */ lw     $t5, GOT_text($gp)
/* 0074 */ lw     $t6, GOT_text($gp)
/* 0078 */ lw     $t7, GOT_text($gp)
/* 007C */ lw     $t8, GOT_text($gp)
/* 0080 */ lw     $t9, GOT_text($gp)
/* 0084 */ lw     $t0, GOT_text($gp)
/* 0088 */ lw     $t1, GOT_text($gp)
/* 008C */ addiu  $t2, $t2, %lo(DBstealerworm_stateDie)
/* 0090 */ addiu  $t3, $t3, %lo(DBstealerworm_stateCrawl)
/* 0094 */ addiu  $t4, $t4, %lo(DBstealerworm_statePickUpEgg)
/* 0098 */ addiu  $t5, $t5, %lo(DBstealerworm_stateThrowEgg)
/* 009C */ addiu  $t6, $t6, %lo(DBstealerworm_logicStart)
/* 00A0 */ addiu  $t7, $t7, %lo(DBstealerworm_logicHit)
/* 00A4 */ addiu  $t8, $t8, %lo(DBstealerworm_logicDie)
/* 00A8 */ addiu  $t9, $t9, %lo(DBstealerworm_logicDead)
/* 00AC */ addiu  $t0, $t0, %lo(DBstealerworm_logicDigIn)
/* 00B0 */ addiu  $t1, $t1, %lo(DBstealerworm_logicStealEgg)
/* 00B4 */ sw     $t2, 0x18($v0)
/* 00B8 */ sw     $t3, 0x1C($v0)
/* 00BC */ sw     $t4, 0x20($v0)
/* 00C0 */ sw     $t5, 0x24($v0)
/* 00C4 */ sw     $t6, 0x0($v1)
/* 00C8 */ sw     $t7, 0x4($v1)
/* 00CC */ sw     $t8, 0x8($v1)
/* 00D0 */ sw     $t9, 0xC($v1)
/* 00D4 */ sw     $t0, 0x10($v1)
/* 00D8 */ sw     $t1, 0x14($v1)
/* 00DC */ jr     $ra
/* 00E0 */ nop

glabel DBstealerworm_ctor
/* 00E4 */ lui    $gp, 0x0
/* 00E8 */ ori    $gp, $gp, 0x0
/* 00EC */ nop
/* 00F0 */ addiu  $sp, $sp, -0x20
/* 00F4 */ sw     $ra, 0x1C($sp)
/* 00F8 */ sw     $gp, 0x18($sp)
/* 00FC */ sw     $a0, 0x20($sp)
/* 0100 */ lw     $t9, GOT_text($gp)
/* 0104 */ addiu  $t9, $t9, %lo(DBstealerworm_initStates)
/* 0108 */ jalr   $t9
/* 010C */ nop
/* 0110 */ lw     $gp, 0x18($sp)
/* 0114 */ lw     $ra, 0x1C($sp)
/* 0118 */ addiu  $sp, $sp, 0x20
/* 011C */ jr     $ra
/* 0120 */ nop

glabel DBstealerworm_dtor
/* 0124 */ sw     $a0, 0x0($sp)
/* 0128 */ jr     $ra
/* 012C */ nop

# export 0
glabel DBstealerworm_setup
/* 0130 */ lui    $gp, 0x0
/* 0134 */ ori    $gp, $gp, 0x0
/* 0138 */ nop
/* 013C */ addiu  $sp, $sp, -0x40
/* 0140 */ sw     $s0, 0x28($sp)
/* 0144 */ or     $s0, $a0, $zero
/* 0148 */ sw     $ra, 0x34($sp)
/* 014C */ sw     $gp, 0x30($sp)
/* 0150 */ sw     $s1, 0x2C($sp)
/* 0154 */ lw     $s1, 0xB8($s0)
/* 0158 */ beqz   $a2, .L164
/* 015C */ addiu  $v0, $zero, 0x6
/* 0160 */ addiu  $v0, $zero, 0x7
.L164:
/* 0164 */ lbu    $t6, 0x2B($a1)
/* 0168 */ addiu  $t0, $zero, 0x6
/* 016C */ addiu  $t1, $zero, 0x102
/* 0170 */ andi   $t7, $t6, 0x20
/* 0174 */ bnez   $t7, .L184
/* 0178 */ lui    $at, 0x41A0
/* 017C */ ori    $t8, $v0, 0x8
/* 0180 */ andi   $v0, $t8, 0xFF
.L184:
/* 0184 */ lw     $t2, GOT_gDLL_baddiecontrol($gp)
/* 0188 */ mtc1   $at, $f4
/* 018C */ sw     $t0, 0x10($sp)
/* 0190 */ lw     $t2, 0x0($t2)
/* 0194 */ sw     $t1, 0x14($sp)
/* 0198 */ sw     $v0, 0x18($sp)
/* 019C */ sw     $a1, 0x44($sp)
/* 01A0 */ swc1   $f4, 0x1C($sp)
/* 01A4 */ lw     $t3, 0x0($t2)
/* 01A8 */ or     $a0, $s0, $zero
/* 01AC */ or     $a2, $s1, $zero
/* 01B0 */ lw     $t9, 0x58($t3)  # gDLL_baddiecontrol[21]
/* 01B4 */ addiu  $a3, $zero, 0xA
/* 01B8 */ jalr   $t9
/* 01BC */ nop
/* 01C0 */ lw     $gp, 0x30($sp)
/* 01C4 */ or     $a0, $s0, $zero
/* 01C8 */ addiu  $a1, $zero, 0x4
/* 01CC */ lw     $t9, GOT_objAddObjectType($gp)
/* 01D0 */ jalr   $t9
/* 01D4 */ nop
/* 01D8 */ lw     $gp, 0x30($sp)
/* 01DC */ sw     $zero, 0xBC($s0)
/* 01E0 */ lw     $a0, 0x3F4($s1)
/* 01E4 */ lw     $t9, GOT_bzero($gp)
/* 01E8 */ addiu  $a1, $zero, 0x20
/* 01EC */ sw     $a0, 0x38($sp)
/* 01F0 */ jalr   $t9
/* 01F4 */ nop
/* 01F8 */ lw     $t4, 0x44($sp)
/* 01FC */ lui    $at, 0x4270
/* 0200 */ mtc1   $at, $f10
/* 0204 */ lh     $t5, 0x2C($t4)
/* 0208 */ lw     $t6, 0x38($sp)
/* 020C */ lw     $gp, 0x30($sp)
/* 0210 */ mtc1   $t5, $f6
/* 0214 */ addiu  $a0, $zero, 0xA
/* 0218 */ addiu  $a1, $zero, 0x12C
/* 021C */ cvt.s.w $f8, $f6
/* 0220 */ mul.s  $f16, $f8, $f10
/* 0224 */ swc1   $f16, 0x4($t6)
/* 0228 */ lw     $t9, GOT_mathRnd($gp)
/* 022C */ jalr   $t9
/* 0230 */ nop
/* 0234 */ mtc1   $v0, $f18
/* 0238 */ lw     $t7, 0x38($sp)
/* 023C */ lw     $gp, 0x30($sp)
/* 0240 */ cvt.s.w $f4, $f18
/* 0244 */ or     $a0, $s0, $zero
/* 0248 */ addiu  $a1, $zero, 0x8
/* 024C */ addiu  $a2, $zero, 0x0
/* 0250 */ or     $a3, $zero, $zero
/* 0254 */ swc1   $f4, 0x8($t7)
/* 0258 */ lw     $t9, GOT_objSetAnim($gp)
/* 025C */ jalr   $t9
/* 0260 */ nop
/* 0264 */ lw     $gp, 0x30($sp)
/* 0268 */ lbu    $t8, 0xAF($s0)
/* 026C */ or     $a0, $s0, $zero
/* 0270 */ lw     $t1, GOT_gDLL_objfsa($gp)
/* 0274 */ ori    $t0, $t8, 0x8
/* 0278 */ sb     $t0, 0xAF($s0)
/* 027C */ lw     $t1, 0x0($t1)
/* 0280 */ or     $a1, $s1, $zero
/* 0284 */ addiu  $a2, $zero, 0x3
/* 0288 */ lw     $t2, 0x0($t1)
/* 028C */ lw     $t9, 0x14($t2)  # gDLL_objfsa[4]
/* 0290 */ jalr   $t9
/* 0294 */ nop
/* 0298 */ lw     $gp, 0x30($sp)
/* 029C */ addiu  $t3, $zero, 0x1
/* 02A0 */ sh     $zero, 0x268($s1)
/* 02A4 */ sb     $t3, 0x25B($s1)
/* 02A8 */ lw     $t9, GOT_objHitsOn($gp)
/* 02AC */ or     $a0, $s0, $zero
/* 02B0 */ jalr   $t9
/* 02B4 */ nop
/* 02B8 */ lw     $gp, 0x30($sp)
/* 02BC */ or     $a0, $s0, $zero
/* 02C0 */ addiu  $a1, $zero, 0x4
/* 02C4 */ lw     $t9, GOT_objAllocMessages($gp)
/* 02C8 */ jalr   $t9
/* 02CC */ nop
/* 02D0 */ lw     $gp, 0x30($sp)
/* 02D4 */ lw     $ra, 0x34($sp)
/* 02D8 */ lw     $s0, 0x28($sp)
/* 02DC */ lw     $s1, 0x2C($sp)
/* 02E0 */ jr     $ra
/* 02E4 */ addiu  $sp, $sp, 0x40

# export 1
glabel DBstealerworm_control
/* 02E8 */ lui    $gp, 0x0
/* 02EC */ ori    $gp, $gp, 0x0
/* 02F0 */ nop
/* 02F4 */ addiu  $sp, $sp, -0x30
/* 02F8 */ sw     $s0, 0x14($sp)
/* 02FC */ or     $s0, $a0, $zero
/* 0300 */ sw     $ra, 0x1C($sp)
/* 0304 */ sw     $gp, 0x18($sp)
/* 0308 */ lbu    $t6, 0xAF($s0)
/* 030C */ lw     $t8, 0xDC($s0)
/* 0310 */ lw     $a1, 0xB8($s0)
/* 0314 */ ori    $t7, $t6, 0x8
/* 0318 */ lw     $v0, 0x4C($s0)
/* 031C */ bnez   $t8, .L460
/* 0320 */ sb     $t7, 0xAF($s0)
/* 0324 */ lw     $t9, 0xE0($s0)
/* 0328 */ bnez   $t9, .L37C
/* 032C */ nop
/* 0330 */ lwc1   $f4, 0x8($v0)
/* 0334 */ lw     $t0, GOT_gDLL_animseq($gp)
/* 0338 */ or     $a1, $s0, $zero
/* 033C */ swc1   $f4, 0xC($s0)
/* 0340 */ lwc1   $f6, 0xC($v0)
/* 0344 */ addiu  $a2, $zero, -0x1
/* 0348 */ swc1   $f6, 0x10($s0)
/* 034C */ lwc1   $f8, 0x10($v0)
/* 0350 */ swc1   $f8, 0x14($s0)
/* 0354 */ lw     $t0, 0x0($t0)
/* 0358 */ lb     $a0, 0x2E($v0)
/* 035C */ lw     $t1, 0x0($t0)
/* 0360 */ lw     $t9, 0x48($t1)  # gDLL_animseq[17]
/* 0364 */ jalr   $t9
/* 0368 */ nop
/* 036C */ lw     $gp, 0x18($sp)
/* 0370 */ addiu  $t2, $zero, 0x1
/* 0374 */ b      .L460
/* 0378 */ sw     $t2, 0xE0($s0)
.L37C:
/* 037C */ lw     $t3, GOT_gDLL_baddiecontrol($gp)
/* 0380 */ sw     $a1, 0x2C($sp)
/* 0384 */ or     $a0, $s0, $zero
/* 0388 */ lw     $t3, 0x0($t3)
/* 038C */ or     $a2, $zero, $zero
/* 0390 */ lw     $t4, 0x0($t3)
/* 0394 */ lw     $t9, 0x30($t4)  # gDLL_baddiecontrol[11]
/* 0398 */ jalr   $t9
/* 039C */ nop
/* 03A0 */ lw     $gp, 0x18($sp)
/* 03A4 */ bnez   $v0, .L3B4
/* 03A8 */ lw     $a1, 0x2C($sp)
/* 03AC */ b      .L460
/* 03B0 */ sh     $zero, 0x3B6($a1)
.L3B4:
/* 03B4 */ lbu    $t5, 0x3B0($a1)
/* 03B8 */ andi   $t6, $t5, 0x10
/* 03BC */ beqz   $t6, .L3F8
/* 03C0 */ nop
/* 03C4 */ lw     $t7, GOT_gDLL_newday($gp)
/* 03C8 */ sw     $a1, 0x2C($sp)
/* 03CC */ addiu  $a0, $sp, 0x20
/* 03D0 */ lw     $t7, 0x0($t7)
/* 03D4 */ lw     $t8, 0x0($t7)
/* 03D8 */ lw     $t9, 0x24($t8)  # gDLL_newday[8]
/* 03DC */ jalr   $t9
/* 03E0 */ nop
/* 03E4 */ lw     $gp, 0x18($sp)
/* 03E8 */ bnez   $v0, .L3F8
/* 03EC */ lw     $a1, 0x2C($sp)
/* 03F0 */ b      .L460
/* 03F4 */ sh     $zero, 0x3B6($a1)
.L3F8:
/* 03F8 */ lw     $t9, GOT_text($gp)
/* 03FC */ or     $a0, $s0, $zero
/* 0400 */ or     $a2, $a1, $zero
/* 0404 */ addiu  $t9, $t9, %lo(DBstealerworm_handleHit)
/* 0408 */ jalr   $t9
/* 040C */ sw     $a1, 0x2C($sp)
/* 0410 */ lw     $a1, 0x2C($sp)
/* 0414 */ lw     $gp, 0x18($sp)
/* 0418 */ lh     $t0, 0x3B6($a1)
/* 041C */ bnez   $t0, .L444
/* 0420 */ nop
/* 0424 */ lw     $t9, GOT_text($gp)
/* 0428 */ or     $a0, $s0, $zero
/* 042C */ or     $a2, $a1, $zero
/* 0430 */ addiu  $t9, $t9, %lo(DBstealerworm_updateBuried)
/* 0434 */ jalr   $t9
/* 0438 */ nop
/* 043C */ b      .L460
/* 0440 */ lw     $gp, 0x18($sp)
.L444:
/* 0444 */ lw     $t9, GOT_text($gp)
/* 0448 */ or     $a0, $s0, $zero
/* 044C */ or     $a2, $a1, $zero
/* 0450 */ addiu  $t9, $t9, %lo(DBstealerworm_updateActive)
/* 0454 */ jalr   $t9
/* 0458 */ nop
/* 045C */ lw     $gp, 0x18($sp)
.L460:
/* 0460 */ lw     $ra, 0x1C($sp)
/* 0464 */ lw     $s0, 0x14($sp)
/* 0468 */ addiu  $sp, $sp, 0x30
/* 046C */ jr     $ra
/* 0470 */ nop

# export 2
glabel DBstealerworm_update
/* 0474 */ lui    $gp, 0x0
/* 0478 */ ori    $gp, $gp, 0x0
/* 047C */ nop
/* 0480 */ addiu  $sp, $sp, -0x20
/* 0484 */ sw     $ra, 0x1C($sp)
/* 0488 */ sw     $gp, 0x18($sp)
/* 048C */ lw     $t6, GOT_gDLL_objfsa($gp)
/* 0490 */ lw     $a2, GOT_bss($gp)
/* 0494 */ lw     $a1, 0xB8($a0)
/* 0498 */ lw     $t6, 0x0($t6)
/* 049C */ addiu  $a2, $a2, %lo(bss_0)
/* 04A0 */ lw     $t7, 0x0($t6)
/* 04A4 */ lw     $t9, 0xC($t7)  # gDLL_objfsa[2]
/* 04A8 */ jalr   $t9
/* 04AC */ nop
/* 04B0 */ lw     $gp, 0x18($sp)
/* 04B4 */ lw     $ra, 0x1C($sp)
/* 04B8 */ addiu  $sp, $sp, 0x20
/* 04BC */ jr     $ra
/* 04C0 */ nop

# export 3
glabel DBstealerworm_print
/* 04C4 */ lui    $gp, 0x0
/* 04C8 */ ori    $gp, $gp, 0x0
/* 04CC */ nop
/* 04D0 */ addiu  $sp, $sp, -0x30
/* 04D4 */ sw     $ra, 0x24($sp)
/* 04D8 */ sw     $gp, 0x20($sp)
/* 04DC */ sw     $a1, 0x34($sp)
/* 04E0 */ sw     $a2, 0x38($sp)
/* 04E4 */ sw     $a3, 0x3C($sp)
/* 04E8 */ lw     $v1, 0xB8($a0)
/* 04EC */ lw     $t0, 0x3F4($v1)
/* 04F0 */ lw     $v0, 0x14($t0)
/* 04F4 */ beql   $v0, $zero, .L538
/* 04F8 */ lb     $t8, 0x47($sp)
/* 04FC */ lwc1   $f4, 0xC($a0)
/* 0500 */ lui    $at, 0x41F0
/* 0504 */ mtc1   $at, $f16
/* 0508 */ swc1   $f4, 0xC($v0)
/* 050C */ lw     $t6, 0x14($t0)
/* 0510 */ lwc1   $f6, 0x10($a0)
/* 0514 */ swc1   $f6, 0x10($t6)
/* 0518 */ lw     $t7, 0x14($t0)
/* 051C */ lwc1   $f8, 0x14($a0)
/* 0520 */ swc1   $f8, 0x14($t7)
/* 0524 */ lw     $v0, 0x14($t0)
/* 0528 */ lwc1   $f10, 0x10($v0)
/* 052C */ add.s  $f18, $f10, $f16
/* 0530 */ swc1   $f18, 0x10($v0)
/* 0534 */ lb     $t8, 0x47($sp)
.L538:
/* 0538 */ beql   $t8, $zero, .L608
/* 053C */ lw     $ra, 0x24($sp)
/* 0540 */ lw     $t9, 0xDC($a0)
/* 0544 */ bnel   $t9, $zero, .L608
/* 0548 */ lw     $ra, 0x24($sp)
/* 054C */ lh     $t1, 0x3B6($v1)
/* 0550 */ lw     $a1, 0x34($sp)
/* 0554 */ lw     $a2, 0x38($sp)
/* 0558 */ beqz   $t1, .L604
/* 055C */ lw     $a3, 0x3C($sp)
/* 0560 */ lw     $t9, GOT_objDrawModel($gp)
/* 0564 */ lui    $at, 0x3F80
/* 0568 */ mtc1   $at, $f4
/* 056C */ lw     $t2, 0x40($sp)
/* 0570 */ sw     $a0, 0x30($sp)
/* 0574 */ sw     $t0, 0x28($sp)
/* 0578 */ sw     $t2, 0x10($sp)
/* 057C */ jalr   $t9
/* 0580 */ swc1   $f4, 0x14($sp)
/* 0584 */ lw     $t0, 0x28($sp)
/* 0588 */ lw     $gp, 0x20($sp)
/* 058C */ lw     $a0, 0x30($sp)
/* 0590 */ lw     $v0, 0x14($t0)
/* 0594 */ beql   $v0, $zero, .L608
/* 0598 */ lw     $ra, 0x24($sp)
/* 059C */ lhu    $t3, 0xB0($v0)
/* 05A0 */ addiu  $a1, $zero, 0x3
/* 05A4 */ addiu  $a2, $v0, 0xC
/* 05A8 */ andi   $t4, $t3, 0x40
/* 05AC */ bnez   $t4, .L604
/* 05B0 */ addiu  $a3, $v0, 0x10
/* 05B4 */ lw     $t9, GOT_objGetAttachPoint($gp)
/* 05B8 */ addiu  $t5, $v0, 0x14
/* 05BC */ sw     $t5, 0x10($sp)
/* 05C0 */ sw     $zero, 0x14($sp)
/* 05C4 */ jalr   $t9
/* 05C8 */ sw     $t0, 0x28($sp)
/* 05CC */ lw     $gp, 0x20($sp)
/* 05D0 */ lw     $t0, 0x28($sp)
/* 05D4 */ lui    $at, 0x3F80
/* 05D8 */ lw     $t9, GOT_objDrawModel($gp)
/* 05DC */ mtc1   $at, $f6
/* 05E0 */ lw     $t6, 0x40($sp)
/* 05E4 */ lw     $a0, 0x14($t0)
/* 05E8 */ lw     $a1, 0x34($sp)
/* 05EC */ lw     $a2, 0x38($sp)
/* 05F0 */ lw     $a3, 0x3C($sp)
/* 05F4 */ swc1   $f6, 0x14($sp)
/* 05F8 */ jalr   $t9
/* 05FC */ sw     $t6, 0x10($sp)
/* 0600 */ lw     $gp, 0x20($sp)
.L604:
/* 0604 */ lw     $ra, 0x24($sp)
.L608:
/* 0608 */ addiu  $sp, $sp, 0x30
/* 060C */ jr     $ra
/* 0610 */ nop

# export 4
glabel DBstealerworm_free
/* 0614 */ lui    $gp, 0x0
/* 0618 */ ori    $gp, $gp, 0x0
/* 061C */ nop
/* 0620 */ addiu  $sp, $sp, -0x28
/* 0624 */ sw     $ra, 0x1C($sp)
/* 0628 */ sw     $gp, 0x18($sp)
/* 062C */ sw     $a1, 0x2C($sp)
/* 0630 */ or     $a3, $a0, $zero
/* 0634 */ lw     $t9, GOT_objFreeObjectType($gp)
/* 0638 */ lw     $t6, 0xB8($a3)
/* 063C */ sw     $a3, 0x28($sp)
/* 0640 */ or     $a0, $a3, $zero
/* 0644 */ addiu  $a1, $zero, 0x4
/* 0648 */ jalr   $t9
/* 064C */ sw     $t6, 0x24($sp)
/* 0650 */ lw     $a3, 0x28($sp)
/* 0654 */ lw     $gp, 0x18($sp)
/* 0658 */ lw     $a0, 0xC8($a3)
/* 065C */ beqz   $a0, .L680
/* 0660 */ nop
/* 0664 */ lw     $t9, GOT_objFreeObject($gp)
/* 0668 */ sw     $a3, 0x28($sp)
/* 066C */ jalr   $t9
/* 0670 */ nop
/* 0674 */ lw     $a3, 0x28($sp)
/* 0678 */ lw     $gp, 0x18($sp)
/* 067C */ sw     $zero, 0xC8($a3)
.L680:
/* 0680 */ lw     $t7, GOT_gDLL_baddiecontrol($gp)
/* 0684 */ or     $a0, $a3, $zero
/* 0688 */ lw     $a1, 0x24($sp)
/* 068C */ lw     $t7, 0x0($t7)
/* 0690 */ addiu  $a2, $zero, 0x20
/* 0694 */ lw     $t8, 0x0($t7)
/* 0698 */ lw     $t9, 0x40($t8)  # gDLL_baddiecontrol[15]
/* 069C */ jalr   $t9
/* 06A0 */ nop
/* 06A4 */ lw     $gp, 0x18($sp)
/* 06A8 */ lw     $ra, 0x1C($sp)
/* 06AC */ addiu  $sp, $sp, 0x28
/* 06B0 */ jr     $ra
/* 06B4 */ nop

# export 5
glabel DBstealerworm_getModelFlags
/* 06B8 */ sw     $a0, 0x0($sp)
/* 06BC */ addiu  $v0, $zero, 0x49
/* 06C0 */ jr     $ra
/* 06C4 */ nop

# export 6
glabel DBstealerworm_getStateSize
/* 06C8 */ sw     $a0, 0x0($sp)
/* 06CC */ sw     $a1, 0x4($sp)
/* 06D0 */ addiu  $v0, $zero, 0x41C
/* 06D4 */ jr     $ra
/* 06D8 */ nop

# export 7; movement state (0x26C)
# export 7
glabel DBstealerworm_getState
/* 06DC */ sw     $a1, 0x4($sp)
/* 06E0 */ lw     $v1, 0xB8($a0)
/* 06E4 */ lh     $v0, 0x26C($v1)
/* 06E8 */ jr     $ra
/* 06EC */ nop

# export 8; command 0x81 clears flag 4 of 0x3B0, without which it does not appear
# export 8
glabel DBstealerworm_receiveOrder
/* 06F0 */ sw     $a1, 0x4($sp)
/* 06F4 */ andi   $t6, $a1, 0xFF
/* 06F8 */ or     $a1, $t6, $zero
/* 06FC */ sw     $a2, 0x8($sp)
/* 0700 */ addiu  $at, $zero, 0x80
/* 0704 */ beq    $a1, $at, .L724
/* 0708 */ lw     $v0, 0xB8($a0)
/* 070C */ addiu  $at, $zero, 0x81
/* 0710 */ bne    $a1, $at, .L724
/* 0714 */ nop
/* 0718 */ lbu    $t7, 0x3B0($v0)
/* 071C */ andi   $t8, $t7, 0xFFFB
/* 0720 */ sb     $t8, 0x3B0($v0)
.L724:
/* 0724 */ jr     $ra
/* 0728 */ nop

# distance to the target, messages, hits, particles 0x323/0x324 coloured by the weapon
glabel DBstealerworm_handleHit
/* 072C */ lui    $gp, 0x0
/* 0730 */ ori    $gp, $gp, 0x0
/* 0734 */ nop
/* 0738 */ addiu  $sp, $sp, -0x78
/* 073C */ sw     $s4, 0x3C($sp)
/* 0740 */ sw     $s1, 0x30($sp)
/* 0744 */ sw     $s0, 0x2C($sp)
/* 0748 */ or     $s0, $a2, $zero
/* 074C */ or     $s1, $a1, $zero
/* 0750 */ or     $s4, $a0, $zero
/* 0754 */ sw     $ra, 0x44($sp)
/* 0758 */ sw     $gp, 0x40($sp)
/* 075C */ sw     $s3, 0x38($sp)
/* 0760 */ sw     $s2, 0x34($sp)
/* 0764 */ lw     $t7, GOT_data($gp)
/* 0768 */ lw     $t2, GOT_data($gp)
/* 076C */ addiu  $t6, $sp, 0x5C
/* 0770 */ addiu  $t7, $t7, %lo(data_110)
/* 0774 */ lw     $at, 0x0($t7)
/* 0778 */ lw     $t0, 0x4($t7)
/* 077C */ addiu  $t2, $t2, %lo(data_118)
/* 0780 */ sw     $at, 0x0($t6)
/* 0784 */ sw     $t0, 0x4($t6)
/* 0788 */ lw     $t5, 0x4($t2)
/* 078C */ lw     $at, 0x0($t2)
/* 0790 */ addiu  $t1, $sp, 0x54
/* 0794 */ sw     $t5, 0x4($t1)
/* 0798 */ sw     $at, 0x0($t1)
/* 079C */ lw     $t9, GOT_objGetPlayer($gp)
/* 07A0 */ jalr   $t9
/* 07A4 */ nop
/* 07A8 */ sw     $v0, 0x50($sp)
/* 07AC */ lw     $v1, 0x2C8($s0)
/* 07B0 */ lw     $gp, 0x40($sp)
/* 07B4 */ beql   $v1, $zero, .L828
/* 07B8 */ lbu    $t6, 0x3B0($s1)
/* 07BC */ lwc1   $f4, 0x18($v1)
/* 07C0 */ lwc1   $f6, 0x18($s4)
/* 07C4 */ sub.s  $f8, $f4, $f6
/* 07C8 */ swc1   $f8, 0x6C($sp)
/* 07CC */ lw     $t9, 0x2C8($s0)
/* 07D0 */ lwc1   $f16, 0x1C($s4)
/* 07D4 */ lwc1   $f10, 0x1C($t9)
/* 07D8 */ lw     $t9, GOT_sqrtf($gp)
/* 07DC */ sub.s  $f18, $f10, $f16
/* 07E0 */ lwc1   $f10, 0x6C($sp)
/* 07E4 */ swc1   $f18, 0x70($sp)
/* 07E8 */ lw     $t8, 0x2C8($s0)
/* 07EC */ lwc1   $f6, 0x20($s4)
/* 07F0 */ mul.s  $f16, $f10, $f10
/* 07F4 */ lwc1   $f4, 0x20($t8)
/* 07F8 */ lwc1   $f18, 0x70($sp)
/* 07FC */ sub.s  $f8, $f4, $f6
/* 0800 */ mul.s  $f4, $f18, $f18
/* 0804 */ swc1   $f8, 0x74($sp)
/* 0808 */ lwc1   $f8, 0x74($sp)
/* 080C */ mul.s  $f10, $f8, $f8
/* 0810 */ add.s  $f6, $f16, $f4
/* 0814 */ jalr   $t9
/* 0818 */ add.s  $f12, $f10, $f6
/* 081C */ lw     $gp, 0x40($sp)
/* 0820 */ swc1   $f0, 0x2B8($s0)
/* 0824 */ lbu    $t6, 0x3B0($s1)
.L828:
/* 0828 */ addiu  $t0, $zero, 0x3
/* 082C */ andi   $t7, $t6, 0x20
/* 0830 */ bnez   $t7, .L878
/* 0834 */ nop
/* 0838 */ sw     $t0, 0x10($sp)
/* 083C */ lh     $t4, 0x3A4($s1)
/* 0840 */ lw     $t1, GOT_gDLL_baddiecontrol($gp)
/* 0844 */ or     $a0, $s4, $zero
/* 0848 */ sw     $t4, 0x14($sp)
/* 084C */ lh     $t3, 0x3A6($s1)
/* 0850 */ lw     $t1, 0x0($t1)
/* 0854 */ or     $a1, $s0, $zero
/* 0858 */ sw     $t3, 0x18($sp)
/* 085C */ lw     $t2, 0x0($t1)
/* 0860 */ addiu  $a2, $s1, 0x3B2
/* 0864 */ addiu  $a3, $zero, 0x2
/* 0868 */ lw     $t9, 0x3C($t2)  # gDLL_baddiecontrol[14]
/* 086C */ jalr   $t9
/* 0870 */ nop
/* 0874 */ lw     $gp, 0x40($sp)
.L878:
/* 0878 */ lw     $t8, GOT_gDLL_baddiecontrol($gp)
/* 087C */ lh     $a3, 0x39E($s1)
/* 0880 */ addiu  $t5, $zero, 0x8
/* 0884 */ lw     $t8, 0x0($t8)
/* 0888 */ sw     $t5, 0x1C($sp)
/* 088C */ sw     $zero, 0x18($sp)
/* 0890 */ sw     $zero, 0x14($sp)
/* 0894 */ sw     $zero, 0x10($sp)
/* 0898 */ lw     $t6, 0x0($t8)
/* 089C */ addiu  $s2, $s1, 0x34C
/* 08A0 */ or     $a2, $s2, $zero
/* 08A4 */ lw     $t9, 0x54($t6)  # gDLL_baddiecontrol[20]
/* 08A8 */ or     $a0, $s4, $zero
/* 08AC */ or     $a1, $s0, $zero
/* 08B0 */ jalr   $t9
/* 08B4 */ nop
/* 08B8 */ lb     $t7, 0x348($s0)
/* 08BC */ lw     $gp, 0x40($sp)
/* 08C0 */ addiu  $t3, $zero, 0x1
/* 08C4 */ blez   $t7, .LA54
/* 08C8 */ addiu  $t1, $s1, 0x3A8
/* 08CC */ lw     $t2, GOT_gDLL_baddiecontrol($gp)
/* 08D0 */ lh     $a3, 0x39E($s1)
/* 08D4 */ lw     $s3, GOT_bss($gp)
/* 08D8 */ lw     $t0, GOT_data($gp)
/* 08DC */ lw     $t4, GOT_data($gp)
/* 08E0 */ lw     $t2, 0x0($t2)
/* 08E4 */ addiu  $s3, $s3, %lo(bss_40)
/* 08E8 */ addiu  $t0, $t0, %lo(data_40)
/* 08EC */ addiu  $t4, $t4, %lo(data_9C)
/* 08F0 */ sw     $t4, 0x14($sp)
/* 08F4 */ sw     $t0, 0x10($sp)
/* 08F8 */ sw     $s3, 0x20($sp)
/* 08FC */ sw     $t1, 0x1C($sp)
/* 0900 */ sw     $t3, 0x18($sp)
/* 0904 */ lw     $t5, 0x0($t2)
/* 0908 */ or     $a0, $s4, $zero
/* 090C */ or     $a1, $s0, $zero
/* 0910 */ lw     $t9, 0x50($t5)  # gDLL_baddiecontrol[19]
/* 0914 */ or     $a2, $s2, $zero
/* 0918 */ jalr   $t9
/* 091C */ nop
/* 0920 */ beqz   $v0, .LA54
/* 0924 */ lw     $gp, 0x40($sp)
/* 0928 */ lw     $t8, 0x50($sp)
/* 092C */ lw     $a0, 0xC8($t8)
/* 0930 */ lw     $t6, 0x68($a0)
/* 0934 */ lw     $t7, 0x0($t6)
/* 0938 */ lw     $t9, 0x50($t7)
/* 093C */ jalr   $t9
/* 0940 */ nop
/* 0944 */ slti   $at, $v0, 0x4
/* 0948 */ lw     $gp, 0x40($sp)
/* 094C */ bnez   $at, .L958
/* 0950 */ or     $v1, $v0, $zero
/* 0954 */ addiu  $v1, $zero, 0x3
.L958:
/* 0958 */ sll    $s2, $v1, 1
/* 095C */ addiu  $t0, $sp, 0x5C
/* 0960 */ addu   $t4, $s2, $t0
/* 0964 */ lh     $t3, 0x0($t4)
/* 0968 */ lw     $at, GOT_bss($gp)
/* 096C */ lw     $s1, GOT_gDLL_partfx($gp)
/* 0970 */ mtc1   $t3, $f18
/* 0974 */ addiu  $t1, $zero, -0x1
/* 0978 */ sw     $t1, 0x10($sp)
/* 097C */ cvt.s.w $f16, $f18
/* 0980 */ sw     $zero, 0x14($sp)
/* 0984 */ lui    $a3, 0x20
/* 0988 */ ori    $a3, $a3, 0x1
/* 098C */ or     $a0, $s4, $zero
/* 0990 */ addiu  $a1, $zero, 0x323
/* 0994 */ swc1   $f16, %lo(bss_48)($at)
/* 0998 */ lw     $t2, 0x0($s1)
/* 099C */ or     $a2, $s3, $zero
/* 09A0 */ lw     $t5, 0x0($t2)
/* 09A4 */ lw     $t9, 0x8($t5)  # gDLL_partfx[1]
/* 09A8 */ jalr   $t9
/* 09AC */ nop
/* 09B0 */ lw     $gp, 0x40($sp)
/* 09B4 */ lwc1   $f8, 0xC($s4)
/* 09B8 */ addiu  $t8, $sp, 0x54
/* 09BC */ lw     $at, GOT_bss($gp)
/* 09C0 */ addu   $t6, $s2, $t8
/* 09C4 */ addiu  $s2, $zero, 0x4
/* 09C8 */ lwc1   $f4, %lo(bss_4C)($at)
/* 09CC */ or     $s0, $zero, $zero
/* 09D0 */ sub.s  $f10, $f4, $f8
/* 09D4 */ swc1   $f10, %lo(bss_4C)($at)
/* 09D8 */ lw     $at, GOT_bss($gp)
/* 09DC */ lwc1   $f18, 0x10($s4)
/* 09E0 */ lwc1   $f6, %lo(bss_50)($at)
/* 09E4 */ sub.s  $f16, $f6, $f18
/* 09E8 */ swc1   $f16, %lo(bss_50)($at)
/* 09EC */ lw     $at, GOT_bss($gp)
/* 09F0 */ lwc1   $f8, 0x14($s4)
/* 09F4 */ lwc1   $f4, %lo(bss_54)($at)
/* 09F8 */ sub.s  $f10, $f4, $f8
/* 09FC */ swc1   $f10, %lo(bss_54)($at)
/* 0A00 */ lh     $t7, 0x0($t6)
/* 0A04 */ lw     $at, GOT_bss($gp)
/* 0A08 */ mtc1   $t7, $f6
/* 0A0C */ nop
/* 0A10 */ cvt.s.w $f18, $f6
/* 0A14 */ swc1   $f18, %lo(bss_48)($at)
.LA18:
/* 0A18 */ lw     $t4, 0x0($s1)
/* 0A1C */ addiu  $t0, $zero, -0x1
/* 0A20 */ sw     $t0, 0x10($sp)
/* 0A24 */ sw     $zero, 0x14($sp)
/* 0A28 */ lw     $t3, 0x0($t4)
/* 0A2C */ or     $a0, $s4, $zero
/* 0A30 */ addiu  $a1, $zero, 0x324
/* 0A34 */ lw     $t9, 0x8($t3)  # gDLL_partfx[1]
/* 0A38 */ or     $a2, $s3, $zero
/* 0A3C */ addiu  $a3, $zero, 0x2
/* 0A40 */ jalr   $t9
/* 0A44 */ nop
/* 0A48 */ addiu  $s0, $s0, 0x1
/* 0A4C */ bne    $s0, $s2, .LA18
/* 0A50 */ lw     $gp, 0x40($sp)
.LA54:
/* 0A54 */ lw     $ra, 0x44($sp)
/* 0A58 */ lw     $s0, 0x2C($sp)
/* 0A5C */ lw     $s1, 0x30($sp)
/* 0A60 */ lw     $s2, 0x34($sp)
/* 0A64 */ lw     $s3, 0x38($sp)
/* 0A68 */ lw     $s4, 0x3C($sp)
/* 0A6C */ jr     $ra
/* 0A70 */ addiu  $sp, $sp, 0x78

# when out of the ground: effects, turns to the target, runs objfsaUpdate
glabel DBstealerworm_updateActive
/* 0A74 */ lui    $gp, 0x0
/* 0A78 */ ori    $gp, $gp, 0x0
/* 0A7C */ nop
/* 0A80 */ addiu  $sp, $sp, -0x30
/* 0A84 */ sw     $s0, 0x1C($sp)
/* 0A88 */ or     $s0, $a0, $zero
/* 0A8C */ sw     $ra, 0x24($sp)
/* 0A90 */ sw     $gp, 0x20($sp)
/* 0A94 */ sw     $a2, 0x38($sp)
/* 0A98 */ lw     $t9, GOT_text($gp)
/* 0A9C */ lw     $t6, 0x3F4($a1)
/* 0AA0 */ sw     $a1, 0x34($sp)
/* 0AA4 */ addiu  $t9, $t9, %lo(DBstealerworm_updateEffects)
/* 0AA8 */ or     $a0, $s0, $zero
/* 0AAC */ jalr   $t9
/* 0AB0 */ sw     $t6, 0x2C($sp)
/* 0AB4 */ lw     $gp, 0x20($sp)
/* 0AB8 */ lui    $a2, 0x3E2E
/* 0ABC */ ori    $a2, $a2, 0x147B
/* 0AC0 */ lw     $t7, GOT_gDLL_baddiecontrol($gp)
/* 0AC4 */ or     $a0, $s0, $zero
/* 0AC8 */ lw     $a1, 0x38($sp)
/* 0ACC */ lw     $t7, 0x0($t7)
/* 0AD0 */ addiu  $a3, $zero, 0x1
/* 0AD4 */ lw     $t8, 0x0($t7)
/* 0AD8 */ lw     $t9, 0x2C($t8)  # gDLL_baddiecontrol[10]
/* 0ADC */ jalr   $t9
/* 0AE0 */ nop
/* 0AE4 */ lw     $t0, 0x2C($sp)
/* 0AE8 */ lw     $gp, 0x20($sp)
/* 0AEC */ lbu    $t1, 0x11($t0)
/* 0AF0 */ andi   $t2, $t1, 0x4
/* 0AF4 */ bnel   $t2, $zero, .LB30
/* 0AF8 */ lw     $t5, 0xC0($s0)
/* 0AFC */ lw     $t3, GOT_gDLL_objfsa($gp)
/* 0B00 */ lw     $a2, GOT_D_8008C958($gp)
/* 0B04 */ or     $a0, $s0, $zero
/* 0B08 */ lw     $t3, 0x0($t3)
/* 0B0C */ lw     $a1, 0x38($sp)
/* 0B10 */ addiu  $a3, $zero, 0x4
/* 0B14 */ lw     $t4, 0x0($t3)
/* 0B18 */ lw     $a2, 0x0($a2)
/* 0B1C */ lw     $t9, 0x30($t4)  # gDLL_objfsa[11]
/* 0B20 */ jalr   $t9
/* 0B24 */ nop
/* 0B28 */ lw     $gp, 0x20($sp)
/* 0B2C */ lw     $t5, 0xC0($s0)
.LB30:
/* 0B30 */ lw     $t6, 0x34($sp)
/* 0B34 */ lw     $t0, GOT_gDLL_objfsa($gp)
/* 0B38 */ lw     $t7, GOT_bss($gp)
/* 0B3C */ lw     $t8, GOT_bss($gp)
/* 0B40 */ sw     $t5, 0x3AC($t6)
/* 0B44 */ sw     $zero, 0xC0($s0)
/* 0B48 */ lw     $t0, 0x0($t0)
/* 0B4C */ lw     $at, GOT_D_8008C958($gp)
/* 0B50 */ addiu  $t7, $t7, %lo(bss_0)
/* 0B54 */ addiu  $t8, $t8, %lo(bss_28)
/* 0B58 */ sw     $t8, 0x14($sp)
/* 0B5C */ sw     $t7, 0x10($sp)
/* 0B60 */ lw     $t1, 0x0($t0)
/* 0B64 */ lwc1   $f0, 0x0($at)
/* 0B68 */ lw     $a1, 0x38($sp)
/* 0B6C */ lw     $t9, 0x8($t1)  # gDLL_objfsa[1]
/* 0B70 */ mfc1   $a2, $f0
/* 0B74 */ mfc1   $a3, $f0
/* 0B78 */ jalr   $t9
/* 0B7C */ or     $a0, $s0, $zero
/* 0B80 */ lw     $t2, 0x34($sp)
/* 0B84 */ lw     $gp, 0x20($sp)
/* 0B88 */ lw     $t3, 0x3AC($t2)
/* 0B8C */ sw     $t3, 0xC0($s0)
/* 0B90 */ lw     $ra, 0x24($sp)
/* 0B94 */ lw     $s0, 0x1C($sp)
/* 0B98 */ jr     $ra
/* 0B9C */ addiu  $sp, $sp, 0x30

# in the ground: player or egg (group 0x26, < 100) wakes it; respawn timer; sounds if player < 400
glabel DBstealerworm_updateBuried
/* 0BA0 */ lui    $gp, 0x0
/* 0BA4 */ ori    $gp, $gp, 0x0
/* 0BA8 */ nop
/* 0BAC */ addiu  $sp, $sp, -0x70
/* 0BB0 */ sw     $s1, 0x30($sp)
/* 0BB4 */ sw     $s0, 0x2C($sp)
/* 0BB8 */ or     $s0, $a1, $zero
/* 0BBC */ or     $s1, $a0, $zero
/* 0BC0 */ sw     $ra, 0x3C($sp)
/* 0BC4 */ sw     $gp, 0x38($sp)
/* 0BC8 */ sw     $s2, 0x34($sp)
/* 0BCC */ sw     $a2, 0x78($sp)
/* 0BD0 */ lui    $at, 0x42C8
/* 0BD4 */ mtc1   $at, $f4
/* 0BD8 */ lw     $s2, 0x3F4($s0)
/* 0BDC */ lui    $at, 0x4F80
/* 0BE0 */ swc1   $f4, 0x54($sp)
/* 0BE4 */ lhu    $t6, 0x3E2($s0)
/* 0BE8 */ lw     $v1, 0x4C($s1)
/* 0BEC */ or     $a0, $s1, $zero
/* 0BF0 */ mtc1   $t6, $f6
/* 0BF4 */ lw     $a1, 0x78($sp)
/* 0BF8 */ bgez   $t6, .LC0C
/* 0BFC */ cvt.s.w $f6, $f6
/* 0C00 */ mtc1   $at, $f8
/* 0C04 */ nop
/* 0C08 */ add.s  $f6, $f6, $f8
.LC0C:
/* 0C0C */ lw     $t7, GOT_gDLL_baddiecontrol($gp)
/* 0C10 */ sw     $v1, 0x4C($sp)
/* 0C14 */ mfc1   $a2, $f6
/* 0C18 */ lw     $t7, 0x0($t7)
/* 0C1C */ ori    $a3, $zero, 0x8000
/* 0C20 */ lw     $t8, 0x0($t7)
/* 0C24 */ lw     $t9, 0x48($t8)  # gDLL_baddiecontrol[17]
/* 0C28 */ jalr   $t9
/* 0C2C */ nop
/* 0C30 */ lw     $gp, 0x38($sp)
/* 0C34 */ lw     $v1, 0x4C($sp)
/* 0C38 */ bnez   $v0, .LC64
/* 0C3C */ or     $t0, $v0, $zero
/* 0C40 */ lw     $t9, GOT_objGetNearestType($gp)
/* 0C44 */ addiu  $a0, $zero, 0x26
/* 0C48 */ or     $a1, $s1, $zero
/* 0C4C */ addiu  $a2, $sp, 0x54
/* 0C50 */ jalr   $t9
/* 0C54 */ sw     $v1, 0x4C($sp)
/* 0C58 */ lw     $gp, 0x38($sp)
/* 0C5C */ lw     $v1, 0x4C($sp)
/* 0C60 */ or     $t0, $v0, $zero
.LC64:
/* 0C64 */ beql   $v0, $zero, .LCE8
/* 0C68 */ lwc1   $f0, 0x0($s2)
/* 0C6C */ lbu    $t1, 0x3B0($s0)
/* 0C70 */ addiu  $t3, $zero, 0x8
/* 0C74 */ addiu  $t4, $zero, -0x1
/* 0C78 */ andi   $t2, $t1, 0x4
/* 0C7C */ bnel   $t2, $zero, .LCE8
/* 0C80 */ lwc1   $f0, 0x0($s2)
/* 0C84 */ lh     $a3, 0x39E($s0)
/* 0C88 */ lw     $t5, GOT_gDLL_baddiecontrol($gp)
/* 0C8C */ sw     $t0, 0x68($sp)
/* 0C90 */ sw     $t4, 0x20($sp)
/* 0C94 */ lw     $t5, 0x0($t5)
/* 0C98 */ sw     $t3, 0x1C($sp)
/* 0C9C */ sw     $zero, 0x18($sp)
/* 0CA0 */ sw     $zero, 0x14($sp)
/* 0CA4 */ sw     $zero, 0x10($sp)
/* 0CA8 */ lw     $t6, 0x0($t5)
/* 0CAC */ or     $a0, $s1, $zero
/* 0CB0 */ lw     $a1, 0x78($sp)
/* 0CB4 */ lw     $t9, 0x28($t6)  # gDLL_baddiecontrol[9]
/* 0CB8 */ addiu  $a2, $s0, 0x34C
/* 0CBC */ jalr   $t9
/* 0CC0 */ nop
/* 0CC4 */ lw     $v0, 0x78($sp)
/* 0CC8 */ lw     $t0, 0x68($sp)
/* 0CCC */ lw     $gp, 0x38($sp)
/* 0CD0 */ addiu  $t7, $zero, 0x1
/* 0CD4 */ sb     $zero, 0x33D($v0)
/* 0CD8 */ sw     $t0, 0x2C8($v0)
/* 0CDC */ b      .LF08
/* 0CE0 */ sh     $t7, 0x3B6($s0)
/* 0CE4 */ lwc1   $f0, 0x0($s2)
.LCE8:
/* 0CE8 */ mtc1   $zero, $f10
/* 0CEC */ sb     $zero, 0x11($s2)
/* 0CF0 */ lw     $a1, 0x78($sp)
/* 0CF4 */ c.lt.s $f10, $f0
/* 0CF8 */ nop
/* 0CFC */ bc1f   .LDD8
/* 0D00 */ nop
/* 0D04 */ lh     $t8, 0x268($a1)
/* 0D08 */ addiu  $at, $zero, 0x3
/* 0D0C */ bnel   $t8, $at, .LD28
/* 0D10 */ lwc1   $f16, 0x4($s2)
/* 0D14 */ lbu    $t1, 0x3B0($s0)
/* 0D18 */ andi   $t2, $t1, 0x1
/* 0D1C */ beql   $t2, $zero, .LF0C
/* 0D20 */ lw     $ra, 0x3C($sp)
/* 0D24 */ lwc1   $f16, 0x4($s2)
.LD28:
/* 0D28 */ addiu  $t3, $zero, 0x8
/* 0D2C */ addiu  $t4, $zero, -0x1
/* 0D30 */ c.le.s $f16, $f0
/* 0D34 */ nop
/* 0D38 */ bc1f   .LDC4
/* 0D3C */ nop
/* 0D40 */ lh     $a3, 0x39E($s0)
/* 0D44 */ lw     $t5, GOT_gDLL_baddiecontrol($gp)
/* 0D48 */ sw     $v1, 0x4C($sp)
/* 0D4C */ sw     $t4, 0x20($sp)
/* 0D50 */ lw     $t5, 0x0($t5)
/* 0D54 */ sw     $t3, 0x1C($sp)
/* 0D58 */ sw     $zero, 0x18($sp)
/* 0D5C */ sw     $zero, 0x14($sp)
/* 0D60 */ sw     $zero, 0x10($sp)
/* 0D64 */ lw     $t6, 0x0($t5)
/* 0D68 */ or     $a0, $s1, $zero
/* 0D6C */ addiu  $a2, $s0, 0x34C
/* 0D70 */ lw     $t9, 0x28($t6)  # gDLL_baddiecontrol[9]
/* 0D74 */ jalr   $t9
/* 0D78 */ nop
/* 0D7C */ mtc1   $zero, $f18
/* 0D80 */ lw     $v1, 0x4C($sp)
/* 0D84 */ lw     $gp, 0x38($sp)
/* 0D88 */ swc1   $f18, 0x0($s2)
/* 0D8C */ lbu    $t7, 0x32($v1)
/* 0D90 */ lw     $t1, 0x78($sp)
/* 0D94 */ sll    $t8, $t7, 2
/* 0D98 */ sb     $t8, 0x348($t1)
/* 0D9C */ lwc1   $f4, 0x8($v1)
/* 0DA0 */ swc1   $f4, 0xC($s1)
/* 0DA4 */ lwc1   $f6, 0xC($v1)
/* 0DA8 */ swc1   $f6, 0x10($s1)
/* 0DAC */ lwc1   $f8, 0x10($v1)
/* 0DB0 */ swc1   $f8, 0x14($s1)
/* 0DB4 */ lb     $t2, 0x2A($v1)
/* 0DB8 */ sll    $t3, $t2, 8
/* 0DBC */ b      .LF08
/* 0DC0 */ sh     $t3, 0x0($s1)
.LDC4:
/* 0DC4 */ lw     $at, GOT_D_8008C958($gp)
/* 0DC8 */ lwc1   $f10, 0x0($at)
/* 0DCC */ add.s  $f16, $f0, $f10
/* 0DD0 */ b      .LF08
/* 0DD4 */ swc1   $f16, 0x0($s2)
.LDD8:
/* 0DD8 */ lw     $t9, GOT_objGetPlayer($gp)
/* 0DDC */ jalr   $t9
/* 0DE0 */ nop
/* 0DE4 */ beqz   $v0, .LE50
/* 0DE8 */ lw     $gp, 0x38($sp)
/* 0DEC */ lwc1   $f18, 0x18($v0)
/* 0DF0 */ lwc1   $f4, 0x18($s1)
/* 0DF4 */ lw     $t9, GOT_sqrtf($gp)
/* 0DF8 */ sub.s  $f6, $f18, $f4
/* 0DFC */ swc1   $f6, 0x5C($sp)
/* 0E00 */ lwc1   $f10, 0x1C($s1)
/* 0E04 */ lwc1   $f8, 0x1C($v0)
/* 0E08 */ sub.s  $f16, $f8, $f10
/* 0E0C */ lwc1   $f8, 0x5C($sp)
/* 0E10 */ swc1   $f16, 0x60($sp)
/* 0E14 */ lwc1   $f4, 0x20($s1)
/* 0E18 */ lwc1   $f18, 0x20($v0)
/* 0E1C */ mul.s  $f10, $f8, $f8
/* 0E20 */ lwc1   $f16, 0x60($sp)
/* 0E24 */ sub.s  $f6, $f18, $f4
/* 0E28 */ mul.s  $f18, $f16, $f16
/* 0E2C */ swc1   $f6, 0x64($sp)
/* 0E30 */ lwc1   $f6, 0x64($sp)
/* 0E34 */ mul.s  $f8, $f6, $f6
/* 0E38 */ add.s  $f4, $f10, $f18
/* 0E3C */ jalr   $t9
/* 0E40 */ add.s  $f12, $f8, $f4
/* 0E44 */ lw     $gp, 0x38($sp)
/* 0E48 */ b      .LE58
/* 0E4C */ mov.s  $f2, $f0
.LE50:
/* 0E50 */ lw     $at, GOT_ro($gp)
/* 0E54 */ lwc1   $f2, %lo(ro_2CC)($at)
.LE58:
/* 0E58 */ lwc1   $f0, 0x8($s2)
/* 0E5C */ lwc1   $f16, 0xC($s2)
/* 0E60 */ lui    $at, 0x43C8
/* 0E64 */ c.lt.s $f16, $f0
/* 0E68 */ nop
/* 0E6C */ bc1f   .LEF8
/* 0E70 */ nop
/* 0E74 */ mtc1   $at, $f10
/* 0E78 */ nop
/* 0E7C */ c.lt.s $f2, $f10
/* 0E80 */ nop
/* 0E84 */ bc1f   .LEF8
/* 0E88 */ nop
/* 0E8C */ lw     $t4, GOT_gDLL_amsfx($gp)
/* 0E90 */ sw     $zero, 0x10($sp)
/* 0E94 */ sw     $zero, 0x14($sp)
/* 0E98 */ lw     $t4, 0x0($t4)
/* 0E9C */ sw     $zero, 0x18($sp)
/* 0EA0 */ lw     $a1, GOT_data($gp)
/* 0EA4 */ lw     $t5, 0x0($t4)
/* 0EA8 */ or     $a0, $s1, $zero
/* 0EAC */ addiu  $a2, $zero, 0x1E
/* 0EB0 */ lw     $t9, 0xC($t5)  # gDLL_amsfx[2]
/* 0EB4 */ or     $a3, $zero, $zero
/* 0EB8 */ lhu    $a1, %lo(data_20+2)($a1)
/* 0EBC */ jalr   $t9
/* 0EC0 */ nop
/* 0EC4 */ lw     $gp, 0x38($sp)
/* 0EC8 */ addiu  $a0, $zero, 0x32
/* 0ECC */ addiu  $a1, $zero, 0xFA
/* 0ED0 */ lw     $t9, GOT_mathRnd($gp)
/* 0ED4 */ jalr   $t9
/* 0ED8 */ nop
/* 0EDC */ mtc1   $v0, $f6
/* 0EE0 */ lwc1   $f18, 0xC($s2)
/* 0EE4 */ lw     $gp, 0x38($sp)
/* 0EE8 */ cvt.s.w $f8, $f6
/* 0EEC */ lwc1   $f0, 0x8($s2)
/* 0EF0 */ add.s  $f4, $f18, $f8
/* 0EF4 */ swc1   $f4, 0xC($s2)
.LEF8:
/* 0EF8 */ lw     $at, GOT_D_8008C958($gp)
/* 0EFC */ lwc1   $f16, 0x0($at)
/* 0F00 */ add.s  $f10, $f0, $f16
/* 0F04 */ swc1   $f10, 0x8($s2)
.LF08:
/* 0F08 */ lw     $ra, 0x3C($sp)
.LF0C:
/* 0F0C */ lw     $s0, 0x2C($sp)
/* 0F10 */ lw     $s1, 0x30($sp)
/* 0F14 */ lw     $s2, 0x34($sp)
/* 0F18 */ jr     $ra
/* 0F1C */ addiu  $sp, $sp, 0x70

# bits of 0x10: 1 shoots, 2 particle 0x345, 4 ten particles 0x343
glabel DBstealerworm_updateEffects
/* 0F20 */ lui    $gp, 0x0
/* 0F24 */ ori    $gp, $gp, 0x0
/* 0F28 */ nop
/* 0F2C */ addiu  $sp, $sp, -0x38
/* 0F30 */ sw     $s2, 0x24($sp)
/* 0F34 */ or     $s2, $a0, $zero
/* 0F38 */ sw     $ra, 0x34($sp)
/* 0F3C */ sw     $gp, 0x30($sp)
/* 0F40 */ sw     $s4, 0x2C($sp)
/* 0F44 */ sw     $s3, 0x28($sp)
/* 0F48 */ sw     $s1, 0x20($sp)
/* 0F4C */ sw     $s0, 0x1C($sp)
/* 0F50 */ lw     $s4, 0x3F4($a1)
/* 0F54 */ lbu    $v0, 0x10($s4)
/* 0F58 */ andi   $t6, $v0, 0x1
/* 0F5C */ beql   $t6, $zero, .LF90
/* 0F60 */ andi   $t8, $v0, 0x2
/* 0F64 */ lw     $t7, 0x2C8($a1)
/* 0F68 */ beql   $t7, $zero, .LF90
/* 0F6C */ andi   $t8, $v0, 0x2
/* 0F70 */ lw     $t9, GOT_text($gp)
/* 0F74 */ or     $a0, $s2, $zero
/* 0F78 */ addiu  $t9, $t9, %lo(DBstealerworm_createSpit)
/* 0F7C */ jalr   $t9
/* 0F80 */ nop
/* 0F84 */ lw     $gp, 0x30($sp)
/* 0F88 */ lbu    $v0, 0x10($s4)
/* 0F8C */ andi   $t8, $v0, 0x2
.LF90:
/* 0F90 */ beql   $t8, $zero, .LFD8
/* 0F94 */ andi   $t2, $v0, 0x4
/* 0F98 */ lw     $s3, GOT_gDLL_partfx($gp)
/* 0F9C */ addiu  $t9, $zero, -0x1
/* 0FA0 */ sw     $t9, 0x10($sp)
/* 0FA4 */ lw     $t0, 0x0($s3)
/* 0FA8 */ sw     $zero, 0x14($sp)
/* 0FAC */ or     $a0, $s2, $zero
/* 0FB0 */ lw     $t1, 0x0($t0)
/* 0FB4 */ addiu  $a1, $zero, 0x345
/* 0FB8 */ or     $a2, $zero, $zero
/* 0FBC */ lw     $t9, 0x8($t1)  # gDLL_partfx[1]
/* 0FC0 */ addiu  $a3, $zero, 0x1
/* 0FC4 */ jalr   $t9
/* 0FC8 */ nop
/* 0FCC */ lw     $gp, 0x30($sp)
/* 0FD0 */ lbu    $v0, 0x10($s4)
/* 0FD4 */ andi   $t2, $v0, 0x4
.LFD8:
/* 0FD8 */ beqz   $t2, .L1024
/* 0FDC */ lw     $s3, GOT_gDLL_partfx($gp)
/* 0FE0 */ or     $s0, $zero, $zero
/* 0FE4 */ addiu  $s1, $zero, 0xA
.LFE8:
/* 0FE8 */ lw     $t4, 0x0($s3)
/* 0FEC */ addiu  $t3, $zero, -0x1
/* 0FF0 */ sw     $t3, 0x10($sp)
/* 0FF4 */ sw     $zero, 0x14($sp)
/* 0FF8 */ lw     $t5, 0x0($t4)
/* 0FFC */ or     $a0, $s2, $zero
/* 1000 */ addiu  $a1, $zero, 0x343
/* 1004 */ lw     $t9, 0x8($t5)  # gDLL_partfx[1]
/* 1008 */ or     $a2, $zero, $zero
/* 100C */ addiu  $a3, $zero, 0x1
/* 1010 */ jalr   $t9
/* 1014 */ nop
/* 1018 */ addiu  $s0, $s0, 0x1
/* 101C */ bne    $s0, $s1, .LFE8
/* 1020 */ lw     $gp, 0x30($sp)
.L1024:
/* 1024 */ sb     $zero, 0x10($s4)
/* 1028 */ lw     $ra, 0x34($sp)
/* 102C */ lw     $s0, 0x1C($sp)
/* 1030 */ lw     $s1, 0x20($sp)
/* 1034 */ lw     $s2, 0x24($sp)
/* 1038 */ lw     $s3, 0x28($sp)
/* 103C */ lw     $s4, 0x2C($sp)
/* 1040 */ jr     $ra
/* 1044 */ addiu  $sp, $sp, 0x38

# same code as SnowWormSmall_createSpit: creates object 0x30A flying in an arc to the target, time by distance; allows for PAL (50 frames)
glabel DBstealerworm_createSpit
/* 1048 */ lui    $gp, 0x0
/* 104C */ ori    $gp, $gp, 0x0
/* 1050 */ nop
/* 1054 */ addiu  $sp, $sp, -0x30
/* 1058 */ sw     $s1, 0x24($sp)
/* 105C */ sw     $s0, 0x20($sp)
/* 1060 */ or     $s0, $a0, $zero
/* 1064 */ or     $s1, $a1, $zero
/* 1068 */ sw     $ra, 0x2C($sp)
/* 106C */ sw     $gp, 0x28($sp)
/* 1070 */ lw     $t9, GOT_objNewPlacement($gp)
/* 1074 */ addiu  $a0, $zero, 0x24
/* 1078 */ addiu  $a1, $zero, 0x30A
/* 107C */ jalr   $t9
/* 1080 */ nop
/* 1084 */ lwc1   $f4, 0xC($s0)
/* 1088 */ lw     $gp, 0x28($sp)
/* 108C */ lui    $at, 0x4170
/* 1090 */ swc1   $f4, 0x8($v0)
/* 1094 */ lwc1   $f6, 0x10($s0)
/* 1098 */ mtc1   $at, $f8
/* 109C */ addiu  $v1, $zero, 0x1
/* 10A0 */ addiu  $t0, $zero, 0xFF
/* 10A4 */ add.s  $f10, $f6, $f8
/* 10A8 */ or     $a0, $v0, $zero
/* 10AC */ addiu  $a1, $zero, 0x5
/* 10B0 */ addiu  $a2, $zero, -0x1
/* 10B4 */ swc1   $f10, 0xC($v0)
/* 10B8 */ lwc1   $f16, 0x14($s0)
/* 10BC */ sb     $v1, 0x4($v0)
/* 10C0 */ sb     $v1, 0x5($v0)
/* 10C4 */ sb     $t0, 0x6($v0)
/* 10C8 */ sb     $t0, 0x7($v0)
/* 10CC */ swc1   $f16, 0x10($v0)
/* 10D0 */ lw     $t9, GOT_objSetupObject($gp)
/* 10D4 */ sw     $zero, 0x10($sp)
/* 10D8 */ addiu  $a3, $zero, -0x1
/* 10DC */ jalr   $t9
/* 10E0 */ nop
/* 10E4 */ beqz   $v0, .L11AC
/* 10E8 */ lw     $gp, 0x28($sp)
/* 10EC */ lhu    $t6, 0x3E2($s1)
/* 10F0 */ lwc1   $f18, 0x2B8($s1)
/* 10F4 */ lui    $at, 0x4F80
/* 10F8 */ mtc1   $t6, $f4
/* 10FC */ bgez   $t6, .L1110
/* 1100 */ cvt.s.w $f6, $f4
/* 1104 */ mtc1   $at, $f8
/* 1108 */ nop
/* 110C */ add.s  $f6, $f6, $f8
.L1110:
/* 1110 */ lw     $t7, GOT_osTvType($gp)
/* 1114 */ addiu  $at, $zero, 0x1
/* 1118 */ div.s  $f2, $f18, $f6
/* 111C */ lw     $t7, 0x0($t7)
/* 1120 */ bne    $t7, $at, .L113C
/* 1124 */ lui    $at, 0x4270
/* 1128 */ mtc1   $at, $f10
/* 112C */ nop
/* 1130 */ mul.s  $f0, $f2, $f10
/* 1134 */ b      .L1154
/* 1138 */ lw     $t8, 0x2C8($s1)
.L113C:
/* 113C */ lui    $at, 0x4248
/* 1140 */ mtc1   $at, $f16
/* 1144 */ nop
/* 1148 */ mul.s  $f0, $f2, $f16
/* 114C */ nop
/* 1150 */ lw     $t8, 0x2C8($s1)
.L1154:
/* 1154 */ lwc1   $f8, 0xC($s0)
/* 1158 */ lui    $at, 0x42B4
/* 115C */ lwc1   $f4, 0xC($t8)
/* 1160 */ mtc1   $at, $f16
/* 1164 */ sub.s  $f18, $f4, $f8
/* 1168 */ mul.s  $f4, $f16, $f2
/* 116C */ div.s  $f6, $f18, $f0
/* 1170 */ swc1   $f6, 0x24($v0)
/* 1174 */ lw     $t9, 0x2C8($s1)
/* 1178 */ lwc1   $f18, 0x10($s0)
/* 117C */ lwc1   $f10, 0x10($t9)
/* 1180 */ add.s  $f8, $f10, $f4
/* 1184 */ sub.s  $f6, $f8, $f18
/* 1188 */ div.s  $f16, $f6, $f0
/* 118C */ swc1   $f16, 0x28($v0)
/* 1190 */ lw     $t1, 0x2C8($s1)
/* 1194 */ lwc1   $f4, 0x14($s0)
/* 1198 */ lwc1   $f10, 0x14($t1)
/* 119C */ sw     $s0, 0xC4($v0)
/* 11A0 */ sub.s  $f8, $f10, $f4
/* 11A4 */ div.s  $f18, $f8, $f0
/* 11A8 */ swc1   $f18, 0x2C($v0)
.L11AC:
/* 11AC */ lw     $ra, 0x2C($sp)
/* 11B0 */ lw     $s0, 0x20($sp)
/* 11B4 */ lw     $s1, 0x24($sp)
/* 11B8 */ jr     $ra
/* 11BC */ addiu  $sp, $sp, 0x30

# sets the same two angles for the eight joints of the body
glabel DBstealerworm_bendBody
/* 11C0 */ lui    $gp, 0x0
/* 11C4 */ ori    $gp, $gp, 0x0
/* 11C8 */ nop
/* 11CC */ addiu  $sp, $sp, -0x38
/* 11D0 */ sw     $s5, 0x2C($sp)
/* 11D4 */ sw     $s4, 0x28($sp)
/* 11D8 */ sll    $s4, $a2, 16
/* 11DC */ sll    $s5, $a1, 16
/* 11E0 */ sra    $t6, $s5, 16
/* 11E4 */ sra    $t7, $s4, 16
/* 11E8 */ sw     $s3, 0x24($sp)
/* 11EC */ or     $s3, $a0, $zero
/* 11F0 */ or     $s4, $t7, $zero
/* 11F4 */ or     $s5, $t6, $zero
/* 11F8 */ sw     $ra, 0x34($sp)
/* 11FC */ sw     $gp, 0x30($sp)
/* 1200 */ sw     $s2, 0x20($sp)
/* 1204 */ sw     $s1, 0x1C($sp)
/* 1208 */ sw     $s0, 0x18($sp)
/* 120C */ sw     $a1, 0x3C($sp)
/* 1210 */ sw     $a2, 0x40($sp)
/* 1214 */ lw     $t9, GOT_objGetSpineJoints($gp)
/* 1218 */ jalr   $t9
/* 121C */ nop
/* 1220 */ lw     $gp, 0x30($sp)
/* 1224 */ addiu  $s0, $zero, 0x4
/* 1228 */ addiu  $s1, $v0, 0x4
/* 122C */ addiu  $s2, $zero, 0x24
.L1230:
/* 1230 */ lw     $t9, GOT_objFindJoint($gp)
/* 1234 */ or     $a0, $s3, $zero
/* 1238 */ lw     $a1, 0x0($s1)
/* 123C */ jalr   $t9
/* 1240 */ nop
/* 1244 */ beqz   $v0, .L1254
/* 1248 */ lw     $gp, 0x30($sp)
/* 124C */ sh     $s4, 0x4($v0)
/* 1250 */ sh     $s5, 0x0($v0)
.L1254:
/* 1254 */ addiu  $s0, $s0, 0x4
/* 1258 */ bne    $s0, $s2, .L1230
/* 125C */ addiu  $s1, $s1, 0x4
/* 1260 */ lw     $ra, 0x34($sp)
/* 1264 */ lw     $s0, 0x18($sp)
/* 1268 */ lw     $s1, 0x1C($sp)
/* 126C */ lw     $s2, 0x20($sp)
/* 1270 */ lw     $s3, 0x24($sp)
/* 1274 */ lw     $s4, 0x28($sp)
/* 1278 */ lw     $s5, 0x2C($sp)
/* 127C */ jr     $ra
/* 1280 */ addiu  $sp, $sp, 0x38

# 1 when near enough, else sets the forward speed, less when it has to turn
glabel DBstealerworm_moveToTarget
/* 1284 */ lui    $gp, 0x0
/* 1288 */ ori    $gp, $gp, 0x0
/* 128C */ nop
/* 1290 */ addiu  $sp, $sp, -0x40
/* 1294 */ sw     $ra, 0x1C($sp)
/* 1298 */ sw     $gp, 0x18($sp)
/* 129C */ sw     $a1, 0x44($sp)
/* 12A0 */ sw     $a2, 0x48($sp)
/* 12A4 */ sw     $a3, 0x4C($sp)
/* 12A8 */ lw     $t9, GOT_objGetAngleTo($gp)
/* 12AC */ lw     $v1, 0xB8($a0)
/* 12B0 */ sw     $a0, 0x40($sp)
/* 12B4 */ lw     $a1, 0x44($sp)
/* 12B8 */ addiu  $a2, $sp, 0x30
/* 12BC */ jalr   $t9
/* 12C0 */ sw     $v1, 0x3C($sp)
/* 12C4 */ lw     $gp, 0x18($sp)
/* 12C8 */ mtc1   $zero, $f4
/* 12CC */ sll    $a1, $v0, 16
/* 12D0 */ lw     $at, GOT_D_8008C958($gp)
/* 12D4 */ sra    $t6, $a1, 16
/* 12D8 */ or     $a1, $t6, $zero
/* 12DC */ lwc1   $f0, 0x0($at)
/* 12E0 */ lw     $v1, 0x3C($sp)
/* 12E4 */ lw     $a0, 0x40($sp)
/* 12E8 */ c.eq.s $f4, $f0
/* 12EC */ lwc1   $f2, 0x30($sp)
/* 12F0 */ bc1fl  .L1304
/* 12F4 */ div.s  $f2, $f2, $f0
/* 12F8 */ b      .L13A0
/* 12FC */ or     $v0, $zero, $zero
/* 1300 */ div.s  $f2, $f2, $f0
.L1304:
/* 1304 */ lwc1   $f6, 0x48($sp)
/* 1308 */ lw     $t7, 0x44($sp)
/* 130C */ lui    $at, 0x4040
/* 1310 */ c.lt.s $f2, $f6
/* 1314 */ swc1   $f2, 0x30($sp)
/* 1318 */ bc1fl  .L1368
/* 131C */ mtc1   $a1, $f10
/* 1320 */ lwc1   $f0, 0x10($a0)
/* 1324 */ lwc1   $f2, 0x10($t7)
/* 1328 */ mtc1   $at, $f8
/* 132C */ c.le.s $f2, $f0
/* 1330 */ nop
/* 1334 */ bc1fl  .L1348
/* 1338 */ sub.s  $f12, $f0, $f2
/* 133C */ b      .L134C
/* 1340 */ sub.s  $f12, $f0, $f2
/* 1344 */ sub.s  $f12, $f0, $f2
.L1348:
/* 1348 */ neg.s  $f12, $f12
.L134C:
/* 134C */ c.lt.s $f12, $f8
/* 1350 */ nop
/* 1354 */ bc1fl  .L1368
/* 1358 */ mtc1   $a1, $f10
/* 135C */ b      .L13A0
/* 1360 */ addiu  $v0, $zero, 0x1
/* 1364 */ mtc1   $a1, $f10
.L1368:
/* 1368 */ lui    $at, 0x4780
/* 136C */ mtc1   $at, $f18
/* 1370 */ cvt.s.w $f16, $f10
/* 1374 */ lui    $at, 0x3F80
/* 1378 */ mtc1   $at, $f6
/* 137C */ lwc1   $f10, 0x4C($sp)
/* 1380 */ or     $v0, $zero, $zero
/* 1384 */ div.s  $f4, $f16, $f18
/* 1388 */ mtc1   $zero, $f18
/* 138C */ nop
/* 1390 */ swc1   $f18, 0x27C($v1)
/* 1394 */ sub.s  $f8, $f6, $f4
/* 1398 */ mul.s  $f16, $f8, $f10
/* 139C */ swc1   $f16, 0x278($v1)
.L13A0:
/* 13A0 */ lw     $ra, 0x1C($sp)
/* 13A4 */ addiu  $sp, $sp, 0x40
/* 13A8 */ jr     $ra
/* 13AC */ nop

# pushes the speed away from the nearest object of each group; prints " Avoid Scale %f"
glabel DBstealerworm_avoidObjects
/* 13B0 */ lui    $gp, 0x0
/* 13B4 */ ori    $gp, $gp, 0x0
/* 13B8 */ nop
/* 13BC */ addiu  $sp, $sp, -0xB8
/* 13C0 */ sw     $s7, 0x60($sp)
/* 13C4 */ sw     $s6, 0x5C($sp)
/* 13C8 */ sw     $s1, 0x48($sp)
/* 13CC */ mtc1   $zero, $f0
/* 13D0 */ or     $s1, $a0, $zero
/* 13D4 */ or     $s6, $a3, $zero
/* 13D8 */ or     $s7, $a2, $zero
/* 13DC */ sw     $ra, 0x6C($sp)
/* 13E0 */ sw     $fp, 0x68($sp)
/* 13E4 */ sw     $gp, 0x64($sp)
/* 13E8 */ sw     $s5, 0x58($sp)
/* 13EC */ sw     $s4, 0x54($sp)
/* 13F0 */ sw     $s3, 0x50($sp)
/* 13F4 */ sw     $s2, 0x4C($sp)
/* 13F8 */ sw     $s0, 0x44($sp)
/* 13FC */ sdc1   $f30, 0x38($sp)
/* 1400 */ sdc1   $f28, 0x30($sp)
/* 1404 */ sdc1   $f26, 0x28($sp)
/* 1408 */ sdc1   $f24, 0x20($sp)
/* 140C */ sdc1   $f22, 0x18($sp)
/* 1410 */ sdc1   $f20, 0x10($sp)
/* 1414 */ lw     $t6, 0xB8($s1)
/* 1418 */ mov.s  $f24, $f0
/* 141C */ mov.s  $f26, $f0
/* 1420 */ or     $s2, $zero, $zero
/* 1424 */ blez   $s6, .L1568
/* 1428 */ sw     $t6, 0xB4($sp)
/* 142C */ lui    $at, 0x3F80
/* 1430 */ mtc1   $at, $f22
/* 1434 */ lui    $at, 0x4382
/* 1438 */ mtc1   $at, $f20
/* 143C */ mtc1   $zero, $f30
/* 1440 */ or     $s3, $zero, $zero
/* 1444 */ or     $s4, $a1, $zero
/* 1448 */ lwc1   $f28, 0xC8($sp)
/* 144C */ addiu  $fp, $sp, 0xA4
.L1450:
/* 1450 */ lw     $t9, GOT_objFindNearestOtherInGroup($gp)
/* 1454 */ swc1   $f20, 0xA4($sp)
/* 1458 */ lw     $a0, 0x0($s4)
/* 145C */ or     $a1, $s1, $zero
/* 1460 */ jalr   $t9
/* 1464 */ or     $a2, $fp, $zero
/* 1468 */ lw     $gp, 0x64($sp)
/* 146C */ beqz   $v0, .L1558
/* 1470 */ or     $s0, $v0, $zero
/* 1474 */ lwc1   $f2, 0xA4($sp)
/* 1478 */ c.eq.s $f2, $f30
/* 147C */ nop
/* 1480 */ bc1fl  .L1494
/* 1484 */ div.s  $f4, $f2, $f20
/* 1488 */ b      .L1654
/* 148C */ or     $v0, $zero, $zero
/* 1490 */ div.s  $f4, $f2, $f20
.L1494:
/* 1494 */ lw     $t9, GOT_diPrintf($gp)
/* 1498 */ lw     $a0, GOT_ro($gp)
/* 149C */ addiu  $a1, $sp, 0xA0
/* 14A0 */ addu   $s5, $s7, $s3
/* 14A4 */ addiu  $a0, $a0, %lo(ro_94)
/* 14A8 */ sub.s  $f0, $f22, $f4
/* 14AC */ mul.s  $f0, $f0, $f0
/* 14B0 */ nop
/* 14B4 */ mul.s  $f0, $f0, $f0
/* 14B8 */ jalr   $t9
/* 14BC */ swc1   $f0, 0xA0($sp)
/* 14C0 */ lwc1   $f6, 0xC($s0)
/* 14C4 */ lwc1   $f8, 0xC($s1)
/* 14C8 */ lw     $gp, 0x64($sp)
/* 14CC */ sub.s  $f10, $f6, $f8
/* 14D0 */ swc1   $f10, 0x8C($sp)
/* 14D4 */ lwc1   $f18, 0x10($s1)
/* 14D8 */ lwc1   $f16, 0x10($s0)
/* 14DC */ sub.s  $f4, $f16, $f18
/* 14E0 */ lwc1   $f16, 0xA4($sp)
/* 14E4 */ lwc1   $f18, 0x8C($sp)
/* 14E8 */ div.s  $f0, $f22, $f16
/* 14EC */ swc1   $f4, 0x90($sp)
/* 14F0 */ lwc1   $f8, 0x14($s1)
/* 14F4 */ lwc1   $f6, 0x14($s0)
/* 14F8 */ sub.s  $f10, $f6, $f8
/* 14FC */ lwc1   $f6, 0x90($sp)
/* 1500 */ swc1   $f10, 0x94($sp)
/* 1504 */ lwc1   $f10, 0x94($sp)
/* 1508 */ mul.s  $f4, $f18, $f0
/* 150C */ lwc1   $f18, 0xA0($sp)
/* 1510 */ mul.s  $f8, $f6, $f0
/* 1514 */ nop
/* 1518 */ mul.s  $f16, $f10, $f0
/* 151C */ swc1   $f4, 0x8C($sp)
/* 1520 */ mul.s  $f6, $f4, $f18
/* 1524 */ swc1   $f8, 0x90($sp)
/* 1528 */ swc1   $f16, 0x94($sp)
/* 152C */ lwc1   $f2, 0x0($s5)
/* 1530 */ mul.s  $f8, $f6, $f2
/* 1534 */ nop
/* 1538 */ mul.s  $f10, $f8, $f28
/* 153C */ nop
/* 1540 */ mul.s  $f4, $f16, $f18
/* 1544 */ sub.s  $f24, $f24, $f10
/* 1548 */ mul.s  $f6, $f4, $f2
/* 154C */ nop
/* 1550 */ mul.s  $f8, $f6, $f28
/* 1554 */ sub.s  $f26, $f26, $f8
.L1558:
/* 1558 */ addiu  $s2, $s2, 0x1
/* 155C */ addiu  $s3, $s3, 0x4
/* 1560 */ bne    $s2, $s6, .L1450
/* 1564 */ addiu  $s4, $s4, 0x4
.L1568:
/* 1568 */ lw     $t9, GOT_mathSinF($gp)
/* 156C */ lwc1   $f28, 0xC8($sp)
/* 1570 */ lh     $a0, 0x0($s1)
/* 1574 */ jalr   $t9
/* 1578 */ nop
/* 157C */ lw     $gp, 0x64($sp)
/* 1580 */ mov.s  $f20, $f0
/* 1584 */ lh     $a0, 0x0($s1)
/* 1588 */ lw     $t9, GOT_mathCosF($gp)
/* 158C */ jalr   $t9
/* 1590 */ nop
/* 1594 */ mul.s  $f10, $f24, $f0
/* 1598 */ neg.s  $f8, $f26
/* 159C */ lw     $v0, 0xB4($sp)
/* 15A0 */ mul.s  $f16, $f26, $f20
/* 15A4 */ lw     $gp, 0x64($sp)
/* 15A8 */ lwc1   $f4, 0x27C($v0)
/* 15AC */ neg.s  $f12, $f28
/* 15B0 */ sub.s  $f18, $f10, $f16
/* 15B4 */ mul.s  $f10, $f8, $f0
/* 15B8 */ nop
/* 15BC */ mul.s  $f16, $f24, $f20
/* 15C0 */ add.s  $f6, $f4, $f18
/* 15C4 */ lwc1   $f18, 0x278($v0)
/* 15C8 */ swc1   $f6, 0x27C($v0)
/* 15CC */ sub.s  $f4, $f10, $f16
/* 15D0 */ add.s  $f6, $f18, $f4
/* 15D4 */ swc1   $f6, 0x278($v0)
/* 15D8 */ lwc1   $f2, 0x278($v0)
/* 15DC */ c.lt.s $f2, $f12
/* 15E0 */ nop
/* 15E4 */ bc1f   .L15F4
/* 15E8 */ nop
/* 15EC */ b      .L1614
/* 15F0 */ swc1   $f12, 0x278($v0)
.L15F4:
/* 15F4 */ c.lt.s $f28, $f2
/* 15F8 */ nop
/* 15FC */ bc1fl  .L1610
/* 1600 */ mov.s  $f0, $f2
/* 1604 */ b      .L1610
/* 1608 */ mov.s  $f0, $f28
/* 160C */ mov.s  $f0, $f2
.L1610:
/* 1610 */ swc1   $f0, 0x278($v0)
.L1614:
/* 1614 */ lwc1   $f2, 0x27C($v0)
/* 1618 */ c.lt.s $f2, $f12
/* 161C */ nop
/* 1620 */ bc1fl  .L1634
/* 1624 */ c.lt.s $f28, $f2
/* 1628 */ b      .L1650
/* 162C */ swc1   $f12, 0x27C($v0)
/* 1630 */ c.lt.s $f28, $f2
.L1634:
/* 1634 */ nop
/* 1638 */ bc1fl  .L164C
/* 163C */ mov.s  $f0, $f2
/* 1640 */ b      .L164C
/* 1644 */ mov.s  $f0, $f28
/* 1648 */ mov.s  $f0, $f2
.L164C:
/* 164C */ swc1   $f0, 0x27C($v0)
.L1650:
/* 1650 */ or     $v0, $zero, $zero
.L1654:
/* 1654 */ lw     $ra, 0x6C($sp)
/* 1658 */ ldc1   $f20, 0x10($sp)
/* 165C */ ldc1   $f22, 0x18($sp)
/* 1660 */ ldc1   $f24, 0x20($sp)
/* 1664 */ ldc1   $f26, 0x28($sp)
/* 1668 */ ldc1   $f28, 0x30($sp)
/* 166C */ ldc1   $f30, 0x38($sp)
/* 1670 */ lw     $s0, 0x44($sp)
/* 1674 */ lw     $s1, 0x48($sp)
/* 1678 */ lw     $s2, 0x4C($sp)
/* 167C */ lw     $s3, 0x50($sp)
/* 1680 */ lw     $s4, 0x54($sp)
/* 1684 */ lw     $s5, 0x58($sp)
/* 1688 */ lw     $s6, 0x5C($sp)
/* 168C */ lw     $s7, 0x60($sp)
/* 1690 */ lw     $fp, 0x68($sp)
/* 1694 */ jr     $ra
/* 1698 */ addiu  $sp, $sp, 0xB8

# nearest object, tried over a list of groups
glabel DBstealerworm_findNearestInGroups
/* 169C */ lui    $gp, 0x0
/* 16A0 */ ori    $gp, $gp, 0x0
/* 16A4 */ nop
/* 16A8 */ addiu  $sp, $sp, -0x30
/* 16AC */ sw     $s4, 0x24($sp)
/* 16B0 */ sw     $s3, 0x20($sp)
/* 16B4 */ or     $s3, $a0, $zero
/* 16B8 */ or     $s4, $a3, $zero
/* 16BC */ sw     $ra, 0x2C($sp)
/* 16C0 */ sw     $gp, 0x28($sp)
/* 16C4 */ sw     $s2, 0x1C($sp)
/* 16C8 */ sw     $s1, 0x18($sp)
/* 16CC */ sw     $s0, 0x14($sp)
/* 16D0 */ addiu  $a2, $a2, -0x1
/* 16D4 */ bltz   $a2, .L1710
/* 16D8 */ or     $s2, $zero, $zero
/* 16DC */ sll    $s0, $a2, 2
/* 16E0 */ addu   $s1, $a1, $s0
.L16E4:
/* 16E4 */ lw     $t9, GOT_objGetNearestType($gp)
/* 16E8 */ lw     $a0, 0x0($s1)
/* 16EC */ or     $a1, $s3, $zero
/* 16F0 */ jalr   $t9
/* 16F4 */ or     $a2, $s4, $zero
/* 16F8 */ beqz   $v0, .L1704
/* 16FC */ lw     $gp, 0x28($sp)
/* 1700 */ or     $s2, $v0, $zero
.L1704:
/* 1704 */ addiu  $s0, $s0, -0x4
/* 1708 */ bgez   $s0, .L16E4
/* 170C */ addiu  $s1, $s1, -0x4
.L1710:
/* 1710 */ or     $v0, $s2, $zero
/* 1714 */ lw     $ra, 0x2C($sp)
/* 1718 */ lw     $s0, 0x14($sp)
/* 171C */ lw     $s1, 0x18($sp)
/* 1720 */ lw     $s2, 0x1C($sp)
/* 1724 */ lw     $s3, 0x20($sp)
/* 1728 */ lw     $s4, 0x24($sp)
/* 172C */ jr     $ra
/* 1730 */ addiu  $sp, $sp, 0x30

# movement 0, animation 0xB: comes out of the ground, bit 0x39E set, hits on, next step
glabel DBstealerworm_stateAppear
/* 1734 */ lui    $gp, 0x0
/* 1738 */ ori    $gp, $gp, 0x0
/* 173C */ nop
/* 1740 */ addiu  $sp, $sp, -0x40
/* 1744 */ sw     $s1, 0x24($sp)
/* 1748 */ sw     $s0, 0x20($sp)
/* 174C */ or     $s0, $a0, $zero
/* 1750 */ or     $s1, $a1, $zero
/* 1754 */ sw     $ra, 0x2C($sp)
/* 1758 */ sw     $gp, 0x28($sp)
/* 175C */ sw     $a2, 0x48($sp)
/* 1760 */ lw     $t6, 0xB8($s0)
/* 1764 */ or     $a0, $s0, $zero
/* 1768 */ addiu  $a1, $zero, 0xB
/* 176C */ sw     $t6, 0x38($sp)
/* 1770 */ lb     $v1, 0x272($s1)
/* 1774 */ lw     $t0, 0x3F4($t6)
/* 1778 */ beqz   $v1, .L17A4
/* 177C */ nop
/* 1780 */ lw     $t9, GOT_objSetAnim($gp)
/* 1784 */ addiu  $a2, $zero, 0x0
/* 1788 */ or     $a3, $zero, $zero
/* 178C */ jalr   $t9
/* 1790 */ sw     $t0, 0x34($sp)
/* 1794 */ lw     $gp, 0x28($sp)
/* 1798 */ lw     $t0, 0x34($sp)
/* 179C */ sb     $zero, 0x33A($s1)
/* 17A0 */ lb     $v1, 0x272($s1)
.L17A4:
/* 17A4 */ beqz   $v1, .L184C
/* 17A8 */ or     $a0, $s0, $zero
/* 17AC */ addiu  $t8, $zero, 0x1
/* 17B0 */ sb     $t8, 0x25B($s1)
/* 17B4 */ lw     $t9, 0x38($sp)
/* 17B8 */ addiu  $a1, $zero, 0x1
/* 17BC */ lh     $a0, 0x39E($t9)
/* 17C0 */ lw     $t9, GOT_bitTableSet($gp)
/* 17C4 */ sw     $t0, 0x34($sp)
/* 17C8 */ jalr   $t9
/* 17CC */ nop
/* 17D0 */ lbu    $t1, 0xAF($s0)
/* 17D4 */ lw     $gp, 0x28($sp)
/* 17D8 */ addiu  $t3, $zero, 0xFF
/* 17DC */ andi   $t2, $t1, 0xFFF7
/* 17E0 */ sb     $t2, 0xAF($s0)
/* 17E4 */ sb     $t3, 0x36($s0)
/* 17E8 */ addiu  $t4, $zero, 0x1
/* 17EC */ sb     $t4, 0x341($s1)
/* 17F0 */ lw     $t5, 0x38($sp)
/* 17F4 */ lui    $at, 0x4F80
/* 17F8 */ lbu    $t6, 0x3B8($t5)
/* 17FC */ mtc1   $t6, $f4
/* 1800 */ bgez   $t6, .L1814
/* 1804 */ cvt.s.w $f6, $f4
/* 1808 */ mtc1   $at, $f8
/* 180C */ nop
/* 1810 */ add.s  $f6, $f6, $f8
.L1814:
/* 1814 */ lw     $at, GOT_ro($gp)
/* 1818 */ or     $a0, $s0, $zero
/* 181C */ lwc1   $f10, %lo(ro_2D0)($at)
/* 1820 */ lw     $at, GOT_ro($gp)
/* 1824 */ div.s  $f16, $f6, $f10
/* 1828 */ lwc1   $f18, %lo(ro_2D4)($at)
/* 182C */ add.s  $f4, $f16, $f18
/* 1830 */ swc1   $f4, 0x298($s1)
/* 1834 */ lw     $t9, GOT_objHitsOn($gp)
/* 1838 */ jalr   $t9
/* 183C */ nop
/* 1840 */ lw     $gp, 0x28($sp)
/* 1844 */ b      .L1898
/* 1848 */ lw     $t0, 0x34($sp)
.L184C:
/* 184C */ lw     $t9, GOT_objSetAttack($gp)
/* 1850 */ addiu  $a1, $zero, 0xA
/* 1854 */ addiu  $a2, $zero, 0x1
/* 1858 */ addiu  $a3, $zero, -0x1
/* 185C */ jalr   $t9
/* 1860 */ sw     $t0, 0x34($sp)
/* 1864 */ lw     $t8, 0x54($s0)
/* 1868 */ lw     $gp, 0x28($sp)
/* 186C */ addiu  $t7, $zero, 0xA
/* 1870 */ sb     $t7, 0x5D($t8)
/* 1874 */ lw     $t1, 0x54($s0)
/* 1878 */ addiu  $t9, $zero, 0x1
/* 187C */ or     $a0, $s0, $zero
/* 1880 */ sb     $t9, 0x5E($t1)
/* 1884 */ lw     $t9, GOT_hitAddExtraObject($gp)
/* 1888 */ jalr   $t9
/* 188C */ nop
/* 1890 */ lw     $gp, 0x28($sp)
/* 1894 */ lw     $t0, 0x34($sp)
.L1898:
/* 1898 */ lb     $t2, 0x33A($s1)
/* 189C */ lw     $t4, 0x38($sp)
/* 18A0 */ addiu  $at, $zero, -0x201
/* 18A4 */ beqz   $t2, .L18C8
/* 18A8 */ addiu  $t3, $zero, 0x1
/* 18AC */ sh     $t3, 0x3B6($t4)
/* 18B0 */ lbu    $t6, 0x12($t0)
/* 18B4 */ lbu    $t8, 0x18($t0)
/* 18B8 */ ori    $t7, $t6, 0x40
/* 18BC */ addiu  $t9, $t8, 0x1
/* 18C0 */ sb     $t7, 0x12($t0)
/* 18C4 */ sb     $t9, 0x18($t0)
.L18C8:
/* 18C8 */ lw     $v0, 0x308($s1)
/* 18CC */ andi   $t1, $v0, 0x200
/* 18D0 */ beqz   $t1, .L18E8
/* 18D4 */ and    $t2, $v0, $at
/* 18D8 */ sw     $t2, 0x308($s1)
/* 18DC */ lbu    $t3, 0x10($t0)
/* 18E0 */ ori    $t4, $t3, 0x4
/* 18E4 */ sb     $t4, 0x10($t0)
.L18E8:
/* 18E8 */ lw     $at, GOT_ro($gp)
/* 18EC */ lwc1   $f8, 0x98($s0)
/* 18F0 */ lwc1   $f6, %lo(ro_2D8)($at)
/* 18F4 */ c.lt.s $f8, $f6
/* 18F8 */ nop
/* 18FC */ bc1f   .L1910
/* 1900 */ nop
/* 1904 */ lbu    $t5, 0x10($t0)
/* 1908 */ ori    $t6, $t5, 0x2
/* 190C */ sb     $t6, 0x10($t0)
.L1910:
/* 1910 */ lw     $t9, GOT_mathRnd($gp)
/* 1914 */ or     $a0, $zero, $zero
/* 1918 */ addiu  $a1, $zero, 0x1
/* 191C */ jalr   $t9
/* 1920 */ nop
/* 1924 */ lw     $gp, 0x28($sp)
/* 1928 */ or     $a0, $s0, $zero
/* 192C */ or     $a1, $s1, $zero
/* 1930 */ lw     $t8, GOT_gDLL_objfsa($gp)
/* 1934 */ lw     $t7, GOT_data($gp)
/* 1938 */ or     $a2, $zero, $zero
/* 193C */ lw     $t8, 0x0($t8)
/* 1940 */ addiu  $t7, $t7, %lo(data_C)
/* 1944 */ sw     $t7, 0x10($sp)
/* 1948 */ lw     $t9, 0x0($t8)
/* 194C */ or     $a3, $v0, $zero
/* 1950 */ lw     $t9, 0x34($t9)  # gDLL_objfsa[12]
/* 1954 */ jalr   $t9
/* 1958 */ nop
/* 195C */ lw     $gp, 0x28($sp)
/* 1960 */ or     $a0, $s0, $zero
/* 1964 */ or     $a1, $s1, $zero
/* 1968 */ lw     $t2, GOT_gDLL_objfsa($gp)
/* 196C */ lw     $t1, GOT_data($gp)
/* 1970 */ addiu  $a2, $zero, 0x7
/* 1974 */ lw     $t2, 0x0($t2)
/* 1978 */ addiu  $t1, $t1, %lo(data_1C)
/* 197C */ sw     $t1, 0x10($sp)
/* 1980 */ lw     $t3, 0x0($t2)
/* 1984 */ or     $a3, $zero, $zero
/* 1988 */ lw     $t9, 0x34($t3)  # gDLL_objfsa[12]
/* 198C */ jalr   $t9
/* 1990 */ nop
/* 1994 */ lw     $gp, 0x28($sp)
/* 1998 */ or     $v0, $zero, $zero
/* 199C */ lw     $ra, 0x2C($sp)
/* 19A0 */ lw     $s0, 0x20($sp)
/* 19A4 */ lw     $s1, 0x24($sp)
/* 19A8 */ jr     $ra
/* 19AC */ addiu  $sp, $sp, 0x40

# movement 1, animation 0xE: goes back into the ground, clears bit and target, next step
glabel DBstealerworm_stateDigIn
/* 19B0 */ lui    $gp, 0x0
/* 19B4 */ ori    $gp, $gp, 0x0
/* 19B8 */ nop
/* 19BC */ addiu  $sp, $sp, -0x38
/* 19C0 */ sw     $s1, 0x24($sp)
/* 19C4 */ sw     $s0, 0x20($sp)
/* 19C8 */ or     $s0, $a1, $zero
/* 19CC */ or     $s1, $a0, $zero
/* 19D0 */ sw     $ra, 0x2C($sp)
/* 19D4 */ sw     $gp, 0x28($sp)
/* 19D8 */ sw     $a2, 0x40($sp)
/* 19DC */ lw     $t6, 0xB8($s1)
/* 19E0 */ or     $a0, $s1, $zero
/* 19E4 */ sw     $t6, 0x34($sp)
/* 19E8 */ lb     $v0, 0x272($s0)
/* 19EC */ beql   $v0, $zero, .L1A14
/* 19F0 */ lui    $at, 0x3E80
/* 19F4 */ lw     $t9, GOT_objSetAnim($gp)
/* 19F8 */ addiu  $a1, $zero, 0xE
/* 19FC */ addiu  $a2, $zero, 0x0
/* 1A00 */ jalr   $t9
/* 1A04 */ or     $a3, $zero, $zero
/* 1A08 */ lw     $gp, 0x28($sp)
/* 1A0C */ sb     $zero, 0x33A($s0)
/* 1A10 */ lui    $at, 0x3E80
.L1A14:
/* 1A14 */ mtc1   $at, $f4
/* 1A18 */ lwc1   $f6, 0x98($s1)
/* 1A1C */ lbu    $t7, 0xAF($s1)
/* 1A20 */ c.lt.s $f4, $f6
/* 1A24 */ ori    $t8, $t7, 0x8
/* 1A28 */ sb     $t8, 0xAF($s1)
/* 1A2C */ lw     $t9, 0x34($sp)
/* 1A30 */ bc1fl  .L1A50
/* 1A34 */ lb     $t2, 0x272($s0)
/* 1A38 */ lw     $v0, 0x3F4($t9)
/* 1A3C */ lbu    $t0, 0x10($v0)
/* 1A40 */ ori    $t1, $t0, 0x2
/* 1A44 */ sb     $t1, 0x10($v0)
/* 1A48 */ sw     $v0, 0x30($sp)
/* 1A4C */ lb     $t2, 0x272($s0)
.L1A50:
/* 1A50 */ lw     $v0, 0x30($sp)
/* 1A54 */ beql   $t2, $zero, .L1A74
/* 1A58 */ lb     $t3, 0x33A($s0)
/* 1A5C */ lw     $at, GOT_ro($gp)
/* 1A60 */ mtc1   $zero, $f10
/* 1A64 */ lwc1   $f8, %lo(ro_2DC)($at)
/* 1A68 */ swc1   $f10, 0x278($s0)
/* 1A6C */ swc1   $f8, 0x298($s0)
/* 1A70 */ lb     $t3, 0x33A($s0)
.L1A74:
/* 1A74 */ lui    $at, 0x3F80
/* 1A78 */ beqz   $t3, .L1B00
/* 1A7C */ nop
/* 1A80 */ mtc1   $at, $f16
/* 1A84 */ or     $a1, $zero, $zero
/* 1A88 */ swc1   $f16, 0x0($v0)
/* 1A8C */ lw     $t4, 0x34($sp)
/* 1A90 */ lw     $t9, GOT_bitTableSet($gp)
/* 1A94 */ lh     $a0, 0x39E($t4)
/* 1A98 */ jalr   $t9
/* 1A9C */ sw     $v0, 0x30($sp)
/* 1AA0 */ lw     $gp, 0x28($sp)
/* 1AA4 */ or     $a0, $s1, $zero
/* 1AA8 */ addiu  $a1, $zero, 0x8
/* 1AAC */ lw     $t9, GOT_objSetAnim($gp)
/* 1AB0 */ addiu  $a2, $zero, 0x0
/* 1AB4 */ or     $a3, $zero, $zero
/* 1AB8 */ jalr   $t9
/* 1ABC */ nop
/* 1AC0 */ lw     $v0, 0x30($sp)
/* 1AC4 */ lw     $gp, 0x28($sp)
/* 1AC8 */ sw     $zero, 0x2C8($s0)
/* 1ACC */ sb     $zero, 0x25B($s0)
/* 1AD0 */ sb     $zero, 0x33D($s0)
/* 1AD4 */ lw     $t5, 0x34($sp)
/* 1AD8 */ sh     $zero, 0x3B6($t5)
/* 1ADC */ lbu    $t6, 0xAF($s1)
/* 1AE0 */ ori    $t7, $t6, 0x8
/* 1AE4 */ sb     $t7, 0xAF($s1)
/* 1AE8 */ lbu    $t9, 0x12($v0)
/* 1AEC */ lbu    $t1, 0x18($v0)
/* 1AF0 */ ori    $t0, $t9, 0x40
/* 1AF4 */ addiu  $t2, $t1, 0x1
/* 1AF8 */ sb     $t0, 0x12($v0)
/* 1AFC */ sb     $t2, 0x18($v0)
.L1B00:
/* 1B00 */ lw     $t4, GOT_gDLL_objfsa($gp)
/* 1B04 */ lw     $t3, GOT_data($gp)
/* 1B08 */ or     $a0, $s1, $zero
/* 1B0C */ lw     $t4, 0x0($t4)
/* 1B10 */ addiu  $t3, $t3, %lo(data_1C)
/* 1B14 */ sw     $t3, 0x10($sp)
/* 1B18 */ lw     $t5, 0x0($t4)
/* 1B1C */ or     $a1, $s0, $zero
/* 1B20 */ addiu  $a2, $zero, 0x7
/* 1B24 */ lw     $t9, 0x34($t5)  # gDLL_objfsa[12]
/* 1B28 */ or     $a3, $zero, $zero
/* 1B2C */ jalr   $t9
/* 1B30 */ nop
/* 1B34 */ lw     $gp, 0x28($sp)
/* 1B38 */ or     $v0, $zero, $zero
/* 1B3C */ lw     $ra, 0x2C($sp)
/* 1B40 */ lw     $s0, 0x20($sp)
/* 1B44 */ lw     $s1, 0x24($sp)
/* 1B48 */ jr     $ra
/* 1B4C */ addiu  $sp, $sp, 0x38

# movement 2, animation 6 or 7: attack type 0xA, chosen when the target is nearer than 50
glabel DBstealerworm_stateAttack
/* 1B50 */ lui    $gp, 0x0
/* 1B54 */ ori    $gp, $gp, 0x0
/* 1B58 */ nop
/* 1B5C */ addiu  $sp, $sp, -0x38
/* 1B60 */ sw     $s1, 0x24($sp)
/* 1B64 */ sw     $s0, 0x20($sp)
/* 1B68 */ or     $s0, $a1, $zero
/* 1B6C */ or     $s1, $a0, $zero
/* 1B70 */ sw     $ra, 0x2C($sp)
/* 1B74 */ sw     $gp, 0x28($sp)
/* 1B78 */ sw     $a2, 0x40($sp)
/* 1B7C */ lw     $t6, 0xB8($s1)
/* 1B80 */ sw     $t6, 0x34($sp)
/* 1B84 */ lb     $v0, 0x272($s0)
/* 1B88 */ lw     $t8, 0x3F4($t6)
/* 1B8C */ beqz   $v0, .L1BA8
/* 1B90 */ sw     $t8, 0x30($sp)
/* 1B94 */ lw     $t9, GOT_objHitsOn($gp)
/* 1B98 */ or     $a0, $s1, $zero
/* 1B9C */ jalr   $t9
/* 1BA0 */ nop
/* 1BA4 */ lw     $gp, 0x28($sp)
.L1BA8:
/* 1BA8 */ lw     $t9, GOT_objSetAttack($gp)
/* 1BAC */ or     $a0, $s1, $zero
/* 1BB0 */ addiu  $a1, $zero, 0xA
/* 1BB4 */ addiu  $a2, $zero, 0x1
/* 1BB8 */ jalr   $t9
/* 1BBC */ addiu  $a3, $zero, -0x1
/* 1BC0 */ lw     $t0, 0x54($s1)
/* 1BC4 */ lw     $gp, 0x28($sp)
/* 1BC8 */ addiu  $t9, $zero, 0xA
/* 1BCC */ sb     $t9, 0x5D($t0)
/* 1BD0 */ lw     $t2, 0x54($s1)
/* 1BD4 */ addiu  $t1, $zero, 0x1
/* 1BD8 */ or     $a0, $s1, $zero
/* 1BDC */ sb     $t1, 0x5E($t2)
/* 1BE0 */ lw     $t9, GOT_hitAddExtraObject($gp)
/* 1BE4 */ jalr   $t9
/* 1BE8 */ nop
/* 1BEC */ lb     $t3, 0x272($s0)
/* 1BF0 */ lw     $gp, 0x28($sp)
/* 1BF4 */ beql   $t3, $zero, .L1CC0
/* 1BF8 */ lb     $t9, 0x33A($s0)
/* 1BFC */ lw     $t9, GOT_mathRnd($gp)
/* 1C00 */ or     $a0, $zero, $zero
/* 1C04 */ addiu  $a1, $zero, 0x1
/* 1C08 */ jalr   $t9
/* 1C0C */ nop
/* 1C10 */ beqz   $v0, .L1C48
/* 1C14 */ lw     $gp, 0x28($sp)
/* 1C18 */ lb     $t4, 0x272($s0)
/* 1C1C */ or     $a0, $s1, $zero
/* 1C20 */ beql   $t4, $zero, .L1C78
/* 1C24 */ addiu  $t6, $zero, 0x1
/* 1C28 */ lw     $t9, GOT_objSetAnim($gp)
/* 1C2C */ addiu  $a1, $zero, 0x6
/* 1C30 */ addiu  $a2, $zero, 0x0
/* 1C34 */ jalr   $t9
/* 1C38 */ or     $a3, $zero, $zero
/* 1C3C */ lw     $gp, 0x28($sp)
/* 1C40 */ b      .L1C74
/* 1C44 */ sb     $zero, 0x33A($s0)
.L1C48:
/* 1C48 */ lb     $t5, 0x272($s0)
/* 1C4C */ or     $a0, $s1, $zero
/* 1C50 */ beql   $t5, $zero, .L1C78
/* 1C54 */ addiu  $t6, $zero, 0x1
/* 1C58 */ lw     $t9, GOT_objSetAnim($gp)
/* 1C5C */ addiu  $a1, $zero, 0x7
/* 1C60 */ addiu  $a2, $zero, 0x0
/* 1C64 */ jalr   $t9
/* 1C68 */ or     $a3, $zero, $zero
/* 1C6C */ lw     $gp, 0x28($sp)
/* 1C70 */ sb     $zero, 0x33A($s0)
.L1C74:
/* 1C74 */ addiu  $t6, $zero, 0x1
.L1C78:
/* 1C78 */ sb     $t6, 0x341($s0)
/* 1C7C */ lw     $t7, 0x34($sp)
/* 1C80 */ lui    $at, 0x4F80
/* 1C84 */ lbu    $t8, 0x3B8($t7)
/* 1C88 */ mtc1   $t8, $f4
/* 1C8C */ bgez   $t8, .L1CA0
/* 1C90 */ cvt.s.w $f6, $f4
/* 1C94 */ mtc1   $at, $f8
/* 1C98 */ nop
/* 1C9C */ add.s  $f6, $f6, $f8
.L1CA0:
/* 1CA0 */ lw     $at, GOT_ro($gp)
/* 1CA4 */ lwc1   $f10, %lo(ro_2E0)($at)
/* 1CA8 */ lw     $at, GOT_ro($gp)
/* 1CAC */ div.s  $f16, $f6, $f10
/* 1CB0 */ lwc1   $f18, %lo(ro_2E4)($at)
/* 1CB4 */ add.s  $f4, $f16, $f18
/* 1CB8 */ swc1   $f4, 0x298($s0)
/* 1CBC */ lb     $t9, 0x33A($s0)
.L1CC0:
/* 1CC0 */ mtc1   $zero, $f8
/* 1CC4 */ beqz   $t9, .L1CDC
/* 1CC8 */ swc1   $f8, 0x278($s0)
/* 1CCC */ lw     $v0, 0x30($sp)
/* 1CD0 */ lbu    $t1, 0x12($v0)
/* 1CD4 */ ori    $t2, $t1, 0x40
/* 1CD8 */ sb     $t2, 0x12($v0)
.L1CDC:
/* 1CDC */ lw     $v0, 0x30($sp)
/* 1CE0 */ or     $a0, $zero, $zero
/* 1CE4 */ addiu  $a1, $zero, 0x2
/* 1CE8 */ lbu    $t3, 0x10($v0)
/* 1CEC */ ori    $t4, $t3, 0x2
/* 1CF0 */ sb     $t4, 0x10($v0)
/* 1CF4 */ lw     $t9, GOT_mathRnd($gp)
/* 1CF8 */ jalr   $t9
/* 1CFC */ nop
/* 1D00 */ lw     $gp, 0x28($sp)
/* 1D04 */ or     $a0, $s1, $zero
/* 1D08 */ or     $a1, $s0, $zero
/* 1D0C */ lw     $t6, GOT_gDLL_objfsa($gp)
/* 1D10 */ lw     $t5, GOT_data($gp)
/* 1D14 */ or     $a2, $zero, $zero
/* 1D18 */ lw     $t6, 0x0($t6)
/* 1D1C */ addiu  $t5, $t5, %lo(data_C)
/* 1D20 */ sw     $t5, 0x10($sp)
/* 1D24 */ lw     $t7, 0x0($t6)
/* 1D28 */ or     $a3, $v0, $zero
/* 1D2C */ lw     $t9, 0x34($t7)  # gDLL_objfsa[12]
/* 1D30 */ jalr   $t9
/* 1D34 */ nop
/* 1D38 */ lw     $gp, 0x28($sp)
/* 1D3C */ or     $a0, $zero, $zero
/* 1D40 */ addiu  $a1, $zero, 0x2
/* 1D44 */ lw     $t9, GOT_mathRnd($gp)
/* 1D48 */ jalr   $t9
/* 1D4C */ nop
/* 1D50 */ lw     $gp, 0x28($sp)
/* 1D54 */ or     $a0, $s1, $zero
/* 1D58 */ or     $a1, $s0, $zero
/* 1D5C */ lw     $t0, GOT_gDLL_objfsa($gp)
/* 1D60 */ lw     $t8, GOT_data($gp)
/* 1D64 */ addiu  $a2, $zero, 0x7
/* 1D68 */ lw     $t0, 0x0($t0)
/* 1D6C */ addiu  $t8, $t8, %lo(data_C)
/* 1D70 */ sw     $t8, 0x10($sp)
/* 1D74 */ lw     $t1, 0x0($t0)
/* 1D78 */ or     $a3, $v0, $zero
/* 1D7C */ lw     $t9, 0x34($t1)  # gDLL_objfsa[12]
/* 1D80 */ jalr   $t9
/* 1D84 */ nop
/* 1D88 */ lw     $gp, 0x28($sp)
/* 1D8C */ or     $v0, $zero, $zero
/* 1D90 */ lw     $ra, 0x2C($sp)
/* 1D94 */ lw     $s0, 0x20($sp)
/* 1D98 */ lw     $s1, 0x24($sp)
/* 1D9C */ jr     $ra
/* 1DA0 */ addiu  $sp, $sp, 0x38

# movement 3, animation 5 with attack type 0xA
glabel DBstealerworm_stateAttackAnim5
/* 1DA4 */ lui    $gp, 0x0
/* 1DA8 */ ori    $gp, $gp, 0x0
/* 1DAC */ nop
/* 1DB0 */ addiu  $sp, $sp, -0x28
/* 1DB4 */ sw     $s1, 0x1C($sp)
/* 1DB8 */ sw     $s0, 0x18($sp)
/* 1DBC */ or     $s0, $a0, $zero
/* 1DC0 */ or     $s1, $a1, $zero
/* 1DC4 */ sw     $ra, 0x24($sp)
/* 1DC8 */ sw     $gp, 0x20($sp)
/* 1DCC */ sw     $a2, 0x30($sp)
/* 1DD0 */ lb     $v0, 0x272($s1)
/* 1DD4 */ beqz   $v0, .L1DF0
/* 1DD8 */ nop
/* 1DDC */ lw     $t9, GOT_objHitsOn($gp)
/* 1DE0 */ or     $a0, $s0, $zero
/* 1DE4 */ jalr   $t9
/* 1DE8 */ nop
/* 1DEC */ lw     $gp, 0x20($sp)
.L1DF0:
/* 1DF0 */ lw     $t9, GOT_objSetAttack($gp)
/* 1DF4 */ or     $a0, $s0, $zero
/* 1DF8 */ addiu  $a1, $zero, 0xA
/* 1DFC */ addiu  $a2, $zero, 0x1
/* 1E00 */ jalr   $t9
/* 1E04 */ addiu  $a3, $zero, -0x1
/* 1E08 */ lw     $t7, 0x54($s0)
/* 1E0C */ lw     $gp, 0x20($sp)
/* 1E10 */ addiu  $t6, $zero, 0xA
/* 1E14 */ sb     $t6, 0x5D($t7)
/* 1E18 */ lw     $t9, 0x54($s0)
/* 1E1C */ addiu  $t8, $zero, 0x1
/* 1E20 */ or     $a0, $s0, $zero
/* 1E24 */ sb     $t8, 0x5E($t9)
/* 1E28 */ lw     $t9, GOT_hitAddExtraObject($gp)
/* 1E2C */ jalr   $t9
/* 1E30 */ nop
/* 1E34 */ lw     $gp, 0x20($sp)
/* 1E38 */ lb     $t0, 0x272($s1)
/* 1E3C */ or     $a0, $s0, $zero
/* 1E40 */ lw     $at, GOT_ro($gp)
/* 1E44 */ lwc1   $f4, %lo(ro_2E8)($at)
/* 1E48 */ beqz   $t0, .L1E6C
/* 1E4C */ swc1   $f4, 0x298($s1)
/* 1E50 */ lw     $t9, GOT_objSetAnim($gp)
/* 1E54 */ addiu  $a1, $zero, 0x5
/* 1E58 */ addiu  $a2, $zero, 0x0
/* 1E5C */ jalr   $t9
/* 1E60 */ or     $a3, $zero, $zero
/* 1E64 */ lw     $gp, 0x20($sp)
/* 1E68 */ sb     $zero, 0x33A($s1)
.L1E6C:
/* 1E6C */ addiu  $t1, $zero, 0x1
/* 1E70 */ sb     $t1, 0x341($s1)
/* 1E74 */ or     $v0, $zero, $zero
/* 1E78 */ lw     $ra, 0x24($sp)
/* 1E7C */ lw     $s0, 0x18($sp)
/* 1E80 */ lw     $s1, 0x1C($sp)
/* 1E84 */ jr     $ra
/* 1E88 */ addiu  $sp, $sp, 0x28

# movement 4, animation 0xA; its event shoots the ice ball
glabel DBstealerworm_stateShoot
/* 1E8C */ lui    $gp, 0x0
/* 1E90 */ ori    $gp, $gp, 0x0
/* 1E94 */ nop
/* 1E98 */ addiu  $sp, $sp, -0x48
/* 1E9C */ sw     $s1, 0x2C($sp)
/* 1EA0 */ sw     $s0, 0x28($sp)
/* 1EA4 */ or     $s0, $a0, $zero
/* 1EA8 */ or     $s1, $a1, $zero
/* 1EAC */ sw     $ra, 0x34($sp)
/* 1EB0 */ sw     $gp, 0x30($sp)
/* 1EB4 */ sw     $a2, 0x50($sp)
/* 1EB8 */ lw     $t6, 0xB8($s0)
/* 1EBC */ sw     $t6, 0x40($sp)
/* 1EC0 */ lb     $t7, 0x272($s1)
/* 1EC4 */ beqz   $t7, .L1EE0
/* 1EC8 */ nop
/* 1ECC */ lw     $t9, GOT_objHitsOn($gp)
/* 1ED0 */ or     $a0, $s0, $zero
/* 1ED4 */ jalr   $t9
/* 1ED8 */ nop
/* 1EDC */ lw     $gp, 0x30($sp)
.L1EE0:
/* 1EE0 */ lw     $t9, GOT_objSetAttack($gp)
/* 1EE4 */ or     $a0, $s0, $zero
/* 1EE8 */ addiu  $a1, $zero, 0xA
/* 1EEC */ addiu  $a2, $zero, 0x1
/* 1EF0 */ jalr   $t9
/* 1EF4 */ addiu  $a3, $zero, -0x1
/* 1EF8 */ lw     $t9, 0x54($s0)
/* 1EFC */ lw     $gp, 0x30($sp)
/* 1F00 */ addiu  $t8, $zero, 0xA
/* 1F04 */ sb     $t8, 0x5D($t9)
/* 1F08 */ lw     $t1, 0x54($s0)
/* 1F0C */ addiu  $t0, $zero, 0x1
/* 1F10 */ or     $a0, $s0, $zero
/* 1F14 */ sb     $t0, 0x5E($t1)
/* 1F18 */ lw     $t9, GOT_hitAddExtraObject($gp)
/* 1F1C */ jalr   $t9
/* 1F20 */ nop
/* 1F24 */ lw     $gp, 0x30($sp)
/* 1F28 */ lb     $v0, 0x272($s1)
/* 1F2C */ or     $a0, $s0, $zero
/* 1F30 */ lw     $at, GOT_ro($gp)
/* 1F34 */ lwc1   $f4, %lo(ro_2EC)($at)
/* 1F38 */ beqz   $v0, .L1F5C
/* 1F3C */ swc1   $f4, 0x298($s1)
/* 1F40 */ lw     $t9, GOT_objSetAnim($gp)
/* 1F44 */ addiu  $a1, $zero, 0xA
/* 1F48 */ addiu  $a2, $zero, 0x0
/* 1F4C */ jalr   $t9
/* 1F50 */ or     $a3, $zero, $zero
/* 1F54 */ lw     $gp, 0x30($sp)
/* 1F58 */ sb     $zero, 0x33A($s1)
.L1F5C:
/* 1F5C */ addiu  $t2, $zero, 0x1
/* 1F60 */ sb     $t2, 0x341($s1)
/* 1F64 */ lw     $t3, 0x40($sp)
/* 1F68 */ addiu  $at, $zero, -0x2
/* 1F6C */ lw     $v0, 0x3F4($t3)
/* 1F70 */ lbu    $t4, 0x10($v0)
/* 1F74 */ ori    $t5, $t4, 0x2
/* 1F78 */ sb     $t5, 0x10($v0)
/* 1F7C */ lw     $v1, 0x308($s1)
/* 1F80 */ andi   $t6, $v1, 0x1
/* 1F84 */ beqz   $t6, .L1FE0
/* 1F88 */ and    $t7, $v1, $at
/* 1F8C */ sw     $t7, 0x308($s1)
/* 1F90 */ lbu    $t8, 0x10($v0)
/* 1F94 */ lw     $t0, GOT_gDLL_amsfx($gp)
/* 1F98 */ lw     $a1, GOT_data($gp)
/* 1F9C */ ori    $t9, $t8, 0x1
/* 1FA0 */ sb     $t9, 0x10($v0)
/* 1FA4 */ lw     $t0, 0x0($t0)
/* 1FA8 */ sw     $v0, 0x3C($sp)
/* 1FAC */ sw     $zero, 0x18($sp)
/* 1FB0 */ sw     $zero, 0x14($sp)
/* 1FB4 */ sw     $zero, 0x10($sp)
/* 1FB8 */ lw     $t1, 0x0($t0)
/* 1FBC */ or     $a0, $s0, $zero
/* 1FC0 */ addiu  $a2, $zero, 0x7F
/* 1FC4 */ lw     $t9, 0xC($t1)  # gDLL_amsfx[2]
/* 1FC8 */ or     $a3, $zero, $zero
/* 1FCC */ lhu    $a1, %lo(data_18+2)($a1)
/* 1FD0 */ jalr   $t9
/* 1FD4 */ nop
/* 1FD8 */ lw     $gp, 0x30($sp)
/* 1FDC */ lw     $v0, 0x3C($sp)
.L1FE0:
/* 1FE0 */ lb     $t2, 0x33A($s1)
/* 1FE4 */ beql   $t2, $zero, .L1FFC
/* 1FE8 */ or     $v0, $zero, $zero
/* 1FEC */ lbu    $t4, 0x12($v0)
/* 1FF0 */ ori    $t5, $t4, 0x40
/* 1FF4 */ sb     $t5, 0x12($v0)
/* 1FF8 */ or     $v0, $zero, $zero
.L1FFC:
/* 1FFC */ lw     $ra, 0x34($sp)
/* 2000 */ lw     $s0, 0x28($sp)
/* 2004 */ lw     $s1, 0x2C($sp)
/* 2008 */ jr     $ra
/* 200C */ addiu  $sp, $sp, 0x48

# movement 5, animation 0: drops the egg (message 0x11/0x10), hit sounds, step 1 again
glabel DBstealerworm_stateHit
/* 2010 */ lui    $gp, 0x0
/* 2014 */ ori    $gp, $gp, 0x0
/* 2018 */ nop
/* 201C */ addiu  $sp, $sp, -0x40
/* 2020 */ sw     $s0, 0x24($sp)
/* 2024 */ or     $s0, $a1, $zero
/* 2028 */ sw     $ra, 0x2C($sp)
/* 202C */ sw     $gp, 0x28($sp)
/* 2030 */ sw     $a0, 0x40($sp)
/* 2034 */ sw     $a2, 0x48($sp)
/* 2038 */ lw     $t6, 0x40($sp)
/* 203C */ lw     $a0, 0x40($sp)
/* 2040 */ lw     $t7, 0xB8($t6)
/* 2044 */ sw     $t7, 0x38($sp)
/* 2048 */ lb     $v1, 0x272($s0)
/* 204C */ beqz   $v1, .L2074
/* 2050 */ nop
/* 2054 */ lw     $t9, GOT_objSetAnim($gp)
/* 2058 */ or     $a1, $zero, $zero
/* 205C */ addiu  $a2, $zero, 0x0
/* 2060 */ jalr   $t9
/* 2064 */ or     $a3, $zero, $zero
/* 2068 */ lw     $gp, 0x28($sp)
/* 206C */ sb     $zero, 0x33A($s0)
/* 2070 */ lb     $v1, 0x272($s0)
.L2074:
/* 2074 */ beqz   $v1, .L2228
/* 2078 */ lw     $t8, 0x38($sp)
/* 207C */ lw     $v1, 0x3F4($t8)
/* 2080 */ addiu  $a1, $zero, 0x11
/* 2084 */ lw     $a0, 0x14($v1)
/* 2088 */ beqz   $a0, .L20D4
/* 208C */ nop
/* 2090 */ lw     $t9, GOT_objSendMessage($gp)
/* 2094 */ lw     $a2, 0x40($sp)
/* 2098 */ addiu  $a3, $zero, 0x10
/* 209C */ jalr   $t9
/* 20A0 */ sw     $v1, 0x34($sp)
/* 20A4 */ lw     $gp, 0x28($sp)
/* 20A8 */ lw     $v1, 0x34($sp)
/* 20AC */ addiu  $a1, $zero, 0x26
/* 20B0 */ lw     $t9, GOT_objAddObjectType($gp)
/* 20B4 */ lw     $a0, 0x14($v1)
/* 20B8 */ jalr   $t9
/* 20BC */ nop
/* 20C0 */ lw     $v1, 0x34($sp)
/* 20C4 */ lw     $gp, 0x28($sp)
/* 20C8 */ addiu  $t9, $zero, 0x1
/* 20CC */ sw     $zero, 0x14($v1)
/* 20D0 */ sb     $t9, 0x18($v1)
.L20D4:
/* 20D4 */ lw     $t9, GOT_objGetPlayer($gp)
/* 20D8 */ jalr   $t9
/* 20DC */ nop
/* 20E0 */ lw     $a0, 0xC8($v0)
/* 20E4 */ lw     $gp, 0x28($sp)
/* 20E8 */ lw     $t0, 0x68($a0)
/* 20EC */ lw     $t1, 0x0($t0)
/* 20F0 */ lw     $t9, 0x44($t1)
/* 20F4 */ jalr   $t9
/* 20F8 */ nop
/* 20FC */ beqz   $v0, .L2168
/* 2100 */ lw     $gp, 0x28($sp)
/* 2104 */ lw     $t9, GOT_mathRnd($gp)
/* 2108 */ addiu  $a0, $zero, 0x3
/* 210C */ addiu  $a1, $zero, 0x4
/* 2110 */ jalr   $t9
/* 2114 */ nop
/* 2118 */ lw     $gp, 0x28($sp)
/* 211C */ sll    $t2, $v0, 2
/* 2120 */ lw     $a0, 0x40($sp)
/* 2124 */ lw     $t3, GOT_data($gp)
/* 2128 */ lw     $t5, GOT_gDLL_amsfx($gp)
/* 212C */ addiu  $a2, $zero, 0x7F
/* 2130 */ addiu  $t3, $t3, %lo(data_2C)
/* 2134 */ addu   $t4, $t2, $t3
/* 2138 */ lhu    $a1, 0x2($t4)
/* 213C */ lw     $t5, 0x0($t5)
/* 2140 */ sw     $zero, 0x18($sp)
/* 2144 */ sw     $zero, 0x14($sp)
/* 2148 */ sw     $zero, 0x10($sp)
/* 214C */ lw     $t6, 0x0($t5)
/* 2150 */ or     $a3, $zero, $zero
/* 2154 */ lw     $t9, 0xC($t6)  # gDLL_amsfx[2]
/* 2158 */ jalr   $t9
/* 215C */ nop
/* 2160 */ b      .L21C8
/* 2164 */ lw     $gp, 0x28($sp)
.L2168:
/* 2168 */ lw     $t9, GOT_mathRnd($gp)
/* 216C */ or     $a0, $zero, $zero
/* 2170 */ addiu  $a1, $zero, 0x2
/* 2174 */ jalr   $t9
/* 2178 */ nop
/* 217C */ lw     $gp, 0x28($sp)
/* 2180 */ sll    $t7, $v0, 2
/* 2184 */ lw     $a0, 0x40($sp)
/* 2188 */ lw     $t8, GOT_data($gp)
/* 218C */ lw     $t1, GOT_gDLL_amsfx($gp)
/* 2190 */ addiu  $a2, $zero, 0x7F
/* 2194 */ addiu  $t8, $t8, %lo(data_2C)
/* 2198 */ addu   $t0, $t7, $t8
/* 219C */ lhu    $a1, 0x2($t0)
/* 21A0 */ lw     $t1, 0x0($t1)
/* 21A4 */ sw     $zero, 0x18($sp)
/* 21A8 */ sw     $zero, 0x14($sp)
/* 21AC */ sw     $zero, 0x10($sp)
/* 21B0 */ lw     $t2, 0x0($t1)
/* 21B4 */ or     $a3, $zero, $zero
/* 21B8 */ lw     $t9, 0xC($t2)  # gDLL_amsfx[2]
/* 21BC */ jalr   $t9
/* 21C0 */ nop
/* 21C4 */ lw     $gp, 0x28($sp)
.L21C8:
/* 21C8 */ lw     $t9, GOT_mathRnd($gp)
/* 21CC */ or     $a0, $zero, $zero
/* 21D0 */ addiu  $a1, $zero, 0x1
/* 21D4 */ jalr   $t9
/* 21D8 */ nop
/* 21DC */ lw     $gp, 0x28($sp)
/* 21E0 */ sll    $t3, $v0, 2
/* 21E4 */ lw     $a0, 0x40($sp)
/* 21E8 */ lw     $t4, GOT_data($gp)
/* 21EC */ lw     $t6, GOT_gDLL_amsfx($gp)
/* 21F0 */ addiu  $a2, $zero, 0x7F
/* 21F4 */ addiu  $t4, $t4, %lo(data_0)
/* 21F8 */ addu   $t5, $t3, $t4
/* 21FC */ lhu    $a1, 0x2($t5)
/* 2200 */ lw     $t6, 0x0($t6)
/* 2204 */ sw     $zero, 0x18($sp)
/* 2208 */ sw     $zero, 0x14($sp)
/* 220C */ sw     $zero, 0x10($sp)
/* 2210 */ lw     $t7, 0x0($t6)
/* 2214 */ or     $a3, $zero, $zero
/* 2218 */ lw     $t9, 0xC($t7)  # gDLL_amsfx[2]
/* 221C */ jalr   $t9
/* 2220 */ nop
/* 2224 */ lw     $gp, 0x28($sp)
.L2228:
/* 2228 */ lw     $at, GOT_ro($gp)
/* 222C */ lb     $t0, 0x33A($s0)
/* 2230 */ mtc1   $zero, $f18
/* 2234 */ addiu  $t8, $zero, 0x10
/* 2238 */ sb     $t8, 0x341($s0)
/* 223C */ lwc1   $f16, %lo(ro_2F0)($at)
/* 2240 */ swc1   $f18, 0x278($s0)
/* 2244 */ beqz   $t0, .L2260
/* 2248 */ swc1   $f16, 0x298($s0)
/* 224C */ lw     $t1, 0x38($sp)
/* 2250 */ lw     $v1, 0x3F4($t1)
/* 2254 */ lbu    $t3, 0x12($v1)
/* 2258 */ ori    $t4, $t3, 0x40
/* 225C */ sb     $t4, 0x12($v1)
.L2260:
/* 2260 */ or     $v0, $zero, $zero
/* 2264 */ lw     $ra, 0x2C($sp)
/* 2268 */ lw     $s0, 0x24($sp)
/* 226C */ addiu  $sp, $sp, 0x40
/* 2270 */ jr     $ra
/* 2274 */ nop

# movement 6, animation 1: hits off, fades out, then sets bits 0x39E off and 0x39C on
glabel DBstealerworm_stateDie
/* 2278 */ lui    $gp, 0x0
/* 227C */ ori    $gp, $gp, 0x0
/* 2280 */ nop
/* 2284 */ addiu  $sp, $sp, -0x40
/* 2288 */ sw     $s1, 0x2C($sp)
/* 228C */ sw     $s0, 0x28($sp)
/* 2290 */ or     $s0, $a0, $zero
/* 2294 */ or     $s1, $a1, $zero
/* 2298 */ sw     $ra, 0x34($sp)
/* 229C */ sw     $gp, 0x30($sp)
/* 22A0 */ sw     $a2, 0x48($sp)
/* 22A4 */ lw     $t6, 0xB8($s0)
/* 22A8 */ addiu  $t7, $zero, 0x11
/* 22AC */ sw     $t6, 0x3C($sp)
/* 22B0 */ lb     $v0, 0x272($s1)
/* 22B4 */ sb     $t7, 0x341($s1)
/* 22B8 */ beqz   $v0, .L2370
/* 22BC */ nop
/* 22C0 */ mtc1   $zero, $f0
/* 22C4 */ sw     $zero, 0x2C8($s1)
/* 22C8 */ sb     $zero, 0x25B($s1)
/* 22CC */ sb     $zero, 0x33D($s1)
/* 22D0 */ swc1   $f0, 0x27C($s1)
/* 22D4 */ swc1   $f0, 0x278($s1)
/* 22D8 */ lbu    $t8, 0xAF($s0)
/* 22DC */ lw     $t0, GOT_gDLL_objfsa($gp)
/* 22E0 */ or     $a0, $s0, $zero
/* 22E4 */ ori    $t9, $t8, 0x8
/* 22E8 */ sb     $t9, 0xAF($s0)
/* 22EC */ lw     $t0, 0x0($t0)
/* 22F0 */ sw     $zero, 0x10($sp)
/* 22F4 */ or     $a1, $s1, $zero
/* 22F8 */ lw     $t1, 0x0($t0)
/* 22FC */ addiu  $a2, $zero, 0x3C
/* 2300 */ addiu  $a3, $zero, 0xA
/* 2304 */ lw     $t9, 0x58($t1)  # gDLL_objfsa[21]
/* 2308 */ jalr   $t9
/* 230C */ nop
/* 2310 */ lw     $gp, 0x30($sp)
/* 2314 */ sw     $zero, 0x10($sp)
/* 2318 */ sw     $zero, 0x14($sp)
/* 231C */ lw     $t2, GOT_gDLL_amsfx($gp)
/* 2320 */ sw     $zero, 0x18($sp)
/* 2324 */ or     $a0, $s0, $zero
/* 2328 */ lw     $t2, 0x0($t2)
/* 232C */ addiu  $a1, $zero, 0x57
/* 2330 */ addiu  $a2, $zero, 0x7F
/* 2334 */ lw     $t3, 0x0($t2)
/* 2338 */ or     $a3, $zero, $zero
/* 233C */ lw     $t9, 0xC($t3)  # gDLL_amsfx[2]
/* 2340 */ jalr   $t9
/* 2344 */ nop
/* 2348 */ lw     $gp, 0x30($sp)
/* 234C */ or     $a0, $s0, $zero
/* 2350 */ lw     $t9, GOT_objHitsOff($gp)
/* 2354 */ jalr   $t9
/* 2358 */ nop
/* 235C */ lw     $t4, 0x3C($sp)
/* 2360 */ lw     $gp, 0x30($sp)
/* 2364 */ lw     $v1, 0x3F4($t4)
/* 2368 */ sw     $zero, 0x14($v1)
/* 236C */ lb     $v0, 0x272($s1)
.L2370:
/* 2370 */ beqz   $v0, .L2394
/* 2374 */ or     $a0, $s0, $zero
/* 2378 */ lw     $t9, GOT_objSetAnim($gp)
/* 237C */ addiu  $a1, $zero, 0x1
/* 2380 */ addiu  $a2, $zero, 0x0
/* 2384 */ jalr   $t9
/* 2388 */ or     $a3, $zero, $zero
/* 238C */ lw     $gp, 0x30($sp)
/* 2390 */ sb     $zero, 0x33A($s1)
.L2394:
/* 2394 */ lw     $at, GOT_ro($gp)
/* 2398 */ lwc1   $f4, %lo(ro_2F4)($at)
/* 239C */ lui    $at, 0x4F80
/* 23A0 */ swc1   $f4, 0x298($s1)
/* 23A4 */ lbu    $t5, 0x36($s0)
/* 23A8 */ mtc1   $t5, $f6
/* 23AC */ bgez   $t5, .L23C0
/* 23B0 */ cvt.s.w $f0, $f6
/* 23B4 */ mtc1   $at, $f8
/* 23B8 */ nop
/* 23BC */ add.s  $f0, $f0, $f8
.L23C0:
/* 23C0 */ lw     $at, GOT_D_8008C958($gp)
/* 23C4 */ lwc1   $f2, 0x0($at)
/* 23C8 */ c.le.s $f2, $f0
/* 23CC */ nop
/* 23D0 */ bc1fl  .L246C
/* 23D4 */ sb     $zero, 0x36($s0)
/* 23D8 */ sub.s  $f10, $f0, $f2
/* 23DC */ addiu  $t7, $zero, 0x1
/* 23E0 */ lui    $at, 0x4F00
/* 23E4 */ cfc1   $t6, $31
/* 23E8 */ ctc1   $t7, $31
/* 23EC */ nop
/* 23F0 */ cvt.w.s $f16, $f10
/* 23F4 */ cfc1   $t7, $31
/* 23F8 */ nop
/* 23FC */ andi   $t7, $t7, 0x78
/* 2400 */ beql   $t7, $zero, .L2450
/* 2404 */ mfc1   $t7, $f16
/* 2408 */ mtc1   $at, $f16
/* 240C */ addiu  $t7, $zero, 0x1
/* 2410 */ sub.s  $f16, $f10, $f16
/* 2414 */ ctc1   $t7, $31
/* 2418 */ nop
/* 241C */ cvt.w.s $f16, $f16
/* 2420 */ cfc1   $t7, $31
/* 2424 */ nop
/* 2428 */ andi   $t7, $t7, 0x78
/* 242C */ bnez   $t7, .L2444
/* 2430 */ nop
/* 2434 */ mfc1   $t7, $f16
/* 2438 */ lui    $at, 0x8000
/* 243C */ b      .L245C
/* 2440 */ or     $t7, $t7, $at
.L2444:
/* 2444 */ b      .L245C
/* 2448 */ addiu  $t7, $zero, -0x1
/* 244C */ mfc1   $t7, $f16
.L2450:
/* 2450 */ nop
/* 2454 */ bltz   $t7, .L2444
/* 2458 */ nop
.L245C:
/* 245C */ ctc1   $t6, $31
/* 2460 */ b      .L246C
/* 2464 */ sb     $t7, 0x36($s0)
/* 2468 */ sb     $zero, 0x36($s0)
.L246C:
/* 246C */ lb     $t8, 0x33A($s1)
/* 2470 */ beqz   $t8, .L2534
/* 2474 */ nop
/* 2478 */ lbu    $t0, 0x36($s0)
/* 247C */ lw     $t1, 0x3C($sp)
/* 2480 */ bnez   $t0, .L2534
/* 2484 */ nop
/* 2488 */ lw     $v1, 0x3F4($t1)
/* 248C */ mtc1   $zero, $f18
/* 2490 */ lui    $at, 0x3F80
/* 2494 */ lwc1   $f4, 0x0($v1)
/* 2498 */ c.eq.s $f18, $f4
/* 249C */ nop
/* 24A0 */ bc1f   .L2534
/* 24A4 */ nop
/* 24A8 */ mtc1   $at, $f6
/* 24AC */ or     $a1, $zero, $zero
/* 24B0 */ swc1   $f6, 0x0($v1)
/* 24B4 */ lw     $t9, GOT_bitTableSet($gp)
/* 24B8 */ lw     $t2, 0x3C($sp)
/* 24BC */ jalr   $t9
/* 24C0 */ lh     $a0, 0x39E($t2)
/* 24C4 */ lw     $gp, 0x30($sp)
/* 24C8 */ lw     $t3, 0x3C($sp)
/* 24CC */ addiu  $a1, $zero, 0x1
/* 24D0 */ lw     $t9, GOT_bitTableSet($gp)
/* 24D4 */ lh     $a0, 0x39C($t3)
/* 24D8 */ jalr   $t9
/* 24DC */ nop
/* 24E0 */ lw     $gp, 0x30($sp)
/* 24E4 */ or     $a0, $s0, $zero
/* 24E8 */ addiu  $a1, $zero, 0x8
/* 24EC */ lw     $t9, GOT_objSetAnim($gp)
/* 24F0 */ addiu  $a2, $zero, 0x0
/* 24F4 */ or     $a3, $zero, $zero
/* 24F8 */ jalr   $t9
/* 24FC */ nop
/* 2500 */ lw     $gp, 0x30($sp)
/* 2504 */ lw     $t9, 0x3C($sp)
/* 2508 */ or     $a0, $s0, $zero
/* 250C */ lw     $t4, GOT_gDLL_objfsa($gp)
/* 2510 */ sh     $zero, 0x3B6($t9)
/* 2514 */ or     $a1, $s1, $zero
/* 2518 */ lw     $t4, 0x0($t4)
/* 251C */ or     $a2, $zero, $zero
/* 2520 */ lw     $t5, 0x0($t4)
/* 2524 */ lw     $t9, 0x14($t5)  # gDLL_objfsa[4]
/* 2528 */ jalr   $t9
/* 252C */ nop
/* 2530 */ lw     $gp, 0x30($sp)
.L2534:
/* 2534 */ lw     $t7, GOT_gDLL_objfsa($gp)
/* 2538 */ lw     $t6, GOT_data($gp)
/* 253C */ or     $a0, $s0, $zero
/* 2540 */ lw     $t7, 0x0($t7)
/* 2544 */ addiu  $t6, $t6, %lo(data_0)
/* 2548 */ sw     $t6, 0x10($sp)
/* 254C */ lw     $t8, 0x0($t7)
/* 2550 */ or     $a1, $s1, $zero
/* 2554 */ or     $a2, $zero, $zero
/* 2558 */ lw     $t9, 0x34($t8)  # gDLL_objfsa[12]
/* 255C */ addiu  $a3, $zero, 0x2
/* 2560 */ jalr   $t9
/* 2564 */ nop
/* 2568 */ lw     $gp, 0x30($sp)
/* 256C */ or     $a0, $s0, $zero
/* 2570 */ or     $a1, $s1, $zero
/* 2574 */ lw     $t1, GOT_gDLL_objfsa($gp)
/* 2578 */ lw     $t0, GOT_data($gp)
/* 257C */ addiu  $a2, $zero, 0x7
/* 2580 */ lw     $t1, 0x0($t1)
/* 2584 */ addiu  $t0, $t0, %lo(data_1C)
/* 2588 */ sw     $t0, 0x10($sp)
/* 258C */ lw     $t2, 0x0($t1)
/* 2590 */ or     $a3, $zero, $zero
/* 2594 */ lw     $t9, 0x34($t2)  # gDLL_objfsa[12]
/* 2598 */ jalr   $t9
/* 259C */ nop
/* 25A0 */ lw     $gp, 0x30($sp)
/* 25A4 */ or     $v0, $zero, $zero
/* 25A8 */ lw     $ra, 0x34($sp)
/* 25AC */ lw     $s0, 0x28($sp)
/* 25B0 */ lw     $s1, 0x2C($sp)
/* 25B4 */ jr     $ra
/* 25B8 */ addiu  $sp, $sp, 0x40

# movement 7, animation 0xF or 0x11 with an egg: to the target, avoiding others
glabel DBstealerworm_stateCrawl
/* 25BC */ lui    $gp, 0x0
/* 25C0 */ ori    $gp, $gp, 0x0
/* 25C4 */ nop
/* 25C8 */ addiu  $sp, $sp, -0x38
/* 25CC */ sw     $s0, 0x1C($sp)
/* 25D0 */ or     $s0, $a1, $zero
/* 25D4 */ sw     $ra, 0x24($sp)
/* 25D8 */ sw     $gp, 0x20($sp)
/* 25DC */ sw     $a0, 0x38($sp)
/* 25E0 */ sw     $a2, 0x40($sp)
/* 25E4 */ lw     $t6, 0x38($sp)
/* 25E8 */ lw     $t7, 0xB8($t6)
/* 25EC */ sw     $t7, 0x34($sp)
/* 25F0 */ lw     $v1, 0x3F4($t7)
/* 25F4 */ lbu    $t8, 0x10($v1)
/* 25F8 */ lbu    $t0, 0x11($v1)
/* 25FC */ ori    $t9, $t8, 0x2
/* 2600 */ andi   $t1, $t0, 0xFFFB
/* 2604 */ sb     $t9, 0x10($v1)
/* 2608 */ sb     $t1, 0x11($v1)
/* 260C */ lb     $t2, 0x272($s0)
/* 2610 */ beqz   $t2, .L2648
/* 2614 */ nop
/* 2618 */ lw     $t9, GOT_objHitsOn($gp)
/* 261C */ lw     $a0, 0x38($sp)
/* 2620 */ sw     $v1, 0x30($sp)
/* 2624 */ jalr   $t9
/* 2628 */ nop
/* 262C */ lw     $gp, 0x20($sp)
/* 2630 */ lw     $a0, 0x38($sp)
/* 2634 */ lw     $t9, GOT_objClearAttack($gp)
/* 2638 */ jalr   $t9
/* 263C */ nop
/* 2640 */ lw     $gp, 0x20($sp)
/* 2644 */ lw     $v1, 0x30($sp)
.L2648:
/* 2648 */ lw     $t9, GOT_hitAddExtraObject($gp)
/* 264C */ lw     $a0, 0x38($sp)
/* 2650 */ sw     $v1, 0x30($sp)
/* 2654 */ jalr   $t9
/* 2658 */ nop
/* 265C */ lw     $gp, 0x20($sp)
/* 2660 */ lw     $v1, 0x30($sp)
/* 2664 */ lw     $at, GOT_ro($gp)
/* 2668 */ lwc1   $f4, %lo(ro_2F8)($at)
/* 266C */ swc1   $f4, 0x298($s0)
/* 2670 */ lw     $t3, 0x14($v1)
/* 2674 */ bnel   $t3, $zero, .L26B8
/* 2678 */ lb     $t5, 0x272($s0)
/* 267C */ lb     $t4, 0x272($s0)
/* 2680 */ lw     $a0, 0x38($sp)
/* 2684 */ addiu  $a1, $zero, 0xF
/* 2688 */ beql   $t4, $zero, .L26F8
/* 268C */ addiu  $t6, $zero, 0x1F
/* 2690 */ lw     $t9, GOT_objSetAnim($gp)
/* 2694 */ addiu  $a2, $zero, 0x0
/* 2698 */ or     $a3, $zero, $zero
/* 269C */ jalr   $t9
/* 26A0 */ sw     $v1, 0x30($sp)
/* 26A4 */ lw     $gp, 0x20($sp)
/* 26A8 */ lw     $v1, 0x30($sp)
/* 26AC */ b      .L26F4
/* 26B0 */ sb     $zero, 0x33A($s0)
/* 26B4 */ lb     $t5, 0x272($s0)
.L26B8:
/* 26B8 */ lw     $a0, 0x38($sp)
/* 26BC */ addiu  $a1, $zero, 0x11
/* 26C0 */ beqz   $t5, .L26E8
/* 26C4 */ nop
/* 26C8 */ lw     $t9, GOT_objSetAnim($gp)
/* 26CC */ addiu  $a2, $zero, 0x0
/* 26D0 */ or     $a3, $zero, $zero
/* 26D4 */ jalr   $t9
/* 26D8 */ sw     $v1, 0x30($sp)
/* 26DC */ lw     $gp, 0x20($sp)
/* 26E0 */ lw     $v1, 0x30($sp)
/* 26E4 */ sb     $zero, 0x33A($s0)
.L26E8:
/* 26E8 */ lw     $at, GOT_ro($gp)
/* 26EC */ lwc1   $f6, %lo(ro_2FC)($at)
/* 26F0 */ swc1   $f6, 0x298($s0)
.L26F4:
/* 26F4 */ addiu  $t6, $zero, 0x1F
.L26F8:
/* 26F8 */ sb     $t6, 0x341($s0)
/* 26FC */ lw     $t7, 0x34($sp)
/* 2700 */ lui    $at, 0x4F80
/* 2704 */ lbu    $t8, 0x3B8($t7)
/* 2708 */ mtc1   $t8, $f8
/* 270C */ bgez   $t8, .L2720
/* 2710 */ cvt.s.w $f10, $f8
/* 2714 */ mtc1   $at, $f16
/* 2718 */ nop
/* 271C */ add.s  $f10, $f10, $f16
.L2720:
/* 2720 */ lui    $at, 0x4220
/* 2724 */ mtc1   $at, $f18
/* 2728 */ lw     $at, GOT_ro($gp)
/* 272C */ lw     $t9, GOT_text($gp)
/* 2730 */ div.s  $f0, $f10, $f18
/* 2734 */ lwc1   $f4, %lo(ro_300)($at)
/* 2738 */ lw     $a1, 0x2C8($s0)
/* 273C */ addiu  $t9, $t9, %lo(DBstealerworm_moveToTarget)
/* 2740 */ sw     $v1, 0x30($sp)
/* 2744 */ lw     $a0, 0x38($sp)
/* 2748 */ lui    $a2, 0x40E0
/* 274C */ swc1   $f4, 0x10($sp)
/* 2750 */ mfc1   $a3, $f0
/* 2754 */ jalr   $t9
/* 2758 */ swc1   $f0, 0x2C($sp)
/* 275C */ lw     $gp, 0x20($sp)
/* 2760 */ beqz   $v0, .L2780
/* 2764 */ lw     $v1, 0x30($sp)
/* 2768 */ lbu    $t0, 0x12($v1)
/* 276C */ lbu    $t2, 0x18($v1)
/* 2770 */ ori    $t1, $t0, 0x40
/* 2774 */ addiu  $t3, $t2, 0x1
/* 2778 */ sb     $t1, 0x12($v1)
/* 277C */ sb     $t3, 0x18($v1)
.L2780:
/* 2780 */ lbu    $t4, 0x18($v1)
/* 2784 */ lw     $t6, GOT_data($gp)
/* 2788 */ lw     $t9, GOT_objIsInGroup($gp)
/* 278C */ sll    $t5, $t4, 1
/* 2790 */ addiu  $t6, $t6, %lo(data_E4)
/* 2794 */ addu   $t7, $t5, $t6
/* 2798 */ lh     $a1, 0x0($t7)
/* 279C */ lw     $a0, 0x2C8($s0)
/* 27A0 */ jalr   $t9
/* 27A4 */ sw     $v1, 0x30($sp)
/* 27A8 */ lw     $gp, 0x20($sp)
/* 27AC */ bnez   $v0, .L27C0
/* 27B0 */ lw     $v1, 0x30($sp)
/* 27B4 */ lbu    $t9, 0x12($v1)
/* 27B8 */ ori    $t0, $t9, 0x40
/* 27BC */ sb     $t0, 0x12($v1)
.L27C0:
/* 27C0 */ lw     $t9, GOT_text($gp)
/* 27C4 */ lw     $a1, GOT_data($gp)
/* 27C8 */ lw     $a2, GOT_data($gp)
/* 27CC */ lwc1   $f6, 0x2C($sp)
/* 27D0 */ addiu  $t9, $t9, %lo(DBstealerworm_avoidObjects)
/* 27D4 */ lw     $a0, 0x38($sp)
/* 27D8 */ addiu  $a3, $zero, 0x3
/* 27DC */ sw     $v1, 0x30($sp)
/* 27E0 */ addiu  $a1, $a1, %lo(data_B4)
/* 27E4 */ addiu  $a2, $a2, %lo(data_C0)
/* 27E8 */ jalr   $t9
/* 27EC */ swc1   $f6, 0x10($sp)
/* 27F0 */ lw     $v1, 0x30($sp)
/* 27F4 */ lw     $gp, 0x20($sp)
/* 27F8 */ lw     $t1, 0x10($v1)
/* 27FC */ sll    $t3, $t1, 17
/* 2800 */ bgezl  $t3, .L282C
/* 2804 */ lw     $t4, 0x14($v1)
/* 2808 */ lw     $t9, GOT_text($gp)
/* 280C */ lw     $a0, 0x38($sp)
/* 2810 */ or     $a1, $zero, $zero
/* 2814 */ addiu  $t9, $t9, %lo(DBstealerworm_bendBody)
/* 2818 */ jalr   $t9
/* 281C */ or     $a2, $zero, $zero
/* 2820 */ b      .L28F4
/* 2824 */ lw     $gp, 0x20($sp)
/* 2828 */ lw     $t4, 0x14($v1)
.L282C:
/* 282C */ bnez   $t4, .L28F4
/* 2830 */ nop
/* 2834 */ lw     $at, GOT_ro($gp)
/* 2838 */ lwc1   $f8, 0x278($s0)
/* 283C */ lwc1   $f4, 0x27C($s0)
/* 2840 */ lwc1   $f0, %lo(ro_304)($at)
/* 2844 */ mul.s  $f16, $f8, $f0
/* 2848 */ nop
/* 284C */ mul.s  $f6, $f4, $f0
/* 2850 */ neg.s  $f10, $f16
/* 2854 */ trunc.w.s $f18, $f10
/* 2858 */ neg.s  $f8, $f6
/* 285C */ mfc1   $a1, $f18
/* 2860 */ trunc.w.s $f16, $f8
/* 2864 */ sll    $t6, $a1, 16
/* 2868 */ sra    $a1, $t6, 16
/* 286C */ mfc1   $a2, $f16
/* 2870 */ slti   $at, $a1, -0x500
/* 2874 */ sll    $t9, $a2, 16
/* 2878 */ beqz   $at, .L2888
/* 287C */ sra    $a2, $t9, 16
/* 2880 */ b      .L28A8
/* 2884 */ addiu  $a1, $zero, -0x500
.L2888:
/* 2888 */ slti   $at, $a1, 0x501
/* 288C */ bnez   $at, .L289C
/* 2890 */ or     $v0, $a1, $zero
/* 2894 */ b      .L289C
/* 2898 */ addiu  $v0, $zero, 0x500
.L289C:
/* 289C */ sll    $a1, $v0, 16
/* 28A0 */ sra    $t1, $a1, 16
/* 28A4 */ or     $a1, $t1, $zero
.L28A8:
/* 28A8 */ slti   $at, $a2, -0x500
/* 28AC */ beql   $at, $zero, .L28C0
/* 28B0 */ slti   $at, $a2, 0x501
/* 28B4 */ b      .L28DC
/* 28B8 */ addiu  $a2, $zero, -0x500
/* 28BC */ slti   $at, $a2, 0x501
.L28C0:
/* 28C0 */ bnez   $at, .L28D0
/* 28C4 */ or     $v0, $a2, $zero
/* 28C8 */ b      .L28D0
/* 28CC */ addiu  $v0, $zero, 0x500
.L28D0:
/* 28D0 */ sll    $a2, $v0, 16
/* 28D4 */ sra    $t2, $a2, 16
/* 28D8 */ or     $a2, $t2, $zero
.L28DC:
/* 28DC */ lw     $t9, GOT_text($gp)
/* 28E0 */ lw     $a0, 0x38($sp)
/* 28E4 */ addiu  $t9, $t9, %lo(DBstealerworm_bendBody)
/* 28E8 */ jalr   $t9
/* 28EC */ nop
/* 28F0 */ lw     $gp, 0x20($sp)
.L28F4:
/* 28F4 */ lw     $t9, GOT_objCalcAnimSpeed($gp)
/* 28F8 */ lw     $a0, 0x38($sp)
/* 28FC */ lw     $a1, 0x278($s0)
/* 2900 */ jalr   $t9
/* 2904 */ addiu  $a2, $s0, 0x298
/* 2908 */ lw     $gp, 0x20($sp)
/* 290C */ or     $v0, $zero, $zero
/* 2910 */ lw     $ra, 0x24($sp)
/* 2914 */ lw     $s0, 0x1C($sp)
/* 2918 */ addiu  $sp, $sp, 0x38
/* 291C */ jr     $ra
/* 2920 */ nop

# movement 8, animation 0x10: message 0x12 to the egg, takes it out of group 0x26
glabel DBstealerworm_statePickUpEgg
/* 2924 */ lui    $gp, 0x0
/* 2928 */ ori    $gp, $gp, 0x0
/* 292C */ nop
/* 2930 */ addiu  $sp, $sp, -0x28
/* 2934 */ sw     $s1, 0x1C($sp)
/* 2938 */ or     $s1, $a1, $zero
/* 293C */ sw     $ra, 0x24($sp)
/* 2940 */ sw     $gp, 0x20($sp)
/* 2944 */ sw     $s0, 0x18($sp)
/* 2948 */ sw     $a0, 0x28($sp)
/* 294C */ sw     $a2, 0x30($sp)
/* 2950 */ lw     $t6, 0x28($sp)
/* 2954 */ mtc1   $zero, $f0
/* 2958 */ lw     $v0, 0xB8($t6)
/* 295C */ swc1   $f0, 0x278($s1)
/* 2960 */ swc1   $f0, 0x27C($s1)
/* 2964 */ lw     $s0, 0x3F4($v0)
/* 2968 */ lbu    $t7, 0x11($s0)
/* 296C */ ori    $t8, $t7, 0x4
/* 2970 */ sb     $t8, 0x11($s0)
/* 2974 */ lw     $t9, 0x308($s1)
/* 2978 */ andi   $t0, $t9, 0x200
/* 297C */ beql   $t0, $zero, .L29C8
/* 2980 */ lb     $t3, 0x272($s1)
/* 2984 */ lw     $a0, 0x2C8($s1)
/* 2988 */ addiu  $a1, $zero, 0x11
/* 298C */ addiu  $a3, $zero, 0x12
/* 2990 */ sw     $a0, 0x14($s0)
/* 2994 */ lw     $t9, GOT_objSendMessage($gp)
/* 2998 */ lw     $a2, 0x28($sp)
/* 299C */ jalr   $t9
/* 29A0 */ nop
/* 29A4 */ lw     $gp, 0x20($sp)
/* 29A8 */ lw     $a0, 0x14($s0)
/* 29AC */ addiu  $a1, $zero, 0x26
/* 29B0 */ lw     $t9, GOT_objFreeObjectType($gp)
/* 29B4 */ jalr   $t9
/* 29B8 */ nop
/* 29BC */ mtc1   $zero, $f0
/* 29C0 */ lw     $gp, 0x20($sp)
/* 29C4 */ lb     $t3, 0x272($s1)
.L29C8:
/* 29C8 */ addiu  $t2, $zero, 0x12
/* 29CC */ sb     $t2, 0x341($s1)
/* 29D0 */ beqz   $t3, .L29F4
/* 29D4 */ lw     $a0, 0x28($sp)
/* 29D8 */ lw     $t9, GOT_objSetAnim($gp)
/* 29DC */ mfc1   $a2, $f0
/* 29E0 */ addiu  $a1, $zero, 0x10
/* 29E4 */ jalr   $t9
/* 29E8 */ or     $a3, $zero, $zero
/* 29EC */ lw     $gp, 0x20($sp)
/* 29F0 */ sb     $zero, 0x33A($s1)
.L29F4:
/* 29F4 */ lb     $t4, 0x33A($s1)
/* 29F8 */ or     $v0, $zero, $zero
/* 29FC */ beqz   $t4, .L2A1C
/* 2A00 */ nop
/* 2A04 */ lbu    $t6, 0x12($s0)
/* 2A08 */ lbu    $t8, 0x18($s0)
/* 2A0C */ ori    $t7, $t6, 0x40
/* 2A10 */ addiu  $t9, $t8, 0x1
/* 2A14 */ sb     $t7, 0x12($s0)
/* 2A18 */ sb     $t9, 0x18($s0)
.L2A1C:
/* 2A1C */ lw     $ra, 0x24($sp)
/* 2A20 */ lw     $s0, 0x18($sp)
/* 2A24 */ lw     $s1, 0x1C($sp)
/* 2A28 */ jr     $ra
/* 2A2C */ addiu  $sp, $sp, 0x28

# movement 9, animation 0x12: message 0x11 to the egg, egg back in group 0x26
glabel DBstealerworm_stateThrowEgg
/* 2A30 */ lui    $gp, 0x0
/* 2A34 */ ori    $gp, $gp, 0x0
/* 2A38 */ nop
/* 2A3C */ addiu  $sp, $sp, -0x28
/* 2A40 */ sw     $s1, 0x1C($sp)
/* 2A44 */ or     $s1, $a1, $zero
/* 2A48 */ sw     $ra, 0x24($sp)
/* 2A4C */ sw     $gp, 0x20($sp)
/* 2A50 */ sw     $s0, 0x18($sp)
/* 2A54 */ sw     $a0, 0x28($sp)
/* 2A58 */ sw     $a2, 0x30($sp)
/* 2A5C */ lw     $t6, 0x28($sp)
/* 2A60 */ mtc1   $zero, $f0
/* 2A64 */ addiu  $a1, $zero, 0x11
/* 2A68 */ lw     $v0, 0xB8($t6)
/* 2A6C */ swc1   $f0, 0x278($s1)
/* 2A70 */ swc1   $f0, 0x27C($s1)
/* 2A74 */ lw     $s0, 0x3F4($v0)
/* 2A78 */ lbu    $t7, 0x11($s0)
/* 2A7C */ ori    $t8, $t7, 0x4
/* 2A80 */ sb     $t8, 0x11($s0)
/* 2A84 */ lw     $t9, 0x308($s1)
/* 2A88 */ andi   $t0, $t9, 0x200
/* 2A8C */ beql   $t0, $zero, .L2AD0
/* 2A90 */ lb     $t2, 0x272($s1)
/* 2A94 */ lw     $t9, GOT_objSendMessage($gp)
/* 2A98 */ lw     $a0, 0x14($s0)
/* 2A9C */ lw     $a2, 0x28($sp)
/* 2AA0 */ jalr   $t9
/* 2AA4 */ addiu  $a3, $zero, 0x11
/* 2AA8 */ lw     $gp, 0x20($sp)
/* 2AAC */ lw     $a0, 0x14($s0)
/* 2AB0 */ addiu  $a1, $zero, 0x26
/* 2AB4 */ lw     $t9, GOT_objAddObjectType($gp)
/* 2AB8 */ jalr   $t9
/* 2ABC */ nop
/* 2AC0 */ lw     $gp, 0x20($sp)
/* 2AC4 */ mtc1   $zero, $f0
/* 2AC8 */ sw     $zero, 0x14($s0)
/* 2ACC */ lb     $t2, 0x272($s1)
.L2AD0:
/* 2AD0 */ addiu  $t1, $zero, 0x11
/* 2AD4 */ sb     $t1, 0x341($s1)
/* 2AD8 */ beqz   $t2, .L2AFC
/* 2ADC */ lw     $a0, 0x28($sp)
/* 2AE0 */ lw     $t9, GOT_objSetAnim($gp)
/* 2AE4 */ mfc1   $a2, $f0
/* 2AE8 */ addiu  $a1, $zero, 0x12
/* 2AEC */ jalr   $t9
/* 2AF0 */ or     $a3, $zero, $zero
/* 2AF4 */ lw     $gp, 0x20($sp)
/* 2AF8 */ sb     $zero, 0x33A($s1)
.L2AFC:
/* 2AFC */ lb     $t3, 0x33A($s1)
/* 2B00 */ or     $v0, $zero, $zero
/* 2B04 */ beqz   $t3, .L2B24
/* 2B08 */ nop
/* 2B0C */ lbu    $t5, 0x12($s0)
/* 2B10 */ lbu    $t7, 0x18($s0)
/* 2B14 */ ori    $t6, $t5, 0x40
/* 2B18 */ addiu  $t8, $t7, 0x1
/* 2B1C */ sb     $t6, 0x12($s0)
/* 2B20 */ sb     $t8, 0x18($s0)
.L2B24:
/* 2B24 */ lw     $ra, 0x24($sp)
/* 2B28 */ lw     $s0, 0x18($sp)
/* 2B2C */ lw     $s1, 0x1C($sp)
/* 2B30 */ jr     $ra
/* 2B34 */ addiu  $sp, $sp, 0x28

# logic 0: with a target goes to logic 5
glabel DBstealerworm_logicStart
/* 2B38 */ lui    $gp, 0x0
/* 2B3C */ ori    $gp, $gp, 0x0
/* 2B40 */ nop
/* 2B44 */ sw     $a0, 0x0($sp)
/* 2B48 */ sw     $a2, 0x8($sp)
/* 2B4C */ lw     $t6, 0x2C8($a1)
/* 2B50 */ lb     $v0, 0x273($a1)
/* 2B54 */ beql   $t6, $zero, .L2B90
/* 2B58 */ or     $v0, $zero, $zero
/* 2B5C */ beql   $v0, $zero, .L2B7C
/* 2B60 */ lb     $t7, 0x33A($a1)
/* 2B64 */ mtc1   $zero, $f0
/* 2B68 */ addiu  $v0, $zero, 0x6
/* 2B6C */ swc1   $f0, 0x27C($a1)
/* 2B70 */ jr     $ra
/* 2B74 */ swc1   $f0, 0x278($a1)
/* 2B78 */ lb     $t7, 0x33A($a1)
.L2B7C:
/* 2B7C */ beql   $t7, $zero, .L2B90
/* 2B80 */ or     $v0, $zero, $zero
/* 2B84 */ jr     $ra
/* 2B88 */ addiu  $v0, $zero, 0x6
/* 2B8C */ or     $v0, $zero, $zero
.L2B90:
/* 2B90 */ jr     $ra
/* 2B94 */ nop

# logic 1: dies (2) without lives, else back to 5 when the animation is over; raises 0x1C by 170
glabel DBstealerworm_logicHit
/* 2B98 */ lui    $gp, 0x0
/* 2B9C */ ori    $gp, $gp, 0x0
/* 2BA0 */ nop
/* 2BA4 */ sw     $a2, 0x8($sp)
/* 2BA8 */ lb     $t6, 0x348($a1)
/* 2BAC */ lw     $v1, 0xB8($a0)
/* 2BB0 */ bgtzl  $t6, .L2BC4
/* 2BB4 */ lb     $t7, 0x33A($a1)
/* 2BB8 */ jr     $ra
/* 2BBC */ addiu  $v0, $zero, 0x3
/* 2BC0 */ lb     $t7, 0x33A($a1)
.L2BC4:
/* 2BC4 */ or     $v0, $zero, $zero
/* 2BC8 */ beqz   $t7, .L2BF0
/* 2BCC */ nop
/* 2BD0 */ lw     $a0, 0x3F4($v1)
/* 2BD4 */ lui    $at, 0x432A
/* 2BD8 */ mtc1   $at, $f6
/* 2BDC */ lwc1   $f4, 0x1C($a0)
/* 2BE0 */ addiu  $v0, $zero, 0x6
/* 2BE4 */ add.s  $f8, $f4, $f6
/* 2BE8 */ jr     $ra
/* 2BEC */ swc1   $f8, 0x1C($a0)
.L2BF0:
/* 2BF0 */ jr     $ra
/* 2BF4 */ nop

# logic 2: movement 6, then tells all it is dead; deletes itself without placement
glabel DBstealerworm_logicDie
/* 2BF8 */ lui    $gp, 0x0
/* 2BFC */ ori    $gp, $gp, 0x0
/* 2C00 */ nop
/* 2C04 */ addiu  $sp, $sp, -0x30
/* 2C08 */ sw     $s0, 0x1C($sp)
/* 2C0C */ or     $s0, $a0, $zero
/* 2C10 */ sw     $ra, 0x24($sp)
/* 2C14 */ sw     $gp, 0x20($sp)
/* 2C18 */ sw     $a2, 0x38($sp)
/* 2C1C */ lb     $v0, 0x273($a1)
/* 2C20 */ lw     $v1, 0xB8($s0)
/* 2C24 */ beql   $v0, $zero, .L2C78
/* 2C28 */ lb     $t8, 0x33A($a1)
/* 2C2C */ mtc1   $zero, $f0
/* 2C30 */ lw     $v0, 0x3F4($v1)
/* 2C34 */ lw     $t6, GOT_gDLL_objfsa($gp)
/* 2C38 */ or     $a0, $s0, $zero
/* 2C3C */ swc1   $f0, 0x8($v0)
/* 2C40 */ swc1   $f0, 0xC($v0)
/* 2C44 */ swc1   $f0, 0x0($v0)
/* 2C48 */ lw     $t6, 0x0($t6)
/* 2C4C */ sw     $v0, 0x28($sp)
/* 2C50 */ addiu  $a2, $zero, 0x6
/* 2C54 */ lw     $t7, 0x0($t6)
/* 2C58 */ lw     $t9, 0x14($t7)  # gDLL_objfsa[4]
/* 2C5C */ jalr   $t9
/* 2C60 */ nop
/* 2C64 */ lw     $v0, 0x28($sp)
/* 2C68 */ lw     $gp, 0x20($sp)
/* 2C6C */ b      .L2CC8
/* 2C70 */ sb     $zero, 0x18($v0)
/* 2C74 */ lb     $t8, 0x33A($a1)
.L2C78:
/* 2C78 */ addiu  $a1, $zero, 0x3
/* 2C7C */ or     $a0, $zero, $zero
/* 2C80 */ beql   $t8, $zero, .L2CCC
/* 2C84 */ or     $v0, $zero, $zero
/* 2C88 */ lw     $t9, GOT_objSendMessageToAll($gp)
/* 2C8C */ or     $a2, $s0, $zero
/* 2C90 */ lui    $a3, 0xE
/* 2C94 */ jalr   $t9
/* 2C98 */ sw     $s0, 0x10($sp)
/* 2C9C */ lw     $t0, 0x4C($s0)
/* 2CA0 */ lw     $gp, 0x20($sp)
/* 2CA4 */ bnez   $t0, .L2CC0
/* 2CA8 */ nop
/* 2CAC */ lw     $t9, GOT_objFreeObject($gp)
/* 2CB0 */ or     $a0, $s0, $zero
/* 2CB4 */ jalr   $t9
/* 2CB8 */ nop
/* 2CBC */ lw     $gp, 0x20($sp)
.L2CC0:
/* 2CC0 */ b      .L2CCC
/* 2CC4 */ addiu  $v0, $zero, 0x4
.L2CC8:
/* 2CC8 */ or     $v0, $zero, $zero
.L2CCC:
/* 2CCC */ lw     $ra, 0x24($sp)
/* 2CD0 */ lw     $s0, 0x1C($sp)
/* 2CD4 */ addiu  $sp, $sp, 0x30
/* 2CD8 */ jr     $ra
/* 2CDC */ nop

# logic 3: drops its item
glabel DBstealerworm_logicDead
/* 2CE0 */ lui    $gp, 0x0
/* 2CE4 */ ori    $gp, $gp, 0x0
/* 2CE8 */ nop
/* 2CEC */ addiu  $sp, $sp, -0x20
/* 2CF0 */ sw     $ra, 0x1C($sp)
/* 2CF4 */ sw     $gp, 0x18($sp)
/* 2CF8 */ sw     $a2, 0x28($sp)
/* 2CFC */ lb     $v0, 0x273($a1)
/* 2D00 */ lw     $v1, 0xB8($a0)
/* 2D04 */ beql   $v0, $zero, .L2D38
/* 2D08 */ or     $v0, $zero, $zero
/* 2D0C */ lw     $t6, GOT_gDLL_baddiecontrol($gp)
/* 2D10 */ lh     $a1, 0x3E0($v1)
/* 2D14 */ addiu  $a2, $zero, -0x1
/* 2D18 */ lw     $t6, 0x0($t6)
/* 2D1C */ or     $a3, $zero, $zero
/* 2D20 */ lw     $t7, 0x0($t6)
/* 2D24 */ lw     $t9, 0x4C($t7)  # gDLL_baddiecontrol[18]
/* 2D28 */ jalr   $t9
/* 2D2C */ nop
/* 2D30 */ lw     $gp, 0x18($sp)
/* 2D34 */ or     $v0, $zero, $zero
.L2D38:
/* 2D38 */ lw     $ra, 0x1C($sp)
/* 2D3C */ addiu  $sp, $sp, 0x20
/* 2D40 */ jr     $ra
/* 2D44 */ nop

# logic 4: movement 1, resets the timers
glabel DBstealerworm_logicDigIn
/* 2D48 */ lui    $gp, 0x0
/* 2D4C */ ori    $gp, $gp, 0x0
/* 2D50 */ nop
/* 2D54 */ addiu  $sp, $sp, -0x28
/* 2D58 */ sw     $ra, 0x1C($sp)
/* 2D5C */ sw     $gp, 0x18($sp)
/* 2D60 */ sw     $a2, 0x30($sp)
/* 2D64 */ lb     $v0, 0x273($a1)
/* 2D68 */ lw     $v1, 0xB8($a0)
/* 2D6C */ beql   $v0, $zero, .L2DB4
/* 2D70 */ or     $v0, $zero, $zero
/* 2D74 */ lw     $t6, GOT_gDLL_objfsa($gp)
/* 2D78 */ sw     $v1, 0x24($sp)
/* 2D7C */ addiu  $a2, $zero, 0x1
/* 2D80 */ lw     $t6, 0x0($t6)
/* 2D84 */ lw     $t7, 0x0($t6)
/* 2D88 */ lw     $t9, 0x14($t7)  # gDLL_objfsa[4]
/* 2D8C */ jalr   $t9
/* 2D90 */ nop
/* 2D94 */ lw     $v1, 0x24($sp)
/* 2D98 */ mtc1   $zero, $f0
/* 2D9C */ lw     $gp, 0x18($sp)
/* 2DA0 */ lw     $v0, 0x3F4($v1)
/* 2DA4 */ swc1   $f0, 0x8($v0)
/* 2DA8 */ swc1   $f0, 0xC($v0)
/* 2DAC */ swc1   $f0, 0x0($v0)
/* 2DB0 */ or     $v0, $zero, $zero
.L2DB4:
/* 2DB4 */ lw     $ra, 0x1C($sp)
/* 2DB8 */ addiu  $sp, $sp, 0x28
/* 2DBC */ jr     $ra
/* 2DC0 */ nop

# logic 5: steps appear, crawl to egg, pick up, crawl to group 0x20, throw, dig in; or attacks
glabel DBstealerworm_logicStealEgg
/* 2DC4 */ lui    $gp, 0x0
/* 2DC8 */ ori    $gp, $gp, 0x0
/* 2DCC */ nop
/* 2DD0 */ addiu  $sp, $sp, -0x48
/* 2DD4 */ sw     $s1, 0x1C($sp)
/* 2DD8 */ sw     $s0, 0x18($sp)
/* 2DDC */ or     $s0, $a0, $zero
/* 2DE0 */ or     $s1, $a1, $zero
/* 2DE4 */ sw     $ra, 0x24($sp)
/* 2DE8 */ sw     $gp, 0x20($sp)
/* 2DEC */ sw     $a2, 0x50($sp)
/* 2DF0 */ lw     $at, GOT_ro($gp)
/* 2DF4 */ lw     $a3, 0xB8($s0)
/* 2DF8 */ lw     $a2, 0x4C($s0)
/* 2DFC */ lwc1   $f4, %lo(ro_308)($at)
/* 2E00 */ swc1   $f4, 0x38($sp)
/* 2E04 */ lb     $v0, 0x273($s1)
/* 2E08 */ lw     $v1, 0x3F4($a3)
/* 2E0C */ bnel   $v0, $zero, .L2E28
/* 2E10 */ lbu    $t9, 0x11($v1)
/* 2E14 */ lw     $t6, 0x10($v1)
/* 2E18 */ sll    $t8, $t6, 17
/* 2E1C */ bgezl  $t8, .L2F08
/* 2E20 */ lb     $t2, 0x33A($s1)
/* 2E24 */ lbu    $t9, 0x11($v1)
.L2E28:
/* 2E28 */ lbu    $t1, 0x12($v1)
/* 2E2C */ lbu    $a3, 0x18($v1)
/* 2E30 */ andi   $t0, $t9, 0xFFFB
/* 2E34 */ andi   $t2, $t1, 0xFFBF
/* 2E38 */ sb     $t0, 0x11($v1)
/* 2E3C */ bnez   $a3, .L2E60
/* 2E40 */ sb     $t2, 0x12($v1)
/* 2E44 */ lwc1   $f6, 0x8($a2)
/* 2E48 */ swc1   $f6, 0xC($s0)
/* 2E4C */ lwc1   $f8, 0xC($a2)
/* 2E50 */ swc1   $f8, 0x10($s0)
/* 2E54 */ lwc1   $f10, 0x10($a2)
/* 2E58 */ swc1   $f10, 0x14($s0)
/* 2E5C */ lbu    $a3, 0x18($v1)
.L2E60:
/* 2E60 */ lw     $t4, GOT_data($gp)
/* 2E64 */ sll    $t3, $a3, 1
/* 2E68 */ addiu  $t4, $t4, %lo(data_E4)
/* 2E6C */ addu   $t5, $t3, $t4
/* 2E70 */ lh     $a0, 0x0($t5)
/* 2E74 */ beql   $a0, $zero, .L2EA4
/* 2E78 */ lw     $t6, 0x2C8($s1)
/* 2E7C */ lw     $t9, GOT_objGetNearestType($gp)
/* 2E80 */ or     $a1, $s0, $zero
/* 2E84 */ addiu  $a2, $sp, 0x38
/* 2E88 */ jalr   $t9
/* 2E8C */ sw     $v1, 0x40($sp)
/* 2E90 */ lw     $v1, 0x40($sp)
/* 2E94 */ lw     $gp, 0x20($sp)
/* 2E98 */ sw     $v0, 0x2C8($s1)
/* 2E9C */ lbu    $a3, 0x18($v1)
/* 2EA0 */ lw     $t6, 0x2C8($s1)
.L2EA4:
/* 2EA4 */ beql   $t6, $zero, .L2EF4
/* 2EA8 */ sltiu  $at, $a3, 0x6
/* 2EAC */ lw     $t8, GOT_data($gp)
/* 2EB0 */ lw     $t0, GOT_gDLL_objfsa($gp)
/* 2EB4 */ sll    $t7, $a3, 2
/* 2EB8 */ addiu  $t8, $t8, %lo(data_CC)
/* 2EBC */ lw     $t0, 0x0($t0)
/* 2EC0 */ addu   $t9, $t7, $t8
/* 2EC4 */ lw     $a2, 0x0($t9)
/* 2EC8 */ sw     $v1, 0x40($sp)
/* 2ECC */ lw     $t1, 0x0($t0)
/* 2ED0 */ or     $a0, $s0, $zero
/* 2ED4 */ or     $a1, $s1, $zero
/* 2ED8 */ lw     $t9, 0x14($t1)  # gDLL_objfsa[4]
/* 2EDC */ jalr   $t9
/* 2EE0 */ nop
/* 2EE4 */ lw     $v1, 0x40($sp)
/* 2EE8 */ lw     $gp, 0x20($sp)
/* 2EEC */ lbu    $a3, 0x18($v1)
/* 2EF0 */ sltiu  $at, $a3, 0x6
.L2EF4:
/* 2EF4 */ bnel   $at, $zero, .L2FE8
/* 2EF8 */ or     $v0, $zero, $zero
/* 2EFC */ b      .L2FE4
/* 2F00 */ sb     $zero, 0x18($v1)
/* 2F04 */ lb     $t2, 0x33A($s1)
.L2F08:
/* 2F08 */ beql   $t2, $zero, .L2FE8
/* 2F0C */ or     $v0, $zero, $zero
/* 2F10 */ lw     $t3, 0x14($v1)
/* 2F14 */ lui    $at, 0x42C8
/* 2F18 */ bnel   $t3, $zero, .L2FE8
/* 2F1C */ or     $v0, $zero, $zero
/* 2F20 */ mtc1   $at, $f2
/* 2F24 */ lwc1   $f0, 0x1C($v1)
/* 2F28 */ lui    $at, 0x4348
/* 2F2C */ or     $a0, $s0, $zero
/* 2F30 */ c.lt.s $f2, $f0
/* 2F34 */ addiu  $a2, $zero, 0x2
/* 2F38 */ addiu  $a3, $sp, 0x38
/* 2F3C */ bc1fl  .L2FE8
/* 2F40 */ or     $v0, $zero, $zero
/* 2F44 */ sub.s  $f16, $f0, $f2
/* 2F48 */ lw     $t9, GOT_text($gp)
/* 2F4C */ mtc1   $at, $f18
/* 2F50 */ lw     $a1, GOT_data($gp)
/* 2F54 */ swc1   $f16, 0x1C($v1)
/* 2F58 */ addiu  $t9, $t9, %lo(DBstealerworm_findNearestInGroups)
/* 2F5C */ swc1   $f18, 0x38($sp)
/* 2F60 */ jalr   $t9
/* 2F64 */ addiu  $a1, $a1, %lo(data_B4)
/* 2F68 */ lw     $gp, 0x20($sp)
/* 2F6C */ beqz   $v0, .L2FE4
/* 2F70 */ sw     $v0, 0x2C8($s1)
/* 2F74 */ lui    $at, 0x4248
/* 2F78 */ mtc1   $at, $f6
/* 2F7C */ lwc1   $f4, 0x38($sp)
/* 2F80 */ c.lt.s $f4, $f6
/* 2F84 */ nop
/* 2F88 */ bc1f   .L2FBC
/* 2F8C */ nop
/* 2F90 */ lw     $t4, GOT_gDLL_objfsa($gp)
/* 2F94 */ or     $a0, $s0, $zero
/* 2F98 */ or     $a1, $s1, $zero
/* 2F9C */ lw     $t4, 0x0($t4)
/* 2FA0 */ addiu  $a2, $zero, 0x2
/* 2FA4 */ lw     $t5, 0x0($t4)
/* 2FA8 */ lw     $t9, 0x14($t5)  # gDLL_objfsa[4]
/* 2FAC */ jalr   $t9
/* 2FB0 */ nop
/* 2FB4 */ b      .L2FE4
/* 2FB8 */ lw     $gp, 0x20($sp)
.L2FBC:
/* 2FBC */ lw     $t6, GOT_gDLL_objfsa($gp)
/* 2FC0 */ or     $a0, $s0, $zero
/* 2FC4 */ or     $a1, $s1, $zero
/* 2FC8 */ lw     $t6, 0x0($t6)
/* 2FCC */ addiu  $a2, $zero, 0x4
/* 2FD0 */ lw     $t7, 0x0($t6)
/* 2FD4 */ lw     $t9, 0x14($t7)  # gDLL_objfsa[4]
/* 2FD8 */ jalr   $t9
/* 2FDC */ nop
/* 2FE0 */ lw     $gp, 0x20($sp)
.L2FE4:
/* 2FE4 */ or     $v0, $zero, $zero
.L2FE8:
/* 2FE8 */ lw     $ra, 0x24($sp)
/* 2FEC */ lw     $s0, 0x18($sp)
/* 2FF0 */ lw     $s1, 0x1C($sp)
/* 2FF4 */ jr     $ra
/* 2FF8 */ addiu  $sp, $sp, 0x48
/* 2FFC */ nop

dll_rodata
ro_0:
    .asciz "BADDIE:SnowWorm Unknown message [%d]\n"
    .balign 4
    .asciz " Fireing Projectile at Player "
    .balign 4
    .asciz " Error : main_fdt is zero \n"
    .balign 4
    .asciz " WARNING AVOIDANCE FAILED: Obj Intersection \n"
    .balign 4
ro_94:
    .asciz " Avoid Scale %f \n"
    .balign 4
    .asciz "New State [%s]\n"
    .balign 4
    .asciz "popOutOfGround"
    .balign 4
    .asciz "New State [%s]\n"
    .balign 4
    .asciz "burstIntoGround"
    .balign 4
    .asciz "New State [%s]\n"
    .balign 4
    .asciz "biteAttack"
    .balign 4
    .asciz "New State [%s]\n"
    .balign 4
    .asciz "standStill"
    .balign 4
    .asciz "New State [%s]\n"
    .balign 4
    .asciz "standAndSpit"
    .balign 4
    .asciz "New State [%s]\n"
    .balign 4
    .asciz "hitFightMain"
    .balign 4
    .asciz "New State [%s]\n"
    .balign 4
    .asciz "fight_die"
    .balign 4
    .asciz "New State [%s]\n"
    .balign 4
    .asciz "run to object"
    .balign 4
    .asciz " LOCK is Not of Given Type"
    .balign 4
    .asciz "New State [%s]\n"
    .balign 4
    .asciz "pick up egg object"
    .balign 4
    .asciz "New State [%s]\n"
    .balign 4
    .asciz "throw egg object"
    .balign 4
    .asciz "New AI State [%s]\n"
    .balign 4
    .asciz "aiTop"
    .balign 4
    .asciz "New AI State [%s]\n"
    .balign 4
    .asciz "aiIveBeenHit"
    .balign 4
    .asciz "New AI State [%s]\n"
    .balign 4
    .asciz "aiIamDying"
    .balign 4
    .asciz "New AI State [%s]\n"
    .balign 4
    .asciz "aiIamDead"
    .balign 4
    .asciz "New AI State [%s]\n"
    .balign 4
    .asciz "aiDormant"
    .balign 4
    .asciz "New AI State [%s]\n"
    .balign 4
    .asciz "aiL2_MainEngageControl"
    .balign 4
ro_2CC:
    .word 0x461C4000  # 10000f
ro_2D0:
    .word 0x461C4000  # 10000f
ro_2D4:
    .word 0x3C449BA6  # 0.012f
ro_2D8:
    .word 0x3F333333  # 0.7f
ro_2DC:
    .word 0x3C23D70A  # 0.01f
ro_2E0:
    .word 0x469C4000  # 20000f
ro_2E4:
    .word 0x3BA3D70A  # 0.005f
ro_2E8:
    .word 0x3C23D70A  # 0.01f
ro_2EC:
    .word 0x3C23D70A  # 0.01f
ro_2F0:
    .word 0x3C75C28F  # 0.015f
ro_2F4:
    .word 0x3C03126F  # 0.008f
ro_2F8:
    .word 0x3C23D70A  # 0.01f
ro_2FC:
    .word 0x3C9374BC  # 0.018f
ro_300:
    .word 0x3E4CCCCD  # 0.2f
ro_304:
    .word 0x451E7000  # 2535f
ro_308:
    .word 0x44BB8000  # 1500f
    .word 0x00000000

dll_data
data_0:
    .word 0x000005FF
    .word 0x0000061B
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
data_9C:
    .word 0xFFFFFFFF
    .word 0xFFFFFFFF
    .word 0xFFFFFFFF
    .word 0xFFFFFFFF
    .word 0xFFFFFFFF
    .word 0xFFFFFF00
data_B4:
    .word 0x00000000
    .word 0x00000001
    .word 0x00000004
data_C0:
    .word 0x40000000  # 2f
    .word 0x40800000  # 4f
    .word 0x3FC00000  # 1.5f
data_CC:
    .word 0x00000000
    .word 0x00000007
    .word 0x00000008
    .word 0x00000007
    .word 0x00000009
    .word 0x00000001
data_E4:
    .word 0x00260026
    .word 0x00000020
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x3F800000  # 1f
data_110:
    .word 0x02060167
    .word 0x01650206
data_118:
    .word 0x02060167
    .word 0x01650206

dll_bss
bss_0: .space 0x28
bss_28: .space 0x18
bss_40: .space 0x8
bss_48: .space 0x4
bss_4C: .space 0x4
bss_50: .space 0x4
bss_54: .space 0xC
