# DLL 34 (id 0x22): unk
# text 0x3710, rodata 0x3F0, data 0x60, bss 0x20
.include "dll.inc"

dll_header 3, 1, 1
dll_ctor   dll34_ctor
dll_dtor   dll34_dtor
dll_export dll34_func_18  # 0
dll_export dll34_func_194  # 1
dll_export dll34_func_20  # 2
dll_header_end

dll_got
got_import D_8008C958, 0x10
got_import D_8008C950, 0x14
got_import func_80016110, 0x18
got_import func_800155C4, 0x1C
got_import func_80015DAC, 0x20
got_import D_8008C9B4, 0x24
dll_gp_relocs
    .word dll34_func_20
    .word dll34_func_194
dll_data_relocs
dll_got_end

dll_text

glabel dll34_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel dll34_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel dll34_func_18
/* 0018 */ jr     $ra
/* 001C */ nop

# export 2
glabel dll34_func_20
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
glabel dll34_func_194
/* 0194 */ lui    $gp, 0x0
/* 0198 */ ori    $gp, $gp, 0x0
/* 019C */ nop
/* 01A0 */ addiu  $sp, $sp, -0xB0
/* 01A4 */ lw     $v0, GOT_data($gp)
/* 01A8 */ lui    $at, 0x3F80
/* 01AC */ mtc1   $at, $f2
/* 01B0 */ sw     $ra, 0x1C($sp)
/* 01B4 */ sw     $gp, 0x18($sp)
/* 01B8 */ sw     $a0, 0xB0($sp)
/* 01BC */ sw     $a3, 0xBC($sp)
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
/* 0220 */ bc1fl  .L238
/* 0224 */ lw     $t6, 0xB0($sp)
/* 0228 */ lw     $at, GOT_ro($gp)
/* 022C */ lwc1   $f10, %lo(ro_18)($at)
/* 0230 */ swc1   $f10, 0x0($v0)
/* 0234 */ lw     $t6, 0xB0($sp)
.L238:
/* 0238 */ lw     $t7, 0xBC($sp)
/* 023C */ lui    $at, 0x20
/* 0240 */ bnez   $t6, .L250
/* 0244 */ and    $t8, $t7, $at
/* 0248 */ b      .L36F4
/* 024C */ addiu  $v0, $zero, -0x1
.L250:
/* 0250 */ beqz   $t8, .L2A8
/* 0254 */ sw     $t8, 0x24($sp)
/* 0258 */ bnel   $a2, $zero, .L26C
/* 025C */ lwc1   $f16, 0xC($a2)
/* 0260 */ b      .L36F4
/* 0264 */ addiu  $v0, $zero, -0x1
/* 0268 */ lwc1   $f16, 0xC($a2)
.L26C:
/* 026C */ lb     $t2, 0xC3($sp)
/* 0270 */ swc1   $f16, 0x64($sp)
/* 0274 */ lwc1   $f18, 0x10($a2)
/* 0278 */ swc1   $f18, 0x68($sp)
/* 027C */ lwc1   $f4, 0x14($a2)
/* 0280 */ swc1   $f4, 0x6C($sp)
/* 0284 */ lwc1   $f6, 0x8($a2)
/* 0288 */ swc1   $f6, 0x60($sp)
/* 028C */ lh     $t9, 0x4($a2)
/* 0290 */ sh     $t9, 0x5C($sp)
/* 0294 */ lh     $t0, 0x2($a2)
/* 0298 */ sh     $t0, 0x5A($sp)
/* 029C */ lh     $t1, 0x0($a2)
/* 02A0 */ sb     $t2, 0xAE($sp)
/* 02A4 */ sh     $t1, 0x58($sp)
.L2A8:
/* 02A8 */ mtc1   $zero, $f0
/* 02AC */ lw     $t3, 0xB0($sp)
/* 02B0 */ addiu  $t4, $zero, -0x1
/* 02B4 */ addiu  $t5, $zero, 0xFF
/* 02B8 */ ori    $t6, $zero, 0xFFFF
/* 02BC */ ori    $t7, $zero, 0xFFFF
/* 02C0 */ ori    $t8, $zero, 0xFFFF
/* 02C4 */ ori    $t9, $zero, 0xFFFF
/* 02C8 */ ori    $t0, $zero, 0xFFFF
/* 02CC */ ori    $t1, $zero, 0xFFFF
/* 02D0 */ slti   $at, $a1, 0x3A8
/* 02D4 */ sw     $zero, 0x90($sp)
/* 02D8 */ sw     $zero, 0x94($sp)
/* 02DC */ sb     $a1, 0xAA($sp)
/* 02E0 */ sw     $zero, 0x54($sp)
/* 02E4 */ sw     $t4, 0x50($sp)
/* 02E8 */ sb     $t5, 0xAC($sp)
/* 02EC */ sb     $zero, 0xAD($sp)
/* 02F0 */ sh     $zero, 0x8E($sp)
/* 02F4 */ sh     $t6, 0xA4($sp)
/* 02F8 */ sh     $t7, 0xA6($sp)
/* 02FC */ sh     $t8, 0xA8($sp)
/* 0300 */ sw     $t9, 0x98($sp)
/* 0304 */ sw     $t0, 0x9C($sp)
/* 0308 */ sw     $t1, 0xA0($sp)
/* 030C */ sh     $zero, 0x8C($sp)
/* 0310 */ sw     $t3, 0x4C($sp)
/* 0314 */ swc1   $f0, 0x7C($sp)
/* 0318 */ swc1   $f0, 0x80($sp)
/* 031C */ swc1   $f0, 0x84($sp)
/* 0320 */ swc1   $f0, 0x74($sp)
/* 0324 */ swc1   $f0, 0x78($sp)
/* 0328 */ swc1   $f0, 0x88($sp)
/* 032C */ bnez   $at, .L360
/* 0330 */ swc1   $f0, 0x70($sp)
/* 0334 */ addiu  $t2, $a1, -0x5DD
/* 0338 */ sltiu  $at, $t2, 0x20
/* 033C */ beqz   $at, .L3624
/* 0340 */ nop
/* 0344 */ lw     $at, GOT_ro($gp)
/* 0348 */ sll    $t2, $t2, 2
/* 034C */ addu   $at, $at, $t2
/* 0350 */ lw     $t2, %lo(jtbl_1C)($at)
/* 0354 */ addu   $t2, $t2, $gp
/* 0358 */ jr     $t2
/* 035C */ nop
.L360:
/* 0360 */ addiu  $t3, $a1, -0x384
/* 0364 */ sltiu  $at, $t3, 0x24
/* 0368 */ beqz   $at, .L3624
/* 036C */ nop
/* 0370 */ lw     $at, GOT_ro($gp)
/* 0374 */ sll    $t3, $t3, 2
/* 0378 */ addu   $at, $at, $t3
/* 037C */ lw     $t3, %lo(jtbl_9C)($at)
/* 0380 */ addu   $t3, $t3, $gp
/* 0384 */ jr     $t3
/* 0388 */ nop
.L38C:
/* 038C */ lw     $at, GOT_ro($gp)
/* 0390 */ addiu  $t4, $zero, 0xA
/* 0394 */ addiu  $t5, $zero, 0xFF
/* 0398 */ lwc1   $f8, %lo(ro_12C)($at)
/* 039C */ addiu  $t6, $zero, 0x5C
/* 03A0 */ sw     $t4, 0x54($sp)
/* 03A4 */ sb     $t5, 0xAC($sp)
/* 03A8 */ sh     $t6, 0x8E($sp)
/* 03AC */ b      .L362C
/* 03B0 */ swc1   $f8, 0x88($sp)
.L3B4:
/* 03B4 */ lw     $at, GOT_ro($gp)
/* 03B8 */ addiu  $t7, $zero, 0xA
/* 03BC */ addiu  $t8, $zero, 0xFF
/* 03C0 */ lwc1   $f10, %lo(ro_130)($at)
/* 03C4 */ addiu  $t9, $zero, 0xE7
/* 03C8 */ sw     $t7, 0x54($sp)
/* 03CC */ sb     $t8, 0xAC($sp)
/* 03D0 */ sh     $t9, 0x8E($sp)
/* 03D4 */ b      .L362C
/* 03D8 */ swc1   $f10, 0x88($sp)
.L3DC:
/* 03DC */ lw     $t9, GOT_func_800155C4($gp)
/* 03E0 */ addiu  $a0, $zero, -0x258
/* 03E4 */ addiu  $a1, $zero, 0x258
/* 03E8 */ jalr   $t9
/* 03EC */ nop
/* 03F0 */ lw     $gp, 0x18($sp)
/* 03F4 */ mtc1   $v0, $f16
/* 03F8 */ addiu  $a0, $zero, -0x258
/* 03FC */ lw     $at, GOT_ro($gp)
/* 0400 */ cvt.s.w $f18, $f16
/* 0404 */ lw     $t9, GOT_func_800155C4($gp)
/* 0408 */ lwc1   $f4, %lo(ro_134)($at)
/* 040C */ addiu  $a1, $zero, 0x258
/* 0410 */ mul.s  $f6, $f18, $f4
/* 0414 */ jalr   $t9
/* 0418 */ swc1   $f6, 0x7C($sp)
/* 041C */ lw     $gp, 0x18($sp)
/* 0420 */ mtc1   $v0, $f8
/* 0424 */ addiu  $a0, $zero, 0x320
/* 0428 */ lw     $at, GOT_ro($gp)
/* 042C */ cvt.s.w $f10, $f8
/* 0430 */ lw     $t9, GOT_func_800155C4($gp)
/* 0434 */ lwc1   $f16, %lo(ro_138)($at)
/* 0438 */ addiu  $a1, $zero, 0x4B0
/* 043C */ mul.s  $f18, $f10, $f16
/* 0440 */ jalr   $t9
/* 0444 */ swc1   $f18, 0x84($sp)
/* 0448 */ lw     $gp, 0x18($sp)
/* 044C */ mtc1   $v0, $f4
/* 0450 */ addiu  $t0, $zero, 0x28
/* 0454 */ lw     $at, GOT_ro($gp)
/* 0458 */ cvt.s.w $f6, $f4
/* 045C */ addiu  $t1, $zero, 0xFF
/* 0460 */ lwc1   $f8, %lo(ro_13C)($at)
/* 0464 */ lw     $at, GOT_ro($gp)
/* 0468 */ lui    $t2, 0x20
/* 046C */ addiu  $t3, $zero, 0x26C
/* 0470 */ mul.s  $f10, $f6, $f8
/* 0474 */ lwc1   $f16, %lo(ro_140)($at)
/* 0478 */ sw     $t0, 0x54($sp)
/* 047C */ sb     $t1, 0xAC($sp)
/* 0480 */ sw     $t2, 0x94($sp)
/* 0484 */ sh     $t3, 0x8E($sp)
/* 0488 */ swc1   $f16, 0x88($sp)
/* 048C */ b      .L362C
/* 0490 */ swc1   $f10, 0x74($sp)
.L494:
/* 0494 */ lw     $t9, GOT_func_800155C4($gp)
/* 0498 */ addiu  $a0, $zero, -0x258
/* 049C */ addiu  $a1, $zero, 0x258
/* 04A0 */ jalr   $t9
/* 04A4 */ nop
/* 04A8 */ lw     $gp, 0x18($sp)
/* 04AC */ mtc1   $v0, $f18
/* 04B0 */ addiu  $a0, $zero, -0x258
/* 04B4 */ lw     $at, GOT_ro($gp)
/* 04B8 */ cvt.s.w $f4, $f18
/* 04BC */ lw     $t9, GOT_func_800155C4($gp)
/* 04C0 */ lwc1   $f6, %lo(ro_144)($at)
/* 04C4 */ addiu  $a1, $zero, 0x258
/* 04C8 */ mul.s  $f8, $f4, $f6
/* 04CC */ jalr   $t9
/* 04D0 */ swc1   $f8, 0x7C($sp)
/* 04D4 */ lw     $gp, 0x18($sp)
/* 04D8 */ mtc1   $v0, $f10
/* 04DC */ addiu  $a0, $zero, 0x320
/* 04E0 */ lw     $at, GOT_ro($gp)
/* 04E4 */ cvt.s.w $f16, $f10
/* 04E8 */ lw     $t9, GOT_func_800155C4($gp)
/* 04EC */ lwc1   $f18, %lo(ro_148)($at)
/* 04F0 */ addiu  $a1, $zero, 0x4B0
/* 04F4 */ mul.s  $f4, $f16, $f18
/* 04F8 */ jalr   $t9
/* 04FC */ swc1   $f4, 0x84($sp)
/* 0500 */ lw     $gp, 0x18($sp)
/* 0504 */ mtc1   $v0, $f6
/* 0508 */ lui    $t6, 0x8048
/* 050C */ lw     $at, GOT_ro($gp)
/* 0510 */ cvt.s.w $f8, $f6
/* 0514 */ addiu  $t4, $zero, 0xB4
/* 0518 */ lwc1   $f10, %lo(ro_14C)($at)
/* 051C */ lw     $at, GOT_ro($gp)
/* 0520 */ addiu  $t5, $zero, 0xFF
/* 0524 */ ori    $t6, $t6, 0x100
/* 0528 */ mul.s  $f16, $f8, $f10
/* 052C */ lwc1   $f18, %lo(ro_150)($at)
/* 0530 */ lui    $t7, 0x200
/* 0534 */ addiu  $t8, $zero, 0x5E9
/* 0538 */ addiu  $t9, $zero, 0x26C
/* 053C */ sw     $t4, 0x54($sp)
/* 0540 */ sb     $t5, 0xAC($sp)
/* 0544 */ swc1   $f16, 0x74($sp)
/* 0548 */ sw     $t6, 0x90($sp)
/* 054C */ sw     $t7, 0x94($sp)
/* 0550 */ sw     $t8, 0x50($sp)
/* 0554 */ sh     $t9, 0x8E($sp)
/* 0558 */ b      .L362C
/* 055C */ swc1   $f18, 0x88($sp)
.L560:
/* 0560 */ lw     $at, GOT_ro($gp)
/* 0564 */ lui    $t2, 0x48
/* 0568 */ addiu  $t0, $zero, 0x14
/* 056C */ lwc1   $f4, %lo(ro_154)($at)
/* 0570 */ addiu  $t1, $zero, 0xFF
/* 0574 */ ori    $t2, $t2, 0x200
/* 0578 */ lui    $t3, 0x200
/* 057C */ addiu  $t4, $zero, 0x26C
/* 0580 */ sw     $t0, 0x54($sp)
/* 0584 */ sb     $t1, 0xAC($sp)
/* 0588 */ sw     $t2, 0x90($sp)
/* 058C */ sw     $t3, 0x94($sp)
/* 0590 */ sh     $t4, 0x8E($sp)
/* 0594 */ b      .L362C
/* 0598 */ swc1   $f4, 0x88($sp)
.L59C:
/* 059C */ lw     $at, GOT_ro($gp)
/* 05A0 */ lui    $t7, 0x1C
/* 05A4 */ addiu  $t5, $zero, 0x50
/* 05A8 */ lwc1   $f6, %lo(ro_158)($at)
/* 05AC */ addiu  $t6, $zero, 0xFF
/* 05B0 */ ori    $t7, $t7, 0x100
/* 05B4 */ addiu  $t8, $zero, 0x73
/* 05B8 */ sw     $t5, 0x54($sp)
/* 05BC */ sb     $t6, 0xAC($sp)
/* 05C0 */ sw     $t7, 0x90($sp)
/* 05C4 */ sh     $t8, 0x8E($sp)
/* 05C8 */ b      .L362C
/* 05CC */ swc1   $f6, 0x88($sp)
.L5D0:
/* 05D0 */ bnez   $a2, .L5FC
/* 05D4 */ lui    $at, 0x4170
/* 05D8 */ lw     $v0, GOT_bss($gp)
/* 05DC */ addiu  $a2, $v0, %lo(bss_0)
/* 05E0 */ swc1   $f0, 0xC($a2)
/* 05E4 */ swc1   $f0, 0x10($a2)
/* 05E8 */ swc1   $f0, 0x14($a2)
/* 05EC */ swc1   $f2, 0x8($a2)
/* 05F0 */ sh     $zero, 0x0($a2)
/* 05F4 */ sh     $zero, 0x2($a2)
/* 05F8 */ sh     $zero, 0x4($a2)
.L5FC:
/* 05FC */ beql   $a2, $zero, .L61C
/* 0600 */ mtc1   $at, $f16
/* 0604 */ lwc1   $f8, 0xC($a2)
/* 0608 */ swc1   $f8, 0x84($sp)
/* 060C */ lwc1   $f10, 0x10($a2)
/* 0610 */ b      .L62C
/* 0614 */ swc1   $f10, 0x80($sp)
/* 0618 */ mtc1   $at, $f16
.L61C:
/* 061C */ lui    $at, 0x4120
/* 0620 */ mtc1   $at, $f18
/* 0624 */ swc1   $f16, 0x84($sp)
/* 0628 */ swc1   $f18, 0x80($sp)
.L62C:
/* 062C */ lw     $t9, GOT_func_800155C4($gp)
/* 0630 */ addiu  $a0, $zero, 0x1E
/* 0634 */ addiu  $a1, $zero, 0x28
/* 0638 */ jalr   $t9
/* 063C */ nop
/* 0640 */ lw     $gp, 0x18($sp)
/* 0644 */ mtc1   $v0, $f4
/* 0648 */ addiu  $a0, $zero, -0xA
/* 064C */ lw     $at, GOT_ro($gp)
/* 0650 */ cvt.s.w $f6, $f4
/* 0654 */ lw     $t9, GOT_func_800155C4($gp)
/* 0658 */ lwc1   $f8, %lo(ro_15C)($at)
/* 065C */ addiu  $a1, $zero, 0xA
/* 0660 */ mul.s  $f10, $f6, $f8
/* 0664 */ jalr   $t9
/* 0668 */ swc1   $f10, 0x78($sp)
/* 066C */ lw     $gp, 0x18($sp)
/* 0670 */ mtc1   $v0, $f16
/* 0674 */ addiu  $a0, $zero, -0x4
/* 0678 */ lw     $at, GOT_ro($gp)
/* 067C */ cvt.s.w $f18, $f16
/* 0680 */ lw     $t9, GOT_func_800155C4($gp)
/* 0684 */ lwc1   $f4, %lo(ro_160)($at)
/* 0688 */ addiu  $a1, $zero, 0x4
/* 068C */ mul.s  $f12, $f18, $f4
/* 0690 */ jalr   $t9
/* 0694 */ swc1   $f12, 0x70($sp)
/* 0698 */ lw     $gp, 0x18($sp)
/* 069C */ mtc1   $v0, $f6
/* 06A0 */ addiu  $a0, $zero, 0xA
/* 06A4 */ lw     $at, GOT_ro($gp)
/* 06A8 */ cvt.s.w $f8, $f6
/* 06AC */ lw     $t9, GOT_func_800155C4($gp)
/* 06B0 */ lwc1   $f10, %lo(ro_164)($at)
/* 06B4 */ addiu  $a1, $zero, 0x32
/* 06B8 */ mul.s  $f16, $f8, $f10
/* 06BC */ jalr   $t9
/* 06C0 */ swc1   $f16, 0x74($sp)
/* 06C4 */ lw     $gp, 0x18($sp)
/* 06C8 */ mtc1   $v0, $f18
/* 06CC */ or     $a0, $zero, $zero
/* 06D0 */ lw     $at, GOT_ro($gp)
/* 06D4 */ cvt.s.w $f4, $f18
/* 06D8 */ lw     $t9, GOT_func_800155C4($gp)
/* 06DC */ lwc1   $f6, %lo(ro_168)($at)
/* 06E0 */ addiu  $a1, $zero, 0xA
/* 06E4 */ mul.s  $f8, $f4, $f6
/* 06E8 */ jalr   $t9
/* 06EC */ swc1   $f8, 0x88($sp)
/* 06F0 */ lui    $t2, 0x4018
/* 06F4 */ addiu  $t9, $v0, 0x50
/* 06F8 */ addiu  $t0, $zero, 0xFF
/* 06FC */ addiu  $t1, $zero, 0x8E
/* 0700 */ ori    $t2, $t2, 0x100
/* 0704 */ sw     $t9, 0x54($sp)
/* 0708 */ lw     $gp, 0x18($sp)
/* 070C */ sb     $t0, 0xAC($sp)
/* 0710 */ sh     $t1, 0x8E($sp)
/* 0714 */ b      .L362C
/* 0718 */ sw     $t2, 0x90($sp)
.L71C:
/* 071C */ bnez   $a2, .L748
/* 0720 */ lui    $at, 0x4170
/* 0724 */ lw     $v0, GOT_bss($gp)
/* 0728 */ addiu  $a2, $v0, %lo(bss_0)
/* 072C */ swc1   $f0, 0xC($a2)
/* 0730 */ swc1   $f0, 0x10($a2)
/* 0734 */ swc1   $f0, 0x14($a2)
/* 0738 */ swc1   $f2, 0x8($a2)
/* 073C */ sh     $zero, 0x0($a2)
/* 0740 */ sh     $zero, 0x2($a2)
/* 0744 */ sh     $zero, 0x4($a2)
.L748:
/* 0748 */ beql   $a2, $zero, .L768
/* 074C */ mtc1   $at, $f18
/* 0750 */ lwc1   $f10, 0xC($a2)
/* 0754 */ swc1   $f10, 0x84($sp)
/* 0758 */ lwc1   $f16, 0x10($a2)
/* 075C */ b      .L778
/* 0760 */ swc1   $f16, 0x80($sp)
/* 0764 */ mtc1   $at, $f18
.L768:
/* 0768 */ lui    $at, 0x4120
/* 076C */ mtc1   $at, $f4
/* 0770 */ swc1   $f18, 0x84($sp)
/* 0774 */ swc1   $f4, 0x80($sp)
.L778:
/* 0778 */ lw     $t9, GOT_func_800155C4($gp)
/* 077C */ addiu  $a0, $zero, 0x1E
/* 0780 */ addiu  $a1, $zero, 0x28
/* 0784 */ jalr   $t9
/* 0788 */ nop
/* 078C */ lw     $gp, 0x18($sp)
/* 0790 */ mtc1   $v0, $f6
/* 0794 */ addiu  $a0, $zero, -0xA
/* 0798 */ lw     $at, GOT_ro($gp)
/* 079C */ cvt.s.w $f8, $f6
/* 07A0 */ lw     $t9, GOT_func_800155C4($gp)
/* 07A4 */ lwc1   $f10, %lo(ro_16C)($at)
/* 07A8 */ addiu  $a1, $zero, 0xA
/* 07AC */ mul.s  $f16, $f8, $f10
/* 07B0 */ jalr   $t9
/* 07B4 */ swc1   $f16, 0x78($sp)
/* 07B8 */ lw     $gp, 0x18($sp)
/* 07BC */ mtc1   $v0, $f18
/* 07C0 */ addiu  $a0, $zero, -0x4
/* 07C4 */ lw     $at, GOT_ro($gp)
/* 07C8 */ cvt.s.w $f4, $f18
/* 07CC */ lw     $t9, GOT_func_800155C4($gp)
/* 07D0 */ lwc1   $f6, %lo(ro_170)($at)
/* 07D4 */ addiu  $a1, $zero, 0x4
/* 07D8 */ mul.s  $f12, $f4, $f6
/* 07DC */ jalr   $t9
/* 07E0 */ swc1   $f12, 0x70($sp)
/* 07E4 */ lw     $gp, 0x18($sp)
/* 07E8 */ mtc1   $v0, $f8
/* 07EC */ addiu  $a0, $zero, 0x28
/* 07F0 */ lw     $at, GOT_ro($gp)
/* 07F4 */ cvt.s.w $f10, $f8
/* 07F8 */ lw     $t9, GOT_func_800155C4($gp)
/* 07FC */ lwc1   $f16, %lo(ro_174)($at)
/* 0800 */ addiu  $a1, $zero, 0x32
/* 0804 */ mul.s  $f18, $f10, $f16
/* 0808 */ jalr   $t9
/* 080C */ swc1   $f18, 0x74($sp)
/* 0810 */ lw     $gp, 0x18($sp)
/* 0814 */ mtc1   $v0, $f4
/* 0818 */ or     $a0, $zero, $zero
/* 081C */ lw     $at, GOT_ro($gp)
/* 0820 */ cvt.s.w $f6, $f4
/* 0824 */ lw     $t9, GOT_func_800155C4($gp)
/* 0828 */ lwc1   $f8, %lo(ro_178)($at)
/* 082C */ addiu  $a1, $zero, 0x3C
/* 0830 */ mul.s  $f10, $f6, $f8
/* 0834 */ jalr   $t9
/* 0838 */ swc1   $f10, 0x88($sp)
/* 083C */ lui    $t7, 0x4200
/* 0840 */ addiu  $t3, $v0, 0x50
/* 0844 */ addiu  $t4, $zero, 0xFF
/* 0848 */ addiu  $t5, $zero, 0x8F
/* 084C */ lui    $t6, 0x20
/* 0850 */ ori    $t7, $t7, 0x100
/* 0854 */ sw     $t3, 0x54($sp)
/* 0858 */ lw     $gp, 0x18($sp)
/* 085C */ sb     $t4, 0xAC($sp)
/* 0860 */ sh     $t5, 0x8E($sp)
/* 0864 */ sw     $t6, 0x94($sp)
/* 0868 */ b      .L362C
/* 086C */ sw     $t7, 0x90($sp)
.L870:
/* 0870 */ lw     $at, GOT_ro($gp)
/* 0874 */ addiu  $t8, $zero, 0x4
/* 0878 */ lui    $t9, 0x48
/* 087C */ lwc1   $f16, %lo(ro_17C)($at)
/* 0880 */ addiu  $t0, $zero, 0x2
/* 0884 */ addiu  $t1, $zero, 0x64
/* 0888 */ addiu  $t2, $zero, 0x9B
/* 088C */ sw     $t8, 0x54($sp)
/* 0890 */ sw     $t9, 0x90($sp)
/* 0894 */ sw     $t0, 0x94($sp)
/* 0898 */ sh     $t1, 0x8E($sp)
/* 089C */ sb     $t2, 0xAC($sp)
/* 08A0 */ b      .L362C
/* 08A4 */ swc1   $f16, 0x88($sp)
.L8A8:
/* 08A8 */ lw     $at, GOT_ro($gp)
/* 08AC */ addiu  $t3, $zero, 0x4
/* 08B0 */ lui    $t4, 0x48
/* 08B4 */ lwc1   $f18, %lo(ro_180)($at)
/* 08B8 */ addiu  $t5, $zero, 0x2
/* 08BC */ addiu  $t6, $zero, 0x64
/* 08C0 */ addiu  $t7, $zero, 0xFF
/* 08C4 */ sw     $t3, 0x54($sp)
/* 08C8 */ sw     $t4, 0x90($sp)
/* 08CC */ sw     $t5, 0x94($sp)
/* 08D0 */ sh     $t6, 0x8E($sp)
/* 08D4 */ sb     $t7, 0xAC($sp)
/* 08D8 */ b      .L362C
/* 08DC */ swc1   $f18, 0x88($sp)
.L8E0:
/* 08E0 */ bnez   $a2, .L90C
/* 08E4 */ nop
/* 08E8 */ lw     $v0, GOT_bss($gp)
/* 08EC */ addiu  $a2, $v0, %lo(bss_0)
/* 08F0 */ swc1   $f0, 0xC($a2)
/* 08F4 */ swc1   $f0, 0x10($a2)
/* 08F8 */ swc1   $f0, 0x14($a2)
/* 08FC */ swc1   $f2, 0x8($a2)
/* 0900 */ sh     $zero, 0x0($a2)
/* 0904 */ sh     $zero, 0x2($a2)
/* 0908 */ sh     $zero, 0x4($a2)
.L90C:
/* 090C */ bnez   $a2, .L91C
/* 0910 */ nop
/* 0914 */ b      .L36F4
/* 0918 */ addiu  $v0, $zero, -0x1
.L91C:
/* 091C */ lw     $t9, GOT_func_800155C4($gp)
/* 0920 */ addiu  $a0, $zero, -0x14
/* 0924 */ addiu  $a1, $zero, 0x14
/* 0928 */ jalr   $t9
/* 092C */ sw     $a2, 0xB8($sp)
/* 0930 */ lw     $gp, 0x18($sp)
/* 0934 */ mtc1   $v0, $f4
/* 0938 */ addiu  $a0, $zero, 0x3E8
/* 093C */ lw     $at, GOT_ro($gp)
/* 0940 */ cvt.s.w $f6, $f4
/* 0944 */ lw     $t9, GOT_func_800155C4($gp)
/* 0948 */ lwc1   $f8, %lo(ro_184)($at)
/* 094C */ addiu  $a1, $zero, 0x4B0
/* 0950 */ mul.s  $f12, $f6, $f8
/* 0954 */ jalr   $t9
/* 0958 */ swc1   $f12, 0x70($sp)
/* 095C */ lw     $gp, 0x18($sp)
/* 0960 */ mtc1   $v0, $f10
/* 0964 */ addiu  $a0, $zero, -0x14
/* 0968 */ lw     $at, GOT_ro($gp)
/* 096C */ cvt.s.w $f16, $f10
/* 0970 */ lw     $t9, GOT_func_800155C4($gp)
/* 0974 */ lwc1   $f18, %lo(ro_188)($at)
/* 0978 */ addiu  $a1, $zero, 0x14
/* 097C */ mul.s  $f4, $f16, $f18
/* 0980 */ jalr   $t9
/* 0984 */ swc1   $f4, 0x74($sp)
/* 0988 */ lw     $gp, 0x18($sp)
/* 098C */ mtc1   $v0, $f6
/* 0990 */ addiu  $a0, $zero, 0x8
/* 0994 */ lw     $at, GOT_ro($gp)
/* 0998 */ cvt.s.w $f8, $f6
/* 099C */ lw     $t9, GOT_func_800155C4($gp)
/* 09A0 */ lwc1   $f10, %lo(ro_18C)($at)
/* 09A4 */ addiu  $a1, $zero, 0x14
/* 09A8 */ mul.s  $f16, $f8, $f10
/* 09AC */ jalr   $t9
/* 09B0 */ swc1   $f16, 0x78($sp)
/* 09B4 */ lw     $gp, 0x18($sp)
/* 09B8 */ mtc1   $v0, $f18
/* 09BC */ lw     $a2, 0xB8($sp)
/* 09C0 */ lw     $at, GOT_ro($gp)
/* 09C4 */ cvt.s.w $f4, $f18
/* 09C8 */ lwc1   $f10, 0x8($a2)
/* 09CC */ lwc1   $f6, %lo(ro_190)($at)
/* 09D0 */ lw     $t9, GOT_func_800155C4($gp)
/* 09D4 */ addiu  $a0, $zero, 0x64
/* 09D8 */ addiu  $a1, $zero, 0x78
/* 09DC */ mul.s  $f8, $f4, $f6
/* 09E0 */ nop
/* 09E4 */ mul.s  $f16, $f8, $f10
/* 09E8 */ jalr   $t9
/* 09EC */ swc1   $f16, 0x88($sp)
/* 09F0 */ lui    $t9, 0x40
/* 09F4 */ lui    $t8, 0x8018
/* 09F8 */ ori    $t9, $t9, 0x20
/* 09FC */ addiu  $t0, $zero, 0x60
/* 0A00 */ addiu  $t1, $zero, 0x7F
/* 0A04 */ ori    $t2, $zero, 0xFFFF
/* 0A08 */ ori    $a2, $zero, 0xFFFF
/* 0A0C */ addiu  $t3, $zero, 0x3CAF
/* 0A10 */ ori    $t4, $zero, 0xFFFF
/* 0A14 */ ori    $t5, $zero, 0xB1DF
/* 0A18 */ addiu  $t6, $zero, 0x3CAF
/* 0A1C */ lw     $gp, 0x18($sp)
/* 0A20 */ sw     $v0, 0x54($sp)
/* 0A24 */ sw     $t8, 0x90($sp)
/* 0A28 */ sw     $t9, 0x94($sp)
/* 0A2C */ sh     $t0, 0x8E($sp)
/* 0A30 */ sb     $t1, 0xAC($sp)
/* 0A34 */ sh     $t2, 0xA4($sp)
/* 0A38 */ sh     $t3, 0xA8($sp)
/* 0A3C */ sw     $t4, 0x98($sp)
/* 0A40 */ sw     $t5, 0x9C($sp)
/* 0A44 */ sw     $t6, 0xA0($sp)
/* 0A48 */ b      .L362C
/* 0A4C */ sh     $a2, 0xA6($sp)
.LA50:
/* 0A50 */ bnez   $a2, .LA7C
/* 0A54 */ nop
/* 0A58 */ lw     $v0, GOT_bss($gp)
/* 0A5C */ addiu  $a2, $v0, %lo(bss_0)
/* 0A60 */ swc1   $f0, 0xC($a2)
/* 0A64 */ swc1   $f0, 0x10($a2)
/* 0A68 */ swc1   $f0, 0x14($a2)
/* 0A6C */ swc1   $f2, 0x8($a2)
/* 0A70 */ sh     $zero, 0x0($a2)
/* 0A74 */ sh     $zero, 0x2($a2)
/* 0A78 */ sh     $zero, 0x4($a2)
.LA7C:
/* 0A7C */ bnel   $a2, $zero, .LA90
/* 0A80 */ lwc1   $f18, 0xC($a2)
/* 0A84 */ b      .L36F4
/* 0A88 */ addiu  $v0, $zero, -0x1
/* 0A8C */ lwc1   $f18, 0xC($a2)
.LA90:
/* 0A90 */ lui    $at, 0x41A0
/* 0A94 */ mtc1   $at, $f6
/* 0A98 */ swc1   $f18, 0x7C($sp)
/* 0A9C */ lwc1   $f4, 0x10($a2)
/* 0AA0 */ lw     $t9, GOT_func_800155C4($gp)
/* 0AA4 */ addiu  $a0, $zero, 0x14
/* 0AA8 */ add.s  $f8, $f4, $f6
/* 0AAC */ addiu  $a1, $zero, 0x1E
/* 0AB0 */ swc1   $f8, 0x80($sp)
/* 0AB4 */ lwc1   $f10, 0x14($a2)
/* 0AB8 */ jalr   $t9
/* 0ABC */ swc1   $f10, 0x84($sp)
/* 0AC0 */ lw     $gp, 0x18($sp)
/* 0AC4 */ mtc1   $v0, $f16
/* 0AC8 */ addiu  $a0, $zero, -0x14
/* 0ACC */ lw     $at, GOT_ro($gp)
/* 0AD0 */ cvt.s.w $f18, $f16
/* 0AD4 */ lw     $t9, GOT_func_800155C4($gp)
/* 0AD8 */ lwc1   $f4, %lo(ro_194)($at)
/* 0ADC */ addiu  $a1, $zero, 0x14
/* 0AE0 */ mul.s  $f6, $f18, $f4
/* 0AE4 */ jalr   $t9
/* 0AE8 */ swc1   $f6, 0x78($sp)
/* 0AEC */ lw     $gp, 0x18($sp)
/* 0AF0 */ mtc1   $v0, $f8
/* 0AF4 */ addiu  $a0, $zero, -0x14
/* 0AF8 */ lw     $at, GOT_ro($gp)
/* 0AFC */ cvt.s.w $f10, $f8
/* 0B00 */ lw     $t9, GOT_func_800155C4($gp)
/* 0B04 */ lwc1   $f16, %lo(ro_198)($at)
/* 0B08 */ addiu  $a1, $zero, 0x14
/* 0B0C */ mul.s  $f12, $f10, $f16
/* 0B10 */ jalr   $t9
/* 0B14 */ swc1   $f12, 0x70($sp)
/* 0B18 */ lw     $gp, 0x18($sp)
/* 0B1C */ mtc1   $v0, $f18
/* 0B20 */ lui    $at, 0x3F80
/* 0B24 */ mtc1   $at, $f2
/* 0B28 */ cvt.s.w $f4, $f18
/* 0B2C */ lw     $at, GOT_ro($gp)
/* 0B30 */ mtc1   $zero, $f0
/* 0B34 */ lw     $v1, 0xB0($sp)
/* 0B38 */ lwc1   $f6, %lo(ro_19C)($at)
/* 0B3C */ swc1   $f2, 0x38($sp)
/* 0B40 */ swc1   $f0, 0x3C($sp)
/* 0B44 */ mul.s  $f8, $f4, $f6
/* 0B48 */ swc1   $f0, 0x40($sp)
/* 0B4C */ swc1   $f0, 0x44($sp)
/* 0B50 */ addiu  $a0, $sp, 0x30
/* 0B54 */ addiu  $a1, $sp, 0x70
/* 0B58 */ swc1   $f8, 0x74($sp)
/* 0B5C */ lh     $t7, 0x4($v1)
/* 0B60 */ sh     $t7, 0x34($sp)
/* 0B64 */ lh     $t8, 0x2($v1)
/* 0B68 */ sh     $t8, 0x32($sp)
/* 0B6C */ lh     $t9, 0x0($v1)
/* 0B70 */ sh     $t9, 0x30($sp)
/* 0B74 */ lw     $t9, GOT_func_80015DAC($gp)
/* 0B78 */ jalr   $t9
/* 0B7C */ nop
/* 0B80 */ lw     $gp, 0x18($sp)
/* 0B84 */ lui    $t4, 0x200
/* 0B88 */ addiu  $t0, $zero, 0x32
/* 0B8C */ lw     $at, GOT_ro($gp)
/* 0B90 */ addiu  $t1, $zero, 0xFF
/* 0B94 */ addiu  $t2, $zero, 0x167
/* 0B98 */ lwc1   $f10, %lo(ro_1A0)($at)
/* 0B9C */ lui    $t3, 0x20
/* 0BA0 */ ori    $t4, $t4, 0x110
/* 0BA4 */ sw     $t0, 0x54($sp)
/* 0BA8 */ sb     $t1, 0xAC($sp)
/* 0BAC */ sh     $t2, 0x8E($sp)
/* 0BB0 */ sw     $t3, 0x94($sp)
/* 0BB4 */ sw     $t4, 0x90($sp)
/* 0BB8 */ b      .L362C
/* 0BBC */ swc1   $f10, 0x88($sp)
.LBC0:
/* 0BC0 */ bnez   $a2, .LBEC
/* 0BC4 */ nop
/* 0BC8 */ lw     $v0, GOT_bss($gp)
/* 0BCC */ addiu  $a2, $v0, %lo(bss_0)
/* 0BD0 */ swc1   $f0, 0xC($a2)
/* 0BD4 */ swc1   $f0, 0x10($a2)
/* 0BD8 */ swc1   $f0, 0x14($a2)
/* 0BDC */ swc1   $f2, 0x8($a2)
/* 0BE0 */ sh     $zero, 0x0($a2)
/* 0BE4 */ sh     $zero, 0x2($a2)
/* 0BE8 */ sh     $zero, 0x4($a2)
.LBEC:
/* 0BEC */ bnel   $a2, $zero, .LC00
/* 0BF0 */ lwc1   $f16, 0xC($a2)
/* 0BF4 */ b      .L36F4
/* 0BF8 */ addiu  $v0, $zero, -0x1
/* 0BFC */ lwc1   $f16, 0xC($a2)
.LC00:
/* 0C00 */ lui    $at, 0x41A0
/* 0C04 */ mtc1   $at, $f4
/* 0C08 */ swc1   $f16, 0x7C($sp)
/* 0C0C */ lwc1   $f18, 0x10($a2)
/* 0C10 */ lw     $t9, GOT_func_800155C4($gp)
/* 0C14 */ addiu  $a0, $zero, 0x14
/* 0C18 */ add.s  $f6, $f18, $f4
/* 0C1C */ addiu  $a1, $zero, 0x1E
/* 0C20 */ swc1   $f6, 0x80($sp)
/* 0C24 */ lwc1   $f8, 0x14($a2)
/* 0C28 */ jalr   $t9
/* 0C2C */ swc1   $f8, 0x84($sp)
/* 0C30 */ lw     $gp, 0x18($sp)
/* 0C34 */ mtc1   $v0, $f10
/* 0C38 */ addiu  $a0, $zero, -0x14
/* 0C3C */ lw     $at, GOT_ro($gp)
/* 0C40 */ cvt.s.w $f16, $f10
/* 0C44 */ lw     $t9, GOT_func_800155C4($gp)
/* 0C48 */ lwc1   $f18, %lo(ro_1A4)($at)
/* 0C4C */ addiu  $a1, $zero, 0x14
/* 0C50 */ mul.s  $f4, $f16, $f18
/* 0C54 */ jalr   $t9
/* 0C58 */ swc1   $f4, 0x78($sp)
/* 0C5C */ lw     $gp, 0x18($sp)
/* 0C60 */ mtc1   $v0, $f6
/* 0C64 */ addiu  $a0, $zero, 0x2
/* 0C68 */ lw     $at, GOT_ro($gp)
/* 0C6C */ cvt.s.w $f8, $f6
/* 0C70 */ lw     $t9, GOT_func_800155C4($gp)
/* 0C74 */ lwc1   $f10, %lo(ro_1A8)($at)
/* 0C78 */ addiu  $a1, $zero, 0x6
/* 0C7C */ mul.s  $f12, $f8, $f10
/* 0C80 */ jalr   $t9
/* 0C84 */ swc1   $f12, 0x70($sp)
/* 0C88 */ lw     $gp, 0x18($sp)
/* 0C8C */ mtc1   $v0, $f16
/* 0C90 */ lui    $at, 0x3F80
/* 0C94 */ mtc1   $at, $f2
/* 0C98 */ cvt.s.w $f18, $f16
/* 0C9C */ lw     $at, GOT_ro($gp)
/* 0CA0 */ mtc1   $zero, $f0
/* 0CA4 */ lw     $v1, 0xB0($sp)
/* 0CA8 */ lwc1   $f4, %lo(ro_1AC)($at)
/* 0CAC */ swc1   $f2, 0x38($sp)
/* 0CB0 */ swc1   $f0, 0x3C($sp)
/* 0CB4 */ mul.s  $f6, $f18, $f4
/* 0CB8 */ swc1   $f0, 0x40($sp)
/* 0CBC */ swc1   $f0, 0x44($sp)
/* 0CC0 */ lw     $t9, GOT_func_80015DAC($gp)
/* 0CC4 */ addiu  $a0, $sp, 0x30
/* 0CC8 */ addiu  $a1, $sp, 0x70
/* 0CCC */ swc1   $f6, 0x74($sp)
/* 0CD0 */ lh     $t5, 0x4($v1)
/* 0CD4 */ sh     $t5, 0x34($sp)
/* 0CD8 */ lh     $t6, 0x2($v1)
/* 0CDC */ sh     $t6, 0x32($sp)
/* 0CE0 */ lh     $t7, 0x0($v1)
/* 0CE4 */ jalr   $t9
/* 0CE8 */ sh     $t7, 0x30($sp)
/* 0CEC */ lw     $gp, 0x18($sp)
/* 0CF0 */ addiu  $a0, $zero, 0x8
/* 0CF4 */ addiu  $a1, $zero, 0x14
/* 0CF8 */ lw     $t9, GOT_func_800155C4($gp)
/* 0CFC */ jalr   $t9
/* 0D00 */ nop
/* 0D04 */ lw     $gp, 0x18($sp)
/* 0D08 */ mtc1   $v0, $f8
/* 0D0C */ addiu  $a0, $zero, 0x3C
/* 0D10 */ lw     $at, GOT_ro($gp)
/* 0D14 */ cvt.s.w $f10, $f8
/* 0D18 */ lw     $t9, GOT_func_800155C4($gp)
/* 0D1C */ lwc1   $f16, %lo(ro_1B0)($at)
/* 0D20 */ addiu  $a1, $zero, 0x78
/* 0D24 */ mul.s  $f18, $f10, $f16
/* 0D28 */ jalr   $t9
/* 0D2C */ swc1   $f18, 0x88($sp)
/* 0D30 */ lui    $t9, 0x140
/* 0D34 */ lui    $t8, 0x8018
/* 0D38 */ ori    $t9, $t9, 0x20
/* 0D3C */ addiu  $t0, $zero, 0x162
/* 0D40 */ addiu  $t1, $zero, 0x7F
/* 0D44 */ ori    $t2, $zero, 0xFFFF
/* 0D48 */ ori    $a2, $zero, 0xFFFF
/* 0D4C */ ori    $t3, $zero, 0xFFFF
/* 0D50 */ addiu  $t4, $zero, 0x3CAF
/* 0D54 */ addiu  $t5, $zero, 0x3CAF
/* 0D58 */ addiu  $t6, $zero, 0x3CAF
/* 0D5C */ lw     $gp, 0x18($sp)
/* 0D60 */ sw     $v0, 0x54($sp)
/* 0D64 */ sw     $t8, 0x90($sp)
/* 0D68 */ sw     $t9, 0x94($sp)
/* 0D6C */ sh     $t0, 0x8E($sp)
/* 0D70 */ sb     $t1, 0xAC($sp)
/* 0D74 */ sh     $t2, 0xA4($sp)
/* 0D78 */ sh     $t3, 0xA8($sp)
/* 0D7C */ sw     $t4, 0x98($sp)
/* 0D80 */ sw     $t5, 0x9C($sp)
/* 0D84 */ sw     $t6, 0xA0($sp)
/* 0D88 */ b      .L362C
/* 0D8C */ sh     $a2, 0xA6($sp)
.LD90:
/* 0D90 */ lw     $t9, GOT_func_800155C4($gp)
/* 0D94 */ addiu  $a0, $zero, -0x14
/* 0D98 */ addiu  $a1, $zero, 0x14
/* 0D9C */ jalr   $t9
/* 0DA0 */ nop
/* 0DA4 */ lw     $gp, 0x18($sp)
/* 0DA8 */ mtc1   $v0, $f4
/* 0DAC */ mtc1   $zero, $f0
/* 0DB0 */ lw     $at, GOT_ro($gp)
/* 0DB4 */ cvt.s.w $f6, $f4
/* 0DB8 */ lw     $t9, GOT_func_800155C4($gp)
/* 0DBC */ lwc1   $f8, %lo(ro_1B4)($at)
/* 0DC0 */ addiu  $a0, $zero, -0x190
/* 0DC4 */ addiu  $a1, $zero, 0x190
/* 0DC8 */ swc1   $f0, 0x80($sp)
/* 0DCC */ mul.s  $f10, $f6, $f8
/* 0DD0 */ jalr   $t9
/* 0DD4 */ swc1   $f10, 0x84($sp)
/* 0DD8 */ lw     $gp, 0x18($sp)
/* 0DDC */ mtc1   $v0, $f16
/* 0DE0 */ addiu  $a0, $zero, 0xA
/* 0DE4 */ lw     $at, GOT_ro($gp)
/* 0DE8 */ cvt.s.w $f18, $f16
/* 0DEC */ lw     $t9, GOT_func_800155C4($gp)
/* 0DF0 */ lwc1   $f4, %lo(ro_1B8)($at)
/* 0DF4 */ addiu  $a1, $zero, 0xE
/* 0DF8 */ mul.s  $f6, $f18, $f4
/* 0DFC */ jalr   $t9
/* 0E00 */ swc1   $f6, 0x7C($sp)
/* 0E04 */ lw     $gp, 0x18($sp)
/* 0E08 */ mtc1   $v0, $f8
/* 0E0C */ addiu  $a0, $zero, 0x14A
/* 0E10 */ lw     $at, GOT_ro($gp)
/* 0E14 */ cvt.s.w $f10, $f8
/* 0E18 */ lw     $t9, GOT_func_800155C4($gp)
/* 0E1C */ lwc1   $f16, %lo(ro_1BC)($at)
/* 0E20 */ lw     $at, GOT_ro($gp)
/* 0E24 */ addiu  $a1, $zero, 0x17C
/* 0E28 */ mul.s  $f18, $f10, $f16
/* 0E2C */ lwc1   $f4, %lo(ro_1C0)($at)
/* 0E30 */ swc1   $f4, 0x88($sp)
/* 0E34 */ jalr   $t9
/* 0E38 */ swc1   $f18, 0x74($sp)
/* 0E3C */ lui    $t8, 0x8048
/* 0E40 */ addiu  $t7, $zero, 0xFF
/* 0E44 */ ori    $t8, $t8, 0x208
/* 0E48 */ addiu  $t9, $zero, 0x47
/* 0E4C */ addiu  $t0, $zero, 0x39F
/* 0E50 */ lw     $gp, 0x18($sp)
/* 0E54 */ sw     $v0, 0x54($sp)
/* 0E58 */ sb     $t7, 0xAC($sp)
/* 0E5C */ sw     $t8, 0x90($sp)
/* 0E60 */ sh     $t9, 0x8E($sp)
/* 0E64 */ b      .L362C
/* 0E68 */ sw     $t0, 0x50($sp)
.LE6C:
/* 0E6C */ lw     $t9, GOT_func_800155C4($gp)
/* 0E70 */ addiu  $a0, $zero, 0xA
/* 0E74 */ addiu  $a1, $zero, 0xE
/* 0E78 */ jalr   $t9
/* 0E7C */ nop
/* 0E80 */ lw     $gp, 0x18($sp)
/* 0E84 */ mtc1   $v0, $f6
/* 0E88 */ addiu  $t1, $zero, 0x1
/* 0E8C */ lw     $at, GOT_ro($gp)
/* 0E90 */ cvt.s.w $f8, $f6
/* 0E94 */ addiu  $t2, $zero, 0x23
/* 0E98 */ lwc1   $f10, %lo(ro_1C4)($at)
/* 0E9C */ lw     $at, GOT_ro($gp)
/* 0EA0 */ addiu  $t3, $zero, 0x2
/* 0EA4 */ addiu  $t4, $zero, 0x64
/* 0EA8 */ mul.s  $f16, $f8, $f10
/* 0EAC */ lwc1   $f18, %lo(ro_1C8)($at)
/* 0EB0 */ sw     $t1, 0x54($sp)
/* 0EB4 */ sb     $t2, 0xAC($sp)
/* 0EB8 */ sw     $t3, 0x94($sp)
/* 0EBC */ sh     $t4, 0x8E($sp)
/* 0EC0 */ swc1   $f18, 0x88($sp)
/* 0EC4 */ b      .L362C
/* 0EC8 */ swc1   $f16, 0x74($sp)
.LECC:
/* 0ECC */ lw     $at, GOT_ro($gp)
/* 0ED0 */ addiu  $t5, $zero, 0xFF
/* 0ED4 */ addiu  $t6, $zero, 0x12C
/* 0ED8 */ lwc1   $f4, %lo(ro_1CC)($at)
/* 0EDC */ lui    $t7, 0x48
/* 0EE0 */ addiu  $t8, $zero, 0x200
/* 0EE4 */ addiu  $t9, $zero, 0x17C
/* 0EE8 */ sb     $t5, 0xAC($sp)
/* 0EEC */ sw     $t6, 0x54($sp)
/* 0EF0 */ sw     $t7, 0x90($sp)
/* 0EF4 */ sw     $t8, 0x94($sp)
/* 0EF8 */ sh     $t9, 0x8E($sp)
/* 0EFC */ b      .L362C
/* 0F00 */ swc1   $f4, 0x88($sp)
.LF04:
/* 0F04 */ lw     $at, GOT_ro($gp)
/* 0F08 */ addiu  $t0, $zero, 0xFF
/* 0F0C */ addiu  $t1, $zero, 0x12C
/* 0F10 */ lwc1   $f6, %lo(ro_1D0)($at)
/* 0F14 */ lui    $t2, 0x48
/* 0F18 */ addiu  $t3, $zero, 0x17C
/* 0F1C */ sb     $t0, 0xAC($sp)
/* 0F20 */ sw     $t1, 0x54($sp)
/* 0F24 */ sw     $t2, 0x90($sp)
/* 0F28 */ sh     $t3, 0x8E($sp)
/* 0F2C */ b      .L362C
/* 0F30 */ swc1   $f6, 0x88($sp)
.LF34:
/* 0F34 */ lw     $at, GOT_ro($gp)
/* 0F38 */ addiu  $t4, $zero, 0x37
/* 0F3C */ addiu  $t5, $zero, 0x12C
/* 0F40 */ lwc1   $f8, %lo(ro_1D4)($at)
/* 0F44 */ lui    $t6, 0x48
/* 0F48 */ addiu  $t7, $zero, 0x17C
/* 0F4C */ sb     $t4, 0xAC($sp)
/* 0F50 */ sw     $t5, 0x54($sp)
/* 0F54 */ sw     $t6, 0x90($sp)
/* 0F58 */ sh     $t7, 0x8E($sp)
/* 0F5C */ b      .L362C
/* 0F60 */ swc1   $f8, 0x88($sp)
.LF64:
/* 0F64 */ lw     $at, GOT_ro($gp)
/* 0F68 */ lui    $t0, 0x48
/* 0F6C */ addiu  $t8, $zero, 0x87
/* 0F70 */ lwc1   $f10, %lo(ro_1D8)($at)
/* 0F74 */ addiu  $t9, $zero, 0x1E
/* 0F78 */ ori    $t0, $t0, 0x200
/* 0F7C */ addiu  $t1, $zero, 0x2000
/* 0F80 */ addiu  $t2, $zero, 0x17C
/* 0F84 */ sb     $t8, 0xAC($sp)
/* 0F88 */ sw     $t9, 0x54($sp)
/* 0F8C */ sw     $t0, 0x90($sp)
/* 0F90 */ sw     $t1, 0x94($sp)
/* 0F94 */ sh     $t2, 0x8E($sp)
/* 0F98 */ b      .L362C
/* 0F9C */ swc1   $f10, 0x88($sp)
.LFA0:
/* 0FA0 */ bnez   $a2, .LFCC
/* 0FA4 */ addiu  $t5, $zero, 0xFF
/* 0FA8 */ lw     $v0, GOT_bss($gp)
/* 0FAC */ addiu  $a2, $v0, %lo(bss_0)
/* 0FB0 */ swc1   $f0, 0xC($a2)
/* 0FB4 */ swc1   $f0, 0x10($a2)
/* 0FB8 */ swc1   $f0, 0x14($a2)
/* 0FBC */ swc1   $f2, 0x8($a2)
/* 0FC0 */ sh     $zero, 0x0($a2)
/* 0FC4 */ sh     $zero, 0x2($a2)
/* 0FC8 */ sh     $zero, 0x4($a2)
.LFCC:
/* 0FCC */ sh     $zero, 0x5A($sp)
/* 0FD0 */ sh     $zero, 0x58($sp)
/* 0FD4 */ swc1   $f0, 0x64($sp)
/* 0FD8 */ swc1   $f0, 0x68($sp)
/* 0FDC */ swc1   $f0, 0x6C($sp)
/* 0FE0 */ beqz   $a2, .L101C
/* 0FE4 */ swc1   $f2, 0x60($sp)
/* 0FE8 */ lwc1   $f16, 0xC($a2)
/* 0FEC */ lui    $at, 0x4140
/* 0FF0 */ mtc1   $at, $f4
/* 0FF4 */ swc1   $f16, 0x7C($sp)
/* 0FF8 */ lwc1   $f18, 0x10($a2)
/* 0FFC */ add.s  $f6, $f18, $f4
/* 1000 */ swc1   $f6, 0x80($sp)
/* 1004 */ lwc1   $f8, 0x14($a2)
/* 1008 */ swc1   $f8, 0x84($sp)
/* 100C */ lh     $t3, 0x0($a2)
/* 1010 */ sh     $t3, 0x58($sp)
/* 1014 */ lh     $t4, 0x4($a2)
/* 1018 */ sh     $t4, 0x5C($sp)
.L101C:
/* 101C */ lw     $at, GOT_ro($gp)
/* 1020 */ lw     $t9, GOT_func_800155C4($gp)
/* 1024 */ sb     $t5, 0xAC($sp)
/* 1028 */ lwc1   $f10, %lo(ro_1DC)($at)
/* 102C */ or     $a0, $zero, $zero
/* 1030 */ addiu  $a1, $zero, 0xA
/* 1034 */ jalr   $t9
/* 1038 */ swc1   $f10, 0x88($sp)
/* 103C */ lui    $t7, 0x610
/* 1040 */ addiu  $t6, $v0, 0x3C
/* 1044 */ ori    $t7, $t7, 0x100
/* 1048 */ lui    $t8, 0x200
/* 104C */ addiu  $t9, $zero, 0x64
/* 1050 */ sw     $t6, 0x54($sp)
/* 1054 */ lw     $gp, 0x18($sp)
/* 1058 */ sw     $t7, 0x90($sp)
/* 105C */ sw     $t8, 0x94($sp)
/* 1060 */ b      .L362C
/* 1064 */ sh     $t9, 0x8E($sp)
.L1068:
/* 1068 */ lw     $t9, GOT_func_800155C4($gp)
/* 106C */ addiu  $a0, $zero, -0x258
/* 1070 */ addiu  $a1, $zero, 0x258
/* 1074 */ jalr   $t9
/* 1078 */ nop
/* 107C */ lw     $gp, 0x18($sp)
/* 1080 */ mtc1   $v0, $f16
/* 1084 */ addiu  $a0, $zero, -0x258
/* 1088 */ lw     $at, GOT_ro($gp)
/* 108C */ cvt.s.w $f18, $f16
/* 1090 */ lw     $t9, GOT_func_800155C4($gp)
/* 1094 */ lwc1   $f4, %lo(ro_1E0)($at)
/* 1098 */ addiu  $a1, $zero, 0x258
/* 109C */ mul.s  $f6, $f18, $f4
/* 10A0 */ jalr   $t9
/* 10A4 */ swc1   $f6, 0x7C($sp)
/* 10A8 */ lw     $gp, 0x18($sp)
/* 10AC */ mtc1   $v0, $f8
/* 10B0 */ addiu  $a0, $zero, 0x320
/* 10B4 */ lw     $at, GOT_ro($gp)
/* 10B8 */ cvt.s.w $f10, $f8
/* 10BC */ lw     $t9, GOT_func_800155C4($gp)
/* 10C0 */ lwc1   $f16, %lo(ro_1E4)($at)
/* 10C4 */ addiu  $a1, $zero, 0x4B0
/* 10C8 */ mul.s  $f18, $f10, $f16
/* 10CC */ jalr   $t9
/* 10D0 */ swc1   $f18, 0x84($sp)
/* 10D4 */ lw     $gp, 0x18($sp)
/* 10D8 */ mtc1   $v0, $f4
/* 10DC */ lui    $t2, 0x8008
/* 10E0 */ lw     $at, GOT_ro($gp)
/* 10E4 */ cvt.s.w $f6, $f4
/* 10E8 */ addiu  $t0, $zero, 0xB4
/* 10EC */ lwc1   $f8, %lo(ro_1E8)($at)
/* 10F0 */ lw     $at, GOT_ro($gp)
/* 10F4 */ addiu  $t1, $zero, 0xFF
/* 10F8 */ ori    $t2, $t2, 0x110
/* 10FC */ mul.s  $f10, $f6, $f8
/* 1100 */ lwc1   $f16, %lo(ro_1EC)($at)
/* 1104 */ lui    $t3, 0x200
/* 1108 */ addiu  $t4, $zero, 0x398
/* 110C */ addiu  $t5, $zero, 0x47
/* 1110 */ sw     $t0, 0x54($sp)
/* 1114 */ sb     $t1, 0xAC($sp)
/* 1118 */ swc1   $f10, 0x74($sp)
/* 111C */ sw     $t2, 0x90($sp)
/* 1120 */ sw     $t3, 0x94($sp)
/* 1124 */ sw     $t4, 0x50($sp)
/* 1128 */ sh     $t5, 0x8E($sp)
/* 112C */ b      .L362C
/* 1130 */ swc1   $f16, 0x88($sp)
.L1134:
/* 1134 */ lw     $at, GOT_ro($gp)
/* 1138 */ lui    $t8, 0x8
/* 113C */ addiu  $t6, $zero, 0x1E
/* 1140 */ lwc1   $f18, %lo(ro_1F0)($at)
/* 1144 */ addiu  $t7, $zero, 0xFF
/* 1148 */ ori    $t8, $t8, 0x210
/* 114C */ lui    $t9, 0x200
/* 1150 */ addiu  $t0, $zero, 0x47
/* 1154 */ sw     $t6, 0x54($sp)
/* 1158 */ sb     $t7, 0xAC($sp)
/* 115C */ sw     $t8, 0x90($sp)
/* 1160 */ sw     $t9, 0x94($sp)
/* 1164 */ sh     $t0, 0x8E($sp)
/* 1168 */ b      .L362C
/* 116C */ swc1   $f18, 0x88($sp)
.L1170:
/* 1170 */ lw     $at, GOT_ro($gp)
/* 1174 */ lui    $t3, 0x810
/* 1178 */ addiu  $t1, $zero, 0xFF
/* 117C */ lwc1   $f4, %lo(ro_1F4)($at)
/* 1180 */ addiu  $t2, $zero, 0x73
/* 1184 */ ori    $t3, $t3, 0x110
/* 1188 */ lui    $t4, 0x200
/* 118C */ addiu  $t5, $zero, 0x77
/* 1190 */ sb     $t1, 0xAC($sp)
/* 1194 */ sw     $t2, 0x54($sp)
/* 1198 */ sw     $t3, 0x90($sp)
/* 119C */ sw     $t4, 0x94($sp)
/* 11A0 */ sh     $t5, 0x8E($sp)
/* 11A4 */ b      .L362C
/* 11A8 */ swc1   $f4, 0x88($sp)
.L11AC:
/* 11AC */ lw     $at, GOT_ro($gp)
/* 11B0 */ lw     $t1, GOT_D_8008C9B4($gp)
/* 11B4 */ addiu  $t6, $zero, 0xFF
/* 11B8 */ lwc1   $f6, %lo(ro_1F8)($at)
/* 11BC */ lw     $t1, 0x0($t1)
/* 11C0 */ addiu  $t7, $zero, 0xA
/* 11C4 */ lui    $t8, 0x48
/* 11C8 */ addiu  $t9, $zero, 0x202
/* 11CC */ addiu  $t0, $zero, 0x26C
/* 11D0 */ sb     $t6, 0xAC($sp)
/* 11D4 */ sw     $t7, 0x54($sp)
/* 11D8 */ sw     $t8, 0x90($sp)
/* 11DC */ sw     $t9, 0x94($sp)
/* 11E0 */ sh     $t0, 0x8E($sp)
/* 11E4 */ swc1   $f6, 0x88($sp)
/* 11E8 */ lw     $t2, 0x0($t1)
/* 11EC */ addiu  $a0, $sp, 0x4C
/* 11F0 */ or     $a1, $zero, $zero
/* 11F4 */ lw     $t9, 0x8($t2)  # D_8008C9B4[1]
/* 11F8 */ jalr   $t9
/* 11FC */ nop
/* 1200 */ lw     $gp, 0x18($sp)
/* 1204 */ addiu  $t3, $zero, 0xFF
/* 1208 */ addiu  $t4, $zero, 0xA
/* 120C */ lw     $at, GOT_ro($gp)
/* 1210 */ lw     $t8, GOT_D_8008C9B4($gp)
/* 1214 */ lui    $t5, 0x48
/* 1218 */ lwc1   $f8, %lo(ro_1FC)($at)
/* 121C */ lw     $t8, 0x0($t8)
/* 1220 */ addiu  $t6, $zero, 0x2
/* 1224 */ addiu  $t7, $zero, 0x528
/* 1228 */ sb     $t3, 0xAC($sp)
/* 122C */ sw     $t4, 0x54($sp)
/* 1230 */ sw     $t5, 0x90($sp)
/* 1234 */ sw     $t6, 0x94($sp)
/* 1238 */ sh     $t7, 0x8E($sp)
/* 123C */ swc1   $f8, 0x88($sp)
/* 1240 */ lw     $t0, 0x0($t8)
/* 1244 */ addiu  $a0, $sp, 0x4C
/* 1248 */ or     $a1, $zero, $zero
/* 124C */ lw     $t9, 0x8($t0)  # D_8008C9B4[1]
/* 1250 */ jalr   $t9
/* 1254 */ nop
/* 1258 */ lw     $gp, 0x18($sp)
/* 125C */ addiu  $t1, $zero, 0x37
/* 1260 */ addiu  $t2, $zero, 0xA
/* 1264 */ lw     $at, GOT_ro($gp)
/* 1268 */ lw     $t6, GOT_D_8008C9B4($gp)
/* 126C */ lui    $t3, 0x48
/* 1270 */ lwc1   $f10, %lo(ro_200)($at)
/* 1274 */ lw     $t6, 0x0($t6)
/* 1278 */ addiu  $t4, $zero, 0x2
/* 127C */ addiu  $t5, $zero, 0x528
/* 1280 */ sb     $t1, 0xAC($sp)
/* 1284 */ sw     $t2, 0x54($sp)
/* 1288 */ sw     $t3, 0x90($sp)
/* 128C */ sw     $t4, 0x94($sp)
/* 1290 */ sh     $t5, 0x8E($sp)
/* 1294 */ swc1   $f10, 0x88($sp)
/* 1298 */ lw     $t7, 0x0($t6)
/* 129C */ addiu  $a0, $sp, 0x4C
/* 12A0 */ or     $a1, $zero, $zero
/* 12A4 */ lw     $t9, 0x8($t7)  # D_8008C9B4[1]
/* 12A8 */ jalr   $t9
/* 12AC */ nop
/* 12B0 */ lw     $gp, 0x18($sp)
/* 12B4 */ lui    $t1, 0x48
/* 12B8 */ addiu  $t8, $zero, 0x87
/* 12BC */ lw     $at, GOT_ro($gp)
/* 12C0 */ addiu  $t0, $zero, 0xA
/* 12C4 */ ori    $t1, $t1, 0x200
/* 12C8 */ lwc1   $f16, %lo(ro_204)($at)
/* 12CC */ addiu  $t2, $zero, 0x2002
/* 12D0 */ addiu  $t3, $zero, 0x528
/* 12D4 */ sb     $t8, 0xAC($sp)
/* 12D8 */ sw     $t0, 0x54($sp)
/* 12DC */ sw     $t1, 0x90($sp)
/* 12E0 */ sw     $t2, 0x94($sp)
/* 12E4 */ sh     $t3, 0x8E($sp)
/* 12E8 */ b      .L362C
/* 12EC */ swc1   $f16, 0x88($sp)
.L12F0:
/* 12F0 */ lw     $t9, GOT_func_800155C4($gp)
/* 12F4 */ addiu  $a0, $zero, -0x384
/* 12F8 */ addiu  $a1, $zero, 0x384
/* 12FC */ jalr   $t9
/* 1300 */ nop
/* 1304 */ lw     $gp, 0x18($sp)
/* 1308 */ mtc1   $v0, $f18
/* 130C */ addiu  $a0, $zero, -0x384
/* 1310 */ lw     $at, GOT_ro($gp)
/* 1314 */ cvt.s.w $f4, $f18
/* 1318 */ lw     $t9, GOT_func_800155C4($gp)
/* 131C */ lwc1   $f6, %lo(ro_208)($at)
/* 1320 */ addiu  $a1, $zero, 0x384
/* 1324 */ mul.s  $f12, $f4, $f6
/* 1328 */ jalr   $t9
/* 132C */ swc1   $f12, 0x70($sp)
/* 1330 */ lw     $gp, 0x18($sp)
/* 1334 */ mtc1   $v0, $f8
/* 1338 */ addiu  $t4, $zero, 0xFF
/* 133C */ lw     $at, GOT_ro($gp)
/* 1340 */ cvt.s.w $f10, $f8
/* 1344 */ addiu  $t5, $zero, 0x3C
/* 1348 */ lwc1   $f0, %lo(ro_20C)($at)
/* 134C */ lw     $at, GOT_ro($gp)
/* 1350 */ addiu  $t6, $zero, 0x110
/* 1354 */ addiu  $t7, $zero, 0x100
/* 1358 */ mul.s  $f16, $f10, $f0
/* 135C */ lwc1   $f18, %lo(ro_210)($at)
/* 1360 */ addiu  $t9, $zero, 0xE4
/* 1364 */ sb     $t4, 0xAC($sp)
/* 1368 */ sw     $t5, 0x54($sp)
/* 136C */ sw     $t6, 0x90($sp)
/* 1370 */ sw     $t7, 0x94($sp)
/* 1374 */ swc1   $f16, 0x78($sp)
/* 1378 */ sh     $t9, 0x8E($sp)
/* 137C */ b      .L362C
/* 1380 */ swc1   $f18, 0x88($sp)
.L1384:
/* 1384 */ lw     $t9, GOT_func_800155C4($gp)
/* 1388 */ addiu  $a0, $zero, -0xC8
/* 138C */ addiu  $a1, $zero, 0xC8
/* 1390 */ jalr   $t9
/* 1394 */ nop
/* 1398 */ lw     $gp, 0x18($sp)
/* 139C */ mtc1   $v0, $f4
/* 13A0 */ addiu  $a0, $zero, -0xC8
/* 13A4 */ lw     $at, GOT_ro($gp)
/* 13A8 */ cvt.s.w $f6, $f4
/* 13AC */ lw     $t9, GOT_func_800155C4($gp)
/* 13B0 */ lwc1   $f8, %lo(ro_214)($at)
/* 13B4 */ addiu  $a1, $zero, 0xC8
/* 13B8 */ mul.s  $f10, $f6, $f8
/* 13BC */ jalr   $t9
/* 13C0 */ swc1   $f10, 0x7C($sp)
/* 13C4 */ lw     $gp, 0x18($sp)
/* 13C8 */ mtc1   $v0, $f16
/* 13CC */ addiu  $a0, $zero, 0x12C
/* 13D0 */ lw     $at, GOT_ro($gp)
/* 13D4 */ cvt.s.w $f18, $f16
/* 13D8 */ lw     $t9, GOT_func_800155C4($gp)
/* 13DC */ lwc1   $f4, %lo(ro_218)($at)
/* 13E0 */ addiu  $a1, $zero, 0x190
/* 13E4 */ mul.s  $f6, $f18, $f4
/* 13E8 */ jalr   $t9
/* 13EC */ swc1   $f6, 0x80($sp)
/* 13F0 */ lw     $gp, 0x18($sp)
/* 13F4 */ mtc1   $v0, $f8
/* 13F8 */ lui    $t1, 0x48
/* 13FC */ lw     $at, GOT_ro($gp)
/* 1400 */ cvt.s.w $f10, $f8
/* 1404 */ addiu  $t8, $zero, 0xFF
/* 1408 */ lwc1   $f0, %lo(ro_21C)($at)
/* 140C */ addiu  $t0, $zero, 0x8C
/* 1410 */ ori    $t1, $t1, 0x100
/* 1414 */ addiu  $t2, $zero, 0x528
/* 1418 */ mul.s  $f16, $f10, $f0
/* 141C */ sb     $t8, 0xAC($sp)
/* 1420 */ sw     $t0, 0x54($sp)
/* 1424 */ sw     $t1, 0x90($sp)
/* 1428 */ sh     $t2, 0x8E($sp)
/* 142C */ swc1   $f0, 0x88($sp)
/* 1430 */ b      .L362C
/* 1434 */ swc1   $f16, 0x78($sp)
.L1438:
/* 1438 */ lw     $at, GOT_ro($gp)
/* 143C */ addiu  $t3, $zero, 0xFF
/* 1440 */ addiu  $t4, $zero, 0x12C
/* 1444 */ lwc1   $f18, %lo(ro_220)($at)
/* 1448 */ lui    $t5, 0x48
/* 144C */ addiu  $t6, $zero, 0x200
/* 1450 */ addiu  $t7, $zero, 0x26C
/* 1454 */ sb     $t3, 0xAC($sp)
/* 1458 */ sw     $t4, 0x54($sp)
/* 145C */ sw     $t5, 0x90($sp)
/* 1460 */ sw     $t6, 0x94($sp)
/* 1464 */ sh     $t7, 0x8E($sp)
/* 1468 */ b      .L362C
/* 146C */ swc1   $f18, 0x88($sp)
.L1470:
/* 1470 */ lw     $at, GOT_ro($gp)
/* 1474 */ addiu  $t9, $zero, 0xFF
/* 1478 */ addiu  $t8, $zero, 0x12C
/* 147C */ lwc1   $f4, %lo(ro_224)($at)
/* 1480 */ lui    $t0, 0x48
/* 1484 */ addiu  $t1, $zero, 0x528
/* 1488 */ sb     $t9, 0xAC($sp)
/* 148C */ sw     $t8, 0x54($sp)
/* 1490 */ sw     $t0, 0x90($sp)
/* 1494 */ sh     $t1, 0x8E($sp)
/* 1498 */ b      .L362C
/* 149C */ swc1   $f4, 0x88($sp)
.L14A0:
/* 14A0 */ lw     $at, GOT_ro($gp)
/* 14A4 */ addiu  $t2, $zero, 0x37
/* 14A8 */ addiu  $t3, $zero, 0x12C
/* 14AC */ lwc1   $f6, %lo(ro_228)($at)
/* 14B0 */ lui    $t4, 0x48
/* 14B4 */ addiu  $t5, $zero, 0x528
/* 14B8 */ sb     $t2, 0xAC($sp)
/* 14BC */ sw     $t3, 0x54($sp)
/* 14C0 */ sw     $t4, 0x90($sp)
/* 14C4 */ sh     $t5, 0x8E($sp)
/* 14C8 */ b      .L362C
/* 14CC */ swc1   $f6, 0x88($sp)
.L14D0:
/* 14D0 */ lw     $at, GOT_ro($gp)
/* 14D4 */ lui    $t9, 0x48
/* 14D8 */ addiu  $t6, $zero, 0x87
/* 14DC */ lwc1   $f8, %lo(ro_22C)($at)
/* 14E0 */ addiu  $t7, $zero, 0x1E
/* 14E4 */ ori    $t9, $t9, 0x200
/* 14E8 */ addiu  $t8, $zero, 0x2000
/* 14EC */ addiu  $t0, $zero, 0x528
/* 14F0 */ sb     $t6, 0xAC($sp)
/* 14F4 */ sw     $t7, 0x54($sp)
/* 14F8 */ sw     $t9, 0x90($sp)
/* 14FC */ sw     $t8, 0x94($sp)
/* 1500 */ sh     $t0, 0x8E($sp)
/* 1504 */ b      .L362C
/* 1508 */ swc1   $f8, 0x88($sp)
.L150C:
/* 150C */ lw     $t9, GOT_func_800155C4($gp)
/* 1510 */ addiu  $a0, $zero, -0x190
/* 1514 */ addiu  $a1, $zero, 0x190
/* 1518 */ jalr   $t9
/* 151C */ nop
/* 1520 */ lw     $gp, 0x18($sp)
/* 1524 */ mtc1   $v0, $f10
/* 1528 */ addiu  $a0, $zero, -0x190
/* 152C */ lw     $at, GOT_ro($gp)
/* 1530 */ cvt.s.w $f16, $f10
/* 1534 */ lw     $t9, GOT_func_800155C4($gp)
/* 1538 */ lwc1   $f18, %lo(ro_230)($at)
/* 153C */ addiu  $a1, $zero, 0x190
/* 1540 */ mul.s  $f4, $f16, $f18
/* 1544 */ jalr   $t9
/* 1548 */ swc1   $f4, 0x7C($sp)
/* 154C */ lw     $gp, 0x18($sp)
/* 1550 */ mtc1   $v0, $f6
/* 1554 */ addiu  $t1, $zero, 0x9B
/* 1558 */ lw     $at, GOT_ro($gp)
/* 155C */ cvt.s.w $f8, $f6
/* 1560 */ lw     $t9, GOT_func_800155C4($gp)
/* 1564 */ lwc1   $f10, %lo(ro_234)($at)
/* 1568 */ lui    $at, 0x4040
/* 156C */ mtc1   $at, $f18
/* 1570 */ lw     $at, GOT_ro($gp)
/* 1574 */ mul.s  $f16, $f8, $f10
/* 1578 */ sb     $t1, 0xAC($sp)
/* 157C */ lwc1   $f4, %lo(ro_238)($at)
/* 1580 */ or     $a0, $zero, $zero
/* 1584 */ addiu  $a1, $zero, 0xA
/* 1588 */ swc1   $f18, 0x74($sp)
/* 158C */ swc1   $f4, 0x88($sp)
/* 1590 */ jalr   $t9
/* 1594 */ swc1   $f16, 0x84($sp)
/* 1598 */ lui    $t3, 0x8
/* 159C */ addiu  $t2, $v0, 0x3C
/* 15A0 */ ori    $t3, $t3, 0x100
/* 15A4 */ addiu  $t4, $zero, 0x100
/* 15A8 */ addiu  $t5, $zero, 0x3F2
/* 15AC */ sw     $t2, 0x54($sp)
/* 15B0 */ lw     $gp, 0x18($sp)
/* 15B4 */ sw     $t3, 0x90($sp)
/* 15B8 */ sw     $t4, 0x94($sp)
/* 15BC */ b      .L362C
/* 15C0 */ sh     $t5, 0x8E($sp)
.L15C4:
/* 15C4 */ lw     $t9, GOT_func_800155C4($gp)
/* 15C8 */ addiu  $a0, $zero, -0x28
/* 15CC */ addiu  $a1, $zero, 0x28
/* 15D0 */ jalr   $t9
/* 15D4 */ nop
/* 15D8 */ lw     $gp, 0x18($sp)
/* 15DC */ mtc1   $v0, $f6
/* 15E0 */ addiu  $a0, $zero, -0x28
/* 15E4 */ lw     $at, GOT_ro($gp)
/* 15E8 */ cvt.s.w $f8, $f6
/* 15EC */ lw     $t9, GOT_func_800155C4($gp)
/* 15F0 */ lwc1   $f10, %lo(ro_23C)($at)
/* 15F4 */ addiu  $a1, $zero, 0x28
/* 15F8 */ mul.s  $f16, $f8, $f10
/* 15FC */ jalr   $t9
/* 1600 */ swc1   $f16, 0x78($sp)
/* 1604 */ lw     $gp, 0x18($sp)
/* 1608 */ mtc1   $v0, $f18
/* 160C */ addiu  $t6, $zero, 0xFF
/* 1610 */ lw     $at, GOT_ro($gp)
/* 1614 */ cvt.s.w $f4, $f18
/* 1618 */ lw     $t9, GOT_func_800155C4($gp)
/* 161C */ lwc1   $f6, %lo(ro_240)($at)
/* 1620 */ lw     $at, GOT_ro($gp)
/* 1624 */ sb     $t6, 0xAC($sp)
/* 1628 */ or     $a0, $zero, $zero
/* 162C */ mul.s  $f8, $f4, $f6
/* 1630 */ lwc1   $f10, %lo(ro_244)($at)
/* 1634 */ addiu  $a1, $zero, 0xA
/* 1638 */ swc1   $f10, 0x88($sp)
/* 163C */ jalr   $t9
/* 1640 */ swc1   $f8, 0x74($sp)
/* 1644 */ lui    $t9, 0x200
/* 1648 */ addiu  $t7, $v0, 0x3C
/* 164C */ ori    $t9, $t9, 0x100
/* 1650 */ addiu  $t8, $zero, 0x200
/* 1654 */ addiu  $t0, $zero, 0x33
/* 1658 */ sw     $t7, 0x54($sp)
/* 165C */ lw     $gp, 0x18($sp)
/* 1660 */ sw     $t9, 0x90($sp)
/* 1664 */ sw     $t8, 0x94($sp)
/* 1668 */ b      .L362C
/* 166C */ sh     $t0, 0x8E($sp)
.L1670:
/* 1670 */ lw     $t9, GOT_func_800155C4($gp)
/* 1674 */ addiu  $a0, $zero, -0x28
/* 1678 */ addiu  $a1, $zero, 0x28
/* 167C */ jalr   $t9
/* 1680 */ nop
/* 1684 */ lw     $gp, 0x18($sp)
/* 1688 */ mtc1   $v0, $f16
/* 168C */ addiu  $a0, $zero, -0x28
/* 1690 */ lw     $at, GOT_ro($gp)
/* 1694 */ cvt.s.w $f18, $f16
/* 1698 */ lw     $t9, GOT_func_800155C4($gp)
/* 169C */ lwc1   $f4, %lo(ro_248)($at)
/* 16A0 */ addiu  $a1, $zero, 0x28
/* 16A4 */ mul.s  $f12, $f18, $f4
/* 16A8 */ jalr   $t9
/* 16AC */ swc1   $f12, 0x70($sp)
/* 16B0 */ lw     $gp, 0x18($sp)
/* 16B4 */ mtc1   $v0, $f6
/* 16B8 */ addiu  $t1, $zero, 0xFF
/* 16BC */ lw     $at, GOT_ro($gp)
/* 16C0 */ cvt.s.w $f8, $f6
/* 16C4 */ lw     $t9, GOT_func_800155C4($gp)
/* 16C8 */ lwc1   $f10, %lo(ro_24C)($at)
/* 16CC */ lw     $at, GOT_ro($gp)
/* 16D0 */ sb     $t1, 0xAC($sp)
/* 16D4 */ or     $a0, $zero, $zero
/* 16D8 */ mul.s  $f16, $f8, $f10
/* 16DC */ lwc1   $f18, %lo(ro_250)($at)
/* 16E0 */ addiu  $a1, $zero, 0xA
/* 16E4 */ swc1   $f18, 0x88($sp)
/* 16E8 */ jalr   $t9
/* 16EC */ swc1   $f16, 0x74($sp)
/* 16F0 */ lui    $t3, 0x200
/* 16F4 */ addiu  $t2, $v0, 0x3C
/* 16F8 */ ori    $t3, $t3, 0x100
/* 16FC */ addiu  $t4, $zero, 0x400
/* 1700 */ addiu  $t5, $zero, 0x33
/* 1704 */ sw     $t2, 0x54($sp)
/* 1708 */ lw     $gp, 0x18($sp)
/* 170C */ sw     $t3, 0x90($sp)
/* 1710 */ sw     $t4, 0x94($sp)
/* 1714 */ b      .L362C
/* 1718 */ sh     $t5, 0x8E($sp)
.L171C:
/* 171C */ bnez   $a2, .L1748
/* 1720 */ addiu  $t9, $zero, 0xFF
/* 1724 */ lw     $v0, GOT_bss($gp)
/* 1728 */ addiu  $a2, $v0, %lo(bss_0)
/* 172C */ swc1   $f0, 0xC($a2)
/* 1730 */ swc1   $f0, 0x10($a2)
/* 1734 */ swc1   $f0, 0x14($a2)
/* 1738 */ swc1   $f2, 0x8($a2)
/* 173C */ sh     $zero, 0x0($a2)
/* 1740 */ sh     $zero, 0x2($a2)
/* 1744 */ sh     $zero, 0x4($a2)
.L1748:
/* 1748 */ sh     $zero, 0x5A($sp)
/* 174C */ sh     $zero, 0x58($sp)
/* 1750 */ swc1   $f0, 0x64($sp)
/* 1754 */ swc1   $f0, 0x68($sp)
/* 1758 */ swc1   $f0, 0x6C($sp)
/* 175C */ beqz   $a2, .L1798
/* 1760 */ swc1   $f2, 0x60($sp)
/* 1764 */ lwc1   $f4, 0xC($a2)
/* 1768 */ lui    $at, 0x4140
/* 176C */ mtc1   $at, $f8
/* 1770 */ swc1   $f4, 0x7C($sp)
/* 1774 */ lwc1   $f6, 0x10($a2)
/* 1778 */ add.s  $f10, $f6, $f8
/* 177C */ swc1   $f10, 0x80($sp)
/* 1780 */ lwc1   $f16, 0x14($a2)
/* 1784 */ swc1   $f16, 0x84($sp)
/* 1788 */ lh     $t6, 0x0($a2)
/* 178C */ sh     $t6, 0x58($sp)
/* 1790 */ lh     $t7, 0x4($a2)
/* 1794 */ sh     $t7, 0x5C($sp)
.L1798:
/* 1798 */ lw     $at, GOT_ro($gp)
/* 179C */ sb     $t9, 0xAC($sp)
/* 17A0 */ lw     $t9, GOT_func_800155C4($gp)
/* 17A4 */ lwc1   $f18, %lo(ro_254)($at)
/* 17A8 */ or     $a0, $zero, $zero
/* 17AC */ addiu  $a1, $zero, 0xA
/* 17B0 */ jalr   $t9
/* 17B4 */ swc1   $f18, 0x88($sp)
/* 17B8 */ lui    $t0, 0x610
/* 17BC */ addiu  $t8, $v0, 0x3C
/* 17C0 */ ori    $t0, $t0, 0x100
/* 17C4 */ addiu  $t1, $zero, 0x205
/* 17C8 */ sw     $t8, 0x54($sp)
/* 17CC */ lw     $gp, 0x18($sp)
/* 17D0 */ sw     $t0, 0x90($sp)
/* 17D4 */ b      .L362C
/* 17D8 */ sh     $t1, 0x8E($sp)
.L17DC:
/* 17DC */ lw     $t9, GOT_func_800155C4($gp)
/* 17E0 */ addiu  $a0, $zero, 0xB4
/* 17E4 */ addiu  $a1, $zero, 0xC8
/* 17E8 */ jalr   $t9
/* 17EC */ nop
/* 17F0 */ lw     $gp, 0x18($sp)
/* 17F4 */ mtc1   $v0, $f4
/* 17F8 */ addiu  $a0, $zero, -0x28
/* 17FC */ lw     $at, GOT_ro($gp)
/* 1800 */ cvt.s.w $f6, $f4
/* 1804 */ lw     $t9, GOT_func_800155C4($gp)
/* 1808 */ lwc1   $f8, %lo(ro_258)($at)
/* 180C */ addiu  $a1, $zero, 0x28
/* 1810 */ mul.s  $f10, $f6, $f8
/* 1814 */ jalr   $t9
/* 1818 */ swc1   $f10, 0x78($sp)
/* 181C */ lw     $gp, 0x18($sp)
/* 1820 */ mtc1   $v0, $f16
/* 1824 */ or     $a0, $zero, $zero
/* 1828 */ lw     $at, GOT_ro($gp)
/* 182C */ cvt.s.w $f18, $f16
/* 1830 */ lw     $t9, GOT_func_800155C4($gp)
/* 1834 */ lwc1   $f4, %lo(ro_25C)($at)
/* 1838 */ addiu  $a1, $zero, 0x28
/* 183C */ mul.s  $f12, $f18, $f4
/* 1840 */ jalr   $t9
/* 1844 */ swc1   $f12, 0x70($sp)
/* 1848 */ lw     $gp, 0x18($sp)
/* 184C */ mtc1   $v0, $f6
/* 1850 */ lui    $t4, 0x8110
/* 1854 */ lw     $at, GOT_ro($gp)
/* 1858 */ cvt.s.w $f8, $f6
/* 185C */ lw     $t9, GOT_func_800155C4($gp)
/* 1860 */ lwc1   $f10, %lo(ro_260)($at)
/* 1864 */ lw     $at, GOT_ro($gp)
/* 1868 */ addiu  $t2, $zero, 0x9B
/* 186C */ addiu  $t3, $zero, 0x8C
/* 1870 */ mul.s  $f16, $f8, $f10
/* 1874 */ lwc1   $f18, %lo(ro_264)($at)
/* 1878 */ ori    $t4, $t4, 0x200
/* 187C */ addiu  $t5, $zero, 0x20
/* 1880 */ ori    $t6, $zero, 0xD8EF
/* 1884 */ ori    $t7, $zero, 0xB1DF
/* 1888 */ sb     $t2, 0xAC($sp)
/* 188C */ swc1   $f16, 0x74($sp)
/* 1890 */ sw     $t3, 0x54($sp)
/* 1894 */ sw     $t4, 0x90($sp)
/* 1898 */ sw     $t5, 0x94($sp)
/* 189C */ sh     $t6, 0xA4($sp)
/* 18A0 */ sh     $t7, 0xA6($sp)
/* 18A4 */ addiu  $a0, $zero, -0x2710
/* 18A8 */ or     $a1, $zero, $zero
/* 18AC */ jalr   $t9
/* 18B0 */ swc1   $f18, 0x88($sp)
/* 18B4 */ lw     $gp, 0x18($sp)
/* 18B8 */ addiu  $t9, $v0, 0x5208
/* 18BC */ sh     $t9, 0xA8($sp)
/* 18C0 */ lw     $t9, GOT_func_800155C4($gp)
/* 18C4 */ ori    $t8, $zero, 0xD8EF
/* 18C8 */ ori    $t0, $zero, 0xB1DF
/* 18CC */ sw     $t8, 0x98($sp)
/* 18D0 */ sw     $t0, 0x9C($sp)
/* 18D4 */ addiu  $a0, $zero, -0x2710
/* 18D8 */ jalr   $t9
/* 18DC */ or     $a1, $zero, $zero
/* 18E0 */ addiu  $t1, $v0, 0x5208
/* 18E4 */ addiu  $t2, $zero, 0x60
/* 18E8 */ sw     $t1, 0xA0($sp)
/* 18EC */ lw     $gp, 0x18($sp)
/* 18F0 */ b      .L362C
/* 18F4 */ sh     $t2, 0x8E($sp)
.L18F8:
/* 18F8 */ lw     $t9, GOT_func_800155C4($gp)
/* 18FC */ addiu  $a0, $zero, 0xB4
/* 1900 */ addiu  $a1, $zero, 0xC8
/* 1904 */ jalr   $t9
/* 1908 */ nop
/* 190C */ lw     $gp, 0x18($sp)
/* 1910 */ mtc1   $v0, $f4
/* 1914 */ addiu  $a0, $zero, -0x28
/* 1918 */ lw     $at, GOT_ro($gp)
/* 191C */ cvt.s.w $f6, $f4
/* 1920 */ lw     $t9, GOT_func_800155C4($gp)
/* 1924 */ lwc1   $f8, %lo(ro_268)($at)
/* 1928 */ addiu  $a1, $zero, 0x28
/* 192C */ mul.s  $f10, $f6, $f8
/* 1930 */ jalr   $t9
/* 1934 */ swc1   $f10, 0x78($sp)
/* 1938 */ lw     $gp, 0x18($sp)
/* 193C */ mtc1   $v0, $f16
/* 1940 */ or     $a0, $zero, $zero
/* 1944 */ lw     $at, GOT_ro($gp)
/* 1948 */ cvt.s.w $f18, $f16
/* 194C */ lw     $t9, GOT_func_800155C4($gp)
/* 1950 */ lwc1   $f4, %lo(ro_26C)($at)
/* 1954 */ addiu  $a1, $zero, 0x28
/* 1958 */ mul.s  $f12, $f18, $f4
/* 195C */ jalr   $t9
/* 1960 */ swc1   $f12, 0x70($sp)
/* 1964 */ lw     $gp, 0x18($sp)
/* 1968 */ mtc1   $v0, $f6
/* 196C */ addiu  $t3, $zero, 0xFF
/* 1970 */ lw     $at, GOT_ro($gp)
/* 1974 */ cvt.s.w $f8, $f6
/* 1978 */ addiu  $t4, $zero, 0x8C
/* 197C */ lwc1   $f10, %lo(ro_270)($at)
/* 1980 */ lw     $at, GOT_ro($gp)
/* 1984 */ lui    $t5, 0x8100
/* 1988 */ lui    $t6, 0x200
/* 198C */ mul.s  $f16, $f8, $f10
/* 1990 */ lwc1   $f18, %lo(ro_274)($at)
/* 1994 */ addiu  $t7, $zero, 0x26D
/* 1998 */ sb     $t3, 0xAC($sp)
/* 199C */ sw     $t4, 0x54($sp)
/* 19A0 */ sw     $t5, 0x90($sp)
/* 19A4 */ sw     $t6, 0x94($sp)
/* 19A8 */ swc1   $f16, 0x74($sp)
/* 19AC */ sh     $t7, 0x8E($sp)
/* 19B0 */ b      .L362C
/* 19B4 */ swc1   $f18, 0x88($sp)
.L19B8:
/* 19B8 */ lw     $t9, GOT_func_800155C4($gp)
/* 19BC */ addiu  $a0, $zero, -0xF
/* 19C0 */ addiu  $a1, $zero, 0xF
/* 19C4 */ jalr   $t9
/* 19C8 */ nop
/* 19CC */ mtc1   $v0, $f4
/* 19D0 */ lw     $gp, 0x18($sp)
/* 19D4 */ addiu  $a0, $zero, -0xF
/* 19D8 */ cvt.s.w $f6, $f4
/* 19DC */ lw     $t9, GOT_func_800155C4($gp)
/* 19E0 */ addiu  $a1, $zero, 0xF
/* 19E4 */ jalr   $t9
/* 19E8 */ swc1   $f6, 0x7C($sp)
/* 19EC */ lw     $gp, 0x18($sp)
/* 19F0 */ mtc1   $v0, $f8
/* 19F4 */ addiu  $t9, $zero, 0xFF
/* 19F8 */ lw     $at, GOT_ro($gp)
/* 19FC */ cvt.s.w $f10, $f8
/* 1A00 */ addiu  $t8, $zero, 0x46
/* 1A04 */ lwc1   $f16, %lo(ro_278)($at)
/* 1A08 */ lui    $t0, 0x8100
/* 1A0C */ addiu  $t1, $zero, 0x26D
/* 1A10 */ sb     $t9, 0xAC($sp)
/* 1A14 */ swc1   $f10, 0x84($sp)
/* 1A18 */ sw     $t8, 0x54($sp)
/* 1A1C */ sw     $t0, 0x90($sp)
/* 1A20 */ sh     $t1, 0x8E($sp)
/* 1A24 */ b      .L362C
/* 1A28 */ swc1   $f16, 0x88($sp)
.L1A2C:
/* 1A2C */ lw     $t9, GOT_func_800155C4($gp)
/* 1A30 */ addiu  $a0, $zero, 0x19
/* 1A34 */ addiu  $a1, $zero, 0x23
/* 1A38 */ jalr   $t9
/* 1A3C */ nop
/* 1A40 */ lw     $gp, 0x18($sp)
/* 1A44 */ mtc1   $v0, $f18
/* 1A48 */ addiu  $t2, $zero, 0xF0
/* 1A4C */ lw     $at, GOT_ro($gp)
/* 1A50 */ cvt.s.w $f4, $f18
/* 1A54 */ addiu  $t3, $zero, 0x55
/* 1A58 */ lwc1   $f6, %lo(ro_27C)($at)
/* 1A5C */ lui    $t4, 0x48
/* 1A60 */ addiu  $t5, $zero, 0x200
/* 1A64 */ addiu  $t6, $zero, 0x156
/* 1A68 */ mul.s  $f8, $f4, $f6
/* 1A6C */ sw     $t2, 0x54($sp)
/* 1A70 */ sb     $t3, 0xAC($sp)
/* 1A74 */ sw     $t4, 0x90($sp)
/* 1A78 */ sw     $t5, 0x94($sp)
/* 1A7C */ sh     $t6, 0x8E($sp)
/* 1A80 */ b      .L362C
/* 1A84 */ swc1   $f8, 0x88($sp)
.L1A88:
/* 1A88 */ lw     $t9, GOT_func_800155C4($gp)
/* 1A8C */ addiu  $a0, $zero, 0x19
/* 1A90 */ addiu  $a1, $zero, 0x23
/* 1A94 */ jalr   $t9
/* 1A98 */ nop
/* 1A9C */ lw     $gp, 0x18($sp)
/* 1AA0 */ mtc1   $v0, $f10
/* 1AA4 */ addiu  $t7, $zero, 0xF0
/* 1AA8 */ lw     $at, GOT_ro($gp)
/* 1AAC */ cvt.s.w $f16, $f10
/* 1AB0 */ addiu  $t9, $zero, 0x55
/* 1AB4 */ lwc1   $f18, %lo(ro_280)($at)
/* 1AB8 */ lui    $t8, 0x48
/* 1ABC */ addiu  $t0, $zero, 0x100
/* 1AC0 */ addiu  $t1, $zero, 0x156
/* 1AC4 */ mul.s  $f4, $f16, $f18
/* 1AC8 */ sw     $t7, 0x54($sp)
/* 1ACC */ sb     $t9, 0xAC($sp)
/* 1AD0 */ sw     $t8, 0x90($sp)
/* 1AD4 */ sw     $t0, 0x94($sp)
/* 1AD8 */ sh     $t1, 0x8E($sp)
/* 1ADC */ b      .L362C
/* 1AE0 */ swc1   $f4, 0x88($sp)
.L1AE4:
/* 1AE4 */ lw     $at, GOT_ro($gp)
/* 1AE8 */ addiu  $t2, $zero, 0xF0
/* 1AEC */ addiu  $t3, $zero, 0xB9
/* 1AF0 */ lwc1   $f6, %lo(ro_284)($at)
/* 1AF4 */ lui    $t4, 0x48
/* 1AF8 */ addiu  $t5, $zero, 0x156
/* 1AFC */ sw     $t2, 0x54($sp)
/* 1B00 */ sb     $t3, 0xAC($sp)
/* 1B04 */ sw     $t4, 0x90($sp)
/* 1B08 */ sh     $t5, 0x8E($sp)
/* 1B0C */ b      .L362C
/* 1B10 */ swc1   $f6, 0x88($sp)
.L1B14:
/* 1B14 */ lw     $t9, GOT_func_800155C4($gp)
/* 1B18 */ addiu  $a0, $zero, 0x19
/* 1B1C */ addiu  $a1, $zero, 0x23
/* 1B20 */ jalr   $t9
/* 1B24 */ nop
/* 1B28 */ lw     $gp, 0x18($sp)
/* 1B2C */ mtc1   $v0, $f8
/* 1B30 */ addiu  $t6, $zero, 0x12C
/* 1B34 */ lw     $at, GOT_ro($gp)
/* 1B38 */ cvt.s.w $f10, $f8
/* 1B3C */ addiu  $t7, $zero, 0x55
/* 1B40 */ lwc1   $f16, %lo(ro_288)($at)
/* 1B44 */ lui    $t9, 0x48
/* 1B48 */ addiu  $t8, $zero, 0x200
/* 1B4C */ addiu  $t0, $zero, 0x156
/* 1B50 */ mul.s  $f18, $f10, $f16
/* 1B54 */ sw     $t6, 0x54($sp)
/* 1B58 */ sb     $t7, 0xAC($sp)
/* 1B5C */ sw     $t9, 0x90($sp)
/* 1B60 */ sw     $t8, 0x94($sp)
/* 1B64 */ sh     $t0, 0x8E($sp)
/* 1B68 */ b      .L362C
/* 1B6C */ swc1   $f18, 0x88($sp)
.L1B70:
/* 1B70 */ lw     $t9, GOT_func_800155C4($gp)
/* 1B74 */ addiu  $a0, $zero, 0x19
/* 1B78 */ addiu  $a1, $zero, 0x23
/* 1B7C */ jalr   $t9
/* 1B80 */ nop
/* 1B84 */ lw     $gp, 0x18($sp)
/* 1B88 */ mtc1   $v0, $f4
/* 1B8C */ addiu  $t1, $zero, 0x6
/* 1B90 */ lw     $at, GOT_ro($gp)
/* 1B94 */ cvt.s.w $f6, $f4
/* 1B98 */ addiu  $t2, $zero, 0x55
/* 1B9C */ lwc1   $f8, %lo(ro_28C)($at)
/* 1BA0 */ lui    $t3, 0x48
/* 1BA4 */ addiu  $t4, $zero, 0x100
/* 1BA8 */ addiu  $t5, $zero, 0x156
/* 1BAC */ mul.s  $f10, $f6, $f8
/* 1BB0 */ sw     $t1, 0x54($sp)
/* 1BB4 */ sb     $t2, 0xAC($sp)
/* 1BB8 */ sw     $t3, 0x90($sp)
/* 1BBC */ sw     $t4, 0x94($sp)
/* 1BC0 */ sh     $t5, 0x8E($sp)
/* 1BC4 */ b      .L362C
/* 1BC8 */ swc1   $f10, 0x88($sp)
.L1BCC:
/* 1BCC */ lw     $at, GOT_ro($gp)
/* 1BD0 */ addiu  $t6, $zero, 0x6
/* 1BD4 */ addiu  $t7, $zero, 0x55
/* 1BD8 */ lwc1   $f16, %lo(ro_290)($at)
/* 1BDC */ lui    $t9, 0x48
/* 1BE0 */ addiu  $t8, $zero, 0x156
/* 1BE4 */ sw     $t6, 0x54($sp)
/* 1BE8 */ sb     $t7, 0xAC($sp)
/* 1BEC */ sw     $t9, 0x90($sp)
/* 1BF0 */ sh     $t8, 0x8E($sp)
/* 1BF4 */ b      .L362C
/* 1BF8 */ swc1   $f16, 0x88($sp)
.L1BFC:
/* 1BFC */ lw     $t9, GOT_func_800155C4($gp)
/* 1C00 */ addiu  $a0, $zero, -0xC
/* 1C04 */ addiu  $a1, $zero, 0xC
/* 1C08 */ jalr   $t9
/* 1C0C */ nop
/* 1C10 */ mtc1   $v0, $f18
/* 1C14 */ lw     $gp, 0x18($sp)
/* 1C18 */ addiu  $a0, $zero, -0xC
/* 1C1C */ cvt.s.w $f4, $f18
/* 1C20 */ lw     $t9, GOT_func_800155C4($gp)
/* 1C24 */ addiu  $a1, $zero, 0xC
/* 1C28 */ jalr   $t9
/* 1C2C */ swc1   $f4, 0x84($sp)
/* 1C30 */ mtc1   $v0, $f6
/* 1C34 */ lw     $gp, 0x18($sp)
/* 1C38 */ addiu  $a0, $zero, 0x5
/* 1C3C */ cvt.s.w $f8, $f6
/* 1C40 */ lw     $t9, GOT_func_800155C4($gp)
/* 1C44 */ addiu  $a1, $zero, 0xF
/* 1C48 */ jalr   $t9
/* 1C4C */ swc1   $f8, 0x80($sp)
/* 1C50 */ lui    $at, 0x42C8
/* 1C54 */ mtc1   $at, $f0
/* 1C58 */ mtc1   $v0, $f10
/* 1C5C */ lwc1   $f4, 0x80($sp)
/* 1C60 */ lwc1   $f8, 0x84($sp)
/* 1C64 */ cvt.s.w $f16, $f10
/* 1C68 */ lw     $gp, 0x18($sp)
/* 1C6C */ addiu  $a0, $zero, 0x5
/* 1C70 */ addiu  $a1, $zero, 0xF
/* 1C74 */ lw     $at, GOT_ro($gp)
/* 1C78 */ div.s  $f6, $f4, $f0
/* 1C7C */ lw     $t9, GOT_func_800155C4($gp)
/* 1C80 */ lwc1   $f18, %lo(ro_294)($at)
/* 1C84 */ mul.s  $f12, $f16, $f18
/* 1C88 */ swc1   $f12, 0x70($sp)
/* 1C8C */ div.s  $f10, $f8, $f0
/* 1C90 */ swc1   $f6, 0x74($sp)
/* 1C94 */ jalr   $t9
/* 1C98 */ swc1   $f10, 0x78($sp)
/* 1C9C */ lw     $gp, 0x18($sp)
/* 1CA0 */ mtc1   $v0, $f16
/* 1CA4 */ lui    $t2, 0x48
/* 1CA8 */ lw     $at, GOT_ro($gp)
/* 1CAC */ cvt.s.w $f18, $f16
/* 1CB0 */ addiu  $t0, $zero, 0xFA
/* 1CB4 */ lwc1   $f4, %lo(ro_298)($at)
/* 1CB8 */ addiu  $t1, $zero, 0x9B
/* 1CBC */ ori    $t2, $t2, 0x100
/* 1CC0 */ addiu  $t3, $zero, 0x206
/* 1CC4 */ mul.s  $f6, $f18, $f4
/* 1CC8 */ sw     $t0, 0x54($sp)
/* 1CCC */ sb     $t1, 0xAC($sp)
/* 1CD0 */ sw     $t2, 0x90($sp)
/* 1CD4 */ sh     $t3, 0x8E($sp)
/* 1CD8 */ b      .L362C
/* 1CDC */ swc1   $f6, 0x88($sp)
.L1CE0:
/* 1CE0 */ lw     $t9, GOT_func_800155C4($gp)
/* 1CE4 */ addiu  $a0, $zero, -0xC
/* 1CE8 */ addiu  $a1, $zero, 0xC
/* 1CEC */ jalr   $t9
/* 1CF0 */ nop
/* 1CF4 */ mtc1   $v0, $f8
/* 1CF8 */ lw     $gp, 0x18($sp)
/* 1CFC */ addiu  $a0, $zero, -0xC
/* 1D00 */ cvt.s.w $f10, $f8
/* 1D04 */ lw     $t9, GOT_func_800155C4($gp)
/* 1D08 */ addiu  $a1, $zero, 0xC
/* 1D0C */ jalr   $t9
/* 1D10 */ swc1   $f10, 0x84($sp)
/* 1D14 */ mtc1   $v0, $f16
/* 1D18 */ lw     $gp, 0x18($sp)
/* 1D1C */ addiu  $a0, $zero, 0x5
/* 1D20 */ cvt.s.w $f18, $f16
/* 1D24 */ lw     $t9, GOT_func_800155C4($gp)
/* 1D28 */ addiu  $a1, $zero, 0xF
/* 1D2C */ jalr   $t9
/* 1D30 */ swc1   $f18, 0x80($sp)
/* 1D34 */ lui    $at, 0x42C8
/* 1D38 */ mtc1   $at, $f0
/* 1D3C */ mtc1   $v0, $f4
/* 1D40 */ lwc1   $f10, 0x80($sp)
/* 1D44 */ lwc1   $f18, 0x84($sp)
/* 1D48 */ cvt.s.w $f6, $f4
/* 1D4C */ lw     $gp, 0x18($sp)
/* 1D50 */ addiu  $a0, $zero, 0x5
/* 1D54 */ addiu  $a1, $zero, 0xF
/* 1D58 */ lw     $at, GOT_ro($gp)
/* 1D5C */ div.s  $f16, $f10, $f0
/* 1D60 */ lw     $t9, GOT_func_800155C4($gp)
/* 1D64 */ lwc1   $f8, %lo(ro_29C)($at)
/* 1D68 */ mul.s  $f12, $f6, $f8
/* 1D6C */ swc1   $f12, 0x70($sp)
/* 1D70 */ div.s  $f4, $f18, $f0
/* 1D74 */ swc1   $f16, 0x74($sp)
/* 1D78 */ jalr   $t9
/* 1D7C */ swc1   $f4, 0x78($sp)
/* 1D80 */ lw     $gp, 0x18($sp)
/* 1D84 */ mtc1   $v0, $f6
/* 1D88 */ lui    $t6, 0x48
/* 1D8C */ lw     $at, GOT_ro($gp)
/* 1D90 */ cvt.s.w $f8, $f6
/* 1D94 */ addiu  $t4, $zero, 0xFA
/* 1D98 */ lwc1   $f10, %lo(ro_2A0)($at)
/* 1D9C */ addiu  $t5, $zero, 0x9B
/* 1DA0 */ ori    $t6, $t6, 0x100
/* 1DA4 */ addiu  $t7, $zero, 0x166
/* 1DA8 */ mul.s  $f16, $f8, $f10
/* 1DAC */ sw     $t4, 0x54($sp)
/* 1DB0 */ sb     $t5, 0xAC($sp)
/* 1DB4 */ sw     $t6, 0x90($sp)
/* 1DB8 */ sh     $t7, 0x8E($sp)
/* 1DBC */ b      .L362C
/* 1DC0 */ swc1   $f16, 0x88($sp)
.L1DC4:
/* 1DC4 */ lw     $t9, GOT_func_800155C4($gp)
/* 1DC8 */ addiu  $a0, $zero, -0xC
/* 1DCC */ addiu  $a1, $zero, 0xC
/* 1DD0 */ jalr   $t9
/* 1DD4 */ nop
/* 1DD8 */ mtc1   $v0, $f18
/* 1DDC */ lw     $gp, 0x18($sp)
/* 1DE0 */ addiu  $a0, $zero, -0xC
/* 1DE4 */ cvt.s.w $f4, $f18
/* 1DE8 */ lw     $t9, GOT_func_800155C4($gp)
/* 1DEC */ addiu  $a1, $zero, 0xC
/* 1DF0 */ jalr   $t9
/* 1DF4 */ swc1   $f4, 0x84($sp)
/* 1DF8 */ mtc1   $v0, $f6
/* 1DFC */ lw     $gp, 0x18($sp)
/* 1E00 */ addiu  $a0, $zero, 0x5
/* 1E04 */ cvt.s.w $f8, $f6
/* 1E08 */ lw     $t9, GOT_func_800155C4($gp)
/* 1E0C */ addiu  $a1, $zero, 0xF
/* 1E10 */ jalr   $t9
/* 1E14 */ swc1   $f8, 0x80($sp)
/* 1E18 */ lui    $at, 0x42C8
/* 1E1C */ mtc1   $at, $f0
/* 1E20 */ mtc1   $v0, $f10
/* 1E24 */ lwc1   $f4, 0x80($sp)
/* 1E28 */ lwc1   $f8, 0x84($sp)
/* 1E2C */ cvt.s.w $f16, $f10
/* 1E30 */ lw     $gp, 0x18($sp)
/* 1E34 */ addiu  $a0, $zero, 0x5
/* 1E38 */ addiu  $a1, $zero, 0xF
/* 1E3C */ lw     $at, GOT_ro($gp)
/* 1E40 */ div.s  $f6, $f4, $f0
/* 1E44 */ lw     $t9, GOT_func_800155C4($gp)
/* 1E48 */ lwc1   $f18, %lo(ro_2A4)($at)
/* 1E4C */ mul.s  $f12, $f16, $f18
/* 1E50 */ swc1   $f12, 0x70($sp)
/* 1E54 */ div.s  $f10, $f8, $f0
/* 1E58 */ swc1   $f6, 0x74($sp)
/* 1E5C */ jalr   $t9
/* 1E60 */ swc1   $f10, 0x78($sp)
/* 1E64 */ lw     $gp, 0x18($sp)
/* 1E68 */ mtc1   $v0, $f16
/* 1E6C */ lui    $t0, 0x48
/* 1E70 */ lw     $at, GOT_ro($gp)
/* 1E74 */ cvt.s.w $f18, $f16
/* 1E78 */ addiu  $t9, $zero, 0xFA
/* 1E7C */ lwc1   $f4, %lo(ro_2A8)($at)
/* 1E80 */ addiu  $t8, $zero, 0x9B
/* 1E84 */ ori    $t0, $t0, 0x100
/* 1E88 */ addiu  $t1, $zero, 0x528
/* 1E8C */ mul.s  $f6, $f18, $f4
/* 1E90 */ sw     $t9, 0x54($sp)
/* 1E94 */ sb     $t8, 0xAC($sp)
/* 1E98 */ sw     $t0, 0x90($sp)
/* 1E9C */ sh     $t1, 0x8E($sp)
/* 1EA0 */ b      .L362C
/* 1EA4 */ swc1   $f6, 0x88($sp)
.L1EA8:
/* 1EA8 */ lw     $t9, GOT_func_800155C4($gp)
/* 1EAC */ addiu  $a0, $zero, 0x5
/* 1EB0 */ addiu  $a1, $zero, 0xF
/* 1EB4 */ jalr   $t9
/* 1EB8 */ nop
/* 1EBC */ lw     $gp, 0x18($sp)
/* 1EC0 */ mtc1   $v0, $f8
/* 1EC4 */ addiu  $a0, $zero, -0xF
/* 1EC8 */ lw     $at, GOT_ro($gp)
/* 1ECC */ cvt.s.w $f10, $f8
/* 1ED0 */ lw     $t9, GOT_func_800155C4($gp)
/* 1ED4 */ lwc1   $f16, %lo(ro_2AC)($at)
/* 1ED8 */ addiu  $a1, $zero, 0xF
/* 1EDC */ mul.s  $f18, $f10, $f16
/* 1EE0 */ jalr   $t9
/* 1EE4 */ swc1   $f18, 0x88($sp)
/* 1EE8 */ lw     $gp, 0x18($sp)
/* 1EEC */ mtc1   $v0, $f4
/* 1EF0 */ addiu  $a0, $zero, 0x5
/* 1EF4 */ lw     $at, GOT_ro($gp)
/* 1EF8 */ cvt.s.w $f6, $f4
/* 1EFC */ lw     $t9, GOT_func_800155C4($gp)
/* 1F00 */ lwc1   $f8, %lo(ro_2B0)($at)
/* 1F04 */ addiu  $a1, $zero, 0xF
/* 1F08 */ mul.s  $f12, $f6, $f8
/* 1F0C */ jalr   $t9
/* 1F10 */ swc1   $f12, 0x70($sp)
/* 1F14 */ lw     $gp, 0x18($sp)
/* 1F18 */ mtc1   $v0, $f10
/* 1F1C */ addiu  $a0, $zero, -0xF
/* 1F20 */ lw     $at, GOT_ro($gp)
/* 1F24 */ cvt.s.w $f16, $f10
/* 1F28 */ lw     $t9, GOT_func_800155C4($gp)
/* 1F2C */ lwc1   $f18, %lo(ro_2B4)($at)
/* 1F30 */ addiu  $a1, $zero, 0xF
/* 1F34 */ mul.s  $f4, $f16, $f18
/* 1F38 */ jalr   $t9
/* 1F3C */ swc1   $f4, 0x74($sp)
/* 1F40 */ lw     $gp, 0x18($sp)
/* 1F44 */ mtc1   $v0, $f6
/* 1F48 */ lui    $t4, 0x18
/* 1F4C */ lw     $at, GOT_ro($gp)
/* 1F50 */ cvt.s.w $f8, $f6
/* 1F54 */ lw     $t9, GOT_func_800155C4($gp)
/* 1F58 */ lwc1   $f10, %lo(ro_2B8)($at)
/* 1F5C */ addiu  $t2, $zero, 0x50
/* 1F60 */ addiu  $t3, $zero, 0xFF
/* 1F64 */ ori    $t4, $t4, 0x208
/* 1F68 */ mul.s  $f16, $f8, $f10
/* 1F6C */ addiu  $t5, $zero, 0x63BF
/* 1F70 */ addiu  $a2, $zero, 0x63BF
/* 1F74 */ sw     $t2, 0x54($sp)
/* 1F78 */ sb     $t3, 0xAC($sp)
/* 1F7C */ sw     $t4, 0x90($sp)
/* 1F80 */ sh     $t5, 0xA4($sp)
/* 1F84 */ swc1   $f16, 0x78($sp)
/* 1F88 */ sh     $a2, 0xA6($sp)
/* 1F8C */ addiu  $a0, $zero, -0x2710
/* 1F90 */ jalr   $t9
/* 1F94 */ or     $a1, $zero, $zero
/* 1F98 */ lw     $gp, 0x18($sp)
/* 1F9C */ addiu  $t6, $v0, 0x2AF8
/* 1FA0 */ addiu  $t7, $zero, 0x63BF
/* 1FA4 */ lw     $t9, GOT_func_800155C4($gp)
/* 1FA8 */ addiu  $a2, $zero, 0x63BF
/* 1FAC */ sh     $t6, 0xA8($sp)
/* 1FB0 */ sh     $t7, 0xA4($sp)
/* 1FB4 */ sh     $a2, 0xA6($sp)
/* 1FB8 */ addiu  $a0, $zero, -0x2710
/* 1FBC */ jalr   $t9
/* 1FC0 */ or     $a1, $zero, $zero
/* 1FC4 */ addiu  $t9, $v0, 0x2AF8
/* 1FC8 */ addiu  $t8, $zero, 0xA0
/* 1FCC */ addiu  $t0, $zero, 0x166
/* 1FD0 */ sh     $t9, 0xA8($sp)
/* 1FD4 */ lw     $gp, 0x18($sp)
/* 1FD8 */ sw     $t8, 0x94($sp)
/* 1FDC */ b      .L362C
/* 1FE0 */ sh     $t0, 0x8E($sp)
.L1FE4:
/* 1FE4 */ lw     $t9, GOT_func_800155C4($gp)
/* 1FE8 */ addiu  $a0, $zero, 0x19
/* 1FEC */ addiu  $a1, $zero, 0x23
/* 1FF0 */ jalr   $t9
/* 1FF4 */ nop
/* 1FF8 */ lw     $gp, 0x18($sp)
/* 1FFC */ mtc1   $v0, $f18
/* 2000 */ addiu  $a0, $zero, -0xF
/* 2004 */ lw     $at, GOT_ro($gp)
/* 2008 */ cvt.s.w $f4, $f18
/* 200C */ lw     $t9, GOT_func_800155C4($gp)
/* 2010 */ lwc1   $f6, %lo(ro_2BC)($at)
/* 2014 */ addiu  $a1, $zero, 0xF
/* 2018 */ mul.s  $f8, $f4, $f6
/* 201C */ jalr   $t9
/* 2020 */ swc1   $f8, 0x88($sp)
/* 2024 */ lw     $gp, 0x18($sp)
/* 2028 */ mtc1   $v0, $f10
/* 202C */ addiu  $a0, $zero, 0x5
/* 2030 */ lw     $at, GOT_ro($gp)
/* 2034 */ cvt.s.w $f16, $f10
/* 2038 */ lw     $t9, GOT_func_800155C4($gp)
/* 203C */ lwc1   $f18, %lo(ro_2C0)($at)
/* 2040 */ addiu  $a1, $zero, 0xF
/* 2044 */ mul.s  $f12, $f16, $f18
/* 2048 */ jalr   $t9
/* 204C */ swc1   $f12, 0x70($sp)
/* 2050 */ lw     $gp, 0x18($sp)
/* 2054 */ mtc1   $v0, $f4
/* 2058 */ addiu  $a0, $zero, -0xF
/* 205C */ lw     $at, GOT_ro($gp)
/* 2060 */ cvt.s.w $f6, $f4
/* 2064 */ lw     $t9, GOT_func_800155C4($gp)
/* 2068 */ lwc1   $f8, %lo(ro_2C4)($at)
/* 206C */ addiu  $a1, $zero, 0xF
/* 2070 */ mul.s  $f10, $f6, $f8
/* 2074 */ jalr   $t9
/* 2078 */ swc1   $f10, 0x74($sp)
/* 207C */ lw     $gp, 0x18($sp)
/* 2080 */ mtc1   $v0, $f16
/* 2084 */ lui    $t3, 0x18
/* 2088 */ lw     $at, GOT_ro($gp)
/* 208C */ cvt.s.w $f18, $f16
/* 2090 */ lw     $t9, GOT_func_800155C4($gp)
/* 2094 */ lwc1   $f4, %lo(ro_2C8)($at)
/* 2098 */ addiu  $t1, $zero, 0x118
/* 209C */ addiu  $t2, $zero, 0x55
/* 20A0 */ ori    $t3, $t3, 0x208
/* 20A4 */ mul.s  $f6, $f18, $f4
/* 20A8 */ addiu  $t4, $zero, 0x63BF
/* 20AC */ addiu  $t5, $zero, 0x63BF
/* 20B0 */ sw     $t1, 0x54($sp)
/* 20B4 */ sb     $t2, 0xAC($sp)
/* 20B8 */ sw     $t3, 0x90($sp)
/* 20BC */ sh     $t4, 0xA4($sp)
/* 20C0 */ swc1   $f6, 0x78($sp)
/* 20C4 */ sh     $t5, 0xA6($sp)
/* 20C8 */ addiu  $a0, $zero, -0x2710
/* 20CC */ jalr   $t9
/* 20D0 */ or     $a1, $zero, $zero
/* 20D4 */ lw     $gp, 0x18($sp)
/* 20D8 */ addiu  $t6, $v0, 0x2AF8
/* 20DC */ addiu  $t7, $zero, 0x63BF
/* 20E0 */ lw     $t9, GOT_func_800155C4($gp)
/* 20E4 */ addiu  $a2, $zero, 0x63BF
/* 20E8 */ sh     $t6, 0xA8($sp)
/* 20EC */ sh     $t7, 0xA4($sp)
/* 20F0 */ sh     $a2, 0xA6($sp)
/* 20F4 */ addiu  $a0, $zero, -0x2710
/* 20F8 */ jalr   $t9
/* 20FC */ or     $a1, $zero, $zero
/* 2100 */ addiu  $t9, $v0, 0x2AF8
/* 2104 */ addiu  $t8, $zero, 0xA0
/* 2108 */ addiu  $t0, $zero, 0x166
/* 210C */ sh     $t9, 0xA8($sp)
/* 2110 */ lw     $gp, 0x18($sp)
/* 2114 */ sw     $t8, 0x94($sp)
/* 2118 */ b      .L362C
/* 211C */ sh     $t0, 0x8E($sp)
.L2120:
/* 2120 */ lw     $t9, GOT_func_800155C4($gp)
/* 2124 */ addiu  $a0, $zero, 0x19
/* 2128 */ addiu  $a1, $zero, 0x23
/* 212C */ jalr   $t9
/* 2130 */ nop
/* 2134 */ lw     $gp, 0x18($sp)
/* 2138 */ mtc1   $v0, $f8
/* 213C */ addiu  $a0, $zero, -0xF
/* 2140 */ lw     $at, GOT_ro($gp)
/* 2144 */ cvt.s.w $f10, $f8
/* 2148 */ lw     $t9, GOT_func_800155C4($gp)
/* 214C */ lwc1   $f16, %lo(ro_2CC)($at)
/* 2150 */ addiu  $a1, $zero, 0xF
/* 2154 */ mul.s  $f18, $f10, $f16
/* 2158 */ jalr   $t9
/* 215C */ swc1   $f18, 0x88($sp)
/* 2160 */ lw     $gp, 0x18($sp)
/* 2164 */ mtc1   $v0, $f4
/* 2168 */ addiu  $a0, $zero, 0x5
/* 216C */ lw     $at, GOT_ro($gp)
/* 2170 */ cvt.s.w $f6, $f4
/* 2174 */ lw     $t9, GOT_func_800155C4($gp)
/* 2178 */ lwc1   $f8, %lo(ro_2D0)($at)
/* 217C */ addiu  $a1, $zero, 0xF
/* 2180 */ mul.s  $f12, $f6, $f8
/* 2184 */ jalr   $t9
/* 2188 */ swc1   $f12, 0x70($sp)
/* 218C */ lw     $gp, 0x18($sp)
/* 2190 */ mtc1   $v0, $f10
/* 2194 */ addiu  $a0, $zero, -0xF
/* 2198 */ lw     $at, GOT_ro($gp)
/* 219C */ cvt.s.w $f16, $f10
/* 21A0 */ lw     $t9, GOT_func_800155C4($gp)
/* 21A4 */ lwc1   $f18, %lo(ro_2D4)($at)
/* 21A8 */ addiu  $a1, $zero, 0xF
/* 21AC */ mul.s  $f4, $f16, $f18
/* 21B0 */ jalr   $t9
/* 21B4 */ swc1   $f4, 0x74($sp)
/* 21B8 */ lw     $gp, 0x18($sp)
/* 21BC */ mtc1   $v0, $f6
/* 21C0 */ lui    $t3, 0x18
/* 21C4 */ lw     $at, GOT_ro($gp)
/* 21C8 */ cvt.s.w $f8, $f6
/* 21CC */ lw     $t9, GOT_func_800155C4($gp)
/* 21D0 */ lwc1   $f10, %lo(ro_2D8)($at)
/* 21D4 */ addiu  $t1, $zero, 0x50
/* 21D8 */ addiu  $t2, $zero, 0x55
/* 21DC */ ori    $t3, $t3, 0x208
/* 21E0 */ mul.s  $f16, $f8, $f10
/* 21E4 */ addiu  $t4, $zero, 0x63BF
/* 21E8 */ addiu  $t5, $zero, 0x63BF
/* 21EC */ sw     $t1, 0x54($sp)
/* 21F0 */ sb     $t2, 0xAC($sp)
/* 21F4 */ sw     $t3, 0x90($sp)
/* 21F8 */ sh     $t4, 0xA4($sp)
/* 21FC */ swc1   $f16, 0x78($sp)
/* 2200 */ sh     $t5, 0xA6($sp)
/* 2204 */ addiu  $a0, $zero, -0x2710
/* 2208 */ jalr   $t9
/* 220C */ or     $a1, $zero, $zero
/* 2210 */ lw     $gp, 0x18($sp)
/* 2214 */ addiu  $t9, $zero, 0x63BF
/* 2218 */ sh     $t9, 0xA6($sp)
/* 221C */ lw     $t9, GOT_func_800155C4($gp)
/* 2220 */ addiu  $t6, $v0, 0x2AF8
/* 2224 */ addiu  $t7, $zero, 0x63BF
/* 2228 */ sh     $t6, 0xA8($sp)
/* 222C */ sh     $t7, 0xA4($sp)
/* 2230 */ addiu  $a0, $zero, -0x2710
/* 2234 */ jalr   $t9
/* 2238 */ or     $a1, $zero, $zero
/* 223C */ addiu  $t8, $v0, 0x2AF8
/* 2240 */ addiu  $t0, $zero, 0xA0
/* 2244 */ addiu  $t1, $zero, 0x166
/* 2248 */ sh     $t8, 0xA8($sp)
/* 224C */ lw     $gp, 0x18($sp)
/* 2250 */ sw     $t0, 0x94($sp)
/* 2254 */ b      .L362C
/* 2258 */ sh     $t1, 0x8E($sp)
.L225C:
/* 225C */ lw     $at, GOT_ro($gp)
/* 2260 */ lui    $t4, 0x1C
/* 2264 */ addiu  $t2, $zero, 0x50
/* 2268 */ lwc1   $f18, %lo(ro_2DC)($at)
/* 226C */ addiu  $t3, $zero, 0xFF
/* 2270 */ ori    $t4, $t4, 0x100
/* 2274 */ addiu  $t5, $zero, 0x159
/* 2278 */ sw     $t2, 0x54($sp)
/* 227C */ sb     $t3, 0xAC($sp)
/* 2280 */ sw     $t4, 0x90($sp)
/* 2284 */ sh     $t5, 0x8E($sp)
/* 2288 */ b      .L362C
/* 228C */ swc1   $f18, 0x88($sp)
.L2290:
/* 2290 */ bnez   $a2, .L22BC
/* 2294 */ nop
/* 2298 */ lw     $v0, GOT_bss($gp)
/* 229C */ addiu  $a2, $v0, %lo(bss_0)
/* 22A0 */ swc1   $f0, 0xC($a2)
/* 22A4 */ swc1   $f0, 0x10($a2)
/* 22A8 */ swc1   $f0, 0x14($a2)
/* 22AC */ swc1   $f2, 0x8($a2)
/* 22B0 */ sh     $zero, 0x0($a2)
/* 22B4 */ sh     $zero, 0x2($a2)
/* 22B8 */ sh     $zero, 0x4($a2)
.L22BC:
/* 22BC */ beqz   $a2, .L22DC
/* 22C0 */ nop
/* 22C4 */ lwc1   $f4, 0xC($a2)
/* 22C8 */ swc1   $f4, 0x84($sp)
/* 22CC */ lwc1   $f6, 0x10($a2)
/* 22D0 */ swc1   $f6, 0x80($sp)
/* 22D4 */ lwc1   $f8, 0x14($a2)
/* 22D8 */ swc1   $f8, 0x7C($sp)
.L22DC:
/* 22DC */ lw     $t9, GOT_func_800155C4($gp)
/* 22E0 */ or     $a0, $zero, $zero
/* 22E4 */ ori    $a1, $zero, 0xFFFF
/* 22E8 */ jalr   $t9
/* 22EC */ nop
/* 22F0 */ lw     $gp, 0x18($sp)
/* 22F4 */ sh     $v0, 0x58($sp)
/* 22F8 */ or     $a0, $zero, $zero
/* 22FC */ lw     $t9, GOT_func_800155C4($gp)
/* 2300 */ ori    $a1, $zero, 0xFFFF
/* 2304 */ jalr   $t9
/* 2308 */ nop
/* 230C */ lw     $gp, 0x18($sp)
/* 2310 */ sh     $v0, 0x5A($sp)
/* 2314 */ or     $a0, $zero, $zero
/* 2318 */ lw     $t9, GOT_func_800155C4($gp)
/* 231C */ ori    $a1, $zero, 0xFFFF
/* 2320 */ jalr   $t9
/* 2324 */ nop
/* 2328 */ lw     $gp, 0x18($sp)
/* 232C */ mtc1   $zero, $f0
/* 2330 */ sh     $v0, 0x58($sp)
/* 2334 */ lw     $t9, GOT_func_800155C4($gp)
/* 2338 */ addiu  $a0, $zero, 0x1E
/* 233C */ addiu  $a1, $zero, 0x28
/* 2340 */ swc1   $f0, 0x64($sp)
/* 2344 */ swc1   $f0, 0x68($sp)
/* 2348 */ jalr   $t9
/* 234C */ swc1   $f0, 0x6C($sp)
/* 2350 */ lw     $gp, 0x18($sp)
/* 2354 */ mtc1   $v0, $f10
/* 2358 */ addiu  $a0, $zero, 0x1E
/* 235C */ lw     $at, GOT_ro($gp)
/* 2360 */ cvt.s.w $f16, $f10
/* 2364 */ lw     $t9, GOT_func_800155C4($gp)
/* 2368 */ lwc1   $f18, %lo(ro_2E0)($at)
/* 236C */ addiu  $a1, $zero, 0x2F
/* 2370 */ mul.s  $f4, $f16, $f18
/* 2374 */ jalr   $t9
/* 2378 */ swc1   $f4, 0x88($sp)
/* 237C */ lui    $t7, 0x610
/* 2380 */ addiu  $t6, $zero, 0xFF
/* 2384 */ ori    $t7, $t7, 0x100
/* 2388 */ addiu  $t9, $zero, 0x206
/* 238C */ lw     $gp, 0x18($sp)
/* 2390 */ sw     $v0, 0x54($sp)
/* 2394 */ sb     $t6, 0xAC($sp)
/* 2398 */ sw     $t7, 0x90($sp)
/* 239C */ b      .L362C
/* 23A0 */ sh     $t9, 0x8E($sp)
.L23A4:
/* 23A4 */ bnez   $a2, .L23D0
/* 23A8 */ nop
/* 23AC */ lw     $v0, GOT_bss($gp)
/* 23B0 */ addiu  $a2, $v0, %lo(bss_0)
/* 23B4 */ swc1   $f0, 0xC($a2)
/* 23B8 */ swc1   $f0, 0x10($a2)
/* 23BC */ swc1   $f0, 0x14($a2)
/* 23C0 */ swc1   $f2, 0x8($a2)
/* 23C4 */ sh     $zero, 0x0($a2)
/* 23C8 */ sh     $zero, 0x2($a2)
/* 23CC */ sh     $zero, 0x4($a2)
.L23D0:
/* 23D0 */ beqz   $a2, .L23F0
/* 23D4 */ nop
/* 23D8 */ lwc1   $f6, 0xC($a2)
/* 23DC */ swc1   $f6, 0x84($sp)
/* 23E0 */ lwc1   $f8, 0x10($a2)
/* 23E4 */ swc1   $f8, 0x80($sp)
/* 23E8 */ lwc1   $f10, 0x14($a2)
/* 23EC */ swc1   $f10, 0x7C($sp)
.L23F0:
/* 23F0 */ lw     $t9, GOT_func_800155C4($gp)
/* 23F4 */ or     $a0, $zero, $zero
/* 23F8 */ ori    $a1, $zero, 0xFFFF
/* 23FC */ jalr   $t9
/* 2400 */ nop
/* 2404 */ lw     $gp, 0x18($sp)
/* 2408 */ sh     $v0, 0x58($sp)
/* 240C */ or     $a0, $zero, $zero
/* 2410 */ lw     $t9, GOT_func_800155C4($gp)
/* 2414 */ ori    $a1, $zero, 0xFFFF
/* 2418 */ jalr   $t9
/* 241C */ nop
/* 2420 */ lw     $gp, 0x18($sp)
/* 2424 */ sh     $v0, 0x5A($sp)
/* 2428 */ or     $a0, $zero, $zero
/* 242C */ lw     $t9, GOT_func_800155C4($gp)
/* 2430 */ ori    $a1, $zero, 0xFFFF
/* 2434 */ jalr   $t9
/* 2438 */ nop
/* 243C */ lw     $gp, 0x18($sp)
/* 2440 */ mtc1   $zero, $f0
/* 2444 */ sh     $v0, 0x58($sp)
/* 2448 */ lw     $t9, GOT_func_800155C4($gp)
/* 244C */ addiu  $a0, $zero, 0x1E
/* 2450 */ addiu  $a1, $zero, 0x28
/* 2454 */ swc1   $f0, 0x64($sp)
/* 2458 */ swc1   $f0, 0x68($sp)
/* 245C */ jalr   $t9
/* 2460 */ swc1   $f0, 0x6C($sp)
/* 2464 */ lw     $gp, 0x18($sp)
/* 2468 */ mtc1   $v0, $f16
/* 246C */ addiu  $a0, $zero, 0x50
/* 2470 */ lw     $at, GOT_ro($gp)
/* 2474 */ cvt.s.w $f18, $f16
/* 2478 */ lw     $t9, GOT_func_800155C4($gp)
/* 247C */ lwc1   $f4, %lo(ro_2E4)($at)
/* 2480 */ addiu  $a1, $zero, 0x64
/* 2484 */ mul.s  $f6, $f18, $f4
/* 2488 */ jalr   $t9
/* 248C */ swc1   $f6, 0x88($sp)
/* 2490 */ lui    $t0, 0x610
/* 2494 */ addiu  $t8, $zero, 0xFF
/* 2498 */ ori    $t0, $t0, 0x110
/* 249C */ addiu  $t1, $zero, 0x206
/* 24A0 */ lw     $gp, 0x18($sp)
/* 24A4 */ sw     $v0, 0x54($sp)
/* 24A8 */ sb     $t8, 0xAC($sp)
/* 24AC */ sw     $t0, 0x90($sp)
/* 24B0 */ b      .L362C
/* 24B4 */ sh     $t1, 0x8E($sp)
.L24B8:
/* 24B8 */ lw     $t9, GOT_func_800155C4($gp)
/* 24BC */ addiu  $a0, $zero, -0xC8
/* 24C0 */ addiu  $a1, $zero, 0xC8
/* 24C4 */ jalr   $t9
/* 24C8 */ nop
/* 24CC */ mtc1   $v0, $f8
/* 24D0 */ lw     $gp, 0x18($sp)
/* 24D4 */ or     $a0, $zero, $zero
/* 24D8 */ cvt.s.w $f10, $f8
/* 24DC */ lw     $t9, GOT_func_800155C4($gp)
/* 24E0 */ addiu  $a1, $zero, 0x14
/* 24E4 */ jalr   $t9
/* 24E8 */ swc1   $f10, 0x84($sp)
/* 24EC */ mtc1   $v0, $f16
/* 24F0 */ lw     $gp, 0x18($sp)
/* 24F4 */ addiu  $a0, $zero, -0x190
/* 24F8 */ cvt.s.w $f18, $f16
/* 24FC */ lw     $t9, GOT_func_800155C4($gp)
/* 2500 */ addiu  $a1, $zero, 0x190
/* 2504 */ jalr   $t9
/* 2508 */ swc1   $f18, 0x80($sp)
/* 250C */ lw     $gp, 0x18($sp)
/* 2510 */ mtc1   $v0, $f4
/* 2514 */ addiu  $a0, $zero, 0xA
/* 2518 */ lw     $at, GOT_ro($gp)
/* 251C */ cvt.s.w $f6, $f4
/* 2520 */ lw     $t9, GOT_func_800155C4($gp)
/* 2524 */ lwc1   $f8, %lo(ro_2E8)($at)
/* 2528 */ addiu  $a1, $zero, 0x14
/* 252C */ mul.s  $f10, $f6, $f8
/* 2530 */ jalr   $t9
/* 2534 */ swc1   $f10, 0x7C($sp)
/* 2538 */ lw     $gp, 0x18($sp)
/* 253C */ mtc1   $v0, $f16
/* 2540 */ addiu  $a0, $zero, 0x212
/* 2544 */ lw     $at, GOT_ro($gp)
/* 2548 */ cvt.s.w $f18, $f16
/* 254C */ lw     $t9, GOT_func_800155C4($gp)
/* 2550 */ lwc1   $f4, %lo(ro_2EC)($at)
/* 2554 */ lw     $at, GOT_ro($gp)
/* 2558 */ addiu  $a1, $zero, 0x2A8
/* 255C */ mul.s  $f6, $f18, $f4
/* 2560 */ lwc1   $f8, %lo(ro_2F0)($at)
/* 2564 */ swc1   $f8, 0x88($sp)
/* 2568 */ jalr   $t9
/* 256C */ swc1   $f6, 0x74($sp)
/* 2570 */ lui    $t3, 0x8048
/* 2574 */ addiu  $t2, $zero, 0xFF
/* 2578 */ ori    $t3, $t3, 0x208
/* 257C */ addiu  $t4, $zero, 0x47
/* 2580 */ lw     $gp, 0x18($sp)
/* 2584 */ sw     $v0, 0x54($sp)
/* 2588 */ sb     $t2, 0xAC($sp)
/* 258C */ sw     $t3, 0x90($sp)
/* 2590 */ b      .L362C
/* 2594 */ sh     $t4, 0x8E($sp)
.L2598:
/* 2598 */ lw     $t9, GOT_func_800155C4($gp)
/* 259C */ addiu  $a0, $zero, -0x14
/* 25A0 */ addiu  $a1, $zero, 0x14
/* 25A4 */ jalr   $t9
/* 25A8 */ nop
/* 25AC */ lw     $gp, 0x18($sp)
/* 25B0 */ mtc1   $v0, $f10
/* 25B4 */ addiu  $a0, $zero, -0x14
/* 25B8 */ lw     $at, GOT_ro($gp)
/* 25BC */ cvt.s.w $f16, $f10
/* 25C0 */ lw     $t9, GOT_func_800155C4($gp)
/* 25C4 */ lwc1   $f18, %lo(ro_2F4)($at)
/* 25C8 */ addiu  $a1, $zero, 0x14
/* 25CC */ mul.s  $f4, $f16, $f18
/* 25D0 */ jalr   $t9
/* 25D4 */ swc1   $f4, 0x7C($sp)
/* 25D8 */ lw     $gp, 0x18($sp)
/* 25DC */ mtc1   $v0, $f6
/* 25E0 */ addiu  $a0, $zero, -0x1E
/* 25E4 */ lw     $at, GOT_ro($gp)
/* 25E8 */ cvt.s.w $f8, $f6
/* 25EC */ lw     $t9, GOT_func_800155C4($gp)
/* 25F0 */ lwc1   $f10, %lo(ro_2F8)($at)
/* 25F4 */ addiu  $a1, $zero, 0x1E
/* 25F8 */ mul.s  $f16, $f8, $f10
/* 25FC */ jalr   $t9
/* 2600 */ swc1   $f16, 0x84($sp)
/* 2604 */ lw     $gp, 0x18($sp)
/* 2608 */ mtc1   $v0, $f18
/* 260C */ addiu  $a0, $zero, -0x1E
/* 2610 */ lw     $at, GOT_ro($gp)
/* 2614 */ cvt.s.w $f4, $f18
/* 2618 */ lw     $t9, GOT_func_800155C4($gp)
/* 261C */ lwc1   $f6, %lo(ro_2FC)($at)
/* 2620 */ addiu  $a1, $zero, 0x1E
/* 2624 */ mul.s  $f12, $f4, $f6
/* 2628 */ jalr   $t9
/* 262C */ swc1   $f12, 0x70($sp)
/* 2630 */ lw     $gp, 0x18($sp)
/* 2634 */ mtc1   $v0, $f8
/* 2638 */ addiu  $a0, $zero, -0x1E
/* 263C */ lw     $at, GOT_ro($gp)
/* 2640 */ cvt.s.w $f10, $f8
/* 2644 */ lw     $t9, GOT_func_800155C4($gp)
/* 2648 */ lwc1   $f16, %lo(ro_300)($at)
/* 264C */ addiu  $a1, $zero, 0x1E
/* 2650 */ mul.s  $f18, $f10, $f16
/* 2654 */ jalr   $t9
/* 2658 */ swc1   $f18, 0x74($sp)
/* 265C */ lw     $gp, 0x18($sp)
/* 2660 */ mtc1   $v0, $f4
/* 2664 */ addiu  $a0, $zero, 0xA
/* 2668 */ lw     $at, GOT_ro($gp)
/* 266C */ cvt.s.w $f6, $f4
/* 2670 */ lw     $t9, GOT_func_800155C4($gp)
/* 2674 */ lwc1   $f8, %lo(ro_304)($at)
/* 2678 */ addiu  $a1, $zero, 0xF
/* 267C */ mul.s  $f10, $f6, $f8
/* 2680 */ jalr   $t9
/* 2684 */ swc1   $f10, 0x78($sp)
/* 2688 */ lw     $gp, 0x18($sp)
/* 268C */ mtc1   $v0, $f16
/* 2690 */ addiu  $a0, $zero, 0x5A
/* 2694 */ lw     $at, GOT_ro($gp)
/* 2698 */ cvt.s.w $f18, $f16
/* 269C */ lw     $t9, GOT_func_800155C4($gp)
/* 26A0 */ lwc1   $f4, %lo(ro_308)($at)
/* 26A4 */ addiu  $a1, $zero, 0x8C
/* 26A8 */ mul.s  $f6, $f18, $f4
/* 26AC */ jalr   $t9
/* 26B0 */ swc1   $f6, 0x88($sp)
/* 26B4 */ lui    $t5, 0x8040
/* 26B8 */ ori    $t5, $t5, 0x201
/* 26BC */ addiu  $t6, $zero, 0x23B
/* 26C0 */ lw     $gp, 0x18($sp)
/* 26C4 */ sw     $v0, 0x54($sp)
/* 26C8 */ sw     $t5, 0x90($sp)
/* 26CC */ sb     $zero, 0xAD($sp)
/* 26D0 */ b      .L362C
/* 26D4 */ sh     $t6, 0x8E($sp)
.L26D8:
/* 26D8 */ bnez   $a2, .L2704
/* 26DC */ lui    $at, 0x4170
/* 26E0 */ lw     $v0, GOT_bss($gp)
/* 26E4 */ addiu  $a2, $v0, %lo(bss_0)
/* 26E8 */ swc1   $f0, 0xC($a2)
/* 26EC */ swc1   $f0, 0x10($a2)
/* 26F0 */ swc1   $f0, 0x14($a2)
/* 26F4 */ swc1   $f2, 0x8($a2)
/* 26F8 */ sh     $zero, 0x0($a2)
/* 26FC */ sh     $zero, 0x2($a2)
/* 2700 */ sh     $zero, 0x4($a2)
.L2704:
/* 2704 */ beql   $a2, $zero, .L2724
/* 2708 */ mtc1   $at, $f16
/* 270C */ lwc1   $f8, 0xC($a2)
/* 2710 */ swc1   $f8, 0x84($sp)
/* 2714 */ lwc1   $f10, 0x10($a2)
/* 2718 */ b      .L2734
/* 271C */ swc1   $f10, 0x80($sp)
/* 2720 */ mtc1   $at, $f16
.L2724:
/* 2724 */ lui    $at, 0x4120
/* 2728 */ mtc1   $at, $f18
/* 272C */ swc1   $f16, 0x84($sp)
/* 2730 */ swc1   $f18, 0x80($sp)
.L2734:
/* 2734 */ lw     $t9, GOT_func_800155C4($gp)
/* 2738 */ addiu  $a0, $zero, 0x1E
/* 273C */ addiu  $a1, $zero, 0x28
/* 2740 */ jalr   $t9
/* 2744 */ nop
/* 2748 */ lw     $gp, 0x18($sp)
/* 274C */ mtc1   $v0, $f4
/* 2750 */ addiu  $a0, $zero, -0xA
/* 2754 */ lw     $at, GOT_ro($gp)
/* 2758 */ cvt.s.w $f6, $f4
/* 275C */ lw     $t9, GOT_func_800155C4($gp)
/* 2760 */ lwc1   $f8, %lo(ro_30C)($at)
/* 2764 */ addiu  $a1, $zero, 0xA
/* 2768 */ mul.s  $f10, $f6, $f8
/* 276C */ jalr   $t9
/* 2770 */ swc1   $f10, 0x78($sp)
/* 2774 */ lw     $gp, 0x18($sp)
/* 2778 */ mtc1   $v0, $f16
/* 277C */ addiu  $a0, $zero, -0x4
/* 2780 */ lw     $at, GOT_ro($gp)
/* 2784 */ cvt.s.w $f18, $f16
/* 2788 */ lw     $t9, GOT_func_800155C4($gp)
/* 278C */ lwc1   $f4, %lo(ro_310)($at)
/* 2790 */ addiu  $a1, $zero, 0x4
/* 2794 */ mul.s  $f12, $f18, $f4
/* 2798 */ jalr   $t9
/* 279C */ swc1   $f12, 0x70($sp)
/* 27A0 */ lw     $gp, 0x18($sp)
/* 27A4 */ mtc1   $v0, $f6
/* 27A8 */ addiu  $a0, $zero, 0xA
/* 27AC */ lw     $at, GOT_ro($gp)
/* 27B0 */ cvt.s.w $f8, $f6
/* 27B4 */ lw     $t9, GOT_func_800155C4($gp)
/* 27B8 */ lwc1   $f10, %lo(ro_314)($at)
/* 27BC */ addiu  $a1, $zero, 0x32
/* 27C0 */ mul.s  $f16, $f8, $f10
/* 27C4 */ jalr   $t9
/* 27C8 */ swc1   $f16, 0x74($sp)
/* 27CC */ lw     $gp, 0x18($sp)
/* 27D0 */ mtc1   $v0, $f18
/* 27D4 */ or     $a0, $zero, $zero
/* 27D8 */ lw     $at, GOT_ro($gp)
/* 27DC */ cvt.s.w $f4, $f18
/* 27E0 */ lw     $t9, GOT_func_800155C4($gp)
/* 27E4 */ lwc1   $f6, %lo(ro_318)($at)
/* 27E8 */ addiu  $a1, $zero, 0xA
/* 27EC */ mul.s  $f8, $f4, $f6
/* 27F0 */ jalr   $t9
/* 27F4 */ swc1   $f8, 0x88($sp)
/* 27F8 */ lui    $t0, 0x4018
/* 27FC */ addiu  $t7, $v0, 0x50
/* 2800 */ addiu  $t9, $zero, 0xFF
/* 2804 */ addiu  $t8, $zero, 0x8E
/* 2808 */ ori    $t0, $t0, 0x100
/* 280C */ sw     $t7, 0x54($sp)
/* 2810 */ lw     $gp, 0x18($sp)
/* 2814 */ sb     $t9, 0xAC($sp)
/* 2818 */ sh     $t8, 0x8E($sp)
/* 281C */ b      .L362C
/* 2820 */ sw     $t0, 0x90($sp)
.L2824:
/* 2824 */ bnez   $a2, .L2850
/* 2828 */ lui    $at, 0x4170
/* 282C */ lw     $v0, GOT_bss($gp)
/* 2830 */ addiu  $a2, $v0, %lo(bss_0)
/* 2834 */ swc1   $f0, 0xC($a2)
/* 2838 */ swc1   $f0, 0x10($a2)
/* 283C */ swc1   $f0, 0x14($a2)
/* 2840 */ swc1   $f2, 0x8($a2)
/* 2844 */ sh     $zero, 0x0($a2)
/* 2848 */ sh     $zero, 0x2($a2)
/* 284C */ sh     $zero, 0x4($a2)
.L2850:
/* 2850 */ beql   $a2, $zero, .L2870
/* 2854 */ mtc1   $at, $f18
/* 2858 */ lwc1   $f10, 0xC($a2)
/* 285C */ swc1   $f10, 0x84($sp)
/* 2860 */ lwc1   $f16, 0x10($a2)
/* 2864 */ b      .L2880
/* 2868 */ swc1   $f16, 0x80($sp)
/* 286C */ mtc1   $at, $f18
.L2870:
/* 2870 */ lui    $at, 0x4120
/* 2874 */ mtc1   $at, $f4
/* 2878 */ swc1   $f18, 0x84($sp)
/* 287C */ swc1   $f4, 0x80($sp)
.L2880:
/* 2880 */ lw     $t9, GOT_func_800155C4($gp)
/* 2884 */ addiu  $a0, $zero, 0x1E
/* 2888 */ addiu  $a1, $zero, 0x28
/* 288C */ jalr   $t9
/* 2890 */ nop
/* 2894 */ lw     $gp, 0x18($sp)
/* 2898 */ mtc1   $v0, $f6
/* 289C */ addiu  $a0, $zero, -0xA
/* 28A0 */ lw     $at, GOT_ro($gp)
/* 28A4 */ cvt.s.w $f8, $f6
/* 28A8 */ lw     $t9, GOT_func_800155C4($gp)
/* 28AC */ lwc1   $f10, %lo(ro_31C)($at)
/* 28B0 */ addiu  $a1, $zero, 0xA
/* 28B4 */ mul.s  $f16, $f8, $f10
/* 28B8 */ jalr   $t9
/* 28BC */ swc1   $f16, 0x78($sp)
/* 28C0 */ lw     $gp, 0x18($sp)
/* 28C4 */ mtc1   $v0, $f18
/* 28C8 */ addiu  $a0, $zero, -0x4
/* 28CC */ lw     $at, GOT_ro($gp)
/* 28D0 */ cvt.s.w $f4, $f18
/* 28D4 */ lw     $t9, GOT_func_800155C4($gp)
/* 28D8 */ lwc1   $f6, %lo(ro_320)($at)
/* 28DC */ addiu  $a1, $zero, 0x4
/* 28E0 */ mul.s  $f12, $f4, $f6
/* 28E4 */ jalr   $t9
/* 28E8 */ swc1   $f12, 0x70($sp)
/* 28EC */ lw     $gp, 0x18($sp)
/* 28F0 */ mtc1   $v0, $f8
/* 28F4 */ addiu  $a0, $zero, 0x28
/* 28F8 */ lw     $at, GOT_ro($gp)
/* 28FC */ cvt.s.w $f10, $f8
/* 2900 */ lw     $t9, GOT_func_800155C4($gp)
/* 2904 */ lwc1   $f16, %lo(ro_324)($at)
/* 2908 */ addiu  $a1, $zero, 0x32
/* 290C */ mul.s  $f18, $f10, $f16
/* 2910 */ jalr   $t9
/* 2914 */ swc1   $f18, 0x74($sp)
/* 2918 */ lw     $gp, 0x18($sp)
/* 291C */ mtc1   $v0, $f4
/* 2920 */ or     $a0, $zero, $zero
/* 2924 */ lw     $at, GOT_ro($gp)
/* 2928 */ cvt.s.w $f6, $f4
/* 292C */ lw     $t9, GOT_func_800155C4($gp)
/* 2930 */ lwc1   $f8, %lo(ro_328)($at)
/* 2934 */ addiu  $a1, $zero, 0x3C
/* 2938 */ mul.s  $f10, $f6, $f8
/* 293C */ jalr   $t9
/* 2940 */ swc1   $f10, 0x88($sp)
/* 2944 */ lui    $t5, 0x4200
/* 2948 */ addiu  $t1, $v0, 0x50
/* 294C */ addiu  $t2, $zero, 0xFF
/* 2950 */ addiu  $t3, $zero, 0x8F
/* 2954 */ lui    $t4, 0x20
/* 2958 */ ori    $t5, $t5, 0x100
/* 295C */ sw     $t1, 0x54($sp)
/* 2960 */ lw     $gp, 0x18($sp)
/* 2964 */ sb     $t2, 0xAC($sp)
/* 2968 */ sh     $t3, 0x8E($sp)
/* 296C */ sw     $t4, 0x94($sp)
/* 2970 */ b      .L362C
/* 2974 */ sw     $t5, 0x90($sp)
.L2978:
/* 2978 */ lw     $t9, GOT_func_800155C4($gp)
/* 297C */ addiu  $a0, $zero, -0x8C
/* 2980 */ addiu  $a1, $zero, 0x8C
/* 2984 */ jalr   $t9
/* 2988 */ nop
/* 298C */ mtc1   $v0, $f16
/* 2990 */ lw     $gp, 0x18($sp)
/* 2994 */ addiu  $a0, $zero, -0x28
/* 2998 */ cvt.s.w $f18, $f16
/* 299C */ lw     $t9, GOT_func_800155C4($gp)
/* 29A0 */ addiu  $a1, $zero, 0x8C
/* 29A4 */ jalr   $t9
/* 29A8 */ swc1   $f18, 0x7C($sp)
/* 29AC */ mtc1   $v0, $f4
/* 29B0 */ lw     $gp, 0x18($sp)
/* 29B4 */ addiu  $a0, $zero, -0x8C
/* 29B8 */ cvt.s.w $f6, $f4
/* 29BC */ lw     $t9, GOT_func_800155C4($gp)
/* 29C0 */ addiu  $a1, $zero, 0x8C
/* 29C4 */ jalr   $t9
/* 29C8 */ swc1   $f6, 0x80($sp)
/* 29CC */ mtc1   $v0, $f8
/* 29D0 */ lw     $gp, 0x18($sp)
/* 29D4 */ addiu  $a0, $zero, -0x28
/* 29D8 */ cvt.s.w $f10, $f8
/* 29DC */ lw     $t9, GOT_func_800155C4($gp)
/* 29E0 */ addiu  $a1, $zero, 0x28
/* 29E4 */ jalr   $t9
/* 29E8 */ swc1   $f10, 0x84($sp)
/* 29EC */ lw     $gp, 0x18($sp)
/* 29F0 */ mtc1   $v0, $f16
/* 29F4 */ addiu  $a0, $zero, -0x28
/* 29F8 */ lw     $at, GOT_ro($gp)
/* 29FC */ cvt.s.w $f18, $f16
/* 2A00 */ lw     $t9, GOT_func_800155C4($gp)
/* 2A04 */ lwc1   $f4, %lo(ro_32C)($at)
/* 2A08 */ addiu  $a1, $zero, 0x28
/* 2A0C */ mul.s  $f12, $f18, $f4
/* 2A10 */ jalr   $t9
/* 2A14 */ swc1   $f12, 0x70($sp)
/* 2A18 */ lw     $gp, 0x18($sp)
/* 2A1C */ mtc1   $v0, $f6
/* 2A20 */ addiu  $a0, $zero, -0x28
/* 2A24 */ lw     $at, GOT_ro($gp)
/* 2A28 */ cvt.s.w $f8, $f6
/* 2A2C */ lw     $t9, GOT_func_800155C4($gp)
/* 2A30 */ lwc1   $f10, %lo(ro_330)($at)
/* 2A34 */ addiu  $a1, $zero, 0x28
/* 2A38 */ mul.s  $f16, $f8, $f10
/* 2A3C */ jalr   $t9
/* 2A40 */ swc1   $f16, 0x74($sp)
/* 2A44 */ lw     $gp, 0x18($sp)
/* 2A48 */ mtc1   $v0, $f18
/* 2A4C */ lui    $t0, 0x200
/* 2A50 */ lw     $at, GOT_ro($gp)
/* 2A54 */ cvt.s.w $f4, $f18
/* 2A58 */ addiu  $t6, $zero, 0x96
/* 2A5C */ lwc1   $f6, %lo(ro_334)($at)
/* 2A60 */ lw     $at, GOT_ro($gp)
/* 2A64 */ addiu  $t7, $zero, 0xFF
/* 2A68 */ addiu  $t9, $zero, 0x167
/* 2A6C */ mul.s  $f8, $f4, $f6
/* 2A70 */ lwc1   $f10, %lo(ro_338)($at)
/* 2A74 */ lui    $t8, 0x30
/* 2A78 */ ori    $t0, $t0, 0x110
/* 2A7C */ sw     $t6, 0x54($sp)
/* 2A80 */ sb     $t7, 0xAC($sp)
/* 2A84 */ sh     $t9, 0x8E($sp)
/* 2A88 */ swc1   $f8, 0x78($sp)
/* 2A8C */ sw     $t8, 0x94($sp)
/* 2A90 */ sw     $t0, 0x90($sp)
/* 2A94 */ b      .L362C
/* 2A98 */ swc1   $f10, 0x88($sp)
.L2A9C:
/* 2A9C */ bnez   $a2, .L2AC8
/* 2AA0 */ nop
/* 2AA4 */ lw     $v0, GOT_bss($gp)
/* 2AA8 */ addiu  $a2, $v0, %lo(bss_0)
/* 2AAC */ swc1   $f0, 0xC($a2)
/* 2AB0 */ swc1   $f0, 0x10($a2)
/* 2AB4 */ swc1   $f0, 0x14($a2)
/* 2AB8 */ swc1   $f2, 0x8($a2)
/* 2ABC */ sh     $zero, 0x0($a2)
/* 2AC0 */ sh     $zero, 0x2($a2)
/* 2AC4 */ sh     $zero, 0x4($a2)
.L2AC8:
/* 2AC8 */ lw     $t9, GOT_func_800155C4($gp)
/* 2ACC */ addiu  $a0, $zero, -0xA
/* 2AD0 */ addiu  $a1, $zero, -0xA
/* 2AD4 */ jalr   $t9
/* 2AD8 */ sw     $a2, 0xB8($sp)
/* 2ADC */ lw     $gp, 0x18($sp)
/* 2AE0 */ mtc1   $v0, $f16
/* 2AE4 */ addiu  $a0, $zero, -0x14
/* 2AE8 */ lw     $at, GOT_ro($gp)
/* 2AEC */ cvt.s.w $f18, $f16
/* 2AF0 */ lw     $t9, GOT_func_800155C4($gp)
/* 2AF4 */ lwc1   $f4, %lo(ro_33C)($at)
/* 2AF8 */ addiu  $a1, $zero, -0xA
/* 2AFC */ mul.s  $f6, $f18, $f4
/* 2B00 */ jalr   $t9
/* 2B04 */ swc1   $f6, 0x7C($sp)
/* 2B08 */ lw     $gp, 0x18($sp)
/* 2B0C */ mtc1   $v0, $f8
/* 2B10 */ addiu  $a0, $zero, -0xA
/* 2B14 */ lw     $at, GOT_ro($gp)
/* 2B18 */ cvt.s.w $f10, $f8
/* 2B1C */ lw     $t9, GOT_func_800155C4($gp)
/* 2B20 */ lwc1   $f16, %lo(ro_340)($at)
/* 2B24 */ addiu  $a1, $zero, 0xA
/* 2B28 */ mul.s  $f18, $f10, $f16
/* 2B2C */ jalr   $t9
/* 2B30 */ swc1   $f18, 0x80($sp)
/* 2B34 */ lw     $gp, 0x18($sp)
/* 2B38 */ mtc1   $v0, $f4
/* 2B3C */ addiu  $a0, $zero, -0xA
/* 2B40 */ lw     $at, GOT_ro($gp)
/* 2B44 */ cvt.s.w $f6, $f4
/* 2B48 */ lw     $t9, GOT_func_800155C4($gp)
/* 2B4C */ lwc1   $f8, %lo(ro_344)($at)
/* 2B50 */ addiu  $a1, $zero, 0xA
/* 2B54 */ mul.s  $f10, $f6, $f8
/* 2B58 */ jalr   $t9
/* 2B5C */ swc1   $f10, 0x84($sp)
/* 2B60 */ lw     $gp, 0x18($sp)
/* 2B64 */ mtc1   $v0, $f16
/* 2B68 */ addiu  $a0, $zero, -0xA
/* 2B6C */ lw     $at, GOT_ro($gp)
/* 2B70 */ cvt.s.w $f18, $f16
/* 2B74 */ lw     $t9, GOT_func_800155C4($gp)
/* 2B78 */ lwc1   $f4, %lo(ro_348)($at)
/* 2B7C */ addiu  $a1, $zero, 0xA
/* 2B80 */ mul.s  $f12, $f18, $f4
/* 2B84 */ jalr   $t9
/* 2B88 */ swc1   $f12, 0x70($sp)
/* 2B8C */ lw     $gp, 0x18($sp)
/* 2B90 */ mtc1   $v0, $f6
/* 2B94 */ lw     $a2, 0xB8($sp)
/* 2B98 */ lw     $at, GOT_ro($gp)
/* 2B9C */ cvt.s.w $f8, $f6
/* 2BA0 */ addiu  $t1, $zero, 0xFF
/* 2BA4 */ lwc1   $f10, %lo(ro_34C)($at)
/* 2BA8 */ sb     $t1, 0xAC($sp)
/* 2BAC */ lwc1   $f18, 0x7C($sp)
/* 2BB0 */ mul.s  $f16, $f8, $f10
/* 2BB4 */ beqz   $a2, .L2BE8
/* 2BB8 */ swc1   $f16, 0x78($sp)
/* 2BBC */ lwc1   $f4, 0xC($a2)
/* 2BC0 */ lwc1   $f8, 0x80($sp)
/* 2BC4 */ add.s  $f6, $f18, $f4
/* 2BC8 */ lwc1   $f18, 0x84($sp)
/* 2BCC */ swc1   $f6, 0x7C($sp)
/* 2BD0 */ lwc1   $f10, 0x10($a2)
/* 2BD4 */ add.s  $f16, $f8, $f10
/* 2BD8 */ swc1   $f16, 0x80($sp)
/* 2BDC */ lwc1   $f4, 0x14($a2)
/* 2BE0 */ add.s  $f6, $f18, $f4
/* 2BE4 */ swc1   $f6, 0x84($sp)
.L2BE8:
/* 2BE8 */ lw     $t9, GOT_func_800155C4($gp)
/* 2BEC */ addiu  $a0, $zero, 0xA
/* 2BF0 */ addiu  $a1, $zero, 0x14
/* 2BF4 */ jalr   $t9
/* 2BF8 */ nop
/* 2BFC */ lw     $gp, 0x18($sp)
/* 2C00 */ mtc1   $v0, $f8
/* 2C04 */ lui    $t3, 0x10
/* 2C08 */ lw     $at, GOT_ro($gp)
/* 2C0C */ cvt.s.w $f10, $f8
/* 2C10 */ lw     $t9, GOT_func_800155C4($gp)
/* 2C14 */ lwc1   $f16, %lo(ro_350)($at)
/* 2C18 */ addiu  $t2, $zero, 0x55
/* 2C1C */ ori    $t3, $t3, 0x200
/* 2C20 */ addiu  $t4, $zero, 0x125
/* 2C24 */ mul.s  $f18, $f10, $f16
/* 2C28 */ sw     $t2, 0x54($sp)
/* 2C2C */ sw     $t3, 0x90($sp)
/* 2C30 */ sh     $t4, 0x8E($sp)
/* 2C34 */ or     $a0, $zero, $zero
/* 2C38 */ addiu  $a1, $zero, 0x14
/* 2C3C */ jalr   $t9
/* 2C40 */ swc1   $f18, 0x88($sp)
/* 2C44 */ lw     $gp, 0x18($sp)
/* 2C48 */ addiu  $t5, $v0, 0x4
/* 2C4C */ ori    $t6, $zero, 0xFFFF
/* 2C50 */ lw     $t9, GOT_func_800155C4($gp)
/* 2C54 */ sb     $t5, 0xAD($sp)
/* 2C58 */ sh     $t6, 0xA4($sp)
/* 2C5C */ or     $a0, $zero, $zero
/* 2C60 */ jalr   $t9
/* 2C64 */ addiu  $a1, $zero, 0x2710
/* 2C68 */ addiu  $v1, $zero, 0xA
/* 2C6C */ lhu    $t9, 0xA4($sp)
/* 2C70 */ ori    $at, $zero, 0xD8EF
/* 2C74 */ addu   $a2, $v0, $at
/* 2C78 */ div    $zero, $t9, $v1
/* 2C7C */ andi   $t7, $a2, 0xFFFF
/* 2C80 */ or     $a2, $t7, $zero
/* 2C84 */ mflo   $t8
/* 2C88 */ addiu  $t1, $zero, 0xA0
/* 2C8C */ lw     $gp, 0x18($sp)
/* 2C90 */ div    $zero, $a2, $v1
/* 2C94 */ mflo   $t0
/* 2C98 */ sh     $zero, 0xA8($sp)
/* 2C9C */ bnez   $v1, .L2CA8
/* 2CA0 */ nop
/* 2CA4 */ break  7
.L2CA8:
/* 2CA8 */ addiu  $at, $zero, -0x1
/* 2CAC */ bne    $v1, $at, .L2CC0
/* 2CB0 */ lui    $at, 0x8000
/* 2CB4 */ bne    $t9, $at, .L2CC0
/* 2CB8 */ nop
/* 2CBC */ break  6
.L2CC0:
/* 2CC0 */ sw     $t8, 0x98($sp)
/* 2CC4 */ bnez   $v1, .L2CD0
/* 2CC8 */ nop
/* 2CCC */ break  7
.L2CD0:
/* 2CD0 */ addiu  $at, $zero, -0x1
/* 2CD4 */ bne    $v1, $at, .L2CE8
/* 2CD8 */ lui    $at, 0x8000
/* 2CDC */ bne    $a2, $at, .L2CE8
/* 2CE0 */ nop
/* 2CE4 */ break  6
.L2CE8:
/* 2CE8 */ sw     $t0, 0x9C($sp)
/* 2CEC */ sw     $zero, 0xA0($sp)
/* 2CF0 */ sw     $t1, 0x94($sp)
/* 2CF4 */ b      .L362C
/* 2CF8 */ sh     $a2, 0xA6($sp)
.L2CFC:
/* 2CFC */ lw     $at, GOT_ro($gp)
/* 2D00 */ lui    $t3, 0x8200
/* 2D04 */ addiu  $t2, $zero, 0x4B
/* 2D08 */ lwc1   $f4, %lo(ro_354)($at)
/* 2D0C */ ori    $t3, $t3, 0x108
/* 2D10 */ addiu  $t4, $zero, 0x80
/* 2D14 */ addiu  $t5, $zero, 0x8F
/* 2D18 */ addiu  $t6, $zero, 0xFF
/* 2D1C */ sw     $t2, 0x54($sp)
/* 2D20 */ sw     $t3, 0x90($sp)
/* 2D24 */ sw     $t4, 0x94($sp)
/* 2D28 */ sh     $t5, 0x8E($sp)
/* 2D2C */ sb     $t6, 0xAC($sp)
/* 2D30 */ b      .L362C
/* 2D34 */ swc1   $f4, 0x88($sp)
.L2D38:
/* 2D38 */ lui    $at, 0x4220
/* 2D3C */ mtc1   $at, $f6
/* 2D40 */ lw     $at, GOT_ro($gp)
/* 2D44 */ addiu  $t7, $zero, 0x190
/* 2D48 */ addiu  $t9, $zero, 0x100
/* 2D4C */ lwc1   $f8, %lo(ro_358)($at)
/* 2D50 */ addiu  $t8, $zero, 0x167
/* 2D54 */ addiu  $t0, $zero, 0x9B
/* 2D58 */ sw     $t7, 0x54($sp)
/* 2D5C */ sw     $t9, 0x94($sp)
/* 2D60 */ sh     $t8, 0x8E($sp)
/* 2D64 */ sb     $t0, 0xAC($sp)
/* 2D68 */ swc1   $f6, 0x80($sp)
/* 2D6C */ b      .L362C
/* 2D70 */ swc1   $f8, 0x88($sp)
.L2D74:
/* 2D74 */ bnez   $a2, .L2DA0
/* 2D78 */ lui    $at, 0x43C8
/* 2D7C */ lw     $v0, GOT_bss($gp)
/* 2D80 */ addiu  $a2, $v0, %lo(bss_0)
/* 2D84 */ swc1   $f0, 0xC($a2)
/* 2D88 */ swc1   $f0, 0x10($a2)
/* 2D8C */ swc1   $f0, 0x14($a2)
/* 2D90 */ swc1   $f2, 0x8($a2)
/* 2D94 */ sh     $zero, 0x0($a2)
/* 2D98 */ sh     $zero, 0x2($a2)
/* 2D9C */ sh     $zero, 0x4($a2)
.L2DA0:
/* 2DA0 */ beqz   $a2, .L2DB8
/* 2DA4 */ addiu  $a0, $zero, -0xA
/* 2DA8 */ lwc1   $f10, 0xC($a2)
/* 2DAC */ swc1   $f10, 0x7C($sp)
/* 2DB0 */ lwc1   $f16, 0x14($a2)
/* 2DB4 */ swc1   $f16, 0x84($sp)
.L2DB8:
/* 2DB8 */ lw     $t9, GOT_func_800155C4($gp)
/* 2DBC */ mtc1   $at, $f18
/* 2DC0 */ addiu  $a1, $zero, 0xA
/* 2DC4 */ jalr   $t9
/* 2DC8 */ swc1   $f18, 0x80($sp)
/* 2DCC */ lw     $gp, 0x18($sp)
/* 2DD0 */ mtc1   $v0, $f4
/* 2DD4 */ addiu  $a0, $zero, 0x32
/* 2DD8 */ lw     $at, GOT_ro($gp)
/* 2DDC */ cvt.s.w $f6, $f4
/* 2DE0 */ lw     $t9, GOT_func_800155C4($gp)
/* 2DE4 */ lwc1   $f8, %lo(ro_35C)($at)
/* 2DE8 */ lw     $at, GOT_ro($gp)
/* 2DEC */ addiu  $a1, $zero, 0x64
/* 2DF0 */ mul.s  $f10, $f6, $f8
/* 2DF4 */ lwc1   $f16, %lo(ro_360)($at)
/* 2DF8 */ add.s  $f12, $f10, $f16
/* 2DFC */ jalr   $t9
/* 2E00 */ swc1   $f12, 0x70($sp)
/* 2E04 */ lw     $gp, 0x18($sp)
/* 2E08 */ mtc1   $v0, $f18
/* 2E0C */ addiu  $a0, $zero, -0xA
/* 2E10 */ lw     $at, GOT_ro($gp)
/* 2E14 */ cvt.s.w $f4, $f18
/* 2E18 */ lw     $t9, GOT_func_800155C4($gp)
/* 2E1C */ lwc1   $f6, %lo(ro_364)($at)
/* 2E20 */ addiu  $a1, $zero, 0x1
/* 2E24 */ mul.s  $f8, $f4, $f6
/* 2E28 */ jalr   $t9
/* 2E2C */ swc1   $f8, 0x74($sp)
/* 2E30 */ lw     $gp, 0x18($sp)
/* 2E34 */ mtc1   $v0, $f10
/* 2E38 */ lui    $t2, 0x300
/* 2E3C */ lw     $at, GOT_ro($gp)
/* 2E40 */ cvt.s.w $f16, $f10
/* 2E44 */ addiu  $t1, $zero, 0xC8
/* 2E48 */ lwc1   $f18, %lo(ro_368)($at)
/* 2E4C */ lw     $at, GOT_ro($gp)
/* 2E50 */ ori    $t2, $t2, 0x8000
/* 2E54 */ lui    $t3, 0x20
/* 2E58 */ mul.s  $f4, $f16, $f18
/* 2E5C */ lwc1   $f6, %lo(ro_36C)($at)
/* 2E60 */ lw     $at, GOT_ro($gp)
/* 2E64 */ addiu  $t4, $zero, 0x167
/* 2E68 */ addiu  $t5, $zero, 0xFF
/* 2E6C */ lwc1   $f10, %lo(ro_370)($at)
/* 2E70 */ sw     $t1, 0x54($sp)
/* 2E74 */ add.s  $f8, $f4, $f6
/* 2E78 */ sw     $t2, 0x90($sp)
/* 2E7C */ sw     $t3, 0x94($sp)
/* 2E80 */ sh     $t4, 0x8E($sp)
/* 2E84 */ swc1   $f8, 0x78($sp)
/* 2E88 */ sb     $t5, 0xAC($sp)
/* 2E8C */ b      .L362C
/* 2E90 */ swc1   $f10, 0x88($sp)
.L2E94:
/* 2E94 */ lw     $t9, GOT_func_800155C4($gp)
/* 2E98 */ addiu  $a0, $zero, -0xA
/* 2E9C */ addiu  $a1, $zero, 0xA
/* 2EA0 */ jalr   $t9
/* 2EA4 */ nop
/* 2EA8 */ lw     $gp, 0x18($sp)
/* 2EAC */ mtc1   $v0, $f16
/* 2EB0 */ addiu  $a0, $zero, 0x32
/* 2EB4 */ lw     $at, GOT_ro($gp)
/* 2EB8 */ cvt.s.w $f18, $f16
/* 2EBC */ lw     $t9, GOT_func_800155C4($gp)
/* 2EC0 */ lwc1   $f4, %lo(ro_374)($at)
/* 2EC4 */ lw     $at, GOT_ro($gp)
/* 2EC8 */ addiu  $a1, $zero, 0x64
/* 2ECC */ mul.s  $f6, $f18, $f4
/* 2ED0 */ lwc1   $f8, %lo(ro_378)($at)
/* 2ED4 */ add.s  $f12, $f6, $f8
/* 2ED8 */ jalr   $t9
/* 2EDC */ swc1   $f12, 0x70($sp)
/* 2EE0 */ lw     $gp, 0x18($sp)
/* 2EE4 */ mtc1   $v0, $f10
/* 2EE8 */ addiu  $a0, $zero, -0xA
/* 2EEC */ lw     $at, GOT_ro($gp)
/* 2EF0 */ cvt.s.w $f16, $f10
/* 2EF4 */ lw     $t9, GOT_func_800155C4($gp)
/* 2EF8 */ lwc1   $f18, %lo(ro_37C)($at)
/* 2EFC */ addiu  $a1, $zero, 0x1
/* 2F00 */ mul.s  $f4, $f16, $f18
/* 2F04 */ jalr   $t9
/* 2F08 */ swc1   $f4, 0x74($sp)
/* 2F0C */ lw     $gp, 0x18($sp)
/* 2F10 */ mtc1   $v0, $f6
/* 2F14 */ addiu  $t6, $zero, 0x50
/* 2F18 */ lw     $at, GOT_ro($gp)
/* 2F1C */ cvt.s.w $f8, $f6
/* 2F20 */ lui    $t7, 0x300
/* 2F24 */ lwc1   $f10, %lo(ro_380)($at)
/* 2F28 */ lw     $at, GOT_ro($gp)
/* 2F2C */ lui    $t9, 0x20
/* 2F30 */ addiu  $t8, $zero, 0x167
/* 2F34 */ mul.s  $f16, $f8, $f10
/* 2F38 */ lwc1   $f18, %lo(ro_384)($at)
/* 2F3C */ lw     $at, GOT_ro($gp)
/* 2F40 */ addiu  $t0, $zero, 0xFF
/* 2F44 */ sw     $t6, 0x54($sp)
/* 2F48 */ lwc1   $f6, %lo(ro_388)($at)
/* 2F4C */ sw     $t7, 0x90($sp)
/* 2F50 */ add.s  $f4, $f16, $f18
/* 2F54 */ sw     $t9, 0x94($sp)
/* 2F58 */ sh     $t8, 0x8E($sp)
/* 2F5C */ sb     $t0, 0xAC($sp)
/* 2F60 */ swc1   $f4, 0x78($sp)
/* 2F64 */ b      .L362C
/* 2F68 */ swc1   $f6, 0x88($sp)
.L2F6C:
/* 2F6C */ bnez   $a2, .L2F98
/* 2F70 */ nop
/* 2F74 */ lw     $v0, GOT_bss($gp)
/* 2F78 */ addiu  $v0, $v0, %lo(bss_0)
/* 2F7C */ swc1   $f0, 0xC($v0)
/* 2F80 */ swc1   $f0, 0x10($v0)
/* 2F84 */ swc1   $f0, 0x14($v0)
/* 2F88 */ swc1   $f2, 0x8($v0)
/* 2F8C */ sh     $zero, 0x0($v0)
/* 2F90 */ sh     $zero, 0x2($v0)
/* 2F94 */ sh     $zero, 0x4($v0)
.L2F98:
/* 2F98 */ lw     $t9, GOT_func_800155C4($gp)
/* 2F9C */ addiu  $a0, $zero, -0x5
/* 2FA0 */ addiu  $a1, $zero, 0x5
/* 2FA4 */ jalr   $t9
/* 2FA8 */ nop
/* 2FAC */ mtc1   $v0, $f8
/* 2FB0 */ lw     $gp, 0x18($sp)
/* 2FB4 */ addiu  $a0, $zero, 0x1
/* 2FB8 */ cvt.s.w $f10, $f8
/* 2FBC */ lw     $t9, GOT_func_800155C4($gp)
/* 2FC0 */ addiu  $a1, $zero, 0x5
/* 2FC4 */ jalr   $t9
/* 2FC8 */ swc1   $f10, 0x7C($sp)
/* 2FCC */ mtc1   $v0, $f16
/* 2FD0 */ lw     $gp, 0x18($sp)
/* 2FD4 */ addiu  $a0, $zero, -0x5
/* 2FD8 */ cvt.s.w $f18, $f16
/* 2FDC */ lw     $t9, GOT_func_800155C4($gp)
/* 2FE0 */ addiu  $a1, $zero, 0x5
/* 2FE4 */ jalr   $t9
/* 2FE8 */ swc1   $f18, 0x80($sp)
/* 2FEC */ mtc1   $v0, $f4
/* 2FF0 */ lw     $gp, 0x18($sp)
/* 2FF4 */ or     $a0, $zero, $zero
/* 2FF8 */ cvt.s.w $f6, $f4
/* 2FFC */ lw     $t9, GOT_func_800155C4($gp)
/* 3000 */ addiu  $a1, $zero, 0x258
/* 3004 */ jalr   $t9
/* 3008 */ swc1   $f6, 0x84($sp)
/* 300C */ lw     $gp, 0x18($sp)
/* 3010 */ mtc1   $v0, $f8
/* 3014 */ or     $a0, $zero, $zero
/* 3018 */ lw     $at, GOT_ro($gp)
/* 301C */ cvt.s.w $f10, $f8
/* 3020 */ lw     $t9, GOT_func_800155C4($gp)
/* 3024 */ lwc1   $f16, %lo(ro_38C)($at)
/* 3028 */ lw     $at, GOT_ro($gp)
/* 302C */ addiu  $a1, $zero, 0xC8
/* 3030 */ mul.s  $f18, $f10, $f16
/* 3034 */ lwc1   $f4, %lo(ro_390)($at)
/* 3038 */ add.s  $f0, $f18, $f4
/* 303C */ jalr   $t9
/* 3040 */ swc1   $f0, 0x38($sp)
/* 3044 */ lw     $gp, 0x18($sp)
/* 3048 */ mtc1   $v0, $f6
/* 304C */ lui    $at, 0x3F80
/* 3050 */ mtc1   $at, $f2
/* 3054 */ cvt.s.w $f8, $f6
/* 3058 */ lw     $at, GOT_ro($gp)
/* 305C */ lw     $t9, GOT_func_800155C4($gp)
/* 3060 */ or     $a0, $zero, $zero
/* 3064 */ lwc1   $f10, %lo(ro_394)($at)
/* 3068 */ addiu  $a1, $zero, 0x14
/* 306C */ mul.s  $f16, $f8, $f10
/* 3070 */ add.s  $f18, $f16, $f2
/* 3074 */ jalr   $t9
/* 3078 */ swc1   $f18, 0x74($sp)
/* 307C */ lw     $gp, 0x18($sp)
/* 3080 */ mtc1   $v0, $f4
/* 3084 */ lwc1   $f0, 0x38($sp)
/* 3088 */ lw     $at, GOT_ro($gp)
/* 308C */ cvt.s.w $f6, $f4
/* 3090 */ lwc1   $f18, 0x74($sp)
/* 3094 */ lwc1   $f8, %lo(ro_398)($at)
/* 3098 */ lw     $at, GOT_ro($gp)
/* 309C */ lw     $t9, GOT_func_800155C4($gp)
/* 30A0 */ or     $a0, $zero, $zero
/* 30A4 */ mul.s  $f10, $f6, $f8
/* 30A8 */ lwc1   $f16, %lo(ro_39C)($at)
/* 30AC */ addiu  $a1, $zero, 0xA
/* 30B0 */ mul.s  $f4, $f18, $f0
/* 30B4 */ add.s  $f12, $f10, $f16
/* 30B8 */ swc1   $f4, 0x74($sp)
/* 30BC */ mul.s  $f12, $f12, $f0
/* 30C0 */ jalr   $t9
/* 30C4 */ swc1   $f12, 0x70($sp)
/* 30C8 */ lw     $gp, 0x18($sp)
/* 30CC */ mtc1   $v0, $f6
/* 30D0 */ addiu  $a0, $zero, 0xB4
/* 30D4 */ lw     $at, GOT_ro($gp)
/* 30D8 */ cvt.s.w $f8, $f6
/* 30DC */ lw     $t9, GOT_func_800155C4($gp)
/* 30E0 */ lwc1   $f10, %lo(ro_3A0)($at)
/* 30E4 */ lw     $at, GOT_ro($gp)
/* 30E8 */ addiu  $a1, $zero, 0xC8
/* 30EC */ mul.s  $f16, $f8, $f10
/* 30F0 */ lwc1   $f18, %lo(ro_3A4)($at)
/* 30F4 */ add.s  $f4, $f16, $f18
/* 30F8 */ jalr   $t9
/* 30FC */ swc1   $f4, 0x88($sp)
/* 3100 */ lui    $t2, 0x300
/* 3104 */ addiu  $t1, $zero, 0xFF
/* 3108 */ ori    $t2, $t2, 0x120
/* 310C */ lui    $t3, 0x20
/* 3110 */ addiu  $t4, $zero, 0x8F
/* 3114 */ addiu  $t5, $zero, 0x385
/* 3118 */ lw     $gp, 0x18($sp)
/* 311C */ sw     $v0, 0x54($sp)
/* 3120 */ sb     $t1, 0xAC($sp)
/* 3124 */ sw     $t2, 0x90($sp)
/* 3128 */ sw     $t3, 0x94($sp)
/* 312C */ sh     $t4, 0x8E($sp)
/* 3130 */ b      .L362C
/* 3134 */ sw     $t5, 0x50($sp)
.L3138:
/* 3138 */ lw     $t9, GOT_func_800155C4($gp)
/* 313C */ or     $a0, $zero, $zero
/* 3140 */ addiu  $a1, $zero, 0x10
/* 3144 */ jalr   $t9
/* 3148 */ nop
/* 314C */ mtc1   $v0, $f6
/* 3150 */ lw     $gp, 0x18($sp)
/* 3154 */ addiu  $a0, $zero, -0x2E
/* 3158 */ cvt.s.w $f8, $f6
/* 315C */ lw     $t9, GOT_func_800155C4($gp)
/* 3160 */ addiu  $a1, $zero, 0x2E
/* 3164 */ jalr   $t9
/* 3168 */ swc1   $f8, 0x7C($sp)
/* 316C */ mtc1   $v0, $f10
/* 3170 */ lw     $gp, 0x18($sp)
/* 3174 */ addiu  $a0, $zero, 0x10
/* 3178 */ cvt.s.w $f16, $f10
/* 317C */ lw     $t9, GOT_func_800155C4($gp)
/* 3180 */ addiu  $a1, $zero, 0x1E
/* 3184 */ jalr   $t9
/* 3188 */ swc1   $f16, 0x84($sp)
/* 318C */ lw     $gp, 0x18($sp)
/* 3190 */ mtc1   $v0, $f18
/* 3194 */ addiu  $t6, $zero, 0x64
/* 3198 */ lw     $at, GOT_ro($gp)
/* 319C */ cvt.s.w $f4, $f18
/* 31A0 */ lw     $t1, GOT_data($gp)
/* 31A4 */ lwc1   $f6, %lo(ro_3A8)($at)
/* 31A8 */ lw     $at, GOT_ro($gp)
/* 31AC */ lw     $t1, %lo(data_C)($t1)
/* 31B0 */ addiu  $t7, $zero, 0x37
/* 31B4 */ mul.s  $f8, $f4, $f6
/* 31B8 */ lwc1   $f10, %lo(ro_3AC)($at)
/* 31BC */ addiu  $t9, $zero, 0x10
/* 31C0 */ addiu  $t8, $zero, 0x100
/* 31C4 */ addiu  $t0, $zero, 0x100
/* 31C8 */ sw     $t6, 0x54($sp)
/* 31CC */ sb     $t7, 0xAC($sp)
/* 31D0 */ swc1   $f8, 0x74($sp)
/* 31D4 */ sb     $t9, 0xAD($sp)
/* 31D8 */ sw     $t8, 0x90($sp)
/* 31DC */ sw     $t0, 0x94($sp)
/* 31E0 */ sh     $t1, 0x8E($sp)
/* 31E4 */ b      .L362C
/* 31E8 */ swc1   $f10, 0x88($sp)
.L31EC:
/* 31EC */ lw     $t9, GOT_func_800155C4($gp)
/* 31F0 */ addiu  $a0, $zero, -0x37
/* 31F4 */ addiu  $a1, $zero, 0x37
/* 31F8 */ jalr   $t9
/* 31FC */ nop
/* 3200 */ mtc1   $v0, $f16
/* 3204 */ lw     $gp, 0x18($sp)
/* 3208 */ addiu  $a0, $zero, 0xA
/* 320C */ cvt.s.w $f18, $f16
/* 3210 */ lw     $t9, GOT_func_800155C4($gp)
/* 3214 */ addiu  $a1, $zero, 0xF
/* 3218 */ jalr   $t9
/* 321C */ swc1   $f18, 0x7C($sp)
/* 3220 */ mtc1   $v0, $f4
/* 3224 */ lw     $gp, 0x18($sp)
/* 3228 */ addiu  $a0, $zero, -0x37
/* 322C */ cvt.s.w $f6, $f4
/* 3230 */ lw     $t9, GOT_func_800155C4($gp)
/* 3234 */ addiu  $a1, $zero, 0x37
/* 3238 */ jalr   $t9
/* 323C */ swc1   $f6, 0x80($sp)
/* 3240 */ mtc1   $v0, $f8
/* 3244 */ lw     $gp, 0x18($sp)
/* 3248 */ addiu  $a0, $zero, -0x8
/* 324C */ cvt.s.w $f10, $f8
/* 3250 */ lw     $t9, GOT_func_800155C4($gp)
/* 3254 */ addiu  $a1, $zero, 0x8
/* 3258 */ jalr   $t9
/* 325C */ swc1   $f10, 0x84($sp)
/* 3260 */ lw     $gp, 0x18($sp)
/* 3264 */ mtc1   $v0, $f16
/* 3268 */ addiu  $a0, $zero, 0xA
/* 326C */ lw     $at, GOT_ro($gp)
/* 3270 */ cvt.s.w $f18, $f16
/* 3274 */ lw     $t9, GOT_func_800155C4($gp)
/* 3278 */ lwc1   $f4, %lo(ro_3B0)($at)
/* 327C */ addiu  $a1, $zero, 0x14
/* 3280 */ mul.s  $f12, $f18, $f4
/* 3284 */ jalr   $t9
/* 3288 */ swc1   $f12, 0x70($sp)
/* 328C */ lw     $gp, 0x18($sp)
/* 3290 */ mtc1   $v0, $f6
/* 3294 */ addiu  $a0, $zero, -0x8
/* 3298 */ lw     $at, GOT_ro($gp)
/* 329C */ cvt.s.w $f8, $f6
/* 32A0 */ lw     $t9, GOT_func_800155C4($gp)
/* 32A4 */ lwc1   $f10, %lo(ro_3B4)($at)
/* 32A8 */ addiu  $a1, $zero, 0x8
/* 32AC */ mul.s  $f16, $f8, $f10
/* 32B0 */ jalr   $t9
/* 32B4 */ swc1   $f16, 0x74($sp)
/* 32B8 */ lw     $gp, 0x18($sp)
/* 32BC */ mtc1   $v0, $f18
/* 32C0 */ or     $a0, $zero, $zero
/* 32C4 */ lw     $at, GOT_ro($gp)
/* 32C8 */ cvt.s.w $f4, $f18
/* 32CC */ lw     $t9, GOT_func_800155C4($gp)
/* 32D0 */ lwc1   $f6, %lo(ro_3B8)($at)
/* 32D4 */ addiu  $a1, $zero, 0xA
/* 32D8 */ mul.s  $f8, $f4, $f6
/* 32DC */ jalr   $t9
/* 32E0 */ swc1   $f8, 0x78($sp)
/* 32E4 */ lw     $gp, 0x18($sp)
/* 32E8 */ mtc1   $v0, $f10
/* 32EC */ addiu  $a0, $zero, 0x78
/* 32F0 */ lw     $at, GOT_ro($gp)
/* 32F4 */ cvt.s.w $f16, $f10
/* 32F8 */ lw     $t9, GOT_func_800155C4($gp)
/* 32FC */ lwc1   $f18, %lo(ro_3BC)($at)
/* 3300 */ lw     $at, GOT_ro($gp)
/* 3304 */ addiu  $a1, $zero, 0x8C
/* 3308 */ mul.s  $f4, $f16, $f18
/* 330C */ lwc1   $f6, %lo(ro_3C0)($at)
/* 3310 */ add.s  $f8, $f4, $f6
/* 3314 */ jalr   $t9
/* 3318 */ swc1   $f8, 0x88($sp)
/* 331C */ lui    $t5, 0x100
/* 3320 */ addiu  $t2, $zero, 0xFF
/* 3324 */ addiu  $t3, $zero, 0x385
/* 3328 */ lui    $t4, 0x20
/* 332C */ ori    $t5, $t5, 0x1100
/* 3330 */ addiu  $t6, $zero, 0x8F
/* 3334 */ lw     $gp, 0x18($sp)
/* 3338 */ sw     $v0, 0x54($sp)
/* 333C */ sb     $t2, 0xAC($sp)
/* 3340 */ sw     $t3, 0x50($sp)
/* 3344 */ sw     $t4, 0x94($sp)
/* 3348 */ sw     $t5, 0x90($sp)
/* 334C */ b      .L362C
/* 3350 */ sh     $t6, 0x8E($sp)
.L3354:
/* 3354 */ lw     $t9, GOT_func_800155C4($gp)
/* 3358 */ addiu  $a0, $zero, -0x19
/* 335C */ addiu  $a1, $zero, 0x19
/* 3360 */ jalr   $t9
/* 3364 */ nop
/* 3368 */ mtc1   $v0, $f10
/* 336C */ lw     $gp, 0x18($sp)
/* 3370 */ addiu  $a0, $zero, 0x1
/* 3374 */ cvt.s.w $f16, $f10
/* 3378 */ lw     $t9, GOT_func_800155C4($gp)
/* 337C */ addiu  $a1, $zero, 0x5
/* 3380 */ jalr   $t9
/* 3384 */ swc1   $f16, 0x7C($sp)
/* 3388 */ mtc1   $v0, $f18
/* 338C */ lw     $gp, 0x18($sp)
/* 3390 */ addiu  $a0, $zero, -0x19
/* 3394 */ cvt.s.w $f4, $f18
/* 3398 */ lw     $t9, GOT_func_800155C4($gp)
/* 339C */ addiu  $a1, $zero, 0x19
/* 33A0 */ jalr   $t9
/* 33A4 */ swc1   $f4, 0x80($sp)
/* 33A8 */ mtc1   $v0, $f6
/* 33AC */ lw     $gp, 0x18($sp)
/* 33B0 */ addiu  $a0, $zero, -0x8
/* 33B4 */ cvt.s.w $f8, $f6
/* 33B8 */ lw     $t9, GOT_func_800155C4($gp)
/* 33BC */ addiu  $a1, $zero, 0x8
/* 33C0 */ jalr   $t9
/* 33C4 */ swc1   $f8, 0x84($sp)
/* 33C8 */ lw     $gp, 0x18($sp)
/* 33CC */ mtc1   $v0, $f10
/* 33D0 */ addiu  $a0, $zero, 0xA
/* 33D4 */ lw     $at, GOT_ro($gp)
/* 33D8 */ cvt.s.w $f16, $f10
/* 33DC */ lw     $t9, GOT_func_800155C4($gp)
/* 33E0 */ lwc1   $f18, %lo(ro_3C4)($at)
/* 33E4 */ addiu  $a1, $zero, 0x14
/* 33E8 */ mul.s  $f12, $f16, $f18
/* 33EC */ jalr   $t9
/* 33F0 */ swc1   $f12, 0x70($sp)
/* 33F4 */ lw     $gp, 0x18($sp)
/* 33F8 */ mtc1   $v0, $f4
/* 33FC */ addiu  $a0, $zero, -0x8
/* 3400 */ lw     $at, GOT_ro($gp)
/* 3404 */ cvt.s.w $f6, $f4
/* 3408 */ lw     $t9, GOT_func_800155C4($gp)
/* 340C */ lwc1   $f8, %lo(ro_3C8)($at)
/* 3410 */ addiu  $a1, $zero, 0x8
/* 3414 */ mul.s  $f10, $f6, $f8
/* 3418 */ jalr   $t9
/* 341C */ swc1   $f10, 0x74($sp)
/* 3420 */ lw     $gp, 0x18($sp)
/* 3424 */ mtc1   $v0, $f16
/* 3428 */ or     $a0, $zero, $zero
/* 342C */ lw     $at, GOT_ro($gp)
/* 3430 */ cvt.s.w $f18, $f16
/* 3434 */ lw     $t9, GOT_func_800155C4($gp)
/* 3438 */ lwc1   $f4, %lo(ro_3CC)($at)
/* 343C */ addiu  $a1, $zero, 0xA
/* 3440 */ mul.s  $f6, $f18, $f4
/* 3444 */ jalr   $t9
/* 3448 */ swc1   $f6, 0x78($sp)
/* 344C */ lw     $gp, 0x18($sp)
/* 3450 */ mtc1   $v0, $f8
/* 3454 */ addiu  $a0, $zero, 0x78
/* 3458 */ lw     $at, GOT_ro($gp)
/* 345C */ cvt.s.w $f10, $f8
/* 3460 */ lw     $t9, GOT_func_800155C4($gp)
/* 3464 */ lwc1   $f16, %lo(ro_3D0)($at)
/* 3468 */ lw     $at, GOT_ro($gp)
/* 346C */ addiu  $a1, $zero, 0x8C
/* 3470 */ mul.s  $f18, $f10, $f16
/* 3474 */ lwc1   $f4, %lo(ro_3D4)($at)
/* 3478 */ add.s  $f6, $f18, $f4
/* 347C */ jalr   $t9
/* 3480 */ swc1   $f6, 0x88($sp)
/* 3484 */ lui    $t0, 0x8100
/* 3488 */ addiu  $t7, $zero, 0xFF
/* 348C */ addiu  $t9, $zero, 0x385
/* 3490 */ lui    $t8, 0x20
/* 3494 */ ori    $t0, $t0, 0x120
/* 3498 */ addiu  $t1, $zero, 0x8F
/* 349C */ lw     $gp, 0x18($sp)
/* 34A0 */ sw     $v0, 0x54($sp)
/* 34A4 */ sb     $t7, 0xAC($sp)
/* 34A8 */ sw     $t9, 0x50($sp)
/* 34AC */ sw     $t8, 0x94($sp)
/* 34B0 */ sw     $t0, 0x90($sp)
/* 34B4 */ b      .L362C
/* 34B8 */ sh     $t1, 0x8E($sp)
.L34BC:
/* 34BC */ lw     $t9, GOT_func_800155C4($gp)
/* 34C0 */ addiu  $a0, $zero, 0x2
/* 34C4 */ addiu  $a1, $zero, 0x14
/* 34C8 */ jalr   $t9
/* 34CC */ nop
/* 34D0 */ lw     $gp, 0x18($sp)
/* 34D4 */ mtc1   $v0, $f8
/* 34D8 */ lui    $t4, 0x18
/* 34DC */ lw     $at, GOT_ro($gp)
/* 34E0 */ cvt.s.w $f10, $f8
/* 34E4 */ lw     $t9, GOT_func_800155C4($gp)
/* 34E8 */ lwc1   $f16, %lo(ro_3D8)($at)
/* 34EC */ lw     $at, GOT_ro($gp)
/* 34F0 */ addiu  $t2, $zero, 0x1E
/* 34F4 */ addiu  $t3, $zero, 0x9B
/* 34F8 */ mul.s  $f18, $f10, $f16
/* 34FC */ lwc1   $f4, %lo(ro_3DC)($at)
/* 3500 */ ori    $t4, $t4, 0x100
/* 3504 */ addiu  $t5, $zero, 0x5F
/* 3508 */ ori    $t6, $zero, 0xFFFF
/* 350C */ sw     $t2, 0x54($sp)
/* 3510 */ sb     $t3, 0xAC($sp)
/* 3514 */ swc1   $f18, 0x74($sp)
/* 3518 */ sw     $t4, 0x90($sp)
/* 351C */ sh     $t5, 0x8E($sp)
/* 3520 */ sh     $t6, 0xA4($sp)
/* 3524 */ or     $a0, $zero, $zero
/* 3528 */ ori    $a1, $zero, 0xC350
/* 352C */ jalr   $t9
/* 3530 */ swc1   $f4, 0x88($sp)
/* 3534 */ lhu    $t9, 0xA4($sp)
/* 3538 */ addiu  $a2, $v0, 0x3CAF
/* 353C */ andi   $t7, $a2, 0xFFFF
/* 3540 */ addiu  $t8, $zero, 0x20
/* 3544 */ lw     $gp, 0x18($sp)
/* 3548 */ sh     $zero, 0xA8($sp)
/* 354C */ sw     $t7, 0x9C($sp)
/* 3550 */ sw     $zero, 0xA0($sp)
/* 3554 */ sw     $t8, 0x94($sp)
/* 3558 */ sh     $t7, 0xA6($sp)
/* 355C */ b      .L362C
/* 3560 */ sw     $t9, 0x98($sp)
.L3564:
/* 3564 */ lw     $t9, GOT_func_800155C4($gp)
/* 3568 */ addiu  $a0, $zero, 0x1
/* 356C */ addiu  $a1, $zero, 0x5
/* 3570 */ jalr   $t9
/* 3574 */ nop
/* 3578 */ mtc1   $v0, $f6
/* 357C */ lw     $gp, 0x18($sp)
/* 3580 */ addiu  $a0, $zero, 0xA
/* 3584 */ cvt.s.w $f8, $f6
/* 3588 */ lw     $t9, GOT_func_800155C4($gp)
/* 358C */ addiu  $a1, $zero, 0x14
/* 3590 */ jalr   $t9
/* 3594 */ swc1   $f8, 0x80($sp)
/* 3598 */ lw     $gp, 0x18($sp)
/* 359C */ mtc1   $v0, $f10
/* 35A0 */ or     $a0, $zero, $zero
/* 35A4 */ lw     $at, GOT_ro($gp)
/* 35A8 */ cvt.s.w $f16, $f10
/* 35AC */ lw     $t9, GOT_func_800155C4($gp)
/* 35B0 */ lwc1   $f18, %lo(ro_3E0)($at)
/* 35B4 */ addiu  $a1, $zero, 0xA
/* 35B8 */ mul.s  $f4, $f16, $f18
/* 35BC */ jalr   $t9
/* 35C0 */ swc1   $f4, 0x74($sp)
/* 35C4 */ lw     $gp, 0x18($sp)
/* 35C8 */ mtc1   $v0, $f6
/* 35CC */ addiu  $a0, $zero, 0xE6
/* 35D0 */ lw     $at, GOT_ro($gp)
/* 35D4 */ cvt.s.w $f8, $f6
/* 35D8 */ lw     $t9, GOT_func_800155C4($gp)
/* 35DC */ lwc1   $f10, %lo(ro_3E4)($at)
/* 35E0 */ lw     $at, GOT_ro($gp)
/* 35E4 */ addiu  $a1, $zero, 0x118
/* 35E8 */ mul.s  $f16, $f8, $f10
/* 35EC */ lwc1   $f18, %lo(ro_3E8)($at)
/* 35F0 */ add.s  $f4, $f16, $f18
/* 35F4 */ jalr   $t9
/* 35F8 */ swc1   $f4, 0x88($sp)
/* 35FC */ lui    $t1, 0x8048
/* 3600 */ addiu  $t0, $zero, 0x9B
/* 3604 */ ori    $t1, $t1, 0x200
/* 3608 */ addiu  $t2, $zero, 0x47
/* 360C */ lw     $gp, 0x18($sp)
/* 3610 */ sw     $v0, 0x54($sp)
/* 3614 */ sb     $t0, 0xAC($sp)
/* 3618 */ sw     $t1, 0x90($sp)
/* 361C */ b      .L362C
/* 3620 */ sh     $t2, 0x8E($sp)
.L3624:
/* 3624 */ b      .L36F4
/* 3628 */ addiu  $v0, $zero, -0x1
.L362C:
/* 362C */ lw     $t3, 0x90($sp)
/* 3630 */ lw     $t4, 0xBC($sp)
/* 3634 */ or     $t5, $t3, $t4
/* 3638 */ andi   $v0, $t5, 0x1
/* 363C */ beqz   $v0, .L3658
/* 3640 */ sw     $t5, 0x90($sp)
/* 3644 */ andi   $t6, $t5, 0x2
/* 3648 */ beqz   $t6, .L3658
/* 364C */ xori   $t7, $t5, 0x2
/* 3650 */ sw     $t7, 0x90($sp)
/* 3654 */ andi   $v0, $t7, 0x1
.L3658:
/* 3658 */ beqz   $v0, .L36D0
/* 365C */ lw     $t9, 0x24($sp)
/* 3660 */ beqz   $t9, .L369C
/* 3664 */ lw     $t8, 0x4C($sp)
/* 3668 */ lwc1   $f6, 0x7C($sp)
/* 366C */ lwc1   $f8, 0x64($sp)
/* 3670 */ lwc1   $f16, 0x80($sp)
/* 3674 */ lwc1   $f18, 0x68($sp)
/* 3678 */ add.s  $f10, $f6, $f8
/* 367C */ lwc1   $f8, 0x6C($sp)
/* 3680 */ lwc1   $f6, 0x84($sp)
/* 3684 */ add.s  $f4, $f16, $f18
/* 3688 */ swc1   $f10, 0x7C($sp)
/* 368C */ add.s  $f10, $f6, $f8
/* 3690 */ swc1   $f4, 0x80($sp)
/* 3694 */ b      .L36D0
/* 3698 */ swc1   $f10, 0x84($sp)
.L369C:
/* 369C */ beqz   $t8, .L36D0
/* 36A0 */ lwc1   $f16, 0x7C($sp)
/* 36A4 */ lwc1   $f18, 0x18($t8)
/* 36A8 */ lwc1   $f6, 0x80($sp)
/* 36AC */ add.s  $f4, $f16, $f18
/* 36B0 */ lwc1   $f16, 0x84($sp)
/* 36B4 */ swc1   $f4, 0x7C($sp)
/* 36B8 */ lwc1   $f8, 0x1C($t8)
/* 36BC */ add.s  $f10, $f6, $f8
/* 36C0 */ swc1   $f10, 0x80($sp)
/* 36C4 */ lwc1   $f18, 0x20($t8)
/* 36C8 */ add.s  $f4, $f16, $f18
/* 36CC */ swc1   $f4, 0x84($sp)
.L36D0:
/* 36D0 */ lw     $t0, GOT_D_8008C9B4($gp)
/* 36D4 */ addiu  $a0, $sp, 0x4C
/* 36D8 */ addiu  $a1, $zero, -0x1
/* 36DC */ lw     $t0, 0x0($t0)
/* 36E0 */ lw     $t1, 0x0($t0)
/* 36E4 */ lw     $t9, 0x8($t1)  # D_8008C9B4[1]
/* 36E8 */ jalr   $t9
/* 36EC */ nop
/* 36F0 */ lw     $gp, 0x18($sp)
.L36F4:
/* 36F4 */ lw     $ra, 0x1C($sp)
/* 36F8 */ addiu  $sp, $sp, 0xB0
/* 36FC */ jr     $ra
/* 3700 */ nop
/* 3704 */ nop
/* 3708 */ nop
/* 370C */ nop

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
    .gpword .L1BFC
    .gpword .L1CE0
    .gpword .L1DC4
    .gpword .L1EA8
    .gpword .L1FE4
    .gpword .L2120
    .gpword .L1A2C
    .gpword .L1A88
    .gpword .L1AE4
    .gpword .L1B14
    .gpword .L1B70
    .gpword .L1BCC
    .gpword .L560
    .gpword .L19B8
    .gpword .L17DC
    .gpword .L18F8
    .gpword .L171C
    .gpword .L15C4
    .gpword .L150C
    .gpword .L1438
    .gpword .L1470
    .gpword .L14A0
    .gpword .L14D0
    .gpword .L1384
    .gpword .L12F0
    .gpword .L11AC
    .gpword .L1170
    .gpword .L1670
    .gpword .L494
    .gpword .L3DC
    .gpword .L3B4
    .gpword .L38C
jtbl_9C:
    .gpword .L31EC
    .gpword .L34BC
    .gpword .L3564
    .gpword .L3354
    .gpword .L3138
    .gpword .L2F6C
    .gpword .L2A9C
    .gpword .L2CFC
    .gpword .L2D38
    .gpword .L2D74
    .gpword .L2E94
    .gpword .L2978
    .gpword .L26D8
    .gpword .L2824
    .gpword .L2598
    .gpword .L24B8
    .gpword .L2290
    .gpword .L23A4
    .gpword .L225C
    .gpword .L1068
    .gpword .L1134
    .gpword .LFA0
    .gpword .LECC
    .gpword .LF04
    .gpword .LF34
    .gpword .LF64
    .gpword .LD90
    .gpword .LE6C
    .gpword .LBC0
    .gpword .LA50
    .gpword .L8E0
    .gpword .L870
    .gpword .L8A8
    .gpword .L5D0
    .gpword .L71C
    .gpword .L59C
ro_12C:
    .word 0x3C23D70A  # 0.01f
ro_130:
    .word 0x3C23D70A  # 0.01f
ro_134:
    .word 0x3D75C28F  # 0.06f
ro_138:
    .word 0x3D75C28F  # 0.06f
ro_13C:
    .word 0x3BA3D70A  # 0.005f
ro_140:
    .word 0x3B2137F4  # 0.00246f
ro_144:
    .word 0x3D4CCCCD  # 0.05f
ro_148:
    .word 0x3D4CCCCD  # 0.05f
ro_14C:
    .word 0x39B78034  # 0.00035f
ro_150:
    .word 0x3AD1B717  # 0.0016f
ro_154:
    .word 0x3AD1B717  # 0.0016f
ro_158:
    .word 0x3CD4FDF4  # 0.026f
ro_15C:
    .word 0x3C449BA6  # 0.012f
ro_160:
    .word 0x3C23D70A  # 0.01f
ro_164:
    .word 0x3B03126F  # 0.002f
ro_168:
    .word 0x3951B717  # 0.0002f
ro_16C:
    .word 0x3C9374BC  # 0.018f
ro_170:
    .word 0x3C23D70A  # 0.01f
ro_174:
    .word 0x3B03126F  # 0.002f
ro_178:
    .word 0x37A7C5AC  # 2e-05f
ro_17C:
    .word 0x3D75C28F  # 0.06f
ro_180:
    .word 0x3CA3D70A  # 0.02f
ro_184:
    .word 0x3A83126F  # 0.001f
ro_188:
    .word 0x3A83126F  # 0.001f
ro_18C:
    .word 0x3A83126F  # 0.001f
ro_190:
    .word 0x3B03126F  # 0.002f
ro_194:
    .word 0x3DCCCCCD  # 0.1f
ro_198:
    .word 0x3CA3D70A  # 0.02f
ro_19C:
    .word 0x3CA3D70A  # 0.02f
ro_1A0:
    .word 0x3BA3D70A  # 0.005f
ro_1A4:
    .word 0x3D23D70A  # 0.04f
ro_1A8:
    .word 0x3C449BA6  # 0.012f
ro_1AC:
    .word 0x3C75C28F  # 0.015f
ro_1B0:
    .word 0x3B03126F  # 0.002f
ro_1B4:
    .word 0x3DCCCCCD  # 0.1f
ro_1B8:
    .word 0x3DCCCCCD  # 0.1f
ro_1BC:
    .word 0x3D54FDF4  # 0.052f
ro_1C0:
    .word 0x3B8B19A4  # 0.004245f
ro_1C4:
    .word 0x3D2C0831  # 0.042f
ro_1C8:
    .word 0x3BE56042  # 0.007f
ro_1CC:
    .word 0x3AA3D70A  # 0.00125f
ro_1D0:
    .word 0x3BA3D70A  # 0.005f
ro_1D4:
    .word 0x3CA3D70A  # 0.02f
ro_1D8:
    .word 0x3BA3D70A  # 0.005f
ro_1DC:
    .word 0x3D072B02  # 0.033f
ro_1E0:
    .word 0x3C23D70A  # 0.01f
ro_1E4:
    .word 0x3C23D70A  # 0.01f
ro_1E8:
    .word 0x391D4952  # 0.00015f
ro_1EC:
    .word 0x3A1D4952  # 0.0006f
ro_1F0:
    .word 0x3A1D4952  # 0.0006f
ro_1F4:
    .word 0x3F0CCCCD  # 0.55f
ro_1F8:
    .word 0x3A3E0DED  # 0.000725f
ro_1FC:
    .word 0x3B449BA6  # 0.003f
ro_200:
    .word 0x3C75C28F  # 0.015f
ro_204:
    .word 0x3B449BA6  # 0.003f
ro_208:
    .word 0x3983126F  # 0.00025f
ro_20C:
    .word 0x3983126F  # 0.00025f
ro_210:
    .word 0x3BB43958  # 0.0055f
ro_214:
    .word 0x3BA3D70A  # 0.005f
ro_218:
    .word 0x3BA3D70A  # 0.005f
ro_21C:
    .word 0x3983126F  # 0.00025f
ro_220:
    .word 0x3AA3D70A  # 0.00125f
ro_224:
    .word 0x3BA3D70A  # 0.005f
ro_228:
    .word 0x3CA3D70A  # 0.02f
ro_22C:
    .word 0x3BA3D70A  # 0.005f
ro_230:
    .word 0x3A83126F  # 0.001f
ro_234:
    .word 0x3A83126F  # 0.001f
ro_238:
    .word 0x3B23D70A  # 0.0025f
ro_23C:
    .word 0xBB03126F  # -0.002f
ro_240:
    .word 0xBB03126F  # -0.002f
ro_244:
    .word 0x3AC49BA6  # 0.0015f
ro_248:
    .word 0xBB03126F  # -0.002f
ro_24C:
    .word 0xBB03126F  # -0.002f
ro_250:
    .word 0x3AC49BA6  # 0.0015f
ro_254:
    .word 0x3D072B02  # 0.033f
ro_258:
    .word 0xBB656042  # -0.0035f
ro_25C:
    .word 0xBB03126F  # -0.002f
ro_260:
    .word 0x3BA3D70A  # 0.005f
ro_264:
    .word 0x3D23D70A  # 0.04f
ro_268:
    .word 0xBB656042  # -0.0035f
ro_26C:
    .word 0xBBA3D70A  # -0.005f
ro_270:
    .word 0x3BA3D70A  # 0.005f
ro_274:
    .word 0x3AAA64C3  # 0.0013f
ro_278:
    .word 0x3B8CE704  # 0.0043f
ro_27C:
    .word 0x38CD8559  # 9.8e-05f
ro_280:
    .word 0x38CD8559  # 9.8e-05f
ro_284:
    .word 0x3CA2339C  # 0.0198f
ro_288:
    .word 0x38CD8559  # 9.8e-05f
ro_28C:
    .word 0x38CD8559  # 9.8e-05f
ro_290:
    .word 0x3CA2339C  # 0.0198f
ro_294:
    .word 0x3DA3D70A  # 0.08f
ro_298:
    .word 0x393CBE62  # 0.00018f
ro_29C:
    .word 0x3DA3D70A  # 0.08f
ro_2A0:
    .word 0x393CBE62  # 0.00018f
ro_2A4:
    .word 0x3DA3D70A  # 0.08f
ro_2A8:
    .word 0x393CBE62  # 0.00018f
ro_2AC:
    .word 0x393CBE62  # 0.00018f
ro_2B0:
    .word 0x3C23D70A  # 0.01f
ro_2B4:
    .word 0x3CA3D70A  # 0.02f
ro_2B8:
    .word 0x3C23D70A  # 0.01f
ro_2BC:
    .word 0x3A807358  # 0.00098f
ro_2C0:
    .word 0x3A83126F  # 0.001f
ro_2C4:
    .word 0x3CA3D70A  # 0.02f
ro_2C8:
    .word 0x3A83126F  # 0.001f
ro_2CC:
    .word 0x3A324207  # 0.00068f
ro_2D0:
    .word 0x3C23D70A  # 0.01f
ro_2D4:
    .word 0x3CA3D70A  # 0.02f
ro_2D8:
    .word 0x3C23D70A  # 0.01f
ro_2DC:
    .word 0x3CD4FDF4  # 0.026f
ro_2E0:
    .word 0x3A03126F  # 0.0005f
ro_2E4:
    .word 0x3BA3D70A  # 0.005f
ro_2E8:
    .word 0x3E99999A  # 0.3f
ro_2EC:
    .word 0x3D2C0831  # 0.042f
ro_2F0:
    .word 0x3B8B19A4  # 0.004245f
ro_2F4:
    .word 0x3DCCCCCD  # 0.1f
ro_2F8:
    .word 0x3DCCCCCD  # 0.1f
ro_2FC:
    .word 0x3CA3D70A  # 0.02f
ro_300:
    .word 0x3CA3D70A  # 0.02f
ro_304:
    .word 0x3CA3D70A  # 0.02f
ro_308:
    .word 0x39F66A55  # 0.00047f
ro_30C:
    .word 0x3C449BA6  # 0.012f
ro_310:
    .word 0x3C23D70A  # 0.01f
ro_314:
    .word 0x3B03126F  # 0.002f
ro_318:
    .word 0x3951B717  # 0.0002f
ro_31C:
    .word 0x3C9374BC  # 0.018f
ro_320:
    .word 0x3C23D70A  # 0.01f
ro_324:
    .word 0x3B03126F  # 0.002f
ro_328:
    .word 0x37A7C5AC  # 2e-05f
ro_32C:
    .word 0x3D75C28F  # 0.06f
ro_330:
    .word 0x3CBC6A7F  # 0.023f
ro_334:
    .word 0x3D75C28F  # 0.06f
ro_338:
    .word 0x3BB43958  # 0.0055f
ro_33C:
    .word 0x3DCCCCCD  # 0.1f
ro_340:
    .word 0x3DCCCCCD  # 0.1f
ro_344:
    .word 0x3DCCCCCD  # 0.1f
ro_348:
    .word 0x3B449BA6  # 0.003f
ro_34C:
    .word 0x3B449BA6  # 0.003f
ro_350:
    .word 0x3A66AFCD  # 0.00088f
ro_354:
    .word 0x3AB4E11E  # 0.00138f
ro_358:
    .word 0x3BDED289  # 0.0068f
ro_35C:
    .word 0x3C75C28F  # 0.015f
ro_360:
    .word 0x3C23D70A  # 0.01f
ro_364:
    .word 0x3C23D70A  # 0.01f
ro_368:
    .word 0x3C75C28F  # 0.015f
ro_36C:
    .word 0x3C23D70A  # 0.01f
ro_370:
    .word 0x3B79096C  # 0.0038f
ro_374:
    .word 0x3E19999A  # 0.15f
ro_378:
    .word 0x3C23D70A  # 0.01f
ro_37C:
    .word 0x3CA3D70A  # 0.02f
ro_380:
    .word 0x3E19999A  # 0.15f
ro_384:
    .word 0x3C23D70A  # 0.01f
ro_388:
    .word 0x3B79096C  # 0.0038f
ro_38C:
    .word 0x3B449BA6  # 0.003f
ro_390:
    .word 0x40133333  # 2.3f
ro_394:
    .word 0x3A83126F  # 0.001f
ro_398:
    .word 0x3C75C28F  # 0.015f
ro_39C:
    .word 0x3DCCCCCD  # 0.1f
ro_3A0:
    .word 0x387BA882  # 6e-05f
ro_3A4:
    .word 0x3B9D4952  # 0.0048f
ro_3A8:
    .word 0x3D4CCCCD  # 0.05f
ro_3AC:
    .word 0x3B23D70A  # 0.0025f
ro_3B0:
    .word 0x3C23D70A  # 0.01f
ro_3B4:
    .word 0x3DCCCCCD  # 0.1f
ro_3B8:
    .word 0x3C23D70A  # 0.01f
ro_3BC:
    .word 0x3951B717  # 0.0002f
ro_3C0:
    .word 0x3B3DB1A7  # 0.0028945f
ro_3C4:
    .word 0x3C23D70A  # 0.01f
ro_3C8:
    .word 0x3DCCCCCD  # 0.1f
ro_3CC:
    .word 0x3C23D70A  # 0.01f
ro_3D0:
    .word 0x3951B717  # 0.0002f
ro_3D4:
    .word 0x3B3DB1A7  # 0.0028945f
ro_3D8:
    .word 0x3B03126F  # 0.002f
ro_3DC:
    .word 0x3C0A5CE6  # 0.008445f
ro_3E0:
    .word 0x3CA3D70A  # 0.02f
ro_3E4:
    .word 0x3951B717  # 0.0002f
ro_3E8:
    .word 0x39DE8F6D  # 0.0004245f
    .word 0x00000000

dll_data
data_0:
    .word 0x000000DF
    .word 0x000001FC
    .word 0x00000200
data_C:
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
