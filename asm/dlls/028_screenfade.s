# DLL 28 (id 0x1C): screenfade (fades the picture to and from a colour; gameInit loads it first)
# text 0x16B0, rodata 0x0, data 0x0, bss 0x10
.include "dll.inc"

dll_header 6, 1, 0
dll_ctor   screenfade_ctor
dll_dtor   screenfade_dtor
dll_export screenfadeUpdate  # 0
dll_export screenfadeOut  # 1
dll_export screenfadeIn  # 2
dll_export screenfadeInFrom  # 3
dll_export screenfadeIsFinished  # 4
dll_export screenfadeGetOpacity  # 5
dll_header_end

dll_got
got_import objGetPlayer, 0x10
got_import gDLL_screenfade, 0x14
got_import D_8008C958, 0x18
got_import camGetViewArea, 0x1C
got_import dlSetCombine, 0x20
got_import dlSetOtherMode, 0x24
got_import dlSetPrimColour, 0x28
got_import D_80092A90, 0x2C
got_import camSetScissor, 0x30
dll_gp_relocs
    .word screenfade_ctor
    .word screenfadeUpdate
    .word screenfadeOut
    .word screenfadeIn
    .word screenfadeInFrom
    .word screenfadeGetOpacity
    .word screenfadeIsFinished
    .word screenfadeDrawBlack
    .word screenfadeDrawColour
    .word screenfadeDrawCross
dll_data_relocs
dll_got_end

dll_text

glabel screenfade_ctor
/* 0000 */ lui    $gp, 0x0
/* 0004 */ ori    $gp, $gp, 0x0
/* 0008 */ nop
/* 000C */ mtc1   $zero, $f0
/* 0010 */ sw     $a0, 0x0($sp)
/* 0014 */ lw     $at, GOT_bss($gp)
/* 0018 */ swc1   $f0, %lo(bss_0)($at)
/* 001C */ lw     $at, GOT_bss($gp)
/* 0020 */ swc1   $f0, %lo(bss_4)($at)
/* 0024 */ lw     $at, GOT_bss($gp)
/* 0028 */ swc1   $f0, %lo(bss_8)($at)
/* 002C */ lw     $at, GOT_bss($gp)
/* 0030 */ sb     $zero, %lo(bss_C)($at)
/* 0034 */ lw     $at, GOT_bss($gp)
/* 0038 */ sb     $zero, %lo(bss_D)($at)
/* 003C */ lw     $at, GOT_bss($gp)
/* 0040 */ sb     $zero, %lo(bss_E)($at)
/* 0044 */ jr     $ra
/* 0048 */ nop

glabel screenfade_dtor
/* 004C */ sw     $a0, 0x0($sp)
/* 0050 */ jr     $ra
/* 0054 */ nop

# Per frame: changes the opacity and draws one of four kinds. Fades back after 180 frames of a dark screen.
# export 0
glabel screenfadeUpdate
/* 0058 */ lui    $gp, 0x0
/* 005C */ ori    $gp, $gp, 0x0
/* 0060 */ nop
/* 0064 */ lw     $v1, GOT_bss($gp)
/* 0068 */ addiu  $sp, $sp, -0x28
/* 006C */ sw     $ra, 0x24($sp)
/* 0070 */ sw     $gp, 0x20($sp)
/* 0074 */ addiu  $v1, $v1, %lo(bss_E)
/* 0078 */ lbu    $v0, 0x0($v1)
/* 007C */ beqz   $v0, .L8C
/* 0080 */ addiu  $t6, $v0, -0x1
/* 0084 */ b      .L1CC
/* 0088 */ sb     $t6, 0x0($v1)
.L8C:
/* 008C */ lw     $v1, GOT_bss($gp)
/* 0090 */ lui    $at, 0x4334
/* 0094 */ mtc1   $at, $f6
/* 0098 */ addiu  $v1, $v1, %lo(bss_8)
/* 009C */ lwc1   $f4, 0x0($v1)
/* 00A0 */ sw     $a0, 0x28($sp)
/* 00A4 */ sw     $a1, 0x2C($sp)
/* 00A8 */ c.le.s $f6, $f4
/* 00AC */ nop
/* 00B0 */ bc1f   .L12C
/* 00B4 */ nop
/* 00B8 */ lw     $t9, GOT_objGetPlayer($gp)
/* 00BC */ sw     $a0, 0x28($sp)
/* 00C0 */ sw     $a1, 0x2C($sp)
/* 00C4 */ jalr   $t9
/* 00C8 */ sw     $a2, 0x30($sp)
/* 00CC */ lw     $gp, 0x20($sp)
/* 00D0 */ lw     $a2, 0x30($sp)
/* 00D4 */ lw     $v1, GOT_bss($gp)
/* 00D8 */ beqz   $v0, .LF0
/* 00DC */ addiu  $v1, $v1, %lo(bss_8)
/* 00E0 */ lhu    $t7, 0xB0($v0)
/* 00E4 */ andi   $t8, $t7, 0x1000
/* 00E8 */ bnez   $t8, .L12C
/* 00EC */ nop
.LF0:
/* 00F0 */ lw     $t9, GOT_gDLL_screenfade($gp)
/* 00F4 */ sw     $a2, 0x30($sp)
/* 00F8 */ addiu  $a0, $zero, 0x1E
/* 00FC */ lw     $t9, 0x0($t9)
/* 0100 */ addiu  $a1, $zero, 0x1
/* 0104 */ lw     $t0, 0x0($t9)
/* 0108 */ lw     $t9, 0xC($t0)  # gDLL_screenfade[2]
/* 010C */ jalr   $t9
/* 0110 */ nop
/* 0114 */ lw     $gp, 0x20($sp)
/* 0118 */ mtc1   $zero, $f12
/* 011C */ lw     $a2, 0x30($sp)
/* 0120 */ lw     $v1, GOT_bss($gp)
/* 0124 */ addiu  $v1, $v1, %lo(bss_8)
/* 0128 */ swc1   $f12, 0x0($v1)
.L12C:
/* 012C */ lw     $at, GOT_D_8008C958($gp)
/* 0130 */ lw     $v0, GOT_bss($gp)
/* 0134 */ mtc1   $zero, $f12
/* 0138 */ lwc1   $f2, 0x0($at)
/* 013C */ lw     $at, GOT_bss($gp)
/* 0140 */ addiu  $v0, $v0, %lo(bss_0)
/* 0144 */ lwc1   $f8, 0x0($v0)
/* 0148 */ lwc1   $f10, %lo(bss_4)($at)
/* 014C */ lw     $a0, 0x28($sp)
/* 0150 */ lw     $a1, 0x2C($sp)
/* 0154 */ mul.s  $f16, $f10, $f2
/* 0158 */ add.s  $f18, $f8, $f16
/* 015C */ swc1   $f18, 0x0($v0)
/* 0160 */ lwc1   $f0, 0x0($v0)
/* 0164 */ c.lt.s $f0, $f12
/* 0168 */ nop
/* 016C */ bc1fl  .L18C
/* 0170 */ lui    $at, 0x437F
/* 0174 */ lw     $at, GOT_bss($gp)
/* 0178 */ swc1   $f12, 0x0($v0)
/* 017C */ addiu  $t1, $zero, 0x1
/* 0180 */ b      .L284
/* 0184 */ sb     $t1, %lo(bss_D)($at)
/* 0188 */ lui    $at, 0x437F
.L18C:
/* 018C */ mtc1   $at, $f12
/* 0190 */ nop
/* 0194 */ c.lt.s $f12, $f0
/* 0198 */ nop
/* 019C */ bc1f   .L1C4
/* 01A0 */ nop
/* 01A4 */ lw     $at, GOT_bss($gp)
/* 01A8 */ swc1   $f12, 0x0($v0)
/* 01AC */ addiu  $t2, $zero, 0x1
/* 01B0 */ sb     $t2, %lo(bss_D)($at)
/* 01B4 */ lwc1   $f4, 0x0($v1)
/* 01B8 */ add.s  $f6, $f4, $f2
/* 01BC */ b      .L1CC
/* 01C0 */ swc1   $f6, 0x0($v1)
.L1C4:
/* 01C4 */ lw     $at, GOT_bss($gp)
/* 01C8 */ sb     $zero, %lo(bss_D)($at)
.L1CC:
/* 01CC */ lw     $v0, GOT_bss($gp)
/* 01D0 */ addiu  $at, $zero, 0x1
/* 01D4 */ lbu    $v0, %lo(bss_C)($v0)
/* 01D8 */ beq    $v0, $at, .L208
/* 01DC */ addiu  $at, $zero, 0x2
/* 01E0 */ beq    $v0, $at, .L220
/* 01E4 */ addiu  $a3, $zero, 0xFF
/* 01E8 */ addiu  $at, $zero, 0x3
/* 01EC */ beq    $v0, $at, .L244
/* 01F0 */ addiu  $a3, $zero, 0xFF
/* 01F4 */ addiu  $at, $zero, 0x4
/* 01F8 */ beq    $v0, $at, .L268
/* 01FC */ nop
/* 0200 */ b      .L288
/* 0204 */ lw     $ra, 0x24($sp)
.L208:
/* 0208 */ lw     $t9, GOT_text($gp)
/* 020C */ addiu  $t9, $t9, %lo(screenfadeDrawBlack)
/* 0210 */ jalr   $t9
/* 0214 */ nop
/* 0218 */ b      .L284
/* 021C */ lw     $gp, 0x20($sp)
.L220:
/* 0220 */ lw     $t9, GOT_text($gp)
/* 0224 */ addiu  $t3, $zero, 0xFF
/* 0228 */ addiu  $t4, $zero, 0xFF
/* 022C */ addiu  $t9, $t9, %lo(screenfadeDrawColour)
/* 0230 */ sw     $t4, 0x14($sp)
/* 0234 */ jalr   $t9
/* 0238 */ sw     $t3, 0x10($sp)
/* 023C */ b      .L284
/* 0240 */ lw     $gp, 0x20($sp)
.L244:
/* 0244 */ lw     $t9, GOT_text($gp)
/* 0248 */ addiu  $t5, $zero, 0xFF
/* 024C */ addiu  $t6, $zero, 0xFF
/* 0250 */ addiu  $t9, $t9, %lo(screenfadeDrawCross)
/* 0254 */ sw     $t6, 0x14($sp)
/* 0258 */ jalr   $t9
/* 025C */ sw     $t5, 0x10($sp)
/* 0260 */ b      .L284
/* 0264 */ lw     $gp, 0x20($sp)
.L268:
/* 0268 */ lw     $t9, GOT_text($gp)
/* 026C */ addiu  $a3, $zero, 0xFF
/* 0270 */ sw     $zero, 0x10($sp)
/* 0274 */ addiu  $t9, $t9, %lo(screenfadeDrawColour)
/* 0278 */ jalr   $t9
/* 027C */ sw     $zero, 0x14($sp)
/* 0280 */ lw     $gp, 0x20($sp)
.L284:
/* 0284 */ lw     $ra, 0x24($sp)
.L288:
/* 0288 */ addiu  $sp, $sp, 0x28
/* 028C */ jr     $ra
/* 0290 */ nop

# Starts to cover the screen in n frames.
# export 1
glabel screenfadeOut
/* 0294 */ lui    $gp, 0x0
/* 0298 */ ori    $gp, $gp, 0x0
/* 029C */ nop
/* 02A0 */ lw     $v0, GOT_bss($gp)
/* 02A4 */ mtc1   $zero, $f0
/* 02A8 */ mtc1   $a0, $f16
/* 02AC */ addiu  $v0, $v0, %lo(bss_4)
/* 02B0 */ lwc1   $f4, 0x0($v0)
/* 02B4 */ lui    $at, 0x437F
/* 02B8 */ c.le.s $f4, $f0
/* 02BC */ nop
/* 02C0 */ bc1t   .L2E4
/* 02C4 */ nop
/* 02C8 */ mtc1   $at, $f6
/* 02CC */ lw     $at, GOT_bss($gp)
/* 02D0 */ lwc1   $f8, %lo(bss_0)($at)
/* 02D4 */ c.eq.s $f6, $f8
/* 02D8 */ nop
/* 02DC */ bc1fl  .L2F0
/* 02E0 */ cvt.s.w $f18, $f16
.L2E4:
/* 02E4 */ lw     $at, GOT_bss($gp)
/* 02E8 */ swc1   $f0, %lo(bss_0)($at)
/* 02EC */ cvt.s.w $f18, $f16
.L2F0:
/* 02F0 */ lui    $at, 0x4380
/* 02F4 */ mtc1   $at, $f10
/* 02F8 */ lw     $at, GOT_bss($gp)
/* 02FC */ div.s  $f4, $f10, $f18
/* 0300 */ swc1   $f4, 0x0($v0)
/* 0304 */ swc1   $f0, %lo(bss_8)($at)
/* 0308 */ lw     $at, GOT_bss($gp)
/* 030C */ sb     $a1, %lo(bss_C)($at)
/* 0310 */ lw     $at, GOT_bss($gp)
/* 0314 */ sb     $zero, %lo(bss_E)($at)
/* 0318 */ jr     $ra
/* 031C */ nop

# Starts to uncover the screen in n frames.
# export 2
glabel screenfadeIn
/* 0320 */ lui    $gp, 0x0
/* 0324 */ ori    $gp, $gp, 0x0
/* 0328 */ nop
/* 032C */ lw     $v0, GOT_bss($gp)
/* 0330 */ mtc1   $zero, $f0
/* 0334 */ mtc1   $a0, $f16
/* 0338 */ addiu  $v0, $v0, %lo(bss_4)
/* 033C */ lwc1   $f4, 0x0($v0)
/* 0340 */ c.le.s $f0, $f4
/* 0344 */ nop
/* 0348 */ bc1tl  .L368
/* 034C */ lui    $at, 0x437F
/* 0350 */ lw     $at, GOT_bss($gp)
/* 0354 */ lwc1   $f6, %lo(bss_0)($at)
/* 0358 */ c.eq.s $f0, $f6
/* 035C */ nop
/* 0360 */ bc1f   .L374
/* 0364 */ lui    $at, 0x437F
.L368:
/* 0368 */ mtc1   $at, $f8
/* 036C */ lw     $at, GOT_bss($gp)
/* 0370 */ swc1   $f8, %lo(bss_0)($at)
.L374:
/* 0374 */ cvt.s.w $f18, $f16
/* 0378 */ lui    $at, 0xC380
/* 037C */ mtc1   $at, $f10
/* 0380 */ lw     $at, GOT_bss($gp)
/* 0384 */ addiu  $t6, $zero, 0x1
/* 0388 */ div.s  $f4, $f10, $f18
/* 038C */ swc1   $f4, 0x0($v0)
/* 0390 */ swc1   $f0, %lo(bss_8)($at)
/* 0394 */ lw     $at, GOT_bss($gp)
/* 0398 */ sb     $a1, %lo(bss_C)($at)
/* 039C */ lw     $at, GOT_bss($gp)
/* 03A0 */ sb     $t6, %lo(bss_E)($at)
/* 03A4 */ jr     $ra
/* 03A8 */ nop

# As screenfadeIn, from a given opacity.
# export 3
glabel screenfadeInFrom
/* 03AC */ lui    $gp, 0x0
/* 03B0 */ ori    $gp, $gp, 0x0
/* 03B4 */ nop
/* 03B8 */ mtc1   $a2, $f12
/* 03BC */ lui    $at, 0x437F
/* 03C0 */ mtc1   $at, $f4
/* 03C4 */ lw     $at, GOT_bss($gp)
/* 03C8 */ mtc1   $a0, $f18
/* 03CC */ mul.s  $f6, $f12, $f4
/* 03D0 */ addiu  $t6, $zero, 0x1
/* 03D4 */ cvt.s.w $f4, $f18
/* 03D8 */ swc1   $f6, %lo(bss_0)($at)
/* 03DC */ lui    $at, 0x4380
/* 03E0 */ mtc1   $at, $f8
/* 03E4 */ lw     $at, GOT_bss($gp)
/* 03E8 */ mul.s  $f10, $f12, $f8
/* 03EC */ mtc1   $zero, $f8
/* 03F0 */ neg.s  $f16, $f10
/* 03F4 */ div.s  $f6, $f16, $f4
/* 03F8 */ swc1   $f6, %lo(bss_4)($at)
/* 03FC */ lw     $at, GOT_bss($gp)
/* 0400 */ swc1   $f8, %lo(bss_8)($at)
/* 0404 */ lw     $at, GOT_bss($gp)
/* 0408 */ sb     $a1, %lo(bss_C)($at)
/* 040C */ lw     $at, GOT_bss($gp)
/* 0410 */ sb     $t6, %lo(bss_E)($at)
/* 0414 */ jr     $ra
/* 0418 */ nop

# Returns the opacity.
# export 5
glabel screenfadeGetOpacity
/* 041C */ lui    $gp, 0x0
/* 0420 */ ori    $gp, $gp, 0x0
/* 0424 */ nop
/* 0428 */ lw     $at, GOT_bss($gp)
/* 042C */ lwc1   $f0, %lo(bss_0)($at)
/* 0430 */ jr     $ra
/* 0434 */ nop

# Is the fade at its end?
# export 4
glabel screenfadeIsFinished
/* 0438 */ lui    $gp, 0x0
/* 043C */ ori    $gp, $gp, 0x0
/* 0440 */ nop
/* 0444 */ lw     $v0, GOT_bss($gp)
/* 0448 */ lbu    $v0, %lo(bss_D)($v0)
/* 044C */ jr     $ra
/* 0450 */ nop

# Black rectangle over the view.
glabel screenfadeDrawBlack
/* 0454 */ lui    $gp, 0x0
/* 0458 */ ori    $gp, $gp, 0x0
/* 045C */ nop
/* 0460 */ addiu  $sp, $sp, -0x48
/* 0464 */ sw     $s0, 0x1C($sp)
/* 0468 */ or     $s0, $a0, $zero
/* 046C */ sw     $ra, 0x24($sp)
/* 0470 */ sw     $gp, 0x20($sp)
/* 0474 */ sw     $a1, 0x4C($sp)
/* 0478 */ sw     $a2, 0x50($sp)
/* 047C */ lw     $t9, GOT_camGetViewArea($gp)
/* 0480 */ addiu  $a0, $sp, 0x44
/* 0484 */ addiu  $a1, $sp, 0x40
/* 0488 */ addiu  $a2, $sp, 0x3C
/* 048C */ jalr   $t9
/* 0490 */ addiu  $a3, $sp, 0x38
/* 0494 */ lui    $at, 0x4080
/* 0498 */ mtc1   $at, $f0
/* 049C */ lw     $gp, 0x20($sp)
/* 04A0 */ lw     $v1, 0x0($s0)
/* 04A4 */ lui    $at, 0xED00
/* 04A8 */ addiu  $t6, $v1, 0x8
/* 04AC */ sw     $t6, 0x0($s0)
/* 04B0 */ lw     $t7, 0x44($sp)
/* 04B4 */ lw     $t3, 0x40($sp)
/* 04B8 */ mtc1   $t7, $f4
/* 04BC */ mtc1   $t3, $f16
/* 04C0 */ cvt.s.w $f6, $f4
/* 04C4 */ cvt.s.w $f18, $f16
/* 04C8 */ mul.s  $f8, $f6, $f0
/* 04CC */ nop
/* 04D0 */ mul.s  $f4, $f18, $f0
/* 04D4 */ trunc.w.s $f10, $f8
/* 04D8 */ trunc.w.s $f6, $f4
/* 04DC */ mfc1   $t9, $f10
/* 04E0 */ mfc1   $t5, $f6
/* 04E4 */ andi   $t0, $t9, 0xFFF
/* 04E8 */ sll    $t1, $t0, 12
/* 04EC */ or     $t2, $t1, $at
/* 04F0 */ andi   $t6, $t5, 0xFFF
/* 04F4 */ or     $t7, $t2, $t6
/* 04F8 */ sw     $t7, 0x0($v1)
/* 04FC */ lw     $t8, 0x3C($sp)
/* 0500 */ lw     $t4, 0x38($sp)
/* 0504 */ mtc1   $t8, $f8
/* 0508 */ mtc1   $t4, $f4
/* 050C */ lui    $t8, 0xFCFF
/* 0510 */ cvt.s.w $f10, $f8
/* 0514 */ ori    $t8, $t8, 0xFFFF
/* 0518 */ cvt.s.w $f6, $f4
/* 051C */ mul.s  $f16, $f10, $f0
/* 0520 */ nop
/* 0524 */ mul.s  $f8, $f6, $f0
/* 0528 */ trunc.w.s $f18, $f16
/* 052C */ trunc.w.s $f10, $f8
/* 0530 */ mfc1   $t0, $f18
/* 0534 */ mfc1   $t2, $f10
/* 0538 */ andi   $t1, $t0, 0xFFF
/* 053C */ sll    $t3, $t1, 12
/* 0540 */ andi   $t6, $t2, 0xFFF
/* 0544 */ or     $t7, $t3, $t6
/* 0548 */ sw     $t7, 0x4($v1)
/* 054C */ lw     $a1, 0x0($s0)
/* 0550 */ lui    $t9, 0xFFFD
/* 0554 */ ori    $t9, $t9, 0xF6FB
/* 0558 */ sw     $t9, 0x4($a1)
/* 055C */ sw     $t8, 0x0($a1)
/* 0560 */ lw     $t9, GOT_dlSetCombine($gp)
/* 0564 */ or     $a0, $s0, $zero
/* 0568 */ jalr   $t9
/* 056C */ nop
/* 0570 */ lw     $gp, 0x20($sp)
/* 0574 */ lw     $v0, 0x0($s0)
/* 0578 */ lui    $t0, 0xEF00
/* 057C */ lui    $t1, 0x50
/* 0580 */ ori    $t1, $t1, 0x4340
/* 0584 */ ori    $t0, $t0, 0x2C00
/* 0588 */ sw     $t0, 0x0($v0)
/* 058C */ sw     $t1, 0x4($v0)
/* 0590 */ lw     $t9, GOT_dlSetOtherMode($gp)
/* 0594 */ or     $a0, $s0, $zero
/* 0598 */ jalr   $t9
/* 059C */ nop
/* 05A0 */ lw     $gp, 0x20($sp)
/* 05A4 */ cfc1   $t4, $31
/* 05A8 */ addiu  $t5, $zero, 0x1
/* 05AC */ lw     $at, GOT_bss($gp)
/* 05B0 */ ctc1   $t5, $31
/* 05B4 */ or     $a0, $s0, $zero
/* 05B8 */ lwc1   $f16, %lo(bss_0)($at)
/* 05BC */ lui    $at, 0x4F00
/* 05C0 */ or     $a1, $zero, $zero
/* 05C4 */ cvt.w.s $f18, $f16
/* 05C8 */ or     $a2, $zero, $zero
/* 05CC */ or     $a3, $zero, $zero
/* 05D0 */ cfc1   $t5, $31
/* 05D4 */ nop
/* 05D8 */ andi   $t5, $t5, 0x78
/* 05DC */ beql   $t5, $zero, .L62C
/* 05E0 */ mfc1   $t5, $f18
/* 05E4 */ mtc1   $at, $f18
/* 05E8 */ addiu  $t5, $zero, 0x1
/* 05EC */ sub.s  $f18, $f16, $f18
/* 05F0 */ ctc1   $t5, $31
/* 05F4 */ nop
/* 05F8 */ cvt.w.s $f18, $f18
/* 05FC */ cfc1   $t5, $31
/* 0600 */ nop
/* 0604 */ andi   $t5, $t5, 0x78
/* 0608 */ bnez   $t5, .L620
/* 060C */ nop
/* 0610 */ mfc1   $t5, $f18
/* 0614 */ lui    $at, 0x8000
/* 0618 */ b      .L638
/* 061C */ or     $t5, $t5, $at
.L620:
/* 0620 */ b      .L638
/* 0624 */ addiu  $t5, $zero, -0x1
/* 0628 */ mfc1   $t5, $f18
.L62C:
/* 062C */ nop
/* 0630 */ bltz   $t5, .L620
/* 0634 */ nop
.L638:
/* 0638 */ lw     $t9, GOT_dlSetPrimColour($gp)
/* 063C */ ctc1   $t4, $31
/* 0640 */ sw     $t5, 0x10($sp)
/* 0644 */ jalr   $t9
/* 0648 */ nop
/* 064C */ lw     $gp, 0x20($sp)
/* 0650 */ lw     $v1, 0x0($s0)
/* 0654 */ lui    $at, 0xF600
/* 0658 */ addiu  $t2, $v1, 0x8
/* 065C */ sw     $t2, 0x0($s0)
/* 0660 */ lw     $t3, 0x3C($sp)
/* 0664 */ lw     $t9, 0x38($sp)
/* 0668 */ andi   $t6, $t3, 0x3FF
/* 066C */ sll    $t7, $t6, 14
/* 0670 */ andi   $t0, $t9, 0x3FF
/* 0674 */ sll    $t1, $t0, 2
/* 0678 */ or     $t8, $t7, $at
/* 067C */ or     $t4, $t8, $t1
/* 0680 */ sw     $t4, 0x0($v1)
/* 0684 */ lw     $t6, 0x40($sp)
/* 0688 */ lw     $t5, 0x44($sp)
/* 068C */ andi   $t7, $t6, 0x3FF
/* 0690 */ andi   $t2, $t5, 0x3FF
/* 0694 */ sll    $t3, $t2, 14
/* 0698 */ sll    $t9, $t7, 2
/* 069C */ or     $t0, $t3, $t9
/* 06A0 */ sw     $t0, 0x4($v1)
/* 06A4 */ lw     $t1, GOT_D_80092A90($gp)
/* 06A8 */ addiu  $t8, $zero, 0x1
/* 06AC */ or     $a0, $s0, $zero
/* 06B0 */ lw     $t1, 0x0($t1)
/* 06B4 */ sb     $t8, 0x28($t1)
/* 06B8 */ lw     $t9, GOT_camSetScissor($gp)
/* 06BC */ jalr   $t9
/* 06C0 */ nop
/* 06C4 */ lw     $gp, 0x20($sp)
/* 06C8 */ lw     $ra, 0x24($sp)
/* 06CC */ lw     $s0, 0x1C($sp)
/* 06D0 */ addiu  $sp, $sp, 0x48
/* 06D4 */ jr     $ra
/* 06D8 */ nop

# Rectangle in a colour over the view.
glabel screenfadeDrawColour
/* 06DC */ lui    $gp, 0x0
/* 06E0 */ ori    $gp, $gp, 0x0
/* 06E4 */ nop
/* 06E8 */ addiu  $sp, $sp, -0x48
/* 06EC */ sw     $s0, 0x1C($sp)
/* 06F0 */ or     $s0, $a0, $zero
/* 06F4 */ sw     $ra, 0x24($sp)
/* 06F8 */ sw     $gp, 0x20($sp)
/* 06FC */ sw     $a1, 0x4C($sp)
/* 0700 */ sw     $a2, 0x50($sp)
/* 0704 */ sw     $a3, 0x54($sp)
/* 0708 */ lw     $t9, GOT_camGetViewArea($gp)
/* 070C */ addiu  $a0, $sp, 0x44
/* 0710 */ addiu  $a1, $sp, 0x40
/* 0714 */ addiu  $a2, $sp, 0x3C
/* 0718 */ jalr   $t9
/* 071C */ addiu  $a3, $sp, 0x38
/* 0720 */ lui    $at, 0x4080
/* 0724 */ mtc1   $at, $f0
/* 0728 */ lw     $gp, 0x20($sp)
/* 072C */ lw     $v1, 0x0($s0)
/* 0730 */ lui    $at, 0xED00
/* 0734 */ addiu  $t6, $v1, 0x8
/* 0738 */ sw     $t6, 0x0($s0)
/* 073C */ lw     $t7, 0x44($sp)
/* 0740 */ lw     $t3, 0x40($sp)
/* 0744 */ mtc1   $t7, $f4
/* 0748 */ mtc1   $t3, $f16
/* 074C */ cvt.s.w $f6, $f4
/* 0750 */ cvt.s.w $f18, $f16
/* 0754 */ mul.s  $f8, $f6, $f0
/* 0758 */ nop
/* 075C */ mul.s  $f4, $f18, $f0
/* 0760 */ trunc.w.s $f10, $f8
/* 0764 */ trunc.w.s $f6, $f4
/* 0768 */ mfc1   $t9, $f10
/* 076C */ mfc1   $t5, $f6
/* 0770 */ andi   $t0, $t9, 0xFFF
/* 0774 */ sll    $t1, $t0, 12
/* 0778 */ or     $t2, $t1, $at
/* 077C */ andi   $t6, $t5, 0xFFF
/* 0780 */ or     $t7, $t2, $t6
/* 0784 */ sw     $t7, 0x0($v1)
/* 0788 */ lw     $t8, 0x3C($sp)
/* 078C */ lw     $t4, 0x38($sp)
/* 0790 */ mtc1   $t8, $f8
/* 0794 */ mtc1   $t4, $f4
/* 0798 */ lui    $t8, 0xFCFF
/* 079C */ cvt.s.w $f10, $f8
/* 07A0 */ ori    $t8, $t8, 0xFFFF
/* 07A4 */ cvt.s.w $f6, $f4
/* 07A8 */ mul.s  $f16, $f10, $f0
/* 07AC */ nop
/* 07B0 */ mul.s  $f8, $f6, $f0
/* 07B4 */ trunc.w.s $f18, $f16
/* 07B8 */ trunc.w.s $f10, $f8
/* 07BC */ mfc1   $t0, $f18
/* 07C0 */ mfc1   $t2, $f10
/* 07C4 */ andi   $t1, $t0, 0xFFF
/* 07C8 */ sll    $t3, $t1, 12
/* 07CC */ andi   $t6, $t2, 0xFFF
/* 07D0 */ or     $t7, $t3, $t6
/* 07D4 */ sw     $t7, 0x4($v1)
/* 07D8 */ lw     $a1, 0x0($s0)
/* 07DC */ lui    $t9, 0xFFFD
/* 07E0 */ ori    $t9, $t9, 0xF6FB
/* 07E4 */ sw     $t9, 0x4($a1)
/* 07E8 */ sw     $t8, 0x0($a1)
/* 07EC */ lw     $t9, GOT_dlSetCombine($gp)
/* 07F0 */ or     $a0, $s0, $zero
/* 07F4 */ jalr   $t9
/* 07F8 */ nop
/* 07FC */ lw     $gp, 0x20($sp)
/* 0800 */ lw     $v0, 0x0($s0)
/* 0804 */ lui    $t0, 0xEF00
/* 0808 */ lui    $t1, 0x50
/* 080C */ ori    $t1, $t1, 0x4340
/* 0810 */ ori    $t0, $t0, 0x2C00
/* 0814 */ sw     $t0, 0x0($v0)
/* 0818 */ sw     $t1, 0x4($v0)
/* 081C */ lw     $t9, GOT_dlSetOtherMode($gp)
/* 0820 */ or     $a0, $s0, $zero
/* 0824 */ jalr   $t9
/* 0828 */ nop
/* 082C */ lw     $gp, 0x20($sp)
/* 0830 */ cfc1   $t4, $31
/* 0834 */ addiu  $t5, $zero, 0x1
/* 0838 */ lw     $at, GOT_bss($gp)
/* 083C */ ctc1   $t5, $31
/* 0840 */ or     $a0, $s0, $zero
/* 0844 */ lwc1   $f16, %lo(bss_0)($at)
/* 0848 */ lui    $at, 0x4F00
/* 084C */ lbu    $a1, 0x57($sp)
/* 0850 */ cvt.w.s $f18, $f16
/* 0854 */ lbu    $a2, 0x5B($sp)
/* 0858 */ lbu    $a3, 0x5F($sp)
/* 085C */ cfc1   $t5, $31
/* 0860 */ nop
/* 0864 */ andi   $t5, $t5, 0x78
/* 0868 */ beql   $t5, $zero, .L8B8
/* 086C */ mfc1   $t5, $f18
/* 0870 */ mtc1   $at, $f18
/* 0874 */ addiu  $t5, $zero, 0x1
/* 0878 */ sub.s  $f18, $f16, $f18
/* 087C */ ctc1   $t5, $31
/* 0880 */ nop
/* 0884 */ cvt.w.s $f18, $f18
/* 0888 */ cfc1   $t5, $31
/* 088C */ nop
/* 0890 */ andi   $t5, $t5, 0x78
/* 0894 */ bnez   $t5, .L8AC
/* 0898 */ nop
/* 089C */ mfc1   $t5, $f18
/* 08A0 */ lui    $at, 0x8000
/* 08A4 */ b      .L8C4
/* 08A8 */ or     $t5, $t5, $at
.L8AC:
/* 08AC */ b      .L8C4
/* 08B0 */ addiu  $t5, $zero, -0x1
/* 08B4 */ mfc1   $t5, $f18
.L8B8:
/* 08B8 */ nop
/* 08BC */ bltz   $t5, .L8AC
/* 08C0 */ nop
.L8C4:
/* 08C4 */ lw     $t9, GOT_dlSetPrimColour($gp)
/* 08C8 */ ctc1   $t4, $31
/* 08CC */ sw     $t5, 0x10($sp)
/* 08D0 */ jalr   $t9
/* 08D4 */ nop
/* 08D8 */ lw     $gp, 0x20($sp)
/* 08DC */ lw     $v1, 0x0($s0)
/* 08E0 */ lui    $at, 0xF600
/* 08E4 */ addiu  $t2, $v1, 0x8
/* 08E8 */ sw     $t2, 0x0($s0)
/* 08EC */ lw     $t3, 0x3C($sp)
/* 08F0 */ lw     $t9, 0x38($sp)
/* 08F4 */ andi   $t6, $t3, 0x3FF
/* 08F8 */ sll    $t7, $t6, 14
/* 08FC */ andi   $t0, $t9, 0x3FF
/* 0900 */ sll    $t1, $t0, 2
/* 0904 */ or     $t8, $t7, $at
/* 0908 */ or     $t4, $t8, $t1
/* 090C */ sw     $t4, 0x0($v1)
/* 0910 */ lw     $t6, 0x40($sp)
/* 0914 */ lw     $t5, 0x44($sp)
/* 0918 */ andi   $t7, $t6, 0x3FF
/* 091C */ andi   $t2, $t5, 0x3FF
/* 0920 */ sll    $t3, $t2, 14
/* 0924 */ sll    $t9, $t7, 2
/* 0928 */ or     $t0, $t3, $t9
/* 092C */ sw     $t0, 0x4($v1)
/* 0930 */ lw     $t1, GOT_D_80092A90($gp)
/* 0934 */ addiu  $t8, $zero, 0x1
/* 0938 */ or     $a0, $s0, $zero
/* 093C */ lw     $t1, 0x0($t1)
/* 0940 */ sb     $t8, 0x28($t1)
/* 0944 */ lw     $t9, GOT_camSetScissor($gp)
/* 0948 */ jalr   $t9
/* 094C */ nop
/* 0950 */ lw     $gp, 0x20($sp)
/* 0954 */ lw     $ra, 0x24($sp)
/* 0958 */ lw     $s0, 0x1C($sp)
/* 095C */ addiu  $sp, $sp, 0x48
/* 0960 */ jr     $ra
/* 0964 */ nop

# Kind 3: white bars that grow from the middle across and up the screen.
glabel screenfadeDrawCross
/* 0968 */ lui    $gp, 0x0
/* 096C */ ori    $gp, $gp, 0x0
/* 0970 */ nop
/* 0974 */ addiu  $sp, $sp, -0xC8
/* 0978 */ sw     $s3, 0x28($sp)
/* 097C */ sw     $s2, 0x24($sp)
/* 0980 */ sw     $s1, 0x20($sp)
/* 0984 */ sw     $s0, 0x1C($sp)
/* 0988 */ or     $s0, $a1, $zero
/* 098C */ or     $s1, $a2, $zero
/* 0990 */ or     $s2, $a0, $zero
/* 0994 */ andi   $s3, $a3, 0xFF
/* 0998 */ sw     $ra, 0x44($sp)
/* 099C */ sw     $fp, 0x40($sp)
/* 09A0 */ sw     $gp, 0x3C($sp)
/* 09A4 */ sw     $s7, 0x38($sp)
/* 09A8 */ sw     $s6, 0x34($sp)
/* 09AC */ sw     $s5, 0x30($sp)
/* 09B0 */ sw     $s4, 0x2C($sp)
/* 09B4 */ sw     $a3, 0xD4($sp)
/* 09B8 */ lw     $t9, GOT_camGetViewArea($gp)
/* 09BC */ addiu  $a0, $sp, 0xC4
/* 09C0 */ addiu  $a1, $sp, 0xC0
/* 09C4 */ addiu  $a2, $sp, 0xBC
/* 09C8 */ jalr   $t9
/* 09CC */ addiu  $a3, $sp, 0xB8
/* 09D0 */ lw     $gp, 0x3C($sp)
/* 09D4 */ lui    $at, 0x42FE
/* 09D8 */ mtc1   $at, $f2
/* 09DC */ lw     $at, GOT_bss($gp)
/* 09E0 */ lw     $t6, 0xBC($sp)
/* 09E4 */ lw     $t7, 0xC4($sp)
/* 09E8 */ lwc1   $f0, %lo(bss_0)($at)
/* 09EC */ lw     $t8, 0xB8($sp)
/* 09F0 */ lw     $t9, 0xC0($sp)
/* 09F4 */ c.lt.s $f2, $f0
/* 09F8 */ subu   $v1, $t6, $t7
/* 09FC */ subu   $t3, $t8, $t9
/* 0A00 */ andi   $t2, $v1, 0xFFFF
/* 0A04 */ bc1f   .LAB8
/* 0A08 */ sh     $t3, 0xB4($sp)
/* 0A0C */ sub.s  $f4, $f0, $f2
/* 0A10 */ addiu  $a0, $zero, 0x1
/* 0A14 */ addiu  $t4, $zero, 0xFF
/* 0A18 */ sb     $t4, 0xA4($sp)
/* 0A1C */ cfc1   $t5, $31
/* 0A20 */ ctc1   $a0, $31
/* 0A24 */ lui    $at, 0x4F00
/* 0A28 */ cvt.w.s $f6, $f4
/* 0A2C */ cfc1   $a0, $31
/* 0A30 */ nop
/* 0A34 */ andi   $a0, $a0, 0x78
/* 0A38 */ beql   $a0, $zero, .LAA0
/* 0A3C */ mfc1   $a0, $f6
/* 0A40 */ mtc1   $at, $f6
/* 0A44 */ addiu  $a0, $zero, 0x1
/* 0A48 */ sub.s  $f6, $f4, $f6
/* 0A4C */ ctc1   $a0, $31
/* 0A50 */ nop
/* 0A54 */ cvt.w.s $f6, $f6
/* 0A58 */ cfc1   $a0, $31
/* 0A5C */ nop
/* 0A60 */ andi   $a0, $a0, 0x78
/* 0A64 */ bnel   $a0, $zero, .LA8C
/* 0A68 */ addiu  $a0, $zero, -0x1
/* 0A6C */ mfc1   $a0, $f6
/* 0A70 */ lui    $at, 0x8000
/* 0A74 */ ctc1   $t5, $31
/* 0A78 */ or     $a0, $a0, $at
/* 0A7C */ andi   $t6, $a0, 0xFFFF
/* 0A80 */ b      .LB48
/* 0A84 */ or     $a0, $t6, $zero
.LA88:
/* 0A88 */ addiu  $a0, $zero, -0x1
.LA8C:
/* 0A8C */ andi   $t6, $a0, 0xFFFF
/* 0A90 */ ctc1   $t5, $31
/* 0A94 */ b      .LB48
/* 0A98 */ or     $a0, $t6, $zero
/* 0A9C */ mfc1   $a0, $f6
.LAA0:
/* 0AA0 */ nop
/* 0AA4 */ bltz   $a0, .LA88
/* 0AA8 */ andi   $t6, $a0, 0xFFFF
/* 0AAC */ ctc1   $t5, $31
/* 0AB0 */ b      .LB48
/* 0AB4 */ or     $a0, $t6, $zero
.LAB8:
/* 0AB8 */ add.s  $f8, $f0, $f0
/* 0ABC */ addiu  $t8, $zero, 0x1
/* 0AC0 */ lui    $at, 0x4F00
/* 0AC4 */ cfc1   $t7, $31
/* 0AC8 */ ctc1   $t8, $31
/* 0ACC */ nop
/* 0AD0 */ cvt.w.s $f10, $f8
/* 0AD4 */ cfc1   $t8, $31
/* 0AD8 */ nop
/* 0ADC */ andi   $t8, $t8, 0x78
/* 0AE0 */ beql   $t8, $zero, .LB30
/* 0AE4 */ mfc1   $t8, $f10
/* 0AE8 */ mtc1   $at, $f10
/* 0AEC */ addiu  $t8, $zero, 0x1
/* 0AF0 */ sub.s  $f10, $f8, $f10
/* 0AF4 */ ctc1   $t8, $31
/* 0AF8 */ nop
/* 0AFC */ cvt.w.s $f10, $f10
/* 0B00 */ cfc1   $t8, $31
/* 0B04 */ nop
/* 0B08 */ andi   $t8, $t8, 0x78
/* 0B0C */ bnez   $t8, .LB24
/* 0B10 */ nop
/* 0B14 */ mfc1   $t8, $f10
/* 0B18 */ lui    $at, 0x8000
/* 0B1C */ b      .LB3C
/* 0B20 */ or     $t8, $t8, $at
.LB24:
/* 0B24 */ b      .LB3C
/* 0B28 */ addiu  $t8, $zero, -0x1
/* 0B2C */ mfc1   $t8, $f10
.LB30:
/* 0B30 */ nop
/* 0B34 */ bltz   $t8, .LB24
/* 0B38 */ nop
.LB3C:
/* 0B3C */ ctc1   $t7, $31
/* 0B40 */ sb     $t8, 0xA4($sp)
/* 0B44 */ or     $a0, $zero, $zero
.LB48:
/* 0B48 */ andi   $v0, $v1, 0xFFFF
/* 0B4C */ lui    $at, 0x3C00
/* 0B50 */ mtc1   $at, $f2
/* 0B54 */ bgez   $v0, .LB64
/* 0B58 */ sra    $t9, $v0, 1
/* 0B5C */ addiu  $at, $v0, 0x1
/* 0B60 */ sra    $t9, $at, 1
.LB64:
/* 0B64 */ andi   $v0, $t9, 0xFFFF
/* 0B68 */ multu  $a0, $v0
/* 0B6C */ addiu  $t6, $zero, 0x1
/* 0B70 */ sw     $a0, 0x64($sp)
/* 0B74 */ lui    $at, 0x4F00
/* 0B78 */ mflo   $t4
/* 0B7C */ mtc1   $t4, $f16
/* 0B80 */ lw     $t4, 0x64($sp)
/* 0B84 */ cvt.s.w $f18, $f16
/* 0B88 */ mul.s  $f4, $f18, $f2
/* 0B8C */ cfc1   $t5, $31
/* 0B90 */ ctc1   $t6, $31
/* 0B94 */ nop
/* 0B98 */ cvt.w.s $f6, $f4
/* 0B9C */ cfc1   $t6, $31
/* 0BA0 */ nop
/* 0BA4 */ andi   $t6, $t6, 0x78
/* 0BA8 */ beql   $t6, $zero, .LBF8
/* 0BAC */ mfc1   $t6, $f6
/* 0BB0 */ mtc1   $at, $f6
/* 0BB4 */ addiu  $t6, $zero, 0x1
/* 0BB8 */ sub.s  $f6, $f4, $f6
/* 0BBC */ ctc1   $t6, $31
/* 0BC0 */ nop
/* 0BC4 */ cvt.w.s $f6, $f6
/* 0BC8 */ cfc1   $t6, $31
/* 0BCC */ nop
/* 0BD0 */ andi   $t6, $t6, 0x78
/* 0BD4 */ bnez   $t6, .LBEC
/* 0BD8 */ nop
/* 0BDC */ mfc1   $t6, $f6
/* 0BE0 */ lui    $at, 0x8000
/* 0BE4 */ b      .LC04
/* 0BE8 */ or     $t6, $t6, $at
.LBEC:
/* 0BEC */ b      .LC04
/* 0BF0 */ addiu  $t6, $zero, -0x1
/* 0BF4 */ mfc1   $t6, $f6
.LBF8:
/* 0BF8 */ nop
/* 0BFC */ bltz   $t6, .LBEC
/* 0C00 */ nop
.LC04:
/* 0C04 */ ctc1   $t5, $31
/* 0C08 */ andi   $t7, $t6, 0xFFFF
/* 0C0C */ bne    $v0, $t7, .LC48
/* 0C10 */ lui    $at, 0x4080
/* 0C14 */ lbu    $t9, 0xDB($sp)
/* 0C18 */ lbu    $t8, 0xDF($sp)
/* 0C1C */ or     $a0, $s2, $zero
/* 0C20 */ sw     $t9, 0x14($sp)
/* 0C24 */ lw     $t9, GOT_text($gp)
/* 0C28 */ or     $a1, $s0, $zero
/* 0C2C */ or     $a2, $s1, $zero
/* 0C30 */ addiu  $t9, $t9, %lo(screenfadeDrawColour)
/* 0C34 */ andi   $a3, $s3, 0xFF
/* 0C38 */ jalr   $t9
/* 0C3C */ sw     $t8, 0x10($sp)
/* 0C40 */ b      .L167C
/* 0C44 */ lw     $gp, 0x3C($sp)
.LC48:
/* 0C48 */ mtc1   $at, $f0
/* 0C4C */ bgez   $t2, .LC5C
/* 0C50 */ sra    $v1, $t2, 1
/* 0C54 */ addiu  $at, $t2, 0x1
/* 0C58 */ sra    $v1, $at, 1
.LC5C:
/* 0C5C */ andi   $s5, $v1, 0xFFFF
/* 0C60 */ multu  $t4, $s5
/* 0C64 */ addiu  $a1, $zero, 0x1
/* 0C68 */ mflo   $t5
/* 0C6C */ mtc1   $t5, $f8
/* 0C70 */ nop
/* 0C74 */ cvt.s.w $f10, $f8
/* 0C78 */ mul.s  $f16, $f10, $f2
/* 0C7C */ cfc1   $t6, $31
/* 0C80 */ ctc1   $a1, $31
/* 0C84 */ nop
/* 0C88 */ cvt.w.s $f18, $f16
/* 0C8C */ cfc1   $a1, $31
/* 0C90 */ nop
/* 0C94 */ andi   $a1, $a1, 0x78
/* 0C98 */ beqz   $a1, .LCE4
/* 0C9C */ lui    $at, 0x4F00
/* 0CA0 */ mtc1   $at, $f18
/* 0CA4 */ addiu  $a1, $zero, 0x1
/* 0CA8 */ sub.s  $f18, $f16, $f18
/* 0CAC */ ctc1   $a1, $31
/* 0CB0 */ nop
/* 0CB4 */ cvt.w.s $f18, $f18
/* 0CB8 */ cfc1   $a1, $31
/* 0CBC */ nop
/* 0CC0 */ andi   $a1, $a1, 0x78
/* 0CC4 */ bnez   $a1, .LCDC
/* 0CC8 */ nop
/* 0CCC */ mfc1   $a1, $f18
/* 0CD0 */ lui    $at, 0x8000
/* 0CD4 */ b      .LCF4
/* 0CD8 */ or     $a1, $a1, $at
.LCDC:
/* 0CDC */ b      .LCF4
/* 0CE0 */ addiu  $a1, $zero, -0x1
.LCE4:
/* 0CE4 */ mfc1   $a1, $f18
/* 0CE8 */ nop
/* 0CEC */ bltz   $a1, .LCDC
/* 0CF0 */ nop
.LCF4:
/* 0CF4 */ andi   $t7, $a1, 0xFFFF
/* 0CF8 */ subu   $s0, $s5, $t7
/* 0CFC */ ctc1   $t6, $31
/* 0D00 */ addu   $s1, $s5, $t7
/* 0D04 */ addiu  $s4, $s0, -0x1
/* 0D08 */ sh     $s0, 0xA8($sp)
/* 0D0C */ andi   $t1, $s1, 0xFFFF
/* 0D10 */ andi   $fp, $s4, 0xFFFF
/* 0D14 */ lw     $v0, 0x0($s2)
/* 0D18 */ lui    $at, 0xED00
/* 0D1C */ addiu  $t8, $v0, 0x8
/* 0D20 */ sw     $t8, 0x0($s2)
/* 0D24 */ lw     $t9, 0xC4($sp)
/* 0D28 */ lw     $t8, 0xC0($sp)
/* 0D2C */ mtc1   $t9, $f4
/* 0D30 */ mtc1   $t8, $f16
/* 0D34 */ cvt.s.w $f6, $f4
/* 0D38 */ cvt.s.w $f18, $f16
/* 0D3C */ mul.s  $f8, $f6, $f0
/* 0D40 */ nop
/* 0D44 */ mul.s  $f4, $f18, $f0
/* 0D48 */ trunc.w.s $f10, $f8
/* 0D4C */ trunc.w.s $f6, $f4
/* 0D50 */ mfc1   $t4, $f10
/* 0D54 */ mfc1   $t3, $f6
/* 0D58 */ andi   $t5, $t4, 0xFFF
/* 0D5C */ sll    $t6, $t5, 12
/* 0D60 */ or     $t7, $t6, $at
/* 0D64 */ andi   $t4, $t3, 0xFFF
/* 0D68 */ or     $t5, $t7, $t4
/* 0D6C */ sw     $t5, 0x0($v0)
/* 0D70 */ lw     $t6, 0xBC($sp)
/* 0D74 */ lw     $t4, 0xB8($sp)
/* 0D78 */ mtc1   $t6, $f8
/* 0D7C */ mtc1   $t4, $f4
/* 0D80 */ lui    $t4, 0xFFFD
/* 0D84 */ cvt.s.w $f10, $f8
/* 0D88 */ ori    $t4, $t4, 0xF6FB
/* 0D8C */ cvt.s.w $f6, $f4
/* 0D90 */ mul.s  $f16, $f10, $f0
/* 0D94 */ nop
/* 0D98 */ mul.s  $f8, $f6, $f0
/* 0D9C */ trunc.w.s $f18, $f16
/* 0DA0 */ trunc.w.s $f10, $f8
/* 0DA4 */ mfc1   $t9, $f18
/* 0DA8 */ mfc1   $t6, $f10
/* 0DAC */ andi   $t3, $t9, 0xFFF
/* 0DB0 */ sll    $t7, $t3, 12
/* 0DB4 */ andi   $t8, $t6, 0xFFF
/* 0DB8 */ or     $t9, $t7, $t8
/* 0DBC */ sw     $t9, 0x4($v0)
/* 0DC0 */ lw     $a3, 0x0($s2)
/* 0DC4 */ lui    $t3, 0xFCFF
/* 0DC8 */ ori    $t3, $t3, 0xFFFF
/* 0DCC */ sw     $t3, 0x0($a3)
/* 0DD0 */ sw     $t4, 0x4($a3)
/* 0DD4 */ lw     $t9, GOT_dlSetCombine($gp)
/* 0DD8 */ or     $a0, $s2, $zero
/* 0DDC */ sh     $t1, 0xAE($sp)
/* 0DE0 */ jalr   $t9
/* 0DE4 */ nop
/* 0DE8 */ lw     $gp, 0x3C($sp)
/* 0DEC */ lw     $v0, 0x0($s2)
/* 0DF0 */ lui    $t5, 0xEF00
/* 0DF4 */ lui    $t6, 0x50
/* 0DF8 */ ori    $t6, $t6, 0x4340
/* 0DFC */ ori    $t5, $t5, 0x2C00
/* 0E00 */ sw     $t5, 0x0($v0)
/* 0E04 */ sw     $t6, 0x4($v0)
/* 0E08 */ lw     $t9, GOT_dlSetOtherMode($gp)
/* 0E0C */ or     $a0, $s2, $zero
/* 0E10 */ jalr   $t9
/* 0E14 */ nop
/* 0E18 */ lw     $gp, 0x3C($sp)
/* 0E1C */ lbu    $t7, 0xA4($sp)
/* 0E20 */ or     $a0, $s2, $zero
/* 0E24 */ lw     $t9, GOT_dlSetPrimColour($gp)
/* 0E28 */ addiu  $a1, $zero, 0xFF
/* 0E2C */ addiu  $a2, $zero, 0xFF
/* 0E30 */ addiu  $a3, $zero, 0xFF
/* 0E34 */ jalr   $t9
/* 0E38 */ sw     $t7, 0x10($sp)
/* 0E3C */ lw     $gp, 0x3C($sp)
/* 0E40 */ lhu    $t1, 0xAE($sp)
/* 0E44 */ lui    $s3, 0xF600
/* 0E48 */ addiu  $s7, $zero, 0x1
/* 0E4C */ lw     $s6, GOT_D_80092A90($gp)
/* 0E50 */ lw     $v0, 0x0($s2)
/* 0E54 */ addiu  $at, $zero, 0x6
/* 0E58 */ or     $t0, $zero, $zero
/* 0E5C */ addiu  $t8, $v0, 0x8
/* 0E60 */ sw     $t8, 0x0($s2)
/* 0E64 */ lw     $t3, 0xC4($sp)
/* 0E68 */ lw     $t8, 0xB8($sp)
/* 0E6C */ or     $v1, $v0, $zero
/* 0E70 */ addu   $t4, $s1, $t3
/* 0E74 */ andi   $t5, $t4, 0x3FF
/* 0E78 */ sll    $t6, $t5, 14
/* 0E7C */ andi   $t9, $t8, 0x3FF
/* 0E80 */ sll    $t3, $t9, 2
/* 0E84 */ or     $t7, $t6, $s3
/* 0E88 */ or     $t4, $t7, $t3
/* 0E8C */ sw     $t4, 0x0($v0)
/* 0E90 */ lw     $t6, 0xC4($sp)
/* 0E94 */ lw     $t4, 0xC0($sp)
/* 0E98 */ or     $t5, $s4, $zero
/* 0E9C */ addu   $t8, $t5, $t6
/* 0EA0 */ addiu  $t9, $t8, 0x1
/* 0EA4 */ andi   $t7, $t9, 0x3FF
/* 0EA8 */ andi   $t5, $t4, 0x3FF
/* 0EAC */ sll    $t6, $t5, 2
/* 0EB0 */ sll    $t3, $t7, 14
/* 0EB4 */ or     $t8, $t3, $t6
/* 0EB8 */ sw     $t8, 0x4($v0)
/* 0EBC */ div    $zero, $s5, $at
/* 0EC0 */ mflo   $t7
/* 0EC4 */ andi   $a2, $s0, 0xFFFF
/* 0EC8 */ lw     $t9, 0x0($s6)
/* 0ECC */ div    $zero, $a2, $t7
/* 0ED0 */ mflo   $a0
/* 0ED4 */ andi   $t4, $a0, 0xFF
/* 0ED8 */ andi   $a1, $a0, 0xFF
/* 0EDC */ sb     $s7, 0x28($t9)
/* 0EE0 */ bnez   $t7, .LEEC
/* 0EE4 */ nop
/* 0EE8 */ break  7
.LEEC:
/* 0EEC */ addiu  $at, $zero, -0x1
/* 0EF0 */ bne    $t7, $at, .LF04
/* 0EF4 */ lui    $at, 0x8000
/* 0EF8 */ bne    $a2, $at, .LF04
/* 0EFC */ nop
/* 0F00 */ break  6
.LF04:
/* 0F04 */ bgtzl  $t4, .LF14
/* 0F08 */ subu   $t5, $a2, $a1
/* 0F0C */ andi   $a1, $s7, 0xFF
/* 0F10 */ subu   $t5, $a2, $a1
.LF14:
/* 0F14 */ blez   $t5, .L10A8
/* 0F18 */ or     $s1, $a1, $zero
/* 0F1C */ lhu    $t3, 0xA8($sp)
/* 0F20 */ lbu    $v0, 0xA4($sp)
/* 0F24 */ or     $s0, $zero, $zero
/* 0F28 */ subu   $s4, $t3, $a1
/* 0F2C */ sw     $v0, 0x4C($sp)
.LF30:
/* 0F30 */ lw     $v0, 0x4C($sp)
/* 0F34 */ subu   $t6, $s5, $s0
/* 0F38 */ or     $a0, $s2, $zero
/* 0F3C */ multu  $t6, $v0
/* 0F40 */ addiu  $a1, $zero, 0xFF
/* 0F44 */ addiu  $a2, $zero, 0xFF
/* 0F48 */ addiu  $a3, $zero, 0xFF
/* 0F4C */ sh     $t1, 0xAE($sp)
/* 0F50 */ mflo   $t8
/* 0F54 */ nop
/* 0F58 */ nop
/* 0F5C */ div    $zero, $t8, $s5
/* 0F60 */ mflo   $t9
/* 0F64 */ sw     $t9, 0x10($sp)
/* 0F68 */ lw     $t9, GOT_dlSetPrimColour($gp)
/* 0F6C */ bnez   $s5, .LF78
/* 0F70 */ nop
/* 0F74 */ break  7
.LF78:
/* 0F78 */ addiu  $at, $zero, -0x1
/* 0F7C */ bne    $s5, $at, .LF90
/* 0F80 */ lui    $at, 0x8000
/* 0F84 */ bne    $t8, $at, .LF90
/* 0F88 */ nop
/* 0F8C */ break  6
.LF90:
/* 0F90 */ jalr   $t9
/* 0F94 */ nop
/* 0F98 */ lw     $gp, 0x3C($sp)
/* 0F9C */ lhu    $t1, 0xAE($sp)
/* 0FA0 */ lw     $v0, 0x0($s2)
/* 0FA4 */ addu   $t0, $s0, $s1
/* 0FA8 */ or     $v1, $t1, $zero
/* 0FAC */ addiu  $t7, $v0, 0x8
/* 0FB0 */ sw     $t7, 0x0($s2)
/* 0FB4 */ lw     $t4, 0xC4($sp)
/* 0FB8 */ lw     $t7, 0xB8($sp)
/* 0FBC */ addu   $t5, $t1, $t4
/* 0FC0 */ addu   $t3, $t5, $s1
/* 0FC4 */ andi   $t6, $t3, 0x3FF
/* 0FC8 */ sll    $t8, $t6, 14
/* 0FCC */ andi   $t4, $t7, 0x3FF
/* 0FD0 */ sll    $t5, $t4, 2
/* 0FD4 */ or     $t9, $t8, $s3
/* 0FD8 */ or     $t3, $t9, $t5
/* 0FDC */ sw     $t3, 0x0($v0)
/* 0FE0 */ lw     $t6, 0xC4($sp)
/* 0FE4 */ lw     $t9, 0xC0($sp)
/* 0FE8 */ addu   $t8, $t1, $t6
/* 0FEC */ andi   $t7, $t8, 0x3FF
/* 0FF0 */ andi   $t5, $t9, 0x3FF
/* 0FF4 */ sll    $t3, $t5, 2
/* 0FF8 */ sll    $t4, $t7, 14
/* 0FFC */ or     $t6, $t4, $t3
/* 1000 */ sw     $t6, 0x4($v0)
/* 1004 */ lw     $t8, 0x0($s6)
/* 1008 */ addu   $t1, $v1, $s1
/* 100C */ sb     $s7, 0x28($t8)
/* 1010 */ lw     $v0, 0x0($s2)
/* 1014 */ or     $a0, $fp, $zero
/* 1018 */ addiu  $t7, $v0, 0x8
/* 101C */ sw     $t7, 0x0($s2)
/* 1020 */ lw     $t9, 0xC4($sp)
/* 1024 */ lw     $t7, 0xB8($sp)
/* 1028 */ addu   $t5, $fp, $t9
/* 102C */ addiu  $t4, $t5, 0x1
/* 1030 */ andi   $t3, $t4, 0x3FF
/* 1034 */ sll    $t6, $t3, 14
/* 1038 */ andi   $t9, $t7, 0x3FF
/* 103C */ sll    $t5, $t9, 2
/* 1040 */ or     $t8, $t6, $s3
/* 1044 */ or     $t4, $t8, $t5
/* 1048 */ sw     $t4, 0x0($v0)
/* 104C */ lw     $t3, 0xC4($sp)
/* 1050 */ lw     $t4, 0xC0($sp)
/* 1054 */ addu   $t6, $fp, $t3
/* 1058 */ subu   $t7, $t6, $s1
/* 105C */ addiu  $t9, $t7, 0x1
/* 1060 */ andi   $t8, $t9, 0x3FF
/* 1064 */ andi   $t3, $t4, 0x3FF
/* 1068 */ sll    $t6, $t3, 2
/* 106C */ sll    $t5, $t8, 14
/* 1070 */ or     $t7, $t5, $t6
/* 1074 */ sw     $t7, 0x4($v0)
/* 1078 */ lw     $t9, 0x0($s6)
/* 107C */ andi   $t8, $t0, 0xFFFF
/* 1080 */ subu   $fp, $a0, $s1
/* 1084 */ andi   $t3, $fp, 0xFFFF
/* 1088 */ slt    $at, $t8, $s4
/* 108C */ andi   $t4, $t1, 0xFFFF
/* 1090 */ or     $t1, $t4, $zero
/* 1094 */ or     $fp, $t3, $zero
/* 1098 */ or     $t0, $t8, $zero
/* 109C */ or     $s0, $t8, $zero
/* 10A0 */ bnez   $at, .LF30
/* 10A4 */ sb     $s7, 0x28($t9)
.L10A8:
/* 10A8 */ lbu    $t5, 0xA4($sp)
/* 10AC */ subu   $t6, $s5, $t0
/* 10B0 */ or     $t0, $zero, $zero
/* 10B4 */ multu  $t6, $t5
/* 10B8 */ or     $a0, $s2, $zero
/* 10BC */ addiu  $a1, $zero, 0xFF
/* 10C0 */ addiu  $a2, $zero, 0xFF
/* 10C4 */ addiu  $a3, $zero, 0xFF
/* 10C8 */ sh     $zero, 0xB0($sp)
/* 10CC */ sh     $t1, 0xAE($sp)
/* 10D0 */ sw     $t5, 0x4C($sp)
/* 10D4 */ mflo   $t7
/* 10D8 */ nop
/* 10DC */ nop
/* 10E0 */ div    $zero, $t7, $s5
/* 10E4 */ mflo   $t9
/* 10E8 */ sw     $t9, 0x10($sp)
/* 10EC */ lw     $t9, GOT_dlSetPrimColour($gp)
/* 10F0 */ bnez   $s5, .L10FC
/* 10F4 */ nop
/* 10F8 */ break  7
.L10FC:
/* 10FC */ addiu  $at, $zero, -0x1
/* 1100 */ bne    $s5, $at, .L1114
/* 1104 */ lui    $at, 0x8000
/* 1108 */ bne    $t7, $at, .L1114
/* 110C */ nop
/* 1110 */ break  6
.L1114:
/* 1114 */ jalr   $t9
/* 1118 */ nop
/* 111C */ lw     $gp, 0x3C($sp)
/* 1120 */ lhu    $t0, 0xB0($sp)
/* 1124 */ lhu    $t1, 0xAE($sp)
/* 1128 */ lw     $v0, 0x0($s2)
/* 112C */ or     $a0, $s2, $zero
/* 1130 */ addiu  $a1, $zero, 0xFF
/* 1134 */ addiu  $t8, $v0, 0x8
/* 1138 */ sw     $t8, 0x0($s2)
/* 113C */ lw     $t4, 0xBC($sp)
/* 1140 */ lw     $t7, 0xB8($sp)
/* 1144 */ addiu  $a2, $zero, 0xFF
/* 1148 */ andi   $t3, $t4, 0x3FF
/* 114C */ sll    $t6, $t3, 14
/* 1150 */ andi   $t9, $t7, 0x3FF
/* 1154 */ sll    $t8, $t9, 2
/* 1158 */ or     $t5, $t6, $s3
/* 115C */ or     $t4, $t5, $t8
/* 1160 */ sw     $t4, 0x0($v0)
/* 1164 */ lw     $t3, 0xC4($sp)
/* 1168 */ lw     $t5, 0xC0($sp)
/* 116C */ addiu  $a3, $zero, 0xFF
/* 1170 */ addu   $t6, $t1, $t3
/* 1174 */ andi   $t7, $t6, 0x3FF
/* 1178 */ andi   $t8, $t5, 0x3FF
/* 117C */ sll    $t4, $t8, 2
/* 1180 */ sll    $t9, $t7, 14
/* 1184 */ or     $t3, $t9, $t4
/* 1188 */ sw     $t3, 0x4($v0)
/* 118C */ lw     $t6, 0x0($s6)
/* 1190 */ sb     $s7, 0x28($t6)
/* 1194 */ lw     $v0, 0x0($s2)
/* 1198 */ addiu  $t7, $v0, 0x8
/* 119C */ sw     $t7, 0x0($s2)
/* 11A0 */ lw     $t5, 0xC4($sp)
/* 11A4 */ lw     $t7, 0xB8($sp)
/* 11A8 */ addu   $t8, $fp, $t5
/* 11AC */ addiu  $t9, $t8, 0x1
/* 11B0 */ andi   $t4, $t9, 0x3FF
/* 11B4 */ sll    $t3, $t4, 14
/* 11B8 */ andi   $t5, $t7, 0x3FF
/* 11BC */ sll    $t8, $t5, 2
/* 11C0 */ or     $t6, $t3, $s3
/* 11C4 */ or     $t9, $t6, $t8
/* 11C8 */ sw     $t9, 0x0($v0)
/* 11CC */ lw     $t5, 0xC0($sp)
/* 11D0 */ lw     $t4, 0xC4($sp)
/* 11D4 */ andi   $t6, $t5, 0x3FF
/* 11D8 */ andi   $t3, $t4, 0x3FF
/* 11DC */ sll    $t7, $t3, 14
/* 11E0 */ sll    $t8, $t6, 2
/* 11E4 */ or     $t9, $t7, $t8
/* 11E8 */ sw     $t9, 0x4($v0)
/* 11EC */ lw     $t4, 0x0($s6)
/* 11F0 */ addiu  $v0, $zero, 0x1
/* 11F4 */ sb     $s7, 0x28($t4)
/* 11F8 */ lhu    $s5, 0xB4($sp)
/* 11FC */ lw     $t6, 0x64($sp)
/* 1200 */ bgez   $s5, .L1210
/* 1204 */ sra    $t3, $s5, 1
/* 1208 */ addiu  $at, $s5, 0x1
/* 120C */ sra    $t3, $at, 1
.L1210:
/* 1210 */ andi   $s5, $t3, 0xFFFF
/* 1214 */ multu  $t6, $s5
/* 1218 */ lui    $at, 0x3C00
/* 121C */ mtc1   $at, $f4
/* 1220 */ mflo   $t7
/* 1224 */ mtc1   $t7, $f16
/* 1228 */ nop
/* 122C */ cvt.s.w $f18, $f16
/* 1230 */ mul.s  $f6, $f18, $f4
/* 1234 */ cfc1   $t8, $31
/* 1238 */ ctc1   $v0, $31
/* 123C */ nop
/* 1240 */ cvt.w.s $f8, $f6
/* 1244 */ cfc1   $v0, $31
/* 1248 */ nop
/* 124C */ andi   $v0, $v0, 0x78
/* 1250 */ beqz   $v0, .L129C
/* 1254 */ lui    $at, 0x4F00
/* 1258 */ mtc1   $at, $f8
/* 125C */ addiu  $v0, $zero, 0x1
/* 1260 */ sub.s  $f8, $f6, $f8
/* 1264 */ ctc1   $v0, $31
/* 1268 */ nop
/* 126C */ cvt.w.s $f8, $f8
/* 1270 */ cfc1   $v0, $31
/* 1274 */ nop
/* 1278 */ andi   $v0, $v0, 0x78
/* 127C */ bnez   $v0, .L1294
/* 1280 */ nop
/* 1284 */ mfc1   $v0, $f8
/* 1288 */ lui    $at, 0x8000
/* 128C */ b      .L12AC
/* 1290 */ or     $v0, $v0, $at
.L1294:
/* 1294 */ b      .L12AC
/* 1298 */ addiu  $v0, $zero, -0x1
.L129C:
/* 129C */ mfc1   $v0, $f8
/* 12A0 */ nop
/* 12A4 */ bltz   $v0, .L1294
/* 12A8 */ nop
.L12AC:
/* 12AC */ andi   $t9, $v0, 0xFFFF
/* 12B0 */ subu   $s0, $s5, $t9
/* 12B4 */ addu   $s1, $s5, $t9
/* 12B8 */ lw     $t9, GOT_dlSetPrimColour($gp)
/* 12BC */ lbu    $t4, 0xA4($sp)
/* 12C0 */ ctc1   $t8, $31
/* 12C4 */ addiu  $s4, $s0, -0x1
/* 12C8 */ sh     $s0, 0xA8($sp)
/* 12CC */ andi   $fp, $s4, 0xFFFF
/* 12D0 */ sh     $s1, 0xAE($sp)
/* 12D4 */ sh     $t0, 0xB0($sp)
/* 12D8 */ jalr   $t9
/* 12DC */ sw     $t4, 0x10($sp)
/* 12E0 */ lw     $gp, 0x3C($sp)
/* 12E4 */ lhu    $t0, 0xB0($sp)
/* 12E8 */ lhu    $t1, 0xAE($sp)
/* 12EC */ lw     $v0, 0x0($s2)
/* 12F0 */ andi   $a2, $s0, 0xFFFF
/* 12F4 */ addiu  $t3, $v0, 0x8
/* 12F8 */ sw     $t3, 0x0($s2)
/* 12FC */ lw     $t5, 0xC0($sp)
/* 1300 */ lw     $t4, 0xBC($sp)
/* 1304 */ or     $v1, $v0, $zero
/* 1308 */ addu   $t7, $t5, $s1
/* 130C */ andi   $t3, $t4, 0x3FF
/* 1310 */ sll    $t5, $t3, 14
/* 1314 */ andi   $t8, $t7, 0x3FF
/* 1318 */ sll    $t9, $t8, 2
/* 131C */ or     $t6, $t5, $s3
/* 1320 */ or     $t7, $t6, $t9
/* 1324 */ sw     $t7, 0x0($v0)
/* 1328 */ lw     $t8, 0xC0($sp)
/* 132C */ lw     $t7, 0xC4($sp)
/* 1330 */ or     $t4, $s4, $zero
/* 1334 */ addu   $t3, $t8, $t4
/* 1338 */ addiu  $t5, $t3, 0x1
/* 133C */ andi   $t6, $t5, 0x3FF
/* 1340 */ andi   $t8, $t7, 0x3FF
/* 1344 */ sll    $t4, $t8, 14
/* 1348 */ sll    $t9, $t6, 2
/* 134C */ or     $t3, $t4, $t9
/* 1350 */ sw     $t3, 0x4($v0)
/* 1354 */ lw     $t5, 0x0($s6)
/* 1358 */ sb     $s7, 0x28($t5)
/* 135C */ bgez   $s5, .L136C
/* 1360 */ sra    $t6, $s5, 3
/* 1364 */ addiu  $at, $s5, 0x7
/* 1368 */ sra    $t6, $at, 3
.L136C:
/* 136C */ div    $zero, $a2, $t6
/* 1370 */ mflo   $a0
/* 1374 */ andi   $t7, $a0, 0xFF
/* 1378 */ bnez   $t6, .L1384
/* 137C */ nop
/* 1380 */ break  7
.L1384:
/* 1384 */ addiu  $at, $zero, -0x1
/* 1388 */ bne    $t6, $at, .L139C
/* 138C */ lui    $at, 0x8000
/* 1390 */ bne    $a2, $at, .L139C
/* 1394 */ nop
/* 1398 */ break  6
.L139C:
/* 139C */ andi   $a1, $a0, 0xFF
/* 13A0 */ bgtzl  $t7, .L13B0
/* 13A4 */ subu   $t8, $a2, $a1
/* 13A8 */ andi   $a1, $s7, 0xFF
/* 13AC */ subu   $t8, $a2, $a1
.L13B0:
/* 13B0 */ blez   $t8, .L153C
/* 13B4 */ or     $s1, $a1, $zero
/* 13B8 */ lhu    $t4, 0xA8($sp)
/* 13BC */ or     $s0, $zero, $zero
/* 13C0 */ subu   $s4, $t4, $a1
.L13C4:
/* 13C4 */ lw     $t3, 0x4C($sp)
/* 13C8 */ subu   $t9, $s5, $s0
/* 13CC */ or     $a0, $s2, $zero
/* 13D0 */ multu  $t9, $t3
/* 13D4 */ lw     $t9, GOT_dlSetPrimColour($gp)
/* 13D8 */ addiu  $a1, $zero, 0xFF
/* 13DC */ addiu  $a2, $zero, 0xFF
/* 13E0 */ addiu  $a3, $zero, 0xFF
/* 13E4 */ sh     $t1, 0xAE($sp)
/* 13E8 */ mflo   $t5
/* 13EC */ nop
/* 13F0 */ nop
/* 13F4 */ div    $zero, $t5, $s5
/* 13F8 */ mflo   $t6
/* 13FC */ sw     $t6, 0x10($sp)
/* 1400 */ bnez   $s5, .L140C
/* 1404 */ nop
/* 1408 */ break  7
.L140C:
/* 140C */ addiu  $at, $zero, -0x1
/* 1410 */ bne    $s5, $at, .L1424
/* 1414 */ lui    $at, 0x8000
/* 1418 */ bne    $t5, $at, .L1424
/* 141C */ nop
/* 1420 */ break  6
.L1424:
/* 1424 */ jalr   $t9
/* 1428 */ nop
/* 142C */ lw     $gp, 0x3C($sp)
/* 1430 */ lhu    $t1, 0xAE($sp)
/* 1434 */ lw     $v0, 0x0($s2)
/* 1438 */ addu   $t0, $s0, $s1
/* 143C */ or     $v1, $t1, $zero
/* 1440 */ addiu  $t7, $v0, 0x8
/* 1444 */ sw     $t7, 0x0($s2)
/* 1448 */ lw     $t5, 0xC0($sp)
/* 144C */ lw     $t8, 0xBC($sp)
/* 1450 */ addu   $t6, $t5, $t1
/* 1454 */ andi   $t4, $t8, 0x3FF
/* 1458 */ sll    $t9, $t4, 14
/* 145C */ addu   $t7, $t6, $s1
/* 1460 */ andi   $t8, $t7, 0x3FF
/* 1464 */ sll    $t4, $t8, 2
/* 1468 */ or     $t3, $t9, $s3
/* 146C */ or     $t9, $t3, $t4
/* 1470 */ sw     $t9, 0x0($v0)
/* 1474 */ lw     $t8, 0xC0($sp)
/* 1478 */ lw     $t5, 0xC4($sp)
/* 147C */ addu   $t3, $t8, $t1
/* 1480 */ andi   $t4, $t3, 0x3FF
/* 1484 */ andi   $t6, $t5, 0x3FF
/* 1488 */ sll    $t7, $t6, 14
/* 148C */ sll    $t9, $t4, 2
/* 1490 */ or     $t5, $t7, $t9
/* 1494 */ sw     $t5, 0x4($v0)
/* 1498 */ lw     $t6, 0x0($s6)
/* 149C */ addu   $t1, $v1, $s1
/* 14A0 */ sb     $s7, 0x28($t6)
/* 14A4 */ lw     $v0, 0x0($s2)
/* 14A8 */ or     $a0, $fp, $zero
/* 14AC */ addiu  $t8, $v0, 0x8
/* 14B0 */ sw     $t8, 0x0($s2)
/* 14B4 */ lw     $t5, 0xC0($sp)
/* 14B8 */ lw     $t3, 0xBC($sp)
/* 14BC */ addu   $t6, $t5, $fp
/* 14C0 */ andi   $t4, $t3, 0x3FF
/* 14C4 */ sll    $t7, $t4, 14
/* 14C8 */ addiu  $t8, $t6, 0x1
/* 14CC */ andi   $t3, $t8, 0x3FF
/* 14D0 */ sll    $t4, $t3, 2
/* 14D4 */ or     $t9, $t7, $s3
/* 14D8 */ or     $t7, $t9, $t4
/* 14DC */ sw     $t7, 0x0($v0)
/* 14E0 */ lw     $t3, 0xC0($sp)
/* 14E4 */ lw     $t5, 0xC4($sp)
/* 14E8 */ addu   $t9, $t3, $fp
/* 14EC */ subu   $t4, $t9, $s1
/* 14F0 */ andi   $t6, $t5, 0x3FF
/* 14F4 */ addiu  $t7, $t4, 0x1
/* 14F8 */ andi   $t5, $t7, 0x3FF
/* 14FC */ sll    $t8, $t6, 14
/* 1500 */ sll    $t6, $t5, 2
/* 1504 */ or     $t3, $t8, $t6
/* 1508 */ sw     $t3, 0x4($v0)
/* 150C */ lw     $t9, 0x0($s6)
/* 1510 */ andi   $t4, $t0, 0xFFFF
/* 1514 */ subu   $fp, $a0, $s1
/* 1518 */ andi   $t5, $fp, 0xFFFF
/* 151C */ slt    $at, $t4, $s4
/* 1520 */ andi   $t7, $t1, 0xFFFF
/* 1524 */ or     $t1, $t7, $zero
/* 1528 */ or     $fp, $t5, $zero
/* 152C */ or     $t0, $t4, $zero
/* 1530 */ or     $s0, $t4, $zero
/* 1534 */ bnez   $at, .L13C4
/* 1538 */ sb     $s7, 0x28($t9)
.L153C:
/* 153C */ lw     $t6, 0x4C($sp)
/* 1540 */ subu   $t8, $s5, $t0
/* 1544 */ or     $a0, $s2, $zero
/* 1548 */ multu  $t8, $t6
/* 154C */ addiu  $a1, $zero, 0xFF
/* 1550 */ addiu  $a2, $zero, 0xFF
/* 1554 */ addiu  $a3, $zero, 0xFF
/* 1558 */ sh     $t1, 0xAE($sp)
/* 155C */ mflo   $t3
/* 1560 */ nop
/* 1564 */ nop
/* 1568 */ div    $zero, $t3, $s5
/* 156C */ mflo   $t9
/* 1570 */ sw     $t9, 0x10($sp)
/* 1574 */ lw     $t9, GOT_dlSetPrimColour($gp)
/* 1578 */ bnez   $s5, .L1584
/* 157C */ nop
/* 1580 */ break  7
.L1584:
/* 1584 */ addiu  $at, $zero, -0x1
/* 1588 */ bne    $s5, $at, .L159C
/* 158C */ lui    $at, 0x8000
/* 1590 */ bne    $t3, $at, .L159C
/* 1594 */ nop
/* 1598 */ break  6
.L159C:
/* 159C */ jalr   $t9
/* 15A0 */ nop
/* 15A4 */ lw     $gp, 0x3C($sp)
/* 15A8 */ lhu    $t1, 0xAE($sp)
/* 15AC */ lw     $v0, 0x0($s2)
/* 15B0 */ addiu  $t4, $v0, 0x8
/* 15B4 */ sw     $t4, 0x0($s2)
/* 15B8 */ lw     $t7, 0xBC($sp)
/* 15BC */ lw     $t3, 0xB8($sp)
/* 15C0 */ andi   $t5, $t7, 0x3FF
/* 15C4 */ sll    $t8, $t5, 14
/* 15C8 */ andi   $t9, $t3, 0x3FF
/* 15CC */ sll    $t4, $t9, 2
/* 15D0 */ or     $t6, $t8, $s3
/* 15D4 */ or     $t7, $t6, $t4
/* 15D8 */ sw     $t7, 0x0($v0)
/* 15DC */ lw     $t9, 0xC0($sp)
/* 15E0 */ lw     $t5, 0xC4($sp)
/* 15E4 */ addu   $t6, $t9, $t1
/* 15E8 */ andi   $t4, $t6, 0x3FF
/* 15EC */ andi   $t8, $t5, 0x3FF
/* 15F0 */ sll    $t3, $t8, 14
/* 15F4 */ sll    $t7, $t4, 2
/* 15F8 */ or     $t5, $t3, $t7
/* 15FC */ sw     $t5, 0x4($v0)
/* 1600 */ lw     $t8, 0x0($s6)
/* 1604 */ sb     $s7, 0x28($t8)
/* 1608 */ lw     $v0, 0x0($s2)
/* 160C */ addiu  $t9, $v0, 0x8
/* 1610 */ sw     $t9, 0x0($s2)
/* 1614 */ lw     $t5, 0xC0($sp)
/* 1618 */ lw     $t6, 0xBC($sp)
/* 161C */ addu   $t8, $t5, $fp
/* 1620 */ andi   $t4, $t6, 0x3FF
/* 1624 */ sll    $t3, $t4, 14
/* 1628 */ addiu  $t9, $t8, 0x1
/* 162C */ andi   $t6, $t9, 0x3FF
/* 1630 */ sll    $t4, $t6, 2
/* 1634 */ or     $t7, $t3, $s3
/* 1638 */ or     $t3, $t7, $t4
/* 163C */ sw     $t3, 0x0($v0)
/* 1640 */ lw     $t6, 0xC0($sp)
/* 1644 */ lw     $t5, 0xC4($sp)
/* 1648 */ andi   $t7, $t6, 0x3FF
/* 164C */ andi   $t8, $t5, 0x3FF
/* 1650 */ sll    $t9, $t8, 14
/* 1654 */ sll    $t4, $t7, 2
/* 1658 */ or     $t3, $t9, $t4
/* 165C */ sw     $t3, 0x4($v0)
/* 1660 */ lw     $t5, 0x0($s6)
/* 1664 */ or     $a0, $s2, $zero
/* 1668 */ sb     $s7, 0x28($t5)
/* 166C */ lw     $t9, GOT_camSetScissor($gp)
/* 1670 */ jalr   $t9
/* 1674 */ nop
/* 1678 */ lw     $gp, 0x3C($sp)
.L167C:
/* 167C */ lw     $ra, 0x44($sp)
/* 1680 */ lw     $s0, 0x1C($sp)
/* 1684 */ lw     $s1, 0x20($sp)
/* 1688 */ lw     $s2, 0x24($sp)
/* 168C */ lw     $s3, 0x28($sp)
/* 1690 */ lw     $s4, 0x2C($sp)
/* 1694 */ lw     $s5, 0x30($sp)
/* 1698 */ lw     $s6, 0x34($sp)
/* 169C */ lw     $s7, 0x38($sp)
/* 16A0 */ lw     $fp, 0x40($sp)
/* 16A4 */ jr     $ra
/* 16A8 */ addiu  $sp, $sp, 0xC8
/* 16AC */ nop

dll_bss
bss_0: .space 0x4
bss_4: .space 0x4
bss_8: .space 0x4
bss_C: .space 0x1
bss_D: .space 0x1
bss_E: .space 0x2
