# DLL 39 (id 0x27): unk
# text 0x1120, rodata 0x110, data 0x60, bss 0x20
.include "dll.inc"

dll_header 3, 1, 1
dll_ctor   dll39_ctor
dll_dtor   dll39_dtor
dll_export dll39_func_18  # 0
dll_export dll39_func_194  # 1
dll_export dll39_func_20  # 2
dll_header_end

dll_got
got_import D_8008C958, 0x10
got_import D_8008C950, 0x14
got_import func_80016110, 0x18
got_import func_800155C4, 0x1C
got_import D_8008C9B4, 0x20
dll_gp_relocs
    .word dll39_func_20
    .word dll39_func_194
dll_data_relocs
dll_got_end

dll_text

glabel dll39_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel dll39_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel dll39_func_18
/* 0018 */ jr     $ra
/* 001C */ nop

# export 2
glabel dll39_func_20
/* 0020 */ lui    $gp, 0x0
/* 0024 */ ori    $gp, $gp, 0x0
/* 0028 */ nop
/* 002C */ lw     $v0, GOT_data($gp)
/* 0030 */ addiu  $sp, $sp, -0x20
/* 0034 */ lui    $at, 0x3F80
/* 0038 */ mtc1   $at, $f2
/* 003C */ sw     $ra, 0x1C($sp)
/* 0040 */ sw     $gp, 0x18($sp)
/* 0044 */ sw     $a0, 0x20($sp)
/* 0048 */ addiu  $v0, $v0, %lo(data_48)
/* 004C */ lw     $at, GOT_D_8008C958($gp)
/* 0050 */ lwc1   $f8, 0x0($v0)
/* 0054 */ lwc1   $f4, 0x0($at)
/* 0058 */ lw     $at, GOT_ro($gp)
/* 005C */ lwc1   $f6, %lo(ro_0)($at)
/* 0060 */ mul.s  $f0, $f4, $f6
/* 0064 */ add.s  $f10, $f8, $f0
/* 0068 */ swc1   $f10, 0x0($v0)
/* 006C */ lwc1   $f16, 0x0($v0)
/* 0070 */ c.lt.s $f2, $f16
/* 0074 */ nop
/* 0078 */ bc1f   .L8C
/* 007C */ nop
/* 0080 */ lw     $at, GOT_ro($gp)
/* 0084 */ lwc1   $f18, %lo(ro_4)($at)
/* 0088 */ swc1   $f18, 0x0($v0)
.L8C:
/* 008C */ lw     $v0, GOT_data($gp)
/* 0090 */ addiu  $v0, $v0, %lo(data_4C)
/* 0094 */ lwc1   $f4, 0x0($v0)
/* 0098 */ add.s  $f6, $f4, $f0
/* 009C */ swc1   $f6, 0x0($v0)
/* 00A0 */ lwc1   $f8, 0x0($v0)
/* 00A4 */ c.lt.s $f2, $f8
/* 00A8 */ nop
/* 00AC */ bc1f   .LC0
/* 00B0 */ nop
/* 00B4 */ lw     $at, GOT_ro($gp)
/* 00B8 */ lwc1   $f10, %lo(ro_8)($at)
/* 00BC */ swc1   $f10, 0x0($v0)
.LC0:
/* 00C0 */ lw     $t7, GOT_D_8008C950($gp)
/* 00C4 */ lw     $v1, GOT_data($gp)
/* 00C8 */ ori    $at, $zero, 0x8000
/* 00CC */ lbu    $t7, 0x0($t7)
/* 00D0 */ addiu  $v1, $v1, %lo(data_50)
/* 00D4 */ lw     $t6, 0x0($v1)
/* 00D8 */ sll    $t8, $t7, 2
/* 00DC */ subu   $t8, $t8, $t7
/* 00E0 */ sll    $t8, $t8, 3
/* 00E4 */ addu   $t8, $t8, $t7
/* 00E8 */ sll    $t8, $t8, 2
/* 00EC */ addu   $v0, $t6, $t8
/* 00F0 */ slt    $at, $v0, $at
/* 00F4 */ bnez   $at, .L104
/* 00F8 */ sw     $v0, 0x0($v1)
/* 00FC */ sw     $zero, 0x0($v1)
/* 0100 */ or     $v0, $zero, $zero
.L104:
/* 0104 */ lw     $t9, GOT_func_80016110($gp)
/* 0108 */ sll    $a0, $v0, 16
/* 010C */ sra    $t0, $a0, 16
/* 0110 */ jalr   $t9
/* 0114 */ or     $a0, $t0, $zero
/* 0118 */ lw     $gp, 0x18($sp)
/* 011C */ lw     $t2, GOT_D_8008C950($gp)
/* 0120 */ lw     $v1, GOT_data($gp)
/* 0124 */ lw     $at, GOT_data($gp)
/* 0128 */ lbu    $t2, 0x0($t2)
/* 012C */ addiu  $v1, $v1, %lo(data_54)
/* 0130 */ swc1   $f0, %lo(data_5C)($at)
/* 0134 */ sll    $t3, $t2, 2
/* 0138 */ subu   $t3, $t3, $t2
/* 013C */ lw     $t1, 0x0($v1)
/* 0140 */ sll    $t3, $t3, 3
/* 0144 */ addu   $t3, $t3, $t2
/* 0148 */ sll    $t3, $t3, 1
/* 014C */ ori    $at, $zero, 0x8000
/* 0150 */ addu   $v0, $t1, $t3
/* 0154 */ slt    $at, $v0, $at
/* 0158 */ bnez   $at, .L168
/* 015C */ sw     $v0, 0x0($v1)
/* 0160 */ sw     $zero, 0x0($v1)
/* 0164 */ or     $v0, $zero, $zero
.L168:
/* 0168 */ lw     $t9, GOT_func_80016110($gp)
/* 016C */ sll    $a0, $v0, 16
/* 0170 */ sra    $t5, $a0, 16
/* 0174 */ jalr   $t9
/* 0178 */ or     $a0, $t5, $zero
/* 017C */ lw     $gp, 0x18($sp)
/* 0180 */ lw     $ra, 0x1C($sp)
/* 0184 */ lw     $at, GOT_data($gp)
/* 0188 */ swc1   $f0, %lo(data_58)($at)
/* 018C */ jr     $ra
/* 0190 */ addiu  $sp, $sp, 0x20

# export 1
glabel dll39_func_194
/* 0194 */ lui    $gp, 0x0
/* 0198 */ ori    $gp, $gp, 0x0
/* 019C */ nop
/* 01A0 */ addiu  $sp, $sp, -0xA0
/* 01A4 */ lw     $v0, GOT_data($gp)
/* 01A8 */ lui    $at, 0x3F80
/* 01AC */ mtc1   $at, $f2
/* 01B0 */ sw     $ra, 0x1C($sp)
/* 01B4 */ sw     $gp, 0x18($sp)
/* 01B8 */ sw     $a1, 0xA4($sp)
/* 01BC */ sw     $a3, 0xAC($sp)
/* 01C0 */ addiu  $v0, $v0, %lo(data_40)
/* 01C4 */ lw     $at, GOT_ro($gp)
/* 01C8 */ lwc1   $f4, 0x0($v0)
/* 01CC */ lwc1   $f6, %lo(ro_C)($at)
/* 01D0 */ add.s  $f8, $f4, $f6
/* 01D4 */ swc1   $f8, 0x0($v0)
/* 01D8 */ lwc1   $f10, 0x0($v0)
/* 01DC */ c.lt.s $f2, $f10
/* 01E0 */ nop
/* 01E4 */ bc1f   .L1F8
/* 01E8 */ nop
/* 01EC */ lw     $at, GOT_ro($gp)
/* 01F0 */ lwc1   $f16, %lo(ro_10)($at)
/* 01F4 */ swc1   $f16, 0x0($v0)
.L1F8:
/* 01F8 */ lw     $v0, GOT_data($gp)
/* 01FC */ lw     $at, GOT_ro($gp)
/* 0200 */ addiu  $v0, $v0, %lo(data_44)
/* 0204 */ lwc1   $f18, 0x0($v0)
/* 0208 */ lwc1   $f4, %lo(ro_14)($at)
/* 020C */ add.s  $f6, $f18, $f4
/* 0210 */ swc1   $f6, 0x0($v0)
/* 0214 */ lwc1   $f8, 0x0($v0)
/* 0218 */ c.lt.s $f2, $f8
/* 021C */ nop
/* 0220 */ bc1f   .L234
/* 0224 */ nop
/* 0228 */ lw     $at, GOT_ro($gp)
/* 022C */ lwc1   $f10, %lo(ro_18)($at)
/* 0230 */ swc1   $f10, 0x0($v0)
.L234:
/* 0234 */ bnez   $a0, .L244
/* 0238 */ lw     $t6, 0xAC($sp)
/* 023C */ b      .L1104
/* 0240 */ addiu  $v0, $zero, -0x1
.L244:
/* 0244 */ lui    $at, 0x20
/* 0248 */ and    $t7, $t6, $at
/* 024C */ beqz   $t7, .L2A4
/* 0250 */ sw     $t7, 0x28($sp)
/* 0254 */ bnel   $a2, $zero, .L268
/* 0258 */ lwc1   $f16, 0xC($a2)
/* 025C */ b      .L1104
/* 0260 */ addiu  $v0, $zero, -0x1
/* 0264 */ lwc1   $f16, 0xC($a2)
.L268:
/* 0268 */ lb     $t2, 0xB3($sp)
/* 026C */ swc1   $f16, 0x54($sp)
/* 0270 */ lwc1   $f18, 0x10($a2)
/* 0274 */ swc1   $f18, 0x58($sp)
/* 0278 */ lwc1   $f4, 0x14($a2)
/* 027C */ swc1   $f4, 0x5C($sp)
/* 0280 */ lwc1   $f6, 0x8($a2)
/* 0284 */ swc1   $f6, 0x50($sp)
/* 0288 */ lh     $t8, 0x4($a2)
/* 028C */ sh     $t8, 0x4C($sp)
/* 0290 */ lh     $t9, 0x2($a2)
/* 0294 */ sh     $t9, 0x4A($sp)
/* 0298 */ lh     $t1, 0x0($a2)
/* 029C */ sb     $t2, 0x9E($sp)
/* 02A0 */ sh     $t1, 0x48($sp)
.L2A4:
/* 02A4 */ mtc1   $zero, $f0
/* 02A8 */ lw     $t3, 0xA4($sp)
/* 02AC */ addiu  $t4, $zero, -0x1
/* 02B0 */ addiu  $t5, $zero, 0xFF
/* 02B4 */ addiu  $t1, $t3, -0x41A
/* 02B8 */ ori    $t6, $zero, 0xFFFF
/* 02BC */ ori    $t7, $zero, 0xFFFF
/* 02C0 */ ori    $t0, $zero, 0xFFFF
/* 02C4 */ ori    $t8, $zero, 0xFFFF
/* 02C8 */ ori    $t9, $zero, 0xFFFF
/* 02CC */ ori    $a1, $zero, 0xFFFF
/* 02D0 */ sltiu  $at, $t1, 0x14
/* 02D4 */ sw     $zero, 0x84($sp)
/* 02D8 */ sw     $a0, 0x3C($sp)
/* 02DC */ sw     $zero, 0x44($sp)
/* 02E0 */ sw     $t4, 0x40($sp)
/* 02E4 */ sb     $t5, 0x9C($sp)
/* 02E8 */ sb     $zero, 0x9D($sp)
/* 02EC */ sh     $zero, 0x7E($sp)
/* 02F0 */ sh     $t6, 0x94($sp)
/* 02F4 */ sh     $t7, 0x96($sp)
/* 02F8 */ sw     $t8, 0x88($sp)
/* 02FC */ sw     $t9, 0x8C($sp)
/* 0300 */ sh     $zero, 0x7C($sp)
/* 0304 */ sw     $a1, 0x90($sp)
/* 0308 */ sh     $t0, 0x98($sp)
/* 030C */ sw     $zero, 0x80($sp)
/* 0310 */ sb     $t3, 0x9A($sp)
/* 0314 */ swc1   $f0, 0x6C($sp)
/* 0318 */ swc1   $f0, 0x70($sp)
/* 031C */ swc1   $f0, 0x74($sp)
/* 0320 */ swc1   $f0, 0x60($sp)
/* 0324 */ swc1   $f0, 0x64($sp)
/* 0328 */ swc1   $f0, 0x68($sp)
/* 032C */ beqz   $at, .L1034
/* 0330 */ swc1   $f0, 0x78($sp)
/* 0334 */ lw     $at, GOT_ro($gp)
/* 0338 */ sll    $t1, $t1, 2
/* 033C */ addu   $at, $at, $t1
/* 0340 */ lw     $t1, %lo(jtbl_1C)($at)
/* 0344 */ addu   $t1, $t1, $gp
/* 0348 */ jr     $t1
/* 034C */ nop
.L350:
/* 0350 */ bnez   $a2, .L37C
/* 0354 */ nop
/* 0358 */ lw     $v0, GOT_bss($gp)
/* 035C */ addiu  $a2, $v0, %lo(bss_0)
/* 0360 */ swc1   $f0, 0xC($a2)
/* 0364 */ swc1   $f0, 0x10($a2)
/* 0368 */ swc1   $f0, 0x14($a2)
/* 036C */ swc1   $f2, 0x8($a2)
/* 0370 */ sh     $zero, 0x0($a2)
/* 0374 */ sh     $zero, 0x2($a2)
/* 0378 */ sh     $zero, 0x4($a2)
.L37C:
/* 037C */ lw     $t9, GOT_func_800155C4($gp)
/* 0380 */ addiu  $a0, $zero, -0x28
/* 0384 */ addiu  $a1, $zero, 0x28
/* 0388 */ jalr   $t9
/* 038C */ sw     $a2, 0xA8($sp)
/* 0390 */ lw     $gp, 0x18($sp)
/* 0394 */ mtc1   $v0, $f8
/* 0398 */ addiu  $a0, $zero, 0xA
/* 039C */ lw     $at, GOT_ro($gp)
/* 03A0 */ cvt.s.w $f10, $f8
/* 03A4 */ lw     $t9, GOT_func_800155C4($gp)
/* 03A8 */ lwc1   $f16, %lo(ro_6C)($at)
/* 03AC */ addiu  $a1, $zero, 0x50
/* 03B0 */ mul.s  $f18, $f10, $f16
/* 03B4 */ jalr   $t9
/* 03B8 */ swc1   $f18, 0x60($sp)
/* 03BC */ lw     $gp, 0x18($sp)
/* 03C0 */ mtc1   $v0, $f4
/* 03C4 */ addiu  $a0, $zero, -0x28
/* 03C8 */ lw     $at, GOT_ro($gp)
/* 03CC */ cvt.s.w $f6, $f4
/* 03D0 */ lw     $t9, GOT_func_800155C4($gp)
/* 03D4 */ lwc1   $f8, %lo(ro_70)($at)
/* 03D8 */ addiu  $a1, $zero, 0x28
/* 03DC */ mul.s  $f10, $f6, $f8
/* 03E0 */ jalr   $t9
/* 03E4 */ swc1   $f10, 0x64($sp)
/* 03E8 */ lw     $gp, 0x18($sp)
/* 03EC */ mtc1   $v0, $f16
/* 03F0 */ addiu  $a0, $zero, 0x5
/* 03F4 */ lw     $at, GOT_ro($gp)
/* 03F8 */ cvt.s.w $f18, $f16
/* 03FC */ lw     $t9, GOT_func_800155C4($gp)
/* 0400 */ lwc1   $f4, %lo(ro_74)($at)
/* 0404 */ addiu  $a1, $zero, 0x19
/* 0408 */ mul.s  $f6, $f18, $f4
/* 040C */ jalr   $t9
/* 0410 */ swc1   $f6, 0x68($sp)
/* 0414 */ lw     $gp, 0x18($sp)
/* 0418 */ mtc1   $v0, $f8
/* 041C */ addiu  $a0, $zero, 0x122
/* 0420 */ lw     $at, GOT_ro($gp)
/* 0424 */ cvt.s.w $f10, $f8
/* 0428 */ lw     $t9, GOT_func_800155C4($gp)
/* 042C */ lwc1   $f16, %lo(ro_78)($at)
/* 0430 */ addiu  $a1, $zero, 0x15E
/* 0434 */ mul.s  $f18, $f10, $f16
/* 0438 */ jalr   $t9
/* 043C */ swc1   $f18, 0x78($sp)
/* 0440 */ lw     $gp, 0x18($sp)
/* 0444 */ addiu  $t2, $zero, 0xFF
/* 0448 */ sw     $v0, 0x44($sp)
/* 044C */ lw     $t9, GOT_func_800155C4($gp)
/* 0450 */ sb     $t2, 0x9C($sp)
/* 0454 */ or     $a0, $zero, $zero
/* 0458 */ jalr   $t9
/* 045C */ ori    $a1, $zero, 0xFFFF
/* 0460 */ lw     $gp, 0x18($sp)
/* 0464 */ sh     $v0, 0x48($sp)
/* 0468 */ or     $a0, $zero, $zero
/* 046C */ lw     $t9, GOT_func_800155C4($gp)
/* 0470 */ ori    $a1, $zero, 0xFFFF
/* 0474 */ jalr   $t9
/* 0478 */ nop
/* 047C */ lw     $gp, 0x18($sp)
/* 0480 */ sh     $v0, 0x4A($sp)
/* 0484 */ or     $a0, $zero, $zero
/* 0488 */ lw     $t9, GOT_func_800155C4($gp)
/* 048C */ ori    $a1, $zero, 0xFFFF
/* 0490 */ jalr   $t9
/* 0494 */ nop
/* 0498 */ lw     $gp, 0x18($sp)
/* 049C */ sh     $v0, 0x48($sp)
/* 04A0 */ addiu  $a0, $zero, 0xE6
/* 04A4 */ lw     $t9, GOT_func_800155C4($gp)
/* 04A8 */ addiu  $a1, $zero, 0x320
/* 04AC */ jalr   $t9
/* 04B0 */ nop
/* 04B4 */ mtc1   $v0, $f4
/* 04B8 */ lw     $gp, 0x18($sp)
/* 04BC */ addiu  $a0, $zero, 0xE6
/* 04C0 */ cvt.s.w $f6, $f4
/* 04C4 */ lw     $t9, GOT_func_800155C4($gp)
/* 04C8 */ addiu  $a1, $zero, 0x320
/* 04CC */ jalr   $t9
/* 04D0 */ swc1   $f6, 0x54($sp)
/* 04D4 */ mtc1   $v0, $f8
/* 04D8 */ lw     $gp, 0x18($sp)
/* 04DC */ addiu  $a0, $zero, 0xE6
/* 04E0 */ cvt.s.w $f10, $f8
/* 04E4 */ lw     $t9, GOT_func_800155C4($gp)
/* 04E8 */ addiu  $a1, $zero, 0x320
/* 04EC */ jalr   $t9
/* 04F0 */ swc1   $f10, 0x58($sp)
/* 04F4 */ mtc1   $v0, $f16
/* 04F8 */ lw     $a2, 0xA8($sp)
/* 04FC */ lui    $t4, 0x100
/* 0500 */ cvt.s.w $f18, $f16
/* 0504 */ lui    $a3, 0x8600
/* 0508 */ ori    $t4, $t4, 0x20
/* 050C */ ori    $a3, $a3, 0x8
/* 0510 */ lw     $gp, 0x18($sp)
/* 0514 */ sw     $t4, 0x84($sp)
/* 0518 */ swc1   $f18, 0x5C($sp)
/* 051C */ beqz   $a2, .L55C
/* 0520 */ sw     $a3, 0x80($sp)
/* 0524 */ lwc1   $f4, 0xC($a2)
/* 0528 */ lui    $a3, 0x8680
/* 052C */ ori    $a3, $a3, 0x8
/* 0530 */ swc1   $f4, 0x6C($sp)
/* 0534 */ lwc1   $f6, 0x10($a2)
/* 0538 */ addiu  $t6, $zero, 0x41
/* 053C */ swc1   $f6, 0x70($sp)
/* 0540 */ lwc1   $f8, 0x14($a2)
/* 0544 */ swc1   $f8, 0x74($sp)
/* 0548 */ lh     $t5, 0x6($a2)
/* 054C */ beqz   $t5, .L55C
/* 0550 */ nop
/* 0554 */ sb     $t6, 0x9C($sp)
/* 0558 */ sw     $a3, 0x80($sp)
.L55C:
/* 055C */ lw     $t9, GOT_func_800155C4($gp)
/* 0560 */ or     $a0, $zero, $zero
/* 0564 */ ori    $a1, $zero, 0x9C40
/* 0568 */ jalr   $t9
/* 056C */ nop
/* 0570 */ lw     $gp, 0x18($sp)
/* 0574 */ addiu  $v1, $v0, 0x63BF
/* 0578 */ andi   $t7, $v1, 0xFFFF
/* 057C */ lw     $t9, GOT_func_800155C4($gp)
/* 0580 */ sw     $t7, 0x88($sp)
/* 0584 */ sh     $v1, 0x94($sp)
/* 0588 */ or     $a0, $zero, $zero
/* 058C */ jalr   $t9
/* 0590 */ ori    $a1, $zero, 0x9C40
/* 0594 */ lw     $gp, 0x18($sp)
/* 0598 */ addiu  $v1, $v0, 0x3CAF
/* 059C */ andi   $t8, $v1, 0xFFFF
/* 05A0 */ lw     $t9, GOT_func_800155C4($gp)
/* 05A4 */ sw     $t8, 0x8C($sp)
/* 05A8 */ sh     $v1, 0x96($sp)
/* 05AC */ or     $a0, $zero, $zero
/* 05B0 */ jalr   $t9
/* 05B4 */ addiu  $a1, $zero, 0x2710
/* 05B8 */ lw     $t9, 0xA4($sp)
/* 05BC */ addiu  $t0, $v0, 0x159F
/* 05C0 */ andi   $a1, $t0, 0xFFFF
/* 05C4 */ addiu  $t3, $t9, -0x78
/* 05C8 */ lw     $gp, 0x18($sp)
/* 05CC */ sh     $t3, 0x7E($sp)
/* 05D0 */ sw     $a1, 0x90($sp)
/* 05D4 */ sh     $t0, 0x98($sp)
/* 05D8 */ b      .L103C
/* 05DC */ lw     $a3, 0x80($sp)
.L5E0:
/* 05E0 */ bnel   $a2, $zero, .L610
/* 05E4 */ lwc1   $f10, 0xC($a2)
/* 05E8 */ lw     $v0, GOT_bss($gp)
/* 05EC */ addiu  $a2, $v0, %lo(bss_0)
/* 05F0 */ swc1   $f0, 0xC($a2)
/* 05F4 */ swc1   $f0, 0x10($a2)
/* 05F8 */ swc1   $f0, 0x14($a2)
/* 05FC */ swc1   $f2, 0x8($a2)
/* 0600 */ sh     $zero, 0x0($a2)
/* 0604 */ sh     $zero, 0x2($a2)
/* 0608 */ sh     $zero, 0x4($a2)
/* 060C */ lwc1   $f10, 0xC($a2)
.L610:
/* 0610 */ lw     $t9, GOT_func_800155C4($gp)
/* 0614 */ addiu  $a0, $zero, -0x28
/* 0618 */ swc1   $f10, 0x6C($sp)
/* 061C */ lwc1   $f16, 0x10($a2)
/* 0620 */ addiu  $a1, $zero, 0x28
/* 0624 */ swc1   $f16, 0x70($sp)
/* 0628 */ lwc1   $f18, 0x14($a2)
/* 062C */ jalr   $t9
/* 0630 */ swc1   $f18, 0x74($sp)
/* 0634 */ lw     $gp, 0x18($sp)
/* 0638 */ mtc1   $v0, $f4
/* 063C */ addiu  $a0, $zero, 0x64
/* 0640 */ lw     $at, GOT_ro($gp)
/* 0644 */ cvt.s.w $f6, $f4
/* 0648 */ lw     $t9, GOT_func_800155C4($gp)
/* 064C */ lwc1   $f8, %lo(ro_7C)($at)
/* 0650 */ addiu  $a1, $zero, 0xC8
/* 0654 */ mul.s  $f10, $f6, $f8
/* 0658 */ jalr   $t9
/* 065C */ swc1   $f10, 0x60($sp)
/* 0660 */ lw     $gp, 0x18($sp)
/* 0664 */ mtc1   $v0, $f16
/* 0668 */ addiu  $a0, $zero, -0x28
/* 066C */ lw     $at, GOT_ro($gp)
/* 0670 */ cvt.s.w $f18, $f16
/* 0674 */ lw     $t9, GOT_func_800155C4($gp)
/* 0678 */ lwc1   $f4, %lo(ro_80)($at)
/* 067C */ addiu  $a1, $zero, 0x28
/* 0680 */ mul.s  $f6, $f18, $f4
/* 0684 */ jalr   $t9
/* 0688 */ swc1   $f6, 0x64($sp)
/* 068C */ lw     $gp, 0x18($sp)
/* 0690 */ mtc1   $v0, $f8
/* 0694 */ addiu  $a0, $zero, 0x5
/* 0698 */ lw     $at, GOT_ro($gp)
/* 069C */ cvt.s.w $f10, $f8
/* 06A0 */ lw     $t9, GOT_func_800155C4($gp)
/* 06A4 */ lwc1   $f16, %lo(ro_84)($at)
/* 06A8 */ addiu  $a1, $zero, 0x19
/* 06AC */ mul.s  $f18, $f10, $f16
/* 06B0 */ jalr   $t9
/* 06B4 */ swc1   $f18, 0x68($sp)
/* 06B8 */ lw     $gp, 0x18($sp)
/* 06BC */ mtc1   $v0, $f4
/* 06C0 */ addiu  $a0, $zero, 0x708
/* 06C4 */ lw     $at, GOT_ro($gp)
/* 06C8 */ cvt.s.w $f6, $f4
/* 06CC */ lw     $t9, GOT_func_800155C4($gp)
/* 06D0 */ lwc1   $f8, %lo(ro_88)($at)
/* 06D4 */ addiu  $a1, $zero, 0x7D0
/* 06D8 */ mul.s  $f10, $f6, $f8
/* 06DC */ jalr   $t9
/* 06E0 */ swc1   $f10, 0x78($sp)
/* 06E4 */ lw     $gp, 0x18($sp)
/* 06E8 */ addiu  $t1, $zero, 0x9B
/* 06EC */ sw     $v0, 0x44($sp)
/* 06F0 */ lw     $t9, GOT_func_800155C4($gp)
/* 06F4 */ sb     $t1, 0x9C($sp)
/* 06F8 */ or     $a0, $zero, $zero
/* 06FC */ jalr   $t9
/* 0700 */ ori    $a1, $zero, 0xFFFF
/* 0704 */ lw     $gp, 0x18($sp)
/* 0708 */ sh     $v0, 0x48($sp)
/* 070C */ or     $a0, $zero, $zero
/* 0710 */ lw     $t9, GOT_func_800155C4($gp)
/* 0714 */ ori    $a1, $zero, 0xFFFF
/* 0718 */ jalr   $t9
/* 071C */ nop
/* 0720 */ lw     $gp, 0x18($sp)
/* 0724 */ sh     $v0, 0x4A($sp)
/* 0728 */ or     $a0, $zero, $zero
/* 072C */ lw     $t9, GOT_func_800155C4($gp)
/* 0730 */ ori    $a1, $zero, 0xFFFF
/* 0734 */ jalr   $t9
/* 0738 */ nop
/* 073C */ lw     $gp, 0x18($sp)
/* 0740 */ sh     $v0, 0x48($sp)
/* 0744 */ addiu  $a0, $zero, 0xE6
/* 0748 */ lw     $t9, GOT_func_800155C4($gp)
/* 074C */ addiu  $a1, $zero, 0x320
/* 0750 */ jalr   $t9
/* 0754 */ nop
/* 0758 */ mtc1   $v0, $f16
/* 075C */ lw     $gp, 0x18($sp)
/* 0760 */ addiu  $a0, $zero, 0xE6
/* 0764 */ cvt.s.w $f18, $f16
/* 0768 */ lw     $t9, GOT_func_800155C4($gp)
/* 076C */ addiu  $a1, $zero, 0x320
/* 0770 */ jalr   $t9
/* 0774 */ swc1   $f18, 0x54($sp)
/* 0778 */ mtc1   $v0, $f4
/* 077C */ lw     $gp, 0x18($sp)
/* 0780 */ addiu  $a0, $zero, 0xE6
/* 0784 */ cvt.s.w $f6, $f4
/* 0788 */ lw     $t9, GOT_func_800155C4($gp)
/* 078C */ addiu  $a1, $zero, 0x320
/* 0790 */ jalr   $t9
/* 0794 */ swc1   $f6, 0x58($sp)
/* 0798 */ lw     $a1, 0xA4($sp)
/* 079C */ mtc1   $v0, $f8
/* 07A0 */ lw     $gp, 0x18($sp)
/* 07A4 */ sll    $t4, $a1, 2
/* 07A8 */ addu   $t4, $t4, $a1
/* 07AC */ sll    $t4, $t4, 3
/* 07B0 */ cvt.s.w $f10, $f8
/* 07B4 */ subu   $t4, $t4, $a1
/* 07B8 */ sll    $t4, $t4, 4
/* 07BC */ lw     $t9, GOT_func_800155C4($gp)
/* 07C0 */ lui    $at, 0xFF5F
/* 07C4 */ addu   $t4, $t4, $a1
/* 07C8 */ lui    $t2, 0x3100
/* 07CC */ lui    $a3, 0x8E00
/* 07D0 */ sll    $t4, $t4, 4
/* 07D4 */ ori    $at, $at, 0x5330
/* 07D8 */ ori    $t2, $t2, 0x20
/* 07DC */ ori    $a3, $a3, 0x8
/* 07E0 */ addu   $a1, $t4, $at
/* 07E4 */ swc1   $f10, 0x5C($sp)
/* 07E8 */ sw     $t2, 0x84($sp)
/* 07EC */ sw     $a1, 0x24($sp)
/* 07F0 */ sw     $a3, 0x80($sp)
/* 07F4 */ jalr   $t9
/* 07F8 */ or     $a0, $zero, $zero
/* 07FC */ lw     $gp, 0x18($sp)
/* 0800 */ addiu  $v1, $v0, 0x63BF
/* 0804 */ andi   $t5, $v1, 0xFFFF
/* 0808 */ lw     $t9, GOT_func_800155C4($gp)
/* 080C */ sw     $t5, 0x88($sp)
/* 0810 */ sh     $v1, 0x94($sp)
/* 0814 */ lw     $a1, 0x24($sp)
/* 0818 */ jalr   $t9
/* 081C */ or     $a0, $zero, $zero
/* 0820 */ lw     $gp, 0x18($sp)
/* 0824 */ addiu  $v1, $v0, 0x3CAF
/* 0828 */ andi   $t6, $v1, 0xFFFF
/* 082C */ lw     $t9, GOT_func_800155C4($gp)
/* 0830 */ sw     $t6, 0x8C($sp)
/* 0834 */ sh     $v1, 0x96($sp)
/* 0838 */ or     $a0, $zero, $zero
/* 083C */ jalr   $t9
/* 0840 */ addiu  $a1, $zero, 0x2710
/* 0844 */ lw     $t7, 0xA4($sp)
/* 0848 */ addiu  $t0, $v0, 0x159F
/* 084C */ andi   $a1, $t0, 0xFFFF
/* 0850 */ addiu  $t8, $t7, -0x7C
/* 0854 */ lw     $gp, 0x18($sp)
/* 0858 */ sh     $t8, 0x7E($sp)
/* 085C */ sw     $a1, 0x90($sp)
/* 0860 */ sh     $t0, 0x98($sp)
/* 0864 */ b      .L103C
/* 0868 */ lw     $a3, 0x80($sp)
.L86C:
/* 086C */ lw     $t9, 0xB4($sp)
/* 0870 */ bnez   $t9, .L880
/* 0874 */ nop
/* 0878 */ b      .L1104
/* 087C */ or     $v0, $zero, $zero
.L880:
/* 0880 */ lw     $at, GOT_ro($gp)
/* 0884 */ lw     $t9, GOT_func_800155C4($gp)
/* 0888 */ addiu  $a0, $zero, 0xA
/* 088C */ lwc1   $f16, %lo(ro_8C)($at)
/* 0890 */ addiu  $a1, $zero, 0xD
/* 0894 */ jalr   $t9
/* 0898 */ swc1   $f16, 0x78($sp)
/* 089C */ lw     $t3, 0xB4($sp)
/* 08A0 */ sw     $v0, 0x44($sp)
/* 08A4 */ lui    $t2, 0x8
/* 08A8 */ lhu    $t1, 0x0($t3)
/* 08AC */ ori    $a3, $t2, 0x100
/* 08B0 */ addiu  $t4, $zero, 0x64
/* 08B4 */ addiu  $t5, $zero, 0x1E
/* 08B8 */ lw     $gp, 0x18($sp)
/* 08BC */ sw     $a3, 0x80($sp)
/* 08C0 */ sh     $t4, 0x7E($sp)
/* 08C4 */ sb     $t5, 0x9D($sp)
/* 08C8 */ b      .L103C
/* 08CC */ sb     $t1, 0x9C($sp)
.L8D0:
/* 08D0 */ lw     $t9, GOT_func_800155C4($gp)
/* 08D4 */ addiu  $a0, $zero, -0xA
/* 08D8 */ addiu  $a1, $zero, 0xA
/* 08DC */ jalr   $t9
/* 08E0 */ nop
/* 08E4 */ lw     $gp, 0x18($sp)
/* 08E8 */ mtc1   $v0, $f18
/* 08EC */ addiu  $a0, $zero, -0xA
/* 08F0 */ lw     $at, GOT_ro($gp)
/* 08F4 */ cvt.s.w $f4, $f18
/* 08F8 */ lw     $t9, GOT_func_800155C4($gp)
/* 08FC */ lwc1   $f6, %lo(ro_90)($at)
/* 0900 */ addiu  $a1, $zero, 0xA
/* 0904 */ mul.s  $f8, $f4, $f6
/* 0908 */ jalr   $t9
/* 090C */ swc1   $f8, 0x6C($sp)
/* 0910 */ lw     $gp, 0x18($sp)
/* 0914 */ mtc1   $v0, $f10
/* 0918 */ addiu  $a0, $zero, -0xA
/* 091C */ lw     $at, GOT_ro($gp)
/* 0920 */ cvt.s.w $f16, $f10
/* 0924 */ lw     $t9, GOT_func_800155C4($gp)
/* 0928 */ lwc1   $f18, %lo(ro_94)($at)
/* 092C */ addiu  $a1, $zero, 0xA
/* 0930 */ mul.s  $f4, $f16, $f18
/* 0934 */ jalr   $t9
/* 0938 */ swc1   $f4, 0x70($sp)
/* 093C */ lw     $gp, 0x18($sp)
/* 0940 */ mtc1   $v0, $f6
/* 0944 */ addiu  $a0, $zero, 0x5
/* 0948 */ lw     $at, GOT_ro($gp)
/* 094C */ cvt.s.w $f8, $f6
/* 0950 */ lw     $t9, GOT_func_800155C4($gp)
/* 0954 */ lwc1   $f10, %lo(ro_98)($at)
/* 0958 */ addiu  $a1, $zero, 0xB
/* 095C */ mul.s  $f16, $f8, $f10
/* 0960 */ jalr   $t9
/* 0964 */ swc1   $f16, 0x74($sp)
/* 0968 */ lw     $gp, 0x18($sp)
/* 096C */ mtc1   $v0, $f18
/* 0970 */ addiu  $t6, $zero, 0x3C
/* 0974 */ lw     $at, GOT_ro($gp)
/* 0978 */ cvt.s.w $f4, $f18
/* 097C */ lui    $a3, 0x8
/* 0980 */ lwc1   $f6, %lo(ro_9C)($at)
/* 0984 */ addiu  $t7, $zero, 0x10
/* 0988 */ addiu  $t8, $zero, 0xDE
/* 098C */ sw     $t6, 0x44($sp)
/* 0990 */ mul.s  $f8, $f4, $f6
/* 0994 */ ori    $a3, $a3, 0x110
/* 0998 */ sb     $t7, 0x9D($sp)
/* 099C */ sh     $t8, 0x7E($sp)
/* 09A0 */ b      .L103C
/* 09A4 */ swc1   $f8, 0x78($sp)
.L9A8:
/* 09A8 */ lw     $t9, GOT_func_800155C4($gp)
/* 09AC */ addiu  $a0, $zero, -0xA
/* 09B0 */ addiu  $a1, $zero, 0xA
/* 09B4 */ jalr   $t9
/* 09B8 */ nop
/* 09BC */ lw     $gp, 0x18($sp)
/* 09C0 */ mtc1   $v0, $f10
/* 09C4 */ addiu  $a0, $zero, -0xA
/* 09C8 */ lw     $at, GOT_ro($gp)
/* 09CC */ cvt.s.w $f16, $f10
/* 09D0 */ lw     $t9, GOT_func_800155C4($gp)
/* 09D4 */ lwc1   $f18, %lo(ro_A0)($at)
/* 09D8 */ addiu  $a1, $zero, 0xA
/* 09DC */ mul.s  $f4, $f16, $f18
/* 09E0 */ jalr   $t9
/* 09E4 */ swc1   $f4, 0x6C($sp)
/* 09E8 */ lw     $gp, 0x18($sp)
/* 09EC */ mtc1   $v0, $f6
/* 09F0 */ addiu  $a0, $zero, -0xA
/* 09F4 */ lw     $at, GOT_ro($gp)
/* 09F8 */ cvt.s.w $f8, $f6
/* 09FC */ lw     $t9, GOT_func_800155C4($gp)
/* 0A00 */ lwc1   $f10, %lo(ro_A4)($at)
/* 0A04 */ addiu  $a1, $zero, 0xA
/* 0A08 */ mul.s  $f16, $f8, $f10
/* 0A0C */ jalr   $t9
/* 0A10 */ swc1   $f16, 0x70($sp)
/* 0A14 */ lw     $gp, 0x18($sp)
/* 0A18 */ mtc1   $v0, $f18
/* 0A1C */ addiu  $a0, $zero, -0x5
/* 0A20 */ lw     $at, GOT_ro($gp)
/* 0A24 */ cvt.s.w $f4, $f18
/* 0A28 */ lw     $t9, GOT_func_800155C4($gp)
/* 0A2C */ lwc1   $f6, %lo(ro_A8)($at)
/* 0A30 */ addiu  $a1, $zero, 0x5
/* 0A34 */ mul.s  $f8, $f4, $f6
/* 0A38 */ jalr   $t9
/* 0A3C */ swc1   $f8, 0x74($sp)
/* 0A40 */ lw     $gp, 0x18($sp)
/* 0A44 */ mtc1   $v0, $f10
/* 0A48 */ addiu  $a0, $zero, 0x3
/* 0A4C */ lw     $at, GOT_ro($gp)
/* 0A50 */ cvt.s.w $f16, $f10
/* 0A54 */ lw     $t9, GOT_func_800155C4($gp)
/* 0A58 */ lwc1   $f18, %lo(ro_AC)($at)
/* 0A5C */ addiu  $a1, $zero, 0xA
/* 0A60 */ mul.s  $f4, $f16, $f18
/* 0A64 */ jalr   $t9
/* 0A68 */ swc1   $f4, 0x60($sp)
/* 0A6C */ lw     $gp, 0x18($sp)
/* 0A70 */ mtc1   $v0, $f6
/* 0A74 */ addiu  $a0, $zero, -0x5
/* 0A78 */ lw     $at, GOT_ro($gp)
/* 0A7C */ cvt.s.w $f8, $f6
/* 0A80 */ lw     $t9, GOT_func_800155C4($gp)
/* 0A84 */ lwc1   $f10, %lo(ro_B0)($at)
/* 0A88 */ addiu  $a1, $zero, 0x5
/* 0A8C */ mul.s  $f16, $f8, $f10
/* 0A90 */ jalr   $t9
/* 0A94 */ swc1   $f16, 0x64($sp)
/* 0A98 */ lw     $gp, 0x18($sp)
/* 0A9C */ mtc1   $v0, $f18
/* 0AA0 */ addiu  $a0, $zero, 0x5
/* 0AA4 */ lw     $at, GOT_ro($gp)
/* 0AA8 */ cvt.s.w $f4, $f18
/* 0AAC */ lw     $t9, GOT_func_800155C4($gp)
/* 0AB0 */ lwc1   $f6, %lo(ro_B4)($at)
/* 0AB4 */ addiu  $a1, $zero, 0xB
/* 0AB8 */ mul.s  $f8, $f4, $f6
/* 0ABC */ jalr   $t9
/* 0AC0 */ swc1   $f8, 0x68($sp)
/* 0AC4 */ lw     $gp, 0x18($sp)
/* 0AC8 */ mtc1   $v0, $f10
/* 0ACC */ addiu  $t9, $zero, 0x3C
/* 0AD0 */ lw     $at, GOT_ro($gp)
/* 0AD4 */ cvt.s.w $f16, $f10
/* 0AD8 */ lui    $a3, 0x148
/* 0ADC */ lwc1   $f18, %lo(ro_B8)($at)
/* 0AE0 */ addiu  $t3, $zero, 0x10
/* 0AE4 */ addiu  $t1, $zero, 0xDE
/* 0AE8 */ sw     $t9, 0x44($sp)
/* 0AEC */ mul.s  $f4, $f16, $f18
/* 0AF0 */ ori    $a3, $a3, 0x200
/* 0AF4 */ sb     $t3, 0x9D($sp)
/* 0AF8 */ sh     $t1, 0x7E($sp)
/* 0AFC */ b      .L103C
/* 0B00 */ swc1   $f4, 0x78($sp)
.LB04:
/* 0B04 */ lw     $t9, GOT_func_800155C4($gp)
/* 0B08 */ addiu  $a0, $zero, 0x8
/* 0B0C */ addiu  $a1, $zero, 0xA
/* 0B10 */ jalr   $t9
/* 0B14 */ nop
/* 0B18 */ lw     $gp, 0x18($sp)
/* 0B1C */ mtc1   $v0, $f6
/* 0B20 */ or     $a0, $zero, $zero
/* 0B24 */ lw     $at, GOT_ro($gp)
/* 0B28 */ cvt.s.w $f8, $f6
/* 0B2C */ lw     $t9, GOT_func_800155C4($gp)
/* 0B30 */ lwc1   $f10, %lo(ro_BC)($at)
/* 0B34 */ addiu  $a1, $zero, 0x28
/* 0B38 */ mul.s  $f16, $f8, $f10
/* 0B3C */ jalr   $t9
/* 0B40 */ swc1   $f16, 0x64($sp)
/* 0B44 */ beqz   $v0, .LB98
/* 0B48 */ lw     $gp, 0x18($sp)
/* 0B4C */ lw     $t9, GOT_func_800155C4($gp)
/* 0B50 */ addiu  $a0, $zero, 0x8
/* 0B54 */ addiu  $a1, $zero, 0x14
/* 0B58 */ jalr   $t9
/* 0B5C */ nop
/* 0B60 */ lw     $gp, 0x18($sp)
/* 0B64 */ mtc1   $v0, $f18
/* 0B68 */ addiu  $a0, $zero, 0x5A
/* 0B6C */ lw     $at, GOT_ro($gp)
/* 0B70 */ cvt.s.w $f4, $f18
/* 0B74 */ lw     $t9, GOT_func_800155C4($gp)
/* 0B78 */ lwc1   $f6, %lo(ro_C0)($at)
/* 0B7C */ addiu  $a1, $zero, 0x78
/* 0B80 */ mul.s  $f8, $f4, $f6
/* 0B84 */ jalr   $t9
/* 0B88 */ swc1   $f8, 0x78($sp)
/* 0B8C */ lw     $gp, 0x18($sp)
/* 0B90 */ b      .LBD0
/* 0B94 */ sw     $v0, 0x44($sp)
.LB98:
/* 0B98 */ lw     $t9, GOT_func_800155C4($gp)
/* 0B9C */ addiu  $a0, $zero, 0x15
/* 0BA0 */ addiu  $a1, $zero, 0x29
/* 0BA4 */ jalr   $t9
/* 0BA8 */ nop
/* 0BAC */ lw     $gp, 0x18($sp)
/* 0BB0 */ mtc1   $v0, $f10
/* 0BB4 */ addiu  $t2, $zero, 0x1CC
/* 0BB8 */ lw     $at, GOT_ro($gp)
/* 0BBC */ cvt.s.w $f16, $f10
/* 0BC0 */ sw     $t2, 0x44($sp)
/* 0BC4 */ lwc1   $f18, %lo(ro_C4)($at)
/* 0BC8 */ mul.s  $f4, $f16, $f18
/* 0BCC */ swc1   $f4, 0x78($sp)
.LBD0:
/* 0BD0 */ lui    $t4, 0x100
/* 0BD4 */ addiu  $v0, $zero, 0x3FFF
/* 0BD8 */ ori    $a1, $zero, 0xFFFF
/* 0BDC */ lui    $a3, 0x8018
/* 0BE0 */ ori    $t4, $t4, 0x20
/* 0BE4 */ addiu  $t5, $zero, 0x162
/* 0BE8 */ addiu  $t6, $zero, 0x7F
/* 0BEC */ ori    $a3, $a3, 0x200
/* 0BF0 */ sw     $t4, 0x84($sp)
/* 0BF4 */ sh     $t5, 0x7E($sp)
/* 0BF8 */ sb     $t6, 0x9C($sp)
/* 0BFC */ sh     $v0, 0x96($sp)
/* 0C00 */ sh     $v0, 0x94($sp)
/* 0C04 */ sw     $a1, 0x8C($sp)
/* 0C08 */ sw     $a1, 0x88($sp)
/* 0C0C */ sw     $a1, 0x90($sp)
/* 0C10 */ b      .L103C
/* 0C14 */ sh     $v0, 0x98($sp)
.LC18:
/* 0C18 */ lw     $t9, GOT_func_800155C4($gp)
/* 0C1C */ addiu  $a0, $zero, -0x14
/* 0C20 */ addiu  $a1, $zero, 0x14
/* 0C24 */ jalr   $t9
/* 0C28 */ nop
/* 0C2C */ lw     $gp, 0x18($sp)
/* 0C30 */ mtc1   $v0, $f6
/* 0C34 */ addiu  $a0, $zero, 0x8
/* 0C38 */ lw     $at, GOT_ro($gp)
/* 0C3C */ cvt.s.w $f8, $f6
/* 0C40 */ lw     $t9, GOT_func_800155C4($gp)
/* 0C44 */ lwc1   $f10, %lo(ro_C8)($at)
/* 0C48 */ addiu  $a1, $zero, 0x14
/* 0C4C */ mul.s  $f16, $f8, $f10
/* 0C50 */ jalr   $t9
/* 0C54 */ swc1   $f16, 0x60($sp)
/* 0C58 */ lw     $gp, 0x18($sp)
/* 0C5C */ mtc1   $v0, $f18
/* 0C60 */ addiu  $a0, $zero, -0x14
/* 0C64 */ lw     $at, GOT_ro($gp)
/* 0C68 */ cvt.s.w $f4, $f18
/* 0C6C */ lw     $t9, GOT_func_800155C4($gp)
/* 0C70 */ lwc1   $f6, %lo(ro_CC)($at)
/* 0C74 */ addiu  $a1, $zero, 0x14
/* 0C78 */ mul.s  $f8, $f4, $f6
/* 0C7C */ jalr   $t9
/* 0C80 */ swc1   $f8, 0x64($sp)
/* 0C84 */ lw     $gp, 0x18($sp)
/* 0C88 */ mtc1   $v0, $f10
/* 0C8C */ addiu  $t9, $zero, 0x33
/* 0C90 */ lw     $at, GOT_ro($gp)
/* 0C94 */ cvt.s.w $f16, $f10
/* 0C98 */ sh     $t9, 0x7E($sp)
/* 0C9C */ lwc1   $f18, %lo(ro_D0)($at)
/* 0CA0 */ lw     $at, GOT_ro($gp)
/* 0CA4 */ lw     $t9, GOT_func_800155C4($gp)
/* 0CA8 */ lui    $a3, 0x300
/* 0CAC */ mul.s  $f4, $f16, $f18
/* 0CB0 */ lwc1   $f6, %lo(ro_D4)($at)
/* 0CB4 */ lui    $t8, 0x20
/* 0CB8 */ addiu  $t7, $zero, 0x32
/* 0CBC */ ori    $a3, $a3, 0x200
/* 0CC0 */ ori    $t8, $t8, 0x20
/* 0CC4 */ addiu  $t3, $zero, 0xFF
/* 0CC8 */ ori    $t1, $zero, 0xFFFF
/* 0CCC */ ori    $t2, $zero, 0xFFFF
/* 0CD0 */ ori    $t0, $zero, 0xFFFF
/* 0CD4 */ ori    $t4, $zero, 0xFFFF
/* 0CD8 */ swc1   $f4, 0x68($sp)
/* 0CDC */ sw     $t7, 0x44($sp)
/* 0CE0 */ sw     $t8, 0x84($sp)
/* 0CE4 */ sb     $t3, 0x9C($sp)
/* 0CE8 */ sh     $t1, 0x94($sp)
/* 0CEC */ sh     $t2, 0x96($sp)
/* 0CF0 */ sw     $t4, 0x88($sp)
/* 0CF4 */ sh     $t0, 0x98($sp)
/* 0CF8 */ sw     $a3, 0x80($sp)
/* 0CFC */ or     $a0, $zero, $zero
/* 0D00 */ ori    $a1, $zero, 0x8000
/* 0D04 */ jalr   $t9
/* 0D08 */ swc1   $f6, 0x78($sp)
/* 0D0C */ lw     $gp, 0x18($sp)
/* 0D10 */ sw     $v0, 0x8C($sp)
/* 0D14 */ sw     $v0, 0x90($sp)
/* 0D18 */ b      .L103C
/* 0D1C */ lw     $a3, 0x80($sp)
.LD20:
/* 0D20 */ lw     $t9, GOT_func_800155C4($gp)
/* 0D24 */ addiu  $a0, $zero, -0x64
/* 0D28 */ addiu  $a1, $zero, 0x64
/* 0D2C */ jalr   $t9
/* 0D30 */ nop
/* 0D34 */ mtc1   $v0, $f8
/* 0D38 */ lui    $at, 0x41A0
/* 0D3C */ mtc1   $at, $f16
/* 0D40 */ cvt.s.w $f10, $f8
/* 0D44 */ lw     $gp, 0x18($sp)
/* 0D48 */ addiu  $a0, $zero, -0x32
/* 0D4C */ addiu  $a1, $zero, 0x32
/* 0D50 */ lw     $t9, GOT_func_800155C4($gp)
/* 0D54 */ div.s  $f18, $f10, $f16
/* 0D58 */ jalr   $t9
/* 0D5C */ swc1   $f18, 0x6C($sp)
/* 0D60 */ mtc1   $v0, $f4
/* 0D64 */ lui    $at, 0x4120
/* 0D68 */ mtc1   $at, $f8
/* 0D6C */ cvt.s.w $f6, $f4
/* 0D70 */ lw     $gp, 0x18($sp)
/* 0D74 */ addiu  $a0, $zero, -0x64
/* 0D78 */ addiu  $a1, $zero, 0x64
/* 0D7C */ lw     $t9, GOT_func_800155C4($gp)
/* 0D80 */ div.s  $f10, $f6, $f8
/* 0D84 */ jalr   $t9
/* 0D88 */ swc1   $f10, 0x70($sp)
/* 0D8C */ mtc1   $v0, $f16
/* 0D90 */ lui    $at, 0x41A0
/* 0D94 */ mtc1   $at, $f4
/* 0D98 */ cvt.s.w $f18, $f16
/* 0D9C */ lw     $gp, 0x18($sp)
/* 0DA0 */ addiu  $a0, $zero, 0x1
/* 0DA4 */ addiu  $a1, $zero, 0x4
/* 0DA8 */ lw     $t9, GOT_func_800155C4($gp)
/* 0DAC */ div.s  $f6, $f18, $f4
/* 0DB0 */ jalr   $t9
/* 0DB4 */ swc1   $f6, 0x74($sp)
/* 0DB8 */ lw     $gp, 0x18($sp)
/* 0DBC */ mtc1   $v0, $f8
/* 0DC0 */ or     $a0, $zero, $zero
/* 0DC4 */ lw     $at, GOT_ro($gp)
/* 0DC8 */ cvt.s.w $f10, $f8
/* 0DCC */ lw     $t9, GOT_func_800155C4($gp)
/* 0DD0 */ lwc1   $f16, %lo(ro_D8)($at)
/* 0DD4 */ addiu  $a1, $zero, 0xA
/* 0DD8 */ mul.s  $f18, $f10, $f16
/* 0DDC */ jalr   $t9
/* 0DE0 */ swc1   $f18, 0x64($sp)
/* 0DE4 */ lw     $gp, 0x18($sp)
/* 0DE8 */ mtc1   $v0, $f4
/* 0DEC */ addiu  $t5, $zero, 0xA0
/* 0DF0 */ lw     $at, GOT_ro($gp)
/* 0DF4 */ cvt.s.w $f6, $f4
/* 0DF8 */ lui    $a3, 0x10
/* 0DFC */ lwc1   $f8, %lo(ro_DC)($at)
/* 0E00 */ lw     $at, GOT_ro($gp)
/* 0E04 */ addiu  $t6, $zero, 0x63
/* 0E08 */ sw     $t5, 0x44($sp)
/* 0E0C */ mul.s  $f10, $f6, $f8
/* 0E10 */ lwc1   $f16, %lo(ro_E0)($at)
/* 0E14 */ sb     $zero, 0x9D($sp)
/* 0E18 */ ori    $a3, $a3, 0x200
/* 0E1C */ sh     $t6, 0x7E($sp)
/* 0E20 */ add.s  $f18, $f10, $f16
/* 0E24 */ b      .L103C
/* 0E28 */ swc1   $f18, 0x78($sp)
.LE2C:
/* 0E2C */ lw     $t7, 0xB4($sp)
/* 0E30 */ bnez   $t7, .LE40
/* 0E34 */ nop
/* 0E38 */ b      .L1104
/* 0E3C */ or     $v0, $zero, $zero
.LE40:
/* 0E40 */ lw     $at, GOT_ro($gp)
/* 0E44 */ lw     $t9, GOT_func_800155C4($gp)
/* 0E48 */ addiu  $a0, $zero, 0xA
/* 0E4C */ lwc1   $f4, %lo(ro_E4)($at)
/* 0E50 */ addiu  $a1, $zero, 0xD
/* 0E54 */ jalr   $t9
/* 0E58 */ swc1   $f4, 0x78($sp)
/* 0E5C */ lw     $t8, 0xB4($sp)
/* 0E60 */ sw     $v0, 0x44($sp)
/* 0E64 */ lui    $t3, 0x8
/* 0E68 */ lhu    $t9, 0x0($t8)
/* 0E6C */ ori    $a3, $t3, 0x100
/* 0E70 */ addiu  $t1, $zero, 0x17D
/* 0E74 */ addiu  $t2, $zero, 0x1E
/* 0E78 */ lw     $gp, 0x18($sp)
/* 0E7C */ sw     $a3, 0x80($sp)
/* 0E80 */ sh     $t1, 0x7E($sp)
/* 0E84 */ sb     $t2, 0x9D($sp)
/* 0E88 */ b      .L103C
/* 0E8C */ sb     $t9, 0x9C($sp)
.LE90:
/* 0E90 */ lw     $t9, GOT_func_800155C4($gp)
/* 0E94 */ addiu  $a0, $zero, -0xA
/* 0E98 */ addiu  $a1, $zero, 0xA
/* 0E9C */ jalr   $t9
/* 0EA0 */ nop
/* 0EA4 */ lw     $gp, 0x18($sp)
/* 0EA8 */ mtc1   $v0, $f6
/* 0EAC */ addiu  $a0, $zero, 0xA
/* 0EB0 */ lw     $at, GOT_ro($gp)
/* 0EB4 */ cvt.s.w $f8, $f6
/* 0EB8 */ lw     $t9, GOT_func_800155C4($gp)
/* 0EBC */ lwc1   $f10, %lo(ro_E8)($at)
/* 0EC0 */ addiu  $a1, $zero, 0x14
/* 0EC4 */ mul.s  $f16, $f8, $f10
/* 0EC8 */ jalr   $t9
/* 0ECC */ swc1   $f16, 0x60($sp)
/* 0ED0 */ lw     $gp, 0x18($sp)
/* 0ED4 */ mtc1   $v0, $f18
/* 0ED8 */ addiu  $a0, $zero, -0xA
/* 0EDC */ lw     $at, GOT_ro($gp)
/* 0EE0 */ cvt.s.w $f4, $f18
/* 0EE4 */ lw     $t9, GOT_func_800155C4($gp)
/* 0EE8 */ lwc1   $f6, %lo(ro_EC)($at)
/* 0EEC */ addiu  $a1, $zero, 0xA
/* 0EF0 */ mul.s  $f8, $f4, $f6
/* 0EF4 */ jalr   $t9
/* 0EF8 */ swc1   $f8, 0x64($sp)
/* 0EFC */ lw     $gp, 0x18($sp)
/* 0F00 */ mtc1   $v0, $f10
/* 0F04 */ addiu  $t4, $zero, 0x6E
/* 0F08 */ lw     $at, GOT_ro($gp)
/* 0F0C */ cvt.s.w $f16, $f10
/* 0F10 */ lui    $a3, 0x8A10
/* 0F14 */ lwc1   $f18, %lo(ro_F0)($at)
/* 0F18 */ lw     $at, GOT_ro($gp)
/* 0F1C */ addiu  $t5, $zero, 0x20
/* 0F20 */ addiu  $t6, $zero, 0x5F
/* 0F24 */ mul.s  $f4, $f16, $f18
/* 0F28 */ lwc1   $f6, %lo(ro_F4)($at)
/* 0F2C */ ori    $t7, $zero, 0xFFFF
/* 0F30 */ ori    $t8, $zero, 0xFFFF
/* 0F34 */ ori    $t0, $zero, 0xFFFF
/* 0F38 */ addiu  $t9, $zero, 0x400
/* 0F3C */ ori    $t3, $zero, 0xEA60
/* 0F40 */ addiu  $a1, $zero, 0x1000
/* 0F44 */ swc1   $f4, 0x68($sp)
/* 0F48 */ sw     $t4, 0x44($sp)
/* 0F4C */ ori    $a3, $a3, 0x208
/* 0F50 */ sw     $t5, 0x84($sp)
/* 0F54 */ sh     $t6, 0x7E($sp)
/* 0F58 */ sh     $t7, 0x94($sp)
/* 0F5C */ sh     $t8, 0x96($sp)
/* 0F60 */ sw     $t9, 0x88($sp)
/* 0F64 */ sw     $t3, 0x8C($sp)
/* 0F68 */ sw     $a1, 0x90($sp)
/* 0F6C */ sh     $t0, 0x98($sp)
/* 0F70 */ b      .L103C
/* 0F74 */ swc1   $f6, 0x78($sp)
.LF78:
/* 0F78 */ lw     $t9, GOT_func_800155C4($gp)
/* 0F7C */ addiu  $a0, $zero, -0x14
/* 0F80 */ addiu  $a1, $zero, 0x14
/* 0F84 */ jalr   $t9
/* 0F88 */ nop
/* 0F8C */ lw     $gp, 0x18($sp)
/* 0F90 */ mtc1   $v0, $f8
/* 0F94 */ addiu  $a0, $zero, -0x14
/* 0F98 */ lw     $at, GOT_ro($gp)
/* 0F9C */ cvt.s.w $f10, $f8
/* 0FA0 */ lw     $t9, GOT_func_800155C4($gp)
/* 0FA4 */ lwc1   $f16, %lo(ro_F8)($at)
/* 0FA8 */ addiu  $a1, $zero, 0x14
/* 0FAC */ mul.s  $f18, $f10, $f16
/* 0FB0 */ jalr   $t9
/* 0FB4 */ swc1   $f18, 0x60($sp)
/* 0FB8 */ lw     $gp, 0x18($sp)
/* 0FBC */ mtc1   $v0, $f4
/* 0FC0 */ addiu  $t1, $zero, 0x258
/* 0FC4 */ lw     $at, GOT_ro($gp)
/* 0FC8 */ cvt.s.w $f6, $f4
/* 0FCC */ addiu  $t2, $zero, 0x7F
/* 0FD0 */ lwc1   $f8, %lo(ro_FC)($at)
/* 0FD4 */ lw     $at, GOT_ro($gp)
/* 0FD8 */ lui    $a3, 0xA10
/* 0FDC */ addiu  $t4, $zero, 0x20
/* 0FE0 */ mul.s  $f10, $f6, $f8
/* 0FE4 */ lwc1   $f16, %lo(ro_100)($at)
/* 0FE8 */ addiu  $t5, $zero, 0x62
/* 0FEC */ addiu  $t6, $zero, 0x400
/* 0FF0 */ ori    $t7, $zero, 0xEA60
/* 0FF4 */ addiu  $t0, $zero, 0x1000
/* 0FF8 */ ori    $t8, $zero, 0xC350
/* 0FFC */ swc1   $f10, 0x68($sp)
/* 1000 */ sw     $t1, 0x44($sp)
/* 1004 */ sb     $t2, 0x9C($sp)
/* 1008 */ ori    $a3, $a3, 0x100
/* 100C */ sw     $t4, 0x84($sp)
/* 1010 */ sh     $t5, 0x7E($sp)
/* 1014 */ sh     $t6, 0x94($sp)
/* 1018 */ sh     $t7, 0x96($sp)
/* 101C */ sw     $zero, 0x88($sp)
/* 1020 */ sw     $t8, 0x8C($sp)
/* 1024 */ sh     $t0, 0x98($sp)
/* 1028 */ sw     $zero, 0x90($sp)
/* 102C */ b      .L103C
/* 1030 */ swc1   $f16, 0x78($sp)
.L1034:
/* 1034 */ b      .L1104
/* 1038 */ addiu  $v0, $zero, -0x1
.L103C:
/* 103C */ lw     $t9, 0xAC($sp)
/* 1040 */ or     $a3, $a3, $t9
/* 1044 */ andi   $v0, $a3, 0x1
/* 1048 */ beqz   $v0, .L1068
/* 104C */ sw     $a3, 0x80($sp)
/* 1050 */ andi   $t3, $a3, 0x2
/* 1054 */ beqz   $t3, .L1068
/* 1058 */ sw     $a3, 0x80($sp)
/* 105C */ xori   $t1, $a3, 0x2
/* 1060 */ andi   $v0, $t1, 0x1
/* 1064 */ sw     $t1, 0x80($sp)
.L1068:
/* 1068 */ beqz   $v0, .L10E0
/* 106C */ lw     $t2, 0x28($sp)
/* 1070 */ beqz   $t2, .L10AC
/* 1074 */ lw     $t4, 0x3C($sp)
/* 1078 */ lwc1   $f18, 0x6C($sp)
/* 107C */ lwc1   $f4, 0x54($sp)
/* 1080 */ lwc1   $f8, 0x70($sp)
/* 1084 */ lwc1   $f10, 0x58($sp)
/* 1088 */ add.s  $f6, $f18, $f4
/* 108C */ lwc1   $f4, 0x5C($sp)
/* 1090 */ lwc1   $f18, 0x74($sp)
/* 1094 */ add.s  $f16, $f8, $f10
/* 1098 */ swc1   $f6, 0x6C($sp)
/* 109C */ add.s  $f6, $f18, $f4
/* 10A0 */ swc1   $f16, 0x70($sp)
/* 10A4 */ b      .L10E0
/* 10A8 */ swc1   $f6, 0x74($sp)
.L10AC:
/* 10AC */ beqz   $t4, .L10E0
/* 10B0 */ lwc1   $f8, 0x6C($sp)
/* 10B4 */ lwc1   $f10, 0x18($t4)
/* 10B8 */ lwc1   $f18, 0x70($sp)
/* 10BC */ add.s  $f16, $f8, $f10
/* 10C0 */ lwc1   $f8, 0x74($sp)
/* 10C4 */ swc1   $f16, 0x6C($sp)
/* 10C8 */ lwc1   $f4, 0x1C($t4)
/* 10CC */ add.s  $f6, $f18, $f4
/* 10D0 */ swc1   $f6, 0x70($sp)
/* 10D4 */ lwc1   $f10, 0x20($t4)
/* 10D8 */ add.s  $f16, $f8, $f10
/* 10DC */ swc1   $f16, 0x74($sp)
.L10E0:
/* 10E0 */ lw     $t5, GOT_D_8008C9B4($gp)
/* 10E4 */ addiu  $a0, $sp, 0x3C
/* 10E8 */ addiu  $a1, $zero, -0x1
/* 10EC */ lw     $t5, 0x0($t5)
/* 10F0 */ lw     $t6, 0x0($t5)
/* 10F4 */ lw     $t9, 0x8($t6)  # D_8008C9B4[1]
/* 10F8 */ jalr   $t9
/* 10FC */ nop
/* 1100 */ lw     $gp, 0x18($sp)
.L1104:
/* 1104 */ lw     $ra, 0x1C($sp)
/* 1108 */ addiu  $sp, $sp, 0xA0
/* 110C */ jr     $ra
/* 1110 */ nop
/* 1114 */ nop
/* 1118 */ nop
/* 111C */ nop

dll_rodata
ro_0:
    .word 0x3A83126F  # 0.001f
ro_4:
    .word 0x3DCCCCCD  # 0.1f
ro_8:
    .word 0x3E99999A  # 0.3f
ro_C:
    .word 0x3A83126F  # 0.001f
ro_10:
    .word 0x3DCCCCCD  # 0.1f
ro_14:
    .word 0x399D4952  # 0.0003f
ro_18:
    .word 0x3E99999A  # 0.3f
jtbl_1C:
    .gpword .L350
    .gpword .L350
    .gpword .L350
    .gpword .L350
    .gpword .L5E0
    .gpword .L5E0
    .gpword .L5E0
    .gpword .L5E0
    .gpword .L86C
    .gpword .L8D0
    .gpword .L9A8
    .gpword .LB04
    .gpword .LC18
    .gpword .LD20
    .gpword .L1034
    .gpword .L1034
    .gpword .L1034
    .gpword .LE2C
    .gpword .LE90
    .gpword .LF78
ro_6C:
    .word 0x3B83126F  # 0.004f
ro_70:
    .word 0x3B03126F  # 0.002f
ro_74:
    .word 0x3B83126F  # 0.004f
ro_78:
    .word 0x38D1B717  # 0.0001f
ro_7C:
    .word 0x3B83126F  # 0.004f
ro_80:
    .word 0x3A83126F  # 0.001f
ro_84:
    .word 0x3B83126F  # 0.004f
ro_88:
    .word 0x38D1B717  # 0.0001f
ro_8C:
    .word 0x3CA3D70A  # 0.02f
ro_90:
    .word 0x3E99999A  # 0.3f
ro_94:
    .word 0x3E99999A  # 0.3f
ro_98:
    .word 0x3E99999A  # 0.3f
ro_9C:
    .word 0x3A83126F  # 0.001f
ro_A0:
    .word 0x3E99999A  # 0.3f
ro_A4:
    .word 0x3E99999A  # 0.3f
ro_A8:
    .word 0x3E99999A  # 0.3f
ro_AC:
    .word 0x3DCCCCCD  # 0.1f
ro_B0:
    .word 0x3DCCCCCD  # 0.1f
ro_B4:
    .word 0x3DCCCCCD  # 0.1f
ro_B8:
    .word 0x3A03126F  # 0.0005f
ro_BC:
    .word 0x3D4CCCCD  # 0.05f
ro_C0:
    .word 0x3A83126F  # 0.001f
ro_C4:
    .word 0x3A83126F  # 0.001f
ro_C8:
    .word 0x3D4CCCCD  # 0.05f
ro_CC:
    .word 0x3D4CCCCD  # 0.05f
ro_D0:
    .word 0x3D4CCCCD  # 0.05f
ro_D4:
    .word 0x3B449BA6  # 0.003f
ro_D8:
    .word 0x3D0F5C29  # 0.035f
ro_DC:
    .word 0x38D1B717  # 0.0001f
ro_E0:
    .word 0x3AC49BA6  # 0.0015f
ro_E4:
    .word 0x3C54FDF4  # 0.013f
ro_E8:
    .word 0x3CCCCCCD  # 0.025f
ro_EC:
    .word 0x3CA3D70A  # 0.02f
ro_F0:
    .word 0x3CCCCCCD  # 0.025f
ro_F4:
    .word 0x3C23D70A  # 0.01f
ro_F8:
    .word 0x3C23D70A  # 0.01f
ro_FC:
    .word 0x3C23D70A  # 0.01f
ro_100:
    .word 0x3DCCCCCD  # 0.1f
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000

dll_data
data_0:
    .word 0x000000DF
    .word 0x000001FC
    .word 0x00000200
    .word 0x000001FB
    .word 0x42B40000  # 90f
    .word 0x42960000  # 75f
    .word 0xC2B40000  # -90f
    .word 0x42960000  # 75f
    .word 0x42C80000  # 100f
    .word 0xC2AA0000  # -85f
    .word 0xC2C80000  # -100f
    .word 0xC2AA0000  # -85f
    .word 0x00000000
    .word 0x43200000  # 160f
    .word 0x00000000
    .word 0xC2E60000  # -115f
data_40:
    .word 0x3DCCCCCD  # 0.1f
data_44:
    .word 0x3E99999A  # 0.3f
data_48:
    .word 0x3DCCCCCD  # 0.1f
data_4C:
    .word 0x3E99999A  # 0.3f
data_50:
    .word 0x00000000
data_54:
    .word 0x00000000
data_58:
    .word 0x00000000
data_5C:
    .word 0x00000000

dll_bss
bss_0: .space 0x20
