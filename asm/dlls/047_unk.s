# DLL 47 (id 0x2F): unk
# text 0x1380, rodata 0x140, data 0x0, bss 0x20
.include "dll.inc"

dll_header 3, 1, 0
dll_ctor   dll47_ctor
dll_dtor   dll47_dtor
dll_export dll47_func_18  # 0
dll_export dll47_func_2C  # 1
dll_export dll47_func_20  # 2
dll_header_end

dll_got
got_import func_800155C4, 0x10
got_import func_80015DAC, 0x14
got_import D_8008C9B4, 0x18
dll_gp_relocs
    .word dll47_func_2C
dll_data_relocs
dll_got_end

dll_text

glabel dll47_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel dll47_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel dll47_func_18
/* 0018 */ jr     $ra
/* 001C */ nop

# export 2
glabel dll47_func_20
/* 0020 */ sw     $a0, 0x0($sp)
/* 0024 */ jr     $ra
/* 0028 */ nop

# export 1
glabel dll47_func_2C
/* 002C */ lui    $gp, 0x0
/* 0030 */ ori    $gp, $gp, 0x0
/* 0034 */ nop
/* 0038 */ addiu  $sp, $sp, -0xA8
/* 003C */ sw     $ra, 0x1C($sp)
/* 0040 */ sw     $gp, 0x18($sp)
/* 0044 */ sw     $a0, 0xA8($sp)
/* 0048 */ sw     $a3, 0xB4($sp)
/* 004C */ lw     $t6, 0xA8($sp)
/* 0050 */ lw     $t7, 0xB4($sp)
/* 0054 */ lui    $at, 0x20
/* 0058 */ bnez   $t6, .L68
/* 005C */ and    $t8, $t7, $at
/* 0060 */ b      .L1364
/* 0064 */ addiu  $v0, $zero, -0x1
.L68:
/* 0068 */ beqz   $t8, .LC0
/* 006C */ sw     $t8, 0x24($sp)
/* 0070 */ bnel   $a2, $zero, .L84
/* 0074 */ lwc1   $f4, 0xC($a2)
/* 0078 */ b      .L1364
/* 007C */ addiu  $v0, $zero, -0x1
/* 0080 */ lwc1   $f4, 0xC($a2)
.L84:
/* 0084 */ lb     $t2, 0xBB($sp)
/* 0088 */ swc1   $f4, 0x5C($sp)
/* 008C */ lwc1   $f6, 0x10($a2)
/* 0090 */ swc1   $f6, 0x60($sp)
/* 0094 */ lwc1   $f8, 0x14($a2)
/* 0098 */ swc1   $f8, 0x64($sp)
/* 009C */ lwc1   $f10, 0x8($a2)
/* 00A0 */ swc1   $f10, 0x58($sp)
/* 00A4 */ lh     $t9, 0x4($a2)
/* 00A8 */ sh     $t9, 0x54($sp)
/* 00AC */ lh     $t0, 0x2($a2)
/* 00B0 */ sh     $t0, 0x52($sp)
/* 00B4 */ lh     $t1, 0x0($a2)
/* 00B8 */ sb     $t2, 0xA6($sp)
/* 00BC */ sh     $t1, 0x50($sp)
.LC0:
/* 00C0 */ mtc1   $zero, $f0
/* 00C4 */ lw     $t3, 0xA8($sp)
/* 00C8 */ addiu  $t2, $a1, -0x4B0
/* 00CC */ addiu  $t4, $zero, -0x1
/* 00D0 */ addiu  $t5, $zero, 0xFF
/* 00D4 */ ori    $t6, $zero, 0xFFFF
/* 00D8 */ ori    $t7, $zero, 0xFFFF
/* 00DC */ ori    $t8, $zero, 0xFFFF
/* 00E0 */ ori    $t9, $zero, 0xFFFF
/* 00E4 */ ori    $t0, $zero, 0xFFFF
/* 00E8 */ ori    $t1, $zero, 0xFFFF
/* 00EC */ sltiu  $at, $t2, 0x19
/* 00F0 */ or     $v1, $zero, $zero
/* 00F4 */ sw     $zero, 0x8C($sp)
/* 00F8 */ sb     $a1, 0xA2($sp)
/* 00FC */ sw     $zero, 0x4C($sp)
/* 0100 */ sw     $t4, 0x48($sp)
/* 0104 */ sb     $t5, 0xA4($sp)
/* 0108 */ sb     $zero, 0xA5($sp)
/* 010C */ sh     $zero, 0x86($sp)
/* 0110 */ sh     $t6, 0x9C($sp)
/* 0114 */ sh     $t7, 0x9E($sp)
/* 0118 */ sh     $t8, 0xA0($sp)
/* 011C */ sw     $t9, 0x90($sp)
/* 0120 */ sw     $t0, 0x94($sp)
/* 0124 */ sw     $t1, 0x98($sp)
/* 0128 */ sw     $zero, 0x88($sp)
/* 012C */ sw     $t3, 0x44($sp)
/* 0130 */ swc1   $f0, 0x74($sp)
/* 0134 */ swc1   $f0, 0x78($sp)
/* 0138 */ swc1   $f0, 0x7C($sp)
/* 013C */ swc1   $f0, 0x68($sp)
/* 0140 */ swc1   $f0, 0x6C($sp)
/* 0144 */ swc1   $f0, 0x70($sp)
/* 0148 */ beqz   $at, .L1294
/* 014C */ swc1   $f0, 0x80($sp)
/* 0150 */ lw     $at, GOT_ro($gp)
/* 0154 */ sll    $t2, $t2, 2
/* 0158 */ addu   $at, $at, $t2
/* 015C */ lw     $t2, %lo(jtbl_0)($at)
/* 0160 */ addu   $t2, $t2, $gp
/* 0164 */ jr     $t2
/* 0168 */ nop
.L16C:
/* 016C */ lw     $v0, 0xBC($sp)
/* 0170 */ sw     $v1, 0x88($sp)
/* 0174 */ bnel   $v0, $zero, .L188
/* 0178 */ lw     $t3, 0x0($v0)
/* 017C */ b      .L1364
/* 0180 */ or     $v0, $zero, $zero
/* 0184 */ lw     $t3, 0x0($v0)
.L188:
/* 0188 */ lui    $at, 0x4F80
/* 018C */ sra    $t4, $t3, 1
/* 0190 */ andi   $t5, $t4, 0xFF
/* 0194 */ mtc1   $t5, $f16
/* 0198 */ sb     $t4, 0xA4($sp)
/* 019C */ bgez   $t5, .L1B0
/* 01A0 */ cvt.s.w $f18, $f16
/* 01A4 */ mtc1   $at, $f4
/* 01A8 */ nop
/* 01AC */ add.s  $f18, $f18, $f4
.L1B0:
/* 01B0 */ lw     $at, GOT_ro($gp)
/* 01B4 */ lui    $t7, 0x8
/* 01B8 */ addiu  $t6, $zero, 0x1
/* 01BC */ lwc1   $f6, %lo(ro_64)($at)
/* 01C0 */ ori    $v1, $t7, 0x10
/* 01C4 */ addiu  $t8, $zero, 0x17D
/* 01C8 */ mul.s  $f8, $f18, $f6
/* 01CC */ sw     $t6, 0x4C($sp)
/* 01D0 */ sw     $v1, 0x88($sp)
/* 01D4 */ sh     $t8, 0x86($sp)
/* 01D8 */ b      .L129C
/* 01DC */ swc1   $f8, 0x80($sp)
.L1E0:
/* 01E0 */ lw     $t9, GOT_func_800155C4($gp)
/* 01E4 */ addiu  $a0, $zero, -0x64
/* 01E8 */ addiu  $a1, $zero, 0x64
/* 01EC */ jalr   $t9
/* 01F0 */ nop
/* 01F4 */ lw     $gp, 0x18($sp)
/* 01F8 */ mtc1   $v0, $f10
/* 01FC */ addiu  $a0, $zero, -0x19
/* 0200 */ lw     $at, GOT_ro($gp)
/* 0204 */ cvt.s.w $f16, $f10
/* 0208 */ lw     $t9, GOT_func_800155C4($gp)
/* 020C */ lwc1   $f4, %lo(ro_68)($at)
/* 0210 */ addiu  $a1, $zero, 0x96
/* 0214 */ mul.s  $f18, $f16, $f4
/* 0218 */ jalr   $t9
/* 021C */ swc1   $f18, 0x68($sp)
/* 0220 */ lw     $gp, 0x18($sp)
/* 0224 */ mtc1   $v0, $f6
/* 0228 */ addiu  $a0, $zero, -0x64
/* 022C */ lw     $at, GOT_ro($gp)
/* 0230 */ cvt.s.w $f8, $f6
/* 0234 */ lw     $t9, GOT_func_800155C4($gp)
/* 0238 */ lwc1   $f10, %lo(ro_6C)($at)
/* 023C */ addiu  $a1, $zero, 0x64
/* 0240 */ mul.s  $f16, $f8, $f10
/* 0244 */ jalr   $t9
/* 0248 */ swc1   $f16, 0x6C($sp)
/* 024C */ lw     $gp, 0x18($sp)
/* 0250 */ mtc1   $v0, $f4
/* 0254 */ addiu  $t9, $zero, 0x64
/* 0258 */ lw     $at, GOT_ro($gp)
/* 025C */ cvt.s.w $f18, $f4
/* 0260 */ lui    $v1, 0x118
/* 0264 */ lwc1   $f6, %lo(ro_70)($at)
/* 0268 */ lw     $at, GOT_ro($gp)
/* 026C */ addiu  $t0, $zero, 0x167
/* 0270 */ ori    $t1, $zero, 0xFF00
/* 0274 */ mul.s  $f8, $f18, $f6
/* 0278 */ lwc1   $f10, %lo(ro_74)($at)
/* 027C */ ori    $t2, $zero, 0xFF00
/* 0280 */ ori    $t3, $zero, 0xFF00
/* 0284 */ ori    $t4, $zero, 0xFF00
/* 0288 */ addiu  $t5, $zero, 0x20
/* 028C */ sw     $t9, 0x4C($sp)
/* 0290 */ swc1   $f8, 0x70($sp)
/* 0294 */ ori    $v1, $v1, 0x200
/* 0298 */ sh     $t0, 0x86($sp)
/* 029C */ sh     $t1, 0x9C($sp)
/* 02A0 */ sh     $t2, 0x9E($sp)
/* 02A4 */ sh     $t3, 0xA0($sp)
/* 02A8 */ sw     $t4, 0x90($sp)
/* 02AC */ sw     $zero, 0x94($sp)
/* 02B0 */ sw     $zero, 0x98($sp)
/* 02B4 */ sw     $t5, 0x8C($sp)
/* 02B8 */ b      .L129C
/* 02BC */ swc1   $f10, 0x80($sp)
.L2C0:
/* 02C0 */ lw     $at, GOT_ro($gp)
/* 02C4 */ addiu  $t6, $zero, 0x46
/* 02C8 */ lui    $v1, 0x10
/* 02CC */ lwc1   $f16, %lo(ro_78)($at)
/* 02D0 */ addiu  $t7, $zero, 0x73
/* 02D4 */ ori    $t8, $zero, 0xFF00
/* 02D8 */ ori    $t9, $zero, 0xFF00
/* 02DC */ ori    $t0, $zero, 0xFF00
/* 02E0 */ ori    $t1, $zero, 0xFF00
/* 02E4 */ ori    $t2, $zero, 0xFF00
/* 02E8 */ addiu  $t3, $zero, 0x20
/* 02EC */ addiu  $t4, $zero, 0x7F
/* 02F0 */ sw     $t6, 0x4C($sp)
/* 02F4 */ ori    $v1, $v1, 0x100
/* 02F8 */ sh     $t7, 0x86($sp)
/* 02FC */ sh     $t8, 0x9C($sp)
/* 0300 */ sh     $t9, 0x9E($sp)
/* 0304 */ sh     $t0, 0xA0($sp)
/* 0308 */ sw     $t1, 0x90($sp)
/* 030C */ sw     $zero, 0x94($sp)
/* 0310 */ sw     $t2, 0x98($sp)
/* 0314 */ sw     $t3, 0x8C($sp)
/* 0318 */ sb     $t4, 0xA4($sp)
/* 031C */ b      .L129C
/* 0320 */ swc1   $f16, 0x80($sp)
.L324:
/* 0324 */ lw     $at, GOT_ro($gp)
/* 0328 */ addiu  $t5, $zero, 0x23
/* 032C */ lui    $v1, 0x10
/* 0330 */ lwc1   $f4, %lo(ro_7C)($at)
/* 0334 */ addiu  $t6, $zero, 0x73
/* 0338 */ sw     $t5, 0x4C($sp)
/* 033C */ ori    $v1, $v1, 0x200
/* 0340 */ sh     $t6, 0x86($sp)
/* 0344 */ b      .L129C
/* 0348 */ swc1   $f4, 0x80($sp)
.L34C:
/* 034C */ lw     $t9, GOT_func_800155C4($gp)
/* 0350 */ addiu  $a0, $zero, -0x1
/* 0354 */ addiu  $a1, $zero, 0x1
/* 0358 */ jalr   $t9
/* 035C */ nop
/* 0360 */ mtc1   $v0, $f18
/* 0364 */ lw     $gp, 0x18($sp)
/* 0368 */ addiu  $a0, $zero, -0x7
/* 036C */ cvt.s.w $f6, $f18
/* 0370 */ lw     $t9, GOT_func_800155C4($gp)
/* 0374 */ addiu  $a1, $zero, 0x7
/* 0378 */ jalr   $t9
/* 037C */ swc1   $f6, 0x74($sp)
/* 0380 */ mtc1   $v0, $f8
/* 0384 */ lw     $gp, 0x18($sp)
/* 0388 */ addiu  $a0, $zero, -0x1
/* 038C */ cvt.s.w $f10, $f8
/* 0390 */ lw     $t9, GOT_func_800155C4($gp)
/* 0394 */ addiu  $a1, $zero, 0x1
/* 0398 */ jalr   $t9
/* 039C */ swc1   $f10, 0x78($sp)
/* 03A0 */ mtc1   $v0, $f16
/* 03A4 */ lw     $gp, 0x18($sp)
/* 03A8 */ addiu  $a0, $zero, -0x7
/* 03AC */ cvt.s.w $f4, $f16
/* 03B0 */ lw     $t9, GOT_func_800155C4($gp)
/* 03B4 */ addiu  $a1, $zero, 0x7
/* 03B8 */ jalr   $t9
/* 03BC */ swc1   $f4, 0x7C($sp)
/* 03C0 */ lw     $gp, 0x18($sp)
/* 03C4 */ mtc1   $v0, $f18
/* 03C8 */ or     $a0, $zero, $zero
/* 03CC */ lw     $at, GOT_ro($gp)
/* 03D0 */ cvt.s.w $f6, $f18
/* 03D4 */ lw     $t9, GOT_func_800155C4($gp)
/* 03D8 */ lwc1   $f8, %lo(ro_80)($at)
/* 03DC */ addiu  $a1, $zero, 0x1E
/* 03E0 */ mul.s  $f10, $f6, $f8
/* 03E4 */ jalr   $t9
/* 03E8 */ swc1   $f10, 0x68($sp)
/* 03EC */ lw     $gp, 0x18($sp)
/* 03F0 */ mtc1   $v0, $f16
/* 03F4 */ addiu  $a0, $zero, -0x7
/* 03F8 */ lw     $at, GOT_ro($gp)
/* 03FC */ cvt.s.w $f4, $f16
/* 0400 */ lw     $t9, GOT_func_800155C4($gp)
/* 0404 */ lwc1   $f18, %lo(ro_84)($at)
/* 0408 */ addiu  $a1, $zero, 0x7
/* 040C */ mul.s  $f6, $f4, $f18
/* 0410 */ jalr   $t9
/* 0414 */ swc1   $f6, 0x6C($sp)
/* 0418 */ lw     $gp, 0x18($sp)
/* 041C */ mtc1   $v0, $f8
/* 0420 */ addiu  $a0, $zero, 0x3C
/* 0424 */ lw     $at, GOT_ro($gp)
/* 0428 */ cvt.s.w $f10, $f8
/* 042C */ lw     $t9, GOT_func_800155C4($gp)
/* 0430 */ lwc1   $f16, %lo(ro_88)($at)
/* 0434 */ lw     $at, GOT_ro($gp)
/* 0438 */ addiu  $a1, $zero, 0x64
/* 043C */ mul.s  $f4, $f10, $f16
/* 0440 */ lwc1   $f18, %lo(ro_8C)($at)
/* 0444 */ swc1   $f18, 0x80($sp)
/* 0448 */ jalr   $t9
/* 044C */ swc1   $f4, 0x70($sp)
/* 0450 */ lw     $gp, 0x18($sp)
/* 0454 */ lui    $v1, 0x118
/* 0458 */ ori    $v1, $v1, 0x200
/* 045C */ lw     $t9, GOT_func_800155C4($gp)
/* 0460 */ addiu  $t7, $zero, 0x30
/* 0464 */ sw     $v0, 0x4C($sp)
/* 0468 */ sh     $t7, 0x86($sp)
/* 046C */ sh     $zero, 0x9C($sp)
/* 0470 */ sw     $v1, 0x88($sp)
/* 0474 */ or     $a0, $zero, $zero
/* 0478 */ jalr   $t9
/* 047C */ ori    $a1, $zero, 0xFFFF
/* 0480 */ lw     $gp, 0x18($sp)
/* 0484 */ sh     $v0, 0x9E($sp)
/* 0488 */ or     $a0, $zero, $zero
/* 048C */ lw     $t9, GOT_func_800155C4($gp)
/* 0490 */ ori    $a1, $zero, 0xFFFF
/* 0494 */ jalr   $t9
/* 0498 */ nop
/* 049C */ lw     $gp, 0x18($sp)
/* 04A0 */ ori    $t8, $zero, 0xFF00
/* 04A4 */ sh     $v0, 0xA0($sp)
/* 04A8 */ lw     $t9, GOT_func_800155C4($gp)
/* 04AC */ sw     $zero, 0x90($sp)
/* 04B0 */ sw     $t8, 0x94($sp)
/* 04B4 */ or     $a0, $zero, $zero
/* 04B8 */ jalr   $t9
/* 04BC */ ori    $a1, $zero, 0xFFFF
/* 04C0 */ addiu  $t9, $zero, 0x20
/* 04C4 */ lw     $gp, 0x18($sp)
/* 04C8 */ sw     $v0, 0x98($sp)
/* 04CC */ sw     $t9, 0x8C($sp)
/* 04D0 */ b      .L129C
/* 04D4 */ lw     $v1, 0x88($sp)
.L4D8:
/* 04D8 */ lw     $v0, 0xBC($sp)
/* 04DC */ lui    $v1, 0x118
/* 04E0 */ addiu  $t0, $zero, 0x5F
/* 04E4 */ beqz   $v0, .L504
/* 04E8 */ ori    $v1, $v1, 0x200
/* 04EC */ lwc1   $f6, 0x0($v0)
/* 04F0 */ swc1   $f6, 0x68($sp)
/* 04F4 */ lwc1   $f8, 0x4($v0)
/* 04F8 */ swc1   $f8, 0x6C($sp)
/* 04FC */ lwc1   $f10, 0x8($v0)
/* 0500 */ swc1   $f10, 0x70($sp)
.L504:
/* 0504 */ lw     $at, GOT_ro($gp)
/* 0508 */ lw     $t9, GOT_func_800155C4($gp)
/* 050C */ addiu  $t1, $zero, 0x62
/* 0510 */ lwc1   $f16, %lo(ro_90)($at)
/* 0514 */ sw     $t0, 0x4C($sp)
/* 0518 */ sh     $t1, 0x86($sp)
/* 051C */ sh     $zero, 0x9C($sp)
/* 0520 */ ori    $a0, $zero, 0x8000
/* 0524 */ ori    $a1, $zero, 0xFFFF
/* 0528 */ sw     $v1, 0x88($sp)
/* 052C */ jalr   $t9
/* 0530 */ swc1   $f16, 0x80($sp)
/* 0534 */ lw     $gp, 0x18($sp)
/* 0538 */ sh     $v0, 0x9E($sp)
/* 053C */ sh     $zero, 0xA0($sp)
/* 0540 */ lw     $t9, GOT_func_800155C4($gp)
/* 0544 */ or     $a0, $zero, $zero
/* 0548 */ ori    $a1, $zero, 0x8000
/* 054C */ jalr   $t9
/* 0550 */ nop
/* 0554 */ lw     $gp, 0x18($sp)
/* 0558 */ sw     $v0, 0x90($sp)
/* 055C */ or     $a0, $zero, $zero
/* 0560 */ lw     $t9, GOT_func_800155C4($gp)
/* 0564 */ ori    $a1, $zero, 0xFFFF
/* 0568 */ jalr   $t9
/* 056C */ nop
/* 0570 */ addiu  $t2, $zero, 0x20
/* 0574 */ lw     $gp, 0x18($sp)
/* 0578 */ sw     $v0, 0x94($sp)
/* 057C */ sw     $zero, 0x98($sp)
/* 0580 */ sw     $t2, 0x8C($sp)
/* 0584 */ b      .L129C
/* 0588 */ lw     $v1, 0x88($sp)
.L58C:
/* 058C */ lw     $v0, 0xBC($sp)
/* 0590 */ addiu  $t3, $zero, 0x7F
/* 0594 */ addiu  $t4, $zero, 0x32
/* 0598 */ beqz   $v0, .L5B0
/* 059C */ lui    $v1, 0x18
/* 05A0 */ lwc1   $f4, 0x0($v0)
/* 05A4 */ swc1   $f4, 0x68($sp)
/* 05A8 */ lwc1   $f18, 0x8($v0)
/* 05AC */ swc1   $f18, 0x70($sp)
.L5B0:
/* 05B0 */ lw     $at, GOT_ro($gp)
/* 05B4 */ addiu  $t5, $zero, 0x62
/* 05B8 */ sb     $t3, 0xA4($sp)
/* 05BC */ lwc1   $f6, %lo(ro_94)($at)
/* 05C0 */ lw     $at, GOT_ro($gp)
/* 05C4 */ sw     $t4, 0x4C($sp)
/* 05C8 */ ori    $v1, $v1, 0x110
/* 05CC */ lwc1   $f8, %lo(ro_98)($at)
/* 05D0 */ sh     $t5, 0x86($sp)
/* 05D4 */ swc1   $f6, 0x6C($sp)
/* 05D8 */ b      .L129C
/* 05DC */ swc1   $f8, 0x80($sp)
.L5E0:
/* 05E0 */ lw     $t9, GOT_func_800155C4($gp)
/* 05E4 */ addiu  $a0, $zero, -0x14
/* 05E8 */ addiu  $a1, $zero, 0x14
/* 05EC */ jalr   $t9
/* 05F0 */ nop
/* 05F4 */ mtc1   $v0, $f10
/* 05F8 */ lw     $gp, 0x18($sp)
/* 05FC */ lui    $at, 0x40A0
/* 0600 */ cvt.s.w $f16, $f10
/* 0604 */ lw     $t9, GOT_func_800155C4($gp)
/* 0608 */ mtc1   $at, $f4
/* 060C */ addiu  $a0, $zero, -0x14
/* 0610 */ addiu  $a1, $zero, 0x14
/* 0614 */ swc1   $f4, 0x78($sp)
/* 0618 */ jalr   $t9
/* 061C */ swc1   $f16, 0x74($sp)
/* 0620 */ mtc1   $v0, $f18
/* 0624 */ lw     $gp, 0x18($sp)
/* 0628 */ addiu  $a0, $zero, -0x64
/* 062C */ cvt.s.w $f6, $f18
/* 0630 */ lw     $t9, GOT_func_800155C4($gp)
/* 0634 */ addiu  $a1, $zero, 0x64
/* 0638 */ jalr   $t9
/* 063C */ swc1   $f6, 0x7C($sp)
/* 0640 */ lw     $gp, 0x18($sp)
/* 0644 */ mtc1   $v0, $f8
/* 0648 */ or     $a0, $zero, $zero
/* 064C */ lw     $at, GOT_ro($gp)
/* 0650 */ cvt.s.w $f10, $f8
/* 0654 */ lw     $t9, GOT_func_800155C4($gp)
/* 0658 */ lwc1   $f16, %lo(ro_9C)($at)
/* 065C */ addiu  $a1, $zero, 0x32
/* 0660 */ mul.s  $f4, $f10, $f16
/* 0664 */ jalr   $t9
/* 0668 */ swc1   $f4, 0x68($sp)
/* 066C */ lw     $gp, 0x18($sp)
/* 0670 */ mtc1   $v0, $f18
/* 0674 */ addiu  $a0, $zero, -0x64
/* 0678 */ lw     $at, GOT_ro($gp)
/* 067C */ cvt.s.w $f6, $f18
/* 0680 */ lw     $t9, GOT_func_800155C4($gp)
/* 0684 */ lwc1   $f8, %lo(ro_A0)($at)
/* 0688 */ addiu  $a1, $zero, 0x64
/* 068C */ mul.s  $f10, $f6, $f8
/* 0690 */ jalr   $t9
/* 0694 */ swc1   $f10, 0x6C($sp)
/* 0698 */ lw     $gp, 0x18($sp)
/* 069C */ mtc1   $v0, $f16
/* 06A0 */ addiu  $t6, $zero, 0x28
/* 06A4 */ lw     $at, GOT_ro($gp)
/* 06A8 */ cvt.s.w $f4, $f16
/* 06AC */ lui    $v1, 0x8
/* 06B0 */ lwc1   $f0, %lo(ro_A4)($at)
/* 06B4 */ addiu  $t7, $zero, 0x5F
/* 06B8 */ addiu  $t8, $zero, 0x3F
/* 06BC */ sw     $t6, 0x4C($sp)
/* 06C0 */ mul.s  $f18, $f4, $f0
/* 06C4 */ ori    $v1, $v1, 0x200
/* 06C8 */ sh     $t7, 0x86($sp)
/* 06CC */ sb     $t8, 0xA4($sp)
/* 06D0 */ swc1   $f0, 0x80($sp)
/* 06D4 */ b      .L129C
/* 06D8 */ swc1   $f18, 0x70($sp)
.L6DC:
/* 06DC */ lw     $v0, 0xBC($sp)
/* 06E0 */ lui    $v1, 0x8
/* 06E4 */ addiu  $t9, $zero, 0x25
/* 06E8 */ beqz   $v0, .L708
/* 06EC */ ori    $v1, $v1, 0x200
/* 06F0 */ lwc1   $f6, 0x0($v0)
/* 06F4 */ swc1   $f6, 0x68($sp)
/* 06F8 */ lwc1   $f8, 0x4($v0)
/* 06FC */ swc1   $f8, 0x6C($sp)
/* 0700 */ lwc1   $f10, 0x8($v0)
/* 0704 */ swc1   $f10, 0x70($sp)
.L708:
/* 0708 */ lw     $at, GOT_ro($gp)
/* 070C */ sw     $t9, 0x4C($sp)
/* 0710 */ lw     $t9, GOT_func_800155C4($gp)
/* 0714 */ lwc1   $f16, %lo(ro_A8)($at)
/* 0718 */ addiu  $a0, $zero, 0x156
/* 071C */ addiu  $a1, $zero, 0x158
/* 0720 */ sw     $v1, 0x88($sp)
/* 0724 */ jalr   $t9
/* 0728 */ swc1   $f16, 0x80($sp)
/* 072C */ lw     $gp, 0x18($sp)
/* 0730 */ sh     $v0, 0x86($sp)
/* 0734 */ b      .L129C
/* 0738 */ lw     $v1, 0x88($sp)
.L73C:
/* 073C */ lw     $at, GOT_ro($gp)
/* 0740 */ lw     $t9, GOT_func_800155C4($gp)
/* 0744 */ addiu  $a0, $zero, 0xA
/* 0748 */ lwc1   $f4, %lo(ro_AC)($at)
/* 074C */ addiu  $a1, $zero, 0xD
/* 0750 */ jalr   $t9
/* 0754 */ swc1   $f4, 0x80($sp)
/* 0758 */ addiu  $t0, $zero, 0x3F
/* 075C */ lui    $v1, 0x8
/* 0760 */ addiu  $t1, $zero, 0xDB
/* 0764 */ addiu  $t2, $zero, 0x1E
/* 0768 */ lw     $gp, 0x18($sp)
/* 076C */ sw     $v0, 0x4C($sp)
/* 0770 */ sb     $t0, 0xA4($sp)
/* 0774 */ ori    $v1, $v1, 0x110
/* 0778 */ sh     $t1, 0x86($sp)
/* 077C */ b      .L129C
/* 0780 */ sb     $t2, 0xA5($sp)
.L784:
/* 0784 */ lw     $t9, GOT_func_800155C4($gp)
/* 0788 */ addiu  $a0, $zero, -0x7
/* 078C */ addiu  $a1, $zero, 0x7
/* 0790 */ jalr   $t9
/* 0794 */ nop
/* 0798 */ mtc1   $v0, $f18
/* 079C */ lw     $gp, 0x18($sp)
/* 07A0 */ addiu  $a0, $zero, -0x7
/* 07A4 */ cvt.s.w $f6, $f18
/* 07A8 */ lw     $t9, GOT_func_800155C4($gp)
/* 07AC */ addiu  $a1, $zero, 0x7
/* 07B0 */ jalr   $t9
/* 07B4 */ swc1   $f6, 0x74($sp)
/* 07B8 */ mtc1   $v0, $f8
/* 07BC */ lw     $gp, 0x18($sp)
/* 07C0 */ addiu  $a0, $zero, -0x7
/* 07C4 */ cvt.s.w $f10, $f8
/* 07C8 */ lw     $t9, GOT_func_800155C4($gp)
/* 07CC */ addiu  $a1, $zero, 0x7
/* 07D0 */ jalr   $t9
/* 07D4 */ swc1   $f10, 0x78($sp)
/* 07D8 */ mtc1   $v0, $f16
/* 07DC */ lw     $gp, 0x18($sp)
/* 07E0 */ addiu  $a0, $zero, -0x32
/* 07E4 */ cvt.s.w $f4, $f16
/* 07E8 */ lw     $t9, GOT_func_800155C4($gp)
/* 07EC */ addiu  $a1, $zero, 0x32
/* 07F0 */ jalr   $t9
/* 07F4 */ swc1   $f4, 0x7C($sp)
/* 07F8 */ lw     $gp, 0x18($sp)
/* 07FC */ mtc1   $v0, $f18
/* 0800 */ addiu  $a0, $zero, -0x32
/* 0804 */ lw     $at, GOT_ro($gp)
/* 0808 */ cvt.s.w $f6, $f18
/* 080C */ lw     $t9, GOT_func_800155C4($gp)
/* 0810 */ lwc1   $f8, %lo(ro_B0)($at)
/* 0814 */ addiu  $a1, $zero, 0x32
/* 0818 */ mul.s  $f10, $f6, $f8
/* 081C */ jalr   $t9
/* 0820 */ swc1   $f10, 0x68($sp)
/* 0824 */ lw     $gp, 0x18($sp)
/* 0828 */ mtc1   $v0, $f16
/* 082C */ addiu  $a0, $zero, -0x32
/* 0830 */ lw     $at, GOT_ro($gp)
/* 0834 */ cvt.s.w $f4, $f16
/* 0838 */ lw     $t9, GOT_func_800155C4($gp)
/* 083C */ lwc1   $f18, %lo(ro_B4)($at)
/* 0840 */ addiu  $a1, $zero, 0x32
/* 0844 */ mul.s  $f6, $f4, $f18
/* 0848 */ jalr   $t9
/* 084C */ swc1   $f6, 0x6C($sp)
/* 0850 */ lw     $gp, 0x18($sp)
/* 0854 */ mtc1   $v0, $f8
/* 0858 */ addiu  $t3, $zero, 0x28
/* 085C */ lw     $at, GOT_ro($gp)
/* 0860 */ cvt.s.w $f10, $f8
/* 0864 */ addiu  $t4, $zero, 0x96
/* 0868 */ lwc1   $f16, %lo(ro_B8)($at)
/* 086C */ lw     $at, GOT_ro($gp)
/* 0870 */ lui    $v1, 0x108
/* 0874 */ addiu  $t5, $zero, 0x62
/* 0878 */ mul.s  $f4, $f10, $f16
/* 087C */ lwc1   $f18, %lo(ro_BC)($at)
/* 0880 */ ori    $t6, $zero, 0xB400
/* 0884 */ addiu  $t7, $zero, 0x20
/* 0888 */ sw     $t3, 0x4C($sp)
/* 088C */ sb     $t4, 0xA4($sp)
/* 0890 */ ori    $v1, $v1, 0x200
/* 0894 */ swc1   $f4, 0x70($sp)
/* 0898 */ sh     $t5, 0x86($sp)
/* 089C */ sh     $zero, 0x9C($sp)
/* 08A0 */ sh     $t6, 0x9E($sp)
/* 08A4 */ sh     $zero, 0xA0($sp)
/* 08A8 */ sw     $zero, 0x90($sp)
/* 08AC */ sw     $zero, 0x94($sp)
/* 08B0 */ sw     $zero, 0x98($sp)
/* 08B4 */ sw     $t7, 0x8C($sp)
/* 08B8 */ b      .L129C
/* 08BC */ swc1   $f18, 0x80($sp)
.L8C0:
/* 08C0 */ lw     $at, GOT_ro($gp)
/* 08C4 */ addiu  $t8, $zero, 0x24
/* 08C8 */ lui    $v1, 0x10
/* 08CC */ lwc1   $f6, %lo(ro_C0)($at)
/* 08D0 */ addiu  $t9, $zero, 0x27
/* 08D4 */ ori    $t0, $zero, 0xFF00
/* 08D8 */ ori    $t1, $zero, 0xFF00
/* 08DC */ ori    $t2, $zero, 0xFF00
/* 08E0 */ ori    $t3, $zero, 0xFF00
/* 08E4 */ addiu  $t4, $zero, 0x20
/* 08E8 */ sw     $t8, 0x4C($sp)
/* 08EC */ ori    $v1, $v1, 0x200
/* 08F0 */ sh     $t9, 0x86($sp)
/* 08F4 */ sh     $t0, 0x9C($sp)
/* 08F8 */ sh     $t1, 0x9E($sp)
/* 08FC */ sh     $t2, 0xA0($sp)
/* 0900 */ sw     $zero, 0x90($sp)
/* 0904 */ sw     $t3, 0x94($sp)
/* 0908 */ sw     $zero, 0x98($sp)
/* 090C */ sw     $t4, 0x8C($sp)
/* 0910 */ b      .L129C
/* 0914 */ swc1   $f6, 0x80($sp)
.L918:
/* 0918 */ lw     $v0, 0xBC($sp)
/* 091C */ sw     $v1, 0x88($sp)
/* 0920 */ lui    $at, 0x4040
/* 0924 */ bnel   $v0, $zero, .L938
/* 0928 */ mtc1   $at, $f8
/* 092C */ b      .L1364
/* 0930 */ or     $v0, $zero, $zero
/* 0934 */ mtc1   $at, $f8
.L938:
/* 0938 */ lui    $at, 0x4F80
/* 093C */ swc1   $f8, 0x78($sp)
/* 0940 */ lw     $t5, 0x0($v0)
/* 0944 */ andi   $t6, $t5, 0xFF
/* 0948 */ mtc1   $t6, $f10
/* 094C */ sb     $t5, 0xA4($sp)
/* 0950 */ bgez   $t6, .L964
/* 0954 */ cvt.s.w $f16, $f10
/* 0958 */ mtc1   $at, $f4
/* 095C */ nop
/* 0960 */ add.s  $f16, $f16, $f4
.L964:
/* 0964 */ lw     $at, GOT_ro($gp)
/* 0968 */ addiu  $t7, $zero, 0x1
/* 096C */ lui    $t8, 0xA04
/* 0970 */ lwc1   $f18, %lo(ro_C4)($at)
/* 0974 */ lw     $at, GOT_ro($gp)
/* 0978 */ addiu  $t9, $zero, 0xDB
/* 097C */ mul.s  $f6, $f16, $f18
/* 0980 */ lwc1   $f8, %lo(ro_C8)($at)
/* 0984 */ sw     $t7, 0x4C($sp)
/* 0988 */ sw     $t8, 0x88($sp)
/* 098C */ sh     $t9, 0x86($sp)
/* 0990 */ lui    $v1, 0xA04
/* 0994 */ add.s  $f10, $f6, $f8
/* 0998 */ b      .L129C
/* 099C */ swc1   $f10, 0x80($sp)
.L9A0:
/* 09A0 */ lw     $t9, GOT_func_800155C4($gp)
/* 09A4 */ addiu  $a0, $zero, -0x5
/* 09A8 */ addiu  $a1, $zero, 0x5
/* 09AC */ jalr   $t9
/* 09B0 */ nop
/* 09B4 */ mtc1   $v0, $f4
/* 09B8 */ lw     $gp, 0x18($sp)
/* 09BC */ or     $a0, $zero, $zero
/* 09C0 */ cvt.s.w $f16, $f4
/* 09C4 */ lw     $t9, GOT_func_800155C4($gp)
/* 09C8 */ addiu  $a1, $zero, 0xF
/* 09CC */ jalr   $t9
/* 09D0 */ swc1   $f16, 0x74($sp)
/* 09D4 */ mtc1   $v0, $f18
/* 09D8 */ lw     $gp, 0x18($sp)
/* 09DC */ addiu  $a0, $zero, -0x5
/* 09E0 */ cvt.s.w $f6, $f18
/* 09E4 */ lw     $t9, GOT_func_800155C4($gp)
/* 09E8 */ addiu  $a1, $zero, 0x5
/* 09EC */ jalr   $t9
/* 09F0 */ swc1   $f6, 0x78($sp)
/* 09F4 */ lw     $gp, 0x18($sp)
/* 09F8 */ mtc1   $v0, $f8
/* 09FC */ lui    $at, 0x3E80
/* 0A00 */ mtc1   $at, $f4
/* 0A04 */ cvt.s.w $f10, $f8
/* 0A08 */ lw     $at, GOT_ro($gp)
/* 0A0C */ addiu  $t0, $zero, 0x46
/* 0A10 */ lui    $v1, 0x18
/* 0A14 */ lwc1   $f16, %lo(ro_CC)($at)
/* 0A18 */ addiu  $t1, $zero, 0x5F
/* 0A1C */ ori    $t2, $zero, 0xFF00
/* 0A20 */ ori    $t3, $zero, 0xFF00
/* 0A24 */ ori    $t4, $zero, 0xFF00
/* 0A28 */ ori    $t5, $zero, 0x8000
/* 0A2C */ addiu  $t6, $zero, 0x20
/* 0A30 */ swc1   $f10, 0x7C($sp)
/* 0A34 */ sw     $t0, 0x4C($sp)
/* 0A38 */ ori    $v1, $v1, 0x200
/* 0A3C */ sh     $t1, 0x86($sp)
/* 0A40 */ sh     $t2, 0x9C($sp)
/* 0A44 */ sh     $t3, 0x9E($sp)
/* 0A48 */ sh     $zero, 0xA0($sp)
/* 0A4C */ sw     $t4, 0x90($sp)
/* 0A50 */ sw     $zero, 0x94($sp)
/* 0A54 */ sw     $t5, 0x98($sp)
/* 0A58 */ sw     $t6, 0x8C($sp)
/* 0A5C */ swc1   $f4, 0x6C($sp)
/* 0A60 */ b      .L129C
/* 0A64 */ swc1   $f16, 0x80($sp)
.LA68:
/* 0A68 */ lw     $t9, GOT_func_800155C4($gp)
/* 0A6C */ addiu  $a0, $zero, -0x1C2
/* 0A70 */ addiu  $a1, $zero, 0x1C2
/* 0A74 */ jalr   $t9
/* 0A78 */ nop
/* 0A7C */ mtc1   $v0, $f18
/* 0A80 */ lw     $gp, 0x18($sp)
/* 0A84 */ lui    $at, 0x4396
/* 0A88 */ cvt.s.w $f6, $f18
/* 0A8C */ lw     $t9, GOT_func_800155C4($gp)
/* 0A90 */ mtc1   $at, $f8
/* 0A94 */ addiu  $a0, $zero, -0x1C2
/* 0A98 */ addiu  $a1, $zero, 0x1C2
/* 0A9C */ swc1   $f8, 0x78($sp)
/* 0AA0 */ jalr   $t9
/* 0AA4 */ swc1   $f6, 0x74($sp)
/* 0AA8 */ mtc1   $v0, $f10
/* 0AAC */ lw     $gp, 0x18($sp)
/* 0AB0 */ addiu  $a0, $zero, -0x14
/* 0AB4 */ cvt.s.w $f4, $f10
/* 0AB8 */ lw     $t9, GOT_func_800155C4($gp)
/* 0ABC */ addiu  $a1, $zero, 0x14
/* 0AC0 */ jalr   $t9
/* 0AC4 */ swc1   $f4, 0x7C($sp)
/* 0AC8 */ lw     $gp, 0x18($sp)
/* 0ACC */ mtc1   $v0, $f16
/* 0AD0 */ or     $a0, $zero, $zero
/* 0AD4 */ lw     $at, GOT_ro($gp)
/* 0AD8 */ cvt.s.w $f18, $f16
/* 0ADC */ lw     $t9, GOT_func_800155C4($gp)
/* 0AE0 */ lwc1   $f6, %lo(ro_D0)($at)
/* 0AE4 */ addiu  $a1, $zero, 0x14
/* 0AE8 */ mul.s  $f8, $f18, $f6
/* 0AEC */ jalr   $t9
/* 0AF0 */ swc1   $f8, 0x68($sp)
/* 0AF4 */ lw     $gp, 0x18($sp)
/* 0AF8 */ mtc1   $v0, $f10
/* 0AFC */ addiu  $a0, $zero, -0x14
/* 0B00 */ lw     $at, GOT_ro($gp)
/* 0B04 */ cvt.s.w $f4, $f10
/* 0B08 */ lw     $t9, GOT_func_800155C4($gp)
/* 0B0C */ lwc1   $f16, %lo(ro_D4)($at)
/* 0B10 */ addiu  $a1, $zero, 0x14
/* 0B14 */ mul.s  $f18, $f4, $f16
/* 0B18 */ jalr   $t9
/* 0B1C */ swc1   $f18, 0x6C($sp)
/* 0B20 */ lw     $gp, 0x18($sp)
/* 0B24 */ mtc1   $v0, $f6
/* 0B28 */ or     $a0, $zero, $zero
/* 0B2C */ lw     $at, GOT_ro($gp)
/* 0B30 */ cvt.s.w $f8, $f6
/* 0B34 */ lw     $t9, GOT_func_800155C4($gp)
/* 0B38 */ lwc1   $f10, %lo(ro_D8)($at)
/* 0B3C */ addiu  $a1, $zero, 0xA
/* 0B40 */ mul.s  $f4, $f8, $f10
/* 0B44 */ jalr   $t9
/* 0B48 */ swc1   $f4, 0x70($sp)
/* 0B4C */ lw     $gp, 0x18($sp)
/* 0B50 */ mtc1   $v0, $f16
/* 0B54 */ addiu  $a0, $zero, 0xBE
/* 0B58 */ lw     $at, GOT_ro($gp)
/* 0B5C */ cvt.s.w $f18, $f16
/* 0B60 */ lw     $t9, GOT_func_800155C4($gp)
/* 0B64 */ lwc1   $f6, %lo(ro_DC)($at)
/* 0B68 */ lw     $at, GOT_ro($gp)
/* 0B6C */ addiu  $a1, $zero, 0xFA
/* 0B70 */ mul.s  $f8, $f18, $f6
/* 0B74 */ lwc1   $f10, %lo(ro_E0)($at)
/* 0B78 */ add.s  $f4, $f8, $f10
/* 0B7C */ jalr   $t9
/* 0B80 */ swc1   $f4, 0x80($sp)
/* 0B84 */ lw     $gp, 0x18($sp)
/* 0B88 */ lui    $v1, 0x8148
/* 0B8C */ ori    $v1, $v1, 0x8000
/* 0B90 */ lw     $t9, GOT_func_800155C4($gp)
/* 0B94 */ sw     $v0, 0x4C($sp)
/* 0B98 */ sw     $v1, 0x88($sp)
/* 0B9C */ or     $a0, $zero, $zero
/* 0BA0 */ jalr   $t9
/* 0BA4 */ addiu  $a1, $zero, 0x2
/* 0BA8 */ addiu  $t7, $v0, 0x208
/* 0BAC */ addiu  $t8, $zero, 0x2000
/* 0BB0 */ ori    $t9, $zero, 0x8000
/* 0BB4 */ ori    $t0, $zero, 0xC000
/* 0BB8 */ ori    $t1, $zero, 0xC000
/* 0BBC */ ori    $t2, $zero, 0xFF00
/* 0BC0 */ ori    $t3, $zero, 0xFF00
/* 0BC4 */ addiu  $t4, $zero, 0x20
/* 0BC8 */ sh     $t7, 0x86($sp)
/* 0BCC */ lw     $gp, 0x18($sp)
/* 0BD0 */ sh     $t8, 0x9C($sp)
/* 0BD4 */ sh     $t9, 0x9E($sp)
/* 0BD8 */ sh     $t0, 0xA0($sp)
/* 0BDC */ sw     $t1, 0x90($sp)
/* 0BE0 */ sw     $t2, 0x94($sp)
/* 0BE4 */ sw     $t3, 0x98($sp)
/* 0BE8 */ sw     $t4, 0x8C($sp)
/* 0BEC */ b      .L129C
/* 0BF0 */ lw     $v1, 0x88($sp)
.LBF4:
/* 0BF4 */ lw     $t9, GOT_func_800155C4($gp)
/* 0BF8 */ addiu  $a0, $zero, -0x6E
/* 0BFC */ addiu  $a1, $zero, 0x6E
/* 0C00 */ jalr   $t9
/* 0C04 */ nop
/* 0C08 */ mtc1   $v0, $f16
/* 0C0C */ lw     $gp, 0x18($sp)
/* 0C10 */ lui    $at, 0x42C8
/* 0C14 */ cvt.s.w $f18, $f16
/* 0C18 */ lw     $t9, GOT_func_800155C4($gp)
/* 0C1C */ mtc1   $at, $f6
/* 0C20 */ addiu  $a0, $zero, -0x3C
/* 0C24 */ addiu  $a1, $zero, 0x3C
/* 0C28 */ swc1   $f6, 0x78($sp)
/* 0C2C */ jalr   $t9
/* 0C30 */ swc1   $f18, 0x74($sp)
/* 0C34 */ lw     $gp, 0x18($sp)
/* 0C38 */ mtc1   $v0, $f8
/* 0C3C */ addiu  $t5, $zero, 0x64
/* 0C40 */ lw     $at, GOT_ro($gp)
/* 0C44 */ cvt.s.w $f10, $f8
/* 0C48 */ lui    $v1, 0x1100
/* 0C4C */ lwc1   $f4, %lo(ro_E4)($at)
/* 0C50 */ addiu  $t6, $zero, 0x151
/* 0C54 */ ori    $t7, $zero, 0xFF00
/* 0C58 */ addiu  $t8, $zero, 0x4000
/* 0C5C */ addiu  $t9, $zero, 0x4000
/* 0C60 */ ori    $t0, $zero, 0xC800
/* 0C64 */ addiu  $t1, $zero, 0x4C0
/* 0C68 */ addiu  $t2, $zero, 0x20
/* 0C6C */ swc1   $f10, 0x7C($sp)
/* 0C70 */ sw     $t5, 0x4C($sp)
/* 0C74 */ ori    $v1, $v1, 0x4
/* 0C78 */ sh     $t6, 0x86($sp)
/* 0C7C */ sh     $t7, 0x9C($sp)
/* 0C80 */ sh     $t8, 0x9E($sp)
/* 0C84 */ sh     $zero, 0xA0($sp)
/* 0C88 */ sw     $t9, 0x90($sp)
/* 0C8C */ sw     $t0, 0x94($sp)
/* 0C90 */ sw     $zero, 0x98($sp)
/* 0C94 */ sw     $t1, 0x48($sp)
/* 0C98 */ sw     $t2, 0x8C($sp)
/* 0C9C */ b      .L129C
/* 0CA0 */ swc1   $f4, 0x80($sp)
.LCA4:
/* 0CA4 */ lui    $at, 0xC000
/* 0CA8 */ mtc1   $at, $f16
/* 0CAC */ lui    $at, 0x4296
/* 0CB0 */ mtc1   $at, $f18
/* 0CB4 */ lw     $at, GOT_ro($gp)
/* 0CB8 */ addiu  $t3, $zero, 0x4B
/* 0CBC */ lui    $v1, 0xA10
/* 0CC0 */ lwc1   $f6, %lo(ro_E8)($at)
/* 0CC4 */ addiu  $t4, $zero, 0x56
/* 0CC8 */ sw     $t3, 0x4C($sp)
/* 0CCC */ mul.s  $f8, $f18, $f6
/* 0CD0 */ ori    $v1, $v1, 0x200
/* 0CD4 */ sh     $t4, 0x86($sp)
/* 0CD8 */ swc1   $f16, 0x78($sp)
/* 0CDC */ b      .L129C
/* 0CE0 */ swc1   $f8, 0x80($sp)
.LCE4:
/* 0CE4 */ lw     $t9, GOT_func_800155C4($gp)
/* 0CE8 */ addiu  $a0, $zero, -0x5
/* 0CEC */ addiu  $a1, $zero, 0x5
/* 0CF0 */ jalr   $t9
/* 0CF4 */ nop
/* 0CF8 */ lw     $gp, 0x18($sp)
/* 0CFC */ mtc1   $v0, $f10
/* 0D00 */ addiu  $a0, $zero, -0x5
/* 0D04 */ lw     $at, GOT_ro($gp)
/* 0D08 */ cvt.s.w $f4, $f10
/* 0D0C */ lw     $t9, GOT_func_800155C4($gp)
/* 0D10 */ lwc1   $f16, %lo(ro_EC)($at)
/* 0D14 */ addiu  $a1, $zero, 0x5
/* 0D18 */ mul.s  $f18, $f4, $f16
/* 0D1C */ jalr   $t9
/* 0D20 */ swc1   $f18, 0x68($sp)
/* 0D24 */ lw     $gp, 0x18($sp)
/* 0D28 */ mtc1   $v0, $f6
/* 0D2C */ addiu  $a0, $zero, -0x5
/* 0D30 */ lw     $at, GOT_ro($gp)
/* 0D34 */ cvt.s.w $f8, $f6
/* 0D38 */ lw     $t9, GOT_func_800155C4($gp)
/* 0D3C */ lwc1   $f10, %lo(ro_F0)($at)
/* 0D40 */ addiu  $a1, $zero, 0x5
/* 0D44 */ mul.s  $f4, $f8, $f10
/* 0D48 */ jalr   $t9
/* 0D4C */ swc1   $f4, 0x6C($sp)
/* 0D50 */ lw     $gp, 0x18($sp)
/* 0D54 */ mtc1   $v0, $f16
/* 0D58 */ addiu  $a0, $zero, -0x78
/* 0D5C */ lw     $at, GOT_ro($gp)
/* 0D60 */ cvt.s.w $f18, $f16
/* 0D64 */ lw     $t9, GOT_func_800155C4($gp)
/* 0D68 */ lwc1   $f6, %lo(ro_F4)($at)
/* 0D6C */ addiu  $a1, $zero, 0x78
/* 0D70 */ mul.s  $f8, $f18, $f6
/* 0D74 */ jalr   $t9
/* 0D78 */ swc1   $f8, 0x70($sp)
/* 0D7C */ mtc1   $v0, $f10
/* 0D80 */ lw     $gp, 0x18($sp)
/* 0D84 */ addiu  $a0, $zero, -0x1
/* 0D88 */ cvt.s.w $f4, $f10
/* 0D8C */ lw     $t9, GOT_func_800155C4($gp)
/* 0D90 */ addiu  $a1, $zero, 0x1
/* 0D94 */ jalr   $t9
/* 0D98 */ swc1   $f4, 0x74($sp)
/* 0D9C */ sll    $t5, $v0, 2
/* 0DA0 */ subu   $t5, $t5, $v0
/* 0DA4 */ sll    $t5, $t5, 2
/* 0DA8 */ mtc1   $t5, $f16
/* 0DAC */ lw     $gp, 0x18($sp)
/* 0DB0 */ addiu  $a0, $zero, -0x46
/* 0DB4 */ cvt.s.w $f18, $f16
/* 0DB8 */ lw     $t9, GOT_func_800155C4($gp)
/* 0DBC */ addiu  $a1, $zero, 0x46
/* 0DC0 */ jalr   $t9
/* 0DC4 */ swc1   $f18, 0x78($sp)
/* 0DC8 */ lw     $gp, 0x18($sp)
/* 0DCC */ mtc1   $v0, $f6
/* 0DD0 */ addiu  $t6, $zero, 0xC8
/* 0DD4 */ lw     $at, GOT_ro($gp)
/* 0DD8 */ cvt.s.w $f8, $f6
/* 0DDC */ lui    $v1, 0xA10
/* 0DE0 */ lwc1   $f10, %lo(ro_F8)($at)
/* 0DE4 */ addiu  $t7, $zero, 0x62
/* 0DE8 */ ori    $t8, $zero, 0xFF00
/* 0DEC */ ori    $t9, $zero, 0xFF00
/* 0DF0 */ ori    $t0, $zero, 0xFF00
/* 0DF4 */ ori    $t1, $zero, 0x8000
/* 0DF8 */ addiu  $t2, $zero, 0x20
/* 0DFC */ swc1   $f8, 0x7C($sp)
/* 0E00 */ sw     $t6, 0x4C($sp)
/* 0E04 */ ori    $v1, $v1, 0x100
/* 0E08 */ sh     $t7, 0x86($sp)
/* 0E0C */ sh     $t8, 0x9C($sp)
/* 0E10 */ sh     $t9, 0x9E($sp)
/* 0E14 */ sh     $zero, 0xA0($sp)
/* 0E18 */ sw     $t0, 0x90($sp)
/* 0E1C */ sw     $zero, 0x94($sp)
/* 0E20 */ sw     $t1, 0x98($sp)
/* 0E24 */ sw     $t2, 0x8C($sp)
/* 0E28 */ b      .L129C
/* 0E2C */ swc1   $f10, 0x80($sp)
.LE30:
/* 0E30 */ lw     $t9, GOT_func_800155C4($gp)
/* 0E34 */ addiu  $a0, $zero, -0x14
/* 0E38 */ addiu  $a1, $zero, 0x14
/* 0E3C */ jalr   $t9
/* 0E40 */ nop
/* 0E44 */ lw     $gp, 0x18($sp)
/* 0E48 */ mtc1   $v0, $f4
/* 0E4C */ addiu  $a0, $zero, -0x14
/* 0E50 */ lw     $at, GOT_ro($gp)
/* 0E54 */ cvt.s.w $f16, $f4
/* 0E58 */ lw     $t9, GOT_func_800155C4($gp)
/* 0E5C */ lwc1   $f18, %lo(ro_FC)($at)
/* 0E60 */ addiu  $a1, $zero, 0x14
/* 0E64 */ mul.s  $f6, $f16, $f18
/* 0E68 */ jalr   $t9
/* 0E6C */ swc1   $f6, 0x68($sp)
/* 0E70 */ lw     $gp, 0x18($sp)
/* 0E74 */ mtc1   $v0, $f8
/* 0E78 */ addiu  $t3, $zero, 0x46
/* 0E7C */ lw     $at, GOT_ro($gp)
/* 0E80 */ cvt.s.w $f10, $f8
/* 0E84 */ lui    $v1, 0xA10
/* 0E88 */ lwc1   $f4, %lo(ro_100)($at)
/* 0E8C */ lw     $at, GOT_ro($gp)
/* 0E90 */ addiu  $t4, $zero, 0x5F
/* 0E94 */ sw     $t3, 0x4C($sp)
/* 0E98 */ mul.s  $f16, $f10, $f4
/* 0E9C */ lwc1   $f18, %lo(ro_104)($at)
/* 0EA0 */ ori    $v1, $v1, 0x200
/* 0EA4 */ sh     $t4, 0x86($sp)
/* 0EA8 */ swc1   $f18, 0x80($sp)
/* 0EAC */ b      .L129C
/* 0EB0 */ swc1   $f16, 0x70($sp)
.LEB4:
/* 0EB4 */ lw     $t9, GOT_func_800155C4($gp)
/* 0EB8 */ addiu  $a0, $zero, -0x14
/* 0EBC */ addiu  $a1, $zero, 0x14
/* 0EC0 */ jalr   $t9
/* 0EC4 */ nop
/* 0EC8 */ lw     $gp, 0x18($sp)
/* 0ECC */ mtc1   $v0, $f6
/* 0ED0 */ addiu  $a0, $zero, -0x14
/* 0ED4 */ lw     $at, GOT_ro($gp)
/* 0ED8 */ cvt.s.w $f8, $f6
/* 0EDC */ lw     $t9, GOT_func_800155C4($gp)
/* 0EE0 */ lwc1   $f10, %lo(ro_108)($at)
/* 0EE4 */ addiu  $a1, $zero, 0x14
/* 0EE8 */ mul.s  $f4, $f8, $f10
/* 0EEC */ jalr   $t9
/* 0EF0 */ swc1   $f4, 0x68($sp)
/* 0EF4 */ lw     $gp, 0x18($sp)
/* 0EF8 */ mtc1   $v0, $f16
/* 0EFC */ addiu  $a0, $zero, -0x190
/* 0F00 */ lw     $at, GOT_ro($gp)
/* 0F04 */ cvt.s.w $f18, $f16
/* 0F08 */ lw     $t9, GOT_func_800155C4($gp)
/* 0F0C */ lwc1   $f6, %lo(ro_10C)($at)
/* 0F10 */ addiu  $a1, $zero, 0x190
/* 0F14 */ mul.s  $f8, $f18, $f6
/* 0F18 */ jalr   $t9
/* 0F1C */ swc1   $f8, 0x70($sp)
/* 0F20 */ mtc1   $v0, $f10
/* 0F24 */ lw     $gp, 0x18($sp)
/* 0F28 */ addiu  $a0, $zero, -0x190
/* 0F2C */ cvt.s.w $f4, $f10
/* 0F30 */ lw     $t9, GOT_func_800155C4($gp)
/* 0F34 */ addiu  $a1, $zero, 0x190
/* 0F38 */ jalr   $t9
/* 0F3C */ swc1   $f4, 0x74($sp)
/* 0F40 */ lw     $gp, 0x18($sp)
/* 0F44 */ mtc1   $v0, $f16
/* 0F48 */ addiu  $t5, $zero, 0x258
/* 0F4C */ lw     $at, GOT_ro($gp)
/* 0F50 */ cvt.s.w $f18, $f16
/* 0F54 */ addiu  $t6, $zero, 0x7F
/* 0F58 */ lwc1   $f6, %lo(ro_110)($at)
/* 0F5C */ lui    $v1, 0xA10
/* 0F60 */ addiu  $t7, $zero, 0x62
/* 0F64 */ sw     $t5, 0x4C($sp)
/* 0F68 */ swc1   $f18, 0x7C($sp)
/* 0F6C */ sb     $t6, 0xA4($sp)
/* 0F70 */ ori    $v1, $v1, 0x100
/* 0F74 */ sh     $t7, 0x86($sp)
/* 0F78 */ b      .L129C
/* 0F7C */ swc1   $f6, 0x80($sp)
.LF80:
/* 0F80 */ lw     $at, GOT_ro($gp)
/* 0F84 */ lw     $t9, GOT_func_800155C4($gp)
/* 0F88 */ addiu  $a0, $zero, 0x64
/* 0F8C */ lwc1   $f8, %lo(ro_114)($at)
/* 0F90 */ addiu  $a1, $zero, 0x12C
/* 0F94 */ jalr   $t9
/* 0F98 */ swc1   $f8, 0x80($sp)
/* 0F9C */ addiu  $t8, $zero, 0xB4
/* 0FA0 */ lui    $v1, 0x8018
/* 0FA4 */ addiu  $t9, $zero, 0x62
/* 0FA8 */ lw     $gp, 0x18($sp)
/* 0FAC */ sw     $v0, 0x4C($sp)
/* 0FB0 */ sb     $t8, 0xA4($sp)
/* 0FB4 */ ori    $v1, $v1, 0x208
/* 0FB8 */ b      .L129C
/* 0FBC */ sh     $t9, 0x86($sp)
.LFC0:
/* 0FC0 */ bnez   $a2, .LFF4
/* 0FC4 */ nop
/* 0FC8 */ lw     $v0, GOT_bss($gp)
/* 0FCC */ lui    $at, 0x3F80
/* 0FD0 */ mtc1   $at, $f10
/* 0FD4 */ addiu  $v0, $v0, %lo(bss_0)
/* 0FD8 */ swc1   $f0, 0xC($v0)
/* 0FDC */ swc1   $f0, 0x10($v0)
/* 0FE0 */ swc1   $f0, 0x14($v0)
/* 0FE4 */ sh     $zero, 0x0($v0)
/* 0FE8 */ sh     $zero, 0x2($v0)
/* 0FEC */ sh     $zero, 0x4($v0)
/* 0FF0 */ swc1   $f10, 0x8($v0)
.LFF4:
/* 0FF4 */ lw     $t9, GOT_func_800155C4($gp)
/* 0FF8 */ addiu  $a0, $zero, -0x14
/* 0FFC */ addiu  $a1, $zero, 0x14
/* 1000 */ jalr   $t9
/* 1004 */ nop
/* 1008 */ lw     $gp, 0x18($sp)
/* 100C */ mtc1   $v0, $f4
/* 1010 */ addiu  $a0, $zero, -0x14
/* 1014 */ lw     $at, GOT_ro($gp)
/* 1018 */ cvt.s.w $f16, $f4
/* 101C */ lw     $t9, GOT_func_800155C4($gp)
/* 1020 */ lwc1   $f18, %lo(ro_118)($at)
/* 1024 */ addiu  $a1, $zero, 0x14
/* 1028 */ mul.s  $f6, $f16, $f18
/* 102C */ jalr   $t9
/* 1030 */ swc1   $f6, 0x68($sp)
/* 1034 */ lw     $gp, 0x18($sp)
/* 1038 */ mtc1   $v0, $f8
/* 103C */ addiu  $a0, $zero, 0xA
/* 1040 */ lw     $at, GOT_ro($gp)
/* 1044 */ cvt.s.w $f10, $f8
/* 1048 */ lw     $t9, GOT_func_800155C4($gp)
/* 104C */ lwc1   $f4, %lo(ro_11C)($at)
/* 1050 */ addiu  $a1, $zero, 0x1E
/* 1054 */ mul.s  $f16, $f10, $f4
/* 1058 */ jalr   $t9
/* 105C */ swc1   $f16, 0x6C($sp)
/* 1060 */ mtc1   $v0, $f18
/* 1064 */ lui    $at, 0xBF00
/* 1068 */ mtc1   $at, $f8
/* 106C */ cvt.s.w $f6, $f18
/* 1070 */ mtc1   $zero, $f0
/* 1074 */ lui    $at, 0x3F80
/* 1078 */ mtc1   $at, $f4
/* 107C */ lw     $v1, 0xA8($sp)
/* 1080 */ swc1   $f0, 0x38($sp)
/* 1084 */ mul.s  $f10, $f6, $f8
/* 1088 */ swc1   $f0, 0x3C($sp)
/* 108C */ swc1   $f0, 0x40($sp)
/* 1090 */ swc1   $f4, 0x34($sp)
/* 1094 */ lw     $gp, 0x18($sp)
/* 1098 */ addiu  $a0, $sp, 0x2C
/* 109C */ addiu  $a1, $sp, 0x68
/* 10A0 */ swc1   $f10, 0x70($sp)
/* 10A4 */ lh     $t0, 0x4($v1)
/* 10A8 */ lw     $t9, GOT_func_80015DAC($gp)
/* 10AC */ sh     $t0, 0x30($sp)
/* 10B0 */ lh     $t1, 0x2($v1)
/* 10B4 */ sh     $t1, 0x2E($sp)
/* 10B8 */ lh     $t2, 0x0($v1)
/* 10BC */ jalr   $t9
/* 10C0 */ sh     $t2, 0x2C($sp)
/* 10C4 */ lw     $gp, 0x18($sp)
/* 10C8 */ lui    $t3, 0x20
/* 10CC */ addiu  $t4, $zero, 0xFF
/* 10D0 */ lw     $at, GOT_ro($gp)
/* 10D4 */ addiu  $t5, $zero, 0x32
/* 10D8 */ addiu  $t6, $zero, 0x151
/* 10DC */ lwc1   $f16, %lo(ro_120)($at)
/* 10E0 */ lui    $v1, 0x300
/* 10E4 */ sw     $t3, 0x8C($sp)
/* 10E8 */ sb     $t4, 0xA4($sp)
/* 10EC */ sw     $t5, 0x4C($sp)
/* 10F0 */ sh     $t6, 0x86($sp)
/* 10F4 */ b      .L129C
/* 10F8 */ swc1   $f16, 0x80($sp)
.L10FC:
/* 10FC */ lw     $at, GOT_ro($gp)
/* 1100 */ lw     $t1, 0xA8($sp)
/* 1104 */ addiu  $t7, $zero, 0x40
/* 1108 */ lwc1   $f18, %lo(ro_124)($at)
/* 110C */ lui    $at, 0x3F80
/* 1110 */ mtc1   $at, $f6
/* 1114 */ addiu  $t8, $zero, 0x1
/* 1118 */ lui    $t9, 0x600
/* 111C */ addiu  $t0, $zero, 0x45B
/* 1120 */ sb     $t7, 0xA4($sp)
/* 1124 */ sw     $t8, 0x4C($sp)
/* 1128 */ sw     $t9, 0x88($sp)
/* 112C */ sh     $t0, 0x86($sp)
/* 1130 */ swc1   $f0, 0x5C($sp)
/* 1134 */ swc1   $f0, 0x60($sp)
/* 1138 */ swc1   $f0, 0x64($sp)
/* 113C */ swc1   $f18, 0x80($sp)
/* 1140 */ swc1   $f6, 0x58($sp)
/* 1144 */ lh     $t2, 0x4($t1)
/* 1148 */ lui    $v1, 0x600
/* 114C */ sh     $t2, 0x54($sp)
/* 1150 */ lh     $t3, 0x2($t1)
/* 1154 */ sh     $t3, 0x52($sp)
/* 1158 */ lh     $t4, 0x0($t1)
/* 115C */ b      .L129C
/* 1160 */ sh     $t4, 0x50($sp)
.L1164:
/* 1164 */ lw     $at, GOT_ro($gp)
/* 1168 */ lw     $t9, 0xA8($sp)
/* 116C */ addiu  $t5, $zero, 0x40
/* 1170 */ lwc1   $f8, %lo(ro_128)($at)
/* 1174 */ lui    $at, 0x3F80
/* 1178 */ mtc1   $at, $f10
/* 117C */ addiu  $t6, $zero, 0x1
/* 1180 */ lui    $t7, 0x600
/* 1184 */ addiu  $t8, $zero, 0x45B
/* 1188 */ sb     $t5, 0xA4($sp)
/* 118C */ sw     $t6, 0x4C($sp)
/* 1190 */ sw     $t7, 0x88($sp)
/* 1194 */ sh     $t8, 0x86($sp)
/* 1198 */ swc1   $f0, 0x5C($sp)
/* 119C */ swc1   $f0, 0x60($sp)
/* 11A0 */ swc1   $f0, 0x64($sp)
/* 11A4 */ swc1   $f8, 0x80($sp)
/* 11A8 */ swc1   $f10, 0x58($sp)
/* 11AC */ lh     $t0, 0x4($t9)
/* 11B0 */ lui    $v1, 0x600
/* 11B4 */ sh     $t0, 0x54($sp)
/* 11B8 */ lh     $t2, 0x2($t9)
/* 11BC */ sh     $t2, 0x52($sp)
/* 11C0 */ lh     $t3, 0x0($t9)
/* 11C4 */ b      .L129C
/* 11C8 */ sh     $t3, 0x50($sp)
.L11CC:
/* 11CC */ lw     $t9, GOT_func_800155C4($gp)
/* 11D0 */ addiu  $a0, $zero, -0xA
/* 11D4 */ addiu  $a1, $zero, 0xA
/* 11D8 */ jalr   $t9
/* 11DC */ nop
/* 11E0 */ lw     $gp, 0x18($sp)
/* 11E4 */ mtc1   $v0, $f4
/* 11E8 */ addiu  $a0, $zero, -0xA
/* 11EC */ lw     $at, GOT_ro($gp)
/* 11F0 */ cvt.s.w $f16, $f4
/* 11F4 */ lw     $t9, GOT_func_800155C4($gp)
/* 11F8 */ lwc1   $f18, %lo(ro_12C)($at)
/* 11FC */ addiu  $a1, $zero, 0xA
/* 1200 */ mul.s  $f6, $f16, $f18
/* 1204 */ jalr   $t9
/* 1208 */ swc1   $f6, 0x74($sp)
/* 120C */ lw     $gp, 0x18($sp)
/* 1210 */ mtc1   $v0, $f8
/* 1214 */ addiu  $a0, $zero, -0xA
/* 1218 */ lw     $at, GOT_ro($gp)
/* 121C */ cvt.s.w $f10, $f8
/* 1220 */ lw     $t9, GOT_func_800155C4($gp)
/* 1224 */ lwc1   $f4, %lo(ro_130)($at)
/* 1228 */ addiu  $a1, $zero, 0xA
/* 122C */ mul.s  $f16, $f10, $f4
/* 1230 */ jalr   $t9
/* 1234 */ swc1   $f16, 0x78($sp)
/* 1238 */ lw     $gp, 0x18($sp)
/* 123C */ mtc1   $v0, $f18
/* 1240 */ addiu  $a0, $zero, 0x4B
/* 1244 */ lw     $at, GOT_ro($gp)
/* 1248 */ cvt.s.w $f6, $f18
/* 124C */ lw     $t9, GOT_func_800155C4($gp)
/* 1250 */ lwc1   $f8, %lo(ro_134)($at)
/* 1254 */ lw     $at, GOT_ro($gp)
/* 1258 */ addiu  $a1, $zero, 0x64
/* 125C */ mul.s  $f10, $f6, $f8
/* 1260 */ lwc1   $f4, %lo(ro_138)($at)
/* 1264 */ swc1   $f4, 0x80($sp)
/* 1268 */ jalr   $t9
/* 126C */ swc1   $f10, 0x7C($sp)
/* 1270 */ addiu  $t1, $zero, 0x7F
/* 1274 */ lui    $v1, 0x108
/* 1278 */ addiu  $t4, $zero, 0x151
/* 127C */ lw     $gp, 0x18($sp)
/* 1280 */ sw     $v0, 0x4C($sp)
/* 1284 */ sb     $t1, 0xA4($sp)
/* 1288 */ ori    $v1, $v1, 0x200
/* 128C */ b      .L129C
/* 1290 */ sh     $t4, 0x86($sp)
.L1294:
/* 1294 */ b      .L1364
/* 1298 */ addiu  $v0, $zero, -0x1
.L129C:
/* 129C */ lw     $t5, 0xB4($sp)
/* 12A0 */ or     $v1, $v1, $t5
/* 12A4 */ andi   $v0, $v1, 0x1
/* 12A8 */ beqz   $v0, .L12C8
/* 12AC */ sw     $v1, 0x88($sp)
/* 12B0 */ andi   $t6, $v1, 0x2
/* 12B4 */ beqz   $t6, .L12C8
/* 12B8 */ sw     $v1, 0x88($sp)
/* 12BC */ xori   $t7, $v1, 0x2
/* 12C0 */ andi   $v0, $t7, 0x1
/* 12C4 */ sw     $t7, 0x88($sp)
.L12C8:
/* 12C8 */ beqz   $v0, .L1340
/* 12CC */ lw     $t8, 0x24($sp)
/* 12D0 */ beqz   $t8, .L130C
/* 12D4 */ lw     $t0, 0x44($sp)
/* 12D8 */ lwc1   $f16, 0x74($sp)
/* 12DC */ lwc1   $f18, 0x5C($sp)
/* 12E0 */ lwc1   $f8, 0x78($sp)
/* 12E4 */ lwc1   $f10, 0x60($sp)
/* 12E8 */ add.s  $f6, $f16, $f18
/* 12EC */ lwc1   $f18, 0x64($sp)
/* 12F0 */ lwc1   $f16, 0x7C($sp)
/* 12F4 */ add.s  $f4, $f8, $f10
/* 12F8 */ swc1   $f6, 0x74($sp)
/* 12FC */ add.s  $f6, $f16, $f18
/* 1300 */ swc1   $f4, 0x78($sp)
/* 1304 */ b      .L1340
/* 1308 */ swc1   $f6, 0x7C($sp)
.L130C:
/* 130C */ beqz   $t0, .L1340
/* 1310 */ lwc1   $f8, 0x74($sp)
/* 1314 */ lwc1   $f10, 0x18($t0)
/* 1318 */ lwc1   $f16, 0x78($sp)
/* 131C */ add.s  $f4, $f8, $f10
/* 1320 */ lwc1   $f8, 0x7C($sp)
/* 1324 */ swc1   $f4, 0x74($sp)
/* 1328 */ lwc1   $f18, 0x1C($t0)
/* 132C */ add.s  $f6, $f16, $f18
/* 1330 */ swc1   $f6, 0x78($sp)
/* 1334 */ lwc1   $f10, 0x20($t0)
/* 1338 */ add.s  $f4, $f8, $f10
/* 133C */ swc1   $f4, 0x7C($sp)
.L1340:
/* 1340 */ lw     $t2, GOT_D_8008C9B4($gp)
/* 1344 */ addiu  $a0, $sp, 0x44
/* 1348 */ addiu  $a1, $zero, -0x1
/* 134C */ lw     $t2, 0x0($t2)
/* 1350 */ lw     $t9, 0x0($t2)
/* 1354 */ lw     $t9, 0x8($t9)  # D_8008C9B4[1]
/* 1358 */ jalr   $t9
/* 135C */ nop
/* 1360 */ lw     $gp, 0x18($sp)
.L1364:
/* 1364 */ lw     $ra, 0x1C($sp)
/* 1368 */ addiu  $sp, $sp, 0xA8
/* 136C */ jr     $ra
/* 1370 */ nop
/* 1374 */ nop
/* 1378 */ nop
/* 137C */ nop

dll_rodata
jtbl_0:
    .gpword .L16C
    .gpword .L1E0
    .gpword .L2C0
    .gpword .L324
    .gpword .L34C
    .gpword .L4D8
    .gpword .L58C
    .gpword .L5E0
    .gpword .L6DC
    .gpword .L73C
    .gpword .L784
    .gpword .L8C0
    .gpword .L918
    .gpword .L9A0
    .gpword .LA68
    .gpword .LBF4
    .gpword .LCA4
    .gpword .LCE4
    .gpword .LE30
    .gpword .LEB4
    .gpword .LF80
    .gpword .LFC0
    .gpword .L10FC
    .gpword .L1164
    .gpword .L11CC
ro_64:
    .word 0x399D4952  # 0.0003f
ro_68:
    .word 0x3CA3D70A  # 0.02f
ro_6C:
    .word 0x3C23D70A  # 0.01f
ro_70:
    .word 0x3CA3D70A  # 0.02f
ro_74:
    .word 0x3B449BA6  # 0.003f
ro_78:
    .word 0x3E4CCCCD  # 0.2f
ro_7C:
    .word 0x3E23D70A  # 0.16f
ro_80:
    .word 0x3C23D70A  # 0.01f
ro_84:
    .word 0x3C23D70A  # 0.01f
ro_88:
    .word 0x3C23D70A  # 0.01f
ro_8C:
    .word 0x3C03126F  # 0.008f
ro_90:
    .word 0x3C03126F  # 0.008f
ro_94:
    .word 0x3CF5C28F  # 0.03f
ro_98:
    .word 0x3CCCCCCD  # 0.025f
ro_9C:
    .word 0x3C23D70A  # 0.01f
ro_A0:
    .word 0x3C23D70A  # 0.01f
ro_A4:
    .word 0x3C23D70A  # 0.01f
ro_A8:
    .word 0x3B656042  # 0.0035f
ro_AC:
    .word 0x3C75C28F  # 0.015f
ro_B0:
    .word 0x3CCCCCCD  # 0.025f
ro_B4:
    .word 0x3CCCCCCD  # 0.025f
ro_B8:
    .word 0x3CCCCCCD  # 0.025f
ro_BC:
    .word 0x3C23D70A  # 0.01f
ro_C0:
    .word 0x3DA3D70A  # 0.08f
ro_C4:
    .word 0x3951B717  # 0.0002f
ro_C8:
    .word 0x3CCCCCCD  # 0.025f
ro_CC:
    .word 0x3C03126F  # 0.008f
ro_D0:
    .word 0x3C23D70A  # 0.01f
ro_D4:
    .word 0x3CF5C28F  # 0.03f
ro_D8:
    .word 0x3C23D70A  # 0.01f
ro_DC:
    .word 0x3A03126F  # 0.0005f
ro_E0:
    .word 0x3B81450F  # 0.003945f
ro_E4:
    .word 0x3B102DE0  # 0.0022f
ro_E8:
    .word 0x3912CCF7  # 0.00014f
ro_EC:
    .word 0x3C23D70A  # 0.01f
ro_F0:
    .word 0x3C23D70A  # 0.01f
ro_F4:
    .word 0x3C23D70A  # 0.01f
ro_F8:
    .word 0x3CA3D70A  # 0.02f
ro_FC:
    .word 0x3C23D70A  # 0.01f
ro_100:
    .word 0x3C23D70A  # 0.01f
ro_104:
    .word 0x3B83126F  # 0.004f
ro_108:
    .word 0x3C23D70A  # 0.01f
ro_10C:
    .word 0x3C23D70A  # 0.01f
ro_110:
    .word 0x3DCCCCCD  # 0.1f
ro_114:
    .word 0x3DCCCCCD  # 0.1f
ro_118:
    .word 0x3C23D70A  # 0.01f
ro_11C:
    .word 0x3C23D70A  # 0.01f
ro_120:
    .word 0x3C23D70A  # 0.01f
ro_124:
    .word 0x3D4CCCCD  # 0.05f
ro_128:
    .word 0x3D8F5C29  # 0.07f
ro_12C:
    .word 0x3F666666  # 0.9f
ro_130:
    .word 0x3F666666  # 0.9f
ro_134:
    .word 0x3F666666  # 0.9f
ro_138:
    .word 0x3BA3D70A  # 0.005f
    .word 0x00000000

dll_bss
bss_0: .space 0x20
