# DLL 457 (id 0x80F8): CCkrazoabright (objects: CCkrazoabright)
# text 0x1640, rodata 0x20, data 0x50, bss 0x0
.include "dll.inc"

dll_header 7, 1, 1
dll_ctor   CCkrazoabright_ctor
dll_dtor   CCkrazoabright_dtor
dll_export CCkrazoabright_setup  # 0
dll_export CCkrazoabright_control  # 1
dll_export CCkrazoabright_update  # 2
dll_export CCkrazoabright_print  # 3
dll_export CCkrazoabright_free  # 4
dll_export CCkrazoabright_getModelFlags  # 5
dll_export CCkrazoabright_getStateSize  # 6
dll_header_end

dll_got
got_import bitTableGet, 0x10
got_import gDLL_animseq, 0x14
got_import D_8008C958, 0x18
got_import bitTableSet, 0x1C
got_import gDLL_gameplay, 0x20
got_import trackFindBlock, 0x24
got_import trackGetBlockByIndex, 0x28
got_import blockFindShapeByTag, 0x2C
got_import func_8004A2CC, 0x30
dll_gp_relocs
    .word CCkrazoabright_setup
    .word CCkrazoabright_control
    .word CCkrazoabright_allDark
    .word CCkrazoabright_restore
    .word CCkrazoabright_updatePuzzle1
    .word CCkrazoabright_waitForBits
    .word CCkrazoabright_updateFade
    .word CCkrazoabright_updatePuzzle2
    .word CCkrazoabright_seqCallback
    .word CCkrazoabright_setBrightness
    .word CCkrazoabright_updateFinalGlow
dll_data_relocs
dll_got_end

dll_text

glabel CCkrazoabright_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel CCkrazoabright_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel CCkrazoabright_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x28
/* 0028 */ sw     $a1, 0x2C($sp)
/* 002C */ or     $a1, $a0, $zero
/* 0030 */ sw     $ra, 0x1C($sp)
/* 0034 */ sw     $gp, 0x18($sp)
/* 0038 */ sw     $a0, 0x28($sp)
/* 003C */ sw     $a2, 0x30($sp)
/* 0040 */ lui    $at, 0x4396
/* 0044 */ lw     $v1, 0xB8($a1)
/* 0048 */ mtc1   $at, $f4
/* 004C */ lw     $t6, GOT_text($gp)
/* 0050 */ addiu  $a0, $zero, 0x3AC
/* 0054 */ swc1   $f4, 0x0($v1)
/* 0058 */ lhu    $t7, 0xB0($a1)
/* 005C */ addiu  $t6, $t6, %lo(CCkrazoabright_seqCallback)
/* 0060 */ sw     $t6, 0xBC($a1)
/* 0064 */ ori    $t8, $t7, 0x2000
/* 0068 */ sh     $t8, 0xB0($a1)
/* 006C */ lw     $t9, GOT_bitTableGet($gp)
/* 0070 */ sw     $v1, 0x24($sp)
/* 0074 */ jalr   $t9
/* 0078 */ nop
/* 007C */ lw     $gp, 0x18($sp)
/* 0080 */ beqz   $v0, .L98
/* 0084 */ lw     $v1, 0x24($sp)
/* 0088 */ lui    $at, 0x437F
/* 008C */ mtc1   $at, $f6
/* 0090 */ b      .LA4
/* 0094 */ swc1   $f6, 0x4($v1)
.L98:
/* 0098 */ mtc1   $zero, $f8
/* 009C */ nop
/* 00A0 */ swc1   $f8, 0x4($v1)
.LA4:
/* 00A4 */ lw     $ra, 0x1C($sp)
/* 00A8 */ addiu  $sp, $sp, 0x28
/* 00AC */ jr     $ra
/* 00B0 */ nop

# export 1
glabel CCkrazoabright_control
/* 00B4 */ lui    $gp, 0x0
/* 00B8 */ ori    $gp, $gp, 0x0
/* 00BC */ nop
/* 00C0 */ addiu  $sp, $sp, -0x20
/* 00C4 */ sw     $ra, 0x1C($sp)
/* 00C8 */ sw     $gp, 0x18($sp)
/* 00CC */ sw     $s0, 0x14($sp)
/* 00D0 */ sw     $a0, 0x20($sp)
/* 00D4 */ lw     $t6, 0x20($sp)
/* 00D8 */ lw     $s0, 0xB8($t6)
/* 00DC */ lbu    $v1, 0x9($s0)
/* 00E0 */ bnel   $v1, $zero, .L1C4
/* 00E4 */ addiu  $at, $zero, 0x1
/* 00E8 */ lw     $t9, GOT_bitTableGet($gp)
/* 00EC */ addiu  $a0, $zero, 0x3AC
/* 00F0 */ jalr   $t9
/* 00F4 */ nop
/* 00F8 */ beqz   $v0, .L124
/* 00FC */ lw     $gp, 0x18($sp)
/* 0100 */ lw     $t9, GOT_text($gp)
/* 0104 */ addiu  $t7, $zero, 0x4
/* 0108 */ sb     $t7, 0x9($s0)
/* 010C */ addiu  $t9, $t9, %lo(CCkrazoabright_allDark)
/* 0110 */ jalr   $t9
/* 0114 */ nop
/* 0118 */ lw     $gp, 0x18($sp)
/* 011C */ b      .L1C0
/* 0120 */ lbu    $v1, 0x9($s0)
.L124:
/* 0124 */ lw     $t9, GOT_bitTableGet($gp)
/* 0128 */ addiu  $a0, $zero, 0x4D6
/* 012C */ jalr   $t9
/* 0130 */ nop
/* 0134 */ beqz   $v0, .L160
/* 0138 */ lw     $gp, 0x18($sp)
/* 013C */ lw     $t9, GOT_text($gp)
/* 0140 */ addiu  $t8, $zero, 0x3
/* 0144 */ sb     $t8, 0x9($s0)
/* 0148 */ addiu  $t9, $t9, %lo(CCkrazoabright_restore)
/* 014C */ jalr   $t9
/* 0150 */ lw     $a0, 0x20($sp)
/* 0154 */ lw     $gp, 0x18($sp)
/* 0158 */ b      .L1C0
/* 015C */ lbu    $v1, 0x9($s0)
.L160:
/* 0160 */ lw     $t9, GOT_bitTableGet($gp)
/* 0164 */ addiu  $a0, $zero, 0x393
/* 0168 */ jalr   $t9
/* 016C */ nop
/* 0170 */ beqz   $v0, .L1A0
/* 0174 */ lw     $gp, 0x18($sp)
/* 0178 */ addiu  $t9, $zero, 0x2
/* 017C */ sb     $t9, 0x9($s0)
/* 0180 */ lw     $t9, GOT_text($gp)
/* 0184 */ lw     $a0, 0x20($sp)
/* 0188 */ addiu  $t9, $t9, %lo(CCkrazoabright_restore)
/* 018C */ jalr   $t9
/* 0190 */ nop
/* 0194 */ lw     $gp, 0x18($sp)
/* 0198 */ b      .L1C0
/* 019C */ lbu    $v1, 0x9($s0)
.L1A0:
/* 01A0 */ lw     $t9, GOT_text($gp)
/* 01A4 */ addiu  $t0, $zero, 0x1
/* 01A8 */ sb     $t0, 0x9($s0)
/* 01AC */ addiu  $t9, $t9, %lo(CCkrazoabright_allDark)
/* 01B0 */ jalr   $t9
/* 01B4 */ nop
/* 01B8 */ lw     $gp, 0x18($sp)
/* 01BC */ lbu    $v1, 0x9($s0)
.L1C0:
/* 01C0 */ addiu  $at, $zero, 0x1
.L1C4:
/* 01C4 */ beq    $v1, $at, .L1EC
/* 01C8 */ addiu  $at, $zero, 0x2
/* 01CC */ beq    $v1, $at, .L20C
/* 01D0 */ addiu  $at, $zero, 0x3
/* 01D4 */ beq    $v1, $at, .L22C
/* 01D8 */ addiu  $at, $zero, 0x4
/* 01DC */ beq    $v1, $at, .L24C
/* 01E0 */ nop
/* 01E4 */ b      .L268
/* 01E8 */ nop
.L1EC:
/* 01EC */ lw     $t9, GOT_text($gp)
/* 01F0 */ lw     $a0, 0x20($sp)
/* 01F4 */ or     $a1, $s0, $zero
/* 01F8 */ addiu  $t9, $t9, %lo(CCkrazoabright_updatePuzzle1)
/* 01FC */ jalr   $t9
/* 0200 */ nop
/* 0204 */ b      .L268
/* 0208 */ lw     $gp, 0x18($sp)
.L20C:
/* 020C */ lw     $t9, GOT_text($gp)
/* 0210 */ lw     $a0, 0x20($sp)
/* 0214 */ or     $a1, $s0, $zero
/* 0218 */ addiu  $t9, $t9, %lo(CCkrazoabright_waitForBits)
/* 021C */ jalr   $t9
/* 0220 */ nop
/* 0224 */ b      .L268
/* 0228 */ lw     $gp, 0x18($sp)
.L22C:
/* 022C */ lw     $t9, GOT_text($gp)
/* 0230 */ lw     $a0, 0x20($sp)
/* 0234 */ or     $a1, $s0, $zero
/* 0238 */ addiu  $t9, $t9, %lo(CCkrazoabright_updateFade)
/* 023C */ jalr   $t9
/* 0240 */ nop
/* 0244 */ b      .L268
/* 0248 */ lw     $gp, 0x18($sp)
.L24C:
/* 024C */ lw     $t9, GOT_text($gp)
/* 0250 */ lw     $a0, 0x20($sp)
/* 0254 */ or     $a1, $s0, $zero
/* 0258 */ addiu  $t9, $t9, %lo(CCkrazoabright_updatePuzzle2)
/* 025C */ jalr   $t9
/* 0260 */ nop
/* 0264 */ lw     $gp, 0x18($sp)
.L268:
/* 0268 */ lw     $t9, GOT_text($gp)
/* 026C */ lw     $a0, 0x20($sp)
/* 0270 */ or     $a1, $s0, $zero
/* 0274 */ addiu  $t9, $t9, %lo(CCkrazoabright_updateFinalGlow)
/* 0278 */ jalr   $t9
/* 027C */ nop
/* 0280 */ lw     $gp, 0x18($sp)
/* 0284 */ lw     $ra, 0x1C($sp)
/* 0288 */ lw     $s0, 0x14($sp)
/* 028C */ addiu  $sp, $sp, 0x20
/* 0290 */ jr     $ra
/* 0294 */ nop

# All six symbols to brightness 0.
glabel CCkrazoabright_allDark
/* 0298 */ lui    $gp, 0x0
/* 029C */ ori    $gp, $gp, 0x0
/* 02A0 */ nop
/* 02A4 */ addiu  $sp, $sp, -0x28
/* 02A8 */ sw     $ra, 0x1C($sp)
/* 02AC */ sw     $gp, 0x18($sp)
/* 02B0 */ or     $v0, $zero, $zero
/* 02B4 */ addiu  $a0, $sp, 0x20
.L2B8:
/* 02B8 */ addu   $t6, $a0, $v0
/* 02BC */ addiu  $v0, $v0, 0x1
/* 02C0 */ andi   $t7, $v0, 0xFF
/* 02C4 */ slti   $at, $t7, 0x6
/* 02C8 */ or     $v0, $t7, $zero
/* 02CC */ bnez   $at, .L2B8
/* 02D0 */ sb     $zero, 0x0($t6)
/* 02D4 */ lw     $t9, GOT_text($gp)
/* 02D8 */ addiu  $t9, $t9, %lo(CCkrazoabright_setBrightness)
/* 02DC */ jalr   $t9
/* 02E0 */ nop
/* 02E4 */ lw     $gp, 0x18($sp)
/* 02E8 */ lw     $ra, 0x1C($sp)
/* 02EC */ addiu  $sp, $sp, 0x28
/* 02F0 */ jr     $ra
/* 02F4 */ nop

# Plays sequence 0 at its end and takes the six symbols from their bits.
glabel CCkrazoabright_restore
/* 02F8 */ lui    $gp, 0x0
/* 02FC */ ori    $gp, $gp, 0x0
/* 0300 */ nop
/* 0304 */ addiu  $sp, $sp, -0x48
/* 0308 */ sw     $s1, 0x1C($sp)
/* 030C */ sw     $s0, 0x18($sp)
/* 0310 */ or     $s0, $a0, $zero
/* 0314 */ lw     $s1, GOT_gDLL_animseq($gp)
/* 0318 */ sw     $ra, 0x34($sp)
/* 031C */ sw     $gp, 0x30($sp)
/* 0320 */ sw     $s5, 0x2C($sp)
/* 0324 */ sw     $s4, 0x28($sp)
/* 0328 */ sw     $s3, 0x24($sp)
/* 032C */ sw     $s2, 0x20($sp)
/* 0330 */ lw     $t6, 0x0($s1)
/* 0334 */ lw     $s4, 0xB8($s0)
/* 0338 */ or     $a0, $s0, $zero
/* 033C */ lw     $t7, 0x0($t6)
/* 0340 */ addiu  $a1, $zero, 0x258
/* 0344 */ lw     $t9, 0x54($t7)  # gDLL_animseq[20]
/* 0348 */ jalr   $t9
/* 034C */ nop
/* 0350 */ lw     $t8, 0x0($s1)
/* 0354 */ lw     $gp, 0x30($sp)
/* 0358 */ or     $a0, $zero, $zero
/* 035C */ lw     $t0, 0x0($t8)
/* 0360 */ or     $a1, $s0, $zero
/* 0364 */ addiu  $a2, $zero, 0x78
/* 0368 */ lw     $t9, 0x48($t0)  # gDLL_animseq[17]
/* 036C */ jalr   $t9
/* 0370 */ nop
/* 0374 */ lw     $gp, 0x30($sp)
/* 0378 */ or     $s0, $zero, $zero
/* 037C */ addiu  $s5, $s4, 0xA
/* 0380 */ lw     $s2, GOT_data($gp)
/* 0384 */ addiu  $s3, $zero, 0xFF
/* 0388 */ addiu  $s1, $sp, 0x3C
/* 038C */ addiu  $s2, $s2, %lo(data_38)
.L390:
/* 0390 */ lw     $t9, GOT_bitTableGet($gp)
/* 0394 */ sll    $t1, $s0, 1
/* 0398 */ addu   $t2, $s2, $t1
/* 039C */ jalr   $t9
/* 03A0 */ lhu    $a0, 0x0($t2)
/* 03A4 */ lw     $gp, 0x30($sp)
/* 03A8 */ addu   $v1, $s4, $s0
/* 03AC */ xori   $t4, $v0, 0x1
/* 03B0 */ sb     $t4, 0xA($v1)
/* 03B4 */ beqz   $s5, .L3C8
/* 03B8 */ sb     $t4, 0x10($v1)
/* 03BC */ addu   $t5, $s1, $s0
/* 03C0 */ b      .L3D0
/* 03C4 */ sb     $zero, 0x0($t5)
.L3C8:
/* 03C8 */ addu   $t6, $s1, $s0
/* 03CC */ sb     $s3, 0x0($t6)
.L3D0:
/* 03D0 */ addiu  $s0, $s0, 0x1
/* 03D4 */ andi   $t7, $s0, 0xFF
/* 03D8 */ slti   $at, $t7, 0x6
/* 03DC */ bnez   $at, .L390
/* 03E0 */ or     $s0, $t7, $zero
/* 03E4 */ lw     $t9, GOT_text($gp)
/* 03E8 */ or     $a0, $s1, $zero
/* 03EC */ addiu  $t9, $t9, %lo(CCkrazoabright_setBrightness)
/* 03F0 */ jalr   $t9
/* 03F4 */ nop
/* 03F8 */ lw     $gp, 0x30($sp)
/* 03FC */ lw     $ra, 0x34($sp)
/* 0400 */ lw     $s0, 0x18($sp)
/* 0404 */ lw     $s1, 0x1C($sp)
/* 0408 */ lw     $s2, 0x20($sp)
/* 040C */ lw     $s3, 0x24($sp)
/* 0410 */ lw     $s4, 0x28($sp)
/* 0414 */ lw     $s5, 0x2C($sp)
/* 0418 */ jr     $ra
/* 041C */ addiu  $sp, $sp, 0x48

# Four switches toggle groups of the six symbols; all lit plays sequence 0 and goes to state 2.
glabel CCkrazoabright_updatePuzzle1
/* 0420 */ lui    $gp, 0x0
/* 0424 */ ori    $gp, $gp, 0x0
/* 0428 */ nop
/* 042C */ addiu  $sp, $sp, -0x20
/* 0430 */ sw     $s0, 0x14($sp)
/* 0434 */ or     $s0, $a1, $zero
/* 0438 */ sw     $ra, 0x1C($sp)
/* 043C */ sw     $gp, 0x18($sp)
/* 0440 */ sw     $a0, 0x20($sp)
/* 0444 */ lbu    $t6, 0x8($s0)
/* 0448 */ beqz   $t6, .L548
/* 044C */ nop
/* 0450 */ lw     $at, GOT_D_8008C958($gp)
/* 0454 */ lwc1   $f4, 0x0($s0)
/* 0458 */ lwc1   $f6, 0x0($at)
/* 045C */ lui    $at, 0x4396
/* 0460 */ mtc1   $at, $f10
/* 0464 */ add.s  $f8, $f4, $f6
/* 0468 */ swc1   $f8, 0x0($s0)
/* 046C */ lwc1   $f16, 0x0($s0)
/* 0470 */ c.lt.s $f10, $f16
/* 0474 */ nop
/* 0478 */ bc1fl  .L718
/* 047C */ lw     $ra, 0x1C($sp)
/* 0480 */ lw     $t9, GOT_bitTableSet($gp)
/* 0484 */ addiu  $a0, $zero, 0x636
/* 0488 */ or     $a1, $zero, $zero
/* 048C */ jalr   $t9
/* 0490 */ nop
/* 0494 */ lw     $gp, 0x18($sp)
/* 0498 */ addiu  $a0, $zero, 0x4D7
/* 049C */ or     $a1, $zero, $zero
/* 04A0 */ lw     $t9, GOT_bitTableSet($gp)
/* 04A4 */ jalr   $t9
/* 04A8 */ nop
/* 04AC */ lw     $gp, 0x18($sp)
/* 04B0 */ addiu  $a0, $zero, 0x638
/* 04B4 */ or     $a1, $zero, $zero
/* 04B8 */ lw     $t9, GOT_bitTableSet($gp)
/* 04BC */ jalr   $t9
/* 04C0 */ nop
/* 04C4 */ lw     $gp, 0x18($sp)
/* 04C8 */ addiu  $a0, $zero, 0x3F4
/* 04CC */ or     $a1, $zero, $zero
/* 04D0 */ lw     $t9, GOT_bitTableSet($gp)
/* 04D4 */ jalr   $t9
/* 04D8 */ nop
/* 04DC */ lw     $gp, 0x18($sp)
/* 04E0 */ addiu  $a0, $zero, 0x4D5
/* 04E4 */ or     $a1, $zero, $zero
/* 04E8 */ lw     $t9, GOT_bitTableSet($gp)
/* 04EC */ jalr   $t9
/* 04F0 */ nop
/* 04F4 */ lw     $gp, 0x18($sp)
/* 04F8 */ addiu  $a0, $zero, 0x3F5
/* 04FC */ or     $a1, $zero, $zero
/* 0500 */ lw     $t9, GOT_bitTableSet($gp)
/* 0504 */ jalr   $t9
/* 0508 */ nop
/* 050C */ lw     $gp, 0x18($sp)
/* 0510 */ addiu  $a0, $zero, 0x637
/* 0514 */ or     $a1, $zero, $zero
/* 0518 */ lw     $t9, GOT_bitTableSet($gp)
/* 051C */ jalr   $t9
/* 0520 */ nop
/* 0524 */ lw     $gp, 0x18($sp)
/* 0528 */ addiu  $a0, $zero, 0x4D8
/* 052C */ or     $a1, $zero, $zero
/* 0530 */ lw     $t9, GOT_bitTableSet($gp)
/* 0534 */ jalr   $t9
/* 0538 */ nop
/* 053C */ lw     $gp, 0x18($sp)
/* 0540 */ b      .L714
/* 0544 */ sb     $zero, 0x8($s0)
.L548:
/* 0548 */ lw     $t9, GOT_bitTableGet($gp)
/* 054C */ addiu  $a0, $zero, 0x4D7
/* 0550 */ jalr   $t9
/* 0554 */ nop
/* 0558 */ beqz   $v0, .L590
/* 055C */ lw     $gp, 0x18($sp)
/* 0560 */ lbu    $t7, 0xF($s0)
/* 0564 */ lbu    $t9, 0xA($s0)
/* 0568 */ lbu    $t1, 0xC($s0)
/* 056C */ addiu  $t3, $zero, 0x1
/* 0570 */ xori   $t8, $t7, 0x1
/* 0574 */ xori   $t0, $t9, 0x1
/* 0578 */ xori   $t2, $t1, 0x1
/* 057C */ sb     $t8, 0x15($s0)
/* 0580 */ sb     $t0, 0x10($s0)
/* 0584 */ sb     $t2, 0x12($s0)
/* 0588 */ b      .L64C
/* 058C */ sb     $t3, 0x8($s0)
.L590:
/* 0590 */ lw     $t9, GOT_bitTableGet($gp)
/* 0594 */ addiu  $a0, $zero, 0x3F4
/* 0598 */ jalr   $t9
/* 059C */ nop
/* 05A0 */ beqz   $v0, .L5D8
/* 05A4 */ lw     $gp, 0x18($sp)
/* 05A8 */ lbu    $t4, 0xF($s0)
/* 05AC */ lbu    $t6, 0xB($s0)
/* 05B0 */ lbu    $t8, 0xC($s0)
/* 05B4 */ addiu  $t0, $zero, 0x1
/* 05B8 */ xori   $t5, $t4, 0x1
/* 05BC */ xori   $t7, $t6, 0x1
/* 05C0 */ xori   $t9, $t8, 0x1
/* 05C4 */ sb     $t5, 0x15($s0)
/* 05C8 */ sb     $t7, 0x11($s0)
/* 05CC */ sb     $t9, 0x12($s0)
/* 05D0 */ b      .L64C
/* 05D4 */ sb     $t0, 0x8($s0)
.L5D8:
/* 05D8 */ lw     $t9, GOT_bitTableGet($gp)
/* 05DC */ addiu  $a0, $zero, 0x3F5
/* 05E0 */ jalr   $t9
/* 05E4 */ nop
/* 05E8 */ beqz   $v0, .L614
/* 05EC */ lw     $gp, 0x18($sp)
/* 05F0 */ lbu    $t1, 0xD($s0)
/* 05F4 */ lbu    $t3, 0xE($s0)
/* 05F8 */ addiu  $t5, $zero, 0x1
/* 05FC */ xori   $t2, $t1, 0x1
/* 0600 */ xori   $t4, $t3, 0x1
/* 0604 */ sb     $t2, 0x13($s0)
/* 0608 */ sb     $t4, 0x14($s0)
/* 060C */ b      .L64C
/* 0610 */ sb     $t5, 0x8($s0)
.L614:
/* 0614 */ lw     $t9, GOT_bitTableGet($gp)
/* 0618 */ addiu  $a0, $zero, 0x4D8
/* 061C */ jalr   $t9
/* 0620 */ nop
/* 0624 */ beqz   $v0, .L64C
/* 0628 */ lw     $gp, 0x18($sp)
/* 062C */ lbu    $t6, 0xF($s0)
/* 0630 */ lbu    $t8, 0xC($s0)
/* 0634 */ addiu  $t0, $zero, 0x1
/* 0638 */ xori   $t7, $t6, 0x1
/* 063C */ xori   $t9, $t8, 0x1
/* 0640 */ sb     $t7, 0x15($s0)
/* 0644 */ sb     $t9, 0x12($s0)
/* 0648 */ sb     $t0, 0x8($s0)
.L64C:
/* 064C */ lbu    $t1, 0x8($s0)
/* 0650 */ or     $v1, $zero, $zero
/* 0654 */ or     $v0, $s0, $zero
/* 0658 */ beql   $t1, $zero, .L718
/* 065C */ lw     $ra, 0x1C($sp)
.L660:
/* 0660 */ lbu    $t2, 0x10($v0)
/* 0664 */ beql   $t2, $zero, .L680
/* 0668 */ addiu  $at, $zero, 0x6
/* 066C */ addiu  $v1, $v1, 0x1
/* 0670 */ slti   $at, $v1, 0x6
/* 0674 */ bnez   $at, .L660
/* 0678 */ addiu  $v0, $v0, 0x1
/* 067C */ addiu  $at, $zero, 0x6
.L680:
/* 0680 */ bne    $v1, $at, .L6E4
/* 0684 */ nop
/* 0688 */ lw     $t3, GOT_gDLL_animseq($gp)
/* 068C */ or     $a0, $zero, $zero
/* 0690 */ lw     $a1, 0x20($sp)
/* 0694 */ lw     $t3, 0x0($t3)
/* 0698 */ addiu  $a2, $zero, -0x1
/* 069C */ lw     $t4, 0x0($t3)
/* 06A0 */ lw     $t9, 0x48($t4)  # gDLL_animseq[17]
/* 06A4 */ jalr   $t9
/* 06A8 */ nop
/* 06AC */ lw     $gp, 0x18($sp)
/* 06B0 */ mtc1   $zero, $f18
/* 06B4 */ addiu  $t5, $zero, 0x2
/* 06B8 */ addiu  $v1, $zero, 0x2
/* 06BC */ sb     $t5, 0x9($s0)
/* 06C0 */ addu   $v0, $s0, $v1
/* 06C4 */ sb     $zero, 0x11($s0)
/* 06C8 */ sb     $zero, 0x10($s0)
/* 06CC */ swc1   $f18, 0x0($s0)
/* 06D0 */ sb     $zero, 0x13($v0)
/* 06D4 */ sb     $zero, 0x12($v0)
/* 06D8 */ sb     $zero, 0x11($v0)
/* 06DC */ b      .L714
/* 06E0 */ sb     $zero, 0x10($v0)
.L6E4:
/* 06E4 */ lw     $t6, GOT_gDLL_animseq($gp)
/* 06E8 */ addiu  $a0, $zero, 0x2
/* 06EC */ lw     $a1, 0x20($sp)
/* 06F0 */ lw     $t6, 0x0($t6)
/* 06F4 */ addiu  $a2, $zero, -0x1
/* 06F8 */ lw     $t7, 0x0($t6)
/* 06FC */ lw     $t9, 0x48($t7)  # gDLL_animseq[17]
/* 0700 */ jalr   $t9
/* 0704 */ nop
/* 0708 */ mtc1   $zero, $f4
/* 070C */ lw     $gp, 0x18($sp)
/* 0710 */ swc1   $f4, 0x0($s0)
.L714:
/* 0714 */ lw     $ra, 0x1C($sp)
.L718:
/* 0718 */ lw     $s0, 0x14($sp)
/* 071C */ addiu  $sp, $sp, 0x20
/* 0720 */ jr     $ra
/* 0724 */ nop

# State 2: with bits 0x41E and 0x604 set starts sequence 1 and goes to state 3.
glabel CCkrazoabright_waitForBits
/* 0728 */ lui    $gp, 0x0
/* 072C */ ori    $gp, $gp, 0x0
/* 0730 */ nop
/* 0734 */ addiu  $sp, $sp, -0x20
/* 0738 */ sw     $ra, 0x1C($sp)
/* 073C */ sw     $gp, 0x18($sp)
/* 0740 */ sw     $a0, 0x20($sp)
/* 0744 */ sw     $a1, 0x24($sp)
/* 0748 */ lw     $t7, GOT_gDLL_gameplay($gp)
/* 074C */ lw     $t6, 0x20($sp)
/* 0750 */ addiu  $a1, $zero, 0x5
/* 0754 */ lw     $t7, 0x0($t7)
/* 0758 */ lb     $a0, 0xAC($t6)
/* 075C */ lw     $t8, 0x0($t7)
/* 0760 */ lw     $t9, 0x4C($t8)  # gDLL_gameplay[18]
/* 0764 */ jalr   $t9
/* 0768 */ nop
/* 076C */ beqz   $v0, .L7F8
/* 0770 */ lw     $gp, 0x18($sp)
/* 0774 */ lw     $t9, GOT_bitTableGet($gp)
/* 0778 */ addiu  $a0, $zero, 0x41E
/* 077C */ jalr   $t9
/* 0780 */ nop
/* 0784 */ beqz   $v0, .L7F8
/* 0788 */ lw     $gp, 0x18($sp)
/* 078C */ lw     $t9, GOT_bitTableGet($gp)
/* 0790 */ addiu  $a0, $zero, 0x604
/* 0794 */ jalr   $t9
/* 0798 */ nop
/* 079C */ beqz   $v0, .L7F8
/* 07A0 */ lw     $gp, 0x18($sp)
/* 07A4 */ lw     $t9, GOT_bitTableSet($gp)
/* 07A8 */ addiu  $a0, $zero, 0x4D6
/* 07AC */ addiu  $a1, $zero, 0x1
/* 07B0 */ jalr   $t9
/* 07B4 */ nop
/* 07B8 */ lw     $gp, 0x18($sp)
/* 07BC */ lw     $t0, 0x24($sp)
/* 07C0 */ addiu  $a0, $zero, 0x1
/* 07C4 */ lw     $t1, GOT_gDLL_animseq($gp)
/* 07C8 */ sb     $zero, 0x8($t0)
/* 07CC */ lw     $a1, 0x20($sp)
/* 07D0 */ lw     $t1, 0x0($t1)
/* 07D4 */ addiu  $a2, $zero, -0x1
/* 07D8 */ lw     $t2, 0x0($t1)
/* 07DC */ lw     $t9, 0x48($t2)  # gDLL_animseq[17]
/* 07E0 */ jalr   $t9
/* 07E4 */ nop
/* 07E8 */ lw     $t4, 0x24($sp)
/* 07EC */ lw     $gp, 0x18($sp)
/* 07F0 */ addiu  $t3, $zero, 0x3
/* 07F4 */ sb     $t3, 0x9($t4)
.L7F8:
/* 07F8 */ lw     $ra, 0x1C($sp)
/* 07FC */ addiu  $sp, $sp, 0x20
/* 0800 */ jr     $ra
/* 0804 */ nop

# State 3: fades symbols to their bits; all dark starts sequence 3 and state 4.
glabel CCkrazoabright_updateFade
/* 0808 */ lui    $gp, 0x0
/* 080C */ ori    $gp, $gp, 0x0
/* 0810 */ nop
/* 0814 */ addiu  $sp, $sp, -0x58
/* 0818 */ sw     $s2, 0x24($sp)
/* 081C */ or     $s2, $a1, $zero
/* 0820 */ sw     $ra, 0x3C($sp)
/* 0824 */ sw     $gp, 0x38($sp)
/* 0828 */ sw     $s6, 0x34($sp)
/* 082C */ sw     $s5, 0x30($sp)
/* 0830 */ sw     $s4, 0x2C($sp)
/* 0834 */ sw     $s3, 0x28($sp)
/* 0838 */ sw     $s1, 0x20($sp)
/* 083C */ sw     $s0, 0x1C($sp)
/* 0840 */ sdc1   $f20, 0x10($sp)
/* 0844 */ or     $a3, $a0, $zero
/* 0848 */ lbu    $t6, 0x8($s2)
/* 084C */ or     $s1, $zero, $zero
/* 0850 */ addiu  $s6, $zero, 0x1
/* 0854 */ beqz   $t6, .L8CC
/* 0858 */ addiu  $s5, $zero, 0xFF
/* 085C */ lw     $at, GOT_D_8008C958($gp)
/* 0860 */ lwc1   $f4, 0x0($s2)
/* 0864 */ lwc1   $f6, 0x0($at)
/* 0868 */ lui    $at, 0x430C
/* 086C */ mtc1   $at, $f16
/* 0870 */ add.s  $f8, $f4, $f6
/* 0874 */ lui    $at, 0x4396
/* 0878 */ swc1   $f8, 0x0($s2)
/* 087C */ lwc1   $f10, 0x0($s2)
/* 0880 */ c.le.s $f16, $f10
/* 0884 */ nop
/* 0888 */ bc1fl  .LA84
/* 088C */ lw     $ra, 0x3C($sp)
/* 0890 */ mtc1   $at, $f18
/* 0894 */ lw     $t7, GOT_gDLL_animseq($gp)
/* 0898 */ addiu  $a0, $zero, 0x3
/* 089C */ swc1   $f18, 0x0($s2)
/* 08A0 */ lw     $t7, 0x0($t7)
/* 08A4 */ or     $a1, $a3, $zero
/* 08A8 */ addiu  $a2, $zero, -0x1
/* 08AC */ lw     $t8, 0x0($t7)
/* 08B0 */ lw     $t9, 0x48($t8)  # gDLL_animseq[17]
/* 08B4 */ jalr   $t9
/* 08B8 */ nop
/* 08BC */ lw     $gp, 0x38($sp)
/* 08C0 */ addiu  $t0, $zero, 0x4
/* 08C4 */ b      .LA80
/* 08C8 */ sb     $t0, 0x9($s2)
.L8CC:
/* 08CC */ lw     $s4, GOT_data($gp)
/* 08D0 */ mtc1   $zero, $f20
/* 08D4 */ addiu  $s3, $sp, 0x50
/* 08D8 */ addiu  $s4, $s4, %lo(data_38)
.L8DC:
/* 08DC */ addu   $s0, $s2, $s1
/* 08E0 */ lbu    $t1, 0xA($s0)
/* 08E4 */ beql   $t1, $zero, .L924
/* 08E8 */ lbu    $t5, 0x10($s0)
/* 08EC */ lbu    $t2, 0x10($s0)
/* 08F0 */ beql   $t2, $zero, .L954
/* 08F4 */ lbu    $v0, 0xA($s0)
/* 08F8 */ lw     $t9, GOT_bitTableGet($gp)
/* 08FC */ sll    $t3, $s1, 1
/* 0900 */ addu   $t4, $s4, $t3
/* 0904 */ jalr   $t9
/* 0908 */ lhu    $a0, 0x0($t4)
/* 090C */ beqz   $v0, .L950
/* 0910 */ lw     $gp, 0x38($sp)
/* 0914 */ sb     $zero, 0x10($s0)
/* 0918 */ b      .L950
/* 091C */ swc1   $f20, 0x0($s2)
/* 0920 */ lbu    $t5, 0x10($s0)
.L924:
/* 0924 */ bnel   $t5, $zero, .L954
/* 0928 */ lbu    $v0, 0xA($s0)
/* 092C */ lw     $t9, GOT_bitTableGet($gp)
/* 0930 */ sll    $t6, $s1, 1
/* 0934 */ addu   $t7, $s4, $t6
/* 0938 */ jalr   $t9
/* 093C */ lhu    $a0, 0x0($t7)
/* 0940 */ bnez   $v0, .L950
/* 0944 */ lw     $gp, 0x38($sp)
/* 0948 */ sb     $s6, 0x10($s0)
/* 094C */ swc1   $f20, 0x0($s2)
.L950:
/* 0950 */ lbu    $v0, 0xA($s0)
.L954:
/* 0954 */ lbu    $t8, 0x10($s0)
/* 0958 */ beq    $v0, $t8, .L9F4
/* 095C */ nop
/* 0960 */ lw     $at, GOT_D_8008C958($gp)
/* 0964 */ lwc1   $f10, 0x0($s2)
/* 0968 */ lwc1   $f4, 0x0($at)
/* 096C */ lui    $at, 0x40A0
/* 0970 */ mtc1   $at, $f6
/* 0974 */ lui    $at, 0x437F
/* 0978 */ mtc1   $at, $f18
/* 097C */ mul.s  $f8, $f4, $f6
/* 0980 */ add.s  $f16, $f10, $f8
/* 0984 */ swc1   $f16, 0x0($s2)
/* 0988 */ lwc1   $f0, 0x0($s2)
/* 098C */ c.lt.s $f18, $f0
/* 0990 */ nop
/* 0994 */ bc1fl  .L9C8
/* 0998 */ trunc.w.s $f4, $f0
/* 099C */ lbu    $t9, 0x10($s0)
/* 09A0 */ addu   $t1, $s3, $s1
/* 09A4 */ addu   $t2, $s3, $s1
/* 09A8 */ andi   $t0, $t9, 0xFF
/* 09AC */ beqz   $t0, .L9BC
/* 09B0 */ sb     $t9, 0xA($s0)
/* 09B4 */ b      .LA0C
/* 09B8 */ sb     $s5, 0x0($t1)
.L9BC:
/* 09BC */ b      .LA0C
/* 09C0 */ sb     $zero, 0x0($t2)
/* 09C4 */ trunc.w.s $f4, $f0
.L9C8:
/* 09C8 */ addu   $v0, $s3, $s1
/* 09CC */ addiu  $t7, $zero, 0xFF
/* 09D0 */ mfc1   $t4, $f4
/* 09D4 */ nop
/* 09D8 */ sb     $t4, 0x0($v0)
/* 09DC */ lbu    $t5, 0xA($s0)
/* 09E0 */ subu   $t8, $t7, $t4
/* 09E4 */ beql   $t5, $zero, .LA10
/* 09E8 */ addiu  $s1, $s1, 0x1
/* 09EC */ b      .LA0C
/* 09F0 */ sb     $t8, 0x0($v0)
.L9F4:
/* 09F4 */ beqz   $v0, .LA08
/* 09F8 */ addu   $t0, $s3, $s1
/* 09FC */ addu   $t9, $s3, $s1
/* 0A00 */ b      .LA0C
/* 0A04 */ sb     $s5, 0x0($t9)
.LA08:
/* 0A08 */ sb     $zero, 0x0($t0)
.LA0C:
/* 0A0C */ addiu  $s1, $s1, 0x1
.LA10:
/* 0A10 */ andi   $t1, $s1, 0xFF
/* 0A14 */ slti   $at, $t1, 0x6
/* 0A18 */ bnez   $at, .L8DC
/* 0A1C */ or     $s1, $t1, $zero
/* 0A20 */ or     $s1, $zero, $zero
.LA24:
/* 0A24 */ addu   $t2, $s2, $s1
/* 0A28 */ lbu    $t3, 0xA($t2)
/* 0A2C */ beql   $t3, $zero, .LA40
/* 0A30 */ addiu  $s1, $s1, 0x1
/* 0A34 */ b      .LA50
/* 0A38 */ or     $v0, $s1, $zero
/* 0A3C */ addiu  $s1, $s1, 0x1
.LA40:
/* 0A40 */ andi   $v0, $s1, 0xFF
/* 0A44 */ slti   $at, $v0, 0x6
/* 0A48 */ bnez   $at, .LA24
/* 0A4C */ or     $s1, $v0, $zero
.LA50:
/* 0A50 */ addiu  $at, $zero, 0x6
/* 0A54 */ bne    $v0, $at, .LA68
/* 0A58 */ lui    $at, 0x424C
/* 0A5C */ mtc1   $at, $f6
/* 0A60 */ sb     $s6, 0x8($s2)
/* 0A64 */ swc1   $f6, 0x0($s2)
.LA68:
/* 0A68 */ lw     $t9, GOT_text($gp)
/* 0A6C */ or     $a0, $s3, $zero
/* 0A70 */ addiu  $t9, $t9, %lo(CCkrazoabright_setBrightness)
/* 0A74 */ jalr   $t9
/* 0A78 */ nop
/* 0A7C */ lw     $gp, 0x38($sp)
.LA80:
/* 0A80 */ lw     $ra, 0x3C($sp)
.LA84:
/* 0A84 */ ldc1   $f20, 0x10($sp)
/* 0A88 */ lw     $s0, 0x1C($sp)
/* 0A8C */ lw     $s1, 0x20($sp)
/* 0A90 */ lw     $s2, 0x24($sp)
/* 0A94 */ lw     $s3, 0x28($sp)
/* 0A98 */ lw     $s4, 0x2C($sp)
/* 0A9C */ lw     $s5, 0x30($sp)
/* 0AA0 */ lw     $s6, 0x34($sp)
/* 0AA4 */ jr     $ra
/* 0AA8 */ addiu  $sp, $sp, 0x58

# State 4: same switches with other groups; all lit plays sequence 5.
glabel CCkrazoabright_updatePuzzle2
/* 0AAC */ lui    $gp, 0x0
/* 0AB0 */ ori    $gp, $gp, 0x0
/* 0AB4 */ nop
/* 0AB8 */ addiu  $sp, $sp, -0x20
/* 0ABC */ sw     $s0, 0x14($sp)
/* 0AC0 */ or     $s0, $a1, $zero
/* 0AC4 */ sw     $ra, 0x1C($sp)
/* 0AC8 */ sw     $gp, 0x18($sp)
/* 0ACC */ sw     $a0, 0x20($sp)
/* 0AD0 */ lbu    $t6, 0x8($s0)
/* 0AD4 */ beqz   $t6, .LBD4
/* 0AD8 */ nop
/* 0ADC */ lw     $at, GOT_D_8008C958($gp)
/* 0AE0 */ lwc1   $f4, 0x0($s0)
/* 0AE4 */ lwc1   $f6, 0x0($at)
/* 0AE8 */ lui    $at, 0x4396
/* 0AEC */ mtc1   $at, $f10
/* 0AF0 */ add.s  $f8, $f4, $f6
/* 0AF4 */ swc1   $f8, 0x0($s0)
/* 0AF8 */ lwc1   $f16, 0x0($s0)
/* 0AFC */ c.lt.s $f10, $f16
/* 0B00 */ nop
/* 0B04 */ bc1fl  .LDD4
/* 0B08 */ lw     $ra, 0x1C($sp)
/* 0B0C */ lw     $t9, GOT_bitTableSet($gp)
/* 0B10 */ addiu  $a0, $zero, 0x636
/* 0B14 */ or     $a1, $zero, $zero
/* 0B18 */ jalr   $t9
/* 0B1C */ nop
/* 0B20 */ lw     $gp, 0x18($sp)
/* 0B24 */ addiu  $a0, $zero, 0x4D7
/* 0B28 */ or     $a1, $zero, $zero
/* 0B2C */ lw     $t9, GOT_bitTableSet($gp)
/* 0B30 */ jalr   $t9
/* 0B34 */ nop
/* 0B38 */ lw     $gp, 0x18($sp)
/* 0B3C */ addiu  $a0, $zero, 0x638
/* 0B40 */ or     $a1, $zero, $zero
/* 0B44 */ lw     $t9, GOT_bitTableSet($gp)
/* 0B48 */ jalr   $t9
/* 0B4C */ nop
/* 0B50 */ lw     $gp, 0x18($sp)
/* 0B54 */ addiu  $a0, $zero, 0x3F4
/* 0B58 */ or     $a1, $zero, $zero
/* 0B5C */ lw     $t9, GOT_bitTableSet($gp)
/* 0B60 */ jalr   $t9
/* 0B64 */ nop
/* 0B68 */ lw     $gp, 0x18($sp)
/* 0B6C */ addiu  $a0, $zero, 0x4D5
/* 0B70 */ or     $a1, $zero, $zero
/* 0B74 */ lw     $t9, GOT_bitTableSet($gp)
/* 0B78 */ jalr   $t9
/* 0B7C */ nop
/* 0B80 */ lw     $gp, 0x18($sp)
/* 0B84 */ addiu  $a0, $zero, 0x3F5
/* 0B88 */ or     $a1, $zero, $zero
/* 0B8C */ lw     $t9, GOT_bitTableSet($gp)
/* 0B90 */ jalr   $t9
/* 0B94 */ nop
/* 0B98 */ lw     $gp, 0x18($sp)
/* 0B9C */ addiu  $a0, $zero, 0x637
/* 0BA0 */ or     $a1, $zero, $zero
/* 0BA4 */ lw     $t9, GOT_bitTableSet($gp)
/* 0BA8 */ jalr   $t9
/* 0BAC */ nop
/* 0BB0 */ lw     $gp, 0x18($sp)
/* 0BB4 */ addiu  $a0, $zero, 0x4D8
/* 0BB8 */ or     $a1, $zero, $zero
/* 0BBC */ lw     $t9, GOT_bitTableSet($gp)
/* 0BC0 */ jalr   $t9
/* 0BC4 */ nop
/* 0BC8 */ lw     $gp, 0x18($sp)
/* 0BCC */ b      .LDD0
/* 0BD0 */ sb     $zero, 0x8($s0)
.LBD4:
/* 0BD4 */ lw     $t9, GOT_bitTableGet($gp)
/* 0BD8 */ addiu  $a0, $zero, 0x4D7
/* 0BDC */ jalr   $t9
/* 0BE0 */ nop
/* 0BE4 */ beqz   $v0, .LC1C
/* 0BE8 */ lw     $gp, 0x18($sp)
/* 0BEC */ lbu    $t7, 0xC($s0)
/* 0BF0 */ lbu    $t9, 0xD($s0)
/* 0BF4 */ lbu    $t1, 0xE($s0)
/* 0BF8 */ addiu  $t3, $zero, 0x1
/* 0BFC */ xori   $t8, $t7, 0x1
/* 0C00 */ xori   $t0, $t9, 0x1
/* 0C04 */ xori   $t2, $t1, 0x1
/* 0C08 */ sb     $t8, 0x12($s0)
/* 0C0C */ sb     $t0, 0x13($s0)
/* 0C10 */ sb     $t2, 0x14($s0)
/* 0C14 */ b      .LD08
/* 0C18 */ sb     $t3, 0x8($s0)
.LC1C:
/* 0C1C */ lw     $t9, GOT_bitTableGet($gp)
/* 0C20 */ addiu  $a0, $zero, 0x3F4
/* 0C24 */ jalr   $t9
/* 0C28 */ nop
/* 0C2C */ beqz   $v0, .LC64
/* 0C30 */ lw     $gp, 0x18($sp)
/* 0C34 */ lbu    $t4, 0xD($s0)
/* 0C38 */ lbu    $t6, 0xE($s0)
/* 0C3C */ lbu    $t8, 0xF($s0)
/* 0C40 */ addiu  $t0, $zero, 0x1
/* 0C44 */ xori   $t5, $t4, 0x1
/* 0C48 */ xori   $t7, $t6, 0x1
/* 0C4C */ xori   $t9, $t8, 0x1
/* 0C50 */ sb     $t5, 0x13($s0)
/* 0C54 */ sb     $t7, 0x14($s0)
/* 0C58 */ sb     $t9, 0x15($s0)
/* 0C5C */ b      .LD08
/* 0C60 */ sb     $t0, 0x8($s0)
.LC64:
/* 0C64 */ lw     $t9, GOT_bitTableGet($gp)
/* 0C68 */ addiu  $a0, $zero, 0x3F5
/* 0C6C */ jalr   $t9
/* 0C70 */ nop
/* 0C74 */ beqz   $v0, .LCB8
/* 0C78 */ lw     $gp, 0x18($sp)
/* 0C7C */ lbu    $t1, 0xF($s0)
/* 0C80 */ lbu    $t3, 0xA($s0)
/* 0C84 */ lbu    $t5, 0xB($s0)
/* 0C88 */ lbu    $t7, 0xC($s0)
/* 0C8C */ addiu  $t9, $zero, 0x1
/* 0C90 */ xori   $t2, $t1, 0x1
/* 0C94 */ xori   $t4, $t3, 0x1
/* 0C98 */ xori   $t6, $t5, 0x1
/* 0C9C */ xori   $t8, $t7, 0x1
/* 0CA0 */ sb     $t2, 0x15($s0)
/* 0CA4 */ sb     $t4, 0x10($s0)
/* 0CA8 */ sb     $t6, 0x11($s0)
/* 0CAC */ sb     $t8, 0x12($s0)
/* 0CB0 */ b      .LD08
/* 0CB4 */ sb     $t9, 0x8($s0)
.LCB8:
/* 0CB8 */ lw     $t9, GOT_bitTableGet($gp)
/* 0CBC */ addiu  $a0, $zero, 0x4D8
/* 0CC0 */ jalr   $t9
/* 0CC4 */ nop
/* 0CC8 */ beqz   $v0, .LD08
/* 0CCC */ lw     $gp, 0x18($sp)
/* 0CD0 */ lbu    $t0, 0xA($s0)
/* 0CD4 */ lbu    $t2, 0xB($s0)
/* 0CD8 */ lbu    $t4, 0xD($s0)
/* 0CDC */ lbu    $t6, 0xE($s0)
/* 0CE0 */ addiu  $t8, $zero, 0x1
/* 0CE4 */ xori   $t1, $t0, 0x1
/* 0CE8 */ xori   $t3, $t2, 0x1
/* 0CEC */ xori   $t5, $t4, 0x1
/* 0CF0 */ xori   $t7, $t6, 0x1
/* 0CF4 */ sb     $t1, 0x10($s0)
/* 0CF8 */ sb     $t3, 0x11($s0)
/* 0CFC */ sb     $t5, 0x13($s0)
/* 0D00 */ sb     $t7, 0x14($s0)
/* 0D04 */ sb     $t8, 0x8($s0)
.LD08:
/* 0D08 */ lbu    $t9, 0x8($s0)
/* 0D0C */ or     $v1, $zero, $zero
/* 0D10 */ or     $v0, $s0, $zero
/* 0D14 */ beql   $t9, $zero, .LDD4
/* 0D18 */ lw     $ra, 0x1C($sp)
.LD1C:
/* 0D1C */ lbu    $t0, 0x10($v0)
/* 0D20 */ beql   $t0, $zero, .LD3C
/* 0D24 */ addiu  $at, $zero, 0x6
/* 0D28 */ addiu  $v1, $v1, 0x1
/* 0D2C */ slti   $at, $v1, 0x6
/* 0D30 */ bnez   $at, .LD1C
/* 0D34 */ addiu  $v0, $v0, 0x1
/* 0D38 */ addiu  $at, $zero, 0x6
.LD3C:
/* 0D3C */ bne    $v1, $at, .LDA0
/* 0D40 */ nop
/* 0D44 */ lw     $t1, GOT_gDLL_animseq($gp)
/* 0D48 */ addiu  $a0, $zero, 0x5
/* 0D4C */ lw     $a1, 0x20($sp)
/* 0D50 */ lw     $t1, 0x0($t1)
/* 0D54 */ addiu  $a2, $zero, -0x1
/* 0D58 */ lw     $t2, 0x0($t1)
/* 0D5C */ lw     $t9, 0x48($t2)  # gDLL_animseq[17]
/* 0D60 */ jalr   $t9
/* 0D64 */ nop
/* 0D68 */ lw     $gp, 0x18($sp)
/* 0D6C */ mtc1   $zero, $f18
/* 0D70 */ addiu  $t3, $zero, 0x5
/* 0D74 */ addiu  $v1, $zero, 0x2
/* 0D78 */ sb     $t3, 0x9($s0)
/* 0D7C */ addu   $v0, $s0, $v1
/* 0D80 */ sb     $zero, 0x11($s0)
/* 0D84 */ sb     $zero, 0x10($s0)
/* 0D88 */ swc1   $f18, 0x0($s0)
/* 0D8C */ sb     $zero, 0x13($v0)
/* 0D90 */ sb     $zero, 0x12($v0)
/* 0D94 */ sb     $zero, 0x11($v0)
/* 0D98 */ b      .LDD0
/* 0D9C */ sb     $zero, 0x10($v0)
.LDA0:
/* 0DA0 */ lw     $t4, GOT_gDLL_animseq($gp)
/* 0DA4 */ addiu  $a0, $zero, 0x2
/* 0DA8 */ lw     $a1, 0x20($sp)
/* 0DAC */ lw     $t4, 0x0($t4)
/* 0DB0 */ addiu  $a2, $zero, -0x1
/* 0DB4 */ lw     $t5, 0x0($t4)
/* 0DB8 */ lw     $t9, 0x48($t5)  # gDLL_animseq[17]
/* 0DBC */ jalr   $t9
/* 0DC0 */ nop
/* 0DC4 */ mtc1   $zero, $f4
/* 0DC8 */ lw     $gp, 0x18($sp)
/* 0DCC */ swc1   $f4, 0x0($s0)
.LDD0:
/* 0DD0 */ lw     $ra, 0x1C($sp)
.LDD4:
/* 0DD4 */ lw     $s0, 0x14($sp)
/* 0DD8 */ addiu  $sp, $sp, 0x20
/* 0DDC */ jr     $ra
/* 0DE0 */ nop

# export 2
glabel CCkrazoabright_update
/* 0DE4 */ sw     $a0, 0x0($sp)
/* 0DE8 */ jr     $ra
/* 0DEC */ nop

# export 3
glabel CCkrazoabright_print
/* 0DF0 */ sw     $a0, 0x0($sp)
/* 0DF4 */ sw     $a1, 0x4($sp)
/* 0DF8 */ sw     $a2, 0x8($sp)
/* 0DFC */ sw     $a3, 0xC($sp)
/* 0E00 */ jr     $ra
/* 0E04 */ nop

# export 4
glabel CCkrazoabright_free
/* 0E08 */ sw     $a0, 0x0($sp)
/* 0E0C */ sw     $a1, 0x4($sp)
/* 0E10 */ jr     $ra
/* 0E14 */ nop

# export 5
glabel CCkrazoabright_getModelFlags
/* 0E18 */ sw     $a0, 0x0($sp)
/* 0E1C */ or     $v0, $zero, $zero
/* 0E20 */ jr     $ra
/* 0E24 */ nop

# export 6
glabel CCkrazoabright_getStateSize
/* 0E28 */ sw     $a0, 0x0($sp)
/* 0E2C */ sw     $a1, 0x4($sp)
/* 0E30 */ addiu  $v0, $zero, 0x18
/* 0E34 */ jr     $ra
/* 0E38 */ nop

# Events 1 and 2 fade all symbols in or out within 60 ticks.
glabel CCkrazoabright_seqCallback
/* 0E3C */ lui    $gp, 0x0
/* 0E40 */ ori    $gp, $gp, 0x0
/* 0E44 */ nop
/* 0E48 */ addiu  $sp, $sp, -0x40
/* 0E4C */ sw     $s0, 0x14($sp)
/* 0E50 */ addiu  $s0, $sp, 0x30
/* 0E54 */ sw     $ra, 0x1C($sp)
/* 0E58 */ sw     $gp, 0x18($sp)
/* 0E5C */ sw     $a0, 0x40($sp)
/* 0E60 */ sw     $a1, 0x44($sp)
/* 0E64 */ sw     $a3, 0x4C($sp)
/* 0E68 */ lw     $t7, GOT_data($gp)
/* 0E6C */ lw     $t6, 0x40($sp)
/* 0E70 */ or     $a1, $zero, $zero
/* 0E74 */ addiu  $t7, $t7, %lo(data_44)
/* 0E78 */ lw     $at, 0x0($t7)
/* 0E7C */ lw     $a3, 0xB8($t6)
/* 0E80 */ addiu  $t1, $zero, 0x2
/* 0E84 */ sw     $at, 0x0($s0)
/* 0E88 */ lhu    $at, 0x4($t7)
/* 0E8C */ addiu  $a0, $zero, 0x1
/* 0E90 */ sh     $at, 0x4($s0)
/* 0E94 */ lbu    $t0, 0x98($a2)
/* 0E98 */ blezl  $t0, .LF68
/* 0E9C */ lui    $at, 0x4270
/* 0EA0 */ mtc1   $zero, $f0
/* 0EA4 */ addiu  $v1, $zero, 0x1
/* 0EA8 */ addu   $t3, $a2, $a1
.LEAC:
/* 0EAC */ lbu    $v0, 0x8E($t3)
/* 0EB0 */ beql   $v0, $a0, .LECC
/* 0EB4 */ sb     $zero, 0xA($a3)
/* 0EB8 */ beql   $v0, $t1, .LF14
/* 0EBC */ sb     $v1, 0xA($a3)
/* 0EC0 */ b      .LF58
/* 0EC4 */ addiu  $a1, $a1, 0x1
/* 0EC8 */ sb     $zero, 0xA($a3)
.LECC:
/* 0ECC */ sb     $v1, 0x10($a3)
/* 0ED0 */ sb     $zero, 0xB($a3)
/* 0ED4 */ sb     $v1, 0x11($a3)
/* 0ED8 */ swc1   $f0, 0x0($a3)
/* 0EDC */ addu   $v0, $a3, $t1
/* 0EE0 */ sb     $zero, 0xB($v0)
/* 0EE4 */ sb     $v1, 0x11($v0)
/* 0EE8 */ sb     $zero, 0xC($v0)
/* 0EEC */ sb     $v1, 0x12($v0)
/* 0EF0 */ sb     $zero, 0xD($v0)
/* 0EF4 */ sb     $v1, 0x13($v0)
/* 0EF8 */ sb     $zero, 0xA($v0)
/* 0EFC */ sb     $v1, 0x10($v0)
/* 0F00 */ swc1   $f0, 0x0($a3)
/* 0F04 */ addiu  $a1, $t1, 0x4
/* 0F08 */ b      .LF54
/* 0F0C */ lbu    $t0, 0x98($a2)
/* 0F10 */ sb     $v1, 0xA($a3)
.LF14:
/* 0F14 */ sb     $zero, 0x10($a3)
/* 0F18 */ sb     $v1, 0xB($a3)
/* 0F1C */ sb     $zero, 0x11($a3)
/* 0F20 */ swc1   $f0, 0x0($a3)
/* 0F24 */ addu   $v0, $a3, $t1
/* 0F28 */ sb     $v1, 0xB($v0)
/* 0F2C */ sb     $zero, 0x11($v0)
/* 0F30 */ sb     $v1, 0xC($v0)
/* 0F34 */ sb     $zero, 0x12($v0)
/* 0F38 */ sb     $v1, 0xD($v0)
/* 0F3C */ sb     $zero, 0x13($v0)
/* 0F40 */ sb     $v1, 0xA($v0)
/* 0F44 */ sb     $zero, 0x10($v0)
/* 0F48 */ swc1   $f0, 0x0($a3)
/* 0F4C */ addiu  $a1, $t1, 0x4
/* 0F50 */ lbu    $t0, 0x98($a2)
.LF54:
/* 0F54 */ addiu  $a1, $a1, 0x1
.LF58:
/* 0F58 */ slt    $at, $a1, $t0
/* 0F5C */ bnel   $at, $zero, .LEAC
/* 0F60 */ addu   $t3, $a2, $a1
/* 0F64 */ lui    $at, 0x4270
.LF68:
/* 0F68 */ mtc1   $at, $f0
/* 0F6C */ lw     $at, GOT_D_8008C958($gp)
/* 0F70 */ lwc1   $f4, 0x0($a3)
/* 0F74 */ or     $v0, $a3, $zero
/* 0F78 */ lwc1   $f6, 0x0($at)
/* 0F7C */ addiu  $v1, $sp, 0x30
/* 0F80 */ addiu  $t0, $sp, 0x36
/* 0F84 */ add.s  $f8, $f4, $f6
/* 0F88 */ addiu  $a2, $zero, 0xFF
/* 0F8C */ addiu  $a1, $zero, 0xFF
/* 0F90 */ swc1   $f8, 0x0($a3)
/* 0F94 */ lwc1   $f10, 0x0($a3)
/* 0F98 */ c.lt.s $f0, $f10
/* 0F9C */ nop
/* 0FA0 */ bc1f   .L1078
/* 0FA4 */ nop
/* 0FA8 */ lbu    $t4, 0x10($a3)
/* 0FAC */ or     $v0, $a3, $zero
/* 0FB0 */ addiu  $a1, $zero, 0x2
/* 0FB4 */ andi   $t5, $t4, 0xFF
/* 0FB8 */ beqz   $t5, .LFCC
/* 0FBC */ sb     $t4, 0xA($a3)
/* 0FC0 */ addiu  $t6, $zero, 0xFF
/* 0FC4 */ b      .LFD0
/* 0FC8 */ sb     $t6, 0x30($sp)
.LFCC:
/* 0FCC */ sb     $zero, 0x30($sp)
.LFD0:
/* 0FD0 */ lbu    $t9, 0x11($v0)
/* 0FD4 */ addiu  $t7, $zero, 0xFF
/* 0FD8 */ addu   $v1, $s0, $a1
/* 0FDC */ andi   $t8, $t9, 0xFF
/* 0FE0 */ beqz   $t8, .LFF0
/* 0FE4 */ sb     $t9, 0xB($v0)
/* 0FE8 */ b      .LFF4
/* 0FEC */ sb     $t7, 0x31($sp)
.LFF0:
/* 0FF0 */ sb     $zero, 0x31($sp)
.LFF4:
/* 0FF4 */ addu   $v0, $a3, $a1
/* 0FF8 */ lbu    $t2, 0x10($v0)
/* 0FFC */ addiu  $a2, $zero, 0xFF
/* 1000 */ andi   $t3, $t2, 0xFF
/* 1004 */ beqz   $t3, .L101C
/* 1008 */ sb     $t2, 0xA($v0)
/* 100C */ addiu  $a2, $zero, 0xFF
/* 1010 */ addu   $v1, $s0, $a1
/* 1014 */ b      .L1020
/* 1018 */ sb     $a2, 0x0($v1)
.L101C:
/* 101C */ sb     $zero, 0x0($v1)
.L1020:
/* 1020 */ lbu    $t4, 0x11($v0)
/* 1024 */ andi   $t5, $t4, 0xFF
/* 1028 */ beqz   $t5, .L1038
/* 102C */ sb     $t4, 0xB($v0)
/* 1030 */ b      .L103C
/* 1034 */ sb     $a2, 0x1($v1)
.L1038:
/* 1038 */ sb     $zero, 0x1($v1)
.L103C:
/* 103C */ lbu    $t6, 0x12($v0)
/* 1040 */ andi   $t9, $t6, 0xFF
/* 1044 */ beqz   $t9, .L1054
/* 1048 */ sb     $t6, 0xC($v0)
/* 104C */ b      .L1058
/* 1050 */ sb     $a2, 0x2($v1)
.L1054:
/* 1054 */ sb     $zero, 0x2($v1)
.L1058:
/* 1058 */ lbu    $t8, 0x13($v0)
/* 105C */ andi   $t7, $t8, 0xFF
/* 1060 */ beqz   $t7, .L1070
/* 1064 */ sb     $t8, 0xD($v0)
/* 1068 */ b      .L125C
/* 106C */ sb     $a2, 0x3($v1)
.L1070:
/* 1070 */ b      .L125C
/* 1074 */ sb     $zero, 0x3($v1)
.L1078:
/* 1078 */ lbu    $a0, 0xA($v0)
/* 107C */ lbu    $t2, 0x10($v0)
/* 1080 */ bnel   $a0, $t2, .L10A4
/* 1084 */ lwc1   $f16, 0x0($a3)
/* 1088 */ beqz   $a0, .L1098
/* 108C */ nop
/* 1090 */ b      .L1164
/* 1094 */ sb     $a2, 0x0($v1)
.L1098:
/* 1098 */ b      .L1164
/* 109C */ sb     $zero, 0x0($v1)
/* 10A0 */ lwc1   $f16, 0x0($a3)
.L10A4:
/* 10A4 */ addiu  $t9, $zero, 0x1
/* 10A8 */ lui    $at, 0x4F00
/* 10AC */ trunc.w.s $f18, $f16
/* 10B0 */ mfc1   $t4, $f18
/* 10B4 */ nop
/* 10B8 */ multu  $t4, $a1
/* 10BC */ mflo   $t5
/* 10C0 */ mtc1   $t5, $f4
/* 10C4 */ nop
/* 10C8 */ cvt.s.w $f6, $f4
/* 10CC */ div.s  $f8, $f6, $f0
/* 10D0 */ cfc1   $t6, $31
/* 10D4 */ ctc1   $t9, $31
/* 10D8 */ nop
/* 10DC */ cvt.w.s $f10, $f8
/* 10E0 */ cfc1   $t9, $31
/* 10E4 */ nop
/* 10E8 */ andi   $t9, $t9, 0x78
/* 10EC */ beql   $t9, $zero, .L113C
/* 10F0 */ mfc1   $t9, $f10
/* 10F4 */ mtc1   $at, $f10
/* 10F8 */ addiu  $t9, $zero, 0x1
/* 10FC */ sub.s  $f10, $f8, $f10
/* 1100 */ ctc1   $t9, $31
/* 1104 */ nop
/* 1108 */ cvt.w.s $f10, $f10
/* 110C */ cfc1   $t9, $31
/* 1110 */ nop
/* 1114 */ andi   $t9, $t9, 0x78
/* 1118 */ bnez   $t9, .L1130
/* 111C */ nop
/* 1120 */ mfc1   $t9, $f10
/* 1124 */ lui    $at, 0x8000
/* 1128 */ b      .L1148
/* 112C */ or     $t9, $t9, $at
.L1130:
/* 1130 */ b      .L1148
/* 1134 */ addiu  $t9, $zero, -0x1
/* 1138 */ mfc1   $t9, $f10
.L113C:
/* 113C */ nop
/* 1140 */ bltz   $t9, .L1130
/* 1144 */ nop
.L1148:
/* 1148 */ sb     $t9, 0x0($v1)
/* 114C */ lbu    $t8, 0xA($v0)
/* 1150 */ ctc1   $t6, $31
/* 1154 */ subu   $t2, $a1, $t9
/* 1158 */ beql   $t8, $zero, .L1168
/* 115C */ lbu    $a0, 0xB($v0)
/* 1160 */ sb     $t2, 0x0($v1)
.L1164:
/* 1164 */ lbu    $a0, 0xB($v0)
.L1168:
/* 1168 */ lbu    $t3, 0x11($v0)
/* 116C */ bnel   $a0, $t3, .L1190
/* 1170 */ lwc1   $f16, 0x0($a3)
/* 1174 */ beqz   $a0, .L1184
/* 1178 */ nop
/* 117C */ b      .L1250
/* 1180 */ sb     $a2, 0x1($v1)
.L1184:
/* 1184 */ b      .L1250
/* 1188 */ sb     $zero, 0x1($v1)
/* 118C */ lwc1   $f16, 0x0($a3)
.L1190:
/* 1190 */ addiu  $t8, $zero, 0x1
/* 1194 */ lui    $at, 0x4F00
/* 1198 */ trunc.w.s $f18, $f16
/* 119C */ mfc1   $t5, $f18
/* 11A0 */ nop
/* 11A4 */ multu  $t5, $a1
/* 11A8 */ mflo   $t6
/* 11AC */ mtc1   $t6, $f4
/* 11B0 */ nop
/* 11B4 */ cvt.s.w $f6, $f4
/* 11B8 */ div.s  $f8, $f6, $f0
/* 11BC */ cfc1   $t9, $31
/* 11C0 */ ctc1   $t8, $31
/* 11C4 */ nop
/* 11C8 */ cvt.w.s $f10, $f8
/* 11CC */ cfc1   $t8, $31
/* 11D0 */ nop
/* 11D4 */ andi   $t8, $t8, 0x78
/* 11D8 */ beql   $t8, $zero, .L1228
/* 11DC */ mfc1   $t8, $f10
/* 11E0 */ mtc1   $at, $f10
/* 11E4 */ addiu  $t8, $zero, 0x1
/* 11E8 */ sub.s  $f10, $f8, $f10
/* 11EC */ ctc1   $t8, $31
/* 11F0 */ nop
/* 11F4 */ cvt.w.s $f10, $f10
/* 11F8 */ cfc1   $t8, $31
/* 11FC */ nop
/* 1200 */ andi   $t8, $t8, 0x78
/* 1204 */ bnez   $t8, .L121C
/* 1208 */ nop
/* 120C */ mfc1   $t8, $f10
/* 1210 */ lui    $at, 0x8000
/* 1214 */ b      .L1234
/* 1218 */ or     $t8, $t8, $at
.L121C:
/* 121C */ b      .L1234
/* 1220 */ addiu  $t8, $zero, -0x1
/* 1224 */ mfc1   $t8, $f10
.L1228:
/* 1228 */ nop
/* 122C */ bltz   $t8, .L121C
/* 1230 */ nop
.L1234:
/* 1234 */ sb     $t8, 0x1($v1)
/* 1238 */ lbu    $t7, 0xB($v0)
/* 123C */ ctc1   $t9, $31
/* 1240 */ subu   $t3, $a1, $t8
/* 1244 */ beql   $t7, $zero, .L1254
/* 1248 */ addiu  $v1, $v1, 0x2
/* 124C */ sb     $t3, 0x1($v1)
.L1250:
/* 1250 */ addiu  $v1, $v1, 0x2
.L1254:
/* 1254 */ bne    $v1, $t0, .L1078
/* 1258 */ addiu  $v0, $v0, 0x2
.L125C:
/* 125C */ lw     $t9, GOT_text($gp)
/* 1260 */ or     $a0, $s0, $zero
/* 1264 */ sw     $a3, 0x3C($sp)
/* 1268 */ addiu  $t9, $t9, %lo(CCkrazoabright_setBrightness)
/* 126C */ jalr   $t9
/* 1270 */ nop
/* 1274 */ lw     $gp, 0x18($sp)
/* 1278 */ lw     $a1, 0x3C($sp)
/* 127C */ lw     $a0, 0x40($sp)
/* 1280 */ lw     $t9, GOT_text($gp)
/* 1284 */ addiu  $t9, $t9, %lo(CCkrazoabright_updateFinalGlow)
/* 1288 */ jalr   $t9
/* 128C */ nop
/* 1290 */ lw     $gp, 0x18($sp)
/* 1294 */ or     $v0, $zero, $zero
/* 1298 */ lw     $ra, 0x1C($sp)
/* 129C */ lw     $s0, 0x14($sp)
/* 12A0 */ addiu  $sp, $sp, 0x40
/* 12A4 */ jr     $ra
/* 12A8 */ nop

# Writes six values to the textures of the block shapes with the symbol numbers.
glabel CCkrazoabright_setBrightness
/* 12AC */ lui    $gp, 0x0
/* 12B0 */ ori    $gp, $gp, 0x0
/* 12B4 */ nop
/* 12B8 */ addiu  $sp, $sp, -0x40
/* 12BC */ sw     $s5, 0x2C($sp)
/* 12C0 */ or     $s5, $a0, $zero
/* 12C4 */ sw     $ra, 0x3C($sp)
/* 12C8 */ sw     $gp, 0x38($sp)
/* 12CC */ sw     $s7, 0x34($sp)
/* 12D0 */ sw     $s6, 0x30($sp)
/* 12D4 */ sw     $s4, 0x28($sp)
/* 12D8 */ sw     $s3, 0x24($sp)
/* 12DC */ sw     $s2, 0x20($sp)
/* 12E0 */ sw     $s1, 0x1C($sp)
/* 12E4 */ sw     $s0, 0x18($sp)
/* 12E8 */ lw     $s6, GOT_data($gp)
/* 12EC */ lw     $s7, GOT_data($gp)
/* 12F0 */ addiu  $s1, $zero, 0x6
/* 12F4 */ addiu  $s6, $s6, %lo(data_0)
/* 12F8 */ addiu  $s7, $s7, %lo(data_18)
.L12FC:
/* 12FC */ lw     $t9, GOT_trackFindBlock($gp)
/* 1300 */ lwc1   $f12, 0x0($s6)
/* 1304 */ lwc1   $f14, 0x4($s6)
/* 1308 */ jalr   $t9
/* 130C */ lw     $a2, 0x8($s6)
/* 1310 */ lw     $gp, 0x38($sp)
/* 1314 */ or     $a0, $v0, $zero
/* 1318 */ lw     $t9, GOT_trackGetBlockByIndex($gp)
/* 131C */ jalr   $t9
/* 1320 */ nop
/* 1324 */ lw     $gp, 0x38($sp)
/* 1328 */ beqz   $v0, .L13D4
/* 132C */ or     $s4, $v0, $zero
/* 1330 */ lh     $t6, 0x36($v0)
/* 1334 */ lw     $v1, 0xC($v0)
/* 1338 */ or     $s2, $zero, $zero
/* 133C */ blez   $t6, .L13D4
/* 1340 */ or     $s3, $v1, $zero
.L1344:
/* 1344 */ lw     $v0, GOT_data($gp)
/* 1348 */ or     $s0, $zero, $zero
/* 134C */ lbu    $a1, 0x14($s3)
/* 1350 */ addiu  $v0, $v0, %lo(data_30)
.L1354:
/* 1354 */ lbu    $t7, 0x0($v0)
/* 1358 */ bnel   $t7, $a1, .L13AC
/* 135C */ addiu  $s0, $s0, 0x1
/* 1360 */ lw     $t9, GOT_blockFindShapeByTag($gp)
/* 1364 */ or     $a0, $s4, $zero
/* 1368 */ jalr   $t9
/* 136C */ nop
/* 1370 */ lw     $gp, 0x38($sp)
/* 1374 */ lh     $a0, 0x0($v0)
/* 1378 */ lw     $t9, GOT_func_8004A2CC($gp)
/* 137C */ jalr   $t9
/* 1380 */ nop
/* 1384 */ addu   $t8, $s5, $s0
/* 1388 */ lbu    $t9, 0x0($t8)
/* 138C */ lw     $gp, 0x38($sp)
/* 1390 */ sw     $t9, 0x4($v0)
/* 1394 */ lh     $v1, 0x36($s4)
/* 1398 */ sll    $a0, $v1, 2
/* 139C */ subu   $a0, $a0, $v1
/* 13A0 */ b      .L13C4
/* 13A4 */ sll    $a0, $a0, 3
/* 13A8 */ addiu  $s0, $s0, 0x1
.L13AC:
/* 13AC */ bne    $s0, $s1, .L1354
/* 13B0 */ addiu  $v0, $v0, 0x1
/* 13B4 */ lh     $v1, 0x36($s4)
/* 13B8 */ sll    $a0, $v1, 2
/* 13BC */ subu   $a0, $a0, $v1
/* 13C0 */ sll    $a0, $a0, 3
.L13C4:
/* 13C4 */ addiu  $s2, $s2, 0x18
/* 13C8 */ slt    $at, $s2, $a0
/* 13CC */ bnez   $at, .L1344
/* 13D0 */ addiu  $s3, $s3, 0x18
.L13D4:
/* 13D4 */ addiu  $s6, $s6, 0xC
/* 13D8 */ bne    $s6, $s7, .L12FC
/* 13DC */ nop
/* 13E0 */ lw     $ra, 0x3C($sp)
/* 13E4 */ lw     $s0, 0x18($sp)
/* 13E8 */ lw     $s1, 0x1C($sp)
/* 13EC */ lw     $s2, 0x20($sp)
/* 13F0 */ lw     $s3, 0x24($sp)
/* 13F4 */ lw     $s4, 0x28($sp)
/* 13F8 */ lw     $s5, 0x2C($sp)
/* 13FC */ lw     $s6, 0x30($sp)
/* 1400 */ lw     $s7, 0x34($sp)
/* 1404 */ jr     $ra
/* 1408 */ addiu  $sp, $sp, 0x40

# From bit 0x3AC on fades in the block shapes with number 11.
glabel CCkrazoabright_updateFinalGlow
/* 140C */ lui    $gp, 0x0
/* 1410 */ ori    $gp, $gp, 0x0
/* 1414 */ nop
/* 1418 */ addiu  $sp, $sp, -0x40
/* 141C */ sw     $s0, 0x18($sp)
/* 1420 */ or     $s0, $a1, $zero
/* 1424 */ sw     $ra, 0x3C($sp)
/* 1428 */ sw     $gp, 0x38($sp)
/* 142C */ sw     $s7, 0x34($sp)
/* 1430 */ sw     $s6, 0x30($sp)
/* 1434 */ sw     $s5, 0x2C($sp)
/* 1438 */ sw     $s4, 0x28($sp)
/* 143C */ sw     $s3, 0x24($sp)
/* 1440 */ sw     $s2, 0x20($sp)
/* 1444 */ sw     $s1, 0x1C($sp)
/* 1448 */ sw     $a0, 0x40($sp)
/* 144C */ lwc1   $f0, 0x4($s0)
/* 1450 */ mtc1   $zero, $f4
/* 1454 */ lui    $at, 0x437F
/* 1458 */ c.eq.s $f4, $f0
/* 145C */ nop
/* 1460 */ bc1fl  .L149C
/* 1464 */ mtc1   $at, $f12
/* 1468 */ lw     $t9, GOT_bitTableGet($gp)
/* 146C */ addiu  $a0, $zero, 0x3AC
/* 1470 */ jalr   $t9
/* 1474 */ nop
/* 1478 */ beqz   $v0, .L1490
/* 147C */ lw     $gp, 0x38($sp)
/* 1480 */ lw     $at, GOT_D_8008C958($gp)
/* 1484 */ lwc1   $f2, 0x0($at)
/* 1488 */ add.s  $f6, $f2, $f2
/* 148C */ swc1   $f6, 0x4($s0)
.L1490:
/* 1490 */ b      .L14CC
/* 1494 */ lwc1   $f0, 0x4($s0)
/* 1498 */ mtc1   $at, $f12
.L149C:
/* 149C */ lw     $at, GOT_D_8008C958($gp)
/* 14A0 */ lwc1   $f2, 0x0($at)
/* 14A4 */ add.s  $f8, $f2, $f2
/* 14A8 */ add.s  $f10, $f0, $f8
/* 14AC */ swc1   $f10, 0x4($s0)
/* 14B0 */ lwc1   $f0, 0x4($s0)
/* 14B4 */ c.lt.s $f12, $f0
/* 14B8 */ nop
/* 14BC */ bc1fl  .L14D0
/* 14C0 */ cfc1   $t6, $31
/* 14C4 */ swc1   $f12, 0x4($s0)
/* 14C8 */ lwc1   $f0, 0x4($s0)
.L14CC:
/* 14CC */ cfc1   $t6, $31
.L14D0:
/* 14D0 */ addiu  $s4, $zero, 0x1
/* 14D4 */ ctc1   $s4, $31
/* 14D8 */ lui    $at, 0x4F00
/* 14DC */ addiu  $s5, $zero, 0xB
/* 14E0 */ cvt.w.s $f16, $f0
/* 14E4 */ cfc1   $s4, $31
/* 14E8 */ nop
/* 14EC */ andi   $s4, $s4, 0x78
/* 14F0 */ beql   $s4, $zero, .L1540
/* 14F4 */ mfc1   $s4, $f16
/* 14F8 */ mtc1   $at, $f16
/* 14FC */ addiu  $s4, $zero, 0x1
/* 1500 */ sub.s  $f16, $f0, $f16
/* 1504 */ ctc1   $s4, $31
/* 1508 */ nop
/* 150C */ cvt.w.s $f16, $f16
/* 1510 */ cfc1   $s4, $31
/* 1514 */ nop
/* 1518 */ andi   $s4, $s4, 0x78
/* 151C */ bnez   $s4, .L1534
/* 1520 */ nop
/* 1524 */ mfc1   $s4, $f16
/* 1528 */ lui    $at, 0x8000
/* 152C */ b      .L154C
/* 1530 */ or     $s4, $s4, $at
.L1534:
/* 1534 */ b      .L154C
/* 1538 */ addiu  $s4, $zero, -0x1
/* 153C */ mfc1   $s4, $f16
.L1540:
/* 1540 */ nop
/* 1544 */ bltz   $s4, .L1534
/* 1548 */ nop
.L154C:
/* 154C */ lw     $s6, GOT_data($gp)
/* 1550 */ lw     $s7, GOT_data($gp)
/* 1554 */ ctc1   $t6, $31
/* 1558 */ andi   $t7, $s4, 0xFF
/* 155C */ or     $s4, $t7, $zero
/* 1560 */ addiu  $s6, $s6, %lo(data_18)
/* 1564 */ addiu  $s7, $s7, %lo(data_30)
.L1568:
/* 1568 */ lw     $t9, GOT_trackFindBlock($gp)
/* 156C */ lwc1   $f12, 0x0($s6)
/* 1570 */ lwc1   $f14, 0x4($s6)
/* 1574 */ jalr   $t9
/* 1578 */ lw     $a2, 0x8($s6)
/* 157C */ lw     $gp, 0x38($sp)
/* 1580 */ or     $a0, $v0, $zero
/* 1584 */ lw     $t9, GOT_trackGetBlockByIndex($gp)
/* 1588 */ jalr   $t9
/* 158C */ nop
/* 1590 */ lw     $gp, 0x38($sp)
/* 1594 */ beqz   $v0, .L1604
/* 1598 */ or     $s3, $v0, $zero
/* 159C */ lh     $t8, 0x36($v0)
/* 15A0 */ lw     $v1, 0xC($v0)
/* 15A4 */ or     $s0, $zero, $zero
/* 15A8 */ blez   $t8, .L1604
/* 15AC */ or     $s1, $v1, $zero
/* 15B0 */ lbu    $a1, 0x14($s1)
.L15B4:
/* 15B4 */ bnel   $s5, $a1, .L15F0
/* 15B8 */ lh     $t9, 0x36($s3)
/* 15BC */ lw     $t9, GOT_blockFindShapeByTag($gp)
/* 15C0 */ or     $a0, $s3, $zero
/* 15C4 */ or     $s2, $s4, $zero
/* 15C8 */ jalr   $t9
/* 15CC */ nop
/* 15D0 */ lw     $gp, 0x38($sp)
/* 15D4 */ lh     $a0, 0x0($v0)
/* 15D8 */ lw     $t9, GOT_func_8004A2CC($gp)
/* 15DC */ jalr   $t9
/* 15E0 */ nop
/* 15E4 */ lw     $gp, 0x38($sp)
/* 15E8 */ sw     $s2, 0x4($v0)
/* 15EC */ lh     $t9, 0x36($s3)
.L15F0:
/* 15F0 */ addiu  $s0, $s0, 0x1
/* 15F4 */ addiu  $s1, $s1, 0x18
/* 15F8 */ slt    $at, $s0, $t9
/* 15FC */ bnel   $at, $zero, .L15B4
/* 1600 */ lbu    $a1, 0x14($s1)
.L1604:
/* 1604 */ addiu  $s6, $s6, 0xC
/* 1608 */ bne    $s6, $s7, .L1568
/* 160C */ nop
/* 1610 */ lw     $ra, 0x3C($sp)
/* 1614 */ lw     $s0, 0x18($sp)
/* 1618 */ lw     $s1, 0x1C($sp)
/* 161C */ lw     $s2, 0x20($sp)
/* 1620 */ lw     $s3, 0x24($sp)
/* 1624 */ lw     $s4, 0x28($sp)
/* 1628 */ lw     $s5, 0x2C($sp)
/* 162C */ lw     $s6, 0x30($sp)
/* 1630 */ lw     $s7, 0x34($sp)
/* 1634 */ jr     $ra
/* 1638 */ addiu  $sp, $sp, 0x40
/* 163C */ nop

dll_rodata
ro_0:
    .asciz "trying to start next seq\n"
    .balign 4
    .word 0x00000000

dll_data
data_0:
    .word 0x458C4000  # 4488f
    .word 0x00000000
    .word 0x46898C00
    .word 0x4587C000  # 4344f
    .word 0x00000000
    .word 0x46898C00
data_18:
    .word 0x45AC159A
    .word 0xC2BA0000  # -93f
    .word 0x46894C00
    .word 0x45AE9C00
    .word 0xC2BA0000  # -93f
    .word 0x468D1400
data_30:
    .word 0x0B0E0F10
    .word 0x0D0C0000
data_38:
    .word 0x03DE0239
    .word 0x03DF023A
    .word 0x03DD0238
data_44:
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
