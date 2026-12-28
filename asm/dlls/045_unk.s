# DLL 45 (id 0x2D): unk
# text 0xE40, rodata 0xE0, data 0x0, bss 0x20
.include "dll.inc"

dll_header 3, 1, 0
dll_ctor   dll45_ctor
dll_dtor   dll45_dtor
dll_export dll45_func_18  # 0
dll_export dll45_func_2C  # 1
dll_export dll45_func_20  # 2
dll_header_end

dll_got
got_import func_800155C4, 0x10
got_import func_80015DAC, 0x14
got_import D_8008C9B4, 0x18
dll_gp_relocs
    .word dll45_func_2C
dll_data_relocs
dll_got_end

dll_text

glabel dll45_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel dll45_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel dll45_func_18
/* 0018 */ jr     $ra
/* 001C */ nop

# export 2
glabel dll45_func_20
/* 0020 */ sw     $a0, 0x0($sp)
/* 0024 */ jr     $ra
/* 0028 */ nop

# export 1
glabel dll45_func_2C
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
/* 0054 */ bnel   $t6, $zero, .L68
/* 0058 */ lui    $a3, 0x20
/* 005C */ b      .LE30
/* 0060 */ addiu  $v0, $zero, -0x1
/* 0064 */ lui    $a3, 0x20
.L68:
/* 0068 */ and    $t8, $t7, $a3
/* 006C */ beqz   $t8, .LC4
/* 0070 */ sw     $t8, 0x24($sp)
/* 0074 */ bnel   $a2, $zero, .L88
/* 0078 */ lwc1   $f4, 0xC($a2)
/* 007C */ b      .LE30
/* 0080 */ addiu  $v0, $zero, -0x1
/* 0084 */ lwc1   $f4, 0xC($a2)
.L88:
/* 0088 */ lb     $t2, 0xBB($sp)
/* 008C */ swc1   $f4, 0x5C($sp)
/* 0090 */ lwc1   $f6, 0x10($a2)
/* 0094 */ swc1   $f6, 0x60($sp)
/* 0098 */ lwc1   $f8, 0x14($a2)
/* 009C */ swc1   $f8, 0x64($sp)
/* 00A0 */ lwc1   $f10, 0x8($a2)
/* 00A4 */ swc1   $f10, 0x58($sp)
/* 00A8 */ lh     $t9, 0x4($a2)
/* 00AC */ sh     $t9, 0x54($sp)
/* 00B0 */ lh     $t0, 0x2($a2)
/* 00B4 */ sh     $t0, 0x52($sp)
/* 00B8 */ lh     $t1, 0x0($a2)
/* 00BC */ sb     $t2, 0xA6($sp)
/* 00C0 */ sh     $t1, 0x50($sp)
.LC4:
/* 00C4 */ mtc1   $zero, $f0
/* 00C8 */ lw     $t3, 0xA8($sp)
/* 00CC */ addiu  $t2, $a1, -0x47E
/* 00D0 */ addiu  $t4, $zero, -0x1
/* 00D4 */ addiu  $t5, $zero, 0xFF
/* 00D8 */ ori    $t6, $zero, 0xFFFF
/* 00DC */ ori    $t7, $zero, 0xFFFF
/* 00E0 */ ori    $t8, $zero, 0xFFFF
/* 00E4 */ ori    $t9, $zero, 0xFFFF
/* 00E8 */ ori    $t0, $zero, 0xFFFF
/* 00EC */ ori    $t1, $zero, 0xFFFF
/* 00F0 */ sltiu  $at, $t2, 0xF
/* 00F4 */ or     $v1, $zero, $zero
/* 00F8 */ sw     $zero, 0x8C($sp)
/* 00FC */ sb     $a1, 0xA2($sp)
/* 0100 */ sw     $zero, 0x4C($sp)
/* 0104 */ sw     $t4, 0x48($sp)
/* 0108 */ sb     $t5, 0xA4($sp)
/* 010C */ sb     $zero, 0xA5($sp)
/* 0110 */ sh     $zero, 0x86($sp)
/* 0114 */ sh     $t6, 0x9C($sp)
/* 0118 */ sh     $t7, 0x9E($sp)
/* 011C */ sh     $t8, 0xA0($sp)
/* 0120 */ sw     $t9, 0x90($sp)
/* 0124 */ sw     $t0, 0x94($sp)
/* 0128 */ sw     $t1, 0x98($sp)
/* 012C */ sw     $zero, 0x88($sp)
/* 0130 */ sw     $t3, 0x44($sp)
/* 0134 */ swc1   $f0, 0x74($sp)
/* 0138 */ swc1   $f0, 0x78($sp)
/* 013C */ swc1   $f0, 0x7C($sp)
/* 0140 */ swc1   $f0, 0x68($sp)
/* 0144 */ swc1   $f0, 0x6C($sp)
/* 0148 */ swc1   $f0, 0x70($sp)
/* 014C */ beqz   $at, .LD60
/* 0150 */ swc1   $f0, 0x80($sp)
/* 0154 */ lw     $at, GOT_ro($gp)
/* 0158 */ sll    $t2, $t2, 2
/* 015C */ addu   $at, $at, $t2
/* 0160 */ lw     $t2, %lo(jtbl_0)($at)
/* 0164 */ addu   $t2, $t2, $gp
/* 0168 */ jr     $t2
/* 016C */ nop
.L170:
/* 0170 */ lw     $at, GOT_ro($gp)
/* 0174 */ lw     $t9, GOT_func_800155C4($gp)
/* 0178 */ addiu  $a0, $zero, 0x32
/* 017C */ lwc1   $f16, %lo(ro_3C)($at)
/* 0180 */ addiu  $a1, $zero, 0x3C
/* 0184 */ jalr   $t9
/* 0188 */ swc1   $f16, 0x80($sp)
/* 018C */ addiu  $t3, $zero, 0x4B
/* 0190 */ lui    $v1, 0x18
/* 0194 */ addiu  $t4, $zero, 0x159
/* 0198 */ lw     $gp, 0x18($sp)
/* 019C */ sw     $v0, 0x4C($sp)
/* 01A0 */ sb     $t3, 0xA4($sp)
/* 01A4 */ ori    $v1, $v1, 0x110
/* 01A8 */ b      .LD68
/* 01AC */ sh     $t4, 0x86($sp)
.L1B0:
/* 01B0 */ bnez   $a2, .L1E4
/* 01B4 */ nop
/* 01B8 */ lw     $v0, GOT_bss($gp)
/* 01BC */ lui    $at, 0x3F80
/* 01C0 */ mtc1   $at, $f18
/* 01C4 */ addiu  $a2, $v0, %lo(bss_0)
/* 01C8 */ swc1   $f0, 0xC($a2)
/* 01CC */ swc1   $f0, 0x10($a2)
/* 01D0 */ swc1   $f0, 0x14($a2)
/* 01D4 */ sh     $zero, 0x0($a2)
/* 01D8 */ sh     $zero, 0x2($a2)
/* 01DC */ sh     $zero, 0x4($a2)
/* 01E0 */ swc1   $f18, 0x8($a2)
.L1E4:
/* 01E4 */ lw     $t9, GOT_func_800155C4($gp)
/* 01E8 */ addiu  $a0, $zero, -0xA
/* 01EC */ addiu  $a1, $zero, 0xA
/* 01F0 */ jalr   $t9
/* 01F4 */ sw     $a2, 0xB0($sp)
/* 01F8 */ mtc1   $v0, $f4
/* 01FC */ lw     $gp, 0x18($sp)
/* 0200 */ addiu  $a0, $zero, -0xA
/* 0204 */ cvt.s.w $f6, $f4
/* 0208 */ lw     $t9, GOT_func_800155C4($gp)
/* 020C */ addiu  $a1, $zero, 0xA
/* 0210 */ jalr   $t9
/* 0214 */ swc1   $f6, 0x74($sp)
/* 0218 */ mtc1   $v0, $f8
/* 021C */ lw     $gp, 0x18($sp)
/* 0220 */ addiu  $a0, $zero, -0x64
/* 0224 */ cvt.s.w $f10, $f8
/* 0228 */ lw     $t9, GOT_func_800155C4($gp)
/* 022C */ addiu  $a1, $zero, 0x64
/* 0230 */ jalr   $t9
/* 0234 */ swc1   $f10, 0x7C($sp)
/* 0238 */ lw     $gp, 0x18($sp)
/* 023C */ lw     $a2, 0xB0($sp)
/* 0240 */ mtc1   $v0, $f6
/* 0244 */ lw     $at, GOT_ro($gp)
/* 0248 */ lwc1   $f18, 0x8($a2)
/* 024C */ cvt.s.w $f8, $f6
/* 0250 */ lwc1   $f16, %lo(ro_40)($at)
/* 0254 */ lw     $t9, GOT_func_800155C4($gp)
/* 0258 */ addiu  $a0, $zero, 0x28
/* 025C */ mul.s  $f4, $f16, $f18
/* 0260 */ addiu  $a1, $zero, 0x50
/* 0264 */ mul.s  $f10, $f8, $f4
/* 0268 */ jalr   $t9
/* 026C */ swc1   $f10, 0x68($sp)
/* 0270 */ lw     $gp, 0x18($sp)
/* 0274 */ lw     $a2, 0xB0($sp)
/* 0278 */ mtc1   $v0, $f8
/* 027C */ lw     $at, GOT_ro($gp)
/* 0280 */ lwc1   $f18, 0x8($a2)
/* 0284 */ cvt.s.w $f4, $f8
/* 0288 */ lwc1   $f16, %lo(ro_44)($at)
/* 028C */ lw     $t9, GOT_func_800155C4($gp)
/* 0290 */ addiu  $a0, $zero, -0x64
/* 0294 */ mul.s  $f6, $f16, $f18
/* 0298 */ addiu  $a1, $zero, 0x64
/* 029C */ mul.s  $f10, $f4, $f6
/* 02A0 */ jalr   $t9
/* 02A4 */ swc1   $f10, 0x6C($sp)
/* 02A8 */ lw     $gp, 0x18($sp)
/* 02AC */ lw     $a2, 0xB0($sp)
/* 02B0 */ mtc1   $v0, $f4
/* 02B4 */ lw     $at, GOT_ro($gp)
/* 02B8 */ lwc1   $f18, 0x8($a2)
/* 02BC */ cvt.s.w $f6, $f4
/* 02C0 */ lwc1   $f16, %lo(ro_48)($at)
/* 02C4 */ lw     $at, GOT_ro($gp)
/* 02C8 */ lui    $t6, 0x8108
/* 02CC */ mul.s  $f8, $f16, $f18
/* 02D0 */ lwc1   $f16, %lo(ro_4C)($at)
/* 02D4 */ addiu  $t5, $zero, 0x3C
/* 02D8 */ ori    $v1, $t6, 0x200
/* 02DC */ addiu  $t7, $zero, 0x2B
/* 02E0 */ addiu  $t8, $zero, 0x3C
/* 02E4 */ sw     $t5, 0x4C($sp)
/* 02E8 */ mul.s  $f10, $f6, $f8
/* 02EC */ sw     $v1, 0x88($sp)
/* 02F0 */ sh     $t7, 0x86($sp)
/* 02F4 */ sb     $t8, 0xA4($sp)
/* 02F8 */ swc1   $f16, 0x80($sp)
/* 02FC */ b      .LD68
/* 0300 */ swc1   $f10, 0x70($sp)
.L304:
/* 0304 */ bnez   $a2, .L338
/* 0308 */ nop
/* 030C */ lw     $v0, GOT_bss($gp)
/* 0310 */ lui    $at, 0x3F80
/* 0314 */ mtc1   $at, $f18
/* 0318 */ addiu  $a2, $v0, %lo(bss_0)
/* 031C */ swc1   $f0, 0xC($a2)
/* 0320 */ swc1   $f0, 0x10($a2)
/* 0324 */ swc1   $f0, 0x14($a2)
/* 0328 */ sh     $zero, 0x0($a2)
/* 032C */ sh     $zero, 0x2($a2)
/* 0330 */ sh     $zero, 0x4($a2)
/* 0334 */ swc1   $f18, 0x8($a2)
.L338:
/* 0338 */ lw     $t9, GOT_func_800155C4($gp)
/* 033C */ addiu  $a0, $zero, -0x64
/* 0340 */ addiu  $a1, $zero, 0x64
/* 0344 */ jalr   $t9
/* 0348 */ sw     $a2, 0xB0($sp)
/* 034C */ lw     $gp, 0x18($sp)
/* 0350 */ lw     $a2, 0xB0($sp)
/* 0354 */ mtc1   $v0, $f10
/* 0358 */ lw     $at, GOT_ro($gp)
/* 035C */ lwc1   $f6, 0x8($a2)
/* 0360 */ cvt.s.w $f16, $f10
/* 0364 */ lwc1   $f4, %lo(ro_50)($at)
/* 0368 */ lw     $t9, GOT_func_800155C4($gp)
/* 036C */ addiu  $a0, $zero, 0x14
/* 0370 */ mul.s  $f8, $f4, $f6
/* 0374 */ addiu  $a1, $zero, 0x50
/* 0378 */ mul.s  $f18, $f16, $f8
/* 037C */ jalr   $t9
/* 0380 */ swc1   $f18, 0x68($sp)
/* 0384 */ lw     $gp, 0x18($sp)
/* 0388 */ lw     $a2, 0xB0($sp)
/* 038C */ mtc1   $v0, $f16
/* 0390 */ lw     $at, GOT_ro($gp)
/* 0394 */ lwc1   $f6, 0x8($a2)
/* 0398 */ cvt.s.w $f8, $f16
/* 039C */ lwc1   $f4, %lo(ro_54)($at)
/* 03A0 */ lw     $t9, GOT_func_800155C4($gp)
/* 03A4 */ addiu  $a0, $zero, -0x64
/* 03A8 */ mul.s  $f10, $f4, $f6
/* 03AC */ addiu  $a1, $zero, 0x64
/* 03B0 */ mul.s  $f18, $f8, $f10
/* 03B4 */ jalr   $t9
/* 03B8 */ swc1   $f18, 0x6C($sp)
/* 03BC */ lw     $gp, 0x18($sp)
/* 03C0 */ lw     $a2, 0xB0($sp)
/* 03C4 */ mtc1   $v0, $f8
/* 03C8 */ lw     $at, GOT_ro($gp)
/* 03CC */ lwc1   $f6, 0x8($a2)
/* 03D0 */ cvt.s.w $f10, $f8
/* 03D4 */ lwc1   $f4, %lo(ro_58)($at)
/* 03D8 */ lw     $at, GOT_ro($gp)
/* 03DC */ lui    $t1, 0x300
/* 03E0 */ mul.s  $f16, $f4, $f6
/* 03E4 */ lwc1   $f4, %lo(ro_5C)($at)
/* 03E8 */ addiu  $t9, $zero, 0x3C
/* 03EC */ lui    $t0, 0x20
/* 03F0 */ ori    $v1, $t1, 0x200
/* 03F4 */ addiu  $t2, $zero, 0x185
/* 03F8 */ addiu  $t3, $zero, 0x7F
/* 03FC */ mul.s  $f18, $f10, $f16
/* 0400 */ sw     $t9, 0x4C($sp)
/* 0404 */ sw     $t0, 0x8C($sp)
/* 0408 */ sw     $v1, 0x88($sp)
/* 040C */ sh     $t2, 0x86($sp)
/* 0410 */ sb     $t3, 0xA4($sp)
/* 0414 */ swc1   $f4, 0x80($sp)
/* 0418 */ b      .LD68
/* 041C */ swc1   $f18, 0x70($sp)
.L420:
/* 0420 */ bnez   $a2, .L454
/* 0424 */ nop
/* 0428 */ lw     $v0, GOT_bss($gp)
/* 042C */ lui    $at, 0x3F80
/* 0430 */ mtc1   $at, $f6
/* 0434 */ addiu  $a2, $v0, %lo(bss_0)
/* 0438 */ swc1   $f0, 0xC($a2)
/* 043C */ swc1   $f0, 0x10($a2)
/* 0440 */ swc1   $f0, 0x14($a2)
/* 0444 */ sh     $zero, 0x0($a2)
/* 0448 */ sh     $zero, 0x2($a2)
/* 044C */ sh     $zero, 0x4($a2)
/* 0450 */ swc1   $f6, 0x8($a2)
.L454:
/* 0454 */ lw     $t9, GOT_func_800155C4($gp)
/* 0458 */ addiu  $a0, $zero, -0xA
/* 045C */ addiu  $a1, $zero, 0xA
/* 0460 */ jalr   $t9
/* 0464 */ sw     $a2, 0xB0($sp)
/* 0468 */ mtc1   $v0, $f8
/* 046C */ lw     $gp, 0x18($sp)
/* 0470 */ addiu  $a0, $zero, -0xA
/* 0474 */ cvt.s.w $f10, $f8
/* 0478 */ lw     $t9, GOT_func_800155C4($gp)
/* 047C */ addiu  $a1, $zero, 0xA
/* 0480 */ jalr   $t9
/* 0484 */ swc1   $f10, 0x74($sp)
/* 0488 */ mtc1   $v0, $f16
/* 048C */ lw     $gp, 0x18($sp)
/* 0490 */ addiu  $a0, $zero, -0x64
/* 0494 */ cvt.s.w $f18, $f16
/* 0498 */ lw     $t9, GOT_func_800155C4($gp)
/* 049C */ addiu  $a1, $zero, 0x64
/* 04A0 */ jalr   $t9
/* 04A4 */ swc1   $f18, 0x7C($sp)
/* 04A8 */ lw     $gp, 0x18($sp)
/* 04AC */ lw     $a2, 0xB0($sp)
/* 04B0 */ mtc1   $v0, $f10
/* 04B4 */ lw     $at, GOT_ro($gp)
/* 04B8 */ lwc1   $f6, 0x8($a2)
/* 04BC */ cvt.s.w $f16, $f10
/* 04C0 */ lwc1   $f4, %lo(ro_60)($at)
/* 04C4 */ lw     $t9, GOT_func_800155C4($gp)
/* 04C8 */ addiu  $a0, $zero, 0x28
/* 04CC */ mul.s  $f8, $f4, $f6
/* 04D0 */ addiu  $a1, $zero, 0x50
/* 04D4 */ mul.s  $f18, $f16, $f8
/* 04D8 */ jalr   $t9
/* 04DC */ swc1   $f18, 0x68($sp)
/* 04E0 */ lw     $gp, 0x18($sp)
/* 04E4 */ lw     $a2, 0xB0($sp)
/* 04E8 */ mtc1   $v0, $f16
/* 04EC */ lw     $at, GOT_ro($gp)
/* 04F0 */ lwc1   $f6, 0x8($a2)
/* 04F4 */ cvt.s.w $f8, $f16
/* 04F8 */ lwc1   $f4, %lo(ro_64)($at)
/* 04FC */ lw     $t9, GOT_func_800155C4($gp)
/* 0500 */ addiu  $a0, $zero, -0x64
/* 0504 */ mul.s  $f10, $f4, $f6
/* 0508 */ addiu  $a1, $zero, 0x64
/* 050C */ mul.s  $f18, $f8, $f10
/* 0510 */ jalr   $t9
/* 0514 */ swc1   $f18, 0x6C($sp)
/* 0518 */ lw     $gp, 0x18($sp)
/* 051C */ lw     $a2, 0xB0($sp)
/* 0520 */ mtc1   $v0, $f8
/* 0524 */ lw     $at, GOT_ro($gp)
/* 0528 */ lwc1   $f6, 0x8($a2)
/* 052C */ cvt.s.w $f10, $f8
/* 0530 */ lwc1   $f4, %lo(ro_68)($at)
/* 0534 */ lw     $at, GOT_ro($gp)
/* 0538 */ lui    $t5, 0x8108
/* 053C */ mul.s  $f16, $f4, $f6
/* 0540 */ lwc1   $f4, %lo(ro_6C)($at)
/* 0544 */ addiu  $t4, $zero, 0x3C
/* 0548 */ ori    $v1, $t5, 0x200
/* 054C */ addiu  $t6, $zero, 0x2B
/* 0550 */ addiu  $t7, $zero, 0x3C
/* 0554 */ sw     $t4, 0x4C($sp)
/* 0558 */ mul.s  $f18, $f10, $f16
/* 055C */ sw     $v1, 0x88($sp)
/* 0560 */ sh     $t6, 0x86($sp)
/* 0564 */ sb     $t7, 0xA4($sp)
/* 0568 */ swc1   $f4, 0x80($sp)
/* 056C */ b      .LD68
/* 0570 */ swc1   $f18, 0x70($sp)
.L574:
/* 0574 */ lw     $t9, GOT_func_800155C4($gp)
/* 0578 */ addiu  $a0, $zero, 0xA
/* 057C */ addiu  $a1, $zero, 0x23
/* 0580 */ jalr   $t9
/* 0584 */ nop
/* 0588 */ lw     $gp, 0x18($sp)
/* 058C */ mtc1   $v0, $f6
/* 0590 */ or     $a0, $zero, $zero
/* 0594 */ lw     $at, GOT_ro($gp)
/* 0598 */ cvt.s.w $f8, $f6
/* 059C */ lw     $t9, GOT_func_800155C4($gp)
/* 05A0 */ lwc1   $f10, %lo(ro_70)($at)
/* 05A4 */ addiu  $a1, $zero, 0x1
/* 05A8 */ mul.s  $f16, $f8, $f10
/* 05AC */ jalr   $t9
/* 05B0 */ swc1   $f16, 0x6C($sp)
/* 05B4 */ beqz   $v0, .L5C8
/* 05B8 */ lw     $gp, 0x18($sp)
/* 05BC */ lwc1   $f18, 0x6C($sp)
/* 05C0 */ neg.s  $f4, $f18
/* 05C4 */ swc1   $f4, 0x6C($sp)
.L5C8:
/* 05C8 */ lw     $t9, GOT_func_800155C4($gp)
/* 05CC */ addiu  $t8, $zero, 0x64
/* 05D0 */ sh     $t8, 0x86($sp)
/* 05D4 */ addiu  $a0, $zero, -0x28
/* 05D8 */ jalr   $t9
/* 05DC */ addiu  $a1, $zero, 0x28
/* 05E0 */ lw     $gp, 0x18($sp)
/* 05E4 */ mtc1   $v0, $f6
/* 05E8 */ addiu  $a0, $zero, -0x28
/* 05EC */ lw     $at, GOT_ro($gp)
/* 05F0 */ cvt.s.w $f8, $f6
/* 05F4 */ lw     $t9, GOT_func_800155C4($gp)
/* 05F8 */ lwc1   $f10, %lo(ro_74)($at)
/* 05FC */ lui    $at, 0x41DC
/* 0600 */ mtc1   $at, $f18
/* 0604 */ lui    $at, 0x4130
/* 0608 */ mul.s  $f16, $f8, $f10
/* 060C */ mtc1   $at, $f6
/* 0610 */ addiu  $a1, $zero, 0x28
/* 0614 */ swc1   $f6, 0x78($sp)
/* 0618 */ add.s  $f4, $f16, $f18
/* 061C */ jalr   $t9
/* 0620 */ swc1   $f4, 0x74($sp)
/* 0624 */ lw     $gp, 0x18($sp)
/* 0628 */ mtc1   $v0, $f8
/* 062C */ addiu  $a0, $zero, 0xA
/* 0630 */ lw     $at, GOT_ro($gp)
/* 0634 */ cvt.s.w $f10, $f8
/* 0638 */ lw     $t9, GOT_func_800155C4($gp)
/* 063C */ lwc1   $f16, %lo(ro_78)($at)
/* 0640 */ lui    $at, 0x41DC
/* 0644 */ mtc1   $at, $f4
/* 0648 */ addiu  $a1, $zero, 0xF
/* 064C */ mul.s  $f18, $f10, $f16
/* 0650 */ add.s  $f6, $f18, $f4
/* 0654 */ jalr   $t9
/* 0658 */ swc1   $f6, 0x7C($sp)
/* 065C */ lw     $gp, 0x18($sp)
/* 0660 */ mtc1   $v0, $f8
/* 0664 */ addiu  $t9, $zero, 0x3C
/* 0668 */ lw     $at, GOT_ro($gp)
/* 066C */ cvt.s.w $f10, $f8
/* 0670 */ lui    $v1, 0x8
/* 0674 */ lwc1   $f16, %lo(ro_7C)($at)
/* 0678 */ lui    $t0, 0x1
/* 067C */ sw     $t9, 0x4C($sp)
/* 0680 */ ori    $v1, $v1, 0x102
/* 0684 */ mul.s  $f18, $f10, $f16
/* 0688 */ sw     $t0, 0x8C($sp)
/* 068C */ b      .LD68
/* 0690 */ swc1   $f18, 0x80($sp)
.L694:
/* 0694 */ lw     $v0, 0xBC($sp)
/* 0698 */ sw     $v1, 0x88($sp)
/* 069C */ addiu  $t1, $zero, 0x40
/* 06A0 */ bnez   $v0, .L6B0
/* 06A4 */ addiu  $t2, $zero, 0x64
/* 06A8 */ b      .LE30
/* 06AC */ or     $v0, $zero, $zero
.L6B0:
/* 06B0 */ lwc1   $f4, 0x0($v0)
/* 06B4 */ lw     $at, GOT_ro($gp)
/* 06B8 */ lui    $t3, 0x300
/* 06BC */ swc1   $f4, 0x68($sp)
/* 06C0 */ lwc1   $f6, 0x4($v0)
/* 06C4 */ lwc1   $f10, %lo(ro_80)($at)
/* 06C8 */ ori    $v1, $t3, 0x200
/* 06CC */ swc1   $f6, 0x6C($sp)
/* 06D0 */ lwc1   $f8, 0x8($v0)
/* 06D4 */ addiu  $t4, $zero, 0x62
/* 06D8 */ sb     $t1, 0xA4($sp)
/* 06DC */ sw     $t2, 0x4C($sp)
/* 06E0 */ sw     $v1, 0x88($sp)
/* 06E4 */ sh     $t4, 0x86($sp)
/* 06E8 */ sw     $a3, 0x8C($sp)
/* 06EC */ swc1   $f10, 0x80($sp)
/* 06F0 */ b      .LD68
/* 06F4 */ swc1   $f8, 0x70($sp)
.L6F8:
/* 06F8 */ lw     $t9, GOT_func_800155C4($gp)
/* 06FC */ addiu  $a0, $zero, -0x18
/* 0700 */ addiu  $a1, $zero, 0x18
/* 0704 */ jalr   $t9
/* 0708 */ nop
/* 070C */ mtc1   $v0, $f16
/* 0710 */ lui    $at, 0x41DC
/* 0714 */ mtc1   $at, $f4
/* 0718 */ cvt.s.w $f18, $f16
/* 071C */ lw     $gp, 0x18($sp)
/* 0720 */ mtc1   $zero, $f0
/* 0724 */ addiu  $a0, $zero, -0x18
/* 0728 */ lw     $t9, GOT_func_800155C4($gp)
/* 072C */ addiu  $a1, $zero, 0x18
/* 0730 */ add.s  $f6, $f18, $f4
/* 0734 */ swc1   $f0, 0x78($sp)
/* 0738 */ jalr   $t9
/* 073C */ swc1   $f6, 0x74($sp)
/* 0740 */ mtc1   $v0, $f8
/* 0744 */ lui    $at, 0x41DC
/* 0748 */ mtc1   $at, $f16
/* 074C */ cvt.s.w $f10, $f8
/* 0750 */ lw     $gp, 0x18($sp)
/* 0754 */ addiu  $a0, $zero, -0x5
/* 0758 */ addiu  $a1, $zero, 0x5
/* 075C */ lw     $t9, GOT_func_800155C4($gp)
/* 0760 */ add.s  $f18, $f10, $f16
/* 0764 */ jalr   $t9
/* 0768 */ swc1   $f18, 0x7C($sp)
/* 076C */ lw     $gp, 0x18($sp)
/* 0770 */ mtc1   $v0, $f4
/* 0774 */ addiu  $a0, $zero, 0x2
/* 0778 */ lw     $at, GOT_ro($gp)
/* 077C */ cvt.s.w $f6, $f4
/* 0780 */ lw     $t9, GOT_func_800155C4($gp)
/* 0784 */ lwc1   $f8, %lo(ro_84)($at)
/* 0788 */ addiu  $a1, $zero, 0xA
/* 078C */ mul.s  $f10, $f6, $f8
/* 0790 */ jalr   $t9
/* 0794 */ swc1   $f10, 0x68($sp)
/* 0798 */ lw     $gp, 0x18($sp)
/* 079C */ mtc1   $v0, $f16
/* 07A0 */ addiu  $a0, $zero, -0x5
/* 07A4 */ lw     $at, GOT_ro($gp)
/* 07A8 */ cvt.s.w $f18, $f16
/* 07AC */ lw     $t9, GOT_func_800155C4($gp)
/* 07B0 */ lwc1   $f4, %lo(ro_88)($at)
/* 07B4 */ addiu  $a1, $zero, 0x5
/* 07B8 */ mul.s  $f6, $f18, $f4
/* 07BC */ jalr   $t9
/* 07C0 */ swc1   $f6, 0x6C($sp)
/* 07C4 */ lw     $gp, 0x18($sp)
/* 07C8 */ mtc1   $v0, $f8
/* 07CC */ addiu  $t5, $zero, 0x6E
/* 07D0 */ lw     $at, GOT_ro($gp)
/* 07D4 */ cvt.s.w $f10, $f8
/* 07D8 */ lui    $v1, 0x8018
/* 07DC */ lwc1   $f16, %lo(ro_8C)($at)
/* 07E0 */ lw     $at, GOT_ro($gp)
/* 07E4 */ addiu  $t6, $zero, 0x2B
/* 07E8 */ addiu  $t7, $zero, 0xFF
/* 07EC */ mul.s  $f18, $f10, $f16
/* 07F0 */ lwc1   $f4, %lo(ro_90)($at)
/* 07F4 */ sw     $t5, 0x4C($sp)
/* 07F8 */ ori    $v1, $v1, 0x200
/* 07FC */ sh     $t6, 0x86($sp)
/* 0800 */ sb     $t7, 0xA4($sp)
/* 0804 */ swc1   $f4, 0x80($sp)
/* 0808 */ b      .LD68
/* 080C */ swc1   $f18, 0x70($sp)
.L810:
/* 0810 */ lw     $at, GOT_ro($gp)
/* 0814 */ lw     $t9, GOT_func_800155C4($gp)
/* 0818 */ addiu  $a0, $zero, 0x32
/* 081C */ lwc1   $f6, %lo(ro_94)($at)
/* 0820 */ addiu  $a1, $zero, 0x64
/* 0824 */ jalr   $t9
/* 0828 */ swc1   $f6, 0x80($sp)
/* 082C */ addiu  $t8, $zero, 0x7F
/* 0830 */ lui    $v1, 0x118
/* 0834 */ addiu  $t9, $zero, 0x2B
/* 0838 */ lw     $gp, 0x18($sp)
/* 083C */ sw     $v0, 0x4C($sp)
/* 0840 */ sb     $t8, 0xA4($sp)
/* 0844 */ ori    $v1, $v1, 0x100
/* 0848 */ b      .LD68
/* 084C */ sh     $t9, 0x86($sp)
.L850:
/* 0850 */ lw     $t9, GOT_func_800155C4($gp)
/* 0854 */ addiu  $a0, $zero, -0x32
/* 0858 */ addiu  $a1, $zero, 0x32
/* 085C */ jalr   $t9
/* 0860 */ nop
/* 0864 */ lw     $gp, 0x18($sp)
/* 0868 */ mtc1   $v0, $f8
/* 086C */ addiu  $a0, $zero, 0x1E
/* 0870 */ lw     $at, GOT_ro($gp)
/* 0874 */ cvt.s.w $f10, $f8
/* 0878 */ lw     $t9, GOT_func_800155C4($gp)
/* 087C */ lwc1   $f16, %lo(ro_98)($at)
/* 0880 */ addiu  $a1, $zero, 0x32
/* 0884 */ mul.s  $f18, $f10, $f16
/* 0888 */ jalr   $t9
/* 088C */ swc1   $f18, 0x68($sp)
/* 0890 */ lw     $gp, 0x18($sp)
/* 0894 */ mtc1   $v0, $f4
/* 0898 */ addiu  $a0, $zero, -0x32
/* 089C */ lw     $at, GOT_ro($gp)
/* 08A0 */ cvt.s.w $f6, $f4
/* 08A4 */ lw     $t9, GOT_func_800155C4($gp)
/* 08A8 */ lwc1   $f8, %lo(ro_9C)($at)
/* 08AC */ addiu  $a1, $zero, 0x32
/* 08B0 */ mul.s  $f10, $f6, $f8
/* 08B4 */ jalr   $t9
/* 08B8 */ swc1   $f10, 0x6C($sp)
/* 08BC */ lw     $gp, 0x18($sp)
/* 08C0 */ mtc1   $v0, $f16
/* 08C4 */ addiu  $a0, $zero, 0x32
/* 08C8 */ lw     $at, GOT_ro($gp)
/* 08CC */ cvt.s.w $f18, $f16
/* 08D0 */ lw     $t9, GOT_func_800155C4($gp)
/* 08D4 */ lwc1   $f4, %lo(ro_A0)($at)
/* 08D8 */ lw     $at, GOT_ro($gp)
/* 08DC */ addiu  $a1, $zero, 0x46
/* 08E0 */ mul.s  $f6, $f18, $f4
/* 08E4 */ lwc1   $f8, %lo(ro_A4)($at)
/* 08E8 */ swc1   $f8, 0x80($sp)
/* 08EC */ jalr   $t9
/* 08F0 */ swc1   $f6, 0x70($sp)
/* 08F4 */ addiu  $t0, $zero, 0x7F
/* 08F8 */ lui    $v1, 0x118
/* 08FC */ addiu  $t1, $zero, 0x2B
/* 0900 */ lw     $gp, 0x18($sp)
/* 0904 */ sw     $v0, 0x4C($sp)
/* 0908 */ sb     $t0, 0xA4($sp)
/* 090C */ ori    $v1, $v1, 0x100
/* 0910 */ b      .LD68
/* 0914 */ sh     $t1, 0x86($sp)
.L918:
/* 0918 */ lw     $t9, GOT_func_800155C4($gp)
/* 091C */ addiu  $a0, $zero, -0x32
/* 0920 */ addiu  $a1, $zero, 0x32
/* 0924 */ jalr   $t9
/* 0928 */ nop
/* 092C */ mtc1   $v0, $f10
/* 0930 */ lw     $gp, 0x18($sp)
/* 0934 */ lui    $at, 0x42C8
/* 0938 */ cvt.s.w $f16, $f10
/* 093C */ lw     $t9, GOT_func_800155C4($gp)
/* 0940 */ mtc1   $at, $f18
/* 0944 */ addiu  $a0, $zero, -0x32
/* 0948 */ addiu  $a1, $zero, 0x32
/* 094C */ swc1   $f18, 0x78($sp)
/* 0950 */ jalr   $t9
/* 0954 */ swc1   $f16, 0x74($sp)
/* 0958 */ mtc1   $v0, $f4
/* 095C */ lw     $gp, 0x18($sp)
/* 0960 */ addiu  $a0, $zero, -0x14
/* 0964 */ cvt.s.w $f6, $f4
/* 0968 */ lw     $t9, GOT_func_800155C4($gp)
/* 096C */ addiu  $a1, $zero, 0x14
/* 0970 */ jalr   $t9
/* 0974 */ swc1   $f6, 0x7C($sp)
/* 0978 */ lw     $gp, 0x18($sp)
/* 097C */ mtc1   $v0, $f8
/* 0980 */ addiu  $a0, $zero, -0x14
/* 0984 */ lw     $at, GOT_ro($gp)
/* 0988 */ cvt.s.w $f10, $f8
/* 098C */ lw     $t9, GOT_func_800155C4($gp)
/* 0990 */ lwc1   $f16, %lo(ro_A8)($at)
/* 0994 */ or     $a1, $zero, $zero
/* 0998 */ mul.s  $f18, $f10, $f16
/* 099C */ jalr   $t9
/* 09A0 */ swc1   $f18, 0x68($sp)
/* 09A4 */ lw     $gp, 0x18($sp)
/* 09A8 */ mtc1   $v0, $f4
/* 09AC */ addiu  $a0, $zero, -0x14
/* 09B0 */ lw     $at, GOT_ro($gp)
/* 09B4 */ cvt.s.w $f6, $f4
/* 09B8 */ lw     $t9, GOT_func_800155C4($gp)
/* 09BC */ lwc1   $f8, %lo(ro_AC)($at)
/* 09C0 */ addiu  $a1, $zero, 0x14
/* 09C4 */ mul.s  $f10, $f6, $f8
/* 09C8 */ jalr   $t9
/* 09CC */ swc1   $f10, 0x6C($sp)
/* 09D0 */ lw     $gp, 0x18($sp)
/* 09D4 */ mtc1   $v0, $f16
/* 09D8 */ or     $a0, $zero, $zero
/* 09DC */ lw     $at, GOT_ro($gp)
/* 09E0 */ cvt.s.w $f18, $f16
/* 09E4 */ lw     $t9, GOT_func_800155C4($gp)
/* 09E8 */ lwc1   $f4, %lo(ro_B0)($at)
/* 09EC */ addiu  $a1, $zero, 0xA
/* 09F0 */ mul.s  $f6, $f18, $f4
/* 09F4 */ jalr   $t9
/* 09F8 */ swc1   $f6, 0x70($sp)
/* 09FC */ lw     $gp, 0x18($sp)
/* 0A00 */ mtc1   $v0, $f8
/* 0A04 */ addiu  $a0, $zero, 0xBE
/* 0A08 */ lw     $at, GOT_ro($gp)
/* 0A0C */ cvt.s.w $f10, $f8
/* 0A10 */ lw     $t9, GOT_func_800155C4($gp)
/* 0A14 */ lwc1   $f16, %lo(ro_B4)($at)
/* 0A18 */ lw     $at, GOT_ro($gp)
/* 0A1C */ addiu  $a1, $zero, 0xFA
/* 0A20 */ mul.s  $f18, $f10, $f16
/* 0A24 */ lwc1   $f4, %lo(ro_B8)($at)
/* 0A28 */ add.s  $f6, $f18, $f4
/* 0A2C */ jalr   $t9
/* 0A30 */ swc1   $f6, 0x80($sp)
/* 0A34 */ lw     $gp, 0x18($sp)
/* 0A38 */ lui    $v1, 0x8108
/* 0A3C */ ori    $v1, $v1, 0x8000
/* 0A40 */ lw     $t9, GOT_func_800155C4($gp)
/* 0A44 */ sw     $v0, 0x4C($sp)
/* 0A48 */ sw     $v1, 0x88($sp)
/* 0A4C */ or     $a0, $zero, $zero
/* 0A50 */ jalr   $t9
/* 0A54 */ addiu  $a1, $zero, 0x2
/* 0A58 */ addiu  $t2, $v0, 0x208
/* 0A5C */ ori    $t3, $zero, 0xB400
/* 0A60 */ ori    $t4, $zero, 0x8000
/* 0A64 */ ori    $t5, $zero, 0xB400
/* 0A68 */ ori    $t6, $zero, 0xA000
/* 0A6C */ addiu  $t7, $zero, 0x20
/* 0A70 */ addiu  $t8, $zero, 0xD2
/* 0A74 */ sh     $t2, 0x86($sp)
/* 0A78 */ lw     $gp, 0x18($sp)
/* 0A7C */ sh     $t3, 0x9C($sp)
/* 0A80 */ sh     $t4, 0x9E($sp)
/* 0A84 */ sh     $zero, 0xA0($sp)
/* 0A88 */ sw     $t5, 0x90($sp)
/* 0A8C */ sw     $t6, 0x94($sp)
/* 0A90 */ sw     $zero, 0x98($sp)
/* 0A94 */ sw     $t7, 0x8C($sp)
/* 0A98 */ sb     $t8, 0xA4($sp)
/* 0A9C */ b      .LD68
/* 0AA0 */ lw     $v1, 0x88($sp)
.LAA4:
/* 0AA4 */ bnel   $a2, $zero, .LADC
/* 0AA8 */ lw     $v0, 0xBC($sp)
/* 0AAC */ lw     $v0, GOT_bss($gp)
/* 0AB0 */ lui    $at, 0x3F80
/* 0AB4 */ mtc1   $at, $f8
/* 0AB8 */ addiu  $v0, $v0, %lo(bss_0)
/* 0ABC */ swc1   $f0, 0xC($v0)
/* 0AC0 */ swc1   $f0, 0x10($v0)
/* 0AC4 */ swc1   $f0, 0x14($v0)
/* 0AC8 */ sh     $zero, 0x0($v0)
/* 0ACC */ sh     $zero, 0x2($v0)
/* 0AD0 */ sh     $zero, 0x4($v0)
/* 0AD4 */ swc1   $f8, 0x8($v0)
/* 0AD8 */ lw     $v0, 0xBC($sp)
.LADC:
/* 0ADC */ bnel   $v0, $zero, .LAF0
/* 0AE0 */ lw     $v1, 0x0($v0)
/* 0AE4 */ b      .LE30
/* 0AE8 */ addiu  $v0, $zero, -0x1
/* 0AEC */ lw     $v1, 0x0($v0)
.LAF0:
/* 0AF0 */ addiu  $at, $zero, 0x1
/* 0AF4 */ bnez   $v1, .LB5C
/* 0AF8 */ nop
/* 0AFC */ lw     $t9, GOT_func_800155C4($gp)
/* 0B00 */ addiu  $a0, $zero, 0x8
/* 0B04 */ addiu  $a1, $zero, 0x11
/* 0B08 */ jalr   $t9
/* 0B0C */ nop
/* 0B10 */ lw     $gp, 0x18($sp)
/* 0B14 */ mtc1   $v0, $f10
/* 0B18 */ addiu  $a0, $zero, 0x5
/* 0B1C */ lw     $at, GOT_ro($gp)
/* 0B20 */ cvt.s.w $f16, $f10
/* 0B24 */ lw     $t9, GOT_func_800155C4($gp)
/* 0B28 */ lwc1   $f18, %lo(ro_BC)($at)
/* 0B2C */ addiu  $a1, $zero, 0xA
/* 0B30 */ mul.s  $f4, $f16, $f18
/* 0B34 */ jalr   $t9
/* 0B38 */ swc1   $f4, 0x80($sp)
/* 0B3C */ lui    $v1, 0x8
/* 0B40 */ addiu  $t9, $zero, 0x64
/* 0B44 */ ori    $v1, $v1, 0x110
/* 0B48 */ lw     $gp, 0x18($sp)
/* 0B4C */ sw     $v0, 0x4C($sp)
/* 0B50 */ sb     $t9, 0xA4($sp)
/* 0B54 */ b      .LD3C
/* 0B58 */ sw     $v1, 0x88($sp)
.LB5C:
/* 0B5C */ bne    $v1, $at, .LC40
/* 0B60 */ nop
/* 0B64 */ lw     $t9, GOT_func_800155C4($gp)
/* 0B68 */ addiu  $a0, $zero, -0x32
/* 0B6C */ addiu  $a1, $zero, 0x32
/* 0B70 */ jalr   $t9
/* 0B74 */ nop
/* 0B78 */ lw     $gp, 0x18($sp)
/* 0B7C */ mtc1   $v0, $f6
/* 0B80 */ addiu  $a0, $zero, -0x32
/* 0B84 */ lw     $at, GOT_ro($gp)
/* 0B88 */ cvt.s.w $f8, $f6
/* 0B8C */ lw     $t9, GOT_func_800155C4($gp)
/* 0B90 */ lwc1   $f10, %lo(ro_C0)($at)
/* 0B94 */ addiu  $a1, $zero, 0x32
/* 0B98 */ mul.s  $f16, $f8, $f10
/* 0B9C */ jalr   $t9
/* 0BA0 */ swc1   $f16, 0x68($sp)
/* 0BA4 */ lw     $gp, 0x18($sp)
/* 0BA8 */ mtc1   $v0, $f18
/* 0BAC */ or     $a0, $zero, $zero
/* 0BB0 */ lw     $at, GOT_ro($gp)
/* 0BB4 */ cvt.s.w $f4, $f18
/* 0BB8 */ lw     $t9, GOT_func_800155C4($gp)
/* 0BBC */ lwc1   $f6, %lo(ro_C4)($at)
/* 0BC0 */ addiu  $a1, $zero, 0x32
/* 0BC4 */ mul.s  $f8, $f4, $f6
/* 0BC8 */ jalr   $t9
/* 0BCC */ swc1   $f8, 0x6C($sp)
/* 0BD0 */ lw     $gp, 0x18($sp)
/* 0BD4 */ mtc1   $v0, $f10
/* 0BD8 */ addiu  $a0, $zero, 0xA
/* 0BDC */ lw     $at, GOT_ro($gp)
/* 0BE0 */ cvt.s.w $f16, $f10
/* 0BE4 */ lw     $t9, GOT_func_800155C4($gp)
/* 0BE8 */ lwc1   $f18, %lo(ro_C8)($at)
/* 0BEC */ addiu  $a1, $zero, 0x14
/* 0BF0 */ mul.s  $f4, $f16, $f18
/* 0BF4 */ jalr   $t9
/* 0BF8 */ swc1   $f4, 0x70($sp)
/* 0BFC */ lw     $gp, 0x18($sp)
/* 0C00 */ mtc1   $v0, $f6
/* 0C04 */ lui    $v1, 0x88
/* 0C08 */ lw     $at, GOT_ro($gp)
/* 0C0C */ cvt.s.w $f8, $f6
/* 0C10 */ lui    $t1, 0x1
/* 0C14 */ lwc1   $f10, %lo(ro_CC)($at)
/* 0C18 */ addiu  $t0, $zero, 0x2D
/* 0C1C */ ori    $v1, $v1, 0x14
/* 0C20 */ ori    $t1, $t1, 0x8
/* 0C24 */ mul.s  $f16, $f8, $f10
/* 0C28 */ sw     $t0, 0x4C($sp)
/* 0C2C */ sb     $zero, 0xA4($sp)
/* 0C30 */ sw     $t1, 0x8C($sp)
/* 0C34 */ sw     $v1, 0x88($sp)
/* 0C38 */ b      .LD3C
/* 0C3C */ swc1   $f16, 0x80($sp)
.LC40:
/* 0C40 */ lw     $t9, GOT_func_800155C4($gp)
/* 0C44 */ addiu  $a0, $zero, -0x28
/* 0C48 */ addiu  $a1, $zero, 0x28
/* 0C4C */ jalr   $t9
/* 0C50 */ nop
/* 0C54 */ lw     $gp, 0x18($sp)
/* 0C58 */ mtc1   $v0, $f18
/* 0C5C */ addiu  $a0, $zero, -0xA
/* 0C60 */ lw     $at, GOT_ro($gp)
/* 0C64 */ cvt.s.w $f4, $f18
/* 0C68 */ lw     $t9, GOT_func_800155C4($gp)
/* 0C6C */ lwc1   $f6, %lo(ro_D0)($at)
/* 0C70 */ addiu  $a1, $zero, 0x1E
/* 0C74 */ mul.s  $f8, $f4, $f6
/* 0C78 */ jalr   $t9
/* 0C7C */ swc1   $f8, 0x68($sp)
/* 0C80 */ lw     $gp, 0x18($sp)
/* 0C84 */ mtc1   $v0, $f10
/* 0C88 */ or     $a0, $zero, $zero
/* 0C8C */ lw     $at, GOT_ro($gp)
/* 0C90 */ cvt.s.w $f16, $f10
/* 0C94 */ lw     $t9, GOT_func_800155C4($gp)
/* 0C98 */ lwc1   $f18, %lo(ro_D4)($at)
/* 0C9C */ addiu  $a1, $zero, 0x28
/* 0CA0 */ mul.s  $f4, $f16, $f18
/* 0CA4 */ jalr   $t9
/* 0CA8 */ swc1   $f4, 0x6C($sp)
/* 0CAC */ lw     $gp, 0x18($sp)
/* 0CB0 */ mtc1   $v0, $f6
/* 0CB4 */ mtc1   $zero, $f0
/* 0CB8 */ lw     $at, GOT_ro($gp)
/* 0CBC */ cvt.s.w $f8, $f6
/* 0CC0 */ lw     $t2, 0xA8($sp)
/* 0CC4 */ lwc1   $f10, %lo(ro_D8)($at)
/* 0CC8 */ lui    $at, 0x3F80
/* 0CCC */ mtc1   $at, $f18
/* 0CD0 */ lw     $t9, GOT_func_80015DAC($gp)
/* 0CD4 */ mul.s  $f16, $f8, $f10
/* 0CD8 */ sh     $zero, 0x30($sp)
/* 0CDC */ sh     $zero, 0x2E($sp)
/* 0CE0 */ swc1   $f0, 0x38($sp)
/* 0CE4 */ swc1   $f0, 0x3C($sp)
/* 0CE8 */ swc1   $f0, 0x40($sp)
/* 0CEC */ swc1   $f18, 0x34($sp)
/* 0CF0 */ swc1   $f16, 0x70($sp)
/* 0CF4 */ lh     $t3, 0x0($t2)
/* 0CF8 */ addiu  $a0, $sp, 0x2C
/* 0CFC */ addiu  $a1, $sp, 0x68
/* 0D00 */ jalr   $t9
/* 0D04 */ sh     $t3, 0x2C($sp)
/* 0D08 */ lw     $gp, 0x18($sp)
/* 0D0C */ lui    $v1, 0x300
/* 0D10 */ addiu  $t4, $zero, 0x64
/* 0D14 */ lw     $at, GOT_ro($gp)
/* 0D18 */ addiu  $t5, $zero, 0xFF
/* 0D1C */ lui    $t6, 0x30
/* 0D20 */ lwc1   $f4, %lo(ro_DC)($at)
/* 0D24 */ ori    $v1, $v1, 0x210
/* 0D28 */ sw     $t4, 0x4C($sp)
/* 0D2C */ sb     $t5, 0xA4($sp)
/* 0D30 */ sw     $t6, 0x8C($sp)
/* 0D34 */ sw     $v1, 0x88($sp)
/* 0D38 */ swc1   $f4, 0x80($sp)
.LD3C:
/* 0D3C */ lw     $t9, GOT_func_800155C4($gp)
/* 0D40 */ addiu  $a0, $zero, 0x156
/* 0D44 */ addiu  $a1, $zero, 0x157
/* 0D48 */ jalr   $t9
/* 0D4C */ nop
/* 0D50 */ lw     $gp, 0x18($sp)
/* 0D54 */ sh     $v0, 0x86($sp)
/* 0D58 */ b      .LD68
/* 0D5C */ lw     $v1, 0x88($sp)
.LD60:
/* 0D60 */ b      .LE30
/* 0D64 */ addiu  $v0, $zero, -0x1
.LD68:
/* 0D68 */ lw     $t7, 0xB4($sp)
/* 0D6C */ or     $v1, $v1, $t7
/* 0D70 */ andi   $v0, $v1, 0x1
/* 0D74 */ beqz   $v0, .LD94
/* 0D78 */ sw     $v1, 0x88($sp)
/* 0D7C */ andi   $t8, $v1, 0x2
/* 0D80 */ beqz   $t8, .LD94
/* 0D84 */ sw     $v1, 0x88($sp)
/* 0D88 */ xori   $t9, $v1, 0x2
/* 0D8C */ andi   $v0, $t9, 0x1
/* 0D90 */ sw     $t9, 0x88($sp)
.LD94:
/* 0D94 */ beqz   $v0, .LE0C
/* 0D98 */ lw     $t0, 0x24($sp)
/* 0D9C */ beqz   $t0, .LDD8
/* 0DA0 */ lw     $t1, 0x44($sp)
/* 0DA4 */ lwc1   $f6, 0x74($sp)
/* 0DA8 */ lwc1   $f8, 0x5C($sp)
/* 0DAC */ lwc1   $f16, 0x78($sp)
/* 0DB0 */ lwc1   $f18, 0x60($sp)
/* 0DB4 */ add.s  $f10, $f6, $f8
/* 0DB8 */ lwc1   $f8, 0x64($sp)
/* 0DBC */ lwc1   $f6, 0x7C($sp)
/* 0DC0 */ add.s  $f4, $f16, $f18
/* 0DC4 */ swc1   $f10, 0x74($sp)
/* 0DC8 */ add.s  $f10, $f6, $f8
/* 0DCC */ swc1   $f4, 0x78($sp)
/* 0DD0 */ b      .LE0C
/* 0DD4 */ swc1   $f10, 0x7C($sp)
.LDD8:
/* 0DD8 */ beqz   $t1, .LE0C
/* 0DDC */ lwc1   $f16, 0x74($sp)
/* 0DE0 */ lwc1   $f18, 0x18($t1)
/* 0DE4 */ lwc1   $f6, 0x78($sp)
/* 0DE8 */ add.s  $f4, $f16, $f18
/* 0DEC */ lwc1   $f16, 0x7C($sp)
/* 0DF0 */ swc1   $f4, 0x74($sp)
/* 0DF4 */ lwc1   $f8, 0x1C($t1)
/* 0DF8 */ add.s  $f10, $f6, $f8
/* 0DFC */ swc1   $f10, 0x78($sp)
/* 0E00 */ lwc1   $f18, 0x20($t1)
/* 0E04 */ add.s  $f4, $f16, $f18
/* 0E08 */ swc1   $f4, 0x7C($sp)
.LE0C:
/* 0E0C */ lw     $t2, GOT_D_8008C9B4($gp)
/* 0E10 */ addiu  $a0, $sp, 0x44
/* 0E14 */ addiu  $a1, $zero, -0x1
/* 0E18 */ lw     $t2, 0x0($t2)
/* 0E1C */ lw     $t3, 0x0($t2)
/* 0E20 */ lw     $t9, 0x8($t3)  # D_8008C9B4[1]
/* 0E24 */ jalr   $t9
/* 0E28 */ nop
/* 0E2C */ lw     $gp, 0x18($sp)
.LE30:
/* 0E30 */ lw     $ra, 0x1C($sp)
/* 0E34 */ addiu  $sp, $sp, 0xA8
/* 0E38 */ jr     $ra
/* 0E3C */ nop

dll_rodata
jtbl_0:
    .gpword .L170
    .gpword .LD60
    .gpword .LD60
    .gpword .LD60
    .gpword .LD60
    .gpword .L1B0
    .gpword .L304
    .gpword .L420
    .gpword .L574
    .gpword .L694
    .gpword .L6F8
    .gpword .L810
    .gpword .L850
    .gpword .L918
    .gpword .LAA4
ro_3C:
    .word 0x3D99999A  # 0.075f
ro_40:
    .word 0x3CA3D70A  # 0.02f
ro_44:
    .word 0x3CA3D70A  # 0.02f
ro_48:
    .word 0x3CA3D70A  # 0.02f
ro_4C:
    .word 0x3CF5C28F  # 0.03f
ro_50:
    .word 0x3CF5C28F  # 0.03f
ro_54:
    .word 0x3CF5C28F  # 0.03f
ro_58:
    .word 0x3CF5C28F  # 0.03f
ro_5C:
    .word 0x3C23D70A  # 0.01f
ro_60:
    .word 0x3CA3D70A  # 0.02f
ro_64:
    .word 0x3CA3D70A  # 0.02f
ro_68:
    .word 0x3CA3D70A  # 0.02f
ro_6C:
    .word 0x3CF5C28F  # 0.03f
ro_70:
    .word 0x3B449BA6  # 0.003f
ro_74:
    .word 0x3DCCCCCD  # 0.1f
ro_78:
    .word 0x3DCCCCCD  # 0.1f
ro_7C:
    .word 0x3966AFCD  # 0.00022f
ro_80:
    .word 0x3CCCCCCD  # 0.025f
ro_84:
    .word 0x3C23D70A  # 0.01f
ro_88:
    .word 0x3C23D70A  # 0.01f
ro_8C:
    .word 0x3C23D70A  # 0.01f
ro_90:
    .word 0x3CA3D70A  # 0.02f
ro_94:
    .word 0x3D23D70A  # 0.04f
ro_98:
    .word 0x3CA3D70A  # 0.02f
ro_9C:
    .word 0x3CA3D70A  # 0.02f
ro_A0:
    .word 0x3CA3D70A  # 0.02f
ro_A4:
    .word 0x3D75C28F  # 0.06f
ro_A8:
    .word 0x3C23D70A  # 0.01f
ro_AC:
    .word 0x3CF5C28F  # 0.03f
ro_B0:
    .word 0x3C23D70A  # 0.01f
ro_B4:
    .word 0x391D4952  # 0.00015f
ro_B8:
    .word 0x3B4100E7  # 0.002945f
ro_BC:
    .word 0x3B03126F  # 0.002f
ro_C0:
    .word 0x3CA3D70A  # 0.02f
ro_C4:
    .word 0x3CA3D70A  # 0.02f
ro_C8:
    .word 0x3CA3D70A  # 0.02f
ro_CC:
    .word 0x39B78034  # 0.00035f
ro_D0:
    .word 0x3CA3D70A  # 0.02f
ro_D4:
    .word 0x3D23D70A  # 0.04f
ro_D8:
    .word 0x3D23D70A  # 0.04f
ro_DC:
    .word 0x3CA3D70A  # 0.02f

dll_bss
bss_0: .space 0x20
