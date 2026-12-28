# DLL 36 (id 0x24): unk
# text 0x2060, rodata 0x1A0, data 0x0, bss 0x20
.include "dll.inc"

dll_header 3, 1, 0
dll_ctor   dll36_ctor
dll_dtor   dll36_dtor
dll_export dll36_func_18  # 0
dll_export dll36_func_2C  # 1
dll_export dll36_func_20  # 2
dll_header_end

dll_got
got_import func_800155C4, 0x10
got_import D_8008C9A4, 0x14
got_import func_80016110, 0x18
got_import func_80016144, 0x1C
got_import D_8008C9B4, 0x20
dll_gp_relocs
    .word dll36_func_2C
dll_data_relocs
dll_got_end

dll_text

glabel dll36_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel dll36_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel dll36_func_18
/* 0018 */ jr     $ra
/* 001C */ nop

# export 2
glabel dll36_func_20
/* 0020 */ sw     $a0, 0x0($sp)
/* 0024 */ jr     $ra
/* 0028 */ nop

# export 1
glabel dll36_func_2C
/* 002C */ lui    $gp, 0x0
/* 0030 */ ori    $gp, $gp, 0x0
/* 0034 */ nop
/* 0038 */ addiu  $sp, $sp, -0xC8
/* 003C */ sw     $ra, 0x2C($sp)
/* 0040 */ sw     $gp, 0x28($sp)
/* 0044 */ sw     $a0, 0xC8($sp)
/* 0048 */ sw     $a3, 0xD4($sp)
/* 004C */ lw     $t6, 0xC8($sp)
/* 0050 */ lw     $t7, 0xD4($sp)
/* 0054 */ lui    $at, 0x20
/* 0058 */ bnez   $t6, .L68
/* 005C */ and    $t8, $t7, $at
/* 0060 */ b      .L204C
/* 0064 */ addiu  $v0, $zero, -0x1
.L68:
/* 0068 */ beqz   $t8, .LC0
/* 006C */ sw     $t8, 0x38($sp)
/* 0070 */ bnel   $a2, $zero, .L84
/* 0074 */ lwc1   $f4, 0xC($a2)
/* 0078 */ b      .L204C
/* 007C */ addiu  $v0, $zero, -0x1
/* 0080 */ lwc1   $f4, 0xC($a2)
.L84:
/* 0084 */ lb     $t2, 0xDB($sp)
/* 0088 */ swc1   $f4, 0x7C($sp)
/* 008C */ lwc1   $f6, 0x10($a2)
/* 0090 */ swc1   $f6, 0x80($sp)
/* 0094 */ lwc1   $f8, 0x14($a2)
/* 0098 */ swc1   $f8, 0x84($sp)
/* 009C */ lwc1   $f10, 0x8($a2)
/* 00A0 */ swc1   $f10, 0x78($sp)
/* 00A4 */ lh     $t9, 0x4($a2)
/* 00A8 */ sh     $t9, 0x74($sp)
/* 00AC */ lh     $t0, 0x2($a2)
/* 00B0 */ sh     $t0, 0x72($sp)
/* 00B4 */ lh     $t1, 0x0($a2)
/* 00B8 */ sb     $t2, 0xC6($sp)
/* 00BC */ sh     $t1, 0x70($sp)
.LC0:
/* 00C0 */ mtc1   $zero, $f0
/* 00C4 */ lw     $t3, 0xC8($sp)
/* 00C8 */ addiu  $t1, $a1, -0x1F4
/* 00CC */ addiu  $t4, $zero, -0x1
/* 00D0 */ addiu  $t5, $zero, 0xFF
/* 00D4 */ ori    $t6, $zero, 0xFFFF
/* 00D8 */ ori    $v1, $zero, 0xFFFF
/* 00DC */ ori    $t7, $zero, 0xFFFF
/* 00E0 */ ori    $t8, $zero, 0xFFFF
/* 00E4 */ ori    $t9, $zero, 0xFFFF
/* 00E8 */ ori    $t0, $zero, 0xFFFF
/* 00EC */ sltiu  $at, $t1, 0x1A
/* 00F0 */ sw     $zero, 0xAC($sp)
/* 00F4 */ sb     $a1, 0xC2($sp)
/* 00F8 */ sw     $zero, 0x6C($sp)
/* 00FC */ sw     $t4, 0x68($sp)
/* 0100 */ sb     $t5, 0xC4($sp)
/* 0104 */ sb     $zero, 0xC5($sp)
/* 0108 */ sh     $zero, 0xA6($sp)
/* 010C */ sh     $t6, 0xBC($sp)
/* 0110 */ sh     $t7, 0xC0($sp)
/* 0114 */ sw     $t8, 0xB0($sp)
/* 0118 */ sw     $t9, 0xB4($sp)
/* 011C */ sw     $t0, 0xB8($sp)
/* 0120 */ sh     $zero, 0xA4($sp)
/* 0124 */ sh     $v1, 0xBE($sp)
/* 0128 */ sw     $zero, 0xA8($sp)
/* 012C */ sw     $t3, 0x64($sp)
/* 0130 */ swc1   $f0, 0x94($sp)
/* 0134 */ swc1   $f0, 0x98($sp)
/* 0138 */ swc1   $f0, 0x9C($sp)
/* 013C */ swc1   $f0, 0x88($sp)
/* 0140 */ swc1   $f0, 0x8C($sp)
/* 0144 */ swc1   $f0, 0x90($sp)
/* 0148 */ beqz   $at, .L1F7C
/* 014C */ swc1   $f0, 0xA0($sp)
/* 0150 */ lw     $at, GOT_ro($gp)
/* 0154 */ sll    $t1, $t1, 2
/* 0158 */ addu   $at, $at, $t1
/* 015C */ lw     $t1, %lo(jtbl_0)($at)
/* 0160 */ addu   $t1, $t1, $gp
/* 0164 */ jr     $t1
/* 0168 */ nop
.L16C:
/* 016C */ bnez   $a2, .L1A0
/* 0170 */ nop
/* 0174 */ lw     $v0, GOT_bss($gp)
/* 0178 */ lui    $at, 0x3F80
/* 017C */ mtc1   $at, $f16
/* 0180 */ addiu  $a2, $v0, %lo(bss_0)
/* 0184 */ swc1   $f0, 0xC($a2)
/* 0188 */ swc1   $f0, 0x10($a2)
/* 018C */ swc1   $f0, 0x14($a2)
/* 0190 */ sh     $zero, 0x0($a2)
/* 0194 */ sh     $zero, 0x2($a2)
/* 0198 */ sh     $zero, 0x4($a2)
/* 019C */ swc1   $f16, 0x8($a2)
.L1A0:
/* 01A0 */ lw     $t9, GOT_func_800155C4($gp)
/* 01A4 */ addiu  $a0, $zero, -0x14
/* 01A8 */ addiu  $a1, $zero, -0xA
/* 01AC */ jalr   $t9
/* 01B0 */ sw     $a2, 0xD0($sp)
/* 01B4 */ lw     $gp, 0x28($sp)
/* 01B8 */ mtc1   $v0, $f18
/* 01BC */ addiu  $a0, $zero, -0xA
/* 01C0 */ lw     $at, GOT_ro($gp)
/* 01C4 */ cvt.s.w $f4, $f18
/* 01C8 */ lw     $t9, GOT_func_800155C4($gp)
/* 01CC */ lwc1   $f6, %lo(ro_68)($at)
/* 01D0 */ addiu  $a1, $zero, 0xA
/* 01D4 */ mul.s  $f8, $f4, $f6
/* 01D8 */ jalr   $t9
/* 01DC */ swc1   $f8, 0x94($sp)
/* 01E0 */ lw     $gp, 0x28($sp)
/* 01E4 */ mtc1   $v0, $f10
/* 01E8 */ addiu  $a0, $zero, -0xA
/* 01EC */ lw     $at, GOT_ro($gp)
/* 01F0 */ cvt.s.w $f16, $f10
/* 01F4 */ lw     $t9, GOT_func_800155C4($gp)
/* 01F8 */ lwc1   $f18, %lo(ro_6C)($at)
/* 01FC */ or     $a1, $zero, $zero
/* 0200 */ mul.s  $f4, $f16, $f18
/* 0204 */ jalr   $t9
/* 0208 */ swc1   $f4, 0x98($sp)
/* 020C */ lw     $gp, 0x28($sp)
/* 0210 */ mtc1   $v0, $f6
/* 0214 */ lw     $a2, 0xD0($sp)
/* 0218 */ lw     $at, GOT_ro($gp)
/* 021C */ cvt.s.w $f8, $f6
/* 0220 */ lwc1   $f18, 0x94($sp)
/* 0224 */ lwc1   $f10, %lo(ro_70)($at)
/* 0228 */ mul.s  $f16, $f8, $f10
/* 022C */ beqz   $a2, .L25C
/* 0230 */ swc1   $f16, 0x9C($sp)
/* 0234 */ lwc1   $f4, 0xC($a2)
/* 0238 */ lwc1   $f8, 0x98($sp)
/* 023C */ add.s  $f6, $f18, $f4
/* 0240 */ swc1   $f6, 0x94($sp)
/* 0244 */ lwc1   $f10, 0x10($a2)
/* 0248 */ add.s  $f18, $f8, $f10
/* 024C */ swc1   $f18, 0x98($sp)
/* 0250 */ lwc1   $f4, 0x14($a2)
/* 0254 */ add.s  $f6, $f16, $f4
/* 0258 */ swc1   $f6, 0x9C($sp)
.L25C:
/* 025C */ lw     $t9, GOT_func_800155C4($gp)
/* 0260 */ addiu  $a0, $zero, 0xD
/* 0264 */ addiu  $a1, $zero, 0x14
/* 0268 */ jalr   $t9
/* 026C */ nop
/* 0270 */ lw     $gp, 0x28($sp)
/* 0274 */ mtc1   $v0, $f8
/* 0278 */ lui    $a3, 0x8
/* 027C */ lw     $at, GOT_ro($gp)
/* 0280 */ cvt.s.w $f10, $f8
/* 0284 */ lw     $t9, GOT_func_800155C4($gp)
/* 0288 */ lwc1   $f18, %lo(ro_74)($at)
/* 028C */ addiu  $t2, $zero, 0x19
/* 0290 */ addiu  $t3, $zero, 0xFF
/* 0294 */ ori    $a3, $a3, 0x200
/* 0298 */ mul.s  $f16, $f10, $f18
/* 029C */ addiu  $t4, $zero, 0x184
/* 02A0 */ sw     $t2, 0x6C($sp)
/* 02A4 */ sb     $t3, 0xC4($sp)
/* 02A8 */ sh     $t4, 0xA6($sp)
/* 02AC */ sw     $a3, 0xA8($sp)
/* 02B0 */ or     $a0, $zero, $zero
/* 02B4 */ swc1   $f16, 0xA0($sp)
/* 02B8 */ jalr   $t9
/* 02BC */ addiu  $a1, $zero, 0x14
/* 02C0 */ addiu  $t5, $v0, 0x4
/* 02C4 */ sb     $t5, 0xC5($sp)
/* 02C8 */ lw     $gp, 0x28($sp)
/* 02CC */ b      .L1F84
/* 02D0 */ lw     $a3, 0xA8($sp)
.L2D4:
/* 02D4 */ bnez   $a2, .L308
/* 02D8 */ nop
/* 02DC */ lw     $v0, GOT_bss($gp)
/* 02E0 */ lui    $at, 0x3F80
/* 02E4 */ mtc1   $at, $f4
/* 02E8 */ addiu  $a2, $v0, %lo(bss_0)
/* 02EC */ swc1   $f0, 0xC($a2)
/* 02F0 */ swc1   $f0, 0x10($a2)
/* 02F4 */ swc1   $f0, 0x14($a2)
/* 02F8 */ sh     $zero, 0x0($a2)
/* 02FC */ sh     $zero, 0x2($a2)
/* 0300 */ sh     $zero, 0x4($a2)
/* 0304 */ swc1   $f4, 0x8($a2)
.L308:
/* 0308 */ lw     $t9, GOT_func_800155C4($gp)
/* 030C */ addiu  $a0, $zero, -0x14
/* 0310 */ addiu  $a1, $zero, -0xA
/* 0314 */ jalr   $t9
/* 0318 */ sw     $a2, 0xD0($sp)
/* 031C */ lw     $gp, 0x28($sp)
/* 0320 */ mtc1   $v0, $f6
/* 0324 */ addiu  $a0, $zero, -0xA
/* 0328 */ lw     $at, GOT_ro($gp)
/* 032C */ cvt.s.w $f8, $f6
/* 0330 */ lw     $t9, GOT_func_800155C4($gp)
/* 0334 */ lwc1   $f10, %lo(ro_78)($at)
/* 0338 */ addiu  $a1, $zero, 0xA
/* 033C */ mul.s  $f18, $f8, $f10
/* 0340 */ jalr   $t9
/* 0344 */ swc1   $f18, 0x94($sp)
/* 0348 */ lw     $gp, 0x28($sp)
/* 034C */ mtc1   $v0, $f16
/* 0350 */ addiu  $a0, $zero, -0xA
/* 0354 */ lw     $at, GOT_ro($gp)
/* 0358 */ cvt.s.w $f4, $f16
/* 035C */ lw     $t9, GOT_func_800155C4($gp)
/* 0360 */ lwc1   $f6, %lo(ro_7C)($at)
/* 0364 */ or     $a1, $zero, $zero
/* 0368 */ mul.s  $f8, $f4, $f6
/* 036C */ jalr   $t9
/* 0370 */ swc1   $f8, 0x98($sp)
/* 0374 */ lw     $gp, 0x28($sp)
/* 0378 */ mtc1   $v0, $f10
/* 037C */ lw     $a2, 0xD0($sp)
/* 0380 */ lw     $at, GOT_ro($gp)
/* 0384 */ cvt.s.w $f18, $f10
/* 0388 */ lwc1   $f6, 0x94($sp)
/* 038C */ lwc1   $f16, %lo(ro_80)($at)
/* 0390 */ mul.s  $f4, $f18, $f16
/* 0394 */ beqz   $a2, .L3C4
/* 0398 */ swc1   $f4, 0x9C($sp)
/* 039C */ lwc1   $f8, 0xC($a2)
/* 03A0 */ lwc1   $f18, 0x98($sp)
/* 03A4 */ add.s  $f10, $f6, $f8
/* 03A8 */ swc1   $f10, 0x94($sp)
/* 03AC */ lwc1   $f16, 0x10($a2)
/* 03B0 */ add.s  $f6, $f18, $f16
/* 03B4 */ swc1   $f6, 0x98($sp)
/* 03B8 */ lwc1   $f8, 0x14($a2)
/* 03BC */ add.s  $f10, $f4, $f8
/* 03C0 */ swc1   $f10, 0x9C($sp)
.L3C4:
/* 03C4 */ lw     $t9, GOT_func_800155C4($gp)
/* 03C8 */ addiu  $a0, $zero, 0x1
/* 03CC */ addiu  $a1, $zero, 0x4
/* 03D0 */ jalr   $t9
/* 03D4 */ nop
/* 03D8 */ lw     $gp, 0x28($sp)
/* 03DC */ mtc1   $v0, $f18
/* 03E0 */ lui    $a3, 0x8
/* 03E4 */ lw     $at, GOT_ro($gp)
/* 03E8 */ cvt.s.w $f16, $f18
/* 03EC */ lw     $t9, GOT_func_800155C4($gp)
/* 03F0 */ lwc1   $f6, %lo(ro_84)($at)
/* 03F4 */ addiu  $t6, $zero, 0x19
/* 03F8 */ addiu  $t7, $zero, 0xFF
/* 03FC */ ori    $a3, $a3, 0x200
/* 0400 */ mul.s  $f4, $f16, $f6
/* 0404 */ addiu  $t8, $zero, 0x184
/* 0408 */ sw     $t6, 0x6C($sp)
/* 040C */ sb     $t7, 0xC4($sp)
/* 0410 */ sh     $t8, 0xA6($sp)
/* 0414 */ sw     $a3, 0xA8($sp)
/* 0418 */ or     $a0, $zero, $zero
/* 041C */ swc1   $f4, 0xA0($sp)
/* 0420 */ jalr   $t9
/* 0424 */ addiu  $a1, $zero, 0x14
/* 0428 */ addiu  $t9, $v0, 0x4
/* 042C */ sb     $t9, 0xC5($sp)
/* 0430 */ lw     $gp, 0x28($sp)
/* 0434 */ b      .L1F84
/* 0438 */ lw     $a3, 0xA8($sp)
.L43C:
/* 043C */ lw     $t9, GOT_func_800155C4($gp)
/* 0440 */ addiu  $a0, $zero, 0xA
/* 0444 */ addiu  $a1, $zero, 0x14
/* 0448 */ jalr   $t9
/* 044C */ nop
/* 0450 */ lw     $gp, 0x28($sp)
/* 0454 */ mtc1   $v0, $f8
/* 0458 */ addiu  $t0, $zero, 0x14
/* 045C */ lw     $at, GOT_ro($gp)
/* 0460 */ cvt.s.w $f10, $f8
/* 0464 */ lw     $t9, GOT_func_800155C4($gp)
/* 0468 */ lwc1   $f18, %lo(ro_88)($at)
/* 046C */ addiu  $t1, $zero, 0x40
/* 0470 */ lui    $a3, 0x8
/* 0474 */ addiu  $t2, $zero, 0x80
/* 0478 */ mul.s  $f16, $f10, $f18
/* 047C */ addiu  $t3, $zero, 0x16D
/* 0480 */ sw     $t0, 0x6C($sp)
/* 0484 */ sb     $t1, 0xC4($sp)
/* 0488 */ sw     $t2, 0xAC($sp)
/* 048C */ sh     $t3, 0xA6($sp)
/* 0490 */ sw     $a3, 0xA8($sp)
/* 0494 */ swc1   $f16, 0xA0($sp)
/* 0498 */ or     $a0, $zero, $zero
/* 049C */ jalr   $t9
/* 04A0 */ addiu  $a1, $zero, 0x14
/* 04A4 */ addiu  $t4, $v0, 0x4
/* 04A8 */ sb     $t4, 0xC5($sp)
/* 04AC */ lw     $gp, 0x28($sp)
/* 04B0 */ b      .L1F84
/* 04B4 */ lw     $a3, 0xA8($sp)
.L4B8:
/* 04B8 */ bnez   $a2, .L4EC
/* 04BC */ nop
/* 04C0 */ lw     $v0, GOT_bss($gp)
/* 04C4 */ lui    $at, 0x3F80
/* 04C8 */ mtc1   $at, $f6
/* 04CC */ addiu  $a2, $v0, %lo(bss_0)
/* 04D0 */ swc1   $f0, 0xC($a2)
/* 04D4 */ swc1   $f0, 0x10($a2)
/* 04D8 */ swc1   $f0, 0x14($a2)
/* 04DC */ sh     $zero, 0x0($a2)
/* 04E0 */ sh     $zero, 0x2($a2)
/* 04E4 */ sh     $zero, 0x4($a2)
/* 04E8 */ swc1   $f6, 0x8($a2)
.L4EC:
/* 04EC */ beqz   $a2, .L4FC
/* 04F0 */ nop
/* 04F4 */ lwc1   $f4, 0x10($a2)
/* 04F8 */ swc1   $f4, 0x98($sp)
.L4FC:
/* 04FC */ lw     $at, GOT_ro($gp)
/* 0500 */ lw     $t9, GOT_func_800155C4($gp)
/* 0504 */ or     $a0, $zero, $zero
/* 0508 */ lwc1   $f8, %lo(ro_8C)($at)
/* 050C */ addiu  $a1, $zero, 0x1E
/* 0510 */ jalr   $t9
/* 0514 */ swc1   $f8, 0xA0($sp)
/* 0518 */ addiu  $t5, $v0, 0x46
/* 051C */ addiu  $t6, $zero, 0x7F
/* 0520 */ lui    $a3, 0x8
/* 0524 */ addiu  $t7, $zero, 0x65
/* 0528 */ addiu  $t8, $zero, 0x20
/* 052C */ sw     $t5, 0x6C($sp)
/* 0530 */ lw     $gp, 0x28($sp)
/* 0534 */ sb     $t6, 0xC4($sp)
/* 0538 */ ori    $a3, $a3, 0x110
/* 053C */ sh     $t7, 0xA6($sp)
/* 0540 */ b      .L1F84
/* 0544 */ sb     $t8, 0xC5($sp)
.L548:
/* 0548 */ bnez   $a2, .L57C
/* 054C */ nop
/* 0550 */ lw     $v0, GOT_bss($gp)
/* 0554 */ lui    $at, 0x3F80
/* 0558 */ mtc1   $at, $f10
/* 055C */ addiu  $a2, $v0, %lo(bss_0)
/* 0560 */ swc1   $f0, 0xC($a2)
/* 0564 */ swc1   $f0, 0x10($a2)
/* 0568 */ swc1   $f0, 0x14($a2)
/* 056C */ sh     $zero, 0x0($a2)
/* 0570 */ sh     $zero, 0x2($a2)
/* 0574 */ sh     $zero, 0x4($a2)
/* 0578 */ swc1   $f10, 0x8($a2)
.L57C:
/* 057C */ beqz   $a2, .L59C
/* 0580 */ nop
/* 0584 */ lw     $at, GOT_ro($gp)
/* 0588 */ lwc1   $f18, 0x8($a2)
/* 058C */ lwc1   $f16, %lo(ro_90)($at)
/* 0590 */ mul.s  $f6, $f18, $f16
/* 0594 */ b      .L5A8
/* 0598 */ swc1   $f6, 0xA0($sp)
.L59C:
/* 059C */ lw     $at, GOT_ro($gp)
/* 05A0 */ lwc1   $f4, %lo(ro_94)($at)
/* 05A4 */ swc1   $f4, 0xA0($sp)
.L5A8:
/* 05A8 */ lw     $t9, GOT_func_800155C4($gp)
/* 05AC */ or     $a0, $zero, $zero
/* 05B0 */ addiu  $a1, $zero, 0x1E
/* 05B4 */ jalr   $t9
/* 05B8 */ nop
/* 05BC */ lw     $a3, 0xA8($sp)
/* 05C0 */ lui    $at, 0x8
/* 05C4 */ ori    $at, $at, 0x100
/* 05C8 */ addiu  $t9, $v0, 0x46
/* 05CC */ addiu  $t0, $zero, 0x64
/* 05D0 */ addiu  $t2, $zero, 0x206
/* 05D4 */ ori    $t3, $zero, 0xE600
/* 05D8 */ ori    $v1, $zero, 0x8800
/* 05DC */ ori    $t4, $zero, 0xA100
/* 05E0 */ ori    $t5, $zero, 0xE600
/* 05E4 */ ori    $t6, $zero, 0x8800
/* 05E8 */ ori    $t7, $zero, 0xA100
/* 05EC */ addiu  $t8, $zero, 0x20
/* 05F0 */ or     $t1, $a3, $at
/* 05F4 */ sw     $t9, 0x6C($sp)
/* 05F8 */ lw     $gp, 0x28($sp)
/* 05FC */ sb     $t0, 0xC4($sp)
/* 0600 */ or     $a3, $t1, $zero
/* 0604 */ sh     $t2, 0xA6($sp)
/* 0608 */ sb     $zero, 0xC5($sp)
/* 060C */ sh     $t3, 0xBC($sp)
/* 0610 */ sh     $t4, 0xC0($sp)
/* 0614 */ sw     $t5, 0xB0($sp)
/* 0618 */ sw     $t6, 0xB4($sp)
/* 061C */ sw     $t7, 0xB8($sp)
/* 0620 */ sw     $t8, 0xAC($sp)
/* 0624 */ b      .L1F84
/* 0628 */ sh     $v1, 0xBE($sp)
.L62C:
/* 062C */ bnez   $a2, .L660
/* 0630 */ nop
/* 0634 */ lw     $v0, GOT_bss($gp)
/* 0638 */ lui    $at, 0x3F80
/* 063C */ mtc1   $at, $f8
/* 0640 */ addiu  $a2, $v0, %lo(bss_0)
/* 0644 */ swc1   $f0, 0xC($a2)
/* 0648 */ swc1   $f0, 0x10($a2)
/* 064C */ swc1   $f0, 0x14($a2)
/* 0650 */ sh     $zero, 0x0($a2)
/* 0654 */ sh     $zero, 0x2($a2)
/* 0658 */ sh     $zero, 0x4($a2)
/* 065C */ swc1   $f8, 0x8($a2)
.L660:
/* 0660 */ lw     $t9, GOT_func_800155C4($gp)
/* 0664 */ addiu  $a0, $zero, -0xF
/* 0668 */ addiu  $a1, $zero, 0xF
/* 066C */ jalr   $t9
/* 0670 */ sw     $a2, 0xD0($sp)
/* 0674 */ lw     $gp, 0x28($sp)
/* 0678 */ mtc1   $v0, $f10
/* 067C */ lw     $a2, 0xD0($sp)
/* 0680 */ lw     $at, GOT_ro($gp)
/* 0684 */ cvt.s.w $f18, $f10
/* 0688 */ lw     $t9, 0xC8($sp)
/* 068C */ lwc1   $f16, %lo(ro_98)($at)
/* 0690 */ lwc1   $f4, 0xC($a2)
/* 0694 */ lwc1   $f8, 0x18($t9)
/* 0698 */ lw     $t9, GOT_func_800155C4($gp)
/* 069C */ mul.s  $f6, $f18, $f16
/* 06A0 */ sub.s  $f10, $f4, $f8
/* 06A4 */ addiu  $a0, $zero, -0xF
/* 06A8 */ addiu  $a1, $zero, 0xF
/* 06AC */ add.s  $f18, $f6, $f10
/* 06B0 */ jalr   $t9
/* 06B4 */ swc1   $f18, 0x94($sp)
/* 06B8 */ lw     $gp, 0x28($sp)
/* 06BC */ mtc1   $v0, $f16
/* 06C0 */ lw     $a2, 0xD0($sp)
/* 06C4 */ lw     $at, GOT_ro($gp)
/* 06C8 */ cvt.s.w $f4, $f16
/* 06CC */ lw     $t0, 0xC8($sp)
/* 06D0 */ lwc1   $f8, %lo(ro_9C)($at)
/* 06D4 */ lwc1   $f10, 0x14($a2)
/* 06D8 */ lwc1   $f18, 0x20($t0)
/* 06DC */ lw     $t9, GOT_func_800155C4($gp)
/* 06E0 */ mul.s  $f6, $f4, $f8
/* 06E4 */ sub.s  $f16, $f10, $f18
/* 06E8 */ lui    $at, 0x4000
/* 06EC */ mtc1   $at, $f8
/* 06F0 */ addiu  $a0, $zero, 0xF
/* 06F4 */ addiu  $a1, $zero, 0x23
/* 06F8 */ swc1   $f8, 0x98($sp)
/* 06FC */ add.s  $f4, $f6, $f16
/* 0700 */ jalr   $t9
/* 0704 */ swc1   $f4, 0x9C($sp)
/* 0708 */ lw     $gp, 0x28($sp)
/* 070C */ mtc1   $v0, $f10
/* 0710 */ addiu  $a0, $zero, 0x6
/* 0714 */ lw     $at, GOT_ro($gp)
/* 0718 */ cvt.s.w $f18, $f10
/* 071C */ lw     $t9, GOT_func_800155C4($gp)
/* 0720 */ lwc1   $f6, %lo(ro_A0)($at)
/* 0724 */ addiu  $a1, $zero, 0xA
/* 0728 */ mul.s  $f16, $f18, $f6
/* 072C */ jalr   $t9
/* 0730 */ swc1   $f16, 0x8C($sp)
/* 0734 */ lw     $a2, 0xD0($sp)
/* 0738 */ mtc1   $v0, $f4
/* 073C */ addiu  $t1, $zero, 0x32
/* 0740 */ lwc1   $f10, 0x8($a2)
/* 0744 */ cvt.s.w $f8, $f4
/* 0748 */ sw     $t1, 0x6C($sp)
/* 074C */ lui    $t3, 0x8018
/* 0750 */ addiu  $t2, $zero, 0x9B
/* 0754 */ ori    $a3, $t3, 0x100
/* 0758 */ addiu  $t4, $zero, 0x5F
/* 075C */ mul.s  $f18, $f8, $f10
/* 0760 */ ori    $t5, $zero, 0xFFFF
/* 0764 */ ori    $t6, $zero, 0xFFFF
/* 0768 */ ori    $t7, $zero, 0xFFFF
/* 076C */ ori    $t8, $zero, 0xD8EF
/* 0770 */ ori    $t9, $zero, 0xD8EF
/* 0774 */ ori    $t0, $zero, 0xFFFF
/* 0778 */ addiu  $t1, $zero, 0x20
/* 077C */ swc1   $f18, 0xA0($sp)
/* 0780 */ lw     $gp, 0x28($sp)
/* 0784 */ sb     $t2, 0xC4($sp)
/* 0788 */ sw     $a3, 0xA8($sp)
/* 078C */ sh     $t4, 0xA6($sp)
/* 0790 */ sh     $t5, 0xBC($sp)
/* 0794 */ sh     $t6, 0xBE($sp)
/* 0798 */ sh     $t7, 0xC0($sp)
/* 079C */ sw     $t8, 0xB0($sp)
/* 07A0 */ sw     $t9, 0xB4($sp)
/* 07A4 */ sw     $t0, 0xB8($sp)
/* 07A8 */ b      .L1F84
/* 07AC */ sw     $t1, 0xAC($sp)
.L7B0:
/* 07B0 */ bnez   $a2, .L7E4
/* 07B4 */ nop
/* 07B8 */ lw     $v0, GOT_bss($gp)
/* 07BC */ lui    $at, 0x3F80
/* 07C0 */ mtc1   $at, $f6
/* 07C4 */ addiu  $a2, $v0, %lo(bss_0)
/* 07C8 */ swc1   $f0, 0xC($a2)
/* 07CC */ swc1   $f0, 0x10($a2)
/* 07D0 */ swc1   $f0, 0x14($a2)
/* 07D4 */ sh     $zero, 0x0($a2)
/* 07D8 */ sh     $zero, 0x2($a2)
/* 07DC */ sh     $zero, 0x4($a2)
/* 07E0 */ swc1   $f6, 0x8($a2)
.L7E4:
/* 07E4 */ lw     $t9, GOT_func_800155C4($gp)
/* 07E8 */ addiu  $a0, $zero, -0xF
/* 07EC */ addiu  $a1, $zero, 0xF
/* 07F0 */ jalr   $t9
/* 07F4 */ sw     $a2, 0xD0($sp)
/* 07F8 */ lw     $gp, 0x28($sp)
/* 07FC */ mtc1   $v0, $f16
/* 0800 */ lw     $a2, 0xD0($sp)
/* 0804 */ lw     $at, GOT_ro($gp)
/* 0808 */ cvt.s.w $f4, $f16
/* 080C */ lw     $t2, 0xC8($sp)
/* 0810 */ lwc1   $f8, %lo(ro_A4)($at)
/* 0814 */ lwc1   $f18, 0xC($a2)
/* 0818 */ lwc1   $f6, 0x18($t2)
/* 081C */ lw     $t9, GOT_func_800155C4($gp)
/* 0820 */ mul.s  $f10, $f4, $f8
/* 0824 */ sub.s  $f16, $f18, $f6
/* 0828 */ addiu  $a0, $zero, -0xF
/* 082C */ addiu  $a1, $zero, 0xF
/* 0830 */ add.s  $f4, $f10, $f16
/* 0834 */ jalr   $t9
/* 0838 */ swc1   $f4, 0x94($sp)
/* 083C */ lw     $gp, 0x28($sp)
/* 0840 */ mtc1   $v0, $f8
/* 0844 */ lw     $a2, 0xD0($sp)
/* 0848 */ lw     $at, GOT_ro($gp)
/* 084C */ cvt.s.w $f18, $f8
/* 0850 */ lw     $t3, 0xC8($sp)
/* 0854 */ lwc1   $f6, %lo(ro_A8)($at)
/* 0858 */ lwc1   $f16, 0x14($a2)
/* 085C */ lwc1   $f4, 0x20($t3)
/* 0860 */ lw     $t9, GOT_func_800155C4($gp)
/* 0864 */ mul.s  $f10, $f18, $f6
/* 0868 */ sub.s  $f8, $f16, $f4
/* 086C */ lui    $at, 0x4000
/* 0870 */ mtc1   $at, $f6
/* 0874 */ addiu  $a0, $zero, 0x19
/* 0878 */ addiu  $a1, $zero, 0x23
/* 087C */ swc1   $f6, 0x98($sp)
/* 0880 */ add.s  $f18, $f10, $f8
/* 0884 */ jalr   $t9
/* 0888 */ swc1   $f18, 0x9C($sp)
/* 088C */ lw     $gp, 0x28($sp)
/* 0890 */ mtc1   $v0, $f16
/* 0894 */ addiu  $a0, $zero, 0x6
/* 0898 */ lw     $at, GOT_ro($gp)
/* 089C */ cvt.s.w $f4, $f16
/* 08A0 */ lw     $t9, GOT_func_800155C4($gp)
/* 08A4 */ lwc1   $f10, %lo(ro_AC)($at)
/* 08A8 */ addiu  $a1, $zero, 0xA
/* 08AC */ mul.s  $f8, $f4, $f10
/* 08B0 */ jalr   $t9
/* 08B4 */ swc1   $f8, 0x8C($sp)
/* 08B8 */ lw     $gp, 0x28($sp)
/* 08BC */ mtc1   $v0, $f18
/* 08C0 */ addiu  $t4, $zero, 0x32
/* 08C4 */ lw     $at, GOT_ro($gp)
/* 08C8 */ cvt.s.w $f6, $f18
/* 08CC */ addiu  $t5, $zero, 0xFF
/* 08D0 */ lwc1   $f16, %lo(ro_B0)($at)
/* 08D4 */ lui    $a3, 0x8108
/* 08D8 */ addiu  $t6, $zero, 0x5F
/* 08DC */ ori    $t7, $zero, 0xFFFF
/* 08E0 */ mul.s  $f4, $f6, $f16
/* 08E4 */ ori    $v1, $zero, 0xFFFF
/* 08E8 */ ori    $t8, $zero, 0xFFFF
/* 08EC */ ori    $t9, $zero, 0xD8EF
/* 08F0 */ ori    $t0, $zero, 0xD8EF
/* 08F4 */ ori    $t1, $zero, 0xFFFF
/* 08F8 */ addiu  $t2, $zero, 0x20
/* 08FC */ swc1   $f4, 0xA0($sp)
/* 0900 */ sw     $t4, 0x6C($sp)
/* 0904 */ sb     $t5, 0xC4($sp)
/* 0908 */ ori    $a3, $a3, 0x100
/* 090C */ sh     $t6, 0xA6($sp)
/* 0910 */ sh     $t7, 0xBC($sp)
/* 0914 */ sh     $t8, 0xC0($sp)
/* 0918 */ sw     $t9, 0xB0($sp)
/* 091C */ sw     $t0, 0xB4($sp)
/* 0920 */ sw     $t1, 0xB8($sp)
/* 0924 */ sw     $t2, 0xAC($sp)
/* 0928 */ b      .L1F84
/* 092C */ sh     $v1, 0xBE($sp)
.L930:
/* 0930 */ lw     $at, GOT_ro($gp)
/* 0934 */ addiu  $t3, $zero, 0x10
/* 0938 */ addiu  $t4, $zero, 0xFF
/* 093C */ lwc1   $f10, %lo(ro_B4)($at)
/* 0940 */ lui    $a3, 0x10
/* 0944 */ addiu  $t5, $zero, 0x17C
/* 0948 */ sw     $t3, 0x6C($sp)
/* 094C */ sb     $t4, 0xC4($sp)
/* 0950 */ ori    $a3, $a3, 0x114
/* 0954 */ sh     $t5, 0xA6($sp)
/* 0958 */ b      .L1F84
/* 095C */ swc1   $f10, 0xA0($sp)
.L960:
/* 0960 */ lw     $at, GOT_ro($gp)
/* 0964 */ addiu  $t6, $zero, 0x44
/* 0968 */ lui    $a3, 0x10
/* 096C */ lwc1   $f8, %lo(ro_B8)($at)
/* 0970 */ addiu  $t7, $zero, 0x4C
/* 0974 */ sw     $t6, 0x6C($sp)
/* 0978 */ ori    $a3, $a3, 0x201
/* 097C */ sh     $t7, 0xA6($sp)
/* 0980 */ b      .L1F84
/* 0984 */ swc1   $f8, 0xA0($sp)
.L988:
/* 0988 */ lw     $t9, GOT_func_800155C4($gp)
/* 098C */ swc1   $f0, 0x94($sp)
/* 0990 */ addiu  $a0, $zero, -0x3
/* 0994 */ jalr   $t9
/* 0998 */ addiu  $a1, $zero, 0x3
/* 099C */ mtc1   $v0, $f18
/* 09A0 */ lw     $gp, 0x28($sp)
/* 09A4 */ addiu  $a0, $zero, -0x3
/* 09A8 */ cvt.s.w $f6, $f18
/* 09AC */ lw     $t9, GOT_func_800155C4($gp)
/* 09B0 */ addiu  $a1, $zero, 0x3
/* 09B4 */ jalr   $t9
/* 09B8 */ swc1   $f6, 0x98($sp)
/* 09BC */ mtc1   $v0, $f16
/* 09C0 */ lw     $gp, 0x28($sp)
/* 09C4 */ addiu  $a0, $zero, -0x14
/* 09C8 */ cvt.s.w $f4, $f16
/* 09CC */ lw     $t9, GOT_func_800155C4($gp)
/* 09D0 */ addiu  $a1, $zero, 0x14
/* 09D4 */ jalr   $t9
/* 09D8 */ swc1   $f4, 0x9C($sp)
/* 09DC */ lw     $gp, 0x28($sp)
/* 09E0 */ mtc1   $v0, $f10
/* 09E4 */ addiu  $a0, $zero, -0x14
/* 09E8 */ lw     $at, GOT_ro($gp)
/* 09EC */ cvt.s.w $f8, $f10
/* 09F0 */ lw     $t9, GOT_func_800155C4($gp)
/* 09F4 */ lwc1   $f18, %lo(ro_BC)($at)
/* 09F8 */ addiu  $a1, $zero, 0x14
/* 09FC */ mul.s  $f6, $f8, $f18
/* 0A00 */ jalr   $t9
/* 0A04 */ swc1   $f6, 0x88($sp)
/* 0A08 */ lw     $gp, 0x28($sp)
/* 0A0C */ mtc1   $v0, $f16
/* 0A10 */ addiu  $a0, $zero, -0x14
/* 0A14 */ lw     $at, GOT_ro($gp)
/* 0A18 */ cvt.s.w $f4, $f16
/* 0A1C */ lw     $t9, GOT_func_800155C4($gp)
/* 0A20 */ lwc1   $f10, %lo(ro_C0)($at)
/* 0A24 */ addiu  $a1, $zero, 0x14
/* 0A28 */ mul.s  $f8, $f4, $f10
/* 0A2C */ jalr   $t9
/* 0A30 */ swc1   $f8, 0x8C($sp)
/* 0A34 */ lw     $gp, 0x28($sp)
/* 0A38 */ mtc1   $v0, $f18
/* 0A3C */ addiu  $t9, $zero, 0xC8
/* 0A40 */ lw     $at, GOT_ro($gp)
/* 0A44 */ cvt.s.w $f6, $f18
/* 0A48 */ sb     $t9, 0xC4($sp)
/* 0A4C */ lwc1   $f16, %lo(ro_C4)($at)
/* 0A50 */ lw     $at, GOT_ro($gp)
/* 0A54 */ lw     $t9, GOT_func_800155C4($gp)
/* 0A58 */ lui    $a3, 0x14
/* 0A5C */ mul.s  $f4, $f6, $f16
/* 0A60 */ lwc1   $f10, %lo(ro_C8)($at)
/* 0A64 */ addiu  $t8, $zero, 0x1E
/* 0A68 */ ori    $a3, $a3, 0x101
/* 0A6C */ sw     $t8, 0x6C($sp)
/* 0A70 */ sw     $a3, 0xA8($sp)
/* 0A74 */ or     $a0, $zero, $zero
/* 0A78 */ swc1   $f4, 0x90($sp)
/* 0A7C */ addiu  $a1, $zero, 0x1
/* 0A80 */ jalr   $t9
/* 0A84 */ swc1   $f10, 0xA0($sp)
/* 0A88 */ beqz   $v0, .LA9C
/* 0A8C */ lw     $gp, 0x28($sp)
/* 0A90 */ addiu  $t0, $zero, 0x33
/* 0A94 */ b      .LAA4
/* 0A98 */ sh     $t0, 0xA6($sp)
.LA9C:
/* 0A9C */ addiu  $t1, $zero, 0x17D
/* 0AA0 */ sh     $t1, 0xA6($sp)
.LAA4:
/* 0AA4 */ b      .L1F84
/* 0AA8 */ lw     $a3, 0xA8($sp)
.LAAC:
/* 0AAC */ bnel   $a2, $zero, .LAE4
/* 0AB0 */ lw     $v1, 0xDC($sp)
/* 0AB4 */ lw     $v0, GOT_bss($gp)
/* 0AB8 */ lui    $at, 0x3F80
/* 0ABC */ mtc1   $at, $f8
/* 0AC0 */ addiu  $a2, $v0, %lo(bss_0)
/* 0AC4 */ swc1   $f0, 0xC($a2)
/* 0AC8 */ swc1   $f0, 0x10($a2)
/* 0ACC */ swc1   $f0, 0x14($a2)
/* 0AD0 */ sh     $zero, 0x0($a2)
/* 0AD4 */ sh     $zero, 0x2($a2)
/* 0AD8 */ sh     $zero, 0x4($a2)
/* 0ADC */ swc1   $f8, 0x8($a2)
/* 0AE0 */ lw     $v1, 0xDC($sp)
.LAE4:
/* 0AE4 */ bnez   $v1, .LAF4
/* 0AE8 */ nop
/* 0AEC */ b      .L204C
/* 0AF0 */ addiu  $v0, $zero, -0x1
.LAF4:
/* 0AF4 */ beqz   $a2, .LB14
/* 0AF8 */ or     $a0, $zero, $zero
/* 0AFC */ lwc1   $f18, 0xC($a2)
/* 0B00 */ swc1   $f18, 0x94($sp)
/* 0B04 */ lwc1   $f6, 0x10($a2)
/* 0B08 */ swc1   $f6, 0x98($sp)
/* 0B0C */ lwc1   $f16, 0x14($a2)
/* 0B10 */ swc1   $f16, 0x9C($sp)
.LB14:
/* 0B14 */ beqz   $v1, .LB58
/* 0B18 */ nop
/* 0B1C */ lw     $t9, GOT_func_800155C4($gp)
/* 0B20 */ lwc1   $f4, 0x0($v1)
/* 0B24 */ addiu  $a1, $zero, 0x14
/* 0B28 */ jalr   $t9
/* 0B2C */ swc1   $f4, 0x88($sp)
/* 0B30 */ lw     $gp, 0x28($sp)
/* 0B34 */ mtc1   $v0, $f10
/* 0B38 */ lw     $v1, 0xDC($sp)
/* 0B3C */ lw     $at, GOT_ro($gp)
/* 0B40 */ cvt.s.w $f8, $f10
/* 0B44 */ lwc1   $f18, %lo(ro_CC)($at)
/* 0B48 */ mul.s  $f6, $f8, $f18
/* 0B4C */ swc1   $f6, 0x8C($sp)
/* 0B50 */ lwc1   $f16, 0x4($v1)
/* 0B54 */ swc1   $f16, 0x90($sp)
.LB58:
/* 0B58 */ lw     $t9, GOT_func_800155C4($gp)
/* 0B5C */ or     $a0, $zero, $zero
/* 0B60 */ addiu  $a1, $zero, 0xA
/* 0B64 */ jalr   $t9
/* 0B68 */ nop
/* 0B6C */ lw     $gp, 0x28($sp)
/* 0B70 */ mtc1   $v0, $f4
/* 0B74 */ addiu  $a0, $zero, 0xBE
/* 0B78 */ lw     $at, GOT_ro($gp)
/* 0B7C */ cvt.s.w $f10, $f4
/* 0B80 */ lw     $t9, GOT_func_800155C4($gp)
/* 0B84 */ lwc1   $f8, %lo(ro_D0)($at)
/* 0B88 */ lw     $at, GOT_ro($gp)
/* 0B8C */ addiu  $a1, $zero, 0xFA
/* 0B90 */ mul.s  $f18, $f10, $f8
/* 0B94 */ lwc1   $f6, %lo(ro_D4)($at)
/* 0B98 */ add.s  $f16, $f18, $f6
/* 0B9C */ jalr   $t9
/* 0BA0 */ swc1   $f16, 0xA0($sp)
/* 0BA4 */ addiu  $t2, $zero, 0x9B
/* 0BA8 */ lui    $a3, 0x8108
/* 0BAC */ addiu  $t3, $zero, 0x23C
/* 0BB0 */ lw     $gp, 0x28($sp)
/* 0BB4 */ sw     $v0, 0x6C($sp)
/* 0BB8 */ sb     $t2, 0xC4($sp)
/* 0BBC */ ori    $a3, $a3, 0x8000
/* 0BC0 */ b      .L1F84
/* 0BC4 */ sh     $t3, 0xA6($sp)
.LBC8:
/* 0BC8 */ lui    $at, 0x43CD
/* 0BCC */ mtc1   $at, $f4
/* 0BD0 */ lw     $at, GOT_ro($gp)
/* 0BD4 */ addiu  $t4, $zero, 0xC8
/* 0BD8 */ lui    $a3, 0x1100
/* 0BDC */ lwc1   $f10, %lo(ro_D8)($at)
/* 0BE0 */ addiu  $t5, $zero, 0x151
/* 0BE4 */ addiu  $t6, $zero, 0x200
/* 0BE8 */ sw     $t4, 0x6C($sp)
/* 0BEC */ ori    $a3, $a3, 0x4
/* 0BF0 */ sh     $t5, 0xA6($sp)
/* 0BF4 */ sw     $t6, 0x68($sp)
/* 0BF8 */ swc1   $f4, 0x98($sp)
/* 0BFC */ b      .L1F84
/* 0C00 */ swc1   $f10, 0xA0($sp)
.LC04:
/* 0C04 */ lw     $t9, GOT_func_800155C4($gp)
/* 0C08 */ addiu  $a0, $zero, 0x3FE
/* 0C0C */ addiu  $a1, $zero, 0x401
/* 0C10 */ jalr   $t9
/* 0C14 */ nop
/* 0C18 */ lw     $gp, 0x28($sp)
/* 0C1C */ sw     $zero, 0x10($sp)
/* 0C20 */ sw     $zero, 0x14($sp)
/* 0C24 */ lw     $t7, GOT_D_8008C9A4($gp)
/* 0C28 */ sw     $zero, 0x18($sp)
/* 0C2C */ or     $a0, $zero, $zero
/* 0C30 */ lw     $t7, 0x0($t7)
/* 0C34 */ andi   $a1, $v0, 0xFFFF
/* 0C38 */ addiu  $a2, $zero, 0x7F
/* 0C3C */ lw     $t8, 0x0($t7)
/* 0C40 */ or     $a3, $zero, $zero
/* 0C44 */ lw     $t9, 0xC($t8)  # D_8008C9A4[2]
/* 0C48 */ jalr   $t9
/* 0C4C */ nop
/* 0C50 */ lw     $gp, 0x28($sp)
/* 0C54 */ lui    $at, 0x42C8
/* 0C58 */ mtc1   $at, $f8
/* 0C5C */ lw     $at, GOT_ro($gp)
/* 0C60 */ addiu  $t0, $zero, 0x64
/* 0C64 */ lui    $a3, 0xA10
/* 0C68 */ lwc1   $f18, %lo(ro_DC)($at)
/* 0C6C */ addiu  $t1, $zero, 0x56
/* 0C70 */ sw     $t0, 0x6C($sp)
/* 0C74 */ mul.s  $f6, $f8, $f18
/* 0C78 */ ori    $a3, $a3, 0x201
/* 0C7C */ sh     $t1, 0xA6($sp)
/* 0C80 */ b      .L1F84
/* 0C84 */ swc1   $f6, 0xA0($sp)
.LC88:
/* 0C88 */ lw     $t9, GOT_func_800155C4($gp)
/* 0C8C */ addiu  $a0, $zero, -0x64
/* 0C90 */ addiu  $a1, $zero, 0x64
/* 0C94 */ jalr   $t9
/* 0C98 */ nop
/* 0C9C */ mtc1   $v0, $f16
/* 0CA0 */ lui    $at, 0x41A0
/* 0CA4 */ mtc1   $at, $f10
/* 0CA8 */ cvt.s.w $f4, $f16
/* 0CAC */ lw     $gp, 0x28($sp)
/* 0CB0 */ addiu  $a0, $zero, -0x32
/* 0CB4 */ addiu  $a1, $zero, 0x32
/* 0CB8 */ lw     $t9, GOT_func_800155C4($gp)
/* 0CBC */ div.s  $f8, $f4, $f10
/* 0CC0 */ jalr   $t9
/* 0CC4 */ swc1   $f8, 0x94($sp)
/* 0CC8 */ mtc1   $v0, $f18
/* 0CCC */ lui    $at, 0x4120
/* 0CD0 */ mtc1   $at, $f16
/* 0CD4 */ cvt.s.w $f6, $f18
/* 0CD8 */ lw     $gp, 0x28($sp)
/* 0CDC */ addiu  $a0, $zero, -0x64
/* 0CE0 */ addiu  $a1, $zero, 0x64
/* 0CE4 */ lw     $t9, GOT_func_800155C4($gp)
/* 0CE8 */ div.s  $f4, $f6, $f16
/* 0CEC */ jalr   $t9
/* 0CF0 */ swc1   $f4, 0x98($sp)
/* 0CF4 */ mtc1   $v0, $f10
/* 0CF8 */ lui    $at, 0x41A0
/* 0CFC */ mtc1   $at, $f18
/* 0D00 */ cvt.s.w $f8, $f10
/* 0D04 */ lw     $gp, 0x28($sp)
/* 0D08 */ addiu  $a0, $zero, 0x1
/* 0D0C */ addiu  $a1, $zero, 0x5
/* 0D10 */ lw     $t9, GOT_func_800155C4($gp)
/* 0D14 */ div.s  $f6, $f8, $f18
/* 0D18 */ jalr   $t9
/* 0D1C */ swc1   $f6, 0x9C($sp)
/* 0D20 */ lw     $gp, 0x28($sp)
/* 0D24 */ mtc1   $v0, $f16
/* 0D28 */ addiu  $t2, $zero, 0x64
/* 0D2C */ lw     $at, GOT_ro($gp)
/* 0D30 */ cvt.s.w $f4, $f16
/* 0D34 */ lui    $a3, 0x10
/* 0D38 */ lwc1   $f10, %lo(ro_E0)($at)
/* 0D3C */ lw     $at, GOT_ro($gp)
/* 0D40 */ addiu  $t3, $zero, 0x63
/* 0D44 */ sw     $t2, 0x6C($sp)
/* 0D48 */ mul.s  $f8, $f4, $f10
/* 0D4C */ lwc1   $f18, %lo(ro_E4)($at)
/* 0D50 */ sb     $zero, 0xC5($sp)
/* 0D54 */ ori    $a3, $a3, 0x201
/* 0D58 */ sh     $t3, 0xA6($sp)
/* 0D5C */ swc1   $f18, 0xA0($sp)
/* 0D60 */ b      .L1F84
/* 0D64 */ swc1   $f8, 0x8C($sp)
.LD68:
/* 0D68 */ lw     $t9, GOT_func_800155C4($gp)
/* 0D6C */ addiu  $a0, $zero, -0x64
/* 0D70 */ addiu  $a1, $zero, 0x64
/* 0D74 */ jalr   $t9
/* 0D78 */ nop
/* 0D7C */ mtc1   $v0, $f6
/* 0D80 */ lui    $at, 0x41A0
/* 0D84 */ mtc1   $at, $f4
/* 0D88 */ cvt.s.w $f16, $f6
/* 0D8C */ lw     $gp, 0x28($sp)
/* 0D90 */ addiu  $a0, $zero, -0x32
/* 0D94 */ addiu  $a1, $zero, 0x32
/* 0D98 */ lw     $t9, GOT_func_800155C4($gp)
/* 0D9C */ div.s  $f10, $f16, $f4
/* 0DA0 */ jalr   $t9
/* 0DA4 */ swc1   $f10, 0x94($sp)
/* 0DA8 */ mtc1   $v0, $f8
/* 0DAC */ lui    $at, 0x4120
/* 0DB0 */ mtc1   $at, $f6
/* 0DB4 */ cvt.s.w $f18, $f8
/* 0DB8 */ lw     $gp, 0x28($sp)
/* 0DBC */ addiu  $a0, $zero, -0x64
/* 0DC0 */ addiu  $a1, $zero, 0x64
/* 0DC4 */ lw     $t9, GOT_func_800155C4($gp)
/* 0DC8 */ div.s  $f16, $f18, $f6
/* 0DCC */ jalr   $t9
/* 0DD0 */ swc1   $f16, 0x98($sp)
/* 0DD4 */ mtc1   $v0, $f4
/* 0DD8 */ lui    $at, 0x41A0
/* 0DDC */ mtc1   $at, $f8
/* 0DE0 */ cvt.s.w $f10, $f4
/* 0DE4 */ lw     $gp, 0x28($sp)
/* 0DE8 */ addiu  $a0, $zero, 0x1
/* 0DEC */ addiu  $a1, $zero, 0x4
/* 0DF0 */ lw     $t9, GOT_func_800155C4($gp)
/* 0DF4 */ div.s  $f18, $f10, $f8
/* 0DF8 */ jalr   $t9
/* 0DFC */ swc1   $f18, 0x9C($sp)
/* 0E00 */ lw     $gp, 0x28($sp)
/* 0E04 */ mtc1   $v0, $f6
/* 0E08 */ or     $a0, $zero, $zero
/* 0E0C */ lw     $at, GOT_ro($gp)
/* 0E10 */ cvt.s.w $f16, $f6
/* 0E14 */ lw     $t9, GOT_func_800155C4($gp)
/* 0E18 */ lwc1   $f4, %lo(ro_E8)($at)
/* 0E1C */ addiu  $a1, $zero, 0xA
/* 0E20 */ mul.s  $f10, $f16, $f4
/* 0E24 */ jalr   $t9
/* 0E28 */ swc1   $f10, 0x8C($sp)
/* 0E2C */ lw     $gp, 0x28($sp)
/* 0E30 */ mtc1   $v0, $f8
/* 0E34 */ addiu  $t4, $zero, 0xA0
/* 0E38 */ lw     $at, GOT_ro($gp)
/* 0E3C */ cvt.s.w $f18, $f8
/* 0E40 */ lui    $a3, 0x10
/* 0E44 */ lwc1   $f6, %lo(ro_EC)($at)
/* 0E48 */ lw     $at, GOT_ro($gp)
/* 0E4C */ addiu  $t5, $zero, 0x63
/* 0E50 */ sw     $t4, 0x6C($sp)
/* 0E54 */ mul.s  $f16, $f18, $f6
/* 0E58 */ lwc1   $f4, %lo(ro_F0)($at)
/* 0E5C */ sb     $zero, 0xC5($sp)
/* 0E60 */ ori    $a3, $a3, 0x201
/* 0E64 */ sh     $t5, 0xA6($sp)
/* 0E68 */ add.s  $f10, $f16, $f4
/* 0E6C */ b      .L1F84
/* 0E70 */ swc1   $f10, 0xA0($sp)
.LE74:
/* 0E74 */ bnez   $a2, .LEA8
/* 0E78 */ or     $a0, $zero, $zero
/* 0E7C */ lw     $v0, GOT_bss($gp)
/* 0E80 */ lui    $at, 0x3F80
/* 0E84 */ mtc1   $at, $f8
/* 0E88 */ addiu  $a2, $v0, %lo(bss_0)
/* 0E8C */ swc1   $f0, 0xC($a2)
/* 0E90 */ swc1   $f0, 0x10($a2)
/* 0E94 */ swc1   $f0, 0x14($a2)
/* 0E98 */ sh     $zero, 0x0($a2)
/* 0E9C */ sh     $zero, 0x2($a2)
/* 0EA0 */ sh     $zero, 0x4($a2)
/* 0EA4 */ swc1   $f8, 0x8($a2)
.LEA8:
/* 0EA8 */ lw     $at, GOT_ro($gp)
/* 0EAC */ lw     $t9, GOT_func_800155C4($gp)
/* 0EB0 */ lwc1   $f18, 0x10($a2)
/* 0EB4 */ lwc1   $f6, %lo(ro_F4)($at)
/* 0EB8 */ sw     $a2, 0xD0($sp)
/* 0EBC */ addiu  $a1, $zero, 0x3
/* 0EC0 */ swc1   $f18, 0x98($sp)
/* 0EC4 */ jalr   $t9
/* 0EC8 */ swc1   $f6, 0x8C($sp)
/* 0ECC */ lw     $gp, 0x28($sp)
/* 0ED0 */ beqz   $v0, .LEFC
/* 0ED4 */ lw     $a2, 0xD0($sp)
/* 0ED8 */ addiu  $at, $zero, 0x1
/* 0EDC */ beq    $v0, $at, .LF48
/* 0EE0 */ addiu  $at, $zero, 0x2
/* 0EE4 */ beq    $v0, $at, .LF98
/* 0EE8 */ addiu  $at, $zero, 0x3
/* 0EEC */ beql   $v0, $at, .LFEC
/* 0EF0 */ lwc1   $f4, 0x14($a2)
/* 0EF4 */ b      .L1034
/* 0EF8 */ nop
.LEFC:
/* 0EFC */ lwc1   $f16, 0xC($a2)
/* 0F00 */ lw     $t9, GOT_func_800155C4($gp)
/* 0F04 */ swc1   $f16, 0x94($sp)
/* 0F08 */ lwc1   $f0, 0x14($a2)
/* 0F0C */ neg.s  $f4, $f0
/* 0F10 */ trunc.w.s $f8, $f0
/* 0F14 */ trunc.w.s $f10, $f4
/* 0F18 */ mfc1   $a1, $f8
/* 0F1C */ mfc1   $a0, $f10
/* 0F20 */ sll    $t0, $a1, 16
/* 0F24 */ sra    $a1, $t0, 16
/* 0F28 */ sll    $t7, $a0, 16
/* 0F2C */ jalr   $t9
/* 0F30 */ sra    $a0, $t7, 16
/* 0F34 */ mtc1   $v0, $f18
/* 0F38 */ lw     $gp, 0x28($sp)
/* 0F3C */ cvt.s.w $f6, $f18
/* 0F40 */ b      .L1034
/* 0F44 */ swc1   $f6, 0x9C($sp)
.LF48:
/* 0F48 */ lwc1   $f16, 0xC($a2)
/* 0F4C */ lw     $t9, GOT_func_800155C4($gp)
/* 0F50 */ neg.s  $f4, $f16
/* 0F54 */ swc1   $f4, 0x94($sp)
/* 0F58 */ lwc1   $f0, 0x14($a2)
/* 0F5C */ neg.s  $f10, $f0
/* 0F60 */ trunc.w.s $f18, $f0
/* 0F64 */ trunc.w.s $f8, $f10
/* 0F68 */ mfc1   $a1, $f18
/* 0F6C */ mfc1   $a0, $f8
/* 0F70 */ sll    $t6, $a1, 16
/* 0F74 */ sra    $a1, $t6, 16
/* 0F78 */ sll    $t3, $a0, 16
/* 0F7C */ jalr   $t9
/* 0F80 */ sra    $a0, $t3, 16
/* 0F84 */ mtc1   $v0, $f6
/* 0F88 */ lw     $gp, 0x28($sp)
/* 0F8C */ cvt.s.w $f16, $f6
/* 0F90 */ b      .L1034
/* 0F94 */ swc1   $f16, 0x9C($sp)
.LF98:
/* 0F98 */ lwc1   $f4, 0x14($a2)
/* 0F9C */ swc1   $f4, 0x9C($sp)
/* 0FA0 */ lwc1   $f0, 0xC($a2)
/* 0FA4 */ neg.s  $f10, $f0
/* 0FA8 */ trunc.w.s $f18, $f0
/* 0FAC */ trunc.w.s $f8, $f10
/* 0FB0 */ mfc1   $a1, $f18
/* 0FB4 */ mfc1   $a0, $f8
/* 0FB8 */ sll    $t2, $a1, 16
/* 0FBC */ sra    $a1, $t2, 16
/* 0FC0 */ sll    $t9, $a0, 16
/* 0FC4 */ sra    $a0, $t9, 16
/* 0FC8 */ lw     $t9, GOT_func_800155C4($gp)
/* 0FCC */ jalr   $t9
/* 0FD0 */ nop
/* 0FD4 */ mtc1   $v0, $f6
/* 0FD8 */ lw     $gp, 0x28($sp)
/* 0FDC */ cvt.s.w $f16, $f6
/* 0FE0 */ b      .L1034
/* 0FE4 */ swc1   $f16, 0x94($sp)
/* 0FE8 */ lwc1   $f4, 0x14($a2)
.LFEC:
/* 0FEC */ lw     $t9, GOT_func_800155C4($gp)
/* 0FF0 */ neg.s  $f10, $f4
/* 0FF4 */ swc1   $f10, 0x9C($sp)
/* 0FF8 */ lwc1   $f0, 0xC($a2)
/* 0FFC */ neg.s  $f8, $f0
/* 1000 */ trunc.w.s $f6, $f0
/* 1004 */ trunc.w.s $f18, $f8
/* 1008 */ mfc1   $a1, $f6
/* 100C */ mfc1   $a0, $f18
/* 1010 */ sll    $t8, $a1, 16
/* 1014 */ sra    $a1, $t8, 16
/* 1018 */ sll    $t5, $a0, 16
/* 101C */ jalr   $t9
/* 1020 */ sra    $a0, $t5, 16
/* 1024 */ mtc1   $v0, $f16
/* 1028 */ lw     $gp, 0x28($sp)
/* 102C */ cvt.s.w $f4, $f16
/* 1030 */ swc1   $f4, 0x94($sp)
.L1034:
/* 1034 */ lw     $at, GOT_ro($gp)
/* 1038 */ addiu  $t0, $zero, 0x3C
/* 103C */ lui    $a3, 0x10
/* 1040 */ lwc1   $f10, %lo(ro_F8)($at)
/* 1044 */ addiu  $t1, $zero, 0x184
/* 1048 */ addiu  $t2, $zero, 0xC4
/* 104C */ sw     $t0, 0x6C($sp)
/* 1050 */ ori    $a3, $a3, 0x210
/* 1054 */ sh     $t1, 0xA6($sp)
/* 1058 */ sb     $t2, 0xC4($sp)
/* 105C */ b      .L1F84
/* 1060 */ swc1   $f10, 0xA0($sp)
.L1064:
/* 1064 */ bnez   $a2, .L1098
/* 1068 */ or     $a0, $zero, $zero
/* 106C */ lw     $v0, GOT_bss($gp)
/* 1070 */ lui    $at, 0x3F80
/* 1074 */ mtc1   $at, $f8
/* 1078 */ addiu  $a2, $v0, %lo(bss_0)
/* 107C */ swc1   $f0, 0xC($a2)
/* 1080 */ swc1   $f0, 0x10($a2)
/* 1084 */ swc1   $f0, 0x14($a2)
/* 1088 */ sh     $zero, 0x0($a2)
/* 108C */ sh     $zero, 0x2($a2)
/* 1090 */ sh     $zero, 0x4($a2)
/* 1094 */ swc1   $f8, 0x8($a2)
.L1098:
/* 1098 */ lw     $at, GOT_ro($gp)
/* 109C */ lw     $t9, GOT_func_800155C4($gp)
/* 10A0 */ lwc1   $f18, 0x10($a2)
/* 10A4 */ lwc1   $f6, %lo(ro_FC)($at)
/* 10A8 */ sw     $a2, 0xD0($sp)
/* 10AC */ addiu  $a1, $zero, 0x3
/* 10B0 */ swc1   $f18, 0x98($sp)
/* 10B4 */ jalr   $t9
/* 10B8 */ swc1   $f6, 0x8C($sp)
/* 10BC */ lw     $gp, 0x28($sp)
/* 10C0 */ beqz   $v0, .L10EC
/* 10C4 */ lw     $a2, 0xD0($sp)
/* 10C8 */ addiu  $at, $zero, 0x1
/* 10CC */ beq    $v0, $at, .L1138
/* 10D0 */ addiu  $at, $zero, 0x2
/* 10D4 */ beq    $v0, $at, .L1188
/* 10D8 */ addiu  $at, $zero, 0x3
/* 10DC */ beql   $v0, $at, .L11D8
/* 10E0 */ lwc1   $f4, 0x14($a2)
/* 10E4 */ b      .L1220
/* 10E8 */ nop
.L10EC:
/* 10EC */ lwc1   $f16, 0xC($a2)
/* 10F0 */ lw     $t9, GOT_func_800155C4($gp)
/* 10F4 */ swc1   $f16, 0x94($sp)
/* 10F8 */ lwc1   $f0, 0x14($a2)
/* 10FC */ neg.s  $f4, $f0
/* 1100 */ trunc.w.s $f8, $f0
/* 1104 */ trunc.w.s $f10, $f4
/* 1108 */ mfc1   $a1, $f8
/* 110C */ mfc1   $a0, $f10
/* 1110 */ sll    $t7, $a1, 16
/* 1114 */ sra    $a1, $t7, 16
/* 1118 */ sll    $t4, $a0, 16
/* 111C */ jalr   $t9
/* 1120 */ sra    $a0, $t4, 16
/* 1124 */ mtc1   $v0, $f18
/* 1128 */ lw     $gp, 0x28($sp)
/* 112C */ cvt.s.w $f6, $f18
/* 1130 */ b      .L1220
/* 1134 */ swc1   $f6, 0x9C($sp)
.L1138:
/* 1138 */ lwc1   $f16, 0xC($a2)
/* 113C */ lw     $t9, GOT_func_800155C4($gp)
/* 1140 */ neg.s  $f4, $f16
/* 1144 */ swc1   $f4, 0x94($sp)
/* 1148 */ lwc1   $f0, 0x14($a2)
/* 114C */ neg.s  $f10, $f0
/* 1150 */ trunc.w.s $f18, $f0
/* 1154 */ trunc.w.s $f8, $f10
/* 1158 */ mfc1   $a1, $f18
/* 115C */ mfc1   $a0, $f8
/* 1160 */ sll    $t3, $a1, 16
/* 1164 */ sra    $a1, $t3, 16
/* 1168 */ sll    $t0, $a0, 16
/* 116C */ jalr   $t9
/* 1170 */ sra    $a0, $t0, 16
/* 1174 */ mtc1   $v0, $f6
/* 1178 */ lw     $gp, 0x28($sp)
/* 117C */ cvt.s.w $f16, $f6
/* 1180 */ b      .L1220
/* 1184 */ swc1   $f16, 0x9C($sp)
.L1188:
/* 1188 */ lwc1   $f4, 0x14($a2)
/* 118C */ swc1   $f4, 0x9C($sp)
/* 1190 */ lwc1   $f0, 0xC($a2)
/* 1194 */ trunc.w.s $f18, $f0
/* 1198 */ neg.s  $f10, $f0
/* 119C */ mfc1   $a1, $f18
/* 11A0 */ trunc.w.s $f8, $f10
/* 11A4 */ sll    $t9, $a1, 16
/* 11A8 */ sra    $a1, $t9, 16
/* 11AC */ mfc1   $a0, $f8
/* 11B0 */ lw     $t9, GOT_func_800155C4($gp)
/* 11B4 */ sll    $t6, $a0, 16
/* 11B8 */ jalr   $t9
/* 11BC */ sra    $a0, $t6, 16
/* 11C0 */ mtc1   $v0, $f6
/* 11C4 */ lw     $gp, 0x28($sp)
/* 11C8 */ cvt.s.w $f16, $f6
/* 11CC */ b      .L1220
/* 11D0 */ swc1   $f16, 0x94($sp)
/* 11D4 */ lwc1   $f4, 0x14($a2)
.L11D8:
/* 11D8 */ lw     $t9, GOT_func_800155C4($gp)
/* 11DC */ neg.s  $f10, $f4
/* 11E0 */ swc1   $f10, 0x9C($sp)
/* 11E4 */ lwc1   $f0, 0xC($a2)
/* 11E8 */ neg.s  $f8, $f0
/* 11EC */ trunc.w.s $f6, $f0
/* 11F0 */ trunc.w.s $f18, $f8
/* 11F4 */ mfc1   $a1, $f6
/* 11F8 */ mfc1   $a0, $f18
/* 11FC */ sll    $t5, $a1, 16
/* 1200 */ sra    $a1, $t5, 16
/* 1204 */ sll    $t2, $a0, 16
/* 1208 */ jalr   $t9
/* 120C */ sra    $a0, $t2, 16
/* 1210 */ mtc1   $v0, $f16
/* 1214 */ lw     $gp, 0x28($sp)
/* 1218 */ cvt.s.w $f4, $f16
/* 121C */ swc1   $f4, 0x94($sp)
.L1220:
/* 1220 */ lw     $t9, GOT_func_800155C4($gp)
/* 1224 */ addiu  $a0, $zero, 0x28
/* 1228 */ addiu  $a1, $zero, 0x50
/* 122C */ jalr   $t9
/* 1230 */ nop
/* 1234 */ lw     $gp, 0x28($sp)
/* 1238 */ mtc1   $v0, $f10
/* 123C */ addiu  $a0, $zero, 0x28
/* 1240 */ lw     $at, GOT_ro($gp)
/* 1244 */ cvt.s.w $f8, $f10
/* 1248 */ lw     $t9, GOT_func_800155C4($gp)
/* 124C */ lwc1   $f18, %lo(ro_100)($at)
/* 1250 */ addiu  $a1, $zero, 0x50
/* 1254 */ mul.s  $f6, $f8, $f18
/* 1258 */ jalr   $t9
/* 125C */ swc1   $f6, 0x8C($sp)
/* 1260 */ lw     $gp, 0x28($sp)
/* 1264 */ mtc1   $v0, $f16
/* 1268 */ addiu  $t7, $zero, 0x78
/* 126C */ lw     $at, GOT_ro($gp)
/* 1270 */ cvt.s.w $f4, $f16
/* 1274 */ lui    $a3, 0x8040
/* 1278 */ lwc1   $f10, %lo(ro_104)($at)
/* 127C */ addiu  $t8, $zero, 0x47
/* 1280 */ sw     $t7, 0x6C($sp)
/* 1284 */ sb     $zero, 0xC5($sp)
/* 1288 */ mul.s  $f8, $f4, $f10
/* 128C */ ori    $a3, $a3, 0x110
/* 1290 */ sh     $t8, 0xA6($sp)
/* 1294 */ b      .L1F84
/* 1298 */ swc1   $f8, 0xA0($sp)
.L129C:
/* 129C */ bnez   $a2, .L12D0
/* 12A0 */ or     $a0, $zero, $zero
/* 12A4 */ lw     $v0, GOT_bss($gp)
/* 12A8 */ lui    $at, 0x3F80
/* 12AC */ mtc1   $at, $f18
/* 12B0 */ addiu  $a2, $v0, %lo(bss_0)
/* 12B4 */ swc1   $f0, 0xC($a2)
/* 12B8 */ swc1   $f0, 0x10($a2)
/* 12BC */ swc1   $f0, 0x14($a2)
/* 12C0 */ sh     $zero, 0x0($a2)
/* 12C4 */ sh     $zero, 0x2($a2)
/* 12C8 */ sh     $zero, 0x4($a2)
/* 12CC */ swc1   $f18, 0x8($a2)
.L12D0:
/* 12D0 */ lw     $at, GOT_ro($gp)
/* 12D4 */ lw     $t9, GOT_func_800155C4($gp)
/* 12D8 */ lwc1   $f6, 0x10($a2)
/* 12DC */ lwc1   $f16, %lo(ro_108)($at)
/* 12E0 */ sw     $a2, 0xD0($sp)
/* 12E4 */ addiu  $a1, $zero, 0x3
/* 12E8 */ swc1   $f6, 0x98($sp)
/* 12EC */ jalr   $t9
/* 12F0 */ swc1   $f16, 0x8C($sp)
/* 12F4 */ lw     $gp, 0x28($sp)
/* 12F8 */ beqz   $v0, .L1324
/* 12FC */ lw     $a2, 0xD0($sp)
/* 1300 */ addiu  $at, $zero, 0x1
/* 1304 */ beq    $v0, $at, .L1370
/* 1308 */ addiu  $at, $zero, 0x2
/* 130C */ beq    $v0, $at, .L13C0
/* 1310 */ addiu  $at, $zero, 0x3
/* 1314 */ beql   $v0, $at, .L1410
/* 1318 */ lwc1   $f10, 0x14($a2)
/* 131C */ b      .L1458
/* 1320 */ nop
.L1324:
/* 1324 */ lwc1   $f4, 0xC($a2)
/* 1328 */ lw     $t9, GOT_func_800155C4($gp)
/* 132C */ swc1   $f4, 0x94($sp)
/* 1330 */ lwc1   $f0, 0x14($a2)
/* 1334 */ neg.s  $f10, $f0
/* 1338 */ trunc.w.s $f18, $f0
/* 133C */ trunc.w.s $f8, $f10
/* 1340 */ mfc1   $a1, $f18
/* 1344 */ mfc1   $a0, $f8
/* 1348 */ sll    $t3, $a1, 16
/* 134C */ sra    $a1, $t3, 16
/* 1350 */ sll    $t0, $a0, 16
/* 1354 */ jalr   $t9
/* 1358 */ sra    $a0, $t0, 16
/* 135C */ mtc1   $v0, $f6
/* 1360 */ lw     $gp, 0x28($sp)
/* 1364 */ cvt.s.w $f16, $f6
/* 1368 */ b      .L1458
/* 136C */ swc1   $f16, 0x9C($sp)
.L1370:
/* 1370 */ lwc1   $f4, 0xC($a2)
/* 1374 */ neg.s  $f10, $f4
/* 1378 */ swc1   $f10, 0x94($sp)
/* 137C */ lwc1   $f0, 0x14($a2)
/* 1380 */ trunc.w.s $f6, $f0
/* 1384 */ neg.s  $f8, $f0
/* 1388 */ mfc1   $a1, $f6
/* 138C */ trunc.w.s $f18, $f8
/* 1390 */ sll    $t9, $a1, 16
/* 1394 */ sra    $a1, $t9, 16
/* 1398 */ mfc1   $a0, $f18
/* 139C */ lw     $t9, GOT_func_800155C4($gp)
/* 13A0 */ sll    $t6, $a0, 16
/* 13A4 */ jalr   $t9
/* 13A8 */ sra    $a0, $t6, 16
/* 13AC */ mtc1   $v0, $f16
/* 13B0 */ lw     $gp, 0x28($sp)
/* 13B4 */ cvt.s.w $f4, $f16
/* 13B8 */ b      .L1458
/* 13BC */ swc1   $f4, 0x9C($sp)
.L13C0:
/* 13C0 */ lwc1   $f10, 0x14($a2)
/* 13C4 */ lw     $t9, GOT_func_800155C4($gp)
/* 13C8 */ swc1   $f10, 0x9C($sp)
/* 13CC */ lwc1   $f0, 0xC($a2)
/* 13D0 */ neg.s  $f8, $f0
/* 13D4 */ trunc.w.s $f6, $f0
/* 13D8 */ trunc.w.s $f18, $f8
/* 13DC */ mfc1   $a1, $f6
/* 13E0 */ mfc1   $a0, $f18
/* 13E4 */ sll    $t5, $a1, 16
/* 13E8 */ sra    $a1, $t5, 16
/* 13EC */ sll    $t2, $a0, 16
/* 13F0 */ jalr   $t9
/* 13F4 */ sra    $a0, $t2, 16
/* 13F8 */ mtc1   $v0, $f16
/* 13FC */ lw     $gp, 0x28($sp)
/* 1400 */ cvt.s.w $f4, $f16
/* 1404 */ b      .L1458
/* 1408 */ swc1   $f4, 0x94($sp)
/* 140C */ lwc1   $f10, 0x14($a2)
.L1410:
/* 1410 */ lw     $t9, GOT_func_800155C4($gp)
/* 1414 */ neg.s  $f8, $f10
/* 1418 */ swc1   $f8, 0x9C($sp)
/* 141C */ lwc1   $f0, 0xC($a2)
/* 1420 */ neg.s  $f18, $f0
/* 1424 */ trunc.w.s $f16, $f0
/* 1428 */ trunc.w.s $f6, $f18
/* 142C */ mfc1   $a1, $f16
/* 1430 */ mfc1   $a0, $f6
/* 1434 */ sll    $t1, $a1, 16
/* 1438 */ sra    $a1, $t1, 16
/* 143C */ sll    $t8, $a0, 16
/* 1440 */ jalr   $t9
/* 1444 */ sra    $a0, $t8, 16
/* 1448 */ mtc1   $v0, $f4
/* 144C */ lw     $gp, 0x28($sp)
/* 1450 */ cvt.s.w $f10, $f4
/* 1454 */ swc1   $f10, 0x94($sp)
.L1458:
/* 1458 */ lw     $t9, GOT_func_800155C4($gp)
/* 145C */ addiu  $a0, $zero, 0x28
/* 1460 */ addiu  $a1, $zero, 0x50
/* 1464 */ jalr   $t9
/* 1468 */ nop
/* 146C */ lw     $gp, 0x28($sp)
/* 1470 */ mtc1   $v0, $f8
/* 1474 */ addiu  $a0, $zero, 0x1E
/* 1478 */ lw     $at, GOT_ro($gp)
/* 147C */ cvt.s.w $f18, $f8
/* 1480 */ lw     $t9, GOT_func_800155C4($gp)
/* 1484 */ lwc1   $f6, %lo(ro_10C)($at)
/* 1488 */ addiu  $a1, $zero, 0x32
/* 148C */ mul.s  $f16, $f18, $f6
/* 1490 */ jalr   $t9
/* 1494 */ swc1   $f16, 0x8C($sp)
/* 1498 */ lw     $gp, 0x28($sp)
/* 149C */ mtc1   $v0, $f4
/* 14A0 */ lui    $a3, 0x18
/* 14A4 */ lw     $at, GOT_ro($gp)
/* 14A8 */ cvt.s.w $f10, $f4
/* 14AC */ lw     $t9, GOT_func_800155C4($gp)
/* 14B0 */ lwc1   $f8, %lo(ro_110)($at)
/* 14B4 */ addiu  $t3, $zero, 0x96
/* 14B8 */ addiu  $t4, $zero, 0x9B
/* 14BC */ addiu  $t5, $zero, 0x20
/* 14C0 */ mul.s  $f18, $f10, $f8
/* 14C4 */ ori    $a3, $a3, 0x210
/* 14C8 */ sw     $t3, 0x6C($sp)
/* 14CC */ sb     $t4, 0xC4($sp)
/* 14D0 */ sw     $t5, 0xAC($sp)
/* 14D4 */ sw     $a3, 0xA8($sp)
/* 14D8 */ or     $a0, $zero, $zero
/* 14DC */ swc1   $f18, 0xA0($sp)
/* 14E0 */ jalr   $t9
/* 14E4 */ addiu  $a1, $zero, 0x7530
/* 14E8 */ lw     $gp, 0x28($sp)
/* 14EC */ addiu  $t6, $v0, 0x63BF
/* 14F0 */ sh     $t6, 0xBC($sp)
/* 14F4 */ lw     $t9, GOT_func_800155C4($gp)
/* 14F8 */ addiu  $a0, $zero, 0x1
/* 14FC */ addiu  $a1, $zero, 0x3
/* 1500 */ jalr   $t9
/* 1504 */ nop
/* 1508 */ lhu    $t7, 0xBC($sp)
/* 150C */ lw     $gp, 0x28($sp)
/* 1510 */ sh     $zero, 0xC0($sp)
/* 1514 */ div    $zero, $t7, $v0
/* 1518 */ lw     $t9, GOT_func_800155C4($gp)
/* 151C */ mflo   $t8
/* 1520 */ sh     $t8, 0xBE($sp)
/* 1524 */ bnez   $v0, .L1530
/* 1528 */ nop
/* 152C */ break  7
.L1530:
/* 1530 */ addiu  $at, $zero, -0x1
/* 1534 */ bne    $v0, $at, .L1548
/* 1538 */ lui    $at, 0x8000
/* 153C */ bne    $t7, $at, .L1548
/* 1540 */ nop
/* 1544 */ break  6
.L1548:
/* 1548 */ or     $a0, $zero, $zero
/* 154C */ jalr   $t9
/* 1550 */ addiu  $a1, $zero, 0x2710
/* 1554 */ lw     $gp, 0x28($sp)
/* 1558 */ sw     $v0, 0xB0($sp)
/* 155C */ addiu  $a0, $zero, 0x1
/* 1560 */ lw     $t9, GOT_func_800155C4($gp)
/* 1564 */ addiu  $a1, $zero, 0x3
/* 1568 */ jalr   $t9
/* 156C */ nop
/* 1570 */ lw     $t9, 0xB0($sp)
/* 1574 */ addiu  $t1, $zero, 0x60
/* 1578 */ lw     $gp, 0x28($sp)
/* 157C */ div    $zero, $t9, $v0
/* 1580 */ mflo   $t0
/* 1584 */ sw     $t0, 0xB4($sp)
/* 1588 */ bnez   $v0, .L1594
/* 158C */ nop
/* 1590 */ break  7
.L1594:
/* 1594 */ addiu  $at, $zero, -0x1
/* 1598 */ bne    $v0, $at, .L15AC
/* 159C */ lui    $at, 0x8000
/* 15A0 */ bne    $t9, $at, .L15AC
/* 15A4 */ nop
/* 15A8 */ break  6
.L15AC:
/* 15AC */ sw     $zero, 0xB8($sp)
/* 15B0 */ sh     $t1, 0xA6($sp)
/* 15B4 */ b      .L1F84
/* 15B8 */ lw     $a3, 0xA8($sp)
.L15BC:
/* 15BC */ bnez   $a2, .L15F0
/* 15C0 */ or     $a0, $zero, $zero
/* 15C4 */ lw     $v0, GOT_bss($gp)
/* 15C8 */ lui    $at, 0x3F80
/* 15CC */ mtc1   $at, $f6
/* 15D0 */ addiu  $a2, $v0, %lo(bss_0)
/* 15D4 */ swc1   $f0, 0xC($a2)
/* 15D8 */ swc1   $f0, 0x10($a2)
/* 15DC */ swc1   $f0, 0x14($a2)
/* 15E0 */ sh     $zero, 0x0($a2)
/* 15E4 */ sh     $zero, 0x2($a2)
/* 15E8 */ sh     $zero, 0x4($a2)
/* 15EC */ swc1   $f6, 0x8($a2)
.L15F0:
/* 15F0 */ lui    $at, 0x4140
/* 15F4 */ mtc1   $at, $f4
/* 15F8 */ lwc1   $f16, 0x10($a2)
/* 15FC */ lw     $at, GOT_ro($gp)
/* 1600 */ lw     $t9, GOT_func_800155C4($gp)
/* 1604 */ sub.s  $f10, $f16, $f4
/* 1608 */ lwc1   $f8, %lo(ro_114)($at)
/* 160C */ sw     $a2, 0xD0($sp)
/* 1610 */ addiu  $a1, $zero, 0x3
/* 1614 */ swc1   $f10, 0x98($sp)
/* 1618 */ jalr   $t9
/* 161C */ swc1   $f8, 0x8C($sp)
/* 1620 */ lw     $gp, 0x28($sp)
/* 1624 */ beqz   $v0, .L1650
/* 1628 */ lw     $a2, 0xD0($sp)
/* 162C */ addiu  $at, $zero, 0x1
/* 1630 */ beq    $v0, $at, .L169C
/* 1634 */ addiu  $at, $zero, 0x2
/* 1638 */ beq    $v0, $at, .L16F0
/* 163C */ addiu  $at, $zero, 0x3
/* 1640 */ beql   $v0, $at, .L1740
/* 1644 */ lwc1   $f6, 0x14($a2)
/* 1648 */ b      .L1788
/* 164C */ nop
.L1650:
/* 1650 */ lwc1   $f18, 0xC($a2)
/* 1654 */ lw     $t9, GOT_func_800155C4($gp)
/* 1658 */ swc1   $f18, 0x94($sp)
/* 165C */ lwc1   $f0, 0x14($a2)
/* 1660 */ neg.s  $f6, $f0
/* 1664 */ trunc.w.s $f4, $f0
/* 1668 */ trunc.w.s $f16, $f6
/* 166C */ mfc1   $a1, $f4
/* 1670 */ mfc1   $a0, $f16
/* 1674 */ sll    $t6, $a1, 16
/* 1678 */ sra    $a1, $t6, 16
/* 167C */ sll    $t3, $a0, 16
/* 1680 */ jalr   $t9
/* 1684 */ sra    $a0, $t3, 16
/* 1688 */ mtc1   $v0, $f10
/* 168C */ lw     $gp, 0x28($sp)
/* 1690 */ cvt.s.w $f8, $f10
/* 1694 */ b      .L1788
/* 1698 */ swc1   $f8, 0x9C($sp)
.L169C:
/* 169C */ lwc1   $f18, 0xC($a2)
/* 16A0 */ neg.s  $f6, $f18
/* 16A4 */ swc1   $f6, 0x94($sp)
/* 16A8 */ lwc1   $f0, 0x14($a2)
/* 16AC */ neg.s  $f16, $f0
/* 16B0 */ trunc.w.s $f10, $f0
/* 16B4 */ trunc.w.s $f4, $f16
/* 16B8 */ mfc1   $a1, $f10
/* 16BC */ mfc1   $a0, $f4
/* 16C0 */ sll    $t2, $a1, 16
/* 16C4 */ sra    $a1, $t2, 16
/* 16C8 */ sll    $t9, $a0, 16
/* 16CC */ sra    $a0, $t9, 16
/* 16D0 */ lw     $t9, GOT_func_800155C4($gp)
/* 16D4 */ jalr   $t9
/* 16D8 */ nop
/* 16DC */ mtc1   $v0, $f8
/* 16E0 */ lw     $gp, 0x28($sp)
/* 16E4 */ cvt.s.w $f18, $f8
/* 16E8 */ b      .L1788
/* 16EC */ swc1   $f18, 0x9C($sp)
.L16F0:
/* 16F0 */ lwc1   $f6, 0x14($a2)
/* 16F4 */ lw     $t9, GOT_func_800155C4($gp)
/* 16F8 */ swc1   $f6, 0x9C($sp)
/* 16FC */ lwc1   $f0, 0xC($a2)
/* 1700 */ neg.s  $f16, $f0
/* 1704 */ trunc.w.s $f10, $f0
/* 1708 */ trunc.w.s $f4, $f16
/* 170C */ mfc1   $a1, $f10
/* 1710 */ mfc1   $a0, $f4
/* 1714 */ sll    $t8, $a1, 16
/* 1718 */ sra    $a1, $t8, 16
/* 171C */ sll    $t5, $a0, 16
/* 1720 */ jalr   $t9
/* 1724 */ sra    $a0, $t5, 16
/* 1728 */ mtc1   $v0, $f8
/* 172C */ lw     $gp, 0x28($sp)
/* 1730 */ cvt.s.w $f18, $f8
/* 1734 */ b      .L1788
/* 1738 */ swc1   $f18, 0x94($sp)
/* 173C */ lwc1   $f6, 0x14($a2)
.L1740:
/* 1740 */ lw     $t9, GOT_func_800155C4($gp)
/* 1744 */ neg.s  $f16, $f6
/* 1748 */ swc1   $f16, 0x9C($sp)
/* 174C */ lwc1   $f0, 0xC($a2)
/* 1750 */ neg.s  $f4, $f0
/* 1754 */ trunc.w.s $f8, $f0
/* 1758 */ trunc.w.s $f10, $f4
/* 175C */ mfc1   $a1, $f8
/* 1760 */ mfc1   $a0, $f10
/* 1764 */ sll    $t4, $a1, 16
/* 1768 */ sra    $a1, $t4, 16
/* 176C */ sll    $t1, $a0, 16
/* 1770 */ jalr   $t9
/* 1774 */ sra    $a0, $t1, 16
/* 1778 */ mtc1   $v0, $f18
/* 177C */ lw     $gp, 0x28($sp)
/* 1780 */ cvt.s.w $f6, $f18
/* 1784 */ swc1   $f6, 0x94($sp)
.L1788:
/* 1788 */ lw     $t9, GOT_func_800155C4($gp)
/* 178C */ addiu  $a0, $zero, 0x50
/* 1790 */ addiu  $a1, $zero, 0x64
/* 1794 */ jalr   $t9
/* 1798 */ nop
/* 179C */ lw     $gp, 0x28($sp)
/* 17A0 */ mtc1   $v0, $f16
/* 17A4 */ addiu  $a0, $zero, 0x1E
/* 17A8 */ lw     $at, GOT_ro($gp)
/* 17AC */ cvt.s.w $f4, $f16
/* 17B0 */ lw     $t9, GOT_func_800155C4($gp)
/* 17B4 */ lwc1   $f10, %lo(ro_118)($at)
/* 17B8 */ addiu  $a1, $zero, 0x32
/* 17BC */ mul.s  $f8, $f4, $f10
/* 17C0 */ jalr   $t9
/* 17C4 */ swc1   $f8, 0x8C($sp)
/* 17C8 */ lw     $gp, 0x28($sp)
/* 17CC */ mtc1   $v0, $f18
/* 17D0 */ addiu  $t6, $zero, 0x96
/* 17D4 */ lw     $at, GOT_ro($gp)
/* 17D8 */ cvt.s.w $f6, $f18
/* 17DC */ addiu  $t7, $zero, 0xFF
/* 17E0 */ lwc1   $f16, %lo(ro_11C)($at)
/* 17E4 */ lui    $a3, 0x8008
/* 17E8 */ addiu  $t8, $zero, 0x60
/* 17EC */ sw     $t6, 0x6C($sp)
/* 17F0 */ mul.s  $f4, $f6, $f16
/* 17F4 */ sb     $t7, 0xC4($sp)
/* 17F8 */ ori    $a3, $a3, 0x110
/* 17FC */ sh     $t8, 0xA6($sp)
/* 1800 */ b      .L1F84
/* 1804 */ swc1   $f4, 0xA0($sp)
.L1808:
/* 1808 */ lw     $t9, GOT_func_800155C4($gp)
/* 180C */ addiu  $a0, $zero, -0xBB8
/* 1810 */ addiu  $a1, $zero, 0xBB8
/* 1814 */ jalr   $t9
/* 1818 */ nop
/* 181C */ lw     $gp, 0x28($sp)
/* 1820 */ mtc1   $v0, $f10
/* 1824 */ addiu  $a0, $zero, -0xBB8
/* 1828 */ lw     $at, GOT_ro($gp)
/* 182C */ cvt.s.w $f8, $f10
/* 1830 */ lw     $t9, GOT_func_800155C4($gp)
/* 1834 */ lwc1   $f18, %lo(ro_120)($at)
/* 1838 */ lui    $at, 0x4348
/* 183C */ mtc1   $at, $f16
/* 1840 */ addiu  $a1, $zero, 0xBB8
/* 1844 */ mul.s  $f6, $f8, $f18
/* 1848 */ swc1   $f16, 0x98($sp)
/* 184C */ jalr   $t9
/* 1850 */ swc1   $f6, 0x94($sp)
/* 1854 */ lw     $gp, 0x28($sp)
/* 1858 */ mtc1   $v0, $f4
/* 185C */ addiu  $a0, $zero, 0x190
/* 1860 */ lw     $at, GOT_ro($gp)
/* 1864 */ cvt.s.w $f10, $f4
/* 1868 */ lw     $t9, GOT_func_800155C4($gp)
/* 186C */ lwc1   $f8, %lo(ro_124)($at)
/* 1870 */ addiu  $a1, $zero, 0x258
/* 1874 */ mul.s  $f18, $f10, $f8
/* 1878 */ jalr   $t9
/* 187C */ swc1   $f18, 0x9C($sp)
/* 1880 */ lw     $gp, 0x28($sp)
/* 1884 */ mtc1   $v0, $f6
/* 1888 */ addiu  $a0, $zero, -0x64
/* 188C */ lw     $at, GOT_ro($gp)
/* 1890 */ cvt.s.w $f16, $f6
/* 1894 */ lw     $t9, GOT_func_800155C4($gp)
/* 1898 */ lwc1   $f4, %lo(ro_128)($at)
/* 189C */ addiu  $a1, $zero, 0x64
/* 18A0 */ mul.s  $f10, $f16, $f4
/* 18A4 */ jalr   $t9
/* 18A8 */ swc1   $f10, 0x8C($sp)
/* 18AC */ lw     $gp, 0x28($sp)
/* 18B0 */ mtc1   $v0, $f8
/* 18B4 */ addiu  $a0, $zero, -0x64
/* 18B8 */ lw     $at, GOT_ro($gp)
/* 18BC */ cvt.s.w $f18, $f8
/* 18C0 */ lw     $t9, GOT_func_800155C4($gp)
/* 18C4 */ lwc1   $f6, %lo(ro_12C)($at)
/* 18C8 */ addiu  $a1, $zero, 0x64
/* 18CC */ mul.s  $f16, $f18, $f6
/* 18D0 */ jalr   $t9
/* 18D4 */ swc1   $f16, 0x88($sp)
/* 18D8 */ lw     $gp, 0x28($sp)
/* 18DC */ mtc1   $v0, $f4
/* 18E0 */ or     $a0, $zero, $zero
/* 18E4 */ lw     $at, GOT_ro($gp)
/* 18E8 */ cvt.s.w $f10, $f4
/* 18EC */ lw     $t9, GOT_func_800155C4($gp)
/* 18F0 */ lwc1   $f8, %lo(ro_130)($at)
/* 18F4 */ addiu  $a1, $zero, 0xA
/* 18F8 */ mul.s  $f18, $f10, $f8
/* 18FC */ jalr   $t9
/* 1900 */ swc1   $f18, 0x90($sp)
/* 1904 */ lw     $gp, 0x28($sp)
/* 1908 */ mtc1   $v0, $f6
/* 190C */ addiu  $t9, $zero, 0xB4
/* 1910 */ lw     $at, GOT_ro($gp)
/* 1914 */ cvt.s.w $f16, $f6
/* 1918 */ addiu  $t0, $zero, 0xFF
/* 191C */ lwc1   $f4, %lo(ro_134)($at)
/* 1920 */ lw     $at, GOT_ro($gp)
/* 1924 */ lui    $t1, 0x10
/* 1928 */ addiu  $t2, $zero, 0xE7
/* 192C */ mul.s  $f10, $f16, $f4
/* 1930 */ lwc1   $f8, %lo(ro_138)($at)
/* 1934 */ sw     $t9, 0x6C($sp)
/* 1938 */ sb     $t0, 0xC4($sp)
/* 193C */ lui    $a3, 0x8008
/* 1940 */ sw     $t1, 0xAC($sp)
/* 1944 */ sh     $t2, 0xA6($sp)
/* 1948 */ add.s  $f18, $f10, $f8
/* 194C */ b      .L1F84
/* 1950 */ swc1   $f18, 0xA0($sp)
.L1954:
/* 1954 */ lw     $t9, GOT_func_800155C4($gp)
/* 1958 */ addiu  $a0, $zero, 0x1
/* 195C */ addiu  $a1, $zero, 0x5
/* 1960 */ jalr   $t9
/* 1964 */ nop
/* 1968 */ mtc1   $v0, $f6
/* 196C */ lw     $gp, 0x28($sp)
/* 1970 */ addiu  $a0, $zero, 0xA
/* 1974 */ cvt.s.w $f16, $f6
/* 1978 */ lw     $t9, GOT_func_800155C4($gp)
/* 197C */ addiu  $a1, $zero, 0x14
/* 1980 */ jalr   $t9
/* 1984 */ swc1   $f16, 0x98($sp)
/* 1988 */ lw     $gp, 0x28($sp)
/* 198C */ mtc1   $v0, $f4
/* 1990 */ or     $a0, $zero, $zero
/* 1994 */ lw     $at, GOT_ro($gp)
/* 1998 */ cvt.s.w $f10, $f4
/* 199C */ lw     $t9, GOT_func_800155C4($gp)
/* 19A0 */ lwc1   $f8, %lo(ro_13C)($at)
/* 19A4 */ addiu  $a1, $zero, 0xA
/* 19A8 */ mul.s  $f18, $f10, $f8
/* 19AC */ jalr   $t9
/* 19B0 */ swc1   $f18, 0x8C($sp)
/* 19B4 */ lw     $gp, 0x28($sp)
/* 19B8 */ mtc1   $v0, $f6
/* 19BC */ addiu  $a0, $zero, 0x73
/* 19C0 */ lw     $at, GOT_ro($gp)
/* 19C4 */ cvt.s.w $f16, $f6
/* 19C8 */ lw     $t9, GOT_func_800155C4($gp)
/* 19CC */ lwc1   $f4, %lo(ro_140)($at)
/* 19D0 */ lw     $at, GOT_ro($gp)
/* 19D4 */ addiu  $a1, $zero, 0x8C
/* 19D8 */ mul.s  $f10, $f16, $f4
/* 19DC */ lwc1   $f8, %lo(ro_144)($at)
/* 19E0 */ add.s  $f0, $f10, $f8
/* 19E4 */ add.s  $f18, $f0, $f0
/* 19E8 */ jalr   $t9
/* 19EC */ swc1   $f18, 0xA0($sp)
/* 19F0 */ addiu  $t3, $zero, 0xFF
/* 19F4 */ lui    $a3, 0x8048
/* 19F8 */ addiu  $t4, $zero, 0x47
/* 19FC */ lw     $gp, 0x28($sp)
/* 1A00 */ sw     $v0, 0x6C($sp)
/* 1A04 */ sb     $t3, 0xC4($sp)
/* 1A08 */ ori    $a3, $a3, 0x200
/* 1A0C */ b      .L1F84
/* 1A10 */ sh     $t4, 0xA6($sp)
.L1A14:
/* 1A14 */ bnez   $a2, .L1A48
/* 1A18 */ nop
/* 1A1C */ lw     $v0, GOT_bss($gp)
/* 1A20 */ lui    $at, 0x3F80
/* 1A24 */ mtc1   $at, $f6
/* 1A28 */ addiu  $v0, $v0, %lo(bss_0)
/* 1A2C */ swc1   $f0, 0xC($v0)
/* 1A30 */ swc1   $f0, 0x10($v0)
/* 1A34 */ swc1   $f0, 0x14($v0)
/* 1A38 */ sh     $zero, 0x0($v0)
/* 1A3C */ sh     $zero, 0x2($v0)
/* 1A40 */ sh     $zero, 0x4($v0)
/* 1A44 */ swc1   $f6, 0x8($v0)
.L1A48:
/* 1A48 */ lw     $t9, GOT_func_800155C4($gp)
/* 1A4C */ addiu  $a0, $zero, -0x5
/* 1A50 */ addiu  $a1, $zero, 0x5
/* 1A54 */ jalr   $t9
/* 1A58 */ nop
/* 1A5C */ mtc1   $v0, $f16
/* 1A60 */ lw     $gp, 0x28($sp)
/* 1A64 */ addiu  $a0, $zero, 0x1
/* 1A68 */ cvt.s.w $f4, $f16
/* 1A6C */ lw     $t9, GOT_func_800155C4($gp)
/* 1A70 */ addiu  $a1, $zero, 0x5
/* 1A74 */ jalr   $t9
/* 1A78 */ swc1   $f4, 0x94($sp)
/* 1A7C */ mtc1   $v0, $f10
/* 1A80 */ lw     $gp, 0x28($sp)
/* 1A84 */ addiu  $a0, $zero, -0x5
/* 1A88 */ cvt.s.w $f8, $f10
/* 1A8C */ lw     $t9, GOT_func_800155C4($gp)
/* 1A90 */ addiu  $a1, $zero, 0x5
/* 1A94 */ jalr   $t9
/* 1A98 */ swc1   $f8, 0x98($sp)
/* 1A9C */ mtc1   $v0, $f18
/* 1AA0 */ lw     $gp, 0x28($sp)
/* 1AA4 */ or     $a0, $zero, $zero
/* 1AA8 */ cvt.s.w $f6, $f18
/* 1AAC */ lw     $t9, GOT_func_800155C4($gp)
/* 1AB0 */ addiu  $a1, $zero, 0x258
/* 1AB4 */ jalr   $t9
/* 1AB8 */ swc1   $f6, 0x9C($sp)
/* 1ABC */ lw     $gp, 0x28($sp)
/* 1AC0 */ mtc1   $v0, $f16
/* 1AC4 */ or     $a0, $zero, $zero
/* 1AC8 */ lw     $at, GOT_ro($gp)
/* 1ACC */ cvt.s.w $f4, $f16
/* 1AD0 */ lw     $t9, GOT_func_800155C4($gp)
/* 1AD4 */ lwc1   $f10, %lo(ro_148)($at)
/* 1AD8 */ lw     $at, GOT_ro($gp)
/* 1ADC */ addiu  $a1, $zero, 0xC8
/* 1AE0 */ mul.s  $f8, $f4, $f10
/* 1AE4 */ lwc1   $f18, %lo(ro_14C)($at)
/* 1AE8 */ add.s  $f6, $f8, $f18
/* 1AEC */ jalr   $t9
/* 1AF0 */ swc1   $f6, 0x50($sp)
/* 1AF4 */ lw     $gp, 0x28($sp)
/* 1AF8 */ mtc1   $v0, $f16
/* 1AFC */ lw     $t5, 0xC8($sp)
/* 1B00 */ lw     $at, GOT_ro($gp)
/* 1B04 */ cvt.s.w $f4, $f16
/* 1B08 */ lw     $t9, GOT_func_80016110($gp)
/* 1B0C */ lwc1   $f10, %lo(ro_150)($at)
/* 1B10 */ lui    $at, 0x3F80
/* 1B14 */ mtc1   $at, $f18
/* 1B18 */ mul.s  $f8, $f4, $f10
/* 1B1C */ add.s  $f6, $f8, $f18
/* 1B20 */ swc1   $f6, 0x8C($sp)
/* 1B24 */ jalr   $t9
/* 1B28 */ lh     $a0, 0x0($t5)
/* 1B2C */ lw     $gp, 0x28($sp)
/* 1B30 */ lw     $t6, 0xC8($sp)
/* 1B34 */ swc1   $f0, 0x88($sp)
/* 1B38 */ lw     $t9, GOT_func_80016144($gp)
/* 1B3C */ lh     $a0, 0x0($t6)
/* 1B40 */ jalr   $t9
/* 1B44 */ nop
/* 1B48 */ lw     $gp, 0x28($sp)
/* 1B4C */ swc1   $f0, 0x90($sp)
/* 1B50 */ or     $a0, $zero, $zero
/* 1B54 */ lw     $t9, GOT_func_800155C4($gp)
/* 1B58 */ addiu  $a1, $zero, 0x14
/* 1B5C */ jalr   $t9
/* 1B60 */ nop
/* 1B64 */ lw     $gp, 0x28($sp)
/* 1B68 */ mtc1   $v0, $f16
/* 1B6C */ lwc1   $f2, 0x50($sp)
/* 1B70 */ lw     $at, GOT_ro($gp)
/* 1B74 */ cvt.s.w $f4, $f16
/* 1B78 */ lwc1   $f16, 0x88($sp)
/* 1B7C */ lwc1   $f10, %lo(ro_154)($at)
/* 1B80 */ lw     $at, GOT_ro($gp)
/* 1B84 */ lw     $t9, GOT_func_800155C4($gp)
/* 1B88 */ or     $a0, $zero, $zero
/* 1B8C */ mul.s  $f8, $f4, $f10
/* 1B90 */ lwc1   $f6, %lo(ro_158)($at)
/* 1B94 */ lwc1   $f10, 0x90($sp)
/* 1B98 */ addiu  $a1, $zero, 0xA
/* 1B9C */ mul.s  $f18, $f8, $f2
/* 1BA0 */ add.s  $f0, $f18, $f6
/* 1BA4 */ lwc1   $f18, 0x8C($sp)
/* 1BA8 */ mul.s  $f4, $f16, $f0
/* 1BAC */ nop
/* 1BB0 */ mul.s  $f8, $f10, $f0
/* 1BB4 */ nop
/* 1BB8 */ mul.s  $f6, $f18, $f2
/* 1BBC */ swc1   $f4, 0x88($sp)
/* 1BC0 */ swc1   $f8, 0x90($sp)
/* 1BC4 */ jalr   $t9
/* 1BC8 */ swc1   $f6, 0x8C($sp)
/* 1BCC */ lw     $gp, 0x28($sp)
/* 1BD0 */ mtc1   $v0, $f16
/* 1BD4 */ addiu  $a0, $zero, 0xB4
/* 1BD8 */ lw     $at, GOT_ro($gp)
/* 1BDC */ cvt.s.w $f4, $f16
/* 1BE0 */ lw     $t9, GOT_func_800155C4($gp)
/* 1BE4 */ lwc1   $f10, %lo(ro_15C)($at)
/* 1BE8 */ lw     $at, GOT_ro($gp)
/* 1BEC */ addiu  $a1, $zero, 0xC8
/* 1BF0 */ mul.s  $f8, $f4, $f10
/* 1BF4 */ lwc1   $f18, %lo(ro_160)($at)
/* 1BF8 */ add.s  $f6, $f8, $f18
/* 1BFC */ jalr   $t9
/* 1C00 */ swc1   $f6, 0xA0($sp)
/* 1C04 */ addiu  $t7, $zero, 0xFF
/* 1C08 */ lui    $a3, 0x300
/* 1C0C */ lui    $t8, 0x20
/* 1C10 */ addiu  $t9, $zero, 0x8F
/* 1C14 */ addiu  $t0, $zero, 0x20B
/* 1C18 */ lw     $gp, 0x28($sp)
/* 1C1C */ sw     $v0, 0x6C($sp)
/* 1C20 */ sb     $t7, 0xC4($sp)
/* 1C24 */ ori    $a3, $a3, 0x120
/* 1C28 */ sw     $t8, 0xAC($sp)
/* 1C2C */ sh     $t9, 0xA6($sp)
/* 1C30 */ b      .L1F84
/* 1C34 */ sw     $t0, 0x68($sp)
.L1C38:
/* 1C38 */ lw     $t9, GOT_func_800155C4($gp)
/* 1C3C */ addiu  $a0, $zero, 0x2
/* 1C40 */ addiu  $a1, $zero, 0x14
/* 1C44 */ jalr   $t9
/* 1C48 */ nop
/* 1C4C */ lw     $gp, 0x28($sp)
/* 1C50 */ mtc1   $v0, $f16
/* 1C54 */ lui    $a3, 0x18
/* 1C58 */ lw     $at, GOT_ro($gp)
/* 1C5C */ cvt.s.w $f4, $f16
/* 1C60 */ lw     $t9, GOT_func_800155C4($gp)
/* 1C64 */ lwc1   $f10, %lo(ro_164)($at)
/* 1C68 */ lw     $at, GOT_ro($gp)
/* 1C6C */ addiu  $t1, $zero, 0x1E
/* 1C70 */ addiu  $t2, $zero, 0x9B
/* 1C74 */ mul.s  $f8, $f4, $f10
/* 1C78 */ lwc1   $f18, %lo(ro_168)($at)
/* 1C7C */ ori    $a3, $a3, 0x100
/* 1C80 */ addiu  $t3, $zero, 0x5F
/* 1C84 */ ori    $t4, $zero, 0xFFFF
/* 1C88 */ sw     $t1, 0x6C($sp)
/* 1C8C */ sb     $t2, 0xC4($sp)
/* 1C90 */ swc1   $f8, 0x8C($sp)
/* 1C94 */ sh     $t3, 0xA6($sp)
/* 1C98 */ sh     $t4, 0xBC($sp)
/* 1C9C */ sw     $a3, 0xA8($sp)
/* 1CA0 */ or     $a0, $zero, $zero
/* 1CA4 */ ori    $a1, $zero, 0xC350
/* 1CA8 */ jalr   $t9
/* 1CAC */ swc1   $f18, 0xA0($sp)
/* 1CB0 */ lhu    $t6, 0xBC($sp)
/* 1CB4 */ addiu  $v1, $v0, 0x3CAF
/* 1CB8 */ andi   $t5, $v1, 0xFFFF
/* 1CBC */ addiu  $t7, $zero, 0x20
/* 1CC0 */ lw     $gp, 0x28($sp)
/* 1CC4 */ sh     $zero, 0xC0($sp)
/* 1CC8 */ sw     $t5, 0xB4($sp)
/* 1CCC */ sw     $zero, 0xB8($sp)
/* 1CD0 */ sw     $t7, 0xAC($sp)
/* 1CD4 */ sh     $t5, 0xBE($sp)
/* 1CD8 */ lw     $a3, 0xA8($sp)
/* 1CDC */ b      .L1F84
/* 1CE0 */ sw     $t6, 0xB0($sp)
.L1CE4:
/* 1CE4 */ lw     $t9, GOT_func_800155C4($gp)
/* 1CE8 */ addiu  $a0, $zero, -0x37
/* 1CEC */ addiu  $a1, $zero, 0x37
/* 1CF0 */ jalr   $t9
/* 1CF4 */ nop
/* 1CF8 */ mtc1   $v0, $f6
/* 1CFC */ lw     $gp, 0x28($sp)
/* 1D00 */ addiu  $a0, $zero, 0xA
/* 1D04 */ cvt.s.w $f16, $f6
/* 1D08 */ lw     $t9, GOT_func_800155C4($gp)
/* 1D0C */ addiu  $a1, $zero, 0xF
/* 1D10 */ jalr   $t9
/* 1D14 */ swc1   $f16, 0x94($sp)
/* 1D18 */ mtc1   $v0, $f4
/* 1D1C */ lw     $gp, 0x28($sp)
/* 1D20 */ addiu  $a0, $zero, -0x37
/* 1D24 */ cvt.s.w $f10, $f4
/* 1D28 */ lw     $t9, GOT_func_800155C4($gp)
/* 1D2C */ addiu  $a1, $zero, 0x37
/* 1D30 */ jalr   $t9
/* 1D34 */ swc1   $f10, 0x98($sp)
/* 1D38 */ mtc1   $v0, $f8
/* 1D3C */ lw     $gp, 0x28($sp)
/* 1D40 */ addiu  $a0, $zero, -0x8
/* 1D44 */ cvt.s.w $f18, $f8
/* 1D48 */ lw     $t9, GOT_func_800155C4($gp)
/* 1D4C */ addiu  $a1, $zero, 0x8
/* 1D50 */ jalr   $t9
/* 1D54 */ swc1   $f18, 0x9C($sp)
/* 1D58 */ lw     $gp, 0x28($sp)
/* 1D5C */ mtc1   $v0, $f6
/* 1D60 */ addiu  $a0, $zero, 0xA
/* 1D64 */ lw     $at, GOT_ro($gp)
/* 1D68 */ cvt.s.w $f16, $f6
/* 1D6C */ lw     $t9, GOT_func_800155C4($gp)
/* 1D70 */ lwc1   $f4, %lo(ro_16C)($at)
/* 1D74 */ addiu  $a1, $zero, 0x14
/* 1D78 */ mul.s  $f10, $f16, $f4
/* 1D7C */ jalr   $t9
/* 1D80 */ swc1   $f10, 0x88($sp)
/* 1D84 */ lw     $gp, 0x28($sp)
/* 1D88 */ mtc1   $v0, $f8
/* 1D8C */ addiu  $a0, $zero, -0x8
/* 1D90 */ lw     $at, GOT_ro($gp)
/* 1D94 */ cvt.s.w $f18, $f8
/* 1D98 */ lw     $t9, GOT_func_800155C4($gp)
/* 1D9C */ lwc1   $f6, %lo(ro_170)($at)
/* 1DA0 */ addiu  $a1, $zero, 0x8
/* 1DA4 */ mul.s  $f16, $f18, $f6
/* 1DA8 */ jalr   $t9
/* 1DAC */ swc1   $f16, 0x8C($sp)
/* 1DB0 */ lw     $gp, 0x28($sp)
/* 1DB4 */ mtc1   $v0, $f4
/* 1DB8 */ or     $a0, $zero, $zero
/* 1DBC */ lw     $at, GOT_ro($gp)
/* 1DC0 */ cvt.s.w $f10, $f4
/* 1DC4 */ lw     $t9, GOT_func_800155C4($gp)
/* 1DC8 */ lwc1   $f8, %lo(ro_174)($at)
/* 1DCC */ addiu  $a1, $zero, 0xA
/* 1DD0 */ mul.s  $f18, $f10, $f8
/* 1DD4 */ jalr   $t9
/* 1DD8 */ swc1   $f18, 0x90($sp)
/* 1DDC */ lw     $gp, 0x28($sp)
/* 1DE0 */ mtc1   $v0, $f6
/* 1DE4 */ addiu  $a0, $zero, 0x78
/* 1DE8 */ lw     $at, GOT_ro($gp)
/* 1DEC */ cvt.s.w $f16, $f6
/* 1DF0 */ lw     $t9, GOT_func_800155C4($gp)
/* 1DF4 */ lwc1   $f4, %lo(ro_178)($at)
/* 1DF8 */ lw     $at, GOT_ro($gp)
/* 1DFC */ addiu  $a1, $zero, 0x8C
/* 1E00 */ mul.s  $f10, $f16, $f4
/* 1E04 */ lwc1   $f8, %lo(ro_17C)($at)
/* 1E08 */ add.s  $f18, $f10, $f8
/* 1E0C */ jalr   $t9
/* 1E10 */ swc1   $f18, 0xA0($sp)
/* 1E14 */ addiu  $t8, $zero, 0xFF
/* 1E18 */ addiu  $t9, $zero, 0x20B
/* 1E1C */ lui    $t0, 0x20
/* 1E20 */ lui    $a3, 0x100
/* 1E24 */ addiu  $t1, $zero, 0x8F
/* 1E28 */ lw     $gp, 0x28($sp)
/* 1E2C */ sw     $v0, 0x6C($sp)
/* 1E30 */ sb     $t8, 0xC4($sp)
/* 1E34 */ sw     $t9, 0x68($sp)
/* 1E38 */ sw     $t0, 0xAC($sp)
/* 1E3C */ ori    $a3, $a3, 0x1100
/* 1E40 */ b      .L1F84
/* 1E44 */ sh     $t1, 0xA6($sp)
.L1E48:
/* 1E48 */ lw     $t9, GOT_func_800155C4($gp)
/* 1E4C */ addiu  $a0, $zero, -0x32
/* 1E50 */ addiu  $a1, $zero, 0x32
/* 1E54 */ jalr   $t9
/* 1E58 */ nop
/* 1E5C */ lw     $gp, 0x28($sp)
/* 1E60 */ mtc1   $v0, $f6
/* 1E64 */ addiu  $a0, $zero, -0xA
/* 1E68 */ lw     $at, GOT_ro($gp)
/* 1E6C */ cvt.s.w $f16, $f6
/* 1E70 */ lw     $t9, GOT_func_800155C4($gp)
/* 1E74 */ lwc1   $f4, %lo(ro_180)($at)
/* 1E78 */ addiu  $a1, $zero, 0xA
/* 1E7C */ mul.s  $f10, $f16, $f4
/* 1E80 */ jalr   $t9
/* 1E84 */ swc1   $f10, 0x88($sp)
/* 1E88 */ lw     $gp, 0x28($sp)
/* 1E8C */ mtc1   $v0, $f8
/* 1E90 */ addiu  $a0, $zero, -0x32
/* 1E94 */ lw     $at, GOT_ro($gp)
/* 1E98 */ cvt.s.w $f18, $f8
/* 1E9C */ lw     $t9, GOT_func_800155C4($gp)
/* 1EA0 */ lwc1   $f6, %lo(ro_184)($at)
/* 1EA4 */ addiu  $a1, $zero, 0x32
/* 1EA8 */ mul.s  $f16, $f18, $f6
/* 1EAC */ jalr   $t9
/* 1EB0 */ swc1   $f16, 0x8C($sp)
/* 1EB4 */ lw     $gp, 0x28($sp)
/* 1EB8 */ mtc1   $v0, $f4
/* 1EBC */ or     $a0, $zero, $zero
/* 1EC0 */ lw     $at, GOT_ro($gp)
/* 1EC4 */ cvt.s.w $f10, $f4
/* 1EC8 */ lw     $t9, GOT_func_800155C4($gp)
/* 1ECC */ lwc1   $f8, %lo(ro_188)($at)
/* 1ED0 */ addiu  $a1, $zero, 0x190
/* 1ED4 */ mul.s  $f18, $f10, $f8
/* 1ED8 */ jalr   $t9
/* 1EDC */ swc1   $f18, 0x90($sp)
/* 1EE0 */ lw     $gp, 0x28($sp)
/* 1EE4 */ mtc1   $v0, $f6
/* 1EE8 */ addiu  $a0, $zero, 0xF
/* 1EEC */ lw     $at, GOT_ro($gp)
/* 1EF0 */ cvt.s.w $f16, $f6
/* 1EF4 */ lw     $t9, GOT_func_800155C4($gp)
/* 1EF8 */ lwc1   $f4, %lo(ro_18C)($at)
/* 1EFC */ addiu  $a1, $zero, 0x19
/* 1F00 */ mul.s  $f10, $f16, $f4
/* 1F04 */ jalr   $t9
/* 1F08 */ swc1   $f10, 0x98($sp)
/* 1F0C */ lw     $gp, 0x28($sp)
/* 1F10 */ mtc1   $v0, $f8
/* 1F14 */ mtc1   $zero, $f0
/* 1F18 */ lw     $at, GOT_ro($gp)
/* 1F1C */ cvt.s.w $f18, $f8
/* 1F20 */ lui    $t3, 0x4
/* 1F24 */ lwc1   $f6, %lo(ro_190)($at)
/* 1F28 */ lui    $at, 0x3F80
/* 1F2C */ mtc1   $at, $f4
/* 1F30 */ addiu  $t2, $zero, 0x64
/* 1F34 */ mul.s  $f16, $f18, $f6
/* 1F38 */ lui    $a3, 0x4A
/* 1F3C */ ori    $t3, $t3, 0x8
/* 1F40 */ addiu  $t4, $zero, 0x46
/* 1F44 */ addiu  $t5, $zero, 0xE0
/* 1F48 */ sw     $t2, 0x6C($sp)
/* 1F4C */ ori    $a3, $a3, 0x104
/* 1F50 */ swc1   $f16, 0xA0($sp)
/* 1F54 */ sw     $t3, 0xAC($sp)
/* 1F58 */ sh     $t4, 0x70($sp)
/* 1F5C */ sh     $zero, 0x72($sp)
/* 1F60 */ sh     $zero, 0x74($sp)
/* 1F64 */ sh     $t5, 0xA6($sp)
/* 1F68 */ swc1   $f0, 0x7C($sp)
/* 1F6C */ swc1   $f0, 0x80($sp)
/* 1F70 */ swc1   $f0, 0x84($sp)
/* 1F74 */ b      .L1F84
/* 1F78 */ swc1   $f4, 0x78($sp)
.L1F7C:
/* 1F7C */ b      .L204C
/* 1F80 */ addiu  $v0, $zero, -0x1
.L1F84:
/* 1F84 */ lw     $t6, 0xD4($sp)
/* 1F88 */ or     $a3, $a3, $t6
/* 1F8C */ andi   $v0, $a3, 0x1
/* 1F90 */ beqz   $v0, .L1FB0
/* 1F94 */ sw     $a3, 0xA8($sp)
/* 1F98 */ andi   $t7, $a3, 0x2
/* 1F9C */ beqz   $t7, .L1FB0
/* 1FA0 */ sw     $a3, 0xA8($sp)
/* 1FA4 */ xori   $t8, $a3, 0x2
/* 1FA8 */ andi   $v0, $t8, 0x1
/* 1FAC */ sw     $t8, 0xA8($sp)
.L1FB0:
/* 1FB0 */ beqz   $v0, .L2028
/* 1FB4 */ lw     $t9, 0x38($sp)
/* 1FB8 */ beqz   $t9, .L1FF4
/* 1FBC */ lw     $t0, 0x64($sp)
/* 1FC0 */ lwc1   $f10, 0x94($sp)
/* 1FC4 */ lwc1   $f8, 0x7C($sp)
/* 1FC8 */ lwc1   $f6, 0x98($sp)
/* 1FCC */ lwc1   $f16, 0x80($sp)
/* 1FD0 */ add.s  $f18, $f10, $f8
/* 1FD4 */ lwc1   $f8, 0x84($sp)
/* 1FD8 */ lwc1   $f10, 0x9C($sp)
/* 1FDC */ add.s  $f4, $f6, $f16
/* 1FE0 */ swc1   $f18, 0x94($sp)
/* 1FE4 */ add.s  $f18, $f10, $f8
/* 1FE8 */ swc1   $f4, 0x98($sp)
/* 1FEC */ b      .L2028
/* 1FF0 */ swc1   $f18, 0x9C($sp)
.L1FF4:
/* 1FF4 */ beqz   $t0, .L2028
/* 1FF8 */ lwc1   $f6, 0x94($sp)
/* 1FFC */ lwc1   $f16, 0x18($t0)
/* 2000 */ lwc1   $f10, 0x98($sp)
/* 2004 */ add.s  $f4, $f6, $f16
/* 2008 */ lwc1   $f6, 0x9C($sp)
/* 200C */ swc1   $f4, 0x94($sp)
/* 2010 */ lwc1   $f8, 0x1C($t0)
/* 2014 */ add.s  $f18, $f10, $f8
/* 2018 */ swc1   $f18, 0x98($sp)
/* 201C */ lwc1   $f16, 0x20($t0)
/* 2020 */ add.s  $f4, $f6, $f16
/* 2024 */ swc1   $f4, 0x9C($sp)
.L2028:
/* 2028 */ lw     $t1, GOT_D_8008C9B4($gp)
/* 202C */ addiu  $a0, $sp, 0x64
/* 2030 */ addiu  $a1, $zero, -0x1
/* 2034 */ lw     $t1, 0x0($t1)
/* 2038 */ lw     $t2, 0x0($t1)
/* 203C */ lw     $t9, 0x8($t2)  # D_8008C9B4[1]
/* 2040 */ jalr   $t9
/* 2044 */ nop
/* 2048 */ lw     $gp, 0x28($sp)
.L204C:
/* 204C */ lw     $ra, 0x2C($sp)
/* 2050 */ addiu  $sp, $sp, 0xC8
/* 2054 */ jr     $ra
/* 2058 */ nop
/* 205C */ nop

dll_rodata
jtbl_0:
    .gpword .L16C
    .gpword .L2D4
    .gpword .L43C
    .gpword .L4B8
    .gpword .L548
    .gpword .L62C
    .gpword .L7B0
    .gpword .L930
    .gpword .L960
    .gpword .L988
    .gpword .LAAC
    .gpword .LBC8
    .gpword .LC04
    .gpword .LC88
    .gpword .LD68
    .gpword .LE74
    .gpword .L1064
    .gpword .L129C
    .gpword .L15BC
    .gpword .L1F7C
    .gpword .L1808
    .gpword .L1954
    .gpword .L1A14
    .gpword .L1C38
    .gpword .L1CE4
    .gpword .L1E48
ro_68:
    .word 0x3DCCCCCD  # 0.1f
ro_6C:
    .word 0x3DCCCCCD  # 0.1f
ro_70:
    .word 0x3DCCCCCD  # 0.1f
ro_74:
    .word 0x3A378034  # 0.0007f
ro_78:
    .word 0x3DCCCCCD  # 0.1f
ro_7C:
    .word 0x3DCCCCCD  # 0.1f
ro_80:
    .word 0x3DCCCCCD  # 0.1f
ro_84:
    .word 0x3B449BA6  # 0.003f
ro_88:
    .word 0x3966AFCD  # 0.00022f
ro_8C:
    .word 0x3CF5C28F  # 0.03f
ro_90:
    .word 0x3CF5C28F  # 0.03f
ro_94:
    .word 0x3CF5C28F  # 0.03f
ro_98:
    .word 0x3DCCCCCD  # 0.1f
ro_9C:
    .word 0x3DCCCCCD  # 0.1f
ro_A0:
    .word 0x3AC49BA6  # 0.0015f
ro_A4:
    .word 0x3DCCCCCD  # 0.1f
ro_A8:
    .word 0x3DCCCCCD  # 0.1f
ro_AC:
    .word 0x3C9BA5E3  # 0.019f
ro_B0:
    .word 0x3851B717  # 5e-05f
ro_B4:
    .word 0x3D0F5C29  # 0.035f
ro_B8:
    .word 0x3CF5C28F  # 0.03f
ro_BC:
    .word 0x3B03126F  # 0.002f
ro_C0:
    .word 0x3B03126F  # 0.002f
ro_C4:
    .word 0x3B03126F  # 0.002f
ro_C8:
    .word 0x3CA3D70A  # 0.02f
ro_CC:
    .word 0x3CF5C28F  # 0.03f
ro_D0:
    .word 0x3951B717  # 0.0002f
ro_D4:
    .word 0x3A77B9E0  # 0.000945f
ro_D8:
    .word 0x3B16BB99  # 0.0023f
ro_DC:
    .word 0x399D4952  # 0.0003f
ro_E0:
    .word 0x3CF5C28F  # 0.03f
ro_E4:
    .word 0x3A83126F  # 0.001f
ro_E8:
    .word 0x3D0F5C29  # 0.035f
ro_EC:
    .word 0x38D1B717  # 0.0001f
ro_F0:
    .word 0x3AC49BA6  # 0.0015f
ro_F4:
    .word 0x3BA3D70A  # 0.005f
ro_F8:
    .word 0x3C23D70A  # 0.01f
ro_FC:
    .word 0x3BA3D70A  # 0.005f
ro_100:
    .word 0x3B9374BC  # 0.0045f
ro_104:
    .word 0x37A7C5AC  # 2e-05f
ro_108:
    .word 0x3BA3D70A  # 0.005f
ro_10C:
    .word 0x3B9374BC  # 0.0045f
ro_110:
    .word 0x3951B717  # 0.0002f
ro_114:
    .word 0x3BA3D70A  # 0.005f
ro_118:
    .word 0x3B23D70A  # 0.0025f
ro_11C:
    .word 0x39D1B717  # 0.0004f
ro_120:
    .word 0x3DCCCCCD  # 0.1f
ro_124:
    .word 0x3DCCCCCD  # 0.1f
ro_128:
    .word 0xBB449BA6  # -0.003f
ro_12C:
    .word 0x399D4952  # 0.0003f
ro_130:
    .word 0x399D4952  # 0.0003f
ro_134:
    .word 0x38D1B717  # 0.0001f
ro_138:
    .word 0x3B656042  # 0.0035f
ro_13C:
    .word 0x3D23D70A  # 0.04f
ro_140:
    .word 0x3951B717  # 0.0002f
ro_144:
    .word 0x39DE8F6D  # 0.0004245f
ro_148:
    .word 0x3B449BA6  # 0.003f
ro_14C:
    .word 0x40133333  # 2.3f
ro_150:
    .word 0x3A83126F  # 0.001f
ro_154:
    .word 0x3C75C28F  # 0.015f
ro_158:
    .word 0x3DCCCCCD  # 0.1f
ro_15C:
    .word 0x387BA882  # 6e-05f
ro_160:
    .word 0x3B9D4952  # 0.0048f
ro_164:
    .word 0x3B03126F  # 0.002f
ro_168:
    .word 0x3C0A5CE6  # 0.008445f
ro_16C:
    .word 0x3C23D70A  # 0.01f
ro_170:
    .word 0x3DCCCCCD  # 0.1f
ro_174:
    .word 0x3C23D70A  # 0.01f
ro_178:
    .word 0x3951B717  # 0.0002f
ro_17C:
    .word 0x3B3DB1A7  # 0.0028945f
ro_180:
    .word 0x3BE56042  # 0.007f
ro_184:
    .word 0x3ADED289  # 0.0017f
ro_188:
    .word 0x3BE56042  # 0.007f
ro_18C:
    .word 0x3DCCCCCD  # 0.1f
ro_190:
    .word 0x399D4952  # 0.0003f
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000

dll_bss
bss_0: .space 0x20
