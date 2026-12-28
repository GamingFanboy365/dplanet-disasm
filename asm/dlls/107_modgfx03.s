# DLL 107 (id 0x1003): modgfx03 (effect script for modgfx (DLL 14))
# text 0x1270, rodata 0x90, data 0x70, bss 0x0
.include "dll.inc"

dll_header 1, 1, 1
dll_ctor   modgfx03_ctor
dll_dtor   modgfx03_dtor
dll_export modgfx03_func_18  # 0
dll_header_end

dll_got
got_import func_800155C4, 0x10
got_import func_80015DAC, 0x14
got_import D_8008C9B8, 0x18
got_import D_8008C9C4, 0x1C
dll_gp_relocs
    .word modgfx03_func_18
dll_data_relocs
dll_got_end

dll_text

glabel modgfx03_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel modgfx03_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel modgfx03_func_18
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x418
/* 0028 */ sw     $s7, 0x5C($sp)
/* 002C */ sw     $s4, 0x50($sp)
/* 0030 */ sw     $a2, 0x420($sp)
/* 0034 */ lw     $a2, 0x42C($sp)
/* 0038 */ or     $s4, $a1, $zero
/* 003C */ or     $s7, $a0, $zero
/* 0040 */ sw     $ra, 0x64($sp)
/* 0044 */ sw     $gp, 0x60($sp)
/* 0048 */ sw     $s6, 0x58($sp)
/* 004C */ sw     $s5, 0x54($sp)
/* 0050 */ sw     $s3, 0x4C($sp)
/* 0054 */ sw     $s2, 0x48($sp)
/* 0058 */ sw     $s1, 0x44($sp)
/* 005C */ sw     $s0, 0x40($sp)
/* 0060 */ sdc1   $f24, 0x38($sp)
/* 0064 */ sdc1   $f22, 0x30($sp)
/* 0068 */ sdc1   $f20, 0x28($sp)
/* 006C */ sw     $a3, 0x424($sp)
/* 0070 */ sh     $zero, 0xAE($sp)
/* 0074 */ lb     $t7, 0xAD($s7)
/* 0078 */ lw     $t6, 0x7C($s7)
/* 007C */ lw     $t0, GOT_data($gp)
/* 0080 */ sll    $t8, $t7, 2
/* 0084 */ addu   $t9, $t6, $t8
/* 0088 */ lw     $t0, %lo(data_64)($t0)
/* 008C */ lw     $v0, 0x0($t9)
/* 0090 */ beqz   $a2, .LA8
/* 0094 */ sw     $t0, 0x78($sp)
/* 0098 */ lh     $t1, 0x0($a2)
/* 009C */ sh     $t1, 0x78($sp)
/* 00A0 */ lh     $t2, 0x2($a2)
/* 00A4 */ sh     $t2, 0x7A($sp)
.LA8:
/* 00A8 */ bnez   $s7, .LB8
/* 00AC */ lui    $at, 0x3F80
/* 00B0 */ b      .L1238
/* 00B4 */ addiu  $v0, $zero, -0x1
.LB8:
/* 00B8 */ mtc1   $zero, $f20
/* 00BC */ mtc1   $at, $f0
/* 00C0 */ sh     $zero, 0x84($sp)
/* 00C4 */ swc1   $f20, 0x8C($sp)
/* 00C8 */ swc1   $f20, 0x90($sp)
/* 00CC */ swc1   $f20, 0x94($sp)
/* 00D0 */ swc1   $f0, 0x88($sp)
/* 00D4 */ lw     $a2, 0x0($v0)
/* 00D8 */ addiu  $a1, $zero, 0x3
/* 00DC */ addiu  $t4, $zero, 0x1
/* 00E0 */ lbu    $t3, 0x73($a2)
/* 00E4 */ addiu  $t5, $zero, 0x4
/* 00E8 */ sll    $a0, $a1, 1
/* 00EC */ bnez   $t3, .LFC
/* 00F0 */ nop
/* 00F4 */ b      .L1238
/* 00F8 */ addiu  $v0, $zero, -0x1
.LFC:
/* 00FC */ lw     $t0, GOT_data($gp)
/* 0100 */ lw     $t7, GOT_data($gp)
/* 0104 */ lw     $t6, GOT_data($gp)
/* 0108 */ lw     $t8, GOT_data($gp)
/* 010C */ addiu  $t0, $t0, %lo(data_54)
/* 0110 */ lh     $t7, %lo(data_54)($t7)
/* 0114 */ lh     $t6, %lo(data_54+2)($t6)
/* 0118 */ lh     $t8, %lo(data_58)($t8)
/* 011C */ addu   $v1, $a0, $t0
/* 0120 */ sw     $t4, 0x3F8($sp)
/* 0124 */ addiu  $t9, $sp, 0x3B8
/* 0128 */ sb     $s4, 0x410($sp)
/* 012C */ sw     $s7, 0x3BC($sp)
/* 0130 */ sh     $s4, 0x3FC($sp)
/* 0134 */ swc1   $f20, 0x3E4($sp)
/* 0138 */ swc1   $f20, 0x3E8($sp)
/* 013C */ swc1   $f20, 0x3EC($sp)
/* 0140 */ swc1   $f20, 0x3D8($sp)
/* 0144 */ swc1   $f20, 0x3DC($sp)
/* 0148 */ swc1   $f20, 0x3E0($sp)
/* 014C */ swc1   $f0, 0x3F0($sp)
/* 0150 */ sw     $zero, 0x3F4($sp)
/* 0154 */ sb     $t5, 0x411($sp)
/* 0158 */ sb     $zero, 0x412($sp)
/* 015C */ sb     $zero, 0x413($sp)
/* 0160 */ addu   $v0, $a0, $t9
/* 0164 */ sh     $t7, 0x3FE($sp)
/* 0168 */ sh     $t6, 0x400($sp)
/* 016C */ sh     $t8, 0x402($sp)
/* 0170 */ lh     $t4, 0x6($v1)
/* 0174 */ lh     $t2, 0x2($v1)
/* 0178 */ lh     $t3, 0x4($v1)
/* 017C */ lh     $t1, 0x0($v1)
/* 0180 */ sh     $t4, 0x4C($v0)
/* 0184 */ sh     $t2, 0x48($v0)
/* 0188 */ sh     $t3, 0x4A($v0)
/* 018C */ sh     $t1, 0x46($v0)
/* 0190 */ lw     $t9, GOT_func_800155C4($gp)
/* 0194 */ sw     $a2, 0x98($sp)
/* 0198 */ lh     $a1, 0x7A($sp)
/* 019C */ jalr   $t9
/* 01A0 */ lh     $a0, 0x78($sp)
/* 01A4 */ addiu  $at, $zero, 0xC
/* 01A8 */ lw     $gp, 0x60($sp)
/* 01AC */ bne    $s4, $at, .L1D4
/* 01B0 */ or     $s1, $v0, $zero
/* 01B4 */ lw     $t9, GOT_func_800155C4($gp)
/* 01B8 */ addiu  $a0, $zero, 0x2
/* 01BC */ addiu  $a1, $zero, 0x6
/* 01C0 */ jalr   $t9
/* 01C4 */ nop
/* 01C8 */ lw     $gp, 0x60($sp)
/* 01CC */ b      .L210
/* 01D0 */ or     $s1, $v0, $zero
.L1D4:
/* 01D4 */ addiu  $at, $zero, 0xD
/* 01D8 */ bnel   $s4, $at, .L204
/* 01DC */ addiu  $at, $zero, 0x11
/* 01E0 */ lw     $t9, GOT_func_800155C4($gp)
/* 01E4 */ addiu  $a0, $zero, 0x2
/* 01E8 */ addiu  $a1, $zero, 0x6
/* 01EC */ jalr   $t9
/* 01F0 */ nop
/* 01F4 */ lw     $gp, 0x60($sp)
/* 01F8 */ b      .L210
/* 01FC */ or     $s1, $v0, $zero
/* 0200 */ addiu  $at, $zero, 0x11
.L204:
/* 0204 */ bne    $s4, $at, .L210
/* 0208 */ nop
/* 020C */ addiu  $s1, $zero, 0x5
.L210:
/* 0210 */ beqz   $s1, .L9B0
/* 0214 */ lui    $at, 0x3E80
/* 0218 */ mtc1   $at, $f24
/* 021C */ lw     $at, GOT_ro($gp)
/* 0220 */ lw     $s2, GOT_data($gp)
/* 0224 */ addiu  $s6, $zero, 0x1
/* 0228 */ addiu  $s5, $sp, 0xE8
/* 022C */ addiu  $s3, $sp, 0x80
/* 0230 */ lwc1   $f22, %lo(ro_28)($at)
/* 0234 */ addiu  $s2, $s2, %lo(data_4C)
.L238:
/* 0238 */ lw     $t5, 0x98($sp)
/* 023C */ lw     $t9, GOT_func_800155C4($gp)
/* 0240 */ or     $a0, $zero, $zero
/* 0244 */ lbu    $a1, 0x73($t5)
/* 0248 */ jalr   $t9
/* 024C */ addiu  $a1, $a1, -0x1
/* 0250 */ lw     $t7, 0x98($sp)
/* 0254 */ sll    $t8, $v0, 3
/* 0258 */ lw     $gp, 0x60($sp)
/* 025C */ lw     $t6, 0x0($t7)
/* 0260 */ addiu  $t1, $zero, 0x1
/* 0264 */ lw     $t2, GOT_data($gp)
/* 0268 */ addu   $t9, $t6, $t8
/* 026C */ lw     $t0, 0x0($t9)
/* 0270 */ addiu  $t3, $zero, 0x8
/* 0274 */ addiu  $at, $zero, 0xC
/* 0278 */ addiu  $t2, $t2, %lo(data_40)
/* 027C */ sb     $zero, 0xCE($sp)
/* 0280 */ sh     $t1, 0xCC($sp)
/* 0284 */ sw     $t2, 0xC8($sp)
/* 0288 */ sw     $t3, 0xB8($sp)
/* 028C */ swc1   $f20, 0xBC($sp)
/* 0290 */ swc1   $f20, 0xC0($sp)
/* 0294 */ swc1   $f20, 0xC4($sp)
/* 0298 */ beq    $s4, $at, .L2AC
/* 029C */ sw     $t0, 0x9C($sp)
/* 02A0 */ addiu  $at, $zero, 0x5
/* 02A4 */ bnel   $s4, $at, .L33C
/* 02A8 */ addiu  $at, $zero, 0xD
.L2AC:
/* 02AC */ lw     $t9, GOT_func_800155C4($gp)
/* 02B0 */ addiu  $t4, $zero, 0x4
/* 02B4 */ addiu  $t5, $zero, 0x2
/* 02B8 */ sb     $zero, 0xE6($sp)
/* 02BC */ sh     $t4, 0xE4($sp)
/* 02C0 */ sw     $s2, 0xE0($sp)
/* 02C4 */ sw     $t5, 0xD0($sp)
/* 02C8 */ addiu  $a0, $zero, 0x1
/* 02CC */ jalr   $t9
/* 02D0 */ addiu  $a1, $zero, 0x6
/* 02D4 */ mtc1   $v0, $f4
/* 02D8 */ lw     $gp, 0x60($sp)
/* 02DC */ addiu  $a0, $zero, 0x1
/* 02E0 */ cvt.s.w $f6, $f4
/* 02E4 */ lw     $t9, GOT_func_800155C4($gp)
/* 02E8 */ addiu  $a1, $zero, 0x6
/* 02EC */ mul.s  $f8, $f6, $f22
/* 02F0 */ jalr   $t9
/* 02F4 */ swc1   $f8, 0xD4($sp)
/* 02F8 */ mtc1   $v0, $f10
/* 02FC */ lw     $gp, 0x60($sp)
/* 0300 */ addiu  $a0, $zero, 0x1
/* 0304 */ cvt.s.w $f16, $f10
/* 0308 */ lw     $t9, GOT_func_800155C4($gp)
/* 030C */ addiu  $a1, $zero, 0x6
/* 0310 */ mul.s  $f18, $f16, $f22
/* 0314 */ jalr   $t9
/* 0318 */ swc1   $f18, 0xD8($sp)
/* 031C */ mtc1   $v0, $f4
/* 0320 */ lw     $gp, 0x60($sp)
/* 0324 */ or     $s0, $s5, $zero
/* 0328 */ cvt.s.w $f6, $f4
/* 032C */ mul.s  $f8, $f6, $f22
/* 0330 */ b      .L660
/* 0334 */ swc1   $f8, 0xDC($sp)
/* 0338 */ addiu  $at, $zero, 0xD
.L33C:
/* 033C */ bne    $s4, $at, .L3CC
/* 0340 */ addiu  $t7, $zero, 0x4
/* 0344 */ lw     $t9, GOT_func_800155C4($gp)
/* 0348 */ addiu  $t6, $zero, 0x2
/* 034C */ sb     $zero, 0xE6($sp)
/* 0350 */ sh     $t7, 0xE4($sp)
/* 0354 */ sw     $s2, 0xE0($sp)
/* 0358 */ sw     $t6, 0xD0($sp)
/* 035C */ addiu  $a0, $zero, 0x1
/* 0360 */ jalr   $t9
/* 0364 */ addiu  $a1, $zero, 0x6
/* 0368 */ mtc1   $v0, $f10
/* 036C */ lw     $gp, 0x60($sp)
/* 0370 */ addiu  $a0, $zero, 0x1
/* 0374 */ cvt.s.w $f16, $f10
/* 0378 */ lw     $t9, GOT_func_800155C4($gp)
/* 037C */ addiu  $a1, $zero, 0x6
/* 0380 */ mul.s  $f18, $f16, $f22
/* 0384 */ jalr   $t9
/* 0388 */ swc1   $f18, 0xD4($sp)
/* 038C */ mtc1   $v0, $f4
/* 0390 */ lw     $gp, 0x60($sp)
/* 0394 */ addiu  $a0, $zero, 0x1
/* 0398 */ cvt.s.w $f6, $f4
/* 039C */ lw     $t9, GOT_func_800155C4($gp)
/* 03A0 */ addiu  $a1, $zero, 0x6
/* 03A4 */ mul.s  $f8, $f6, $f22
/* 03A8 */ jalr   $t9
/* 03AC */ swc1   $f8, 0xD8($sp)
/* 03B0 */ mtc1   $v0, $f10
/* 03B4 */ lw     $gp, 0x60($sp)
/* 03B8 */ or     $s0, $s5, $zero
/* 03BC */ cvt.s.w $f16, $f10
/* 03C0 */ mul.s  $f18, $f16, $f22
/* 03C4 */ b      .L660
/* 03C8 */ swc1   $f18, 0xDC($sp)
.L3CC:
/* 03CC */ addiu  $at, $zero, 0x14
/* 03D0 */ bne    $s4, $at, .L460
/* 03D4 */ addiu  $t8, $zero, 0x4
/* 03D8 */ addiu  $t9, $zero, 0x2
/* 03DC */ sw     $t9, 0xD0($sp)
/* 03E0 */ lw     $t9, GOT_func_800155C4($gp)
/* 03E4 */ sb     $zero, 0xE6($sp)
/* 03E8 */ sh     $t8, 0xE4($sp)
/* 03EC */ sw     $s2, 0xE0($sp)
/* 03F0 */ addiu  $a0, $zero, 0x3
/* 03F4 */ jalr   $t9
/* 03F8 */ addiu  $a1, $zero, 0x6
/* 03FC */ mtc1   $v0, $f4
/* 0400 */ lw     $gp, 0x60($sp)
/* 0404 */ addiu  $a0, $zero, 0x3
/* 0408 */ cvt.s.w $f6, $f4
/* 040C */ lw     $t9, GOT_func_800155C4($gp)
/* 0410 */ addiu  $a1, $zero, 0x6
/* 0414 */ mul.s  $f8, $f6, $f24
/* 0418 */ jalr   $t9
/* 041C */ swc1   $f8, 0xD4($sp)
/* 0420 */ mtc1   $v0, $f10
/* 0424 */ lw     $gp, 0x60($sp)
/* 0428 */ addiu  $a0, $zero, 0x3
/* 042C */ cvt.s.w $f16, $f10
/* 0430 */ lw     $t9, GOT_func_800155C4($gp)
/* 0434 */ addiu  $a1, $zero, 0x6
/* 0438 */ mul.s  $f18, $f16, $f24
/* 043C */ jalr   $t9
/* 0440 */ swc1   $f18, 0xD8($sp)
/* 0444 */ mtc1   $v0, $f4
/* 0448 */ lw     $gp, 0x60($sp)
/* 044C */ or     $s0, $s5, $zero
/* 0450 */ cvt.s.w $f6, $f4
/* 0454 */ mul.s  $f8, $f6, $f24
/* 0458 */ b      .L660
/* 045C */ swc1   $f8, 0xDC($sp)
.L460:
/* 0460 */ addiu  $at, $zero, 0x11
/* 0464 */ bne    $s4, $at, .L4F4
/* 0468 */ addiu  $t0, $zero, 0x4
/* 046C */ lw     $t9, GOT_func_800155C4($gp)
/* 0470 */ addiu  $t1, $zero, 0x2
/* 0474 */ sb     $zero, 0xE6($sp)
/* 0478 */ sh     $t0, 0xE4($sp)
/* 047C */ sw     $s2, 0xE0($sp)
/* 0480 */ sw     $t1, 0xD0($sp)
/* 0484 */ addiu  $a0, $zero, 0x3
/* 0488 */ jalr   $t9
/* 048C */ addiu  $a1, $zero, 0x6
/* 0490 */ mtc1   $v0, $f10
/* 0494 */ lw     $gp, 0x60($sp)
/* 0498 */ addiu  $a0, $zero, 0x3
/* 049C */ cvt.s.w $f16, $f10
/* 04A0 */ lw     $t9, GOT_func_800155C4($gp)
/* 04A4 */ addiu  $a1, $zero, 0x6
/* 04A8 */ mul.s  $f18, $f16, $f24
/* 04AC */ jalr   $t9
/* 04B0 */ swc1   $f18, 0xD4($sp)
/* 04B4 */ mtc1   $v0, $f4
/* 04B8 */ lw     $gp, 0x60($sp)
/* 04BC */ addiu  $a0, $zero, 0x3
/* 04C0 */ cvt.s.w $f6, $f4
/* 04C4 */ lw     $t9, GOT_func_800155C4($gp)
/* 04C8 */ addiu  $a1, $zero, 0x6
/* 04CC */ mul.s  $f8, $f6, $f24
/* 04D0 */ jalr   $t9
/* 04D4 */ swc1   $f8, 0xD8($sp)
/* 04D8 */ mtc1   $v0, $f10
/* 04DC */ lw     $gp, 0x60($sp)
/* 04E0 */ or     $s0, $s5, $zero
/* 04E4 */ cvt.s.w $f16, $f10
/* 04E8 */ mul.s  $f18, $f16, $f24
/* 04EC */ b      .L660
/* 04F0 */ swc1   $f18, 0xDC($sp)
.L4F4:
/* 04F4 */ addiu  $at, $zero, 0x10
/* 04F8 */ bne    $s4, $at, .L5DC
/* 04FC */ addiu  $t7, $zero, 0x4
/* 0500 */ lui    $at, 0x437F
/* 0504 */ mtc1   $at, $f0
/* 0508 */ addiu  $t2, $zero, 0x4
/* 050C */ addiu  $t3, $zero, 0x8
/* 0510 */ sb     $zero, 0xE6($sp)
/* 0514 */ sh     $t2, 0xE4($sp)
/* 0518 */ sw     $s2, 0xE0($sp)
/* 051C */ sw     $t3, 0xD0($sp)
/* 0520 */ swc1   $f20, 0xD8($sp)
/* 0524 */ swc1   $f0, 0xD4($sp)
/* 0528 */ swc1   $f0, 0xDC($sp)
/* 052C */ addiu  $t4, $zero, 0x4
/* 0530 */ addiu  $t5, $zero, 0x2
/* 0534 */ sb     $zero, 0x16($s5)
/* 0538 */ sh     $t4, 0x14($s5)
/* 053C */ sw     $s2, 0x10($s5)
/* 0540 */ sw     $t5, 0x0($s5)
/* 0544 */ lw     $t9, GOT_func_800155C4($gp)
/* 0548 */ or     $s0, $s5, $zero
/* 054C */ addiu  $a0, $zero, 0x3
/* 0550 */ jalr   $t9
/* 0554 */ addiu  $a1, $zero, 0x6
/* 0558 */ mtc1   $v0, $f4
/* 055C */ lui    $at, 0x4020
/* 0560 */ mtc1   $at, $f8
/* 0564 */ cvt.s.w $f6, $f4
/* 0568 */ lw     $gp, 0x60($sp)
/* 056C */ addiu  $a0, $zero, 0x3
/* 0570 */ addiu  $a1, $zero, 0x6
/* 0574 */ mul.s  $f10, $f6, $f8
/* 0578 */ swc1   $f10, 0x4($s0)
/* 057C */ lw     $t9, GOT_func_800155C4($gp)
/* 0580 */ jalr   $t9
/* 0584 */ nop
/* 0588 */ mtc1   $v0, $f16
/* 058C */ lui    $at, 0x4020
/* 0590 */ mtc1   $at, $f4
/* 0594 */ cvt.s.w $f18, $f16
/* 0598 */ lw     $gp, 0x60($sp)
/* 059C */ addiu  $a0, $zero, 0x3
/* 05A0 */ addiu  $a1, $zero, 0x6
/* 05A4 */ mul.s  $f6, $f18, $f4
/* 05A8 */ swc1   $f6, 0x8($s0)
/* 05AC */ lw     $t9, GOT_func_800155C4($gp)
/* 05B0 */ jalr   $t9
/* 05B4 */ nop
/* 05B8 */ mtc1   $v0, $f8
/* 05BC */ lui    $at, 0x4020
/* 05C0 */ mtc1   $at, $f16
/* 05C4 */ cvt.s.w $f10, $f8
/* 05C8 */ lw     $gp, 0x60($sp)
/* 05CC */ addiu  $s0, $s0, 0x18
/* 05D0 */ mul.s  $f18, $f10, $f16
/* 05D4 */ b      .L660
/* 05D8 */ swc1   $f18, -0xC($s0)
.L5DC:
/* 05DC */ lw     $t9, GOT_func_800155C4($gp)
/* 05E0 */ addiu  $t6, $zero, 0x2
/* 05E4 */ sb     $zero, 0xE6($sp)
/* 05E8 */ sh     $t7, 0xE4($sp)
/* 05EC */ sw     $s2, 0xE0($sp)
/* 05F0 */ sw     $t6, 0xD0($sp)
/* 05F4 */ addiu  $a0, $zero, 0x1
/* 05F8 */ jalr   $t9
/* 05FC */ addiu  $a1, $zero, 0x6
/* 0600 */ mtc1   $v0, $f4
/* 0604 */ lw     $gp, 0x60($sp)
/* 0608 */ addiu  $a0, $zero, 0x1
/* 060C */ cvt.s.w $f6, $f4
/* 0610 */ lw     $t9, GOT_func_800155C4($gp)
/* 0614 */ addiu  $a1, $zero, 0x6
/* 0618 */ mul.s  $f8, $f6, $f22
/* 061C */ jalr   $t9
/* 0620 */ swc1   $f8, 0xD4($sp)
/* 0624 */ mtc1   $v0, $f10
/* 0628 */ lw     $gp, 0x60($sp)
/* 062C */ addiu  $a0, $zero, 0x1
/* 0630 */ cvt.s.w $f16, $f10
/* 0634 */ lw     $t9, GOT_func_800155C4($gp)
/* 0638 */ addiu  $a1, $zero, 0x6
/* 063C */ mul.s  $f18, $f16, $f22
/* 0640 */ jalr   $t9
/* 0644 */ swc1   $f18, 0xD8($sp)
/* 0648 */ mtc1   $v0, $f4
/* 064C */ lw     $gp, 0x60($sp)
/* 0650 */ or     $s0, $s5, $zero
/* 0654 */ cvt.s.w $f6, $f4
/* 0658 */ mul.s  $f8, $f6, $f22
/* 065C */ swc1   $f8, 0xDC($sp)
.L660:
/* 0660 */ lw     $at, GOT_ro($gp)
/* 0664 */ lui    $t8, 0x8000
/* 0668 */ sb     $s6, 0x16($s0)
/* 066C */ sh     $zero, 0x14($s0)
/* 0670 */ sw     $zero, 0x10($s0)
/* 0674 */ sw     $t8, 0x0($s0)
/* 0678 */ swc1   $f20, 0x4($s0)
/* 067C */ lwc1   $f10, %lo(ro_2C)($at)
/* 0680 */ addiu  $t9, $zero, 0x100
/* 0684 */ swc1   $f20, 0xC($s0)
/* 0688 */ sb     $s6, 0x2E($s0)
/* 068C */ sh     $zero, 0x2C($s0)
/* 0690 */ sw     $zero, 0x28($s0)
/* 0694 */ sw     $t9, 0x18($s0)
/* 0698 */ swc1   $f20, 0x1C($s0)
/* 069C */ swc1   $f10, 0x8($s0)
/* 06A0 */ lw     $t9, GOT_func_800155C4($gp)
/* 06A4 */ addiu  $s0, $s0, 0x18
/* 06A8 */ addiu  $a0, $zero, -0xA
/* 06AC */ jalr   $t9
/* 06B0 */ addiu  $a1, $zero, 0xA
/* 06B4 */ mtc1   $v0, $f16
/* 06B8 */ lui    $at, 0x4396
/* 06BC */ mtc1   $at, $f4
/* 06C0 */ cvt.s.w $f18, $f16
/* 06C4 */ lw     $gp, 0x60($sp)
/* 06C8 */ addiu  $a0, $zero, -0xA
/* 06CC */ addiu  $a1, $zero, 0xA
/* 06D0 */ mul.s  $f6, $f18, $f4
/* 06D4 */ swc1   $f6, 0x8($s0)
/* 06D8 */ lw     $t9, GOT_func_800155C4($gp)
/* 06DC */ jalr   $t9
/* 06E0 */ nop
/* 06E4 */ mtc1   $v0, $f8
/* 06E8 */ lui    $at, 0x4396
/* 06EC */ mtc1   $at, $f16
/* 06F0 */ cvt.s.w $f10, $f8
/* 06F4 */ lw     $gp, 0x60($sp)
/* 06F8 */ addiu  $at, $zero, 0x10
/* 06FC */ addiu  $s0, $s0, 0x18
/* 0700 */ lui    $t0, 0x40
/* 0704 */ mul.s  $f18, $f10, $f16
/* 0708 */ bne    $s4, $at, .L7B0
/* 070C */ swc1   $f18, -0xC($s0)
/* 0710 */ sb     $s6, 0x16($s0)
/* 0714 */ sh     $zero, 0x14($s0)
/* 0718 */ sw     $zero, 0x10($s0)
/* 071C */ sw     $t0, 0x0($s0)
/* 0720 */ swc1   $f20, 0x4($s0)
/* 0724 */ swc1   $f20, 0x8($s0)
/* 0728 */ lw     $t9, GOT_func_800155C4($gp)
/* 072C */ or     $a0, $zero, $zero
/* 0730 */ addiu  $a1, $zero, 0x12C
/* 0734 */ jalr   $t9
/* 0738 */ nop
/* 073C */ mtc1   $v0, $f4
/* 0740 */ lui    $at, 0x4396
/* 0744 */ mtc1   $at, $f8
/* 0748 */ cvt.s.w $f6, $f4
/* 074C */ lw     $gp, 0x60($sp)
/* 0750 */ addiu  $a0, $zero, -0x7FFF
/* 0754 */ addiu  $a1, $zero, -0xFA0
/* 0758 */ add.s  $f10, $f6, $f8
/* 075C */ swc1   $f10, 0xC($s0)
/* 0760 */ lw     $t9, GOT_func_800155C4($gp)
/* 0764 */ jalr   $t9
/* 0768 */ nop
/* 076C */ lw     $gp, 0x60($sp)
/* 0770 */ sh     $v0, 0x82($sp)
/* 0774 */ or     $a0, $zero, $zero
/* 0778 */ lw     $t9, GOT_func_800155C4($gp)
/* 077C */ ori    $a1, $zero, 0xFFFF
/* 0780 */ jalr   $t9
/* 0784 */ nop
/* 0788 */ lw     $gp, 0x60($sp)
/* 078C */ sh     $v0, 0x80($sp)
/* 0790 */ or     $a0, $s3, $zero
/* 0794 */ lw     $t9, GOT_func_80015DAC($gp)
/* 0798 */ addiu  $a1, $s0, 0x4
/* 079C */ jalr   $t9
/* 07A0 */ nop
/* 07A4 */ lw     $gp, 0x60($sp)
/* 07A8 */ b      .L8FC
/* 07AC */ addiu  $s0, $s0, 0x18
.L7B0:
/* 07B0 */ addiu  $at, $zero, 0x11
/* 07B4 */ bne    $s4, $at, .L860
/* 07B8 */ lui    $t2, 0x40
/* 07BC */ lui    $t1, 0x40
/* 07C0 */ sb     $s6, 0x16($s0)
/* 07C4 */ sh     $zero, 0x14($s0)
/* 07C8 */ sw     $zero, 0x10($s0)
/* 07CC */ sw     $t1, 0x0($s0)
/* 07D0 */ swc1   $f20, 0x4($s0)
/* 07D4 */ swc1   $f20, 0x8($s0)
/* 07D8 */ lw     $t9, GOT_func_800155C4($gp)
/* 07DC */ or     $a0, $zero, $zero
/* 07E0 */ addiu  $a1, $zero, 0x12C
/* 07E4 */ jalr   $t9
/* 07E8 */ nop
/* 07EC */ mtc1   $v0, $f16
/* 07F0 */ lui    $at, 0x4396
/* 07F4 */ mtc1   $at, $f4
/* 07F8 */ cvt.s.w $f18, $f16
/* 07FC */ lw     $gp, 0x60($sp)
/* 0800 */ addiu  $a0, $zero, -0x7FFF
/* 0804 */ addiu  $a1, $zero, -0xFA0
/* 0808 */ add.s  $f6, $f18, $f4
/* 080C */ swc1   $f6, 0xC($s0)
/* 0810 */ lw     $t9, GOT_func_800155C4($gp)
/* 0814 */ jalr   $t9
/* 0818 */ nop
/* 081C */ lw     $gp, 0x60($sp)
/* 0820 */ sh     $v0, 0x82($sp)
/* 0824 */ or     $a0, $zero, $zero
/* 0828 */ lw     $t9, GOT_func_800155C4($gp)
/* 082C */ ori    $a1, $zero, 0xFFFF
/* 0830 */ jalr   $t9
/* 0834 */ nop
/* 0838 */ lw     $gp, 0x60($sp)
/* 083C */ sh     $v0, 0x80($sp)
/* 0840 */ or     $a0, $s3, $zero
/* 0844 */ lw     $t9, GOT_func_80015DAC($gp)
/* 0848 */ addiu  $a1, $s0, 0x4
/* 084C */ jalr   $t9
/* 0850 */ nop
/* 0854 */ lw     $gp, 0x60($sp)
/* 0858 */ b      .L8FC
/* 085C */ addiu  $s0, $s0, 0x18
.L860:
/* 0860 */ sb     $s6, 0x16($s0)
/* 0864 */ sh     $zero, 0x14($s0)
/* 0868 */ sw     $zero, 0x10($s0)
/* 086C */ sw     $t2, 0x0($s0)
/* 0870 */ swc1   $f20, 0x4($s0)
/* 0874 */ swc1   $f20, 0x8($s0)
/* 0878 */ lw     $t9, GOT_func_800155C4($gp)
/* 087C */ or     $a0, $zero, $zero
/* 0880 */ addiu  $a1, $zero, 0x64
/* 0884 */ jalr   $t9
/* 0888 */ nop
/* 088C */ mtc1   $v0, $f8
/* 0890 */ lui    $at, 0x42C8
/* 0894 */ mtc1   $at, $f16
/* 0898 */ cvt.s.w $f10, $f8
/* 089C */ lw     $gp, 0x60($sp)
/* 08A0 */ addiu  $a0, $zero, -0x7FFF
/* 08A4 */ addiu  $a1, $zero, -0xFA0
/* 08A8 */ add.s  $f18, $f10, $f16
/* 08AC */ swc1   $f18, 0xC($s0)
/* 08B0 */ lw     $t9, GOT_func_800155C4($gp)
/* 08B4 */ jalr   $t9
/* 08B8 */ nop
/* 08BC */ lw     $gp, 0x60($sp)
/* 08C0 */ sh     $v0, 0x82($sp)
/* 08C4 */ or     $a0, $zero, $zero
/* 08C8 */ lw     $t9, GOT_func_800155C4($gp)
/* 08CC */ ori    $a1, $zero, 0xFFFF
/* 08D0 */ jalr   $t9
/* 08D4 */ nop
/* 08D8 */ lw     $gp, 0x60($sp)
/* 08DC */ sh     $v0, 0x80($sp)
/* 08E0 */ or     $a0, $s3, $zero
/* 08E4 */ lw     $t9, GOT_func_80015DAC($gp)
/* 08E8 */ addiu  $a1, $s0, 0x4
/* 08EC */ jalr   $t9
/* 08F0 */ nop
/* 08F4 */ lw     $gp, 0x60($sp)
/* 08F8 */ addiu  $s0, $s0, 0x18
.L8FC:
/* 08FC */ addiu  $v1, $sp, 0xB8
/* 0900 */ addiu  $s0, $s0, 0x18
/* 0904 */ subu   $t3, $s0, $v1
/* 0908 */ addiu  $at, $zero, 0x18
/* 090C */ div    $zero, $t3, $at
/* 0910 */ addiu  $v0, $zero, 0x4
/* 0914 */ sb     $s6, -0x2($s0)
/* 0918 */ sh     $v0, -0x4($s0)
/* 091C */ sw     $s2, -0x8($s0)
/* 0920 */ sw     $v0, -0x18($s0)
/* 0924 */ swc1   $f20, -0x14($s0)
/* 0928 */ swc1   $f20, -0x10($s0)
/* 092C */ swc1   $f20, -0xC($s0)
/* 0930 */ lw     $t2, GOT_D_8008C9B8($gp)
/* 0934 */ lw     $t6, 0x424($sp)
/* 0938 */ lw     $t0, GOT_data($gp)
/* 093C */ lw     $t1, 0x9C($sp)
/* 0940 */ lui    $t5, 0x400
/* 0944 */ lw     $t2, 0x0($t2)
/* 0948 */ mflo   $t4
/* 094C */ sw     $t5, 0x40C($sp)
/* 0950 */ addiu  $t9, $zero, 0x4
/* 0954 */ or     $t8, $t5, $t6
/* 0958 */ addiu  $t0, $t0, %lo(data_28)
/* 095C */ sw     $v1, 0x3B8($sp)
/* 0960 */ sb     $t4, 0x415($sp)
/* 0964 */ sw     $t8, 0x40C($sp)
/* 0968 */ sw     $t0, 0x14($sp)
/* 096C */ sw     $t9, 0x10($sp)
/* 0970 */ sw     $zero, 0x18($sp)
/* 0974 */ sw     $t1, 0x1C($sp)
/* 0978 */ lw     $t3, 0x0($t2)
/* 097C */ lw     $a3, GOT_data($gp)
/* 0980 */ addiu  $a0, $sp, 0x3B8
/* 0984 */ lw     $t9, 0x8($t3)  # D_8008C9B8[1]
/* 0988 */ or     $a1, $zero, $zero
/* 098C */ addiu  $a2, $zero, 0x4
/* 0990 */ jalr   $t9
/* 0994 */ addiu  $a3, $a3, %lo(data_0)
/* 0998 */ sll    $v1, $v0, 16
/* 099C */ addiu  $s1, $s1, -0x1
/* 09A0 */ sra    $t4, $v1, 16
/* 09A4 */ bnez   $s1, .L238
/* 09A8 */ lw     $gp, 0x60($sp)
/* 09AC */ sh     $t4, 0xAE($sp)
.L9B0:
/* 09B0 */ lw     $t9, GOT_func_800155C4($gp)
/* 09B4 */ addiu  $s3, $sp, 0x80
/* 09B8 */ addiu  $a0, $zero, 0x2
/* 09BC */ jalr   $t9
/* 09C0 */ addiu  $a1, $zero, 0x6
/* 09C4 */ addiu  $at, $zero, 0x7
/* 09C8 */ lw     $gp, 0x60($sp)
/* 09CC */ bne    $s4, $at, .L9F0
/* 09D0 */ or     $s1, $v0, $zero
/* 09D4 */ lw     $t9, GOT_func_800155C4($gp)
/* 09D8 */ addiu  $a0, $zero, 0x4
/* 09DC */ addiu  $a1, $zero, 0x6
/* 09E0 */ jalr   $t9
/* 09E4 */ nop
/* 09E8 */ lw     $gp, 0x60($sp)
/* 09EC */ or     $s4, $v0, $zero
.L9F0:
/* 09F0 */ addiu  $at, $zero, 0xB
/* 09F4 */ bnel   $s4, $at, .LA1C
/* 09F8 */ addiu  $at, $zero, 0xC
/* 09FC */ lw     $t9, GOT_func_800155C4($gp)
/* 0A00 */ addiu  $a0, $zero, 0x8
/* 0A04 */ addiu  $a1, $zero, 0xA
/* 0A08 */ jalr   $t9
/* 0A0C */ nop
/* 0A10 */ lw     $gp, 0x60($sp)
/* 0A14 */ or     $s4, $v0, $zero
/* 0A18 */ addiu  $at, $zero, 0xC
.LA1C:
/* 0A1C */ bnel   $s4, $at, .LA44
/* 0A20 */ sltiu  $at, $s4, 0x15
/* 0A24 */ lw     $t9, GOT_func_800155C4($gp)
/* 0A28 */ addiu  $a0, $zero, 0x1
/* 0A2C */ addiu  $a1, $zero, 0x3
/* 0A30 */ jalr   $t9
/* 0A34 */ nop
/* 0A38 */ lw     $gp, 0x60($sp)
/* 0A3C */ or     $s1, $v0, $zero
/* 0A40 */ sltiu  $at, $s4, 0x15
.LA44:
/* 0A44 */ beql   $at, $zero, .L11EC
/* 0A48 */ addiu  $t4, $zero, 0x2A
/* 0A4C */ lw     $at, GOT_ro($gp)
/* 0A50 */ sll    $t5, $s4, 2
/* 0A54 */ addu   $at, $at, $t5
/* 0A58 */ lw     $t5, %lo(jtbl_30)($at)
/* 0A5C */ addu   $t5, $t5, $gp
/* 0A60 */ jr     $t5
/* 0A64 */ nop
.LA68:
/* 0A68 */ addiu  $t7, $zero, 0x2A
/* 0A6C */ beqz   $s1, .L1234
/* 0A70 */ sh     $t7, 0x84($sp)
/* 0A74 */ lw     $s0, GOT_D_8008C9C4($gp)
.LA78:
/* 0A78 */ lw     $t8, 0x0($s0)
/* 0A7C */ addiu  $t6, $zero, -0x1
/* 0A80 */ sw     $t6, 0x10($sp)
/* 0A84 */ sw     $zero, 0x14($sp)
/* 0A88 */ lw     $t0, 0x0($t8)
/* 0A8C */ or     $a0, $s7, $zero
/* 0A90 */ addiu  $a1, $zero, 0x5
/* 0A94 */ lw     $t9, 0x8($t0)  # D_8008C9C4[1]
/* 0A98 */ or     $a2, $s3, $zero
/* 0A9C */ addiu  $a3, $zero, 0x1
/* 0AA0 */ jalr   $t9
/* 0AA4 */ nop
/* 0AA8 */ addiu  $s1, $s1, -0x1
/* 0AAC */ bnez   $s1, .LA78
/* 0AB0 */ lw     $gp, 0x60($sp)
/* 0AB4 */ b      .L1238
/* 0AB8 */ lh     $v0, 0xAE($sp)
.LABC:
/* 0ABC */ lw     $s0, GOT_D_8008C9C4($gp)
/* 0AC0 */ addiu  $t1, $zero, 0x2B
/* 0AC4 */ addiu  $t2, $zero, -0x1
/* 0AC8 */ lw     $t3, 0x0($s0)
/* 0ACC */ sh     $t1, 0x84($sp)
/* 0AD0 */ sw     $t2, 0x10($sp)
/* 0AD4 */ sw     $zero, 0x14($sp)
/* 0AD8 */ lw     $t4, 0x0($t3)
/* 0ADC */ or     $a0, $s7, $zero
/* 0AE0 */ addiu  $a1, $zero, 0x5
/* 0AE4 */ lw     $t9, 0x8($t4)  # D_8008C9C4[1]
/* 0AE8 */ or     $a2, $s3, $zero
/* 0AEC */ addiu  $a3, $zero, 0x1
/* 0AF0 */ jalr   $t9
/* 0AF4 */ nop
/* 0AF8 */ b      .L1234
/* 0AFC */ lw     $gp, 0x60($sp)
.LB00:
/* 0B00 */ addiu  $t5, $zero, 0x184
/* 0B04 */ beqz   $s1, .L1234
/* 0B08 */ sh     $t5, 0x84($sp)
/* 0B0C */ lw     $s0, GOT_D_8008C9C4($gp)
.LB10:
/* 0B10 */ lw     $t6, 0x0($s0)
/* 0B14 */ addiu  $t7, $zero, -0x1
/* 0B18 */ sw     $t7, 0x10($sp)
/* 0B1C */ sw     $zero, 0x14($sp)
/* 0B20 */ lw     $t8, 0x0($t6)
/* 0B24 */ or     $a0, $s7, $zero
/* 0B28 */ addiu  $a1, $zero, 0x5
/* 0B2C */ lw     $t9, 0x8($t8)  # D_8008C9C4[1]
/* 0B30 */ or     $a2, $s3, $zero
/* 0B34 */ addiu  $a3, $zero, 0x1
/* 0B38 */ jalr   $t9
/* 0B3C */ nop
/* 0B40 */ addiu  $s1, $s1, -0x1
/* 0B44 */ bnez   $s1, .LB10
/* 0B48 */ lw     $gp, 0x60($sp)
/* 0B4C */ b      .L1238
/* 0B50 */ lh     $v0, 0xAE($sp)
.LB54:
/* 0B54 */ addiu  $t0, $zero, 0x1A1
/* 0B58 */ beqz   $s1, .L1234
/* 0B5C */ sh     $t0, 0x84($sp)
/* 0B60 */ lw     $s0, GOT_D_8008C9C4($gp)
.LB64:
/* 0B64 */ lw     $t2, 0x0($s0)
/* 0B68 */ addiu  $t1, $zero, -0x1
/* 0B6C */ sw     $t1, 0x10($sp)
/* 0B70 */ sw     $zero, 0x14($sp)
/* 0B74 */ lw     $t3, 0x0($t2)
/* 0B78 */ or     $a0, $s7, $zero
/* 0B7C */ addiu  $a1, $zero, 0x5
/* 0B80 */ lw     $t9, 0x8($t3)  # D_8008C9C4[1]
/* 0B84 */ or     $a2, $s3, $zero
/* 0B88 */ addiu  $a3, $zero, 0x1
/* 0B8C */ jalr   $t9
/* 0B90 */ nop
/* 0B94 */ addiu  $s1, $s1, -0x1
/* 0B98 */ bnez   $s1, .LB64
/* 0B9C */ lw     $gp, 0x60($sp)
/* 0BA0 */ b      .L1238
/* 0BA4 */ lh     $v0, 0xAE($sp)
.LBA8:
/* 0BA8 */ addiu  $t4, $zero, 0x60
/* 0BAC */ beqz   $s1, .LBF4
/* 0BB0 */ sh     $t4, 0x84($sp)
/* 0BB4 */ lw     $s0, GOT_D_8008C9C4($gp)
.LBB8:
/* 0BB8 */ lw     $t7, 0x0($s0)
/* 0BBC */ addiu  $t5, $zero, -0x1
/* 0BC0 */ sw     $t5, 0x10($sp)
/* 0BC4 */ sw     $zero, 0x14($sp)
/* 0BC8 */ lw     $t6, 0x0($t7)
/* 0BCC */ or     $a0, $s7, $zero
/* 0BD0 */ addiu  $a1, $zero, 0x5
/* 0BD4 */ lw     $t9, 0x8($t6)  # D_8008C9C4[1]
/* 0BD8 */ or     $a2, $s3, $zero
/* 0BDC */ addiu  $a3, $zero, 0x1
/* 0BE0 */ jalr   $t9
/* 0BE4 */ nop
/* 0BE8 */ addiu  $s1, $s1, -0x1
/* 0BEC */ bnez   $s1, .LBB8
/* 0BF0 */ lw     $gp, 0x60($sp)
.LBF4:
/* 0BF4 */ lw     $s0, GOT_D_8008C9C4($gp)
/* 0BF8 */ addiu  $t8, $zero, 0x159
/* 0BFC */ addiu  $t0, $zero, -0x1
/* 0C00 */ lw     $t1, 0x0($s0)
/* 0C04 */ sh     $t8, 0x84($sp)
/* 0C08 */ sw     $t0, 0x10($sp)
/* 0C0C */ sw     $zero, 0x14($sp)
/* 0C10 */ lw     $t2, 0x0($t1)
/* 0C14 */ or     $a0, $s7, $zero
/* 0C18 */ addiu  $a1, $zero, 0x3
/* 0C1C */ lw     $t9, 0x8($t2)  # D_8008C9C4[1]
/* 0C20 */ or     $a2, $s3, $zero
/* 0C24 */ addiu  $a3, $zero, 0x1
/* 0C28 */ jalr   $t9
/* 0C2C */ nop
/* 0C30 */ b      .L1234
/* 0C34 */ lw     $gp, 0x60($sp)
.LC38:
/* 0C38 */ addiu  $t3, $zero, 0x60
/* 0C3C */ beqz   $s1, .LC84
/* 0C40 */ sh     $t3, 0x84($sp)
/* 0C44 */ lw     $s0, GOT_D_8008C9C4($gp)
.LC48:
/* 0C48 */ lw     $t5, 0x0($s0)
/* 0C4C */ addiu  $t4, $zero, -0x1
/* 0C50 */ sw     $t4, 0x10($sp)
/* 0C54 */ sw     $zero, 0x14($sp)
/* 0C58 */ lw     $t7, 0x0($t5)
/* 0C5C */ or     $a0, $s7, $zero
/* 0C60 */ addiu  $a1, $zero, 0x5
/* 0C64 */ lw     $t9, 0x8($t7)  # D_8008C9C4[1]
/* 0C68 */ or     $a2, $s3, $zero
/* 0C6C */ addiu  $a3, $zero, 0x1
/* 0C70 */ jalr   $t9
/* 0C74 */ nop
/* 0C78 */ addiu  $s1, $s1, -0x1
/* 0C7C */ bnez   $s1, .LC48
/* 0C80 */ lw     $gp, 0x60($sp)
.LC84:
/* 0C84 */ lw     $s0, GOT_D_8008C9C4($gp)
/* 0C88 */ addiu  $t6, $zero, 0x91
/* 0C8C */ addiu  $t8, $zero, -0x1
/* 0C90 */ lw     $t0, 0x0($s0)
/* 0C94 */ sh     $t6, 0x84($sp)
/* 0C98 */ sw     $t8, 0x10($sp)
/* 0C9C */ sw     $zero, 0x14($sp)
/* 0CA0 */ lw     $t1, 0x0($t0)
/* 0CA4 */ or     $a0, $s7, $zero
/* 0CA8 */ addiu  $a1, $zero, 0x3
/* 0CAC */ lw     $t9, 0x8($t1)  # D_8008C9C4[1]
/* 0CB0 */ or     $a2, $s3, $zero
/* 0CB4 */ addiu  $a3, $zero, 0x1
/* 0CB8 */ jalr   $t9
/* 0CBC */ nop
/* 0CC0 */ b      .L1234
/* 0CC4 */ lw     $gp, 0x60($sp)
.LCC8:
/* 0CC8 */ addiu  $t2, $zero, 0x60
/* 0CCC */ beqz   $s1, .LD14
/* 0CD0 */ sh     $t2, 0x84($sp)
/* 0CD4 */ lw     $s0, GOT_D_8008C9C4($gp)
.LCD8:
/* 0CD8 */ lw     $t4, 0x0($s0)
/* 0CDC */ addiu  $t3, $zero, -0x1
/* 0CE0 */ sw     $t3, 0x10($sp)
/* 0CE4 */ sw     $zero, 0x14($sp)
/* 0CE8 */ lw     $t5, 0x0($t4)
/* 0CEC */ or     $a0, $s7, $zero
/* 0CF0 */ addiu  $a1, $zero, 0x5
/* 0CF4 */ lw     $t9, 0x8($t5)  # D_8008C9C4[1]
/* 0CF8 */ or     $a2, $s3, $zero
/* 0CFC */ addiu  $a3, $zero, 0x1
/* 0D00 */ jalr   $t9
/* 0D04 */ nop
/* 0D08 */ addiu  $s1, $s1, -0x1
/* 0D0C */ bnez   $s1, .LCD8
/* 0D10 */ lw     $gp, 0x60($sp)
.LD14:
/* 0D14 */ lw     $s0, GOT_D_8008C9C4($gp)
/* 0D18 */ addiu  $t7, $zero, 0x74
/* 0D1C */ addiu  $t6, $zero, -0x1
/* 0D20 */ lw     $t8, 0x0($s0)
/* 0D24 */ sh     $t7, 0x84($sp)
/* 0D28 */ sw     $t6, 0x10($sp)
/* 0D2C */ sw     $zero, 0x14($sp)
/* 0D30 */ lw     $t0, 0x0($t8)
/* 0D34 */ or     $a0, $s7, $zero
/* 0D38 */ addiu  $a1, $zero, 0x3
/* 0D3C */ lw     $t9, 0x8($t0)  # D_8008C9C4[1]
/* 0D40 */ or     $a2, $s3, $zero
/* 0D44 */ addiu  $a3, $zero, 0x1
/* 0D48 */ jalr   $t9
/* 0D4C */ nop
/* 0D50 */ b      .L1234
/* 0D54 */ lw     $gp, 0x60($sp)
.LD58:
/* 0D58 */ addiu  $t1, $zero, 0x60
/* 0D5C */ beqz   $s1, .LDA4
/* 0D60 */ sh     $t1, 0x84($sp)
/* 0D64 */ lw     $s0, GOT_D_8008C9C4($gp)
.LD68:
/* 0D68 */ lw     $t3, 0x0($s0)
/* 0D6C */ addiu  $t2, $zero, -0x1
/* 0D70 */ sw     $t2, 0x10($sp)
/* 0D74 */ sw     $zero, 0x14($sp)
/* 0D78 */ lw     $t4, 0x0($t3)
/* 0D7C */ or     $a0, $s7, $zero
/* 0D80 */ addiu  $a1, $zero, 0x5
/* 0D84 */ lw     $t9, 0x8($t4)  # D_8008C9C4[1]
/* 0D88 */ or     $a2, $s3, $zero
/* 0D8C */ addiu  $a3, $zero, 0x1
/* 0D90 */ jalr   $t9
/* 0D94 */ nop
/* 0D98 */ addiu  $s1, $s1, -0x1
/* 0D9C */ bnez   $s1, .LD68
/* 0DA0 */ lw     $gp, 0x60($sp)
.LDA4:
/* 0DA4 */ addiu  $t5, $zero, 0xDF
/* 0DA8 */ lw     $s0, GOT_D_8008C9C4($gp)
/* 0DAC */ addiu  $s1, $zero, 0x14
/* 0DB0 */ sh     $t5, 0x84($sp)
.LDB4:
/* 0DB4 */ lw     $t6, 0x0($s0)
/* 0DB8 */ addiu  $t7, $zero, -0x1
/* 0DBC */ sw     $t7, 0x10($sp)
/* 0DC0 */ sw     $zero, 0x14($sp)
/* 0DC4 */ lw     $t8, 0x0($t6)
/* 0DC8 */ or     $a0, $s7, $zero
/* 0DCC */ addiu  $a1, $zero, 0x7
/* 0DD0 */ lw     $t9, 0x8($t8)  # D_8008C9C4[1]
/* 0DD4 */ or     $a2, $s3, $zero
/* 0DD8 */ addiu  $a3, $zero, 0x1
/* 0DDC */ jalr   $t9
/* 0DE0 */ nop
/* 0DE4 */ addiu  $s1, $s1, -0x1
/* 0DE8 */ bnez   $s1, .LDB4
/* 0DEC */ lw     $gp, 0x60($sp)
/* 0DF0 */ lw     $t2, 0x0($s0)
/* 0DF4 */ addiu  $t0, $zero, 0x159
/* 0DF8 */ addiu  $t1, $zero, -0x1
/* 0DFC */ sh     $t0, 0x84($sp)
/* 0E00 */ sw     $t1, 0x10($sp)
/* 0E04 */ sw     $zero, 0x14($sp)
/* 0E08 */ lw     $t3, 0x0($t2)
/* 0E0C */ or     $a0, $s7, $zero
/* 0E10 */ addiu  $a1, $zero, 0x3
/* 0E14 */ lw     $t9, 0x8($t3)  # D_8008C9C4[1]
/* 0E18 */ or     $a2, $s3, $zero
/* 0E1C */ addiu  $a3, $zero, 0x1
/* 0E20 */ jalr   $t9
/* 0E24 */ nop
/* 0E28 */ b      .L1234
/* 0E2C */ lw     $gp, 0x60($sp)
.LE30:
/* 0E30 */ addiu  $t4, $zero, 0x60
/* 0E34 */ beqz   $s1, .LE7C
/* 0E38 */ sh     $t4, 0x84($sp)
/* 0E3C */ lw     $s0, GOT_D_8008C9C4($gp)
.LE40:
/* 0E40 */ lw     $t7, 0x0($s0)
/* 0E44 */ addiu  $t5, $zero, -0x1
/* 0E48 */ sw     $t5, 0x10($sp)
/* 0E4C */ sw     $zero, 0x14($sp)
/* 0E50 */ lw     $t6, 0x0($t7)
/* 0E54 */ or     $a0, $s7, $zero
/* 0E58 */ addiu  $a1, $zero, 0x5
/* 0E5C */ lw     $t9, 0x8($t6)  # D_8008C9C4[1]
/* 0E60 */ or     $a2, $s3, $zero
/* 0E64 */ addiu  $a3, $zero, 0x1
/* 0E68 */ jalr   $t9
/* 0E6C */ nop
/* 0E70 */ addiu  $s1, $s1, -0x1
/* 0E74 */ bnez   $s1, .LE40
/* 0E78 */ lw     $gp, 0x60($sp)
.LE7C:
/* 0E7C */ addiu  $t8, $zero, 0xDE
/* 0E80 */ lw     $s0, GOT_D_8008C9C4($gp)
/* 0E84 */ addiu  $s1, $zero, 0x14
/* 0E88 */ sh     $t8, 0x84($sp)
.LE8C:
/* 0E8C */ lw     $t1, 0x0($s0)
/* 0E90 */ addiu  $t0, $zero, -0x1
/* 0E94 */ sw     $t0, 0x10($sp)
/* 0E98 */ sw     $zero, 0x14($sp)
/* 0E9C */ lw     $t2, 0x0($t1)
/* 0EA0 */ or     $a0, $s7, $zero
/* 0EA4 */ addiu  $a1, $zero, 0x7
/* 0EA8 */ lw     $t9, 0x8($t2)  # D_8008C9C4[1]
/* 0EAC */ or     $a2, $s3, $zero
/* 0EB0 */ addiu  $a3, $zero, 0x1
/* 0EB4 */ jalr   $t9
/* 0EB8 */ nop
/* 0EBC */ addiu  $s1, $s1, -0x1
/* 0EC0 */ bnez   $s1, .LE8C
/* 0EC4 */ lw     $gp, 0x60($sp)
/* 0EC8 */ lw     $t5, 0x0($s0)
/* 0ECC */ addiu  $t3, $zero, 0x91
/* 0ED0 */ addiu  $t4, $zero, -0x1
/* 0ED4 */ sh     $t3, 0x84($sp)
/* 0ED8 */ sw     $t4, 0x10($sp)
/* 0EDC */ sw     $zero, 0x14($sp)
/* 0EE0 */ lw     $t7, 0x0($t5)
/* 0EE4 */ or     $a0, $s7, $zero
/* 0EE8 */ addiu  $a1, $zero, 0x3
/* 0EEC */ lw     $t9, 0x8($t7)  # D_8008C9C4[1]
/* 0EF0 */ or     $a2, $s3, $zero
/* 0EF4 */ addiu  $a3, $zero, 0x1
/* 0EF8 */ jalr   $t9
/* 0EFC */ nop
/* 0F00 */ b      .L1234
/* 0F04 */ lw     $gp, 0x60($sp)
.LF08:
/* 0F08 */ addiu  $t6, $zero, 0x60
/* 0F0C */ beqz   $s1, .LF54
/* 0F10 */ sh     $t6, 0x84($sp)
/* 0F14 */ lw     $s0, GOT_D_8008C9C4($gp)
.LF18:
/* 0F18 */ lw     $t0, 0x0($s0)
/* 0F1C */ addiu  $t8, $zero, -0x1
/* 0F20 */ sw     $t8, 0x10($sp)
/* 0F24 */ sw     $zero, 0x14($sp)
/* 0F28 */ lw     $t1, 0x0($t0)
/* 0F2C */ or     $a0, $s7, $zero
/* 0F30 */ addiu  $a1, $zero, 0x5
/* 0F34 */ lw     $t9, 0x8($t1)  # D_8008C9C4[1]
/* 0F38 */ or     $a2, $s3, $zero
/* 0F3C */ addiu  $a3, $zero, 0x1
/* 0F40 */ jalr   $t9
/* 0F44 */ nop
/* 0F48 */ addiu  $s1, $s1, -0x1
/* 0F4C */ bnez   $s1, .LF18
/* 0F50 */ lw     $gp, 0x60($sp)
.LF54:
/* 0F54 */ addiu  $t2, $zero, 0x160
/* 0F58 */ lw     $s0, GOT_D_8008C9C4($gp)
/* 0F5C */ addiu  $s1, $zero, 0x14
/* 0F60 */ sh     $t2, 0x84($sp)
.LF64:
/* 0F64 */ lw     $t4, 0x0($s0)
/* 0F68 */ addiu  $t3, $zero, -0x1
/* 0F6C */ sw     $t3, 0x10($sp)
/* 0F70 */ sw     $zero, 0x14($sp)
/* 0F74 */ lw     $t5, 0x0($t4)
/* 0F78 */ or     $a0, $s7, $zero
/* 0F7C */ addiu  $a1, $zero, 0x7
/* 0F80 */ lw     $t9, 0x8($t5)  # D_8008C9C4[1]
/* 0F84 */ or     $a2, $s3, $zero
/* 0F88 */ addiu  $a3, $zero, 0x1
/* 0F8C */ jalr   $t9
/* 0F90 */ nop
/* 0F94 */ addiu  $s1, $s1, -0x1
/* 0F98 */ bnez   $s1, .LF64
/* 0F9C */ lw     $gp, 0x60($sp)
/* 0FA0 */ lw     $t8, 0x0($s0)
/* 0FA4 */ addiu  $t7, $zero, 0x74
/* 0FA8 */ addiu  $t6, $zero, -0x1
/* 0FAC */ sh     $t7, 0x84($sp)
/* 0FB0 */ sw     $t6, 0x10($sp)
/* 0FB4 */ sw     $zero, 0x14($sp)
/* 0FB8 */ lw     $t0, 0x0($t8)
/* 0FBC */ or     $a0, $s7, $zero
/* 0FC0 */ addiu  $a1, $zero, 0x3
/* 0FC4 */ lw     $t9, 0x8($t0)  # D_8008C9C4[1]
/* 0FC8 */ or     $a2, $s3, $zero
/* 0FCC */ addiu  $a3, $zero, 0x1
/* 0FD0 */ jalr   $t9
/* 0FD4 */ nop
/* 0FD8 */ b      .L1234
/* 0FDC */ lw     $gp, 0x60($sp)
.LFE0:
/* 0FE0 */ lw     $s0, GOT_D_8008C9C4($gp)
/* 0FE4 */ addiu  $t1, $zero, 0x4C
/* 0FE8 */ addiu  $t2, $zero, -0x1
/* 0FEC */ lw     $t3, 0x0($s0)
/* 0FF0 */ sh     $t1, 0x84($sp)
/* 0FF4 */ sw     $t2, 0x10($sp)
/* 0FF8 */ sw     $zero, 0x14($sp)
/* 0FFC */ lw     $t4, 0x0($t3)
/* 1000 */ or     $a0, $s7, $zero
/* 1004 */ addiu  $a1, $zero, 0x5
/* 1008 */ lw     $t9, 0x8($t4)  # D_8008C9C4[1]
/* 100C */ or     $a2, $s3, $zero
/* 1010 */ addiu  $a3, $zero, 0x1
/* 1014 */ jalr   $t9
/* 1018 */ nop
/* 101C */ lw     $t7, 0x0($s0)
/* 1020 */ addiu  $t5, $zero, -0x1
/* 1024 */ sw     $t5, 0x10($sp)
/* 1028 */ sw     $zero, 0x14($sp)
/* 102C */ lw     $t6, 0x0($t7)
/* 1030 */ lw     $gp, 0x60($sp)
/* 1034 */ or     $a0, $s7, $zero
/* 1038 */ lw     $t9, 0x8($t6)  # D_8008C9C4[1]
/* 103C */ addiu  $a1, $zero, 0x5
/* 1040 */ or     $a2, $s3, $zero
/* 1044 */ jalr   $t9
/* 1048 */ addiu  $a3, $zero, 0x1
/* 104C */ b      .L1234
/* 1050 */ lw     $gp, 0x60($sp)
.L1054:
/* 1054 */ addiu  $t8, $zero, 0x60
/* 1058 */ beqz   $s1, .L1234
/* 105C */ sh     $t8, 0x84($sp)
/* 1060 */ lw     $s0, GOT_D_8008C9C4($gp)
.L1064:
/* 1064 */ lw     $t1, 0x0($s0)
/* 1068 */ addiu  $t0, $zero, -0x1
/* 106C */ sw     $t0, 0x10($sp)
/* 1070 */ sw     $zero, 0x14($sp)
/* 1074 */ lw     $t2, 0x0($t1)
/* 1078 */ or     $a0, $s7, $zero
/* 107C */ addiu  $a1, $zero, 0x135
/* 1080 */ lw     $t9, 0x8($t2)  # D_8008C9C4[1]
/* 1084 */ or     $a2, $s3, $zero
/* 1088 */ addiu  $a3, $zero, 0x1
/* 108C */ jalr   $t9
/* 1090 */ nop
/* 1094 */ addiu  $s1, $s1, -0x1
/* 1098 */ bnez   $s1, .L1064
/* 109C */ lw     $gp, 0x60($sp)
/* 10A0 */ b      .L1238
/* 10A4 */ lh     $v0, 0xAE($sp)
.L10A8:
/* 10A8 */ lw     $s0, GOT_D_8008C9C4($gp)
/* 10AC */ addiu  $t3, $zero, -0x1
/* 10B0 */ sw     $t3, 0x10($sp)
/* 10B4 */ lw     $t4, 0x0($s0)
/* 10B8 */ sw     $zero, 0x14($sp)
/* 10BC */ or     $a0, $s7, $zero
/* 10C0 */ lw     $t5, 0x0($t4)
/* 10C4 */ addiu  $a1, $zero, 0x51B
/* 10C8 */ or     $a2, $zero, $zero
/* 10CC */ lw     $t9, 0x8($t5)  # D_8008C9C4[1]
/* 10D0 */ addiu  $a3, $zero, 0x2
/* 10D4 */ jalr   $t9
/* 10D8 */ nop
/* 10DC */ lw     $t6, 0x0($s0)
/* 10E0 */ addiu  $t7, $zero, -0x1
/* 10E4 */ sw     $t7, 0x10($sp)
/* 10E8 */ sw     $zero, 0x14($sp)
/* 10EC */ lw     $t8, 0x0($t6)
/* 10F0 */ lw     $gp, 0x60($sp)
/* 10F4 */ or     $a0, $s7, $zero
/* 10F8 */ lw     $t9, 0x8($t8)  # D_8008C9C4[1]
/* 10FC */ addiu  $a1, $zero, 0x51B
/* 1100 */ or     $a2, $zero, $zero
/* 1104 */ jalr   $t9
/* 1108 */ addiu  $a3, $zero, 0x2
/* 110C */ lw     $t1, 0x0($s0)
/* 1110 */ addiu  $t0, $zero, -0x1
/* 1114 */ sw     $t0, 0x10($sp)
/* 1118 */ sw     $zero, 0x14($sp)
/* 111C */ lw     $t2, 0x0($t1)
/* 1120 */ lw     $gp, 0x60($sp)
/* 1124 */ or     $a0, $s7, $zero
/* 1128 */ lw     $t9, 0x8($t2)  # D_8008C9C4[1]
/* 112C */ addiu  $a1, $zero, 0x51B
/* 1130 */ or     $a2, $zero, $zero
/* 1134 */ jalr   $t9
/* 1138 */ addiu  $a3, $zero, 0x2
/* 113C */ lw     $t4, 0x0($s0)
/* 1140 */ addiu  $t3, $zero, -0x1
/* 1144 */ sw     $t3, 0x10($sp)
/* 1148 */ sw     $zero, 0x14($sp)
/* 114C */ lw     $t5, 0x0($t4)
/* 1150 */ lw     $gp, 0x60($sp)
/* 1154 */ or     $a0, $s7, $zero
/* 1158 */ lw     $t9, 0x8($t5)  # D_8008C9C4[1]
/* 115C */ addiu  $a1, $zero, 0x51B
/* 1160 */ or     $a2, $zero, $zero
/* 1164 */ jalr   $t9
/* 1168 */ addiu  $a3, $zero, 0x2
/* 116C */ b      .L1234
/* 1170 */ lw     $gp, 0x60($sp)
.L1174:
/* 1174 */ lw     $s0, GOT_D_8008C9C4($gp)
/* 1178 */ addiu  $t7, $zero, 0x4C
/* 117C */ addiu  $t6, $zero, -0x1
/* 1180 */ lw     $t8, 0x0($s0)
/* 1184 */ sh     $t7, 0x84($sp)
/* 1188 */ sw     $t6, 0x10($sp)
/* 118C */ sw     $zero, 0x14($sp)
/* 1190 */ lw     $t0, 0x0($t8)
/* 1194 */ or     $a0, $s7, $zero
/* 1198 */ addiu  $a1, $zero, 0x5
/* 119C */ lw     $t9, 0x8($t0)  # D_8008C9C4[1]
/* 11A0 */ or     $a2, $s3, $zero
/* 11A4 */ addiu  $a3, $zero, 0x1
/* 11A8 */ jalr   $t9
/* 11AC */ nop
/* 11B0 */ lw     $t2, 0x0($s0)
/* 11B4 */ addiu  $t1, $zero, -0x1
/* 11B8 */ sw     $t1, 0x10($sp)
/* 11BC */ sw     $zero, 0x14($sp)
/* 11C0 */ lw     $t3, 0x0($t2)
/* 11C4 */ lw     $gp, 0x60($sp)
/* 11C8 */ or     $a0, $s7, $zero
/* 11CC */ lw     $t9, 0x8($t3)  # D_8008C9C4[1]
/* 11D0 */ addiu  $a1, $zero, 0x5
/* 11D4 */ or     $a2, $s3, $zero
/* 11D8 */ jalr   $t9
/* 11DC */ addiu  $a3, $zero, 0x1
/* 11E0 */ b      .L1234
/* 11E4 */ lw     $gp, 0x60($sp)
.L11E8:
/* 11E8 */ addiu  $t4, $zero, 0x2A
.L11EC:
/* 11EC */ sh     $t4, 0x84($sp)
/* 11F0 */ addiu  $s1, $zero, 0x5
/* 11F4 */ lw     $s0, GOT_D_8008C9C4($gp)
.L11F8:
/* 11F8 */ lw     $t7, 0x0($s0)
/* 11FC */ addiu  $t5, $zero, -0x1
/* 1200 */ sw     $t5, 0x10($sp)
/* 1204 */ sw     $zero, 0x14($sp)
/* 1208 */ lw     $t6, 0x0($t7)
/* 120C */ or     $a0, $s7, $zero
/* 1210 */ addiu  $a1, $zero, 0x5
/* 1214 */ lw     $t9, 0x8($t6)  # D_8008C9C4[1]
/* 1218 */ or     $a2, $s3, $zero
/* 121C */ addiu  $a3, $zero, 0x1
/* 1220 */ jalr   $t9
/* 1224 */ nop
/* 1228 */ addiu  $s1, $s1, -0x1
/* 122C */ bnez   $s1, .L11F8
/* 1230 */ lw     $gp, 0x60($sp)
.L1234:
/* 1234 */ lh     $v0, 0xAE($sp)
.L1238:
/* 1238 */ lw     $ra, 0x64($sp)
/* 123C */ ldc1   $f20, 0x28($sp)
/* 1240 */ ldc1   $f22, 0x30($sp)
/* 1244 */ ldc1   $f24, 0x38($sp)
/* 1248 */ lw     $s0, 0x40($sp)
/* 124C */ lw     $s1, 0x44($sp)
/* 1250 */ lw     $s2, 0x48($sp)
/* 1254 */ lw     $s3, 0x4C($sp)
/* 1258 */ lw     $s4, 0x50($sp)
/* 125C */ lw     $s5, 0x54($sp)
/* 1260 */ lw     $s6, 0x58($sp)
/* 1264 */ lw     $s7, 0x5C($sp)
/* 1268 */ jr     $ra
/* 126C */ addiu  $sp, $sp, 0x418

dll_rodata
ro_0:
    .asciz "!!!! This modgfx needs an owner object\n"
    .balign 4
ro_28:
    .word 0x3E19999A  # 0.15f
ro_2C:
    .word 0xBD8F5C29  # -0.07f
jtbl_30:
    .gpword .LA68
    .gpword .LABC
    .gpword .LB00
    .gpword .LB54
    .gpword .LBA8
    .gpword .LC38
    .gpword .LCC8
    .gpword .L11E8
    .gpword .LD58
    .gpword .LE30
    .gpword .LF08
    .gpword .L11E8
    .gpword .L1234
    .gpword .LFE0
    .gpword .L1054
    .gpword .L10A8
    .gpword .L1174
    .gpword .L1174
    .gpword .L11E8
    .gpword .L11E8
    .gpword .LA68
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000

dll_data
data_0:
    .word 0x00000258
    .word 0x0000000F
    .word 0x001F0258
    .word 0x00000000
    .word 0x00000000
    .word 0xFDA80000
    .word 0x0258000F
    .word 0x0000FDA8
    .word 0x0000FDA8
    .word 0x001F0000
data_28:
    .word 0x00000001
    .word 0x00020000
    .word 0x00020003
    .word 0x00000003
    .word 0x00010001
    .word 0x00030002
data_40:
    .word 0x00000000
    .word 0x00010002
    .word 0x00030000
data_4C:
    .word 0x00000001
    .word 0x00020003
data_54:
    .word 0x00000046
data_58:
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
data_64:
    .word 0x00050014
    .word 0x00000000
    .word 0x00000000
