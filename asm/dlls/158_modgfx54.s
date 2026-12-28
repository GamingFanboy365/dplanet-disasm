# DLL 158 (id 0x1036): modgfx54 (effect script for modgfx (DLL 14))
# text 0x700, rodata 0x20, data 0x50, bss 0x0
.include "dll.inc"

dll_header 1, 1, 1
dll_ctor   modgfx54_ctor
dll_dtor   modgfx54_dtor
dll_export modgfx54_start  # 0
dll_header_end

dll_got
got_import mathRnd, 0x10
got_import gDLL_modgfx, 0x14
dll_gp_relocs
    .word modgfx54_start
dll_data_relocs
dll_got_end

dll_text

glabel modgfx54_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel modgfx54_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# light rays: a faint thin triangle in a random direction that turns, stretches and fades (280 ticks)
# export 0
glabel modgfx54_start
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x3B0
/* 0028 */ sw     $ra, 0x2C($sp)
/* 002C */ sw     $gp, 0x28($sp)
/* 0030 */ sw     $s0, 0x24($sp)
/* 0034 */ sw     $a0, 0x3B0($sp)
/* 0038 */ sw     $a1, 0x3B4($sp)
/* 003C */ sw     $a2, 0x3B8($sp)
/* 0040 */ sw     $a3, 0x3BC($sp)
/* 0044 */ lw     $t6, 0x3B4($sp)
/* 0048 */ addiu  $s0, $sp, 0x50
/* 004C */ bnez   $t6, .LE4
/* 0050 */ addiu  $t9, $zero, 0x8
/* 0054 */ lw     $t8, GOT_data($gp)
/* 0058 */ sw     $t9, 0x50($sp)
/* 005C */ lw     $t9, GOT_mathRnd($gp)
/* 0060 */ addiu  $t7, $zero, 0x3
/* 0064 */ addiu  $t8, $t8, %lo(data_30)
/* 0068 */ sb     $zero, 0x66($sp)
/* 006C */ sh     $t7, 0x64($sp)
/* 0070 */ sw     $t8, 0x60($sp)
/* 0074 */ or     $a0, $zero, $zero
/* 0078 */ jalr   $t9
/* 007C */ addiu  $a1, $zero, 0x69
/* 0080 */ addiu  $t0, $v0, 0x8C
/* 0084 */ mtc1   $t0, $f4
/* 0088 */ lw     $gp, 0x28($sp)
/* 008C */ or     $a0, $zero, $zero
/* 0090 */ cvt.s.w $f6, $f4
/* 0094 */ lw     $t9, GOT_mathRnd($gp)
/* 0098 */ addiu  $a1, $zero, 0x69
/* 009C */ jalr   $t9
/* 00A0 */ swc1   $f6, 0x54($sp)
/* 00A4 */ addiu  $t1, $v0, 0x8C
/* 00A8 */ mtc1   $t1, $f8
/* 00AC */ lw     $gp, 0x28($sp)
/* 00B0 */ or     $a0, $zero, $zero
/* 00B4 */ cvt.s.w $f10, $f8
/* 00B8 */ lw     $t9, GOT_mathRnd($gp)
/* 00BC */ addiu  $a1, $zero, 0x1E
/* 00C0 */ jalr   $t9
/* 00C4 */ swc1   $f10, 0x58($sp)
/* 00C8 */ addiu  $t2, $v0, 0xE1
/* 00CC */ mtc1   $t2, $f16
/* 00D0 */ lw     $gp, 0x28($sp)
/* 00D4 */ addiu  $s0, $sp, 0x68
/* 00D8 */ cvt.s.w $f18, $f16
/* 00DC */ b      .L180
/* 00E0 */ swc1   $f18, 0x5C($sp)
.LE4:
/* 00E4 */ lw     $t3, 0x3B4($sp)
/* 00E8 */ addiu  $at, $zero, 0x1
/* 00EC */ addiu  $t4, $zero, 0x3
/* 00F0 */ bne    $t3, $at, .L180
/* 00F4 */ addiu  $t6, $zero, 0x8
/* 00F8 */ lw     $t5, GOT_data($gp)
/* 00FC */ lw     $t9, GOT_mathRnd($gp)
/* 0100 */ sb     $zero, 0x66($sp)
/* 0104 */ addiu  $t5, $t5, %lo(data_30)
/* 0108 */ sh     $t4, 0x64($sp)
/* 010C */ sw     $t5, 0x60($sp)
/* 0110 */ sw     $t6, 0x50($sp)
/* 0114 */ or     $a0, $zero, $zero
/* 0118 */ jalr   $t9
/* 011C */ addiu  $a1, $zero, 0x1E
/* 0120 */ addiu  $t7, $v0, 0xE1
/* 0124 */ mtc1   $t7, $f4
/* 0128 */ lw     $gp, 0x28($sp)
/* 012C */ or     $a0, $zero, $zero
/* 0130 */ cvt.s.w $f6, $f4
/* 0134 */ lw     $t9, GOT_mathRnd($gp)
/* 0138 */ addiu  $a1, $zero, 0x69
/* 013C */ jalr   $t9
/* 0140 */ swc1   $f6, 0x54($sp)
/* 0144 */ addiu  $t8, $v0, 0x8C
/* 0148 */ mtc1   $t8, $f8
/* 014C */ lw     $gp, 0x28($sp)
/* 0150 */ or     $a0, $zero, $zero
/* 0154 */ cvt.s.w $f10, $f8
/* 0158 */ lw     $t9, GOT_mathRnd($gp)
/* 015C */ addiu  $a1, $zero, 0x41
/* 0160 */ jalr   $t9
/* 0164 */ swc1   $f10, 0x58($sp)
/* 0168 */ addiu  $t9, $v0, 0x78
/* 016C */ mtc1   $t9, $f16
/* 0170 */ lw     $gp, 0x28($sp)
/* 0174 */ addiu  $s0, $sp, 0x68
/* 0178 */ cvt.s.w $f18, $f16
/* 017C */ swc1   $f18, 0x5C($sp)
.L180:
/* 0180 */ lw     $t9, GOT_mathRnd($gp)
/* 0184 */ or     $a0, $zero, $zero
/* 0188 */ ori    $a1, $zero, 0xFFFE
/* 018C */ jalr   $t9
/* 0190 */ nop
/* 0194 */ mtc1   $v0, $f4
/* 0198 */ lw     $gp, 0x28($sp)
/* 019C */ addiu  $a0, $zero, -0xBB8
/* 01A0 */ cvt.s.w $f6, $f4
/* 01A4 */ lw     $t9, GOT_mathRnd($gp)
/* 01A8 */ addiu  $a1, $zero, -0x2EE0
/* 01AC */ jalr   $t9
/* 01B0 */ swc1   $f6, 0x3C($sp)
/* 01B4 */ mtc1   $v0, $f8
/* 01B8 */ lw     $gp, 0x28($sp)
/* 01BC */ mtc1   $zero, $f0
/* 01C0 */ cvt.s.w $f10, $f8
/* 01C4 */ addiu  $t0, $zero, 0x80
/* 01C8 */ sb     $zero, 0x16($s0)
/* 01CC */ sh     $zero, 0x14($s0)
/* 01D0 */ sw     $zero, 0x10($s0)
/* 01D4 */ sw     $t0, 0x0($s0)
/* 01D8 */ swc1   $f10, 0x8($s0)
/* 01DC */ swc1   $f0, 0x4($s0)
/* 01E0 */ lwc1   $f16, 0x3C($sp)
/* 01E4 */ lw     $a2, GOT_data($gp)
/* 01E8 */ lui    $at, 0x3F80
/* 01EC */ mtc1   $at, $f18
/* 01F0 */ addiu  $v1, $zero, 0x3
/* 01F4 */ addiu  $a2, $a2, %lo(data_30)
/* 01F8 */ addiu  $t1, $zero, 0x4
/* 01FC */ addiu  $t2, $zero, 0x2
/* 0200 */ sb     $zero, 0x2E($s0)
/* 0204 */ sh     $v1, 0x2C($s0)
/* 0208 */ sw     $a2, 0x28($s0)
/* 020C */ sw     $t1, 0x18($s0)
/* 0210 */ sb     $zero, 0x46($s0)
/* 0214 */ sh     $v1, 0x44($s0)
/* 0218 */ sw     $a2, 0x40($s0)
/* 021C */ sw     $t2, 0x30($s0)
/* 0220 */ swc1   $f0, 0x1C($s0)
/* 0224 */ swc1   $f0, 0x20($s0)
/* 0228 */ swc1   $f0, 0x24($s0)
/* 022C */ swc1   $f16, 0xC($s0)
/* 0230 */ swc1   $f18, 0x34($s0)
/* 0234 */ lw     $t9, GOT_mathRnd($gp)
/* 0238 */ addiu  $s0, $s0, 0x30
/* 023C */ or     $a0, $zero, $zero
/* 0240 */ jalr   $t9
/* 0244 */ addiu  $a1, $zero, 0x32
/* 0248 */ lw     $gp, 0x28($sp)
/* 024C */ mtc1   $v0, $f4
/* 0250 */ or     $a0, $zero, $zero
/* 0254 */ lw     $at, GOT_ro($gp)
/* 0258 */ cvt.s.w $f6, $f4
/* 025C */ addiu  $a1, $zero, 0x14
/* 0260 */ lwc1   $f8, %lo(ro_0)($at)
/* 0264 */ lui    $at, 0x3F00
/* 0268 */ mtc1   $at, $f16
/* 026C */ mul.s  $f10, $f6, $f8
/* 0270 */ add.s  $f18, $f10, $f16
/* 0274 */ swc1   $f18, 0x8($s0)
/* 0278 */ lw     $t9, GOT_mathRnd($gp)
/* 027C */ jalr   $t9
/* 0280 */ nop
/* 0284 */ lw     $gp, 0x28($sp)
/* 0288 */ mtc1   $v0, $f4
/* 028C */ addiu  $t3, $zero, 0x1
/* 0290 */ lw     $at, GOT_ro($gp)
/* 0294 */ cvt.s.w $f6, $f4
/* 0298 */ lw     $t5, GOT_data($gp)
/* 029C */ lwc1   $f8, %lo(ro_4)($at)
/* 02A0 */ lw     $at, GOT_ro($gp)
/* 02A4 */ addiu  $t4, $zero, 0x3
/* 02A8 */ addiu  $t6, $zero, 0x4
/* 02AC */ mul.s  $f10, $f6, $f8
/* 02B0 */ lwc1   $f16, %lo(ro_8)($at)
/* 02B4 */ addiu  $t5, $t5, %lo(data_30)
/* 02B8 */ sb     $t3, 0x2E($s0)
/* 02BC */ sh     $t4, 0x2C($s0)
/* 02C0 */ sw     $t5, 0x28($s0)
/* 02C4 */ sw     $t6, 0x18($s0)
/* 02C8 */ add.s  $f18, $f10, $f16
/* 02CC */ addiu  $s0, $s0, 0x18
/* 02D0 */ or     $a0, $zero, $zero
/* 02D4 */ addiu  $a1, $zero, 0xA
/* 02D8 */ swc1   $f18, -0xC($s0)
/* 02DC */ lw     $t9, GOT_mathRnd($gp)
/* 02E0 */ jalr   $t9
/* 02E4 */ nop
/* 02E8 */ bnez   $v0, .L328
/* 02EC */ lw     $gp, 0x28($sp)
/* 02F0 */ lw     $t9, GOT_mathRnd($gp)
/* 02F4 */ or     $a0, $zero, $zero
/* 02F8 */ addiu  $a1, $zero, 0x1E
/* 02FC */ jalr   $t9
/* 0300 */ nop
/* 0304 */ mtc1   $v0, $f4
/* 0308 */ lui    $at, 0x4311
/* 030C */ mtc1   $at, $f8
/* 0310 */ cvt.s.w $f6, $f4
/* 0314 */ lw     $gp, 0x28($sp)
/* 0318 */ mtc1   $zero, $f0
/* 031C */ add.s  $f10, $f6, $f8
/* 0320 */ b      .L35C
/* 0324 */ swc1   $f10, 0x4($s0)
.L328:
/* 0328 */ lw     $t9, GOT_mathRnd($gp)
/* 032C */ or     $a0, $zero, $zero
/* 0330 */ addiu  $a1, $zero, 0xA
/* 0334 */ jalr   $t9
/* 0338 */ nop
/* 033C */ mtc1   $v0, $f16
/* 0340 */ lui    $at, 0x41C8
/* 0344 */ mtc1   $at, $f4
/* 0348 */ cvt.s.w $f18, $f16
/* 034C */ lw     $gp, 0x28($sp)
/* 0350 */ mtc1   $zero, $f0
/* 0354 */ add.s  $f6, $f18, $f4
/* 0358 */ swc1   $f6, 0x4($s0)
.L35C:
/* 035C */ addiu  $t7, $zero, 0x2
/* 0360 */ addiu  $t8, $zero, 0x80
/* 0364 */ swc1   $f0, 0x8($s0)
/* 0368 */ swc1   $f0, 0xC($s0)
/* 036C */ sb     $t7, 0x2E($s0)
/* 0370 */ sh     $zero, 0x2C($s0)
/* 0374 */ sw     $zero, 0x28($s0)
/* 0378 */ sw     $t8, 0x18($s0)
/* 037C */ swc1   $f0, 0x1C($s0)
/* 0380 */ swc1   $f0, 0x20($s0)
/* 0384 */ lw     $t9, GOT_mathRnd($gp)
/* 0388 */ addiu  $s0, $s0, 0x18
/* 038C */ or     $a0, $zero, $zero
/* 0390 */ jalr   $t9
/* 0394 */ ori    $a1, $zero, 0xFFFE
/* 0398 */ lw     $gp, 0x28($sp)
/* 039C */ mtc1   $v0, $f8
/* 03A0 */ lui    $at, 0x4120
/* 03A4 */ mtc1   $at, $f16
/* 03A8 */ cvt.s.w $f10, $f8
/* 03AC */ lui    $at, 0x4140
/* 03B0 */ mtc1   $at, $f18
/* 03B4 */ mtc1   $zero, $f0
/* 03B8 */ lw     $t1, GOT_data($gp)
/* 03BC */ lui    $at, 0x41A8
/* 03C0 */ mtc1   $at, $f4
/* 03C4 */ addiu  $t9, $zero, 0x1
/* 03C8 */ addiu  $t0, $zero, 0x3
/* 03CC */ addiu  $t2, $zero, 0x2
/* 03D0 */ addiu  $t3, $zero, 0x2
/* 03D4 */ addiu  $t4, $zero, 0x80
/* 03D8 */ addiu  $t1, $t1, %lo(data_30)
/* 03DC */ swc1   $f10, 0xC($s0)
/* 03E0 */ sb     $t9, 0x2E($s0)
/* 03E4 */ sh     $t0, 0x2C($s0)
/* 03E8 */ sw     $t1, 0x28($s0)
/* 03EC */ sw     $t2, 0x18($s0)
/* 03F0 */ sb     $t3, 0x46($s0)
/* 03F4 */ sh     $zero, 0x44($s0)
/* 03F8 */ sw     $zero, 0x40($s0)
/* 03FC */ sw     $t4, 0x30($s0)
/* 0400 */ swc1   $f16, 0x1C($s0)
/* 0404 */ swc1   $f18, 0x20($s0)
/* 0408 */ swc1   $f0, 0x34($s0)
/* 040C */ swc1   $f0, 0x38($s0)
/* 0410 */ swc1   $f4, 0x24($s0)
/* 0414 */ lw     $t9, GOT_mathRnd($gp)
/* 0418 */ addiu  $s0, $s0, 0x30
/* 041C */ or     $a0, $zero, $zero
/* 0420 */ jalr   $t9
/* 0424 */ ori    $a1, $zero, 0xFFFE
/* 0428 */ lw     $gp, 0x28($sp)
/* 042C */ mtc1   $v0, $f6
/* 0430 */ mtc1   $zero, $f0
/* 0434 */ lw     $t6, GOT_data($gp)
/* 0438 */ cvt.s.w $f8, $f6
/* 043C */ lw     $t9, GOT_data($gp)
/* 0440 */ lui    $at, 0x4080
/* 0444 */ mtc1   $at, $f2
/* 0448 */ lw     $at, GOT_ro($gp)
/* 044C */ addiu  $v1, $zero, 0x2
/* 0450 */ addiu  $t5, $zero, 0x3
/* 0454 */ addiu  $t7, $zero, 0x4
/* 0458 */ addiu  $t8, $zero, 0x3
/* 045C */ addiu  $t0, $zero, 0x2
/* 0460 */ addiu  $t6, $t6, %lo(data_30)
/* 0464 */ addiu  $t9, $t9, %lo(data_30)
/* 0468 */ swc1   $f8, 0xC($s0)
/* 046C */ sb     $v1, 0x2E($s0)
/* 0470 */ sh     $t5, 0x2C($s0)
/* 0474 */ sw     $t6, 0x28($s0)
/* 0478 */ sw     $t7, 0x18($s0)
/* 047C */ sb     $v1, 0x46($s0)
/* 0480 */ sh     $t8, 0x44($s0)
/* 0484 */ sw     $t9, 0x40($s0)
/* 0488 */ sw     $t0, 0x30($s0)
/* 048C */ swc1   $f0, 0x1C($s0)
/* 0490 */ swc1   $f0, 0x20($s0)
/* 0494 */ swc1   $f0, 0x24($s0)
/* 0498 */ lwc1   $f10, %lo(ro_C)($at)
/* 049C */ lw     $at, GOT_ro($gp)
/* 04A0 */ swc1   $f2, 0x38($s0)
/* 04A4 */ swc1   $f10, 0x34($s0)
/* 04A8 */ lwc1   $f16, %lo(ro_10)($at)
/* 04AC */ addiu  $s0, $s0, 0x48
/* 04B0 */ addiu  $t4, $zero, 0x1
/* 04B4 */ swc1   $f16, -0xC($s0)
/* 04B8 */ lw     $t2, 0x3B4($sp)
/* 04BC */ lw     $t1, 0x3B0($sp)
/* 04C0 */ sb     $zero, 0x3A8($sp)
/* 04C4 */ swc1   $f0, 0x37C($sp)
/* 04C8 */ sh     $t2, 0x394($sp)
/* 04CC */ bnez   $t2, .L4DC
/* 04D0 */ sw     $t1, 0x354($sp)
/* 04D4 */ b      .L4F8
/* 04D8 */ swc1   $f0, 0x380($sp)
.L4DC:
/* 04DC */ lw     $t3, 0x3B4($sp)
/* 04E0 */ addiu  $at, $zero, 0x1
/* 04E4 */ bne    $t3, $at, .L4F8
/* 04E8 */ lui    $at, 0x4348
/* 04EC */ mtc1   $at, $f18
/* 04F0 */ nop
/* 04F4 */ swc1   $f18, 0x380($sp)
.L4F8:
/* 04F8 */ addiu  $t6, $sp, 0x50
/* 04FC */ subu   $t7, $s0, $t6
/* 0500 */ addiu  $at, $zero, 0x18
/* 0504 */ div    $zero, $t7, $at
/* 0508 */ lw     $t2, GOT_data($gp)
/* 050C */ lw     $t9, GOT_data($gp)
/* 0510 */ lw     $t0, GOT_data($gp)
/* 0514 */ lw     $t1, GOT_data($gp)
/* 0518 */ addiu  $a1, $zero, 0x3
/* 051C */ sll    $a0, $a1, 1
/* 0520 */ addiu  $t2, $t2, %lo(data_38)
/* 0524 */ lh     $t9, %lo(data_38)($t9)
/* 0528 */ lh     $t0, %lo(data_38+2)($t0)
/* 052C */ lh     $t1, %lo(data_3C)($t1)
/* 0530 */ addu   $v1, $a0, $t2
/* 0534 */ addiu  $t5, $zero, 0x3
/* 0538 */ sw     $t4, 0x390($sp)
/* 053C */ sb     $t5, 0x3A9($sp)
/* 0540 */ mflo   $t8
/* 0544 */ addiu  $s0, $sp, 0x350
/* 0548 */ swc1   $f0, 0x384($sp)
/* 054C */ swc1   $f0, 0x370($sp)
/* 0550 */ swc1   $f0, 0x374($sp)
/* 0554 */ swc1   $f0, 0x378($sp)
/* 0558 */ swc1   $f2, 0x388($sp)
/* 055C */ sw     $zero, 0x38C($sp)
/* 0560 */ sb     $zero, 0x3AA($sp)
/* 0564 */ sb     $zero, 0x3AB($sp)
/* 0568 */ sb     $t8, 0x3AD($sp)
/* 056C */ addu   $v0, $s0, $a0
/* 0570 */ sh     $t9, 0x396($sp)
/* 0574 */ sh     $t0, 0x398($sp)
/* 0578 */ sh     $t1, 0x39A($sp)
/* 057C */ lh     $t5, 0x4($v1)
/* 0580 */ lh     $t4, 0x2($v1)
/* 0584 */ lh     $t3, 0x0($v1)
/* 0588 */ lh     $t6, 0x6($v1)
/* 058C */ sh     $t5, 0x4A($v0)
/* 0590 */ sh     $t4, 0x48($v0)
/* 0594 */ sh     $t3, 0x46($v0)
/* 0598 */ sh     $t6, 0x4C($v0)
/* 059C */ lw     $v0, 0x3BC($sp)
/* 05A0 */ lui    $at, 0x400
/* 05A4 */ ori    $at, $at, 0x410
/* 05A8 */ or     $t8, $v0, $at
/* 05AC */ addiu  $t7, $sp, 0x50
/* 05B0 */ andi   $t9, $t8, 0x1
/* 05B4 */ sw     $t7, 0x350($sp)
/* 05B8 */ beqz   $t9, .L698
/* 05BC */ sw     $t8, 0x3A4($sp)
/* 05C0 */ lw     $t0, 0x354($sp)
/* 05C4 */ lw     $v1, 0x3B8($sp)
/* 05C8 */ beqz   $t0, .L624
/* 05CC */ or     $v0, $t0, $zero
/* 05D0 */ beqz   $v1, .L624
/* 05D4 */ nop
/* 05D8 */ lwc1   $f4, 0x18($t0)
/* 05DC */ lwc1   $f6, 0xC($v1)
/* 05E0 */ lwc1   $f10, 0x37C($sp)
/* 05E4 */ add.s  $f8, $f4, $f6
/* 05E8 */ add.s  $f16, $f10, $f8
/* 05EC */ lwc1   $f10, 0x380($sp)
/* 05F0 */ swc1   $f16, 0x37C($sp)
/* 05F4 */ lwc1   $f4, 0x10($v1)
/* 05F8 */ lwc1   $f18, 0x1C($t0)
/* 05FC */ add.s  $f6, $f18, $f4
/* 0600 */ add.s  $f8, $f10, $f6
/* 0604 */ lwc1   $f10, 0x384($sp)
/* 0608 */ swc1   $f8, 0x380($sp)
/* 060C */ lwc1   $f18, 0x14($v1)
/* 0610 */ lwc1   $f16, 0x20($t0)
/* 0614 */ add.s  $f4, $f16, $f18
/* 0618 */ add.s  $f6, $f10, $f4
/* 061C */ b      .L698
/* 0620 */ swc1   $f6, 0x384($sp)
.L624:
/* 0624 */ beqz   $v0, .L664
/* 0628 */ lw     $v1, 0x3B8($sp)
/* 062C */ lw     $t1, 0x354($sp)
/* 0630 */ lwc1   $f8, 0x37C($sp)
/* 0634 */ lwc1   $f10, 0x380($sp)
/* 0638 */ lwc1   $f16, 0x18($t1)
/* 063C */ add.s  $f18, $f8, $f16
/* 0640 */ lwc1   $f8, 0x384($sp)
/* 0644 */ swc1   $f18, 0x37C($sp)
/* 0648 */ lwc1   $f4, 0x1C($t1)
/* 064C */ add.s  $f6, $f10, $f4
/* 0650 */ swc1   $f6, 0x380($sp)
/* 0654 */ lwc1   $f16, 0x20($t1)
/* 0658 */ add.s  $f18, $f8, $f16
/* 065C */ b      .L698
/* 0660 */ swc1   $f18, 0x384($sp)
.L664:
/* 0664 */ beqz   $v1, .L698
/* 0668 */ lwc1   $f10, 0x37C($sp)
/* 066C */ lwc1   $f4, 0xC($v1)
/* 0670 */ lwc1   $f8, 0x380($sp)
/* 0674 */ add.s  $f6, $f10, $f4
/* 0678 */ lwc1   $f10, 0x384($sp)
/* 067C */ swc1   $f6, 0x37C($sp)
/* 0680 */ lwc1   $f16, 0x10($v1)
/* 0684 */ add.s  $f18, $f8, $f16
/* 0688 */ swc1   $f18, 0x380($sp)
/* 068C */ lwc1   $f4, 0x14($v1)
/* 0690 */ add.s  $f6, $f10, $f4
/* 0694 */ swc1   $f6, 0x384($sp)
.L698:
/* 0698 */ lw     $t5, GOT_gDLL_modgfx($gp)
/* 069C */ lw     $t3, GOT_data($gp)
/* 06A0 */ addiu  $t2, $zero, 0x1
/* 06A4 */ lw     $t5, 0x0($t5)
/* 06A8 */ addiu  $t4, $zero, 0x26A
/* 06AC */ addiu  $t3, $t3, %lo(data_20)
/* 06B0 */ sw     $t3, 0x14($sp)
/* 06B4 */ sw     $t4, 0x18($sp)
/* 06B8 */ sw     $t2, 0x10($sp)
/* 06BC */ sw     $zero, 0x1C($sp)
/* 06C0 */ lw     $t6, 0x0($t5)
/* 06C4 */ lw     $a3, GOT_data($gp)
/* 06C8 */ or     $a0, $s0, $zero
/* 06CC */ lw     $t9, 0x8($t6)  # gDLL_modgfx[1]
/* 06D0 */ or     $a1, $zero, $zero
/* 06D4 */ addiu  $a2, $zero, 0x3
/* 06D8 */ jalr   $t9
/* 06DC */ addiu  $a3, $a3, %lo(data_0)
/* 06E0 */ lw     $gp, 0x28($sp)
/* 06E4 */ lw     $ra, 0x2C($sp)
/* 06E8 */ lw     $s0, 0x24($sp)
/* 06EC */ addiu  $sp, $sp, 0x3B0
/* 06F0 */ jr     $ra
/* 06F4 */ nop
/* 06F8 */ nop
/* 06FC */ nop

dll_rodata
ro_0:
    .word 0x3C23D70A  # 0.01f
ro_4:
    .word 0x3C23D70A  # 0.01f
ro_8:
    .word 0x3F4CCCCD  # 0.8f
ro_C:
    .word 0x3DCCCCCD  # 0.1f
ro_10:
    .word 0x3D4CCCCD  # 0.05f
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000

dll_data
data_0:
    .word 0x000000E6
    .word 0x05140000
    .word 0x001F0000
    .word 0xFF1A0514
    .word 0x001F001F
    .word 0x00000000
    .word 0x0000000F
    .word 0x00100000
data_20:
    .word 0x00000001
    .word 0x00020000
    .word 0x00000000
    .word 0x00010002
data_30:
    .word 0x00000001
    .word 0x00020000
data_38:
    .word 0x0000008C
data_3C:
    .word 0x008C0000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
