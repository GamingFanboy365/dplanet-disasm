# DLL 50 (id 0x32): partfx_1850 (particle effects 1850-1899)
# text 0xDA0, rodata 0xE0, data 0x20, bss 0x20
.include "dll.inc"

dll_header 3, 1, 1
dll_ctor   partfx_1850_ctor
dll_dtor   partfx_1850_dtor
dll_export partfx_1850_emptyExport0  # 0
dll_export partfx_1850_start  # 1
dll_export partfx_1850_update  # 2
dll_header_end

dll_got
got_import D_8008C958, 0x10
got_import D_8008C950, 0x14
got_import sinCosF_A, 0x18
got_import mathRnd, 0x1C
got_import gDLL_expgfx, 0x20
dll_gp_relocs
    .word partfx_1850_update
    .word partfx_1850_start
dll_data_relocs
dll_got_end

dll_text

glabel partfx_1850_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel partfx_1850_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0: empty
# export 0
glabel partfx_1850_emptyExport0
/* 0018 */ jr     $ra
/* 001C */ nop

# export 2, every frame: advances two rising 0-1 values and two sines; no effect here reads them
# export 2
glabel partfx_1850_update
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
/* 0048 */ addiu  $v0, $v0, %lo(data_8)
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
/* 0090 */ addiu  $v0, $v0, %lo(data_C)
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
/* 00D0 */ addiu  $v1, $v1, %lo(data_10)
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
/* 0104 */ lw     $t9, GOT_sinCosF_A($gp)
/* 0108 */ sll    $a0, $v0, 16
/* 010C */ sra    $t0, $a0, 16
/* 0110 */ jalr   $t9
/* 0114 */ or     $a0, $t0, $zero
/* 0118 */ lw     $gp, 0x18($sp)
/* 011C */ lw     $t2, GOT_D_8008C950($gp)
/* 0120 */ lw     $v1, GOT_data($gp)
/* 0124 */ lw     $at, GOT_data($gp)
/* 0128 */ lbu    $t2, 0x0($t2)
/* 012C */ addiu  $v1, $v1, %lo(data_14)
/* 0130 */ swc1   $f0, %lo(data_1C)($at)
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
/* 0168 */ lw     $t9, GOT_sinCosF_A($gp)
/* 016C */ sll    $a0, $v0, 16
/* 0170 */ sra    $t5, $a0, 16
/* 0174 */ jalr   $t9
/* 0178 */ or     $a0, $t5, $zero
/* 017C */ lw     $gp, 0x18($sp)
/* 0180 */ lw     $ra, 0x1C($sp)
/* 0184 */ lw     $at, GOT_data($gp)
/* 0188 */ swc1   $f0, %lo(data_18)($at)
/* 018C */ jr     $ra
/* 0190 */ addiu  $sp, $sp, 0x20

# export 1: fills the settings of effects 1850-1860 (not 1751) for expgfxAdd; else -1
# export 1
glabel partfx_1850_start
/* 0194 */ lui    $gp, 0x0
/* 0198 */ ori    $gp, $gp, 0x0
/* 019C */ nop
/* 01A0 */ lw     $v0, GOT_data($gp)
/* 01A4 */ addiu  $sp, $sp, -0xA0
/* 01A8 */ lui    $at, 0x3F80
/* 01AC */ mtc1   $at, $f2
/* 01B0 */ sw     $ra, 0x1C($sp)
/* 01B4 */ sw     $gp, 0x18($sp)
/* 01B8 */ sw     $a3, 0xAC($sp)
/* 01BC */ addiu  $v0, $v0, %lo(data_0)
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
/* 01EC */ lwc1   $f16, %lo(ro_10)($at)
/* 01F0 */ swc1   $f16, 0x0($v0)
.L1F4:
/* 01F4 */ lw     $v0, GOT_data($gp)
/* 01F8 */ lw     $at, GOT_ro($gp)
/* 01FC */ addiu  $v0, $v0, %lo(data_4)
/* 0200 */ lwc1   $f18, 0x0($v0)
/* 0204 */ lwc1   $f4, %lo(ro_14)($at)
/* 0208 */ add.s  $f6, $f18, $f4
/* 020C */ swc1   $f6, 0x0($v0)
/* 0210 */ lwc1   $f8, 0x0($v0)
/* 0214 */ c.lt.s $f2, $f8
/* 0218 */ nop
/* 021C */ bc1f   .L230
/* 0220 */ nop
/* 0224 */ lw     $at, GOT_ro($gp)
/* 0228 */ lwc1   $f10, %lo(ro_18)($at)
/* 022C */ swc1   $f10, 0x0($v0)
.L230:
/* 0230 */ bnez   $a0, .L240
/* 0234 */ lw     $t6, 0xAC($sp)
/* 0238 */ b      .LD8C
/* 023C */ addiu  $v0, $zero, -0x1
.L240:
/* 0240 */ lui    $at, 0x20
/* 0244 */ and    $t7, $t6, $at
/* 0248 */ beqz   $t7, .L2A0
/* 024C */ sw     $t7, 0x28($sp)
/* 0250 */ bnel   $a2, $zero, .L264
/* 0254 */ lwc1   $f16, 0xC($a2)
/* 0258 */ b      .LD8C
/* 025C */ addiu  $v0, $zero, -0x1
/* 0260 */ lwc1   $f16, 0xC($a2)
.L264:
/* 0264 */ lb     $t3, 0xB3($sp)
/* 0268 */ swc1   $f16, 0x54($sp)
/* 026C */ lwc1   $f18, 0x10($a2)
/* 0270 */ swc1   $f18, 0x58($sp)
/* 0274 */ lwc1   $f4, 0x14($a2)
/* 0278 */ swc1   $f4, 0x5C($sp)
/* 027C */ lwc1   $f6, 0x8($a2)
/* 0280 */ swc1   $f6, 0x50($sp)
/* 0284 */ lh     $t8, 0x4($a2)
/* 0288 */ sh     $t8, 0x4C($sp)
/* 028C */ lh     $t9, 0x2($a2)
/* 0290 */ sh     $t9, 0x4A($sp)
/* 0294 */ lh     $t2, 0x0($a2)
/* 0298 */ sb     $t3, 0x9E($sp)
/* 029C */ sh     $t2, 0x48($sp)
.L2A0:
/* 02A0 */ mtc1   $zero, $f0
/* 02A4 */ addiu  $t2, $a1, -0x73A
/* 02A8 */ addiu  $t4, $zero, -0x1
/* 02AC */ addiu  $t5, $zero, 0xFF
/* 02B0 */ ori    $t6, $zero, 0xFFFF
/* 02B4 */ ori    $t7, $zero, 0xFFFF
/* 02B8 */ ori    $a3, $zero, 0xFFFF
/* 02BC */ ori    $t8, $zero, 0xFFFF
/* 02C0 */ ori    $t9, $zero, 0xFFFF
/* 02C4 */ ori    $t0, $zero, 0xFFFF
/* 02C8 */ sltiu  $at, $t2, 0xB
/* 02CC */ sw     $zero, 0x84($sp)
/* 02D0 */ sb     $a1, 0x9A($sp)
/* 02D4 */ sw     $a0, 0x3C($sp)
/* 02D8 */ sw     $zero, 0x44($sp)
/* 02DC */ sw     $t4, 0x40($sp)
/* 02E0 */ sb     $t5, 0x9C($sp)
/* 02E4 */ sb     $zero, 0x9D($sp)
/* 02E8 */ sh     $zero, 0x7E($sp)
/* 02EC */ sh     $t6, 0x94($sp)
/* 02F0 */ sh     $t7, 0x96($sp)
/* 02F4 */ sw     $t8, 0x88($sp)
/* 02F8 */ sw     $t9, 0x8C($sp)
/* 02FC */ sh     $zero, 0x7C($sp)
/* 0300 */ sw     $t0, 0x90($sp)
/* 0304 */ sh     $a3, 0x98($sp)
/* 0308 */ sw     $zero, 0x80($sp)
/* 030C */ swc1   $f0, 0x6C($sp)
/* 0310 */ swc1   $f0, 0x70($sp)
/* 0314 */ swc1   $f0, 0x74($sp)
/* 0318 */ swc1   $f0, 0x60($sp)
/* 031C */ swc1   $f0, 0x64($sp)
/* 0320 */ swc1   $f0, 0x68($sp)
/* 0324 */ beqz   $at, .LCBC
/* 0328 */ swc1   $f0, 0x78($sp)
/* 032C */ lw     $at, GOT_ro($gp)
/* 0330 */ sll    $t2, $t2, 2
/* 0334 */ addu   $at, $at, $t2
/* 0338 */ lw     $t2, %lo(jtbl_1C)($at)
/* 033C */ addu   $t2, $t2, $gp
/* 0340 */ jr     $t2
/* 0344 */ nop
.L348:
/* 0348 */ lw     $t9, GOT_mathRnd($gp)
/* 034C */ addiu  $a0, $zero, 0x8
/* 0350 */ addiu  $a1, $zero, 0xA
/* 0354 */ jalr   $t9
/* 0358 */ nop
/* 035C */ lw     $gp, 0x18($sp)
/* 0360 */ mtc1   $v0, $f8
/* 0364 */ or     $a0, $zero, $zero
/* 0368 */ lw     $at, GOT_ro($gp)
/* 036C */ cvt.s.w $f10, $f8
/* 0370 */ lw     $t9, GOT_mathRnd($gp)
/* 0374 */ lwc1   $f16, %lo(ro_48)($at)
/* 0378 */ addiu  $a1, $zero, 0x28
/* 037C */ mul.s  $f18, $f10, $f16
/* 0380 */ jalr   $t9
/* 0384 */ swc1   $f18, 0x64($sp)
/* 0388 */ beqz   $v0, .L3DC
/* 038C */ lw     $gp, 0x18($sp)
/* 0390 */ lw     $t9, GOT_mathRnd($gp)
/* 0394 */ addiu  $a0, $zero, 0x8
/* 0398 */ addiu  $a1, $zero, 0x14
/* 039C */ jalr   $t9
/* 03A0 */ nop
/* 03A4 */ lw     $gp, 0x18($sp)
/* 03A8 */ mtc1   $v0, $f4
/* 03AC */ addiu  $a0, $zero, 0x5A
/* 03B0 */ lw     $at, GOT_ro($gp)
/* 03B4 */ cvt.s.w $f6, $f4
/* 03B8 */ lw     $t9, GOT_mathRnd($gp)
/* 03BC */ lwc1   $f8, %lo(ro_4C)($at)
/* 03C0 */ addiu  $a1, $zero, 0x78
/* 03C4 */ mul.s  $f10, $f6, $f8
/* 03C8 */ jalr   $t9
/* 03CC */ swc1   $f10, 0x78($sp)
/* 03D0 */ lw     $gp, 0x18($sp)
/* 03D4 */ b      .L414
/* 03D8 */ sw     $v0, 0x44($sp)
.L3DC:
/* 03DC */ lw     $t9, GOT_mathRnd($gp)
/* 03E0 */ addiu  $a0, $zero, 0x15
/* 03E4 */ addiu  $a1, $zero, 0x29
/* 03E8 */ jalr   $t9
/* 03EC */ nop
/* 03F0 */ lw     $gp, 0x18($sp)
/* 03F4 */ mtc1   $v0, $f16
/* 03F8 */ addiu  $t3, $zero, 0x1CC
/* 03FC */ lw     $at, GOT_ro($gp)
/* 0400 */ cvt.s.w $f18, $f16
/* 0404 */ sw     $t3, 0x44($sp)
/* 0408 */ lwc1   $f4, %lo(ro_50)($at)
/* 040C */ mul.s  $f6, $f18, $f4
/* 0410 */ swc1   $f6, 0x78($sp)
.L414:
/* 0414 */ lui    $at, 0x4282
/* 0418 */ mtc1   $at, $f8
/* 041C */ lui    $t4, 0x100
/* 0420 */ addiu  $v0, $zero, 0x3FFF
/* 0424 */ ori    $t0, $zero, 0xFFFF
/* 0428 */ lui    $t1, 0x8018
/* 042C */ ori    $t4, $t4, 0x20
/* 0430 */ addiu  $t5, $zero, 0x162
/* 0434 */ addiu  $t6, $zero, 0x7F
/* 0438 */ ori    $t1, $t1, 0x200
/* 043C */ sw     $t4, 0x84($sp)
/* 0440 */ sh     $t5, 0x7E($sp)
/* 0444 */ sb     $t6, 0x9C($sp)
/* 0448 */ sh     $v0, 0x96($sp)
/* 044C */ sh     $v0, 0x94($sp)
/* 0450 */ sw     $t0, 0x8C($sp)
/* 0454 */ sw     $t0, 0x88($sp)
/* 0458 */ sw     $t0, 0x90($sp)
/* 045C */ sh     $v0, 0x98($sp)
/* 0460 */ b      .LCC4
/* 0464 */ swc1   $f8, 0x70($sp)
.L468:
/* 0468 */ lw     $t9, GOT_mathRnd($gp)
/* 046C */ addiu  $a0, $zero, -0x14
/* 0470 */ addiu  $a1, $zero, 0x14
/* 0474 */ jalr   $t9
/* 0478 */ nop
/* 047C */ lw     $gp, 0x18($sp)
/* 0480 */ mtc1   $v0, $f10
/* 0484 */ addiu  $a0, $zero, 0x8
/* 0488 */ lw     $at, GOT_ro($gp)
/* 048C */ cvt.s.w $f16, $f10
/* 0490 */ lw     $t9, GOT_mathRnd($gp)
/* 0494 */ lwc1   $f18, %lo(ro_54)($at)
/* 0498 */ addiu  $a1, $zero, 0x14
/* 049C */ mul.s  $f4, $f16, $f18
/* 04A0 */ jalr   $t9
/* 04A4 */ swc1   $f4, 0x60($sp)
/* 04A8 */ lw     $gp, 0x18($sp)
/* 04AC */ mtc1   $v0, $f6
/* 04B0 */ addiu  $a0, $zero, -0x14
/* 04B4 */ lw     $at, GOT_ro($gp)
/* 04B8 */ cvt.s.w $f8, $f6
/* 04BC */ lw     $t9, GOT_mathRnd($gp)
/* 04C0 */ lwc1   $f10, %lo(ro_58)($at)
/* 04C4 */ addiu  $a1, $zero, 0x14
/* 04C8 */ mul.s  $f16, $f8, $f10
/* 04CC */ jalr   $t9
/* 04D0 */ swc1   $f16, 0x64($sp)
/* 04D4 */ lw     $gp, 0x18($sp)
/* 04D8 */ mtc1   $v0, $f18
/* 04DC */ addiu  $t9, $zero, 0x33
/* 04E0 */ lw     $at, GOT_ro($gp)
/* 04E4 */ cvt.s.w $f4, $f18
/* 04E8 */ sh     $t9, 0x7E($sp)
/* 04EC */ lwc1   $f6, %lo(ro_5C)($at)
/* 04F0 */ lw     $at, GOT_ro($gp)
/* 04F4 */ lw     $t9, GOT_mathRnd($gp)
/* 04F8 */ lui    $t1, 0x300
/* 04FC */ mul.s  $f8, $f4, $f6
/* 0500 */ lwc1   $f10, %lo(ro_60)($at)
/* 0504 */ lui    $t8, 0x20
/* 0508 */ addiu  $t7, $zero, 0x32
/* 050C */ ori    $t1, $t1, 0x200
/* 0510 */ ori    $t8, $t8, 0x20
/* 0514 */ addiu  $t2, $zero, 0xFF
/* 0518 */ ori    $t3, $zero, 0xFFFF
/* 051C */ ori    $t4, $zero, 0xFFFF
/* 0520 */ ori    $a3, $zero, 0xFFFF
/* 0524 */ ori    $t5, $zero, 0xFFFF
/* 0528 */ swc1   $f8, 0x68($sp)
/* 052C */ sw     $t7, 0x44($sp)
/* 0530 */ sw     $t8, 0x84($sp)
/* 0534 */ sb     $t2, 0x9C($sp)
/* 0538 */ sh     $t3, 0x94($sp)
/* 053C */ sh     $t4, 0x96($sp)
/* 0540 */ sw     $t5, 0x88($sp)
/* 0544 */ sh     $a3, 0x98($sp)
/* 0548 */ sw     $t1, 0x80($sp)
/* 054C */ or     $a0, $zero, $zero
/* 0550 */ ori    $a1, $zero, 0x8000
/* 0554 */ jalr   $t9
/* 0558 */ swc1   $f10, 0x78($sp)
/* 055C */ lui    $at, 0x41A0
/* 0560 */ mtc1   $at, $f16
/* 0564 */ lw     $gp, 0x18($sp)
/* 0568 */ sw     $v0, 0x8C($sp)
/* 056C */ sw     $v0, 0x90($sp)
/* 0570 */ lw     $t1, 0x80($sp)
/* 0574 */ b      .LCC4
/* 0578 */ swc1   $f16, 0x70($sp)
.L57C:
/* 057C */ bnez   $a2, .L5A8
/* 0580 */ lui    $at, 0x4170
/* 0584 */ lw     $v0, GOT_bss($gp)
/* 0588 */ addiu  $a2, $v0, %lo(bss_0)
/* 058C */ swc1   $f0, 0xC($a2)
/* 0590 */ swc1   $f0, 0x10($a2)
/* 0594 */ swc1   $f0, 0x14($a2)
/* 0598 */ swc1   $f2, 0x8($a2)
/* 059C */ sh     $zero, 0x0($a2)
/* 05A0 */ sh     $zero, 0x2($a2)
/* 05A4 */ sh     $zero, 0x4($a2)
.L5A8:
/* 05A8 */ beql   $a2, $zero, .L5C8
/* 05AC */ mtc1   $at, $f6
/* 05B0 */ lwc1   $f18, 0xC($a2)
/* 05B4 */ swc1   $f18, 0x74($sp)
/* 05B8 */ lwc1   $f4, 0x10($a2)
/* 05BC */ b      .L5D8
/* 05C0 */ swc1   $f4, 0x70($sp)
/* 05C4 */ mtc1   $at, $f6
.L5C8:
/* 05C8 */ lui    $at, 0x4120
/* 05CC */ mtc1   $at, $f8
/* 05D0 */ swc1   $f6, 0x74($sp)
/* 05D4 */ swc1   $f8, 0x70($sp)
.L5D8:
/* 05D8 */ lw     $t9, GOT_mathRnd($gp)
/* 05DC */ addiu  $a0, $zero, 0x1E
/* 05E0 */ addiu  $a1, $zero, 0x28
/* 05E4 */ jalr   $t9
/* 05E8 */ nop
/* 05EC */ lw     $gp, 0x18($sp)
/* 05F0 */ mtc1   $v0, $f10
/* 05F4 */ addiu  $a0, $zero, -0xA
/* 05F8 */ lw     $at, GOT_ro($gp)
/* 05FC */ cvt.s.w $f16, $f10
/* 0600 */ lw     $t9, GOT_mathRnd($gp)
/* 0604 */ lwc1   $f18, %lo(ro_64)($at)
/* 0608 */ addiu  $a1, $zero, 0xA
/* 060C */ mul.s  $f4, $f16, $f18
/* 0610 */ jalr   $t9
/* 0614 */ swc1   $f4, 0x68($sp)
/* 0618 */ lw     $gp, 0x18($sp)
/* 061C */ mtc1   $v0, $f6
/* 0620 */ addiu  $a0, $zero, -0x4
/* 0624 */ lw     $at, GOT_ro($gp)
/* 0628 */ cvt.s.w $f8, $f6
/* 062C */ lw     $t9, GOT_mathRnd($gp)
/* 0630 */ lwc1   $f10, %lo(ro_68)($at)
/* 0634 */ addiu  $a1, $zero, 0x4
/* 0638 */ mul.s  $f16, $f8, $f10
/* 063C */ jalr   $t9
/* 0640 */ swc1   $f16, 0x60($sp)
/* 0644 */ lw     $gp, 0x18($sp)
/* 0648 */ mtc1   $v0, $f18
/* 064C */ addiu  $a0, $zero, 0x28
/* 0650 */ lw     $at, GOT_ro($gp)
/* 0654 */ cvt.s.w $f4, $f18
/* 0658 */ lw     $t9, GOT_mathRnd($gp)
/* 065C */ lwc1   $f6, %lo(ro_6C)($at)
/* 0660 */ addiu  $a1, $zero, 0x32
/* 0664 */ mul.s  $f8, $f4, $f6
/* 0668 */ jalr   $t9
/* 066C */ swc1   $f8, 0x64($sp)
/* 0670 */ lw     $gp, 0x18($sp)
/* 0674 */ mtc1   $v0, $f10
/* 0678 */ or     $a0, $zero, $zero
/* 067C */ lw     $at, GOT_ro($gp)
/* 0680 */ cvt.s.w $f16, $f10
/* 0684 */ lw     $t9, GOT_mathRnd($gp)
/* 0688 */ lwc1   $f18, %lo(ro_70)($at)
/* 068C */ addiu  $a1, $zero, 0x3C
/* 0690 */ mul.s  $f4, $f16, $f18
/* 0694 */ jalr   $t9
/* 0698 */ swc1   $f4, 0x78($sp)
/* 069C */ addiu  $t6, $v0, 0x50
/* 06A0 */ addiu  $t7, $zero, 0xFF
/* 06A4 */ addiu  $t8, $zero, 0x8F
/* 06A8 */ lui    $t9, 0x20
/* 06AC */ lui    $t1, 0x4200
/* 06B0 */ sw     $t6, 0x44($sp)
/* 06B4 */ lw     $gp, 0x18($sp)
/* 06B8 */ sb     $t7, 0x9C($sp)
/* 06BC */ sh     $t8, 0x7E($sp)
/* 06C0 */ sw     $t9, 0x84($sp)
/* 06C4 */ b      .LCC4
/* 06C8 */ ori    $t1, $t1, 0x100
.L6CC:
/* 06CC */ lw     $t9, GOT_mathRnd($gp)
/* 06D0 */ addiu  $a0, $zero, -0xA
/* 06D4 */ addiu  $a1, $zero, 0xA
/* 06D8 */ jalr   $t9
/* 06DC */ nop
/* 06E0 */ lw     $gp, 0x18($sp)
/* 06E4 */ mtc1   $v0, $f6
/* 06E8 */ addiu  $a0, $zero, -0xA
/* 06EC */ lw     $at, GOT_ro($gp)
/* 06F0 */ cvt.s.w $f8, $f6
/* 06F4 */ lw     $t9, GOT_mathRnd($gp)
/* 06F8 */ lwc1   $f10, %lo(ro_74)($at)
/* 06FC */ addiu  $a1, $zero, 0x64
/* 0700 */ mul.s  $f16, $f8, $f10
/* 0704 */ jalr   $t9
/* 0708 */ swc1   $f16, 0x6C($sp)
/* 070C */ lw     $gp, 0x18($sp)
/* 0710 */ mtc1   $v0, $f18
/* 0714 */ addiu  $a0, $zero, -0xA
/* 0718 */ lw     $at, GOT_ro($gp)
/* 071C */ cvt.s.w $f4, $f18
/* 0720 */ lw     $t9, GOT_mathRnd($gp)
/* 0724 */ lwc1   $f6, %lo(ro_78)($at)
/* 0728 */ addiu  $a1, $zero, 0xA
/* 072C */ mul.s  $f8, $f4, $f6
/* 0730 */ jalr   $t9
/* 0734 */ swc1   $f8, 0x70($sp)
/* 0738 */ lw     $gp, 0x18($sp)
/* 073C */ mtc1   $v0, $f10
/* 0740 */ addiu  $a0, $zero, 0x7
/* 0744 */ lw     $at, GOT_ro($gp)
/* 0748 */ cvt.s.w $f16, $f10
/* 074C */ lw     $t9, GOT_mathRnd($gp)
/* 0750 */ lwc1   $f18, %lo(ro_7C)($at)
/* 0754 */ addiu  $a1, $zero, 0x9
/* 0758 */ mul.s  $f4, $f16, $f18
/* 075C */ jalr   $t9
/* 0760 */ swc1   $f4, 0x74($sp)
/* 0764 */ lw     $gp, 0x18($sp)
/* 0768 */ mtc1   $v0, $f6
/* 076C */ addiu  $t2, $zero, 0x3C
/* 0770 */ lw     $at, GOT_ro($gp)
/* 0774 */ cvt.s.w $f8, $f6
/* 0778 */ lui    $t1, 0x8
/* 077C */ lwc1   $f10, %lo(ro_80)($at)
/* 0780 */ addiu  $t3, $zero, 0x10
/* 0784 */ addiu  $t4, $zero, 0xDE
/* 0788 */ sw     $t2, 0x44($sp)
/* 078C */ mul.s  $f16, $f8, $f10
/* 0790 */ ori    $t1, $t1, 0x110
/* 0794 */ sb     $t3, 0x9D($sp)
/* 0798 */ sh     $t4, 0x7E($sp)
/* 079C */ b      .LCC4
/* 07A0 */ swc1   $f16, 0x78($sp)
.L7A4:
/* 07A4 */ lw     $t9, GOT_mathRnd($gp)
/* 07A8 */ addiu  $a0, $zero, -0xA
/* 07AC */ addiu  $a1, $zero, 0xA
/* 07B0 */ jalr   $t9
/* 07B4 */ nop
/* 07B8 */ lw     $gp, 0x18($sp)
/* 07BC */ mtc1   $v0, $f18
/* 07C0 */ addiu  $a0, $zero, -0xA
/* 07C4 */ lw     $at, GOT_ro($gp)
/* 07C8 */ cvt.s.w $f4, $f18
/* 07CC */ lw     $t9, GOT_mathRnd($gp)
/* 07D0 */ lwc1   $f6, %lo(ro_84)($at)
/* 07D4 */ addiu  $a1, $zero, 0x64
/* 07D8 */ mul.s  $f8, $f4, $f6
/* 07DC */ jalr   $t9
/* 07E0 */ swc1   $f8, 0x6C($sp)
/* 07E4 */ lw     $gp, 0x18($sp)
/* 07E8 */ mtc1   $v0, $f10
/* 07EC */ addiu  $a0, $zero, -0xA
/* 07F0 */ lw     $at, GOT_ro($gp)
/* 07F4 */ cvt.s.w $f16, $f10
/* 07F8 */ lw     $t9, GOT_mathRnd($gp)
/* 07FC */ lwc1   $f18, %lo(ro_88)($at)
/* 0800 */ addiu  $a1, $zero, 0xA
/* 0804 */ mul.s  $f4, $f16, $f18
/* 0808 */ jalr   $t9
/* 080C */ swc1   $f4, 0x70($sp)
/* 0810 */ lw     $gp, 0x18($sp)
/* 0814 */ mtc1   $v0, $f6
/* 0818 */ addiu  $a0, $zero, 0x7
/* 081C */ lw     $at, GOT_ro($gp)
/* 0820 */ cvt.s.w $f8, $f6
/* 0824 */ lw     $t9, GOT_mathRnd($gp)
/* 0828 */ lwc1   $f10, %lo(ro_8C)($at)
/* 082C */ addiu  $a1, $zero, 0x9
/* 0830 */ mul.s  $f16, $f8, $f10
/* 0834 */ jalr   $t9
/* 0838 */ swc1   $f16, 0x74($sp)
/* 083C */ lw     $gp, 0x18($sp)
/* 0840 */ mtc1   $v0, $f18
/* 0844 */ addiu  $t5, $zero, 0x3C
/* 0848 */ lw     $at, GOT_ro($gp)
/* 084C */ cvt.s.w $f4, $f18
/* 0850 */ lui    $t1, 0x8
/* 0854 */ lwc1   $f6, %lo(ro_90)($at)
/* 0858 */ addiu  $t6, $zero, 0x10
/* 085C */ addiu  $t7, $zero, 0xDF
/* 0860 */ sw     $t5, 0x44($sp)
/* 0864 */ mul.s  $f8, $f4, $f6
/* 0868 */ ori    $t1, $t1, 0x110
/* 086C */ sb     $t6, 0x9D($sp)
/* 0870 */ sh     $t7, 0x7E($sp)
/* 0874 */ b      .LCC4
/* 0878 */ swc1   $f8, 0x78($sp)
.L87C:
/* 087C */ lw     $t9, GOT_mathRnd($gp)
/* 0880 */ addiu  $a0, $zero, -0xA
/* 0884 */ addiu  $a1, $zero, 0xA
/* 0888 */ jalr   $t9
/* 088C */ nop
/* 0890 */ lw     $gp, 0x18($sp)
/* 0894 */ mtc1   $v0, $f10
/* 0898 */ addiu  $a0, $zero, -0xA
/* 089C */ lw     $at, GOT_ro($gp)
/* 08A0 */ cvt.s.w $f16, $f10
/* 08A4 */ lw     $t9, GOT_mathRnd($gp)
/* 08A8 */ lwc1   $f18, %lo(ro_94)($at)
/* 08AC */ lui    $at, 0xC000
/* 08B0 */ mtc1   $at, $f6
/* 08B4 */ addiu  $a1, $zero, 0x64
/* 08B8 */ mul.s  $f4, $f16, $f18
/* 08BC */ add.s  $f8, $f4, $f6
/* 08C0 */ jalr   $t9
/* 08C4 */ swc1   $f8, 0x6C($sp)
/* 08C8 */ lw     $gp, 0x18($sp)
/* 08CC */ mtc1   $v0, $f10
/* 08D0 */ addiu  $a0, $zero, -0xA
/* 08D4 */ lw     $at, GOT_ro($gp)
/* 08D8 */ cvt.s.w $f16, $f10
/* 08DC */ lw     $t9, GOT_mathRnd($gp)
/* 08E0 */ lwc1   $f18, %lo(ro_98)($at)
/* 08E4 */ lui    $at, 0x42CF
/* 08E8 */ mtc1   $at, $f6
/* 08EC */ addiu  $a1, $zero, 0xA
/* 08F0 */ mul.s  $f4, $f16, $f18
/* 08F4 */ add.s  $f8, $f4, $f6
/* 08F8 */ jalr   $t9
/* 08FC */ swc1   $f8, 0x70($sp)
/* 0900 */ lw     $gp, 0x18($sp)
/* 0904 */ mtc1   $v0, $f10
/* 0908 */ addiu  $a0, $zero, 0x7
/* 090C */ lw     $at, GOT_ro($gp)
/* 0910 */ cvt.s.w $f16, $f10
/* 0914 */ lw     $t9, GOT_mathRnd($gp)
/* 0918 */ lwc1   $f18, %lo(ro_9C)($at)
/* 091C */ lui    $at, 0x40B0
/* 0920 */ mtc1   $at, $f6
/* 0924 */ addiu  $a1, $zero, 0x9
/* 0928 */ mul.s  $f4, $f16, $f18
/* 092C */ add.s  $f8, $f4, $f6
/* 0930 */ jalr   $t9
/* 0934 */ swc1   $f8, 0x74($sp)
/* 0938 */ lw     $gp, 0x18($sp)
/* 093C */ mtc1   $v0, $f10
/* 0940 */ addiu  $t8, $zero, 0x3C
/* 0944 */ lw     $at, GOT_ro($gp)
/* 0948 */ cvt.s.w $f16, $f10
/* 094C */ lui    $t1, 0x8
/* 0950 */ lwc1   $f18, %lo(ro_A0)($at)
/* 0954 */ addiu  $t9, $zero, 0x10
/* 0958 */ addiu  $t2, $zero, 0xDE
/* 095C */ sw     $t8, 0x44($sp)
/* 0960 */ mul.s  $f4, $f16, $f18
/* 0964 */ ori    $t1, $t1, 0x110
/* 0968 */ sb     $t9, 0x9D($sp)
/* 096C */ sh     $t2, 0x7E($sp)
/* 0970 */ b      .LCC4
/* 0974 */ swc1   $f4, 0x78($sp)
.L978:
/* 0978 */ lw     $t9, GOT_mathRnd($gp)
/* 097C */ addiu  $a0, $zero, -0xA
/* 0980 */ addiu  $a1, $zero, 0xA
/* 0984 */ jalr   $t9
/* 0988 */ nop
/* 098C */ lw     $gp, 0x18($sp)
/* 0990 */ mtc1   $v0, $f6
/* 0994 */ addiu  $a0, $zero, -0xA
/* 0998 */ lw     $at, GOT_ro($gp)
/* 099C */ cvt.s.w $f8, $f6
/* 09A0 */ lw     $t9, GOT_mathRnd($gp)
/* 09A4 */ lwc1   $f10, %lo(ro_A4)($at)
/* 09A8 */ lui    $at, 0x4000
/* 09AC */ mtc1   $at, $f18
/* 09B0 */ addiu  $a1, $zero, 0x64
/* 09B4 */ mul.s  $f16, $f8, $f10
/* 09B8 */ add.s  $f4, $f16, $f18
/* 09BC */ jalr   $t9
/* 09C0 */ swc1   $f4, 0x6C($sp)
/* 09C4 */ lw     $gp, 0x18($sp)
/* 09C8 */ mtc1   $v0, $f6
/* 09CC */ addiu  $a0, $zero, -0xA
/* 09D0 */ lw     $at, GOT_ro($gp)
/* 09D4 */ cvt.s.w $f8, $f6
/* 09D8 */ lw     $t9, GOT_mathRnd($gp)
/* 09DC */ lwc1   $f10, %lo(ro_A8)($at)
/* 09E0 */ lui    $at, 0x42CF
/* 09E4 */ mtc1   $at, $f18
/* 09E8 */ addiu  $a1, $zero, 0xA
/* 09EC */ mul.s  $f16, $f8, $f10
/* 09F0 */ add.s  $f4, $f16, $f18
/* 09F4 */ jalr   $t9
/* 09F8 */ swc1   $f4, 0x70($sp)
/* 09FC */ lw     $gp, 0x18($sp)
/* 0A00 */ mtc1   $v0, $f6
/* 0A04 */ addiu  $a0, $zero, 0x7
/* 0A08 */ lw     $at, GOT_ro($gp)
/* 0A0C */ cvt.s.w $f8, $f6
/* 0A10 */ lw     $t9, GOT_mathRnd($gp)
/* 0A14 */ lwc1   $f10, %lo(ro_AC)($at)
/* 0A18 */ lui    $at, 0x40B0
/* 0A1C */ mtc1   $at, $f18
/* 0A20 */ addiu  $a1, $zero, 0x9
/* 0A24 */ mul.s  $f16, $f8, $f10
/* 0A28 */ add.s  $f4, $f16, $f18
/* 0A2C */ jalr   $t9
/* 0A30 */ swc1   $f4, 0x74($sp)
/* 0A34 */ lw     $gp, 0x18($sp)
/* 0A38 */ mtc1   $v0, $f6
/* 0A3C */ addiu  $t3, $zero, 0x3C
/* 0A40 */ lw     $at, GOT_ro($gp)
/* 0A44 */ cvt.s.w $f8, $f6
/* 0A48 */ lui    $t1, 0x8
/* 0A4C */ lwc1   $f10, %lo(ro_B0)($at)
/* 0A50 */ addiu  $t4, $zero, 0x10
/* 0A54 */ addiu  $t5, $zero, 0xDF
/* 0A58 */ sw     $t3, 0x44($sp)
/* 0A5C */ mul.s  $f16, $f8, $f10
/* 0A60 */ ori    $t1, $t1, 0x110
/* 0A64 */ sb     $t4, 0x9D($sp)
/* 0A68 */ sh     $t5, 0x7E($sp)
/* 0A6C */ b      .LCC4
/* 0A70 */ swc1   $f16, 0x78($sp)
.LA74:
/* 0A74 */ beqz   $a2, .LA84
/* 0A78 */ nop
/* 0A7C */ lwc1   $f18, 0x10($a2)
/* 0A80 */ swc1   $f18, 0x70($sp)
.LA84:
/* 0A84 */ lw     $at, GOT_ro($gp)
/* 0A88 */ lw     $t9, GOT_mathRnd($gp)
/* 0A8C */ or     $a0, $zero, $zero
/* 0A90 */ lwc1   $f4, %lo(ro_B4)($at)
/* 0A94 */ addiu  $a1, $zero, 0x1E
/* 0A98 */ jalr   $t9
/* 0A9C */ swc1   $f4, 0x78($sp)
/* 0AA0 */ addiu  $t6, $v0, 0x50
/* 0AA4 */ addiu  $t7, $zero, 0x60
/* 0AA8 */ lui    $t1, 0x8
/* 0AAC */ addiu  $t8, $zero, 0x7B
/* 0AB0 */ addiu  $t9, $zero, 0x20
/* 0AB4 */ sw     $t6, 0x44($sp)
/* 0AB8 */ lw     $gp, 0x18($sp)
/* 0ABC */ sb     $t7, 0x9C($sp)
/* 0AC0 */ ori    $t1, $t1, 0x110
/* 0AC4 */ sh     $t8, 0x7E($sp)
/* 0AC8 */ b      .LCC4
/* 0ACC */ sb     $t9, 0x9D($sp)
.LAD0:
/* 0AD0 */ lw     $t9, GOT_mathRnd($gp)
/* 0AD4 */ lui    $at, 0xBF00
/* 0AD8 */ mtc1   $at, $f6
/* 0ADC */ addiu  $a0, $zero, -0x14
/* 0AE0 */ addiu  $a1, $zero, 0x14
/* 0AE4 */ jalr   $t9
/* 0AE8 */ swc1   $f6, 0x68($sp)
/* 0AEC */ lw     $gp, 0x18($sp)
/* 0AF0 */ mtc1   $v0, $f8
/* 0AF4 */ addiu  $a0, $zero, -0x14
/* 0AF8 */ lw     $at, GOT_ro($gp)
/* 0AFC */ cvt.s.w $f10, $f8
/* 0B00 */ lw     $t9, GOT_mathRnd($gp)
/* 0B04 */ lwc1   $f16, %lo(ro_B8)($at)
/* 0B08 */ addiu  $a1, $zero, 0x14
/* 0B0C */ mul.s  $f18, $f10, $f16
/* 0B10 */ jalr   $t9
/* 0B14 */ swc1   $f18, 0x60($sp)
/* 0B18 */ lw     $gp, 0x18($sp)
/* 0B1C */ mtc1   $v0, $f4
/* 0B20 */ addiu  $a0, $zero, 0x46
/* 0B24 */ lw     $at, GOT_ro($gp)
/* 0B28 */ cvt.s.w $f6, $f4
/* 0B2C */ lw     $t9, GOT_mathRnd($gp)
/* 0B30 */ lwc1   $f8, %lo(ro_BC)($at)
/* 0B34 */ lw     $at, GOT_ro($gp)
/* 0B38 */ addiu  $a1, $zero, 0x50
/* 0B3C */ mul.s  $f10, $f6, $f8
/* 0B40 */ lwc1   $f16, %lo(ro_C0)($at)
/* 0B44 */ swc1   $f16, 0x78($sp)
/* 0B48 */ jalr   $t9
/* 0B4C */ swc1   $f10, 0x64($sp)
/* 0B50 */ addiu  $t2, $zero, 0xFF
/* 0B54 */ lui    $t1, 0x8200
/* 0B58 */ addiu  $t3, $zero, 0x400
/* 0B5C */ addiu  $t4, $zero, 0x3F4
/* 0B60 */ lw     $gp, 0x18($sp)
/* 0B64 */ sw     $v0, 0x44($sp)
/* 0B68 */ sb     $t2, 0x9C($sp)
/* 0B6C */ ori    $t1, $t1, 0x104
/* 0B70 */ sw     $t3, 0x84($sp)
/* 0B74 */ b      .LCC4
/* 0B78 */ sh     $t4, 0x7E($sp)
.LB7C:
/* 0B7C */ lw     $t9, GOT_mathRnd($gp)
/* 0B80 */ lui    $at, 0xBF00
/* 0B84 */ mtc1   $at, $f18
/* 0B88 */ addiu  $a0, $zero, -0x14
/* 0B8C */ addiu  $a1, $zero, 0x14
/* 0B90 */ jalr   $t9
/* 0B94 */ swc1   $f18, 0x68($sp)
/* 0B98 */ lw     $gp, 0x18($sp)
/* 0B9C */ mtc1   $v0, $f4
/* 0BA0 */ addiu  $a0, $zero, -0x14
/* 0BA4 */ lw     $at, GOT_ro($gp)
/* 0BA8 */ cvt.s.w $f6, $f4
/* 0BAC */ lw     $t9, GOT_mathRnd($gp)
/* 0BB0 */ lwc1   $f8, %lo(ro_C4)($at)
/* 0BB4 */ addiu  $a1, $zero, 0x14
/* 0BB8 */ mul.s  $f10, $f6, $f8
/* 0BBC */ jalr   $t9
/* 0BC0 */ swc1   $f10, 0x60($sp)
/* 0BC4 */ lw     $gp, 0x18($sp)
/* 0BC8 */ mtc1   $v0, $f16
/* 0BCC */ addiu  $a0, $zero, 0x46
/* 0BD0 */ lw     $at, GOT_ro($gp)
/* 0BD4 */ cvt.s.w $f18, $f16
/* 0BD8 */ lw     $t9, GOT_mathRnd($gp)
/* 0BDC */ lwc1   $f4, %lo(ro_C8)($at)
/* 0BE0 */ lw     $at, GOT_ro($gp)
/* 0BE4 */ addiu  $a1, $zero, 0x50
/* 0BE8 */ mul.s  $f6, $f18, $f4
/* 0BEC */ lwc1   $f8, %lo(ro_CC)($at)
/* 0BF0 */ swc1   $f8, 0x78($sp)
/* 0BF4 */ jalr   $t9
/* 0BF8 */ swc1   $f6, 0x64($sp)
/* 0BFC */ addiu  $t5, $zero, 0xFF
/* 0C00 */ lui    $t1, 0x8200
/* 0C04 */ addiu  $t6, $zero, 0x400
/* 0C08 */ addiu  $t7, $zero, 0x500
/* 0C0C */ lw     $gp, 0x18($sp)
/* 0C10 */ sw     $v0, 0x44($sp)
/* 0C14 */ sb     $t5, 0x9C($sp)
/* 0C18 */ ori    $t1, $t1, 0x104
/* 0C1C */ sw     $t6, 0x84($sp)
/* 0C20 */ b      .LCC4
/* 0C24 */ sh     $t7, 0x7E($sp)
.LC28:
/* 0C28 */ lw     $t9, GOT_mathRnd($gp)
/* 0C2C */ or     $a0, $zero, $zero
/* 0C30 */ addiu  $a1, $zero, 0x4
/* 0C34 */ jalr   $t9
/* 0C38 */ nop
/* 0C3C */ addiu  $at, $zero, 0x4
/* 0C40 */ bne    $v0, $at, .LC80
/* 0C44 */ lw     $gp, 0x18($sp)
/* 0C48 */ lw     $at, GOT_ro($gp)
/* 0C4C */ lw     $t9, GOT_mathRnd($gp)
/* 0C50 */ addiu  $t8, $zero, 0x9B
/* 0C54 */ lwc1   $f10, %lo(ro_D0)($at)
/* 0C58 */ lui    $t1, 0x48
/* 0C5C */ sb     $t8, 0x9C($sp)
/* 0C60 */ sw     $t1, 0x80($sp)
/* 0C64 */ addiu  $a0, $zero, 0x1E
/* 0C68 */ addiu  $a1, $zero, 0x28
/* 0C6C */ jalr   $t9
/* 0C70 */ swc1   $f10, 0x78($sp)
/* 0C74 */ lw     $gp, 0x18($sp)
/* 0C78 */ b      .LCA4
/* 0C7C */ sw     $v0, 0x44($sp)
.LC80:
/* 0C80 */ lw     $at, GOT_ro($gp)
/* 0C84 */ addiu  $t9, $zero, 0x7D
/* 0C88 */ lui    $t1, 0x18
/* 0C8C */ lwc1   $f16, %lo(ro_D4)($at)
/* 0C90 */ addiu  $t2, $zero, 0x50
/* 0C94 */ sb     $t9, 0x9C($sp)
/* 0C98 */ sw     $t2, 0x44($sp)
/* 0C9C */ sw     $t1, 0x80($sp)
/* 0CA0 */ swc1   $f16, 0x78($sp)
.LCA4:
/* 0CA4 */ lui    $t3, 0x200
/* 0CA8 */ addiu  $t4, $zero, 0x88
/* 0CAC */ lw     $t1, 0x80($sp)
/* 0CB0 */ sw     $t3, 0x84($sp)
/* 0CB4 */ b      .LCC4
/* 0CB8 */ sh     $t4, 0x7E($sp)
.LCBC:
/* 0CBC */ b      .LD8C
/* 0CC0 */ addiu  $v0, $zero, -0x1
.LCC4:
/* 0CC4 */ lw     $t5, 0xAC($sp)
/* 0CC8 */ or     $t1, $t1, $t5
/* 0CCC */ andi   $v0, $t1, 0x1
/* 0CD0 */ beqz   $v0, .LCF0
/* 0CD4 */ sw     $t1, 0x80($sp)
/* 0CD8 */ andi   $t6, $t1, 0x2
/* 0CDC */ beqz   $t6, .LCF0
/* 0CE0 */ sw     $t1, 0x80($sp)
/* 0CE4 */ xori   $t7, $t1, 0x2
/* 0CE8 */ andi   $v0, $t7, 0x1
/* 0CEC */ sw     $t7, 0x80($sp)
.LCF0:
/* 0CF0 */ beqz   $v0, .LD68
/* 0CF4 */ lw     $t8, 0x28($sp)
/* 0CF8 */ beqz   $t8, .LD34
/* 0CFC */ lw     $t9, 0x3C($sp)
/* 0D00 */ lwc1   $f18, 0x6C($sp)
/* 0D04 */ lwc1   $f4, 0x54($sp)
/* 0D08 */ lwc1   $f8, 0x70($sp)
/* 0D0C */ lwc1   $f10, 0x58($sp)
/* 0D10 */ add.s  $f6, $f18, $f4
/* 0D14 */ lwc1   $f4, 0x5C($sp)
/* 0D18 */ lwc1   $f18, 0x74($sp)
/* 0D1C */ add.s  $f16, $f8, $f10
/* 0D20 */ swc1   $f6, 0x6C($sp)
/* 0D24 */ add.s  $f6, $f18, $f4
/* 0D28 */ swc1   $f16, 0x70($sp)
/* 0D2C */ b      .LD68
/* 0D30 */ swc1   $f6, 0x74($sp)
.LD34:
/* 0D34 */ beqz   $t9, .LD68
/* 0D38 */ lwc1   $f8, 0x6C($sp)
/* 0D3C */ lwc1   $f10, 0x18($t9)
/* 0D40 */ lwc1   $f18, 0x70($sp)
/* 0D44 */ add.s  $f16, $f8, $f10
/* 0D48 */ lwc1   $f8, 0x74($sp)
/* 0D4C */ swc1   $f16, 0x6C($sp)
/* 0D50 */ lwc1   $f4, 0x1C($t9)
/* 0D54 */ add.s  $f6, $f18, $f4
/* 0D58 */ swc1   $f6, 0x70($sp)
/* 0D5C */ lwc1   $f10, 0x20($t9)
/* 0D60 */ add.s  $f16, $f8, $f10
/* 0D64 */ swc1   $f16, 0x74($sp)
.LD68:
/* 0D68 */ lw     $t2, GOT_gDLL_expgfx($gp)
/* 0D6C */ addiu  $a0, $sp, 0x3C
/* 0D70 */ addiu  $a1, $zero, -0x1
/* 0D74 */ lw     $t2, 0x0($t2)
/* 0D78 */ lw     $t3, 0x0($t2)
/* 0D7C */ lw     $t9, 0x8($t3)  # gDLL_expgfx[1]
/* 0D80 */ jalr   $t9
/* 0D84 */ nop
/* 0D88 */ lw     $gp, 0x18($sp)
.LD8C:
/* 0D8C */ lw     $ra, 0x1C($sp)
/* 0D90 */ addiu  $sp, $sp, 0xA0
/* 0D94 */ jr     $ra
/* 0D98 */ nop
/* 0D9C */ nop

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
    .gpword .L348
    .gpword .L468
    .gpword .L57C
    .gpword .L6CC
    .gpword .L7A4
    .gpword .L87C
    .gpword .L978
    .gpword .LA74
    .gpword .LAD0
    .gpword .LB7C
    .gpword .LC28
ro_48:
    .word 0x3D4CCCCD  # 0.05f
ro_4C:
    .word 0x3A83126F  # 0.001f
ro_50:
    .word 0x3A83126F  # 0.001f
ro_54:
    .word 0x3D4CCCCD  # 0.05f
ro_58:
    .word 0x3D4CCCCD  # 0.05f
ro_5C:
    .word 0x3D4CCCCD  # 0.05f
ro_60:
    .word 0x3B449BA6  # 0.003f
ro_64:
    .word 0x3C9374BC  # 0.018f
ro_68:
    .word 0x3C23D70A  # 0.01f
ro_6C:
    .word 0x3B03126F  # 0.002f
ro_70:
    .word 0x37A7C5AC  # 2e-05f
ro_74:
    .word 0x3DCCCCCD  # 0.1f
ro_78:
    .word 0x3D4CCCCD  # 0.05f
ro_7C:
    .word 0x3DCCCCCD  # 0.1f
ro_80:
    .word 0x3A6BEDFA  # 0.0009f
ro_84:
    .word 0x3DCCCCCD  # 0.1f
ro_88:
    .word 0x3D4CCCCD  # 0.05f
ro_8C:
    .word 0x3DCCCCCD  # 0.1f
ro_90:
    .word 0x3A6BEDFA  # 0.0009f
ro_94:
    .word 0x3DCCCCCD  # 0.1f
ro_98:
    .word 0x3D4CCCCD  # 0.05f
ro_9C:
    .word 0x3DCCCCCD  # 0.1f
ro_A0:
    .word 0x3A6BEDFA  # 0.0009f
ro_A4:
    .word 0x3DCCCCCD  # 0.1f
ro_A8:
    .word 0x3D4CCCCD  # 0.05f
ro_AC:
    .word 0x3DCCCCCD  # 0.1f
ro_B0:
    .word 0x3A6BEDFA  # 0.0009f
ro_B4:
    .word 0x3CF5C28F  # 0.03f
ro_B8:
    .word 0x3C1374BC  # 0.009f
ro_BC:
    .word 0x3C1374BC  # 0.009f
ro_C0:
    .word 0x3B9A0275  # 0.0047f
ro_C4:
    .word 0x3C1374BC  # 0.009f
ro_C8:
    .word 0x3C1374BC  # 0.009f
ro_CC:
    .word 0x3B9A0275  # 0.0047f
ro_D0:
    .word 0x3C70D845  # 0.0147f
ro_D4:
    .word 0x3D0E2196  # 0.0347f
    .word 0x00000000
    .word 0x00000000

dll_data
data_0:
    .word 0x3DCCCCCD  # 0.1f
data_4:
    .word 0x3E99999A  # 0.3f
data_8:
    .word 0x3DCCCCCD  # 0.1f
data_C:
    .word 0x3E99999A  # 0.3f
data_10:
    .word 0x00000000
data_14:
    .word 0x00000000
data_18:
    .word 0x00000000
data_1C:
    .word 0x00000000

dll_bss
bss_0: .space 0x20
