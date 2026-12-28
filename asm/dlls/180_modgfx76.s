# DLL 180 (id 0x104C): modgfx76 (effect script for modgfx (DLL 14))
# text 0x8E0, rodata 0x30, data 0xA0, bss 0x0
.include "dll.inc"

dll_header 1, 1, 1
dll_ctor   modgfx76_ctor
dll_dtor   modgfx76_dtor
dll_export modgfx76_createFragments  # 0
dll_header_end

dll_got
got_import gDLL_modgfx, 0x10
got_import mathRnd, 0x14
got_import trackFindBlock, 0x18
got_import trackGetBlockByIndex, 0x1C
got_import vec3fRotate, 0x20
got_import gDLL_partfx, 0x24
dll_gp_relocs
    .word modgfx76_createFragments
dll_data_relocs
dll_got_end

dll_text

glabel modgfx76_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel modgfx76_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# throws triangles with the texture of the object's model or of a block surface (arg1), plus 5 of particle effect 5
# export 0
glabel modgfx76_createFragments
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0xD8
/* 0028 */ sw     $s4, 0x4C($sp)
/* 002C */ sw     $s2, 0x44($sp)
/* 0030 */ sw     $s1, 0x40($sp)
/* 0034 */ sw     $s0, 0x3C($sp)
/* 0038 */ lw     $s0, 0xEC($sp)
/* 003C */ or     $s1, $a1, $zero
/* 0040 */ or     $s2, $a2, $zero
/* 0044 */ or     $s4, $a3, $zero
/* 0048 */ sw     $ra, 0x64($sp)
/* 004C */ sw     $fp, 0x60($sp)
/* 0050 */ sw     $gp, 0x5C($sp)
/* 0054 */ sw     $s7, 0x58($sp)
/* 0058 */ sw     $s6, 0x54($sp)
/* 005C */ sw     $s5, 0x50($sp)
/* 0060 */ sw     $s3, 0x48($sp)
/* 0064 */ sdc1   $f24, 0x30($sp)
/* 0068 */ sdc1   $f22, 0x28($sp)
/* 006C */ sdc1   $f20, 0x20($sp)
/* 0070 */ lb     $t7, 0xAD($a0)
/* 0074 */ lw     $t6, 0x7C($a0)
/* 0078 */ lw     $t1, GOT_data($gp)
/* 007C */ sll    $t8, $t7, 2
/* 0080 */ addu   $t9, $t6, $t8
/* 0084 */ lw     $s3, 0x0($t9)
/* 0088 */ sw     $zero, 0xC8($sp)
/* 008C */ addiu  $t1, $t1, %lo(data_98)
/* 0090 */ lw     $at, 0x0($t1)
/* 0094 */ addiu  $t0, $sp, 0xA0
/* 0098 */ sw     $at, 0x0($t0)
/* 009C */ lhu    $at, 0x4($t1)
/* 00A0 */ beqz   $s0, .LC0
/* 00A4 */ sh     $at, 0x4($t0)
/* 00A8 */ lh     $t5, 0x0($s0)
/* 00AC */ sh     $t5, 0xA0($sp)
/* 00B0 */ lh     $t7, 0x2($s0)
/* 00B4 */ sh     $t7, 0xA2($sp)
/* 00B8 */ lh     $t6, 0x4($s0)
/* 00BC */ sh     $t6, 0xA4($sp)
.LC0:
/* 00C0 */ bnel   $a0, $zero, .LD4
/* 00C4 */ mtc1   $zero, $f20
/* 00C8 */ b      .L898
/* 00CC */ addiu  $v0, $zero, -0x1
/* 00D0 */ mtc1   $zero, $f20
.LD4:
/* 00D4 */ bnez   $s2, .LE0
/* 00D8 */ lui    $at, 0x3F80
/* 00DC */ addiu  $s2, $sp, 0xAC
.LE0:
/* 00E0 */ mtc1   $zero, $f4
/* 00E4 */ lwc1   $f6, 0x8($s2)
/* 00E8 */ c.eq.s $f4, $f6
/* 00EC */ nop
/* 00F0 */ bc1fl  .L108
/* 00F4 */ swc1   $f20, 0xB8($sp)
/* 00F8 */ mtc1   $at, $f8
/* 00FC */ nop
/* 0100 */ swc1   $f8, 0x8($s2)
/* 0104 */ swc1   $f20, 0xB8($sp)
.L108:
/* 0108 */ swc1   $f20, 0xBC($sp)
/* 010C */ swc1   $f20, 0xC0($sp)
/* 0110 */ lw     $s5, GOT_gDLL_modgfx($gp)
/* 0114 */ lwc1   $f10, 0x8($s2)
/* 0118 */ sh     $zero, 0xB0($sp)
/* 011C */ lw     $t8, 0x0($s5)
/* 0120 */ sw     $s2, 0xE0($sp)
/* 0124 */ sw     $a0, 0xD8($sp)
/* 0128 */ sw     $zero, 0x10($sp)
/* 012C */ swc1   $f10, 0xB4($sp)
/* 0130 */ lw     $t9, 0x0($t8)
/* 0134 */ andi   $a1, $s1, 0xFF
/* 0138 */ addiu  $a2, $zero, 0x6
/* 013C */ lw     $t9, 0x34($t9)  # gDLL_modgfx[12]
/* 0140 */ addiu  $a3, $zero, 0x1
/* 0144 */ jalr   $t9
/* 0148 */ nop
/* 014C */ lw     $t3, 0x0($s5)
/* 0150 */ lw     $gp, 0x5C($sp)
/* 0154 */ lw     $t2, 0x0($t3)
/* 0158 */ lw     $a0, GOT_data($gp)
/* 015C */ lw     $t9, 0x4C($t2)  # gDLL_modgfx[18]
/* 0160 */ addiu  $a0, $a0, %lo(data_88)
/* 0164 */ jalr   $t9
/* 0168 */ nop
/* 016C */ lw     $t0, 0x0($s5)
/* 0170 */ lw     $gp, 0x5C($sp)
/* 0174 */ or     $a0, $s4, $zero
/* 0178 */ lw     $t1, 0x0($t0)
/* 017C */ lw     $t9, 0x54($t1)  # gDLL_modgfx[20]
/* 0180 */ jalr   $t9
/* 0184 */ nop
/* 0188 */ lw     $gp, 0x5C($sp)
/* 018C */ lh     $a0, 0xA0($sp)
/* 0190 */ lh     $a1, 0xA2($sp)
/* 0194 */ lw     $t9, GOT_mathRnd($gp)
/* 0198 */ jalr   $t9
/* 019C */ nop
/* 01A0 */ addiu  $s2, $zero, 0xC
/* 01A4 */ lw     $gp, 0x5C($sp)
/* 01A8 */ bne    $s1, $s2, .L1D0
/* 01AC */ or     $s6, $v0, $zero
/* 01B0 */ lw     $t9, GOT_mathRnd($gp)
/* 01B4 */ addiu  $a0, $zero, 0x2
/* 01B8 */ addiu  $a1, $zero, 0x6
/* 01BC */ jalr   $t9
/* 01C0 */ nop
/* 01C4 */ lw     $gp, 0x5C($sp)
/* 01C8 */ b      .L1F8
/* 01CC */ or     $s6, $v0, $zero
.L1D0:
/* 01D0 */ addiu  $at, $zero, 0xD
/* 01D4 */ bnel   $s1, $at, .L1FC
/* 01D8 */ lw     $s0, 0x0($s3)
/* 01DC */ lw     $t9, GOT_mathRnd($gp)
/* 01E0 */ addiu  $a0, $zero, 0x2
/* 01E4 */ addiu  $a1, $zero, 0x6
/* 01E8 */ jalr   $t9
/* 01EC */ nop
/* 01F0 */ lw     $gp, 0x5C($sp)
/* 01F4 */ or     $s6, $v0, $zero
.L1F8:
/* 01F8 */ lw     $s0, 0x0($s3)
.L1FC:
/* 01FC */ lbu    $v0, 0x73($s0)
/* 0200 */ bnez   $v0, .L210
/* 0204 */ nop
/* 0208 */ b      .L898
/* 020C */ addiu  $v0, $zero, -0x1
.L210:
/* 0210 */ bnez   $s1, .L250
/* 0214 */ lw     $t8, 0xD8($sp)
/* 0218 */ lw     $t9, GOT_mathRnd($gp)
/* 021C */ or     $a0, $zero, $zero
/* 0220 */ addiu  $a1, $v0, -0x1
/* 0224 */ jalr   $t9
/* 0228 */ nop
/* 022C */ lw     $t4, 0x0($s0)
/* 0230 */ sll    $t5, $v0, 3
/* 0234 */ lw     $gp, 0x5C($sp)
/* 0238 */ addu   $t7, $t4, $t5
/* 023C */ lw     $t6, 0x0($t7)
/* 0240 */ sw     $t6, 0xC8($sp)
/* 0244 */ lw     $fp, 0x4($s0)
/* 0248 */ b      .L2F8
/* 024C */ sw     $fp, 0x98($sp)
.L250:
/* 0250 */ lw     $t9, GOT_trackFindBlock($gp)
/* 0254 */ lwc1   $f12, 0xC($t8)
/* 0258 */ lwc1   $f14, 0x10($t8)
/* 025C */ jalr   $t9
/* 0260 */ lw     $a2, 0x14($t8)
/* 0264 */ lw     $gp, 0x5C($sp)
/* 0268 */ or     $a0, $v0, $zero
/* 026C */ lw     $t9, GOT_trackGetBlockByIndex($gp)
/* 0270 */ jalr   $t9
/* 0274 */ nop
/* 0278 */ lw     $gp, 0x5C($sp)
/* 027C */ beqz   $v0, .L2F8
/* 0280 */ or     $a1, $v0, $zero
/* 0284 */ lh     $t3, 0x36($v0)
/* 0288 */ lw     $a0, 0xC($v0)
/* 028C */ or     $s6, $zero, $zero
/* 0290 */ blez   $t3, .L2D4
/* 0294 */ or     $v1, $a0, $zero
/* 0298 */ lui    $a0, 0x20
/* 029C */ lbu    $t2, 0x14($v1)
.L2A0:
/* 02A0 */ bnel   $s1, $t2, .L2C0
/* 02A4 */ lh     $t4, 0x36($a1)
/* 02A8 */ lw     $t0, 0x0($v1)
/* 02AC */ lbu    $t9, 0x12($v1)
/* 02B0 */ or     $t1, $t0, $a0
/* 02B4 */ sw     $t1, 0x0($v1)
/* 02B8 */ sw     $t9, 0x8C($sp)
/* 02BC */ lh     $t4, 0x36($a1)
.L2C0:
/* 02C0 */ addiu  $s6, $s6, 0x1
/* 02C4 */ addiu  $v1, $v1, 0x18
/* 02C8 */ slt    $at, $s6, $t4
/* 02CC */ bnel   $at, $zero, .L2A0
/* 02D0 */ lbu    $t2, 0x14($v1)
.L2D4:
/* 02D4 */ lw     $t7, 0x8C($sp)
/* 02D8 */ lw     $t5, 0x0($v0)
/* 02DC */ multu  $t7, $s2
/* 02E0 */ mflo   $t6
/* 02E4 */ addu   $t8, $t5, $t6
/* 02E8 */ lw     $t3, 0x0($t8)
/* 02EC */ sw     $t3, 0xC8($sp)
/* 02F0 */ lw     $fp, 0x4($v0)
/* 02F4 */ sw     $fp, 0x98($sp)
.L2F8:
/* 02F8 */ beqz   $s6, .L834
/* 02FC */ lw     $fp, 0x98($sp)
/* 0300 */ lui    $at, 0x43FA
/* 0304 */ lw     $s7, GOT_data($gp)
/* 0308 */ lw     $s4, GOT_data($gp)
/* 030C */ mtc1   $at, $f24
/* 0310 */ lui    $at, 0x4396
/* 0314 */ mtc1   $at, $f22
/* 0318 */ addiu  $s7, $s7, %lo(data_78)
/* 031C */ addiu  $s4, $s4, %lo(data_3C)
.L320:
/* 0320 */ lw     $t9, GOT_mathRnd($gp)
/* 0324 */ or     $a0, $zero, $zero
/* 0328 */ addiu  $a1, $zero, 0x19
/* 032C */ jalr   $t9
/* 0330 */ nop
/* 0334 */ lw     $gp, 0x5C($sp)
/* 0338 */ andi   $s3, $v0, 0xFF
/* 033C */ or     $a0, $zero, $zero
/* 0340 */ lw     $t9, GOT_mathRnd($gp)
/* 0344 */ addiu  $a1, $zero, 0x19
/* 0348 */ jalr   $t9
/* 034C */ nop
/* 0350 */ lw     $gp, 0x5C($sp)
/* 0354 */ andi   $s2, $v0, 0xFF
/* 0358 */ or     $s1, $s3, $zero
/* 035C */ lw     $s0, GOT_data($gp)
/* 0360 */ addiu  $s0, $s0, %lo(data_0)
.L364:
/* 0364 */ lw     $t9, GOT_mathRnd($gp)
/* 0368 */ addiu  $a0, $zero, -0x5
/* 036C */ addiu  $a1, $zero, 0x5
/* 0370 */ jalr   $t9
/* 0374 */ nop
/* 0378 */ lw     $gp, 0x5C($sp)
/* 037C */ addu   $t2, $v0, $s1
/* 0380 */ sh     $t2, 0x6($s0)
/* 0384 */ lw     $t9, GOT_mathRnd($gp)
/* 0388 */ addiu  $a0, $zero, -0x5
/* 038C */ addiu  $a1, $zero, 0x5
/* 0390 */ jalr   $t9
/* 0394 */ nop
/* 0398 */ addiu  $s0, $s0, 0xA
/* 039C */ addu   $t0, $v0, $s2
/* 03A0 */ sh     $t0, -0x2($s0)
/* 03A4 */ bne    $s0, $s4, .L364
/* 03A8 */ lw     $gp, 0x5C($sp)
/* 03AC */ lw     $t1, 0x0($s5)
/* 03B0 */ lw     $t9, 0x0($t1)
/* 03B4 */ lw     $t9, 0x38($t9)  # gDLL_modgfx[13]
/* 03B8 */ jalr   $t9
/* 03BC */ nop
/* 03C0 */ lbu    $t4, 0xC($fp)
/* 03C4 */ lw     $gp, 0x5C($sp)
/* 03C8 */ addiu  $a0, $zero, 0x8
/* 03CC */ mtc1   $t4, $f16
/* 03D0 */ addiu  $t6, $zero, 0x6
/* 03D4 */ bgez   $t4, .L3EC
/* 03D8 */ cvt.s.w $f16, $f16
/* 03DC */ lui    $at, 0x4F80
/* 03E0 */ mtc1   $at, $f18
/* 03E4 */ nop
/* 03E8 */ add.s  $f16, $f16, $f18
.L3EC:
/* 03EC */ lbu    $t7, 0xD($fp)
/* 03F0 */ mfc1   $a1, $f16
/* 03F4 */ lui    $at, 0x4F80
/* 03F8 */ mtc1   $t7, $f4
/* 03FC */ bgez   $t7, .L410
/* 0400 */ cvt.s.w $f4, $f4
/* 0404 */ mtc1   $at, $f6
/* 0408 */ nop
/* 040C */ add.s  $f4, $f4, $f6
.L410:
/* 0410 */ lbu    $t5, 0xE($fp)
/* 0414 */ mfc1   $a2, $f4
/* 0418 */ lui    $at, 0x4F80
/* 041C */ mtc1   $t5, $f8
/* 0420 */ bgez   $t5, .L434
/* 0424 */ cvt.s.w $f8, $f8
/* 0428 */ mtc1   $at, $f10
/* 042C */ nop
/* 0430 */ add.s  $f8, $f8, $f10
.L434:
/* 0434 */ lw     $t8, 0x0($s5)
/* 0438 */ sw     $t6, 0x10($sp)
/* 043C */ sw     $s7, 0x14($sp)
/* 0440 */ lw     $t3, 0x0($t8)
/* 0444 */ mfc1   $a3, $f8
/* 0448 */ lw     $t9, 0x3C($t3)  # gDLL_modgfx[14]
/* 044C */ jalr   $t9
/* 0450 */ nop
/* 0454 */ lw     $gp, 0x5C($sp)
/* 0458 */ or     $a0, $zero, $zero
/* 045C */ addiu  $a1, $zero, 0x5
/* 0460 */ lw     $t9, GOT_mathRnd($gp)
/* 0464 */ jalr   $t9
/* 0468 */ nop
/* 046C */ lw     $gp, 0x5C($sp)
/* 0470 */ or     $a0, $zero, $zero
/* 0474 */ addiu  $a1, $zero, 0xFF
/* 0478 */ lw     $t9, GOT_mathRnd($gp)
/* 047C */ lw     $at, GOT_data($gp)
/* 0480 */ jalr   $t9
/* 0484 */ sh     $v0, %lo(data_84)($at)
/* 0488 */ andi   $t2, $v0, 0xFF
/* 048C */ mtc1   $t2, $f16
/* 0490 */ lw     $gp, 0x5C($sp)
/* 0494 */ addiu  $a0, $zero, 0x8
/* 0498 */ bgez   $t2, .L4B0
/* 049C */ cvt.s.w $f0, $f16
/* 04A0 */ lui    $at, 0x4F80
/* 04A4 */ mtc1   $at, $f18
/* 04A8 */ nop
/* 04AC */ add.s  $f0, $f0, $f18
.L4B0:
/* 04B0 */ lw     $t1, GOT_data($gp)
/* 04B4 */ lw     $t4, 0x0($s5)
/* 04B8 */ addiu  $t0, $zero, 0x1
/* 04BC */ addiu  $t1, $t1, %lo(data_84)
/* 04C0 */ sw     $t1, 0x14($sp)
/* 04C4 */ sw     $t0, 0x10($sp)
/* 04C8 */ lw     $t7, 0x0($t4)
/* 04CC */ mfc1   $a1, $f0
/* 04D0 */ mfc1   $a2, $f0
/* 04D4 */ lw     $t9, 0x3C($t7)  # gDLL_modgfx[14]
/* 04D8 */ mfc1   $a3, $f0
/* 04DC */ jalr   $t9
/* 04E0 */ nop
/* 04E4 */ lw     $gp, 0x5C($sp)
/* 04E8 */ addiu  $a0, $zero, 0x1
/* 04EC */ addiu  $a1, $zero, 0x3
/* 04F0 */ lw     $t9, GOT_mathRnd($gp)
/* 04F4 */ jalr   $t9
/* 04F8 */ nop
/* 04FC */ lw     $gp, 0x5C($sp)
/* 0500 */ or     $s1, $v0, $zero
/* 0504 */ addiu  $a0, $zero, 0x1
/* 0508 */ lw     $t9, GOT_mathRnd($gp)
/* 050C */ addiu  $a1, $zero, 0x3
/* 0510 */ jalr   $t9
/* 0514 */ nop
/* 0518 */ lw     $gp, 0x5C($sp)
/* 051C */ or     $s0, $v0, $zero
/* 0520 */ addiu  $a0, $zero, 0x1
/* 0524 */ lw     $t9, GOT_mathRnd($gp)
/* 0528 */ addiu  $a1, $zero, 0x3
/* 052C */ jalr   $t9
/* 0530 */ nop
/* 0534 */ mtc1   $s1, $f4
/* 0538 */ lw     $t5, 0xE0($sp)
/* 053C */ mtc1   $s0, $f10
/* 0540 */ cvt.s.w $f6, $f4
/* 0544 */ lwc1   $f0, 0x8($t5)
/* 0548 */ mtc1   $v0, $f4
/* 054C */ lw     $t8, 0x0($s5)
/* 0550 */ addiu  $t6, $zero, 0x6
/* 0554 */ cvt.s.w $f16, $f10
/* 0558 */ mul.s  $f8, $f6, $f0
/* 055C */ sw     $t6, 0x10($sp)
/* 0560 */ sw     $s7, 0x14($sp)
/* 0564 */ lw     $t3, 0x0($t8)
/* 0568 */ lw     $gp, 0x5C($sp)
/* 056C */ mul.s  $f18, $f16, $f0
/* 0570 */ lw     $t9, 0x3C($t3)  # gDLL_modgfx[14]
/* 0574 */ mfc1   $a1, $f8
/* 0578 */ addiu  $a0, $zero, 0x2
/* 057C */ cvt.s.w $f6, $f4
/* 0580 */ mfc1   $a2, $f18
/* 0584 */ mul.s  $f8, $f6, $f0
/* 0588 */ mfc1   $a3, $f8
/* 058C */ jalr   $t9
/* 0590 */ nop
/* 0594 */ lw     $t2, 0x0($s5)
/* 0598 */ lw     $gp, 0x5C($sp)
/* 059C */ lw     $t0, 0x0($t2)
/* 05A0 */ lw     $t9, 0x40($t0)  # gDLL_modgfx[15]
/* 05A4 */ jalr   $t9
/* 05A8 */ nop
/* 05AC */ lw     $t1, 0x0($s5)
/* 05B0 */ sw     $zero, 0x10($sp)
/* 05B4 */ sw     $zero, 0x14($sp)
/* 05B8 */ lw     $t4, 0x0($t1)
/* 05BC */ mfc1   $a1, $f20
/* 05C0 */ lui    $a2, 0xBD8F
/* 05C4 */ lw     $t9, 0x3C($t4)  # gDLL_modgfx[14]
/* 05C8 */ mfc1   $a3, $f20
/* 05CC */ lw     $gp, 0x5C($sp)
/* 05D0 */ ori    $a2, $a2, 0x5C29
/* 05D4 */ jalr   $t9
/* 05D8 */ lui    $a0, 0x8000
/* 05DC */ lh     $t7, 0xA4($sp)
/* 05E0 */ lw     $gp, 0x5C($sp)
/* 05E4 */ beqz   $t7, .L670
/* 05E8 */ nop
/* 05EC */ lw     $t9, GOT_mathRnd($gp)
/* 05F0 */ addiu  $a0, $zero, -0xA
/* 05F4 */ addiu  $a1, $zero, 0xA
/* 05F8 */ jalr   $t9
/* 05FC */ nop
/* 0600 */ lw     $gp, 0x5C($sp)
/* 0604 */ or     $s0, $v0, $zero
/* 0608 */ addiu  $a0, $zero, -0xA
/* 060C */ lw     $t9, GOT_mathRnd($gp)
/* 0610 */ addiu  $a1, $zero, 0xA
/* 0614 */ jalr   $t9
/* 0618 */ nop
/* 061C */ mtc1   $s0, $f10
/* 0620 */ mtc1   $v0, $f4
/* 0624 */ lw     $t6, 0x0($s5)
/* 0628 */ cvt.s.w $f16, $f10
/* 062C */ addiu  $t5, $zero, 0x6
/* 0630 */ sw     $t5, 0x10($sp)
/* 0634 */ sw     $s7, 0x14($sp)
/* 0638 */ lw     $t8, 0x0($t6)
/* 063C */ cvt.s.w $f6, $f4
/* 0640 */ mul.s  $f18, $f16, $f22
/* 0644 */ lw     $t9, 0x3C($t8)  # gDLL_modgfx[14]
/* 0648 */ mfc1   $a1, $f20
/* 064C */ lw     $gp, 0x5C($sp)
/* 0650 */ addiu  $a0, $zero, 0x100
/* 0654 */ mul.s  $f8, $f6, $f22
/* 0658 */ mfc1   $a2, $f18
/* 065C */ mfc1   $a3, $f8
/* 0660 */ jalr   $t9
/* 0664 */ nop
/* 0668 */ b      .L6F0
/* 066C */ lw     $gp, 0x5C($sp)
.L670:
/* 0670 */ lw     $t9, GOT_mathRnd($gp)
/* 0674 */ addiu  $a0, $zero, -0xA
/* 0678 */ addiu  $a1, $zero, 0xA
/* 067C */ jalr   $t9
/* 0680 */ nop
/* 0684 */ lw     $gp, 0x5C($sp)
/* 0688 */ or     $s0, $v0, $zero
/* 068C */ addiu  $a0, $zero, -0xA
/* 0690 */ lw     $t9, GOT_mathRnd($gp)
/* 0694 */ addiu  $a1, $zero, 0xA
/* 0698 */ jalr   $t9
/* 069C */ nop
/* 06A0 */ mtc1   $s0, $f10
/* 06A4 */ mtc1   $v0, $f4
/* 06A8 */ lw     $t2, 0x0($s5)
/* 06AC */ cvt.s.w $f16, $f10
/* 06B0 */ addiu  $t3, $zero, 0x6
/* 06B4 */ sw     $t3, 0x10($sp)
/* 06B8 */ sw     $s7, 0x14($sp)
/* 06BC */ lw     $t0, 0x0($t2)
/* 06C0 */ cvt.s.w $f6, $f4
/* 06C4 */ mul.s  $f18, $f16, $f24
/* 06C8 */ lw     $t9, 0x3C($t0)  # gDLL_modgfx[14]
/* 06CC */ mfc1   $a1, $f20
/* 06D0 */ lw     $gp, 0x5C($sp)
/* 06D4 */ addiu  $a0, $zero, 0x100
/* 06D8 */ mul.s  $f8, $f6, $f24
/* 06DC */ mfc1   $a2, $f18
/* 06E0 */ mfc1   $a3, $f8
/* 06E4 */ jalr   $t9
/* 06E8 */ nop
/* 06EC */ lw     $gp, 0x5C($sp)
.L6F0:
/* 06F0 */ lw     $t1, 0xE0($sp)
/* 06F4 */ swc1   $f20, 0x80($sp)
/* 06F8 */ lui    $at, 0x4396
/* 06FC */ mtc1   $at, $f16
/* 0700 */ lwc1   $f10, 0x8($t1)
/* 0704 */ lw     $t9, GOT_mathRnd($gp)
/* 0708 */ or     $a0, $zero, $zero
/* 070C */ mul.s  $f18, $f10, $f16
/* 0710 */ trunc.w.s $f4, $f18
/* 0714 */ mfc1   $a1, $f4
/* 0718 */ jalr   $t9
/* 071C */ nop
/* 0720 */ lw     $t7, 0xE0($sp)
/* 0724 */ mtc1   $v0, $f6
/* 0728 */ lw     $gp, 0x5C($sp)
/* 072C */ lwc1   $f10, 0x8($t7)
/* 0730 */ cvt.s.w $f8, $f6
/* 0734 */ lw     $t9, GOT_mathRnd($gp)
/* 0738 */ mul.s  $f16, $f10, $f22
/* 073C */ swc1   $f20, 0x88($sp)
/* 0740 */ or     $a0, $zero, $zero
/* 0744 */ addiu  $a1, $zero, 0x238E
/* 0748 */ add.s  $f18, $f8, $f16
/* 074C */ jalr   $t9
/* 0750 */ swc1   $f18, 0x84($sp)
/* 0754 */ lw     $gp, 0x5C($sp)
/* 0758 */ sh     $v0, 0xAE($sp)
/* 075C */ or     $a0, $zero, $zero
/* 0760 */ lw     $t9, GOT_mathRnd($gp)
/* 0764 */ ori    $a1, $zero, 0xFFFF
/* 0768 */ jalr   $t9
/* 076C */ nop
/* 0770 */ lw     $gp, 0x5C($sp)
/* 0774 */ sh     $v0, 0xAC($sp)
/* 0778 */ addiu  $a0, $sp, 0xAC
/* 077C */ lw     $t9, GOT_vec3fRotate($gp)
/* 0780 */ addiu  $a1, $sp, 0x80
/* 0784 */ jalr   $t9
/* 0788 */ nop
/* 078C */ lw     $t5, 0x0($s5)
/* 0790 */ sw     $zero, 0x10($sp)
/* 0794 */ sw     $zero, 0x14($sp)
/* 0798 */ lw     $t6, 0x0($t5)
/* 079C */ lw     $gp, 0x5C($sp)
/* 07A0 */ lui    $a0, 0x40
/* 07A4 */ lw     $t9, 0x3C($t6)  # gDLL_modgfx[14]
/* 07A8 */ lw     $a1, 0x80($sp)
/* 07AC */ lw     $a2, 0x84($sp)
/* 07B0 */ jalr   $t9
/* 07B4 */ lw     $a3, 0x88($sp)
/* 07B8 */ lw     $t3, 0x0($s5)
/* 07BC */ addiu  $t8, $zero, 0x6
/* 07C0 */ sw     $t8, 0x10($sp)
/* 07C4 */ sw     $s7, 0x14($sp)
/* 07C8 */ lw     $t2, 0x0($t3)
/* 07CC */ mfc1   $a1, $f20
/* 07D0 */ mfc1   $a2, $f20
/* 07D4 */ lw     $t9, 0x3C($t2)  # gDLL_modgfx[14]
/* 07D8 */ mfc1   $a3, $f20
/* 07DC */ lw     $gp, 0x5C($sp)
/* 07E0 */ jalr   $t9
/* 07E4 */ addiu  $a0, $zero, 0x4
/* 07E8 */ lw     $t1, 0xC8($sp)
/* 07EC */ lw     $t4, 0x0($s5)
/* 07F0 */ addiu  $t0, $zero, 0x8
/* 07F4 */ sw     $t0, 0x10($sp)
/* 07F8 */ sw     $zero, 0x14($sp)
/* 07FC */ sw     $t1, 0x18($sp)
/* 0800 */ lw     $gp, 0x5C($sp)
/* 0804 */ lw     $t7, 0x0($t4)
/* 0808 */ lw     $a0, 0xE0($sp)
/* 080C */ lw     $a1, GOT_data($gp)
/* 0810 */ lw     $t9, 0x50($t7)  # gDLL_modgfx[19]
/* 0814 */ lw     $a3, GOT_data($gp)
/* 0818 */ addiu  $a2, $zero, 0x6
/* 081C */ addiu  $a1, $a1, %lo(data_0)
/* 0820 */ jalr   $t9
/* 0824 */ addiu  $a3, $a3, %lo(data_3C)
/* 0828 */ addiu  $s6, $s6, -0x1
/* 082C */ bnez   $s6, .L320
/* 0830 */ lw     $gp, 0x5C($sp)
.L834:
/* 0834 */ addiu  $t5, $zero, 0x2A
/* 0838 */ sh     $t5, 0xB0($sp)
/* 083C */ addiu  $s6, $zero, 0x5
/* 0840 */ lw     $s0, GOT_gDLL_partfx($gp)
.L844:
/* 0844 */ lw     $t8, 0x0($s0)
/* 0848 */ addiu  $t6, $zero, -0x1
/* 084C */ sw     $t6, 0x10($sp)
/* 0850 */ sw     $zero, 0x14($sp)
/* 0854 */ lw     $t3, 0x0($t8)
/* 0858 */ lw     $a0, 0xD8($sp)
/* 085C */ addiu  $a1, $zero, 0x5
/* 0860 */ lw     $t9, 0x8($t3)  # gDLL_partfx[1]
/* 0864 */ addiu  $a2, $sp, 0xAC
/* 0868 */ addiu  $a3, $zero, 0x1
/* 086C */ jalr   $t9
/* 0870 */ nop
/* 0874 */ addiu  $s6, $s6, -0x1
/* 0878 */ bnez   $s6, .L844
/* 087C */ lw     $gp, 0x5C($sp)
/* 0880 */ lw     $t2, 0x0($s5)
/* 0884 */ lw     $t0, 0x0($t2)
/* 0888 */ lw     $t9, 0x58($t0)  # gDLL_modgfx[21]
/* 088C */ jalr   $t9
/* 0890 */ nop
/* 0894 */ lw     $gp, 0x5C($sp)
.L898:
/* 0898 */ lw     $ra, 0x64($sp)
/* 089C */ ldc1   $f20, 0x20($sp)
/* 08A0 */ ldc1   $f22, 0x28($sp)
/* 08A4 */ ldc1   $f24, 0x30($sp)
/* 08A8 */ lw     $s0, 0x3C($sp)
/* 08AC */ lw     $s1, 0x40($sp)
/* 08B0 */ lw     $s2, 0x44($sp)
/* 08B4 */ lw     $s3, 0x48($sp)
/* 08B8 */ lw     $s4, 0x4C($sp)
/* 08BC */ lw     $s5, 0x50($sp)
/* 08C0 */ lw     $s6, 0x54($sp)
/* 08C4 */ lw     $s7, 0x58($sp)
/* 08C8 */ lw     $fp, 0x60($sp)
/* 08CC */ jr     $ra
/* 08D0 */ addiu  $sp, $sp, 0xD8
/* 08D4 */ nop
/* 08D8 */ nop
/* 08DC */ nop

dll_rodata
ro_0:
    .asciz "!!!! This modgfx needs an owner object\n"
    .balign 4
    .word 0x00000000
    .word 0x00000000

dll_data
data_0:
    .word 0x00000258
    .word 0x0258000F
    .word 0x001F0258
    .word 0x00000258
    .word 0x00000000
    .word 0xFDA80000
    .word 0x0258000F
    .word 0x00000258
    .word 0x0000FDA8
    .word 0x001F0000
    .word 0xFDA80000
    .word 0x0258001F
    .word 0x00000000
    .word 0x0258FDA8
    .word 0x001F0000
data_3C:
    .word 0x00000001
    .word 0x00020000
    .word 0x00020004
    .word 0x00000005
    .word 0x00040005
    .word 0x00040003
    .word 0x00000003
    .word 0x00050000
    .word 0x00010003
    .word 0x00010002
    .word 0x00040001
    .word 0x00030004
    .word 0x00000000
    .word 0x00010002
    .word 0x00030000
data_78:
    .word 0x00000001
    .word 0x00020003
    .word 0x00040005
data_84:
    .word 0x00000000
data_88:
    .word 0x000000AA
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
data_98:
    .word 0x00050014
    .word 0x00000000
