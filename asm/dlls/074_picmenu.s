# DLL 74 (id 0x4A): picmenu (menu widget: "PICMENU: maxitems exceeded")
# text 0x17A0, rodata 0x90, data 0x40, bss 0x980
.include "dll.inc"

dll_header 13, 1, 1
dll_ctor   picmenu_ctor
dll_dtor   picmenu_dtor
dll_export picmenuOpen  # 0
dll_export picmenuClose  # 1
dll_export picmenuUpdate  # 2
dll_export picmenuDraw  # 3
dll_export picmenuGetSelected  # 4
dll_export picmenuSetSelected  # 5
dll_export picmenuGetChoice  # 6
dll_export picmenuSetChoice  # 7
dll_export picmenuSetTexts  # 8
dll_export picmenuGetPulse  # 9
dll_export picmenuSetFlags  # 10
dll_export picmenuSetOpacity  # 11
dll_export picmenuRedraw  # 12
dll_header_end

dll_got
got_import texLoad, 0x10
got_import texFreeTexture, 0x14
got_import bcopy, 0x18
got_import joyGetStickSteps, 0x1C
got_import gDLL_amsfx, 0x20
got_import joyGetPressed, 0x24
got_import bitTableGet, 0x28
got_import joyMaskButtons, 0x2C
got_import D_8008C950, 0x30
got_import texDrawRectWhole, 0x34
got_import fontSetWindowTextColour, 0x38
got_import fontSetWindowFont, 0x3C
got_import fontAddText, 0x40
got_import fontGetLineHeight, 0x44
got_import menuGrowBounds, 0x48
got_import fontGetTextWidth, 0x4C
got_import mathRnd, 0x50
dll_gp_relocs
    .word picmenu_ctor
    .word picmenu_dtor
    .word picmenuOpen
    .word picmenuClose
    .word picmenuUpdate
    .word picmenuDraw
    .word picmenuGetSelected
    .word picmenuSetSelected
    .word picmenuSetOpacity
    .word picmenuGetChoice
    .word picmenuSetChoice
    .word picmenuSetTexts
    .word picmenuGetPulse
    .word picmenuSetFlags
    .word picmenuRedraw
    .word picmenuGrowBounds
    .word picmenuMarkOverlaps
    .word picmenuGetPanelWidth
    .word picmenuMakePanel
dll_data_relocs
dll_got_end

dll_text

glabel picmenu_ctor
/* 0000 */ lui    $gp, 0x0
/* 0004 */ ori    $gp, $gp, 0x0
/* 0008 */ nop
/* 000C */ addiu  $sp, $sp, -0x28
/* 0010 */ sw     $ra, 0x24($sp)
/* 0014 */ sw     $gp, 0x20($sp)
/* 0018 */ sw     $s1, 0x1C($sp)
/* 001C */ sw     $s0, 0x18($sp)
/* 0020 */ sw     $a0, 0x28($sp)
/* 0024 */ lw     $s0, GOT_data($gp)
/* 0028 */ lw     $s1, GOT_data($gp)
/* 002C */ addiu  $s0, $s0, %lo(data_C)
/* 0030 */ addiu  $s1, $s1, %lo(data_3C)
.L34:
/* 0034 */ lw     $t9, GOT_texLoad($gp)
/* 0038 */ lh     $a0, 0x4($s0)
/* 003C */ jalr   $t9
/* 0040 */ nop
/* 0044 */ addiu  $s0, $s0, 0x8
/* 0048 */ lw     $gp, 0x20($sp)
/* 004C */ bne    $s0, $s1, .L34
/* 0050 */ sw     $v0, -0x8($s0)
/* 0054 */ lw     $at, GOT_bss($gp)
/* 0058 */ addiu  $t6, $zero, 0xFF
/* 005C */ lw     $ra, 0x24($sp)
/* 0060 */ sh     $t6, %lo(bss_966)($at)
/* 0064 */ lw     $s0, 0x18($sp)
/* 0068 */ lw     $s1, 0x1C($sp)
/* 006C */ jr     $ra
/* 0070 */ addiu  $sp, $sp, 0x28

glabel picmenu_dtor
/* 0074 */ lui    $gp, 0x0
/* 0078 */ ori    $gp, $gp, 0x0
/* 007C */ nop
/* 0080 */ addiu  $sp, $sp, -0x28
/* 0084 */ sw     $ra, 0x24($sp)
/* 0088 */ sw     $gp, 0x20($sp)
/* 008C */ sw     $s1, 0x1C($sp)
/* 0090 */ sw     $s0, 0x18($sp)
/* 0094 */ sw     $a0, 0x28($sp)
/* 0098 */ lw     $s0, GOT_data($gp)
/* 009C */ lw     $s1, GOT_data($gp)
/* 00A0 */ addiu  $s0, $s0, %lo(data_C)
/* 00A4 */ addiu  $s1, $s1, %lo(data_3C)
.LA8:
/* 00A8 */ lw     $t9, GOT_texFreeTexture($gp)
/* 00AC */ lw     $a0, 0x0($s0)
/* 00B0 */ jalr   $t9
/* 00B4 */ nop
/* 00B8 */ addiu  $s0, $s0, 0x8
/* 00BC */ bne    $s0, $s1, .LA8
/* 00C0 */ lw     $gp, 0x20($sp)
/* 00C4 */ lw     $ra, 0x24($sp)
/* 00C8 */ lw     $s0, 0x18($sp)
/* 00CC */ lw     $s1, 0x1C($sp)
/* 00D0 */ jr     $ra
/* 00D4 */ addiu  $sp, $sp, 0x28

# Copies the items, loads their pictures and sets the colours.
# export 0
glabel picmenuOpen
/* 00D8 */ lui    $gp, 0x0
/* 00DC */ ori    $gp, $gp, 0x0
/* 00E0 */ nop
/* 00E4 */ addiu  $sp, $sp, -0x38
/* 00E8 */ sw     $s4, 0x28($sp)
/* 00EC */ sw     $s1, 0x1C($sp)
/* 00F0 */ sw     $s0, 0x18($sp)
/* 00F4 */ or     $s0, $a2, $zero
/* 00F8 */ or     $s1, $a1, $zero
/* 00FC */ or     $s4, $a0, $zero
/* 0100 */ sw     $ra, 0x34($sp)
/* 0104 */ sw     $gp, 0x30($sp)
/* 0108 */ sw     $s5, 0x2C($sp)
/* 010C */ sw     $s3, 0x24($sp)
/* 0110 */ sw     $s2, 0x20($sp)
/* 0114 */ sw     $a3, 0x44($sp)
/* 0118 */ slti   $at, $s1, 0x29
/* 011C */ beql   $at, $zero, .L334
/* 0120 */ lw     $ra, 0x34($sp)
/* 0124 */ lw     $at, GOT_bss($gp)
/* 0128 */ addiu  $t6, $zero, 0xFF
/* 012C */ lw     $t9, GOT_bcopy($gp)
/* 0130 */ sb     $s1, %lo(bss_962)($at)
/* 0134 */ lw     $at, GOT_bss($gp)
/* 0138 */ lw     $a1, GOT_bss($gp)
/* 013C */ sll    $a2, $s1, 4
/* 0140 */ sh     $t6, %lo(bss_964)($at)
/* 0144 */ lw     $at, GOT_bss($gp)
/* 0148 */ subu   $a2, $a2, $s1
/* 014C */ sll    $a2, $a2, 2
/* 0150 */ sb     $s0, %lo(bss_961)($at)
/* 0154 */ lw     $at, GOT_bss($gp)
/* 0158 */ or     $a0, $s4, $zero
/* 015C */ addiu  $a1, $a1, %lo(bss_0)
/* 0160 */ sb     $zero, %lo(bss_963)($at)
/* 0164 */ lw     $at, GOT_bss($gp)
/* 0168 */ jalr   $t9
/* 016C */ sb     $zero, %lo(bss_960)($at)
/* 0170 */ lw     $gp, 0x30($sp)
/* 0174 */ blez   $s1, .L2C4
/* 0178 */ or     $s2, $zero, $zero
/* 017C */ lw     $s0, GOT_bss($gp)
/* 0180 */ or     $s3, $s4, $zero
/* 0184 */ addiu  $s5, $zero, -0x1
/* 0188 */ addiu  $s0, $s0, %lo(bss_0)
.L18C:
/* 018C */ lw     $a0, 0x10($s3)
/* 0190 */ or     $s4, $s0, $zero
/* 0194 */ beql   $s5, $a0, .L1B8
/* 0198 */ sw     $zero, 0x10($s0)
/* 019C */ lw     $t9, GOT_texLoad($gp)
/* 01A0 */ jalr   $t9
/* 01A4 */ nop
/* 01A8 */ lw     $gp, 0x30($sp)
/* 01AC */ b      .L1B8
/* 01B0 */ sw     $v0, 0x10($s0)
/* 01B4 */ sw     $zero, 0x10($s0)
.L1B8:
/* 01B8 */ lhu    $a0, 0x16($s0)
/* 01BC */ andi   $t7, $a0, 0x10
/* 01C0 */ beql   $t7, $zero, .L1F4
/* 01C4 */ andi   $t8, $a0, 0x4
/* 01C8 */ lw     $t9, GOT_text($gp)
/* 01CC */ lw     $a0, 0x0($s0)
/* 01D0 */ lbu    $a1, 0x18($s0)
/* 01D4 */ addiu  $t9, $t9, %lo(picmenuGetPanelWidth)
/* 01D8 */ jalr   $t9
/* 01DC */ nop
/* 01E0 */ lw     $gp, 0x30($sp)
/* 01E4 */ sh     $v0, 0x14($s0)
/* 01E8 */ sh     $v0, 0x8($s0)
/* 01EC */ lhu    $a0, 0x16($s0)
/* 01F0 */ andi   $t8, $a0, 0x4
.L1F4:
/* 01F4 */ beql   $t8, $zero, .L21C
/* 01F8 */ lb     $v1, 0x1C($s0)
/* 01FC */ lw     $t9, GOT_text($gp)
/* 0200 */ or     $a0, $s0, $zero
/* 0204 */ addiu  $t9, $t9, %lo(picmenuMakePanel)
/* 0208 */ jalr   $t9
/* 020C */ nop
/* 0210 */ lw     $gp, 0x30($sp)
/* 0214 */ lhu    $a0, 0x16($s0)
/* 0218 */ lb     $v1, 0x1C($s0)
.L21C:
/* 021C */ addiu  $s2, $s2, 0x1
/* 0220 */ addiu  $s3, $s3, 0x3C
/* 0224 */ beq    $s5, $v1, .L26C
/* 0228 */ andi   $t9, $a0, 0x8
/* 022C */ beqz   $t9, .L26C
/* 0230 */ sll    $t0, $v1, 4
/* 0234 */ lw     $t1, GOT_bss($gp)
/* 0238 */ subu   $t0, $t0, $v1
/* 023C */ sll    $t0, $t0, 2
/* 0240 */ addiu  $t1, $t1, %lo(bss_0)
/* 0244 */ addu   $v0, $t0, $t1
/* 0248 */ lh     $t2, 0xA($v0)
/* 024C */ lhu    $t3, 0x14($v0)
/* 0250 */ lhu    $a0, 0x16($s0)
/* 0254 */ addu   $t4, $t2, $t3
/* 0258 */ sh     $t4, 0xA($s0)
/* 025C */ lhu    $t6, 0x14($v0)
/* 0260 */ lh     $t5, 0x4($v0)
/* 0264 */ addu   $t7, $t5, $t6
/* 0268 */ sh     $t7, 0x4($s0)
.L26C:
/* 026C */ andi   $t8, $a0, 0x400
/* 0270 */ beql   $t8, $zero, .L29C
/* 0274 */ andi   $t4, $a0, 0x2
/* 0278 */ lhu    $t0, 0x14($s0)
/* 027C */ lh     $t9, 0xA($s0)
/* 0280 */ lhu    $a0, 0x16($s0)
/* 0284 */ sra    $t1, $t0, 1
/* 0288 */ subu   $t2, $t9, $t1
/* 028C */ sh     $t2, 0xA($s0)
/* 0290 */ lh     $t3, 0xA($s0)
/* 0294 */ sh     $t3, 0x4($s0)
/* 0298 */ andi   $t4, $a0, 0x2
.L29C:
/* 029C */ beqz   $t4, .L2B8
/* 02A0 */ addiu  $t0, $zero, 0x4
/* 02A4 */ lhu    $t6, 0x8($s0)
/* 02A8 */ lh     $t5, 0xA($s0)
/* 02AC */ sra    $t7, $t6, 1
/* 02B0 */ addu   $t8, $t5, $t7
/* 02B4 */ sh     $t8, 0x4($s0)
.L2B8:
/* 02B8 */ addiu  $s0, $s0, 0x3C
/* 02BC */ bne    $s2, $s1, .L18C
/* 02C0 */ sb     $t0, 0x38($s4)
.L2C4:
/* 02C4 */ lw     $t9, 0x50($sp)
/* 02C8 */ lw     $at, GOT_bss($gp)
/* 02CC */ lw     $t1, 0x54($sp)
/* 02D0 */ lw     $t2, 0x58($sp)
/* 02D4 */ sh     $t9, %lo(bss_96C)($at)
/* 02D8 */ lw     $at, GOT_bss($gp)
/* 02DC */ lw     $t3, 0x5C($sp)
/* 02E0 */ lw     $t4, 0x60($sp)
/* 02E4 */ sh     $t1, %lo(bss_96E)($at)
/* 02E8 */ lw     $at, GOT_bss($gp)
/* 02EC */ lw     $v0, 0x44($sp)
/* 02F0 */ lw     $t6, 0x64($sp)
/* 02F4 */ sh     $t2, %lo(bss_970)($at)
/* 02F8 */ lw     $at, GOT_bss($gp)
/* 02FC */ sh     $t3, %lo(bss_972)($at)
/* 0300 */ lw     $at, GOT_bss($gp)
/* 0304 */ sh     $t4, %lo(bss_974)($at)
/* 0308 */ lw     $at, GOT_bss($gp)
/* 030C */ bnez   $v0, .L328
/* 0310 */ sh     $t6, %lo(bss_976)($at)
/* 0314 */ lw     $t5, GOT_data($gp)
/* 0318 */ lw     $at, GOT_bss($gp)
/* 031C */ addiu  $t5, $t5, %lo(data_0)
/* 0320 */ b      .L330
/* 0324 */ sw     $t5, %lo(bss_968)($at)
.L328:
/* 0328 */ lw     $at, GOT_bss($gp)
/* 032C */ sw     $v0, %lo(bss_968)($at)
.L330:
/* 0330 */ lw     $ra, 0x34($sp)
.L334:
/* 0334 */ lw     $s0, 0x18($sp)
/* 0338 */ lw     $s1, 0x1C($sp)
/* 033C */ lw     $s2, 0x20($sp)
/* 0340 */ lw     $s3, 0x24($sp)
/* 0344 */ lw     $s4, 0x28($sp)
/* 0348 */ lw     $s5, 0x2C($sp)
/* 034C */ jr     $ra
/* 0350 */ addiu  $sp, $sp, 0x38

# Frees the pictures; no items are left.
# export 1
glabel picmenuClose
/* 0354 */ lui    $gp, 0x0
/* 0358 */ ori    $gp, $gp, 0x0
/* 035C */ nop
/* 0360 */ addiu  $sp, $sp, -0x28
/* 0364 */ sw     $ra, 0x24($sp)
/* 0368 */ sw     $gp, 0x20($sp)
/* 036C */ sw     $s1, 0x1C($sp)
/* 0370 */ sw     $s0, 0x18($sp)
/* 0374 */ lw     $v0, GOT_bss($gp)
/* 0378 */ or     $s1, $zero, $zero
/* 037C */ lb     $v0, %lo(bss_962)($v0)
/* 0380 */ blez   $v0, .L3C4
/* 0384 */ nop
/* 0388 */ lw     $s0, GOT_bss($gp)
/* 038C */ addiu  $s0, $s0, %lo(bss_0)
.L390:
/* 0390 */ lw     $a0, 0x10($s0)
/* 0394 */ beql   $a0, $zero, .L3B8
/* 0398 */ addiu  $s1, $s1, 0x1
/* 039C */ lw     $t9, GOT_texFreeTexture($gp)
/* 03A0 */ jalr   $t9
/* 03A4 */ nop
/* 03A8 */ lw     $gp, 0x20($sp)
/* 03AC */ lw     $v0, GOT_bss($gp)
/* 03B0 */ lb     $v0, %lo(bss_962)($v0)
/* 03B4 */ addiu  $s1, $s1, 0x1
.L3B8:
/* 03B8 */ slt    $at, $s1, $v0
/* 03BC */ bnez   $at, .L390
/* 03C0 */ addiu  $s0, $s0, 0x3C
.L3C4:
/* 03C4 */ lw     $at, GOT_bss($gp)
/* 03C8 */ lw     $ra, 0x24($sp)
/* 03CC */ sb     $zero, %lo(bss_962)($at)
/* 03D0 */ lw     $s0, 0x18($sp)
/* 03D4 */ lw     $s1, 0x1C($sp)
/* 03D8 */ jr     $ra
/* 03DC */ addiu  $sp, $sp, 0x28

# Per frame: moves the choice with the stick; returns 1 for yes, 0 for back, -1 for nothing.
# export 2
glabel picmenuUpdate
/* 03E0 */ lui    $gp, 0x0
/* 03E4 */ ori    $gp, $gp, 0x0
/* 03E8 */ nop
/* 03EC */ lw     $t2, GOT_bss($gp)
/* 03F0 */ addiu  $sp, $sp, -0x48
/* 03F4 */ sw     $ra, 0x2C($sp)
/* 03F8 */ sw     $gp, 0x28($sp)
/* 03FC */ addiu  $t2, $t2, %lo(bss_961)
/* 0400 */ lb     $t6, 0x0($t2)
/* 0404 */ lw     $t9, GOT_bss($gp)
/* 0408 */ lw     $t8, GOT_bss($gp)
/* 040C */ sll    $t7, $t6, 4
/* 0410 */ lb     $t9, %lo(bss_962)($t9)
/* 0414 */ subu   $t7, $t7, $t6
/* 0418 */ sll    $t7, $t7, 2
/* 041C */ addiu  $t8, $t8, %lo(bss_0)
/* 0420 */ bnez   $t9, .L430
/* 0424 */ addu   $t0, $t7, $t8
/* 0428 */ b      .LABC
/* 042C */ addiu  $v0, $zero, -0x1
.L430:
/* 0430 */ lw     $t9, GOT_joyGetStickSteps($gp)
/* 0434 */ addiu  $t5, $zero, -0x1
/* 0438 */ sw     $t5, 0x40($sp)
/* 043C */ or     $a0, $zero, $zero
/* 0440 */ addiu  $a1, $sp, 0x3F
/* 0444 */ addiu  $a2, $sp, 0x3E
/* 0448 */ jalr   $t9
/* 044C */ sw     $t0, 0x38($sp)
/* 0450 */ lw     $gp, 0x28($sp)
/* 0454 */ lb     $v0, 0x3E($sp)
/* 0458 */ lw     $t0, 0x38($sp)
/* 045C */ lw     $t2, GOT_bss($gp)
/* 0460 */ beqz   $v0, .L46C
/* 0464 */ addiu  $t2, $t2, %lo(bss_961)
/* 0468 */ sb     $zero, 0x3F($sp)
.L46C:
/* 046C */ lb     $t6, 0x3F($sp)
/* 0470 */ bnez   $t6, .L480
/* 0474 */ nop
/* 0478 */ beqz   $v0, .L898
/* 047C */ nop
.L480:
/* 0480 */ bgezl  $v0, .L538
/* 0484 */ lb     $v0, 0x3E($sp)
/* 0488 */ lb     $v1, 0x1B($t0)
/* 048C */ addiu  $t1, $zero, -0x1
/* 0490 */ beq    $t1, $v1, .L534
/* 0494 */ sll    $t7, $v1, 4
/* 0498 */ lw     $t8, GOT_bss($gp)
/* 049C */ subu   $t7, $t7, $v1
/* 04A0 */ sll    $t7, $t7, 2
/* 04A4 */ addiu  $t8, $t8, %lo(bss_0)
/* 04A8 */ addu   $t9, $t7, $t8
/* 04AC */ lhu    $t5, 0x16($t9)
/* 04B0 */ addiu  $t3, $zero, 0xFF
/* 04B4 */ andi   $t6, $t5, 0x1000
/* 04B8 */ bnel   $t6, $zero, .L538
/* 04BC */ lb     $v0, 0x3E($sp)
/* 04C0 */ lw     $t4, GOT_bss($gp)
/* 04C4 */ lw     $t7, GOT_bss($gp)
/* 04C8 */ sb     $v1, 0x0($t2)
/* 04CC */ addiu  $t4, $t4, %lo(bss_964)
/* 04D0 */ sh     $t3, 0x0($t4)
/* 04D4 */ lw     $t7, %lo(bss_968)($t7)
/* 04D8 */ lw     $v0, 0x0($t7)
/* 04DC */ bltzl  $v0, .L5E8
/* 04E0 */ lb     $v0, 0x1E($t0)
/* 04E4 */ lw     $t8, GOT_gDLL_amsfx($gp)
/* 04E8 */ sw     $zero, 0x10($sp)
/* 04EC */ sw     $zero, 0x14($sp)
/* 04F0 */ lw     $t8, 0x0($t8)
/* 04F4 */ sw     $zero, 0x18($sp)
/* 04F8 */ sw     $t0, 0x38($sp)
/* 04FC */ lw     $t9, 0x0($t8)
/* 0500 */ or     $a0, $zero, $zero
/* 0504 */ andi   $a1, $v0, 0xFFFF
/* 0508 */ lw     $t9, 0xC($t9)  # gDLL_amsfx[2]
/* 050C */ addiu  $a2, $zero, 0x7F
/* 0510 */ or     $a3, $zero, $zero
/* 0514 */ jalr   $t9
/* 0518 */ nop
/* 051C */ lw     $gp, 0x28($sp)
/* 0520 */ lw     $t0, 0x38($sp)
/* 0524 */ addiu  $t1, $zero, -0x1
/* 0528 */ lw     $t2, GOT_bss($gp)
/* 052C */ b      .L5E4
/* 0530 */ addiu  $t2, $t2, %lo(bss_961)
.L534:
/* 0534 */ lb     $v0, 0x3E($sp)
.L538:
/* 0538 */ addiu  $t1, $zero, -0x1
/* 053C */ blezl  $v0, .L5E8
/* 0540 */ lb     $v0, 0x1E($t0)
/* 0544 */ lb     $v1, 0x1A($t0)
/* 0548 */ beq    $t1, $v1, .L5E4
/* 054C */ sll    $t5, $v1, 4
/* 0550 */ lw     $t6, GOT_bss($gp)
/* 0554 */ subu   $t5, $t5, $v1
/* 0558 */ sll    $t5, $t5, 2
/* 055C */ addiu  $t6, $t6, %lo(bss_0)
/* 0560 */ addu   $t7, $t5, $t6
/* 0564 */ lhu    $t8, 0x16($t7)
/* 0568 */ andi   $t9, $t8, 0x1000
/* 056C */ bnel   $t9, $zero, .L5E8
/* 0570 */ lb     $v0, 0x1E($t0)
/* 0574 */ lw     $t5, GOT_bss($gp)
/* 0578 */ lw     $at, GOT_bss($gp)
/* 057C */ sb     $v1, 0x0($t2)
/* 0580 */ lw     $t5, %lo(bss_968)($t5)
/* 0584 */ addiu  $t3, $zero, 0xFF
/* 0588 */ sh     $t3, %lo(bss_964)($at)
/* 058C */ lw     $v0, 0x0($t5)
/* 0590 */ bltzl  $v0, .L5E8
/* 0594 */ lb     $v0, 0x1E($t0)
/* 0598 */ lw     $t6, GOT_gDLL_amsfx($gp)
/* 059C */ sw     $zero, 0x10($sp)
/* 05A0 */ sw     $zero, 0x14($sp)
/* 05A4 */ lw     $t6, 0x0($t6)
/* 05A8 */ sw     $zero, 0x18($sp)
/* 05AC */ sw     $t0, 0x38($sp)
/* 05B0 */ lw     $t7, 0x0($t6)
/* 05B4 */ or     $a0, $zero, $zero
/* 05B8 */ andi   $a1, $v0, 0xFFFF
/* 05BC */ lw     $t9, 0xC($t7)  # gDLL_amsfx[2]
/* 05C0 */ addiu  $a2, $zero, 0x7F
/* 05C4 */ or     $a3, $zero, $zero
/* 05C8 */ jalr   $t9
/* 05CC */ nop
/* 05D0 */ lw     $gp, 0x28($sp)
/* 05D4 */ lw     $t0, 0x38($sp)
/* 05D8 */ addiu  $t1, $zero, -0x1
/* 05DC */ lw     $t2, GOT_bss($gp)
/* 05E0 */ addiu  $t2, $t2, %lo(bss_961)
.L5E4:
/* 05E4 */ lb     $v0, 0x1E($t0)
.L5E8:
/* 05E8 */ lw     $t4, GOT_bss($gp)
/* 05EC */ addiu  $t3, $zero, 0xFF
/* 05F0 */ beq    $t1, $v0, .L72C
/* 05F4 */ addiu  $t4, $t4, %lo(bss_964)
/* 05F8 */ lw     $t5, GOT_bss($gp)
/* 05FC */ lb     $t6, 0x3F($sp)
/* 0600 */ sll    $t8, $v0, 4
/* 0604 */ subu   $t8, $t8, $v0
/* 0608 */ sll    $t8, $t8, 2
/* 060C */ addiu  $t5, $t5, %lo(bss_0)
/* 0610 */ bgez   $t6, .L698
/* 0614 */ addu   $t0, $t8, $t5
/* 0618 */ lb     $v1, 0x1C($t0)
/* 061C */ beql   $t1, $v1, .L69C
/* 0620 */ lb     $t5, 0x3F($sp)
/* 0624 */ lb     $t7, 0x0($t2)
/* 0628 */ lw     $t6, GOT_bss($gp)
/* 062C */ sll    $t9, $t7, 4
/* 0630 */ subu   $t9, $t9, $t7
/* 0634 */ sll    $t9, $t9, 2
/* 0638 */ addu   $t8, $t9, $t5
/* 063C */ sb     $v1, 0x1E($t8)
/* 0640 */ sh     $t3, 0x0($t4)
/* 0644 */ lw     $t6, %lo(bss_968)($t6)
/* 0648 */ lw     $v0, 0x0($t6)
/* 064C */ bltzl  $v0, .L864
/* 0650 */ lb     $v0, 0x0($t2)
/* 0654 */ lw     $t7, GOT_gDLL_amsfx($gp)
/* 0658 */ sw     $zero, 0x10($sp)
/* 065C */ sw     $zero, 0x14($sp)
/* 0660 */ lw     $t7, 0x0($t7)
/* 0664 */ sw     $zero, 0x18($sp)
/* 0668 */ or     $a0, $zero, $zero
/* 066C */ lw     $t9, 0x0($t7)
/* 0670 */ andi   $a1, $v0, 0xFFFF
/* 0674 */ addiu  $a2, $zero, 0x7F
/* 0678 */ lw     $t9, 0xC($t9)  # gDLL_amsfx[2]
/* 067C */ or     $a3, $zero, $zero
/* 0680 */ jalr   $t9
/* 0684 */ nop
/* 0688 */ lw     $gp, 0x28($sp)
/* 068C */ lw     $t2, GOT_bss($gp)
/* 0690 */ b      .L860
/* 0694 */ addiu  $t2, $t2, %lo(bss_961)
.L698:
/* 0698 */ lb     $t5, 0x3F($sp)
.L69C:
/* 069C */ blezl  $t5, .L864
/* 06A0 */ lb     $v0, 0x0($t2)
/* 06A4 */ lb     $v1, 0x1D($t0)
/* 06A8 */ beql   $t1, $v1, .L864
/* 06AC */ lb     $v0, 0x0($t2)
/* 06B0 */ lb     $t8, 0x0($t2)
/* 06B4 */ lw     $t7, GOT_bss($gp)
/* 06B8 */ lw     $t5, GOT_bss($gp)
/* 06BC */ sll    $t6, $t8, 4
/* 06C0 */ subu   $t6, $t6, $t8
/* 06C4 */ sll    $t6, $t6, 2
/* 06C8 */ addiu  $t7, $t7, %lo(bss_0)
/* 06CC */ addu   $t9, $t6, $t7
/* 06D0 */ sb     $v1, 0x1E($t9)
/* 06D4 */ sh     $t3, 0x0($t4)
/* 06D8 */ lw     $t5, %lo(bss_968)($t5)
/* 06DC */ lw     $v0, 0x0($t5)
/* 06E0 */ bltzl  $v0, .L864
/* 06E4 */ lb     $v0, 0x0($t2)
/* 06E8 */ lw     $t8, GOT_gDLL_amsfx($gp)
/* 06EC */ sw     $zero, 0x10($sp)
/* 06F0 */ sw     $zero, 0x14($sp)
/* 06F4 */ lw     $t8, 0x0($t8)
/* 06F8 */ sw     $zero, 0x18($sp)
/* 06FC */ or     $a0, $zero, $zero
/* 0700 */ lw     $t6, 0x0($t8)
/* 0704 */ andi   $a1, $v0, 0xFFFF
/* 0708 */ addiu  $a2, $zero, 0x7F
/* 070C */ lw     $t9, 0xC($t6)  # gDLL_amsfx[2]
/* 0710 */ or     $a3, $zero, $zero
/* 0714 */ jalr   $t9
/* 0718 */ nop
/* 071C */ lw     $gp, 0x28($sp)
/* 0720 */ lw     $t2, GOT_bss($gp)
/* 0724 */ b      .L860
/* 0728 */ addiu  $t2, $t2, %lo(bss_961)
.L72C:
/* 072C */ lb     $t7, 0x3F($sp)
/* 0730 */ bgezl  $t7, .L7CC
/* 0734 */ lb     $t7, 0x3F($sp)
/* 0738 */ lb     $v1, 0x1C($t0)
/* 073C */ beq    $t1, $v1, .L7C8
/* 0740 */ sll    $t5, $v1, 4
/* 0744 */ lw     $t8, GOT_bss($gp)
/* 0748 */ subu   $t5, $t5, $v1
/* 074C */ sll    $t5, $t5, 2
/* 0750 */ addiu  $t8, $t8, %lo(bss_0)
/* 0754 */ addu   $t6, $t5, $t8
/* 0758 */ lhu    $t9, 0x16($t6)
/* 075C */ andi   $t7, $t9, 0x1000
/* 0760 */ bnel   $t7, $zero, .L7CC
/* 0764 */ lb     $t7, 0x3F($sp)
/* 0768 */ lw     $t5, GOT_bss($gp)
/* 076C */ sb     $v1, 0x0($t2)
/* 0770 */ sh     $t3, 0x0($t4)
/* 0774 */ lw     $t5, %lo(bss_968)($t5)
/* 0778 */ lw     $v0, 0x0($t5)
/* 077C */ bltzl  $v0, .L864
/* 0780 */ lb     $v0, 0x0($t2)
/* 0784 */ lw     $t8, GOT_gDLL_amsfx($gp)
/* 0788 */ sw     $zero, 0x10($sp)
/* 078C */ sw     $zero, 0x14($sp)
/* 0790 */ lw     $t8, 0x0($t8)
/* 0794 */ sw     $zero, 0x18($sp)
/* 0798 */ or     $a0, $zero, $zero
/* 079C */ lw     $t6, 0x0($t8)
/* 07A0 */ andi   $a1, $v0, 0xFFFF
/* 07A4 */ addiu  $a2, $zero, 0x7F
/* 07A8 */ lw     $t9, 0xC($t6)  # gDLL_amsfx[2]
/* 07AC */ or     $a3, $zero, $zero
/* 07B0 */ jalr   $t9
/* 07B4 */ nop
/* 07B8 */ lw     $gp, 0x28($sp)
/* 07BC */ lw     $t2, GOT_bss($gp)
/* 07C0 */ b      .L860
/* 07C4 */ addiu  $t2, $t2, %lo(bss_961)
.L7C8:
/* 07C8 */ lb     $t7, 0x3F($sp)
.L7CC:
/* 07CC */ blezl  $t7, .L864
/* 07D0 */ lb     $v0, 0x0($t2)
/* 07D4 */ lb     $v1, 0x1D($t0)
/* 07D8 */ beq    $t1, $v1, .L860
/* 07DC */ sll    $t5, $v1, 4
/* 07E0 */ lw     $t8, GOT_bss($gp)
/* 07E4 */ subu   $t5, $t5, $v1
/* 07E8 */ sll    $t5, $t5, 2
/* 07EC */ addiu  $t8, $t8, %lo(bss_0)
/* 07F0 */ addu   $t6, $t5, $t8
/* 07F4 */ lhu    $t9, 0x16($t6)
/* 07F8 */ andi   $t7, $t9, 0x1000
/* 07FC */ bnel   $t7, $zero, .L864
/* 0800 */ lb     $v0, 0x0($t2)
/* 0804 */ lw     $t5, GOT_bss($gp)
/* 0808 */ sb     $v1, 0x0($t2)
/* 080C */ sh     $t3, 0x0($t4)
/* 0810 */ lw     $t5, %lo(bss_968)($t5)
/* 0814 */ lw     $v0, 0x0($t5)
/* 0818 */ bltzl  $v0, .L864
/* 081C */ lb     $v0, 0x0($t2)
/* 0820 */ lw     $t8, GOT_gDLL_amsfx($gp)
/* 0824 */ sw     $zero, 0x10($sp)
/* 0828 */ sw     $zero, 0x14($sp)
/* 082C */ lw     $t8, 0x0($t8)
/* 0830 */ sw     $zero, 0x18($sp)
/* 0834 */ or     $a0, $zero, $zero
/* 0838 */ lw     $t6, 0x0($t8)
/* 083C */ andi   $a1, $v0, 0xFFFF
/* 0840 */ addiu  $a2, $zero, 0x7F
/* 0844 */ lw     $t9, 0xC($t6)  # gDLL_amsfx[2]
/* 0848 */ or     $a3, $zero, $zero
/* 084C */ jalr   $t9
/* 0850 */ nop
/* 0854 */ lw     $gp, 0x28($sp)
/* 0858 */ lw     $t2, GOT_bss($gp)
/* 085C */ addiu  $t2, $t2, %lo(bss_961)
.L860:
/* 0860 */ lb     $v0, 0x0($t2)
.L864:
/* 0864 */ bgez   $v0, .L880
/* 0868 */ nop
/* 086C */ lw     $t7, GOT_bss($gp)
/* 0870 */ lb     $t7, %lo(bss_962)($t7)
/* 0874 */ addiu  $t5, $t7, -0x1
/* 0878 */ sb     $t5, 0x0($t2)
/* 087C */ lb     $v0, 0x0($t2)
.L880:
/* 0880 */ lw     $t8, GOT_bss($gp)
/* 0884 */ lb     $t8, %lo(bss_962)($t8)
/* 0888 */ slt    $at, $v0, $t8
/* 088C */ bnez   $at, .L898
/* 0890 */ nop
/* 0894 */ sb     $zero, 0x0($t2)
.L898:
/* 0898 */ lw     $t6, GOT_bss($gp)
/* 089C */ lb     $t6, %lo(bss_960)($t6)
/* 08A0 */ beqz   $t6, .L9F8
/* 08A4 */ nop
/* 08A8 */ lw     $t9, GOT_joyGetPressed($gp)
/* 08AC */ or     $a0, $zero, $zero
/* 08B0 */ jalr   $t9
/* 08B4 */ nop
/* 08B8 */ lw     $gp, 0x28($sp)
/* 08BC */ or     $v1, $v0, $zero
/* 08C0 */ andi   $t9, $v0, 0x9000
/* 08C4 */ lw     $t2, GOT_bss($gp)
/* 08C8 */ andi   $t5, $v1, 0x4000
/* 08CC */ beqz   $t9, .L988
/* 08D0 */ addiu  $t2, $t2, %lo(bss_961)
/* 08D4 */ lb     $t7, 0x0($t2)
/* 08D8 */ lw     $t8, GOT_bss($gp)
/* 08DC */ sll    $t5, $t7, 4
/* 08E0 */ subu   $t5, $t5, $t7
/* 08E4 */ sll    $t5, $t5, 2
/* 08E8 */ addiu  $t8, $t8, %lo(bss_0)
/* 08EC */ addu   $t6, $t5, $t8
/* 08F0 */ lhu    $t9, 0x16($t6)
/* 08F4 */ andi   $t7, $t9, 0x20
/* 08F8 */ bnez   $t7, .L9F8
/* 08FC */ nop
/* 0900 */ lw     $t9, GOT_bitTableGet($gp)
/* 0904 */ addiu  $a0, $zero, 0x44F
/* 0908 */ jalr   $t9
/* 090C */ nop
/* 0910 */ bnez   $v0, .L9F8
/* 0914 */ lw     $gp, 0x28($sp)
/* 0918 */ lw     $t9, GOT_joyMaskButtons($gp)
/* 091C */ or     $a0, $zero, $zero
/* 0920 */ ori    $a1, $zero, 0x9000
/* 0924 */ jalr   $t9
/* 0928 */ nop
/* 092C */ lw     $gp, 0x28($sp)
/* 0930 */ lw     $t5, GOT_bss($gp)
/* 0934 */ lw     $t5, %lo(bss_968)($t5)
/* 0938 */ lw     $v0, 0x4($t5)
/* 093C */ bltzl  $v0, .L980
/* 0940 */ addiu  $t7, $zero, 0x1
/* 0944 */ lw     $t8, GOT_gDLL_amsfx($gp)
/* 0948 */ sw     $zero, 0x10($sp)
/* 094C */ sw     $zero, 0x14($sp)
/* 0950 */ lw     $t8, 0x0($t8)
/* 0954 */ sw     $zero, 0x18($sp)
/* 0958 */ or     $a0, $zero, $zero
/* 095C */ lw     $t6, 0x0($t8)
/* 0960 */ andi   $a1, $v0, 0xFFFF
/* 0964 */ addiu  $a2, $zero, 0x7F
/* 0968 */ lw     $t9, 0xC($t6)  # gDLL_amsfx[2]
/* 096C */ or     $a3, $zero, $zero
/* 0970 */ jalr   $t9
/* 0974 */ nop
/* 0978 */ lw     $gp, 0x28($sp)
/* 097C */ addiu  $t7, $zero, 0x1
.L980:
/* 0980 */ b      .L9F8
/* 0984 */ sw     $t7, 0x40($sp)
.L988:
/* 0988 */ beqz   $t5, .L9F8
/* 098C */ nop
/* 0990 */ lw     $t8, GOT_bss($gp)
/* 0994 */ lw     $t8, %lo(bss_968)($t8)
/* 0998 */ lw     $v0, 0x8($t8)
/* 099C */ bltz   $v0, .L9DC
/* 09A0 */ nop
/* 09A4 */ lw     $t6, GOT_gDLL_amsfx($gp)
/* 09A8 */ sw     $zero, 0x10($sp)
/* 09AC */ sw     $zero, 0x14($sp)
/* 09B0 */ lw     $t6, 0x0($t6)
/* 09B4 */ sw     $zero, 0x18($sp)
/* 09B8 */ or     $a0, $zero, $zero
/* 09BC */ lw     $t9, 0x0($t6)
/* 09C0 */ andi   $a1, $v0, 0xFFFF
/* 09C4 */ addiu  $a2, $zero, 0x7F
/* 09C8 */ lw     $t9, 0xC($t9)  # gDLL_amsfx[2]
/* 09CC */ or     $a3, $zero, $zero
/* 09D0 */ jalr   $t9
/* 09D4 */ nop
/* 09D8 */ lw     $gp, 0x28($sp)
.L9DC:
/* 09DC */ lw     $t9, GOT_joyMaskButtons($gp)
/* 09E0 */ or     $a0, $zero, $zero
/* 09E4 */ addiu  $a1, $zero, 0x4000
/* 09E8 */ jalr   $t9
/* 09EC */ nop
/* 09F0 */ lw     $gp, 0x28($sp)
/* 09F4 */ sw     $zero, 0x40($sp)
.L9F8:
/* 09F8 */ lw     $a0, GOT_bss($gp)
/* 09FC */ lw     $t4, GOT_bss($gp)
/* 0A00 */ addiu  $a0, $a0, %lo(bss_963)
/* 0A04 */ lb     $v1, 0x0($a0)
/* 0A08 */ addiu  $t4, $t4, %lo(bss_964)
/* 0A0C */ beqz   $v1, .LA34
/* 0A10 */ nop
/* 0A14 */ lw     $t5, GOT_D_8008C950($gp)
/* 0A18 */ lh     $t7, 0x0($t4)
/* 0A1C */ lbu    $t5, 0x0($t5)
/* 0A20 */ sll    $t8, $t5, 2
/* 0A24 */ addu   $t8, $t8, $t5
/* 0A28 */ addu   $t6, $t7, $t8
/* 0A2C */ b      .LA50
/* 0A30 */ sh     $t6, 0x0($t4)
.LA34:
/* 0A34 */ lw     $t5, GOT_D_8008C950($gp)
/* 0A38 */ lh     $t9, 0x0($t4)
/* 0A3C */ lbu    $t5, 0x0($t5)
/* 0A40 */ sll    $t7, $t5, 2
/* 0A44 */ addu   $t7, $t7, $t5
/* 0A48 */ subu   $t8, $t9, $t7
/* 0A4C */ sh     $t8, 0x0($t4)
.LA50:
/* 0A50 */ lh     $v0, 0x0($t4)
/* 0A54 */ addiu  $t6, $zero, 0x1FE
/* 0A58 */ xori   $t9, $v1, 0x1
/* 0A5C */ slti   $at, $v0, 0x100
/* 0A60 */ bnez   $at, .LA74
/* 0A64 */ subu   $t5, $t6, $v0
/* 0A68 */ sh     $t5, 0x0($t4)
/* 0A6C */ b      .LA88
/* 0A70 */ sb     $t9, 0x0($a0)
.LA74:
/* 0A74 */ bgez   $v0, .LA88
/* 0A78 */ negu   $t7, $v0
/* 0A7C */ xori   $t8, $v1, 0x1
/* 0A80 */ sh     $t7, 0x0($t4)
/* 0A84 */ sb     $t8, 0x0($a0)
.LA88:
/* 0A88 */ lw     $t9, GOT_text($gp)
/* 0A8C */ lw     $at, GOT_bss($gp)
/* 0A90 */ addiu  $t6, $zero, 0x1
/* 0A94 */ addiu  $t9, $t9, %lo(picmenuMarkOverlaps)
/* 0A98 */ jalr   $t9
/* 0A9C */ sb     $t6, %lo(bss_960)($at)
/* 0AA0 */ lw     $gp, 0x28($sp)
/* 0AA4 */ lw     $t9, GOT_text($gp)
/* 0AA8 */ addiu  $t9, $t9, %lo(picmenuGrowBounds)
/* 0AAC */ jalr   $t9
/* 0AB0 */ nop
/* 0AB4 */ lw     $gp, 0x28($sp)
/* 0AB8 */ lw     $v0, 0x40($sp)
.LABC:
/* 0ABC */ lw     $ra, 0x2C($sp)
/* 0AC0 */ addiu  $sp, $sp, 0x48
/* 0AC4 */ jr     $ra
/* 0AC8 */ nop

# Draws the items that have changed.
# export 3
glabel picmenuDraw
/* 0ACC */ lui    $gp, 0x0
/* 0AD0 */ ori    $gp, $gp, 0x0
/* 0AD4 */ nop
/* 0AD8 */ addiu  $sp, $sp, -0x78
/* 0ADC */ sw     $ra, 0x4C($sp)
/* 0AE0 */ sw     $fp, 0x48($sp)
/* 0AE4 */ sw     $gp, 0x44($sp)
/* 0AE8 */ sw     $s7, 0x40($sp)
/* 0AEC */ sw     $s6, 0x3C($sp)
/* 0AF0 */ sw     $s5, 0x38($sp)
/* 0AF4 */ sw     $s4, 0x34($sp)
/* 0AF8 */ sw     $s3, 0x30($sp)
/* 0AFC */ sw     $s2, 0x2C($sp)
/* 0B00 */ sw     $s1, 0x28($sp)
/* 0B04 */ sw     $s0, 0x24($sp)
/* 0B08 */ sw     $a0, 0x78($sp)
/* 0B0C */ lw     $t6, GOT_bss($gp)
/* 0B10 */ sw     $zero, 0x74($sp)
/* 0B14 */ lb     $t6, %lo(bss_962)($t6)
/* 0B18 */ blezl  $t6, .L1078
/* 0B1C */ lw     $ra, 0x4C($sp)
/* 0B20 */ lw     $v1, GOT_bss($gp)
/* 0B24 */ lw     $s7, GOT_data($gp)
/* 0B28 */ addiu  $fp, $zero, -0x1
/* 0B2C */ addiu  $v1, $v1, %lo(bss_0)
/* 0B30 */ addiu  $s7, $s7, %lo(data_C)
/* 0B34 */ lhu    $v0, 0x16($v1)
.LB38:
/* 0B38 */ or     $s6, $v1, $zero
/* 0B3C */ andi   $t7, $v0, 0x1040
/* 0B40 */ beql   $t7, $zero, .LB6C
/* 0B44 */ lb     $t1, 0x38($v1)
/* 0B48 */ lb     $t8, 0x38($v1)
/* 0B4C */ addiu  $t9, $t8, -0x1
/* 0B50 */ sb     $t9, 0x38($v1)
/* 0B54 */ lb     $t0, 0x38($v1)
/* 0B58 */ bgez   $t0, .L1050
/* 0B5C */ nop
/* 0B60 */ b      .L1050
/* 0B64 */ sb     $zero, 0x38($v1)
/* 0B68 */ lb     $t1, 0x38($v1)
.LB6C:
/* 0B6C */ andi   $t2, $v0, 0x200
/* 0B70 */ bnel   $t1, $zero, .LB84
/* 0B74 */ lb     $v0, 0x1E($v1)
/* 0B78 */ beqz   $t2, .L1030
/* 0B7C */ sw     $v1, 0x50($sp)
/* 0B80 */ lb     $v0, 0x1E($v1)
.LB84:
/* 0B84 */ or     $s2, $zero, $zero
/* 0B88 */ beq    $fp, $v0, .LBA4
/* 0B8C */ sll    $t3, $v0, 4
/* 0B90 */ lw     $t4, GOT_bss($gp)
/* 0B94 */ subu   $t3, $t3, $v0
/* 0B98 */ sll    $t3, $t3, 2
/* 0B9C */ addiu  $t4, $t4, %lo(bss_0)
/* 0BA0 */ addu   $s6, $t3, $t4
.LBA4:
/* 0BA4 */ lhu    $v0, 0x16($s6)
/* 0BA8 */ sw     $v1, 0x50($sp)
/* 0BAC */ andi   $t5, $v0, 0x4
/* 0BB0 */ beqz   $t5, .LC64
/* 0BB4 */ andi   $t6, $v0, 0x800
/* 0BB8 */ lh     $s3, 0xA($s6)
/* 0BBC */ lh     $s5, 0xC($s6)
/* 0BC0 */ beqz   $t6, .LBDC
/* 0BC4 */ sw     $v1, 0x50($sp)
/* 0BC8 */ lw     $s4, GOT_bss($gp)
/* 0BCC */ lh     $s4, %lo(bss_966)($s4)
/* 0BD0 */ sll    $t7, $s4, 7
/* 0BD4 */ b      .LBEC
/* 0BD8 */ sra    $s4, $t7, 8
.LBDC:
/* 0BDC */ lw     $s4, GOT_bss($gp)
/* 0BE0 */ lh     $s4, %lo(bss_966)($s4)
/* 0BE4 */ sll    $t9, $s4, 8
/* 0BE8 */ sra    $s4, $t9, 8
.LBEC:
/* 0BEC */ lb     $t1, 0x1F($s6)
/* 0BF0 */ addu   $s0, $s6, $s2
/* 0BF4 */ beql   $fp, $t1, .LC68
/* 0BF8 */ lhu    $v0, 0x16($s6)
/* 0BFC */ lb     $s1, 0x1F($s0)
/* 0C00 */ sll    $t2, $s1, 3
.LC04:
/* 0C04 */ addu   $t3, $s7, $t2
/* 0C08 */ lw     $t9, GOT_texDrawRectWhole($gp)
/* 0C0C */ lw     $a1, 0x0($t3)
/* 0C10 */ sw     $zero, 0x1C($sp)
/* 0C14 */ sw     $s4, 0x18($sp)
/* 0C18 */ sw     $zero, 0x14($sp)
/* 0C1C */ sw     $zero, 0x10($sp)
/* 0C20 */ lw     $a0, 0x78($sp)
/* 0C24 */ or     $a2, $s3, $zero
/* 0C28 */ jalr   $t9
/* 0C2C */ or     $a3, $s5, $zero
/* 0C30 */ lb     $t4, 0x1F($s0)
/* 0C34 */ lb     $s1, 0x20($s0)
/* 0C38 */ lw     $gp, 0x44($sp)
/* 0C3C */ sll    $t5, $t4, 3
/* 0C40 */ addu   $t6, $s7, $t5
/* 0C44 */ lbu    $t7, 0x6($t6)
/* 0C48 */ addiu  $s2, $s2, 0x1
/* 0C4C */ addiu  $s0, $s0, 0x1
/* 0C50 */ beq    $fp, $s1, .LC64
/* 0C54 */ addu   $s3, $s3, $t7
/* 0C58 */ slti   $at, $s2, 0x19
/* 0C5C */ bnel   $at, $zero, .LC04
/* 0C60 */ sll    $t2, $s1, 3
.LC64:
/* 0C64 */ lhu    $v0, 0x16($s6)
.LC68:
/* 0C68 */ lw     $a2, GOT_bss($gp)
/* 0C6C */ addiu  $a0, $zero, 0x1
/* 0C70 */ andi   $a3, $v0, 0x800
/* 0C74 */ beqz   $a3, .LC8C
/* 0C78 */ lh     $a2, %lo(bss_966)($a2)
/* 0C7C */ sll    $s4, $a2, 7
/* 0C80 */ sra    $t8, $s4, 8
/* 0C84 */ b      .LC90
/* 0C88 */ or     $s4, $t8, $zero
.LC8C:
/* 0C8C */ or     $s4, $a2, $zero
.LC90:
/* 0C90 */ andi   $t9, $v0, 0x80
/* 0C94 */ beqz   $t9, .LDC0
/* 0C98 */ addiu  $a1, $zero, 0xFF
/* 0C9C */ lw     $t1, GOT_bss($gp)
/* 0CA0 */ lw     $t0, 0x74($sp)
/* 0CA4 */ addiu  $a0, $zero, 0x1
/* 0CA8 */ lb     $t1, %lo(bss_961)($t1)
/* 0CAC */ addiu  $t3, $zero, 0xFF
/* 0CB0 */ bne    $t0, $t1, .LD90
/* 0CB4 */ nop
/* 0CB8 */ lw     $v1, GOT_bss($gp)
/* 0CBC */ lw     $t2, GOT_bss($gp)
/* 0CC0 */ lw     $v0, GOT_bss($gp)
/* 0CC4 */ lh     $v1, %lo(bss_96C)($v1)
/* 0CC8 */ lh     $t2, %lo(bss_972)($t2)
/* 0CCC */ lh     $v0, %lo(bss_964)($v0)
/* 0CD0 */ lw     $a0, GOT_bss($gp)
/* 0CD4 */ subu   $t3, $t2, $v1
/* 0CD8 */ multu  $t3, $v0
/* 0CDC */ lw     $t8, GOT_bss($gp)
/* 0CE0 */ lh     $a0, %lo(bss_96E)($a0)
/* 0CE4 */ lw     $a1, GOT_bss($gp)
/* 0CE8 */ lh     $t8, %lo(bss_974)($t8)
/* 0CEC */ sll    $s4, $a2, 8
/* 0CF0 */ lh     $a1, %lo(bss_970)($a1)
/* 0CF4 */ subu   $t9, $t8, $a0
/* 0CF8 */ mflo   $t4
/* 0CFC */ sra    $t5, $t4, 8
/* 0D00 */ lw     $t4, GOT_bss($gp)
/* 0D04 */ multu  $t9, $v0
/* 0D08 */ addu   $s0, $v1, $t5
/* 0D0C */ lh     $t4, %lo(bss_976)($t4)
/* 0D10 */ sll    $t6, $s0, 16
/* 0D14 */ sra    $s0, $t6, 16
/* 0D18 */ subu   $t5, $t4, $a1
/* 0D1C */ mflo   $t0
/* 0D20 */ sra    $t1, $t0, 8
/* 0D24 */ addu   $s1, $a0, $t1
/* 0D28 */ multu  $t5, $v0
/* 0D2C */ sll    $t2, $s1, 16
/* 0D30 */ sra    $s1, $t2, 16
/* 0D34 */ sra    $t1, $s4, 8
/* 0D38 */ or     $s4, $t1, $zero
/* 0D3C */ addiu  $t2, $zero, 0xFF
/* 0D40 */ addiu  $a0, $zero, 0x1
/* 0D44 */ mflo   $t6
/* 0D48 */ sra    $t7, $t6, 8
/* 0D4C */ addu   $s2, $a1, $t7
/* 0D50 */ sll    $t8, $s2, 16
/* 0D54 */ beqz   $a3, .LD6C
/* 0D58 */ sra    $s2, $t8, 16
/* 0D5C */ sll    $s4, $a2, 7
/* 0D60 */ sra    $t0, $s4, 8
/* 0D64 */ b      .LD6C
/* 0D68 */ or     $s4, $t0, $zero
.LD6C:
/* 0D6C */ lw     $t9, GOT_fontSetWindowTextColour($gp)
/* 0D70 */ or     $a1, $s0, $zero
/* 0D74 */ or     $a2, $s1, $zero
/* 0D78 */ or     $a3, $s2, $zero
/* 0D7C */ sw     $t2, 0x10($sp)
/* 0D80 */ jalr   $t9
/* 0D84 */ sw     $s4, 0x14($sp)
/* 0D88 */ b      .LDDC
/* 0D8C */ lw     $gp, 0x44($sp)
.LD90:
/* 0D90 */ lw     $t9, GOT_fontSetWindowTextColour($gp)
/* 0D94 */ lw     $a1, GOT_bss($gp)
/* 0D98 */ lw     $a2, GOT_bss($gp)
/* 0D9C */ lw     $a3, GOT_bss($gp)
/* 0DA0 */ sw     $t3, 0x10($sp)
/* 0DA4 */ sw     $s4, 0x14($sp)
/* 0DA8 */ lh     $a1, %lo(bss_96C)($a1)
/* 0DAC */ lh     $a2, %lo(bss_96E)($a2)
/* 0DB0 */ jalr   $t9
/* 0DB4 */ lh     $a3, %lo(bss_970)($a3)
/* 0DB8 */ b      .LDDC
/* 0DBC */ lw     $gp, 0x44($sp)
.LDC0:
/* 0DC0 */ lw     $t9, GOT_fontSetWindowTextColour($gp)
/* 0DC4 */ addiu  $a2, $zero, 0xFF
/* 0DC8 */ addiu  $a3, $zero, 0xFF
/* 0DCC */ sw     $zero, 0x10($sp)
/* 0DD0 */ jalr   $t9
/* 0DD4 */ sw     $s4, 0x14($sp)
/* 0DD8 */ lw     $gp, 0x44($sp)
.LDDC:
/* 0DDC */ lw     $t9, GOT_fontSetWindowFont($gp)
/* 0DE0 */ addiu  $a0, $zero, 0x1
/* 0DE4 */ lbu    $a1, 0x18($s6)
/* 0DE8 */ jalr   $t9
/* 0DEC */ nop
/* 0DF0 */ lhu    $t4, 0x16($s6)
/* 0DF4 */ lw     $gp, 0x44($sp)
/* 0DF8 */ addiu  $a0, $zero, 0x1
/* 0DFC */ andi   $t5, $t4, 0x2
/* 0E00 */ beqz   $t5, .LE10
/* 0E04 */ addiu  $t6, $zero, 0x2
/* 0E08 */ b      .LE14
/* 0E0C */ addiu  $v0, $zero, 0x4
.LE10:
/* 0E10 */ or     $v0, $zero, $zero
.LE14:
/* 0E14 */ lw     $t9, GOT_fontAddText($gp)
/* 0E18 */ lh     $a1, 0x4($s6)
/* 0E1C */ lh     $a2, 0x6($s6)
/* 0E20 */ lw     $a3, 0x0($s6)
/* 0E24 */ sw     $v0, 0x14($sp)
/* 0E28 */ jalr   $t9
/* 0E2C */ sw     $t6, 0x10($sp)
/* 0E30 */ lhu    $v0, 0x16($s6)
/* 0E34 */ lw     $gp, 0x44($sp)
/* 0E38 */ andi   $t7, $v0, 0x80
/* 0E3C */ bnel   $t7, $zero, .LEFC
/* 0E40 */ andi   $t8, $v0, 0x100
/* 0E44 */ lw     $t9, GOT_bss($gp)
/* 0E48 */ lw     $t8, 0x74($sp)
/* 0E4C */ lb     $t9, %lo(bss_961)($t9)
/* 0E50 */ bnel   $t8, $t9, .LEFC
/* 0E54 */ andi   $t8, $v0, 0x100
/* 0E58 */ lw     $t0, GOT_bss($gp)
/* 0E5C */ lw     $t2, GOT_bss($gp)
/* 0E60 */ lw     $t9, GOT_fontSetWindowTextColour($gp)
/* 0E64 */ lh     $t0, %lo(bss_964)($t0)
/* 0E68 */ lh     $t2, %lo(bss_966)($t2)
/* 0E6C */ addiu  $a0, $zero, 0x1
/* 0E70 */ addiu  $t1, $t0, 0x1
/* 0E74 */ multu  $t1, $t2
/* 0E78 */ addiu  $a1, $zero, 0xFF
/* 0E7C */ addiu  $a2, $zero, 0xFF
/* 0E80 */ addiu  $a3, $zero, 0xFF
/* 0E84 */ sw     $zero, 0x10($sp)
/* 0E88 */ mflo   $t3
/* 0E8C */ sra    $t4, $t3, 8
/* 0E90 */ jalr   $t9
/* 0E94 */ sw     $t4, 0x14($sp)
/* 0E98 */ lw     $gp, 0x44($sp)
/* 0E9C */ addiu  $a0, $zero, 0x1
/* 0EA0 */ lbu    $a1, 0x19($s6)
/* 0EA4 */ lw     $t9, GOT_fontSetWindowFont($gp)
/* 0EA8 */ jalr   $t9
/* 0EAC */ nop
/* 0EB0 */ lhu    $t5, 0x16($s6)
/* 0EB4 */ lw     $gp, 0x44($sp)
/* 0EB8 */ addiu  $a0, $zero, 0x1
/* 0EBC */ andi   $t6, $t5, 0x2
/* 0EC0 */ beqz   $t6, .LED0
/* 0EC4 */ addiu  $t7, $zero, 0x1
/* 0EC8 */ b      .LED4
/* 0ECC */ addiu  $v0, $zero, 0x4
.LED0:
/* 0ED0 */ or     $v0, $zero, $zero
.LED4:
/* 0ED4 */ lw     $t9, GOT_fontAddText($gp)
/* 0ED8 */ lh     $a1, 0x4($s6)
/* 0EDC */ lh     $a2, 0x6($s6)
/* 0EE0 */ lw     $a3, 0x0($s6)
/* 0EE4 */ sw     $v0, 0x14($sp)
/* 0EE8 */ jalr   $t9
/* 0EEC */ sw     $t7, 0x10($sp)
/* 0EF0 */ lw     $gp, 0x44($sp)
/* 0EF4 */ lhu    $v0, 0x16($s6)
/* 0EF8 */ andi   $t8, $v0, 0x100
.LEFC:
/* 0EFC */ beqz   $t8, .LF98
/* 0F00 */ addiu  $a0, $zero, 0x1
/* 0F04 */ lw     $t0, GOT_bss($gp)
/* 0F08 */ addiu  $t9, $zero, 0xFF
/* 0F0C */ sw     $t9, 0x10($sp)
/* 0F10 */ lh     $t0, %lo(bss_966)($t0)
/* 0F14 */ lw     $t9, GOT_fontSetWindowTextColour($gp)
/* 0F18 */ or     $a1, $zero, $zero
/* 0F1C */ sll    $t1, $t0, 2
/* 0F20 */ addu   $t1, $t1, $t0
/* 0F24 */ sll    $t1, $t1, 2
/* 0F28 */ subu   $t1, $t1, $t0
/* 0F2C */ sll    $t1, $t1, 2
/* 0F30 */ subu   $t1, $t1, $t0
/* 0F34 */ sll    $t1, $t1, 1
/* 0F38 */ sra    $t2, $t1, 8
/* 0F3C */ sw     $t2, 0x14($sp)
/* 0F40 */ or     $a2, $zero, $zero
/* 0F44 */ jalr   $t9
/* 0F48 */ or     $a3, $zero, $zero
/* 0F4C */ lhu    $t3, 0x16($s6)
/* 0F50 */ lw     $gp, 0x44($sp)
/* 0F54 */ addiu  $a0, $zero, 0x1
/* 0F58 */ andi   $t4, $t3, 0x2
/* 0F5C */ beqz   $t4, .LF6C
/* 0F60 */ addiu  $t5, $zero, 0x3
/* 0F64 */ b      .LF70
/* 0F68 */ addiu  $v0, $zero, 0x4
.LF6C:
/* 0F6C */ or     $v0, $zero, $zero
.LF70:
/* 0F70 */ lw     $t9, GOT_fontAddText($gp)
/* 0F74 */ lh     $a1, 0x4($s6)
/* 0F78 */ lh     $a2, 0x6($s6)
/* 0F7C */ lw     $a3, 0x0($s6)
/* 0F80 */ sw     $v0, 0x14($sp)
/* 0F84 */ sw     $t5, 0x10($sp)
/* 0F88 */ addiu  $a1, $a1, -0x1
/* 0F8C */ jalr   $t9
/* 0F90 */ addiu  $a2, $a2, -0x1
/* 0F94 */ lw     $gp, 0x44($sp)
.LF98:
/* 0F98 */ lw     $a1, 0x10($s6)
/* 0F9C */ beql   $a1, $zero, .L1034
/* 0FA0 */ lb     $t9, 0x38($s6)
/* 0FA4 */ lhu    $v0, 0x16($s6)
/* 0FA8 */ lw     $a0, 0x78($sp)
/* 0FAC */ andi   $t6, $v0, 0x4
/* 0FB0 */ beqz   $t6, .LFFC
/* 0FB4 */ andi   $t8, $v0, 0x800
/* 0FB8 */ andi   $t7, $v0, 0x800
/* 0FBC */ beqz   $t7, .LFCC
/* 0FC0 */ lw     $a0, 0x78($sp)
/* 0FC4 */ b      .LFD0
/* 0FC8 */ addiu  $v0, $zero, 0x80
.LFCC:
/* 0FCC */ addiu  $v0, $zero, 0xFF
.LFD0:
/* 0FD0 */ lh     $a2, 0xA($s6)
/* 0FD4 */ lw     $t9, GOT_texDrawRectWhole($gp)
/* 0FD8 */ lh     $a3, 0xC($s6)
/* 0FDC */ sw     $zero, 0x1C($sp)
/* 0FE0 */ sw     $v0, 0x18($sp)
/* 0FE4 */ sw     $zero, 0x14($sp)
/* 0FE8 */ sw     $zero, 0x10($sp)
/* 0FEC */ jalr   $t9
/* 0FF0 */ addiu  $a2, $a2, 0xB
/* 0FF4 */ b      .L1030
/* 0FF8 */ lw     $gp, 0x44($sp)
.LFFC:
/* 0FFC */ beqz   $t8, .L100C
/* 1000 */ addiu  $v0, $zero, 0xFF
/* 1004 */ b      .L100C
/* 1008 */ addiu  $v0, $zero, 0x80
.L100C:
/* 100C */ lw     $t9, GOT_texDrawRectWhole($gp)
/* 1010 */ lh     $a2, 0xA($s6)
/* 1014 */ lh     $a3, 0xC($s6)
/* 1018 */ sw     $zero, 0x1C($sp)
/* 101C */ sw     $v0, 0x18($sp)
/* 1020 */ sw     $zero, 0x14($sp)
/* 1024 */ jalr   $t9
/* 1028 */ sw     $zero, 0x10($sp)
/* 102C */ lw     $gp, 0x44($sp)
.L1030:
/* 1030 */ lb     $t9, 0x38($s6)
.L1034:
/* 1034 */ lw     $v1, 0x50($sp)
/* 1038 */ addiu  $t0, $t9, -0x1
/* 103C */ sb     $t0, 0x38($s6)
/* 1040 */ lb     $t1, 0x38($s6)
/* 1044 */ bgez   $t1, .L1050
/* 1048 */ nop
/* 104C */ sb     $zero, 0x38($s6)
.L1050:
/* 1050 */ lw     $t4, GOT_bss($gp)
/* 1054 */ lw     $t2, 0x74($sp)
/* 1058 */ addiu  $v1, $v1, 0x3C
/* 105C */ lb     $t4, %lo(bss_962)($t4)
/* 1060 */ addiu  $t3, $t2, 0x1
/* 1064 */ sw     $t3, 0x74($sp)
/* 1068 */ slt    $at, $t3, $t4
/* 106C */ bnel   $at, $zero, .LB38
/* 1070 */ lhu    $v0, 0x16($v1)
/* 1074 */ lw     $ra, 0x4C($sp)
.L1078:
/* 1078 */ lw     $s0, 0x24($sp)
/* 107C */ lw     $s1, 0x28($sp)
/* 1080 */ lw     $s2, 0x2C($sp)
/* 1084 */ lw     $s3, 0x30($sp)
/* 1088 */ lw     $s4, 0x34($sp)
/* 108C */ lw     $s5, 0x38($sp)
/* 1090 */ lw     $s6, 0x3C($sp)
/* 1094 */ lw     $s7, 0x40($sp)
/* 1098 */ lw     $fp, 0x48($sp)
/* 109C */ jr     $ra
/* 10A0 */ addiu  $sp, $sp, 0x78

# Number of the chosen item.
# export 4
glabel picmenuGetSelected
/* 10A4 */ lui    $gp, 0x0
/* 10A8 */ ori    $gp, $gp, 0x0
/* 10AC */ nop
/* 10B0 */ lw     $v0, GOT_bss($gp)
/* 10B4 */ lb     $v0, %lo(bss_961)($v0)
/* 10B8 */ jr     $ra
/* 10BC */ nop

# Sets the chosen item.
# export 5
glabel picmenuSetSelected
/* 10C0 */ lui    $gp, 0x0
/* 10C4 */ ori    $gp, $gp, 0x0
/* 10C8 */ nop
/* 10CC */ lw     $at, GOT_bss($gp)
/* 10D0 */ sb     $a0, %lo(bss_961)($at)
/* 10D4 */ jr     $ra
/* 10D8 */ nop

# Opacity of the whole list.
# export 11
glabel picmenuSetOpacity
/* 10DC */ lui    $gp, 0x0
/* 10E0 */ ori    $gp, $gp, 0x0
/* 10E4 */ nop
/* 10E8 */ sw     $a0, 0x0($sp)
/* 10EC */ andi   $t6, $a0, 0xFF
/* 10F0 */ or     $a0, $t6, $zero
/* 10F4 */ lw     $at, GOT_bss($gp)
/* 10F8 */ sh     $a0, %lo(bss_966)($at)
/* 10FC */ jr     $ra
/* 1100 */ nop

# number of the item that is shown at the place of an item: the choice left or right
# export 6
glabel picmenuGetChoice
/* 1104 */ lui    $gp, 0x0
/* 1108 */ ori    $gp, $gp, 0x0
/* 110C */ nop
/* 1110 */ lw     $t7, GOT_bss($gp)
/* 1114 */ sll    $t6, $a0, 4
/* 1118 */ subu   $t6, $t6, $a0
/* 111C */ sll    $t6, $t6, 2
/* 1120 */ addiu  $t7, $t7, %lo(bss_0)
/* 1124 */ addu   $t8, $t6, $t7
/* 1128 */ lb     $v0, 0x1E($t8)
/* 112C */ jr     $ra
/* 1130 */ nop

# sets this number
# export 7
glabel picmenuSetChoice
/* 1134 */ lui    $gp, 0x0
/* 1138 */ ori    $gp, $gp, 0x0
/* 113C */ nop
/* 1140 */ lw     $t7, GOT_bss($gp)
/* 1144 */ sll    $t6, $a0, 4
/* 1148 */ subu   $t6, $t6, $a0
/* 114C */ sll    $t6, $t6, 2
/* 1150 */ addiu  $t7, $t7, %lo(bss_0)
/* 1154 */ addu   $t8, $t6, $t7
/* 1158 */ sb     $a1, 0x1E($t8)
/* 115C */ jr     $ra
/* 1160 */ nop

# Takes over new texts and marks all items as changed.
# export 8
glabel picmenuSetTexts
/* 1164 */ lui    $gp, 0x0
/* 1168 */ ori    $gp, $gp, 0x0
/* 116C */ nop
/* 1170 */ lw     $v1, GOT_bss($gp)
/* 1174 */ or     $a1, $a0, $zero
/* 1178 */ lb     $v1, %lo(bss_962)($v1)
/* 117C */ blez   $v1, .L11B8
/* 1180 */ sll    $t6, $v1, 4
/* 1184 */ lw     $v0, GOT_bss($gp)
/* 1188 */ subu   $t6, $t6, $v1
/* 118C */ sll    $t6, $t6, 2
/* 1190 */ addu   $a2, $t6, $a0
/* 1194 */ addiu  $v1, $zero, 0x2
/* 1198 */ addiu  $v0, $v0, %lo(bss_0)
.L119C:
/* 119C */ lw     $t7, 0x0($a1)
/* 11A0 */ addiu  $a1, $a1, 0x3C
/* 11A4 */ sltu   $at, $a1, $a2
/* 11A8 */ addiu  $v0, $v0, 0x3C
/* 11AC */ sb     $v1, -0x4($v0)
/* 11B0 */ bnez   $at, .L119C
/* 11B4 */ sw     $t7, -0x3C($v0)
.L11B8:
/* 11B8 */ jr     $ra
/* 11BC */ nop

# opacity of the glowing chosen item, for other texts that pulse with it
# export 9
glabel picmenuGetPulse
/* 11C0 */ lui    $gp, 0x0
/* 11C4 */ ori    $gp, $gp, 0x0
/* 11C8 */ nop
/* 11CC */ lw     $v0, GOT_bss($gp)
/* 11D0 */ lbu    $v0, %lo(bss_965)($v0)
/* 11D4 */ jr     $ra
/* 11D8 */ nop

# Takes over new flags.
# export 10
glabel picmenuSetFlags
/* 11DC */ lui    $gp, 0x0
/* 11E0 */ ori    $gp, $gp, 0x0
/* 11E4 */ nop
/* 11E8 */ lw     $v1, GOT_bss($gp)
/* 11EC */ or     $a1, $a0, $zero
/* 11F0 */ lb     $v1, %lo(bss_962)($v1)
/* 11F4 */ blez   $v1, .L1228
/* 11F8 */ sll    $t6, $v1, 4
/* 11FC */ lw     $v0, GOT_bss($gp)
/* 1200 */ subu   $t6, $t6, $v1
/* 1204 */ sll    $t6, $t6, 2
/* 1208 */ addu   $a2, $t6, $a0
/* 120C */ addiu  $v0, $v0, %lo(bss_0)
.L1210:
/* 1210 */ lhu    $t7, 0x16($a1)
/* 1214 */ addiu  $a1, $a1, 0x3C
/* 1218 */ sltu   $at, $a1, $a2
/* 121C */ addiu  $v0, $v0, 0x3C
/* 1220 */ bnez   $at, .L1210
/* 1224 */ sh     $t7, -0x26($v0)
.L1228:
/* 1228 */ jr     $ra
/* 122C */ nop

# Marks all items as changed.
# export 12
glabel picmenuRedraw
/* 1230 */ lui    $gp, 0x0
/* 1234 */ ori    $gp, $gp, 0x0
/* 1238 */ nop
/* 123C */ lw     $v1, GOT_bss($gp)
/* 1240 */ lb     $v1, %lo(bss_962)($v1)
/* 1244 */ blez   $v1, .L1274
/* 1248 */ sll    $t7, $v1, 4
/* 124C */ lw     $t6, GOT_bss($gp)
/* 1250 */ subu   $t7, $t7, $v1
/* 1254 */ sll    $t7, $t7, 2
/* 1258 */ addiu  $v0, $t6, %lo(bss_0)
/* 125C */ addu   $a0, $t7, $v0
/* 1260 */ addiu  $v1, $zero, 0x4
.L1264:
/* 1264 */ addiu  $v0, $v0, 0x3C
/* 1268 */ sltu   $at, $v0, $a0
/* 126C */ bnez   $at, .L1264
/* 1270 */ sb     $v1, -0x4($v0)
.L1274:
/* 1274 */ jr     $ra
/* 1278 */ nop

# Adds the lines of the changed items to the part of the screen to draw again.
glabel picmenuGrowBounds
/* 127C */ lui    $gp, 0x0
/* 1280 */ ori    $gp, $gp, 0x0
/* 1284 */ nop
/* 1288 */ addiu  $sp, $sp, -0x38
/* 128C */ sw     $ra, 0x34($sp)
/* 1290 */ sw     $gp, 0x30($sp)
/* 1294 */ sw     $s5, 0x2C($sp)
/* 1298 */ sw     $s4, 0x28($sp)
/* 129C */ sw     $s3, 0x24($sp)
/* 12A0 */ sw     $s2, 0x20($sp)
/* 12A4 */ sw     $s1, 0x1C($sp)
/* 12A8 */ sw     $s0, 0x18($sp)
/* 12AC */ lw     $a1, GOT_bss($gp)
/* 12B0 */ addiu  $s2, $zero, 0x1E0
/* 12B4 */ or     $s3, $zero, $zero
/* 12B8 */ lb     $a1, %lo(bss_962)($a1)
/* 12BC */ or     $s1, $zero, $zero
/* 12C0 */ blez   $a1, .L13A0
/* 12C4 */ nop
/* 12C8 */ lw     $s0, GOT_bss($gp)
/* 12CC */ lw     $s5, GOT_data($gp)
/* 12D0 */ addiu  $s4, $zero, -0x1
/* 12D4 */ addiu  $s0, $s0, %lo(bss_0)
/* 12D8 */ addiu  $s5, $s5, %lo(data_C)
.L12DC:
/* 12DC */ lb     $t6, 0x38($s0)
/* 12E0 */ bnel   $t6, $zero, .L12FC
/* 12E4 */ lhu    $t9, 0x16($s0)
/* 12E8 */ lhu    $t7, 0x16($s0)
/* 12EC */ andi   $t8, $t7, 0x200
/* 12F0 */ beql   $t8, $zero, .L1394
/* 12F4 */ addiu  $s1, $s1, 0x1
/* 12F8 */ lhu    $t9, 0x16($s0)
.L12FC:
/* 12FC */ andi   $t0, $t9, 0x4
/* 1300 */ beql   $t0, $zero, .L1324
/* 1304 */ lw     $v0, 0x10($s0)
/* 1308 */ lb     $v1, 0x1F($s0)
/* 130C */ beq    $s4, $v1, .L1320
/* 1310 */ sll    $t1, $v1, 3
/* 1314 */ addu   $t2, $s5, $t1
/* 1318 */ b      .L1324
/* 131C */ lw     $v0, 0x0($t2)
.L1320:
/* 1320 */ lw     $v0, 0x10($s0)
.L1324:
/* 1324 */ beqz   $v0, .L1348
/* 1328 */ nop
/* 132C */ lbu    $t4, 0x1B($v0)
/* 1330 */ lbu    $t3, 0x1($v0)
/* 1334 */ lh     $v1, 0xC($s0)
/* 1338 */ andi   $t5, $t4, 0xF
/* 133C */ sll    $t6, $t5, 8
/* 1340 */ b      .L1370
/* 1344 */ or     $a0, $t3, $t6
.L1348:
/* 1348 */ lw     $t9, GOT_fontGetLineHeight($gp)
/* 134C */ lbu    $a0, 0x18($s0)
/* 1350 */ jalr   $t9
/* 1354 */ nop
/* 1358 */ lw     $gp, 0x30($sp)
/* 135C */ lh     $v1, 0x6($s0)
/* 1360 */ addiu  $a0, $v0, 0x2
/* 1364 */ lw     $a1, GOT_bss($gp)
/* 1368 */ addiu  $v1, $v1, -0x2
/* 136C */ lb     $a1, %lo(bss_962)($a1)
.L1370:
/* 1370 */ slt    $at, $v1, $s2
/* 1374 */ beqz   $at, .L1380
/* 1378 */ addu   $v0, $v1, $a0
/* 137C */ or     $s2, $v1, $zero
.L1380:
/* 1380 */ slt    $at, $s3, $v0
/* 1384 */ beql   $at, $zero, .L1394
/* 1388 */ addiu  $s1, $s1, 0x1
/* 138C */ or     $s3, $v0, $zero
/* 1390 */ addiu  $s1, $s1, 0x1
.L1394:
/* 1394 */ slt    $at, $s1, $a1
/* 1398 */ bnez   $at, .L12DC
/* 139C */ addiu  $s0, $s0, 0x3C
.L13A0:
/* 13A0 */ lw     $t9, GOT_menuGrowBounds($gp)
/* 13A4 */ or     $a0, $zero, $zero
/* 13A8 */ addiu  $a1, $zero, 0x280
/* 13AC */ or     $a2, $s2, $zero
/* 13B0 */ jalr   $t9
/* 13B4 */ or     $a3, $s3, $zero
/* 13B8 */ lw     $gp, 0x30($sp)
/* 13BC */ lw     $ra, 0x34($sp)
/* 13C0 */ lw     $s0, 0x18($sp)
/* 13C4 */ lw     $s1, 0x1C($sp)
/* 13C8 */ lw     $s2, 0x20($sp)
/* 13CC */ lw     $s3, 0x24($sp)
/* 13D0 */ lw     $s4, 0x28($sp)
/* 13D4 */ lw     $s5, 0x2C($sp)
/* 13D8 */ jr     $ra
/* 13DC */ addiu  $sp, $sp, 0x38

# Marks the chosen item, and all at the same height, as changed.
glabel picmenuMarkOverlaps
/* 13E0 */ lui    $gp, 0x0
/* 13E4 */ ori    $gp, $gp, 0x0
/* 13E8 */ nop
/* 13EC */ addiu  $sp, $sp, -0x40
/* 13F0 */ sw     $s7, 0x30($sp)
/* 13F4 */ sw     $s6, 0x2C($sp)
/* 13F8 */ lw     $s6, GOT_bss($gp)
/* 13FC */ lw     $s7, GOT_bss($gp)
/* 1400 */ sw     $fp, 0x38($sp)
/* 1404 */ addiu  $fp, $zero, 0x3C
/* 1408 */ sw     $ra, 0x3C($sp)
/* 140C */ sw     $gp, 0x34($sp)
/* 1410 */ sw     $s5, 0x28($sp)
/* 1414 */ sw     $s4, 0x24($sp)
/* 1418 */ sw     $s3, 0x20($sp)
/* 141C */ sw     $s2, 0x1C($sp)
/* 1420 */ sw     $s1, 0x18($sp)
/* 1424 */ sw     $s0, 0x14($sp)
/* 1428 */ addiu  $s6, $s6, %lo(bss_0)
/* 142C */ addiu  $s7, $s7, %lo(bss_961)
/* 1430 */ lb     $t6, 0x0($s7)
/* 1434 */ addiu  $t8, $zero, 0x4
/* 1438 */ multu  $t6, $fp
/* 143C */ mflo   $t7
/* 1440 */ addu   $v0, $s6, $t7
/* 1444 */ lhu    $t9, 0x16($v0)
/* 1448 */ sb     $t8, 0x38($v0)
/* 144C */ or     $s0, $v0, $zero
/* 1450 */ andi   $t0, $t9, 0x4
/* 1454 */ beqz   $t0, .L1484
/* 1458 */ nop
/* 145C */ lb     $v1, 0x1F($v0)
/* 1460 */ addiu  $at, $zero, -0x1
/* 1464 */ beq    $v1, $at, .L1484
/* 1468 */ nop
/* 146C */ lw     $s5, GOT_data($gp)
/* 1470 */ sll    $t1, $v1, 3
/* 1474 */ addiu  $s5, $s5, %lo(data_C)
/* 1478 */ addu   $t2, $s5, $t1
/* 147C */ b      .L1490
/* 1480 */ lw     $v0, 0x0($t2)
.L1484:
/* 1484 */ lw     $s5, GOT_data($gp)
/* 1488 */ lw     $v0, 0x10($s0)
/* 148C */ addiu  $s5, $s5, %lo(data_C)
.L1490:
/* 1490 */ beqz   $v0, .L14B4
/* 1494 */ nop
/* 1498 */ lbu    $t4, 0x1B($v0)
/* 149C */ lbu    $t3, 0x1($v0)
/* 14A0 */ lh     $s2, 0xC($s0)
/* 14A4 */ andi   $t5, $t4, 0xF
/* 14A8 */ sll    $t6, $t5, 8
/* 14AC */ b      .L14D4
/* 14B0 */ or     $a0, $t3, $t6
.L14B4:
/* 14B4 */ lw     $t9, GOT_fontGetLineHeight($gp)
/* 14B8 */ lbu    $a0, 0x18($s0)
/* 14BC */ jalr   $t9
/* 14C0 */ nop
/* 14C4 */ lh     $s2, 0x6($s0)
/* 14C8 */ lw     $gp, 0x34($sp)
/* 14CC */ addiu  $a0, $v0, 0x2
/* 14D0 */ addiu  $s2, $s2, -0x2
.L14D4:
/* 14D4 */ lw     $s4, GOT_bss($gp)
/* 14D8 */ addu   $s3, $s2, $a0
/* 14DC */ or     $s1, $zero, $zero
/* 14E0 */ addiu  $s4, $s4, %lo(bss_962)
/* 14E4 */ lb     $t7, 0x0($s4)
/* 14E8 */ blezl  $t7, .L15B4
/* 14EC */ lw     $ra, 0x3C($sp)
/* 14F0 */ lb     $t8, 0x0($s7)
.L14F4:
/* 14F4 */ beql   $s1, $t8, .L15A0
/* 14F8 */ lb     $t0, 0x0($s4)
/* 14FC */ multu  $s1, $fp
/* 1500 */ mflo   $t9
/* 1504 */ addu   $s0, $s6, $t9
/* 1508 */ lhu    $t0, 0x16($s0)
/* 150C */ andi   $t1, $t0, 0x4
/* 1510 */ beql   $t1, $zero, .L1538
/* 1514 */ lw     $v0, 0x10($s0)
/* 1518 */ lb     $v1, 0x1F($s0)
/* 151C */ addiu  $at, $zero, -0x1
/* 1520 */ beq    $v1, $at, .L1534
/* 1524 */ sll    $t2, $v1, 3
/* 1528 */ addu   $t4, $s5, $t2
/* 152C */ b      .L1538
/* 1530 */ lw     $v0, 0x0($t4)
.L1534:
/* 1534 */ lw     $v0, 0x10($s0)
.L1538:
/* 1538 */ beqz   $v0, .L155C
/* 153C */ nop
/* 1540 */ lbu    $t3, 0x1B($v0)
/* 1544 */ lbu    $t5, 0x1($v0)
/* 1548 */ lh     $v1, 0xC($s0)
/* 154C */ andi   $t6, $t3, 0xF
/* 1550 */ sll    $t7, $t6, 8
/* 1554 */ b      .L157C
/* 1558 */ or     $a0, $t5, $t7
.L155C:
/* 155C */ lw     $t9, GOT_fontGetLineHeight($gp)
/* 1560 */ lbu    $a0, 0x18($s0)
/* 1564 */ jalr   $t9
/* 1568 */ nop
/* 156C */ lh     $v1, 0x6($s0)
/* 1570 */ lw     $gp, 0x34($sp)
/* 1574 */ addiu  $a0, $v0, 0x2
/* 1578 */ addiu  $v1, $v1, -0x2
.L157C:
/* 157C */ slt    $at, $v1, $s3
/* 1580 */ beqz   $at, .L159C
/* 1584 */ addu   $t8, $v1, $a0
/* 1588 */ slt    $at, $s2, $t8
/* 158C */ beql   $at, $zero, .L15A0
/* 1590 */ lb     $t0, 0x0($s4)
/* 1594 */ addiu  $t9, $zero, 0x4
/* 1598 */ sb     $t9, 0x38($s0)
.L159C:
/* 159C */ lb     $t0, 0x0($s4)
.L15A0:
/* 15A0 */ addiu  $s1, $s1, 0x1
/* 15A4 */ slt    $at, $s1, $t0
/* 15A8 */ bnel   $at, $zero, .L14F4
/* 15AC */ lb     $t8, 0x0($s7)
/* 15B0 */ lw     $ra, 0x3C($sp)
.L15B4:
/* 15B4 */ lw     $s0, 0x14($sp)
/* 15B8 */ lw     $s1, 0x18($sp)
/* 15BC */ lw     $s2, 0x1C($sp)
/* 15C0 */ lw     $s3, 0x20($sp)
/* 15C4 */ lw     $s4, 0x24($sp)
/* 15C8 */ lw     $s5, 0x28($sp)
/* 15CC */ lw     $s6, 0x2C($sp)
/* 15D0 */ lw     $s7, 0x30($sp)
/* 15D4 */ lw     $fp, 0x38($sp)
/* 15D8 */ jr     $ra
/* 15DC */ addiu  $sp, $sp, 0x40

# Width of a text and its edges as a multiple of 20.
glabel picmenuGetPanelWidth
/* 15E0 */ lui    $gp, 0x0
/* 15E4 */ ori    $gp, $gp, 0x0
/* 15E8 */ nop
/* 15EC */ addiu  $sp, $sp, -0x20
/* 15F0 */ or     $a3, $a1, $zero
/* 15F4 */ or     $a1, $a0, $zero
/* 15F8 */ sw     $ra, 0x1C($sp)
/* 15FC */ sw     $gp, 0x18($sp)
/* 1600 */ sw     $a0, 0x20($sp)
/* 1604 */ lw     $t9, GOT_fontGetTextWidth($gp)
/* 1608 */ addiu  $a0, $zero, 0x1
/* 160C */ or     $a2, $zero, $zero
/* 1610 */ jalr   $t9
/* 1614 */ nop
/* 1618 */ addiu  $v1, $v0, 0x28
/* 161C */ andi   $a1, $v1, 0xFFFF
/* 1620 */ addiu  $at, $zero, 0x14
/* 1624 */ div    $zero, $a1, $at
/* 1628 */ mfhi   $a2
/* 162C */ andi   $t6, $a2, 0xFFFF
/* 1630 */ andi   $a0, $v1, 0xFFFF
/* 1634 */ beqz   $t6, .L164C
/* 1638 */ lw     $gp, 0x18($sp)
/* 163C */ subu   $a0, $a1, $t6
/* 1640 */ addiu  $a0, $a0, 0x14
/* 1644 */ andi   $t7, $a0, 0xFFFF
/* 1648 */ or     $a0, $t7, $zero
.L164C:
/* 164C */ or     $v0, $a0, $zero
/* 1650 */ lw     $ra, 0x1C($sp)
/* 1654 */ addiu  $sp, $sp, 0x20
/* 1658 */ jr     $ra
/* 165C */ nop

# Chooses the pieces of a panel by chance until its width is filled.
glabel picmenuMakePanel
/* 1660 */ lui    $gp, 0x0
/* 1664 */ ori    $gp, $gp, 0x0
/* 1668 */ nop
/* 166C */ addiu  $sp, $sp, -0x38
/* 1670 */ sw     $s5, 0x2C($sp)
/* 1674 */ or     $s5, $a0, $zero
/* 1678 */ sw     $ra, 0x34($sp)
/* 167C */ sw     $gp, 0x30($sp)
/* 1680 */ sw     $s4, 0x28($sp)
/* 1684 */ sw     $s3, 0x24($sp)
/* 1688 */ sw     $s2, 0x20($sp)
/* 168C */ sw     $s1, 0x1C($sp)
/* 1690 */ sw     $s0, 0x18($sp)
/* 1694 */ lhu    $s1, 0x14($s5)
/* 1698 */ or     $s2, $zero, $zero
/* 169C */ or     $s0, $s5, $zero
/* 16A0 */ addiu  $v0, $zero, -0x1
.L16A4:
/* 16A4 */ addiu  $s2, $s2, 0x1
/* 16A8 */ slti   $at, $s2, 0x19
/* 16AC */ sb     $v0, 0x1F($s0)
/* 16B0 */ bnez   $at, .L16A4
/* 16B4 */ addiu  $s0, $s0, 0x1
/* 16B8 */ lw     $s4, GOT_data($gp)
/* 16BC */ sb     $zero, 0x1F($s5)
/* 16C0 */ addiu  $s2, $zero, 0x1
/* 16C4 */ addiu  $s4, $s4, %lo(data_C)
/* 16C8 */ lbu    $t6, 0x6($s4)
/* 16CC */ lbu    $t8, 0xE($s4)
/* 16D0 */ addiu  $s0, $s5, 0x1
/* 16D4 */ subu   $t7, $s1, $t6
/* 16D8 */ subu   $s1, $t7, $t8
/* 16DC */ beqz   $s1, .L1764
/* 16E0 */ addiu  $s3, $zero, 0x5
/* 16E4 */ slti   $at, $s1, 0x50
.L16E8:
/* 16E8 */ bnel   $at, $zero, .L1714
/* 16EC */ slti   $at, $s1, 0x28
/* 16F0 */ lw     $t9, GOT_mathRnd($gp)
/* 16F4 */ addiu  $a0, $zero, 0x2
/* 16F8 */ or     $a1, $s3, $zero
/* 16FC */ jalr   $t9
/* 1700 */ nop
/* 1704 */ lw     $gp, 0x30($sp)
/* 1708 */ b      .L1740
/* 170C */ sb     $v0, 0x1F($s0)
/* 1710 */ slti   $at, $s1, 0x28
.L1714:
/* 1714 */ bnel   $at, $zero, .L1740
/* 1718 */ sb     $s3, 0x1F($s0)
/* 171C */ lw     $t9, GOT_mathRnd($gp)
/* 1720 */ addiu  $a0, $zero, 0x4
/* 1724 */ or     $a1, $s3, $zero
/* 1728 */ jalr   $t9
/* 172C */ nop
/* 1730 */ lw     $gp, 0x30($sp)
/* 1734 */ b      .L1740
/* 1738 */ sb     $v0, 0x1F($s0)
/* 173C */ sb     $s3, 0x1F($s0)
.L1740:
/* 1740 */ lb     $t9, 0x1F($s0)
/* 1744 */ addiu  $s2, $s2, 0x1
/* 1748 */ addiu  $s0, $s0, 0x1
/* 174C */ sll    $t0, $t9, 3
/* 1750 */ addu   $t1, $s4, $t0
/* 1754 */ lbu    $t2, 0x6($t1)
/* 1758 */ subu   $s1, $s1, $t2
/* 175C */ bnel   $s1, $zero, .L16E8
/* 1760 */ slti   $at, $s1, 0x50
.L1764:
/* 1764 */ addiu  $t3, $zero, 0x1
/* 1768 */ addu   $t4, $s5, $s2
/* 176C */ sb     $t3, 0x1F($t4)
/* 1770 */ lw     $ra, 0x34($sp)
/* 1774 */ lw     $s0, 0x18($sp)
/* 1778 */ lw     $s1, 0x1C($sp)
/* 177C */ lw     $s2, 0x20($sp)
/* 1780 */ lw     $s3, 0x24($sp)
/* 1784 */ lw     $s4, 0x28($sp)
/* 1788 */ lw     $s5, 0x2C($sp)
/* 178C */ jr     $ra
/* 1790 */ addiu  $sp, $sp, 0x38
/* 1794 */ nop
/* 1798 */ nop
/* 179C */ nop

dll_rodata
ro_0:
    .asciz "PICMENU: maxitems exceeded\n"
    .balign 4
    .asciz "UPLINK overflow=%d\n"
    .balign 4
    .asciz "DOWNLINK overflow=%d\n"
    .balign 4
    .asciz "LEFTLINK overflow=%d\n"
    .balign 4
    .asciz "RIGHTLINK overflow=%d\n"
    .balign 4
    .asciz "PICMENU: tex overflow\n"
    .balign 4

dll_data
data_0:
    .word 0x000005D5
    .word 0x000005D3
    .word 0x000005D4
data_C:
    .word 0x00000000
    .word 0x03142800
    .word 0x00000000
    .word 0x03152800
    .word 0x00000000
    .word 0x03175000
    .word 0x00000000
    .word 0x03195000
    .word 0x00000000
    .word 0x03182800
    .word 0x00000000
    .word 0x031A1400
data_3C:
    .word 0x00000000

dll_bss
bss_0: .space 0x960
bss_960: .space 0x1
bss_961: .space 0x1
bss_962: .space 0x1
bss_963: .space 0x1
bss_964: .space 0x1
bss_965: .space 0x1
bss_966: .space 0x2
bss_968: .space 0x4
bss_96C: .space 0x2
bss_96E: .space 0x2
bss_970: .space 0x2
bss_972: .space 0x2
bss_974: .space 0x2
bss_976: .space 0xA
