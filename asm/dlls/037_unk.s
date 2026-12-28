# DLL 37 (id 0x25): unk
# text 0x3190, rodata 0x390, data 0x60, bss 0x0
.include "dll.inc"

dll_header 3, 1, 1
dll_ctor   dll37_ctor
dll_dtor   dll37_dtor
dll_export dll37_func_18  # 0
dll_export dll37_func_194  # 1
dll_export dll37_func_20  # 2
dll_header_end

dll_got
got_import D_8008C958, 0x10
got_import D_8008C950, 0x14
got_import func_80016110, 0x18
got_import func_800155C4, 0x1C
got_import func_80015DAC, 0x20
got_import D_8008C9B4, 0x24
dll_gp_relocs
    .word dll37_func_20
    .word dll37_func_194
dll_data_relocs
dll_got_end

dll_text

glabel dll37_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel dll37_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel dll37_func_18
/* 0018 */ jr     $ra
/* 001C */ nop

# export 2
glabel dll37_func_20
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
glabel dll37_func_194
/* 0194 */ lui    $gp, 0x0
/* 0198 */ ori    $gp, $gp, 0x0
/* 019C */ nop
/* 01A0 */ lw     $v0, GOT_data($gp)
/* 01A4 */ addiu  $sp, $sp, -0xB0
/* 01A8 */ lui    $at, 0x3F80
/* 01AC */ mtc1   $at, $f2
/* 01B0 */ sw     $ra, 0x1C($sp)
/* 01B4 */ sw     $gp, 0x18($sp)
/* 01B8 */ sw     $a3, 0xBC($sp)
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
/* 0234 */ lw     $t6, 0xBC($sp)
/* 0238 */ b      .L3174
/* 023C */ addiu  $v0, $zero, -0x1
.L240:
/* 0240 */ lui    $at, 0x20
/* 0244 */ and    $t7, $t6, $at
/* 0248 */ beqz   $t7, .L2A0
/* 024C */ sw     $t7, 0x28($sp)
/* 0250 */ bnel   $a2, $zero, .L264
/* 0254 */ lwc1   $f16, 0xC($a2)
/* 0258 */ b      .L3174
/* 025C */ addiu  $v0, $zero, -0x1
/* 0260 */ lwc1   $f16, 0xC($a2)
.L264:
/* 0264 */ lb     $t1, 0xC3($sp)
/* 0268 */ swc1   $f16, 0x64($sp)
/* 026C */ lwc1   $f18, 0x10($a2)
/* 0270 */ swc1   $f18, 0x68($sp)
/* 0274 */ lwc1   $f4, 0x14($a2)
/* 0278 */ swc1   $f4, 0x6C($sp)
/* 027C */ lwc1   $f6, 0x8($a2)
/* 0280 */ swc1   $f6, 0x60($sp)
/* 0284 */ lh     $t8, 0x4($a2)
/* 0288 */ sh     $t8, 0x5C($sp)
/* 028C */ lh     $t9, 0x2($a2)
/* 0290 */ sh     $t9, 0x5A($sp)
/* 0294 */ lh     $t0, 0x0($a2)
/* 0298 */ sb     $t1, 0xAE($sp)
/* 029C */ sh     $t0, 0x58($sp)
.L2A0:
/* 02A0 */ mtc1   $zero, $f0
/* 02A4 */ addiu  $t0, $a1, -0x190
/* 02A8 */ addiu  $t2, $zero, -0x1
/* 02AC */ addiu  $t3, $zero, 0xFF
/* 02B0 */ ori    $t4, $zero, 0xFFFF
/* 02B4 */ ori    $t5, $zero, 0xFFFF
/* 02B8 */ ori    $t6, $zero, 0xFFFF
/* 02BC */ ori    $t7, $zero, 0xFFFF
/* 02C0 */ ori    $t8, $zero, 0xFFFF
/* 02C4 */ ori    $t9, $zero, 0xFFFF
/* 02C8 */ sltiu  $at, $t0, 0x3B
/* 02CC */ sw     $zero, 0x94($sp)
/* 02D0 */ sb     $a1, 0xAA($sp)
/* 02D4 */ sw     $a0, 0x4C($sp)
/* 02D8 */ sw     $zero, 0x54($sp)
/* 02DC */ sw     $t2, 0x50($sp)
/* 02E0 */ sb     $t3, 0xAC($sp)
/* 02E4 */ sb     $zero, 0xAD($sp)
/* 02E8 */ sh     $zero, 0x8E($sp)
/* 02EC */ sh     $t4, 0xA4($sp)
/* 02F0 */ sh     $t5, 0xA6($sp)
/* 02F4 */ sh     $t6, 0xA8($sp)
/* 02F8 */ sw     $t7, 0x98($sp)
/* 02FC */ sw     $t8, 0x9C($sp)
/* 0300 */ sw     $t9, 0xA0($sp)
/* 0304 */ sh     $zero, 0x8C($sp)
/* 0308 */ sw     $zero, 0x90($sp)
/* 030C */ swc1   $f0, 0x7C($sp)
/* 0310 */ swc1   $f0, 0x80($sp)
/* 0314 */ swc1   $f0, 0x84($sp)
/* 0318 */ swc1   $f0, 0x74($sp)
/* 031C */ swc1   $f0, 0x78($sp)
/* 0320 */ swc1   $f0, 0x88($sp)
/* 0324 */ beqz   $at, .L30A4
/* 0328 */ swc1   $f0, 0x70($sp)
/* 032C */ lw     $at, GOT_ro($gp)
/* 0330 */ sll    $t0, $t0, 2
/* 0334 */ addu   $at, $at, $t0
/* 0338 */ lw     $t0, %lo(jtbl_1C)($at)
/* 033C */ addu   $t0, $t0, $gp
/* 0340 */ jr     $t0
/* 0344 */ nop
.L348:
/* 0348 */ lw     $t9, GOT_func_800155C4($gp)
/* 034C */ or     $a0, $zero, $zero
/* 0350 */ addiu  $a1, $zero, 0x64
/* 0354 */ jalr   $t9
/* 0358 */ nop
/* 035C */ lw     $gp, 0x18($sp)
/* 0360 */ mtc1   $v0, $f8
/* 0364 */ addiu  $a0, $zero, -0x28
/* 0368 */ lw     $at, GOT_ro($gp)
/* 036C */ cvt.s.w $f10, $f8
/* 0370 */ lw     $t9, GOT_func_800155C4($gp)
/* 0374 */ lwc1   $f16, %lo(ro_108)($at)
/* 0378 */ addiu  $a1, $zero, 0x28
/* 037C */ mul.s  $f18, $f10, $f16
/* 0380 */ jalr   $t9
/* 0384 */ swc1   $f18, 0x80($sp)
/* 0388 */ lw     $gp, 0x18($sp)
/* 038C */ mtc1   $v0, $f4
/* 0390 */ addiu  $a0, $zero, -0x1E
/* 0394 */ lw     $at, GOT_ro($gp)
/* 0398 */ cvt.s.w $f6, $f4
/* 039C */ lw     $t9, GOT_func_800155C4($gp)
/* 03A0 */ lwc1   $f8, %lo(ro_10C)($at)
/* 03A4 */ addiu  $a1, $zero, 0x1E
/* 03A8 */ mul.s  $f12, $f6, $f8
/* 03AC */ jalr   $t9
/* 03B0 */ swc1   $f12, 0x70($sp)
/* 03B4 */ lw     $gp, 0x18($sp)
/* 03B8 */ mtc1   $v0, $f10
/* 03BC */ lwc1   $f12, 0x70($sp)
/* 03C0 */ lw     $at, GOT_ro($gp)
/* 03C4 */ cvt.s.w $f16, $f10
/* 03C8 */ lw     $t9, GOT_func_800155C4($gp)
/* 03CC */ lwc1   $f18, %lo(ro_110)($at)
/* 03D0 */ addiu  $a0, $zero, 0xC8
/* 03D4 */ addiu  $a1, $zero, 0x118
/* 03D8 */ mul.s  $f4, $f16, $f18
/* 03DC */ nop
/* 03E0 */ mul.s  $f6, $f4, $f12
/* 03E4 */ jalr   $t9
/* 03E8 */ swc1   $f6, 0x78($sp)
/* 03EC */ lw     $gp, 0x18($sp)
/* 03F0 */ mtc1   $v0, $f8
/* 03F4 */ addiu  $t1, $zero, 0x32
/* 03F8 */ lw     $at, GOT_ro($gp)
/* 03FC */ cvt.s.w $f10, $f8
/* 0400 */ addiu  $t2, $zero, 0xFF
/* 0404 */ lwc1   $f16, %lo(ro_114)($at)
/* 0408 */ lui    $v1, 0x8
/* 040C */ addiu  $t3, $zero, 0x8
/* 0410 */ addiu  $t4, $zero, 0x566
/* 0414 */ mul.s  $f18, $f10, $f16
/* 0418 */ sw     $t1, 0x54($sp)
/* 041C */ sb     $t2, 0xAC($sp)
/* 0420 */ ori    $v1, $v1, 0x118
/* 0424 */ sw     $t3, 0x94($sp)
/* 0428 */ sh     $t4, 0x8E($sp)
/* 042C */ b      .L30AC
/* 0430 */ swc1   $f18, 0x88($sp)
.L434:
/* 0434 */ lw     $t9, GOT_func_800155C4($gp)
/* 0438 */ lui    $at, 0x4140
/* 043C */ mtc1   $at, $f4
/* 0440 */ swc1   $f0, 0x3C($sp)
/* 0444 */ swc1   $f0, 0x40($sp)
/* 0448 */ swc1   $f0, 0x44($sp)
/* 044C */ swc1   $f2, 0x38($sp)
/* 0450 */ sh     $zero, 0x34($sp)
/* 0454 */ sh     $zero, 0x32($sp)
/* 0458 */ or     $a0, $zero, $zero
/* 045C */ ori    $a1, $zero, 0xFFFF
/* 0460 */ jalr   $t9
/* 0464 */ swc1   $f4, 0x84($sp)
/* 0468 */ lw     $gp, 0x18($sp)
/* 046C */ sh     $v0, 0x30($sp)
/* 0470 */ addiu  $a0, $sp, 0x30
/* 0474 */ lw     $t9, GOT_func_80015DAC($gp)
/* 0478 */ addiu  $a1, $sp, 0x7C
/* 047C */ jalr   $t9
/* 0480 */ nop
/* 0484 */ lw     $gp, 0x18($sp)
/* 0488 */ addiu  $a0, $zero, 0xC8
/* 048C */ addiu  $a1, $zero, 0x118
/* 0490 */ lw     $t9, GOT_func_800155C4($gp)
/* 0494 */ jalr   $t9
/* 0498 */ nop
/* 049C */ lw     $gp, 0x18($sp)
/* 04A0 */ mtc1   $v0, $f6
/* 04A4 */ addiu  $t5, $zero, 0x14
/* 04A8 */ lw     $at, GOT_ro($gp)
/* 04AC */ cvt.s.w $f8, $f6
/* 04B0 */ addiu  $t6, $zero, 0xE1
/* 04B4 */ lwc1   $f10, %lo(ro_118)($at)
/* 04B8 */ addiu  $t7, $zero, 0x4F9
/* 04BC */ sw     $t5, 0x54($sp)
/* 04C0 */ sb     $t6, 0xAC($sp)
/* 04C4 */ mul.s  $f16, $f8, $f10
/* 04C8 */ lui    $v1, 0x40
/* 04CC */ sh     $t7, 0x8E($sp)
/* 04D0 */ b      .L30AC
/* 04D4 */ swc1   $f16, 0x88($sp)
.L4D8:
/* 04D8 */ lw     $t9, GOT_func_800155C4($gp)
/* 04DC */ addiu  $a0, $zero, -0x1C
/* 04E0 */ addiu  $a1, $zero, 0x1C
/* 04E4 */ jalr   $t9
/* 04E8 */ nop
/* 04EC */ lw     $gp, 0x18($sp)
/* 04F0 */ mtc1   $v0, $f18
/* 04F4 */ addiu  $a0, $zero, -0x1C
/* 04F8 */ lw     $at, GOT_ro($gp)
/* 04FC */ cvt.s.w $f4, $f18
/* 0500 */ lw     $t9, GOT_func_800155C4($gp)
/* 0504 */ lwc1   $f6, %lo(ro_11C)($at)
/* 0508 */ addiu  $a1, $zero, 0x1C
/* 050C */ mul.s  $f12, $f4, $f6
/* 0510 */ jalr   $t9
/* 0514 */ swc1   $f12, 0x70($sp)
/* 0518 */ lw     $gp, 0x18($sp)
/* 051C */ mtc1   $v0, $f8
/* 0520 */ addiu  $a0, $zero, 0xC8
/* 0524 */ lw     $at, GOT_ro($gp)
/* 0528 */ cvt.s.w $f10, $f8
/* 052C */ lw     $t9, GOT_func_800155C4($gp)
/* 0530 */ lwc1   $f16, %lo(ro_120)($at)
/* 0534 */ addiu  $a1, $zero, 0x118
/* 0538 */ mul.s  $f18, $f10, $f16
/* 053C */ jalr   $t9
/* 0540 */ swc1   $f18, 0x78($sp)
/* 0544 */ lw     $gp, 0x18($sp)
/* 0548 */ mtc1   $v0, $f4
/* 054C */ addiu  $t9, $zero, 0xE1
/* 0550 */ lw     $at, GOT_ro($gp)
/* 0554 */ cvt.s.w $f6, $f4
/* 0558 */ sb     $t9, 0xAC($sp)
/* 055C */ lwc1   $f8, %lo(ro_124)($at)
/* 0560 */ lw     $t9, GOT_func_800155C4($gp)
/* 0564 */ lui    $v1, 0x40
/* 0568 */ addiu  $t8, $zero, 0xC8
/* 056C */ mul.s  $f10, $f6, $f8
/* 0570 */ ori    $v1, $v1, 0x110
/* 0574 */ sw     $t8, 0x54($sp)
/* 0578 */ sw     $v1, 0x90($sp)
/* 057C */ or     $a0, $zero, $zero
/* 0580 */ addiu  $a1, $zero, 0x2
/* 0584 */ jalr   $t9
/* 0588 */ swc1   $f10, 0x88($sp)
/* 058C */ bnez   $v0, .L5A4
/* 0590 */ lw     $gp, 0x18($sp)
/* 0594 */ lw     $t0, 0x94($sp)
/* 0598 */ ori    $t1, $t0, 0x100
/* 059C */ b      .L5B0
/* 05A0 */ sw     $t1, 0x94($sp)
.L5A4:
/* 05A4 */ lw     $t2, 0x94($sp)
/* 05A8 */ ori    $t3, $t2, 0x400
/* 05AC */ sw     $t3, 0x94($sp)
.L5B0:
/* 05B0 */ addiu  $t4, $zero, 0x4F9
/* 05B4 */ sh     $t4, 0x8E($sp)
/* 05B8 */ b      .L30AC
/* 05BC */ lw     $v1, 0x90($sp)
.L5C0:
/* 05C0 */ lw     $t9, GOT_func_800155C4($gp)
/* 05C4 */ addiu  $a0, $zero, -0x1C
/* 05C8 */ addiu  $a1, $zero, 0x1C
/* 05CC */ jalr   $t9
/* 05D0 */ nop
/* 05D4 */ lw     $gp, 0x18($sp)
/* 05D8 */ mtc1   $v0, $f16
/* 05DC */ addiu  $a0, $zero, -0x1C
/* 05E0 */ lw     $at, GOT_ro($gp)
/* 05E4 */ cvt.s.w $f18, $f16
/* 05E8 */ lw     $t9, GOT_func_800155C4($gp)
/* 05EC */ lwc1   $f4, %lo(ro_128)($at)
/* 05F0 */ addiu  $a1, $zero, 0x1C
/* 05F4 */ mul.s  $f12, $f18, $f4
/* 05F8 */ jalr   $t9
/* 05FC */ swc1   $f12, 0x70($sp)
/* 0600 */ lw     $gp, 0x18($sp)
/* 0604 */ mtc1   $v0, $f6
/* 0608 */ addiu  $a0, $zero, -0x1C
/* 060C */ lw     $at, GOT_ro($gp)
/* 0610 */ cvt.s.w $f8, $f6
/* 0614 */ lw     $t9, GOT_func_800155C4($gp)
/* 0618 */ lwc1   $f10, %lo(ro_12C)($at)
/* 061C */ addiu  $a1, $zero, 0x1C
/* 0620 */ mul.s  $f16, $f8, $f10
/* 0624 */ jalr   $t9
/* 0628 */ swc1   $f16, 0x74($sp)
/* 062C */ lw     $gp, 0x18($sp)
/* 0630 */ mtc1   $v0, $f18
/* 0634 */ addiu  $a0, $zero, -0x46
/* 0638 */ lw     $at, GOT_ro($gp)
/* 063C */ cvt.s.w $f4, $f18
/* 0640 */ lw     $t9, GOT_func_800155C4($gp)
/* 0644 */ lwc1   $f6, %lo(ro_130)($at)
/* 0648 */ addiu  $a1, $zero, 0x46
/* 064C */ mul.s  $f8, $f4, $f6
/* 0650 */ jalr   $t9
/* 0654 */ swc1   $f8, 0x78($sp)
/* 0658 */ mtc1   $v0, $f10
/* 065C */ lw     $gp, 0x18($sp)
/* 0660 */ addiu  $a0, $zero, 0x82
/* 0664 */ cvt.s.w $f16, $f10
/* 0668 */ lw     $t9, GOT_func_800155C4($gp)
/* 066C */ addiu  $a1, $zero, 0xAA
/* 0670 */ jalr   $t9
/* 0674 */ swc1   $f16, 0x7C($sp)
/* 0678 */ mtc1   $v0, $f18
/* 067C */ lw     $gp, 0x18($sp)
/* 0680 */ addiu  $a0, $zero, -0x46
/* 0684 */ cvt.s.w $f4, $f18
/* 0688 */ lw     $t9, GOT_func_800155C4($gp)
/* 068C */ addiu  $a1, $zero, 0x46
/* 0690 */ jalr   $t9
/* 0694 */ swc1   $f4, 0x80($sp)
/* 0698 */ lw     $gp, 0x18($sp)
/* 069C */ mtc1   $v0, $f6
/* 06A0 */ addiu  $t5, $zero, 0x190
/* 06A4 */ lw     $at, GOT_ro($gp)
/* 06A8 */ cvt.s.w $f8, $f6
/* 06AC */ addiu  $t6, $zero, 0xFF
/* 06B0 */ lwc1   $f10, %lo(ro_134)($at)
/* 06B4 */ lui    $v1, 0x8048
/* 06B8 */ addiu  $t7, $zero, 0x20
/* 06BC */ addiu  $t8, $zero, 0x33
/* 06C0 */ swc1   $f8, 0x84($sp)
/* 06C4 */ sw     $t5, 0x54($sp)
/* 06C8 */ sb     $t6, 0xAC($sp)
/* 06CC */ sh     $zero, 0xA4($sp)
/* 06D0 */ sh     $zero, 0xA6($sp)
/* 06D4 */ sh     $zero, 0xA8($sp)
/* 06D8 */ sw     $zero, 0x98($sp)
/* 06DC */ sw     $zero, 0x9C($sp)
/* 06E0 */ sw     $zero, 0xA0($sp)
/* 06E4 */ ori    $v1, $v1, 0x108
/* 06E8 */ sw     $t7, 0x94($sp)
/* 06EC */ sh     $t8, 0x8E($sp)
/* 06F0 */ b      .L30AC
/* 06F4 */ swc1   $f10, 0x88($sp)
.L6F8:
/* 06F8 */ lw     $t9, GOT_func_800155C4($gp)
/* 06FC */ lui    $at, 0x43E1
/* 0700 */ mtc1   $at, $f16
/* 0704 */ swc1   $f0, 0x3C($sp)
/* 0708 */ swc1   $f0, 0x40($sp)
/* 070C */ swc1   $f0, 0x44($sp)
/* 0710 */ swc1   $f2, 0x38($sp)
/* 0714 */ or     $a0, $zero, $zero
/* 0718 */ ori    $a1, $zero, 0xFFFF
/* 071C */ jalr   $t9
/* 0720 */ swc1   $f16, 0x7C($sp)
/* 0724 */ lw     $gp, 0x18($sp)
/* 0728 */ sh     $v0, 0x34($sp)
/* 072C */ or     $a0, $zero, $zero
/* 0730 */ lw     $t9, GOT_func_800155C4($gp)
/* 0734 */ ori    $a1, $zero, 0xFFFF
/* 0738 */ jalr   $t9
/* 073C */ nop
/* 0740 */ lw     $gp, 0x18($sp)
/* 0744 */ sh     $v0, 0x32($sp)
/* 0748 */ or     $a0, $zero, $zero
/* 074C */ lw     $t9, GOT_func_800155C4($gp)
/* 0750 */ ori    $a1, $zero, 0xFFFF
/* 0754 */ jalr   $t9
/* 0758 */ nop
/* 075C */ lw     $gp, 0x18($sp)
/* 0760 */ sh     $v0, 0x30($sp)
/* 0764 */ addiu  $a0, $sp, 0x30
/* 0768 */ lw     $t9, GOT_func_80015DAC($gp)
/* 076C */ addiu  $a1, $sp, 0x7C
/* 0770 */ jalr   $t9
/* 0774 */ nop
/* 0778 */ lw     $gp, 0x18($sp)
/* 077C */ addiu  $t9, $zero, 0xC8
/* 0780 */ addiu  $t0, $zero, 0xFF
/* 0784 */ lw     $at, GOT_ro($gp)
/* 0788 */ lui    $v1, 0x48
/* 078C */ addiu  $t1, $zero, 0x33
/* 0790 */ lwc1   $f18, %lo(ro_138)($at)
/* 0794 */ sw     $t9, 0x54($sp)
/* 0798 */ sb     $t0, 0xAC($sp)
/* 079C */ ori    $v1, $v1, 0x100
/* 07A0 */ sh     $t1, 0x8E($sp)
/* 07A4 */ b      .L30AC
/* 07A8 */ swc1   $f18, 0x88($sp)
.L7AC:
/* 07AC */ lw     $t9, GOT_func_800155C4($gp)
/* 07B0 */ lui    $at, 0x43AF
/* 07B4 */ mtc1   $at, $f4
/* 07B8 */ swc1   $f0, 0x3C($sp)
/* 07BC */ swc1   $f0, 0x40($sp)
/* 07C0 */ swc1   $f0, 0x44($sp)
/* 07C4 */ swc1   $f2, 0x38($sp)
/* 07C8 */ or     $a0, $zero, $zero
/* 07CC */ ori    $a1, $zero, 0xFFFF
/* 07D0 */ jalr   $t9
/* 07D4 */ swc1   $f4, 0x7C($sp)
/* 07D8 */ lw     $gp, 0x18($sp)
/* 07DC */ sh     $v0, 0x34($sp)
/* 07E0 */ or     $a0, $zero, $zero
/* 07E4 */ lw     $t9, GOT_func_800155C4($gp)
/* 07E8 */ ori    $a1, $zero, 0xFFFF
/* 07EC */ jalr   $t9
/* 07F0 */ nop
/* 07F4 */ lw     $gp, 0x18($sp)
/* 07F8 */ sh     $v0, 0x32($sp)
/* 07FC */ or     $a0, $zero, $zero
/* 0800 */ lw     $t9, GOT_func_800155C4($gp)
/* 0804 */ ori    $a1, $zero, 0xFFFF
/* 0808 */ jalr   $t9
/* 080C */ nop
/* 0810 */ lw     $gp, 0x18($sp)
/* 0814 */ sh     $v0, 0x30($sp)
/* 0818 */ addiu  $a0, $sp, 0x30
/* 081C */ lw     $t9, GOT_func_80015DAC($gp)
/* 0820 */ addiu  $a1, $sp, 0x7C
/* 0824 */ jalr   $t9
/* 0828 */ nop
/* 082C */ lw     $gp, 0x18($sp)
/* 0830 */ addiu  $t2, $zero, 0xC8
/* 0834 */ addiu  $t3, $zero, 0xFF
/* 0838 */ lw     $at, GOT_ro($gp)
/* 083C */ lui    $v1, 0x48
/* 0840 */ addiu  $t4, $zero, 0x26C
/* 0844 */ lwc1   $f6, %lo(ro_13C)($at)
/* 0848 */ sw     $t2, 0x54($sp)
/* 084C */ sb     $t3, 0xAC($sp)
/* 0850 */ ori    $v1, $v1, 0x100
/* 0854 */ sh     $t4, 0x8E($sp)
/* 0858 */ b      .L30AC
/* 085C */ swc1   $f6, 0x88($sp)
.L860:
/* 0860 */ lw     $t9, GOT_func_800155C4($gp)
/* 0864 */ or     $a0, $zero, $zero
/* 0868 */ addiu  $a1, $zero, 0x5A
/* 086C */ jalr   $t9
/* 0870 */ nop
/* 0874 */ mtc1   $v0, $f8
/* 0878 */ lui    $at, 0x437A
/* 087C */ mtc1   $at, $f16
/* 0880 */ cvt.s.w $f10, $f8
/* 0884 */ lw     $gp, 0x18($sp)
/* 0888 */ addiu  $a0, $zero, -0xA
/* 088C */ addiu  $a1, $zero, 0xA
/* 0890 */ lw     $t9, GOT_func_800155C4($gp)
/* 0894 */ add.s  $f18, $f10, $f16
/* 0898 */ jalr   $t9
/* 089C */ swc1   $f18, 0x7C($sp)
/* 08A0 */ mtc1   $v0, $f4
/* 08A4 */ lw     $gp, 0x18($sp)
/* 08A8 */ mtc1   $zero, $f0
/* 08AC */ cvt.s.w $f6, $f4
/* 08B0 */ lw     $t9, GOT_func_800155C4($gp)
/* 08B4 */ lui    $at, 0x3F80
/* 08B8 */ mtc1   $at, $f2
/* 08BC */ sh     $zero, 0x34($sp)
/* 08C0 */ sh     $zero, 0x32($sp)
/* 08C4 */ swc1   $f6, 0x80($sp)
/* 08C8 */ or     $a0, $zero, $zero
/* 08CC */ ori    $a1, $zero, 0xFFFF
/* 08D0 */ swc1   $f0, 0x3C($sp)
/* 08D4 */ swc1   $f0, 0x40($sp)
/* 08D8 */ swc1   $f0, 0x44($sp)
/* 08DC */ jalr   $t9
/* 08E0 */ swc1   $f2, 0x38($sp)
/* 08E4 */ lw     $gp, 0x18($sp)
/* 08E8 */ sh     $v0, 0x30($sp)
/* 08EC */ addiu  $a0, $sp, 0x30
/* 08F0 */ lw     $t9, GOT_func_80015DAC($gp)
/* 08F4 */ addiu  $a1, $sp, 0x7C
/* 08F8 */ jalr   $t9
/* 08FC */ nop
/* 0900 */ lw     $gp, 0x18($sp)
/* 0904 */ addiu  $a0, $zero, 0x1
/* 0908 */ addiu  $a1, $zero, 0x14
/* 090C */ lw     $t9, GOT_func_800155C4($gp)
/* 0910 */ jalr   $t9
/* 0914 */ nop
/* 0918 */ lw     $gp, 0x18($sp)
/* 091C */ mtc1   $v0, $f8
/* 0920 */ addiu  $t5, $zero, 0xC8
/* 0924 */ lw     $at, GOT_ro($gp)
/* 0928 */ cvt.s.w $f10, $f8
/* 092C */ addiu  $t6, $zero, 0xFF
/* 0930 */ lwc1   $f16, %lo(ro_140)($at)
/* 0934 */ lui    $v1, 0x48
/* 0938 */ lui    $t7, 0x200
/* 093C */ addiu  $t8, $zero, 0x23C
/* 0940 */ mul.s  $f18, $f10, $f16
/* 0944 */ sw     $t5, 0x54($sp)
/* 0948 */ sb     $t6, 0xAC($sp)
/* 094C */ ori    $v1, $v1, 0x100
/* 0950 */ sw     $t7, 0x94($sp)
/* 0954 */ sh     $t8, 0x8E($sp)
/* 0958 */ b      .L30AC
/* 095C */ swc1   $f18, 0x88($sp)
.L960:
/* 0960 */ lw     $at, GOT_ro($gp)
/* 0964 */ addiu  $t9, $zero, 0x3C
/* 0968 */ addiu  $t0, $zero, 0xFF
/* 096C */ lwc1   $f4, %lo(ro_144)($at)
/* 0970 */ lw     $at, GOT_ro($gp)
/* 0974 */ lui    $v1, 0xA10
/* 0978 */ addiu  $t1, $zero, 0x23B
/* 097C */ lwc1   $f6, %lo(ro_148)($at)
/* 0980 */ sw     $t9, 0x54($sp)
/* 0984 */ sb     $t0, 0xAC($sp)
/* 0988 */ ori    $v1, $v1, 0x110
/* 098C */ sh     $t1, 0x8E($sp)
/* 0990 */ swc1   $f4, 0x74($sp)
/* 0994 */ b      .L30AC
/* 0998 */ swc1   $f6, 0x88($sp)
.L99C:
/* 099C */ lw     $t9, GOT_func_800155C4($gp)
/* 09A0 */ addiu  $a0, $zero, 0x1
/* 09A4 */ addiu  $a1, $zero, 0x5
/* 09A8 */ jalr   $t9
/* 09AC */ nop
/* 09B0 */ lw     $gp, 0x18($sp)
/* 09B4 */ mtc1   $v0, $f8
/* 09B8 */ addiu  $a0, $zero, 0xA
/* 09BC */ lw     $at, GOT_ro($gp)
/* 09C0 */ cvt.s.w $f10, $f8
/* 09C4 */ lw     $t9, GOT_func_800155C4($gp)
/* 09C8 */ lwc1   $f16, %lo(ro_14C)($at)
/* 09CC */ addiu  $a1, $zero, 0x14
/* 09D0 */ mul.s  $f18, $f10, $f16
/* 09D4 */ jalr   $t9
/* 09D8 */ swc1   $f18, 0x88($sp)
/* 09DC */ addiu  $t2, $zero, 0x2
/* 09E0 */ addiu  $t3, $zero, 0xDF
/* 09E4 */ lw     $gp, 0x18($sp)
/* 09E8 */ sw     $v0, 0x54($sp)
/* 09EC */ sw     $t2, 0x94($sp)
/* 09F0 */ sb     $zero, 0xAD($sp)
/* 09F4 */ sh     $t3, 0x8E($sp)
/* 09F8 */ b      .L30AC
/* 09FC */ lw     $v1, 0x90($sp)
.LA00:
/* 0A00 */ lw     $t9, GOT_func_800155C4($gp)
/* 0A04 */ addiu  $a0, $zero, -0x8
/* 0A08 */ addiu  $a1, $zero, 0x8
/* 0A0C */ jalr   $t9
/* 0A10 */ nop
/* 0A14 */ mtc1   $v0, $f4
/* 0A18 */ lw     $gp, 0x18($sp)
/* 0A1C */ or     $a0, $zero, $zero
/* 0A20 */ cvt.s.w $f6, $f4
/* 0A24 */ lw     $t9, GOT_func_800155C4($gp)
/* 0A28 */ addiu  $a1, $zero, 0x50
/* 0A2C */ jalr   $t9
/* 0A30 */ swc1   $f6, 0x7C($sp)
/* 0A34 */ mtc1   $v0, $f8
/* 0A38 */ lw     $gp, 0x18($sp)
/* 0A3C */ addiu  $a0, $zero, -0x8
/* 0A40 */ cvt.s.w $f10, $f8
/* 0A44 */ lw     $t9, GOT_func_800155C4($gp)
/* 0A48 */ addiu  $a1, $zero, 0x8
/* 0A4C */ jalr   $t9
/* 0A50 */ swc1   $f10, 0x80($sp)
/* 0A54 */ mtc1   $v0, $f16
/* 0A58 */ lw     $gp, 0x18($sp)
/* 0A5C */ addiu  $a0, $zero, -0x3
/* 0A60 */ cvt.s.w $f18, $f16
/* 0A64 */ lw     $t9, GOT_func_800155C4($gp)
/* 0A68 */ addiu  $a1, $zero, 0x3
/* 0A6C */ jalr   $t9
/* 0A70 */ swc1   $f18, 0x84($sp)
/* 0A74 */ lw     $gp, 0x18($sp)
/* 0A78 */ mtc1   $v0, $f4
/* 0A7C */ addiu  $t4, $zero, 0x64
/* 0A80 */ lw     $at, GOT_ro($gp)
/* 0A84 */ cvt.s.w $f6, $f4
/* 0A88 */ addiu  $t5, $zero, 0x7D
/* 0A8C */ lwc1   $f8, %lo(ro_150)($at)
/* 0A90 */ lw     $at, GOT_ro($gp)
/* 0A94 */ addiu  $t6, $zero, 0x10
/* 0A98 */ addiu  $t7, $zero, 0xDE
/* 0A9C */ mul.s  $f10, $f6, $f8
/* 0AA0 */ lwc1   $f16, %lo(ro_154)($at)
/* 0AA4 */ sw     $t4, 0x54($sp)
/* 0AA8 */ sb     $t5, 0xAC($sp)
/* 0AAC */ sb     $t6, 0xAD($sp)
/* 0AB0 */ addiu  $v1, $zero, 0x110
/* 0AB4 */ sh     $t7, 0x8E($sp)
/* 0AB8 */ swc1   $f10, 0x74($sp)
/* 0ABC */ b      .L30AC
/* 0AC0 */ swc1   $f16, 0x88($sp)
.LAC4:
/* 0AC4 */ lw     $t9, GOT_func_800155C4($gp)
/* 0AC8 */ addiu  $a0, $zero, -0x9E
/* 0ACC */ addiu  $a1, $zero, 0x9E
/* 0AD0 */ jalr   $t9
/* 0AD4 */ nop
/* 0AD8 */ mtc1   $v0, $f18
/* 0ADC */ lw     $gp, 0x18($sp)
/* 0AE0 */ or     $a0, $zero, $zero
/* 0AE4 */ cvt.s.w $f4, $f18
/* 0AE8 */ lw     $t9, GOT_func_800155C4($gp)
/* 0AEC */ addiu  $a1, $zero, 0x78
/* 0AF0 */ jalr   $t9
/* 0AF4 */ swc1   $f4, 0x7C($sp)
/* 0AF8 */ mtc1   $v0, $f6
/* 0AFC */ lw     $gp, 0x18($sp)
/* 0B00 */ addiu  $a0, $zero, -0xD0
/* 0B04 */ cvt.s.w $f8, $f6
/* 0B08 */ lw     $t9, GOT_func_800155C4($gp)
/* 0B0C */ addiu  $a1, $zero, 0xD0
/* 0B10 */ jalr   $t9
/* 0B14 */ swc1   $f8, 0x80($sp)
/* 0B18 */ mtc1   $v0, $f10
/* 0B1C */ lw     $gp, 0x18($sp)
/* 0B20 */ addiu  $a0, $zero, -0x3
/* 0B24 */ cvt.s.w $f16, $f10
/* 0B28 */ lw     $t9, GOT_func_800155C4($gp)
/* 0B2C */ addiu  $a1, $zero, 0x3
/* 0B30 */ jalr   $t9
/* 0B34 */ swc1   $f16, 0x84($sp)
/* 0B38 */ lw     $gp, 0x18($sp)
/* 0B3C */ mtc1   $v0, $f18
/* 0B40 */ addiu  $t8, $zero, 0xC8
/* 0B44 */ lw     $at, GOT_ro($gp)
/* 0B48 */ cvt.s.w $f4, $f18
/* 0B4C */ addiu  $t9, $zero, 0x7D
/* 0B50 */ lwc1   $f6, %lo(ro_158)($at)
/* 0B54 */ lw     $at, GOT_ro($gp)
/* 0B58 */ addiu  $t0, $zero, 0x10
/* 0B5C */ lui    $v1, 0x8008
/* 0B60 */ mul.s  $f8, $f4, $f6
/* 0B64 */ lwc1   $f10, %lo(ro_15C)($at)
/* 0B68 */ addiu  $t1, $zero, 0x1DD
/* 0B6C */ sw     $t8, 0x54($sp)
/* 0B70 */ sb     $t9, 0xAC($sp)
/* 0B74 */ sb     $t0, 0xAD($sp)
/* 0B78 */ ori    $v1, $v1, 0x112
/* 0B7C */ swc1   $f8, 0x74($sp)
/* 0B80 */ sh     $t1, 0x8E($sp)
/* 0B84 */ b      .L30AC
/* 0B88 */ swc1   $f10, 0x88($sp)
.LB8C:
/* 0B8C */ lw     $t9, GOT_func_800155C4($gp)
/* 0B90 */ addiu  $a0, $zero, -0x9E
/* 0B94 */ addiu  $a1, $zero, 0x9E
/* 0B98 */ jalr   $t9
/* 0B9C */ nop
/* 0BA0 */ mtc1   $v0, $f16
/* 0BA4 */ lw     $gp, 0x18($sp)
/* 0BA8 */ or     $a0, $zero, $zero
/* 0BAC */ cvt.s.w $f18, $f16
/* 0BB0 */ lw     $t9, GOT_func_800155C4($gp)
/* 0BB4 */ addiu  $a1, $zero, 0x78
/* 0BB8 */ jalr   $t9
/* 0BBC */ swc1   $f18, 0x7C($sp)
/* 0BC0 */ mtc1   $v0, $f4
/* 0BC4 */ lw     $gp, 0x18($sp)
/* 0BC8 */ addiu  $a0, $zero, -0x3A
/* 0BCC */ cvt.s.w $f6, $f4
/* 0BD0 */ lw     $t9, GOT_func_800155C4($gp)
/* 0BD4 */ addiu  $a1, $zero, 0x3A
/* 0BD8 */ jalr   $t9
/* 0BDC */ swc1   $f6, 0x80($sp)
/* 0BE0 */ mtc1   $v0, $f8
/* 0BE4 */ lw     $gp, 0x18($sp)
/* 0BE8 */ addiu  $a0, $zero, -0x3
/* 0BEC */ cvt.s.w $f10, $f8
/* 0BF0 */ lw     $t9, GOT_func_800155C4($gp)
/* 0BF4 */ addiu  $a1, $zero, 0x3
/* 0BF8 */ jalr   $t9
/* 0BFC */ swc1   $f10, 0x84($sp)
/* 0C00 */ lw     $gp, 0x18($sp)
/* 0C04 */ mtc1   $v0, $f16
/* 0C08 */ addiu  $t2, $zero, 0x64
/* 0C0C */ lw     $at, GOT_ro($gp)
/* 0C10 */ cvt.s.w $f18, $f16
/* 0C14 */ addiu  $t3, $zero, 0x7D
/* 0C18 */ lwc1   $f4, %lo(ro_160)($at)
/* 0C1C */ lw     $at, GOT_ro($gp)
/* 0C20 */ addiu  $t4, $zero, 0x10
/* 0C24 */ lui    $v1, 0x8008
/* 0C28 */ mul.s  $f6, $f18, $f4
/* 0C2C */ lwc1   $f8, %lo(ro_164)($at)
/* 0C30 */ addiu  $t5, $zero, 0xDE
/* 0C34 */ sw     $t2, 0x54($sp)
/* 0C38 */ sb     $t3, 0xAC($sp)
/* 0C3C */ sb     $t4, 0xAD($sp)
/* 0C40 */ ori    $v1, $v1, 0x112
/* 0C44 */ swc1   $f6, 0x74($sp)
/* 0C48 */ sh     $t5, 0x8E($sp)
/* 0C4C */ b      .L30AC
/* 0C50 */ swc1   $f8, 0x88($sp)
.LC54:
/* 0C54 */ lw     $t9, GOT_func_800155C4($gp)
/* 0C58 */ addiu  $a0, $zero, -0x3A
/* 0C5C */ addiu  $a1, $zero, 0x3A
/* 0C60 */ jalr   $t9
/* 0C64 */ nop
/* 0C68 */ lw     $gp, 0x18($sp)
/* 0C6C */ mtc1   $v0, $f10
/* 0C70 */ or     $a0, $zero, $zero
/* 0C74 */ lw     $at, GOT_ro($gp)
/* 0C78 */ cvt.s.w $f16, $f10
/* 0C7C */ lw     $t9, GOT_func_800155C4($gp)
/* 0C80 */ lwc1   $f18, %lo(ro_168)($at)
/* 0C84 */ addiu  $a1, $zero, 0x78
/* 0C88 */ mul.s  $f12, $f16, $f18
/* 0C8C */ jalr   $t9
/* 0C90 */ swc1   $f12, 0x70($sp)
/* 0C94 */ lw     $gp, 0x18($sp)
/* 0C98 */ mtc1   $v0, $f4
/* 0C9C */ addiu  $a0, $zero, -0x3A
/* 0CA0 */ lw     $at, GOT_ro($gp)
/* 0CA4 */ cvt.s.w $f6, $f4
/* 0CA8 */ lw     $t9, GOT_func_800155C4($gp)
/* 0CAC */ lwc1   $f8, %lo(ro_16C)($at)
/* 0CB0 */ addiu  $a1, $zero, 0x3A
/* 0CB4 */ mul.s  $f10, $f6, $f8
/* 0CB8 */ jalr   $t9
/* 0CBC */ swc1   $f10, 0x74($sp)
/* 0CC0 */ lw     $gp, 0x18($sp)
/* 0CC4 */ mtc1   $v0, $f16
/* 0CC8 */ addiu  $a0, $zero, -0x5
/* 0CCC */ lw     $at, GOT_ro($gp)
/* 0CD0 */ cvt.s.w $f18, $f16
/* 0CD4 */ lw     $t9, GOT_func_800155C4($gp)
/* 0CD8 */ lwc1   $f4, %lo(ro_170)($at)
/* 0CDC */ addiu  $a1, $zero, 0x5
/* 0CE0 */ mul.s  $f6, $f18, $f4
/* 0CE4 */ jalr   $t9
/* 0CE8 */ swc1   $f6, 0x78($sp)
/* 0CEC */ mtc1   $v0, $f8
/* 0CF0 */ lw     $gp, 0x18($sp)
/* 0CF4 */ or     $a0, $zero, $zero
/* 0CF8 */ cvt.s.w $f10, $f8
/* 0CFC */ lw     $t9, GOT_func_800155C4($gp)
/* 0D00 */ addiu  $a1, $zero, 0x50
/* 0D04 */ jalr   $t9
/* 0D08 */ swc1   $f10, 0x7C($sp)
/* 0D0C */ mtc1   $v0, $f16
/* 0D10 */ lw     $gp, 0x18($sp)
/* 0D14 */ addiu  $a0, $zero, -0x5
/* 0D18 */ cvt.s.w $f18, $f16
/* 0D1C */ lw     $t9, GOT_func_800155C4($gp)
/* 0D20 */ addiu  $a1, $zero, 0x5
/* 0D24 */ jalr   $t9
/* 0D28 */ swc1   $f18, 0x80($sp)
/* 0D2C */ lw     $gp, 0x18($sp)
/* 0D30 */ mtc1   $v0, $f4
/* 0D34 */ addiu  $t6, $zero, 0x96
/* 0D38 */ lw     $at, GOT_ro($gp)
/* 0D3C */ cvt.s.w $f6, $f4
/* 0D40 */ addiu  $t7, $zero, 0x7D
/* 0D44 */ lwc1   $f8, %lo(ro_174)($at)
/* 0D48 */ addiu  $t8, $zero, 0x10
/* 0D4C */ lui    $v1, 0x8048
/* 0D50 */ addiu  $t9, $zero, 0x8
/* 0D54 */ addiu  $t0, $zero, 0xDE
/* 0D58 */ swc1   $f6, 0x84($sp)
/* 0D5C */ sw     $t6, 0x54($sp)
/* 0D60 */ sb     $t7, 0xAC($sp)
/* 0D64 */ sb     $t8, 0xAD($sp)
/* 0D68 */ ori    $v1, $v1, 0x110
/* 0D6C */ sw     $t9, 0x94($sp)
/* 0D70 */ sh     $t0, 0x8E($sp)
/* 0D74 */ b      .L30AC
/* 0D78 */ swc1   $f8, 0x88($sp)
.LD7C:
/* 0D7C */ lw     $at, GOT_ro($gp)
/* 0D80 */ addiu  $t1, $zero, 0x14
/* 0D84 */ addiu  $t2, $zero, 0x9B
/* 0D88 */ lwc1   $f10, %lo(ro_178)($at)
/* 0D8C */ addiu  $t3, $zero, 0x10
/* 0D90 */ lui    $v1, 0x8048
/* 0D94 */ addiu  $t4, $zero, 0xDE
/* 0D98 */ sw     $t1, 0x54($sp)
/* 0D9C */ sb     $t2, 0xAC($sp)
/* 0DA0 */ sb     $t3, 0xAD($sp)
/* 0DA4 */ ori    $v1, $v1, 0x214
/* 0DA8 */ sh     $t4, 0x8E($sp)
/* 0DAC */ b      .L30AC
/* 0DB0 */ swc1   $f10, 0x88($sp)
.LDB4:
/* 0DB4 */ lw     $t9, GOT_func_800155C4($gp)
/* 0DB8 */ addiu  $a0, $zero, -0x1E
/* 0DBC */ addiu  $a1, $zero, 0x1E
/* 0DC0 */ jalr   $t9
/* 0DC4 */ nop
/* 0DC8 */ lw     $gp, 0x18($sp)
/* 0DCC */ mtc1   $v0, $f16
/* 0DD0 */ addiu  $a0, $zero, -0x1E
/* 0DD4 */ lw     $at, GOT_ro($gp)
/* 0DD8 */ cvt.s.w $f18, $f16
/* 0DDC */ lw     $t9, GOT_func_800155C4($gp)
/* 0DE0 */ lwc1   $f4, %lo(ro_17C)($at)
/* 0DE4 */ addiu  $a1, $zero, 0x1E
/* 0DE8 */ mul.s  $f6, $f18, $f4
/* 0DEC */ jalr   $t9
/* 0DF0 */ swc1   $f6, 0x7C($sp)
/* 0DF4 */ lw     $gp, 0x18($sp)
/* 0DF8 */ mtc1   $v0, $f8
/* 0DFC */ addiu  $a0, $zero, -0xF
/* 0E00 */ lw     $at, GOT_ro($gp)
/* 0E04 */ cvt.s.w $f10, $f8
/* 0E08 */ lw     $t9, GOT_func_800155C4($gp)
/* 0E0C */ lwc1   $f16, %lo(ro_180)($at)
/* 0E10 */ addiu  $a1, $zero, 0xF
/* 0E14 */ mul.s  $f18, $f10, $f16
/* 0E18 */ jalr   $t9
/* 0E1C */ swc1   $f18, 0x84($sp)
/* 0E20 */ lw     $gp, 0x18($sp)
/* 0E24 */ mtc1   $v0, $f4
/* 0E28 */ addiu  $a0, $zero, 0xF
/* 0E2C */ lw     $at, GOT_ro($gp)
/* 0E30 */ cvt.s.w $f6, $f4
/* 0E34 */ lw     $t9, GOT_func_800155C4($gp)
/* 0E38 */ lwc1   $f8, %lo(ro_184)($at)
/* 0E3C */ addiu  $a1, $zero, 0x23
/* 0E40 */ mul.s  $f12, $f6, $f8
/* 0E44 */ jalr   $t9
/* 0E48 */ swc1   $f12, 0x70($sp)
/* 0E4C */ lw     $gp, 0x18($sp)
/* 0E50 */ mtc1   $v0, $f10
/* 0E54 */ addiu  $a0, $zero, -0xF
/* 0E58 */ lw     $at, GOT_ro($gp)
/* 0E5C */ cvt.s.w $f16, $f10
/* 0E60 */ lw     $t9, GOT_func_800155C4($gp)
/* 0E64 */ lwc1   $f18, %lo(ro_188)($at)
/* 0E68 */ addiu  $a1, $zero, 0xF
/* 0E6C */ mul.s  $f4, $f16, $f18
/* 0E70 */ jalr   $t9
/* 0E74 */ swc1   $f4, 0x74($sp)
/* 0E78 */ lw     $gp, 0x18($sp)
/* 0E7C */ mtc1   $v0, $f6
/* 0E80 */ addiu  $t5, $zero, 0x78
/* 0E84 */ lw     $at, GOT_ro($gp)
/* 0E88 */ cvt.s.w $f8, $f6
/* 0E8C */ sw     $t5, 0x54($sp)
/* 0E90 */ lwc1   $f10, %lo(ro_18C)($at)
/* 0E94 */ lw     $at, GOT_ro($gp)
/* 0E98 */ addiu  $t6, $zero, 0xFF
/* 0E9C */ addiu  $t7, $zero, 0x10
/* 0EA0 */ mul.s  $f16, $f8, $f10
/* 0EA4 */ lwc1   $f18, %lo(ro_190)($at)
/* 0EA8 */ ori    $t8, $zero, 0xFFFF
/* 0EAC */ ori    $t9, $zero, 0xFFFF
/* 0EB0 */ ori    $t0, $zero, 0x8ACF
/* 0EB4 */ ori    $t1, $zero, 0xAFC8
/* 0EB8 */ addiu  $t2, $zero, 0x3A98
/* 0EBC */ addiu  $t3, $zero, 0x5DC
/* 0EC0 */ lui    $v1, 0x8108
/* 0EC4 */ addiu  $t4, $zero, 0x24
/* 0EC8 */ addiu  $t5, $zero, 0x1DD
/* 0ECC */ swc1   $f16, 0x78($sp)
/* 0ED0 */ sb     $t6, 0xAC($sp)
/* 0ED4 */ sb     $t7, 0xAD($sp)
/* 0ED8 */ sh     $t8, 0xA4($sp)
/* 0EDC */ sh     $t9, 0xA6($sp)
/* 0EE0 */ sh     $t0, 0xA8($sp)
/* 0EE4 */ sw     $t1, 0x98($sp)
/* 0EE8 */ sw     $t2, 0x9C($sp)
/* 0EEC */ sw     $t3, 0xA0($sp)
/* 0EF0 */ ori    $v1, $v1, 0x200
/* 0EF4 */ sw     $t4, 0x94($sp)
/* 0EF8 */ sh     $t5, 0x8E($sp)
/* 0EFC */ b      .L30AC
/* 0F00 */ swc1   $f18, 0x88($sp)
.LF04:
/* 0F04 */ lw     $t9, GOT_func_800155C4($gp)
/* 0F08 */ addiu  $a0, $zero, -0x1E
/* 0F0C */ addiu  $a1, $zero, 0x1E
/* 0F10 */ jalr   $t9
/* 0F14 */ nop
/* 0F18 */ lw     $gp, 0x18($sp)
/* 0F1C */ mtc1   $v0, $f4
/* 0F20 */ addiu  $a0, $zero, -0x1E
/* 0F24 */ lw     $at, GOT_ro($gp)
/* 0F28 */ cvt.s.w $f6, $f4
/* 0F2C */ lw     $t9, GOT_func_800155C4($gp)
/* 0F30 */ lwc1   $f8, %lo(ro_194)($at)
/* 0F34 */ addiu  $a1, $zero, 0x1E
/* 0F38 */ mul.s  $f10, $f6, $f8
/* 0F3C */ jalr   $t9
/* 0F40 */ swc1   $f10, 0x7C($sp)
/* 0F44 */ lw     $gp, 0x18($sp)
/* 0F48 */ mtc1   $v0, $f16
/* 0F4C */ addiu  $a0, $zero, -0xF
/* 0F50 */ lw     $at, GOT_ro($gp)
/* 0F54 */ cvt.s.w $f18, $f16
/* 0F58 */ lw     $t9, GOT_func_800155C4($gp)
/* 0F5C */ lwc1   $f4, %lo(ro_198)($at)
/* 0F60 */ addiu  $a1, $zero, 0xF
/* 0F64 */ mul.s  $f6, $f18, $f4
/* 0F68 */ jalr   $t9
/* 0F6C */ swc1   $f6, 0x84($sp)
/* 0F70 */ lw     $gp, 0x18($sp)
/* 0F74 */ mtc1   $v0, $f8
/* 0F78 */ addiu  $a0, $zero, 0xF
/* 0F7C */ lw     $at, GOT_ro($gp)
/* 0F80 */ cvt.s.w $f10, $f8
/* 0F84 */ lw     $t9, GOT_func_800155C4($gp)
/* 0F88 */ lwc1   $f16, %lo(ro_19C)($at)
/* 0F8C */ addiu  $a1, $zero, 0x23
/* 0F90 */ mul.s  $f12, $f10, $f16
/* 0F94 */ jalr   $t9
/* 0F98 */ swc1   $f12, 0x70($sp)
/* 0F9C */ lw     $gp, 0x18($sp)
/* 0FA0 */ mtc1   $v0, $f18
/* 0FA4 */ addiu  $a0, $zero, -0xF
/* 0FA8 */ lw     $at, GOT_ro($gp)
/* 0FAC */ cvt.s.w $f4, $f18
/* 0FB0 */ lw     $t9, GOT_func_800155C4($gp)
/* 0FB4 */ lwc1   $f6, %lo(ro_1A0)($at)
/* 0FB8 */ addiu  $a1, $zero, 0xF
/* 0FBC */ mul.s  $f8, $f4, $f6
/* 0FC0 */ jalr   $t9
/* 0FC4 */ swc1   $f8, 0x74($sp)
/* 0FC8 */ lw     $gp, 0x18($sp)
/* 0FCC */ mtc1   $v0, $f10
/* 0FD0 */ addiu  $t6, $zero, 0x50
/* 0FD4 */ lw     $at, GOT_ro($gp)
/* 0FD8 */ cvt.s.w $f16, $f10
/* 0FDC */ addiu  $t7, $zero, 0xFF
/* 0FE0 */ lwc1   $f18, %lo(ro_1A4)($at)
/* 0FE4 */ lw     $at, GOT_ro($gp)
/* 0FE8 */ addiu  $t8, $zero, 0x10
/* 0FEC */ ori    $t9, $zero, 0xF82F
/* 0FF0 */ mul.s  $f4, $f16, $f18
/* 0FF4 */ lwc1   $f6, %lo(ro_1A8)($at)
/* 0FF8 */ ori    $t0, $zero, 0xF447
/* 0FFC */ ori    $t1, $zero, 0xFFFF
/* 1000 */ ori    $t2, $zero, 0xA7F8
/* 1004 */ lui    $v1, 0x8008
/* 1008 */ addiu  $t3, $zero, 0x24
/* 100C */ addiu  $t4, $zero, 0x1DE
/* 1010 */ swc1   $f4, 0x78($sp)
/* 1014 */ sw     $t6, 0x54($sp)
/* 1018 */ sb     $t7, 0xAC($sp)
/* 101C */ sb     $t8, 0xAD($sp)
/* 1020 */ sh     $t9, 0xA4($sp)
/* 1024 */ sh     $t0, 0xA6($sp)
/* 1028 */ sh     $t1, 0xA8($sp)
/* 102C */ sw     $t2, 0x98($sp)
/* 1030 */ sw     $zero, 0x9C($sp)
/* 1034 */ sw     $zero, 0xA0($sp)
/* 1038 */ ori    $v1, $v1, 0x610
/* 103C */ sw     $t3, 0x94($sp)
/* 1040 */ sh     $t4, 0x8E($sp)
/* 1044 */ b      .L30AC
/* 1048 */ swc1   $f6, 0x88($sp)
.L104C:
/* 104C */ lw     $t9, GOT_func_800155C4($gp)
/* 1050 */ or     $a0, $zero, $zero
/* 1054 */ addiu  $a1, $zero, 0x3C
/* 1058 */ jalr   $t9
/* 105C */ nop
/* 1060 */ lw     $gp, 0x18($sp)
/* 1064 */ mtc1   $v0, $f8
/* 1068 */ addiu  $t5, $zero, 0x1E
/* 106C */ lw     $at, GOT_ro($gp)
/* 1070 */ cvt.s.w $f10, $f8
/* 1074 */ addiu  $t6, $zero, 0xFF
/* 1078 */ lwc1   $f16, %lo(ro_1AC)($at)
/* 107C */ lw     $at, GOT_ro($gp)
/* 1080 */ lui    $v1, 0x810
/* 1084 */ addiu  $t7, $zero, 0x91
/* 1088 */ mul.s  $f18, $f10, $f16
/* 108C */ lwc1   $f4, %lo(ro_1B0)($at)
/* 1090 */ sw     $t5, 0x54($sp)
/* 1094 */ sb     $t6, 0xAC($sp)
/* 1098 */ ori    $v1, $v1, 0x200
/* 109C */ sh     $t7, 0x8E($sp)
/* 10A0 */ swc1   $f4, 0x88($sp)
/* 10A4 */ b      .L30AC
/* 10A8 */ swc1   $f18, 0x80($sp)
.L10AC:
/* 10AC */ lw     $t9, GOT_func_800155C4($gp)
/* 10B0 */ or     $a0, $zero, $zero
/* 10B4 */ addiu  $a1, $zero, 0x32
/* 10B8 */ jalr   $t9
/* 10BC */ nop
/* 10C0 */ lw     $gp, 0x18($sp)
/* 10C4 */ mtc1   $v0, $f6
/* 10C8 */ sw     $zero, 0x54($sp)
/* 10CC */ lw     $at, GOT_ro($gp)
/* 10D0 */ cvt.s.w $f8, $f6
/* 10D4 */ lw     $t9, GOT_func_800155C4($gp)
/* 10D8 */ lwc1   $f10, %lo(ro_1B4)($at)
/* 10DC */ lw     $at, GOT_ro($gp)
/* 10E0 */ or     $a0, $zero, $zero
/* 10E4 */ addiu  $a1, $zero, 0x37
/* 10E8 */ mul.s  $f16, $f8, $f10
/* 10EC */ lwc1   $f18, %lo(ro_1B8)($at)
/* 10F0 */ add.s  $f4, $f16, $f18
/* 10F4 */ jalr   $t9
/* 10F8 */ swc1   $f4, 0x88($sp)
/* 10FC */ lw     $gp, 0x18($sp)
/* 1100 */ addiu  $t8, $v0, 0xC8
/* 1104 */ sb     $t8, 0xAC($sp)
/* 1108 */ lw     $t9, GOT_func_800155C4($gp)
/* 110C */ sb     $zero, 0xAD($sp)
/* 1110 */ or     $a0, $zero, $zero
/* 1114 */ jalr   $t9
/* 1118 */ addiu  $a1, $zero, 0x2
/* 111C */ addiu  $t9, $v0, 0x156
/* 1120 */ lui    $v1, 0x8
/* 1124 */ addiu  $t0, $zero, 0x2
/* 1128 */ sh     $t9, 0x8E($sp)
/* 112C */ lw     $gp, 0x18($sp)
/* 1130 */ ori    $v1, $v1, 0x11
/* 1134 */ b      .L30AC
/* 1138 */ sw     $t0, 0x94($sp)
.L113C:
/* 113C */ lw     $t9, GOT_func_800155C4($gp)
/* 1140 */ or     $a0, $zero, $zero
/* 1144 */ addiu  $a1, $zero, 0x32
/* 1148 */ jalr   $t9
/* 114C */ nop
/* 1150 */ lw     $gp, 0x18($sp)
/* 1154 */ mtc1   $v0, $f6
/* 1158 */ addiu  $t1, $zero, 0xC
/* 115C */ lw     $at, GOT_ro($gp)
/* 1160 */ cvt.s.w $f8, $f6
/* 1164 */ addiu  $t2, $zero, 0x37
/* 1168 */ lwc1   $f10, %lo(ro_1BC)($at)
/* 116C */ lw     $at, GOT_ro($gp)
/* 1170 */ addiu  $t3, $zero, 0x153
/* 1174 */ lui    $v1, 0x18
/* 1178 */ mul.s  $f16, $f8, $f10
/* 117C */ lwc1   $f18, %lo(ro_1C0)($at)
/* 1180 */ addiu  $t4, $zero, 0x2
/* 1184 */ sw     $t1, 0x54($sp)
/* 1188 */ sb     $t2, 0xAC($sp)
/* 118C */ sb     $zero, 0xAD($sp)
/* 1190 */ sh     $t3, 0x8E($sp)
/* 1194 */ add.s  $f4, $f16, $f18
/* 1198 */ ori    $v1, $v1, 0x11
/* 119C */ sw     $t4, 0x94($sp)
/* 11A0 */ b      .L30AC
/* 11A4 */ swc1   $f4, 0x88($sp)
.L11A8:
/* 11A8 */ lw     $t9, GOT_func_800155C4($gp)
/* 11AC */ or     $a0, $zero, $zero
/* 11B0 */ addiu  $a1, $zero, 0x32
/* 11B4 */ jalr   $t9
/* 11B8 */ nop
/* 11BC */ lw     $gp, 0x18($sp)
/* 11C0 */ mtc1   $v0, $f6
/* 11C4 */ addiu  $t5, $zero, 0x9B
/* 11C8 */ lw     $at, GOT_ro($gp)
/* 11CC */ cvt.s.w $f8, $f6
/* 11D0 */ addiu  $t6, $zero, 0x153
/* 11D4 */ lwc1   $f10, %lo(ro_1C4)($at)
/* 11D8 */ lw     $at, GOT_ro($gp)
/* 11DC */ lui    $v1, 0x8
/* 11E0 */ addiu  $t7, $zero, 0x2
/* 11E4 */ mul.s  $f16, $f8, $f10
/* 11E8 */ lwc1   $f18, %lo(ro_1C8)($at)
/* 11EC */ sw     $zero, 0x54($sp)
/* 11F0 */ sb     $t5, 0xAC($sp)
/* 11F4 */ sb     $zero, 0xAD($sp)
/* 11F8 */ sh     $t6, 0x8E($sp)
/* 11FC */ ori    $v1, $v1, 0x11
/* 1200 */ add.s  $f4, $f16, $f18
/* 1204 */ sw     $t7, 0x94($sp)
/* 1208 */ b      .L30AC
/* 120C */ swc1   $f4, 0x88($sp)
.L1210:
/* 1210 */ lw     $at, GOT_ro($gp)
/* 1214 */ addiu  $t9, $zero, 0x9B
/* 1218 */ sb     $t9, 0xAC($sp)
/* 121C */ lw     $t9, GOT_func_800155C4($gp)
/* 1220 */ lwc1   $f6, %lo(ro_1CC)($at)
/* 1224 */ addiu  $t8, $zero, 0x2
/* 1228 */ sw     $t8, 0x54($sp)
/* 122C */ sb     $zero, 0xAD($sp)
/* 1230 */ or     $a0, $zero, $zero
/* 1234 */ addiu  $a1, $zero, 0x2
/* 1238 */ jalr   $t9
/* 123C */ swc1   $f6, 0x88($sp)
/* 1240 */ addiu  $t0, $v0, 0x156
/* 1244 */ lui    $v1, 0x48
/* 1248 */ sh     $t0, 0x8E($sp)
/* 124C */ lw     $gp, 0x18($sp)
/* 1250 */ b      .L30AC
/* 1254 */ ori    $v1, $v1, 0x1
.L1258:
/* 1258 */ lw     $at, GOT_ro($gp)
/* 125C */ addiu  $t1, $zero, 0xF
/* 1260 */ addiu  $t2, $zero, 0x9B
/* 1264 */ lwc1   $f8, %lo(ro_1D0)($at)
/* 1268 */ addiu  $t3, $zero, 0x153
/* 126C */ lui    $v1, 0x18
/* 1270 */ sw     $t1, 0x54($sp)
/* 1274 */ sb     $t2, 0xAC($sp)
/* 1278 */ sb     $zero, 0xAD($sp)
/* 127C */ sh     $t3, 0x8E($sp)
/* 1280 */ ori    $v1, $v1, 0x201
/* 1284 */ b      .L30AC
/* 1288 */ swc1   $f8, 0x88($sp)
.L128C:
/* 128C */ lw     $at, GOT_ro($gp)
/* 1290 */ addiu  $t4, $zero, 0xF
/* 1294 */ addiu  $t5, $zero, 0xFF
/* 1298 */ lwc1   $f10, %lo(ro_1D4)($at)
/* 129C */ addiu  $t6, $zero, 0x32
/* 12A0 */ lui    $v1, 0x48
/* 12A4 */ sw     $t4, 0x54($sp)
/* 12A8 */ sb     $t5, 0xAC($sp)
/* 12AC */ sh     $t6, 0x8E($sp)
/* 12B0 */ ori    $v1, $v1, 0x100
/* 12B4 */ b      .L30AC
/* 12B8 */ swc1   $f10, 0x88($sp)
.L12BC:
/* 12BC */ lw     $at, GOT_ro($gp)
/* 12C0 */ addiu  $t7, $zero, 0xA5
/* 12C4 */ addiu  $t8, $zero, 0x37
/* 12C8 */ lwc1   $f16, %lo(ro_1D8)($at)
/* 12CC */ addiu  $t9, $zero, 0xDB
/* 12D0 */ lui    $v1, 0x8
/* 12D4 */ lui    $t0, 0x40
/* 12D8 */ sw     $t7, 0x54($sp)
/* 12DC */ sb     $t8, 0xAC($sp)
/* 12E0 */ sh     $t9, 0x8E($sp)
/* 12E4 */ ori    $v1, $v1, 0x10
/* 12E8 */ sw     $t0, 0x94($sp)
/* 12EC */ b      .L30AC
/* 12F0 */ swc1   $f16, 0x88($sp)
.L12F4:
/* 12F4 */ lw     $at, GOT_ro($gp)
/* 12F8 */ addiu  $t1, $zero, 0x37
/* 12FC */ addiu  $t2, $zero, 0xF
/* 1300 */ lwc1   $f18, %lo(ro_1DC)($at)
/* 1304 */ addiu  $t3, $zero, 0x10
/* 1308 */ addiu  $t4, $zero, 0xDB
/* 130C */ lui    $v1, 0x48
/* 1310 */ sb     $t1, 0xAC($sp)
/* 1314 */ sw     $t2, 0x54($sp)
/* 1318 */ sb     $t3, 0xAD($sp)
/* 131C */ sh     $t4, 0x8E($sp)
/* 1320 */ ori    $v1, $v1, 0x100
/* 1324 */ b      .L30AC
/* 1328 */ swc1   $f18, 0x88($sp)
.L132C:
/* 132C */ lw     $at, GOT_ro($gp)
/* 1330 */ addiu  $t5, $zero, 0xF
/* 1334 */ addiu  $t6, $zero, 0xFF
/* 1338 */ lwc1   $f4, %lo(ro_1E0)($at)
/* 133C */ addiu  $t7, $zero, 0x64
/* 1340 */ lui    $v1, 0x48
/* 1344 */ sw     $t5, 0x54($sp)
/* 1348 */ sb     $t6, 0xAC($sp)
/* 134C */ sh     $t7, 0x8E($sp)
/* 1350 */ ori    $v1, $v1, 0x100
/* 1354 */ b      .L30AC
/* 1358 */ swc1   $f4, 0x88($sp)
.L135C:
/* 135C */ lw     $at, GOT_ro($gp)
/* 1360 */ addiu  $t8, $zero, 0xA5
/* 1364 */ addiu  $t9, $zero, 0x37
/* 1368 */ lwc1   $f6, %lo(ro_1E4)($at)
/* 136C */ addiu  $t0, $zero, 0x167
/* 1370 */ lui    $v1, 0x8
/* 1374 */ lui    $t1, 0x40
/* 1378 */ sw     $t8, 0x54($sp)
/* 137C */ sb     $t9, 0xAC($sp)
/* 1380 */ sh     $t0, 0x8E($sp)
/* 1384 */ ori    $v1, $v1, 0x10
/* 1388 */ sw     $t1, 0x94($sp)
/* 138C */ b      .L30AC
/* 1390 */ swc1   $f6, 0x88($sp)
.L1394:
/* 1394 */ lw     $at, GOT_ro($gp)
/* 1398 */ addiu  $t2, $zero, 0x37
/* 139C */ addiu  $t3, $zero, 0xF
/* 13A0 */ lwc1   $f8, %lo(ro_1E8)($at)
/* 13A4 */ addiu  $t4, $zero, 0x10
/* 13A8 */ addiu  $t5, $zero, 0x64
/* 13AC */ lui    $v1, 0x48
/* 13B0 */ sb     $t2, 0xAC($sp)
/* 13B4 */ sw     $t3, 0x54($sp)
/* 13B8 */ sb     $t4, 0xAD($sp)
/* 13BC */ sh     $t5, 0x8E($sp)
/* 13C0 */ ori    $v1, $v1, 0x100
/* 13C4 */ b      .L30AC
/* 13C8 */ swc1   $f8, 0x88($sp)
.L13CC:
/* 13CC */ lw     $t9, GOT_func_800155C4($gp)
/* 13D0 */ addiu  $a0, $zero, -0x14
/* 13D4 */ addiu  $a1, $zero, 0x14
/* 13D8 */ jalr   $t9
/* 13DC */ nop
/* 13E0 */ lw     $gp, 0x18($sp)
/* 13E4 */ mtc1   $v0, $f10
/* 13E8 */ addiu  $a0, $zero, -0xA
/* 13EC */ lw     $at, GOT_ro($gp)
/* 13F0 */ cvt.s.w $f16, $f10
/* 13F4 */ lw     $t9, GOT_func_800155C4($gp)
/* 13F8 */ lwc1   $f18, %lo(ro_1EC)($at)
/* 13FC */ addiu  $a1, $zero, 0xA
/* 1400 */ mul.s  $f4, $f16, $f18
/* 1404 */ jalr   $t9
/* 1408 */ swc1   $f4, 0x7C($sp)
/* 140C */ lw     $gp, 0x18($sp)
/* 1410 */ mtc1   $v0, $f6
/* 1414 */ addiu  $a0, $zero, 0xA
/* 1418 */ lw     $at, GOT_ro($gp)
/* 141C */ cvt.s.w $f8, $f6
/* 1420 */ lw     $t9, GOT_func_800155C4($gp)
/* 1424 */ lwc1   $f10, %lo(ro_1F0)($at)
/* 1428 */ addiu  $a1, $zero, 0x14
/* 142C */ mul.s  $f16, $f8, $f10
/* 1430 */ jalr   $t9
/* 1434 */ swc1   $f16, 0x80($sp)
/* 1438 */ lw     $gp, 0x18($sp)
/* 143C */ mtc1   $v0, $f18
/* 1440 */ addiu  $a0, $zero, -0x14
/* 1444 */ lw     $at, GOT_ro($gp)
/* 1448 */ cvt.s.w $f4, $f18
/* 144C */ lw     $t9, GOT_func_800155C4($gp)
/* 1450 */ lwc1   $f6, %lo(ro_1F4)($at)
/* 1454 */ addiu  $a1, $zero, 0x14
/* 1458 */ mul.s  $f12, $f4, $f6
/* 145C */ jalr   $t9
/* 1460 */ swc1   $f12, 0x70($sp)
/* 1464 */ lw     $gp, 0x18($sp)
/* 1468 */ mtc1   $v0, $f8
/* 146C */ addiu  $a0, $zero, 0xA
/* 1470 */ lw     $at, GOT_ro($gp)
/* 1474 */ cvt.s.w $f10, $f8
/* 1478 */ lw     $t9, GOT_func_800155C4($gp)
/* 147C */ lwc1   $f16, %lo(ro_1F8)($at)
/* 1480 */ addiu  $a1, $zero, 0x14
/* 1484 */ mul.s  $f18, $f10, $f16
/* 1488 */ jalr   $t9
/* 148C */ swc1   $f18, 0x78($sp)
/* 1490 */ lw     $gp, 0x18($sp)
/* 1494 */ mtc1   $v0, $f4
/* 1498 */ addiu  $a0, $zero, 0x28
/* 149C */ lw     $at, GOT_ro($gp)
/* 14A0 */ cvt.s.w $f6, $f4
/* 14A4 */ lw     $t9, GOT_func_800155C4($gp)
/* 14A8 */ lwc1   $f8, %lo(ro_1FC)($at)
/* 14AC */ lw     $at, GOT_ro($gp)
/* 14B0 */ addiu  $a1, $zero, 0x50
/* 14B4 */ mul.s  $f10, $f6, $f8
/* 14B8 */ lwc1   $f16, %lo(ro_200)($at)
/* 14BC */ swc1   $f16, 0x88($sp)
/* 14C0 */ jalr   $t9
/* 14C4 */ swc1   $f10, 0x74($sp)
/* 14C8 */ addiu  $t6, $zero, 0xFF
/* 14CC */ addiu  $t7, $zero, 0x1A2
/* 14D0 */ lui    $v1, 0x200
/* 14D4 */ addiu  $t8, $zero, 0x200
/* 14D8 */ addiu  $t9, $zero, 0x7B
/* 14DC */ lw     $gp, 0x18($sp)
/* 14E0 */ sw     $v0, 0x54($sp)
/* 14E4 */ sb     $t6, 0xAC($sp)
/* 14E8 */ sw     $t7, 0x50($sp)
/* 14EC */ ori    $v1, $v1, 0x104
/* 14F0 */ sw     $t8, 0x94($sp)
/* 14F4 */ b      .L30AC
/* 14F8 */ sh     $t9, 0x8E($sp)
.L14FC:
/* 14FC */ lw     $at, GOT_ro($gp)
/* 1500 */ addiu  $t0, $zero, 0x3C
/* 1504 */ addiu  $t1, $zero, 0xFF
/* 1508 */ lwc1   $f18, %lo(ro_204)($at)
/* 150C */ lui    $v1, 0x200
/* 1510 */ addiu  $t2, $zero, 0x200
/* 1514 */ addiu  $t3, $zero, 0x7B
/* 1518 */ sw     $t0, 0x54($sp)
/* 151C */ sb     $t1, 0xAC($sp)
/* 1520 */ ori    $v1, $v1, 0x104
/* 1524 */ sw     $t2, 0x94($sp)
/* 1528 */ sh     $t3, 0x8E($sp)
/* 152C */ b      .L30AC
/* 1530 */ swc1   $f18, 0x88($sp)
.L1534:
/* 1534 */ lw     $t9, GOT_func_800155C4($gp)
/* 1538 */ addiu  $a0, $zero, -0x14
/* 153C */ addiu  $a1, $zero, 0x14
/* 1540 */ jalr   $t9
/* 1544 */ nop
/* 1548 */ lw     $gp, 0x18($sp)
/* 154C */ mtc1   $v0, $f4
/* 1550 */ addiu  $a0, $zero, -0x14
/* 1554 */ lw     $at, GOT_ro($gp)
/* 1558 */ cvt.s.w $f6, $f4
/* 155C */ lw     $t9, GOT_func_800155C4($gp)
/* 1560 */ lwc1   $f8, %lo(ro_208)($at)
/* 1564 */ addiu  $a1, $zero, 0x14
/* 1568 */ mul.s  $f10, $f6, $f8
/* 156C */ jalr   $t9
/* 1570 */ swc1   $f10, 0x7C($sp)
/* 1574 */ lw     $gp, 0x18($sp)
/* 1578 */ mtc1   $v0, $f16
/* 157C */ or     $a0, $zero, $zero
/* 1580 */ lw     $at, GOT_ro($gp)
/* 1584 */ cvt.s.w $f18, $f16
/* 1588 */ lw     $t9, GOT_func_800155C4($gp)
/* 158C */ lwc1   $f4, %lo(ro_20C)($at)
/* 1590 */ addiu  $a1, $zero, 0x1E
/* 1594 */ mul.s  $f6, $f18, $f4
/* 1598 */ jalr   $t9
/* 159C */ swc1   $f6, 0x84($sp)
/* 15A0 */ lw     $gp, 0x18($sp)
/* 15A4 */ mtc1   $v0, $f8
/* 15A8 */ addiu  $a0, $zero, 0x1
/* 15AC */ lw     $at, GOT_ro($gp)
/* 15B0 */ cvt.s.w $f10, $f8
/* 15B4 */ lw     $t9, GOT_func_800155C4($gp)
/* 15B8 */ lwc1   $f16, %lo(ro_210)($at)
/* 15BC */ lw     $at, GOT_ro($gp)
/* 15C0 */ addiu  $a1, $zero, 0xA
/* 15C4 */ mul.s  $f18, $f10, $f16
/* 15C8 */ lwc1   $f4, %lo(ro_214)($at)
/* 15CC */ add.s  $f6, $f18, $f4
/* 15D0 */ jalr   $t9
/* 15D4 */ swc1   $f6, 0x74($sp)
/* 15D8 */ lw     $gp, 0x18($sp)
/* 15DC */ mtc1   $v0, $f8
/* 15E0 */ addiu  $a0, $zero, 0x5A
/* 15E4 */ lw     $at, GOT_ro($gp)
/* 15E8 */ cvt.s.w $f10, $f8
/* 15EC */ lw     $t9, GOT_func_800155C4($gp)
/* 15F0 */ lwc1   $f16, %lo(ro_218)($at)
/* 15F4 */ addiu  $a1, $zero, 0x8C
/* 15F8 */ mul.s  $f18, $f10, $f16
/* 15FC */ jalr   $t9
/* 1600 */ swc1   $f18, 0x88($sp)
/* 1604 */ lui    $v1, 0x8050
/* 1608 */ addiu  $t4, $zero, 0x23B
/* 160C */ lw     $gp, 0x18($sp)
/* 1610 */ sw     $v0, 0x54($sp)
/* 1614 */ ori    $v1, $v1, 0x209
/* 1618 */ sb     $zero, 0xAD($sp)
/* 161C */ b      .L30AC
/* 1620 */ sh     $t4, 0x8E($sp)
.L1624:
/* 1624 */ beqz   $a2, .L1654
/* 1628 */ nop
/* 162C */ lwc1   $f4, 0xC($a2)
/* 1630 */ lui    $at, 0x42C8
/* 1634 */ mtc1   $at, $f0
/* 1638 */ swc1   $f4, 0x7C($sp)
/* 163C */ lwc1   $f6, 0x10($a2)
/* 1640 */ add.s  $f8, $f6, $f0
/* 1644 */ swc1   $f8, 0x80($sp)
/* 1648 */ lwc1   $f10, 0x14($a2)
/* 164C */ b      .L16A4
/* 1650 */ swc1   $f10, 0x84($sp)
.L1654:
/* 1654 */ lw     $t9, GOT_func_800155C4($gp)
/* 1658 */ addiu  $a0, $zero, -0xA
/* 165C */ addiu  $a1, $zero, 0xA
/* 1660 */ jalr   $t9
/* 1664 */ nop
/* 1668 */ mtc1   $v0, $f16
/* 166C */ lw     $gp, 0x18($sp)
/* 1670 */ lui    $at, 0x4382
/* 1674 */ cvt.s.w $f18, $f16
/* 1678 */ lw     $t9, GOT_func_800155C4($gp)
/* 167C */ mtc1   $at, $f4
/* 1680 */ addiu  $a0, $zero, -0xA
/* 1684 */ addiu  $a1, $zero, 0xA
/* 1688 */ swc1   $f4, 0x80($sp)
/* 168C */ jalr   $t9
/* 1690 */ swc1   $f18, 0x7C($sp)
/* 1694 */ mtc1   $v0, $f6
/* 1698 */ lw     $gp, 0x18($sp)
/* 169C */ cvt.s.w $f8, $f6
/* 16A0 */ swc1   $f8, 0x84($sp)
.L16A4:
/* 16A4 */ lw     $t9, GOT_func_800155C4($gp)
/* 16A8 */ addiu  $a0, $zero, -0x14
/* 16AC */ addiu  $a1, $zero, 0x14
/* 16B0 */ jalr   $t9
/* 16B4 */ nop
/* 16B8 */ lw     $gp, 0x18($sp)
/* 16BC */ mtc1   $v0, $f10
/* 16C0 */ or     $a0, $zero, $zero
/* 16C4 */ lw     $at, GOT_ro($gp)
/* 16C8 */ cvt.s.w $f16, $f10
/* 16CC */ lw     $t9, GOT_func_800155C4($gp)
/* 16D0 */ lwc1   $f18, %lo(ro_21C)($at)
/* 16D4 */ addiu  $a1, $zero, 0x14
/* 16D8 */ mul.s  $f12, $f16, $f18
/* 16DC */ jalr   $t9
/* 16E0 */ swc1   $f12, 0x70($sp)
/* 16E4 */ lw     $gp, 0x18($sp)
/* 16E8 */ mtc1   $v0, $f4
/* 16EC */ addiu  $a0, $zero, -0x14
/* 16F0 */ lw     $at, GOT_ro($gp)
/* 16F4 */ cvt.s.w $f6, $f4
/* 16F8 */ lw     $t9, GOT_func_800155C4($gp)
/* 16FC */ lwc1   $f8, %lo(ro_220)($at)
/* 1700 */ addiu  $a1, $zero, 0x14
/* 1704 */ mul.s  $f10, $f6, $f8
/* 1708 */ jalr   $t9
/* 170C */ swc1   $f10, 0x74($sp)
/* 1710 */ lw     $gp, 0x18($sp)
/* 1714 */ mtc1   $v0, $f16
/* 1718 */ or     $a0, $zero, $zero
/* 171C */ lw     $at, GOT_ro($gp)
/* 1720 */ cvt.s.w $f18, $f16
/* 1724 */ lw     $t9, GOT_func_800155C4($gp)
/* 1728 */ lwc1   $f4, %lo(ro_224)($at)
/* 172C */ addiu  $a1, $zero, 0xA
/* 1730 */ mul.s  $f6, $f18, $f4
/* 1734 */ jalr   $t9
/* 1738 */ swc1   $f6, 0x78($sp)
/* 173C */ lw     $gp, 0x18($sp)
/* 1740 */ mtc1   $v0, $f8
/* 1744 */ addiu  $a0, $zero, 0xBE
/* 1748 */ lw     $at, GOT_ro($gp)
/* 174C */ cvt.s.w $f10, $f8
/* 1750 */ lw     $t9, GOT_func_800155C4($gp)
/* 1754 */ lwc1   $f16, %lo(ro_228)($at)
/* 1758 */ lw     $at, GOT_ro($gp)
/* 175C */ addiu  $a1, $zero, 0xFA
/* 1760 */ mul.s  $f18, $f10, $f16
/* 1764 */ lwc1   $f4, %lo(ro_22C)($at)
/* 1768 */ add.s  $f6, $f18, $f4
/* 176C */ jalr   $t9
/* 1770 */ swc1   $f6, 0x88($sp)
/* 1774 */ lw     $gp, 0x18($sp)
/* 1778 */ lui    $v1, 0x8148
/* 177C */ addiu  $t5, $zero, 0x9B
/* 1780 */ lw     $t9, GOT_func_800155C4($gp)
/* 1784 */ addiu  $t6, $zero, 0x281
/* 1788 */ ori    $v1, $v1, 0x8000
/* 178C */ sw     $v0, 0x54($sp)
/* 1790 */ sb     $t5, 0xAC($sp)
/* 1794 */ sw     $t6, 0x50($sp)
/* 1798 */ sw     $v1, 0x90($sp)
/* 179C */ or     $a0, $zero, $zero
/* 17A0 */ jalr   $t9
/* 17A4 */ addiu  $a1, $zero, 0x2
/* 17A8 */ addiu  $t7, $v0, 0x208
/* 17AC */ sh     $t7, 0x8E($sp)
/* 17B0 */ lw     $gp, 0x18($sp)
/* 17B4 */ b      .L30AC
/* 17B8 */ lw     $v1, 0x90($sp)
.L17BC:
/* 17BC */ beqz   $a2, .L17F4
/* 17C0 */ nop
/* 17C4 */ lw     $at, GOT_ro($gp)
/* 17C8 */ lwc1   $f0, 0x8($a2)
/* 17CC */ lwc1   $f2, %lo(ro_230)($at)
/* 17D0 */ c.le.s $f0, $f2
/* 17D4 */ nop
/* 17D8 */ bc1fl  .L17EC
/* 17DC */ neg.s  $f8, $f0
/* 17E0 */ swc1   $f2, 0x8($a2)
/* 17E4 */ lwc1   $f0, 0x8($a2)
/* 17E8 */ neg.s  $f8, $f0
.L17EC:
/* 17EC */ b      .L1824
/* 17F0 */ swc1   $f8, 0x74($sp)
.L17F4:
/* 17F4 */ lw     $t9, GOT_func_800155C4($gp)
/* 17F8 */ or     $a0, $zero, $zero
/* 17FC */ addiu  $a1, $zero, 0x14
/* 1800 */ jalr   $t9
/* 1804 */ nop
/* 1808 */ lw     $gp, 0x18($sp)
/* 180C */ mtc1   $v0, $f10
/* 1810 */ lw     $at, GOT_ro($gp)
/* 1814 */ cvt.s.w $f16, $f10
/* 1818 */ lwc1   $f18, %lo(ro_234)($at)
/* 181C */ mul.s  $f4, $f16, $f18
/* 1820 */ swc1   $f4, 0x74($sp)
.L1824:
/* 1824 */ lw     $t9, GOT_func_800155C4($gp)
/* 1828 */ addiu  $a0, $zero, -0x14
/* 182C */ addiu  $a1, $zero, 0x14
/* 1830 */ jalr   $t9
/* 1834 */ nop
/* 1838 */ lw     $gp, 0x18($sp)
/* 183C */ mtc1   $v0, $f6
/* 1840 */ addiu  $a0, $zero, -0x14
/* 1844 */ lw     $at, GOT_ro($gp)
/* 1848 */ cvt.s.w $f8, $f6
/* 184C */ lw     $t9, GOT_func_800155C4($gp)
/* 1850 */ lwc1   $f10, %lo(ro_238)($at)
/* 1854 */ addiu  $a1, $zero, 0x14
/* 1858 */ mul.s  $f12, $f8, $f10
/* 185C */ jalr   $t9
/* 1860 */ swc1   $f12, 0x70($sp)
/* 1864 */ lw     $gp, 0x18($sp)
/* 1868 */ mtc1   $v0, $f16
/* 186C */ addiu  $a0, $zero, 0x2
/* 1870 */ lw     $at, GOT_ro($gp)
/* 1874 */ cvt.s.w $f18, $f16
/* 1878 */ lw     $t9, GOT_func_800155C4($gp)
/* 187C */ lwc1   $f4, %lo(ro_23C)($at)
/* 1880 */ addiu  $a1, $zero, 0xA
/* 1884 */ mul.s  $f6, $f18, $f4
/* 1888 */ jalr   $t9
/* 188C */ swc1   $f6, 0x78($sp)
/* 1890 */ lw     $gp, 0x18($sp)
/* 1894 */ mtc1   $v0, $f8
/* 1898 */ addiu  $a0, $zero, 0x3C
/* 189C */ lw     $at, GOT_ro($gp)
/* 18A0 */ cvt.s.w $f10, $f8
/* 18A4 */ lw     $t9, GOT_func_800155C4($gp)
/* 18A8 */ lwc1   $f16, %lo(ro_240)($at)
/* 18AC */ addiu  $a1, $zero, 0x46
/* 18B0 */ mul.s  $f18, $f10, $f16
/* 18B4 */ jalr   $t9
/* 18B8 */ swc1   $f18, 0x88($sp)
/* 18BC */ addiu  $t8, $zero, 0xFF
/* 18C0 */ lui    $v1, 0x8048
/* 18C4 */ addiu  $t9, $zero, 0x65
/* 18C8 */ lw     $gp, 0x18($sp)
/* 18CC */ sw     $v0, 0x54($sp)
/* 18D0 */ sb     $t8, 0xAC($sp)
/* 18D4 */ ori    $v1, $v1, 0x108
/* 18D8 */ b      .L30AC
/* 18DC */ sh     $t9, 0x8E($sp)
.L18E0:
/* 18E0 */ beqz   $a2, .L1904
/* 18E4 */ nop
/* 18E8 */ lwc1   $f4, 0xC($a2)
/* 18EC */ swc1   $f4, 0x7C($sp)
/* 18F0 */ lwc1   $f6, 0x10($a2)
/* 18F4 */ swc1   $f6, 0x80($sp)
/* 18F8 */ lwc1   $f8, 0x14($a2)
/* 18FC */ b      .L1954
/* 1900 */ swc1   $f8, 0x84($sp)
.L1904:
/* 1904 */ lw     $t9, GOT_func_800155C4($gp)
/* 1908 */ addiu  $a0, $zero, -0xA
/* 190C */ addiu  $a1, $zero, 0xA
/* 1910 */ jalr   $t9
/* 1914 */ nop
/* 1918 */ mtc1   $v0, $f10
/* 191C */ lw     $gp, 0x18($sp)
/* 1920 */ lui    $at, 0x4382
/* 1924 */ cvt.s.w $f16, $f10
/* 1928 */ lw     $t9, GOT_func_800155C4($gp)
/* 192C */ mtc1   $at, $f18
/* 1930 */ addiu  $a0, $zero, -0xA
/* 1934 */ addiu  $a1, $zero, 0xA
/* 1938 */ swc1   $f18, 0x80($sp)
/* 193C */ jalr   $t9
/* 1940 */ swc1   $f16, 0x7C($sp)
/* 1944 */ mtc1   $v0, $f4
/* 1948 */ lw     $gp, 0x18($sp)
/* 194C */ cvt.s.w $f6, $f4
/* 1950 */ swc1   $f6, 0x84($sp)
.L1954:
/* 1954 */ lw     $t9, GOT_func_800155C4($gp)
/* 1958 */ addiu  $a0, $zero, -0x14
/* 195C */ addiu  $a1, $zero, 0x14
/* 1960 */ jalr   $t9
/* 1964 */ nop
/* 1968 */ lw     $gp, 0x18($sp)
/* 196C */ mtc1   $v0, $f8
/* 1970 */ or     $a0, $zero, $zero
/* 1974 */ lw     $at, GOT_ro($gp)
/* 1978 */ cvt.s.w $f10, $f8
/* 197C */ lw     $t9, GOT_func_800155C4($gp)
/* 1980 */ lwc1   $f16, %lo(ro_244)($at)
/* 1984 */ addiu  $a1, $zero, 0x14
/* 1988 */ mul.s  $f12, $f10, $f16
/* 198C */ jalr   $t9
/* 1990 */ swc1   $f12, 0x70($sp)
/* 1994 */ lw     $gp, 0x18($sp)
/* 1998 */ mtc1   $v0, $f18
/* 199C */ addiu  $a0, $zero, -0x14
/* 19A0 */ lw     $at, GOT_ro($gp)
/* 19A4 */ cvt.s.w $f4, $f18
/* 19A8 */ lw     $t9, GOT_func_800155C4($gp)
/* 19AC */ lwc1   $f6, %lo(ro_248)($at)
/* 19B0 */ addiu  $a1, $zero, 0x14
/* 19B4 */ mul.s  $f8, $f4, $f6
/* 19B8 */ jalr   $t9
/* 19BC */ swc1   $f8, 0x74($sp)
/* 19C0 */ lw     $gp, 0x18($sp)
/* 19C4 */ mtc1   $v0, $f10
/* 19C8 */ or     $a0, $zero, $zero
/* 19CC */ lw     $at, GOT_ro($gp)
/* 19D0 */ cvt.s.w $f16, $f10
/* 19D4 */ lw     $t9, GOT_func_800155C4($gp)
/* 19D8 */ lwc1   $f18, %lo(ro_24C)($at)
/* 19DC */ addiu  $a1, $zero, 0xA
/* 19E0 */ mul.s  $f4, $f16, $f18
/* 19E4 */ jalr   $t9
/* 19E8 */ swc1   $f4, 0x78($sp)
/* 19EC */ lw     $gp, 0x18($sp)
/* 19F0 */ mtc1   $v0, $f6
/* 19F4 */ addiu  $a0, $zero, 0xBE
/* 19F8 */ lw     $at, GOT_ro($gp)
/* 19FC */ cvt.s.w $f8, $f6
/* 1A00 */ lw     $t9, GOT_func_800155C4($gp)
/* 1A04 */ lwc1   $f10, %lo(ro_250)($at)
/* 1A08 */ lw     $at, GOT_ro($gp)
/* 1A0C */ addiu  $a1, $zero, 0xFA
/* 1A10 */ mul.s  $f16, $f8, $f10
/* 1A14 */ lwc1   $f18, %lo(ro_254)($at)
/* 1A18 */ add.s  $f4, $f16, $f18
/* 1A1C */ jalr   $t9
/* 1A20 */ swc1   $f4, 0x88($sp)
/* 1A24 */ lw     $gp, 0x18($sp)
/* 1A28 */ lui    $v1, 0x8148
/* 1A2C */ addiu  $t0, $zero, 0x9B
/* 1A30 */ lw     $t9, GOT_func_800155C4($gp)
/* 1A34 */ addiu  $t1, $zero, 0x281
/* 1A38 */ ori    $v1, $v1, 0x8000
/* 1A3C */ sw     $v0, 0x54($sp)
/* 1A40 */ sb     $t0, 0xAC($sp)
/* 1A44 */ sw     $t1, 0x50($sp)
/* 1A48 */ sw     $v1, 0x90($sp)
/* 1A4C */ or     $a0, $zero, $zero
/* 1A50 */ jalr   $t9
/* 1A54 */ addiu  $a1, $zero, 0x2
/* 1A58 */ addiu  $t2, $v0, 0x208
/* 1A5C */ addiu  $t3, $zero, 0x3200
/* 1A60 */ addiu  $t4, $zero, 0x3200
/* 1A64 */ addiu  $t5, $zero, 0x7800
/* 1A68 */ addiu  $t6, $zero, 0x3200
/* 1A6C */ addiu  $t7, $zero, 0x3200
/* 1A70 */ addiu  $t8, $zero, 0x7800
/* 1A74 */ addiu  $t9, $zero, 0x20
/* 1A78 */ sh     $t2, 0x8E($sp)
/* 1A7C */ lw     $gp, 0x18($sp)
/* 1A80 */ sh     $t3, 0xA4($sp)
/* 1A84 */ sh     $t4, 0xA6($sp)
/* 1A88 */ sh     $t5, 0xA8($sp)
/* 1A8C */ sw     $t6, 0x98($sp)
/* 1A90 */ sw     $t7, 0x9C($sp)
/* 1A94 */ sw     $t8, 0xA0($sp)
/* 1A98 */ sw     $t9, 0x94($sp)
/* 1A9C */ b      .L30AC
/* 1AA0 */ lw     $v1, 0x90($sp)
.L1AA4:
/* 1AA4 */ beqz   $a2, .L1AB8
/* 1AA8 */ nop
/* 1AAC */ lwc1   $f6, 0x8($a2)
/* 1AB0 */ b      .L1AE8
/* 1AB4 */ swc1   $f6, 0x74($sp)
.L1AB8:
/* 1AB8 */ lw     $t9, GOT_func_800155C4($gp)
/* 1ABC */ addiu  $a0, $zero, -0x3
/* 1AC0 */ addiu  $a1, $zero, 0x3
/* 1AC4 */ jalr   $t9
/* 1AC8 */ nop
/* 1ACC */ lw     $gp, 0x18($sp)
/* 1AD0 */ mtc1   $v0, $f8
/* 1AD4 */ lw     $at, GOT_ro($gp)
/* 1AD8 */ cvt.s.w $f10, $f8
/* 1ADC */ lwc1   $f16, %lo(ro_258)($at)
/* 1AE0 */ mul.s  $f18, $f10, $f16
/* 1AE4 */ swc1   $f18, 0x74($sp)
.L1AE8:
/* 1AE8 */ lw     $at, GOT_ro($gp)
/* 1AEC */ addiu  $t0, $zero, 0x32
/* 1AF0 */ addiu  $t1, $zero, 0xFF
/* 1AF4 */ lwc1   $f4, %lo(ro_25C)($at)
/* 1AF8 */ addiu  $t2, $zero, 0x10
/* 1AFC */ lui    $v1, 0x8810
/* 1B00 */ addiu  $t3, $zero, 0x206
/* 1B04 */ sw     $t0, 0x54($sp)
/* 1B08 */ sb     $t1, 0xAC($sp)
/* 1B0C */ sb     $t2, 0xAD($sp)
/* 1B10 */ ori    $v1, $v1, 0x200
/* 1B14 */ sh     $t3, 0x8E($sp)
/* 1B18 */ b      .L30AC
/* 1B1C */ swc1   $f4, 0x88($sp)
.L1B20:
/* 1B20 */ lw     $at, GOT_ro($gp)
/* 1B24 */ lw     $t9, GOT_func_800155C4($gp)
/* 1B28 */ or     $a0, $zero, $zero
/* 1B2C */ lwc1   $f6, %lo(ro_260)($at)
/* 1B30 */ addiu  $a1, $zero, 0xFA
/* 1B34 */ jalr   $t9
/* 1B38 */ swc1   $f6, 0x88($sp)
/* 1B3C */ addiu  $t4, $v0, 0x96
/* 1B40 */ addiu  $t5, $zero, 0x1A8
/* 1B44 */ lui    $v1, 0x8049
/* 1B48 */ addiu  $t6, $zero, 0x167
/* 1B4C */ sw     $t4, 0x54($sp)
/* 1B50 */ lw     $gp, 0x18($sp)
/* 1B54 */ sb     $zero, 0xAD($sp)
/* 1B58 */ sw     $t5, 0x50($sp)
/* 1B5C */ ori    $v1, $v1, 0x8
/* 1B60 */ b      .L30AC
/* 1B64 */ sh     $t6, 0x8E($sp)
.L1B68:
/* 1B68 */ lw     $at, GOT_ro($gp)
/* 1B6C */ addiu  $t7, $zero, 0xA
/* 1B70 */ addiu  $t8, $zero, 0xFF
/* 1B74 */ lwc1   $f8, %lo(ro_264)($at)
/* 1B78 */ lui    $v1, 0x8048
/* 1B7C */ addiu  $t9, $zero, 0x167
/* 1B80 */ sw     $t7, 0x54($sp)
/* 1B84 */ sb     $zero, 0xAD($sp)
/* 1B88 */ sb     $t8, 0xAC($sp)
/* 1B8C */ ori    $v1, $v1, 0x100
/* 1B90 */ sh     $t9, 0x8E($sp)
/* 1B94 */ b      .L30AC
/* 1B98 */ swc1   $f8, 0x88($sp)
.L1B9C:
/* 1B9C */ lw     $t9, GOT_func_800155C4($gp)
/* 1BA0 */ or     $a0, $zero, $zero
/* 1BA4 */ addiu  $a1, $zero, 0x50
/* 1BA8 */ jalr   $t9
/* 1BAC */ nop
/* 1BB0 */ lui    $at, 0x3F80
/* 1BB4 */ mtc1   $at, $f2
/* 1BB8 */ mtc1   $zero, $f0
/* 1BBC */ bnez   $v0, .L1BDC
/* 1BC0 */ lw     $gp, 0x18($sp)
/* 1BC4 */ lw     $at, GOT_ro($gp)
/* 1BC8 */ addiu  $t0, $zero, 0xF0
/* 1BCC */ sw     $t0, 0x54($sp)
/* 1BD0 */ lwc1   $f12, %lo(ro_268)($at)
/* 1BD4 */ b      .L1BF0
/* 1BD8 */ swc1   $f12, 0x70($sp)
.L1BDC:
/* 1BDC */ lw     $at, GOT_ro($gp)
/* 1BE0 */ addiu  $t1, $zero, 0x78
/* 1BE4 */ sw     $t1, 0x54($sp)
/* 1BE8 */ lwc1   $f12, %lo(ro_26C)($at)
/* 1BEC */ swc1   $f12, 0x70($sp)
.L1BF0:
/* 1BF0 */ lw     $t9, GOT_func_800155C4($gp)
/* 1BF4 */ swc1   $f0, 0x3C($sp)
/* 1BF8 */ swc1   $f0, 0x40($sp)
/* 1BFC */ swc1   $f0, 0x44($sp)
/* 1C00 */ swc1   $f2, 0x38($sp)
/* 1C04 */ or     $a0, $zero, $zero
/* 1C08 */ jalr   $t9
/* 1C0C */ ori    $a1, $zero, 0xFFFF
/* 1C10 */ lw     $gp, 0x18($sp)
/* 1C14 */ sh     $v0, 0x34($sp)
/* 1C18 */ or     $a0, $zero, $zero
/* 1C1C */ lw     $t9, GOT_func_800155C4($gp)
/* 1C20 */ ori    $a1, $zero, 0xFFFF
/* 1C24 */ jalr   $t9
/* 1C28 */ nop
/* 1C2C */ lw     $gp, 0x18($sp)
/* 1C30 */ sh     $v0, 0x32($sp)
/* 1C34 */ or     $a0, $zero, $zero
/* 1C38 */ lw     $t9, GOT_func_800155C4($gp)
/* 1C3C */ ori    $a1, $zero, 0xFFFF
/* 1C40 */ jalr   $t9
/* 1C44 */ nop
/* 1C48 */ lw     $gp, 0x18($sp)
/* 1C4C */ sh     $v0, 0x30($sp)
/* 1C50 */ addiu  $a0, $sp, 0x30
/* 1C54 */ lw     $t9, GOT_func_80015DAC($gp)
/* 1C58 */ addiu  $a1, $sp, 0x70
/* 1C5C */ jalr   $t9
/* 1C60 */ nop
/* 1C64 */ lw     $gp, 0x18($sp)
/* 1C68 */ addiu  $t2, $zero, 0x10
/* 1C6C */ addiu  $t3, $zero, 0xFF
/* 1C70 */ lw     $at, GOT_ro($gp)
/* 1C74 */ lui    $v1, 0x8
/* 1C78 */ addiu  $t4, $zero, 0xDF
/* 1C7C */ lwc1   $f10, %lo(ro_270)($at)
/* 1C80 */ sb     $t2, 0xAD($sp)
/* 1C84 */ sb     $t3, 0xAC($sp)
/* 1C88 */ ori    $v1, $v1, 0x100
/* 1C8C */ sh     $t4, 0x8E($sp)
/* 1C90 */ b      .L30AC
/* 1C94 */ swc1   $f10, 0x88($sp)
.L1C98:
/* 1C98 */ bnez   $a2, .L1CA8
/* 1C9C */ nop
/* 1CA0 */ b      .L3174
/* 1CA4 */ addiu  $v0, $zero, -0x1
.L1CA8:
/* 1CA8 */ lw     $t9, GOT_func_800155C4($gp)
/* 1CAC */ addiu  $a0, $zero, -0xF
/* 1CB0 */ addiu  $a1, $zero, 0xF
/* 1CB4 */ jalr   $t9
/* 1CB8 */ sw     $a2, 0xB8($sp)
/* 1CBC */ lw     $gp, 0x18($sp)
/* 1CC0 */ mtc1   $v0, $f16
/* 1CC4 */ addiu  $a0, $zero, -0xF
/* 1CC8 */ lw     $at, GOT_ro($gp)
/* 1CCC */ cvt.s.w $f18, $f16
/* 1CD0 */ lw     $t9, GOT_func_800155C4($gp)
/* 1CD4 */ lwc1   $f4, %lo(ro_274)($at)
/* 1CD8 */ lw     $at, GOT_ro($gp)
/* 1CDC */ addiu  $a1, $zero, 0xF
/* 1CE0 */ mul.s  $f6, $f18, $f4
/* 1CE4 */ lwc1   $f8, %lo(ro_278)($at)
/* 1CE8 */ add.s  $f12, $f6, $f8
/* 1CEC */ jalr   $t9
/* 1CF0 */ swc1   $f12, 0x70($sp)
/* 1CF4 */ lw     $gp, 0x18($sp)
/* 1CF8 */ mtc1   $v0, $f10
/* 1CFC */ addiu  $a0, $zero, -0xF
/* 1D00 */ lw     $at, GOT_ro($gp)
/* 1D04 */ cvt.s.w $f16, $f10
/* 1D08 */ lw     $t9, GOT_func_800155C4($gp)
/* 1D0C */ lwc1   $f18, %lo(ro_27C)($at)
/* 1D10 */ lw     $at, GOT_ro($gp)
/* 1D14 */ addiu  $a1, $zero, 0xF
/* 1D18 */ mul.s  $f4, $f16, $f18
/* 1D1C */ lwc1   $f6, %lo(ro_280)($at)
/* 1D20 */ add.s  $f8, $f4, $f6
/* 1D24 */ jalr   $t9
/* 1D28 */ swc1   $f8, 0x74($sp)
/* 1D2C */ lw     $gp, 0x18($sp)
/* 1D30 */ mtc1   $v0, $f10
/* 1D34 */ lw     $a0, 0xB8($sp)
/* 1D38 */ lw     $at, GOT_ro($gp)
/* 1D3C */ cvt.s.w $f16, $f10
/* 1D40 */ lw     $t9, GOT_func_80015DAC($gp)
/* 1D44 */ lwc1   $f18, %lo(ro_284)($at)
/* 1D48 */ lw     $at, GOT_ro($gp)
/* 1D4C */ addiu  $a1, $sp, 0x70
/* 1D50 */ mul.s  $f4, $f16, $f18
/* 1D54 */ lwc1   $f6, %lo(ro_288)($at)
/* 1D58 */ lui    $at, 0x420C
/* 1D5C */ mtc1   $at, $f10
/* 1D60 */ nop
/* 1D64 */ swc1   $f10, 0x80($sp)
/* 1D68 */ add.s  $f8, $f4, $f6
/* 1D6C */ jalr   $t9
/* 1D70 */ swc1   $f8, 0x78($sp)
/* 1D74 */ lw     $gp, 0x18($sp)
/* 1D78 */ addiu  $a0, $zero, 0x14
/* 1D7C */ addiu  $a1, $zero, 0x1E
/* 1D80 */ lw     $t9, GOT_func_800155C4($gp)
/* 1D84 */ jalr   $t9
/* 1D88 */ nop
/* 1D8C */ lw     $gp, 0x18($sp)
/* 1D90 */ mtc1   $v0, $f16
/* 1D94 */ addiu  $t5, $zero, 0xFF
/* 1D98 */ lw     $at, GOT_ro($gp)
/* 1D9C */ cvt.s.w $f18, $f16
/* 1DA0 */ addiu  $t6, $zero, 0x64
/* 1DA4 */ lwc1   $f4, %lo(ro_28C)($at)
/* 1DA8 */ addiu  $t7, $zero, 0x10
/* 1DAC */ addiu  $t8, $zero, 0x1B4
/* 1DB0 */ lui    $v1, 0x48
/* 1DB4 */ mul.s  $f6, $f18, $f4
/* 1DB8 */ lui    $t9, 0x10
/* 1DBC */ addiu  $t0, $zero, 0x159
/* 1DC0 */ sb     $t5, 0xAC($sp)
/* 1DC4 */ sw     $t6, 0x54($sp)
/* 1DC8 */ sb     $t7, 0xAD($sp)
/* 1DCC */ sw     $t8, 0x50($sp)
/* 1DD0 */ swc1   $f6, 0x88($sp)
/* 1DD4 */ ori    $v1, $v1, 0x200
/* 1DD8 */ sw     $t9, 0x94($sp)
/* 1DDC */ b      .L30AC
/* 1DE0 */ sh     $t0, 0x8E($sp)
.L1DE4:
/* 1DE4 */ lw     $t9, GOT_func_800155C4($gp)
/* 1DE8 */ addiu  $a0, $zero, 0x14
/* 1DEC */ addiu  $a1, $zero, 0x1E
/* 1DF0 */ jalr   $t9
/* 1DF4 */ nop
/* 1DF8 */ lw     $gp, 0x18($sp)
/* 1DFC */ mtc1   $v0, $f8
/* 1E00 */ addiu  $t1, $zero, 0x37
/* 1E04 */ lw     $at, GOT_ro($gp)
/* 1E08 */ cvt.s.w $f10, $f8
/* 1E0C */ addiu  $t2, $zero, 0x14
/* 1E10 */ lwc1   $f16, %lo(ro_290)($at)
/* 1E14 */ addiu  $t3, $zero, 0x10
/* 1E18 */ lui    $v1, 0x8
/* 1E1C */ addiu  $t4, $zero, 0x2
/* 1E20 */ mul.s  $f18, $f10, $f16
/* 1E24 */ addiu  $t5, $zero, 0x159
/* 1E28 */ sb     $t1, 0xAC($sp)
/* 1E2C */ sw     $t2, 0x54($sp)
/* 1E30 */ sb     $t3, 0xAD($sp)
/* 1E34 */ ori    $v1, $v1, 0x201
/* 1E38 */ sw     $t4, 0x94($sp)
/* 1E3C */ swc1   $f18, 0x88($sp)
/* 1E40 */ b      .L30AC
/* 1E44 */ sh     $t5, 0x8E($sp)
.L1E48:
/* 1E48 */ bnez   $a2, .L1E58
/* 1E4C */ nop
/* 1E50 */ b      .L3174
/* 1E54 */ addiu  $v0, $zero, -0x1
.L1E58:
/* 1E58 */ lw     $t9, GOT_func_800155C4($gp)
/* 1E5C */ or     $a0, $zero, $zero
/* 1E60 */ addiu  $a1, $zero, 0x640
/* 1E64 */ jalr   $t9
/* 1E68 */ sw     $a2, 0xB8($sp)
/* 1E6C */ lw     $gp, 0x18($sp)
/* 1E70 */ mtc1   $v0, $f4
/* 1E74 */ lw     $a0, 0xB8($sp)
/* 1E78 */ lw     $at, GOT_ro($gp)
/* 1E7C */ cvt.s.w $f6, $f4
/* 1E80 */ lw     $t9, GOT_func_80015DAC($gp)
/* 1E84 */ lwc1   $f8, %lo(ro_294)($at)
/* 1E88 */ lui    $at, 0x3E80
/* 1E8C */ mtc1   $at, $f16
/* 1E90 */ addiu  $a1, $sp, 0x70
/* 1E94 */ mul.s  $f10, $f6, $f8
/* 1E98 */ add.s  $f12, $f10, $f16
/* 1E9C */ jalr   $t9
/* 1EA0 */ swc1   $f12, 0x70($sp)
/* 1EA4 */ lw     $gp, 0x18($sp)
/* 1EA8 */ or     $a0, $zero, $zero
/* 1EAC */ addiu  $a1, $zero, 0x1
/* 1EB0 */ lw     $t9, GOT_func_800155C4($gp)
/* 1EB4 */ jalr   $t9
/* 1EB8 */ nop
/* 1EBC */ beqz   $v0, .L1EDC
/* 1EC0 */ lw     $gp, 0x18($sp)
/* 1EC4 */ lw     $at, GOT_ro($gp)
/* 1EC8 */ addiu  $t6, $zero, 0xFF
/* 1ECC */ sb     $t6, 0xAC($sp)
/* 1ED0 */ lwc1   $f18, %lo(ro_298)($at)
/* 1ED4 */ b      .L1EF0
/* 1ED8 */ swc1   $f18, 0x88($sp)
.L1EDC:
/* 1EDC */ lw     $at, GOT_ro($gp)
/* 1EE0 */ addiu  $t7, $zero, 0x9B
/* 1EE4 */ sb     $t7, 0xAC($sp)
/* 1EE8 */ lwc1   $f4, %lo(ro_29C)($at)
/* 1EEC */ swc1   $f4, 0x88($sp)
.L1EF0:
/* 1EF0 */ addiu  $t8, $zero, 0xF0
/* 1EF4 */ addiu  $t9, $zero, 0x10
/* 1EF8 */ lui    $v1, 0x8048
/* 1EFC */ addiu  $t0, $zero, 0xDF
/* 1F00 */ sw     $t8, 0x54($sp)
/* 1F04 */ sb     $t9, 0xAD($sp)
/* 1F08 */ ori    $v1, $v1, 0x200
/* 1F0C */ b      .L30AC
/* 1F10 */ sh     $t0, 0x8E($sp)
.L1F14:
/* 1F14 */ bnez   $a2, .L1F24
/* 1F18 */ nop
/* 1F1C */ b      .L3174
/* 1F20 */ addiu  $v0, $zero, -0x1
.L1F24:
/* 1F24 */ lw     $t9, GOT_func_800155C4($gp)
/* 1F28 */ addiu  $a0, $zero, -0x1
/* 1F2C */ addiu  $a1, $zero, 0x1
/* 1F30 */ jalr   $t9
/* 1F34 */ sw     $a2, 0xB8($sp)
/* 1F38 */ mtc1   $v0, $f6
/* 1F3C */ lw     $a2, 0xB8($sp)
/* 1F40 */ lw     $gp, 0x18($sp)
/* 1F44 */ cvt.s.w $f8, $f6
/* 1F48 */ lwc1   $f10, 0xC($a2)
/* 1F4C */ lw     $t9, GOT_func_800155C4($gp)
/* 1F50 */ addiu  $a0, $zero, -0x1
/* 1F54 */ addiu  $a1, $zero, 0x1
/* 1F58 */ mul.s  $f16, $f8, $f10
/* 1F5C */ jalr   $t9
/* 1F60 */ swc1   $f16, 0x70($sp)
/* 1F64 */ mtc1   $v0, $f18
/* 1F68 */ lw     $a2, 0xB8($sp)
/* 1F6C */ lw     $gp, 0x18($sp)
/* 1F70 */ cvt.s.w $f4, $f18
/* 1F74 */ lwc1   $f6, 0xC($a2)
/* 1F78 */ lw     $t9, GOT_func_800155C4($gp)
/* 1F7C */ addiu  $a0, $zero, -0x1
/* 1F80 */ addiu  $a1, $zero, 0x1
/* 1F84 */ mul.s  $f8, $f4, $f6
/* 1F88 */ jalr   $t9
/* 1F8C */ swc1   $f8, 0x74($sp)
/* 1F90 */ mtc1   $v0, $f10
/* 1F94 */ lw     $a2, 0xB8($sp)
/* 1F98 */ lw     $gp, 0x18($sp)
/* 1F9C */ cvt.s.w $f16, $f10
/* 1FA0 */ lwc1   $f18, 0xC($a2)
/* 1FA4 */ lw     $t9, GOT_func_800155C4($gp)
/* 1FA8 */ addiu  $a0, $zero, 0x190
/* 1FAC */ addiu  $a1, $zero, 0x1F4
/* 1FB0 */ mul.s  $f4, $f16, $f18
/* 1FB4 */ jalr   $t9
/* 1FB8 */ swc1   $f4, 0x78($sp)
/* 1FBC */ lw     $gp, 0x18($sp)
/* 1FC0 */ mtc1   $v0, $f6
/* 1FC4 */ addiu  $t1, $zero, 0xFF
/* 1FC8 */ lw     $at, GOT_ro($gp)
/* 1FCC */ cvt.s.w $f8, $f6
/* 1FD0 */ lw     $t9, GOT_func_800155C4($gp)
/* 1FD4 */ lwc1   $f10, %lo(ro_2A0)($at)
/* 1FD8 */ sb     $t1, 0xAC($sp)
/* 1FDC */ or     $a0, $zero, $zero
/* 1FE0 */ addiu  $a1, $zero, 0x14
/* 1FE4 */ mul.s  $f16, $f8, $f10
/* 1FE8 */ jalr   $t9
/* 1FEC */ swc1   $f16, 0x88($sp)
/* 1FF0 */ addiu  $t2, $v0, 0xA0
/* 1FF4 */ addiu  $t3, $zero, 0x10
/* 1FF8 */ lui    $v1, 0x8008
/* 1FFC */ addiu  $t4, $zero, 0x5C
/* 2000 */ ori    $t5, $zero, 0xFFFE
/* 2004 */ ori    $t6, $zero, 0x8ACE
/* 2008 */ addiu  $t7, $zero, 0x4E20
/* 200C */ ori    $t8, $zero, 0x9C40
/* 2010 */ ori    $t9, $zero, 0xFFFE
/* 2014 */ addiu  $t0, $zero, 0x20
/* 2018 */ sw     $t2, 0x54($sp)
/* 201C */ lw     $gp, 0x18($sp)
/* 2020 */ sb     $t3, 0xAD($sp)
/* 2024 */ ori    $v1, $v1, 0x404
/* 2028 */ sh     $t4, 0x8E($sp)
/* 202C */ sh     $t5, 0xA4($sp)
/* 2030 */ sh     $t6, 0xA6($sp)
/* 2034 */ sh     $zero, 0xA8($sp)
/* 2038 */ sw     $t7, 0x98($sp)
/* 203C */ sw     $t8, 0x9C($sp)
/* 2040 */ sw     $t9, 0xA0($sp)
/* 2044 */ b      .L30AC
/* 2048 */ sw     $t0, 0x94($sp)
.L204C:
/* 204C */ bnez   $a2, .L205C
/* 2050 */ nop
/* 2054 */ b      .L3174
/* 2058 */ addiu  $v0, $zero, -0x1
.L205C:
/* 205C */ lw     $t9, GOT_func_800155C4($gp)
/* 2060 */ addiu  $a0, $zero, -0x14
/* 2064 */ addiu  $a1, $zero, 0x14
/* 2068 */ jalr   $t9
/* 206C */ nop
/* 2070 */ lw     $gp, 0x18($sp)
/* 2074 */ mtc1   $v0, $f18
/* 2078 */ addiu  $a0, $zero, -0x14
/* 207C */ lw     $at, GOT_ro($gp)
/* 2080 */ cvt.s.w $f4, $f18
/* 2084 */ lw     $t9, GOT_func_800155C4($gp)
/* 2088 */ lwc1   $f6, %lo(ro_2A4)($at)
/* 208C */ addiu  $a1, $zero, 0x14
/* 2090 */ mul.s  $f8, $f4, $f6
/* 2094 */ jalr   $t9
/* 2098 */ swc1   $f8, 0x7C($sp)
/* 209C */ lw     $gp, 0x18($sp)
/* 20A0 */ mtc1   $v0, $f10
/* 20A4 */ addiu  $t1, $zero, 0xFF
/* 20A8 */ lw     $at, GOT_ro($gp)
/* 20AC */ cvt.s.w $f16, $f10
/* 20B0 */ lw     $t9, GOT_func_800155C4($gp)
/* 20B4 */ lwc1   $f18, %lo(ro_2A8)($at)
/* 20B8 */ lui    $at, 0x3F00
/* 20BC */ mtc1   $at, $f6
/* 20C0 */ sb     $t1, 0xAC($sp)
/* 20C4 */ mul.s  $f4, $f16, $f18
/* 20C8 */ or     $a0, $zero, $zero
/* 20CC */ ori    $a1, $zero, 0xFFFF
/* 20D0 */ swc1   $f6, 0x88($sp)
/* 20D4 */ jalr   $t9
/* 20D8 */ swc1   $f4, 0x84($sp)
/* 20DC */ lw     $gp, 0x18($sp)
/* 20E0 */ sh     $v0, 0x58($sp)
/* 20E4 */ or     $a0, $zero, $zero
/* 20E8 */ lw     $t9, GOT_func_800155C4($gp)
/* 20EC */ ori    $a1, $zero, 0xFFFF
/* 20F0 */ jalr   $t9
/* 20F4 */ nop
/* 20F8 */ lw     $gp, 0x18($sp)
/* 20FC */ sh     $v0, 0x5A($sp)
/* 2100 */ or     $a0, $zero, $zero
/* 2104 */ lw     $t9, GOT_func_800155C4($gp)
/* 2108 */ ori    $a1, $zero, 0xFFFF
/* 210C */ jalr   $t9
/* 2110 */ nop
/* 2114 */ mtc1   $zero, $f0
/* 2118 */ addiu  $t2, $zero, 0xA0
/* 211C */ addiu  $t3, $zero, 0x10
/* 2120 */ lui    $v1, 0x610
/* 2124 */ addiu  $t4, $zero, 0x167
/* 2128 */ lw     $gp, 0x18($sp)
/* 212C */ sh     $v0, 0x58($sp)
/* 2130 */ sw     $t2, 0x54($sp)
/* 2134 */ sb     $t3, 0xAD($sp)
/* 2138 */ ori    $v1, $v1, 0x214
/* 213C */ sh     $t4, 0x8E($sp)
/* 2140 */ swc1   $f0, 0x64($sp)
/* 2144 */ swc1   $f0, 0x68($sp)
/* 2148 */ b      .L30AC
/* 214C */ swc1   $f0, 0x6C($sp)
.L2150:
/* 2150 */ bnez   $a2, .L2160
/* 2154 */ nop
/* 2158 */ b      .L3174
/* 215C */ addiu  $v0, $zero, -0x1
.L2160:
/* 2160 */ lw     $t9, GOT_func_800155C4($gp)
/* 2164 */ addiu  $a0, $zero, -0x14
/* 2168 */ addiu  $a1, $zero, 0x14
/* 216C */ jalr   $t9
/* 2170 */ sw     $a2, 0xB8($sp)
/* 2174 */ lw     $gp, 0x18($sp)
/* 2178 */ mtc1   $v0, $f8
/* 217C */ addiu  $a0, $zero, -0x14
/* 2180 */ lw     $at, GOT_ro($gp)
/* 2184 */ cvt.s.w $f10, $f8
/* 2188 */ lw     $t9, GOT_func_800155C4($gp)
/* 218C */ lwc1   $f16, %lo(ro_2AC)($at)
/* 2190 */ addiu  $a1, $zero, 0x14
/* 2194 */ mul.s  $f18, $f10, $f16
/* 2198 */ jalr   $t9
/* 219C */ swc1   $f18, 0x7C($sp)
/* 21A0 */ lw     $gp, 0x18($sp)
/* 21A4 */ mtc1   $v0, $f4
/* 21A8 */ addiu  $a0, $zero, 0x1
/* 21AC */ lw     $at, GOT_ro($gp)
/* 21B0 */ cvt.s.w $f6, $f4
/* 21B4 */ lw     $t9, GOT_func_800155C4($gp)
/* 21B8 */ lwc1   $f8, %lo(ro_2B0)($at)
/* 21BC */ addiu  $a1, $zero, 0x5
/* 21C0 */ mul.s  $f10, $f6, $f8
/* 21C4 */ jalr   $t9
/* 21C8 */ swc1   $f10, 0x84($sp)
/* 21CC */ lw     $gp, 0x18($sp)
/* 21D0 */ mtc1   $v0, $f16
/* 21D4 */ lw     $a2, 0xB8($sp)
/* 21D8 */ lw     $at, GOT_ro($gp)
/* 21DC */ cvt.s.w $f18, $f16
/* 21E0 */ lwc1   $f8, 0xC($a2)
/* 21E4 */ lwc1   $f4, %lo(ro_2B4)($at)
/* 21E8 */ lw     $t9, GOT_func_800155C4($gp)
/* 21EC */ addiu  $t5, $zero, 0xFF
/* 21F0 */ sb     $t5, 0xAC($sp)
/* 21F4 */ mul.s  $f6, $f18, $f4
/* 21F8 */ or     $a0, $zero, $zero
/* 21FC */ ori    $a1, $zero, 0xFFFF
/* 2200 */ mul.s  $f10, $f6, $f8
/* 2204 */ jalr   $t9
/* 2208 */ swc1   $f10, 0x88($sp)
/* 220C */ lw     $gp, 0x18($sp)
/* 2210 */ sh     $v0, 0x58($sp)
/* 2214 */ or     $a0, $zero, $zero
/* 2218 */ lw     $t9, GOT_func_800155C4($gp)
/* 221C */ ori    $a1, $zero, 0xFFFF
/* 2220 */ jalr   $t9
/* 2224 */ nop
/* 2228 */ lw     $gp, 0x18($sp)
/* 222C */ sh     $v0, 0x5A($sp)
/* 2230 */ or     $a0, $zero, $zero
/* 2234 */ lw     $t9, GOT_func_800155C4($gp)
/* 2238 */ ori    $a1, $zero, 0xFFFF
/* 223C */ jalr   $t9
/* 2240 */ nop
/* 2244 */ mtc1   $zero, $f0
/* 2248 */ addiu  $t6, $zero, 0xA0
/* 224C */ addiu  $t7, $zero, 0x10
/* 2250 */ lui    $v1, 0x610
/* 2254 */ addiu  $t8, $zero, 0x30
/* 2258 */ lw     $gp, 0x18($sp)
/* 225C */ sh     $v0, 0x58($sp)
/* 2260 */ sw     $t6, 0x54($sp)
/* 2264 */ sb     $t7, 0xAD($sp)
/* 2268 */ ori    $v1, $v1, 0x214
/* 226C */ sh     $t8, 0x8E($sp)
/* 2270 */ swc1   $f0, 0x64($sp)
/* 2274 */ swc1   $f0, 0x68($sp)
/* 2278 */ b      .L30AC
/* 227C */ swc1   $f0, 0x6C($sp)
.L2280:
/* 2280 */ lw     $t9, GOT_func_800155C4($gp)
/* 2284 */ addiu  $a0, $zero, -0x14
/* 2288 */ addiu  $a1, $zero, 0x14
/* 228C */ jalr   $t9
/* 2290 */ nop
/* 2294 */ lw     $gp, 0x18($sp)
/* 2298 */ mtc1   $v0, $f16
/* 229C */ addiu  $a0, $zero, -0x14
/* 22A0 */ lw     $at, GOT_ro($gp)
/* 22A4 */ cvt.s.w $f18, $f16
/* 22A8 */ lw     $t9, GOT_func_800155C4($gp)
/* 22AC */ lwc1   $f4, %lo(ro_2B8)($at)
/* 22B0 */ addiu  $a1, $zero, 0x14
/* 22B4 */ mul.s  $f12, $f18, $f4
/* 22B8 */ jalr   $t9
/* 22BC */ swc1   $f12, 0x70($sp)
/* 22C0 */ lw     $gp, 0x18($sp)
/* 22C4 */ mtc1   $v0, $f6
/* 22C8 */ addiu  $a0, $zero, -0x14
/* 22CC */ lw     $at, GOT_ro($gp)
/* 22D0 */ cvt.s.w $f8, $f6
/* 22D4 */ lw     $t9, GOT_func_800155C4($gp)
/* 22D8 */ lwc1   $f10, %lo(ro_2BC)($at)
/* 22DC */ addiu  $a1, $zero, 0x14
/* 22E0 */ mul.s  $f16, $f8, $f10
/* 22E4 */ jalr   $t9
/* 22E8 */ swc1   $f16, 0x74($sp)
/* 22EC */ lw     $gp, 0x18($sp)
/* 22F0 */ mtc1   $v0, $f18
/* 22F4 */ addiu  $a0, $zero, 0xC8
/* 22F8 */ lw     $at, GOT_ro($gp)
/* 22FC */ cvt.s.w $f4, $f18
/* 2300 */ lw     $t9, GOT_func_800155C4($gp)
/* 2304 */ lwc1   $f6, %lo(ro_2C0)($at)
/* 2308 */ addiu  $a1, $zero, 0x3E8
/* 230C */ mul.s  $f8, $f4, $f6
/* 2310 */ jalr   $t9
/* 2314 */ swc1   $f8, 0x78($sp)
/* 2318 */ lw     $gp, 0x18($sp)
/* 231C */ mtc1   $v0, $f10
/* 2320 */ addiu  $a0, $zero, 0x64
/* 2324 */ lw     $at, GOT_ro($gp)
/* 2328 */ cvt.s.w $f16, $f10
/* 232C */ lw     $t9, GOT_func_800155C4($gp)
/* 2330 */ lwc1   $f18, %lo(ro_2C4)($at)
/* 2334 */ addiu  $a1, $zero, 0xC8
/* 2338 */ mul.s  $f4, $f16, $f18
/* 233C */ jalr   $t9
/* 2340 */ swc1   $f4, 0x88($sp)
/* 2344 */ lw     $gp, 0x18($sp)
/* 2348 */ addiu  $t9, $v0, 0x37
/* 234C */ sb     $t9, 0xAC($sp)
/* 2350 */ lw     $t9, GOT_func_800155C4($gp)
/* 2354 */ or     $a0, $zero, $zero
/* 2358 */ addiu  $a1, $zero, 0x28
/* 235C */ jalr   $t9
/* 2360 */ nop
/* 2364 */ addiu  $t0, $v0, 0x3C
/* 2368 */ addiu  $t1, $zero, 0x10
/* 236C */ lui    $v1, 0x8148
/* 2370 */ addiu  $t2, $zero, 0x30
/* 2374 */ sw     $t0, 0x54($sp)
/* 2378 */ lw     $gp, 0x18($sp)
/* 237C */ sb     $t1, 0xAD($sp)
/* 2380 */ ori    $v1, $v1, 0x204
/* 2384 */ b      .L30AC
/* 2388 */ sh     $t2, 0x8E($sp)
.L238C:
/* 238C */ lw     $t9, GOT_func_800155C4($gp)
/* 2390 */ addiu  $a0, $zero, -0x14
/* 2394 */ addiu  $a1, $zero, 0x14
/* 2398 */ jalr   $t9
/* 239C */ nop
/* 23A0 */ lw     $gp, 0x18($sp)
/* 23A4 */ mtc1   $v0, $f6
/* 23A8 */ addiu  $a0, $zero, -0x14
/* 23AC */ lw     $at, GOT_ro($gp)
/* 23B0 */ cvt.s.w $f8, $f6
/* 23B4 */ lw     $t9, GOT_func_800155C4($gp)
/* 23B8 */ lwc1   $f10, %lo(ro_2C8)($at)
/* 23BC */ addiu  $a1, $zero, 0x14
/* 23C0 */ mul.s  $f12, $f8, $f10
/* 23C4 */ jalr   $t9
/* 23C8 */ swc1   $f12, 0x70($sp)
/* 23CC */ lw     $gp, 0x18($sp)
/* 23D0 */ mtc1   $v0, $f16
/* 23D4 */ addiu  $a0, $zero, -0x14
/* 23D8 */ lw     $at, GOT_ro($gp)
/* 23DC */ cvt.s.w $f18, $f16
/* 23E0 */ lw     $t9, GOT_func_800155C4($gp)
/* 23E4 */ lwc1   $f4, %lo(ro_2CC)($at)
/* 23E8 */ addiu  $a1, $zero, 0x14
/* 23EC */ mul.s  $f6, $f18, $f4
/* 23F0 */ jalr   $t9
/* 23F4 */ swc1   $f6, 0x74($sp)
/* 23F8 */ lw     $gp, 0x18($sp)
/* 23FC */ mtc1   $v0, $f8
/* 2400 */ addiu  $a0, $zero, 0xC8
/* 2404 */ lw     $at, GOT_ro($gp)
/* 2408 */ cvt.s.w $f10, $f8
/* 240C */ lw     $t9, GOT_func_800155C4($gp)
/* 2410 */ lwc1   $f16, %lo(ro_2D0)($at)
/* 2414 */ addiu  $a1, $zero, 0x3E8
/* 2418 */ mul.s  $f18, $f10, $f16
/* 241C */ jalr   $t9
/* 2420 */ swc1   $f18, 0x78($sp)
/* 2424 */ lw     $gp, 0x18($sp)
/* 2428 */ mtc1   $v0, $f4
/* 242C */ addiu  $a0, $zero, 0x64
/* 2430 */ lw     $at, GOT_ro($gp)
/* 2434 */ cvt.s.w $f6, $f4
/* 2438 */ lw     $t9, GOT_func_800155C4($gp)
/* 243C */ lwc1   $f8, %lo(ro_2D4)($at)
/* 2440 */ addiu  $a1, $zero, 0xC8
/* 2444 */ mul.s  $f10, $f6, $f8
/* 2448 */ jalr   $t9
/* 244C */ swc1   $f10, 0x88($sp)
/* 2450 */ lw     $gp, 0x18($sp)
/* 2454 */ addiu  $t3, $v0, 0x37
/* 2458 */ sb     $t3, 0xAC($sp)
/* 245C */ lw     $t9, GOT_func_800155C4($gp)
/* 2460 */ or     $a0, $zero, $zero
/* 2464 */ addiu  $a1, $zero, 0x28
/* 2468 */ jalr   $t9
/* 246C */ nop
/* 2470 */ addiu  $t4, $v0, 0x3C
/* 2474 */ addiu  $t5, $zero, 0x10
/* 2478 */ lui    $v1, 0x8048
/* 247C */ addiu  $t6, $zero, 0x8
/* 2480 */ addiu  $t7, $zero, 0x30
/* 2484 */ sw     $t4, 0x54($sp)
/* 2488 */ lw     $gp, 0x18($sp)
/* 248C */ sb     $t5, 0xAD($sp)
/* 2490 */ ori    $v1, $v1, 0x104
/* 2494 */ sw     $t6, 0x94($sp)
/* 2498 */ b      .L30AC
/* 249C */ sh     $t7, 0x8E($sp)
.L24A0:
/* 24A0 */ lw     $t9, GOT_func_800155C4($gp)
/* 24A4 */ lui    $at, 0x4234
/* 24A8 */ mtc1   $at, $f16
/* 24AC */ swc1   $f0, 0x3C($sp)
/* 24B0 */ swc1   $f0, 0x40($sp)
/* 24B4 */ swc1   $f0, 0x44($sp)
/* 24B8 */ swc1   $f2, 0x38($sp)
/* 24BC */ or     $a0, $zero, $zero
/* 24C0 */ ori    $a1, $zero, 0xFFFF
/* 24C4 */ jalr   $t9
/* 24C8 */ swc1   $f16, 0x7C($sp)
/* 24CC */ lw     $gp, 0x18($sp)
/* 24D0 */ sh     $v0, 0x34($sp)
/* 24D4 */ or     $a0, $zero, $zero
/* 24D8 */ lw     $t9, GOT_func_800155C4($gp)
/* 24DC */ ori    $a1, $zero, 0xFFFF
/* 24E0 */ jalr   $t9
/* 24E4 */ nop
/* 24E8 */ lw     $gp, 0x18($sp)
/* 24EC */ sh     $v0, 0x32($sp)
/* 24F0 */ or     $a0, $zero, $zero
/* 24F4 */ lw     $t9, GOT_func_800155C4($gp)
/* 24F8 */ ori    $a1, $zero, 0xFFFF
/* 24FC */ jalr   $t9
/* 2500 */ nop
/* 2504 */ lw     $gp, 0x18($sp)
/* 2508 */ sh     $v0, 0x30($sp)
/* 250C */ addiu  $a0, $sp, 0x30
/* 2510 */ lw     $t9, GOT_func_80015DAC($gp)
/* 2514 */ addiu  $a1, $sp, 0x7C
/* 2518 */ jalr   $t9
/* 251C */ nop
/* 2520 */ lui    $at, 0x42C8
/* 2524 */ mtc1   $at, $f0
/* 2528 */ lwc1   $f18, 0x7C($sp)
/* 252C */ lwc1   $f4, 0x80($sp)
/* 2530 */ lwc1   $f8, 0x84($sp)
/* 2534 */ div.s  $f12, $f18, $f0
/* 2538 */ lw     $gp, 0x18($sp)
/* 253C */ addiu  $a0, $zero, 0xC8
/* 2540 */ addiu  $a1, $zero, 0x3E8
/* 2544 */ lw     $t9, GOT_func_800155C4($gp)
/* 2548 */ div.s  $f6, $f4, $f0
/* 254C */ swc1   $f12, 0x70($sp)
/* 2550 */ div.s  $f10, $f8, $f0
/* 2554 */ swc1   $f6, 0x74($sp)
/* 2558 */ jalr   $t9
/* 255C */ swc1   $f10, 0x78($sp)
/* 2560 */ lw     $gp, 0x18($sp)
/* 2564 */ mtc1   $v0, $f16
/* 2568 */ addiu  $a0, $zero, 0x64
/* 256C */ lw     $at, GOT_ro($gp)
/* 2570 */ cvt.s.w $f18, $f16
/* 2574 */ lw     $t9, GOT_func_800155C4($gp)
/* 2578 */ lwc1   $f4, %lo(ro_2D8)($at)
/* 257C */ addiu  $a1, $zero, 0xC8
/* 2580 */ mul.s  $f6, $f18, $f4
/* 2584 */ jalr   $t9
/* 2588 */ swc1   $f6, 0x88($sp)
/* 258C */ addiu  $t8, $v0, 0x37
/* 2590 */ addiu  $t9, $zero, 0x50
/* 2594 */ addiu  $t0, $zero, 0x10
/* 2598 */ lui    $v1, 0x8048
/* 259C */ addiu  $t1, $zero, 0x30
/* 25A0 */ sb     $t8, 0xAC($sp)
/* 25A4 */ lw     $gp, 0x18($sp)
/* 25A8 */ sw     $t9, 0x54($sp)
/* 25AC */ sb     $t0, 0xAD($sp)
/* 25B0 */ ori    $v1, $v1, 0x504
/* 25B4 */ b      .L30AC
/* 25B8 */ sh     $t1, 0x8E($sp)
.L25BC:
/* 25BC */ lw     $t9, GOT_func_800155C4($gp)
/* 25C0 */ addiu  $a0, $zero, -0x14
/* 25C4 */ addiu  $a1, $zero, 0x14
/* 25C8 */ jalr   $t9
/* 25CC */ nop
/* 25D0 */ lw     $gp, 0x18($sp)
/* 25D4 */ mtc1   $v0, $f8
/* 25D8 */ addiu  $a0, $zero, -0x14
/* 25DC */ lw     $at, GOT_ro($gp)
/* 25E0 */ cvt.s.w $f10, $f8
/* 25E4 */ lw     $t9, GOT_func_800155C4($gp)
/* 25E8 */ lwc1   $f16, %lo(ro_2DC)($at)
/* 25EC */ addiu  $a1, $zero, 0x14
/* 25F0 */ mul.s  $f18, $f10, $f16
/* 25F4 */ jalr   $t9
/* 25F8 */ swc1   $f18, 0x7C($sp)
/* 25FC */ lw     $gp, 0x18($sp)
/* 2600 */ mtc1   $v0, $f4
/* 2604 */ addiu  $a0, $zero, -0x14
/* 2608 */ lw     $at, GOT_ro($gp)
/* 260C */ cvt.s.w $f6, $f4
/* 2610 */ lw     $t9, GOT_func_800155C4($gp)
/* 2614 */ lwc1   $f8, %lo(ro_2E0)($at)
/* 2618 */ addiu  $a1, $zero, 0x14
/* 261C */ mul.s  $f10, $f6, $f8
/* 2620 */ jalr   $t9
/* 2624 */ swc1   $f10, 0x80($sp)
/* 2628 */ lw     $gp, 0x18($sp)
/* 262C */ mtc1   $v0, $f16
/* 2630 */ addiu  $a0, $zero, 0x1F4
/* 2634 */ lw     $at, GOT_ro($gp)
/* 2638 */ cvt.s.w $f18, $f16
/* 263C */ lw     $t9, GOT_func_800155C4($gp)
/* 2640 */ lwc1   $f4, %lo(ro_2E4)($at)
/* 2644 */ addiu  $a1, $zero, 0x3E8
/* 2648 */ mul.s  $f6, $f18, $f4
/* 264C */ jalr   $t9
/* 2650 */ swc1   $f6, 0x84($sp)
/* 2654 */ lw     $gp, 0x18($sp)
/* 2658 */ mtc1   $v0, $f8
/* 265C */ addiu  $a0, $zero, 0x9B
/* 2660 */ lw     $at, GOT_ro($gp)
/* 2664 */ cvt.s.w $f10, $f8
/* 2668 */ lw     $t9, GOT_func_800155C4($gp)
/* 266C */ lwc1   $f16, %lo(ro_2E8)($at)
/* 2670 */ addiu  $a1, $zero, 0xFF
/* 2674 */ mul.s  $f18, $f10, $f16
/* 2678 */ jalr   $t9
/* 267C */ swc1   $f18, 0x88($sp)
/* 2680 */ lw     $gp, 0x18($sp)
/* 2684 */ sb     $v0, 0xAC($sp)
/* 2688 */ or     $a0, $zero, $zero
/* 268C */ lw     $t9, GOT_func_800155C4($gp)
/* 2690 */ addiu  $a1, $zero, 0x28
/* 2694 */ jalr   $t9
/* 2698 */ nop
/* 269C */ lw     $gp, 0x18($sp)
/* 26A0 */ lui    $v1, 0x8018
/* 26A4 */ addiu  $t2, $v0, 0x1E
/* 26A8 */ lw     $t9, GOT_func_800155C4($gp)
/* 26AC */ ori    $v1, $v1, 0x104
/* 26B0 */ addiu  $t3, $zero, 0x60
/* 26B4 */ addiu  $t4, $zero, 0x6400
/* 26B8 */ sw     $t2, 0x54($sp)
/* 26BC */ sb     $zero, 0xAD($sp)
/* 26C0 */ sh     $t3, 0x8E($sp)
/* 26C4 */ sw     $t4, 0x98($sp)
/* 26C8 */ sw     $v1, 0x90($sp)
/* 26CC */ or     $a0, $zero, $zero
/* 26D0 */ jalr   $t9
/* 26D4 */ addiu  $a1, $zero, 0x55
/* 26D8 */ lw     $gp, 0x18($sp)
/* 26DC */ addiu  $t5, $v0, 0xAA
/* 26E0 */ sll    $t6, $t5, 8
/* 26E4 */ lw     $t9, GOT_func_800155C4($gp)
/* 26E8 */ sw     $t6, 0x9C($sp)
/* 26EC */ or     $a0, $zero, $zero
/* 26F0 */ jalr   $t9
/* 26F4 */ addiu  $a1, $zero, 0x37
/* 26F8 */ addiu  $t7, $v0, 0xC8
/* 26FC */ sll    $t8, $t7, 8
/* 2700 */ ori    $t9, $zero, 0xFF00
/* 2704 */ ori    $t0, $zero, 0xFF00
/* 2708 */ ori    $t1, $zero, 0xFF00
/* 270C */ addiu  $t2, $zero, 0x20
/* 2710 */ sw     $t8, 0xA0($sp)
/* 2714 */ lw     $gp, 0x18($sp)
/* 2718 */ sh     $t9, 0xA4($sp)
/* 271C */ sh     $t0, 0xA6($sp)
/* 2720 */ sh     $t1, 0xA8($sp)
/* 2724 */ sw     $t2, 0x94($sp)
/* 2728 */ b      .L30AC
/* 272C */ lw     $v1, 0x90($sp)
.L2730:
/* 2730 */ lw     $t9, GOT_func_800155C4($gp)
/* 2734 */ addiu  $a0, $zero, -0x14
/* 2738 */ addiu  $a1, $zero, 0x14
/* 273C */ jalr   $t9
/* 2740 */ nop
/* 2744 */ lw     $gp, 0x18($sp)
/* 2748 */ mtc1   $v0, $f4
/* 274C */ addiu  $a0, $zero, -0x14
/* 2750 */ lw     $at, GOT_ro($gp)
/* 2754 */ cvt.s.w $f6, $f4
/* 2758 */ lw     $t9, GOT_func_800155C4($gp)
/* 275C */ lwc1   $f8, %lo(ro_2EC)($at)
/* 2760 */ addiu  $a1, $zero, 0x14
/* 2764 */ mul.s  $f10, $f6, $f8
/* 2768 */ jalr   $t9
/* 276C */ swc1   $f10, 0x7C($sp)
/* 2770 */ lw     $gp, 0x18($sp)
/* 2774 */ mtc1   $v0, $f16
/* 2778 */ addiu  $a0, $zero, -0x14
/* 277C */ lw     $at, GOT_ro($gp)
/* 2780 */ cvt.s.w $f18, $f16
/* 2784 */ lw     $t9, GOT_func_800155C4($gp)
/* 2788 */ lwc1   $f4, %lo(ro_2F0)($at)
/* 278C */ addiu  $a1, $zero, 0x14
/* 2790 */ mul.s  $f6, $f18, $f4
/* 2794 */ jalr   $t9
/* 2798 */ swc1   $f6, 0x80($sp)
/* 279C */ lw     $gp, 0x18($sp)
/* 27A0 */ mtc1   $v0, $f8
/* 27A4 */ addiu  $a0, $zero, 0xC8
/* 27A8 */ lw     $at, GOT_ro($gp)
/* 27AC */ cvt.s.w $f10, $f8
/* 27B0 */ lw     $t9, GOT_func_800155C4($gp)
/* 27B4 */ lwc1   $f16, %lo(ro_2F4)($at)
/* 27B8 */ addiu  $a1, $zero, 0x5DC
/* 27BC */ mul.s  $f18, $f10, $f16
/* 27C0 */ jalr   $t9
/* 27C4 */ swc1   $f18, 0x84($sp)
/* 27C8 */ lw     $gp, 0x18($sp)
/* 27CC */ mtc1   $v0, $f4
/* 27D0 */ or     $a0, $zero, $zero
/* 27D4 */ lw     $at, GOT_ro($gp)
/* 27D8 */ cvt.s.w $f6, $f4
/* 27DC */ lw     $t9, GOT_func_800155C4($gp)
/* 27E0 */ lwc1   $f8, %lo(ro_2F8)($at)
/* 27E4 */ addiu  $a1, $zero, 0x28
/* 27E8 */ mul.s  $f10, $f6, $f8
/* 27EC */ jalr   $t9
/* 27F0 */ swc1   $f10, 0x88($sp)
/* 27F4 */ lw     $gp, 0x18($sp)
/* 27F8 */ addiu  $t3, $v0, 0x1E
/* 27FC */ sw     $t3, 0x54($sp)
/* 2800 */ lw     $t9, GOT_func_800155C4($gp)
/* 2804 */ addiu  $a0, $zero, 0xB4
/* 2808 */ addiu  $a1, $zero, 0xC8
/* 280C */ jalr   $t9
/* 2810 */ nop
/* 2814 */ lw     $gp, 0x18($sp)
/* 2818 */ lui    $v1, 0x8058
/* 281C */ addiu  $t4, $v0, 0x37
/* 2820 */ lw     $t9, GOT_func_800155C4($gp)
/* 2824 */ ori    $v1, $v1, 0x104
/* 2828 */ addiu  $t5, $zero, 0xDC
/* 282C */ ori    $t6, $zero, 0xC800
/* 2830 */ sb     $t4, 0xAC($sp)
/* 2834 */ sb     $zero, 0xAD($sp)
/* 2838 */ sh     $t5, 0x8E($sp)
/* 283C */ sw     $t6, 0x98($sp)
/* 2840 */ sw     $v1, 0x90($sp)
/* 2844 */ or     $a0, $zero, $zero
/* 2848 */ jalr   $t9
/* 284C */ addiu  $a1, $zero, 0x37
/* 2850 */ lw     $gp, 0x18($sp)
/* 2854 */ addiu  $t7, $v0, 0xC8
/* 2858 */ sll    $t8, $t7, 8
/* 285C */ lw     $t9, GOT_func_800155C4($gp)
/* 2860 */ sw     $t8, 0x9C($sp)
/* 2864 */ or     $a0, $zero, $zero
/* 2868 */ jalr   $t9
/* 286C */ addiu  $a1, $zero, 0x19
/* 2870 */ addiu  $t9, $v0, 0xE6
/* 2874 */ sll    $t0, $t9, 8
/* 2878 */ ori    $t1, $zero, 0xFF00
/* 287C */ ori    $t2, $zero, 0xFF00
/* 2880 */ ori    $t3, $zero, 0xFF00
/* 2884 */ addiu  $t4, $zero, 0x20
/* 2888 */ sw     $t0, 0xA0($sp)
/* 288C */ lw     $gp, 0x18($sp)
/* 2890 */ sh     $t1, 0xA4($sp)
/* 2894 */ sh     $t2, 0xA6($sp)
/* 2898 */ sh     $t3, 0xA8($sp)
/* 289C */ sw     $t4, 0x94($sp)
/* 28A0 */ b      .L30AC
/* 28A4 */ lw     $v1, 0x90($sp)
.L28A8:
/* 28A8 */ lw     $t9, GOT_func_800155C4($gp)
/* 28AC */ addiu  $a0, $zero, -0x2BC
/* 28B0 */ addiu  $a1, $zero, 0x2BC
/* 28B4 */ jalr   $t9
/* 28B8 */ nop
/* 28BC */ lw     $gp, 0x18($sp)
/* 28C0 */ mtc1   $v0, $f16
/* 28C4 */ or     $a0, $zero, $zero
/* 28C8 */ lw     $at, GOT_ro($gp)
/* 28CC */ cvt.s.w $f18, $f16
/* 28D0 */ lw     $t9, GOT_func_800155C4($gp)
/* 28D4 */ lwc1   $f4, %lo(ro_2FC)($at)
/* 28D8 */ addiu  $a1, $zero, 0x3E8
/* 28DC */ mul.s  $f6, $f18, $f4
/* 28E0 */ jalr   $t9
/* 28E4 */ swc1   $f6, 0x84($sp)
/* 28E8 */ lw     $gp, 0x18($sp)
/* 28EC */ mtc1   $v0, $f8
/* 28F0 */ or     $a0, $zero, $zero
/* 28F4 */ lw     $at, GOT_ro($gp)
/* 28F8 */ cvt.s.w $f10, $f8
/* 28FC */ lw     $t9, GOT_func_800155C4($gp)
/* 2900 */ lwc1   $f16, %lo(ro_300)($at)
/* 2904 */ lui    $at, 0x4120
/* 2908 */ mtc1   $at, $f4
/* 290C */ lw     $at, GOT_ro($gp)
/* 2910 */ mul.s  $f18, $f10, $f16
/* 2914 */ addiu  $a1, $zero, 0xA
/* 2918 */ lwc1   $f8, %lo(ro_304)($at)
/* 291C */ add.s  $f6, $f18, $f4
/* 2920 */ mul.s  $f10, $f6, $f8
/* 2924 */ swc1   $f6, 0x7C($sp)
/* 2928 */ jalr   $t9
/* 292C */ swc1   $f10, 0x80($sp)
/* 2930 */ lw     $gp, 0x18($sp)
/* 2934 */ mtc1   $v0, $f16
/* 2938 */ addiu  $a0, $zero, 0x1
/* 293C */ lw     $at, GOT_ro($gp)
/* 2940 */ cvt.s.w $f18, $f16
/* 2944 */ lw     $t9, GOT_func_800155C4($gp)
/* 2948 */ lwc1   $f4, %lo(ro_308)($at)
/* 294C */ lw     $at, GOT_ro($gp)
/* 2950 */ addiu  $a1, $zero, 0x6
/* 2954 */ mul.s  $f6, $f18, $f4
/* 2958 */ lwc1   $f8, %lo(ro_30C)($at)
/* 295C */ lw     $at, GOT_ro($gp)
/* 2960 */ lwc1   $f10, %lo(ro_310)($at)
/* 2964 */ add.s  $f12, $f6, $f8
/* 2968 */ mul.s  $f16, $f12, $f10
/* 296C */ swc1   $f12, 0x70($sp)
/* 2970 */ jalr   $t9
/* 2974 */ swc1   $f16, 0x74($sp)
/* 2978 */ lw     $gp, 0x18($sp)
/* 297C */ mtc1   $v0, $f18
/* 2980 */ mtc1   $zero, $f0
/* 2984 */ lw     $at, GOT_ro($gp)
/* 2988 */ cvt.s.w $f4, $f18
/* 298C */ addiu  $t5, $zero, 0xBE
/* 2990 */ lwc1   $f6, %lo(ro_314)($at)
/* 2994 */ addiu  $t6, $zero, 0xFF
/* 2998 */ lui    $v1, 0x600
/* 299C */ addiu  $t7, $zero, 0x20
/* 29A0 */ mul.s  $f8, $f4, $f6
/* 29A4 */ addiu  $t8, $zero, 0x5FB4
/* 29A8 */ addiu  $t9, $zero, -0x3FFF
/* 29AC */ sw     $t5, 0x54($sp)
/* 29B0 */ sb     $t6, 0xAC($sp)
/* 29B4 */ ori    $v1, $v1, 0x100
/* 29B8 */ sh     $t7, 0x8E($sp)
/* 29BC */ swc1   $f8, 0x88($sp)
/* 29C0 */ sh     $zero, 0x5C($sp)
/* 29C4 */ sh     $t8, 0x5A($sp)
/* 29C8 */ sh     $t9, 0x58($sp)
/* 29CC */ swc1   $f0, 0x64($sp)
/* 29D0 */ swc1   $f0, 0x68($sp)
/* 29D4 */ b      .L30AC
/* 29D8 */ swc1   $f0, 0x6C($sp)
.L29DC:
/* 29DC */ lw     $t9, GOT_func_800155C4($gp)
/* 29E0 */ addiu  $a0, $zero, -0x64
/* 29E4 */ addiu  $a1, $zero, 0x64
/* 29E8 */ jalr   $t9
/* 29EC */ nop
/* 29F0 */ lw     $gp, 0x18($sp)
/* 29F4 */ mtc1   $v0, $f10
/* 29F8 */ or     $a0, $zero, $zero
/* 29FC */ lw     $at, GOT_ro($gp)
/* 2A00 */ cvt.s.w $f16, $f10
/* 2A04 */ lw     $t9, GOT_func_800155C4($gp)
/* 2A08 */ lwc1   $f18, %lo(ro_318)($at)
/* 2A0C */ addiu  $a1, $zero, 0x3E8
/* 2A10 */ mul.s  $f4, $f16, $f18
/* 2A14 */ jalr   $t9
/* 2A18 */ swc1   $f4, 0x7C($sp)
/* 2A1C */ lw     $gp, 0x18($sp)
/* 2A20 */ mtc1   $v0, $f6
/* 2A24 */ addiu  $a0, $zero, -0x64
/* 2A28 */ lw     $at, GOT_ro($gp)
/* 2A2C */ cvt.s.w $f8, $f6
/* 2A30 */ lw     $t9, GOT_func_800155C4($gp)
/* 2A34 */ lwc1   $f10, %lo(ro_31C)($at)
/* 2A38 */ addiu  $a1, $zero, 0x64
/* 2A3C */ mul.s  $f16, $f8, $f10
/* 2A40 */ jalr   $t9
/* 2A44 */ swc1   $f16, 0x80($sp)
/* 2A48 */ lw     $gp, 0x18($sp)
/* 2A4C */ mtc1   $v0, $f18
/* 2A50 */ addiu  $a0, $zero, -0x28
/* 2A54 */ lw     $at, GOT_ro($gp)
/* 2A58 */ cvt.s.w $f4, $f18
/* 2A5C */ lw     $t9, GOT_func_800155C4($gp)
/* 2A60 */ lwc1   $f6, %lo(ro_320)($at)
/* 2A64 */ addiu  $a1, $zero, 0x28
/* 2A68 */ mul.s  $f8, $f4, $f6
/* 2A6C */ jalr   $t9
/* 2A70 */ swc1   $f8, 0x84($sp)
/* 2A74 */ lw     $gp, 0x18($sp)
/* 2A78 */ mtc1   $v0, $f10
/* 2A7C */ addiu  $a0, $zero, 0x1F4
/* 2A80 */ lw     $at, GOT_ro($gp)
/* 2A84 */ cvt.s.w $f16, $f10
/* 2A88 */ lw     $t9, GOT_func_800155C4($gp)
/* 2A8C */ lwc1   $f18, %lo(ro_324)($at)
/* 2A90 */ addiu  $a1, $zero, 0x258
/* 2A94 */ mul.s  $f12, $f16, $f18
/* 2A98 */ jalr   $t9
/* 2A9C */ swc1   $f12, 0x70($sp)
/* 2AA0 */ lw     $gp, 0x18($sp)
/* 2AA4 */ mtc1   $v0, $f4
/* 2AA8 */ addiu  $a0, $zero, -0x28
/* 2AAC */ lw     $at, GOT_ro($gp)
/* 2AB0 */ cvt.s.w $f6, $f4
/* 2AB4 */ lw     $t9, GOT_func_800155C4($gp)
/* 2AB8 */ lwc1   $f8, %lo(ro_328)($at)
/* 2ABC */ addiu  $a1, $zero, 0x28
/* 2AC0 */ mul.s  $f10, $f6, $f8
/* 2AC4 */ jalr   $t9
/* 2AC8 */ swc1   $f10, 0x74($sp)
/* 2ACC */ lw     $gp, 0x18($sp)
/* 2AD0 */ mtc1   $v0, $f16
/* 2AD4 */ lui    $t2, 0x30
/* 2AD8 */ lw     $at, GOT_ro($gp)
/* 2ADC */ cvt.s.w $f18, $f16
/* 2AE0 */ addiu  $t0, $zero, 0x15E
/* 2AE4 */ lwc1   $f4, %lo(ro_32C)($at)
/* 2AE8 */ lw     $at, GOT_ro($gp)
/* 2AEC */ addiu  $t1, $zero, 0xFF
/* 2AF0 */ ori    $t2, $t2, 0x20
/* 2AF4 */ mul.s  $f6, $f18, $f4
/* 2AF8 */ lwc1   $f8, %lo(ro_330)($at)
/* 2AFC */ lui    $v1, 0x300
/* 2B00 */ ori    $t3, $zero, 0xFFFF
/* 2B04 */ ori    $t4, $zero, 0xFFFF
/* 2B08 */ ori    $t5, $zero, 0xFFFF
/* 2B0C */ addiu  $t6, $zero, 0x63BF
/* 2B10 */ addiu  $t7, $zero, 0x9E7
/* 2B14 */ addiu  $t8, $zero, 0x3E8
/* 2B18 */ addiu  $t9, $zero, 0x23B
/* 2B1C */ swc1   $f6, 0x78($sp)
/* 2B20 */ sw     $t0, 0x54($sp)
/* 2B24 */ sb     $t1, 0xAC($sp)
/* 2B28 */ sw     $t2, 0x94($sp)
/* 2B2C */ ori    $v1, $v1, 0x8000
/* 2B30 */ sh     $t3, 0xA4($sp)
/* 2B34 */ sh     $t4, 0xA6($sp)
/* 2B38 */ sh     $t5, 0xA8($sp)
/* 2B3C */ sw     $t6, 0x98($sp)
/* 2B40 */ sw     $t7, 0x9C($sp)
/* 2B44 */ sw     $t8, 0xA0($sp)
/* 2B48 */ sh     $t9, 0x8E($sp)
/* 2B4C */ b      .L30AC
/* 2B50 */ swc1   $f8, 0x88($sp)
.L2B54:
/* 2B54 */ lw     $t9, GOT_func_800155C4($gp)
/* 2B58 */ addiu  $a0, $zero, -0x2BC
/* 2B5C */ addiu  $a1, $zero, 0x2BC
/* 2B60 */ jalr   $t9
/* 2B64 */ nop
/* 2B68 */ lw     $gp, 0x18($sp)
/* 2B6C */ mtc1   $v0, $f10
/* 2B70 */ addiu  $a0, $zero, -0x2BC
/* 2B74 */ lw     $at, GOT_ro($gp)
/* 2B78 */ cvt.s.w $f16, $f10
/* 2B7C */ lw     $t9, GOT_func_800155C4($gp)
/* 2B80 */ lwc1   $f18, %lo(ro_334)($at)
/* 2B84 */ addiu  $a1, $zero, 0x2BC
/* 2B88 */ mul.s  $f4, $f16, $f18
/* 2B8C */ jalr   $t9
/* 2B90 */ swc1   $f4, 0x7C($sp)
/* 2B94 */ lw     $gp, 0x18($sp)
/* 2B98 */ mtc1   $v0, $f6
/* 2B9C */ addiu  $a0, $zero, 0x1F4
/* 2BA0 */ lw     $at, GOT_ro($gp)
/* 2BA4 */ cvt.s.w $f8, $f6
/* 2BA8 */ lw     $t9, GOT_func_800155C4($gp)
/* 2BAC */ lwc1   $f10, %lo(ro_338)($at)
/* 2BB0 */ addiu  $a1, $zero, 0x258
/* 2BB4 */ mul.s  $f16, $f8, $f10
/* 2BB8 */ jalr   $t9
/* 2BBC */ swc1   $f16, 0x84($sp)
/* 2BC0 */ lw     $gp, 0x18($sp)
/* 2BC4 */ mtc1   $v0, $f18
/* 2BC8 */ addiu  $t0, $zero, 0x96
/* 2BCC */ lw     $at, GOT_ro($gp)
/* 2BD0 */ cvt.s.w $f4, $f18
/* 2BD4 */ addiu  $t1, $zero, 0xFF
/* 2BD8 */ lwc1   $f6, %lo(ro_33C)($at)
/* 2BDC */ lw     $at, GOT_ro($gp)
/* 2BE0 */ lui    $t2, 0x20
/* 2BE4 */ lui    $v1, 0x200
/* 2BE8 */ mul.s  $f8, $f4, $f6
/* 2BEC */ lwc1   $f10, %lo(ro_340)($at)
/* 2BF0 */ addiu  $t3, $zero, 0x23B
/* 2BF4 */ sw     $t0, 0x54($sp)
/* 2BF8 */ sb     $t1, 0xAC($sp)
/* 2BFC */ sw     $t2, 0x94($sp)
/* 2C00 */ ori    $v1, $v1, 0x200
/* 2C04 */ swc1   $f8, 0x74($sp)
/* 2C08 */ sh     $t3, 0x8E($sp)
/* 2C0C */ b      .L30AC
/* 2C10 */ swc1   $f10, 0x88($sp)
.L2C14:
/* 2C14 */ lw     $t9, GOT_func_800155C4($gp)
/* 2C18 */ addiu  $a0, $zero, -0x2BC
/* 2C1C */ addiu  $a1, $zero, 0x2BC
/* 2C20 */ jalr   $t9
/* 2C24 */ nop
/* 2C28 */ lw     $gp, 0x18($sp)
/* 2C2C */ mtc1   $v0, $f16
/* 2C30 */ addiu  $a0, $zero, -0x2BC
/* 2C34 */ lw     $at, GOT_ro($gp)
/* 2C38 */ cvt.s.w $f18, $f16
/* 2C3C */ lw     $t9, GOT_func_800155C4($gp)
/* 2C40 */ lwc1   $f4, %lo(ro_344)($at)
/* 2C44 */ addiu  $a1, $zero, 0x2BC
/* 2C48 */ mul.s  $f6, $f18, $f4
/* 2C4C */ jalr   $t9
/* 2C50 */ swc1   $f6, 0x7C($sp)
/* 2C54 */ lw     $gp, 0x18($sp)
/* 2C58 */ mtc1   $v0, $f8
/* 2C5C */ addiu  $a0, $zero, 0x1F4
/* 2C60 */ lw     $at, GOT_ro($gp)
/* 2C64 */ cvt.s.w $f10, $f8
/* 2C68 */ lw     $t9, GOT_func_800155C4($gp)
/* 2C6C */ lwc1   $f16, %lo(ro_348)($at)
/* 2C70 */ addiu  $a1, $zero, 0x258
/* 2C74 */ mul.s  $f18, $f10, $f16
/* 2C78 */ jalr   $t9
/* 2C7C */ swc1   $f18, 0x84($sp)
/* 2C80 */ lw     $gp, 0x18($sp)
/* 2C84 */ mtc1   $v0, $f4
/* 2C88 */ addiu  $a0, $zero, 0x1E
/* 2C8C */ lw     $at, GOT_ro($gp)
/* 2C90 */ cvt.s.w $f6, $f4
/* 2C94 */ lw     $t9, GOT_func_800155C4($gp)
/* 2C98 */ lwc1   $f8, %lo(ro_34C)($at)
/* 2C9C */ addiu  $a1, $zero, 0x32
/* 2CA0 */ mul.s  $f10, $f6, $f8
/* 2CA4 */ jalr   $t9
/* 2CA8 */ swc1   $f10, 0x74($sp)
/* 2CAC */ lw     $gp, 0x18($sp)
/* 2CB0 */ mtc1   $v0, $f16
/* 2CB4 */ lui    $v1, 0x8
/* 2CB8 */ lw     $at, GOT_ro($gp)
/* 2CBC */ cvt.s.w $f18, $f16
/* 2CC0 */ lw     $t9, GOT_func_800155C4($gp)
/* 2CC4 */ lwc1   $f4, %lo(ro_350)($at)
/* 2CC8 */ addiu  $t4, $zero, 0x96
/* 2CCC */ addiu  $t5, $zero, 0x9B
/* 2CD0 */ addiu  $t6, $zero, 0x20
/* 2CD4 */ mul.s  $f6, $f18, $f4
/* 2CD8 */ ori    $v1, $v1, 0x100
/* 2CDC */ sw     $t4, 0x54($sp)
/* 2CE0 */ sb     $t5, 0xAC($sp)
/* 2CE4 */ sw     $t6, 0x94($sp)
/* 2CE8 */ sw     $v1, 0x90($sp)
/* 2CEC */ or     $a0, $zero, $zero
/* 2CF0 */ swc1   $f6, 0x88($sp)
/* 2CF4 */ jalr   $t9
/* 2CF8 */ addiu  $a1, $zero, 0x7530
/* 2CFC */ lw     $gp, 0x18($sp)
/* 2D00 */ addiu  $t7, $v0, 0x63BF
/* 2D04 */ sh     $t7, 0xA4($sp)
/* 2D08 */ lw     $t9, GOT_func_800155C4($gp)
/* 2D0C */ addiu  $a0, $zero, 0x1
/* 2D10 */ addiu  $a1, $zero, 0x3
/* 2D14 */ jalr   $t9
/* 2D18 */ nop
/* 2D1C */ lhu    $t8, 0xA4($sp)
/* 2D20 */ lw     $gp, 0x18($sp)
/* 2D24 */ sh     $zero, 0xA8($sp)
/* 2D28 */ div    $zero, $t8, $v0
/* 2D2C */ mflo   $t9
/* 2D30 */ sh     $t9, 0xA6($sp)
/* 2D34 */ lw     $t9, GOT_func_800155C4($gp)
/* 2D38 */ bnez   $v0, .L2D44
/* 2D3C */ nop
/* 2D40 */ break  7
.L2D44:
/* 2D44 */ addiu  $at, $zero, -0x1
/* 2D48 */ bne    $v0, $at, .L2D5C
/* 2D4C */ lui    $at, 0x8000
/* 2D50 */ bne    $t8, $at, .L2D5C
/* 2D54 */ nop
/* 2D58 */ break  6
.L2D5C:
/* 2D5C */ or     $a0, $zero, $zero
/* 2D60 */ jalr   $t9
/* 2D64 */ addiu  $a1, $zero, 0x2710
/* 2D68 */ lw     $gp, 0x18($sp)
/* 2D6C */ sw     $v0, 0x98($sp)
/* 2D70 */ addiu  $a0, $zero, 0x1
/* 2D74 */ lw     $t9, GOT_func_800155C4($gp)
/* 2D78 */ addiu  $a1, $zero, 0x3
/* 2D7C */ jalr   $t9
/* 2D80 */ nop
/* 2D84 */ lw     $t0, 0x98($sp)
/* 2D88 */ addiu  $t2, $zero, 0x60
/* 2D8C */ lw     $gp, 0x18($sp)
/* 2D90 */ div    $zero, $t0, $v0
/* 2D94 */ mflo   $t1
/* 2D98 */ sw     $t1, 0x9C($sp)
/* 2D9C */ bnez   $v0, .L2DA8
/* 2DA0 */ nop
/* 2DA4 */ break  7
.L2DA8:
/* 2DA8 */ addiu  $at, $zero, -0x1
/* 2DAC */ bne    $v0, $at, .L2DC0
/* 2DB0 */ lui    $at, 0x8000
/* 2DB4 */ bne    $t0, $at, .L2DC0
/* 2DB8 */ nop
/* 2DBC */ break  6
.L2DC0:
/* 2DC0 */ sw     $zero, 0xA0($sp)
/* 2DC4 */ sh     $t2, 0x8E($sp)
/* 2DC8 */ b      .L30AC
/* 2DCC */ lw     $v1, 0x90($sp)
.L2DD0:
/* 2DD0 */ lw     $t9, GOT_func_800155C4($gp)
/* 2DD4 */ addiu  $a0, $zero, -0xC8
/* 2DD8 */ addiu  $a1, $zero, 0xC8
/* 2DDC */ jalr   $t9
/* 2DE0 */ nop
/* 2DE4 */ lw     $gp, 0x18($sp)
/* 2DE8 */ mtc1   $v0, $f8
/* 2DEC */ addiu  $a0, $zero, -0xC8
/* 2DF0 */ lw     $at, GOT_ro($gp)
/* 2DF4 */ cvt.s.w $f10, $f8
/* 2DF8 */ lw     $t9, GOT_func_800155C4($gp)
/* 2DFC */ lwc1   $f16, %lo(ro_354)($at)
/* 2E00 */ addiu  $a1, $zero, 0xC8
/* 2E04 */ mul.s  $f18, $f10, $f16
/* 2E08 */ jalr   $t9
/* 2E0C */ swc1   $f18, 0x84($sp)
/* 2E10 */ lw     $gp, 0x18($sp)
/* 2E14 */ mtc1   $v0, $f4
/* 2E18 */ addiu  $a0, $zero, 0xC8
/* 2E1C */ lw     $at, GOT_ro($gp)
/* 2E20 */ cvt.s.w $f6, $f4
/* 2E24 */ lw     $t9, GOT_func_800155C4($gp)
/* 2E28 */ lwc1   $f8, %lo(ro_358)($at)
/* 2E2C */ addiu  $a1, $zero, 0x320
/* 2E30 */ mul.s  $f10, $f6, $f8
/* 2E34 */ jalr   $t9
/* 2E38 */ swc1   $f10, 0x80($sp)
/* 2E3C */ lw     $gp, 0x18($sp)
/* 2E40 */ mtc1   $v0, $f16
/* 2E44 */ or     $a0, $zero, $zero
/* 2E48 */ lw     $at, GOT_ro($gp)
/* 2E4C */ cvt.s.w $f18, $f16
/* 2E50 */ lw     $t9, GOT_func_800155C4($gp)
/* 2E54 */ lwc1   $f4, %lo(ro_35C)($at)
/* 2E58 */ addiu  $a1, $zero, 0x1
/* 2E5C */ mul.s  $f6, $f18, $f4
/* 2E60 */ jalr   $t9
/* 2E64 */ swc1   $f6, 0x78($sp)
/* 2E68 */ beqz   $v0, .L2E84
/* 2E6C */ lw     $gp, 0x18($sp)
/* 2E70 */ lui    $at, 0xBF80
/* 2E74 */ mtc1   $at, $f10
/* 2E78 */ lwc1   $f8, 0x78($sp)
/* 2E7C */ mul.s  $f16, $f8, $f10
/* 2E80 */ swc1   $f16, 0x78($sp)
.L2E84:
/* 2E84 */ lw     $t9, GOT_func_800155C4($gp)
/* 2E88 */ addiu  $a0, $zero, 0xC8
/* 2E8C */ addiu  $a1, $zero, 0x320
/* 2E90 */ jalr   $t9
/* 2E94 */ nop
/* 2E98 */ lw     $gp, 0x18($sp)
/* 2E9C */ mtc1   $v0, $f18
/* 2EA0 */ or     $a0, $zero, $zero
/* 2EA4 */ lw     $at, GOT_ro($gp)
/* 2EA8 */ cvt.s.w $f4, $f18
/* 2EAC */ lw     $t9, GOT_func_800155C4($gp)
/* 2EB0 */ lwc1   $f6, %lo(ro_360)($at)
/* 2EB4 */ addiu  $a1, $zero, 0x1
/* 2EB8 */ mul.s  $f8, $f4, $f6
/* 2EBC */ jalr   $t9
/* 2EC0 */ swc1   $f8, 0x74($sp)
/* 2EC4 */ beqz   $v0, .L2EE0
/* 2EC8 */ lw     $gp, 0x18($sp)
/* 2ECC */ lui    $at, 0xBF80
/* 2ED0 */ mtc1   $at, $f16
/* 2ED4 */ lwc1   $f10, 0x74($sp)
/* 2ED8 */ mul.s  $f18, $f10, $f16
/* 2EDC */ swc1   $f18, 0x74($sp)
.L2EE0:
/* 2EE0 */ lw     $at, GOT_ro($gp)
/* 2EE4 */ lw     $t9, GOT_func_800155C4($gp)
/* 2EE8 */ or     $a0, $zero, $zero
/* 2EEC */ lwc1   $f4, %lo(ro_364)($at)
/* 2EF0 */ addiu  $a1, $zero, 0x1E
/* 2EF4 */ jalr   $t9
/* 2EF8 */ swc1   $f4, 0x88($sp)
/* 2EFC */ addiu  $t3, $v0, 0x14
/* 2F00 */ addiu  $t4, $zero, 0xFF
/* 2F04 */ lui    $t5, 0x20
/* 2F08 */ lui    $v1, 0x200
/* 2F0C */ addiu  $t6, $zero, 0x23B
/* 2F10 */ sw     $t3, 0x54($sp)
/* 2F14 */ lw     $gp, 0x18($sp)
/* 2F18 */ sb     $t4, 0xAC($sp)
/* 2F1C */ sw     $t5, 0x94($sp)
/* 2F20 */ ori    $v1, $v1, 0x200
/* 2F24 */ b      .L30AC
/* 2F28 */ sh     $t6, 0x8E($sp)
.L2F2C:
/* 2F2C */ lw     $t9, GOT_func_800155C4($gp)
/* 2F30 */ lui    $at, 0x4302
/* 2F34 */ mtc1   $at, $f6
/* 2F38 */ addiu  $a0, $zero, -0x3E8
/* 2F3C */ addiu  $a1, $zero, 0x3E8
/* 2F40 */ jalr   $t9
/* 2F44 */ swc1   $f6, 0x80($sp)
/* 2F48 */ lw     $gp, 0x18($sp)
/* 2F4C */ mtc1   $v0, $f8
/* 2F50 */ addiu  $a0, $zero, -0xC8
/* 2F54 */ lw     $at, GOT_ro($gp)
/* 2F58 */ cvt.s.w $f10, $f8
/* 2F5C */ lw     $t9, GOT_func_800155C4($gp)
/* 2F60 */ lwc1   $f16, %lo(ro_368)($at)
/* 2F64 */ addiu  $a1, $zero, 0xC8
/* 2F68 */ mul.s  $f18, $f10, $f16
/* 2F6C */ jalr   $t9
/* 2F70 */ swc1   $f18, 0x7C($sp)
/* 2F74 */ lw     $gp, 0x18($sp)
/* 2F78 */ mtc1   $v0, $f4
/* 2F7C */ lwc1   $f16, 0x7C($sp)
/* 2F80 */ lw     $at, GOT_ro($gp)
/* 2F84 */ cvt.s.w $f6, $f4
/* 2F88 */ lw     $t9, GOT_func_800155C4($gp)
/* 2F8C */ lwc1   $f8, %lo(ro_36C)($at)
/* 2F90 */ lw     $at, GOT_ro($gp)
/* 2F94 */ addiu  $a0, $zero, 0x1
/* 2F98 */ addiu  $a1, $zero, 0x6
/* 2F9C */ mul.s  $f10, $f6, $f8
/* 2FA0 */ lwc1   $f18, %lo(ro_370)($at)
/* 2FA4 */ mul.s  $f4, $f16, $f18
/* 2FA8 */ swc1   $f10, 0x84($sp)
/* 2FAC */ jalr   $t9
/* 2FB0 */ swc1   $f4, 0x80($sp)
/* 2FB4 */ lw     $gp, 0x18($sp)
/* 2FB8 */ mtc1   $v0, $f6
/* 2FBC */ addiu  $t7, $zero, 0x82
/* 2FC0 */ lw     $at, GOT_ro($gp)
/* 2FC4 */ cvt.s.w $f8, $f6
/* 2FC8 */ addiu  $t8, $zero, 0xFF
/* 2FCC */ lwc1   $f10, %lo(ro_374)($at)
/* 2FD0 */ lui    $t9, 0x20
/* 2FD4 */ addiu  $t0, $zero, 0x20
/* 2FD8 */ sw     $t7, 0x54($sp)
/* 2FDC */ mul.s  $f16, $f8, $f10
/* 2FE0 */ sb     $t8, 0xAC($sp)
/* 2FE4 */ lui    $v1, 0x100
/* 2FE8 */ sw     $t9, 0x94($sp)
/* 2FEC */ sh     $t0, 0x8E($sp)
/* 2FF0 */ b      .L30AC
/* 2FF4 */ swc1   $f16, 0x88($sp)
.L2FF8:
/* 2FF8 */ lw     $t9, GOT_func_800155C4($gp)
/* 2FFC */ addiu  $a0, $zero, -0xBB8
/* 3000 */ addiu  $a1, $zero, 0xBB8
/* 3004 */ jalr   $t9
/* 3008 */ nop
/* 300C */ lw     $gp, 0x18($sp)
/* 3010 */ mtc1   $v0, $f18
/* 3014 */ addiu  $a0, $zero, -0xBB8
/* 3018 */ lw     $at, GOT_ro($gp)
/* 301C */ cvt.s.w $f4, $f18
/* 3020 */ lw     $t9, GOT_func_800155C4($gp)
/* 3024 */ lwc1   $f6, %lo(ro_378)($at)
/* 3028 */ addiu  $a1, $zero, 0xBB8
/* 302C */ mul.s  $f8, $f4, $f6
/* 3030 */ jalr   $t9
/* 3034 */ swc1   $f8, 0x7C($sp)
/* 3038 */ lw     $gp, 0x18($sp)
/* 303C */ mtc1   $v0, $f10
/* 3040 */ addiu  $a0, $zero, 0x1
/* 3044 */ lw     $at, GOT_ro($gp)
/* 3048 */ cvt.s.w $f16, $f10
/* 304C */ lw     $t9, GOT_func_800155C4($gp)
/* 3050 */ lwc1   $f18, %lo(ro_37C)($at)
/* 3054 */ addiu  $a1, $zero, 0x4
/* 3058 */ mul.s  $f4, $f16, $f18
/* 305C */ jalr   $t9
/* 3060 */ swc1   $f4, 0x84($sp)
/* 3064 */ lw     $gp, 0x18($sp)
/* 3068 */ mtc1   $v0, $f6
/* 306C */ addiu  $t1, $zero, 0x5A
/* 3070 */ lw     $at, GOT_ro($gp)
/* 3074 */ cvt.s.w $f8, $f6
/* 3078 */ addiu  $t2, $zero, 0xFF
/* 307C */ lwc1   $f10, %lo(ro_380)($at)
/* 3080 */ lui    $v1, 0xA10
/* 3084 */ addiu  $t3, $zero, 0x56
/* 3088 */ sw     $t1, 0x54($sp)
/* 308C */ mul.s  $f16, $f8, $f10
/* 3090 */ sb     $t2, 0xAC($sp)
/* 3094 */ ori    $v1, $v1, 0x100
/* 3098 */ sh     $t3, 0x8E($sp)
/* 309C */ b      .L30AC
/* 30A0 */ swc1   $f16, 0x88($sp)
.L30A4:
/* 30A4 */ b      .L3174
/* 30A8 */ addiu  $v0, $zero, -0x1
.L30AC:
/* 30AC */ lw     $t4, 0xBC($sp)
/* 30B0 */ or     $v1, $v1, $t4
/* 30B4 */ andi   $v0, $v1, 0x1
/* 30B8 */ beqz   $v0, .L30D8
/* 30BC */ sw     $v1, 0x90($sp)
/* 30C0 */ andi   $t5, $v1, 0x2
/* 30C4 */ beqz   $t5, .L30D8
/* 30C8 */ sw     $v1, 0x90($sp)
/* 30CC */ xori   $t6, $v1, 0x2
/* 30D0 */ andi   $v0, $t6, 0x1
/* 30D4 */ sw     $t6, 0x90($sp)
.L30D8:
/* 30D8 */ beqz   $v0, .L3150
/* 30DC */ lw     $t7, 0x28($sp)
/* 30E0 */ beqz   $t7, .L311C
/* 30E4 */ lw     $t8, 0x4C($sp)
/* 30E8 */ lwc1   $f18, 0x7C($sp)
/* 30EC */ lwc1   $f4, 0x64($sp)
/* 30F0 */ lwc1   $f8, 0x80($sp)
/* 30F4 */ lwc1   $f10, 0x68($sp)
/* 30F8 */ add.s  $f6, $f18, $f4
/* 30FC */ lwc1   $f4, 0x6C($sp)
/* 3100 */ lwc1   $f18, 0x84($sp)
/* 3104 */ add.s  $f16, $f8, $f10
/* 3108 */ swc1   $f6, 0x7C($sp)
/* 310C */ add.s  $f6, $f18, $f4
/* 3110 */ swc1   $f16, 0x80($sp)
/* 3114 */ b      .L3150
/* 3118 */ swc1   $f6, 0x84($sp)
.L311C:
/* 311C */ beqz   $t8, .L3150
/* 3120 */ lwc1   $f8, 0x7C($sp)
/* 3124 */ lwc1   $f10, 0x18($t8)
/* 3128 */ lwc1   $f18, 0x80($sp)
/* 312C */ add.s  $f16, $f8, $f10
/* 3130 */ lwc1   $f8, 0x84($sp)
/* 3134 */ swc1   $f16, 0x7C($sp)
/* 3138 */ lwc1   $f4, 0x1C($t8)
/* 313C */ add.s  $f6, $f18, $f4
/* 3140 */ swc1   $f6, 0x80($sp)
/* 3144 */ lwc1   $f10, 0x20($t8)
/* 3148 */ add.s  $f16, $f8, $f10
/* 314C */ swc1   $f16, 0x84($sp)
.L3150:
/* 3150 */ lw     $t9, GOT_D_8008C9B4($gp)
/* 3154 */ addiu  $a0, $sp, 0x4C
/* 3158 */ addiu  $a1, $zero, -0x1
/* 315C */ lw     $t9, 0x0($t9)
/* 3160 */ lw     $t0, 0x0($t9)
/* 3164 */ lw     $t9, 0x8($t0)  # D_8008C9B4[1]
/* 3168 */ jalr   $t9
/* 316C */ nop
/* 3170 */ lw     $gp, 0x18($sp)
.L3174:
/* 3174 */ lw     $ra, 0x1C($sp)
/* 3178 */ addiu  $sp, $sp, 0xB0
/* 317C */ jr     $ra
/* 3180 */ nop
/* 3184 */ nop
/* 3188 */ nop
/* 318C */ nop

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
    .gpword .L99C
    .gpword .LA00
    .gpword .LAC4
    .gpword .LB8C
    .gpword .LC54
    .gpword .LD7C
    .gpword .LDB4
    .gpword .LF04
    .gpword .L104C
    .gpword .L10AC
    .gpword .L113C
    .gpword .L11A8
    .gpword .L1210
    .gpword .L1258
    .gpword .L128C
    .gpword .L12BC
    .gpword .L12F4
    .gpword .L13CC
    .gpword .L14FC
    .gpword .L1534
    .gpword .L1624
    .gpword .L17BC
    .gpword .L18E0
    .gpword .L1B20
    .gpword .L1B68
    .gpword .L1B9C
    .gpword .L1E48
    .gpword .L24A0
    .gpword .L25BC
    .gpword .L2730
    .gpword .L238C
    .gpword .L1F14
    .gpword .L204C
    .gpword .L2150
    .gpword .L2280
    .gpword .L1C98
    .gpword .L1DE4
    .gpword .L30A4
    .gpword .L1AA4
    .gpword .L30A4
    .gpword .L2FF8
    .gpword .L28A8
    .gpword .L2F2C
    .gpword .L132C
    .gpword .L135C
    .gpword .L1394
    .gpword .L30A4
    .gpword .L29DC
    .gpword .L2B54
    .gpword .L2C14
    .gpword .L2DD0
    .gpword .L960
    .gpword .L7AC
    .gpword .L6F8
    .gpword .L860
    .gpword .L5C0
    .gpword .L348
    .gpword .L434
    .gpword .L4D8
ro_108:
    .word 0x3DCCCCCD  # 0.1f
ro_10C:
    .word 0x3CB43958  # 0.022f
ro_110:
    .word 0x3CB43958  # 0.022f
ro_114:
    .word 0x366AE18B  # 3.5e-06f
ro_118:
    .word 0x3792CCF7  # 1.75e-05f
ro_11C:
    .word 0x3C23D70A  # 0.01f
ro_120:
    .word 0x3C23D70A  # 0.01f
ro_124:
    .word 0x3851B717  # 5e-05f
ro_128:
    .word 0x3C23D70A  # 0.01f
ro_12C:
    .word 0x3C23D70A  # 0.01f
ro_130:
    .word 0x3C23D70A  # 0.01f
ro_134:
    .word 0x3C23D70A  # 0.01f
ro_138:
    .word 0x3BA3D70A  # 0.005f
ro_13C:
    .word 0x3C03126F  # 0.008f
ro_140:
    .word 0x3951B717  # 0.0002f
ro_144:
    .word 0x3DCCCCCD  # 0.1f
ro_148:
    .word 0x3C03126F  # 0.008f
ro_14C:
    .word 0x3B727BB3  # 0.0037f
ro_150:
    .word 0x3D4CCCCD  # 0.05f
ro_154:
    .word 0x3A83126F  # 0.001f
ro_158:
    .word 0x3D23D70A  # 0.04f
ro_15C:
    .word 0x3D851EB8  # 0.065f
ro_160:
    .word 0x3D4CCCCD  # 0.05f
ro_164:
    .word 0x3D851EB8  # 0.065f
ro_168:
    .word 0x3C23D70A  # 0.01f
ro_16C:
    .word 0x3C23D70A  # 0.01f
ro_170:
    .word 0x3C23D70A  # 0.01f
ro_174:
    .word 0x3AC49BA6  # 0.0015f
ro_178:
    .word 0x3AEBEDFA  # 0.0018f
ro_17C:
    .word 0x3DCCCCCD  # 0.1f
ro_180:
    .word 0x3DCCCCCD  # 0.1f
ro_184:
    .word 0x3A03126F  # 0.0005f
ro_188:
    .word 0x3D3851EC  # 0.045f
ro_18C:
    .word 0x3A03126F  # 0.0005f
ro_190:
    .word 0x3C54FDF4  # 0.013f
ro_194:
    .word 0x3DCCCCCD  # 0.1f
ro_198:
    .word 0x3DCCCCCD  # 0.1f
ro_19C:
    .word 0x3BC49BA6  # 0.006f
ro_1A0:
    .word 0x3C75C28F  # 0.015f
ro_1A4:
    .word 0x3BC49BA6  # 0.006f
ro_1A8:
    .word 0x3C23D70A  # 0.01f
ro_1AC:
    .word 0x3F4CCCCD  # 0.8f
ro_1B0:
    .word 0x3D0F5C29  # 0.035f
ro_1B4:
    .word 0x360637BD  # 2e-06f
ro_1B8:
    .word 0x3A378034  # 0.0007f
ro_1BC:
    .word 0x360637BD  # 2e-06f
ro_1C0:
    .word 0x3A9D4952  # 0.0012f
ro_1C4:
    .word 0x360637BD  # 2e-06f
ro_1C8:
    .word 0x3A9D4952  # 0.0012f
ro_1CC:
    .word 0x3A1D4952  # 0.0006f
ro_1D0:
    .word 0x3AD1B717  # 0.0016f
ro_1D4:
    .word 0x3BC49BA6  # 0.006f
ro_1D8:
    .word 0x3B102DE0  # 0.0022f
ro_1DC:
    .word 0x3C03126F  # 0.008f
ro_1E0:
    .word 0x3BC49BA6  # 0.006f
ro_1E4:
    .word 0x3B102DE0  # 0.0022f
ro_1E8:
    .word 0x3C03126F  # 0.008f
ro_1EC:
    .word 0x3E4CCCCD  # 0.2f
ro_1F0:
    .word 0x3E4CCCCD  # 0.2f
ro_1F4:
    .word 0x3D3851EC  # 0.045f
ro_1F8:
    .word 0x3C23D70A  # 0.01f
ro_1FC:
    .word 0x3CA3D70A  # 0.02f
ro_200:
    .word 0x3B51B717  # 0.0032f
ro_204:
    .word 0x3B51B717  # 0.0032f
ro_208:
    .word 0x3DCCCCCD  # 0.1f
ro_20C:
    .word 0x3DCCCCCD  # 0.1f
ro_210:
    .word 0x3C23D70A  # 0.01f
ro_214:
    .word 0x3E4CCCCD  # 0.2f
ro_218:
    .word 0x39F66A55  # 0.00047f
ro_21C:
    .word 0x3C23D70A  # 0.01f
ro_220:
    .word 0x3CF5C28F  # 0.03f
ro_224:
    .word 0x3C23D70A  # 0.01f
ro_228:
    .word 0x39D1B717  # 0.0004f
ro_22C:
    .word 0x3A77B9E0  # 0.000945f
ro_230:
    .word 0x3C23D70A  # 0.01f
ro_234:
    .word 0xBCF5C28F  # -0.03f
ro_238:
    .word 0x3B03126F  # 0.002f
ro_23C:
    .word 0x3B03126F  # 0.002f
ro_240:
    .word 0x39220147  # 0.0001545f
ro_244:
    .word 0x3C23D70A  # 0.01f
ro_248:
    .word 0x3CF5C28F  # 0.03f
ro_24C:
    .word 0x3C23D70A  # 0.01f
ro_250:
    .word 0x39D1B717  # 0.0004f
ro_254:
    .word 0x3A77B9E0  # 0.000945f
ro_258:
    .word 0x3D23D70A  # 0.04f
ro_25C:
    .word 0x3D0F5C29  # 0.035f
ro_260:
    .word 0x3C83126F  # 0.016f
ro_264:
    .word 0x3CD4FDF4  # 0.026f
ro_268:
    .word 0x3FACCCCD  # 1.35f
ro_26C:
    .word 0x3EE66666  # 0.45f
ro_270:
    .word 0x3BA3D70A  # 0.005f
ro_274:
    .word 0x38D1B717  # 0.0001f
ro_278:
    .word 0x3A83126F  # 0.001f
ro_27C:
    .word 0x38D1B717  # 0.0001f
ro_280:
    .word 0x3A83126F  # 0.001f
ro_284:
    .word 0x38D1B717  # 0.0001f
ro_288:
    .word 0x3A83126F  # 0.001f
ro_28C:
    .word 0x3827C5AC  # 4e-05f
ro_290:
    .word 0x387BA882  # 6e-05f
ro_294:
    .word 0x3A83126F  # 0.001f
ro_298:
    .word 0x3BA3D70A  # 0.005f
ro_29C:
    .word 0x3C75C28F  # 0.015f
ro_2A0:
    .word 0x375A1A93  # 1.3e-05f
ro_2A4:
    .word 0x3ECCCCCD  # 0.4f
ro_2A8:
    .word 0x3ECCCCCD  # 0.4f
ro_2AC:
    .word 0x3ECCCCCD  # 0.4f
ro_2B0:
    .word 0x3ECCCCCD  # 0.4f
ro_2B4:
    .word 0x3DE76C8B  # 0.113f
ro_2B8:
    .word 0x3DF5C28F  # 0.12f
ro_2BC:
    .word 0x3DF5C28F  # 0.12f
ro_2C0:
    .word 0x3DF5C28F  # 0.12f
ro_2C4:
    .word 0x375A1A93  # 1.3e-05f
ro_2C8:
    .word 0x3DF5C28F  # 0.12f
ro_2CC:
    .word 0x3DF5C28F  # 0.12f
ro_2D0:
    .word 0x3DF5C28F  # 0.12f
ro_2D4:
    .word 0x375A1A93  # 1.3e-05f
ro_2D8:
    .word 0x36EAE18B  # 7e-06f
ro_2DC:
    .word 0x3F99999A  # 1.2f
ro_2E0:
    .word 0x3F99999A  # 1.2f
ro_2E4:
    .word 0x3F99999A  # 1.2f
ro_2E8:
    .word 0x388E9B39  # 6.8e-05f
ro_2EC:
    .word 0x3ECCCCCD  # 0.4f
ro_2F0:
    .word 0x3ECCCCCD  # 0.4f
ro_2F4:
    .word 0x3ECCCCCD  # 0.4f
ro_2F8:
    .word 0x387BA882  # 6e-05f
ro_2FC:
    .word 0x3C23D70A  # 0.01f
ro_300:
    .word 0xBDCCCCCD  # -0.1f
ro_304:
    .word 0x3F30A3D7  # 0.69f
ro_308:
    .word 0xBC23D70A  # -0.01f
ro_30C:
    .word 0xBE19999A  # -0.15f
ro_310:
    .word 0x3F30A3D7  # 0.69f
ro_314:
    .word 0x391D4952  # 0.00015f
ro_318:
    .word 0x3DCCCCCD  # 0.1f
ro_31C:
    .word 0x3DCCCCCD  # 0.1f
ro_320:
    .word 0x3DCCCCCD  # 0.1f
ro_324:
    .word 0x3CF5C28F  # 0.03f
ro_328:
    .word 0x3BD4FDF4  # 0.0065f
ro_32C:
    .word 0x3CF5C28F  # 0.03f
ro_330:
    .word 0x3C2C0831  # 0.0105f
ro_334:
    .word 0x3DCCCCCD  # 0.1f
ro_338:
    .word 0x3DCCCCCD  # 0.1f
ro_33C:
    .word 0x3BD4FDF4  # 0.0065f
ro_340:
    .word 0x3C2C0831  # 0.0105f
ro_344:
    .word 0x3DCCCCCD  # 0.1f
ro_348:
    .word 0x3DCCCCCD  # 0.1f
ro_34C:
    .word 0x3B23D70A  # 0.0025f
ro_350:
    .word 0x3B03126F  # 0.002f
ro_354:
    .word 0x3DCCCCCD  # 0.1f
ro_358:
    .word 0x3DCCCCCD  # 0.1f
ro_35C:
    .word 0x3BD4FDF4  # 0.0065f
ro_360:
    .word 0x3BD4FDF4  # 0.0065f
ro_364:
    .word 0x3C03126F  # 0.008f
ro_368:
    .word 0x3DCCCCCD  # 0.1f
ro_36C:
    .word 0x3C23D70A  # 0.01f
ro_370:
    .word 0x3F30A3D7  # 0.69f
ro_374:
    .word 0x39B78034  # 0.00035f
ro_378:
    .word 0x3C23D70A  # 0.01f
ro_37C:
    .word 0x3C23D70A  # 0.01f
ro_380:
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
