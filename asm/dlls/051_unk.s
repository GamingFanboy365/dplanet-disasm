# DLL 51 (id 0x33): unk
# text 0x1AA0, rodata 0x1C0, data 0x20, bss 0x0
.include "dll.inc"

dll_header 3, 1, 1
dll_ctor   dll51_ctor
dll_dtor   dll51_dtor
dll_export dll51_func_18  # 0
dll_export dll51_func_194  # 1
dll_export dll51_func_20  # 2
dll_header_end

dll_got
got_import D_8008C958, 0x10
got_import D_8008C950, 0x14
got_import func_80016110, 0x18
got_import func_800155C4, 0x1C
got_import sqrtf, 0x20
got_import D_8008C9B4, 0x24
dll_gp_relocs
    .word dll51_func_20
    .word dll51_func_194
dll_data_relocs
dll_got_end

dll_text

glabel dll51_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel dll51_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel dll51_func_18
/* 0018 */ jr     $ra
/* 001C */ nop

# export 2
glabel dll51_func_20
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
/* 0168 */ lw     $t9, GOT_func_80016110($gp)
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

# export 1
glabel dll51_func_194
/* 0194 */ lui    $gp, 0x0
/* 0198 */ ori    $gp, $gp, 0x0
/* 019C */ nop
/* 01A0 */ lw     $v0, GOT_data($gp)
/* 01A4 */ addiu  $sp, $sp, -0x98
/* 01A8 */ lui    $at, 0x3F80
/* 01AC */ mtc1   $at, $f12
/* 01B0 */ sw     $ra, 0x1C($sp)
/* 01B4 */ sw     $gp, 0x18($sp)
/* 01B8 */ sw     $a3, 0xA4($sp)
/* 01BC */ addiu  $v0, $v0, %lo(data_0)
/* 01C0 */ lw     $at, GOT_ro($gp)
/* 01C4 */ lwc1   $f4, 0x0($v0)
/* 01C8 */ lwc1   $f6, %lo(ro_C)($at)
/* 01CC */ add.s  $f8, $f4, $f6
/* 01D0 */ swc1   $f8, 0x0($v0)
/* 01D4 */ lwc1   $f10, 0x0($v0)
/* 01D8 */ c.lt.s $f12, $f10
/* 01DC */ nop
/* 01E0 */ bc1f   .L1F4
/* 01E4 */ nop
/* 01E8 */ lw     $at, GOT_ro($gp)
/* 01EC */ lwc1   $f16, %lo(ro_10)($at)
/* 01F0 */ swc1   $f16, 0x0($v0)
.L1F4:
/* 01F4 */ lw     $v0, GOT_data($gp)
/* 01F8 */ lw     $at, GOT_ro($gp)
/* 01FC */ addiu  $v0, $v0, %lo(data_4)
/* 0200 */ lwc1   $f18, 0x0($v0)
/* 0204 */ lwc1   $f4, %lo(ro_14)($at)
/* 0208 */ add.s  $f6, $f18, $f4
/* 020C */ swc1   $f6, 0x0($v0)
/* 0210 */ lwc1   $f8, 0x0($v0)
/* 0214 */ c.lt.s $f12, $f8
/* 0218 */ nop
/* 021C */ bc1f   .L230
/* 0220 */ nop
/* 0224 */ lw     $at, GOT_ro($gp)
/* 0228 */ lwc1   $f10, %lo(ro_18)($at)
/* 022C */ swc1   $f10, 0x0($v0)
.L230:
/* 0230 */ bnez   $a0, .L240
/* 0234 */ lw     $t6, 0xA4($sp)
/* 0238 */ b      .L1A90
/* 023C */ addiu  $v0, $zero, -0x1
.L240:
/* 0240 */ lui    $at, 0x20
/* 0244 */ and    $t7, $t6, $at
/* 0248 */ beqz   $t7, .L2A0
/* 024C */ sw     $t7, 0x24($sp)
/* 0250 */ bnel   $a2, $zero, .L264
/* 0254 */ lwc1   $f16, 0xC($a2)
/* 0258 */ b      .L1A90
/* 025C */ addiu  $v0, $zero, -0x1
/* 0260 */ lwc1   $f16, 0xC($a2)
.L264:
/* 0264 */ lb     $t2, 0xAB($sp)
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
/* 0294 */ lh     $t1, 0x0($a2)
/* 0298 */ sb     $t2, 0x96($sp)
/* 029C */ sh     $t1, 0x40($sp)
.L2A0:
/* 02A0 */ mtc1   $zero, $f14
/* 02A4 */ addiu  $t9, $a1, -0x708
/* 02A8 */ addiu  $t3, $zero, -0x1
/* 02AC */ addiu  $t4, $zero, 0xFF
/* 02B0 */ ori    $t5, $zero, 0xFFFF
/* 02B4 */ ori    $t6, $zero, 0xFFFF
/* 02B8 */ ori    $a3, $zero, 0xFFFF
/* 02BC */ ori    $t7, $zero, 0xFFFF
/* 02C0 */ ori    $t8, $zero, 0xFFFF
/* 02C4 */ ori    $t0, $zero, 0xFFFF
/* 02C8 */ sltiu  $at, $t9, 0x1D
/* 02CC */ sw     $zero, 0x7C($sp)
/* 02D0 */ sb     $a1, 0x92($sp)
/* 02D4 */ sw     $a0, 0x34($sp)
/* 02D8 */ sw     $zero, 0x3C($sp)
/* 02DC */ sw     $t3, 0x38($sp)
/* 02E0 */ sb     $t4, 0x94($sp)
/* 02E4 */ sb     $zero, 0x95($sp)
/* 02E8 */ sh     $zero, 0x76($sp)
/* 02EC */ sh     $t5, 0x8C($sp)
/* 02F0 */ sh     $t6, 0x8E($sp)
/* 02F4 */ sw     $t7, 0x80($sp)
/* 02F8 */ sw     $t8, 0x84($sp)
/* 02FC */ sw     $t0, 0x88($sp)
/* 0300 */ sh     $a3, 0x90($sp)
/* 0304 */ sw     $zero, 0x78($sp)
/* 0308 */ swc1   $f14, 0x64($sp)
/* 030C */ swc1   $f14, 0x68($sp)
/* 0310 */ swc1   $f14, 0x6C($sp)
/* 0314 */ swc1   $f14, 0x5C($sp)
/* 0318 */ swc1   $f14, 0x70($sp)
/* 031C */ swc1   $f14, 0x60($sp)
/* 0320 */ beqz   $at, .L19C0
/* 0324 */ swc1   $f14, 0x58($sp)
/* 0328 */ lw     $at, GOT_ro($gp)
/* 032C */ sll    $t9, $t9, 2
/* 0330 */ addu   $at, $at, $t9
/* 0334 */ lw     $t9, %lo(jtbl_1C)($at)
/* 0338 */ addu   $t9, $t9, $gp
/* 033C */ jr     $t9
/* 0340 */ nop
.L344:
/* 0344 */ lw     $t9, GOT_func_800155C4($gp)
/* 0348 */ addiu  $a0, $zero, 0xA
/* 034C */ addiu  $a1, $zero, 0x19
/* 0350 */ jalr   $t9
/* 0354 */ nop
/* 0358 */ lw     $gp, 0x18($sp)
/* 035C */ mtc1   $v0, $f8
/* 0360 */ addiu  $a0, $zero, 0x15E
/* 0364 */ lw     $at, GOT_ro($gp)
/* 0368 */ cvt.s.w $f10, $f8
/* 036C */ lw     $t9, GOT_func_800155C4($gp)
/* 0370 */ lwc1   $f16, %lo(ro_90)($at)
/* 0374 */ lw     $at, GOT_ro($gp)
/* 0378 */ addiu  $a1, $zero, 0x190
/* 037C */ mul.s  $f14, $f10, $f16
/* 0380 */ lwc1   $f18, %lo(ro_94)($at)
/* 0384 */ swc1   $f18, 0x70($sp)
/* 0388 */ jalr   $t9
/* 038C */ swc1   $f14, 0x58($sp)
/* 0390 */ lui    $a2, 0xA10
/* 0394 */ lui    $t1, 0x100
/* 0398 */ addiu  $t2, $zero, 0x62
/* 039C */ lw     $gp, 0x18($sp)
/* 03A0 */ sw     $v0, 0x3C($sp)
/* 03A4 */ ori    $a2, $a2, 0x100
/* 03A8 */ sw     $t1, 0x7C($sp)
/* 03AC */ b      .L19C8
/* 03B0 */ sh     $t2, 0x76($sp)
.L3B4:
/* 03B4 */ lw     $t9, GOT_func_800155C4($gp)
/* 03B8 */ addiu  $a0, $zero, 0xA
/* 03BC */ addiu  $a1, $zero, 0x14
/* 03C0 */ jalr   $t9
/* 03C4 */ nop
/* 03C8 */ lw     $gp, 0x18($sp)
/* 03CC */ mtc1   $v0, $f4
/* 03D0 */ or     $a0, $zero, $zero
/* 03D4 */ lw     $at, GOT_ro($gp)
/* 03D8 */ cvt.s.w $f6, $f4
/* 03DC */ lw     $t9, GOT_func_800155C4($gp)
/* 03E0 */ lwc1   $f8, %lo(ro_98)($at)
/* 03E4 */ addiu  $a1, $zero, 0x1
/* 03E8 */ mul.s  $f10, $f6, $f8
/* 03EC */ jalr   $t9
/* 03F0 */ swc1   $f10, 0x5C($sp)
/* 03F4 */ beqz   $v0, .L408
/* 03F8 */ lw     $gp, 0x18($sp)
/* 03FC */ lwc1   $f16, 0x5C($sp)
/* 0400 */ neg.s  $f18, $f16
/* 0404 */ swc1   $f18, 0x5C($sp)
.L408:
/* 0408 */ lw     $at, GOT_ro($gp)
/* 040C */ lw     $t9, GOT_func_800155C4($gp)
/* 0410 */ addiu  $t3, $zero, 0x78
/* 0414 */ lwc1   $f4, %lo(ro_9C)($at)
/* 0418 */ sw     $t3, 0x3C($sp)
/* 041C */ addiu  $a0, $zero, 0x7F
/* 0420 */ addiu  $a1, $zero, 0xFF
/* 0424 */ jalr   $t9
/* 0428 */ swc1   $f4, 0x70($sp)
/* 042C */ lw     $gp, 0x18($sp)
/* 0430 */ lui    $a2, 0x8048
/* 0434 */ lui    $t4, 0x44
/* 0438 */ lw     $t9, GOT_func_800155C4($gp)
/* 043C */ sb     $v0, 0x94($sp)
/* 0440 */ sw     $t4, 0x7C($sp)
/* 0444 */ sw     $a2, 0x78($sp)
/* 0448 */ addiu  $a0, $zero, 0x525
/* 044C */ jalr   $t9
/* 0450 */ addiu  $a1, $zero, 0x528
/* 0454 */ lw     $gp, 0x18($sp)
/* 0458 */ sh     $v0, 0x76($sp)
/* 045C */ b      .L19C8
/* 0460 */ lw     $a2, 0x78($sp)
.L464:
/* 0464 */ lw     $t9, GOT_func_800155C4($gp)
/* 0468 */ addiu  $a0, $zero, -0x14
/* 046C */ addiu  $a1, $zero, 0x14
/* 0470 */ jalr   $t9
/* 0474 */ nop
/* 0478 */ lw     $gp, 0x18($sp)
/* 047C */ mtc1   $v0, $f6
/* 0480 */ addiu  $a0, $zero, -0x14
/* 0484 */ lw     $at, GOT_ro($gp)
/* 0488 */ cvt.s.w $f8, $f6
/* 048C */ lw     $t9, GOT_func_800155C4($gp)
/* 0490 */ lwc1   $f10, %lo(ro_A0)($at)
/* 0494 */ addiu  $a1, $zero, 0x14
/* 0498 */ mul.s  $f14, $f8, $f10
/* 049C */ jalr   $t9
/* 04A0 */ swc1   $f14, 0x58($sp)
/* 04A4 */ lw     $gp, 0x18($sp)
/* 04A8 */ mtc1   $v0, $f16
/* 04AC */ addiu  $a0, $zero, -0x14
/* 04B0 */ lw     $at, GOT_ro($gp)
/* 04B4 */ cvt.s.w $f18, $f16
/* 04B8 */ lw     $t9, GOT_func_800155C4($gp)
/* 04BC */ lwc1   $f4, %lo(ro_A4)($at)
/* 04C0 */ addiu  $a1, $zero, 0x14
/* 04C4 */ mul.s  $f6, $f18, $f4
/* 04C8 */ jalr   $t9
/* 04CC */ swc1   $f6, 0x5C($sp)
/* 04D0 */ lw     $gp, 0x18($sp)
/* 04D4 */ mtc1   $v0, $f8
/* 04D8 */ lui    $a2, 0x48
/* 04DC */ lw     $at, GOT_ro($gp)
/* 04E0 */ cvt.s.w $f10, $f8
/* 04E4 */ lw     $t9, GOT_func_800155C4($gp)
/* 04E8 */ lwc1   $f16, %lo(ro_A8)($at)
/* 04EC */ lw     $at, GOT_ro($gp)
/* 04F0 */ addiu  $t5, $zero, 0x32
/* 04F4 */ ori    $a2, $a2, 0x100
/* 04F8 */ mul.s  $f2, $f10, $f16
/* 04FC */ lwc1   $f18, %lo(ro_AC)($at)
/* 0500 */ sw     $t5, 0x3C($sp)
/* 0504 */ sw     $a2, 0x78($sp)
/* 0508 */ addiu  $a0, $zero, 0x525
/* 050C */ addiu  $a1, $zero, 0x528
/* 0510 */ swc1   $f18, 0x70($sp)
/* 0514 */ jalr   $t9
/* 0518 */ swc1   $f2, 0x60($sp)
/* 051C */ lw     $gp, 0x18($sp)
/* 0520 */ sh     $v0, 0x76($sp)
/* 0524 */ b      .L19C8
/* 0528 */ lw     $a2, 0x78($sp)
.L52C:
/* 052C */ lw     $at, GOT_ro($gp)
/* 0530 */ addiu  $t6, $zero, 0x64
/* 0534 */ lui    $a2, 0x18
/* 0538 */ lwc1   $f4, %lo(ro_B0)($at)
/* 053C */ addiu  $t7, $zero, 0x208
/* 0540 */ lui    $t8, 0x100
/* 0544 */ sw     $t6, 0x3C($sp)
/* 0548 */ ori    $a2, $a2, 0x210
/* 054C */ sh     $t7, 0x76($sp)
/* 0550 */ sw     $t8, 0x7C($sp)
/* 0554 */ b      .L19C8
/* 0558 */ swc1   $f4, 0x70($sp)
.L55C:
/* 055C */ lw     $t9, GOT_func_800155C4($gp)
/* 0560 */ addiu  $a0, $zero, 0x19
/* 0564 */ addiu  $a1, $zero, 0x4B
/* 0568 */ jalr   $t9
/* 056C */ nop
/* 0570 */ lw     $gp, 0x18($sp)
/* 0574 */ sw     $v0, 0x3C($sp)
/* 0578 */ addiu  $a0, $zero, -0x28
/* 057C */ lw     $t9, GOT_func_800155C4($gp)
/* 0580 */ addiu  $a1, $zero, 0x28
/* 0584 */ jalr   $t9
/* 0588 */ nop
/* 058C */ lw     $gp, 0x18($sp)
/* 0590 */ mtc1   $v0, $f6
/* 0594 */ lw     $t9, 0x3C($sp)
/* 0598 */ lw     $at, GOT_ro($gp)
/* 059C */ cvt.s.w $f8, $f6
/* 05A0 */ mtc1   $t9, $f16
/* 05A4 */ lwc1   $f10, %lo(ro_B4)($at)
/* 05A8 */ lw     $at, GOT_ro($gp)
/* 05AC */ lw     $t9, GOT_func_800155C4($gp)
/* 05B0 */ cvt.s.w $f18, $f16
/* 05B4 */ mul.s  $f14, $f8, $f10
/* 05B8 */ lwc1   $f4, %lo(ro_B8)($at)
/* 05BC */ addiu  $a0, $zero, -0x28
/* 05C0 */ addiu  $a1, $zero, 0x28
/* 05C4 */ mul.s  $f6, $f18, $f4
/* 05C8 */ swc1   $f14, 0x58($sp)
/* 05CC */ jalr   $t9
/* 05D0 */ swc1   $f6, 0x5C($sp)
/* 05D4 */ lw     $gp, 0x18($sp)
/* 05D8 */ mtc1   $v0, $f8
/* 05DC */ addiu  $a0, $zero, 0x32
/* 05E0 */ lw     $at, GOT_ro($gp)
/* 05E4 */ cvt.s.w $f10, $f8
/* 05E8 */ lw     $t9, GOT_func_800155C4($gp)
/* 05EC */ lwc1   $f16, %lo(ro_BC)($at)
/* 05F0 */ addiu  $a1, $zero, 0x64
/* 05F4 */ mul.s  $f2, $f10, $f16
/* 05F8 */ jalr   $t9
/* 05FC */ swc1   $f2, 0x60($sp)
/* 0600 */ lw     $gp, 0x18($sp)
/* 0604 */ mtc1   $v0, $f18
/* 0608 */ lui    $a2, 0x108
/* 060C */ lw     $at, GOT_ro($gp)
/* 0610 */ cvt.s.w $f4, $f18
/* 0614 */ lw     $t9, GOT_func_800155C4($gp)
/* 0618 */ lwc1   $f6, %lo(ro_C0)($at)
/* 061C */ ori    $a2, $a2, 0x2000
/* 0620 */ sw     $a2, 0x78($sp)
/* 0624 */ addiu  $a0, $zero, 0x208
/* 0628 */ mul.s  $f8, $f4, $f6
/* 062C */ addiu  $a1, $zero, 0x20A
/* 0630 */ jalr   $t9
/* 0634 */ swc1   $f8, 0x70($sp)
/* 0638 */ lui    $t1, 0x140
/* 063C */ lw     $gp, 0x18($sp)
/* 0640 */ sh     $v0, 0x76($sp)
/* 0644 */ sw     $t1, 0x7C($sp)
/* 0648 */ b      .L19C8
/* 064C */ lw     $a2, 0x78($sp)
.L650:
/* 0650 */ lw     $t9, GOT_func_800155C4($gp)
/* 0654 */ addiu  $a0, $zero, -0x14
/* 0658 */ addiu  $a1, $zero, 0x14
/* 065C */ jalr   $t9
/* 0660 */ nop
/* 0664 */ lw     $gp, 0x18($sp)
/* 0668 */ mtc1   $v0, $f10
/* 066C */ addiu  $a0, $zero, -0x14
/* 0670 */ lw     $at, GOT_ro($gp)
/* 0674 */ cvt.s.w $f16, $f10
/* 0678 */ lw     $t9, GOT_func_800155C4($gp)
/* 067C */ lwc1   $f18, %lo(ro_C4)($at)
/* 0680 */ addiu  $a1, $zero, 0x14
/* 0684 */ mul.s  $f14, $f16, $f18
/* 0688 */ jalr   $t9
/* 068C */ swc1   $f14, 0x58($sp)
/* 0690 */ lw     $gp, 0x18($sp)
/* 0694 */ mtc1   $v0, $f4
/* 0698 */ addiu  $a0, $zero, -0x14
/* 069C */ lw     $at, GOT_ro($gp)
/* 06A0 */ cvt.s.w $f6, $f4
/* 06A4 */ lw     $t9, GOT_func_800155C4($gp)
/* 06A8 */ lwc1   $f8, %lo(ro_C8)($at)
/* 06AC */ addiu  $a1, $zero, 0x14
/* 06B0 */ mul.s  $f10, $f6, $f8
/* 06B4 */ jalr   $t9
/* 06B8 */ swc1   $f10, 0x5C($sp)
/* 06BC */ lw     $gp, 0x18($sp)
/* 06C0 */ mtc1   $v0, $f16
/* 06C4 */ lui    $a2, 0x48
/* 06C8 */ lw     $at, GOT_ro($gp)
/* 06CC */ cvt.s.w $f18, $f16
/* 06D0 */ lw     $t9, GOT_func_800155C4($gp)
/* 06D4 */ lwc1   $f4, %lo(ro_CC)($at)
/* 06D8 */ lw     $at, GOT_ro($gp)
/* 06DC */ addiu  $t2, $zero, 0x32
/* 06E0 */ ori    $a2, $a2, 0x110
/* 06E4 */ mul.s  $f2, $f18, $f4
/* 06E8 */ lwc1   $f6, %lo(ro_D0)($at)
/* 06EC */ sw     $t2, 0x3C($sp)
/* 06F0 */ sw     $a2, 0x78($sp)
/* 06F4 */ addiu  $a0, $zero, 0x525
/* 06F8 */ addiu  $a1, $zero, 0x528
/* 06FC */ swc1   $f6, 0x70($sp)
/* 0700 */ jalr   $t9
/* 0704 */ swc1   $f2, 0x60($sp)
/* 0708 */ lw     $gp, 0x18($sp)
/* 070C */ sh     $v0, 0x76($sp)
/* 0710 */ b      .L19C8
/* 0714 */ lw     $a2, 0x78($sp)
.L718:
/* 0718 */ lw     $v1, 0xAC($sp)
/* 071C */ lui    $at, 0x40A0
/* 0720 */ mtc1   $at, $f8
/* 0724 */ beqz   $v1, .L738
/* 0728 */ addiu  $t5, $zero, 0x1
/* 072C */ lbu    $t3, 0x0($v1)
/* 0730 */ b      .L740
/* 0734 */ sb     $t3, 0x94($sp)
.L738:
/* 0738 */ addiu  $t4, $zero, 0x7F
/* 073C */ sb     $t4, 0x94($sp)
.L740:
/* 0740 */ lw     $at, GOT_ro($gp)
/* 0744 */ lui    $a2, 0x8
/* 0748 */ addiu  $t6, $zero, 0x525
/* 074C */ lwc1   $f10, %lo(ro_D4)($at)
/* 0750 */ swc1   $f8, 0x68($sp)
/* 0754 */ sw     $t5, 0x3C($sp)
/* 0758 */ ori    $a2, $a2, 0x10
/* 075C */ sh     $t6, 0x76($sp)
/* 0760 */ b      .L19C8
/* 0764 */ swc1   $f10, 0x70($sp)
.L768:
/* 0768 */ lw     $t9, GOT_func_800155C4($gp)
/* 076C */ addiu  $a0, $zero, 0xF
/* 0770 */ addiu  $a1, $zero, 0x2D
/* 0774 */ jalr   $t9
/* 0778 */ nop
/* 077C */ lw     $gp, 0x18($sp)
/* 0780 */ sw     $v0, 0x3C($sp)
/* 0784 */ addiu  $a0, $zero, -0x5
/* 0788 */ lw     $t9, GOT_func_800155C4($gp)
/* 078C */ addiu  $a1, $zero, 0x5
/* 0790 */ jalr   $t9
/* 0794 */ nop
/* 0798 */ mtc1   $v0, $f16
/* 079C */ lw     $gp, 0x18($sp)
/* 07A0 */ addiu  $a0, $zero, -0x5
/* 07A4 */ cvt.s.w $f18, $f16
/* 07A8 */ lw     $t9, GOT_func_800155C4($gp)
/* 07AC */ addiu  $a1, $zero, 0x5
/* 07B0 */ jalr   $t9
/* 07B4 */ swc1   $f18, 0x64($sp)
/* 07B8 */ mtc1   $v0, $f4
/* 07BC */ lw     $gp, 0x18($sp)
/* 07C0 */ addiu  $a0, $zero, -0x28
/* 07C4 */ cvt.s.w $f6, $f4
/* 07C8 */ lw     $t9, GOT_func_800155C4($gp)
/* 07CC */ addiu  $a1, $zero, 0x28
/* 07D0 */ jalr   $t9
/* 07D4 */ swc1   $f6, 0x6C($sp)
/* 07D8 */ lw     $gp, 0x18($sp)
/* 07DC */ mtc1   $v0, $f8
/* 07E0 */ lw     $t7, 0x3C($sp)
/* 07E4 */ lw     $at, GOT_ro($gp)
/* 07E8 */ cvt.s.w $f10, $f8
/* 07EC */ mtc1   $t7, $f18
/* 07F0 */ lwc1   $f16, %lo(ro_D8)($at)
/* 07F4 */ lw     $at, GOT_ro($gp)
/* 07F8 */ lw     $t9, GOT_func_800155C4($gp)
/* 07FC */ cvt.s.w $f4, $f18
/* 0800 */ mul.s  $f14, $f10, $f16
/* 0804 */ lwc1   $f6, %lo(ro_DC)($at)
/* 0808 */ addiu  $a0, $zero, -0x28
/* 080C */ addiu  $a1, $zero, 0x28
/* 0810 */ mul.s  $f8, $f4, $f6
/* 0814 */ swc1   $f14, 0x58($sp)
/* 0818 */ jalr   $t9
/* 081C */ swc1   $f8, 0x5C($sp)
/* 0820 */ lw     $gp, 0x18($sp)
/* 0824 */ mtc1   $v0, $f10
/* 0828 */ addiu  $a0, $zero, 0x32
/* 082C */ lw     $at, GOT_ro($gp)
/* 0830 */ cvt.s.w $f16, $f10
/* 0834 */ lw     $t9, GOT_func_800155C4($gp)
/* 0838 */ lwc1   $f18, %lo(ro_E0)($at)
/* 083C */ addiu  $a1, $zero, 0x46
/* 0840 */ mul.s  $f2, $f16, $f18
/* 0844 */ jalr   $t9
/* 0848 */ swc1   $f2, 0x60($sp)
/* 084C */ lw     $gp, 0x18($sp)
/* 0850 */ mtc1   $v0, $f4
/* 0854 */ lui    $t9, 0x140
/* 0858 */ lw     $at, GOT_ro($gp)
/* 085C */ cvt.s.w $f6, $f4
/* 0860 */ sw     $t9, 0x7C($sp)
/* 0864 */ lwc1   $f8, %lo(ro_E4)($at)
/* 0868 */ lw     $t9, GOT_func_800155C4($gp)
/* 086C */ lui    $a2, 0x108
/* 0870 */ addiu  $t8, $zero, 0xA0
/* 0874 */ mul.s  $f10, $f6, $f8
/* 0878 */ ori    $a2, $a2, 0x2010
/* 087C */ sb     $t8, 0x94($sp)
/* 0880 */ sw     $a2, 0x78($sp)
/* 0884 */ addiu  $a0, $zero, 0x208
/* 0888 */ addiu  $a1, $zero, 0x20A
/* 088C */ jalr   $t9
/* 0890 */ swc1   $f10, 0x70($sp)
/* 0894 */ lw     $gp, 0x18($sp)
/* 0898 */ sh     $v0, 0x76($sp)
/* 089C */ b      .L19C8
/* 08A0 */ lw     $a2, 0x78($sp)
.L8A4:
/* 08A4 */ lw     $t9, GOT_func_800155C4($gp)
/* 08A8 */ addiu  $a0, $zero, 0xF
/* 08AC */ addiu  $a1, $zero, 0x4B
/* 08B0 */ jalr   $t9
/* 08B4 */ nop
/* 08B8 */ lw     $gp, 0x18($sp)
/* 08BC */ lui    $at, 0x4170
/* 08C0 */ mtc1   $at, $f16
/* 08C4 */ lw     $t9, GOT_func_800155C4($gp)
/* 08C8 */ lui    $at, 0xC0A0
/* 08CC */ mtc1   $at, $f18
/* 08D0 */ sw     $v0, 0x3C($sp)
/* 08D4 */ addiu  $a0, $zero, -0x1E
/* 08D8 */ addiu  $a1, $zero, 0x1E
/* 08DC */ swc1   $f16, 0x68($sp)
/* 08E0 */ jalr   $t9
/* 08E4 */ swc1   $f18, 0x6C($sp)
/* 08E8 */ lw     $gp, 0x18($sp)
/* 08EC */ mtc1   $v0, $f4
/* 08F0 */ lw     $t1, 0x3C($sp)
/* 08F4 */ lw     $at, GOT_ro($gp)
/* 08F8 */ cvt.s.w $f6, $f4
/* 08FC */ mtc1   $t1, $f10
/* 0900 */ lwc1   $f8, %lo(ro_E8)($at)
/* 0904 */ lw     $at, GOT_ro($gp)
/* 0908 */ lw     $t9, GOT_func_800155C4($gp)
/* 090C */ cvt.s.w $f16, $f10
/* 0910 */ mul.s  $f14, $f6, $f8
/* 0914 */ lwc1   $f18, %lo(ro_EC)($at)
/* 0918 */ addiu  $a0, $zero, 0x14
/* 091C */ addiu  $a1, $zero, 0x46
/* 0920 */ mul.s  $f4, $f16, $f18
/* 0924 */ swc1   $f14, 0x58($sp)
/* 0928 */ jalr   $t9
/* 092C */ swc1   $f4, 0x5C($sp)
/* 0930 */ lw     $gp, 0x18($sp)
/* 0934 */ mtc1   $v0, $f6
/* 0938 */ addiu  $a0, $zero, 0x28
/* 093C */ lw     $at, GOT_ro($gp)
/* 0940 */ cvt.s.w $f8, $f6
/* 0944 */ lw     $t9, GOT_func_800155C4($gp)
/* 0948 */ lwc1   $f10, %lo(ro_F0)($at)
/* 094C */ addiu  $a1, $zero, 0x3C
/* 0950 */ mul.s  $f2, $f8, $f10
/* 0954 */ jalr   $t9
/* 0958 */ swc1   $f2, 0x60($sp)
/* 095C */ lw     $gp, 0x18($sp)
/* 0960 */ mtc1   $v0, $f16
/* 0964 */ addiu  $a0, $zero, 0x3C
/* 0968 */ lw     $at, GOT_ro($gp)
/* 096C */ cvt.s.w $f18, $f16
/* 0970 */ lw     $t9, GOT_func_800155C4($gp)
/* 0974 */ lwc1   $f4, %lo(ro_F4)($at)
/* 0978 */ addiu  $a1, $zero, 0xA0
/* 097C */ mul.s  $f6, $f18, $f4
/* 0980 */ jalr   $t9
/* 0984 */ swc1   $f6, 0x70($sp)
/* 0988 */ lui    $a2, 0x8108
/* 098C */ addiu  $t2, $zero, 0x32
/* 0990 */ lw     $gp, 0x18($sp)
/* 0994 */ sb     $v0, 0x94($sp)
/* 0998 */ ori    $a2, $a2, 0x200
/* 099C */ b      .L19C8
/* 09A0 */ sh     $t2, 0x76($sp)
.L9A4:
/* 09A4 */ lw     $t9, GOT_func_800155C4($gp)
/* 09A8 */ addiu  $a0, $zero, 0x23
/* 09AC */ addiu  $a1, $zero, 0x4B
/* 09B0 */ jalr   $t9
/* 09B4 */ nop
/* 09B8 */ lw     $gp, 0x18($sp)
/* 09BC */ lui    $at, 0x4170
/* 09C0 */ mtc1   $at, $f8
/* 09C4 */ lw     $t9, GOT_func_800155C4($gp)
/* 09C8 */ lui    $at, 0xC0A0
/* 09CC */ mtc1   $at, $f10
/* 09D0 */ sw     $v0, 0x3C($sp)
/* 09D4 */ addiu  $a0, $zero, -0x32
/* 09D8 */ addiu  $a1, $zero, 0x32
/* 09DC */ swc1   $f8, 0x68($sp)
/* 09E0 */ jalr   $t9
/* 09E4 */ swc1   $f10, 0x6C($sp)
/* 09E8 */ lw     $gp, 0x18($sp)
/* 09EC */ mtc1   $v0, $f16
/* 09F0 */ lw     $t3, 0x3C($sp)
/* 09F4 */ lw     $at, GOT_ro($gp)
/* 09F8 */ cvt.s.w $f18, $f16
/* 09FC */ mtc1   $t3, $f6
/* 0A00 */ lwc1   $f4, %lo(ro_F8)($at)
/* 0A04 */ lw     $at, GOT_ro($gp)
/* 0A08 */ lw     $t9, GOT_func_800155C4($gp)
/* 0A0C */ cvt.s.w $f8, $f6
/* 0A10 */ mul.s  $f14, $f18, $f4
/* 0A14 */ lwc1   $f10, %lo(ro_FC)($at)
/* 0A18 */ addiu  $a0, $zero, 0x14
/* 0A1C */ addiu  $a1, $zero, 0x3C
/* 0A20 */ mul.s  $f16, $f8, $f10
/* 0A24 */ swc1   $f14, 0x58($sp)
/* 0A28 */ jalr   $t9
/* 0A2C */ swc1   $f16, 0x5C($sp)
/* 0A30 */ lw     $gp, 0x18($sp)
/* 0A34 */ mtc1   $v0, $f18
/* 0A38 */ addiu  $a0, $zero, 0x28
/* 0A3C */ lw     $at, GOT_ro($gp)
/* 0A40 */ cvt.s.w $f4, $f18
/* 0A44 */ lw     $t9, GOT_func_800155C4($gp)
/* 0A48 */ lwc1   $f6, %lo(ro_100)($at)
/* 0A4C */ addiu  $a1, $zero, 0x3C
/* 0A50 */ mul.s  $f2, $f4, $f6
/* 0A54 */ jalr   $t9
/* 0A58 */ swc1   $f2, 0x60($sp)
/* 0A5C */ lw     $gp, 0x18($sp)
/* 0A60 */ mtc1   $v0, $f8
/* 0A64 */ addiu  $a0, $zero, 0x64
/* 0A68 */ lw     $at, GOT_ro($gp)
/* 0A6C */ cvt.s.w $f10, $f8
/* 0A70 */ lw     $t9, GOT_func_800155C4($gp)
/* 0A74 */ lwc1   $f16, %lo(ro_104)($at)
/* 0A78 */ addiu  $a1, $zero, 0xC8
/* 0A7C */ mul.s  $f18, $f10, $f16
/* 0A80 */ jalr   $t9
/* 0A84 */ swc1   $f18, 0x70($sp)
/* 0A88 */ lui    $a2, 0x8108
/* 0A8C */ addiu  $t4, $zero, 0x32
/* 0A90 */ lw     $gp, 0x18($sp)
/* 0A94 */ sb     $v0, 0x94($sp)
/* 0A98 */ ori    $a2, $a2, 0x200
/* 0A9C */ b      .L19C8
/* 0AA0 */ sh     $t4, 0x76($sp)
.LAA4:
/* 0AA4 */ lw     $t9, GOT_func_800155C4($gp)
/* 0AA8 */ addiu  $a0, $zero, 0x32
/* 0AAC */ addiu  $a1, $zero, 0x64
/* 0AB0 */ jalr   $t9
/* 0AB4 */ nop
/* 0AB8 */ lw     $gp, 0x18($sp)
/* 0ABC */ sw     $v0, 0x3C($sp)
/* 0AC0 */ addiu  $a0, $zero, -0x14
/* 0AC4 */ lw     $t9, GOT_func_800155C4($gp)
/* 0AC8 */ addiu  $a1, $zero, 0x14
/* 0ACC */ jalr   $t9
/* 0AD0 */ nop
/* 0AD4 */ lw     $gp, 0x18($sp)
/* 0AD8 */ mtc1   $v0, $f4
/* 0ADC */ lw     $t5, 0x3C($sp)
/* 0AE0 */ lw     $at, GOT_ro($gp)
/* 0AE4 */ cvt.s.w $f6, $f4
/* 0AE8 */ mtc1   $t5, $f10
/* 0AEC */ lwc1   $f8, %lo(ro_108)($at)
/* 0AF0 */ lw     $at, GOT_ro($gp)
/* 0AF4 */ lw     $t9, GOT_func_800155C4($gp)
/* 0AF8 */ cvt.s.w $f16, $f10
/* 0AFC */ mul.s  $f14, $f6, $f8
/* 0B00 */ lwc1   $f18, %lo(ro_10C)($at)
/* 0B04 */ addiu  $a0, $zero, -0x14
/* 0B08 */ addiu  $a1, $zero, 0x14
/* 0B0C */ mul.s  $f4, $f16, $f18
/* 0B10 */ swc1   $f14, 0x58($sp)
/* 0B14 */ jalr   $t9
/* 0B18 */ swc1   $f4, 0x5C($sp)
/* 0B1C */ lw     $gp, 0x18($sp)
/* 0B20 */ mtc1   $v0, $f6
/* 0B24 */ or     $a0, $zero, $zero
/* 0B28 */ lw     $at, GOT_ro($gp)
/* 0B2C */ cvt.s.w $f8, $f6
/* 0B30 */ lw     $t9, GOT_func_800155C4($gp)
/* 0B34 */ lwc1   $f10, %lo(ro_110)($at)
/* 0B38 */ lw     $at, GOT_ro($gp)
/* 0B3C */ addiu  $a1, $zero, 0x2
/* 0B40 */ mul.s  $f2, $f8, $f10
/* 0B44 */ lwc1   $f16, %lo(ro_114)($at)
/* 0B48 */ swc1   $f16, 0x70($sp)
/* 0B4C */ jalr   $t9
/* 0B50 */ swc1   $f2, 0x60($sp)
/* 0B54 */ beqz   $v0, .LB68
/* 0B58 */ lw     $gp, 0x18($sp)
/* 0B5C */ lui    $a2, 0xA10
/* 0B60 */ b      .LB70
/* 0B64 */ ori    $a2, $a2, 0x8
.LB68:
/* 0B68 */ lui    $a2, 0x18
/* 0B6C */ ori    $a2, $a2, 0x8
.LB70:
/* 0B70 */ lui    $t6, 0x140
/* 0B74 */ addiu  $t7, $zero, 0x5F
/* 0B78 */ sw     $t6, 0x7C($sp)
/* 0B7C */ b      .L19C8
/* 0B80 */ sh     $t7, 0x76($sp)
.LB84:
/* 0B84 */ lui    $at, 0x4150
/* 0B88 */ mtc1   $at, $f18
/* 0B8C */ lw     $at, GOT_ro($gp)
/* 0B90 */ addiu  $t8, $zero, 0x32
/* 0B94 */ addiu  $t9, $zero, 0x60
/* 0B98 */ lwc1   $f4, %lo(ro_118)($at)
/* 0B9C */ lui    $a2, 0xA10
/* 0BA0 */ addiu  $t1, $zero, 0x74
/* 0BA4 */ sw     $t8, 0x3C($sp)
/* 0BA8 */ sb     $t9, 0x94($sp)
/* 0BAC */ ori    $a2, $a2, 0x100
/* 0BB0 */ sh     $t1, 0x76($sp)
/* 0BB4 */ swc1   $f18, 0x68($sp)
/* 0BB8 */ b      .L19C8
/* 0BBC */ swc1   $f4, 0x70($sp)
.LBC0:
/* 0BC0 */ lw     $t9, GOT_func_800155C4($gp)
/* 0BC4 */ addiu  $a0, $zero, 0x3C
/* 0BC8 */ addiu  $a1, $zero, 0xA0
/* 0BCC */ jalr   $t9
/* 0BD0 */ nop
/* 0BD4 */ lw     $v1, 0xAC($sp)
/* 0BD8 */ lw     $gp, 0x18($sp)
/* 0BDC */ sb     $v0, 0x94($sp)
/* 0BE0 */ beqz   $v1, .LCC0
/* 0BE4 */ andi   $t3, $v0, 0xFF
/* 0BE8 */ lbu    $t2, 0x0($v1)
/* 0BEC */ mtc1   $t3, $f4
/* 0BF0 */ lui    $at, 0x4F80
/* 0BF4 */ mtc1   $t2, $f6
/* 0BF8 */ bgez   $t2, .LC0C
/* 0BFC */ cvt.s.w $f8, $f6
/* 0C00 */ mtc1   $at, $f10
/* 0C04 */ nop
/* 0C08 */ add.s  $f8, $f8, $f10
.LC0C:
/* 0C0C */ lui    $at, 0x437F
/* 0C10 */ mtc1   $at, $f16
/* 0C14 */ cvt.s.w $f6, $f4
/* 0C18 */ bgez   $t3, .LC30
/* 0C1C */ div.s  $f18, $f8, $f16
/* 0C20 */ lui    $at, 0x4F80
/* 0C24 */ mtc1   $at, $f10
/* 0C28 */ nop
/* 0C2C */ add.s  $f6, $f6, $f10
.LC30:
/* 0C30 */ mul.s  $f8, $f18, $f6
/* 0C34 */ addiu  $t5, $zero, 0x1
/* 0C38 */ lui    $at, 0x4F00
/* 0C3C */ cfc1   $t4, $31
/* 0C40 */ ctc1   $t5, $31
/* 0C44 */ nop
/* 0C48 */ cvt.w.s $f16, $f8
/* 0C4C */ cfc1   $t5, $31
/* 0C50 */ nop
/* 0C54 */ andi   $t5, $t5, 0x78
/* 0C58 */ beql   $t5, $zero, .LCA8
/* 0C5C */ mfc1   $t5, $f16
/* 0C60 */ mtc1   $at, $f16
/* 0C64 */ addiu  $t5, $zero, 0x1
/* 0C68 */ sub.s  $f16, $f8, $f16
/* 0C6C */ ctc1   $t5, $31
/* 0C70 */ nop
/* 0C74 */ cvt.w.s $f16, $f16
/* 0C78 */ cfc1   $t5, $31
/* 0C7C */ nop
/* 0C80 */ andi   $t5, $t5, 0x78
/* 0C84 */ bnez   $t5, .LC9C
/* 0C88 */ nop
/* 0C8C */ mfc1   $t5, $f16
/* 0C90 */ lui    $at, 0x8000
/* 0C94 */ b      .LCB4
/* 0C98 */ or     $t5, $t5, $at
.LC9C:
/* 0C9C */ b      .LCB4
/* 0CA0 */ addiu  $t5, $zero, -0x1
/* 0CA4 */ mfc1   $t5, $f16
.LCA8:
/* 0CA8 */ nop
/* 0CAC */ bltz   $t5, .LC9C
/* 0CB0 */ nop
.LCB4:
/* 0CB4 */ ctc1   $t4, $31
/* 0CB8 */ sb     $t5, 0x94($sp)
/* 0CBC */ nop
.LCC0:
/* 0CC0 */ lw     $t9, GOT_func_800155C4($gp)
/* 0CC4 */ addiu  $a0, $zero, 0x32
/* 0CC8 */ addiu  $a1, $zero, 0x64
/* 0CCC */ jalr   $t9
/* 0CD0 */ nop
/* 0CD4 */ lw     $gp, 0x18($sp)
/* 0CD8 */ mtc1   $v0, $f4
/* 0CDC */ addiu  $t6, $zero, 0x1
/* 0CE0 */ lw     $at, GOT_ro($gp)
/* 0CE4 */ cvt.s.w $f10, $f4
/* 0CE8 */ lui    $a2, 0x8
/* 0CEC */ lwc1   $f18, %lo(ro_11C)($at)
/* 0CF0 */ addiu  $t7, $zero, 0x32
/* 0CF4 */ sw     $t6, 0x3C($sp)
/* 0CF8 */ ori    $a2, $a2, 0x10
/* 0CFC */ mul.s  $f6, $f10, $f18
/* 0D00 */ sh     $t7, 0x76($sp)
/* 0D04 */ b      .L19C8
/* 0D08 */ swc1   $f6, 0x70($sp)
.LD0C:
/* 0D0C */ lw     $v1, 0xAC($sp)
/* 0D10 */ beqz   $v1, .LDD4
/* 0D14 */ nop
/* 0D18 */ lw     $t9, GOT_func_800155C4($gp)
/* 0D1C */ addiu  $a0, $zero, -0x19
/* 0D20 */ addiu  $a1, $zero, 0x19
/* 0D24 */ jalr   $t9
/* 0D28 */ nop
/* 0D2C */ lw     $gp, 0x18($sp)
/* 0D30 */ mtc1   $v0, $f8
/* 0D34 */ addiu  $a0, $zero, 0x5
/* 0D38 */ lw     $at, GOT_ro($gp)
/* 0D3C */ cvt.s.w $f16, $f8
/* 0D40 */ lw     $t9, GOT_func_800155C4($gp)
/* 0D44 */ lwc1   $f4, %lo(ro_120)($at)
/* 0D48 */ addiu  $a1, $zero, 0x32
/* 0D4C */ mul.s  $f14, $f16, $f4
/* 0D50 */ jalr   $t9
/* 0D54 */ swc1   $f14, 0x58($sp)
/* 0D58 */ lw     $gp, 0x18($sp)
/* 0D5C */ mtc1   $v0, $f10
/* 0D60 */ addiu  $a0, $zero, -0x19
/* 0D64 */ lw     $at, GOT_ro($gp)
/* 0D68 */ cvt.s.w $f18, $f10
/* 0D6C */ lw     $t9, GOT_func_800155C4($gp)
/* 0D70 */ lwc1   $f6, %lo(ro_124)($at)
/* 0D74 */ addiu  $a1, $zero, 0x19
/* 0D78 */ mul.s  $f8, $f18, $f6
/* 0D7C */ jalr   $t9
/* 0D80 */ swc1   $f8, 0x5C($sp)
/* 0D84 */ lw     $gp, 0x18($sp)
/* 0D88 */ mtc1   $v0, $f16
/* 0D8C */ addiu  $a0, $zero, 0x28
/* 0D90 */ lw     $at, GOT_ro($gp)
/* 0D94 */ cvt.s.w $f4, $f16
/* 0D98 */ lw     $t9, GOT_func_800155C4($gp)
/* 0D9C */ lwc1   $f10, %lo(ro_128)($at)
/* 0DA0 */ lw     $at, GOT_ro($gp)
/* 0DA4 */ addiu  $a1, $zero, 0x78
/* 0DA8 */ mul.s  $f2, $f4, $f10
/* 0DAC */ lwc1   $f18, %lo(ro_12C)($at)
/* 0DB0 */ swc1   $f18, 0x70($sp)
/* 0DB4 */ jalr   $t9
/* 0DB8 */ swc1   $f2, 0x60($sp)
/* 0DBC */ lui    $t8, 0x40
/* 0DC0 */ lw     $gp, 0x18($sp)
/* 0DC4 */ sw     $v0, 0x3C($sp)
/* 0DC8 */ lui    $a2, 0x8048
/* 0DCC */ b      .LE14
/* 0DD0 */ sw     $t8, 0x7C($sp)
.LDD4:
/* 0DD4 */ lw     $t9, GOT_func_800155C4($gp)
/* 0DD8 */ addiu  $a0, $zero, 0x32
/* 0DDC */ addiu  $a1, $zero, 0x64
/* 0DE0 */ jalr   $t9
/* 0DE4 */ nop
/* 0DE8 */ lw     $gp, 0x18($sp)
/* 0DEC */ mtc1   $v0, $f6
/* 0DF0 */ addiu  $t9, $zero, 0x78
/* 0DF4 */ lw     $at, GOT_ro($gp)
/* 0DF8 */ cvt.s.w $f8, $f6
/* 0DFC */ lui    $a2, 0x8058
/* 0E00 */ lwc1   $f16, %lo(ro_130)($at)
/* 0E04 */ sw     $t9, 0x3C($sp)
/* 0E08 */ ori    $a2, $a2, 0x210
/* 0E0C */ mul.s  $f4, $f8, $f16
/* 0E10 */ swc1   $f4, 0x70($sp)
.LE14:
/* 0E14 */ addiu  $t1, $zero, 0xFF
/* 0E18 */ addiu  $t2, $zero, 0x32
/* 0E1C */ sb     $t1, 0x94($sp)
/* 0E20 */ b      .L19C8
/* 0E24 */ sh     $t2, 0x76($sp)
.LE28:
/* 0E28 */ lw     $t9, GOT_func_800155C4($gp)
/* 0E2C */ addiu  $a0, $zero, -0x14
/* 0E30 */ addiu  $a1, $zero, 0x14
/* 0E34 */ jalr   $t9
/* 0E38 */ nop
/* 0E3C */ mtc1   $v0, $f10
/* 0E40 */ lw     $gp, 0x18($sp)
/* 0E44 */ addiu  $a0, $zero, -0x14
/* 0E48 */ cvt.s.w $f18, $f10
/* 0E4C */ lw     $t9, GOT_func_800155C4($gp)
/* 0E50 */ addiu  $a1, $zero, 0x14
/* 0E54 */ jalr   $t9
/* 0E58 */ swc1   $f18, 0x64($sp)
/* 0E5C */ mtc1   $v0, $f6
/* 0E60 */ lw     $gp, 0x18($sp)
/* 0E64 */ addiu  $a0, $zero, -0x14
/* 0E68 */ cvt.s.w $f8, $f6
/* 0E6C */ lw     $t9, GOT_func_800155C4($gp)
/* 0E70 */ addiu  $a1, $zero, 0x14
/* 0E74 */ jalr   $t9
/* 0E78 */ swc1   $f8, 0x68($sp)
/* 0E7C */ mtc1   $v0, $f16
/* 0E80 */ lw     $gp, 0x18($sp)
/* 0E84 */ addiu  $a0, $zero, 0x5A
/* 0E88 */ cvt.s.w $f4, $f16
/* 0E8C */ lw     $t9, GOT_func_800155C4($gp)
/* 0E90 */ addiu  $a1, $zero, 0x64
/* 0E94 */ jalr   $t9
/* 0E98 */ swc1   $f4, 0x6C($sp)
/* 0E9C */ lw     $gp, 0x18($sp)
/* 0EA0 */ mtc1   $v0, $f10
/* 0EA4 */ addiu  $t3, $zero, 0xF
/* 0EA8 */ lw     $at, GOT_ro($gp)
/* 0EAC */ cvt.s.w $f18, $f10
/* 0EB0 */ lw     $t9, GOT_func_800155C4($gp)
/* 0EB4 */ lwc1   $f6, %lo(ro_134)($at)
/* 0EB8 */ sb     $t3, 0x95($sp)
/* 0EBC */ addiu  $a0, $zero, 0x5A
/* 0EC0 */ addiu  $a1, $zero, 0x64
/* 0EC4 */ mul.s  $f8, $f18, $f6
/* 0EC8 */ jalr   $t9
/* 0ECC */ swc1   $f8, 0x5C($sp)
/* 0ED0 */ lw     $gp, 0x18($sp)
/* 0ED4 */ mtc1   $v0, $f16
/* 0ED8 */ lui    $a2, 0x8008
/* 0EDC */ lw     $at, GOT_ro($gp)
/* 0EE0 */ cvt.s.w $f4, $f16
/* 0EE4 */ lw     $t9, GOT_func_800155C4($gp)
/* 0EE8 */ lwc1   $f10, %lo(ro_138)($at)
/* 0EEC */ ori    $a2, $a2, 0x100
/* 0EF0 */ lui    $t4, 0x100
/* 0EF4 */ sw     $t4, 0x7C($sp)
/* 0EF8 */ mul.s  $f18, $f4, $f10
/* 0EFC */ sw     $a2, 0x78($sp)
/* 0F00 */ addiu  $a0, $zero, 0x96
/* 0F04 */ addiu  $a1, $zero, 0xC8
/* 0F08 */ jalr   $t9
/* 0F0C */ swc1   $f18, 0x70($sp)
/* 0F10 */ lw     $gp, 0x18($sp)
/* 0F14 */ sb     $v0, 0x94($sp)
/* 0F18 */ addiu  $a0, $zero, 0x32
/* 0F1C */ lw     $t9, GOT_func_800155C4($gp)
/* 0F20 */ addiu  $a1, $zero, 0x46
/* 0F24 */ jalr   $t9
/* 0F28 */ nop
/* 0F2C */ addiu  $t5, $zero, 0x1A1
/* 0F30 */ lw     $gp, 0x18($sp)
/* 0F34 */ sw     $v0, 0x3C($sp)
/* 0F38 */ sh     $t5, 0x76($sp)
/* 0F3C */ b      .L19C8
/* 0F40 */ lw     $a2, 0x78($sp)
.LF44:
/* 0F44 */ lw     $t9, GOT_func_800155C4($gp)
/* 0F48 */ addiu  $a0, $zero, -0x96
/* 0F4C */ addiu  $a1, $zero, 0x96
/* 0F50 */ jalr   $t9
/* 0F54 */ nop
/* 0F58 */ lw     $gp, 0x18($sp)
/* 0F5C */ mtc1   $v0, $f6
/* 0F60 */ addiu  $a0, $zero, 0x64
/* 0F64 */ lw     $at, GOT_ro($gp)
/* 0F68 */ cvt.s.w $f8, $f6
/* 0F6C */ lw     $t9, GOT_func_800155C4($gp)
/* 0F70 */ lwc1   $f16, %lo(ro_13C)($at)
/* 0F74 */ addiu  $a1, $zero, 0x12C
/* 0F78 */ mul.s  $f4, $f8, $f16
/* 0F7C */ jalr   $t9
/* 0F80 */ swc1   $f4, 0x64($sp)
/* 0F84 */ lw     $gp, 0x18($sp)
/* 0F88 */ mtc1   $v0, $f10
/* 0F8C */ addiu  $a0, $zero, -0x96
/* 0F90 */ lw     $at, GOT_ro($gp)
/* 0F94 */ cvt.s.w $f18, $f10
/* 0F98 */ lw     $t9, GOT_func_800155C4($gp)
/* 0F9C */ lwc1   $f6, %lo(ro_140)($at)
/* 0FA0 */ addiu  $a1, $zero, -0x32
/* 0FA4 */ mul.s  $f8, $f18, $f6
/* 0FA8 */ jalr   $t9
/* 0FAC */ swc1   $f8, 0x68($sp)
/* 0FB0 */ lw     $gp, 0x18($sp)
/* 0FB4 */ mtc1   $v0, $f16
/* 0FB8 */ addiu  $a0, $zero, 0x32
/* 0FBC */ lw     $at, GOT_ro($gp)
/* 0FC0 */ cvt.s.w $f4, $f16
/* 0FC4 */ lw     $t9, GOT_func_800155C4($gp)
/* 0FC8 */ lwc1   $f10, %lo(ro_144)($at)
/* 0FCC */ lw     $at, GOT_ro($gp)
/* 0FD0 */ addiu  $a1, $zero, 0x96
/* 0FD4 */ mul.s  $f18, $f4, $f10
/* 0FD8 */ lwc1   $f6, %lo(ro_148)($at)
/* 0FDC */ swc1   $f6, 0x70($sp)
/* 0FE0 */ jalr   $t9
/* 0FE4 */ swc1   $f18, 0x6C($sp)
/* 0FE8 */ lw     $gp, 0x18($sp)
/* 0FEC */ lui    $a2, 0x8048
/* 0FF0 */ ori    $a2, $a2, 0x110
/* 0FF4 */ lw     $t9, GOT_func_800155C4($gp)
/* 0FF8 */ sw     $v0, 0x3C($sp)
/* 0FFC */ sw     $a2, 0x78($sp)
/* 1000 */ addiu  $a0, $zero, 0x527
/* 1004 */ jalr   $t9
/* 1008 */ addiu  $a1, $zero, 0x528
/* 100C */ lw     $gp, 0x18($sp)
/* 1010 */ sh     $v0, 0x76($sp)
/* 1014 */ b      .L19C8
/* 1018 */ lw     $a2, 0x78($sp)
.L101C:
/* 101C */ lw     $t9, GOT_func_800155C4($gp)
/* 1020 */ addiu  $a0, $zero, 0x8
/* 1024 */ addiu  $a1, $zero, 0xA
/* 1028 */ jalr   $t9
/* 102C */ nop
/* 1030 */ lw     $gp, 0x18($sp)
/* 1034 */ mtc1   $v0, $f8
/* 1038 */ lui    $at, 0x3F80
/* 103C */ mtc1   $at, $f12
/* 1040 */ cvt.s.w $f16, $f8
/* 1044 */ lw     $at, GOT_ro($gp)
/* 1048 */ lw     $v1, 0xAC($sp)
/* 104C */ lwc1   $f4, %lo(ro_14C)($at)
/* 1050 */ lui    $at, 0x428C
/* 1054 */ mul.s  $f10, $f16, $f4
/* 1058 */ beqz   $v1, .L107C
/* 105C */ swc1   $f10, 0x5C($sp)
/* 1060 */ lwc1   $f18, 0x0($v1)
/* 1064 */ mtc1   $at, $f6
/* 1068 */ nop
/* 106C */ div.s  $f8, $f18, $f6
/* 1070 */ add.s  $f16, $f12, $f8
/* 1074 */ mul.s  $f4, $f10, $f16
/* 1078 */ swc1   $f4, 0x5C($sp)
.L107C:
/* 107C */ lw     $t9, GOT_func_800155C4($gp)
/* 1080 */ addiu  $a0, $zero, 0x6
/* 1084 */ addiu  $a1, $zero, 0xC
/* 1088 */ jalr   $t9
/* 108C */ nop
/* 1090 */ lw     $gp, 0x18($sp)
/* 1094 */ mtc1   $v0, $f18
/* 1098 */ addiu  $a0, $zero, 0x3C
/* 109C */ lw     $at, GOT_ro($gp)
/* 10A0 */ cvt.s.w $f6, $f18
/* 10A4 */ lw     $t9, GOT_func_800155C4($gp)
/* 10A8 */ lwc1   $f8, %lo(ro_150)($at)
/* 10AC */ addiu  $a1, $zero, 0x64
/* 10B0 */ mul.s  $f10, $f6, $f8
/* 10B4 */ jalr   $t9
/* 10B8 */ swc1   $f10, 0x70($sp)
/* 10BC */ lui    $t6, 0x144
/* 10C0 */ addiu  $t7, $zero, 0x162
/* 10C4 */ addiu  $t8, $zero, 0x7F
/* 10C8 */ lw     $gp, 0x18($sp)
/* 10CC */ sw     $v0, 0x3C($sp)
/* 10D0 */ lui    $a2, 0x8018
/* 10D4 */ sw     $t6, 0x7C($sp)
/* 10D8 */ sh     $t7, 0x76($sp)
/* 10DC */ b      .L19C8
/* 10E0 */ sb     $t8, 0x94($sp)
.L10E4:
/* 10E4 */ lw     $t9, GOT_func_800155C4($gp)
/* 10E8 */ addiu  $a0, $zero, -0x32
/* 10EC */ addiu  $a1, $zero, 0x32
/* 10F0 */ jalr   $t9
/* 10F4 */ nop
/* 10F8 */ mtc1   $v0, $f16
/* 10FC */ lw     $gp, 0x18($sp)
/* 1100 */ addiu  $a0, $zero, -0x32
/* 1104 */ cvt.s.w $f4, $f16
/* 1108 */ lw     $t9, GOT_func_800155C4($gp)
/* 110C */ addiu  $a1, $zero, 0x32
/* 1110 */ jalr   $t9
/* 1114 */ swc1   $f4, 0x64($sp)
/* 1118 */ mtc1   $v0, $f18
/* 111C */ lw     $gp, 0x18($sp)
/* 1120 */ addiu  $a0, $zero, -0x32
/* 1124 */ cvt.s.w $f6, $f18
/* 1128 */ lw     $t9, GOT_func_800155C4($gp)
/* 112C */ addiu  $a1, $zero, 0x32
/* 1130 */ jalr   $t9
/* 1134 */ swc1   $f6, 0x68($sp)
/* 1138 */ mtc1   $v0, $f8
/* 113C */ lw     $gp, 0x18($sp)
/* 1140 */ addiu  $a0, $zero, 0x5A
/* 1144 */ cvt.s.w $f10, $f8
/* 1148 */ lw     $t9, GOT_func_800155C4($gp)
/* 114C */ addiu  $a1, $zero, 0x64
/* 1150 */ jalr   $t9
/* 1154 */ swc1   $f10, 0x6C($sp)
/* 1158 */ lw     $gp, 0x18($sp)
/* 115C */ mtc1   $v0, $f16
/* 1160 */ or     $a0, $zero, $zero
/* 1164 */ lw     $at, GOT_ro($gp)
/* 1168 */ cvt.s.w $f4, $f16
/* 116C */ lw     $t9, GOT_func_800155C4($gp)
/* 1170 */ lwc1   $f18, %lo(ro_154)($at)
/* 1174 */ addiu  $a1, $zero, 0x1
/* 1178 */ mul.s  $f6, $f4, $f18
/* 117C */ jalr   $t9
/* 1180 */ swc1   $f6, 0x5C($sp)
/* 1184 */ mtc1   $zero, $f0
/* 1188 */ beqz   $v0, .L119C
/* 118C */ lw     $gp, 0x18($sp)
/* 1190 */ lwc1   $f8, 0x5C($sp)
/* 1194 */ sub.s  $f10, $f0, $f8
/* 1198 */ swc1   $f10, 0x5C($sp)
.L119C:
/* 119C */ addiu  $t9, $zero, 0xF
/* 11A0 */ sb     $t9, 0x95($sp)
/* 11A4 */ lw     $t9, GOT_func_800155C4($gp)
/* 11A8 */ addiu  $a0, $zero, 0x5A
/* 11AC */ addiu  $a1, $zero, 0x64
/* 11B0 */ jalr   $t9
/* 11B4 */ nop
/* 11B8 */ lw     $gp, 0x18($sp)
/* 11BC */ mtc1   $v0, $f16
/* 11C0 */ lui    $a2, 0x8048
/* 11C4 */ lw     $at, GOT_ro($gp)
/* 11C8 */ cvt.s.w $f4, $f16
/* 11CC */ lw     $t9, GOT_func_800155C4($gp)
/* 11D0 */ lwc1   $f18, %lo(ro_158)($at)
/* 11D4 */ lui    $t1, 0x40
/* 11D8 */ sw     $t1, 0x7C($sp)
/* 11DC */ sw     $a2, 0x78($sp)
/* 11E0 */ mul.s  $f6, $f4, $f18
/* 11E4 */ addiu  $a0, $zero, 0x46
/* 11E8 */ addiu  $a1, $zero, 0x64
/* 11EC */ jalr   $t9
/* 11F0 */ swc1   $f6, 0x70($sp)
/* 11F4 */ addiu  $t2, $zero, 0x47
/* 11F8 */ lw     $gp, 0x18($sp)
/* 11FC */ sw     $v0, 0x3C($sp)
/* 1200 */ sh     $t2, 0x76($sp)
/* 1204 */ b      .L19C8
/* 1208 */ lw     $a2, 0x78($sp)
.L120C:
/* 120C */ lw     $t9, GOT_func_800155C4($gp)
/* 1210 */ lui    $at, 0x4100
/* 1214 */ mtc1   $at, $f8
/* 1218 */ addiu  $a0, $zero, 0x4B
/* 121C */ addiu  $a1, $zero, 0x64
/* 1220 */ jalr   $t9
/* 1224 */ swc1   $f8, 0x6C($sp)
/* 1228 */ lw     $gp, 0x18($sp)
/* 122C */ mtc1   $v0, $f10
/* 1230 */ addiu  $t3, $zero, 0x1
/* 1234 */ lw     $at, GOT_ro($gp)
/* 1238 */ cvt.s.w $f16, $f10
/* 123C */ lui    $a2, 0x8
/* 1240 */ lwc1   $f4, %lo(ro_15C)($at)
/* 1244 */ addiu  $t4, $zero, 0x17D
/* 1248 */ addiu  $t5, $zero, 0x7F
/* 124C */ sw     $t3, 0x3C($sp)
/* 1250 */ mul.s  $f18, $f16, $f4
/* 1254 */ ori    $a2, $a2, 0x10
/* 1258 */ sh     $t4, 0x76($sp)
/* 125C */ sb     $t5, 0x94($sp)
/* 1260 */ b      .L19C8
/* 1264 */ swc1   $f18, 0x70($sp)
.L1268:
/* 1268 */ lui    $at, 0x3F00
/* 126C */ mtc1   $at, $f6
/* 1270 */ addiu  $t6, $zero, 0x64
/* 1274 */ lui    $a2, 0x18
/* 1278 */ addiu  $t7, $zero, 0x73
/* 127C */ addiu  $t8, $zero, 0xFF
/* 1280 */ sw     $t6, 0x3C($sp)
/* 1284 */ ori    $a2, $a2, 0x200
/* 1288 */ sh     $t7, 0x76($sp)
/* 128C */ sb     $t8, 0x94($sp)
/* 1290 */ b      .L19C8
/* 1294 */ swc1   $f6, 0x70($sp)
.L1298:
/* 1298 */ lw     $t9, GOT_func_800155C4($gp)
/* 129C */ addiu  $a0, $zero, 0x28
/* 12A0 */ addiu  $a1, $zero, 0x78
/* 12A4 */ jalr   $t9
/* 12A8 */ nop
/* 12AC */ lw     $gp, 0x18($sp)
/* 12B0 */ sw     $v0, 0x3C($sp)
/* 12B4 */ addiu  $a0, $zero, -0x32
/* 12B8 */ lw     $t9, GOT_func_800155C4($gp)
/* 12BC */ addiu  $a1, $zero, 0x32
/* 12C0 */ jalr   $t9
/* 12C4 */ nop
/* 12C8 */ lw     $gp, 0x18($sp)
/* 12CC */ mtc1   $v0, $f8
/* 12D0 */ lw     $t9, 0x3C($sp)
/* 12D4 */ lw     $at, GOT_ro($gp)
/* 12D8 */ cvt.s.w $f10, $f8
/* 12DC */ mtc1   $t9, $f4
/* 12E0 */ lwc1   $f16, %lo(ro_160)($at)
/* 12E4 */ lw     $at, GOT_ro($gp)
/* 12E8 */ lw     $t9, GOT_func_800155C4($gp)
/* 12EC */ cvt.s.w $f18, $f4
/* 12F0 */ mul.s  $f14, $f10, $f16
/* 12F4 */ lwc1   $f6, %lo(ro_164)($at)
/* 12F8 */ addiu  $a0, $zero, -0x32
/* 12FC */ addiu  $a1, $zero, 0x32
/* 1300 */ mul.s  $f8, $f18, $f6
/* 1304 */ swc1   $f14, 0x58($sp)
/* 1308 */ jalr   $t9
/* 130C */ swc1   $f8, 0x5C($sp)
/* 1310 */ lw     $gp, 0x18($sp)
/* 1314 */ mtc1   $v0, $f10
/* 1318 */ ori    $a3, $zero, 0xFFFF
/* 131C */ lw     $at, GOT_ro($gp)
/* 1320 */ cvt.s.w $f16, $f10
/* 1324 */ lui    $t1, 0x60
/* 1328 */ lwc1   $f4, %lo(ro_168)($at)
/* 132C */ lw     $at, GOT_ro($gp)
/* 1330 */ andi   $v1, $a3, 0xFFFF
/* 1334 */ ori    $t1, $t1, 0x20
/* 1338 */ mul.s  $f2, $f16, $f4
/* 133C */ lwc1   $f18, %lo(ro_16C)($at)
/* 1340 */ addiu  $t2, $zero, 0x20D
/* 1344 */ addiu  $t3, $zero, 0xFF
/* 1348 */ lui    $a2, 0x300
/* 134C */ sw     $t1, 0x7C($sp)
/* 1350 */ sh     $t2, 0x76($sp)
/* 1354 */ sb     $t3, 0x94($sp)
/* 1358 */ sh     $v1, 0x8E($sp)
/* 135C */ sh     $v1, 0x8C($sp)
/* 1360 */ sw     $v1, 0x80($sp)
/* 1364 */ sw     $zero, 0x84($sp)
/* 1368 */ swc1   $f2, 0x60($sp)
/* 136C */ sh     $a3, 0x90($sp)
/* 1370 */ sw     $zero, 0x88($sp)
/* 1374 */ b      .L19C8
/* 1378 */ swc1   $f18, 0x70($sp)
.L137C:
/* 137C */ lw     $t9, GOT_func_800155C4($gp)
/* 1380 */ addiu  $a0, $zero, -0x14
/* 1384 */ addiu  $a1, $zero, 0x14
/* 1388 */ jalr   $t9
/* 138C */ nop
/* 1390 */ mtc1   $v0, $f6
/* 1394 */ lw     $gp, 0x18($sp)
/* 1398 */ addiu  $a0, $zero, -0x14
/* 139C */ cvt.s.w $f8, $f6
/* 13A0 */ lw     $t9, GOT_func_800155C4($gp)
/* 13A4 */ addiu  $a1, $zero, 0x14
/* 13A8 */ jalr   $t9
/* 13AC */ swc1   $f8, 0x64($sp)
/* 13B0 */ mtc1   $v0, $f10
/* 13B4 */ lw     $gp, 0x18($sp)
/* 13B8 */ addiu  $a0, $zero, -0x14
/* 13BC */ cvt.s.w $f16, $f10
/* 13C0 */ lw     $t9, GOT_func_800155C4($gp)
/* 13C4 */ addiu  $a1, $zero, 0x14
/* 13C8 */ jalr   $t9
/* 13CC */ swc1   $f16, 0x68($sp)
/* 13D0 */ mtc1   $v0, $f4
/* 13D4 */ lw     $gp, 0x18($sp)
/* 13D8 */ addiu  $t4, $zero, 0xF
/* 13DC */ cvt.s.w $f18, $f4
/* 13E0 */ lw     $t9, GOT_func_800155C4($gp)
/* 13E4 */ sb     $t4, 0x95($sp)
/* 13E8 */ addiu  $a0, $zero, 0x78
/* 13EC */ addiu  $a1, $zero, 0xC8
/* 13F0 */ jalr   $t9
/* 13F4 */ swc1   $f18, 0x6C($sp)
/* 13F8 */ lw     $gp, 0x18($sp)
/* 13FC */ mtc1   $v0, $f6
/* 1400 */ lui    $a2, 0x8018
/* 1404 */ lw     $at, GOT_ro($gp)
/* 1408 */ cvt.s.w $f8, $f6
/* 140C */ lw     $t9, GOT_func_800155C4($gp)
/* 1410 */ lwc1   $f10, %lo(ro_170)($at)
/* 1414 */ ori    $a2, $a2, 0x100
/* 1418 */ sw     $a2, 0x78($sp)
/* 141C */ addiu  $a0, $zero, 0x32
/* 1420 */ mul.s  $f16, $f8, $f10
/* 1424 */ addiu  $a1, $zero, 0x64
/* 1428 */ jalr   $t9
/* 142C */ swc1   $f16, 0x70($sp)
/* 1430 */ lw     $gp, 0x18($sp)
/* 1434 */ sb     $v0, 0x94($sp)
/* 1438 */ addiu  $a0, $zero, 0x64
/* 143C */ lw     $t9, GOT_func_800155C4($gp)
/* 1440 */ addiu  $a1, $zero, 0x8C
/* 1444 */ jalr   $t9
/* 1448 */ nop
/* 144C */ addiu  $t5, $zero, 0x185
/* 1450 */ lw     $gp, 0x18($sp)
/* 1454 */ sw     $v0, 0x3C($sp)
/* 1458 */ sh     $t5, 0x76($sp)
/* 145C */ b      .L19C8
/* 1460 */ lw     $a2, 0x78($sp)
.L1464:
/* 1464 */ lw     $t9, GOT_func_800155C4($gp)
/* 1468 */ addiu  $a0, $zero, -0x23
/* 146C */ addiu  $a1, $zero, 0x23
/* 1470 */ jalr   $t9
/* 1474 */ nop
/* 1478 */ mtc1   $v0, $f4
/* 147C */ lw     $gp, 0x18($sp)
/* 1480 */ or     $a0, $zero, $zero
/* 1484 */ cvt.s.w $f18, $f4
/* 1488 */ lw     $t9, GOT_func_800155C4($gp)
/* 148C */ addiu  $a1, $zero, 0x1E
/* 1490 */ jalr   $t9
/* 1494 */ swc1   $f18, 0x64($sp)
/* 1498 */ mtc1   $v0, $f6
/* 149C */ lw     $gp, 0x18($sp)
/* 14A0 */ addiu  $a0, $zero, -0x23
/* 14A4 */ cvt.s.w $f8, $f6
/* 14A8 */ lw     $t9, GOT_func_800155C4($gp)
/* 14AC */ addiu  $a1, $zero, 0x23
/* 14B0 */ jalr   $t9
/* 14B4 */ swc1   $f8, 0x68($sp)
/* 14B8 */ mtc1   $v0, $f10
/* 14BC */ lw     $gp, 0x18($sp)
/* 14C0 */ addiu  $a0, $zero, 0x8
/* 14C4 */ cvt.s.w $f16, $f10
/* 14C8 */ lw     $t9, GOT_func_800155C4($gp)
/* 14CC */ addiu  $a1, $zero, 0xA
/* 14D0 */ jalr   $t9
/* 14D4 */ swc1   $f16, 0x6C($sp)
/* 14D8 */ lw     $gp, 0x18($sp)
/* 14DC */ mtc1   $v0, $f4
/* 14E0 */ addiu  $a0, $zero, 0x6
/* 14E4 */ lw     $at, GOT_ro($gp)
/* 14E8 */ cvt.s.w $f18, $f4
/* 14EC */ lw     $t9, GOT_func_800155C4($gp)
/* 14F0 */ lwc1   $f6, %lo(ro_174)($at)
/* 14F4 */ addiu  $a1, $zero, 0xC
/* 14F8 */ mul.s  $f8, $f18, $f6
/* 14FC */ jalr   $t9
/* 1500 */ swc1   $f8, 0x5C($sp)
/* 1504 */ lw     $gp, 0x18($sp)
/* 1508 */ mtc1   $v0, $f10
/* 150C */ addiu  $a0, $zero, 0x64
/* 1510 */ lw     $at, GOT_ro($gp)
/* 1514 */ cvt.s.w $f16, $f10
/* 1518 */ lw     $t9, GOT_func_800155C4($gp)
/* 151C */ lwc1   $f4, %lo(ro_178)($at)
/* 1520 */ addiu  $a1, $zero, 0x96
/* 1524 */ mul.s  $f18, $f16, $f4
/* 1528 */ jalr   $t9
/* 152C */ swc1   $f18, 0x70($sp)
/* 1530 */ lui    $t6, 0x144
/* 1534 */ addiu  $t7, $zero, 0x564
/* 1538 */ addiu  $t8, $zero, 0x7F
/* 153C */ lw     $gp, 0x18($sp)
/* 1540 */ sw     $v0, 0x3C($sp)
/* 1544 */ lui    $a2, 0x8018
/* 1548 */ sw     $t6, 0x7C($sp)
/* 154C */ sh     $t7, 0x76($sp)
/* 1550 */ b      .L19C8
/* 1554 */ sb     $t8, 0x94($sp)
.L1558:
/* 1558 */ lw     $t9, GOT_func_800155C4($gp)
/* 155C */ addiu  $a0, $zero, 0x8
/* 1560 */ addiu  $a1, $zero, 0xA
/* 1564 */ jalr   $t9
/* 1568 */ nop
/* 156C */ lw     $gp, 0x18($sp)
/* 1570 */ mtc1   $v0, $f6
/* 1574 */ addiu  $a0, $zero, 0x6
/* 1578 */ lw     $at, GOT_ro($gp)
/* 157C */ cvt.s.w $f8, $f6
/* 1580 */ lw     $t9, GOT_func_800155C4($gp)
/* 1584 */ lwc1   $f10, %lo(ro_17C)($at)
/* 1588 */ addiu  $a1, $zero, 0xC
/* 158C */ mul.s  $f16, $f8, $f10
/* 1590 */ jalr   $t9
/* 1594 */ swc1   $f16, 0x5C($sp)
/* 1598 */ lw     $gp, 0x18($sp)
/* 159C */ mtc1   $v0, $f4
/* 15A0 */ addiu  $a0, $zero, 0x3C
/* 15A4 */ lw     $at, GOT_ro($gp)
/* 15A8 */ cvt.s.w $f18, $f4
/* 15AC */ lw     $t9, GOT_func_800155C4($gp)
/* 15B0 */ lwc1   $f6, %lo(ro_180)($at)
/* 15B4 */ addiu  $a1, $zero, 0x50
/* 15B8 */ mul.s  $f8, $f18, $f6
/* 15BC */ jalr   $t9
/* 15C0 */ swc1   $f8, 0x70($sp)
/* 15C4 */ lui    $t9, 0x144
/* 15C8 */ addiu  $t1, $zero, 0x564
/* 15CC */ addiu  $t2, $zero, 0x7F
/* 15D0 */ lw     $gp, 0x18($sp)
/* 15D4 */ sw     $v0, 0x3C($sp)
/* 15D8 */ lui    $a2, 0x8018
/* 15DC */ sw     $t9, 0x7C($sp)
/* 15E0 */ sh     $t1, 0x76($sp)
/* 15E4 */ b      .L19C8
/* 15E8 */ sb     $t2, 0x94($sp)
.L15EC:
/* 15EC */ lw     $t9, GOT_func_800155C4($gp)
/* 15F0 */ addiu  $a0, $zero, 0x8
/* 15F4 */ addiu  $a1, $zero, 0xA
/* 15F8 */ jalr   $t9
/* 15FC */ nop
/* 1600 */ lw     $gp, 0x18($sp)
/* 1604 */ mtc1   $v0, $f10
/* 1608 */ addiu  $a0, $zero, 0x6
/* 160C */ lw     $at, GOT_ro($gp)
/* 1610 */ cvt.s.w $f16, $f10
/* 1614 */ lw     $t9, GOT_func_800155C4($gp)
/* 1618 */ lwc1   $f4, %lo(ro_184)($at)
/* 161C */ addiu  $a1, $zero, 0xC
/* 1620 */ mul.s  $f18, $f16, $f4
/* 1624 */ jalr   $t9
/* 1628 */ swc1   $f18, 0x5C($sp)
/* 162C */ lw     $gp, 0x18($sp)
/* 1630 */ mtc1   $v0, $f6
/* 1634 */ addiu  $a0, $zero, 0x3C
/* 1638 */ lw     $at, GOT_ro($gp)
/* 163C */ cvt.s.w $f8, $f6
/* 1640 */ lw     $t9, GOT_func_800155C4($gp)
/* 1644 */ lwc1   $f10, %lo(ro_188)($at)
/* 1648 */ addiu  $a1, $zero, 0x50
/* 164C */ mul.s  $f16, $f8, $f10
/* 1650 */ jalr   $t9
/* 1654 */ swc1   $f16, 0x70($sp)
/* 1658 */ lui    $a2, 0x8018
/* 165C */ lui    $t3, 0x100
/* 1660 */ addiu  $t4, $zero, 0x564
/* 1664 */ addiu  $t5, $zero, 0x7F
/* 1668 */ lw     $gp, 0x18($sp)
/* 166C */ sw     $v0, 0x3C($sp)
/* 1670 */ ori    $a2, $a2, 0x200
/* 1674 */ sw     $t3, 0x7C($sp)
/* 1678 */ sh     $t4, 0x76($sp)
/* 167C */ b      .L19C8
/* 1680 */ sb     $t5, 0x94($sp)
.L1684:
/* 1684 */ lw     $t9, GOT_func_800155C4($gp)
/* 1688 */ addiu  $a0, $zero, 0x6
/* 168C */ addiu  $a1, $zero, 0xC
/* 1690 */ jalr   $t9
/* 1694 */ nop
/* 1698 */ lw     $gp, 0x18($sp)
/* 169C */ mtc1   $v0, $f4
/* 16A0 */ addiu  $a0, $zero, 0xFA
/* 16A4 */ lw     $at, GOT_ro($gp)
/* 16A8 */ cvt.s.w $f18, $f4
/* 16AC */ lw     $t9, GOT_func_800155C4($gp)
/* 16B0 */ lwc1   $f6, %lo(ro_18C)($at)
/* 16B4 */ addiu  $a1, $zero, 0x15E
/* 16B8 */ mul.s  $f8, $f18, $f6
/* 16BC */ jalr   $t9
/* 16C0 */ swc1   $f8, 0x70($sp)
/* 16C4 */ lui    $a2, 0x8048
/* 16C8 */ lui    $t6, 0x40
/* 16CC */ addiu  $t7, $zero, 0x47
/* 16D0 */ lw     $gp, 0x18($sp)
/* 16D4 */ sw     $v0, 0x3C($sp)
/* 16D8 */ ori    $a2, $a2, 0x8
/* 16DC */ sw     $t6, 0x7C($sp)
/* 16E0 */ b      .L19C8
/* 16E4 */ sh     $t7, 0x76($sp)
.L16E8:
/* 16E8 */ lw     $t9, GOT_func_800155C4($gp)
/* 16EC */ lui    $at, 0xC234
/* 16F0 */ mtc1   $at, $f10
/* 16F4 */ addiu  $a0, $zero, 0x32
/* 16F8 */ addiu  $a1, $zero, 0x64
/* 16FC */ jalr   $t9
/* 1700 */ swc1   $f10, 0x68($sp)
/* 1704 */ lw     $gp, 0x18($sp)
/* 1708 */ sw     $v0, 0x3C($sp)
/* 170C */ addiu  $a0, $zero, -0x3C
/* 1710 */ lw     $t9, GOT_func_800155C4($gp)
/* 1714 */ addiu  $a1, $zero, 0x3C
/* 1718 */ jalr   $t9
/* 171C */ nop
/* 1720 */ lw     $gp, 0x18($sp)
/* 1724 */ mtc1   $v0, $f16
/* 1728 */ addiu  $a0, $zero, -0x3C
/* 172C */ lw     $at, GOT_ro($gp)
/* 1730 */ cvt.s.w $f4, $f16
/* 1734 */ lw     $t9, GOT_func_800155C4($gp)
/* 1738 */ lwc1   $f18, %lo(ro_190)($at)
/* 173C */ addiu  $a1, $zero, 0x3C
/* 1740 */ mul.s  $f14, $f4, $f18
/* 1744 */ jalr   $t9
/* 1748 */ swc1   $f14, 0x58($sp)
/* 174C */ lw     $gp, 0x18($sp)
/* 1750 */ mtc1   $v0, $f6
/* 1754 */ lwc1   $f14, 0x58($sp)
/* 1758 */ lw     $at, GOT_ro($gp)
/* 175C */ cvt.s.w $f8, $f6
/* 1760 */ lw     $t9, GOT_sqrtf($gp)
/* 1764 */ lwc1   $f10, %lo(ro_194)($at)
/* 1768 */ mul.s  $f2, $f8, $f10
/* 176C */ nop
/* 1770 */ mul.s  $f16, $f14, $f14
/* 1774 */ nop
/* 1778 */ mul.s  $f4, $f2, $f2
/* 177C */ swc1   $f2, 0x60($sp)
/* 1780 */ jalr   $t9
/* 1784 */ add.s  $f12, $f16, $f4
/* 1788 */ lui    $at, 0x3E80
/* 178C */ mtc1   $at, $f18
/* 1790 */ lw     $gp, 0x18($sp)
/* 1794 */ addiu  $t9, $zero, 0x564
/* 1798 */ mul.s  $f6, $f0, $f18
/* 179C */ lw     $at, GOT_ro($gp)
/* 17A0 */ sh     $t9, 0x76($sp)
/* 17A4 */ lw     $t9, GOT_func_800155C4($gp)
/* 17A8 */ lwc1   $f8, %lo(ro_198)($at)
/* 17AC */ lui    $a2, 0x8
/* 17B0 */ ori    $a2, $a2, 0x10
/* 17B4 */ lui    $t8, 0x140
/* 17B8 */ swc1   $f6, 0x5C($sp)
/* 17BC */ sw     $t8, 0x7C($sp)
/* 17C0 */ sw     $a2, 0x78($sp)
/* 17C4 */ addiu  $a0, $zero, 0x46
/* 17C8 */ addiu  $a1, $zero, 0xBE
/* 17CC */ jalr   $t9
/* 17D0 */ swc1   $f8, 0x70($sp)
/* 17D4 */ lw     $gp, 0x18($sp)
/* 17D8 */ sb     $v0, 0x94($sp)
/* 17DC */ b      .L19C8
/* 17E0 */ lw     $a2, 0x78($sp)
.L17E4:
/* 17E4 */ lw     $t9, GOT_func_800155C4($gp)
/* 17E8 */ addiu  $a0, $zero, 0x23
/* 17EC */ addiu  $a1, $zero, 0x2D
/* 17F0 */ jalr   $t9
/* 17F4 */ nop
/* 17F8 */ lw     $v1, 0xAC($sp)
/* 17FC */ lw     $gp, 0x18($sp)
/* 1800 */ sw     $v0, 0x3C($sp)
/* 1804 */ beqz   $v1, .L1818
/* 1808 */ addiu  $a2, $zero, 0x5
/* 180C */ lw     $a2, 0x0($v1)
/* 1810 */ b      .L1818
/* 1814 */ addiu  $a2, $a2, 0x5
.L1818:
/* 1818 */ lw     $t9, GOT_func_800155C4($gp)
/* 181C */ addiu  $a0, $zero, 0x8
/* 1820 */ addiu  $a1, $zero, 0xC
/* 1824 */ jalr   $t9
/* 1828 */ sw     $a2, 0x30($sp)
/* 182C */ lw     $a2, 0x30($sp)
/* 1830 */ lw     $gp, 0x18($sp)
/* 1834 */ mtc1   $v0, $f10
/* 1838 */ mtc1   $a2, $f6
/* 183C */ lw     $at, GOT_ro($gp)
/* 1840 */ cvt.s.w $f16, $f10
/* 1844 */ lw     $t9, GOT_func_800155C4($gp)
/* 1848 */ lwc1   $f4, %lo(ro_19C)($at)
/* 184C */ lui    $at, 0x4248
/* 1850 */ mtc1   $at, $f10
/* 1854 */ cvt.s.w $f8, $f6
/* 1858 */ mul.s  $f18, $f16, $f4
/* 185C */ addiu  $t1, $zero, 0x41
/* 1860 */ subu   $a1, $t1, $a2
/* 1864 */ negu   $a0, $a1
/* 1868 */ sw     $a0, 0x20($sp)
/* 186C */ sw     $a1, 0x30($sp)
/* 1870 */ div.s  $f16, $f8, $f10
/* 1874 */ mul.s  $f4, $f18, $f16
/* 1878 */ jalr   $t9
/* 187C */ swc1   $f4, 0x5C($sp)
/* 1880 */ lw     $gp, 0x18($sp)
/* 1884 */ mtc1   $v0, $f6
/* 1888 */ lw     $a0, 0x20($sp)
/* 188C */ lw     $at, GOT_ro($gp)
/* 1890 */ cvt.s.w $f8, $f6
/* 1894 */ lw     $t9, GOT_func_800155C4($gp)
/* 1898 */ lwc1   $f10, %lo(ro_1A0)($at)
/* 189C */ lw     $a1, 0x30($sp)
/* 18A0 */ mul.s  $f14, $f8, $f10
/* 18A4 */ jalr   $t9
/* 18A8 */ swc1   $f14, 0x58($sp)
/* 18AC */ lw     $gp, 0x18($sp)
/* 18B0 */ mtc1   $v0, $f18
/* 18B4 */ addiu  $a0, $zero, 0x6
/* 18B8 */ lw     $at, GOT_ro($gp)
/* 18BC */ cvt.s.w $f16, $f18
/* 18C0 */ lw     $t9, GOT_func_800155C4($gp)
/* 18C4 */ lwc1   $f4, %lo(ro_1A4)($at)
/* 18C8 */ addiu  $a1, $zero, 0xC
/* 18CC */ mul.s  $f2, $f16, $f4
/* 18D0 */ jalr   $t9
/* 18D4 */ swc1   $f2, 0x60($sp)
/* 18D8 */ lw     $gp, 0x18($sp)
/* 18DC */ mtc1   $v0, $f6
/* 18E0 */ lui    $a2, 0x8008
/* 18E4 */ lw     $at, GOT_ro($gp)
/* 18E8 */ cvt.s.w $f8, $f6
/* 18EC */ lw     $t9, GOT_func_800155C4($gp)
/* 18F0 */ lwc1   $f10, %lo(ro_1A8)($at)
/* 18F4 */ sw     $a2, 0x78($sp)
/* 18F8 */ addiu  $a0, $zero, 0x40
/* 18FC */ addiu  $a1, $zero, 0x7F
/* 1900 */ mul.s  $f18, $f8, $f10
/* 1904 */ jalr   $t9
/* 1908 */ swc1   $f18, 0x70($sp)
/* 190C */ lui    $t2, 0x140
/* 1910 */ addiu  $t3, $zero, 0x564
/* 1914 */ lw     $gp, 0x18($sp)
/* 1918 */ sb     $v0, 0x94($sp)
/* 191C */ sw     $t2, 0x7C($sp)
/* 1920 */ sh     $t3, 0x76($sp)
/* 1924 */ b      .L19C8
/* 1928 */ lw     $a2, 0x78($sp)
.L192C:
/* 192C */ lw     $t9, GOT_func_800155C4($gp)
/* 1930 */ addiu  $a0, $zero, 0x8
/* 1934 */ addiu  $a1, $zero, 0xA
/* 1938 */ jalr   $t9
/* 193C */ nop
/* 1940 */ lw     $gp, 0x18($sp)
/* 1944 */ mtc1   $v0, $f16
/* 1948 */ addiu  $a0, $zero, 0x6
/* 194C */ lw     $at, GOT_ro($gp)
/* 1950 */ cvt.s.w $f4, $f16
/* 1954 */ lw     $t9, GOT_func_800155C4($gp)
/* 1958 */ lwc1   $f6, %lo(ro_1AC)($at)
/* 195C */ addiu  $a1, $zero, 0xC
/* 1960 */ mul.s  $f8, $f4, $f6
/* 1964 */ jalr   $t9
/* 1968 */ swc1   $f8, 0x5C($sp)
/* 196C */ lw     $gp, 0x18($sp)
/* 1970 */ mtc1   $v0, $f10
/* 1974 */ addiu  $a0, $zero, 0x1E
/* 1978 */ lw     $at, GOT_ro($gp)
/* 197C */ cvt.s.w $f18, $f10
/* 1980 */ lw     $t9, GOT_func_800155C4($gp)
/* 1984 */ lwc1   $f16, %lo(ro_1B0)($at)
/* 1988 */ addiu  $a1, $zero, 0x3C
/* 198C */ mul.s  $f4, $f18, $f16
/* 1990 */ jalr   $t9
/* 1994 */ swc1   $f4, 0x70($sp)
/* 1998 */ lui    $t4, 0x144
/* 199C */ addiu  $t5, $zero, 0x162
/* 19A0 */ addiu  $t6, $zero, 0x7F
/* 19A4 */ lw     $gp, 0x18($sp)
/* 19A8 */ sw     $v0, 0x3C($sp)
/* 19AC */ lui    $a2, 0x8018
/* 19B0 */ sw     $t4, 0x7C($sp)
/* 19B4 */ sh     $t5, 0x76($sp)
/* 19B8 */ b      .L19C8
/* 19BC */ sb     $t6, 0x94($sp)
.L19C0:
/* 19C0 */ b      .L1A90
/* 19C4 */ addiu  $v0, $zero, -0x1
.L19C8:
/* 19C8 */ lw     $t7, 0xA4($sp)
/* 19CC */ or     $a2, $a2, $t7
/* 19D0 */ andi   $v0, $a2, 0x1
/* 19D4 */ beqz   $v0, .L19F4
/* 19D8 */ sw     $a2, 0x78($sp)
/* 19DC */ andi   $t8, $a2, 0x2
/* 19E0 */ beqz   $t8, .L19F4
/* 19E4 */ sw     $a2, 0x78($sp)
/* 19E8 */ xori   $t9, $a2, 0x2
/* 19EC */ andi   $v0, $t9, 0x1
/* 19F0 */ sw     $t9, 0x78($sp)
.L19F4:
/* 19F4 */ beqz   $v0, .L1A6C
/* 19F8 */ lw     $t1, 0x24($sp)
/* 19FC */ beqz   $t1, .L1A38
/* 1A00 */ lw     $t2, 0x34($sp)
/* 1A04 */ lwc1   $f6, 0x64($sp)
/* 1A08 */ lwc1   $f8, 0x4C($sp)
/* 1A0C */ lwc1   $f18, 0x68($sp)
/* 1A10 */ lwc1   $f16, 0x50($sp)
/* 1A14 */ add.s  $f10, $f6, $f8
/* 1A18 */ lwc1   $f8, 0x54($sp)
/* 1A1C */ lwc1   $f6, 0x6C($sp)
/* 1A20 */ add.s  $f4, $f18, $f16
/* 1A24 */ swc1   $f10, 0x64($sp)
/* 1A28 */ add.s  $f10, $f6, $f8
/* 1A2C */ swc1   $f4, 0x68($sp)
/* 1A30 */ b      .L1A6C
/* 1A34 */ swc1   $f10, 0x6C($sp)
.L1A38:
/* 1A38 */ beqz   $t2, .L1A6C
/* 1A3C */ lwc1   $f18, 0x64($sp)
/* 1A40 */ lwc1   $f16, 0x18($t2)
/* 1A44 */ lwc1   $f6, 0x68($sp)
/* 1A48 */ add.s  $f4, $f18, $f16
/* 1A4C */ lwc1   $f18, 0x6C($sp)
/* 1A50 */ swc1   $f4, 0x64($sp)
/* 1A54 */ lwc1   $f8, 0x1C($t2)
/* 1A58 */ add.s  $f10, $f6, $f8
/* 1A5C */ swc1   $f10, 0x68($sp)
/* 1A60 */ lwc1   $f16, 0x20($t2)
/* 1A64 */ add.s  $f4, $f18, $f16
/* 1A68 */ swc1   $f4, 0x6C($sp)
.L1A6C:
/* 1A6C */ lw     $t3, GOT_D_8008C9B4($gp)
/* 1A70 */ addiu  $a0, $sp, 0x34
/* 1A74 */ addiu  $a1, $zero, -0x1
/* 1A78 */ lw     $t3, 0x0($t3)
/* 1A7C */ lw     $t4, 0x0($t3)
/* 1A80 */ lw     $t9, 0x8($t4)  # D_8008C9B4[1]
/* 1A84 */ jalr   $t9
/* 1A88 */ nop
/* 1A8C */ lw     $gp, 0x18($sp)
.L1A90:
/* 1A90 */ lw     $ra, 0x1C($sp)
/* 1A94 */ addiu  $sp, $sp, 0x98
/* 1A98 */ jr     $ra
/* 1A9C */ nop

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
    .gpword .L3B4
    .gpword .L464
    .gpword .L52C
    .gpword .L55C
    .gpword .L650
    .gpword .L718
    .gpword .L768
    .gpword .L8A4
    .gpword .L9A4
    .gpword .LAA4
    .gpword .LB84
    .gpword .LBC0
    .gpword .LD0C
    .gpword .LE28
    .gpword .LF44
    .gpword .L101C
    .gpword .L10E4
    .gpword .L120C
    .gpword .L1268
    .gpword .L1298
    .gpword .L137C
    .gpword .L1464
    .gpword .L1558
    .gpword .L15EC
    .gpword .L1684
    .gpword .L16E8
    .gpword .L17E4
    .gpword .L192C
ro_90:
    .word 0x3CF5C28F  # 0.03f
ro_94:
    .word 0x3DCCCCCD  # 0.1f
ro_98:
    .word 0x3C23D70A  # 0.01f
ro_9C:
    .word 0x3A83126F  # 0.001f
ro_A0:
    .word 0x3B03126F  # 0.002f
ro_A4:
    .word 0x3B03126F  # 0.002f
ro_A8:
    .word 0x3B03126F  # 0.002f
ro_AC:
    .word 0x3A9D4952  # 0.0012f
ro_B0:
    .word 0x3DA3D70A  # 0.08f
ro_B4:
    .word 0x3C23D70A  # 0.01f
ro_B8:
    .word 0x3C75C28F  # 0.015f
ro_BC:
    .word 0x3C23D70A  # 0.01f
ro_C0:
    .word 0x37FBA882  # 3e-05f
ro_C4:
    .word 0x3B03126F  # 0.002f
ro_C8:
    .word 0x3B03126F  # 0.002f
ro_CC:
    .word 0x3B03126F  # 0.002f
ro_D0:
    .word 0x3A9D4952  # 0.0012f
ro_D4:
    .word 0x3C75C28F  # 0.015f
ro_D8:
    .word 0x3C23D70A  # 0.01f
ro_DC:
    .word 0x3C75C28F  # 0.015f
ro_E0:
    .word 0x3C23D70A  # 0.01f
ro_E4:
    .word 0x37A7C5AC  # 2e-05f
ro_E8:
    .word 0x3C23D70A  # 0.01f
ro_EC:
    .word 0x3C75C28F  # 0.015f
ro_F0:
    .word 0xBC23D70A  # -0.01f
ro_F4:
    .word 0x37A7C5AC  # 2e-05f
ro_F8:
    .word 0x3C23D70A  # 0.01f
ro_FC:
    .word 0x3C54FDF4  # 0.013f
ro_100:
    .word 0xBC23D70A  # -0.01f
ro_104:
    .word 0x37A7C5AC  # 2e-05f
ro_108:
    .word 0x3C23D70A  # 0.01f
ro_10C:
    .word 0x3AEBEDFA  # 0.0018f
ro_110:
    .word 0x3C23D70A  # 0.01f
ro_114:
    .word 0x3BE56042  # 0.007f
ro_118:
    .word 0x3D99999A  # 0.075f
ro_11C:
    .word 0x38BCBE62  # 9e-05f
ro_120:
    .word 0x3BA3D70A  # 0.005f
ro_124:
    .word 0x3BA3D70A  # 0.005f
ro_128:
    .word 0x3BA3D70A  # 0.005f
ro_12C:
    .word 0x3AC49BA6  # 0.0015f
ro_130:
    .word 0x3851B717  # 5e-05f
ro_134:
    .word 0x3CF5C28F  # 0.03f
ro_138:
    .word 0x3A83126F  # 0.001f
ro_13C:
    .word 0x3DCCCCCD  # 0.1f
ro_140:
    .word 0x3DCCCCCD  # 0.1f
ro_144:
    .word 0x3DCCCCCD  # 0.1f
ro_148:
    .word 0x3A9D4952  # 0.0012f
ro_14C:
    .word 0x3D4CCCCD  # 0.05f
ro_150:
    .word 0x3B03126F  # 0.002f
ro_154:
    .word 0x3CF5C28F  # 0.03f
ro_158:
    .word 0x38D1B717  # 0.0001f
ro_15C:
    .word 0x3B09A027  # 0.0021f
ro_160:
    .word 0x3D4CCCCD  # 0.05f
ro_164:
    .word 0x3D0F5C29  # 0.035f
ro_168:
    .word 0x3D4CCCCD  # 0.05f
ro_16C:
    .word 0x3BA3D70A  # 0.005f
ro_170:
    .word 0x3A83126F  # 0.001f
ro_174:
    .word 0x3D4CCCCD  # 0.05f
ro_178:
    .word 0x3B03126F  # 0.002f
ro_17C:
    .word 0x3D4CCCCD  # 0.05f
ro_180:
    .word 0x3AC49BA6  # 0.0015f
ro_184:
    .word 0x3CA3D70A  # 0.02f
ro_188:
    .word 0x3AC49BA6  # 0.0015f
ro_18C:
    .word 0x3A03126F  # 0.0005f
ro_190:
    .word 0x3C23D70A  # 0.01f
ro_194:
    .word 0x3C23D70A  # 0.01f
ro_198:
    .word 0x3C23D70A  # 0.01f
ro_19C:
    .word 0x3E4CCCCD  # 0.2f
ro_1A0:
    .word 0x3BA3D70A  # 0.005f
ro_1A4:
    .word 0x3BA3D70A  # 0.005f
ro_1A8:
    .word 0x3B03126F  # 0.002f
ro_1AC:
    .word 0x3D4CCCCD  # 0.05f
ro_1B0:
    .word 0x3B03126F  # 0.002f
    .word 0x00000000
    .word 0x00000000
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
