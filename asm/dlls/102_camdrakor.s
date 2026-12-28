# DLL 102 (id 0x66): camdrakor (keeps BossDrakor and the BossDrakorFlatRock in view; BossDrakorLevel asks for it)
# text 0x670, rodata 0x0, data 0x0, bss 0x10
.include "dll.inc"

dll_header 4, 1, 0
dll_ctor   camdrakor_ctor
dll_dtor   camdrakor_dtor
dll_export camdrakorStart  # 0
dll_export camdrakorUpdate  # 1
dll_export camdrakorEnd  # 2
dll_export camdrakorEmptySetValues  # 3
dll_header_end

dll_got
got_import mmAlloc, 0x10
got_import bzero, 0x14
got_import gDLL_camcontrol, 0x18
got_import objGetList, 0x1C
got_import objGetPlayer, 0x20
got_import sqrtf, 0x24
got_import arctan2f, 0x28
got_import D_8008C958, 0x2C
got_import mmFree, 0x30
dll_gp_relocs
    .word camdrakorStart
    .word camdrakorUpdate
    .word camdrakorEnd
dll_data_relocs
dll_got_end

dll_text

glabel camdrakor_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel camdrakor_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# Takes a start view and keeps it.
# export 0
glabel camdrakorStart
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x20
/* 0028 */ sw     $s0, 0x14($sp)
/* 002C */ or     $s0, $a2, $zero
/* 0030 */ sw     $ra, 0x1C($sp)
/* 0034 */ sw     $gp, 0x18($sp)
/* 0038 */ sw     $a1, 0x24($sp)
/* 003C */ or     $a3, $a0, $zero
/* 0040 */ lw     $t9, GOT_mmAlloc($gp)
/* 0044 */ addiu  $a0, $zero, 0x28
/* 0048 */ addiu  $a1, $zero, 0xF
/* 004C */ or     $a2, $zero, $zero
/* 0050 */ jalr   $t9
/* 0054 */ sw     $a3, 0x20($sp)
/* 0058 */ lw     $gp, 0x18($sp)
/* 005C */ or     $a0, $v0, $zero
/* 0060 */ addiu  $a1, $zero, 0x28
/* 0064 */ lw     $v1, GOT_bss($gp)
/* 0068 */ addiu  $v1, $v1, %lo(bss_0)
/* 006C */ sw     $v0, 0x0($v1)
/* 0070 */ lw     $t9, GOT_bzero($gp)
/* 0074 */ jalr   $t9
/* 0078 */ nop
/* 007C */ lw     $gp, 0x18($sp)
/* 0080 */ lui    $at, 0x4270
/* 0084 */ mtc1   $at, $f4
/* 0088 */ lw     $v1, GOT_bss($gp)
/* 008C */ lw     $a3, 0x20($sp)
/* 0090 */ addiu  $v1, $v1, %lo(bss_0)
/* 0094 */ lw     $t6, 0x0($v1)
/* 0098 */ swc1   $f4, 0x10($t6)
/* 009C */ lw     $t7, 0x0($v1)
/* 00A0 */ beqz   $s0, .LE0
/* 00A4 */ sb     $zero, 0xC($t7)
/* 00A8 */ lwc1   $f6, 0x18($s0)
/* 00AC */ swc1   $f6, 0xC($a3)
/* 00B0 */ lwc1   $f8, 0x1C($s0)
/* 00B4 */ swc1   $f8, 0x10($a3)
/* 00B8 */ lwc1   $f10, 0x20($s0)
/* 00BC */ swc1   $f10, 0x14($a3)
/* 00C0 */ lh     $t8, 0x0($s0)
/* 00C4 */ sh     $t8, 0x0($a3)
/* 00C8 */ lh     $t9, 0x2($s0)
/* 00CC */ sh     $t9, 0x2($a3)
/* 00D0 */ lh     $t0, 0x4($s0)
/* 00D4 */ sh     $t0, 0x4($a3)
/* 00D8 */ lwc1   $f16, 0xB0($s0)
/* 00DC */ swc1   $f16, 0xB0($a3)
.LE0:
/* 00E0 */ lwc1   $f18, 0xC($a3)
/* 00E4 */ lw     $t1, 0x0($v1)
/* 00E8 */ swc1   $f18, 0x14($t1)
/* 00EC */ lw     $t2, 0x0($v1)
/* 00F0 */ lwc1   $f4, 0x10($a3)
/* 00F4 */ swc1   $f4, 0x18($t2)
/* 00F8 */ lw     $t3, 0x0($v1)
/* 00FC */ lwc1   $f6, 0x14($a3)
/* 0100 */ swc1   $f6, 0x1C($t3)
/* 0104 */ lw     $t5, 0x0($v1)
/* 0108 */ lh     $t4, 0x0($a3)
/* 010C */ sh     $t4, 0x20($t5)
/* 0110 */ lw     $t7, 0x0($v1)
/* 0114 */ lh     $t6, 0x2($a3)
/* 0118 */ sh     $t6, 0x22($t7)
/* 011C */ lw     $t9, 0x0($v1)
/* 0120 */ lh     $t8, 0x4($a3)
/* 0124 */ sh     $t8, 0x24($t9)
/* 0128 */ lw     $ra, 0x1C($sp)
/* 012C */ lw     $s0, 0x14($sp)
/* 0130 */ jr     $ra
/* 0134 */ addiu  $sp, $sp, 0x20

# Per frame: view along the line between objects 0x2AB and 0x4DC.
# export 1
glabel camdrakorUpdate
/* 0138 */ lui    $gp, 0x0
/* 013C */ ori    $gp, $gp, 0x0
/* 0140 */ nop
/* 0144 */ addiu  $sp, $sp, -0x80
/* 0148 */ sw     $s0, 0x28($sp)
/* 014C */ lw     $s0, GOT_bss($gp)
/* 0150 */ sw     $s1, 0x2C($sp)
/* 0154 */ or     $s1, $a0, $zero
/* 0158 */ sw     $ra, 0x34($sp)
/* 015C */ sw     $gp, 0x30($sp)
/* 0160 */ addiu  $s0, $s0, %lo(bss_0)
/* 0164 */ lw     $v1, 0x0($s0)
/* 0168 */ lbu    $t6, 0xD($v1)
/* 016C */ beql   $t6, $zero, .L1B8
/* 0170 */ lw     $t0, 0x4($v1)
/* 0174 */ lw     $t8, GOT_gDLL_camcontrol($gp)
/* 0178 */ addiu  $t7, $zero, 0xFF
/* 017C */ sw     $t7, 0x18($sp)
/* 0180 */ lw     $t8, 0x0($t8)
/* 0184 */ sw     $zero, 0x10($sp)
/* 0188 */ sw     $zero, 0x14($sp)
/* 018C */ lw     $t9, 0x0($t8)
/* 0190 */ addiu  $a0, $zero, 0x54
/* 0194 */ or     $a1, $zero, $zero
/* 0198 */ lw     $t9, 0x1C($t9)  # gDLL_camcontrol[6]
/* 019C */ addiu  $a2, $zero, 0x1
/* 01A0 */ or     $a3, $zero, $zero
/* 01A4 */ jalr   $t9
/* 01A8 */ nop
/* 01AC */ b      .L608
/* 01B0 */ lw     $gp, 0x30($sp)
/* 01B4 */ lw     $t0, 0x4($v1)
.L1B8:
/* 01B8 */ bnel   $t0, $zero, .L244
/* 01BC */ lw     $v1, 0x0($s0)
/* 01C0 */ lw     $t9, GOT_objGetList($gp)
/* 01C4 */ addiu  $a0, $sp, 0x78
/* 01C8 */ addiu  $a1, $sp, 0x74
/* 01CC */ jalr   $t9
/* 01D0 */ nop
/* 01D4 */ lw     $v1, 0x78($sp)
/* 01D8 */ lw     $t1, 0x74($sp)
/* 01DC */ lw     $gp, 0x30($sp)
/* 01E0 */ addiu  $a2, $zero, 0x4DC
/* 01E4 */ slt    $at, $v1, $t1
/* 01E8 */ beqz   $at, .L240
/* 01EC */ addiu  $a1, $zero, 0x2AB
.L1F0:
/* 01F0 */ lw     $t2, 0x78($sp)
/* 01F4 */ sll    $t3, $t2, 2
/* 01F8 */ addu   $t4, $v0, $t3
/* 01FC */ lw     $v1, 0x0($t4)
/* 0200 */ lh     $a0, 0x46($v1)
/* 0204 */ bne    $a1, $a0, .L218
/* 0208 */ nop
/* 020C */ lw     $t5, 0x0($s0)
/* 0210 */ b      .L228
/* 0214 */ sw     $v1, 0x4($t5)
.L218:
/* 0218 */ bnel   $a2, $a0, .L22C
/* 021C */ lw     $v1, 0x78($sp)
/* 0220 */ lw     $t6, 0x0($s0)
/* 0224 */ sw     $v1, 0x0($t6)
.L228:
/* 0228 */ lw     $v1, 0x78($sp)
.L22C:
/* 022C */ lw     $t7, 0x74($sp)
/* 0230 */ addiu  $v1, $v1, 0x1
/* 0234 */ slt    $at, $v1, $t7
/* 0238 */ bnez   $at, .L1F0
/* 023C */ sw     $v1, 0x78($sp)
.L240:
/* 0240 */ lw     $v1, 0x0($s0)
.L244:
/* 0244 */ lw     $t8, 0x8($v1)
/* 0248 */ bnel   $t8, $zero, .L270
/* 024C */ lw     $v0, 0x4($v1)
/* 0250 */ lw     $t9, GOT_objGetPlayer($gp)
/* 0254 */ jalr   $t9
/* 0258 */ nop
/* 025C */ lw     $t9, 0x0($s0)
/* 0260 */ lw     $gp, 0x30($sp)
/* 0264 */ sw     $v0, 0x8($t9)
/* 0268 */ lw     $v1, 0x0($s0)
/* 026C */ lw     $v0, 0x4($v1)
.L270:
/* 0270 */ lw     $a0, 0x0($v1)
/* 0274 */ lw     $t9, GOT_sqrtf($gp)
/* 0278 */ lwc1   $f4, 0x18($v0)
/* 027C */ lwc1   $f6, 0x18($a0)
/* 0280 */ lwc1   $f8, 0x1C($v0)
/* 0284 */ lwc1   $f10, 0x1C($a0)
/* 0288 */ sub.s  $f0, $f4, $f6
/* 028C */ lwc1   $f4, 0x20($v0)
/* 0290 */ lwc1   $f6, 0x20($a0)
/* 0294 */ sub.s  $f2, $f8, $f10
/* 0298 */ mul.s  $f16, $f0, $f0
/* 029C */ swc1   $f0, 0x70($sp)
/* 02A0 */ sub.s  $f14, $f4, $f6
/* 02A4 */ swc1   $f2, 0x6C($sp)
/* 02A8 */ mul.s  $f18, $f14, $f14
/* 02AC */ swc1   $f14, 0x68($sp)
/* 02B0 */ swc1   $f16, 0x3C($sp)
/* 02B4 */ mul.s  $f8, $f2, $f2
/* 02B8 */ swc1   $f18, 0x38($sp)
/* 02BC */ add.s  $f10, $f16, $f8
/* 02C0 */ jalr   $t9
/* 02C4 */ add.s  $f12, $f10, $f18
/* 02C8 */ lwc1   $f4, 0x70($sp)
/* 02CC */ lwc1   $f6, 0x68($sp)
/* 02D0 */ lui    $at, 0x430C
/* 02D4 */ div.s  $f2, $f4, $f0
/* 02D8 */ mtc1   $at, $f10
/* 02DC */ lw     $v1, 0x0($s0)
/* 02E0 */ swc1   $f0, 0x5C($sp)
/* 02E4 */ lw     $gp, 0x30($sp)
/* 02E8 */ lw     $t9, GOT_sqrtf($gp)
/* 02EC */ div.s  $f14, $f6, $f0
/* 02F0 */ swc1   $f2, 0x64($sp)
/* 02F4 */ mul.s  $f4, $f2, $f10
/* 02F8 */ swc1   $f14, 0x60($sp)
/* 02FC */ lw     $a0, 0x0($v1)
/* 0300 */ lw     $v0, 0x8($v1)
/* 0304 */ lwc1   $f8, 0x18($a0)
/* 0308 */ lwc1   $f10, 0x18($v0)
/* 030C */ sub.s  $f6, $f8, $f4
/* 0310 */ mtc1   $at, $f4
/* 0314 */ lwc1   $f8, 0x20($a0)
/* 0318 */ sub.s  $f16, $f6, $f10
/* 031C */ mul.s  $f6, $f14, $f4
/* 0320 */ lwc1   $f4, 0x20($v0)
/* 0324 */ sub.s  $f10, $f8, $f6
/* 0328 */ mul.s  $f8, $f16, $f16
/* 032C */ sub.s  $f18, $f10, $f4
/* 0330 */ mul.s  $f6, $f18, $f18
/* 0334 */ jalr   $t9
/* 0338 */ add.s  $f12, $f8, $f6
/* 033C */ lui    $at, 0x4348
/* 0340 */ mtc1   $at, $f18
/* 0344 */ lui    $at, 0x428C
/* 0348 */ mtc1   $at, $f4
/* 034C */ sub.s  $f10, $f18, $f0
/* 0350 */ lui    $at, 0x4234
/* 0354 */ mtc1   $at, $f6
/* 0358 */ lui    $at, 0xC1F0
/* 035C */ div.s  $f2, $f10, $f18
/* 0360 */ lw     $gp, 0x30($sp)
/* 0364 */ mul.s  $f8, $f2, $f4
/* 0368 */ mtc1   $at, $f4
/* 036C */ lui    $at, 0x43AF
/* 0370 */ add.s  $f10, $f8, $f6
/* 0374 */ mtc1   $at, $f8
/* 0378 */ lui    $at, 0x41A0
/* 037C */ mul.s  $f6, $f2, $f8
/* 0380 */ swc1   $f10, 0xB0($s1)
/* 0384 */ lwc1   $f8, 0x64($sp)
/* 0388 */ lw     $t0, 0x0($s0)
/* 038C */ lw     $t1, 0x0($t0)
/* 0390 */ add.s  $f16, $f4, $f6
/* 0394 */ lwc1   $f10, 0xC($t1)
/* 0398 */ mul.s  $f4, $f8, $f16
/* 039C */ sub.s  $f6, $f10, $f4
/* 03A0 */ mtc1   $at, $f10
/* 03A4 */ lui    $at, 0x4270
/* 03A8 */ swc1   $f6, 0xC($s1)
/* 03AC */ lw     $t2, 0x0($s0)
/* 03B0 */ mtc1   $at, $f6
/* 03B4 */ lw     $t3, 0x0($t2)
/* 03B8 */ lwc1   $f8, 0x10($t3)
/* 03BC */ add.s  $f4, $f8, $f10
/* 03C0 */ mul.s  $f8, $f2, $f6
/* 03C4 */ add.s  $f10, $f4, $f8
/* 03C8 */ swc1   $f10, 0x10($s1)
/* 03CC */ lwc1   $f4, 0x60($sp)
/* 03D0 */ lw     $t4, 0x0($s0)
/* 03D4 */ mul.s  $f8, $f4, $f16
/* 03D8 */ lw     $t5, 0x0($t4)
/* 03DC */ lwc1   $f6, 0x14($t5)
/* 03E0 */ sub.s  $f10, $f6, $f8
/* 03E4 */ swc1   $f10, 0x14($s1)
/* 03E8 */ lw     $t9, GOT_arctan2f($gp)
/* 03EC */ lwc1   $f14, 0x68($sp)
/* 03F0 */ lwc1   $f12, 0x70($sp)
/* 03F4 */ jalr   $t9
/* 03F8 */ nop
/* 03FC */ lw     $gp, 0x30($sp)
/* 0400 */ negu   $t6, $v0
/* 0404 */ sh     $t6, 0x0($s1)
/* 0408 */ lw     $t9, GOT_sqrtf($gp)
/* 040C */ lwc1   $f6, 0x38($sp)
/* 0410 */ lwc1   $f4, 0x3C($sp)
/* 0414 */ jalr   $t9
/* 0418 */ add.s  $f12, $f4, $f6
/* 041C */ lui    $at, 0x43C8
/* 0420 */ mtc1   $at, $f10
/* 0424 */ lwc1   $f8, 0x5C($sp)
/* 0428 */ lui    $at, 0x42C8
/* 042C */ mtc1   $at, $f6
/* 0430 */ div.s  $f4, $f8, $f10
/* 0434 */ lw     $gp, 0x30($sp)
/* 0438 */ lwc1   $f10, 0x6C($sp)
/* 043C */ mov.s  $f14, $f0
/* 0440 */ lw     $t9, GOT_arctan2f($gp)
/* 0444 */ mul.s  $f8, $f4, $f6
/* 0448 */ jalr   $t9
/* 044C */ sub.s  $f12, $f10, $f8
/* 0450 */ lw     $gp, 0x30($sp)
/* 0454 */ negu   $t7, $v0
/* 0458 */ sh     $t7, 0x2($s1)
/* 045C */ lw     $v1, 0x0($s0)
/* 0460 */ lui    $at, 0x4270
/* 0464 */ lbu    $t8, 0xC($v1)
/* 0468 */ bnel   $t8, $zero, .L60C
/* 046C */ lw     $ra, 0x34($sp)
/* 0470 */ lwc1   $f4, 0x10($v1)
/* 0474 */ mtc1   $at, $f6
/* 0478 */ lwc1   $f0, 0xC($s1)
/* 047C */ lwc1   $f10, 0x14($v1)
/* 0480 */ div.s  $f14, $f4, $f6
/* 0484 */ lwc1   $f2, 0x10($s1)
/* 0488 */ lwc1   $f12, 0x14($s1)
/* 048C */ lh     $a0, 0x0($s1)
/* 0490 */ sub.s  $f8, $f10, $f0
/* 0494 */ ori    $a2, $zero, 0x8001
/* 0498 */ mul.s  $f4, $f8, $f14
/* 049C */ add.s  $f6, $f0, $f4
/* 04A0 */ swc1   $f6, 0xC($s1)
/* 04A4 */ lw     $t9, 0x0($s0)
/* 04A8 */ lwc1   $f10, 0x18($t9)
/* 04AC */ sub.s  $f8, $f10, $f2
/* 04B0 */ mul.s  $f4, $f8, $f14
/* 04B4 */ add.s  $f6, $f2, $f4
/* 04B8 */ swc1   $f6, 0x10($s1)
/* 04BC */ lw     $t0, 0x0($s0)
/* 04C0 */ lwc1   $f10, 0x1C($t0)
/* 04C4 */ sub.s  $f8, $f10, $f12
/* 04C8 */ mul.s  $f4, $f8, $f14
/* 04CC */ add.s  $f6, $f12, $f4
/* 04D0 */ swc1   $f6, 0x14($s1)
/* 04D4 */ lw     $t1, 0x0($s0)
/* 04D8 */ lh     $t2, 0x20($t1)
/* 04DC */ subu   $v0, $t2, $a0
/* 04E0 */ sll    $t4, $v0, 16
/* 04E4 */ sra    $t5, $t4, 16
/* 04E8 */ slt    $at, $t5, $a2
/* 04EC */ bnez   $at, .L508
/* 04F0 */ or     $v0, $t5, $zero
/* 04F4 */ lui    $at, 0xFFFF
/* 04F8 */ ori    $at, $at, 0x1
/* 04FC */ addu   $v0, $t5, $at
/* 0500 */ sll    $t6, $v0, 16
/* 0504 */ sra    $v0, $t6, 16
.L508:
/* 0508 */ slti   $at, $v0, -0x8000
/* 050C */ beqz   $at, .L524
/* 0510 */ ori    $at, $zero, 0xFFFF
/* 0514 */ addu   $v0, $v0, $at
/* 0518 */ sll    $t8, $v0, 16
/* 051C */ sra    $t9, $t8, 16
/* 0520 */ or     $v0, $t9, $zero
.L524:
/* 0524 */ mtc1   $v0, $f4
/* 0528 */ mtc1   $a0, $f10
/* 052C */ lh     $a1, 0x2($s1)
/* 0530 */ cvt.s.w $f6, $f4
/* 0534 */ cvt.s.w $f8, $f10
/* 0538 */ mul.s  $f10, $f6, $f14
/* 053C */ add.s  $f4, $f8, $f10
/* 0540 */ trunc.w.s $f6, $f4
/* 0544 */ mfc1   $t1, $f6
/* 0548 */ nop
/* 054C */ sh     $t1, 0x0($s1)
/* 0550 */ lw     $t2, 0x0($s0)
/* 0554 */ lh     $t3, 0x22($t2)
/* 0558 */ subu   $v0, $t3, $a1
/* 055C */ sll    $t5, $v0, 16
/* 0560 */ sra    $t6, $t5, 16
/* 0564 */ slt    $at, $t6, $a2
/* 0568 */ bnez   $at, .L584
/* 056C */ or     $v0, $t6, $zero
/* 0570 */ lui    $at, 0xFFFF
/* 0574 */ ori    $at, $at, 0x1
/* 0578 */ addu   $v0, $t6, $at
/* 057C */ sll    $t7, $v0, 16
/* 0580 */ sra    $v0, $t7, 16
.L584:
/* 0584 */ slti   $at, $v0, -0x8000
/* 0588 */ beqz   $at, .L5A0
/* 058C */ addiu  $t3, $zero, 0x1
/* 0590 */ ori    $at, $zero, 0xFFFF
/* 0594 */ addu   $v0, $v0, $at
/* 0598 */ sll    $t9, $v0, 16
/* 059C */ sra    $v0, $t9, 16
.L5A0:
/* 05A0 */ mtc1   $v0, $f4
/* 05A4 */ mtc1   $a1, $f8
/* 05A8 */ lw     $at, GOT_D_8008C958($gp)
/* 05AC */ cvt.s.w $f6, $f4
/* 05B0 */ mtc1   $zero, $f0
/* 05B4 */ cvt.s.w $f10, $f8
/* 05B8 */ mul.s  $f8, $f6, $f14
/* 05BC */ add.s  $f4, $f10, $f8
/* 05C0 */ trunc.w.s $f6, $f4
/* 05C4 */ mfc1   $t2, $f6
/* 05C8 */ nop
/* 05CC */ sh     $t2, 0x2($s1)
/* 05D0 */ lw     $v1, 0x0($s0)
/* 05D4 */ lwc1   $f8, 0x0($at)
/* 05D8 */ lwc1   $f10, 0x10($v1)
/* 05DC */ sub.s  $f4, $f10, $f8
/* 05E0 */ swc1   $f4, 0x10($v1)
/* 05E4 */ lw     $v1, 0x0($s0)
/* 05E8 */ lwc1   $f6, 0x10($v1)
/* 05EC */ c.lt.s $f6, $f0
/* 05F0 */ nop
/* 05F4 */ bc1fl  .L60C
/* 05F8 */ lw     $ra, 0x34($sp)
/* 05FC */ sb     $t3, 0xC($v1)
/* 0600 */ lw     $t4, 0x0($s0)
/* 0604 */ swc1   $f0, 0x10($t4)
.L608:
/* 0608 */ lw     $ra, 0x34($sp)
.L60C:
/* 060C */ lw     $s0, 0x28($sp)
/* 0610 */ lw     $s1, 0x2C($sp)
/* 0614 */ jr     $ra
/* 0618 */ addiu  $sp, $sp, 0x80

# Frees the record.
# export 2
glabel camdrakorEnd
/* 061C */ lui    $gp, 0x0
/* 0620 */ ori    $gp, $gp, 0x0
/* 0624 */ nop
/* 0628 */ addiu  $sp, $sp, -0x20
/* 062C */ sw     $ra, 0x1C($sp)
/* 0630 */ sw     $gp, 0x18($sp)
/* 0634 */ sw     $a0, 0x20($sp)
/* 0638 */ lw     $t9, GOT_mmFree($gp)
/* 063C */ lw     $a0, GOT_bss($gp)
/* 0640 */ jalr   $t9
/* 0644 */ lw     $a0, %lo(bss_0)($a0)
/* 0648 */ lw     $gp, 0x18($sp)
/* 064C */ lw     $ra, 0x1C($sp)
/* 0650 */ addiu  $sp, $sp, 0x20
/* 0654 */ jr     $ra
/* 0658 */ nop

# export 3 (values from camcontrolCallExport3): does nothing
# export 3
glabel camdrakorEmptySetValues
/* 065C */ sw     $a0, 0x0($sp)
/* 0660 */ sw     $a1, 0x4($sp)
/* 0664 */ jr     $ra
/* 0668 */ nop
/* 066C */ nop

dll_bss
bss_0: .space 0x10
