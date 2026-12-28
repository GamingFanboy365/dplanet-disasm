# DLL 782 (id 0x823D): WCPushBlock (objects: WCPushBlock)
# text 0x11D0, rodata 0x30, data 0x0, bss 0x0
.include "dll.inc"

dll_header 7, 1, 0
dll_ctor   WCPushBlock_ctor
dll_dtor   WCPushBlock_dtor
dll_export WCPushBlock_setup  # 0
dll_export WCPushBlock_control  # 1
dll_export WCPushBlock_update  # 2
dll_export WCPushBlock_print  # 3
dll_export WCPushBlock_free  # 4
dll_export WCPushBlock_getModelFlags  # 5
dll_export WCPushBlock_getStateSize  # 6
dll_header_end

dll_got
got_import objGetPlayer, 0x10
got_import objFindNearestInGroup, 0x14
got_import objFindTexture, 0x18
got_import gDLL_newday, 0x1C
got_import bitTableGet, 0x20
got_import D_8008C950, 0x24
got_import gDLL_amsfx, 0x28
got_import sqrtf, 0x2C
got_import D_8008C958, 0x30
got_import objMove, 0x34
got_import bitTableIncrement, 0x38
got_import func_800267A4, 0x3C
got_import objHitsOn, 0x40
got_import objDrawModel, 0x44
dll_gp_relocs
    .word WCPushBlock_control
    .word WCPushBlock_print
    .word WCPushBlock_canReappear
dll_data_relocs
dll_got_end

dll_text

glabel WCPushBlock_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel WCPushBlock_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel WCPushBlock_setup
/* 0018 */ sw     $a2, 0x8($sp)
/* 001C */ sb     $zero, 0x36($a0)
/* 0020 */ lb     $t6, 0x19($a1)
/* 0024 */ lw     $t8, 0x50($a0)
/* 0028 */ lw     $v0, 0xB8($a0)
/* 002C */ sb     $t6, 0xAD($a0)
/* 0030 */ lb     $t7, 0xAD($a0)
/* 0034 */ lb     $t9, 0x5D($t8)
/* 0038 */ slt    $at, $t7, $t9
/* 003C */ bnel   $at, $zero, .L4C
/* 0040 */ lh     $t0, 0x1A($a1)
/* 0044 */ sb     $zero, 0xAD($a0)
/* 0048 */ lh     $t0, 0x1A($a1)
.L4C:
/* 004C */ sb     $t0, 0x276($v0)
/* 0050 */ jr     $ra
/* 0054 */ nop

# export 1
glabel WCPushBlock_control
/* 0058 */ lui    $gp, 0x0
/* 005C */ ori    $gp, $gp, 0x0
/* 0060 */ nop
/* 0064 */ addiu  $sp, $sp, -0x70
/* 0068 */ sw     $s1, 0x2C($sp)
/* 006C */ or     $s1, $a0, $zero
/* 0070 */ sw     $ra, 0x34($sp)
/* 0074 */ sw     $gp, 0x30($sp)
/* 0078 */ sw     $s0, 0x28($sp)
/* 007C */ lw     $t9, GOT_objGetPlayer($gp)
/* 0080 */ lw     $s0, 0xB8($s1)
/* 0084 */ jalr   $t9
/* 0088 */ nop
/* 008C */ lw     $gp, 0x30($sp)
/* 0090 */ sw     $v0, 0x68($sp)
/* 0094 */ lw     $at, GOT_ro($gp)
/* 0098 */ lwc1   $f4, %lo(ro_0)($at)
/* 009C */ swc1   $f4, 0x58($sp)
/* 00A0 */ lw     $t6, 0x260($s0)
/* 00A4 */ bnez   $t6, .LD0
/* 00A8 */ nop
/* 00AC */ lw     $t9, GOT_objFindNearestInGroup($gp)
/* 00B0 */ addiu  $a0, $zero, 0xA
/* 00B4 */ or     $a1, $s1, $zero
/* 00B8 */ jalr   $t9
/* 00BC */ addiu  $a2, $sp, 0x58
/* 00C0 */ lw     $gp, 0x30($sp)
/* 00C4 */ sw     $v0, 0x260($s0)
/* 00C8 */ b      .LF24
/* 00CC */ sb     $zero, 0x36($s1)
.LD0:
/* 00D0 */ lw     $t9, GOT_objFindTexture($gp)
/* 00D4 */ or     $a0, $s1, $zero
/* 00D8 */ or     $a1, $zero, $zero
/* 00DC */ jalr   $t9
/* 00E0 */ or     $a2, $zero, $zero
/* 00E4 */ beqz   $v0, .LF0
/* 00E8 */ lw     $gp, 0x30($sp)
/* 00EC */ sw     $zero, 0x0($v0)
.LF0:
/* 00F0 */ lbu    $t7, 0x274($s0)
/* 00F4 */ addiu  $at, $zero, 0x6
/* 00F8 */ beql   $t7, $at, .L260
/* 00FC */ lbu    $t4, 0x274($s0)
/* 0100 */ lw     $t8, GOT_gDLL_newday($gp)
/* 0104 */ addiu  $a0, $sp, 0x50
/* 0108 */ lw     $t8, 0x0($t8)
/* 010C */ lw     $t9, 0x0($t8)
/* 0110 */ lw     $t9, 0x24($t9)  # gDLL_newday[8]
/* 0114 */ jalr   $t9
/* 0118 */ nop
/* 011C */ lb     $t1, 0xAD($s1)
/* 0120 */ addiu  $at, $zero, 0x1
/* 0124 */ lw     $gp, 0x30($sp)
/* 0128 */ bne    $t1, $at, .L1C8
/* 012C */ or     $v1, $v0, $zero
/* 0130 */ lw     $t9, GOT_bitTableGet($gp)
/* 0134 */ addiu  $a0, $zero, 0x812
/* 0138 */ sw     $v0, 0x5C($sp)
/* 013C */ jalr   $t9
/* 0140 */ nop
/* 0144 */ lw     $gp, 0x30($sp)
/* 0148 */ beqz   $v0, .L1B8
/* 014C */ lw     $v1, 0x5C($sp)
/* 0150 */ lw     $t3, 0x260($s0)
/* 0154 */ addiu  $t2, $zero, 0x6
/* 0158 */ sb     $t2, 0x274($s0)
/* 015C */ lw     $t4, 0x68($t3)
/* 0160 */ lbu    $a0, 0x276($s0)
/* 0164 */ addiu  $a1, $s0, 0x270
/* 0168 */ lw     $t5, 0x0($t4)
/* 016C */ addiu  $a2, $s0, 0x272
/* 0170 */ lw     $t9, 0x34($t5)
/* 0174 */ jalr   $t9
/* 0178 */ nop
/* 017C */ lh     $a1, 0x270($s0)
/* 0180 */ lh     $a2, 0x272($s0)
/* 0184 */ addiu  $t6, $s1, 0x14
/* 0188 */ sw     $t6, 0x10($sp)
/* 018C */ lw     $t7, 0x260($s0)
/* 0190 */ lw     $gp, 0x30($sp)
/* 0194 */ or     $a0, $s1, $zero
/* 0198 */ lw     $t8, 0x68($t7)
/* 019C */ addiu  $a3, $s1, 0xC
/* 01A0 */ lw     $t1, 0x0($t8)
/* 01A4 */ lw     $t9, 0x20($t1)
/* 01A8 */ jalr   $t9
/* 01AC */ nop
/* 01B0 */ b      .L25C
/* 01B4 */ lw     $gp, 0x30($sp)
.L1B8:
/* 01B8 */ beqz   $v1, .L25C
/* 01BC */ addiu  $t2, $zero, 0x3
/* 01C0 */ b      .L25C
/* 01C4 */ sb     $t2, 0x274($s0)
.L1C8:
/* 01C8 */ lw     $t9, GOT_bitTableGet($gp)
/* 01CC */ addiu  $a0, $zero, 0x813
/* 01D0 */ sw     $v1, 0x5C($sp)
/* 01D4 */ jalr   $t9
/* 01D8 */ nop
/* 01DC */ lw     $gp, 0x30($sp)
/* 01E0 */ beqz   $v0, .L250
/* 01E4 */ lw     $v1, 0x5C($sp)
/* 01E8 */ lw     $t4, 0x260($s0)
/* 01EC */ addiu  $t3, $zero, 0x6
/* 01F0 */ sb     $t3, 0x274($s0)
/* 01F4 */ lw     $t5, 0x68($t4)
/* 01F8 */ lbu    $a0, 0x276($s0)
/* 01FC */ addiu  $a1, $s0, 0x270
/* 0200 */ lw     $t6, 0x0($t5)
/* 0204 */ addiu  $a2, $s0, 0x272
/* 0208 */ lw     $t9, 0x50($t6)
/* 020C */ jalr   $t9
/* 0210 */ nop
/* 0214 */ lh     $a1, 0x270($s0)
/* 0218 */ lh     $a2, 0x272($s0)
/* 021C */ addiu  $t7, $s1, 0x14
/* 0220 */ sw     $t7, 0x10($sp)
/* 0224 */ lw     $t8, 0x260($s0)
/* 0228 */ lw     $gp, 0x30($sp)
/* 022C */ or     $a0, $s1, $zero
/* 0230 */ lw     $t1, 0x68($t8)
/* 0234 */ addiu  $a3, $s1, 0xC
/* 0238 */ lw     $t2, 0x0($t1)
/* 023C */ lw     $t9, 0x3C($t2)
/* 0240 */ jalr   $t9
/* 0244 */ nop
/* 0248 */ b      .L25C
/* 024C */ lw     $gp, 0x30($sp)
.L250:
/* 0250 */ bnez   $v1, .L25C
/* 0254 */ addiu  $t3, $zero, 0x3
/* 0258 */ sb     $t3, 0x274($s0)
.L25C:
/* 025C */ lbu    $t4, 0x274($s0)
.L260:
/* 0260 */ sltiu  $at, $t4, 0x7
/* 0264 */ beql   $at, $zero, .LF28
/* 0268 */ lw     $ra, 0x34($sp)
/* 026C */ lw     $at, GOT_ro($gp)
/* 0270 */ sll    $t4, $t4, 2
/* 0274 */ addu   $at, $at, $t4
/* 0278 */ lw     $t4, %lo(jtbl_4)($at)
/* 027C */ addu   $t4, $t4, $gp
/* 0280 */ jr     $t4
/* 0284 */ nop
.L288:
/* 0288 */ addiu  $t5, $s1, 0xC
/* 028C */ sw     $t5, 0x3C($sp)
/* 0290 */ lb     $t6, 0xAD($s1)
/* 0294 */ addiu  $at, $zero, 0x1
/* 0298 */ addiu  $a3, $s0, 0x270
/* 029C */ addiu  $a2, $s0, 0x272
/* 02A0 */ bne    $t6, $at, .L308
/* 02A4 */ addiu  $v0, $s1, 0x14
/* 02A8 */ lbu    $a0, 0x276($s0)
/* 02AC */ sw     $v0, 0x38($sp)
/* 02B0 */ lw     $t7, 0x260($s0)
/* 02B4 */ or     $a1, $a3, $zero
/* 02B8 */ lw     $t8, 0x68($t7)
/* 02BC */ lw     $t1, 0x0($t8)
/* 02C0 */ lw     $t9, 0x30($t1)
/* 02C4 */ jalr   $t9
/* 02C8 */ nop
/* 02CC */ lw     $v0, 0x38($sp)
/* 02D0 */ lh     $a1, 0x270($s0)
/* 02D4 */ lh     $a2, 0x272($s0)
/* 02D8 */ sw     $v0, 0x10($sp)
/* 02DC */ lw     $t2, 0x260($s0)
/* 02E0 */ lw     $gp, 0x30($sp)
/* 02E4 */ or     $a0, $s1, $zero
/* 02E8 */ lw     $t3, 0x68($t2)
/* 02EC */ lw     $a3, 0x3C($sp)
/* 02F0 */ lw     $t4, 0x0($t3)
/* 02F4 */ lw     $t9, 0x20($t4)
/* 02F8 */ jalr   $t9
/* 02FC */ nop
/* 0300 */ b      .L364
/* 0304 */ lw     $gp, 0x30($sp)
.L308:
/* 0308 */ lbu    $a0, 0x276($s0)
/* 030C */ sw     $v0, 0x38($sp)
/* 0310 */ lw     $t5, 0x260($s0)
/* 0314 */ or     $a1, $a3, $zero
/* 0318 */ lw     $t6, 0x68($t5)
/* 031C */ lw     $t7, 0x0($t6)
/* 0320 */ lw     $t9, 0x4C($t7)
/* 0324 */ jalr   $t9
/* 0328 */ nop
/* 032C */ lw     $v0, 0x38($sp)
/* 0330 */ lh     $a1, 0x270($s0)
/* 0334 */ lh     $a2, 0x272($s0)
/* 0338 */ sw     $v0, 0x10($sp)
/* 033C */ lw     $t8, 0x260($s0)
/* 0340 */ lw     $gp, 0x30($sp)
/* 0344 */ or     $a0, $s1, $zero
/* 0348 */ lw     $t1, 0x68($t8)
/* 034C */ lw     $a3, 0x3C($sp)
/* 0350 */ lw     $t2, 0x0($t1)
/* 0354 */ lw     $t9, 0x3C($t2)
/* 0358 */ jalr   $t9
/* 035C */ nop
/* 0360 */ lw     $gp, 0x30($sp)
.L364:
/* 0364 */ addiu  $t3, $zero, 0x1
/* 0368 */ b      .LF24
/* 036C */ sb     $t3, 0x274($s0)
.L370:
/* 0370 */ lw     $t5, GOT_D_8008C950($gp)
/* 0374 */ lbu    $t4, 0x36($s1)
/* 0378 */ mtc1   $zero, $f16
/* 037C */ lbu    $t5, 0x0($t5)
/* 0380 */ lw     $a0, 0x68($sp)
/* 0384 */ sll    $t6, $t5, 3
/* 0388 */ addu   $v0, $t4, $t6
/* 038C */ slti   $at, $v0, 0x100
/* 0390 */ bnel   $at, $zero, .L3A0
/* 0394 */ sb     $v0, 0x36($s1)
/* 0398 */ addiu  $v0, $zero, 0xFF
/* 039C */ sb     $v0, 0x36($s1)
.L3A0:
/* 03A0 */ swc1   $f16, 0x24($s1)
/* 03A4 */ swc1   $f16, 0x2C($s1)
/* 03A8 */ lw     $t7, 0x68($a0)
/* 03AC */ or     $a1, $s1, $zero
/* 03B0 */ addiu  $a2, $s0, 0x275
/* 03B4 */ lw     $t8, 0x0($t7)
/* 03B8 */ lw     $t9, 0xC0($t8)
/* 03BC */ jalr   $t9
/* 03C0 */ nop
/* 03C4 */ beqz   $v0, .LF24
/* 03C8 */ lw     $gp, 0x30($sp)
/* 03CC */ lb     $t1, 0xAD($s1)
/* 03D0 */ addiu  $at, $zero, 0x1
/* 03D4 */ bnel   $t1, $at, .L520
/* 03D8 */ lbu    $v1, 0x275($s0)
/* 03DC */ lbu    $v1, 0x275($s0)
/* 03E0 */ addiu  $t2, $s0, 0x268
/* 03E4 */ addiu  $t3, $zero, -0x1
/* 03E8 */ bnez   $v1, .L430
/* 03EC */ addiu  $at, $zero, 0x1
/* 03F0 */ lh     $a1, 0x270($s0)
/* 03F4 */ lh     $a2, 0x272($s0)
/* 03F8 */ sw     $zero, 0x18($sp)
/* 03FC */ sw     $t3, 0x14($sp)
/* 0400 */ sw     $t2, 0x10($sp)
/* 0404 */ lw     $t5, 0x260($s0)
/* 0408 */ or     $a0, $s1, $zero
/* 040C */ addiu  $a3, $s0, 0x264
/* 0410 */ lw     $t4, 0x68($t5)
/* 0414 */ lw     $t6, 0x0($t4)
/* 0418 */ lw     $t9, 0x38($t6)
/* 041C */ jalr   $t9
/* 0420 */ nop
/* 0424 */ lw     $gp, 0x30($sp)
/* 0428 */ b      .L658
/* 042C */ sb     $v0, 0x277($s0)
.L430:
/* 0430 */ bne    $v1, $at, .L47C
/* 0434 */ addiu  $t7, $s0, 0x268
/* 0438 */ lh     $a1, 0x270($s0)
/* 043C */ lh     $a2, 0x272($s0)
/* 0440 */ addiu  $t8, $zero, 0x1
/* 0444 */ sw     $t8, 0x14($sp)
/* 0448 */ sw     $zero, 0x18($sp)
/* 044C */ sw     $t7, 0x10($sp)
/* 0450 */ lw     $t1, 0x260($s0)
/* 0454 */ or     $a0, $s1, $zero
/* 0458 */ addiu  $a3, $s0, 0x264
/* 045C */ lw     $t2, 0x68($t1)
/* 0460 */ lw     $t3, 0x0($t2)
/* 0464 */ lw     $t9, 0x38($t3)
/* 0468 */ jalr   $t9
/* 046C */ nop
/* 0470 */ lw     $gp, 0x30($sp)
/* 0474 */ b      .L658
/* 0478 */ sb     $v0, 0x277($s0)
.L47C:
/* 047C */ addiu  $at, $zero, 0x2
/* 0480 */ bne    $v1, $at, .L4CC
/* 0484 */ addiu  $t5, $s0, 0x268
/* 0488 */ lh     $a1, 0x270($s0)
/* 048C */ lh     $a2, 0x272($s0)
/* 0490 */ addiu  $t4, $zero, -0x1
/* 0494 */ sw     $t4, 0x18($sp)
/* 0498 */ sw     $zero, 0x14($sp)
/* 049C */ sw     $t5, 0x10($sp)
/* 04A0 */ lw     $t6, 0x260($s0)
/* 04A4 */ or     $a0, $s1, $zero
/* 04A8 */ addiu  $a3, $s0, 0x264
/* 04AC */ lw     $t7, 0x68($t6)
/* 04B0 */ lw     $t8, 0x0($t7)
/* 04B4 */ lw     $t9, 0x38($t8)
/* 04B8 */ jalr   $t9
/* 04BC */ nop
/* 04C0 */ lw     $gp, 0x30($sp)
/* 04C4 */ b      .L658
/* 04C8 */ sb     $v0, 0x277($s0)
.L4CC:
/* 04CC */ addiu  $at, $zero, 0x3
/* 04D0 */ bne    $v1, $at, .L658
/* 04D4 */ addiu  $t1, $s0, 0x268
/* 04D8 */ lh     $a1, 0x270($s0)
/* 04DC */ lh     $a2, 0x272($s0)
/* 04E0 */ addiu  $t2, $zero, 0x1
/* 04E4 */ sw     $t2, 0x18($sp)
/* 04E8 */ sw     $zero, 0x14($sp)
/* 04EC */ sw     $t1, 0x10($sp)
/* 04F0 */ lw     $t3, 0x260($s0)
/* 04F4 */ or     $a0, $s1, $zero
/* 04F8 */ addiu  $a3, $s0, 0x264
/* 04FC */ lw     $t5, 0x68($t3)
/* 0500 */ lw     $t4, 0x0($t5)
/* 0504 */ lw     $t9, 0x38($t4)
/* 0508 */ jalr   $t9
/* 050C */ nop
/* 0510 */ lw     $gp, 0x30($sp)
/* 0514 */ b      .L658
/* 0518 */ sb     $v0, 0x277($s0)
/* 051C */ lbu    $v1, 0x275($s0)
.L520:
/* 0520 */ addiu  $t6, $s0, 0x268
/* 0524 */ addiu  $t7, $zero, -0x1
/* 0528 */ bnez   $v1, .L570
/* 052C */ addiu  $at, $zero, 0x1
/* 0530 */ lh     $a1, 0x270($s0)
/* 0534 */ lh     $a2, 0x272($s0)
/* 0538 */ sw     $zero, 0x18($sp)
/* 053C */ sw     $t7, 0x14($sp)
/* 0540 */ sw     $t6, 0x10($sp)
/* 0544 */ lw     $t8, 0x260($s0)
/* 0548 */ or     $a0, $s1, $zero
/* 054C */ addiu  $a3, $s0, 0x264
/* 0550 */ lw     $t1, 0x68($t8)
/* 0554 */ lw     $t2, 0x0($t1)
/* 0558 */ lw     $t9, 0x54($t2)
/* 055C */ jalr   $t9
/* 0560 */ nop
/* 0564 */ lw     $gp, 0x30($sp)
/* 0568 */ b      .L658
/* 056C */ sb     $v0, 0x277($s0)
.L570:
/* 0570 */ bne    $v1, $at, .L5BC
/* 0574 */ addiu  $t3, $s0, 0x268
/* 0578 */ lh     $a1, 0x270($s0)
/* 057C */ lh     $a2, 0x272($s0)
/* 0580 */ addiu  $t5, $zero, 0x1
/* 0584 */ sw     $t5, 0x14($sp)
/* 0588 */ sw     $zero, 0x18($sp)
/* 058C */ sw     $t3, 0x10($sp)
/* 0590 */ lw     $t4, 0x260($s0)
/* 0594 */ or     $a0, $s1, $zero
/* 0598 */ addiu  $a3, $s0, 0x264
/* 059C */ lw     $t6, 0x68($t4)
/* 05A0 */ lw     $t7, 0x0($t6)
/* 05A4 */ lw     $t9, 0x54($t7)
/* 05A8 */ jalr   $t9
/* 05AC */ nop
/* 05B0 */ lw     $gp, 0x30($sp)
/* 05B4 */ b      .L658
/* 05B8 */ sb     $v0, 0x277($s0)
.L5BC:
/* 05BC */ addiu  $at, $zero, 0x2
/* 05C0 */ bne    $v1, $at, .L60C
/* 05C4 */ addiu  $t8, $s0, 0x268
/* 05C8 */ lh     $a1, 0x270($s0)
/* 05CC */ lh     $a2, 0x272($s0)
/* 05D0 */ addiu  $t1, $zero, -0x1
/* 05D4 */ sw     $t1, 0x18($sp)
/* 05D8 */ sw     $zero, 0x14($sp)
/* 05DC */ sw     $t8, 0x10($sp)
/* 05E0 */ lw     $t2, 0x260($s0)
/* 05E4 */ or     $a0, $s1, $zero
/* 05E8 */ addiu  $a3, $s0, 0x264
/* 05EC */ lw     $t3, 0x68($t2)
/* 05F0 */ lw     $t5, 0x0($t3)
/* 05F4 */ lw     $t9, 0x54($t5)
/* 05F8 */ jalr   $t9
/* 05FC */ nop
/* 0600 */ lw     $gp, 0x30($sp)
/* 0604 */ b      .L658
/* 0608 */ sb     $v0, 0x277($s0)
.L60C:
/* 060C */ addiu  $at, $zero, 0x3
/* 0610 */ bne    $v1, $at, .L658
/* 0614 */ addiu  $t4, $s0, 0x268
/* 0618 */ lh     $a1, 0x270($s0)
/* 061C */ lh     $a2, 0x272($s0)
/* 0620 */ addiu  $t6, $zero, 0x1
/* 0624 */ sw     $t6, 0x18($sp)
/* 0628 */ sw     $zero, 0x14($sp)
/* 062C */ sw     $t4, 0x10($sp)
/* 0630 */ lw     $t7, 0x260($s0)
/* 0634 */ or     $a0, $s1, $zero
/* 0638 */ addiu  $a3, $s0, 0x264
/* 063C */ lw     $t8, 0x68($t7)
/* 0640 */ lw     $t1, 0x0($t8)
/* 0644 */ lw     $t9, 0x54($t1)
/* 0648 */ jalr   $t9
/* 064C */ nop
/* 0650 */ lw     $gp, 0x30($sp)
/* 0654 */ sb     $v0, 0x277($s0)
.L658:
/* 0658 */ lwc1   $f6, 0xC($s1)
/* 065C */ lwc1   $f8, 0x264($s0)
/* 0660 */ c.eq.s $f6, $f8
/* 0664 */ nop
/* 0668 */ bc1f   .L688
/* 066C */ nop
/* 0670 */ lwc1   $f10, 0x10($s1)
/* 0674 */ lwc1   $f18, 0x268($s0)
/* 0678 */ c.eq.s $f10, $f18
/* 067C */ nop
/* 0680 */ bc1tl  .LF28
/* 0684 */ lw     $ra, 0x34($sp)
.L688:
/* 0688 */ lw     $t2, GOT_gDLL_amsfx($gp)
/* 068C */ sw     $zero, 0x10($sp)
/* 0690 */ sw     $zero, 0x14($sp)
/* 0694 */ lw     $t2, 0x0($t2)
/* 0698 */ sw     $zero, 0x18($sp)
/* 069C */ or     $a0, $s1, $zero
/* 06A0 */ lw     $t3, 0x0($t2)
/* 06A4 */ addiu  $a1, $zero, 0x9B9
/* 06A8 */ addiu  $a2, $zero, 0x1
/* 06AC */ lw     $t9, 0xC($t3)  # gDLL_amsfx[2]
/* 06B0 */ addiu  $a3, $s0, 0x26C
/* 06B4 */ jalr   $t9
/* 06B8 */ nop
/* 06BC */ lw     $gp, 0x30($sp)
/* 06C0 */ addiu  $t5, $zero, 0x2
/* 06C4 */ b      .LF24
/* 06C8 */ sb     $t5, 0x274($s0)
.L6CC:
/* 06CC */ lwc1   $f0, 0x24($s1)
/* 06D0 */ lwc1   $f2, 0x2C($s1)
/* 06D4 */ lw     $t9, GOT_sqrtf($gp)
/* 06D8 */ mul.s  $f4, $f0, $f0
/* 06DC */ nop
/* 06E0 */ mul.s  $f6, $f2, $f2
/* 06E4 */ jalr   $t9
/* 06E8 */ add.s  $f12, $f4, $f6
/* 06EC */ lui    $at, 0x3E80
/* 06F0 */ mtc1   $at, $f12
/* 06F4 */ lui    $at, 0x42FE
/* 06F8 */ lw     $gp, 0x30($sp)
/* 06FC */ c.lt.s $f0, $f12
/* 0700 */ addiu  $a1, $zero, 0x1
/* 0704 */ sub.s  $f2, $f0, $f12
/* 0708 */ mtc1   $at, $f0
/* 070C */ lui    $at, 0x42FC
/* 0710 */ mtc1   $at, $f8
/* 0714 */ bc1f   .L724
/* 0718 */ nop
/* 071C */ mtc1   $zero, $f2
/* 0720 */ nop
.L724:
/* 0724 */ mul.s  $f10, $f8, $f2
/* 0728 */ lui    $at, 0x3FA0
/* 072C */ mtc1   $at, $f18
/* 0730 */ lui    $at, 0x3F80
/* 0734 */ mtc1   $at, $f6
/* 0738 */ div.s  $f4, $f10, $f18
/* 073C */ add.s  $f2, $f4, $f6
/* 0740 */ c.lt.s $f0, $f2
/* 0744 */ nop
/* 0748 */ bc1fl  .L758
/* 074C */ cfc1   $t4, $31
/* 0750 */ mov.s  $f2, $f0
/* 0754 */ cfc1   $t4, $31
.L758:
/* 0758 */ ctc1   $a1, $31
/* 075C */ lw     $a0, 0x26C($s0)
/* 0760 */ lui    $at, 0x4F00
/* 0764 */ cvt.w.s $f8, $f2
/* 0768 */ cfc1   $a1, $31
/* 076C */ nop
/* 0770 */ andi   $a1, $a1, 0x78
/* 0774 */ beql   $a1, $zero, .L7C4
/* 0778 */ mfc1   $a1, $f8
/* 077C */ mtc1   $at, $f8
/* 0780 */ addiu  $a1, $zero, 0x1
/* 0784 */ sub.s  $f8, $f2, $f8
/* 0788 */ ctc1   $a1, $31
/* 078C */ nop
/* 0790 */ cvt.w.s $f8, $f8
/* 0794 */ cfc1   $a1, $31
/* 0798 */ nop
/* 079C */ andi   $a1, $a1, 0x78
/* 07A0 */ bnez   $a1, .L7B8
/* 07A4 */ nop
/* 07A8 */ mfc1   $a1, $f8
/* 07AC */ lui    $at, 0x8000
/* 07B0 */ b      .L7D0
/* 07B4 */ or     $a1, $a1, $at
.L7B8:
/* 07B8 */ b      .L7D0
/* 07BC */ addiu  $a1, $zero, -0x1
/* 07C0 */ mfc1   $a1, $f8
.L7C4:
/* 07C4 */ nop
/* 07C8 */ bltz   $a1, .L7B8
/* 07CC */ nop
.L7D0:
/* 07D0 */ lw     $t7, GOT_gDLL_amsfx($gp)
/* 07D4 */ ctc1   $t4, $31
/* 07D8 */ andi   $t6, $a1, 0xFF
/* 07DC */ lw     $t7, 0x0($t7)
/* 07E0 */ or     $a1, $t6, $zero
/* 07E4 */ lw     $t8, 0x0($t7)
/* 07E8 */ lw     $t9, 0x14($t8)  # gDLL_amsfx[4]
/* 07EC */ jalr   $t9
/* 07F0 */ nop
/* 07F4 */ lw     $gp, 0x30($sp)
/* 07F8 */ lwc1   $f10, 0x24($s1)
/* 07FC */ lwc1   $f4, 0x2C($s1)
/* 0800 */ lw     $t0, GOT_D_8008C958($gp)
/* 0804 */ lw     $t9, GOT_objMove($gp)
/* 0808 */ or     $a0, $s1, $zero
/* 080C */ lwc1   $f0, 0x0($t0)
/* 0810 */ addiu  $a2, $zero, 0x0
/* 0814 */ mul.s  $f18, $f10, $f0
/* 0818 */ nop
/* 081C */ mul.s  $f6, $f4, $f0
/* 0820 */ mfc1   $a1, $f18
/* 0824 */ mfc1   $a3, $f6
/* 0828 */ jalr   $t9
/* 082C */ nop
/* 0830 */ lbu    $v1, 0x275($s0)
/* 0834 */ lw     $gp, 0x30($sp)
/* 0838 */ or     $a0, $zero, $zero
/* 083C */ bnez   $v1, .L89C
/* 0840 */ lw     $t0, GOT_D_8008C958($gp)
/* 0844 */ lui    $at, 0x3FC0
/* 0848 */ mtc1   $at, $f12
/* 084C */ lwc1   $f0, 0x24($s1)
/* 0850 */ c.lt.s $f0, $f12
/* 0854 */ nop
/* 0858 */ bc1fl  .L87C
/* 085C */ lwc1   $f0, 0x264($s0)
/* 0860 */ lw     $at, GOT_ro($gp)
/* 0864 */ lwc1   $f8, 0x0($t0)
/* 0868 */ lwc1   $f10, %lo(ro_20)($at)
/* 086C */ mul.s  $f18, $f8, $f10
/* 0870 */ add.s  $f4, $f0, $f18
/* 0874 */ swc1   $f4, 0x24($s1)
/* 0878 */ lwc1   $f0, 0x264($s0)
.L87C:
/* 087C */ lwc1   $f6, 0xC($s1)
/* 0880 */ c.le.s $f0, $f6
/* 0884 */ nop
/* 0888 */ bc1fl  .L9BC
/* 088C */ lui    $at, 0x3FC0
/* 0890 */ swc1   $f0, 0xC($s1)
/* 0894 */ b      .L9B8
/* 0898 */ addiu  $a0, $zero, 0x1
.L89C:
/* 089C */ addiu  $at, $zero, 0x1
/* 08A0 */ bne    $v1, $at, .L8FC
/* 08A4 */ lui    $at, 0xBFC0
/* 08A8 */ mtc1   $at, $f14
/* 08AC */ lwc1   $f0, 0x24($s1)
/* 08B0 */ c.lt.s $f14, $f0
/* 08B4 */ nop
/* 08B8 */ bc1fl  .L8DC
/* 08BC */ lwc1   $f0, 0x264($s0)
/* 08C0 */ lw     $at, GOT_ro($gp)
/* 08C4 */ lwc1   $f8, 0x0($t0)
/* 08C8 */ lwc1   $f10, %lo(ro_24)($at)
/* 08CC */ mul.s  $f18, $f8, $f10
/* 08D0 */ sub.s  $f4, $f0, $f18
/* 08D4 */ swc1   $f4, 0x24($s1)
/* 08D8 */ lwc1   $f0, 0x264($s0)
.L8DC:
/* 08DC */ lwc1   $f6, 0xC($s1)
/* 08E0 */ c.le.s $f6, $f0
/* 08E4 */ nop
/* 08E8 */ bc1fl  .L9BC
/* 08EC */ lui    $at, 0x3FC0
/* 08F0 */ swc1   $f0, 0xC($s1)
/* 08F4 */ b      .L9B8
/* 08F8 */ addiu  $a0, $zero, 0x1
.L8FC:
/* 08FC */ addiu  $at, $zero, 0x2
/* 0900 */ bne    $v1, $at, .L95C
/* 0904 */ lui    $at, 0x3FC0
/* 0908 */ mtc1   $at, $f12
/* 090C */ lwc1   $f2, 0x2C($s1)
/* 0910 */ c.lt.s $f2, $f12
/* 0914 */ nop
/* 0918 */ bc1fl  .L93C
/* 091C */ lwc1   $f0, 0x268($s0)
/* 0920 */ lw     $at, GOT_ro($gp)
/* 0924 */ lwc1   $f8, 0x0($t0)
/* 0928 */ lwc1   $f10, %lo(ro_28)($at)
/* 092C */ mul.s  $f18, $f8, $f10
/* 0930 */ add.s  $f4, $f2, $f18
/* 0934 */ swc1   $f4, 0x2C($s1)
/* 0938 */ lwc1   $f0, 0x268($s0)
.L93C:
/* 093C */ lwc1   $f6, 0x14($s1)
/* 0940 */ c.le.s $f0, $f6
/* 0944 */ nop
/* 0948 */ bc1fl  .L9BC
/* 094C */ lui    $at, 0x3FC0
/* 0950 */ swc1   $f0, 0x14($s1)
/* 0954 */ b      .L9B8
/* 0958 */ addiu  $a0, $zero, 0x1
.L95C:
/* 095C */ addiu  $at, $zero, 0x3
/* 0960 */ bne    $v1, $at, .L9B8
/* 0964 */ lui    $at, 0xBFC0
/* 0968 */ mtc1   $at, $f14
/* 096C */ lwc1   $f2, 0x2C($s1)
/* 0970 */ c.lt.s $f14, $f2
/* 0974 */ nop
/* 0978 */ bc1fl  .L99C
/* 097C */ lwc1   $f0, 0x268($s0)
/* 0980 */ lw     $at, GOT_ro($gp)
/* 0984 */ lwc1   $f8, 0x0($t0)
/* 0988 */ lwc1   $f10, %lo(ro_2C)($at)
/* 098C */ mul.s  $f18, $f8, $f10
/* 0990 */ sub.s  $f4, $f2, $f18
/* 0994 */ swc1   $f4, 0x2C($s1)
/* 0998 */ lwc1   $f0, 0x268($s0)
.L99C:
/* 099C */ lwc1   $f6, 0x14($s1)
/* 09A0 */ c.le.s $f6, $f0
/* 09A4 */ nop
/* 09A8 */ bc1fl  .L9BC
/* 09AC */ lui    $at, 0x3FC0
/* 09B0 */ swc1   $f0, 0x14($s1)
/* 09B4 */ addiu  $a0, $zero, 0x1
.L9B8:
/* 09B8 */ lui    $at, 0x3FC0
.L9BC:
/* 09BC */ mtc1   $at, $f12
/* 09C0 */ lwc1   $f0, 0x24($s1)
/* 09C4 */ lui    $at, 0xBFC0
/* 09C8 */ mtc1   $at, $f14
/* 09CC */ c.lt.s $f12, $f0
/* 09D0 */ nop
/* 09D4 */ bc1fl  .L9E8
/* 09D8 */ c.lt.s $f0, $f14
/* 09DC */ swc1   $f12, 0x24($s1)
/* 09E0 */ lwc1   $f0, 0x24($s1)
/* 09E4 */ c.lt.s $f0, $f14
.L9E8:
/* 09E8 */ nop
/* 09EC */ bc1fl  .L9FC
/* 09F0 */ lwc1   $f2, 0x2C($s1)
/* 09F4 */ swc1   $f14, 0x24($s1)
/* 09F8 */ lwc1   $f2, 0x2C($s1)
.L9FC:
/* 09FC */ c.lt.s $f12, $f2
/* 0A00 */ nop
/* 0A04 */ bc1fl  .LA18
/* 0A08 */ c.lt.s $f2, $f14
/* 0A0C */ swc1   $f12, 0x2C($s1)
/* 0A10 */ lwc1   $f2, 0x2C($s1)
/* 0A14 */ c.lt.s $f2, $f14
.LA18:
/* 0A18 */ nop
/* 0A1C */ bc1f   .LA28
/* 0A20 */ nop
/* 0A24 */ swc1   $f14, 0x2C($s1)
.LA28:
/* 0A28 */ beql   $a0, $zero, .LF28
/* 0A2C */ lw     $ra, 0x34($sp)
/* 0A30 */ lw     $t1, GOT_gDLL_amsfx($gp)
/* 0A34 */ lw     $a0, 0x26C($s0)
/* 0A38 */ lw     $t1, 0x0($t1)
/* 0A3C */ lw     $t2, 0x0($t1)
/* 0A40 */ lw     $t9, 0x1C($t2)  # gDLL_amsfx[6]
/* 0A44 */ jalr   $t9
/* 0A48 */ nop
/* 0A4C */ mtc1   $zero, $f16
/* 0A50 */ lw     $gp, 0x30($sp)
/* 0A54 */ addiu  $at, $zero, 0x2
/* 0A58 */ swc1   $f16, 0x24($s1)
/* 0A5C */ swc1   $f16, 0x2C($s1)
/* 0A60 */ lbu    $v0, 0x277($s0)
/* 0A64 */ addiu  $t3, $zero, 0x4
/* 0A68 */ bnel   $v0, $at, .LAF0
/* 0A6C */ addiu  $at, $zero, 0x1
/* 0A70 */ lw     $t5, GOT_gDLL_amsfx($gp)
/* 0A74 */ sb     $t3, 0x274($s0)
/* 0A78 */ sw     $zero, 0x18($sp)
/* 0A7C */ lw     $t5, 0x0($t5)
/* 0A80 */ sw     $zero, 0x14($sp)
/* 0A84 */ sw     $zero, 0x10($sp)
/* 0A88 */ lw     $t4, 0x0($t5)
/* 0A8C */ or     $a0, $s1, $zero
/* 0A90 */ addiu  $a1, $zero, 0x9BB
/* 0A94 */ lw     $t9, 0xC($t4)  # gDLL_amsfx[2]
/* 0A98 */ addiu  $a2, $zero, 0x7F
/* 0A9C */ or     $a3, $zero, $zero
/* 0AA0 */ jalr   $t9
/* 0AA4 */ nop
/* 0AA8 */ lb     $t6, 0xAD($s1)
/* 0AAC */ addiu  $at, $zero, 0x1
/* 0AB0 */ lw     $gp, 0x30($sp)
/* 0AB4 */ bne    $t6, $at, .LAD4
/* 0AB8 */ nop
/* 0ABC */ lw     $t9, GOT_bitTableIncrement($gp)
/* 0AC0 */ addiu  $a0, $zero, 0x810
/* 0AC4 */ jalr   $t9
/* 0AC8 */ nop
/* 0ACC */ b      .LB78
/* 0AD0 */ lw     $gp, 0x30($sp)
.LAD4:
/* 0AD4 */ lw     $t9, GOT_bitTableIncrement($gp)
/* 0AD8 */ addiu  $a0, $zero, 0x811
/* 0ADC */ jalr   $t9
/* 0AE0 */ nop
/* 0AE4 */ b      .LB78
/* 0AE8 */ lw     $gp, 0x30($sp)
/* 0AEC */ addiu  $at, $zero, 0x1
.LAF0:
/* 0AF0 */ bne    $v0, $at, .LB3C
/* 0AF4 */ addiu  $t2, $zero, 0x3
/* 0AF8 */ lw     $t8, GOT_gDLL_amsfx($gp)
/* 0AFC */ addiu  $t7, $zero, 0x1
/* 0B00 */ sb     $t7, 0x274($s0)
/* 0B04 */ lw     $t8, 0x0($t8)
/* 0B08 */ sw     $zero, 0x18($sp)
/* 0B0C */ sw     $zero, 0x14($sp)
/* 0B10 */ sw     $zero, 0x10($sp)
/* 0B14 */ lw     $t1, 0x0($t8)
/* 0B18 */ or     $a0, $s1, $zero
/* 0B1C */ addiu  $a1, $zero, 0x9BA
/* 0B20 */ lw     $t9, 0xC($t1)  # gDLL_amsfx[2]
/* 0B24 */ addiu  $a2, $zero, 0x7F
/* 0B28 */ or     $a3, $zero, $zero
/* 0B2C */ jalr   $t9
/* 0B30 */ nop
/* 0B34 */ b      .LB78
/* 0B38 */ lw     $gp, 0x30($sp)
.LB3C:
/* 0B3C */ lw     $t3, GOT_gDLL_amsfx($gp)
/* 0B40 */ sb     $t2, 0x274($s0)
/* 0B44 */ sw     $zero, 0x18($sp)
/* 0B48 */ lw     $t3, 0x0($t3)
/* 0B4C */ sw     $zero, 0x14($sp)
/* 0B50 */ sw     $zero, 0x10($sp)
/* 0B54 */ lw     $t5, 0x0($t3)
/* 0B58 */ or     $a0, $s1, $zero
/* 0B5C */ addiu  $a1, $zero, 0x9BA
/* 0B60 */ lw     $t9, 0xC($t5)  # gDLL_amsfx[2]
/* 0B64 */ addiu  $a2, $zero, 0x7F
/* 0B68 */ or     $a3, $zero, $zero
/* 0B6C */ jalr   $t9
/* 0B70 */ nop
/* 0B74 */ lw     $gp, 0x30($sp)
.LB78:
/* 0B78 */ lbu    $t4, 0x274($s0)
/* 0B7C */ addiu  $at, $zero, 0x3
/* 0B80 */ beql   $t4, $at, .LF28
/* 0B84 */ lw     $ra, 0x34($sp)
/* 0B88 */ lb     $t6, 0xAD($s1)
/* 0B8C */ addiu  $at, $zero, 0x1
/* 0B90 */ addiu  $a3, $s0, 0x270
/* 0B94 */ bne    $t6, $at, .LC2C
/* 0B98 */ addiu  $v0, $s0, 0x272
/* 0B9C */ lh     $a1, 0x270($s0)
/* 0BA0 */ lh     $a2, 0x272($s0)
/* 0BA4 */ sw     $a3, 0x44($sp)
/* 0BA8 */ sw     $v0, 0x40($sp)
/* 0BAC */ lw     $t7, 0x260($s0)
/* 0BB0 */ or     $a0, $zero, $zero
/* 0BB4 */ lw     $t8, 0x68($t7)
/* 0BB8 */ lw     $t1, 0x0($t8)
/* 0BBC */ lw     $t9, 0x28($t1)
/* 0BC0 */ jalr   $t9
/* 0BC4 */ nop
/* 0BC8 */ lw     $v0, 0x40($sp)
/* 0BCC */ lw     $a1, 0xC($s1)
/* 0BD0 */ lw     $a2, 0x14($s1)
/* 0BD4 */ sw     $v0, 0x10($sp)
/* 0BD8 */ lw     $t2, 0x260($s0)
/* 0BDC */ lw     $gp, 0x30($sp)
/* 0BE0 */ lw     $a3, 0x44($sp)
/* 0BE4 */ lw     $t3, 0x68($t2)
/* 0BE8 */ or     $a0, $s1, $zero
/* 0BEC */ lw     $t5, 0x0($t3)
/* 0BF0 */ lw     $t9, 0x24($t5)
/* 0BF4 */ jalr   $t9
/* 0BF8 */ nop
/* 0BFC */ lw     $t4, 0x260($s0)
/* 0C00 */ lw     $gp, 0x30($sp)
/* 0C04 */ lbu    $a0, 0x276($s0)
/* 0C08 */ lw     $t6, 0x68($t4)
/* 0C0C */ lh     $a1, 0x270($s0)
/* 0C10 */ lh     $a2, 0x272($s0)
/* 0C14 */ lw     $t7, 0x0($t6)
/* 0C18 */ lw     $t9, 0x28($t7)
/* 0C1C */ jalr   $t9
/* 0C20 */ nop
/* 0C24 */ b      .LF24
/* 0C28 */ lw     $gp, 0x30($sp)
.LC2C:
/* 0C2C */ lh     $a1, 0x270($s0)
/* 0C30 */ lh     $a2, 0x272($s0)
/* 0C34 */ sw     $a3, 0x44($sp)
/* 0C38 */ sw     $v0, 0x40($sp)
/* 0C3C */ lw     $t8, 0x260($s0)
/* 0C40 */ or     $a0, $zero, $zero
/* 0C44 */ lw     $t1, 0x68($t8)
/* 0C48 */ lw     $t2, 0x0($t1)
/* 0C4C */ lw     $t9, 0x44($t2)
/* 0C50 */ jalr   $t9
/* 0C54 */ nop
/* 0C58 */ lw     $v0, 0x40($sp)
/* 0C5C */ lw     $a1, 0xC($s1)
/* 0C60 */ lw     $a2, 0x14($s1)
/* 0C64 */ sw     $v0, 0x10($sp)
/* 0C68 */ lw     $t3, 0x260($s0)
/* 0C6C */ lw     $gp, 0x30($sp)
/* 0C70 */ lw     $a3, 0x44($sp)
/* 0C74 */ lw     $t5, 0x68($t3)
/* 0C78 */ or     $a0, $s1, $zero
/* 0C7C */ lw     $t4, 0x0($t5)
/* 0C80 */ lw     $t9, 0x40($t4)
/* 0C84 */ jalr   $t9
/* 0C88 */ nop
/* 0C8C */ lw     $t6, 0x260($s0)
/* 0C90 */ lw     $gp, 0x30($sp)
/* 0C94 */ lbu    $a0, 0x276($s0)
/* 0C98 */ lw     $t7, 0x68($t6)
/* 0C9C */ lh     $a1, 0x270($s0)
/* 0CA0 */ lh     $a2, 0x272($s0)
/* 0CA4 */ lw     $t8, 0x0($t7)
/* 0CA8 */ lw     $t9, 0x44($t8)
/* 0CAC */ jalr   $t9
/* 0CB0 */ nop
/* 0CB4 */ b      .LF24
/* 0CB8 */ lw     $gp, 0x30($sp)
.LCBC:
/* 0CBC */ lw     $t9, GOT_func_800267A4($gp)
/* 0CC0 */ or     $a0, $s1, $zero
/* 0CC4 */ jalr   $t9
/* 0CC8 */ nop
/* 0CCC */ lbu    $v1, 0x36($s1)
/* 0CD0 */ addiu  $at, $zero, 0xFF
/* 0CD4 */ lw     $gp, 0x30($sp)
/* 0CD8 */ bne    $v1, $at, .LD1C
/* 0CDC */ nop
/* 0CE0 */ lw     $t1, GOT_gDLL_amsfx($gp)
/* 0CE4 */ sw     $zero, 0x10($sp)
/* 0CE8 */ sw     $zero, 0x14($sp)
/* 0CEC */ lw     $t1, 0x0($t1)
/* 0CF0 */ sw     $zero, 0x18($sp)
/* 0CF4 */ or     $a0, $s1, $zero
/* 0CF8 */ lw     $t2, 0x0($t1)
/* 0CFC */ addiu  $a1, $zero, 0x9C5
/* 0D00 */ addiu  $a2, $zero, 0x7F
/* 0D04 */ lw     $t9, 0xC($t2)  # gDLL_amsfx[2]
/* 0D08 */ or     $a3, $zero, $zero
/* 0D0C */ jalr   $t9
/* 0D10 */ nop
/* 0D14 */ lw     $gp, 0x30($sp)
/* 0D18 */ lbu    $v1, 0x36($s1)
.LD1C:
/* 0D1C */ lw     $t3, GOT_D_8008C950($gp)
/* 0D20 */ lbu    $t3, 0x0($t3)
/* 0D24 */ sll    $t5, $t3, 3
/* 0D28 */ subu   $v0, $v1, $t5
/* 0D2C */ bgezl  $v0, .LD3C
/* 0D30 */ andi   $t4, $v0, 0xFF
/* 0D34 */ or     $v0, $zero, $zero
/* 0D38 */ andi   $t4, $v0, 0xFF
.LD3C:
/* 0D3C */ bnez   $t4, .LF24
/* 0D40 */ sb     $v0, 0x36($s1)
/* 0D44 */ lw     $t9, GOT_objGetPlayer($gp)
/* 0D48 */ jalr   $t9
/* 0D4C */ nop
/* 0D50 */ lw     $gp, 0x30($sp)
/* 0D54 */ or     $a0, $s1, $zero
/* 0D58 */ or     $a1, $s0, $zero
/* 0D5C */ lw     $t9, GOT_text($gp)
/* 0D60 */ or     $a2, $v0, $zero
/* 0D64 */ addiu  $t9, $t9, %lo(WCPushBlock_canReappear)
/* 0D68 */ jalr   $t9
/* 0D6C */ nop
/* 0D70 */ beqz   $v0, .LF24
/* 0D74 */ lw     $gp, 0x30($sp)
/* 0D78 */ addiu  $t6, $s1, 0xC
/* 0D7C */ sw     $t6, 0x3C($sp)
/* 0D80 */ lb     $t7, 0xAD($s1)
/* 0D84 */ addiu  $at, $zero, 0x1
/* 0D88 */ addiu  $a3, $s0, 0x270
/* 0D8C */ addiu  $a2, $s0, 0x272
/* 0D90 */ bne    $t7, $at, .LDF8
/* 0D94 */ addiu  $v0, $s1, 0x14
/* 0D98 */ lbu    $a0, 0x276($s0)
/* 0D9C */ sw     $v0, 0x38($sp)
/* 0DA0 */ lw     $t8, 0x260($s0)
/* 0DA4 */ or     $a1, $a3, $zero
/* 0DA8 */ lw     $t1, 0x68($t8)
/* 0DAC */ lw     $t2, 0x0($t1)
/* 0DB0 */ lw     $t9, 0x30($t2)
/* 0DB4 */ jalr   $t9
/* 0DB8 */ nop
/* 0DBC */ lw     $v0, 0x38($sp)
/* 0DC0 */ lh     $a1, 0x270($s0)
/* 0DC4 */ lh     $a2, 0x272($s0)
/* 0DC8 */ sw     $v0, 0x10($sp)
/* 0DCC */ lw     $t3, 0x260($s0)
/* 0DD0 */ lw     $gp, 0x30($sp)
/* 0DD4 */ or     $a0, $s1, $zero
/* 0DD8 */ lw     $t5, 0x68($t3)
/* 0DDC */ lw     $a3, 0x3C($sp)
/* 0DE0 */ lw     $t4, 0x0($t5)
/* 0DE4 */ lw     $t9, 0x20($t4)
/* 0DE8 */ jalr   $t9
/* 0DEC */ nop
/* 0DF0 */ b      .LE54
/* 0DF4 */ lw     $gp, 0x30($sp)
.LDF8:
/* 0DF8 */ lbu    $a0, 0x276($s0)
/* 0DFC */ sw     $v0, 0x38($sp)
/* 0E00 */ lw     $t6, 0x260($s0)
/* 0E04 */ or     $a1, $a3, $zero
/* 0E08 */ lw     $t7, 0x68($t6)
/* 0E0C */ lw     $t8, 0x0($t7)
/* 0E10 */ lw     $t9, 0x4C($t8)
/* 0E14 */ jalr   $t9
/* 0E18 */ nop
/* 0E1C */ lw     $v0, 0x38($sp)
/* 0E20 */ lh     $a1, 0x270($s0)
/* 0E24 */ lh     $a2, 0x272($s0)
/* 0E28 */ sw     $v0, 0x10($sp)
/* 0E2C */ lw     $t1, 0x260($s0)
/* 0E30 */ lw     $gp, 0x30($sp)
/* 0E34 */ or     $a0, $s1, $zero
/* 0E38 */ lw     $t2, 0x68($t1)
/* 0E3C */ lw     $a3, 0x3C($sp)
/* 0E40 */ lw     $t3, 0x0($t2)
/* 0E44 */ lw     $t9, 0x3C($t3)
/* 0E48 */ jalr   $t9
/* 0E4C */ nop
/* 0E50 */ lw     $gp, 0x30($sp)
.LE54:
/* 0E54 */ addiu  $t5, $zero, 0x5
/* 0E58 */ b      .LF24
/* 0E5C */ sb     $t5, 0x274($s0)
.LE60:
/* 0E60 */ lbu    $v1, 0x36($s1)
/* 0E64 */ bnez   $v1, .LEBC
/* 0E68 */ nop
/* 0E6C */ lw     $t9, GOT_objHitsOn($gp)
/* 0E70 */ or     $a0, $s1, $zero
/* 0E74 */ jalr   $t9
/* 0E78 */ nop
/* 0E7C */ lw     $gp, 0x30($sp)
/* 0E80 */ sw     $zero, 0x10($sp)
/* 0E84 */ sw     $zero, 0x14($sp)
/* 0E88 */ lw     $t4, GOT_gDLL_amsfx($gp)
/* 0E8C */ sw     $zero, 0x18($sp)
/* 0E90 */ or     $a0, $s1, $zero
/* 0E94 */ lw     $t4, 0x0($t4)
/* 0E98 */ addiu  $a1, $zero, 0x9C6
/* 0E9C */ addiu  $a2, $zero, 0x7F
/* 0EA0 */ lw     $t6, 0x0($t4)
/* 0EA4 */ or     $a3, $zero, $zero
/* 0EA8 */ lw     $t9, 0xC($t6)  # gDLL_amsfx[2]
/* 0EAC */ jalr   $t9
/* 0EB0 */ nop
/* 0EB4 */ lw     $gp, 0x30($sp)
/* 0EB8 */ lbu    $v1, 0x36($s1)
.LEBC:
/* 0EBC */ lw     $t7, GOT_D_8008C950($gp)
/* 0EC0 */ addiu  $t2, $zero, 0x1
/* 0EC4 */ lbu    $t7, 0x0($t7)
/* 0EC8 */ sll    $t8, $t7, 3
/* 0ECC */ addu   $v0, $v1, $t8
/* 0ED0 */ slti   $at, $v0, 0x100
/* 0ED4 */ bnel   $at, $zero, .LEE4
/* 0ED8 */ andi   $t1, $v0, 0xFF
/* 0EDC */ addiu  $v0, $zero, 0xFF
/* 0EE0 */ andi   $t1, $v0, 0xFF
.LEE4:
/* 0EE4 */ slti   $at, $t1, 0xFF
/* 0EE8 */ bnez   $at, .LF24
/* 0EEC */ sb     $v0, 0x36($s1)
/* 0EF0 */ b      .LF24
/* 0EF4 */ sb     $t2, 0x274($s0)
.LEF8:
/* 0EF8 */ addiu  $t3, $zero, 0xFF
/* 0EFC */ sb     $t3, 0x36($s1)
.LF00:
/* 0F00 */ lw     $t9, GOT_objFindTexture($gp)
/* 0F04 */ or     $a0, $s1, $zero
/* 0F08 */ or     $a1, $zero, $zero
/* 0F0C */ jalr   $t9
/* 0F10 */ or     $a2, $zero, $zero
/* 0F14 */ beqz   $v0, .LF24
/* 0F18 */ lw     $gp, 0x30($sp)
/* 0F1C */ addiu  $t5, $zero, 0x100
/* 0F20 */ sw     $t5, 0x0($v0)
.LF24:
/* 0F24 */ lw     $ra, 0x34($sp)
.LF28:
/* 0F28 */ lw     $s0, 0x28($sp)
/* 0F2C */ lw     $s1, 0x2C($sp)
/* 0F30 */ jr     $ra
/* 0F34 */ addiu  $sp, $sp, 0x70

# export 2
glabel WCPushBlock_update
/* 0F38 */ sw     $a0, 0x0($sp)
/* 0F3C */ jr     $ra
/* 0F40 */ nop

# export 3
glabel WCPushBlock_print
/* 0F44 */ lui    $gp, 0x0
/* 0F48 */ ori    $gp, $gp, 0x0
/* 0F4C */ nop
/* 0F50 */ addiu  $sp, $sp, -0x28
/* 0F54 */ sw     $ra, 0x24($sp)
/* 0F58 */ sw     $gp, 0x20($sp)
/* 0F5C */ lb     $t6, 0x3F($sp)
/* 0F60 */ lw     $t7, 0x38($sp)
/* 0F64 */ lui    $at, 0x3F80
/* 0F68 */ beql   $t6, $zero, .LF8C
/* 0F6C */ lw     $ra, 0x24($sp)
/* 0F70 */ lw     $t9, GOT_objDrawModel($gp)
/* 0F74 */ mtc1   $at, $f18
/* 0F78 */ sw     $t7, 0x10($sp)
/* 0F7C */ jalr   $t9
/* 0F80 */ swc1   $f18, 0x14($sp)
/* 0F84 */ lw     $gp, 0x20($sp)
/* 0F88 */ lw     $ra, 0x24($sp)
.LF8C:
/* 0F8C */ addiu  $sp, $sp, 0x28
/* 0F90 */ jr     $ra
/* 0F94 */ nop

# export 4
glabel WCPushBlock_free
/* 0F98 */ sw     $a0, 0x0($sp)
/* 0F9C */ sw     $a1, 0x4($sp)
/* 0FA0 */ jr     $ra
/* 0FA4 */ nop

# export 5
glabel WCPushBlock_getModelFlags
/* 0FA8 */ lw     $v0, 0x4C($a0)
/* 0FAC */ lw     $t6, 0x50($a0)
/* 0FB0 */ lb     $v1, 0x19($v0)
/* 0FB4 */ lb     $t7, 0x5D($t6)
/* 0FB8 */ slt    $at, $v1, $t7
/* 0FBC */ bnel   $at, $zero, .LFCC
/* 0FC0 */ sll    $v0, $v1, 11
/* 0FC4 */ or     $v1, $zero, $zero
/* 0FC8 */ sll    $v0, $v1, 11
.LFCC:
/* 0FCC */ ori    $t8, $v0, 0x400
/* 0FD0 */ or     $v0, $t8, $zero
/* 0FD4 */ jr     $ra
/* 0FD8 */ nop

# export 6
glabel WCPushBlock_getStateSize
/* 0FDC */ sw     $a0, 0x0($sp)
/* 0FE0 */ sw     $a1, 0x4($sp)
/* 0FE4 */ addiu  $v0, $zero, 0x278
/* 0FE8 */ jr     $ra
/* 0FEC */ nop

# true at its time of day if the player is more than 56 away from its start tile
glabel WCPushBlock_canReappear
/* 0FF0 */ lui    $gp, 0x0
/* 0FF4 */ ori    $gp, $gp, 0x0
/* 0FF8 */ nop
/* 0FFC */ addiu  $sp, $sp, -0x48
/* 1000 */ sw     $s0, 0x1C($sp)
/* 1004 */ or     $s0, $a1, $zero
/* 1008 */ sw     $ra, 0x24($sp)
/* 100C */ sw     $gp, 0x20($sp)
/* 1010 */ sw     $a0, 0x48($sp)
/* 1014 */ sw     $a2, 0x50($sp)
/* 1018 */ lw     $t6, GOT_gDLL_newday($gp)
/* 101C */ addiu  $a0, $sp, 0x34
/* 1020 */ lw     $t6, 0x0($t6)
/* 1024 */ lw     $t7, 0x0($t6)
/* 1028 */ lw     $t9, 0x24($t7)  # gDLL_newday[8]
/* 102C */ jalr   $t9
/* 1030 */ nop
/* 1034 */ lw     $t8, 0x48($sp)
/* 1038 */ addiu  $at, $zero, 0x1
/* 103C */ lw     $gp, 0x20($sp)
/* 1040 */ lb     $t0, 0xAD($t8)
/* 1044 */ andi   $t1, $v0, 0xFF
/* 1048 */ bnel   $t0, $at, .L10C4
/* 104C */ andi   $t0, $v0, 0xFF
/* 1050 */ beql   $t1, $zero, .L1064
/* 1054 */ lw     $t2, 0x260($s0)
/* 1058 */ b      .L11B0
/* 105C */ or     $v0, $zero, $zero
/* 1060 */ lw     $t2, 0x260($s0)
.L1064:
/* 1064 */ lbu    $a0, 0x276($s0)
/* 1068 */ addiu  $a1, $s0, 0x270
/* 106C */ lw     $t3, 0x68($t2)
/* 1070 */ addiu  $a2, $s0, 0x272
/* 1074 */ lw     $t4, 0x0($t3)
/* 1078 */ lw     $t9, 0x30($t4)
/* 107C */ jalr   $t9
/* 1080 */ nop
/* 1084 */ lh     $a1, 0x270($s0)
/* 1088 */ lh     $a2, 0x272($s0)
/* 108C */ addiu  $t5, $sp, 0x40
/* 1090 */ sw     $t5, 0x10($sp)
/* 1094 */ lw     $t6, 0x260($s0)
/* 1098 */ lw     $gp, 0x20($sp)
/* 109C */ lw     $a0, 0x48($sp)
/* 10A0 */ lw     $t7, 0x68($t6)
/* 10A4 */ addiu  $a3, $sp, 0x44
/* 10A8 */ lw     $t8, 0x0($t7)
/* 10AC */ lw     $t9, 0x20($t8)
/* 10B0 */ jalr   $t9
/* 10B4 */ nop
/* 10B8 */ b      .L1130
/* 10BC */ lw     $gp, 0x20($sp)
/* 10C0 */ andi   $t0, $v0, 0xFF
.L10C4:
/* 10C4 */ bnel   $t0, $zero, .L10D8
/* 10C8 */ lw     $t1, 0x260($s0)
/* 10CC */ b      .L11B0
/* 10D0 */ or     $v0, $zero, $zero
/* 10D4 */ lw     $t1, 0x260($s0)
.L10D8:
/* 10D8 */ lbu    $a0, 0x276($s0)
/* 10DC */ addiu  $a1, $s0, 0x270
/* 10E0 */ lw     $t2, 0x68($t1)
/* 10E4 */ addiu  $a2, $s0, 0x272
/* 10E8 */ lw     $t3, 0x0($t2)
/* 10EC */ lw     $t9, 0x4C($t3)
/* 10F0 */ jalr   $t9
/* 10F4 */ nop
/* 10F8 */ lh     $a1, 0x270($s0)
/* 10FC */ lh     $a2, 0x272($s0)
/* 1100 */ addiu  $t4, $sp, 0x40
/* 1104 */ sw     $t4, 0x10($sp)
/* 1108 */ lw     $t5, 0x260($s0)
/* 110C */ lw     $gp, 0x20($sp)
/* 1110 */ lw     $a0, 0x48($sp)
/* 1114 */ lw     $t6, 0x68($t5)
/* 1118 */ addiu  $a3, $sp, 0x44
/* 111C */ lw     $t7, 0x0($t6)
/* 1120 */ lw     $t9, 0x3C($t7)
/* 1124 */ jalr   $t9
/* 1128 */ nop
/* 112C */ lw     $gp, 0x20($sp)
.L1130:
/* 1130 */ lui    $at, 0x4260
/* 1134 */ mtc1   $at, $f2
/* 1138 */ lwc1   $f4, 0x44($sp)
/* 113C */ lw     $v0, 0x50($sp)
/* 1140 */ add.s  $f6, $f4, $f2
/* 1144 */ lwc1   $f0, 0xC($v0)
/* 1148 */ c.lt.s $f6, $f0
/* 114C */ nop
/* 1150 */ bc1t   .L1170
/* 1154 */ nop
/* 1158 */ sub.s  $f8, $f4, $f2
/* 115C */ lwc1   $f10, 0x40($sp)
/* 1160 */ c.lt.s $f0, $f8
/* 1164 */ nop
/* 1168 */ bc1fl  .L117C
/* 116C */ add.s  $f16, $f10, $f2
.L1170:
/* 1170 */ b      .L11B0
/* 1174 */ addiu  $v0, $zero, 0x1
/* 1178 */ add.s  $f16, $f10, $f2
.L117C:
/* 117C */ lwc1   $f0, 0x14($v0)
/* 1180 */ c.lt.s $f16, $f0
/* 1184 */ nop
/* 1188 */ bc1t   .L11A8
/* 118C */ nop
/* 1190 */ sub.s  $f18, $f10, $f2
/* 1194 */ or     $v0, $zero, $zero
/* 1198 */ c.lt.s $f0, $f18
/* 119C */ nop
/* 11A0 */ bc1f   .L11B0
/* 11A4 */ nop
.L11A8:
/* 11A8 */ b      .L11B0
/* 11AC */ addiu  $v0, $zero, 0x1
.L11B0:
/* 11B0 */ lw     $ra, 0x24($sp)
/* 11B4 */ lw     $s0, 0x1C($sp)
/* 11B8 */ addiu  $sp, $sp, 0x48
/* 11BC */ jr     $ra
/* 11C0 */ nop
/* 11C4 */ nop
/* 11C8 */ nop
/* 11CC */ nop

dll_rodata
ro_0:
    .word 0x47C35000  # 100000f
jtbl_4:
    .gpword .L288
    .gpword .L370
    .gpword .L6CC
    .gpword .LCBC
    .gpword .LF00
    .gpword .LE60
    .gpword .LEF8
ro_20:
    .word 0x3D4CCCCD  # 0.05f
ro_24:
    .word 0x3D4CCCCD  # 0.05f
ro_28:
    .word 0x3D4CCCCD  # 0.05f
ro_2C:
    .word 0x3D4CCCCD  # 0.05f
