# DLL 38 (id 0x26): unk
# text 0x1140, rodata 0xF0, data 0x60, bss 0x0
.include "dll.inc"

dll_header 3, 1, 1
dll_ctor   dll38_ctor
dll_dtor   dll38_dtor
dll_export dll38_func_18  # 0
dll_export dll38_func_194  # 1
dll_export dll38_func_20  # 2
dll_header_end

dll_got
got_import D_8008C958, 0x10
got_import D_8008C950, 0x14
got_import func_80016110, 0x18
got_import func_800155C4, 0x1C
got_import func_80015DAC, 0x20
got_import D_8008C9B4, 0x24
dll_gp_relocs
    .word dll38_func_20
    .word dll38_func_194
dll_data_relocs
dll_got_end

dll_text

glabel dll38_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel dll38_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel dll38_func_18
/* 0018 */ jr     $ra
/* 001C */ nop

# export 2
glabel dll38_func_20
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
glabel dll38_func_194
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
/* 0238 */ b      .L1130
/* 023C */ addiu  $v0, $zero, -0x1
.L240:
/* 0240 */ lui    $at, 0x20
/* 0244 */ and    $t7, $t6, $at
/* 0248 */ beqz   $t7, .L2A0
/* 024C */ sw     $t7, 0x24($sp)
/* 0250 */ bnel   $a2, $zero, .L264
/* 0254 */ lwc1   $f16, 0xC($a2)
/* 0258 */ b      .L1130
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
/* 02A4 */ addiu  $t0, $a1, -0xC8
/* 02A8 */ addiu  $t2, $zero, -0x1
/* 02AC */ addiu  $t3, $zero, 0xFF
/* 02B0 */ ori    $t4, $zero, 0xFFFF
/* 02B4 */ ori    $t5, $zero, 0xFFFF
/* 02B8 */ ori    $t6, $zero, 0xFFFF
/* 02BC */ ori    $t7, $zero, 0xFFFF
/* 02C0 */ ori    $t8, $zero, 0xFFFF
/* 02C4 */ ori    $t9, $zero, 0xFFFF
/* 02C8 */ sltiu  $at, $t0, 0x10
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
/* 0318 */ swc1   $f0, 0x70($sp)
/* 031C */ swc1   $f0, 0x74($sp)
/* 0320 */ swc1   $f0, 0x78($sp)
/* 0324 */ beqz   $at, .L1060
/* 0328 */ swc1   $f0, 0x88($sp)
/* 032C */ lw     $at, GOT_ro($gp)
/* 0330 */ sll    $t0, $t0, 2
/* 0334 */ addu   $at, $at, $t0
/* 0338 */ lw     $t0, %lo(jtbl_1C)($at)
/* 033C */ addu   $t0, $t0, $gp
/* 0340 */ jr     $t0
/* 0344 */ nop
.L348:
/* 0348 */ lw     $t9, GOT_func_800155C4($gp)
/* 034C */ addiu  $a0, $zero, -0x6
/* 0350 */ addiu  $a1, $zero, 0x6
/* 0354 */ jalr   $t9
/* 0358 */ nop
/* 035C */ mtc1   $v0, $f8
/* 0360 */ lw     $gp, 0x18($sp)
/* 0364 */ addiu  $a0, $zero, -0x6
/* 0368 */ cvt.s.w $f10, $f8
/* 036C */ lw     $t9, GOT_func_800155C4($gp)
/* 0370 */ addiu  $a1, $zero, 0x6
/* 0374 */ jalr   $t9
/* 0378 */ swc1   $f10, 0x7C($sp)
/* 037C */ mtc1   $v0, $f16
/* 0380 */ lw     $gp, 0x18($sp)
/* 0384 */ addiu  $a0, $zero, -0x6
/* 0388 */ cvt.s.w $f18, $f16
/* 038C */ lw     $t9, GOT_func_800155C4($gp)
/* 0390 */ addiu  $a1, $zero, 0x6
/* 0394 */ jalr   $t9
/* 0398 */ swc1   $f18, 0x80($sp)
/* 039C */ mtc1   $v0, $f4
/* 03A0 */ lw     $gp, 0x18($sp)
/* 03A4 */ addiu  $a0, $zero, 0x4
/* 03A8 */ cvt.s.w $f6, $f4
/* 03AC */ lw     $t9, GOT_func_800155C4($gp)
/* 03B0 */ addiu  $a1, $zero, 0x8
/* 03B4 */ jalr   $t9
/* 03B8 */ swc1   $f6, 0x84($sp)
/* 03BC */ lw     $gp, 0x18($sp)
/* 03C0 */ mtc1   $v0, $f8
/* 03C4 */ addiu  $t1, $zero, 0x24
/* 03C8 */ lw     $at, GOT_ro($gp)
/* 03CC */ cvt.s.w $f10, $f8
/* 03D0 */ addiu  $t2, $zero, 0x41
/* 03D4 */ lwc1   $f16, %lo(ro_5C)($at)
/* 03D8 */ lui    $v1, 0x10
/* 03DC */ addiu  $t3, $zero, 0x61
/* 03E0 */ sw     $t1, 0x54($sp)
/* 03E4 */ mul.s  $f18, $f10, $f16
/* 03E8 */ sb     $t2, 0xAC($sp)
/* 03EC */ ori    $v1, $v1, 0x111
/* 03F0 */ sh     $t3, 0x8E($sp)
/* 03F4 */ b      .L1068
/* 03F8 */ swc1   $f18, 0x88($sp)
.L3FC:
/* 03FC */ lw     $v0, 0xC4($sp)
/* 0400 */ bnel   $v0, $zero, .L414
/* 0404 */ lwc1   $f4, 0x0($v0)
/* 0408 */ b      .L1130
/* 040C */ addiu  $v0, $zero, -0x1
/* 0410 */ lwc1   $f4, 0x0($v0)
.L414:
/* 0414 */ lw     $t9, GOT_func_800155C4($gp)
/* 0418 */ addiu  $a0, $zero, 0x4
/* 041C */ swc1   $f4, 0x70($sp)
/* 0420 */ lwc1   $f6, 0x4($v0)
/* 0424 */ addiu  $a1, $zero, 0x8
/* 0428 */ swc1   $f6, 0x74($sp)
/* 042C */ lwc1   $f8, 0x8($v0)
/* 0430 */ jalr   $t9
/* 0434 */ swc1   $f8, 0x78($sp)
/* 0438 */ lw     $gp, 0x18($sp)
/* 043C */ mtc1   $v0, $f10
/* 0440 */ addiu  $t4, $zero, 0x46
/* 0444 */ lw     $at, GOT_ro($gp)
/* 0448 */ cvt.s.w $f16, $f10
/* 044C */ addiu  $t5, $zero, 0x78
/* 0450 */ lwc1   $f18, %lo(ro_60)($at)
/* 0454 */ addiu  $t6, $zero, 0x24
/* 0458 */ lui    $v1, 0x18
/* 045C */ addiu  $t7, $zero, 0x5F
/* 0460 */ mul.s  $f4, $f16, $f18
/* 0464 */ sw     $t4, 0x54($sp)
/* 0468 */ sb     $t5, 0xAC($sp)
/* 046C */ sb     $t6, 0xAD($sp)
/* 0470 */ ori    $v1, $v1, 0x100
/* 0474 */ sh     $t7, 0x8E($sp)
/* 0478 */ b      .L1068
/* 047C */ swc1   $f4, 0x88($sp)
.L480:
/* 0480 */ bnez   $a2, .L490
/* 0484 */ nop
/* 0488 */ b      .L1130
/* 048C */ or     $v0, $zero, $zero
.L490:
/* 0490 */ lw     $t9, GOT_func_800155C4($gp)
/* 0494 */ addiu  $a0, $zero, -0x14
/* 0498 */ addiu  $a1, $zero, 0x14
/* 049C */ jalr   $t9
/* 04A0 */ sw     $a2, 0xB8($sp)
/* 04A4 */ lw     $gp, 0x18($sp)
/* 04A8 */ mtc1   $v0, $f6
/* 04AC */ addiu  $a0, $zero, 0xA
/* 04B0 */ lw     $at, GOT_ro($gp)
/* 04B4 */ cvt.s.w $f8, $f6
/* 04B8 */ lw     $t9, GOT_func_800155C4($gp)
/* 04BC */ lwc1   $f10, %lo(ro_64)($at)
/* 04C0 */ addiu  $a1, $zero, 0x14
/* 04C4 */ mul.s  $f16, $f8, $f10
/* 04C8 */ jalr   $t9
/* 04CC */ swc1   $f16, 0x70($sp)
/* 04D0 */ lw     $gp, 0x18($sp)
/* 04D4 */ mtc1   $v0, $f18
/* 04D8 */ addiu  $a0, $zero, 0x14
/* 04DC */ lw     $at, GOT_ro($gp)
/* 04E0 */ cvt.s.w $f4, $f18
/* 04E4 */ lw     $t9, GOT_func_800155C4($gp)
/* 04E8 */ lwc1   $f6, %lo(ro_68)($at)
/* 04EC */ addiu  $a1, $zero, 0x1E
/* 04F0 */ mul.s  $f8, $f4, $f6
/* 04F4 */ jalr   $t9
/* 04F8 */ swc1   $f8, 0x74($sp)
/* 04FC */ lw     $gp, 0x18($sp)
/* 0500 */ mtc1   $v0, $f10
/* 0504 */ mtc1   $zero, $f0
/* 0508 */ lw     $at, GOT_ro($gp)
/* 050C */ cvt.s.w $f16, $f10
/* 0510 */ lw     $a2, 0xB8($sp)
/* 0514 */ lwc1   $f18, %lo(ro_6C)($at)
/* 0518 */ lui    $at, 0x3F80
/* 051C */ mtc1   $at, $f6
/* 0520 */ lw     $t9, GOT_func_80015DAC($gp)
/* 0524 */ mul.s  $f4, $f16, $f18
/* 0528 */ sh     $zero, 0x30($sp)
/* 052C */ sh     $zero, 0x2E($sp)
/* 0530 */ swc1   $f0, 0x38($sp)
/* 0534 */ swc1   $f0, 0x3C($sp)
/* 0538 */ swc1   $f0, 0x40($sp)
/* 053C */ swc1   $f6, 0x34($sp)
/* 0540 */ swc1   $f4, 0x78($sp)
/* 0544 */ lh     $t8, 0x0($a2)
/* 0548 */ addiu  $a0, $sp, 0x2C
/* 054C */ addiu  $a1, $sp, 0x70
/* 0550 */ jalr   $t9
/* 0554 */ sh     $t8, 0x2C($sp)
/* 0558 */ lw     $gp, 0x18($sp)
/* 055C */ addiu  $a0, $zero, 0x4
/* 0560 */ addiu  $a1, $zero, 0x8
/* 0564 */ lw     $t9, GOT_func_800155C4($gp)
/* 0568 */ jalr   $t9
/* 056C */ nop
/* 0570 */ lw     $gp, 0x18($sp)
/* 0574 */ mtc1   $v0, $f8
/* 0578 */ lw     $a2, 0xB8($sp)
/* 057C */ lw     $at, GOT_ro($gp)
/* 0580 */ cvt.s.w $f10, $f8
/* 0584 */ lui    $t1, 0x18
/* 0588 */ lwc1   $f16, %lo(ro_70)($at)
/* 058C */ addiu  $t9, $zero, 0x46
/* 0590 */ addiu  $t0, $zero, 0x64
/* 0594 */ ori    $t1, $t1, 0x108
/* 0598 */ mul.s  $f18, $f10, $f16
/* 059C */ sw     $t9, 0x54($sp)
/* 05A0 */ sb     $t0, 0xAC($sp)
/* 05A4 */ sb     $zero, 0xAD($sp)
/* 05A8 */ sw     $t1, 0x90($sp)
/* 05AC */ addiu  $t2, $zero, 0x2B
/* 05B0 */ addiu  $at, $zero, 0x1
/* 05B4 */ swc1   $f18, 0x88($sp)
/* 05B8 */ lh     $v1, 0x4($a2)
/* 05BC */ bnez   $v1, .L5CC
/* 05C0 */ nop
/* 05C4 */ b      .L5F8
/* 05C8 */ sh     $t2, 0x8E($sp)
.L5CC:
/* 05CC */ bne    $v1, $at, .L5DC
/* 05D0 */ addiu  $t3, $zero, 0x1A1
/* 05D4 */ b      .L5F8
/* 05D8 */ sh     $t3, 0x8E($sp)
.L5DC:
/* 05DC */ addiu  $at, $zero, 0x2
/* 05E0 */ bne    $v1, $at, .L5F4
/* 05E4 */ addiu  $t5, $zero, 0x2B
/* 05E8 */ addiu  $t4, $zero, 0x162
/* 05EC */ b      .L5F8
/* 05F0 */ sh     $t4, 0x8E($sp)
.L5F4:
/* 05F4 */ sh     $t5, 0x8E($sp)
.L5F8:
/* 05F8 */ b      .L1068
/* 05FC */ lw     $v1, 0x90($sp)
.L600:
/* 0600 */ bnez   $a2, .L610
/* 0604 */ nop
/* 0608 */ b      .L1130
/* 060C */ or     $v0, $zero, $zero
.L610:
/* 0610 */ lw     $t9, GOT_func_800155C4($gp)
/* 0614 */ addiu  $a0, $zero, -0x14
/* 0618 */ addiu  $a1, $zero, 0x14
/* 061C */ jalr   $t9
/* 0620 */ sw     $a2, 0xB8($sp)
/* 0624 */ lw     $gp, 0x18($sp)
/* 0628 */ mtc1   $v0, $f4
/* 062C */ addiu  $a0, $zero, 0xA
/* 0630 */ lw     $at, GOT_ro($gp)
/* 0634 */ cvt.s.w $f6, $f4
/* 0638 */ lw     $t9, GOT_func_800155C4($gp)
/* 063C */ lwc1   $f8, %lo(ro_74)($at)
/* 0640 */ addiu  $a1, $zero, 0x14
/* 0644 */ mul.s  $f10, $f6, $f8
/* 0648 */ jalr   $t9
/* 064C */ swc1   $f10, 0x70($sp)
/* 0650 */ lw     $gp, 0x18($sp)
/* 0654 */ mtc1   $v0, $f16
/* 0658 */ addiu  $a0, $zero, 0x14
/* 065C */ lw     $at, GOT_ro($gp)
/* 0660 */ cvt.s.w $f18, $f16
/* 0664 */ lw     $t9, GOT_func_800155C4($gp)
/* 0668 */ lwc1   $f4, %lo(ro_78)($at)
/* 066C */ addiu  $a1, $zero, 0x1E
/* 0670 */ mul.s  $f6, $f18, $f4
/* 0674 */ jalr   $t9
/* 0678 */ swc1   $f6, 0x74($sp)
/* 067C */ lw     $gp, 0x18($sp)
/* 0680 */ mtc1   $v0, $f8
/* 0684 */ mtc1   $zero, $f0
/* 0688 */ lw     $at, GOT_ro($gp)
/* 068C */ cvt.s.w $f10, $f8
/* 0690 */ lw     $a2, 0xB8($sp)
/* 0694 */ lwc1   $f16, %lo(ro_7C)($at)
/* 0698 */ lui    $at, 0x3F80
/* 069C */ mtc1   $at, $f4
/* 06A0 */ lw     $t9, GOT_func_80015DAC($gp)
/* 06A4 */ mul.s  $f18, $f10, $f16
/* 06A8 */ sh     $zero, 0x30($sp)
/* 06AC */ sh     $zero, 0x2E($sp)
/* 06B0 */ swc1   $f0, 0x38($sp)
/* 06B4 */ swc1   $f0, 0x3C($sp)
/* 06B8 */ swc1   $f0, 0x40($sp)
/* 06BC */ swc1   $f4, 0x34($sp)
/* 06C0 */ swc1   $f18, 0x78($sp)
/* 06C4 */ lh     $t6, 0x0($a2)
/* 06C8 */ addiu  $a0, $sp, 0x2C
/* 06CC */ addiu  $a1, $sp, 0x70
/* 06D0 */ jalr   $t9
/* 06D4 */ sh     $t6, 0x2C($sp)
/* 06D8 */ lw     $gp, 0x18($sp)
/* 06DC */ addiu  $a0, $zero, 0x4
/* 06E0 */ addiu  $a1, $zero, 0x8
/* 06E4 */ lw     $t9, GOT_func_800155C4($gp)
/* 06E8 */ jalr   $t9
/* 06EC */ nop
/* 06F0 */ lw     $gp, 0x18($sp)
/* 06F4 */ mtc1   $v0, $f6
/* 06F8 */ lw     $a2, 0xB8($sp)
/* 06FC */ lw     $at, GOT_ro($gp)
/* 0700 */ cvt.s.w $f8, $f6
/* 0704 */ lui    $t9, 0x108
/* 0708 */ lwc1   $f10, %lo(ro_80)($at)
/* 070C */ addiu  $t7, $zero, 0x46
/* 0710 */ addiu  $t8, $zero, 0xFF
/* 0714 */ ori    $t9, $t9, 0x100
/* 0718 */ mul.s  $f16, $f8, $f10
/* 071C */ sw     $t7, 0x54($sp)
/* 0720 */ sb     $t8, 0xAC($sp)
/* 0724 */ sb     $zero, 0xAD($sp)
/* 0728 */ sw     $t9, 0x90($sp)
/* 072C */ addiu  $t0, $zero, 0x2B
/* 0730 */ addiu  $at, $zero, 0x1
/* 0734 */ swc1   $f16, 0x88($sp)
/* 0738 */ lh     $v1, 0x4($a2)
/* 073C */ bnez   $v1, .L74C
/* 0740 */ nop
/* 0744 */ b      .L778
/* 0748 */ sh     $t0, 0x8E($sp)
.L74C:
/* 074C */ bne    $v1, $at, .L75C
/* 0750 */ addiu  $t1, $zero, 0x1A1
/* 0754 */ b      .L778
/* 0758 */ sh     $t1, 0x8E($sp)
.L75C:
/* 075C */ addiu  $at, $zero, 0x2
/* 0760 */ bne    $v1, $at, .L774
/* 0764 */ addiu  $t3, $zero, 0x2B
/* 0768 */ addiu  $t2, $zero, 0x162
/* 076C */ b      .L778
/* 0770 */ sh     $t2, 0x8E($sp)
.L774:
/* 0774 */ sh     $t3, 0x8E($sp)
.L778:
/* 0778 */ b      .L1068
/* 077C */ lw     $v1, 0x90($sp)
.L780:
/* 0780 */ lw     $t9, GOT_func_800155C4($gp)
/* 0784 */ addiu  $a0, $zero, -0x28
/* 0788 */ addiu  $a1, $zero, 0x28
/* 078C */ jalr   $t9
/* 0790 */ nop
/* 0794 */ mtc1   $v0, $f18
/* 0798 */ lw     $gp, 0x18($sp)
/* 079C */ addiu  $a0, $zero, 0x1
/* 07A0 */ cvt.s.w $f4, $f18
/* 07A4 */ lw     $t9, GOT_func_800155C4($gp)
/* 07A8 */ addiu  $a1, $zero, 0x2
/* 07AC */ jalr   $t9
/* 07B0 */ swc1   $f4, 0x7C($sp)
/* 07B4 */ mtc1   $v0, $f6
/* 07B8 */ lui    $at, 0x4334
/* 07BC */ mtc1   $at, $f10
/* 07C0 */ cvt.s.w $f8, $f6
/* 07C4 */ lw     $gp, 0x18($sp)
/* 07C8 */ addiu  $a0, $zero, -0x28
/* 07CC */ addiu  $a1, $zero, 0x28
/* 07D0 */ lw     $t9, GOT_func_800155C4($gp)
/* 07D4 */ mul.s  $f16, $f8, $f10
/* 07D8 */ jalr   $t9
/* 07DC */ swc1   $f16, 0x80($sp)
/* 07E0 */ mtc1   $v0, $f18
/* 07E4 */ lw     $gp, 0x18($sp)
/* 07E8 */ addiu  $a0, $zero, -0xA
/* 07EC */ cvt.s.w $f4, $f18
/* 07F0 */ lw     $t9, GOT_func_800155C4($gp)
/* 07F4 */ addiu  $a1, $zero, 0xA
/* 07F8 */ jalr   $t9
/* 07FC */ swc1   $f4, 0x84($sp)
/* 0800 */ lw     $gp, 0x18($sp)
/* 0804 */ mtc1   $v0, $f6
/* 0808 */ addiu  $a0, $zero, -0xA
/* 080C */ lw     $at, GOT_ro($gp)
/* 0810 */ cvt.s.w $f8, $f6
/* 0814 */ lw     $t9, GOT_func_800155C4($gp)
/* 0818 */ lwc1   $f10, %lo(ro_84)($at)
/* 081C */ addiu  $a1, $zero, 0xA
/* 0820 */ mul.s  $f16, $f8, $f10
/* 0824 */ jalr   $t9
/* 0828 */ swc1   $f16, 0x70($sp)
/* 082C */ lw     $gp, 0x18($sp)
/* 0830 */ mtc1   $v0, $f18
/* 0834 */ addiu  $a0, $zero, 0x4
/* 0838 */ lw     $at, GOT_ro($gp)
/* 083C */ cvt.s.w $f4, $f18
/* 0840 */ lw     $t9, GOT_func_800155C4($gp)
/* 0844 */ lwc1   $f6, %lo(ro_88)($at)
/* 0848 */ addiu  $a1, $zero, 0x8
/* 084C */ mul.s  $f8, $f4, $f6
/* 0850 */ jalr   $t9
/* 0854 */ swc1   $f8, 0x78($sp)
/* 0858 */ lw     $gp, 0x18($sp)
/* 085C */ mtc1   $v0, $f10
/* 0860 */ addiu  $t4, $zero, 0xFA
/* 0864 */ lw     $at, GOT_ro($gp)
/* 0868 */ cvt.s.w $f16, $f10
/* 086C */ addiu  $t5, $zero, 0xFF
/* 0870 */ lwc1   $f18, %lo(ro_8C)($at)
/* 0874 */ lui    $v1, 0x8
/* 0878 */ addiu  $t6, $zero, 0x5C
/* 087C */ sw     $t4, 0x54($sp)
/* 0880 */ mul.s  $f4, $f16, $f18
/* 0884 */ sb     $t5, 0xAC($sp)
/* 0888 */ ori    $v1, $v1, 0x108
/* 088C */ sh     $t6, 0x8E($sp)
/* 0890 */ b      .L1068
/* 0894 */ swc1   $f4, 0x88($sp)
.L898:
/* 0898 */ lw     $t9, GOT_func_800155C4($gp)
/* 089C */ or     $a0, $zero, $zero
/* 08A0 */ addiu  $a1, $zero, 0xFA
/* 08A4 */ jalr   $t9
/* 08A8 */ nop
/* 08AC */ mtc1   $v0, $f6
/* 08B0 */ lw     $gp, 0x18($sp)
/* 08B4 */ addiu  $a0, $zero, -0x5
/* 08B8 */ cvt.s.w $f8, $f6
/* 08BC */ lw     $t9, GOT_func_800155C4($gp)
/* 08C0 */ addiu  $a1, $zero, 0x5
/* 08C4 */ jalr   $t9
/* 08C8 */ swc1   $f8, 0x7C($sp)
/* 08CC */ lui    $at, 0x41A0
/* 08D0 */ mtc1   $at, $f0
/* 08D4 */ lwc1   $f18, 0x7C($sp)
/* 08D8 */ lw     $gp, 0x18($sp)
/* 08DC */ mtc1   $v0, $f10
/* 08E0 */ div.s  $f4, $f18, $f0
/* 08E4 */ lw     $at, GOT_ro($gp)
/* 08E8 */ lw     $t9, GOT_func_800155C4($gp)
/* 08EC */ addiu  $a0, $zero, 0x28
/* 08F0 */ cvt.s.w $f16, $f10
/* 08F4 */ lwc1   $f10, %lo(ro_90)($at)
/* 08F8 */ addiu  $a1, $zero, 0x50
/* 08FC */ add.s  $f6, $f4, $f0
/* 0900 */ mul.s  $f4, $f18, $f10
/* 0904 */ add.s  $f8, $f16, $f6
/* 0908 */ swc1   $f4, 0x84($sp)
/* 090C */ jalr   $t9
/* 0910 */ swc1   $f8, 0x80($sp)
/* 0914 */ lw     $gp, 0x18($sp)
/* 0918 */ mtc1   $v0, $f16
/* 091C */ addiu  $t7, $zero, 0xFA
/* 0920 */ lw     $at, GOT_ro($gp)
/* 0924 */ cvt.s.w $f6, $f16
/* 0928 */ addiu  $t8, $zero, 0x7D
/* 092C */ lwc1   $f8, %lo(ro_94)($at)
/* 0930 */ lui    $v1, 0x8008
/* 0934 */ addiu  $t9, $zero, 0x5C
/* 0938 */ sw     $t7, 0x54($sp)
/* 093C */ mul.s  $f18, $f6, $f8
/* 0940 */ sb     $t8, 0xAC($sp)
/* 0944 */ ori    $v1, $v1, 0x118
/* 0948 */ sh     $t9, 0x8E($sp)
/* 094C */ b      .L1068
/* 0950 */ swc1   $f18, 0x88($sp)
.L954:
/* 0954 */ lw     $t9, GOT_func_800155C4($gp)
/* 0958 */ addiu  $a0, $zero, -0xA
/* 095C */ addiu  $a1, $zero, 0xA
/* 0960 */ jalr   $t9
/* 0964 */ nop
/* 0968 */ mtc1   $v0, $f10
/* 096C */ lui    $at, 0x4391
/* 0970 */ mtc1   $at, $f16
/* 0974 */ cvt.s.w $f4, $f10
/* 0978 */ lw     $gp, 0x18($sp)
/* 097C */ addiu  $a0, $zero, -0x8
/* 0980 */ addiu  $a1, $zero, 0x8
/* 0984 */ lw     $t9, GOT_func_800155C4($gp)
/* 0988 */ add.s  $f6, $f4, $f16
/* 098C */ jalr   $t9
/* 0990 */ swc1   $f6, 0x7C($sp)
/* 0994 */ mtc1   $v0, $f8
/* 0998 */ lui    $at, 0x4220
/* 099C */ mtc1   $at, $f10
/* 09A0 */ cvt.s.w $f18, $f8
/* 09A4 */ lw     $gp, 0x18($sp)
/* 09A8 */ addiu  $a0, $zero, -0xA
/* 09AC */ addiu  $a1, $zero, 0xA
/* 09B0 */ lw     $t9, GOT_func_800155C4($gp)
/* 09B4 */ add.s  $f4, $f18, $f10
/* 09B8 */ jalr   $t9
/* 09BC */ swc1   $f4, 0x80($sp)
/* 09C0 */ mtc1   $v0, $f16
/* 09C4 */ lui    $at, 0x432F
/* 09C8 */ mtc1   $at, $f8
/* 09CC */ cvt.s.w $f6, $f16
/* 09D0 */ lw     $gp, 0x18($sp)
/* 09D4 */ or     $a0, $zero, $zero
/* 09D8 */ addiu  $a1, $zero, 0xA
/* 09DC */ lw     $t9, GOT_func_800155C4($gp)
/* 09E0 */ add.s  $f18, $f6, $f8
/* 09E4 */ jalr   $t9
/* 09E8 */ swc1   $f18, 0x84($sp)
/* 09EC */ lw     $gp, 0x18($sp)
/* 09F0 */ mtc1   $v0, $f10
/* 09F4 */ addiu  $a0, $zero, 0x28
/* 09F8 */ lw     $at, GOT_ro($gp)
/* 09FC */ cvt.s.w $f4, $f10
/* 0A00 */ lw     $t9, GOT_func_800155C4($gp)
/* 0A04 */ lwc1   $f16, %lo(ro_98)($at)
/* 0A08 */ addiu  $a1, $zero, 0x50
/* 0A0C */ mul.s  $f6, $f4, $f16
/* 0A10 */ jalr   $t9
/* 0A14 */ swc1   $f6, 0x74($sp)
/* 0A18 */ lw     $gp, 0x18($sp)
/* 0A1C */ mtc1   $v0, $f8
/* 0A20 */ or     $a0, $zero, $zero
/* 0A24 */ lw     $at, GOT_ro($gp)
/* 0A28 */ cvt.s.w $f18, $f8
/* 0A2C */ lw     $t9, GOT_func_800155C4($gp)
/* 0A30 */ lwc1   $f10, %lo(ro_9C)($at)
/* 0A34 */ addiu  $a1, $zero, 0x14
/* 0A38 */ mul.s  $f4, $f18, $f10
/* 0A3C */ jalr   $t9
/* 0A40 */ swc1   $f4, 0x88($sp)
/* 0A44 */ mtc1   $v0, $f16
/* 0A48 */ lui    $at, 0x42A0
/* 0A4C */ mtc1   $at, $f8
/* 0A50 */ cvt.s.w $f6, $f16
/* 0A54 */ addiu  $t2, $zero, 0x37
/* 0A58 */ lui    $v1, 0x18
/* 0A5C */ addiu  $t3, $zero, 0x4C
/* 0A60 */ lw     $gp, 0x18($sp)
/* 0A64 */ sb     $t2, 0xAC($sp)
/* 0A68 */ add.s  $f18, $f6, $f8
/* 0A6C */ ori    $v1, $v1, 0x100
/* 0A70 */ sh     $t3, 0x8E($sp)
/* 0A74 */ trunc.w.s $f10, $f18
/* 0A78 */ mfc1   $t1, $f10
/* 0A7C */ b      .L1068
/* 0A80 */ sw     $t1, 0x54($sp)
.LA84:
/* 0A84 */ lw     $t9, GOT_func_800155C4($gp)
/* 0A88 */ or     $a0, $zero, $zero
/* 0A8C */ addiu  $a1, $zero, 0xFA
/* 0A90 */ jalr   $t9
/* 0A94 */ nop
/* 0A98 */ mtc1   $v0, $f4
/* 0A9C */ lw     $gp, 0x18($sp)
/* 0AA0 */ addiu  $a0, $zero, -0x5
/* 0AA4 */ cvt.s.w $f16, $f4
/* 0AA8 */ lw     $t9, GOT_func_800155C4($gp)
/* 0AAC */ addiu  $a1, $zero, 0x5
/* 0AB0 */ neg.s  $f6, $f16
/* 0AB4 */ jalr   $t9
/* 0AB8 */ swc1   $f6, 0x7C($sp)
/* 0ABC */ lui    $at, 0x41A0
/* 0AC0 */ mtc1   $at, $f0
/* 0AC4 */ lwc1   $f10, 0x7C($sp)
/* 0AC8 */ mtc1   $v0, $f8
/* 0ACC */ lw     $gp, 0x18($sp)
/* 0AD0 */ div.s  $f4, $f10, $f0
/* 0AD4 */ addiu  $a0, $zero, 0x28
/* 0AD8 */ lw     $t9, GOT_func_800155C4($gp)
/* 0ADC */ addiu  $a1, $zero, 0x50
/* 0AE0 */ cvt.s.w $f18, $f8
/* 0AE4 */ neg.s  $f8, $f10
/* 0AE8 */ swc1   $f8, 0x84($sp)
/* 0AEC */ add.s  $f16, $f4, $f0
/* 0AF0 */ add.s  $f6, $f18, $f16
/* 0AF4 */ jalr   $t9
/* 0AF8 */ swc1   $f6, 0x80($sp)
/* 0AFC */ lw     $gp, 0x18($sp)
/* 0B00 */ mtc1   $v0, $f4
/* 0B04 */ addiu  $t4, $zero, 0xFA
/* 0B08 */ lw     $at, GOT_ro($gp)
/* 0B0C */ cvt.s.w $f18, $f4
/* 0B10 */ addiu  $t5, $zero, 0x7D
/* 0B14 */ lwc1   $f16, %lo(ro_A0)($at)
/* 0B18 */ lui    $v1, 0x8008
/* 0B1C */ addiu  $t6, $zero, 0x5C
/* 0B20 */ sw     $t4, 0x54($sp)
/* 0B24 */ mul.s  $f6, $f18, $f16
/* 0B28 */ sb     $t5, 0xAC($sp)
/* 0B2C */ ori    $v1, $v1, 0x118
/* 0B30 */ sh     $t6, 0x8E($sp)
/* 0B34 */ b      .L1068
/* 0B38 */ swc1   $f6, 0x88($sp)
.LB3C:
/* 0B3C */ lw     $t9, GOT_func_800155C4($gp)
/* 0B40 */ addiu  $a0, $zero, -0xA
/* 0B44 */ addiu  $a1, $zero, 0xA
/* 0B48 */ jalr   $t9
/* 0B4C */ nop
/* 0B50 */ lw     $gp, 0x18($sp)
/* 0B54 */ mtc1   $v0, $f10
/* 0B58 */ addiu  $a0, $zero, -0x8
/* 0B5C */ lw     $at, GOT_ro($gp)
/* 0B60 */ cvt.s.w $f8, $f10
/* 0B64 */ lw     $t9, GOT_func_800155C4($gp)
/* 0B68 */ lwc1   $f4, %lo(ro_A4)($at)
/* 0B6C */ addiu  $a1, $zero, 0x8
/* 0B70 */ add.s  $f18, $f8, $f4
/* 0B74 */ jalr   $t9
/* 0B78 */ swc1   $f18, 0x7C($sp)
/* 0B7C */ mtc1   $v0, $f16
/* 0B80 */ lui    $at, 0x4220
/* 0B84 */ mtc1   $at, $f10
/* 0B88 */ cvt.s.w $f6, $f16
/* 0B8C */ lw     $gp, 0x18($sp)
/* 0B90 */ addiu  $a0, $zero, -0xA
/* 0B94 */ addiu  $a1, $zero, 0xA
/* 0B98 */ lw     $t9, GOT_func_800155C4($gp)
/* 0B9C */ add.s  $f8, $f6, $f10
/* 0BA0 */ jalr   $t9
/* 0BA4 */ swc1   $f8, 0x80($sp)
/* 0BA8 */ mtc1   $v0, $f4
/* 0BAC */ lui    $at, 0x4396
/* 0BB0 */ mtc1   $at, $f16
/* 0BB4 */ cvt.s.w $f18, $f4
/* 0BB8 */ lw     $gp, 0x18($sp)
/* 0BBC */ or     $a0, $zero, $zero
/* 0BC0 */ addiu  $a1, $zero, 0xA
/* 0BC4 */ lw     $t9, GOT_func_800155C4($gp)
/* 0BC8 */ add.s  $f6, $f18, $f16
/* 0BCC */ jalr   $t9
/* 0BD0 */ swc1   $f6, 0x84($sp)
/* 0BD4 */ lw     $gp, 0x18($sp)
/* 0BD8 */ mtc1   $v0, $f10
/* 0BDC */ addiu  $a0, $zero, 0x28
/* 0BE0 */ lw     $at, GOT_ro($gp)
/* 0BE4 */ cvt.s.w $f8, $f10
/* 0BE8 */ lw     $t9, GOT_func_800155C4($gp)
/* 0BEC */ lwc1   $f4, %lo(ro_A8)($at)
/* 0BF0 */ addiu  $a1, $zero, 0x50
/* 0BF4 */ mul.s  $f18, $f8, $f4
/* 0BF8 */ jalr   $t9
/* 0BFC */ swc1   $f18, 0x74($sp)
/* 0C00 */ lw     $gp, 0x18($sp)
/* 0C04 */ mtc1   $v0, $f16
/* 0C08 */ or     $a0, $zero, $zero
/* 0C0C */ lw     $at, GOT_ro($gp)
/* 0C10 */ cvt.s.w $f6, $f16
/* 0C14 */ lw     $t9, GOT_func_800155C4($gp)
/* 0C18 */ lwc1   $f10, %lo(ro_AC)($at)
/* 0C1C */ addiu  $a1, $zero, 0x14
/* 0C20 */ mul.s  $f8, $f6, $f10
/* 0C24 */ jalr   $t9
/* 0C28 */ swc1   $f8, 0x88($sp)
/* 0C2C */ mtc1   $v0, $f4
/* 0C30 */ lui    $at, 0x42A0
/* 0C34 */ mtc1   $at, $f16
/* 0C38 */ cvt.s.w $f18, $f4
/* 0C3C */ addiu  $t9, $zero, 0x37
/* 0C40 */ lui    $v1, 0x18
/* 0C44 */ addiu  $t0, $zero, 0x4C
/* 0C48 */ lw     $gp, 0x18($sp)
/* 0C4C */ sb     $t9, 0xAC($sp)
/* 0C50 */ add.s  $f6, $f18, $f16
/* 0C54 */ ori    $v1, $v1, 0x100
/* 0C58 */ sh     $t0, 0x8E($sp)
/* 0C5C */ trunc.w.s $f10, $f6
/* 0C60 */ mfc1   $t8, $f10
/* 0C64 */ b      .L1068
/* 0C68 */ sw     $t8, 0x54($sp)
.LC6C:
/* 0C6C */ lw     $t9, GOT_func_800155C4($gp)
/* 0C70 */ addiu  $a0, $zero, 0x46
/* 0C74 */ addiu  $a1, $zero, 0x50
/* 0C78 */ jalr   $t9
/* 0C7C */ nop
/* 0C80 */ lw     $gp, 0x18($sp)
/* 0C84 */ mtc1   $v0, $f8
/* 0C88 */ or     $a0, $zero, $zero
/* 0C8C */ lw     $at, GOT_ro($gp)
/* 0C90 */ cvt.s.w $f4, $f8
/* 0C94 */ lw     $t9, GOT_func_800155C4($gp)
/* 0C98 */ lwc1   $f18, %lo(ro_B0)($at)
/* 0C9C */ addiu  $a1, $zero, 0xF
/* 0CA0 */ mul.s  $f16, $f4, $f18
/* 0CA4 */ jalr   $t9
/* 0CA8 */ swc1   $f16, 0x88($sp)
/* 0CAC */ addiu  $t1, $v0, 0x14
/* 0CB0 */ addiu  $t2, $zero, 0xFF
/* 0CB4 */ lui    $v1, 0x18
/* 0CB8 */ addiu  $t3, $zero, 0x159
/* 0CBC */ sw     $t1, 0x54($sp)
/* 0CC0 */ lw     $gp, 0x18($sp)
/* 0CC4 */ sb     $zero, 0xAD($sp)
/* 0CC8 */ sb     $t2, 0xAC($sp)
/* 0CCC */ ori    $v1, $v1, 0x210
/* 0CD0 */ b      .L1068
/* 0CD4 */ sh     $t3, 0x8E($sp)
.LCD8:
/* 0CD8 */ lw     $at, GOT_ro($gp)
/* 0CDC */ addiu  $t4, $zero, 0x50
/* 0CE0 */ addiu  $t5, $zero, 0x159
/* 0CE4 */ lwc1   $f6, %lo(ro_B4)($at)
/* 0CE8 */ sw     $t4, 0x54($sp)
/* 0CEC */ lui    $v1, 0x40
/* 0CF0 */ sh     $t5, 0x8E($sp)
/* 0CF4 */ b      .L1068
/* 0CF8 */ swc1   $f6, 0x88($sp)
.LCFC:
/* 0CFC */ lw     $t9, GOT_func_800155C4($gp)
/* 0D00 */ or     $a0, $zero, $zero
/* 0D04 */ addiu  $a1, $zero, 0xFA
/* 0D08 */ jalr   $t9
/* 0D0C */ nop
/* 0D10 */ mtc1   $v0, $f10
/* 0D14 */ lw     $gp, 0x18($sp)
/* 0D18 */ addiu  $a0, $zero, -0x5
/* 0D1C */ cvt.s.w $f8, $f10
/* 0D20 */ lw     $t9, GOT_func_800155C4($gp)
/* 0D24 */ addiu  $a1, $zero, 0x5
/* 0D28 */ neg.s  $f4, $f8
/* 0D2C */ jalr   $t9
/* 0D30 */ swc1   $f4, 0x7C($sp)
/* 0D34 */ mtc1   $v0, $f18
/* 0D38 */ lui    $at, 0x4120
/* 0D3C */ mtc1   $at, $f6
/* 0D40 */ cvt.s.w $f16, $f18
/* 0D44 */ lw     $gp, 0x18($sp)
/* 0D48 */ addiu  $a0, $zero, -0x5
/* 0D4C */ addiu  $a1, $zero, 0x5
/* 0D50 */ lw     $t9, GOT_func_800155C4($gp)
/* 0D54 */ add.s  $f10, $f16, $f6
/* 0D58 */ jalr   $t9
/* 0D5C */ swc1   $f10, 0x80($sp)
/* 0D60 */ mtc1   $v0, $f8
/* 0D64 */ lw     $gp, 0x18($sp)
/* 0D68 */ addiu  $a0, $zero, -0x5
/* 0D6C */ cvt.s.w $f4, $f8
/* 0D70 */ lw     $t9, GOT_func_800155C4($gp)
/* 0D74 */ addiu  $a1, $zero, 0x5
/* 0D78 */ jalr   $t9
/* 0D7C */ swc1   $f4, 0x84($sp)
/* 0D80 */ lw     $gp, 0x18($sp)
/* 0D84 */ mtc1   $v0, $f18
/* 0D88 */ addiu  $a0, $zero, 0x28
/* 0D8C */ lw     $at, GOT_ro($gp)
/* 0D90 */ cvt.s.w $f16, $f18
/* 0D94 */ lw     $t9, GOT_func_800155C4($gp)
/* 0D98 */ lwc1   $f6, %lo(ro_B8)($at)
/* 0D9C */ addiu  $a1, $zero, 0x50
/* 0DA0 */ mul.s  $f10, $f16, $f6
/* 0DA4 */ jalr   $t9
/* 0DA8 */ swc1   $f10, 0x78($sp)
/* 0DAC */ lw     $gp, 0x18($sp)
/* 0DB0 */ mtc1   $v0, $f8
/* 0DB4 */ addiu  $t6, $zero, 0xA0
/* 0DB8 */ lw     $at, GOT_ro($gp)
/* 0DBC */ cvt.s.w $f4, $f8
/* 0DC0 */ addiu  $t7, $zero, 0x7D
/* 0DC4 */ lwc1   $f18, %lo(ro_BC)($at)
/* 0DC8 */ lui    $v1, 0x18
/* 0DCC */ addiu  $t8, $zero, 0x5C
/* 0DD0 */ sw     $t6, 0x54($sp)
/* 0DD4 */ mul.s  $f16, $f4, $f18
/* 0DD8 */ sb     $t7, 0xAC($sp)
/* 0DDC */ ori    $v1, $v1, 0x108
/* 0DE0 */ sh     $t8, 0x8E($sp)
/* 0DE4 */ b      .L1068
/* 0DE8 */ swc1   $f16, 0x88($sp)
.LDEC:
/* 0DEC */ lw     $t9, GOT_func_800155C4($gp)
/* 0DF0 */ addiu  $a0, $zero, -0xA
/* 0DF4 */ addiu  $a1, $zero, 0x14
/* 0DF8 */ jalr   $t9
/* 0DFC */ nop
/* 0E00 */ mtc1   $v0, $f6
/* 0E04 */ lw     $gp, 0x18($sp)
/* 0E08 */ or     $a0, $zero, $zero
/* 0E0C */ cvt.s.w $f10, $f6
/* 0E10 */ lw     $t9, GOT_func_800155C4($gp)
/* 0E14 */ addiu  $a1, $zero, 0x1C
/* 0E18 */ jalr   $t9
/* 0E1C */ swc1   $f10, 0x7C($sp)
/* 0E20 */ mtc1   $v0, $f8
/* 0E24 */ lw     $gp, 0x18($sp)
/* 0E28 */ addiu  $a0, $zero, -0x14
/* 0E2C */ cvt.s.w $f4, $f8
/* 0E30 */ lw     $t9, GOT_func_800155C4($gp)
/* 0E34 */ addiu  $a1, $zero, 0x14
/* 0E38 */ jalr   $t9
/* 0E3C */ swc1   $f4, 0x80($sp)
/* 0E40 */ mtc1   $v0, $f18
/* 0E44 */ lw     $gp, 0x18($sp)
/* 0E48 */ or     $a0, $zero, $zero
/* 0E4C */ cvt.s.w $f16, $f18
/* 0E50 */ lw     $t9, GOT_func_800155C4($gp)
/* 0E54 */ addiu  $a1, $zero, 0xA
/* 0E58 */ jalr   $t9
/* 0E5C */ swc1   $f16, 0x84($sp)
/* 0E60 */ lw     $gp, 0x18($sp)
/* 0E64 */ mtc1   $v0, $f6
/* 0E68 */ addiu  $a0, $zero, 0x28
/* 0E6C */ lw     $at, GOT_ro($gp)
/* 0E70 */ cvt.s.w $f10, $f6
/* 0E74 */ lw     $t9, GOT_func_800155C4($gp)
/* 0E78 */ lwc1   $f8, %lo(ro_C0)($at)
/* 0E7C */ addiu  $a1, $zero, 0x50
/* 0E80 */ mul.s  $f4, $f10, $f8
/* 0E84 */ jalr   $t9
/* 0E88 */ swc1   $f4, 0x74($sp)
/* 0E8C */ lw     $gp, 0x18($sp)
/* 0E90 */ mtc1   $v0, $f18
/* 0E94 */ or     $a0, $zero, $zero
/* 0E98 */ lw     $at, GOT_ro($gp)
/* 0E9C */ cvt.s.w $f16, $f18
/* 0EA0 */ lw     $t9, GOT_func_800155C4($gp)
/* 0EA4 */ lwc1   $f6, %lo(ro_C4)($at)
/* 0EA8 */ addiu  $a1, $zero, 0x14
/* 0EAC */ mul.s  $f10, $f16, $f6
/* 0EB0 */ jalr   $t9
/* 0EB4 */ swc1   $f10, 0x88($sp)
/* 0EB8 */ mtc1   $v0, $f8
/* 0EBC */ lui    $at, 0x42DC
/* 0EC0 */ mtc1   $at, $f18
/* 0EC4 */ cvt.s.w $f4, $f8
/* 0EC8 */ addiu  $t1, $zero, 0x37
/* 0ECC */ lui    $v1, 0x18
/* 0ED0 */ addiu  $t2, $zero, 0x4C
/* 0ED4 */ lw     $gp, 0x18($sp)
/* 0ED8 */ sb     $t1, 0xAC($sp)
/* 0EDC */ add.s  $f16, $f4, $f18
/* 0EE0 */ ori    $v1, $v1, 0x100
/* 0EE4 */ sh     $t2, 0x8E($sp)
/* 0EE8 */ trunc.w.s $f6, $f16
/* 0EEC */ mfc1   $t0, $f6
/* 0EF0 */ b      .L1068
/* 0EF4 */ sw     $t0, 0x54($sp)
.LEF8:
/* 0EF8 */ lw     $at, GOT_ro($gp)
/* 0EFC */ addiu  $t3, $zero, 0xD6
/* 0F00 */ addiu  $t4, $zero, 0x64
/* 0F04 */ lwc1   $f10, %lo(ro_C8)($at)
/* 0F08 */ addiu  $t5, $zero, 0xFF
/* 0F0C */ addiu  $t6, $zero, 0x159
/* 0F10 */ sw     $t3, 0x50($sp)
/* 0F14 */ sw     $t4, 0x54($sp)
/* 0F18 */ sb     $t5, 0xAC($sp)
/* 0F1C */ lui    $v1, 0x8
/* 0F20 */ sh     $t6, 0x8E($sp)
/* 0F24 */ b      .L1068
/* 0F28 */ swc1   $f10, 0x88($sp)
.LF2C:
/* 0F2C */ lw     $at, GOT_ro($gp)
/* 0F30 */ addiu  $t7, $zero, 0x28
/* 0F34 */ addiu  $t8, $zero, 0xFF
/* 0F38 */ lwc1   $f8, %lo(ro_CC)($at)
/* 0F3C */ lui    $v1, 0x8
/* 0F40 */ addiu  $t9, $zero, 0x159
/* 0F44 */ sw     $t7, 0x54($sp)
/* 0F48 */ sb     $t8, 0xAC($sp)
/* 0F4C */ ori    $v1, $v1, 0x100
/* 0F50 */ sh     $t9, 0x8E($sp)
/* 0F54 */ b      .L1068
/* 0F58 */ swc1   $f8, 0x88($sp)
.LF5C:
/* 0F5C */ lw     $t9, GOT_func_800155C4($gp)
/* 0F60 */ addiu  $a0, $zero, -0x8C
/* 0F64 */ addiu  $a1, $zero, 0x8C
/* 0F68 */ jalr   $t9
/* 0F6C */ nop
/* 0F70 */ lw     $gp, 0x18($sp)
/* 0F74 */ mtc1   $v0, $f4
/* 0F78 */ addiu  $a0, $zero, -0x32
/* 0F7C */ lw     $at, GOT_ro($gp)
/* 0F80 */ cvt.s.w $f18, $f4
/* 0F84 */ lw     $t9, GOT_func_800155C4($gp)
/* 0F88 */ lwc1   $f16, %lo(ro_D0)($at)
/* 0F8C */ addiu  $a1, $zero, 0xA
/* 0F90 */ mul.s  $f6, $f18, $f16
/* 0F94 */ jalr   $t9
/* 0F98 */ swc1   $f6, 0x7C($sp)
/* 0F9C */ lw     $gp, 0x18($sp)
/* 0FA0 */ mtc1   $v0, $f10
/* 0FA4 */ addiu  $a0, $zero, -0x8C
/* 0FA8 */ lw     $at, GOT_ro($gp)
/* 0FAC */ cvt.s.w $f8, $f10
/* 0FB0 */ lw     $t9, GOT_func_800155C4($gp)
/* 0FB4 */ lwc1   $f4, %lo(ro_D4)($at)
/* 0FB8 */ addiu  $a1, $zero, 0x8C
/* 0FBC */ mul.s  $f18, $f8, $f4
/* 0FC0 */ jalr   $t9
/* 0FC4 */ swc1   $f18, 0x80($sp)
/* 0FC8 */ lw     $gp, 0x18($sp)
/* 0FCC */ mtc1   $v0, $f16
/* 0FD0 */ addiu  $a0, $zero, 0xF
/* 0FD4 */ lw     $at, GOT_ro($gp)
/* 0FD8 */ cvt.s.w $f6, $f16
/* 0FDC */ lw     $t9, GOT_func_800155C4($gp)
/* 0FE0 */ lwc1   $f10, %lo(ro_D8)($at)
/* 0FE4 */ addiu  $a1, $zero, 0x23
/* 0FE8 */ mul.s  $f8, $f6, $f10
/* 0FEC */ jalr   $t9
/* 0FF0 */ swc1   $f8, 0x84($sp)
/* 0FF4 */ lw     $gp, 0x18($sp)
/* 0FF8 */ mtc1   $v0, $f4
/* 0FFC */ addiu  $a0, $zero, 0x1
/* 1000 */ lw     $at, GOT_ro($gp)
/* 1004 */ cvt.s.w $f18, $f4
/* 1008 */ lw     $t9, GOT_func_800155C4($gp)
/* 100C */ lwc1   $f16, %lo(ro_DC)($at)
/* 1010 */ addiu  $a1, $zero, 0xA
/* 1014 */ mul.s  $f6, $f18, $f16
/* 1018 */ jalr   $t9
/* 101C */ swc1   $f6, 0x74($sp)
/* 1020 */ lw     $gp, 0x18($sp)
/* 1024 */ mtc1   $v0, $f10
/* 1028 */ addiu  $t0, $zero, 0x8C
/* 102C */ lw     $at, GOT_ro($gp)
/* 1030 */ cvt.s.w $f8, $f10
/* 1034 */ addiu  $t1, $zero, 0xFF
/* 1038 */ lwc1   $f4, %lo(ro_E0)($at)
/* 103C */ lui    $v1, 0x8018
/* 1040 */ addiu  $t2, $zero, 0x5F
/* 1044 */ sw     $t0, 0x54($sp)
/* 1048 */ mul.s  $f18, $f8, $f4
/* 104C */ sb     $t1, 0xAC($sp)
/* 1050 */ ori    $v1, $v1, 0x100
/* 1054 */ sh     $t2, 0x8E($sp)
/* 1058 */ b      .L1068
/* 105C */ swc1   $f18, 0x88($sp)
.L1060:
/* 1060 */ b      .L1130
/* 1064 */ addiu  $v0, $zero, -0x1
.L1068:
/* 1068 */ lw     $t3, 0xBC($sp)
/* 106C */ or     $v1, $v1, $t3
/* 1070 */ andi   $v0, $v1, 0x1
/* 1074 */ beqz   $v0, .L1094
/* 1078 */ sw     $v1, 0x90($sp)
/* 107C */ andi   $t4, $v1, 0x2
/* 1080 */ beqz   $t4, .L1094
/* 1084 */ sw     $v1, 0x90($sp)
/* 1088 */ xori   $t5, $v1, 0x2
/* 108C */ andi   $v0, $t5, 0x1
/* 1090 */ sw     $t5, 0x90($sp)
.L1094:
/* 1094 */ beqz   $v0, .L110C
/* 1098 */ lw     $t6, 0x24($sp)
/* 109C */ beqz   $t6, .L10D8
/* 10A0 */ lw     $t7, 0x4C($sp)
/* 10A4 */ lwc1   $f16, 0x7C($sp)
/* 10A8 */ lwc1   $f6, 0x64($sp)
/* 10AC */ lwc1   $f8, 0x80($sp)
/* 10B0 */ lwc1   $f4, 0x68($sp)
/* 10B4 */ add.s  $f10, $f16, $f6
/* 10B8 */ lwc1   $f6, 0x6C($sp)
/* 10BC */ lwc1   $f16, 0x84($sp)
/* 10C0 */ add.s  $f18, $f8, $f4
/* 10C4 */ swc1   $f10, 0x7C($sp)
/* 10C8 */ add.s  $f10, $f16, $f6
/* 10CC */ swc1   $f18, 0x80($sp)
/* 10D0 */ b      .L110C
/* 10D4 */ swc1   $f10, 0x84($sp)
.L10D8:
/* 10D8 */ beqz   $t7, .L110C
/* 10DC */ lwc1   $f8, 0x7C($sp)
/* 10E0 */ lwc1   $f4, 0x18($t7)
/* 10E4 */ lwc1   $f16, 0x80($sp)
/* 10E8 */ add.s  $f18, $f8, $f4
/* 10EC */ lwc1   $f8, 0x84($sp)
/* 10F0 */ swc1   $f18, 0x7C($sp)
/* 10F4 */ lwc1   $f6, 0x1C($t7)
/* 10F8 */ add.s  $f10, $f16, $f6
/* 10FC */ swc1   $f10, 0x80($sp)
/* 1100 */ lwc1   $f4, 0x20($t7)
/* 1104 */ add.s  $f18, $f8, $f4
/* 1108 */ swc1   $f18, 0x84($sp)
.L110C:
/* 110C */ lw     $t8, GOT_D_8008C9B4($gp)
/* 1110 */ addiu  $a0, $sp, 0x4C
/* 1114 */ addiu  $a1, $zero, -0x1
/* 1118 */ lw     $t8, 0x0($t8)
/* 111C */ lw     $t9, 0x0($t8)
/* 1120 */ lw     $t9, 0x8($t9)  # D_8008C9B4[1]
/* 1124 */ jalr   $t9
/* 1128 */ nop
/* 112C */ lw     $gp, 0x18($sp)
.L1130:
/* 1130 */ lw     $ra, 0x1C($sp)
/* 1134 */ addiu  $sp, $sp, 0xB0
/* 1138 */ jr     $ra
/* 113C */ nop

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
    .gpword .L348
    .gpword .L3FC
    .gpword .L480
    .gpword .L600
    .gpword .L780
    .gpword .L898
    .gpword .L954
    .gpword .LA84
    .gpword .LB3C
    .gpword .LC6C
    .gpword .LCD8
    .gpword .LCFC
    .gpword .LDEC
    .gpword .LEF8
    .gpword .LF2C
    .gpword .LF5C
ro_5C:
    .word 0x3C1374BC  # 0.009f
ro_60:
    .word 0x3A83126F  # 0.001f
ro_64:
    .word 0x3C23D70A  # 0.01f
ro_68:
    .word 0x3C23D70A  # 0.01f
ro_6C:
    .word 0x3CA3D70A  # 0.02f
ro_70:
    .word 0x3B03126F  # 0.002f
ro_74:
    .word 0x3CCCCCCD  # 0.025f
ro_78:
    .word 0x3D3851EC  # 0.045f
ro_7C:
    .word 0x3CCCCCCD  # 0.025f
ro_80:
    .word 0x38D1B717  # 0.0001f
ro_84:
    .word 0x3D23D70A  # 0.04f
ro_88:
    .word 0x3D23D70A  # 0.04f
ro_8C:
    .word 0x39D1B717  # 0.0004f
ro_90:
    .word 0x3F333333  # 0.7f
ro_94:
    .word 0x3827C5AC  # 4e-05f
ro_98:
    .word 0x3CF5C28F  # 0.03f
ro_9C:
    .word 0x399D4952  # 0.0003f
ro_A0:
    .word 0x3827C5AC  # 4e-05f
ro_A4:
    .word 0xC3988000  # -305f
ro_A8:
    .word 0x3CF5C28F  # 0.03f
ro_AC:
    .word 0x399D4952  # 0.0003f
ro_B0:
    .word 0x399D4952  # 0.0003f
ro_B4:
    .word 0x3C23D70A  # 0.01f
ro_B8:
    .word 0x3DCCCCCD  # 0.1f
ro_BC:
    .word 0x387BA882  # 6e-05f
ro_C0:
    .word 0x3D4CCCCD  # 0.05f
ro_C4:
    .word 0x3AAA64C3  # 0.0013f
ro_C8:
    .word 0x3B83126F  # 0.004f
ro_CC:
    .word 0x3B83126F  # 0.004f
ro_D0:
    .word 0x3DA3D70A  # 0.08f
ro_D4:
    .word 0x3DA3D70A  # 0.08f
ro_D8:
    .word 0x3DA3D70A  # 0.08f
ro_DC:
    .word 0x3B656042  # 0.0035f
ro_E0:
    .word 0x3AC49BA6  # 0.0015f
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
