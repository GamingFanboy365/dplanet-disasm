# DLL 785 (id 0x8240): WCInvUseObj (objects: WCInvUseObj, WCSunTempleMain, WCSunTempleSwit)
# text 0x810, rodata 0x30, data 0x10, bss 0x0
.include "dll.inc"

dll_header 7, 1, 1
dll_ctor   WCInvUseObj_ctor
dll_dtor   WCInvUseObj_dtor
dll_export WCInvUseObj_setup  # 0
dll_export WCInvUseObj_control  # 1
dll_export WCInvUseObj_update  # 2
dll_export WCInvUseObj_print  # 3
dll_export WCInvUseObj_free  # 4
dll_export WCInvUseObj_getModelFlags  # 5
dll_export WCInvUseObj_getStateSize  # 6
dll_header_end

dll_got
got_import bitTableGet, 0x10
got_import gDLL_gameplay, 0x14
got_import objFindTexture, 0x18
got_import gDLL_hud, 0x1C
got_import gDLL_animseq, 0x20
got_import bitTableSet, 0x24
got_import joyMaskButtons, 0x28
got_import objUpdateDefPoints, 0x2C
got_import objDrawModel, 0x30
got_import trackGetLayer, 0x34
dll_gp_relocs
    .word WCInvUseObj_setup
    .word WCInvUseObj_control
    .word WCInvUseObj_update
    .word WCInvUseObj_print
    .word WCInvUseObj_seqCallback
dll_data_relocs
dll_got_end

dll_text

glabel WCInvUseObj_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel WCInvUseObj_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel WCInvUseObj_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x28
/* 0028 */ sw     $ra, 0x1C($sp)
/* 002C */ sw     $gp, 0x18($sp)
/* 0030 */ sw     $a2, 0x30($sp)
/* 0034 */ or     $a3, $a0, $zero
/* 0038 */ lbu    $t6, 0x18($a1)
/* 003C */ lw     $t2, GOT_text($gp)
/* 0040 */ lw     $t5, 0x50($a3)
/* 0044 */ sll    $t7, $t6, 8
/* 0048 */ sh     $t7, 0x0($a3)
/* 004C */ lbu    $t8, 0x19($a1)
/* 0050 */ addiu  $t2, $t2, %lo(WCInvUseObj_seqCallback)
/* 0054 */ sll    $t9, $t8, 8
/* 0058 */ sh     $t9, 0x2($a3)
/* 005C */ lbu    $t0, 0x1A($a1)
/* 0060 */ sw     $t2, 0xBC($a3)
/* 0064 */ sll    $t1, $t0, 8
/* 0068 */ sh     $t1, 0x4($a3)
/* 006C */ lb     $t3, 0x21($a1)
/* 0070 */ sb     $t3, 0xAD($a3)
/* 0074 */ lb     $t4, 0xAD($a3)
/* 0078 */ lb     $t6, 0x5D($t5)
/* 007C */ slt    $at, $t4, $t6
/* 0080 */ bnez   $at, .L8C
/* 0084 */ nop
/* 0088 */ sb     $zero, 0xAD($a3)
.L8C:
/* 008C */ lw     $t9, GOT_bitTableGet($gp)
/* 0090 */ lw     $v1, 0xB8($a3)
/* 0094 */ lh     $a0, 0x1C($a1)
/* 0098 */ sw     $a3, 0x28($sp)
/* 009C */ sw     $a1, 0x2C($sp)
/* 00A0 */ jalr   $t9
/* 00A4 */ sw     $v1, 0x24($sp)
/* 00A8 */ lw     $gp, 0x18($sp)
/* 00AC */ lw     $v1, 0x24($sp)
/* 00B0 */ lw     $a3, 0x28($sp)
/* 00B4 */ lw     $t7, GOT_gDLL_gameplay($gp)
/* 00B8 */ sb     $v0, 0x0($v1)
/* 00BC */ lb     $a0, 0xAC($a3)
/* 00C0 */ lw     $t7, 0x0($t7)
/* 00C4 */ lw     $t8, 0x0($t7)
/* 00C8 */ lw     $t9, 0x40($t8)  # gDLL_gameplay[15]
/* 00CC */ jalr   $t9
/* 00D0 */ nop
/* 00D4 */ lw     $v1, 0x24($sp)
/* 00D8 */ lw     $a1, 0x2C($sp)
/* 00DC */ lw     $gp, 0x18($sp)
/* 00E0 */ lw     $a3, 0x28($sp)
/* 00E4 */ sb     $v0, 0x1($v1)
/* 00E8 */ lbu    $t0, 0x1B($a1)
/* 00EC */ andi   $t1, $t0, 0x1
/* 00F0 */ beql   $t1, $zero, .L10C
/* 00F4 */ lbu    $t3, 0x0($v1)
/* 00F8 */ lbu    $t2, 0x0($v1)
/* 00FC */ beql   $t2, $zero, .L10C
/* 0100 */ lbu    $t3, 0x0($v1)
/* 0104 */ sb     $zero, 0x36($a3)
/* 0108 */ lbu    $t3, 0x0($v1)
.L10C:
/* 010C */ beql   $t3, $zero, .L13C
/* 0110 */ lw     $ra, 0x1C($sp)
/* 0114 */ lw     $t9, GOT_objFindTexture($gp)
/* 0118 */ or     $a0, $a3, $zero
/* 011C */ or     $a1, $zero, $zero
/* 0120 */ jalr   $t9
/* 0124 */ or     $a2, $zero, $zero
/* 0128 */ beqz   $v0, .L138
/* 012C */ lw     $gp, 0x18($sp)
/* 0130 */ addiu  $t5, $zero, 0x100
/* 0134 */ sw     $t5, 0x0($v0)
.L138:
/* 0138 */ lw     $ra, 0x1C($sp)
.L13C:
/* 013C */ addiu  $sp, $sp, 0x28
/* 0140 */ jr     $ra
/* 0144 */ nop

# export 1
glabel WCInvUseObj_control
/* 0148 */ lui    $gp, 0x0
/* 014C */ ori    $gp, $gp, 0x0
/* 0150 */ nop
/* 0154 */ addiu  $sp, $sp, -0x30
/* 0158 */ sw     $s0, 0x18($sp)
/* 015C */ or     $s0, $a0, $zero
/* 0160 */ sw     $ra, 0x24($sp)
/* 0164 */ sw     $gp, 0x20($sp)
/* 0168 */ sw     $s1, 0x1C($sp)
/* 016C */ lw     $t6, 0xB8($s0)
/* 0170 */ lw     $t9, GOT_bitTableGet($gp)
/* 0174 */ sw     $t6, 0x2C($sp)
/* 0178 */ lw     $s1, 0x4C($s0)
/* 017C */ jalr   $t9
/* 0180 */ lh     $a0, 0x1C($s1)
/* 0184 */ lw     $v1, 0x2C($sp)
/* 0188 */ lw     $gp, 0x20($sp)
/* 018C */ andi   $t7, $v0, 0xFF
/* 0190 */ bnez   $t7, .L48C
/* 0194 */ sb     $v0, 0x0($v1)
/* 0198 */ lw     $t9, GOT_objFindTexture($gp)
/* 019C */ or     $a0, $s0, $zero
/* 01A0 */ or     $a1, $zero, $zero
/* 01A4 */ jalr   $t9
/* 01A8 */ or     $a2, $zero, $zero
/* 01AC */ beqz   $v0, .L1B8
/* 01B0 */ lw     $gp, 0x20($sp)
/* 01B4 */ sw     $zero, 0x0($v0)
.L1B8:
/* 01B8 */ lwc1   $f4, 0x8($s1)
/* 01BC */ lbu    $t8, 0xAF($s0)
/* 01C0 */ addiu  $at, $zero, -0x1
/* 01C4 */ swc1   $f4, 0xC($s0)
/* 01C8 */ lwc1   $f6, 0xC($s1)
/* 01CC */ andi   $t9, $t8, 0xFFF7
/* 01D0 */ swc1   $f6, 0x10($s0)
/* 01D4 */ lwc1   $f8, 0x10($s1)
/* 01D8 */ sb     $t9, 0xAF($s0)
/* 01DC */ swc1   $f8, 0x14($s0)
/* 01E0 */ lh     $a0, 0x22($s1)
/* 01E4 */ beql   $a0, $at, .L23C
/* 01E8 */ lbu    $t8, 0xAF($s0)
/* 01EC */ lw     $t9, GOT_bitTableGet($gp)
/* 01F0 */ jalr   $t9
/* 01F4 */ nop
/* 01F8 */ beqz   $v0, .L210
/* 01FC */ lw     $gp, 0x20($sp)
/* 0200 */ lbu    $t0, 0xAF($s0)
/* 0204 */ andi   $t1, $t0, 0xFFEF
/* 0208 */ b      .L248
/* 020C */ sb     $t1, 0xAF($s0)
.L210:
/* 0210 */ lbu    $t2, 0xAF($s0)
/* 0214 */ ori    $t3, $t2, 0x10
/* 0218 */ sb     $t3, 0xAF($s0)
/* 021C */ lbu    $t4, 0x1B($s1)
/* 0220 */ ori    $t7, $t3, 0x8
/* 0224 */ andi   $t5, $t4, 0x10
/* 0228 */ beql   $t5, $zero, .L24C
/* 022C */ lbu    $t0, 0xAF($s0)
/* 0230 */ b      .L248
/* 0234 */ sb     $t7, 0xAF($s0)
/* 0238 */ lbu    $t8, 0xAF($s0)
.L23C:
/* 023C */ addiu  $at, $zero, -0x11
/* 0240 */ and    $t9, $t8, $at
/* 0244 */ sb     $t9, 0xAF($s0)
.L248:
/* 0248 */ lbu    $t0, 0xAF($s0)
.L24C:
/* 024C */ andi   $t1, $t0, 0x1
/* 0250 */ beql   $t1, $zero, .L53C
/* 0254 */ addiu  $t1, $zero, 0x1
/* 0258 */ lh     $a0, 0x1E($s1)
/* 025C */ addiu  $at, $zero, -0x1
/* 0260 */ beql   $a0, $at, .L28C
/* 0264 */ lb     $a0, 0x20($s1)
/* 0268 */ lw     $t2, GOT_gDLL_hud($gp)
/* 026C */ lw     $t2, 0x0($t2)
/* 0270 */ lw     $t3, 0x0($t2)
/* 0274 */ lw     $t9, 0x20($t3)  # gDLL_hud[7]
/* 0278 */ jalr   $t9
/* 027C */ nop
/* 0280 */ beqz   $v0, .L538
/* 0284 */ lw     $gp, 0x20($sp)
/* 0288 */ lb     $a0, 0x20($s1)
.L28C:
/* 028C */ addiu  $at, $zero, -0x1
/* 0290 */ beql   $a0, $at, .L3E4
/* 0294 */ lbu    $t8, 0x1B($s1)
/* 0298 */ lh     $t4, 0x46($s0)
/* 029C */ addiu  $at, $zero, 0x526
/* 02A0 */ lw     $t5, 0x2C($sp)
/* 02A4 */ bne    $t4, $at, .L3BC
/* 02A8 */ nop
/* 02AC */ lbu    $t6, 0x1($t5)
/* 02B0 */ addiu  $at, $zero, 0x1
/* 02B4 */ bnel   $t6, $at, .L320
/* 02B8 */ lw     $t0, 0x2C($sp)
/* 02BC */ lw     $t9, GOT_bitTableGet($gp)
/* 02C0 */ addiu  $a0, $zero, 0x25A
/* 02C4 */ jalr   $t9
/* 02C8 */ nop
/* 02CC */ bnez   $v0, .L2EC
/* 02D0 */ lw     $gp, 0x20($sp)
/* 02D4 */ lw     $t9, GOT_bitTableGet($gp)
/* 02D8 */ addiu  $a0, $zero, 0x25B
/* 02DC */ jalr   $t9
/* 02E0 */ nop
/* 02E4 */ beqz   $v0, .L31C
/* 02E8 */ lw     $gp, 0x20($sp)
.L2EC:
/* 02EC */ lw     $t7, GOT_gDLL_animseq($gp)
/* 02F0 */ lb     $a0, 0x20($s1)
/* 02F4 */ or     $a1, $s0, $zero
/* 02F8 */ lw     $t7, 0x0($t7)
/* 02FC */ addiu  $a2, $zero, -0x1
/* 0300 */ addiu  $a0, $a0, 0x2
/* 0304 */ lw     $t8, 0x0($t7)
/* 0308 */ lw     $t9, 0x48($t8)  # gDLL_animseq[17]
/* 030C */ jalr   $t9
/* 0310 */ nop
/* 0314 */ b      .L3E0
/* 0318 */ lw     $gp, 0x20($sp)
.L31C:
/* 031C */ lw     $t0, 0x2C($sp)
.L320:
/* 0320 */ addiu  $at, $zero, 0x2
/* 0324 */ lbu    $t1, 0x1($t0)
/* 0328 */ bne    $t1, $at, .L390
/* 032C */ nop
/* 0330 */ lw     $t9, GOT_bitTableGet($gp)
/* 0334 */ addiu  $a0, $zero, 0x202
/* 0338 */ jalr   $t9
/* 033C */ nop
/* 0340 */ bnez   $v0, .L360
/* 0344 */ lw     $gp, 0x20($sp)
/* 0348 */ lw     $t9, GOT_bitTableGet($gp)
/* 034C */ addiu  $a0, $zero, 0x243
/* 0350 */ jalr   $t9
/* 0354 */ nop
/* 0358 */ beqz   $v0, .L390
/* 035C */ lw     $gp, 0x20($sp)
.L360:
/* 0360 */ lw     $t2, GOT_gDLL_animseq($gp)
/* 0364 */ lb     $a0, 0x20($s1)
/* 0368 */ or     $a1, $s0, $zero
/* 036C */ lw     $t2, 0x0($t2)
/* 0370 */ addiu  $a2, $zero, -0x1
/* 0374 */ addiu  $a0, $a0, 0x2
/* 0378 */ lw     $t3, 0x0($t2)
/* 037C */ lw     $t9, 0x48($t3)  # gDLL_animseq[17]
/* 0380 */ jalr   $t9
/* 0384 */ nop
/* 0388 */ b      .L3E0
/* 038C */ lw     $gp, 0x20($sp)
.L390:
/* 0390 */ lw     $t4, GOT_gDLL_animseq($gp)
/* 0394 */ lb     $a0, 0x20($s1)
/* 0398 */ or     $a1, $s0, $zero
/* 039C */ lw     $t4, 0x0($t4)
/* 03A0 */ addiu  $a2, $zero, -0x1
/* 03A4 */ lw     $t5, 0x0($t4)
/* 03A8 */ lw     $t9, 0x48($t5)  # gDLL_animseq[17]
/* 03AC */ jalr   $t9
/* 03B0 */ nop
/* 03B4 */ b      .L3E0
/* 03B8 */ lw     $gp, 0x20($sp)
.L3BC:
/* 03BC */ lw     $t6, GOT_gDLL_animseq($gp)
/* 03C0 */ or     $a1, $s0, $zero
/* 03C4 */ addiu  $a2, $zero, -0x1
/* 03C8 */ lw     $t6, 0x0($t6)
/* 03CC */ lw     $t7, 0x0($t6)
/* 03D0 */ lw     $t9, 0x48($t7)  # gDLL_animseq[17]
/* 03D4 */ jalr   $t9
/* 03D8 */ nop
/* 03DC */ lw     $gp, 0x20($sp)
.L3E0:
/* 03E0 */ lbu    $t8, 0x1B($s1)
.L3E4:
/* 03E4 */ andi   $t0, $t8, 0x4
/* 03E8 */ bnel   $t0, $zero, .L434
/* 03EC */ lbu    $t2, 0x1B($s1)
/* 03F0 */ lw     $t9, GOT_bitTableSet($gp)
/* 03F4 */ lh     $a0, 0x1C($s1)
/* 03F8 */ addiu  $a1, $zero, 0x1
/* 03FC */ jalr   $t9
/* 0400 */ nop
/* 0404 */ lw     $gp, 0x20($sp)
/* 0408 */ or     $a0, $s0, $zero
/* 040C */ or     $a1, $zero, $zero
/* 0410 */ lw     $t9, GOT_objFindTexture($gp)
/* 0414 */ or     $a2, $zero, $zero
/* 0418 */ jalr   $t9
/* 041C */ nop
/* 0420 */ beqz   $v0, .L430
/* 0424 */ lw     $gp, 0x20($sp)
/* 0428 */ addiu  $t1, $zero, 0x100
/* 042C */ sw     $t1, 0x0($v0)
.L430:
/* 0430 */ lbu    $t2, 0x1B($s1)
.L434:
/* 0434 */ lw     $t5, 0x2C($sp)
/* 0438 */ addiu  $t6, $zero, 0x1
/* 043C */ andi   $t3, $t2, 0x8
/* 0440 */ beql   $t3, $zero, .L468
/* 0444 */ addiu  $t4, $zero, 0x1
/* 0448 */ lw     $t9, GOT_bitTableSet($gp)
/* 044C */ lh     $a0, 0x22($s1)
/* 0450 */ or     $a1, $zero, $zero
/* 0454 */ jalr   $t9
/* 0458 */ nop
/* 045C */ b      .L470
/* 0460 */ lw     $gp, 0x20($sp)
/* 0464 */ addiu  $t4, $zero, 0x1
.L468:
/* 0468 */ sb     $t4, 0x0($t5)
/* 046C */ sw     $t6, 0xDC($s0)
.L470:
/* 0470 */ lw     $t9, GOT_joyMaskButtons($gp)
/* 0474 */ or     $a0, $zero, $zero
/* 0478 */ ori    $a1, $zero, 0x8000
/* 047C */ jalr   $t9
/* 0480 */ nop
/* 0484 */ b      .L538
/* 0488 */ lw     $gp, 0x20($sp)
.L48C:
/* 048C */ lw     $t7, 0xDC($s0)
/* 0490 */ bnel   $t7, $zero, .L530
/* 0494 */ lbu    $t8, 0xAF($s0)
/* 0498 */ lb     $t9, 0x20($s1)
/* 049C */ addiu  $at, $zero, -0x1
/* 04A0 */ beql   $t9, $at, .L530
/* 04A4 */ lbu    $t8, 0xAF($s0)
/* 04A8 */ lh     $a1, 0x24($s1)
/* 04AC */ beql   $a1, $zero, .L530
/* 04B0 */ lbu    $t8, 0xAF($s0)
/* 04B4 */ lw     $t8, GOT_gDLL_animseq($gp)
/* 04B8 */ or     $a0, $s0, $zero
/* 04BC */ lw     $t8, 0x0($t8)
/* 04C0 */ lw     $t0, 0x0($t8)
/* 04C4 */ lw     $t9, 0x54($t0)  # gDLL_animseq[20]
/* 04C8 */ jalr   $t9
/* 04CC */ nop
/* 04D0 */ lbu    $v0, 0x1B($s1)
/* 04D4 */ lw     $gp, 0x20($sp)
/* 04D8 */ addiu  $a2, $zero, 0x1
/* 04DC */ andi   $t1, $v0, 0x20
/* 04E0 */ beqz   $t1, .L4EC
/* 04E4 */ andi   $t2, $v0, 0x40
/* 04E8 */ addiu  $a2, $zero, 0x3
.L4EC:
/* 04EC */ beqz   $t2, .L4FC
/* 04F0 */ andi   $t4, $v0, 0x80
/* 04F4 */ ori    $t3, $a2, 0x3
/* 04F8 */ or     $a2, $t3, $zero
.L4FC:
/* 04FC */ beqz   $t4, .L508
/* 0500 */ ori    $t5, $a2, 0x4
/* 0504 */ or     $a2, $t5, $zero
.L508:
/* 0508 */ lw     $t6, GOT_gDLL_animseq($gp)
/* 050C */ lb     $a0, 0x20($s1)
/* 0510 */ or     $a1, $s0, $zero
/* 0514 */ lw     $t6, 0x0($t6)
/* 0518 */ lw     $t7, 0x0($t6)
/* 051C */ lw     $t9, 0x48($t7)  # gDLL_animseq[17]
/* 0520 */ jalr   $t9
/* 0524 */ nop
/* 0528 */ lw     $gp, 0x20($sp)
/* 052C */ lbu    $t8, 0xAF($s0)
.L530:
/* 0530 */ ori    $t0, $t8, 0x8
/* 0534 */ sb     $t0, 0xAF($s0)
.L538:
/* 0538 */ addiu  $t1, $zero, 0x1
.L53C:
/* 053C */ sw     $t1, 0xDC($s0)
/* 0540 */ lw     $ra, 0x24($sp)
/* 0544 */ lw     $s0, 0x18($sp)
/* 0548 */ lw     $s1, 0x1C($sp)
/* 054C */ jr     $ra
/* 0550 */ addiu  $sp, $sp, 0x30

# export 2
glabel WCInvUseObj_update
/* 0554 */ lui    $gp, 0x0
/* 0558 */ ori    $gp, $gp, 0x0
/* 055C */ nop
/* 0560 */ addiu  $sp, $sp, -0x20
/* 0564 */ sw     $ra, 0x1C($sp)
/* 0568 */ sw     $gp, 0x18($sp)
/* 056C */ lw     $t6, 0x50($a0)
/* 0570 */ lw     $t7, 0x44($t6)
/* 0574 */ andi   $t8, $t7, 0x1
/* 0578 */ beql   $t8, $zero, .L5A0
/* 057C */ lw     $ra, 0x1C($sp)
/* 0580 */ lw     $t9, 0x74($a0)
/* 0584 */ beql   $t9, $zero, .L5A0
/* 0588 */ lw     $ra, 0x1C($sp)
/* 058C */ lw     $t9, GOT_objUpdateDefPoints($gp)
/* 0590 */ jalr   $t9
/* 0594 */ nop
/* 0598 */ lw     $gp, 0x18($sp)
/* 059C */ lw     $ra, 0x1C($sp)
.L5A0:
/* 05A0 */ addiu  $sp, $sp, 0x20
/* 05A4 */ jr     $ra
/* 05A8 */ nop

# export 3
glabel WCInvUseObj_print
/* 05AC */ lui    $gp, 0x0
/* 05B0 */ ori    $gp, $gp, 0x0
/* 05B4 */ nop
/* 05B8 */ addiu  $sp, $sp, -0x28
/* 05BC */ sw     $ra, 0x24($sp)
/* 05C0 */ sw     $gp, 0x20($sp)
/* 05C4 */ lb     $t6, 0x3F($sp)
/* 05C8 */ lw     $t7, 0x38($sp)
/* 05CC */ lui    $at, 0x3F80
/* 05D0 */ beql   $t6, $zero, .L5F4
/* 05D4 */ lw     $ra, 0x24($sp)
/* 05D8 */ lw     $t9, GOT_objDrawModel($gp)
/* 05DC */ mtc1   $at, $f18
/* 05E0 */ sw     $t7, 0x10($sp)
/* 05E4 */ jalr   $t9
/* 05E8 */ swc1   $f18, 0x14($sp)
/* 05EC */ lw     $gp, 0x20($sp)
/* 05F0 */ lw     $ra, 0x24($sp)
.L5F4:
/* 05F4 */ addiu  $sp, $sp, 0x28
/* 05F8 */ jr     $ra
/* 05FC */ nop

# export 4
glabel WCInvUseObj_free
/* 0600 */ sw     $a0, 0x0($sp)
/* 0604 */ sw     $a1, 0x4($sp)
/* 0608 */ jr     $ra
/* 060C */ nop

# export 5
glabel WCInvUseObj_getModelFlags
/* 0610 */ sw     $a0, 0x0($sp)
/* 0614 */ or     $v0, $zero, $zero
/* 0618 */ jr     $ra
/* 061C */ nop

# export 6
glabel WCInvUseObj_getStateSize
/* 0620 */ sw     $a0, 0x0($sp)
/* 0624 */ sw     $a1, 0x4($sp)
/* 0628 */ addiu  $v0, $zero, 0x2
/* 062C */ jr     $ra
/* 0630 */ nop

# 1 sets its bit and texture, 2 jumps in the sequence, 3 sets the restart point
glabel WCInvUseObj_seqCallback
/* 0634 */ lui    $gp, 0x0
/* 0638 */ ori    $gp, $gp, 0x0
/* 063C */ nop
/* 0640 */ addiu  $sp, $sp, -0x68
/* 0644 */ sw     $s4, 0x24($sp)
/* 0648 */ sw     $s0, 0x14($sp)
/* 064C */ or     $s0, $a2, $zero
/* 0650 */ or     $s4, $a0, $zero
/* 0654 */ sw     $ra, 0x3C($sp)
/* 0658 */ sw     $fp, 0x38($sp)
/* 065C */ sw     $gp, 0x34($sp)
/* 0660 */ sw     $s7, 0x30($sp)
/* 0664 */ sw     $s6, 0x2C($sp)
/* 0668 */ sw     $s5, 0x28($sp)
/* 066C */ sw     $s3, 0x20($sp)
/* 0670 */ sw     $s2, 0x1C($sp)
/* 0674 */ sw     $s1, 0x18($sp)
/* 0678 */ sw     $a1, 0x6C($sp)
/* 067C */ sw     $a3, 0x74($sp)
/* 0680 */ lw     $t7, GOT_data($gp)
/* 0684 */ lw     $s2, 0x4C($s4)
/* 0688 */ addiu  $t6, $sp, 0x50
/* 068C */ addiu  $t7, $t7, %lo(data_0)
/* 0690 */ lw     $at, 0x0($t7)
/* 0694 */ lw     $t0, 0x4($t7)
/* 0698 */ or     $s1, $s0, $zero
/* 069C */ sw     $at, 0x0($t6)
/* 06A0 */ lw     $at, 0x8($t7)
/* 06A4 */ sw     $t0, 0x4($t6)
/* 06A8 */ addiu  $s7, $zero, 0x100
/* 06AC */ sw     $at, 0x8($t6)
/* 06B0 */ lbu    $t1, 0xAF($s4)
/* 06B4 */ addiu  $s6, $zero, 0x3
/* 06B8 */ addiu  $s5, $zero, 0x2
/* 06BC */ ori    $t2, $t1, 0x8
/* 06C0 */ sb     $t2, 0xAF($s4)
/* 06C4 */ lbu    $v1, 0x98($s0)
/* 06C8 */ addiu  $s3, $zero, 0x1
/* 06CC */ blezl  $v1, .L7E0
/* 06D0 */ or     $v0, $zero, $zero
/* 06D4 */ lw     $fp, GOT_gDLL_gameplay($gp)
/* 06D8 */ lbu    $v0, 0x8E($s1)
.L6DC:
/* 06DC */ beql   $v0, $s3, .L6F8
/* 06E0 */ lbu    $t3, 0x1B($s2)
/* 06E4 */ beql   $v0, $s5, .L750
/* 06E8 */ lh     $a1, 0x24($s2)
/* 06EC */ beql   $v0, $s6, .L788
/* 06F0 */ lb     $t8, 0xAD($s4)
/* 06F4 */ lbu    $t3, 0x1B($s2)
.L6F8:
/* 06F8 */ andi   $t4, $t3, 0x4
/* 06FC */ beql   $t4, $zero, .L744
/* 0700 */ lbu    $v1, 0x98($s0)
/* 0704 */ lw     $t9, GOT_bitTableSet($gp)
/* 0708 */ lh     $a0, 0x1C($s2)
/* 070C */ addiu  $a1, $zero, 0x1
/* 0710 */ jalr   $t9
/* 0714 */ nop
/* 0718 */ lw     $gp, 0x34($sp)
/* 071C */ or     $a0, $s4, $zero
/* 0720 */ or     $a1, $zero, $zero
/* 0724 */ lw     $t9, GOT_objFindTexture($gp)
/* 0728 */ or     $a2, $zero, $zero
/* 072C */ jalr   $t9
/* 0730 */ nop
/* 0734 */ beqz   $v0, .L740
/* 0738 */ lw     $gp, 0x34($sp)
/* 073C */ sw     $s7, 0x0($v0)
.L740:
/* 0740 */ lbu    $v1, 0x98($s0)
.L744:
/* 0744 */ b      .L7CC
/* 0748 */ addu   $v0, $v1, $s0
/* 074C */ lh     $a1, 0x24($s2)
.L750:
/* 0750 */ beqz   $a1, .L77C
/* 0754 */ nop
/* 0758 */ lw     $t5, GOT_gDLL_animseq($gp)
/* 075C */ or     $a0, $s0, $zero
/* 0760 */ lw     $t5, 0x0($t5)
/* 0764 */ lw     $t9, 0x0($t5)
/* 0768 */ lw     $t9, 0x58($t9)  # gDLL_animseq[21]
/* 076C */ jalr   $t9
/* 0770 */ nop
/* 0774 */ lw     $gp, 0x34($sp)
/* 0778 */ lbu    $v1, 0x98($s0)
.L77C:
/* 077C */ b      .L7CC
/* 0780 */ addu   $v0, $v1, $s0
/* 0784 */ lb     $t8, 0xAD($s4)
.L788:
/* 0788 */ bnel   $s3, $t8, .L7CC
/* 078C */ addu   $v0, $v1, $s0
/* 0790 */ lw     $t9, GOT_trackGetLayer($gp)
/* 0794 */ jalr   $t9
/* 0798 */ nop
/* 079C */ lw     $t6, 0x0($fp)
/* 07A0 */ lw     $gp, 0x34($sp)
/* 07A4 */ addiu  $a0, $sp, 0x50
/* 07A8 */ lw     $t7, 0x0($t6)
/* 07AC */ addiu  $a1, $zero, -0x4000
/* 07B0 */ or     $a2, $v0, $zero
/* 07B4 */ lw     $t9, 0x24($t7)  # gDLL_gameplay[8]
/* 07B8 */ jalr   $t9
/* 07BC */ nop
/* 07C0 */ lw     $gp, 0x34($sp)
/* 07C4 */ lbu    $v1, 0x98($s0)
/* 07C8 */ addu   $v0, $v1, $s0
.L7CC:
/* 07CC */ addiu  $s1, $s1, 0x1
/* 07D0 */ sltu   $at, $s1, $v0
/* 07D4 */ bnel   $at, $zero, .L6DC
/* 07D8 */ lbu    $v0, 0x8E($s1)
/* 07DC */ or     $v0, $zero, $zero
.L7E0:
/* 07E0 */ lw     $ra, 0x3C($sp)
/* 07E4 */ lw     $s0, 0x14($sp)
/* 07E8 */ lw     $s1, 0x18($sp)
/* 07EC */ lw     $s2, 0x1C($sp)
/* 07F0 */ lw     $s3, 0x20($sp)
/* 07F4 */ lw     $s4, 0x24($sp)
/* 07F8 */ lw     $s5, 0x28($sp)
/* 07FC */ lw     $s6, 0x2C($sp)
/* 0800 */ lw     $s7, 0x30($sp)
/* 0804 */ lw     $fp, 0x38($sp)
/* 0808 */ jr     $ra
/* 080C */ addiu  $sp, $sp, 0x68

dll_rodata
ro_0:
    .asciz "USEOBJ.c: modelno out of range romdefno=%d\n"
    .balign 4
    .word 0x00000000

dll_data
data_0:
    .word 0xC5C570CD
    .word 0xC49A0000  # -1232f
    .word 0xC5B7E000  # -5884f
    .word 0x00000000
