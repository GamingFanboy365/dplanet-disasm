# DLL 41 (id 0x29): unk
# text 0x1730, rodata 0x160, data 0x60, bss 0x20
.include "dll.inc"

dll_header 3, 1, 1
dll_ctor   dll41_ctor
dll_dtor   dll41_dtor
dll_export dll41_func_18  # 0
dll_export dll41_func_194  # 1
dll_export dll41_func_20  # 2
dll_header_end

dll_got
got_import D_8008C958, 0x10
got_import D_8008C950, 0x14
got_import func_80016110, 0x18
got_import func_800155C4, 0x1C
got_import D_8008C9B4, 0x20
dll_gp_relocs
    .word dll41_func_20
    .word dll41_func_194
dll_data_relocs
dll_got_end

dll_text

glabel dll41_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel dll41_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel dll41_func_18
/* 0018 */ jr     $ra
/* 001C */ nop

# export 2
glabel dll41_func_20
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
glabel dll41_func_194
/* 0194 */ lui    $gp, 0x0
/* 0198 */ ori    $gp, $gp, 0x0
/* 019C */ nop
/* 01A0 */ lw     $v0, GOT_data($gp)
/* 01A4 */ addiu  $sp, $sp, -0x98
/* 01A8 */ lui    $at, 0x3F80
/* 01AC */ mtc1   $at, $f2
/* 01B0 */ sw     $ra, 0x1C($sp)
/* 01B4 */ sw     $gp, 0x18($sp)
/* 01B8 */ sw     $a3, 0xA4($sp)
/* 01BC */ addiu  $v0, $v0, %lo(data_40)
/* 01C0 */ lw     $at, GOT_ro($gp)
/* 01C4 */ lwc1   $f4, 0x0($v0)
/* 01C8 */ lwc1   $f6, %lo(ro_C)($at)
/* 01CC */ add.s  $f8, $f4, $f6
/* 01D0 */ swc1   $f8, 0x0($v0)
/* 01D4 */ lwc1   $f10, 0x0($v0)
/* 01D8 */ c.lt.s $f2, $f10
/* 01DC */ nop
/* 01E0 */ bc1f   .L1F4
/* 01E4 */ nop
/* 01E8 */ lw     $at, GOT_ro($gp)
/* 01EC */ lwc1   $f12, %lo(ro_10)($at)
/* 01F0 */ swc1   $f12, 0x0($v0)
.L1F4:
/* 01F4 */ lw     $at, GOT_ro($gp)
/* 01F8 */ lw     $v0, GOT_data($gp)
/* 01FC */ lwc1   $f12, %lo(ro_14)($at)
/* 0200 */ lw     $at, GOT_ro($gp)
/* 0204 */ addiu  $v0, $v0, %lo(data_44)
/* 0208 */ lwc1   $f16, 0x0($v0)
/* 020C */ lwc1   $f18, %lo(ro_18)($at)
/* 0210 */ add.s  $f4, $f16, $f18
/* 0214 */ swc1   $f4, 0x0($v0)
/* 0218 */ lwc1   $f6, 0x0($v0)
/* 021C */ c.lt.s $f2, $f6
/* 0220 */ nop
/* 0224 */ bc1f   .L238
/* 0228 */ nop
/* 022C */ lw     $at, GOT_ro($gp)
/* 0230 */ lwc1   $f8, %lo(ro_1C)($at)
/* 0234 */ swc1   $f8, 0x0($v0)
.L238:
/* 0238 */ bnez   $a0, .L248
/* 023C */ lw     $t6, 0xA4($sp)
/* 0240 */ b      .L1714
/* 0244 */ addiu  $v0, $zero, -0x1
.L248:
/* 0248 */ lui    $at, 0x20
/* 024C */ and    $t7, $t6, $at
/* 0250 */ beqz   $t7, .L2A8
/* 0254 */ sw     $t7, 0x28($sp)
/* 0258 */ bnel   $a2, $zero, .L26C
/* 025C */ lwc1   $f10, 0xC($a2)
/* 0260 */ b      .L1714
/* 0264 */ addiu  $v0, $zero, -0x1
/* 0268 */ lwc1   $f10, 0xC($a2)
.L26C:
/* 026C */ lb     $t1, 0xAB($sp)
/* 0270 */ swc1   $f10, 0x4C($sp)
/* 0274 */ lwc1   $f16, 0x10($a2)
/* 0278 */ swc1   $f16, 0x50($sp)
/* 027C */ lwc1   $f18, 0x14($a2)
/* 0280 */ swc1   $f18, 0x54($sp)
/* 0284 */ lwc1   $f4, 0x8($a2)
/* 0288 */ swc1   $f4, 0x48($sp)
/* 028C */ lh     $t8, 0x4($a2)
/* 0290 */ sh     $t8, 0x44($sp)
/* 0294 */ lh     $t9, 0x2($a2)
/* 0298 */ sh     $t9, 0x42($sp)
/* 029C */ lh     $t0, 0x0($a2)
/* 02A0 */ sb     $t1, 0x96($sp)
/* 02A4 */ sh     $t0, 0x40($sp)
.L2A8:
/* 02A8 */ mtc1   $zero, $f0
/* 02AC */ addiu  $t8, $a1, -0x352
/* 02B0 */ addiu  $t2, $zero, -0x1
/* 02B4 */ addiu  $t3, $zero, 0xFF
/* 02B8 */ ori    $t4, $zero, 0xFFFF
/* 02BC */ ori    $v1, $zero, 0xFFFF
/* 02C0 */ ori    $a3, $zero, 0xFFFF
/* 02C4 */ ori    $t5, $zero, 0xFFFF
/* 02C8 */ ori    $t6, $zero, 0xFFFF
/* 02CC */ ori    $t7, $zero, 0xFFFF
/* 02D0 */ sltiu  $at, $t8, 0x16
/* 02D4 */ sw     $zero, 0x78($sp)
/* 02D8 */ sw     $zero, 0x7C($sp)
/* 02DC */ sb     $a1, 0x92($sp)
/* 02E0 */ sw     $a0, 0x34($sp)
/* 02E4 */ sw     $zero, 0x3C($sp)
/* 02E8 */ sw     $t2, 0x38($sp)
/* 02EC */ sb     $t3, 0x94($sp)
/* 02F0 */ sb     $zero, 0x95($sp)
/* 02F4 */ sh     $zero, 0x76($sp)
/* 02F8 */ sh     $t4, 0x8C($sp)
/* 02FC */ sw     $t5, 0x80($sp)
/* 0300 */ sw     $t6, 0x84($sp)
/* 0304 */ sw     $t7, 0x88($sp)
/* 0308 */ sh     $zero, 0x74($sp)
/* 030C */ sh     $a3, 0x90($sp)
/* 0310 */ sh     $v1, 0x8E($sp)
/* 0314 */ swc1   $f0, 0x64($sp)
/* 0318 */ swc1   $f0, 0x68($sp)
/* 031C */ swc1   $f0, 0x6C($sp)
/* 0320 */ swc1   $f0, 0x58($sp)
/* 0324 */ swc1   $f0, 0x5C($sp)
/* 0328 */ swc1   $f0, 0x60($sp)
/* 032C */ beqz   $at, .L1644
/* 0330 */ swc1   $f0, 0x70($sp)
/* 0334 */ lw     $at, GOT_ro($gp)
/* 0338 */ sll    $t8, $t8, 2
/* 033C */ addu   $at, $at, $t8
/* 0340 */ lw     $t8, %lo(jtbl_20)($at)
/* 0344 */ addu   $t8, $t8, $gp
/* 0348 */ jr     $t8
/* 034C */ nop
.L350:
/* 0350 */ lw     $t9, GOT_func_800155C4($gp)
/* 0354 */ addiu  $a0, $zero, -0x14
/* 0358 */ addiu  $a1, $zero, 0x14
/* 035C */ jalr   $t9
/* 0360 */ nop
/* 0364 */ lw     $gp, 0x18($sp)
/* 0368 */ mtc1   $v0, $f6
/* 036C */ addiu  $a0, $zero, -0x14
/* 0370 */ lw     $at, GOT_ro($gp)
/* 0374 */ cvt.s.w $f8, $f6
/* 0378 */ lw     $t9, GOT_func_800155C4($gp)
/* 037C */ lwc1   $f10, %lo(ro_78)($at)
/* 0380 */ addiu  $a1, $zero, 0x14
/* 0384 */ mul.s  $f16, $f8, $f10
/* 0388 */ jalr   $t9
/* 038C */ swc1   $f16, 0x58($sp)
/* 0390 */ lw     $gp, 0x18($sp)
/* 0394 */ mtc1   $v0, $f18
/* 0398 */ addiu  $a0, $zero, -0x32
/* 039C */ lw     $at, GOT_ro($gp)
/* 03A0 */ cvt.s.w $f4, $f18
/* 03A4 */ lw     $t9, GOT_func_800155C4($gp)
/* 03A8 */ lwc1   $f6, %lo(ro_7C)($at)
/* 03AC */ addiu  $a1, $zero, 0x32
/* 03B0 */ mul.s  $f8, $f4, $f6
/* 03B4 */ jalr   $t9
/* 03B8 */ swc1   $f8, 0x60($sp)
/* 03BC */ mtc1   $v0, $f10
/* 03C0 */ lw     $gp, 0x18($sp)
/* 03C4 */ addiu  $a0, $zero, -0x32
/* 03C8 */ cvt.s.w $f16, $f10
/* 03CC */ lw     $t9, GOT_func_800155C4($gp)
/* 03D0 */ addiu  $a1, $zero, 0x32
/* 03D4 */ jalr   $t9
/* 03D8 */ swc1   $f16, 0x64($sp)
/* 03DC */ lw     $gp, 0x18($sp)
/* 03E0 */ mtc1   $v0, $f18
/* 03E4 */ lui    $t1, 0xA10
/* 03E8 */ lw     $at, GOT_ro($gp)
/* 03EC */ cvt.s.w $f4, $f18
/* 03F0 */ addiu  $t9, $zero, 0x258
/* 03F4 */ lwc1   $f6, %lo(ro_80)($at)
/* 03F8 */ addiu  $t0, $zero, 0xC8
/* 03FC */ ori    $t1, $t1, 0x100
/* 0400 */ addiu  $t2, $zero, 0x62
/* 0404 */ swc1   $f4, 0x6C($sp)
/* 0408 */ sw     $t9, 0x3C($sp)
/* 040C */ sb     $t0, 0x94($sp)
/* 0410 */ sw     $t1, 0x78($sp)
/* 0414 */ sh     $t2, 0x76($sp)
/* 0418 */ b      .L164C
/* 041C */ swc1   $f6, 0x70($sp)
.L420:
/* 0420 */ lw     $t9, GOT_func_800155C4($gp)
/* 0424 */ addiu  $a0, $zero, -0x14
/* 0428 */ addiu  $a1, $zero, 0x14
/* 042C */ jalr   $t9
/* 0430 */ nop
/* 0434 */ lw     $gp, 0x18($sp)
/* 0438 */ mtc1   $v0, $f8
/* 043C */ addiu  $a0, $zero, -0x14
/* 0440 */ lw     $at, GOT_ro($gp)
/* 0444 */ cvt.s.w $f10, $f8
/* 0448 */ lw     $t9, GOT_func_800155C4($gp)
/* 044C */ lwc1   $f16, %lo(ro_84)($at)
/* 0450 */ addiu  $a1, $zero, 0x14
/* 0454 */ mul.s  $f18, $f10, $f16
/* 0458 */ jalr   $t9
/* 045C */ swc1   $f18, 0x58($sp)
/* 0460 */ lw     $gp, 0x18($sp)
/* 0464 */ mtc1   $v0, $f4
/* 0468 */ addiu  $a0, $zero, -0x32
/* 046C */ lw     $at, GOT_ro($gp)
/* 0470 */ cvt.s.w $f6, $f4
/* 0474 */ lw     $t9, GOT_func_800155C4($gp)
/* 0478 */ lwc1   $f8, %lo(ro_88)($at)
/* 047C */ addiu  $a1, $zero, 0x32
/* 0480 */ mul.s  $f10, $f6, $f8
/* 0484 */ jalr   $t9
/* 0488 */ swc1   $f10, 0x60($sp)
/* 048C */ mtc1   $v0, $f16
/* 0490 */ lw     $gp, 0x18($sp)
/* 0494 */ addiu  $a0, $zero, -0xA
/* 0498 */ cvt.s.w $f18, $f16
/* 049C */ lw     $t9, GOT_func_800155C4($gp)
/* 04A0 */ addiu  $a1, $zero, 0xA
/* 04A4 */ jalr   $t9
/* 04A8 */ swc1   $f18, 0x64($sp)
/* 04AC */ lw     $gp, 0x18($sp)
/* 04B0 */ mtc1   $v0, $f4
/* 04B4 */ lui    $t5, 0xA10
/* 04B8 */ lw     $at, GOT_ro($gp)
/* 04BC */ cvt.s.w $f6, $f4
/* 04C0 */ addiu  $t3, $zero, 0x258
/* 04C4 */ lwc1   $f8, %lo(ro_8C)($at)
/* 04C8 */ addiu  $t4, $zero, 0xC8
/* 04CC */ ori    $t5, $t5, 0x100
/* 04D0 */ addiu  $t6, $zero, 0x62
/* 04D4 */ swc1   $f6, 0x6C($sp)
/* 04D8 */ sw     $t3, 0x3C($sp)
/* 04DC */ sb     $t4, 0x94($sp)
/* 04E0 */ sw     $t5, 0x78($sp)
/* 04E4 */ sh     $t6, 0x76($sp)
/* 04E8 */ b      .L164C
/* 04EC */ swc1   $f8, 0x70($sp)
.L4F0:
/* 04F0 */ lw     $t9, GOT_func_800155C4($gp)
/* 04F4 */ addiu  $a0, $zero, -0x64
/* 04F8 */ addiu  $a1, $zero, 0x64
/* 04FC */ jalr   $t9
/* 0500 */ nop
/* 0504 */ lw     $gp, 0x18($sp)
/* 0508 */ mtc1   $v0, $f10
/* 050C */ addiu  $a0, $zero, -0x64
/* 0510 */ lw     $at, GOT_ro($gp)
/* 0514 */ cvt.s.w $f16, $f10
/* 0518 */ lw     $t9, GOT_func_800155C4($gp)
/* 051C */ lwc1   $f18, %lo(ro_90)($at)
/* 0520 */ addiu  $a1, $zero, 0x64
/* 0524 */ mul.s  $f4, $f16, $f18
/* 0528 */ jalr   $t9
/* 052C */ swc1   $f4, 0x64($sp)
/* 0530 */ lw     $gp, 0x18($sp)
/* 0534 */ mtc1   $v0, $f6
/* 0538 */ addiu  $a0, $zero, -0xA
/* 053C */ lw     $at, GOT_ro($gp)
/* 0540 */ cvt.s.w $f8, $f6
/* 0544 */ lw     $t9, GOT_func_800155C4($gp)
/* 0548 */ lwc1   $f10, %lo(ro_94)($at)
/* 054C */ addiu  $a1, $zero, 0x78
/* 0550 */ mul.s  $f16, $f8, $f10
/* 0554 */ jalr   $t9
/* 0558 */ swc1   $f16, 0x6C($sp)
/* 055C */ lw     $gp, 0x18($sp)
/* 0560 */ mtc1   $v0, $f18
/* 0564 */ addiu  $a0, $zero, 0x2
/* 0568 */ lw     $at, GOT_ro($gp)
/* 056C */ cvt.s.w $f4, $f18
/* 0570 */ lw     $t9, GOT_func_800155C4($gp)
/* 0574 */ lwc1   $f6, %lo(ro_98)($at)
/* 0578 */ addiu  $a1, $zero, 0x64
/* 057C */ mul.s  $f8, $f4, $f6
/* 0580 */ jalr   $t9
/* 0584 */ swc1   $f8, 0x68($sp)
/* 0588 */ lw     $gp, 0x18($sp)
/* 058C */ mtc1   $v0, $f10
/* 0590 */ lui    $t9, 0x18
/* 0594 */ lw     $at, GOT_ro($gp)
/* 0598 */ cvt.s.w $f16, $f10
/* 059C */ addiu  $t7, $zero, 0x3C
/* 05A0 */ lwc1   $f18, %lo(ro_9C)($at)
/* 05A4 */ lw     $at, GOT_ro($gp)
/* 05A8 */ addiu  $t8, $zero, 0x9B
/* 05AC */ ori    $t9, $t9, 0x201
/* 05B0 */ mul.s  $f4, $f16, $f18
/* 05B4 */ lwc1   $f6, %lo(ro_A0)($at)
/* 05B8 */ addiu  $t0, $zero, 0x5F
/* 05BC */ ori    $t1, $zero, 0xFF00
/* 05C0 */ ori    $v1, $zero, 0xFF00
/* 05C4 */ ori    $a3, $zero, 0x9B00
/* 05C8 */ ori    $t2, $zero, 0x9600
/* 05CC */ addiu  $t3, $zero, 0x1400
/* 05D0 */ addiu  $t4, $zero, 0x1400
/* 05D4 */ addiu  $t5, $zero, 0x20
/* 05D8 */ swc1   $f4, 0x5C($sp)
/* 05DC */ sw     $t7, 0x3C($sp)
/* 05E0 */ sb     $t8, 0x94($sp)
/* 05E4 */ sw     $t9, 0x78($sp)
/* 05E8 */ sh     $t0, 0x76($sp)
/* 05EC */ sh     $t1, 0x8C($sp)
/* 05F0 */ sw     $t2, 0x80($sp)
/* 05F4 */ sw     $t3, 0x84($sp)
/* 05F8 */ sw     $t4, 0x88($sp)
/* 05FC */ sw     $t5, 0x7C($sp)
/* 0600 */ sh     $a3, 0x90($sp)
/* 0604 */ sh     $v1, 0x8E($sp)
/* 0608 */ b      .L164C
/* 060C */ swc1   $f6, 0x70($sp)
.L610:
/* 0610 */ lw     $t9, GOT_func_800155C4($gp)
/* 0614 */ addiu  $a0, $zero, -0x1E
/* 0618 */ addiu  $a1, $zero, 0x1E
/* 061C */ jalr   $t9
/* 0620 */ nop
/* 0624 */ mtc1   $v0, $f8
/* 0628 */ lw     $gp, 0x18($sp)
/* 062C */ addiu  $a0, $zero, -0x1E
/* 0630 */ cvt.s.w $f10, $f8
/* 0634 */ lw     $t9, GOT_func_800155C4($gp)
/* 0638 */ addiu  $a1, $zero, 0x1E
/* 063C */ jalr   $t9
/* 0640 */ swc1   $f10, 0x64($sp)
/* 0644 */ mtc1   $v0, $f16
/* 0648 */ lw     $gp, 0x18($sp)
/* 064C */ addiu  $a0, $zero, 0x1E
/* 0650 */ cvt.s.w $f18, $f16
/* 0654 */ lw     $t9, GOT_func_800155C4($gp)
/* 0658 */ addiu  $a1, $zero, 0x28
/* 065C */ jalr   $t9
/* 0660 */ swc1   $f18, 0x6C($sp)
/* 0664 */ mtc1   $v0, $f4
/* 0668 */ lui    $at, 0x428C
/* 066C */ mtc1   $at, $f8
/* 0670 */ cvt.s.w $f6, $f4
/* 0674 */ lw     $gp, 0x18($sp)
/* 0678 */ addiu  $a0, $zero, -0x28
/* 067C */ addiu  $a1, $zero, 0x28
/* 0680 */ lw     $t9, GOT_func_800155C4($gp)
/* 0684 */ add.s  $f10, $f6, $f8
/* 0688 */ jalr   $t9
/* 068C */ swc1   $f10, 0x68($sp)
/* 0690 */ lw     $gp, 0x18($sp)
/* 0694 */ mtc1   $v0, $f16
/* 0698 */ addiu  $a0, $zero, -0x28
/* 069C */ lw     $at, GOT_ro($gp)
/* 06A0 */ cvt.s.w $f18, $f16
/* 06A4 */ lw     $t9, GOT_func_800155C4($gp)
/* 06A8 */ lwc1   $f4, %lo(ro_A4)($at)
/* 06AC */ addiu  $a1, $zero, 0x28
/* 06B0 */ mul.s  $f6, $f18, $f4
/* 06B4 */ jalr   $t9
/* 06B8 */ swc1   $f6, 0x58($sp)
/* 06BC */ lw     $gp, 0x18($sp)
/* 06C0 */ mtc1   $v0, $f8
/* 06C4 */ or     $a0, $zero, $zero
/* 06C8 */ lw     $at, GOT_ro($gp)
/* 06CC */ cvt.s.w $f10, $f8
/* 06D0 */ lw     $t9, GOT_func_800155C4($gp)
/* 06D4 */ lwc1   $f16, %lo(ro_A8)($at)
/* 06D8 */ addiu  $a1, $zero, 0x64
/* 06DC */ mul.s  $f18, $f10, $f16
/* 06E0 */ jalr   $t9
/* 06E4 */ swc1   $f18, 0x60($sp)
/* 06E8 */ lw     $gp, 0x18($sp)
/* 06EC */ mtc1   $v0, $f4
/* 06F0 */ addiu  $a0, $zero, 0x14
/* 06F4 */ lw     $at, GOT_ro($gp)
/* 06F8 */ cvt.s.w $f6, $f4
/* 06FC */ lw     $t9, GOT_func_800155C4($gp)
/* 0700 */ lwc1   $f8, %lo(ro_AC)($at)
/* 0704 */ addiu  $a1, $zero, 0x50
/* 0708 */ mul.s  $f10, $f6, $f8
/* 070C */ jalr   $t9
/* 0710 */ swc1   $f10, 0x5C($sp)
/* 0714 */ lw     $gp, 0x18($sp)
/* 0718 */ mtc1   $v0, $f16
/* 071C */ or     $a0, $zero, $zero
/* 0720 */ lw     $at, GOT_ro($gp)
/* 0724 */ cvt.s.w $f18, $f16
/* 0728 */ lw     $t9, GOT_func_800155C4($gp)
/* 072C */ lwc1   $f4, %lo(ro_B0)($at)
/* 0730 */ addiu  $a1, $zero, 0x118
/* 0734 */ mul.s  $f6, $f18, $f4
/* 0738 */ jalr   $t9
/* 073C */ swc1   $f6, 0x70($sp)
/* 0740 */ lui    $t8, 0x8100
/* 0744 */ addiu  $t6, $v0, 0xB4
/* 0748 */ addiu  $t7, $zero, 0xFE
/* 074C */ ori    $t8, $t8, 0x8000
/* 0750 */ addiu  $t9, $zero, 0x284
/* 0754 */ addiu  $t0, $zero, 0x208
/* 0758 */ sw     $t6, 0x3C($sp)
/* 075C */ lw     $gp, 0x18($sp)
/* 0760 */ sb     $t7, 0x94($sp)
/* 0764 */ sw     $t8, 0x78($sp)
/* 0768 */ sw     $t9, 0x38($sp)
/* 076C */ b      .L164C
/* 0770 */ sh     $t0, 0x76($sp)
.L774:
/* 0774 */ bnez   $a2, .L7A0
/* 0778 */ ori    $t7, $zero, 0xFE00
/* 077C */ lw     $v0, GOT_bss($gp)
/* 0780 */ addiu  $a2, $v0, %lo(bss_0)
/* 0784 */ swc1   $f0, 0xC($a2)
/* 0788 */ swc1   $f0, 0x10($a2)
/* 078C */ swc1   $f0, 0x14($a2)
/* 0790 */ swc1   $f2, 0x8($a2)
/* 0794 */ sh     $zero, 0x0($a2)
/* 0798 */ sh     $zero, 0x2($a2)
/* 079C */ sh     $zero, 0x4($a2)
.L7A0:
/* 07A0 */ bnez   $a2, .L7B0
/* 07A4 */ ori    $t8, $zero, 0xFE00
/* 07A8 */ b      .L1714
/* 07AC */ addiu  $v0, $zero, -0x1
.L7B0:
/* 07B0 */ lbu    $t1, 0x5($a2)
/* 07B4 */ lw     $at, GOT_ro($gp)
/* 07B8 */ ori    $t9, $zero, 0xFE00
/* 07BC */ sll    $t2, $t1, 8
/* 07C0 */ sh     $t2, 0x8C($sp)
/* 07C4 */ lbu    $t3, 0x3($a2)
/* 07C8 */ lwc1   $f8, %lo(ro_B4)($at)
/* 07CC */ lui    $t2, 0x800
/* 07D0 */ sll    $t4, $t3, 8
/* 07D4 */ sh     $t4, 0x8E($sp)
/* 07D8 */ lbu    $t5, 0x1($a2)
/* 07DC */ addiu  $t0, $zero, 0x1E
/* 07E0 */ addiu  $t1, $zero, 0x78
/* 07E4 */ ori    $t2, $t2, 0x201
/* 07E8 */ addiu  $t3, $zero, 0x20
/* 07EC */ addiu  $t4, $zero, 0x71
/* 07F0 */ sll    $t6, $t5, 8
/* 07F4 */ sh     $t6, 0x90($sp)
/* 07F8 */ sw     $t7, 0x80($sp)
/* 07FC */ sw     $t8, 0x84($sp)
/* 0800 */ sw     $t9, 0x88($sp)
/* 0804 */ sw     $t0, 0x3C($sp)
/* 0808 */ sb     $t1, 0x94($sp)
/* 080C */ sw     $t2, 0x78($sp)
/* 0810 */ sw     $t3, 0x7C($sp)
/* 0814 */ sh     $t4, 0x76($sp)
/* 0818 */ b      .L164C
/* 081C */ swc1   $f8, 0x70($sp)
.L820:
/* 0820 */ lw     $t9, GOT_func_800155C4($gp)
/* 0824 */ addiu  $a0, $zero, -0x1E
/* 0828 */ addiu  $a1, $zero, 0x1E
/* 082C */ jalr   $t9
/* 0830 */ nop
/* 0834 */ mtc1   $v0, $f10
/* 0838 */ lw     $gp, 0x18($sp)
/* 083C */ addiu  $a0, $zero, -0x1E
/* 0840 */ cvt.s.w $f16, $f10
/* 0844 */ lw     $t9, GOT_func_800155C4($gp)
/* 0848 */ addiu  $a1, $zero, 0x1E
/* 084C */ jalr   $t9
/* 0850 */ swc1   $f16, 0x64($sp)
/* 0854 */ mtc1   $v0, $f18
/* 0858 */ lw     $gp, 0x18($sp)
/* 085C */ addiu  $a0, $zero, 0x1E
/* 0860 */ cvt.s.w $f4, $f18
/* 0864 */ lw     $t9, GOT_func_800155C4($gp)
/* 0868 */ addiu  $a1, $zero, 0x28
/* 086C */ jalr   $t9
/* 0870 */ swc1   $f4, 0x6C($sp)
/* 0874 */ mtc1   $v0, $f6
/* 0878 */ lui    $at, 0x428C
/* 087C */ mtc1   $at, $f10
/* 0880 */ cvt.s.w $f8, $f6
/* 0884 */ lw     $gp, 0x18($sp)
/* 0888 */ addiu  $a0, $zero, -0xA
/* 088C */ addiu  $a1, $zero, 0xA
/* 0890 */ lw     $t9, GOT_func_800155C4($gp)
/* 0894 */ add.s  $f16, $f8, $f10
/* 0898 */ jalr   $t9
/* 089C */ swc1   $f16, 0x68($sp)
/* 08A0 */ lw     $gp, 0x18($sp)
/* 08A4 */ mtc1   $v0, $f18
/* 08A8 */ addiu  $a0, $zero, -0xA
/* 08AC */ lw     $at, GOT_ro($gp)
/* 08B0 */ cvt.s.w $f4, $f18
/* 08B4 */ lw     $t9, GOT_func_800155C4($gp)
/* 08B8 */ lwc1   $f6, %lo(ro_B8)($at)
/* 08BC */ addiu  $a1, $zero, 0xA
/* 08C0 */ mul.s  $f8, $f4, $f6
/* 08C4 */ jalr   $t9
/* 08C8 */ swc1   $f8, 0x58($sp)
/* 08CC */ lw     $gp, 0x18($sp)
/* 08D0 */ mtc1   $v0, $f10
/* 08D4 */ or     $a0, $zero, $zero
/* 08D8 */ lw     $at, GOT_ro($gp)
/* 08DC */ cvt.s.w $f16, $f10
/* 08E0 */ lw     $t9, GOT_func_800155C4($gp)
/* 08E4 */ lwc1   $f18, %lo(ro_BC)($at)
/* 08E8 */ addiu  $a1, $zero, 0x64
/* 08EC */ mul.s  $f4, $f16, $f18
/* 08F0 */ jalr   $t9
/* 08F4 */ swc1   $f4, 0x60($sp)
/* 08F8 */ lw     $gp, 0x18($sp)
/* 08FC */ mtc1   $v0, $f6
/* 0900 */ addiu  $a0, $zero, 0x14
/* 0904 */ lw     $at, GOT_ro($gp)
/* 0908 */ cvt.s.w $f8, $f6
/* 090C */ lw     $t9, GOT_func_800155C4($gp)
/* 0910 */ lwc1   $f10, %lo(ro_C0)($at)
/* 0914 */ addiu  $a1, $zero, 0x50
/* 0918 */ mul.s  $f16, $f8, $f10
/* 091C */ jalr   $t9
/* 0920 */ swc1   $f16, 0x5C($sp)
/* 0924 */ lw     $gp, 0x18($sp)
/* 0928 */ mtc1   $v0, $f18
/* 092C */ or     $a0, $zero, $zero
/* 0930 */ lw     $at, GOT_ro($gp)
/* 0934 */ cvt.s.w $f4, $f18
/* 0938 */ lw     $t9, GOT_func_800155C4($gp)
/* 093C */ lwc1   $f6, %lo(ro_C4)($at)
/* 0940 */ addiu  $a1, $zero, 0x118
/* 0944 */ mul.s  $f8, $f4, $f6
/* 0948 */ jalr   $t9
/* 094C */ swc1   $f8, 0x70($sp)
/* 0950 */ lui    $t7, 0x8100
/* 0954 */ addiu  $t5, $v0, 0xB4
/* 0958 */ addiu  $t6, $zero, 0xFE
/* 095C */ ori    $t7, $t7, 0x8000
/* 0960 */ addiu  $t8, $zero, 0x284
/* 0964 */ addiu  $t9, $zero, 0x208
/* 0968 */ sw     $t5, 0x3C($sp)
/* 096C */ lw     $gp, 0x18($sp)
/* 0970 */ sb     $t6, 0x94($sp)
/* 0974 */ sw     $t7, 0x78($sp)
/* 0978 */ sw     $t8, 0x38($sp)
/* 097C */ b      .L164C
/* 0980 */ sh     $t9, 0x76($sp)
.L984:
/* 0984 */ lw     $at, GOT_ro($gp)
/* 0988 */ lui    $t1, 0xA10
/* 098C */ addiu  $t0, $zero, 0x64
/* 0990 */ lwc1   $f10, %lo(ro_C8)($at)
/* 0994 */ ori    $t1, $t1, 0x208
/* 0998 */ addiu  $t2, $zero, 0x91
/* 099C */ sw     $t0, 0x3C($sp)
/* 09A0 */ sb     $zero, 0x95($sp)
/* 09A4 */ sw     $t1, 0x78($sp)
/* 09A8 */ sh     $t2, 0x76($sp)
/* 09AC */ b      .L164C
/* 09B0 */ swc1   $f10, 0x70($sp)
.L9B4:
/* 09B4 */ lw     $t9, GOT_func_800155C4($gp)
/* 09B8 */ addiu  $a0, $zero, -0x2
/* 09BC */ addiu  $a1, $zero, 0x2
/* 09C0 */ jalr   $t9
/* 09C4 */ nop
/* 09C8 */ mtc1   $v0, $f16
/* 09CC */ lw     $gp, 0x18($sp)
/* 09D0 */ addiu  $a0, $zero, -0x2
/* 09D4 */ cvt.s.w $f18, $f16
/* 09D8 */ lw     $t9, GOT_func_800155C4($gp)
/* 09DC */ addiu  $a1, $zero, 0x2
/* 09E0 */ jalr   $t9
/* 09E4 */ swc1   $f18, 0x64($sp)
/* 09E8 */ mtc1   $v0, $f4
/* 09EC */ lw     $gp, 0x18($sp)
/* 09F0 */ addiu  $a0, $zero, -0x14
/* 09F4 */ cvt.s.w $f6, $f4
/* 09F8 */ lw     $t9, GOT_func_800155C4($gp)
/* 09FC */ addiu  $a1, $zero, 0x14
/* 0A00 */ jalr   $t9
/* 0A04 */ swc1   $f6, 0x6C($sp)
/* 0A08 */ lw     $gp, 0x18($sp)
/* 0A0C */ mtc1   $v0, $f8
/* 0A10 */ addiu  $a0, $zero, -0x14
/* 0A14 */ lw     $at, GOT_ro($gp)
/* 0A18 */ cvt.s.w $f10, $f8
/* 0A1C */ lw     $t9, GOT_func_800155C4($gp)
/* 0A20 */ lwc1   $f16, %lo(ro_CC)($at)
/* 0A24 */ addiu  $a1, $zero, 0x14
/* 0A28 */ mul.s  $f18, $f10, $f16
/* 0A2C */ jalr   $t9
/* 0A30 */ swc1   $f18, 0x58($sp)
/* 0A34 */ lw     $gp, 0x18($sp)
/* 0A38 */ mtc1   $v0, $f4
/* 0A3C */ or     $a0, $zero, $zero
/* 0A40 */ lw     $at, GOT_ro($gp)
/* 0A44 */ cvt.s.w $f6, $f4
/* 0A48 */ lw     $t9, GOT_func_800155C4($gp)
/* 0A4C */ lwc1   $f8, %lo(ro_D0)($at)
/* 0A50 */ addiu  $a1, $zero, 0x50
/* 0A54 */ mul.s  $f10, $f6, $f8
/* 0A58 */ jalr   $t9
/* 0A5C */ swc1   $f10, 0x60($sp)
/* 0A60 */ lw     $gp, 0x18($sp)
/* 0A64 */ mtc1   $v0, $f16
/* 0A68 */ addiu  $a0, $zero, 0x28
/* 0A6C */ lw     $at, GOT_ro($gp)
/* 0A70 */ cvt.s.w $f18, $f16
/* 0A74 */ lw     $t9, GOT_func_800155C4($gp)
/* 0A78 */ lwc1   $f4, %lo(ro_D4)($at)
/* 0A7C */ addiu  $a1, $zero, 0x50
/* 0A80 */ mul.s  $f6, $f18, $f4
/* 0A84 */ jalr   $t9
/* 0A88 */ swc1   $f6, 0x5C($sp)
/* 0A8C */ lw     $gp, 0x18($sp)
/* 0A90 */ mtc1   $v0, $f8
/* 0A94 */ or     $a0, $zero, $zero
/* 0A98 */ lw     $at, GOT_ro($gp)
/* 0A9C */ cvt.s.w $f10, $f8
/* 0AA0 */ lw     $t9, GOT_func_800155C4($gp)
/* 0AA4 */ lwc1   $f16, %lo(ro_D8)($at)
/* 0AA8 */ addiu  $a1, $zero, 0x17C
/* 0AAC */ mul.s  $f18, $f10, $f16
/* 0AB0 */ jalr   $t9
/* 0AB4 */ swc1   $f18, 0x70($sp)
/* 0AB8 */ lui    $t5, 0x8040
/* 0ABC */ addiu  $t3, $v0, 0xB4
/* 0AC0 */ addiu  $t4, $zero, 0xFF
/* 0AC4 */ ori    $t5, $t5, 0x109
/* 0AC8 */ addiu  $t6, $zero, 0x47
/* 0ACC */ sw     $t3, 0x3C($sp)
/* 0AD0 */ lw     $gp, 0x18($sp)
/* 0AD4 */ sb     $t4, 0x94($sp)
/* 0AD8 */ sw     $t5, 0x78($sp)
/* 0ADC */ b      .L164C
/* 0AE0 */ sh     $t6, 0x76($sp)
.LAE4:
/* 0AE4 */ lw     $t9, GOT_func_800155C4($gp)
/* 0AE8 */ addiu  $a0, $zero, -0x4
/* 0AEC */ addiu  $a1, $zero, 0x4
/* 0AF0 */ jalr   $t9
/* 0AF4 */ nop
/* 0AF8 */ mtc1   $v0, $f4
/* 0AFC */ lw     $gp, 0x18($sp)
/* 0B00 */ addiu  $a0, $zero, -0x4
/* 0B04 */ cvt.s.w $f6, $f4
/* 0B08 */ lw     $t9, GOT_func_800155C4($gp)
/* 0B0C */ addiu  $a1, $zero, 0x4
/* 0B10 */ jalr   $t9
/* 0B14 */ swc1   $f6, 0x64($sp)
/* 0B18 */ mtc1   $v0, $f8
/* 0B1C */ lw     $gp, 0x18($sp)
/* 0B20 */ addiu  $a0, $zero, 0xA
/* 0B24 */ cvt.s.w $f10, $f8
/* 0B28 */ lw     $t9, GOT_func_800155C4($gp)
/* 0B2C */ addiu  $a1, $zero, 0x14
/* 0B30 */ jalr   $t9
/* 0B34 */ swc1   $f10, 0x6C($sp)
/* 0B38 */ mtc1   $v0, $f16
/* 0B3C */ lw     $gp, 0x18($sp)
/* 0B40 */ addiu  $a0, $zero, -0xA
/* 0B44 */ cvt.s.w $f18, $f16
/* 0B48 */ lw     $t9, GOT_func_800155C4($gp)
/* 0B4C */ addiu  $a1, $zero, 0xA
/* 0B50 */ jalr   $t9
/* 0B54 */ swc1   $f18, 0x68($sp)
/* 0B58 */ lw     $gp, 0x18($sp)
/* 0B5C */ mtc1   $v0, $f4
/* 0B60 */ addiu  $a0, $zero, -0xA
/* 0B64 */ lw     $at, GOT_ro($gp)
/* 0B68 */ cvt.s.w $f6, $f4
/* 0B6C */ lw     $t9, GOT_func_800155C4($gp)
/* 0B70 */ lwc1   $f8, %lo(ro_DC)($at)
/* 0B74 */ addiu  $a1, $zero, 0xA
/* 0B78 */ mul.s  $f10, $f6, $f8
/* 0B7C */ jalr   $t9
/* 0B80 */ swc1   $f10, 0x58($sp)
/* 0B84 */ lw     $gp, 0x18($sp)
/* 0B88 */ mtc1   $v0, $f16
/* 0B8C */ or     $a0, $zero, $zero
/* 0B90 */ lw     $at, GOT_ro($gp)
/* 0B94 */ cvt.s.w $f18, $f16
/* 0B98 */ lw     $t9, GOT_func_800155C4($gp)
/* 0B9C */ lwc1   $f4, %lo(ro_E0)($at)
/* 0BA0 */ addiu  $a1, $zero, 0x64
/* 0BA4 */ mul.s  $f6, $f18, $f4
/* 0BA8 */ jalr   $t9
/* 0BAC */ swc1   $f6, 0x60($sp)
/* 0BB0 */ lw     $gp, 0x18($sp)
/* 0BB4 */ mtc1   $v0, $f8
/* 0BB8 */ addiu  $a0, $zero, 0x14
/* 0BBC */ lw     $at, GOT_ro($gp)
/* 0BC0 */ cvt.s.w $f10, $f8
/* 0BC4 */ lw     $t9, GOT_func_800155C4($gp)
/* 0BC8 */ lwc1   $f16, %lo(ro_E4)($at)
/* 0BCC */ addiu  $a1, $zero, 0x50
/* 0BD0 */ mul.s  $f18, $f10, $f16
/* 0BD4 */ jalr   $t9
/* 0BD8 */ swc1   $f18, 0x5C($sp)
/* 0BDC */ lw     $gp, 0x18($sp)
/* 0BE0 */ mtc1   $v0, $f4
/* 0BE4 */ or     $a0, $zero, $zero
/* 0BE8 */ lw     $at, GOT_ro($gp)
/* 0BEC */ cvt.s.w $f6, $f4
/* 0BF0 */ lw     $t9, GOT_func_800155C4($gp)
/* 0BF4 */ lwc1   $f8, %lo(ro_E8)($at)
/* 0BF8 */ addiu  $a1, $zero, 0x118
/* 0BFC */ mul.s  $f10, $f6, $f8
/* 0C00 */ jalr   $t9
/* 0C04 */ swc1   $f10, 0x70($sp)
/* 0C08 */ lui    $t9, 0x100
/* 0C0C */ addiu  $t7, $v0, 0xB4
/* 0C10 */ addiu  $t8, $zero, 0xFE
/* 0C14 */ ori    $t9, $t9, 0x1
/* 0C18 */ addiu  $t0, $zero, 0x284
/* 0C1C */ addiu  $t1, $zero, 0x208
/* 0C20 */ sw     $t7, 0x3C($sp)
/* 0C24 */ lw     $gp, 0x18($sp)
/* 0C28 */ sb     $t8, 0x94($sp)
/* 0C2C */ sw     $t9, 0x78($sp)
/* 0C30 */ sw     $t0, 0x38($sp)
/* 0C34 */ b      .L164C
/* 0C38 */ sh     $t1, 0x76($sp)
.LC3C:
/* 0C3C */ lui    $t4, 0x58
/* 0C40 */ addiu  $t2, $zero, 0x46
/* 0C44 */ addiu  $t3, $zero, 0xFF
/* 0C48 */ ori    $t4, $t4, 0x101
/* 0C4C */ addiu  $t5, $zero, 0x17C
/* 0C50 */ swc1   $f12, 0x70($sp)
/* 0C54 */ sw     $t2, 0x3C($sp)
/* 0C58 */ sb     $t3, 0x94($sp)
/* 0C5C */ sw     $t4, 0x78($sp)
/* 0C60 */ b      .L164C
/* 0C64 */ sh     $t5, 0x76($sp)
.LC68:
/* 0C68 */ lw     $at, GOT_ro($gp)
/* 0C6C */ lw     $t9, GOT_func_800155C4($gp)
/* 0C70 */ addiu  $t6, $zero, 0x96
/* 0C74 */ lwc1   $f16, %lo(ro_EC)($at)
/* 0C78 */ addiu  $t7, $zero, 0xFF
/* 0C7C */ sw     $t6, 0x3C($sp)
/* 0C80 */ sb     $t7, 0x94($sp)
/* 0C84 */ or     $a0, $zero, $zero
/* 0C88 */ addiu  $a1, $zero, 0x14
/* 0C8C */ jalr   $t9
/* 0C90 */ swc1   $f16, 0x70($sp)
/* 0C94 */ lw     $gp, 0x18($sp)
/* 0C98 */ mtc1   $v0, $f18
/* 0C9C */ lui    $t8, 0x8
/* 0CA0 */ lw     $at, GOT_ro($gp)
/* 0CA4 */ cvt.s.w $f4, $f18
/* 0CA8 */ ori    $t8, $t8, 0x201
/* 0CAC */ lwc1   $f6, %lo(ro_F0)($at)
/* 0CB0 */ addiu  $t9, $zero, 0x62
/* 0CB4 */ sw     $t8, 0x78($sp)
/* 0CB8 */ sh     $t9, 0x76($sp)
/* 0CBC */ mul.s  $f8, $f4, $f6
/* 0CC0 */ b      .L164C
/* 0CC4 */ swc1   $f8, 0x5C($sp)
.LCC8:
/* 0CC8 */ bnez   $a2, .LCF4
/* 0CCC */ nop
/* 0CD0 */ lw     $v0, GOT_bss($gp)
/* 0CD4 */ addiu  $a2, $v0, %lo(bss_0)
/* 0CD8 */ swc1   $f0, 0xC($a2)
/* 0CDC */ swc1   $f0, 0x10($a2)
/* 0CE0 */ swc1   $f0, 0x14($a2)
/* 0CE4 */ swc1   $f2, 0x8($a2)
/* 0CE8 */ sh     $zero, 0x0($a2)
/* 0CEC */ sh     $zero, 0x2($a2)
/* 0CF0 */ sh     $zero, 0x4($a2)
.LCF4:
/* 0CF4 */ bnel   $a2, $zero, .LD08
/* 0CF8 */ lwc1   $f10, 0xC($a2)
/* 0CFC */ b      .L1714
/* 0D00 */ addiu  $v0, $zero, -0x1
/* 0D04 */ lwc1   $f10, 0xC($a2)
.LD08:
/* 0D08 */ lw     $at, GOT_ro($gp)
/* 0D0C */ addiu  $t1, $zero, 0x3C
/* 0D10 */ swc1   $f10, 0x64($sp)
/* 0D14 */ lwc1   $f16, 0x10($a2)
/* 0D18 */ lwc1   $f8, %lo(ro_F4)($at)
/* 0D1C */ lw     $at, GOT_ro($gp)
/* 0D20 */ swc1   $f16, 0x68($sp)
/* 0D24 */ lwc1   $f18, 0x14($a2)
/* 0D28 */ lwc1   $f16, %lo(ro_F8)($at)
/* 0D2C */ ori    $t2, $zero, 0xFF00
/* 0D30 */ swc1   $f18, 0x6C($sp)
/* 0D34 */ lh     $t0, 0x4($a2)
/* 0D38 */ ori    $t3, $zero, 0xFF00
/* 0D3C */ ori    $t4, $zero, 0xFF00
/* 0D40 */ mtc1   $t0, $f4
/* 0D44 */ sw     $t1, 0x3C($sp)
/* 0D48 */ sh     $t2, 0x8C($sp)
/* 0D4C */ cvt.s.w $f6, $f4
/* 0D50 */ sh     $t3, 0x8E($sp)
/* 0D54 */ sh     $t4, 0x90($sp)
/* 0D58 */ ori    $t9, $zero, 0xFF00
/* 0D5C */ addiu  $t0, $zero, 0x60
/* 0D60 */ addiu  $t2, $zero, 0x201
/* 0D64 */ mul.s  $f10, $f6, $f8
/* 0D68 */ addiu  $t3, $zero, 0x76
/* 0D6C */ mul.s  $f18, $f10, $f16
/* 0D70 */ swc1   $f18, 0x70($sp)
/* 0D74 */ lh     $t5, 0x4($a2)
/* 0D78 */ sll    $t6, $t5, 8
/* 0D7C */ sw     $t6, 0x80($sp)
/* 0D80 */ lh     $t7, 0x4($a2)
/* 0D84 */ sw     $t9, 0x88($sp)
/* 0D88 */ sw     $t0, 0x7C($sp)
/* 0D8C */ sll    $t8, $t7, 8
/* 0D90 */ sw     $t8, 0x84($sp)
/* 0D94 */ lh     $t1, 0x4($a2)
/* 0D98 */ sw     $t2, 0x78($sp)
/* 0D9C */ sh     $t3, 0x76($sp)
/* 0DA0 */ b      .L164C
/* 0DA4 */ sb     $t1, 0x94($sp)
.LDA8:
/* 0DA8 */ bnez   $a2, .LDD4
/* 0DAC */ addiu  $t4, $zero, 0xA
/* 0DB0 */ lw     $v0, GOT_bss($gp)
/* 0DB4 */ addiu  $a2, $v0, %lo(bss_0)
/* 0DB8 */ swc1   $f0, 0xC($a2)
/* 0DBC */ swc1   $f0, 0x10($a2)
/* 0DC0 */ swc1   $f0, 0x14($a2)
/* 0DC4 */ swc1   $f2, 0x8($a2)
/* 0DC8 */ sh     $zero, 0x0($a2)
/* 0DCC */ sh     $zero, 0x2($a2)
/* 0DD0 */ sh     $zero, 0x4($a2)
.LDD4:
/* 0DD4 */ lwc1   $f4, 0xC($a2)
/* 0DD8 */ lui    $t6, 0x58
/* 0DDC */ addiu  $t5, $zero, 0xFF
/* 0DE0 */ swc1   $f4, 0x64($sp)
/* 0DE4 */ lwc1   $f6, 0x10($a2)
/* 0DE8 */ ori    $t6, $t6, 0x101
/* 0DEC */ addiu  $t7, $zero, 0xDC
/* 0DF0 */ swc1   $f6, 0x68($sp)
/* 0DF4 */ lwc1   $f8, 0x14($a2)
/* 0DF8 */ swc1   $f12, 0x70($sp)
/* 0DFC */ sw     $t4, 0x3C($sp)
/* 0E00 */ sb     $t5, 0x94($sp)
/* 0E04 */ sw     $t6, 0x78($sp)
/* 0E08 */ sh     $t7, 0x76($sp)
/* 0E0C */ b      .L164C
/* 0E10 */ swc1   $f8, 0x6C($sp)
.LE14:
/* 0E14 */ bnez   $a2, .LE40
/* 0E18 */ nop
/* 0E1C */ lw     $v0, GOT_bss($gp)
/* 0E20 */ addiu  $a2, $v0, %lo(bss_0)
/* 0E24 */ swc1   $f0, 0xC($a2)
/* 0E28 */ swc1   $f0, 0x10($a2)
/* 0E2C */ swc1   $f0, 0x14($a2)
/* 0E30 */ swc1   $f2, 0x8($a2)
/* 0E34 */ sh     $zero, 0x0($a2)
/* 0E38 */ sh     $zero, 0x2($a2)
/* 0E3C */ sh     $zero, 0x4($a2)
.LE40:
/* 0E40 */ bnel   $a2, $zero, .LE54
/* 0E44 */ lwc1   $f10, 0xC($a2)
/* 0E48 */ b      .L1714
/* 0E4C */ addiu  $v0, $zero, -0x1
/* 0E50 */ lwc1   $f10, 0xC($a2)
.LE54:
/* 0E54 */ lui    $at, 0x437F
/* 0E58 */ mtc1   $at, $f8
/* 0E5C */ swc1   $f10, 0x64($sp)
/* 0E60 */ lwc1   $f16, 0x10($a2)
/* 0E64 */ lw     $at, GOT_ro($gp)
/* 0E68 */ addiu  $t9, $zero, 0xA
/* 0E6C */ swc1   $f16, 0x68($sp)
/* 0E70 */ lwc1   $f18, 0x14($a2)
/* 0E74 */ lwc1   $f16, %lo(ro_FC)($at)
/* 0E78 */ lw     $at, GOT_ro($gp)
/* 0E7C */ swc1   $f18, 0x6C($sp)
/* 0E80 */ lh     $t8, 0x0($a2)
/* 0E84 */ sw     $t9, 0x3C($sp)
/* 0E88 */ ori    $t4, $zero, 0xFF00
/* 0E8C */ mtc1   $t8, $f4
/* 0E90 */ ori    $t9, $zero, 0xFF00
/* 0E94 */ cvt.s.w $f6, $f4
/* 0E98 */ lwc1   $f4, %lo(ro_100)($at)
/* 0E9C */ add.s  $f10, $f6, $f8
/* 0EA0 */ mul.s  $f18, $f10, $f16
/* 0EA4 */ nop
/* 0EA8 */ mul.s  $f6, $f18, $f4
/* 0EAC */ swc1   $f6, 0x70($sp)
/* 0EB0 */ lh     $t0, 0x0($a2)
/* 0EB4 */ sll    $t1, $t0, 8
/* 0EB8 */ sh     $t1, 0x8C($sp)
/* 0EBC */ lh     $t2, 0x0($a2)
/* 0EC0 */ sh     $t4, 0x90($sp)
/* 0EC4 */ addiu  $t0, $zero, 0x20
/* 0EC8 */ sll    $t3, $t2, 8
/* 0ECC */ sh     $t3, 0x8E($sp)
/* 0ED0 */ lh     $t5, 0x0($a2)
/* 0ED4 */ addiu  $t2, $zero, 0x5C
/* 0ED8 */ sll    $t6, $t5, 8
/* 0EDC */ sw     $t6, 0x80($sp)
/* 0EE0 */ lh     $t7, 0x0($a2)
/* 0EE4 */ sw     $t9, 0x88($sp)
/* 0EE8 */ sw     $t0, 0x7C($sp)
/* 0EEC */ sll    $t8, $t7, 8
/* 0EF0 */ sw     $t8, 0x84($sp)
/* 0EF4 */ lh     $t1, 0x4($a2)
/* 0EF8 */ sh     $t2, 0x76($sp)
/* 0EFC */ b      .L164C
/* 0F00 */ sb     $t1, 0x94($sp)
.LF04:
/* 0F04 */ bnez   $a2, .LF30
/* 0F08 */ nop
/* 0F0C */ lw     $v0, GOT_bss($gp)
/* 0F10 */ addiu  $a2, $v0, %lo(bss_0)
/* 0F14 */ swc1   $f0, 0xC($a2)
/* 0F18 */ swc1   $f0, 0x10($a2)
/* 0F1C */ swc1   $f0, 0x14($a2)
/* 0F20 */ swc1   $f2, 0x8($a2)
/* 0F24 */ sh     $zero, 0x0($a2)
/* 0F28 */ sh     $zero, 0x2($a2)
/* 0F2C */ sh     $zero, 0x4($a2)
.LF30:
/* 0F30 */ bnel   $a2, $zero, .LF44
/* 0F34 */ lwc1   $f8, 0xC($a2)
/* 0F38 */ b      .L1714
/* 0F3C */ addiu  $v0, $zero, -0x1
/* 0F40 */ lwc1   $f8, 0xC($a2)
.LF44:
/* 0F44 */ lui    $at, 0x437F
/* 0F48 */ mtc1   $at, $f6
/* 0F4C */ swc1   $f8, 0x64($sp)
/* 0F50 */ lwc1   $f10, 0x10($a2)
/* 0F54 */ lw     $at, GOT_ro($gp)
/* 0F58 */ addiu  $t4, $zero, 0xA
/* 0F5C */ swc1   $f10, 0x68($sp)
/* 0F60 */ lwc1   $f16, 0x14($a2)
/* 0F64 */ lwc1   $f10, %lo(ro_104)($at)
/* 0F68 */ lw     $at, GOT_ro($gp)
/* 0F6C */ swc1   $f16, 0x6C($sp)
/* 0F70 */ lh     $t3, 0x0($a2)
/* 0F74 */ ori    $t5, $zero, 0xFF00
/* 0F78 */ sw     $t4, 0x3C($sp)
/* 0F7C */ mtc1   $t3, $f18
/* 0F80 */ sh     $t5, 0x8C($sp)
/* 0F84 */ ori    $t8, $zero, 0xFF00
/* 0F88 */ cvt.s.w $f4, $f18
/* 0F8C */ lwc1   $f18, %lo(ro_108)($at)
/* 0F90 */ ori    $t9, $zero, 0xFF00
/* 0F94 */ ori    $t2, $zero, 0xFF00
/* 0F98 */ addiu  $t3, $zero, 0x20
/* 0F9C */ addiu  $t5, $zero, 0x5C
/* 0FA0 */ add.s  $f8, $f4, $f6
/* 0FA4 */ mul.s  $f16, $f8, $f10
/* 0FA8 */ nop
/* 0FAC */ mul.s  $f4, $f16, $f18
/* 0FB0 */ swc1   $f4, 0x70($sp)
/* 0FB4 */ lh     $t6, 0x0($a2)
/* 0FB8 */ sh     $t8, 0x90($sp)
/* 0FBC */ sw     $t9, 0x80($sp)
/* 0FC0 */ sll    $t7, $t6, 8
/* 0FC4 */ sh     $t7, 0x8E($sp)
/* 0FC8 */ lh     $t0, 0x0($a2)
/* 0FCC */ sw     $t2, 0x88($sp)
/* 0FD0 */ sw     $t3, 0x7C($sp)
/* 0FD4 */ sll    $t1, $t0, 8
/* 0FD8 */ sw     $t1, 0x84($sp)
/* 0FDC */ lh     $t4, 0x4($a2)
/* 0FE0 */ sh     $t5, 0x76($sp)
/* 0FE4 */ b      .L164C
/* 0FE8 */ sb     $t4, 0x94($sp)
.LFEC:
/* 0FEC */ bnez   $a2, .L1018
/* 0FF0 */ lui    $t9, 0xA10
/* 0FF4 */ lw     $v0, GOT_bss($gp)
/* 0FF8 */ addiu  $a2, $v0, %lo(bss_0)
/* 0FFC */ swc1   $f0, 0xC($a2)
/* 1000 */ swc1   $f0, 0x10($a2)
/* 1004 */ swc1   $f0, 0x14($a2)
/* 1008 */ swc1   $f2, 0x8($a2)
/* 100C */ sh     $zero, 0x0($a2)
/* 1010 */ sh     $zero, 0x2($a2)
/* 1014 */ sh     $zero, 0x4($a2)
.L1018:
/* 1018 */ lw     $at, GOT_ro($gp)
/* 101C */ addiu  $t6, $zero, 0x46
/* 1020 */ sw     $t6, 0x3C($sp)
/* 1024 */ lwc1   $f6, %lo(ro_10C)($at)
/* 1028 */ lui    $at, 0x40E0
/* 102C */ mtc1   $at, $f8
/* 1030 */ swc1   $f6, 0x70($sp)
/* 1034 */ beqz   $a2, .L1048
/* 1038 */ swc1   $f8, 0x68($sp)
/* 103C */ lh     $t7, 0x4($a2)
/* 1040 */ b      .L1050
/* 1044 */ sb     $t7, 0x94($sp)
.L1048:
/* 1048 */ addiu  $t8, $zero, 0xFF
/* 104C */ sb     $t8, 0x94($sp)
.L1050:
/* 1050 */ beqz   $a2, .L1064
/* 1054 */ sb     $zero, 0x95($sp)
/* 1058 */ lwc1   $f10, 0xC($a2)
/* 105C */ b      .L1068
/* 1060 */ swc1   $f10, 0x64($sp)
.L1064:
/* 1064 */ swc1   $f0, 0x64($sp)
.L1068:
/* 1068 */ beqz   $a2, .L107C
/* 106C */ ori    $t9, $t9, 0x200
/* 1070 */ lwc1   $f16, 0x10($a2)
/* 1074 */ b      .L1080
/* 1078 */ swc1   $f16, 0x68($sp)
.L107C:
/* 107C */ swc1   $f0, 0x68($sp)
.L1080:
/* 1080 */ beqz   $a2, .L1094
/* 1084 */ addiu  $t0, $zero, 0x7D
/* 1088 */ lwc1   $f18, 0x14($a2)
/* 108C */ b      .L1098
/* 1090 */ swc1   $f18, 0x6C($sp)
.L1094:
/* 1094 */ swc1   $f0, 0x6C($sp)
.L1098:
/* 1098 */ sw     $t9, 0x78($sp)
/* 109C */ b      .L164C
/* 10A0 */ sh     $t0, 0x76($sp)
.L10A4:
/* 10A4 */ lw     $t9, GOT_func_800155C4($gp)
/* 10A8 */ addiu  $a0, $zero, -0x190
/* 10AC */ addiu  $a1, $zero, 0x190
/* 10B0 */ jalr   $t9
/* 10B4 */ nop
/* 10B8 */ lw     $gp, 0x18($sp)
/* 10BC */ mtc1   $v0, $f4
/* 10C0 */ addiu  $a0, $zero, -0x190
/* 10C4 */ lw     $at, GOT_ro($gp)
/* 10C8 */ cvt.s.w $f6, $f4
/* 10CC */ lw     $t9, GOT_func_800155C4($gp)
/* 10D0 */ lwc1   $f8, %lo(ro_110)($at)
/* 10D4 */ lw     $at, GOT_ro($gp)
/* 10D8 */ addiu  $a1, $zero, 0x190
/* 10DC */ mul.s  $f10, $f6, $f8
/* 10E0 */ lwc1   $f16, %lo(ro_114)($at)
/* 10E4 */ swc1   $f16, 0x68($sp)
/* 10E8 */ jalr   $t9
/* 10EC */ swc1   $f10, 0x64($sp)
/* 10F0 */ lw     $gp, 0x18($sp)
/* 10F4 */ mtc1   $v0, $f18
/* 10F8 */ addiu  $a0, $zero, -0x28
/* 10FC */ lw     $at, GOT_ro($gp)
/* 1100 */ cvt.s.w $f4, $f18
/* 1104 */ lw     $t9, GOT_func_800155C4($gp)
/* 1108 */ lwc1   $f6, %lo(ro_118)($at)
/* 110C */ addiu  $a1, $zero, 0x28
/* 1110 */ mul.s  $f8, $f4, $f6
/* 1114 */ jalr   $t9
/* 1118 */ swc1   $f8, 0x6C($sp)
/* 111C */ lw     $gp, 0x18($sp)
/* 1120 */ mtc1   $v0, $f10
/* 1124 */ addiu  $a0, $zero, 0x64
/* 1128 */ lw     $at, GOT_ro($gp)
/* 112C */ cvt.s.w $f16, $f10
/* 1130 */ lw     $t9, GOT_func_800155C4($gp)
/* 1134 */ lwc1   $f18, %lo(ro_11C)($at)
/* 1138 */ addiu  $a1, $zero, 0xC8
/* 113C */ mul.s  $f4, $f16, $f18
/* 1140 */ jalr   $t9
/* 1144 */ swc1   $f4, 0x58($sp)
/* 1148 */ lw     $gp, 0x18($sp)
/* 114C */ mtc1   $v0, $f6
/* 1150 */ addiu  $a0, $zero, -0x28
/* 1154 */ lw     $at, GOT_ro($gp)
/* 1158 */ cvt.s.w $f8, $f6
/* 115C */ lw     $t9, GOT_func_800155C4($gp)
/* 1160 */ lwc1   $f10, %lo(ro_120)($at)
/* 1164 */ addiu  $a1, $zero, 0x28
/* 1168 */ mul.s  $f16, $f8, $f10
/* 116C */ jalr   $t9
/* 1170 */ swc1   $f16, 0x5C($sp)
/* 1174 */ lw     $gp, 0x18($sp)
/* 1178 */ mtc1   $v0, $f18
/* 117C */ addiu  $a0, $zero, 0x5
/* 1180 */ lw     $at, GOT_ro($gp)
/* 1184 */ cvt.s.w $f4, $f18
/* 1188 */ lw     $t9, GOT_func_800155C4($gp)
/* 118C */ lwc1   $f6, %lo(ro_124)($at)
/* 1190 */ addiu  $a1, $zero, 0x19
/* 1194 */ mul.s  $f8, $f4, $f6
/* 1198 */ jalr   $t9
/* 119C */ swc1   $f8, 0x60($sp)
/* 11A0 */ lw     $gp, 0x18($sp)
/* 11A4 */ mtc1   $v0, $f10
/* 11A8 */ addiu  $t1, $zero, 0x7D0
/* 11AC */ lw     $at, GOT_ro($gp)
/* 11B0 */ cvt.s.w $f16, $f10
/* 11B4 */ lw     $t9, GOT_func_800155C4($gp)
/* 11B8 */ lwc1   $f18, %lo(ro_128)($at)
/* 11BC */ addiu  $t2, $zero, 0xE6
/* 11C0 */ sw     $t1, 0x3C($sp)
/* 11C4 */ sb     $t2, 0x94($sp)
/* 11C8 */ mul.s  $f4, $f16, $f18
/* 11CC */ or     $a0, $zero, $zero
/* 11D0 */ ori    $a1, $zero, 0xFFFF
/* 11D4 */ jalr   $t9
/* 11D8 */ swc1   $f4, 0x70($sp)
/* 11DC */ lw     $gp, 0x18($sp)
/* 11E0 */ sh     $v0, 0x40($sp)
/* 11E4 */ or     $a0, $zero, $zero
/* 11E8 */ lw     $t9, GOT_func_800155C4($gp)
/* 11EC */ ori    $a1, $zero, 0xFFFF
/* 11F0 */ jalr   $t9
/* 11F4 */ nop
/* 11F8 */ lw     $gp, 0x18($sp)
/* 11FC */ sh     $v0, 0x42($sp)
/* 1200 */ or     $a0, $zero, $zero
/* 1204 */ lw     $t9, GOT_func_800155C4($gp)
/* 1208 */ ori    $a1, $zero, 0xFFFF
/* 120C */ jalr   $t9
/* 1210 */ nop
/* 1214 */ lw     $gp, 0x18($sp)
/* 1218 */ sh     $v0, 0x40($sp)
/* 121C */ addiu  $a0, $zero, 0xE6
/* 1220 */ lw     $t9, GOT_func_800155C4($gp)
/* 1224 */ addiu  $a1, $zero, 0x320
/* 1228 */ jalr   $t9
/* 122C */ nop
/* 1230 */ mtc1   $v0, $f6
/* 1234 */ lw     $gp, 0x18($sp)
/* 1238 */ addiu  $a0, $zero, 0xE6
/* 123C */ cvt.s.w $f8, $f6
/* 1240 */ lw     $t9, GOT_func_800155C4($gp)
/* 1244 */ addiu  $a1, $zero, 0x320
/* 1248 */ jalr   $t9
/* 124C */ swc1   $f8, 0x4C($sp)
/* 1250 */ mtc1   $v0, $f10
/* 1254 */ lw     $gp, 0x18($sp)
/* 1258 */ addiu  $a0, $zero, 0xE6
/* 125C */ cvt.s.w $f16, $f10
/* 1260 */ lw     $t9, GOT_func_800155C4($gp)
/* 1264 */ addiu  $a1, $zero, 0x320
/* 1268 */ jalr   $t9
/* 126C */ swc1   $f16, 0x50($sp)
/* 1270 */ mtc1   $v0, $f18
/* 1274 */ lui    $t3, 0x1000
/* 1278 */ lui    $t4, 0x8F00
/* 127C */ cvt.s.w $f4, $f18
/* 1280 */ addiu  $t5, $zero, 0x56E
/* 1284 */ lw     $gp, 0x18($sp)
/* 1288 */ sw     $t3, 0x7C($sp)
/* 128C */ sw     $t4, 0x78($sp)
/* 1290 */ sh     $t5, 0x76($sp)
/* 1294 */ b      .L164C
/* 1298 */ swc1   $f4, 0x54($sp)
.L129C:
/* 129C */ lw     $t9, GOT_func_800155C4($gp)
/* 12A0 */ addiu  $a0, $zero, 0x1F4
/* 12A4 */ addiu  $a1, $zero, 0x3E8
/* 12A8 */ jalr   $t9
/* 12AC */ nop
/* 12B0 */ lw     $gp, 0x18($sp)
/* 12B4 */ mtc1   $v0, $f6
/* 12B8 */ addiu  $a0, $zero, -0x12C
/* 12BC */ lw     $at, GOT_ro($gp)
/* 12C0 */ cvt.s.w $f8, $f6
/* 12C4 */ lw     $t9, GOT_func_800155C4($gp)
/* 12C8 */ lwc1   $f10, %lo(ro_12C)($at)
/* 12CC */ addiu  $a1, $zero, 0x12C
/* 12D0 */ mul.s  $f16, $f8, $f10
/* 12D4 */ jalr   $t9
/* 12D8 */ swc1   $f16, 0x5C($sp)
/* 12DC */ lw     $gp, 0x18($sp)
/* 12E0 */ mtc1   $v0, $f18
/* 12E4 */ addiu  $a0, $zero, -0x12C
/* 12E8 */ lw     $at, GOT_ro($gp)
/* 12EC */ cvt.s.w $f4, $f18
/* 12F0 */ lw     $t9, GOT_func_800155C4($gp)
/* 12F4 */ lwc1   $f6, %lo(ro_130)($at)
/* 12F8 */ addiu  $a1, $zero, 0x12C
/* 12FC */ mul.s  $f8, $f4, $f6
/* 1300 */ jalr   $t9
/* 1304 */ swc1   $f8, 0x6C($sp)
/* 1308 */ lw     $gp, 0x18($sp)
/* 130C */ mtc1   $v0, $f10
/* 1310 */ addiu  $t6, $zero, 0x3C
/* 1314 */ lw     $at, GOT_ro($gp)
/* 1318 */ cvt.s.w $f16, $f10
/* 131C */ lui    $t7, 0x40
/* 1320 */ lwc1   $f18, %lo(ro_134)($at)
/* 1324 */ lui    $at, 0x4248
/* 1328 */ mtc1   $at, $f6
/* 132C */ lw     $at, GOT_ro($gp)
/* 1330 */ mul.s  $f4, $f16, $f18
/* 1334 */ addiu  $t8, $zero, 0x100
/* 1338 */ lwc1   $f8, %lo(ro_138)($at)
/* 133C */ addiu  $t9, $zero, 0x62
/* 1340 */ addiu  $t0, $zero, 0x50
/* 1344 */ sw     $t6, 0x3C($sp)
/* 1348 */ sw     $t7, 0x78($sp)
/* 134C */ swc1   $f4, 0x64($sp)
/* 1350 */ sw     $t8, 0x7C($sp)
/* 1354 */ sh     $t9, 0x76($sp)
/* 1358 */ sb     $t0, 0x94($sp)
/* 135C */ swc1   $f6, 0x68($sp)
/* 1360 */ b      .L164C
/* 1364 */ swc1   $f8, 0x70($sp)
.L1368:
/* 1368 */ lw     $t9, GOT_func_800155C4($gp)
/* 136C */ addiu  $a0, $zero, 0x6E
/* 1370 */ addiu  $a1, $zero, 0xC8
/* 1374 */ jalr   $t9
/* 1378 */ nop
/* 137C */ lw     $gp, 0x18($sp)
/* 1380 */ mtc1   $v0, $f10
/* 1384 */ addiu  $a0, $zero, -0x12C
/* 1388 */ lw     $at, GOT_ro($gp)
/* 138C */ cvt.s.w $f16, $f10
/* 1390 */ lw     $t9, GOT_func_800155C4($gp)
/* 1394 */ lwc1   $f18, %lo(ro_13C)($at)
/* 1398 */ addiu  $a1, $zero, 0x12C
/* 139C */ mul.s  $f4, $f16, $f18
/* 13A0 */ jalr   $t9
/* 13A4 */ swc1   $f4, 0x5C($sp)
/* 13A8 */ lw     $gp, 0x18($sp)
/* 13AC */ mtc1   $v0, $f6
/* 13B0 */ addiu  $a0, $zero, -0x12C
/* 13B4 */ lw     $at, GOT_ro($gp)
/* 13B8 */ cvt.s.w $f8, $f6
/* 13BC */ lw     $t9, GOT_func_800155C4($gp)
/* 13C0 */ lwc1   $f10, %lo(ro_140)($at)
/* 13C4 */ addiu  $a1, $zero, 0x12C
/* 13C8 */ mul.s  $f16, $f8, $f10
/* 13CC */ jalr   $t9
/* 13D0 */ swc1   $f16, 0x6C($sp)
/* 13D4 */ lw     $gp, 0x18($sp)
/* 13D8 */ mtc1   $v0, $f18
/* 13DC */ addiu  $a0, $zero, 0x1
/* 13E0 */ lw     $at, GOT_ro($gp)
/* 13E4 */ cvt.s.w $f4, $f18
/* 13E8 */ lw     $t9, GOT_func_800155C4($gp)
/* 13EC */ lwc1   $f6, %lo(ro_144)($at)
/* 13F0 */ addiu  $a1, $zero, 0x14
/* 13F4 */ mul.s  $f8, $f4, $f6
/* 13F8 */ jalr   $t9
/* 13FC */ swc1   $f8, 0x64($sp)
/* 1400 */ lw     $gp, 0x18($sp)
/* 1404 */ mtc1   $v0, $f10
/* 1408 */ addiu  $t1, $zero, 0xFF
/* 140C */ lw     $at, GOT_ro($gp)
/* 1410 */ cvt.s.w $f16, $f10
/* 1414 */ lw     $t9, GOT_func_800155C4($gp)
/* 1418 */ lwc1   $f18, %lo(ro_148)($at)
/* 141C */ lw     $at, GOT_ro($gp)
/* 1420 */ sb     $t1, 0x94($sp)
/* 1424 */ or     $a0, $zero, $zero
/* 1428 */ mul.s  $f4, $f16, $f18
/* 142C */ lwc1   $f6, %lo(ro_14C)($at)
/* 1430 */ ori    $a1, $zero, 0xFFFF
/* 1434 */ add.s  $f8, $f4, $f6
/* 1438 */ jalr   $t9
/* 143C */ swc1   $f8, 0x70($sp)
/* 1440 */ lw     $gp, 0x18($sp)
/* 1444 */ sh     $v0, 0x40($sp)
/* 1448 */ or     $a0, $zero, $zero
/* 144C */ lw     $t9, GOT_func_800155C4($gp)
/* 1450 */ ori    $a1, $zero, 0xFFFF
/* 1454 */ jalr   $t9
/* 1458 */ nop
/* 145C */ lw     $gp, 0x18($sp)
/* 1460 */ sh     $v0, 0x42($sp)
/* 1464 */ or     $a0, $zero, $zero
/* 1468 */ lw     $t9, GOT_func_800155C4($gp)
/* 146C */ ori    $a1, $zero, 0xFFFF
/* 1470 */ jalr   $t9
/* 1474 */ nop
/* 1478 */ lw     $gp, 0x18($sp)
/* 147C */ sh     $v0, 0x40($sp)
/* 1480 */ or     $a0, $zero, $zero
/* 1484 */ lw     $t9, GOT_func_800155C4($gp)
/* 1488 */ addiu  $a1, $zero, 0x258
/* 148C */ jalr   $t9
/* 1490 */ nop
/* 1494 */ mtc1   $v0, $f10
/* 1498 */ lw     $gp, 0x18($sp)
/* 149C */ or     $a0, $zero, $zero
/* 14A0 */ cvt.s.w $f16, $f10
/* 14A4 */ lw     $t9, GOT_func_800155C4($gp)
/* 14A8 */ addiu  $a1, $zero, 0x258
/* 14AC */ jalr   $t9
/* 14B0 */ swc1   $f16, 0x4C($sp)
/* 14B4 */ mtc1   $v0, $f18
/* 14B8 */ lw     $gp, 0x18($sp)
/* 14BC */ or     $a0, $zero, $zero
/* 14C0 */ cvt.s.w $f4, $f18
/* 14C4 */ lw     $t9, GOT_func_800155C4($gp)
/* 14C8 */ addiu  $a1, $zero, 0x258
/* 14CC */ jalr   $t9
/* 14D0 */ swc1   $f4, 0x50($sp)
/* 14D4 */ mtc1   $v0, $f6
/* 14D8 */ lw     $gp, 0x18($sp)
/* 14DC */ or     $a0, $zero, $zero
/* 14E0 */ cvt.s.w $f8, $f6
/* 14E4 */ lw     $t9, GOT_func_800155C4($gp)
/* 14E8 */ ori    $a1, $zero, 0x9C40
/* 14EC */ jalr   $t9
/* 14F0 */ swc1   $f8, 0x54($sp)
/* 14F4 */ lw     $gp, 0x18($sp)
/* 14F8 */ addiu  $t2, $v0, 0x63BF
/* 14FC */ sh     $t2, 0x8C($sp)
/* 1500 */ lw     $t9, GOT_func_800155C4($gp)
/* 1504 */ or     $a0, $zero, $zero
/* 1508 */ ori    $a1, $zero, 0x9C40
/* 150C */ jalr   $t9
/* 1510 */ nop
/* 1514 */ lw     $gp, 0x18($sp)
/* 1518 */ lhu    $t4, 0x8C($sp)
/* 151C */ addiu  $v1, $v0, 0x3CAF
/* 1520 */ lw     $t9, GOT_func_800155C4($gp)
/* 1524 */ andi   $t3, $v1, 0xFFFF
/* 1528 */ addiu  $a3, $zero, 0x3CAF
/* 152C */ addiu  $t5, $zero, 0x20
/* 1530 */ sw     $t3, 0x84($sp)
/* 1534 */ sw     $a3, 0x88($sp)
/* 1538 */ sw     $t5, 0x7C($sp)
/* 153C */ sh     $a3, 0x90($sp)
/* 1540 */ sh     $t3, 0x8E($sp)
/* 1544 */ or     $a0, $zero, $zero
/* 1548 */ addiu  $a1, $zero, 0x3C
/* 154C */ jalr   $t9
/* 1550 */ sw     $t4, 0x80($sp)
/* 1554 */ lui    $t8, 0x8600
/* 1558 */ addiu  $t6, $v0, 0x15E
/* 155C */ addiu  $t7, $zero, 0x10
/* 1560 */ ori    $t8, $t8, 0x8
/* 1564 */ addiu  $t9, $zero, 0x3A2
/* 1568 */ sw     $t6, 0x3C($sp)
/* 156C */ lw     $gp, 0x18($sp)
/* 1570 */ sb     $t7, 0x95($sp)
/* 1574 */ sw     $t8, 0x78($sp)
/* 1578 */ b      .L164C
/* 157C */ sh     $t9, 0x76($sp)
.L1580:
/* 1580 */ lw     $t9, GOT_func_800155C4($gp)
/* 1584 */ addiu  $a0, $zero, 0x5
/* 1588 */ addiu  $a1, $zero, 0x64
/* 158C */ jalr   $t9
/* 1590 */ nop
/* 1594 */ lw     $gp, 0x18($sp)
/* 1598 */ mtc1   $v0, $f10
/* 159C */ addiu  $t0, $zero, 0x50
/* 15A0 */ lw     $at, GOT_ro($gp)
/* 15A4 */ cvt.s.w $f16, $f10
/* 15A8 */ lw     $t9, GOT_func_800155C4($gp)
/* 15AC */ lwc1   $f18, %lo(ro_150)($at)
/* 15B0 */ lw     $at, GOT_ro($gp)
/* 15B4 */ sw     $t0, 0x3C($sp)
/* 15B8 */ or     $a0, $zero, $zero
/* 15BC */ mul.s  $f4, $f16, $f18
/* 15C0 */ lwc1   $f6, %lo(ro_154)($at)
/* 15C4 */ addiu  $a1, $zero, 0x2710
/* 15C8 */ swc1   $f6, 0x70($sp)
/* 15CC */ jalr   $t9
/* 15D0 */ swc1   $f4, 0x5C($sp)
/* 15D4 */ lw     $gp, 0x18($sp)
/* 15D8 */ addiu  $t1, $v0, 0x63BF
/* 15DC */ sh     $t1, 0x8C($sp)
/* 15E0 */ lw     $t9, GOT_func_800155C4($gp)
/* 15E4 */ or     $a0, $zero, $zero
/* 15E8 */ addiu  $a1, $zero, 0x2710
/* 15EC */ jalr   $t9
/* 15F0 */ nop
/* 15F4 */ lhu    $t3, 0x8C($sp)
/* 15F8 */ addiu  $v1, $v0, 0x3CAF
/* 15FC */ lui    $t5, 0x8008
/* 1600 */ andi   $t2, $v1, 0xFFFF
/* 1604 */ addiu  $a3, $zero, 0x3CAF
/* 1608 */ addiu  $t4, $zero, 0x20
/* 160C */ ori    $t5, $t5, 0x100
/* 1610 */ addiu  $t6, $zero, 0x62
/* 1614 */ addiu  $t7, $zero, 0xA0
/* 1618 */ lw     $gp, 0x18($sp)
/* 161C */ sw     $t2, 0x84($sp)
/* 1620 */ sw     $a3, 0x88($sp)
/* 1624 */ sw     $t4, 0x7C($sp)
/* 1628 */ sw     $t5, 0x78($sp)
/* 162C */ sh     $t6, 0x76($sp)
/* 1630 */ sb     $t7, 0x94($sp)
/* 1634 */ sh     $a3, 0x90($sp)
/* 1638 */ sh     $t2, 0x8E($sp)
/* 163C */ b      .L164C
/* 1640 */ sw     $t3, 0x80($sp)
.L1644:
/* 1644 */ b      .L1714
/* 1648 */ addiu  $v0, $zero, -0x1
.L164C:
/* 164C */ lw     $t8, 0x78($sp)
/* 1650 */ lw     $t9, 0xA4($sp)
/* 1654 */ or     $t0, $t8, $t9
/* 1658 */ andi   $v0, $t0, 0x1
/* 165C */ beqz   $v0, .L1678
/* 1660 */ sw     $t0, 0x78($sp)
/* 1664 */ andi   $t1, $t0, 0x2
/* 1668 */ beqz   $t1, .L1678
/* 166C */ xori   $t2, $t0, 0x2
/* 1670 */ sw     $t2, 0x78($sp)
/* 1674 */ andi   $v0, $t2, 0x1
.L1678:
/* 1678 */ beqz   $v0, .L16F0
/* 167C */ lw     $t3, 0x28($sp)
/* 1680 */ beqz   $t3, .L16BC
/* 1684 */ lw     $t4, 0x34($sp)
/* 1688 */ lwc1   $f8, 0x64($sp)
/* 168C */ lwc1   $f10, 0x4C($sp)
/* 1690 */ lwc1   $f18, 0x68($sp)
/* 1694 */ lwc1   $f4, 0x50($sp)
/* 1698 */ add.s  $f16, $f8, $f10
/* 169C */ lwc1   $f10, 0x54($sp)
/* 16A0 */ lwc1   $f8, 0x6C($sp)
/* 16A4 */ add.s  $f6, $f18, $f4
/* 16A8 */ swc1   $f16, 0x64($sp)
/* 16AC */ add.s  $f16, $f8, $f10
/* 16B0 */ swc1   $f6, 0x68($sp)
/* 16B4 */ b      .L16F0
/* 16B8 */ swc1   $f16, 0x6C($sp)
.L16BC:
/* 16BC */ beqz   $t4, .L16F0
/* 16C0 */ lwc1   $f18, 0x64($sp)
/* 16C4 */ lwc1   $f4, 0x18($t4)
/* 16C8 */ lwc1   $f8, 0x68($sp)
/* 16CC */ add.s  $f6, $f18, $f4
/* 16D0 */ lwc1   $f18, 0x6C($sp)
/* 16D4 */ swc1   $f6, 0x64($sp)
/* 16D8 */ lwc1   $f10, 0x1C($t4)
/* 16DC */ add.s  $f16, $f8, $f10
/* 16E0 */ swc1   $f16, 0x68($sp)
/* 16E4 */ lwc1   $f4, 0x20($t4)
/* 16E8 */ add.s  $f6, $f18, $f4
/* 16EC */ swc1   $f6, 0x6C($sp)
.L16F0:
/* 16F0 */ lw     $t5, GOT_D_8008C9B4($gp)
/* 16F4 */ addiu  $a0, $sp, 0x34
/* 16F8 */ addiu  $a1, $zero, -0x1
/* 16FC */ lw     $t5, 0x0($t5)
/* 1700 */ lw     $t6, 0x0($t5)
/* 1704 */ lw     $t9, 0x8($t6)  # D_8008C9B4[1]
/* 1708 */ jalr   $t9
/* 170C */ nop
/* 1710 */ lw     $gp, 0x18($sp)
.L1714:
/* 1714 */ lw     $ra, 0x1C($sp)
/* 1718 */ addiu  $sp, $sp, 0x98
/* 171C */ jr     $ra
/* 1720 */ nop
/* 1724 */ nop
/* 1728 */ nop
/* 172C */ nop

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
    .word 0x3DCCCCCD  # 0.1f
ro_18:
    .word 0x399D4952  # 0.0003f
ro_1C:
    .word 0x3E99999A  # 0.3f
jtbl_20:
    .gpword .L984
    .gpword .L9B4
    .gpword .LAE4
    .gpword .LC3C
    .gpword .LC68
    .gpword .L774
    .gpword .L1644
    .gpword .L820
    .gpword .LCC8
    .gpword .LDA8
    .gpword .LE14
    .gpword .LF04
    .gpword .LFEC
    .gpword .L4F0
    .gpword .L610
    .gpword .L350
    .gpword .L420
    .gpword .L1644
    .gpword .L1580
    .gpword .L1368
    .gpword .L129C
    .gpword .L10A4
ro_78:
    .word 0x3C23D70A  # 0.01f
ro_7C:
    .word 0x3C23D70A  # 0.01f
ro_80:
    .word 0x3DCCCCCD  # 0.1f
ro_84:
    .word 0x3C23D70A  # 0.01f
ro_88:
    .word 0x3C23D70A  # 0.01f
ro_8C:
    .word 0x3DCCCCCD  # 0.1f
ro_90:
    .word 0x3E4CCCCD  # 0.2f
ro_94:
    .word 0x3E4CCCCD  # 0.2f
ro_98:
    .word 0x3E4CCCCD  # 0.2f
ro_9C:
    .word 0x3B03126F  # 0.002f
ro_A0:
    .word 0x3DCCCCCD  # 0.1f
ro_A4:
    .word 0x3BC49BA6  # 0.006f
ro_A8:
    .word 0x3BC49BA6  # 0.006f
ro_AC:
    .word 0x3BA3D70A  # 0.005f
ro_B0:
    .word 0x3851B717  # 5e-05f
ro_B4:
    .word 0x3C1374BC  # 0.009f
ro_B8:
    .word 0x3BC49BA6  # 0.006f
ro_BC:
    .word 0x3BC49BA6  # 0.006f
ro_C0:
    .word 0x3BA3D70A  # 0.005f
ro_C4:
    .word 0x3851B717  # 5e-05f
ro_C8:
    .word 0x3F19999A  # 0.6f
ro_CC:
    .word 0x3B23D70A  # 0.0025f
ro_D0:
    .word 0x3B23D70A  # 0.0025f
ro_D4:
    .word 0x3C23D70A  # 0.01f
ro_D8:
    .word 0x37FBA882  # 3e-05f
ro_DC:
    .word 0x3BC49BA6  # 0.006f
ro_E0:
    .word 0x3BC49BA6  # 0.006f
ro_E4:
    .word 0x3BA3D70A  # 0.005f
ro_E8:
    .word 0x3851B717  # 5e-05f
ro_EC:
    .word 0x3BA3D70A  # 0.005f
ro_F0:
    .word 0xB8D1B717  # -0.0001f
ro_F4:
    .word 0x3BE56042  # 0.007f
ro_F8:
    .word 0x3C23D70A  # 0.01f
ro_FC:
    .word 0x3BC49BA6  # 0.006f
ro_100:
    .word 0x3B449BA6  # 0.003f
ro_104:
    .word 0x3BC49BA6  # 0.006f
ro_108:
    .word 0x3B449BA6  # 0.003f
ro_10C:
    .word 0x3D75C28F  # 0.06f
ro_110:
    .word 0x3DCCCCCD  # 0.1f
ro_114:
    .word 0x3F666666  # 0.9f
ro_118:
    .word 0x3DCCCCCD  # 0.1f
ro_11C:
    .word 0x3B83126F  # 0.004f
ro_120:
    .word 0x3BC49BA6  # 0.006f
ro_124:
    .word 0x3B83126F  # 0.004f
ro_128:
    .word 0x38D1B717  # 0.0001f
ro_12C:
    .word 0x3C23D70A  # 0.01f
ro_130:
    .word 0x3DCCCCCD  # 0.1f
ro_134:
    .word 0x3DCCCCCD  # 0.1f
ro_138:
    .word 0x3C23D70A  # 0.01f
ro_13C:
    .word 0x3C03126F  # 0.008f
ro_140:
    .word 0x3DCCCCCD  # 0.1f
ro_144:
    .word 0x3DCCCCCD  # 0.1f
ro_148:
    .word 0x391D4952  # 0.00015f
ro_14C:
    .word 0x3A83126F  # 0.001f
ro_150:
    .word 0x3C23D70A  # 0.01f
ro_154:
    .word 0x3CA3D70A  # 0.02f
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
