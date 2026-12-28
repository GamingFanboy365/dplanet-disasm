# DLL 61 (id 0x3D): menu_logo (menu 3: fades the Rareware logo with the word RAREWARE, then a glow (textures 0x2D4-0x2D7); then menu 5)
# text 0x690, rodata 0x10, data 0x10, bss 0x20
.include "dll.inc"

dll_header 3, 1, 1
dll_ctor   menu_logo_ctor
dll_dtor   menu_logo_dtor
dll_export menuLogoUpdate  # 0
dll_export menuLogoEmptyExport1  # 1
dll_export menuLogoDraw  # 2
dll_header_end

dll_got
got_import rcpSetFillColour, 0x10
got_import menuSetFieldC888, 0x14
got_import texLoad, 0x18
got_import texFreeTexture, 0x1C
got_import D_8008C950, 0x20
got_import bitTableSet, 0x24
got_import menuRequest, 0x28
got_import gDLL_screenfade, 0x2C
got_import D_8008C958, 0x30
got_import rcpClearBuffers, 0x34
got_import gDLL_wavepic, 0x38
got_import texDrawRectWhole, 0x3C
dll_gp_relocs
    .word menu_logo_ctor
    .word menu_logo_dtor
    .word menuLogoUpdate
    .word menuLogoDraw
dll_data_relocs
dll_got_end

dll_text

glabel menu_logo_ctor
/* 0000 */ lui    $gp, 0x0
/* 0004 */ ori    $gp, $gp, 0x0
/* 0008 */ nop
/* 000C */ addiu  $sp, $sp, -0x28
/* 0010 */ sw     $ra, 0x1C($sp)
/* 0014 */ sw     $gp, 0x18($sp)
/* 0018 */ sw     $a0, 0x28($sp)
/* 001C */ lw     $t6, GOT_data($gp)
/* 0020 */ lw     $t9, GOT_rcpSetFillColour($gp)
/* 0024 */ or     $a0, $zero, $zero
/* 0028 */ lw     $t6, %lo(data_8)($t6)
/* 002C */ or     $a1, $zero, $zero
/* 0030 */ or     $a2, $zero, $zero
/* 0034 */ jalr   $t9
/* 0038 */ sw     $t6, 0x24($sp)
/* 003C */ lw     $gp, 0x18($sp)
/* 0040 */ or     $a0, $zero, $zero
/* 0044 */ lw     $t9, GOT_menuSetFieldC888($gp)
/* 0048 */ jalr   $t9
/* 004C */ nop
/* 0050 */ lw     $gp, 0x18($sp)
/* 0054 */ addiu  $a0, $zero, 0x2D6
/* 0058 */ lw     $at, GOT_data($gp)
/* 005C */ lw     $t9, GOT_texLoad($gp)
/* 0060 */ sw     $zero, %lo(data_0)($at)
/* 0064 */ lw     $at, GOT_data($gp)
/* 0068 */ sb     $zero, %lo(data_4)($at)
/* 006C */ lw     $at, GOT_bss($gp)
/* 0070 */ sb     $zero, %lo(bss_0)($at)
/* 0074 */ lw     $at, GOT_bss($gp)
/* 0078 */ sb     $zero, %lo(bss_1)($at)
/* 007C */ lw     $at, GOT_bss($gp)
/* 0080 */ jalr   $t9
/* 0084 */ sb     $zero, %lo(bss_2)($at)
/* 0088 */ lw     $gp, 0x18($sp)
/* 008C */ addiu  $a0, $zero, 0x2D7
/* 0090 */ lw     $t9, GOT_texLoad($gp)
/* 0094 */ lw     $at, GOT_bss($gp)
/* 0098 */ jalr   $t9
/* 009C */ sw     $v0, %lo(bss_C)($at)
/* 00A0 */ lw     $gp, 0x18($sp)
/* 00A4 */ addiu  $a0, $zero, 0x2D4
/* 00A8 */ lw     $t9, GOT_texLoad($gp)
/* 00AC */ lw     $at, GOT_bss($gp)
/* 00B0 */ jalr   $t9
/* 00B4 */ sw     $v0, %lo(bss_10)($at)
/* 00B8 */ lw     $gp, 0x18($sp)
/* 00BC */ addiu  $a0, $zero, 0x2D5
/* 00C0 */ lw     $t9, GOT_texLoad($gp)
/* 00C4 */ lw     $at, GOT_bss($gp)
/* 00C8 */ jalr   $t9
/* 00CC */ sw     $v0, %lo(bss_14)($at)
/* 00D0 */ lw     $gp, 0x18($sp)
/* 00D4 */ lw     $ra, 0x1C($sp)
/* 00D8 */ lw     $at, GOT_bss($gp)
/* 00DC */ sw     $v0, %lo(bss_18)($at)
/* 00E0 */ jr     $ra
/* 00E4 */ addiu  $sp, $sp, 0x28

glabel menu_logo_dtor
/* 00E8 */ lui    $gp, 0x0
/* 00EC */ ori    $gp, $gp, 0x0
/* 00F0 */ nop
/* 00F4 */ addiu  $sp, $sp, -0x20
/* 00F8 */ sw     $ra, 0x1C($sp)
/* 00FC */ sw     $gp, 0x18($sp)
/* 0100 */ sw     $a0, 0x20($sp)
/* 0104 */ lw     $t9, GOT_texFreeTexture($gp)
/* 0108 */ lw     $a0, GOT_bss($gp)
/* 010C */ jalr   $t9
/* 0110 */ lw     $a0, %lo(bss_C)($a0)
/* 0114 */ lw     $gp, 0x18($sp)
/* 0118 */ lw     $t9, GOT_texFreeTexture($gp)
/* 011C */ lw     $a0, GOT_bss($gp)
/* 0120 */ jalr   $t9
/* 0124 */ lw     $a0, %lo(bss_10)($a0)
/* 0128 */ lw     $gp, 0x18($sp)
/* 012C */ lw     $t9, GOT_texFreeTexture($gp)
/* 0130 */ lw     $a0, GOT_bss($gp)
/* 0134 */ jalr   $t9
/* 0138 */ lw     $a0, %lo(bss_14)($a0)
/* 013C */ lw     $gp, 0x18($sp)
/* 0140 */ lw     $t9, GOT_texFreeTexture($gp)
/* 0144 */ lw     $a0, GOT_bss($gp)
/* 0148 */ jalr   $t9
/* 014C */ lw     $a0, %lo(bss_18)($a0)
/* 0150 */ lw     $gp, 0x18($sp)
/* 0154 */ lw     $ra, 0x1C($sp)
/* 0158 */ addiu  $sp, $sp, 0x20
/* 015C */ jr     $ra
/* 0160 */ nop

# Per frame: waits 621 frames, then goes to menu 5.
# export 0
glabel menuLogoUpdate
/* 0164 */ lui    $gp, 0x0
/* 0168 */ ori    $gp, $gp, 0x0
/* 016C */ nop
/* 0170 */ addiu  $sp, $sp, -0x20
/* 0174 */ sw     $ra, 0x1C($sp)
/* 0178 */ sw     $gp, 0x18($sp)
/* 017C */ lw     $a0, GOT_D_8008C950($gp)
/* 0180 */ lbu    $a0, 0x0($a0)
/* 0184 */ slti   $at, $a0, 0x4
/* 0188 */ bnez   $at, .L194
/* 018C */ or     $v0, $a0, $zero
/* 0190 */ addiu  $v0, $zero, 0x3
.L194:
/* 0194 */ lw     $v1, GOT_bss($gp)
/* 0198 */ lb     $v1, %lo(bss_1)($v1)
/* 019C */ blez   $v1, .L1B0
/* 01A0 */ nop
/* 01A4 */ lw     $at, GOT_bss($gp)
/* 01A8 */ subu   $t6, $v1, $v0
/* 01AC */ sb     $t6, %lo(bss_1)($at)
.L1B0:
/* 01B0 */ lw     $t7, GOT_bss($gp)
/* 01B4 */ lb     $t7, %lo(bss_2)($t7)
/* 01B8 */ beqz   $t7, .L1F4
/* 01BC */ nop
/* 01C0 */ lw     $t9, GOT_bitTableSet($gp)
/* 01C4 */ addiu  $a0, $zero, 0x44F
/* 01C8 */ or     $a1, $zero, $zero
/* 01CC */ jalr   $t9
/* 01D0 */ nop
/* 01D4 */ lw     $gp, 0x18($sp)
/* 01D8 */ addiu  $a0, $zero, 0x5
/* 01DC */ lw     $t9, GOT_menuRequest($gp)
/* 01E0 */ jalr   $t9
/* 01E4 */ nop
/* 01E8 */ lw     $gp, 0x18($sp)
/* 01EC */ lw     $a0, GOT_D_8008C950($gp)
/* 01F0 */ lbu    $a0, 0x0($a0)
.L1F4:
/* 01F4 */ lw     $v0, GOT_data($gp)
/* 01F8 */ addiu  $v0, $v0, %lo(data_0)
/* 01FC */ lw     $t8, 0x0($v0)
/* 0200 */ addu   $t9, $t8, $a0
/* 0204 */ slti   $at, $t9, 0x26D
/* 0208 */ bnez   $at, .L21C
/* 020C */ sw     $t9, 0x0($v0)
/* 0210 */ lw     $at, GOT_bss($gp)
/* 0214 */ addiu  $t1, $zero, 0x1
/* 0218 */ sb     $t1, %lo(bss_0)($at)
.L21C:
/* 021C */ lw     $t2, GOT_bss($gp)
/* 0220 */ lb     $t2, %lo(bss_0)($t2)
/* 0224 */ beqz   $t2, .L268
/* 0228 */ nop
/* 022C */ lw     $t3, GOT_gDLL_screenfade($gp)
/* 0230 */ addiu  $a0, $zero, 0x1E
/* 0234 */ addiu  $a1, $zero, 0x1
/* 0238 */ lw     $t3, 0x0($t3)
/* 023C */ lw     $t4, 0x0($t3)
/* 0240 */ lw     $t9, 0x8($t4)  # gDLL_screenfade[1]
/* 0244 */ jalr   $t9
/* 0248 */ nop
/* 024C */ lw     $gp, 0x18($sp)
/* 0250 */ addiu  $t5, $zero, 0x2D
/* 0254 */ addiu  $t6, $zero, 0x1
/* 0258 */ lw     $at, GOT_bss($gp)
/* 025C */ sb     $t5, %lo(bss_1)($at)
/* 0260 */ lw     $at, GOT_bss($gp)
/* 0264 */ sb     $t6, %lo(bss_2)($at)
.L268:
/* 0268 */ lw     $v0, GOT_data($gp)
/* 026C */ lb     $v0, %lo(data_4)($v0)
/* 0270 */ blezl  $v0, .L298
/* 0274 */ slti   $at, $v0, 0x3
/* 0278 */ lw     $v1, GOT_bss($gp)
/* 027C */ lw     $at, GOT_D_8008C958($gp)
/* 0280 */ addiu  $v1, $v1, %lo(bss_4)
/* 0284 */ lwc1   $f4, 0x0($v1)
/* 0288 */ lwc1   $f6, 0x0($at)
/* 028C */ sub.s  $f8, $f4, $f6
/* 0290 */ swc1   $f8, 0x0($v1)
/* 0294 */ slti   $at, $v0, 0x3
.L298:
/* 0298 */ bnel   $at, $zero, .L2C0
/* 029C */ or     $v0, $zero, $zero
/* 02A0 */ lw     $v0, GOT_bss($gp)
/* 02A4 */ lw     $at, GOT_D_8008C958($gp)
/* 02A8 */ addiu  $v0, $v0, %lo(bss_8)
/* 02AC */ lwc1   $f10, 0x0($v0)
/* 02B0 */ lwc1   $f16, 0x0($at)
/* 02B4 */ sub.s  $f18, $f10, $f16
/* 02B8 */ swc1   $f18, 0x0($v0)
/* 02BC */ or     $v0, $zero, $zero
.L2C0:
/* 02C0 */ lw     $ra, 0x1C($sp)
/* 02C4 */ addiu  $sp, $sp, 0x20
/* 02C8 */ jr     $ra
/* 02CC */ nop

# does nothing
# export 1
glabel menuLogoEmptyExport1
/* 02D0 */ jr     $ra
/* 02D4 */ nop

# Draws the moving pictures of this screen.
# export 2
glabel menuLogoDraw
/* 02D8 */ lui    $gp, 0x0
/* 02DC */ ori    $gp, $gp, 0x0
/* 02E0 */ nop
/* 02E4 */ addiu  $sp, $sp, -0x40
/* 02E8 */ sw     $ra, 0x2C($sp)
/* 02EC */ sw     $gp, 0x28($sp)
/* 02F0 */ sw     $a0, 0x40($sp)
/* 02F4 */ sw     $a1, 0x44($sp)
/* 02F8 */ sw     $a2, 0x48($sp)
/* 02FC */ lw     $t6, GOT_bss($gp)
/* 0300 */ lb     $t6, %lo(bss_2)($t6)
/* 0304 */ beqz   $t6, .L320
/* 0308 */ nop
/* 030C */ lw     $t7, GOT_bss($gp)
/* 0310 */ lb     $t7, %lo(bss_1)($t7)
/* 0314 */ slti   $at, $t7, 0xB
/* 0318 */ bnel   $at, $zero, .L684
/* 031C */ lw     $ra, 0x2C($sp)
.L320:
/* 0320 */ lw     $t9, GOT_rcpClearBuffers($gp)
/* 0324 */ lw     $a0, 0x40($sp)
/* 0328 */ lw     $a1, 0x44($sp)
/* 032C */ jalr   $t9
/* 0330 */ addiu  $a2, $zero, 0x1
/* 0334 */ lw     $gp, 0x28($sp)
/* 0338 */ lw     $a0, 0x40($sp)
/* 033C */ lw     $a1, 0x44($sp)
/* 0340 */ lw     $t8, GOT_gDLL_wavepic($gp)
/* 0344 */ lw     $t8, 0x0($t8)
/* 0348 */ lw     $t9, 0x0($t8)
/* 034C */ lw     $t9, 0xC($t9)  # gDLL_wavepic[2]
/* 0350 */ jalr   $t9
/* 0354 */ nop
/* 0358 */ lw     $gp, 0x28($sp)
/* 035C */ lw     $v1, GOT_data($gp)
/* 0360 */ lw     $v1, %lo(data_0)($v1)
/* 0364 */ slti   $at, $v1, 0x29
/* 0368 */ bnez   $at, .L39C
/* 036C */ nop
/* 0370 */ lw     $a0, GOT_data($gp)
/* 0374 */ lui    $at, 0x43FA
/* 0378 */ addiu  $a0, $a0, %lo(data_4)
/* 037C */ lb     $t0, 0x0($a0)
/* 0380 */ bnez   $t0, .L39C
/* 0384 */ nop
/* 0388 */ mtc1   $at, $f4
/* 038C */ lw     $at, GOT_bss($gp)
/* 0390 */ addiu  $t1, $zero, 0x1
/* 0394 */ sb     $t1, 0x0($a0)
/* 0398 */ swc1   $f4, %lo(bss_4)($at)
.L39C:
/* 039C */ lw     $a0, GOT_data($gp)
/* 03A0 */ slti   $at, $v1, 0x33
/* 03A4 */ addiu  $a0, $a0, %lo(data_4)
/* 03A8 */ bnez   $at, .L3C4
/* 03AC */ lb     $v0, 0x0($a0)
/* 03B0 */ addiu  $at, $zero, 0x1
/* 03B4 */ bne    $v0, $at, .L3C4
/* 03B8 */ addiu  $t2, $zero, 0x2
/* 03BC */ sb     $t2, 0x0($a0)
/* 03C0 */ lb     $v0, 0x0($a0)
.L3C4:
/* 03C4 */ slti   $at, $v1, 0x11E
/* 03C8 */ bnez   $at, .L3F0
/* 03CC */ addiu  $at, $zero, 0x2
/* 03D0 */ bne    $v0, $at, .L3F0
/* 03D4 */ lui    $at, 0x4311
/* 03D8 */ mtc1   $at, $f6
/* 03DC */ lw     $at, GOT_bss($gp)
/* 03E0 */ addiu  $t3, $zero, 0x3
/* 03E4 */ sb     $t3, 0x0($a0)
/* 03E8 */ swc1   $f6, %lo(bss_8)($at)
/* 03EC */ lb     $v0, 0x0($a0)
.L3F0:
/* 03F0 */ slti   $at, $v0, 0x3
/* 03F4 */ bnez   $at, .L504
/* 03F8 */ lui    $at, 0x4290
/* 03FC */ mtc1   $at, $f12
/* 0400 */ lw     $at, GOT_bss($gp)
/* 0404 */ lwc1   $f2, %lo(bss_8)($at)
/* 0408 */ c.le.s $f2, $f12
/* 040C */ nop
/* 0410 */ bc1fl  .L434
/* 0414 */ sub.s  $f16, $f2, $f12
/* 0418 */ sub.s  $f8, $f12, $f2
/* 041C */ lui    $at, 0x3F80
/* 0420 */ mtc1   $at, $f14
/* 0424 */ div.s  $f10, $f8, $f12
/* 0428 */ b      .L444
/* 042C */ sub.s  $f0, $f14, $f10
/* 0430 */ sub.s  $f16, $f2, $f12
.L434:
/* 0434 */ lui    $at, 0x3F80
/* 0438 */ mtc1   $at, $f14
/* 043C */ div.s  $f18, $f16, $f12
/* 0440 */ sub.s  $f0, $f14, $f18
.L444:
/* 0444 */ mtc1   $zero, $f2
/* 0448 */ lui    $at, 0x437F
/* 044C */ mtc1   $at, $f4
/* 0450 */ c.lt.s $f0, $f2
/* 0454 */ nop
/* 0458 */ bc1fl  .L46C
/* 045C */ c.lt.s $f14, $f0
/* 0460 */ b      .L47C
/* 0464 */ mov.s  $f0, $f2
/* 0468 */ c.lt.s $f14, $f0
.L46C:
/* 046C */ nop
/* 0470 */ bc1f   .L47C
/* 0474 */ nop
/* 0478 */ mov.s  $f0, $f14
.L47C:
/* 047C */ mul.s  $f6, $f4, $f0
/* 0480 */ lw     $t9, GOT_texDrawRectWhole($gp)
/* 0484 */ lw     $a1, GOT_bss($gp)
/* 0488 */ lw     $a0, 0x40($sp)
/* 048C */ addiu  $a2, $zero, 0xA5
/* 0490 */ addiu  $a3, $zero, 0x94
/* 0494 */ sw     $zero, 0x10($sp)
/* 0498 */ trunc.w.s $f8, $f6
/* 049C */ sw     $zero, 0x14($sp)
/* 04A0 */ sw     $zero, 0x1C($sp)
/* 04A4 */ lw     $a1, %lo(bss_10)($a1)
/* 04A8 */ mfc1   $v0, $f8
/* 04AC */ nop
/* 04B0 */ sll    $t5, $v0, 16
/* 04B4 */ sra    $v0, $t5, 16
/* 04B8 */ sw     $v0, 0x18($sp)
/* 04BC */ jalr   $t9
/* 04C0 */ sw     $v0, 0x34($sp)
/* 04C4 */ lw     $gp, 0x28($sp)
/* 04C8 */ lw     $v0, 0x34($sp)
/* 04CC */ lw     $a0, 0x40($sp)
/* 04D0 */ lw     $t9, GOT_texDrawRectWhole($gp)
/* 04D4 */ lw     $a1, GOT_bss($gp)
/* 04D8 */ addiu  $a2, $zero, 0x66
/* 04DC */ addiu  $a3, $zero, 0xFA
/* 04E0 */ sw     $zero, 0x10($sp)
/* 04E4 */ sw     $zero, 0x14($sp)
/* 04E8 */ sw     $zero, 0x1C($sp)
/* 04EC */ sw     $v0, 0x18($sp)
/* 04F0 */ jalr   $t9
/* 04F4 */ lw     $a1, %lo(bss_18)($a1)
/* 04F8 */ lw     $gp, 0x28($sp)
/* 04FC */ lw     $v0, GOT_data($gp)
/* 0500 */ lb     $v0, %lo(data_4)($v0)
.L504:
/* 0504 */ lui    $at, 0x3F80
/* 0508 */ mtc1   $at, $f14
/* 050C */ blez   $v0, .L680
/* 0510 */ lui    $at, 0x42FA
/* 0514 */ mtc1   $at, $f12
/* 0518 */ lw     $at, GOT_bss($gp)
/* 051C */ mtc1   $zero, $f8
/* 0520 */ lwc1   $f2, %lo(bss_4)($at)
/* 0524 */ c.le.s $f2, $f12
/* 0528 */ nop
/* 052C */ bc1f   .L544
/* 0530 */ nop
/* 0534 */ sub.s  $f10, $f12, $f2
/* 0538 */ div.s  $f16, $f10, $f12
/* 053C */ b      .L558
/* 0540 */ sub.s  $f0, $f14, $f16
.L544:
/* 0544 */ lw     $at, GOT_ro($gp)
/* 0548 */ lwc1   $f18, %lo(ro_0)($at)
/* 054C */ sub.s  $f4, $f2, $f18
/* 0550 */ div.s  $f6, $f4, $f12
/* 0554 */ sub.s  $f0, $f14, $f6
.L558:
/* 0558 */ c.lt.s $f0, $f8
/* 055C */ lui    $at, 0x437F
/* 0560 */ mtc1   $at, $f10
/* 0564 */ lui    $at, 0x4F00
/* 0568 */ bc1fl  .L580
/* 056C */ c.lt.s $f14, $f0
/* 0570 */ mtc1   $zero, $f0
/* 0574 */ b      .L590
/* 0578 */ nop
/* 057C */ c.lt.s $f14, $f0
.L580:
/* 0580 */ nop
/* 0584 */ bc1f   .L590
/* 0588 */ nop
/* 058C */ mov.s  $f0, $f14
.L590:
/* 0590 */ mul.s  $f16, $f10, $f0
/* 0594 */ addiu  $v0, $zero, 0x1
/* 0598 */ lw     $a1, GOT_bss($gp)
/* 059C */ lw     $a0, 0x40($sp)
/* 05A0 */ addiu  $a2, $zero, 0xA5
/* 05A4 */ addiu  $a3, $zero, 0x94
/* 05A8 */ sw     $zero, 0x10($sp)
/* 05AC */ cfc1   $t7, $31
/* 05B0 */ ctc1   $v0, $31
/* 05B4 */ sw     $zero, 0x14($sp)
/* 05B8 */ lw     $a1, %lo(bss_C)($a1)
/* 05BC */ cvt.w.s $f18, $f16
/* 05C0 */ cfc1   $v0, $31
/* 05C4 */ nop
/* 05C8 */ andi   $v0, $v0, 0x78
/* 05CC */ beql   $v0, $zero, .L61C
/* 05D0 */ mfc1   $v0, $f18
/* 05D4 */ mtc1   $at, $f18
/* 05D8 */ addiu  $v0, $zero, 0x1
/* 05DC */ sub.s  $f18, $f16, $f18
/* 05E0 */ ctc1   $v0, $31
/* 05E4 */ nop
/* 05E8 */ cvt.w.s $f18, $f18
/* 05EC */ cfc1   $v0, $31
/* 05F0 */ nop
/* 05F4 */ andi   $v0, $v0, 0x78
/* 05F8 */ bnez   $v0, .L610
/* 05FC */ nop
/* 0600 */ mfc1   $v0, $f18
/* 0604 */ lui    $at, 0x8000
/* 0608 */ b      .L628
/* 060C */ or     $v0, $v0, $at
.L610:
/* 0610 */ b      .L628
/* 0614 */ addiu  $v0, $zero, -0x1
/* 0618 */ mfc1   $v0, $f18
.L61C:
/* 061C */ nop
/* 0620 */ bltz   $v0, .L610
/* 0624 */ nop
.L628:
/* 0628 */ lw     $t9, GOT_texDrawRectWhole($gp)
/* 062C */ andi   $t8, $v0, 0xFF
/* 0630 */ ctc1   $t7, $31
/* 0634 */ or     $v0, $t8, $zero
/* 0638 */ sw     $t8, 0x18($sp)
/* 063C */ sw     $t8, 0x34($sp)
/* 0640 */ jalr   $t9
/* 0644 */ sw     $zero, 0x1C($sp)
/* 0648 */ lw     $gp, 0x28($sp)
/* 064C */ lw     $v0, 0x34($sp)
/* 0650 */ lw     $a0, 0x40($sp)
/* 0654 */ lw     $t9, GOT_texDrawRectWhole($gp)
/* 0658 */ lw     $a1, GOT_bss($gp)
/* 065C */ addiu  $a2, $zero, 0x66
/* 0660 */ addiu  $a3, $zero, 0xFA
/* 0664 */ sw     $zero, 0x10($sp)
/* 0668 */ sw     $zero, 0x14($sp)
/* 066C */ sw     $zero, 0x1C($sp)
/* 0670 */ sw     $v0, 0x18($sp)
/* 0674 */ jalr   $t9
/* 0678 */ lw     $a1, %lo(bss_14)($a1)
/* 067C */ lw     $gp, 0x28($sp)
.L680:
/* 0680 */ lw     $ra, 0x2C($sp)
.L684:
/* 0684 */ addiu  $sp, $sp, 0x40
/* 0688 */ jr     $ra
/* 068C */ nop

dll_rodata
ro_0:
    .word 0x43BB8000  # 375f
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000

dll_data
data_0:
    .word 0x00000000
data_4:
    .word 0x00000000
data_8:
    .word 0xE49C44FF
    .word 0x00000000

dll_bss
bss_0: .space 0x1
bss_1: .space 0x1
bss_2: .space 0x2
bss_4: .space 0x4
bss_8: .space 0x4
bss_C: .space 0x4
bss_10: .space 0x4
bss_14: .space 0x4
bss_18: .space 0x8
