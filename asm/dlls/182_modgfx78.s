# DLL 182 (id 0x104E): modgfx78 (effect script for modgfx (DLL 14))
# text 0x6C0, rodata 0x20, data 0x50, bss 0x0
.include "dll.inc"

dll_header 1, 1, 1
dll_ctor   modgfx78_ctor
dll_dtor   modgfx78_dtor
dll_export modgfx78_createLavaStar  # 0
dll_header_end

dll_got
got_import mathRnd, 0x10
got_import gDLL_modgfx, 0x14
dll_gp_relocs
    .word modgfx78_createLavaStar
dll_data_relocs
dll_got_end

dll_text

glabel modgfx78_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel modgfx78_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# one spinning triangle, colour orange or blue by arg1, grows and moves up; used by VFP_lavastar
# export 0
glabel modgfx78_createLavaStar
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
/* 007C */ addiu  $a1, $zero, 0x1E
/* 0080 */ addiu  $t0, $v0, 0xE1
/* 0084 */ mtc1   $t0, $f4
/* 0088 */ lw     $gp, 0x28($sp)
/* 008C */ or     $a0, $zero, $zero
/* 0090 */ cvt.s.w $f6, $f4
/* 0094 */ lw     $t9, GOT_mathRnd($gp)
/* 0098 */ addiu  $a1, $zero, 0x14
/* 009C */ jalr   $t9
/* 00A0 */ swc1   $f6, 0x54($sp)
/* 00A4 */ addiu  $t1, $v0, 0x87
/* 00A8 */ mtc1   $t1, $f8
/* 00AC */ lw     $gp, 0x28($sp)
/* 00B0 */ or     $a0, $zero, $zero
/* 00B4 */ cvt.s.w $f10, $f8
/* 00B8 */ lw     $t9, GOT_mathRnd($gp)
/* 00BC */ addiu  $a1, $zero, 0x14
/* 00C0 */ jalr   $t9
/* 00C4 */ swc1   $f10, 0x58($sp)
/* 00C8 */ addiu  $t2, $v0, 0x41
/* 00CC */ mtc1   $t2, $f16
/* 00D0 */ lw     $gp, 0x28($sp)
/* 00D4 */ addiu  $s0, $sp, 0x68
/* 00D8 */ cvt.s.w $f18, $f16
/* 00DC */ b      .L160
/* 00E0 */ swc1   $f18, 0x5C($sp)
.LE4:
/* 00E4 */ lw     $t3, 0x3B4($sp)
/* 00E8 */ addiu  $at, $zero, 0x1
/* 00EC */ addiu  $t4, $zero, 0x3
/* 00F0 */ bne    $t3, $at, .L160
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
/* 011C */ addiu  $a1, $zero, 0x5A
/* 0120 */ addiu  $t7, $v0, 0x87
/* 0124 */ mtc1   $t7, $f4
/* 0128 */ lw     $gp, 0x28($sp)
/* 012C */ or     $a0, $zero, $zero
/* 0130 */ cvt.s.w $f0, $f4
/* 0134 */ lw     $t9, GOT_mathRnd($gp)
/* 0138 */ addiu  $a1, $zero, 0x1E
/* 013C */ swc1   $f0, 0x54($sp)
/* 0140 */ jalr   $t9
/* 0144 */ swc1   $f0, 0x58($sp)
/* 0148 */ addiu  $t8, $v0, 0xE1
/* 014C */ mtc1   $t8, $f6
/* 0150 */ lw     $gp, 0x28($sp)
/* 0154 */ addiu  $s0, $sp, 0x68
/* 0158 */ cvt.s.w $f8, $f6
/* 015C */ swc1   $f8, 0x5C($sp)
.L160:
/* 0160 */ lw     $t9, GOT_mathRnd($gp)
/* 0164 */ or     $a0, $zero, $zero
/* 0168 */ ori    $a1, $zero, 0xFFFE
/* 016C */ jalr   $t9
/* 0170 */ nop
/* 0174 */ mtc1   $v0, $f10
/* 0178 */ lw     $gp, 0x28($sp)
/* 017C */ addiu  $a0, $zero, -0xBB8
/* 0180 */ cvt.s.w $f16, $f10
/* 0184 */ lw     $t9, GOT_mathRnd($gp)
/* 0188 */ addiu  $a1, $zero, -0x2EE0
/* 018C */ jalr   $t9
/* 0190 */ swc1   $f16, 0x3C($sp)
/* 0194 */ mtc1   $v0, $f18
/* 0198 */ lw     $gp, 0x28($sp)
/* 019C */ mtc1   $zero, $f0
/* 01A0 */ cvt.s.w $f4, $f18
/* 01A4 */ addiu  $t9, $zero, 0x80
/* 01A8 */ sb     $zero, 0x16($s0)
/* 01AC */ sh     $zero, 0x14($s0)
/* 01B0 */ sw     $zero, 0x10($s0)
/* 01B4 */ sw     $t9, 0x0($s0)
/* 01B8 */ swc1   $f4, 0x8($s0)
/* 01BC */ swc1   $f0, 0x4($s0)
/* 01C0 */ lwc1   $f6, 0x3C($sp)
/* 01C4 */ lw     $a2, GOT_data($gp)
/* 01C8 */ lui    $at, 0x3F80
/* 01CC */ mtc1   $at, $f8
/* 01D0 */ addiu  $v1, $zero, 0x3
/* 01D4 */ addiu  $a2, $a2, %lo(data_30)
/* 01D8 */ addiu  $t0, $zero, 0x4
/* 01DC */ addiu  $t1, $zero, 0x2
/* 01E0 */ sb     $zero, 0x2E($s0)
/* 01E4 */ sh     $v1, 0x2C($s0)
/* 01E8 */ sw     $a2, 0x28($s0)
/* 01EC */ sw     $t0, 0x18($s0)
/* 01F0 */ sb     $zero, 0x46($s0)
/* 01F4 */ sh     $v1, 0x44($s0)
/* 01F8 */ sw     $a2, 0x40($s0)
/* 01FC */ sw     $t1, 0x30($s0)
/* 0200 */ swc1   $f0, 0x1C($s0)
/* 0204 */ swc1   $f0, 0x20($s0)
/* 0208 */ swc1   $f0, 0x24($s0)
/* 020C */ swc1   $f6, 0xC($s0)
/* 0210 */ swc1   $f8, 0x34($s0)
/* 0214 */ lw     $t9, GOT_mathRnd($gp)
/* 0218 */ addiu  $s0, $s0, 0x30
/* 021C */ or     $a0, $zero, $zero
/* 0220 */ jalr   $t9
/* 0224 */ addiu  $a1, $zero, 0x19
/* 0228 */ lw     $gp, 0x28($sp)
/* 022C */ mtc1   $v0, $f10
/* 0230 */ or     $a0, $zero, $zero
/* 0234 */ lw     $at, GOT_ro($gp)
/* 0238 */ cvt.s.w $f16, $f10
/* 023C */ addiu  $a1, $zero, 0xA
/* 0240 */ lwc1   $f18, %lo(ro_0)($at)
/* 0244 */ lui    $at, 0x3E80
/* 0248 */ mtc1   $at, $f6
/* 024C */ mul.s  $f4, $f16, $f18
/* 0250 */ add.s  $f8, $f4, $f6
/* 0254 */ swc1   $f8, 0x8($s0)
/* 0258 */ lw     $t9, GOT_mathRnd($gp)
/* 025C */ jalr   $t9
/* 0260 */ nop
/* 0264 */ lw     $gp, 0x28($sp)
/* 0268 */ mtc1   $v0, $f10
/* 026C */ addiu  $t2, $zero, 0x1
/* 0270 */ lw     $at, GOT_ro($gp)
/* 0274 */ cvt.s.w $f16, $f10
/* 0278 */ lw     $t4, GOT_data($gp)
/* 027C */ lwc1   $f18, %lo(ro_4)($at)
/* 0280 */ lw     $at, GOT_ro($gp)
/* 0284 */ addiu  $t3, $zero, 0x3
/* 0288 */ addiu  $t5, $zero, 0x4
/* 028C */ mul.s  $f4, $f16, $f18
/* 0290 */ lwc1   $f6, %lo(ro_8)($at)
/* 0294 */ addiu  $t4, $t4, %lo(data_30)
/* 0298 */ sb     $t2, 0x2E($s0)
/* 029C */ sh     $t3, 0x2C($s0)
/* 02A0 */ sw     $t4, 0x28($s0)
/* 02A4 */ sw     $t5, 0x18($s0)
/* 02A8 */ add.s  $f8, $f4, $f6
/* 02AC */ addiu  $s0, $s0, 0x18
/* 02B0 */ or     $a0, $zero, $zero
/* 02B4 */ addiu  $a1, $zero, 0xA
/* 02B8 */ swc1   $f8, -0xC($s0)
/* 02BC */ lw     $t9, GOT_mathRnd($gp)
/* 02C0 */ jalr   $t9
/* 02C4 */ nop
/* 02C8 */ bnez   $v0, .L308
/* 02CC */ lw     $gp, 0x28($sp)
/* 02D0 */ lw     $t9, GOT_mathRnd($gp)
/* 02D4 */ or     $a0, $zero, $zero
/* 02D8 */ addiu  $a1, $zero, 0x1E
/* 02DC */ jalr   $t9
/* 02E0 */ nop
/* 02E4 */ mtc1   $v0, $f10
/* 02E8 */ lui    $at, 0x4311
/* 02EC */ mtc1   $at, $f18
/* 02F0 */ cvt.s.w $f16, $f10
/* 02F4 */ lw     $gp, 0x28($sp)
/* 02F8 */ mtc1   $zero, $f0
/* 02FC */ add.s  $f4, $f16, $f18
/* 0300 */ b      .L33C
/* 0304 */ swc1   $f4, 0x4($s0)
.L308:
/* 0308 */ lw     $t9, GOT_mathRnd($gp)
/* 030C */ or     $a0, $zero, $zero
/* 0310 */ addiu  $a1, $zero, 0xA
/* 0314 */ jalr   $t9
/* 0318 */ nop
/* 031C */ mtc1   $v0, $f6
/* 0320 */ lui    $at, 0x41C8
/* 0324 */ mtc1   $at, $f10
/* 0328 */ cvt.s.w $f8, $f6
/* 032C */ lw     $gp, 0x28($sp)
/* 0330 */ mtc1   $zero, $f0
/* 0334 */ add.s  $f16, $f8, $f10
/* 0338 */ swc1   $f16, 0x4($s0)
.L33C:
/* 033C */ addiu  $t6, $zero, 0x1
/* 0340 */ addiu  $t7, $zero, 0x80
/* 0344 */ swc1   $f0, 0x8($s0)
/* 0348 */ swc1   $f0, 0xC($s0)
/* 034C */ sb     $t6, 0x2E($s0)
/* 0350 */ sh     $zero, 0x2C($s0)
/* 0354 */ sw     $zero, 0x28($s0)
/* 0358 */ sw     $t7, 0x18($s0)
/* 035C */ swc1   $f0, 0x1C($s0)
/* 0360 */ swc1   $f0, 0x20($s0)
/* 0364 */ lw     $t9, GOT_mathRnd($gp)
/* 0368 */ addiu  $s0, $s0, 0x18
/* 036C */ or     $a0, $zero, $zero
/* 0370 */ jalr   $t9
/* 0374 */ ori    $a1, $zero, 0xFFFE
/* 0378 */ lw     $gp, 0x28($sp)
/* 037C */ mtc1   $v0, $f18
/* 0380 */ lui    $at, 0x4110
/* 0384 */ mtc1   $at, $f6
/* 0388 */ cvt.s.w $f4, $f18
/* 038C */ lui    $at, 0x4140
/* 0390 */ mtc1   $at, $f8
/* 0394 */ mtc1   $zero, $f0
/* 0398 */ lw     $t0, GOT_data($gp)
/* 039C */ lui    $at, 0x41A8
/* 03A0 */ mtc1   $at, $f10
/* 03A4 */ addiu  $t8, $zero, 0x1
/* 03A8 */ addiu  $t9, $zero, 0x3
/* 03AC */ addiu  $t1, $zero, 0x2
/* 03B0 */ addiu  $t2, $zero, 0x2
/* 03B4 */ addiu  $t3, $zero, 0x80
/* 03B8 */ addiu  $t0, $t0, %lo(data_30)
/* 03BC */ swc1   $f4, 0xC($s0)
/* 03C0 */ sb     $t8, 0x2E($s0)
/* 03C4 */ sh     $t9, 0x2C($s0)
/* 03C8 */ sw     $t0, 0x28($s0)
/* 03CC */ sw     $t1, 0x18($s0)
/* 03D0 */ sb     $t2, 0x46($s0)
/* 03D4 */ sh     $zero, 0x44($s0)
/* 03D8 */ sw     $zero, 0x40($s0)
/* 03DC */ sw     $t3, 0x30($s0)
/* 03E0 */ swc1   $f6, 0x1C($s0)
/* 03E4 */ swc1   $f8, 0x20($s0)
/* 03E8 */ swc1   $f0, 0x34($s0)
/* 03EC */ swc1   $f0, 0x38($s0)
/* 03F0 */ swc1   $f10, 0x24($s0)
/* 03F4 */ lw     $t9, GOT_mathRnd($gp)
/* 03F8 */ addiu  $s0, $s0, 0x30
/* 03FC */ or     $a0, $zero, $zero
/* 0400 */ jalr   $t9
/* 0404 */ ori    $a1, $zero, 0xFFFE
/* 0408 */ lw     $gp, 0x28($sp)
/* 040C */ mtc1   $v0, $f16
/* 0410 */ mtc1   $zero, $f0
/* 0414 */ lw     $t5, GOT_data($gp)
/* 0418 */ cvt.s.w $f18, $f16
/* 041C */ lw     $t8, GOT_data($gp)
/* 0420 */ lw     $at, GOT_ro($gp)
/* 0424 */ addiu  $v1, $zero, 0x2
/* 0428 */ addiu  $t4, $zero, 0x3
/* 042C */ addiu  $t6, $zero, 0x4
/* 0430 */ addiu  $t7, $zero, 0x3
/* 0434 */ addiu  $t9, $zero, 0x2
/* 0438 */ addiu  $t5, $t5, %lo(data_30)
/* 043C */ addiu  $t8, $t8, %lo(data_30)
/* 0440 */ swc1   $f18, 0xC($s0)
/* 0444 */ sb     $v1, 0x2E($s0)
/* 0448 */ sh     $t4, 0x2C($s0)
/* 044C */ sw     $t5, 0x28($s0)
/* 0450 */ sw     $t6, 0x18($s0)
/* 0454 */ sb     $v1, 0x46($s0)
/* 0458 */ sh     $t7, 0x44($s0)
/* 045C */ sw     $t8, 0x40($s0)
/* 0460 */ sw     $t9, 0x30($s0)
/* 0464 */ swc1   $f0, 0x1C($s0)
/* 0468 */ swc1   $f0, 0x20($s0)
/* 046C */ swc1   $f0, 0x24($s0)
/* 0470 */ lwc1   $f4, %lo(ro_C)($at)
/* 0474 */ lui    $at, 0x4160
/* 0478 */ mtc1   $at, $f6
/* 047C */ lw     $at, GOT_ro($gp)
/* 0480 */ swc1   $f4, 0x34($s0)
/* 0484 */ swc1   $f6, 0x38($s0)
/* 0488 */ lwc1   $f8, %lo(ro_10)($at)
/* 048C */ lui    $at, 0x4080
/* 0490 */ mtc1   $at, $f10
/* 0494 */ addiu  $s0, $s0, 0x48
/* 0498 */ addiu  $t4, $sp, 0x50
/* 049C */ subu   $t5, $s0, $t4
/* 04A0 */ addiu  $at, $zero, 0x18
/* 04A4 */ div    $zero, $t5, $at
/* 04A8 */ swc1   $f8, -0xC($s0)
/* 04AC */ lw     $t0, 0x3B0($sp)
/* 04B0 */ lw     $t9, GOT_data($gp)
/* 04B4 */ lw     $t8, GOT_data($gp)
/* 04B8 */ sw     $t0, 0x354($sp)
/* 04BC */ lw     $t0, GOT_data($gp)
/* 04C0 */ lw     $t7, GOT_data($gp)
/* 04C4 */ addiu  $a1, $zero, 0x3
/* 04C8 */ lw     $t1, 0x3B4($sp)
/* 04CC */ sll    $a0, $a1, 1
/* 04D0 */ addiu  $t0, $t0, %lo(data_38)
/* 04D4 */ lh     $t9, %lo(data_3C)($t9)
/* 04D8 */ lh     $t8, %lo(data_38+2)($t8)
/* 04DC */ lh     $t7, %lo(data_38)($t7)
/* 04E0 */ addu   $v1, $a0, $t0
/* 04E4 */ addiu  $t2, $zero, 0x1
/* 04E8 */ addiu  $t3, $zero, 0x3
/* 04EC */ sw     $t2, 0x390($sp)
/* 04F0 */ sb     $t3, 0x3A9($sp)
/* 04F4 */ mflo   $t6
/* 04F8 */ addiu  $s0, $sp, 0x350
/* 04FC */ sh     $t1, 0x394($sp)
/* 0500 */ sb     $zero, 0x3A8($sp)
/* 0504 */ sw     $zero, 0x38C($sp)
/* 0508 */ sb     $zero, 0x3AA($sp)
/* 050C */ sb     $zero, 0x3AB($sp)
/* 0510 */ sb     $t6, 0x3AD($sp)
/* 0514 */ addu   $v0, $s0, $a0
/* 0518 */ swc1   $f0, 0x37C($sp)
/* 051C */ swc1   $f0, 0x380($sp)
/* 0520 */ swc1   $f0, 0x384($sp)
/* 0524 */ swc1   $f0, 0x370($sp)
/* 0528 */ swc1   $f0, 0x374($sp)
/* 052C */ swc1   $f0, 0x378($sp)
/* 0530 */ swc1   $f10, 0x388($sp)
/* 0534 */ sh     $t9, 0x39A($sp)
/* 0538 */ sh     $t8, 0x398($sp)
/* 053C */ sh     $t7, 0x396($sp)
/* 0540 */ lh     $t1, 0x0($v1)
/* 0544 */ lh     $t3, 0x4($v1)
/* 0548 */ lh     $t2, 0x2($v1)
/* 054C */ lh     $t4, 0x6($v1)
/* 0550 */ sh     $t1, 0x46($v0)
/* 0554 */ sh     $t3, 0x4A($v0)
/* 0558 */ sh     $t2, 0x48($v0)
/* 055C */ sh     $t4, 0x4C($v0)
/* 0560 */ lw     $v0, 0x3BC($sp)
/* 0564 */ lui    $at, 0x400
/* 0568 */ ori    $at, $at, 0x400
/* 056C */ or     $t6, $v0, $at
/* 0570 */ addiu  $t5, $sp, 0x50
/* 0574 */ andi   $t7, $t6, 0x1
/* 0578 */ sw     $t5, 0x350($sp)
/* 057C */ beqz   $t7, .L65C
/* 0580 */ sw     $t6, 0x3A4($sp)
/* 0584 */ lw     $t8, 0x354($sp)
/* 0588 */ lw     $v0, 0x3B8($sp)
/* 058C */ beqz   $t8, .L5E8
/* 0590 */ or     $v1, $t8, $zero
/* 0594 */ beqz   $v0, .L5E8
/* 0598 */ nop
/* 059C */ lwc1   $f16, 0x18($t8)
/* 05A0 */ lwc1   $f18, 0xC($v0)
/* 05A4 */ lwc1   $f6, 0x37C($sp)
/* 05A8 */ add.s  $f4, $f16, $f18
/* 05AC */ add.s  $f8, $f6, $f4
/* 05B0 */ lwc1   $f6, 0x380($sp)
/* 05B4 */ swc1   $f8, 0x37C($sp)
/* 05B8 */ lwc1   $f16, 0x10($v0)
/* 05BC */ lwc1   $f10, 0x1C($t8)
/* 05C0 */ add.s  $f18, $f10, $f16
/* 05C4 */ add.s  $f4, $f6, $f18
/* 05C8 */ lwc1   $f6, 0x384($sp)
/* 05CC */ swc1   $f4, 0x380($sp)
/* 05D0 */ lwc1   $f10, 0x14($v0)
/* 05D4 */ lwc1   $f8, 0x20($t8)
/* 05D8 */ add.s  $f16, $f8, $f10
/* 05DC */ add.s  $f18, $f6, $f16
/* 05E0 */ b      .L65C
/* 05E4 */ swc1   $f18, 0x384($sp)
.L5E8:
/* 05E8 */ beqz   $v1, .L628
/* 05EC */ lw     $v0, 0x3B8($sp)
/* 05F0 */ lw     $t9, 0x354($sp)
/* 05F4 */ lwc1   $f4, 0x37C($sp)
/* 05F8 */ lwc1   $f6, 0x380($sp)
/* 05FC */ lwc1   $f8, 0x18($t9)
/* 0600 */ add.s  $f10, $f4, $f8
/* 0604 */ lwc1   $f4, 0x384($sp)
/* 0608 */ swc1   $f10, 0x37C($sp)
/* 060C */ lwc1   $f16, 0x1C($t9)
/* 0610 */ add.s  $f18, $f6, $f16
/* 0614 */ swc1   $f18, 0x380($sp)
/* 0618 */ lwc1   $f8, 0x20($t9)
/* 061C */ add.s  $f10, $f4, $f8
/* 0620 */ b      .L65C
/* 0624 */ swc1   $f10, 0x384($sp)
.L628:
/* 0628 */ beqz   $v0, .L65C
/* 062C */ lwc1   $f6, 0x37C($sp)
/* 0630 */ lwc1   $f16, 0xC($v0)
/* 0634 */ lwc1   $f4, 0x380($sp)
/* 0638 */ add.s  $f18, $f6, $f16
/* 063C */ lwc1   $f6, 0x384($sp)
/* 0640 */ swc1   $f18, 0x37C($sp)
/* 0644 */ lwc1   $f8, 0x10($v0)
/* 0648 */ add.s  $f10, $f4, $f8
/* 064C */ swc1   $f10, 0x380($sp)
/* 0650 */ lwc1   $f16, 0x14($v0)
/* 0654 */ add.s  $f18, $f6, $f16
/* 0658 */ swc1   $f18, 0x384($sp)
.L65C:
/* 065C */ lw     $t3, GOT_gDLL_modgfx($gp)
/* 0660 */ lw     $t1, GOT_data($gp)
/* 0664 */ addiu  $t0, $zero, 0x1
/* 0668 */ lw     $t3, 0x0($t3)
/* 066C */ addiu  $t2, $zero, 0x26A
/* 0670 */ addiu  $t1, $t1, %lo(data_20)
/* 0674 */ sw     $t1, 0x14($sp)
/* 0678 */ sw     $t2, 0x18($sp)
/* 067C */ sw     $t0, 0x10($sp)
/* 0680 */ sw     $zero, 0x1C($sp)
/* 0684 */ lw     $t4, 0x0($t3)
/* 0688 */ lw     $a3, GOT_data($gp)
/* 068C */ or     $a0, $s0, $zero
/* 0690 */ lw     $t9, 0x8($t4)  # gDLL_modgfx[1]
/* 0694 */ or     $a1, $zero, $zero
/* 0698 */ addiu  $a2, $zero, 0x3
/* 069C */ jalr   $t9
/* 06A0 */ addiu  $a3, $a3, %lo(data_0)
/* 06A4 */ lw     $gp, 0x28($sp)
/* 06A8 */ lw     $ra, 0x2C($sp)
/* 06AC */ lw     $s0, 0x24($sp)
/* 06B0 */ addiu  $sp, $sp, 0x3B0
/* 06B4 */ jr     $ra
/* 06B8 */ nop
/* 06BC */ nop

dll_rodata
ro_0:
    .word 0x3C23D70A  # 0.01f
ro_4:
    .word 0x3C23D70A  # 0.01f
ro_8:
    .word 0x3ECCCCCD  # 0.4f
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
    .word 0x00000046
data_3C:
    .word 0x00460000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
