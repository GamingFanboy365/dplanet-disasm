# DLL 58 (id 0x3A): lightramp (blends four light ramps between colours)
# text 0x1500, rodata 0x0, data 0x20, bss 0xC0
.include "dll.inc"

dll_header 5, 1, 1
dll_ctor   lightramp_ctor
dll_dtor   lightramp_dtor
dll_export lightrampInit  # 0
dll_export lightrampStart  # 1
dll_export lightrampUpdate  # 2
dll_export lightrampEmptyExport3  # 3
dll_export lightrampEmptyExport4  # 4
dll_header_end

dll_got
got_import lightMakeRamp2, 0x10
got_import gDLL_gameplay, 0x14
dll_gp_relocs
    .word lightrampInit
    .word lightrampStart
    .word lightrampUpdate
dll_data_relocs
dll_got_end

dll_text

glabel lightramp_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel lightramp_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# Sets the start colours of four light ramps and makes them.
# export 0
glabel lightrampInit
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x30
/* 0028 */ sw     $s0, 0x24($sp)
/* 002C */ lw     $s0, GOT_bss($gp)
/* 0030 */ lw     $t0, GOT_data($gp)
/* 0034 */ lw     $t1, GOT_data($gp)
/* 0038 */ sw     $ra, 0x2C($sp)
/* 003C */ sw     $gp, 0x28($sp)
/* 0040 */ addiu  $v0, $zero, 0x64
/* 0044 */ addiu  $v1, $zero, 0xDC
/* 0048 */ addiu  $t2, $zero, 0xFA
/* 004C */ addiu  $s0, $s0, %lo(bss_0)
/* 0050 */ addiu  $t0, $t0, %lo(data_0)
/* 0054 */ addiu  $t1, $t1, %lo(data_10)
/* 0058 */ sw     $zero, 0x0($t0)
/* 005C */ sw     $zero, 0x4($t0)
/* 0060 */ sw     $zero, 0x8($t0)
/* 0064 */ sw     $zero, 0xC($t0)
/* 0068 */ sw     $zero, 0x0($t1)
/* 006C */ sw     $zero, 0x4($t1)
/* 0070 */ sw     $zero, 0x8($t1)
/* 0074 */ sw     $zero, 0xC($t1)
/* 0078 */ sb     $v0, 0x10($s0)
/* 007C */ sb     $v0, 0x11($s0)
/* 0080 */ sb     $v0, 0x12($s0)
/* 0084 */ sb     $zero, 0x13($s0)
/* 0088 */ sb     $zero, 0x14($s0)
/* 008C */ sb     $zero, 0x15($s0)
/* 0090 */ sb     $v0, 0x28($s0)
/* 0094 */ sb     $v0, 0x29($s0)
/* 0098 */ sb     $v0, 0x2A($s0)
/* 009C */ sb     $v1, 0x2B($s0)
/* 00A0 */ sb     $v1, 0x2C($s0)
/* 00A4 */ sb     $t2, 0x2D($s0)
/* 00A8 */ sb     $zero, 0x40($s0)
/* 00AC */ sb     $zero, 0x41($s0)
/* 00B0 */ sb     $zero, 0x42($s0)
/* 00B4 */ sb     $zero, 0x43($s0)
/* 00B8 */ sb     $zero, 0x44($s0)
/* 00BC */ sb     $zero, 0x45($s0)
/* 00C0 */ sb     $v0, 0x58($s0)
/* 00C4 */ sb     $v0, 0x59($s0)
/* 00C8 */ sb     $v0, 0x5A($s0)
/* 00CC */ sb     $t2, 0x5B($s0)
/* 00D0 */ sb     $v1, 0x5C($s0)
/* 00D4 */ sb     $v1, 0x5D($s0)
/* 00D8 */ sb     $zero, 0x70($s0)
/* 00DC */ sb     $zero, 0x71($s0)
/* 00E0 */ sb     $zero, 0x72($s0)
/* 00E4 */ sb     $zero, 0x73($s0)
/* 00E8 */ sb     $zero, 0x74($s0)
/* 00EC */ sb     $zero, 0x75($s0)
/* 00F0 */ sb     $v0, 0x88($s0)
/* 00F4 */ sb     $v0, 0x89($s0)
/* 00F8 */ sb     $v0, 0x8A($s0)
/* 00FC */ sb     $t2, 0x8B($s0)
/* 0100 */ sb     $v1, 0x8C($s0)
/* 0104 */ sb     $v1, 0x8D($s0)
/* 0108 */ sb     $zero, 0xA0($s0)
/* 010C */ sb     $zero, 0xA1($s0)
/* 0110 */ sb     $zero, 0xA2($s0)
/* 0114 */ sb     $zero, 0xA3($s0)
/* 0118 */ sb     $zero, 0xA4($s0)
/* 011C */ sb     $zero, 0xA5($s0)
/* 0120 */ sb     $v0, 0xB8($s0)
/* 0124 */ sb     $v0, 0xB9($s0)
/* 0128 */ sb     $v0, 0xBA($s0)
/* 012C */ sb     $t2, 0xBB($s0)
/* 0130 */ sb     $v1, 0xBC($s0)
/* 0134 */ sb     $v1, 0xBD($s0)
/* 0138 */ lw     $t9, GOT_lightMakeRamp2($gp)
/* 013C */ andi   $t6, $v1, 0xFF
/* 0140 */ andi   $t7, $t2, 0xFF
/* 0144 */ addiu  $t8, $zero, 0xE
/* 0148 */ sw     $t8, 0x18($sp)
/* 014C */ sw     $t7, 0x14($sp)
/* 0150 */ sw     $t6, 0x10($sp)
/* 0154 */ andi   $a0, $v0, 0xFF
/* 0158 */ andi   $a1, $v0, 0xFF
/* 015C */ andi   $a2, $v0, 0xFF
/* 0160 */ andi   $a3, $v1, 0xFF
/* 0164 */ jalr   $t9
/* 0168 */ sw     $zero, 0x1C($sp)
/* 016C */ lbu    $t9, 0x5C($s0)
/* 0170 */ lw     $gp, 0x28($sp)
/* 0174 */ lbu    $t3, 0x5D($s0)
/* 0178 */ sw     $t9, 0x10($sp)
/* 017C */ lw     $t9, GOT_lightMakeRamp2($gp)
/* 0180 */ addiu  $t4, $zero, 0xD
/* 0184 */ sw     $t4, 0x18($sp)
/* 0188 */ lbu    $a0, 0x58($s0)
/* 018C */ lbu    $a1, 0x59($s0)
/* 0190 */ lbu    $a2, 0x5A($s0)
/* 0194 */ lbu    $a3, 0x5B($s0)
/* 0198 */ sw     $zero, 0x1C($sp)
/* 019C */ jalr   $t9
/* 01A0 */ sw     $t3, 0x14($sp)
/* 01A4 */ lw     $gp, 0x28($sp)
/* 01A8 */ lbu    $t5, 0x8C($s0)
/* 01AC */ lbu    $t6, 0x8D($s0)
/* 01B0 */ lw     $t9, GOT_lightMakeRamp2($gp)
/* 01B4 */ addiu  $t7, $zero, 0xC
/* 01B8 */ sw     $t7, 0x18($sp)
/* 01BC */ lbu    $a0, 0x88($s0)
/* 01C0 */ lbu    $a1, 0x89($s0)
/* 01C4 */ lbu    $a2, 0x8A($s0)
/* 01C8 */ lbu    $a3, 0x8B($s0)
/* 01CC */ sw     $zero, 0x1C($sp)
/* 01D0 */ sw     $t5, 0x10($sp)
/* 01D4 */ jalr   $t9
/* 01D8 */ sw     $t6, 0x14($sp)
/* 01DC */ lbu    $t9, 0xBD($s0)
/* 01E0 */ lw     $gp, 0x28($sp)
/* 01E4 */ lbu    $t8, 0xBC($s0)
/* 01E8 */ sw     $t9, 0x14($sp)
/* 01EC */ lw     $t9, GOT_lightMakeRamp2($gp)
/* 01F0 */ addiu  $t3, $zero, 0xB
/* 01F4 */ sw     $t3, 0x18($sp)
/* 01F8 */ lbu    $a0, 0xB8($s0)
/* 01FC */ lbu    $a1, 0xB9($s0)
/* 0200 */ lbu    $a2, 0xBA($s0)
/* 0204 */ lbu    $a3, 0xBB($s0)
/* 0208 */ sw     $zero, 0x1C($sp)
/* 020C */ jalr   $t9
/* 0210 */ sw     $t8, 0x10($sp)
/* 0214 */ lw     $gp, 0x28($sp)
/* 0218 */ addiu  $t4, $zero, 0xF0
/* 021C */ addiu  $t5, $zero, 0xFF
/* 0220 */ lw     $t9, GOT_lightMakeRamp2($gp)
/* 0224 */ addiu  $t6, $zero, 0xA
/* 0228 */ sw     $t6, 0x18($sp)
/* 022C */ sw     $t5, 0x14($sp)
/* 0230 */ sw     $t4, 0x10($sp)
/* 0234 */ or     $a0, $zero, $zero
/* 0238 */ or     $a1, $zero, $zero
/* 023C */ addiu  $a2, $zero, 0x32
/* 0240 */ addiu  $a3, $zero, 0xF0
/* 0244 */ jalr   $t9
/* 0248 */ sw     $zero, 0x1C($sp)
/* 024C */ lw     $gp, 0x28($sp)
/* 0250 */ lw     $ra, 0x2C($sp)
/* 0254 */ lw     $s0, 0x24($sp)
/* 0258 */ addiu  $sp, $sp, 0x30
/* 025C */ jr     $ra
/* 0260 */ nop

# Starts to blend a ramp to the two colours of an effect record.
# export 1
glabel lightrampStart
/* 0264 */ lui    $gp, 0x0
/* 0268 */ ori    $gp, $gp, 0x0
/* 026C */ nop
/* 0270 */ addiu  $sp, $sp, -0x20
/* 0274 */ sw     $ra, 0x1C($sp)
/* 0278 */ sw     $gp, 0x18($sp)
/* 027C */ lw     $t6, GOT_gDLL_gameplay($gp)
/* 0280 */ sw     $a0, 0x20($sp)
/* 0284 */ lw     $t6, 0x0($t6)
/* 0288 */ lw     $t7, 0x0($t6)
/* 028C */ lw     $t9, 0x98($t7)  # gDLL_gameplay[37]
/* 0290 */ jalr   $t9
/* 0294 */ nop
/* 0298 */ lw     $a0, 0x20($sp)
/* 029C */ addiu  $t2, $zero, 0x18
/* 02A0 */ lw     $gp, 0x18($sp)
/* 02A4 */ lhu    $a3, 0x10($a0)
/* 02A8 */ lui    $at, 0x3F80
/* 02AC */ lw     $t1, GOT_bss($gp)
/* 02B0 */ sll    $t8, $a3, 1
/* 02B4 */ multu  $t8, $t2
/* 02B8 */ addiu  $t1, $t1, %lo(bss_0)
/* 02BC */ mtc1   $at, $f2
/* 02C0 */ or     $a3, $t8, $zero
/* 02C4 */ mflo   $t4
/* 02C8 */ addu   $v1, $t1, $t4
/* 02CC */ lwc1   $f0, 0x8($v1)
/* 02D0 */ c.eq.s $f2, $f0
/* 02D4 */ nop
/* 02D8 */ bc1tl  .L780
/* 02DC */ addiu  $a1, $a3, 0x1
/* 02E0 */ lbu    $a1, 0x10($v1)
/* 02E4 */ lbu    $t5, 0x28($v1)
/* 02E8 */ mtc1   $a1, $f10
/* 02EC */ subu   $t6, $t5, $a1
/* 02F0 */ mtc1   $t6, $f4
/* 02F4 */ cvt.s.w $f16, $f10
/* 02F8 */ cvt.s.w $f6, $f4
/* 02FC */ mul.s  $f8, $f6, $f0
/* 0300 */ bgez   $a1, .L314
/* 0304 */ lui    $at, 0x4F80
/* 0308 */ mtc1   $at, $f18
/* 030C */ nop
/* 0310 */ add.s  $f16, $f16, $f18
.L314:
/* 0314 */ add.s  $f4, $f8, $f16
/* 0318 */ addiu  $t9, $zero, 0x1
/* 031C */ cfc1   $t7, $31
/* 0320 */ ctc1   $t9, $31
/* 0324 */ nop
/* 0328 */ cvt.w.s $f6, $f4
/* 032C */ cfc1   $t9, $31
/* 0330 */ nop
/* 0334 */ andi   $t9, $t9, 0x78
/* 0338 */ beqz   $t9, .L384
/* 033C */ lui    $at, 0x4F00
/* 0340 */ mtc1   $at, $f6
/* 0344 */ addiu  $t9, $zero, 0x1
/* 0348 */ sub.s  $f6, $f4, $f6
/* 034C */ ctc1   $t9, $31
/* 0350 */ nop
/* 0354 */ cvt.w.s $f6, $f6
/* 0358 */ cfc1   $t9, $31
/* 035C */ nop
/* 0360 */ andi   $t9, $t9, 0x78
/* 0364 */ bnez   $t9, .L37C
/* 0368 */ nop
/* 036C */ mfc1   $t9, $f6
/* 0370 */ lui    $at, 0x8000
/* 0374 */ b      .L394
/* 0378 */ or     $t9, $t9, $at
.L37C:
/* 037C */ b      .L394
/* 0380 */ addiu  $t9, $zero, -0x1
.L384:
/* 0384 */ mfc1   $t9, $f6
/* 0388 */ nop
/* 038C */ bltz   $t9, .L37C
/* 0390 */ nop
.L394:
/* 0394 */ lbu    $a2, 0x11($v1)
/* 0398 */ lbu    $t8, 0x29($v1)
/* 039C */ ctc1   $t7, $31
/* 03A0 */ mtc1   $a2, $f16
/* 03A4 */ subu   $t4, $t8, $a2
/* 03A8 */ mtc1   $t4, $f10
/* 03AC */ sb     $t9, 0x10($v1)
/* 03B0 */ addiu  $t6, $zero, 0x1
/* 03B4 */ cvt.s.w $f18, $f10
/* 03B8 */ lui    $at, 0x4F80
/* 03BC */ cvt.s.w $f4, $f16
/* 03C0 */ mul.s  $f8, $f18, $f0
/* 03C4 */ bgezl  $a2, .L3DC
/* 03C8 */ add.s  $f10, $f8, $f4
/* 03CC */ mtc1   $at, $f6
/* 03D0 */ nop
/* 03D4 */ add.s  $f4, $f4, $f6
/* 03D8 */ add.s  $f10, $f8, $f4
.L3DC:
/* 03DC */ lui    $at, 0x4F00
/* 03E0 */ cfc1   $t5, $31
/* 03E4 */ ctc1   $t6, $31
/* 03E8 */ nop
/* 03EC */ cvt.w.s $f18, $f10
/* 03F0 */ cfc1   $t6, $31
/* 03F4 */ nop
/* 03F8 */ andi   $t6, $t6, 0x78
/* 03FC */ beql   $t6, $zero, .L44C
/* 0400 */ mfc1   $t6, $f18
/* 0404 */ mtc1   $at, $f18
/* 0408 */ addiu  $t6, $zero, 0x1
/* 040C */ sub.s  $f18, $f10, $f18
/* 0410 */ ctc1   $t6, $31
/* 0414 */ nop
/* 0418 */ cvt.w.s $f18, $f18
/* 041C */ cfc1   $t6, $31
/* 0420 */ nop
/* 0424 */ andi   $t6, $t6, 0x78
/* 0428 */ bnez   $t6, .L440
/* 042C */ nop
/* 0430 */ mfc1   $t6, $f18
/* 0434 */ lui    $at, 0x8000
/* 0438 */ b      .L458
/* 043C */ or     $t6, $t6, $at
.L440:
/* 0440 */ b      .L458
/* 0444 */ addiu  $t6, $zero, -0x1
/* 0448 */ mfc1   $t6, $f18
.L44C:
/* 044C */ nop
/* 0450 */ bltz   $t6, .L440
/* 0454 */ nop
.L458:
/* 0458 */ lbu    $a3, 0x12($v1)
/* 045C */ lbu    $t7, 0x2A($v1)
/* 0460 */ ctc1   $t5, $31
/* 0464 */ mtc1   $a3, $f4
/* 0468 */ subu   $t9, $t7, $a3
/* 046C */ mtc1   $t9, $f16
/* 0470 */ sb     $t6, 0x11($v1)
/* 0474 */ addiu  $t4, $zero, 0x1
/* 0478 */ cvt.s.w $f6, $f16
/* 047C */ lui    $at, 0x4F80
/* 0480 */ cvt.s.w $f10, $f4
/* 0484 */ mul.s  $f8, $f6, $f0
/* 0488 */ bgezl  $a3, .L4A0
/* 048C */ add.s  $f16, $f8, $f10
/* 0490 */ mtc1   $at, $f18
/* 0494 */ nop
/* 0498 */ add.s  $f10, $f10, $f18
/* 049C */ add.s  $f16, $f8, $f10
.L4A0:
/* 04A0 */ lui    $at, 0x4F00
/* 04A4 */ cfc1   $t8, $31
/* 04A8 */ ctc1   $t4, $31
/* 04AC */ nop
/* 04B0 */ cvt.w.s $f6, $f16
/* 04B4 */ cfc1   $t4, $31
/* 04B8 */ nop
/* 04BC */ andi   $t4, $t4, 0x78
/* 04C0 */ beql   $t4, $zero, .L510
/* 04C4 */ mfc1   $t4, $f6
/* 04C8 */ mtc1   $at, $f6
/* 04CC */ addiu  $t4, $zero, 0x1
/* 04D0 */ sub.s  $f6, $f16, $f6
/* 04D4 */ ctc1   $t4, $31
/* 04D8 */ nop
/* 04DC */ cvt.w.s $f6, $f6
/* 04E0 */ cfc1   $t4, $31
/* 04E4 */ nop
/* 04E8 */ andi   $t4, $t4, 0x78
/* 04EC */ bnez   $t4, .L504
/* 04F0 */ nop
/* 04F4 */ mfc1   $t4, $f6
/* 04F8 */ lui    $at, 0x8000
/* 04FC */ b      .L51C
/* 0500 */ or     $t4, $t4, $at
.L504:
/* 0504 */ b      .L51C
/* 0508 */ addiu  $t4, $zero, -0x1
/* 050C */ mfc1   $t4, $f6
.L510:
/* 0510 */ nop
/* 0514 */ bltz   $t4, .L504
/* 0518 */ nop
.L51C:
/* 051C */ lbu    $t0, 0x13($v1)
/* 0520 */ lbu    $t5, 0x2B($v1)
/* 0524 */ ctc1   $t8, $31
/* 0528 */ mtc1   $t0, $f10
/* 052C */ subu   $t6, $t5, $t0
/* 0530 */ mtc1   $t6, $f4
/* 0534 */ sb     $t4, 0x12($v1)
/* 0538 */ addiu  $t9, $zero, 0x1
/* 053C */ cvt.s.w $f18, $f4
/* 0540 */ lui    $at, 0x4F80
/* 0544 */ cvt.s.w $f16, $f10
/* 0548 */ mul.s  $f8, $f18, $f0
/* 054C */ bgezl  $t0, .L564
/* 0550 */ add.s  $f4, $f8, $f16
/* 0554 */ mtc1   $at, $f6
/* 0558 */ nop
/* 055C */ add.s  $f16, $f16, $f6
/* 0560 */ add.s  $f4, $f8, $f16
.L564:
/* 0564 */ lui    $at, 0x4F00
/* 0568 */ cfc1   $t7, $31
/* 056C */ ctc1   $t9, $31
/* 0570 */ nop
/* 0574 */ cvt.w.s $f18, $f4
/* 0578 */ cfc1   $t9, $31
/* 057C */ nop
/* 0580 */ andi   $t9, $t9, 0x78
/* 0584 */ beql   $t9, $zero, .L5D4
/* 0588 */ mfc1   $t9, $f18
/* 058C */ mtc1   $at, $f18
/* 0590 */ addiu  $t9, $zero, 0x1
/* 0594 */ sub.s  $f18, $f4, $f18
/* 0598 */ ctc1   $t9, $31
/* 059C */ nop
/* 05A0 */ cvt.w.s $f18, $f18
/* 05A4 */ cfc1   $t9, $31
/* 05A8 */ nop
/* 05AC */ andi   $t9, $t9, 0x78
/* 05B0 */ bnez   $t9, .L5C8
/* 05B4 */ nop
/* 05B8 */ mfc1   $t9, $f18
/* 05BC */ lui    $at, 0x8000
/* 05C0 */ b      .L5E0
/* 05C4 */ or     $t9, $t9, $at
.L5C8:
/* 05C8 */ b      .L5E0
/* 05CC */ addiu  $t9, $zero, -0x1
/* 05D0 */ mfc1   $t9, $f18
.L5D4:
/* 05D4 */ nop
/* 05D8 */ bltz   $t9, .L5C8
/* 05DC */ nop
.L5E0:
/* 05E0 */ lbu    $a1, 0x14($v1)
/* 05E4 */ lbu    $t8, 0x2C($v1)
/* 05E8 */ ctc1   $t7, $31
/* 05EC */ mtc1   $a1, $f16
/* 05F0 */ subu   $t4, $t8, $a1
/* 05F4 */ mtc1   $t4, $f10
/* 05F8 */ sb     $t9, 0x13($v1)
/* 05FC */ addiu  $t6, $zero, 0x1
/* 0600 */ cvt.s.w $f6, $f10
/* 0604 */ lui    $at, 0x4F80
/* 0608 */ cvt.s.w $f4, $f16
/* 060C */ mul.s  $f8, $f6, $f0
/* 0610 */ bgezl  $a1, .L628
/* 0614 */ add.s  $f10, $f8, $f4
/* 0618 */ mtc1   $at, $f18
/* 061C */ nop
/* 0620 */ add.s  $f4, $f4, $f18
/* 0624 */ add.s  $f10, $f8, $f4
.L628:
/* 0628 */ lui    $at, 0x4F00
/* 062C */ cfc1   $t5, $31
/* 0630 */ ctc1   $t6, $31
/* 0634 */ nop
/* 0638 */ cvt.w.s $f6, $f10
/* 063C */ cfc1   $t6, $31
/* 0640 */ nop
/* 0644 */ andi   $t6, $t6, 0x78
/* 0648 */ beql   $t6, $zero, .L698
/* 064C */ mfc1   $t6, $f6
/* 0650 */ mtc1   $at, $f6
/* 0654 */ addiu  $t6, $zero, 0x1
/* 0658 */ sub.s  $f6, $f10, $f6
/* 065C */ ctc1   $t6, $31
/* 0660 */ nop
/* 0664 */ cvt.w.s $f6, $f6
/* 0668 */ cfc1   $t6, $31
/* 066C */ nop
/* 0670 */ andi   $t6, $t6, 0x78
/* 0674 */ bnez   $t6, .L68C
/* 0678 */ nop
/* 067C */ mfc1   $t6, $f6
/* 0680 */ lui    $at, 0x8000
/* 0684 */ b      .L6A4
/* 0688 */ or     $t6, $t6, $at
.L68C:
/* 068C */ b      .L6A4
/* 0690 */ addiu  $t6, $zero, -0x1
/* 0694 */ mfc1   $t6, $f6
.L698:
/* 0698 */ nop
/* 069C */ bltz   $t6, .L68C
/* 06A0 */ nop
.L6A4:
/* 06A4 */ lbu    $a2, 0x15($v1)
/* 06A8 */ lbu    $t7, 0x2D($v1)
/* 06AC */ ctc1   $t5, $31
/* 06B0 */ mtc1   $a2, $f4
/* 06B4 */ subu   $t9, $t7, $a2
/* 06B8 */ mtc1   $t9, $f16
/* 06BC */ sb     $t6, 0x14($v1)
/* 06C0 */ addiu  $t4, $zero, 0x1
/* 06C4 */ cvt.s.w $f18, $f16
/* 06C8 */ lui    $at, 0x4F80
/* 06CC */ cvt.s.w $f10, $f4
/* 06D0 */ mul.s  $f8, $f18, $f0
/* 06D4 */ bgezl  $a2, .L6EC
/* 06D8 */ add.s  $f16, $f8, $f10
/* 06DC */ mtc1   $at, $f6
/* 06E0 */ nop
/* 06E4 */ add.s  $f10, $f10, $f6
/* 06E8 */ add.s  $f16, $f8, $f10
.L6EC:
/* 06EC */ lui    $at, 0x4F00
/* 06F0 */ cfc1   $t8, $31
/* 06F4 */ ctc1   $t4, $31
/* 06F8 */ nop
/* 06FC */ cvt.w.s $f18, $f16
/* 0700 */ cfc1   $t4, $31
/* 0704 */ nop
/* 0708 */ andi   $t4, $t4, 0x78
/* 070C */ beql   $t4, $zero, .L75C
/* 0710 */ mfc1   $t4, $f18
/* 0714 */ mtc1   $at, $f18
/* 0718 */ addiu  $t4, $zero, 0x1
/* 071C */ sub.s  $f18, $f16, $f18
/* 0720 */ ctc1   $t4, $31
/* 0724 */ nop
/* 0728 */ cvt.w.s $f18, $f18
/* 072C */ cfc1   $t4, $31
/* 0730 */ nop
/* 0734 */ andi   $t4, $t4, 0x78
/* 0738 */ bnez   $t4, .L750
/* 073C */ nop
/* 0740 */ mfc1   $t4, $f18
/* 0744 */ lui    $at, 0x8000
/* 0748 */ b      .L768
/* 074C */ or     $t4, $t4, $at
.L750:
/* 0750 */ b      .L768
/* 0754 */ addiu  $t4, $zero, -0x1
/* 0758 */ mfc1   $t4, $f18
.L75C:
/* 075C */ nop
/* 0760 */ bltz   $t4, .L750
/* 0764 */ nop
.L768:
/* 0768 */ sb     $t4, 0x15($v1)
/* 076C */ lhu    $a3, 0x10($a0)
/* 0770 */ ctc1   $t8, $31
/* 0774 */ sll    $t5, $a3, 1
/* 0778 */ or     $a3, $t5, $zero
/* 077C */ addiu  $a1, $a3, 0x1
.L780:
/* 0780 */ multu  $a1, $t2
/* 0784 */ lbu    $t7, 0x15($a0)
/* 0788 */ lw     $t3, GOT_data($gp)
/* 078C */ addiu  $t3, $t3, %lo(data_0)
/* 0790 */ mflo   $t6
/* 0794 */ addu   $v1, $t1, $t6
/* 0798 */ sb     $t7, 0x10($v1)
/* 079C */ lbu    $t9, 0x16($a0)
/* 07A0 */ sb     $t9, 0x11($v1)
/* 07A4 */ lbu    $t8, 0x17($a0)
/* 07A8 */ sb     $t8, 0x12($v1)
/* 07AC */ lbu    $t4, 0x18($a0)
/* 07B0 */ sb     $t4, 0x13($v1)
/* 07B4 */ lbu    $t5, 0x19($a0)
/* 07B8 */ sb     $t5, 0x14($v1)
/* 07BC */ lbu    $t6, 0x1A($a0)
/* 07C0 */ sb     $t6, 0x15($v1)
/* 07C4 */ lhu    $t9, 0x10($a0)
/* 07C8 */ lhu    $t7, 0x0($a0)
/* 07CC */ sll    $t8, $t9, 2
/* 07D0 */ addu   $t4, $t3, $t8
/* 07D4 */ sw     $t7, 0x0($t4)
/* 07D8 */ lhu    $a2, 0x10($a0)
/* 07DC */ addiu  $t9, $zero, 0x1
/* 07E0 */ sll    $t5, $a2, 2
/* 07E4 */ addu   $t0, $t3, $t5
/* 07E8 */ lw     $t6, 0x0($t0)
/* 07EC */ or     $a2, $t5, $zero
/* 07F0 */ bgtzl  $t6, .L80C
/* 07F4 */ lbu    $t7, 0x14($a0)
/* 07F8 */ sw     $t9, 0x0($t0)
/* 07FC */ lhu    $a2, 0x10($a0)
/* 0800 */ sll    $t8, $a2, 2
/* 0804 */ or     $a2, $t8, $zero
/* 0808 */ lbu    $t7, 0x14($a0)
.L80C:
/* 080C */ andi   $t4, $t7, 0x1
/* 0810 */ beqz   $t4, .L830
/* 0814 */ nop
/* 0818 */ lw     $t6, GOT_data($gp)
/* 081C */ addiu  $t5, $zero, 0x1
/* 0820 */ addiu  $t6, $t6, %lo(data_10)
/* 0824 */ addu   $t9, $a2, $t6
/* 0828 */ b      .L840
/* 082C */ sw     $t5, 0x0($t9)
.L830:
/* 0830 */ lw     $t8, GOT_data($gp)
/* 0834 */ addiu  $t8, $t8, %lo(data_10)
/* 0838 */ addu   $t7, $a2, $t8
/* 083C */ sw     $zero, 0x0($t7)
.L840:
/* 0840 */ lhu    $a1, 0x10($a0)
/* 0844 */ mtc1   $zero, $f4
/* 0848 */ sll    $t4, $a1, 1
/* 084C */ multu  $t4, $t2
/* 0850 */ mflo   $t6
/* 0854 */ addu   $v1, $t1, $t6
/* 0858 */ swc1   $f4, 0x8($v1)
/* 085C */ lhu    $t5, 0x10($a0)
/* 0860 */ sll    $t9, $t5, 2
/* 0864 */ addu   $t8, $t3, $t9
/* 0868 */ lw     $t7, 0x0($t8)
/* 086C */ mtc1   $t7, $f6
/* 0870 */ nop
/* 0874 */ cvt.s.w $f8, $f6
/* 0878 */ div.s  $f10, $f2, $f8
/* 087C */ swc1   $f10, 0xC($v1)
/* 0880 */ lhu    $t5, 0x10($a0)
/* 0884 */ lh     $t4, 0xE($a0)
/* 0888 */ sll    $t9, $t5, 1
/* 088C */ addu   $t8, $v0, $t9
/* 0890 */ addiu  $t6, $t4, -0x1
/* 0894 */ sh     $t6, 0x0($t8)
/* 0898 */ lw     $ra, 0x1C($sp)
/* 089C */ jr     $ra
/* 08A0 */ addiu  $sp, $sp, 0x20

# Per frame: blends the four ramps and makes them again.
# export 2
glabel lightrampUpdate
/* 08A4 */ lui    $gp, 0x0
/* 08A8 */ ori    $gp, $gp, 0x0
/* 08AC */ nop
/* 08B0 */ addiu  $sp, $sp, -0x60
/* 08B4 */ sw     $ra, 0x54($sp)
/* 08B8 */ sw     $fp, 0x50($sp)
/* 08BC */ sw     $gp, 0x4C($sp)
/* 08C0 */ sw     $s7, 0x48($sp)
/* 08C4 */ sw     $s6, 0x44($sp)
/* 08C8 */ sw     $s5, 0x40($sp)
/* 08CC */ sw     $s4, 0x3C($sp)
/* 08D0 */ sw     $s3, 0x38($sp)
/* 08D4 */ sw     $s2, 0x34($sp)
/* 08D8 */ sw     $s1, 0x30($sp)
/* 08DC */ sw     $s0, 0x2C($sp)
/* 08E0 */ sdc1   $f20, 0x20($sp)
/* 08E4 */ lw     $s6, GOT_data($gp)
/* 08E8 */ lw     $s0, GOT_data($gp)
/* 08EC */ lw     $fp, GOT_bss($gp)
/* 08F0 */ lui    $at, 0x437F
/* 08F4 */ mtc1   $at, $f20
/* 08F8 */ or     $s1, $zero, $zero
/* 08FC */ addiu  $s7, $zero, 0xE
/* 0900 */ addiu  $s6, $s6, %lo(data_10)
/* 0904 */ addiu  $s0, $s0, %lo(data_0)
/* 0908 */ addiu  $fp, $fp, %lo(bss_0)
.L90C:
/* 090C */ lw     $t6, 0x0($s6)
/* 0910 */ beql   $t6, $zero, .LF48
/* 0914 */ lw     $t0, 0x0($s0)
/* 0918 */ lw     $t0, 0x0($s0)
/* 091C */ sll    $t7, $s1, 1
/* 0920 */ sll    $t8, $t7, 2
/* 0924 */ blez   $t0, .L148C
/* 0928 */ subu   $t8, $t8, $t7
/* 092C */ sll    $t8, $t8, 3
/* 0930 */ addu   $v0, $fp, $t8
/* 0934 */ lbu    $v1, 0x10($v0)
/* 0938 */ lbu    $t9, 0x28($v0)
/* 093C */ lwc1   $f0, 0x8($v0)
/* 0940 */ mtc1   $v1, $f10
/* 0944 */ subu   $t3, $t9, $v1
/* 0948 */ mtc1   $t3, $f4
/* 094C */ cvt.s.w $f16, $f10
/* 0950 */ cvt.s.w $f6, $f4
/* 0954 */ mul.s  $f8, $f6, $f0
/* 0958 */ bgez   $v1, .L96C
/* 095C */ lui    $at, 0x4F80
/* 0960 */ mtc1   $at, $f18
/* 0964 */ nop
/* 0968 */ add.s  $f16, $f16, $f18
.L96C:
/* 096C */ add.s  $f4, $f8, $f16
/* 0970 */ addiu  $s2, $zero, 0x1
/* 0974 */ lui    $at, 0x4F00
/* 0978 */ cfc1   $t4, $31
/* 097C */ ctc1   $s2, $31
/* 0980 */ nop
/* 0984 */ cvt.w.s $f6, $f4
/* 0988 */ cfc1   $s2, $31
/* 098C */ nop
/* 0990 */ andi   $s2, $s2, 0x78
/* 0994 */ beql   $s2, $zero, .L9E4
/* 0998 */ mfc1   $s2, $f6
/* 099C */ mtc1   $at, $f6
/* 09A0 */ addiu  $s2, $zero, 0x1
/* 09A4 */ sub.s  $f6, $f4, $f6
/* 09A8 */ ctc1   $s2, $31
/* 09AC */ nop
/* 09B0 */ cvt.w.s $f6, $f6
/* 09B4 */ cfc1   $s2, $31
/* 09B8 */ nop
/* 09BC */ andi   $s2, $s2, 0x78
/* 09C0 */ bnez   $s2, .L9D8
/* 09C4 */ nop
/* 09C8 */ mfc1   $s2, $f6
/* 09CC */ lui    $at, 0x8000
/* 09D0 */ b      .L9F0
/* 09D4 */ or     $s2, $s2, $at
.L9D8:
/* 09D8 */ b      .L9F0
/* 09DC */ addiu  $s2, $zero, -0x1
/* 09E0 */ mfc1   $s2, $f6
.L9E4:
/* 09E4 */ nop
/* 09E8 */ bltz   $s2, .L9D8
/* 09EC */ nop
.L9F0:
/* 09F0 */ lbu    $a0, 0x11($v0)
/* 09F4 */ lbu    $t6, 0x29($v0)
/* 09F8 */ ctc1   $t4, $31
/* 09FC */ mtc1   $a0, $f16
/* 0A00 */ subu   $t7, $t6, $a0
/* 0A04 */ mtc1   $t7, $f10
/* 0A08 */ andi   $t5, $s2, 0xFF
/* 0A0C */ or     $s2, $t5, $zero
/* 0A10 */ cvt.s.w $f18, $f10
/* 0A14 */ lui    $at, 0x4F80
/* 0A18 */ cvt.s.w $f4, $f16
/* 0A1C */ mul.s  $f8, $f18, $f0
/* 0A20 */ bgezl  $a0, .LA38
/* 0A24 */ add.s  $f10, $f8, $f4
/* 0A28 */ mtc1   $at, $f6
/* 0A2C */ nop
/* 0A30 */ add.s  $f4, $f4, $f6
/* 0A34 */ add.s  $f10, $f8, $f4
.LA38:
/* 0A38 */ addiu  $s3, $zero, 0x1
/* 0A3C */ lui    $at, 0x4F00
/* 0A40 */ andi   $a0, $s2, 0xFF
/* 0A44 */ cfc1   $t8, $31
/* 0A48 */ ctc1   $s3, $31
/* 0A4C */ nop
/* 0A50 */ cvt.w.s $f18, $f10
/* 0A54 */ cfc1   $s3, $31
/* 0A58 */ nop
/* 0A5C */ andi   $s3, $s3, 0x78
/* 0A60 */ beql   $s3, $zero, .LAB0
/* 0A64 */ mfc1   $s3, $f18
/* 0A68 */ mtc1   $at, $f18
/* 0A6C */ addiu  $s3, $zero, 0x1
/* 0A70 */ sub.s  $f18, $f10, $f18
/* 0A74 */ ctc1   $s3, $31
/* 0A78 */ nop
/* 0A7C */ cvt.w.s $f18, $f18
/* 0A80 */ cfc1   $s3, $31
/* 0A84 */ nop
/* 0A88 */ andi   $s3, $s3, 0x78
/* 0A8C */ bnez   $s3, .LAA4
/* 0A90 */ nop
/* 0A94 */ mfc1   $s3, $f18
/* 0A98 */ lui    $at, 0x8000
/* 0A9C */ b      .LABC
/* 0AA0 */ or     $s3, $s3, $at
.LAA4:
/* 0AA4 */ b      .LABC
/* 0AA8 */ addiu  $s3, $zero, -0x1
/* 0AAC */ mfc1   $s3, $f18
.LAB0:
/* 0AB0 */ nop
/* 0AB4 */ bltz   $s3, .LAA4
/* 0AB8 */ nop
.LABC:
/* 0ABC */ lbu    $a1, 0x12($v0)
/* 0AC0 */ lbu    $t3, 0x2A($v0)
/* 0AC4 */ ctc1   $t8, $31
/* 0AC8 */ mtc1   $a1, $f4
/* 0ACC */ subu   $t4, $t3, $a1
/* 0AD0 */ mtc1   $t4, $f16
/* 0AD4 */ andi   $t9, $s3, 0xFF
/* 0AD8 */ or     $s3, $t9, $zero
/* 0ADC */ cvt.s.w $f6, $f16
/* 0AE0 */ lui    $at, 0x4F80
/* 0AE4 */ cvt.s.w $f10, $f4
/* 0AE8 */ mul.s  $f8, $f6, $f0
/* 0AEC */ bgezl  $a1, .LB04
/* 0AF0 */ add.s  $f16, $f8, $f10
/* 0AF4 */ mtc1   $at, $f18
/* 0AF8 */ nop
/* 0AFC */ add.s  $f10, $f10, $f18
/* 0B00 */ add.s  $f16, $f8, $f10
.LB04:
/* 0B04 */ addiu  $s4, $zero, 0x1
/* 0B08 */ lui    $at, 0x4F00
/* 0B0C */ andi   $a1, $s3, 0xFF
/* 0B10 */ cfc1   $t5, $31
/* 0B14 */ ctc1   $s4, $31
/* 0B18 */ nop
/* 0B1C */ cvt.w.s $f6, $f16
/* 0B20 */ cfc1   $s4, $31
/* 0B24 */ nop
/* 0B28 */ andi   $s4, $s4, 0x78
/* 0B2C */ beql   $s4, $zero, .LB7C
/* 0B30 */ mfc1   $s4, $f6
/* 0B34 */ mtc1   $at, $f6
/* 0B38 */ addiu  $s4, $zero, 0x1
/* 0B3C */ sub.s  $f6, $f16, $f6
/* 0B40 */ ctc1   $s4, $31
/* 0B44 */ nop
/* 0B48 */ cvt.w.s $f6, $f6
/* 0B4C */ cfc1   $s4, $31
/* 0B50 */ nop
/* 0B54 */ andi   $s4, $s4, 0x78
/* 0B58 */ bnez   $s4, .LB70
/* 0B5C */ nop
/* 0B60 */ mfc1   $s4, $f6
/* 0B64 */ lui    $at, 0x8000
/* 0B68 */ b      .LB88
/* 0B6C */ or     $s4, $s4, $at
.LB70:
/* 0B70 */ b      .LB88
/* 0B74 */ addiu  $s4, $zero, -0x1
/* 0B78 */ mfc1   $s4, $f6
.LB7C:
/* 0B7C */ nop
/* 0B80 */ bltz   $s4, .LB70
/* 0B84 */ nop
.LB88:
/* 0B88 */ lbu    $a2, 0x13($v0)
/* 0B8C */ lbu    $t7, 0x2B($v0)
/* 0B90 */ ctc1   $t5, $31
/* 0B94 */ mtc1   $a2, $f10
/* 0B98 */ subu   $t8, $t7, $a2
/* 0B9C */ mtc1   $t8, $f4
/* 0BA0 */ andi   $t6, $s4, 0xFF
/* 0BA4 */ or     $s4, $t6, $zero
/* 0BA8 */ cvt.s.w $f18, $f4
/* 0BAC */ lui    $at, 0x4F80
/* 0BB0 */ cvt.s.w $f16, $f10
/* 0BB4 */ mul.s  $f8, $f18, $f0
/* 0BB8 */ bgezl  $a2, .LBD0
/* 0BBC */ add.s  $f4, $f8, $f16
/* 0BC0 */ mtc1   $at, $f6
/* 0BC4 */ nop
/* 0BC8 */ add.s  $f16, $f16, $f6
/* 0BCC */ add.s  $f4, $f8, $f16
.LBD0:
/* 0BD0 */ addiu  $s5, $zero, 0x1
/* 0BD4 */ lui    $at, 0x4F00
/* 0BD8 */ andi   $a2, $s4, 0xFF
/* 0BDC */ cfc1   $t9, $31
/* 0BE0 */ ctc1   $s5, $31
/* 0BE4 */ nop
/* 0BE8 */ cvt.w.s $f18, $f4
/* 0BEC */ cfc1   $s5, $31
/* 0BF0 */ nop
/* 0BF4 */ andi   $s5, $s5, 0x78
/* 0BF8 */ beql   $s5, $zero, .LC48
/* 0BFC */ mfc1   $s5, $f18
/* 0C00 */ mtc1   $at, $f18
/* 0C04 */ addiu  $s5, $zero, 0x1
/* 0C08 */ sub.s  $f18, $f4, $f18
/* 0C0C */ ctc1   $s5, $31
/* 0C10 */ nop
/* 0C14 */ cvt.w.s $f18, $f18
/* 0C18 */ cfc1   $s5, $31
/* 0C1C */ nop
/* 0C20 */ andi   $s5, $s5, 0x78
/* 0C24 */ bnez   $s5, .LC3C
/* 0C28 */ nop
/* 0C2C */ mfc1   $s5, $f18
/* 0C30 */ lui    $at, 0x8000
/* 0C34 */ b      .LC54
/* 0C38 */ or     $s5, $s5, $at
.LC3C:
/* 0C3C */ b      .LC54
/* 0C40 */ addiu  $s5, $zero, -0x1
/* 0C44 */ mfc1   $s5, $f18
.LC48:
/* 0C48 */ nop
/* 0C4C */ bltz   $s5, .LC3C
/* 0C50 */ nop
.LC54:
/* 0C54 */ lbu    $a3, 0x14($v0)
/* 0C58 */ lbu    $t4, 0x2C($v0)
/* 0C5C */ ctc1   $t9, $31
/* 0C60 */ mtc1   $a3, $f16
/* 0C64 */ subu   $t5, $t4, $a3
/* 0C68 */ mtc1   $t5, $f10
/* 0C6C */ andi   $t3, $s5, 0xFF
/* 0C70 */ or     $s5, $t3, $zero
/* 0C74 */ cvt.s.w $f6, $f10
/* 0C78 */ lui    $at, 0x4F80
/* 0C7C */ cvt.s.w $f4, $f16
/* 0C80 */ mul.s  $f8, $f6, $f0
/* 0C84 */ bgezl  $a3, .LC9C
/* 0C88 */ add.s  $f10, $f8, $f4
/* 0C8C */ mtc1   $at, $f18
/* 0C90 */ nop
/* 0C94 */ add.s  $f4, $f4, $f18
/* 0C98 */ add.s  $f10, $f8, $f4
.LC9C:
/* 0C9C */ addiu  $t1, $zero, 0x1
/* 0CA0 */ lui    $at, 0x4F00
/* 0CA4 */ andi   $a3, $s5, 0xFF
/* 0CA8 */ cfc1   $t6, $31
/* 0CAC */ ctc1   $t1, $31
/* 0CB0 */ nop
/* 0CB4 */ cvt.w.s $f6, $f10
/* 0CB8 */ cfc1   $t1, $31
/* 0CBC */ nop
/* 0CC0 */ andi   $t1, $t1, 0x78
/* 0CC4 */ beql   $t1, $zero, .LD14
/* 0CC8 */ mfc1   $t1, $f6
/* 0CCC */ mtc1   $at, $f6
/* 0CD0 */ addiu  $t1, $zero, 0x1
/* 0CD4 */ sub.s  $f6, $f10, $f6
/* 0CD8 */ ctc1   $t1, $31
/* 0CDC */ nop
/* 0CE0 */ cvt.w.s $f6, $f6
/* 0CE4 */ cfc1   $t1, $31
/* 0CE8 */ nop
/* 0CEC */ andi   $t1, $t1, 0x78
/* 0CF0 */ bnez   $t1, .LD08
/* 0CF4 */ nop
/* 0CF8 */ mfc1   $t1, $f6
/* 0CFC */ lui    $at, 0x8000
/* 0D00 */ b      .LD20
/* 0D04 */ or     $t1, $t1, $at
.LD08:
/* 0D08 */ b      .LD20
/* 0D0C */ addiu  $t1, $zero, -0x1
/* 0D10 */ mfc1   $t1, $f6
.LD14:
/* 0D14 */ nop
/* 0D18 */ bltz   $t1, .LD08
/* 0D1C */ nop
.LD20:
/* 0D20 */ lbu    $v1, 0x15($v0)
/* 0D24 */ lbu    $t8, 0x2D($v0)
/* 0D28 */ ctc1   $t6, $31
/* 0D2C */ mtc1   $v1, $f4
/* 0D30 */ subu   $t9, $t8, $v1
/* 0D34 */ mtc1   $t9, $f16
/* 0D38 */ andi   $t7, $t1, 0xFF
/* 0D3C */ or     $t1, $t7, $zero
/* 0D40 */ cvt.s.w $f18, $f16
/* 0D44 */ lui    $at, 0x4F80
/* 0D48 */ andi   $t7, $t1, 0xFF
/* 0D4C */ subu   $t9, $s7, $s1
/* 0D50 */ cvt.s.w $f10, $f4
/* 0D54 */ mul.s  $f8, $f18, $f0
/* 0D58 */ bgezl  $v1, .LD70
/* 0D5C */ add.s  $f16, $f8, $f10
/* 0D60 */ mtc1   $at, $f6
/* 0D64 */ nop
/* 0D68 */ add.s  $f10, $f10, $f6
/* 0D6C */ add.s  $f16, $f8, $f10
.LD70:
/* 0D70 */ addiu  $t2, $zero, 0x1
/* 0D74 */ lui    $at, 0x4F00
/* 0D78 */ cfc1   $t3, $31
/* 0D7C */ ctc1   $t2, $31
/* 0D80 */ nop
/* 0D84 */ cvt.w.s $f18, $f16
/* 0D88 */ cfc1   $t2, $31
/* 0D8C */ nop
/* 0D90 */ andi   $t2, $t2, 0x78
/* 0D94 */ beql   $t2, $zero, .LDE4
/* 0D98 */ mfc1   $t2, $f18
/* 0D9C */ mtc1   $at, $f18
/* 0DA0 */ addiu  $t2, $zero, 0x1
/* 0DA4 */ sub.s  $f18, $f16, $f18
/* 0DA8 */ ctc1   $t2, $31
/* 0DAC */ nop
/* 0DB0 */ cvt.w.s $f18, $f18
/* 0DB4 */ cfc1   $t2, $31
/* 0DB8 */ nop
/* 0DBC */ andi   $t2, $t2, 0x78
/* 0DC0 */ bnez   $t2, .LDD8
/* 0DC4 */ nop
/* 0DC8 */ mfc1   $t2, $f18
/* 0DCC */ lui    $at, 0x8000
/* 0DD0 */ b      .LDF0
/* 0DD4 */ or     $t2, $t2, $at
.LDD8:
/* 0DD8 */ b      .LDF0
/* 0DDC */ addiu  $t2, $zero, -0x1
/* 0DE0 */ mfc1   $t2, $f18
.LDE4:
/* 0DE4 */ nop
/* 0DE8 */ bltz   $t2, .LDD8
/* 0DEC */ nop
.LDF0:
/* 0DF0 */ ctc1   $t3, $31
/* 0DF4 */ lwc1   $f4, 0xC($v0)
/* 0DF8 */ andi   $t4, $t2, 0xFF
/* 0DFC */ addiu  $t5, $t0, -0x1
/* 0E00 */ add.s  $f6, $f0, $f4
/* 0E04 */ or     $t2, $t4, $zero
/* 0E08 */ sw     $t5, 0x0($s0)
/* 0E0C */ bgtz   $t5, .LE70
/* 0E10 */ swc1   $f6, 0x8($v0)
/* 0E14 */ sb     $s2, 0x10($v0)
/* 0E18 */ sb     $s3, 0x11($v0)
/* 0E1C */ sb     $s4, 0x12($v0)
/* 0E20 */ sb     $s5, 0x13($v0)
/* 0E24 */ sb     $t1, 0x14($v0)
/* 0E28 */ sb     $t4, 0x15($v0)
/* 0E2C */ sw     $zero, 0x0($s0)
/* 0E30 */ sw     $t9, 0x18($sp)
/* 0E34 */ lw     $t9, GOT_lightMakeRamp2($gp)
/* 0E38 */ andi   $t8, $t4, 0xFF
/* 0E3C */ addiu  $t3, $zero, 0xFF
/* 0E40 */ sw     $t3, 0x1C($sp)
/* 0E44 */ sw     $t8, 0x14($sp)
/* 0E48 */ sw     $t7, 0x10($sp)
/* 0E4C */ sb     $t1, 0x5C($sp)
/* 0E50 */ sb     $t4, 0x5D($sp)
/* 0E54 */ sb     $s2, 0x58($sp)
/* 0E58 */ sb     $s3, 0x59($sp)
/* 0E5C */ sb     $s4, 0x5A($sp)
/* 0E60 */ jalr   $t9
/* 0E64 */ sb     $s5, 0x5B($sp)
/* 0E68 */ b      .L148C
/* 0E6C */ lw     $gp, 0x4C($sp)
.LE70:
/* 0E70 */ lwc1   $f8, 0x8($v0)
/* 0E74 */ addiu  $t6, $zero, 0x1
/* 0E78 */ subu   $t4, $s7, $s1
/* 0E7C */ mul.s  $f10, $f8, $f20
/* 0E80 */ sw     $t4, 0x18($sp)
/* 0E84 */ andi   $a0, $s2, 0xFF
/* 0E88 */ andi   $a1, $s3, 0xFF
/* 0E8C */ andi   $a2, $s4, 0xFF
/* 0E90 */ andi   $a3, $s5, 0xFF
/* 0E94 */ sw     $t1, 0x10($sp)
/* 0E98 */ cfc1   $t5, $31
/* 0E9C */ ctc1   $t6, $31
/* 0EA0 */ sw     $t2, 0x14($sp)
/* 0EA4 */ lui    $at, 0x4F00
/* 0EA8 */ cvt.w.s $f16, $f10
/* 0EAC */ cfc1   $t6, $31
/* 0EB0 */ nop
/* 0EB4 */ andi   $t6, $t6, 0x78
/* 0EB8 */ beql   $t6, $zero, .LF08
/* 0EBC */ mfc1   $t6, $f16
/* 0EC0 */ mtc1   $at, $f16
/* 0EC4 */ addiu  $t6, $zero, 0x1
/* 0EC8 */ sub.s  $f16, $f10, $f16
/* 0ECC */ ctc1   $t6, $31
/* 0ED0 */ nop
/* 0ED4 */ cvt.w.s $f16, $f16
/* 0ED8 */ cfc1   $t6, $31
/* 0EDC */ nop
/* 0EE0 */ andi   $t6, $t6, 0x78
/* 0EE4 */ bnez   $t6, .LEFC
/* 0EE8 */ nop
/* 0EEC */ mfc1   $t6, $f16
/* 0EF0 */ lui    $at, 0x8000
/* 0EF4 */ b      .LF14
/* 0EF8 */ or     $t6, $t6, $at
.LEFC:
/* 0EFC */ b      .LF14
/* 0F00 */ addiu  $t6, $zero, -0x1
/* 0F04 */ mfc1   $t6, $f16
.LF08:
/* 0F08 */ nop
/* 0F0C */ bltz   $t6, .LEFC
/* 0F10 */ nop
.LF14:
/* 0F14 */ lw     $t9, GOT_lightMakeRamp2($gp)
/* 0F18 */ ctc1   $t5, $31
/* 0F1C */ sw     $t6, 0x1C($sp)
/* 0F20 */ sb     $t1, 0x5C($sp)
/* 0F24 */ sb     $t2, 0x5D($sp)
/* 0F28 */ sb     $s2, 0x58($sp)
/* 0F2C */ sb     $s3, 0x59($sp)
/* 0F30 */ sb     $s4, 0x5A($sp)
/* 0F34 */ jalr   $t9
/* 0F38 */ sb     $s5, 0x5B($sp)
/* 0F3C */ b      .L148C
/* 0F40 */ lw     $gp, 0x4C($sp)
/* 0F44 */ lw     $t0, 0x0($s0)
.LF48:
/* 0F48 */ sll    $t7, $s1, 1
/* 0F4C */ sll    $t8, $t7, 2
/* 0F50 */ blez   $t0, .L148C
/* 0F54 */ subu   $t8, $t8, $t7
/* 0F58 */ sll    $t8, $t8, 3
/* 0F5C */ addu   $v0, $fp, $t8
/* 0F60 */ lbu    $v1, 0x10($v0)
/* 0F64 */ lbu    $t9, 0x28($v0)
/* 0F68 */ lwc1   $f0, 0x8($v0)
/* 0F6C */ mtc1   $v1, $f8
/* 0F70 */ subu   $t3, $t9, $v1
/* 0F74 */ mtc1   $t3, $f18
/* 0F78 */ cvt.s.w $f10, $f8
/* 0F7C */ cvt.s.w $f4, $f18
/* 0F80 */ mul.s  $f6, $f4, $f0
/* 0F84 */ bgez   $v1, .LF98
/* 0F88 */ lui    $at, 0x4F80
/* 0F8C */ mtc1   $at, $f16
/* 0F90 */ nop
/* 0F94 */ add.s  $f10, $f10, $f16
.LF98:
/* 0F98 */ add.s  $f18, $f6, $f10
/* 0F9C */ addiu  $s2, $zero, 0x1
/* 0FA0 */ lui    $at, 0x4F00
/* 0FA4 */ cfc1   $t4, $31
/* 0FA8 */ ctc1   $s2, $31
/* 0FAC */ nop
/* 0FB0 */ cvt.w.s $f4, $f18
/* 0FB4 */ cfc1   $s2, $31
/* 0FB8 */ nop
/* 0FBC */ andi   $s2, $s2, 0x78
/* 0FC0 */ beql   $s2, $zero, .L1010
/* 0FC4 */ mfc1   $s2, $f4
/* 0FC8 */ mtc1   $at, $f4
/* 0FCC */ addiu  $s2, $zero, 0x1
/* 0FD0 */ sub.s  $f4, $f18, $f4
/* 0FD4 */ ctc1   $s2, $31
/* 0FD8 */ nop
/* 0FDC */ cvt.w.s $f4, $f4
/* 0FE0 */ cfc1   $s2, $31
/* 0FE4 */ nop
/* 0FE8 */ andi   $s2, $s2, 0x78
/* 0FEC */ bnez   $s2, .L1004
/* 0FF0 */ nop
/* 0FF4 */ mfc1   $s2, $f4
/* 0FF8 */ lui    $at, 0x8000
/* 0FFC */ b      .L101C
/* 1000 */ or     $s2, $s2, $at
.L1004:
/* 1004 */ b      .L101C
/* 1008 */ addiu  $s2, $zero, -0x1
/* 100C */ mfc1   $s2, $f4
.L1010:
/* 1010 */ nop
/* 1014 */ bltz   $s2, .L1004
/* 1018 */ nop
.L101C:
/* 101C */ lbu    $a0, 0x11($v0)
/* 1020 */ lbu    $t6, 0x29($v0)
/* 1024 */ ctc1   $t4, $31
/* 1028 */ mtc1   $a0, $f10
/* 102C */ subu   $t7, $t6, $a0
/* 1030 */ mtc1   $t7, $f8
/* 1034 */ andi   $t5, $s2, 0xFF
/* 1038 */ or     $s2, $t5, $zero
/* 103C */ cvt.s.w $f16, $f8
/* 1040 */ lui    $at, 0x4F80
/* 1044 */ cvt.s.w $f18, $f10
/* 1048 */ mul.s  $f6, $f16, $f0
/* 104C */ bgezl  $a0, .L1064
/* 1050 */ add.s  $f8, $f6, $f18
/* 1054 */ mtc1   $at, $f4
/* 1058 */ nop
/* 105C */ add.s  $f18, $f18, $f4
/* 1060 */ add.s  $f8, $f6, $f18
.L1064:
/* 1064 */ addiu  $s3, $zero, 0x1
/* 1068 */ lui    $at, 0x4F00
/* 106C */ andi   $a0, $s2, 0xFF
/* 1070 */ cfc1   $t8, $31
/* 1074 */ ctc1   $s3, $31
/* 1078 */ nop
/* 107C */ cvt.w.s $f16, $f8
/* 1080 */ cfc1   $s3, $31
/* 1084 */ nop
/* 1088 */ andi   $s3, $s3, 0x78
/* 108C */ beql   $s3, $zero, .L10DC
/* 1090 */ mfc1   $s3, $f16
/* 1094 */ mtc1   $at, $f16
/* 1098 */ addiu  $s3, $zero, 0x1
/* 109C */ sub.s  $f16, $f8, $f16
/* 10A0 */ ctc1   $s3, $31
/* 10A4 */ nop
/* 10A8 */ cvt.w.s $f16, $f16
/* 10AC */ cfc1   $s3, $31
/* 10B0 */ nop
/* 10B4 */ andi   $s3, $s3, 0x78
/* 10B8 */ bnez   $s3, .L10D0
/* 10BC */ nop
/* 10C0 */ mfc1   $s3, $f16
/* 10C4 */ lui    $at, 0x8000
/* 10C8 */ b      .L10E8
/* 10CC */ or     $s3, $s3, $at
.L10D0:
/* 10D0 */ b      .L10E8
/* 10D4 */ addiu  $s3, $zero, -0x1
/* 10D8 */ mfc1   $s3, $f16
.L10DC:
/* 10DC */ nop
/* 10E0 */ bltz   $s3, .L10D0
/* 10E4 */ nop
.L10E8:
/* 10E8 */ lbu    $a1, 0x12($v0)
/* 10EC */ lbu    $t3, 0x2A($v0)
/* 10F0 */ ctc1   $t8, $31
/* 10F4 */ mtc1   $a1, $f18
/* 10F8 */ subu   $t4, $t3, $a1
/* 10FC */ mtc1   $t4, $f10
/* 1100 */ andi   $t9, $s3, 0xFF
/* 1104 */ or     $s3, $t9, $zero
/* 1108 */ cvt.s.w $f4, $f10
/* 110C */ lui    $at, 0x4F80
/* 1110 */ cvt.s.w $f8, $f18
/* 1114 */ mul.s  $f6, $f4, $f0
/* 1118 */ bgezl  $a1, .L1130
/* 111C */ add.s  $f10, $f6, $f8
/* 1120 */ mtc1   $at, $f16
/* 1124 */ nop
/* 1128 */ add.s  $f8, $f8, $f16
/* 112C */ add.s  $f10, $f6, $f8
.L1130:
/* 1130 */ addiu  $s4, $zero, 0x1
/* 1134 */ lui    $at, 0x4F00
/* 1138 */ andi   $a1, $s3, 0xFF
/* 113C */ cfc1   $t5, $31
/* 1140 */ ctc1   $s4, $31
/* 1144 */ nop
/* 1148 */ cvt.w.s $f4, $f10
/* 114C */ cfc1   $s4, $31
/* 1150 */ nop
/* 1154 */ andi   $s4, $s4, 0x78
/* 1158 */ beql   $s4, $zero, .L11A8
/* 115C */ mfc1   $s4, $f4
/* 1160 */ mtc1   $at, $f4
/* 1164 */ addiu  $s4, $zero, 0x1
/* 1168 */ sub.s  $f4, $f10, $f4
/* 116C */ ctc1   $s4, $31
/* 1170 */ nop
/* 1174 */ cvt.w.s $f4, $f4
/* 1178 */ cfc1   $s4, $31
/* 117C */ nop
/* 1180 */ andi   $s4, $s4, 0x78
/* 1184 */ bnez   $s4, .L119C
/* 1188 */ nop
/* 118C */ mfc1   $s4, $f4
/* 1190 */ lui    $at, 0x8000
/* 1194 */ b      .L11B4
/* 1198 */ or     $s4, $s4, $at
.L119C:
/* 119C */ b      .L11B4
/* 11A0 */ addiu  $s4, $zero, -0x1
/* 11A4 */ mfc1   $s4, $f4
.L11A8:
/* 11A8 */ nop
/* 11AC */ bltz   $s4, .L119C
/* 11B0 */ nop
.L11B4:
/* 11B4 */ lbu    $a2, 0x13($v0)
/* 11B8 */ lbu    $t7, 0x2B($v0)
/* 11BC */ ctc1   $t5, $31
/* 11C0 */ mtc1   $a2, $f8
/* 11C4 */ subu   $t8, $t7, $a2
/* 11C8 */ mtc1   $t8, $f18
/* 11CC */ andi   $t6, $s4, 0xFF
/* 11D0 */ or     $s4, $t6, $zero
/* 11D4 */ cvt.s.w $f16, $f18
/* 11D8 */ lui    $at, 0x4F80
/* 11DC */ cvt.s.w $f10, $f8
/* 11E0 */ mul.s  $f6, $f16, $f0
/* 11E4 */ bgezl  $a2, .L11FC
/* 11E8 */ add.s  $f18, $f6, $f10
/* 11EC */ mtc1   $at, $f4
/* 11F0 */ nop
/* 11F4 */ add.s  $f10, $f10, $f4
/* 11F8 */ add.s  $f18, $f6, $f10
.L11FC:
/* 11FC */ addiu  $s5, $zero, 0x1
/* 1200 */ lui    $at, 0x4F00
/* 1204 */ andi   $a2, $s4, 0xFF
/* 1208 */ cfc1   $t9, $31
/* 120C */ ctc1   $s5, $31
/* 1210 */ nop
/* 1214 */ cvt.w.s $f16, $f18
/* 1218 */ cfc1   $s5, $31
/* 121C */ nop
/* 1220 */ andi   $s5, $s5, 0x78
/* 1224 */ beql   $s5, $zero, .L1274
/* 1228 */ mfc1   $s5, $f16
/* 122C */ mtc1   $at, $f16
/* 1230 */ addiu  $s5, $zero, 0x1
/* 1234 */ sub.s  $f16, $f18, $f16
/* 1238 */ ctc1   $s5, $31
/* 123C */ nop
/* 1240 */ cvt.w.s $f16, $f16
/* 1244 */ cfc1   $s5, $31
/* 1248 */ nop
/* 124C */ andi   $s5, $s5, 0x78
/* 1250 */ bnez   $s5, .L1268
/* 1254 */ nop
/* 1258 */ mfc1   $s5, $f16
/* 125C */ lui    $at, 0x8000
/* 1260 */ b      .L1280
/* 1264 */ or     $s5, $s5, $at
.L1268:
/* 1268 */ b      .L1280
/* 126C */ addiu  $s5, $zero, -0x1
/* 1270 */ mfc1   $s5, $f16
.L1274:
/* 1274 */ nop
/* 1278 */ bltz   $s5, .L1268
/* 127C */ nop
.L1280:
/* 1280 */ lbu    $a3, 0x14($v0)
/* 1284 */ lbu    $t4, 0x2C($v0)
/* 1288 */ ctc1   $t9, $31
/* 128C */ mtc1   $a3, $f10
/* 1290 */ subu   $t5, $t4, $a3
/* 1294 */ mtc1   $t5, $f8
/* 1298 */ andi   $t3, $s5, 0xFF
/* 129C */ or     $s5, $t3, $zero
/* 12A0 */ cvt.s.w $f4, $f8
/* 12A4 */ lui    $at, 0x4F80
/* 12A8 */ cvt.s.w $f18, $f10
/* 12AC */ mul.s  $f6, $f4, $f0
/* 12B0 */ bgezl  $a3, .L12C8
/* 12B4 */ add.s  $f8, $f6, $f18
/* 12B8 */ mtc1   $at, $f16
/* 12BC */ nop
/* 12C0 */ add.s  $f18, $f18, $f16
/* 12C4 */ add.s  $f8, $f6, $f18
.L12C8:
/* 12C8 */ addiu  $t1, $zero, 0x1
/* 12CC */ lui    $at, 0x4F00
/* 12D0 */ andi   $a3, $s5, 0xFF
/* 12D4 */ cfc1   $t6, $31
/* 12D8 */ ctc1   $t1, $31
/* 12DC */ nop
/* 12E0 */ cvt.w.s $f4, $f8
/* 12E4 */ cfc1   $t1, $31
/* 12E8 */ nop
/* 12EC */ andi   $t1, $t1, 0x78
/* 12F0 */ beql   $t1, $zero, .L1340
/* 12F4 */ mfc1   $t1, $f4
/* 12F8 */ mtc1   $at, $f4
/* 12FC */ addiu  $t1, $zero, 0x1
/* 1300 */ sub.s  $f4, $f8, $f4
/* 1304 */ ctc1   $t1, $31
/* 1308 */ nop
/* 130C */ cvt.w.s $f4, $f4
/* 1310 */ cfc1   $t1, $31
/* 1314 */ nop
/* 1318 */ andi   $t1, $t1, 0x78
/* 131C */ bnez   $t1, .L1334
/* 1320 */ nop
/* 1324 */ mfc1   $t1, $f4
/* 1328 */ lui    $at, 0x8000
/* 132C */ b      .L134C
/* 1330 */ or     $t1, $t1, $at
.L1334:
/* 1334 */ b      .L134C
/* 1338 */ addiu  $t1, $zero, -0x1
/* 133C */ mfc1   $t1, $f4
.L1340:
/* 1340 */ nop
/* 1344 */ bltz   $t1, .L1334
/* 1348 */ nop
.L134C:
/* 134C */ lbu    $v1, 0x15($v0)
/* 1350 */ lbu    $t8, 0x2D($v0)
/* 1354 */ ctc1   $t6, $31
/* 1358 */ mtc1   $v1, $f18
/* 135C */ subu   $t9, $t8, $v1
/* 1360 */ mtc1   $t9, $f10
/* 1364 */ andi   $t7, $t1, 0xFF
/* 1368 */ or     $t1, $t7, $zero
/* 136C */ cvt.s.w $f16, $f10
/* 1370 */ lui    $at, 0x4F80
/* 1374 */ subu   $t7, $s7, $s1
/* 1378 */ cvt.s.w $f8, $f18
/* 137C */ mul.s  $f6, $f16, $f0
/* 1380 */ bgezl  $v1, .L1398
/* 1384 */ add.s  $f10, $f6, $f8
/* 1388 */ mtc1   $at, $f4
/* 138C */ nop
/* 1390 */ add.s  $f8, $f8, $f4
/* 1394 */ add.s  $f10, $f6, $f8
.L1398:
/* 1398 */ addiu  $t2, $zero, 0x1
/* 139C */ lui    $at, 0x4F00
/* 13A0 */ cfc1   $t3, $31
/* 13A4 */ ctc1   $t2, $31
/* 13A8 */ nop
/* 13AC */ cvt.w.s $f16, $f10
/* 13B0 */ cfc1   $t2, $31
/* 13B4 */ nop
/* 13B8 */ andi   $t2, $t2, 0x78
/* 13BC */ beql   $t2, $zero, .L140C
/* 13C0 */ mfc1   $t2, $f16
/* 13C4 */ mtc1   $at, $f16
/* 13C8 */ addiu  $t2, $zero, 0x1
/* 13CC */ sub.s  $f16, $f10, $f16
/* 13D0 */ ctc1   $t2, $31
/* 13D4 */ nop
/* 13D8 */ cvt.w.s $f16, $f16
/* 13DC */ cfc1   $t2, $31
/* 13E0 */ nop
/* 13E4 */ andi   $t2, $t2, 0x78
/* 13E8 */ bnez   $t2, .L1400
/* 13EC */ nop
/* 13F0 */ mfc1   $t2, $f16
/* 13F4 */ lui    $at, 0x8000
/* 13F8 */ b      .L1418
/* 13FC */ or     $t2, $t2, $at
.L1400:
/* 1400 */ b      .L1418
/* 1404 */ addiu  $t2, $zero, -0x1
/* 1408 */ mfc1   $t2, $f16
.L140C:
/* 140C */ nop
/* 1410 */ bltz   $t2, .L1400
/* 1414 */ nop
.L1418:
/* 1418 */ ctc1   $t3, $31
/* 141C */ lwc1   $f18, 0xC($v0)
/* 1420 */ andi   $t4, $t2, 0xFF
/* 1424 */ addiu  $t5, $t0, -0x1
/* 1428 */ add.s  $f4, $f0, $f18
/* 142C */ or     $t2, $t4, $zero
/* 1430 */ sw     $t5, 0x0($s0)
/* 1434 */ bgtz   $t5, .L1458
/* 1438 */ swc1   $f4, 0x8($v0)
/* 143C */ sb     $s2, 0x10($v0)
/* 1440 */ sb     $s3, 0x11($v0)
/* 1444 */ sb     $s4, 0x12($v0)
/* 1448 */ sb     $s5, 0x13($v0)
/* 144C */ sb     $t1, 0x14($v0)
/* 1450 */ sb     $t4, 0x15($v0)
/* 1454 */ sw     $zero, 0x0($s0)
.L1458:
/* 1458 */ lw     $t9, GOT_lightMakeRamp2($gp)
/* 145C */ sw     $t1, 0x10($sp)
/* 1460 */ sw     $t2, 0x14($sp)
/* 1464 */ sw     $t7, 0x18($sp)
/* 1468 */ sw     $zero, 0x1C($sp)
/* 146C */ sb     $t1, 0x5C($sp)
/* 1470 */ sb     $t2, 0x5D($sp)
/* 1474 */ sb     $s2, 0x58($sp)
/* 1478 */ sb     $s3, 0x59($sp)
/* 147C */ sb     $s4, 0x5A($sp)
/* 1480 */ jalr   $t9
/* 1484 */ sb     $s5, 0x5B($sp)
/* 1488 */ lw     $gp, 0x4C($sp)
.L148C:
/* 148C */ addiu  $s1, $s1, 0x1
/* 1490 */ addiu  $at, $zero, 0x4
/* 1494 */ addiu  $s6, $s6, 0x4
/* 1498 */ bne    $s1, $at, .L90C
/* 149C */ addiu  $s0, $s0, 0x4
/* 14A0 */ lw     $ra, 0x54($sp)
/* 14A4 */ ldc1   $f20, 0x20($sp)
/* 14A8 */ lw     $s0, 0x2C($sp)
/* 14AC */ lw     $s1, 0x30($sp)
/* 14B0 */ lw     $s2, 0x34($sp)
/* 14B4 */ lw     $s3, 0x38($sp)
/* 14B8 */ lw     $s4, 0x3C($sp)
/* 14BC */ lw     $s5, 0x40($sp)
/* 14C0 */ lw     $s6, 0x44($sp)
/* 14C4 */ lw     $s7, 0x48($sp)
/* 14C8 */ lw     $fp, 0x50($sp)
/* 14CC */ jr     $ra
/* 14D0 */ addiu  $sp, $sp, 0x60

# does nothing
# export 3
glabel lightrampEmptyExport3
/* 14D4 */ sw     $a0, 0x0($sp)
/* 14D8 */ jr     $ra
/* 14DC */ nop

# does nothing
# export 4
glabel lightrampEmptyExport4
/* 14E0 */ sw     $a0, 0x0($sp)
/* 14E4 */ sw     $a1, 0x4($sp)
/* 14E8 */ sw     $a2, 0x8($sp)
/* 14EC */ sw     $a3, 0xC($sp)
/* 14F0 */ jr     $ra
/* 14F4 */ nop
/* 14F8 */ nop
/* 14FC */ nop

dll_data
data_0:
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
data_10:
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000

dll_bss
bss_0: .space 0xC0
