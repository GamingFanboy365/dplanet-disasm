# DLL 228 (id 0x8013): Caictua (objects: Caictua)
# text 0x1D00, rodata 0x40, data 0xA0, bss 0x40
.include "dll.inc"

dll_header 9, 1, 1
dll_ctor   Caictua_ctor
dll_dtor   Caictua_dtor
dll_export Caictua_setup  # 0
dll_export Caictua_control  # 1
dll_export Caictua_update  # 2
dll_export Caictua_print  # 3
dll_export Caictua_free  # 4
dll_export Caictua_getModelFlags  # 5
dll_export Caictua_getStateSize  # 6
dll_export Caictua_getMoveState  # 7
dll_export Caictua_receiveOrder  # 8
dll_header_end

dll_got
got_import gDLL_baddiecontrol, 0x10
got_import bzero, 0x14
got_import mathRnd, 0x18
got_import objSetAnim, 0x1C
got_import objHitsOff, 0x20
got_import gDLL_animseq, 0x24
got_import gDLL_newday, 0x28
got_import objDrawModel, 0x2C
got_import objGetAttachPoint, 0x30
got_import objFreeObjectType, 0x34
got_import objFreeObject, 0x38
got_import objGetPlayer, 0x3C
got_import sqrtf, 0x40
got_import gDLL_partfx, 0x44
got_import arctan2f, 0x48
got_import D_8008C958, 0x4C
got_import gDLL_objfsa, 0x50
got_import objNewPlacement, 0x54
got_import objSetupObject, 0x58
got_import cosTable, 0x5C
got_import sinTable, 0x60
got_import objGetList, 0x64
got_import objHitsOn, 0x68
got_import objSetAttack, 0x6C
got_import hitAddExtraObject, 0x70
got_import D_8008C950, 0x74
got_import voxWorldToCell, 0x78
got_import voxLineOfSight, 0x7C
got_import gDLL_amsfx, 0x80
got_import bitTableSet, 0x84
got_import objSendMessageToAll, 0x88
dll_gp_relocs
    .word Caictua_initStates
    .word Caictua_ctor
    .word Caictua_setup
    .word Caictua_control
    .word Caictua_print
    .word Caictua_free
    .word Caictua_updateCommon
    .word Caictua_calcTurnStep
    .word Caictua_calcLaunchAngle
    .word Caictua_updateFight
    .word Caictua_lookForTarget
    .word Caictua_shootSpines
    .word Caictua_wakeOthers
    .word Caictua_moveStateAim
    .word Caictua_moveStateShoot
    .word Caictua_moveStateHurt
    .word Caictua_moveStateDie
    .word Caictua_stateStart
    .word Caictua_stateDie
    .word Caictua_stateDead
    .word Caictua_stateCalm
    .word Caictua_stateFight
dll_data_relocs
dll_got_end

dll_text

# same code as WallCrawler_initStates: fills the tables of 4 move states and 6 logic states
glabel Caictua_initStates
/* 0000 */ lui    $gp, 0x0
/* 0004 */ ori    $gp, $gp, 0x0
/* 0008 */ nop
/* 000C */ lw     $v0, GOT_bss($gp)
/* 0010 */ lw     $v1, GOT_bss($gp)
/* 0014 */ addiu  $v0, $v0, %lo(bss_18)
/* 0018 */ addiu  $v1, $v1, %lo(bss_28)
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
/* 0044 */ addiu  $t6, $t6, %lo(Caictua_moveStateAim)
/* 0048 */ addiu  $t7, $t7, %lo(Caictua_moveStateShoot)
/* 004C */ addiu  $t8, $t8, %lo(Caictua_moveStateHurt)
/* 0050 */ addiu  $t9, $t9, %lo(Caictua_moveStateDie)
/* 0054 */ addiu  $t0, $t0, %lo(Caictua_stateStart)
/* 0058 */ addiu  $t1, $t1, %lo(Caictua_stateHurt)
/* 005C */ addiu  $t2, $t2, %lo(Caictua_stateDie)
/* 0060 */ addiu  $t3, $t3, %lo(Caictua_stateDead)
/* 0064 */ addiu  $t4, $t4, %lo(Caictua_stateCalm)
/* 0068 */ addiu  $t5, $t5, %lo(Caictua_stateFight)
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

glabel Caictua_ctor
/* 009C */ lui    $gp, 0x0
/* 00A0 */ ori    $gp, $gp, 0x0
/* 00A4 */ nop
/* 00A8 */ addiu  $sp, $sp, -0x20
/* 00AC */ sw     $ra, 0x1C($sp)
/* 00B0 */ sw     $gp, 0x18($sp)
/* 00B4 */ sw     $a0, 0x20($sp)
/* 00B8 */ lw     $t9, GOT_text($gp)
/* 00BC */ addiu  $t9, $t9, %lo(Caictua_initStates)
/* 00C0 */ jalr   $t9
/* 00C4 */ nop
/* 00C8 */ lw     $gp, 0x18($sp)
/* 00CC */ lw     $ra, 0x1C($sp)
/* 00D0 */ addiu  $sp, $sp, 0x20
/* 00D4 */ jr     $ra
/* 00D8 */ nop

glabel Caictua_dtor
/* 00DC */ sw     $a0, 0x0($sp)
/* 00E0 */ jr     $ra
/* 00E4 */ nop

# export 0
glabel Caictua_setup
/* 00E8 */ lui    $gp, 0x0
/* 00EC */ ori    $gp, $gp, 0x0
/* 00F0 */ nop
/* 00F4 */ addiu  $sp, $sp, -0x38
/* 00F8 */ sw     $s2, 0x2C($sp)
/* 00FC */ or     $s2, $a0, $zero
/* 0100 */ sw     $ra, 0x34($sp)
/* 0104 */ sw     $gp, 0x30($sp)
/* 0108 */ sw     $s1, 0x28($sp)
/* 010C */ sw     $s0, 0x24($sp)
/* 0110 */ lw     $s1, 0xB8($s2)
/* 0114 */ beqz   $a2, .L120
/* 0118 */ addiu  $v0, $zero, 0x2
/* 011C */ addiu  $v0, $zero, 0x3
.L120:
/* 0120 */ lbu    $t6, 0x2B($a1)
/* 0124 */ addiu  $t0, $zero, 0x6
/* 0128 */ addiu  $t1, $zero, 0x100
/* 012C */ andi   $t7, $t6, 0x20
/* 0130 */ bnez   $t7, .L140
/* 0134 */ lui    $at, 0x41A0
/* 0138 */ ori    $t8, $v0, 0x8
/* 013C */ andi   $v0, $t8, 0xFF
.L140:
/* 0140 */ lw     $t2, GOT_gDLL_baddiecontrol($gp)
/* 0144 */ mtc1   $at, $f4
/* 0148 */ sw     $t0, 0x10($sp)
/* 014C */ lw     $t2, 0x0($t2)
/* 0150 */ sw     $t1, 0x14($sp)
/* 0154 */ sw     $v0, 0x18($sp)
/* 0158 */ sw     $a1, 0x3C($sp)
/* 015C */ swc1   $f4, 0x1C($sp)
/* 0160 */ lw     $t3, 0x0($t2)
/* 0164 */ or     $a0, $s2, $zero
/* 0168 */ or     $a2, $s1, $zero
/* 016C */ lw     $t9, 0x58($t3)  # gDLL_baddiecontrol[21]
/* 0170 */ addiu  $a3, $zero, 0x4
/* 0174 */ jalr   $t9
/* 0178 */ nop
/* 017C */ lw     $gp, 0x30($sp)
/* 0180 */ sw     $zero, 0xBC($s2)
/* 0184 */ lw     $s0, 0x3F4($s1)
/* 0188 */ lw     $t9, GOT_bzero($gp)
/* 018C */ addiu  $a1, $zero, 0x44
/* 0190 */ or     $a0, $s0, $zero
/* 0194 */ jalr   $t9
/* 0198 */ nop
/* 019C */ lw     $t4, 0x3C($sp)
/* 01A0 */ lui    $at, 0x4270
/* 01A4 */ mtc1   $at, $f10
/* 01A8 */ lh     $t5, 0x2C($t4)
/* 01AC */ lw     $gp, 0x30($sp)
/* 01B0 */ addiu  $a0, $zero, 0xA
/* 01B4 */ mtc1   $t5, $f6
/* 01B8 */ addiu  $a1, $zero, 0x12C
/* 01BC */ cvt.s.w $f8, $f6
/* 01C0 */ mul.s  $f16, $f8, $f10
/* 01C4 */ swc1   $f16, 0x4($s0)
/* 01C8 */ lw     $t9, GOT_mathRnd($gp)
/* 01CC */ jalr   $t9
/* 01D0 */ nop
/* 01D4 */ mtc1   $v0, $f18
/* 01D8 */ lw     $gp, 0x30($sp)
/* 01DC */ sh     $zero, 0x10($s0)
/* 01E0 */ cvt.s.w $f4, $f18
/* 01E4 */ sh     $zero, 0x12($s0)
/* 01E8 */ or     $a0, $s2, $zero
/* 01EC */ or     $a1, $zero, $zero
/* 01F0 */ addiu  $a2, $zero, 0x0
/* 01F4 */ or     $a3, $zero, $zero
/* 01F8 */ swc1   $f4, 0x8($s0)
/* 01FC */ lw     $t9, GOT_objSetAnim($gp)
/* 0200 */ jalr   $t9
/* 0204 */ nop
/* 0208 */ lw     $gp, 0x30($sp)
/* 020C */ sh     $zero, 0x26C($s1)
/* 0210 */ sh     $zero, 0x268($s1)
/* 0214 */ sb     $zero, 0x25B($s1)
/* 0218 */ lw     $t9, GOT_objHitsOff($gp)
/* 021C */ or     $a0, $s2, $zero
/* 0220 */ jalr   $t9
/* 0224 */ nop
/* 0228 */ lw     $gp, 0x30($sp)
/* 022C */ lw     $ra, 0x34($sp)
/* 0230 */ lw     $s0, 0x24($sp)
/* 0234 */ lw     $s1, 0x28($sp)
/* 0238 */ lw     $s2, 0x2C($sp)
/* 023C */ jr     $ra
/* 0240 */ addiu  $sp, $sp, 0x38

# export 1
glabel Caictua_control
/* 0244 */ lui    $gp, 0x0
/* 0248 */ ori    $gp, $gp, 0x0
/* 024C */ nop
/* 0250 */ addiu  $sp, $sp, -0x38
/* 0254 */ sw     $s1, 0x18($sp)
/* 0258 */ or     $s1, $a0, $zero
/* 025C */ sw     $ra, 0x24($sp)
/* 0260 */ sw     $gp, 0x20($sp)
/* 0264 */ sw     $s2, 0x1C($sp)
/* 0268 */ sw     $s0, 0x14($sp)
/* 026C */ lw     $t6, 0xDC($s1)
/* 0270 */ lw     $s0, 0xB8($s1)
/* 0274 */ lw     $s2, 0x4C($s1)
/* 0278 */ bnel   $t6, $zero, .L428
/* 027C */ lw     $ra, 0x24($sp)
/* 0280 */ lw     $t7, 0xE0($s1)
/* 0284 */ bnez   $t7, .L2D8
/* 0288 */ nop
/* 028C */ lwc1   $f4, 0x8($s2)
/* 0290 */ lw     $t8, GOT_gDLL_animseq($gp)
/* 0294 */ or     $a1, $s1, $zero
/* 0298 */ swc1   $f4, 0xC($s1)
/* 029C */ lwc1   $f6, 0xC($s2)
/* 02A0 */ addiu  $a2, $zero, -0x1
/* 02A4 */ swc1   $f6, 0x10($s1)
/* 02A8 */ lwc1   $f8, 0x10($s2)
/* 02AC */ swc1   $f8, 0x14($s1)
/* 02B0 */ lw     $t8, 0x0($t8)
/* 02B4 */ lb     $a0, 0x2E($s2)
/* 02B8 */ lw     $t9, 0x0($t8)
/* 02BC */ lw     $t9, 0x48($t9)  # gDLL_animseq[17]
/* 02C0 */ jalr   $t9
/* 02C4 */ nop
/* 02C8 */ lw     $gp, 0x20($sp)
/* 02CC */ addiu  $t0, $zero, 0x1
/* 02D0 */ b      .L424
/* 02D4 */ sw     $t0, 0xE0($s1)
.L2D8:
/* 02D8 */ lw     $t1, GOT_gDLL_baddiecontrol($gp)
/* 02DC */ or     $a0, $s1, $zero
/* 02E0 */ or     $a1, $s0, $zero
/* 02E4 */ lw     $t1, 0x0($t1)
/* 02E8 */ or     $a2, $zero, $zero
/* 02EC */ lw     $t2, 0x0($t1)
/* 02F0 */ lw     $t9, 0x30($t2)  # gDLL_baddiecontrol[11]
/* 02F4 */ jalr   $t9
/* 02F8 */ nop
/* 02FC */ bnez   $v0, .L30C
/* 0300 */ lw     $gp, 0x20($sp)
/* 0304 */ b      .L424
/* 0308 */ sh     $zero, 0x3B6($s0)
.L30C:
/* 030C */ lbu    $t3, 0x3B0($s0)
/* 0310 */ andi   $t4, $t3, 0x10
/* 0314 */ beqz   $t4, .L348
/* 0318 */ nop
/* 031C */ lw     $t5, GOT_gDLL_newday($gp)
/* 0320 */ addiu  $a0, $sp, 0x28
/* 0324 */ lw     $t5, 0x0($t5)
/* 0328 */ lw     $t6, 0x0($t5)
/* 032C */ lw     $t9, 0x24($t6)  # gDLL_newday[8]
/* 0330 */ jalr   $t9
/* 0334 */ nop
/* 0338 */ bnez   $v0, .L348
/* 033C */ lw     $gp, 0x20($sp)
/* 0340 */ b      .L424
/* 0344 */ sh     $zero, 0x3B6($s0)
.L348:
/* 0348 */ lw     $t9, GOT_text($gp)
/* 034C */ or     $a0, $s1, $zero
/* 0350 */ or     $a1, $s0, $zero
/* 0354 */ addiu  $t9, $t9, %lo(Caictua_updateCommon)
/* 0358 */ jalr   $t9
/* 035C */ or     $a2, $s0, $zero
/* 0360 */ lh     $t7, 0x3B6($s0)
/* 0364 */ addiu  $at, $zero, 0x1
/* 0368 */ lw     $gp, 0x20($sp)
/* 036C */ bnel   $t7, $at, .L3CC
/* 0370 */ lh     $t2, 0x3B6($s0)
/* 0374 */ lhu    $t8, 0x3E2($s0)
/* 0378 */ or     $a0, $s1, $zero
/* 037C */ or     $a1, $s0, $zero
/* 0380 */ mtc1   $t8, $f10
/* 0384 */ lui    $at, 0x4F80
/* 0388 */ bgez   $t8, .L39C
/* 038C */ cvt.s.w $f10, $f10
/* 0390 */ mtc1   $at, $f16
/* 0394 */ nop
/* 0398 */ add.s  $f10, $f10, $f16
.L39C:
/* 039C */ lw     $t0, GOT_gDLL_baddiecontrol($gp)
/* 03A0 */ mfc1   $a2, $f10
/* 03A4 */ addiu  $a3, $zero, 0x1
/* 03A8 */ lw     $t0, 0x0($t0)
/* 03AC */ lw     $t1, 0x0($t0)
/* 03B0 */ lw     $t9, 0x44($t1)  # gDLL_baddiecontrol[16]
/* 03B4 */ jalr   $t9
/* 03B8 */ nop
/* 03BC */ beqz   $v0, .L3C8
/* 03C0 */ lw     $gp, 0x20($sp)
/* 03C4 */ sh     $zero, 0x3B6($s0)
.L3C8:
/* 03C8 */ lh     $t2, 0x3B6($s0)
.L3CC:
/* 03CC */ bnez   $t2, .L3F4
/* 03D0 */ nop
/* 03D4 */ lw     $t9, GOT_text($gp)
/* 03D8 */ or     $a0, $s1, $zero
/* 03DC */ or     $a1, $s0, $zero
/* 03E0 */ addiu  $t9, $t9, %lo(Caictua_lookForTarget)
/* 03E4 */ jalr   $t9
/* 03E8 */ or     $a2, $s0, $zero
/* 03EC */ b      .L410
/* 03F0 */ lw     $gp, 0x20($sp)
.L3F4:
/* 03F4 */ lw     $t9, GOT_text($gp)
/* 03F8 */ or     $a0, $s1, $zero
/* 03FC */ or     $a1, $s0, $zero
/* 0400 */ addiu  $t9, $t9, %lo(Caictua_updateFight)
/* 0404 */ jalr   $t9
/* 0408 */ or     $a2, $s0, $zero
/* 040C */ lw     $gp, 0x20($sp)
.L410:
/* 0410 */ lui    $at, 0x4000
/* 0414 */ mtc1   $at, $f4
/* 0418 */ lwc1   $f18, 0xC($s2)
/* 041C */ sub.s  $f6, $f18, $f4
/* 0420 */ swc1   $f6, 0x10($s1)
.L424:
/* 0424 */ lw     $ra, 0x24($sp)
.L428:
/* 0428 */ lw     $s0, 0x14($sp)
/* 042C */ lw     $s1, 0x18($sp)
/* 0430 */ lw     $s2, 0x1C($sp)
/* 0434 */ jr     $ra
/* 0438 */ addiu  $sp, $sp, 0x38

# export 2
glabel Caictua_update
/* 043C */ sw     $a0, 0x0($sp)
/* 0440 */ jr     $ra
/* 0444 */ nop

# export 3
glabel Caictua_print
/* 0448 */ lui    $gp, 0x0
/* 044C */ ori    $gp, $gp, 0x0
/* 0450 */ nop
/* 0454 */ addiu  $sp, $sp, -0x30
/* 0458 */ sw     $ra, 0x24($sp)
/* 045C */ sw     $gp, 0x20($sp)
/* 0460 */ lb     $t6, 0x47($sp)
/* 0464 */ lw     $v1, 0xB8($a0)
/* 0468 */ beqz   $t6, .L4FC
/* 046C */ lw     $v0, 0x3F4($v1)
/* 0470 */ lw     $t7, 0xDC($a0)
/* 0474 */ lw     $t8, 0x40($sp)
/* 0478 */ lui    $at, 0x3F80
/* 047C */ bnel   $t7, $zero, .L500
/* 0480 */ lw     $ra, 0x24($sp)
/* 0484 */ lw     $t9, GOT_objDrawModel($gp)
/* 0488 */ mtc1   $at, $f4
/* 048C */ sw     $t8, 0x10($sp)
/* 0490 */ sw     $v0, 0x28($sp)
/* 0494 */ sw     $a0, 0x30($sp)
/* 0498 */ jalr   $t9
/* 049C */ swc1   $f4, 0x14($sp)
/* 04A0 */ lw     $v0, 0x28($sp)
/* 04A4 */ lw     $gp, 0x20($sp)
/* 04A8 */ lw     $a0, 0x30($sp)
/* 04AC */ addiu  $t9, $v0, 0x28
/* 04B0 */ sw     $t9, 0x10($sp)
/* 04B4 */ lw     $t9, GOT_objGetAttachPoint($gp)
/* 04B8 */ or     $a1, $zero, $zero
/* 04BC */ sw     $zero, 0x14($sp)
/* 04C0 */ addiu  $a2, $v0, 0x20
/* 04C4 */ jalr   $t9
/* 04C8 */ addiu  $a3, $v0, 0x24
/* 04CC */ lw     $gp, 0x20($sp)
/* 04D0 */ lw     $v0, 0x28($sp)
/* 04D4 */ lw     $a0, 0x30($sp)
/* 04D8 */ lw     $t9, GOT_objGetAttachPoint($gp)
/* 04DC */ addiu  $t0, $v0, 0x40
/* 04E0 */ sw     $t0, 0x10($sp)
/* 04E4 */ addiu  $a1, $zero, 0x1
/* 04E8 */ sw     $zero, 0x14($sp)
/* 04EC */ addiu  $a2, $v0, 0x38
/* 04F0 */ jalr   $t9
/* 04F4 */ addiu  $a3, $v0, 0x3C
/* 04F8 */ lw     $gp, 0x20($sp)
.L4FC:
/* 04FC */ lw     $ra, 0x24($sp)
.L500:
/* 0500 */ addiu  $sp, $sp, 0x30
/* 0504 */ jr     $ra
/* 0508 */ nop

# export 4
glabel Caictua_free
/* 050C */ lui    $gp, 0x0
/* 0510 */ ori    $gp, $gp, 0x0
/* 0514 */ nop
/* 0518 */ addiu  $sp, $sp, -0x28
/* 051C */ sw     $ra, 0x1C($sp)
/* 0520 */ sw     $gp, 0x18($sp)
/* 0524 */ sw     $a1, 0x2C($sp)
/* 0528 */ or     $a3, $a0, $zero
/* 052C */ lw     $t9, GOT_objFreeObjectType($gp)
/* 0530 */ lw     $t6, 0xB8($a3)
/* 0534 */ sw     $a3, 0x28($sp)
/* 0538 */ or     $a0, $a3, $zero
/* 053C */ addiu  $a1, $zero, 0x4
/* 0540 */ jalr   $t9
/* 0544 */ sw     $t6, 0x24($sp)
/* 0548 */ lw     $a3, 0x28($sp)
/* 054C */ lw     $gp, 0x18($sp)
/* 0550 */ lw     $a0, 0xC8($a3)
/* 0554 */ beqz   $a0, .L578
/* 0558 */ nop
/* 055C */ lw     $t9, GOT_objFreeObject($gp)
/* 0560 */ sw     $a3, 0x28($sp)
/* 0564 */ jalr   $t9
/* 0568 */ nop
/* 056C */ lw     $a3, 0x28($sp)
/* 0570 */ lw     $gp, 0x18($sp)
/* 0574 */ sw     $zero, 0xC8($a3)
.L578:
/* 0578 */ lw     $t7, GOT_gDLL_baddiecontrol($gp)
/* 057C */ or     $a0, $a3, $zero
/* 0580 */ lw     $a1, 0x24($sp)
/* 0584 */ lw     $t7, 0x0($t7)
/* 0588 */ addiu  $a2, $zero, 0x20
/* 058C */ lw     $t8, 0x0($t7)
/* 0590 */ lw     $t9, 0x40($t8)  # gDLL_baddiecontrol[15]
/* 0594 */ jalr   $t9
/* 0598 */ nop
/* 059C */ lw     $gp, 0x18($sp)
/* 05A0 */ lw     $ra, 0x1C($sp)
/* 05A4 */ addiu  $sp, $sp, 0x28
/* 05A8 */ jr     $ra
/* 05AC */ nop

# export 5
glabel Caictua_getModelFlags
/* 05B0 */ sw     $a0, 0x0($sp)
/* 05B4 */ addiu  $v0, $zero, 0x49
/* 05B8 */ jr     $ra
/* 05BC */ nop

# export 6
glabel Caictua_getStateSize
/* 05C0 */ sw     $a0, 0x0($sp)
/* 05C4 */ sw     $a1, 0x4($sp)
/* 05C8 */ addiu  $v0, $zero, 0x440
/* 05CC */ jr     $ra
/* 05D0 */ nop

# returns the number of the move state
# export 7
glabel Caictua_getMoveState
/* 05D4 */ sw     $a1, 0x4($sp)
/* 05D8 */ lw     $v1, 0xB8($a0)
/* 05DC */ lh     $v0, 0x26C($v1)
/* 05E0 */ jr     $ra
/* 05E4 */ nop

# order 0x81: clears flag 4, with which it takes no target
# export 8
glabel Caictua_receiveOrder
/* 05E8 */ sw     $a1, 0x4($sp)
/* 05EC */ andi   $t6, $a1, 0xFF
/* 05F0 */ or     $a1, $t6, $zero
/* 05F4 */ sw     $a2, 0x8($sp)
/* 05F8 */ addiu  $at, $zero, 0x81
/* 05FC */ bne    $a1, $at, .L610
/* 0600 */ lw     $v0, 0xB8($a0)
/* 0604 */ lbu    $t7, 0x3B0($v0)
/* 0608 */ andi   $t8, $t7, 0xFFFB
/* 060C */ sb     $t8, 0x3B0($v0)
.L610:
/* 0610 */ jr     $ra
/* 0614 */ nop

# every frame: distance, music, messages, hits with particles
glabel Caictua_updateCommon
/* 0618 */ lui    $gp, 0x0
/* 061C */ ori    $gp, $gp, 0x0
/* 0620 */ nop
/* 0624 */ addiu  $sp, $sp, -0x70
/* 0628 */ sw     $s3, 0x3C($sp)
/* 062C */ sw     $s1, 0x34($sp)
/* 0630 */ sw     $s0, 0x30($sp)
/* 0634 */ or     $s0, $a2, $zero
/* 0638 */ or     $s1, $a1, $zero
/* 063C */ or     $s3, $a0, $zero
/* 0640 */ sw     $ra, 0x44($sp)
/* 0644 */ sw     $gp, 0x40($sp)
/* 0648 */ sw     $s2, 0x38($sp)
/* 064C */ lw     $t9, GOT_objGetPlayer($gp)
/* 0650 */ jalr   $t9
/* 0654 */ nop
/* 0658 */ lw     $gp, 0x40($sp)
/* 065C */ sw     $v0, 0x6C($sp)
/* 0660 */ addiu  $t6, $sp, 0x64
/* 0664 */ lw     $t7, GOT_data($gp)
/* 0668 */ addiu  $t7, $t7, %lo(data_8C)
/* 066C */ lw     $at, 0x0($t7)
/* 0670 */ lw     $t1, 0x4($t7)
/* 0674 */ sw     $at, 0x0($t6)
/* 0678 */ sw     $t1, 0x4($t6)
/* 067C */ lw     $v1, 0x2C8($s0)
/* 0680 */ beql   $v1, $zero, .L6F4
/* 0684 */ lbu    $t4, 0x3B0($s1)
/* 0688 */ lwc1   $f4, 0x18($v1)
/* 068C */ lwc1   $f6, 0x18($s3)
/* 0690 */ lw     $t9, GOT_sqrtf($gp)
/* 0694 */ sub.s  $f8, $f4, $f6
/* 0698 */ swc1   $f8, 0x58($sp)
/* 069C */ lw     $t2, 0x2C8($s0)
/* 06A0 */ lwc1   $f16, 0x1C($s3)
/* 06A4 */ lwc1   $f10, 0x1C($t2)
/* 06A8 */ sub.s  $f18, $f10, $f16
/* 06AC */ lwc1   $f10, 0x58($sp)
/* 06B0 */ swc1   $f18, 0x5C($sp)
/* 06B4 */ lw     $t3, 0x2C8($s0)
/* 06B8 */ lwc1   $f6, 0x20($s3)
/* 06BC */ mul.s  $f16, $f10, $f10
/* 06C0 */ lwc1   $f4, 0x20($t3)
/* 06C4 */ lwc1   $f18, 0x5C($sp)
/* 06C8 */ sub.s  $f8, $f4, $f6
/* 06CC */ mul.s  $f4, $f18, $f18
/* 06D0 */ swc1   $f8, 0x60($sp)
/* 06D4 */ lwc1   $f8, 0x60($sp)
/* 06D8 */ mul.s  $f10, $f8, $f8
/* 06DC */ add.s  $f6, $f16, $f4
/* 06E0 */ jalr   $t9
/* 06E4 */ add.s  $f12, $f10, $f6
/* 06E8 */ lw     $gp, 0x40($sp)
/* 06EC */ swc1   $f0, 0x2B8($s0)
/* 06F0 */ lbu    $t4, 0x3B0($s1)
.L6F4:
/* 06F4 */ addiu  $t9, $zero, 0x3
/* 06F8 */ andi   $t5, $t4, 0x20
/* 06FC */ bnez   $t5, .L744
/* 0700 */ nop
/* 0704 */ sw     $t9, 0x10($sp)
/* 0708 */ lh     $t8, 0x3A6($s1)
/* 070C */ lw     $t7, GOT_gDLL_baddiecontrol($gp)
/* 0710 */ or     $a0, $s3, $zero
/* 0714 */ sw     $t8, 0x14($sp)
/* 0718 */ lh     $t6, 0x3A4($s1)
/* 071C */ lw     $t7, 0x0($t7)
/* 0720 */ or     $a1, $s0, $zero
/* 0724 */ sw     $t6, 0x18($sp)
/* 0728 */ lw     $t1, 0x0($t7)
/* 072C */ addiu  $a2, $s1, 0x3B2
/* 0730 */ addiu  $a3, $zero, 0x2
/* 0734 */ lw     $t9, 0x3C($t1)  # gDLL_baddiecontrol[14]
/* 0738 */ jalr   $t9
/* 073C */ nop
/* 0740 */ lw     $gp, 0x40($sp)
.L744:
/* 0744 */ lw     $t2, GOT_gDLL_baddiecontrol($gp)
/* 0748 */ lh     $a3, 0x39E($s1)
/* 074C */ addiu  $a2, $s1, 0x34C
/* 0750 */ lw     $t2, 0x0($t2)
/* 0754 */ sw     $a2, 0x48($sp)
/* 0758 */ sw     $zero, 0x1C($sp)
/* 075C */ sw     $zero, 0x18($sp)
/* 0760 */ sw     $zero, 0x14($sp)
/* 0764 */ sw     $zero, 0x10($sp)
/* 0768 */ lw     $t3, 0x0($t2)
/* 076C */ or     $a0, $s3, $zero
/* 0770 */ or     $a1, $s0, $zero
/* 0774 */ lw     $t9, 0x54($t3)  # gDLL_baddiecontrol[20]
/* 0778 */ jalr   $t9
/* 077C */ nop
/* 0780 */ lb     $t4, 0x348($s0)
/* 0784 */ lw     $gp, 0x40($sp)
/* 0788 */ lw     $a2, 0x48($sp)
/* 078C */ blez   $t4, .L91C
/* 0790 */ addiu  $t6, $zero, 0x1
/* 0794 */ lw     $t1, GOT_gDLL_baddiecontrol($gp)
/* 0798 */ lh     $a3, 0x39E($s1)
/* 079C */ lw     $s2, GOT_bss($gp)
/* 07A0 */ lw     $t5, GOT_data($gp)
/* 07A4 */ lw     $t8, GOT_data($gp)
/* 07A8 */ lw     $t1, 0x0($t1)
/* 07AC */ addiu  $t7, $s1, 0x3A8
/* 07B0 */ addiu  $s2, $s2, %lo(bss_0)
/* 07B4 */ addiu  $t5, $t5, %lo(data_0)
/* 07B8 */ addiu  $t8, $t8, %lo(data_70)
/* 07BC */ sw     $t8, 0x14($sp)
/* 07C0 */ sw     $t5, 0x10($sp)
/* 07C4 */ sw     $s2, 0x20($sp)
/* 07C8 */ sw     $t7, 0x1C($sp)
/* 07CC */ sw     $t6, 0x18($sp)
/* 07D0 */ lw     $t2, 0x0($t1)
/* 07D4 */ or     $a0, $s3, $zero
/* 07D8 */ or     $a1, $s0, $zero
/* 07DC */ lw     $t9, 0x50($t2)  # gDLL_baddiecontrol[19]
/* 07E0 */ jalr   $t9
/* 07E4 */ nop
/* 07E8 */ beqz   $v0, .L91C
/* 07EC */ lw     $gp, 0x40($sp)
/* 07F0 */ lw     $t3, 0x6C($sp)
/* 07F4 */ lw     $a0, 0xC8($t3)
/* 07F8 */ lw     $t4, 0x68($a0)
/* 07FC */ lw     $t5, 0x0($t4)
/* 0800 */ lw     $t9, 0x50($t5)
/* 0804 */ jalr   $t9
/* 0808 */ nop
/* 080C */ slti   $at, $v0, 0x4
/* 0810 */ lw     $gp, 0x40($sp)
/* 0814 */ bnez   $at, .L820
/* 0818 */ or     $v1, $v0, $zero
/* 081C */ addiu  $v1, $zero, 0x3
.L820:
/* 0820 */ sll    $t8, $v1, 1
/* 0824 */ addiu  $t6, $sp, 0x64
/* 0828 */ addu   $t0, $t8, $t6
/* 082C */ lh     $t7, 0x0($t0)
/* 0830 */ lw     $at, GOT_bss($gp)
/* 0834 */ lw     $s1, GOT_gDLL_partfx($gp)
/* 0838 */ mtc1   $t7, $f18
/* 083C */ addiu  $t1, $zero, -0x1
/* 0840 */ sw     $t1, 0x10($sp)
/* 0844 */ cvt.s.w $f16, $f18
/* 0848 */ sw     $t0, 0x48($sp)
/* 084C */ sw     $zero, 0x14($sp)
/* 0850 */ lui    $a3, 0x20
/* 0854 */ ori    $a3, $a3, 0x1
/* 0858 */ or     $a0, $s3, $zero
/* 085C */ swc1   $f16, %lo(bss_8)($at)
/* 0860 */ lw     $t2, 0x0($s1)
/* 0864 */ addiu  $a1, $zero, 0x323
/* 0868 */ or     $a2, $s2, $zero
/* 086C */ lw     $t3, 0x0($t2)
/* 0870 */ lw     $t9, 0x8($t3)  # gDLL_partfx[1]
/* 0874 */ jalr   $t9
/* 0878 */ nop
/* 087C */ lw     $gp, 0x40($sp)
/* 0880 */ lwc1   $f8, 0xC($s3)
/* 0884 */ lw     $t0, 0x48($sp)
/* 0888 */ lw     $at, GOT_bss($gp)
/* 088C */ addiu  $s0, $zero, 0x3
/* 0890 */ lwc1   $f4, %lo(bss_C)($at)
/* 0894 */ sub.s  $f10, $f4, $f8
/* 0898 */ swc1   $f10, %lo(bss_C)($at)
/* 089C */ lw     $at, GOT_bss($gp)
/* 08A0 */ lwc1   $f18, 0x10($s3)
/* 08A4 */ lwc1   $f6, %lo(bss_10)($at)
/* 08A8 */ sub.s  $f16, $f6, $f18
/* 08AC */ swc1   $f16, %lo(bss_10)($at)
/* 08B0 */ lw     $at, GOT_bss($gp)
/* 08B4 */ lwc1   $f8, 0x14($s3)
/* 08B8 */ lwc1   $f4, %lo(bss_14)($at)
/* 08BC */ sub.s  $f10, $f4, $f8
/* 08C0 */ swc1   $f10, %lo(bss_14)($at)
/* 08C4 */ lh     $t4, 0x0($t0)
/* 08C8 */ lw     $at, GOT_bss($gp)
/* 08CC */ mtc1   $t4, $f6
/* 08D0 */ nop
/* 08D4 */ cvt.s.w $f18, $f6
/* 08D8 */ swc1   $f18, %lo(bss_8)($at)
.L8DC:
/* 08DC */ lw     $t8, 0x0($s1)
/* 08E0 */ addiu  $t5, $zero, -0x1
/* 08E4 */ sw     $t5, 0x10($sp)
/* 08E8 */ sw     $zero, 0x14($sp)
/* 08EC */ lw     $t6, 0x0($t8)
/* 08F0 */ or     $a0, $s3, $zero
/* 08F4 */ addiu  $a1, $zero, 0x324
/* 08F8 */ lw     $t9, 0x8($t6)  # gDLL_partfx[1]
/* 08FC */ or     $a2, $s2, $zero
/* 0900 */ addiu  $a3, $zero, 0x2
/* 0904 */ jalr   $t9
/* 0908 */ nop
/* 090C */ or     $v1, $s0, $zero
/* 0910 */ lw     $gp, 0x40($sp)
/* 0914 */ bnez   $s0, .L8DC
/* 0918 */ addiu  $s0, $s0, -0x1
.L91C:
/* 091C */ lw     $ra, 0x44($sp)
/* 0920 */ lw     $s0, 0x30($sp)
/* 0924 */ lw     $s1, 0x34($sp)
/* 0928 */ lw     $s2, 0x38($sp)
/* 092C */ lw     $s3, 0x3C($sp)
/* 0930 */ jr     $ra
/* 0934 */ addiu  $sp, $sp, 0x70

# change of turning speed that starts and stops smoothly at a given acceleration
glabel Caictua_calcTurnStep
/* 0938 */ lui    $gp, 0x0
/* 093C */ ori    $gp, $gp, 0x0
/* 0940 */ nop
/* 0944 */ mtc1   $zero, $f18
/* 0948 */ addiu  $sp, $sp, -0x10
/* 094C */ sdc1   $f20, 0x8($sp)
/* 0950 */ mtc1   $a2, $f20
/* 0954 */ mtc1   $a1, $f14
/* 0958 */ mov.s  $f0, $f18
/* 095C */ slti   $v0, $a0, 0x0
/* 0960 */ beqz   $v0, .L970
/* 0964 */ mov.s  $f2, $f18
/* 0968 */ negu   $a0, $a0
/* 096C */ neg.s  $f14, $f14
.L970:
/* 0970 */ c.lt.s $f14, $f18
/* 0974 */ nop
/* 0978 */ bc1fl  .L9A4
/* 097C */ mtc1   $a0, $f4
/* 0980 */ beql   $v0, $zero, .L998
/* 0984 */ mov.s  $f2, $f20
/* 0988 */ neg.s  $f2, $f20
/* 098C */ b      .LA94
/* 0990 */ mov.s  $f0, $f2
/* 0994 */ mov.s  $f2, $f20
.L998:
/* 0998 */ b      .LA94
/* 099C */ mov.s  $f0, $f2
/* 09A0 */ mtc1   $a0, $f4
.L9A4:
/* 09A4 */ nop
/* 09A8 */ cvt.s.w $f12, $f4
/* 09AC */ add.s  $f2, $f2, $f20
.L9B0:
/* 09B0 */ add.s  $f0, $f0, $f2
/* 09B4 */ add.s  $f6, $f0, $f2
/* 09B8 */ c.lt.s $f6, $f12
/* 09BC */ nop
/* 09C0 */ bc1tl  .L9B0
/* 09C4 */ add.s  $f2, $f2, $f20
/* 09C8 */ c.le.s $f12, $f20
/* 09CC */ nop
/* 09D0 */ bc1fl  .LA24
/* 09D4 */ sub.s  $f0, $f2, $f20
/* 09D8 */ c.le.s $f14, $f20
/* 09DC */ nop
/* 09E0 */ bc1fl  .LA24
/* 09E4 */ sub.s  $f0, $f2, $f20
/* 09E8 */ bltz   $a0, .LA00
/* 09EC */ nop
/* 09F0 */ c.le.s $f18, $f14
/* 09F4 */ nop
/* 09F8 */ bc1t   .LA18
/* 09FC */ nop
.LA00:
/* 0A00 */ bgtzl  $a0, .LA24
/* 0A04 */ sub.s  $f0, $f2, $f20
/* 0A08 */ c.le.s $f14, $f18
/* 0A0C */ nop
/* 0A10 */ bc1fl  .LA24
/* 0A14 */ sub.s  $f0, $f2, $f20
.LA18:
/* 0A18 */ b      .LA80
/* 0A1C */ mov.s  $f12, $f18
/* 0A20 */ sub.s  $f0, $f2, $f20
.LA24:
/* 0A24 */ add.s  $f16, $f14, $f20
/* 0A28 */ c.le.s $f16, $f0
/* 0A2C */ nop
/* 0A30 */ bc1fl  .LA44
/* 0A34 */ sub.s  $f16, $f14, $f20
/* 0A38 */ b      .LA80
/* 0A3C */ mov.s  $f12, $f16
/* 0A40 */ sub.s  $f16, $f14, $f20
.LA44:
/* 0A44 */ c.lt.s $f16, $f2
/* 0A48 */ nop
/* 0A4C */ bc1fl  .LA70
/* 0A50 */ c.eq.s $f16, $f18
/* 0A54 */ c.eq.s $f2, $f20
/* 0A58 */ mov.s  $f12, $f0
/* 0A5C */ bc1f   .LA80
/* 0A60 */ nop
/* 0A64 */ b      .LA80
/* 0A68 */ mov.s  $f12, $f20
/* 0A6C */ c.eq.s $f16, $f18
.LA70:
/* 0A70 */ mov.s  $f12, $f16
/* 0A74 */ bc1f   .LA80
/* 0A78 */ nop
/* 0A7C */ mov.s  $f12, $f20
.LA80:
/* 0A80 */ beql   $v0, $zero, .LA94
/* 0A84 */ sub.s  $f0, $f12, $f14
/* 0A88 */ neg.s  $f12, $f12
/* 0A8C */ neg.s  $f14, $f14
/* 0A90 */ sub.s  $f0, $f12, $f14
.LA94:
/* 0A94 */ ldc1   $f20, 0x8($sp)
/* 0A98 */ jr     $ra
/* 0A9C */ addiu  $sp, $sp, 0x10

# angle for a throw to a point from distance, height, speed and gravity; lower or higher solution
glabel Caictua_calcLaunchAngle
/* 0AA0 */ lui    $gp, 0x0
/* 0AA4 */ ori    $gp, $gp, 0x0
/* 0AA8 */ nop
/* 0AAC */ addiu  $sp, $sp, -0xA8
/* 0AB0 */ sdc1   $f24, 0x20($sp)
/* 0AB4 */ sdc1   $f22, 0x18($sp)
/* 0AB8 */ sdc1   $f26, 0x28($sp)
/* 0ABC */ sdc1   $f20, 0x10($sp)
/* 0AC0 */ mtc1   $a3, $f22
/* 0AC4 */ mtc1   $a2, $f24
/* 0AC8 */ mov.s  $f20, $f12
/* 0ACC */ mov.s  $f26, $f14
/* 0AD0 */ sw     $ra, 0x54($sp)
/* 0AD4 */ sw     $gp, 0x50($sp)
/* 0AD8 */ sw     $s2, 0x4C($sp)
/* 0ADC */ sw     $s1, 0x48($sp)
/* 0AE0 */ sw     $s0, 0x44($sp)
/* 0AE4 */ sdc1   $f30, 0x38($sp)
/* 0AE8 */ sdc1   $f28, 0x30($sp)
/* 0AEC */ sub.s  $f0, $f20, $f22
/* 0AF0 */ lwc1   $f4, 0xBC($sp)
/* 0AF4 */ lw     $t9, GOT_sqrtf($gp)
/* 0AF8 */ or     $s2, $zero, $zero
/* 0AFC */ sub.s  $f2, $f24, $f4
/* 0B00 */ mul.s  $f6, $f0, $f0
/* 0B04 */ nop
/* 0B08 */ mul.s  $f8, $f2, $f2
/* 0B0C */ jalr   $t9
/* 0B10 */ add.s  $f12, $f6, $f8
/* 0B14 */ lwc1   $f10, 0xB8($sp)
/* 0B18 */ lwc1   $f14, 0xC4($sp)
/* 0B1C */ lwc1   $f16, 0xC0($sp)
/* 0B20 */ sub.s  $f30, $f10, $f26
/* 0B24 */ lw     $gp, 0x50($sp)
/* 0B28 */ mov.s  $f24, $f0
/* 0B2C */ mul.s  $f4, $f30, $f14
/* 0B30 */ nop
/* 0B34 */ mul.s  $f6, $f16, $f16
/* 0B38 */ add.s  $f18, $f4, $f6
/* 0B3C */ mul.s  $f2, $f18, $f18
/* 0B40 */ nop
/* 0B44 */ mul.s  $f20, $f30, $f30
/* 0B48 */ nop
/* 0B4C */ mul.s  $f8, $f14, $f14
/* 0B50 */ nop
/* 0B54 */ mul.s  $f10, $f0, $f0
/* 0B58 */ add.s  $f4, $f10, $f20
/* 0B5C */ mul.s  $f12, $f8, $f4
/* 0B60 */ c.le.s $f12, $f2
/* 0B64 */ sub.s  $f22, $f2, $f12
/* 0B68 */ bc1f   .LC50
/* 0B6C */ nop
/* 0B70 */ lw     $t9, GOT_sqrtf($gp)
/* 0B74 */ mov.s  $f12, $f22
/* 0B78 */ swc1   $f18, 0x6C($sp)
/* 0B7C */ jalr   $t9
/* 0B80 */ nop
/* 0B84 */ addiu  $v1, $zero, 0x2
/* 0B88 */ lw     $gp, 0x50($sp)
/* 0B8C */ mov.s  $f26, $f0
/* 0B90 */ beqz   $v1, .LC50
/* 0B94 */ addiu  $s1, $zero, 0x1
/* 0B98 */ mul.s  $f6, $f24, $f24
/* 0B9C */ lui    $at, 0x3F80
/* 0BA0 */ mtc1   $at, $f8
/* 0BA4 */ mtc1   $zero, $f28
/* 0BA8 */ div.s  $f10, $f20, $f6
/* 0BAC */ add.s  $f0, $f10, $f8
/* 0BB0 */ add.s  $f4, $f0, $f0
/* 0BB4 */ swc1   $f4, 0x5C($sp)
.LBB8:
/* 0BB8 */ beqz   $s1, .LBC8
/* 0BBC */ lwc1   $f6, 0x6C($sp)
/* 0BC0 */ b      .LBCC
/* 0BC4 */ mov.s  $f0, $f26
.LBC8:
/* 0BC8 */ neg.s  $f0, $f26
.LBCC:
/* 0BCC */ add.s  $f10, $f0, $f6
/* 0BD0 */ lwc1   $f8, 0x5C($sp)
/* 0BD4 */ sll    $t6, $s2, 1
/* 0BD8 */ div.s  $f12, $f10, $f8
/* 0BDC */ c.le.s $f28, $f12
/* 0BE0 */ nop
/* 0BE4 */ bc1fl  .LC48
/* 0BE8 */ or     $v1, $s1, $zero
/* 0BEC */ div.s  $f22, $f30, $f24
/* 0BF0 */ lwc1   $f18, 0xC4($sp)
/* 0BF4 */ lw     $t9, GOT_sqrtf($gp)
/* 0BF8 */ addiu  $t7, $sp, 0x7C
/* 0BFC */ mul.s  $f20, $f18, $f24
/* 0C00 */ jalr   $t9
/* 0C04 */ addu   $s0, $t6, $t7
/* 0C08 */ c.lt.s $f24, $f28
/* 0C0C */ lw     $gp, 0x50($sp)
/* 0C10 */ mov.s  $f14, $f0
/* 0C14 */ bc1fl  .LC24
/* 0C18 */ add.s  $f10, $f14, $f14
/* 0C1C */ neg.s  $f14, $f0
/* 0C20 */ add.s  $f10, $f14, $f14
.LC24:
/* 0C24 */ mul.s  $f6, $f22, $f14
/* 0C28 */ lw     $t9, GOT_arctan2f($gp)
/* 0C2C */ div.s  $f8, $f20, $f10
/* 0C30 */ jalr   $t9
/* 0C34 */ sub.s  $f12, $f6, $f8
/* 0C38 */ lw     $gp, 0x50($sp)
/* 0C3C */ sh     $v0, 0x0($s0)
/* 0C40 */ addiu  $s2, $s2, 0x1
/* 0C44 */ or     $v1, $s1, $zero
.LC48:
/* 0C48 */ bnez   $s1, .LBB8
/* 0C4C */ addiu  $s1, $s1, -0x1
.LC50:
/* 0C50 */ addiu  $at, $zero, 0x1
/* 0C54 */ beq    $s2, $at, .LCD4
/* 0C58 */ ldc1   $f20, 0x10($sp)
/* 0C5C */ addiu  $at, $zero, 0x2
/* 0C60 */ bne    $s2, $at, .LCDC
/* 0C64 */ addiu  $v0, $zero, 0x2000
/* 0C68 */ lh     $v0, 0x7E($sp)
/* 0C6C */ lh     $a0, 0x7C($sp)
/* 0C70 */ lw     $t8, 0xC8($sp)
/* 0C74 */ lw     $t0, 0xC8($sp)
/* 0C78 */ slt    $at, $a0, $v0
/* 0C7C */ beqz   $at, .LCAC
/* 0C80 */ nop
/* 0C84 */ beqz   $t8, .LC9C
/* 0C88 */ or     $v1, $a0, $zero
/* 0C8C */ sll    $v0, $v0, 16
/* 0C90 */ sra    $t9, $v0, 16
/* 0C94 */ b      .LCDC
/* 0C98 */ or     $v0, $t9, $zero
.LC9C:
/* 0C9C */ sll    $v0, $v1, 16
/* 0CA0 */ sra    $t9, $v0, 16
/* 0CA4 */ b      .LCDC
/* 0CA8 */ or     $v0, $t9, $zero
.LCAC:
/* 0CAC */ beqz   $t0, .LCC4
/* 0CB0 */ or     $v1, $v0, $zero
/* 0CB4 */ sll    $v0, $a0, 16
/* 0CB8 */ sra    $t1, $v0, 16
/* 0CBC */ b      .LCDC
/* 0CC0 */ or     $v0, $t1, $zero
.LCC4:
/* 0CC4 */ sll    $v0, $v1, 16
/* 0CC8 */ sra    $t1, $v0, 16
/* 0CCC */ b      .LCDC
/* 0CD0 */ or     $v0, $t1, $zero
.LCD4:
/* 0CD4 */ b      .LCDC
/* 0CD8 */ lh     $v0, 0x7C($sp)
.LCDC:
/* 0CDC */ lw     $ra, 0x54($sp)
/* 0CE0 */ ldc1   $f22, 0x18($sp)
/* 0CE4 */ ldc1   $f24, 0x20($sp)
/* 0CE8 */ ldc1   $f26, 0x28($sp)
/* 0CEC */ ldc1   $f28, 0x30($sp)
/* 0CF0 */ ldc1   $f30, 0x38($sp)
/* 0CF4 */ lw     $s0, 0x44($sp)
/* 0CF8 */ lw     $s1, 0x48($sp)
/* 0CFC */ lw     $s2, 0x4C($sp)
/* 0D00 */ jr     $ra
/* 0D04 */ addiu  $sp, $sp, 0xA8

# turns to the player with calcTurnStep, runs the state machines
glabel Caictua_updateFight
/* 0D08 */ lui    $gp, 0x0
/* 0D0C */ ori    $gp, $gp, 0x0
/* 0D10 */ nop
/* 0D14 */ addiu  $sp, $sp, -0x30
/* 0D18 */ sw     $s0, 0x1C($sp)
/* 0D1C */ or     $s0, $a0, $zero
/* 0D20 */ sw     $ra, 0x24($sp)
/* 0D24 */ sw     $gp, 0x20($sp)
/* 0D28 */ sw     $a1, 0x34($sp)
/* 0D2C */ sw     $a2, 0x38($sp)
/* 0D30 */ lw     $t9, GOT_objGetPlayer($gp)
/* 0D34 */ jalr   $t9
/* 0D38 */ nop
/* 0D3C */ lw     $gp, 0x20($sp)
/* 0D40 */ lw     $t6, 0x34($sp)
/* 0D44 */ lwc1   $f4, 0xC($s0)
/* 0D48 */ lw     $t9, GOT_arctan2f($gp)
/* 0D4C */ lwc1   $f6, 0xC($v0)
/* 0D50 */ lwc1   $f8, 0x14($s0)
/* 0D54 */ lwc1   $f10, 0x14($v0)
/* 0D58 */ lw     $v1, 0x3F4($t6)
/* 0D5C */ sub.s  $f12, $f4, $f6
/* 0D60 */ sw     $v1, 0x28($sp)
/* 0D64 */ jalr   $t9
/* 0D68 */ sub.s  $f14, $f8, $f10
/* 0D6C */ lh     $t0, 0x0($s0)
/* 0D70 */ ori    $at, $zero, 0x8001
/* 0D74 */ lw     $gp, 0x20($sp)
/* 0D78 */ subu   $a0, $v0, $t0
/* 0D7C */ sll    $t1, $a0, 16
/* 0D80 */ sra    $t2, $t1, 16
/* 0D84 */ slt    $at, $t2, $at
/* 0D88 */ lw     $v1, 0x28($sp)
/* 0D8C */ bnez   $at, .LDA8
/* 0D90 */ or     $a0, $t2, $zero
/* 0D94 */ lui    $at, 0xFFFF
/* 0D98 */ ori    $at, $at, 0x1
/* 0D9C */ addu   $a0, $t2, $at
/* 0DA0 */ sll    $t3, $a0, 16
/* 0DA4 */ sra    $a0, $t3, 16
.LDA8:
/* 0DA8 */ slti   $at, $a0, -0x8000
/* 0DAC */ beqz   $at, .LDC0
/* 0DB0 */ ori    $at, $zero, 0xFFFF
/* 0DB4 */ addu   $a0, $a0, $at
/* 0DB8 */ sll    $t5, $a0, 16
/* 0DBC */ sra    $a0, $t5, 16
.LDC0:
/* 0DC0 */ lh     $t7, 0x10($v1)
/* 0DC4 */ lw     $t9, GOT_text($gp)
/* 0DC8 */ sw     $v1, 0x28($sp)
/* 0DCC */ mtc1   $t7, $f16
/* 0DD0 */ addiu  $t9, $t9, %lo(Caictua_calcTurnStep)
/* 0DD4 */ lui    $a2, 0x4234
/* 0DD8 */ cvt.s.w $f16, $f16
/* 0DDC */ mfc1   $a1, $f16
/* 0DE0 */ jalr   $t9
/* 0DE4 */ nop
/* 0DE8 */ lw     $v1, 0x28($sp)
/* 0DEC */ lw     $gp, 0x20($sp)
/* 0DF0 */ or     $a0, $s0, $zero
/* 0DF4 */ lh     $t9, 0x10($v1)
/* 0DF8 */ lw     $t4, GOT_gDLL_baddiecontrol($gp)
/* 0DFC */ addiu  $a2, $zero, 0x0
/* 0E00 */ mtc1   $t9, $f18
/* 0E04 */ addiu  $a3, $zero, -0x1
/* 0E08 */ cvt.s.w $f4, $f18
/* 0E0C */ add.s  $f6, $f4, $f0
/* 0E10 */ trunc.w.s $f8, $f6
/* 0E14 */ mfc1   $t0, $f8
/* 0E18 */ nop
/* 0E1C */ sh     $t0, 0x10($v1)
/* 0E20 */ lh     $t1, 0x0($s0)
/* 0E24 */ lh     $t2, 0x10($v1)
/* 0E28 */ addu   $t3, $t1, $t2
/* 0E2C */ sh     $t3, 0x0($s0)
/* 0E30 */ lw     $t4, 0x0($t4)
/* 0E34 */ lw     $a1, 0x38($sp)
/* 0E38 */ lw     $t5, 0x0($t4)
/* 0E3C */ lw     $t9, 0x2C($t5)  # gDLL_baddiecontrol[10]
/* 0E40 */ jalr   $t9
/* 0E44 */ nop
/* 0E48 */ lw     $gp, 0x20($sp)
/* 0E4C */ lw     $t6, 0xC0($s0)
/* 0E50 */ lw     $t7, 0x34($sp)
/* 0E54 */ lw     $t1, GOT_gDLL_objfsa($gp)
/* 0E58 */ lw     $t8, GOT_bss($gp)
/* 0E5C */ lw     $t0, GOT_bss($gp)
/* 0E60 */ sw     $t6, 0x3AC($t7)
/* 0E64 */ sw     $zero, 0xC0($s0)
/* 0E68 */ lw     $t1, 0x0($t1)
/* 0E6C */ lw     $at, GOT_D_8008C958($gp)
/* 0E70 */ addiu  $t8, $t8, %lo(bss_18)
/* 0E74 */ addiu  $t0, $t0, %lo(bss_28)
/* 0E78 */ sw     $t0, 0x14($sp)
/* 0E7C */ sw     $t8, 0x10($sp)
/* 0E80 */ lw     $t2, 0x0($t1)
/* 0E84 */ lwc1   $f0, 0x0($at)
/* 0E88 */ lw     $a1, 0x38($sp)
/* 0E8C */ lw     $t9, 0x8($t2)  # gDLL_objfsa[1]
/* 0E90 */ mfc1   $a2, $f0
/* 0E94 */ mfc1   $a3, $f0
/* 0E98 */ jalr   $t9
/* 0E9C */ or     $a0, $s0, $zero
/* 0EA0 */ lw     $t3, 0x34($sp)
/* 0EA4 */ lw     $gp, 0x20($sp)
/* 0EA8 */ lw     $t4, 0x3AC($t3)
/* 0EAC */ sw     $t4, 0xC0($s0)
/* 0EB0 */ lw     $ra, 0x24($sp)
/* 0EB4 */ lw     $s0, 0x1C($sp)
/* 0EB8 */ jr     $ra
/* 0EBC */ addiu  $sp, $sp, 0x30

# takes a target in range; also counts the time until it comes back to life
glabel Caictua_lookForTarget
/* 0EC0 */ lui    $gp, 0x0
/* 0EC4 */ ori    $gp, $gp, 0x0
/* 0EC8 */ nop
/* 0ECC */ addiu  $sp, $sp, -0x50
/* 0ED0 */ sw     $s1, 0x34($sp)
/* 0ED4 */ sw     $s0, 0x30($sp)
/* 0ED8 */ or     $s0, $a1, $zero
/* 0EDC */ or     $s1, $a2, $zero
/* 0EE0 */ sw     $ra, 0x3C($sp)
/* 0EE4 */ sw     $gp, 0x38($sp)
/* 0EE8 */ lhu    $t6, 0x3E2($s0)
/* 0EEC */ lw     $t0, 0x3F4($s0)
/* 0EF0 */ or     $a1, $s1, $zero
/* 0EF4 */ mtc1   $t6, $f4
/* 0EF8 */ lui    $at, 0x4F80
/* 0EFC */ bgez   $t6, .LF10
/* 0F00 */ cvt.s.w $f4, $f4
/* 0F04 */ mtc1   $at, $f6
/* 0F08 */ nop
/* 0F0C */ add.s  $f4, $f4, $f6
.LF10:
/* 0F10 */ lw     $t7, GOT_gDLL_baddiecontrol($gp)
/* 0F14 */ sw     $a0, 0x50($sp)
/* 0F18 */ sw     $t0, 0x4C($sp)
/* 0F1C */ lw     $t7, 0x0($t7)
/* 0F20 */ mfc1   $a2, $f4
/* 0F24 */ ori    $a3, $zero, 0x8000
/* 0F28 */ lw     $t8, 0x0($t7)
/* 0F2C */ lw     $t9, 0x48($t8)  # gDLL_baddiecontrol[17]
/* 0F30 */ jalr   $t9
/* 0F34 */ nop
/* 0F38 */ lw     $gp, 0x38($sp)
/* 0F3C */ lw     $a0, 0x50($sp)
/* 0F40 */ lw     $t0, 0x4C($sp)
/* 0F44 */ lw     $t2, GOT_gDLL_baddiecontrol($gp)
/* 0F48 */ beqz   $v0, .LFB8
/* 0F4C */ lw     $v1, 0x4C($a0)
/* 0F50 */ lbu    $t3, 0x3B0($s0)
/* 0F54 */ addiu  $t5, $zero, -0x1
/* 0F58 */ andi   $t4, $t3, 0x4
/* 0F5C */ bnel   $t4, $zero, .LFBC
/* 0F60 */ lwc1   $f0, 0x0($t0)
/* 0F64 */ lh     $a3, 0x39E($s0)
/* 0F68 */ lw     $t6, 0x0($t2)
/* 0F6C */ sw     $v0, 0x48($sp)
/* 0F70 */ sw     $t5, 0x20($sp)
/* 0F74 */ sw     $zero, 0x1C($sp)
/* 0F78 */ sw     $zero, 0x18($sp)
/* 0F7C */ sw     $zero, 0x14($sp)
/* 0F80 */ sw     $zero, 0x10($sp)
/* 0F84 */ lw     $t7, 0x0($t6)
/* 0F88 */ or     $a1, $s1, $zero
/* 0F8C */ addiu  $a2, $s0, 0x34C
/* 0F90 */ lw     $t9, 0x28($t7)  # gDLL_baddiecontrol[9]
/* 0F94 */ jalr   $t9
/* 0F98 */ nop
/* 0F9C */ lw     $t1, 0x48($sp)
/* 0FA0 */ lw     $gp, 0x38($sp)
/* 0FA4 */ sb     $zero, 0x33D($s1)
/* 0FA8 */ addiu  $t8, $zero, 0x1
/* 0FAC */ sw     $t1, 0x2C8($s1)
/* 0FB0 */ b      .L10A8
/* 0FB4 */ sh     $t8, 0x3B6($s0)
.LFB8:
/* 0FB8 */ lwc1   $f0, 0x0($t0)
.LFBC:
/* 0FBC */ mtc1   $zero, $f8
/* 0FC0 */ nop
/* 0FC4 */ c.lt.s $f8, $f0
/* 0FC8 */ nop
/* 0FCC */ bc1fl  .L10AC
/* 0FD0 */ lw     $ra, 0x3C($sp)
/* 0FD4 */ lh     $t3, 0x268($s1)
/* 0FD8 */ addiu  $at, $zero, 0x3
/* 0FDC */ bnel   $t3, $at, .LFF8
/* 0FE0 */ lwc1   $f10, 0x4($t0)
/* 0FE4 */ lbu    $t4, 0x3B0($s0)
/* 0FE8 */ andi   $t5, $t4, 0x1
/* 0FEC */ beql   $t5, $zero, .L10AC
/* 0FF0 */ lw     $ra, 0x3C($sp)
/* 0FF4 */ lwc1   $f10, 0x4($t0)
.LFF8:
/* 0FF8 */ addiu  $t6, $zero, -0x1
/* 0FFC */ c.le.s $f10, $f0
/* 1000 */ nop
/* 1004 */ bc1f   .L1098
/* 1008 */ nop
/* 100C */ lh     $a3, 0x39E($s0)
/* 1010 */ lw     $t7, 0x0($t2)
/* 1014 */ sw     $t0, 0x4C($sp)
/* 1018 */ sw     $a0, 0x50($sp)
/* 101C */ sw     $v1, 0x44($sp)
/* 1020 */ sw     $t6, 0x20($sp)
/* 1024 */ sw     $zero, 0x1C($sp)
/* 1028 */ sw     $zero, 0x18($sp)
/* 102C */ sw     $zero, 0x14($sp)
/* 1030 */ sw     $zero, 0x10($sp)
/* 1034 */ lw     $t9, 0x0($t7)
/* 1038 */ or     $a1, $s1, $zero
/* 103C */ addiu  $a2, $s0, 0x34C
/* 1040 */ lw     $t9, 0x28($t9)  # gDLL_baddiecontrol[9]
/* 1044 */ jalr   $t9
/* 1048 */ nop
/* 104C */ lw     $t0, 0x4C($sp)
/* 1050 */ mtc1   $zero, $f16
/* 1054 */ lw     $v1, 0x44($sp)
/* 1058 */ lw     $a0, 0x50($sp)
/* 105C */ lw     $gp, 0x38($sp)
/* 1060 */ swc1   $f16, 0x0($t0)
/* 1064 */ lbu    $t8, 0x32($v1)
/* 1068 */ sll    $t3, $t8, 2
/* 106C */ sb     $t3, 0x348($s1)
/* 1070 */ lwc1   $f18, 0x8($v1)
/* 1074 */ swc1   $f18, 0xC($a0)
/* 1078 */ lwc1   $f4, 0xC($v1)
/* 107C */ swc1   $f4, 0x10($a0)
/* 1080 */ lwc1   $f6, 0x10($v1)
/* 1084 */ swc1   $f6, 0x14($a0)
/* 1088 */ lb     $t4, 0x2A($v1)
/* 108C */ sll    $t5, $t4, 8
/* 1090 */ b      .L10A8
/* 1094 */ sh     $t5, 0x0($a0)
.L1098:
/* 1098 */ lw     $at, GOT_D_8008C958($gp)
/* 109C */ lwc1   $f8, 0x0($at)
/* 10A0 */ add.s  $f10, $f0, $f8
/* 10A4 */ swc1   $f10, 0x0($t0)
.L10A8:
/* 10A8 */ lw     $ra, 0x3C($sp)
.L10AC:
/* 10AC */ lw     $s0, 0x30($sp)
/* 10B0 */ lw     $s1, 0x34($sp)
/* 10B4 */ jr     $ra
/* 10B8 */ addiu  $sp, $sp, 0x50

# creates object 0x372 at both attach points, aimed ahead of the moving target
glabel Caictua_shootSpines
/* 10BC */ lui    $gp, 0x0
/* 10C0 */ ori    $gp, $gp, 0x0
/* 10C4 */ nop
/* 10C8 */ addiu  $sp, $sp, -0xA8
/* 10CC */ sw     $s7, 0x78($sp)
/* 10D0 */ sw     $s3, 0x68($sp)
/* 10D4 */ or     $s3, $a1, $zero
/* 10D8 */ or     $s7, $a0, $zero
/* 10DC */ sw     $ra, 0x84($sp)
/* 10E0 */ sw     $fp, 0x80($sp)
/* 10E4 */ sw     $gp, 0x7C($sp)
/* 10E8 */ sw     $s6, 0x74($sp)
/* 10EC */ sw     $s5, 0x70($sp)
/* 10F0 */ sw     $s4, 0x6C($sp)
/* 10F4 */ sw     $s2, 0x64($sp)
/* 10F8 */ sw     $s1, 0x60($sp)
/* 10FC */ sw     $s0, 0x5C($sp)
/* 1100 */ sdc1   $f30, 0x50($sp)
/* 1104 */ sdc1   $f28, 0x48($sp)
/* 1108 */ sdc1   $f26, 0x40($sp)
/* 110C */ sdc1   $f24, 0x38($sp)
/* 1110 */ sdc1   $f22, 0x30($sp)
/* 1114 */ sdc1   $f20, 0x28($sp)
/* 1118 */ lw     $v0, 0x3F4($s3)
/* 111C */ addiu  $s4, $zero, 0x1
/* 1120 */ lw     $fp, GOT_D_8008C958($gp)
/* 1124 */ addiu  $s6, $zero, 0xFF
/* 1128 */ addiu  $s5, $zero, 0x1
/* 112C */ addiu  $s2, $v0, 0x18
.L1130:
/* 1130 */ lw     $t9, GOT_objNewPlacement($gp)
/* 1134 */ addiu  $a0, $zero, 0x24
/* 1138 */ addiu  $a1, $zero, 0x372
/* 113C */ jalr   $t9
/* 1140 */ nop
/* 1144 */ lw     $v1, 0x2C8($s3)
/* 1148 */ lw     $gp, 0x7C($sp)
/* 114C */ lwc1   $f26, 0x20($s2)
/* 1150 */ lwc1   $f14, 0x24($s2)
/* 1154 */ lwc1   $f28, 0x28($s2)
/* 1158 */ lwc1   $f4, 0x10($v1)
/* 115C */ lwc1   $f22, 0xC($v1)
/* 1160 */ lwc1   $f24, 0x14($v1)
/* 1164 */ sb     $s5, 0x4($v0)
/* 1168 */ sb     $s5, 0x5($v0)
/* 116C */ sb     $s6, 0x6($v0)
/* 1170 */ sb     $s6, 0x7($v0)
/* 1174 */ swc1   $f26, 0x8($v0)
/* 1178 */ swc1   $f14, 0xC($v0)
/* 117C */ swc1   $f28, 0x10($v0)
/* 1180 */ lw     $t9, GOT_objSetupObject($gp)
/* 1184 */ lui    $at, 0x41C8
/* 1188 */ mtc1   $at, $f6
/* 118C */ sw     $zero, 0x10($sp)
/* 1190 */ or     $a0, $v0, $zero
/* 1194 */ addiu  $a1, $zero, 0x5
/* 1198 */ addiu  $a2, $zero, -0x1
/* 119C */ addiu  $a3, $zero, -0x1
/* 11A0 */ swc1   $f14, 0x88($sp)
/* 11A4 */ jalr   $t9
/* 11A8 */ add.s  $f30, $f4, $f6
/* 11AC */ lw     $gp, 0x7C($sp)
/* 11B0 */ lwc1   $f14, 0x88($sp)
/* 11B4 */ beqz   $v0, .L133C
/* 11B8 */ or     $s0, $v0, $zero
/* 11BC */ lui    $at, 0x41F0
/* 11C0 */ mtc1   $at, $f8
/* 11C4 */ lwc1   $f2, 0x2B8($s3)
/* 11C8 */ lui    $at, 0x3FC0
/* 11CC */ mtc1   $at, $f10
/* 11D0 */ div.s  $f20, $f2, $f8
/* 11D4 */ lui    $at, 0x40A0
/* 11D8 */ c.lt.s $f20, $f10
/* 11DC */ nop
/* 11E0 */ bc1fl  .L11FC
/* 11E4 */ mtc1   $at, $f16
/* 11E8 */ lui    $at, 0x3FC0
/* 11EC */ mtc1   $at, $f20
/* 11F0 */ b      .L121C
/* 11F4 */ lwc1   $f18, 0x0($fp)
/* 11F8 */ mtc1   $at, $f16
.L11FC:
/* 11FC */ lui    $at, 0x40A0
/* 1200 */ c.lt.s $f16, $f20
/* 1204 */ nop
/* 1208 */ bc1fl  .L121C
/* 120C */ lwc1   $f18, 0x0($fp)
/* 1210 */ mtc1   $at, $f20
/* 1214 */ nop
/* 1218 */ lwc1   $f18, 0x0($fp)
.L121C:
/* 121C */ lw     $v1, 0x2C8($s3)
/* 1220 */ lw     $at, GOT_ro($gp)
/* 1224 */ mul.s  $f4, $f20, $f18
/* 1228 */ lwc1   $f6, 0x24($v1)
/* 122C */ lwc1   $f10, 0x28($v1)
/* 1230 */ lwc1   $f18, 0x2C($v1)
/* 1234 */ lw     $t9, GOT_text($gp)
/* 1238 */ mfc1   $a2, $f28
/* 123C */ sw     $zero, 0x20($sp)
/* 1240 */ div.s  $f0, $f2, $f4
/* 1244 */ addiu  $t9, $t9, %lo(Caictua_calcLaunchAngle)
/* 1248 */ swc1   $f20, 0x18($sp)
/* 124C */ mov.s  $f12, $f26
/* 1250 */ mul.s  $f8, $f0, $f6
/* 1254 */ lwc1   $f6, %lo(ro_28)($at)
/* 1258 */ mul.s  $f16, $f0, $f10
/* 125C */ swc1   $f6, 0x1C($sp)
/* 1260 */ mul.s  $f4, $f0, $f18
/* 1264 */ add.s  $f22, $f22, $f8
/* 1268 */ add.s  $f30, $f30, $f16
/* 126C */ mfc1   $a3, $f22
/* 1270 */ add.s  $f24, $f24, $f4
/* 1274 */ swc1   $f30, 0x10($sp)
/* 1278 */ jalr   $t9
/* 127C */ swc1   $f24, 0x14($sp)
/* 1280 */ lw     $gp, 0x7C($sp)
/* 1284 */ sub.s  $f12, $f22, $f26
/* 1288 */ sh     $v0, 0x2($s0)
/* 128C */ lw     $t9, GOT_arctan2f($gp)
/* 1290 */ sub.s  $f14, $f24, $f28
/* 1294 */ sll    $s1, $v0, 16
/* 1298 */ sra    $t6, $s1, 16
/* 129C */ jalr   $t9
/* 12A0 */ or     $s1, $t6, $zero
/* 12A4 */ lw     $gp, 0x7C($sp)
/* 12A8 */ sh     $v0, 0x0($s0)
/* 12AC */ or     $a0, $s1, $zero
/* 12B0 */ lw     $t9, GOT_cosTable($gp)
/* 12B4 */ jalr   $t9
/* 12B8 */ nop
/* 12BC */ lw     $gp, 0x7C($sp)
/* 12C0 */ mov.s  $f22, $f0
/* 12C4 */ lh     $a0, 0x0($s0)
/* 12C8 */ lw     $t9, GOT_sinTable($gp)
/* 12CC */ jalr   $t9
/* 12D0 */ nop
/* 12D4 */ mul.s  $f8, $f22, $f20
/* 12D8 */ lw     $gp, 0x7C($sp)
/* 12DC */ or     $a0, $s1, $zero
/* 12E0 */ mul.s  $f10, $f0, $f8
/* 12E4 */ swc1   $f10, 0x24($s0)
/* 12E8 */ lw     $t9, GOT_sinTable($gp)
/* 12EC */ jalr   $t9
/* 12F0 */ nop
/* 12F4 */ mul.s  $f16, $f0, $f20
/* 12F8 */ lw     $gp, 0x7C($sp)
/* 12FC */ or     $a0, $s1, $zero
/* 1300 */ swc1   $f16, 0x28($s0)
/* 1304 */ lw     $t9, GOT_cosTable($gp)
/* 1308 */ jalr   $t9
/* 130C */ nop
/* 1310 */ lw     $gp, 0x7C($sp)
/* 1314 */ mov.s  $f22, $f0
/* 1318 */ lh     $a0, 0x0($s0)
/* 131C */ lw     $t9, GOT_cosTable($gp)
/* 1320 */ jalr   $t9
/* 1324 */ nop
/* 1328 */ mul.s  $f18, $f22, $f20
/* 132C */ lw     $gp, 0x7C($sp)
/* 1330 */ sw     $s7, 0xC4($s0)
/* 1334 */ mul.s  $f4, $f0, $f18
/* 1338 */ swc1   $f4, 0x2C($s0)
.L133C:
/* 133C */ or     $v0, $s4, $zero
/* 1340 */ addiu  $s2, $s2, -0x18
/* 1344 */ bnez   $s4, .L1130
/* 1348 */ addiu  $s4, $s4, -0x1
/* 134C */ lw     $ra, 0x84($sp)
/* 1350 */ ldc1   $f20, 0x28($sp)
/* 1354 */ ldc1   $f22, 0x30($sp)
/* 1358 */ ldc1   $f24, 0x38($sp)
/* 135C */ ldc1   $f26, 0x40($sp)
/* 1360 */ ldc1   $f28, 0x48($sp)
/* 1364 */ ldc1   $f30, 0x50($sp)
/* 1368 */ lw     $s0, 0x5C($sp)
/* 136C */ lw     $s1, 0x60($sp)
/* 1370 */ lw     $s2, 0x64($sp)
/* 1374 */ lw     $s3, 0x68($sp)
/* 1378 */ lw     $s4, 0x6C($sp)
/* 137C */ lw     $s5, 0x70($sp)
/* 1380 */ lw     $s6, 0x74($sp)
/* 1384 */ lw     $s7, 0x78($sp)
/* 1388 */ lw     $fp, 0x80($sp)
/* 138C */ jr     $ra
/* 1390 */ addiu  $sp, $sp, 0xA8

# sends order 0x81 to all other objects 0x371
glabel Caictua_wakeOthers
/* 1394 */ lui    $gp, 0x0
/* 1398 */ ori    $gp, $gp, 0x0
/* 139C */ nop
/* 13A0 */ addiu  $sp, $sp, -0x38
/* 13A4 */ sw     $s2, 0x1C($sp)
/* 13A8 */ or     $s2, $a0, $zero
/* 13AC */ sw     $ra, 0x24($sp)
/* 13B0 */ sw     $gp, 0x20($sp)
/* 13B4 */ sw     $s1, 0x18($sp)
/* 13B8 */ sw     $s0, 0x14($sp)
/* 13BC */ lw     $t9, GOT_objGetList($gp)
/* 13C0 */ addiu  $a0, $sp, 0x34
/* 13C4 */ addiu  $a1, $sp, 0x30
/* 13C8 */ jalr   $t9
/* 13CC */ nop
/* 13D0 */ lw     $v1, 0x34($sp)
/* 13D4 */ lw     $t6, 0x30($sp)
/* 13D8 */ lw     $gp, 0x20($sp)
/* 13DC */ or     $s1, $v0, $zero
/* 13E0 */ slt    $at, $v1, $t6
/* 13E4 */ beqz   $at, .L1448
/* 13E8 */ addiu  $s0, $zero, 0x371
.L13EC:
/* 13EC */ lw     $t7, 0x34($sp)
/* 13F0 */ sll    $t8, $t7, 2
/* 13F4 */ addu   $t9, $s1, $t8
/* 13F8 */ lw     $a0, 0x0($t9)
/* 13FC */ beql   $s2, $a0, .L1434
/* 1400 */ lw     $v1, 0x34($sp)
/* 1404 */ lh     $t0, 0x46($a0)
/* 1408 */ bnel   $s0, $t0, .L1434
/* 140C */ lw     $v1, 0x34($sp)
/* 1410 */ lw     $t1, 0x68($a0)
/* 1414 */ addiu  $a1, $zero, 0x81
/* 1418 */ or     $a2, $zero, $zero
/* 141C */ lw     $t2, 0x0($t1)
/* 1420 */ lw     $t9, 0x24($t2)
/* 1424 */ jalr   $t9
/* 1428 */ nop
/* 142C */ lw     $gp, 0x20($sp)
/* 1430 */ lw     $v1, 0x34($sp)
.L1434:
/* 1434 */ lw     $t3, 0x30($sp)
/* 1438 */ addiu  $v1, $v1, 0x1
/* 143C */ slt    $at, $v1, $t3
/* 1440 */ bnez   $at, .L13EC
/* 1444 */ sw     $v1, 0x34($sp)
.L1448:
/* 1448 */ lw     $ra, 0x24($sp)
/* 144C */ lw     $s0, 0x14($sp)
/* 1450 */ lw     $s1, 0x18($sp)
/* 1454 */ lw     $s2, 0x1C($sp)
/* 1458 */ jr     $ra
/* 145C */ addiu  $sp, $sp, 0x38

# move state 0: waits 120-240 ticks, shoots if the player is in front and in line of sight
glabel Caictua_moveStateAim
/* 1460 */ lui    $gp, 0x0
/* 1464 */ ori    $gp, $gp, 0x0
/* 1468 */ nop
/* 146C */ addiu  $sp, $sp, -0x68
/* 1470 */ sw     $s0, 0x1C($sp)
/* 1474 */ or     $s0, $a0, $zero
/* 1478 */ sw     $ra, 0x24($sp)
/* 147C */ sw     $gp, 0x20($sp)
/* 1480 */ sw     $a2, 0x70($sp)
/* 1484 */ lw     $v0, 0xB8($s0)
/* 1488 */ addiu  $t7, $zero, 0x1
/* 148C */ lw     $t6, 0x3F4($v0)
/* 1490 */ sw     $t6, 0x60($sp)
/* 1494 */ lb     $t8, 0x272($a1)
/* 1498 */ sb     $t7, 0x341($a1)
/* 149C */ beqz   $t8, .L14B8
/* 14A0 */ nop
/* 14A4 */ lw     $t9, GOT_objHitsOn($gp)
/* 14A8 */ or     $a0, $s0, $zero
/* 14AC */ jalr   $t9
/* 14B0 */ nop
/* 14B4 */ lw     $gp, 0x20($sp)
.L14B8:
/* 14B8 */ lw     $t9, GOT_objSetAttack($gp)
/* 14BC */ or     $a0, $s0, $zero
/* 14C0 */ addiu  $a1, $zero, 0xA
/* 14C4 */ addiu  $a2, $zero, 0x1
/* 14C8 */ jalr   $t9
/* 14CC */ addiu  $a3, $zero, -0x1
/* 14D0 */ lw     $t0, 0x54($s0)
/* 14D4 */ lw     $gp, 0x20($sp)
/* 14D8 */ addiu  $t9, $zero, 0xA
/* 14DC */ sb     $t9, 0x5D($t0)
/* 14E0 */ lw     $t2, 0x54($s0)
/* 14E4 */ addiu  $t1, $zero, 0x1
/* 14E8 */ or     $a0, $s0, $zero
/* 14EC */ sb     $t1, 0x5E($t2)
/* 14F0 */ lw     $t9, GOT_hitAddExtraObject($gp)
/* 14F4 */ jalr   $t9
/* 14F8 */ nop
/* 14FC */ lw     $gp, 0x20($sp)
/* 1500 */ lw     $a0, 0x60($sp)
/* 1504 */ lw     $v1, GOT_D_8008C950($gp)
/* 1508 */ lh     $v0, 0x12($a0)
/* 150C */ lbu    $v1, 0x0($v1)
/* 1510 */ slt    $at, $v0, $v1
/* 1514 */ bnez   $at, .L1524
/* 1518 */ subu   $t3, $v0, $v1
/* 151C */ b      .L1698
/* 1520 */ sh     $t3, 0x12($a0)
.L1524:
/* 1524 */ lw     $t9, GOT_objGetPlayer($gp)
/* 1528 */ jalr   $t9
/* 152C */ nop
/* 1530 */ lw     $gp, 0x20($sp)
/* 1534 */ lwc1   $f18, 0xC($s0)
/* 1538 */ lwc1   $f16, 0xC($v0)
/* 153C */ lw     $t9, GOT_arctan2f($gp)
/* 1540 */ lwc1   $f10, 0x14($s0)
/* 1544 */ lwc1   $f8, 0x14($v0)
/* 1548 */ sub.s  $f12, $f18, $f16
/* 154C */ sw     $v0, 0x58($sp)
/* 1550 */ jalr   $t9
/* 1554 */ sub.s  $f14, $f10, $f8
/* 1558 */ lh     $t7, 0x0($s0)
/* 155C */ ori    $at, $zero, 0x8001
/* 1560 */ lw     $gp, 0x20($sp)
/* 1564 */ subu   $v1, $v0, $t7
/* 1568 */ sll    $t8, $v1, 16
/* 156C */ sra    $t9, $t8, 16
/* 1570 */ slt    $at, $t9, $at
/* 1574 */ lw     $a2, 0x58($sp)
/* 1578 */ bnez   $at, .L1594
/* 157C */ or     $v1, $t9, $zero
/* 1580 */ lui    $at, 0xFFFF
/* 1584 */ ori    $at, $at, 0x1
/* 1588 */ addu   $v1, $v1, $at
/* 158C */ sll    $t0, $v1, 16
/* 1590 */ sra    $v1, $t0, 16
.L1594:
/* 1594 */ slti   $at, $v1, -0x8000
/* 1598 */ beqz   $at, .L15AC
/* 159C */ ori    $at, $zero, 0xFFFF
/* 15A0 */ addu   $v1, $v1, $at
/* 15A4 */ sll    $t2, $v1, 16
/* 15A8 */ sra    $v1, $t2, 16
.L15AC:
/* 15AC */ slti   $at, $v1, -0x1FFF
/* 15B0 */ bnez   $at, .L1698
/* 15B4 */ slti   $at, $v1, 0x2000
/* 15B8 */ beql   $at, $zero, .L169C
/* 15BC */ or     $v0, $zero, $zero
/* 15C0 */ lwc1   $f16, 0xC($s0)
/* 15C4 */ lui    $at, 0x425C
/* 15C8 */ mtc1   $at, $f4
/* 15CC */ swc1   $f16, 0x48($sp)
/* 15D0 */ lwc1   $f18, 0x10($s0)
/* 15D4 */ lw     $t9, GOT_voxWorldToCell($gp)
/* 15D8 */ addiu  $a0, $sp, 0x48
/* 15DC */ add.s  $f6, $f18, $f4
/* 15E0 */ addiu  $a1, $sp, 0x40
/* 15E4 */ swc1   $f6, 0x4C($sp)
/* 15E8 */ lwc1   $f8, 0x14($s0)
/* 15EC */ sw     $a2, 0x58($sp)
/* 15F0 */ jalr   $t9
/* 15F4 */ swc1   $f8, 0x50($sp)
/* 15F8 */ lw     $a2, 0x58($sp)
/* 15FC */ lui    $at, 0x41C8
/* 1600 */ mtc1   $at, $f18
/* 1604 */ lwc1   $f10, 0xC($a2)
/* 1608 */ lw     $gp, 0x20($sp)
/* 160C */ addiu  $s0, $sp, 0x38
/* 1610 */ swc1   $f10, 0x48($sp)
/* 1614 */ lwc1   $f16, 0x10($a2)
/* 1618 */ lw     $t9, GOT_voxWorldToCell($gp)
/* 161C */ or     $a1, $s0, $zero
/* 1620 */ add.s  $f4, $f16, $f18
/* 1624 */ addiu  $a0, $sp, 0x48
/* 1628 */ swc1   $f4, 0x4C($sp)
/* 162C */ lwc1   $f6, 0x14($a2)
/* 1630 */ jalr   $t9
/* 1634 */ swc1   $f6, 0x50($sp)
/* 1638 */ lw     $gp, 0x20($sp)
/* 163C */ or     $a0, $s0, $zero
/* 1640 */ addiu  $a1, $sp, 0x40
/* 1644 */ lw     $t9, GOT_voxLineOfSight($gp)
/* 1648 */ or     $a2, $zero, $zero
/* 164C */ addiu  $a3, $sp, 0x37
/* 1650 */ jalr   $t9
/* 1654 */ sw     $zero, 0x10($sp)
/* 1658 */ bnez   $v0, .L1670
/* 165C */ lw     $gp, 0x20($sp)
/* 1660 */ lbu    $t4, 0x37($sp)
/* 1664 */ addiu  $at, $zero, 0x1
/* 1668 */ bnel   $t4, $at, .L169C
/* 166C */ or     $v0, $zero, $zero
.L1670:
/* 1670 */ lw     $t9, GOT_mathRnd($gp)
/* 1674 */ addiu  $a0, $zero, 0x78
/* 1678 */ addiu  $a1, $zero, 0xF0
/* 167C */ jalr   $t9
/* 1680 */ nop
/* 1684 */ lw     $t6, 0x60($sp)
/* 1688 */ lw     $gp, 0x20($sp)
/* 168C */ sh     $v0, 0x12($t6)
/* 1690 */ b      .L169C
/* 1694 */ addiu  $v0, $zero, 0x2
.L1698:
/* 1698 */ or     $v0, $zero, $zero
.L169C:
/* 169C */ lw     $ra, 0x24($sp)
/* 16A0 */ lw     $s0, 0x1C($sp)
/* 16A4 */ addiu  $sp, $sp, 0x68
/* 16A8 */ jr     $ra
/* 16AC */ nop

# move state 1: animation 0; its event shoots the spines with a sound
glabel Caictua_moveStateShoot
/* 16B0 */ lui    $gp, 0x0
/* 16B4 */ ori    $gp, $gp, 0x0
/* 16B8 */ nop
/* 16BC */ addiu  $sp, $sp, -0x38
/* 16C0 */ sw     $s0, 0x24($sp)
/* 16C4 */ or     $s0, $a1, $zero
/* 16C8 */ sw     $ra, 0x2C($sp)
/* 16CC */ sw     $gp, 0x28($sp)
/* 16D0 */ sw     $a0, 0x38($sp)
/* 16D4 */ sw     $a2, 0x40($sp)
/* 16D8 */ lw     $t6, 0x38($sp)
/* 16DC */ addiu  $t8, $zero, 0x1
/* 16E0 */ lw     $t7, 0xB8($t6)
/* 16E4 */ sw     $t7, 0x34($sp)
/* 16E8 */ lb     $t9, 0x272($s0)
/* 16EC */ sb     $t8, 0x341($s0)
/* 16F0 */ lw     $a0, 0x38($sp)
/* 16F4 */ beqz   $t9, .L1718
/* 16F8 */ nop
/* 16FC */ lw     $t9, GOT_objSetAnim($gp)
/* 1700 */ or     $a1, $zero, $zero
/* 1704 */ addiu  $a2, $zero, 0x0
/* 1708 */ jalr   $t9
/* 170C */ or     $a3, $zero, $zero
/* 1710 */ lw     $gp, 0x28($sp)
/* 1714 */ sb     $zero, 0x33A($s0)
.L1718:
/* 1718 */ lw     $at, GOT_ro($gp)
/* 171C */ lw     $v0, 0x308($s0)
/* 1720 */ lwc1   $f4, %lo(ro_2C)($at)
/* 1724 */ andi   $t0, $v0, 0x40
/* 1728 */ beqz   $t0, .L178C
/* 172C */ swc1   $f4, 0x298($s0)
/* 1730 */ lw     $t9, GOT_text($gp)
/* 1734 */ addiu  $at, $zero, -0x41
/* 1738 */ and    $t1, $v0, $at
/* 173C */ sw     $t1, 0x308($s0)
/* 1740 */ addiu  $t9, $t9, %lo(Caictua_shootSpines)
/* 1744 */ lw     $a1, 0x34($sp)
/* 1748 */ jalr   $t9
/* 174C */ lw     $a0, 0x38($sp)
/* 1750 */ lw     $gp, 0x28($sp)
/* 1754 */ sw     $zero, 0x10($sp)
/* 1758 */ sw     $zero, 0x14($sp)
/* 175C */ lw     $t2, GOT_gDLL_amsfx($gp)
/* 1760 */ sw     $zero, 0x18($sp)
/* 1764 */ lw     $a0, 0x38($sp)
/* 1768 */ lw     $t2, 0x0($t2)
/* 176C */ addiu  $a1, $zero, 0x71F
/* 1770 */ addiu  $a2, $zero, 0x7F
/* 1774 */ lw     $t3, 0x0($t2)
/* 1778 */ or     $a3, $zero, $zero
/* 177C */ lw     $t9, 0xC($t3)  # gDLL_amsfx[2]
/* 1780 */ jalr   $t9
/* 1784 */ nop
/* 1788 */ lw     $gp, 0x28($sp)
.L178C:
/* 178C */ lb     $t4, 0x33A($s0)
/* 1790 */ lw     $ra, 0x2C($sp)
/* 1794 */ or     $v0, $zero, $zero
/* 1798 */ beqz   $t4, .L17A8
/* 179C */ nop
/* 17A0 */ b      .L17A8
/* 17A4 */ addiu  $v0, $zero, 0x1
.L17A8:
/* 17A8 */ lw     $s0, 0x24($sp)
/* 17AC */ jr     $ra
/* 17B0 */ addiu  $sp, $sp, 0x38

# move state 2: animation 0 with sound; wakes the others
glabel Caictua_moveStateHurt
/* 17B4 */ lui    $gp, 0x0
/* 17B8 */ ori    $gp, $gp, 0x0
/* 17BC */ nop
/* 17C0 */ addiu  $sp, $sp, -0x30
/* 17C4 */ sw     $s0, 0x24($sp)
/* 17C8 */ or     $s0, $a1, $zero
/* 17CC */ sw     $ra, 0x2C($sp)
/* 17D0 */ sw     $gp, 0x28($sp)
/* 17D4 */ sw     $a0, 0x30($sp)
/* 17D8 */ sw     $a2, 0x38($sp)
/* 17DC */ lb     $v0, 0x272($s0)
/* 17E0 */ addiu  $t6, $zero, 0x3
/* 17E4 */ sb     $t6, 0x341($s0)
/* 17E8 */ beqz   $v0, .L1810
/* 17EC */ lw     $a0, 0x30($sp)
/* 17F0 */ lw     $t9, GOT_objSetAnim($gp)
/* 17F4 */ or     $a1, $zero, $zero
/* 17F8 */ addiu  $a2, $zero, 0x0
/* 17FC */ jalr   $t9
/* 1800 */ or     $a3, $zero, $zero
/* 1804 */ lw     $gp, 0x28($sp)
/* 1808 */ sb     $zero, 0x33A($s0)
/* 180C */ lb     $v0, 0x272($s0)
.L1810:
/* 1810 */ lw     $at, GOT_ro($gp)
/* 1814 */ lwc1   $f4, %lo(ro_30)($at)
/* 1818 */ beqz   $v0, .L1870
/* 181C */ swc1   $f4, 0x298($s0)
/* 1820 */ lw     $t9, GOT_text($gp)
/* 1824 */ lw     $a0, 0x30($sp)
/* 1828 */ addiu  $t9, $t9, %lo(Caictua_wakeOthers)
/* 182C */ jalr   $t9
/* 1830 */ nop
/* 1834 */ lw     $gp, 0x28($sp)
/* 1838 */ sw     $zero, 0x10($sp)
/* 183C */ sw     $zero, 0x14($sp)
/* 1840 */ lw     $t7, GOT_gDLL_amsfx($gp)
/* 1844 */ sw     $zero, 0x18($sp)
/* 1848 */ lw     $a0, 0x30($sp)
/* 184C */ lw     $t7, 0x0($t7)
/* 1850 */ addiu  $a1, $zero, 0x720
/* 1854 */ addiu  $a2, $zero, 0x7F
/* 1858 */ lw     $t8, 0x0($t7)
/* 185C */ or     $a3, $zero, $zero
/* 1860 */ lw     $t9, 0xC($t8)  # gDLL_amsfx[2]
/* 1864 */ jalr   $t9
/* 1868 */ nop
/* 186C */ lw     $gp, 0x28($sp)
.L1870:
/* 1870 */ or     $v0, $zero, $zero
/* 1874 */ lw     $ra, 0x2C($sp)
/* 1878 */ lw     $s0, 0x24($sp)
/* 187C */ addiu  $sp, $sp, 0x30
/* 1880 */ jr     $ra
/* 1884 */ nop

# move state 3: particles and sound, fades out, sets its game bits, starts the return timer
glabel Caictua_moveStateDie
/* 1888 */ lui    $gp, 0x0
/* 188C */ ori    $gp, $gp, 0x0
/* 1890 */ nop
/* 1894 */ addiu  $sp, $sp, -0x40
/* 1898 */ sw     $s1, 0x28($sp)
/* 189C */ sw     $s0, 0x24($sp)
/* 18A0 */ or     $s0, $a0, $zero
/* 18A4 */ or     $s1, $a1, $zero
/* 18A8 */ sw     $ra, 0x34($sp)
/* 18AC */ sw     $gp, 0x30($sp)
/* 18B0 */ sw     $s2, 0x2C($sp)
/* 18B4 */ sw     $a2, 0x48($sp)
/* 18B8 */ lw     $s2, 0xB8($s0)
/* 18BC */ addiu  $t7, $zero, 0x3
/* 18C0 */ lw     $t6, 0x3F4($s2)
/* 18C4 */ sw     $t6, 0x38($sp)
/* 18C8 */ lb     $v0, 0x272($s1)
/* 18CC */ sb     $t7, 0x341($s1)
/* 18D0 */ beqz   $v0, .L1970
/* 18D4 */ nop
/* 18D8 */ sw     $zero, 0x2C8($s1)
/* 18DC */ sb     $zero, 0x25B($s1)
/* 18E0 */ sb     $zero, 0x33D($s1)
/* 18E4 */ lbu    $t8, 0xAF($s0)
/* 18E8 */ lw     $t0, GOT_gDLL_objfsa($gp)
/* 18EC */ or     $a0, $s0, $zero
/* 18F0 */ ori    $t9, $t8, 0x8
/* 18F4 */ sb     $t9, 0xAF($s0)
/* 18F8 */ lw     $t0, 0x0($t0)
/* 18FC */ sw     $zero, 0x10($sp)
/* 1900 */ or     $a1, $s1, $zero
/* 1904 */ lw     $t1, 0x0($t0)
/* 1908 */ addiu  $a2, $zero, 0x3C
/* 190C */ addiu  $a3, $zero, 0xA
/* 1910 */ lw     $t9, 0x58($t1)  # gDLL_objfsa[21]
/* 1914 */ jalr   $t9
/* 1918 */ nop
/* 191C */ lw     $gp, 0x30($sp)
/* 1920 */ sw     $zero, 0x10($sp)
/* 1924 */ sw     $zero, 0x14($sp)
/* 1928 */ lw     $t2, GOT_gDLL_amsfx($gp)
/* 192C */ sw     $zero, 0x18($sp)
/* 1930 */ or     $a0, $s0, $zero
/* 1934 */ lw     $t2, 0x0($t2)
/* 1938 */ addiu  $a1, $zero, 0x723
/* 193C */ addiu  $a2, $zero, 0x7F
/* 1940 */ lw     $t3, 0x0($t2)
/* 1944 */ or     $a3, $zero, $zero
/* 1948 */ lw     $t9, 0xC($t3)  # gDLL_amsfx[2]
/* 194C */ jalr   $t9
/* 1950 */ nop
/* 1954 */ lw     $gp, 0x30($sp)
/* 1958 */ or     $a0, $s0, $zero
/* 195C */ lw     $t9, GOT_objHitsOff($gp)
/* 1960 */ jalr   $t9
/* 1964 */ nop
/* 1968 */ lw     $gp, 0x30($sp)
/* 196C */ lb     $v0, 0x272($s1)
.L1970:
/* 1970 */ beqz   $v0, .L1994
/* 1974 */ or     $a0, $s0, $zero
/* 1978 */ lw     $t9, GOT_objSetAnim($gp)
/* 197C */ or     $a1, $zero, $zero
/* 1980 */ addiu  $a2, $zero, 0x0
/* 1984 */ jalr   $t9
/* 1988 */ or     $a3, $zero, $zero
/* 198C */ lw     $gp, 0x30($sp)
/* 1990 */ sb     $zero, 0x33A($s1)
.L1994:
/* 1994 */ mtc1   $zero, $f0
/* 1998 */ lw     $v1, GOT_D_8008C950($gp)
/* 199C */ swc1   $f0, 0x298($s1)
/* 19A0 */ lbu    $v1, 0x0($v1)
/* 19A4 */ lbu    $v0, 0x36($s0)
/* 19A8 */ sll    $t4, $v1, 1
/* 19AC */ slt    $at, $v0, $t4
/* 19B0 */ bnez   $at, .L19C0
/* 19B4 */ subu   $t5, $v0, $t4
/* 19B8 */ b      .L19C4
/* 19BC */ sb     $t5, 0x36($s0)
.L19C0:
/* 19C0 */ sb     $zero, 0x36($s0)
.L19C4:
/* 19C4 */ lb     $t6, 0x33A($s1)
/* 19C8 */ beql   $t6, $zero, .L1A5C
/* 19CC */ or     $v0, $zero, $zero
/* 19D0 */ lbu    $t7, 0x36($s0)
/* 19D4 */ lw     $t8, 0x38($sp)
/* 19D8 */ bnel   $t7, $zero, .L1A5C
/* 19DC */ or     $v0, $zero, $zero
/* 19E0 */ lwc1   $f4, 0x0($t8)
/* 19E4 */ lui    $at, 0x3F80
/* 19E8 */ c.eq.s $f0, $f4
/* 19EC */ nop
/* 19F0 */ bc1fl  .L1A5C
/* 19F4 */ or     $v0, $zero, $zero
/* 19F8 */ mtc1   $at, $f6
/* 19FC */ or     $a1, $zero, $zero
/* 1A00 */ swc1   $f6, 0x0($t8)
/* 1A04 */ lw     $t9, GOT_bitTableSet($gp)
/* 1A08 */ lh     $a0, 0x39E($s2)
/* 1A0C */ jalr   $t9
/* 1A10 */ nop
/* 1A14 */ lw     $gp, 0x30($sp)
/* 1A18 */ lh     $a0, 0x39C($s2)
/* 1A1C */ addiu  $a1, $zero, 0x1
/* 1A20 */ lw     $t9, GOT_bitTableSet($gp)
/* 1A24 */ jalr   $t9
/* 1A28 */ nop
/* 1A2C */ lw     $gp, 0x30($sp)
/* 1A30 */ or     $a0, $s0, $zero
/* 1A34 */ or     $a1, $zero, $zero
/* 1A38 */ lw     $t9, GOT_objSetAnim($gp)
/* 1A3C */ addiu  $a2, $zero, 0x0
/* 1A40 */ or     $a3, $zero, $zero
/* 1A44 */ jalr   $t9
/* 1A48 */ nop
/* 1A4C */ lw     $gp, 0x30($sp)
/* 1A50 */ sh     $zero, 0x3B6($s2)
/* 1A54 */ sh     $zero, 0x26C($s1)
/* 1A58 */ or     $v0, $zero, $zero
.L1A5C:
/* 1A5C */ lw     $ra, 0x34($sp)
/* 1A60 */ lw     $s0, 0x24($sp)
/* 1A64 */ lw     $s1, 0x28($sp)
/* 1A68 */ lw     $s2, 0x2C($sp)
/* 1A6C */ jr     $ra
/* 1A70 */ addiu  $sp, $sp, 0x40

# state 0: goes to fight state 5 as soon as there is a target
glabel Caictua_stateStart
/* 1A74 */ lui    $gp, 0x0
/* 1A78 */ ori    $gp, $gp, 0x0
/* 1A7C */ nop
/* 1A80 */ sw     $a0, 0x0($sp)
/* 1A84 */ sw     $a2, 0x8($sp)
/* 1A88 */ lw     $t6, 0x2C8($a1)
/* 1A8C */ or     $v0, $zero, $zero
/* 1A90 */ beqz   $t6, .L1AAC
/* 1A94 */ nop
/* 1A98 */ mtc1   $zero, $f0
/* 1A9C */ addiu  $v0, $zero, 0x6
/* 1AA0 */ swc1   $f0, 0x27C($a1)
/* 1AA4 */ jr     $ra
/* 1AA8 */ swc1   $f0, 0x278($a1)
.L1AAC:
/* 1AAC */ jr     $ra
/* 1AB0 */ nop

# same code as SnowWormSmall_stateHurt
glabel Caictua_stateHurt
/* 1AB4 */ sw     $a0, 0x0($sp)
/* 1AB8 */ sw     $a2, 0x8($sp)
/* 1ABC */ lb     $t6, 0x348($a1)
/* 1AC0 */ bgtzl  $t6, .L1AD4
/* 1AC4 */ lb     $t7, 0x33A($a1)
/* 1AC8 */ jr     $ra
/* 1ACC */ addiu  $v0, $zero, 0x3
/* 1AD0 */ lb     $t7, 0x33A($a1)
.L1AD4:
/* 1AD4 */ or     $v0, $zero, $zero
/* 1AD8 */ beqz   $t7, .L1AE8
/* 1ADC */ nop
/* 1AE0 */ jr     $ra
/* 1AE4 */ addiu  $v0, $zero, 0x6
.L1AE8:
/* 1AE8 */ jr     $ra
/* 1AEC */ nop

# state 2: runs move state 3, tells all others, then state 3
glabel Caictua_stateDie
/* 1AF0 */ lui    $gp, 0x0
/* 1AF4 */ ori    $gp, $gp, 0x0
/* 1AF8 */ nop
/* 1AFC */ addiu  $sp, $sp, -0x28
/* 1B00 */ sw     $a2, 0x30($sp)
/* 1B04 */ or     $a2, $a0, $zero
/* 1B08 */ sw     $ra, 0x24($sp)
/* 1B0C */ sw     $gp, 0x20($sp)
/* 1B10 */ sw     $a0, 0x28($sp)
/* 1B14 */ lb     $t6, 0x273($a1)
/* 1B18 */ lw     $v0, 0xB8($a2)
/* 1B1C */ beqz   $t6, .L1B40
/* 1B20 */ lw     $v1, 0x3F4($v0)
/* 1B24 */ mtc1   $zero, $f0
/* 1B28 */ addiu  $t7, $zero, 0x3
/* 1B2C */ swc1   $f0, 0x0($v1)
/* 1B30 */ swc1   $f0, 0xC($v1)
/* 1B34 */ swc1   $f0, 0x8($v1)
/* 1B38 */ b      .L1B98
/* 1B3C */ sh     $t7, 0x26C($a1)
.L1B40:
/* 1B40 */ lb     $t8, 0x33A($a1)
/* 1B44 */ addiu  $a1, $zero, 0x3
/* 1B48 */ or     $a0, $zero, $zero
/* 1B4C */ beql   $t8, $zero, .L1B9C
/* 1B50 */ or     $v0, $zero, $zero
/* 1B54 */ lw     $t9, GOT_objSendMessageToAll($gp)
/* 1B58 */ lui    $a3, 0xE
/* 1B5C */ sw     $a2, 0x10($sp)
/* 1B60 */ jalr   $t9
/* 1B64 */ sw     $a2, 0x28($sp)
/* 1B68 */ lw     $a2, 0x28($sp)
/* 1B6C */ lw     $gp, 0x20($sp)
/* 1B70 */ lw     $t9, 0x4C($a2)
/* 1B74 */ bnez   $t9, .L1B90
/* 1B78 */ nop
/* 1B7C */ lw     $t9, GOT_objFreeObject($gp)
/* 1B80 */ or     $a0, $a2, $zero
/* 1B84 */ jalr   $t9
/* 1B88 */ nop
/* 1B8C */ lw     $gp, 0x20($sp)
.L1B90:
/* 1B90 */ b      .L1B9C
/* 1B94 */ addiu  $v0, $zero, 0x4
.L1B98:
/* 1B98 */ or     $v0, $zero, $zero
.L1B9C:
/* 1B9C */ lw     $ra, 0x24($sp)
/* 1BA0 */ addiu  $sp, $sp, 0x28
/* 1BA4 */ jr     $ra
/* 1BA8 */ nop

# same code as WallCrawler_stateDead
glabel Caictua_stateDead
/* 1BAC */ lui    $gp, 0x0
/* 1BB0 */ ori    $gp, $gp, 0x0
/* 1BB4 */ nop
/* 1BB8 */ addiu  $sp, $sp, -0x20
/* 1BBC */ sw     $ra, 0x1C($sp)
/* 1BC0 */ sw     $gp, 0x18($sp)
/* 1BC4 */ sw     $a2, 0x28($sp)
/* 1BC8 */ lb     $t6, 0x273($a1)
/* 1BCC */ lw     $v0, 0xB8($a0)
/* 1BD0 */ beql   $t6, $zero, .L1C04
/* 1BD4 */ or     $v0, $zero, $zero
/* 1BD8 */ lw     $t7, GOT_gDLL_baddiecontrol($gp)
/* 1BDC */ lh     $a1, 0x3E0($v0)
/* 1BE0 */ addiu  $a2, $zero, -0x1
/* 1BE4 */ lw     $t7, 0x0($t7)
/* 1BE8 */ or     $a3, $zero, $zero
/* 1BEC */ lw     $t8, 0x0($t7)
/* 1BF0 */ lw     $t9, 0x4C($t8)  # gDLL_baddiecontrol[18]
/* 1BF4 */ jalr   $t9
/* 1BF8 */ nop
/* 1BFC */ lw     $gp, 0x18($sp)
/* 1C00 */ or     $v0, $zero, $zero
.L1C04:
/* 1C04 */ lw     $ra, 0x1C($sp)
/* 1C08 */ addiu  $sp, $sp, 0x20
/* 1C0C */ jr     $ra
/* 1C10 */ nop

# state 4: target lost: clears its counters and goes back to move state 0
glabel Caictua_stateCalm
/* 1C14 */ lui    $gp, 0x0
/* 1C18 */ ori    $gp, $gp, 0x0
/* 1C1C */ nop
/* 1C20 */ sw     $a2, 0x8($sp)
/* 1C24 */ lb     $t6, 0x273($a1)
/* 1C28 */ lw     $v0, 0xB8($a0)
/* 1C2C */ beqz   $t6, .L1C4C
/* 1C30 */ lw     $v1, 0x3F4($v0)
/* 1C34 */ mtc1   $zero, $f0
/* 1C38 */ nop
/* 1C3C */ swc1   $f0, 0x0($v1)
/* 1C40 */ swc1   $f0, 0xC($v1)
/* 1C44 */ swc1   $f0, 0x8($v1)
/* 1C48 */ sh     $zero, 0x26C($a1)
.L1C4C:
/* 1C4C */ or     $v0, $zero, $zero
/* 1C50 */ jr     $ra
/* 1C54 */ nop

# state 5: goes to move state 0 again; target lost: state 4
glabel Caictua_stateFight
/* 1C58 */ lui    $gp, 0x0
/* 1C5C */ ori    $gp, $gp, 0x0
/* 1C60 */ nop
/* 1C64 */ addiu  $sp, $sp, -0x20
/* 1C68 */ sw     $ra, 0x1C($sp)
/* 1C6C */ sw     $gp, 0x18($sp)
/* 1C70 */ sw     $a2, 0x28($sp)
/* 1C74 */ lb     $t6, 0x33A($a1)
/* 1C78 */ lw     $v0, 0xB8($a0)
/* 1C7C */ bnel   $t6, $zero, .L1C94
/* 1C80 */ lhu    $t8, 0x3E2($v0)
/* 1C84 */ lb     $t7, 0x273($a1)
/* 1C88 */ beql   $t7, $zero, .L1CF0
/* 1C8C */ or     $v0, $zero, $zero
/* 1C90 */ lhu    $t8, 0x3E2($v0)
.L1C94:
/* 1C94 */ lui    $at, 0x4F80
/* 1C98 */ mtc1   $t8, $f4
/* 1C9C */ bgez   $t8, .L1CB0
/* 1CA0 */ cvt.s.w $f4, $f4
/* 1CA4 */ mtc1   $at, $f6
/* 1CA8 */ nop
/* 1CAC */ add.s  $f4, $f4, $f6
.L1CB0:
/* 1CB0 */ lw     $t9, GOT_gDLL_baddiecontrol($gp)
/* 1CB4 */ sw     $a1, 0x24($sp)
/* 1CB8 */ mfc1   $a2, $f4
/* 1CBC */ lw     $t9, 0x0($t9)
/* 1CC0 */ addiu  $a3, $zero, 0x1
/* 1CC4 */ lw     $t0, 0x0($t9)
/* 1CC8 */ lw     $t9, 0x44($t0)  # gDLL_baddiecontrol[16]
/* 1CCC */ jalr   $t9
/* 1CD0 */ nop
/* 1CD4 */ lw     $gp, 0x18($sp)
/* 1CD8 */ beqz   $v0, .L1CE8
/* 1CDC */ lw     $a1, 0x24($sp)
/* 1CE0 */ b      .L1CF0
/* 1CE4 */ addiu  $v0, $zero, 0x5
.L1CE8:
/* 1CE8 */ sh     $zero, 0x26C($a1)
/* 1CEC */ or     $v0, $zero, $zero
.L1CF0:
/* 1CF0 */ lw     $ra, 0x1C($sp)
/* 1CF4 */ addiu  $sp, $sp, 0x20
/* 1CF8 */ jr     $ra
/* 1CFC */ nop

dll_rodata
ro_0:
    .asciz "BADDIE:Caictua Unknown message [%d]\n"
    .balign 4
ro_28:
    .word 0xBCF5C28F  # -0.03f
ro_2C:
    .word 0x3C75C28F  # 0.015f
ro_30:
    .word 0x3C75C28F  # 0.015f
    .word 0x00000000
    .word 0x00000000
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
    .word 0x00000002
    .word 0x00000002
data_70:
    .word 0xFFFFFFFF
    .word 0xFFFFFFFF
    .word 0xFFFFFFFF
    .word 0xFFFFFFFF
    .word 0xFFFFFFFF
    .word 0xFFFFFFFF
    .word 0xFFFFFFFF
data_8C:
    .word 0x02060167
    .word 0x01650206
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000

dll_bss
bss_0: .space 0x8
bss_8: .space 0x4
bss_C: .space 0x4
bss_10: .space 0x4
bss_14: .space 0x4
bss_18: .space 0x10
bss_28: .space 0x18
