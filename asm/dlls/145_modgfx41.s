# DLL 145 (id 0x1029): modgfx41 (effect script for modgfx (DLL 14))
# text 0x690, rodata 0x20, data 0x210, bss 0x0
.include "dll.inc"

dll_header 1, 1, 1
dll_ctor   modgfx41_ctor
dll_dtor   modgfx41_dtor
dll_export modgfx41_start  # 0
dll_header_end

dll_got
got_import gDLL_modgfx, 0x10
dll_gp_relocs
    .word modgfx41_start
dll_data_relocs
dll_got_end

dll_text

glabel modgfx41_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel modgfx41_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# laser beam 180 long made of energy bands, grows from its source; variants: yellow, red, blue, orange
# export 0
glabel modgfx41_start
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x3B0
/* 0028 */ lui    $at, 0xC140
/* 002C */ sw     $s0, 0x24($sp)
/* 0030 */ mtc1   $at, $f0
/* 0034 */ or     $s0, $a1, $zero
/* 0038 */ sw     $ra, 0x2C($sp)
/* 003C */ sw     $gp, 0x28($sp)
/* 0040 */ sw     $a0, 0x3B0($sp)
/* 0044 */ sw     $a2, 0x3B8($sp)
/* 0048 */ sw     $a3, 0x3BC($sp)
/* 004C */ beqz   $s0, .L68
/* 0050 */ mov.s  $f14, $f0
/* 0054 */ addiu  $t2, $zero, 0x2
/* 0058 */ beq    $s0, $t2, .L68
/* 005C */ addiu  $t3, $zero, 0x1E
/* 0060 */ bnel   $s0, $t3, .L88
/* 0064 */ addiu  $at, $zero, 0x1
.L68:
/* 0068 */ lw     $a2, GOT_data($gp)
/* 006C */ addiu  $t6, $zero, 0x24
/* 0070 */ addiu  $t2, $zero, 0x2
/* 0074 */ addiu  $a2, $a2, %lo(data_1F8)
/* 0078 */ addiu  $t3, $zero, 0x1E
/* 007C */ b      .LBC
/* 0080 */ sh     $t6, 0x2($a2)
/* 0084 */ addiu  $at, $zero, 0x1
.L88:
/* 0088 */ beq    $s0, $at, .L98
/* 008C */ addiu  $at, $zero, 0x3
/* 0090 */ bne    $s0, $at, .LBC
/* 0094 */ nop
.L98:
/* 0098 */ lw     $a2, GOT_data($gp)
/* 009C */ lui    $at, 0xBF80
/* 00A0 */ mtc1   $at, $f4
/* 00A4 */ addiu  $a2, $a2, %lo(data_1F8)
/* 00A8 */ addiu  $t7, $zero, 0x6
/* 00AC */ addiu  $t8, $zero, 0x32
/* 00B0 */ mul.s  $f14, $f0, $f4
/* 00B4 */ sh     $t7, 0x2($a2)
/* 00B8 */ sh     $t8, 0x6($a2)
.LBC:
/* 00BC */ lw     $v1, GOT_data($gp)
/* 00C0 */ mtc1   $zero, $f0
/* 00C4 */ lw     $a2, GOT_data($gp)
/* 00C8 */ addiu  $t9, $zero, 0x15
/* 00CC */ addiu  $t4, $zero, 0x4
/* 00D0 */ addiu  $v1, $v1, %lo(data_1B0)
/* 00D4 */ sb     $zero, 0x66($sp)
/* 00D8 */ sh     $t9, 0x64($sp)
/* 00DC */ sw     $v1, 0x60($sp)
/* 00E0 */ sw     $t4, 0x50($sp)
/* 00E4 */ addiu  $a2, $a2, %lo(data_1F8)
/* 00E8 */ swc1   $f0, 0x54($sp)
/* 00EC */ swc1   $f0, 0x58($sp)
/* 00F0 */ beqz   $s0, .L100
/* 00F4 */ swc1   $f0, 0x5C($sp)
/* 00F8 */ bne    $s0, $t2, .L138
/* 00FC */ addiu  $at, $zero, 0xE
.L100:
/* 0100 */ lw     $at, GOT_ro($gp)
/* 0104 */ addiu  $t5, $zero, 0x15
/* 0108 */ sb     $zero, 0x7E($sp)
/* 010C */ lwc1   $f2, %lo(ro_0)($at)
/* 0110 */ lw     $at, GOT_ro($gp)
/* 0114 */ sh     $t5, 0x7C($sp)
/* 0118 */ sw     $v1, 0x78($sp)
/* 011C */ lwc1   $f6, %lo(ro_4)($at)
/* 0120 */ sw     $t2, 0x68($sp)
/* 0124 */ addiu  $v0, $sp, 0x80
/* 0128 */ swc1   $f2, 0x6C($sp)
/* 012C */ swc1   $f2, 0x70($sp)
/* 0130 */ b      .L1E4
/* 0134 */ swc1   $f6, 0x74($sp)
.L138:
/* 0138 */ bne    $s0, $at, .L174
/* 013C */ addiu  $t6, $zero, 0x15
/* 0140 */ lw     $at, GOT_ro($gp)
/* 0144 */ sb     $zero, 0x7E($sp)
/* 0148 */ sh     $t6, 0x7C($sp)
/* 014C */ lwc1   $f2, %lo(ro_8)($at)
/* 0150 */ lui    $at, 0x40A0
/* 0154 */ mtc1   $at, $f8
/* 0158 */ sw     $v1, 0x78($sp)
/* 015C */ sw     $t2, 0x68($sp)
/* 0160 */ addiu  $v0, $sp, 0x80
/* 0164 */ swc1   $f2, 0x6C($sp)
/* 0168 */ swc1   $f2, 0x70($sp)
/* 016C */ b      .L1E4
/* 0170 */ swc1   $f8, 0x74($sp)
.L174:
/* 0174 */ bne    $s0, $t3, .L1B4
/* 0178 */ addiu  $t8, $zero, 0x15
/* 017C */ lw     $at, GOT_ro($gp)
/* 0180 */ addiu  $t7, $zero, 0x15
/* 0184 */ sb     $zero, 0x7E($sp)
/* 0188 */ lwc1   $f2, %lo(ro_C)($at)
/* 018C */ lw     $at, GOT_ro($gp)
/* 0190 */ sh     $t7, 0x7C($sp)
/* 0194 */ sw     $v1, 0x78($sp)
/* 0198 */ lwc1   $f10, %lo(ro_10)($at)
/* 019C */ sw     $t2, 0x68($sp)
/* 01A0 */ addiu  $v0, $sp, 0x80
/* 01A4 */ swc1   $f2, 0x6C($sp)
/* 01A8 */ swc1   $f2, 0x70($sp)
/* 01AC */ b      .L1E4
/* 01B0 */ swc1   $f10, 0x74($sp)
.L1B4:
/* 01B4 */ lw     $at, GOT_ro($gp)
/* 01B8 */ sb     $zero, 0x7E($sp)
/* 01BC */ sh     $t8, 0x7C($sp)
/* 01C0 */ lwc1   $f2, %lo(ro_14)($at)
/* 01C4 */ lui    $at, 0x4040
/* 01C8 */ mtc1   $at, $f18
/* 01CC */ sw     $v1, 0x78($sp)
/* 01D0 */ sw     $t2, 0x68($sp)
/* 01D4 */ addiu  $v0, $sp, 0x80
/* 01D8 */ swc1   $f2, 0x6C($sp)
/* 01DC */ swc1   $f2, 0x70($sp)
/* 01E0 */ swc1   $f18, 0x74($sp)
.L1E4:
/* 01E4 */ lui    $at, 0x437F
/* 01E8 */ mtc1   $at, $f16
/* 01EC */ addiu  $a0, $zero, 0x15
/* 01F0 */ addiu  $a1, $zero, 0x1
/* 01F4 */ addiu  $t1, $zero, 0x4
/* 01F8 */ sb     $a1, 0x16($v0)
/* 01FC */ sh     $a0, 0x14($v0)
/* 0200 */ sw     $v1, 0x10($v0)
/* 0204 */ sw     $t1, 0x0($v0)
/* 0208 */ swc1   $f0, 0x8($v0)
/* 020C */ swc1   $f0, 0xC($v0)
/* 0210 */ addiu  $v0, $v0, 0x18
/* 0214 */ beqz   $s0, .L220
/* 0218 */ swc1   $f16, -0x14($v0)
/* 021C */ bne    $s0, $t2, .L254
.L220:
/* 0220 */ lui    $at, 0x3F80
/* 0224 */ mtc1   $at, $f2
/* 0228 */ lui    $at, 0x4396
/* 022C */ mtc1   $at, $f4
/* 0230 */ sb     $a1, 0x16($v0)
/* 0234 */ sh     $a0, 0x14($v0)
/* 0238 */ sw     $v1, 0x10($v0)
/* 023C */ sw     $t2, 0x0($v0)
/* 0240 */ addiu  $v0, $v0, 0x18
/* 0244 */ swc1   $f2, -0x14($v0)
/* 0248 */ swc1   $f2, -0x10($v0)
/* 024C */ b      .L288
/* 0250 */ swc1   $f4, -0xC($v0)
.L254:
/* 0254 */ bne    $s0, $t3, .L288
/* 0258 */ lui    $at, 0x3F80
/* 025C */ mtc1   $at, $f2
/* 0260 */ lui    $at, 0x43E6
/* 0264 */ mtc1   $at, $f6
/* 0268 */ sb     $a1, 0x16($v0)
/* 026C */ sh     $a0, 0x14($v0)
/* 0270 */ sw     $v1, 0x10($v0)
/* 0274 */ sw     $t2, 0x0($v0)
/* 0278 */ addiu  $v0, $v0, 0x18
/* 027C */ swc1   $f2, -0x14($v0)
/* 0280 */ swc1   $f2, -0x10($v0)
/* 0284 */ swc1   $f6, -0xC($v0)
.L288:
/* 0288 */ lui    $at, 0x3F80
/* 028C */ mtc1   $at, $f2
/* 0290 */ lui    $at, 0x4080
/* 0294 */ mtc1   $at, $f12
/* 0298 */ addiu  $a3, $zero, 0x4000
/* 029C */ sb     $a1, 0x16($v0)
/* 02A0 */ addiu  $t0, $zero, 0x2
/* 02A4 */ addiu  $a1, $zero, 0x3
/* 02A8 */ addiu  $at, $zero, 0x1
/* 02AC */ sh     $a0, 0x14($v0)
/* 02B0 */ sw     $v1, 0x10($v0)
/* 02B4 */ sw     $a3, 0x0($v0)
/* 02B8 */ swc1   $f14, 0x8($v0)
/* 02BC */ swc1   $f0, 0xC($v0)
/* 02C0 */ sb     $t0, 0x2E($v0)
/* 02C4 */ sh     $a0, 0x2C($v0)
/* 02C8 */ sw     $v1, 0x28($v0)
/* 02CC */ sw     $t1, 0x18($v0)
/* 02D0 */ swc1   $f16, 0x1C($v0)
/* 02D4 */ swc1   $f0, 0x20($v0)
/* 02D8 */ swc1   $f0, 0x24($v0)
/* 02DC */ sb     $t0, 0x46($v0)
/* 02E0 */ sh     $a0, 0x44($v0)
/* 02E4 */ sw     $v1, 0x40($v0)
/* 02E8 */ sw     $a3, 0x30($v0)
/* 02EC */ swc1   $f14, 0x38($v0)
/* 02F0 */ swc1   $f0, 0x3C($v0)
/* 02F4 */ sb     $a1, 0x5E($v0)
/* 02F8 */ sh     $a0, 0x5C($v0)
/* 02FC */ sw     $v1, 0x58($v0)
/* 0300 */ sw     $a3, 0x48($v0)
/* 0304 */ swc1   $f14, 0x50($v0)
/* 0308 */ swc1   $f0, 0x54($v0)
/* 030C */ sb     $a1, 0x76($v0)
/* 0310 */ sh     $a0, 0x74($v0)
/* 0314 */ sw     $v1, 0x70($v0)
/* 0318 */ sw     $t1, 0x60($v0)
/* 031C */ swc1   $f0, 0x64($v0)
/* 0320 */ swc1   $f0, 0x68($v0)
/* 0324 */ swc1   $f0, 0x6C($v0)
/* 0328 */ addiu  $v0, $v0, 0x78
/* 032C */ swc1   $f12, -0x74($v0)
/* 0330 */ swc1   $f12, -0x44($v0)
/* 0334 */ beq    $s0, $at, .L348
/* 0338 */ swc1   $f12, -0x2C($v0)
/* 033C */ addiu  $at, $zero, 0x3
/* 0340 */ bnel   $s0, $at, .L374
/* 0344 */ addiu  $a3, $sp, 0x50
.L348:
/* 0348 */ lw     $at, GOT_ro($gp)
/* 034C */ sb     $a1, 0x16($v0)
/* 0350 */ sh     $a0, 0x14($v0)
/* 0354 */ sw     $v1, 0x10($v0)
/* 0358 */ sw     $t2, 0x0($v0)
/* 035C */ swc1   $f2, 0x4($v0)
/* 0360 */ swc1   $f2, 0x8($v0)
/* 0364 */ lwc1   $f8, %lo(ro_18)($at)
/* 0368 */ addiu  $v0, $v0, 0x18
/* 036C */ swc1   $f8, -0xC($v0)
/* 0370 */ addiu  $a3, $sp, 0x50
.L374:
/* 0374 */ subu   $t7, $v0, $a3
/* 0378 */ addiu  $at, $zero, 0x18
/* 037C */ div    $zero, $t7, $at
/* 0380 */ lw     $t9, 0x3B0($sp)
/* 0384 */ addiu  $t4, $zero, 0x7
/* 0388 */ sw     $t4, 0x38C($sp)
/* 038C */ addiu  $t5, $zero, 0xE
/* 0390 */ sw     $t9, 0x354($sp)
/* 0394 */ lw     $t9, GOT_data($gp)
/* 0398 */ lw     $t4, GOT_data($gp)
/* 039C */ sb     $t5, 0x3A9($sp)
/* 03A0 */ lw     $t5, GOT_data($gp)
/* 03A4 */ addiu  $a1, $zero, 0x3
/* 03A8 */ lh     $t9, %lo(data_1F8)($t9)
/* 03AC */ lh     $t4, %lo(data_1F8+2)($t4)
/* 03B0 */ sll    $a0, $a1, 1
/* 03B4 */ lh     $t5, %lo(data_1FC)($t5)
/* 03B8 */ addiu  $t6, $zero, 0xA
/* 03BC */ addu   $v1, $a2, $a0
/* 03C0 */ sb     $t6, 0x3AB($sp)
/* 03C4 */ mflo   $t8
/* 03C8 */ sb     $t8, 0x3AD($sp)
/* 03CC */ addiu  $t6, $sp, 0x350
/* 03D0 */ sh     $t9, 0x396($sp)
/* 03D4 */ sh     $t4, 0x398($sp)
/* 03D8 */ sb     $zero, 0x3A8($sp)
/* 03DC */ sh     $s0, 0x394($sp)
/* 03E0 */ swc1   $f0, 0x37C($sp)
/* 03E4 */ swc1   $f0, 0x380($sp)
/* 03E8 */ swc1   $f0, 0x384($sp)
/* 03EC */ swc1   $f0, 0x370($sp)
/* 03F0 */ swc1   $f0, 0x374($sp)
/* 03F4 */ swc1   $f0, 0x378($sp)
/* 03F8 */ swc1   $f2, 0x388($sp)
/* 03FC */ sw     $t2, 0x390($sp)
/* 0400 */ sb     $zero, 0x3AA($sp)
/* 0404 */ addu   $v0, $a0, $t6
/* 0408 */ sh     $t5, 0x39A($sp)
/* 040C */ lh     $t4, 0x6($v1)
/* 0410 */ lh     $t9, 0x4($v1)
/* 0414 */ lh     $t8, 0x2($v1)
/* 0418 */ lh     $t7, 0x0($v1)
/* 041C */ sh     $t4, 0x4C($v0)
/* 0420 */ sh     $t9, 0x4A($v0)
/* 0424 */ sh     $t8, 0x48($v0)
/* 0428 */ sh     $t7, 0x46($v0)
/* 042C */ lw     $v0, 0x3BC($sp)
/* 0430 */ lui    $at, 0xC01
/* 0434 */ ori    $at, $at, 0x480
/* 0438 */ or     $t5, $v0, $at
/* 043C */ andi   $t6, $t5, 0x1
/* 0440 */ sw     $a3, 0x350($sp)
/* 0444 */ beqz   $t6, .L4C0
/* 0448 */ sw     $t5, 0x3A4($sp)
/* 044C */ lw     $t7, 0x354($sp)
/* 0450 */ lwc1   $f10, 0x37C($sp)
/* 0454 */ lw     $t8, 0x3B8($sp)
/* 0458 */ beql   $t7, $zero, .L494
/* 045C */ lwc1   $f8, 0x37C($sp)
/* 0460 */ lwc1   $f18, 0x18($t7)
/* 0464 */ lwc1   $f6, 0x380($sp)
/* 0468 */ add.s  $f4, $f10, $f18
/* 046C */ lwc1   $f18, 0x384($sp)
/* 0470 */ swc1   $f4, 0x37C($sp)
/* 0474 */ lwc1   $f8, 0x1C($t7)
/* 0478 */ add.s  $f10, $f6, $f8
/* 047C */ swc1   $f10, 0x380($sp)
/* 0480 */ lwc1   $f4, 0x20($t7)
/* 0484 */ add.s  $f6, $f18, $f4
/* 0488 */ b      .L4C0
/* 048C */ swc1   $f6, 0x384($sp)
/* 0490 */ lwc1   $f8, 0x37C($sp)
.L494:
/* 0494 */ lwc1   $f10, 0xC($t8)
/* 0498 */ lwc1   $f4, 0x380($sp)
/* 049C */ add.s  $f18, $f8, $f10
/* 04A0 */ lwc1   $f10, 0x384($sp)
/* 04A4 */ swc1   $f18, 0x37C($sp)
/* 04A8 */ lwc1   $f6, 0x10($t8)
/* 04AC */ add.s  $f8, $f4, $f6
/* 04B0 */ swc1   $f8, 0x380($sp)
/* 04B4 */ lwc1   $f18, 0x14($t8)
/* 04B8 */ add.s  $f4, $f10, $f18
/* 04BC */ swc1   $f4, 0x384($sp)
.L4C0:
/* 04C0 */ bne    $s0, $t3, .L524
/* 04C4 */ nop
/* 04C8 */ lw     $t6, GOT_gDLL_modgfx($gp)
/* 04CC */ lw     $t4, GOT_data($gp)
/* 04D0 */ addiu  $t9, $zero, 0x18
/* 04D4 */ lw     $t6, 0x0($t6)
/* 04D8 */ addiu  $t5, $zero, 0x3E9
/* 04DC */ addiu  $t4, $t4, %lo(data_D4)
/* 04E0 */ sw     $t4, 0x14($sp)
/* 04E4 */ sw     $t5, 0x18($sp)
/* 04E8 */ sw     $t9, 0x10($sp)
/* 04EC */ sw     $zero, 0x1C($sp)
/* 04F0 */ lw     $t7, 0x0($t6)
/* 04F4 */ lw     $a3, GOT_data($gp)
/* 04F8 */ addiu  $a0, $sp, 0x350
/* 04FC */ lw     $t9, 0x8($t7)  # gDLL_modgfx[1]
/* 0500 */ or     $a1, $zero, $zero
/* 0504 */ addiu  $a2, $zero, 0x15
/* 0508 */ jalr   $t9
/* 050C */ addiu  $a3, $a3, %lo(data_0)
/* 0510 */ sll    $v1, $v0, 16
/* 0514 */ sra    $t8, $v1, 16
/* 0518 */ or     $v1, $t8, $zero
/* 051C */ b      .L66C
/* 0520 */ lw     $gp, 0x28($sp)
.L524:
/* 0524 */ beq    $s0, $t2, .L534
/* 0528 */ addiu  $at, $zero, 0x3
/* 052C */ bnel   $s0, $at, .L594
/* 0530 */ addiu  $at, $zero, 0xA
.L534:
/* 0534 */ lw     $t7, GOT_gDLL_modgfx($gp)
/* 0538 */ lw     $t5, GOT_data($gp)
/* 053C */ addiu  $t4, $zero, 0x18
/* 0540 */ lw     $t7, 0x0($t7)
/* 0544 */ addiu  $t6, $zero, 0x23D
/* 0548 */ addiu  $t5, $t5, %lo(data_D4)
/* 054C */ sw     $t5, 0x14($sp)
/* 0550 */ sw     $t6, 0x18($sp)
/* 0554 */ sw     $t4, 0x10($sp)
/* 0558 */ sw     $zero, 0x1C($sp)
/* 055C */ lw     $t9, 0x0($t7)
/* 0560 */ lw     $a3, GOT_data($gp)
/* 0564 */ addiu  $a0, $sp, 0x350
/* 0568 */ lw     $t9, 0x8($t9)  # gDLL_modgfx[1]
/* 056C */ or     $a1, $zero, $zero
/* 0570 */ addiu  $a2, $zero, 0x15
/* 0574 */ jalr   $t9
/* 0578 */ addiu  $a3, $a3, %lo(data_0)
/* 057C */ sll    $v1, $v0, 16
/* 0580 */ sra    $t8, $v1, 16
/* 0584 */ or     $v1, $t8, $zero
/* 0588 */ b      .L66C
/* 058C */ lw     $gp, 0x28($sp)
/* 0590 */ addiu  $at, $zero, 0xA
.L594:
/* 0594 */ beq    $s0, $at, .L5C0
/* 0598 */ addiu  $t4, $zero, 0x18
/* 059C */ addiu  $at, $zero, 0xB
/* 05A0 */ beq    $s0, $at, .L5C0
/* 05A4 */ addiu  $at, $zero, 0xC
/* 05A8 */ beq    $s0, $at, .L5C0
/* 05AC */ addiu  $at, $zero, 0xD
/* 05B0 */ beq    $s0, $at, .L5C0
/* 05B4 */ addiu  $at, $zero, 0xE
/* 05B8 */ bne    $s0, $at, .L618
/* 05BC */ addiu  $t6, $zero, 0xD9
.L5C0:
/* 05C0 */ lw     $t7, GOT_gDLL_modgfx($gp)
/* 05C4 */ lw     $t5, GOT_data($gp)
/* 05C8 */ addiu  $t6, $zero, 0x2E
/* 05CC */ lw     $t7, 0x0($t7)
/* 05D0 */ addiu  $t5, $t5, %lo(data_D4)
/* 05D4 */ sw     $t5, 0x14($sp)
/* 05D8 */ sw     $t6, 0x18($sp)
/* 05DC */ sw     $t4, 0x10($sp)
/* 05E0 */ sw     $zero, 0x1C($sp)
/* 05E4 */ lw     $t9, 0x0($t7)
/* 05E8 */ lw     $a3, GOT_data($gp)
/* 05EC */ addiu  $a0, $sp, 0x350
/* 05F0 */ lw     $t9, 0x8($t9)  # gDLL_modgfx[1]
/* 05F4 */ or     $a1, $zero, $zero
/* 05F8 */ addiu  $a2, $zero, 0x15
/* 05FC */ jalr   $t9
/* 0600 */ addiu  $a3, $a3, %lo(data_0)
/* 0604 */ sll    $v1, $v0, 16
/* 0608 */ sra    $t8, $v1, 16
/* 060C */ or     $v1, $t8, $zero
/* 0610 */ b      .L66C
/* 0614 */ lw     $gp, 0x28($sp)
.L618:
/* 0618 */ lw     $t7, GOT_gDLL_modgfx($gp)
/* 061C */ lw     $t5, GOT_data($gp)
/* 0620 */ addiu  $t4, $zero, 0x18
/* 0624 */ lw     $t7, 0x0($t7)
/* 0628 */ addiu  $t5, $t5, %lo(data_D4)
/* 062C */ sw     $t5, 0x14($sp)
/* 0630 */ sw     $t4, 0x10($sp)
/* 0634 */ sw     $t6, 0x18($sp)
/* 0638 */ sw     $zero, 0x1C($sp)
/* 063C */ lw     $t9, 0x0($t7)
/* 0640 */ lw     $a3, GOT_data($gp)
/* 0644 */ addiu  $a0, $sp, 0x350
/* 0648 */ lw     $t9, 0x8($t9)  # gDLL_modgfx[1]
/* 064C */ or     $a1, $zero, $zero
/* 0650 */ addiu  $a2, $zero, 0x15
/* 0654 */ jalr   $t9
/* 0658 */ addiu  $a3, $a3, %lo(data_0)
/* 065C */ sll    $v1, $v0, 16
/* 0660 */ sra    $t8, $v1, 16
/* 0664 */ or     $v1, $t8, $zero
/* 0668 */ lw     $gp, 0x28($sp)
.L66C:
/* 066C */ or     $v0, $v1, $zero
/* 0670 */ lw     $ra, 0x2C($sp)
/* 0674 */ lw     $s0, 0x24($sp)
/* 0678 */ addiu  $sp, $sp, 0x3B0
/* 067C */ jr     $ra
/* 0680 */ nop
/* 0684 */ nop
/* 0688 */ nop
/* 068C */ nop

dll_rodata
ro_0:
    .word 0x3EB33333  # 0.35f
ro_4:
    .word 0x3C23D70A  # 0.01f
ro_8:
    .word 0x3E4CCCCD  # 0.2f
ro_C:
    .word 0x3EE66666  # 0.45f
ro_10:
    .word 0x3C23D70A  # 0.01f
ro_14:
    .word 0x3EB33333  # 0.35f
ro_18:
    .word 0x3C23D70A  # 0.01f
    .word 0x00000000

dll_data
data_0:
    .word 0x000003E8
    .word 0x00000000
    .word 0x00000362
    .word 0x01F40000
    .word 0x00080000
    .word 0x0362FE0C
    .word 0x0000000F
    .word 0x00000000
    .word 0xFC180000
    .word 0x001F0000
    .word 0xFC9EFE0C
    .word 0x0000000F
    .word 0x0000FC9E
    .word 0x01F40000
    .word 0x00080000
    .word 0x000003E8
    .word 0x00000000
    .word 0x00000000
    .word 0x03E80BB8
    .word 0x0000007F
    .word 0x036201F4
    .word 0x0BB80008
    .word 0x007F0362
    .word 0xFE0C0BB8
    .word 0x000F007F
    .word 0x0000FC18
    .word 0x0BB8001F
    .word 0x007FFC9E
    .word 0xFE0C0BB8
    .word 0x000F007F
    .word 0xFC9E01F4
    .word 0x0BB80008
    .word 0x007F0000
    .word 0x03E80BB8
    .word 0x0000007F
    .word 0x000003E8
    .word 0x17700000
    .word 0x00FF0362
    .word 0x01F41770
    .word 0x000800FF
    .word 0x0362FE0C
    .word 0x1770000F
    .word 0x00FF0000
    .word 0xFC181770
    .word 0x001F00FF
    .word 0xFC9EFE0C
    .word 0x1770000F
    .word 0x00FFFC9E
    .word 0x01F41770
    .word 0x000800FF
    .word 0x000003E8
    .word 0x17700000
    .word 0x00FF0000
data_D4:
    .word 0x00000008
    .word 0x00010000
    .word 0x00070008
    .word 0x00010009
    .word 0x00020001
    .word 0x00080009
    .word 0x0002000A
    .word 0x00030002
    .word 0x0009000A
    .word 0x0003000B
    .word 0x00040003
    .word 0x000A000B
    .word 0x0004000C
    .word 0x00050004
    .word 0x000B000C
    .word 0x0005000D
    .word 0x00060005
    .word 0x000C000D
    .word 0x0007000F
    .word 0x00080007
    .word 0x000E000F
    .word 0x00080010
    .word 0x00090008
    .word 0x000F0010
    .word 0x00090011
    .word 0x000A0009
    .word 0x00100011
    .word 0x000A0012
    .word 0x000B000A
    .word 0x00110012
    .word 0x000B0013
    .word 0x000C000B
    .word 0x00120013
    .word 0x000C0014
    .word 0x000D000C
    .word 0x00130014
    .word 0x00000001
    .word 0x00020003
    .word 0x00040005
    .word 0x00060000
    .word 0x00070008
    .word 0x0009000A
    .word 0x000B000C
    .word 0x000D0000
    .word 0x000E000F
    .word 0x00100011
    .word 0x00120013
    .word 0x00140000
    .word 0x00000001
    .word 0x00020003
    .word 0x00040005
    .word 0x0006000E
    .word 0x000F0010
    .word 0x00110012
    .word 0x00130014
data_1B0:
    .word 0x00000001
    .word 0x00020003
    .word 0x00040005
    .word 0x00060007
    .word 0x00080009
    .word 0x000A000B
    .word 0x000C000D
    .word 0x000E000F
    .word 0x00100011
    .word 0x00120013
    .word 0x00140000
    .word 0x00070008
    .word 0x0009000A
    .word 0x000B000C
    .word 0x000D000E
    .word 0x000F0010
    .word 0x00110012
    .word 0x00130014
data_1F8:
    .word 0x00000024
data_1FC:
    .word 0x00640006
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
