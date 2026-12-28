# DLL 78 (id 0x4E): menu_credits (developer credits: text 509)
# text 0x8C0, rodata 0x0, data 0x5F0, bss 0x10
.include "dll.inc"

dll_header 3, 1, 1
dll_ctor   menu_credits_ctor
dll_dtor   menu_credits_dtor
dll_export menuCreditsUpdate  # 0
dll_export menuCreditsEmptyExport1  # 1
dll_export menuCreditsDraw  # 2
dll_header_end

dll_got
got_import texLoad, 0x10
got_import gDLL_gametext, 0x14
got_import texFreeTexture, 0x18
got_import mmFree, 0x1C
got_import D_8008C958, 0x20
got_import viGetSize, 0x24
got_import fontSetWindowCoords, 0x28
got_import fontClearWindow, 0x2C
got_import fontSetWindowFont, 0x30
got_import texDrawRectWhole, 0x34
got_import fontSetWindowTextColour, 0x38
got_import fontSetWindowSpacing, 0x3C
got_import fontAddText, 0x40
got_import fontDrawWindow, 0x44
dll_gp_relocs
    .word menu_credits_ctor
    .word menu_credits_dtor
    .word menuCreditsUpdate
    .word menuCreditsDraw
dll_data_relocs
dll_got_end

dll_text

glabel menu_credits_ctor
/* 0000 */ lui    $gp, 0x0
/* 0004 */ ori    $gp, $gp, 0x0
/* 0008 */ nop
/* 000C */ addiu  $sp, $sp, -0x20
/* 0010 */ sw     $ra, 0x1C($sp)
/* 0014 */ sw     $gp, 0x18($sp)
/* 0018 */ sw     $a0, 0x20($sp)
/* 001C */ lw     $t9, GOT_texLoad($gp)
/* 0020 */ addiu  $a0, $zero, 0xC5
/* 0024 */ jalr   $t9
/* 0028 */ nop
/* 002C */ lw     $gp, 0x18($sp)
/* 0030 */ addiu  $a0, $zero, 0x1FD
/* 0034 */ lw     $t6, GOT_gDLL_gametext($gp)
/* 0038 */ lw     $at, GOT_bss($gp)
/* 003C */ lw     $t6, 0x0($t6)
/* 0040 */ sw     $v0, %lo(bss_0)($at)
/* 0044 */ lw     $t7, 0x0($t6)
/* 0048 */ lw     $t9, 0x14($t7)  # gDLL_gametext[4]
/* 004C */ jalr   $t9
/* 0050 */ nop
/* 0054 */ lw     $gp, 0x18($sp)
/* 0058 */ mtc1   $zero, $f4
/* 005C */ lw     $ra, 0x1C($sp)
/* 0060 */ lw     $at, GOT_bss($gp)
/* 0064 */ sw     $v0, %lo(bss_8)($at)
/* 0068 */ lw     $at, GOT_bss($gp)
/* 006C */ sb     $zero, %lo(bss_4)($at)
/* 0070 */ lw     $at, GOT_bss($gp)
/* 0074 */ swc1   $f4, %lo(bss_C)($at)
/* 0078 */ jr     $ra
/* 007C */ addiu  $sp, $sp, 0x20

glabel menu_credits_dtor
/* 0080 */ lui    $gp, 0x0
/* 0084 */ ori    $gp, $gp, 0x0
/* 0088 */ nop
/* 008C */ addiu  $sp, $sp, -0x20
/* 0090 */ sw     $ra, 0x1C($sp)
/* 0094 */ sw     $gp, 0x18($sp)
/* 0098 */ sw     $a0, 0x20($sp)
/* 009C */ lw     $t9, GOT_texFreeTexture($gp)
/* 00A0 */ lw     $a0, GOT_bss($gp)
/* 00A4 */ jalr   $t9
/* 00A8 */ lw     $a0, %lo(bss_0)($a0)
/* 00AC */ lw     $gp, 0x18($sp)
/* 00B0 */ lw     $t9, GOT_mmFree($gp)
/* 00B4 */ lw     $a0, GOT_bss($gp)
/* 00B8 */ jalr   $t9
/* 00BC */ lw     $a0, %lo(bss_8)($a0)
/* 00C0 */ lw     $gp, 0x18($sp)
/* 00C4 */ lw     $ra, 0x1C($sp)
/* 00C8 */ addiu  $sp, $sp, 0x20
/* 00CC */ jr     $ra
/* 00D0 */ nop

# Per frame: times and opacity of ten pages.
# export 0
glabel menuCreditsUpdate
/* 00D4 */ lui    $gp, 0x0
/* 00D8 */ ori    $gp, $gp, 0x0
/* 00DC */ nop
/* 00E0 */ lw     $a3, GOT_bss($gp)
/* 00E4 */ addiu  $sp, $sp, -0x20
/* 00E8 */ sdc1   $f24, 0x18($sp)
/* 00EC */ sdc1   $f22, 0x10($sp)
/* 00F0 */ sdc1   $f20, 0x8($sp)
/* 00F4 */ addiu  $a3, $a3, %lo(bss_4)
/* 00F8 */ lbu    $v0, 0x0($a3)
/* 00FC */ addiu  $t3, $zero, 0x98
/* 0100 */ slti   $at, $v0, 0xA
/* 0104 */ beqz   $at, .L550
/* 0108 */ or     $v1, $v0, $zero
/* 010C */ multu  $v0, $t3
/* 0110 */ lw     $t0, GOT_bss($gp)
/* 0114 */ lw     $t1, GOT_D_8008C958($gp)
/* 0118 */ lw     $t2, GOT_data($gp)
/* 011C */ addiu  $t0, $t0, %lo(bss_C)
/* 0120 */ lwc1   $f4, 0x0($t0)
/* 0124 */ lwc1   $f6, 0x0($t1)
/* 0128 */ addiu  $t2, $t2, %lo(data_0)
/* 012C */ lui    $at, 0x4F80
/* 0130 */ add.s  $f8, $f4, $f6
/* 0134 */ mflo   $t6
/* 0138 */ addu   $t7, $t2, $t6
/* 013C */ lhu    $t8, 0x92($t7)
/* 0140 */ swc1   $f8, 0x0($t0)
/* 0144 */ lwc1   $f10, 0x0($t0)
/* 0148 */ mtc1   $t8, $f4
/* 014C */ bgez   $t8, .L160
/* 0150 */ cvt.s.w $f6, $f4
/* 0154 */ mtc1   $at, $f8
/* 0158 */ nop
/* 015C */ add.s  $f6, $f6, $f8
.L160:
/* 0160 */ c.le.s $f6, $f10
/* 0164 */ nop
/* 0168 */ bc1fl  .L184
/* 016C */ slti   $at, $v1, 0xA
/* 0170 */ addiu  $t9, $v0, 0x1
/* 0174 */ andi   $v0, $t9, 0xFF
/* 0178 */ or     $v1, $v0, $zero
/* 017C */ sb     $t9, 0x0($a3)
/* 0180 */ slti   $at, $v1, 0xA
.L184:
/* 0184 */ beql   $at, $zero, .L554
/* 0188 */ or     $v0, $zero, $zero
/* 018C */ multu  $v0, $t3
/* 0190 */ or     $v1, $zero, $zero
/* 0194 */ or     $a1, $zero, $zero
/* 0198 */ lui    $at, 0x3F80
/* 019C */ mflo   $t5
/* 01A0 */ addu   $t6, $t2, $t5
/* 01A4 */ lbu    $t7, 0x94($t6)
/* 01A8 */ blezl  $t7, .L554
/* 01AC */ or     $v0, $zero, $zero
/* 01B0 */ mtc1   $at, $f24
/* 01B4 */ lui    $at, 0x437F
/* 01B8 */ mtc1   $at, $f22
/* 01BC */ lui    $at, 0x4100
/* 01C0 */ mtc1   $at, $f18
/* 01C4 */ lui    $at, 0x4270
/* 01C8 */ mtc1   $at, $f16
/* 01CC */ mtc1   $zero, $f20
/* 01D0 */ addiu  $t4, $zero, 0xFF
/* 01D4 */ sll    $t8, $v0, 2
.L1D8:
/* 01D8 */ addu   $t8, $t8, $v0
/* 01DC */ sll    $t8, $t8, 2
/* 01E0 */ subu   $t8, $t8, $v0
/* 01E4 */ sll    $t8, $t8, 3
/* 01E8 */ addu   $t9, $t2, $t8
/* 01EC */ addu   $a0, $t9, $a1
/* 01F0 */ lhu    $a2, 0x0($a0)
/* 01F4 */ lwc1   $f0, 0x0($t0)
/* 01F8 */ lui    $at, 0x4F80
/* 01FC */ mtc1   $a2, $f4
/* 0200 */ bgez   $a2, .L214
/* 0204 */ cvt.s.w $f2, $f4
/* 0208 */ mtc1   $at, $f8
/* 020C */ nop
/* 0210 */ add.s  $f2, $f2, $f8
.L214:
/* 0214 */ c.lt.s $f0, $f2
/* 0218 */ nop
/* 021C */ bc1fl  .L230
/* 0220 */ lhu    $v0, 0x2($a0)
/* 0224 */ b      .L488
/* 0228 */ or     $v0, $zero, $zero
/* 022C */ lhu    $v0, 0x2($a0)
.L230:
/* 0230 */ lui    $at, 0x4F80
/* 0234 */ mtc1   $v0, $f10
/* 0238 */ subu   $t5, $v0, $a2
/* 023C */ bgez   $v0, .L250
/* 0240 */ cvt.s.w $f6, $f10
/* 0244 */ mtc1   $at, $f4
/* 0248 */ nop
/* 024C */ add.s  $f6, $f6, $f4
.L250:
/* 0250 */ c.lt.s $f0, $f6
/* 0254 */ nop
/* 0258 */ bc1fl  .L348
/* 025C */ lhu    $v0, 0x4($a0)
/* 0260 */ mtc1   $t5, $f10
/* 0264 */ sub.s  $f8, $f0, $f2
/* 0268 */ lui    $at, 0x4F00
/* 026C */ cvt.s.w $f4, $f10
/* 0270 */ div.s  $f12, $f8, $f4
/* 0274 */ c.lt.s $f12, $f20
/* 0278 */ nop
/* 027C */ bc1fl  .L290
/* 0280 */ c.lt.s $f24, $f12
/* 0284 */ b      .L2A0
/* 0288 */ mov.s  $f12, $f20
/* 028C */ c.lt.s $f24, $f12
.L290:
/* 0290 */ nop
/* 0294 */ bc1f   .L2A0
/* 0298 */ nop
/* 029C */ mov.s  $f12, $f24
.L2A0:
/* 02A0 */ mul.s  $f6, $f12, $f22
/* 02A4 */ addiu  $v0, $zero, 0x1
/* 02A8 */ cfc1   $t6, $31
/* 02AC */ ctc1   $v0, $31
/* 02B0 */ nop
/* 02B4 */ cvt.w.s $f10, $f6
/* 02B8 */ cfc1   $v0, $31
/* 02BC */ nop
/* 02C0 */ andi   $v0, $v0, 0x78
/* 02C4 */ beql   $v0, $zero, .L32C
/* 02C8 */ mfc1   $v0, $f10
/* 02CC */ mtc1   $at, $f10
/* 02D0 */ addiu  $v0, $zero, 0x1
/* 02D4 */ sub.s  $f10, $f6, $f10
/* 02D8 */ ctc1   $v0, $31
/* 02DC */ nop
/* 02E0 */ cvt.w.s $f10, $f10
/* 02E4 */ cfc1   $v0, $31
/* 02E8 */ nop
/* 02EC */ andi   $v0, $v0, 0x78
/* 02F0 */ bnel   $v0, $zero, .L318
/* 02F4 */ addiu  $v0, $zero, -0x1
/* 02F8 */ mfc1   $v0, $f10
/* 02FC */ lui    $at, 0x8000
/* 0300 */ ctc1   $t6, $31
/* 0304 */ or     $v0, $v0, $at
/* 0308 */ andi   $t7, $v0, 0xFF
/* 030C */ b      .L488
/* 0310 */ or     $v0, $t7, $zero
.L314:
/* 0314 */ addiu  $v0, $zero, -0x1
.L318:
/* 0318 */ andi   $t7, $v0, 0xFF
/* 031C */ ctc1   $t6, $31
/* 0320 */ b      .L488
/* 0324 */ or     $v0, $t7, $zero
/* 0328 */ mfc1   $v0, $f10
.L32C:
/* 032C */ nop
/* 0330 */ bltz   $v0, .L314
/* 0334 */ andi   $t7, $v0, 0xFF
/* 0338 */ ctc1   $t6, $31
/* 033C */ b      .L488
/* 0340 */ or     $v0, $t7, $zero
/* 0344 */ lhu    $v0, 0x4($a0)
.L348:
/* 0348 */ lui    $at, 0x4F80
/* 034C */ mtc1   $v0, $f8
/* 0350 */ bgez   $v0, .L364
/* 0354 */ cvt.s.w $f14, $f8
/* 0358 */ mtc1   $at, $f4
/* 035C */ nop
/* 0360 */ add.s  $f14, $f14, $f4
.L364:
/* 0364 */ c.lt.s $f0, $f14
/* 0368 */ nop
/* 036C */ bc1fl  .L380
/* 0370 */ lhu    $a2, 0x6($a0)
/* 0374 */ b      .L488
/* 0378 */ addiu  $v0, $zero, 0xFF
/* 037C */ lhu    $a2, 0x6($a0)
.L380:
/* 0380 */ lui    $at, 0x4F80
/* 0384 */ mtc1   $a2, $f6
/* 0388 */ subu   $t8, $a2, $v0
/* 038C */ bgez   $a2, .L3A0
/* 0390 */ cvt.s.w $f10, $f6
/* 0394 */ mtc1   $at, $f8
/* 0398 */ nop
/* 039C */ add.s  $f10, $f10, $f8
.L3A0:
/* 03A0 */ c.lt.s $f0, $f10
/* 03A4 */ nop
/* 03A8 */ bc1fl  .L488
/* 03AC */ or     $v0, $zero, $zero
/* 03B0 */ mtc1   $t8, $f6
/* 03B4 */ sub.s  $f4, $f0, $f14
/* 03B8 */ lui    $at, 0x4F00
/* 03BC */ cvt.s.w $f8, $f6
/* 03C0 */ div.s  $f12, $f4, $f8
/* 03C4 */ c.lt.s $f12, $f20
/* 03C8 */ nop
/* 03CC */ bc1fl  .L3E0
/* 03D0 */ c.lt.s $f24, $f12
/* 03D4 */ b      .L3F0
/* 03D8 */ mov.s  $f12, $f20
/* 03DC */ c.lt.s $f24, $f12
.L3E0:
/* 03E0 */ nop
/* 03E4 */ bc1f   .L3F0
/* 03E8 */ nop
/* 03EC */ mov.s  $f12, $f24
.L3F0:
/* 03F0 */ mul.s  $f10, $f12, $f22
/* 03F4 */ addiu  $t5, $zero, 0x1
/* 03F8 */ cfc1   $t9, $31
/* 03FC */ ctc1   $t5, $31
/* 0400 */ nop
/* 0404 */ cvt.w.s $f6, $f10
/* 0408 */ cfc1   $t5, $31
/* 040C */ nop
/* 0410 */ andi   $t5, $t5, 0x78
/* 0414 */ beql   $t5, $zero, .L464
/* 0418 */ mfc1   $t5, $f6
/* 041C */ mtc1   $at, $f6
/* 0420 */ addiu  $t5, $zero, 0x1
/* 0424 */ sub.s  $f6, $f10, $f6
/* 0428 */ ctc1   $t5, $31
/* 042C */ nop
/* 0430 */ cvt.w.s $f6, $f6
/* 0434 */ cfc1   $t5, $31
/* 0438 */ nop
/* 043C */ andi   $t5, $t5, 0x78
/* 0440 */ bnez   $t5, .L458
/* 0444 */ nop
/* 0448 */ mfc1   $t5, $f6
/* 044C */ lui    $at, 0x8000
/* 0450 */ b      .L470
/* 0454 */ or     $t5, $t5, $at
.L458:
/* 0458 */ b      .L470
/* 045C */ addiu  $t5, $zero, -0x1
/* 0460 */ mfc1   $t5, $f6
.L464:
/* 0464 */ nop
/* 0468 */ bltz   $t5, .L458
/* 046C */ nop
.L470:
/* 0470 */ subu   $v0, $t4, $t5
/* 0474 */ andi   $t7, $v0, 0xFF
/* 0478 */ ctc1   $t9, $31
/* 047C */ b      .L488
/* 0480 */ or     $v0, $t7, $zero
/* 0484 */ or     $v0, $zero, $zero
.L488:
/* 0488 */ sb     $v0, 0xB($a0)
/* 048C */ lwc1   $f0, 0x0($t0)
/* 0490 */ c.le.s $f2, $f0
/* 0494 */ nop
/* 0498 */ bc1fl  .L52C
/* 049C */ lbu    $v0, 0x0($a3)
/* 04A0 */ lhu    $t8, 0x6($a0)
/* 04A4 */ lui    $at, 0x4F80
/* 04A8 */ mtc1   $t8, $f4
/* 04AC */ bgez   $t8, .L4C0
/* 04B0 */ cvt.s.w $f8, $f4
/* 04B4 */ mtc1   $at, $f10
/* 04B8 */ nop
/* 04BC */ add.s  $f8, $f8, $f10
.L4C0:
/* 04C0 */ c.le.s $f0, $f8
/* 04C4 */ nop
/* 04C8 */ bc1fl  .L52C
/* 04CC */ lbu    $v0, 0x0($a3)
/* 04D0 */ lbu    $t9, 0x0($a3)
/* 04D4 */ lui    $at, 0x4F80
/* 04D8 */ multu  $t9, $t3
/* 04DC */ mflo   $t5
/* 04E0 */ addu   $t6, $t2, $t5
/* 04E4 */ lhu    $t7, 0x90($t6)
/* 04E8 */ mtc1   $t7, $f6
/* 04EC */ bgez   $t7, .L500
/* 04F0 */ cvt.s.w $f4, $f6
/* 04F4 */ mtc1   $at, $f10
/* 04F8 */ nop
/* 04FC */ add.s  $f4, $f4, $f10
.L500:
/* 0500 */ c.le.s $f4, $f0
/* 0504 */ nop
/* 0508 */ bc1fl  .L52C
/* 050C */ lbu    $v0, 0x0($a3)
/* 0510 */ lwc1   $f6, 0x0($t1)
/* 0514 */ lwc1   $f8, 0xC($a0)
/* 0518 */ div.s  $f10, $f6, $f16
/* 051C */ mul.s  $f4, $f10, $f18
/* 0520 */ add.s  $f6, $f8, $f4
/* 0524 */ swc1   $f6, 0xC($a0)
/* 0528 */ lbu    $v0, 0x0($a3)
.L52C:
/* 052C */ addiu  $v1, $v1, 0x1
/* 0530 */ addiu  $a1, $a1, 0x10
/* 0534 */ multu  $v0, $t3
/* 0538 */ mflo   $t8
/* 053C */ addu   $t9, $t2, $t8
/* 0540 */ lbu    $t5, 0x94($t9)
/* 0544 */ slt    $at, $v1, $t5
/* 0548 */ bnel   $at, $zero, .L1D8
/* 054C */ sll    $t8, $v0, 2
.L550:
/* 0550 */ or     $v0, $zero, $zero
.L554:
/* 0554 */ ldc1   $f20, 0x8($sp)
/* 0558 */ ldc1   $f22, 0x10($sp)
/* 055C */ ldc1   $f24, 0x18($sp)
/* 0560 */ jr     $ra
/* 0564 */ addiu  $sp, $sp, 0x20

# does nothing
# export 1
glabel menuCreditsEmptyExport1
/* 0568 */ jr     $ra
/* 056C */ nop

# Draws the open page.
# export 2
glabel menuCreditsDraw
/* 0570 */ lui    $gp, 0x0
/* 0574 */ ori    $gp, $gp, 0x0
/* 0578 */ nop
/* 057C */ addiu  $sp, $sp, -0x48
/* 0580 */ sw     $s1, 0x28($sp)
/* 0584 */ lw     $s1, GOT_bss($gp)
/* 0588 */ sw     $ra, 0x44($sp)
/* 058C */ sw     $gp, 0x40($sp)
/* 0590 */ sw     $s6, 0x3C($sp)
/* 0594 */ sw     $s5, 0x38($sp)
/* 0598 */ sw     $s4, 0x34($sp)
/* 059C */ sw     $s3, 0x30($sp)
/* 05A0 */ sw     $s2, 0x2C($sp)
/* 05A4 */ sw     $s0, 0x24($sp)
/* 05A8 */ sw     $a0, 0x48($sp)
/* 05AC */ sw     $a1, 0x4C($sp)
/* 05B0 */ sw     $a2, 0x50($sp)
/* 05B4 */ addiu  $s1, $s1, %lo(bss_4)
/* 05B8 */ lbu    $t6, 0x0($s1)
/* 05BC */ addiu  $at, $zero, 0xA
/* 05C0 */ beql   $t6, $at, .L890
/* 05C4 */ lw     $ra, 0x44($sp)
/* 05C8 */ lw     $t9, GOT_viGetSize($gp)
/* 05CC */ jalr   $t9
/* 05D0 */ nop
/* 05D4 */ lw     $gp, 0x40($sp)
/* 05D8 */ or     $s0, $v0, $zero
/* 05DC */ lw     $t9, GOT_viGetSize($gp)
/* 05E0 */ jalr   $t9
/* 05E4 */ nop
/* 05E8 */ lw     $gp, 0x40($sp)
/* 05EC */ srl    $t7, $v0, 16
/* 05F0 */ sw     $t7, 0x10($sp)
/* 05F4 */ lw     $t9, GOT_fontSetWindowCoords($gp)
/* 05F8 */ addiu  $a0, $zero, 0x1
/* 05FC */ or     $a1, $zero, $zero
/* 0600 */ or     $a2, $zero, $zero
/* 0604 */ jalr   $t9
/* 0608 */ andi   $a3, $s0, 0xFFFF
/* 060C */ lw     $gp, 0x40($sp)
/* 0610 */ addiu  $a0, $zero, 0x1
/* 0614 */ lw     $t9, GOT_fontClearWindow($gp)
/* 0618 */ jalr   $t9
/* 061C */ nop
/* 0620 */ lw     $gp, 0x40($sp)
/* 0624 */ addiu  $a0, $zero, 0x1
/* 0628 */ addiu  $a1, $zero, 0x1
/* 062C */ lw     $t9, GOT_fontSetWindowFont($gp)
/* 0630 */ jalr   $t9
/* 0634 */ nop
/* 0638 */ lbu    $t0, 0x0($s1)
/* 063C */ lw     $gp, 0x40($sp)
/* 0640 */ lw     $a0, 0x48($sp)
/* 0644 */ bnez   $t0, .L6A0
/* 0648 */ sll    $t1, $t0, 2
/* 064C */ sll    $t8, $t0, 2
/* 0650 */ lw     $s6, GOT_data($gp)
/* 0654 */ addu   $t8, $t8, $t0
/* 0658 */ sll    $t8, $t8, 2
/* 065C */ subu   $t8, $t8, $t0
/* 0660 */ sll    $t8, $t8, 3
/* 0664 */ addiu  $s6, $s6, %lo(data_0)
/* 0668 */ addu   $s0, $s6, $t8
/* 066C */ sw     $zero, 0x10($sp)
/* 0670 */ sw     $zero, 0x14($sp)
/* 0674 */ lbu    $t9, 0xB($s0)
/* 0678 */ lw     $a1, GOT_bss($gp)
/* 067C */ sw     $zero, 0x1C($sp)
/* 0680 */ sw     $t9, 0x18($sp)
/* 0684 */ lw     $t9, GOT_texDrawRectWhole($gp)
/* 0688 */ addiu  $a2, $zero, 0x2D
/* 068C */ addiu  $a3, $zero, 0x4C
/* 0690 */ jalr   $t9
/* 0694 */ lw     $a1, %lo(bss_0)($a1)
/* 0698 */ b      .L870
/* 069C */ lw     $gp, 0x40($sp)
.L6A0:
/* 06A0 */ lw     $s6, GOT_data($gp)
/* 06A4 */ addu   $t1, $t1, $t0
/* 06A8 */ sll    $t1, $t1, 2
/* 06AC */ subu   $t1, $t1, $t0
/* 06B0 */ sll    $t1, $t1, 3
/* 06B4 */ addiu  $s6, $s6, %lo(data_0)
/* 06B8 */ addu   $t2, $s6, $t1
/* 06BC */ lbu    $a0, 0x94($t2)
/* 06C0 */ blez   $a0, .L870
/* 06C4 */ nop
/* 06C8 */ lw     $s5, GOT_bss($gp)
/* 06CC */ or     $s4, $zero, $zero
/* 06D0 */ addiu  $s5, $s5, %lo(bss_8)
/* 06D4 */ sll    $t3, $t0, 2
.L6D8:
/* 06D8 */ addu   $t3, $t3, $t0
/* 06DC */ sll    $t3, $t3, 2
/* 06E0 */ subu   $t3, $t3, $t0
/* 06E4 */ sll    $t3, $t3, 3
/* 06E8 */ addu   $t4, $s6, $t3
/* 06EC */ addu   $s0, $t4, $s4
/* 06F0 */ lbu    $v0, 0xB($s0)
/* 06F4 */ bnel   $v0, $zero, .L708
/* 06F8 */ lb     $t5, 0xA($s0)
/* 06FC */ b      .L860
/* 0700 */ sll    $v1, $a0, 4
/* 0704 */ lb     $t5, 0xA($s0)
.L708:
/* 0708 */ addiu  $a0, $zero, 0x1
/* 070C */ addiu  $a1, $zero, 0x98
/* 0710 */ bnez   $t5, .L74C
/* 0714 */ addiu  $a2, $zero, 0x9F
/* 0718 */ lw     $t9, GOT_fontSetWindowTextColour($gp)
/* 071C */ addiu  $t6, $zero, 0xFF
/* 0720 */ sw     $t6, 0x10($sp)
/* 0724 */ addiu  $a0, $zero, 0x1
/* 0728 */ addiu  $a1, $zero, 0xFF
/* 072C */ addiu  $a2, $zero, 0xFF
/* 0730 */ addiu  $a3, $zero, 0xFF
/* 0734 */ sw     $v0, 0x14($sp)
/* 0738 */ or     $s2, $zero, $zero
/* 073C */ jalr   $t9
/* 0740 */ addiu  $s3, $zero, 0x13
/* 0744 */ b      .L770
/* 0748 */ lw     $gp, 0x40($sp)
.L74C:
/* 074C */ lw     $t9, GOT_fontSetWindowTextColour($gp)
/* 0750 */ addiu  $t7, $zero, 0xFF
/* 0754 */ sw     $t7, 0x10($sp)
/* 0758 */ addiu  $a3, $zero, 0xBA
/* 075C */ sw     $v0, 0x14($sp)
/* 0760 */ addiu  $s2, $zero, 0x1
/* 0764 */ jalr   $t9
/* 0768 */ addiu  $s3, $zero, 0x12B
/* 076C */ lw     $gp, 0x40($sp)
.L770:
/* 0770 */ lb     $s1, 0x9($s0)
/* 0774 */ lw     $t9, GOT_fontSetWindowSpacing($gp)
/* 0778 */ addiu  $a0, $zero, 0x1
/* 077C */ addiu  $s1, $s1, -0x1
/* 0780 */ sll    $t8, $s1, 4
/* 0784 */ addiu  $s1, $t8, 0x35
/* 0788 */ jalr   $t9
/* 078C */ lw     $a1, 0xC($s0)
/* 0790 */ lw     $t9, 0x0($s5)
/* 0794 */ lw     $gp, 0x40($sp)
/* 0798 */ lb     $t2, 0x8($s0)
/* 079C */ lw     $t1, 0x8($t9)
/* 07A0 */ lw     $t9, GOT_fontAddText($gp)
/* 07A4 */ sll    $t3, $t2, 2
/* 07A8 */ addu   $t4, $t1, $t3
/* 07AC */ lw     $a3, 0x0($t4)
/* 07B0 */ addiu  $t5, $zero, 0x1
/* 07B4 */ sw     $t5, 0x10($sp)
/* 07B8 */ sw     $s2, 0x14($sp)
/* 07BC */ addiu  $a0, $zero, 0x1
/* 07C0 */ or     $a1, $s3, $zero
/* 07C4 */ jalr   $t9
/* 07C8 */ or     $a2, $s1, $zero
/* 07CC */ lw     $gp, 0x40($sp)
/* 07D0 */ addiu  $t6, $zero, 0xFF
/* 07D4 */ sw     $t6, 0x10($sp)
/* 07D8 */ lw     $t9, GOT_fontSetWindowTextColour($gp)
/* 07DC */ lbu    $t7, 0xB($s0)
/* 07E0 */ addiu  $a0, $zero, 0x1
/* 07E4 */ or     $a1, $zero, $zero
/* 07E8 */ or     $a2, $zero, $zero
/* 07EC */ or     $a3, $zero, $zero
/* 07F0 */ jalr   $t9
/* 07F4 */ sw     $t7, 0x14($sp)
/* 07F8 */ lw     $t8, 0x0($s5)
/* 07FC */ lb     $t2, 0x8($s0)
/* 0800 */ lw     $gp, 0x40($sp)
/* 0804 */ lw     $t9, 0x8($t8)
/* 0808 */ sll    $t1, $t2, 2
/* 080C */ addiu  $t4, $zero, 0x2
/* 0810 */ addu   $t3, $t9, $t1
/* 0814 */ lw     $t9, GOT_fontAddText($gp)
/* 0818 */ lw     $a3, 0x0($t3)
/* 081C */ sw     $s2, 0x14($sp)
/* 0820 */ sw     $t4, 0x10($sp)
/* 0824 */ addiu  $a0, $zero, 0x1
/* 0828 */ addiu  $a1, $s3, -0x2
/* 082C */ jalr   $t9
/* 0830 */ addiu  $a2, $s1, -0x2
/* 0834 */ lw     $gp, 0x40($sp)
/* 0838 */ lw     $t0, GOT_bss($gp)
/* 083C */ lbu    $t0, %lo(bss_4)($t0)
/* 0840 */ sll    $t5, $t0, 2
/* 0844 */ addu   $t5, $t5, $t0
/* 0848 */ sll    $t5, $t5, 2
/* 084C */ subu   $t5, $t5, $t0
/* 0850 */ sll    $t5, $t5, 3
/* 0854 */ addu   $t6, $s6, $t5
/* 0858 */ lbu    $a0, 0x94($t6)
/* 085C */ sll    $v1, $a0, 4
.L860:
/* 0860 */ addiu  $s4, $s4, 0x10
/* 0864 */ slt    $at, $s4, $v1
/* 0868 */ bnel   $at, $zero, .L6D8
/* 086C */ sll    $t3, $t0, 2
.L870:
/* 0870 */ lw     $t9, GOT_fontDrawWindow($gp)
/* 0874 */ lw     $a0, 0x48($sp)
/* 0878 */ or     $a1, $zero, $zero
/* 087C */ or     $a2, $zero, $zero
/* 0880 */ jalr   $t9
/* 0884 */ addiu  $a3, $zero, 0x1
/* 0888 */ lw     $gp, 0x40($sp)
/* 088C */ lw     $ra, 0x44($sp)
.L890:
/* 0890 */ lw     $s0, 0x24($sp)
/* 0894 */ lw     $s1, 0x28($sp)
/* 0898 */ lw     $s2, 0x2C($sp)
/* 089C */ lw     $s3, 0x30($sp)
/* 08A0 */ lw     $s4, 0x34($sp)
/* 08A4 */ lw     $s5, 0x38($sp)
/* 08A8 */ lw     $s6, 0x3C($sp)
/* 08AC */ jr     $ra
/* 08B0 */ addiu  $sp, $sp, 0x48
/* 08B4 */ nop
/* 08B8 */ nop
/* 08BC */ nop

dll_data
data_0:
    .word 0x008000D8
    .word 0x02180230
    .word 0xFF000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x02180230
    .word 0x01000000
    .word 0x03380360
    .word 0x041C0458
    .word 0x00080000
    .word 0x00000000
    .word 0x03380360
    .word 0x041C0458
    .word 0x01090100
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x041C0458
    .word 0x02000000
    .word 0x04B004D8
    .word 0x075C0798
    .word 0x02010000
    .word 0x00000000
    .word 0x04B004D8
    .word 0x05BC05F4
    .word 0x03020100
    .word 0x00000000
    .word 0x04D80500
    .word 0x05F60630
    .word 0x04030100
    .word 0x00000000
    .word 0x05000528
    .word 0x0632066C
    .word 0x05040100
    .word 0x00000000
    .word 0x05280550
    .word 0x066C06A8
    .word 0x06050100
    .word 0x00000000
    .word 0x05500578
    .word 0x06A806E4
    .word 0x07060100
    .word 0x00000000
    .word 0x057805A0
    .word 0x06E20720
    .word 0x08070100
    .word 0x00000000
    .word 0x05A005CA
    .word 0x0720075C
    .word 0x09080100
    .word 0x00000000
    .word 0x05CA05F6
    .word 0x075C0798
    .word 0x0A090100
    .word 0x00000000
    .word 0x075C0798
    .word 0x09000000
    .word 0x07EE0816
    .word 0x09E00A1C
    .word 0x0B060000
    .word 0x00000000
    .word 0x07EE0816
    .word 0x096E09A4
    .word 0x0C070100
    .word 0x00000000
    .word 0x0816083E
    .word 0x09A609E0
    .word 0x0D080100
    .word 0x00000000
    .word 0x083E0866
    .word 0x09E00A1C
    .word 0x0E090100
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x09E00A1C
    .word 0x04000000
    .word 0x0BA60BCC
    .word 0x0DF40E30
    .word 0x0F010000
    .word 0x00000000
    .word 0x0BA60BCC
    .word 0x0D060D40
    .word 0x10020100
    .word 0x00000000
    .word 0x0BCE0BF6
    .word 0x0D3E0D7C
    .word 0x11030100
    .word 0x00000000
    .word 0x0BF60C1E
    .word 0x0D7C0DB8
    .word 0x12040100
    .word 0x00000000
    .word 0x0C1E0C46
    .word 0x0DB80DF4
    .word 0x13050100
    .word 0x00000000
    .word 0x0C460C70
    .word 0x0DF40E30
    .word 0x14060100
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x0DF40E30
    .word 0x06000000
    .word 0x0EC80EF0
    .word 0x111A1156
    .word 0x15030000
    .word 0x00000000
    .word 0x0EC80EF0
    .word 0x105C10A2
    .word 0x16040100
    .word 0x00000000
    .word 0x0EF00F18
    .word 0x109E10DE
    .word 0x17050100
    .word 0x00000000
    .word 0x0F180F40
    .word 0x10DC111A
    .word 0x18060100
    .word 0x00000000
    .word 0x0F400F6A
    .word 0x111A1156
    .word 0x19070100
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x111A1156
    .word 0x05000000
    .word 0x11BC11E4
    .word 0x1352138E
    .word 0x1A070000
    .word 0x00000000
    .word 0x11BC11E4
    .word 0x13101352
    .word 0x1B080100
    .word 0x00000000
    .word 0x11E4120E
    .word 0x1352138E
    .word 0x1C090100
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x1352138E
    .word 0x03000000
    .word 0x13E6140E
    .word 0x14C41500
    .word 0x1D010000
    .word 0x00000000
    .word 0x13E6140E
    .word 0x14C41500
    .word 0x1E020100
    .word 0x00000000
    .word 0x14A414CC
    .word 0x158C15C8
    .word 0x1F030000
    .word 0x00000000
    .word 0x14A414CC
    .word 0x158C15C8
    .word 0x20040100
    .word 0x00000000
    .word 0x156E1596
    .word 0x16381672
    .word 0x21050000
    .word 0x00000000
    .word 0x156E1596
    .word 0x16381672
    .word 0x22060100
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x16381672
    .word 0x06000000
    .word 0x178E17B6
    .word 0x19441980
    .word 0x23060000
    .word 0x00000000
    .word 0x178E17B6
    .word 0x18C41908
    .word 0x24070100
    .word 0x00000000
    .word 0x17B617DE
    .word 0x19061944
    .word 0x25080100
    .word 0x00000000
    .word 0x17DE1806
    .word 0x19441980
    .word 0x26090100
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x19441980
    .word 0x04000000
    .word 0x1A6E1A96
    .word 0x1C7A1CB6
    .word 0x27080000
    .word 0x00000000
    .word 0x1A6E1A96
    .word 0x1C7A1CB6
    .word 0x28090100
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x1C7A1CB6
    .word 0x02000000

dll_bss
bss_0: .space 0x4
bss_4: .space 0x4
bss_8: .space 0x4
bss_C: .space 0x4
