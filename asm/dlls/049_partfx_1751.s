# DLL 49 (id 0x31): partfx_1751 (particle effects 1751-1799)
# text 0xBF0, rodata 0xB0, data 0x20, bss 0x20
.include "dll.inc"

dll_header 3, 1, 1
dll_ctor   partfx_1751_ctor
dll_dtor   partfx_1751_dtor
dll_export partfx_1751_emptyExport0  # 0
dll_export partfx_1751_start  # 1
dll_export partfx_1751_update  # 2
dll_header_end

dll_got
got_import D_8008C958, 0x10
got_import D_8008C950, 0x14
got_import sinCosF_A, 0x18
got_import mathRnd, 0x1C
got_import gDLL_expgfx, 0x20
dll_gp_relocs
    .word partfx_1751_update
    .word partfx_1751_start
dll_data_relocs
dll_got_end

dll_text

glabel partfx_1751_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel partfx_1751_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0: empty
# export 0
glabel partfx_1751_emptyExport0
/* 0018 */ jr     $ra
/* 001C */ nop

# export 2, every frame: advances two rising 0-1 values and two sines; no effect here reads them
# export 2
glabel partfx_1751_update
/* 0020 */ lui    $gp, 0x0
/* 0024 */ ori    $gp, $gp, 0x0
/* 0028 */ nop
/* 002C */ lw     $v0, GOT_data($gp)
/* 0030 */ addiu  $sp, $sp, -0x20
/* 0034 */ lui    $at, 0x3F80
/* 0038 */ mtc1   $at, $f2
/* 003C */ sw     $ra, 0x1C($sp)
/* 0040 */ sw     $gp, 0x18($sp)
/* 0044 */ sw     $a0, 0x20($sp)
/* 0048 */ addiu  $v0, $v0, %lo(data_8)
/* 004C */ lw     $at, GOT_D_8008C958($gp)
/* 0050 */ lwc1   $f8, 0x0($v0)
/* 0054 */ lwc1   $f4, 0x0($at)
/* 0058 */ lw     $at, GOT_ro($gp)
/* 005C */ lwc1   $f6, %lo(ro_0)($at)
/* 0060 */ mul.s  $f0, $f4, $f6
/* 0064 */ add.s  $f10, $f8, $f0
/* 0068 */ swc1   $f10, 0x0($v0)
/* 006C */ lwc1   $f16, 0x0($v0)
/* 0070 */ c.lt.s $f2, $f16
/* 0074 */ nop
/* 0078 */ bc1f   .L8C
/* 007C */ nop
/* 0080 */ lw     $at, GOT_ro($gp)
/* 0084 */ lwc1   $f18, %lo(ro_4)($at)
/* 0088 */ swc1   $f18, 0x0($v0)
.L8C:
/* 008C */ lw     $v0, GOT_data($gp)
/* 0090 */ addiu  $v0, $v0, %lo(data_C)
/* 0094 */ lwc1   $f4, 0x0($v0)
/* 0098 */ add.s  $f6, $f4, $f0
/* 009C */ swc1   $f6, 0x0($v0)
/* 00A0 */ lwc1   $f8, 0x0($v0)
/* 00A4 */ c.lt.s $f2, $f8
/* 00A8 */ nop
/* 00AC */ bc1f   .LC0
/* 00B0 */ nop
/* 00B4 */ lw     $at, GOT_ro($gp)
/* 00B8 */ lwc1   $f10, %lo(ro_8)($at)
/* 00BC */ swc1   $f10, 0x0($v0)
.LC0:
/* 00C0 */ lw     $t7, GOT_D_8008C950($gp)
/* 00C4 */ lw     $v1, GOT_data($gp)
/* 00C8 */ ori    $at, $zero, 0x8000
/* 00CC */ lbu    $t7, 0x0($t7)
/* 00D0 */ addiu  $v1, $v1, %lo(data_10)
/* 00D4 */ lw     $t6, 0x0($v1)
/* 00D8 */ sll    $t8, $t7, 2
/* 00DC */ subu   $t8, $t8, $t7
/* 00E0 */ sll    $t8, $t8, 3
/* 00E4 */ addu   $t8, $t8, $t7
/* 00E8 */ sll    $t8, $t8, 2
/* 00EC */ addu   $v0, $t6, $t8
/* 00F0 */ slt    $at, $v0, $at
/* 00F4 */ bnez   $at, .L104
/* 00F8 */ sw     $v0, 0x0($v1)
/* 00FC */ sw     $zero, 0x0($v1)
/* 0100 */ or     $v0, $zero, $zero
.L104:
/* 0104 */ lw     $t9, GOT_sinCosF_A($gp)
/* 0108 */ sll    $a0, $v0, 16
/* 010C */ sra    $t0, $a0, 16
/* 0110 */ jalr   $t9
/* 0114 */ or     $a0, $t0, $zero
/* 0118 */ lw     $gp, 0x18($sp)
/* 011C */ lw     $t2, GOT_D_8008C950($gp)
/* 0120 */ lw     $v1, GOT_data($gp)
/* 0124 */ lw     $at, GOT_data($gp)
/* 0128 */ lbu    $t2, 0x0($t2)
/* 012C */ addiu  $v1, $v1, %lo(data_14)
/* 0130 */ swc1   $f0, %lo(data_1C)($at)
/* 0134 */ sll    $t3, $t2, 2
/* 0138 */ subu   $t3, $t3, $t2
/* 013C */ lw     $t1, 0x0($v1)
/* 0140 */ sll    $t3, $t3, 3
/* 0144 */ addu   $t3, $t3, $t2
/* 0148 */ sll    $t3, $t3, 1
/* 014C */ ori    $at, $zero, 0x8000
/* 0150 */ addu   $v0, $t1, $t3
/* 0154 */ slt    $at, $v0, $at
/* 0158 */ bnez   $at, .L168
/* 015C */ sw     $v0, 0x0($v1)
/* 0160 */ sw     $zero, 0x0($v1)
/* 0164 */ or     $v0, $zero, $zero
.L168:
/* 0168 */ lw     $t9, GOT_sinCosF_A($gp)
/* 016C */ sll    $a0, $v0, 16
/* 0170 */ sra    $t5, $a0, 16
/* 0174 */ jalr   $t9
/* 0178 */ or     $a0, $t5, $zero
/* 017C */ lw     $gp, 0x18($sp)
/* 0180 */ lw     $ra, 0x1C($sp)
/* 0184 */ lw     $at, GOT_data($gp)
/* 0188 */ swc1   $f0, %lo(data_18)($at)
/* 018C */ jr     $ra
/* 0190 */ addiu  $sp, $sp, 0x20

# export 1: fills the settings of effects 1751-1761 (not 1100) for expgfxAdd; else -1
# export 1
glabel partfx_1751_start
/* 0194 */ lui    $gp, 0x0
/* 0198 */ ori    $gp, $gp, 0x0
/* 019C */ nop
/* 01A0 */ lw     $v1, GOT_data($gp)
/* 01A4 */ addiu  $sp, $sp, -0x90
/* 01A8 */ lui    $at, 0x3F80
/* 01AC */ mtc1   $at, $f2
/* 01B0 */ sw     $ra, 0x1C($sp)
/* 01B4 */ sw     $gp, 0x18($sp)
/* 01B8 */ sw     $a3, 0x9C($sp)
/* 01BC */ addiu  $v1, $v1, %lo(data_0)
/* 01C0 */ lw     $at, GOT_ro($gp)
/* 01C4 */ lwc1   $f4, 0x0($v1)
/* 01C8 */ lwc1   $f6, %lo(ro_C)($at)
/* 01CC */ add.s  $f8, $f4, $f6
/* 01D0 */ swc1   $f8, 0x0($v1)
/* 01D4 */ lwc1   $f10, 0x0($v1)
/* 01D8 */ c.lt.s $f2, $f10
/* 01DC */ nop
/* 01E0 */ bc1f   .L1F4
/* 01E4 */ nop
/* 01E8 */ lw     $at, GOT_ro($gp)
/* 01EC */ lwc1   $f16, %lo(ro_10)($at)
/* 01F0 */ swc1   $f16, 0x0($v1)
.L1F4:
/* 01F4 */ lw     $v0, GOT_data($gp)
/* 01F8 */ lw     $at, GOT_ro($gp)
/* 01FC */ addiu  $v0, $v0, %lo(data_4)
/* 0200 */ lwc1   $f18, 0x0($v0)
/* 0204 */ lwc1   $f4, %lo(ro_14)($at)
/* 0208 */ add.s  $f6, $f18, $f4
/* 020C */ swc1   $f6, 0x0($v0)
/* 0210 */ lwc1   $f8, 0x0($v0)
/* 0214 */ c.lt.s $f2, $f8
/* 0218 */ nop
/* 021C */ bc1f   .L230
/* 0220 */ nop
/* 0224 */ lw     $at, GOT_ro($gp)
/* 0228 */ lwc1   $f10, %lo(ro_18)($at)
/* 022C */ swc1   $f10, 0x0($v0)
.L230:
/* 0230 */ bnez   $a0, .L240
/* 0234 */ lw     $t6, 0x9C($sp)
/* 0238 */ b      .LBD4
/* 023C */ addiu  $v0, $zero, -0x1
.L240:
/* 0240 */ lui    $at, 0x20
/* 0244 */ and    $t7, $t6, $at
/* 0248 */ beqz   $t7, .L2A0
/* 024C */ sw     $t7, 0x24($sp)
/* 0250 */ bnel   $a2, $zero, .L264
/* 0254 */ lwc1   $f16, 0xC($a2)
/* 0258 */ b      .LBD4
/* 025C */ addiu  $v0, $zero, -0x1
/* 0260 */ lwc1   $f16, 0xC($a2)
.L264:
/* 0264 */ lb     $t1, 0xA3($sp)
/* 0268 */ swc1   $f16, 0x44($sp)
/* 026C */ lwc1   $f18, 0x10($a2)
/* 0270 */ swc1   $f18, 0x48($sp)
/* 0274 */ lwc1   $f4, 0x14($a2)
/* 0278 */ swc1   $f4, 0x4C($sp)
/* 027C */ lwc1   $f6, 0x8($a2)
/* 0280 */ swc1   $f6, 0x40($sp)
/* 0284 */ lh     $t8, 0x4($a2)
/* 0288 */ sh     $t8, 0x3C($sp)
/* 028C */ lh     $t9, 0x2($a2)
/* 0290 */ sh     $t9, 0x3A($sp)
/* 0294 */ lh     $t0, 0x0($a2)
/* 0298 */ sb     $t1, 0x8E($sp)
/* 029C */ sh     $t0, 0x38($sp)
.L2A0:
/* 02A0 */ mtc1   $zero, $f0
/* 02A4 */ addiu  $t0, $a1, -0x6D7
/* 02A8 */ addiu  $t2, $zero, -0x1
/* 02AC */ addiu  $t3, $zero, 0xFF
/* 02B0 */ ori    $t4, $zero, 0xFFFF
/* 02B4 */ ori    $t5, $zero, 0xFFFF
/* 02B8 */ ori    $t6, $zero, 0xFFFF
/* 02BC */ ori    $t7, $zero, 0xFFFF
/* 02C0 */ ori    $t8, $zero, 0xFFFF
/* 02C4 */ ori    $t9, $zero, 0xFFFF
/* 02C8 */ sltiu  $at, $t0, 0xB
/* 02CC */ sw     $zero, 0x74($sp)
/* 02D0 */ sb     $a1, 0x8A($sp)
/* 02D4 */ sw     $a0, 0x2C($sp)
/* 02D8 */ sw     $zero, 0x34($sp)
/* 02DC */ sw     $t2, 0x30($sp)
/* 02E0 */ sb     $t3, 0x8C($sp)
/* 02E4 */ sb     $zero, 0x8D($sp)
/* 02E8 */ sh     $zero, 0x6E($sp)
/* 02EC */ sh     $t4, 0x84($sp)
/* 02F0 */ sh     $t5, 0x86($sp)
/* 02F4 */ sh     $t6, 0x88($sp)
/* 02F8 */ sw     $t7, 0x78($sp)
/* 02FC */ sw     $t8, 0x7C($sp)
/* 0300 */ sw     $t9, 0x80($sp)
/* 0304 */ sw     $zero, 0x70($sp)
/* 0308 */ swc1   $f0, 0x5C($sp)
/* 030C */ swc1   $f0, 0x60($sp)
/* 0310 */ swc1   $f0, 0x64($sp)
/* 0314 */ swc1   $f0, 0x50($sp)
/* 0318 */ swc1   $f0, 0x54($sp)
/* 031C */ swc1   $f0, 0x58($sp)
/* 0320 */ beqz   $at, .LB04
/* 0324 */ swc1   $f0, 0x68($sp)
/* 0328 */ lw     $at, GOT_ro($gp)
/* 032C */ sll    $t0, $t0, 2
/* 0330 */ addu   $at, $at, $t0
/* 0334 */ lw     $t0, %lo(jtbl_1C)($at)
/* 0338 */ addu   $t0, $t0, $gp
/* 033C */ jr     $t0
/* 0340 */ nop
.L344:
/* 0344 */ bnel   $a2, $zero, .L374
/* 0348 */ lwc1   $f8, 0xC($a2)
/* 034C */ lw     $v0, GOT_bss($gp)
/* 0350 */ addiu  $a2, $v0, %lo(bss_0)
/* 0354 */ swc1   $f0, 0xC($a2)
/* 0358 */ swc1   $f0, 0x10($a2)
/* 035C */ swc1   $f0, 0x14($a2)
/* 0360 */ swc1   $f2, 0x8($a2)
/* 0364 */ sh     $zero, 0x0($a2)
/* 0368 */ sh     $zero, 0x2($a2)
/* 036C */ sh     $zero, 0x4($a2)
/* 0370 */ lwc1   $f8, 0xC($a2)
.L374:
/* 0374 */ lw     $t9, GOT_mathRnd($gp)
/* 0378 */ addiu  $a0, $zero, 0xA
/* 037C */ swc1   $f8, 0x5C($sp)
/* 0380 */ lwc1   $f10, 0x10($a2)
/* 0384 */ addiu  $a1, $zero, 0x1E
/* 0388 */ swc1   $f10, 0x60($sp)
/* 038C */ lwc1   $f16, 0x14($a2)
/* 0390 */ jalr   $t9
/* 0394 */ swc1   $f16, 0x64($sp)
/* 0398 */ lw     $gp, 0x18($sp)
/* 039C */ mtc1   $v0, $f18
/* 03A0 */ addiu  $a0, $zero, 0x118
/* 03A4 */ lw     $at, GOT_ro($gp)
/* 03A8 */ cvt.s.w $f4, $f18
/* 03AC */ lw     $t9, GOT_mathRnd($gp)
/* 03B0 */ lwc1   $f6, %lo(ro_48)($at)
/* 03B4 */ addiu  $a1, $zero, 0x12C
/* 03B8 */ mul.s  $f8, $f4, $f6
/* 03BC */ jalr   $t9
/* 03C0 */ swc1   $f8, 0x68($sp)
/* 03C4 */ lui    $a3, 0x8018
/* 03C8 */ addiu  $t1, $zero, 0x5C
/* 03CC */ lw     $gp, 0x18($sp)
/* 03D0 */ sw     $v0, 0x34($sp)
/* 03D4 */ ori    $a3, $a3, 0x214
/* 03D8 */ b      .LB0C
/* 03DC */ sh     $t1, 0x6E($sp)
.L3E0:
/* 03E0 */ bnel   $a2, $zero, .L410
/* 03E4 */ lwc1   $f10, 0xC($a2)
/* 03E8 */ lw     $v0, GOT_bss($gp)
/* 03EC */ addiu  $a2, $v0, %lo(bss_0)
/* 03F0 */ swc1   $f0, 0xC($a2)
/* 03F4 */ swc1   $f0, 0x10($a2)
/* 03F8 */ swc1   $f0, 0x14($a2)
/* 03FC */ swc1   $f2, 0x8($a2)
/* 0400 */ sh     $zero, 0x0($a2)
/* 0404 */ sh     $zero, 0x2($a2)
/* 0408 */ sh     $zero, 0x4($a2)
/* 040C */ lwc1   $f10, 0xC($a2)
.L410:
/* 0410 */ lw     $t9, GOT_mathRnd($gp)
/* 0414 */ addiu  $a0, $zero, 0xA
/* 0418 */ swc1   $f10, 0x5C($sp)
/* 041C */ lwc1   $f16, 0x10($a2)
/* 0420 */ addiu  $a1, $zero, 0x14
/* 0424 */ swc1   $f16, 0x60($sp)
/* 0428 */ lwc1   $f18, 0x14($a2)
/* 042C */ jalr   $t9
/* 0430 */ swc1   $f18, 0x64($sp)
/* 0434 */ lw     $gp, 0x18($sp)
/* 0438 */ mtc1   $v0, $f4
/* 043C */ addiu  $a0, $zero, 0x118
/* 0440 */ lw     $at, GOT_ro($gp)
/* 0444 */ cvt.s.w $f6, $f4
/* 0448 */ lw     $t9, GOT_mathRnd($gp)
/* 044C */ lwc1   $f8, %lo(ro_4C)($at)
/* 0450 */ addiu  $a1, $zero, 0x12C
/* 0454 */ mul.s  $f10, $f6, $f8
/* 0458 */ jalr   $t9
/* 045C */ swc1   $f10, 0x68($sp)
/* 0460 */ lui    $a3, 0x8018
/* 0464 */ addiu  $t2, $zero, 0x206
/* 0468 */ lw     $gp, 0x18($sp)
/* 046C */ sw     $v0, 0x34($sp)
/* 0470 */ ori    $a3, $a3, 0x214
/* 0474 */ b      .LB0C
/* 0478 */ sh     $t2, 0x6E($sp)
.L47C:
/* 047C */ lw     $t9, GOT_mathRnd($gp)
/* 0480 */ addiu  $a0, $zero, -0x1E
/* 0484 */ addiu  $a1, $zero, 0x1E
/* 0488 */ jalr   $t9
/* 048C */ nop
/* 0490 */ lw     $gp, 0x18($sp)
/* 0494 */ mtc1   $v0, $f16
/* 0498 */ addiu  $a0, $zero, -0x1E
/* 049C */ lw     $at, GOT_ro($gp)
/* 04A0 */ cvt.s.w $f18, $f16
/* 04A4 */ lw     $t9, GOT_mathRnd($gp)
/* 04A8 */ lwc1   $f4, %lo(ro_50)($at)
/* 04AC */ addiu  $a1, $zero, 0x1E
/* 04B0 */ mul.s  $f6, $f18, $f4
/* 04B4 */ jalr   $t9
/* 04B8 */ swc1   $f6, 0x50($sp)
/* 04BC */ lw     $gp, 0x18($sp)
/* 04C0 */ mtc1   $v0, $f8
/* 04C4 */ addiu  $a0, $zero, -0x1E
/* 04C8 */ lw     $at, GOT_ro($gp)
/* 04CC */ cvt.s.w $f10, $f8
/* 04D0 */ lw     $t9, GOT_mathRnd($gp)
/* 04D4 */ lwc1   $f16, %lo(ro_54)($at)
/* 04D8 */ addiu  $a1, $zero, 0x1E
/* 04DC */ mul.s  $f18, $f10, $f16
/* 04E0 */ jalr   $t9
/* 04E4 */ swc1   $f18, 0x54($sp)
/* 04E8 */ lw     $gp, 0x18($sp)
/* 04EC */ mtc1   $v0, $f4
/* 04F0 */ addiu  $a0, $zero, 0xA
/* 04F4 */ lw     $at, GOT_ro($gp)
/* 04F8 */ cvt.s.w $f6, $f4
/* 04FC */ lw     $t9, GOT_mathRnd($gp)
/* 0500 */ lwc1   $f8, %lo(ro_58)($at)
/* 0504 */ addiu  $a1, $zero, 0x14
/* 0508 */ mul.s  $f10, $f6, $f8
/* 050C */ jalr   $t9
/* 0510 */ swc1   $f10, 0x58($sp)
/* 0514 */ lw     $gp, 0x18($sp)
/* 0518 */ mtc1   $v0, $f16
/* 051C */ lui    $a3, 0x8
/* 0520 */ lw     $at, GOT_ro($gp)
/* 0524 */ cvt.s.w $f18, $f16
/* 0528 */ lw     $t9, GOT_mathRnd($gp)
/* 052C */ lwc1   $f4, %lo(ro_5C)($at)
/* 0530 */ lui    $t5, 0x1
/* 0534 */ addiu  $t3, $zero, 0x64
/* 0538 */ addiu  $t4, $zero, 0xFF
/* 053C */ mul.s  $f6, $f18, $f4
/* 0540 */ ori    $a3, $a3, 0x114
/* 0544 */ ori    $t5, $t5, 0x8
/* 0548 */ sw     $t3, 0x34($sp)
/* 054C */ sb     $t4, 0x8C($sp)
/* 0550 */ sw     $t5, 0x74($sp)
/* 0554 */ sw     $a3, 0x70($sp)
/* 0558 */ swc1   $f6, 0x68($sp)
/* 055C */ addiu  $a0, $zero, 0x157
/* 0560 */ jalr   $t9
/* 0564 */ addiu  $a1, $zero, 0x158
/* 0568 */ lw     $gp, 0x18($sp)
/* 056C */ sh     $v0, 0x6E($sp)
/* 0570 */ b      .LB0C
/* 0574 */ lw     $a3, 0x70($sp)
.L578:
/* 0578 */ lw     $at, GOT_ro($gp)
/* 057C */ addiu  $t6, $zero, 0x14
/* 0580 */ lui    $a3, 0x8048
/* 0584 */ lwc1   $f8, %lo(ro_60)($at)
/* 0588 */ addiu  $t7, $zero, 0x206
/* 058C */ addiu  $t8, $zero, 0x9D
/* 0590 */ sw     $t6, 0x34($sp)
/* 0594 */ ori    $a3, $a3, 0x210
/* 0598 */ sh     $t7, 0x6E($sp)
/* 059C */ sb     $t8, 0x8C($sp)
/* 05A0 */ b      .LB0C
/* 05A4 */ swc1   $f8, 0x68($sp)
.L5A8:
/* 05A8 */ lw     $t9, 0xA4($sp)
/* 05AC */ beqz   $t9, .L6B0
/* 05B0 */ nop
/* 05B4 */ lw     $t9, GOT_mathRnd($gp)
/* 05B8 */ addiu  $a0, $zero, -0x96
/* 05BC */ addiu  $a1, $zero, 0x96
/* 05C0 */ jalr   $t9
/* 05C4 */ nop
/* 05C8 */ lw     $gp, 0x18($sp)
/* 05CC */ mtc1   $v0, $f10
/* 05D0 */ addiu  $a0, $zero, -0x96
/* 05D4 */ lw     $at, GOT_ro($gp)
/* 05D8 */ cvt.s.w $f16, $f10
/* 05DC */ lw     $t9, GOT_mathRnd($gp)
/* 05E0 */ lwc1   $f18, %lo(ro_64)($at)
/* 05E4 */ addiu  $a1, $zero, 0x96
/* 05E8 */ mul.s  $f4, $f16, $f18
/* 05EC */ jalr   $t9
/* 05F0 */ swc1   $f4, 0x50($sp)
/* 05F4 */ lw     $gp, 0x18($sp)
/* 05F8 */ mtc1   $v0, $f6
/* 05FC */ addiu  $a0, $zero, 0x64
/* 0600 */ lw     $at, GOT_ro($gp)
/* 0604 */ cvt.s.w $f8, $f6
/* 0608 */ lw     $t9, GOT_mathRnd($gp)
/* 060C */ lwc1   $f10, %lo(ro_68)($at)
/* 0610 */ addiu  $a1, $zero, 0x190
/* 0614 */ mul.s  $f16, $f8, $f10
/* 0618 */ jalr   $t9
/* 061C */ swc1   $f16, 0x58($sp)
/* 0620 */ lw     $gp, 0x18($sp)
/* 0624 */ mtc1   $v0, $f18
/* 0628 */ addiu  $a0, $zero, 0xF
/* 062C */ lw     $at, GOT_ro($gp)
/* 0630 */ cvt.s.w $f4, $f18
/* 0634 */ lw     $t9, GOT_mathRnd($gp)
/* 0638 */ lwc1   $f6, %lo(ro_6C)($at)
/* 063C */ addiu  $a1, $zero, 0x14
/* 0640 */ mul.s  $f8, $f4, $f6
/* 0644 */ jalr   $t9
/* 0648 */ swc1   $f8, 0x54($sp)
/* 064C */ lw     $gp, 0x18($sp)
/* 0650 */ mtc1   $v0, $f10
/* 0654 */ lui    $t5, 0x20
/* 0658 */ lw     $at, GOT_ro($gp)
/* 065C */ cvt.s.w $f16, $f10
/* 0660 */ addiu  $t0, $zero, 0x32
/* 0664 */ lwc1   $f18, %lo(ro_70)($at)
/* 0668 */ ori    $t1, $zero, 0xFFFF
/* 066C */ ori    $t2, $zero, 0xFFFF
/* 0670 */ ori    $t3, $zero, 0xFFFF
/* 0674 */ mul.s  $f4, $f16, $f18
/* 0678 */ ori    $t4, $zero, 0xFFFF
/* 067C */ lui    $a3, 0x300
/* 0680 */ ori    $t5, $t5, 0x22
/* 0684 */ sw     $t0, 0x34($sp)
/* 0688 */ sh     $t1, 0x84($sp)
/* 068C */ sh     $t2, 0x86($sp)
/* 0690 */ swc1   $f4, 0x68($sp)
/* 0694 */ sh     $t3, 0x88($sp)
/* 0698 */ sw     $t4, 0x78($sp)
/* 069C */ sw     $zero, 0x7C($sp)
/* 06A0 */ sw     $zero, 0x80($sp)
/* 06A4 */ ori    $a3, $a3, 0x200
/* 06A8 */ b      .L6EC
/* 06AC */ sw     $t5, 0x74($sp)
.L6B0:
/* 06B0 */ lw     $t9, GOT_mathRnd($gp)
/* 06B4 */ addiu  $a0, $zero, 0xF
/* 06B8 */ addiu  $a1, $zero, 0x14
/* 06BC */ jalr   $t9
/* 06C0 */ nop
/* 06C4 */ lw     $gp, 0x18($sp)
/* 06C8 */ mtc1   $v0, $f6
/* 06CC */ addiu  $t6, $zero, 0x1
/* 06D0 */ lw     $at, GOT_ro($gp)
/* 06D4 */ cvt.s.w $f8, $f6
/* 06D8 */ sw     $t6, 0x34($sp)
/* 06DC */ lwc1   $f10, %lo(ro_74)($at)
/* 06E0 */ lui    $a3, 0x8
/* 06E4 */ mul.s  $f16, $f8, $f10
/* 06E8 */ swc1   $f16, 0x68($sp)
.L6EC:
/* 06EC */ addiu  $t7, $zero, 0xFF
/* 06F0 */ addiu  $t8, $zero, 0x206
/* 06F4 */ sb     $t7, 0x8C($sp)
/* 06F8 */ b      .LB0C
/* 06FC */ sh     $t8, 0x6E($sp)
.L700:
/* 0700 */ lw     $t9, GOT_mathRnd($gp)
/* 0704 */ addiu  $a0, $zero, 0x8
/* 0708 */ addiu  $a1, $zero, 0xA
/* 070C */ jalr   $t9
/* 0710 */ nop
/* 0714 */ lw     $gp, 0x18($sp)
/* 0718 */ mtc1   $v0, $f18
/* 071C */ addiu  $a0, $zero, 0x12
/* 0720 */ lw     $at, GOT_ro($gp)
/* 0724 */ cvt.s.w $f4, $f18
/* 0728 */ lw     $t9, GOT_mathRnd($gp)
/* 072C */ lwc1   $f6, %lo(ro_78)($at)
/* 0730 */ addiu  $a1, $zero, 0x1C
/* 0734 */ mul.s  $f8, $f4, $f6
/* 0738 */ jalr   $t9
/* 073C */ swc1   $f8, 0x54($sp)
/* 0740 */ lw     $gp, 0x18($sp)
/* 0744 */ mtc1   $v0, $f10
/* 0748 */ addiu  $a0, $zero, 0x32
/* 074C */ lw     $at, GOT_ro($gp)
/* 0750 */ cvt.s.w $f16, $f10
/* 0754 */ lw     $t9, GOT_mathRnd($gp)
/* 0758 */ lwc1   $f18, %lo(ro_7C)($at)
/* 075C */ addiu  $a1, $zero, 0x64
/* 0760 */ mul.s  $f4, $f16, $f18
/* 0764 */ jalr   $t9
/* 0768 */ swc1   $f4, 0x68($sp)
/* 076C */ lui    $a3, 0x8018
/* 0770 */ addiu  $t9, $zero, 0x162
/* 0774 */ addiu  $t0, $zero, 0xFF
/* 0778 */ lw     $gp, 0x18($sp)
/* 077C */ sw     $v0, 0x34($sp)
/* 0780 */ ori    $a3, $a3, 0x200
/* 0784 */ sh     $t9, 0x6E($sp)
/* 0788 */ b      .LB0C
/* 078C */ sb     $t0, 0x8C($sp)
.L790:
/* 0790 */ lw     $at, GOT_ro($gp)
/* 0794 */ addiu  $t1, $zero, 0xA
/* 0798 */ addiu  $t2, $zero, 0xC3
/* 079C */ lwc1   $f6, %lo(ro_80)($at)
/* 07A0 */ addiu  $t3, $zero, 0x10
/* 07A4 */ lui    $a3, 0x58
/* 07A8 */ addiu  $t4, $zero, 0x206
/* 07AC */ sw     $t1, 0x34($sp)
/* 07B0 */ sb     $t2, 0x8C($sp)
/* 07B4 */ sb     $t3, 0x8D($sp)
/* 07B8 */ ori    $a3, $a3, 0x110
/* 07BC */ sh     $t4, 0x6E($sp)
/* 07C0 */ b      .LB0C
/* 07C4 */ swc1   $f6, 0x68($sp)
.L7C8:
/* 07C8 */ lw     $t9, GOT_mathRnd($gp)
/* 07CC */ addiu  $a0, $zero, -0xF
/* 07D0 */ addiu  $a1, $zero, 0xF
/* 07D4 */ jalr   $t9
/* 07D8 */ nop
/* 07DC */ lw     $gp, 0x18($sp)
/* 07E0 */ mtc1   $v0, $f18
/* 07E4 */ addiu  $a0, $zero, -0xF
/* 07E8 */ lw     $v1, GOT_data($gp)
/* 07EC */ lw     $at, GOT_ro($gp)
/* 07F0 */ cvt.s.w $f4, $f18
/* 07F4 */ addiu  $v1, $v1, %lo(data_0)
/* 07F8 */ lwc1   $f8, 0x0($v1)
/* 07FC */ lwc1   $f10, %lo(ro_84)($at)
/* 0800 */ lw     $t9, GOT_mathRnd($gp)
/* 0804 */ addiu  $a1, $zero, 0xF
/* 0808 */ mul.s  $f16, $f8, $f10
/* 080C */ nop
/* 0810 */ mul.s  $f6, $f4, $f16
/* 0814 */ jalr   $t9
/* 0818 */ swc1   $f6, 0x50($sp)
/* 081C */ lw     $gp, 0x18($sp)
/* 0820 */ mtc1   $v0, $f4
/* 0824 */ addiu  $a0, $zero, -0xF
/* 0828 */ lw     $v1, GOT_data($gp)
/* 082C */ lw     $at, GOT_ro($gp)
/* 0830 */ cvt.s.w $f16, $f4
/* 0834 */ addiu  $v1, $v1, %lo(data_0)
/* 0838 */ lwc1   $f8, 0x0($v1)
/* 083C */ lwc1   $f10, %lo(ro_88)($at)
/* 0840 */ lw     $t9, GOT_mathRnd($gp)
/* 0844 */ addiu  $a1, $zero, 0xF
/* 0848 */ mul.s  $f18, $f8, $f10
/* 084C */ nop
/* 0850 */ mul.s  $f6, $f16, $f18
/* 0854 */ jalr   $t9
/* 0858 */ swc1   $f6, 0x58($sp)
/* 085C */ lw     $gp, 0x18($sp)
/* 0860 */ mtc1   $v0, $f16
/* 0864 */ addiu  $t5, $zero, 0x7D
/* 0868 */ lw     $v1, GOT_data($gp)
/* 086C */ lw     $at, GOT_ro($gp)
/* 0870 */ cvt.s.w $f18, $f16
/* 0874 */ addiu  $v1, $v1, %lo(data_0)
/* 0878 */ lwc1   $f8, 0x0($v1)
/* 087C */ lwc1   $f10, %lo(ro_8C)($at)
/* 0880 */ lw     $t9, GOT_mathRnd($gp)
/* 0884 */ sb     $t5, 0x8C($sp)
/* 0888 */ mul.s  $f4, $f8, $f10
/* 088C */ addiu  $a0, $zero, 0xA
/* 0890 */ addiu  $a1, $zero, 0x14
/* 0894 */ mul.s  $f6, $f18, $f4
/* 0898 */ jalr   $t9
/* 089C */ swc1   $f6, 0x54($sp)
/* 08A0 */ lw     $gp, 0x18($sp)
/* 08A4 */ mtc1   $v0, $f8
/* 08A8 */ lui    $t6, 0x30
/* 08AC */ lw     $at, GOT_ro($gp)
/* 08B0 */ cvt.s.w $f10, $f8
/* 08B4 */ addiu  $t7, $zero, 0x14
/* 08B8 */ lwc1   $f16, %lo(ro_90)($at)
/* 08BC */ addiu  $t8, $zero, 0x206
/* 08C0 */ lui    $a3, 0x300
/* 08C4 */ sw     $t6, 0x74($sp)
/* 08C8 */ mul.s  $f18, $f10, $f16
/* 08CC */ sw     $t7, 0x34($sp)
/* 08D0 */ sh     $t8, 0x6E($sp)
/* 08D4 */ b      .LB0C
/* 08D8 */ swc1   $f18, 0x68($sp)
.L8DC:
/* 08DC */ lw     $t9, GOT_mathRnd($gp)
/* 08E0 */ addiu  $a0, $zero, -0xF
/* 08E4 */ addiu  $a1, $zero, 0xF
/* 08E8 */ jalr   $t9
/* 08EC */ nop
/* 08F0 */ lw     $gp, 0x18($sp)
/* 08F4 */ mtc1   $v0, $f4
/* 08F8 */ addiu  $a0, $zero, -0xF
/* 08FC */ lw     $at, GOT_ro($gp)
/* 0900 */ cvt.s.w $f6, $f4
/* 0904 */ lw     $t9, GOT_mathRnd($gp)
/* 0908 */ lwc1   $f8, %lo(ro_94)($at)
/* 090C */ addiu  $a1, $zero, 0xF
/* 0910 */ mul.s  $f10, $f6, $f8
/* 0914 */ jalr   $t9
/* 0918 */ swc1   $f10, 0x50($sp)
/* 091C */ lw     $gp, 0x18($sp)
/* 0920 */ mtc1   $v0, $f16
/* 0924 */ addiu  $a0, $zero, -0xF
/* 0928 */ lw     $at, GOT_ro($gp)
/* 092C */ cvt.s.w $f18, $f16
/* 0930 */ lw     $t9, GOT_mathRnd($gp)
/* 0934 */ lwc1   $f4, %lo(ro_98)($at)
/* 0938 */ addiu  $a1, $zero, 0xF
/* 093C */ mul.s  $f6, $f18, $f4
/* 0940 */ jalr   $t9
/* 0944 */ swc1   $f6, 0x58($sp)
/* 0948 */ lw     $gp, 0x18($sp)
/* 094C */ mtc1   $v0, $f8
/* 0950 */ addiu  $t9, $zero, 0xFF
/* 0954 */ lw     $at, GOT_ro($gp)
/* 0958 */ cvt.s.w $f10, $f8
/* 095C */ sb     $t9, 0x8C($sp)
/* 0960 */ lwc1   $f16, %lo(ro_9C)($at)
/* 0964 */ lw     $t9, GOT_mathRnd($gp)
/* 0968 */ addiu  $a0, $zero, 0xA
/* 096C */ addiu  $a1, $zero, 0x14
/* 0970 */ mul.s  $f18, $f10, $f16
/* 0974 */ jalr   $t9
/* 0978 */ swc1   $f18, 0x54($sp)
/* 097C */ lw     $gp, 0x18($sp)
/* 0980 */ mtc1   $v0, $f4
/* 0984 */ lui    $a3, 0x8
/* 0988 */ lw     $at, GOT_ro($gp)
/* 098C */ cvt.s.w $f6, $f4
/* 0990 */ lui    $t0, 0x10
/* 0994 */ lwc1   $f8, %lo(ro_A0)($at)
/* 0998 */ addiu  $t1, $zero, 0x64
/* 099C */ addiu  $t2, $zero, 0x125
/* 09A0 */ ori    $a3, $a3, 0x200
/* 09A4 */ mul.s  $f10, $f6, $f8
/* 09A8 */ sw     $t0, 0x74($sp)
/* 09AC */ sw     $t1, 0x34($sp)
/* 09B0 */ sh     $t2, 0x6E($sp)
/* 09B4 */ b      .LB0C
/* 09B8 */ swc1   $f10, 0x68($sp)
.L9BC:
/* 09BC */ lw     $t9, GOT_mathRnd($gp)
/* 09C0 */ addiu  $a0, $zero, -0xF
/* 09C4 */ addiu  $a1, $zero, 0xF
/* 09C8 */ jalr   $t9
/* 09CC */ nop
/* 09D0 */ mtc1   $v0, $f16
/* 09D4 */ lui    $at, 0x3F00
/* 09D8 */ mtc1   $at, $f4
/* 09DC */ cvt.s.w $f18, $f16
/* 09E0 */ lw     $gp, 0x18($sp)
/* 09E4 */ addiu  $a0, $zero, -0xF
/* 09E8 */ addiu  $a1, $zero, 0xF
/* 09EC */ lw     $t9, GOT_mathRnd($gp)
/* 09F0 */ mul.s  $f6, $f18, $f4
/* 09F4 */ jalr   $t9
/* 09F8 */ swc1   $f6, 0x50($sp)
/* 09FC */ mtc1   $v0, $f8
/* 0A00 */ lui    $at, 0x3F00
/* 0A04 */ mtc1   $at, $f16
/* 0A08 */ cvt.s.w $f10, $f8
/* 0A0C */ lw     $gp, 0x18($sp)
/* 0A10 */ addiu  $a0, $zero, -0xF
/* 0A14 */ addiu  $a1, $zero, 0xF
/* 0A18 */ lw     $t9, GOT_mathRnd($gp)
/* 0A1C */ mul.s  $f18, $f10, $f16
/* 0A20 */ jalr   $t9
/* 0A24 */ swc1   $f18, 0x58($sp)
/* 0A28 */ mtc1   $v0, $f4
/* 0A2C */ lui    $at, 0x3F00
/* 0A30 */ mtc1   $at, $f8
/* 0A34 */ cvt.s.w $f6, $f4
/* 0A38 */ lw     $gp, 0x18($sp)
/* 0A3C */ addiu  $t3, $zero, 0xFF
/* 0A40 */ sb     $t3, 0x8C($sp)
/* 0A44 */ lw     $t9, GOT_mathRnd($gp)
/* 0A48 */ addiu  $a0, $zero, 0xA
/* 0A4C */ mul.s  $f10, $f6, $f8
/* 0A50 */ addiu  $a1, $zero, 0x14
/* 0A54 */ jalr   $t9
/* 0A58 */ swc1   $f10, 0x54($sp)
/* 0A5C */ lw     $gp, 0x18($sp)
/* 0A60 */ mtc1   $v0, $f16
/* 0A64 */ lui    $a3, 0x200
/* 0A68 */ lw     $at, GOT_ro($gp)
/* 0A6C */ cvt.s.w $f18, $f16
/* 0A70 */ lui    $t4, 0x30
/* 0A74 */ lwc1   $f4, %lo(ro_A4)($at)
/* 0A78 */ addiu  $t5, $zero, 0x1E
/* 0A7C */ addiu  $t6, $zero, 0x33
/* 0A80 */ ori    $a3, $a3, 0x200
/* 0A84 */ mul.s  $f6, $f18, $f4
/* 0A88 */ sw     $t4, 0x74($sp)
/* 0A8C */ sw     $t5, 0x34($sp)
/* 0A90 */ sh     $t6, 0x6E($sp)
/* 0A94 */ b      .LB0C
/* 0A98 */ swc1   $f6, 0x68($sp)
.LA9C:
/* 0A9C */ lw     $at, GOT_ro($gp)
/* 0AA0 */ lui    $t3, 0x200
/* 0AA4 */ addiu  $t7, $zero, 0x46
/* 0AA8 */ lwc1   $f8, %lo(ro_A8)($at)
/* 0AAC */ ori    $t8, $zero, 0xFF00
/* 0AB0 */ ori    $t9, $zero, 0xFF00
/* 0AB4 */ ori    $t0, $zero, 0xFF00
/* 0AB8 */ ori    $t1, $zero, 0xFF00
/* 0ABC */ ori    $t2, $zero, 0xFF00
/* 0AC0 */ lui    $a3, 0x10
/* 0AC4 */ ori    $t3, $t3, 0x20
/* 0AC8 */ addiu  $t4, $zero, 0x7F
/* 0ACC */ addiu  $t5, $zero, 0x72
/* 0AD0 */ sw     $t7, 0x34($sp)
/* 0AD4 */ sh     $t8, 0x84($sp)
/* 0AD8 */ sh     $t9, 0x86($sp)
/* 0ADC */ sh     $t0, 0x88($sp)
/* 0AE0 */ sw     $t1, 0x78($sp)
/* 0AE4 */ sw     $zero, 0x7C($sp)
/* 0AE8 */ sw     $t2, 0x80($sp)
/* 0AEC */ ori    $a3, $a3, 0x100
/* 0AF0 */ sw     $t3, 0x74($sp)
/* 0AF4 */ sb     $t4, 0x8C($sp)
/* 0AF8 */ sh     $t5, 0x6E($sp)
/* 0AFC */ b      .LB0C
/* 0B00 */ swc1   $f8, 0x68($sp)
.LB04:
/* 0B04 */ b      .LBD4
/* 0B08 */ addiu  $v0, $zero, -0x1
.LB0C:
/* 0B0C */ lw     $t6, 0x9C($sp)
/* 0B10 */ or     $a3, $a3, $t6
/* 0B14 */ andi   $v0, $a3, 0x1
/* 0B18 */ beqz   $v0, .LB38
/* 0B1C */ sw     $a3, 0x70($sp)
/* 0B20 */ andi   $t7, $a3, 0x2
/* 0B24 */ beqz   $t7, .LB38
/* 0B28 */ sw     $a3, 0x70($sp)
/* 0B2C */ xori   $t8, $a3, 0x2
/* 0B30 */ andi   $v0, $t8, 0x1
/* 0B34 */ sw     $t8, 0x70($sp)
.LB38:
/* 0B38 */ beqz   $v0, .LBB0
/* 0B3C */ lw     $t9, 0x24($sp)
/* 0B40 */ beqz   $t9, .LB7C
/* 0B44 */ lw     $t0, 0x2C($sp)
/* 0B48 */ lwc1   $f10, 0x5C($sp)
/* 0B4C */ lwc1   $f16, 0x44($sp)
/* 0B50 */ lwc1   $f4, 0x60($sp)
/* 0B54 */ lwc1   $f6, 0x48($sp)
/* 0B58 */ add.s  $f18, $f10, $f16
/* 0B5C */ lwc1   $f16, 0x4C($sp)
/* 0B60 */ lwc1   $f10, 0x64($sp)
/* 0B64 */ add.s  $f8, $f4, $f6
/* 0B68 */ swc1   $f18, 0x5C($sp)
/* 0B6C */ add.s  $f18, $f10, $f16
/* 0B70 */ swc1   $f8, 0x60($sp)
/* 0B74 */ b      .LBB0
/* 0B78 */ swc1   $f18, 0x64($sp)
.LB7C:
/* 0B7C */ beqz   $t0, .LBB0
/* 0B80 */ lwc1   $f4, 0x5C($sp)
/* 0B84 */ lwc1   $f6, 0x18($t0)
/* 0B88 */ lwc1   $f10, 0x60($sp)
/* 0B8C */ add.s  $f8, $f4, $f6
/* 0B90 */ lwc1   $f4, 0x64($sp)
/* 0B94 */ swc1   $f8, 0x5C($sp)
/* 0B98 */ lwc1   $f16, 0x1C($t0)
/* 0B9C */ add.s  $f18, $f10, $f16
/* 0BA0 */ swc1   $f18, 0x60($sp)
/* 0BA4 */ lwc1   $f6, 0x20($t0)
/* 0BA8 */ add.s  $f8, $f4, $f6
/* 0BAC */ swc1   $f8, 0x64($sp)
.LBB0:
/* 0BB0 */ lw     $t1, GOT_gDLL_expgfx($gp)
/* 0BB4 */ addiu  $a0, $sp, 0x2C
/* 0BB8 */ addiu  $a1, $zero, -0x1
/* 0BBC */ lw     $t1, 0x0($t1)
/* 0BC0 */ lw     $t2, 0x0($t1)
/* 0BC4 */ lw     $t9, 0x8($t2)  # gDLL_expgfx[1]
/* 0BC8 */ jalr   $t9
/* 0BCC */ nop
/* 0BD0 */ lw     $gp, 0x18($sp)
.LBD4:
/* 0BD4 */ lw     $ra, 0x1C($sp)
/* 0BD8 */ addiu  $sp, $sp, 0x90
/* 0BDC */ jr     $ra
/* 0BE0 */ nop
/* 0BE4 */ nop
/* 0BE8 */ nop
/* 0BEC */ nop

dll_rodata
ro_0:
    .word 0x3A83126F  # 0.001f
ro_4:
    .word 0x3DCCCCCD  # 0.1f
ro_8:
    .word 0x3E99999A  # 0.3f
ro_C:
    .word 0x3A83126F  # 0.001f
ro_10:
    .word 0x3DCCCCCD  # 0.1f
ro_14:
    .word 0x399D4952  # 0.0003f
ro_18:
    .word 0x3E99999A  # 0.3f
jtbl_1C:
    .gpword .L344
    .gpword .L3E0
    .gpword .L47C
    .gpword .L578
    .gpword .L5A8
    .gpword .L700
    .gpword .L790
    .gpword .L7C8
    .gpword .L8DC
    .gpword .L9BC
    .gpword .LA9C
ro_48:
    .word 0x3A83126F  # 0.001f
ro_4C:
    .word 0x3A83126F  # 0.001f
ro_50:
    .word 0x3CA3D70A  # 0.02f
ro_54:
    .word 0x3CA3D70A  # 0.02f
ro_58:
    .word 0x3CA3D70A  # 0.02f
ro_5C:
    .word 0x39B78034  # 0.00035f
ro_60:
    .word 0x3D0F5C29  # 0.035f
ro_64:
    .word 0x3C23D70A  # 0.01f
ro_68:
    .word 0x3C23D70A  # 0.01f
ro_6C:
    .word 0x3C23D70A  # 0.01f
ro_70:
    .word 0x3A03126F  # 0.0005f
ro_74:
    .word 0x3B03126F  # 0.002f
ro_78:
    .word 0x3D4CCCCD  # 0.05f
ro_7C:
    .word 0x3A83126F  # 0.001f
ro_80:
    .word 0x3DCCCCCD  # 0.1f
ro_84:
    .word 0x3E3D70A4  # 0.185f
ro_88:
    .word 0x3E3D70A4  # 0.185f
ro_8C:
    .word 0x3E3D70A4  # 0.185f
ro_90:
    .word 0x3996FEB5  # 0.000288f
ro_94:
    .word 0x3C23D70A  # 0.01f
ro_98:
    .word 0x3C23D70A  # 0.01f
ro_9C:
    .word 0x3C23D70A  # 0.01f
ro_A0:
    .word 0x38D1B717  # 0.0001f
ro_A4:
    .word 0x3996FEB5  # 0.000288f
ro_A8:
    .word 0x3E4CCCCD  # 0.2f
    .word 0x00000000

dll_data
data_0:
    .word 0x3DCCCCCD  # 0.1f
data_4:
    .word 0x3E99999A  # 0.3f
data_8:
    .word 0x3DCCCCCD  # 0.1f
data_C:
    .word 0x3E99999A  # 0.3f
data_10:
    .word 0x00000000
data_14:
    .word 0x00000000
data_18:
    .word 0x00000000
data_1C:
    .word 0x00000000

dll_bss
bss_0: .space 0x20
