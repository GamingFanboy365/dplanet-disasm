# DLL 40 (id 0x28): unk
# text 0x1FA0, rodata 0x230, data 0x60, bss 0x20
.include "dll.inc"

dll_header 3, 1, 1
dll_ctor   dll40_ctor
dll_dtor   dll40_dtor
dll_export dll40_func_18  # 0
dll_export dll40_func_194  # 1
dll_export dll40_func_20  # 2
dll_header_end

dll_got
got_import D_8008C958, 0x10
got_import D_8008C950, 0x14
got_import func_80016110, 0x18
got_import func_80023914, 0x1C
got_import func_800155C4, 0x20
got_import func_80015DAC, 0x24
got_import D_8008C9B4, 0x28
dll_gp_relocs
    .word dll40_func_20
    .word dll40_func_194
dll_data_relocs
dll_got_end

dll_text

glabel dll40_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel dll40_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel dll40_func_18
/* 0018 */ jr     $ra
/* 001C */ nop

# export 2
glabel dll40_func_20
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
glabel dll40_func_194
/* 0194 */ lui    $gp, 0x0
/* 0198 */ ori    $gp, $gp, 0x0
/* 019C */ nop
/* 01A0 */ addiu  $sp, $sp, -0xB0
/* 01A4 */ sw     $ra, 0x1C($sp)
/* 01A8 */ sw     $gp, 0x18($sp)
/* 01AC */ sw     $a0, 0xB0($sp)
/* 01B0 */ sw     $a1, 0xB4($sp)
/* 01B4 */ sw     $a3, 0xBC($sp)
/* 01B8 */ lw     $t9, GOT_func_80023914($gp)
/* 01BC */ sw     $a2, 0xB8($sp)
/* 01C0 */ jalr   $t9
/* 01C4 */ nop
/* 01C8 */ lw     $gp, 0x18($sp)
/* 01CC */ lui    $at, 0x3F80
/* 01D0 */ mtc1   $at, $f2
/* 01D4 */ lw     $v1, GOT_data($gp)
/* 01D8 */ lw     $at, GOT_ro($gp)
/* 01DC */ addiu  $t6, $zero, -0x1
/* 01E0 */ addiu  $v1, $v1, %lo(data_40)
/* 01E4 */ lwc1   $f4, 0x0($v1)
/* 01E8 */ lwc1   $f6, %lo(ro_C)($at)
/* 01EC */ lw     $a0, 0xB4($sp)
/* 01F0 */ lw     $a2, 0xB8($sp)
/* 01F4 */ add.s  $f8, $f4, $f6
/* 01F8 */ lw     $a3, 0xB0($sp)
/* 01FC */ sw     $t6, 0x28($sp)
/* 0200 */ swc1   $f8, 0x0($v1)
/* 0204 */ lwc1   $f10, 0x0($v1)
/* 0208 */ c.lt.s $f2, $f10
/* 020C */ nop
/* 0210 */ bc1f   .L224
/* 0214 */ nop
/* 0218 */ lw     $at, GOT_ro($gp)
/* 021C */ lwc1   $f16, %lo(ro_10)($at)
/* 0220 */ swc1   $f16, 0x0($v1)
.L224:
/* 0224 */ lw     $v1, GOT_data($gp)
/* 0228 */ lw     $at, GOT_ro($gp)
/* 022C */ addiu  $v1, $v1, %lo(data_44)
/* 0230 */ lwc1   $f18, 0x0($v1)
/* 0234 */ lwc1   $f4, %lo(ro_14)($at)
/* 0238 */ add.s  $f6, $f18, $f4
/* 023C */ swc1   $f6, 0x0($v1)
/* 0240 */ lwc1   $f8, 0x0($v1)
/* 0244 */ c.lt.s $f2, $f8
/* 0248 */ nop
/* 024C */ bc1f   .L260
/* 0250 */ nop
/* 0254 */ lw     $at, GOT_ro($gp)
/* 0258 */ lwc1   $f10, %lo(ro_18)($at)
/* 025C */ swc1   $f10, 0x0($v1)
.L260:
/* 0260 */ bnez   $a3, .L270
/* 0264 */ lw     $t7, 0xBC($sp)
/* 0268 */ b      .L1F8C
/* 026C */ addiu  $v0, $zero, -0x1
.L270:
/* 0270 */ lui    $at, 0x20
/* 0274 */ and    $t8, $t7, $at
/* 0278 */ beqz   $t8, .L2D0
/* 027C */ sw     $t8, 0x24($sp)
/* 0280 */ bnel   $a2, $zero, .L294
/* 0284 */ lwc1   $f16, 0xC($a2)
/* 0288 */ b      .L1F8C
/* 028C */ addiu  $v0, $zero, -0x1
/* 0290 */ lwc1   $f16, 0xC($a2)
.L294:
/* 0294 */ lb     $t2, 0xC3($sp)
/* 0298 */ swc1   $f16, 0x64($sp)
/* 029C */ lwc1   $f18, 0x10($a2)
/* 02A0 */ swc1   $f18, 0x68($sp)
/* 02A4 */ lwc1   $f4, 0x14($a2)
/* 02A8 */ swc1   $f4, 0x6C($sp)
/* 02AC */ lwc1   $f6, 0x8($a2)
/* 02B0 */ swc1   $f6, 0x60($sp)
/* 02B4 */ lh     $t9, 0x4($a2)
/* 02B8 */ sh     $t9, 0x5C($sp)
/* 02BC */ lh     $t0, 0x2($a2)
/* 02C0 */ sh     $t0, 0x5A($sp)
/* 02C4 */ lh     $t1, 0x0($a2)
/* 02C8 */ sb     $t2, 0xAE($sp)
/* 02CC */ sh     $t1, 0x58($sp)
.L2D0:
/* 02D0 */ mtc1   $zero, $f0
/* 02D4 */ addiu  $t1, $a0, -0x84
/* 02D8 */ addiu  $t3, $zero, -0x1
/* 02DC */ addiu  $t4, $zero, 0xFF
/* 02E0 */ ori    $t5, $zero, 0xFFFF
/* 02E4 */ ori    $t6, $zero, 0xFFFF
/* 02E8 */ ori    $t7, $zero, 0xFFFF
/* 02EC */ ori    $t8, $zero, 0xFFFF
/* 02F0 */ ori    $t9, $zero, 0xFFFF
/* 02F4 */ ori    $t0, $zero, 0xFFFF
/* 02F8 */ sltiu  $at, $t1, 0x2C
/* 02FC */ or     $v1, $zero, $zero
/* 0300 */ sw     $zero, 0x94($sp)
/* 0304 */ sb     $a0, 0xAA($sp)
/* 0308 */ sw     $a3, 0x4C($sp)
/* 030C */ sw     $zero, 0x54($sp)
/* 0310 */ sw     $t3, 0x50($sp)
/* 0314 */ sb     $t4, 0xAC($sp)
/* 0318 */ sb     $zero, 0xAD($sp)
/* 031C */ sh     $zero, 0x8E($sp)
/* 0320 */ sh     $t5, 0xA4($sp)
/* 0324 */ sh     $t6, 0xA6($sp)
/* 0328 */ sh     $t7, 0xA8($sp)
/* 032C */ sw     $t8, 0x98($sp)
/* 0330 */ sw     $t9, 0x9C($sp)
/* 0334 */ sw     $t0, 0xA0($sp)
/* 0338 */ sh     $zero, 0x8C($sp)
/* 033C */ sw     $zero, 0x90($sp)
/* 0340 */ swc1   $f0, 0x7C($sp)
/* 0344 */ swc1   $f0, 0x80($sp)
/* 0348 */ swc1   $f0, 0x84($sp)
/* 034C */ swc1   $f0, 0x70($sp)
/* 0350 */ swc1   $f0, 0x74($sp)
/* 0354 */ swc1   $f0, 0x78($sp)
/* 0358 */ beqz   $at, .L1EBC
/* 035C */ swc1   $f0, 0x88($sp)
/* 0360 */ lw     $at, GOT_ro($gp)
/* 0364 */ sll    $t1, $t1, 2
/* 0368 */ addu   $at, $at, $t1
/* 036C */ lw     $t1, %lo(jtbl_1C)($at)
/* 0370 */ addu   $t1, $t1, $gp
/* 0374 */ jr     $t1
/* 0378 */ nop
.L37C:
/* 037C */ lw     $t9, GOT_func_800155C4($gp)
/* 0380 */ addiu  $a0, $zero, -0x1E
/* 0384 */ addiu  $a1, $zero, 0x1E
/* 0388 */ jalr   $t9
/* 038C */ nop
/* 0390 */ lw     $gp, 0x18($sp)
/* 0394 */ mtc1   $v0, $f8
/* 0398 */ addiu  $a0, $zero, 0x1E
/* 039C */ lw     $at, GOT_ro($gp)
/* 03A0 */ cvt.s.w $f10, $f8
/* 03A4 */ lw     $t9, GOT_func_800155C4($gp)
/* 03A8 */ lwc1   $f16, %lo(ro_CC)($at)
/* 03AC */ addiu  $a1, $zero, 0x28
/* 03B0 */ mul.s  $f18, $f10, $f16
/* 03B4 */ jalr   $t9
/* 03B8 */ swc1   $f18, 0x70($sp)
/* 03BC */ lw     $gp, 0x18($sp)
/* 03C0 */ mtc1   $v0, $f4
/* 03C4 */ addiu  $a0, $zero, -0x1E
/* 03C8 */ lw     $at, GOT_ro($gp)
/* 03CC */ cvt.s.w $f6, $f4
/* 03D0 */ lw     $t9, GOT_func_800155C4($gp)
/* 03D4 */ lwc1   $f8, %lo(ro_D0)($at)
/* 03D8 */ addiu  $a1, $zero, 0x1E
/* 03DC */ mul.s  $f10, $f6, $f8
/* 03E0 */ jalr   $t9
/* 03E4 */ swc1   $f10, 0x78($sp)
/* 03E8 */ lw     $gp, 0x18($sp)
/* 03EC */ mtc1   $v0, $f16
/* 03F0 */ addiu  $a0, $zero, 0x1E
/* 03F4 */ lw     $at, GOT_ro($gp)
/* 03F8 */ cvt.s.w $f18, $f16
/* 03FC */ lw     $t9, GOT_func_800155C4($gp)
/* 0400 */ lwc1   $f4, %lo(ro_D4)($at)
/* 0404 */ addiu  $a1, $zero, 0x50
/* 0408 */ mul.s  $f6, $f18, $f4
/* 040C */ jalr   $t9
/* 0410 */ swc1   $f6, 0x74($sp)
/* 0414 */ lw     $gp, 0x18($sp)
/* 0418 */ mtc1   $v0, $f8
/* 041C */ addiu  $t2, $zero, 0x46
/* 0420 */ lw     $at, GOT_ro($gp)
/* 0424 */ cvt.s.w $f10, $f8
/* 0428 */ addiu  $t3, $zero, 0xFF
/* 042C */ lwc1   $f16, %lo(ro_D8)($at)
/* 0430 */ lui    $v1, 0x10
/* 0434 */ addiu  $t4, $zero, 0x88
/* 0438 */ sw     $t2, 0x54($sp)
/* 043C */ mul.s  $f18, $f10, $f16
/* 0440 */ sb     $t3, 0xAC($sp)
/* 0444 */ ori    $v1, $v1, 0x200
/* 0448 */ sh     $t4, 0x8E($sp)
/* 044C */ b      .L1EC4
/* 0450 */ swc1   $f18, 0x88($sp)
.L454:
/* 0454 */ lw     $t9, GOT_func_800155C4($gp)
/* 0458 */ addiu  $a0, $zero, -0x1E
/* 045C */ addiu  $a1, $zero, 0x1E
/* 0460 */ jalr   $t9
/* 0464 */ nop
/* 0468 */ lw     $gp, 0x18($sp)
/* 046C */ mtc1   $v0, $f4
/* 0470 */ addiu  $a0, $zero, 0x1E
/* 0474 */ lw     $at, GOT_ro($gp)
/* 0478 */ cvt.s.w $f6, $f4
/* 047C */ lw     $t9, GOT_func_800155C4($gp)
/* 0480 */ lwc1   $f8, %lo(ro_DC)($at)
/* 0484 */ addiu  $a1, $zero, 0x28
/* 0488 */ mul.s  $f10, $f6, $f8
/* 048C */ jalr   $t9
/* 0490 */ swc1   $f10, 0x70($sp)
/* 0494 */ lw     $gp, 0x18($sp)
/* 0498 */ mtc1   $v0, $f16
/* 049C */ addiu  $a0, $zero, -0x1E
/* 04A0 */ lw     $at, GOT_ro($gp)
/* 04A4 */ cvt.s.w $f18, $f16
/* 04A8 */ lw     $t9, GOT_func_800155C4($gp)
/* 04AC */ lwc1   $f4, %lo(ro_E0)($at)
/* 04B0 */ addiu  $a1, $zero, 0x1E
/* 04B4 */ mul.s  $f6, $f18, $f4
/* 04B8 */ jalr   $t9
/* 04BC */ swc1   $f6, 0x78($sp)
/* 04C0 */ lw     $gp, 0x18($sp)
/* 04C4 */ mtc1   $v0, $f8
/* 04C8 */ addiu  $a0, $zero, 0x3C
/* 04CC */ lw     $at, GOT_ro($gp)
/* 04D0 */ cvt.s.w $f10, $f8
/* 04D4 */ lw     $t9, GOT_func_800155C4($gp)
/* 04D8 */ lwc1   $f16, %lo(ro_E4)($at)
/* 04DC */ addiu  $a1, $zero, 0x50
/* 04E0 */ mul.s  $f18, $f10, $f16
/* 04E4 */ jalr   $t9
/* 04E8 */ swc1   $f18, 0x74($sp)
/* 04EC */ lw     $gp, 0x18($sp)
/* 04F0 */ mtc1   $v0, $f4
/* 04F4 */ addiu  $t5, $zero, 0x46
/* 04F8 */ lw     $at, GOT_ro($gp)
/* 04FC */ cvt.s.w $f6, $f4
/* 0500 */ addiu  $t6, $zero, 0x9B
/* 0504 */ lwc1   $f8, %lo(ro_E8)($at)
/* 0508 */ addiu  $t7, $zero, 0x8
/* 050C */ addiu  $t8, $zero, 0xE4
/* 0510 */ sw     $t5, 0x54($sp)
/* 0514 */ mul.s  $f10, $f6, $f8
/* 0518 */ sb     $t6, 0xAC($sp)
/* 051C */ lui    $v1, 0x40
/* 0520 */ sw     $t7, 0x94($sp)
/* 0524 */ sh     $t8, 0x8E($sp)
/* 0528 */ b      .L1EC4
/* 052C */ swc1   $f10, 0x88($sp)
.L530:
/* 0530 */ lw     $t9, GOT_func_800155C4($gp)
/* 0534 */ addiu  $a0, $zero, -0x1E
/* 0538 */ addiu  $a1, $zero, 0x1E
/* 053C */ jalr   $t9
/* 0540 */ nop
/* 0544 */ lw     $gp, 0x18($sp)
/* 0548 */ mtc1   $v0, $f16
/* 054C */ addiu  $a0, $zero, 0x6
/* 0550 */ lw     $at, GOT_ro($gp)
/* 0554 */ cvt.s.w $f18, $f16
/* 0558 */ lw     $t9, GOT_func_800155C4($gp)
/* 055C */ lwc1   $f4, %lo(ro_EC)($at)
/* 0560 */ addiu  $a1, $zero, 0x16
/* 0564 */ mul.s  $f6, $f18, $f4
/* 0568 */ jalr   $t9
/* 056C */ swc1   $f6, 0x70($sp)
/* 0570 */ lw     $gp, 0x18($sp)
/* 0574 */ mtc1   $v0, $f8
/* 0578 */ addiu  $a0, $zero, -0x1E
/* 057C */ lw     $at, GOT_ro($gp)
/* 0580 */ cvt.s.w $f10, $f8
/* 0584 */ lw     $t9, GOT_func_800155C4($gp)
/* 0588 */ lwc1   $f16, %lo(ro_F0)($at)
/* 058C */ addiu  $a1, $zero, 0x1E
/* 0590 */ mul.s  $f18, $f10, $f16
/* 0594 */ jalr   $t9
/* 0598 */ swc1   $f18, 0x74($sp)
/* 059C */ lw     $gp, 0x18($sp)
/* 05A0 */ mtc1   $v0, $f4
/* 05A4 */ addiu  $a0, $zero, -0x32
/* 05A8 */ lw     $at, GOT_ro($gp)
/* 05AC */ cvt.s.w $f6, $f4
/* 05B0 */ lw     $t9, GOT_func_800155C4($gp)
/* 05B4 */ lwc1   $f8, %lo(ro_F4)($at)
/* 05B8 */ addiu  $a1, $zero, 0x32
/* 05BC */ mul.s  $f10, $f6, $f8
/* 05C0 */ jalr   $t9
/* 05C4 */ swc1   $f10, 0x78($sp)
/* 05C8 */ lw     $gp, 0x18($sp)
/* 05CC */ mtc1   $v0, $f16
/* 05D0 */ mtc1   $zero, $f0
/* 05D4 */ lw     $at, GOT_ro($gp)
/* 05D8 */ cvt.s.w $f18, $f16
/* 05DC */ lw     $t9, GOT_func_800155C4($gp)
/* 05E0 */ lwc1   $f4, %lo(ro_F8)($at)
/* 05E4 */ addiu  $a0, $zero, -0x32
/* 05E8 */ addiu  $a1, $zero, 0x32
/* 05EC */ swc1   $f0, 0x80($sp)
/* 05F0 */ mul.s  $f6, $f18, $f4
/* 05F4 */ jalr   $t9
/* 05F8 */ swc1   $f6, 0x7C($sp)
/* 05FC */ lw     $gp, 0x18($sp)
/* 0600 */ mtc1   $v0, $f8
/* 0604 */ addiu  $t9, $zero, 0x91
/* 0608 */ lw     $at, GOT_ro($gp)
/* 060C */ cvt.s.w $f10, $f8
/* 0610 */ sw     $t9, 0x54($sp)
/* 0614 */ lwc1   $f16, %lo(ro_FC)($at)
/* 0618 */ lw     $at, GOT_ro($gp)
/* 061C */ lw     $t9, GOT_func_800155C4($gp)
/* 0620 */ addiu  $t0, $zero, 0xFF
/* 0624 */ mul.s  $f18, $f10, $f16
/* 0628 */ lwc1   $f4, %lo(ro_100)($at)
/* 062C */ ori    $t1, $zero, 0xFFFF
/* 0630 */ sb     $t0, 0xAC($sp)
/* 0634 */ sh     $t1, 0xA4($sp)
/* 0638 */ or     $a0, $zero, $zero
/* 063C */ addiu  $a1, $zero, 0x2710
/* 0640 */ swc1   $f18, 0x84($sp)
/* 0644 */ jalr   $t9
/* 0648 */ swc1   $f4, 0x88($sp)
/* 064C */ lui    $t7, 0x260
/* 0650 */ addiu  $t2, $v0, 0x3CAF
/* 0654 */ addiu  $t3, $zero, 0x3CAF
/* 0658 */ ori    $t4, $zero, 0xF52F
/* 065C */ ori    $t5, $zero, 0xF52F
/* 0660 */ ori    $t6, $zero, 0xF52F
/* 0664 */ lui    $v1, 0x300
/* 0668 */ ori    $t7, $t7, 0x20
/* 066C */ addiu  $t8, $zero, 0xE4
/* 0670 */ sh     $t2, 0xA6($sp)
/* 0674 */ lw     $gp, 0x18($sp)
/* 0678 */ sh     $t3, 0xA8($sp)
/* 067C */ sw     $t4, 0x98($sp)
/* 0680 */ sw     $t5, 0x9C($sp)
/* 0684 */ sw     $t6, 0xA0($sp)
/* 0688 */ ori    $v1, $v1, 0x20
/* 068C */ sw     $t7, 0x94($sp)
/* 0690 */ b      .L1EC4
/* 0694 */ sh     $t8, 0x8E($sp)
.L698:
/* 0698 */ lw     $t9, GOT_func_800155C4($gp)
/* 069C */ addiu  $a0, $zero, -0x32
/* 06A0 */ addiu  $a1, $zero, 0x32
/* 06A4 */ jalr   $t9
/* 06A8 */ nop
/* 06AC */ lw     $gp, 0x18($sp)
/* 06B0 */ mtc1   $v0, $f6
/* 06B4 */ mtc1   $zero, $f0
/* 06B8 */ lw     $at, GOT_ro($gp)
/* 06BC */ cvt.s.w $f8, $f6
/* 06C0 */ lw     $t9, GOT_func_800155C4($gp)
/* 06C4 */ lwc1   $f10, %lo(ro_104)($at)
/* 06C8 */ addiu  $a0, $zero, -0x32
/* 06CC */ addiu  $a1, $zero, 0x32
/* 06D0 */ swc1   $f0, 0x80($sp)
/* 06D4 */ mul.s  $f16, $f8, $f10
/* 06D8 */ jalr   $t9
/* 06DC */ swc1   $f16, 0x7C($sp)
/* 06E0 */ lw     $gp, 0x18($sp)
/* 06E4 */ mtc1   $v0, $f18
/* 06E8 */ addiu  $a0, $zero, -0x8
/* 06EC */ lw     $at, GOT_ro($gp)
/* 06F0 */ cvt.s.w $f4, $f18
/* 06F4 */ lw     $t9, GOT_func_800155C4($gp)
/* 06F8 */ lwc1   $f6, %lo(ro_108)($at)
/* 06FC */ addiu  $a1, $zero, 0x8
/* 0700 */ mul.s  $f8, $f4, $f6
/* 0704 */ jalr   $t9
/* 0708 */ swc1   $f8, 0x84($sp)
/* 070C */ lw     $gp, 0x18($sp)
/* 0710 */ mtc1   $v0, $f10
/* 0714 */ addiu  $a0, $zero, 0x9
/* 0718 */ lw     $at, GOT_ro($gp)
/* 071C */ cvt.s.w $f16, $f10
/* 0720 */ lw     $t9, GOT_func_800155C4($gp)
/* 0724 */ lwc1   $f18, %lo(ro_10C)($at)
/* 0728 */ addiu  $a1, $zero, 0xC
/* 072C */ mul.s  $f4, $f16, $f18
/* 0730 */ jalr   $t9
/* 0734 */ swc1   $f4, 0x70($sp)
/* 0738 */ lw     $gp, 0x18($sp)
/* 073C */ mtc1   $v0, $f6
/* 0740 */ addiu  $a0, $zero, -0x8
/* 0744 */ lw     $at, GOT_ro($gp)
/* 0748 */ cvt.s.w $f8, $f6
/* 074C */ lw     $t9, GOT_func_800155C4($gp)
/* 0750 */ lwc1   $f10, %lo(ro_110)($at)
/* 0754 */ addiu  $a1, $zero, 0x8
/* 0758 */ mul.s  $f16, $f8, $f10
/* 075C */ jalr   $t9
/* 0760 */ swc1   $f16, 0x74($sp)
/* 0764 */ lw     $gp, 0x18($sp)
/* 0768 */ mtc1   $v0, $f18
/* 076C */ addiu  $a0, $zero, 0xA
/* 0770 */ lw     $at, GOT_ro($gp)
/* 0774 */ cvt.s.w $f4, $f18
/* 0778 */ lw     $t9, GOT_func_800155C4($gp)
/* 077C */ lwc1   $f6, %lo(ro_114)($at)
/* 0780 */ addiu  $a1, $zero, 0xF
/* 0784 */ mul.s  $f8, $f4, $f6
/* 0788 */ jalr   $t9
/* 078C */ swc1   $f8, 0x78($sp)
/* 0790 */ lw     $gp, 0x18($sp)
/* 0794 */ mtc1   $v0, $f10
/* 0798 */ or     $a0, $zero, $zero
/* 079C */ lw     $at, GOT_ro($gp)
/* 07A0 */ cvt.s.w $f16, $f10
/* 07A4 */ lw     $t9, GOT_func_800155C4($gp)
/* 07A8 */ lwc1   $f18, %lo(ro_118)($at)
/* 07AC */ addiu  $a1, $zero, 0x14
/* 07B0 */ mul.s  $f4, $f16, $f18
/* 07B4 */ jalr   $t9
/* 07B8 */ swc1   $f4, 0x88($sp)
/* 07BC */ addiu  $t9, $v0, 0x5F
/* 07C0 */ addiu  $t0, $zero, 0xFF
/* 07C4 */ addiu  $t1, $zero, 0x60
/* 07C8 */ addiu  $t2, $zero, 0x3CAF
/* 07CC */ addiu  $t3, $zero, 0x3CAF
/* 07D0 */ addiu  $t4, $zero, 0x3CAF
/* 07D4 */ ori    $t5, $zero, 0xA70F
/* 07D8 */ ori    $t6, $zero, 0xA70F
/* 07DC */ ori    $t7, $zero, 0xA70F
/* 07E0 */ lui    $v1, 0x8018
/* 07E4 */ addiu  $t8, $zero, 0x20
/* 07E8 */ sw     $t9, 0x54($sp)
/* 07EC */ lw     $gp, 0x18($sp)
/* 07F0 */ sb     $t0, 0xAC($sp)
/* 07F4 */ sh     $t1, 0x8E($sp)
/* 07F8 */ sh     $t2, 0xA4($sp)
/* 07FC */ sh     $t3, 0xA6($sp)
/* 0800 */ sh     $t4, 0xA8($sp)
/* 0804 */ sw     $t5, 0x98($sp)
/* 0808 */ sw     $t6, 0x9C($sp)
/* 080C */ sw     $t7, 0xA0($sp)
/* 0810 */ sb     $zero, 0xAD($sp)
/* 0814 */ ori    $v1, $v1, 0x100
/* 0818 */ b      .L1EC4
/* 081C */ sw     $t8, 0x94($sp)
.L820:
/* 0820 */ lw     $t9, GOT_func_800155C4($gp)
/* 0824 */ addiu  $a0, $zero, -0x28
/* 0828 */ addiu  $a1, $zero, 0x28
/* 082C */ jalr   $t9
/* 0830 */ nop
/* 0834 */ lw     $gp, 0x18($sp)
/* 0838 */ mtc1   $v0, $f6
/* 083C */ addiu  $a0, $zero, 0x4
/* 0840 */ lw     $at, GOT_ro($gp)
/* 0844 */ cvt.s.w $f8, $f6
/* 0848 */ lw     $t9, GOT_func_800155C4($gp)
/* 084C */ lwc1   $f10, %lo(ro_11C)($at)
/* 0850 */ addiu  $a1, $zero, 0xA
/* 0854 */ mul.s  $f16, $f8, $f10
/* 0858 */ jalr   $t9
/* 085C */ swc1   $f16, 0x70($sp)
/* 0860 */ lw     $gp, 0x18($sp)
/* 0864 */ mtc1   $v0, $f18
/* 0868 */ addiu  $a0, $zero, -0x28
/* 086C */ lw     $at, GOT_ro($gp)
/* 0870 */ cvt.s.w $f4, $f18
/* 0874 */ lw     $t9, GOT_func_800155C4($gp)
/* 0878 */ lwc1   $f6, %lo(ro_120)($at)
/* 087C */ addiu  $a1, $zero, 0x28
/* 0880 */ mul.s  $f8, $f4, $f6
/* 0884 */ jalr   $t9
/* 0888 */ swc1   $f8, 0x74($sp)
/* 088C */ lw     $gp, 0x18($sp)
/* 0890 */ mtc1   $v0, $f10
/* 0894 */ addiu  $a0, $zero, 0x28
/* 0898 */ lw     $at, GOT_ro($gp)
/* 089C */ cvt.s.w $f16, $f10
/* 08A0 */ lw     $t9, GOT_func_800155C4($gp)
/* 08A4 */ lwc1   $f18, %lo(ro_124)($at)
/* 08A8 */ addiu  $a1, $zero, 0x50
/* 08AC */ mul.s  $f4, $f16, $f18
/* 08B0 */ jalr   $t9
/* 08B4 */ swc1   $f4, 0x78($sp)
/* 08B8 */ lw     $gp, 0x18($sp)
/* 08BC */ mtc1   $v0, $f6
/* 08C0 */ addiu  $t9, $zero, 0x46
/* 08C4 */ lw     $at, GOT_ro($gp)
/* 08C8 */ cvt.s.w $f8, $f6
/* 08CC */ addiu  $t0, $zero, 0xFF
/* 08D0 */ lwc1   $f10, %lo(ro_128)($at)
/* 08D4 */ lui    $v1, 0x140
/* 08D8 */ addiu  $t1, $zero, 0xDF
/* 08DC */ sw     $t9, 0x54($sp)
/* 08E0 */ mul.s  $f16, $f8, $f10
/* 08E4 */ sb     $t0, 0xAC($sp)
/* 08E8 */ ori    $v1, $v1, 0x211
/* 08EC */ sh     $t1, 0x8E($sp)
/* 08F0 */ b      .L1EC4
/* 08F4 */ swc1   $f16, 0x88($sp)
.L8F8:
/* 08F8 */ lw     $t2, 0xC4($sp)
/* 08FC */ sw     $v1, 0x90($sp)
/* 0900 */ addiu  $t3, $zero, 0x28
/* 0904 */ bnel   $t2, $zero, .L918
/* 0908 */ lwc1   $f18, 0x18($v0)
/* 090C */ b      .L1F8C
/* 0910 */ or     $v0, $zero, $zero
/* 0914 */ lwc1   $f18, 0x18($v0)
.L918:
/* 0918 */ lw     $at, GOT_ro($gp)
/* 091C */ addiu  $t4, $zero, 0xFF
/* 0920 */ swc1   $f18, 0x7C($sp)
/* 0924 */ lwc1   $f4, 0x1C($v0)
/* 0928 */ lwc1   $f8, %lo(ro_12C)($at)
/* 092C */ addiu  $t5, $zero, 0x110
/* 0930 */ swc1   $f4, 0x80($sp)
/* 0934 */ lwc1   $f6, 0x20($v0)
/* 0938 */ sw     $t3, 0x54($sp)
/* 093C */ sb     $t4, 0xAC($sp)
/* 0940 */ sw     $t5, 0x90($sp)
/* 0944 */ swc1   $f8, 0x88($sp)
/* 0948 */ swc1   $f6, 0x84($sp)
/* 094C */ lh     $t6, 0x4($a2)
/* 0950 */ addiu  $v1, $zero, 0x110
/* 0954 */ addiu  $t7, $t6, 0x170
/* 0958 */ b      .L1EC4
/* 095C */ sh     $t7, 0x8E($sp)
.L960:
/* 0960 */ lw     $at, GOT_ro($gp)
/* 0964 */ lw     $t9, GOT_func_800155C4($gp)
/* 0968 */ addiu  $a0, $zero, -0x64
/* 096C */ lwc1   $f10, %lo(ro_130)($at)
/* 0970 */ addiu  $a1, $zero, 0x64
/* 0974 */ jalr   $t9
/* 0978 */ swc1   $f10, 0x7C($sp)
/* 097C */ mtc1   $v0, $f16
/* 0980 */ lw     $gp, 0x18($sp)
/* 0984 */ addiu  $a0, $zero, -0x64
/* 0988 */ cvt.s.w $f18, $f16
/* 098C */ lw     $t9, GOT_func_800155C4($gp)
/* 0990 */ addiu  $a1, $zero, 0x64
/* 0994 */ jalr   $t9
/* 0998 */ swc1   $f18, 0x80($sp)
/* 099C */ mtc1   $v0, $f4
/* 09A0 */ lw     $gp, 0x18($sp)
/* 09A4 */ lui    $at, 0x40C0
/* 09A8 */ cvt.s.w $f6, $f4
/* 09AC */ lw     $t9, GOT_func_800155C4($gp)
/* 09B0 */ mtc1   $at, $f8
/* 09B4 */ addiu  $a0, $zero, 0x28
/* 09B8 */ addiu  $a1, $zero, 0x50
/* 09BC */ swc1   $f8, 0x70($sp)
/* 09C0 */ jalr   $t9
/* 09C4 */ swc1   $f6, 0x84($sp)
/* 09C8 */ lw     $gp, 0x18($sp)
/* 09CC */ mtc1   $v0, $f10
/* 09D0 */ addiu  $t8, $zero, 0x10E
/* 09D4 */ lw     $at, GOT_ro($gp)
/* 09D8 */ cvt.s.w $f16, $f10
/* 09DC */ addiu  $t9, $zero, 0x10
/* 09E0 */ lwc1   $f18, %lo(ro_134)($at)
/* 09E4 */ addiu  $t0, $zero, 0xF
/* 09E8 */ lui    $v1, 0x200
/* 09EC */ addiu  $t1, $zero, 0x5F
/* 09F0 */ mul.s  $f4, $f16, $f18
/* 09F4 */ sw     $t8, 0x54($sp)
/* 09F8 */ sb     $t9, 0xAD($sp)
/* 09FC */ sb     $t0, 0xAC($sp)
/* 0A00 */ ori    $v1, $v1, 0x11
/* 0A04 */ sh     $t1, 0x8E($sp)
/* 0A08 */ b      .L1EC4
/* 0A0C */ swc1   $f4, 0x88($sp)
.LA10:
/* 0A10 */ lw     $t9, GOT_func_800155C4($gp)
/* 0A14 */ addiu  $a0, $zero, -0x78
/* 0A18 */ addiu  $a1, $zero, 0x78
/* 0A1C */ jalr   $t9
/* 0A20 */ nop
/* 0A24 */ mtc1   $v0, $f6
/* 0A28 */ lw     $gp, 0x18($sp)
/* 0A2C */ addiu  $a0, $zero, -0x78
/* 0A30 */ cvt.s.w $f8, $f6
/* 0A34 */ lw     $t9, GOT_func_800155C4($gp)
/* 0A38 */ addiu  $a1, $zero, 0x78
/* 0A3C */ jalr   $t9
/* 0A40 */ swc1   $f8, 0x7C($sp)
/* 0A44 */ mtc1   $v0, $f10
/* 0A48 */ lw     $gp, 0x18($sp)
/* 0A4C */ addiu  $a0, $zero, -0x78
/* 0A50 */ cvt.s.w $f16, $f10
/* 0A54 */ lw     $t9, GOT_func_800155C4($gp)
/* 0A58 */ addiu  $a1, $zero, 0x78
/* 0A5C */ jalr   $t9
/* 0A60 */ swc1   $f16, 0x80($sp)
/* 0A64 */ mtc1   $v0, $f18
/* 0A68 */ lw     $gp, 0x18($sp)
/* 0A6C */ addiu  $a0, $zero, -0x28
/* 0A70 */ cvt.s.w $f4, $f18
/* 0A74 */ lw     $t9, GOT_func_800155C4($gp)
/* 0A78 */ addiu  $a1, $zero, 0x28
/* 0A7C */ jalr   $t9
/* 0A80 */ swc1   $f4, 0x84($sp)
/* 0A84 */ lw     $gp, 0x18($sp)
/* 0A88 */ mtc1   $v0, $f6
/* 0A8C */ addiu  $a0, $zero, 0x4
/* 0A90 */ lw     $at, GOT_ro($gp)
/* 0A94 */ cvt.s.w $f8, $f6
/* 0A98 */ lw     $t9, GOT_func_800155C4($gp)
/* 0A9C */ lwc1   $f10, %lo(ro_138)($at)
/* 0AA0 */ addiu  $a1, $zero, 0xA
/* 0AA4 */ mul.s  $f16, $f8, $f10
/* 0AA8 */ jalr   $t9
/* 0AAC */ swc1   $f16, 0x70($sp)
/* 0AB0 */ lw     $gp, 0x18($sp)
/* 0AB4 */ mtc1   $v0, $f18
/* 0AB8 */ addiu  $a0, $zero, -0x28
/* 0ABC */ lw     $at, GOT_ro($gp)
/* 0AC0 */ cvt.s.w $f4, $f18
/* 0AC4 */ lw     $t9, GOT_func_800155C4($gp)
/* 0AC8 */ lwc1   $f6, %lo(ro_13C)($at)
/* 0ACC */ addiu  $a1, $zero, 0x28
/* 0AD0 */ mul.s  $f8, $f4, $f6
/* 0AD4 */ jalr   $t9
/* 0AD8 */ swc1   $f8, 0x74($sp)
/* 0ADC */ lw     $gp, 0x18($sp)
/* 0AE0 */ mtc1   $v0, $f10
/* 0AE4 */ addiu  $a0, $zero, 0x28
/* 0AE8 */ lw     $at, GOT_ro($gp)
/* 0AEC */ cvt.s.w $f16, $f10
/* 0AF0 */ lw     $t9, GOT_func_800155C4($gp)
/* 0AF4 */ lwc1   $f18, %lo(ro_140)($at)
/* 0AF8 */ addiu  $a1, $zero, 0x50
/* 0AFC */ mul.s  $f4, $f16, $f18
/* 0B00 */ jalr   $t9
/* 0B04 */ swc1   $f4, 0x78($sp)
/* 0B08 */ lw     $gp, 0x18($sp)
/* 0B0C */ mtc1   $v0, $f6
/* 0B10 */ addiu  $t2, $zero, 0x46
/* 0B14 */ lw     $at, GOT_ro($gp)
/* 0B18 */ cvt.s.w $f8, $f6
/* 0B1C */ addiu  $t3, $zero, 0xFF
/* 0B20 */ lwc1   $f10, %lo(ro_144)($at)
/* 0B24 */ addiu  $t4, $zero, 0x378
/* 0B28 */ lui    $v1, 0x8000
/* 0B2C */ addiu  $t5, $zero, 0x125
/* 0B30 */ mul.s  $f16, $f8, $f10
/* 0B34 */ sw     $t2, 0x54($sp)
/* 0B38 */ sb     $t3, 0xAC($sp)
/* 0B3C */ sw     $t4, 0x50($sp)
/* 0B40 */ ori    $v1, $v1, 0x119
/* 0B44 */ sh     $t5, 0x8E($sp)
/* 0B48 */ b      .L1EC4
/* 0B4C */ swc1   $f16, 0x88($sp)
.LB50:
/* 0B50 */ bnez   $a2, .LB7C
/* 0B54 */ lui    $at, 0xC110
/* 0B58 */ lw     $v0, GOT_bss($gp)
/* 0B5C */ addiu  $v0, $v0, %lo(bss_0)
/* 0B60 */ swc1   $f0, 0xC($v0)
/* 0B64 */ swc1   $f0, 0x10($v0)
/* 0B68 */ swc1   $f0, 0x14($v0)
/* 0B6C */ swc1   $f2, 0x8($v0)
/* 0B70 */ sh     $zero, 0x0($v0)
/* 0B74 */ sh     $zero, 0x2($v0)
/* 0B78 */ sh     $zero, 0x4($v0)
.LB7C:
/* 0B7C */ mtc1   $at, $f18
/* 0B80 */ lui    $at, 0xC000
/* 0B84 */ mtc1   $at, $f4
/* 0B88 */ lw     $t9, GOT_func_80015DAC($gp)
/* 0B8C */ swc1   $f0, 0x7C($sp)
/* 0B90 */ swc1   $f0, 0x3C($sp)
/* 0B94 */ swc1   $f0, 0x40($sp)
/* 0B98 */ swc1   $f0, 0x44($sp)
/* 0B9C */ swc1   $f2, 0x38($sp)
/* 0BA0 */ swc1   $f18, 0x80($sp)
/* 0BA4 */ swc1   $f4, 0x84($sp)
/* 0BA8 */ lh     $t6, 0x4($a3)
/* 0BAC */ sh     $zero, 0x32($sp)
/* 0BB0 */ sh     $zero, 0x30($sp)
/* 0BB4 */ addiu  $a0, $sp, 0x30
/* 0BB8 */ addiu  $a1, $sp, 0x7C
/* 0BBC */ jalr   $t9
/* 0BC0 */ sh     $t6, 0x34($sp)
/* 0BC4 */ lw     $gp, 0x18($sp)
/* 0BC8 */ addiu  $t7, $zero, 0x5A
/* 0BCC */ addiu  $t8, $zero, 0xFF
/* 0BD0 */ lw     $at, GOT_ro($gp)
/* 0BD4 */ lui    $v1, 0x4
/* 0BD8 */ addiu  $t9, $zero, 0x65
/* 0BDC */ lwc1   $f6, %lo(ro_148)($at)
/* 0BE0 */ sw     $t7, 0x54($sp)
/* 0BE4 */ sb     $t8, 0xAC($sp)
/* 0BE8 */ ori    $v1, $v1, 0x200
/* 0BEC */ sh     $t9, 0x8E($sp)
/* 0BF0 */ b      .L1EC4
/* 0BF4 */ swc1   $f6, 0x88($sp)
.LBF8:
/* 0BF8 */ bnez   $a2, .LC24
/* 0BFC */ addiu  $a0, $sp, 0x30
/* 0C00 */ lw     $v0, GOT_bss($gp)
/* 0C04 */ addiu  $a2, $v0, %lo(bss_0)
/* 0C08 */ swc1   $f0, 0xC($a2)
/* 0C0C */ swc1   $f0, 0x10($a2)
/* 0C10 */ swc1   $f0, 0x14($a2)
/* 0C14 */ swc1   $f2, 0x8($a2)
/* 0C18 */ sh     $zero, 0x0($a2)
/* 0C1C */ sh     $zero, 0x2($a2)
/* 0C20 */ sh     $zero, 0x4($a2)
.LC24:
/* 0C24 */ beqz   $a2, .LC48
/* 0C28 */ addiu  $a1, $sp, 0x7C
/* 0C2C */ lwc1   $f8, 0xC($a2)
/* 0C30 */ swc1   $f8, 0x7C($sp)
/* 0C34 */ lwc1   $f10, 0x10($a2)
/* 0C38 */ swc1   $f10, 0x80($sp)
/* 0C3C */ lwc1   $f16, 0x14($a2)
/* 0C40 */ b      .LC64
/* 0C44 */ swc1   $f16, 0x84($sp)
.LC48:
/* 0C48 */ lui    $at, 0xC110
/* 0C4C */ mtc1   $at, $f18
/* 0C50 */ lui    $at, 0xC000
/* 0C54 */ mtc1   $at, $f4
/* 0C58 */ swc1   $f0, 0x7C($sp)
/* 0C5C */ swc1   $f18, 0x80($sp)
/* 0C60 */ swc1   $f4, 0x84($sp)
.LC64:
/* 0C64 */ lw     $t9, GOT_func_80015DAC($gp)
/* 0C68 */ swc1   $f0, 0x3C($sp)
/* 0C6C */ swc1   $f0, 0x40($sp)
/* 0C70 */ swc1   $f0, 0x44($sp)
/* 0C74 */ swc1   $f2, 0x38($sp)
/* 0C78 */ lh     $t0, 0x4($a3)
/* 0C7C */ sh     $zero, 0x32($sp)
/* 0C80 */ sh     $zero, 0x30($sp)
/* 0C84 */ jalr   $t9
/* 0C88 */ sh     $t0, 0x34($sp)
/* 0C8C */ lw     $gp, 0x18($sp)
/* 0C90 */ addiu  $t1, $zero, 0xA
/* 0C94 */ addiu  $t2, $zero, 0x41
/* 0C98 */ lw     $at, GOT_ro($gp)
/* 0C9C */ lui    $v1, 0x8
/* 0CA0 */ addiu  $t3, $zero, 0x65
/* 0CA4 */ lwc1   $f6, %lo(ro_14C)($at)
/* 0CA8 */ sw     $t1, 0x54($sp)
/* 0CAC */ sb     $t2, 0xAC($sp)
/* 0CB0 */ ori    $v1, $v1, 0x110
/* 0CB4 */ sh     $t3, 0x8E($sp)
/* 0CB8 */ b      .L1EC4
/* 0CBC */ swc1   $f6, 0x88($sp)
.LCC0:
/* 0CC0 */ lw     $t9, GOT_func_800155C4($gp)
/* 0CC4 */ addiu  $a0, $zero, -0x28
/* 0CC8 */ addiu  $a1, $zero, 0x28
/* 0CCC */ jalr   $t9
/* 0CD0 */ nop
/* 0CD4 */ lw     $gp, 0x18($sp)
/* 0CD8 */ mtc1   $v0, $f8
/* 0CDC */ addiu  $a0, $zero, -0x28
/* 0CE0 */ lw     $at, GOT_ro($gp)
/* 0CE4 */ cvt.s.w $f10, $f8
/* 0CE8 */ lw     $t9, GOT_func_800155C4($gp)
/* 0CEC */ lwc1   $f16, %lo(ro_150)($at)
/* 0CF0 */ addiu  $a1, $zero, 0x28
/* 0CF4 */ mul.s  $f18, $f10, $f16
/* 0CF8 */ jalr   $t9
/* 0CFC */ swc1   $f18, 0x70($sp)
/* 0D00 */ lw     $gp, 0x18($sp)
/* 0D04 */ mtc1   $v0, $f4
/* 0D08 */ addiu  $a0, $zero, -0x28
/* 0D0C */ lw     $at, GOT_ro($gp)
/* 0D10 */ cvt.s.w $f6, $f4
/* 0D14 */ lw     $t9, GOT_func_800155C4($gp)
/* 0D18 */ lwc1   $f8, %lo(ro_154)($at)
/* 0D1C */ addiu  $a1, $zero, 0x28
/* 0D20 */ mul.s  $f10, $f6, $f8
/* 0D24 */ jalr   $t9
/* 0D28 */ swc1   $f10, 0x74($sp)
/* 0D2C */ lw     $gp, 0x18($sp)
/* 0D30 */ mtc1   $v0, $f16
/* 0D34 */ addiu  $t4, $zero, 0x50
/* 0D38 */ lw     $at, GOT_ro($gp)
/* 0D3C */ cvt.s.w $f18, $f16
/* 0D40 */ addiu  $t5, $zero, 0xFF
/* 0D44 */ lwc1   $f0, %lo(ro_158)($at)
/* 0D48 */ lui    $v1, 0x10
/* 0D4C */ addiu  $t6, $zero, 0x30
/* 0D50 */ sw     $t4, 0x54($sp)
/* 0D54 */ mul.s  $f4, $f18, $f0
/* 0D58 */ sb     $t5, 0xAC($sp)
/* 0D5C */ ori    $v1, $v1, 0x110
/* 0D60 */ sh     $t6, 0x8E($sp)
/* 0D64 */ swc1   $f0, 0x88($sp)
/* 0D68 */ b      .L1EC4
/* 0D6C */ swc1   $f4, 0x78($sp)
.LD70:
/* 0D70 */ lw     $t9, GOT_func_800155C4($gp)
/* 0D74 */ addiu  $a0, $zero, -0x6
/* 0D78 */ addiu  $a1, $zero, 0x6
/* 0D7C */ jalr   $t9
/* 0D80 */ nop
/* 0D84 */ mtc1   $v0, $f6
/* 0D88 */ lw     $gp, 0x18($sp)
/* 0D8C */ addiu  $a0, $zero, -0x6
/* 0D90 */ cvt.s.w $f8, $f6
/* 0D94 */ lw     $t9, GOT_func_800155C4($gp)
/* 0D98 */ addiu  $a1, $zero, 0x6
/* 0D9C */ jalr   $t9
/* 0DA0 */ swc1   $f8, 0x7C($sp)
/* 0DA4 */ mtc1   $v0, $f10
/* 0DA8 */ lw     $gp, 0x18($sp)
/* 0DAC */ addiu  $a0, $zero, -0x6
/* 0DB0 */ cvt.s.w $f16, $f10
/* 0DB4 */ lw     $t9, GOT_func_800155C4($gp)
/* 0DB8 */ addiu  $a1, $zero, 0x6
/* 0DBC */ jalr   $t9
/* 0DC0 */ swc1   $f16, 0x80($sp)
/* 0DC4 */ mtc1   $v0, $f18
/* 0DC8 */ lw     $gp, 0x18($sp)
/* 0DCC */ addiu  $a0, $zero, -0x28
/* 0DD0 */ cvt.s.w $f4, $f18
/* 0DD4 */ lw     $t9, GOT_func_800155C4($gp)
/* 0DD8 */ addiu  $a1, $zero, 0x28
/* 0DDC */ jalr   $t9
/* 0DE0 */ swc1   $f4, 0x84($sp)
/* 0DE4 */ lw     $gp, 0x18($sp)
/* 0DE8 */ mtc1   $v0, $f6
/* 0DEC */ addiu  $a0, $zero, -0x28
/* 0DF0 */ lw     $at, GOT_ro($gp)
/* 0DF4 */ cvt.s.w $f8, $f6
/* 0DF8 */ lw     $t9, GOT_func_800155C4($gp)
/* 0DFC */ lwc1   $f10, %lo(ro_15C)($at)
/* 0E00 */ addiu  $a1, $zero, 0x28
/* 0E04 */ mul.s  $f16, $f8, $f10
/* 0E08 */ jalr   $t9
/* 0E0C */ swc1   $f16, 0x70($sp)
/* 0E10 */ lw     $gp, 0x18($sp)
/* 0E14 */ mtc1   $v0, $f18
/* 0E18 */ addiu  $a0, $zero, -0x28
/* 0E1C */ lw     $at, GOT_ro($gp)
/* 0E20 */ cvt.s.w $f4, $f18
/* 0E24 */ lw     $t9, GOT_func_800155C4($gp)
/* 0E28 */ lwc1   $f6, %lo(ro_160)($at)
/* 0E2C */ addiu  $a1, $zero, 0x28
/* 0E30 */ mul.s  $f8, $f4, $f6
/* 0E34 */ jalr   $t9
/* 0E38 */ swc1   $f8, 0x74($sp)
/* 0E3C */ lw     $gp, 0x18($sp)
/* 0E40 */ mtc1   $v0, $f10
/* 0E44 */ or     $a0, $zero, $zero
/* 0E48 */ lw     $at, GOT_ro($gp)
/* 0E4C */ cvt.s.w $f16, $f10
/* 0E50 */ lw     $t9, GOT_func_800155C4($gp)
/* 0E54 */ lwc1   $f18, %lo(ro_164)($at)
/* 0E58 */ addiu  $a1, $zero, 0xC
/* 0E5C */ mul.s  $f4, $f16, $f18
/* 0E60 */ jalr   $t9
/* 0E64 */ swc1   $f4, 0x78($sp)
/* 0E68 */ bnez   $v0, .LEAC
/* 0E6C */ lw     $gp, 0x18($sp)
/* 0E70 */ lw     $t9, GOT_func_800155C4($gp)
/* 0E74 */ addiu  $a0, $zero, 0xF
/* 0E78 */ addiu  $a1, $zero, 0x1E
/* 0E7C */ jalr   $t9
/* 0E80 */ nop
/* 0E84 */ lw     $gp, 0x18($sp)
/* 0E88 */ mtc1   $v0, $f6
/* 0E8C */ addiu  $t7, $zero, 0x5F
/* 0E90 */ lw     $at, GOT_ro($gp)
/* 0E94 */ cvt.s.w $f8, $f6
/* 0E98 */ sb     $t7, 0xAC($sp)
/* 0E9C */ lwc1   $f10, %lo(ro_168)($at)
/* 0EA0 */ mul.s  $f16, $f8, $f10
/* 0EA4 */ b      .LEE4
/* 0EA8 */ swc1   $f16, 0x88($sp)
.LEAC:
/* 0EAC */ lw     $t9, GOT_func_800155C4($gp)
/* 0EB0 */ addiu  $a0, $zero, 0xF
/* 0EB4 */ addiu  $a1, $zero, 0x1E
/* 0EB8 */ jalr   $t9
/* 0EBC */ nop
/* 0EC0 */ lw     $gp, 0x18($sp)
/* 0EC4 */ mtc1   $v0, $f18
/* 0EC8 */ addiu  $t8, $zero, 0xFF
/* 0ECC */ lw     $at, GOT_ro($gp)
/* 0ED0 */ cvt.s.w $f4, $f18
/* 0ED4 */ sb     $t8, 0xAC($sp)
/* 0ED8 */ lwc1   $f6, %lo(ro_16C)($at)
/* 0EDC */ mul.s  $f8, $f4, $f6
/* 0EE0 */ swc1   $f8, 0x88($sp)
.LEE4:
/* 0EE4 */ addiu  $t9, $zero, 0x1E
/* 0EE8 */ lui    $v1, 0x40
/* 0EEC */ addiu  $t0, $zero, 0x33
/* 0EF0 */ sw     $t9, 0x54($sp)
/* 0EF4 */ ori    $v1, $v1, 0x108
/* 0EF8 */ b      .L1EC4
/* 0EFC */ sh     $t0, 0x8E($sp)
.LF00:
/* 0F00 */ lw     $t9, GOT_func_800155C4($gp)
/* 0F04 */ lui    $at, 0x42C8
/* 0F08 */ mtc1   $at, $f10
/* 0F0C */ addiu  $a0, $zero, -0x42
/* 0F10 */ addiu  $a1, $zero, 0x42
/* 0F14 */ jalr   $t9
/* 0F18 */ swc1   $f10, 0x7C($sp)
/* 0F1C */ mtc1   $v0, $f16
/* 0F20 */ lui    $at, 0x4307
/* 0F24 */ mtc1   $at, $f4
/* 0F28 */ cvt.s.w $f18, $f16
/* 0F2C */ lw     $gp, 0x18($sp)
/* 0F30 */ addiu  $a0, $zero, -0x42
/* 0F34 */ addiu  $a1, $zero, 0x42
/* 0F38 */ lw     $t9, GOT_func_800155C4($gp)
/* 0F3C */ add.s  $f6, $f18, $f4
/* 0F40 */ jalr   $t9
/* 0F44 */ swc1   $f6, 0x80($sp)
/* 0F48 */ mtc1   $v0, $f8
/* 0F4C */ lw     $gp, 0x18($sp)
/* 0F50 */ addiu  $a0, $zero, 0x1
/* 0F54 */ cvt.s.w $f10, $f8
/* 0F58 */ lw     $t9, GOT_func_800155C4($gp)
/* 0F5C */ addiu  $a1, $zero, 0xA
/* 0F60 */ jalr   $t9
/* 0F64 */ swc1   $f10, 0x84($sp)
/* 0F68 */ lw     $gp, 0x18($sp)
/* 0F6C */ mtc1   $v0, $f16
/* 0F70 */ addiu  $a0, $zero, 0x50
/* 0F74 */ lw     $at, GOT_ro($gp)
/* 0F78 */ cvt.s.w $f18, $f16
/* 0F7C */ lw     $t9, GOT_func_800155C4($gp)
/* 0F80 */ lwc1   $f4, %lo(ro_170)($at)
/* 0F84 */ addiu  $a1, $zero, 0x78
/* 0F88 */ mul.s  $f6, $f18, $f4
/* 0F8C */ jalr   $t9
/* 0F90 */ swc1   $f6, 0x88($sp)
/* 0F94 */ addiu  $t1, $zero, 0xFF
/* 0F98 */ lui    $v1, 0x10
/* 0F9C */ addiu  $t2, $zero, 0x125
/* 0FA0 */ addiu  $t3, $zero, 0x5
/* 0FA4 */ lw     $gp, 0x18($sp)
/* 0FA8 */ sw     $v0, 0x54($sp)
/* 0FAC */ sb     $t1, 0xAC($sp)
/* 0FB0 */ ori    $v1, $v1, 0x210
/* 0FB4 */ sh     $t2, 0x8E($sp)
/* 0FB8 */ b      .L1EC4
/* 0FBC */ sb     $t3, 0xAD($sp)
.LFC0:
/* 0FC0 */ lw     $t9, GOT_func_800155C4($gp)
/* 0FC4 */ addiu  $a0, $zero, -0x42
/* 0FC8 */ addiu  $a1, $zero, 0x42
/* 0FCC */ jalr   $t9
/* 0FD0 */ nop
/* 0FD4 */ mtc1   $v0, $f8
/* 0FD8 */ lw     $gp, 0x18($sp)
/* 0FDC */ or     $a0, $zero, $zero
/* 0FE0 */ cvt.s.w $f10, $f8
/* 0FE4 */ lw     $t9, GOT_func_800155C4($gp)
/* 0FE8 */ addiu  $a1, $zero, 0x42
/* 0FEC */ jalr   $t9
/* 0FF0 */ swc1   $f10, 0x7C($sp)
/* 0FF4 */ mtc1   $v0, $f18
/* 0FF8 */ lui    $at, 0x4307
/* 0FFC */ mtc1   $at, $f16
/* 1000 */ cvt.s.w $f4, $f18
/* 1004 */ lw     $gp, 0x18($sp)
/* 1008 */ addiu  $a0, $zero, -0x60
/* 100C */ addiu  $a1, $zero, 0x60
/* 1010 */ lw     $t9, GOT_func_800155C4($gp)
/* 1014 */ sub.s  $f6, $f16, $f4
/* 1018 */ jalr   $t9
/* 101C */ swc1   $f6, 0x80($sp)
/* 1020 */ mtc1   $v0, $f8
/* 1024 */ lw     $gp, 0x18($sp)
/* 1028 */ or     $a0, $zero, $zero
/* 102C */ cvt.s.w $f10, $f8
/* 1030 */ lw     $t9, GOT_func_800155C4($gp)
/* 1034 */ addiu  $a1, $zero, 0x28
/* 1038 */ jalr   $t9
/* 103C */ swc1   $f10, 0x84($sp)
/* 1040 */ lw     $gp, 0x18($sp)
/* 1044 */ mtc1   $v0, $f18
/* 1048 */ addiu  $a0, $zero, 0xA
/* 104C */ lw     $at, GOT_ro($gp)
/* 1050 */ cvt.s.w $f16, $f18
/* 1054 */ lw     $t9, GOT_func_800155C4($gp)
/* 1058 */ lwc1   $f4, %lo(ro_174)($at)
/* 105C */ addiu  $a1, $zero, 0x28
/* 1060 */ mul.s  $f6, $f16, $f4
/* 1064 */ jalr   $t9
/* 1068 */ swc1   $f6, 0x74($sp)
/* 106C */ lw     $gp, 0x18($sp)
/* 1070 */ mtc1   $v0, $f8
/* 1074 */ or     $a0, $zero, $zero
/* 1078 */ lw     $at, GOT_ro($gp)
/* 107C */ cvt.s.w $f10, $f8
/* 1080 */ lw     $t9, GOT_func_800155C4($gp)
/* 1084 */ lwc1   $f18, %lo(ro_178)($at)
/* 1088 */ addiu  $a1, $zero, 0x1E
/* 108C */ mul.s  $f16, $f10, $f18
/* 1090 */ jalr   $t9
/* 1094 */ swc1   $f16, 0x88($sp)
/* 1098 */ addiu  $t4, $v0, 0x1E
/* 109C */ addiu  $t5, $zero, 0xFF
/* 10A0 */ lui    $v1, 0x10
/* 10A4 */ addiu  $t6, $zero, 0x125
/* 10A8 */ sw     $t4, 0x54($sp)
/* 10AC */ lw     $gp, 0x18($sp)
/* 10B0 */ sb     $t5, 0xAC($sp)
/* 10B4 */ ori    $v1, $v1, 0x200
/* 10B8 */ b      .L1EC4
/* 10BC */ sh     $t6, 0x8E($sp)
.L10C0:
/* 10C0 */ lw     $t9, GOT_func_800155C4($gp)
/* 10C4 */ addiu  $a0, $zero, -0x28
/* 10C8 */ addiu  $a1, $zero, 0x28
/* 10CC */ jalr   $t9
/* 10D0 */ nop
/* 10D4 */ lw     $gp, 0x18($sp)
/* 10D8 */ mtc1   $v0, $f4
/* 10DC */ addiu  $a0, $zero, -0x28
/* 10E0 */ lw     $at, GOT_ro($gp)
/* 10E4 */ cvt.s.w $f6, $f4
/* 10E8 */ lw     $t9, GOT_func_800155C4($gp)
/* 10EC */ lwc1   $f8, %lo(ro_17C)($at)
/* 10F0 */ addiu  $a1, $zero, 0x28
/* 10F4 */ mul.s  $f10, $f6, $f8
/* 10F8 */ jalr   $t9
/* 10FC */ swc1   $f10, 0x70($sp)
/* 1100 */ lw     $gp, 0x18($sp)
/* 1104 */ mtc1   $v0, $f18
/* 1108 */ addiu  $a0, $zero, -0x28
/* 110C */ lw     $at, GOT_ro($gp)
/* 1110 */ cvt.s.w $f16, $f18
/* 1114 */ lw     $t9, GOT_func_800155C4($gp)
/* 1118 */ lwc1   $f4, %lo(ro_180)($at)
/* 111C */ addiu  $a1, $zero, 0x28
/* 1120 */ mul.s  $f6, $f16, $f4
/* 1124 */ jalr   $t9
/* 1128 */ swc1   $f6, 0x74($sp)
/* 112C */ lw     $gp, 0x18($sp)
/* 1130 */ mtc1   $v0, $f8
/* 1134 */ addiu  $t7, $zero, 0x1E
/* 1138 */ lw     $at, GOT_ro($gp)
/* 113C */ cvt.s.w $f10, $f8
/* 1140 */ addiu  $t8, $zero, 0xFF
/* 1144 */ lwc1   $f18, %lo(ro_184)($at)
/* 1148 */ lw     $at, GOT_ro($gp)
/* 114C */ addiu  $t9, $zero, 0xDD
/* 1150 */ sw     $t7, 0x54($sp)
/* 1154 */ mul.s  $f16, $f10, $f18
/* 1158 */ lwc1   $f4, %lo(ro_188)($at)
/* 115C */ sb     $t8, 0xAC($sp)
/* 1160 */ addiu  $v1, $zero, 0x110
/* 1164 */ sh     $t9, 0x8E($sp)
/* 1168 */ swc1   $f4, 0x88($sp)
/* 116C */ b      .L1EC4
/* 1170 */ swc1   $f16, 0x78($sp)
.L1174:
/* 1174 */ lw     $t9, GOT_func_800155C4($gp)
/* 1178 */ addiu  $a0, $zero, -0x14
/* 117C */ addiu  $a1, $zero, 0x14
/* 1180 */ jalr   $t9
/* 1184 */ nop
/* 1188 */ mtc1   $v0, $f6
/* 118C */ lw     $gp, 0x18($sp)
/* 1190 */ addiu  $a0, $zero, -0x14
/* 1194 */ cvt.s.w $f8, $f6
/* 1198 */ lw     $t9, GOT_func_800155C4($gp)
/* 119C */ addiu  $a1, $zero, 0x14
/* 11A0 */ jalr   $t9
/* 11A4 */ swc1   $f8, 0x7C($sp)
/* 11A8 */ mtc1   $v0, $f10
/* 11AC */ lw     $gp, 0x18($sp)
/* 11B0 */ addiu  $a0, $zero, -0x14
/* 11B4 */ cvt.s.w $f18, $f10
/* 11B8 */ lw     $t9, GOT_func_800155C4($gp)
/* 11BC */ addiu  $a1, $zero, 0x14
/* 11C0 */ jalr   $t9
/* 11C4 */ swc1   $f18, 0x80($sp)
/* 11C8 */ mtc1   $v0, $f16
/* 11CC */ lw     $gp, 0x18($sp)
/* 11D0 */ addiu  $a0, $zero, 0xA
/* 11D4 */ cvt.s.w $f4, $f16
/* 11D8 */ lw     $t9, GOT_func_800155C4($gp)
/* 11DC */ addiu  $a1, $zero, 0x14
/* 11E0 */ jalr   $t9
/* 11E4 */ swc1   $f4, 0x84($sp)
/* 11E8 */ lw     $gp, 0x18($sp)
/* 11EC */ mtc1   $v0, $f6
/* 11F0 */ addiu  $t0, $zero, 0x3C
/* 11F4 */ lw     $at, GOT_ro($gp)
/* 11F8 */ cvt.s.w $f8, $f6
/* 11FC */ addiu  $t1, $zero, 0xFF
/* 1200 */ lwc1   $f10, %lo(ro_18C)($at)
/* 1204 */ addiu  $t2, $zero, 0x185
/* 1208 */ sw     $t0, 0x54($sp)
/* 120C */ sb     $t1, 0xAC($sp)
/* 1210 */ mul.s  $f18, $f8, $f10
/* 1214 */ addiu  $v1, $zero, 0x200
/* 1218 */ sh     $t2, 0x8E($sp)
/* 121C */ b      .L1EC4
/* 1220 */ swc1   $f18, 0x88($sp)
.L1224:
/* 1224 */ lw     $t9, GOT_func_800155C4($gp)
/* 1228 */ addiu  $a0, $zero, -0x14
/* 122C */ addiu  $a1, $zero, 0x14
/* 1230 */ jalr   $t9
/* 1234 */ nop
/* 1238 */ mtc1   $v0, $f16
/* 123C */ lw     $gp, 0x18($sp)
/* 1240 */ or     $a0, $zero, $zero
/* 1244 */ cvt.s.w $f4, $f16
/* 1248 */ lw     $t9, GOT_func_800155C4($gp)
/* 124C */ addiu  $a1, $zero, 0x28
/* 1250 */ jalr   $t9
/* 1254 */ swc1   $f4, 0x7C($sp)
/* 1258 */ mtc1   $v0, $f6
/* 125C */ lw     $gp, 0x18($sp)
/* 1260 */ addiu  $a0, $zero, -0x14
/* 1264 */ cvt.s.w $f8, $f6
/* 1268 */ lw     $t9, GOT_func_800155C4($gp)
/* 126C */ addiu  $a1, $zero, 0x14
/* 1270 */ jalr   $t9
/* 1274 */ swc1   $f8, 0x80($sp)
/* 1278 */ mtc1   $v0, $f10
/* 127C */ lw     $gp, 0x18($sp)
/* 1280 */ addiu  $a0, $zero, 0xA
/* 1284 */ cvt.s.w $f18, $f10
/* 1288 */ lw     $t9, GOT_func_800155C4($gp)
/* 128C */ addiu  $a1, $zero, 0x14
/* 1290 */ jalr   $t9
/* 1294 */ swc1   $f18, 0x84($sp)
/* 1298 */ lw     $gp, 0x18($sp)
/* 129C */ mtc1   $v0, $f16
/* 12A0 */ addiu  $t3, $zero, 0x3C
/* 12A4 */ lw     $at, GOT_ro($gp)
/* 12A8 */ cvt.s.w $f4, $f16
/* 12AC */ addiu  $t4, $zero, 0xFF
/* 12B0 */ lwc1   $f6, %lo(ro_190)($at)
/* 12B4 */ addiu  $t5, $zero, 0x17E
/* 12B8 */ sw     $t3, 0x54($sp)
/* 12BC */ sb     $t4, 0xAC($sp)
/* 12C0 */ mul.s  $f8, $f4, $f6
/* 12C4 */ addiu  $v1, $zero, 0x100
/* 12C8 */ sh     $t5, 0x8E($sp)
/* 12CC */ b      .L1EC4
/* 12D0 */ swc1   $f8, 0x88($sp)
.L12D4:
/* 12D4 */ bnez   $a2, .L1300
/* 12D8 */ nop
/* 12DC */ lw     $v0, GOT_bss($gp)
/* 12E0 */ addiu  $a2, $v0, %lo(bss_0)
/* 12E4 */ swc1   $f0, 0xC($a2)
/* 12E8 */ swc1   $f0, 0x10($a2)
/* 12EC */ swc1   $f0, 0x14($a2)
/* 12F0 */ swc1   $f2, 0x8($a2)
/* 12F4 */ sh     $zero, 0x0($a2)
/* 12F8 */ sh     $zero, 0x2($a2)
/* 12FC */ sh     $zero, 0x4($a2)
.L1300:
/* 1300 */ lw     $t9, GOT_func_800155C4($gp)
/* 1304 */ addiu  $a0, $zero, -0x50
/* 1308 */ addiu  $a1, $zero, 0x50
/* 130C */ jalr   $t9
/* 1310 */ sw     $a2, 0xB8($sp)
/* 1314 */ lw     $gp, 0x18($sp)
/* 1318 */ mtc1   $v0, $f10
/* 131C */ addiu  $a0, $zero, -0x50
/* 1320 */ lw     $at, GOT_ro($gp)
/* 1324 */ cvt.s.w $f18, $f10
/* 1328 */ lw     $t9, GOT_func_800155C4($gp)
/* 132C */ lwc1   $f16, %lo(ro_194)($at)
/* 1330 */ addiu  $a1, $zero, 0x50
/* 1334 */ mul.s  $f4, $f18, $f16
/* 1338 */ jalr   $t9
/* 133C */ swc1   $f4, 0x7C($sp)
/* 1340 */ lw     $gp, 0x18($sp)
/* 1344 */ mtc1   $v0, $f6
/* 1348 */ addiu  $a0, $zero, -0x50
/* 134C */ lw     $at, GOT_ro($gp)
/* 1350 */ cvt.s.w $f8, $f6
/* 1354 */ lw     $t9, GOT_func_800155C4($gp)
/* 1358 */ lwc1   $f10, %lo(ro_198)($at)
/* 135C */ addiu  $a1, $zero, 0x50
/* 1360 */ mul.s  $f18, $f8, $f10
/* 1364 */ jalr   $t9
/* 1368 */ swc1   $f18, 0x80($sp)
/* 136C */ lw     $gp, 0x18($sp)
/* 1370 */ mtc1   $v0, $f16
/* 1374 */ lw     $a2, 0xB8($sp)
/* 1378 */ lw     $at, GOT_ro($gp)
/* 137C */ cvt.s.w $f4, $f16
/* 1380 */ lwc1   $f10, 0x7C($sp)
/* 1384 */ lwc1   $f6, %lo(ro_19C)($at)
/* 1388 */ mul.s  $f8, $f4, $f6
/* 138C */ beqz   $a2, .L13BC
/* 1390 */ swc1   $f8, 0x84($sp)
/* 1394 */ lwc1   $f18, 0xC($a2)
/* 1398 */ lwc1   $f4, 0x80($sp)
/* 139C */ add.s  $f16, $f10, $f18
/* 13A0 */ swc1   $f16, 0x7C($sp)
/* 13A4 */ lwc1   $f6, 0x10($a2)
/* 13A8 */ add.s  $f10, $f4, $f6
/* 13AC */ swc1   $f10, 0x80($sp)
/* 13B0 */ lwc1   $f18, 0x14($a2)
/* 13B4 */ add.s  $f16, $f8, $f18
/* 13B8 */ swc1   $f16, 0x84($sp)
.L13BC:
/* 13BC */ lw     $t9, GOT_func_800155C4($gp)
/* 13C0 */ addiu  $a0, $zero, 0x1
/* 13C4 */ addiu  $a1, $zero, 0x4
/* 13C8 */ jalr   $t9
/* 13CC */ nop
/* 13D0 */ lw     $gp, 0x18($sp)
/* 13D4 */ mtc1   $v0, $f4
/* 13D8 */ addiu  $t6, $zero, 0x19
/* 13DC */ lw     $at, GOT_ro($gp)
/* 13E0 */ cvt.s.w $f6, $f4
/* 13E4 */ addiu  $t7, $zero, 0xFF
/* 13E8 */ lwc1   $f10, %lo(ro_1A0)($at)
/* 13EC */ addiu  $t8, $zero, 0x80
/* 13F0 */ addiu  $t9, $zero, 0x16D
/* 13F4 */ sw     $t6, 0x54($sp)
/* 13F8 */ mul.s  $f8, $f6, $f10
/* 13FC */ sb     $t7, 0xAC($sp)
/* 1400 */ addiu  $v1, $zero, 0x200
/* 1404 */ sw     $t8, 0x94($sp)
/* 1408 */ sh     $t9, 0x8E($sp)
/* 140C */ b      .L1EC4
/* 1410 */ swc1   $f8, 0x88($sp)
.L1414:
/* 1414 */ bnez   $a2, .L1440
/* 1418 */ nop
/* 141C */ lw     $v0, GOT_bss($gp)
/* 1420 */ addiu  $a2, $v0, %lo(bss_0)
/* 1424 */ swc1   $f0, 0xC($a2)
/* 1428 */ swc1   $f0, 0x10($a2)
/* 142C */ swc1   $f0, 0x14($a2)
/* 1430 */ swc1   $f2, 0x8($a2)
/* 1434 */ sh     $zero, 0x0($a2)
/* 1438 */ sh     $zero, 0x2($a2)
/* 143C */ sh     $zero, 0x4($a2)
.L1440:
/* 1440 */ lw     $t9, GOT_func_800155C4($gp)
/* 1444 */ addiu  $a0, $zero, -0x14
/* 1448 */ addiu  $a1, $zero, -0xA
/* 144C */ jalr   $t9
/* 1450 */ sw     $a2, 0xB8($sp)
/* 1454 */ lw     $gp, 0x18($sp)
/* 1458 */ mtc1   $v0, $f18
/* 145C */ addiu  $a0, $zero, -0xA
/* 1460 */ lw     $at, GOT_ro($gp)
/* 1464 */ cvt.s.w $f16, $f18
/* 1468 */ lw     $t9, GOT_func_800155C4($gp)
/* 146C */ lwc1   $f4, %lo(ro_1A4)($at)
/* 1470 */ addiu  $a1, $zero, 0xA
/* 1474 */ mul.s  $f6, $f16, $f4
/* 1478 */ jalr   $t9
/* 147C */ swc1   $f6, 0x7C($sp)
/* 1480 */ lw     $gp, 0x18($sp)
/* 1484 */ mtc1   $v0, $f10
/* 1488 */ addiu  $a0, $zero, -0xA
/* 148C */ lw     $at, GOT_ro($gp)
/* 1490 */ cvt.s.w $f8, $f10
/* 1494 */ lw     $t9, GOT_func_800155C4($gp)
/* 1498 */ lwc1   $f18, %lo(ro_1A8)($at)
/* 149C */ or     $a1, $zero, $zero
/* 14A0 */ mul.s  $f16, $f8, $f18
/* 14A4 */ jalr   $t9
/* 14A8 */ swc1   $f16, 0x80($sp)
/* 14AC */ lw     $gp, 0x18($sp)
/* 14B0 */ mtc1   $v0, $f4
/* 14B4 */ lui    $at, 0x3F80
/* 14B8 */ mtc1   $at, $f2
/* 14BC */ cvt.s.w $f6, $f4
/* 14C0 */ lw     $at, GOT_ro($gp)
/* 14C4 */ lw     $a2, 0xB8($sp)
/* 14C8 */ addiu  $t0, $zero, 0xFF
/* 14CC */ lwc1   $f10, %lo(ro_1AC)($at)
/* 14D0 */ sb     $t0, 0xAC($sp)
/* 14D4 */ lwc1   $f18, 0x7C($sp)
/* 14D8 */ mul.s  $f8, $f6, $f10
/* 14DC */ beqz   $a2, .L1540
/* 14E0 */ swc1   $f8, 0x84($sp)
/* 14E4 */ lwc1   $f16, 0xC($a2)
/* 14E8 */ lwc1   $f6, 0x80($sp)
/* 14EC */ lui    $at, 0x437F
/* 14F0 */ add.s  $f4, $f18, $f16
/* 14F4 */ swc1   $f4, 0x7C($sp)
/* 14F8 */ lwc1   $f10, 0x10($a2)
/* 14FC */ add.s  $f18, $f6, $f10
/* 1500 */ swc1   $f18, 0x80($sp)
/* 1504 */ lwc1   $f16, 0x14($a2)
/* 1508 */ add.s  $f4, $f8, $f16
/* 150C */ swc1   $f4, 0x84($sp)
/* 1510 */ lwc1   $f0, 0x8($a2)
/* 1514 */ c.eq.s $f2, $f0
/* 1518 */ nop
/* 151C */ bc1t   .L1540
/* 1520 */ nop
/* 1524 */ mtc1   $at, $f6
/* 1528 */ nop
/* 152C */ mul.s  $f10, $f0, $f6
/* 1530 */ trunc.w.s $f18, $f10
/* 1534 */ mfc1   $t4, $f18
/* 1538 */ nop
/* 153C */ sb     $t4, 0xAC($sp)
.L1540:
/* 1540 */ lw     $t9, GOT_func_800155C4($gp)
/* 1544 */ addiu  $a0, $zero, 0xA
/* 1548 */ addiu  $a1, $zero, 0x14
/* 154C */ jalr   $t9
/* 1550 */ nop
/* 1554 */ lw     $gp, 0x18($sp)
/* 1558 */ mtc1   $v0, $f8
/* 155C */ addiu  $t5, $zero, 0x2D
/* 1560 */ lw     $at, GOT_ro($gp)
/* 1564 */ cvt.s.w $f16, $f8
/* 1568 */ lw     $t9, GOT_func_800155C4($gp)
/* 156C */ lwc1   $f4, %lo(ro_1B0)($at)
/* 1570 */ addiu  $v1, $zero, 0x200
/* 1574 */ addiu  $t6, $zero, 0x125
/* 1578 */ sw     $t5, 0x54($sp)
/* 157C */ mul.s  $f6, $f16, $f4
/* 1580 */ sh     $t6, 0x8E($sp)
/* 1584 */ sw     $v1, 0x90($sp)
/* 1588 */ or     $a0, $zero, $zero
/* 158C */ addiu  $a1, $zero, 0x14
/* 1590 */ jalr   $t9
/* 1594 */ swc1   $f6, 0x88($sp)
/* 1598 */ addiu  $t7, $v0, 0x4
/* 159C */ sb     $t7, 0xAD($sp)
/* 15A0 */ lw     $gp, 0x18($sp)
/* 15A4 */ b      .L1EC4
/* 15A8 */ lw     $v1, 0x90($sp)
.L15AC:
/* 15AC */ bnez   $a2, .L15D8
/* 15B0 */ nop
/* 15B4 */ lw     $v0, GOT_bss($gp)
/* 15B8 */ addiu  $a2, $v0, %lo(bss_0)
/* 15BC */ swc1   $f0, 0xC($a2)
/* 15C0 */ swc1   $f0, 0x10($a2)
/* 15C4 */ swc1   $f0, 0x14($a2)
/* 15C8 */ swc1   $f2, 0x8($a2)
/* 15CC */ sh     $zero, 0x0($a2)
/* 15D0 */ sh     $zero, 0x2($a2)
/* 15D4 */ sh     $zero, 0x4($a2)
.L15D8:
/* 15D8 */ lw     $t9, GOT_func_800155C4($gp)
/* 15DC */ addiu  $a0, $zero, -0x32
/* 15E0 */ addiu  $a1, $zero, 0x32
/* 15E4 */ jalr   $t9
/* 15E8 */ sw     $a2, 0xB8($sp)
/* 15EC */ lw     $gp, 0x18($sp)
/* 15F0 */ mtc1   $v0, $f10
/* 15F4 */ addiu  $a0, $zero, -0x32
/* 15F8 */ lw     $at, GOT_ro($gp)
/* 15FC */ cvt.s.w $f18, $f10
/* 1600 */ lw     $t9, GOT_func_800155C4($gp)
/* 1604 */ lwc1   $f8, %lo(ro_1B4)($at)
/* 1608 */ addiu  $a1, $zero, 0x32
/* 160C */ mul.s  $f16, $f18, $f8
/* 1610 */ jalr   $t9
/* 1614 */ swc1   $f16, 0x7C($sp)
/* 1618 */ lw     $gp, 0x18($sp)
/* 161C */ mtc1   $v0, $f4
/* 1620 */ addiu  $a0, $zero, -0x32
/* 1624 */ lw     $at, GOT_ro($gp)
/* 1628 */ cvt.s.w $f6, $f4
/* 162C */ lw     $t9, GOT_func_800155C4($gp)
/* 1630 */ lwc1   $f10, %lo(ro_1B8)($at)
/* 1634 */ addiu  $a1, $zero, 0x32
/* 1638 */ mul.s  $f18, $f6, $f10
/* 163C */ jalr   $t9
/* 1640 */ swc1   $f18, 0x80($sp)
/* 1644 */ lw     $gp, 0x18($sp)
/* 1648 */ mtc1   $v0, $f8
/* 164C */ lw     $a2, 0xB8($sp)
/* 1650 */ lw     $at, GOT_ro($gp)
/* 1654 */ cvt.s.w $f16, $f8
/* 1658 */ lw     $t9, GOT_func_800155C4($gp)
/* 165C */ lwc1   $f4, %lo(ro_1BC)($at)
/* 1660 */ addiu  $a0, $zero, 0xA
/* 1664 */ addiu  $a1, $zero, 0x14
/* 1668 */ mul.s  $f6, $f16, $f4
/* 166C */ swc1   $f6, 0x84($sp)
/* 1670 */ lwc1   $f10, 0xC($a2)
/* 1674 */ swc1   $f10, 0x70($sp)
/* 1678 */ lwc1   $f18, 0x10($a2)
/* 167C */ swc1   $f18, 0x74($sp)
/* 1680 */ lwc1   $f8, 0x14($a2)
/* 1684 */ jalr   $t9
/* 1688 */ swc1   $f8, 0x78($sp)
/* 168C */ lw     $gp, 0x18($sp)
/* 1690 */ mtc1   $v0, $f16
/* 1694 */ addiu  $t8, $zero, 0x4B
/* 1698 */ lw     $at, GOT_ro($gp)
/* 169C */ cvt.s.w $f4, $f16
/* 16A0 */ addiu  $t9, $zero, 0xFF
/* 16A4 */ lwc1   $f6, %lo(ro_1C0)($at)
/* 16A8 */ lui    $v1, 0x8100
/* 16AC */ addiu  $t0, $zero, 0x125
/* 16B0 */ sw     $t8, 0x54($sp)
/* 16B4 */ mul.s  $f10, $f4, $f6
/* 16B8 */ sb     $t9, 0xAC($sp)
/* 16BC */ ori    $v1, $v1, 0x210
/* 16C0 */ sh     $t0, 0x8E($sp)
/* 16C4 */ sb     $zero, 0xAD($sp)
/* 16C8 */ b      .L1EC4
/* 16CC */ swc1   $f10, 0x88($sp)
.L16D0:
/* 16D0 */ lw     $t9, GOT_func_800155C4($gp)
/* 16D4 */ addiu  $a0, $zero, -0x32
/* 16D8 */ addiu  $a1, $zero, 0x32
/* 16DC */ jalr   $t9
/* 16E0 */ nop
/* 16E4 */ lw     $gp, 0x18($sp)
/* 16E8 */ mtc1   $v0, $f18
/* 16EC */ addiu  $a0, $zero, -0x32
/* 16F0 */ lw     $at, GOT_ro($gp)
/* 16F4 */ cvt.s.w $f8, $f18
/* 16F8 */ lw     $t9, GOT_func_800155C4($gp)
/* 16FC */ lwc1   $f16, %lo(ro_1C4)($at)
/* 1700 */ addiu  $a1, $zero, 0x32
/* 1704 */ mul.s  $f4, $f8, $f16
/* 1708 */ jalr   $t9
/* 170C */ swc1   $f4, 0x7C($sp)
/* 1710 */ lw     $gp, 0x18($sp)
/* 1714 */ mtc1   $v0, $f6
/* 1718 */ addiu  $a0, $zero, -0x32
/* 171C */ lw     $at, GOT_ro($gp)
/* 1720 */ cvt.s.w $f10, $f6
/* 1724 */ lw     $t9, GOT_func_800155C4($gp)
/* 1728 */ lwc1   $f18, %lo(ro_1C8)($at)
/* 172C */ addiu  $a1, $zero, 0x32
/* 1730 */ mul.s  $f8, $f10, $f18
/* 1734 */ jalr   $t9
/* 1738 */ swc1   $f8, 0x80($sp)
/* 173C */ lw     $gp, 0x18($sp)
/* 1740 */ mtc1   $v0, $f16
/* 1744 */ addiu  $a0, $zero, 0x8
/* 1748 */ lw     $at, GOT_ro($gp)
/* 174C */ cvt.s.w $f4, $f16
/* 1750 */ lw     $t9, GOT_func_800155C4($gp)
/* 1754 */ lwc1   $f6, %lo(ro_1CC)($at)
/* 1758 */ addiu  $a1, $zero, 0x12
/* 175C */ mul.s  $f10, $f4, $f6
/* 1760 */ jalr   $t9
/* 1764 */ swc1   $f10, 0x84($sp)
/* 1768 */ lw     $gp, 0x18($sp)
/* 176C */ mtc1   $v0, $f18
/* 1770 */ addiu  $a0, $zero, 0x1
/* 1774 */ lw     $at, GOT_ro($gp)
/* 1778 */ cvt.s.w $f8, $f18
/* 177C */ lw     $t9, GOT_func_800155C4($gp)
/* 1780 */ lwc1   $f16, %lo(ro_1D0)($at)
/* 1784 */ addiu  $a1, $zero, 0xF
/* 1788 */ mul.s  $f4, $f8, $f16
/* 178C */ jalr   $t9
/* 1790 */ swc1   $f4, 0x70($sp)
/* 1794 */ lw     $gp, 0x18($sp)
/* 1798 */ mtc1   $v0, $f6
/* 179C */ mtc1   $zero, $f0
/* 17A0 */ lw     $at, GOT_ro($gp)
/* 17A4 */ cvt.s.w $f10, $f6
/* 17A8 */ lw     $t9, GOT_func_800155C4($gp)
/* 17AC */ lwc1   $f18, %lo(ro_1D4)($at)
/* 17B0 */ addiu  $a0, $zero, 0xA
/* 17B4 */ addiu  $a1, $zero, 0xF
/* 17B8 */ swc1   $f0, 0x78($sp)
/* 17BC */ mul.s  $f8, $f10, $f18
/* 17C0 */ jalr   $t9
/* 17C4 */ swc1   $f8, 0x74($sp)
/* 17C8 */ lw     $gp, 0x18($sp)
/* 17CC */ mtc1   $v0, $f16
/* 17D0 */ addiu  $t1, $zero, 0x7D
/* 17D4 */ lw     $at, GOT_ro($gp)
/* 17D8 */ cvt.s.w $f4, $f16
/* 17DC */ lw     $t9, GOT_func_800155C4($gp)
/* 17E0 */ lwc1   $f6, %lo(ro_1D8)($at)
/* 17E4 */ addiu  $t2, $zero, 0xCD
/* 17E8 */ sw     $t1, 0x54($sp)
/* 17EC */ sb     $t2, 0xAC($sp)
/* 17F0 */ mul.s  $f10, $f4, $f6
/* 17F4 */ or     $a0, $zero, $zero
/* 17F8 */ addiu  $a1, $zero, 0xA
/* 17FC */ jalr   $t9
/* 1800 */ swc1   $f10, 0x88($sp)
/* 1804 */ addiu  $t3, $v0, 0xA
/* 1808 */ addiu  $t4, $zero, 0x184
/* 180C */ lui    $v1, 0x18
/* 1810 */ addiu  $t5, $zero, 0x13
/* 1814 */ sb     $t3, 0xAD($sp)
/* 1818 */ lw     $gp, 0x18($sp)
/* 181C */ sh     $t4, 0x8E($sp)
/* 1820 */ ori    $v1, $v1, 0x100
/* 1824 */ b      .L1EC4
/* 1828 */ sw     $t5, 0x28($sp)
.L182C:
/* 182C */ lw     $t9, GOT_func_800155C4($gp)
/* 1830 */ addiu  $a0, $zero, -0x32
/* 1834 */ addiu  $a1, $zero, 0x32
/* 1838 */ jalr   $t9
/* 183C */ nop
/* 1840 */ lw     $gp, 0x18($sp)
/* 1844 */ mtc1   $v0, $f18
/* 1848 */ mtc1   $zero, $f0
/* 184C */ lw     $at, GOT_ro($gp)
/* 1850 */ cvt.s.w $f8, $f18
/* 1854 */ lw     $t9, GOT_func_800155C4($gp)
/* 1858 */ lwc1   $f16, %lo(ro_1DC)($at)
/* 185C */ addiu  $a0, $zero, -0x32
/* 1860 */ addiu  $a1, $zero, 0x32
/* 1864 */ swc1   $f0, 0x80($sp)
/* 1868 */ mul.s  $f4, $f8, $f16
/* 186C */ jalr   $t9
/* 1870 */ swc1   $f4, 0x7C($sp)
/* 1874 */ lw     $gp, 0x18($sp)
/* 1878 */ mtc1   $v0, $f6
/* 187C */ addiu  $a0, $zero, 0x8
/* 1880 */ lw     $at, GOT_ro($gp)
/* 1884 */ cvt.s.w $f10, $f6
/* 1888 */ lw     $t9, GOT_func_800155C4($gp)
/* 188C */ lwc1   $f18, %lo(ro_1E0)($at)
/* 1890 */ addiu  $a1, $zero, 0x12
/* 1894 */ mul.s  $f8, $f10, $f18
/* 1898 */ jalr   $t9
/* 189C */ swc1   $f8, 0x84($sp)
/* 18A0 */ lw     $gp, 0x18($sp)
/* 18A4 */ mtc1   $v0, $f16
/* 18A8 */ addiu  $a0, $zero, 0x1
/* 18AC */ lw     $at, GOT_ro($gp)
/* 18B0 */ cvt.s.w $f4, $f16
/* 18B4 */ lw     $t9, GOT_func_800155C4($gp)
/* 18B8 */ lwc1   $f6, %lo(ro_1E4)($at)
/* 18BC */ addiu  $a1, $zero, 0xF
/* 18C0 */ mul.s  $f10, $f4, $f6
/* 18C4 */ jalr   $t9
/* 18C8 */ swc1   $f10, 0x70($sp)
/* 18CC */ lw     $gp, 0x18($sp)
/* 18D0 */ mtc1   $v0, $f18
/* 18D4 */ mtc1   $zero, $f0
/* 18D8 */ lw     $at, GOT_ro($gp)
/* 18DC */ cvt.s.w $f8, $f18
/* 18E0 */ lw     $t9, GOT_func_800155C4($gp)
/* 18E4 */ lwc1   $f16, %lo(ro_1E8)($at)
/* 18E8 */ addiu  $a0, $zero, 0xA
/* 18EC */ addiu  $a1, $zero, 0xF
/* 18F0 */ swc1   $f0, 0x78($sp)
/* 18F4 */ mul.s  $f4, $f8, $f16
/* 18F8 */ jalr   $t9
/* 18FC */ swc1   $f4, 0x74($sp)
/* 1900 */ lw     $gp, 0x18($sp)
/* 1904 */ mtc1   $v0, $f6
/* 1908 */ addiu  $t6, $zero, 0x5F
/* 190C */ lw     $at, GOT_ro($gp)
/* 1910 */ cvt.s.w $f10, $f6
/* 1914 */ lw     $t9, GOT_func_800155C4($gp)
/* 1918 */ lwc1   $f18, %lo(ro_1EC)($at)
/* 191C */ addiu  $t7, $zero, 0x5F
/* 1920 */ sw     $t6, 0x54($sp)
/* 1924 */ sb     $t7, 0xAC($sp)
/* 1928 */ mul.s  $f8, $f10, $f18
/* 192C */ or     $a0, $zero, $zero
/* 1930 */ addiu  $a1, $zero, 0xA
/* 1934 */ jalr   $t9
/* 1938 */ swc1   $f8, 0x88($sp)
/* 193C */ addiu  $t8, $v0, 0xA
/* 1940 */ addiu  $t9, $zero, 0x1A1
/* 1944 */ lui    $v1, 0x18
/* 1948 */ sb     $t8, 0xAD($sp)
/* 194C */ lw     $gp, 0x18($sp)
/* 1950 */ sh     $t9, 0x8E($sp)
/* 1954 */ b      .L1EC4
/* 1958 */ ori    $v1, $v1, 0x100
.L195C:
/* 195C */ lw     $at, GOT_ro($gp)
/* 1960 */ lw     $t9, GOT_func_800155C4($gp)
/* 1964 */ addiu  $t0, $zero, 0x6
/* 1968 */ lwc1   $f16, %lo(ro_1F0)($at)
/* 196C */ addiu  $t1, $zero, 0xFF
/* 1970 */ sw     $t0, 0x54($sp)
/* 1974 */ sb     $t1, 0xAC($sp)
/* 1978 */ sb     $zero, 0xAD($sp)
/* 197C */ or     $a0, $zero, $zero
/* 1980 */ addiu  $a1, $zero, 0x2
/* 1984 */ jalr   $t9
/* 1988 */ swc1   $f16, 0x88($sp)
/* 198C */ addiu  $t2, $v0, 0x156
/* 1990 */ lui    $v1, 0x18
/* 1994 */ sh     $t2, 0x8E($sp)
/* 1998 */ lw     $gp, 0x18($sp)
/* 199C */ b      .L1EC4
/* 19A0 */ ori    $v1, $v1, 0x10
.L19A4:
/* 19A4 */ lw     $t9, GOT_func_800155C4($gp)
/* 19A8 */ lui    $at, 0x42C8
/* 19AC */ mtc1   $at, $f4
/* 19B0 */ addiu  $a0, $zero, 0x8
/* 19B4 */ addiu  $a1, $zero, 0x12
/* 19B8 */ jalr   $t9
/* 19BC */ swc1   $f4, 0x80($sp)
/* 19C0 */ lw     $gp, 0x18($sp)
/* 19C4 */ mtc1   $v0, $f6
/* 19C8 */ addiu  $a0, $zero, 0x8
/* 19CC */ lw     $at, GOT_ro($gp)
/* 19D0 */ cvt.s.w $f10, $f6
/* 19D4 */ lw     $t9, GOT_func_800155C4($gp)
/* 19D8 */ lwc1   $f18, %lo(ro_1F4)($at)
/* 19DC */ addiu  $a1, $zero, 0xF
/* 19E0 */ mul.s  $f8, $f10, $f18
/* 19E4 */ jalr   $t9
/* 19E8 */ swc1   $f8, 0x70($sp)
/* 19EC */ lw     $gp, 0x18($sp)
/* 19F0 */ mtc1   $v0, $f16
/* 19F4 */ addiu  $a0, $zero, -0x1E
/* 19F8 */ lw     $at, GOT_ro($gp)
/* 19FC */ cvt.s.w $f4, $f16
/* 1A00 */ lw     $t9, GOT_func_800155C4($gp)
/* 1A04 */ lwc1   $f6, %lo(ro_1F8)($at)
/* 1A08 */ addiu  $a1, $zero, 0x1E
/* 1A0C */ mul.s  $f10, $f4, $f6
/* 1A10 */ jalr   $t9
/* 1A14 */ swc1   $f10, 0x74($sp)
/* 1A18 */ lw     $gp, 0x18($sp)
/* 1A1C */ mtc1   $v0, $f18
/* 1A20 */ addiu  $a0, $zero, 0x28
/* 1A24 */ lw     $at, GOT_ro($gp)
/* 1A28 */ cvt.s.w $f8, $f18
/* 1A2C */ lw     $t9, GOT_func_800155C4($gp)
/* 1A30 */ lwc1   $f16, %lo(ro_1FC)($at)
/* 1A34 */ addiu  $a1, $zero, 0x50
/* 1A38 */ mul.s  $f4, $f8, $f16
/* 1A3C */ jalr   $t9
/* 1A40 */ swc1   $f4, 0x78($sp)
/* 1A44 */ lw     $gp, 0x18($sp)
/* 1A48 */ mtc1   $v0, $f6
/* 1A4C */ addiu  $t3, $zero, 0x244
/* 1A50 */ lw     $at, GOT_ro($gp)
/* 1A54 */ cvt.s.w $f10, $f6
/* 1A58 */ lui    $v1, 0x8048
/* 1A5C */ lwc1   $f18, %lo(ro_200)($at)
/* 1A60 */ addiu  $t4, $zero, 0x47
/* 1A64 */ sw     $t3, 0x54($sp)
/* 1A68 */ sb     $zero, 0xAD($sp)
/* 1A6C */ mul.s  $f8, $f10, $f18
/* 1A70 */ ori    $v1, $v1, 0x208
/* 1A74 */ sh     $t4, 0x8E($sp)
/* 1A78 */ b      .L1EC4
/* 1A7C */ swc1   $f8, 0x88($sp)
.L1A80:
/* 1A80 */ lw     $t9, GOT_func_800155C4($gp)
/* 1A84 */ addiu  $a0, $zero, 0x28
/* 1A88 */ addiu  $a1, $zero, 0x50
/* 1A8C */ jalr   $t9
/* 1A90 */ nop
/* 1A94 */ lw     $gp, 0x18($sp)
/* 1A98 */ mtc1   $v0, $f16
/* 1A9C */ or     $a0, $zero, $zero
/* 1AA0 */ lw     $at, GOT_ro($gp)
/* 1AA4 */ cvt.s.w $f4, $f16
/* 1AA8 */ lw     $t9, GOT_func_800155C4($gp)
/* 1AAC */ lwc1   $f6, %lo(ro_204)($at)
/* 1AB0 */ addiu  $a1, $zero, 0xA
/* 1AB4 */ mul.s  $f10, $f4, $f6
/* 1AB8 */ jalr   $t9
/* 1ABC */ swc1   $f10, 0x88($sp)
/* 1AC0 */ addiu  $t5, $v0, 0xA
/* 1AC4 */ addiu  $t6, $zero, 0xFF
/* 1AC8 */ lui    $v1, 0x18
/* 1ACC */ addiu  $t7, $zero, 0x159
/* 1AD0 */ sw     $t5, 0x54($sp)
/* 1AD4 */ lw     $gp, 0x18($sp)
/* 1AD8 */ sb     $zero, 0xAD($sp)
/* 1ADC */ sb     $t6, 0xAC($sp)
/* 1AE0 */ ori    $v1, $v1, 0x210
/* 1AE4 */ b      .L1EC4
/* 1AE8 */ sh     $t7, 0x8E($sp)
.L1AEC:
/* 1AEC */ lw     $t9, GOT_func_800155C4($gp)
/* 1AF0 */ addiu  $a0, $zero, -0xA
/* 1AF4 */ addiu  $a1, $zero, 0xA
/* 1AF8 */ jalr   $t9
/* 1AFC */ nop
/* 1B00 */ mtc1   $v0, $f18
/* 1B04 */ lui    $at, 0x3F00
/* 1B08 */ mtc1   $at, $f16
/* 1B0C */ cvt.s.w $f8, $f18
/* 1B10 */ lw     $gp, 0x18($sp)
/* 1B14 */ addiu  $a0, $zero, -0xA
/* 1B18 */ addiu  $a1, $zero, 0xA
/* 1B1C */ lw     $t9, GOT_func_800155C4($gp)
/* 1B20 */ mul.s  $f4, $f8, $f16
/* 1B24 */ jalr   $t9
/* 1B28 */ swc1   $f4, 0x7C($sp)
/* 1B2C */ mtc1   $v0, $f6
/* 1B30 */ lui    $at, 0x3F00
/* 1B34 */ mtc1   $at, $f18
/* 1B38 */ cvt.s.w $f10, $f6
/* 1B3C */ lw     $gp, 0x18($sp)
/* 1B40 */ addiu  $a0, $zero, -0xA
/* 1B44 */ addiu  $a1, $zero, 0xA
/* 1B48 */ lw     $t9, GOT_func_800155C4($gp)
/* 1B4C */ mul.s  $f8, $f10, $f18
/* 1B50 */ jalr   $t9
/* 1B54 */ swc1   $f8, 0x80($sp)
/* 1B58 */ mtc1   $v0, $f16
/* 1B5C */ lui    $at, 0x3F00
/* 1B60 */ mtc1   $at, $f6
/* 1B64 */ cvt.s.w $f4, $f16
/* 1B68 */ lw     $gp, 0x18($sp)
/* 1B6C */ or     $a0, $zero, $zero
/* 1B70 */ addiu  $a1, $zero, 0x14
/* 1B74 */ lw     $t9, GOT_func_800155C4($gp)
/* 1B78 */ mul.s  $f10, $f4, $f6
/* 1B7C */ jalr   $t9
/* 1B80 */ swc1   $f10, 0x84($sp)
/* 1B84 */ lw     $gp, 0x18($sp)
/* 1B88 */ addiu  $t9, $zero, 0xA5
/* 1B8C */ sb     $t9, 0xAC($sp)
/* 1B90 */ lw     $t9, GOT_func_800155C4($gp)
/* 1B94 */ lui    $v1, 0x18
/* 1B98 */ addiu  $t8, $v0, 0x1E
/* 1B9C */ ori    $v1, $v1, 0x100
/* 1BA0 */ sw     $t8, 0x54($sp)
/* 1BA4 */ sb     $zero, 0xAD($sp)
/* 1BA8 */ sw     $v1, 0x90($sp)
/* 1BAC */ addiu  $a0, $zero, 0x28
/* 1BB0 */ jalr   $t9
/* 1BB4 */ addiu  $a1, $zero, 0x50
/* 1BB8 */ lw     $gp, 0x18($sp)
/* 1BBC */ mtc1   $v0, $f18
/* 1BC0 */ addiu  $t0, $zero, 0x167
/* 1BC4 */ lw     $at, GOT_ro($gp)
/* 1BC8 */ cvt.s.w $f8, $f18
/* 1BCC */ sh     $t0, 0x8E($sp)
/* 1BD0 */ lwc1   $f16, %lo(ro_208)($at)
/* 1BD4 */ lw     $v1, 0x90($sp)
/* 1BD8 */ mul.s  $f4, $f8, $f16
/* 1BDC */ b      .L1EC4
/* 1BE0 */ swc1   $f4, 0x88($sp)
.L1BE4:
/* 1BE4 */ lw     $t9, GOT_func_800155C4($gp)
/* 1BE8 */ addiu  $a0, $zero, -0xA
/* 1BEC */ addiu  $a1, $zero, 0xA
/* 1BF0 */ jalr   $t9
/* 1BF4 */ nop
/* 1BF8 */ lw     $gp, 0x18($sp)
/* 1BFC */ mtc1   $v0, $f6
/* 1C00 */ addiu  $a0, $zero, -0x14
/* 1C04 */ lw     $at, GOT_ro($gp)
/* 1C08 */ cvt.s.w $f10, $f6
/* 1C0C */ lw     $t9, GOT_func_800155C4($gp)
/* 1C10 */ lwc1   $f18, %lo(ro_20C)($at)
/* 1C14 */ addiu  $a1, $zero, 0x14
/* 1C18 */ mul.s  $f8, $f10, $f18
/* 1C1C */ jalr   $t9
/* 1C20 */ swc1   $f8, 0x70($sp)
/* 1C24 */ lw     $gp, 0x18($sp)
/* 1C28 */ mtc1   $v0, $f16
/* 1C2C */ addiu  $a0, $zero, -0x14
/* 1C30 */ lw     $at, GOT_ro($gp)
/* 1C34 */ cvt.s.w $f4, $f16
/* 1C38 */ lw     $t9, GOT_func_800155C4($gp)
/* 1C3C */ lwc1   $f6, %lo(ro_210)($at)
/* 1C40 */ addiu  $a1, $zero, 0x14
/* 1C44 */ mul.s  $f10, $f4, $f6
/* 1C48 */ jalr   $t9
/* 1C4C */ swc1   $f10, 0x74($sp)
/* 1C50 */ lw     $gp, 0x18($sp)
/* 1C54 */ mtc1   $v0, $f18
/* 1C58 */ addiu  $a0, $zero, 0x28
/* 1C5C */ lw     $at, GOT_ro($gp)
/* 1C60 */ cvt.s.w $f8, $f18
/* 1C64 */ lw     $t9, GOT_func_800155C4($gp)
/* 1C68 */ lwc1   $f16, %lo(ro_214)($at)
/* 1C6C */ addiu  $a1, $zero, 0x50
/* 1C70 */ mul.s  $f4, $f8, $f16
/* 1C74 */ jalr   $t9
/* 1C78 */ swc1   $f4, 0x78($sp)
/* 1C7C */ lw     $gp, 0x18($sp)
/* 1C80 */ mtc1   $v0, $f6
/* 1C84 */ lui    $v1, 0x48
/* 1C88 */ lw     $at, GOT_ro($gp)
/* 1C8C */ cvt.s.w $f10, $f6
/* 1C90 */ lw     $t9, GOT_func_800155C4($gp)
/* 1C94 */ lwc1   $f18, %lo(ro_218)($at)
/* 1C98 */ addiu  $t1, $zero, 0x50
/* 1C9C */ ori    $v1, $v1, 0x208
/* 1CA0 */ lui    $t2, 0x10
/* 1CA4 */ mul.s  $f8, $f10, $f18
/* 1CA8 */ sw     $t1, 0x54($sp)
/* 1CAC */ sb     $zero, 0xAD($sp)
/* 1CB0 */ sw     $t2, 0x94($sp)
/* 1CB4 */ sw     $v1, 0x90($sp)
/* 1CB8 */ or     $a0, $zero, $zero
/* 1CBC */ addiu  $a1, $zero, 0x1
/* 1CC0 */ jalr   $t9
/* 1CC4 */ swc1   $f8, 0x88($sp)
/* 1CC8 */ beqz   $v0, .L1CDC
/* 1CCC */ lw     $gp, 0x18($sp)
/* 1CD0 */ addiu  $t3, $zero, 0x47
/* 1CD4 */ b      .L1CEC
/* 1CD8 */ sh     $t3, 0x8E($sp)
.L1CDC:
/* 1CDC */ addiu  $t4, $zero, 0x33
/* 1CE0 */ addiu  $t5, $zero, 0xA2
/* 1CE4 */ sh     $t4, 0x8E($sp)
/* 1CE8 */ sb     $t5, 0xAA($sp)
.L1CEC:
/* 1CEC */ b      .L1EC4
/* 1CF0 */ lw     $v1, 0x90($sp)
.L1CF4:
/* 1CF4 */ lw     $t9, GOT_func_800155C4($gp)
/* 1CF8 */ addiu  $a0, $zero, -0xA
/* 1CFC */ addiu  $a1, $zero, 0xA
/* 1D00 */ jalr   $t9
/* 1D04 */ nop
/* 1D08 */ lw     $gp, 0x18($sp)
/* 1D0C */ mtc1   $v0, $f16
/* 1D10 */ addiu  $a0, $zero, -0xA
/* 1D14 */ lw     $at, GOT_ro($gp)
/* 1D18 */ cvt.s.w $f4, $f16
/* 1D1C */ lw     $t9, GOT_func_800155C4($gp)
/* 1D20 */ lwc1   $f6, %lo(ro_21C)($at)
/* 1D24 */ addiu  $a1, $zero, 0xA
/* 1D28 */ mul.s  $f10, $f4, $f6
/* 1D2C */ jalr   $t9
/* 1D30 */ swc1   $f10, 0x70($sp)
/* 1D34 */ lw     $gp, 0x18($sp)
/* 1D38 */ mtc1   $v0, $f18
/* 1D3C */ addiu  $a0, $zero, -0x1E
/* 1D40 */ lw     $at, GOT_ro($gp)
/* 1D44 */ cvt.s.w $f8, $f18
/* 1D48 */ lw     $t9, GOT_func_800155C4($gp)
/* 1D4C */ lwc1   $f16, %lo(ro_220)($at)
/* 1D50 */ addiu  $a1, $zero, 0x1E
/* 1D54 */ mul.s  $f4, $f8, $f16
/* 1D58 */ jalr   $t9
/* 1D5C */ swc1   $f4, 0x74($sp)
/* 1D60 */ lw     $gp, 0x18($sp)
/* 1D64 */ mtc1   $v0, $f6
/* 1D68 */ addiu  $a0, $zero, 0x28
/* 1D6C */ lw     $at, GOT_ro($gp)
/* 1D70 */ cvt.s.w $f10, $f6
/* 1D74 */ lw     $t9, GOT_func_800155C4($gp)
/* 1D78 */ lwc1   $f18, %lo(ro_224)($at)
/* 1D7C */ addiu  $a1, $zero, 0x50
/* 1D80 */ mul.s  $f8, $f10, $f18
/* 1D84 */ jalr   $t9
/* 1D88 */ swc1   $f8, 0x78($sp)
/* 1D8C */ lw     $gp, 0x18($sp)
/* 1D90 */ mtc1   $v0, $f16
/* 1D94 */ lui    $v1, 0x48
/* 1D98 */ lw     $at, GOT_ro($gp)
/* 1D9C */ cvt.s.w $f4, $f16
/* 1DA0 */ lw     $t9, GOT_func_800155C4($gp)
/* 1DA4 */ lwc1   $f6, %lo(ro_228)($at)
/* 1DA8 */ addiu  $t6, $zero, 0x78
/* 1DAC */ ori    $v1, $v1, 0x201
/* 1DB0 */ sw     $t6, 0x54($sp)
/* 1DB4 */ mul.s  $f10, $f4, $f6
/* 1DB8 */ sb     $zero, 0xAD($sp)
/* 1DBC */ sw     $v1, 0x90($sp)
/* 1DC0 */ or     $a0, $zero, $zero
/* 1DC4 */ addiu  $a1, $zero, 0x1
/* 1DC8 */ jalr   $t9
/* 1DCC */ swc1   $f10, 0x88($sp)
/* 1DD0 */ beqz   $v0, .L1DE4
/* 1DD4 */ lw     $gp, 0x18($sp)
/* 1DD8 */ addiu  $t7, $zero, 0x156
/* 1DDC */ b      .L1DEC
/* 1DE0 */ sh     $t7, 0x8E($sp)
.L1DE4:
/* 1DE4 */ addiu  $t8, $zero, 0x159
/* 1DE8 */ sh     $t8, 0x8E($sp)
.L1DEC:
/* 1DEC */ b      .L1EC4
/* 1DF0 */ lw     $v1, 0x90($sp)
.L1DF4:
/* 1DF4 */ lw     $t9, GOT_func_800155C4($gp)
/* 1DF8 */ addiu  $a0, $zero, -0x1E
/* 1DFC */ addiu  $a1, $zero, 0x1E
/* 1E00 */ jalr   $t9
/* 1E04 */ nop
/* 1E08 */ mtc1   $v0, $f18
/* 1E0C */ lw     $gp, 0x18($sp)
/* 1E10 */ addiu  $a0, $zero, -0x1E
/* 1E14 */ cvt.s.w $f8, $f18
/* 1E18 */ lw     $t9, GOT_func_800155C4($gp)
/* 1E1C */ addiu  $a1, $zero, 0x1E
/* 1E20 */ jalr   $t9
/* 1E24 */ swc1   $f8, 0x7C($sp)
/* 1E28 */ mtc1   $v0, $f16
/* 1E2C */ lw     $gp, 0x18($sp)
/* 1E30 */ addiu  $a0, $zero, -0x1E
/* 1E34 */ cvt.s.w $f4, $f16
/* 1E38 */ lw     $t9, GOT_func_800155C4($gp)
/* 1E3C */ addiu  $a1, $zero, 0x1E
/* 1E40 */ jalr   $t9
/* 1E44 */ swc1   $f4, 0x80($sp)
/* 1E48 */ mtc1   $v0, $f6
/* 1E4C */ lw     $gp, 0x18($sp)
/* 1E50 */ addiu  $a0, $zero, 0x1
/* 1E54 */ cvt.s.w $f10, $f6
/* 1E58 */ lw     $t9, GOT_func_800155C4($gp)
/* 1E5C */ addiu  $a1, $zero, 0x7
/* 1E60 */ jalr   $t9
/* 1E64 */ swc1   $f10, 0x84($sp)
/* 1E68 */ lw     $gp, 0x18($sp)
/* 1E6C */ mtc1   $v0, $f18
/* 1E70 */ or     $a0, $zero, $zero
/* 1E74 */ lw     $at, GOT_ro($gp)
/* 1E78 */ cvt.s.w $f8, $f18
/* 1E7C */ lw     $t9, GOT_func_800155C4($gp)
/* 1E80 */ lwc1   $f16, %lo(ro_22C)($at)
/* 1E84 */ addiu  $a1, $zero, 0x1E
/* 1E88 */ mul.s  $f4, $f8, $f16
/* 1E8C */ jalr   $t9
/* 1E90 */ swc1   $f4, 0x88($sp)
/* 1E94 */ addiu  $t9, $v0, 0x1E
/* 1E98 */ addiu  $t0, $zero, 0xFF
/* 1E9C */ lui    $v1, 0x10
/* 1EA0 */ addiu  $t1, $zero, 0x125
/* 1EA4 */ sw     $t9, 0x54($sp)
/* 1EA8 */ lw     $gp, 0x18($sp)
/* 1EAC */ sb     $t0, 0xAC($sp)
/* 1EB0 */ ori    $v1, $v1, 0x200
/* 1EB4 */ b      .L1EC4
/* 1EB8 */ sh     $t1, 0x8E($sp)
.L1EBC:
/* 1EBC */ b      .L1F8C
/* 1EC0 */ addiu  $v0, $zero, -0x1
.L1EC4:
/* 1EC4 */ lw     $t2, 0xBC($sp)
/* 1EC8 */ or     $v1, $v1, $t2
/* 1ECC */ andi   $v0, $v1, 0x1
/* 1ED0 */ beqz   $v0, .L1EF0
/* 1ED4 */ sw     $v1, 0x90($sp)
/* 1ED8 */ andi   $t3, $v1, 0x2
/* 1EDC */ beqz   $t3, .L1EF0
/* 1EE0 */ sw     $v1, 0x90($sp)
/* 1EE4 */ xori   $t4, $v1, 0x2
/* 1EE8 */ andi   $v0, $t4, 0x1
/* 1EEC */ sw     $t4, 0x90($sp)
.L1EF0:
/* 1EF0 */ beqz   $v0, .L1F68
/* 1EF4 */ lw     $t5, 0x24($sp)
/* 1EF8 */ beqz   $t5, .L1F34
/* 1EFC */ lw     $t6, 0x4C($sp)
/* 1F00 */ lwc1   $f6, 0x7C($sp)
/* 1F04 */ lwc1   $f10, 0x64($sp)
/* 1F08 */ lwc1   $f8, 0x80($sp)
/* 1F0C */ lwc1   $f16, 0x68($sp)
/* 1F10 */ add.s  $f18, $f6, $f10
/* 1F14 */ lwc1   $f10, 0x6C($sp)
/* 1F18 */ lwc1   $f6, 0x84($sp)
/* 1F1C */ add.s  $f4, $f8, $f16
/* 1F20 */ swc1   $f18, 0x7C($sp)
/* 1F24 */ add.s  $f18, $f6, $f10
/* 1F28 */ swc1   $f4, 0x80($sp)
/* 1F2C */ b      .L1F68
/* 1F30 */ swc1   $f18, 0x84($sp)
.L1F34:
/* 1F34 */ beqz   $t6, .L1F68
/* 1F38 */ lwc1   $f8, 0x7C($sp)
/* 1F3C */ lwc1   $f16, 0x18($t6)
/* 1F40 */ lwc1   $f6, 0x80($sp)
/* 1F44 */ add.s  $f4, $f8, $f16
/* 1F48 */ lwc1   $f8, 0x84($sp)
/* 1F4C */ swc1   $f4, 0x7C($sp)
/* 1F50 */ lwc1   $f10, 0x1C($t6)
/* 1F54 */ add.s  $f18, $f6, $f10
/* 1F58 */ swc1   $f18, 0x80($sp)
/* 1F5C */ lwc1   $f16, 0x20($t6)
/* 1F60 */ add.s  $f4, $f8, $f16
/* 1F64 */ swc1   $f4, 0x84($sp)
.L1F68:
/* 1F68 */ lw     $t7, GOT_D_8008C9B4($gp)
/* 1F6C */ addiu  $a0, $sp, 0x4C
/* 1F70 */ lw     $a1, 0x28($sp)
/* 1F74 */ lw     $t7, 0x0($t7)
/* 1F78 */ lw     $t8, 0x0($t7)
/* 1F7C */ lw     $t9, 0x8($t8)  # D_8008C9B4[1]
/* 1F80 */ jalr   $t9
/* 1F84 */ nop
/* 1F88 */ lw     $gp, 0x18($sp)
.L1F8C:
/* 1F8C */ lw     $ra, 0x1C($sp)
/* 1F90 */ addiu  $sp, $sp, 0xB0
/* 1F94 */ jr     $ra
/* 1F98 */ nop
/* 1F9C */ nop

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
    .gpword .L820
    .gpword .L8F8
    .gpword .L1EBC
    .gpword .L1EBC
    .gpword .L1EBC
    .gpword .L1EBC
    .gpword .L960
    .gpword .LA10
    .gpword .LB50
    .gpword .LBF8
    .gpword .LCC0
    .gpword .LD70
    .gpword .L1EBC
    .gpword .L1EBC
    .gpword .L1EBC
    .gpword .L1EBC
    .gpword .L1EBC
    .gpword .L1EBC
    .gpword .L1EBC
    .gpword .L1EBC
    .gpword .L1EBC
    .gpword .L1EBC
    .gpword .LF00
    .gpword .LFC0
    .gpword .L10C0
    .gpword .L1174
    .gpword .L1224
    .gpword .L12D4
    .gpword .L1414
    .gpword .L15AC
    .gpword .L1EBC
    .gpword .L16D0
    .gpword .L182C
    .gpword .L195C
    .gpword .L19A4
    .gpword .L1A80
    .gpword .L1AEC
    .gpword .L1BE4
    .gpword .L1CF4
    .gpword .L1DF4
    .gpword .L698
    .gpword .L530
    .gpword .L37C
    .gpword .L454
ro_CC:
    .word 0x39D1B717  # 0.0004f
ro_D0:
    .word 0xBB23D70A  # -0.0025f
ro_D4:
    .word 0x39D1B717  # 0.0004f
ro_D8:
    .word 0x3892CCF7  # 7e-05f
ro_DC:
    .word 0x3B1D4952  # 0.0024f
ro_E0:
    .word 0xBB23D70A  # -0.0025f
ro_E4:
    .word 0x3B1D4952  # 0.0024f
ro_E8:
    .word 0x368CEDBA  # 4.2e-06f
ro_EC:
    .word 0x3C23D70A  # 0.01f
ro_F0:
    .word 0x3DB851EC  # 0.09f
ro_F4:
    .word 0x3C23D70A  # 0.01f
ro_F8:
    .word 0x3DCCCCCD  # 0.1f
ro_FC:
    .word 0x3DCCCCCD  # 0.1f
ro_100:
    .word 0x3B89A027  # 0.0042f
ro_104:
    .word 0x3DCCCCCD  # 0.1f
ro_108:
    .word 0x3DCCCCCD  # 0.1f
ro_10C:
    .word 0x3C23D70A  # 0.01f
ro_110:
    .word 0x3CF5C28F  # 0.03f
ro_114:
    .word 0x3C23D70A  # 0.01f
ro_118:
    .word 0x3B03126F  # 0.002f
ro_11C:
    .word 0x3C75C28F  # 0.015f
ro_120:
    .word 0x3C23D70A  # 0.01f
ro_124:
    .word 0x3CCCCCCD  # 0.025f
ro_128:
    .word 0x3A03126F  # 0.0005f
ro_12C:
    .word 0x4091999A  # 4.55f
ro_130:
    .word 0xC43B8000  # -750f
ro_134:
    .word 0x3AC49BA6  # 0.0015f
ro_138:
    .word 0x3D0F5C29  # 0.035f
ro_13C:
    .word 0x3D0F5C29  # 0.035f
ro_140:
    .word 0x3D0F5C29  # 0.035f
ro_144:
    .word 0x3A102DE0  # 0.00055f
ro_148:
    .word 0x3B102DE0  # 0.0022f
ro_14C:
    .word 0x3CF5C28F  # 0.03f
ro_150:
    .word 0x3BA3D70A  # 0.005f
ro_154:
    .word 0x3BA3D70A  # 0.005f
ro_158:
    .word 0x3BA3D70A  # 0.005f
ro_15C:
    .word 0x3CCCCCCD  # 0.025f
ro_160:
    .word 0x3CCCCCCD  # 0.025f
ro_164:
    .word 0x3CCCCCCD  # 0.025f
ro_168:
    .word 0x3ACB295F  # 0.00155f
ro_16C:
    .word 0x38F12C28  # 0.000115f
ro_170:
    .word 0x3C23D70A  # 0.01f
ro_174:
    .word 0x3D6147AE  # 0.055f
ro_178:
    .word 0x3BC49BA6  # 0.006f
ro_17C:
    .word 0x3D6147AE  # 0.055f
ro_180:
    .word 0x3D6147AE  # 0.055f
ro_184:
    .word 0x3D6147AE  # 0.055f
ro_188:
    .word 0x3B656042  # 0.0035f
ro_18C:
    .word 0x3BD4FDF4  # 0.0065f
ro_190:
    .word 0x3BD4FDF4  # 0.0065f
ro_194:
    .word 0x3DCCCCCD  # 0.1f
ro_198:
    .word 0x3DCCCCCD  # 0.1f
ro_19C:
    .word 0x3DCCCCCD  # 0.1f
ro_1A0:
    .word 0x3C23D70A  # 0.01f
ro_1A4:
    .word 0x3DCCCCCD  # 0.1f
ro_1A8:
    .word 0x3DCCCCCD  # 0.1f
ro_1AC:
    .word 0x3DCCCCCD  # 0.1f
ro_1B0:
    .word 0x393CBE62  # 0.00018f
ro_1B4:
    .word 0x3F8CCCCD  # 1.1f
ro_1B8:
    .word 0x3F8CCCCD  # 1.1f
ro_1BC:
    .word 0x3F8CCCCD  # 1.1f
ro_1C0:
    .word 0x3992CCF7  # 0.00028f
ro_1C4:
    .word 0x3E99999A  # 0.3f
ro_1C8:
    .word 0x3E99999A  # 0.3f
ro_1CC:
    .word 0x3E99999A  # 0.3f
ro_1D0:
    .word 0x3DCCCCCD  # 0.1f
ro_1D4:
    .word 0x3DCCCCCD  # 0.1f
ro_1D8:
    .word 0x3C23D70A  # 0.01f
ro_1DC:
    .word 0x3DCCCCCD  # 0.1f
ro_1E0:
    .word 0x3DCCCCCD  # 0.1f
ro_1E4:
    .word 0x3CF5C28F  # 0.03f
ro_1E8:
    .word 0x3CF5C28F  # 0.03f
ro_1EC:
    .word 0x3BA3D70A  # 0.005f
ro_1F0:
    .word 0x3B16BB99  # 0.0023f
ro_1F4:
    .word 0x3E19999A  # 0.15f
ro_1F8:
    .word 0x3D75C28F  # 0.06f
ro_1FC:
    .word 0x3C23D70A  # 0.01f
ro_200:
    .word 0x3851B717  # 5e-05f
ro_204:
    .word 0x3B03126F  # 0.002f
ro_208:
    .word 0x3A1D4952  # 0.0006f
ro_20C:
    .word 0x3D4CCCCD  # 0.05f
ro_210:
    .word 0x3D4CCCCD  # 0.05f
ro_214:
    .word 0x3D4CCCCD  # 0.05f
ro_218:
    .word 0x380637BD  # 3.2e-05f
ro_21C:
    .word 0x3D8F5C29  # 0.07f
ro_220:
    .word 0x3D8F5C29  # 0.07f
ro_224:
    .word 0x3D8F5C29  # 0.07f
ro_228:
    .word 0x3827C5AC  # 4e-05f
ro_22C:
    .word 0x3CF5C28F  # 0.03f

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
