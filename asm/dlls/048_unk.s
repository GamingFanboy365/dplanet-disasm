# DLL 48 (id 0x30): unk
# text 0x1000, rodata 0xF0, data 0x0, bss 0x20
.include "dll.inc"

dll_header 3, 1, 0
dll_ctor   dll48_ctor
dll_dtor   dll48_dtor
dll_export dll48_func_18  # 0
dll_export dll48_func_2C  # 1
dll_export dll48_func_20  # 2
dll_header_end

dll_got
got_import func_800155C4, 0x10
got_import D_8008C9B4, 0x14
dll_gp_relocs
    .word dll48_func_2C
dll_data_relocs
dll_got_end

dll_text

glabel dll48_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel dll48_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel dll48_func_18
/* 0018 */ jr     $ra
/* 001C */ nop

# export 2
glabel dll48_func_20
/* 0020 */ sw     $a0, 0x0($sp)
/* 0024 */ jr     $ra
/* 0028 */ nop

# export 1
glabel dll48_func_2C
/* 002C */ lui    $gp, 0x0
/* 0030 */ ori    $gp, $gp, 0x0
/* 0034 */ nop
/* 0038 */ addiu  $sp, $sp, -0x98
/* 003C */ sw     $ra, 0x1C($sp)
/* 0040 */ sw     $gp, 0x18($sp)
/* 0044 */ sw     $a1, 0x9C($sp)
/* 0048 */ sw     $a3, 0xA4($sp)
/* 004C */ bnez   $a0, .L5C
/* 0050 */ lw     $t6, 0xA4($sp)
/* 0054 */ b      .LFF0
/* 0058 */ addiu  $v0, $zero, -0x1
.L5C:
/* 005C */ lui    $at, 0x20
/* 0060 */ and    $t7, $t6, $at
/* 0064 */ beqz   $t7, .LBC
/* 0068 */ sw     $t7, 0x24($sp)
/* 006C */ bnel   $a2, $zero, .L80
/* 0070 */ lwc1   $f4, 0xC($a2)
/* 0074 */ b      .LFF0
/* 0078 */ addiu  $v0, $zero, -0x1
/* 007C */ lwc1   $f4, 0xC($a2)
.L80:
/* 0080 */ lb     $t1, 0xAB($sp)
/* 0084 */ swc1   $f4, 0x4C($sp)
/* 0088 */ lwc1   $f6, 0x10($a2)
/* 008C */ swc1   $f6, 0x50($sp)
/* 0090 */ lwc1   $f8, 0x14($a2)
/* 0094 */ swc1   $f8, 0x54($sp)
/* 0098 */ lwc1   $f10, 0x8($a2)
/* 009C */ swc1   $f10, 0x48($sp)
/* 00A0 */ lh     $t8, 0x4($a2)
/* 00A4 */ sh     $t8, 0x44($sp)
/* 00A8 */ lh     $t9, 0x2($a2)
/* 00AC */ sh     $t9, 0x42($sp)
/* 00B0 */ lh     $t0, 0x0($a2)
/* 00B4 */ sb     $t1, 0x96($sp)
/* 00B8 */ sh     $t0, 0x40($sp)
.LBC:
/* 00BC */ mtc1   $zero, $f0
/* 00C0 */ lw     $t2, 0x9C($sp)
/* 00C4 */ addiu  $t3, $zero, -0x1
/* 00C8 */ addiu  $t4, $zero, 0xFF
/* 00CC */ addiu  $t1, $t2, -0x3E8
/* 00D0 */ ori    $t5, $zero, 0xFFFF
/* 00D4 */ ori    $t6, $zero, 0xFFFF
/* 00D8 */ ori    $t7, $zero, 0xFFFF
/* 00DC */ ori    $t8, $zero, 0xFFFF
/* 00E0 */ ori    $t9, $zero, 0xFFFF
/* 00E4 */ ori    $t0, $zero, 0xFFFF
/* 00E8 */ sltiu  $at, $t1, 0x12
/* 00EC */ sw     $zero, 0x78($sp)
/* 00F0 */ sw     $zero, 0x7C($sp)
/* 00F4 */ sw     $a0, 0x34($sp)
/* 00F8 */ sw     $zero, 0x3C($sp)
/* 00FC */ sw     $t3, 0x38($sp)
/* 0100 */ sb     $t4, 0x94($sp)
/* 0104 */ sb     $zero, 0x95($sp)
/* 0108 */ sh     $zero, 0x76($sp)
/* 010C */ sh     $t5, 0x8C($sp)
/* 0110 */ sh     $t6, 0x8E($sp)
/* 0114 */ sh     $t7, 0x90($sp)
/* 0118 */ sw     $t8, 0x80($sp)
/* 011C */ sw     $t9, 0x84($sp)
/* 0120 */ sw     $t0, 0x88($sp)
/* 0124 */ sb     $t2, 0x92($sp)
/* 0128 */ swc1   $f0, 0x64($sp)
/* 012C */ swc1   $f0, 0x68($sp)
/* 0130 */ swc1   $f0, 0x6C($sp)
/* 0134 */ swc1   $f0, 0x58($sp)
/* 0138 */ swc1   $f0, 0x5C($sp)
/* 013C */ swc1   $f0, 0x60($sp)
/* 0140 */ beqz   $at, .LF20
/* 0144 */ swc1   $f0, 0x70($sp)
/* 0148 */ lw     $at, GOT_ro($gp)
/* 014C */ sll    $t1, $t1, 2
/* 0150 */ addu   $at, $at, $t1
/* 0154 */ lw     $t1, %lo(jtbl_0)($at)
/* 0158 */ addu   $t1, $t1, $gp
/* 015C */ jr     $t1
/* 0160 */ nop
.L164:
/* 0164 */ lw     $t9, GOT_func_800155C4($gp)
/* 0168 */ addiu  $a0, $zero, 0x5A
/* 016C */ addiu  $a1, $zero, 0x64
/* 0170 */ jalr   $t9
/* 0174 */ nop
/* 0178 */ lw     $gp, 0x18($sp)
/* 017C */ mtc1   $v0, $f16
/* 0180 */ addiu  $a0, $zero, -0x32
/* 0184 */ lw     $at, GOT_ro($gp)
/* 0188 */ cvt.s.w $f18, $f16
/* 018C */ lw     $t9, GOT_func_800155C4($gp)
/* 0190 */ lwc1   $f4, %lo(ro_48)($at)
/* 0194 */ addiu  $a1, $zero, 0x32
/* 0198 */ mul.s  $f6, $f18, $f4
/* 019C */ jalr   $t9
/* 01A0 */ swc1   $f6, 0x70($sp)
/* 01A4 */ lw     $gp, 0x18($sp)
/* 01A8 */ mtc1   $v0, $f8
/* 01AC */ mtc1   $zero, $f0
/* 01B0 */ lw     $at, GOT_ro($gp)
/* 01B4 */ cvt.s.w $f10, $f8
/* 01B8 */ lw     $t9, GOT_func_800155C4($gp)
/* 01BC */ lwc1   $f16, %lo(ro_4C)($at)
/* 01C0 */ addiu  $a0, $zero, -0x32
/* 01C4 */ addiu  $a1, $zero, 0x32
/* 01C8 */ swc1   $f0, 0x5C($sp)
/* 01CC */ mul.s  $f18, $f10, $f16
/* 01D0 */ jalr   $t9
/* 01D4 */ swc1   $f18, 0x58($sp)
/* 01D8 */ lw     $gp, 0x18($sp)
/* 01DC */ mtc1   $v0, $f4
/* 01E0 */ lw     $t4, 0x78($sp)
/* 01E4 */ lw     $at, GOT_ro($gp)
/* 01E8 */ cvt.s.w $f6, $f4
/* 01EC */ lw     $t9, GOT_func_800155C4($gp)
/* 01F0 */ lwc1   $f8, %lo(ro_50)($at)
/* 01F4 */ lui    $at, 0x8
/* 01F8 */ ori    $at, $at, 0x218
/* 01FC */ addiu  $t3, $zero, 0x28
/* 0200 */ mul.s  $f10, $f6, $f8
/* 0204 */ addiu  $t6, $zero, 0x20
/* 0208 */ or     $t5, $t4, $at
/* 020C */ sw     $t3, 0x3C($sp)
/* 0210 */ sw     $t5, 0x78($sp)
/* 0214 */ sw     $t6, 0x7C($sp)
/* 0218 */ or     $a0, $zero, $zero
/* 021C */ swc1   $f10, 0x60($sp)
/* 0220 */ jalr   $t9
/* 0224 */ addiu  $a1, $zero, 0x2
/* 0228 */ addiu  $t7, $v0, 0x156
/* 022C */ ori    $t8, $zero, 0xFFFF
/* 0230 */ ori    $t9, $zero, 0xD6D8
/* 0234 */ ori    $t0, $zero, 0xFFFF
/* 0238 */ ori    $t2, $zero, 0xFFFF
/* 023C */ addiu  $t1, $zero, 0x7530
/* 0240 */ ori    $t3, $zero, 0xFFFF
/* 0244 */ addiu  $t4, $zero, 0xFF
/* 0248 */ sh     $t7, 0x76($sp)
/* 024C */ lw     $gp, 0x18($sp)
/* 0250 */ sh     $t8, 0x8C($sp)
/* 0254 */ sh     $t9, 0x8E($sp)
/* 0258 */ sh     $t0, 0x90($sp)
/* 025C */ sw     $t2, 0x80($sp)
/* 0260 */ sw     $t1, 0x84($sp)
/* 0264 */ sw     $t3, 0x88($sp)
/* 0268 */ b      .LF28
/* 026C */ sb     $t4, 0x94($sp)
.L270:
/* 0270 */ bnez   $a2, .L2A4
/* 0274 */ addiu  $t7, $zero, 0x20
/* 0278 */ lw     $v0, GOT_bss($gp)
/* 027C */ lui    $at, 0x3F80
/* 0280 */ mtc1   $at, $f16
/* 0284 */ addiu  $a2, $v0, %lo(bss_0)
/* 0288 */ swc1   $f0, 0xC($a2)
/* 028C */ swc1   $f0, 0x10($a2)
/* 0290 */ swc1   $f0, 0x14($a2)
/* 0294 */ sh     $zero, 0x0($a2)
/* 0298 */ sh     $zero, 0x2($a2)
/* 029C */ sh     $zero, 0x4($a2)
/* 02A0 */ swc1   $f16, 0x8($a2)
.L2A4:
/* 02A4 */ lwc1   $f18, 0xC($a2)
/* 02A8 */ lw     $at, GOT_ro($gp)
/* 02AC */ lw     $t5, 0x78($sp)
/* 02B0 */ swc1   $f18, 0x64($sp)
/* 02B4 */ lwc1   $f4, 0x10($a2)
/* 02B8 */ lwc1   $f8, %lo(ro_54)($at)
/* 02BC */ lui    $at, 0x18
/* 02C0 */ swc1   $f4, 0x68($sp)
/* 02C4 */ lwc1   $f6, 0x14($a2)
/* 02C8 */ ori    $at, $at, 0x110
/* 02CC */ or     $t6, $t5, $at
/* 02D0 */ sw     $t6, 0x78($sp)
/* 02D4 */ addiu  $t8, $zero, 0x12
/* 02D8 */ addiu  $t9, $zero, 0xFF
/* 02DC */ addiu  $t0, $zero, 0x159
/* 02E0 */ ori    $t2, $zero, 0xFFFF
/* 02E4 */ ori    $t1, $zero, 0xFFFF
/* 02E8 */ ori    $t3, $zero, 0xFFFF
/* 02EC */ ori    $t4, $zero, 0xFFFF
/* 02F0 */ ori    $t5, $zero, 0xC350
/* 02F4 */ ori    $t6, $zero, 0xFFFF
/* 02F8 */ sw     $t7, 0x7C($sp)
/* 02FC */ sw     $t8, 0x3C($sp)
/* 0300 */ sb     $t9, 0x94($sp)
/* 0304 */ sh     $t0, 0x76($sp)
/* 0308 */ sh     $t2, 0x8C($sp)
/* 030C */ sh     $t1, 0x8E($sp)
/* 0310 */ sh     $t3, 0x90($sp)
/* 0314 */ sw     $t4, 0x80($sp)
/* 0318 */ sw     $t5, 0x84($sp)
/* 031C */ sw     $t6, 0x88($sp)
/* 0320 */ swc1   $f8, 0x70($sp)
/* 0324 */ b      .LF28
/* 0328 */ swc1   $f6, 0x6C($sp)
.L32C:
/* 032C */ bnez   $a2, .L360
/* 0330 */ nop
/* 0334 */ lw     $v0, GOT_bss($gp)
/* 0338 */ lui    $at, 0x3F80
/* 033C */ mtc1   $at, $f10
/* 0340 */ addiu  $a2, $v0, %lo(bss_0)
/* 0344 */ swc1   $f0, 0xC($a2)
/* 0348 */ swc1   $f0, 0x10($a2)
/* 034C */ swc1   $f0, 0x14($a2)
/* 0350 */ sh     $zero, 0x0($a2)
/* 0354 */ sh     $zero, 0x2($a2)
/* 0358 */ sh     $zero, 0x4($a2)
/* 035C */ swc1   $f10, 0x8($a2)
.L360:
/* 0360 */ lw     $t9, GOT_func_800155C4($gp)
/* 0364 */ addiu  $a0, $zero, -0x64
/* 0368 */ addiu  $a1, $zero, 0x64
/* 036C */ jalr   $t9
/* 0370 */ sw     $a2, 0xA0($sp)
/* 0374 */ mtc1   $v0, $f16
/* 0378 */ lui    $at, 0x4248
/* 037C */ mtc1   $at, $f4
/* 0380 */ cvt.s.w $f18, $f16
/* 0384 */ lw     $gp, 0x18($sp)
/* 0388 */ addiu  $a0, $zero, 0x64
/* 038C */ addiu  $a1, $zero, 0x96
/* 0390 */ lw     $t9, GOT_func_800155C4($gp)
/* 0394 */ div.s  $f6, $f18, $f4
/* 0398 */ jalr   $t9
/* 039C */ swc1   $f6, 0x64($sp)
/* 03A0 */ negu   $t7, $v0
/* 03A4 */ mtc1   $t7, $f8
/* 03A8 */ lui    $at, 0x42C8
/* 03AC */ mtc1   $at, $f16
/* 03B0 */ cvt.s.w $f10, $f8
/* 03B4 */ lw     $gp, 0x18($sp)
/* 03B8 */ addiu  $a0, $zero, -0x64
/* 03BC */ addiu  $a1, $zero, 0x64
/* 03C0 */ lw     $t9, GOT_func_800155C4($gp)
/* 03C4 */ div.s  $f18, $f10, $f16
/* 03C8 */ jalr   $t9
/* 03CC */ swc1   $f18, 0x68($sp)
/* 03D0 */ mtc1   $v0, $f4
/* 03D4 */ lui    $at, 0x4248
/* 03D8 */ mtc1   $at, $f8
/* 03DC */ cvt.s.w $f6, $f4
/* 03E0 */ lw     $t8, 0x78($sp)
/* 03E4 */ lui    $at, 0x8
/* 03E8 */ lw     $gp, 0x18($sp)
/* 03EC */ ori    $at, $at, 0x208
/* 03F0 */ or     $t9, $t8, $at
/* 03F4 */ div.s  $f10, $f6, $f8
/* 03F8 */ sw     $t9, 0x78($sp)
/* 03FC */ lw     $t9, GOT_func_800155C4($gp)
/* 0400 */ lui    $t0, 0x1
/* 0404 */ sw     $t0, 0x7C($sp)
/* 0408 */ addiu  $a0, $zero, -0x64
/* 040C */ addiu  $a1, $zero, 0x64
/* 0410 */ jalr   $t9
/* 0414 */ swc1   $f10, 0x6C($sp)
/* 0418 */ lw     $gp, 0x18($sp)
/* 041C */ mtc1   $v0, $f16
/* 0420 */ addiu  $a0, $zero, -0x64
/* 0424 */ lw     $at, GOT_ro($gp)
/* 0428 */ cvt.s.w $f18, $f16
/* 042C */ lw     $t9, GOT_func_800155C4($gp)
/* 0430 */ lwc1   $f4, %lo(ro_58)($at)
/* 0434 */ addiu  $a1, $zero, 0x64
/* 0438 */ mul.s  $f6, $f18, $f4
/* 043C */ jalr   $t9
/* 0440 */ swc1   $f6, 0x58($sp)
/* 0444 */ lw     $gp, 0x18($sp)
/* 0448 */ mtc1   $v0, $f8
/* 044C */ addiu  $t2, $zero, 0xFF
/* 0450 */ lw     $at, GOT_ro($gp)
/* 0454 */ cvt.s.w $f10, $f8
/* 0458 */ lw     $t9, GOT_func_800155C4($gp)
/* 045C */ lwc1   $f16, %lo(ro_5C)($at)
/* 0460 */ addiu  $t1, $zero, 0x3C
/* 0464 */ addiu  $t3, $zero, 0x7B
/* 0468 */ sb     $t2, 0x94($sp)
/* 046C */ mul.s  $f18, $f10, $f16
/* 0470 */ sw     $t1, 0x3C($sp)
/* 0474 */ sh     $t3, 0x76($sp)
/* 0478 */ addiu  $a0, $zero, 0x32
/* 047C */ addiu  $a1, $zero, 0x64
/* 0480 */ jalr   $t9
/* 0484 */ swc1   $f18, 0x60($sp)
/* 0488 */ lw     $gp, 0x18($sp)
/* 048C */ mtc1   $v0, $f4
/* 0490 */ lw     $a2, 0xA0($sp)
/* 0494 */ lw     $at, GOT_ro($gp)
/* 0498 */ cvt.s.w $f6, $f4
/* 049C */ lwc1   $f4, 0x8($a2)
/* 04A0 */ lwc1   $f8, %lo(ro_60)($at)
/* 04A4 */ lw     $at, GOT_ro($gp)
/* 04A8 */ mul.s  $f10, $f6, $f8
/* 04AC */ lwc1   $f16, %lo(ro_64)($at)
/* 04B0 */ lw     $at, GOT_ro($gp)
/* 04B4 */ lwc1   $f8, %lo(ro_68)($at)
/* 04B8 */ mul.s  $f18, $f10, $f16
/* 04BC */ nop
/* 04C0 */ mul.s  $f6, $f18, $f4
/* 04C4 */ add.s  $f10, $f6, $f8
/* 04C8 */ b      .LF28
/* 04CC */ swc1   $f10, 0x70($sp)
.L4D0:
/* 04D0 */ lw     $t9, GOT_func_800155C4($gp)
/* 04D4 */ addiu  $a0, $zero, -0x1E
/* 04D8 */ addiu  $a1, $zero, 0x1E
/* 04DC */ jalr   $t9
/* 04E0 */ nop
/* 04E4 */ lw     $gp, 0x18($sp)
/* 04E8 */ mtc1   $v0, $f16
/* 04EC */ addiu  $a0, $zero, -0x5
/* 04F0 */ lw     $at, GOT_ro($gp)
/* 04F4 */ cvt.s.w $f18, $f16
/* 04F8 */ lw     $t9, GOT_func_800155C4($gp)
/* 04FC */ lwc1   $f4, %lo(ro_6C)($at)
/* 0500 */ addiu  $a1, $zero, 0x5
/* 0504 */ mul.s  $f6, $f18, $f4
/* 0508 */ jalr   $t9
/* 050C */ swc1   $f6, 0x58($sp)
/* 0510 */ lw     $gp, 0x18($sp)
/* 0514 */ mtc1   $v0, $f8
/* 0518 */ addiu  $a0, $zero, -0x1E
/* 051C */ lw     $at, GOT_ro($gp)
/* 0520 */ cvt.s.w $f10, $f8
/* 0524 */ lw     $t9, GOT_func_800155C4($gp)
/* 0528 */ lwc1   $f16, %lo(ro_70)($at)
/* 052C */ addiu  $a1, $zero, 0x1E
/* 0530 */ mul.s  $f18, $f10, $f16
/* 0534 */ jalr   $t9
/* 0538 */ swc1   $f18, 0x5C($sp)
/* 053C */ lw     $gp, 0x18($sp)
/* 0540 */ mtc1   $v0, $f4
/* 0544 */ mtc1   $zero, $f2
/* 0548 */ lw     $at, GOT_ro($gp)
/* 054C */ cvt.s.w $f6, $f4
/* 0550 */ lw     $t9, GOT_func_800155C4($gp)
/* 0554 */ lwc1   $f8, %lo(ro_74)($at)
/* 0558 */ addiu  $a0, $zero, -0x6
/* 055C */ addiu  $a1, $zero, 0x2
/* 0560 */ swc1   $f2, 0x64($sp)
/* 0564 */ mul.s  $f10, $f6, $f8
/* 0568 */ jalr   $t9
/* 056C */ swc1   $f10, 0x60($sp)
/* 0570 */ lw     $gp, 0x18($sp)
/* 0574 */ mtc1   $v0, $f16
/* 0578 */ mtc1   $zero, $f2
/* 057C */ lw     $at, GOT_ro($gp)
/* 0580 */ cvt.s.w $f18, $f16
/* 0584 */ lui    $t5, 0x8008
/* 0588 */ lwc1   $f4, %lo(ro_78)($at)
/* 058C */ addiu  $t4, $zero, 0x32
/* 0590 */ ori    $t5, $t5, 0x208
/* 0594 */ addiu  $t6, $zero, 0x60
/* 0598 */ addiu  $t7, $zero, 0x7F00
/* 059C */ addiu  $t8, $zero, 0x6400
/* 05A0 */ addiu  $t9, $zero, 0x5A00
/* 05A4 */ addiu  $t0, $zero, 0x20
/* 05A8 */ addiu  $t2, $zero, 0x7F
/* 05AC */ swc1   $f18, 0x68($sp)
/* 05B0 */ sw     $t4, 0x3C($sp)
/* 05B4 */ sw     $t5, 0x78($sp)
/* 05B8 */ sh     $t6, 0x76($sp)
/* 05BC */ sh     $t7, 0x8C($sp)
/* 05C0 */ sh     $t8, 0x8E($sp)
/* 05C4 */ sh     $zero, 0x90($sp)
/* 05C8 */ sw     $t9, 0x80($sp)
/* 05CC */ sw     $zero, 0x84($sp)
/* 05D0 */ sw     $zero, 0x88($sp)
/* 05D4 */ sw     $t0, 0x7C($sp)
/* 05D8 */ sb     $t2, 0x94($sp)
/* 05DC */ swc1   $f2, 0x6C($sp)
/* 05E0 */ b      .LF28
/* 05E4 */ swc1   $f4, 0x70($sp)
.L5E8:
/* 05E8 */ b      .LFF0
/* 05EC */ addiu  $v0, $zero, -0x1
.L5F0:
/* 05F0 */ lw     $t9, GOT_func_800155C4($gp)
/* 05F4 */ addiu  $a0, $zero, -0x32
/* 05F8 */ addiu  $a1, $zero, 0x32
/* 05FC */ jalr   $t9
/* 0600 */ sw     $a2, 0xA0($sp)
/* 0604 */ lw     $gp, 0x18($sp)
/* 0608 */ mtc1   $v0, $f6
/* 060C */ addiu  $a0, $zero, -0x32
/* 0610 */ lw     $at, GOT_ro($gp)
/* 0614 */ cvt.s.w $f8, $f6
/* 0618 */ lw     $t9, GOT_func_800155C4($gp)
/* 061C */ lwc1   $f10, %lo(ro_7C)($at)
/* 0620 */ addiu  $a1, $zero, 0x32
/* 0624 */ mul.s  $f16, $f8, $f10
/* 0628 */ jalr   $t9
/* 062C */ swc1   $f16, 0x58($sp)
/* 0630 */ lw     $gp, 0x18($sp)
/* 0634 */ mtc1   $v0, $f18
/* 0638 */ addiu  $a0, $zero, -0x32
/* 063C */ lw     $at, GOT_ro($gp)
/* 0640 */ cvt.s.w $f4, $f18
/* 0644 */ lw     $t9, GOT_func_800155C4($gp)
/* 0648 */ lwc1   $f6, %lo(ro_80)($at)
/* 064C */ addiu  $a1, $zero, 0x32
/* 0650 */ mul.s  $f8, $f4, $f6
/* 0654 */ jalr   $t9
/* 0658 */ swc1   $f8, 0x5C($sp)
/* 065C */ lw     $gp, 0x18($sp)
/* 0660 */ mtc1   $v0, $f10
/* 0664 */ addiu  $a0, $zero, 0xA
/* 0668 */ lw     $at, GOT_ro($gp)
/* 066C */ cvt.s.w $f16, $f10
/* 0670 */ lw     $t9, GOT_func_800155C4($gp)
/* 0674 */ lwc1   $f18, %lo(ro_84)($at)
/* 0678 */ addiu  $a1, $zero, 0x14
/* 067C */ mul.s  $f4, $f16, $f18
/* 0680 */ jalr   $t9
/* 0684 */ swc1   $f4, 0x60($sp)
/* 0688 */ lw     $gp, 0x18($sp)
/* 068C */ mtc1   $v0, $f6
/* 0690 */ lw     $a2, 0xA0($sp)
/* 0694 */ lw     $at, GOT_ro($gp)
/* 0698 */ cvt.s.w $f8, $f6
/* 069C */ lui    $t3, 0x8
/* 06A0 */ lwc1   $f10, %lo(ro_88)($at)
/* 06A4 */ addiu  $t1, $zero, 0x32
/* 06A8 */ ori    $t3, $t3, 0x210
/* 06AC */ sw     $t1, 0x3C($sp)
/* 06B0 */ mul.s  $f16, $f8, $f10
/* 06B4 */ sw     $t3, 0x78($sp)
/* 06B8 */ addiu  $t4, $zero, 0x65
/* 06BC */ beqz   $a2, .L6E0
/* 06C0 */ swc1   $f16, 0x70($sp)
/* 06C4 */ mtc1   $zero, $f2
/* 06C8 */ lwc1   $f0, 0x8($a2)
/* 06CC */ lui    $at, 0x3F80
/* 06D0 */ c.eq.s $f2, $f0
/* 06D4 */ nop
/* 06D8 */ bc1fl  .L6EC
/* 06DC */ mtc1   $at, $f18
.L6E0:
/* 06E0 */ b      .LF28
/* 06E4 */ sh     $t4, 0x76($sp)
/* 06E8 */ mtc1   $at, $f18
.L6EC:
/* 06EC */ addiu  $t5, $zero, 0x1FE
/* 06F0 */ addiu  $t6, $zero, 0x7B
/* 06F4 */ c.eq.s $f18, $f0
/* 06F8 */ nop
/* 06FC */ bc1f   .L70C
/* 0700 */ nop
/* 0704 */ b      .LF28
/* 0708 */ sh     $t5, 0x76($sp)
.L70C:
/* 070C */ b      .LF28
/* 0710 */ sh     $t6, 0x76($sp)
.L714:
/* 0714 */ lw     $t9, GOT_func_800155C4($gp)
/* 0718 */ addiu  $a0, $zero, -0xA
/* 071C */ addiu  $a1, $zero, 0xA
/* 0720 */ jalr   $t9
/* 0724 */ nop
/* 0728 */ mtc1   $v0, $f4
/* 072C */ lui    $at, 0x4040
/* 0730 */ mtc1   $at, $f8
/* 0734 */ cvt.s.w $f6, $f4
/* 0738 */ lw     $gp, 0x18($sp)
/* 073C */ lwc1   $f16, 0x64($sp)
/* 0740 */ addiu  $a0, $zero, -0x1E
/* 0744 */ lw     $t9, GOT_func_800155C4($gp)
/* 0748 */ or     $a1, $zero, $zero
/* 074C */ div.s  $f10, $f6, $f8
/* 0750 */ add.s  $f18, $f16, $f10
/* 0754 */ jalr   $t9
/* 0758 */ swc1   $f18, 0x64($sp)
/* 075C */ mtc1   $v0, $f4
/* 0760 */ lui    $at, 0x4120
/* 0764 */ mtc1   $at, $f8
/* 0768 */ cvt.s.w $f6, $f4
/* 076C */ lw     $gp, 0x18($sp)
/* 0770 */ lwc1   $f10, 0x68($sp)
/* 0774 */ addiu  $a0, $zero, -0xA
/* 0778 */ lw     $t9, GOT_func_800155C4($gp)
/* 077C */ addiu  $a1, $zero, 0xA
/* 0780 */ div.s  $f16, $f6, $f8
/* 0784 */ add.s  $f18, $f10, $f16
/* 0788 */ jalr   $t9
/* 078C */ swc1   $f18, 0x68($sp)
/* 0790 */ mtc1   $v0, $f4
/* 0794 */ lui    $at, 0x4040
/* 0798 */ mtc1   $at, $f8
/* 079C */ cvt.s.w $f6, $f4
/* 07A0 */ lw     $gp, 0x18($sp)
/* 07A4 */ lwc1   $f16, 0x6C($sp)
/* 07A8 */ addiu  $a0, $zero, -0x14
/* 07AC */ lw     $t9, GOT_func_800155C4($gp)
/* 07B0 */ addiu  $a1, $zero, 0x14
/* 07B4 */ div.s  $f10, $f6, $f8
/* 07B8 */ add.s  $f18, $f16, $f10
/* 07BC */ jalr   $t9
/* 07C0 */ swc1   $f18, 0x6C($sp)
/* 07C4 */ lw     $gp, 0x18($sp)
/* 07C8 */ mtc1   $v0, $f4
/* 07CC */ addiu  $a0, $zero, 0x28
/* 07D0 */ lw     $at, GOT_ro($gp)
/* 07D4 */ cvt.s.w $f6, $f4
/* 07D8 */ lw     $t9, GOT_func_800155C4($gp)
/* 07DC */ lwc1   $f8, %lo(ro_8C)($at)
/* 07E0 */ addiu  $a1, $zero, 0x64
/* 07E4 */ mul.s  $f16, $f6, $f8
/* 07E8 */ jalr   $t9
/* 07EC */ swc1   $f16, 0x58($sp)
/* 07F0 */ negu   $t7, $v0
/* 07F4 */ mtc1   $t7, $f10
/* 07F8 */ lw     $gp, 0x18($sp)
/* 07FC */ addiu  $a0, $zero, -0x14
/* 0800 */ cvt.s.w $f18, $f10
/* 0804 */ lw     $at, GOT_ro($gp)
/* 0808 */ lw     $t9, GOT_func_800155C4($gp)
/* 080C */ addiu  $a1, $zero, 0x14
/* 0810 */ lwc1   $f4, %lo(ro_90)($at)
/* 0814 */ mul.s  $f6, $f18, $f4
/* 0818 */ jalr   $t9
/* 081C */ swc1   $f6, 0x5C($sp)
/* 0820 */ lw     $gp, 0x18($sp)
/* 0824 */ mtc1   $v0, $f8
/* 0828 */ addiu  $a0, $zero, 0xA
/* 082C */ lw     $at, GOT_ro($gp)
/* 0830 */ cvt.s.w $f16, $f8
/* 0834 */ lw     $t9, GOT_func_800155C4($gp)
/* 0838 */ lwc1   $f10, %lo(ro_94)($at)
/* 083C */ addiu  $a1, $zero, 0x14
/* 0840 */ mul.s  $f18, $f16, $f10
/* 0844 */ jalr   $t9
/* 0848 */ swc1   $f18, 0x60($sp)
/* 084C */ lw     $gp, 0x18($sp)
/* 0850 */ mtc1   $v0, $f4
/* 0854 */ lui    $t9, 0x18
/* 0858 */ lw     $at, GOT_ro($gp)
/* 085C */ cvt.s.w $f6, $f4
/* 0860 */ ori    $t9, $t9, 0x100
/* 0864 */ lwc1   $f8, %lo(ro_98)($at)
/* 0868 */ sw     $t9, 0x78($sp)
/* 086C */ lw     $t9, GOT_func_800155C4($gp)
/* 0870 */ addiu  $t8, $zero, 0x1F4
/* 0874 */ mul.s  $f16, $f6, $f8
/* 0878 */ addiu  $t0, $zero, 0x61
/* 087C */ sw     $t8, 0x3C($sp)
/* 0880 */ sh     $t0, 0x76($sp)
/* 0884 */ addiu  $a0, $zero, 0x96
/* 0888 */ addiu  $a1, $zero, 0xFA
/* 088C */ jalr   $t9
/* 0890 */ swc1   $f16, 0x70($sp)
/* 0894 */ lw     $gp, 0x18($sp)
/* 0898 */ b      .LF28
/* 089C */ sb     $v0, 0x94($sp)
.L8A0:
/* 08A0 */ lw     $t9, GOT_func_800155C4($gp)
/* 08A4 */ addiu  $a0, $zero, -0x4B0
/* 08A8 */ addiu  $a1, $zero, 0x4B0
/* 08AC */ jalr   $t9
/* 08B0 */ nop
/* 08B4 */ mtc1   $v0, $f10
/* 08B8 */ lui    $at, 0x42C8
/* 08BC */ mtc1   $at, $f4
/* 08C0 */ cvt.s.w $f18, $f10
/* 08C4 */ lw     $gp, 0x18($sp)
/* 08C8 */ addiu  $a0, $zero, -0x4B0
/* 08CC */ addiu  $a1, $zero, 0x4B0
/* 08D0 */ lw     $t9, GOT_func_800155C4($gp)
/* 08D4 */ div.s  $f6, $f18, $f4
/* 08D8 */ jalr   $t9
/* 08DC */ swc1   $f6, 0x64($sp)
/* 08E0 */ mtc1   $v0, $f8
/* 08E4 */ lui    $at, 0x42C8
/* 08E8 */ mtc1   $at, $f10
/* 08EC */ cvt.s.w $f16, $f8
/* 08F0 */ lw     $gp, 0x18($sp)
/* 08F4 */ addiu  $a0, $zero, 0x1E
/* 08F8 */ addiu  $a1, $zero, 0x46
/* 08FC */ lw     $t9, GOT_func_800155C4($gp)
/* 0900 */ div.s  $f18, $f16, $f10
/* 0904 */ jalr   $t9
/* 0908 */ swc1   $f18, 0x6C($sp)
/* 090C */ lw     $gp, 0x18($sp)
/* 0910 */ mtc1   $v0, $f4
/* 0914 */ or     $a0, $zero, $zero
/* 0918 */ lw     $at, GOT_ro($gp)
/* 091C */ cvt.s.w $f6, $f4
/* 0920 */ lw     $t9, GOT_func_800155C4($gp)
/* 0924 */ lwc1   $f8, %lo(ro_9C)($at)
/* 0928 */ addiu  $a1, $zero, 0x14
/* 092C */ mul.s  $f16, $f6, $f8
/* 0930 */ jalr   $t9
/* 0934 */ swc1   $f16, 0x5C($sp)
/* 0938 */ lw     $gp, 0x18($sp)
/* 093C */ mtc1   $v0, $f10
/* 0940 */ lui    $t1, 0x8
/* 0944 */ lw     $at, GOT_ro($gp)
/* 0948 */ cvt.s.w $f18, $f10
/* 094C */ addiu  $t2, $zero, 0xC8
/* 0950 */ lwc1   $f4, %lo(ro_A0)($at)
/* 0954 */ lw     $at, GOT_ro($gp)
/* 0958 */ ori    $t1, $t1, 0x100
/* 095C */ addiu  $t3, $zero, 0x33
/* 0960 */ mul.s  $f6, $f18, $f4
/* 0964 */ lwc1   $f8, %lo(ro_A4)($at)
/* 0968 */ addiu  $t4, $zero, 0xB4
/* 096C */ lui    $t5, 0x10
/* 0970 */ sw     $t2, 0x3C($sp)
/* 0974 */ sw     $t1, 0x78($sp)
/* 0978 */ sh     $t3, 0x76($sp)
/* 097C */ add.s  $f16, $f6, $f8
/* 0980 */ sb     $t4, 0x94($sp)
/* 0984 */ sw     $t5, 0x7C($sp)
/* 0988 */ b      .LF28
/* 098C */ swc1   $f16, 0x70($sp)
.L990:
/* 0990 */ lw     $t9, GOT_func_800155C4($gp)
/* 0994 */ addiu  $a0, $zero, -0x3E8
/* 0998 */ addiu  $a1, $zero, 0x3E8
/* 099C */ jalr   $t9
/* 09A0 */ nop
/* 09A4 */ mtc1   $v0, $f10
/* 09A8 */ lui    $at, 0x42C8
/* 09AC */ mtc1   $at, $f4
/* 09B0 */ cvt.s.w $f18, $f10
/* 09B4 */ lw     $gp, 0x18($sp)
/* 09B8 */ addiu  $a0, $zero, -0x3E8
/* 09BC */ addiu  $a1, $zero, 0x3E8
/* 09C0 */ lw     $t9, GOT_func_800155C4($gp)
/* 09C4 */ div.s  $f6, $f18, $f4
/* 09C8 */ jalr   $t9
/* 09CC */ swc1   $f6, 0x64($sp)
/* 09D0 */ mtc1   $v0, $f8
/* 09D4 */ lui    $at, 0x42C8
/* 09D8 */ mtc1   $at, $f10
/* 09DC */ cvt.s.w $f16, $f8
/* 09E0 */ lw     $gp, 0x18($sp)
/* 09E4 */ addiu  $a0, $zero, 0x1E
/* 09E8 */ addiu  $a1, $zero, 0x46
/* 09EC */ lw     $t9, GOT_func_800155C4($gp)
/* 09F0 */ div.s  $f18, $f16, $f10
/* 09F4 */ jalr   $t9
/* 09F8 */ swc1   $f18, 0x6C($sp)
/* 09FC */ lw     $gp, 0x18($sp)
/* 0A00 */ mtc1   $v0, $f4
/* 0A04 */ or     $a0, $zero, $zero
/* 0A08 */ lw     $at, GOT_ro($gp)
/* 0A0C */ cvt.s.w $f6, $f4
/* 0A10 */ lw     $t9, GOT_func_800155C4($gp)
/* 0A14 */ lwc1   $f8, %lo(ro_A8)($at)
/* 0A18 */ addiu  $a1, $zero, 0x14
/* 0A1C */ mul.s  $f16, $f6, $f8
/* 0A20 */ jalr   $t9
/* 0A24 */ swc1   $f16, 0x5C($sp)
/* 0A28 */ lw     $gp, 0x18($sp)
/* 0A2C */ mtc1   $v0, $f10
/* 0A30 */ lui    $t7, 0x8
/* 0A34 */ lw     $at, GOT_ro($gp)
/* 0A38 */ cvt.s.w $f18, $f10
/* 0A3C */ addiu  $t6, $zero, 0xFA
/* 0A40 */ lwc1   $f4, %lo(ro_AC)($at)
/* 0A44 */ lw     $at, GOT_ro($gp)
/* 0A48 */ ori    $t7, $t7, 0x100
/* 0A4C */ addiu  $t8, $zero, 0x33
/* 0A50 */ mul.s  $f6, $f18, $f4
/* 0A54 */ lwc1   $f8, %lo(ro_B0)($at)
/* 0A58 */ addiu  $t9, $zero, 0xB4
/* 0A5C */ sw     $t6, 0x3C($sp)
/* 0A60 */ sw     $t7, 0x78($sp)
/* 0A64 */ sh     $t8, 0x76($sp)
/* 0A68 */ sb     $t9, 0x94($sp)
/* 0A6C */ add.s  $f16, $f6, $f8
/* 0A70 */ b      .LF28
/* 0A74 */ swc1   $f16, 0x70($sp)
.LA78:
/* 0A78 */ lw     $at, GOT_ro($gp)
/* 0A7C */ mtc1   $zero, $f2
/* 0A80 */ lui    $t0, 0x8
/* 0A84 */ lwc1   $f10, %lo(ro_B4)($at)
/* 0A88 */ ori    $t0, $t0, 0x800
/* 0A8C */ addiu  $t2, $zero, 0x76
/* 0A90 */ addiu  $t1, $zero, 0xD2
/* 0A94 */ addiu  $t3, $zero, 0x64
/* 0A98 */ sw     $t0, 0x78($sp)
/* 0A9C */ sh     $t2, 0x76($sp)
/* 0AA0 */ sb     $t1, 0x94($sp)
/* 0AA4 */ sw     $t3, 0x3C($sp)
/* 0AA8 */ swc1   $f2, 0x64($sp)
/* 0AAC */ swc1   $f2, 0x68($sp)
/* 0AB0 */ swc1   $f2, 0x6C($sp)
/* 0AB4 */ b      .LF28
/* 0AB8 */ swc1   $f10, 0x70($sp)
.LABC:
/* 0ABC */ lw     $v1, 0xAC($sp)
/* 0AC0 */ bnez   $v1, .LAD0
/* 0AC4 */ nop
/* 0AC8 */ b      .LFF0
/* 0ACC */ or     $v0, $zero, $zero
.LAD0:
/* 0AD0 */ bnez   $a2, .LB04
/* 0AD4 */ or     $a0, $zero, $zero
/* 0AD8 */ lw     $v0, GOT_bss($gp)
/* 0ADC */ lui    $at, 0x3F80
/* 0AE0 */ mtc1   $at, $f18
/* 0AE4 */ addiu  $a2, $v0, %lo(bss_0)
/* 0AE8 */ swc1   $f0, 0xC($a2)
/* 0AEC */ swc1   $f0, 0x10($a2)
/* 0AF0 */ swc1   $f0, 0x14($a2)
/* 0AF4 */ sh     $zero, 0x0($a2)
/* 0AF8 */ sh     $zero, 0x2($a2)
/* 0AFC */ sh     $zero, 0x4($a2)
/* 0B00 */ swc1   $f18, 0x8($a2)
.LB04:
/* 0B04 */ beqz   $a2, .LB24
/* 0B08 */ nop
/* 0B0C */ lwc1   $f4, 0xC($a2)
/* 0B10 */ swc1   $f4, 0x64($sp)
/* 0B14 */ lwc1   $f6, 0x10($a2)
/* 0B18 */ swc1   $f6, 0x68($sp)
/* 0B1C */ lwc1   $f8, 0x14($a2)
/* 0B20 */ swc1   $f8, 0x6C($sp)
.LB24:
/* 0B24 */ beqz   $v1, .LB68
/* 0B28 */ nop
/* 0B2C */ lw     $t9, GOT_func_800155C4($gp)
/* 0B30 */ lwc1   $f16, 0x0($v1)
/* 0B34 */ addiu  $a1, $zero, 0x14
/* 0B38 */ jalr   $t9
/* 0B3C */ swc1   $f16, 0x58($sp)
/* 0B40 */ lw     $gp, 0x18($sp)
/* 0B44 */ mtc1   $v0, $f10
/* 0B48 */ lw     $v1, 0xAC($sp)
/* 0B4C */ lw     $at, GOT_ro($gp)
/* 0B50 */ cvt.s.w $f18, $f10
/* 0B54 */ lwc1   $f4, %lo(ro_B8)($at)
/* 0B58 */ mul.s  $f6, $f18, $f4
/* 0B5C */ swc1   $f6, 0x5C($sp)
/* 0B60 */ lwc1   $f8, 0x4($v1)
/* 0B64 */ swc1   $f8, 0x60($sp)
.LB68:
/* 0B68 */ lw     $t9, GOT_func_800155C4($gp)
/* 0B6C */ or     $a0, $zero, $zero
/* 0B70 */ addiu  $a1, $zero, 0xA
/* 0B74 */ jalr   $t9
/* 0B78 */ nop
/* 0B7C */ lw     $gp, 0x18($sp)
/* 0B80 */ mtc1   $v0, $f16
/* 0B84 */ addiu  $a0, $zero, 0xBE
/* 0B88 */ lw     $at, GOT_ro($gp)
/* 0B8C */ cvt.s.w $f10, $f16
/* 0B90 */ lw     $t9, GOT_func_800155C4($gp)
/* 0B94 */ lwc1   $f18, %lo(ro_BC)($at)
/* 0B98 */ lw     $at, GOT_ro($gp)
/* 0B9C */ addiu  $a1, $zero, 0xFA
/* 0BA0 */ mul.s  $f4, $f10, $f18
/* 0BA4 */ lwc1   $f6, %lo(ro_C0)($at)
/* 0BA8 */ add.s  $f0, $f4, $f6
/* 0BAC */ add.s  $f8, $f0, $f0
/* 0BB0 */ jalr   $t9
/* 0BB4 */ swc1   $f8, 0x70($sp)
/* 0BB8 */ lui    $t5, 0x8108
/* 0BBC */ addiu  $t4, $zero, 0xFF
/* 0BC0 */ ori    $t5, $t5, 0x8000
/* 0BC4 */ addiu  $t6, $zero, 0x23C
/* 0BC8 */ lw     $gp, 0x18($sp)
/* 0BCC */ sw     $v0, 0x3C($sp)
/* 0BD0 */ sb     $t4, 0x94($sp)
/* 0BD4 */ sw     $t5, 0x78($sp)
/* 0BD8 */ b      .LF28
/* 0BDC */ sh     $t6, 0x76($sp)
.LBE0:
/* 0BE0 */ lw     $t9, GOT_func_800155C4($gp)
/* 0BE4 */ addiu  $a0, $zero, -0x32
/* 0BE8 */ addiu  $a1, $zero, 0x32
/* 0BEC */ jalr   $t9
/* 0BF0 */ nop
/* 0BF4 */ mtc1   $v0, $f16
/* 0BF8 */ lui    $at, 0x42C8
/* 0BFC */ mtc1   $at, $f18
/* 0C00 */ cvt.s.w $f10, $f16
/* 0C04 */ lw     $gp, 0x18($sp)
/* 0C08 */ addiu  $a0, $zero, -0x32
/* 0C0C */ addiu  $a1, $zero, 0x32
/* 0C10 */ lw     $t9, GOT_func_800155C4($gp)
/* 0C14 */ div.s  $f4, $f10, $f18
/* 0C18 */ jalr   $t9
/* 0C1C */ swc1   $f4, 0x64($sp)
/* 0C20 */ mtc1   $v0, $f6
/* 0C24 */ lui    $at, 0x42C8
/* 0C28 */ mtc1   $at, $f16
/* 0C2C */ cvt.s.w $f8, $f6
/* 0C30 */ lw     $gp, 0x18($sp)
/* 0C34 */ addiu  $a0, $zero, -0x32
/* 0C38 */ addiu  $a1, $zero, 0x32
/* 0C3C */ lw     $t9, GOT_func_800155C4($gp)
/* 0C40 */ div.s  $f10, $f8, $f16
/* 0C44 */ jalr   $t9
/* 0C48 */ swc1   $f10, 0x68($sp)
/* 0C4C */ mtc1   $v0, $f18
/* 0C50 */ lui    $at, 0x42C8
/* 0C54 */ mtc1   $at, $f6
/* 0C58 */ cvt.s.w $f4, $f18
/* 0C5C */ lw     $gp, 0x18($sp)
/* 0C60 */ addiu  $a0, $zero, 0x1E
/* 0C64 */ addiu  $a1, $zero, 0x3C
/* 0C68 */ lw     $t9, GOT_func_800155C4($gp)
/* 0C6C */ div.s  $f8, $f4, $f6
/* 0C70 */ jalr   $t9
/* 0C74 */ swc1   $f8, 0x6C($sp)
/* 0C78 */ lw     $gp, 0x18($sp)
/* 0C7C */ mtc1   $v0, $f16
/* 0C80 */ or     $a0, $zero, $zero
/* 0C84 */ lw     $at, GOT_ro($gp)
/* 0C88 */ cvt.s.w $f10, $f16
/* 0C8C */ lw     $t9, GOT_func_800155C4($gp)
/* 0C90 */ lwc1   $f18, %lo(ro_C4)($at)
/* 0C94 */ addiu  $a1, $zero, 0x1
/* 0C98 */ mul.s  $f4, $f10, $f18
/* 0C9C */ jalr   $t9
/* 0CA0 */ swc1   $f4, 0x58($sp)
/* 0CA4 */ beqz   $v0, .LCB8
/* 0CA8 */ lw     $gp, 0x18($sp)
/* 0CAC */ lwc1   $f6, 0x58($sp)
/* 0CB0 */ neg.s  $f8, $f6
/* 0CB4 */ swc1   $f8, 0x58($sp)
.LCB8:
/* 0CB8 */ lw     $t9, GOT_func_800155C4($gp)
/* 0CBC */ addiu  $a0, $zero, 0x1E
/* 0CC0 */ addiu  $a1, $zero, 0x3C
/* 0CC4 */ jalr   $t9
/* 0CC8 */ nop
/* 0CCC */ lw     $gp, 0x18($sp)
/* 0CD0 */ mtc1   $v0, $f16
/* 0CD4 */ or     $a0, $zero, $zero
/* 0CD8 */ lw     $at, GOT_ro($gp)
/* 0CDC */ cvt.s.w $f10, $f16
/* 0CE0 */ lw     $t9, GOT_func_800155C4($gp)
/* 0CE4 */ lwc1   $f18, %lo(ro_C8)($at)
/* 0CE8 */ addiu  $a1, $zero, 0x1
/* 0CEC */ mul.s  $f4, $f10, $f18
/* 0CF0 */ jalr   $t9
/* 0CF4 */ swc1   $f4, 0x5C($sp)
/* 0CF8 */ beqz   $v0, .LD0C
/* 0CFC */ lw     $gp, 0x18($sp)
/* 0D00 */ lwc1   $f6, 0x5C($sp)
/* 0D04 */ neg.s  $f8, $f6
/* 0D08 */ swc1   $f8, 0x5C($sp)
.LD0C:
/* 0D0C */ lw     $t9, GOT_func_800155C4($gp)
/* 0D10 */ addiu  $a0, $zero, 0x1E
/* 0D14 */ addiu  $a1, $zero, 0x3C
/* 0D18 */ jalr   $t9
/* 0D1C */ nop
/* 0D20 */ lw     $gp, 0x18($sp)
/* 0D24 */ mtc1   $v0, $f16
/* 0D28 */ or     $a0, $zero, $zero
/* 0D2C */ lw     $at, GOT_ro($gp)
/* 0D30 */ cvt.s.w $f10, $f16
/* 0D34 */ lw     $t9, GOT_func_800155C4($gp)
/* 0D38 */ lwc1   $f18, %lo(ro_CC)($at)
/* 0D3C */ addiu  $a1, $zero, 0x1
/* 0D40 */ mul.s  $f4, $f10, $f18
/* 0D44 */ jalr   $t9
/* 0D48 */ swc1   $f4, 0x60($sp)
/* 0D4C */ beqz   $v0, .LD60
/* 0D50 */ lw     $gp, 0x18($sp)
/* 0D54 */ lwc1   $f6, 0x60($sp)
/* 0D58 */ neg.s  $f8, $f6
/* 0D5C */ swc1   $f8, 0x60($sp)
.LD60:
/* 0D60 */ lw     $t9, GOT_func_800155C4($gp)
/* 0D64 */ or     $a0, $zero, $zero
/* 0D68 */ addiu  $a1, $zero, 0xA
/* 0D6C */ jalr   $t9
/* 0D70 */ nop
/* 0D74 */ lw     $gp, 0x18($sp)
/* 0D78 */ mtc1   $v0, $f16
/* 0D7C */ lui    $t8, 0x8
/* 0D80 */ lw     $at, GOT_ro($gp)
/* 0D84 */ cvt.s.w $f10, $f16
/* 0D88 */ addiu  $t7, $zero, 0x46
/* 0D8C */ lwc1   $f18, %lo(ro_D0)($at)
/* 0D90 */ lw     $at, GOT_ro($gp)
/* 0D94 */ ori    $t8, $t8, 0x208
/* 0D98 */ addiu  $t9, $zero, 0x76
/* 0D9C */ mul.s  $f4, $f10, $f18
/* 0DA0 */ lwc1   $f6, %lo(ro_D4)($at)
/* 0DA4 */ addiu  $t0, $zero, 0xB4
/* 0DA8 */ lui    $t2, 0x10
/* 0DAC */ sw     $t7, 0x3C($sp)
/* 0DB0 */ sw     $t8, 0x78($sp)
/* 0DB4 */ sh     $t9, 0x76($sp)
/* 0DB8 */ add.s  $f8, $f4, $f6
/* 0DBC */ sb     $t0, 0x94($sp)
/* 0DC0 */ sw     $t2, 0x7C($sp)
/* 0DC4 */ b      .LF28
/* 0DC8 */ swc1   $f8, 0x70($sp)
.LDCC:
/* 0DCC */ beqz   $a2, .LE20
/* 0DD0 */ nop
/* 0DD4 */ lwc1   $f16, 0xC($a2)
/* 0DD8 */ lw     $t1, 0x34($sp)
/* 0DDC */ swc1   $f16, 0x64($sp)
/* 0DE0 */ lwc1   $f10, 0x10($a2)
/* 0DE4 */ lwc1   $f4, 0x64($sp)
/* 0DE8 */ swc1   $f10, 0x68($sp)
/* 0DEC */ lwc1   $f18, 0x14($a2)
/* 0DF0 */ lwc1   $f16, 0x68($sp)
/* 0DF4 */ swc1   $f18, 0x6C($sp)
/* 0DF8 */ lwc1   $f6, 0x18($t1)
/* 0DFC */ sub.s  $f8, $f4, $f6
/* 0E00 */ lwc1   $f4, 0x6C($sp)
/* 0E04 */ swc1   $f8, 0x64($sp)
/* 0E08 */ lwc1   $f10, 0x1C($t1)
/* 0E0C */ sub.s  $f18, $f16, $f10
/* 0E10 */ swc1   $f18, 0x68($sp)
/* 0E14 */ lwc1   $f6, 0x20($t1)
/* 0E18 */ sub.s  $f8, $f4, $f6
/* 0E1C */ swc1   $f8, 0x6C($sp)
.LE20:
/* 0E20 */ lw     $t9, GOT_func_800155C4($gp)
/* 0E24 */ or     $a0, $zero, $zero
/* 0E28 */ addiu  $a1, $zero, 0x28
/* 0E2C */ jalr   $t9
/* 0E30 */ nop
/* 0E34 */ bnez   $v0, .LE4C
/* 0E38 */ lw     $gp, 0x18($sp)
/* 0E3C */ lw     $at, GOT_ro($gp)
/* 0E40 */ lwc1   $f16, %lo(ro_D8)($at)
/* 0E44 */ b      .LE58
/* 0E48 */ swc1   $f16, 0x70($sp)
.LE4C:
/* 0E4C */ lw     $at, GOT_ro($gp)
/* 0E50 */ lwc1   $f10, %lo(ro_DC)($at)
/* 0E54 */ swc1   $f10, 0x70($sp)
.LE58:
/* 0E58 */ lw     $t6, 0x9C($sp)
/* 0E5C */ lui    $t5, 0x8
/* 0E60 */ addiu  $t3, $zero, 0x14
/* 0E64 */ addiu  $t4, $zero, 0xFF
/* 0E68 */ ori    $t5, $t5, 0x210
/* 0E6C */ addiu  $t7, $t6, -0x29E
/* 0E70 */ sw     $t3, 0x3C($sp)
/* 0E74 */ sb     $t4, 0x94($sp)
/* 0E78 */ sw     $t5, 0x78($sp)
/* 0E7C */ b      .LF28
/* 0E80 */ sh     $t7, 0x76($sp)
.LE84:
/* 0E84 */ beqz   $a2, .LEE4
/* 0E88 */ addiu  $t9, $zero, 0x64
/* 0E8C */ lwc1   $f18, 0xC($a2)
/* 0E90 */ lw     $t8, 0x34($sp)
/* 0E94 */ lw     $at, GOT_ro($gp)
/* 0E98 */ swc1   $f18, 0x64($sp)
/* 0E9C */ lwc1   $f4, 0x10($a2)
/* 0EA0 */ lwc1   $f8, 0x64($sp)
/* 0EA4 */ swc1   $f4, 0x68($sp)
/* 0EA8 */ lwc1   $f6, 0x14($a2)
/* 0EAC */ lwc1   $f18, 0x68($sp)
/* 0EB0 */ swc1   $f6, 0x6C($sp)
/* 0EB4 */ lwc1   $f16, 0x18($t8)
/* 0EB8 */ sub.s  $f10, $f8, $f16
/* 0EBC */ lwc1   $f8, 0x6C($sp)
/* 0EC0 */ swc1   $f10, 0x64($sp)
/* 0EC4 */ lwc1   $f4, 0x1C($t8)
/* 0EC8 */ sub.s  $f6, $f18, $f4
/* 0ECC */ lwc1   $f18, %lo(ro_E0)($at)
/* 0ED0 */ swc1   $f6, 0x68($sp)
/* 0ED4 */ lwc1   $f16, 0x20($t8)
/* 0ED8 */ swc1   $f18, 0x60($sp)
/* 0EDC */ sub.s  $f10, $f8, $f16
/* 0EE0 */ swc1   $f10, 0x6C($sp)
.LEE4:
/* 0EE4 */ lw     $at, GOT_ro($gp)
/* 0EE8 */ lw     $t3, 0x9C($sp)
/* 0EEC */ lui    $t2, 0x48
/* 0EF0 */ lwc1   $f4, %lo(ro_E4)($at)
/* 0EF4 */ addiu  $t0, $zero, 0xFF
/* 0EF8 */ ori    $t2, $t2, 0x210
/* 0EFC */ lui    $t1, 0x10
/* 0F00 */ addiu  $t4, $t3, 0x104
/* 0F04 */ sw     $t9, 0x3C($sp)
/* 0F08 */ sb     $t0, 0x94($sp)
/* 0F0C */ sw     $t2, 0x78($sp)
/* 0F10 */ sw     $t1, 0x7C($sp)
/* 0F14 */ sh     $t4, 0x76($sp)
/* 0F18 */ b      .LF28
/* 0F1C */ swc1   $f4, 0x70($sp)
.LF20:
/* 0F20 */ b      .LFF0
/* 0F24 */ addiu  $v0, $zero, -0x1
.LF28:
/* 0F28 */ lw     $t5, 0x78($sp)
/* 0F2C */ lw     $t6, 0xA4($sp)
/* 0F30 */ or     $t7, $t5, $t6
/* 0F34 */ andi   $v0, $t7, 0x1
/* 0F38 */ beqz   $v0, .LF54
/* 0F3C */ sw     $t7, 0x78($sp)
/* 0F40 */ andi   $t8, $t7, 0x2
/* 0F44 */ beqz   $t8, .LF54
/* 0F48 */ xori   $t9, $t7, 0x2
/* 0F4C */ sw     $t9, 0x78($sp)
/* 0F50 */ andi   $v0, $t9, 0x1
.LF54:
/* 0F54 */ beqz   $v0, .LFCC
/* 0F58 */ lw     $t0, 0x24($sp)
/* 0F5C */ beqz   $t0, .LF98
/* 0F60 */ lw     $t2, 0x34($sp)
/* 0F64 */ lwc1   $f6, 0x64($sp)
/* 0F68 */ lwc1   $f8, 0x4C($sp)
/* 0F6C */ lwc1   $f10, 0x68($sp)
/* 0F70 */ lwc1   $f18, 0x50($sp)
/* 0F74 */ add.s  $f16, $f6, $f8
/* 0F78 */ lwc1   $f8, 0x54($sp)
/* 0F7C */ lwc1   $f6, 0x6C($sp)
/* 0F80 */ add.s  $f4, $f10, $f18
/* 0F84 */ swc1   $f16, 0x64($sp)
/* 0F88 */ add.s  $f16, $f6, $f8
/* 0F8C */ swc1   $f4, 0x68($sp)
/* 0F90 */ b      .LFCC
/* 0F94 */ swc1   $f16, 0x6C($sp)
.LF98:
/* 0F98 */ beqz   $t2, .LFCC
/* 0F9C */ lwc1   $f10, 0x64($sp)
/* 0FA0 */ lwc1   $f18, 0x18($t2)
/* 0FA4 */ lwc1   $f6, 0x68($sp)
/* 0FA8 */ add.s  $f4, $f10, $f18
/* 0FAC */ lwc1   $f10, 0x6C($sp)
/* 0FB0 */ swc1   $f4, 0x64($sp)
/* 0FB4 */ lwc1   $f8, 0x1C($t2)
/* 0FB8 */ add.s  $f16, $f6, $f8
/* 0FBC */ swc1   $f16, 0x68($sp)
/* 0FC0 */ lwc1   $f18, 0x20($t2)
/* 0FC4 */ add.s  $f4, $f10, $f18
/* 0FC8 */ swc1   $f4, 0x6C($sp)
.LFCC:
/* 0FCC */ lw     $t1, GOT_D_8008C9B4($gp)
/* 0FD0 */ addiu  $a0, $sp, 0x34
/* 0FD4 */ addiu  $a1, $zero, -0x1
/* 0FD8 */ lw     $t1, 0x0($t1)
/* 0FDC */ lw     $t3, 0x0($t1)
/* 0FE0 */ lw     $t9, 0x8($t3)  # D_8008C9B4[1]
/* 0FE4 */ jalr   $t9
/* 0FE8 */ nop
/* 0FEC */ lw     $gp, 0x18($sp)
.LFF0:
/* 0FF0 */ lw     $ra, 0x1C($sp)
/* 0FF4 */ addiu  $sp, $sp, 0x98
/* 0FF8 */ jr     $ra
/* 0FFC */ nop

dll_rodata
jtbl_0:
    .gpword .L164
    .gpword .L270
    .gpword .L32C
    .gpword .L4D0
    .gpword .L5E8
    .gpword .L5F0
    .gpword .L714
    .gpword .L8A0
    .gpword .L990
    .gpword .LA78
    .gpword .LABC
    .gpword .LBE0
    .gpword .LDCC
    .gpword .LDCC
    .gpword .LDCC
    .gpword .LE84
    .gpword .LE84
    .gpword .LE84
ro_48:
    .word 0x377BA882  # 1.5e-05f
ro_4C:
    .word 0x3BA3D70A  # 0.005f
ro_50:
    .word 0x3BA3D70A  # 0.005f
ro_54:
    .word 0x3D4CCCCD  # 0.05f
ro_58:
    .word 0x3A83126F  # 0.001f
ro_5C:
    .word 0x3A83126F  # 0.001f
ro_60:
    .word 0x3C23D70A  # 0.01f
ro_64:
    .word 0x399D4952  # 0.0003f
ro_68:
    .word 0x3A83126F  # 0.001f
ro_6C:
    .word 0x3CA3D70A  # 0.02f
ro_70:
    .word 0x3C23D70A  # 0.01f
ro_74:
    .word 0x3CA3D70A  # 0.02f
ro_78:
    .word 0x3C23D70A  # 0.01f
ro_7C:
    .word 0x3CA3D70A  # 0.02f
ro_80:
    .word 0x3D4CCCCD  # 0.05f
ro_84:
    .word 0x3CA3D70A  # 0.02f
ro_88:
    .word 0x3851B717  # 5e-05f
ro_8C:
    .word 0x3A83126F  # 0.001f
ro_90:
    .word 0x3B102DE0  # 0.0022f
ro_94:
    .word 0x3A83126F  # 0.001f
ro_98:
    .word 0x3A83126F  # 0.001f
ro_9C:
    .word 0x3B102DE0  # 0.0022f
ro_A0:
    .word 0x38FBA882  # 0.00012f
ro_A4:
    .word 0x3B03126F  # 0.002f
ro_A8:
    .word 0x3B09A027  # 0.0021f
ro_AC:
    .word 0x38FBA882  # 0.00012f
ro_B0:
    .word 0x3AC49BA6  # 0.0015f
ro_B4:
    .word 0x3BF5C28F  # 0.0075f
ro_B8:
    .word 0x3CF5C28F  # 0.03f
ro_BC:
    .word 0x3951B717  # 0.0002f
ro_C0:
    .word 0x3A77B9E0  # 0.000945f
ro_C4:
    .word 0x3BA3D70A  # 0.005f
ro_C8:
    .word 0x3BA3D70A  # 0.005f
ro_CC:
    .word 0x3BA3D70A  # 0.005f
ro_D0:
    .word 0x38FBA882  # 0.00012f
ro_D4:
    .word 0x3A83126F  # 0.001f
ro_D8:
    .word 0x399D4952  # 0.0003f
ro_DC:
    .word 0x3AC49BA6  # 0.0015f
ro_E0:
    .word 0x3E99999A  # 0.3f
ro_E4:
    .word 0x3AC49BA6  # 0.0015f
    .word 0x00000000
    .word 0x00000000

dll_bss
bss_0: .space 0x20
