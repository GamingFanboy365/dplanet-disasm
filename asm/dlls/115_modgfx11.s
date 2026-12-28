# DLL 115 (id 0x100B): modgfx11 (effect script for modgfx (DLL 14))
# text 0x7B0, rodata 0x20, data 0x120, bss 0x0
.include "dll.inc"

dll_header 1, 1, 1
dll_ctor   modgfx11_ctor
dll_dtor   modgfx11_dtor
dll_export modgfx11_start  # 0
dll_header_end

dll_got
got_import mathRnd, 0x10
got_import gDLL_modgfx, 0x14
dll_gp_relocs
    .word modgfx11_start
dll_data_relocs
dll_got_end

dll_text

glabel modgfx11_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel modgfx11_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# faint grey smoke column, 77 high and wider at the top, over a fire, until modgfxFinish
# export 0
glabel modgfx11_start
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x3B8
/* 0028 */ sw     $ra, 0x2C($sp)
/* 002C */ sw     $gp, 0x28($sp)
/* 0030 */ sw     $s0, 0x24($sp)
/* 0034 */ sw     $a0, 0x3B8($sp)
/* 0038 */ sw     $a1, 0x3BC($sp)
/* 003C */ sw     $a2, 0x3C0($sp)
/* 0040 */ sw     $a3, 0x3C4($sp)
/* 0044 */ lw     $t6, 0x3BC($sp)
/* 0048 */ addiu  $at, $zero, 0x1
/* 004C */ bnel   $t6, $at, .L60
/* 0050 */ lw     $t7, 0x3B8($sp)
/* 0054 */ lw     $at, GOT_data($gp)
/* 0058 */ sh     $zero, %lo(data_110+2)($at)
/* 005C */ lw     $t7, 0x3B8($sp)
.L60:
/* 0060 */ lw     $t9, 0x3BC($sp)
/* 0064 */ addiu  $at, $zero, 0x2
/* 0068 */ lw     $v0, 0x4C($t7)
/* 006C */ lbu    $t8, 0x1A($v0)
/* 0070 */ bne    $t9, $at, .L1B4
/* 0074 */ sb     $t8, 0x47($sp)
/* 0078 */ lw     $s0, GOT_data($gp)
/* 007C */ addiu  $s0, $s0, %lo(data_0)
/* 0080 */ lh     $v0, 0x0($s0)
.L84:
/* 0084 */ blez   $v0, .LB4
/* 0088 */ nop
/* 008C */ lw     $t9, GOT_mathRnd($gp)
/* 0090 */ or     $a0, $zero, $zero
/* 0094 */ addiu  $a1, $zero, 0x320
/* 0098 */ jalr   $t9
/* 009C */ nop
/* 00A0 */ lh     $t6, 0x0($s0)
/* 00A4 */ lw     $gp, 0x28($sp)
/* 00A8 */ addu   $t7, $t6, $v0
/* 00AC */ b      .LE0
/* 00B0 */ sh     $t7, 0x0($s0)
.LB4:
/* 00B4 */ bgezl  $v0, .LE4
/* 00B8 */ lh     $v0, 0x2($s0)
/* 00BC */ lw     $t9, GOT_mathRnd($gp)
/* 00C0 */ or     $a0, $zero, $zero
/* 00C4 */ addiu  $a1, $zero, 0x320
/* 00C8 */ jalr   $t9
/* 00CC */ nop
/* 00D0 */ lh     $t8, 0x0($s0)
/* 00D4 */ lw     $gp, 0x28($sp)
/* 00D8 */ subu   $t9, $t8, $v0
/* 00DC */ sh     $t9, 0x0($s0)
.LE0:
/* 00E0 */ lh     $v0, 0x2($s0)
.LE4:
/* 00E4 */ blez   $v0, .L114
/* 00E8 */ nop
/* 00EC */ lw     $t9, GOT_mathRnd($gp)
/* 00F0 */ or     $a0, $zero, $zero
/* 00F4 */ addiu  $a1, $zero, 0x12C
/* 00F8 */ jalr   $t9
/* 00FC */ nop
/* 0100 */ lh     $t6, 0x0($s0)
/* 0104 */ lw     $gp, 0x28($sp)
/* 0108 */ addu   $t7, $t6, $v0
/* 010C */ b      .L140
/* 0110 */ sh     $t7, 0x0($s0)
.L114:
/* 0114 */ bgezl  $v0, .L144
/* 0118 */ lh     $v0, 0x4($s0)
/* 011C */ lw     $t9, GOT_mathRnd($gp)
/* 0120 */ or     $a0, $zero, $zero
/* 0124 */ addiu  $a1, $zero, 0x12C
/* 0128 */ jalr   $t9
/* 012C */ nop
/* 0130 */ lh     $t8, 0x0($s0)
/* 0134 */ lw     $gp, 0x28($sp)
/* 0138 */ subu   $t9, $t8, $v0
/* 013C */ sh     $t9, 0x0($s0)
.L140:
/* 0140 */ lh     $v0, 0x4($s0)
.L144:
/* 0144 */ blez   $v0, .L174
/* 0148 */ nop
/* 014C */ lw     $t9, GOT_mathRnd($gp)
/* 0150 */ or     $a0, $zero, $zero
/* 0154 */ addiu  $a1, $zero, 0x320
/* 0158 */ jalr   $t9
/* 015C */ nop
/* 0160 */ lh     $t6, 0x0($s0)
/* 0164 */ lw     $gp, 0x28($sp)
/* 0168 */ addu   $t7, $t6, $v0
/* 016C */ b      .L1A0
/* 0170 */ sh     $t7, 0x0($s0)
.L174:
/* 0174 */ bgez   $v0, .L1A0
/* 0178 */ nop
/* 017C */ lw     $t9, GOT_mathRnd($gp)
/* 0180 */ or     $a0, $zero, $zero
/* 0184 */ addiu  $a1, $zero, 0x320
/* 0188 */ jalr   $t9
/* 018C */ nop
/* 0190 */ lh     $t8, 0x0($s0)
/* 0194 */ lw     $gp, 0x28($sp)
/* 0198 */ subu   $t9, $t8, $v0
/* 019C */ sh     $t9, 0x0($s0)
.L1A0:
/* 01A0 */ lw     $t6, GOT_data($gp)
/* 01A4 */ addiu  $s0, $s0, 0xA
/* 01A8 */ addiu  $t6, $t6, %lo(data_8C)
/* 01AC */ bnel   $s0, $t6, .L84
/* 01B0 */ lh     $v0, 0x0($s0)
.L1B4:
/* 01B4 */ lw     $t7, 0x3BC($sp)
/* 01B8 */ addiu  $at, $zero, 0x2
/* 01BC */ addiu  $t5, $sp, 0x58
/* 01C0 */ bne    $t7, $at, .L238
/* 01C4 */ addiu  $a0, $zero, 0xE
/* 01C8 */ lui    $at, 0x42C8
/* 01CC */ mtc1   $at, $f0
/* 01D0 */ lw     $t1, GOT_data($gp)
/* 01D4 */ addiu  $v1, $zero, 0x7
/* 01D8 */ addiu  $t8, $zero, 0x8
/* 01DC */ or     $v0, $sp, $zero
/* 01E0 */ addiu  $t1, $t1, %lo(data_F0)
/* 01E4 */ sb     $zero, 0x6E($sp)
/* 01E8 */ sh     $v1, 0x6C($sp)
/* 01EC */ sw     $t1, 0x68($sp)
/* 01F0 */ sw     $t8, 0x58($sp)
/* 01F4 */ swc1   $f0, 0x5C($sp)
/* 01F8 */ swc1   $f0, 0x60($sp)
/* 01FC */ swc1   $f0, 0x64($sp)
/* 0200 */ lui    $at, 0x4348
/* 0204 */ mtc1   $at, $f2
/* 0208 */ lw     $t2, GOT_data($gp)
/* 020C */ addiu  $t9, $zero, 0x8
/* 0210 */ sb     $zero, 0x86($v0)
/* 0214 */ addiu  $t2, $t2, %lo(data_100)
/* 0218 */ sh     $v1, 0x84($v0)
/* 021C */ sw     $t2, 0x80($v0)
/* 0220 */ sw     $t9, 0x70($v0)
/* 0224 */ addiu  $v0, $v0, 0x88
/* 0228 */ swc1   $f2, -0x14($v0)
/* 022C */ swc1   $f2, -0x10($v0)
/* 0230 */ b      .L2A4
/* 0234 */ swc1   $f2, -0xC($v0)
.L238:
/* 0238 */ lui    $at, 0x4248
/* 023C */ mtc1   $at, $f0
/* 0240 */ lw     $t1, GOT_data($gp)
/* 0244 */ addiu  $v1, $zero, 0x7
/* 0248 */ addiu  $t6, $zero, 0x8
/* 024C */ or     $v0, $sp, $zero
/* 0250 */ addiu  $t1, $t1, %lo(data_F0)
/* 0254 */ sb     $zero, 0x6E($sp)
/* 0258 */ sh     $v1, 0x6C($sp)
/* 025C */ sw     $t1, 0x68($sp)
/* 0260 */ sw     $t6, 0x58($sp)
/* 0264 */ swc1   $f0, 0x5C($sp)
/* 0268 */ swc1   $f0, 0x60($sp)
/* 026C */ swc1   $f0, 0x64($sp)
/* 0270 */ lui    $at, 0x4348
/* 0274 */ mtc1   $at, $f2
/* 0278 */ lw     $t2, GOT_data($gp)
/* 027C */ addiu  $t7, $zero, 0x8
/* 0280 */ sb     $zero, 0x86($v0)
/* 0284 */ addiu  $t2, $t2, %lo(data_100)
/* 0288 */ sh     $v1, 0x84($v0)
/* 028C */ sw     $t2, 0x80($v0)
/* 0290 */ sw     $t7, 0x70($v0)
/* 0294 */ addiu  $v0, $v0, 0x88
/* 0298 */ swc1   $f2, -0x14($v0)
/* 029C */ swc1   $f2, -0x10($v0)
/* 02A0 */ swc1   $f2, -0xC($v0)
.L2A4:
/* 02A4 */ mtc1   $zero, $f0
/* 02A8 */ lw     $a1, GOT_data($gp)
/* 02AC */ addiu  $t3, $zero, 0x4
/* 02B0 */ sb     $zero, 0x16($v0)
/* 02B4 */ addiu  $a1, $a1, %lo(data_D4)
/* 02B8 */ sh     $a0, 0x14($v0)
/* 02BC */ sw     $a1, 0x10($v0)
/* 02C0 */ sw     $t3, 0x0($v0)
/* 02C4 */ swc1   $f0, 0x4($v0)
/* 02C8 */ swc1   $f0, 0x8($v0)
/* 02CC */ swc1   $f0, 0xC($v0)
/* 02D0 */ lw     $t8, 0x3BC($sp)
/* 02D4 */ addiu  $at, $zero, 0x3
/* 02D8 */ addiu  $v0, $v0, 0x18
/* 02DC */ bne    $t8, $at, .L2F0
/* 02E0 */ addiu  $a2, $zero, 0x1
/* 02E4 */ lw     $t9, 0x3C0($sp)
/* 02E8 */ bnez   $t9, .L358
/* 02EC */ nop
.L2F0:
/* 02F0 */ lw     $at, GOT_ro($gp)
/* 02F4 */ addiu  $t6, $zero, 0x2
/* 02F8 */ addiu  $t7, $zero, 0x2
/* 02FC */ lwc1   $f2, %lo(ro_0)($at)
/* 0300 */ lw     $at, GOT_ro($gp)
/* 0304 */ addiu  $v0, $v0, 0x30
/* 0308 */ lwc1   $f12, %lo(ro_4)($at)
/* 030C */ lw     $at, GOT_ro($gp)
/* 0310 */ sb     $zero, -0x1A($v0)
/* 0314 */ sh     $v1, -0x1C($v0)
/* 0318 */ sw     $t2, -0x20($v0)
/* 031C */ sw     $t6, -0x30($v0)
/* 0320 */ swc1   $f2, -0x2C($v0)
/* 0324 */ lwc1   $f4, %lo(ro_8)($at)
/* 0328 */ lui    $at, 0x3F80
/* 032C */ mtc1   $at, $f6
/* 0330 */ sb     $zero, -0x2($v0)
/* 0334 */ sh     $v1, -0x4($v0)
/* 0338 */ sw     $t1, -0x8($v0)
/* 033C */ sw     $t7, -0x18($v0)
/* 0340 */ swc1   $f2, -0x24($v0)
/* 0344 */ swc1   $f12, -0x14($v0)
/* 0348 */ swc1   $f12, -0xC($v0)
/* 034C */ swc1   $f4, -0x28($v0)
/* 0350 */ b      .L3F4
/* 0354 */ swc1   $f6, -0x10($v0)
.L358:
/* 0358 */ lw     $at, GOT_ro($gp)
/* 035C */ addiu  $t8, $zero, 0x2
/* 0360 */ addiu  $v0, $v0, 0x30
/* 0364 */ lwc1   $f2, %lo(ro_C)($at)
/* 0368 */ lw     $at, GOT_ro($gp)
/* 036C */ lwc1   $f12, %lo(ro_10)($at)
/* 0370 */ sb     $zero, -0x1A($v0)
/* 0374 */ sh     $v1, -0x1C($v0)
/* 0378 */ sw     $t2, -0x20($v0)
/* 037C */ sw     $t8, -0x30($v0)
/* 0380 */ lw     $t9, 0x3C0($sp)
/* 0384 */ lw     $at, GOT_ro($gp)
/* 0388 */ lwc1   $f8, 0x8($t9)
/* 038C */ mul.s  $f10, $f8, $f2
/* 0390 */ swc1   $f10, -0x2C($v0)
/* 0394 */ lw     $t6, 0x3C0($sp)
/* 0398 */ lwc1   $f18, %lo(ro_14)($at)
/* 039C */ lwc1   $f16, 0x8($t6)
/* 03A0 */ mul.s  $f4, $f16, $f18
/* 03A4 */ swc1   $f4, -0x28($v0)
/* 03A8 */ lw     $t7, 0x3C0($sp)
/* 03AC */ lwc1   $f6, 0x8($t7)
/* 03B0 */ sb     $zero, -0x2($v0)
/* 03B4 */ sh     $v1, -0x4($v0)
/* 03B8 */ mul.s  $f8, $f6, $f2
/* 03BC */ sw     $t1, -0x8($v0)
/* 03C0 */ sw     $t8, -0x18($v0)
/* 03C4 */ swc1   $f8, -0x24($v0)
/* 03C8 */ lw     $t9, 0x3C0($sp)
/* 03CC */ lwc1   $f10, 0x8($t9)
/* 03D0 */ mul.s  $f16, $f10, $f12
/* 03D4 */ swc1   $f16, -0x14($v0)
/* 03D8 */ lw     $t6, 0x3C0($sp)
/* 03DC */ lwc1   $f18, 0x8($t6)
/* 03E0 */ swc1   $f18, -0x10($v0)
/* 03E4 */ lw     $t7, 0x3C0($sp)
/* 03E8 */ lwc1   $f4, 0x8($t7)
/* 03EC */ mul.s  $f6, $f4, $f12
/* 03F0 */ swc1   $f6, -0xC($v0)
.L3F4:
/* 03F4 */ lui    $at, 0x428C
/* 03F8 */ mtc1   $at, $f8
/* 03FC */ lui    $at, 0x4140
/* 0400 */ mtc1   $at, $f10
/* 0404 */ lui    $at, 0x41A0
/* 0408 */ mtc1   $at, $f2
/* 040C */ lw     $at, GOT_ro($gp)
/* 0410 */ addiu  $a3, $zero, 0x100
/* 0414 */ sb     $a2, 0x16($v0)
/* 0418 */ sh     $v1, 0x14($v0)
/* 041C */ sw     $t1, 0x10($v0)
/* 0420 */ sw     $t3, 0x0($v0)
/* 0424 */ swc1   $f0, 0x8($v0)
/* 0428 */ swc1   $f0, 0xC($v0)
/* 042C */ sb     $a2, 0x2E($v0)
/* 0430 */ sh     $v1, 0x2C($v0)
/* 0434 */ sw     $t2, 0x28($v0)
/* 0438 */ sw     $t3, 0x18($v0)
/* 043C */ swc1   $f0, 0x20($v0)
/* 0440 */ swc1   $f0, 0x24($v0)
/* 0444 */ sb     $a2, 0x46($v0)
/* 0448 */ sh     $a0, 0x44($v0)
/* 044C */ sw     $a1, 0x40($v0)
/* 0450 */ sw     $a3, 0x30($v0)
/* 0454 */ swc1   $f8, 0x4($v0)
/* 0458 */ swc1   $f10, 0x1C($v0)
/* 045C */ lwc1   $f12, %lo(ro_18)($at)
/* 0460 */ sb     $a2, 0x5E($v0)
/* 0464 */ addiu  $a2, $zero, 0x3
/* 0468 */ sb     $a2, 0xA6($v0)
/* 046C */ sb     $a2, 0xBE($v0)
/* 0470 */ addiu  $t0, $zero, 0x4000
/* 0474 */ addiu  $a2, $zero, 0x5
/* 0478 */ addiu  $t4, $zero, 0x2
/* 047C */ addiu  $t8, $zero, 0x4
/* 0480 */ addiu  $t9, $zero, 0x1
/* 0484 */ addiu  $t6, $zero, 0x2000
/* 0488 */ swc1   $f0, 0x34($v0)
/* 048C */ swc1   $f0, 0x38($v0)
/* 0490 */ sh     $a0, 0x5C($v0)
/* 0494 */ sw     $a1, 0x58($v0)
/* 0498 */ sw     $t0, 0x48($v0)
/* 049C */ swc1   $f0, 0x50($v0)
/* 04A0 */ swc1   $f0, 0x54($v0)
/* 04A4 */ sb     $t4, 0x76($v0)
/* 04A8 */ sh     $a0, 0x74($v0)
/* 04AC */ sw     $a1, 0x70($v0)
/* 04B0 */ sw     $a3, 0x60($v0)
/* 04B4 */ swc1   $f0, 0x64($v0)
/* 04B8 */ swc1   $f0, 0x68($v0)
/* 04BC */ sb     $t4, 0x8E($v0)
/* 04C0 */ sh     $a0, 0x8C($v0)
/* 04C4 */ sw     $a1, 0x88($v0)
/* 04C8 */ sw     $t0, 0x78($v0)
/* 04CC */ swc1   $f0, 0x80($v0)
/* 04D0 */ swc1   $f0, 0x84($v0)
/* 04D4 */ sh     $a0, 0xA4($v0)
/* 04D8 */ sw     $a1, 0xA0($v0)
/* 04DC */ sw     $a3, 0x90($v0)
/* 04E0 */ swc1   $f0, 0x94($v0)
/* 04E4 */ swc1   $f0, 0x98($v0)
/* 04E8 */ sh     $a0, 0xBC($v0)
/* 04EC */ sw     $a1, 0xB8($v0)
/* 04F0 */ sw     $t0, 0xA8($v0)
/* 04F4 */ swc1   $f0, 0xB0($v0)
/* 04F8 */ swc1   $f0, 0xB4($v0)
/* 04FC */ sb     $t8, 0xD6($v0)
/* 0500 */ sh     $t9, 0xD4($v0)
/* 0504 */ sw     $zero, 0xD0($v0)
/* 0508 */ sw     $t6, 0xC0($v0)
/* 050C */ swc1   $f0, 0xC4($v0)
/* 0510 */ swc1   $f0, 0xC8($v0)
/* 0514 */ swc1   $f0, 0xCC($v0)
/* 0518 */ sb     $a2, 0xEE($v0)
/* 051C */ sh     $v1, 0xEC($v0)
/* 0520 */ sw     $t1, 0xE8($v0)
/* 0524 */ sw     $t3, 0xD8($v0)
/* 0528 */ swc1   $f0, 0xDC($v0)
/* 052C */ swc1   $f0, 0xE0($v0)
/* 0530 */ swc1   $f0, 0xE4($v0)
/* 0534 */ sb     $a2, 0x106($v0)
/* 0538 */ sh     $v1, 0x104($v0)
/* 053C */ sw     $t2, 0x100($v0)
/* 0540 */ sw     $t3, 0xF0($v0)
/* 0544 */ swc1   $f0, 0xF4($v0)
/* 0548 */ swc1   $f0, 0xF8($v0)
/* 054C */ swc1   $f0, 0xFC($v0)
/* 0550 */ sb     $a2, 0x11E($v0)
/* 0554 */ sh     $a0, 0x11C($v0)
/* 0558 */ sw     $a1, 0x118($v0)
/* 055C */ sw     $a3, 0x108($v0)
/* 0560 */ swc1   $f0, 0x10C($v0)
/* 0564 */ swc1   $f0, 0x110($v0)
/* 0568 */ sb     $a2, 0x136($v0)
/* 056C */ sh     $a0, 0x134($v0)
/* 0570 */ sw     $a1, 0x130($v0)
/* 0574 */ sw     $t0, 0x120($v0)
/* 0578 */ swc1   $f0, 0x128($v0)
/* 057C */ swc1   $f0, 0x12C($v0)
/* 0580 */ swc1   $f2, 0x3C($v0)
/* 0584 */ swc1   $f2, 0x6C($v0)
/* 0588 */ swc1   $f2, 0x9C($v0)
/* 058C */ swc1   $f2, 0x114($v0)
/* 0590 */ swc1   $f12, 0x4C($v0)
/* 0594 */ swc1   $f12, 0x7C($v0)
/* 0598 */ swc1   $f12, 0xAC($v0)
/* 059C */ swc1   $f12, 0x124($v0)
/* 05A0 */ lbu    $t9, 0x47($sp)
/* 05A4 */ lui    $at, 0x4080
/* 05A8 */ lw     $t7, 0x3B8($sp)
/* 05AC */ lw     $t8, 0x3BC($sp)
/* 05B0 */ mtc1   $at, $f16
/* 05B4 */ addiu  $v0, $v0, 0x138
/* 05B8 */ sb     $zero, 0x3B0($sp)
/* 05BC */ swc1   $f0, 0x384($sp)
/* 05C0 */ swc1   $f0, 0x38C($sp)
/* 05C4 */ swc1   $f0, 0x378($sp)
/* 05C8 */ swc1   $f0, 0x37C($sp)
/* 05CC */ swc1   $f0, 0x380($sp)
/* 05D0 */ sw     $t7, 0x35C($sp)
/* 05D4 */ sh     $t8, 0x39C($sp)
/* 05D8 */ beqz   $t9, .L610
/* 05DC */ swc1   $f16, 0x388($sp)
/* 05E0 */ mtc1   $t9, $f18
/* 05E4 */ lui    $at, 0x4F80
/* 05E8 */ bgez   $t9, .L5FC
/* 05EC */ cvt.s.w $f4, $f18
/* 05F0 */ mtc1   $at, $f6
/* 05F4 */ nop
/* 05F8 */ add.s  $f4, $f4, $f6
.L5FC:
/* 05FC */ lw     $at, GOT_ro($gp)
/* 0600 */ lwc1   $f8, %lo(ro_1C)($at)
/* 0604 */ mul.s  $f10, $f4, $f8
/* 0608 */ b      .L620
/* 060C */ swc1   $f10, 0x390($sp)
.L610:
/* 0610 */ lui    $at, 0x3F80
/* 0614 */ mtc1   $at, $f16
/* 0618 */ nop
/* 061C */ swc1   $f16, 0x390($sp)
.L620:
/* 0620 */ subu   $t9, $v0, $t5
/* 0624 */ addiu  $at, $zero, 0x18
/* 0628 */ div    $zero, $t9, $at
/* 062C */ addiu  $t6, $zero, 0x1
/* 0630 */ sw     $t6, 0x398($sp)
/* 0634 */ addiu  $t7, $zero, 0xE
/* 0638 */ addiu  $t8, $zero, 0x1E
/* 063C */ mflo   $t6
/* 0640 */ sb     $t7, 0x3B1($sp)
/* 0644 */ sb     $t8, 0x3B3($sp)
/* 0648 */ sb     $t6, 0x3B5($sp)
/* 064C */ lw     $t6, GOT_data($gp)
/* 0650 */ lw     $t8, GOT_data($gp)
/* 0654 */ lw     $t7, GOT_data($gp)
/* 0658 */ lw     $t9, GOT_data($gp)
/* 065C */ addiu  $a1, $zero, 0x3
/* 0660 */ lh     $t8, %lo(data_110+2)($t8)
/* 0664 */ lh     $t7, %lo(data_110)($t7)
/* 0668 */ lh     $t9, %lo(data_114)($t9)
/* 066C */ sll    $a0, $a1, 1
/* 0670 */ addiu  $t6, $t6, %lo(data_110)
/* 0674 */ addu   $v1, $a0, $t6
/* 0678 */ addiu  $s0, $sp, 0x358
/* 067C */ sh     $t8, 0x3A0($sp)
/* 0680 */ sh     $t7, 0x39E($sp)
/* 0684 */ sh     $t9, 0x3A2($sp)
/* 0688 */ sw     $zero, 0x394($sp)
/* 068C */ sb     $zero, 0x3B2($sp)
/* 0690 */ addu   $v0, $s0, $a0
/* 0694 */ lh     $t9, 0x4($v1)
/* 0698 */ lh     $t7, 0x0($v1)
/* 069C */ lh     $t8, 0x2($v1)
/* 06A0 */ lh     $t6, 0x6($v1)
/* 06A4 */ sh     $t9, 0x4A($v0)
/* 06A8 */ sh     $t7, 0x46($v0)
/* 06AC */ sh     $t8, 0x48($v0)
/* 06B0 */ sh     $t6, 0x4C($v0)
/* 06B4 */ lw     $v0, 0x3C4($sp)
/* 06B8 */ lui    $at, 0x400
/* 06BC */ ori    $at, $at, 0xC0
/* 06C0 */ or     $t7, $v0, $at
/* 06C4 */ andi   $t8, $t7, 0x1
/* 06C8 */ sw     $t5, 0x358($sp)
/* 06CC */ beqz   $t8, .L748
/* 06D0 */ sw     $t7, 0x3AC($sp)
/* 06D4 */ lw     $t9, 0x35C($sp)
/* 06D8 */ lwc1   $f18, 0x384($sp)
/* 06DC */ lw     $t6, 0x3C0($sp)
/* 06E0 */ beql   $t9, $zero, .L71C
/* 06E4 */ lwc1   $f8, 0x384($sp)
/* 06E8 */ lwc1   $f6, 0x18($t9)
/* 06EC */ lwc1   $f8, 0x388($sp)
/* 06F0 */ add.s  $f4, $f18, $f6
/* 06F4 */ lwc1   $f18, 0x38C($sp)
/* 06F8 */ swc1   $f4, 0x384($sp)
/* 06FC */ lwc1   $f10, 0x1C($t9)
/* 0700 */ add.s  $f16, $f8, $f10
/* 0704 */ swc1   $f16, 0x388($sp)
/* 0708 */ lwc1   $f6, 0x20($t9)
/* 070C */ add.s  $f4, $f18, $f6
/* 0710 */ b      .L748
/* 0714 */ swc1   $f4, 0x38C($sp)
/* 0718 */ lwc1   $f8, 0x384($sp)
.L71C:
/* 071C */ lwc1   $f10, 0xC($t6)
/* 0720 */ lwc1   $f18, 0x388($sp)
/* 0724 */ add.s  $f16, $f8, $f10
/* 0728 */ lwc1   $f8, 0x38C($sp)
/* 072C */ swc1   $f16, 0x384($sp)
/* 0730 */ lwc1   $f6, 0x10($t6)
/* 0734 */ add.s  $f4, $f18, $f6
/* 0738 */ swc1   $f4, 0x388($sp)
/* 073C */ lwc1   $f10, 0x14($t6)
/* 0740 */ add.s  $f16, $f8, $f10
/* 0744 */ swc1   $f16, 0x38C($sp)
.L748:
/* 0748 */ lw     $t6, GOT_gDLL_modgfx($gp)
/* 074C */ lw     $t8, GOT_data($gp)
/* 0750 */ addiu  $t7, $zero, 0xC
/* 0754 */ lw     $t6, 0x0($t6)
/* 0758 */ addiu  $t9, $zero, 0x40
/* 075C */ addiu  $t8, $t8, %lo(data_8C)
/* 0760 */ sw     $t8, 0x14($sp)
/* 0764 */ sw     $t9, 0x18($sp)
/* 0768 */ sw     $t7, 0x10($sp)
/* 076C */ sw     $zero, 0x1C($sp)
/* 0770 */ lw     $t7, 0x0($t6)
/* 0774 */ lw     $a3, GOT_data($gp)
/* 0778 */ or     $a0, $s0, $zero
/* 077C */ lw     $t9, 0x8($t7)  # gDLL_modgfx[1]
/* 0780 */ or     $a1, $zero, $zero
/* 0784 */ addiu  $a2, $zero, 0xE
/* 0788 */ jalr   $t9
/* 078C */ addiu  $a3, $a3, %lo(data_0)
/* 0790 */ lw     $gp, 0x28($sp)
/* 0794 */ lw     $ra, 0x2C($sp)
/* 0798 */ lw     $s0, 0x24($sp)
/* 079C */ addiu  $sp, $sp, 0x3B8
/* 07A0 */ jr     $ra
/* 07A4 */ nop
/* 07A8 */ nop
/* 07AC */ nop

dll_rodata
ro_0:
    .word 0x3F39999A  # 0.725f
ro_4:
    .word 0x3EB33333  # 0.35f
ro_8:
    .word 0x3F99999A  # 1.2f
ro_C:
    .word 0x3F39999A  # 0.725f
ro_10:
    .word 0x3EB33333  # 0.35f
ro_14:
    .word 0x3F99999A  # 1.2f
ro_18:
    .word 0xBF333333  # -0.7f
ro_1C:
    .word 0x3DCCCCCD  # 0.1f

dll_data
data_0:
    .word 0x00000000
    .word 0x03E80000
    .word 0x00000362
    .word 0x00C801F4
    .word 0x0000000A
    .word 0x03620028
    .word 0xFE0C0000
    .word 0x00150000
    .word 0x0096FC18
    .word 0x0000001F
    .word 0xFC9E005A
    .word 0xFE0C0000
    .word 0x002AFC9E
    .word 0x000A01F4
    .word 0x00000034
    .word 0x00000096
    .word 0x03E80000
    .word 0x003F0000
    .word 0x190003E8
    .word 0x003F0000
    .word 0x0362189C
    .word 0x01F4003F
    .word 0x000A0362
    .word 0x1838FE0C
    .word 0x003F0015
    .word 0x00001932
    .word 0xFC18003F
    .word 0x001FFC9E
    .word 0x1900FE0C
    .word 0x003F002A
    .word 0xFC9E18EC
    .word 0x01F4003F
    .word 0x00340000
    .word 0x192803E8
    .word 0x003F003F
data_8C:
    .word 0x00000001
    .word 0x00080000
    .word 0x00080007
    .word 0x00010002
    .word 0x00090001
    .word 0x00090008
    .word 0x00020003
    .word 0x000A0002
    .word 0x000A0009
    .word 0x00030004
    .word 0x000B0003
    .word 0x000B000A
    .word 0x00040005
    .word 0x000C0004
    .word 0x000C000B
    .word 0x00050006
    .word 0x000D0005
    .word 0x000D000C
data_D4:
    .word 0x00000001
    .word 0x00020003
    .word 0x00040005
    .word 0x00060007
    .word 0x00080009
    .word 0x000A000B
    .word 0x000C000D
data_F0:
    .word 0x00000001
    .word 0x00020003
    .word 0x00040005
    .word 0x00060000
data_100:
    .word 0x00070008
    .word 0x0009000A
    .word 0x000B000C
    .word 0x000D0000
data_110:
    .word 0x00000104
data_114:
    .word 0x003C003C
    .word 0x00010104
    .word 0x00000000
