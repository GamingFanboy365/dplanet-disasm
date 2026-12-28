# DLL 243 (id 0x8022): Lunaimar (objects: Lunaimar)
# text 0x23E0, rodata 0x20, data 0xD0, bss 0x50
.include "dll.inc"

dll_header 9, 1, 1
dll_ctor   Lunaimar_ctor
dll_dtor   Lunaimar_dtor
dll_export Lunaimar_setup  # 0
dll_export Lunaimar_control  # 1
dll_export Lunaimar_update  # 2
dll_export Lunaimar_print  # 3
dll_export Lunaimar_free  # 4
dll_export Lunaimar_getModelFlags  # 5
dll_export Lunaimar_getStateSize  # 6
dll_export Lunaimar_getMoveState  # 7
dll_export Lunaimar_emptyExport8  # 8
dll_header_end

dll_got
got_import gDLL_baddiecontrol, 0x10
got_import objSetAnim, 0x14
got_import gDLL_objfsa, 0x18
got_import objHitsOff, 0x1C
got_import mathRnd, 0x20
got_import gDLL_gameplay, 0x24
got_import gDLL_amsfx, 0x28
got_import objSetNextColour, 0x2C
got_import objDrawModel, 0x30
got_import gDLL_partpoints, 0x34
got_import objFreeObjectType, 0x38
got_import objGetPlayer, 0x3C
got_import sqrtf, 0x40
got_import gDLL_partfx, 0x44
got_import D_8008C958, 0x48
got_import objGetSidekick, 0x4C
got_import objFindTexture, 0x50
got_import mathSinF, 0x54
got_import objNewPlacement, 0x58
got_import objSetupObject, 0x5C
got_import bitTableSet, 0x60
got_import objHitsOn, 0x64
got_import objSetAttack, 0x68
got_import hitAddExtraObject, 0x6C
got_import objFreeObject, 0x70
dll_gp_relocs
    .word Lunaimar_initStates
    .word Lunaimar_ctor
    .word Lunaimar_setup
    .word Lunaimar_control
    .word Lunaimar_print
    .word Lunaimar_free
    .word Lunaimar_handleHits
    .word Lunaimar_updateActive
    .word Lunaimar_updateHidden
    .word Lunaimar_handleAnimEvents
    .word Lunaimar_spit
    .word Lunaimar_showShield
    .word Lunaimar_stateAppear
    .word Lunaimar_stateHide
    .word Lunaimar_stateIdle
    .word Lunaimar_stateAttack
    .word Lunaimar_stateHurt
    .word Lunaimar_stateDying
    .word Lunaimar_logicAppear
    .word Lunaimar_logicDying
    .word Lunaimar_logicDead
    .word Lunaimar_logicHide
    .word Lunaimar_logicFight
dll_data_relocs
dll_got_end

dll_text

# fills the tables of the six movement and six logic states
glabel Lunaimar_initStates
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
/* 0028 */ addiu  $t6, $t6, %lo(Lunaimar_stateAppear)
/* 002C */ addiu  $t7, $t7, %lo(Lunaimar_stateHide)
/* 0030 */ sw     $t6, 0x0($v0)
/* 0034 */ sw     $t7, 0x4($v0)
/* 0038 */ lw     $t9, GOT_text($gp)
/* 003C */ lw     $t0, GOT_text($gp)
/* 0040 */ lw     $t1, GOT_text($gp)
/* 0044 */ lw     $t2, GOT_text($gp)
/* 0048 */ lw     $t3, GOT_text($gp)
/* 004C */ lw     $t4, GOT_text($gp)
/* 0050 */ lw     $t5, GOT_text($gp)
/* 0054 */ lw     $t6, GOT_text($gp)
/* 0058 */ lw     $t7, GOT_text($gp)
/* 005C */ addiu  $t8, $t8, %lo(Lunaimar_stateIdle)
/* 0060 */ addiu  $t9, $t9, %lo(Lunaimar_stateAttack)
/* 0064 */ addiu  $t0, $t0, %lo(Lunaimar_stateHurt)
/* 0068 */ addiu  $t1, $t1, %lo(Lunaimar_stateDying)
/* 006C */ addiu  $t2, $t2, %lo(Lunaimar_logicAppear)
/* 0070 */ addiu  $t3, $t3, %lo(Lunaimar_logicHurt)
/* 0074 */ addiu  $t4, $t4, %lo(Lunaimar_logicDying)
/* 0078 */ addiu  $t5, $t5, %lo(Lunaimar_logicDead)
/* 007C */ addiu  $t6, $t6, %lo(Lunaimar_logicHide)
/* 0080 */ addiu  $t7, $t7, %lo(Lunaimar_logicFight)
/* 0084 */ sw     $t8, 0x8($v0)
/* 0088 */ sw     $t9, 0xC($v0)
/* 008C */ sw     $t0, 0x10($v0)
/* 0090 */ sw     $t1, 0x14($v0)
/* 0094 */ sw     $t2, 0x0($v1)
/* 0098 */ sw     $t3, 0x4($v1)
/* 009C */ sw     $t4, 0x8($v1)
/* 00A0 */ sw     $t5, 0xC($v1)
/* 00A4 */ sw     $t6, 0x10($v1)
/* 00A8 */ sw     $t7, 0x14($v1)
/* 00AC */ jr     $ra
/* 00B0 */ nop

glabel Lunaimar_ctor
/* 00B4 */ lui    $gp, 0x0
/* 00B8 */ ori    $gp, $gp, 0x0
/* 00BC */ nop
/* 00C0 */ addiu  $sp, $sp, -0x20
/* 00C4 */ sw     $ra, 0x1C($sp)
/* 00C8 */ sw     $gp, 0x18($sp)
/* 00CC */ sw     $a0, 0x20($sp)
/* 00D0 */ lw     $t9, GOT_text($gp)
/* 00D4 */ addiu  $t9, $t9, %lo(Lunaimar_initStates)
/* 00D8 */ jalr   $t9
/* 00DC */ nop
/* 00E0 */ lw     $gp, 0x18($sp)
/* 00E4 */ lw     $ra, 0x1C($sp)
/* 00E8 */ addiu  $sp, $sp, 0x20
/* 00EC */ jr     $ra
/* 00F0 */ nop

glabel Lunaimar_dtor
/* 00F4 */ sw     $a0, 0x0($sp)
/* 00F8 */ jr     $ra
/* 00FC */ nop

# export 0
glabel Lunaimar_setup
/* 0100 */ lui    $gp, 0x0
/* 0104 */ ori    $gp, $gp, 0x0
/* 0108 */ nop
/* 010C */ addiu  $sp, $sp, -0x38
/* 0110 */ sw     $s0, 0x24($sp)
/* 0114 */ or     $s0, $a0, $zero
/* 0118 */ sw     $ra, 0x34($sp)
/* 011C */ sw     $gp, 0x30($sp)
/* 0120 */ sw     $s2, 0x2C($sp)
/* 0124 */ sw     $s1, 0x28($sp)
/* 0128 */ lw     $s1, 0xB8($s0)
/* 012C */ beqz   $a2, .L138
/* 0130 */ addiu  $v0, $zero, 0x6
/* 0134 */ addiu  $v0, $zero, 0x7
.L138:
/* 0138 */ lw     $t7, GOT_gDLL_baddiecontrol($gp)
/* 013C */ lui    $at, 0x41A0
/* 0140 */ mtc1   $at, $f4
/* 0144 */ lw     $t7, 0x0($t7)
/* 0148 */ addiu  $t6, $zero, 0x6
/* 014C */ sw     $t6, 0x10($sp)
/* 0150 */ sw     $zero, 0x14($sp)
/* 0154 */ sw     $v0, 0x18($sp)
/* 0158 */ swc1   $f4, 0x1C($sp)
/* 015C */ lw     $t8, 0x0($t7)
/* 0160 */ or     $a0, $s0, $zero
/* 0164 */ or     $a2, $s1, $zero
/* 0168 */ lw     $t9, 0x58($t8)  # gDLL_baddiecontrol[21]
/* 016C */ addiu  $a3, $zero, 0x6
/* 0170 */ jalr   $t9
/* 0174 */ nop
/* 0178 */ lw     $gp, 0x30($sp)
/* 017C */ sw     $zero, 0xBC($s0)
/* 0180 */ lw     $s2, 0x3F4($s1)
/* 0184 */ lw     $t9, GOT_objSetAnim($gp)
/* 0188 */ or     $a0, $s0, $zero
/* 018C */ addiu  $a1, $zero, 0x4
/* 0190 */ addiu  $a2, $zero, 0x0
/* 0194 */ jalr   $t9
/* 0198 */ or     $a3, $zero, $zero
/* 019C */ lw     $gp, 0x30($sp)
/* 01A0 */ lbu    $t0, 0xAF($s0)
/* 01A4 */ or     $a0, $s0, $zero
/* 01A8 */ lw     $t2, GOT_gDLL_objfsa($gp)
/* 01AC */ ori    $t1, $t0, 0x8
/* 01B0 */ sb     $t1, 0xAF($s0)
/* 01B4 */ lw     $t2, 0x0($t2)
/* 01B8 */ or     $a1, $s1, $zero
/* 01BC */ or     $a2, $zero, $zero
/* 01C0 */ lw     $t3, 0x0($t2)
/* 01C4 */ lw     $t9, 0x14($t3)  # gDLL_objfsa[4]
/* 01C8 */ jalr   $t9
/* 01CC */ nop
/* 01D0 */ lw     $gp, 0x30($sp)
/* 01D4 */ sh     $zero, 0x268($s1)
/* 01D8 */ sb     $zero, 0x25B($s1)
/* 01DC */ lw     $t9, GOT_objHitsOff($gp)
/* 01E0 */ or     $a0, $s0, $zero
/* 01E4 */ jalr   $t9
/* 01E8 */ nop
/* 01EC */ lw     $gp, 0x30($sp)
/* 01F0 */ addiu  $a0, $zero, 0xA0
/* 01F4 */ addiu  $a1, $zero, 0x12C
/* 01F8 */ lw     $t9, GOT_mathRnd($gp)
/* 01FC */ jalr   $t9
/* 0200 */ nop
/* 0204 */ mtc1   $v0, $f6
/* 0208 */ lw     $gp, 0x30($sp)
/* 020C */ or     $a0, $zero, $zero
/* 0210 */ cvt.s.w $f8, $f6
/* 0214 */ addiu  $a1, $zero, 0x1F4
/* 0218 */ swc1   $f8, 0x0($s2)
/* 021C */ lw     $t9, GOT_mathRnd($gp)
/* 0220 */ jalr   $t9
/* 0224 */ nop
/* 0228 */ mtc1   $v0, $f10
/* 022C */ mtc1   $zero, $f18
/* 0230 */ lw     $gp, 0x30($sp)
/* 0234 */ cvt.s.w $f16, $f10
/* 0238 */ sw     $zero, 0x14($s2)
/* 023C */ swc1   $f18, 0x8($s2)
/* 0240 */ swc1   $f16, 0x4($s2)
/* 0244 */ lhu    $t4, 0xB0($s0)
/* 0248 */ ori    $t5, $t4, 0x2000
/* 024C */ sh     $t5, 0xB0($s0)
/* 0250 */ lw     $ra, 0x34($sp)
/* 0254 */ lw     $s0, 0x24($sp)
/* 0258 */ lw     $s1, 0x28($sp)
/* 025C */ lw     $s2, 0x2C($sp)
/* 0260 */ jr     $ra
/* 0264 */ addiu  $sp, $sp, 0x38

# export 1
glabel Lunaimar_control
/* 0268 */ lui    $gp, 0x0
/* 026C */ ori    $gp, $gp, 0x0
/* 0270 */ nop
/* 0274 */ addiu  $sp, $sp, -0x40
/* 0278 */ sw     $s1, 0x2C($sp)
/* 027C */ or     $s1, $a0, $zero
/* 0280 */ sw     $ra, 0x34($sp)
/* 0284 */ sw     $gp, 0x30($sp)
/* 0288 */ sw     $s0, 0x28($sp)
/* 028C */ lw     $t6, 0xDC($s1)
/* 0290 */ lw     $s0, 0xB8($s1)
/* 0294 */ lw     $a1, 0x4C($s1)
/* 0298 */ beqz   $t6, .L3A0
/* 029C */ nop
/* 02A0 */ lh     $t7, 0x268($s0)
/* 02A4 */ addiu  $at, $zero, 0x3
/* 02A8 */ beql   $t7, $at, .L43C
/* 02AC */ lw     $ra, 0x34($sp)
/* 02B0 */ lw     $t8, GOT_gDLL_gameplay($gp)
/* 02B4 */ lw     $a0, 0x14($a1)
/* 02B8 */ sw     $a1, 0x38($sp)
/* 02BC */ lw     $t8, 0x0($t8)
/* 02C0 */ lw     $t9, 0x0($t8)
/* 02C4 */ lw     $t9, 0x68($t9)  # gDLL_gameplay[25]
/* 02C8 */ jalr   $t9
/* 02CC */ nop
/* 02D0 */ lw     $gp, 0x30($sp)
/* 02D4 */ beqz   $v0, .L438
/* 02D8 */ lw     $a1, 0x38($sp)
/* 02DC */ lw     $t2, GOT_gDLL_baddiecontrol($gp)
/* 02E0 */ lui    $at, 0x41A0
/* 02E4 */ mtc1   $at, $f4
/* 02E8 */ lw     $t2, 0x0($t2)
/* 02EC */ addiu  $t0, $zero, 0x6
/* 02F0 */ addiu  $t1, $zero, 0x26
/* 02F4 */ sw     $t1, 0x18($sp)
/* 02F8 */ sw     $t0, 0x10($sp)
/* 02FC */ sw     $zero, 0x14($sp)
/* 0300 */ swc1   $f4, 0x1C($sp)
/* 0304 */ lw     $t3, 0x0($t2)
/* 0308 */ or     $a0, $s1, $zero
/* 030C */ or     $a2, $s0, $zero
/* 0310 */ lw     $t9, 0x58($t3)  # gDLL_baddiecontrol[21]
/* 0314 */ addiu  $a3, $zero, 0x6
/* 0318 */ jalr   $t9
/* 031C */ nop
/* 0320 */ lw     $gp, 0x30($sp)
/* 0324 */ sh     $zero, 0x3B6($s0)
/* 0328 */ sw     $zero, 0x18($sp)
/* 032C */ lw     $t4, GOT_gDLL_amsfx($gp)
/* 0330 */ sw     $zero, 0x14($sp)
/* 0334 */ sw     $zero, 0x10($sp)
/* 0338 */ lw     $t4, 0x0($t4)
/* 033C */ or     $a0, $s1, $zero
/* 0340 */ addiu  $a1, $zero, 0xB20
/* 0344 */ lw     $t5, 0x0($t4)
/* 0348 */ addiu  $a2, $zero, 0x7F
/* 034C */ or     $a3, $zero, $zero
/* 0350 */ lw     $t9, 0xC($t5)  # gDLL_amsfx[2]
/* 0354 */ jalr   $t9
/* 0358 */ nop
/* 035C */ lw     $gp, 0x30($sp)
/* 0360 */ or     $a0, $s1, $zero
/* 0364 */ addiu  $a1, $zero, 0x4
/* 0368 */ lw     $t9, GOT_objSetAnim($gp)
/* 036C */ addiu  $a2, $zero, 0x0
/* 0370 */ addiu  $a3, $zero, 0x10
/* 0374 */ jalr   $t9
/* 0378 */ nop
/* 037C */ lw     $gp, 0x30($sp)
/* 0380 */ sb     $zero, 0x33A($s0)
/* 0384 */ addiu  $t6, $zero, 0xFF
/* 0388 */ sb     $t6, 0x36($s1)
/* 038C */ sh     $zero, 0x3B6($s0)
/* 0390 */ lbu    $t7, 0xAF($s1)
/* 0394 */ ori    $t8, $t7, 0x8
/* 0398 */ b      .L438
/* 039C */ sb     $t8, 0xAF($s1)
.L3A0:
/* 03A0 */ lw     $t0, GOT_gDLL_baddiecontrol($gp)
/* 03A4 */ or     $a0, $s1, $zero
/* 03A8 */ or     $a1, $s0, $zero
/* 03AC */ lw     $t0, 0x0($t0)
/* 03B0 */ or     $a2, $zero, $zero
/* 03B4 */ lw     $t1, 0x0($t0)
/* 03B8 */ lw     $t9, 0x30($t1)  # gDLL_baddiecontrol[11]
/* 03BC */ jalr   $t9
/* 03C0 */ nop
/* 03C4 */ bnez   $v0, .L3D4
/* 03C8 */ lw     $gp, 0x30($sp)
/* 03CC */ b      .L438
/* 03D0 */ sh     $zero, 0x3B6($s0)
.L3D4:
/* 03D4 */ lw     $t9, GOT_text($gp)
/* 03D8 */ or     $a0, $s1, $zero
/* 03DC */ or     $a1, $s0, $zero
/* 03E0 */ addiu  $t9, $t9, %lo(Lunaimar_handleHits)
/* 03E4 */ jalr   $t9
/* 03E8 */ or     $a2, $s0, $zero
/* 03EC */ lh     $t2, 0x3B6($s0)
/* 03F0 */ lw     $gp, 0x30($sp)
/* 03F4 */ bnez   $t2, .L41C
/* 03F8 */ nop
/* 03FC */ lw     $t9, GOT_text($gp)
/* 0400 */ or     $a0, $s1, $zero
/* 0404 */ or     $a1, $s0, $zero
/* 0408 */ addiu  $t9, $t9, %lo(Lunaimar_updateHidden)
/* 040C */ jalr   $t9
/* 0410 */ or     $a2, $s0, $zero
/* 0414 */ b      .L438
/* 0418 */ lw     $gp, 0x30($sp)
.L41C:
/* 041C */ lw     $t9, GOT_text($gp)
/* 0420 */ or     $a0, $s1, $zero
/* 0424 */ or     $a1, $s0, $zero
/* 0428 */ addiu  $t9, $t9, %lo(Lunaimar_updateActive)
/* 042C */ jalr   $t9
/* 0430 */ or     $a2, $s0, $zero
/* 0434 */ lw     $gp, 0x30($sp)
.L438:
/* 0438 */ lw     $ra, 0x34($sp)
.L43C:
/* 043C */ lw     $s0, 0x28($sp)
/* 0440 */ lw     $s1, 0x2C($sp)
/* 0444 */ jr     $ra
/* 0448 */ addiu  $sp, $sp, 0x40

# export 2
glabel Lunaimar_update
/* 044C */ sw     $a0, 0x0($sp)
/* 0450 */ jr     $ra
/* 0454 */ nop

# export 3
glabel Lunaimar_print
/* 0458 */ lui    $gp, 0x0
/* 045C */ ori    $gp, $gp, 0x0
/* 0460 */ nop
/* 0464 */ addiu  $sp, $sp, -0x38
/* 0468 */ sw     $s1, 0x24($sp)
/* 046C */ or     $s1, $a0, $zero
/* 0470 */ sw     $ra, 0x2C($sp)
/* 0474 */ sw     $gp, 0x28($sp)
/* 0478 */ sw     $s0, 0x20($sp)
/* 047C */ sw     $a1, 0x3C($sp)
/* 0480 */ sw     $a2, 0x40($sp)
/* 0484 */ sw     $a3, 0x44($sp)
/* 0488 */ lb     $t6, 0x4F($sp)
/* 048C */ lw     $s0, 0xB8($s1)
/* 0490 */ beql   $t6, $zero, .L634
/* 0494 */ lw     $ra, 0x2C($sp)
/* 0498 */ lw     $t7, 0xDC($s1)
/* 049C */ bnel   $t7, $zero, .L634
/* 04A0 */ lw     $ra, 0x2C($sp)
/* 04A4 */ lh     $t8, 0x3B6($s0)
/* 04A8 */ beql   $t8, $zero, .L634
/* 04AC */ lw     $ra, 0x2C($sp)
/* 04B0 */ lwc1   $f0, 0x3E8($s0)
/* 04B4 */ mtc1   $zero, $f4
/* 04B8 */ addiu  $a3, $zero, 0x1
/* 04BC */ c.eq.s $f4, $f0
/* 04C0 */ nop
/* 04C4 */ bc1t   .L56C
/* 04C8 */ nop
/* 04CC */ cfc1   $t9, $31
/* 04D0 */ ctc1   $a3, $31
/* 04D4 */ addiu  $a0, $zero, 0xC8
/* 04D8 */ or     $a1, $zero, $zero
/* 04DC */ cvt.w.s $f6, $f0
/* 04E0 */ or     $a2, $zero, $zero
/* 04E4 */ lui    $at, 0x4F00
/* 04E8 */ cfc1   $a3, $31
/* 04EC */ nop
/* 04F0 */ andi   $a3, $a3, 0x78
/* 04F4 */ beql   $a3, $zero, .L544
/* 04F8 */ mfc1   $a3, $f6
/* 04FC */ mtc1   $at, $f6
/* 0500 */ addiu  $a3, $zero, 0x1
/* 0504 */ sub.s  $f6, $f0, $f6
/* 0508 */ ctc1   $a3, $31
/* 050C */ nop
/* 0510 */ cvt.w.s $f6, $f6
/* 0514 */ cfc1   $a3, $31
/* 0518 */ nop
/* 051C */ andi   $a3, $a3, 0x78
/* 0520 */ bnez   $a3, .L538
/* 0524 */ nop
/* 0528 */ mfc1   $a3, $f6
/* 052C */ lui    $at, 0x8000
/* 0530 */ b      .L550
/* 0534 */ or     $a3, $a3, $at
.L538:
/* 0538 */ b      .L550
/* 053C */ addiu  $a3, $zero, -0x1
/* 0540 */ mfc1   $a3, $f6
.L544:
/* 0544 */ nop
/* 0548 */ bltz   $a3, .L538
/* 054C */ nop
.L550:
/* 0550 */ ctc1   $t9, $31
/* 0554 */ lw     $t9, GOT_objSetNextColour($gp)
/* 0558 */ andi   $t0, $a3, 0xFF
/* 055C */ or     $a3, $t0, $zero
/* 0560 */ jalr   $t9
/* 0564 */ nop
/* 0568 */ lw     $gp, 0x28($sp)
.L56C:
/* 056C */ lw     $t9, GOT_objDrawModel($gp)
/* 0570 */ lui    $at, 0x3F80
/* 0574 */ mtc1   $at, $f8
/* 0578 */ lw     $t1, 0x48($sp)
/* 057C */ or     $a0, $s1, $zero
/* 0580 */ lw     $a1, 0x3C($sp)
/* 0584 */ lw     $a2, 0x40($sp)
/* 0588 */ lw     $a3, 0x44($sp)
/* 058C */ sw     $t1, 0x10($sp)
/* 0590 */ jalr   $t9
/* 0594 */ swc1   $f8, 0x14($sp)
/* 0598 */ lhu    $v0, 0x3B2($s0)
/* 059C */ lw     $gp, 0x28($sp)
/* 05A0 */ andi   $t2, $v0, 0x60
/* 05A4 */ beqz   $t2, .L630
/* 05A8 */ andi   $t3, $v0, 0x20
/* 05AC */ beqz   $t3, .L608
/* 05B0 */ nop
/* 05B4 */ lw     $t4, GOT_gDLL_partpoints($gp)
/* 05B8 */ addiu  $a2, $s0, 0x3E8
/* 05BC */ sw     $a2, 0x30($sp)
/* 05C0 */ lw     $t4, 0x0($t4)
/* 05C4 */ or     $a0, $s1, $zero
/* 05C8 */ addiu  $a1, $zero, 0x330
/* 05CC */ lw     $t5, 0x0($t4)
/* 05D0 */ lw     $t9, 0xC($t5)  # gDLL_partpoints[2]
/* 05D4 */ jalr   $t9
/* 05D8 */ nop
/* 05DC */ lw     $gp, 0x28($sp)
/* 05E0 */ lw     $a2, 0x30($sp)
/* 05E4 */ or     $a0, $s1, $zero
/* 05E8 */ lw     $t6, GOT_gDLL_partpoints($gp)
/* 05EC */ addiu  $a1, $zero, 0x330
/* 05F0 */ lw     $t6, 0x0($t6)
/* 05F4 */ lw     $t7, 0x0($t6)
/* 05F8 */ lw     $t9, 0xC($t7)  # gDLL_partpoints[2]
/* 05FC */ jalr   $t9
/* 0600 */ nop
/* 0604 */ lw     $gp, 0x28($sp)
.L608:
/* 0608 */ lw     $t8, GOT_gDLL_partpoints($gp)
/* 060C */ or     $a0, $s1, $zero
/* 0610 */ addiu  $a1, $zero, 0x32F
/* 0614 */ lw     $t8, 0x0($t8)
/* 0618 */ addiu  $a2, $s0, 0x3E8
/* 061C */ lw     $t0, 0x0($t8)
/* 0620 */ lw     $t9, 0xC($t0)  # gDLL_partpoints[2]
/* 0624 */ jalr   $t9
/* 0628 */ nop
/* 062C */ lw     $gp, 0x28($sp)
.L630:
/* 0630 */ lw     $ra, 0x2C($sp)
.L634:
/* 0634 */ lw     $s0, 0x20($sp)
/* 0638 */ lw     $s1, 0x24($sp)
/* 063C */ jr     $ra
/* 0640 */ addiu  $sp, $sp, 0x38

# export 4
glabel Lunaimar_free
/* 0644 */ lui    $gp, 0x0
/* 0648 */ ori    $gp, $gp, 0x0
/* 064C */ nop
/* 0650 */ addiu  $sp, $sp, -0x28
/* 0654 */ sw     $ra, 0x1C($sp)
/* 0658 */ sw     $gp, 0x18($sp)
/* 065C */ sw     $a1, 0x2C($sp)
/* 0660 */ lw     $t9, GOT_objFreeObjectType($gp)
/* 0664 */ lw     $t6, 0xB8($a0)
/* 0668 */ sw     $a0, 0x28($sp)
/* 066C */ addiu  $a1, $zero, 0x4
/* 0670 */ jalr   $t9
/* 0674 */ sw     $t6, 0x24($sp)
/* 0678 */ lw     $gp, 0x18($sp)
/* 067C */ lw     $a0, 0x28($sp)
/* 0680 */ lw     $a1, 0x24($sp)
/* 0684 */ lw     $t7, GOT_gDLL_baddiecontrol($gp)
/* 0688 */ addiu  $a2, $zero, 0x20
/* 068C */ lw     $t7, 0x0($t7)
/* 0690 */ lw     $t8, 0x0($t7)
/* 0694 */ lw     $t9, 0x40($t8)  # gDLL_baddiecontrol[15]
/* 0698 */ jalr   $t9
/* 069C */ nop
/* 06A0 */ lw     $gp, 0x18($sp)
/* 06A4 */ lw     $ra, 0x1C($sp)
/* 06A8 */ addiu  $sp, $sp, 0x28
/* 06AC */ jr     $ra
/* 06B0 */ nop

# export 5
glabel Lunaimar_getModelFlags
/* 06B4 */ sw     $a0, 0x0($sp)
/* 06B8 */ addiu  $v0, $zero, 0x49
/* 06BC */ jr     $ra
/* 06C0 */ nop

# export 6
glabel Lunaimar_getStateSize
/* 06C4 */ sw     $a0, 0x0($sp)
/* 06C8 */ sw     $a1, 0x4($sp)
/* 06CC */ addiu  $v0, $zero, 0x414
/* 06D0 */ jr     $ra
/* 06D4 */ nop

# returns the number of the movement state
# export 7
glabel Lunaimar_getMoveState
/* 06D8 */ sw     $a1, 0x4($sp)
/* 06DC */ lw     $v1, 0xB8($a0)
/* 06E0 */ lh     $v0, 0x26C($v1)
/* 06E4 */ jr     $ra
/* 06E8 */ nop

# does nothing
# export 8
glabel Lunaimar_emptyExport8
/* 06EC */ sw     $a0, 0x0($sp)
/* 06F0 */ sw     $a1, 0x4($sp)
/* 06F4 */ sw     $a2, 0x8($sp)
/* 06F8 */ jr     $ra
/* 06FC */ nop

# messages, damage by the side it was hit from, blood particles, fading of the shield object
glabel Lunaimar_handleHits
/* 0700 */ lui    $gp, 0x0
/* 0704 */ ori    $gp, $gp, 0x0
/* 0708 */ nop
/* 070C */ addiu  $sp, $sp, -0x90
/* 0710 */ sw     $s3, 0x3C($sp)
/* 0714 */ sw     $s1, 0x34($sp)
/* 0718 */ sw     $s0, 0x30($sp)
/* 071C */ or     $s0, $a1, $zero
/* 0720 */ or     $s1, $a2, $zero
/* 0724 */ or     $s3, $a0, $zero
/* 0728 */ sw     $ra, 0x4C($sp)
/* 072C */ sw     $gp, 0x48($sp)
/* 0730 */ sw     $s5, 0x44($sp)
/* 0734 */ sw     $s4, 0x40($sp)
/* 0738 */ sw     $s2, 0x38($sp)
/* 073C */ lw     $t7, GOT_data($gp)
/* 0740 */ lw     $t2, GOT_data($gp)
/* 0744 */ lw     $s5, 0x3F4($s0)
/* 0748 */ addiu  $t7, $t7, %lo(data_B8)
/* 074C */ lw     $at, 0x0($t7)
/* 0750 */ lw     $t0, 0x4($t7)
/* 0754 */ addiu  $t6, $sp, 0x84
/* 0758 */ addiu  $t2, $t2, %lo(data_C0)
/* 075C */ sw     $at, 0x0($t6)
/* 0760 */ sw     $t0, 0x4($t6)
/* 0764 */ lw     $t5, 0x4($t2)
/* 0768 */ lw     $at, 0x0($t2)
/* 076C */ addiu  $t1, $sp, 0x7C
/* 0770 */ sw     $t5, 0x4($t1)
/* 0774 */ sw     $at, 0x0($t1)
/* 0778 */ lw     $t9, GOT_objGetPlayer($gp)
/* 077C */ jalr   $t9
/* 0780 */ nop
/* 0784 */ sw     $v0, 0x78($sp)
/* 0788 */ lw     $v1, 0x2C8($s1)
/* 078C */ lw     $gp, 0x48($sp)
/* 0790 */ beqz   $v1, .L800
/* 0794 */ nop
/* 0798 */ lwc1   $f4, 0x18($v1)
/* 079C */ lwc1   $f6, 0x18($s3)
/* 07A0 */ sub.s  $f8, $f4, $f6
/* 07A4 */ swc1   $f8, 0x6C($sp)
/* 07A8 */ lw     $t9, 0x2C8($s1)
/* 07AC */ lwc1   $f16, 0x1C($s3)
/* 07B0 */ lwc1   $f10, 0x1C($t9)
/* 07B4 */ lw     $t9, GOT_sqrtf($gp)
/* 07B8 */ sub.s  $f18, $f10, $f16
/* 07BC */ lwc1   $f10, 0x6C($sp)
/* 07C0 */ swc1   $f18, 0x70($sp)
/* 07C4 */ lw     $t8, 0x2C8($s1)
/* 07C8 */ lwc1   $f6, 0x20($s3)
/* 07CC */ mul.s  $f16, $f10, $f10
/* 07D0 */ lwc1   $f4, 0x20($t8)
/* 07D4 */ lwc1   $f18, 0x70($sp)
/* 07D8 */ sub.s  $f8, $f4, $f6
/* 07DC */ mul.s  $f4, $f18, $f18
/* 07E0 */ swc1   $f8, 0x74($sp)
/* 07E4 */ lwc1   $f8, 0x74($sp)
/* 07E8 */ mul.s  $f10, $f8, $f8
/* 07EC */ add.s  $f6, $f16, $f4
/* 07F0 */ jalr   $t9
/* 07F4 */ add.s  $f12, $f10, $f6
/* 07F8 */ lw     $gp, 0x48($sp)
/* 07FC */ swc1   $f0, 0x2B8($s1)
.L800:
/* 0800 */ lw     $t7, GOT_gDLL_baddiecontrol($gp)
/* 0804 */ lh     $a3, 0x39E($s0)
/* 0808 */ addiu  $t6, $zero, 0x4
/* 080C */ lw     $t7, 0x0($t7)
/* 0810 */ sw     $t6, 0x1C($sp)
/* 0814 */ sw     $zero, 0x18($sp)
/* 0818 */ sw     $zero, 0x14($sp)
/* 081C */ sw     $zero, 0x10($sp)
/* 0820 */ lw     $t0, 0x0($t7)
/* 0824 */ addiu  $s2, $s0, 0x34C
/* 0828 */ or     $a2, $s2, $zero
/* 082C */ lw     $t9, 0x54($t0)  # gDLL_baddiecontrol[20]
/* 0830 */ or     $a0, $s3, $zero
/* 0834 */ or     $a1, $s1, $zero
/* 0838 */ jalr   $t9
/* 083C */ nop
/* 0840 */ lw     $gp, 0x48($sp)
/* 0844 */ addiu  $t4, $sp, 0x60
/* 0848 */ addiu  $t3, $sp, 0x5E
/* 084C */ lw     $t1, GOT_gDLL_baddiecontrol($gp)
/* 0850 */ sw     $t3, 0x14($sp)
/* 0854 */ sw     $t4, 0x10($sp)
/* 0858 */ lw     $t1, 0x0($t1)
/* 085C */ or     $a0, $s3, $zero
/* 0860 */ lw     $a1, 0x78($sp)
/* 0864 */ lw     $t2, 0x0($t1)
/* 0868 */ addiu  $a2, $zero, 0x4
/* 086C */ addiu  $a3, $sp, 0x62
/* 0870 */ lw     $t9, 0x14($t2)  # gDLL_baddiecontrol[4]
/* 0874 */ jalr   $t9
/* 0878 */ nop
/* 087C */ lhu    $v0, 0x62($sp)
/* 0880 */ lw     $gp, 0x48($sp)
/* 0884 */ addiu  $at, $zero, 0x1
/* 0888 */ beq    $v0, $at, .L89C
/* 088C */ lw     $v1, GOT_gDLL_baddiecontrol($gp)
/* 0890 */ addiu  $at, $zero, 0x2
/* 0894 */ bne    $v0, $at, .LAA4
/* 0898 */ addiu  $t5, $zero, 0x1
.L89C:
/* 089C */ lh     $a3, 0x39E($s0)
/* 08A0 */ lw     $s4, GOT_bss($gp)
/* 08A4 */ lw     $t5, GOT_data($gp)
/* 08A8 */ lw     $t8, GOT_data($gp)
/* 08AC */ lw     $t0, 0x0($v1)
/* 08B0 */ addiu  $t6, $zero, 0x1
/* 08B4 */ addiu  $t7, $s0, 0x3A8
/* 08B8 */ addiu  $s4, $s4, %lo(bss_30)
/* 08BC */ addiu  $t5, $t5, %lo(data_2C)
/* 08C0 */ addiu  $t8, $t8, %lo(data_9C)
/* 08C4 */ sw     $t8, 0x14($sp)
/* 08C8 */ sw     $t5, 0x10($sp)
/* 08CC */ sw     $s4, 0x20($sp)
/* 08D0 */ sw     $t7, 0x1C($sp)
/* 08D4 */ sw     $t6, 0x18($sp)
/* 08D8 */ lw     $t4, 0x0($t0)
/* 08DC */ or     $a0, $s3, $zero
/* 08E0 */ or     $a1, $s1, $zero
/* 08E4 */ lw     $t9, 0x50($t4)  # gDLL_baddiecontrol[19]
/* 08E8 */ or     $a2, $s2, $zero
/* 08EC */ jalr   $t9
/* 08F0 */ nop
/* 08F4 */ beqz   $v0, .LB0C
/* 08F8 */ lw     $gp, 0x48($sp)
/* 08FC */ addiu  $s0, $zero, 0x32
/* 0900 */ lw     $s1, GOT_gDLL_partfx($gp)
.L904:
/* 0904 */ lw     $t1, 0x0($s1)
/* 0908 */ addiu  $t3, $zero, -0x1
/* 090C */ sw     $t3, 0x10($sp)
/* 0910 */ sw     $zero, 0x14($sp)
/* 0914 */ lw     $t2, 0x0($t1)
/* 0918 */ or     $a0, $s3, $zero
/* 091C */ addiu  $a1, $zero, 0x711
/* 0920 */ lw     $t9, 0x8($t2)  # gDLL_partfx[1]
/* 0924 */ or     $a2, $zero, $zero
/* 0928 */ addiu  $a3, $zero, 0x4
/* 092C */ jalr   $t9
/* 0930 */ nop
/* 0934 */ addiu  $s0, $s0, -0x1
/* 0938 */ bnez   $s0, .L904
/* 093C */ lw     $gp, 0x48($sp)
/* 0940 */ lw     $t8, 0x0($s1)
/* 0944 */ addiu  $t5, $zero, -0x1
/* 0948 */ sw     $t5, 0x10($sp)
/* 094C */ sw     $zero, 0x14($sp)
/* 0950 */ lw     $t6, 0x0($t8)
/* 0954 */ or     $a0, $s3, $zero
/* 0958 */ addiu  $a1, $zero, 0x713
/* 095C */ lw     $t9, 0x8($t6)  # gDLL_partfx[1]
/* 0960 */ or     $a2, $zero, $zero
/* 0964 */ addiu  $a3, $zero, 0x2
/* 0968 */ jalr   $t9
/* 096C */ nop
/* 0970 */ lw     $t7, 0x78($sp)
/* 0974 */ lw     $gp, 0x48($sp)
/* 0978 */ lw     $a0, 0xC8($t7)
/* 097C */ lw     $t0, 0x68($a0)
/* 0980 */ lw     $t4, 0x0($t0)
/* 0984 */ lw     $t9, 0x50($t4)
/* 0988 */ jalr   $t9
/* 098C */ nop
/* 0990 */ slti   $at, $v0, 0x4
/* 0994 */ lw     $gp, 0x48($sp)
/* 0998 */ bnez   $at, .L9A4
/* 099C */ or     $v1, $v0, $zero
/* 09A0 */ addiu  $v1, $zero, 0x3
.L9A4:
/* 09A4 */ sll    $s2, $v1, 1
/* 09A8 */ addiu  $t3, $sp, 0x84
/* 09AC */ addu   $t1, $s2, $t3
/* 09B0 */ lh     $t2, 0x0($t1)
/* 09B4 */ lw     $at, GOT_bss($gp)
/* 09B8 */ addiu  $t5, $zero, -0x1
/* 09BC */ mtc1   $t2, $f18
/* 09C0 */ sw     $t5, 0x10($sp)
/* 09C4 */ sw     $zero, 0x14($sp)
/* 09C8 */ cvt.s.w $f16, $f18
/* 09CC */ lui    $a3, 0x20
/* 09D0 */ ori    $a3, $a3, 0x1
/* 09D4 */ or     $a0, $s3, $zero
/* 09D8 */ addiu  $a1, $zero, 0x323
/* 09DC */ or     $a2, $s4, $zero
/* 09E0 */ swc1   $f16, %lo(bss_38)($at)
/* 09E4 */ lw     $t8, 0x0($s1)
/* 09E8 */ lw     $t6, 0x0($t8)
/* 09EC */ lw     $t9, 0x8($t6)  # gDLL_partfx[1]
/* 09F0 */ jalr   $t9
/* 09F4 */ nop
/* 09F8 */ lw     $gp, 0x48($sp)
/* 09FC */ lwc1   $f8, 0xC($s3)
/* 0A00 */ addiu  $t7, $sp, 0x7C
/* 0A04 */ lw     $at, GOT_bss($gp)
/* 0A08 */ addu   $t0, $s2, $t7
/* 0A0C */ addiu  $s2, $zero, 0x4
/* 0A10 */ lwc1   $f4, %lo(bss_3C)($at)
/* 0A14 */ or     $s0, $zero, $zero
/* 0A18 */ sub.s  $f10, $f4, $f8
/* 0A1C */ swc1   $f10, %lo(bss_3C)($at)
/* 0A20 */ lw     $at, GOT_bss($gp)
/* 0A24 */ lwc1   $f18, 0x10($s3)
/* 0A28 */ lwc1   $f6, %lo(bss_40)($at)
/* 0A2C */ sub.s  $f16, $f6, $f18
/* 0A30 */ swc1   $f16, %lo(bss_40)($at)
/* 0A34 */ lw     $at, GOT_bss($gp)
/* 0A38 */ lwc1   $f8, 0x14($s3)
/* 0A3C */ lwc1   $f4, %lo(bss_44)($at)
/* 0A40 */ sub.s  $f10, $f4, $f8
/* 0A44 */ swc1   $f10, %lo(bss_44)($at)
/* 0A48 */ lh     $t4, 0x0($t0)
/* 0A4C */ lw     $at, GOT_bss($gp)
/* 0A50 */ mtc1   $t4, $f6
/* 0A54 */ nop
/* 0A58 */ cvt.s.w $f18, $f6
/* 0A5C */ swc1   $f18, %lo(bss_38)($at)
.LA60:
/* 0A60 */ lw     $t1, 0x0($s1)
/* 0A64 */ addiu  $t3, $zero, -0x1
/* 0A68 */ sw     $t3, 0x10($sp)
/* 0A6C */ sw     $zero, 0x14($sp)
/* 0A70 */ lw     $t2, 0x0($t1)
/* 0A74 */ or     $a0, $s3, $zero
/* 0A78 */ addiu  $a1, $zero, 0x324
/* 0A7C */ lw     $t9, 0x8($t2)  # gDLL_partfx[1]
/* 0A80 */ or     $a2, $s4, $zero
/* 0A84 */ addiu  $a3, $zero, 0x2
/* 0A88 */ jalr   $t9
/* 0A8C */ nop
/* 0A90 */ addiu  $s0, $s0, 0x1
/* 0A94 */ bne    $s0, $s2, .LA60
/* 0A98 */ lw     $gp, 0x48($sp)
/* 0A9C */ b      .LB10
/* 0AA0 */ lw     $v0, 0x14($s5)
.LAA4:
/* 0AA4 */ lh     $a3, 0x39E($s0)
/* 0AA8 */ lw     $s4, GOT_bss($gp)
/* 0AAC */ lw     $t6, 0x0($v1)
/* 0AB0 */ addiu  $t8, $s0, 0x3A8
/* 0AB4 */ addiu  $s4, $s4, %lo(bss_30)
/* 0AB8 */ sw     $s4, 0x20($sp)
/* 0ABC */ sw     $t8, 0x1C($sp)
/* 0AC0 */ sw     $t5, 0x18($sp)
/* 0AC4 */ sw     $zero, 0x14($sp)
/* 0AC8 */ sw     $zero, 0x10($sp)
/* 0ACC */ lw     $t7, 0x0($t6)
/* 0AD0 */ or     $a0, $s3, $zero
/* 0AD4 */ or     $a1, $s1, $zero
/* 0AD8 */ lw     $t9, 0x50($t7)  # gDLL_baddiecontrol[19]
/* 0ADC */ or     $a2, $s2, $zero
/* 0AE0 */ jalr   $t9
/* 0AE4 */ nop
/* 0AE8 */ beqz   $v0, .LB0C
/* 0AEC */ lw     $gp, 0x48($sp)
/* 0AF0 */ lw     $t9, GOT_text($gp)
/* 0AF4 */ or     $a0, $s3, $zero
/* 0AF8 */ or     $a1, $s5, $zero
/* 0AFC */ addiu  $t9, $t9, %lo(Lunaimar_showShield)
/* 0B00 */ jalr   $t9
/* 0B04 */ nop
/* 0B08 */ lw     $gp, 0x48($sp)
.LB0C:
/* 0B0C */ lw     $v0, 0x14($s5)
.LB10:
/* 0B10 */ beql   $v0, $zero, .LC24
/* 0B14 */ lw     $ra, 0x4C($sp)
/* 0B18 */ mtc1   $zero, $f2
/* 0B1C */ lwc1   $f0, 0xC($s5)
/* 0B20 */ addiu  $a1, $zero, 0x1
/* 0B24 */ c.le.s $f0, $f2
/* 0B28 */ nop
/* 0B2C */ bc1fl  .LB44
/* 0B30 */ cfc1   $t0, $31
/* 0B34 */ sb     $zero, 0x36($v0)
/* 0B38 */ b      .LC20
/* 0B3C */ swc1   $f2, 0xC($s5)
/* 0B40 */ cfc1   $t0, $31
.LB44:
/* 0B44 */ ctc1   $a1, $31
/* 0B48 */ or     $a0, $zero, $zero
/* 0B4C */ lui    $at, 0x4F00
/* 0B50 */ cvt.w.s $f16, $f0
/* 0B54 */ cfc1   $a1, $31
/* 0B58 */ nop
/* 0B5C */ andi   $a1, $a1, 0x78
/* 0B60 */ beql   $a1, $zero, .LBB0
/* 0B64 */ mfc1   $a1, $f16
/* 0B68 */ mtc1   $at, $f16
/* 0B6C */ addiu  $a1, $zero, 0x1
/* 0B70 */ sub.s  $f16, $f0, $f16
/* 0B74 */ ctc1   $a1, $31
/* 0B78 */ nop
/* 0B7C */ cvt.w.s $f16, $f16
/* 0B80 */ cfc1   $a1, $31
/* 0B84 */ nop
/* 0B88 */ andi   $a1, $a1, 0x78
/* 0B8C */ bnez   $a1, .LBA4
/* 0B90 */ nop
/* 0B94 */ mfc1   $a1, $f16
/* 0B98 */ lui    $at, 0x8000
/* 0B9C */ b      .LBBC
/* 0BA0 */ or     $a1, $a1, $at
.LBA4:
/* 0BA4 */ b      .LBBC
/* 0BA8 */ addiu  $a1, $zero, -0x1
/* 0BAC */ mfc1   $a1, $f16
.LBB0:
/* 0BB0 */ nop
/* 0BB4 */ bltz   $a1, .LBA4
/* 0BB8 */ nop
.LBBC:
/* 0BBC */ lw     $t9, GOT_mathRnd($gp)
/* 0BC0 */ ctc1   $t0, $31
/* 0BC4 */ andi   $t4, $a1, 0xFF
/* 0BC8 */ jalr   $t9
/* 0BCC */ or     $a1, $t4, $zero
/* 0BD0 */ lw     $t3, 0x14($s5)
/* 0BD4 */ lw     $gp, 0x48($sp)
/* 0BD8 */ sb     $v0, 0x36($t3)
/* 0BDC */ lw     $t2, 0x14($s5)
/* 0BE0 */ lh     $t1, 0x4($s3)
/* 0BE4 */ lw     $at, GOT_D_8008C958($gp)
/* 0BE8 */ sh     $t1, 0x4($t2)
/* 0BEC */ lw     $t8, 0x14($s5)
/* 0BF0 */ lh     $t5, 0x2($s3)
/* 0BF4 */ sh     $t5, 0x2($t8)
/* 0BF8 */ lw     $t7, 0x14($s5)
/* 0BFC */ lh     $t6, 0x0($s3)
/* 0C00 */ sh     $t6, 0x0($t7)
/* 0C04 */ lwc1   $f4, 0x0($at)
/* 0C08 */ lui    $at, 0x4080
/* 0C0C */ mtc1   $at, $f8
/* 0C10 */ lwc1   $f6, 0xC($s5)
/* 0C14 */ mul.s  $f10, $f4, $f8
/* 0C18 */ sub.s  $f18, $f6, $f10
/* 0C1C */ swc1   $f18, 0xC($s5)
.LC20:
/* 0C20 */ lw     $ra, 0x4C($sp)
.LC24:
/* 0C24 */ lw     $s0, 0x30($sp)
/* 0C28 */ lw     $s1, 0x34($sp)
/* 0C2C */ lw     $s2, 0x38($sp)
/* 0C30 */ lw     $s3, 0x3C($sp)
/* 0C34 */ lw     $s4, 0x40($sp)
/* 0C38 */ lw     $s5, 0x44($sp)
/* 0C3C */ jr     $ra
/* 0C40 */ addiu  $sp, $sp, 0x90

# while visible: picks player or sidekick as target, turns to it, runs the state machines
glabel Lunaimar_updateActive
/* 0C44 */ lui    $gp, 0x0
/* 0C48 */ ori    $gp, $gp, 0x0
/* 0C4C */ nop
/* 0C50 */ addiu  $sp, $sp, -0x58
/* 0C54 */ sw     $s3, 0x2C($sp)
/* 0C58 */ sw     $s2, 0x28($sp)
/* 0C5C */ sw     $s0, 0x20($sp)
/* 0C60 */ or     $s0, $a0, $zero
/* 0C64 */ or     $s2, $a1, $zero
/* 0C68 */ or     $s3, $a2, $zero
/* 0C6C */ sw     $ra, 0x34($sp)
/* 0C70 */ sw     $gp, 0x30($sp)
/* 0C74 */ sw     $s1, 0x24($sp)
/* 0C78 */ lw     $t9, GOT_objGetSidekick($gp)
/* 0C7C */ lw     $v1, 0x3F4($s2)
/* 0C80 */ jalr   $t9
/* 0C84 */ sw     $v1, 0x54($sp)
/* 0C88 */ lw     $gp, 0x30($sp)
/* 0C8C */ or     $s1, $v0, $zero
/* 0C90 */ or     $a0, $s0, $zero
/* 0C94 */ lw     $t9, GOT_objFindTexture($gp)
/* 0C98 */ or     $a1, $zero, $zero
/* 0C9C */ or     $a2, $zero, $zero
/* 0CA0 */ jalr   $t9
/* 0CA4 */ nop
/* 0CA8 */ lw     $v1, 0x54($sp)
/* 0CAC */ sw     $v0, 0x3C($sp)
/* 0CB0 */ lw     $gp, 0x30($sp)
/* 0CB4 */ lh     $t6, 0x12($v1)
/* 0CB8 */ addiu  $t7, $t6, 0x1000
/* 0CBC */ sh     $t7, 0x12($v1)
/* 0CC0 */ lw     $t9, GOT_mathSinF($gp)
/* 0CC4 */ lh     $a0, 0x12($v1)
/* 0CC8 */ jalr   $t9
/* 0CCC */ nop
/* 0CD0 */ lui    $at, 0x3F80
/* 0CD4 */ mtc1   $at, $f4
/* 0CD8 */ lui    $at, 0x42FE
/* 0CDC */ mtc1   $at, $f8
/* 0CE0 */ add.s  $f6, $f0, $f4
/* 0CE4 */ lw     $t0, 0x3C($sp)
/* 0CE8 */ lw     $gp, 0x30($sp)
/* 0CEC */ mul.s  $f10, $f6, $f8
/* 0CF0 */ trunc.w.s $f16, $f10
/* 0CF4 */ mfc1   $t9, $f16
/* 0CF8 */ nop
/* 0CFC */ sw     $t9, 0x0($t0)
/* 0D00 */ lwc1   $f4, 0x18($s0)
/* 0D04 */ lwc1   $f18, 0x18($s1)
/* 0D08 */ lw     $t9, GOT_sqrtf($gp)
/* 0D0C */ sub.s  $f6, $f18, $f4
/* 0D10 */ swc1   $f6, 0x44($sp)
/* 0D14 */ lwc1   $f10, 0x1C($s0)
/* 0D18 */ lwc1   $f8, 0x1C($s1)
/* 0D1C */ sub.s  $f16, $f8, $f10
/* 0D20 */ lwc1   $f8, 0x44($sp)
/* 0D24 */ swc1   $f16, 0x48($sp)
/* 0D28 */ lwc1   $f4, 0x20($s0)
/* 0D2C */ lwc1   $f18, 0x20($s1)
/* 0D30 */ mul.s  $f10, $f8, $f8
/* 0D34 */ lwc1   $f16, 0x48($sp)
/* 0D38 */ sub.s  $f6, $f18, $f4
/* 0D3C */ mul.s  $f18, $f16, $f16
/* 0D40 */ swc1   $f6, 0x4C($sp)
/* 0D44 */ lwc1   $f6, 0x4C($sp)
/* 0D48 */ mul.s  $f8, $f6, $f6
/* 0D4C */ add.s  $f4, $f10, $f18
/* 0D50 */ jalr   $t9
/* 0D54 */ add.s  $f12, $f8, $f4
/* 0D58 */ swc1   $f0, 0x40($sp)
/* 0D5C */ lw     $t1, 0x68($s1)
/* 0D60 */ lw     $gp, 0x30($sp)
/* 0D64 */ or     $a0, $s1, $zero
/* 0D68 */ lw     $t2, 0x0($t1)
/* 0D6C */ lw     $t9, 0x64($t2)
/* 0D70 */ jalr   $t9
/* 0D74 */ nop
/* 0D78 */ beqz   $v0, .LDC4
/* 0D7C */ lw     $gp, 0x30($sp)
/* 0D80 */ lhu    $t3, 0x3E2($s2)
/* 0D84 */ lwc1   $f16, 0x40($sp)
/* 0D88 */ lui    $at, 0x4F80
/* 0D8C */ mtc1   $t3, $f10
/* 0D90 */ bgez   $t3, .LDA4
/* 0D94 */ cvt.s.w $f18, $f10
/* 0D98 */ mtc1   $at, $f6
/* 0D9C */ nop
/* 0DA0 */ add.s  $f18, $f18, $f6
.LDA4:
/* 0DA4 */ c.lt.s $f16, $f18
/* 0DA8 */ nop
/* 0DAC */ bc1fl  .LDC8
/* 0DB0 */ lhu    $t6, 0x3B2($s2)
/* 0DB4 */ lhu    $t4, 0x3B2($s2)
/* 0DB8 */ ori    $t5, $t4, 0x4
/* 0DBC */ b      .LDD0
/* 0DC0 */ sh     $t5, 0x3B2($s2)
.LDC4:
/* 0DC4 */ lhu    $t6, 0x3B2($s2)
.LDC8:
/* 0DC8 */ andi   $t7, $t6, 0xFFFB
/* 0DCC */ sh     $t7, 0x3B2($s2)
.LDD0:
/* 0DD0 */ lhu    $t8, 0x3B2($s2)
/* 0DD4 */ andi   $t0, $t8, 0x4
/* 0DD8 */ beqz   $t0, .LDE8
/* 0DDC */ nop
/* 0DE0 */ b      .LDFC
/* 0DE4 */ sw     $s1, 0x2C8($s3)
.LDE8:
/* 0DE8 */ lw     $t9, GOT_objGetPlayer($gp)
/* 0DEC */ jalr   $t9
/* 0DF0 */ nop
/* 0DF4 */ lw     $gp, 0x30($sp)
/* 0DF8 */ sw     $v0, 0x2C8($s3)
.LDFC:
/* 0DFC */ lw     $t9, GOT_text($gp)
/* 0E00 */ or     $a0, $s0, $zero
/* 0E04 */ or     $a1, $s2, $zero
/* 0E08 */ addiu  $t9, $t9, %lo(Lunaimar_handleAnimEvents)
/* 0E0C */ jalr   $t9
/* 0E10 */ or     $a2, $s3, $zero
/* 0E14 */ lw     $gp, 0x30($sp)
/* 0E18 */ or     $a0, $s0, $zero
/* 0E1C */ or     $a1, $s3, $zero
/* 0E20 */ lw     $t1, GOT_gDLL_baddiecontrol($gp)
/* 0E24 */ addiu  $a2, $zero, 0x0
/* 0E28 */ addiu  $a3, $zero, -0x1
/* 0E2C */ lw     $t1, 0x0($t1)
/* 0E30 */ lw     $t2, 0x0($t1)
/* 0E34 */ lw     $t9, 0x2C($t2)  # gDLL_baddiecontrol[10]
/* 0E38 */ jalr   $t9
/* 0E3C */ nop
/* 0E40 */ lw     $gp, 0x30($sp)
/* 0E44 */ or     $a0, $s0, $zero
/* 0E48 */ or     $a1, $s3, $zero
/* 0E4C */ lw     $t3, GOT_gDLL_objfsa($gp)
/* 0E50 */ lw     $s1, GOT_D_8008C958($gp)
/* 0E54 */ addiu  $a3, $zero, 0x5
/* 0E58 */ lw     $t3, 0x0($t3)
/* 0E5C */ lw     $a2, 0x0($s1)
/* 0E60 */ lw     $t4, 0x0($t3)
/* 0E64 */ lw     $t9, 0x30($t4)  # gDLL_objfsa[11]
/* 0E68 */ jalr   $t9
/* 0E6C */ nop
/* 0E70 */ lw     $gp, 0x30($sp)
/* 0E74 */ lw     $t5, 0xC0($s0)
/* 0E78 */ or     $a0, $s0, $zero
/* 0E7C */ lw     $t8, GOT_gDLL_objfsa($gp)
/* 0E80 */ lw     $t6, GOT_bss($gp)
/* 0E84 */ lw     $t7, GOT_bss($gp)
/* 0E88 */ sw     $t5, 0x3AC($s2)
/* 0E8C */ sw     $zero, 0xC0($s0)
/* 0E90 */ lw     $t8, 0x0($t8)
/* 0E94 */ addiu  $t6, $t6, %lo(bss_0)
/* 0E98 */ addiu  $t7, $t7, %lo(bss_18)
/* 0E9C */ sw     $t7, 0x14($sp)
/* 0EA0 */ sw     $t6, 0x10($sp)
/* 0EA4 */ lw     $t0, 0x0($t8)
/* 0EA8 */ lwc1   $f0, 0x0($s1)
/* 0EAC */ or     $a1, $s3, $zero
/* 0EB0 */ lw     $t9, 0x8($t0)  # gDLL_objfsa[1]
/* 0EB4 */ mfc1   $a2, $f0
/* 0EB8 */ mfc1   $a3, $f0
/* 0EBC */ jalr   $t9
/* 0EC0 */ nop
/* 0EC4 */ lw     $t1, 0x3AC($s2)
/* 0EC8 */ lw     $gp, 0x30($sp)
/* 0ECC */ sw     $t1, 0xC0($s0)
/* 0ED0 */ lw     $ra, 0x34($sp)
/* 0ED4 */ lw     $s0, 0x20($sp)
/* 0ED8 */ lw     $s1, 0x24($sp)
/* 0EDC */ lw     $s2, 0x28($sp)
/* 0EE0 */ lw     $s3, 0x2C($sp)
/* 0EE4 */ jr     $ra
/* 0EE8 */ addiu  $sp, $sp, 0x58

# while hidden: random noises and particles; appears when it finds a target
glabel Lunaimar_updateHidden
/* 0EEC */ lui    $gp, 0x0
/* 0EF0 */ ori    $gp, $gp, 0x0
/* 0EF4 */ nop
/* 0EF8 */ addiu  $sp, $sp, -0x40
/* 0EFC */ sw     $s1, 0x34($sp)
/* 0F00 */ or     $s1, $a1, $zero
/* 0F04 */ sw     $ra, 0x3C($sp)
/* 0F08 */ sw     $gp, 0x38($sp)
/* 0F0C */ sw     $s0, 0x30($sp)
/* 0F10 */ sw     $a0, 0x40($sp)
/* 0F14 */ sw     $a2, 0x48($sp)
/* 0F18 */ lw     $s0, 0x3F4($s1)
/* 0F1C */ lw     $at, GOT_D_8008C958($gp)
/* 0F20 */ mtc1   $zero, $f10
/* 0F24 */ lwc1   $f4, 0x0($s0)
/* 0F28 */ lwc1   $f6, 0x0($at)
/* 0F2C */ sub.s  $f8, $f4, $f6
/* 0F30 */ swc1   $f8, 0x0($s0)
/* 0F34 */ lwc1   $f16, 0x0($s0)
/* 0F38 */ c.le.s $f16, $f10
/* 0F3C */ nop
/* 0F40 */ bc1f   .LFCC
/* 0F44 */ nop
/* 0F48 */ lw     $t9, GOT_mathRnd($gp)
/* 0F4C */ addiu  $a0, $zero, 0x2
/* 0F50 */ addiu  $a1, $zero, 0x3
/* 0F54 */ jalr   $t9
/* 0F58 */ nop
/* 0F5C */ lw     $gp, 0x38($sp)
/* 0F60 */ sll    $t6, $v0, 1
/* 0F64 */ lw     $a0, 0x40($sp)
/* 0F68 */ lw     $t7, GOT_data($gp)
/* 0F6C */ lw     $t9, GOT_gDLL_amsfx($gp)
/* 0F70 */ addiu  $a2, $zero, 0x30
/* 0F74 */ addiu  $t7, $t7, %lo(data_0)
/* 0F78 */ addu   $t8, $t6, $t7
/* 0F7C */ lhu    $a1, 0x0($t8)
/* 0F80 */ lw     $t9, 0x0($t9)
/* 0F84 */ sw     $zero, 0x18($sp)
/* 0F88 */ sw     $zero, 0x14($sp)
/* 0F8C */ sw     $zero, 0x10($sp)
/* 0F90 */ lw     $t0, 0x0($t9)
/* 0F94 */ addiu  $a3, $s1, 0x3A8
/* 0F98 */ lw     $t9, 0xC($t0)  # gDLL_amsfx[2]
/* 0F9C */ jalr   $t9
/* 0FA0 */ nop
/* 0FA4 */ lw     $gp, 0x38($sp)
/* 0FA8 */ addiu  $a0, $zero, 0xA0
/* 0FAC */ addiu  $a1, $zero, 0x12C
/* 0FB0 */ lw     $t9, GOT_mathRnd($gp)
/* 0FB4 */ jalr   $t9
/* 0FB8 */ nop
/* 0FBC */ mtc1   $v0, $f18
/* 0FC0 */ lw     $gp, 0x38($sp)
/* 0FC4 */ cvt.s.w $f4, $f18
/* 0FC8 */ swc1   $f4, 0x0($s0)
.LFCC:
/* 0FCC */ lw     $at, GOT_D_8008C958($gp)
/* 0FD0 */ lwc1   $f6, 0x4($s0)
/* 0FD4 */ mtc1   $zero, $f16
/* 0FD8 */ lwc1   $f8, 0x0($at)
/* 0FDC */ sub.s  $f10, $f6, $f8
/* 0FE0 */ swc1   $f10, 0x4($s0)
/* 0FE4 */ lwc1   $f18, 0x4($s0)
/* 0FE8 */ c.le.s $f18, $f16
/* 0FEC */ nop
/* 0FF0 */ bc1fl  .L10A4
/* 0FF4 */ lwc1   $f0, 0x8($s0)
/* 0FF8 */ lw     $t9, GOT_mathRnd($gp)
/* 0FFC */ or     $a0, $zero, $zero
/* 1000 */ addiu  $a1, $zero, 0x1
/* 1004 */ jalr   $t9
/* 1008 */ nop
/* 100C */ lw     $gp, 0x38($sp)
/* 1010 */ sll    $t1, $v0, 1
/* 1014 */ lw     $a0, 0x40($sp)
/* 1018 */ lw     $t2, GOT_data($gp)
/* 101C */ lw     $t4, GOT_gDLL_amsfx($gp)
/* 1020 */ addiu  $a2, $zero, 0x7F
/* 1024 */ addiu  $t2, $t2, %lo(data_8)
/* 1028 */ addu   $t3, $t1, $t2
/* 102C */ lhu    $a1, 0x0($t3)
/* 1030 */ lw     $t4, 0x0($t4)
/* 1034 */ sw     $zero, 0x18($sp)
/* 1038 */ sw     $zero, 0x14($sp)
/* 103C */ sw     $zero, 0x10($sp)
/* 1040 */ lw     $t5, 0x0($t4)
/* 1044 */ or     $a3, $zero, $zero
/* 1048 */ lw     $t9, 0xC($t5)  # gDLL_amsfx[2]
/* 104C */ jalr   $t9
/* 1050 */ nop
/* 1054 */ lw     $gp, 0x38($sp)
/* 1058 */ addiu  $a0, $zero, 0xFA
/* 105C */ addiu  $a1, $zero, 0x1F4
/* 1060 */ lw     $t9, GOT_mathRnd($gp)
/* 1064 */ jalr   $t9
/* 1068 */ nop
/* 106C */ mtc1   $v0, $f4
/* 1070 */ lw     $gp, 0x38($sp)
/* 1074 */ addiu  $a0, $zero, 0x1E
/* 1078 */ cvt.s.w $f6, $f4
/* 107C */ addiu  $a1, $zero, 0x46
/* 1080 */ swc1   $f6, 0x4($s0)
/* 1084 */ lw     $t9, GOT_mathRnd($gp)
/* 1088 */ jalr   $t9
/* 108C */ nop
/* 1090 */ mtc1   $v0, $f8
/* 1094 */ lw     $gp, 0x38($sp)
/* 1098 */ cvt.s.w $f10, $f8
/* 109C */ swc1   $f10, 0x8($s0)
/* 10A0 */ lwc1   $f0, 0x8($s0)
.L10A4:
/* 10A4 */ mtc1   $zero, $f16
/* 10A8 */ nop
/* 10AC */ c.lt.s $f16, $f0
/* 10B0 */ nop
/* 10B4 */ bc1fl  .L110C
/* 10B8 */ lhu    $t1, 0x3E2($s1)
/* 10BC */ lw     $at, GOT_D_8008C958($gp)
/* 10C0 */ lw     $t8, GOT_gDLL_partfx($gp)
/* 10C4 */ addiu  $t6, $zero, -0x1
/* 10C8 */ lwc1   $f18, 0x0($at)
/* 10CC */ addiu  $t7, $s0, 0x8
/* 10D0 */ addiu  $a1, $zero, 0x718
/* 10D4 */ sub.s  $f4, $f0, $f18
/* 10D8 */ or     $a2, $zero, $zero
/* 10DC */ addiu  $a3, $zero, 0x2
/* 10E0 */ swc1   $f4, 0x8($s0)
/* 10E4 */ lw     $t8, 0x0($t8)
/* 10E8 */ sw     $t7, 0x14($sp)
/* 10EC */ sw     $t6, 0x10($sp)
/* 10F0 */ lw     $t0, 0x0($t8)
/* 10F4 */ lw     $a0, 0x40($sp)
/* 10F8 */ lw     $t9, 0x8($t0)  # gDLL_partfx[1]
/* 10FC */ jalr   $t9
/* 1100 */ nop
/* 1104 */ lw     $gp, 0x38($sp)
/* 1108 */ lhu    $t1, 0x3E2($s1)
.L110C:
/* 110C */ lw     $s0, GOT_gDLL_baddiecontrol($gp)
/* 1110 */ lw     $a0, 0x40($sp)
/* 1114 */ mtc1   $t1, $f6
/* 1118 */ lw     $a1, 0x48($sp)
/* 111C */ bgez   $t1, .L1134
/* 1120 */ cvt.s.w $f6, $f6
/* 1124 */ lui    $at, 0x4F80
/* 1128 */ mtc1   $at, $f8
/* 112C */ nop
/* 1130 */ add.s  $f6, $f6, $f8
.L1134:
/* 1134 */ lw     $t2, 0x0($s0)
/* 1138 */ mfc1   $a2, $f6
/* 113C */ ori    $a3, $zero, 0x8000
/* 1140 */ lw     $t3, 0x0($t2)
/* 1144 */ lw     $t9, 0x48($t3)  # gDLL_baddiecontrol[17]
/* 1148 */ jalr   $t9
/* 114C */ nop
/* 1150 */ beqz   $v0, .L11AC
/* 1154 */ lw     $gp, 0x38($sp)
/* 1158 */ lh     $a3, 0x39E($s1)
/* 115C */ lw     $t6, 0x0($s0)
/* 1160 */ addiu  $t4, $zero, 0x4
/* 1164 */ addiu  $t5, $zero, -0x1
/* 1168 */ sw     $t5, 0x20($sp)
/* 116C */ sw     $t4, 0x1C($sp)
/* 1170 */ sw     $zero, 0x18($sp)
/* 1174 */ sw     $zero, 0x14($sp)
/* 1178 */ sw     $zero, 0x10($sp)
/* 117C */ lw     $t7, 0x0($t6)
/* 1180 */ lw     $a0, 0x40($sp)
/* 1184 */ lw     $a1, 0x48($sp)
/* 1188 */ lw     $t9, 0x28($t7)  # gDLL_baddiecontrol[9]
/* 118C */ addiu  $a2, $s1, 0x34C
/* 1190 */ jalr   $t9
/* 1194 */ nop
/* 1198 */ lw     $t8, 0x48($sp)
/* 119C */ lw     $gp, 0x38($sp)
/* 11A0 */ addiu  $t0, $zero, 0x1
/* 11A4 */ sb     $zero, 0x33D($t8)
/* 11A8 */ sh     $t0, 0x3B6($s1)
.L11AC:
/* 11AC */ lw     $ra, 0x3C($sp)
/* 11B0 */ lw     $s0, 0x30($sp)
/* 11B4 */ lw     $s1, 0x34($sp)
/* 11B8 */ jr     $ra
/* 11BC */ addiu  $sp, $sp, 0x40

# animation events: sounds, particles, spitting
glabel Lunaimar_handleAnimEvents
/* 11C0 */ lui    $gp, 0x0
/* 11C4 */ ori    $gp, $gp, 0x0
/* 11C8 */ nop
/* 11CC */ addiu  $sp, $sp, -0x48
/* 11D0 */ sw     $s3, 0x34($sp)
/* 11D4 */ sw     $s2, 0x30($sp)
/* 11D8 */ or     $s2, $a0, $zero
/* 11DC */ or     $s3, $a2, $zero
/* 11E0 */ sw     $ra, 0x3C($sp)
/* 11E4 */ sw     $gp, 0x38($sp)
/* 11E8 */ sw     $s1, 0x2C($sp)
/* 11EC */ sw     $s0, 0x28($sp)
/* 11F0 */ sw     $a1, 0x4C($sp)
/* 11F4 */ lw     $t6, 0x4C($sp)
/* 11F8 */ addiu  $at, $zero, -0x2
/* 11FC */ or     $a0, $s2, $zero
/* 1200 */ lw     $t7, 0x3F4($t6)
/* 1204 */ sw     $t7, 0x44($sp)
/* 1208 */ lw     $s0, 0x308($s3)
/* 120C */ andi   $t8, $s0, 0x1
/* 1210 */ beql   $t8, $zero, .L1260
/* 1214 */ andi   $t2, $s0, 0x80
/* 1218 */ lw     $t0, GOT_gDLL_amsfx($gp)
/* 121C */ and    $t9, $s0, $at
/* 1220 */ sw     $t9, 0x308($s3)
/* 1224 */ lw     $t0, 0x0($t0)
/* 1228 */ sw     $zero, 0x18($sp)
/* 122C */ sw     $zero, 0x14($sp)
/* 1230 */ sw     $zero, 0x10($sp)
/* 1234 */ lw     $t1, 0x0($t0)
/* 1238 */ lw     $a3, 0x4C($sp)
/* 123C */ lw     $a1, GOT_data($gp)
/* 1240 */ lw     $t9, 0xC($t1)  # gDLL_amsfx[2]
/* 1244 */ addiu  $a2, $zero, 0x7F
/* 1248 */ addiu  $a3, $a3, 0x3A8
/* 124C */ jalr   $t9
/* 1250 */ lhu    $a1, %lo(data_4+2)($a1)
/* 1254 */ lw     $gp, 0x38($sp)
/* 1258 */ lw     $s0, 0x308($s3)
/* 125C */ andi   $t2, $s0, 0x80
.L1260:
/* 1260 */ beqz   $t2, .L134C
/* 1264 */ or     $a0, $zero, $zero
/* 1268 */ lw     $t9, GOT_mathRnd($gp)
/* 126C */ lw     $s0, 0x4C($sp)
/* 1270 */ addiu  $a1, $zero, 0x2
/* 1274 */ jalr   $t9
/* 1278 */ addiu  $s0, $s0, 0x3A8
/* 127C */ lw     $t3, 0x44($sp)
/* 1280 */ lw     $gp, 0x38($sp)
/* 1284 */ addiu  $at, $zero, -0x81
/* 1288 */ sb     $v0, 0x10($t3)
/* 128C */ lw     $t4, 0x308($s3)
/* 1290 */ lw     $t0, GOT_data($gp)
/* 1294 */ lw     $t9, GOT_gDLL_amsfx($gp)
/* 1298 */ and    $t5, $t4, $at
/* 129C */ sw     $t5, 0x308($s3)
/* 12A0 */ lw     $t6, 0x44($sp)
/* 12A4 */ addiu  $t0, $t0, %lo(data_0)
/* 12A8 */ lw     $t9, 0x0($t9)
/* 12AC */ lbu    $t7, 0x10($t6)
/* 12B0 */ or     $a0, $s2, $zero
/* 12B4 */ addiu  $a2, $zero, 0x7F
/* 12B8 */ sll    $t8, $t7, 1
/* 12BC */ addu   $t1, $t8, $t0
/* 12C0 */ lhu    $a1, 0x0($t1)
/* 12C4 */ sw     $zero, 0x18($sp)
/* 12C8 */ sw     $zero, 0x14($sp)
/* 12CC */ sw     $zero, 0x10($sp)
/* 12D0 */ lw     $t2, 0x0($t9)
/* 12D4 */ or     $a3, $s0, $zero
/* 12D8 */ lw     $t9, 0xC($t2)  # gDLL_amsfx[2]
/* 12DC */ jalr   $t9
/* 12E0 */ nop
/* 12E4 */ lw     $t3, 0x44($sp)
/* 12E8 */ lw     $gp, 0x38($sp)
/* 12EC */ lbu    $s0, 0x10($t3)
/* 12F0 */ negu   $s0, $s0
/* 12F4 */ sll    $t4, $s0, 2
/* 12F8 */ addu   $t4, $t4, $s0
/* 12FC */ sll    $t4, $t4, 1
/* 1300 */ addiu  $s0, $t4, 0x14
/* 1304 */ beql   $s0, $zero, .L1350
/* 1308 */ lw     $s0, 0x308($s3)
/* 130C */ lw     $s1, GOT_gDLL_partfx($gp)
.L1310:
/* 1310 */ lw     $t6, 0x0($s1)
/* 1314 */ addiu  $t5, $zero, -0x1
/* 1318 */ sw     $t5, 0x10($sp)
/* 131C */ sw     $zero, 0x14($sp)
/* 1320 */ lw     $t7, 0x0($t6)
/* 1324 */ or     $a0, $s2, $zero
/* 1328 */ addiu  $a1, $zero, 0x711
/* 132C */ lw     $t9, 0x8($t7)  # gDLL_partfx[1]
/* 1330 */ or     $a2, $zero, $zero
/* 1334 */ addiu  $a3, $zero, 0x4
/* 1338 */ jalr   $t9
/* 133C */ nop
/* 1340 */ addiu  $s0, $s0, -0x1
/* 1344 */ bnez   $s0, .L1310
/* 1348 */ lw     $gp, 0x38($sp)
.L134C:
/* 134C */ lw     $s0, 0x308($s3)
.L1350:
/* 1350 */ addiu  $at, $zero, -0x41
/* 1354 */ lw     $s1, GOT_gDLL_partfx($gp)
/* 1358 */ andi   $t8, $s0, 0x40
/* 135C */ beqz   $t8, .L1384
/* 1360 */ and    $t0, $s0, $at
/* 1364 */ lw     $t9, GOT_text($gp)
/* 1368 */ sw     $t0, 0x308($s3)
/* 136C */ lw     $a1, 0x4C($sp)
/* 1370 */ addiu  $t9, $t9, %lo(Lunaimar_spit)
/* 1374 */ jalr   $t9
/* 1378 */ or     $a0, $s2, $zero
/* 137C */ lw     $gp, 0x38($sp)
/* 1380 */ lw     $s0, 0x308($s3)
.L1384:
/* 1384 */ andi   $t1, $s0, 0x800
/* 1388 */ beqz   $t1, .L13B4
/* 138C */ addiu  $at, $zero, -0x801
/* 1390 */ lw     $t9, GOT_text($gp)
/* 1394 */ and    $t2, $s0, $at
/* 1398 */ sw     $t2, 0x308($s3)
/* 139C */ addiu  $t9, $t9, %lo(Lunaimar_spit)
/* 13A0 */ lw     $a1, 0x4C($sp)
/* 13A4 */ jalr   $t9
/* 13A8 */ or     $a0, $s2, $zero
/* 13AC */ lw     $gp, 0x38($sp)
/* 13B0 */ lw     $s0, 0x308($s3)
.L13B4:
/* 13B4 */ andi   $t3, $s0, 0x200
/* 13B8 */ beqz   $t3, .L1404
/* 13BC */ addiu  $at, $zero, -0x201
/* 13C0 */ lw     $t5, GOT_gDLL_amsfx($gp)
/* 13C4 */ and    $t4, $s0, $at
/* 13C8 */ sw     $t4, 0x308($s3)
/* 13CC */ lw     $t5, 0x0($t5)
/* 13D0 */ sw     $zero, 0x18($sp)
/* 13D4 */ sw     $zero, 0x14($sp)
/* 13D8 */ sw     $zero, 0x10($sp)
/* 13DC */ lw     $t6, 0x0($t5)
/* 13E0 */ or     $a0, $s2, $zero
/* 13E4 */ addiu  $a1, $zero, 0xAA4
/* 13E8 */ lw     $t9, 0xC($t6)  # gDLL_amsfx[2]
/* 13EC */ addiu  $a2, $zero, 0x7F
/* 13F0 */ or     $a3, $zero, $zero
/* 13F4 */ jalr   $t9
/* 13F8 */ nop
/* 13FC */ lw     $gp, 0x38($sp)
/* 1400 */ lw     $s0, 0x308($s3)
.L1404:
/* 1404 */ andi   $t7, $s0, 0x400
/* 1408 */ beqz   $t7, .L1468
/* 140C */ lw     $t0, 0x44($sp)
/* 1410 */ addiu  $t8, $zero, 0x3
/* 1414 */ sb     $t8, 0x10($t0)
/* 1418 */ addiu  $s0, $zero, 0xA
.L141C:
/* 141C */ lw     $t2, 0x0($s1)
/* 1420 */ addiu  $t1, $zero, -0x1
/* 1424 */ sw     $t1, 0x10($sp)
/* 1428 */ sw     $zero, 0x14($sp)
/* 142C */ lw     $t3, 0x0($t2)
/* 1430 */ or     $a0, $s2, $zero
/* 1434 */ addiu  $a1, $zero, 0x710
/* 1438 */ lw     $t9, 0x8($t3)  # gDLL_partfx[1]
/* 143C */ or     $a2, $zero, $zero
/* 1440 */ addiu  $a3, $zero, 0x4
/* 1444 */ jalr   $t9
/* 1448 */ nop
/* 144C */ addiu  $s0, $s0, -0x1
/* 1450 */ bnez   $s0, .L141C
/* 1454 */ lw     $gp, 0x38($sp)
/* 1458 */ lw     $t4, 0x308($s3)
/* 145C */ addiu  $at, $zero, -0x401
/* 1460 */ and    $t5, $t4, $at
/* 1464 */ sw     $t5, 0x308($s3)
.L1468:
/* 1468 */ lw     $ra, 0x3C($sp)
/* 146C */ lw     $s0, 0x28($sp)
/* 1470 */ lw     $s1, 0x2C($sp)
/* 1474 */ lw     $s2, 0x30($sp)
/* 1478 */ lw     $s3, 0x34($sp)
/* 147C */ jr     $ra
/* 1480 */ addiu  $sp, $sp, 0x48

# creates a LunaimarSpit that flies to the target
glabel Lunaimar_spit
/* 1484 */ lui    $gp, 0x0
/* 1488 */ ori    $gp, $gp, 0x0
/* 148C */ nop
/* 1490 */ addiu  $sp, $sp, -0x38
/* 1494 */ sw     $s0, 0x1C($sp)
/* 1498 */ or     $s0, $a1, $zero
/* 149C */ sw     $ra, 0x24($sp)
/* 14A0 */ sw     $gp, 0x20($sp)
/* 14A4 */ sw     $a0, 0x38($sp)
/* 14A8 */ lw     $t9, GOT_objNewPlacement($gp)
/* 14AC */ addiu  $a0, $zero, 0x24
/* 14B0 */ addiu  $a1, $zero, 0x51B
/* 14B4 */ jalr   $t9
/* 14B8 */ nop
/* 14BC */ lw     $v1, 0x38($sp)
/* 14C0 */ sw     $v0, 0x34($sp)
/* 14C4 */ lw     $gp, 0x20($sp)
/* 14C8 */ lwc1   $f4, 0xC($v1)
/* 14CC */ lui    $at, 0x41A0
/* 14D0 */ mtc1   $at, $f8
/* 14D4 */ swc1   $f4, 0x8($v0)
/* 14D8 */ lwc1   $f6, 0x10($v1)
/* 14DC */ addiu  $t0, $zero, 0x1
/* 14E0 */ addiu  $t1, $zero, 0xFF
/* 14E4 */ add.s  $f10, $f6, $f8
/* 14E8 */ or     $a0, $v0, $zero
/* 14EC */ addiu  $a1, $zero, 0x5
/* 14F0 */ addiu  $a2, $zero, -0x1
/* 14F4 */ swc1   $f10, 0xC($v0)
/* 14F8 */ lwc1   $f16, 0x14($v1)
/* 14FC */ sb     $t0, 0x4($v0)
/* 1500 */ sb     $t0, 0x5($v0)
/* 1504 */ sb     $t1, 0x6($v0)
/* 1508 */ sb     $t1, 0x7($v0)
/* 150C */ swc1   $f16, 0x10($v0)
/* 1510 */ lw     $t9, GOT_objSetupObject($gp)
/* 1514 */ sw     $zero, 0x10($sp)
/* 1518 */ addiu  $a3, $zero, -0x1
/* 151C */ jalr   $t9
/* 1520 */ nop
/* 1524 */ lw     $gp, 0x20($sp)
/* 1528 */ beqz   $v0, .L1600
/* 152C */ or     $v1, $v0, $zero
/* 1530 */ lhu    $t6, 0x3E2($s0)
/* 1534 */ lwc1   $f18, 0x2B8($s0)
/* 1538 */ lui    $at, 0x4F80
/* 153C */ mtc1   $t6, $f4
/* 1540 */ bgez   $t6, .L1554
/* 1544 */ cvt.s.w $f6, $f4
/* 1548 */ mtc1   $at, $f8
/* 154C */ nop
/* 1550 */ add.s  $f6, $f6, $f8
.L1554:
/* 1554 */ div.s  $f10, $f18, $f6
/* 1558 */ lui    $at, 0x4270
/* 155C */ mtc1   $at, $f16
/* 1560 */ lw     $t7, 0x2C8($s0)
/* 1564 */ lw     $t8, 0x34($sp)
/* 1568 */ addiu  $a0, $zero, -0xA
/* 156C */ lwc1   $f4, 0xC($t7)
/* 1570 */ lwc1   $f8, 0x8($t8)
/* 1574 */ addiu  $a1, $zero, 0xA
/* 1578 */ sub.s  $f18, $f4, $f8
/* 157C */ mul.s  $f0, $f10, $f16
/* 1580 */ div.s  $f6, $f18, $f0
/* 1584 */ swc1   $f6, 0x24($v1)
/* 1588 */ lw     $t9, GOT_mathRnd($gp)
/* 158C */ swc1   $f0, 0x2C($sp)
/* 1590 */ sw     $v1, 0x30($sp)
/* 1594 */ jalr   $t9
/* 1598 */ nop
/* 159C */ lw     $t9, 0x2C8($s0)
/* 15A0 */ mtc1   $v0, $f8
/* 15A4 */ lui    $at, 0x41A0
/* 15A8 */ mtc1   $at, $f16
/* 15AC */ lwc1   $f10, 0x10($t9)
/* 15B0 */ cvt.s.w $f18, $f8
/* 15B4 */ lw     $t2, 0x34($sp)
/* 15B8 */ lwc1   $f0, 0x2C($sp)
/* 15BC */ lw     $v1, 0x30($sp)
/* 15C0 */ lw     $gp, 0x20($sp)
/* 15C4 */ add.s  $f4, $f10, $f16
/* 15C8 */ lwc1   $f10, 0xC($t2)
/* 15CC */ add.s  $f6, $f18, $f4
/* 15D0 */ sub.s  $f16, $f6, $f10
/* 15D4 */ div.s  $f8, $f16, $f0
/* 15D8 */ swc1   $f8, 0x28($v1)
/* 15DC */ lw     $t4, 0x34($sp)
/* 15E0 */ lw     $t3, 0x2C8($s0)
/* 15E4 */ lwc1   $f4, 0x10($t4)
/* 15E8 */ lwc1   $f18, 0x14($t3)
/* 15EC */ sub.s  $f6, $f18, $f4
/* 15F0 */ div.s  $f10, $f6, $f0
/* 15F4 */ swc1   $f10, 0x2C($v1)
/* 15F8 */ lw     $t5, 0x38($sp)
/* 15FC */ sw     $t5, 0xC4($v1)
.L1600:
/* 1600 */ lw     $ra, 0x24($sp)
/* 1604 */ lw     $s0, 0x1C($sp)
/* 1608 */ addiu  $sp, $sp, 0x38
/* 160C */ jr     $ra
/* 1610 */ nop

# hit from a guarded side: sound, particles, creates its LunaimarShield object at full opacity
glabel Lunaimar_showShield
/* 1614 */ lui    $gp, 0x0
/* 1618 */ ori    $gp, $gp, 0x0
/* 161C */ nop
/* 1620 */ addiu  $sp, $sp, -0x38
/* 1624 */ sw     $s1, 0x28($sp)
/* 1628 */ or     $s1, $a0, $zero
/* 162C */ sw     $ra, 0x34($sp)
/* 1630 */ sw     $gp, 0x30($sp)
/* 1634 */ sw     $s2, 0x2C($sp)
/* 1638 */ sw     $s0, 0x24($sp)
/* 163C */ sw     $a1, 0x3C($sp)
/* 1640 */ lui    $at, 0x437F
/* 1644 */ mtc1   $at, $f4
/* 1648 */ lw     $t6, 0x3C($sp)
/* 164C */ lw     $t7, GOT_gDLL_amsfx($gp)
/* 1650 */ or     $a0, $s1, $zero
/* 1654 */ swc1   $f4, 0xC($t6)
/* 1658 */ lw     $t7, 0x0($t7)
/* 165C */ sw     $zero, 0x18($sp)
/* 1660 */ sw     $zero, 0x14($sp)
/* 1664 */ sw     $zero, 0x10($sp)
/* 1668 */ lw     $t8, 0x0($t7)
/* 166C */ addiu  $a1, $zero, 0xAB4
/* 1670 */ addiu  $a2, $zero, 0x7F
/* 1674 */ lw     $t9, 0xC($t8)  # gDLL_amsfx[2]
/* 1678 */ or     $a3, $zero, $zero
/* 167C */ jalr   $t9
/* 1680 */ nop
/* 1684 */ lw     $gp, 0x30($sp)
/* 1688 */ addiu  $s0, $zero, 0x14
/* 168C */ lw     $s2, GOT_gDLL_partfx($gp)
.L1690:
/* 1690 */ lw     $t1, 0x0($s2)
/* 1694 */ addiu  $t0, $zero, -0x1
/* 1698 */ sw     $t0, 0x10($sp)
/* 169C */ sw     $zero, 0x14($sp)
/* 16A0 */ lw     $t2, 0x0($t1)
/* 16A4 */ or     $a0, $s1, $zero
/* 16A8 */ addiu  $a1, $zero, 0x717
/* 16AC */ lw     $t9, 0x8($t2)  # gDLL_partfx[1]
/* 16B0 */ or     $a2, $zero, $zero
/* 16B4 */ addiu  $a3, $zero, 0x4
/* 16B8 */ jalr   $t9
/* 16BC */ nop
/* 16C0 */ addiu  $s0, $s0, -0x1
/* 16C4 */ bnez   $s0, .L1690
/* 16C8 */ lw     $gp, 0x30($sp)
/* 16CC */ lw     $t3, 0x3C($sp)
/* 16D0 */ lw     $t4, 0x14($t3)
/* 16D4 */ bnel   $t4, $zero, .L176C
/* 16D8 */ lw     $ra, 0x34($sp)
/* 16DC */ lw     $t9, GOT_objNewPlacement($gp)
/* 16E0 */ lw     $s0, 0x4C($s1)
/* 16E4 */ addiu  $a0, $zero, 0x24
/* 16E8 */ jalr   $t9
/* 16EC */ addiu  $a1, $zero, 0x55E
/* 16F0 */ lwc1   $f6, 0xC($s1)
/* 16F4 */ lw     $gp, 0x30($sp)
/* 16F8 */ lui    $at, 0x4120
/* 16FC */ swc1   $f6, 0x8($v0)
/* 1700 */ lwc1   $f8, 0x10($s1)
/* 1704 */ mtc1   $at, $f10
/* 1708 */ or     $a0, $v0, $zero
/* 170C */ addiu  $a1, $zero, 0x5
/* 1710 */ add.s  $f16, $f8, $f10
/* 1714 */ addiu  $a2, $zero, -0x1
/* 1718 */ addiu  $a3, $zero, -0x1
/* 171C */ swc1   $f16, 0xC($v0)
/* 1720 */ lwc1   $f18, 0x14($s1)
/* 1724 */ swc1   $f18, 0x10($v0)
/* 1728 */ lbu    $t5, 0x4($s0)
/* 172C */ sb     $t5, 0x4($v0)
/* 1730 */ lbu    $t6, 0x5($s0)
/* 1734 */ sb     $t6, 0x5($v0)
/* 1738 */ lbu    $t7, 0x6($s0)
/* 173C */ sb     $t7, 0x6($v0)
/* 1740 */ lbu    $t8, 0x7($s0)
/* 1744 */ sb     $t8, 0x7($v0)
/* 1748 */ lw     $t9, GOT_objSetupObject($gp)
/* 174C */ sw     $zero, 0x10($sp)
/* 1750 */ jalr   $t9
/* 1754 */ nop
/* 1758 */ lw     $t0, 0x3C($sp)
/* 175C */ lw     $gp, 0x30($sp)
/* 1760 */ sw     $v0, 0x14($t0)
/* 1764 */ sw     $s1, 0xC4($v0)
/* 1768 */ lw     $ra, 0x34($sp)
.L176C:
/* 176C */ lw     $s0, 0x24($sp)
/* 1770 */ lw     $s1, 0x28($sp)
/* 1774 */ lw     $s2, 0x2C($sp)
/* 1778 */ jr     $ra
/* 177C */ addiu  $sp, $sp, 0x38

# state 0: animation 4, hits on, sets its bit; visible from then on
glabel Lunaimar_stateAppear
/* 1780 */ lui    $gp, 0x0
/* 1784 */ ori    $gp, $gp, 0x0
/* 1788 */ nop
/* 178C */ addiu  $sp, $sp, -0x30
/* 1790 */ sw     $s1, 0x1C($sp)
/* 1794 */ sw     $s0, 0x18($sp)
/* 1798 */ or     $s0, $a0, $zero
/* 179C */ or     $s1, $a1, $zero
/* 17A0 */ sw     $ra, 0x24($sp)
/* 17A4 */ sw     $gp, 0x20($sp)
/* 17A8 */ sw     $a2, 0x38($sp)
/* 17AC */ lw     $t6, 0xB8($s0)
/* 17B0 */ or     $a0, $s0, $zero
/* 17B4 */ sw     $t6, 0x2C($sp)
/* 17B8 */ lb     $v0, 0x272($s1)
/* 17BC */ beqz   $v0, .L17E4
/* 17C0 */ nop
/* 17C4 */ lw     $t9, GOT_objSetAnim($gp)
/* 17C8 */ addiu  $a1, $zero, 0x4
/* 17CC */ addiu  $a2, $zero, 0x0
/* 17D0 */ jalr   $t9
/* 17D4 */ or     $a3, $zero, $zero
/* 17D8 */ lw     $gp, 0x20($sp)
/* 17DC */ sb     $zero, 0x33A($s1)
/* 17E0 */ lb     $v0, 0x272($s1)
.L17E4:
/* 17E4 */ beqz   $v0, .L1880
/* 17E8 */ or     $a0, $s0, $zero
/* 17EC */ addiu  $t7, $zero, 0x1
/* 17F0 */ sb     $t7, 0x25B($s1)
/* 17F4 */ lw     $t9, GOT_bitTableSet($gp)
/* 17F8 */ lw     $t8, 0x2C($sp)
/* 17FC */ addiu  $a1, $zero, 0x1
/* 1800 */ jalr   $t9
/* 1804 */ lh     $a0, 0x39E($t8)
/* 1808 */ lbu    $t9, 0xAF($s0)
/* 180C */ lw     $gp, 0x20($sp)
/* 1810 */ addiu  $t1, $zero, 0xFF
/* 1814 */ andi   $t0, $t9, 0xFFF7
/* 1818 */ sb     $t0, 0xAF($s0)
/* 181C */ sb     $t1, 0x36($s0)
/* 1820 */ addiu  $t2, $zero, 0x1
/* 1824 */ sb     $t2, 0x341($s1)
/* 1828 */ lw     $t3, 0x2C($sp)
/* 182C */ lui    $at, 0x4F80
/* 1830 */ lbu    $t4, 0x3B8($t3)
/* 1834 */ mtc1   $t4, $f4
/* 1838 */ bgez   $t4, .L184C
/* 183C */ cvt.s.w $f6, $f4
/* 1840 */ mtc1   $at, $f8
/* 1844 */ nop
/* 1848 */ add.s  $f6, $f6, $f8
.L184C:
/* 184C */ lw     $at, GOT_ro($gp)
/* 1850 */ or     $a0, $s0, $zero
/* 1854 */ lwc1   $f10, %lo(ro_0)($at)
/* 1858 */ lw     $at, GOT_ro($gp)
/* 185C */ div.s  $f16, $f6, $f10
/* 1860 */ lwc1   $f18, %lo(ro_4)($at)
/* 1864 */ add.s  $f4, $f16, $f18
/* 1868 */ swc1   $f4, 0x298($s1)
/* 186C */ lw     $t9, GOT_objHitsOn($gp)
/* 1870 */ jalr   $t9
/* 1874 */ nop
/* 1878 */ b      .L18D8
/* 187C */ lw     $gp, 0x20($sp)
.L1880:
/* 1880 */ lw     $t9, GOT_objSetAttack($gp)
/* 1884 */ addiu  $a1, $zero, 0xA
/* 1888 */ addiu  $a2, $zero, 0x1
/* 188C */ jalr   $t9
/* 1890 */ addiu  $a3, $zero, -0x1
/* 1894 */ lw     $t6, 0x54($s0)
/* 1898 */ lw     $gp, 0x20($sp)
/* 189C */ addiu  $t5, $zero, 0xA
/* 18A0 */ sb     $t5, 0x5D($t6)
/* 18A4 */ lw     $t8, 0x54($s0)
/* 18A8 */ addiu  $t7, $zero, 0x1
/* 18AC */ or     $a0, $s0, $zero
/* 18B0 */ sb     $t7, 0x5E($t8)
/* 18B4 */ lw     $t9, GOT_hitAddExtraObject($gp)
/* 18B8 */ jalr   $t9
/* 18BC */ nop
/* 18C0 */ lb     $t9, 0x33A($s1)
/* 18C4 */ lw     $gp, 0x20($sp)
/* 18C8 */ lw     $t1, 0x2C($sp)
/* 18CC */ beqz   $t9, .L18D8
/* 18D0 */ addiu  $t0, $zero, 0x1
/* 18D4 */ sh     $t0, 0x3B6($t1)
.L18D8:
/* 18D8 */ or     $v0, $zero, $zero
/* 18DC */ lw     $ra, 0x24($sp)
/* 18E0 */ lw     $s0, 0x18($sp)
/* 18E4 */ lw     $s1, 0x1C($sp)
/* 18E8 */ jr     $ra
/* 18EC */ addiu  $sp, $sp, 0x30

# state 1: animation 5 with hits off, then clears target and bit and is hidden
glabel Lunaimar_stateHide
/* 18F0 */ lui    $gp, 0x0
/* 18F4 */ ori    $gp, $gp, 0x0
/* 18F8 */ nop
/* 18FC */ addiu  $sp, $sp, -0x28
/* 1900 */ sw     $s0, 0x14($sp)
/* 1904 */ or     $s0, $a1, $zero
/* 1908 */ sw     $ra, 0x1C($sp)
/* 190C */ sw     $gp, 0x18($sp)
/* 1910 */ sw     $a0, 0x28($sp)
/* 1914 */ sw     $a2, 0x30($sp)
/* 1918 */ lw     $t6, 0x28($sp)
/* 191C */ lw     $t7, 0xB8($t6)
/* 1920 */ or     $a0, $t6, $zero
/* 1924 */ sw     $t7, 0x24($sp)
/* 1928 */ lb     $v0, 0x272($s0)
/* 192C */ beqz   $v0, .L1954
/* 1930 */ nop
/* 1934 */ lw     $t9, GOT_objSetAnim($gp)
/* 1938 */ addiu  $a1, $zero, 0x5
/* 193C */ addiu  $a2, $zero, 0x0
/* 1940 */ jalr   $t9
/* 1944 */ or     $a3, $zero, $zero
/* 1948 */ lw     $gp, 0x18($sp)
/* 194C */ sb     $zero, 0x33A($s0)
/* 1950 */ lb     $v0, 0x272($s0)
.L1954:
/* 1954 */ beql   $v0, $zero, .L1988
/* 1958 */ lb     $t8, 0x33A($s0)
/* 195C */ lw     $t9, GOT_objHitsOff($gp)
/* 1960 */ lw     $a0, 0x28($sp)
/* 1964 */ jalr   $t9
/* 1968 */ nop
/* 196C */ lw     $gp, 0x18($sp)
/* 1970 */ mtc1   $zero, $f6
/* 1974 */ lw     $at, GOT_ro($gp)
/* 1978 */ lwc1   $f4, %lo(ro_8)($at)
/* 197C */ swc1   $f6, 0x278($s0)
/* 1980 */ swc1   $f4, 0x298($s0)
/* 1984 */ lb     $t8, 0x33A($s0)
.L1988:
/* 1988 */ beql   $t8, $zero, .L19E4
/* 198C */ or     $v0, $zero, $zero
/* 1990 */ lw     $t9, 0x24($sp)
/* 1994 */ or     $a1, $zero, $zero
/* 1998 */ lh     $a0, 0x39E($t9)
/* 199C */ lw     $t9, GOT_bitTableSet($gp)
/* 19A0 */ jalr   $t9
/* 19A4 */ nop
/* 19A8 */ lw     $gp, 0x18($sp)
/* 19AC */ lw     $a0, 0x28($sp)
/* 19B0 */ addiu  $a1, $zero, 0x4
/* 19B4 */ lw     $t9, GOT_objSetAnim($gp)
/* 19B8 */ addiu  $a2, $zero, 0x0
/* 19BC */ or     $a3, $zero, $zero
/* 19C0 */ jalr   $t9
/* 19C4 */ nop
/* 19C8 */ lw     $gp, 0x18($sp)
/* 19CC */ sw     $zero, 0x2C8($s0)
/* 19D0 */ sb     $zero, 0x25B($s0)
/* 19D4 */ sb     $zero, 0x33D($s0)
/* 19D8 */ lw     $t0, 0x24($sp)
/* 19DC */ sh     $zero, 0x3B6($t0)
/* 19E0 */ or     $v0, $zero, $zero
.L19E4:
/* 19E4 */ lw     $ra, 0x1C($sp)
/* 19E8 */ lw     $s0, 0x14($sp)
/* 19EC */ addiu  $sp, $sp, 0x28
/* 19F0 */ jr     $ra
/* 19F4 */ nop

# state 2: one of five random animations with hits on, between attacks
glabel Lunaimar_stateIdle
/* 19F8 */ lui    $gp, 0x0
/* 19FC */ ori    $gp, $gp, 0x0
/* 1A00 */ nop
/* 1A04 */ addiu  $sp, $sp, -0x28
/* 1A08 */ sw     $s0, 0x14($sp)
/* 1A0C */ or     $s0, $a0, $zero
/* 1A10 */ sw     $ra, 0x1C($sp)
/* 1A14 */ sw     $gp, 0x18($sp)
/* 1A18 */ sw     $a1, 0x2C($sp)
/* 1A1C */ sw     $a2, 0x30($sp)
/* 1A20 */ lw     $v0, 0xB8($s0)
/* 1A24 */ lw     $t7, 0x2C($sp)
/* 1A28 */ lw     $t6, 0x3F4($v0)
/* 1A2C */ sw     $t6, 0x20($sp)
/* 1A30 */ lb     $v1, 0x272($t7)
/* 1A34 */ beqz   $v1, .L1AB4
/* 1A38 */ nop
/* 1A3C */ beqz   $v1, .L1A94
/* 1A40 */ nop
/* 1A44 */ lw     $t9, GOT_mathRnd($gp)
/* 1A48 */ or     $a0, $zero, $zero
/* 1A4C */ addiu  $a1, $zero, 0x4
/* 1A50 */ jalr   $t9
/* 1A54 */ nop
/* 1A58 */ lw     $gp, 0x18($sp)
/* 1A5C */ sll    $t8, $v0, 1
/* 1A60 */ or     $a0, $s0, $zero
/* 1A64 */ lw     $t9, GOT_data($gp)
/* 1A68 */ addiu  $a2, $zero, 0x0
/* 1A6C */ or     $a3, $zero, $zero
/* 1A70 */ addiu  $t9, $t9, %lo(data_C)
/* 1A74 */ addu   $t0, $t8, $t9
/* 1A78 */ lw     $t9, GOT_objSetAnim($gp)
/* 1A7C */ lh     $a1, 0x0($t0)
/* 1A80 */ jalr   $t9
/* 1A84 */ nop
/* 1A88 */ lw     $t1, 0x2C($sp)
/* 1A8C */ lw     $gp, 0x18($sp)
/* 1A90 */ sb     $zero, 0x33A($t1)
.L1A94:
/* 1A94 */ lw     $t9, GOT_objHitsOn($gp)
/* 1A98 */ or     $a0, $s0, $zero
/* 1A9C */ jalr   $t9
/* 1AA0 */ nop
/* 1AA4 */ lw     $t3, 0x20($sp)
/* 1AA8 */ lw     $gp, 0x18($sp)
/* 1AAC */ addiu  $t2, $zero, 0x4
/* 1AB0 */ sb     $t2, 0x10($t3)
.L1AB4:
/* 1AB4 */ lw     $t9, GOT_objSetAttack($gp)
/* 1AB8 */ or     $a0, $s0, $zero
/* 1ABC */ addiu  $a1, $zero, 0xA
/* 1AC0 */ addiu  $a2, $zero, 0x1
/* 1AC4 */ jalr   $t9
/* 1AC8 */ addiu  $a3, $zero, -0x1
/* 1ACC */ lw     $t5, 0x54($s0)
/* 1AD0 */ lw     $gp, 0x18($sp)
/* 1AD4 */ addiu  $t4, $zero, 0xA
/* 1AD8 */ sb     $t4, 0x5D($t5)
/* 1ADC */ lw     $t7, 0x54($s0)
/* 1AE0 */ addiu  $t6, $zero, 0x1
/* 1AE4 */ or     $a0, $s0, $zero
/* 1AE8 */ sb     $t6, 0x5E($t7)
/* 1AEC */ lw     $t9, GOT_hitAddExtraObject($gp)
/* 1AF0 */ jalr   $t9
/* 1AF4 */ nop
/* 1AF8 */ lw     $gp, 0x18($sp)
/* 1AFC */ lw     $t8, 0x20($sp)
/* 1B00 */ lw     $t3, 0x2C($sp)
/* 1B04 */ lw     $t1, GOT_data($gp)
/* 1B08 */ lbu    $t9, 0x10($t8)
/* 1B0C */ addiu  $t4, $zero, 0x1
/* 1B10 */ addiu  $t1, $t1, %lo(data_18)
/* 1B14 */ sll    $t0, $t9, 2
/* 1B18 */ addu   $t2, $t0, $t1
/* 1B1C */ lwc1   $f4, 0x0($t2)
/* 1B20 */ or     $v0, $zero, $zero
/* 1B24 */ sb     $t4, 0x341($t3)
/* 1B28 */ swc1   $f4, 0x298($t3)
/* 1B2C */ lw     $ra, 0x1C($sp)
/* 1B30 */ lw     $s0, 0x14($sp)
/* 1B34 */ addiu  $sp, $sp, 0x28
/* 1B38 */ jr     $ra
/* 1B3C */ nop

# state 3: attack animation 6 or 7
glabel Lunaimar_stateAttack
/* 1B40 */ lui    $gp, 0x0
/* 1B44 */ ori    $gp, $gp, 0x0
/* 1B48 */ nop
/* 1B4C */ addiu  $sp, $sp, -0x28
/* 1B50 */ sw     $s1, 0x1C($sp)
/* 1B54 */ sw     $s0, 0x18($sp)
/* 1B58 */ or     $s0, $a0, $zero
/* 1B5C */ or     $s1, $a1, $zero
/* 1B60 */ sw     $ra, 0x24($sp)
/* 1B64 */ sw     $gp, 0x20($sp)
/* 1B68 */ sw     $a2, 0x30($sp)
/* 1B6C */ lb     $t6, 0x272($s1)
/* 1B70 */ beqz   $t6, .L1BD4
/* 1B74 */ nop
/* 1B78 */ lw     $t9, GOT_objHitsOn($gp)
/* 1B7C */ or     $a0, $s0, $zero
/* 1B80 */ jalr   $t9
/* 1B84 */ nop
/* 1B88 */ lb     $t7, 0x272($s1)
/* 1B8C */ lw     $gp, 0x20($sp)
/* 1B90 */ beqz   $t7, .L1BD4
/* 1B94 */ nop
/* 1B98 */ lw     $t9, GOT_mathRnd($gp)
/* 1B9C */ addiu  $a0, $zero, 0x6
/* 1BA0 */ addiu  $a1, $zero, 0x7
/* 1BA4 */ jalr   $t9
/* 1BA8 */ nop
/* 1BAC */ lw     $gp, 0x20($sp)
/* 1BB0 */ or     $a0, $s0, $zero
/* 1BB4 */ or     $a1, $v0, $zero
/* 1BB8 */ lw     $t9, GOT_objSetAnim($gp)
/* 1BBC */ addiu  $a2, $zero, 0x0
/* 1BC0 */ or     $a3, $zero, $zero
/* 1BC4 */ jalr   $t9
/* 1BC8 */ nop
/* 1BCC */ lw     $gp, 0x20($sp)
/* 1BD0 */ sb     $zero, 0x33A($s1)
.L1BD4:
/* 1BD4 */ lw     $t9, GOT_objSetAttack($gp)
/* 1BD8 */ or     $a0, $s0, $zero
/* 1BDC */ addiu  $a1, $zero, 0xA
/* 1BE0 */ addiu  $a2, $zero, 0x1
/* 1BE4 */ jalr   $t9
/* 1BE8 */ addiu  $a3, $zero, -0x1
/* 1BEC */ lw     $t9, 0x54($s0)
/* 1BF0 */ lw     $gp, 0x20($sp)
/* 1BF4 */ addiu  $t8, $zero, 0xA
/* 1BF8 */ sb     $t8, 0x5D($t9)
/* 1BFC */ lw     $t1, 0x54($s0)
/* 1C00 */ addiu  $t0, $zero, 0x1
/* 1C04 */ or     $a0, $s0, $zero
/* 1C08 */ sb     $t0, 0x5E($t1)
/* 1C0C */ lw     $t9, GOT_hitAddExtraObject($gp)
/* 1C10 */ jalr   $t9
/* 1C14 */ nop
/* 1C18 */ lw     $gp, 0x20($sp)
/* 1C1C */ addiu  $t2, $zero, 0x1
/* 1C20 */ or     $v0, $zero, $zero
/* 1C24 */ lw     $at, GOT_ro($gp)
/* 1C28 */ lwc1   $f4, %lo(ro_C)($at)
/* 1C2C */ sb     $t2, 0x341($s1)
/* 1C30 */ swc1   $f4, 0x298($s1)
/* 1C34 */ lw     $ra, 0x24($sp)
/* 1C38 */ lw     $s0, 0x18($sp)
/* 1C3C */ lw     $s1, 0x1C($sp)
/* 1C40 */ jr     $ra
/* 1C44 */ addiu  $sp, $sp, 0x28

# state 4: animation 3 with two sounds
glabel Lunaimar_stateHurt
/* 1C48 */ lui    $gp, 0x0
/* 1C4C */ ori    $gp, $gp, 0x0
/* 1C50 */ nop
/* 1C54 */ addiu  $sp, $sp, -0x38
/* 1C58 */ sw     $s0, 0x24($sp)
/* 1C5C */ or     $s0, $a1, $zero
/* 1C60 */ sw     $ra, 0x2C($sp)
/* 1C64 */ sw     $gp, 0x28($sp)
/* 1C68 */ sw     $a0, 0x38($sp)
/* 1C6C */ sw     $a2, 0x40($sp)
/* 1C70 */ lb     $v0, 0x272($s0)
/* 1C74 */ lw     $t6, 0x38($sp)
/* 1C78 */ beqz   $v0, .L1D24
/* 1C7C */ nop
/* 1C80 */ beqz   $v0, .L1CB0
/* 1C84 */ lw     $v1, 0xB8($t6)
/* 1C88 */ lw     $t9, GOT_objSetAnim($gp)
/* 1C8C */ or     $a0, $t6, $zero
/* 1C90 */ addiu  $a1, $zero, 0x3
/* 1C94 */ addiu  $a2, $zero, 0x0
/* 1C98 */ or     $a3, $zero, $zero
/* 1C9C */ jalr   $t9
/* 1CA0 */ sw     $v1, 0x34($sp)
/* 1CA4 */ lw     $gp, 0x28($sp)
/* 1CA8 */ lw     $v1, 0x34($sp)
/* 1CAC */ sb     $zero, 0x33A($s0)
.L1CB0:
/* 1CB0 */ lw     $t7, GOT_gDLL_amsfx($gp)
/* 1CB4 */ addiu  $a3, $v1, 0x3A8
/* 1CB8 */ sw     $a3, 0x30($sp)
/* 1CBC */ lw     $t7, 0x0($t7)
/* 1CC0 */ sw     $zero, 0x10($sp)
/* 1CC4 */ sw     $zero, 0x14($sp)
/* 1CC8 */ sw     $zero, 0x18($sp)
/* 1CCC */ lw     $t8, 0x0($t7)
/* 1CD0 */ lw     $a0, 0x38($sp)
/* 1CD4 */ addiu  $a1, $zero, 0xA83
/* 1CD8 */ lw     $t9, 0xC($t8)  # gDLL_amsfx[2]
/* 1CDC */ addiu  $a2, $zero, 0x7F
/* 1CE0 */ jalr   $t9
/* 1CE4 */ nop
/* 1CE8 */ lw     $gp, 0x28($sp)
/* 1CEC */ sw     $zero, 0x10($sp)
/* 1CF0 */ sw     $zero, 0x14($sp)
/* 1CF4 */ lw     $t0, GOT_gDLL_amsfx($gp)
/* 1CF8 */ sw     $zero, 0x18($sp)
/* 1CFC */ lw     $a3, 0x30($sp)
/* 1D00 */ lw     $t0, 0x0($t0)
/* 1D04 */ lw     $a0, 0x38($sp)
/* 1D08 */ addiu  $a1, $zero, 0xAA5
/* 1D0C */ lw     $t1, 0x0($t0)
/* 1D10 */ addiu  $a2, $zero, 0x7F
/* 1D14 */ lw     $t9, 0xC($t1)  # gDLL_amsfx[2]
/* 1D18 */ jalr   $t9
/* 1D1C */ nop
/* 1D20 */ lw     $gp, 0x28($sp)
.L1D24:
/* 1D24 */ lw     $at, GOT_ro($gp)
/* 1D28 */ addiu  $t2, $zero, 0x3
/* 1D2C */ sb     $t2, 0x341($s0)
/* 1D30 */ mtc1   $zero, $f6
/* 1D34 */ lwc1   $f4, %lo(ro_10)($at)
/* 1D38 */ or     $v0, $zero, $zero
/* 1D3C */ swc1   $f6, 0x278($s0)
/* 1D40 */ swc1   $f4, 0x298($s0)
/* 1D44 */ lw     $ra, 0x2C($sp)
/* 1D48 */ lw     $s0, 0x24($sp)
/* 1D4C */ addiu  $sp, $sp, 0x38
/* 1D50 */ jr     $ra
/* 1D54 */ nop

# state 5: animation 5 with death sounds; drops its item
glabel Lunaimar_stateDying
/* 1D58 */ lui    $gp, 0x0
/* 1D5C */ ori    $gp, $gp, 0x0
/* 1D60 */ nop
/* 1D64 */ addiu  $sp, $sp, -0x40
/* 1D68 */ sw     $s1, 0x2C($sp)
/* 1D6C */ sw     $s0, 0x28($sp)
/* 1D70 */ mtc1   $zero, $f0
/* 1D74 */ or     $s0, $a1, $zero
/* 1D78 */ or     $s1, $a0, $zero
/* 1D7C */ sw     $ra, 0x34($sp)
/* 1D80 */ sw     $gp, 0x30($sp)
/* 1D84 */ sw     $a2, 0x48($sp)
/* 1D88 */ lw     $t6, 0xB8($s1)
/* 1D8C */ lw     $at, GOT_ro($gp)
/* 1D90 */ addiu  $t7, $zero, 0x3
/* 1D94 */ sw     $t6, 0x3C($sp)
/* 1D98 */ lb     $t8, 0x272($s0)
/* 1D9C */ sb     $t7, 0x341($s0)
/* 1DA0 */ lwc1   $f4, %lo(ro_14)($at)
/* 1DA4 */ swc1   $f0, 0x278($s0)
/* 1DA8 */ swc1   $f0, 0x27C($s0)
/* 1DAC */ beqz   $t8, .L1DD4
/* 1DB0 */ swc1   $f4, 0x298($s0)
/* 1DB4 */ lw     $t9, GOT_objSetAnim($gp)
/* 1DB8 */ mfc1   $a2, $f0
/* 1DBC */ or     $a0, $s1, $zero
/* 1DC0 */ addiu  $a1, $zero, 0x5
/* 1DC4 */ jalr   $t9
/* 1DC8 */ or     $a3, $zero, $zero
/* 1DCC */ lw     $gp, 0x30($sp)
/* 1DD0 */ sb     $zero, 0x33A($s0)
.L1DD4:
/* 1DD4 */ lbu    $v0, 0x34A($s0)
/* 1DD8 */ lw     $a3, 0x3C($sp)
/* 1DDC */ andi   $t9, $v0, 0x1
/* 1DE0 */ bnez   $t9, .L1ED0
/* 1DE4 */ addiu  $a3, $a3, 0x3A8
/* 1DE8 */ lw     $t0, GOT_gDLL_amsfx($gp)
/* 1DEC */ sw     $zero, 0x10($sp)
/* 1DF0 */ sw     $zero, 0x14($sp)
/* 1DF4 */ lw     $t0, 0x0($t0)
/* 1DF8 */ sw     $zero, 0x18($sp)
/* 1DFC */ sw     $a3, 0x38($sp)
/* 1E00 */ lw     $t1, 0x0($t0)
/* 1E04 */ or     $a0, $s1, $zero
/* 1E08 */ addiu  $a1, $zero, 0xA83
/* 1E0C */ lw     $t9, 0xC($t1)  # gDLL_amsfx[2]
/* 1E10 */ addiu  $a2, $zero, 0x7F
/* 1E14 */ jalr   $t9
/* 1E18 */ nop
/* 1E1C */ lw     $gp, 0x30($sp)
/* 1E20 */ sw     $zero, 0x10($sp)
/* 1E24 */ sw     $zero, 0x14($sp)
/* 1E28 */ lw     $t2, GOT_gDLL_amsfx($gp)
/* 1E2C */ sw     $zero, 0x18($sp)
/* 1E30 */ lw     $a3, 0x38($sp)
/* 1E34 */ lw     $t2, 0x0($t2)
/* 1E38 */ or     $a0, $s1, $zero
/* 1E3C */ addiu  $a1, $zero, 0xAA5
/* 1E40 */ lw     $t3, 0x0($t2)
/* 1E44 */ addiu  $a2, $zero, 0x7F
/* 1E48 */ lw     $t9, 0xC($t3)  # gDLL_amsfx[2]
/* 1E4C */ jalr   $t9
/* 1E50 */ nop
/* 1E54 */ lw     $gp, 0x30($sp)
/* 1E58 */ sw     $zero, 0x10($sp)
/* 1E5C */ sw     $zero, 0x14($sp)
/* 1E60 */ lw     $t4, GOT_gDLL_amsfx($gp)
/* 1E64 */ sw     $zero, 0x18($sp)
/* 1E68 */ or     $a0, $s1, $zero
/* 1E6C */ lw     $t4, 0x0($t4)
/* 1E70 */ addiu  $a1, $zero, 0xB21
/* 1E74 */ addiu  $a2, $zero, 0x7F
/* 1E78 */ lw     $t5, 0x0($t4)
/* 1E7C */ or     $a3, $zero, $zero
/* 1E80 */ lw     $t9, 0xC($t5)  # gDLL_amsfx[2]
/* 1E84 */ jalr   $t9
/* 1E88 */ nop
/* 1E8C */ lw     $gp, 0x30($sp)
/* 1E90 */ lbu    $t6, 0x34A($s0)
/* 1E94 */ or     $a0, $s1, $zero
/* 1E98 */ lw     $t0, GOT_gDLL_baddiecontrol($gp)
/* 1E9C */ ori    $t7, $t6, 0x1
/* 1EA0 */ sb     $t7, 0x34A($s0)
/* 1EA4 */ lw     $t0, 0x0($t0)
/* 1EA8 */ lw     $t8, 0x3C($sp)
/* 1EAC */ addiu  $a2, $zero, -0x1
/* 1EB0 */ lw     $t1, 0x0($t0)
/* 1EB4 */ or     $a3, $zero, $zero
/* 1EB8 */ lh     $a1, 0x3E0($t8)
/* 1EBC */ lw     $t9, 0x4C($t1)  # gDLL_baddiecontrol[18]
/* 1EC0 */ jalr   $t9
/* 1EC4 */ nop
/* 1EC8 */ lw     $gp, 0x30($sp)
/* 1ECC */ lbu    $v0, 0x34A($s0)
.L1ED0:
/* 1ED0 */ andi   $t2, $v0, 0x2
/* 1ED4 */ bnel   $t2, $zero, .L1F40
/* 1ED8 */ or     $v0, $zero, $zero
/* 1EDC */ lw     $at, GOT_ro($gp)
/* 1EE0 */ lwc1   $f8, 0x98($s1)
/* 1EE4 */ lwc1   $f6, %lo(ro_18)($at)
/* 1EE8 */ c.lt.s $f6, $f8
/* 1EEC */ nop
/* 1EF0 */ bc1fl  .L1F40
/* 1EF4 */ or     $v0, $zero, $zero
/* 1EF8 */ lw     $t3, GOT_gDLL_amsfx($gp)
/* 1EFC */ sw     $zero, 0x10($sp)
/* 1F00 */ sw     $zero, 0x14($sp)
/* 1F04 */ lw     $t3, 0x0($t3)
/* 1F08 */ sw     $zero, 0x18($sp)
/* 1F0C */ or     $a0, $s1, $zero
/* 1F10 */ lw     $t4, 0x0($t3)
/* 1F14 */ addiu  $a1, $zero, 0xB1F
/* 1F18 */ addiu  $a2, $zero, 0x7F
/* 1F1C */ lw     $t9, 0xC($t4)  # gDLL_amsfx[2]
/* 1F20 */ or     $a3, $zero, $zero
/* 1F24 */ jalr   $t9
/* 1F28 */ nop
/* 1F2C */ lbu    $t5, 0x34A($s0)
/* 1F30 */ lw     $gp, 0x30($sp)
/* 1F34 */ ori    $t6, $t5, 0x2
/* 1F38 */ sb     $t6, 0x34A($s0)
/* 1F3C */ or     $v0, $zero, $zero
.L1F40:
/* 1F40 */ lw     $ra, 0x34($sp)
/* 1F44 */ lw     $s0, 0x28($sp)
/* 1F48 */ lw     $s1, 0x2C($sp)
/* 1F4C */ jr     $ra
/* 1F50 */ addiu  $sp, $sp, 0x40

# same code as SnowWormSmall_stateRise
glabel Lunaimar_logicAppear
/* 1F54 */ lui    $gp, 0x0
/* 1F58 */ ori    $gp, $gp, 0x0
/* 1F5C */ nop
/* 1F60 */ addiu  $sp, $sp, -0x20
/* 1F64 */ sw     $ra, 0x1C($sp)
/* 1F68 */ sw     $gp, 0x18($sp)
/* 1F6C */ sw     $a2, 0x28($sp)
/* 1F70 */ lw     $t6, 0x2C8($a1)
/* 1F74 */ beql   $t6, $zero, .L1FD4
/* 1F78 */ or     $v0, $zero, $zero
/* 1F7C */ lb     $t7, 0x273($a1)
/* 1F80 */ beql   $t7, $zero, .L1FC0
/* 1F84 */ lb     $t0, 0x33A($a1)
/* 1F88 */ mtc1   $zero, $f0
/* 1F8C */ lw     $t8, GOT_gDLL_objfsa($gp)
/* 1F90 */ or     $a2, $zero, $zero
/* 1F94 */ swc1   $f0, 0x27C($a1)
/* 1F98 */ swc1   $f0, 0x278($a1)
/* 1F9C */ lw     $t8, 0x0($t8)
/* 1FA0 */ sw     $a1, 0x24($sp)
/* 1FA4 */ lw     $t9, 0x0($t8)
/* 1FA8 */ lw     $t9, 0x14($t9)  # gDLL_objfsa[4]
/* 1FAC */ jalr   $t9
/* 1FB0 */ nop
/* 1FB4 */ lw     $gp, 0x18($sp)
/* 1FB8 */ lw     $a1, 0x24($sp)
/* 1FBC */ lb     $t0, 0x33A($a1)
.L1FC0:
/* 1FC0 */ beql   $t0, $zero, .L1FD4
/* 1FC4 */ or     $v0, $zero, $zero
/* 1FC8 */ b      .L1FD4
/* 1FCC */ addiu  $v0, $zero, 0x6
/* 1FD0 */ or     $v0, $zero, $zero
.L1FD4:
/* 1FD4 */ lw     $ra, 0x1C($sp)
/* 1FD8 */ addiu  $sp, $sp, 0x20
/* 1FDC */ jr     $ra
/* 1FE0 */ nop

# same code as SnowWormSmall_stateHurt
glabel Lunaimar_logicHurt
/* 1FE4 */ sw     $a0, 0x0($sp)
/* 1FE8 */ sw     $a2, 0x8($sp)
/* 1FEC */ lb     $t6, 0x348($a1)
/* 1FF0 */ bgtzl  $t6, .L2004
/* 1FF4 */ lb     $t7, 0x33A($a1)
/* 1FF8 */ jr     $ra
/* 1FFC */ addiu  $v0, $zero, 0x3
/* 2000 */ lb     $t7, 0x33A($a1)
.L2004:
/* 2004 */ or     $v0, $zero, $zero
/* 2008 */ beqz   $t7, .L2018
/* 200C */ nop
/* 2010 */ jr     $ra
/* 2014 */ addiu  $v0, $zero, 0x6
.L2018:
/* 2018 */ jr     $ra
/* 201C */ nop

# logic 2: starts state 5 with hits off; deletes itself afterwards if it has no placement
glabel Lunaimar_logicDying
/* 2020 */ lui    $gp, 0x0
/* 2024 */ ori    $gp, $gp, 0x0
/* 2028 */ nop
/* 202C */ addiu  $sp, $sp, -0x20
/* 2030 */ sw     $ra, 0x1C($sp)
/* 2034 */ sw     $gp, 0x18($sp)
/* 2038 */ sw     $a2, 0x28($sp)
/* 203C */ lb     $t6, 0x273($a1)
/* 2040 */ beql   $t6, $zero, .L20AC
/* 2044 */ lb     $t2, 0x33A($a1)
/* 2048 */ lw     $t7, GOT_gDLL_objfsa($gp)
/* 204C */ sw     $a0, 0x20($sp)
/* 2050 */ sw     $a1, 0x24($sp)
/* 2054 */ lw     $t7, 0x0($t7)
/* 2058 */ addiu  $a2, $zero, 0x5
/* 205C */ lw     $t8, 0x0($t7)
/* 2060 */ lw     $t9, 0x14($t8)  # gDLL_objfsa[4]
/* 2064 */ jalr   $t9
/* 2068 */ nop
/* 206C */ lw     $a1, 0x24($sp)
/* 2070 */ lw     $gp, 0x18($sp)
/* 2074 */ lw     $a0, 0x20($sp)
/* 2078 */ sw     $zero, 0x2C8($a1)
/* 207C */ sb     $zero, 0x25B($a1)
/* 2080 */ sb     $zero, 0x33D($a1)
/* 2084 */ lw     $t9, GOT_objHitsOff($gp)
/* 2088 */ jalr   $t9
/* 208C */ nop
/* 2090 */ lw     $a0, 0x20($sp)
/* 2094 */ lw     $gp, 0x18($sp)
/* 2098 */ lbu    $t0, 0xAF($a0)
/* 209C */ ori    $t1, $t0, 0x8
/* 20A0 */ b      .L20D8
/* 20A4 */ sb     $t1, 0xAF($a0)
/* 20A8 */ lb     $t2, 0x33A($a1)
.L20AC:
/* 20AC */ beql   $t2, $zero, .L20DC
/* 20B0 */ or     $v0, $zero, $zero
/* 20B4 */ lw     $t3, 0x4C($a0)
/* 20B8 */ bnez   $t3, .L20D0
/* 20BC */ nop
/* 20C0 */ lw     $t9, GOT_objFreeObject($gp)
/* 20C4 */ jalr   $t9
/* 20C8 */ nop
/* 20CC */ lw     $gp, 0x18($sp)
.L20D0:
/* 20D0 */ b      .L20DC
/* 20D4 */ addiu  $v0, $zero, 0x4
.L20D8:
/* 20D8 */ or     $v0, $zero, $zero
.L20DC:
/* 20DC */ lw     $ra, 0x1C($sp)
/* 20E0 */ addiu  $sp, $sp, 0x20
/* 20E4 */ jr     $ra
/* 20E8 */ nop

# same code as SandEels_stateDead
glabel Lunaimar_logicDead
/* 20EC */ lui    $gp, 0x0
/* 20F0 */ ori    $gp, $gp, 0x0
/* 20F4 */ nop
/* 20F8 */ addiu  $sp, $sp, -0x28
/* 20FC */ sw     $a2, 0x30($sp)
/* 2100 */ or     $a2, $a0, $zero
/* 2104 */ sw     $ra, 0x1C($sp)
/* 2108 */ sw     $gp, 0x18($sp)
/* 210C */ sw     $a0, 0x28($sp)
/* 2110 */ lb     $t6, 0x273($a1)
/* 2114 */ beql   $t6, $zero, .L2160
/* 2118 */ or     $v0, $zero, $zero
/* 211C */ lw     $v0, 0xB8($a2)
/* 2120 */ or     $a1, $zero, $zero
/* 2124 */ sb     $zero, 0x3B4($v0)
/* 2128 */ lw     $t9, GOT_bitTableSet($gp)
/* 212C */ lh     $a0, 0x39E($v0)
/* 2130 */ sw     $v0, 0x24($sp)
/* 2134 */ jalr   $t9
/* 2138 */ nop
/* 213C */ lw     $gp, 0x18($sp)
/* 2140 */ lw     $v0, 0x24($sp)
/* 2144 */ addiu  $a1, $zero, 0x1
/* 2148 */ lw     $t9, GOT_bitTableSet($gp)
/* 214C */ lh     $a0, 0x39C($v0)
/* 2150 */ jalr   $t9
/* 2154 */ nop
/* 2158 */ lw     $gp, 0x18($sp)
/* 215C */ or     $v0, $zero, $zero
.L2160:
/* 2160 */ lw     $ra, 0x1C($sp)
/* 2164 */ addiu  $sp, $sp, 0x28
/* 2168 */ jr     $ra
/* 216C */ nop

# logic 4: starts state 1
glabel Lunaimar_logicHide
/* 2170 */ lui    $gp, 0x0
/* 2174 */ ori    $gp, $gp, 0x0
/* 2178 */ nop
/* 217C */ addiu  $sp, $sp, -0x20
/* 2180 */ sw     $ra, 0x1C($sp)
/* 2184 */ sw     $gp, 0x18($sp)
/* 2188 */ sw     $a2, 0x28($sp)
/* 218C */ lb     $t6, 0x273($a1)
/* 2190 */ beql   $t6, $zero, .L21BC
/* 2194 */ or     $v0, $zero, $zero
/* 2198 */ lw     $t7, GOT_gDLL_objfsa($gp)
/* 219C */ addiu  $a2, $zero, 0x1
/* 21A0 */ lw     $t7, 0x0($t7)
/* 21A4 */ lw     $t8, 0x0($t7)
/* 21A8 */ lw     $t9, 0x14($t8)  # gDLL_objfsa[4]
/* 21AC */ jalr   $t9
/* 21B0 */ nop
/* 21B4 */ lw     $gp, 0x18($sp)
/* 21B8 */ or     $v0, $zero, $zero
.L21BC:
/* 21BC */ lw     $ra, 0x1C($sp)
/* 21C0 */ addiu  $sp, $sp, 0x20
/* 21C4 */ jr     $ra
/* 21C8 */ nop

# logic 5: back to hiding if the target is lost, else idle or, by a percentage of the placement, attack
glabel Lunaimar_logicFight
/* 21CC */ lui    $gp, 0x0
/* 21D0 */ ori    $gp, $gp, 0x0
/* 21D4 */ nop
/* 21D8 */ addiu  $sp, $sp, -0x30
/* 21DC */ sw     $s0, 0x14($sp)
/* 21E0 */ or     $s0, $a1, $zero
/* 21E4 */ sw     $ra, 0x1C($sp)
/* 21E8 */ sw     $gp, 0x18($sp)
/* 21EC */ sw     $a0, 0x30($sp)
/* 21F0 */ sw     $a2, 0x38($sp)
/* 21F4 */ lw     $t6, 0x30($sp)
/* 21F8 */ lh     $t7, 0x26C($s0)
/* 21FC */ addiu  $at, $zero, 0x2
/* 2200 */ lw     $v0, 0xB8($t6)
/* 2204 */ bne    $t7, $at, .L2240
/* 2208 */ lw     $v1, 0x3F4($v0)
/* 220C */ lw     $at, GOT_D_8008C958($gp)
/* 2210 */ lwc1   $f4, 0x0($v1)
/* 2214 */ mtc1   $zero, $f10
/* 2218 */ lwc1   $f6, 0x0($at)
/* 221C */ addiu  $t8, $zero, 0x1
/* 2220 */ sub.s  $f8, $f4, $f6
/* 2224 */ swc1   $f8, 0x0($v1)
/* 2228 */ lwc1   $f16, 0x0($v1)
/* 222C */ c.le.s $f16, $f10
/* 2230 */ nop
/* 2234 */ bc1fl  .L2244
/* 2238 */ lb     $t9, 0x33A($s0)
/* 223C */ sb     $t8, 0x33A($s0)
.L2240:
/* 2240 */ lb     $t9, 0x33A($s0)
.L2244:
/* 2244 */ bnel   $t9, $zero, .L225C
/* 2248 */ lhu    $t1, 0x3B2($v0)
/* 224C */ lb     $t0, 0x273($s0)
/* 2250 */ beql   $t0, $zero, .L23C0
/* 2254 */ or     $v0, $zero, $zero
/* 2258 */ lhu    $t1, 0x3B2($v0)
.L225C:
/* 225C */ andi   $t2, $t1, 0x4
/* 2260 */ beql   $t2, $zero, .L22A8
/* 2264 */ lhu    $t4, 0x3E2($v0)
/* 2268 */ lhu    $t3, 0x3E2($v0)
/* 226C */ lui    $at, 0x4F80
/* 2270 */ mtc1   $t3, $f18
/* 2274 */ bgez   $t3, .L2288
/* 2278 */ cvt.s.w $f4, $f18
/* 227C */ mtc1   $at, $f6
/* 2280 */ nop
/* 2284 */ add.s  $f4, $f4, $f6
.L2288:
/* 2288 */ lwc1   $f8, 0x2B8($s0)
/* 228C */ c.lt.s $f4, $f8
/* 2290 */ nop
/* 2294 */ bc1fl  .L2308
/* 2298 */ lw     $t7, 0x30($sp)
/* 229C */ b      .L23C0
/* 22A0 */ addiu  $v0, $zero, 0x5
/* 22A4 */ lhu    $t4, 0x3E2($v0)
.L22A8:
/* 22A8 */ lw     $a0, 0x30($sp)
/* 22AC */ or     $a1, $s0, $zero
/* 22B0 */ mtc1   $t4, $f10
/* 22B4 */ lui    $at, 0x4F80
/* 22B8 */ bgez   $t4, .L22CC
/* 22BC */ cvt.s.w $f10, $f10
/* 22C0 */ mtc1   $at, $f16
/* 22C4 */ nop
/* 22C8 */ add.s  $f10, $f10, $f16
.L22CC:
/* 22CC */ lw     $t5, GOT_gDLL_baddiecontrol($gp)
/* 22D0 */ sw     $v1, 0x28($sp)
/* 22D4 */ mfc1   $a2, $f10
/* 22D8 */ lw     $t5, 0x0($t5)
/* 22DC */ addiu  $a3, $zero, 0x1
/* 22E0 */ lw     $t6, 0x0($t5)
/* 22E4 */ lw     $t9, 0x44($t6)  # gDLL_baddiecontrol[16]
/* 22E8 */ jalr   $t9
/* 22EC */ nop
/* 22F0 */ lw     $gp, 0x18($sp)
/* 22F4 */ beqz   $v0, .L2304
/* 22F8 */ lw     $v1, 0x28($sp)
/* 22FC */ b      .L23C0
/* 2300 */ addiu  $v0, $zero, 0x5
.L2304:
/* 2304 */ lw     $t7, 0x30($sp)
.L2308:
/* 2308 */ lw     $t9, GOT_mathRnd($gp)
/* 230C */ or     $a0, $zero, $zero
/* 2310 */ lw     $t8, 0x4C($t7)
/* 2314 */ sw     $v1, 0x28($sp)
/* 2318 */ addiu  $a1, $zero, 0x63
/* 231C */ jalr   $t9
/* 2320 */ sw     $t8, 0x24($sp)
/* 2324 */ lw     $t0, 0x24($sp)
/* 2328 */ lw     $gp, 0x18($sp)
/* 232C */ lw     $v1, 0x28($sp)
/* 2330 */ lbu    $t1, 0x2F($t0)
/* 2334 */ slt    $at, $v0, $t1
/* 2338 */ beqz   $at, .L236C
/* 233C */ nop
/* 2340 */ lw     $t2, GOT_gDLL_objfsa($gp)
/* 2344 */ lw     $a0, 0x30($sp)
/* 2348 */ or     $a1, $s0, $zero
/* 234C */ lw     $t2, 0x0($t2)
/* 2350 */ addiu  $a2, $zero, 0x3
/* 2354 */ lw     $t3, 0x0($t2)
/* 2358 */ lw     $t9, 0x14($t3)  # gDLL_objfsa[4]
/* 235C */ jalr   $t9
/* 2360 */ nop
/* 2364 */ b      .L23BC
/* 2368 */ lw     $gp, 0x18($sp)
.L236C:
/* 236C */ lw     $t9, GOT_mathRnd($gp)
/* 2370 */ addiu  $a0, $zero, 0xA0
/* 2374 */ addiu  $a1, $zero, 0x12C
/* 2378 */ jalr   $t9
/* 237C */ sw     $v1, 0x28($sp)
/* 2380 */ mtc1   $v0, $f18
/* 2384 */ lw     $gp, 0x18($sp)
/* 2388 */ lw     $v1, 0x28($sp)
/* 238C */ cvt.s.w $f6, $f18
/* 2390 */ lw     $t4, GOT_gDLL_objfsa($gp)
/* 2394 */ or     $a1, $s0, $zero
/* 2398 */ addiu  $a2, $zero, 0x2
/* 239C */ swc1   $f6, 0x0($v1)
/* 23A0 */ lw     $t4, 0x0($t4)
/* 23A4 */ lw     $a0, 0x30($sp)
/* 23A8 */ lw     $t5, 0x0($t4)
/* 23AC */ lw     $t9, 0x14($t5)  # gDLL_objfsa[4]
/* 23B0 */ jalr   $t9
/* 23B4 */ nop
/* 23B8 */ lw     $gp, 0x18($sp)
.L23BC:
/* 23BC */ or     $v0, $zero, $zero
.L23C0:
/* 23C0 */ lw     $ra, 0x1C($sp)
/* 23C4 */ lw     $s0, 0x14($sp)
/* 23C8 */ addiu  $sp, $sp, 0x30
/* 23CC */ jr     $ra
/* 23D0 */ nop
/* 23D4 */ nop
/* 23D8 */ nop
/* 23DC */ nop

dll_rodata
ro_0:
    .word 0x461C4000  # 10000f
ro_4:
    .word 0x3C449BA6  # 0.012f
ro_8:
    .word 0x3C23D70A  # 0.01f
ro_C:
    .word 0x3CA3D70A  # 0.02f
ro_10:
    .word 0x3C75C28F  # 0.015f
ro_14:
    .word 0x3C03126F  # 0.008f
ro_18:
    .word 0x3E99999A  # 0.3f
    .word 0x00000000

dll_data
data_0:
    .word 0x0A810A82
data_4:
    .word 0x0A840A85
data_8:
    .word 0x0AC50AC6
data_C:
    .word 0x00000000
    .word 0x00010001
    .word 0x00020000
data_18:
    .word 0x3B83126F  # 0.004f
    .word 0x3BC49BA6  # 0.006f
    .word 0x3C23D70A  # 0.01f
    .word 0x3C23D70A  # 0.01f
    .word 0x3C23D70A  # 0.01f
data_2C:
    .word 0x00000004
    .word 0x00000004
    .word 0x00000004
    .word 0x00000004
    .word 0x00000004
    .word 0x00000004
    .word 0x00000004
    .word 0x00000004
    .word 0x00000004
    .word 0x00000004
    .word 0x00000004
    .word 0x00000004
    .word 0x00000004
    .word 0x00000004
    .word 0x00000004
    .word 0x00000004
    .word 0x00000004
    .word 0x00000004
    .word 0x00000004
    .word 0x00000004
    .word 0x00000004
    .word 0x00000004
    .word 0x00000004
    .word 0x00000004
    .word 0x00000004
    .word 0x00000004
    .word 0x00000004
    .word 0x00000004
data_9C:
    .word 0xFFFFFFFF
    .word 0xFFFFFFFF
    .word 0xFFFFFFFF
    .word 0xFFFFFFFF
    .word 0xFFFFFFFF
    .word 0xFFFFFFFF
    .word 0xFFFFFFFF
data_B8:
    .word 0x02060167
    .word 0x01650206
data_C0:
    .word 0x02060167
    .word 0x01650206
    .word 0x00000000
    .word 0x00000000

dll_bss
bss_0: .space 0x18
bss_18: .space 0x18
bss_30: .space 0x8
bss_38: .space 0x4
bss_3C: .space 0x4
bss_40: .space 0x4
bss_44: .space 0xC
