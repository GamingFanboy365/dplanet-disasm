# DLL 43 (id 0x2B): unk
# text 0x1DF0, rodata 0x1F0, data 0x60, bss 0x20
.include "dll.inc"

dll_header 3, 1, 1
dll_ctor   dll43_ctor
dll_dtor   dll43_dtor
dll_export dll43_func_18  # 0
dll_export dll43_func_194  # 1
dll_export dll43_func_20  # 2
dll_header_end

dll_got
got_import D_8008C958, 0x10
got_import D_8008C950, 0x14
got_import func_80016110, 0x18
got_import func_800155C4, 0x1C
got_import D_8008C9B4, 0x20
dll_gp_relocs
    .word dll43_func_20
    .word dll43_func_194
dll_data_relocs
dll_got_end

dll_text

glabel dll43_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel dll43_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel dll43_func_18
/* 0018 */ jr     $ra
/* 001C */ nop

# export 2
glabel dll43_func_20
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
glabel dll43_func_194
/* 0194 */ lui    $gp, 0x0
/* 0198 */ ori    $gp, $gp, 0x0
/* 019C */ nop
/* 01A0 */ addiu  $sp, $sp, -0xA8
/* 01A4 */ lw     $v0, GOT_data($gp)
/* 01A8 */ lui    $at, 0x3F80
/* 01AC */ mtc1   $at, $f2
/* 01B0 */ sw     $ra, 0x1C($sp)
/* 01B4 */ sw     $gp, 0x18($sp)
/* 01B8 */ sw     $a1, 0xAC($sp)
/* 01BC */ sw     $a3, 0xB4($sp)
/* 01C0 */ addiu  $v0, $v0, %lo(data_40)
/* 01C4 */ lw     $at, GOT_ro($gp)
/* 01C8 */ lwc1   $f4, 0x0($v0)
/* 01CC */ lwc1   $f6, %lo(ro_C)($at)
/* 01D0 */ add.s  $f8, $f4, $f6
/* 01D4 */ swc1   $f8, 0x0($v0)
/* 01D8 */ lwc1   $f10, 0x0($v0)
/* 01DC */ c.lt.s $f2, $f10
/* 01E0 */ nop
/* 01E4 */ bc1f   .L1F8
/* 01E8 */ nop
/* 01EC */ lw     $at, GOT_ro($gp)
/* 01F0 */ lwc1   $f16, %lo(ro_10)($at)
/* 01F4 */ swc1   $f16, 0x0($v0)
.L1F8:
/* 01F8 */ lw     $v0, GOT_data($gp)
/* 01FC */ lw     $at, GOT_ro($gp)
/* 0200 */ addiu  $v0, $v0, %lo(data_44)
/* 0204 */ lwc1   $f18, 0x0($v0)
/* 0208 */ lwc1   $f4, %lo(ro_14)($at)
/* 020C */ add.s  $f6, $f18, $f4
/* 0210 */ swc1   $f6, 0x0($v0)
/* 0214 */ lwc1   $f8, 0x0($v0)
/* 0218 */ c.lt.s $f2, $f8
/* 021C */ nop
/* 0220 */ bc1f   .L234
/* 0224 */ nop
/* 0228 */ lw     $at, GOT_ro($gp)
/* 022C */ lwc1   $f10, %lo(ro_18)($at)
/* 0230 */ swc1   $f10, 0x0($v0)
.L234:
/* 0234 */ bnez   $a0, .L244
/* 0238 */ lw     $t6, 0xB4($sp)
/* 023C */ b      .L1DD4
/* 0240 */ addiu  $v0, $zero, -0x1
.L244:
/* 0244 */ lui    $at, 0x20
/* 0248 */ and    $t7, $t6, $at
/* 024C */ beqz   $t7, .L2A4
/* 0250 */ sw     $t7, 0x24($sp)
/* 0254 */ bnel   $a2, $zero, .L268
/* 0258 */ lwc1   $f16, 0xC($a2)
/* 025C */ b      .L1DD4
/* 0260 */ addiu  $v0, $zero, -0x1
/* 0264 */ lwc1   $f16, 0xC($a2)
.L268:
/* 0268 */ lb     $t3, 0xBB($sp)
/* 026C */ swc1   $f16, 0x5C($sp)
/* 0270 */ lwc1   $f18, 0x10($a2)
/* 0274 */ swc1   $f18, 0x60($sp)
/* 0278 */ lwc1   $f4, 0x14($a2)
/* 027C */ swc1   $f4, 0x64($sp)
/* 0280 */ lwc1   $f6, 0x8($a2)
/* 0284 */ swc1   $f6, 0x58($sp)
/* 0288 */ lh     $t8, 0x4($a2)
/* 028C */ sh     $t8, 0x54($sp)
/* 0290 */ lh     $t9, 0x2($a2)
/* 0294 */ sh     $t9, 0x52($sp)
/* 0298 */ lh     $t2, 0x0($a2)
/* 029C */ sb     $t3, 0xA6($sp)
/* 02A0 */ sh     $t2, 0x50($sp)
.L2A4:
/* 02A4 */ mtc1   $zero, $f0
/* 02A8 */ lw     $t4, 0xAC($sp)
/* 02AC */ addiu  $t5, $zero, -0x1
/* 02B0 */ addiu  $t6, $zero, 0xFF
/* 02B4 */ ori    $t1, $zero, 0xFFFF
/* 02B8 */ ori    $t0, $zero, 0xFFFF
/* 02BC */ ori    $a1, $zero, 0xFFFF
/* 02C0 */ ori    $t7, $zero, 0xFFFF
/* 02C4 */ ori    $t8, $zero, 0xFFFF
/* 02C8 */ ori    $t9, $zero, 0xFFFF
/* 02CC */ or     $a3, $zero, $zero
/* 02D0 */ sw     $zero, 0x8C($sp)
/* 02D4 */ sw     $a0, 0x44($sp)
/* 02D8 */ sw     $zero, 0x4C($sp)
/* 02DC */ sw     $t5, 0x48($sp)
/* 02E0 */ sb     $t6, 0xA4($sp)
/* 02E4 */ sb     $zero, 0xA5($sp)
/* 02E8 */ sh     $zero, 0x86($sp)
/* 02EC */ sw     $t7, 0x90($sp)
/* 02F0 */ sw     $t8, 0x94($sp)
/* 02F4 */ sw     $t9, 0x98($sp)
/* 02F8 */ sh     $zero, 0x84($sp)
/* 02FC */ sh     $a1, 0xA0($sp)
/* 0300 */ sh     $t0, 0x9E($sp)
/* 0304 */ sh     $t1, 0x9C($sp)
/* 0308 */ sb     $t4, 0xA2($sp)
/* 030C */ swc1   $f0, 0x74($sp)
/* 0310 */ swc1   $f0, 0x78($sp)
/* 0314 */ swc1   $f0, 0x7C($sp)
/* 0318 */ swc1   $f0, 0x68($sp)
/* 031C */ swc1   $f0, 0x6C($sp)
/* 0320 */ swc1   $f0, 0x70($sp)
/* 0324 */ bnez   $a2, .L350
/* 0328 */ swc1   $f0, 0x80($sp)
/* 032C */ lw     $v0, GOT_bss($gp)
/* 0330 */ addiu  $a2, $v0, %lo(bss_0)
/* 0334 */ swc1   $f0, 0xC($a2)
/* 0338 */ swc1   $f0, 0x10($a2)
/* 033C */ swc1   $f0, 0x14($a2)
/* 0340 */ swc1   $f2, 0x8($a2)
/* 0344 */ sh     $zero, 0x0($a2)
/* 0348 */ sh     $zero, 0x2($a2)
/* 034C */ sh     $zero, 0x4($a2)
.L350:
/* 0350 */ lw     $t2, 0xAC($sp)
/* 0354 */ sw     $a3, 0x88($sp)
/* 0358 */ addiu  $t3, $t2, -0x32A
/* 035C */ sltiu  $at, $t3, 0x25
/* 0360 */ beqz   $at, .L1D04
/* 0364 */ nop
/* 0368 */ lw     $at, GOT_ro($gp)
/* 036C */ sll    $t3, $t3, 2
/* 0370 */ addu   $at, $at, $t3
/* 0374 */ lw     $t3, %lo(jtbl_1C)($at)
/* 0378 */ addu   $t3, $t3, $gp
/* 037C */ jr     $t3
/* 0380 */ nop
.L384:
/* 0384 */ lui    $at, 0x4248
/* 0388 */ mtc1   $at, $f10
/* 038C */ lwc1   $f8, 0x8($a2)
/* 0390 */ lui    $at, 0x41A0
/* 0394 */ mtc1   $at, $f18
/* 0398 */ mul.s  $f16, $f8, $f10
/* 039C */ lw     $at, GOT_ro($gp)
/* 03A0 */ lui    $t6, 0x810
/* 03A4 */ ori    $a3, $t6, 0x200
/* 03A8 */ addiu  $t7, $zero, 0x57
/* 03AC */ sw     $a3, 0x88($sp)
/* 03B0 */ sh     $t7, 0x86($sp)
/* 03B4 */ add.s  $f4, $f16, $f18
/* 03B8 */ lwc1   $f16, %lo(ro_B0)($at)
/* 03BC */ addiu  $t9, $zero, 0xFF
/* 03C0 */ trunc.w.s $f6, $f4
/* 03C4 */ mfc1   $t5, $f6
/* 03C8 */ nop
/* 03CC */ mtc1   $t5, $f8
/* 03D0 */ sw     $t5, 0x4C($sp)
/* 03D4 */ cvt.s.w $f10, $f8
/* 03D8 */ mul.s  $f18, $f10, $f16
/* 03DC */ swc1   $f18, 0x80($sp)
/* 03E0 */ lwc1   $f4, 0xC($a2)
/* 03E4 */ swc1   $f4, 0x5C($sp)
/* 03E8 */ lwc1   $f6, 0x10($a2)
/* 03EC */ swc1   $f6, 0x60($sp)
/* 03F0 */ lwc1   $f8, 0x14($a2)
/* 03F4 */ swc1   $f2, 0x58($sp)
/* 03F8 */ sh     $zero, 0x54($sp)
/* 03FC */ sh     $zero, 0x52($sp)
/* 0400 */ swc1   $f8, 0x64($sp)
/* 0404 */ lh     $t8, 0x0($a2)
/* 0408 */ sb     $t9, 0xA4($sp)
/* 040C */ b      .L1D0C
/* 0410 */ sh     $t8, 0x50($sp)
.L414:
/* 0414 */ lw     $t9, GOT_func_800155C4($gp)
/* 0418 */ addiu  $a0, $zero, 0x96
/* 041C */ addiu  $a1, $zero, 0xC8
/* 0420 */ jalr   $t9
/* 0424 */ sw     $a2, 0xB0($sp)
/* 0428 */ mtc1   $v0, $f10
/* 042C */ lw     $a2, 0xB0($sp)
/* 0430 */ lui    $at, 0x3F80
/* 0434 */ cvt.s.w $f16, $f10
/* 0438 */ lwc1   $f18, 0x8($a2)
/* 043C */ mtc1   $at, $f2
/* 0440 */ lui    $at, 0x4248
/* 0444 */ mtc1   $at, $f6
/* 0448 */ lw     $gp, 0x18($sp)
/* 044C */ mul.s  $f4, $f16, $f18
/* 0450 */ lui    $t4, 0x810
/* 0454 */ lw     $at, GOT_ro($gp)
/* 0458 */ ori    $a3, $t4, 0x200
/* 045C */ addiu  $t5, $zero, 0x56
/* 0460 */ sw     $a3, 0x88($sp)
/* 0464 */ sh     $t5, 0x86($sp)
/* 0468 */ add.s  $f8, $f4, $f6
/* 046C */ lwc1   $f4, %lo(ro_B4)($at)
/* 0470 */ addiu  $t6, $zero, 0xFF
/* 0474 */ trunc.w.s $f10, $f8
/* 0478 */ mfc1   $t3, $f10
/* 047C */ nop
/* 0480 */ mtc1   $t3, $f16
/* 0484 */ sw     $t3, 0x4C($sp)
/* 0488 */ cvt.s.w $f18, $f16
/* 048C */ mul.s  $f6, $f18, $f4
/* 0490 */ swc1   $f6, 0x80($sp)
/* 0494 */ lwc1   $f8, 0xC($a2)
/* 0498 */ swc1   $f8, 0x5C($sp)
/* 049C */ lwc1   $f10, 0x10($a2)
/* 04A0 */ swc1   $f10, 0x60($sp)
/* 04A4 */ lwc1   $f16, 0x14($a2)
/* 04A8 */ sh     $zero, 0x54($sp)
/* 04AC */ sh     $zero, 0x52($sp)
/* 04B0 */ sh     $zero, 0x50($sp)
/* 04B4 */ sb     $t6, 0xA4($sp)
/* 04B8 */ swc1   $f2, 0x58($sp)
/* 04BC */ b      .L1D0C
/* 04C0 */ swc1   $f16, 0x64($sp)
.L4C4:
/* 04C4 */ lw     $t9, GOT_func_800155C4($gp)
/* 04C8 */ addiu  $a0, $zero, 0x2
/* 04CC */ addiu  $a1, $zero, 0x4
/* 04D0 */ jalr   $t9
/* 04D4 */ sw     $a2, 0xB0($sp)
/* 04D8 */ lw     $gp, 0x18($sp)
/* 04DC */ mtc1   $v0, $f18
/* 04E0 */ lui    $at, 0x3F80
/* 04E4 */ mtc1   $at, $f2
/* 04E8 */ cvt.s.w $f4, $f18
/* 04EC */ lw     $at, GOT_ro($gp)
/* 04F0 */ lw     $a2, 0xB0($sp)
/* 04F4 */ lui    $t8, 0x810
/* 04F8 */ lwc1   $f6, %lo(ro_B8)($at)
/* 04FC */ addiu  $t7, $zero, 0xC8
/* 0500 */ ori    $a3, $t8, 0x200
/* 0504 */ mul.s  $f8, $f4, $f6
/* 0508 */ addiu  $t9, $zero, 0x56
/* 050C */ sw     $t7, 0x4C($sp)
/* 0510 */ sw     $a3, 0x88($sp)
/* 0514 */ sh     $t9, 0x86($sp)
/* 0518 */ addiu  $t2, $zero, 0xFF
/* 051C */ swc1   $f8, 0x80($sp)
/* 0520 */ lwc1   $f10, 0xC($a2)
/* 0524 */ swc1   $f10, 0x5C($sp)
/* 0528 */ lwc1   $f16, 0x10($a2)
/* 052C */ swc1   $f16, 0x60($sp)
/* 0530 */ lwc1   $f18, 0x14($a2)
/* 0534 */ sh     $zero, 0x54($sp)
/* 0538 */ sh     $zero, 0x52($sp)
/* 053C */ sh     $zero, 0x50($sp)
/* 0540 */ sb     $t2, 0xA4($sp)
/* 0544 */ swc1   $f2, 0x58($sp)
/* 0548 */ b      .L1D0C
/* 054C */ swc1   $f18, 0x64($sp)
.L550:
/* 0550 */ lw     $at, GOT_ro($gp)
/* 0554 */ addiu  $t3, $zero, 0x32
/* 0558 */ lui    $a3, 0x18
/* 055C */ lwc1   $f4, %lo(ro_BC)($at)
/* 0560 */ lui    $t4, 0x100
/* 0564 */ addiu  $t5, $zero, 0x60
/* 0568 */ addiu  $t6, $zero, 0xFF
/* 056C */ sw     $t3, 0x4C($sp)
/* 0570 */ ori    $a3, $a3, 0x200
/* 0574 */ sw     $t4, 0x8C($sp)
/* 0578 */ sh     $t5, 0x86($sp)
/* 057C */ sb     $t6, 0xA4($sp)
/* 0580 */ b      .L1D0C
/* 0584 */ swc1   $f4, 0x80($sp)
.L588:
/* 0588 */ lw     $t9, GOT_func_800155C4($gp)
/* 058C */ addiu  $a0, $zero, -0x28
/* 0590 */ addiu  $a1, $zero, 0x28
/* 0594 */ jalr   $t9
/* 0598 */ nop
/* 059C */ lw     $gp, 0x18($sp)
/* 05A0 */ mtc1   $v0, $f6
/* 05A4 */ addiu  $a0, $zero, 0xA
/* 05A8 */ lw     $at, GOT_ro($gp)
/* 05AC */ cvt.s.w $f8, $f6
/* 05B0 */ lw     $t9, GOT_func_800155C4($gp)
/* 05B4 */ lwc1   $f10, %lo(ro_C0)($at)
/* 05B8 */ addiu  $a1, $zero, 0x50
/* 05BC */ mul.s  $f16, $f8, $f10
/* 05C0 */ jalr   $t9
/* 05C4 */ swc1   $f16, 0x68($sp)
/* 05C8 */ lw     $gp, 0x18($sp)
/* 05CC */ mtc1   $v0, $f18
/* 05D0 */ addiu  $a0, $zero, -0x28
/* 05D4 */ lw     $at, GOT_ro($gp)
/* 05D8 */ cvt.s.w $f4, $f18
/* 05DC */ lw     $t9, GOT_func_800155C4($gp)
/* 05E0 */ lwc1   $f6, %lo(ro_C4)($at)
/* 05E4 */ addiu  $a1, $zero, 0x28
/* 05E8 */ mul.s  $f8, $f4, $f6
/* 05EC */ jalr   $t9
/* 05F0 */ swc1   $f8, 0x6C($sp)
/* 05F4 */ lw     $gp, 0x18($sp)
/* 05F8 */ mtc1   $v0, $f10
/* 05FC */ addiu  $a0, $zero, 0x5
/* 0600 */ lw     $at, GOT_ro($gp)
/* 0604 */ cvt.s.w $f16, $f10
/* 0608 */ lw     $t9, GOT_func_800155C4($gp)
/* 060C */ lwc1   $f18, %lo(ro_C8)($at)
/* 0610 */ addiu  $a1, $zero, 0x19
/* 0614 */ mul.s  $f4, $f16, $f18
/* 0618 */ jalr   $t9
/* 061C */ swc1   $f4, 0x70($sp)
/* 0620 */ lw     $gp, 0x18($sp)
/* 0624 */ mtc1   $v0, $f6
/* 0628 */ addiu  $a0, $zero, 0x64
/* 062C */ lw     $at, GOT_ro($gp)
/* 0630 */ cvt.s.w $f8, $f6
/* 0634 */ lw     $t9, GOT_func_800155C4($gp)
/* 0638 */ lwc1   $f10, %lo(ro_CC)($at)
/* 063C */ addiu  $a1, $zero, 0x78
/* 0640 */ mul.s  $f16, $f8, $f10
/* 0644 */ jalr   $t9
/* 0648 */ swc1   $f16, 0x80($sp)
/* 064C */ lw     $gp, 0x18($sp)
/* 0650 */ sw     $v0, 0x4C($sp)
/* 0654 */ or     $a0, $zero, $zero
/* 0658 */ lw     $t9, GOT_func_800155C4($gp)
/* 065C */ ori    $a1, $zero, 0xFFFF
/* 0660 */ jalr   $t9
/* 0664 */ nop
/* 0668 */ lw     $gp, 0x18($sp)
/* 066C */ sh     $v0, 0x50($sp)
/* 0670 */ or     $a0, $zero, $zero
/* 0674 */ lw     $t9, GOT_func_800155C4($gp)
/* 0678 */ ori    $a1, $zero, 0xFFFF
/* 067C */ jalr   $t9
/* 0680 */ nop
/* 0684 */ lw     $gp, 0x18($sp)
/* 0688 */ sh     $v0, 0x52($sp)
/* 068C */ or     $a0, $zero, $zero
/* 0690 */ lw     $t9, GOT_func_800155C4($gp)
/* 0694 */ ori    $a1, $zero, 0xFFFF
/* 0698 */ jalr   $t9
/* 069C */ nop
/* 06A0 */ lw     $gp, 0x18($sp)
/* 06A4 */ sh     $v0, 0x50($sp)
/* 06A8 */ addiu  $a0, $zero, 0xE6
/* 06AC */ lw     $t9, GOT_func_800155C4($gp)
/* 06B0 */ addiu  $a1, $zero, 0x320
/* 06B4 */ jalr   $t9
/* 06B8 */ nop
/* 06BC */ mtc1   $v0, $f18
/* 06C0 */ lw     $gp, 0x18($sp)
/* 06C4 */ addiu  $a0, $zero, 0xE6
/* 06C8 */ cvt.s.w $f4, $f18
/* 06CC */ lw     $t9, GOT_func_800155C4($gp)
/* 06D0 */ addiu  $a1, $zero, 0x320
/* 06D4 */ jalr   $t9
/* 06D8 */ swc1   $f4, 0x5C($sp)
/* 06DC */ mtc1   $v0, $f6
/* 06E0 */ lw     $gp, 0x18($sp)
/* 06E4 */ addiu  $a0, $zero, 0xE6
/* 06E8 */ cvt.s.w $f8, $f6
/* 06EC */ lw     $t9, GOT_func_800155C4($gp)
/* 06F0 */ addiu  $a1, $zero, 0x320
/* 06F4 */ jalr   $t9
/* 06F8 */ swc1   $f8, 0x60($sp)
/* 06FC */ mtc1   $v0, $f10
/* 0700 */ lw     $gp, 0x18($sp)
/* 0704 */ lui    $t7, 0x100
/* 0708 */ cvt.s.w $f16, $f10
/* 070C */ lw     $t9, GOT_func_800155C4($gp)
/* 0710 */ lui    $a3, 0x8600
/* 0714 */ ori    $t7, $t7, 0x20
/* 0718 */ ori    $a3, $a3, 0x8
/* 071C */ sw     $t7, 0x8C($sp)
/* 0720 */ swc1   $f16, 0x64($sp)
/* 0724 */ sw     $a3, 0x88($sp)
/* 0728 */ ori    $a0, $zero, 0x8000
/* 072C */ jalr   $t9
/* 0730 */ ori    $a1, $zero, 0xFFFF
/* 0734 */ andi   $t8, $v0, 0xFFFF
/* 0738 */ ori    $t0, $zero, 0xFFFF
/* 073C */ ori    $a1, $zero, 0xFFFF
/* 0740 */ addiu  $t9, $zero, 0x3A3
/* 0744 */ sw     $t8, 0x90($sp)
/* 0748 */ lw     $gp, 0x18($sp)
/* 074C */ sw     $t0, 0x94($sp)
/* 0750 */ sw     $a1, 0x98($sp)
/* 0754 */ sh     $t9, 0x86($sp)
/* 0758 */ sh     $a1, 0xA0($sp)
/* 075C */ sh     $t0, 0x9E($sp)
/* 0760 */ sh     $v0, 0x9C($sp)
/* 0764 */ b      .L1D0C
/* 0768 */ lw     $a3, 0x88($sp)
.L76C:
/* 076C */ lwc1   $f18, 0xC($a2)
/* 0770 */ lw     $at, GOT_ro($gp)
/* 0774 */ lw     $v1, 0xBC($sp)
/* 0778 */ swc1   $f18, 0x74($sp)
/* 077C */ lwc1   $f4, 0x10($a2)
/* 0780 */ lwc1   $f2, %lo(ro_D0)($at)
/* 0784 */ lui    $t5, 0x8044
/* 0788 */ swc1   $f4, 0x78($sp)
/* 078C */ lwc1   $f6, 0x14($a2)
/* 0790 */ addiu  $t2, $zero, 0xA
/* 0794 */ addiu  $t3, $zero, 0x40
/* 0798 */ addiu  $t4, $zero, 0x10
/* 079C */ ori    $t5, $t5, 0x202
/* 07A0 */ addiu  $t6, $zero, 0x17C
/* 07A4 */ sw     $t2, 0x4C($sp)
/* 07A8 */ sb     $t3, 0xA4($sp)
/* 07AC */ sb     $t4, 0xA5($sp)
/* 07B0 */ sw     $t5, 0x88($sp)
/* 07B4 */ sh     $t6, 0x86($sp)
/* 07B8 */ swc1   $f2, 0x80($sp)
/* 07BC */ beqz   $v1, .L830
/* 07C0 */ swc1   $f6, 0x7C($sp)
/* 07C4 */ lwc1   $f0, 0x0($v1)
/* 07C8 */ lui    $at, 0x3FC0
/* 07CC */ mtc1   $at, $f10
/* 07D0 */ mul.s  $f8, $f2, $f0
/* 07D4 */ lui    $at, 0x3FE0
/* 07D8 */ c.lt.s $f10, $f0
/* 07DC */ lui    $a3, 0x8040
/* 07E0 */ mtc1   $at, $f16
/* 07E4 */ ori    $a3, $a3, 0x202
/* 07E8 */ bc1f   .L7F4
/* 07EC */ swc1   $f8, 0x80($sp)
/* 07F0 */ sw     $a3, 0x88($sp)
.L7F4:
/* 07F4 */ c.lt.s $f16, $f0
/* 07F8 */ lw     $a3, 0x88($sp)
/* 07FC */ addiu  $t8, $zero, 0x64
/* 0800 */ bc1f   .L80C
/* 0804 */ ori    $t7, $a3, 0x10
/* 0808 */ or     $a3, $t7, $zero
.L80C:
/* 080C */ lw     $at, GOT_ro($gp)
/* 0810 */ sw     $a3, 0x88($sp)
/* 0814 */ lwc1   $f18, %lo(ro_D4)($at)
/* 0818 */ c.lt.s $f18, $f0
/* 081C */ nop
/* 0820 */ bc1f   .L830
/* 0824 */ nop
/* 0828 */ sw     $t8, 0x4C($sp)
/* 082C */ sw     $a3, 0x88($sp)
.L830:
/* 0830 */ b      .L1D0C
/* 0834 */ lw     $a3, 0x88($sp)
.L838:
/* 0838 */ lwc1   $f4, 0xC($a2)
/* 083C */ lw     $t9, GOT_func_800155C4($gp)
/* 0840 */ addiu  $a0, $zero, 0xA
/* 0844 */ swc1   $f4, 0x74($sp)
/* 0848 */ lwc1   $f6, 0x10($a2)
/* 084C */ addiu  $a1, $zero, 0x14
/* 0850 */ swc1   $f6, 0x78($sp)
/* 0854 */ lwc1   $f8, 0x14($a2)
/* 0858 */ jalr   $t9
/* 085C */ swc1   $f8, 0x7C($sp)
/* 0860 */ lw     $gp, 0x18($sp)
/* 0864 */ mtc1   $v0, $f10
/* 0868 */ addiu  $a0, $zero, 0x96
/* 086C */ lw     $at, GOT_ro($gp)
/* 0870 */ cvt.s.w $f16, $f10
/* 0874 */ lw     $t9, GOT_func_800155C4($gp)
/* 0878 */ lwc1   $f18, %lo(ro_D8)($at)
/* 087C */ lw     $at, GOT_ro($gp)
/* 0880 */ addiu  $a1, $zero, 0xC8
/* 0884 */ mul.s  $f4, $f16, $f18
/* 0888 */ lwc1   $f6, %lo(ro_DC)($at)
/* 088C */ swc1   $f6, 0x80($sp)
/* 0890 */ jalr   $t9
/* 0894 */ swc1   $f4, 0x6C($sp)
/* 0898 */ lw     $gp, 0x18($sp)
/* 089C */ sw     $v0, 0x4C($sp)
/* 08A0 */ addiu  $a0, $zero, 0x7F
/* 08A4 */ lw     $t9, GOT_func_800155C4($gp)
/* 08A8 */ addiu  $a1, $zero, 0xFF
/* 08AC */ jalr   $t9
/* 08B0 */ nop
/* 08B4 */ lui    $t9, 0x44
/* 08B8 */ addiu  $t2, $zero, 0x17C
/* 08BC */ lw     $gp, 0x18($sp)
/* 08C0 */ sb     $v0, 0xA4($sp)
/* 08C4 */ lui    $a3, 0x8048
/* 08C8 */ sw     $t9, 0x8C($sp)
/* 08CC */ b      .L1D0C
/* 08D0 */ sh     $t2, 0x86($sp)
.L8D4:
/* 08D4 */ lw     $at, GOT_ro($gp)
/* 08D8 */ addiu  $t3, $zero, 0x24
/* 08DC */ lui    $a3, 0x10
/* 08E0 */ lwc1   $f8, %lo(ro_E0)($at)
/* 08E4 */ addiu  $t4, $zero, 0x27
/* 08E8 */ ori    $t1, $zero, 0xFF00
/* 08EC */ ori    $t0, $zero, 0xFF00
/* 08F0 */ ori    $a1, $zero, 0xFF00
/* 08F4 */ ori    $t5, $zero, 0xFF00
/* 08F8 */ addiu  $t6, $zero, 0x20
/* 08FC */ sw     $t3, 0x4C($sp)
/* 0900 */ ori    $a3, $a3, 0x200
/* 0904 */ sh     $t4, 0x86($sp)
/* 0908 */ sw     $zero, 0x90($sp)
/* 090C */ sw     $t5, 0x94($sp)
/* 0910 */ sw     $zero, 0x98($sp)
/* 0914 */ sw     $t6, 0x8C($sp)
/* 0918 */ sh     $a1, 0xA0($sp)
/* 091C */ sh     $t0, 0x9E($sp)
/* 0920 */ sh     $t1, 0x9C($sp)
/* 0924 */ b      .L1D0C
/* 0928 */ swc1   $f8, 0x80($sp)
.L92C:
/* 092C */ lw     $t9, GOT_func_800155C4($gp)
/* 0930 */ addiu  $a0, $zero, -0x14
/* 0934 */ addiu  $a1, $zero, 0x14
/* 0938 */ jalr   $t9
/* 093C */ nop
/* 0940 */ lw     $gp, 0x18($sp)
/* 0944 */ mtc1   $v0, $f10
/* 0948 */ addiu  $a0, $zero, -0x14
/* 094C */ lw     $at, GOT_ro($gp)
/* 0950 */ cvt.s.w $f16, $f10
/* 0954 */ lw     $t9, GOT_func_800155C4($gp)
/* 0958 */ lwc1   $f0, %lo(ro_E4)($at)
/* 095C */ addiu  $a1, $zero, 0x14
/* 0960 */ swc1   $f0, 0x6C($sp)
/* 0964 */ mul.s  $f18, $f16, $f0
/* 0968 */ jalr   $t9
/* 096C */ swc1   $f18, 0x68($sp)
/* 0970 */ lw     $gp, 0x18($sp)
/* 0974 */ mtc1   $v0, $f4
/* 0978 */ addiu  $t7, $zero, 0x96
/* 097C */ lw     $at, GOT_ro($gp)
/* 0980 */ cvt.s.w $f6, $f4
/* 0984 */ lui    $a3, 0xA10
/* 0988 */ lwc1   $f8, %lo(ro_E8)($at)
/* 098C */ lw     $at, GOT_ro($gp)
/* 0990 */ addiu  $t8, $zero, 0x62
/* 0994 */ sw     $t7, 0x4C($sp)
/* 0998 */ mul.s  $f10, $f6, $f8
/* 099C */ lwc1   $f16, %lo(ro_EC)($at)
/* 09A0 */ ori    $a3, $a3, 0x100
/* 09A4 */ sh     $t8, 0x86($sp)
/* 09A8 */ swc1   $f16, 0x80($sp)
/* 09AC */ b      .L1D0C
/* 09B0 */ swc1   $f10, 0x70($sp)
.L9B4:
/* 09B4 */ lwc1   $f18, 0xC($a2)
/* 09B8 */ lw     $at, GOT_ro($gp)
/* 09BC */ lui    $t3, 0x8040
/* 09C0 */ swc1   $f18, 0x74($sp)
/* 09C4 */ lwc1   $f4, 0x10($a2)
/* 09C8 */ lwc1   $f2, %lo(ro_F0)($at)
/* 09CC */ addiu  $t9, $zero, 0x40
/* 09D0 */ swc1   $f4, 0x78($sp)
/* 09D4 */ lwc1   $f6, 0x14($a2)
/* 09D8 */ addiu  $t2, $zero, 0x10
/* 09DC */ ori    $a3, $t3, 0x212
/* 09E0 */ addiu  $t4, $zero, 0x4F9
/* 09E4 */ addiu  $t5, $zero, 0x64
/* 09E8 */ sb     $t9, 0xA4($sp)
/* 09EC */ sb     $t2, 0xA5($sp)
/* 09F0 */ sw     $a3, 0x88($sp)
/* 09F4 */ sh     $t4, 0x86($sp)
/* 09F8 */ sw     $t5, 0x4C($sp)
/* 09FC */ swc1   $f2, 0x80($sp)
/* 0A00 */ b      .L1D0C
/* 0A04 */ swc1   $f6, 0x7C($sp)
.LA08:
/* 0A08 */ lwc1   $f8, 0xC($a2)
/* 0A0C */ lw     $at, GOT_ro($gp)
/* 0A10 */ lw     $t9, GOT_func_800155C4($gp)
/* 0A14 */ swc1   $f8, 0x74($sp)
/* 0A18 */ lwc1   $f10, 0x10($a2)
/* 0A1C */ lwc1   $f18, %lo(ro_F4)($at)
/* 0A20 */ addiu  $a0, $zero, 0x96
/* 0A24 */ swc1   $f10, 0x78($sp)
/* 0A28 */ lwc1   $f16, 0x14($a2)
/* 0A2C */ addiu  $a1, $zero, 0xC8
/* 0A30 */ swc1   $f18, 0x80($sp)
/* 0A34 */ jalr   $t9
/* 0A38 */ swc1   $f16, 0x7C($sp)
/* 0A3C */ lw     $gp, 0x18($sp)
/* 0A40 */ sw     $v0, 0x4C($sp)
/* 0A44 */ addiu  $a0, $zero, 0x7F
/* 0A48 */ lw     $t9, GOT_func_800155C4($gp)
/* 0A4C */ addiu  $a1, $zero, 0xFF
/* 0A50 */ jalr   $t9
/* 0A54 */ nop
/* 0A58 */ lui    $t6, 0x44
/* 0A5C */ addiu  $t7, $zero, 0x156
/* 0A60 */ lw     $gp, 0x18($sp)
/* 0A64 */ sb     $v0, 0xA4($sp)
/* 0A68 */ lui    $a3, 0x8048
/* 0A6C */ sw     $t6, 0x8C($sp)
/* 0A70 */ b      .L1D0C
/* 0A74 */ sh     $t7, 0x86($sp)
.LA78:
/* 0A78 */ lw     $t9, GOT_func_800155C4($gp)
/* 0A7C */ addiu  $a0, $zero, -0x14
/* 0A80 */ addiu  $a1, $zero, 0x14
/* 0A84 */ jalr   $t9
/* 0A88 */ nop
/* 0A8C */ mtc1   $v0, $f4
/* 0A90 */ lw     $gp, 0x18($sp)
/* 0A94 */ lui    $at, 0xC1A0
/* 0A98 */ cvt.s.w $f6, $f4
/* 0A9C */ lw     $t9, GOT_func_800155C4($gp)
/* 0AA0 */ mtc1   $at, $f8
/* 0AA4 */ addiu  $a0, $zero, -0x14
/* 0AA8 */ addiu  $a1, $zero, 0x14
/* 0AAC */ swc1   $f8, 0x78($sp)
/* 0AB0 */ jalr   $t9
/* 0AB4 */ swc1   $f6, 0x74($sp)
/* 0AB8 */ lw     $gp, 0x18($sp)
/* 0ABC */ mtc1   $v0, $f10
/* 0AC0 */ lui    $t9, 0x140
/* 0AC4 */ lw     $at, GOT_ro($gp)
/* 0AC8 */ cvt.s.w $f16, $f10
/* 0ACC */ addiu  $t8, $zero, 0x64
/* 0AD0 */ lwc1   $f18, %lo(ro_F8)($at)
/* 0AD4 */ ori    $t9, $t9, 0x20
/* 0AD8 */ addiu  $t2, $zero, 0x151
/* 0ADC */ ori    $t1, $zero, 0xFFFF
/* 0AE0 */ ori    $t0, $zero, 0xFFFF
/* 0AE4 */ addiu  $t3, $zero, 0x7FF5
/* 0AE8 */ ori    $t4, $zero, 0xFFFF
/* 0AEC */ swc1   $f16, 0x7C($sp)
/* 0AF0 */ sw     $t8, 0x4C($sp)
/* 0AF4 */ lui    $a3, 0x108
/* 0AF8 */ sw     $t9, 0x8C($sp)
/* 0AFC */ sh     $t2, 0x86($sp)
/* 0B00 */ sw     $t3, 0x90($sp)
/* 0B04 */ sw     $t4, 0x94($sp)
/* 0B08 */ sw     $zero, 0x98($sp)
/* 0B0C */ sh     $t0, 0x9E($sp)
/* 0B10 */ sh     $t1, 0x9C($sp)
/* 0B14 */ sh     $zero, 0xA0($sp)
/* 0B18 */ b      .L1D0C
/* 0B1C */ swc1   $f18, 0x80($sp)
.LB20:
/* 0B20 */ lw     $v1, 0xBC($sp)
/* 0B24 */ beql   $v1, $zero, .LB38
/* 0B28 */ mov.s  $f0, $f2
/* 0B2C */ b      .LB38
/* 0B30 */ lwc1   $f0, 0x0($v1)
/* 0B34 */ mov.s  $f0, $f2
.LB38:
/* 0B38 */ lw     $t9, GOT_func_800155C4($gp)
/* 0B3C */ addiu  $a0, $zero, -0xA
/* 0B40 */ addiu  $a1, $zero, 0xA
/* 0B44 */ jalr   $t9
/* 0B48 */ swc1   $f0, 0x38($sp)
/* 0B4C */ mtc1   $v0, $f4
/* 0B50 */ lwc1   $f0, 0x38($sp)
/* 0B54 */ lw     $gp, 0x18($sp)
/* 0B58 */ cvt.s.w $f6, $f4
/* 0B5C */ addiu  $a0, $zero, -0xA
/* 0B60 */ lw     $t9, GOT_func_800155C4($gp)
/* 0B64 */ addiu  $a1, $zero, 0xA
/* 0B68 */ mul.s  $f8, $f6, $f0
/* 0B6C */ jalr   $t9
/* 0B70 */ swc1   $f8, 0x74($sp)
/* 0B74 */ mtc1   $v0, $f10
/* 0B78 */ lwc1   $f0, 0x38($sp)
/* 0B7C */ lw     $gp, 0x18($sp)
/* 0B80 */ cvt.s.w $f16, $f10
/* 0B84 */ addiu  $a0, $zero, -0xA
/* 0B88 */ lw     $t9, GOT_func_800155C4($gp)
/* 0B8C */ addiu  $a1, $zero, 0xA
/* 0B90 */ mul.s  $f18, $f16, $f0
/* 0B94 */ jalr   $t9
/* 0B98 */ swc1   $f18, 0x78($sp)
/* 0B9C */ mtc1   $v0, $f4
/* 0BA0 */ lwc1   $f0, 0x38($sp)
/* 0BA4 */ lw     $gp, 0x18($sp)
/* 0BA8 */ cvt.s.w $f6, $f4
/* 0BAC */ addiu  $a0, $zero, -0xF
/* 0BB0 */ lw     $t9, GOT_func_800155C4($gp)
/* 0BB4 */ addiu  $a1, $zero, 0xF
/* 0BB8 */ mul.s  $f8, $f6, $f0
/* 0BBC */ jalr   $t9
/* 0BC0 */ swc1   $f8, 0x7C($sp)
/* 0BC4 */ lw     $gp, 0x18($sp)
/* 0BC8 */ mtc1   $v0, $f10
/* 0BCC */ lwc1   $f0, 0x38($sp)
/* 0BD0 */ lw     $at, GOT_ro($gp)
/* 0BD4 */ cvt.s.w $f16, $f10
/* 0BD8 */ lw     $t9, GOT_func_800155C4($gp)
/* 0BDC */ lwc1   $f18, %lo(ro_FC)($at)
/* 0BE0 */ addiu  $a0, $zero, -0xF
/* 0BE4 */ addiu  $a1, $zero, 0xF
/* 0BE8 */ mul.s  $f4, $f16, $f18
/* 0BEC */ nop
/* 0BF0 */ mul.s  $f6, $f4, $f0
/* 0BF4 */ jalr   $t9
/* 0BF8 */ swc1   $f6, 0x68($sp)
/* 0BFC */ lw     $gp, 0x18($sp)
/* 0C00 */ mtc1   $v0, $f8
/* 0C04 */ lwc1   $f0, 0x38($sp)
/* 0C08 */ lw     $at, GOT_ro($gp)
/* 0C0C */ cvt.s.w $f10, $f8
/* 0C10 */ lw     $t9, GOT_func_800155C4($gp)
/* 0C14 */ lwc1   $f16, %lo(ro_100)($at)
/* 0C18 */ addiu  $a0, $zero, -0xF
/* 0C1C */ addiu  $a1, $zero, 0xF
/* 0C20 */ mul.s  $f18, $f10, $f16
/* 0C24 */ nop
/* 0C28 */ mul.s  $f4, $f18, $f0
/* 0C2C */ jalr   $t9
/* 0C30 */ swc1   $f4, 0x6C($sp)
/* 0C34 */ lw     $gp, 0x18($sp)
/* 0C38 */ mtc1   $v0, $f6
/* 0C3C */ lwc1   $f0, 0x38($sp)
/* 0C40 */ lw     $at, GOT_ro($gp)
/* 0C44 */ cvt.s.w $f8, $f6
/* 0C48 */ lw     $t9, GOT_func_800155C4($gp)
/* 0C4C */ lwc1   $f10, %lo(ro_104)($at)
/* 0C50 */ addiu  $a0, $zero, 0x8
/* 0C54 */ addiu  $a1, $zero, 0xA
/* 0C58 */ mul.s  $f16, $f8, $f10
/* 0C5C */ nop
/* 0C60 */ mul.s  $f18, $f16, $f0
/* 0C64 */ jalr   $t9
/* 0C68 */ swc1   $f18, 0x70($sp)
/* 0C6C */ lw     $gp, 0x18($sp)
/* 0C70 */ mtc1   $v0, $f4
/* 0C74 */ andi   $t1, $zero, 0xFFFF
/* 0C78 */ lw     $at, GOT_ro($gp)
/* 0C7C */ cvt.s.w $f6, $f4
/* 0C80 */ addiu  $t5, $zero, 0x50
/* 0C84 */ lwc1   $f8, %lo(ro_108)($at)
/* 0C88 */ lui    $a3, 0x8048
/* 0C8C */ addiu  $t6, $zero, 0x20
/* 0C90 */ addiu  $t7, $zero, 0x5C
/* 0C94 */ mul.s  $f10, $f6, $f8
/* 0C98 */ sw     $t5, 0x4C($sp)
/* 0C9C */ ori    $a3, $a3, 0x404
/* 0CA0 */ sw     $t6, 0x8C($sp)
/* 0CA4 */ sw     $t1, 0x98($sp)
/* 0CA8 */ sw     $t1, 0x94($sp)
/* 0CAC */ sw     $t1, 0x90($sp)
/* 0CB0 */ swc1   $f10, 0x80($sp)
/* 0CB4 */ sh     $t7, 0x86($sp)
/* 0CB8 */ sh     $t1, 0x9C($sp)
/* 0CBC */ sh     $zero, 0xA0($sp)
/* 0CC0 */ b      .L1D0C
/* 0CC4 */ sh     $zero, 0x9E($sp)
.LCC8:
/* 0CC8 */ lw     $v1, 0xBC($sp)
/* 0CCC */ or     $v0, $zero, $zero
/* 0CD0 */ addiu  $at, $zero, 0x1
/* 0CD4 */ beqz   $v1, .LCE4
/* 0CD8 */ nop
/* 0CDC */ b      .LCE4
/* 0CE0 */ lw     $v0, 0x0($v1)
.LCE4:
/* 0CE4 */ bnez   $v0, .LD08
/* 0CE8 */ nop
/* 0CEC */ lw     $at, GOT_ro($gp)
/* 0CF0 */ addiu  $t8, $zero, 0x1
/* 0CF4 */ sw     $t8, 0x4C($sp)
/* 0CF8 */ lwc1   $f16, %lo(ro_10C)($at)
/* 0CFC */ lui    $a3, 0x48
/* 0D00 */ b      .LFC0
/* 0D04 */ swc1   $f16, 0x80($sp)
.LD08:
/* 0D08 */ bne    $v0, $at, .LD30
/* 0D0C */ addiu  $t9, $zero, 0x1
/* 0D10 */ lw     $at, GOT_ro($gp)
/* 0D14 */ addiu  $t2, $zero, 0x32
/* 0D18 */ sw     $t9, 0x4C($sp)
/* 0D1C */ lwc1   $f18, %lo(ro_110)($at)
/* 0D20 */ lui    $a3, 0x48
/* 0D24 */ sb     $t2, 0xA4($sp)
/* 0D28 */ b      .LFC0
/* 0D2C */ swc1   $f18, 0x80($sp)
.LD30:
/* 0D30 */ addiu  $at, $zero, 0x2
/* 0D34 */ bnel   $v0, $at, .LDFC
/* 0D38 */ addiu  $at, $zero, 0x3
/* 0D3C */ lw     $t9, GOT_func_800155C4($gp)
/* 0D40 */ addiu  $a0, $zero, -0xF
/* 0D44 */ addiu  $a1, $zero, 0xF
/* 0D48 */ jalr   $t9
/* 0D4C */ nop
/* 0D50 */ lw     $gp, 0x18($sp)
/* 0D54 */ mtc1   $v0, $f4
/* 0D58 */ addiu  $a0, $zero, -0xF
/* 0D5C */ lw     $at, GOT_ro($gp)
/* 0D60 */ cvt.s.w $f6, $f4
/* 0D64 */ lw     $t9, GOT_func_800155C4($gp)
/* 0D68 */ lwc1   $f8, %lo(ro_114)($at)
/* 0D6C */ addiu  $a1, $zero, 0xF
/* 0D70 */ mul.s  $f10, $f6, $f8
/* 0D74 */ jalr   $t9
/* 0D78 */ swc1   $f10, 0x68($sp)
/* 0D7C */ lw     $gp, 0x18($sp)
/* 0D80 */ mtc1   $v0, $f16
/* 0D84 */ addiu  $a0, $zero, -0xA
/* 0D88 */ lw     $at, GOT_ro($gp)
/* 0D8C */ cvt.s.w $f18, $f16
/* 0D90 */ lw     $t9, GOT_func_800155C4($gp)
/* 0D94 */ lwc1   $f4, %lo(ro_118)($at)
/* 0D98 */ addiu  $a1, $zero, 0xA
/* 0D9C */ mul.s  $f6, $f18, $f4
/* 0DA0 */ jalr   $t9
/* 0DA4 */ swc1   $f6, 0x6C($sp)
/* 0DA8 */ lw     $gp, 0x18($sp)
/* 0DAC */ mtc1   $v0, $f8
/* 0DB0 */ addiu  $a0, $zero, 0x1E
/* 0DB4 */ lw     $at, GOT_ro($gp)
/* 0DB8 */ cvt.s.w $f10, $f8
/* 0DBC */ lw     $t9, GOT_func_800155C4($gp)
/* 0DC0 */ lwc1   $f16, %lo(ro_11C)($at)
/* 0DC4 */ lw     $at, GOT_ro($gp)
/* 0DC8 */ addiu  $a1, $zero, 0x28
/* 0DCC */ mul.s  $f18, $f10, $f16
/* 0DD0 */ lwc1   $f4, %lo(ro_120)($at)
/* 0DD4 */ swc1   $f4, 0x80($sp)
/* 0DD8 */ jalr   $t9
/* 0DDC */ swc1   $f18, 0x70($sp)
/* 0DE0 */ lui    $t3, 0x60
/* 0DE4 */ lw     $gp, 0x18($sp)
/* 0DE8 */ sw     $v0, 0x4C($sp)
/* 0DEC */ lui    $a3, 0x300
/* 0DF0 */ b      .LFC0
/* 0DF4 */ sw     $t3, 0x8C($sp)
/* 0DF8 */ addiu  $at, $zero, 0x3
.LDFC:
/* 0DFC */ bne    $v0, $at, .LF34
/* 0E00 */ nop
/* 0E04 */ lw     $t9, GOT_func_800155C4($gp)
/* 0E08 */ addiu  $a0, $zero, -0xA
/* 0E0C */ addiu  $a1, $zero, 0xA
/* 0E10 */ jalr   $t9
/* 0E14 */ nop
/* 0E18 */ mtc1   $v0, $f6
/* 0E1C */ lw     $gp, 0x18($sp)
/* 0E20 */ addiu  $a0, $zero, -0xA
/* 0E24 */ cvt.s.w $f8, $f6
/* 0E28 */ lw     $t9, GOT_func_800155C4($gp)
/* 0E2C */ addiu  $a1, $zero, 0xA
/* 0E30 */ jalr   $t9
/* 0E34 */ swc1   $f8, 0x74($sp)
/* 0E38 */ mtc1   $v0, $f10
/* 0E3C */ lw     $gp, 0x18($sp)
/* 0E40 */ addiu  $a0, $zero, -0xA
/* 0E44 */ cvt.s.w $f16, $f10
/* 0E48 */ lw     $t9, GOT_func_800155C4($gp)
/* 0E4C */ addiu  $a1, $zero, 0xA
/* 0E50 */ jalr   $t9
/* 0E54 */ swc1   $f16, 0x78($sp)
/* 0E58 */ mtc1   $v0, $f18
/* 0E5C */ lw     $gp, 0x18($sp)
/* 0E60 */ addiu  $a0, $zero, -0xF
/* 0E64 */ cvt.s.w $f4, $f18
/* 0E68 */ lw     $t9, GOT_func_800155C4($gp)
/* 0E6C */ addiu  $a1, $zero, 0xF
/* 0E70 */ jalr   $t9
/* 0E74 */ swc1   $f4, 0x7C($sp)
/* 0E78 */ lw     $gp, 0x18($sp)
/* 0E7C */ mtc1   $v0, $f6
/* 0E80 */ addiu  $a0, $zero, -0xF
/* 0E84 */ lw     $at, GOT_ro($gp)
/* 0E88 */ cvt.s.w $f8, $f6
/* 0E8C */ lw     $t9, GOT_func_800155C4($gp)
/* 0E90 */ lwc1   $f10, %lo(ro_124)($at)
/* 0E94 */ addiu  $a1, $zero, 0xF
/* 0E98 */ mul.s  $f16, $f8, $f10
/* 0E9C */ jalr   $t9
/* 0EA0 */ swc1   $f16, 0x68($sp)
/* 0EA4 */ lw     $gp, 0x18($sp)
/* 0EA8 */ mtc1   $v0, $f18
/* 0EAC */ addiu  $a0, $zero, -0xF
/* 0EB0 */ lw     $at, GOT_ro($gp)
/* 0EB4 */ cvt.s.w $f4, $f18
/* 0EB8 */ lw     $t9, GOT_func_800155C4($gp)
/* 0EBC */ lwc1   $f6, %lo(ro_128)($at)
/* 0EC0 */ addiu  $a1, $zero, 0xF
/* 0EC4 */ mul.s  $f8, $f4, $f6
/* 0EC8 */ jalr   $t9
/* 0ECC */ swc1   $f8, 0x6C($sp)
/* 0ED0 */ lw     $gp, 0x18($sp)
/* 0ED4 */ mtc1   $v0, $f10
/* 0ED8 */ addiu  $a0, $zero, 0x8
/* 0EDC */ lw     $at, GOT_ro($gp)
/* 0EE0 */ cvt.s.w $f16, $f10
/* 0EE4 */ lw     $t9, GOT_func_800155C4($gp)
/* 0EE8 */ lwc1   $f18, %lo(ro_12C)($at)
/* 0EEC */ addiu  $a1, $zero, 0xA
/* 0EF0 */ mul.s  $f4, $f16, $f18
/* 0EF4 */ jalr   $t9
/* 0EF8 */ swc1   $f4, 0x70($sp)
/* 0EFC */ lw     $gp, 0x18($sp)
/* 0F00 */ mtc1   $v0, $f6
/* 0F04 */ addiu  $t4, $zero, 0x1E
/* 0F08 */ lw     $at, GOT_ro($gp)
/* 0F0C */ cvt.s.w $f8, $f6
/* 0F10 */ addiu  $t5, $zero, 0xB4
/* 0F14 */ lwc1   $f10, %lo(ro_130)($at)
/* 0F18 */ lui    $a3, 0x8048
/* 0F1C */ sw     $t4, 0x4C($sp)
/* 0F20 */ sb     $t5, 0xA4($sp)
/* 0F24 */ mul.s  $f16, $f8, $f10
/* 0F28 */ ori    $a3, $a3, 0x404
/* 0F2C */ b      .LFC0
/* 0F30 */ swc1   $f16, 0x80($sp)
.LF34:
/* 0F34 */ lw     $t9, GOT_func_800155C4($gp)
/* 0F38 */ addiu  $a0, $zero, -0x3
/* 0F3C */ addiu  $a1, $zero, 0x3
/* 0F40 */ jalr   $t9
/* 0F44 */ nop
/* 0F48 */ mtc1   $v0, $f18
/* 0F4C */ lw     $gp, 0x18($sp)
/* 0F50 */ addiu  $a0, $zero, -0x3
/* 0F54 */ cvt.s.w $f4, $f18
/* 0F58 */ lw     $t9, GOT_func_800155C4($gp)
/* 0F5C */ addiu  $a1, $zero, 0x3
/* 0F60 */ jalr   $t9
/* 0F64 */ swc1   $f4, 0x74($sp)
/* 0F68 */ mtc1   $v0, $f6
/* 0F6C */ lw     $gp, 0x18($sp)
/* 0F70 */ addiu  $a0, $zero, -0x3
/* 0F74 */ cvt.s.w $f8, $f6
/* 0F78 */ lw     $t9, GOT_func_800155C4($gp)
/* 0F7C */ addiu  $a1, $zero, 0x3
/* 0F80 */ jalr   $t9
/* 0F84 */ swc1   $f8, 0x78($sp)
/* 0F88 */ lw     $gp, 0x18($sp)
/* 0F8C */ mtc1   $v0, $f10
/* 0F90 */ addiu  $t6, $zero, 0x64
/* 0F94 */ lw     $at, GOT_ro($gp)
/* 0F98 */ cvt.s.w $f16, $f10
/* 0F9C */ lui    $t7, 0x40
/* 0FA0 */ lwc1   $f18, %lo(ro_134)($at)
/* 0FA4 */ addiu  $t8, $zero, 0x7F
/* 0FA8 */ sw     $t6, 0x4C($sp)
/* 0FAC */ lui    $a3, 0x8048
/* 0FB0 */ swc1   $f16, 0x7C($sp)
/* 0FB4 */ sw     $t7, 0x8C($sp)
/* 0FB8 */ sb     $t8, 0xA4($sp)
/* 0FBC */ swc1   $f18, 0x80($sp)
.LFC0:
/* 0FC0 */ addiu  $t9, $zero, 0x17D
/* 0FC4 */ b      .L1D0C
/* 0FC8 */ sh     $t9, 0x86($sp)
.LFCC:
/* 0FCC */ lw     $v1, 0xBC($sp)
/* 0FD0 */ or     $v0, $zero, $zero
/* 0FD4 */ addiu  $at, $zero, 0x1
/* 0FD8 */ beqz   $v1, .LFE8
/* 0FDC */ nop
/* 0FE0 */ b      .LFE8
/* 0FE4 */ lw     $v0, 0x0($v1)
.LFE8:
/* 0FE8 */ bnez   $v0, .L100C
/* 0FEC */ nop
/* 0FF0 */ lw     $at, GOT_ro($gp)
/* 0FF4 */ addiu  $t2, $zero, 0x1
/* 0FF8 */ sw     $t2, 0x4C($sp)
/* 0FFC */ lwc1   $f4, %lo(ro_138)($at)
/* 1000 */ lui    $a3, 0x48
/* 1004 */ b      .L12C4
/* 1008 */ swc1   $f4, 0x80($sp)
.L100C:
/* 100C */ bne    $v0, $at, .L1034
/* 1010 */ addiu  $t3, $zero, 0x1
/* 1014 */ lw     $at, GOT_ro($gp)
/* 1018 */ addiu  $t4, $zero, 0x32
/* 101C */ sw     $t3, 0x4C($sp)
/* 1020 */ lwc1   $f6, %lo(ro_13C)($at)
/* 1024 */ lui    $a3, 0x48
/* 1028 */ sb     $t4, 0xA4($sp)
/* 102C */ b      .L12C4
/* 1030 */ swc1   $f6, 0x80($sp)
.L1034:
/* 1034 */ addiu  $at, $zero, 0x2
/* 1038 */ bnel   $v0, $at, .L1100
/* 103C */ addiu  $at, $zero, 0x3
/* 1040 */ lw     $t9, GOT_func_800155C4($gp)
/* 1044 */ addiu  $a0, $zero, -0xF
/* 1048 */ addiu  $a1, $zero, 0xF
/* 104C */ jalr   $t9
/* 1050 */ nop
/* 1054 */ lw     $gp, 0x18($sp)
/* 1058 */ mtc1   $v0, $f8
/* 105C */ addiu  $a0, $zero, -0xF
/* 1060 */ lw     $at, GOT_ro($gp)
/* 1064 */ cvt.s.w $f10, $f8
/* 1068 */ lw     $t9, GOT_func_800155C4($gp)
/* 106C */ lwc1   $f16, %lo(ro_140)($at)
/* 1070 */ addiu  $a1, $zero, 0xF
/* 1074 */ mul.s  $f18, $f10, $f16
/* 1078 */ jalr   $t9
/* 107C */ swc1   $f18, 0x68($sp)
/* 1080 */ lw     $gp, 0x18($sp)
/* 1084 */ mtc1   $v0, $f4
/* 1088 */ addiu  $a0, $zero, -0xA
/* 108C */ lw     $at, GOT_ro($gp)
/* 1090 */ cvt.s.w $f6, $f4
/* 1094 */ lw     $t9, GOT_func_800155C4($gp)
/* 1098 */ lwc1   $f8, %lo(ro_144)($at)
/* 109C */ addiu  $a1, $zero, 0xA
/* 10A0 */ mul.s  $f10, $f6, $f8
/* 10A4 */ jalr   $t9
/* 10A8 */ swc1   $f10, 0x6C($sp)
/* 10AC */ lw     $gp, 0x18($sp)
/* 10B0 */ mtc1   $v0, $f16
/* 10B4 */ addiu  $a0, $zero, 0x1E
/* 10B8 */ lw     $at, GOT_ro($gp)
/* 10BC */ cvt.s.w $f18, $f16
/* 10C0 */ lw     $t9, GOT_func_800155C4($gp)
/* 10C4 */ lwc1   $f4, %lo(ro_148)($at)
/* 10C8 */ lw     $at, GOT_ro($gp)
/* 10CC */ addiu  $a1, $zero, 0x28
/* 10D0 */ mul.s  $f6, $f18, $f4
/* 10D4 */ lwc1   $f8, %lo(ro_14C)($at)
/* 10D8 */ swc1   $f8, 0x80($sp)
/* 10DC */ jalr   $t9
/* 10E0 */ swc1   $f6, 0x70($sp)
/* 10E4 */ lui    $t5, 0x60
/* 10E8 */ lw     $gp, 0x18($sp)
/* 10EC */ sw     $v0, 0x4C($sp)
/* 10F0 */ lui    $a3, 0x300
/* 10F4 */ b      .L12C4
/* 10F8 */ sw     $t5, 0x8C($sp)
/* 10FC */ addiu  $at, $zero, 0x3
.L1100:
/* 1100 */ bne    $v0, $at, .L1238
/* 1104 */ nop
/* 1108 */ lw     $t9, GOT_func_800155C4($gp)
/* 110C */ addiu  $a0, $zero, -0xA
/* 1110 */ addiu  $a1, $zero, 0xA
/* 1114 */ jalr   $t9
/* 1118 */ nop
/* 111C */ mtc1   $v0, $f10
/* 1120 */ lw     $gp, 0x18($sp)
/* 1124 */ addiu  $a0, $zero, -0xA
/* 1128 */ cvt.s.w $f16, $f10
/* 112C */ lw     $t9, GOT_func_800155C4($gp)
/* 1130 */ addiu  $a1, $zero, 0xA
/* 1134 */ jalr   $t9
/* 1138 */ swc1   $f16, 0x74($sp)
/* 113C */ mtc1   $v0, $f18
/* 1140 */ lw     $gp, 0x18($sp)
/* 1144 */ addiu  $a0, $zero, -0xA
/* 1148 */ cvt.s.w $f4, $f18
/* 114C */ lw     $t9, GOT_func_800155C4($gp)
/* 1150 */ addiu  $a1, $zero, 0xA
/* 1154 */ jalr   $t9
/* 1158 */ swc1   $f4, 0x78($sp)
/* 115C */ mtc1   $v0, $f6
/* 1160 */ lw     $gp, 0x18($sp)
/* 1164 */ addiu  $a0, $zero, -0xF
/* 1168 */ cvt.s.w $f8, $f6
/* 116C */ lw     $t9, GOT_func_800155C4($gp)
/* 1170 */ addiu  $a1, $zero, 0xF
/* 1174 */ jalr   $t9
/* 1178 */ swc1   $f8, 0x7C($sp)
/* 117C */ lw     $gp, 0x18($sp)
/* 1180 */ mtc1   $v0, $f10
/* 1184 */ addiu  $a0, $zero, -0xF
/* 1188 */ lw     $at, GOT_ro($gp)
/* 118C */ cvt.s.w $f16, $f10
/* 1190 */ lw     $t9, GOT_func_800155C4($gp)
/* 1194 */ lwc1   $f18, %lo(ro_150)($at)
/* 1198 */ addiu  $a1, $zero, 0xF
/* 119C */ mul.s  $f4, $f16, $f18
/* 11A0 */ jalr   $t9
/* 11A4 */ swc1   $f4, 0x68($sp)
/* 11A8 */ lw     $gp, 0x18($sp)
/* 11AC */ mtc1   $v0, $f6
/* 11B0 */ addiu  $a0, $zero, -0xF
/* 11B4 */ lw     $at, GOT_ro($gp)
/* 11B8 */ cvt.s.w $f8, $f6
/* 11BC */ lw     $t9, GOT_func_800155C4($gp)
/* 11C0 */ lwc1   $f10, %lo(ro_154)($at)
/* 11C4 */ addiu  $a1, $zero, 0xF
/* 11C8 */ mul.s  $f16, $f8, $f10
/* 11CC */ jalr   $t9
/* 11D0 */ swc1   $f16, 0x6C($sp)
/* 11D4 */ lw     $gp, 0x18($sp)
/* 11D8 */ mtc1   $v0, $f18
/* 11DC */ addiu  $a0, $zero, 0x8
/* 11E0 */ lw     $at, GOT_ro($gp)
/* 11E4 */ cvt.s.w $f4, $f18
/* 11E8 */ lw     $t9, GOT_func_800155C4($gp)
/* 11EC */ lwc1   $f6, %lo(ro_158)($at)
/* 11F0 */ addiu  $a1, $zero, 0xA
/* 11F4 */ mul.s  $f8, $f4, $f6
/* 11F8 */ jalr   $t9
/* 11FC */ swc1   $f8, 0x70($sp)
/* 1200 */ lw     $gp, 0x18($sp)
/* 1204 */ mtc1   $v0, $f10
/* 1208 */ addiu  $t6, $zero, 0x1E
/* 120C */ lw     $at, GOT_ro($gp)
/* 1210 */ cvt.s.w $f16, $f10
/* 1214 */ addiu  $t7, $zero, 0xB4
/* 1218 */ lwc1   $f18, %lo(ro_15C)($at)
/* 121C */ lui    $a3, 0x8048
/* 1220 */ sw     $t6, 0x4C($sp)
/* 1224 */ sb     $t7, 0xA4($sp)
/* 1228 */ mul.s  $f4, $f16, $f18
/* 122C */ ori    $a3, $a3, 0x404
/* 1230 */ b      .L12C4
/* 1234 */ swc1   $f4, 0x80($sp)
.L1238:
/* 1238 */ lw     $t9, GOT_func_800155C4($gp)
/* 123C */ addiu  $a0, $zero, -0x3
/* 1240 */ addiu  $a1, $zero, 0x3
/* 1244 */ jalr   $t9
/* 1248 */ nop
/* 124C */ mtc1   $v0, $f6
/* 1250 */ lw     $gp, 0x18($sp)
/* 1254 */ addiu  $a0, $zero, -0x3
/* 1258 */ cvt.s.w $f8, $f6
/* 125C */ lw     $t9, GOT_func_800155C4($gp)
/* 1260 */ addiu  $a1, $zero, 0x3
/* 1264 */ jalr   $t9
/* 1268 */ swc1   $f8, 0x74($sp)
/* 126C */ mtc1   $v0, $f10
/* 1270 */ lw     $gp, 0x18($sp)
/* 1274 */ addiu  $a0, $zero, -0x3
/* 1278 */ cvt.s.w $f16, $f10
/* 127C */ lw     $t9, GOT_func_800155C4($gp)
/* 1280 */ addiu  $a1, $zero, 0x3
/* 1284 */ jalr   $t9
/* 1288 */ swc1   $f16, 0x78($sp)
/* 128C */ lw     $gp, 0x18($sp)
/* 1290 */ mtc1   $v0, $f18
/* 1294 */ addiu  $t8, $zero, 0x64
/* 1298 */ lw     $at, GOT_ro($gp)
/* 129C */ cvt.s.w $f4, $f18
/* 12A0 */ lui    $t9, 0x40
/* 12A4 */ lwc1   $f6, %lo(ro_160)($at)
/* 12A8 */ addiu  $t2, $zero, 0x7F
/* 12AC */ sw     $t8, 0x4C($sp)
/* 12B0 */ lui    $a3, 0x8048
/* 12B4 */ swc1   $f4, 0x7C($sp)
/* 12B8 */ sw     $t9, 0x8C($sp)
/* 12BC */ sb     $t2, 0xA4($sp)
/* 12C0 */ swc1   $f6, 0x80($sp)
.L12C4:
/* 12C4 */ addiu  $t3, $zero, 0x4F9
/* 12C8 */ b      .L1D0C
/* 12CC */ sh     $t3, 0x86($sp)
.L12D0:
/* 12D0 */ lw     $t9, GOT_func_800155C4($gp)
/* 12D4 */ addiu  $a0, $zero, -0x64
/* 12D8 */ addiu  $a1, $zero, 0x64
/* 12DC */ jalr   $t9
/* 12E0 */ nop
/* 12E4 */ lw     $gp, 0x18($sp)
/* 12E8 */ mtc1   $v0, $f8
/* 12EC */ addiu  $a0, $zero, 0xA
/* 12F0 */ lw     $at, GOT_ro($gp)
/* 12F4 */ cvt.s.w $f10, $f8
/* 12F8 */ lw     $t9, GOT_func_800155C4($gp)
/* 12FC */ lwc1   $f16, %lo(ro_164)($at)
/* 1300 */ addiu  $a1, $zero, 0xC8
/* 1304 */ mul.s  $f18, $f10, $f16
/* 1308 */ jalr   $t9
/* 130C */ swc1   $f18, 0x68($sp)
/* 1310 */ lw     $gp, 0x18($sp)
/* 1314 */ mtc1   $v0, $f4
/* 1318 */ addiu  $a0, $zero, -0x64
/* 131C */ lw     $at, GOT_ro($gp)
/* 1320 */ cvt.s.w $f6, $f4
/* 1324 */ lw     $t9, GOT_func_800155C4($gp)
/* 1328 */ lwc1   $f8, %lo(ro_168)($at)
/* 132C */ addiu  $a1, $zero, 0x64
/* 1330 */ mul.s  $f10, $f6, $f8
/* 1334 */ jalr   $t9
/* 1338 */ swc1   $f10, 0x6C($sp)
/* 133C */ lw     $gp, 0x18($sp)
/* 1340 */ mtc1   $v0, $f16
/* 1344 */ addiu  $a0, $zero, 0x8
/* 1348 */ lw     $at, GOT_ro($gp)
/* 134C */ cvt.s.w $f18, $f16
/* 1350 */ lw     $t9, GOT_func_800155C4($gp)
/* 1354 */ lwc1   $f4, %lo(ro_16C)($at)
/* 1358 */ addiu  $a1, $zero, 0xB
/* 135C */ mul.s  $f6, $f18, $f4
/* 1360 */ jalr   $t9
/* 1364 */ swc1   $f6, 0x70($sp)
/* 1368 */ lw     $gp, 0x18($sp)
/* 136C */ mtc1   $v0, $f8
/* 1370 */ addiu  $t4, $zero, 0x4B
/* 1374 */ lw     $at, GOT_ro($gp)
/* 1378 */ cvt.s.w $f10, $f8
/* 137C */ addiu  $t5, $zero, 0x32
/* 1380 */ lwc1   $f16, %lo(ro_170)($at)
/* 1384 */ sw     $t4, 0x4C($sp)
/* 1388 */ lui    $a3, 0x108
/* 138C */ sh     $t5, 0x86($sp)
/* 1390 */ mul.s  $f18, $f10, $f16
/* 1394 */ b      .L1D0C
/* 1398 */ swc1   $f18, 0x80($sp)
.L139C:
/* 139C */ lw     $t9, GOT_func_800155C4($gp)
/* 13A0 */ addiu  $a0, $zero, -0x64
/* 13A4 */ addiu  $a1, $zero, 0x64
/* 13A8 */ jalr   $t9
/* 13AC */ nop
/* 13B0 */ lw     $gp, 0x18($sp)
/* 13B4 */ mtc1   $v0, $f4
/* 13B8 */ addiu  $a0, $zero, 0x14
/* 13BC */ lw     $at, GOT_ro($gp)
/* 13C0 */ cvt.s.w $f6, $f4
/* 13C4 */ lw     $t9, GOT_func_800155C4($gp)
/* 13C8 */ lwc1   $f8, %lo(ro_174)($at)
/* 13CC */ addiu  $a1, $zero, 0x64
/* 13D0 */ mul.s  $f10, $f6, $f8
/* 13D4 */ jalr   $t9
/* 13D8 */ swc1   $f10, 0x68($sp)
/* 13DC */ lw     $gp, 0x18($sp)
/* 13E0 */ mtc1   $v0, $f16
/* 13E4 */ addiu  $a0, $zero, -0x64
/* 13E8 */ lw     $at, GOT_ro($gp)
/* 13EC */ cvt.s.w $f18, $f16
/* 13F0 */ lw     $t9, GOT_func_800155C4($gp)
/* 13F4 */ lwc1   $f4, %lo(ro_178)($at)
/* 13F8 */ addiu  $a1, $zero, 0x64
/* 13FC */ mul.s  $f6, $f18, $f4
/* 1400 */ jalr   $t9
/* 1404 */ swc1   $f6, 0x6C($sp)
/* 1408 */ lw     $gp, 0x18($sp)
/* 140C */ mtc1   $v0, $f8
/* 1410 */ addiu  $t6, $zero, 0x28
/* 1414 */ lw     $at, GOT_ro($gp)
/* 1418 */ cvt.s.w $f10, $f8
/* 141C */ lui    $a3, 0x108
/* 1420 */ lwc1   $f16, %lo(ro_17C)($at)
/* 1424 */ lw     $at, GOT_ro($gp)
/* 1428 */ addiu  $t7, $zero, 0x32
/* 142C */ sw     $t6, 0x4C($sp)
/* 1430 */ mul.s  $f18, $f10, $f16
/* 1434 */ lwc1   $f4, %lo(ro_180)($at)
/* 1438 */ ori    $a3, $a3, 0x200
/* 143C */ sh     $t7, 0x86($sp)
/* 1440 */ swc1   $f4, 0x80($sp)
/* 1444 */ b      .L1D0C
/* 1448 */ swc1   $f18, 0x70($sp)
.L144C:
/* 144C */ lw     $t9, GOT_func_800155C4($gp)
/* 1450 */ addiu  $a0, $zero, -0x64
/* 1454 */ addiu  $a1, $zero, 0x64
/* 1458 */ jalr   $t9
/* 145C */ nop
/* 1460 */ lw     $gp, 0x18($sp)
/* 1464 */ mtc1   $v0, $f6
/* 1468 */ addiu  $a0, $zero, 0xA
/* 146C */ lw     $at, GOT_ro($gp)
/* 1470 */ cvt.s.w $f8, $f6
/* 1474 */ lw     $t9, GOT_func_800155C4($gp)
/* 1478 */ lwc1   $f10, %lo(ro_184)($at)
/* 147C */ addiu  $a1, $zero, 0xC8
/* 1480 */ mul.s  $f16, $f8, $f10
/* 1484 */ jalr   $t9
/* 1488 */ swc1   $f16, 0x68($sp)
/* 148C */ lw     $gp, 0x18($sp)
/* 1490 */ mtc1   $v0, $f18
/* 1494 */ addiu  $a0, $zero, -0x64
/* 1498 */ lw     $at, GOT_ro($gp)
/* 149C */ cvt.s.w $f4, $f18
/* 14A0 */ lw     $t9, GOT_func_800155C4($gp)
/* 14A4 */ lwc1   $f6, %lo(ro_188)($at)
/* 14A8 */ addiu  $a1, $zero, 0x64
/* 14AC */ mul.s  $f8, $f4, $f6
/* 14B0 */ jalr   $t9
/* 14B4 */ swc1   $f8, 0x6C($sp)
/* 14B8 */ lw     $gp, 0x18($sp)
/* 14BC */ mtc1   $v0, $f10
/* 14C0 */ addiu  $a0, $zero, 0x8
/* 14C4 */ lw     $at, GOT_ro($gp)
/* 14C8 */ cvt.s.w $f16, $f10
/* 14CC */ lw     $t9, GOT_func_800155C4($gp)
/* 14D0 */ lwc1   $f18, %lo(ro_18C)($at)
/* 14D4 */ addiu  $a1, $zero, 0xB
/* 14D8 */ mul.s  $f4, $f16, $f18
/* 14DC */ jalr   $t9
/* 14E0 */ swc1   $f4, 0x70($sp)
/* 14E4 */ lw     $gp, 0x18($sp)
/* 14E8 */ mtc1   $v0, $f6
/* 14EC */ addiu  $t8, $zero, 0x4B
/* 14F0 */ lw     $at, GOT_ro($gp)
/* 14F4 */ cvt.s.w $f8, $f6
/* 14F8 */ addiu  $t9, $zero, 0x77
/* 14FC */ lwc1   $f10, %lo(ro_190)($at)
/* 1500 */ addiu  $t2, $zero, 0x7F
/* 1504 */ sw     $t8, 0x4C($sp)
/* 1508 */ lui    $a3, 0x108
/* 150C */ mul.s  $f16, $f8, $f10
/* 1510 */ sh     $t9, 0x86($sp)
/* 1514 */ sb     $t2, 0xA4($sp)
/* 1518 */ b      .L1D0C
/* 151C */ swc1   $f16, 0x80($sp)
.L1520:
/* 1520 */ lw     $t9, GOT_func_800155C4($gp)
/* 1524 */ addiu  $a0, $zero, -0x64
/* 1528 */ addiu  $a1, $zero, 0x64
/* 152C */ jalr   $t9
/* 1530 */ nop
/* 1534 */ lw     $gp, 0x18($sp)
/* 1538 */ mtc1   $v0, $f18
/* 153C */ addiu  $a0, $zero, 0x14
/* 1540 */ lw     $at, GOT_ro($gp)
/* 1544 */ cvt.s.w $f4, $f18
/* 1548 */ lw     $t9, GOT_func_800155C4($gp)
/* 154C */ lwc1   $f6, %lo(ro_194)($at)
/* 1550 */ addiu  $a1, $zero, 0x64
/* 1554 */ mul.s  $f8, $f4, $f6
/* 1558 */ jalr   $t9
/* 155C */ swc1   $f8, 0x68($sp)
/* 1560 */ lw     $gp, 0x18($sp)
/* 1564 */ mtc1   $v0, $f10
/* 1568 */ addiu  $a0, $zero, -0x64
/* 156C */ lw     $at, GOT_ro($gp)
/* 1570 */ cvt.s.w $f16, $f10
/* 1574 */ lw     $t9, GOT_func_800155C4($gp)
/* 1578 */ lwc1   $f18, %lo(ro_198)($at)
/* 157C */ addiu  $a1, $zero, 0x64
/* 1580 */ mul.s  $f4, $f16, $f18
/* 1584 */ jalr   $t9
/* 1588 */ swc1   $f4, 0x6C($sp)
/* 158C */ lw     $gp, 0x18($sp)
/* 1590 */ mtc1   $v0, $f6
/* 1594 */ addiu  $a0, $zero, 0x5
/* 1598 */ lw     $at, GOT_ro($gp)
/* 159C */ cvt.s.w $f8, $f6
/* 15A0 */ lw     $t9, GOT_func_800155C4($gp)
/* 15A4 */ lwc1   $f10, %lo(ro_19C)($at)
/* 15A8 */ addiu  $a1, $zero, 0xA
/* 15AC */ mul.s  $f16, $f8, $f10
/* 15B0 */ jalr   $t9
/* 15B4 */ swc1   $f16, 0x70($sp)
/* 15B8 */ lw     $gp, 0x18($sp)
/* 15BC */ mtc1   $v0, $f18
/* 15C0 */ addiu  $t3, $zero, 0x28
/* 15C4 */ lw     $at, GOT_ro($gp)
/* 15C8 */ cvt.s.w $f4, $f18
/* 15CC */ lui    $a3, 0x108
/* 15D0 */ lwc1   $f6, %lo(ro_1A0)($at)
/* 15D4 */ addiu  $t4, $zero, 0x77
/* 15D8 */ addiu  $t5, $zero, 0x7F
/* 15DC */ sw     $t3, 0x4C($sp)
/* 15E0 */ mul.s  $f8, $f4, $f6
/* 15E4 */ ori    $a3, $a3, 0x200
/* 15E8 */ sh     $t4, 0x86($sp)
/* 15EC */ sb     $t5, 0xA4($sp)
/* 15F0 */ b      .L1D0C
/* 15F4 */ swc1   $f8, 0x80($sp)
.L15F8:
/* 15F8 */ lw     $t9, GOT_func_800155C4($gp)
/* 15FC */ addiu  $a0, $zero, -0xA
/* 1600 */ addiu  $a1, $zero, 0xA
/* 1604 */ jalr   $t9
/* 1608 */ nop
/* 160C */ lw     $gp, 0x18($sp)
/* 1610 */ mtc1   $v0, $f10
/* 1614 */ addiu  $a0, $zero, 0x14
/* 1618 */ lw     $at, GOT_ro($gp)
/* 161C */ cvt.s.w $f16, $f10
/* 1620 */ lw     $t9, GOT_func_800155C4($gp)
/* 1624 */ lwc1   $f18, %lo(ro_1A4)($at)
/* 1628 */ addiu  $a1, $zero, 0x28
/* 162C */ mul.s  $f4, $f16, $f18
/* 1630 */ jalr   $t9
/* 1634 */ swc1   $f4, 0x68($sp)
/* 1638 */ lw     $gp, 0x18($sp)
/* 163C */ mtc1   $v0, $f6
/* 1640 */ addiu  $a0, $zero, -0xA
/* 1644 */ lw     $at, GOT_ro($gp)
/* 1648 */ cvt.s.w $f8, $f6
/* 164C */ lw     $t9, GOT_func_800155C4($gp)
/* 1650 */ lwc1   $f10, %lo(ro_1A8)($at)
/* 1654 */ addiu  $a1, $zero, 0xA
/* 1658 */ mul.s  $f16, $f8, $f10
/* 165C */ jalr   $t9
/* 1660 */ swc1   $f16, 0x6C($sp)
/* 1664 */ lw     $gp, 0x18($sp)
/* 1668 */ mtc1   $v0, $f18
/* 166C */ addiu  $a0, $zero, -0x5
/* 1670 */ lw     $at, GOT_ro($gp)
/* 1674 */ cvt.s.w $f4, $f18
/* 1678 */ lw     $t9, GOT_func_800155C4($gp)
/* 167C */ lwc1   $f6, %lo(ro_1AC)($at)
/* 1680 */ addiu  $a1, $zero, 0x5
/* 1684 */ mul.s  $f8, $f4, $f6
/* 1688 */ jalr   $t9
/* 168C */ swc1   $f8, 0x70($sp)
/* 1690 */ mtc1   $v0, $f10
/* 1694 */ lw     $gp, 0x18($sp)
/* 1698 */ lui    $at, 0xC080
/* 169C */ cvt.s.w $f16, $f10
/* 16A0 */ lw     $t9, GOT_func_800155C4($gp)
/* 16A4 */ mtc1   $at, $f18
/* 16A8 */ addiu  $a0, $zero, -0x5
/* 16AC */ addiu  $a1, $zero, 0x5
/* 16B0 */ swc1   $f18, 0x78($sp)
/* 16B4 */ jalr   $t9
/* 16B8 */ swc1   $f16, 0x74($sp)
/* 16BC */ lw     $gp, 0x18($sp)
/* 16C0 */ mtc1   $v0, $f4
/* 16C4 */ addiu  $t6, $zero, 0x28
/* 16C8 */ lw     $at, GOT_ro($gp)
/* 16CC */ cvt.s.w $f6, $f4
/* 16D0 */ lui    $a3, 0x108
/* 16D4 */ lwc1   $f8, %lo(ro_1B0)($at)
/* 16D8 */ addiu  $t7, $zero, 0x60
/* 16DC */ addiu  $t8, $zero, 0x5A
/* 16E0 */ sw     $t6, 0x4C($sp)
/* 16E4 */ swc1   $f6, 0x7C($sp)
/* 16E8 */ ori    $a3, $a3, 0x200
/* 16EC */ sh     $t7, 0x86($sp)
/* 16F0 */ sb     $t8, 0xA4($sp)
/* 16F4 */ b      .L1D0C
/* 16F8 */ swc1   $f8, 0x80($sp)
.L16FC:
/* 16FC */ lwc1   $f10, 0xC($a2)
/* 1700 */ lw     $t9, GOT_func_800155C4($gp)
/* 1704 */ addiu  $a0, $zero, 0x5
/* 1708 */ swc1   $f10, 0x74($sp)
/* 170C */ lwc1   $f16, 0x10($a2)
/* 1710 */ addiu  $a1, $zero, 0x19
/* 1714 */ swc1   $f16, 0x78($sp)
/* 1718 */ lwc1   $f18, 0x14($a2)
/* 171C */ sw     $a2, 0xB0($sp)
/* 1720 */ jalr   $t9
/* 1724 */ swc1   $f18, 0x7C($sp)
/* 1728 */ lw     $gp, 0x18($sp)
/* 172C */ mtc1   $v0, $f4
/* 1730 */ lw     $a2, 0xB0($sp)
/* 1734 */ lw     $at, GOT_ro($gp)
/* 1738 */ cvt.s.w $f6, $f4
/* 173C */ lwc1   $f16, 0x8($a2)
/* 1740 */ lwc1   $f8, %lo(ro_1B4)($at)
/* 1744 */ lui    $t2, 0x48
/* 1748 */ addiu  $t9, $zero, 0x1E0
/* 174C */ ori    $a3, $t2, 0x14
/* 1750 */ mul.s  $f10, $f6, $f8
/* 1754 */ addiu  $t3, $zero, 0xDF
/* 1758 */ sw     $t9, 0x4C($sp)
/* 175C */ sb     $zero, 0xA5($sp)
/* 1760 */ sw     $a3, 0x88($sp)
/* 1764 */ sh     $t3, 0x86($sp)
/* 1768 */ add.s  $f18, $f10, $f16
/* 176C */ b      .L1D0C
/* 1770 */ swc1   $f18, 0x80($sp)
.L1774:
/* 1774 */ lw     $t9, GOT_func_800155C4($gp)
/* 1778 */ addiu  $a0, $zero, -0x1E
/* 177C */ addiu  $a1, $zero, 0x1E
/* 1780 */ jalr   $t9
/* 1784 */ nop
/* 1788 */ lw     $gp, 0x18($sp)
/* 178C */ mtc1   $v0, $f4
/* 1790 */ addiu  $a0, $zero, -0x5
/* 1794 */ lw     $at, GOT_ro($gp)
/* 1798 */ cvt.s.w $f6, $f4
/* 179C */ lw     $t9, GOT_func_800155C4($gp)
/* 17A0 */ lwc1   $f8, %lo(ro_1B8)($at)
/* 17A4 */ addiu  $a1, $zero, 0xA
/* 17A8 */ mul.s  $f10, $f6, $f8
/* 17AC */ jalr   $t9
/* 17B0 */ swc1   $f10, 0x68($sp)
/* 17B4 */ lw     $gp, 0x18($sp)
/* 17B8 */ mtc1   $v0, $f16
/* 17BC */ addiu  $a0, $zero, -0x1E
/* 17C0 */ lw     $at, GOT_ro($gp)
/* 17C4 */ cvt.s.w $f18, $f16
/* 17C8 */ lw     $t9, GOT_func_800155C4($gp)
/* 17CC */ lwc1   $f4, %lo(ro_1BC)($at)
/* 17D0 */ addiu  $a1, $zero, 0x1E
/* 17D4 */ mul.s  $f6, $f18, $f4
/* 17D8 */ jalr   $t9
/* 17DC */ swc1   $f6, 0x6C($sp)
/* 17E0 */ lw     $gp, 0x18($sp)
/* 17E4 */ mtc1   $v0, $f8
/* 17E8 */ mtc1   $zero, $f4
/* 17EC */ lw     $at, GOT_ro($gp)
/* 17F0 */ cvt.s.w $f10, $f8
/* 17F4 */ lw     $t9, GOT_func_800155C4($gp)
/* 17F8 */ lwc1   $f16, %lo(ro_1C0)($at)
/* 17FC */ addiu  $a0, $zero, 0xA
/* 1800 */ addiu  $a1, $zero, 0x1E
/* 1804 */ swc1   $f4, 0x74($sp)
/* 1808 */ mul.s  $f18, $f10, $f16
/* 180C */ jalr   $t9
/* 1810 */ swc1   $f18, 0x70($sp)
/* 1814 */ lw     $gp, 0x18($sp)
/* 1818 */ mtc1   $v0, $f6
/* 181C */ mtc1   $zero, $f10
/* 1820 */ lw     $at, GOT_ro($gp)
/* 1824 */ cvt.s.w $f8, $f6
/* 1828 */ addiu  $t4, $zero, 0x32
/* 182C */ lwc1   $f16, %lo(ro_1C4)($at)
/* 1830 */ lui    $a3, 0x8A00
/* 1834 */ addiu  $t5, $zero, 0x60
/* 1838 */ addiu  $t1, $zero, 0x7F00
/* 183C */ addiu  $t0, $zero, 0x6400
/* 1840 */ addiu  $t6, $zero, 0x5A00
/* 1844 */ addiu  $t7, $zero, 0x20
/* 1848 */ addiu  $t8, $zero, 0x7F
/* 184C */ swc1   $f8, 0x78($sp)
/* 1850 */ sw     $t4, 0x4C($sp)
/* 1854 */ ori    $a3, $a3, 0x208
/* 1858 */ sh     $t5, 0x86($sp)
/* 185C */ sw     $t6, 0x90($sp)
/* 1860 */ sw     $zero, 0x94($sp)
/* 1864 */ sw     $zero, 0x98($sp)
/* 1868 */ sw     $t7, 0x8C($sp)
/* 186C */ sb     $t8, 0xA4($sp)
/* 1870 */ sh     $t0, 0x9E($sp)
/* 1874 */ sh     $t1, 0x9C($sp)
/* 1878 */ sh     $zero, 0xA0($sp)
/* 187C */ swc1   $f10, 0x7C($sp)
/* 1880 */ b      .L1D0C
/* 1884 */ swc1   $f16, 0x80($sp)
.L1888:
/* 1888 */ lw     $at, GOT_ro($gp)
/* 188C */ addiu  $t9, $zero, 0x32
/* 1890 */ lui    $a3, 0x18
/* 1894 */ lwc1   $f18, %lo(ro_1C8)($at)
/* 1898 */ lui    $t2, 0x100
/* 189C */ addiu  $t3, $zero, 0x2B
/* 18A0 */ addiu  $t4, $zero, 0x9D
/* 18A4 */ sw     $t9, 0x4C($sp)
/* 18A8 */ ori    $a3, $a3, 0x200
/* 18AC */ sw     $t2, 0x8C($sp)
/* 18B0 */ sh     $t3, 0x86($sp)
/* 18B4 */ sb     $t4, 0xA4($sp)
/* 18B8 */ b      .L1D0C
/* 18BC */ swc1   $f18, 0x80($sp)
.L18C0:
/* 18C0 */ lw     $t9, GOT_func_800155C4($gp)
/* 18C4 */ addiu  $a0, $zero, -0x28
/* 18C8 */ addiu  $a1, $zero, 0x28
/* 18CC */ jalr   $t9
/* 18D0 */ nop
/* 18D4 */ lw     $gp, 0x18($sp)
/* 18D8 */ mtc1   $v0, $f4
/* 18DC */ addiu  $a0, $zero, 0xA
/* 18E0 */ lw     $at, GOT_ro($gp)
/* 18E4 */ cvt.s.w $f6, $f4
/* 18E8 */ lw     $t9, GOT_func_800155C4($gp)
/* 18EC */ lwc1   $f8, %lo(ro_1CC)($at)
/* 18F0 */ addiu  $a1, $zero, 0x50
/* 18F4 */ mul.s  $f10, $f6, $f8
/* 18F8 */ jalr   $t9
/* 18FC */ swc1   $f10, 0x68($sp)
/* 1900 */ lw     $gp, 0x18($sp)
/* 1904 */ mtc1   $v0, $f16
/* 1908 */ addiu  $a0, $zero, -0x28
/* 190C */ lw     $at, GOT_ro($gp)
/* 1910 */ cvt.s.w $f18, $f16
/* 1914 */ lw     $t9, GOT_func_800155C4($gp)
/* 1918 */ lwc1   $f4, %lo(ro_1D0)($at)
/* 191C */ addiu  $a1, $zero, 0x28
/* 1920 */ mul.s  $f6, $f18, $f4
/* 1924 */ jalr   $t9
/* 1928 */ swc1   $f6, 0x6C($sp)
/* 192C */ lw     $gp, 0x18($sp)
/* 1930 */ mtc1   $v0, $f8
/* 1934 */ addiu  $a0, $zero, 0x5
/* 1938 */ lw     $at, GOT_ro($gp)
/* 193C */ cvt.s.w $f10, $f8
/* 1940 */ lw     $t9, GOT_func_800155C4($gp)
/* 1944 */ lwc1   $f16, %lo(ro_1D4)($at)
/* 1948 */ addiu  $a1, $zero, 0x19
/* 194C */ mul.s  $f18, $f10, $f16
/* 1950 */ jalr   $t9
/* 1954 */ swc1   $f18, 0x70($sp)
/* 1958 */ lw     $gp, 0x18($sp)
/* 195C */ mtc1   $v0, $f4
/* 1960 */ addiu  $a0, $zero, 0x64
/* 1964 */ lw     $at, GOT_ro($gp)
/* 1968 */ cvt.s.w $f6, $f4
/* 196C */ lw     $t9, GOT_func_800155C4($gp)
/* 1970 */ lwc1   $f8, %lo(ro_1D8)($at)
/* 1974 */ addiu  $a1, $zero, 0x78
/* 1978 */ mul.s  $f10, $f6, $f8
/* 197C */ jalr   $t9
/* 1980 */ swc1   $f10, 0x80($sp)
/* 1984 */ lw     $gp, 0x18($sp)
/* 1988 */ sw     $v0, 0x4C($sp)
/* 198C */ or     $a0, $zero, $zero
/* 1990 */ lw     $t9, GOT_func_800155C4($gp)
/* 1994 */ ori    $a1, $zero, 0xFFFF
/* 1998 */ jalr   $t9
/* 199C */ nop
/* 19A0 */ lw     $gp, 0x18($sp)
/* 19A4 */ sh     $v0, 0x50($sp)
/* 19A8 */ or     $a0, $zero, $zero
/* 19AC */ lw     $t9, GOT_func_800155C4($gp)
/* 19B0 */ ori    $a1, $zero, 0xFFFF
/* 19B4 */ jalr   $t9
/* 19B8 */ nop
/* 19BC */ lw     $gp, 0x18($sp)
/* 19C0 */ sh     $v0, 0x52($sp)
/* 19C4 */ or     $a0, $zero, $zero
/* 19C8 */ lw     $t9, GOT_func_800155C4($gp)
/* 19CC */ ori    $a1, $zero, 0xFFFF
/* 19D0 */ jalr   $t9
/* 19D4 */ nop
/* 19D8 */ lw     $gp, 0x18($sp)
/* 19DC */ sh     $v0, 0x50($sp)
/* 19E0 */ addiu  $a0, $zero, 0xE6
/* 19E4 */ lw     $t9, GOT_func_800155C4($gp)
/* 19E8 */ addiu  $a1, $zero, 0x320
/* 19EC */ jalr   $t9
/* 19F0 */ nop
/* 19F4 */ mtc1   $v0, $f16
/* 19F8 */ lw     $gp, 0x18($sp)
/* 19FC */ addiu  $a0, $zero, 0xE6
/* 1A00 */ cvt.s.w $f18, $f16
/* 1A04 */ lw     $t9, GOT_func_800155C4($gp)
/* 1A08 */ addiu  $a1, $zero, 0x320
/* 1A0C */ jalr   $t9
/* 1A10 */ swc1   $f18, 0x5C($sp)
/* 1A14 */ mtc1   $v0, $f4
/* 1A18 */ lw     $gp, 0x18($sp)
/* 1A1C */ addiu  $a0, $zero, 0xE6
/* 1A20 */ cvt.s.w $f6, $f4
/* 1A24 */ lw     $t9, GOT_func_800155C4($gp)
/* 1A28 */ addiu  $a1, $zero, 0x320
/* 1A2C */ jalr   $t9
/* 1A30 */ swc1   $f6, 0x60($sp)
/* 1A34 */ mtc1   $v0, $f8
/* 1A38 */ lw     $gp, 0x18($sp)
/* 1A3C */ lui    $t5, 0x100
/* 1A40 */ cvt.s.w $f10, $f8
/* 1A44 */ lw     $t9, GOT_func_800155C4($gp)
/* 1A48 */ lui    $a3, 0x8600
/* 1A4C */ ori    $t5, $t5, 0x20
/* 1A50 */ ori    $a3, $a3, 0x8
/* 1A54 */ sw     $t5, 0x8C($sp)
/* 1A58 */ swc1   $f10, 0x64($sp)
/* 1A5C */ sw     $a3, 0x88($sp)
/* 1A60 */ or     $a0, $zero, $zero
/* 1A64 */ jalr   $t9
/* 1A68 */ addiu  $a1, $zero, 0x2EE0
/* 1A6C */ lw     $gp, 0x18($sp)
/* 1A70 */ addiu  $t1, $v0, 0x3CAF
/* 1A74 */ andi   $t6, $t1, 0xFFFF
/* 1A78 */ lw     $t9, GOT_func_800155C4($gp)
/* 1A7C */ sw     $t6, 0x90($sp)
/* 1A80 */ sh     $t1, 0x9C($sp)
/* 1A84 */ or     $a0, $zero, $zero
/* 1A88 */ jalr   $t9
/* 1A8C */ addiu  $a1, $zero, 0x2710
/* 1A90 */ lw     $gp, 0x18($sp)
/* 1A94 */ lw     $t7, 0x90($sp)
/* 1A98 */ addiu  $a0, $zero, 0x2710
/* 1A9C */ lw     $t9, GOT_func_800155C4($gp)
/* 1AA0 */ subu   $v1, $t7, $v0
/* 1AA4 */ andi   $t0, $v1, 0xFFFF
/* 1AA8 */ sw     $t0, 0x94($sp)
/* 1AAC */ sh     $t0, 0x9E($sp)
/* 1AB0 */ jalr   $t9
/* 1AB4 */ addiu  $a1, $zero, 0x3CAF
/* 1AB8 */ lw     $t9, 0x90($sp)
/* 1ABC */ addiu  $t3, $zero, 0x3A3
/* 1AC0 */ lw     $gp, 0x18($sp)
/* 1AC4 */ subu   $v1, $t9, $v0
/* 1AC8 */ andi   $a1, $v1, 0xFFFF
/* 1ACC */ sw     $a1, 0x98($sp)
/* 1AD0 */ sh     $t3, 0x86($sp)
/* 1AD4 */ sh     $a1, 0xA0($sp)
/* 1AD8 */ b      .L1D0C
/* 1ADC */ lw     $a3, 0x88($sp)
.L1AE0:
/* 1AE0 */ lw     $t9, GOT_func_800155C4($gp)
/* 1AE4 */ addiu  $a0, $zero, -0x28
/* 1AE8 */ addiu  $a1, $zero, 0x28
/* 1AEC */ jalr   $t9
/* 1AF0 */ nop
/* 1AF4 */ lw     $gp, 0x18($sp)
/* 1AF8 */ mtc1   $v0, $f16
/* 1AFC */ addiu  $a0, $zero, 0xA
/* 1B00 */ lw     $at, GOT_ro($gp)
/* 1B04 */ cvt.s.w $f18, $f16
/* 1B08 */ lw     $t9, GOT_func_800155C4($gp)
/* 1B0C */ lwc1   $f4, %lo(ro_1DC)($at)
/* 1B10 */ addiu  $a1, $zero, 0x50
/* 1B14 */ mul.s  $f6, $f18, $f4
/* 1B18 */ jalr   $t9
/* 1B1C */ swc1   $f6, 0x68($sp)
/* 1B20 */ lw     $gp, 0x18($sp)
/* 1B24 */ mtc1   $v0, $f8
/* 1B28 */ addiu  $a0, $zero, -0x28
/* 1B2C */ lw     $at, GOT_ro($gp)
/* 1B30 */ cvt.s.w $f10, $f8
/* 1B34 */ lw     $t9, GOT_func_800155C4($gp)
/* 1B38 */ lwc1   $f16, %lo(ro_1E0)($at)
/* 1B3C */ addiu  $a1, $zero, 0x28
/* 1B40 */ mul.s  $f18, $f10, $f16
/* 1B44 */ jalr   $t9
/* 1B48 */ swc1   $f18, 0x6C($sp)
/* 1B4C */ lw     $gp, 0x18($sp)
/* 1B50 */ mtc1   $v0, $f4
/* 1B54 */ addiu  $a0, $zero, 0x5
/* 1B58 */ lw     $at, GOT_ro($gp)
/* 1B5C */ cvt.s.w $f6, $f4
/* 1B60 */ lw     $t9, GOT_func_800155C4($gp)
/* 1B64 */ lwc1   $f8, %lo(ro_1E4)($at)
/* 1B68 */ addiu  $a1, $zero, 0x1E
/* 1B6C */ mul.s  $f10, $f6, $f8
/* 1B70 */ jalr   $t9
/* 1B74 */ swc1   $f10, 0x70($sp)
/* 1B78 */ mtc1   $v0, $f16
/* 1B7C */ lw     $gp, 0x18($sp)
/* 1B80 */ addiu  $a0, $zero, 0x5
/* 1B84 */ cvt.s.w $f18, $f16
/* 1B88 */ lw     $t9, GOT_func_800155C4($gp)
/* 1B8C */ addiu  $a1, $zero, 0x19
/* 1B90 */ jalr   $t9
/* 1B94 */ swc1   $f18, 0x78($sp)
/* 1B98 */ lw     $gp, 0x18($sp)
/* 1B9C */ mtc1   $v0, $f4
/* 1BA0 */ addiu  $a0, $zero, 0x64
/* 1BA4 */ lw     $at, GOT_ro($gp)
/* 1BA8 */ cvt.s.w $f6, $f4
/* 1BAC */ lw     $t9, GOT_func_800155C4($gp)
/* 1BB0 */ lwc1   $f8, %lo(ro_1E8)($at)
/* 1BB4 */ addiu  $a1, $zero, 0x78
/* 1BB8 */ mul.s  $f10, $f6, $f8
/* 1BBC */ jalr   $t9
/* 1BC0 */ swc1   $f10, 0x80($sp)
/* 1BC4 */ lw     $gp, 0x18($sp)
/* 1BC8 */ sw     $v0, 0x4C($sp)
/* 1BCC */ or     $a0, $zero, $zero
/* 1BD0 */ lw     $t9, GOT_func_800155C4($gp)
/* 1BD4 */ ori    $a1, $zero, 0xFFFF
/* 1BD8 */ jalr   $t9
/* 1BDC */ nop
/* 1BE0 */ lw     $gp, 0x18($sp)
/* 1BE4 */ sh     $v0, 0x50($sp)
/* 1BE8 */ or     $a0, $zero, $zero
/* 1BEC */ lw     $t9, GOT_func_800155C4($gp)
/* 1BF0 */ ori    $a1, $zero, 0xFFFF
/* 1BF4 */ jalr   $t9
/* 1BF8 */ nop
/* 1BFC */ lw     $gp, 0x18($sp)
/* 1C00 */ sh     $v0, 0x52($sp)
/* 1C04 */ or     $a0, $zero, $zero
/* 1C08 */ lw     $t9, GOT_func_800155C4($gp)
/* 1C0C */ ori    $a1, $zero, 0xFFFF
/* 1C10 */ jalr   $t9
/* 1C14 */ nop
/* 1C18 */ lw     $gp, 0x18($sp)
/* 1C1C */ sh     $v0, 0x50($sp)
/* 1C20 */ addiu  $a0, $zero, 0xE6
/* 1C24 */ lw     $t9, GOT_func_800155C4($gp)
/* 1C28 */ addiu  $a1, $zero, 0x320
/* 1C2C */ jalr   $t9
/* 1C30 */ nop
/* 1C34 */ mtc1   $v0, $f16
/* 1C38 */ lw     $gp, 0x18($sp)
/* 1C3C */ addiu  $a0, $zero, 0xE6
/* 1C40 */ cvt.s.w $f18, $f16
/* 1C44 */ lw     $t9, GOT_func_800155C4($gp)
/* 1C48 */ addiu  $a1, $zero, 0x320
/* 1C4C */ jalr   $t9
/* 1C50 */ swc1   $f18, 0x5C($sp)
/* 1C54 */ mtc1   $v0, $f4
/* 1C58 */ lw     $gp, 0x18($sp)
/* 1C5C */ addiu  $a0, $zero, 0xE6
/* 1C60 */ cvt.s.w $f6, $f4
/* 1C64 */ lw     $t9, GOT_func_800155C4($gp)
/* 1C68 */ addiu  $a1, $zero, 0x320
/* 1C6C */ jalr   $t9
/* 1C70 */ swc1   $f6, 0x60($sp)
/* 1C74 */ mtc1   $v0, $f8
/* 1C78 */ lw     $gp, 0x18($sp)
/* 1C7C */ lui    $t4, 0x100
/* 1C80 */ cvt.s.w $f10, $f8
/* 1C84 */ lw     $t9, GOT_func_800155C4($gp)
/* 1C88 */ lui    $a3, 0x8600
/* 1C8C */ ori    $t4, $t4, 0x20
/* 1C90 */ ori    $a3, $a3, 0x8
/* 1C94 */ sw     $t4, 0x8C($sp)
/* 1C98 */ swc1   $f10, 0x64($sp)
/* 1C9C */ sw     $a3, 0x88($sp)
/* 1CA0 */ or     $a0, $zero, $zero
/* 1CA4 */ jalr   $t9
/* 1CA8 */ addiu  $a1, $zero, 0x2EE0
/* 1CAC */ lw     $gp, 0x18($sp)
/* 1CB0 */ addiu  $t1, $v0, 0x3CAF
/* 1CB4 */ andi   $t5, $t1, 0xFFFF
/* 1CB8 */ lw     $t9, GOT_func_800155C4($gp)
/* 1CBC */ addiu  $t0, $zero, 0x7530
/* 1CC0 */ sw     $t5, 0x90($sp)
/* 1CC4 */ sw     $t0, 0x94($sp)
/* 1CC8 */ sh     $t0, 0x9E($sp)
/* 1CCC */ sh     $t1, 0x9C($sp)
/* 1CD0 */ addiu  $a0, $zero, 0x2710
/* 1CD4 */ jalr   $t9
/* 1CD8 */ addiu  $a1, $zero, 0x3CAF
/* 1CDC */ lw     $t6, 0x90($sp)
/* 1CE0 */ addiu  $t8, $zero, 0x3A3
/* 1CE4 */ lw     $gp, 0x18($sp)
/* 1CE8 */ subu   $v1, $t6, $v0
/* 1CEC */ andi   $a1, $v1, 0xFFFF
/* 1CF0 */ sw     $a1, 0x98($sp)
/* 1CF4 */ sh     $t8, 0x86($sp)
/* 1CF8 */ sh     $a1, 0xA0($sp)
/* 1CFC */ b      .L1D0C
/* 1D00 */ lw     $a3, 0x88($sp)
.L1D04:
/* 1D04 */ b      .L1DD4
/* 1D08 */ addiu  $v0, $zero, -0x1
.L1D0C:
/* 1D0C */ lw     $t9, 0xB4($sp)
/* 1D10 */ or     $a3, $a3, $t9
/* 1D14 */ andi   $v0, $a3, 0x1
/* 1D18 */ beqz   $v0, .L1D38
/* 1D1C */ sw     $a3, 0x88($sp)
/* 1D20 */ andi   $t2, $a3, 0x2
/* 1D24 */ beqz   $t2, .L1D38
/* 1D28 */ sw     $a3, 0x88($sp)
/* 1D2C */ xori   $t3, $a3, 0x2
/* 1D30 */ andi   $v0, $t3, 0x1
/* 1D34 */ sw     $t3, 0x88($sp)
.L1D38:
/* 1D38 */ beqz   $v0, .L1DB0
/* 1D3C */ lw     $t4, 0x24($sp)
/* 1D40 */ beqz   $t4, .L1D7C
/* 1D44 */ lw     $t5, 0x44($sp)
/* 1D48 */ lwc1   $f16, 0x74($sp)
/* 1D4C */ lwc1   $f18, 0x5C($sp)
/* 1D50 */ lwc1   $f6, 0x78($sp)
/* 1D54 */ lwc1   $f8, 0x60($sp)
/* 1D58 */ add.s  $f4, $f16, $f18
/* 1D5C */ lwc1   $f18, 0x64($sp)
/* 1D60 */ lwc1   $f16, 0x7C($sp)
/* 1D64 */ add.s  $f10, $f6, $f8
/* 1D68 */ swc1   $f4, 0x74($sp)
/* 1D6C */ add.s  $f4, $f16, $f18
/* 1D70 */ swc1   $f10, 0x78($sp)
/* 1D74 */ b      .L1DB0
/* 1D78 */ swc1   $f4, 0x7C($sp)
.L1D7C:
/* 1D7C */ beqz   $t5, .L1DB0
/* 1D80 */ lwc1   $f6, 0x74($sp)
/* 1D84 */ lwc1   $f8, 0x18($t5)
/* 1D88 */ lwc1   $f16, 0x78($sp)
/* 1D8C */ add.s  $f10, $f6, $f8
/* 1D90 */ lwc1   $f6, 0x7C($sp)
/* 1D94 */ swc1   $f10, 0x74($sp)
/* 1D98 */ lwc1   $f18, 0x1C($t5)
/* 1D9C */ add.s  $f4, $f16, $f18
/* 1DA0 */ swc1   $f4, 0x78($sp)
/* 1DA4 */ lwc1   $f8, 0x20($t5)
/* 1DA8 */ add.s  $f10, $f6, $f8
/* 1DAC */ swc1   $f10, 0x7C($sp)
.L1DB0:
/* 1DB0 */ lw     $t6, GOT_D_8008C9B4($gp)
/* 1DB4 */ addiu  $a0, $sp, 0x44
/* 1DB8 */ addiu  $a1, $zero, -0x1
/* 1DBC */ lw     $t6, 0x0($t6)
/* 1DC0 */ lw     $t7, 0x0($t6)
/* 1DC4 */ lw     $t9, 0x8($t7)  # D_8008C9B4[1]
/* 1DC8 */ jalr   $t9
/* 1DCC */ nop
/* 1DD0 */ lw     $gp, 0x18($sp)
.L1DD4:
/* 1DD4 */ lw     $ra, 0x1C($sp)
/* 1DD8 */ addiu  $sp, $sp, 0xA8
/* 1DDC */ jr     $ra
/* 1DE0 */ nop
/* 1DE4 */ nop
/* 1DE8 */ nop
/* 1DEC */ nop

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
    .gpword .L384
    .gpword .L414
    .gpword .L4C4
    .gpword .L550
    .gpword .L588
    .gpword .L76C
    .gpword .L838
    .gpword .L8D4
    .gpword .L92C
    .gpword .L9B4
    .gpword .LA08
    .gpword .LA78
    .gpword .LB20
    .gpword .LCC8
    .gpword .LFCC
    .gpword .L1D04
    .gpword .L1D04
    .gpword .L1D04
    .gpword .L1D04
    .gpword .L1D04
    .gpword .L1D04
    .gpword .L1D04
    .gpword .L12D0
    .gpword .L1D04
    .gpword .L139C
    .gpword .L144C
    .gpword .L1520
    .gpword .L15F8
    .gpword .L16FC
    .gpword .L1774
    .gpword .L1D04
    .gpword .L1D04
    .gpword .L1D04
    .gpword .L1D04
    .gpword .L1888
    .gpword .L18C0
    .gpword .L1AE0
ro_B0:
    .word 0x3A51B717  # 0.0008f
ro_B4:
    .word 0x3912CCF7  # 0.00014f
ro_B8:
    .word 0x3CA3D70A  # 0.02f
ro_BC:
    .word 0x3CCCCCCD  # 0.025f
ro_C0:
    .word 0x3B83126F  # 0.004f
ro_C4:
    .word 0x3B03126F  # 0.002f
ro_C8:
    .word 0x3B83126F  # 0.004f
ro_CC:
    .word 0x38D1B717  # 0.0001f
ro_D0:
    .word 0x3C70068E  # 0.01465f
ro_D4:
    .word 0x3FF33333  # 1.9f
ro_D8:
    .word 0x3BA3D70A  # 0.005f
ro_DC:
    .word 0x3A83126F  # 0.001f
ro_E0:
    .word 0x3DA3D70A  # 0.08f
ro_E4:
    .word 0x3C23D70A  # 0.01f
ro_E8:
    .word 0x3C23D70A  # 0.01f
ro_EC:
    .word 0x3BAA64C3  # 0.0052f
ro_F0:
    .word 0x3C70068E  # 0.01465f
ro_F4:
    .word 0x3AC49BA6  # 0.0015f
ro_F8:
    .word 0x3BA3D70A  # 0.005f
ro_FC:
    .word 0x3CA3D70A  # 0.02f
ro_100:
    .word 0x3CA3D70A  # 0.02f
ro_104:
    .word 0x3CA3D70A  # 0.02f
ro_108:
    .word 0x39D1B717  # 0.0004f
ro_10C:
    .word 0x3CA3D70A  # 0.02f
ro_110:
    .word 0x3D23D70A  # 0.04f
ro_114:
    .word 0x3CA3D70A  # 0.02f
ro_118:
    .word 0x3CA3D70A  # 0.02f
ro_11C:
    .word 0x3CA3D70A  # 0.02f
ro_120:
    .word 0x3BA3D70A  # 0.005f
ro_124:
    .word 0x3CA3D70A  # 0.02f
ro_128:
    .word 0x3CA3D70A  # 0.02f
ro_12C:
    .word 0x3CA3D70A  # 0.02f
ro_130:
    .word 0x39D1B717  # 0.0004f
ro_134:
    .word 0x3B449BA6  # 0.003f
ro_138:
    .word 0x3CA3D70A  # 0.02f
ro_13C:
    .word 0x3D23D70A  # 0.04f
ro_140:
    .word 0x3CA3D70A  # 0.02f
ro_144:
    .word 0x3CA3D70A  # 0.02f
ro_148:
    .word 0x3CA3D70A  # 0.02f
ro_14C:
    .word 0x3BA3D70A  # 0.005f
ro_150:
    .word 0x3CA3D70A  # 0.02f
ro_154:
    .word 0x3CA3D70A  # 0.02f
ro_158:
    .word 0x3CA3D70A  # 0.02f
ro_15C:
    .word 0x39D1B717  # 0.0004f
ro_160:
    .word 0x3B449BA6  # 0.003f
ro_164:
    .word 0x3CA3D70A  # 0.02f
ro_168:
    .word 0x3CA3D70A  # 0.02f
ro_16C:
    .word 0x3CA3D70A  # 0.02f
ro_170:
    .word 0x38D1B717  # 0.0001f
ro_174:
    .word 0x3CA3D70A  # 0.02f
ro_178:
    .word 0x3C449BA6  # 0.012f
ro_17C:
    .word 0x3CA3D70A  # 0.02f
ro_180:
    .word 0x3AC49BA6  # 0.0015f
ro_184:
    .word 0x3CA3D70A  # 0.02f
ro_188:
    .word 0x3CA3D70A  # 0.02f
ro_18C:
    .word 0x3CA3D70A  # 0.02f
ro_190:
    .word 0x391D4952  # 0.00015f
ro_194:
    .word 0x3CA3D70A  # 0.02f
ro_198:
    .word 0x3C449BA6  # 0.012f
ro_19C:
    .word 0x3CA3D70A  # 0.02f
ro_1A0:
    .word 0x391D4952  # 0.00015f
ro_1A4:
    .word 0x3CA3D70A  # 0.02f
ro_1A8:
    .word 0x3CA3D70A  # 0.02f
ro_1AC:
    .word 0x3CA3D70A  # 0.02f
ro_1B0:
    .word 0x3BA3D70A  # 0.005f
ro_1B4:
    .word 0x3A83126F  # 0.001f
ro_1B8:
    .word 0x3CA3D70A  # 0.02f
ro_1BC:
    .word 0x3CA3D70A  # 0.02f
ro_1C0:
    .word 0x3CA3D70A  # 0.02f
ro_1C4:
    .word 0x3C23D70A  # 0.01f
ro_1C8:
    .word 0x3CCCCCCD  # 0.025f
ro_1CC:
    .word 0x3B83126F  # 0.004f
ro_1D0:
    .word 0x3B03126F  # 0.002f
ro_1D4:
    .word 0x3B83126F  # 0.004f
ro_1D8:
    .word 0x38D1B717  # 0.0001f
ro_1DC:
    .word 0x3B83126F  # 0.004f
ro_1E0:
    .word 0x3B03126F  # 0.002f
ro_1E4:
    .word 0x3B83126F  # 0.004f
ro_1E8:
    .word 0x38D1B717  # 0.0001f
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
