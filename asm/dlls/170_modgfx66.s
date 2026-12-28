# DLL 170 (id 0x1042): modgfx66 (effect script for modgfx (DLL 14))
# text 0x960, rodata 0x20, data 0x50, bss 0x0
.include "dll.inc"

dll_header 1, 1, 1
dll_ctor   modgfx66_ctor
dll_dtor   modgfx66_dtor
dll_export modgfx66_func_18  # 0
dll_header_end

dll_got
got_import func_800155C4, 0x10
got_import D_8008C9B8, 0x14
dll_gp_relocs
    .word modgfx66_func_18
dll_data_relocs
dll_got_end

dll_text

glabel modgfx66_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel modgfx66_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel modgfx66_func_18
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x3D8
/* 0028 */ sw     $ra, 0x34($sp)
/* 002C */ sw     $gp, 0x30($sp)
/* 0030 */ sw     $s0, 0x2C($sp)
/* 0034 */ sdc1   $f20, 0x20($sp)
/* 0038 */ sw     $a0, 0x3D8($sp)
/* 003C */ sw     $a1, 0x3DC($sp)
/* 0040 */ sw     $a2, 0x3E0($sp)
/* 0044 */ sw     $a3, 0x3E4($sp)
/* 0048 */ lw     $t7, GOT_data($gp)
/* 004C */ addiu  $t6, $sp, 0x50
/* 0050 */ or     $a0, $zero, $zero
/* 0054 */ addiu  $t7, $t7, %lo(data_3C)
/* 0058 */ lw     $at, 0x0($t7)
/* 005C */ lw     $t0, 0x4($t7)
/* 0060 */ addiu  $a1, $zero, 0x14
/* 0064 */ sw     $at, 0x0($t6)
/* 0068 */ lw     $at, 0x8($t7)
/* 006C */ sw     $t0, 0x4($t6)
/* 0070 */ sw     $at, 0x8($t6)
/* 0074 */ lhu    $at, 0xC($t7)
/* 0078 */ sh     $at, 0xC($t6)
/* 007C */ lw     $t9, GOT_func_800155C4($gp)
/* 0080 */ jalr   $t9
/* 0084 */ nop
/* 0088 */ lw     $gp, 0x30($sp)
/* 008C */ lh     $t1, 0x52($sp)
/* 0090 */ addiu  $a0, $zero, -0x14
/* 0094 */ lw     $t9, GOT_func_800155C4($gp)
/* 0098 */ addu   $t2, $t1, $v0
/* 009C */ sh     $t2, 0x52($sp)
/* 00A0 */ jalr   $t9
/* 00A4 */ addiu  $a1, $zero, 0x14
/* 00A8 */ lw     $gp, 0x30($sp)
/* 00AC */ lh     $t3, 0x54($sp)
/* 00B0 */ addiu  $a0, $zero, -0x14
/* 00B4 */ lw     $t9, GOT_func_800155C4($gp)
/* 00B8 */ addu   $t4, $t3, $v0
/* 00BC */ sh     $t4, 0x54($sp)
/* 00C0 */ jalr   $t9
/* 00C4 */ addiu  $a1, $zero, 0x14
/* 00C8 */ lh     $t5, 0x56($sp)
/* 00CC */ lw     $gp, 0x30($sp)
/* 00D0 */ addiu  $a0, $zero, -0x14
/* 00D4 */ addu   $t9, $t5, $v0
/* 00D8 */ sh     $t9, 0x56($sp)
/* 00DC */ lw     $t9, GOT_func_800155C4($gp)
/* 00E0 */ addiu  $a1, $zero, 0x14
/* 00E4 */ jalr   $t9
/* 00E8 */ nop
/* 00EC */ lh     $t8, 0x58($sp)
/* 00F0 */ lw     $t7, 0x3DC($sp)
/* 00F4 */ lw     $gp, 0x30($sp)
/* 00F8 */ addu   $t6, $t8, $v0
/* 00FC */ sh     $t6, 0x58($sp)
/* 0100 */ bnez   $t7, .L19C
/* 0104 */ addiu  $s0, $sp, 0x78
/* 0108 */ lw     $t1, GOT_data($gp)
/* 010C */ lw     $t9, GOT_func_800155C4($gp)
/* 0110 */ addiu  $t0, $zero, 0x3
/* 0114 */ addiu  $t2, $zero, 0x8
/* 0118 */ addiu  $t1, $t1, %lo(data_34)
/* 011C */ sb     $zero, 0x8E($sp)
/* 0120 */ sh     $t0, 0x8C($sp)
/* 0124 */ sw     $t1, 0x88($sp)
/* 0128 */ sw     $t2, 0x78($sp)
/* 012C */ or     $a0, $zero, $zero
/* 0130 */ jalr   $t9
/* 0134 */ addiu  $a1, $zero, 0x69
/* 0138 */ addiu  $t3, $v0, 0x8C
/* 013C */ mtc1   $t3, $f4
/* 0140 */ lw     $gp, 0x30($sp)
/* 0144 */ or     $a0, $zero, $zero
/* 0148 */ cvt.s.w $f6, $f4
/* 014C */ lw     $t9, GOT_func_800155C4($gp)
/* 0150 */ addiu  $a1, $zero, 0x69
/* 0154 */ jalr   $t9
/* 0158 */ swc1   $f6, 0x7C($sp)
/* 015C */ addiu  $t4, $v0, 0x8C
/* 0160 */ mtc1   $t4, $f8
/* 0164 */ lw     $gp, 0x30($sp)
/* 0168 */ or     $a0, $zero, $zero
/* 016C */ cvt.s.w $f10, $f8
/* 0170 */ lw     $t9, GOT_func_800155C4($gp)
/* 0174 */ addiu  $a1, $zero, 0x1E
/* 0178 */ jalr   $t9
/* 017C */ swc1   $f10, 0x80($sp)
/* 0180 */ addiu  $t5, $v0, 0xE1
/* 0184 */ mtc1   $t5, $f16
/* 0188 */ lw     $gp, 0x30($sp)
/* 018C */ addiu  $s0, $sp, 0x90
/* 0190 */ cvt.s.w $f18, $f16
/* 0194 */ b      .L238
/* 0198 */ swc1   $f18, 0x84($sp)
.L19C:
/* 019C */ lw     $t9, 0x3DC($sp)
/* 01A0 */ addiu  $at, $zero, 0x1
/* 01A4 */ addiu  $t8, $zero, 0x3
/* 01A8 */ bne    $t9, $at, .L238
/* 01AC */ addiu  $t7, $zero, 0x8
/* 01B0 */ lw     $t6, GOT_data($gp)
/* 01B4 */ lw     $t9, GOT_func_800155C4($gp)
/* 01B8 */ sb     $zero, 0x8E($sp)
/* 01BC */ addiu  $t6, $t6, %lo(data_34)
/* 01C0 */ sh     $t8, 0x8C($sp)
/* 01C4 */ sw     $t6, 0x88($sp)
/* 01C8 */ sw     $t7, 0x78($sp)
/* 01CC */ or     $a0, $zero, $zero
/* 01D0 */ jalr   $t9
/* 01D4 */ addiu  $a1, $zero, 0x1E
/* 01D8 */ addiu  $t0, $v0, 0xE1
/* 01DC */ mtc1   $t0, $f4
/* 01E0 */ lw     $gp, 0x30($sp)
/* 01E4 */ or     $a0, $zero, $zero
/* 01E8 */ cvt.s.w $f6, $f4
/* 01EC */ lw     $t9, GOT_func_800155C4($gp)
/* 01F0 */ addiu  $a1, $zero, 0x69
/* 01F4 */ jalr   $t9
/* 01F8 */ swc1   $f6, 0x7C($sp)
/* 01FC */ addiu  $t1, $v0, 0x8C
/* 0200 */ mtc1   $t1, $f8
/* 0204 */ lw     $gp, 0x30($sp)
/* 0208 */ or     $a0, $zero, $zero
/* 020C */ cvt.s.w $f10, $f8
/* 0210 */ lw     $t9, GOT_func_800155C4($gp)
/* 0214 */ addiu  $a1, $zero, 0x41
/* 0218 */ jalr   $t9
/* 021C */ swc1   $f10, 0x80($sp)
/* 0220 */ addiu  $t2, $v0, 0x78
/* 0224 */ mtc1   $t2, $f16
/* 0228 */ lw     $gp, 0x30($sp)
/* 022C */ addiu  $s0, $sp, 0x90
/* 0230 */ cvt.s.w $f18, $f16
/* 0234 */ swc1   $f18, 0x84($sp)
.L238:
/* 0238 */ lw     $t9, GOT_func_800155C4($gp)
/* 023C */ addiu  $a0, $zero, -0x36B0
/* 0240 */ addiu  $a1, $zero, 0x36B0
/* 0244 */ jalr   $t9
/* 0248 */ nop
/* 024C */ mtc1   $v0, $f4
/* 0250 */ lw     $gp, 0x30($sp)
/* 0254 */ addiu  $a0, $zero, -0x2EE0
/* 0258 */ cvt.s.w $f6, $f4
/* 025C */ lw     $t9, GOT_func_800155C4($gp)
/* 0260 */ addiu  $a1, $zero, 0x2EE0
/* 0264 */ jalr   $t9
/* 0268 */ swc1   $f6, 0x64($sp)
/* 026C */ mtc1   $v0, $f8
/* 0270 */ lw     $gp, 0x30($sp)
/* 0274 */ mtc1   $zero, $f20
/* 0278 */ cvt.s.w $f0, $f8
/* 027C */ addiu  $t3, $zero, 0x80
/* 0280 */ lw     $a2, GOT_data($gp)
/* 0284 */ lui    $at, 0x3F80
/* 0288 */ mtc1   $at, $f16
/* 028C */ addiu  $v1, $zero, 0x3
/* 0290 */ swc1   $f0, 0x60($sp)
/* 0294 */ sb     $zero, 0x16($s0)
/* 0298 */ sh     $zero, 0x14($s0)
/* 029C */ sw     $zero, 0x10($s0)
/* 02A0 */ sw     $t3, 0x0($s0)
/* 02A4 */ swc1   $f0, 0x8($s0)
/* 02A8 */ swc1   $f20, 0x4($s0)
/* 02AC */ lwc1   $f10, 0x64($sp)
/* 02B0 */ addiu  $a2, $a2, %lo(data_34)
/* 02B4 */ addiu  $t4, $zero, 0x4
/* 02B8 */ addiu  $s0, $s0, 0x30
/* 02BC */ addiu  $t5, $zero, 0x2
/* 02C0 */ sb     $zero, -0x2($s0)
/* 02C4 */ sh     $v1, -0x4($s0)
/* 02C8 */ sw     $a2, -0x8($s0)
/* 02CC */ sw     $t4, -0x18($s0)
/* 02D0 */ sb     $zero, 0x16($s0)
/* 02D4 */ sh     $v1, 0x14($s0)
/* 02D8 */ sw     $a2, 0x10($s0)
/* 02DC */ sw     $t5, 0x0($s0)
/* 02E0 */ swc1   $f20, -0x14($s0)
/* 02E4 */ swc1   $f20, -0x10($s0)
/* 02E8 */ swc1   $f20, -0xC($s0)
/* 02EC */ swc1   $f16, 0x4($s0)
/* 02F0 */ swc1   $f10, -0x24($s0)
/* 02F4 */ lw     $t9, GOT_func_800155C4($gp)
/* 02F8 */ or     $a0, $zero, $zero
/* 02FC */ addiu  $a1, $zero, 0x32
/* 0300 */ jalr   $t9
/* 0304 */ nop
/* 0308 */ lw     $gp, 0x30($sp)
/* 030C */ mtc1   $v0, $f18
/* 0310 */ addiu  $a0, $zero, 0x4
/* 0314 */ lw     $at, GOT_ro($gp)
/* 0318 */ cvt.s.w $f4, $f18
/* 031C */ addiu  $a1, $zero, 0x6
/* 0320 */ lwc1   $f6, %lo(ro_0)($at)
/* 0324 */ lw     $at, GOT_ro($gp)
/* 0328 */ mul.s  $f8, $f4, $f6
/* 032C */ lwc1   $f10, %lo(ro_4)($at)
/* 0330 */ add.s  $f16, $f8, $f10
/* 0334 */ swc1   $f16, 0x8($s0)
/* 0338 */ lw     $t9, GOT_func_800155C4($gp)
/* 033C */ jalr   $t9
/* 0340 */ nop
/* 0344 */ lw     $gp, 0x30($sp)
/* 0348 */ mtc1   $v0, $f18
/* 034C */ addiu  $v1, $zero, 0x1
/* 0350 */ lw     $at, GOT_ro($gp)
/* 0354 */ cvt.s.w $f4, $f18
/* 0358 */ lw     $a2, GOT_data($gp)
/* 035C */ lwc1   $f6, %lo(ro_8)($at)
/* 0360 */ lw     $at, GOT_ro($gp)
/* 0364 */ addiu  $a2, $a2, %lo(data_28)
/* 0368 */ addiu  $t9, $zero, 0x1
/* 036C */ lwc1   $f10, %lo(ro_C)($at)
/* 0370 */ mul.s  $f8, $f4, $f6
/* 0374 */ lui    $at, 0x437F
/* 0378 */ mtc1   $at, $f18
/* 037C */ lw     $at, GOT_ro($gp)
/* 0380 */ addiu  $t8, $zero, 0x4
/* 0384 */ addiu  $t6, $zero, 0x4000
/* 0388 */ sb     $v1, 0x2E($s0)
/* 038C */ add.s  $f16, $f8, $f10
/* 0390 */ sh     $t9, 0x2C($s0)
/* 0394 */ sw     $a2, 0x28($s0)
/* 0398 */ sw     $t8, 0x18($s0)
/* 039C */ swc1   $f16, 0xC($s0)
/* 03A0 */ swc1   $f20, 0x20($s0)
/* 03A4 */ swc1   $f20, 0x24($s0)
/* 03A8 */ sb     $v1, 0x46($s0)
/* 03AC */ sh     $zero, 0x44($s0)
/* 03B0 */ sw     $a2, 0x40($s0)
/* 03B4 */ sw     $t6, 0x30($s0)
/* 03B8 */ swc1   $f18, 0x1C($s0)
/* 03BC */ lwc1   $f4, %lo(ro_10)($at)
/* 03C0 */ lui    $at, 0x4080
/* 03C4 */ mtc1   $at, $f0
/* 03C8 */ lw     $t0, GOT_data($gp)
/* 03CC */ lui    $at, 0x4040
/* 03D0 */ mtc1   $at, $f6
/* 03D4 */ addiu  $t7, $zero, 0x3
/* 03D8 */ addiu  $t1, $zero, 0x2
/* 03DC */ addiu  $t2, $zero, 0x80
/* 03E0 */ addiu  $t0, $t0, %lo(data_34)
/* 03E4 */ swc1   $f20, 0x38($s0)
/* 03E8 */ swc1   $f20, 0x3C($s0)
/* 03EC */ sb     $v1, 0x5E($s0)
/* 03F0 */ sh     $t7, 0x5C($s0)
/* 03F4 */ sw     $t0, 0x58($s0)
/* 03F8 */ sw     $t1, 0x48($s0)
/* 03FC */ sb     $v1, 0x76($s0)
/* 0400 */ sh     $zero, 0x74($s0)
/* 0404 */ sw     $zero, 0x70($s0)
/* 0408 */ sw     $t2, 0x60($s0)
/* 040C */ swc1   $f4, 0x34($s0)
/* 0410 */ swc1   $f0, 0x50($s0)
/* 0414 */ swc1   $f0, 0x54($s0)
/* 0418 */ swc1   $f6, 0x4C($s0)
/* 041C */ lw     $t9, GOT_func_800155C4($gp)
/* 0420 */ addiu  $s0, $s0, 0x60
/* 0424 */ addiu  $a0, $zero, -0x7D00
/* 0428 */ jalr   $t9
/* 042C */ addiu  $a1, $zero, 0x7D00
/* 0430 */ mtc1   $v0, $f8
/* 0434 */ lw     $gp, 0x30($sp)
/* 0438 */ addiu  $a0, $zero, -0x1
/* 043C */ cvt.s.w $f10, $f8
/* 0440 */ addiu  $a1, $zero, 0x1
/* 0444 */ swc1   $f10, 0x4($s0)
/* 0448 */ lw     $t9, GOT_func_800155C4($gp)
/* 044C */ jalr   $t9
/* 0450 */ nop
/* 0454 */ mtc1   $v0, $f16
/* 0458 */ lwc1   $f4, 0x60($sp)
/* 045C */ lw     $gp, 0x30($sp)
/* 0460 */ cvt.s.w $f18, $f16
/* 0464 */ addiu  $a0, $zero, -0x1
/* 0468 */ addiu  $a1, $zero, 0x1
/* 046C */ mul.s  $f6, $f18, $f4
/* 0470 */ swc1   $f6, 0x8($s0)
/* 0474 */ lw     $t9, GOT_func_800155C4($gp)
/* 0478 */ jalr   $t9
/* 047C */ nop
/* 0480 */ mtc1   $v0, $f8
/* 0484 */ lwc1   $f16, 0x64($sp)
/* 0488 */ lw     $gp, 0x30($sp)
/* 048C */ cvt.s.w $f10, $f8
/* 0490 */ addiu  $t3, $zero, 0x2
/* 0494 */ addiu  $t4, $zero, 0x80
/* 0498 */ sb     $t3, 0x2E($s0)
/* 049C */ sh     $zero, 0x2C($s0)
/* 04A0 */ sw     $zero, 0x28($s0)
/* 04A4 */ mul.s  $f18, $f10, $f16
/* 04A8 */ sw     $t4, 0x18($s0)
/* 04AC */ addiu  $s0, $s0, 0x18
/* 04B0 */ addiu  $a0, $zero, -0x7D00
/* 04B4 */ addiu  $a1, $zero, 0x7D00
/* 04B8 */ swc1   $f18, -0xC($s0)
/* 04BC */ lw     $t9, GOT_func_800155C4($gp)
/* 04C0 */ jalr   $t9
/* 04C4 */ nop
/* 04C8 */ mtc1   $v0, $f4
/* 04CC */ lw     $gp, 0x30($sp)
/* 04D0 */ addiu  $a0, $zero, -0x1
/* 04D4 */ cvt.s.w $f6, $f4
/* 04D8 */ addiu  $a1, $zero, 0x1
/* 04DC */ swc1   $f6, 0x4($s0)
/* 04E0 */ lw     $t9, GOT_func_800155C4($gp)
/* 04E4 */ jalr   $t9
/* 04E8 */ nop
/* 04EC */ mtc1   $v0, $f8
/* 04F0 */ lwc1   $f16, 0x60($sp)
/* 04F4 */ lw     $gp, 0x30($sp)
/* 04F8 */ cvt.s.w $f10, $f8
/* 04FC */ addiu  $a0, $zero, -0x1
/* 0500 */ addiu  $a1, $zero, 0x1
/* 0504 */ mul.s  $f18, $f10, $f16
/* 0508 */ swc1   $f18, 0x8($s0)
/* 050C */ lw     $t9, GOT_func_800155C4($gp)
/* 0510 */ jalr   $t9
/* 0514 */ nop
/* 0518 */ mtc1   $v0, $f4
/* 051C */ lwc1   $f8, 0x64($sp)
/* 0520 */ lw     $gp, 0x30($sp)
/* 0524 */ cvt.s.w $f6, $f4
/* 0528 */ addiu  $t5, $zero, 0x2
/* 052C */ lw     $t9, GOT_data($gp)
/* 0530 */ lw     $at, GOT_ro($gp)
/* 0534 */ addiu  $t8, $zero, 0x4000
/* 0538 */ addiu  $t9, $t9, %lo(data_28)
/* 053C */ mul.s  $f10, $f6, $f8
/* 0540 */ sb     $t5, 0x2E($s0)
/* 0544 */ sh     $zero, 0x2C($s0)
/* 0548 */ sw     $t9, 0x28($s0)
/* 054C */ sw     $t8, 0x18($s0)
/* 0550 */ addiu  $t6, $zero, 0x3
/* 0554 */ addiu  $t7, $zero, 0x80
/* 0558 */ swc1   $f10, 0xC($s0)
/* 055C */ lwc1   $f16, %lo(ro_14)($at)
/* 0560 */ swc1   $f20, 0x20($s0)
/* 0564 */ swc1   $f20, 0x24($s0)
/* 0568 */ sb     $t6, 0x46($s0)
/* 056C */ sh     $zero, 0x44($s0)
/* 0570 */ sw     $zero, 0x40($s0)
/* 0574 */ sw     $t7, 0x30($s0)
/* 0578 */ swc1   $f16, 0x1C($s0)
/* 057C */ lw     $t9, GOT_func_800155C4($gp)
/* 0580 */ addiu  $s0, $s0, 0x30
/* 0584 */ addiu  $a0, $zero, -0x7D00
/* 0588 */ jalr   $t9
/* 058C */ addiu  $a1, $zero, 0x7D00
/* 0590 */ mtc1   $v0, $f18
/* 0594 */ lw     $gp, 0x30($sp)
/* 0598 */ addiu  $a0, $zero, -0x1
/* 059C */ cvt.s.w $f4, $f18
/* 05A0 */ addiu  $a1, $zero, 0x1
/* 05A4 */ swc1   $f4, 0x4($s0)
/* 05A8 */ lw     $t9, GOT_func_800155C4($gp)
/* 05AC */ jalr   $t9
/* 05B0 */ nop
/* 05B4 */ mtc1   $v0, $f6
/* 05B8 */ lwc1   $f10, 0x60($sp)
/* 05BC */ lw     $gp, 0x30($sp)
/* 05C0 */ cvt.s.w $f8, $f6
/* 05C4 */ addiu  $a0, $zero, -0x1
/* 05C8 */ addiu  $a1, $zero, 0x1
/* 05CC */ mul.s  $f16, $f8, $f10
/* 05D0 */ swc1   $f16, 0x8($s0)
/* 05D4 */ lw     $t9, GOT_func_800155C4($gp)
/* 05D8 */ jalr   $t9
/* 05DC */ nop
/* 05E0 */ mtc1   $v0, $f18
/* 05E4 */ lwc1   $f6, 0x64($sp)
/* 05E8 */ lw     $gp, 0x30($sp)
/* 05EC */ cvt.s.w $f4, $f18
/* 05F0 */ addiu  $t0, $zero, 0x3
/* 05F4 */ lw     $t1, GOT_data($gp)
/* 05F8 */ lw     $at, GOT_ro($gp)
/* 05FC */ addiu  $t2, $zero, 0x4000
/* 0600 */ addiu  $t1, $t1, %lo(data_28)
/* 0604 */ mul.s  $f8, $f4, $f6
/* 0608 */ sb     $t0, 0x2E($s0)
/* 060C */ sh     $zero, 0x2C($s0)
/* 0610 */ sw     $t1, 0x28($s0)
/* 0614 */ sw     $t2, 0x18($s0)
/* 0618 */ addiu  $t3, $zero, 0x4
/* 061C */ addiu  $t4, $zero, 0x80
/* 0620 */ swc1   $f8, 0xC($s0)
/* 0624 */ lwc1   $f10, %lo(ro_18)($at)
/* 0628 */ swc1   $f20, 0x20($s0)
/* 062C */ swc1   $f20, 0x24($s0)
/* 0630 */ sb     $t3, 0x46($s0)
/* 0634 */ sh     $zero, 0x44($s0)
/* 0638 */ sw     $zero, 0x40($s0)
/* 063C */ sw     $t4, 0x30($s0)
/* 0640 */ swc1   $f10, 0x1C($s0)
/* 0644 */ lw     $t9, GOT_func_800155C4($gp)
/* 0648 */ addiu  $s0, $s0, 0x30
/* 064C */ addiu  $a0, $zero, -0x7D00
/* 0650 */ jalr   $t9
/* 0654 */ addiu  $a1, $zero, 0x7D00
/* 0658 */ mtc1   $v0, $f16
/* 065C */ lw     $gp, 0x30($sp)
/* 0660 */ addiu  $a0, $zero, -0x1
/* 0664 */ cvt.s.w $f18, $f16
/* 0668 */ addiu  $a1, $zero, 0x1
/* 066C */ swc1   $f18, 0x4($s0)
/* 0670 */ lw     $t9, GOT_func_800155C4($gp)
/* 0674 */ jalr   $t9
/* 0678 */ nop
/* 067C */ mtc1   $v0, $f4
/* 0680 */ lwc1   $f8, 0x60($sp)
/* 0684 */ lw     $gp, 0x30($sp)
/* 0688 */ cvt.s.w $f6, $f4
/* 068C */ addiu  $a0, $zero, -0x1
/* 0690 */ addiu  $a1, $zero, 0x1
/* 0694 */ mul.s  $f10, $f6, $f8
/* 0698 */ swc1   $f10, 0x8($s0)
/* 069C */ lw     $t9, GOT_func_800155C4($gp)
/* 06A0 */ jalr   $t9
/* 06A4 */ nop
/* 06A8 */ mtc1   $v0, $f16
/* 06AC */ lwc1   $f4, 0x64($sp)
/* 06B0 */ lw     $gp, 0x30($sp)
/* 06B4 */ cvt.s.w $f18, $f16
/* 06B8 */ addiu  $v1, $zero, 0x4
/* 06BC */ lw     $t5, GOT_data($gp)
/* 06C0 */ lw     $at, GOT_ro($gp)
/* 06C4 */ addiu  $t9, $zero, 0x4000
/* 06C8 */ addiu  $t5, $t5, %lo(data_28)
/* 06CC */ mul.s  $f6, $f18, $f4
/* 06D0 */ sb     $v1, 0x2E($s0)
/* 06D4 */ sh     $zero, 0x2C($s0)
/* 06D8 */ sw     $t5, 0x28($s0)
/* 06DC */ sw     $t9, 0x18($s0)
/* 06E0 */ lw     $t6, GOT_data($gp)
/* 06E4 */ addiu  $t8, $zero, 0x1
/* 06E8 */ swc1   $f6, 0xC($s0)
/* 06EC */ lwc1   $f8, %lo(ro_1C)($at)
/* 06F0 */ addiu  $t7, $zero, 0x4
/* 06F4 */ addiu  $t6, $t6, %lo(data_28)
/* 06F8 */ swc1   $f20, 0x20($s0)
/* 06FC */ swc1   $f20, 0x24($s0)
/* 0700 */ sb     $v1, 0x46($s0)
/* 0704 */ sh     $t8, 0x44($s0)
/* 0708 */ sw     $t6, 0x40($s0)
/* 070C */ sw     $t7, 0x30($s0)
/* 0710 */ swc1   $f20, 0x34($s0)
/* 0714 */ swc1   $f20, 0x38($s0)
/* 0718 */ swc1   $f20, 0x3C($s0)
/* 071C */ swc1   $f8, 0x1C($s0)
/* 0720 */ lw     $t1, 0x3DC($sp)
/* 0724 */ lw     $t0, 0x3D8($sp)
/* 0728 */ addiu  $s0, $s0, 0x48
/* 072C */ sb     $zero, 0x3D0($sp)
/* 0730 */ swc1   $f20, 0x3A4($sp)
/* 0734 */ sh     $t1, 0x3BC($sp)
/* 0738 */ bnez   $t1, .L748
/* 073C */ sw     $t0, 0x37C($sp)
/* 0740 */ b      .L764
/* 0744 */ swc1   $f20, 0x3A8($sp)
.L748:
/* 0748 */ lw     $t2, 0x3DC($sp)
/* 074C */ addiu  $at, $zero, 0x1
/* 0750 */ bne    $t2, $at, .L764
/* 0754 */ lui    $at, 0x4348
/* 0758 */ mtc1   $at, $f10
/* 075C */ nop
/* 0760 */ swc1   $f10, 0x3A8($sp)
.L764:
/* 0764 */ lui    $at, 0x4080
/* 0768 */ mtc1   $at, $f16
/* 076C */ addiu  $t5, $sp, 0x78
/* 0770 */ subu   $t9, $s0, $t5
/* 0774 */ addiu  $at, $zero, 0x18
/* 0778 */ div    $zero, $t9, $at
/* 077C */ lh     $t6, 0x50($sp)
/* 0780 */ lh     $t7, 0x52($sp)
/* 0784 */ lh     $t0, 0x54($sp)
/* 0788 */ addiu  $t3, $zero, 0x1
/* 078C */ addiu  $t4, $zero, 0x3
/* 0790 */ mflo   $t8
/* 0794 */ addiu  $a1, $zero, 0x3
/* 0798 */ swc1   $f20, 0x3AC($sp)
/* 079C */ swc1   $f20, 0x398($sp)
/* 07A0 */ swc1   $f20, 0x39C($sp)
/* 07A4 */ swc1   $f20, 0x3A0($sp)
/* 07A8 */ sw     $t3, 0x3B8($sp)
/* 07AC */ sw     $zero, 0x3B4($sp)
/* 07B0 */ sb     $t4, 0x3D1($sp)
/* 07B4 */ sb     $zero, 0x3D2($sp)
/* 07B8 */ sb     $zero, 0x3D3($sp)
/* 07BC */ sb     $t8, 0x3D5($sp)
/* 07C0 */ sll    $a0, $a1, 1
/* 07C4 */ addiu  $t1, $sp, 0x50
/* 07C8 */ swc1   $f16, 0x3B0($sp)
/* 07CC */ sh     $t6, 0x3BE($sp)
/* 07D0 */ sh     $t7, 0x3C0($sp)
/* 07D4 */ sh     $t0, 0x3C2($sp)
/* 07D8 */ addu   $v1, $a0, $t1
/* 07DC */ addiu  $s0, $sp, 0x378
/* 07E0 */ addu   $v0, $s0, $a0
/* 07E4 */ lh     $t2, 0x0($v1)
/* 07E8 */ lh     $t3, 0x2($v1)
/* 07EC */ lh     $t4, 0x4($v1)
/* 07F0 */ lh     $t5, 0x6($v1)
/* 07F4 */ sh     $t2, 0x46($v0)
/* 07F8 */ sh     $t3, 0x48($v0)
/* 07FC */ sh     $t4, 0x4A($v0)
/* 0800 */ sh     $t5, 0x4C($v0)
/* 0804 */ lw     $v0, 0x3E4($sp)
/* 0808 */ lui    $at, 0x400
/* 080C */ ori    $at, $at, 0x410
/* 0810 */ or     $t8, $v0, $at
/* 0814 */ addiu  $t9, $sp, 0x78
/* 0818 */ andi   $t6, $t8, 0x1
/* 081C */ sw     $t9, 0x378($sp)
/* 0820 */ beqz   $t6, .L900
/* 0824 */ sw     $t8, 0x3CC($sp)
/* 0828 */ lw     $t7, 0x37C($sp)
/* 082C */ lw     $v0, 0x3E0($sp)
/* 0830 */ beqz   $t7, .L88C
/* 0834 */ or     $v1, $t7, $zero
/* 0838 */ beqz   $v0, .L88C
/* 083C */ nop
/* 0840 */ lwc1   $f18, 0x18($t7)
/* 0844 */ lwc1   $f4, 0xC($v0)
/* 0848 */ lwc1   $f8, 0x3A4($sp)
/* 084C */ add.s  $f6, $f18, $f4
/* 0850 */ add.s  $f10, $f8, $f6
/* 0854 */ lwc1   $f8, 0x3A8($sp)
/* 0858 */ swc1   $f10, 0x3A4($sp)
/* 085C */ lwc1   $f18, 0x10($v0)
/* 0860 */ lwc1   $f16, 0x1C($t7)
/* 0864 */ add.s  $f4, $f16, $f18
/* 0868 */ add.s  $f6, $f8, $f4
/* 086C */ lwc1   $f8, 0x3AC($sp)
/* 0870 */ swc1   $f6, 0x3A8($sp)
/* 0874 */ lwc1   $f16, 0x14($v0)
/* 0878 */ lwc1   $f10, 0x20($t7)
/* 087C */ add.s  $f18, $f10, $f16
/* 0880 */ add.s  $f4, $f8, $f18
/* 0884 */ b      .L900
/* 0888 */ swc1   $f4, 0x3AC($sp)
.L88C:
/* 088C */ beqz   $v1, .L8CC
/* 0890 */ lw     $v0, 0x3E0($sp)
/* 0894 */ lw     $t0, 0x37C($sp)
/* 0898 */ lwc1   $f6, 0x3A4($sp)
/* 089C */ lwc1   $f8, 0x3A8($sp)
/* 08A0 */ lwc1   $f10, 0x18($t0)
/* 08A4 */ add.s  $f16, $f6, $f10
/* 08A8 */ lwc1   $f6, 0x3AC($sp)
/* 08AC */ swc1   $f16, 0x3A4($sp)
/* 08B0 */ lwc1   $f18, 0x1C($t0)
/* 08B4 */ add.s  $f4, $f8, $f18
/* 08B8 */ swc1   $f4, 0x3A8($sp)
/* 08BC */ lwc1   $f10, 0x20($t0)
/* 08C0 */ add.s  $f16, $f6, $f10
/* 08C4 */ b      .L900
/* 08C8 */ swc1   $f16, 0x3AC($sp)
.L8CC:
/* 08CC */ beqz   $v0, .L900
/* 08D0 */ lwc1   $f8, 0x3A4($sp)
/* 08D4 */ lwc1   $f18, 0xC($v0)
/* 08D8 */ lwc1   $f6, 0x3A8($sp)
/* 08DC */ add.s  $f4, $f8, $f18
/* 08E0 */ lwc1   $f8, 0x3AC($sp)
/* 08E4 */ swc1   $f4, 0x3A4($sp)
/* 08E8 */ lwc1   $f10, 0x10($v0)
/* 08EC */ add.s  $f16, $f6, $f10
/* 08F0 */ swc1   $f16, 0x3A8($sp)
/* 08F4 */ lwc1   $f18, 0x14($v0)
/* 08F8 */ add.s  $f4, $f8, $f18
/* 08FC */ swc1   $f4, 0x3AC($sp)
.L900:
/* 0900 */ lw     $t4, GOT_D_8008C9B8($gp)
/* 0904 */ lw     $t2, GOT_data($gp)
/* 0908 */ addiu  $t1, $zero, 0x1
/* 090C */ lw     $t4, 0x0($t4)
/* 0910 */ addiu  $t3, $zero, 0x31
/* 0914 */ addiu  $t2, $t2, %lo(data_20)
/* 0918 */ sw     $t2, 0x14($sp)
/* 091C */ sw     $t3, 0x18($sp)
/* 0920 */ sw     $t1, 0x10($sp)
/* 0924 */ sw     $zero, 0x1C($sp)
/* 0928 */ lw     $t5, 0x0($t4)
/* 092C */ lw     $a3, GOT_data($gp)
/* 0930 */ or     $a0, $s0, $zero
/* 0934 */ lw     $t9, 0x8($t5)  # D_8008C9B8[1]
/* 0938 */ or     $a1, $zero, $zero
/* 093C */ addiu  $a2, $zero, 0x3
/* 0940 */ jalr   $t9
/* 0944 */ addiu  $a3, $a3, %lo(data_0)
/* 0948 */ lw     $gp, 0x30($sp)
/* 094C */ lw     $ra, 0x34($sp)
/* 0950 */ ldc1   $f20, 0x20($sp)
/* 0954 */ lw     $s0, 0x2C($sp)
/* 0958 */ jr     $ra
/* 095C */ addiu  $sp, $sp, 0x3D8

dll_rodata
ro_0:
    .word 0x3C23D70A  # 0.01f
ro_4:
    .word 0x3E4CCCCD  # 0.2f
ro_8:
    .word 0x3C23D70A  # 0.01f
ro_C:
    .word 0x3F4CCCCD  # 0.8f
ro_10:
    .word 0x3FE66666  # 1.8f
ro_14:
    .word 0x3FE66666  # 1.8f
ro_18:
    .word 0x3FE66666  # 1.8f
ro_1C:
    .word 0x3FE66666  # 1.8f

dll_data
data_0:
    .word 0x000000E6
    .word 0x07080000
    .word 0x001F0000
    .word 0xFF1A0708
    .word 0x001F001F
    .word 0x00000000
    .word 0x0000000F
    .word 0x00100000
data_20:
    .word 0x00000001
    .word 0x00020000
data_28:
    .word 0x00020000
    .word 0x00010000
    .word 0x00010002
data_34:
    .word 0x00000001
    .word 0x00020000
data_3C:
    .word 0x0000000A
    .word 0x0028003C
    .word 0x00280000
    .word 0x00000000
    .word 0x00000000
