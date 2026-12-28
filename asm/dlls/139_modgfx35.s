# DLL 139 (id 0x1023): modgfx35 (effect script for modgfx (DLL 14))
# text 0x660, rodata 0x20, data 0x140, bss 0x0
.include "dll.inc"

dll_header 1, 1, 1
dll_ctor   modgfx35_ctor
dll_dtor   modgfx35_dtor
dll_export modgfx35_start  # 0
dll_header_end

dll_got
got_import mathRnd, 0x10
got_import gDLL_modgfx, 0x14
dll_gp_relocs
    .word modgfx35_start
dll_data_relocs
dll_got_end

dll_text

glabel modgfx35_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel modgfx35_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# flame hanging on one side of the object (burning ship); variant 1 burns for 4400 ticks with light
# export 0
glabel modgfx35_start
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x3A8
/* 0028 */ sw     $ra, 0x34($sp)
/* 002C */ sw     $gp, 0x30($sp)
/* 0030 */ sw     $s1, 0x2C($sp)
/* 0034 */ sw     $s0, 0x28($sp)
/* 0038 */ sw     $a0, 0x3A8($sp)
/* 003C */ sw     $a1, 0x3AC($sp)
/* 0040 */ sw     $a2, 0x3B0($sp)
/* 0044 */ sw     $a3, 0x3B4($sp)
/* 0048 */ lw     $t6, 0x3AC($sp)
/* 004C */ addiu  $at, $zero, 0x1
/* 0050 */ mtc1   $zero, $f0
/* 0054 */ bne    $t6, $at, .L70
/* 0058 */ addiu  $t9, $zero, 0xE
/* 005C */ lw     $a2, GOT_data($gp)
/* 0060 */ addiu  $t7, $zero, 0x1130
/* 0064 */ addiu  $a2, $a2, %lo(data_12C)
/* 0068 */ b      .L80
/* 006C */ sh     $t7, 0x4($a2)
.L70:
/* 0070 */ lw     $a2, GOT_data($gp)
/* 0074 */ addiu  $t8, $zero, 0x64
/* 0078 */ addiu  $a2, $a2, %lo(data_12C)
/* 007C */ sh     $t8, 0x4($a2)
.L80:
/* 0080 */ lw     $s1, GOT_data($gp)
/* 0084 */ lw     $t1, 0x3AC($sp)
/* 0088 */ addiu  $t0, $zero, 0x4
/* 008C */ addiu  $at, $zero, 0x1
/* 0090 */ addiu  $s1, $s1, %lo(data_F4)
/* 0094 */ sb     $zero, 0x5E($sp)
/* 0098 */ sh     $t9, 0x5C($sp)
/* 009C */ sw     $s1, 0x58($sp)
/* 00A0 */ sw     $t0, 0x48($sp)
/* 00A4 */ swc1   $f0, 0x4C($sp)
/* 00A8 */ swc1   $f0, 0x50($sp)
/* 00AC */ swc1   $f0, 0x54($sp)
/* 00B0 */ bne    $t1, $at, .LEC
/* 00B4 */ addiu  $s0, $sp, 0x60
/* 00B8 */ lui    $at, 0x3F80
/* 00BC */ mtc1   $at, $f2
/* 00C0 */ addiu  $v0, $zero, 0xE
/* 00C4 */ addiu  $t2, $zero, 0x2
/* 00C8 */ sb     $zero, 0x16($s0)
/* 00CC */ sh     $v0, 0x14($s0)
/* 00D0 */ sw     $s1, 0x10($s0)
/* 00D4 */ sw     $t2, 0x0($s0)
/* 00D8 */ addiu  $s0, $s0, 0x18
/* 00DC */ swc1   $f2, -0x14($s0)
/* 00E0 */ swc1   $f2, -0x10($s0)
/* 00E4 */ b      .L158
/* 00E8 */ swc1   $f2, -0xC($s0)
.LEC:
/* 00EC */ lui    $at, 0x3F80
/* 00F0 */ mtc1   $at, $f2
/* 00F4 */ addiu  $t3, $zero, 0xE
/* 00F8 */ addiu  $t4, $zero, 0x2
/* 00FC */ sb     $zero, 0x16($s0)
/* 0100 */ sh     $t3, 0x14($s0)
/* 0104 */ sw     $s1, 0x10($s0)
/* 0108 */ sw     $t4, 0x0($s0)
/* 010C */ swc1   $f2, 0x4($s0)
/* 0110 */ lw     $t9, GOT_mathRnd($gp)
/* 0114 */ addiu  $a0, $zero, 0x3
/* 0118 */ addiu  $a1, $zero, 0x5
/* 011C */ jalr   $t9
/* 0120 */ nop
/* 0124 */ lw     $gp, 0x30($sp)
/* 0128 */ mtc1   $v0, $f4
/* 012C */ lui    $at, 0x3F80
/* 0130 */ mtc1   $at, $f2
/* 0134 */ cvt.s.w $f6, $f4
/* 0138 */ lw     $at, GOT_ro($gp)
/* 013C */ mtc1   $zero, $f0
/* 0140 */ addiu  $v0, $zero, 0xE
/* 0144 */ lwc1   $f8, %lo(ro_0)($at)
/* 0148 */ addiu  $s0, $s0, 0x18
/* 014C */ swc1   $f2, -0xC($s0)
/* 0150 */ mul.s  $f10, $f6, $f8
/* 0154 */ swc1   $f10, -0x10($s0)
.L158:
/* 0158 */ lw     $at, GOT_ro($gp)
/* 015C */ addiu  $t5, $zero, 0x80
/* 0160 */ sb     $zero, 0x16($s0)
/* 0164 */ sh     $v0, 0x14($s0)
/* 0168 */ sw     $s1, 0x10($s0)
/* 016C */ sw     $t5, 0x0($s0)
/* 0170 */ swc1   $f0, 0x4($s0)
/* 0174 */ swc1   $f0, 0x8($s0)
/* 0178 */ lwc1   $f16, %lo(ro_4)($at)
/* 017C */ addiu  $at, $zero, 0x1
/* 0180 */ addiu  $s0, $s0, 0x18
/* 0184 */ swc1   $f16, -0xC($s0)
/* 0188 */ lw     $t6, 0x3AC($sp)
/* 018C */ lui    $t1, 0x40
/* 0190 */ bne    $t6, $at, .L238
/* 0194 */ lui    $at, 0x42C8
/* 0198 */ mtc1   $at, $f18
/* 019C */ lui    $at, 0x4296
/* 01A0 */ mtc1   $at, $f4
/* 01A4 */ lw     $at, GOT_ro($gp)
/* 01A8 */ lui    $t7, 0x40
/* 01AC */ addiu  $t8, $zero, 0x190
/* 01B0 */ lui    $t9, 0x2000
/* 01B4 */ sb     $zero, 0x16($s0)
/* 01B8 */ sh     $v0, 0x14($s0)
/* 01BC */ sw     $s1, 0x10($s0)
/* 01C0 */ sw     $t7, 0x0($s0)
/* 01C4 */ swc1   $f0, 0xC($s0)
/* 01C8 */ sb     $zero, 0x2E($s0)
/* 01CC */ sh     $t8, 0x2C($s0)
/* 01D0 */ sw     $zero, 0x28($s0)
/* 01D4 */ sw     $t9, 0x18($s0)
/* 01D8 */ swc1   $f18, 0x4($s0)
/* 01DC */ swc1   $f4, 0x8($s0)
/* 01E0 */ lwc1   $f6, %lo(ro_8)($at)
/* 01E4 */ lui    $at, 0x42DE
/* 01E8 */ mtc1   $at, $f8
/* 01EC */ lui    $at, 0x42E0
/* 01F0 */ mtc1   $at, $f10
/* 01F4 */ lui    $at, 0x428C
/* 01F8 */ mtc1   $at, $f16
/* 01FC */ lui    $at, 0x4316
/* 0200 */ mtc1   $at, $f18
/* 0204 */ lui    $t0, 0x8
/* 0208 */ sb     $zero, 0x46($s0)
/* 020C */ sh     $zero, 0x44($s0)
/* 0210 */ sw     $zero, 0x40($s0)
/* 0214 */ sw     $t0, 0x30($s0)
/* 0218 */ swc1   $f0, 0x3C($s0)
/* 021C */ addiu  $s0, $s0, 0x48
/* 0220 */ swc1   $f6, -0x2C($s0)
/* 0224 */ swc1   $f8, -0x28($s0)
/* 0228 */ swc1   $f10, -0x24($s0)
/* 022C */ swc1   $f16, -0x14($s0)
/* 0230 */ b      .L2BC
/* 0234 */ swc1   $f18, -0x10($s0)
.L238:
/* 0238 */ sb     $zero, 0x16($s0)
/* 023C */ sh     $v0, 0x14($s0)
/* 0240 */ sw     $s1, 0x10($s0)
/* 0244 */ sw     $t1, 0x0($s0)
/* 0248 */ lw     $t9, GOT_mathRnd($gp)
/* 024C */ or     $a0, $zero, $zero
/* 0250 */ addiu  $a1, $zero, 0x14
/* 0254 */ jalr   $t9
/* 0258 */ nop
/* 025C */ mtc1   $v0, $f4
/* 0260 */ lui    $at, 0x42B4
/* 0264 */ mtc1   $at, $f8
/* 0268 */ cvt.s.w $f6, $f4
/* 026C */ lui    $at, 0x4296
/* 0270 */ lw     $gp, 0x30($sp)
/* 0274 */ mtc1   $at, $f16
/* 0278 */ or     $a0, $zero, $zero
/* 027C */ addiu  $a1, $zero, 0x1E
/* 0280 */ add.s  $f10, $f6, $f8
/* 0284 */ swc1   $f16, 0x8($s0)
/* 0288 */ swc1   $f10, 0x4($s0)
/* 028C */ lw     $t9, GOT_mathRnd($gp)
/* 0290 */ jalr   $t9
/* 0294 */ nop
/* 0298 */ mtc1   $v0, $f18
/* 029C */ lui    $at, 0x3F80
/* 02A0 */ lw     $gp, 0x30($sp)
/* 02A4 */ cvt.s.w $f4, $f18
/* 02A8 */ mtc1   $at, $f2
/* 02AC */ mtc1   $zero, $f0
/* 02B0 */ addiu  $v0, $zero, 0xE
/* 02B4 */ addiu  $s0, $s0, 0x18
/* 02B8 */ swc1   $f4, -0xC($s0)
.L2BC:
/* 02BC */ lw     $t3, GOT_data($gp)
/* 02C0 */ lui    $at, 0x437F
/* 02C4 */ mtc1   $at, $f6
/* 02C8 */ addiu  $v1, $zero, 0x1
/* 02CC */ addiu  $t2, $zero, 0xA
/* 02D0 */ addiu  $t4, $zero, 0x4
/* 02D4 */ addiu  $t5, $zero, 0x2
/* 02D8 */ addiu  $t3, $t3, %lo(data_118)
/* 02DC */ sb     $v1, 0x16($s0)
/* 02E0 */ sh     $t2, 0x14($s0)
/* 02E4 */ sw     $t3, 0x10($s0)
/* 02E8 */ sw     $t4, 0x0($s0)
/* 02EC */ swc1   $f0, 0x8($s0)
/* 02F0 */ swc1   $f0, 0xC($s0)
/* 02F4 */ sb     $v1, 0x2E($s0)
/* 02F8 */ sh     $v0, 0x2C($s0)
/* 02FC */ sw     $s1, 0x28($s0)
/* 0300 */ sw     $t5, 0x18($s0)
/* 0304 */ swc1   $f2, 0x1C($s0)
/* 0308 */ swc1   $f2, 0x20($s0)
/* 030C */ swc1   $f2, 0x24($s0)
/* 0310 */ swc1   $f6, 0x4($s0)
/* 0314 */ lw     $t6, 0x3AC($sp)
/* 0318 */ addiu  $at, $zero, 0x1
/* 031C */ addiu  $s0, $s0, 0x30
/* 0320 */ beq    $t6, $at, .L384
/* 0324 */ addiu  $t7, $zero, 0x2
/* 0328 */ lui    $t8, 0x40
/* 032C */ sb     $t7, 0x16($s0)
/* 0330 */ sh     $v0, 0x14($s0)
/* 0334 */ sw     $s1, 0x10($s0)
/* 0338 */ sw     $t8, 0x0($s0)
/* 033C */ lw     $t9, GOT_mathRnd($gp)
/* 0340 */ addiu  $a0, $zero, 0x1
/* 0344 */ addiu  $a1, $zero, 0x28
/* 0348 */ jalr   $t9
/* 034C */ nop
/* 0350 */ lw     $gp, 0x30($sp)
/* 0354 */ mtc1   $v0, $f8
/* 0358 */ mtc1   $zero, $f0
/* 035C */ lw     $at, GOT_ro($gp)
/* 0360 */ cvt.s.w $f10, $f8
/* 0364 */ mtc1   $zero, $f4
/* 0368 */ lwc1   $f16, %lo(ro_C)($at)
/* 036C */ addiu  $v0, $zero, 0xE
/* 0370 */ addiu  $s0, $s0, 0x18
/* 0374 */ swc1   $f0, -0xC($s0)
/* 0378 */ mul.s  $f18, $f10, $f16
/* 037C */ swc1   $f4, -0x10($s0)
/* 0380 */ swc1   $f18, -0x14($s0)
.L384:
/* 0384 */ addiu  $t9, $zero, 0x2
/* 0388 */ addiu  $t0, $zero, 0x4000
/* 038C */ sb     $t9, 0x16($s0)
/* 0390 */ sh     $v0, 0x14($s0)
/* 0394 */ sw     $s1, 0x10($s0)
/* 0398 */ sw     $t0, 0x0($s0)
/* 039C */ lw     $t9, GOT_mathRnd($gp)
/* 03A0 */ addiu  $a0, $zero, -0x3
/* 03A4 */ addiu  $a1, $zero, 0x3
/* 03A8 */ jalr   $t9
/* 03AC */ nop
/* 03B0 */ lw     $gp, 0x30($sp)
/* 03B4 */ mtc1   $v0, $f6
/* 03B8 */ lui    $at, 0x3F80
/* 03BC */ mtc1   $at, $f2
/* 03C0 */ cvt.s.w $f8, $f6
/* 03C4 */ lw     $at, GOT_ro($gp)
/* 03C8 */ mtc1   $zero, $f0
/* 03CC */ addiu  $v1, $zero, 0x3
/* 03D0 */ lwc1   $f10, %lo(ro_10)($at)
/* 03D4 */ lw     $at, GOT_ro($gp)
/* 03D8 */ addiu  $t1, $zero, 0xE
/* 03DC */ mul.s  $f16, $f8, $f10
/* 03E0 */ addiu  $t2, $zero, 0x4000
/* 03E4 */ sb     $v1, 0x2E($s0)
/* 03E8 */ sh     $t1, 0x2C($s0)
/* 03EC */ sw     $s1, 0x28($s0)
/* 03F0 */ sw     $t2, 0x18($s0)
/* 03F4 */ swc1   $f0, 0x8($s0)
/* 03F8 */ swc1   $f16, 0x4($s0)
/* 03FC */ swc1   $f0, 0xC($s0)
/* 0400 */ lwc1   $f18, %lo(ro_14)($at)
/* 0404 */ lw     $t4, GOT_data($gp)
/* 0408 */ addiu  $t3, $zero, 0xA
/* 040C */ addiu  $t5, $zero, 0x4
/* 0410 */ addiu  $t4, $t4, %lo(data_118)
/* 0414 */ sb     $v1, 0x46($s0)
/* 0418 */ sh     $t3, 0x44($s0)
/* 041C */ sw     $t4, 0x40($s0)
/* 0420 */ sw     $t5, 0x30($s0)
/* 0424 */ swc1   $f0, 0x20($s0)
/* 0428 */ swc1   $f0, 0x24($s0)
/* 042C */ swc1   $f0, 0x34($s0)
/* 0430 */ swc1   $f0, 0x38($s0)
/* 0434 */ swc1   $f0, 0x3C($s0)
/* 0438 */ swc1   $f18, 0x1C($s0)
/* 043C */ lw     $t6, 0x3AC($sp)
/* 0440 */ addiu  $at, $zero, 0x1
/* 0444 */ addiu  $s0, $s0, 0x48
/* 0448 */ bne    $t6, $at, .L48C
/* 044C */ addiu  $t0, $zero, 0x1
/* 0450 */ lw     $at, GOT_ro($gp)
/* 0454 */ lui    $t7, 0x2000
/* 0458 */ sb     $v1, 0x16($s0)
/* 045C */ sh     $zero, 0x14($s0)
/* 0460 */ sw     $zero, 0x10($s0)
/* 0464 */ sw     $t7, 0x0($s0)
/* 0468 */ lwc1   $f4, %lo(ro_18)($at)
/* 046C */ lui    $at, 0x42DE
/* 0470 */ mtc1   $at, $f6
/* 0474 */ lui    $at, 0x42E0
/* 0478 */ mtc1   $at, $f8
/* 047C */ addiu  $s0, $s0, 0x18
/* 0480 */ swc1   $f4, -0x14($s0)
/* 0484 */ swc1   $f6, -0x10($s0)
/* 0488 */ swc1   $f8, -0xC($s0)
.L48C:
/* 048C */ lw     $t9, 0x3AC($sp)
/* 0490 */ lui    $at, 0x40A0
/* 0494 */ lw     $t8, 0x3A8($sp)
/* 0498 */ sh     $t9, 0x38C($sp)
/* 049C */ lw     $t9, GOT_mathRnd($gp)
/* 04A0 */ mtc1   $at, $f10
/* 04A4 */ addiu  $t1, $zero, 0xE
/* 04A8 */ sb     $zero, 0x3A0($sp)
/* 04AC */ swc1   $f0, 0x374($sp)
/* 04B0 */ swc1   $f0, 0x37C($sp)
/* 04B4 */ swc1   $f0, 0x368($sp)
/* 04B8 */ swc1   $f0, 0x36C($sp)
/* 04BC */ swc1   $f0, 0x370($sp)
/* 04C0 */ swc1   $f2, 0x380($sp)
/* 04C4 */ sw     $t0, 0x388($sp)
/* 04C8 */ sw     $zero, 0x384($sp)
/* 04CC */ sb     $t1, 0x3A1($sp)
/* 04D0 */ sb     $zero, 0x3A2($sp)
/* 04D4 */ addiu  $a0, $zero, 0x18
/* 04D8 */ addiu  $a1, $zero, 0x1C
/* 04DC */ sw     $t8, 0x34C($sp)
/* 04E0 */ jalr   $t9
/* 04E4 */ swc1   $f10, 0x378($sp)
/* 04E8 */ addiu  $a3, $sp, 0x48
/* 04EC */ subu   $t2, $s0, $a3
/* 04F0 */ addiu  $at, $zero, 0x18
/* 04F4 */ div    $zero, $t2, $at
/* 04F8 */ lw     $gp, 0x30($sp)
/* 04FC */ addiu  $a1, $zero, 0x3
/* 0500 */ sll    $a0, $a1, 1
/* 0504 */ lw     $a2, GOT_data($gp)
/* 0508 */ lw     $t4, GOT_data($gp)
/* 050C */ lw     $t5, GOT_data($gp)
/* 0510 */ lw     $t6, GOT_data($gp)
/* 0514 */ addiu  $a2, $a2, %lo(data_12C)
/* 0518 */ lh     $t4, %lo(data_12C)($t4)
/* 051C */ lh     $t5, %lo(data_12C+2)($t5)
/* 0520 */ lh     $t6, %lo(data_130)($t6)
/* 0524 */ addu   $v1, $a2, $a0
/* 0528 */ sb     $v0, 0x3A3($sp)
/* 052C */ mflo   $t3
/* 0530 */ addiu  $s0, $sp, 0x348
/* 0534 */ sb     $t3, 0x3A5($sp)
/* 0538 */ addu   $v0, $s0, $a0
/* 053C */ sh     $t4, 0x38E($sp)
/* 0540 */ sh     $t5, 0x390($sp)
/* 0544 */ sh     $t6, 0x392($sp)
/* 0548 */ lh     $t7, 0x0($v1)
/* 054C */ lh     $t8, 0x2($v1)
/* 0550 */ lh     $t9, 0x4($v1)
/* 0554 */ lh     $t0, 0x6($v1)
/* 0558 */ sh     $t7, 0x46($v0)
/* 055C */ sh     $t8, 0x48($v0)
/* 0560 */ sh     $t9, 0x4A($v0)
/* 0564 */ sh     $t0, 0x4C($v0)
/* 0568 */ lw     $v0, 0x3B4($sp)
/* 056C */ lui    $at, 0x100
/* 0570 */ sw     $a3, 0x348($sp)
/* 0574 */ or     $t1, $v0, $at
/* 0578 */ andi   $t2, $t1, 0x1
/* 057C */ beqz   $t2, .L5F8
/* 0580 */ sw     $t1, 0x39C($sp)
/* 0584 */ lw     $t3, 0x34C($sp)
/* 0588 */ lwc1   $f16, 0x374($sp)
/* 058C */ lw     $t4, 0x3B0($sp)
/* 0590 */ beql   $t3, $zero, .L5CC
/* 0594 */ lwc1   $f6, 0x374($sp)
/* 0598 */ lwc1   $f18, 0x18($t3)
/* 059C */ lwc1   $f6, 0x378($sp)
/* 05A0 */ add.s  $f4, $f16, $f18
/* 05A4 */ lwc1   $f16, 0x37C($sp)
/* 05A8 */ swc1   $f4, 0x374($sp)
/* 05AC */ lwc1   $f8, 0x1C($t3)
/* 05B0 */ add.s  $f10, $f6, $f8
/* 05B4 */ swc1   $f10, 0x378($sp)
/* 05B8 */ lwc1   $f18, 0x20($t3)
/* 05BC */ add.s  $f4, $f16, $f18
/* 05C0 */ b      .L5F8
/* 05C4 */ swc1   $f4, 0x37C($sp)
/* 05C8 */ lwc1   $f6, 0x374($sp)
.L5CC:
/* 05CC */ lwc1   $f8, 0xC($t4)
/* 05D0 */ lwc1   $f16, 0x378($sp)
/* 05D4 */ add.s  $f10, $f6, $f8
/* 05D8 */ lwc1   $f6, 0x37C($sp)
/* 05DC */ swc1   $f10, 0x374($sp)
/* 05E0 */ lwc1   $f18, 0x10($t4)
/* 05E4 */ add.s  $f4, $f16, $f18
/* 05E8 */ swc1   $f4, 0x378($sp)
/* 05EC */ lwc1   $f8, 0x14($t4)
/* 05F0 */ add.s  $f10, $f6, $f8
/* 05F4 */ swc1   $f10, 0x37C($sp)
.L5F8:
/* 05F8 */ lw     $t8, GOT_gDLL_modgfx($gp)
/* 05FC */ lw     $t6, GOT_data($gp)
/* 0600 */ addiu  $t5, $zero, 0xC
/* 0604 */ lw     $t8, 0x0($t8)
/* 0608 */ addiu  $t7, $zero, 0x8E
/* 060C */ addiu  $t6, $t6, %lo(data_8C)
/* 0610 */ sw     $t6, 0x14($sp)
/* 0614 */ sw     $t7, 0x18($sp)
/* 0618 */ sw     $t5, 0x10($sp)
/* 061C */ sw     $zero, 0x1C($sp)
/* 0620 */ lw     $t9, 0x0($t8)
/* 0624 */ lw     $a3, GOT_data($gp)
/* 0628 */ or     $a0, $s0, $zero
/* 062C */ lw     $t9, 0x8($t9)  # gDLL_modgfx[1]
/* 0630 */ or     $a1, $zero, $zero
/* 0634 */ addiu  $a2, $zero, 0xE
/* 0638 */ jalr   $t9
/* 063C */ addiu  $a3, $a3, %lo(data_0)
/* 0640 */ lw     $gp, 0x30($sp)
/* 0644 */ lw     $ra, 0x34($sp)
/* 0648 */ lw     $s0, 0x28($sp)
/* 064C */ lw     $s1, 0x2C($sp)
/* 0650 */ jr     $ra
/* 0654 */ addiu  $sp, $sp, 0x3A8
/* 0658 */ nop
/* 065C */ nop

dll_rodata
ro_0:
    .word 0x3F333333  # 0.7f
ro_4:
    .word 0x4682FE00  # 16767f
ro_8:
    .word 0x4479C000  # 999f
ro_C:
    .word 0xBE99999A  # -0.3f
ro_10:
    .word 0x3DCCCCCD  # 0.1f
ro_14:
    .word 0x3E99999A  # 0.3f
ro_18:
    .word 0x4479C000  # 999f
    .word 0x00000000

dll_data
data_0:
    .word 0xF4480000
    .word 0xFED40000
    .word 0x0000F768
    .word 0x000001F4
    .word 0x00060000
    .word 0xFC180000
    .word 0x0000000B
    .word 0x00000000
    .word 0x0000FDA8
    .word 0x00100000
    .word 0x03E80000
    .word 0x00000015
    .word 0x00000898
    .word 0x000002BC
    .word 0x001A0000
    .word 0x0BB80000
    .word 0x012C001F
    .word 0x0000F448
    .word 0x03200000
    .word 0x0000001F
    .word 0xF76805DC
    .word 0xFE700006
    .word 0x001FFC18
    .word 0x05140000
    .word 0x0016001F
    .word 0x000005DC
    .word 0x0384000B
    .word 0x001F03E8
    .word 0x04B0FED4
    .word 0x0010001F
    .word 0x089805DC
    .word 0x0000001A
    .word 0x001F0BB8
    .word 0x032002BC
    .word 0x001F001F
data_8C:
    .word 0x00000008
    .word 0x00070000
    .word 0x00010008
    .word 0x00010009
    .word 0x00080001
    .word 0x00020009
    .word 0x0002000A
    .word 0x00090002
    .word 0x0003000A
    .word 0x0003000B
    .word 0x000A0003
    .word 0x0004000B
    .word 0x0004000C
    .word 0x000B0004
    .word 0x0005000C
    .word 0x0005000D
    .word 0x000C0005
    .word 0x0006000D
    .word 0x00000001
    .word 0x00020003
    .word 0x00040005
    .word 0x00060000
    .word 0x00070008
    .word 0x0009000A
    .word 0x000B000C
    .word 0x000D0000
data_F4:
    .word 0x00000001
    .word 0x00020003
    .word 0x00040005
    .word 0x00060007
    .word 0x00080009
    .word 0x000A000B
    .word 0x000C000D
    .word 0x00000007
    .word 0x0006000D
data_118:
    .word 0x00010002
    .word 0x00030004
    .word 0x00050008
    .word 0x0009000A
    .word 0x000B000C
data_12C:
    .word 0x00000032
data_130:
    .word 0x00C80032
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
