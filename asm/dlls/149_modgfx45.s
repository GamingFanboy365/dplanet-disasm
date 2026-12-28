# DLL 149 (id 0x102D): modgfx45 (effect script for modgfx (DLL 14))
# text 0x6F0, rodata 0x10, data 0x70, bss 0x0
.include "dll.inc"

dll_header 1, 1, 1
dll_ctor   modgfx45_ctor
dll_dtor   modgfx45_dtor
dll_export modgfx45_start  # 0
dll_header_end

dll_got
got_import mathRnd, 0x10
got_import gDLL_modgfx, 0x14
dll_gp_relocs
    .word modgfx45_start
dll_data_relocs
dll_got_end

dll_text

glabel modgfx45_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel modgfx45_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# spirit: light-blue star flare that swings round facing the camera and stretches away (105 ticks)
# export 0
glabel modgfx45_start
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x3B0
/* 0028 */ sw     $ra, 0x2C($sp)
/* 002C */ sw     $gp, 0x28($sp)
/* 0030 */ sw     $a0, 0x3B0($sp)
/* 0034 */ sw     $a1, 0x3B4($sp)
/* 0038 */ sw     $a3, 0x3BC($sp)
/* 003C */ addiu  $t0, $zero, 0x4
/* 0040 */ lw     $t6, 0x3B4($sp)
/* 0044 */ bne    $t6, $t0, .L114
/* 0048 */ lui    $at, 0x4110
/* 004C */ mtc1   $at, $f2
/* 0050 */ lui    $at, 0x4120
/* 0054 */ mtc1   $at, $f4
/* 0058 */ lw     $v0, GOT_data($gp)
/* 005C */ mtc1   $zero, $f0
/* 0060 */ lui    $at, 0x4000
/* 0064 */ mtc1   $at, $f6
/* 0068 */ addiu  $a3, $zero, 0x2
/* 006C */ lui    $t7, 0x40
/* 0070 */ addiu  $v0, $v0, %lo(data_44)
/* 0074 */ sb     $zero, 0x66($sp)
/* 0078 */ sh     $zero, 0x64($sp)
/* 007C */ sw     $zero, 0x60($sp)
/* 0080 */ sw     $t7, 0x50($sp)
/* 0084 */ sb     $zero, 0x7E($sp)
/* 0088 */ sh     $a3, 0x7C($sp)
/* 008C */ sw     $v0, 0x78($sp)
/* 0090 */ sw     $a3, 0x68($sp)
/* 0094 */ addiu  $v1, $sp, 0x80
/* 0098 */ swc1   $f2, 0x6C($sp)
/* 009C */ swc1   $f2, 0x74($sp)
/* 00A0 */ swc1   $f4, 0x54($sp)
/* 00A4 */ swc1   $f0, 0x58($sp)
/* 00A8 */ swc1   $f0, 0x5C($sp)
/* 00AC */ swc1   $f6, 0x70($sp)
/* 00B0 */ addiu  $t8, $zero, 0x80
/* 00B4 */ sb     $zero, 0x16($v1)
/* 00B8 */ sh     $t0, 0x14($v1)
/* 00BC */ sw     $v0, 0x10($v1)
/* 00C0 */ sw     $t8, 0x0($v1)
/* 00C4 */ lw     $t9, GOT_mathRnd($gp)
/* 00C8 */ sw     $a2, 0x3B8($sp)
/* 00CC */ sw     $v1, 0x4C($sp)
/* 00D0 */ addiu  $a0, $zero, -0x7FF8
/* 00D4 */ jalr   $t9
/* 00D8 */ addiu  $a1, $zero, 0x7FF8
/* 00DC */ mtc1   $v0, $f8
/* 00E0 */ lw     $gp, 0x28($sp)
/* 00E4 */ lw     $v1, 0x4C($sp)
/* 00E8 */ cvt.s.w $f10, $f8
/* 00EC */ mtc1   $zero, $f0
/* 00F0 */ lw     $at, GOT_ro($gp)
/* 00F4 */ lw     $a2, 0x3B8($sp)
/* 00F8 */ swc1   $f0, 0x8($v1)
/* 00FC */ addiu  $t0, $zero, 0x4
/* 0100 */ swc1   $f10, 0x4($v1)
/* 0104 */ lwc1   $f16, %lo(ro_0)($at)
/* 0108 */ addiu  $v1, $v1, 0x18
/* 010C */ b      .L230
/* 0110 */ swc1   $f16, -0xC($v1)
.L114:
/* 0114 */ lw     $t9, GOT_data($gp)
/* 0118 */ lw     $t2, 0x3B0($sp)
/* 011C */ addiu  $a3, $zero, 0x2
/* 0120 */ lui    $at, 0x40C0
/* 0124 */ mtc1   $at, $f0
/* 0128 */ addiu  $t9, $t9, %lo(data_38)
/* 012C */ sb     $zero, 0x66($sp)
/* 0130 */ sh     $a3, 0x64($sp)
/* 0134 */ sw     $t9, 0x60($sp)
/* 0138 */ sw     $a3, 0x50($sp)
/* 013C */ lui    $at, 0x433E
/* 0140 */ mtc1   $at, $f4
/* 0144 */ lwc1   $f18, 0x8($t2)
/* 0148 */ lw     $v0, GOT_data($gp)
/* 014C */ lui    $at, 0x3F80
/* 0150 */ mul.s  $f6, $f18, $f4
/* 0154 */ mtc1   $at, $f16
/* 0158 */ lw     $t3, 0x3B0($sp)
/* 015C */ addiu  $v0, $v0, %lo(data_44)
/* 0160 */ lui    $at, 0x4220
/* 0164 */ lw     $t5, 0x3B0($sp)
/* 0168 */ lw     $t9, GOT_mathRnd($gp)
/* 016C */ swc1   $f6, 0x54($sp)
/* 0170 */ lwc1   $f8, 0x8($t2)
/* 0174 */ sb     $zero, 0x7E($sp)
/* 0178 */ sh     $a3, 0x7C($sp)
/* 017C */ mul.s  $f10, $f8, $f0
/* 0180 */ sw     $v0, 0x78($sp)
/* 0184 */ sw     $a3, 0x68($sp)
/* 0188 */ swc1   $f16, 0x5C($sp)
/* 018C */ mtc1   $at, $f8
/* 0190 */ lui    $at, 0x3F80
/* 0194 */ addiu  $v1, $sp, 0x80
/* 0198 */ swc1   $f10, 0x58($sp)
/* 019C */ lw     $t4, 0x50($t3)
/* 01A0 */ lwc1   $f18, 0x8($t3)
/* 01A4 */ or     $a0, $zero, $zero
/* 01A8 */ lwc1   $f4, 0x4($t4)
/* 01AC */ ori    $a1, $zero, 0xFFFE
/* 01B0 */ div.s  $f6, $f18, $f4
/* 01B4 */ mul.s  $f10, $f6, $f8
/* 01B8 */ mtc1   $at, $f8
/* 01BC */ swc1   $f10, 0x6C($sp)
/* 01C0 */ lw     $t6, 0x50($t5)
/* 01C4 */ lwc1   $f16, 0x8($t5)
/* 01C8 */ lwc1   $f18, 0x4($t6)
/* 01CC */ sw     $a2, 0x3B8($sp)
/* 01D0 */ sw     $v1, 0x4C($sp)
/* 01D4 */ div.s  $f4, $f16, $f18
/* 01D8 */ swc1   $f8, 0x74($sp)
/* 01DC */ mul.s  $f6, $f4, $f0
/* 01E0 */ jalr   $t9
/* 01E4 */ swc1   $f6, 0x70($sp)
/* 01E8 */ lw     $v1, 0x4C($sp)
/* 01EC */ mtc1   $v0, $f10
/* 01F0 */ lw     $gp, 0x28($sp)
/* 01F4 */ lw     $a2, 0x3B8($sp)
/* 01F8 */ cvt.s.w $f16, $f10
/* 01FC */ lui    $at, 0x447A
/* 0200 */ mtc1   $zero, $f0
/* 0204 */ mtc1   $at, $f18
/* 0208 */ addiu  $t7, $zero, 0x80
/* 020C */ addiu  $t0, $zero, 0x4
/* 0210 */ sb     $zero, 0x16($v1)
/* 0214 */ sh     $zero, 0x14($v1)
/* 0218 */ sw     $zero, 0x10($v1)
/* 021C */ sw     $t7, 0x0($v1)
/* 0220 */ swc1   $f16, 0x4($v1)
/* 0224 */ addiu  $v1, $v1, 0x18
/* 0228 */ swc1   $f0, -0xC($v1)
/* 022C */ swc1   $f18, -0x10($v1)
.L230:
/* 0230 */ lw     $t8, GOT_data($gp)
/* 0234 */ sb     $zero, 0x16($v1)
/* 0238 */ sh     $t0, 0x14($v1)
/* 023C */ addiu  $t8, $t8, %lo(data_3C)
/* 0240 */ sw     $t8, 0x10($v1)
/* 0244 */ sw     $t0, 0x0($v1)
/* 0248 */ swc1   $f0, 0x4($v1)
/* 024C */ swc1   $f0, 0x8($v1)
/* 0250 */ swc1   $f0, 0xC($v1)
/* 0254 */ lw     $t9, GOT_mathRnd($gp)
/* 0258 */ addiu  $v1, $v1, 0x18
/* 025C */ sw     $v1, 0x4C($sp)
/* 0260 */ sw     $a2, 0x3B8($sp)
/* 0264 */ or     $a0, $zero, $zero
/* 0268 */ jalr   $t9
/* 026C */ ori    $a1, $zero, 0xFFFE
/* 0270 */ lw     $v1, 0x4C($sp)
/* 0274 */ lw     $gp, 0x28($sp)
/* 0278 */ lw     $t1, 0x3B4($sp)
/* 027C */ lw     $a2, 0x3B8($sp)
/* 0280 */ lw     $t9, GOT_data($gp)
/* 0284 */ mtc1   $zero, $f0
/* 0288 */ lui    $at, 0x437F
/* 028C */ mtc1   $at, $f4
/* 0290 */ addiu  $a0, $zero, 0x1
/* 0294 */ addiu  $a3, $zero, 0x2
/* 0298 */ addiu  $t0, $zero, 0x4
/* 029C */ addiu  $t9, $t9, %lo(data_38)
/* 02A0 */ sb     $a0, 0x16($v1)
/* 02A4 */ sh     $a3, 0x14($v1)
/* 02A8 */ sw     $t9, 0x10($v1)
/* 02AC */ sw     $t0, 0x0($v1)
/* 02B0 */ addiu  $v1, $v1, 0x18
/* 02B4 */ swc1   $f0, -0x10($v1)
/* 02B8 */ swc1   $f0, -0xC($v1)
/* 02BC */ bne    $t1, $t0, .L2F8
/* 02C0 */ swc1   $f4, -0x14($v1)
/* 02C4 */ lui    $at, 0x42C8
/* 02C8 */ mtc1   $at, $f6
/* 02CC */ addiu  $t2, $zero, 0x2
/* 02D0 */ addiu  $t3, $zero, 0x100
/* 02D4 */ sb     $t2, 0x16($v1)
/* 02D8 */ sh     $zero, 0x14($v1)
/* 02DC */ sw     $zero, 0x10($v1)
/* 02E0 */ sw     $t3, 0x0($v1)
/* 02E4 */ swc1   $f0, 0x8($v1)
/* 02E8 */ swc1   $f0, 0xC($v1)
/* 02EC */ addiu  $v1, $v1, 0x18
/* 02F0 */ b      .L32C
/* 02F4 */ swc1   $f6, -0x14($v1)
.L2F8:
/* 02F8 */ mtc1   $v0, $f8
/* 02FC */ lui    $at, 0x447A
/* 0300 */ mtc1   $at, $f16
/* 0304 */ cvt.s.w $f10, $f8
/* 0308 */ addiu  $t4, $zero, 0x80
/* 030C */ sb     $a0, 0x16($v1)
/* 0310 */ sh     $zero, 0x14($v1)
/* 0314 */ sw     $zero, 0x10($v1)
/* 0318 */ sw     $t4, 0x0($v1)
/* 031C */ swc1   $f10, 0x4($v1)
/* 0320 */ swc1   $f0, 0xC($v1)
/* 0324 */ addiu  $v1, $v1, 0x18
/* 0328 */ swc1   $f16, -0x10($v1)
.L32C:
/* 032C */ lw     $t9, GOT_mathRnd($gp)
/* 0330 */ or     $a0, $zero, $zero
/* 0334 */ ori    $a1, $zero, 0xFFFE
/* 0338 */ sw     $v1, 0x4C($sp)
/* 033C */ jalr   $t9
/* 0340 */ sw     $a2, 0x3B8($sp)
/* 0344 */ lw     $t1, 0x3B4($sp)
/* 0348 */ lui    $at, 0x42C8
/* 034C */ mtc1   $at, $f2
/* 0350 */ addiu  $t0, $zero, 0x4
/* 0354 */ mtc1   $zero, $f0
/* 0358 */ lw     $gp, 0x28($sp)
/* 035C */ lw     $v1, 0x4C($sp)
/* 0360 */ addiu  $a0, $zero, 0x2
/* 0364 */ addiu  $a1, $zero, 0x100
/* 0368 */ lw     $a2, 0x3B8($sp)
/* 036C */ bne    $t1, $t0, .L398
/* 0370 */ addiu  $a3, $zero, 0x2
/* 0374 */ sb     $a0, 0x16($v1)
/* 0378 */ sh     $zero, 0x14($v1)
/* 037C */ sw     $zero, 0x10($v1)
/* 0380 */ sw     $a1, 0x0($v1)
/* 0384 */ swc1   $f2, 0x4($v1)
/* 0388 */ swc1   $f0, 0x8($v1)
/* 038C */ swc1   $f0, 0xC($v1)
/* 0390 */ b      .L3CC
/* 0394 */ addiu  $v1, $v1, 0x18
.L398:
/* 0398 */ mtc1   $v0, $f18
/* 039C */ lui    $at, 0x447A
/* 03A0 */ mtc1   $at, $f6
/* 03A4 */ cvt.s.w $f4, $f18
/* 03A8 */ addiu  $t5, $zero, 0x80
/* 03AC */ sb     $a0, 0x16($v1)
/* 03B0 */ sh     $zero, 0x14($v1)
/* 03B4 */ sw     $zero, 0x10($v1)
/* 03B8 */ sw     $t5, 0x0($v1)
/* 03BC */ swc1   $f4, 0x4($v1)
/* 03C0 */ swc1   $f0, 0xC($v1)
/* 03C4 */ addiu  $v1, $v1, 0x18
/* 03C8 */ swc1   $f6, -0x10($v1)
.L3CC:
/* 03CC */ bne    $t1, $t0, .L3FC
/* 03D0 */ addiu  $t2, $zero, 0x4
/* 03D4 */ addiu  $a0, $zero, 0x3
/* 03D8 */ sb     $a0, 0x16($v1)
/* 03DC */ sh     $zero, 0x14($v1)
/* 03E0 */ sw     $zero, 0x10($v1)
/* 03E4 */ sw     $a1, 0x0($v1)
/* 03E8 */ swc1   $f2, 0x4($v1)
/* 03EC */ swc1   $f0, 0x8($v1)
/* 03F0 */ swc1   $f0, 0xC($v1)
/* 03F4 */ b      .L434
/* 03F8 */ addiu  $v1, $v1, 0x18
.L3FC:
/* 03FC */ mtc1   $v0, $f8
/* 0400 */ lui    $at, 0x447A
/* 0404 */ mtc1   $at, $f16
/* 0408 */ cvt.s.w $f10, $f8
/* 040C */ addiu  $a0, $zero, 0x3
/* 0410 */ addiu  $t6, $zero, 0x80
/* 0414 */ sb     $a0, 0x16($v1)
/* 0418 */ sh     $zero, 0x14($v1)
/* 041C */ sw     $zero, 0x10($v1)
/* 0420 */ sw     $t6, 0x0($v1)
/* 0424 */ swc1   $f10, 0x4($v1)
/* 0428 */ swc1   $f0, 0xC($v1)
/* 042C */ addiu  $v1, $v1, 0x18
/* 0430 */ swc1   $f16, -0x10($v1)
.L434:
/* 0434 */ lui    $at, 0x3F80
/* 0438 */ mtc1   $at, $f12
/* 043C */ lui    $at, 0x4000
/* 0440 */ lw     $t7, GOT_data($gp)
/* 0444 */ lw     $t8, GOT_data($gp)
/* 0448 */ mtc1   $at, $f18
/* 044C */ lw     $at, GOT_ro($gp)
/* 0450 */ addiu  $t7, $t7, %lo(data_38)
/* 0454 */ addiu  $t8, $t8, %lo(data_3C)
/* 0458 */ sb     $a0, 0x16($v1)
/* 045C */ sh     $a3, 0x14($v1)
/* 0460 */ sw     $t7, 0x10($v1)
/* 0464 */ sw     $t0, 0x0($v1)
/* 0468 */ swc1   $f2, 0x4($v1)
/* 046C */ swc1   $f0, 0x8($v1)
/* 0470 */ swc1   $f0, 0xC($v1)
/* 0474 */ sb     $a0, 0x2E($v1)
/* 0478 */ sh     $t0, 0x2C($v1)
/* 047C */ sw     $t8, 0x28($v1)
/* 0480 */ sw     $a3, 0x18($v1)
/* 0484 */ addiu  $v1, $v1, 0x30
/* 0488 */ addiu  $t4, $sp, 0x50
/* 048C */ swc1   $f18, -0x14($v1)
/* 0490 */ lwc1   $f4, %lo(ro_4)($at)
/* 0494 */ subu   $t5, $v1, $t4
/* 0498 */ addiu  $at, $zero, 0x18
/* 049C */ div    $zero, $t5, $at
/* 04A0 */ swc1   $f12, -0xC($v1)
/* 04A4 */ swc1   $f4, -0x10($v1)
/* 04A8 */ lw     $t9, 0x3B0($sp)
/* 04AC */ addiu  $t3, $zero, 0x20
/* 04B0 */ sb     $t3, 0x3AB($sp)
/* 04B4 */ lw     $t3, GOT_data($gp)
/* 04B8 */ lw     $t8, GOT_data($gp)
/* 04BC */ lw     $t7, GOT_data($gp)
/* 04C0 */ sw     $t9, 0x354($sp)
/* 04C4 */ lw     $t9, GOT_data($gp)
/* 04C8 */ addiu  $a1, $zero, 0x3
/* 04CC */ lh     $t8, %lo(data_48+2)($t8)
/* 04D0 */ lh     $t7, %lo(data_48)($t7)
/* 04D4 */ sll    $a0, $a1, 1
/* 04D8 */ addiu  $t3, $t3, %lo(data_48)
/* 04DC */ lh     $t9, %lo(data_4C)($t9)
/* 04E0 */ addu   $v1, $a0, $t3
/* 04E4 */ sb     $t2, 0x3A9($sp)
/* 04E8 */ mflo   $t6
/* 04EC */ sb     $t6, 0x3AD($sp)
/* 04F0 */ addiu  $t2, $sp, 0x350
/* 04F4 */ sh     $t8, 0x398($sp)
/* 04F8 */ sh     $t7, 0x396($sp)
/* 04FC */ sb     $zero, 0x3A8($sp)
/* 0500 */ sh     $t1, 0x394($sp)
/* 0504 */ swc1   $f0, 0x37C($sp)
/* 0508 */ swc1   $f0, 0x380($sp)
/* 050C */ swc1   $f0, 0x384($sp)
/* 0510 */ swc1   $f0, 0x370($sp)
/* 0514 */ swc1   $f0, 0x374($sp)
/* 0518 */ swc1   $f0, 0x378($sp)
/* 051C */ sw     $a3, 0x390($sp)
/* 0520 */ sw     $zero, 0x38C($sp)
/* 0524 */ sb     $zero, 0x3AA($sp)
/* 0528 */ addu   $v0, $a0, $t2
/* 052C */ swc1   $f12, 0x388($sp)
/* 0530 */ sh     $t9, 0x39A($sp)
/* 0534 */ lh     $t7, 0x6($v1)
/* 0538 */ lh     $t6, 0x4($v1)
/* 053C */ lh     $t4, 0x0($v1)
/* 0540 */ lh     $t5, 0x2($v1)
/* 0544 */ addiu  $t8, $sp, 0x50
/* 0548 */ sh     $t7, 0x4C($v0)
/* 054C */ sh     $t6, 0x4A($v0)
/* 0550 */ sh     $t4, 0x46($v0)
/* 0554 */ sh     $t5, 0x48($v0)
/* 0558 */ bne    $t1, $t0, .L56C
/* 055C */ sw     $t8, 0x350($sp)
/* 0560 */ lui    $v0, 0x400
/* 0564 */ b      .L574
/* 0568 */ ori    $v0, $v0, 0x4400
.L56C:
/* 056C */ lui    $v0, 0x400
/* 0570 */ ori    $v0, $v0, 0x6410
.L574:
/* 0574 */ lw     $t9, 0x3BC($sp)
/* 0578 */ lw     $t3, 0x354($sp)
/* 057C */ or     $v0, $v0, $t9
/* 0580 */ andi   $t2, $v0, 0x1
/* 0584 */ beqz   $t2, .L658
/* 0588 */ sw     $v0, 0x3A4($sp)
/* 058C */ beqz   $t3, .L5E8
/* 0590 */ or     $v0, $t3, $zero
/* 0594 */ beqz   $a2, .L5E8
/* 0598 */ nop
/* 059C */ lwc1   $f6, 0x18($t3)
/* 05A0 */ lwc1   $f8, 0xC($a2)
/* 05A4 */ lwc1   $f16, 0x37C($sp)
/* 05A8 */ add.s  $f10, $f6, $f8
/* 05AC */ add.s  $f18, $f16, $f10
/* 05B0 */ lwc1   $f16, 0x380($sp)
/* 05B4 */ swc1   $f18, 0x37C($sp)
/* 05B8 */ lwc1   $f6, 0x10($a2)
/* 05BC */ lwc1   $f4, 0x1C($t3)
/* 05C0 */ add.s  $f8, $f4, $f6
/* 05C4 */ add.s  $f10, $f16, $f8
/* 05C8 */ lwc1   $f16, 0x384($sp)
/* 05CC */ swc1   $f10, 0x380($sp)
/* 05D0 */ lwc1   $f4, 0x14($a2)
/* 05D4 */ lwc1   $f18, 0x20($t3)
/* 05D8 */ add.s  $f6, $f18, $f4
/* 05DC */ add.s  $f8, $f16, $f6
/* 05E0 */ b      .L658
/* 05E4 */ swc1   $f8, 0x384($sp)
.L5E8:
/* 05E8 */ beqz   $v0, .L624
/* 05EC */ lw     $t4, 0x354($sp)
/* 05F0 */ lwc1   $f10, 0x37C($sp)
/* 05F4 */ lwc1   $f18, 0x18($t4)
/* 05F8 */ lwc1   $f16, 0x380($sp)
/* 05FC */ add.s  $f4, $f10, $f18
/* 0600 */ lwc1   $f10, 0x384($sp)
/* 0604 */ swc1   $f4, 0x37C($sp)
/* 0608 */ lwc1   $f6, 0x1C($t4)
/* 060C */ add.s  $f8, $f16, $f6
/* 0610 */ swc1   $f8, 0x380($sp)
/* 0614 */ lwc1   $f18, 0x20($t4)
/* 0618 */ add.s  $f4, $f10, $f18
/* 061C */ b      .L658
/* 0620 */ swc1   $f4, 0x384($sp)
.L624:
/* 0624 */ beqz   $a2, .L658
/* 0628 */ lwc1   $f16, 0x37C($sp)
/* 062C */ lwc1   $f6, 0xC($a2)
/* 0630 */ lwc1   $f10, 0x380($sp)
/* 0634 */ add.s  $f8, $f16, $f6
/* 0638 */ lwc1   $f16, 0x384($sp)
/* 063C */ swc1   $f8, 0x37C($sp)
/* 0640 */ lwc1   $f18, 0x10($a2)
/* 0644 */ add.s  $f4, $f10, $f18
/* 0648 */ swc1   $f4, 0x380($sp)
/* 064C */ lwc1   $f6, 0x14($a2)
/* 0650 */ add.s  $f8, $f16, $f6
/* 0654 */ swc1   $f8, 0x384($sp)
.L658:
/* 0658 */ lw     $t9, GOT_mathRnd($gp)
/* 065C */ or     $a0, $zero, $zero
/* 0660 */ addiu  $a1, $zero, 0x1
/* 0664 */ jalr   $t9
/* 0668 */ nop
/* 066C */ lw     $gp, 0x28($sp)
/* 0670 */ lw     $t8, 0x3B4($sp)
/* 0674 */ sll    $t7, $v0, 1
/* 0678 */ lw     $t6, GOT_data($gp)
/* 067C */ lw     $t3, GOT_data($gp)
/* 0680 */ sll    $t9, $t8, 2
/* 0684 */ addiu  $t6, $t6, %lo(data_28)
/* 0688 */ sw     $t6, 0x14($sp)
/* 068C */ lw     $t6, GOT_gDLL_modgfx($gp)
/* 0690 */ addu   $t2, $t7, $t9
/* 0694 */ addiu  $t5, $zero, 0x2
/* 0698 */ addiu  $t3, $t3, %lo(data_58)
/* 069C */ addu   $t4, $t2, $t3
/* 06A0 */ sw     $t5, 0x10($sp)
/* 06A4 */ lh     $t5, 0x0($t4)
/* 06A8 */ lw     $t6, 0x0($t6)
/* 06AC */ sw     $zero, 0x1C($sp)
/* 06B0 */ sw     $t5, 0x18($sp)
/* 06B4 */ lw     $t8, 0x0($t6)
/* 06B8 */ lw     $a3, GOT_data($gp)
/* 06BC */ addiu  $a0, $sp, 0x350
/* 06C0 */ lw     $t9, 0x8($t8)  # gDLL_modgfx[1]
/* 06C4 */ or     $a1, $zero, $zero
/* 06C8 */ addiu  $a2, $zero, 0x4
/* 06CC */ jalr   $t9
/* 06D0 */ addiu  $a3, $a3, %lo(data_0)
/* 06D4 */ lw     $gp, 0x28($sp)
/* 06D8 */ lw     $ra, 0x2C($sp)
/* 06DC */ addiu  $sp, $sp, 0x3B0
/* 06E0 */ jr     $ra
/* 06E4 */ nop
/* 06E8 */ nop
/* 06EC */ nop

dll_rodata
ro_0:
    .word 0x467FFC00  # 16383f
ro_4:
    .word 0x3DCCCCCD  # 0.1f
    .word 0x00000000
    .word 0x00000000

dll_data
data_0:
    .word 0x001E0000
    .word 0x00000000
    .word 0x0000FFE2
    .word 0x00000000
    .word 0x000F0000
    .word 0xFFE203E8
    .word 0x0000000F
    .word 0x000F001E
    .word 0x03E80000
    .word 0x0000000F
data_28:
    .word 0x00000001
    .word 0x00020000
    .word 0x00020003
    .word 0x00000000
data_38:
    .word 0x00000001
data_3C:
    .word 0x00000001
    .word 0x00020003
data_44:
    .word 0x00020003
data_48:
    .word 0x0000000A
data_4C:
    .word 0x000F0050
    .word 0x00000000
    .word 0x00000000
data_58:
    .word 0x05270528
    .word 0x00DF00DE
    .word 0x00DF0200
    .word 0x01FB01FB
    .word 0x00DF00DE
    .word 0x00000000
