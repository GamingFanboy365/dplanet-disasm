# DLL 42 (id 0x2A): unk
# text 0x1660, rodata 0x180, data 0x60, bss 0x20
.include "dll.inc"

dll_header 3, 1, 1
dll_ctor   dll42_ctor
dll_dtor   dll42_dtor
dll_export dll42_func_18  # 0
dll_export dll42_func_194  # 1
dll_export dll42_func_20  # 2
dll_header_end

dll_got
got_import D_8008C958, 0x10
got_import D_8008C950, 0x14
got_import func_80016110, 0x18
got_import func_800155C4, 0x1C
got_import D_8008C9B4, 0x20
dll_gp_relocs
    .word dll42_func_20
    .word dll42_func_194
dll_data_relocs
dll_got_end

dll_text

glabel dll42_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel dll42_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel dll42_func_18
/* 0018 */ jr     $ra
/* 001C */ nop

# export 2
glabel dll42_func_20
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
/* 0048 */ addiu  $v0, $v0, %lo(data_48)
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
/* 0090 */ addiu  $v0, $v0, %lo(data_4C)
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
/* 00D0 */ addiu  $v1, $v1, %lo(data_50)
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
/* 0104 */ lw     $t9, GOT_func_80016110($gp)
/* 0108 */ sll    $a0, $v0, 16
/* 010C */ sra    $t0, $a0, 16
/* 0110 */ jalr   $t9
/* 0114 */ or     $a0, $t0, $zero
/* 0118 */ lw     $gp, 0x18($sp)
/* 011C */ lw     $t2, GOT_D_8008C950($gp)
/* 0120 */ lw     $v1, GOT_data($gp)
/* 0124 */ lw     $at, GOT_data($gp)
/* 0128 */ lbu    $t2, 0x0($t2)
/* 012C */ addiu  $v1, $v1, %lo(data_54)
/* 0130 */ swc1   $f0, %lo(data_5C)($at)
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
/* 0168 */ lw     $t9, GOT_func_80016110($gp)
/* 016C */ sll    $a0, $v0, 16
/* 0170 */ sra    $t5, $a0, 16
/* 0174 */ jalr   $t9
/* 0178 */ or     $a0, $t5, $zero
/* 017C */ lw     $gp, 0x18($sp)
/* 0180 */ lw     $ra, 0x1C($sp)
/* 0184 */ lw     $at, GOT_data($gp)
/* 0188 */ swc1   $f0, %lo(data_58)($at)
/* 018C */ jr     $ra
/* 0190 */ addiu  $sp, $sp, 0x20

# export 1
glabel dll42_func_194
/* 0194 */ lui    $gp, 0x0
/* 0198 */ ori    $gp, $gp, 0x0
/* 019C */ nop
/* 01A0 */ lw     $v0, GOT_data($gp)
/* 01A4 */ addiu  $sp, $sp, -0x98
/* 01A8 */ lui    $at, 0x3F80
/* 01AC */ mtc1   $at, $f2
/* 01B0 */ sw     $ra, 0x1C($sp)
/* 01B4 */ sw     $gp, 0x18($sp)
/* 01B8 */ sw     $a3, 0xA4($sp)
/* 01BC */ addiu  $v0, $v0, %lo(data_40)
/* 01C0 */ lw     $at, GOT_ro($gp)
/* 01C4 */ lwc1   $f4, 0x0($v0)
/* 01C8 */ lwc1   $f6, %lo(ro_C)($at)
/* 01CC */ add.s  $f8, $f4, $f6
/* 01D0 */ swc1   $f8, 0x0($v0)
/* 01D4 */ lwc1   $f10, 0x0($v0)
/* 01D8 */ c.lt.s $f2, $f10
/* 01DC */ nop
/* 01E0 */ bc1f   .L1F4
/* 01E4 */ nop
/* 01E8 */ lw     $at, GOT_ro($gp)
/* 01EC */ lwc1   $f16, %lo(ro_10)($at)
/* 01F0 */ swc1   $f16, 0x0($v0)
.L1F4:
/* 01F4 */ lw     $v0, GOT_data($gp)
/* 01F8 */ lw     $at, GOT_ro($gp)
/* 01FC */ addiu  $v0, $v0, %lo(data_44)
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
/* 0234 */ lw     $t6, 0xA4($sp)
/* 0238 */ b      .L1650
/* 023C */ addiu  $v0, $zero, -0x1
.L240:
/* 0240 */ lui    $at, 0x20
/* 0244 */ and    $t7, $t6, $at
/* 0248 */ beqz   $t7, .L2A0
/* 024C */ sw     $t7, 0x24($sp)
/* 0250 */ bnel   $a2, $zero, .L264
/* 0254 */ lwc1   $f16, 0xC($a2)
/* 0258 */ b      .L1650
/* 025C */ addiu  $v0, $zero, -0x1
/* 0260 */ lwc1   $f16, 0xC($a2)
.L264:
/* 0264 */ lb     $t1, 0xAB($sp)
/* 0268 */ swc1   $f16, 0x4C($sp)
/* 026C */ lwc1   $f18, 0x10($a2)
/* 0270 */ swc1   $f18, 0x50($sp)
/* 0274 */ lwc1   $f4, 0x14($a2)
/* 0278 */ swc1   $f4, 0x54($sp)
/* 027C */ lwc1   $f6, 0x8($a2)
/* 0280 */ swc1   $f6, 0x48($sp)
/* 0284 */ lh     $t8, 0x4($a2)
/* 0288 */ sh     $t8, 0x44($sp)
/* 028C */ lh     $t9, 0x2($a2)
/* 0290 */ sh     $t9, 0x42($sp)
/* 0294 */ lh     $t0, 0x0($a2)
/* 0298 */ sb     $t1, 0x96($sp)
/* 029C */ sh     $t0, 0x40($sp)
.L2A0:
/* 02A0 */ mtc1   $zero, $f0
/* 02A4 */ addiu  $t0, $a1, -0x3B5
/* 02A8 */ addiu  $t2, $zero, -0x1
/* 02AC */ addiu  $t3, $zero, 0xFF
/* 02B0 */ ori    $t4, $zero, 0xFFFF
/* 02B4 */ ori    $t5, $zero, 0xFFFF
/* 02B8 */ ori    $t6, $zero, 0xFFFF
/* 02BC */ ori    $t7, $zero, 0xFFFF
/* 02C0 */ ori    $t8, $zero, 0xFFFF
/* 02C4 */ ori    $t9, $zero, 0xFFFF
/* 02C8 */ sltiu  $at, $t0, 0x18
/* 02CC */ sw     $zero, 0x78($sp)
/* 02D0 */ sw     $zero, 0x7C($sp)
/* 02D4 */ sb     $a1, 0x92($sp)
/* 02D8 */ sw     $a0, 0x34($sp)
/* 02DC */ sw     $zero, 0x3C($sp)
/* 02E0 */ sw     $t2, 0x38($sp)
/* 02E4 */ sb     $t3, 0x94($sp)
/* 02E8 */ sb     $zero, 0x95($sp)
/* 02EC */ sh     $zero, 0x76($sp)
/* 02F0 */ sh     $t4, 0x8C($sp)
/* 02F4 */ sh     $t5, 0x8E($sp)
/* 02F8 */ sh     $t6, 0x90($sp)
/* 02FC */ sw     $t7, 0x80($sp)
/* 0300 */ sw     $t8, 0x84($sp)
/* 0304 */ sw     $t9, 0x88($sp)
/* 0308 */ sh     $zero, 0x74($sp)
/* 030C */ swc1   $f0, 0x64($sp)
/* 0310 */ swc1   $f0, 0x68($sp)
/* 0314 */ swc1   $f0, 0x6C($sp)
/* 0318 */ swc1   $f0, 0x58($sp)
/* 031C */ swc1   $f0, 0x5C($sp)
/* 0320 */ swc1   $f0, 0x60($sp)
/* 0324 */ beqz   $at, .L1580
/* 0328 */ swc1   $f0, 0x70($sp)
/* 032C */ lw     $at, GOT_ro($gp)
/* 0330 */ sll    $t0, $t0, 2
/* 0334 */ addu   $at, $at, $t0
/* 0338 */ lw     $t0, %lo(jtbl_1C)($at)
/* 033C */ addu   $t0, $t0, $gp
/* 0340 */ jr     $t0
/* 0344 */ nop
.L348:
/* 0348 */ bnez   $a2, .L374
/* 034C */ nop
/* 0350 */ lw     $v0, GOT_bss($gp)
/* 0354 */ addiu  $a2, $v0, %lo(bss_0)
/* 0358 */ swc1   $f0, 0xC($a2)
/* 035C */ swc1   $f0, 0x10($a2)
/* 0360 */ swc1   $f0, 0x14($a2)
/* 0364 */ swc1   $f2, 0x8($a2)
/* 0368 */ sh     $zero, 0x0($a2)
/* 036C */ sh     $zero, 0x2($a2)
/* 0370 */ sh     $zero, 0x4($a2)
.L374:
/* 0374 */ beql   $a2, $zero, .L394
/* 0378 */ mtc1   $zero, $f2
/* 037C */ lwc1   $f8, 0xC($a2)
/* 0380 */ swc1   $f8, 0x64($sp)
/* 0384 */ lwc1   $f10, 0x14($a2)
/* 0388 */ b      .L3A0
/* 038C */ swc1   $f10, 0x6C($sp)
/* 0390 */ mtc1   $zero, $f2
.L394:
/* 0394 */ nop
/* 0398 */ swc1   $f2, 0x64($sp)
/* 039C */ swc1   $f2, 0x6C($sp)
.L3A0:
/* 03A0 */ lw     $t9, GOT_func_800155C4($gp)
/* 03A4 */ swc1   $f0, 0x68($sp)
/* 03A8 */ addiu  $a0, $zero, 0xF
/* 03AC */ jalr   $t9
/* 03B0 */ addiu  $a1, $zero, 0x23
/* 03B4 */ lw     $gp, 0x18($sp)
/* 03B8 */ mtc1   $v0, $f16
/* 03BC */ addiu  $a0, $zero, 0x6
/* 03C0 */ lw     $at, GOT_ro($gp)
/* 03C4 */ cvt.s.w $f18, $f16
/* 03C8 */ lw     $t9, GOT_func_800155C4($gp)
/* 03CC */ lwc1   $f4, %lo(ro_7C)($at)
/* 03D0 */ addiu  $a1, $zero, 0xA
/* 03D4 */ mul.s  $f6, $f18, $f4
/* 03D8 */ jalr   $t9
/* 03DC */ swc1   $f6, 0x5C($sp)
/* 03E0 */ lw     $gp, 0x18($sp)
/* 03E4 */ mtc1   $v0, $f8
/* 03E8 */ addiu  $t1, $zero, 0x3C
/* 03EC */ lw     $at, GOT_ro($gp)
/* 03F0 */ cvt.s.w $f10, $f8
/* 03F4 */ sw     $t1, 0x3C($sp)
/* 03F8 */ lwc1   $f16, %lo(ro_80)($at)
/* 03FC */ lui    $t3, 0x8018
/* 0400 */ addiu  $t2, $zero, 0xFF
/* 0404 */ ori    $t3, $t3, 0x100
/* 0408 */ mul.s  $f18, $f10, $f16
/* 040C */ addiu  $t4, $zero, 0x5F
/* 0410 */ ori    $t5, $zero, 0xFFFF
/* 0414 */ ori    $t6, $zero, 0xFFFF
/* 0418 */ addiu  $t7, $zero, 0x63BF
/* 041C */ ori    $t8, $zero, 0xFFFF
/* 0420 */ ori    $t9, $zero, 0xFFFF
/* 0424 */ ori    $t0, $zero, 0xB1DF
/* 0428 */ addiu  $t1, $zero, 0x20
/* 042C */ swc1   $f18, 0x70($sp)
/* 0430 */ sb     $t2, 0x94($sp)
/* 0434 */ sw     $t3, 0x78($sp)
/* 0438 */ sh     $t4, 0x76($sp)
/* 043C */ sh     $t5, 0x8C($sp)
/* 0440 */ sh     $t6, 0x8E($sp)
/* 0444 */ sh     $t7, 0x90($sp)
/* 0448 */ sw     $t8, 0x80($sp)
/* 044C */ sw     $t9, 0x84($sp)
/* 0450 */ sw     $t0, 0x88($sp)
/* 0454 */ b      .L1588
/* 0458 */ sw     $t1, 0x7C($sp)
.L45C:
/* 045C */ lw     $t9, GOT_func_800155C4($gp)
/* 0460 */ addiu  $a0, $zero, -0xA
/* 0464 */ addiu  $a1, $zero, 0xA
/* 0468 */ jalr   $t9
/* 046C */ nop
/* 0470 */ mtc1   $v0, $f4
/* 0474 */ lw     $gp, 0x18($sp)
/* 0478 */ addiu  $a0, $zero, -0xA
/* 047C */ cvt.s.w $f6, $f4
/* 0480 */ lw     $t9, GOT_func_800155C4($gp)
/* 0484 */ addiu  $a1, $zero, 0xA
/* 0488 */ jalr   $t9
/* 048C */ swc1   $f6, 0x64($sp)
/* 0490 */ mtc1   $v0, $f8
/* 0494 */ lw     $gp, 0x18($sp)
/* 0498 */ addiu  $a0, $zero, 0x1E
/* 049C */ cvt.s.w $f10, $f8
/* 04A0 */ lw     $t9, GOT_func_800155C4($gp)
/* 04A4 */ addiu  $a1, $zero, 0x64
/* 04A8 */ jalr   $t9
/* 04AC */ swc1   $f10, 0x6C($sp)
/* 04B0 */ mtc1   $v0, $f16
/* 04B4 */ lui    $at, 0x4248
/* 04B8 */ mtc1   $at, $f4
/* 04BC */ cvt.s.w $f18, $f16
/* 04C0 */ lw     $gp, 0x18($sp)
/* 04C4 */ addiu  $a0, $zero, -0x14
/* 04C8 */ addiu  $a1, $zero, 0x14
/* 04CC */ lw     $t9, GOT_func_800155C4($gp)
/* 04D0 */ add.s  $f6, $f18, $f4
/* 04D4 */ jalr   $t9
/* 04D8 */ swc1   $f6, 0x68($sp)
/* 04DC */ lw     $gp, 0x18($sp)
/* 04E0 */ mtc1   $v0, $f8
/* 04E4 */ addiu  $a0, $zero, -0x14
/* 04E8 */ lw     $at, GOT_ro($gp)
/* 04EC */ cvt.s.w $f10, $f8
/* 04F0 */ lw     $t9, GOT_func_800155C4($gp)
/* 04F4 */ lwc1   $f16, %lo(ro_84)($at)
/* 04F8 */ addiu  $a1, $zero, 0x14
/* 04FC */ mul.s  $f18, $f10, $f16
/* 0500 */ jalr   $t9
/* 0504 */ swc1   $f18, 0x58($sp)
/* 0508 */ lw     $gp, 0x18($sp)
/* 050C */ mtc1   $v0, $f4
/* 0510 */ or     $a0, $zero, $zero
/* 0514 */ lw     $at, GOT_ro($gp)
/* 0518 */ cvt.s.w $f6, $f4
/* 051C */ lw     $t9, GOT_func_800155C4($gp)
/* 0520 */ lwc1   $f8, %lo(ro_88)($at)
/* 0524 */ addiu  $a1, $zero, 0x32
/* 0528 */ mul.s  $f10, $f6, $f8
/* 052C */ jalr   $t9
/* 0530 */ swc1   $f10, 0x60($sp)
/* 0534 */ lw     $gp, 0x18($sp)
/* 0538 */ mtc1   $v0, $f16
/* 053C */ addiu  $a0, $zero, 0x14
/* 0540 */ lw     $at, GOT_ro($gp)
/* 0544 */ cvt.s.w $f18, $f16
/* 0548 */ lw     $t9, GOT_func_800155C4($gp)
/* 054C */ lwc1   $f4, %lo(ro_8C)($at)
/* 0550 */ addiu  $a1, $zero, 0x50
/* 0554 */ mul.s  $f6, $f18, $f4
/* 0558 */ jalr   $t9
/* 055C */ swc1   $f6, 0x5C($sp)
/* 0560 */ lw     $gp, 0x18($sp)
/* 0564 */ mtc1   $v0, $f8
/* 0568 */ or     $a0, $zero, $zero
/* 056C */ lw     $at, GOT_ro($gp)
/* 0570 */ cvt.s.w $f10, $f8
/* 0574 */ lw     $t9, GOT_func_800155C4($gp)
/* 0578 */ lwc1   $f16, %lo(ro_90)($at)
/* 057C */ addiu  $a1, $zero, 0x118
/* 0580 */ mul.s  $f18, $f10, $f16
/* 0584 */ jalr   $t9
/* 0588 */ swc1   $f18, 0x70($sp)
/* 058C */ lui    $t4, 0x8100
/* 0590 */ addiu  $t2, $v0, 0xB4
/* 0594 */ addiu  $t3, $zero, 0xFE
/* 0598 */ ori    $t4, $t4, 0x8000
/* 059C */ addiu  $t5, $zero, 0x284
/* 05A0 */ addiu  $t6, $zero, 0x208
/* 05A4 */ sw     $t2, 0x3C($sp)
/* 05A8 */ lw     $gp, 0x18($sp)
/* 05AC */ sb     $t3, 0x94($sp)
/* 05B0 */ sw     $t4, 0x78($sp)
/* 05B4 */ sw     $t5, 0x38($sp)
/* 05B8 */ b      .L1588
/* 05BC */ sh     $t6, 0x76($sp)
.L5C0:
/* 05C0 */ bnez   $a2, .L5EC
/* 05C4 */ addiu  $t7, $zero, 0x96
/* 05C8 */ lw     $v0, GOT_bss($gp)
/* 05CC */ addiu  $a2, $v0, %lo(bss_0)
/* 05D0 */ swc1   $f0, 0xC($a2)
/* 05D4 */ swc1   $f0, 0x10($a2)
/* 05D8 */ swc1   $f0, 0x14($a2)
/* 05DC */ swc1   $f2, 0x8($a2)
/* 05E0 */ sh     $zero, 0x0($a2)
/* 05E4 */ sh     $zero, 0x2($a2)
/* 05E8 */ sh     $zero, 0x4($a2)
.L5EC:
/* 05EC */ beqz   $a2, .L60C
/* 05F0 */ addiu  $t8, $zero, 0xFF
/* 05F4 */ lwc1   $f4, 0xC($a2)
/* 05F8 */ swc1   $f4, 0x64($sp)
/* 05FC */ lwc1   $f6, 0x10($a2)
/* 0600 */ swc1   $f6, 0x68($sp)
/* 0604 */ lwc1   $f8, 0x14($a2)
/* 0608 */ swc1   $f8, 0x6C($sp)
.L60C:
/* 060C */ lw     $at, GOT_ro($gp)
/* 0610 */ lui    $t9, 0x800
/* 0614 */ ori    $t9, $t9, 0x201
/* 0618 */ lwc1   $f10, %lo(ro_94)($at)
/* 061C */ addiu  $t0, $zero, 0x62
/* 0620 */ sw     $t7, 0x3C($sp)
/* 0624 */ sb     $t8, 0x94($sp)
/* 0628 */ sw     $t9, 0x78($sp)
/* 062C */ sh     $t0, 0x76($sp)
/* 0630 */ b      .L1588
/* 0634 */ swc1   $f10, 0x70($sp)
.L638:
/* 0638 */ bnel   $a2, $zero, .L668
/* 063C */ lwc1   $f16, 0xC($a2)
/* 0640 */ lw     $v0, GOT_bss($gp)
/* 0644 */ addiu  $a2, $v0, %lo(bss_0)
/* 0648 */ swc1   $f0, 0xC($a2)
/* 064C */ swc1   $f0, 0x10($a2)
/* 0650 */ swc1   $f0, 0x14($a2)
/* 0654 */ swc1   $f2, 0x8($a2)
/* 0658 */ sh     $zero, 0x0($a2)
/* 065C */ sh     $zero, 0x2($a2)
/* 0660 */ sh     $zero, 0x4($a2)
/* 0664 */ lwc1   $f16, 0xC($a2)
.L668:
/* 0668 */ lw     $t9, GOT_func_800155C4($gp)
/* 066C */ addiu  $a0, $zero, 0x1
/* 0670 */ swc1   $f16, 0x64($sp)
/* 0674 */ lwc1   $f18, 0x10($a2)
/* 0678 */ addiu  $a1, $zero, 0x4
/* 067C */ swc1   $f18, 0x68($sp)
/* 0680 */ lwc1   $f4, 0x14($a2)
/* 0684 */ jalr   $t9
/* 0688 */ swc1   $f4, 0x6C($sp)
/* 068C */ lw     $gp, 0x18($sp)
/* 0690 */ mtc1   $v0, $f6
/* 0694 */ or     $a0, $zero, $zero
/* 0698 */ lw     $at, GOT_ro($gp)
/* 069C */ cvt.s.w $f8, $f6
/* 06A0 */ lw     $t9, GOT_func_800155C4($gp)
/* 06A4 */ lwc1   $f10, %lo(ro_98)($at)
/* 06A8 */ addiu  $a1, $zero, 0xA
/* 06AC */ mul.s  $f16, $f8, $f10
/* 06B0 */ jalr   $t9
/* 06B4 */ swc1   $f16, 0x5C($sp)
/* 06B8 */ lw     $gp, 0x18($sp)
/* 06BC */ mtc1   $v0, $f18
/* 06C0 */ lui    $t2, 0x10
/* 06C4 */ lw     $at, GOT_ro($gp)
/* 06C8 */ cvt.s.w $f4, $f18
/* 06CC */ addiu  $t1, $zero, 0xA0
/* 06D0 */ lwc1   $f6, %lo(ro_9C)($at)
/* 06D4 */ lw     $at, GOT_ro($gp)
/* 06D8 */ ori    $t2, $t2, 0x201
/* 06DC */ addiu  $t3, $zero, 0x63
/* 06E0 */ mul.s  $f8, $f4, $f6
/* 06E4 */ lwc1   $f10, %lo(ro_A0)($at)
/* 06E8 */ sw     $t1, 0x3C($sp)
/* 06EC */ sb     $zero, 0x95($sp)
/* 06F0 */ sw     $t2, 0x78($sp)
/* 06F4 */ sh     $t3, 0x76($sp)
/* 06F8 */ add.s  $f16, $f8, $f10
/* 06FC */ b      .L1588
/* 0700 */ swc1   $f16, 0x70($sp)
.L704:
/* 0704 */ lw     $t9, GOT_func_800155C4($gp)
/* 0708 */ addiu  $a0, $zero, -0x32
/* 070C */ addiu  $a1, $zero, 0x32
/* 0710 */ jalr   $t9
/* 0714 */ nop
/* 0718 */ lw     $gp, 0x18($sp)
/* 071C */ mtc1   $v0, $f18
/* 0720 */ addiu  $a0, $zero, 0x1E
/* 0724 */ lw     $at, GOT_ro($gp)
/* 0728 */ cvt.s.w $f4, $f18
/* 072C */ lw     $t9, GOT_func_800155C4($gp)
/* 0730 */ lwc1   $f6, %lo(ro_A4)($at)
/* 0734 */ addiu  $a1, $zero, 0x32
/* 0738 */ mul.s  $f8, $f4, $f6
/* 073C */ jalr   $t9
/* 0740 */ swc1   $f8, 0x58($sp)
/* 0744 */ lw     $gp, 0x18($sp)
/* 0748 */ mtc1   $v0, $f10
/* 074C */ addiu  $a0, $zero, -0x32
/* 0750 */ lw     $at, GOT_ro($gp)
/* 0754 */ cvt.s.w $f16, $f10
/* 0758 */ lw     $t9, GOT_func_800155C4($gp)
/* 075C */ lwc1   $f18, %lo(ro_A8)($at)
/* 0760 */ addiu  $a1, $zero, 0x32
/* 0764 */ mul.s  $f4, $f16, $f18
/* 0768 */ jalr   $t9
/* 076C */ swc1   $f4, 0x5C($sp)
/* 0770 */ lw     $gp, 0x18($sp)
/* 0774 */ mtc1   $v0, $f6
/* 0778 */ addiu  $a0, $zero, -0xA
/* 077C */ lw     $at, GOT_ro($gp)
/* 0780 */ cvt.s.w $f8, $f6
/* 0784 */ lw     $t9, GOT_func_800155C4($gp)
/* 0788 */ lwc1   $f10, %lo(ro_AC)($at)
/* 078C */ addiu  $a1, $zero, 0xA
/* 0790 */ mul.s  $f16, $f8, $f10
/* 0794 */ jalr   $t9
/* 0798 */ swc1   $f16, 0x60($sp)
/* 079C */ mtc1   $v0, $f18
/* 07A0 */ lui    $at, 0x3F00
/* 07A4 */ mtc1   $at, $f6
/* 07A8 */ cvt.s.w $f4, $f18
/* 07AC */ lw     $gp, 0x18($sp)
/* 07B0 */ addiu  $a0, $zero, -0xA
/* 07B4 */ addiu  $a1, $zero, 0xA
/* 07B8 */ lw     $t9, GOT_func_800155C4($gp)
/* 07BC */ mul.s  $f8, $f4, $f6
/* 07C0 */ jalr   $t9
/* 07C4 */ swc1   $f8, 0x64($sp)
/* 07C8 */ mtc1   $v0, $f10
/* 07CC */ lui    $at, 0x3F00
/* 07D0 */ mtc1   $at, $f18
/* 07D4 */ cvt.s.w $f16, $f10
/* 07D8 */ lw     $gp, 0x18($sp)
/* 07DC */ addiu  $a0, $zero, -0xA
/* 07E0 */ addiu  $a1, $zero, 0xA
/* 07E4 */ lw     $t9, GOT_func_800155C4($gp)
/* 07E8 */ mul.s  $f4, $f16, $f18
/* 07EC */ jalr   $t9
/* 07F0 */ swc1   $f4, 0x68($sp)
/* 07F4 */ mtc1   $v0, $f6
/* 07F8 */ lui    $at, 0x3F00
/* 07FC */ mtc1   $at, $f10
/* 0800 */ cvt.s.w $f8, $f6
/* 0804 */ lw     $gp, 0x18($sp)
/* 0808 */ or     $a0, $zero, $zero
/* 080C */ addiu  $a1, $zero, 0x14
/* 0810 */ lw     $t9, GOT_func_800155C4($gp)
/* 0814 */ mul.s  $f16, $f8, $f10
/* 0818 */ jalr   $t9
/* 081C */ swc1   $f16, 0x6C($sp)
/* 0820 */ lw     $gp, 0x18($sp)
/* 0824 */ lui    $t6, 0x18
/* 0828 */ addiu  $t4, $v0, 0x1E
/* 082C */ lw     $t9, GOT_func_800155C4($gp)
/* 0830 */ addiu  $t5, $zero, 0xA5
/* 0834 */ ori    $t6, $t6, 0x108
/* 0838 */ sw     $t4, 0x3C($sp)
/* 083C */ sb     $zero, 0x95($sp)
/* 0840 */ sb     $t5, 0x94($sp)
/* 0844 */ sw     $t6, 0x78($sp)
/* 0848 */ addiu  $a0, $zero, 0x28
/* 084C */ jalr   $t9
/* 0850 */ addiu  $a1, $zero, 0x50
/* 0854 */ lw     $gp, 0x18($sp)
/* 0858 */ mtc1   $v0, $f18
/* 085C */ addiu  $t7, $zero, 0x167
/* 0860 */ lw     $at, GOT_ro($gp)
/* 0864 */ cvt.s.w $f4, $f18
/* 0868 */ sh     $t7, 0x76($sp)
/* 086C */ lwc1   $f6, %lo(ro_B0)($at)
/* 0870 */ mul.s  $f8, $f4, $f6
/* 0874 */ b      .L1588
/* 0878 */ swc1   $f8, 0x70($sp)
.L87C:
/* 087C */ lw     $at, GOT_ro($gp)
/* 0880 */ lw     $t9, GOT_func_800155C4($gp)
/* 0884 */ addiu  $a0, $zero, 0x32
/* 0888 */ lwc1   $f10, %lo(ro_B4)($at)
/* 088C */ addiu  $a1, $zero, 0x64
/* 0890 */ jalr   $t9
/* 0894 */ swc1   $f10, 0x70($sp)
/* 0898 */ lui    $t9, 0x118
/* 089C */ addiu  $t8, $zero, 0x7F
/* 08A0 */ ori    $t9, $t9, 0x100
/* 08A4 */ addiu  $t0, $zero, 0x2B
/* 08A8 */ lw     $gp, 0x18($sp)
/* 08AC */ sw     $v0, 0x3C($sp)
/* 08B0 */ sb     $t8, 0x94($sp)
/* 08B4 */ sw     $t9, 0x78($sp)
/* 08B8 */ b      .L1588
/* 08BC */ sh     $t0, 0x76($sp)
.L8C0:
/* 08C0 */ lw     $t9, GOT_func_800155C4($gp)
/* 08C4 */ addiu  $a0, $zero, -0x32
/* 08C8 */ addiu  $a1, $zero, 0x32
/* 08CC */ jalr   $t9
/* 08D0 */ nop
/* 08D4 */ lw     $gp, 0x18($sp)
/* 08D8 */ mtc1   $v0, $f16
/* 08DC */ addiu  $a0, $zero, 0x1E
/* 08E0 */ lw     $at, GOT_ro($gp)
/* 08E4 */ cvt.s.w $f18, $f16
/* 08E8 */ lw     $t9, GOT_func_800155C4($gp)
/* 08EC */ lwc1   $f4, %lo(ro_B8)($at)
/* 08F0 */ addiu  $a1, $zero, 0x32
/* 08F4 */ mul.s  $f6, $f18, $f4
/* 08F8 */ jalr   $t9
/* 08FC */ swc1   $f6, 0x58($sp)
/* 0900 */ lw     $gp, 0x18($sp)
/* 0904 */ mtc1   $v0, $f8
/* 0908 */ addiu  $a0, $zero, -0x32
/* 090C */ lw     $at, GOT_ro($gp)
/* 0910 */ cvt.s.w $f10, $f8
/* 0914 */ lw     $t9, GOT_func_800155C4($gp)
/* 0918 */ lwc1   $f16, %lo(ro_BC)($at)
/* 091C */ addiu  $a1, $zero, 0x32
/* 0920 */ mul.s  $f18, $f10, $f16
/* 0924 */ jalr   $t9
/* 0928 */ swc1   $f18, 0x5C($sp)
/* 092C */ lw     $gp, 0x18($sp)
/* 0930 */ mtc1   $v0, $f4
/* 0934 */ or     $a0, $zero, $zero
/* 0938 */ lw     $at, GOT_ro($gp)
/* 093C */ cvt.s.w $f6, $f4
/* 0940 */ lw     $t9, GOT_func_800155C4($gp)
/* 0944 */ lwc1   $f8, %lo(ro_C0)($at)
/* 0948 */ addiu  $a1, $zero, 0x64
/* 094C */ mul.s  $f10, $f6, $f8
/* 0950 */ jalr   $t9
/* 0954 */ swc1   $f10, 0x60($sp)
/* 0958 */ lw     $gp, 0x18($sp)
/* 095C */ mtc1   $v0, $f16
/* 0960 */ addiu  $a0, $zero, 0x32
/* 0964 */ lw     $at, GOT_ro($gp)
/* 0968 */ cvt.s.w $f18, $f16
/* 096C */ lw     $t9, GOT_func_800155C4($gp)
/* 0970 */ lwc1   $f4, %lo(ro_C4)($at)
/* 0974 */ lw     $at, GOT_ro($gp)
/* 0978 */ addiu  $a1, $zero, 0x46
/* 097C */ mul.s  $f6, $f18, $f4
/* 0980 */ lwc1   $f8, %lo(ro_C8)($at)
/* 0984 */ add.s  $f10, $f6, $f8
/* 0988 */ jalr   $t9
/* 098C */ swc1   $f10, 0x70($sp)
/* 0990 */ lui    $t2, 0x118
/* 0994 */ addiu  $t1, $zero, 0x7F
/* 0998 */ ori    $t2, $t2, 0x100
/* 099C */ addiu  $t3, $zero, 0x2B
/* 09A0 */ lw     $gp, 0x18($sp)
/* 09A4 */ sw     $v0, 0x3C($sp)
/* 09A8 */ sb     $t1, 0x94($sp)
/* 09AC */ sw     $t2, 0x78($sp)
/* 09B0 */ b      .L1588
/* 09B4 */ sh     $t3, 0x76($sp)
.L9B8:
/* 09B8 */ beqz   $a2, .L9C8
/* 09BC */ addiu  $t4, $zero, 0xF
/* 09C0 */ lwc1   $f16, 0x10($a2)
/* 09C4 */ swc1   $f16, 0x68($sp)
.L9C8:
/* 09C8 */ beqz   $a2, .L9E8
/* 09CC */ addiu  $t5, $zero, 0x7F
/* 09D0 */ lw     $at, GOT_ro($gp)
/* 09D4 */ lwc1   $f18, 0x8($a2)
/* 09D8 */ lwc1   $f4, %lo(ro_CC)($at)
/* 09DC */ mul.s  $f6, $f18, $f4
/* 09E0 */ b      .L9F4
/* 09E4 */ swc1   $f6, 0x70($sp)
.L9E8:
/* 09E8 */ lw     $at, GOT_ro($gp)
/* 09EC */ lwc1   $f8, %lo(ro_D0)($at)
/* 09F0 */ swc1   $f8, 0x70($sp)
.L9F4:
/* 09F4 */ sb     $t5, 0x94($sp)
/* 09F8 */ sw     $t4, 0x3C($sp)
/* 09FC */ lui    $t6, 0x8
/* 0A00 */ lui    $t5, 0x200
/* 0A04 */ ori    $t6, $t6, 0x210
/* 0A08 */ addiu  $t7, $zero, 0x4F9
/* 0A0C */ addiu  $t8, $zero, 0x20
/* 0A10 */ ori    $t9, $zero, 0xFF00
/* 0A14 */ ori    $t0, $zero, 0xFF00
/* 0A18 */ ori    $t1, $zero, 0xFF00
/* 0A1C */ ori    $t2, $zero, 0xFF00
/* 0A20 */ ori    $t3, $zero, 0xFF00
/* 0A24 */ ori    $t4, $zero, 0xFF00
/* 0A28 */ ori    $t5, $t5, 0x20
/* 0A2C */ sw     $t6, 0x78($sp)
/* 0A30 */ sh     $t7, 0x76($sp)
/* 0A34 */ sb     $t8, 0x95($sp)
/* 0A38 */ sh     $t9, 0x8C($sp)
/* 0A3C */ sh     $t0, 0x8E($sp)
/* 0A40 */ sh     $t1, 0x90($sp)
/* 0A44 */ sw     $t2, 0x80($sp)
/* 0A48 */ sw     $t3, 0x84($sp)
/* 0A4C */ sw     $t4, 0x88($sp)
/* 0A50 */ b      .L1588
/* 0A54 */ sw     $t5, 0x7C($sp)
.LA58:
/* 0A58 */ beql   $a2, $zero, .LA78
/* 0A5C */ mtc1   $zero, $f2
/* 0A60 */ lwc1   $f10, 0xC($a2)
/* 0A64 */ swc1   $f10, 0x64($sp)
/* 0A68 */ lwc1   $f16, 0x14($a2)
/* 0A6C */ b      .LA84
/* 0A70 */ swc1   $f16, 0x6C($sp)
/* 0A74 */ mtc1   $zero, $f2
.LA78:
/* 0A78 */ nop
/* 0A7C */ swc1   $f2, 0x64($sp)
/* 0A80 */ swc1   $f2, 0x6C($sp)
.LA84:
/* 0A84 */ lw     $t9, GOT_func_800155C4($gp)
/* 0A88 */ swc1   $f0, 0x68($sp)
/* 0A8C */ addiu  $a0, $zero, 0x6
/* 0A90 */ jalr   $t9
/* 0A94 */ addiu  $a1, $zero, 0x14
/* 0A98 */ lw     $gp, 0x18($sp)
/* 0A9C */ mtc1   $v0, $f18
/* 0AA0 */ addiu  $t6, $zero, 0x3C
/* 0AA4 */ lw     $at, GOT_ro($gp)
/* 0AA8 */ cvt.s.w $f4, $f18
/* 0AAC */ sw     $t6, 0x3C($sp)
/* 0AB0 */ lwc1   $f6, %lo(ro_D4)($at)
/* 0AB4 */ lui    $t8, 0x8018
/* 0AB8 */ addiu  $t7, $zero, 0xFF
/* 0ABC */ ori    $t8, $t8, 0x108
/* 0AC0 */ mul.s  $f8, $f4, $f6
/* 0AC4 */ addiu  $t9, $zero, 0x5F
/* 0AC8 */ ori    $t0, $zero, 0xFFFF
/* 0ACC */ ori    $t1, $zero, 0xFFFF
/* 0AD0 */ addiu  $t2, $zero, 0x63BF
/* 0AD4 */ ori    $t3, $zero, 0xFFFF
/* 0AD8 */ ori    $t4, $zero, 0xFFFF
/* 0ADC */ ori    $t5, $zero, 0xB1DF
/* 0AE0 */ addiu  $t6, $zero, 0x20
/* 0AE4 */ swc1   $f8, 0x70($sp)
/* 0AE8 */ sb     $t7, 0x94($sp)
/* 0AEC */ sw     $t8, 0x78($sp)
/* 0AF0 */ sh     $t9, 0x76($sp)
/* 0AF4 */ sh     $t0, 0x8C($sp)
/* 0AF8 */ sh     $t1, 0x8E($sp)
/* 0AFC */ sh     $t2, 0x90($sp)
/* 0B00 */ sw     $t3, 0x80($sp)
/* 0B04 */ sw     $t4, 0x84($sp)
/* 0B08 */ sw     $t5, 0x88($sp)
/* 0B0C */ b      .L1588
/* 0B10 */ sw     $t6, 0x7C($sp)
.LB14:
/* 0B14 */ beql   $a2, $zero, .LB34
/* 0B18 */ mtc1   $zero, $f2
/* 0B1C */ lwc1   $f10, 0xC($a2)
/* 0B20 */ swc1   $f10, 0x64($sp)
/* 0B24 */ lwc1   $f16, 0x14($a2)
/* 0B28 */ b      .LB40
/* 0B2C */ swc1   $f16, 0x6C($sp)
/* 0B30 */ mtc1   $zero, $f2
.LB34:
/* 0B34 */ nop
/* 0B38 */ swc1   $f2, 0x64($sp)
/* 0B3C */ swc1   $f2, 0x6C($sp)
.LB40:
/* 0B40 */ lw     $t9, GOT_func_800155C4($gp)
/* 0B44 */ addiu  $a0, $zero, -0x28
/* 0B48 */ addiu  $a1, $zero, 0x28
/* 0B4C */ jalr   $t9
/* 0B50 */ nop
/* 0B54 */ lw     $gp, 0x18($sp)
/* 0B58 */ mtc1   $v0, $f18
/* 0B5C */ addiu  $a0, $zero, -0x28
/* 0B60 */ lw     $at, GOT_ro($gp)
/* 0B64 */ cvt.s.w $f4, $f18
/* 0B68 */ lw     $t9, GOT_func_800155C4($gp)
/* 0B6C */ lwc1   $f6, %lo(ro_D8)($at)
/* 0B70 */ addiu  $a1, $zero, 0x28
/* 0B74 */ mul.s  $f8, $f4, $f6
/* 0B78 */ jalr   $t9
/* 0B7C */ swc1   $f8, 0x60($sp)
/* 0B80 */ lw     $gp, 0x18($sp)
/* 0B84 */ mtc1   $v0, $f10
/* 0B88 */ or     $a0, $zero, $zero
/* 0B8C */ lw     $at, GOT_ro($gp)
/* 0B90 */ cvt.s.w $f16, $f10
/* 0B94 */ lw     $t9, GOT_func_800155C4($gp)
/* 0B98 */ lwc1   $f18, %lo(ro_DC)($at)
/* 0B9C */ addiu  $a1, $zero, 0x28
/* 0BA0 */ mul.s  $f4, $f16, $f18
/* 0BA4 */ jalr   $t9
/* 0BA8 */ swc1   $f4, 0x58($sp)
/* 0BAC */ lw     $gp, 0x18($sp)
/* 0BB0 */ mtc1   $v0, $f6
/* 0BB4 */ lui    $t9, 0x8100
/* 0BB8 */ lw     $at, GOT_ro($gp)
/* 0BBC */ cvt.s.w $f8, $f6
/* 0BC0 */ sw     $t9, 0x78($sp)
/* 0BC4 */ lwc1   $f10, %lo(ro_E0)($at)
/* 0BC8 */ lw     $at, GOT_ro($gp)
/* 0BCC */ lw     $t9, GOT_func_800155C4($gp)
/* 0BD0 */ addiu  $t7, $zero, 0xFF
/* 0BD4 */ mul.s  $f16, $f8, $f10
/* 0BD8 */ lwc1   $f18, %lo(ro_E4)($at)
/* 0BDC */ addiu  $t8, $zero, 0x8C
/* 0BE0 */ lui    $t0, 0x20
/* 0BE4 */ addiu  $t1, $zero, 0x26D
/* 0BE8 */ sb     $t7, 0x94($sp)
/* 0BEC */ sw     $t8, 0x3C($sp)
/* 0BF0 */ swc1   $f16, 0x5C($sp)
/* 0BF4 */ sw     $t0, 0x7C($sp)
/* 0BF8 */ sh     $t1, 0x76($sp)
/* 0BFC */ or     $a0, $zero, $zero
/* 0C00 */ addiu  $a1, $zero, 0x3
/* 0C04 */ jalr   $t9
/* 0C08 */ swc1   $f18, 0x70($sp)
/* 0C0C */ addiu  $at, $zero, 0x3
/* 0C10 */ bne    $v0, $at, .L1588
/* 0C14 */ lw     $gp, 0x18($sp)
/* 0C18 */ lw     $t9, GOT_func_800155C4($gp)
/* 0C1C */ addiu  $a0, $zero, 0x1
/* 0C20 */ addiu  $a1, $zero, 0x4
/* 0C24 */ jalr   $t9
/* 0C28 */ nop
/* 0C2C */ lw     $gp, 0x18($sp)
/* 0C30 */ mtc1   $v0, $f4
/* 0C34 */ lw     $t2, 0x78($sp)
/* 0C38 */ lw     $at, GOT_ro($gp)
/* 0C3C */ cvt.s.w $f6, $f4
/* 0C40 */ addiu  $t4, $zero, 0x2B
/* 0C44 */ lwc1   $f8, %lo(ro_E8)($at)
/* 0C48 */ lui    $at, 0x10
/* 0C4C */ ori    $at, $at, 0x100
/* 0C50 */ addiu  $t5, $zero, 0x9B
/* 0C54 */ mul.s  $f10, $f6, $f8
/* 0C58 */ or     $t3, $t2, $at
/* 0C5C */ sw     $t3, 0x78($sp)
/* 0C60 */ sh     $t4, 0x76($sp)
/* 0C64 */ sb     $t5, 0x94($sp)
/* 0C68 */ b      .L1588
/* 0C6C */ swc1   $f10, 0x70($sp)
.LC70:
/* 0C70 */ bnez   $a2, .LC9C
/* 0C74 */ nop
/* 0C78 */ lw     $v0, GOT_bss($gp)
/* 0C7C */ addiu  $a2, $v0, %lo(bss_0)
/* 0C80 */ swc1   $f0, 0xC($a2)
/* 0C84 */ swc1   $f0, 0x10($a2)
/* 0C88 */ swc1   $f0, 0x14($a2)
/* 0C8C */ swc1   $f2, 0x8($a2)
/* 0C90 */ sh     $zero, 0x0($a2)
/* 0C94 */ sh     $zero, 0x2($a2)
/* 0C98 */ sh     $zero, 0x4($a2)
.LC9C:
/* 0C9C */ beqz   $a2, .LCC0
/* 0CA0 */ nop
/* 0CA4 */ lwc1   $f16, 0xC($a2)
/* 0CA8 */ swc1   $f16, 0x58($sp)
/* 0CAC */ lwc1   $f18, 0x10($a2)
/* 0CB0 */ swc1   $f18, 0x5C($sp)
/* 0CB4 */ lwc1   $f4, 0x14($a2)
/* 0CB8 */ b      .LD48
/* 0CBC */ swc1   $f4, 0x60($sp)
.LCC0:
/* 0CC0 */ lw     $t9, GOT_func_800155C4($gp)
/* 0CC4 */ addiu  $a0, $zero, -0xA
/* 0CC8 */ addiu  $a1, $zero, 0xA
/* 0CCC */ jalr   $t9
/* 0CD0 */ nop
/* 0CD4 */ lw     $gp, 0x18($sp)
/* 0CD8 */ mtc1   $v0, $f6
/* 0CDC */ addiu  $a0, $zero, 0x5
/* 0CE0 */ lw     $at, GOT_ro($gp)
/* 0CE4 */ cvt.s.w $f8, $f6
/* 0CE8 */ lw     $t9, GOT_func_800155C4($gp)
/* 0CEC */ lwc1   $f10, %lo(ro_EC)($at)
/* 0CF0 */ addiu  $a1, $zero, 0x64
/* 0CF4 */ mul.s  $f16, $f8, $f10
/* 0CF8 */ jalr   $t9
/* 0CFC */ swc1   $f16, 0x58($sp)
/* 0D00 */ lw     $gp, 0x18($sp)
/* 0D04 */ mtc1   $v0, $f18
/* 0D08 */ addiu  $a0, $zero, -0xA
/* 0D0C */ lw     $at, GOT_ro($gp)
/* 0D10 */ cvt.s.w $f4, $f18
/* 0D14 */ lw     $t9, GOT_func_800155C4($gp)
/* 0D18 */ lwc1   $f6, %lo(ro_F0)($at)
/* 0D1C */ addiu  $a1, $zero, 0xA
/* 0D20 */ mul.s  $f8, $f4, $f6
/* 0D24 */ jalr   $t9
/* 0D28 */ swc1   $f8, 0x5C($sp)
/* 0D2C */ lw     $gp, 0x18($sp)
/* 0D30 */ mtc1   $v0, $f10
/* 0D34 */ lw     $at, GOT_ro($gp)
/* 0D38 */ cvt.s.w $f16, $f10
/* 0D3C */ lwc1   $f18, %lo(ro_F4)($at)
/* 0D40 */ mul.s  $f4, $f16, $f18
/* 0D44 */ swc1   $f4, 0x60($sp)
.LD48:
/* 0D48 */ lw     $t9, GOT_func_800155C4($gp)
/* 0D4C */ addiu  $a0, $zero, -0xA
/* 0D50 */ addiu  $a1, $zero, 0xA
/* 0D54 */ jalr   $t9
/* 0D58 */ nop
/* 0D5C */ lw     $gp, 0x18($sp)
/* 0D60 */ mtc1   $v0, $f6
/* 0D64 */ addiu  $a0, $zero, -0x258
/* 0D68 */ lw     $at, GOT_ro($gp)
/* 0D6C */ cvt.s.w $f8, $f6
/* 0D70 */ lw     $t9, GOT_func_800155C4($gp)
/* 0D74 */ lwc1   $f10, %lo(ro_F8)($at)
/* 0D78 */ addiu  $a1, $zero, 0x258
/* 0D7C */ mul.s  $f16, $f8, $f10
/* 0D80 */ jalr   $t9
/* 0D84 */ swc1   $f16, 0x68($sp)
/* 0D88 */ lw     $gp, 0x18($sp)
/* 0D8C */ mtc1   $v0, $f18
/* 0D90 */ addiu  $a0, $zero, -0xA
/* 0D94 */ lw     $at, GOT_ro($gp)
/* 0D98 */ cvt.s.w $f4, $f18
/* 0D9C */ lw     $t9, GOT_func_800155C4($gp)
/* 0DA0 */ lwc1   $f6, %lo(ro_FC)($at)
/* 0DA4 */ addiu  $a1, $zero, 0xA
/* 0DA8 */ mul.s  $f8, $f4, $f6
/* 0DAC */ jalr   $t9
/* 0DB0 */ swc1   $f8, 0x6C($sp)
/* 0DB4 */ lw     $gp, 0x18($sp)
/* 0DB8 */ mtc1   $zero, $f0
/* 0DBC */ lui    $t7, 0x108
/* 0DC0 */ lw     $at, GOT_ro($gp)
/* 0DC4 */ addiu  $t6, $zero, 0x28
/* 0DC8 */ ori    $t7, $t7, 0x6
/* 0DCC */ lwc1   $f10, %lo(ro_100)($at)
/* 0DD0 */ addiu  $t8, $zero, 0x60
/* 0DD4 */ addiu  $t9, $zero, 0xA0
/* 0DD8 */ sw     $t6, 0x3C($sp)
/* 0DDC */ sw     $t7, 0x78($sp)
/* 0DE0 */ sh     $t8, 0x76($sp)
/* 0DE4 */ sb     $t9, 0x94($sp)
/* 0DE8 */ swc1   $f0, 0x64($sp)
/* 0DEC */ b      .L1588
/* 0DF0 */ swc1   $f10, 0x70($sp)
.LDF4:
/* 0DF4 */ bnez   $a2, .LE20
/* 0DF8 */ addiu  $t0, $zero, 0x64
/* 0DFC */ lw     $v0, GOT_bss($gp)
/* 0E00 */ addiu  $a2, $v0, %lo(bss_0)
/* 0E04 */ swc1   $f0, 0xC($a2)
/* 0E08 */ swc1   $f0, 0x10($a2)
/* 0E0C */ swc1   $f0, 0x14($a2)
/* 0E10 */ swc1   $f2, 0x8($a2)
/* 0E14 */ sh     $zero, 0x0($a2)
/* 0E18 */ sh     $zero, 0x2($a2)
/* 0E1C */ sh     $zero, 0x4($a2)
.LE20:
/* 0E20 */ beqz   $a2, .LE40
/* 0E24 */ addiu  $t1, $zero, 0xFF
/* 0E28 */ lwc1   $f16, 0xC($a2)
/* 0E2C */ swc1   $f16, 0x64($sp)
/* 0E30 */ lwc1   $f18, 0x10($a2)
/* 0E34 */ swc1   $f18, 0x68($sp)
/* 0E38 */ lwc1   $f4, 0x14($a2)
/* 0E3C */ swc1   $f4, 0x6C($sp)
.LE40:
/* 0E40 */ lw     $at, GOT_ro($gp)
/* 0E44 */ lui    $t2, 0x810
/* 0E48 */ ori    $t2, $t2, 0x201
/* 0E4C */ lwc1   $f6, %lo(ro_104)($at)
/* 0E50 */ addiu  $t3, $zero, 0x60
/* 0E54 */ sw     $t0, 0x3C($sp)
/* 0E58 */ sb     $t1, 0x94($sp)
/* 0E5C */ sw     $t2, 0x78($sp)
/* 0E60 */ sh     $t3, 0x76($sp)
/* 0E64 */ b      .L1588
/* 0E68 */ swc1   $f6, 0x70($sp)
.LE6C:
/* 0E6C */ bnez   $a2, .LE98
/* 0E70 */ lui    $at, 0x4248
/* 0E74 */ lw     $v0, GOT_bss($gp)
/* 0E78 */ addiu  $a2, $v0, %lo(bss_0)
/* 0E7C */ swc1   $f0, 0xC($a2)
/* 0E80 */ swc1   $f0, 0x10($a2)
/* 0E84 */ swc1   $f0, 0x14($a2)
/* 0E88 */ swc1   $f2, 0x8($a2)
/* 0E8C */ sh     $zero, 0x0($a2)
/* 0E90 */ sh     $zero, 0x2($a2)
/* 0E94 */ sh     $zero, 0x4($a2)
.LE98:
/* 0E98 */ lwc1   $f8, 0x8($a2)
/* 0E9C */ mtc1   $at, $f10
/* 0EA0 */ lui    $at, 0x41A0
/* 0EA4 */ mtc1   $at, $f18
/* 0EA8 */ mul.s  $f16, $f8, $f10
/* 0EAC */ lw     $at, GOT_ro($gp)
/* 0EB0 */ lui    $t6, 0xE10
/* 0EB4 */ ori    $t6, $t6, 0x200
/* 0EB8 */ addiu  $t7, $zero, 0x57
/* 0EBC */ sw     $t6, 0x78($sp)
/* 0EC0 */ sh     $t7, 0x76($sp)
/* 0EC4 */ add.s  $f4, $f16, $f18
/* 0EC8 */ lwc1   $f16, %lo(ro_108)($at)
/* 0ECC */ mtc1   $zero, $f2
/* 0ED0 */ trunc.w.s $f6, $f4
/* 0ED4 */ mfc1   $t5, $f6
/* 0ED8 */ nop
/* 0EDC */ mtc1   $t5, $f8
/* 0EE0 */ sw     $t5, 0x3C($sp)
/* 0EE4 */ cvt.s.w $f10, $f8
/* 0EE8 */ mul.s  $f18, $f10, $f16
/* 0EEC */ swc1   $f18, 0x70($sp)
/* 0EF0 */ lwc1   $f4, 0xC($a2)
/* 0EF4 */ swc1   $f4, 0x64($sp)
/* 0EF8 */ lwc1   $f6, 0x10($a2)
/* 0EFC */ swc1   $f6, 0x68($sp)
/* 0F00 */ lwc1   $f8, 0x14($a2)
/* 0F04 */ swc1   $f2, 0x4C($sp)
/* 0F08 */ swc1   $f2, 0x50($sp)
/* 0F0C */ swc1   $f2, 0x54($sp)
/* 0F10 */ swc1   $f8, 0x6C($sp)
/* 0F14 */ lh     $t8, 0x0($a2)
/* 0F18 */ sh     $zero, 0x42($sp)
/* 0F1C */ sh     $zero, 0x44($sp)
/* 0F20 */ b      .L1588
/* 0F24 */ sh     $t8, 0x40($sp)
.LF28:
/* 0F28 */ bnez   $a2, .LF54
/* 0F2C */ nop
/* 0F30 */ lw     $v0, GOT_bss($gp)
/* 0F34 */ addiu  $a2, $v0, %lo(bss_0)
/* 0F38 */ swc1   $f0, 0xC($a2)
/* 0F3C */ swc1   $f0, 0x10($a2)
/* 0F40 */ swc1   $f0, 0x14($a2)
/* 0F44 */ swc1   $f2, 0x8($a2)
/* 0F48 */ sh     $zero, 0x0($a2)
/* 0F4C */ sh     $zero, 0x2($a2)
/* 0F50 */ sh     $zero, 0x4($a2)
.LF54:
/* 0F54 */ beqz   $a2, .LF74
/* 0F58 */ nop
/* 0F5C */ lwc1   $f10, 0xC($a2)
/* 0F60 */ swc1   $f10, 0x58($sp)
/* 0F64 */ lwc1   $f16, 0x10($a2)
/* 0F68 */ swc1   $f16, 0x5C($sp)
/* 0F6C */ lwc1   $f18, 0x14($a2)
/* 0F70 */ swc1   $f18, 0x60($sp)
.LF74:
/* 0F74 */ lw     $t9, GOT_func_800155C4($gp)
/* 0F78 */ addiu  $a0, $zero, -0xA
/* 0F7C */ addiu  $a1, $zero, 0xA
/* 0F80 */ jalr   $t9
/* 0F84 */ nop
/* 0F88 */ lw     $gp, 0x18($sp)
/* 0F8C */ mtc1   $v0, $f4
/* 0F90 */ addiu  $a0, $zero, -0xA
/* 0F94 */ lw     $at, GOT_ro($gp)
/* 0F98 */ cvt.s.w $f6, $f4
/* 0F9C */ lw     $t9, GOT_func_800155C4($gp)
/* 0FA0 */ lwc1   $f8, %lo(ro_10C)($at)
/* 0FA4 */ addiu  $a1, $zero, 0xA
/* 0FA8 */ mul.s  $f10, $f6, $f8
/* 0FAC */ jalr   $t9
/* 0FB0 */ swc1   $f10, 0x68($sp)
/* 0FB4 */ lw     $gp, 0x18($sp)
/* 0FB8 */ mtc1   $v0, $f16
/* 0FBC */ addiu  $a0, $zero, -0xA
/* 0FC0 */ lw     $at, GOT_ro($gp)
/* 0FC4 */ cvt.s.w $f18, $f16
/* 0FC8 */ lw     $t9, GOT_func_800155C4($gp)
/* 0FCC */ lwc1   $f4, %lo(ro_110)($at)
/* 0FD0 */ addiu  $a1, $zero, 0xA
/* 0FD4 */ mul.s  $f6, $f18, $f4
/* 0FD8 */ jalr   $t9
/* 0FDC */ swc1   $f6, 0x64($sp)
/* 0FE0 */ lw     $gp, 0x18($sp)
/* 0FE4 */ mtc1   $v0, $f8
/* 0FE8 */ lui    $t0, 0x108
/* 0FEC */ lw     $at, GOT_ro($gp)
/* 0FF0 */ cvt.s.w $f10, $f8
/* 0FF4 */ addiu  $t9, $zero, 0x3C
/* 0FF8 */ lwc1   $f16, %lo(ro_114)($at)
/* 0FFC */ lw     $at, GOT_ro($gp)
/* 1000 */ ori    $t0, $t0, 0x6
/* 1004 */ addiu  $t1, $zero, 0x60
/* 1008 */ mul.s  $f18, $f10, $f16
/* 100C */ lwc1   $f4, %lo(ro_118)($at)
/* 1010 */ addiu  $t2, $zero, 0xA0
/* 1014 */ sw     $t9, 0x3C($sp)
/* 1018 */ sw     $t0, 0x78($sp)
/* 101C */ sh     $t1, 0x76($sp)
/* 1020 */ sb     $t2, 0x94($sp)
/* 1024 */ swc1   $f18, 0x6C($sp)
/* 1028 */ b      .L1588
/* 102C */ swc1   $f4, 0x70($sp)
.L1030:
/* 1030 */ bnez   $a2, .L105C
/* 1034 */ nop
/* 1038 */ lw     $v0, GOT_bss($gp)
/* 103C */ addiu  $a2, $v0, %lo(bss_0)
/* 1040 */ swc1   $f0, 0xC($a2)
/* 1044 */ swc1   $f0, 0x10($a2)
/* 1048 */ swc1   $f0, 0x14($a2)
/* 104C */ swc1   $f2, 0x8($a2)
/* 1050 */ sh     $zero, 0x0($a2)
/* 1054 */ sh     $zero, 0x2($a2)
/* 1058 */ sh     $zero, 0x4($a2)
.L105C:
/* 105C */ lw     $t9, GOT_func_800155C4($gp)
/* 1060 */ addiu  $a0, $zero, -0xA
/* 1064 */ addiu  $a1, $zero, 0xA
/* 1068 */ jalr   $t9
/* 106C */ sw     $a2, 0xA0($sp)
/* 1070 */ lw     $gp, 0x18($sp)
/* 1074 */ mtc1   $v0, $f6
/* 1078 */ addiu  $a0, $zero, 0x14
/* 107C */ lw     $at, GOT_ro($gp)
/* 1080 */ cvt.s.w $f8, $f6
/* 1084 */ lw     $t9, GOT_func_800155C4($gp)
/* 1088 */ lwc1   $f10, %lo(ro_11C)($at)
/* 108C */ addiu  $a1, $zero, 0x1E
/* 1090 */ mul.s  $f16, $f8, $f10
/* 1094 */ jalr   $t9
/* 1098 */ swc1   $f16, 0x58($sp)
/* 109C */ lw     $gp, 0x18($sp)
/* 10A0 */ mtc1   $v0, $f18
/* 10A4 */ addiu  $a0, $zero, -0xA
/* 10A8 */ lw     $at, GOT_ro($gp)
/* 10AC */ cvt.s.w $f4, $f18
/* 10B0 */ lw     $t9, GOT_func_800155C4($gp)
/* 10B4 */ lwc1   $f6, %lo(ro_120)($at)
/* 10B8 */ addiu  $a1, $zero, 0xA
/* 10BC */ mul.s  $f8, $f4, $f6
/* 10C0 */ jalr   $t9
/* 10C4 */ swc1   $f8, 0x5C($sp)
/* 10C8 */ lw     $gp, 0x18($sp)
/* 10CC */ mtc1   $v0, $f10
/* 10D0 */ lw     $a2, 0xA0($sp)
/* 10D4 */ lw     $at, GOT_ro($gp)
/* 10D8 */ cvt.s.w $f16, $f10
/* 10DC */ mtc1   $zero, $f0
/* 10E0 */ lwc1   $f18, %lo(ro_124)($at)
/* 10E4 */ mul.s  $f4, $f16, $f18
/* 10E8 */ beqz   $a2, .L10FC
/* 10EC */ swc1   $f4, 0x60($sp)
/* 10F0 */ lwc1   $f6, 0xC($a2)
/* 10F4 */ b      .L1100
/* 10F8 */ swc1   $f6, 0x64($sp)
.L10FC:
/* 10FC */ swc1   $f0, 0x64($sp)
.L1100:
/* 1100 */ beql   $a2, $zero, .L1118
/* 1104 */ swc1   $f0, 0x68($sp)
/* 1108 */ lwc1   $f8, 0x10($a2)
/* 110C */ b      .L1118
/* 1110 */ swc1   $f8, 0x68($sp)
/* 1114 */ swc1   $f0, 0x68($sp)
.L1118:
/* 1118 */ beql   $a2, $zero, .L1130
/* 111C */ swc1   $f0, 0x6C($sp)
/* 1120 */ lwc1   $f10, 0x14($a2)
/* 1124 */ b      .L1130
/* 1128 */ swc1   $f10, 0x6C($sp)
/* 112C */ swc1   $f0, 0x6C($sp)
.L1130:
/* 1130 */ lw     $t9, GOT_func_800155C4($gp)
/* 1134 */ addiu  $a0, $zero, -0x32
/* 1138 */ addiu  $a1, $zero, 0x32
/* 113C */ jalr   $t9
/* 1140 */ nop
/* 1144 */ lw     $gp, 0x18($sp)
/* 1148 */ mtc1   $v0, $f18
/* 114C */ lwc1   $f8, 0x68($sp)
/* 1150 */ lw     $at, GOT_ro($gp)
/* 1154 */ cvt.s.w $f4, $f18
/* 1158 */ lw     $t9, GOT_func_800155C4($gp)
/* 115C */ lwc1   $f16, %lo(ro_128)($at)
/* 1160 */ addiu  $a0, $zero, -0x32
/* 1164 */ addiu  $a1, $zero, 0x32
/* 1168 */ mul.s  $f6, $f16, $f4
/* 116C */ add.s  $f10, $f8, $f6
/* 1170 */ jalr   $t9
/* 1174 */ swc1   $f10, 0x68($sp)
/* 1178 */ lw     $gp, 0x18($sp)
/* 117C */ mtc1   $v0, $f16
/* 1180 */ lwc1   $f6, 0x64($sp)
/* 1184 */ lw     $at, GOT_ro($gp)
/* 1188 */ cvt.s.w $f4, $f16
/* 118C */ lw     $t9, GOT_func_800155C4($gp)
/* 1190 */ lwc1   $f18, %lo(ro_12C)($at)
/* 1194 */ addiu  $a0, $zero, -0x32
/* 1198 */ addiu  $a1, $zero, 0x32
/* 119C */ mul.s  $f8, $f18, $f4
/* 11A0 */ add.s  $f10, $f6, $f8
/* 11A4 */ jalr   $t9
/* 11A8 */ swc1   $f10, 0x64($sp)
/* 11AC */ lw     $gp, 0x18($sp)
/* 11B0 */ mtc1   $v0, $f18
/* 11B4 */ lwc1   $f8, 0x6C($sp)
/* 11B8 */ lw     $at, GOT_ro($gp)
/* 11BC */ cvt.s.w $f4, $f18
/* 11C0 */ lui    $t4, 0x108
/* 11C4 */ lwc1   $f16, %lo(ro_130)($at)
/* 11C8 */ lw     $at, GOT_ro($gp)
/* 11CC */ addiu  $t3, $zero, 0x14
/* 11D0 */ ori    $t4, $t4, 0x6
/* 11D4 */ mul.s  $f6, $f16, $f4
/* 11D8 */ lwc1   $f18, %lo(ro_134)($at)
/* 11DC */ addiu  $t5, $zero, 0x60
/* 11E0 */ addiu  $t6, $zero, 0xA0
/* 11E4 */ sw     $t3, 0x3C($sp)
/* 11E8 */ sw     $t4, 0x78($sp)
/* 11EC */ sh     $t5, 0x76($sp)
/* 11F0 */ add.s  $f10, $f8, $f6
/* 11F4 */ sb     $t6, 0x94($sp)
/* 11F8 */ swc1   $f18, 0x70($sp)
/* 11FC */ b      .L1588
/* 1200 */ swc1   $f10, 0x6C($sp)
.L1204:
/* 1204 */ lw     $t9, GOT_func_800155C4($gp)
/* 1208 */ addiu  $a0, $zero, 0x1
/* 120C */ addiu  $a1, $zero, 0x4
/* 1210 */ jalr   $t9
/* 1214 */ nop
/* 1218 */ lw     $gp, 0x18($sp)
/* 121C */ mtc1   $v0, $f16
/* 1220 */ or     $a0, $zero, $zero
/* 1224 */ lw     $at, GOT_ro($gp)
/* 1228 */ cvt.s.w $f4, $f16
/* 122C */ lw     $t9, GOT_func_800155C4($gp)
/* 1230 */ lwc1   $f8, %lo(ro_138)($at)
/* 1234 */ addiu  $a1, $zero, 0x3C
/* 1238 */ mul.s  $f6, $f4, $f8
/* 123C */ jalr   $t9
/* 1240 */ swc1   $f6, 0x5C($sp)
/* 1244 */ lw     $gp, 0x18($sp)
/* 1248 */ mtc1   $v0, $f10
/* 124C */ lui    $t8, 0x8010
/* 1250 */ lw     $at, GOT_ro($gp)
/* 1254 */ cvt.s.w $f18, $f10
/* 1258 */ addiu  $t7, $zero, 0xA0
/* 125C */ lwc1   $f16, %lo(ro_13C)($at)
/* 1260 */ lw     $at, GOT_ro($gp)
/* 1264 */ ori    $t8, $t8, 0x201
/* 1268 */ addiu  $t9, $zero, 0x63
/* 126C */ mul.s  $f4, $f18, $f16
/* 1270 */ lwc1   $f8, %lo(ro_140)($at)
/* 1274 */ sw     $t7, 0x3C($sp)
/* 1278 */ sb     $zero, 0x95($sp)
/* 127C */ sw     $t8, 0x78($sp)
/* 1280 */ sh     $t9, 0x76($sp)
/* 1284 */ add.s  $f6, $f4, $f8
/* 1288 */ b      .L1588
/* 128C */ swc1   $f6, 0x70($sp)
.L1290:
/* 1290 */ bnez   $a2, .L12BC
/* 1294 */ nop
/* 1298 */ lw     $v0, GOT_bss($gp)
/* 129C */ addiu  $a2, $v0, %lo(bss_0)
/* 12A0 */ swc1   $f0, 0xC($a2)
/* 12A4 */ swc1   $f0, 0x10($a2)
/* 12A8 */ swc1   $f0, 0x14($a2)
/* 12AC */ swc1   $f2, 0x8($a2)
/* 12B0 */ sh     $zero, 0x0($a2)
/* 12B4 */ sh     $zero, 0x2($a2)
/* 12B8 */ sh     $zero, 0x4($a2)
.L12BC:
/* 12BC */ lw     $t9, GOT_func_800155C4($gp)
/* 12C0 */ addiu  $a0, $zero, -0xA
/* 12C4 */ addiu  $a1, $zero, 0xA
/* 12C8 */ jalr   $t9
/* 12CC */ sw     $a2, 0xA0($sp)
/* 12D0 */ lw     $gp, 0x18($sp)
/* 12D4 */ mtc1   $v0, $f10
/* 12D8 */ addiu  $a0, $zero, 0x14
/* 12DC */ lw     $at, GOT_ro($gp)
/* 12E0 */ cvt.s.w $f18, $f10
/* 12E4 */ lw     $t9, GOT_func_800155C4($gp)
/* 12E8 */ lwc1   $f16, %lo(ro_144)($at)
/* 12EC */ addiu  $a1, $zero, 0x1E
/* 12F0 */ mul.s  $f4, $f18, $f16
/* 12F4 */ jalr   $t9
/* 12F8 */ swc1   $f4, 0x58($sp)
/* 12FC */ lw     $gp, 0x18($sp)
/* 1300 */ mtc1   $v0, $f8
/* 1304 */ addiu  $a0, $zero, -0xA
/* 1308 */ lw     $at, GOT_ro($gp)
/* 130C */ cvt.s.w $f6, $f8
/* 1310 */ lw     $t9, GOT_func_800155C4($gp)
/* 1314 */ lwc1   $f10, %lo(ro_148)($at)
/* 1318 */ addiu  $a1, $zero, 0xA
/* 131C */ mul.s  $f18, $f6, $f10
/* 1320 */ jalr   $t9
/* 1324 */ swc1   $f18, 0x5C($sp)
/* 1328 */ lw     $gp, 0x18($sp)
/* 132C */ mtc1   $v0, $f16
/* 1330 */ addiu  $a0, $zero, -0x96
/* 1334 */ lw     $at, GOT_ro($gp)
/* 1338 */ cvt.s.w $f4, $f16
/* 133C */ lw     $t9, GOT_func_800155C4($gp)
/* 1340 */ lwc1   $f8, %lo(ro_14C)($at)
/* 1344 */ addiu  $a1, $zero, 0x96
/* 1348 */ mul.s  $f6, $f4, $f8
/* 134C */ jalr   $t9
/* 1350 */ swc1   $f6, 0x60($sp)
/* 1354 */ lw     $gp, 0x18($sp)
/* 1358 */ mtc1   $v0, $f10
/* 135C */ lw     $a2, 0xA0($sp)
/* 1360 */ lw     $at, GOT_ro($gp)
/* 1364 */ cvt.s.w $f18, $f10
/* 1368 */ mtc1   $zero, $f0
/* 136C */ lwc1   $f16, %lo(ro_150)($at)
/* 1370 */ lui    $at, 0xC000
/* 1374 */ mul.s  $f4, $f18, $f16
/* 1378 */ beqz   $a2, .L138C
/* 137C */ swc1   $f4, 0x64($sp)
/* 1380 */ lwc1   $f8, 0x14($a2)
/* 1384 */ b      .L1390
/* 1388 */ swc1   $f8, 0x6C($sp)
.L138C:
/* 138C */ swc1   $f0, 0x6C($sp)
.L1390:
/* 1390 */ beql   $a2, $zero, .L13A8
/* 1394 */ mtc1   $at, $f10
/* 1398 */ lwc1   $f6, 0x10($a2)
/* 139C */ b      .L13B0
/* 13A0 */ swc1   $f6, 0x68($sp)
/* 13A4 */ mtc1   $at, $f10
.L13A8:
/* 13A8 */ nop
/* 13AC */ swc1   $f10, 0x68($sp)
.L13B0:
/* 13B0 */ lw     $t9, GOT_func_800155C4($gp)
/* 13B4 */ addiu  $a0, $zero, -0x32
/* 13B8 */ addiu  $a1, $zero, -0xA
/* 13BC */ jalr   $t9
/* 13C0 */ nop
/* 13C4 */ lw     $gp, 0x18($sp)
/* 13C8 */ mtc1   $v0, $f16
/* 13CC */ lwc1   $f6, 0x6C($sp)
/* 13D0 */ lw     $at, GOT_ro($gp)
/* 13D4 */ cvt.s.w $f4, $f16
/* 13D8 */ lui    $t1, 0x108
/* 13DC */ lwc1   $f18, %lo(ro_154)($at)
/* 13E0 */ lw     $at, GOT_ro($gp)
/* 13E4 */ addiu  $t0, $zero, 0x1E
/* 13E8 */ ori    $t1, $t1, 0xE
/* 13EC */ mul.s  $f8, $f18, $f4
/* 13F0 */ lwc1   $f16, %lo(ro_158)($at)
/* 13F4 */ addiu  $t2, $zero, 0x60
/* 13F8 */ addiu  $t3, $zero, 0xBE
/* 13FC */ sw     $t0, 0x3C($sp)
/* 1400 */ sw     $t1, 0x78($sp)
/* 1404 */ sh     $t2, 0x76($sp)
/* 1408 */ add.s  $f10, $f6, $f8
/* 140C */ sb     $t3, 0x94($sp)
/* 1410 */ swc1   $f16, 0x70($sp)
/* 1414 */ b      .L1588
/* 1418 */ swc1   $f10, 0x6C($sp)
.L141C:
/* 141C */ bnez   $a2, .L1448
/* 1420 */ nop
/* 1424 */ lw     $v0, GOT_bss($gp)
/* 1428 */ addiu  $v0, $v0, %lo(bss_0)
/* 142C */ swc1   $f0, 0xC($v0)
/* 1430 */ swc1   $f0, 0x10($v0)
/* 1434 */ swc1   $f0, 0x14($v0)
/* 1438 */ swc1   $f2, 0x8($v0)
/* 143C */ sh     $zero, 0x0($v0)
/* 1440 */ sh     $zero, 0x2($v0)
/* 1444 */ sh     $zero, 0x4($v0)
.L1448:
/* 1448 */ lw     $t9, GOT_func_800155C4($gp)
/* 144C */ addiu  $a0, $zero, -0x14
/* 1450 */ addiu  $a1, $zero, 0x14
/* 1454 */ jalr   $t9
/* 1458 */ nop
/* 145C */ lw     $gp, 0x18($sp)
/* 1460 */ mtc1   $v0, $f18
/* 1464 */ addiu  $a0, $zero, 0xA
/* 1468 */ lw     $at, GOT_ro($gp)
/* 146C */ cvt.s.w $f4, $f18
/* 1470 */ lw     $t9, GOT_func_800155C4($gp)
/* 1474 */ lwc1   $f6, %lo(ro_15C)($at)
/* 1478 */ addiu  $a1, $zero, 0x14
/* 147C */ mul.s  $f8, $f4, $f6
/* 1480 */ jalr   $t9
/* 1484 */ swc1   $f8, 0x58($sp)
/* 1488 */ lw     $gp, 0x18($sp)
/* 148C */ mtc1   $v0, $f10
/* 1490 */ or     $a0, $zero, $zero
/* 1494 */ lw     $at, GOT_ro($gp)
/* 1498 */ cvt.s.w $f16, $f10
/* 149C */ lw     $t9, GOT_func_800155C4($gp)
/* 14A0 */ lwc1   $f18, %lo(ro_160)($at)
/* 14A4 */ addiu  $a1, $zero, 0x12C
/* 14A8 */ mul.s  $f4, $f16, $f18
/* 14AC */ jalr   $t9
/* 14B0 */ swc1   $f4, 0x5C($sp)
/* 14B4 */ lw     $gp, 0x18($sp)
/* 14B8 */ mtc1   $v0, $f6
/* 14BC */ addiu  $a0, $zero, -0xC8
/* 14C0 */ lw     $at, GOT_ro($gp)
/* 14C4 */ cvt.s.w $f8, $f6
/* 14C8 */ lw     $t9, GOT_func_800155C4($gp)
/* 14CC */ lwc1   $f10, %lo(ro_164)($at)
/* 14D0 */ addiu  $a1, $zero, 0xC8
/* 14D4 */ mul.s  $f16, $f8, $f10
/* 14D8 */ jalr   $t9
/* 14DC */ swc1   $f16, 0x60($sp)
/* 14E0 */ lw     $gp, 0x18($sp)
/* 14E4 */ mtc1   $v0, $f18
/* 14E8 */ addiu  $a0, $zero, -0xC8
/* 14EC */ lw     $at, GOT_ro($gp)
/* 14F0 */ cvt.s.w $f4, $f18
/* 14F4 */ lw     $t9, GOT_func_800155C4($gp)
/* 14F8 */ lwc1   $f6, %lo(ro_168)($at)
/* 14FC */ addiu  $a1, $zero, 0xC8
/* 1500 */ mul.s  $f8, $f4, $f6
/* 1504 */ jalr   $t9
/* 1508 */ swc1   $f8, 0x64($sp)
/* 150C */ lw     $gp, 0x18($sp)
/* 1510 */ mtc1   $v0, $f10
/* 1514 */ addiu  $a0, $zero, 0x4
/* 1518 */ lw     $at, GOT_ro($gp)
/* 151C */ cvt.s.w $f16, $f10
/* 1520 */ lw     $t9, GOT_func_800155C4($gp)
/* 1524 */ lwc1   $f18, %lo(ro_16C)($at)
/* 1528 */ addiu  $a1, $zero, 0x8
/* 152C */ mul.s  $f4, $f16, $f18
/* 1530 */ jalr   $t9
/* 1534 */ swc1   $f4, 0x6C($sp)
/* 1538 */ lw     $gp, 0x18($sp)
/* 153C */ mtc1   $v0, $f6
/* 1540 */ lui    $t6, 0x18
/* 1544 */ lw     $at, GOT_ro($gp)
/* 1548 */ cvt.s.w $f8, $f6
/* 154C */ addiu  $t4, $zero, 0x46
/* 1550 */ lwc1   $f10, %lo(ro_170)($at)
/* 1554 */ addiu  $t5, $zero, 0x64
/* 1558 */ ori    $t6, $t6, 0x108
/* 155C */ addiu  $t7, $zero, 0x2B
/* 1560 */ mul.s  $f16, $f8, $f10
/* 1564 */ sw     $t4, 0x3C($sp)
/* 1568 */ sb     $t5, 0x94($sp)
/* 156C */ sb     $zero, 0x95($sp)
/* 1570 */ sw     $t6, 0x78($sp)
/* 1574 */ sh     $t7, 0x76($sp)
/* 1578 */ b      .L1588
/* 157C */ swc1   $f16, 0x70($sp)
.L1580:
/* 1580 */ b      .L1650
/* 1584 */ addiu  $v0, $zero, -0x1
.L1588:
/* 1588 */ lw     $t8, 0x78($sp)
/* 158C */ lw     $t9, 0xA4($sp)
/* 1590 */ or     $t0, $t8, $t9
/* 1594 */ andi   $v0, $t0, 0x1
/* 1598 */ beqz   $v0, .L15B4
/* 159C */ sw     $t0, 0x78($sp)
/* 15A0 */ andi   $t1, $t0, 0x2
/* 15A4 */ beqz   $t1, .L15B4
/* 15A8 */ xori   $t2, $t0, 0x2
/* 15AC */ sw     $t2, 0x78($sp)
/* 15B0 */ andi   $v0, $t2, 0x1
.L15B4:
/* 15B4 */ beqz   $v0, .L162C
/* 15B8 */ lw     $t3, 0x24($sp)
/* 15BC */ beqz   $t3, .L15F8
/* 15C0 */ lw     $t4, 0x34($sp)
/* 15C4 */ lwc1   $f18, 0x64($sp)
/* 15C8 */ lwc1   $f4, 0x4C($sp)
/* 15CC */ lwc1   $f8, 0x68($sp)
/* 15D0 */ lwc1   $f10, 0x50($sp)
/* 15D4 */ add.s  $f6, $f18, $f4
/* 15D8 */ lwc1   $f4, 0x54($sp)
/* 15DC */ lwc1   $f18, 0x6C($sp)
/* 15E0 */ add.s  $f16, $f8, $f10
/* 15E4 */ swc1   $f6, 0x64($sp)
/* 15E8 */ add.s  $f6, $f18, $f4
/* 15EC */ swc1   $f16, 0x68($sp)
/* 15F0 */ b      .L162C
/* 15F4 */ swc1   $f6, 0x6C($sp)
.L15F8:
/* 15F8 */ beqz   $t4, .L162C
/* 15FC */ lwc1   $f8, 0x64($sp)
/* 1600 */ lwc1   $f10, 0x18($t4)
/* 1604 */ lwc1   $f18, 0x68($sp)
/* 1608 */ add.s  $f16, $f8, $f10
/* 160C */ lwc1   $f8, 0x6C($sp)
/* 1610 */ swc1   $f16, 0x64($sp)
/* 1614 */ lwc1   $f4, 0x1C($t4)
/* 1618 */ add.s  $f6, $f18, $f4
/* 161C */ swc1   $f6, 0x68($sp)
/* 1620 */ lwc1   $f10, 0x20($t4)
/* 1624 */ add.s  $f16, $f8, $f10
/* 1628 */ swc1   $f16, 0x6C($sp)
.L162C:
/* 162C */ lw     $t5, GOT_D_8008C9B4($gp)
/* 1630 */ addiu  $a0, $sp, 0x34
/* 1634 */ addiu  $a1, $zero, -0x1
/* 1638 */ lw     $t5, 0x0($t5)
/* 163C */ lw     $t6, 0x0($t5)
/* 1640 */ lw     $t9, 0x8($t6)  # D_8008C9B4[1]
/* 1644 */ jalr   $t9
/* 1648 */ nop
/* 164C */ lw     $gp, 0x18($sp)
.L1650:
/* 1650 */ lw     $ra, 0x1C($sp)
/* 1654 */ addiu  $sp, $sp, 0x98
/* 1658 */ jr     $ra
/* 165C */ nop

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
    .gpword .L45C
    .gpword .L348
    .gpword .L1580
    .gpword .L1580
    .gpword .L1580
    .gpword .L638
    .gpword .L5C0
    .gpword .L141C
    .gpword .L1290
    .gpword .L1204
    .gpword .L1580
    .gpword .LB14
    .gpword .LB14
    .gpword .LA58
    .gpword .LF28
    .gpword .LE6C
    .gpword .LDF4
    .gpword .LC70
    .gpword .L9B8
    .gpword .L1580
    .gpword .L1030
    .gpword .L8C0
    .gpword .L87C
    .gpword .L704
ro_7C:
    .word 0x3C03126F  # 0.008f
ro_80:
    .word 0x3ACB295F  # 0.00155f
ro_84:
    .word 0x3B03126F  # 0.002f
ro_88:
    .word 0x3B03126F  # 0.002f
ro_8C:
    .word 0x358637BD  # 1e-06f
ro_90:
    .word 0x3851B717  # 5e-05f
ro_94:
    .word 0x3B449BA6  # 0.003f
ro_98:
    .word 0x3D0F5C29  # 0.035f
ro_9C:
    .word 0x38D1B717  # 0.0001f
ro_A0:
    .word 0x3AC49BA6  # 0.0015f
ro_A4:
    .word 0x3BA3D70A  # 0.005f
ro_A8:
    .word 0x3BA3D70A  # 0.005f
ro_AC:
    .word 0x3BA3D70A  # 0.005f
ro_B0:
    .word 0x3A1D4952  # 0.0006f
ro_B4:
    .word 0x3C23D70A  # 0.01f
ro_B8:
    .word 0x3CA3D70A  # 0.02f
ro_BC:
    .word 0x3CA3D70A  # 0.02f
ro_C0:
    .word 0x3CA3D70A  # 0.02f
ro_C4:
    .word 0x38D1B717  # 0.0001f
ro_C8:
    .word 0x3C23D70A  # 0.01f
ro_CC:
    .word 0x3CF5C28F  # 0.03f
ro_D0:
    .word 0x3DE147AE  # 0.11f
ro_D4:
    .word 0x3ACB295F  # 0.00155f
ro_D8:
    .word 0xBBA3D70A  # -0.005f
ro_DC:
    .word 0xBBA3D70A  # -0.005f
ro_E0:
    .word 0x3BA3D70A  # 0.005f
ro_E4:
    .word 0x3BADAB9F  # 0.0053f
ro_E8:
    .word 0x3C54FDF4  # 0.013f
ro_EC:
    .word 0x3A83126F  # 0.001f
ro_F0:
    .word 0x3C23D70A  # 0.01f
ro_F4:
    .word 0x3A83126F  # 0.001f
ro_F8:
    .word 0x3DCCCCCD  # 0.1f
ro_FC:
    .word 0x3DCCCCCD  # 0.1f
ro_100:
    .word 0x3CA3D70A  # 0.02f
ro_104:
    .word 0x3CA3D70A  # 0.02f
ro_108:
    .word 0x3A51B717  # 0.0008f
ro_10C:
    .word 0x3DCCCCCD  # 0.1f
ro_110:
    .word 0x3DCCCCCD  # 0.1f
ro_114:
    .word 0x3DCCCCCD  # 0.1f
ro_118:
    .word 0x3C23D70A  # 0.01f
ro_11C:
    .word 0x3CF5C28F  # 0.03f
ro_120:
    .word 0x3D4CCCCD  # 0.05f
ro_124:
    .word 0x3CF5C28F  # 0.03f
ro_128:
    .word 0x3DCCCCCD  # 0.1f
ro_12C:
    .word 0x3DCCCCCD  # 0.1f
ro_130:
    .word 0x3DCCCCCD  # 0.1f
ro_134:
    .word 0x3CA3D70A  # 0.02f
ro_138:
    .word 0x3B656042  # 0.0035f
ro_13C:
    .word 0x38D1B717  # 0.0001f
ro_140:
    .word 0x3B656042  # 0.0035f
ro_144:
    .word 0x3C23D70A  # 0.01f
ro_148:
    .word 0x3CA3D70A  # 0.02f
ro_14C:
    .word 0x3C23D70A  # 0.01f
ro_150:
    .word 0x3DCCCCCD  # 0.1f
ro_154:
    .word 0x3DCCCCCD  # 0.1f
ro_158:
    .word 0x3BE56042  # 0.007f
ro_15C:
    .word 0x3BA3D70A  # 0.005f
ro_160:
    .word 0x3BA3D70A  # 0.005f
ro_164:
    .word 0x3A83126F  # 0.001f
ro_168:
    .word 0x3DCCCCCD  # 0.1f
ro_16C:
    .word 0x3DCCCCCD  # 0.1f
ro_170:
    .word 0x3B449BA6  # 0.003f
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000

dll_data
data_0:
    .word 0x000000DF
    .word 0x000001FC
    .word 0x00000200
    .word 0x000001FB
    .word 0x42B40000  # 90f
    .word 0x42960000  # 75f
    .word 0xC2B40000  # -90f
    .word 0x42960000  # 75f
    .word 0x42C80000  # 100f
    .word 0xC2AA0000  # -85f
    .word 0xC2C80000  # -100f
    .word 0xC2AA0000  # -85f
    .word 0x00000000
    .word 0x43200000  # 160f
    .word 0x00000000
    .word 0xC2E60000  # -115f
data_40:
    .word 0x3DCCCCCD  # 0.1f
data_44:
    .word 0x3E99999A  # 0.3f
data_48:
    .word 0x3DCCCCCD  # 0.1f
data_4C:
    .word 0x3E99999A  # 0.3f
data_50:
    .word 0x00000000
data_54:
    .word 0x00000000
data_58:
    .word 0x00000000
data_5C:
    .word 0x00000000

dll_bss
bss_0: .space 0x20
