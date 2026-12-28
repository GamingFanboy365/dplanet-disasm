# DLL 35 (id 0x23): unk
# text 0x3800, rodata 0x450, data 0x60, bss 0x20
.include "dll.inc"

dll_header 3, 1, 1
dll_ctor   dll35_ctor
dll_dtor   dll35_dtor
dll_export dll35_func_18  # 0
dll_export dll35_func_194  # 1
dll_export dll35_func_20  # 2
dll_header_end

dll_got
got_import D_8008C958, 0x10
got_import D_8008C950, 0x14
got_import func_80016110, 0x18
got_import func_800155C4, 0x1C
got_import D_8008C9B4, 0x20
dll_gp_relocs
    .word dll35_func_20
    .word dll35_func_194
dll_data_relocs
dll_got_end

dll_text

glabel dll35_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel dll35_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel dll35_func_18
/* 0018 */ jr     $ra
/* 001C */ nop

# export 2
glabel dll35_func_20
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
glabel dll35_func_194
/* 0194 */ lui    $gp, 0x0
/* 0198 */ ori    $gp, $gp, 0x0
/* 019C */ nop
/* 01A0 */ addiu  $sp, $sp, -0xA0
/* 01A4 */ lw     $v0, GOT_data($gp)
/* 01A8 */ lui    $at, 0x3F80
/* 01AC */ mtc1   $at, $f2
/* 01B0 */ sw     $ra, 0x1C($sp)
/* 01B4 */ sw     $gp, 0x18($sp)
/* 01B8 */ sw     $a0, 0xA0($sp)
/* 01BC */ sw     $a1, 0xA4($sp)
/* 01C0 */ sw     $a3, 0xAC($sp)
/* 01C4 */ addiu  $v0, $v0, %lo(data_40)
/* 01C8 */ lw     $at, GOT_ro($gp)
/* 01CC */ lwc1   $f4, 0x0($v0)
/* 01D0 */ lwc1   $f6, %lo(ro_C)($at)
/* 01D4 */ add.s  $f8, $f4, $f6
/* 01D8 */ swc1   $f8, 0x0($v0)
/* 01DC */ lwc1   $f10, 0x0($v0)
/* 01E0 */ c.lt.s $f2, $f10
/* 01E4 */ nop
/* 01E8 */ bc1f   .L1FC
/* 01EC */ nop
/* 01F0 */ lw     $at, GOT_ro($gp)
/* 01F4 */ lwc1   $f16, %lo(ro_10)($at)
/* 01F8 */ swc1   $f16, 0x0($v0)
.L1FC:
/* 01FC */ lw     $v0, GOT_data($gp)
/* 0200 */ lw     $at, GOT_ro($gp)
/* 0204 */ addiu  $v0, $v0, %lo(data_44)
/* 0208 */ lwc1   $f18, 0x0($v0)
/* 020C */ lwc1   $f4, %lo(ro_14)($at)
/* 0210 */ add.s  $f6, $f18, $f4
/* 0214 */ swc1   $f6, 0x0($v0)
/* 0218 */ lwc1   $f8, 0x0($v0)
/* 021C */ c.lt.s $f2, $f8
/* 0220 */ nop
/* 0224 */ bc1fl  .L23C
/* 0228 */ lw     $t6, 0xA0($sp)
/* 022C */ lw     $at, GOT_ro($gp)
/* 0230 */ lwc1   $f10, %lo(ro_18)($at)
/* 0234 */ swc1   $f10, 0x0($v0)
/* 0238 */ lw     $t6, 0xA0($sp)
.L23C:
/* 023C */ lw     $t7, 0xAC($sp)
/* 0240 */ bnel   $t6, $zero, .L254
/* 0244 */ lui    $v0, 0x20
/* 0248 */ b      .L37F0
/* 024C */ addiu  $v0, $zero, -0x1
/* 0250 */ lui    $v0, 0x20
.L254:
/* 0254 */ and    $t8, $t7, $v0
/* 0258 */ beqz   $t8, .L2B0
/* 025C */ sw     $t8, 0x28($sp)
/* 0260 */ bnel   $a2, $zero, .L274
/* 0264 */ lwc1   $f16, 0xC($a2)
/* 0268 */ b      .L37F0
/* 026C */ addiu  $v0, $zero, -0x1
/* 0270 */ lwc1   $f16, 0xC($a2)
.L274:
/* 0274 */ lb     $t2, 0xB3($sp)
/* 0278 */ swc1   $f16, 0x54($sp)
/* 027C */ lwc1   $f18, 0x10($a2)
/* 0280 */ swc1   $f18, 0x58($sp)
/* 0284 */ lwc1   $f4, 0x14($a2)
/* 0288 */ swc1   $f4, 0x5C($sp)
/* 028C */ lwc1   $f6, 0x8($a2)
/* 0290 */ swc1   $f6, 0x50($sp)
/* 0294 */ lh     $t9, 0x4($a2)
/* 0298 */ sh     $t9, 0x4C($sp)
/* 029C */ lh     $t0, 0x2($a2)
/* 02A0 */ sh     $t0, 0x4A($sp)
/* 02A4 */ lh     $t1, 0x0($a2)
/* 02A8 */ sb     $t2, 0x9E($sp)
/* 02AC */ sh     $t1, 0x48($sp)
.L2B0:
/* 02B0 */ mtc1   $zero, $f0
/* 02B4 */ lw     $v1, 0xA4($sp)
/* 02B8 */ lw     $t4, 0xA0($sp)
/* 02BC */ addiu  $t5, $zero, -0x1
/* 02C0 */ addiu  $t2, $v1, -0x258
/* 02C4 */ addiu  $t6, $zero, 0xFF
/* 02C8 */ ori    $t7, $zero, 0xFFFF
/* 02CC */ ori    $t8, $zero, 0xFFFF
/* 02D0 */ ori    $a0, $zero, 0xFFFF
/* 02D4 */ ori    $t9, $zero, 0xFFFF
/* 02D8 */ ori    $t0, $zero, 0xFFFF
/* 02DC */ ori    $t1, $zero, 0xFFFF
/* 02E0 */ sltiu  $at, $t2, 0x58
/* 02E4 */ sw     $zero, 0x80($sp)
/* 02E8 */ sw     $zero, 0x84($sp)
/* 02EC */ sw     $zero, 0x44($sp)
/* 02F0 */ sw     $t5, 0x40($sp)
/* 02F4 */ sb     $t6, 0x9C($sp)
/* 02F8 */ sb     $zero, 0x9D($sp)
/* 02FC */ sh     $zero, 0x7E($sp)
/* 0300 */ sh     $t7, 0x94($sp)
/* 0304 */ sh     $t8, 0x96($sp)
/* 0308 */ sw     $t9, 0x88($sp)
/* 030C */ sw     $t0, 0x8C($sp)
/* 0310 */ sw     $t1, 0x90($sp)
/* 0314 */ sh     $zero, 0x7C($sp)
/* 0318 */ sh     $a0, 0x98($sp)
/* 031C */ sb     $v1, 0x9A($sp)
/* 0320 */ swc1   $f0, 0x6C($sp)
/* 0324 */ swc1   $f0, 0x70($sp)
/* 0328 */ swc1   $f0, 0x74($sp)
/* 032C */ swc1   $f0, 0x60($sp)
/* 0330 */ swc1   $f0, 0x64($sp)
/* 0334 */ swc1   $f0, 0x68($sp)
/* 0338 */ swc1   $f0, 0x78($sp)
/* 033C */ beqz   $at, .L3720
/* 0340 */ sw     $t4, 0x3C($sp)
/* 0344 */ lw     $at, GOT_ro($gp)
/* 0348 */ sll    $t2, $t2, 2
/* 034C */ addu   $at, $at, $t2
/* 0350 */ lw     $t2, %lo(jtbl_1C)($at)
/* 0354 */ addu   $t2, $t2, $gp
/* 0358 */ jr     $t2
/* 035C */ nop
.L360:
/* 0360 */ lw     $at, GOT_ro($gp)
/* 0364 */ lw     $t9, GOT_func_800155C4($gp)
/* 0368 */ addiu  $t4, $zero, 0x30
/* 036C */ lwc1   $f8, %lo(ro_17C)($at)
/* 0370 */ sw     $t4, 0x44($sp)
/* 0374 */ sb     $zero, 0x9D($sp)
/* 0378 */ or     $a0, $zero, $zero
/* 037C */ addiu  $a1, $zero, 0x1
/* 0380 */ jalr   $t9
/* 0384 */ swc1   $f8, 0x78($sp)
/* 0388 */ beqz   $v0, .L3A0
/* 038C */ lw     $gp, 0x18($sp)
/* 0390 */ lui    $t5, 0x810
/* 0394 */ ori    $t5, $t5, 0x210
/* 0398 */ b      .L3AC
/* 039C */ sw     $t5, 0x80($sp)
.L3A0:
/* 03A0 */ lui    $t6, 0x18
/* 03A4 */ ori    $t6, $t6, 0x210
/* 03A8 */ sw     $t6, 0x80($sp)
.L3AC:
/* 03AC */ lui    $t7, 0x200
/* 03B0 */ addiu  $t8, $zero, 0x205
/* 03B4 */ sw     $t7, 0x84($sp)
/* 03B8 */ b      .L3728
/* 03BC */ sh     $t8, 0x7E($sp)
.L3C0:
/* 03C0 */ lui    $at, 0x41C8
/* 03C4 */ mtc1   $at, $f10
/* 03C8 */ lw     $at, GOT_ro($gp)
/* 03CC */ lui    $t0, 0x810
/* 03D0 */ addiu  $t9, $zero, 0x30
/* 03D4 */ lwc1   $f16, %lo(ro_180)($at)
/* 03D8 */ ori    $t0, $t0, 0x210
/* 03DC */ lui    $t1, 0x200
/* 03E0 */ addiu  $t3, $zero, 0x205
/* 03E4 */ sw     $t9, 0x44($sp)
/* 03E8 */ sb     $zero, 0x9D($sp)
/* 03EC */ sw     $t0, 0x80($sp)
/* 03F0 */ sw     $t1, 0x84($sp)
/* 03F4 */ sh     $t3, 0x7E($sp)
/* 03F8 */ swc1   $f10, 0x70($sp)
/* 03FC */ b      .L3728
/* 0400 */ swc1   $f16, 0x78($sp)
.L404:
/* 0404 */ lw     $t9, GOT_func_800155C4($gp)
/* 0408 */ addiu  $a0, $zero, -0x64
/* 040C */ addiu  $a1, $zero, 0x64
/* 0410 */ jalr   $t9
/* 0414 */ nop
/* 0418 */ lw     $gp, 0x18($sp)
/* 041C */ mtc1   $v0, $f18
/* 0420 */ addiu  $a0, $zero, 0x28
/* 0424 */ lw     $at, GOT_ro($gp)
/* 0428 */ cvt.s.w $f4, $f18
/* 042C */ lw     $t9, GOT_func_800155C4($gp)
/* 0430 */ lwc1   $f6, %lo(ro_184)($at)
/* 0434 */ addiu  $a1, $zero, 0x3C
/* 0438 */ mul.s  $f8, $f4, $f6
/* 043C */ jalr   $t9
/* 0440 */ swc1   $f8, 0x6C($sp)
/* 0444 */ lw     $gp, 0x18($sp)
/* 0448 */ mtc1   $v0, $f10
/* 044C */ lui    $t5, 0x40
/* 0450 */ lw     $at, GOT_ro($gp)
/* 0454 */ cvt.s.w $f16, $f10
/* 0458 */ addiu  $t2, $zero, 0x82
/* 045C */ lwc1   $f18, %lo(ro_188)($at)
/* 0460 */ lw     $at, GOT_ro($gp)
/* 0464 */ addiu  $t4, $zero, 0xFF
/* 0468 */ ori    $t5, $t5, 0x200
/* 046C */ mul.s  $f4, $f16, $f18
/* 0470 */ lwc1   $f6, %lo(ro_18C)($at)
/* 0474 */ addiu  $t6, $zero, 0x100
/* 0478 */ addiu  $t7, $zero, 0x156
/* 047C */ sw     $t2, 0x44($sp)
/* 0480 */ sb     $t4, 0x9C($sp)
/* 0484 */ sw     $t5, 0x80($sp)
/* 0488 */ swc1   $f4, 0x68($sp)
/* 048C */ sw     $t6, 0x84($sp)
/* 0490 */ sh     $t7, 0x7E($sp)
/* 0494 */ b      .L3728
/* 0498 */ swc1   $f6, 0x78($sp)
.L49C:
/* 049C */ lw     $t9, GOT_func_800155C4($gp)
/* 04A0 */ addiu  $a0, $zero, 0x3E8
/* 04A4 */ addiu  $a1, $zero, 0x640
/* 04A8 */ jalr   $t9
/* 04AC */ nop
/* 04B0 */ lw     $gp, 0x18($sp)
/* 04B4 */ mtc1   $v0, $f8
/* 04B8 */ addiu  $a0, $zero, 0x28
/* 04BC */ lw     $at, GOT_ro($gp)
/* 04C0 */ cvt.s.w $f10, $f8
/* 04C4 */ lw     $t9, GOT_func_800155C4($gp)
/* 04C8 */ lwc1   $f16, %lo(ro_190)($at)
/* 04CC */ addiu  $a1, $zero, 0x3C
/* 04D0 */ mul.s  $f18, $f10, $f16
/* 04D4 */ jalr   $t9
/* 04D8 */ swc1   $f18, 0x70($sp)
/* 04DC */ lw     $gp, 0x18($sp)
/* 04E0 */ mtc1   $v0, $f4
/* 04E4 */ lui    $t0, 0x40
/* 04E8 */ lw     $at, GOT_ro($gp)
/* 04EC */ cvt.s.w $f6, $f4
/* 04F0 */ addiu  $t8, $zero, 0x82
/* 04F4 */ lwc1   $f8, %lo(ro_194)($at)
/* 04F8 */ lw     $at, GOT_ro($gp)
/* 04FC */ addiu  $t9, $zero, 0x9B
/* 0500 */ ori    $t0, $t0, 0x100
/* 0504 */ mul.s  $f10, $f6, $f8
/* 0508 */ lwc1   $f16, %lo(ro_198)($at)
/* 050C */ addiu  $t1, $zero, 0x158
/* 0510 */ sw     $t8, 0x44($sp)
/* 0514 */ sb     $t9, 0x9C($sp)
/* 0518 */ sw     $t0, 0x80($sp)
/* 051C */ sh     $t1, 0x7E($sp)
/* 0520 */ swc1   $f10, 0x64($sp)
/* 0524 */ b      .L3728
/* 0528 */ swc1   $f16, 0x78($sp)
.L52C:
/* 052C */ lw     $t9, GOT_func_800155C4($gp)
/* 0530 */ addiu  $a0, $zero, -0x64
/* 0534 */ addiu  $a1, $zero, 0x64
/* 0538 */ jalr   $t9
/* 053C */ nop
/* 0540 */ lw     $gp, 0x18($sp)
/* 0544 */ mtc1   $v0, $f18
/* 0548 */ addiu  $a0, $zero, 0x64
/* 054C */ lw     $at, GOT_ro($gp)
/* 0550 */ cvt.s.w $f4, $f18
/* 0554 */ lw     $t9, GOT_func_800155C4($gp)
/* 0558 */ lwc1   $f6, %lo(ro_19C)($at)
/* 055C */ addiu  $a1, $zero, 0x96
/* 0560 */ mul.s  $f8, $f4, $f6
/* 0564 */ jalr   $t9
/* 0568 */ swc1   $f8, 0x60($sp)
/* 056C */ lw     $gp, 0x18($sp)
/* 0570 */ mtc1   $v0, $f10
/* 0574 */ addiu  $a0, $zero, -0x64
/* 0578 */ lw     $at, GOT_ro($gp)
/* 057C */ cvt.s.w $f16, $f10
/* 0580 */ lw     $t9, GOT_func_800155C4($gp)
/* 0584 */ lwc1   $f18, %lo(ro_1A0)($at)
/* 0588 */ addiu  $a1, $zero, 0x64
/* 058C */ mul.s  $f4, $f16, $f18
/* 0590 */ jalr   $t9
/* 0594 */ swc1   $f4, 0x64($sp)
/* 0598 */ lw     $gp, 0x18($sp)
/* 059C */ mtc1   $v0, $f6
/* 05A0 */ lui    $t4, 0x8000
/* 05A4 */ lw     $at, GOT_ro($gp)
/* 05A8 */ cvt.s.w $f8, $f6
/* 05AC */ addiu  $t3, $zero, 0x32
/* 05B0 */ lwc1   $f10, %lo(ro_1A4)($at)
/* 05B4 */ lw     $at, GOT_ro($gp)
/* 05B8 */ addiu  $t2, $zero, 0xFF
/* 05BC */ ori    $t4, $t4, 0x200
/* 05C0 */ mul.s  $f16, $f8, $f10
/* 05C4 */ lwc1   $f18, %lo(ro_1A8)($at)
/* 05C8 */ lui    $t5, 0x20
/* 05CC */ addiu  $t6, $zero, 0x23B
/* 05D0 */ sw     $t3, 0x44($sp)
/* 05D4 */ sb     $t2, 0x9C($sp)
/* 05D8 */ sw     $t4, 0x80($sp)
/* 05DC */ swc1   $f16, 0x68($sp)
/* 05E0 */ sw     $t5, 0x84($sp)
/* 05E4 */ sh     $t6, 0x7E($sp)
/* 05E8 */ b      .L3728
/* 05EC */ swc1   $f18, 0x78($sp)
.L5F0:
/* 05F0 */ lw     $t9, GOT_func_800155C4($gp)
/* 05F4 */ addiu  $a0, $zero, -0x64
/* 05F8 */ addiu  $a1, $zero, 0x64
/* 05FC */ jalr   $t9
/* 0600 */ nop
/* 0604 */ lw     $gp, 0x18($sp)
/* 0608 */ mtc1   $v0, $f4
/* 060C */ addiu  $a0, $zero, 0x64
/* 0610 */ lw     $at, GOT_ro($gp)
/* 0614 */ cvt.s.w $f6, $f4
/* 0618 */ lw     $t9, GOT_func_800155C4($gp)
/* 061C */ lwc1   $f8, %lo(ro_1AC)($at)
/* 0620 */ addiu  $a1, $zero, 0x96
/* 0624 */ mul.s  $f10, $f6, $f8
/* 0628 */ jalr   $t9
/* 062C */ swc1   $f10, 0x60($sp)
/* 0630 */ lw     $gp, 0x18($sp)
/* 0634 */ mtc1   $v0, $f16
/* 0638 */ addiu  $a0, $zero, -0x64
/* 063C */ lw     $at, GOT_ro($gp)
/* 0640 */ cvt.s.w $f18, $f16
/* 0644 */ lw     $t9, GOT_func_800155C4($gp)
/* 0648 */ lwc1   $f4, %lo(ro_1B0)($at)
/* 064C */ addiu  $a1, $zero, 0x64
/* 0650 */ mul.s  $f6, $f18, $f4
/* 0654 */ jalr   $t9
/* 0658 */ swc1   $f6, 0x64($sp)
/* 065C */ lw     $gp, 0x18($sp)
/* 0660 */ mtc1   $v0, $f8
/* 0664 */ lui    $t9, 0x8000
/* 0668 */ lw     $at, GOT_ro($gp)
/* 066C */ cvt.s.w $f10, $f8
/* 0670 */ addiu  $t7, $zero, 0x32
/* 0674 */ lwc1   $f16, %lo(ro_1B4)($at)
/* 0678 */ lw     $at, GOT_ro($gp)
/* 067C */ addiu  $t8, $zero, 0xFF
/* 0680 */ ori    $t9, $t9, 0x200
/* 0684 */ mul.s  $f18, $f10, $f16
/* 0688 */ lwc1   $f4, %lo(ro_1B8)($at)
/* 068C */ lui    $t0, 0x20
/* 0690 */ addiu  $t1, $zero, 0x23B
/* 0694 */ sw     $t7, 0x44($sp)
/* 0698 */ sb     $t8, 0x9C($sp)
/* 069C */ sw     $t9, 0x80($sp)
/* 06A0 */ swc1   $f18, 0x68($sp)
/* 06A4 */ sw     $t0, 0x84($sp)
/* 06A8 */ sh     $t1, 0x7E($sp)
/* 06AC */ b      .L3728
/* 06B0 */ swc1   $f4, 0x78($sp)
.L6B4:
/* 06B4 */ lw     $t9, GOT_func_800155C4($gp)
/* 06B8 */ or     $a0, $zero, $zero
/* 06BC */ addiu  $a1, $zero, 0x1F4
/* 06C0 */ jalr   $t9
/* 06C4 */ nop
/* 06C8 */ lw     $gp, 0x18($sp)
/* 06CC */ mtc1   $v0, $f6
/* 06D0 */ lui    $t4, 0x810
/* 06D4 */ lw     $at, GOT_ro($gp)
/* 06D8 */ cvt.s.w $f8, $f6
/* 06DC */ addiu  $t3, $zero, 0x32
/* 06E0 */ lwc1   $f10, %lo(ro_1BC)($at)
/* 06E4 */ lw     $at, GOT_ro($gp)
/* 06E8 */ addiu  $t2, $zero, 0xFF
/* 06EC */ ori    $t4, $t4, 0x200
/* 06F0 */ mul.s  $f16, $f8, $f10
/* 06F4 */ lwc1   $f18, %lo(ro_1C0)($at)
/* 06F8 */ addiu  $t5, $zero, 0x26D
/* 06FC */ sw     $t3, 0x44($sp)
/* 0700 */ sb     $t2, 0x9C($sp)
/* 0704 */ sw     $t4, 0x80($sp)
/* 0708 */ sh     $t5, 0x7E($sp)
/* 070C */ swc1   $f16, 0x70($sp)
/* 0710 */ b      .L3728
/* 0714 */ swc1   $f18, 0x78($sp)
.L718:
/* 0718 */ lw     $t9, GOT_func_800155C4($gp)
/* 071C */ addiu  $a0, $zero, -0x10
/* 0720 */ addiu  $a1, $zero, 0x10
/* 0724 */ jalr   $t9
/* 0728 */ nop
/* 072C */ lw     $gp, 0x18($sp)
/* 0730 */ mtc1   $v0, $f4
/* 0734 */ addiu  $a0, $zero, 0x5
/* 0738 */ lw     $at, GOT_ro($gp)
/* 073C */ cvt.s.w $f6, $f4
/* 0740 */ lw     $t9, GOT_func_800155C4($gp)
/* 0744 */ lwc1   $f8, %lo(ro_1C4)($at)
/* 0748 */ addiu  $a1, $zero, 0x10
/* 074C */ mul.s  $f10, $f6, $f8
/* 0750 */ jalr   $t9
/* 0754 */ swc1   $f10, 0x60($sp)
/* 0758 */ lw     $gp, 0x18($sp)
/* 075C */ mtc1   $v0, $f16
/* 0760 */ addiu  $a0, $zero, -0x10
/* 0764 */ lw     $at, GOT_ro($gp)
/* 0768 */ cvt.s.w $f18, $f16
/* 076C */ lw     $t9, GOT_func_800155C4($gp)
/* 0770 */ lwc1   $f4, %lo(ro_1C8)($at)
/* 0774 */ addiu  $a1, $zero, 0x10
/* 0778 */ mul.s  $f6, $f18, $f4
/* 077C */ jalr   $t9
/* 0780 */ swc1   $f6, 0x64($sp)
/* 0784 */ lw     $gp, 0x18($sp)
/* 0788 */ mtc1   $v0, $f8
/* 078C */ addiu  $t6, $zero, 0x12
/* 0790 */ lw     $at, GOT_ro($gp)
/* 0794 */ cvt.s.w $f10, $f8
/* 0798 */ addiu  $t7, $zero, 0x9B
/* 079C */ lwc1   $f16, %lo(ro_1CC)($at)
/* 07A0 */ lw     $at, GOT_ro($gp)
/* 07A4 */ lui    $t8, 0x200
/* 07A8 */ lui    $t9, 0x20
/* 07AC */ mul.s  $f18, $f10, $f16
/* 07B0 */ lwc1   $f4, %lo(ro_1D0)($at)
/* 07B4 */ addiu  $t0, $zero, 0x201
/* 07B8 */ sw     $t6, 0x44($sp)
/* 07BC */ sb     $t7, 0x9C($sp)
/* 07C0 */ sw     $t8, 0x80($sp)
/* 07C4 */ sw     $t9, 0x84($sp)
/* 07C8 */ swc1   $f18, 0x68($sp)
/* 07CC */ sh     $t0, 0x7E($sp)
/* 07D0 */ b      .L3728
/* 07D4 */ swc1   $f4, 0x78($sp)
.L7D8:
/* 07D8 */ lw     $t9, GOT_func_800155C4($gp)
/* 07DC */ addiu  $a0, $zero, -0x14
/* 07E0 */ addiu  $a1, $zero, 0x14
/* 07E4 */ jalr   $t9
/* 07E8 */ nop
/* 07EC */ mtc1   $v0, $f6
/* 07F0 */ lw     $gp, 0x18($sp)
/* 07F4 */ or     $a0, $zero, $zero
/* 07F8 */ cvt.s.w $f8, $f6
/* 07FC */ lw     $t9, GOT_func_800155C4($gp)
/* 0800 */ addiu  $a1, $zero, 0x14
/* 0804 */ jalr   $t9
/* 0808 */ swc1   $f8, 0x6C($sp)
/* 080C */ lw     $gp, 0x18($sp)
/* 0810 */ mtc1   $v0, $f10
/* 0814 */ addiu  $a0, $zero, -0x3C
/* 0818 */ lw     $at, GOT_ro($gp)
/* 081C */ cvt.s.w $f16, $f10
/* 0820 */ lw     $t9, GOT_func_800155C4($gp)
/* 0824 */ lwc1   $f18, %lo(ro_1D4)($at)
/* 0828 */ addiu  $a1, $zero, 0x14
/* 082C */ mul.s  $f4, $f16, $f18
/* 0830 */ jalr   $t9
/* 0834 */ swc1   $f4, 0x70($sp)
/* 0838 */ mtc1   $v0, $f6
/* 083C */ lw     $gp, 0x18($sp)
/* 0840 */ addiu  $a0, $zero, -0xA
/* 0844 */ cvt.s.w $f8, $f6
/* 0848 */ lw     $t9, GOT_func_800155C4($gp)
/* 084C */ addiu  $a1, $zero, 0xA
/* 0850 */ jalr   $t9
/* 0854 */ swc1   $f8, 0x74($sp)
/* 0858 */ lw     $gp, 0x18($sp)
/* 085C */ mtc1   $v0, $f10
/* 0860 */ addiu  $a0, $zero, 0x7
/* 0864 */ lw     $at, GOT_ro($gp)
/* 0868 */ cvt.s.w $f16, $f10
/* 086C */ lw     $t9, GOT_func_800155C4($gp)
/* 0870 */ lwc1   $f18, %lo(ro_1D8)($at)
/* 0874 */ addiu  $a1, $zero, 0xA
/* 0878 */ mul.s  $f4, $f16, $f18
/* 087C */ jalr   $t9
/* 0880 */ swc1   $f4, 0x60($sp)
/* 0884 */ lw     $gp, 0x18($sp)
/* 0888 */ mtc1   $v0, $f6
/* 088C */ addiu  $a0, $zero, -0x28
/* 0890 */ lw     $at, GOT_ro($gp)
/* 0894 */ cvt.s.w $f8, $f6
/* 0898 */ lw     $t9, GOT_func_800155C4($gp)
/* 089C */ lwc1   $f10, %lo(ro_1DC)($at)
/* 08A0 */ addiu  $a1, $zero, -0x1E
/* 08A4 */ mul.s  $f16, $f8, $f10
/* 08A8 */ jalr   $t9
/* 08AC */ swc1   $f16, 0x68($sp)
/* 08B0 */ lw     $gp, 0x18($sp)
/* 08B4 */ mtc1   $v0, $f18
/* 08B8 */ addiu  $a0, $zero, 0x5
/* 08BC */ lw     $at, GOT_ro($gp)
/* 08C0 */ cvt.s.w $f4, $f18
/* 08C4 */ lw     $t9, GOT_func_800155C4($gp)
/* 08C8 */ lwc1   $f6, %lo(ro_1E0)($at)
/* 08CC */ addiu  $a1, $zero, 0x19
/* 08D0 */ mul.s  $f8, $f4, $f6
/* 08D4 */ jalr   $t9
/* 08D8 */ swc1   $f8, 0x64($sp)
/* 08DC */ lw     $gp, 0x18($sp)
/* 08E0 */ mtc1   $v0, $f10
/* 08E4 */ addiu  $a0, $zero, 0x186
/* 08E8 */ lw     $at, GOT_ro($gp)
/* 08EC */ cvt.s.w $f16, $f10
/* 08F0 */ lw     $t9, GOT_func_800155C4($gp)
/* 08F4 */ lwc1   $f18, %lo(ro_1E4)($at)
/* 08F8 */ addiu  $a1, $zero, 0x1C2
/* 08FC */ mul.s  $f4, $f16, $f18
/* 0900 */ jalr   $t9
/* 0904 */ swc1   $f4, 0x78($sp)
/* 0908 */ lw     $gp, 0x18($sp)
/* 090C */ addiu  $t1, $zero, 0xFF
/* 0910 */ sw     $v0, 0x44($sp)
/* 0914 */ lw     $t9, GOT_func_800155C4($gp)
/* 0918 */ sb     $t1, 0x9C($sp)
/* 091C */ or     $a0, $zero, $zero
/* 0920 */ jalr   $t9
/* 0924 */ ori    $a1, $zero, 0xFFFF
/* 0928 */ lw     $gp, 0x18($sp)
/* 092C */ sh     $v0, 0x48($sp)
/* 0930 */ or     $a0, $zero, $zero
/* 0934 */ lw     $t9, GOT_func_800155C4($gp)
/* 0938 */ ori    $a1, $zero, 0xFFFF
/* 093C */ jalr   $t9
/* 0940 */ nop
/* 0944 */ lw     $gp, 0x18($sp)
/* 0948 */ sh     $v0, 0x4A($sp)
/* 094C */ or     $a0, $zero, $zero
/* 0950 */ lw     $t9, GOT_func_800155C4($gp)
/* 0954 */ ori    $a1, $zero, 0xFFFF
/* 0958 */ jalr   $t9
/* 095C */ nop
/* 0960 */ lw     $gp, 0x18($sp)
/* 0964 */ sh     $v0, 0x48($sp)
/* 0968 */ addiu  $a0, $zero, 0xE6
/* 096C */ lw     $t9, GOT_func_800155C4($gp)
/* 0970 */ addiu  $a1, $zero, 0x320
/* 0974 */ jalr   $t9
/* 0978 */ nop
/* 097C */ mtc1   $v0, $f6
/* 0980 */ lw     $gp, 0x18($sp)
/* 0984 */ addiu  $a0, $zero, 0xE6
/* 0988 */ cvt.s.w $f8, $f6
/* 098C */ lw     $t9, GOT_func_800155C4($gp)
/* 0990 */ addiu  $a1, $zero, 0x320
/* 0994 */ jalr   $t9
/* 0998 */ swc1   $f8, 0x54($sp)
/* 099C */ mtc1   $v0, $f10
/* 09A0 */ lw     $gp, 0x18($sp)
/* 09A4 */ addiu  $a0, $zero, 0xE6
/* 09A8 */ cvt.s.w $f16, $f10
/* 09AC */ lw     $t9, GOT_func_800155C4($gp)
/* 09B0 */ addiu  $a1, $zero, 0x320
/* 09B4 */ jalr   $t9
/* 09B8 */ swc1   $f16, 0x58($sp)
/* 09BC */ mtc1   $v0, $f18
/* 09C0 */ lw     $gp, 0x18($sp)
/* 09C4 */ or     $a0, $zero, $zero
/* 09C8 */ cvt.s.w $f4, $f18
/* 09CC */ lw     $t9, GOT_func_800155C4($gp)
/* 09D0 */ ori    $a1, $zero, 0x9C40
/* 09D4 */ jalr   $t9
/* 09D8 */ swc1   $f4, 0x5C($sp)
/* 09DC */ lw     $gp, 0x18($sp)
/* 09E0 */ addiu  $v1, $v0, 0x63BF
/* 09E4 */ andi   $t3, $v1, 0xFFFF
/* 09E8 */ lw     $t9, GOT_func_800155C4($gp)
/* 09EC */ sw     $t3, 0x88($sp)
/* 09F0 */ sh     $v1, 0x94($sp)
/* 09F4 */ or     $a0, $zero, $zero
/* 09F8 */ jalr   $t9
/* 09FC */ ori    $a1, $zero, 0x9C40
/* 0A00 */ lw     $gp, 0x18($sp)
/* 0A04 */ addiu  $v1, $v0, 0x3CAF
/* 0A08 */ andi   $t2, $v1, 0xFFFF
/* 0A0C */ lw     $t9, GOT_func_800155C4($gp)
/* 0A10 */ sw     $t2, 0x8C($sp)
/* 0A14 */ sh     $v1, 0x96($sp)
/* 0A18 */ or     $a0, $zero, $zero
/* 0A1C */ jalr   $t9
/* 0A20 */ addiu  $a1, $zero, 0x2710
/* 0A24 */ addiu  $a0, $v0, 0x159F
/* 0A28 */ lui    $t5, 0x100
/* 0A2C */ andi   $t4, $a0, 0xFFFF
/* 0A30 */ ori    $t5, $t5, 0x20
/* 0A34 */ lui    $t6, 0x8600
/* 0A38 */ addiu  $t7, $zero, 0x3A2
/* 0A3C */ sw     $t4, 0x90($sp)
/* 0A40 */ lw     $gp, 0x18($sp)
/* 0A44 */ sw     $t5, 0x84($sp)
/* 0A48 */ sw     $t6, 0x80($sp)
/* 0A4C */ sh     $t7, 0x7E($sp)
/* 0A50 */ b      .L3728
/* 0A54 */ sh     $a0, 0x98($sp)
.LA58:
/* 0A58 */ lw     $t9, GOT_func_800155C4($gp)
/* 0A5C */ addiu  $a0, $zero, -0x14
/* 0A60 */ addiu  $a1, $zero, 0x14
/* 0A64 */ jalr   $t9
/* 0A68 */ nop
/* 0A6C */ mtc1   $v0, $f6
/* 0A70 */ lw     $gp, 0x18($sp)
/* 0A74 */ or     $a0, $zero, $zero
/* 0A78 */ cvt.s.w $f8, $f6
/* 0A7C */ lw     $t9, GOT_func_800155C4($gp)
/* 0A80 */ addiu  $a1, $zero, 0x14
/* 0A84 */ jalr   $t9
/* 0A88 */ swc1   $f8, 0x6C($sp)
/* 0A8C */ lw     $gp, 0x18($sp)
/* 0A90 */ mtc1   $v0, $f10
/* 0A94 */ addiu  $a0, $zero, -0x3C
/* 0A98 */ lw     $at, GOT_ro($gp)
/* 0A9C */ cvt.s.w $f16, $f10
/* 0AA0 */ lw     $t9, GOT_func_800155C4($gp)
/* 0AA4 */ lwc1   $f18, %lo(ro_1E8)($at)
/* 0AA8 */ addiu  $a1, $zero, 0x14
/* 0AAC */ mul.s  $f4, $f16, $f18
/* 0AB0 */ jalr   $t9
/* 0AB4 */ swc1   $f4, 0x70($sp)
/* 0AB8 */ mtc1   $v0, $f6
/* 0ABC */ lw     $gp, 0x18($sp)
/* 0AC0 */ addiu  $a0, $zero, -0xA
/* 0AC4 */ cvt.s.w $f8, $f6
/* 0AC8 */ lw     $t9, GOT_func_800155C4($gp)
/* 0ACC */ addiu  $a1, $zero, 0xA
/* 0AD0 */ jalr   $t9
/* 0AD4 */ swc1   $f8, 0x74($sp)
/* 0AD8 */ lw     $gp, 0x18($sp)
/* 0ADC */ mtc1   $v0, $f10
/* 0AE0 */ addiu  $a0, $zero, 0x7
/* 0AE4 */ lw     $at, GOT_ro($gp)
/* 0AE8 */ cvt.s.w $f16, $f10
/* 0AEC */ lw     $t9, GOT_func_800155C4($gp)
/* 0AF0 */ lwc1   $f18, %lo(ro_1EC)($at)
/* 0AF4 */ addiu  $a1, $zero, 0xA
/* 0AF8 */ mul.s  $f4, $f16, $f18
/* 0AFC */ jalr   $t9
/* 0B00 */ swc1   $f4, 0x60($sp)
/* 0B04 */ lw     $gp, 0x18($sp)
/* 0B08 */ mtc1   $v0, $f6
/* 0B0C */ addiu  $a0, $zero, -0x28
/* 0B10 */ lw     $at, GOT_ro($gp)
/* 0B14 */ cvt.s.w $f8, $f6
/* 0B18 */ lw     $t9, GOT_func_800155C4($gp)
/* 0B1C */ lwc1   $f10, %lo(ro_1F0)($at)
/* 0B20 */ addiu  $a1, $zero, -0x1E
/* 0B24 */ mul.s  $f16, $f8, $f10
/* 0B28 */ jalr   $t9
/* 0B2C */ swc1   $f16, 0x68($sp)
/* 0B30 */ lw     $gp, 0x18($sp)
/* 0B34 */ mtc1   $v0, $f18
/* 0B38 */ addiu  $a0, $zero, 0x64
/* 0B3C */ lw     $at, GOT_ro($gp)
/* 0B40 */ cvt.s.w $f4, $f18
/* 0B44 */ lw     $t9, GOT_func_800155C4($gp)
/* 0B48 */ lwc1   $f6, %lo(ro_1F4)($at)
/* 0B4C */ addiu  $a1, $zero, 0x78
/* 0B50 */ mul.s  $f8, $f4, $f6
/* 0B54 */ jalr   $t9
/* 0B58 */ swc1   $f8, 0x64($sp)
/* 0B5C */ lw     $gp, 0x18($sp)
/* 0B60 */ mtc1   $v0, $f10
/* 0B64 */ lui    $t0, 0x8008
/* 0B68 */ lw     $at, GOT_ro($gp)
/* 0B6C */ cvt.s.w $f16, $f10
/* 0B70 */ addiu  $t8, $zero, 0x3B6
/* 0B74 */ lwc1   $f18, %lo(ro_1F8)($at)
/* 0B78 */ addiu  $t9, $zero, 0xFF
/* 0B7C */ ori    $t0, $t0, 0x100
/* 0B80 */ addiu  $t1, $zero, 0x5C
/* 0B84 */ mul.s  $f4, $f16, $f18
/* 0B88 */ sw     $t8, 0x44($sp)
/* 0B8C */ sb     $t9, 0x9C($sp)
/* 0B90 */ sw     $t0, 0x80($sp)
/* 0B94 */ sh     $t1, 0x7E($sp)
/* 0B98 */ b      .L3728
/* 0B9C */ swc1   $f4, 0x78($sp)
.LBA0:
/* 0BA0 */ lw     $t9, GOT_func_800155C4($gp)
/* 0BA4 */ addiu  $a0, $zero, -0x14
/* 0BA8 */ addiu  $a1, $zero, 0x14
/* 0BAC */ jalr   $t9
/* 0BB0 */ nop
/* 0BB4 */ lw     $gp, 0x18($sp)
/* 0BB8 */ mtc1   $v0, $f6
/* 0BBC */ or     $a0, $zero, $zero
/* 0BC0 */ lw     $at, GOT_ro($gp)
/* 0BC4 */ cvt.s.w $f8, $f6
/* 0BC8 */ lw     $t9, GOT_func_800155C4($gp)
/* 0BCC */ lwc1   $f10, %lo(ro_1FC)($at)
/* 0BD0 */ addiu  $a1, $zero, 0x3C
/* 0BD4 */ mul.s  $f16, $f8, $f10
/* 0BD8 */ jalr   $t9
/* 0BDC */ swc1   $f16, 0x6C($sp)
/* 0BE0 */ lw     $gp, 0x18($sp)
/* 0BE4 */ mtc1   $v0, $f18
/* 0BE8 */ addiu  $a0, $zero, -0x78
/* 0BEC */ lw     $at, GOT_ro($gp)
/* 0BF0 */ cvt.s.w $f4, $f18
/* 0BF4 */ lw     $t9, GOT_func_800155C4($gp)
/* 0BF8 */ lwc1   $f6, %lo(ro_200)($at)
/* 0BFC */ addiu  $a1, $zero, 0x78
/* 0C00 */ mul.s  $f8, $f4, $f6
/* 0C04 */ jalr   $t9
/* 0C08 */ swc1   $f8, 0x70($sp)
/* 0C0C */ lw     $gp, 0x18($sp)
/* 0C10 */ mtc1   $v0, $f10
/* 0C14 */ addiu  $a0, $zero, -0x2
/* 0C18 */ lw     $at, GOT_ro($gp)
/* 0C1C */ cvt.s.w $f16, $f10
/* 0C20 */ lw     $t9, GOT_func_800155C4($gp)
/* 0C24 */ lwc1   $f18, %lo(ro_204)($at)
/* 0C28 */ addiu  $a1, $zero, 0x2
/* 0C2C */ mul.s  $f4, $f16, $f18
/* 0C30 */ jalr   $t9
/* 0C34 */ swc1   $f4, 0x74($sp)
/* 0C38 */ lw     $gp, 0x18($sp)
/* 0C3C */ mtc1   $v0, $f6
/* 0C40 */ addiu  $a0, $zero, 0x2
/* 0C44 */ lw     $at, GOT_ro($gp)
/* 0C48 */ cvt.s.w $f8, $f6
/* 0C4C */ lw     $t9, GOT_func_800155C4($gp)
/* 0C50 */ lwc1   $f10, %lo(ro_208)($at)
/* 0C54 */ addiu  $a1, $zero, 0x5
/* 0C58 */ mul.s  $f16, $f8, $f10
/* 0C5C */ jalr   $t9
/* 0C60 */ swc1   $f16, 0x68($sp)
/* 0C64 */ lw     $gp, 0x18($sp)
/* 0C68 */ mtc1   $v0, $f18
/* 0C6C */ addiu  $a0, $zero, -0x2
/* 0C70 */ lw     $at, GOT_ro($gp)
/* 0C74 */ cvt.s.w $f4, $f18
/* 0C78 */ lw     $t9, GOT_func_800155C4($gp)
/* 0C7C */ lwc1   $f6, %lo(ro_20C)($at)
/* 0C80 */ addiu  $a1, $zero, 0x2
/* 0C84 */ mul.s  $f8, $f4, $f6
/* 0C88 */ jalr   $t9
/* 0C8C */ swc1   $f8, 0x64($sp)
/* 0C90 */ lw     $gp, 0x18($sp)
/* 0C94 */ mtc1   $v0, $f10
/* 0C98 */ addiu  $a0, $zero, 0x50
/* 0C9C */ lw     $at, GOT_ro($gp)
/* 0CA0 */ cvt.s.w $f16, $f10
/* 0CA4 */ lw     $t9, GOT_func_800155C4($gp)
/* 0CA8 */ lwc1   $f18, %lo(ro_210)($at)
/* 0CAC */ addiu  $a1, $zero, 0x78
/* 0CB0 */ mul.s  $f4, $f16, $f18
/* 0CB4 */ jalr   $t9
/* 0CB8 */ swc1   $f4, 0x68($sp)
/* 0CBC */ lw     $gp, 0x18($sp)
/* 0CC0 */ mtc1   $v0, $f6
/* 0CC4 */ lui    $t2, 0x18
/* 0CC8 */ lw     $at, GOT_ro($gp)
/* 0CCC */ cvt.s.w $f8, $f6
/* 0CD0 */ addiu  $t3, $zero, 0x50
/* 0CD4 */ lwc1   $f10, %lo(ro_214)($at)
/* 0CD8 */ ori    $t2, $t2, 0x208
/* 0CDC */ lui    $t4, 0x100
/* 0CE0 */ addiu  $t5, $zero, 0x5F
/* 0CE4 */ mul.s  $f16, $f8, $f10
/* 0CE8 */ sw     $t3, 0x44($sp)
/* 0CEC */ sw     $t2, 0x80($sp)
/* 0CF0 */ sw     $t4, 0x84($sp)
/* 0CF4 */ sh     $t5, 0x7E($sp)
/* 0CF8 */ b      .L3728
/* 0CFC */ swc1   $f16, 0x78($sp)
.LD00:
/* 0D00 */ lw     $t9, GOT_func_800155C4($gp)
/* 0D04 */ addiu  $a0, $zero, -0x5A
/* 0D08 */ addiu  $a1, $zero, 0x5A
/* 0D0C */ jalr   $t9
/* 0D10 */ nop
/* 0D14 */ lw     $gp, 0x18($sp)
/* 0D18 */ mtc1   $v0, $f18
/* 0D1C */ or     $a0, $zero, $zero
/* 0D20 */ lw     $at, GOT_ro($gp)
/* 0D24 */ cvt.s.w $f4, $f18
/* 0D28 */ lw     $t9, GOT_func_800155C4($gp)
/* 0D2C */ lwc1   $f6, %lo(ro_218)($at)
/* 0D30 */ addiu  $a1, $zero, 0x64
/* 0D34 */ mul.s  $f8, $f4, $f6
/* 0D38 */ jalr   $t9
/* 0D3C */ swc1   $f8, 0x6C($sp)
/* 0D40 */ lw     $gp, 0x18($sp)
/* 0D44 */ mtc1   $v0, $f10
/* 0D48 */ addiu  $a0, $zero, -0x2BC
/* 0D4C */ lw     $at, GOT_ro($gp)
/* 0D50 */ cvt.s.w $f16, $f10
/* 0D54 */ lw     $t9, GOT_func_800155C4($gp)
/* 0D58 */ lwc1   $f18, %lo(ro_21C)($at)
/* 0D5C */ addiu  $a1, $zero, 0x2BC
/* 0D60 */ mul.s  $f4, $f16, $f18
/* 0D64 */ jalr   $t9
/* 0D68 */ swc1   $f4, 0x70($sp)
/* 0D6C */ lw     $gp, 0x18($sp)
/* 0D70 */ mtc1   $v0, $f6
/* 0D74 */ addiu  $a0, $zero, -0x2
/* 0D78 */ lw     $at, GOT_ro($gp)
/* 0D7C */ cvt.s.w $f8, $f6
/* 0D80 */ lw     $t9, GOT_func_800155C4($gp)
/* 0D84 */ lwc1   $f10, %lo(ro_220)($at)
/* 0D88 */ addiu  $a1, $zero, 0x2
/* 0D8C */ mul.s  $f16, $f8, $f10
/* 0D90 */ jalr   $t9
/* 0D94 */ swc1   $f16, 0x74($sp)
/* 0D98 */ lw     $gp, 0x18($sp)
/* 0D9C */ mtc1   $v0, $f18
/* 0DA0 */ addiu  $a0, $zero, 0x2
/* 0DA4 */ lw     $at, GOT_ro($gp)
/* 0DA8 */ cvt.s.w $f4, $f18
/* 0DAC */ lw     $t9, GOT_func_800155C4($gp)
/* 0DB0 */ lwc1   $f6, %lo(ro_224)($at)
/* 0DB4 */ addiu  $a1, $zero, 0x5
/* 0DB8 */ mul.s  $f8, $f4, $f6
/* 0DBC */ jalr   $t9
/* 0DC0 */ swc1   $f8, 0x60($sp)
/* 0DC4 */ lw     $gp, 0x18($sp)
/* 0DC8 */ mtc1   $v0, $f10
/* 0DCC */ addiu  $a0, $zero, -0x2
/* 0DD0 */ lw     $at, GOT_ro($gp)
/* 0DD4 */ cvt.s.w $f16, $f10
/* 0DD8 */ lw     $t9, GOT_func_800155C4($gp)
/* 0DDC */ lwc1   $f18, %lo(ro_228)($at)
/* 0DE0 */ addiu  $a1, $zero, 0x2
/* 0DE4 */ mul.s  $f4, $f16, $f18
/* 0DE8 */ jalr   $t9
/* 0DEC */ swc1   $f4, 0x64($sp)
/* 0DF0 */ lw     $gp, 0x18($sp)
/* 0DF4 */ mtc1   $v0, $f6
/* 0DF8 */ addiu  $a0, $zero, 0x50
/* 0DFC */ lw     $at, GOT_ro($gp)
/* 0E00 */ cvt.s.w $f8, $f6
/* 0E04 */ lw     $t9, GOT_func_800155C4($gp)
/* 0E08 */ lwc1   $f10, %lo(ro_22C)($at)
/* 0E0C */ addiu  $a1, $zero, 0xC8
/* 0E10 */ mul.s  $f16, $f8, $f10
/* 0E14 */ jalr   $t9
/* 0E18 */ swc1   $f16, 0x68($sp)
/* 0E1C */ lw     $gp, 0x18($sp)
/* 0E20 */ mtc1   $v0, $f18
/* 0E24 */ lui    $t7, 0x18
/* 0E28 */ lw     $at, GOT_ro($gp)
/* 0E2C */ cvt.s.w $f4, $f18
/* 0E30 */ addiu  $t6, $zero, 0x50
/* 0E34 */ lwc1   $f6, %lo(ro_230)($at)
/* 0E38 */ ori    $t7, $t7, 0x208
/* 0E3C */ lui    $t8, 0x100
/* 0E40 */ addiu  $t9, $zero, 0x5F
/* 0E44 */ mul.s  $f8, $f4, $f6
/* 0E48 */ sw     $t6, 0x44($sp)
/* 0E4C */ sw     $t7, 0x80($sp)
/* 0E50 */ sw     $t8, 0x84($sp)
/* 0E54 */ sh     $t9, 0x7E($sp)
/* 0E58 */ b      .L3728
/* 0E5C */ swc1   $f8, 0x78($sp)
.LE60:
/* 0E60 */ lw     $t9, GOT_func_800155C4($gp)
/* 0E64 */ addiu  $a0, $zero, -0x190
/* 0E68 */ addiu  $a1, $zero, 0x190
/* 0E6C */ jalr   $t9
/* 0E70 */ nop
/* 0E74 */ lw     $gp, 0x18($sp)
/* 0E78 */ mtc1   $v0, $f10
/* 0E7C */ addiu  $a0, $zero, -0xC8
/* 0E80 */ lw     $at, GOT_ro($gp)
/* 0E84 */ cvt.s.w $f16, $f10
/* 0E88 */ lw     $t9, GOT_func_800155C4($gp)
/* 0E8C */ lwc1   $f18, %lo(ro_234)($at)
/* 0E90 */ addiu  $a1, $zero, 0xC8
/* 0E94 */ mul.s  $f4, $f16, $f18
/* 0E98 */ jalr   $t9
/* 0E9C */ swc1   $f4, 0x70($sp)
/* 0EA0 */ lw     $gp, 0x18($sp)
/* 0EA4 */ mtc1   $v0, $f6
/* 0EA8 */ addiu  $a0, $zero, 0x46
/* 0EAC */ lw     $at, GOT_ro($gp)
/* 0EB0 */ cvt.s.w $f8, $f6
/* 0EB4 */ lw     $t9, GOT_func_800155C4($gp)
/* 0EB8 */ lwc1   $f10, %lo(ro_238)($at)
/* 0EBC */ addiu  $a1, $zero, 0x64
/* 0EC0 */ mul.s  $f16, $f8, $f10
/* 0EC4 */ jalr   $t9
/* 0EC8 */ swc1   $f16, 0x6C($sp)
/* 0ECC */ lw     $gp, 0x18($sp)
/* 0ED0 */ mtc1   $v0, $f18
/* 0ED4 */ addiu  $a0, $zero, 0x1
/* 0ED8 */ lw     $at, GOT_ro($gp)
/* 0EDC */ cvt.s.w $f4, $f18
/* 0EE0 */ lw     $t9, GOT_func_800155C4($gp)
/* 0EE4 */ lwc1   $f6, %lo(ro_23C)($at)
/* 0EE8 */ addiu  $a1, $zero, 0xA
/* 0EEC */ mul.s  $f8, $f4, $f6
/* 0EF0 */ jalr   $t9
/* 0EF4 */ swc1   $f8, 0x68($sp)
/* 0EF8 */ lw     $gp, 0x18($sp)
/* 0EFC */ mtc1   $v0, $f10
/* 0F00 */ addiu  $t0, $zero, 0x32
/* 0F04 */ lw     $at, GOT_ro($gp)
/* 0F08 */ cvt.s.w $f16, $f10
/* 0F0C */ addiu  $t1, $zero, 0x2D
/* 0F10 */ lwc1   $f18, %lo(ro_240)($at)
/* 0F14 */ addiu  $t3, $zero, 0x100
/* 0F18 */ addiu  $t2, $zero, 0x16C
/* 0F1C */ sw     $t0, 0x44($sp)
/* 0F20 */ mul.s  $f4, $f16, $f18
/* 0F24 */ sb     $t1, 0x9C($sp)
/* 0F28 */ sw     $t3, 0x80($sp)
/* 0F2C */ sh     $t2, 0x7E($sp)
/* 0F30 */ b      .L3728
/* 0F34 */ swc1   $f4, 0x78($sp)
.LF38:
/* 0F38 */ lw     $t9, GOT_func_800155C4($gp)
/* 0F3C */ addiu  $a0, $zero, -0xC8
/* 0F40 */ addiu  $a1, $zero, 0xC8
/* 0F44 */ jalr   $t9
/* 0F48 */ nop
/* 0F4C */ lw     $gp, 0x18($sp)
/* 0F50 */ mtc1   $v0, $f6
/* 0F54 */ addiu  $a0, $zero, -0x2BC
/* 0F58 */ lw     $at, GOT_ro($gp)
/* 0F5C */ cvt.s.w $f8, $f6
/* 0F60 */ lw     $t9, GOT_func_800155C4($gp)
/* 0F64 */ lwc1   $f10, %lo(ro_244)($at)
/* 0F68 */ lui    $at, 0x430C
/* 0F6C */ mtc1   $at, $f18
/* 0F70 */ addiu  $a1, $zero, 0x2BC
/* 0F74 */ mul.s  $f16, $f8, $f10
/* 0F78 */ swc1   $f18, 0x70($sp)
/* 0F7C */ jalr   $t9
/* 0F80 */ swc1   $f16, 0x6C($sp)
/* 0F84 */ lw     $gp, 0x18($sp)
/* 0F88 */ mtc1   $v0, $f4
/* 0F8C */ addiu  $a0, $zero, 0xC
/* 0F90 */ lw     $at, GOT_ro($gp)
/* 0F94 */ cvt.s.w $f6, $f4
/* 0F98 */ lw     $t9, GOT_func_800155C4($gp)
/* 0F9C */ lwc1   $f8, %lo(ro_248)($at)
/* 0FA0 */ addiu  $a1, $zero, 0x10
/* 0FA4 */ mul.s  $f10, $f6, $f8
/* 0FA8 */ jalr   $t9
/* 0FAC */ swc1   $f10, 0x74($sp)
/* 0FB0 */ lw     $gp, 0x18($sp)
/* 0FB4 */ mtc1   $v0, $f16
/* 0FB8 */ addiu  $a0, $zero, 0xC
/* 0FBC */ lw     $at, GOT_ro($gp)
/* 0FC0 */ cvt.s.w $f18, $f16
/* 0FC4 */ lw     $t9, GOT_func_800155C4($gp)
/* 0FC8 */ lwc1   $f4, %lo(ro_24C)($at)
/* 0FCC */ addiu  $a1, $zero, 0x10
/* 0FD0 */ mul.s  $f6, $f18, $f4
/* 0FD4 */ jalr   $t9
/* 0FD8 */ swc1   $f6, 0x64($sp)
/* 0FDC */ lw     $gp, 0x18($sp)
/* 0FE0 */ mtc1   $v0, $f8
/* 0FE4 */ addiu  $t4, $zero, 0x82
/* 0FE8 */ lw     $at, GOT_ro($gp)
/* 0FEC */ cvt.s.w $f10, $f8
/* 0FF0 */ addiu  $t5, $zero, 0x9B
/* 0FF4 */ lwc1   $f16, %lo(ro_250)($at)
/* 0FF8 */ lw     $at, GOT_ro($gp)
/* 0FFC */ lui    $t6, 0x200
/* 1000 */ lui    $t7, 0x20
/* 1004 */ mul.s  $f18, $f10, $f16
/* 1008 */ lwc1   $f4, %lo(ro_254)($at)
/* 100C */ addiu  $t8, $zero, 0x5C
/* 1010 */ sw     $t4, 0x44($sp)
/* 1014 */ sb     $t5, 0x9C($sp)
/* 1018 */ sw     $t6, 0x80($sp)
/* 101C */ sw     $t7, 0x84($sp)
/* 1020 */ swc1   $f18, 0x68($sp)
/* 1024 */ sh     $t8, 0x7E($sp)
/* 1028 */ b      .L3728
/* 102C */ swc1   $f4, 0x78($sp)
.L1030:
/* 1030 */ bnez   $a2, .L105C
/* 1034 */ addiu  $t9, $zero, 0x3E8
/* 1038 */ lw     $v0, GOT_bss($gp)
/* 103C */ addiu  $a2, $v0, %lo(bss_0)
/* 1040 */ swc1   $f0, 0xC($a2)
/* 1044 */ swc1   $f0, 0x10($a2)
/* 1048 */ swc1   $f0, 0x14($a2)
/* 104C */ swc1   $f2, 0x8($a2)
/* 1050 */ sh     $zero, 0x0($a2)
/* 1054 */ sh     $zero, 0x2($a2)
/* 1058 */ sh     $zero, 0x4($a2)
.L105C:
/* 105C */ mtc1   $zero, $f0
/* 1060 */ addiu  $t0, $zero, 0x3E8
/* 1064 */ addiu  $t1, $zero, 0x3E8
/* 1068 */ sh     $t9, 0x48($sp)
/* 106C */ sh     $t0, 0x4A($sp)
/* 1070 */ sh     $t1, 0x4C($sp)
/* 1074 */ swc1   $f0, 0x54($sp)
/* 1078 */ swc1   $f0, 0x58($sp)
/* 107C */ beqz   $a2, .L109C
/* 1080 */ swc1   $f0, 0x5C($sp)
/* 1084 */ lwc1   $f6, 0xC($a2)
/* 1088 */ swc1   $f6, 0x6C($sp)
/* 108C */ lwc1   $f8, 0x10($a2)
/* 1090 */ swc1   $f8, 0x70($sp)
/* 1094 */ lwc1   $f10, 0x14($a2)
/* 1098 */ swc1   $f10, 0x74($sp)
.L109C:
/* 109C */ lw     $t9, GOT_func_800155C4($gp)
/* 10A0 */ lui    $t4, 0x4A
/* 10A4 */ addiu  $t3, $zero, 0x6
/* 10A8 */ addiu  $t2, $zero, 0xE1
/* 10AC */ ori    $t4, $t4, 0x10
/* 10B0 */ sw     $t3, 0x44($sp)
/* 10B4 */ sb     $t2, 0x9C($sp)
/* 10B8 */ sw     $t4, 0x80($sp)
/* 10BC */ or     $a0, $zero, $zero
/* 10C0 */ addiu  $a1, $zero, 0x1
/* 10C4 */ jalr   $t9
/* 10C8 */ sw     $a2, 0xA8($sp)
/* 10CC */ mtc1   $zero, $f0
/* 10D0 */ lw     $gp, 0x18($sp)
/* 10D4 */ beqz   $v0, .L10E8
/* 10D8 */ lw     $a2, 0xA8($sp)
/* 10DC */ addiu  $t5, $zero, 0x202
/* 10E0 */ b      .L10F0
/* 10E4 */ sw     $t5, 0x84($sp)
.L10E8:
/* 10E8 */ addiu  $t6, $zero, 0x102
/* 10EC */ sw     $t6, 0x84($sp)
.L10F0:
/* 10F0 */ lwc1   $f16, 0x8($a2)
/* 10F4 */ c.eq.s $f0, $f16
/* 10F8 */ nop
/* 10FC */ bc1f   .L114C
/* 1100 */ nop
/* 1104 */ lw     $t9, GOT_func_800155C4($gp)
/* 1108 */ or     $a0, $zero, $zero
/* 110C */ addiu  $a1, $zero, 0x3
/* 1110 */ jalr   $t9
/* 1114 */ nop
/* 1118 */ lw     $gp, 0x18($sp)
/* 111C */ mtc1   $v0, $f18
/* 1120 */ addiu  $t7, $zero, 0x32
/* 1124 */ lw     $at, GOT_ro($gp)
/* 1128 */ cvt.s.w $f4, $f18
/* 112C */ sh     $t7, 0x7E($sp)
/* 1130 */ lwc1   $f6, %lo(ro_258)($at)
/* 1134 */ lw     $at, GOT_ro($gp)
/* 1138 */ mul.s  $f8, $f4, $f6
/* 113C */ lwc1   $f10, %lo(ro_25C)($at)
/* 1140 */ add.s  $f16, $f8, $f10
/* 1144 */ b      .L3728
/* 1148 */ swc1   $f16, 0x78($sp)
.L114C:
/* 114C */ lw     $t9, GOT_func_800155C4($gp)
/* 1150 */ or     $a0, $zero, $zero
/* 1154 */ addiu  $a1, $zero, 0x3
/* 1158 */ jalr   $t9
/* 115C */ nop
/* 1160 */ lw     $gp, 0x18($sp)
/* 1164 */ mtc1   $v0, $f18
/* 1168 */ addiu  $t8, $zero, 0x32
/* 116C */ lw     $at, GOT_ro($gp)
/* 1170 */ cvt.s.w $f4, $f18
/* 1174 */ sh     $t8, 0x7E($sp)
/* 1178 */ lwc1   $f6, %lo(ro_260)($at)
/* 117C */ lw     $at, GOT_ro($gp)
/* 1180 */ mul.s  $f8, $f4, $f6
/* 1184 */ lwc1   $f10, %lo(ro_264)($at)
/* 1188 */ add.s  $f16, $f8, $f10
/* 118C */ b      .L3728
/* 1190 */ swc1   $f16, 0x78($sp)
.L1194:
/* 1194 */ bnez   $a2, .L11C0
/* 1198 */ addiu  $t9, $zero, 0x3C
/* 119C */ lw     $v0, GOT_bss($gp)
/* 11A0 */ addiu  $a2, $v0, %lo(bss_0)
/* 11A4 */ swc1   $f0, 0xC($a2)
/* 11A8 */ swc1   $f0, 0x10($a2)
/* 11AC */ swc1   $f0, 0x14($a2)
/* 11B0 */ swc1   $f2, 0x8($a2)
/* 11B4 */ sh     $zero, 0x0($a2)
/* 11B8 */ sh     $zero, 0x2($a2)
/* 11BC */ sh     $zero, 0x4($a2)
.L11C0:
/* 11C0 */ beqz   $a2, .L11E0
/* 11C4 */ addiu  $t0, $zero, 0xFF
/* 11C8 */ lwc1   $f18, 0xC($a2)
/* 11CC */ swc1   $f18, 0x6C($sp)
/* 11D0 */ lwc1   $f4, 0x10($a2)
/* 11D4 */ swc1   $f4, 0x70($sp)
/* 11D8 */ lwc1   $f6, 0x14($a2)
/* 11DC */ swc1   $f6, 0x74($sp)
.L11E0:
/* 11E0 */ lui    $t1, 0x48
/* 11E4 */ ori    $t1, $t1, 0x10
/* 11E8 */ sw     $t9, 0x44($sp)
/* 11EC */ sb     $t0, 0x9C($sp)
/* 11F0 */ sw     $t1, 0x80($sp)
/* 11F4 */ mtc1   $zero, $f0
/* 11F8 */ lwc1   $f8, 0x8($a2)
/* 11FC */ addiu  $t4, $zero, 0x2
/* 1200 */ c.eq.s $f0, $f8
/* 1204 */ nop
/* 1208 */ bc1f   .L1228
/* 120C */ nop
/* 1210 */ lw     $at, GOT_ro($gp)
/* 1214 */ addiu  $t3, $zero, 0x74
/* 1218 */ sh     $t3, 0x7E($sp)
/* 121C */ lwc1   $f10, %lo(ro_268)($at)
/* 1220 */ b      .L123C
/* 1224 */ swc1   $f10, 0x78($sp)
.L1228:
/* 1228 */ lw     $at, GOT_ro($gp)
/* 122C */ addiu  $t2, $zero, 0x74
/* 1230 */ sh     $t2, 0x7E($sp)
/* 1234 */ lwc1   $f16, %lo(ro_26C)($at)
/* 1238 */ swc1   $f16, 0x78($sp)
.L123C:
/* 123C */ b      .L3728
/* 1240 */ sw     $t4, 0x84($sp)
.L1244:
/* 1244 */ bnez   $a2, .L1270
/* 1248 */ addiu  $t5, $zero, 0x3C
/* 124C */ lw     $v0, GOT_bss($gp)
/* 1250 */ addiu  $a2, $v0, %lo(bss_0)
/* 1254 */ swc1   $f0, 0xC($a2)
/* 1258 */ swc1   $f0, 0x10($a2)
/* 125C */ swc1   $f0, 0x14($a2)
/* 1260 */ swc1   $f2, 0x8($a2)
/* 1264 */ sh     $zero, 0x0($a2)
/* 1268 */ sh     $zero, 0x2($a2)
/* 126C */ sh     $zero, 0x4($a2)
.L1270:
/* 1270 */ beqz   $a2, .L1290
/* 1274 */ addiu  $t6, $zero, 0xFF
/* 1278 */ lwc1   $f18, 0xC($a2)
/* 127C */ swc1   $f18, 0x6C($sp)
/* 1280 */ lwc1   $f4, 0x10($a2)
/* 1284 */ swc1   $f4, 0x70($sp)
/* 1288 */ lwc1   $f6, 0x14($a2)
/* 128C */ swc1   $f6, 0x74($sp)
.L1290:
/* 1290 */ lui    $t7, 0x48
/* 1294 */ ori    $t7, $t7, 0x10
/* 1298 */ addiu  $t8, $zero, 0x2
/* 129C */ sw     $t5, 0x44($sp)
/* 12A0 */ sb     $t6, 0x9C($sp)
/* 12A4 */ sw     $t7, 0x80($sp)
/* 12A8 */ sw     $t8, 0x84($sp)
/* 12AC */ mtc1   $zero, $f0
/* 12B0 */ lwc1   $f8, 0x8($a2)
/* 12B4 */ c.eq.s $f0, $f8
/* 12B8 */ nop
/* 12BC */ bc1f   .L12DC
/* 12C0 */ nop
/* 12C4 */ lw     $at, GOT_ro($gp)
/* 12C8 */ addiu  $t9, $zero, 0xDC
/* 12CC */ sh     $t9, 0x7E($sp)
/* 12D0 */ lwc1   $f10, %lo(ro_270)($at)
/* 12D4 */ b      .L3728
/* 12D8 */ swc1   $f10, 0x78($sp)
.L12DC:
/* 12DC */ lw     $at, GOT_ro($gp)
/* 12E0 */ addiu  $t0, $zero, 0xDC
/* 12E4 */ sh     $t0, 0x7E($sp)
/* 12E8 */ lwc1   $f16, %lo(ro_274)($at)
/* 12EC */ b      .L3728
/* 12F0 */ swc1   $f16, 0x78($sp)
.L12F4:
/* 12F4 */ bnez   $a2, .L1320
/* 12F8 */ addiu  $t1, $zero, 0x1E
/* 12FC */ lw     $v0, GOT_bss($gp)
/* 1300 */ addiu  $a2, $v0, %lo(bss_0)
/* 1304 */ swc1   $f0, 0xC($a2)
/* 1308 */ swc1   $f0, 0x10($a2)
/* 130C */ swc1   $f0, 0x14($a2)
/* 1310 */ swc1   $f2, 0x8($a2)
/* 1314 */ sh     $zero, 0x0($a2)
/* 1318 */ sh     $zero, 0x2($a2)
/* 131C */ sh     $zero, 0x4($a2)
.L1320:
/* 1320 */ lui    $t2, 0x18
/* 1324 */ addiu  $t3, $zero, 0x37
/* 1328 */ ori    $t2, $t2, 0x10
/* 132C */ sw     $t1, 0x44($sp)
/* 1330 */ sb     $zero, 0x9D($sp)
/* 1334 */ sb     $t3, 0x9C($sp)
/* 1338 */ sw     $t2, 0x80($sp)
/* 133C */ mtc1   $zero, $f0
/* 1340 */ lwc1   $f18, 0x8($a2)
/* 1344 */ c.eq.s $f0, $f18
/* 1348 */ nop
/* 134C */ bc1f   .L1390
/* 1350 */ nop
/* 1354 */ lw     $t9, GOT_func_800155C4($gp)
/* 1358 */ addiu  $a0, $zero, 0x14
/* 135C */ addiu  $a1, $zero, 0x32
/* 1360 */ jalr   $t9
/* 1364 */ nop
/* 1368 */ lw     $gp, 0x18($sp)
/* 136C */ mtc1   $v0, $f4
/* 1370 */ addiu  $t4, $zero, 0x73
/* 1374 */ lw     $at, GOT_ro($gp)
/* 1378 */ cvt.s.w $f6, $f4
/* 137C */ sh     $t4, 0x7E($sp)
/* 1380 */ lwc1   $f8, %lo(ro_278)($at)
/* 1384 */ mul.s  $f10, $f6, $f8
/* 1388 */ b      .L3728
/* 138C */ swc1   $f10, 0x78($sp)
.L1390:
/* 1390 */ lw     $t9, GOT_func_800155C4($gp)
/* 1394 */ addiu  $a0, $zero, 0x14
/* 1398 */ addiu  $a1, $zero, 0x32
/* 139C */ jalr   $t9
/* 13A0 */ nop
/* 13A4 */ lw     $gp, 0x18($sp)
/* 13A8 */ mtc1   $v0, $f16
/* 13AC */ addiu  $t5, $zero, 0x73
/* 13B0 */ lw     $at, GOT_ro($gp)
/* 13B4 */ cvt.s.w $f18, $f16
/* 13B8 */ sh     $t5, 0x7E($sp)
/* 13BC */ lwc1   $f4, %lo(ro_27C)($at)
/* 13C0 */ mul.s  $f6, $f18, $f4
/* 13C4 */ b      .L3728
/* 13C8 */ swc1   $f6, 0x78($sp)
.L13CC:
/* 13CC */ bnez   $a2, .L13F8
/* 13D0 */ addiu  $t6, $zero, 0x3C
/* 13D4 */ lw     $v0, GOT_bss($gp)
/* 13D8 */ addiu  $a2, $v0, %lo(bss_0)
/* 13DC */ swc1   $f0, 0xC($a2)
/* 13E0 */ swc1   $f0, 0x10($a2)
/* 13E4 */ swc1   $f0, 0x14($a2)
/* 13E8 */ swc1   $f2, 0x8($a2)
/* 13EC */ sh     $zero, 0x0($a2)
/* 13F0 */ sh     $zero, 0x2($a2)
/* 13F4 */ sh     $zero, 0x4($a2)
.L13F8:
/* 13F8 */ lui    $t8, 0x48
/* 13FC */ addiu  $t7, $zero, 0x37
/* 1400 */ ori    $t8, $t8, 0x10
/* 1404 */ addiu  $t9, $zero, 0x2
/* 1408 */ sw     $t6, 0x44($sp)
/* 140C */ sb     $zero, 0x9D($sp)
/* 1410 */ sb     $t7, 0x9C($sp)
/* 1414 */ sw     $t8, 0x80($sp)
/* 1418 */ sw     $t9, 0x84($sp)
/* 141C */ mtc1   $zero, $f0
/* 1420 */ lwc1   $f8, 0x8($a2)
/* 1424 */ c.eq.s $f0, $f8
/* 1428 */ nop
/* 142C */ bc1f   .L1470
/* 1430 */ nop
/* 1434 */ lw     $t9, GOT_func_800155C4($gp)
/* 1438 */ addiu  $a0, $zero, 0x46
/* 143C */ addiu  $a1, $zero, 0x50
/* 1440 */ jalr   $t9
/* 1444 */ nop
/* 1448 */ lw     $gp, 0x18($sp)
/* 144C */ mtc1   $v0, $f10
/* 1450 */ addiu  $t0, $zero, 0x73
/* 1454 */ lw     $at, GOT_ro($gp)
/* 1458 */ cvt.s.w $f16, $f10
/* 145C */ sh     $t0, 0x7E($sp)
/* 1460 */ lwc1   $f18, %lo(ro_280)($at)
/* 1464 */ mul.s  $f4, $f16, $f18
/* 1468 */ b      .L3728
/* 146C */ swc1   $f4, 0x78($sp)
.L1470:
/* 1470 */ lw     $t9, GOT_func_800155C4($gp)
/* 1474 */ addiu  $a0, $zero, 0x46
/* 1478 */ addiu  $a1, $zero, 0x50
/* 147C */ jalr   $t9
/* 1480 */ nop
/* 1484 */ lw     $gp, 0x18($sp)
/* 1488 */ mtc1   $v0, $f6
/* 148C */ addiu  $t1, $zero, 0x73
/* 1490 */ lw     $at, GOT_ro($gp)
/* 1494 */ cvt.s.w $f8, $f6
/* 1498 */ sh     $t1, 0x7E($sp)
/* 149C */ lwc1   $f10, %lo(ro_284)($at)
/* 14A0 */ mul.s  $f16, $f8, $f10
/* 14A4 */ b      .L3728
/* 14A8 */ swc1   $f16, 0x78($sp)
.L14AC:
/* 14AC */ lw     $t9, GOT_func_800155C4($gp)
/* 14B0 */ addiu  $a0, $zero, -0x10
/* 14B4 */ addiu  $a1, $zero, 0x10
/* 14B8 */ jalr   $t9
/* 14BC */ nop
/* 14C0 */ lw     $gp, 0x18($sp)
/* 14C4 */ mtc1   $v0, $f18
/* 14C8 */ addiu  $a0, $zero, 0x5
/* 14CC */ lw     $at, GOT_ro($gp)
/* 14D0 */ cvt.s.w $f4, $f18
/* 14D4 */ lw     $t9, GOT_func_800155C4($gp)
/* 14D8 */ lwc1   $f6, %lo(ro_288)($at)
/* 14DC */ addiu  $a1, $zero, 0x10
/* 14E0 */ mul.s  $f8, $f4, $f6
/* 14E4 */ jalr   $t9
/* 14E8 */ swc1   $f8, 0x60($sp)
/* 14EC */ lw     $gp, 0x18($sp)
/* 14F0 */ mtc1   $v0, $f10
/* 14F4 */ addiu  $a0, $zero, -0x10
/* 14F8 */ lw     $at, GOT_ro($gp)
/* 14FC */ cvt.s.w $f16, $f10
/* 1500 */ lw     $t9, GOT_func_800155C4($gp)
/* 1504 */ lwc1   $f18, %lo(ro_28C)($at)
/* 1508 */ addiu  $a1, $zero, 0x10
/* 150C */ mul.s  $f4, $f16, $f18
/* 1510 */ jalr   $t9
/* 1514 */ swc1   $f4, 0x64($sp)
/* 1518 */ lw     $gp, 0x18($sp)
/* 151C */ mtc1   $v0, $f6
/* 1520 */ addiu  $t3, $zero, 0x54
/* 1524 */ lw     $at, GOT_ro($gp)
/* 1528 */ cvt.s.w $f8, $f6
/* 152C */ addiu  $t2, $zero, 0x9B
/* 1530 */ lwc1   $f10, %lo(ro_290)($at)
/* 1534 */ lw     $at, GOT_ro($gp)
/* 1538 */ lui    $t4, 0x200
/* 153C */ lui    $t5, 0x20
/* 1540 */ mul.s  $f16, $f8, $f10
/* 1544 */ lwc1   $f18, %lo(ro_294)($at)
/* 1548 */ addiu  $t6, $zero, 0x1FE
/* 154C */ sw     $t3, 0x44($sp)
/* 1550 */ sb     $t2, 0x9C($sp)
/* 1554 */ sw     $t4, 0x80($sp)
/* 1558 */ sw     $t5, 0x84($sp)
/* 155C */ swc1   $f16, 0x68($sp)
/* 1560 */ sh     $t6, 0x7E($sp)
/* 1564 */ b      .L3728
/* 1568 */ swc1   $f18, 0x78($sp)
.L156C:
/* 156C */ lw     $at, GOT_ro($gp)
/* 1570 */ lui    $t9, 0x200
/* 1574 */ addiu  $t7, $zero, 0x3C
/* 1578 */ lwc1   $f4, %lo(ro_298)($at)
/* 157C */ addiu  $t8, $zero, 0xFF
/* 1580 */ ori    $t9, $t9, 0x104
/* 1584 */ addiu  $t0, $zero, 0x400
/* 1588 */ addiu  $t1, $zero, 0x7B
/* 158C */ sw     $t7, 0x44($sp)
/* 1590 */ sb     $t8, 0x9C($sp)
/* 1594 */ sw     $t9, 0x80($sp)
/* 1598 */ sw     $t0, 0x84($sp)
/* 159C */ sh     $t1, 0x7E($sp)
/* 15A0 */ b      .L3728
/* 15A4 */ swc1   $f4, 0x78($sp)
.L15A8:
/* 15A8 */ lw     $t9, GOT_func_800155C4($gp)
/* 15AC */ addiu  $a0, $zero, -0x14
/* 15B0 */ addiu  $a1, $zero, 0x14
/* 15B4 */ jalr   $t9
/* 15B8 */ sw     $v1, 0x24($sp)
/* 15BC */ lw     $gp, 0x18($sp)
/* 15C0 */ mtc1   $v0, $f6
/* 15C4 */ addiu  $a0, $zero, -0xA
/* 15C8 */ lw     $at, GOT_ro($gp)
/* 15CC */ cvt.s.w $f8, $f6
/* 15D0 */ lw     $t9, GOT_func_800155C4($gp)
/* 15D4 */ lwc1   $f10, %lo(ro_29C)($at)
/* 15D8 */ addiu  $a1, $zero, 0xA
/* 15DC */ mul.s  $f16, $f8, $f10
/* 15E0 */ jalr   $t9
/* 15E4 */ swc1   $f16, 0x6C($sp)
/* 15E8 */ lw     $gp, 0x18($sp)
/* 15EC */ mtc1   $v0, $f18
/* 15F0 */ addiu  $a0, $zero, 0xA
/* 15F4 */ lw     $at, GOT_ro($gp)
/* 15F8 */ cvt.s.w $f4, $f18
/* 15FC */ lw     $t9, GOT_func_800155C4($gp)
/* 1600 */ lwc1   $f6, %lo(ro_2A0)($at)
/* 1604 */ addiu  $a1, $zero, 0x14
/* 1608 */ mul.s  $f8, $f4, $f6
/* 160C */ jalr   $t9
/* 1610 */ swc1   $f8, 0x70($sp)
/* 1614 */ lw     $gp, 0x18($sp)
/* 1618 */ mtc1   $v0, $f10
/* 161C */ addiu  $a0, $zero, -0x14
/* 1620 */ lw     $at, GOT_ro($gp)
/* 1624 */ cvt.s.w $f16, $f10
/* 1628 */ lw     $t9, GOT_func_800155C4($gp)
/* 162C */ lwc1   $f18, %lo(ro_2A4)($at)
/* 1630 */ addiu  $a1, $zero, 0x14
/* 1634 */ mul.s  $f4, $f16, $f18
/* 1638 */ jalr   $t9
/* 163C */ swc1   $f4, 0x68($sp)
/* 1640 */ lw     $gp, 0x18($sp)
/* 1644 */ mtc1   $v0, $f6
/* 1648 */ addiu  $a0, $zero, 0xE
/* 164C */ lw     $at, GOT_ro($gp)
/* 1650 */ cvt.s.w $f8, $f6
/* 1654 */ lw     $t9, GOT_func_800155C4($gp)
/* 1658 */ lwc1   $f10, %lo(ro_2A8)($at)
/* 165C */ addiu  $a1, $zero, 0x12
/* 1660 */ mul.s  $f16, $f8, $f10
/* 1664 */ jalr   $t9
/* 1668 */ swc1   $f16, 0x60($sp)
/* 166C */ lw     $gp, 0x18($sp)
/* 1670 */ mtc1   $v0, $f18
/* 1674 */ addiu  $a0, $zero, 0x28
/* 1678 */ lw     $at, GOT_ro($gp)
/* 167C */ cvt.s.w $f4, $f18
/* 1680 */ lw     $t9, GOT_func_800155C4($gp)
/* 1684 */ lwc1   $f6, %lo(ro_2AC)($at)
/* 1688 */ lw     $at, GOT_ro($gp)
/* 168C */ addiu  $a1, $zero, 0x50
/* 1690 */ mul.s  $f8, $f4, $f6
/* 1694 */ lwc1   $f10, %lo(ro_2B0)($at)
/* 1698 */ swc1   $f10, 0x78($sp)
/* 169C */ jalr   $t9
/* 16A0 */ swc1   $f8, 0x64($sp)
/* 16A4 */ lw     $v1, 0x24($sp)
/* 16A8 */ lui    $t2, 0x200
/* 16AC */ addiu  $t3, $zero, 0xFF
/* 16B0 */ ori    $t2, $t2, 0x104
/* 16B4 */ addiu  $t4, $zero, 0x400
/* 16B8 */ addiu  $at, $zero, 0x25C
/* 16BC */ lw     $gp, 0x18($sp)
/* 16C0 */ sw     $v0, 0x44($sp)
/* 16C4 */ sb     $t3, 0x9C($sp)
/* 16C8 */ sw     $t2, 0x80($sp)
/* 16CC */ bne    $v1, $at, .L16E8
/* 16D0 */ sw     $t4, 0x84($sp)
/* 16D4 */ addiu  $t5, $zero, 0x7A
/* 16D8 */ addiu  $t6, $zero, 0x25D
/* 16DC */ sh     $t5, 0x7E($sp)
/* 16E0 */ b      .L3728
/* 16E4 */ sw     $t6, 0x40($sp)
.L16E8:
/* 16E8 */ addiu  $at, $zero, 0x272
/* 16EC */ bne    $v1, $at, .L1704
/* 16F0 */ addiu  $t7, $zero, 0x202
/* 16F4 */ addiu  $t8, $zero, 0x273
/* 16F8 */ sh     $t7, 0x7E($sp)
/* 16FC */ b      .L3728
/* 1700 */ sw     $t8, 0x40($sp)
.L1704:
/* 1704 */ addiu  $at, $zero, 0x27D
/* 1708 */ bne    $v1, $at, .L1724
/* 170C */ addiu  $t1, $zero, 0x1FE
/* 1710 */ addiu  $t9, $zero, 0x7A
/* 1714 */ addiu  $t0, $zero, 0x27E
/* 1718 */ sh     $t9, 0x7E($sp)
/* 171C */ b      .L3728
/* 1720 */ sw     $t0, 0x40($sp)
.L1724:
/* 1724 */ addiu  $t3, $zero, 0x26A
/* 1728 */ sh     $t1, 0x7E($sp)
/* 172C */ b      .L3728
/* 1730 */ sw     $t3, 0x40($sp)
.L1734:
/* 1734 */ lw     $at, GOT_ro($gp)
/* 1738 */ lui    $t5, 0x200
/* 173C */ addiu  $t2, $zero, 0x3C
/* 1740 */ lwc1   $f16, %lo(ro_2B4)($at)
/* 1744 */ addiu  $t4, $zero, 0xFF
/* 1748 */ ori    $t5, $t5, 0x104
/* 174C */ addiu  $t6, $zero, 0x400
/* 1750 */ addiu  $at, $zero, 0x25D
/* 1754 */ sw     $t2, 0x44($sp)
/* 1758 */ sb     $t4, 0x9C($sp)
/* 175C */ sw     $t5, 0x80($sp)
/* 1760 */ sw     $t6, 0x84($sp)
/* 1764 */ bne    $v1, $at, .L1778
/* 1768 */ swc1   $f16, 0x78($sp)
/* 176C */ addiu  $t7, $zero, 0x7A
/* 1770 */ b      .L3728
/* 1774 */ sh     $t7, 0x7E($sp)
.L1778:
/* 1778 */ addiu  $at, $zero, 0x273
/* 177C */ bne    $v1, $at, .L178C
/* 1780 */ addiu  $t8, $zero, 0x202
/* 1784 */ b      .L3728
/* 1788 */ sh     $t8, 0x7E($sp)
.L178C:
/* 178C */ addiu  $at, $zero, 0x27E
/* 1790 */ bne    $v1, $at, .L17A4
/* 1794 */ addiu  $t0, $zero, 0x1FE
/* 1798 */ addiu  $t9, $zero, 0x7A
/* 179C */ b      .L3728
/* 17A0 */ sh     $t9, 0x7E($sp)
.L17A4:
/* 17A4 */ b      .L3728
/* 17A8 */ sh     $t0, 0x7E($sp)
.L17AC:
/* 17AC */ lw     $t9, GOT_func_800155C4($gp)
/* 17B0 */ addiu  $a0, $zero, -0x14
/* 17B4 */ addiu  $a1, $zero, 0x14
/* 17B8 */ jalr   $t9
/* 17BC */ sw     $v1, 0x24($sp)
/* 17C0 */ lw     $gp, 0x18($sp)
/* 17C4 */ mtc1   $v0, $f18
/* 17C8 */ addiu  $a0, $zero, -0xA
/* 17CC */ lw     $at, GOT_ro($gp)
/* 17D0 */ cvt.s.w $f4, $f18
/* 17D4 */ lw     $t9, GOT_func_800155C4($gp)
/* 17D8 */ lwc1   $f6, %lo(ro_2B8)($at)
/* 17DC */ addiu  $a1, $zero, 0xA
/* 17E0 */ mul.s  $f8, $f4, $f6
/* 17E4 */ jalr   $t9
/* 17E8 */ swc1   $f8, 0x6C($sp)
/* 17EC */ lw     $gp, 0x18($sp)
/* 17F0 */ mtc1   $v0, $f10
/* 17F4 */ addiu  $a0, $zero, 0xA
/* 17F8 */ lw     $at, GOT_ro($gp)
/* 17FC */ cvt.s.w $f16, $f10
/* 1800 */ lw     $t9, GOT_func_800155C4($gp)
/* 1804 */ lwc1   $f18, %lo(ro_2BC)($at)
/* 1808 */ addiu  $a1, $zero, 0x14
/* 180C */ mul.s  $f4, $f16, $f18
/* 1810 */ jalr   $t9
/* 1814 */ swc1   $f4, 0x70($sp)
/* 1818 */ lw     $gp, 0x18($sp)
/* 181C */ mtc1   $v0, $f6
/* 1820 */ addiu  $a0, $zero, -0x14
/* 1824 */ lw     $at, GOT_ro($gp)
/* 1828 */ cvt.s.w $f8, $f6
/* 182C */ lw     $t9, GOT_func_800155C4($gp)
/* 1830 */ lwc1   $f10, %lo(ro_2C0)($at)
/* 1834 */ addiu  $a1, $zero, 0x14
/* 1838 */ mul.s  $f16, $f8, $f10
/* 183C */ jalr   $t9
/* 1840 */ swc1   $f16, 0x68($sp)
/* 1844 */ lw     $gp, 0x18($sp)
/* 1848 */ mtc1   $v0, $f18
/* 184C */ addiu  $a0, $zero, 0xE
/* 1850 */ lw     $at, GOT_ro($gp)
/* 1854 */ cvt.s.w $f4, $f18
/* 1858 */ lw     $t9, GOT_func_800155C4($gp)
/* 185C */ lwc1   $f6, %lo(ro_2C4)($at)
/* 1860 */ addiu  $a1, $zero, 0x12
/* 1864 */ mul.s  $f8, $f4, $f6
/* 1868 */ jalr   $t9
/* 186C */ swc1   $f8, 0x60($sp)
/* 1870 */ lw     $gp, 0x18($sp)
/* 1874 */ mtc1   $v0, $f10
/* 1878 */ addiu  $a0, $zero, 0x28
/* 187C */ lw     $at, GOT_ro($gp)
/* 1880 */ cvt.s.w $f16, $f10
/* 1884 */ lw     $t9, GOT_func_800155C4($gp)
/* 1888 */ lwc1   $f18, %lo(ro_2C8)($at)
/* 188C */ lw     $at, GOT_ro($gp)
/* 1890 */ addiu  $a1, $zero, 0x50
/* 1894 */ mul.s  $f4, $f16, $f18
/* 1898 */ lwc1   $f6, %lo(ro_2CC)($at)
/* 189C */ swc1   $f6, 0x78($sp)
/* 18A0 */ jalr   $t9
/* 18A4 */ swc1   $f4, 0x64($sp)
/* 18A8 */ lw     $v1, 0x24($sp)
/* 18AC */ lui    $t3, 0x200
/* 18B0 */ addiu  $t1, $zero, 0xFF
/* 18B4 */ ori    $t3, $t3, 0x104
/* 18B8 */ addiu  $t2, $zero, 0x400
/* 18BC */ addiu  $at, $zero, 0x25E
/* 18C0 */ lw     $gp, 0x18($sp)
/* 18C4 */ sw     $v0, 0x44($sp)
/* 18C8 */ sb     $t1, 0x9C($sp)
/* 18CC */ sw     $t3, 0x80($sp)
/* 18D0 */ bne    $v1, $at, .L18EC
/* 18D4 */ sw     $t2, 0x84($sp)
/* 18D8 */ addiu  $t4, $zero, 0x79
/* 18DC */ addiu  $t5, $zero, 0x25D
/* 18E0 */ sh     $t4, 0x7E($sp)
/* 18E4 */ b      .L3728
/* 18E8 */ sw     $t5, 0x40($sp)
.L18EC:
/* 18EC */ addiu  $at, $zero, 0x27B
/* 18F0 */ bne    $v1, $at, .L1908
/* 18F4 */ addiu  $t6, $zero, 0x1FB
/* 18F8 */ addiu  $t7, $zero, 0x27C
/* 18FC */ sh     $t6, 0x7E($sp)
/* 1900 */ b      .L3728
/* 1904 */ sw     $t7, 0x40($sp)
.L1908:
/* 1908 */ addiu  $at, $zero, 0x274
/* 190C */ bne    $v1, $at, .L1928
/* 1910 */ addiu  $t0, $zero, 0x1FF
/* 1914 */ addiu  $t8, $zero, 0x202
/* 1918 */ addiu  $t9, $zero, 0x275
/* 191C */ sh     $t8, 0x7E($sp)
/* 1920 */ b      .L3728
/* 1924 */ sw     $t9, 0x40($sp)
.L1928:
/* 1928 */ addiu  $t1, $zero, 0x26C
/* 192C */ sh     $t0, 0x7E($sp)
/* 1930 */ b      .L3728
/* 1934 */ sw     $t1, 0x40($sp)
.L1938:
/* 1938 */ lw     $at, GOT_ro($gp)
/* 193C */ lui    $t4, 0x200
/* 1940 */ addiu  $t3, $zero, 0x3C
/* 1944 */ lwc1   $f8, %lo(ro_2D0)($at)
/* 1948 */ addiu  $t2, $zero, 0xFF
/* 194C */ ori    $t4, $t4, 0x104
/* 1950 */ addiu  $t5, $zero, 0x400
/* 1954 */ addiu  $at, $zero, 0x25F
/* 1958 */ sw     $t3, 0x44($sp)
/* 195C */ sb     $t2, 0x9C($sp)
/* 1960 */ sw     $t4, 0x80($sp)
/* 1964 */ sw     $t5, 0x84($sp)
/* 1968 */ bne    $v1, $at, .L197C
/* 196C */ swc1   $f8, 0x78($sp)
/* 1970 */ addiu  $t6, $zero, 0x79
/* 1974 */ b      .L3728
/* 1978 */ sh     $t6, 0x7E($sp)
.L197C:
/* 197C */ addiu  $at, $zero, 0x275
/* 1980 */ bne    $v1, $at, .L1990
/* 1984 */ addiu  $t7, $zero, 0x202
/* 1988 */ b      .L3728
/* 198C */ sh     $t7, 0x7E($sp)
.L1990:
/* 1990 */ addiu  $at, $zero, 0x27C
/* 1994 */ bne    $v1, $at, .L19A8
/* 1998 */ addiu  $t9, $zero, 0x1FF
/* 199C */ addiu  $t8, $zero, 0x1FB
/* 19A0 */ b      .L3728
/* 19A4 */ sh     $t8, 0x7E($sp)
.L19A8:
/* 19A8 */ b      .L3728
/* 19AC */ sh     $t9, 0x7E($sp)
.L19B0:
/* 19B0 */ lw     $t9, GOT_func_800155C4($gp)
/* 19B4 */ addiu  $a0, $zero, -0x26
/* 19B8 */ addiu  $a1, $zero, 0x26
/* 19BC */ jalr   $t9
/* 19C0 */ nop
/* 19C4 */ mtc1   $v0, $f10
/* 19C8 */ lw     $gp, 0x18($sp)
/* 19CC */ addiu  $a0, $zero, 0xA
/* 19D0 */ cvt.s.w $f16, $f10
/* 19D4 */ lw     $t9, GOT_func_800155C4($gp)
/* 19D8 */ addiu  $a1, $zero, 0x50
/* 19DC */ jalr   $t9
/* 19E0 */ swc1   $f16, 0x6C($sp)
/* 19E4 */ mtc1   $v0, $f18
/* 19E8 */ lw     $gp, 0x18($sp)
/* 19EC */ addiu  $a0, $zero, -0x6C
/* 19F0 */ cvt.s.w $f4, $f18
/* 19F4 */ lw     $t9, GOT_func_800155C4($gp)
/* 19F8 */ addiu  $a1, $zero, 0x6C
/* 19FC */ jalr   $t9
/* 1A00 */ swc1   $f4, 0x70($sp)
/* 1A04 */ mtc1   $v0, $f6
/* 1A08 */ lw     $gp, 0x18($sp)
/* 1A0C */ addiu  $a0, $zero, -0x3
/* 1A10 */ cvt.s.w $f8, $f6
/* 1A14 */ lw     $t9, GOT_func_800155C4($gp)
/* 1A18 */ addiu  $a1, $zero, 0x3
/* 1A1C */ jalr   $t9
/* 1A20 */ swc1   $f8, 0x74($sp)
/* 1A24 */ lw     $gp, 0x18($sp)
/* 1A28 */ mtc1   $v0, $f10
/* 1A2C */ addiu  $a0, $zero, -0x6
/* 1A30 */ lw     $at, GOT_ro($gp)
/* 1A34 */ cvt.s.w $f16, $f10
/* 1A38 */ lw     $t9, GOT_func_800155C4($gp)
/* 1A3C */ lwc1   $f18, %lo(ro_2D4)($at)
/* 1A40 */ addiu  $a1, $zero, 0x6
/* 1A44 */ mul.s  $f4, $f16, $f18
/* 1A48 */ jalr   $t9
/* 1A4C */ swc1   $f4, 0x60($sp)
/* 1A50 */ lw     $gp, 0x18($sp)
/* 1A54 */ mtc1   $v0, $f6
/* 1A58 */ addiu  $a0, $zero, -0x3
/* 1A5C */ lw     $at, GOT_ro($gp)
/* 1A60 */ cvt.s.w $f8, $f6
/* 1A64 */ lw     $t9, GOT_func_800155C4($gp)
/* 1A68 */ lwc1   $f10, %lo(ro_2D8)($at)
/* 1A6C */ addiu  $a1, $zero, 0x3
/* 1A70 */ mul.s  $f16, $f8, $f10
/* 1A74 */ jalr   $t9
/* 1A78 */ swc1   $f16, 0x64($sp)
/* 1A7C */ lw     $gp, 0x18($sp)
/* 1A80 */ mtc1   $v0, $f18
/* 1A84 */ lw     $t4, 0xA4($sp)
/* 1A88 */ lw     $at, GOT_ro($gp)
/* 1A8C */ cvt.s.w $f4, $f18
/* 1A90 */ lui    $t2, 0x8048
/* 1A94 */ lwc1   $f6, %lo(ro_2DC)($at)
/* 1A98 */ lw     $at, GOT_ro($gp)
/* 1A9C */ addiu  $t0, $zero, 0x64
/* 1AA0 */ addiu  $t1, $zero, 0xFF
/* 1AA4 */ mul.s  $f8, $f4, $f6
/* 1AA8 */ lwc1   $f10, %lo(ro_2E0)($at)
/* 1AAC */ addiu  $t3, $zero, 0x10
/* 1AB0 */ ori    $t2, $t2, 0x110
/* 1AB4 */ addiu  $at, $zero, 0x278
/* 1AB8 */ sw     $t0, 0x44($sp)
/* 1ABC */ sb     $t1, 0x9C($sp)
/* 1AC0 */ swc1   $f8, 0x68($sp)
/* 1AC4 */ sb     $t3, 0x9D($sp)
/* 1AC8 */ sw     $t2, 0x80($sp)
/* 1ACC */ bne    $t4, $at, .L1AE4
/* 1AD0 */ swc1   $f10, 0x78($sp)
/* 1AD4 */ lw     $t5, GOT_data($gp)
/* 1AD8 */ lw     $t5, %lo(data_C)($t5)
/* 1ADC */ b      .L3728
/* 1AE0 */ sh     $t5, 0x7E($sp)
.L1AE4:
/* 1AE4 */ lw     $t6, 0xA4($sp)
/* 1AE8 */ lw     $t8, GOT_data($gp)
/* 1AEC */ sll    $t7, $t6, 2
/* 1AF0 */ addiu  $t8, $t8, %lo(data_0)
/* 1AF4 */ addu   $t9, $t7, $t8
/* 1AF8 */ lw     $t0, -0x980($t9)
/* 1AFC */ b      .L3728
/* 1B00 */ sh     $t0, 0x7E($sp)
.L1B04:
/* 1B04 */ lw     $t9, GOT_func_800155C4($gp)
/* 1B08 */ addiu  $a0, $zero, -0x8
/* 1B0C */ addiu  $a1, $zero, 0x8
/* 1B10 */ jalr   $t9
/* 1B14 */ nop
/* 1B18 */ mtc1   $v0, $f16
/* 1B1C */ lw     $gp, 0x18($sp)
/* 1B20 */ or     $a0, $zero, $zero
/* 1B24 */ cvt.s.w $f18, $f16
/* 1B28 */ lw     $t9, GOT_func_800155C4($gp)
/* 1B2C */ addiu  $a1, $zero, 0x50
/* 1B30 */ jalr   $t9
/* 1B34 */ swc1   $f18, 0x6C($sp)
/* 1B38 */ mtc1   $v0, $f4
/* 1B3C */ lw     $gp, 0x18($sp)
/* 1B40 */ addiu  $a0, $zero, -0x8
/* 1B44 */ cvt.s.w $f6, $f4
/* 1B48 */ lw     $t9, GOT_func_800155C4($gp)
/* 1B4C */ addiu  $a1, $zero, 0x8
/* 1B50 */ jalr   $t9
/* 1B54 */ swc1   $f6, 0x70($sp)
/* 1B58 */ mtc1   $v0, $f8
/* 1B5C */ lw     $gp, 0x18($sp)
/* 1B60 */ addiu  $a0, $zero, -0x3
/* 1B64 */ cvt.s.w $f10, $f8
/* 1B68 */ lw     $t9, GOT_func_800155C4($gp)
/* 1B6C */ addiu  $a1, $zero, 0x3
/* 1B70 */ jalr   $t9
/* 1B74 */ swc1   $f10, 0x74($sp)
/* 1B78 */ lw     $gp, 0x18($sp)
/* 1B7C */ mtc1   $v0, $f16
/* 1B80 */ lw     $t5, 0xA4($sp)
/* 1B84 */ lw     $at, GOT_ro($gp)
/* 1B88 */ cvt.s.w $f18, $f16
/* 1B8C */ lui    $t4, 0x48
/* 1B90 */ lwc1   $f4, %lo(ro_2E4)($at)
/* 1B94 */ lw     $at, GOT_ro($gp)
/* 1B98 */ addiu  $t1, $zero, 0x64
/* 1B9C */ addiu  $t3, $zero, 0xFF
/* 1BA0 */ mul.s  $f6, $f18, $f4
/* 1BA4 */ lwc1   $f8, %lo(ro_2E8)($at)
/* 1BA8 */ addiu  $t2, $zero, 0x10
/* 1BAC */ ori    $t4, $t4, 0x110
/* 1BB0 */ addiu  $at, $zero, 0x276
/* 1BB4 */ sw     $t1, 0x44($sp)
/* 1BB8 */ sb     $t3, 0x9C($sp)
/* 1BBC */ swc1   $f6, 0x64($sp)
/* 1BC0 */ sb     $t2, 0x9D($sp)
/* 1BC4 */ sw     $t4, 0x80($sp)
/* 1BC8 */ bne    $t5, $at, .L1BE0
/* 1BCC */ swc1   $f8, 0x78($sp)
/* 1BD0 */ lw     $t6, GOT_data($gp)
/* 1BD4 */ lw     $t6, %lo(data_C)($t6)
/* 1BD8 */ b      .L3728
/* 1BDC */ sh     $t6, 0x7E($sp)
.L1BE0:
/* 1BE0 */ lw     $t7, 0xA4($sp)
/* 1BE4 */ lw     $t9, GOT_data($gp)
/* 1BE8 */ sll    $t8, $t7, 2
/* 1BEC */ addiu  $t9, $t9, %lo(data_0)
/* 1BF0 */ addu   $t0, $t8, $t9
/* 1BF4 */ lw     $t1, -0x98C($t0)
/* 1BF8 */ b      .L3728
/* 1BFC */ sh     $t1, 0x7E($sp)
.L1C00:
/* 1C00 */ lw     $t9, GOT_func_800155C4($gp)
/* 1C04 */ addiu  $a0, $zero, -0x8
/* 1C08 */ addiu  $a1, $zero, 0x8
/* 1C0C */ jalr   $t9
/* 1C10 */ nop
/* 1C14 */ mtc1   $v0, $f10
/* 1C18 */ lw     $gp, 0x18($sp)
/* 1C1C */ or     $a0, $zero, $zero
/* 1C20 */ cvt.s.w $f16, $f10
/* 1C24 */ lw     $t9, GOT_func_800155C4($gp)
/* 1C28 */ addiu  $a1, $zero, 0x50
/* 1C2C */ jalr   $t9
/* 1C30 */ swc1   $f16, 0x6C($sp)
/* 1C34 */ mtc1   $v0, $f18
/* 1C38 */ lw     $gp, 0x18($sp)
/* 1C3C */ addiu  $a0, $zero, -0x8
/* 1C40 */ cvt.s.w $f4, $f18
/* 1C44 */ lw     $t9, GOT_func_800155C4($gp)
/* 1C48 */ addiu  $a1, $zero, 0x8
/* 1C4C */ jalr   $t9
/* 1C50 */ swc1   $f4, 0x70($sp)
/* 1C54 */ mtc1   $v0, $f6
/* 1C58 */ lw     $gp, 0x18($sp)
/* 1C5C */ addiu  $a0, $zero, -0x3
/* 1C60 */ cvt.s.w $f8, $f6
/* 1C64 */ lw     $t9, GOT_func_800155C4($gp)
/* 1C68 */ addiu  $a1, $zero, 0x3
/* 1C6C */ jalr   $t9
/* 1C70 */ swc1   $f8, 0x74($sp)
/* 1C74 */ lw     $gp, 0x18($sp)
/* 1C78 */ mtc1   $v0, $f10
/* 1C7C */ lw     $t6, 0xA4($sp)
/* 1C80 */ lw     $at, GOT_ro($gp)
/* 1C84 */ cvt.s.w $f16, $f10
/* 1C88 */ lui    $t5, 0x48
/* 1C8C */ lwc1   $f18, %lo(ro_2EC)($at)
/* 1C90 */ lw     $at, GOT_ro($gp)
/* 1C94 */ addiu  $t3, $zero, 0x64
/* 1C98 */ addiu  $t2, $zero, 0xFF
/* 1C9C */ mul.s  $f4, $f16, $f18
/* 1CA0 */ lwc1   $f6, %lo(ro_2F0)($at)
/* 1CA4 */ addiu  $t4, $zero, 0x10
/* 1CA8 */ ori    $t5, $t5, 0x100
/* 1CAC */ addiu  $at, $zero, 0x277
/* 1CB0 */ sw     $t3, 0x44($sp)
/* 1CB4 */ sb     $t2, 0x9C($sp)
/* 1CB8 */ swc1   $f4, 0x64($sp)
/* 1CBC */ sb     $t4, 0x9D($sp)
/* 1CC0 */ sw     $t5, 0x80($sp)
/* 1CC4 */ bne    $t6, $at, .L1CDC
/* 1CC8 */ swc1   $f6, 0x78($sp)
/* 1CCC */ lw     $t7, GOT_data($gp)
/* 1CD0 */ lw     $t7, %lo(data_C)($t7)
/* 1CD4 */ b      .L3728
/* 1CD8 */ sh     $t7, 0x7E($sp)
.L1CDC:
/* 1CDC */ lw     $t8, 0xA4($sp)
/* 1CE0 */ lw     $t0, GOT_data($gp)
/* 1CE4 */ sll    $t9, $t8, 2
/* 1CE8 */ addiu  $t0, $t0, %lo(data_0)
/* 1CEC */ addu   $t1, $t9, $t0
/* 1CF0 */ lw     $t3, -0x998($t1)
/* 1CF4 */ b      .L3728
/* 1CF8 */ sh     $t3, 0x7E($sp)
.L1CFC:
/* 1CFC */ lw     $t9, GOT_func_800155C4($gp)
/* 1D00 */ addiu  $a0, $zero, -0x3C
/* 1D04 */ addiu  $a1, $zero, 0x3C
/* 1D08 */ jalr   $t9
/* 1D0C */ nop
/* 1D10 */ mtc1   $v0, $f8
/* 1D14 */ lw     $gp, 0x18($sp)
/* 1D18 */ addiu  $a0, $zero, -0x3C
/* 1D1C */ cvt.s.w $f10, $f8
/* 1D20 */ lw     $t9, GOT_func_800155C4($gp)
/* 1D24 */ addiu  $a1, $zero, 0x3C
/* 1D28 */ jalr   $t9
/* 1D2C */ swc1   $f10, 0x6C($sp)
/* 1D30 */ mtc1   $v0, $f16
/* 1D34 */ lw     $gp, 0x18($sp)
/* 1D38 */ addiu  $a0, $zero, -0x12
/* 1D3C */ cvt.s.w $f18, $f16
/* 1D40 */ lw     $t9, GOT_func_800155C4($gp)
/* 1D44 */ addiu  $a1, $zero, 0x12
/* 1D48 */ jalr   $t9
/* 1D4C */ swc1   $f18, 0x70($sp)
/* 1D50 */ mtc1   $v0, $f4
/* 1D54 */ lw     $gp, 0x18($sp)
/* 1D58 */ addiu  $a0, $zero, 0x28
/* 1D5C */ cvt.s.w $f6, $f4
/* 1D60 */ lw     $t9, GOT_func_800155C4($gp)
/* 1D64 */ addiu  $a1, $zero, 0x50
/* 1D68 */ jalr   $t9
/* 1D6C */ swc1   $f6, 0x74($sp)
/* 1D70 */ lw     $gp, 0x18($sp)
/* 1D74 */ mtc1   $v0, $f8
/* 1D78 */ lui    $t6, 0x200
/* 1D7C */ lw     $at, GOT_ro($gp)
/* 1D80 */ cvt.s.w $f10, $f8
/* 1D84 */ addiu  $t2, $zero, 0xC8
/* 1D88 */ lwc1   $f16, %lo(ro_2F4)($at)
/* 1D8C */ lw     $at, GOT_ro($gp)
/* 1D90 */ addiu  $t4, $zero, 0xFF
/* 1D94 */ addiu  $t5, $zero, 0x10
/* 1D98 */ mul.s  $f18, $f10, $f16
/* 1D9C */ lwc1   $f4, %lo(ro_2F8)($at)
/* 1DA0 */ ori    $t6, $t6, 0x200
/* 1DA4 */ lui    $t7, 0x20
/* 1DA8 */ addiu  $t8, $zero, 0x1FE
/* 1DAC */ sw     $t2, 0x44($sp)
/* 1DB0 */ sb     $t4, 0x9C($sp)
/* 1DB4 */ swc1   $f18, 0x68($sp)
/* 1DB8 */ sb     $t5, 0x9D($sp)
/* 1DBC */ sw     $t6, 0x80($sp)
/* 1DC0 */ sw     $t7, 0x84($sp)
/* 1DC4 */ sh     $t8, 0x7E($sp)
/* 1DC8 */ b      .L3728
/* 1DCC */ swc1   $f4, 0x78($sp)
.L1DD0:
/* 1DD0 */ lw     $at, GOT_ro($gp)
/* 1DD4 */ lui    $t3, 0x200
/* 1DD8 */ addiu  $t9, $zero, 0x55
/* 1DDC */ lwc1   $f6, %lo(ro_2FC)($at)
/* 1DE0 */ addiu  $t0, $zero, 0xFF
/* 1DE4 */ addiu  $t1, $zero, 0x10
/* 1DE8 */ ori    $t3, $t3, 0x200
/* 1DEC */ addiu  $t2, $zero, 0x1FE
/* 1DF0 */ sw     $t9, 0x44($sp)
/* 1DF4 */ sb     $t0, 0x9C($sp)
/* 1DF8 */ sb     $t1, 0x9D($sp)
/* 1DFC */ sw     $t3, 0x80($sp)
/* 1E00 */ sw     $v0, 0x84($sp)
/* 1E04 */ sh     $t2, 0x7E($sp)
/* 1E08 */ b      .L3728
/* 1E0C */ swc1   $f6, 0x78($sp)
.L1E10:
/* 1E10 */ lw     $t9, GOT_func_800155C4($gp)
/* 1E14 */ addiu  $a0, $zero, 0x28
/* 1E18 */ addiu  $a1, $zero, 0x50
/* 1E1C */ jalr   $t9
/* 1E20 */ nop
/* 1E24 */ lw     $gp, 0x18($sp)
/* 1E28 */ mtc1   $v0, $f8
/* 1E2C */ lui    $t7, 0x8
/* 1E30 */ lw     $at, GOT_ro($gp)
/* 1E34 */ cvt.s.w $f10, $f8
/* 1E38 */ addiu  $t4, $zero, 0x7D
/* 1E3C */ lwc1   $f16, %lo(ro_300)($at)
/* 1E40 */ lw     $at, GOT_ro($gp)
/* 1E44 */ addiu  $t5, $zero, 0xFF
/* 1E48 */ addiu  $t6, $zero, 0x10
/* 1E4C */ mul.s  $f18, $f10, $f16
/* 1E50 */ lwc1   $f4, %lo(ro_304)($at)
/* 1E54 */ ori    $t7, $t7, 0x200
/* 1E58 */ addiu  $t8, $zero, 0x125
/* 1E5C */ sw     $t4, 0x44($sp)
/* 1E60 */ sb     $t5, 0x9C($sp)
/* 1E64 */ sb     $t6, 0x9D($sp)
/* 1E68 */ swc1   $f18, 0x64($sp)
/* 1E6C */ sw     $t7, 0x80($sp)
/* 1E70 */ sh     $t8, 0x7E($sp)
/* 1E74 */ b      .L3728
/* 1E78 */ swc1   $f4, 0x78($sp)
.L1E7C:
/* 1E7C */ lw     $t9, GOT_func_800155C4($gp)
/* 1E80 */ or     $a0, $zero, $zero
/* 1E84 */ addiu  $a1, $zero, 0x5
/* 1E88 */ jalr   $t9
/* 1E8C */ nop
/* 1E90 */ lw     $gp, 0x18($sp)
/* 1E94 */ mtc1   $v0, $f6
/* 1E98 */ lui    $t1, 0x810
/* 1E9C */ lw     $at, GOT_ro($gp)
/* 1EA0 */ cvt.s.w $f8, $f6
/* 1EA4 */ addiu  $t9, $zero, 0x46
/* 1EA8 */ lwc1   $f10, %lo(ro_308)($at)
/* 1EAC */ lw     $at, GOT_ro($gp)
/* 1EB0 */ addiu  $t0, $zero, 0xFF
/* 1EB4 */ ori    $t1, $t1, 0x20C
/* 1EB8 */ mul.s  $f16, $f8, $f10
/* 1EBC */ lwc1   $f18, %lo(ro_30C)($at)
/* 1EC0 */ addiu  $t3, $zero, 0x167
/* 1EC4 */ sw     $t9, 0x44($sp)
/* 1EC8 */ sb     $t0, 0x9C($sp)
/* 1ECC */ sw     $t1, 0x80($sp)
/* 1ED0 */ sh     $t3, 0x7E($sp)
/* 1ED4 */ swc1   $f16, 0x70($sp)
/* 1ED8 */ b      .L3728
/* 1EDC */ swc1   $f18, 0x78($sp)
.L1EE0:
/* 1EE0 */ lw     $t9, GOT_func_800155C4($gp)
/* 1EE4 */ or     $a0, $zero, $zero
/* 1EE8 */ addiu  $a1, $zero, 0x5
/* 1EEC */ jalr   $t9
/* 1EF0 */ nop
/* 1EF4 */ lw     $gp, 0x18($sp)
/* 1EF8 */ sll    $t4, $v0, 3
/* 1EFC */ lui    $at, 0x41F0
/* 1F00 */ lw     $t5, GOT_data($gp)
/* 1F04 */ lw     $t9, GOT_func_800155C4($gp)
/* 1F08 */ mtc1   $at, $f6
/* 1F0C */ addiu  $t5, $t5, %lo(data_10)
/* 1F10 */ addu   $v1, $t4, $t5
/* 1F14 */ lwc1   $f4, 0x0($v1)
/* 1F18 */ lwc1   $f8, 0x4($v1)
/* 1F1C */ addiu  $a0, $zero, 0x28
/* 1F20 */ addiu  $a1, $zero, 0x50
/* 1F24 */ swc1   $f6, 0x70($sp)
/* 1F28 */ swc1   $f4, 0x6C($sp)
/* 1F2C */ jalr   $t9
/* 1F30 */ swc1   $f8, 0x74($sp)
/* 1F34 */ lw     $gp, 0x18($sp)
/* 1F38 */ mtc1   $v0, $f10
/* 1F3C */ lui    $t8, 0x810
/* 1F40 */ lw     $at, GOT_ro($gp)
/* 1F44 */ cvt.s.w $f16, $f10
/* 1F48 */ addiu  $t6, $zero, 0x46
/* 1F4C */ lwc1   $f18, %lo(ro_310)($at)
/* 1F50 */ lw     $at, GOT_ro($gp)
/* 1F54 */ addiu  $t7, $zero, 0xFF
/* 1F58 */ ori    $t8, $t8, 0x204
/* 1F5C */ mul.s  $f4, $f16, $f18
/* 1F60 */ lwc1   $f6, %lo(ro_314)($at)
/* 1F64 */ addiu  $t9, $zero, 0x206
/* 1F68 */ sw     $t6, 0x44($sp)
/* 1F6C */ sb     $t7, 0x9C($sp)
/* 1F70 */ sw     $t8, 0x80($sp)
/* 1F74 */ sh     $t9, 0x7E($sp)
/* 1F78 */ swc1   $f4, 0x64($sp)
/* 1F7C */ b      .L3728
/* 1F80 */ swc1   $f6, 0x78($sp)
.L1F84:
/* 1F84 */ lw     $t9, GOT_func_800155C4($gp)
/* 1F88 */ or     $a0, $zero, $zero
/* 1F8C */ addiu  $a1, $zero, 0x5
/* 1F90 */ jalr   $t9
/* 1F94 */ nop
/* 1F98 */ lw     $gp, 0x18($sp)
/* 1F9C */ sll    $t1, $v0, 3
/* 1FA0 */ sw     $v0, 0x38($sp)
/* 1FA4 */ lw     $t3, GOT_data($gp)
/* 1FA8 */ lw     $t9, GOT_func_800155C4($gp)
/* 1FAC */ or     $a0, $zero, $zero
/* 1FB0 */ addiu  $t3, $t3, %lo(data_10)
/* 1FB4 */ addu   $t2, $t1, $t3
/* 1FB8 */ lwc1   $f8, 0x0($t2)
/* 1FBC */ addiu  $a1, $zero, 0x5
/* 1FC0 */ jalr   $t9
/* 1FC4 */ swc1   $f8, 0x6C($sp)
/* 1FC8 */ lw     $gp, 0x18($sp)
/* 1FCC */ mtc1   $v0, $f10
/* 1FD0 */ lw     $t5, 0x38($sp)
/* 1FD4 */ lw     $at, GOT_ro($gp)
/* 1FD8 */ cvt.s.w $f16, $f10
/* 1FDC */ lw     $t7, GOT_data($gp)
/* 1FE0 */ lwc1   $f18, %lo(ro_318)($at)
/* 1FE4 */ sll    $t6, $t5, 3
/* 1FE8 */ addiu  $t7, $t7, %lo(data_10)
/* 1FEC */ lw     $t9, GOT_func_800155C4($gp)
/* 1FF0 */ mul.s  $f4, $f16, $f18
/* 1FF4 */ addu   $t8, $t6, $t7
/* 1FF8 */ or     $a0, $zero, $zero
/* 1FFC */ addiu  $a1, $zero, 0x5
/* 2000 */ swc1   $f4, 0x70($sp)
/* 2004 */ lwc1   $f6, 0x4($t8)
/* 2008 */ jalr   $t9
/* 200C */ swc1   $f6, 0x74($sp)
/* 2010 */ lw     $gp, 0x18($sp)
/* 2014 */ mtc1   $v0, $f8
/* 2018 */ lui    $t1, 0x810
/* 201C */ lw     $at, GOT_ro($gp)
/* 2020 */ cvt.s.w $f10, $f8
/* 2024 */ addiu  $t9, $zero, 0x46
/* 2028 */ lwc1   $f16, %lo(ro_31C)($at)
/* 202C */ lw     $at, GOT_ro($gp)
/* 2030 */ addiu  $t0, $zero, 0xFF
/* 2034 */ ori    $t1, $t1, 0x20C
/* 2038 */ mul.s  $f18, $f10, $f16
/* 203C */ lwc1   $f4, %lo(ro_320)($at)
/* 2040 */ addiu  $t3, $zero, 0x206
/* 2044 */ sw     $t9, 0x44($sp)
/* 2048 */ sb     $t0, 0x9C($sp)
/* 204C */ sw     $t1, 0x80($sp)
/* 2050 */ sh     $t3, 0x7E($sp)
/* 2054 */ swc1   $f18, 0x70($sp)
/* 2058 */ b      .L3728
/* 205C */ swc1   $f4, 0x78($sp)
.L2060:
/* 2060 */ lw     $t9, GOT_func_800155C4($gp)
/* 2064 */ swc1   $f0, 0x70($sp)
/* 2068 */ addiu  $a0, $zero, 0x28
/* 206C */ jalr   $t9
/* 2070 */ addiu  $a1, $zero, 0x50
/* 2074 */ lw     $gp, 0x18($sp)
/* 2078 */ mtc1   $v0, $f6
/* 207C */ lui    $t5, 0x810
/* 2080 */ lw     $at, GOT_ro($gp)
/* 2084 */ cvt.s.w $f8, $f6
/* 2088 */ addiu  $t2, $zero, 0x46
/* 208C */ lwc1   $f10, %lo(ro_324)($at)
/* 2090 */ lw     $at, GOT_ro($gp)
/* 2094 */ addiu  $t4, $zero, 0xFF
/* 2098 */ ori    $t5, $t5, 0x204
/* 209C */ mul.s  $f16, $f8, $f10
/* 20A0 */ lwc1   $f18, %lo(ro_328)($at)
/* 20A4 */ addiu  $t6, $zero, 0x167
/* 20A8 */ sw     $t2, 0x44($sp)
/* 20AC */ sb     $t4, 0x9C($sp)
/* 20B0 */ sw     $t5, 0x80($sp)
/* 20B4 */ sh     $t6, 0x7E($sp)
/* 20B8 */ swc1   $f16, 0x64($sp)
/* 20BC */ b      .L3728
/* 20C0 */ swc1   $f18, 0x78($sp)
.L20C4:
/* 20C4 */ lw     $t9, GOT_func_800155C4($gp)
/* 20C8 */ addiu  $a0, $zero, -0x6
/* 20CC */ addiu  $a1, $zero, 0x2
/* 20D0 */ jalr   $t9
/* 20D4 */ sw     $v1, 0x24($sp)
/* 20D8 */ mtc1   $v0, $f4
/* 20DC */ lw     $gp, 0x18($sp)
/* 20E0 */ addiu  $a0, $zero, -0xA
/* 20E4 */ cvt.s.w $f6, $f4
/* 20E8 */ lw     $t9, GOT_func_800155C4($gp)
/* 20EC */ addiu  $a1, $zero, 0xA
/* 20F0 */ jalr   $t9
/* 20F4 */ swc1   $f6, 0x70($sp)
/* 20F8 */ lw     $gp, 0x18($sp)
/* 20FC */ mtc1   $v0, $f8
/* 2100 */ addiu  $a0, $zero, -0xA
/* 2104 */ lw     $at, GOT_ro($gp)
/* 2108 */ cvt.s.w $f10, $f8
/* 210C */ lw     $t9, GOT_func_800155C4($gp)
/* 2110 */ lwc1   $f16, %lo(ro_32C)($at)
/* 2114 */ addiu  $a1, $zero, 0xA
/* 2118 */ mul.s  $f18, $f10, $f16
/* 211C */ jalr   $t9
/* 2120 */ swc1   $f18, 0x60($sp)
/* 2124 */ lw     $gp, 0x18($sp)
/* 2128 */ mtc1   $v0, $f4
/* 212C */ lw     $v1, 0x24($sp)
/* 2130 */ lw     $at, GOT_ro($gp)
/* 2134 */ cvt.s.w $f6, $f4
/* 2138 */ lui    $t9, 0x8048
/* 213C */ lwc1   $f8, %lo(ro_330)($at)
/* 2140 */ lw     $at, GOT_ro($gp)
/* 2144 */ addiu  $t7, $zero, 0x50
/* 2148 */ addiu  $t8, $zero, 0xFF
/* 214C */ mul.s  $f10, $f6, $f8
/* 2150 */ lwc1   $f16, %lo(ro_334)($at)
/* 2154 */ ori    $t9, $t9, 0x208
/* 2158 */ addiu  $at, $zero, 0x286
/* 215C */ sw     $t7, 0x44($sp)
/* 2160 */ sb     $t8, 0x9C($sp)
/* 2164 */ sw     $t9, 0x80($sp)
/* 2168 */ swc1   $f10, 0x68($sp)
/* 216C */ bne    $v1, $at, .L2180
/* 2170 */ swc1   $f16, 0x78($sp)
/* 2174 */ addiu  $t0, $zero, 0x160
/* 2178 */ b      .L3728
/* 217C */ sh     $t0, 0x7E($sp)
.L2180:
/* 2180 */ addiu  $at, $zero, 0x287
/* 2184 */ bne    $v1, $at, .L2194
/* 2188 */ addiu  $t1, $zero, 0x200
/* 218C */ b      .L3728
/* 2190 */ sh     $t1, 0x7E($sp)
.L2194:
/* 2194 */ addiu  $at, $zero, 0x288
/* 2198 */ bne    $v1, $at, .L3728
/* 219C */ addiu  $t3, $zero, 0xDD
/* 21A0 */ b      .L3728
/* 21A4 */ sh     $t3, 0x7E($sp)
.L21A8:
/* 21A8 */ lw     $t2, 0xA0($sp)
/* 21AC */ lw     $at, GOT_ro($gp)
/* 21B0 */ lui    $t6, 0x8008
/* 21B4 */ lwc1   $f18, 0x8($t2)
/* 21B8 */ lwc1   $f4, %lo(ro_338)($at)
/* 21BC */ addiu  $t4, $zero, 0x28
/* 21C0 */ addiu  $t5, $zero, 0x9B
/* 21C4 */ mul.s  $f6, $f18, $f4
/* 21C8 */ ori    $t6, $t6, 0x208
/* 21CC */ addiu  $t7, $zero, 0x5F
/* 21D0 */ addiu  $t8, $zero, 0x6400
/* 21D4 */ addiu  $t9, $zero, 0x3200
/* 21D8 */ ori    $t0, $zero, 0xA000
/* 21DC */ addiu  $t1, $zero, 0x1F4
/* 21E0 */ addiu  $t3, $zero, 0x3E8
/* 21E4 */ addiu  $t2, $zero, 0x20
/* 21E8 */ swc1   $f6, 0x78($sp)
/* 21EC */ sw     $t4, 0x44($sp)
/* 21F0 */ sb     $t5, 0x9C($sp)
/* 21F4 */ sw     $t6, 0x80($sp)
/* 21F8 */ sh     $t7, 0x7E($sp)
/* 21FC */ sh     $t8, 0x94($sp)
/* 2200 */ sh     $t9, 0x96($sp)
/* 2204 */ sh     $t0, 0x98($sp)
/* 2208 */ sw     $t1, 0x88($sp)
/* 220C */ sw     $zero, 0x8C($sp)
/* 2210 */ sw     $t3, 0x90($sp)
/* 2214 */ b      .L3728
/* 2218 */ sw     $t2, 0x84($sp)
.L221C:
/* 221C */ bnez   $a2, .L2248
/* 2220 */ nop
/* 2224 */ lw     $v0, GOT_bss($gp)
/* 2228 */ addiu  $a2, $v0, %lo(bss_0)
/* 222C */ swc1   $f0, 0xC($a2)
/* 2230 */ swc1   $f0, 0x10($a2)
/* 2234 */ swc1   $f0, 0x14($a2)
/* 2238 */ swc1   $f2, 0x8($a2)
/* 223C */ sh     $zero, 0x0($a2)
/* 2240 */ sh     $zero, 0x2($a2)
/* 2244 */ sh     $zero, 0x4($a2)
.L2248:
/* 2248 */ beqz   $a2, .L2278
/* 224C */ nop
/* 2250 */ lwc1   $f8, 0xC($a2)
/* 2254 */ lui    $at, 0x42C8
/* 2258 */ mtc1   $at, $f16
/* 225C */ swc1   $f8, 0x6C($sp)
/* 2260 */ lwc1   $f10, 0x10($a2)
/* 2264 */ add.s  $f18, $f10, $f16
/* 2268 */ swc1   $f18, 0x70($sp)
/* 226C */ lwc1   $f4, 0x14($a2)
/* 2270 */ b      .L22C8
/* 2274 */ swc1   $f4, 0x74($sp)
.L2278:
/* 2278 */ lw     $t9, GOT_func_800155C4($gp)
/* 227C */ addiu  $a0, $zero, -0x14
/* 2280 */ addiu  $a1, $zero, 0x14
/* 2284 */ jalr   $t9
/* 2288 */ nop
/* 228C */ mtc1   $v0, $f6
/* 2290 */ lw     $gp, 0x18($sp)
/* 2294 */ lui    $at, 0x42C8
/* 2298 */ cvt.s.w $f8, $f6
/* 229C */ lw     $t9, GOT_func_800155C4($gp)
/* 22A0 */ mtc1   $at, $f10
/* 22A4 */ addiu  $a0, $zero, -0x14
/* 22A8 */ addiu  $a1, $zero, 0x14
/* 22AC */ swc1   $f10, 0x70($sp)
/* 22B0 */ jalr   $t9
/* 22B4 */ swc1   $f8, 0x6C($sp)
/* 22B8 */ mtc1   $v0, $f16
/* 22BC */ lw     $gp, 0x18($sp)
/* 22C0 */ cvt.s.w $f18, $f16
/* 22C4 */ swc1   $f18, 0x74($sp)
.L22C8:
/* 22C8 */ lw     $t9, GOT_func_800155C4($gp)
/* 22CC */ addiu  $a0, $zero, -0x14
/* 22D0 */ addiu  $a1, $zero, 0x14
/* 22D4 */ jalr   $t9
/* 22D8 */ nop
/* 22DC */ lw     $gp, 0x18($sp)
/* 22E0 */ mtc1   $v0, $f4
/* 22E4 */ or     $a0, $zero, $zero
/* 22E8 */ lw     $at, GOT_ro($gp)
/* 22EC */ cvt.s.w $f6, $f4
/* 22F0 */ lw     $t9, GOT_func_800155C4($gp)
/* 22F4 */ lwc1   $f8, %lo(ro_33C)($at)
/* 22F8 */ addiu  $a1, $zero, 0x14
/* 22FC */ mul.s  $f10, $f6, $f8
/* 2300 */ jalr   $t9
/* 2304 */ swc1   $f10, 0x60($sp)
/* 2308 */ lw     $gp, 0x18($sp)
/* 230C */ mtc1   $v0, $f16
/* 2310 */ addiu  $a0, $zero, -0x14
/* 2314 */ lw     $at, GOT_ro($gp)
/* 2318 */ cvt.s.w $f18, $f16
/* 231C */ lw     $t9, GOT_func_800155C4($gp)
/* 2320 */ lwc1   $f4, %lo(ro_340)($at)
/* 2324 */ addiu  $a1, $zero, 0x14
/* 2328 */ mul.s  $f6, $f18, $f4
/* 232C */ jalr   $t9
/* 2330 */ swc1   $f6, 0x64($sp)
/* 2334 */ lw     $gp, 0x18($sp)
/* 2338 */ mtc1   $v0, $f8
/* 233C */ or     $a0, $zero, $zero
/* 2340 */ lw     $at, GOT_ro($gp)
/* 2344 */ cvt.s.w $f10, $f8
/* 2348 */ lw     $t9, GOT_func_800155C4($gp)
/* 234C */ lwc1   $f16, %lo(ro_344)($at)
/* 2350 */ addiu  $a1, $zero, 0xA
/* 2354 */ mul.s  $f18, $f10, $f16
/* 2358 */ jalr   $t9
/* 235C */ swc1   $f18, 0x68($sp)
/* 2360 */ lw     $gp, 0x18($sp)
/* 2364 */ mtc1   $v0, $f4
/* 2368 */ addiu  $a0, $zero, 0xBE
/* 236C */ lw     $at, GOT_ro($gp)
/* 2370 */ cvt.s.w $f6, $f4
/* 2374 */ lw     $t9, GOT_func_800155C4($gp)
/* 2378 */ lwc1   $f8, %lo(ro_348)($at)
/* 237C */ lw     $at, GOT_ro($gp)
/* 2380 */ addiu  $a1, $zero, 0xFA
/* 2384 */ mul.s  $f10, $f6, $f8
/* 2388 */ lwc1   $f16, %lo(ro_34C)($at)
/* 238C */ add.s  $f18, $f10, $f16
/* 2390 */ jalr   $t9
/* 2394 */ swc1   $f18, 0x78($sp)
/* 2398 */ lw     $gp, 0x18($sp)
/* 239C */ lui    $t6, 0x8148
/* 23A0 */ addiu  $t4, $zero, 0x9B
/* 23A4 */ lw     $t9, GOT_func_800155C4($gp)
/* 23A8 */ addiu  $t5, $zero, 0x281
/* 23AC */ ori    $t6, $t6, 0x8000
/* 23B0 */ sw     $v0, 0x44($sp)
/* 23B4 */ sb     $t4, 0x9C($sp)
/* 23B8 */ sw     $t5, 0x40($sp)
/* 23BC */ sw     $t6, 0x80($sp)
/* 23C0 */ or     $a0, $zero, $zero
/* 23C4 */ jalr   $t9
/* 23C8 */ addiu  $a1, $zero, 0x2
/* 23CC */ addiu  $t7, $v0, 0x208
/* 23D0 */ sh     $t7, 0x7E($sp)
/* 23D4 */ b      .L3728
/* 23D8 */ lw     $gp, 0x18($sp)
.L23DC:
/* 23DC */ lw     $t9, GOT_func_800155C4($gp)
/* 23E0 */ addiu  $a0, $zero, 0x2
/* 23E4 */ addiu  $a1, $zero, 0x14
/* 23E8 */ jalr   $t9
/* 23EC */ nop
/* 23F0 */ lw     $gp, 0x18($sp)
/* 23F4 */ mtc1   $v0, $f4
/* 23F8 */ or     $a0, $zero, $zero
/* 23FC */ lw     $at, GOT_ro($gp)
/* 2400 */ cvt.s.w $f6, $f4
/* 2404 */ lw     $t9, GOT_func_800155C4($gp)
/* 2408 */ lwc1   $f8, %lo(ro_350)($at)
/* 240C */ lw     $at, GOT_ro($gp)
/* 2410 */ addiu  $a1, $zero, 0x1E
/* 2414 */ mul.s  $f10, $f6, $f8
/* 2418 */ lwc1   $f16, %lo(ro_354)($at)
/* 241C */ swc1   $f16, 0x78($sp)
/* 2420 */ jalr   $t9
/* 2424 */ swc1   $f10, 0x64($sp)
/* 2428 */ lui    $t0, 0x18
/* 242C */ addiu  $t8, $v0, 0xA
/* 2430 */ addiu  $t9, $zero, 0xFF
/* 2434 */ ori    $t0, $t0, 0x200
/* 2438 */ addiu  $t1, $zero, 0x5F
/* 243C */ addiu  $t3, $zero, 0x5000
/* 2440 */ addiu  $t2, $zero, 0x1E00
/* 2444 */ addiu  $a0, $zero, 0x7800
/* 2448 */ addiu  $t4, $zero, 0x5000
/* 244C */ addiu  $t5, $zero, 0x1E00
/* 2450 */ addiu  $t6, $zero, 0x7800
/* 2454 */ addiu  $t7, $zero, 0x20
/* 2458 */ sw     $t8, 0x44($sp)
/* 245C */ lw     $gp, 0x18($sp)
/* 2460 */ sb     $t9, 0x9C($sp)
/* 2464 */ sw     $t0, 0x80($sp)
/* 2468 */ sh     $t1, 0x7E($sp)
/* 246C */ sh     $t3, 0x94($sp)
/* 2470 */ sh     $t2, 0x96($sp)
/* 2474 */ sw     $t4, 0x88($sp)
/* 2478 */ sw     $t5, 0x8C($sp)
/* 247C */ sw     $t6, 0x90($sp)
/* 2480 */ sw     $t7, 0x84($sp)
/* 2484 */ b      .L3728
/* 2488 */ sh     $a0, 0x98($sp)
.L248C:
/* 248C */ bnez   $a2, .L24B8
/* 2490 */ nop
/* 2494 */ lw     $v0, GOT_bss($gp)
/* 2498 */ addiu  $a2, $v0, %lo(bss_0)
/* 249C */ swc1   $f0, 0xC($a2)
/* 24A0 */ swc1   $f0, 0x10($a2)
/* 24A4 */ swc1   $f0, 0x14($a2)
/* 24A8 */ swc1   $f2, 0x8($a2)
/* 24AC */ sh     $zero, 0x0($a2)
/* 24B0 */ sh     $zero, 0x2($a2)
/* 24B4 */ sh     $zero, 0x4($a2)
.L24B8:
/* 24B8 */ beqz   $a2, .L24DC
/* 24BC */ nop
/* 24C0 */ lwc1   $f18, 0xC($a2)
/* 24C4 */ swc1   $f18, 0x6C($sp)
/* 24C8 */ lwc1   $f4, 0x10($a2)
/* 24CC */ swc1   $f4, 0x70($sp)
/* 24D0 */ lwc1   $f6, 0x14($a2)
/* 24D4 */ b      .L2540
/* 24D8 */ swc1   $f6, 0x74($sp)
.L24DC:
/* 24DC */ lw     $t9, GOT_func_800155C4($gp)
/* 24E0 */ addiu  $a0, $zero, -0x5
/* 24E4 */ addiu  $a1, $zero, 0x5
/* 24E8 */ jalr   $t9
/* 24EC */ nop
/* 24F0 */ mtc1   $v0, $f8
/* 24F4 */ lw     $gp, 0x18($sp)
/* 24F8 */ addiu  $a0, $zero, 0x1
/* 24FC */ cvt.s.w $f10, $f8
/* 2500 */ lw     $t9, GOT_func_800155C4($gp)
/* 2504 */ addiu  $a1, $zero, 0xA
/* 2508 */ jalr   $t9
/* 250C */ swc1   $f10, 0x6C($sp)
/* 2510 */ mtc1   $v0, $f16
/* 2514 */ lw     $gp, 0x18($sp)
/* 2518 */ addiu  $a0, $zero, -0x96
/* 251C */ cvt.s.w $f18, $f16
/* 2520 */ lw     $t9, GOT_func_800155C4($gp)
/* 2524 */ addiu  $a1, $zero, 0x96
/* 2528 */ jalr   $t9
/* 252C */ swc1   $f18, 0x70($sp)
/* 2530 */ mtc1   $v0, $f4
/* 2534 */ lw     $gp, 0x18($sp)
/* 2538 */ cvt.s.w $f6, $f4
/* 253C */ swc1   $f6, 0x74($sp)
.L2540:
/* 2540 */ lw     $t9, GOT_func_800155C4($gp)
/* 2544 */ addiu  $a0, $zero, -0x1E
/* 2548 */ addiu  $a1, $zero, 0x1E
/* 254C */ jalr   $t9
/* 2550 */ nop
/* 2554 */ lw     $gp, 0x18($sp)
/* 2558 */ mtc1   $v0, $f8
/* 255C */ addiu  $a0, $zero, 0xA
/* 2560 */ lw     $at, GOT_ro($gp)
/* 2564 */ cvt.s.w $f10, $f8
/* 2568 */ lw     $t9, GOT_func_800155C4($gp)
/* 256C */ lwc1   $f16, %lo(ro_358)($at)
/* 2570 */ addiu  $a1, $zero, 0x14
/* 2574 */ mul.s  $f18, $f10, $f16
/* 2578 */ jalr   $t9
/* 257C */ swc1   $f18, 0x60($sp)
/* 2580 */ lw     $gp, 0x18($sp)
/* 2584 */ mtc1   $v0, $f4
/* 2588 */ addiu  $a0, $zero, 0x4
/* 258C */ lw     $at, GOT_ro($gp)
/* 2590 */ cvt.s.w $f6, $f4
/* 2594 */ lw     $t9, GOT_func_800155C4($gp)
/* 2598 */ lwc1   $f8, %lo(ro_35C)($at)
/* 259C */ addiu  $a1, $zero, 0x4
/* 25A0 */ mul.s  $f10, $f6, $f8
/* 25A4 */ jalr   $t9
/* 25A8 */ swc1   $f10, 0x64($sp)
/* 25AC */ lw     $gp, 0x18($sp)
/* 25B0 */ mtc1   $v0, $f16
/* 25B4 */ or     $a0, $zero, $zero
/* 25B8 */ lw     $at, GOT_ro($gp)
/* 25BC */ cvt.s.w $f18, $f16
/* 25C0 */ lw     $t9, GOT_func_800155C4($gp)
/* 25C4 */ lwc1   $f4, %lo(ro_360)($at)
/* 25C8 */ addiu  $a1, $zero, 0xA
/* 25CC */ mul.s  $f6, $f18, $f4
/* 25D0 */ jalr   $t9
/* 25D4 */ swc1   $f6, 0x68($sp)
/* 25D8 */ lw     $gp, 0x18($sp)
/* 25DC */ mtc1   $v0, $f8
/* 25E0 */ addiu  $a0, $zero, 0xE6
/* 25E4 */ lw     $at, GOT_ro($gp)
/* 25E8 */ cvt.s.w $f10, $f8
/* 25EC */ lw     $t9, GOT_func_800155C4($gp)
/* 25F0 */ lwc1   $f16, %lo(ro_364)($at)
/* 25F4 */ lw     $at, GOT_ro($gp)
/* 25F8 */ addiu  $a1, $zero, 0x118
/* 25FC */ mul.s  $f18, $f10, $f16
/* 2600 */ lwc1   $f4, %lo(ro_368)($at)
/* 2604 */ add.s  $f6, $f18, $f4
/* 2608 */ jalr   $t9
/* 260C */ swc1   $f6, 0x78($sp)
/* 2610 */ lui    $t0, 0x8148
/* 2614 */ addiu  $t8, $zero, 0xFF
/* 2618 */ addiu  $t9, $zero, 0x284
/* 261C */ ori    $t0, $t0, 0x8200
/* 2620 */ addiu  $t1, $zero, 0x8F
/* 2624 */ lw     $gp, 0x18($sp)
/* 2628 */ sw     $v0, 0x44($sp)
/* 262C */ sb     $t8, 0x9C($sp)
/* 2630 */ sw     $t9, 0x40($sp)
/* 2634 */ sw     $t0, 0x80($sp)
/* 2638 */ b      .L3728
/* 263C */ sh     $t1, 0x7E($sp)
.L2640:
/* 2640 */ bnez   $a2, .L266C
/* 2644 */ nop
/* 2648 */ lw     $v0, GOT_bss($gp)
/* 264C */ addiu  $a2, $v0, %lo(bss_0)
/* 2650 */ swc1   $f0, 0xC($a2)
/* 2654 */ swc1   $f0, 0x10($a2)
/* 2658 */ swc1   $f0, 0x14($a2)
/* 265C */ swc1   $f2, 0x8($a2)
/* 2660 */ sh     $zero, 0x0($a2)
/* 2664 */ sh     $zero, 0x2($a2)
/* 2668 */ sh     $zero, 0x4($a2)
.L266C:
/* 266C */ beqz   $a2, .L2690
/* 2670 */ nop
/* 2674 */ lwc1   $f8, 0xC($a2)
/* 2678 */ swc1   $f8, 0x6C($sp)
/* 267C */ lwc1   $f10, 0x10($a2)
/* 2680 */ swc1   $f10, 0x70($sp)
/* 2684 */ lwc1   $f16, 0x14($a2)
/* 2688 */ b      .L26F4
/* 268C */ swc1   $f16, 0x74($sp)
.L2690:
/* 2690 */ lw     $t9, GOT_func_800155C4($gp)
/* 2694 */ addiu  $a0, $zero, -0x5
/* 2698 */ addiu  $a1, $zero, 0x5
/* 269C */ jalr   $t9
/* 26A0 */ nop
/* 26A4 */ mtc1   $v0, $f18
/* 26A8 */ lw     $gp, 0x18($sp)
/* 26AC */ addiu  $a0, $zero, 0x1
/* 26B0 */ cvt.s.w $f4, $f18
/* 26B4 */ lw     $t9, GOT_func_800155C4($gp)
/* 26B8 */ addiu  $a1, $zero, 0xA
/* 26BC */ jalr   $t9
/* 26C0 */ swc1   $f4, 0x6C($sp)
/* 26C4 */ mtc1   $v0, $f6
/* 26C8 */ lw     $gp, 0x18($sp)
/* 26CC */ addiu  $a0, $zero, -0x96
/* 26D0 */ cvt.s.w $f8, $f6
/* 26D4 */ lw     $t9, GOT_func_800155C4($gp)
/* 26D8 */ addiu  $a1, $zero, 0x96
/* 26DC */ jalr   $t9
/* 26E0 */ swc1   $f8, 0x70($sp)
/* 26E4 */ mtc1   $v0, $f10
/* 26E8 */ lw     $gp, 0x18($sp)
/* 26EC */ cvt.s.w $f16, $f10
/* 26F0 */ swc1   $f16, 0x74($sp)
.L26F4:
/* 26F4 */ lw     $t9, GOT_func_800155C4($gp)
/* 26F8 */ addiu  $a0, $zero, 0xA
/* 26FC */ addiu  $a1, $zero, 0x14
/* 2700 */ jalr   $t9
/* 2704 */ nop
/* 2708 */ lw     $gp, 0x18($sp)
/* 270C */ mtc1   $v0, $f18
/* 2710 */ or     $a0, $zero, $zero
/* 2714 */ lw     $at, GOT_ro($gp)
/* 2718 */ cvt.s.w $f4, $f18
/* 271C */ lw     $t9, GOT_func_800155C4($gp)
/* 2720 */ lwc1   $f6, %lo(ro_36C)($at)
/* 2724 */ addiu  $a1, $zero, 0xA
/* 2728 */ mul.s  $f8, $f4, $f6
/* 272C */ jalr   $t9
/* 2730 */ swc1   $f8, 0x64($sp)
/* 2734 */ lw     $gp, 0x18($sp)
/* 2738 */ mtc1   $v0, $f10
/* 273C */ addiu  $a0, $zero, 0xE6
/* 2740 */ lw     $at, GOT_ro($gp)
/* 2744 */ cvt.s.w $f16, $f10
/* 2748 */ lw     $t9, GOT_func_800155C4($gp)
/* 274C */ lwc1   $f18, %lo(ro_370)($at)
/* 2750 */ lw     $at, GOT_ro($gp)
/* 2754 */ addiu  $a1, $zero, 0x118
/* 2758 */ mul.s  $f4, $f16, $f18
/* 275C */ lwc1   $f6, %lo(ro_374)($at)
/* 2760 */ add.s  $f8, $f4, $f6
/* 2764 */ jalr   $t9
/* 2768 */ swc1   $f8, 0x78($sp)
/* 276C */ lui    $t2, 0x8048
/* 2770 */ addiu  $t3, $zero, 0x9B
/* 2774 */ ori    $t2, $t2, 0x200
/* 2778 */ addiu  $t4, $zero, 0x47
/* 277C */ lw     $gp, 0x18($sp)
/* 2780 */ sw     $v0, 0x44($sp)
/* 2784 */ sb     $t3, 0x9C($sp)
/* 2788 */ sw     $t2, 0x80($sp)
/* 278C */ b      .L3728
/* 2790 */ sh     $t4, 0x7E($sp)
.L2794:
/* 2794 */ lw     $t9, GOT_func_800155C4($gp)
/* 2798 */ addiu  $a0, $zero, 0x2
/* 279C */ addiu  $a1, $zero, 0x14
/* 27A0 */ jalr   $t9
/* 27A4 */ nop
/* 27A8 */ lw     $gp, 0x18($sp)
/* 27AC */ mtc1   $v0, $f10
/* 27B0 */ lui    $t7, 0x18
/* 27B4 */ lw     $at, GOT_ro($gp)
/* 27B8 */ cvt.s.w $f16, $f10
/* 27BC */ addiu  $t5, $zero, 0x1E
/* 27C0 */ lwc1   $f18, %lo(ro_378)($at)
/* 27C4 */ lw     $at, GOT_ro($gp)
/* 27C8 */ addiu  $t6, $zero, 0x9B
/* 27CC */ ori    $t7, $t7, 0x200
/* 27D0 */ mul.s  $f4, $f16, $f18
/* 27D4 */ lwc1   $f6, %lo(ro_37C)($at)
/* 27D8 */ addiu  $t8, $zero, 0x5F
/* 27DC */ ori    $t9, $zero, 0xFF00
/* 27E0 */ ori    $t0, $zero, 0xFF00
/* 27E4 */ ori    $a0, $zero, 0x9B00
/* 27E8 */ ori    $t1, $zero, 0x9600
/* 27EC */ addiu  $t3, $zero, 0x1400
/* 27F0 */ addiu  $t2, $zero, 0x1400
/* 27F4 */ addiu  $t4, $zero, 0x20
/* 27F8 */ swc1   $f4, 0x64($sp)
/* 27FC */ sw     $t5, 0x44($sp)
/* 2800 */ sb     $t6, 0x9C($sp)
/* 2804 */ sw     $t7, 0x80($sp)
/* 2808 */ sh     $t8, 0x7E($sp)
/* 280C */ sh     $t9, 0x94($sp)
/* 2810 */ sh     $t0, 0x96($sp)
/* 2814 */ sw     $t1, 0x88($sp)
/* 2818 */ sw     $t3, 0x8C($sp)
/* 281C */ sw     $t2, 0x90($sp)
/* 2820 */ sw     $t4, 0x84($sp)
/* 2824 */ sh     $a0, 0x98($sp)
/* 2828 */ b      .L3728
/* 282C */ swc1   $f6, 0x78($sp)
.L2830:
/* 2830 */ bnez   $a2, .L285C
/* 2834 */ nop
/* 2838 */ lw     $v0, GOT_bss($gp)
/* 283C */ addiu  $a2, $v0, %lo(bss_0)
/* 2840 */ swc1   $f0, 0xC($a2)
/* 2844 */ swc1   $f0, 0x10($a2)
/* 2848 */ swc1   $f0, 0x14($a2)
/* 284C */ swc1   $f2, 0x8($a2)
/* 2850 */ sh     $zero, 0x0($a2)
/* 2854 */ sh     $zero, 0x2($a2)
/* 2858 */ sh     $zero, 0x4($a2)
.L285C:
/* 285C */ beqz   $a2, .L2880
/* 2860 */ nop
/* 2864 */ lwc1   $f8, 0xC($a2)
/* 2868 */ swc1   $f8, 0x6C($sp)
/* 286C */ lwc1   $f10, 0x10($a2)
/* 2870 */ swc1   $f10, 0x70($sp)
/* 2874 */ lwc1   $f16, 0x14($a2)
/* 2878 */ b      .L28E4
/* 287C */ swc1   $f16, 0x74($sp)
.L2880:
/* 2880 */ lw     $t9, GOT_func_800155C4($gp)
/* 2884 */ addiu  $a0, $zero, -0x5
/* 2888 */ addiu  $a1, $zero, 0x5
/* 288C */ jalr   $t9
/* 2890 */ nop
/* 2894 */ mtc1   $v0, $f18
/* 2898 */ lw     $gp, 0x18($sp)
/* 289C */ addiu  $a0, $zero, 0x1
/* 28A0 */ cvt.s.w $f4, $f18
/* 28A4 */ lw     $t9, GOT_func_800155C4($gp)
/* 28A8 */ addiu  $a1, $zero, 0xA
/* 28AC */ jalr   $t9
/* 28B0 */ swc1   $f4, 0x6C($sp)
/* 28B4 */ mtc1   $v0, $f6
/* 28B8 */ lw     $gp, 0x18($sp)
/* 28BC */ addiu  $a0, $zero, -0x96
/* 28C0 */ cvt.s.w $f8, $f6
/* 28C4 */ lw     $t9, GOT_func_800155C4($gp)
/* 28C8 */ addiu  $a1, $zero, 0x96
/* 28CC */ jalr   $t9
/* 28D0 */ swc1   $f8, 0x70($sp)
/* 28D4 */ mtc1   $v0, $f10
/* 28D8 */ lw     $gp, 0x18($sp)
/* 28DC */ cvt.s.w $f16, $f10
/* 28E0 */ swc1   $f16, 0x74($sp)
.L28E4:
/* 28E4 */ lw     $t9, GOT_func_800155C4($gp)
/* 28E8 */ addiu  $a0, $zero, 0x2
/* 28EC */ addiu  $a1, $zero, 0x4
/* 28F0 */ jalr   $t9
/* 28F4 */ nop
/* 28F8 */ lw     $gp, 0x18($sp)
/* 28FC */ mtc1   $v0, $f18
/* 2900 */ addiu  $a0, $zero, 0x2
/* 2904 */ lw     $at, GOT_ro($gp)
/* 2908 */ cvt.s.w $f4, $f18
/* 290C */ lw     $t9, GOT_func_800155C4($gp)
/* 2910 */ lwc1   $f6, %lo(ro_380)($at)
/* 2914 */ addiu  $a1, $zero, 0x4
/* 2918 */ mul.s  $f8, $f4, $f6
/* 291C */ jalr   $t9
/* 2920 */ swc1   $f8, 0x64($sp)
/* 2924 */ lw     $gp, 0x18($sp)
/* 2928 */ mtc1   $v0, $f10
/* 292C */ or     $a0, $zero, $zero
/* 2930 */ lw     $at, GOT_ro($gp)
/* 2934 */ cvt.s.w $f16, $f10
/* 2938 */ lw     $t9, GOT_func_800155C4($gp)
/* 293C */ lwc1   $f18, %lo(ro_384)($at)
/* 2940 */ addiu  $a1, $zero, 0xA
/* 2944 */ mul.s  $f4, $f16, $f18
/* 2948 */ jalr   $t9
/* 294C */ swc1   $f4, 0x68($sp)
/* 2950 */ lw     $gp, 0x18($sp)
/* 2954 */ mtc1   $v0, $f6
/* 2958 */ or     $a0, $zero, $zero
/* 295C */ lw     $at, GOT_ro($gp)
/* 2960 */ cvt.s.w $f8, $f6
/* 2964 */ lw     $t9, GOT_func_800155C4($gp)
/* 2968 */ lwc1   $f10, %lo(ro_388)($at)
/* 296C */ lw     $at, GOT_ro($gp)
/* 2970 */ addiu  $a1, $zero, 0x32
/* 2974 */ mul.s  $f16, $f8, $f10
/* 2978 */ lwc1   $f18, %lo(ro_38C)($at)
/* 297C */ add.s  $f4, $f16, $f18
/* 2980 */ jalr   $t9
/* 2984 */ swc1   $f4, 0x78($sp)
/* 2988 */ lui    $t7, 0x18
/* 298C */ addiu  $t5, $v0, 0x32
/* 2990 */ addiu  $t6, $zero, 0x9B
/* 2994 */ ori    $t7, $t7, 0x200
/* 2998 */ addiu  $t8, $zero, 0x8F
/* 299C */ sw     $t5, 0x44($sp)
/* 29A0 */ lw     $gp, 0x18($sp)
/* 29A4 */ sb     $t6, 0x9C($sp)
/* 29A8 */ sw     $t7, 0x80($sp)
/* 29AC */ b      .L3728
/* 29B0 */ sh     $t8, 0x7E($sp)
.L29B4:
/* 29B4 */ lw     $t9, GOT_func_800155C4($gp)
/* 29B8 */ addiu  $a0, $zero, -0x14
/* 29BC */ addiu  $a1, $zero, 0x14
/* 29C0 */ jalr   $t9
/* 29C4 */ nop
/* 29C8 */ lw     $gp, 0x18($sp)
/* 29CC */ mtc1   $v0, $f6
/* 29D0 */ addiu  $a0, $zero, -0x14
/* 29D4 */ lw     $at, GOT_ro($gp)
/* 29D8 */ cvt.s.w $f8, $f6
/* 29DC */ lw     $t9, GOT_func_800155C4($gp)
/* 29E0 */ lwc1   $f10, %lo(ro_390)($at)
/* 29E4 */ addiu  $a1, $zero, 0x14
/* 29E8 */ mul.s  $f16, $f8, $f10
/* 29EC */ jalr   $t9
/* 29F0 */ swc1   $f16, 0x60($sp)
/* 29F4 */ lw     $gp, 0x18($sp)
/* 29F8 */ mtc1   $v0, $f18
/* 29FC */ addiu  $a0, $zero, -0x14
/* 2A00 */ lw     $at, GOT_ro($gp)
/* 2A04 */ cvt.s.w $f4, $f18
/* 2A08 */ lw     $t9, GOT_func_800155C4($gp)
/* 2A0C */ lwc1   $f6, %lo(ro_394)($at)
/* 2A10 */ addiu  $a1, $zero, 0x14
/* 2A14 */ mul.s  $f8, $f4, $f6
/* 2A18 */ jalr   $t9
/* 2A1C */ swc1   $f8, 0x64($sp)
/* 2A20 */ lw     $gp, 0x18($sp)
/* 2A24 */ mtc1   $v0, $f10
/* 2A28 */ addiu  $a0, $zero, 0x50
/* 2A2C */ lw     $at, GOT_ro($gp)
/* 2A30 */ cvt.s.w $f16, $f10
/* 2A34 */ lw     $t9, GOT_func_800155C4($gp)
/* 2A38 */ lwc1   $f18, %lo(ro_398)($at)
/* 2A3C */ lw     $at, GOT_ro($gp)
/* 2A40 */ addiu  $a1, $zero, 0x82
/* 2A44 */ mul.s  $f4, $f16, $f18
/* 2A48 */ lwc1   $f6, %lo(ro_39C)($at)
/* 2A4C */ swc1   $f6, 0x78($sp)
/* 2A50 */ jalr   $t9
/* 2A54 */ swc1   $f4, 0x68($sp)
/* 2A58 */ lui    $t0, 0x18
/* 2A5C */ addiu  $t9, $zero, 0x9B
/* 2A60 */ ori    $t0, $t0, 0x200
/* 2A64 */ addiu  $t1, $zero, 0x7B
/* 2A68 */ lw     $gp, 0x18($sp)
/* 2A6C */ sw     $v0, 0x44($sp)
/* 2A70 */ sb     $t9, 0x9C($sp)
/* 2A74 */ sw     $t0, 0x80($sp)
/* 2A78 */ b      .L3728
/* 2A7C */ sh     $t1, 0x7E($sp)
.L2A80:
/* 2A80 */ bnez   $a2, .L2AAC
/* 2A84 */ nop
/* 2A88 */ lw     $v0, GOT_bss($gp)
/* 2A8C */ addiu  $a2, $v0, %lo(bss_0)
/* 2A90 */ swc1   $f0, 0xC($a2)
/* 2A94 */ swc1   $f0, 0x10($a2)
/* 2A98 */ swc1   $f0, 0x14($a2)
/* 2A9C */ swc1   $f2, 0x8($a2)
/* 2AA0 */ sh     $zero, 0x0($a2)
/* 2AA4 */ sh     $zero, 0x2($a2)
/* 2AA8 */ sh     $zero, 0x4($a2)
.L2AAC:
/* 2AAC */ lw     $t9, GOT_func_800155C4($gp)
/* 2AB0 */ addiu  $a0, $zero, -0xF
/* 2AB4 */ addiu  $a1, $zero, 0xF
/* 2AB8 */ jalr   $t9
/* 2ABC */ sw     $a2, 0xA8($sp)
/* 2AC0 */ lw     $gp, 0x18($sp)
/* 2AC4 */ mtc1   $v0, $f8
/* 2AC8 */ lw     $a2, 0xA8($sp)
/* 2ACC */ lw     $at, GOT_ro($gp)
/* 2AD0 */ cvt.s.w $f10, $f8
/* 2AD4 */ lw     $t3, 0xA0($sp)
/* 2AD8 */ lwc1   $f16, %lo(ro_3A0)($at)
/* 2ADC */ lwc1   $f4, 0xC($a2)
/* 2AE0 */ lwc1   $f6, 0xC($t3)
/* 2AE4 */ lw     $t9, GOT_func_800155C4($gp)
/* 2AE8 */ mul.s  $f18, $f10, $f16
/* 2AEC */ sub.s  $f8, $f4, $f6
/* 2AF0 */ addiu  $a0, $zero, -0xF
/* 2AF4 */ addiu  $a1, $zero, 0xF
/* 2AF8 */ add.s  $f10, $f18, $f8
/* 2AFC */ jalr   $t9
/* 2B00 */ swc1   $f10, 0x6C($sp)
/* 2B04 */ lw     $gp, 0x18($sp)
/* 2B08 */ mtc1   $v0, $f16
/* 2B0C */ lw     $a2, 0xA8($sp)
/* 2B10 */ lw     $at, GOT_ro($gp)
/* 2B14 */ cvt.s.w $f4, $f16
/* 2B18 */ lw     $t2, 0xA0($sp)
/* 2B1C */ lwc1   $f6, %lo(ro_3A4)($at)
/* 2B20 */ lwc1   $f8, 0x14($a2)
/* 2B24 */ lwc1   $f10, 0x14($t2)
/* 2B28 */ lw     $t9, GOT_func_800155C4($gp)
/* 2B2C */ mul.s  $f18, $f4, $f6
/* 2B30 */ sub.s  $f16, $f8, $f10
/* 2B34 */ lui    $at, 0x4000
/* 2B38 */ mtc1   $at, $f6
/* 2B3C */ addiu  $a0, $zero, 0xF
/* 2B40 */ addiu  $a1, $zero, 0x23
/* 2B44 */ swc1   $f6, 0x70($sp)
/* 2B48 */ add.s  $f4, $f18, $f16
/* 2B4C */ jalr   $t9
/* 2B50 */ swc1   $f4, 0x74($sp)
/* 2B54 */ lw     $gp, 0x18($sp)
/* 2B58 */ mtc1   $v0, $f8
/* 2B5C */ addiu  $a0, $zero, 0x6
/* 2B60 */ lw     $at, GOT_ro($gp)
/* 2B64 */ cvt.s.w $f10, $f8
/* 2B68 */ lw     $t9, GOT_func_800155C4($gp)
/* 2B6C */ lwc1   $f18, %lo(ro_3A8)($at)
/* 2B70 */ addiu  $a1, $zero, 0xA
/* 2B74 */ mul.s  $f16, $f10, $f18
/* 2B78 */ jalr   $t9
/* 2B7C */ swc1   $f16, 0x64($sp)
/* 2B80 */ lw     $gp, 0x18($sp)
/* 2B84 */ mtc1   $v0, $f4
/* 2B88 */ lui    $t6, 0x8018
/* 2B8C */ lw     $at, GOT_ro($gp)
/* 2B90 */ cvt.s.w $f6, $f4
/* 2B94 */ addiu  $t4, $zero, 0x32
/* 2B98 */ lwc1   $f8, %lo(ro_3AC)($at)
/* 2B9C */ addiu  $t5, $zero, 0x9B
/* 2BA0 */ ori    $t6, $t6, 0x100
/* 2BA4 */ addiu  $t7, $zero, 0x5F
/* 2BA8 */ mul.s  $f10, $f6, $f8
/* 2BAC */ ori    $t8, $zero, 0xFFFF
/* 2BB0 */ ori    $t9, $zero, 0xFFFF
/* 2BB4 */ ori    $a0, $zero, 0xFFFF
/* 2BB8 */ addiu  $t0, $zero, 0x3E8
/* 2BBC */ addiu  $t1, $zero, 0x20
/* 2BC0 */ sw     $t4, 0x44($sp)
/* 2BC4 */ swc1   $f10, 0x78($sp)
/* 2BC8 */ sb     $t5, 0x9C($sp)
/* 2BCC */ sw     $t6, 0x80($sp)
/* 2BD0 */ sh     $t7, 0x7E($sp)
/* 2BD4 */ sh     $t8, 0x94($sp)
/* 2BD8 */ sh     $t9, 0x96($sp)
/* 2BDC */ sw     $zero, 0x88($sp)
/* 2BE0 */ sw     $zero, 0x8C($sp)
/* 2BE4 */ sw     $t0, 0x90($sp)
/* 2BE8 */ sw     $t1, 0x84($sp)
/* 2BEC */ b      .L3728
/* 2BF0 */ sh     $a0, 0x98($sp)
.L2BF4:
/* 2BF4 */ lw     $t9, GOT_func_800155C4($gp)
/* 2BF8 */ addiu  $a0, $zero, -0x14
/* 2BFC */ addiu  $a1, $zero, 0x14
/* 2C00 */ jalr   $t9
/* 2C04 */ nop
/* 2C08 */ lw     $gp, 0x18($sp)
/* 2C0C */ mtc1   $v0, $f18
/* 2C10 */ addiu  $a0, $zero, -0xA
/* 2C14 */ lw     $at, GOT_ro($gp)
/* 2C18 */ cvt.s.w $f16, $f18
/* 2C1C */ lw     $t9, GOT_func_800155C4($gp)
/* 2C20 */ lwc1   $f4, %lo(ro_3B0)($at)
/* 2C24 */ addiu  $a1, $zero, 0xA
/* 2C28 */ mul.s  $f6, $f16, $f4
/* 2C2C */ jalr   $t9
/* 2C30 */ swc1   $f6, 0x6C($sp)
/* 2C34 */ lw     $gp, 0x18($sp)
/* 2C38 */ mtc1   $v0, $f8
/* 2C3C */ addiu  $a0, $zero, 0xA
/* 2C40 */ lw     $at, GOT_ro($gp)
/* 2C44 */ cvt.s.w $f10, $f8
/* 2C48 */ lw     $t9, GOT_func_800155C4($gp)
/* 2C4C */ lwc1   $f18, %lo(ro_3B4)($at)
/* 2C50 */ addiu  $a1, $zero, 0x14
/* 2C54 */ mul.s  $f16, $f10, $f18
/* 2C58 */ jalr   $t9
/* 2C5C */ swc1   $f16, 0x70($sp)
/* 2C60 */ lw     $gp, 0x18($sp)
/* 2C64 */ mtc1   $v0, $f4
/* 2C68 */ addiu  $a0, $zero, -0x14
/* 2C6C */ lw     $at, GOT_ro($gp)
/* 2C70 */ cvt.s.w $f6, $f4
/* 2C74 */ lw     $t9, GOT_func_800155C4($gp)
/* 2C78 */ lwc1   $f8, %lo(ro_3B8)($at)
/* 2C7C */ addiu  $a1, $zero, 0x14
/* 2C80 */ mul.s  $f10, $f6, $f8
/* 2C84 */ jalr   $t9
/* 2C88 */ swc1   $f10, 0x68($sp)
/* 2C8C */ lw     $gp, 0x18($sp)
/* 2C90 */ mtc1   $v0, $f18
/* 2C94 */ addiu  $a0, $zero, 0xA
/* 2C98 */ lw     $at, GOT_ro($gp)
/* 2C9C */ cvt.s.w $f16, $f18
/* 2CA0 */ lw     $t9, GOT_func_800155C4($gp)
/* 2CA4 */ lwc1   $f4, %lo(ro_3BC)($at)
/* 2CA8 */ addiu  $a1, $zero, 0x14
/* 2CAC */ mul.s  $f6, $f16, $f4
/* 2CB0 */ jalr   $t9
/* 2CB4 */ swc1   $f6, 0x60($sp)
/* 2CB8 */ lw     $gp, 0x18($sp)
/* 2CBC */ mtc1   $v0, $f8
/* 2CC0 */ addiu  $a0, $zero, 0x28
/* 2CC4 */ lw     $at, GOT_ro($gp)
/* 2CC8 */ cvt.s.w $f10, $f8
/* 2CCC */ lw     $t9, GOT_func_800155C4($gp)
/* 2CD0 */ lwc1   $f18, %lo(ro_3C0)($at)
/* 2CD4 */ lw     $at, GOT_ro($gp)
/* 2CD8 */ addiu  $a1, $zero, 0x50
/* 2CDC */ mul.s  $f16, $f10, $f18
/* 2CE0 */ lwc1   $f4, %lo(ro_3C4)($at)
/* 2CE4 */ swc1   $f4, 0x78($sp)
/* 2CE8 */ jalr   $t9
/* 2CEC */ swc1   $f16, 0x64($sp)
/* 2CF0 */ lui    $t4, 0x200
/* 2CF4 */ addiu  $t3, $zero, 0xFF
/* 2CF8 */ addiu  $t2, $zero, 0x25B
/* 2CFC */ ori    $t4, $t4, 0x104
/* 2D00 */ addiu  $t5, $zero, 0x400
/* 2D04 */ addiu  $t6, $zero, 0x7B
/* 2D08 */ lw     $gp, 0x18($sp)
/* 2D0C */ sw     $v0, 0x44($sp)
/* 2D10 */ sb     $t3, 0x9C($sp)
/* 2D14 */ sw     $t2, 0x40($sp)
/* 2D18 */ sw     $t4, 0x80($sp)
/* 2D1C */ sw     $t5, 0x84($sp)
/* 2D20 */ b      .L3728
/* 2D24 */ sh     $t6, 0x7E($sp)
.L2D28:
/* 2D28 */ lw     $t9, GOT_func_800155C4($gp)
/* 2D2C */ addiu  $a0, $zero, -0x28
/* 2D30 */ addiu  $a1, $zero, 0x28
/* 2D34 */ jalr   $t9
/* 2D38 */ nop
/* 2D3C */ lw     $gp, 0x18($sp)
/* 2D40 */ mtc1   $v0, $f6
/* 2D44 */ addiu  $a0, $zero, -0x28
/* 2D48 */ lw     $at, GOT_ro($gp)
/* 2D4C */ cvt.s.w $f8, $f6
/* 2D50 */ lw     $t9, GOT_func_800155C4($gp)
/* 2D54 */ lwc1   $f10, %lo(ro_3C8)($at)
/* 2D58 */ addiu  $a1, $zero, 0x28
/* 2D5C */ mul.s  $f18, $f8, $f10
/* 2D60 */ jalr   $t9
/* 2D64 */ swc1   $f18, 0x6C($sp)
/* 2D68 */ lw     $gp, 0x18($sp)
/* 2D6C */ mtc1   $v0, $f16
/* 2D70 */ addiu  $a0, $zero, 0x28
/* 2D74 */ lw     $at, GOT_ro($gp)
/* 2D78 */ cvt.s.w $f4, $f16
/* 2D7C */ lw     $t9, GOT_func_800155C4($gp)
/* 2D80 */ lwc1   $f6, %lo(ro_3CC)($at)
/* 2D84 */ addiu  $a1, $zero, 0x3C
/* 2D88 */ mul.s  $f8, $f4, $f6
/* 2D8C */ jalr   $t9
/* 2D90 */ swc1   $f8, 0x74($sp)
/* 2D94 */ lw     $gp, 0x18($sp)
/* 2D98 */ mtc1   $v0, $f10
/* 2D9C */ addiu  $a0, $zero, 0xA
/* 2DA0 */ lw     $at, GOT_ro($gp)
/* 2DA4 */ cvt.s.w $f18, $f10
/* 2DA8 */ lw     $t9, GOT_func_800155C4($gp)
/* 2DAC */ lwc1   $f16, %lo(ro_3D0)($at)
/* 2DB0 */ lw     $at, GOT_ro($gp)
/* 2DB4 */ addiu  $a1, $zero, 0x14
/* 2DB8 */ mul.s  $f4, $f18, $f16
/* 2DBC */ lwc1   $f6, %lo(ro_3D4)($at)
/* 2DC0 */ add.s  $f8, $f4, $f6
/* 2DC4 */ jalr   $t9
/* 2DC8 */ swc1   $f8, 0x64($sp)
/* 2DCC */ lw     $gp, 0x18($sp)
/* 2DD0 */ mtc1   $v0, $f10
/* 2DD4 */ addiu  $a0, $zero, 0x14
/* 2DD8 */ lw     $at, GOT_ro($gp)
/* 2DDC */ cvt.s.w $f18, $f10
/* 2DE0 */ lw     $t9, GOT_func_800155C4($gp)
/* 2DE4 */ lwc1   $f16, %lo(ro_3D8)($at)
/* 2DE8 */ addiu  $a1, $zero, 0x8C
/* 2DEC */ mul.s  $f4, $f18, $f16
/* 2DF0 */ jalr   $t9
/* 2DF4 */ swc1   $f4, 0x78($sp)
/* 2DF8 */ lui    $t7, 0x8040
/* 2DFC */ ori    $t7, $t7, 0x209
/* 2E00 */ addiu  $t8, $zero, 0x23B
/* 2E04 */ lw     $gp, 0x18($sp)
/* 2E08 */ sw     $v0, 0x44($sp)
/* 2E0C */ sw     $t7, 0x80($sp)
/* 2E10 */ sb     $zero, 0x9D($sp)
/* 2E14 */ b      .L3728
/* 2E18 */ sh     $t8, 0x7E($sp)
.L2E1C:
/* 2E1C */ lui    $at, 0xC220
/* 2E20 */ mtc1   $at, $f6
/* 2E24 */ lw     $at, GOT_ro($gp)
/* 2E28 */ addiu  $t9, $zero, 0x55
/* 2E2C */ sb     $t9, 0x9C($sp)
/* 2E30 */ lw     $t9, GOT_func_800155C4($gp)
/* 2E34 */ lwc1   $f8, %lo(ro_3DC)($at)
/* 2E38 */ swc1   $f0, 0x6C($sp)
/* 2E3C */ swc1   $f0, 0x70($sp)
/* 2E40 */ addiu  $a0, $zero, 0x32
/* 2E44 */ addiu  $a1, $zero, 0x40
/* 2E48 */ swc1   $f6, 0x74($sp)
/* 2E4C */ jalr   $t9
/* 2E50 */ swc1   $f8, 0x78($sp)
/* 2E54 */ addiu  $t0, $zero, 0x200
/* 2E58 */ addiu  $t1, $zero, 0x5C
/* 2E5C */ lw     $gp, 0x18($sp)
/* 2E60 */ sw     $v0, 0x44($sp)
/* 2E64 */ sw     $t0, 0x80($sp)
/* 2E68 */ b      .L3728
/* 2E6C */ sh     $t1, 0x7E($sp)
.L2E70:
/* 2E70 */ lw     $t9, GOT_func_800155C4($gp)
/* 2E74 */ or     $a0, $zero, $zero
/* 2E78 */ addiu  $a1, $zero, 0x12C
/* 2E7C */ jalr   $t9
/* 2E80 */ nop
/* 2E84 */ lw     $gp, 0x18($sp)
/* 2E88 */ mtc1   $v0, $f10
/* 2E8C */ lui    $t4, 0x810
/* 2E90 */ lw     $at, GOT_ro($gp)
/* 2E94 */ cvt.s.w $f18, $f10
/* 2E98 */ addiu  $t3, $zero, 0x14
/* 2E9C */ lwc1   $f16, %lo(ro_3E0)($at)
/* 2EA0 */ lw     $at, GOT_ro($gp)
/* 2EA4 */ addiu  $t2, $zero, 0xFF
/* 2EA8 */ ori    $t4, $t4, 0x200
/* 2EAC */ mul.s  $f4, $f18, $f16
/* 2EB0 */ lwc1   $f6, %lo(ro_3E4)($at)
/* 2EB4 */ addiu  $t5, $zero, 0x159
/* 2EB8 */ sw     $t3, 0x44($sp)
/* 2EBC */ sb     $t2, 0x9C($sp)
/* 2EC0 */ sw     $t4, 0x80($sp)
/* 2EC4 */ sh     $t5, 0x7E($sp)
/* 2EC8 */ swc1   $f4, 0x70($sp)
/* 2ECC */ b      .L3728
/* 2ED0 */ swc1   $f6, 0x78($sp)
.L2ED4:
/* 2ED4 */ lw     $t9, GOT_func_800155C4($gp)
/* 2ED8 */ addiu  $a0, $zero, -0x32
/* 2EDC */ addiu  $a1, $zero, 0x32
/* 2EE0 */ jalr   $t9
/* 2EE4 */ nop
/* 2EE8 */ lw     $gp, 0x18($sp)
/* 2EEC */ mtc1   $v0, $f8
/* 2EF0 */ or     $a0, $zero, $zero
/* 2EF4 */ lw     $at, GOT_ro($gp)
/* 2EF8 */ cvt.s.w $f10, $f8
/* 2EFC */ lw     $t9, GOT_func_800155C4($gp)
/* 2F00 */ lwc1   $f18, %lo(ro_3E8)($at)
/* 2F04 */ addiu  $a1, $zero, 0xC8
/* 2F08 */ mul.s  $f16, $f10, $f18
/* 2F0C */ jalr   $t9
/* 2F10 */ swc1   $f16, 0x6C($sp)
/* 2F14 */ lw     $gp, 0x18($sp)
/* 2F18 */ mtc1   $v0, $f4
/* 2F1C */ addiu  $a0, $zero, -0x32
/* 2F20 */ lw     $at, GOT_ro($gp)
/* 2F24 */ cvt.s.w $f6, $f4
/* 2F28 */ lw     $t9, GOT_func_800155C4($gp)
/* 2F2C */ lwc1   $f8, %lo(ro_3EC)($at)
/* 2F30 */ addiu  $a1, $zero, 0x32
/* 2F34 */ mul.s  $f10, $f6, $f8
/* 2F38 */ jalr   $t9
/* 2F3C */ swc1   $f10, 0x70($sp)
/* 2F40 */ lw     $gp, 0x18($sp)
/* 2F44 */ mtc1   $v0, $f18
/* 2F48 */ addiu  $a0, $zero, -0x64
/* 2F4C */ lw     $at, GOT_ro($gp)
/* 2F50 */ cvt.s.w $f16, $f18
/* 2F54 */ lw     $t9, GOT_func_800155C4($gp)
/* 2F58 */ lwc1   $f4, %lo(ro_3F0)($at)
/* 2F5C */ addiu  $a1, $zero, 0x64
/* 2F60 */ mul.s  $f6, $f16, $f4
/* 2F64 */ jalr   $t9
/* 2F68 */ swc1   $f6, 0x74($sp)
/* 2F6C */ lw     $gp, 0x18($sp)
/* 2F70 */ mtc1   $v0, $f8
/* 2F74 */ addiu  $a0, $zero, -0x64
/* 2F78 */ lw     $at, GOT_ro($gp)
/* 2F7C */ cvt.s.w $f10, $f8
/* 2F80 */ lw     $t9, GOT_func_800155C4($gp)
/* 2F84 */ lwc1   $f18, %lo(ro_3F4)($at)
/* 2F88 */ addiu  $a1, $zero, 0x64
/* 2F8C */ mul.s  $f16, $f10, $f18
/* 2F90 */ jalr   $t9
/* 2F94 */ swc1   $f16, 0x60($sp)
/* 2F98 */ lw     $gp, 0x18($sp)
/* 2F9C */ mtc1   $v0, $f4
/* 2FA0 */ addiu  $a0, $zero, 0x32
/* 2FA4 */ lw     $at, GOT_ro($gp)
/* 2FA8 */ cvt.s.w $f6, $f4
/* 2FAC */ lw     $t9, GOT_func_800155C4($gp)
/* 2FB0 */ lwc1   $f8, %lo(ro_3F8)($at)
/* 2FB4 */ addiu  $a1, $zero, 0x64
/* 2FB8 */ mul.s  $f10, $f6, $f8
/* 2FBC */ jalr   $t9
/* 2FC0 */ swc1   $f10, 0x68($sp)
/* 2FC4 */ lw     $gp, 0x18($sp)
/* 2FC8 */ mtc1   $v0, $f18
/* 2FCC */ or     $a0, $zero, $zero
/* 2FD0 */ lw     $at, GOT_ro($gp)
/* 2FD4 */ cvt.s.w $f16, $f18
/* 2FD8 */ lw     $t9, GOT_func_800155C4($gp)
/* 2FDC */ lwc1   $f4, %lo(ro_3FC)($at)
/* 2FE0 */ addiu  $a1, $zero, 0x1E
/* 2FE4 */ mul.s  $f6, $f16, $f4
/* 2FE8 */ jalr   $t9
/* 2FEC */ swc1   $f6, 0x78($sp)
/* 2FF0 */ lui    $t8, 0x8
/* 2FF4 */ addiu  $t6, $v0, 0x64
/* 2FF8 */ addiu  $t7, $zero, 0xFF
/* 2FFC */ ori    $t8, $t8, 0x8108
/* 3000 */ addiu  $t9, $zero, 0x159
/* 3004 */ sw     $t6, 0x44($sp)
/* 3008 */ lw     $gp, 0x18($sp)
/* 300C */ sb     $t7, 0x9C($sp)
/* 3010 */ sw     $t8, 0x80($sp)
/* 3014 */ b      .L3728
/* 3018 */ sh     $t9, 0x7E($sp)
.L301C:
/* 301C */ lw     $t9, GOT_func_800155C4($gp)
/* 3020 */ addiu  $a0, $zero, 0x5A
/* 3024 */ addiu  $a1, $zero, 0x64
/* 3028 */ jalr   $t9
/* 302C */ nop
/* 3030 */ lw     $gp, 0x18($sp)
/* 3034 */ mtc1   $v0, $f8
/* 3038 */ or     $a0, $zero, $zero
/* 303C */ lw     $at, GOT_ro($gp)
/* 3040 */ cvt.s.w $f10, $f8
/* 3044 */ lw     $t9, GOT_func_800155C4($gp)
/* 3048 */ lwc1   $f18, %lo(ro_400)($at)
/* 304C */ addiu  $a1, $zero, 0x14
/* 3050 */ mul.s  $f16, $f10, $f18
/* 3054 */ jalr   $t9
/* 3058 */ swc1   $f16, 0x78($sp)
/* 305C */ lui    $t3, 0x50
/* 3060 */ addiu  $t0, $v0, 0xA
/* 3064 */ addiu  $t1, $zero, 0x7D
/* 3068 */ ori    $t3, $t3, 0x200
/* 306C */ addiu  $t2, $zero, 0x159
/* 3070 */ sw     $t0, 0x44($sp)
/* 3074 */ lw     $gp, 0x18($sp)
/* 3078 */ sb     $t1, 0x9C($sp)
/* 307C */ sw     $t3, 0x80($sp)
/* 3080 */ b      .L3728
/* 3084 */ sh     $t2, 0x7E($sp)
.L3088:
/* 3088 */ lw     $t9, GOT_func_800155C4($gp)
/* 308C */ addiu  $a0, $zero, -0x3E8
/* 3090 */ addiu  $a1, $zero, 0x3E8
/* 3094 */ jalr   $t9
/* 3098 */ nop
/* 309C */ lw     $gp, 0x18($sp)
/* 30A0 */ mtc1   $v0, $f4
/* 30A4 */ addiu  $a0, $zero, 0x12C
/* 30A8 */ lw     $at, GOT_ro($gp)
/* 30AC */ cvt.s.w $f6, $f4
/* 30B0 */ lw     $t9, GOT_func_800155C4($gp)
/* 30B4 */ lwc1   $f8, %lo(ro_404)($at)
/* 30B8 */ addiu  $a1, $zero, 0x708
/* 30BC */ mul.s  $f10, $f6, $f8
/* 30C0 */ jalr   $t9
/* 30C4 */ swc1   $f10, 0x6C($sp)
/* 30C8 */ lw     $gp, 0x18($sp)
/* 30CC */ mtc1   $v0, $f18
/* 30D0 */ addiu  $a0, $zero, -0x3E8
/* 30D4 */ lw     $at, GOT_ro($gp)
/* 30D8 */ cvt.s.w $f16, $f18
/* 30DC */ lw     $t9, GOT_func_800155C4($gp)
/* 30E0 */ lwc1   $f4, %lo(ro_408)($at)
/* 30E4 */ addiu  $a1, $zero, 0x3E8
/* 30E8 */ mul.s  $f6, $f16, $f4
/* 30EC */ jalr   $t9
/* 30F0 */ swc1   $f6, 0x70($sp)
/* 30F4 */ lw     $gp, 0x18($sp)
/* 30F8 */ mtc1   $v0, $f8
/* 30FC */ addiu  $a0, $zero, -0x28
/* 3100 */ lw     $at, GOT_ro($gp)
/* 3104 */ cvt.s.w $f10, $f8
/* 3108 */ lw     $t9, GOT_func_800155C4($gp)
/* 310C */ lwc1   $f18, %lo(ro_40C)($at)
/* 3110 */ addiu  $a1, $zero, 0x28
/* 3114 */ mul.s  $f16, $f10, $f18
/* 3118 */ jalr   $t9
/* 311C */ swc1   $f16, 0x74($sp)
/* 3120 */ lw     $gp, 0x18($sp)
/* 3124 */ mtc1   $v0, $f4
/* 3128 */ addiu  $a0, $zero, -0x28
/* 312C */ lw     $at, GOT_ro($gp)
/* 3130 */ cvt.s.w $f6, $f4
/* 3134 */ lw     $t9, GOT_func_800155C4($gp)
/* 3138 */ lwc1   $f8, %lo(ro_410)($at)
/* 313C */ lw     $at, GOT_data($gp)
/* 3140 */ addiu  $a1, $zero, 0x28
/* 3144 */ mul.s  $f10, $f6, $f8
/* 3148 */ lwc1   $f18, %lo(data_48)($at)
/* 314C */ mul.s  $f16, $f10, $f18
/* 3150 */ jalr   $t9
/* 3154 */ swc1   $f16, 0x60($sp)
/* 3158 */ lw     $gp, 0x18($sp)
/* 315C */ mtc1   $v0, $f4
/* 3160 */ lui    $t6, 0x30
/* 3164 */ lw     $at, GOT_ro($gp)
/* 3168 */ cvt.s.w $f6, $f4
/* 316C */ lui    $t7, 0x200
/* 3170 */ lwc1   $f8, %lo(ro_414)($at)
/* 3174 */ lw     $at, GOT_data($gp)
/* 3178 */ addiu  $t4, $zero, 0x118
/* 317C */ addiu  $t5, $zero, 0xFF
/* 3180 */ mul.s  $f10, $f6, $f8
/* 3184 */ lwc1   $f18, %lo(data_48)($at)
/* 3188 */ lw     $at, GOT_ro($gp)
/* 318C */ ori    $t6, $t6, 0x20
/* 3190 */ neg.s  $f16, $f18
/* 3194 */ lwc1   $f6, %lo(ro_418)($at)
/* 3198 */ ori    $t7, $t7, 0x8000
/* 319C */ mul.s  $f4, $f10, $f16
/* 31A0 */ ori    $t8, $zero, 0xFFFF
/* 31A4 */ ori    $t9, $zero, 0xFFFF
/* 31A8 */ ori    $a0, $zero, 0xFFFF
/* 31AC */ addiu  $t0, $zero, 0x63BF
/* 31B0 */ addiu  $t1, $zero, 0x9E7
/* 31B4 */ addiu  $t3, $zero, 0x3E8
/* 31B8 */ addiu  $t2, $zero, 0x23B
/* 31BC */ swc1   $f4, 0x68($sp)
/* 31C0 */ sw     $t4, 0x44($sp)
/* 31C4 */ sb     $t5, 0x9C($sp)
/* 31C8 */ sw     $t6, 0x84($sp)
/* 31CC */ sw     $t7, 0x80($sp)
/* 31D0 */ sh     $t8, 0x94($sp)
/* 31D4 */ sh     $t9, 0x96($sp)
/* 31D8 */ sw     $t0, 0x88($sp)
/* 31DC */ sw     $t1, 0x8C($sp)
/* 31E0 */ sw     $t3, 0x90($sp)
/* 31E4 */ sh     $t2, 0x7E($sp)
/* 31E8 */ sh     $a0, 0x98($sp)
/* 31EC */ b      .L3728
/* 31F0 */ swc1   $f6, 0x78($sp)
.L31F4:
/* 31F4 */ lw     $t9, GOT_func_800155C4($gp)
/* 31F8 */ addiu  $a0, $zero, -0x190
/* 31FC */ addiu  $a1, $zero, 0x190
/* 3200 */ jalr   $t9
/* 3204 */ nop
/* 3208 */ lw     $gp, 0x18($sp)
/* 320C */ mtc1   $v0, $f8
/* 3210 */ or     $a0, $zero, $zero
/* 3214 */ lw     $at, GOT_ro($gp)
/* 3218 */ cvt.s.w $f18, $f8
/* 321C */ lw     $t9, GOT_func_800155C4($gp)
/* 3220 */ lwc1   $f10, %lo(ro_41C)($at)
/* 3224 */ addiu  $a1, $zero, 0x64
/* 3228 */ mul.s  $f16, $f18, $f10
/* 322C */ jalr   $t9
/* 3230 */ swc1   $f16, 0x6C($sp)
/* 3234 */ mtc1   $v0, $f4
/* 3238 */ lw     $gp, 0x18($sp)
/* 323C */ addiu  $a0, $zero, -0x190
/* 3240 */ cvt.s.w $f6, $f4
/* 3244 */ lw     $t9, GOT_func_800155C4($gp)
/* 3248 */ addiu  $a1, $zero, 0x190
/* 324C */ jalr   $t9
/* 3250 */ swc1   $f6, 0x70($sp)
/* 3254 */ lw     $gp, 0x18($sp)
/* 3258 */ mtc1   $v0, $f8
/* 325C */ addiu  $a0, $zero, -0x28
/* 3260 */ lw     $at, GOT_ro($gp)
/* 3264 */ cvt.s.w $f18, $f8
/* 3268 */ lw     $t9, GOT_func_800155C4($gp)
/* 326C */ lwc1   $f10, %lo(ro_420)($at)
/* 3270 */ addiu  $a1, $zero, 0x28
/* 3274 */ mul.s  $f16, $f18, $f10
/* 3278 */ jalr   $t9
/* 327C */ swc1   $f16, 0x74($sp)
/* 3280 */ lw     $gp, 0x18($sp)
/* 3284 */ mtc1   $v0, $f4
/* 3288 */ addiu  $a0, $zero, 0x64
/* 328C */ lw     $at, GOT_ro($gp)
/* 3290 */ cvt.s.w $f6, $f4
/* 3294 */ lw     $t9, GOT_func_800155C4($gp)
/* 3298 */ lwc1   $f8, %lo(ro_424)($at)
/* 329C */ addiu  $a1, $zero, 0xC8
/* 32A0 */ mul.s  $f18, $f6, $f8
/* 32A4 */ jalr   $t9
/* 32A8 */ swc1   $f18, 0x60($sp)
/* 32AC */ lw     $gp, 0x18($sp)
/* 32B0 */ mtc1   $v0, $f10
/* 32B4 */ addiu  $a0, $zero, -0x28
/* 32B8 */ lw     $at, GOT_ro($gp)
/* 32BC */ cvt.s.w $f16, $f10
/* 32C0 */ lw     $t9, GOT_func_800155C4($gp)
/* 32C4 */ lwc1   $f4, %lo(ro_428)($at)
/* 32C8 */ addiu  $a1, $zero, 0x28
/* 32CC */ mul.s  $f6, $f16, $f4
/* 32D0 */ jalr   $t9
/* 32D4 */ swc1   $f6, 0x64($sp)
/* 32D8 */ lw     $gp, 0x18($sp)
/* 32DC */ mtc1   $v0, $f8
/* 32E0 */ addiu  $a0, $zero, 0x5
/* 32E4 */ lw     $at, GOT_ro($gp)
/* 32E8 */ cvt.s.w $f18, $f8
/* 32EC */ lw     $t9, GOT_func_800155C4($gp)
/* 32F0 */ lwc1   $f10, %lo(ro_42C)($at)
/* 32F4 */ addiu  $a1, $zero, 0x19
/* 32F8 */ mul.s  $f16, $f18, $f10
/* 32FC */ jalr   $t9
/* 3300 */ swc1   $f16, 0x68($sp)
/* 3304 */ lw     $gp, 0x18($sp)
/* 3308 */ mtc1   $v0, $f4
/* 330C */ addiu  $t4, $zero, 0x168
/* 3310 */ lw     $at, GOT_ro($gp)
/* 3314 */ cvt.s.w $f6, $f4
/* 3318 */ lw     $t9, GOT_func_800155C4($gp)
/* 331C */ lwc1   $f8, %lo(ro_430)($at)
/* 3320 */ addiu  $t5, $zero, 0xFF
/* 3324 */ sw     $t4, 0x44($sp)
/* 3328 */ sb     $t5, 0x9C($sp)
/* 332C */ mul.s  $f18, $f6, $f8
/* 3330 */ or     $a0, $zero, $zero
/* 3334 */ ori    $a1, $zero, 0xFFFF
/* 3338 */ jalr   $t9
/* 333C */ swc1   $f18, 0x78($sp)
/* 3340 */ lw     $gp, 0x18($sp)
/* 3344 */ sh     $v0, 0x48($sp)
/* 3348 */ or     $a0, $zero, $zero
/* 334C */ lw     $t9, GOT_func_800155C4($gp)
/* 3350 */ ori    $a1, $zero, 0xFFFF
/* 3354 */ jalr   $t9
/* 3358 */ nop
/* 335C */ lw     $gp, 0x18($sp)
/* 3360 */ sh     $v0, 0x4A($sp)
/* 3364 */ or     $a0, $zero, $zero
/* 3368 */ lw     $t9, GOT_func_800155C4($gp)
/* 336C */ ori    $a1, $zero, 0xFFFF
/* 3370 */ jalr   $t9
/* 3374 */ nop
/* 3378 */ lw     $gp, 0x18($sp)
/* 337C */ sh     $v0, 0x48($sp)
/* 3380 */ addiu  $a0, $zero, 0xE6
/* 3384 */ lw     $t9, GOT_func_800155C4($gp)
/* 3388 */ addiu  $a1, $zero, 0x320
/* 338C */ jalr   $t9
/* 3390 */ nop
/* 3394 */ mtc1   $v0, $f10
/* 3398 */ lw     $gp, 0x18($sp)
/* 339C */ addiu  $a0, $zero, 0xE6
/* 33A0 */ cvt.s.w $f16, $f10
/* 33A4 */ lw     $t9, GOT_func_800155C4($gp)
/* 33A8 */ addiu  $a1, $zero, 0x320
/* 33AC */ jalr   $t9
/* 33B0 */ swc1   $f16, 0x54($sp)
/* 33B4 */ mtc1   $v0, $f4
/* 33B8 */ lw     $gp, 0x18($sp)
/* 33BC */ addiu  $a0, $zero, 0xE6
/* 33C0 */ cvt.s.w $f6, $f4
/* 33C4 */ lw     $t9, GOT_func_800155C4($gp)
/* 33C8 */ addiu  $a1, $zero, 0x320
/* 33CC */ jalr   $t9
/* 33D0 */ swc1   $f6, 0x58($sp)
/* 33D4 */ mtc1   $v0, $f8
/* 33D8 */ lw     $gp, 0x18($sp)
/* 33DC */ lui    $t7, 0x8600
/* 33E0 */ cvt.s.w $f18, $f8
/* 33E4 */ lw     $t9, GOT_func_800155C4($gp)
/* 33E8 */ addiu  $t6, $zero, 0x20
/* 33EC */ ori    $t7, $t7, 0x8
/* 33F0 */ sw     $t6, 0x84($sp)
/* 33F4 */ sw     $t7, 0x80($sp)
/* 33F8 */ swc1   $f18, 0x5C($sp)
/* 33FC */ or     $a0, $zero, $zero
/* 3400 */ jalr   $t9
/* 3404 */ ori    $a1, $zero, 0x9C40
/* 3408 */ lw     $gp, 0x18($sp)
/* 340C */ addiu  $t8, $v0, 0x63BF
/* 3410 */ sh     $t8, 0x94($sp)
/* 3414 */ lw     $t9, GOT_func_800155C4($gp)
/* 3418 */ or     $a0, $zero, $zero
/* 341C */ ori    $a1, $zero, 0x9C40
/* 3420 */ jalr   $t9
/* 3424 */ nop
/* 3428 */ lw     $gp, 0x18($sp)
/* 342C */ addiu  $t9, $v0, 0x3CAF
/* 3430 */ sh     $t9, 0x96($sp)
/* 3434 */ lw     $t9, GOT_func_800155C4($gp)
/* 3438 */ or     $a0, $zero, $zero
/* 343C */ addiu  $a1, $zero, 0x2710
/* 3440 */ jalr   $t9
/* 3444 */ nop
/* 3448 */ lw     $t2, 0xA4($sp)
/* 344C */ lhu    $t1, 0x94($sp)
/* 3450 */ lhu    $t3, 0x96($sp)
/* 3454 */ addiu  $a0, $v0, 0x159F
/* 3458 */ andi   $t0, $a0, 0xFFFF
/* 345C */ addiu  $t4, $t2, 0x113
/* 3460 */ lw     $gp, 0x18($sp)
/* 3464 */ sw     $t0, 0x90($sp)
/* 3468 */ sh     $t4, 0x7E($sp)
/* 346C */ sh     $t0, 0x98($sp)
/* 3470 */ sw     $t1, 0x88($sp)
/* 3474 */ b      .L3728
/* 3478 */ sw     $t3, 0x8C($sp)
.L347C:
/* 347C */ lw     $t9, GOT_func_800155C4($gp)
/* 3480 */ addiu  $a0, $zero, -0x190
/* 3484 */ addiu  $a1, $zero, 0x190
/* 3488 */ jalr   $t9
/* 348C */ nop
/* 3490 */ lw     $gp, 0x18($sp)
/* 3494 */ mtc1   $v0, $f10
/* 3498 */ addiu  $a0, $zero, -0x190
/* 349C */ lw     $at, GOT_ro($gp)
/* 34A0 */ cvt.s.w $f16, $f10
/* 34A4 */ lw     $t9, GOT_func_800155C4($gp)
/* 34A8 */ lwc1   $f4, %lo(ro_434)($at)
/* 34AC */ lui    $at, 0x3F00
/* 34B0 */ mtc1   $at, $f8
/* 34B4 */ addiu  $a1, $zero, 0x190
/* 34B8 */ mul.s  $f6, $f16, $f4
/* 34BC */ swc1   $f8, 0x70($sp)
/* 34C0 */ jalr   $t9
/* 34C4 */ swc1   $f6, 0x6C($sp)
/* 34C8 */ lw     $gp, 0x18($sp)
/* 34CC */ mtc1   $v0, $f18
/* 34D0 */ addiu  $a0, $zero, -0x28
/* 34D4 */ lw     $at, GOT_ro($gp)
/* 34D8 */ cvt.s.w $f10, $f18
/* 34DC */ lw     $t9, GOT_func_800155C4($gp)
/* 34E0 */ lwc1   $f16, %lo(ro_438)($at)
/* 34E4 */ addiu  $a1, $zero, 0x28
/* 34E8 */ mul.s  $f4, $f10, $f16
/* 34EC */ jalr   $t9
/* 34F0 */ swc1   $f4, 0x74($sp)
/* 34F4 */ lw     $gp, 0x18($sp)
/* 34F8 */ mtc1   $v0, $f6
/* 34FC */ addiu  $a0, $zero, 0x64
/* 3500 */ lw     $at, GOT_ro($gp)
/* 3504 */ cvt.s.w $f8, $f6
/* 3508 */ lw     $t9, GOT_func_800155C4($gp)
/* 350C */ lwc1   $f18, %lo(ro_43C)($at)
/* 3510 */ addiu  $a1, $zero, 0xC8
/* 3514 */ mul.s  $f10, $f8, $f18
/* 3518 */ jalr   $t9
/* 351C */ swc1   $f10, 0x60($sp)
/* 3520 */ lw     $gp, 0x18($sp)
/* 3524 */ mtc1   $v0, $f16
/* 3528 */ addiu  $a0, $zero, -0x28
/* 352C */ lw     $at, GOT_ro($gp)
/* 3530 */ cvt.s.w $f4, $f16
/* 3534 */ lw     $t9, GOT_func_800155C4($gp)
/* 3538 */ lwc1   $f6, %lo(ro_440)($at)
/* 353C */ addiu  $a1, $zero, 0x28
/* 3540 */ mul.s  $f8, $f4, $f6
/* 3544 */ jalr   $t9
/* 3548 */ swc1   $f8, 0x64($sp)
/* 354C */ lw     $gp, 0x18($sp)
/* 3550 */ mtc1   $v0, $f18
/* 3554 */ addiu  $a0, $zero, 0x5
/* 3558 */ lw     $at, GOT_ro($gp)
/* 355C */ cvt.s.w $f10, $f18
/* 3560 */ lw     $t9, GOT_func_800155C4($gp)
/* 3564 */ lwc1   $f16, %lo(ro_444)($at)
/* 3568 */ addiu  $a1, $zero, 0x19
/* 356C */ mul.s  $f4, $f10, $f16
/* 3570 */ jalr   $t9
/* 3574 */ swc1   $f4, 0x68($sp)
/* 3578 */ lw     $gp, 0x18($sp)
/* 357C */ mtc1   $v0, $f6
/* 3580 */ addiu  $t5, $zero, 0x7D0
/* 3584 */ lw     $at, GOT_ro($gp)
/* 3588 */ cvt.s.w $f8, $f6
/* 358C */ lw     $t9, GOT_func_800155C4($gp)
/* 3590 */ lwc1   $f18, %lo(ro_448)($at)
/* 3594 */ addiu  $t6, $zero, 0x9B
/* 3598 */ sw     $t5, 0x44($sp)
/* 359C */ sb     $t6, 0x9C($sp)
/* 35A0 */ mul.s  $f10, $f8, $f18
/* 35A4 */ or     $a0, $zero, $zero
/* 35A8 */ ori    $a1, $zero, 0xFFFF
/* 35AC */ jalr   $t9
/* 35B0 */ swc1   $f10, 0x78($sp)
/* 35B4 */ lw     $gp, 0x18($sp)
/* 35B8 */ sh     $v0, 0x48($sp)
/* 35BC */ or     $a0, $zero, $zero
/* 35C0 */ lw     $t9, GOT_func_800155C4($gp)
/* 35C4 */ ori    $a1, $zero, 0xFFFF
/* 35C8 */ jalr   $t9
/* 35CC */ nop
/* 35D0 */ lw     $gp, 0x18($sp)
/* 35D4 */ sh     $v0, 0x4A($sp)
/* 35D8 */ or     $a0, $zero, $zero
/* 35DC */ lw     $t9, GOT_func_800155C4($gp)
/* 35E0 */ ori    $a1, $zero, 0xFFFF
/* 35E4 */ jalr   $t9
/* 35E8 */ nop
/* 35EC */ lw     $gp, 0x18($sp)
/* 35F0 */ sh     $v0, 0x48($sp)
/* 35F4 */ addiu  $a0, $zero, 0xE6
/* 35F8 */ lw     $t9, GOT_func_800155C4($gp)
/* 35FC */ addiu  $a1, $zero, 0x320
/* 3600 */ jalr   $t9
/* 3604 */ nop
/* 3608 */ mtc1   $v0, $f16
/* 360C */ lw     $gp, 0x18($sp)
/* 3610 */ addiu  $a0, $zero, 0xE6
/* 3614 */ cvt.s.w $f4, $f16
/* 3618 */ lw     $t9, GOT_func_800155C4($gp)
/* 361C */ addiu  $a1, $zero, 0x320
/* 3620 */ jalr   $t9
/* 3624 */ swc1   $f4, 0x54($sp)
/* 3628 */ mtc1   $v0, $f6
/* 362C */ lw     $gp, 0x18($sp)
/* 3630 */ addiu  $a0, $zero, 0xE6
/* 3634 */ cvt.s.w $f8, $f6
/* 3638 */ lw     $t9, GOT_func_800155C4($gp)
/* 363C */ addiu  $a1, $zero, 0x320
/* 3640 */ jalr   $t9
/* 3644 */ swc1   $f8, 0x58($sp)
/* 3648 */ lw     $a1, 0xA4($sp)
/* 364C */ mtc1   $v0, $f18
/* 3650 */ lw     $gp, 0x18($sp)
/* 3654 */ sll    $t9, $a1, 2
/* 3658 */ addu   $t9, $t9, $a1
/* 365C */ sll    $t9, $t9, 3
/* 3660 */ subu   $t9, $t9, $a1
/* 3664 */ sll    $t9, $t9, 4
/* 3668 */ lui    $at, 0xFF9B
/* 366C */ addu   $t9, $t9, $a1
/* 3670 */ cvt.s.w $f10, $f18
/* 3674 */ sll    $t9, $t9, 4
/* 3678 */ ori    $at, $at, 0x98E0
/* 367C */ addu   $a1, $t9, $at
/* 3680 */ lw     $t9, GOT_func_800155C4($gp)
/* 3684 */ lui    $t7, 0x3100
/* 3688 */ lui    $t8, 0x8E00
/* 368C */ ori    $t7, $t7, 0x20
/* 3690 */ ori    $t8, $t8, 0x108
/* 3694 */ swc1   $f10, 0x5C($sp)
/* 3698 */ sw     $t7, 0x84($sp)
/* 369C */ sw     $t8, 0x80($sp)
/* 36A0 */ sw     $a1, 0x24($sp)
/* 36A4 */ jalr   $t9
/* 36A8 */ or     $a0, $zero, $zero
/* 36AC */ lw     $gp, 0x18($sp)
/* 36B0 */ addiu  $t0, $v0, 0x63BF
/* 36B4 */ sh     $t0, 0x94($sp)
/* 36B8 */ lw     $t9, GOT_func_800155C4($gp)
/* 36BC */ lw     $a1, 0x24($sp)
/* 36C0 */ or     $a0, $zero, $zero
/* 36C4 */ jalr   $t9
/* 36C8 */ nop
/* 36CC */ lw     $gp, 0x18($sp)
/* 36D0 */ addiu  $t1, $v0, 0x3CAF
/* 36D4 */ sh     $t1, 0x96($sp)
/* 36D8 */ lw     $t9, GOT_func_800155C4($gp)
/* 36DC */ or     $a0, $zero, $zero
/* 36E0 */ addiu  $a1, $zero, 0x2710
/* 36E4 */ jalr   $t9
/* 36E8 */ nop
/* 36EC */ lw     $t5, 0xA4($sp)
/* 36F0 */ lhu    $t2, 0x94($sp)
/* 36F4 */ lhu    $t4, 0x96($sp)
/* 36F8 */ addiu  $a0, $v0, 0x159F
/* 36FC */ andi   $t3, $a0, 0xFFFF
/* 3700 */ addiu  $t6, $t5, 0x10F
/* 3704 */ lw     $gp, 0x18($sp)
/* 3708 */ sw     $t3, 0x90($sp)
/* 370C */ sh     $t6, 0x7E($sp)
/* 3710 */ sh     $t3, 0x98($sp)
/* 3714 */ sw     $t2, 0x88($sp)
/* 3718 */ b      .L3728
/* 371C */ sw     $t4, 0x8C($sp)
.L3720:
/* 3720 */ b      .L37F0
/* 3724 */ addiu  $v0, $zero, -0x1
.L3728:
/* 3728 */ lw     $t7, 0x80($sp)
/* 372C */ lw     $t8, 0xAC($sp)
/* 3730 */ or     $t9, $t7, $t8
/* 3734 */ andi   $v0, $t9, 0x1
/* 3738 */ beqz   $v0, .L3754
/* 373C */ sw     $t9, 0x80($sp)
/* 3740 */ andi   $t0, $t9, 0x2
/* 3744 */ beqz   $t0, .L3754
/* 3748 */ xori   $t1, $t9, 0x2
/* 374C */ sw     $t1, 0x80($sp)
/* 3750 */ andi   $v0, $t1, 0x1
.L3754:
/* 3754 */ beqz   $v0, .L37CC
/* 3758 */ lw     $t3, 0x28($sp)
/* 375C */ beqz   $t3, .L3798
/* 3760 */ lw     $t2, 0x3C($sp)
/* 3764 */ lwc1   $f16, 0x6C($sp)
/* 3768 */ lwc1   $f4, 0x54($sp)
/* 376C */ lwc1   $f8, 0x70($sp)
/* 3770 */ lwc1   $f18, 0x58($sp)
/* 3774 */ add.s  $f6, $f16, $f4
/* 3778 */ lwc1   $f4, 0x5C($sp)
/* 377C */ lwc1   $f16, 0x74($sp)
/* 3780 */ add.s  $f10, $f8, $f18
/* 3784 */ swc1   $f6, 0x6C($sp)
/* 3788 */ add.s  $f6, $f16, $f4
/* 378C */ swc1   $f10, 0x70($sp)
/* 3790 */ b      .L37CC
/* 3794 */ swc1   $f6, 0x74($sp)
.L3798:
/* 3798 */ beqz   $t2, .L37CC
/* 379C */ lwc1   $f8, 0x6C($sp)
/* 37A0 */ lwc1   $f18, 0x18($t2)
/* 37A4 */ lwc1   $f16, 0x70($sp)
/* 37A8 */ add.s  $f10, $f8, $f18
/* 37AC */ lwc1   $f8, 0x74($sp)
/* 37B0 */ swc1   $f10, 0x6C($sp)
/* 37B4 */ lwc1   $f4, 0x1C($t2)
/* 37B8 */ add.s  $f6, $f16, $f4
/* 37BC */ swc1   $f6, 0x70($sp)
/* 37C0 */ lwc1   $f18, 0x20($t2)
/* 37C4 */ add.s  $f10, $f8, $f18
/* 37C8 */ swc1   $f10, 0x74($sp)
.L37CC:
/* 37CC */ lw     $t4, GOT_D_8008C9B4($gp)
/* 37D0 */ addiu  $a0, $sp, 0x3C
/* 37D4 */ addiu  $a1, $zero, -0x1
/* 37D8 */ lw     $t4, 0x0($t4)
/* 37DC */ lw     $t5, 0x0($t4)
/* 37E0 */ lw     $t9, 0x8($t5)  # D_8008C9B4[1]
/* 37E4 */ jalr   $t9
/* 37E8 */ nop
/* 37EC */ lw     $gp, 0x18($sp)
.L37F0:
/* 37F0 */ lw     $ra, 0x1C($sp)
/* 37F4 */ addiu  $sp, $sp, 0xA0
/* 37F8 */ jr     $ra
/* 37FC */ nop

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
    .gpword .L29B4
    .gpword .L2A80
    .gpword .L2BF4
    .gpword .L156C
    .gpword .L15A8
    .gpword .L1734
    .gpword .L17AC
    .gpword .L1938
    .gpword .L19B0
    .gpword .L19B0
    .gpword .L19B0
    .gpword .L1B04
    .gpword .L1B04
    .gpword .L1B04
    .gpword .L1C00
    .gpword .L1C00
    .gpword .L1C00
    .gpword .L15A8
    .gpword .L1734
    .gpword .L17AC
    .gpword .L1938
    .gpword .L1CFC
    .gpword .L1DD0
    .gpword .L1E10
    .gpword .L1E7C
    .gpword .L2060
    .gpword .L15A8
    .gpword .L1734
    .gpword .L17AC
    .gpword .L1938
    .gpword .L1B04
    .gpword .L1C00
    .gpword .L19B0
    .gpword .L1EE0
    .gpword .L1F84
    .gpword .L17AC
    .gpword .L1938
    .gpword .L15A8
    .gpword .L1734
    .gpword .L21A8
    .gpword .L221C
    .gpword .L23DC
    .gpword .L248C
    .gpword .L2640
    .gpword .L2794
    .gpword .L2830
    .gpword .L20C4
    .gpword .L20C4
    .gpword .L20C4
    .gpword .L2D28
    .gpword .L2E1C
    .gpword .L2E70
    .gpword .L2ED4
    .gpword .L301C
    .gpword .L3088
    .gpword .L31F4
    .gpword .L31F4
    .gpword .L31F4
    .gpword .L31F4
    .gpword .L347C
    .gpword .L347C
    .gpword .L347C
    .gpword .L347C
    .gpword .L14AC
    .gpword .L3720
    .gpword .L3720
    .gpword .L3720
    .gpword .L3720
    .gpword .L3720
    .gpword .L1030
    .gpword .L1194
    .gpword .L1244
    .gpword .L12F4
    .gpword .L13CC
    .gpword .LF38
    .gpword .LE60
    .gpword .LD00
    .gpword .LBA0
    .gpword .LA58
    .gpword .L7D8
    .gpword .L718
    .gpword .L6B4
    .gpword .L5F0
    .gpword .L52C
    .gpword .L49C
    .gpword .L404
    .gpword .L3C0
    .gpword .L360
ro_17C:
    .word 0x3E4CCCCD  # 0.2f
ro_180:
    .word 0x3E4CCCCD  # 0.2f
ro_184:
    .word 0x3DCCCCCD  # 0.1f
ro_188:
    .word 0xBD4CCCCD  # -0.05f
ro_18C:
    .word 0x3BE56042  # 0.007f
ro_190:
    .word 0x3DCCCCCD  # 0.1f
ro_194:
    .word 0xBCA3D70A  # -0.02f
ro_198:
    .word 0x3BE56042  # 0.007f
ro_19C:
    .word 0x3A83126F  # 0.001f
ro_1A0:
    .word 0x3C03126F  # 0.008f
ro_1A4:
    .word 0x3A83126F  # 0.001f
ro_1A8:
    .word 0x3B656042  # 0.0035f
ro_1AC:
    .word 0x3A83126F  # 0.001f
ro_1B0:
    .word 0x3BC49BA6  # 0.006f
ro_1B4:
    .word 0x3A83126F  # 0.001f
ro_1B8:
    .word 0x3B656042  # 0.0035f
ro_1BC:
    .word 0x3DCCCCCD  # 0.1f
ro_1C0:
    .word 0x3CCCCCCD  # 0.025f
ro_1C4:
    .word 0x3E851EB8  # 0.26f
ro_1C8:
    .word 0x3F0F5C29  # 0.56f
ro_1CC:
    .word 0x3E71A9FC  # 0.236f
ro_1D0:
    .word 0x3B54FDF4  # 0.00325f
ro_1D4:
    .word 0x3DCCCCCD  # 0.1f
ro_1D8:
    .word 0x3A83126F  # 0.001f
ro_1DC:
    .word 0xBC23D70A  # -0.01f
ro_1E0:
    .word 0x3BA3D70A  # 0.005f
ro_1E4:
    .word 0x3851B717  # 5e-05f
ro_1E8:
    .word 0x3DCCCCCD  # 0.1f
ro_1EC:
    .word 0x3A83126F  # 0.001f
ro_1F0:
    .word 0xBC23D70A  # -0.01f
ro_1F4:
    .word 0x3B449BA6  # 0.003f
ro_1F8:
    .word 0x3727C5AC  # 1e-05f
ro_1FC:
    .word 0x3DCCCCCD  # 0.1f
ro_200:
    .word 0x3DCCCCCD  # 0.1f
ro_204:
    .word 0x3DCCCCCD  # 0.1f
ro_208:
    .word 0xBD4CCCCD  # -0.05f
ro_20C:
    .word 0x3CF5C28F  # 0.03f
ro_210:
    .word 0xBD4CCCCD  # -0.05f
ro_214:
    .word 0x3951B717  # 0.0002f
ro_218:
    .word 0x3DCCCCCD  # 0.1f
ro_21C:
    .word 0x3DCCCCCD  # 0.1f
ro_220:
    .word 0x3DCCCCCD  # 0.1f
ro_224:
    .word 0x3D4CCCCD  # 0.05f
ro_228:
    .word 0x3D8F5C29  # 0.07f
ro_22C:
    .word 0xBDCCCCCD  # -0.1f
ro_230:
    .word 0x399D4952  # 0.0003f
ro_234:
    .word 0x3DCCCCCD  # 0.1f
ro_238:
    .word 0x3DCCCCCD  # 0.1f
ro_23C:
    .word 0xBCF5C28F  # -0.03f
ro_240:
    .word 0x3B449BA6  # 0.003f
ro_244:
    .word 0x3DCCCCCD  # 0.1f
ro_248:
    .word 0x3DCCCCCD  # 0.1f
ro_24C:
    .word 0xBE23D70A  # -0.16f
ro_250:
    .word 0x3C5ED289  # 0.0136f
ro_254:
    .word 0x3A03126F  # 0.0005f
ro_258:
    .word 0x399D4952  # 0.0003f
ro_25C:
    .word 0x3A83126F  # 0.001f
ro_260:
    .word 0x399D4952  # 0.0003f
ro_264:
    .word 0x3AAA64C3  # 0.0013f
ro_268:
    .word 0x3B89A027  # 0.0042f
ro_26C:
    .word 0x3B96BB99  # 0.0046f
ro_270:
    .word 0x3C03126F  # 0.008f
ro_274:
    .word 0x3C449BA6  # 0.012f
ro_278:
    .word 0x3908509C  # 0.00013f
ro_27C:
    .word 0x395C3372  # 0.00021f
ro_280:
    .word 0x38D1B717  # 0.0001f
ro_284:
    .word 0x38FBA882  # 0.00012f
ro_288:
    .word 0x3E23D70A  # 0.16f
ro_28C:
    .word 0x3EEB851F  # 0.46f
ro_290:
    .word 0x3E0B4396  # 0.136f
ro_294:
    .word 0x3C4CCCCD  # 0.0125f
ro_298:
    .word 0x3B51B717  # 0.0032f
ro_29C:
    .word 0x3E4CCCCD  # 0.2f
ro_2A0:
    .word 0x3CF5C28F  # 0.03f
ro_2A4:
    .word 0x3B9374BC  # 0.0045f
ro_2A8:
    .word 0x3C23D70A  # 0.01f
ro_2AC:
    .word 0x3CA3D70A  # 0.02f
ro_2B0:
    .word 0x3ADED289  # 0.0017f
ro_2B4:
    .word 0x3ADED289  # 0.0017f
ro_2B8:
    .word 0x3E4CCCCD  # 0.2f
ro_2BC:
    .word 0x3CF5C28F  # 0.03f
ro_2C0:
    .word 0x3B9374BC  # 0.0045f
ro_2C4:
    .word 0x3BA3D70A  # 0.005f
ro_2C8:
    .word 0x3C23D70A  # 0.01f
ro_2CC:
    .word 0x3A902DE0  # 0.0011f
ro_2D0:
    .word 0x3A902DE0  # 0.0011f
ro_2D4:
    .word 0x3BA3D70A  # 0.005f
ro_2D8:
    .word 0x3C23D70A  # 0.01f
ro_2DC:
    .word 0x3C23D70A  # 0.01f
ro_2E0:
    .word 0x3AC49BA6  # 0.0015f
ro_2E4:
    .word 0x3D4CCCCD  # 0.05f
ro_2E8:
    .word 0x3AC49BA6  # 0.0015f
ro_2EC:
    .word 0x3D4CCCCD  # 0.05f
ro_2F0:
    .word 0x3AC49BA6  # 0.0015f
ro_2F4:
    .word 0x3D75C28F  # 0.06f
ro_2F8:
    .word 0x3BB43958  # 0.0055f
ro_2FC:
    .word 0x3BB43958  # 0.0055f
ro_300:
    .word 0x3C23D70A  # 0.01f
ro_304:
    .word 0x3C75C28F  # 0.015f
ro_308:
    .word 0x3DCCCCCD  # 0.1f
ro_30C:
    .word 0x3D03126F  # 0.032f
ro_310:
    .word 0x3B656042  # 0.0035f
ro_314:
    .word 0x3D2C0831  # 0.042f
ro_318:
    .word 0x3DCCCCCD  # 0.1f
ro_31C:
    .word 0x3DCCCCCD  # 0.1f
ro_320:
    .word 0x3CB43958  # 0.022f
ro_324:
    .word 0x3C23D70A  # 0.01f
ro_328:
    .word 0x3D7DF3B6  # 0.062f
ro_32C:
    .word 0x3AC49BA6  # 0.0015f
ro_330:
    .word 0x3AC49BA6  # 0.0015f
ro_334:
    .word 0x3AFF9724  # 0.00195f
ro_338:
    .word 0x3D841893  # 0.0645f
ro_33C:
    .word 0x3C23D70A  # 0.01f
ro_340:
    .word 0x3CF5C28F  # 0.03f
ro_344:
    .word 0x3C23D70A  # 0.01f
ro_348:
    .word 0x39D1B717  # 0.0004f
ro_34C:
    .word 0x3A77B9E0  # 0.000945f
ro_350:
    .word 0x3B03126F  # 0.002f
ro_354:
    .word 0x3C9719F8  # 0.018445f
ro_358:
    .word 0x3C23D70A  # 0.01f
ro_35C:
    .word 0x3D75C28F  # 0.06f
ro_360:
    .word 0x3C23D70A  # 0.01f
ro_364:
    .word 0x3951B717  # 0.0002f
ro_368:
    .word 0x399A671F  # 0.0002945f
ro_36C:
    .word 0x3CA3D70A  # 0.02f
ro_370:
    .word 0x3951B717  # 0.0002f
ro_374:
    .word 0x399A671F  # 0.0002945f
ro_378:
    .word 0x3B03126F  # 0.002f
ro_37C:
    .word 0x3B91A75D  # 0.004445f
ro_380:
    .word 0x3B03126F  # 0.002f
ro_384:
    .word 0x3BC49BA6  # 0.006f
ro_388:
    .word 0x3A83126F  # 0.001f
ro_38C:
    .word 0x3C4BFB16  # 0.01245f
ro_390:
    .word 0x3B03126F  # 0.002f
ro_394:
    .word 0x3B03126F  # 0.002f
ro_398:
    .word 0x3B03126F  # 0.002f
ro_39C:
    .word 0x3A6410B6  # 0.00087f
ro_3A0:
    .word 0x3DCCCCCD  # 0.1f
ro_3A4:
    .word 0x3DCCCCCD  # 0.1f
ro_3A8:
    .word 0x3AC49BA6  # 0.0015f
ro_3AC:
    .word 0x39EBEDFA  # 0.00045f
ro_3B0:
    .word 0x3E4CCCCD  # 0.2f
ro_3B4:
    .word 0x3E4CCCCD  # 0.2f
ro_3B8:
    .word 0x3D3851EC  # 0.045f
ro_3BC:
    .word 0x3C23D70A  # 0.01f
ro_3C0:
    .word 0x3CA3D70A  # 0.02f
ro_3C4:
    .word 0x3B51B717  # 0.0032f
ro_3C8:
    .word 0x3E4CCCCD  # 0.2f
ro_3CC:
    .word 0x3E4CCCCD  # 0.2f
ro_3D0:
    .word 0x3C23D70A  # 0.01f
ro_3D4:
    .word 0x3E99999A  # 0.3f
ro_3D8:
    .word 0x38D1B717  # 0.0001f
ro_3DC:
    .word 0x3D4CCCCD  # 0.05f
ro_3E0:
    .word 0x3DCCCCCD  # 0.1f
ro_3E4:
    .word 0x3C75C28F  # 0.015f
ro_3E8:
    .word 0x3DCCCCCD  # 0.1f
ro_3EC:
    .word 0x3DCCCCCD  # 0.1f
ro_3F0:
    .word 0x3DCCCCCD  # 0.1f
ro_3F4:
    .word 0x3A83126F  # 0.001f
ro_3F8:
    .word 0x3A83126F  # 0.001f
ro_3FC:
    .word 0x36A7C5AC  # 5e-06f
ro_400:
    .word 0x38D1B717  # 0.0001f
ro_404:
    .word 0x3DCCCCCD  # 0.1f
ro_408:
    .word 0x3DCCCCCD  # 0.1f
ro_40C:
    .word 0x3DCCCCCD  # 0.1f
ro_410:
    .word 0x3D75C28F  # 0.06f
ro_414:
    .word 0x3D75C28F  # 0.06f
ro_418:
    .word 0x3AC49BA6  # 0.0015f
ro_41C:
    .word 0x3DCCCCCD  # 0.1f
ro_420:
    .word 0x3DCCCCCD  # 0.1f
ro_424:
    .word 0x3B83126F  # 0.004f
ro_428:
    .word 0x3B03126F  # 0.002f
ro_42C:
    .word 0x3B83126F  # 0.004f
ro_430:
    .word 0x38D1B717  # 0.0001f
ro_434:
    .word 0x3DCCCCCD  # 0.1f
ro_438:
    .word 0x3DCCCCCD  # 0.1f
ro_43C:
    .word 0x3B83126F  # 0.004f
ro_440:
    .word 0x3A83126F  # 0.001f
ro_444:
    .word 0x3B83126F  # 0.004f
ro_448:
    .word 0x38D1B717  # 0.0001f
    .word 0x00000000

dll_data
data_0:
    .word 0x000000DF
    .word 0x000001FC
    .word 0x00000200
data_C:
    .word 0x000001FB
data_10:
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
