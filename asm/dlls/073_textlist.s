# DLL 73 (id 0x49): textlist (menu helper: a list of lines, the chosen one pulses; not in the menu table, never loaded)
# text 0x7A0, rodata 0x0, data 0x10, bss 0x10
.include "dll.inc"

dll_header 9, 1, 1
dll_ctor   textlist_ctor
dll_dtor   textlist_dtor
dll_export textlistBegin  # 0
dll_export textlistBeginNarrow  # 1
dll_export textlistAddPulsing  # 2
dll_export textlistAdd  # 3
dll_export textlistSetBackResult  # 4
dll_export textlistUpdate  # 5
dll_export textlistSetFont  # 6
dll_export textlistSetButtonsOn  # 7
dll_export textlistGetCount  # 8
dll_header_end

dll_got
got_import viGetSize, 0x10
got_import fontSetWindowCoords, 0x14
got_import fontClearWindow, 0x18
got_import fontSetWindowFont, 0x1C
got_import fontSetWindowTextColour, 0x20
got_import fontAddText, 0x24
got_func   textlistSetFont, 0x28
got_import D_8008C958, 0x2C
got_import joyGetStickSteps, 0x30
got_import joyGetPressed, 0x34
got_import bitTableGet, 0x38
dll_gp_relocs
    .word textlist_ctor
    .word textlistBegin
    .word textlistBeginNarrow
    .word textlistAddPulsing
    .word textlistAdd
    .word textlistSetBackResult
    .word textlistUpdate
    .word textlistSetFont
    .word textlistSetButtonsOn
    .word textlistGetCount
dll_data_relocs
dll_got_end

dll_text

glabel textlist_ctor
/* 0000 */ lui    $gp, 0x0
/* 0004 */ ori    $gp, $gp, 0x0
/* 0008 */ nop
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ lw     $a0, GOT_bss($gp)
/* 0014 */ lw     $v0, GOT_bss($gp)
/* 0018 */ lw     $v1, GOT_bss($gp)
/* 001C */ lw     $a1, GOT_bss($gp)
/* 0020 */ addiu  $a0, $a0, %lo(bss_1)
/* 0024 */ addiu  $v0, $v0, %lo(bss_4)
/* 0028 */ addiu  $v1, $v1, %lo(bss_2)
/* 002C */ addiu  $a1, $a1, %lo(bss_0)
/* 0030 */ sb     $zero, 0x0($v0)
/* 0034 */ lb     $t6, 0x0($v0)
/* 0038 */ lw     $at, GOT_data($gp)
/* 003C */ sh     $t6, 0x0($v1)
/* 0040 */ lh     $t7, 0x0($v1)
/* 0044 */ sb     $t7, 0x0($a0)
/* 0048 */ lb     $t8, 0x0($a0)
/* 004C */ sb     $t8, 0x0($a1)
/* 0050 */ lb     $t9, 0x0($a1)
/* 0054 */ sb     $t9, %lo(data_0)($at)
/* 0058 */ jr     $ra
/* 005C */ nop

glabel textlist_dtor
/* 0060 */ sw     $a0, 0x0($sp)
/* 0064 */ jr     $ra
/* 0068 */ nop

# Starts a list of lines at a height, over the whole screen.
# export 0
glabel textlistBegin
/* 006C */ lui    $gp, 0x0
/* 0070 */ ori    $gp, $gp, 0x0
/* 0074 */ nop
/* 0078 */ addiu  $sp, $sp, -0x30
/* 007C */ sw     $ra, 0x24($sp)
/* 0080 */ sw     $gp, 0x20($sp)
/* 0084 */ sw     $a0, 0x30($sp)
/* 0088 */ lw     $t9, GOT_viGetSize($gp)
/* 008C */ jalr   $t9
/* 0090 */ nop
/* 0094 */ lw     $gp, 0x20($sp)
/* 0098 */ sw     $v0, 0x28($sp)
/* 009C */ lw     $t9, GOT_viGetSize($gp)
/* 00A0 */ jalr   $t9
/* 00A4 */ nop
/* 00A8 */ lw     $gp, 0x20($sp)
/* 00AC */ lw     $a3, 0x28($sp)
/* 00B0 */ srl    $t7, $v0, 16
/* 00B4 */ lw     $t9, GOT_fontSetWindowCoords($gp)
/* 00B8 */ andi   $t6, $a3, 0xFFFF
/* 00BC */ or     $a3, $t6, $zero
/* 00C0 */ sw     $t7, 0x10($sp)
/* 00C4 */ addiu  $a0, $zero, 0x1
/* 00C8 */ or     $a1, $zero, $zero
/* 00CC */ jalr   $t9
/* 00D0 */ or     $a2, $zero, $zero
/* 00D4 */ lw     $gp, 0x20($sp)
/* 00D8 */ addiu  $a0, $zero, 0x1
/* 00DC */ lw     $t9, GOT_fontClearWindow($gp)
/* 00E0 */ jalr   $t9
/* 00E4 */ nop
/* 00E8 */ lw     $gp, 0x20($sp)
/* 00EC */ lw     $t8, 0x30($sp)
/* 00F0 */ addiu  $t9, $zero, -0x1
/* 00F4 */ lw     $at, GOT_bss($gp)
/* 00F8 */ lw     $ra, 0x24($sp)
/* 00FC */ sh     $t8, %lo(bss_2)($at)
/* 0100 */ lw     $at, GOT_bss($gp)
/* 0104 */ sb     $zero, %lo(bss_4)($at)
/* 0108 */ lw     $at, GOT_bss($gp)
/* 010C */ sb     $t9, %lo(bss_1)($at)
/* 0110 */ jr     $ra
/* 0114 */ addiu  $sp, $sp, 0x30

# The same with a width.
# export 1
glabel textlistBeginNarrow
/* 0118 */ lui    $gp, 0x0
/* 011C */ ori    $gp, $gp, 0x0
/* 0120 */ nop
/* 0124 */ addiu  $sp, $sp, -0x38
/* 0128 */ sw     $ra, 0x24($sp)
/* 012C */ sw     $gp, 0x20($sp)
/* 0130 */ sw     $a0, 0x38($sp)
/* 0134 */ sw     $a1, 0x3C($sp)
/* 0138 */ lw     $t9, GOT_viGetSize($gp)
/* 013C */ jalr   $t9
/* 0140 */ nop
/* 0144 */ lw     $t7, 0x38($sp)
/* 0148 */ andi   $t6, $v0, 0xFFFF
/* 014C */ lw     $gp, 0x20($sp)
/* 0150 */ subu   $t8, $t6, $t7
/* 0154 */ srl    $t9, $t8, 1
/* 0158 */ sw     $t9, 0x34($sp)
/* 015C */ lw     $t9, GOT_viGetSize($gp)
/* 0160 */ jalr   $t9
/* 0164 */ nop
/* 0168 */ lw     $gp, 0x20($sp)
/* 016C */ sw     $v0, 0x2C($sp)
/* 0170 */ lw     $t9, GOT_viGetSize($gp)
/* 0174 */ jalr   $t9
/* 0178 */ nop
/* 017C */ lw     $gp, 0x20($sp)
/* 0180 */ lw     $t0, 0x2C($sp)
/* 0184 */ lw     $a1, 0x34($sp)
/* 0188 */ lw     $t9, GOT_fontSetWindowCoords($gp)
/* 018C */ srl    $t2, $v0, 16
/* 0190 */ andi   $t1, $t0, 0xFFFF
/* 0194 */ sw     $t2, 0x10($sp)
/* 0198 */ addiu  $a0, $zero, 0x1
/* 019C */ or     $a2, $zero, $zero
/* 01A0 */ jalr   $t9
/* 01A4 */ subu   $a3, $t1, $a1
/* 01A8 */ lw     $gp, 0x20($sp)
/* 01AC */ addiu  $a0, $zero, 0x1
/* 01B0 */ addiu  $a1, $zero, 0x4
/* 01B4 */ lw     $t9, GOT_fontSetWindowFont($gp)
/* 01B8 */ jalr   $t9
/* 01BC */ nop
/* 01C0 */ lw     $gp, 0x20($sp)
/* 01C4 */ addiu  $a0, $zero, 0x1
/* 01C8 */ lw     $t9, GOT_fontClearWindow($gp)
/* 01CC */ jalr   $t9
/* 01D0 */ nop
/* 01D4 */ lw     $gp, 0x20($sp)
/* 01D8 */ lw     $t3, 0x3C($sp)
/* 01DC */ addiu  $t4, $zero, -0x1
/* 01E0 */ lw     $at, GOT_bss($gp)
/* 01E4 */ lw     $ra, 0x24($sp)
/* 01E8 */ sh     $t3, %lo(bss_2)($at)
/* 01EC */ lw     $at, GOT_bss($gp)
/* 01F0 */ sb     $zero, %lo(bss_4)($at)
/* 01F4 */ lw     $at, GOT_bss($gp)
/* 01F8 */ sb     $t4, %lo(bss_1)($at)
/* 01FC */ jr     $ra
/* 0200 */ addiu  $sp, $sp, 0x38

# Adds a line; the chosen one pulses.
# export 2
glabel textlistAddPulsing
/* 0204 */ lui    $gp, 0x0
/* 0208 */ ori    $gp, $gp, 0x0
/* 020C */ nop
/* 0210 */ addiu  $sp, $sp, -0x38
/* 0214 */ sw     $ra, 0x24($sp)
/* 0218 */ sw     $gp, 0x20($sp)
/* 021C */ sw     $a1, 0x3C($sp)
/* 0220 */ sw     $a2, 0x40($sp)
/* 0224 */ lw     $t6, GOT_bss($gp)
/* 0228 */ lui    $at, 0x42C8
/* 022C */ addiu  $a1, $zero, 0xFF
/* 0230 */ lb     $t6, %lo(bss_4)($t6)
/* 0234 */ addiu  $a2, $zero, 0xFF
/* 0238 */ addiu  $t1, $zero, 0xFF
/* 023C */ bne    $a3, $t6, .L3D0
/* 0240 */ nop
/* 0244 */ mtc1   $at, $f14
/* 0248 */ lw     $at, GOT_bss($gp)
/* 024C */ addiu  $a1, $zero, 0xFF
/* 0250 */ sb     $a0, %lo(bss_0)($at)
/* 0254 */ lw     $at, GOT_bss($gp)
/* 0258 */ addiu  $a0, $zero, 0x1
/* 025C */ lwc1   $f2, %lo(bss_8)($at)
/* 0260 */ c.le.s $f2, $f14
/* 0264 */ nop
/* 0268 */ bc1fl  .L2C8
/* 026C */ sub.s  $f18, $f2, $f14
/* 0270 */ div.s  $f0, $f2, $f14
/* 0274 */ lui    $at, 0x437F
/* 0278 */ mtc1   $at, $f16
/* 027C */ lui    $at, 0x3F80
/* 0280 */ mtc1   $at, $f10
/* 0284 */ mul.s  $f4, $f0, $f16
/* 0288 */ sub.s  $f18, $f10, $f0
/* 028C */ trunc.w.s $f6, $f4
/* 0290 */ mul.s  $f4, $f18, $f16
/* 0294 */ mfc1   $t8, $f6
/* 0298 */ nop
/* 029C */ mtc1   $t8, $f8
/* 02A0 */ trunc.w.s $f6, $f4
/* 02A4 */ cvt.s.w $f12, $f8
/* 02A8 */ mfc1   $t0, $f6
/* 02AC */ nop
/* 02B0 */ mtc1   $t0, $f8
/* 02B4 */ nop
/* 02B8 */ cvt.s.w $f10, $f8
/* 02BC */ b      .L318
/* 02C0 */ swc1   $f10, 0x2C($sp)
/* 02C4 */ sub.s  $f18, $f2, $f14
.L2C8:
/* 02C8 */ lui    $at, 0x437F
/* 02CC */ mtc1   $at, $f16
/* 02D0 */ lui    $at, 0x3F80
/* 02D4 */ div.s  $f0, $f18, $f14
/* 02D8 */ mtc1   $at, $f18
/* 02DC */ mul.s  $f4, $f0, $f16
/* 02E0 */ trunc.w.s $f6, $f4
/* 02E4 */ sub.s  $f4, $f18, $f0
/* 02E8 */ mfc1   $t2, $f6
/* 02EC */ mul.s  $f6, $f4, $f16
/* 02F0 */ mtc1   $t2, $f8
/* 02F4 */ nop
/* 02F8 */ cvt.s.w $f10, $f8
/* 02FC */ trunc.w.s $f8, $f6
/* 0300 */ swc1   $f10, 0x2C($sp)
/* 0304 */ mfc1   $t4, $f8
/* 0308 */ nop
/* 030C */ mtc1   $t4, $f10
/* 0310 */ nop
/* 0314 */ cvt.s.w $f12, $f10
.L318:
/* 0318 */ trunc.w.s $f18, $f12
/* 031C */ lw     $t9, GOT_fontSetWindowTextColour($gp)
/* 0320 */ addiu  $a2, $zero, 0xFF
/* 0324 */ addiu  $a3, $zero, 0xFF
/* 0328 */ mfc1   $t6, $f18
/* 032C */ sw     $zero, 0x10($sp)
/* 0330 */ jalr   $t9
/* 0334 */ sw     $t6, 0x14($sp)
/* 0338 */ lw     $gp, 0x20($sp)
/* 033C */ addiu  $a0, $zero, 0x1
/* 0340 */ addiu  $a1, $zero, 0x4
/* 0344 */ lw     $t9, GOT_fontSetWindowFont($gp)
/* 0348 */ jalr   $t9
/* 034C */ nop
/* 0350 */ lw     $gp, 0x20($sp)
/* 0354 */ addiu  $t7, $zero, 0x1
/* 0358 */ addiu  $t8, $zero, 0x4
/* 035C */ lw     $t9, GOT_fontAddText($gp)
/* 0360 */ lw     $a2, GOT_bss($gp)
/* 0364 */ sw     $t8, 0x14($sp)
/* 0368 */ sw     $t7, 0x10($sp)
/* 036C */ addiu  $a0, $zero, 0x1
/* 0370 */ addiu  $a1, $zero, -0x8000
/* 0374 */ lw     $a3, 0x3C($sp)
/* 0378 */ jalr   $t9
/* 037C */ lh     $a2, %lo(bss_2)($a2)
/* 0380 */ lwc1   $f4, 0x2C($sp)
/* 0384 */ lw     $gp, 0x20($sp)
/* 0388 */ addiu  $a0, $zero, 0x1
/* 038C */ trunc.w.s $f6, $f4
/* 0390 */ lw     $t9, GOT_fontSetWindowTextColour($gp)
/* 0394 */ addiu  $a1, $zero, 0xFF
/* 0398 */ addiu  $a2, $zero, 0xFF
/* 039C */ mfc1   $t0, $f6
/* 03A0 */ addiu  $a3, $zero, 0xFF
/* 03A4 */ sw     $zero, 0x10($sp)
/* 03A8 */ jalr   $t9
/* 03AC */ sw     $t0, 0x14($sp)
/* 03B0 */ lw     $gp, 0x20($sp)
/* 03B4 */ addiu  $a0, $zero, 0x1
/* 03B8 */ addiu  $a1, $zero, 0x5
/* 03BC */ lw     $t9, GOT_fontSetWindowFont($gp)
/* 03C0 */ jalr   $t9
/* 03C4 */ nop
/* 03C8 */ b      .L404
/* 03CC */ lw     $gp, 0x20($sp)
.L3D0:
/* 03D0 */ lw     $t9, GOT_fontSetWindowTextColour($gp)
/* 03D4 */ addiu  $a0, $zero, 0x1
/* 03D8 */ addiu  $a3, $zero, 0xFF
/* 03DC */ sw     $zero, 0x10($sp)
/* 03E0 */ jalr   $t9
/* 03E4 */ sw     $t1, 0x14($sp)
/* 03E8 */ lw     $gp, 0x20($sp)
/* 03EC */ addiu  $a0, $zero, 0x1
/* 03F0 */ addiu  $a1, $zero, 0x5
/* 03F4 */ lw     $t9, GOT_fontSetWindowFont($gp)
/* 03F8 */ jalr   $t9
/* 03FC */ nop
/* 0400 */ lw     $gp, 0x20($sp)
.L404:
/* 0404 */ lw     $t9, GOT_fontAddText($gp)
/* 0408 */ lw     $a2, GOT_bss($gp)
/* 040C */ addiu  $t2, $zero, 0x1
/* 0410 */ addiu  $t3, $zero, 0x4
/* 0414 */ sw     $t3, 0x14($sp)
/* 0418 */ sw     $t2, 0x10($sp)
/* 041C */ addiu  $a0, $zero, 0x1
/* 0420 */ addiu  $a1, $zero, -0x8000
/* 0424 */ lw     $a3, 0x3C($sp)
/* 0428 */ jalr   $t9
/* 042C */ lh     $a2, %lo(bss_2)($a2)
/* 0430 */ lw     $gp, 0x20($sp)
/* 0434 */ lw     $t5, 0x40($sp)
/* 0438 */ lw     $ra, 0x24($sp)
/* 043C */ lw     $t4, GOT_bss($gp)
/* 0440 */ lw     $at, GOT_bss($gp)
/* 0444 */ lw     $t7, GOT_bss($gp)
/* 0448 */ lh     $t4, %lo(bss_2)($t4)
/* 044C */ lb     $t7, %lo(bss_4)($t7)
/* 0450 */ addu   $t6, $t4, $t5
/* 0454 */ sh     $t6, %lo(bss_2)($at)
/* 0458 */ lw     $at, GOT_bss($gp)
/* 045C */ addiu  $t8, $t7, 0x1
/* 0460 */ sb     $t8, %lo(bss_4)($at)
/* 0464 */ jr     $ra
/* 0468 */ addiu  $sp, $sp, 0x38

# Adds a line; the chosen one has another font.
# export 3
glabel textlistAdd
/* 046C */ lui    $gp, 0x0
/* 0470 */ ori    $gp, $gp, 0x0
/* 0474 */ nop
/* 0478 */ addiu  $sp, $sp, -0x28
/* 047C */ sw     $ra, 0x24($sp)
/* 0480 */ sw     $gp, 0x20($sp)
/* 0484 */ sw     $a0, 0x28($sp)
/* 0488 */ sw     $a1, 0x2C($sp)
/* 048C */ sw     $a2, 0x30($sp)
/* 0490 */ sw     $a3, 0x34($sp)
/* 0494 */ lw     $t7, GOT_bss($gp)
/* 0498 */ lw     $t6, 0x38($sp)
/* 049C */ lw     $t9, GOT_textlistSetFont($gp)
/* 04A0 */ lb     $t7, %lo(bss_4)($t7)
/* 04A4 */ xor    $a0, $t6, $t7
/* 04A8 */ jalr   $t9
/* 04AC */ sltiu  $a0, $a0, 0x1
/* 04B0 */ lw     $gp, 0x20($sp)
/* 04B4 */ lw     $t8, 0x38($sp)
/* 04B8 */ lw     $t0, 0x28($sp)
/* 04BC */ lw     $v0, GOT_bss($gp)
/* 04C0 */ addiu  $a0, $zero, 0x1
/* 04C4 */ addiu  $t1, $zero, 0x1
/* 04C8 */ addiu  $v0, $v0, %lo(bss_4)
/* 04CC */ lb     $t9, 0x0($v0)
/* 04D0 */ addiu  $t2, $zero, 0x4
/* 04D4 */ bne    $t8, $t9, .L4E4
/* 04D8 */ nop
/* 04DC */ lw     $at, GOT_bss($gp)
/* 04E0 */ sb     $t0, %lo(bss_0)($at)
.L4E4:
/* 04E4 */ lw     $t9, GOT_fontAddText($gp)
/* 04E8 */ lw     $a2, GOT_bss($gp)
/* 04EC */ lw     $a1, 0x30($sp)
/* 04F0 */ lw     $a3, 0x2C($sp)
/* 04F4 */ sw     $t1, 0x10($sp)
/* 04F8 */ sw     $t2, 0x14($sp)
/* 04FC */ jalr   $t9
/* 0500 */ lh     $a2, %lo(bss_2)($a2)
/* 0504 */ lw     $gp, 0x20($sp)
/* 0508 */ lw     $t4, 0x34($sp)
/* 050C */ lw     $v0, GOT_bss($gp)
/* 0510 */ lw     $v1, GOT_bss($gp)
/* 0514 */ addiu  $v0, $v0, %lo(bss_4)
/* 0518 */ addiu  $v1, $v1, %lo(bss_2)
/* 051C */ lh     $t3, 0x0($v1)
/* 0520 */ lb     $t6, 0x0($v0)
/* 0524 */ addu   $t5, $t3, $t4
/* 0528 */ addiu  $t7, $t6, 0x1
/* 052C */ sh     $t5, 0x0($v1)
/* 0530 */ sb     $t7, 0x0($v0)
/* 0534 */ lw     $ra, 0x24($sp)
/* 0538 */ jr     $ra
/* 053C */ addiu  $sp, $sp, 0x28

# value that textlistUpdate returns for the B button; -1 (nothing) at the start of a list
# export 4
glabel textlistSetBackResult
/* 0540 */ lui    $gp, 0x0
/* 0544 */ ori    $gp, $gp, 0x0
/* 0548 */ nop
/* 054C */ lw     $at, GOT_bss($gp)
/* 0550 */ sb     $a0, %lo(bss_1)($at)
/* 0554 */ jr     $ra
/* 0558 */ nop

# Moves the choice with the stick, with wrap, and reads the buttons.
# export 5
glabel textlistUpdate
/* 055C */ lui    $gp, 0x0
/* 0560 */ ori    $gp, $gp, 0x0
/* 0564 */ nop
/* 0568 */ lw     $v0, GOT_bss($gp)
/* 056C */ addiu  $sp, $sp, -0x30
/* 0570 */ lui    $at, 0x4348
/* 0574 */ mtc1   $at, $f2
/* 0578 */ sw     $ra, 0x1C($sp)
/* 057C */ sw     $gp, 0x18($sp)
/* 0580 */ or     $a3, $a0, $zero
/* 0584 */ addiu  $v0, $v0, %lo(bss_8)
/* 0588 */ lw     $at, GOT_D_8008C958($gp)
/* 058C */ lwc1   $f4, 0x0($v0)
/* 0590 */ or     $a0, $zero, $zero
/* 0594 */ lwc1   $f6, 0x0($at)
/* 0598 */ add.s  $f8, $f4, $f6
/* 059C */ swc1   $f8, 0x0($v0)
/* 05A0 */ lwc1   $f0, 0x0($v0)
/* 05A4 */ c.lt.s $f2, $f0
/* 05A8 */ nop
/* 05AC */ bc1f   .L5BC
/* 05B0 */ nop
/* 05B4 */ sub.s  $f10, $f0, $f2
/* 05B8 */ swc1   $f10, 0x0($v0)
.L5BC:
/* 05BC */ lw     $t9, GOT_joyGetStickSteps($gp)
/* 05C0 */ addiu  $a1, $sp, 0x2B
/* 05C4 */ addiu  $a2, $sp, 0x2A
/* 05C8 */ jalr   $t9
/* 05CC */ sw     $a3, 0x30($sp)
/* 05D0 */ lb     $v0, 0x2A($sp)
/* 05D4 */ lw     $gp, 0x18($sp)
/* 05D8 */ lw     $a3, 0x30($sp)
/* 05DC */ bgez   $v0, .L5F4
/* 05E0 */ nop
/* 05E4 */ lw     $t6, 0x0($a3)
/* 05E8 */ addiu  $t7, $t6, 0x1
/* 05EC */ b      .L608
/* 05F0 */ sw     $t7, 0x0($a3)
.L5F4:
/* 05F4 */ blezl  $v0, .L60C
/* 05F8 */ lw     $v0, 0x0($a3)
/* 05FC */ lw     $t8, 0x0($a3)
/* 0600 */ addiu  $t9, $t8, -0x1
/* 0604 */ sw     $t9, 0x0($a3)
.L608:
/* 0608 */ lw     $v0, 0x0($a3)
.L60C:
/* 060C */ bgez   $v0, .L624
/* 0610 */ nop
/* 0614 */ lw     $t0, GOT_bss($gp)
/* 0618 */ lb     $t0, %lo(bss_4)($t0)
/* 061C */ addiu  $v0, $t0, -0x1
/* 0620 */ sw     $v0, 0x0($a3)
.L624:
/* 0624 */ lw     $t2, GOT_bss($gp)
/* 0628 */ lb     $t2, %lo(bss_4)($t2)
/* 062C */ slt    $at, $v0, $t2
/* 0630 */ bnez   $at, .L63C
/* 0634 */ nop
/* 0638 */ sw     $zero, 0x0($a3)
.L63C:
/* 063C */ lw     $t3, GOT_data($gp)
/* 0640 */ lb     $t3, %lo(data_0)($t3)
/* 0644 */ beqz   $t3, .L6B0
/* 0648 */ nop
/* 064C */ lw     $t9, GOT_joyGetPressed($gp)
/* 0650 */ or     $a0, $zero, $zero
/* 0654 */ jalr   $t9
/* 0658 */ nop
/* 065C */ andi   $t4, $v0, 0x9000
/* 0660 */ lw     $gp, 0x18($sp)
/* 0664 */ beqz   $t4, .L698
/* 0668 */ or     $a1, $v0, $zero
/* 066C */ lw     $t9, GOT_bitTableGet($gp)
/* 0670 */ addiu  $a0, $zero, 0x44F
/* 0674 */ sw     $v0, 0x2C($sp)
/* 0678 */ jalr   $t9
/* 067C */ nop
/* 0680 */ lw     $gp, 0x18($sp)
/* 0684 */ bnez   $v0, .L698
/* 0688 */ lw     $a1, 0x2C($sp)
/* 068C */ lw     $v0, GOT_bss($gp)
/* 0690 */ b      .L6C0
/* 0694 */ lb     $v0, %lo(bss_0)($v0)
.L698:
/* 0698 */ andi   $t5, $a1, 0x4000
/* 069C */ beqz   $t5, .L6B0
/* 06A0 */ nop
/* 06A4 */ lw     $v0, GOT_bss($gp)
/* 06A8 */ b      .L6C0
/* 06AC */ lb     $v0, %lo(bss_1)($v0)
.L6B0:
/* 06B0 */ lw     $at, GOT_data($gp)
/* 06B4 */ addiu  $t6, $zero, 0x1
/* 06B8 */ addiu  $v0, $zero, -0x1
/* 06BC */ sb     $t6, %lo(data_0)($at)
.L6C0:
/* 06C0 */ lw     $ra, 0x1C($sp)
/* 06C4 */ addiu  $sp, $sp, 0x30
/* 06C8 */ jr     $ra
/* 06CC */ nop

# Font for a chosen or a normal line.
# export 6
glabel textlistSetFont
/* 06D0 */ lui    $gp, 0x0
/* 06D4 */ ori    $gp, $gp, 0x0
/* 06D8 */ nop
/* 06DC */ addiu  $sp, $sp, -0x28
/* 06E0 */ sw     $ra, 0x24($sp)
/* 06E4 */ sw     $gp, 0x20($sp)
/* 06E8 */ sw     $a0, 0x28($sp)
/* 06EC */ lw     $t9, GOT_fontSetWindowTextColour($gp)
/* 06F0 */ addiu  $t6, $zero, 0xFF
/* 06F4 */ sw     $t6, 0x14($sp)
/* 06F8 */ addiu  $a0, $zero, 0x1
/* 06FC */ addiu  $a1, $zero, 0xFF
/* 0700 */ addiu  $a2, $zero, 0xFF
/* 0704 */ addiu  $a3, $zero, 0xFF
/* 0708 */ jalr   $t9
/* 070C */ sw     $zero, 0x10($sp)
/* 0710 */ lw     $t7, 0x28($sp)
/* 0714 */ lw     $gp, 0x20($sp)
/* 0718 */ bnez   $t7, .L73C
/* 071C */ nop
/* 0720 */ lw     $t9, GOT_fontSetWindowFont($gp)
/* 0724 */ addiu  $a0, $zero, 0x1
/* 0728 */ addiu  $a1, $zero, 0x4
/* 072C */ jalr   $t9
/* 0730 */ nop
/* 0734 */ b      .L754
/* 0738 */ lw     $gp, 0x20($sp)
.L73C:
/* 073C */ lw     $t9, GOT_fontSetWindowFont($gp)
/* 0740 */ addiu  $a0, $zero, 0x1
/* 0744 */ addiu  $a1, $zero, 0x5
/* 0748 */ jalr   $t9
/* 074C */ nop
/* 0750 */ lw     $gp, 0x20($sp)
.L754:
/* 0754 */ lw     $ra, 0x24($sp)
/* 0758 */ addiu  $sp, $sp, 0x28
/* 075C */ jr     $ra
/* 0760 */ nop

# with 0 the next textlistUpdate ignores the buttons once
# export 7
glabel textlistSetButtonsOn
/* 0764 */ lui    $gp, 0x0
/* 0768 */ ori    $gp, $gp, 0x0
/* 076C */ nop
/* 0770 */ lw     $at, GOT_data($gp)
/* 0774 */ sb     $a0, %lo(data_0)($at)
/* 0778 */ jr     $ra
/* 077C */ nop

# Number of lines.
# export 8
glabel textlistGetCount
/* 0780 */ lui    $gp, 0x0
/* 0784 */ ori    $gp, $gp, 0x0
/* 0788 */ nop
/* 078C */ lw     $v0, GOT_bss($gp)
/* 0790 */ lb     $v0, %lo(bss_4)($v0)
/* 0794 */ jr     $ra
/* 0798 */ nop
/* 079C */ nop

dll_data
data_0:
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000

dll_bss
bss_0: .space 0x1
bss_1: .space 0x1
bss_2: .space 0x2
bss_4: .space 0x4
bss_8: .space 0x8
