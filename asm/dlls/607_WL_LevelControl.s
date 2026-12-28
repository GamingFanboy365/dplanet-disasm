# DLL 607 (id 0x818E): WL_LevelControl (objects: WL_LevelControl)
# text 0x19E0, rodata 0x50, data 0x20, bss 0x0
.include "dll.inc"

dll_header 7, 1, 1
dll_ctor   WL_LevelControl_ctor
dll_dtor   WL_LevelControl_dtor
dll_export WL_LevelControl_setup  # 0
dll_export WL_LevelControl_control  # 1
dll_export WL_LevelControl_update  # 2
dll_export WL_LevelControl_print  # 3
dll_export WL_LevelControl_free  # 4
dll_export WL_LevelControl_getModelFlags  # 5
dll_export WL_LevelControl_getStateSize  # 6
dll_header_end

dll_got
got_import objAddObjectType, 0x10
got_import gDLL_gameplay, 0x14
got_import envFxActionStart, 0x18
got_import bitTableSet, 0x1C
got_import objDrawModel, 0x20
got_import objFreeObjectType, 0x24
got_import bitTableGet, 0x28
got_import objGetGroup, 0x2C
got_import gDLL_amsfx, 0x30
got_import objGetPlayer, 0x34
got_import envLightFxStart, 0x38
got_import hitLinesEnable, 0x3C
got_import objGetNearestType, 0x40
got_import objFreeObject, 0x44
got_import mapWarp, 0x48
got_import D_8008C950, 0x4C
got_import mathRnd, 0x50
dll_gp_relocs
    .word WL_LevelControl_setup
    .word WL_LevelControl_control
    .word WL_LevelControl_print
    .word WL_LevelControl_free
    .word WL_LevelControl_checkShipGone
    .word WL_LevelControl_checkShipArea
    .word WL_LevelControl_controlAct1
    .word WL_LevelControl_controlAct2
    .word WL_LevelControl_controlAct3
    .word WL_LevelControl_controlAct4
    .word WL_LevelControl_controlAct5
    .word WL_LevelControl_controlAct6
    .word WL_LevelControl_controlAct7
dll_data_relocs
dll_got_end

dll_text

glabel WL_LevelControl_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel WL_LevelControl_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel WL_LevelControl_setup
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
/* 0040 */ lw     $t9, GOT_objAddObjectType($gp)
/* 0044 */ or     $a0, $s0, $zero
/* 0048 */ addiu  $a1, $zero, 0xA
/* 004C */ jalr   $t9
/* 0050 */ nop
/* 0054 */ lw     $gp, 0x18($sp)
/* 0058 */ lw     $v1, 0xB8($s0)
/* 005C */ addiu  $t6, $zero, 0x1E
/* 0060 */ lw     $t7, GOT_gDLL_gameplay($gp)
/* 0064 */ sb     $zero, 0x7($v1)
/* 0068 */ sh     $t6, 0x2($v1)
/* 006C */ lw     $t7, 0x0($t7)
/* 0070 */ lb     $a0, 0xAC($s0)
/* 0074 */ sw     $v1, 0x24($sp)
/* 0078 */ lw     $t8, 0x0($t7)
/* 007C */ lw     $t9, 0x40($t8)  # gDLL_gameplay[15]
/* 0080 */ jalr   $t9
/* 0084 */ nop
/* 0088 */ sltiu  $at, $v0, 0x8
/* 008C */ lw     $gp, 0x18($sp)
/* 0090 */ beqz   $at, .L248
/* 0094 */ lw     $v1, 0x24($sp)
/* 0098 */ lw     $at, GOT_ro($gp)
/* 009C */ sll    $t0, $v0, 2
/* 00A0 */ addu   $at, $at, $t0
/* 00A4 */ lw     $t0, %lo(jtbl_0)($at)
/* 00A8 */ addu   $t0, $t0, $gp
/* 00AC */ jr     $t0
/* 00B0 */ nop
.LB4:
/* 00B4 */ lw     $t1, GOT_gDLL_gameplay($gp)
/* 00B8 */ addiu  $a0, $zero, 0xE
/* 00BC */ addiu  $a1, $zero, 0x1
/* 00C0 */ lw     $t1, 0x0($t1)
/* 00C4 */ lw     $t2, 0x0($t1)
/* 00C8 */ lw     $t9, 0x44($t2)  # gDLL_gameplay[16]
/* 00CC */ jalr   $t9
/* 00D0 */ nop
/* 00D4 */ lw     $gp, 0x18($sp)
/* 00D8 */ addiu  $a0, $zero, 0xE
/* 00DC */ or     $a1, $zero, $zero
/* 00E0 */ lw     $t3, GOT_gDLL_gameplay($gp)
/* 00E4 */ addiu  $a2, $zero, 0x1
/* 00E8 */ lw     $t3, 0x0($t3)
/* 00EC */ lw     $t4, 0x0($t3)
/* 00F0 */ lw     $t9, 0x50($t4)  # gDLL_gameplay[19]
/* 00F4 */ jalr   $t9
/* 00F8 */ nop
/* 00FC */ b      .L248
/* 0100 */ lw     $gp, 0x18($sp)
.L104:
/* 0104 */ lw     $t9, GOT_envFxActionStart($gp)
/* 0108 */ or     $a0, $s0, $zero
/* 010C */ or     $a1, $s0, $zero
/* 0110 */ addiu  $a2, $zero, 0xA5
/* 0114 */ or     $a3, $zero, $zero
/* 0118 */ jalr   $t9
/* 011C */ sw     $v1, 0x24($sp)
/* 0120 */ lw     $gp, 0x18($sp)
/* 0124 */ or     $a0, $s0, $zero
/* 0128 */ or     $a1, $s0, $zero
/* 012C */ lw     $t9, GOT_envFxActionStart($gp)
/* 0130 */ addiu  $a2, $zero, 0xA6
/* 0134 */ or     $a3, $zero, $zero
/* 0138 */ jalr   $t9
/* 013C */ nop
/* 0140 */ lw     $v1, 0x24($sp)
/* 0144 */ lw     $gp, 0x18($sp)
/* 0148 */ addiu  $t5, $zero, -0x1
/* 014C */ b      .L248
/* 0150 */ sh     $t5, 0x0($v1)
.L154:
/* 0154 */ lw     $t9, GOT_envFxActionStart($gp)
/* 0158 */ or     $a0, $s0, $zero
/* 015C */ or     $a1, $s0, $zero
/* 0160 */ addiu  $a2, $zero, 0xE4
/* 0164 */ jalr   $t9
/* 0168 */ or     $a3, $zero, $zero
/* 016C */ lw     $gp, 0x18($sp)
/* 0170 */ or     $a0, $s0, $zero
/* 0174 */ or     $a1, $s0, $zero
/* 0178 */ lw     $t9, GOT_envFxActionStart($gp)
/* 017C */ addiu  $a2, $zero, 0xE5
/* 0180 */ or     $a3, $zero, $zero
/* 0184 */ jalr   $t9
/* 0188 */ nop
/* 018C */ b      .L248
/* 0190 */ lw     $gp, 0x18($sp)
.L194:
/* 0194 */ lw     $t9, GOT_envFxActionStart($gp)
/* 0198 */ or     $a0, $s0, $zero
/* 019C */ or     $a1, $s0, $zero
/* 01A0 */ addiu  $a2, $zero, 0xA5
/* 01A4 */ jalr   $t9
/* 01A8 */ or     $a3, $zero, $zero
/* 01AC */ lw     $gp, 0x18($sp)
/* 01B0 */ or     $a0, $s0, $zero
/* 01B4 */ or     $a1, $s0, $zero
/* 01B8 */ lw     $t9, GOT_envFxActionStart($gp)
/* 01BC */ addiu  $a2, $zero, 0xA6
/* 01C0 */ or     $a3, $zero, $zero
/* 01C4 */ jalr   $t9
/* 01C8 */ nop
/* 01CC */ lw     $gp, 0x18($sp)
/* 01D0 */ addiu  $a0, $zero, 0x164
/* 01D4 */ addiu  $a1, $zero, 0x1
/* 01D8 */ lw     $t9, GOT_bitTableSet($gp)
/* 01DC */ jalr   $t9
/* 01E0 */ nop
/* 01E4 */ b      .L248
/* 01E8 */ lw     $gp, 0x18($sp)
.L1EC:
/* 01EC */ lw     $t9, GOT_envFxActionStart($gp)
/* 01F0 */ or     $a0, $s0, $zero
/* 01F4 */ or     $a1, $s0, $zero
/* 01F8 */ addiu  $a2, $zero, 0xE4
/* 01FC */ or     $a3, $zero, $zero
/* 0200 */ jalr   $t9
/* 0204 */ sw     $v1, 0x24($sp)
/* 0208 */ lw     $gp, 0x18($sp)
/* 020C */ or     $a0, $s0, $zero
/* 0210 */ or     $a1, $s0, $zero
/* 0214 */ lw     $t9, GOT_envFxActionStart($gp)
/* 0218 */ addiu  $a2, $zero, 0xE5
/* 021C */ or     $a3, $zero, $zero
/* 0220 */ jalr   $t9
/* 0224 */ nop
/* 0228 */ lw     $v1, 0x24($sp)
/* 022C */ lw     $gp, 0x18($sp)
/* 0230 */ addiu  $t7, $zero, 0x1E
/* 0234 */ addiu  $t6, $zero, 0x2BC
/* 0238 */ andi   $t8, $t7, 0xFF
/* 023C */ sh     $t6, 0x4($v1)
/* 0240 */ sb     $t7, 0x6($v1)
/* 0244 */ sh     $t8, 0x2($v1)
.L248:
/* 0248 */ lw     $ra, 0x1C($sp)
/* 024C */ lw     $s0, 0x14($sp)
/* 0250 */ addiu  $sp, $sp, 0x28
/* 0254 */ jr     $ra
/* 0258 */ nop

# export 1
glabel WL_LevelControl_control
/* 025C */ lui    $gp, 0x0
/* 0260 */ ori    $gp, $gp, 0x0
/* 0264 */ nop
/* 0268 */ addiu  $sp, $sp, -0x20
/* 026C */ sw     $ra, 0x1C($sp)
/* 0270 */ sw     $gp, 0x18($sp)
/* 0274 */ or     $a1, $a0, $zero
/* 0278 */ lw     $t6, GOT_gDLL_gameplay($gp)
/* 027C */ lb     $a0, 0xAC($a1)
/* 0280 */ sw     $a1, 0x20($sp)
/* 0284 */ lw     $t6, 0x0($t6)
/* 0288 */ lw     $t7, 0x0($t6)
/* 028C */ lw     $t9, 0x40($t7)  # gDLL_gameplay[15]
/* 0290 */ jalr   $t9
/* 0294 */ nop
/* 0298 */ sltiu  $at, $v0, 0x8
/* 029C */ lw     $gp, 0x18($sp)
/* 02A0 */ beqz   $at, .L384
/* 02A4 */ lw     $a1, 0x20($sp)
/* 02A8 */ lw     $at, GOT_ro($gp)
/* 02AC */ sll    $t8, $v0, 2
/* 02B0 */ addu   $at, $at, $t8
/* 02B4 */ lw     $t8, %lo(jtbl_20)($at)
/* 02B8 */ addu   $t8, $t8, $gp
/* 02BC */ jr     $t8
/* 02C0 */ nop
.L2C4:
/* 02C4 */ lw     $t9, GOT_text($gp)
/* 02C8 */ or     $a0, $a1, $zero
/* 02CC */ addiu  $t9, $t9, %lo(WL_LevelControl_controlAct1)
/* 02D0 */ jalr   $t9
/* 02D4 */ nop
/* 02D8 */ b      .L384
/* 02DC */ lw     $gp, 0x18($sp)
.L2E0:
/* 02E0 */ lw     $t9, GOT_text($gp)
/* 02E4 */ or     $a0, $a1, $zero
/* 02E8 */ addiu  $t9, $t9, %lo(WL_LevelControl_controlAct2)
/* 02EC */ jalr   $t9
/* 02F0 */ nop
/* 02F4 */ b      .L384
/* 02F8 */ lw     $gp, 0x18($sp)
.L2FC:
/* 02FC */ lw     $t9, GOT_text($gp)
/* 0300 */ or     $a0, $a1, $zero
/* 0304 */ addiu  $t9, $t9, %lo(WL_LevelControl_controlAct3)
/* 0308 */ jalr   $t9
/* 030C */ nop
/* 0310 */ b      .L384
/* 0314 */ lw     $gp, 0x18($sp)
.L318:
/* 0318 */ lw     $t9, GOT_text($gp)
/* 031C */ or     $a0, $a1, $zero
/* 0320 */ addiu  $t9, $t9, %lo(WL_LevelControl_controlAct4)
/* 0324 */ jalr   $t9
/* 0328 */ nop
/* 032C */ b      .L384
/* 0330 */ lw     $gp, 0x18($sp)
.L334:
/* 0334 */ lw     $t9, GOT_text($gp)
/* 0338 */ or     $a0, $a1, $zero
/* 033C */ addiu  $t9, $t9, %lo(WL_LevelControl_controlAct5)
/* 0340 */ jalr   $t9
/* 0344 */ nop
/* 0348 */ b      .L384
/* 034C */ lw     $gp, 0x18($sp)
.L350:
/* 0350 */ lw     $t9, GOT_text($gp)
/* 0354 */ or     $a0, $a1, $zero
/* 0358 */ addiu  $t9, $t9, %lo(WL_LevelControl_controlAct6)
/* 035C */ jalr   $t9
/* 0360 */ nop
/* 0364 */ b      .L384
/* 0368 */ lw     $gp, 0x18($sp)
.L36C:
/* 036C */ lw     $t9, GOT_text($gp)
/* 0370 */ or     $a0, $a1, $zero
/* 0374 */ addiu  $t9, $t9, %lo(WL_LevelControl_controlAct7)
/* 0378 */ jalr   $t9
/* 037C */ nop
/* 0380 */ lw     $gp, 0x18($sp)
.L384:
/* 0384 */ lw     $ra, 0x1C($sp)
/* 0388 */ addiu  $sp, $sp, 0x20
/* 038C */ jr     $ra
/* 0390 */ nop

# export 2
glabel WL_LevelControl_update
/* 0394 */ sw     $a0, 0x0($sp)
/* 0398 */ jr     $ra
/* 039C */ nop

# export 3
glabel WL_LevelControl_print
/* 03A0 */ lui    $gp, 0x0
/* 03A4 */ ori    $gp, $gp, 0x0
/* 03A8 */ nop
/* 03AC */ addiu  $sp, $sp, -0x28
/* 03B0 */ sw     $ra, 0x24($sp)
/* 03B4 */ sw     $gp, 0x20($sp)
/* 03B8 */ lb     $t6, 0x3F($sp)
/* 03BC */ lw     $t7, 0x38($sp)
/* 03C0 */ lui    $at, 0x3F80
/* 03C4 */ beql   $t6, $zero, .L3E8
/* 03C8 */ lw     $ra, 0x24($sp)
/* 03CC */ lw     $t9, GOT_objDrawModel($gp)
/* 03D0 */ mtc1   $at, $f18
/* 03D4 */ sw     $t7, 0x10($sp)
/* 03D8 */ jalr   $t9
/* 03DC */ swc1   $f18, 0x14($sp)
/* 03E0 */ lw     $gp, 0x20($sp)
/* 03E4 */ lw     $ra, 0x24($sp)
.L3E8:
/* 03E8 */ addiu  $sp, $sp, 0x28
/* 03EC */ jr     $ra
/* 03F0 */ nop

# export 4
glabel WL_LevelControl_free
/* 03F4 */ lui    $gp, 0x0
/* 03F8 */ ori    $gp, $gp, 0x0
/* 03FC */ nop
/* 0400 */ addiu  $sp, $sp, -0x20
/* 0404 */ sw     $ra, 0x1C($sp)
/* 0408 */ sw     $gp, 0x18($sp)
/* 040C */ sw     $a0, 0x20($sp)
/* 0410 */ sw     $a1, 0x24($sp)
/* 0414 */ lw     $t9, GOT_objFreeObjectType($gp)
/* 0418 */ lw     $a0, 0x20($sp)
/* 041C */ addiu  $a1, $zero, 0xA
/* 0420 */ jalr   $t9
/* 0424 */ nop
/* 0428 */ lw     $gp, 0x18($sp)
/* 042C */ lw     $ra, 0x1C($sp)
/* 0430 */ addiu  $sp, $sp, 0x20
/* 0434 */ jr     $ra
/* 0438 */ nop

# export 5
glabel WL_LevelControl_getModelFlags
/* 043C */ sw     $a0, 0x0($sp)
/* 0440 */ or     $v0, $zero, $zero
/* 0444 */ jr     $ra
/* 0448 */ nop

# export 6
glabel WL_LevelControl_getStateSize
/* 044C */ sw     $a0, 0x0($sp)
/* 0450 */ sw     $a1, 0x4($sp)
/* 0454 */ addiu  $v0, $zero, 0xA
/* 0458 */ jr     $ra
/* 045C */ nop

# sets bit 0xD1 and map group 1 when neither Galleon object is in group 7 any more
glabel WL_LevelControl_checkShipGone
/* 0460 */ lui    $gp, 0x0
/* 0464 */ ori    $gp, $gp, 0x0
/* 0468 */ nop
/* 046C */ addiu  $sp, $sp, -0x40
/* 0470 */ sw     $ra, 0x1C($sp)
/* 0474 */ sw     $gp, 0x18($sp)
/* 0478 */ sw     $a0, 0x40($sp)
/* 047C */ sw     $a1, 0x44($sp)
/* 0480 */ lw     $t9, GOT_bitTableGet($gp)
/* 0484 */ addiu  $a0, $zero, 0x78
/* 0488 */ jalr   $t9
/* 048C */ nop
/* 0490 */ bnez   $v0, .L638
/* 0494 */ lw     $gp, 0x18($sp)
/* 0498 */ lw     $t9, GOT_objGetGroup($gp)
/* 049C */ addiu  $a0, $zero, 0x7
/* 04A0 */ addiu  $a1, $sp, 0x38
/* 04A4 */ jalr   $t9
/* 04A8 */ nop
/* 04AC */ lw     $t6, 0x38($sp)
/* 04B0 */ lw     $gp, 0x18($sp)
/* 04B4 */ addiu  $t0, $zero, 0x1
/* 04B8 */ blez   $t6, .L5A8
/* 04BC */ or     $a1, $zero, $zero
/* 04C0 */ andi   $v1, $t6, 0x3
/* 04C4 */ beqz   $v1, .L510
/* 04C8 */ or     $t1, $v1, $zero
/* 04CC */ sll    $t7, $zero, 2
/* 04D0 */ addu   $a0, $v0, $t7
/* 04D4 */ addiu  $a3, $zero, 0x8E
/* 04D8 */ addiu  $a2, $zero, 0x139
.L4DC:
/* 04DC */ lw     $t8, 0x0($a0)
/* 04E0 */ addiu  $a1, $a1, 0x1
/* 04E4 */ lh     $v1, 0x46($t8)
/* 04E8 */ beql   $a2, $v1, .L4FC
/* 04EC */ or     $t0, $zero, $zero
/* 04F0 */ bne    $a3, $v1, .L4FC
/* 04F4 */ nop
/* 04F8 */ or     $t0, $zero, $zero
.L4FC:
/* 04FC */ bne    $t1, $a1, .L4DC
/* 0500 */ addiu  $a0, $a0, 0x4
/* 0504 */ lw     $t9, 0x38($sp)
/* 0508 */ beq    $a1, $t9, .L5A8
/* 050C */ nop
.L510:
/* 0510 */ lw     $t2, 0x38($sp)
/* 0514 */ sll    $t4, $a1, 2
/* 0518 */ addu   $a0, $v0, $t4
/* 051C */ sll    $t3, $t2, 2
/* 0520 */ addu   $t1, $t3, $v0
/* 0524 */ addiu  $a2, $zero, 0x139
/* 0528 */ addiu  $a3, $zero, 0x8E
/* 052C */ lw     $t5, 0x0($a0)
.L530:
/* 0530 */ lh     $v1, 0x46($t5)
/* 0534 */ beql   $a2, $v1, .L548
/* 0538 */ or     $t0, $zero, $zero
/* 053C */ bnel   $a3, $v1, .L54C
/* 0540 */ lw     $t6, 0x4($a0)
/* 0544 */ or     $t0, $zero, $zero
.L548:
/* 0548 */ lw     $t6, 0x4($a0)
.L54C:
/* 054C */ lh     $v1, 0x46($t6)
/* 0550 */ beql   $a2, $v1, .L564
/* 0554 */ or     $t0, $zero, $zero
/* 0558 */ bnel   $a3, $v1, .L568
/* 055C */ lw     $t7, 0x8($a0)
/* 0560 */ or     $t0, $zero, $zero
.L564:
/* 0564 */ lw     $t7, 0x8($a0)
.L568:
/* 0568 */ lh     $v1, 0x46($t7)
/* 056C */ beql   $a2, $v1, .L580
/* 0570 */ or     $t0, $zero, $zero
/* 0574 */ bnel   $a3, $v1, .L584
/* 0578 */ lw     $t8, 0xC($a0)
/* 057C */ or     $t0, $zero, $zero
.L580:
/* 0580 */ lw     $t8, 0xC($a0)
.L584:
/* 0584 */ addiu  $a0, $a0, 0x10
/* 0588 */ lh     $v1, 0x46($t8)
/* 058C */ beql   $a2, $v1, .L5A0
/* 0590 */ or     $t0, $zero, $zero
/* 0594 */ bne    $a3, $v1, .L5A0
/* 0598 */ nop
/* 059C */ or     $t0, $zero, $zero
.L5A0:
/* 05A0 */ bnel   $a0, $t1, .L530
/* 05A4 */ lw     $t5, 0x0($a0)
.L5A8:
/* 05A8 */ beql   $t0, $zero, .L63C
/* 05AC */ lw     $ra, 0x1C($sp)
/* 05B0 */ lw     $t2, GOT_gDLL_gameplay($gp)
/* 05B4 */ lw     $t9, 0x40($sp)
/* 05B8 */ addiu  $a1, $zero, 0x1
/* 05BC */ lw     $t2, 0x0($t2)
/* 05C0 */ lb     $a0, 0xAC($t9)
/* 05C4 */ lw     $t3, 0x0($t2)
/* 05C8 */ lw     $t9, 0x4C($t3)  # gDLL_gameplay[18]
/* 05CC */ jalr   $t9
/* 05D0 */ nop
/* 05D4 */ bnez   $v0, .L608
/* 05D8 */ lw     $gp, 0x18($sp)
/* 05DC */ lw     $t5, GOT_gDLL_gameplay($gp)
/* 05E0 */ lw     $t4, 0x40($sp)
/* 05E4 */ addiu  $a1, $zero, 0x1
/* 05E8 */ lw     $t5, 0x0($t5)
/* 05EC */ addiu  $a2, $zero, 0x1
/* 05F0 */ lb     $a0, 0xAC($t4)
/* 05F4 */ lw     $t6, 0x0($t5)
/* 05F8 */ lw     $t9, 0x50($t6)  # gDLL_gameplay[19]
/* 05FC */ jalr   $t9
/* 0600 */ nop
/* 0604 */ lw     $gp, 0x18($sp)
.L608:
/* 0608 */ lw     $t9, GOT_bitTableSet($gp)
/* 060C */ addiu  $a0, $zero, 0xD1
/* 0610 */ addiu  $a1, $zero, 0x1
/* 0614 */ jalr   $t9
/* 0618 */ nop
/* 061C */ lw     $v0, 0x44($sp)
/* 0620 */ lw     $gp, 0x18($sp)
/* 0624 */ addiu  $t7, $zero, 0x1
/* 0628 */ lbu    $t8, 0x8($v0)
/* 062C */ sb     $t7, 0x7($v0)
/* 0630 */ ori    $t2, $t8, 0x1
/* 0634 */ sb     $t2, 0x8($v0)
.L638:
/* 0638 */ lw     $ra, 0x1C($sp)
.L63C:
/* 063C */ addiu  $sp, $sp, 0x40
/* 0640 */ jr     $ra
/* 0644 */ nop

# switches map group 1 off when bit 0xD1 is cleared; bit 0x355 only sets a flag
glabel WL_LevelControl_checkShipArea
/* 0648 */ lui    $gp, 0x0
/* 064C */ ori    $gp, $gp, 0x0
/* 0650 */ nop
/* 0654 */ addiu  $sp, $sp, -0x30
/* 0658 */ sw     $s0, 0x14($sp)
/* 065C */ or     $s0, $a1, $zero
/* 0660 */ sw     $ra, 0x1C($sp)
/* 0664 */ sw     $gp, 0x18($sp)
/* 0668 */ sw     $a0, 0x30($sp)
/* 066C */ lw     $t9, GOT_bitTableGet($gp)
/* 0670 */ addiu  $a0, $zero, 0x355
/* 0674 */ jalr   $t9
/* 0678 */ nop
/* 067C */ sw     $v0, 0x2C($sp)
/* 0680 */ lbu    $t6, 0x8($s0)
/* 0684 */ lw     $gp, 0x18($sp)
/* 0688 */ andi   $t7, $t6, 0x1
/* 068C */ beql   $t7, $zero, .L714
/* 0690 */ lbu    $t6, 0x8($s0)
/* 0694 */ lw     $t9, GOT_bitTableGet($gp)
/* 0698 */ addiu  $a0, $zero, 0xD1
/* 069C */ jalr   $t9
/* 06A0 */ nop
/* 06A4 */ bnez   $v0, .L710
/* 06A8 */ lw     $gp, 0x18($sp)
/* 06AC */ lw     $t9, GOT_gDLL_gameplay($gp)
/* 06B0 */ lw     $t8, 0x30($sp)
/* 06B4 */ addiu  $a1, $zero, 0x1
/* 06B8 */ lw     $t9, 0x0($t9)
/* 06BC */ lb     $a0, 0xAC($t8)
/* 06C0 */ lw     $t0, 0x0($t9)
/* 06C4 */ lw     $t9, 0x4C($t0)  # gDLL_gameplay[18]
/* 06C8 */ jalr   $t9
/* 06CC */ nop
/* 06D0 */ beqz   $v0, .L704
/* 06D4 */ lw     $gp, 0x18($sp)
/* 06D8 */ lw     $t2, GOT_gDLL_gameplay($gp)
/* 06DC */ lw     $t1, 0x30($sp)
/* 06E0 */ addiu  $a1, $zero, 0x1
/* 06E4 */ lw     $t2, 0x0($t2)
/* 06E8 */ or     $a2, $zero, $zero
/* 06EC */ lb     $a0, 0xAC($t1)
/* 06F0 */ lw     $t3, 0x0($t2)
/* 06F4 */ lw     $t9, 0x50($t3)  # gDLL_gameplay[19]
/* 06F8 */ jalr   $t9
/* 06FC */ nop
/* 0700 */ lw     $gp, 0x18($sp)
.L704:
/* 0704 */ lbu    $t4, 0x8($s0)
/* 0708 */ andi   $t5, $t4, 0xFFFE
/* 070C */ sb     $t5, 0x8($s0)
.L710:
/* 0710 */ lbu    $t6, 0x8($s0)
.L714:
/* 0714 */ lw     $t8, 0x2C($sp)
/* 0718 */ andi   $t7, $t6, 0x2
/* 071C */ bnel   $t7, $zero, .L794
/* 0720 */ lw     $ra, 0x1C($sp)
/* 0724 */ beql   $t8, $zero, .L794
/* 0728 */ lw     $ra, 0x1C($sp)
/* 072C */ lw     $t9, GOT_objGetGroup($gp)
/* 0730 */ addiu  $a0, $zero, 0x7
/* 0734 */ addiu  $a1, $sp, 0x28
/* 0738 */ jalr   $t9
/* 073C */ nop
/* 0740 */ lw     $t0, 0x28($sp)
/* 0744 */ lw     $gp, 0x18($sp)
/* 0748 */ or     $v1, $zero, $zero
/* 074C */ blez   $t0, .L784
/* 0750 */ addiu  $a0, $zero, 0x139
/* 0754 */ sll    $t1, $v1, 2
.L758:
/* 0758 */ addu   $t2, $v0, $t1
/* 075C */ lw     $t3, 0x0($t2)
/* 0760 */ lw     $t4, 0x28($sp)
/* 0764 */ lh     $t9, 0x46($t3)
/* 0768 */ bnel   $a0, $t9, .L778
/* 076C */ addiu  $v1, $v1, 0x1
/* 0770 */ lw     $v1, 0x28($sp)
/* 0774 */ addiu  $v1, $v1, 0x1
.L778:
/* 0778 */ slt    $at, $v1, $t4
/* 077C */ bnel   $at, $zero, .L758
/* 0780 */ sll    $t1, $v1, 2
.L784:
/* 0784 */ lbu    $t5, 0x8($s0)
/* 0788 */ ori    $t6, $t5, 0x2
/* 078C */ sb     $t6, 0x8($s0)
/* 0790 */ lw     $ra, 0x1C($sp)
.L794:
/* 0794 */ lw     $s0, 0x14($sp)
/* 0798 */ addiu  $sp, $sp, 0x30
/* 079C */ jr     $ra
/* 07A0 */ nop

# act 1: sound when all of bits 0xB1-0xB3 are set, ship checks
glabel WL_LevelControl_controlAct1
/* 07A4 */ lui    $gp, 0x0
/* 07A8 */ ori    $gp, $gp, 0x0
/* 07AC */ nop
/* 07B0 */ addiu  $sp, $sp, -0x38
/* 07B4 */ sw     $ra, 0x2C($sp)
/* 07B8 */ sw     $gp, 0x28($sp)
/* 07BC */ sw     $s0, 0x24($sp)
/* 07C0 */ sw     $a0, 0x38($sp)
/* 07C4 */ lw     $t9, GOT_bitTableGet($gp)
/* 07C8 */ lw     $t6, 0x38($sp)
/* 07CC */ addiu  $a0, $zero, 0xB1
/* 07D0 */ jalr   $t9
/* 07D4 */ lw     $s0, 0xB8($t6)
/* 07D8 */ lw     $gp, 0x28($sp)
/* 07DC */ addiu  $a0, $zero, 0xB2
/* 07E0 */ sb     $v0, 0x33($sp)
/* 07E4 */ lw     $t9, GOT_bitTableGet($gp)
/* 07E8 */ jalr   $t9
/* 07EC */ nop
/* 07F0 */ lw     $gp, 0x28($sp)
/* 07F4 */ lbu    $t0, 0x33($sp)
/* 07F8 */ addiu  $a0, $zero, 0xB3
/* 07FC */ lw     $t9, GOT_bitTableGet($gp)
/* 0800 */ addu   $t7, $t0, $v0
/* 0804 */ sb     $t7, 0x33($sp)
/* 0808 */ jalr   $t9
/* 080C */ nop
/* 0810 */ lbu    $t0, 0x33($sp)
/* 0814 */ addiu  $v1, $zero, 0x3
/* 0818 */ lw     $gp, 0x28($sp)
/* 081C */ addu   $t0, $t0, $v0
/* 0820 */ andi   $t8, $t0, 0xFF
/* 0824 */ bne    $v1, $t8, .L87C
/* 0828 */ or     $t0, $t8, $zero
/* 082C */ lw     $t9, GOT_data($gp)
/* 0830 */ lbu    $t9, %lo(data_0)($t9)
/* 0834 */ beq    $v1, $t9, .L87C
/* 0838 */ nop
/* 083C */ lw     $t1, GOT_gDLL_amsfx($gp)
/* 0840 */ sw     $zero, 0x10($sp)
/* 0844 */ sw     $zero, 0x14($sp)
/* 0848 */ lw     $t1, 0x0($t1)
/* 084C */ sw     $zero, 0x18($sp)
/* 0850 */ sb     $t8, 0x33($sp)
/* 0854 */ lw     $t2, 0x0($t1)
/* 0858 */ lw     $a0, 0x38($sp)
/* 085C */ addiu  $a1, $zero, 0xB89
/* 0860 */ lw     $t9, 0xC($t2)  # gDLL_amsfx[2]
/* 0864 */ addiu  $a2, $zero, 0x7F
/* 0868 */ or     $a3, $zero, $zero
/* 086C */ jalr   $t9
/* 0870 */ nop
/* 0874 */ lw     $gp, 0x28($sp)
/* 0878 */ lbu    $t0, 0x33($sp)
.L87C:
/* 087C */ lw     $at, GOT_data($gp)
/* 0880 */ addiu  $a0, $zero, 0x1
/* 0884 */ sb     $t0, %lo(data_0)($at)
/* 0888 */ lbu    $v1, 0x7($s0)
/* 088C */ beqz   $v1, .L8C8
/* 0890 */ nop
/* 0894 */ bnel   $v1, $a0, .L930
/* 0898 */ lw     $ra, 0x2C($sp)
/* 089C */ lbu    $t3, 0x9($s0)
/* 08A0 */ bnel   $a0, $t3, .L930
/* 08A4 */ lw     $ra, 0x2C($sp)
/* 08A8 */ lw     $t9, GOT_text($gp)
/* 08AC */ lw     $a0, 0x38($sp)
/* 08B0 */ or     $a1, $s0, $zero
/* 08B4 */ addiu  $t9, $t9, %lo(WL_LevelControl_checkShipArea)
/* 08B8 */ jalr   $t9
/* 08BC */ nop
/* 08C0 */ b      .L92C
/* 08C4 */ lw     $gp, 0x28($sp)
.L8C8:
/* 08C8 */ lw     $t5, GOT_gDLL_gameplay($gp)
/* 08CC */ lw     $t4, 0x38($sp)
/* 08D0 */ lw     $t5, 0x0($t5)
/* 08D4 */ lb     $a0, 0xAC($t4)
/* 08D8 */ lw     $t6, 0x0($t5)
/* 08DC */ lw     $t9, 0x40($t6)  # gDLL_gameplay[15]
/* 08E0 */ jalr   $t9
/* 08E4 */ nop
/* 08E8 */ lw     $gp, 0x28($sp)
/* 08EC */ addiu  $a0, $zero, 0x1
/* 08F0 */ andi   $v1, $v0, 0xFF
/* 08F4 */ beq    $v1, $a0, .L910
/* 08F8 */ sb     $v0, 0x9($s0)
/* 08FC */ addiu  $at, $zero, 0x2
/* 0900 */ beql   $v1, $at, .L930
/* 0904 */ lw     $ra, 0x2C($sp)
/* 0908 */ b      .L930
/* 090C */ lw     $ra, 0x2C($sp)
.L910:
/* 0910 */ lw     $t9, GOT_text($gp)
/* 0914 */ lw     $a0, 0x38($sp)
/* 0918 */ or     $a1, $s0, $zero
/* 091C */ addiu  $t9, $t9, %lo(WL_LevelControl_checkShipGone)
/* 0920 */ jalr   $t9
/* 0924 */ nop
/* 0928 */ lw     $gp, 0x28($sp)
.L92C:
/* 092C */ lw     $ra, 0x2C($sp)
.L930:
/* 0930 */ lw     $s0, 0x24($sp)
/* 0934 */ addiu  $sp, $sp, 0x38
/* 0938 */ jr     $ra
/* 093C */ nop

# act 2: start bits, sky effects; bit 0x164 adds ten units to the player's object 0xF
glabel WL_LevelControl_controlAct2
/* 0940 */ lui    $gp, 0x0
/* 0944 */ ori    $gp, $gp, 0x0
/* 0948 */ nop
/* 094C */ addiu  $sp, $sp, -0x20
/* 0950 */ sw     $ra, 0x1C($sp)
/* 0954 */ sw     $gp, 0x18($sp)
/* 0958 */ sw     $s0, 0x14($sp)
/* 095C */ sw     $a0, 0x20($sp)
/* 0960 */ lw     $t9, GOT_objGetPlayer($gp)
/* 0964 */ jalr   $t9
/* 0968 */ nop
/* 096C */ lw     $gp, 0x18($sp)
/* 0970 */ or     $s0, $v0, $zero
/* 0974 */ lw     $t6, GOT_data($gp)
/* 0978 */ lbu    $t6, %lo(data_4)($t6)
/* 097C */ beqz   $t6, .LAA4
/* 0980 */ nop
/* 0984 */ lw     $t9, GOT_bitTableGet($gp)
/* 0988 */ addiu  $a0, $zero, 0x277
/* 098C */ jalr   $t9
/* 0990 */ nop
/* 0994 */ bnez   $v0, .LAA4
/* 0998 */ lw     $gp, 0x18($sp)
/* 099C */ lw     $t9, GOT_bitTableSet($gp)
/* 09A0 */ addiu  $a0, $zero, 0x2D
/* 09A4 */ addiu  $a1, $zero, 0x1
/* 09A8 */ jalr   $t9
/* 09AC */ nop
/* 09B0 */ lw     $gp, 0x18($sp)
/* 09B4 */ addiu  $a0, $zero, 0x1D7
/* 09B8 */ addiu  $a1, $zero, 0x1
/* 09BC */ lw     $t9, GOT_bitTableSet($gp)
/* 09C0 */ jalr   $t9
/* 09C4 */ nop
/* 09C8 */ lw     $gp, 0x18($sp)
/* 09CC */ lw     $t9, GOT_objGetPlayer($gp)
/* 09D0 */ jalr   $t9
/* 09D4 */ nop
/* 09D8 */ lw     $gp, 0x18($sp)
/* 09DC */ or     $s0, $v0, $zero
/* 09E0 */ addiu  $a0, $zero, 0xFC
/* 09E4 */ lw     $t9, GOT_bitTableSet($gp)
/* 09E8 */ addiu  $a1, $zero, 0x1
/* 09EC */ jalr   $t9
/* 09F0 */ nop
/* 09F4 */ lw     $t7, 0x68($s0)
/* 09F8 */ lw     $gp, 0x18($sp)
/* 09FC */ or     $a0, $s0, $zero
/* 0A00 */ lw     $t8, 0x0($t7)
/* 0A04 */ addiu  $a1, $zero, 0x14
/* 0A08 */ lw     $t9, 0x3C($t8)
/* 0A0C */ jalr   $t9
/* 0A10 */ nop
/* 0A14 */ lw     $t0, 0x68($s0)
/* 0A18 */ lw     $gp, 0x18($sp)
/* 0A1C */ or     $a0, $s0, $zero
/* 0A20 */ lw     $t1, 0x0($t0)
/* 0A24 */ addiu  $a1, $zero, 0x1
/* 0A28 */ addiu  $a2, $zero, 0x1
/* 0A2C */ lw     $t9, 0xA0($t1)
/* 0A30 */ jalr   $t9
/* 0A34 */ nop
/* 0A38 */ lw     $gp, 0x18($sp)
/* 0A3C */ lw     $a0, 0x20($sp)
/* 0A40 */ addiu  $a2, $zero, 0x204
/* 0A44 */ lw     $t9, GOT_envFxActionStart($gp)
/* 0A48 */ or     $a3, $zero, $zero
/* 0A4C */ or     $a1, $a0, $zero
/* 0A50 */ jalr   $t9
/* 0A54 */ nop
/* 0A58 */ lw     $gp, 0x18($sp)
/* 0A5C */ lw     $a0, 0x20($sp)
/* 0A60 */ addiu  $a2, $zero, 0x205
/* 0A64 */ lw     $t9, GOT_envFxActionStart($gp)
/* 0A68 */ or     $a3, $zero, $zero
/* 0A6C */ or     $a1, $a0, $zero
/* 0A70 */ jalr   $t9
/* 0A74 */ nop
/* 0A78 */ lw     $gp, 0x18($sp)
/* 0A7C */ lw     $a1, 0x20($sp)
/* 0A80 */ addiu  $a2, $zero, 0x206
/* 0A84 */ lw     $t9, GOT_envFxActionStart($gp)
/* 0A88 */ or     $a3, $zero, $zero
/* 0A8C */ or     $a0, $a1, $zero
/* 0A90 */ jalr   $t9
/* 0A94 */ nop
/* 0A98 */ lw     $gp, 0x18($sp)
/* 0A9C */ lw     $at, GOT_data($gp)
/* 0AA0 */ sb     $zero, %lo(data_4)($at)
.LAA4:
/* 0AA4 */ lw     $t9, GOT_bitTableGet($gp)
/* 0AA8 */ addiu  $a0, $zero, 0x164
/* 0AAC */ jalr   $t9
/* 0AB0 */ nop
/* 0AB4 */ beqz   $v0, .LC3C
/* 0AB8 */ lw     $gp, 0x18($sp)
/* 0ABC */ lw     $t3, 0x68($s0)
/* 0AC0 */ or     $a0, $s0, $zero
/* 0AC4 */ addiu  $a1, $zero, 0xF
/* 0AC8 */ lw     $t4, 0x0($t3)
/* 0ACC */ lw     $t9, 0x10C($t4)
/* 0AD0 */ jalr   $t9
/* 0AD4 */ nop
/* 0AD8 */ lw     $gp, 0x18($sp)
/* 0ADC */ beqz   $v0, .LC3C
/* 0AE0 */ or     $s0, $v0, $zero
/* 0AE4 */ lw     $t9, GOT_bitTableGet($gp)
/* 0AE8 */ addiu  $a0, $zero, 0x166
/* 0AEC */ jalr   $t9
/* 0AF0 */ nop
/* 0AF4 */ bnez   $v0, .LC3C
/* 0AF8 */ lw     $gp, 0x18($sp)
/* 0AFC */ lw     $t5, 0x68($s0)
/* 0B00 */ or     $a0, $s0, $zero
/* 0B04 */ addiu  $a1, $zero, 0x1
/* 0B08 */ lw     $t6, 0x0($t5)
/* 0B0C */ lw     $t9, 0x30($t6)
/* 0B10 */ jalr   $t9
/* 0B14 */ nop
/* 0B18 */ lw     $t7, 0x68($s0)
/* 0B1C */ lw     $gp, 0x18($sp)
/* 0B20 */ or     $a0, $s0, $zero
/* 0B24 */ lw     $t8, 0x0($t7)
/* 0B28 */ addiu  $a1, $zero, 0x1
/* 0B2C */ lw     $t9, 0x30($t8)
/* 0B30 */ jalr   $t9
/* 0B34 */ nop
/* 0B38 */ lw     $t0, 0x68($s0)
/* 0B3C */ lw     $gp, 0x18($sp)
/* 0B40 */ or     $a0, $s0, $zero
/* 0B44 */ lw     $t1, 0x0($t0)
/* 0B48 */ addiu  $a1, $zero, 0x1
/* 0B4C */ lw     $t9, 0x30($t1)
/* 0B50 */ jalr   $t9
/* 0B54 */ nop
/* 0B58 */ lw     $t2, 0x68($s0)
/* 0B5C */ lw     $gp, 0x18($sp)
/* 0B60 */ or     $a0, $s0, $zero
/* 0B64 */ lw     $t3, 0x0($t2)
/* 0B68 */ addiu  $a1, $zero, 0x1
/* 0B6C */ lw     $t9, 0x30($t3)
/* 0B70 */ jalr   $t9
/* 0B74 */ nop
/* 0B78 */ lw     $t4, 0x68($s0)
/* 0B7C */ lw     $gp, 0x18($sp)
/* 0B80 */ or     $a0, $s0, $zero
/* 0B84 */ lw     $t5, 0x0($t4)
/* 0B88 */ addiu  $a1, $zero, 0x1
/* 0B8C */ lw     $t9, 0x30($t5)
/* 0B90 */ jalr   $t9
/* 0B94 */ nop
/* 0B98 */ lw     $t6, 0x68($s0)
/* 0B9C */ lw     $gp, 0x18($sp)
/* 0BA0 */ or     $a0, $s0, $zero
/* 0BA4 */ lw     $t7, 0x0($t6)
/* 0BA8 */ addiu  $a1, $zero, 0x1
/* 0BAC */ lw     $t9, 0x30($t7)
/* 0BB0 */ jalr   $t9
/* 0BB4 */ nop
/* 0BB8 */ lw     $t8, 0x68($s0)
/* 0BBC */ lw     $gp, 0x18($sp)
/* 0BC0 */ or     $a0, $s0, $zero
/* 0BC4 */ lw     $t0, 0x0($t8)
/* 0BC8 */ addiu  $a1, $zero, 0x1
/* 0BCC */ lw     $t9, 0x30($t0)
/* 0BD0 */ jalr   $t9
/* 0BD4 */ nop
/* 0BD8 */ lw     $t1, 0x68($s0)
/* 0BDC */ lw     $gp, 0x18($sp)
/* 0BE0 */ or     $a0, $s0, $zero
/* 0BE4 */ lw     $t2, 0x0($t1)
/* 0BE8 */ addiu  $a1, $zero, 0x1
/* 0BEC */ lw     $t9, 0x30($t2)
/* 0BF0 */ jalr   $t9
/* 0BF4 */ nop
/* 0BF8 */ lw     $t3, 0x68($s0)
/* 0BFC */ lw     $gp, 0x18($sp)
/* 0C00 */ or     $a0, $s0, $zero
/* 0C04 */ lw     $t4, 0x0($t3)
/* 0C08 */ addiu  $a1, $zero, 0x1
/* 0C0C */ lw     $t9, 0x30($t4)
/* 0C10 */ jalr   $t9
/* 0C14 */ nop
/* 0C18 */ lw     $t5, 0x68($s0)
/* 0C1C */ lw     $gp, 0x18($sp)
/* 0C20 */ or     $a0, $s0, $zero
/* 0C24 */ lw     $t6, 0x0($t5)
/* 0C28 */ addiu  $a1, $zero, 0x1
/* 0C2C */ lw     $t9, 0x30($t6)
/* 0C30 */ jalr   $t9
/* 0C34 */ nop
/* 0C38 */ lw     $gp, 0x18($sp)
.LC3C:
/* 0C3C */ lw     $ra, 0x1C($sp)
/* 0C40 */ lw     $s0, 0x14($sp)
/* 0C44 */ addiu  $sp, $sp, 0x20
/* 0C48 */ jr     $ra
/* 0C4C */ nop

# act 3: start bits and sky and light effects, once
glabel WL_LevelControl_controlAct3
/* 0C50 */ lui    $gp, 0x0
/* 0C54 */ ori    $gp, $gp, 0x0
/* 0C58 */ nop
/* 0C5C */ addiu  $sp, $sp, -0x28
/* 0C60 */ sw     $s0, 0x1C($sp)
/* 0C64 */ or     $s0, $a0, $zero
/* 0C68 */ sw     $ra, 0x24($sp)
/* 0C6C */ sw     $gp, 0x20($sp)
/* 0C70 */ lw     $t9, GOT_bitTableGet($gp)
/* 0C74 */ addiu  $a0, $zero, 0x316
/* 0C78 */ jalr   $t9
/* 0C7C */ nop
/* 0C80 */ lw     $gp, 0x20($sp)
/* 0C84 */ sltiu  $t6, $v0, 0x1
/* 0C88 */ or     $a0, $s0, $zero
/* 0C8C */ lw     $v1, GOT_data($gp)
/* 0C90 */ lbu    $v1, %lo(data_8)($v1)
/* 0C94 */ and    $t7, $t6, $v1
/* 0C98 */ beqz   $t7, .LDB4
/* 0C9C */ nop
/* 0CA0 */ lw     $t9, GOT_envFxActionStart($gp)
/* 0CA4 */ or     $a1, $s0, $zero
/* 0CA8 */ addiu  $a2, $zero, 0xE4
/* 0CAC */ jalr   $t9
/* 0CB0 */ or     $a3, $zero, $zero
/* 0CB4 */ lw     $gp, 0x20($sp)
/* 0CB8 */ or     $a0, $s0, $zero
/* 0CBC */ or     $a1, $s0, $zero
/* 0CC0 */ lw     $t9, GOT_envFxActionStart($gp)
/* 0CC4 */ addiu  $a2, $zero, 0xE5
/* 0CC8 */ or     $a3, $zero, $zero
/* 0CCC */ jalr   $t9
/* 0CD0 */ nop
/* 0CD4 */ lw     $gp, 0x20($sp)
/* 0CD8 */ or     $a0, $s0, $zero
/* 0CDC */ or     $a1, $s0, $zero
/* 0CE0 */ lw     $t9, GOT_envLightFxStart($gp)
/* 0CE4 */ addiu  $a2, $zero, 0x275
/* 0CE8 */ or     $a3, $zero, $zero
/* 0CEC */ sw     $zero, 0x10($sp)
/* 0CF0 */ jalr   $t9
/* 0CF4 */ sw     $zero, 0x14($sp)
/* 0CF8 */ lw     $gp, 0x20($sp)
/* 0CFC */ or     $a0, $s0, $zero
/* 0D00 */ or     $a1, $s0, $zero
/* 0D04 */ lw     $t9, GOT_envLightFxStart($gp)
/* 0D08 */ addiu  $a2, $zero, 0x278
/* 0D0C */ or     $a3, $zero, $zero
/* 0D10 */ sw     $zero, 0x10($sp)
/* 0D14 */ jalr   $t9
/* 0D18 */ sw     $zero, 0x14($sp)
/* 0D1C */ lw     $gp, 0x20($sp)
/* 0D20 */ addiu  $a0, $zero, 0x2D
/* 0D24 */ addiu  $a1, $zero, 0x1
/* 0D28 */ lw     $t9, GOT_bitTableSet($gp)
/* 0D2C */ jalr   $t9
/* 0D30 */ nop
/* 0D34 */ lw     $gp, 0x20($sp)
/* 0D38 */ addiu  $a0, $zero, 0x1D7
/* 0D3C */ addiu  $a1, $zero, 0x1
/* 0D40 */ lw     $t9, GOT_bitTableSet($gp)
/* 0D44 */ jalr   $t9
/* 0D48 */ nop
/* 0D4C */ lw     $gp, 0x20($sp)
/* 0D50 */ lw     $t9, GOT_objGetPlayer($gp)
/* 0D54 */ jalr   $t9
/* 0D58 */ nop
/* 0D5C */ lw     $t8, 0x68($v0)
/* 0D60 */ lw     $gp, 0x20($sp)
/* 0D64 */ or     $s0, $v0, $zero
/* 0D68 */ lw     $t9, 0x0($t8)
/* 0D6C */ or     $a0, $v0, $zero
/* 0D70 */ addiu  $a1, $zero, 0x2
/* 0D74 */ lw     $t9, 0xA0($t9)
/* 0D78 */ addiu  $a2, $zero, 0x1
/* 0D7C */ jalr   $t9
/* 0D80 */ nop
/* 0D84 */ lw     $t0, 0x68($s0)
/* 0D88 */ lw     $gp, 0x20($sp)
/* 0D8C */ or     $a0, $s0, $zero
/* 0D90 */ lw     $t1, 0x0($t0)
/* 0D94 */ addiu  $a1, $zero, 0x14
/* 0D98 */ lw     $t9, 0x3C($t1)
/* 0D9C */ jalr   $t9
/* 0DA0 */ nop
/* 0DA4 */ lw     $gp, 0x20($sp)
/* 0DA8 */ lw     $at, GOT_data($gp)
/* 0DAC */ b      .LE20
/* 0DB0 */ sb     $zero, %lo(data_8)($at)
.LDB4:
/* 0DB4 */ beqz   $v1, .LE20
/* 0DB8 */ or     $a0, $s0, $zero
/* 0DBC */ lw     $t9, GOT_envFxActionStart($gp)
/* 0DC0 */ or     $a1, $s0, $zero
/* 0DC4 */ addiu  $a2, $zero, 0xE4
/* 0DC8 */ jalr   $t9
/* 0DCC */ or     $a3, $zero, $zero
/* 0DD0 */ lw     $gp, 0x20($sp)
/* 0DD4 */ or     $a0, $s0, $zero
/* 0DD8 */ or     $a1, $s0, $zero
/* 0DDC */ lw     $t9, GOT_envFxActionStart($gp)
/* 0DE0 */ addiu  $a2, $zero, 0xE5
/* 0DE4 */ or     $a3, $zero, $zero
/* 0DE8 */ jalr   $t9
/* 0DEC */ nop
/* 0DF0 */ lw     $gp, 0x20($sp)
/* 0DF4 */ or     $a0, $s0, $zero
/* 0DF8 */ or     $a1, $s0, $zero
/* 0DFC */ lw     $t9, GOT_envLightFxStart($gp)
/* 0E00 */ addiu  $a2, $zero, 0x275
/* 0E04 */ or     $a3, $zero, $zero
/* 0E08 */ sw     $zero, 0x10($sp)
/* 0E0C */ jalr   $t9
/* 0E10 */ sw     $zero, 0x14($sp)
/* 0E14 */ lw     $gp, 0x20($sp)
/* 0E18 */ lw     $at, GOT_data($gp)
/* 0E1C */ sb     $zero, %lo(data_8)($at)
.LE20:
/* 0E20 */ lw     $ra, 0x24($sp)
/* 0E24 */ lw     $s0, 0x1C($sp)
/* 0E28 */ addiu  $sp, $sp, 0x28
/* 0E2C */ jr     $ra
/* 0E30 */ nop

# act 4: sky and light follow the number of bits set in 0x2AA-0x2AF
glabel WL_LevelControl_controlAct4
/* 0E34 */ lui    $gp, 0x0
/* 0E38 */ ori    $gp, $gp, 0x0
/* 0E3C */ nop
/* 0E40 */ addiu  $sp, $sp, -0x40
/* 0E44 */ sw     $s3, 0x2C($sp)
/* 0E48 */ or     $s3, $a0, $zero
/* 0E4C */ sw     $ra, 0x34($sp)
/* 0E50 */ sw     $gp, 0x30($sp)
/* 0E54 */ sw     $s2, 0x28($sp)
/* 0E58 */ sw     $s1, 0x24($sp)
/* 0E5C */ sw     $s0, 0x20($sp)
/* 0E60 */ lw     $t7, GOT_data($gp)
/* 0E64 */ lw     $t6, 0xB8($s3)
/* 0E68 */ or     $s2, $zero, $zero
/* 0E6C */ lbu    $t7, %lo(data_C)($t7)
/* 0E70 */ sw     $t6, 0x3C($sp)
/* 0E74 */ beql   $t7, $zero, .LF40
/* 0E78 */ or     $s0, $zero, $zero
/* 0E7C */ lw     $t9, GOT_bitTableGet($gp)
/* 0E80 */ addiu  $a0, $zero, 0x317
/* 0E84 */ jalr   $t9
/* 0E88 */ nop
/* 0E8C */ bnez   $v0, .LF3C
/* 0E90 */ lw     $gp, 0x30($sp)
/* 0E94 */ lw     $t9, GOT_bitTableSet($gp)
/* 0E98 */ addiu  $a0, $zero, 0x2D
/* 0E9C */ addiu  $a1, $zero, 0x1
/* 0EA0 */ jalr   $t9
/* 0EA4 */ nop
/* 0EA8 */ lw     $gp, 0x30($sp)
/* 0EAC */ addiu  $a0, $zero, 0x1D7
/* 0EB0 */ addiu  $a1, $zero, 0x1
/* 0EB4 */ lw     $t9, GOT_bitTableSet($gp)
/* 0EB8 */ jalr   $t9
/* 0EBC */ nop
/* 0EC0 */ lw     $gp, 0x30($sp)
/* 0EC4 */ addiu  $a0, $zero, 0x21B
/* 0EC8 */ addiu  $a1, $zero, 0x1
/* 0ECC */ lw     $t9, GOT_bitTableSet($gp)
/* 0ED0 */ jalr   $t9
/* 0ED4 */ nop
/* 0ED8 */ lw     $gp, 0x30($sp)
/* 0EDC */ lw     $t9, GOT_objGetPlayer($gp)
/* 0EE0 */ jalr   $t9
/* 0EE4 */ nop
/* 0EE8 */ lw     $t8, 0x68($v0)
/* 0EEC */ lw     $gp, 0x30($sp)
/* 0EF0 */ or     $s0, $v0, $zero
/* 0EF4 */ lw     $t9, 0x0($t8)
/* 0EF8 */ or     $a0, $v0, $zero
/* 0EFC */ addiu  $a1, $zero, 0x4
/* 0F00 */ lw     $t9, 0xA0($t9)
/* 0F04 */ addiu  $a2, $zero, 0x1
/* 0F08 */ jalr   $t9
/* 0F0C */ nop
/* 0F10 */ lw     $t0, 0x68($s0)
/* 0F14 */ lw     $gp, 0x30($sp)
/* 0F18 */ or     $a0, $s0, $zero
/* 0F1C */ lw     $t1, 0x0($t0)
/* 0F20 */ addiu  $a1, $zero, 0x14
/* 0F24 */ lw     $t9, 0x3C($t1)
/* 0F28 */ jalr   $t9
/* 0F2C */ nop
/* 0F30 */ lw     $gp, 0x30($sp)
/* 0F34 */ lw     $at, GOT_data($gp)
/* 0F38 */ sb     $zero, %lo(data_C)($at)
.LF3C:
/* 0F3C */ or     $s0, $zero, $zero
.LF40:
/* 0F40 */ or     $s1, $zero, $zero
.LF44:
/* 0F44 */ lw     $t9, GOT_bitTableGet($gp)
/* 0F48 */ addiu  $a0, $s1, 0x2AA
/* 0F4C */ jalr   $t9
/* 0F50 */ nop
/* 0F54 */ addiu  $s0, $s0, 0x1
/* 0F58 */ andi   $s1, $s0, 0xFF
/* 0F5C */ addu   $s2, $s2, $v0
/* 0F60 */ slti   $at, $s1, 0x6
/* 0F64 */ sll    $t2, $s2, 16
/* 0F68 */ or     $s0, $s1, $zero
/* 0F6C */ sra    $s2, $t2, 16
/* 0F70 */ bnez   $at, .LF44
/* 0F74 */ lw     $gp, 0x30($sp)
/* 0F78 */ lw     $t9, GOT_bitTableGet($gp)
/* 0F7C */ addiu  $a0, $zero, 0x2C4
/* 0F80 */ jalr   $t9
/* 0F84 */ nop
/* 0F88 */ sll    $s0, $v0, 16
/* 0F8C */ sll    $v1, $v0, 16
/* 0F90 */ sra    $t5, $s0, 16
/* 0F94 */ sra    $t6, $v1, 16
/* 0F98 */ or     $s0, $t5, $zero
/* 0F9C */ lw     $gp, 0x30($sp)
/* 0FA0 */ beqz   $t6, .L102C
/* 0FA4 */ or     $v1, $t6, $zero
/* 0FA8 */ lw     $t7, 0x3C($sp)
/* 0FAC */ or     $a0, $s3, $zero
/* 0FB0 */ or     $a1, $s3, $zero
/* 0FB4 */ lh     $t8, 0x0($t7)
/* 0FB8 */ beq    $s2, $t8, .L102C
/* 0FBC */ nop
/* 0FC0 */ sh     $s2, 0x0($t7)
/* 0FC4 */ lh     $a2, 0x0($t7)
/* 0FC8 */ lw     $t9, GOT_envFxActionStart($gp)
/* 0FCC */ or     $a3, $zero, $zero
/* 0FD0 */ addiu  $a2, $a2, 0xF4
/* 0FD4 */ andi   $t0, $a2, 0xFFFF
/* 0FD8 */ jalr   $t9
/* 0FDC */ or     $a2, $t0, $zero
/* 0FE0 */ lw     $t1, 0x3C($sp)
/* 0FE4 */ lw     $gp, 0x30($sp)
/* 0FE8 */ or     $a0, $s3, $zero
/* 0FEC */ lh     $a2, 0x0($t1)
/* 0FF0 */ sw     $zero, 0x14($sp)
/* 0FF4 */ sw     $zero, 0x10($sp)
/* 0FF8 */ or     $a1, $s3, $zero
/* 0FFC */ bgez   $a2, .L100C
/* 1000 */ sra    $t9, $a2, 1
/* 1004 */ addiu  $at, $a2, 0x1
/* 1008 */ sra    $t9, $at, 1
.L100C:
/* 100C */ addiu  $a2, $t9, 0x13C
/* 1010 */ lw     $t9, GOT_envLightFxStart($gp)
/* 1014 */ andi   $t2, $a2, 0xFFFF
/* 1018 */ or     $a2, $t2, $zero
/* 101C */ jalr   $t9
/* 1020 */ or     $a3, $zero, $zero
/* 1024 */ b      .L10F4
/* 1028 */ lw     $gp, 0x30($sp)
.L102C:
/* 102C */ lw     $t3, GOT_data($gp)
/* 1030 */ lw     $t3, %lo(data_10)($t3)
/* 1034 */ beq    $v1, $t3, .L10F4
/* 1038 */ nop
/* 103C */ beqz   $v1, .L10B8
/* 1040 */ or     $a0, $s3, $zero
/* 1044 */ lw     $t4, 0x3C($sp)
/* 1048 */ lw     $t9, GOT_envFxActionStart($gp)
/* 104C */ or     $a0, $s3, $zero
/* 1050 */ lh     $a2, 0x0($t4)
/* 1054 */ or     $a1, $s3, $zero
/* 1058 */ or     $a3, $zero, $zero
/* 105C */ addiu  $a2, $a2, 0xF4
/* 1060 */ andi   $t5, $a2, 0xFFFF
/* 1064 */ jalr   $t9
/* 1068 */ or     $a2, $t5, $zero
/* 106C */ lw     $t6, 0x3C($sp)
/* 1070 */ lw     $gp, 0x30($sp)
/* 1074 */ or     $a0, $s3, $zero
/* 1078 */ lh     $a2, 0x0($t6)
/* 107C */ lw     $t9, GOT_envLightFxStart($gp)
/* 1080 */ sw     $zero, 0x14($sp)
/* 1084 */ sw     $zero, 0x10($sp)
/* 1088 */ or     $a1, $s3, $zero
/* 108C */ bgez   $a2, .L109C
/* 1090 */ sra    $t8, $a2, 1
/* 1094 */ addiu  $at, $a2, 0x1
/* 1098 */ sra    $t8, $at, 1
.L109C:
/* 109C */ addiu  $a2, $t8, 0x13C
/* 10A0 */ andi   $t7, $a2, 0xFFFF
/* 10A4 */ or     $a2, $t7, $zero
/* 10A8 */ jalr   $t9
/* 10AC */ or     $a3, $zero, $zero
/* 10B0 */ b      .L10F4
/* 10B4 */ lw     $gp, 0x30($sp)
.L10B8:
/* 10B8 */ lw     $t9, GOT_envFxActionStart($gp)
/* 10BC */ or     $a1, $s3, $zero
/* 10C0 */ addiu  $a2, $zero, 0xFB
/* 10C4 */ jalr   $t9
/* 10C8 */ or     $a3, $zero, $zero
/* 10CC */ lw     $gp, 0x30($sp)
/* 10D0 */ or     $a0, $s3, $zero
/* 10D4 */ or     $a1, $s3, $zero
/* 10D8 */ lw     $t9, GOT_envLightFxStart($gp)
/* 10DC */ addiu  $a2, $zero, 0x144
/* 10E0 */ or     $a3, $zero, $zero
/* 10E4 */ sw     $zero, 0x10($sp)
/* 10E8 */ jalr   $t9
/* 10EC */ sw     $zero, 0x14($sp)
/* 10F0 */ lw     $gp, 0x30($sp)
.L10F4:
/* 10F4 */ lw     $at, GOT_data($gp)
/* 10F8 */ lw     $s1, 0x24($sp)
/* 10FC */ lw     $s2, 0x28($sp)
/* 1100 */ sw     $s0, %lo(data_10)($at)
/* 1104 */ lw     $ra, 0x34($sp)
/* 1108 */ lw     $s0, 0x20($sp)
/* 110C */ lw     $s3, 0x2C($sp)
/* 1110 */ jr     $ra
/* 1114 */ addiu  $sp, $sp, 0x40

# act 5: deletes objects on bits, sends the player to warp 0x39 on bit 0x2EE
glabel WL_LevelControl_controlAct5
/* 1118 */ lui    $gp, 0x0
/* 111C */ ori    $gp, $gp, 0x0
/* 1120 */ nop
/* 1124 */ addiu  $sp, $sp, -0x48
/* 1128 */ sw     $ra, 0x1C($sp)
/* 112C */ sw     $gp, 0x18($sp)
/* 1130 */ sw     $a0, 0x48($sp)
/* 1134 */ lw     $at, GOT_ro($gp)
/* 1138 */ lw     $t9, GOT_objGetPlayer($gp)
/* 113C */ sw     $zero, 0x34($sp)
/* 1140 */ lwc1   $f4, %lo(ro_40)($at)
/* 1144 */ jalr   $t9
/* 1148 */ swc1   $f4, 0x40($sp)
/* 114C */ lw     $gp, 0x18($sp)
/* 1150 */ lw     $t6, 0x48($sp)
/* 1154 */ sw     $v0, 0x28($sp)
/* 1158 */ lw     $t8, GOT_data($gp)
/* 115C */ lw     $t7, 0xB8($t6)
/* 1160 */ lbu    $t8, %lo(data_14)($t8)
/* 1164 */ sw     $t7, 0x44($sp)
/* 1168 */ beqz   $t8, .L1234
/* 116C */ nop
/* 1170 */ lw     $t9, GOT_bitTableGet($gp)
/* 1174 */ addiu  $a0, $zero, 0x318
/* 1178 */ jalr   $t9
/* 117C */ nop
/* 1180 */ bnez   $v0, .L1234
/* 1184 */ lw     $gp, 0x18($sp)
/* 1188 */ lw     $t9, GOT_bitTableSet($gp)
/* 118C */ addiu  $a0, $zero, 0x2D
/* 1190 */ addiu  $a1, $zero, 0x1
/* 1194 */ jalr   $t9
/* 1198 */ nop
/* 119C */ lw     $gp, 0x18($sp)
/* 11A0 */ addiu  $a0, $zero, 0x1D7
/* 11A4 */ addiu  $a1, $zero, 0x1
/* 11A8 */ lw     $t9, GOT_bitTableSet($gp)
/* 11AC */ jalr   $t9
/* 11B0 */ nop
/* 11B4 */ lw     $gp, 0x18($sp)
/* 11B8 */ addiu  $a0, $zero, 0x40
/* 11BC */ addiu  $a1, $zero, 0x1
/* 11C0 */ lw     $t9, GOT_bitTableSet($gp)
/* 11C4 */ jalr   $t9
/* 11C8 */ nop
/* 11CC */ lw     $a0, 0x28($sp)
/* 11D0 */ lw     $gp, 0x18($sp)
/* 11D4 */ addiu  $a1, $zero, 0x8
/* 11D8 */ lw     $t9, 0x68($a0)
/* 11DC */ addiu  $a2, $zero, 0x1
/* 11E0 */ lw     $t0, 0x0($t9)
/* 11E4 */ lw     $t9, 0xA0($t0)
/* 11E8 */ jalr   $t9
/* 11EC */ nop
/* 11F0 */ lw     $a0, 0x28($sp)
/* 11F4 */ lw     $gp, 0x18($sp)
/* 11F8 */ addiu  $a1, $zero, 0x14
/* 11FC */ lw     $t1, 0x68($a0)
/* 1200 */ lw     $t2, 0x0($t1)
/* 1204 */ lw     $t9, 0x3C($t2)
/* 1208 */ jalr   $t9
/* 120C */ nop
/* 1210 */ lw     $gp, 0x18($sp)
/* 1214 */ addiu  $a0, $zero, 0x2DD
/* 1218 */ or     $a1, $zero, $zero
/* 121C */ lw     $t9, GOT_bitTableSet($gp)
/* 1220 */ jalr   $t9
/* 1224 */ nop
/* 1228 */ lw     $gp, 0x18($sp)
/* 122C */ lw     $at, GOT_data($gp)
/* 1230 */ sb     $zero, %lo(data_14)($at)
.L1234:
/* 1234 */ lw     $t9, GOT_bitTableGet($gp)
/* 1238 */ addiu  $a0, $zero, 0x2DB
/* 123C */ jalr   $t9
/* 1240 */ nop
/* 1244 */ beqz   $v0, .L1264
/* 1248 */ lw     $gp, 0x18($sp)
/* 124C */ lw     $t9, GOT_hitLinesEnable($gp)
/* 1250 */ addiu  $a0, $zero, 0x18
/* 1254 */ or     $a1, $zero, $zero
/* 1258 */ jalr   $t9
/* 125C */ or     $a2, $zero, $zero
/* 1260 */ lw     $gp, 0x18($sp)
.L1264:
/* 1264 */ lw     $t9, GOT_bitTableGet($gp)
/* 1268 */ addiu  $a0, $zero, 0x2DD
/* 126C */ jalr   $t9
/* 1270 */ nop
/* 1274 */ beqz   $v0, .L12EC
/* 1278 */ lw     $gp, 0x18($sp)
/* 127C */ lw     $t9, GOT_bitTableSet($gp)
/* 1280 */ addiu  $a0, $zero, 0x32E
/* 1284 */ addiu  $a1, $zero, 0x1
/* 1288 */ jalr   $t9
/* 128C */ nop
/* 1290 */ lw     $gp, 0x18($sp)
/* 1294 */ addiu  $a0, $zero, 0x2DD
/* 1298 */ or     $a1, $zero, $zero
/* 129C */ lw     $t9, GOT_bitTableSet($gp)
/* 12A0 */ jalr   $t9
/* 12A4 */ nop
/* 12A8 */ lw     $gp, 0x18($sp)
/* 12AC */ addiu  $a0, $zero, 0x4
/* 12B0 */ lw     $a1, 0x48($sp)
/* 12B4 */ lw     $t9, GOT_objGetNearestType($gp)
/* 12B8 */ addiu  $a2, $sp, 0x40
/* 12BC */ jalr   $t9
/* 12C0 */ nop
/* 12C4 */ lw     $gp, 0x18($sp)
/* 12C8 */ beqz   $v0, .L12E0
/* 12CC */ or     $a0, $v0, $zero
/* 12D0 */ lw     $t9, GOT_objFreeObject($gp)
/* 12D4 */ jalr   $t9
/* 12D8 */ nop
/* 12DC */ lw     $gp, 0x18($sp)
.L12E0:
/* 12E0 */ lw     $t4, 0x44($sp)
/* 12E4 */ addiu  $t3, $zero, 0x1E
/* 12E8 */ sh     $t3, 0x2($t4)
.L12EC:
/* 12EC */ lw     $t9, GOT_bitTableGet($gp)
/* 12F0 */ addiu  $a0, $zero, 0x2F7
/* 12F4 */ jalr   $t9
/* 12F8 */ nop
/* 12FC */ beqz   $v0, .L13A8
/* 1300 */ lw     $gp, 0x18($sp)
/* 1304 */ lw     $t9, GOT_objGetGroup($gp)
/* 1308 */ addiu  $a0, $zero, 0x4
/* 130C */ addiu  $a1, $sp, 0x34
/* 1310 */ jalr   $t9
/* 1314 */ nop
/* 1318 */ lw     $t5, 0x34($sp)
/* 131C */ lw     $gp, 0x18($sp)
/* 1320 */ or     $a2, $v0, $zero
/* 1324 */ blez   $t5, .L1390
/* 1328 */ or     $a1, $zero, $zero
/* 132C */ sll    $t6, $a1, 2
.L1330:
/* 1330 */ addu   $t7, $a2, $t6
/* 1334 */ lw     $a0, 0x0($t7)
/* 1338 */ addiu  $at, $zero, 0x296E
/* 133C */ lw     $v0, 0x4C($a0)
/* 1340 */ lw     $v1, 0x14($v0)
/* 1344 */ beq    $v1, $at, .L1354
/* 1348 */ addiu  $at, $zero, 0x296F
/* 134C */ bnel   $v1, $at, .L1378
/* 1350 */ lw     $t1, 0x34($sp)
.L1354:
/* 1354 */ lw     $t9, GOT_objFreeObject($gp)
/* 1358 */ sh     $a1, 0x32($sp)
/* 135C */ sw     $a2, 0x38($sp)
/* 1360 */ jalr   $t9
/* 1364 */ nop
/* 1368 */ lw     $gp, 0x18($sp)
/* 136C */ lh     $a1, 0x32($sp)
/* 1370 */ lw     $a2, 0x38($sp)
/* 1374 */ lw     $t1, 0x34($sp)
.L1378:
/* 1378 */ addiu  $a1, $a1, 0x1
/* 137C */ sll    $t8, $a1, 16
/* 1380 */ sra    $a1, $t8, 16
/* 1384 */ slt    $at, $a1, $t1
/* 1388 */ bnel   $at, $zero, .L1330
/* 138C */ sll    $t6, $a1, 2
.L1390:
/* 1390 */ lw     $t9, GOT_bitTableSet($gp)
/* 1394 */ addiu  $a0, $zero, 0x2F7
/* 1398 */ or     $a1, $zero, $zero
/* 139C */ jalr   $t9
/* 13A0 */ nop
/* 13A4 */ lw     $gp, 0x18($sp)
.L13A8:
/* 13A8 */ lw     $t9, GOT_bitTableGet($gp)
/* 13AC */ addiu  $a0, $zero, 0x2EE
/* 13B0 */ jalr   $t9
/* 13B4 */ nop
/* 13B8 */ beqz   $v0, .L1440
/* 13BC */ lw     $gp, 0x18($sp)
/* 13C0 */ lw     $a0, 0x28($sp)
/* 13C4 */ lw     $t9, 0x68($a0)
/* 13C8 */ lw     $t3, 0x0($t9)
/* 13CC */ lw     $t9, 0xCC($t3)
/* 13D0 */ jalr   $t9
/* 13D4 */ nop
/* 13D8 */ sll    $v1, $v0, 16
/* 13DC */ sra    $t4, $v1, 16
/* 13E0 */ addiu  $at, $zero, 0x40
/* 13E4 */ beq    $t4, $at, .L1428
/* 13E8 */ lw     $gp, 0x18($sp)
/* 13EC */ addiu  $at, $zero, 0x1D7
/* 13F0 */ beq    $t4, $at, .L1428
/* 13F4 */ nop
/* 13F8 */ lw     $t9, GOT_bitTableGet($gp)
/* 13FC */ addiu  $a0, $zero, 0x2F3
/* 1400 */ jalr   $t9
/* 1404 */ nop
/* 1408 */ bnez   $v0, .L1428
/* 140C */ lw     $gp, 0x18($sp)
/* 1410 */ lw     $t9, GOT_mapWarp($gp)
/* 1414 */ addiu  $a0, $zero, 0x39
/* 1418 */ or     $a1, $zero, $zero
/* 141C */ jalr   $t9
/* 1420 */ nop
/* 1424 */ lw     $gp, 0x18($sp)
.L1428:
/* 1428 */ lw     $t9, GOT_bitTableSet($gp)
/* 142C */ addiu  $a0, $zero, 0x2EE
/* 1430 */ or     $a1, $zero, $zero
/* 1434 */ jalr   $t9
/* 1438 */ nop
/* 143C */ lw     $gp, 0x18($sp)
.L1440:
/* 1440 */ lw     $t9, GOT_bitTableGet($gp)
/* 1444 */ addiu  $a0, $zero, 0x2FA
/* 1448 */ jalr   $t9
/* 144C */ nop
/* 1450 */ beqz   $v0, .L14EC
/* 1454 */ lw     $gp, 0x18($sp)
/* 1458 */ lw     $t9, GOT_bitTableGet($gp)
/* 145C */ addiu  $a0, $zero, 0x2F7
/* 1460 */ jalr   $t9
/* 1464 */ nop
/* 1468 */ bnez   $v0, .L1488
/* 146C */ lw     $gp, 0x18($sp)
/* 1470 */ lw     $t9, GOT_bitTableSet($gp)
/* 1474 */ addiu  $a0, $zero, 0x2F7
/* 1478 */ addiu  $a1, $zero, 0x1
/* 147C */ jalr   $t9
/* 1480 */ nop
/* 1484 */ lw     $gp, 0x18($sp)
.L1488:
/* 1488 */ lw     $v0, 0x44($sp)
/* 148C */ lw     $t6, GOT_D_8008C950($gp)
/* 1490 */ lh     $t5, 0x2($v0)
/* 1494 */ lbu    $t6, 0x0($t6)
/* 1498 */ subu   $t7, $t5, $t6
/* 149C */ sh     $t7, 0x2($v0)
/* 14A0 */ lh     $t8, 0x2($v0)
/* 14A4 */ bgtzl  $t8, .L14F0
/* 14A8 */ lw     $ra, 0x1C($sp)
/* 14AC */ sh     $zero, 0x2($v0)
/* 14B0 */ lw     $t9, GOT_bitTableSet($gp)
/* 14B4 */ addiu  $a0, $zero, 0x2FA
/* 14B8 */ or     $a1, $zero, $zero
/* 14BC */ jalr   $t9
/* 14C0 */ nop
/* 14C4 */ lw     $gp, 0x18($sp)
/* 14C8 */ addiu  $a0, $zero, 0x2F3
/* 14CC */ addiu  $a1, $zero, 0x1
/* 14D0 */ lw     $t9, GOT_bitTableSet($gp)
/* 14D4 */ jalr   $t9
/* 14D8 */ nop
/* 14DC */ lw     $t1, 0x44($sp)
/* 14E0 */ lw     $gp, 0x18($sp)
/* 14E4 */ addiu  $t0, $zero, 0x1E
/* 14E8 */ sh     $t0, 0x2($t1)
.L14EC:
/* 14EC */ lw     $ra, 0x1C($sp)
.L14F0:
/* 14F0 */ addiu  $sp, $sp, 0x48
/* 14F4 */ jr     $ra
/* 14F8 */ nop

# act 6: fills the player's object 0xF once, start bits
glabel WL_LevelControl_controlAct6
/* 14FC */ lui    $gp, 0x0
/* 1500 */ ori    $gp, $gp, 0x0
/* 1504 */ nop
/* 1508 */ addiu  $sp, $sp, -0x28
/* 150C */ sw     $ra, 0x1C($sp)
/* 1510 */ sw     $gp, 0x18($sp)
/* 1514 */ sw     $s0, 0x14($sp)
/* 1518 */ sw     $a0, 0x28($sp)
/* 151C */ lw     $t9, GOT_objGetPlayer($gp)
/* 1520 */ jalr   $t9
/* 1524 */ nop
/* 1528 */ lw     $gp, 0x18($sp)
/* 152C */ sw     $v0, 0x24($sp)
/* 1530 */ lw     $t6, GOT_data($gp)
/* 1534 */ lbu    $t6, %lo(data_18)($t6)
/* 1538 */ beql   $t6, $zero, .L1778
/* 153C */ lw     $ra, 0x1C($sp)
/* 1540 */ lw     $t9, GOT_bitTableGet($gp)
/* 1544 */ addiu  $a0, $zero, 0x366
/* 1548 */ jalr   $t9
/* 154C */ nop
/* 1550 */ bnez   $v0, .L1774
/* 1554 */ lw     $gp, 0x18($sp)
/* 1558 */ lw     $a0, 0x24($sp)
/* 155C */ addiu  $a1, $zero, 0xF
/* 1560 */ lw     $t7, 0x68($a0)
/* 1564 */ lw     $t8, 0x0($t7)
/* 1568 */ lw     $t9, 0x10C($t8)
/* 156C */ jalr   $t9
/* 1570 */ nop
/* 1574 */ lw     $t0, 0x68($v0)
/* 1578 */ lw     $gp, 0x18($sp)
/* 157C */ or     $s0, $v0, $zero
/* 1580 */ lw     $t1, 0x0($t0)
/* 1584 */ or     $a0, $v0, $zero
/* 1588 */ lw     $t9, 0x2C($t1)
/* 158C */ jalr   $t9
/* 1590 */ nop
/* 1594 */ lw     $t2, 0x68($s0)
/* 1598 */ lw     $gp, 0x18($sp)
/* 159C */ or     $a0, $s0, $zero
/* 15A0 */ lw     $t3, 0x0($t2)
/* 15A4 */ addiu  $a1, $zero, 0x1
/* 15A8 */ lw     $t9, 0x30($t3)
/* 15AC */ jalr   $t9
/* 15B0 */ nop
/* 15B4 */ lw     $t4, 0x68($s0)
/* 15B8 */ lw     $gp, 0x18($sp)
/* 15BC */ or     $a0, $s0, $zero
/* 15C0 */ lw     $t5, 0x0($t4)
/* 15C4 */ addiu  $a1, $zero, 0x1
/* 15C8 */ lw     $t9, 0x30($t5)
/* 15CC */ jalr   $t9
/* 15D0 */ nop
/* 15D4 */ lw     $t6, 0x68($s0)
/* 15D8 */ lw     $gp, 0x18($sp)
/* 15DC */ or     $a0, $s0, $zero
/* 15E0 */ lw     $t7, 0x0($t6)
/* 15E4 */ addiu  $a1, $zero, 0x1
/* 15E8 */ lw     $t9, 0x30($t7)
/* 15EC */ jalr   $t9
/* 15F0 */ nop
/* 15F4 */ lw     $t8, 0x68($s0)
/* 15F8 */ lw     $gp, 0x18($sp)
/* 15FC */ or     $a0, $s0, $zero
/* 1600 */ lw     $t0, 0x0($t8)
/* 1604 */ addiu  $a1, $zero, 0x1
/* 1608 */ lw     $t9, 0x30($t0)
/* 160C */ jalr   $t9
/* 1610 */ nop
/* 1614 */ lw     $t1, 0x68($s0)
/* 1618 */ lw     $gp, 0x18($sp)
/* 161C */ or     $a0, $s0, $zero
/* 1620 */ lw     $t2, 0x0($t1)
/* 1624 */ addiu  $a1, $zero, 0x1
/* 1628 */ lw     $t9, 0x30($t2)
/* 162C */ jalr   $t9
/* 1630 */ nop
/* 1634 */ lw     $t3, 0x68($s0)
/* 1638 */ lw     $gp, 0x18($sp)
/* 163C */ or     $a0, $s0, $zero
/* 1640 */ lw     $t4, 0x0($t3)
/* 1644 */ addiu  $a1, $zero, 0x1
/* 1648 */ lw     $t9, 0x30($t4)
/* 164C */ jalr   $t9
/* 1650 */ nop
/* 1654 */ lw     $t5, 0x68($s0)
/* 1658 */ lw     $gp, 0x18($sp)
/* 165C */ or     $a0, $s0, $zero
/* 1660 */ lw     $t6, 0x0($t5)
/* 1664 */ addiu  $a1, $zero, 0x1
/* 1668 */ lw     $t9, 0x30($t6)
/* 166C */ jalr   $t9
/* 1670 */ nop
/* 1674 */ lw     $t7, 0x68($s0)
/* 1678 */ lw     $gp, 0x18($sp)
/* 167C */ or     $a0, $s0, $zero
/* 1680 */ lw     $t8, 0x0($t7)
/* 1684 */ addiu  $a1, $zero, 0x1
/* 1688 */ lw     $t9, 0x30($t8)
/* 168C */ jalr   $t9
/* 1690 */ nop
/* 1694 */ lw     $t0, 0x68($s0)
/* 1698 */ lw     $gp, 0x18($sp)
/* 169C */ or     $a0, $s0, $zero
/* 16A0 */ lw     $t1, 0x0($t0)
/* 16A4 */ addiu  $a1, $zero, 0x1
/* 16A8 */ lw     $t9, 0x30($t1)
/* 16AC */ jalr   $t9
/* 16B0 */ nop
/* 16B4 */ lw     $t2, 0x68($s0)
/* 16B8 */ lw     $gp, 0x18($sp)
/* 16BC */ or     $a0, $s0, $zero
/* 16C0 */ lw     $t3, 0x0($t2)
/* 16C4 */ addiu  $a1, $zero, 0x1
/* 16C8 */ lw     $t9, 0x30($t3)
/* 16CC */ jalr   $t9
/* 16D0 */ nop
/* 16D4 */ lw     $t4, 0x68($s0)
/* 16D8 */ lw     $gp, 0x18($sp)
/* 16DC */ or     $a0, $s0, $zero
/* 16E0 */ lw     $t5, 0x0($t4)
/* 16E4 */ addiu  $a1, $zero, 0x2
/* 16E8 */ lw     $t9, 0x30($t5)
/* 16EC */ jalr   $t9
/* 16F0 */ nop
/* 16F4 */ lw     $t6, 0x68($s0)
/* 16F8 */ lw     $gp, 0x18($sp)
/* 16FC */ or     $a0, $s0, $zero
/* 1700 */ lw     $t7, 0x0($t6)
/* 1704 */ addiu  $a1, $zero, 0x4
/* 1708 */ lw     $t9, 0x30($t7)
/* 170C */ jalr   $t9
/* 1710 */ nop
/* 1714 */ lw     $gp, 0x18($sp)
/* 1718 */ addiu  $a0, $zero, 0x2D
/* 171C */ addiu  $a1, $zero, 0x1
/* 1720 */ lw     $t9, GOT_bitTableSet($gp)
/* 1724 */ jalr   $t9
/* 1728 */ nop
/* 172C */ lw     $gp, 0x18($sp)
/* 1730 */ addiu  $a0, $zero, 0x1D7
/* 1734 */ addiu  $a1, $zero, 0x1
/* 1738 */ lw     $t9, GOT_bitTableSet($gp)
/* 173C */ jalr   $t9
/* 1740 */ nop
/* 1744 */ lw     $a0, 0x24($sp)
/* 1748 */ lw     $gp, 0x18($sp)
/* 174C */ addiu  $a1, $zero, 0x20
/* 1750 */ lw     $t0, 0x68($a0)
/* 1754 */ addiu  $a2, $zero, 0x1
/* 1758 */ lw     $t1, 0x0($t0)
/* 175C */ lw     $t9, 0xA0($t1)
/* 1760 */ jalr   $t9
/* 1764 */ nop
/* 1768 */ lw     $gp, 0x18($sp)
/* 176C */ lw     $at, GOT_data($gp)
/* 1770 */ sb     $zero, %lo(data_18)($at)
.L1774:
/* 1774 */ lw     $ra, 0x1C($sp)
.L1778:
/* 1778 */ lw     $s0, 0x14($sp)
/* 177C */ addiu  $sp, $sp, 0x28
/* 1780 */ jr     $ra
/* 1784 */ nop

# act 7: start bits, countdown with bit 0x36D that beats faster, bit 0xA7 flickers
glabel WL_LevelControl_controlAct7
/* 1788 */ lui    $gp, 0x0
/* 178C */ ori    $gp, $gp, 0x0
/* 1790 */ nop
/* 1794 */ addiu  $sp, $sp, -0x28
/* 1798 */ sw     $ra, 0x1C($sp)
/* 179C */ sw     $gp, 0x18($sp)
/* 17A0 */ sw     $s0, 0x14($sp)
/* 17A4 */ sw     $a0, 0x28($sp)
/* 17A8 */ lw     $t9, GOT_objGetPlayer($gp)
/* 17AC */ jalr   $t9
/* 17B0 */ nop
/* 17B4 */ lw     $gp, 0x18($sp)
/* 17B8 */ lw     $t6, 0x28($sp)
/* 17BC */ lw     $t7, GOT_data($gp)
/* 17C0 */ lw     $s0, 0xB8($t6)
/* 17C4 */ lbu    $t7, %lo(data_1C)($t7)
/* 17C8 */ beqz   $t7, .L18D8
/* 17CC */ nop
/* 17D0 */ lw     $t9, GOT_bitTableGet($gp)
/* 17D4 */ addiu  $a0, $zero, 0x366
/* 17D8 */ jalr   $t9
/* 17DC */ nop
/* 17E0 */ bnez   $v0, .L18D8
/* 17E4 */ lw     $gp, 0x18($sp)
/* 17E8 */ lw     $t9, GOT_bitTableSet($gp)
/* 17EC */ addiu  $a0, $zero, 0x2D
/* 17F0 */ addiu  $a1, $zero, 0x1
/* 17F4 */ jalr   $t9
/* 17F8 */ nop
/* 17FC */ lw     $gp, 0x18($sp)
/* 1800 */ addiu  $a0, $zero, 0x1D7
/* 1804 */ addiu  $a1, $zero, 0x1
/* 1808 */ lw     $t9, GOT_bitTableSet($gp)
/* 180C */ jalr   $t9
/* 1810 */ nop
/* 1814 */ lw     $gp, 0x18($sp)
/* 1818 */ lw     $t9, GOT_objGetPlayer($gp)
/* 181C */ jalr   $t9
/* 1820 */ nop
/* 1824 */ sw     $v0, 0x20($sp)
/* 1828 */ lw     $t8, 0x68($v0)
/* 182C */ lw     $gp, 0x18($sp)
/* 1830 */ or     $a0, $v0, $zero
/* 1834 */ lw     $t9, 0x0($t8)
/* 1838 */ addiu  $a1, $zero, 0x40
/* 183C */ addiu  $a2, $zero, 0x1
/* 1840 */ lw     $t9, 0xA0($t9)
/* 1844 */ jalr   $t9
/* 1848 */ nop
/* 184C */ lw     $a0, 0x20($sp)
/* 1850 */ lw     $gp, 0x18($sp)
/* 1854 */ addiu  $a1, $zero, 0x14
/* 1858 */ lw     $t0, 0x68($a0)
/* 185C */ lw     $t1, 0x0($t0)
/* 1860 */ lw     $t9, 0x3C($t1)
/* 1864 */ jalr   $t9
/* 1868 */ nop
/* 186C */ lw     $gp, 0x18($sp)
/* 1870 */ lw     $a0, 0x28($sp)
/* 1874 */ addiu  $t2, $zero, 0x1
/* 1878 */ lw     $at, GOT_data($gp)
/* 187C */ addiu  $a2, $zero, 0x32
/* 1880 */ or     $a3, $zero, $zero
/* 1884 */ sb     $zero, %lo(data_1C)($at)
/* 1888 */ sh     $t2, 0x2($s0)
/* 188C */ lw     $t9, GOT_envFxActionStart($gp)
/* 1890 */ or     $a1, $a0, $zero
/* 1894 */ jalr   $t9
/* 1898 */ nop
/* 189C */ lw     $gp, 0x18($sp)
/* 18A0 */ lw     $a1, 0x28($sp)
/* 18A4 */ addiu  $a2, $zero, 0x33
/* 18A8 */ lw     $t9, GOT_envFxActionStart($gp)
/* 18AC */ or     $a3, $zero, $zero
/* 18B0 */ or     $a0, $a1, $zero
/* 18B4 */ jalr   $t9
/* 18B8 */ nop
/* 18BC */ lw     $gp, 0x18($sp)
/* 18C0 */ addiu  $a0, $zero, 0x221
/* 18C4 */ addiu  $a1, $zero, 0x1
/* 18C8 */ lw     $t9, GOT_bitTableSet($gp)
/* 18CC */ jalr   $t9
/* 18D0 */ nop
/* 18D4 */ lw     $gp, 0x18($sp)
.L18D8:
/* 18D8 */ lw     $t9, GOT_bitTableGet($gp)
/* 18DC */ addiu  $a0, $zero, 0x36C
/* 18E0 */ jalr   $t9
/* 18E4 */ nop
/* 18E8 */ beqz   $v0, .L1960
/* 18EC */ lw     $gp, 0x18($sp)
/* 18F0 */ lh     $v0, 0x4($s0)
/* 18F4 */ blez   $v0, .L1960
/* 18F8 */ nop
/* 18FC */ lw     $a0, GOT_D_8008C950($gp)
/* 1900 */ lh     $v1, 0x2($s0)
/* 1904 */ lbu    $t4, 0x0($a0)
/* 1908 */ subu   $t5, $v0, $t4
/* 190C */ beqz   $v1, .L1960
/* 1910 */ sh     $t5, 0x4($s0)
/* 1914 */ lbu    $t6, 0x0($a0)
/* 1918 */ subu   $t7, $v1, $t6
/* 191C */ sh     $t7, 0x2($s0)
/* 1920 */ lh     $t8, 0x2($s0)
/* 1924 */ bgtz   $t8, .L1960
/* 1928 */ nop
/* 192C */ lw     $t9, GOT_bitTableSet($gp)
/* 1930 */ addiu  $a0, $zero, 0x36D
/* 1934 */ addiu  $a1, $zero, 0x1
/* 1938 */ jalr   $t9
/* 193C */ nop
/* 1940 */ lbu    $v0, 0x6($s0)
/* 1944 */ lw     $gp, 0x18($sp)
/* 1948 */ slti   $at, $v0, 0xB
/* 194C */ bnez   $at, .L195C
/* 1950 */ addiu  $t0, $v0, -0x1
/* 1954 */ sb     $t0, 0x6($s0)
/* 1958 */ andi   $v0, $t0, 0xFF
.L195C:
/* 195C */ sh     $v0, 0x2($s0)
.L1960:
/* 1960 */ lw     $t9, GOT_mathRnd($gp)
/* 1964 */ or     $a0, $zero, $zero
/* 1968 */ addiu  $a1, $zero, 0x1E
/* 196C */ jalr   $t9
/* 1970 */ nop
/* 1974 */ bnez   $v0, .L1994
/* 1978 */ lw     $gp, 0x18($sp)
/* 197C */ lw     $t9, GOT_bitTableSet($gp)
/* 1980 */ addiu  $a0, $zero, 0xA7
/* 1984 */ addiu  $a1, $zero, 0x1
/* 1988 */ jalr   $t9
/* 198C */ nop
/* 1990 */ lw     $gp, 0x18($sp)
.L1994:
/* 1994 */ lw     $t9, GOT_mathRnd($gp)
/* 1998 */ or     $a0, $zero, $zero
/* 199C */ addiu  $a1, $zero, 0xA
/* 19A0 */ jalr   $t9
/* 19A4 */ nop
/* 19A8 */ bnez   $v0, .L19C8
/* 19AC */ lw     $gp, 0x18($sp)
/* 19B0 */ lw     $t9, GOT_bitTableSet($gp)
/* 19B4 */ addiu  $a0, $zero, 0xA7
/* 19B8 */ or     $a1, $zero, $zero
/* 19BC */ jalr   $t9
/* 19C0 */ nop
/* 19C4 */ lw     $gp, 0x18($sp)
.L19C8:
/* 19C8 */ lw     $ra, 0x1C($sp)
/* 19CC */ lw     $s0, 0x14($sp)
/* 19D0 */ addiu  $sp, $sp, 0x28
/* 19D4 */ jr     $ra
/* 19D8 */ nop
/* 19DC */ nop

dll_rodata
jtbl_0:
    .gpword .L248
    .gpword .LB4
    .gpword .L248
    .gpword .L248
    .gpword .L104
    .gpword .L154
    .gpword .L194
    .gpword .L1EC
jtbl_20:
    .gpword .L384
    .gpword .L2C4
    .gpword .L2E0
    .gpword .L2FC
    .gpword .L318
    .gpword .L334
    .gpword .L350
    .gpword .L36C
ro_40:
    .word 0x461C4000  # 10000f
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000

dll_data
data_0:
    .word 0x00000000
data_4:
    .word 0x01000000
data_8:
    .word 0x01000000
data_C:
    .word 0x01000000
data_10:
    .word 0xFFFFFFFF
data_14:
    .word 0x01000000
data_18:
    .word 0x01000000
data_1C:
    .word 0x01000000
