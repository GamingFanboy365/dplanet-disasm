# DLL 75 (id 0x4B): cmdmenu (in-game C button command menu; loaded with DLL 76 by loadMenuDlls)
# text 0xDA0, rodata 0x0, data 0x20, bss 0x20
.include "dll.inc"

dll_header 12, 1, 1
dll_ctor   cmdmenu_ctor
dll_dtor   cmdmenu_dtor
dll_export cmdmenuCreateSlider  # 0
dll_export cmdmenuCreateTickBox  # 1
dll_export cmdmenuCreateChoice  # 2
dll_export cmdmenuFree  # 3
dll_export cmdmenuUpdate  # 4
dll_export cmdmenuDraw  # 5
dll_export cmdmenuIsSelected  # 6
dll_export cmdmenuSetSelected  # 7
dll_export cmdmenuGetValue  # 8
dll_export cmdmenuSetValue  # 9
dll_export cmdmenuHasChanged  # 10
dll_export cmdmenuSetEnabled  # 11
dll_header_end

dll_got
got_import texLoad, 0x10
got_import texFreeTexture, 0x14
got_import mmAlloc, 0x18
got_import mmFree, 0x1C
got_import menuGetBounds, 0x20
got_import menuGrowBounds, 0x24
got_import joyGetStickSteps, 0x28
got_import gDLL_amsfx, 0x2C
got_import joyClampStickX, 0x30
got_import D_8008C958, 0x34
got_import joyGetPressed, 0x38
got_import texDrawRectWhole, 0x3C
got_import fontSetWindowFont, 0x40
got_import fontSetWindowTextColour, 0x44
got_import fontAddText, 0x48
got_import fontGetTextWidth, 0x4C
dll_gp_relocs
    .word cmdmenu_ctor
    .word cmdmenu_dtor
    .word cmdmenuCreateSlider
    .word cmdmenuCreateTickBox
    .word cmdmenuCreateChoice
    .word cmdmenuFree
    .word cmdmenuUpdate
    .word cmdmenuDraw
    .word cmdmenuDrawSlider
    .word cmdmenuDrawTickBox
    .word cmdmenuDrawChoice
dll_data_relocs
dll_got_end

dll_text

glabel cmdmenu_ctor
/* 0000 */ lui    $gp, 0x0
/* 0004 */ ori    $gp, $gp, 0x0
/* 0008 */ nop
/* 000C */ addiu  $sp, $sp, -0x28
/* 0010 */ sw     $ra, 0x24($sp)
/* 0014 */ sw     $gp, 0x20($sp)
/* 0018 */ sw     $s2, 0x1C($sp)
/* 001C */ sw     $s1, 0x18($sp)
/* 0020 */ sw     $s0, 0x14($sp)
/* 0024 */ sw     $a0, 0x28($sp)
/* 0028 */ lw     $s1, GOT_data($gp)
/* 002C */ lw     $s0, GOT_bss($gp)
/* 0030 */ lw     $s2, GOT_bss($gp)
/* 0034 */ addiu  $s1, $s1, %lo(data_0)
/* 0038 */ addiu  $s0, $s0, %lo(bss_0)
/* 003C */ addiu  $s2, $s2, %lo(bss_1C)
.L40:
/* 0040 */ lw     $t9, GOT_texLoad($gp)
/* 0044 */ lh     $a0, 0x0($s1)
/* 0048 */ jalr   $t9
/* 004C */ nop
/* 0050 */ addiu  $s0, $s0, 0x4
/* 0054 */ addiu  $s1, $s1, 0x2
/* 0058 */ lw     $gp, 0x20($sp)
/* 005C */ bne    $s0, $s2, .L40
/* 0060 */ sw     $v0, -0x4($s0)
/* 0064 */ lw     $ra, 0x24($sp)
/* 0068 */ lw     $s0, 0x14($sp)
/* 006C */ lw     $s1, 0x18($sp)
/* 0070 */ lw     $s2, 0x1C($sp)
/* 0074 */ jr     $ra
/* 0078 */ addiu  $sp, $sp, 0x28

glabel cmdmenu_dtor
/* 007C */ lui    $gp, 0x0
/* 0080 */ ori    $gp, $gp, 0x0
/* 0084 */ nop
/* 0088 */ addiu  $sp, $sp, -0x28
/* 008C */ sw     $ra, 0x24($sp)
/* 0090 */ sw     $gp, 0x20($sp)
/* 0094 */ sw     $s1, 0x1C($sp)
/* 0098 */ sw     $s0, 0x18($sp)
/* 009C */ sw     $a0, 0x28($sp)
/* 00A0 */ lw     $s0, GOT_bss($gp)
/* 00A4 */ lw     $s1, GOT_bss($gp)
/* 00A8 */ addiu  $s0, $s0, %lo(bss_0)
/* 00AC */ addiu  $s1, $s1, %lo(bss_1C)
.LB0:
/* 00B0 */ lw     $t9, GOT_texFreeTexture($gp)
/* 00B4 */ lw     $a0, 0x0($s0)
/* 00B8 */ jalr   $t9
/* 00BC */ nop
/* 00C0 */ addiu  $s0, $s0, 0x4
/* 00C4 */ bne    $s0, $s1, .LB0
/* 00C8 */ lw     $gp, 0x20($sp)
/* 00CC */ lw     $ra, 0x24($sp)
/* 00D0 */ lw     $s0, 0x18($sp)
/* 00D4 */ lw     $s1, 0x1C($sp)
/* 00D8 */ jr     $ra
/* 00DC */ addiu  $sp, $sp, 0x28

# Creates a slider with limits and a value.
# export 0
glabel cmdmenuCreateSlider
/* 00E0 */ lui    $gp, 0x0
/* 00E4 */ ori    $gp, $gp, 0x0
/* 00E8 */ nop
/* 00EC */ addiu  $sp, $sp, -0x28
/* 00F0 */ sw     $a3, 0x34($sp)
/* 00F4 */ sll    $t6, $a3, 16
/* 00F8 */ sra    $a3, $t6, 16
/* 00FC */ sw     $ra, 0x1C($sp)
/* 0100 */ sw     $gp, 0x18($sp)
/* 0104 */ sw     $a0, 0x28($sp)
/* 0108 */ sw     $a1, 0x2C($sp)
/* 010C */ sw     $a2, 0x30($sp)
/* 0110 */ lh     $t8, 0x3A($sp)
/* 0114 */ lh     $t9, 0x32($sp)
/* 0118 */ lw     $t0, GOT_bss($gp)
/* 011C */ addiu  $a0, $zero, 0x10
/* 0120 */ slt    $at, $t8, $t9
/* 0124 */ beqz   $at, .L130
/* 0128 */ lw     $t0, %lo(bss_0)($t0)
/* 012C */ sh     $t9, 0x3A($sp)
.L130:
/* 0130 */ lh     $t1, 0x3A($sp)
/* 0134 */ addiu  $a1, $zero, 0x5
/* 0138 */ slt    $at, $a3, $t1
/* 013C */ beqz   $at, .L148
/* 0140 */ nop
/* 0144 */ sh     $a3, 0x3A($sp)
.L148:
/* 0148 */ lw     $t9, GOT_mmAlloc($gp)
/* 014C */ or     $a2, $zero, $zero
/* 0150 */ sh     $a3, 0x36($sp)
/* 0154 */ jalr   $t9
/* 0158 */ sw     $t0, 0x20($sp)
/* 015C */ lh     $a3, 0x36($sp)
/* 0160 */ lw     $t0, 0x20($sp)
/* 0164 */ lw     $gp, 0x18($sp)
/* 0168 */ sb     $zero, 0x5($v0)
/* 016C */ lh     $t2, 0x3A($sp)
/* 0170 */ addiu  $t6, $zero, 0x4
/* 0174 */ sh     $t2, 0xC($v0)
/* 0178 */ lh     $t3, 0x32($sp)
/* 017C */ sh     $a3, 0xA($v0)
/* 0180 */ sh     $t3, 0x8($v0)
/* 0184 */ lh     $t4, 0x2A($sp)
/* 0188 */ sh     $t4, 0x0($v0)
/* 018C */ lh     $t5, 0x2E($sp)
/* 0190 */ sb     $zero, 0x4($v0)
/* 0194 */ sb     $t6, 0x6($v0)
/* 0198 */ sh     $t5, 0x2($v0)
/* 019C */ lbu    $t8, 0x1B($t0)
/* 01A0 */ lbu    $t7, 0x0($t0)
/* 01A4 */ andi   $t9, $t8, 0xF0
/* 01A8 */ sll    $t1, $t9, 4
/* 01AC */ or     $v1, $t7, $t1
/* 01B0 */ addiu  $t2, $v1, -0x8
/* 01B4 */ sh     $t2, 0xE($v0)
/* 01B8 */ lw     $ra, 0x1C($sp)
/* 01BC */ jr     $ra
/* 01C0 */ addiu  $sp, $sp, 0x28

# Creates a box with two states.
# export 1
glabel cmdmenuCreateTickBox
/* 01C4 */ lui    $gp, 0x0
/* 01C8 */ ori    $gp, $gp, 0x0
/* 01CC */ nop
/* 01D0 */ addiu  $sp, $sp, -0x20
/* 01D4 */ sw     $a3, 0x2C($sp)
/* 01D8 */ sll    $t6, $a3, 16
/* 01DC */ sra    $a3, $t6, 16
/* 01E0 */ sw     $ra, 0x1C($sp)
/* 01E4 */ sw     $gp, 0x18($sp)
/* 01E8 */ sw     $a0, 0x20($sp)
/* 01EC */ sw     $a1, 0x24($sp)
/* 01F0 */ sw     $a2, 0x28($sp)
/* 01F4 */ lh     $t8, 0x32($sp)
/* 01F8 */ lh     $t9, 0x2A($sp)
/* 01FC */ addiu  $a0, $zero, 0xE
/* 0200 */ slt    $at, $t8, $t9
/* 0204 */ beql   $at, $zero, .L214
/* 0208 */ lh     $t0, 0x32($sp)
/* 020C */ sh     $t9, 0x32($sp)
/* 0210 */ lh     $t0, 0x32($sp)
.L214:
/* 0214 */ slt    $at, $a3, $t0
/* 0218 */ beqz   $at, .L224
/* 021C */ nop
/* 0220 */ sh     $a3, 0x32($sp)
.L224:
/* 0224 */ lw     $t9, GOT_mmAlloc($gp)
/* 0228 */ addiu  $a1, $zero, 0x5
/* 022C */ or     $a2, $zero, $zero
/* 0230 */ jalr   $t9
/* 0234 */ sh     $a3, 0x2E($sp)
/* 0238 */ lh     $a3, 0x2E($sp)
/* 023C */ lw     $gp, 0x18($sp)
/* 0240 */ addiu  $t1, $zero, 0x1
/* 0244 */ sb     $t1, 0x5($v0)
/* 0248 */ lh     $t2, 0x32($sp)
/* 024C */ addiu  $t6, $zero, 0x4
/* 0250 */ sh     $t2, 0xC($v0)
/* 0254 */ lh     $t3, 0x2A($sp)
/* 0258 */ sh     $a3, 0xA($v0)
/* 025C */ sh     $t3, 0x8($v0)
/* 0260 */ lh     $t4, 0x22($sp)
/* 0264 */ sh     $t4, 0x0($v0)
/* 0268 */ lh     $t5, 0x26($sp)
/* 026C */ sb     $zero, 0x4($v0)
/* 0270 */ sb     $t6, 0x6($v0)
/* 0274 */ sh     $t5, 0x2($v0)
/* 0278 */ lw     $ra, 0x1C($sp)
/* 027C */ jr     $ra
/* 0280 */ addiu  $sp, $sp, 0x20

# Creates a list of texts of which one is shown.
# export 2
glabel cmdmenuCreateChoice
/* 0284 */ lui    $gp, 0x0
/* 0288 */ ori    $gp, $gp, 0x0
/* 028C */ nop
/* 0290 */ addiu  $sp, $sp, -0x20
/* 0294 */ sw     $a3, 0x2C($sp)
/* 0298 */ sll    $t6, $a3, 16
/* 029C */ sra    $a3, $t6, 16
/* 02A0 */ sw     $ra, 0x1C($sp)
/* 02A4 */ sw     $gp, 0x18($sp)
/* 02A8 */ sw     $a0, 0x20($sp)
/* 02AC */ sw     $a1, 0x24($sp)
/* 02B0 */ sw     $a2, 0x28($sp)
/* 02B4 */ lh     $t8, 0x32($sp)
/* 02B8 */ lh     $t9, 0x2A($sp)
/* 02BC */ addiu  $a0, $zero, 0x18
/* 02C0 */ slt    $at, $t8, $t9
/* 02C4 */ beql   $at, $zero, .L2D4
/* 02C8 */ lh     $t0, 0x32($sp)
/* 02CC */ sh     $t9, 0x32($sp)
/* 02D0 */ lh     $t0, 0x32($sp)
.L2D4:
/* 02D4 */ slt    $at, $a3, $t0
/* 02D8 */ beqz   $at, .L2E4
/* 02DC */ nop
/* 02E0 */ sh     $a3, 0x32($sp)
.L2E4:
/* 02E4 */ lw     $t9, GOT_mmAlloc($gp)
/* 02E8 */ addiu  $a1, $zero, 0x5
/* 02EC */ or     $a2, $zero, $zero
/* 02F0 */ jalr   $t9
/* 02F4 */ sh     $a3, 0x2E($sp)
/* 02F8 */ lh     $a3, 0x2E($sp)
/* 02FC */ lw     $gp, 0x18($sp)
/* 0300 */ addiu  $v1, $zero, 0x2
/* 0304 */ sb     $v1, 0x5($v0)
/* 0308 */ lh     $t1, 0x32($sp)
/* 030C */ addiu  $t6, $zero, 0x4
/* 0310 */ sh     $t1, 0xC($v0)
/* 0314 */ lh     $t2, 0x2A($sp)
/* 0318 */ sh     $a3, 0xA($v0)
/* 031C */ sh     $t2, 0x8($v0)
/* 0320 */ lw     $t3, 0x34($sp)
/* 0324 */ sw     $t3, 0x10($v0)
/* 0328 */ lh     $t4, 0x22($sp)
/* 032C */ sh     $t4, 0x0($v0)
/* 0330 */ lh     $t5, 0x26($sp)
/* 0334 */ sb     $v1, 0x4($v0)
/* 0338 */ sb     $t6, 0x6($v0)
/* 033C */ sh     $t5, 0x2($v0)
/* 0340 */ lbu    $t7, 0x3B($sp)
/* 0344 */ sb     $t7, 0x14($v0)
/* 0348 */ lw     $ra, 0x1C($sp)
/* 034C */ jr     $ra
/* 0350 */ addiu  $sp, $sp, 0x20

# Frees an element.
# export 3
glabel cmdmenuFree
/* 0354 */ lui    $gp, 0x0
/* 0358 */ ori    $gp, $gp, 0x0
/* 035C */ nop
/* 0360 */ addiu  $sp, $sp, -0x20
/* 0364 */ sw     $ra, 0x1C($sp)
/* 0368 */ sw     $gp, 0x18($sp)
/* 036C */ lw     $t9, GOT_mmFree($gp)
/* 0370 */ jalr   $t9
/* 0374 */ nop
/* 0378 */ lw     $gp, 0x18($sp)
/* 037C */ lw     $ra, 0x1C($sp)
/* 0380 */ addiu  $sp, $sp, 0x20
/* 0384 */ jr     $ra
/* 0388 */ nop

# Changes the value with the stick or the A button.
# export 4
glabel cmdmenuUpdate
/* 038C */ lui    $gp, 0x0
/* 0390 */ ori    $gp, $gp, 0x0
/* 0394 */ nop
/* 0398 */ addiu  $sp, $sp, -0x58
/* 039C */ sw     $s0, 0x24($sp)
/* 03A0 */ or     $s0, $a0, $zero
/* 03A4 */ sw     $ra, 0x2C($sp)
/* 03A8 */ sw     $gp, 0x28($sp)
/* 03AC */ lb     $t6, 0x6($s0)
/* 03B0 */ addiu  $a0, $sp, 0x50
/* 03B4 */ beql   $t6, $zero, .L420
/* 03B8 */ lbu    $v1, 0x4($s0)
/* 03BC */ lw     $t9, GOT_menuGetBounds($gp)
/* 03C0 */ addiu  $a1, $sp, 0x4C
/* 03C4 */ addiu  $a2, $sp, 0x48
/* 03C8 */ jalr   $t9
/* 03CC */ addiu  $a3, $sp, 0x44
/* 03D0 */ lbu    $v0, 0x5($s0)
/* 03D4 */ lw     $gp, 0x28($sp)
/* 03D8 */ lw     $t7, 0x44($sp)
/* 03DC */ bnez   $v0, .L3F0
/* 03E0 */ addiu  $at, $zero, 0x1
/* 03E4 */ addiu  $t8, $t7, 0x4
/* 03E8 */ b      .L400
/* 03EC */ sw     $t8, 0x44($sp)
.L3F0:
/* 03F0 */ bne    $v0, $at, .L400
/* 03F4 */ lw     $t9, 0x44($sp)
/* 03F8 */ addiu  $t0, $t9, 0x4
/* 03FC */ sw     $t0, 0x44($sp)
.L400:
/* 0400 */ lw     $t9, GOT_menuGrowBounds($gp)
/* 0404 */ lw     $a0, 0x50($sp)
/* 0408 */ lw     $a1, 0x4C($sp)
/* 040C */ lw     $a2, 0x48($sp)
/* 0410 */ jalr   $t9
/* 0414 */ lw     $a3, 0x44($sp)
/* 0418 */ lw     $gp, 0x28($sp)
/* 041C */ lbu    $v1, 0x4($s0)
.L420:
/* 0420 */ andi   $t1, $v1, 0x1
/* 0424 */ beql   $t1, $zero, .L690
/* 0428 */ lw     $ra, 0x2C($sp)
/* 042C */ lh     $t3, 0xC($s0)
/* 0430 */ andi   $t2, $v1, 0xFFE3
/* 0434 */ sb     $t2, 0x4($s0)
/* 0438 */ sh     $t3, 0x54($sp)
/* 043C */ lbu    $v0, 0x5($s0)
/* 0440 */ addiu  $t4, $zero, 0x4
/* 0444 */ sb     $t4, 0x6($s0)
/* 0448 */ beqz   $v0, .L538
/* 044C */ addiu  $at, $zero, 0x1
/* 0450 */ beq    $v0, $at, .L598
/* 0454 */ addiu  $at, $zero, 0x2
/* 0458 */ bnel   $v0, $at, .L59C
/* 045C */ lbu    $t4, 0x4($s0)
/* 0460 */ lw     $t9, GOT_joyGetStickSteps($gp)
/* 0464 */ or     $a0, $zero, $zero
/* 0468 */ addiu  $a1, $sp, 0x57
/* 046C */ jalr   $t9
/* 0470 */ addiu  $a2, $sp, 0x56
/* 0474 */ lb     $v0, 0x57($sp)
/* 0478 */ lw     $gp, 0x28($sp)
/* 047C */ bgez   $v0, .L4D8
/* 0480 */ nop
/* 0484 */ lw     $t5, GOT_gDLL_amsfx($gp)
/* 0488 */ sw     $zero, 0x10($sp)
/* 048C */ sw     $zero, 0x14($sp)
/* 0490 */ lw     $t5, 0x0($t5)
/* 0494 */ sw     $zero, 0x18($sp)
/* 0498 */ or     $a0, $zero, $zero
/* 049C */ lw     $t6, 0x0($t5)
/* 04A0 */ addiu  $a1, $zero, 0x5D5
/* 04A4 */ addiu  $a2, $zero, 0x7F
/* 04A8 */ lw     $t9, 0xC($t6)  # gDLL_amsfx[2]
/* 04AC */ or     $a3, $zero, $zero
/* 04B0 */ jalr   $t9
/* 04B4 */ nop
/* 04B8 */ lh     $t7, 0xC($s0)
/* 04BC */ lbu    $t0, 0x4($s0)
/* 04C0 */ lw     $gp, 0x28($sp)
/* 04C4 */ addiu  $t8, $t7, -0x1
/* 04C8 */ ori    $t1, $t0, 0x4
/* 04CC */ sh     $t8, 0xC($s0)
/* 04D0 */ b      .L530
/* 04D4 */ sb     $t1, 0x4($s0)
.L4D8:
/* 04D8 */ blez   $v0, .L530
/* 04DC */ nop
/* 04E0 */ lw     $t2, GOT_gDLL_amsfx($gp)
/* 04E4 */ sw     $zero, 0x10($sp)
/* 04E8 */ sw     $zero, 0x14($sp)
/* 04EC */ lw     $t2, 0x0($t2)
/* 04F0 */ sw     $zero, 0x18($sp)
/* 04F4 */ or     $a0, $zero, $zero
/* 04F8 */ lw     $t3, 0x0($t2)
/* 04FC */ addiu  $a1, $zero, 0x5D5
/* 0500 */ addiu  $a2, $zero, 0x7F
/* 0504 */ lw     $t9, 0xC($t3)  # gDLL_amsfx[2]
/* 0508 */ or     $a3, $zero, $zero
/* 050C */ jalr   $t9
/* 0510 */ nop
/* 0514 */ lh     $t4, 0xC($s0)
/* 0518 */ lbu    $t6, 0x4($s0)
/* 051C */ lw     $gp, 0x28($sp)
/* 0520 */ addiu  $t5, $t4, 0x1
/* 0524 */ ori    $t7, $t6, 0x8
/* 0528 */ sh     $t5, 0xC($s0)
/* 052C */ sb     $t7, 0x4($s0)
.L530:
/* 0530 */ b      .L60C
/* 0534 */ lh     $v1, 0xC($s0)
.L538:
/* 0538 */ lw     $t9, GOT_joyClampStickX($gp)
/* 053C */ or     $a0, $zero, $zero
/* 0540 */ jalr   $t9
/* 0544 */ nop
/* 0548 */ lw     $gp, 0x28($sp)
/* 054C */ mtc1   $v0, $f4
/* 0550 */ lw     $at, GOT_D_8008C958($gp)
/* 0554 */ cvt.s.w $f6, $f4
/* 0558 */ lwc1   $f8, 0x0($at)
/* 055C */ lui    $at, 0x4220
/* 0560 */ mtc1   $at, $f16
/* 0564 */ mul.s  $f10, $f6, $f8
/* 0568 */ div.s  $f18, $f10, $f16
/* 056C */ trunc.w.s $f4, $f18
/* 0570 */ mfc1   $t0, $f4
/* 0574 */ nop
/* 0578 */ sb     $t0, 0x57($sp)
/* 057C */ lh     $t1, 0xC($s0)
/* 0580 */ sll    $t2, $t0, 24
/* 0584 */ sra    $t3, $t2, 24
/* 0588 */ addu   $t9, $t1, $t3
/* 058C */ sh     $t9, 0xC($s0)
/* 0590 */ b      .L60C
/* 0594 */ lh     $v1, 0xC($s0)
.L598:
/* 0598 */ lbu    $t4, 0x4($s0)
.L59C:
/* 059C */ andi   $t5, $t4, 0x20
/* 05A0 */ bnel   $t5, $zero, .L60C
/* 05A4 */ lh     $v1, 0xC($s0)
/* 05A8 */ lw     $t9, GOT_joyGetPressed($gp)
/* 05AC */ or     $a0, $zero, $zero
/* 05B0 */ jalr   $t9
/* 05B4 */ nop
/* 05B8 */ andi   $t6, $v0, 0x8000
/* 05BC */ beqz   $t6, .L608
/* 05C0 */ lw     $gp, 0x28($sp)
/* 05C4 */ lw     $t7, GOT_gDLL_amsfx($gp)
/* 05C8 */ sw     $zero, 0x10($sp)
/* 05CC */ sw     $zero, 0x14($sp)
/* 05D0 */ lw     $t7, 0x0($t7)
/* 05D4 */ sw     $zero, 0x18($sp)
/* 05D8 */ or     $a0, $zero, $zero
/* 05DC */ lw     $t8, 0x0($t7)
/* 05E0 */ addiu  $a1, $zero, 0x5D5
/* 05E4 */ addiu  $a2, $zero, 0x7F
/* 05E8 */ lw     $t9, 0xC($t8)  # gDLL_amsfx[2]
/* 05EC */ or     $a3, $zero, $zero
/* 05F0 */ jalr   $t9
/* 05F4 */ nop
/* 05F8 */ lh     $t0, 0xC($s0)
/* 05FC */ lw     $gp, 0x28($sp)
/* 0600 */ xori   $t2, $t0, 0x1
/* 0604 */ sh     $t2, 0xC($s0)
.L608:
/* 0608 */ lh     $v1, 0xC($s0)
.L60C:
/* 060C */ lh     $a0, 0xA($s0)
/* 0610 */ slt    $at, $a0, $v1
/* 0614 */ beql   $at, $zero, .L644
/* 0618 */ lh     $v0, 0x8($s0)
/* 061C */ lbu    $t1, 0x4($s0)
/* 0620 */ andi   $t3, $t1, 0x2
/* 0624 */ beql   $t3, $zero, .L638
/* 0628 */ sh     $a0, 0xC($s0)
/* 062C */ b      .L638
/* 0630 */ sh     $zero, 0xC($s0)
/* 0634 */ sh     $a0, 0xC($s0)
.L638:
/* 0638 */ b      .L674
/* 063C */ lh     $v1, 0xC($s0)
/* 0640 */ lh     $v0, 0x8($s0)
.L644:
/* 0644 */ slt    $at, $v1, $v0
/* 0648 */ beql   $at, $zero, .L678
/* 064C */ lh     $t6, 0x54($sp)
/* 0650 */ lbu    $t4, 0x4($s0)
/* 0654 */ andi   $t5, $t4, 0x2
/* 0658 */ beql   $t5, $zero, .L670
/* 065C */ sh     $v0, 0xC($s0)
/* 0660 */ sh     $a0, 0xC($s0)
/* 0664 */ b      .L674
/* 0668 */ lh     $v1, 0xC($s0)
/* 066C */ sh     $v0, 0xC($s0)
.L670:
/* 0670 */ lh     $v1, 0xC($s0)
.L674:
/* 0674 */ lh     $t6, 0x54($sp)
.L678:
/* 0678 */ beql   $t6, $v1, .L690
/* 067C */ lw     $ra, 0x2C($sp)
/* 0680 */ lbu    $t7, 0x4($s0)
/* 0684 */ ori    $t8, $t7, 0x10
/* 0688 */ sb     $t8, 0x4($s0)
/* 068C */ lw     $ra, 0x2C($sp)
.L690:
/* 0690 */ lw     $s0, 0x24($sp)
/* 0694 */ addiu  $sp, $sp, 0x58
/* 0698 */ jr     $ra
/* 069C */ nop

# Draws an element by its kind.
# export 5
glabel cmdmenuDraw
/* 06A0 */ lui    $gp, 0x0
/* 06A4 */ ori    $gp, $gp, 0x0
/* 06A8 */ nop
/* 06AC */ addiu  $sp, $sp, -0x20
/* 06B0 */ sw     $s0, 0x14($sp)
/* 06B4 */ or     $s0, $a0, $zero
/* 06B8 */ sw     $ra, 0x1C($sp)
/* 06BC */ sw     $gp, 0x18($sp)
/* 06C0 */ lb     $v0, 0x6($s0)
/* 06C4 */ beql   $v0, $zero, .L754
/* 06C8 */ addiu  $t6, $v0, -0x1
/* 06CC */ lbu    $v1, 0x5($s0)
/* 06D0 */ addiu  $at, $zero, 0x1
/* 06D4 */ beqz   $v1, .L6F4
/* 06D8 */ nop
/* 06DC */ beq    $v1, $at, .L714
/* 06E0 */ addiu  $at, $zero, 0x2
/* 06E4 */ beq    $v1, $at, .L734
/* 06E8 */ nop
/* 06EC */ b      .L754
/* 06F0 */ addiu  $t6, $v0, -0x1
.L6F4:
/* 06F4 */ lw     $t9, GOT_text($gp)
/* 06F8 */ or     $a0, $s0, $zero
/* 06FC */ addiu  $t9, $t9, %lo(cmdmenuDrawSlider)
/* 0700 */ jalr   $t9
/* 0704 */ nop
/* 0708 */ lw     $gp, 0x18($sp)
/* 070C */ b      .L750
/* 0710 */ lb     $v0, 0x6($s0)
.L714:
/* 0714 */ lw     $t9, GOT_text($gp)
/* 0718 */ or     $a0, $s0, $zero
/* 071C */ addiu  $t9, $t9, %lo(cmdmenuDrawTickBox)
/* 0720 */ jalr   $t9
/* 0724 */ nop
/* 0728 */ lw     $gp, 0x18($sp)
/* 072C */ b      .L750
/* 0730 */ lb     $v0, 0x6($s0)
.L734:
/* 0734 */ lw     $t9, GOT_text($gp)
/* 0738 */ or     $a0, $s0, $zero
/* 073C */ addiu  $t9, $t9, %lo(cmdmenuDrawChoice)
/* 0740 */ jalr   $t9
/* 0744 */ nop
/* 0748 */ lw     $gp, 0x18($sp)
/* 074C */ lb     $v0, 0x6($s0)
.L750:
/* 0750 */ addiu  $t6, $v0, -0x1
.L754:
/* 0754 */ sb     $t6, 0x6($s0)
/* 0758 */ lb     $t7, 0x6($s0)
/* 075C */ bgezl  $t7, .L76C
/* 0760 */ lw     $ra, 0x1C($sp)
/* 0764 */ sb     $zero, 0x6($s0)
/* 0768 */ lw     $ra, 0x1C($sp)
.L76C:
/* 076C */ lw     $s0, 0x14($sp)
/* 0770 */ addiu  $sp, $sp, 0x20
/* 0774 */ jr     $ra
/* 0778 */ nop

# is this the element that takes the stick?
# export 6
glabel cmdmenuIsSelected
/* 077C */ lbu    $v0, 0x4($a0)
/* 0780 */ andi   $t6, $v0, 0x1
/* 0784 */ or     $v0, $t6, $zero
/* 0788 */ jr     $ra
/* 078C */ nop

# Is this the element that takes the stick?
# export 7
glabel cmdmenuSetSelected
/* 0790 */ beql   $a1, $zero, .L7AC
/* 0794 */ lbu    $t8, 0x4($a0)
/* 0798 */ lbu    $t6, 0x4($a0)
/* 079C */ ori    $t7, $t6, 0x1
/* 07A0 */ jr     $ra
/* 07A4 */ sb     $t7, 0x4($a0)
/* 07A8 */ lbu    $t8, 0x4($a0)
.L7AC:
/* 07AC */ addiu  $at, $zero, -0x2
/* 07B0 */ and    $t9, $t8, $at
/* 07B4 */ sb     $t9, 0x4($a0)
/* 07B8 */ jr     $ra
/* 07BC */ nop

# Value of an element.
# export 8
glabel cmdmenuGetValue
/* 07C0 */ lh     $v0, 0xC($a0)
/* 07C4 */ jr     $ra
/* 07C8 */ nop

# Sets the value.
# export 9
glabel cmdmenuSetValue
/* 07CC */ addiu  $t6, $zero, 0x2
/* 07D0 */ sh     $a1, 0xC($a0)
/* 07D4 */ sb     $t6, 0x6($a0)
/* 07D8 */ jr     $ra
/* 07DC */ nop

# Was the value changed in this frame?
# export 10
glabel cmdmenuHasChanged
/* 07E0 */ lbu    $v0, 0x4($a0)
/* 07E4 */ andi   $t6, $v0, 0x10
/* 07E8 */ or     $v0, $t6, $zero
/* 07EC */ jr     $ra
/* 07F0 */ nop

# Can the value be changed?
# export 11
glabel cmdmenuSetEnabled
/* 07F4 */ beql   $a1, $zero, .L810
/* 07F8 */ lbu    $t8, 0x4($a0)
/* 07FC */ lbu    $t6, 0x4($a0)
/* 0800 */ andi   $t7, $t6, 0xFFDF
/* 0804 */ jr     $ra
/* 0808 */ sb     $t7, 0x4($a0)
/* 080C */ lbu    $t8, 0x4($a0)
.L810:
/* 0810 */ ori    $t9, $t8, 0x20
/* 0814 */ sb     $t9, 0x4($a0)
/* 0818 */ jr     $ra
/* 081C */ nop

# Draws bar and knob.
glabel cmdmenuDrawSlider
/* 0820 */ lui    $gp, 0x0
/* 0824 */ ori    $gp, $gp, 0x0
/* 0828 */ nop
/* 082C */ addiu  $sp, $sp, -0x30
/* 0830 */ sw     $s0, 0x24($sp)
/* 0834 */ or     $s0, $a0, $zero
/* 0838 */ sw     $ra, 0x2C($sp)
/* 083C */ sw     $gp, 0x28($sp)
/* 0840 */ sw     $a1, 0x34($sp)
/* 0844 */ lw     $t9, GOT_texDrawRectWhole($gp)
/* 0848 */ lh     $a2, 0x0($s0)
/* 084C */ lh     $a3, 0x2($s0)
/* 0850 */ lw     $a1, GOT_bss($gp)
/* 0854 */ addiu  $t6, $zero, 0xFF
/* 0858 */ sw     $t6, 0x18($sp)
/* 085C */ sw     $zero, 0x1C($sp)
/* 0860 */ sw     $zero, 0x14($sp)
/* 0864 */ sw     $zero, 0x10($sp)
/* 0868 */ lw     $a0, 0x34($sp)
/* 086C */ jalr   $t9
/* 0870 */ lw     $a1, %lo(bss_0)($a1)
/* 0874 */ lh     $v0, 0x8($s0)
/* 0878 */ lh     $t7, 0xC($s0)
/* 087C */ lh     $t9, 0xA($s0)
/* 0880 */ lh     $t2, 0xE($s0)
/* 0884 */ subu   $t8, $t7, $v0
/* 0888 */ subu   $t0, $t9, $v0
/* 088C */ mtc1   $t0, $f8
/* 0890 */ mtc1   $t8, $f4
/* 0894 */ lh     $t1, 0x0($s0)
/* 0898 */ cvt.s.w $f10, $f8
/* 089C */ lbu    $t4, 0x4($s0)
/* 08A0 */ mtc1   $t1, $f16
/* 08A4 */ lw     $gp, 0x28($sp)
/* 08A8 */ andi   $t5, $t4, 0x1
/* 08AC */ cvt.s.w $f6, $f4
/* 08B0 */ mtc1   $t2, $f4
/* 08B4 */ addiu  $v0, $zero, 0x2
/* 08B8 */ addiu  $t9, $zero, 0xFF
/* 08BC */ lw     $a0, 0x34($sp)
/* 08C0 */ cvt.s.w $f8, $f4
/* 08C4 */ div.s  $f0, $f6, $f10
/* 08C8 */ cvt.s.w $f18, $f16
/* 08CC */ mul.s  $f6, $f8, $f0
/* 08D0 */ add.s  $f10, $f18, $f6
/* 08D4 */ trunc.w.s $f16, $f10
/* 08D8 */ mfc1   $a2, $f16
/* 08DC */ beqz   $t5, .L8EC
/* 08E0 */ nop
/* 08E4 */ b      .L8EC
/* 08E8 */ addiu  $v0, $zero, 0x1
.L8EC:
/* 08EC */ lw     $t7, GOT_bss($gp)
/* 08F0 */ sll    $t6, $v0, 2
/* 08F4 */ lh     $a3, 0x2($s0)
/* 08F8 */ addiu  $t7, $t7, %lo(bss_0)
/* 08FC */ addu   $t8, $t6, $t7
/* 0900 */ lw     $a1, 0x0($t8)
/* 0904 */ sw     $t9, 0x18($sp)
/* 0908 */ lw     $t9, GOT_texDrawRectWhole($gp)
/* 090C */ sw     $zero, 0x1C($sp)
/* 0910 */ sw     $zero, 0x14($sp)
/* 0914 */ sw     $zero, 0x10($sp)
/* 0918 */ jalr   $t9
/* 091C */ addiu  $a3, $a3, -0x6
/* 0920 */ lw     $gp, 0x28($sp)
/* 0924 */ lw     $ra, 0x2C($sp)
/* 0928 */ lw     $s0, 0x24($sp)
/* 092C */ addiu  $sp, $sp, 0x30
/* 0930 */ jr     $ra
/* 0934 */ nop

# Draws one of four pictures of a box.
glabel cmdmenuDrawTickBox
/* 0938 */ lui    $gp, 0x0
/* 093C */ ori    $gp, $gp, 0x0
/* 0940 */ nop
/* 0944 */ addiu  $sp, $sp, -0x30
/* 0948 */ sw     $s0, 0x24($sp)
/* 094C */ or     $s0, $a0, $zero
/* 0950 */ sw     $ra, 0x2C($sp)
/* 0954 */ sw     $gp, 0x28($sp)
/* 0958 */ sw     $a1, 0x34($sp)
/* 095C */ lbu    $v1, 0x4($s0)
/* 0960 */ lw     $a0, 0x34($sp)
/* 0964 */ andi   $t6, $v1, 0x1
/* 0968 */ beqz   $t6, .L98C
/* 096C */ andi   $t9, $v1, 0x20
/* 0970 */ lh     $t7, 0xC($s0)
/* 0974 */ beqz   $t7, .L984
/* 0978 */ nop
/* 097C */ b      .L9A4
/* 0980 */ addiu  $v0, $zero, 0x3
.L984:
/* 0984 */ b      .L9A4
/* 0988 */ addiu  $v0, $zero, 0x5
.L98C:
/* 098C */ lh     $t8, 0xC($s0)
/* 0990 */ addiu  $v0, $zero, 0x6
/* 0994 */ beqz   $t8, .L9A4
/* 0998 */ nop
/* 099C */ b      .L9A4
/* 09A0 */ addiu  $v0, $zero, 0x4
.L9A4:
/* 09A4 */ beqz   $t9, .L9B4
/* 09A8 */ sll    $t0, $v0, 2
/* 09AC */ b      .L9B8
/* 09B0 */ addiu  $v1, $zero, 0x80
.L9B4:
/* 09B4 */ addiu  $v1, $zero, 0xFF
.L9B8:
/* 09B8 */ lw     $t1, GOT_bss($gp)
/* 09BC */ lw     $t9, GOT_texDrawRectWhole($gp)
/* 09C0 */ lh     $a2, 0x0($s0)
/* 09C4 */ addiu  $t1, $t1, %lo(bss_0)
/* 09C8 */ addu   $t2, $t0, $t1
/* 09CC */ lw     $a1, 0x0($t2)
/* 09D0 */ lh     $a3, 0x2($s0)
/* 09D4 */ sw     $zero, 0x1C($sp)
/* 09D8 */ sw     $v1, 0x18($sp)
/* 09DC */ sw     $zero, 0x14($sp)
/* 09E0 */ jalr   $t9
/* 09E4 */ sw     $zero, 0x10($sp)
/* 09E8 */ lw     $gp, 0x28($sp)
/* 09EC */ lw     $ra, 0x2C($sp)
/* 09F0 */ lw     $s0, 0x24($sp)
/* 09F4 */ addiu  $sp, $sp, 0x30
/* 09F8 */ jr     $ra
/* 09FC */ nop

# Draws the text between two arrows.
glabel cmdmenuDrawChoice
/* 0A00 */ lui    $gp, 0x0
/* 0A04 */ ori    $gp, $gp, 0x0
/* 0A08 */ nop
/* 0A0C */ addiu  $sp, $sp, -0x28
/* 0A10 */ sw     $s0, 0x1C($sp)
/* 0A14 */ or     $s0, $a0, $zero
/* 0A18 */ sw     $ra, 0x24($sp)
/* 0A1C */ sw     $gp, 0x20($sp)
/* 0A20 */ sw     $a1, 0x2C($sp)
/* 0A24 */ lw     $t9, GOT_fontSetWindowFont($gp)
/* 0A28 */ addiu  $a0, $zero, 0x1
/* 0A2C */ or     $a1, $zero, $zero
/* 0A30 */ jalr   $t9
/* 0A34 */ nop
/* 0A38 */ lw     $gp, 0x20($sp)
/* 0A3C */ addiu  $t6, $zero, 0xFF
/* 0A40 */ sw     $t6, 0x14($sp)
/* 0A44 */ lw     $t9, GOT_fontSetWindowTextColour($gp)
/* 0A48 */ addiu  $a0, $zero, 0x1
/* 0A4C */ addiu  $a1, $zero, 0xFF
/* 0A50 */ addiu  $a2, $zero, 0xFF
/* 0A54 */ addiu  $a3, $zero, 0xFF
/* 0A58 */ jalr   $t9
/* 0A5C */ sw     $zero, 0x10($sp)
/* 0A60 */ lbu    $t7, 0x4($s0)
/* 0A64 */ lw     $gp, 0x20($sp)
/* 0A68 */ andi   $t8, $t7, 0x1
/* 0A6C */ beqz   $t8, .LAA0
/* 0A70 */ addiu  $t9, $zero, 0xFF
/* 0A74 */ sw     $t9, 0x10($sp)
/* 0A78 */ lw     $t9, GOT_fontSetWindowTextColour($gp)
/* 0A7C */ addiu  $t0, $zero, 0xFF
/* 0A80 */ sw     $t0, 0x14($sp)
/* 0A84 */ addiu  $a0, $zero, 0x1
/* 0A88 */ addiu  $a1, $zero, 0xFF
/* 0A8C */ addiu  $a2, $zero, 0xD7
/* 0A90 */ jalr   $t9
/* 0A94 */ addiu  $a3, $zero, 0x3D
/* 0A98 */ b      .LACC
/* 0A9C */ lw     $gp, 0x20($sp)
.LAA0:
/* 0AA0 */ lw     $t9, GOT_fontSetWindowTextColour($gp)
/* 0AA4 */ addiu  $t1, $zero, 0xFF
/* 0AA8 */ addiu  $t2, $zero, 0xFF
/* 0AAC */ sw     $t2, 0x14($sp)
/* 0AB0 */ sw     $t1, 0x10($sp)
/* 0AB4 */ addiu  $a0, $zero, 0x1
/* 0AB8 */ addiu  $a1, $zero, 0xB7
/* 0ABC */ addiu  $a2, $zero, 0x8B
/* 0AC0 */ jalr   $t9
/* 0AC4 */ addiu  $a3, $zero, 0x61
/* 0AC8 */ lw     $gp, 0x20($sp)
.LACC:
/* 0ACC */ lh     $t4, 0xC($s0)
/* 0AD0 */ lw     $t3, 0x10($s0)
/* 0AD4 */ lw     $t9, GOT_fontAddText($gp)
/* 0AD8 */ sll    $t5, $t4, 2
/* 0ADC */ addu   $t6, $t3, $t5
/* 0AE0 */ lw     $a3, 0x0($t6)
/* 0AE4 */ lh     $a1, 0x0($s0)
/* 0AE8 */ lh     $a2, 0x2($s0)
/* 0AEC */ addiu  $t7, $zero, 0x1
/* 0AF0 */ addiu  $t8, $zero, 0x4
/* 0AF4 */ sw     $t8, 0x14($sp)
/* 0AF8 */ sw     $t7, 0x10($sp)
/* 0AFC */ jalr   $t9
/* 0B00 */ addiu  $a0, $zero, 0x1
/* 0B04 */ lw     $gp, 0x20($sp)
/* 0B08 */ addiu  $t9, $zero, 0xFF
/* 0B0C */ sw     $t9, 0x10($sp)
/* 0B10 */ lw     $t9, GOT_fontSetWindowTextColour($gp)
/* 0B14 */ addiu  $t0, $zero, 0x96
/* 0B18 */ sw     $t0, 0x14($sp)
/* 0B1C */ addiu  $a0, $zero, 0x1
/* 0B20 */ or     $a1, $zero, $zero
/* 0B24 */ or     $a2, $zero, $zero
/* 0B28 */ jalr   $t9
/* 0B2C */ or     $a3, $zero, $zero
/* 0B30 */ lw     $gp, 0x20($sp)
/* 0B34 */ lh     $t2, 0xC($s0)
/* 0B38 */ lw     $t1, 0x10($s0)
/* 0B3C */ lw     $t9, GOT_fontAddText($gp)
/* 0B40 */ sll    $t4, $t2, 2
/* 0B44 */ lh     $a1, 0x0($s0)
/* 0B48 */ lh     $a2, 0x2($s0)
/* 0B4C */ addu   $t3, $t1, $t4
/* 0B50 */ lw     $a3, 0x0($t3)
/* 0B54 */ addiu  $t5, $zero, 0x2
/* 0B58 */ addiu  $t6, $zero, 0x4
/* 0B5C */ sw     $t6, 0x14($sp)
/* 0B60 */ sw     $t5, 0x10($sp)
/* 0B64 */ addiu  $a0, $zero, 0x1
/* 0B68 */ addiu  $a1, $a1, -0x1
/* 0B6C */ jalr   $t9
/* 0B70 */ addiu  $a2, $a2, -0x1
/* 0B74 */ lh     $t8, 0xC($s0)
/* 0B78 */ lw     $t7, 0x10($s0)
/* 0B7C */ lw     $gp, 0x20($sp)
/* 0B80 */ sll    $t9, $t8, 2
/* 0B84 */ addu   $t0, $t7, $t9
/* 0B88 */ lw     $t9, GOT_fontGetTextWidth($gp)
/* 0B8C */ lw     $a1, 0x0($t0)
/* 0B90 */ addiu  $a0, $zero, 0x1
/* 0B94 */ or     $a2, $zero, $zero
/* 0B98 */ jalr   $t9
/* 0B9C */ or     $a3, $zero, $zero
/* 0BA0 */ lbu    $t2, 0x4($s0)
/* 0BA4 */ lw     $gp, 0x20($sp)
/* 0BA8 */ addiu  $a0, $zero, 0x1
/* 0BAC */ andi   $t1, $t2, 0x4
/* 0BB0 */ beqz   $t1, .LBE8
/* 0BB4 */ addiu  $a1, $zero, 0xB7
/* 0BB8 */ lw     $t9, GOT_fontSetWindowTextColour($gp)
/* 0BBC */ addiu  $t4, $zero, 0xFF
/* 0BC0 */ addiu  $t3, $zero, 0xFF
/* 0BC4 */ sw     $t3, 0x14($sp)
/* 0BC8 */ sw     $t4, 0x10($sp)
/* 0BCC */ addiu  $a0, $zero, 0x1
/* 0BD0 */ addiu  $a1, $zero, 0xFF
/* 0BD4 */ addiu  $a2, $zero, 0xD7
/* 0BD8 */ jalr   $t9
/* 0BDC */ addiu  $a3, $zero, 0x3D
/* 0BE0 */ b      .LC0C
/* 0BE4 */ lw     $gp, 0x20($sp)
.LBE8:
/* 0BE8 */ lw     $t9, GOT_fontSetWindowTextColour($gp)
/* 0BEC */ addiu  $t5, $zero, 0xFF
/* 0BF0 */ addiu  $t6, $zero, 0xFF
/* 0BF4 */ sw     $t6, 0x14($sp)
/* 0BF8 */ sw     $t5, 0x10($sp)
/* 0BFC */ addiu  $a2, $zero, 0x8B
/* 0C00 */ jalr   $t9
/* 0C04 */ addiu  $a3, $zero, 0x61
/* 0C08 */ lw     $gp, 0x20($sp)
.LC0C:
/* 0C0C */ lh     $t8, 0x0($s0)
/* 0C10 */ lbu    $t7, 0x14($s0)
/* 0C14 */ lh     $a2, 0x2($s0)
/* 0C18 */ addiu  $t9, $zero, 0x1
/* 0C1C */ sw     $t9, 0x10($sp)
/* 0C20 */ lw     $t9, GOT_fontAddText($gp)
/* 0C24 */ lw     $a3, GOT_data($gp)
/* 0C28 */ addiu  $t0, $zero, 0x4
/* 0C2C */ subu   $a1, $t8, $t7
/* 0C30 */ addiu  $a1, $a1, -0x2
/* 0C34 */ sw     $t0, 0x14($sp)
/* 0C38 */ addiu  $a0, $zero, 0x1
/* 0C3C */ jalr   $t9
/* 0C40 */ addiu  $a3, $a3, %lo(data_10)
/* 0C44 */ lbu    $t2, 0x4($s0)
/* 0C48 */ lw     $gp, 0x20($sp)
/* 0C4C */ addiu  $a0, $zero, 0x1
/* 0C50 */ andi   $t1, $t2, 0x8
/* 0C54 */ beqz   $t1, .LC8C
/* 0C58 */ addiu  $a1, $zero, 0xB7
/* 0C5C */ lw     $t9, GOT_fontSetWindowTextColour($gp)
/* 0C60 */ addiu  $t4, $zero, 0xFF
/* 0C64 */ addiu  $t3, $zero, 0xFF
/* 0C68 */ sw     $t3, 0x14($sp)
/* 0C6C */ sw     $t4, 0x10($sp)
/* 0C70 */ addiu  $a0, $zero, 0x1
/* 0C74 */ addiu  $a1, $zero, 0xFF
/* 0C78 */ addiu  $a2, $zero, 0xD7
/* 0C7C */ jalr   $t9
/* 0C80 */ addiu  $a3, $zero, 0x3D
/* 0C84 */ b      .LCB0
/* 0C88 */ lw     $gp, 0x20($sp)
.LC8C:
/* 0C8C */ lw     $t9, GOT_fontSetWindowTextColour($gp)
/* 0C90 */ addiu  $t5, $zero, 0xFF
/* 0C94 */ addiu  $t6, $zero, 0xFF
/* 0C98 */ sw     $t6, 0x14($sp)
/* 0C9C */ sw     $t5, 0x10($sp)
/* 0CA0 */ addiu  $a2, $zero, 0x8B
/* 0CA4 */ jalr   $t9
/* 0CA8 */ addiu  $a3, $zero, 0x61
/* 0CAC */ lw     $gp, 0x20($sp)
.LCB0:
/* 0CB0 */ lh     $t8, 0x0($s0)
/* 0CB4 */ lbu    $t7, 0x14($s0)
/* 0CB8 */ lh     $a2, 0x2($s0)
/* 0CBC */ addiu  $t9, $zero, 0x1
/* 0CC0 */ sw     $t9, 0x10($sp)
/* 0CC4 */ lw     $t9, GOT_fontAddText($gp)
/* 0CC8 */ lw     $a3, GOT_data($gp)
/* 0CCC */ addiu  $t0, $zero, 0x4
/* 0CD0 */ sw     $t0, 0x14($sp)
/* 0CD4 */ addiu  $a0, $zero, 0x1
/* 0CD8 */ addu   $a1, $t8, $t7
/* 0CDC */ jalr   $t9
/* 0CE0 */ addiu  $a3, $a3, %lo(data_14)
/* 0CE4 */ lw     $gp, 0x20($sp)
/* 0CE8 */ addiu  $t2, $zero, 0xFF
/* 0CEC */ addiu  $t1, $zero, 0x96
/* 0CF0 */ lw     $t9, GOT_fontSetWindowTextColour($gp)
/* 0CF4 */ sw     $t1, 0x14($sp)
/* 0CF8 */ sw     $t2, 0x10($sp)
/* 0CFC */ addiu  $a0, $zero, 0x1
/* 0D00 */ or     $a1, $zero, $zero
/* 0D04 */ or     $a2, $zero, $zero
/* 0D08 */ jalr   $t9
/* 0D0C */ or     $a3, $zero, $zero
/* 0D10 */ lw     $gp, 0x20($sp)
/* 0D14 */ lh     $t4, 0x0($s0)
/* 0D18 */ lbu    $t3, 0x14($s0)
/* 0D1C */ lw     $t9, GOT_fontAddText($gp)
/* 0D20 */ lw     $a3, GOT_data($gp)
/* 0D24 */ lh     $a2, 0x2($s0)
/* 0D28 */ addiu  $t5, $zero, 0x2
/* 0D2C */ addiu  $t6, $zero, 0x4
/* 0D30 */ subu   $a1, $t4, $t3
/* 0D34 */ addiu  $a1, $a1, -0x3
/* 0D38 */ sw     $t6, 0x14($sp)
/* 0D3C */ sw     $t5, 0x10($sp)
/* 0D40 */ addiu  $a0, $zero, 0x1
/* 0D44 */ jalr   $t9
/* 0D48 */ addiu  $a3, $a3, %lo(data_10)
/* 0D4C */ lw     $gp, 0x20($sp)
/* 0D50 */ lh     $t8, 0x0($s0)
/* 0D54 */ lbu    $t7, 0x14($s0)
/* 0D58 */ lh     $a2, 0x2($s0)
/* 0D5C */ addiu  $t9, $zero, 0x2
/* 0D60 */ sw     $t9, 0x10($sp)
/* 0D64 */ lw     $t9, GOT_fontAddText($gp)
/* 0D68 */ lw     $a3, GOT_data($gp)
/* 0D6C */ addiu  $t0, $zero, 0x4
/* 0D70 */ addu   $a1, $t8, $t7
/* 0D74 */ addiu  $a1, $a1, -0x1
/* 0D78 */ sw     $t0, 0x14($sp)
/* 0D7C */ addiu  $a0, $zero, 0x1
/* 0D80 */ jalr   $t9
/* 0D84 */ addiu  $a3, $a3, %lo(data_14)
/* 0D88 */ lw     $gp, 0x20($sp)
/* 0D8C */ lw     $ra, 0x24($sp)
/* 0D90 */ lw     $s0, 0x1C($sp)
/* 0D94 */ addiu  $sp, $sp, 0x28
/* 0D98 */ jr     $ra
/* 0D9C */ nop

dll_data
data_0:
    .word 0x03050307
    .word 0x03080309
    .word 0x030A030B
    .word 0x030C0000
data_10:
    .word 0x3C000000  # 0.0078125f
data_14:
    .word 0x3E000000  # 0.125f
    .word 0x00000000
    .word 0x00000000

dll_bss
bss_0: .space 0x1C
bss_1C: .space 0x4
