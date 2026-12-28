# DLL 155 (id 0x1033): modgfx51 (effect script for modgfx (DLL 14))
# text 0x620, rodata 0x50, data 0x210, bss 0x0
.include "dll.inc"

dll_header 1, 1, 1
dll_ctor   modgfx51_ctor
dll_dtor   modgfx51_dtor
dll_export modgfx51_start  # 0
dll_header_end

dll_got
got_import gDLL_modgfx, 0x10
dll_gp_relocs
    .word modgfx51_start
dll_data_relocs
dll_got_end

dll_text

glabel modgfx51_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel modgfx51_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# two very long nested yellow energy beams shot forward; variants 0-3 start 30 units up/down/left/right
# export 0
glabel modgfx51_start
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x420
/* 0028 */ sw     $fp, 0x78($sp)
/* 002C */ sw     $s7, 0x70($sp)
/* 0030 */ sw     $s0, 0x54($sp)
/* 0034 */ lw     $s0, 0x434($sp)
/* 0038 */ or     $s7, $a1, $zero
/* 003C */ or     $fp, $a0, $zero
/* 0040 */ sw     $ra, 0x7C($sp)
/* 0044 */ sw     $gp, 0x74($sp)
/* 0048 */ sw     $s6, 0x6C($sp)
/* 004C */ sw     $s5, 0x68($sp)
/* 0050 */ sw     $s4, 0x64($sp)
/* 0054 */ sw     $s3, 0x60($sp)
/* 0058 */ sw     $s2, 0x5C($sp)
/* 005C */ sw     $s1, 0x58($sp)
/* 0060 */ sdc1   $f30, 0x48($sp)
/* 0064 */ sdc1   $f28, 0x40($sp)
/* 0068 */ sdc1   $f26, 0x38($sp)
/* 006C */ sdc1   $f24, 0x30($sp)
/* 0070 */ sdc1   $f22, 0x28($sp)
/* 0074 */ sdc1   $f20, 0x20($sp)
/* 0078 */ sw     $a2, 0x428($sp)
/* 007C */ lw     $at, GOT_ro($gp)
/* 0080 */ mtc1   $zero, $f20
/* 0084 */ or     $s4, $zero, $zero
/* 0088 */ lwc1   $f22, %lo(ro_0)($at)
/* 008C */ lui    $at, 0x3F80
/* 0090 */ mtc1   $at, $f0
/* 0094 */ beqz   $s0, .LA0
/* 0098 */ addiu  $s6, $zero, 0x4
/* 009C */ lwc1   $f0, 0x0($s0)
.LA0:
/* 00A0 */ lw     $at, GOT_ro($gp)
/* 00A4 */ lw     $s3, GOT_data($gp)
/* 00A8 */ lw     $s0, GOT_data($gp)
/* 00AC */ lwc1   $f4, %lo(ro_4)($at)
/* 00B0 */ lui    $at, 0xC01
/* 00B4 */ ori    $at, $at, 0x4C0
/* 00B8 */ or     $ra, $a3, $at
/* 00BC */ lui    $at, 0x4000
/* 00C0 */ mtc1   $at, $f6
/* 00C4 */ lui    $at, 0x3F80
/* 00C8 */ mtc1   $at, $f8
/* 00CC */ lui    $at, 0x41F0
/* 00D0 */ mtc1   $at, $f30
/* 00D4 */ lw     $at, GOT_ro($gp)
/* 00D8 */ mul.s  $f10, $f6, $f8
/* 00DC */ sw     $s7, 0x88($sp)
/* 00E0 */ lwc1   $f28, %lo(ro_8)($at)
/* 00E4 */ lw     $at, GOT_ro($gp)
/* 00E8 */ addiu  $s5, $zero, 0x2
/* 00EC */ addiu  $s2, $sp, 0x3C0
/* 00F0 */ lwc1   $f26, %lo(ro_C)($at)
/* 00F4 */ lw     $at, GOT_ro($gp)
/* 00F8 */ swc1   $f10, 0x8C($sp)
/* 00FC */ addiu  $s1, $zero, 0x15
/* 0100 */ lwc1   $f18, %lo(ro_10)($at)
/* 0104 */ lui    $at, 0xC1F0
/* 0108 */ mtc1   $at, $f16
/* 010C */ lui    $at, 0x4000
/* 0110 */ mtc1   $at, $f14
/* 0114 */ lui    $at, 0x40C0
/* 0118 */ mtc1   $at, $f12
/* 011C */ lui    $at, 0x437F
/* 0120 */ mtc1   $at, $f2
/* 0124 */ addiu  $t5, $zero, 0x2
/* 0128 */ lw     $t4, 0x428($sp)
/* 012C */ addiu  $t3, $zero, 0x3
/* 0130 */ addiu  $t2, $zero, 0x4000
/* 0134 */ addiu  $t1, $zero, 0x1
/* 0138 */ addiu  $t0, $sp, 0xC0
/* 013C */ addiu  $s3, $s3, %lo(data_1F8)
/* 0140 */ addiu  $s0, $s0, %lo(data_1B0)
/* 0144 */ add.s  $f24, $f4, $f0
.L148:
/* 0148 */ addiu  $at, $zero, 0x1
/* 014C */ bne    $s4, $at, .L15C
/* 0150 */ or     $v0, $sp, $zero
/* 0154 */ lw     $at, GOT_ro($gp)
/* 0158 */ lwc1   $f22, %lo(ro_14)($at)
.L15C:
/* 015C */ sb     $zero, 0xD6($sp)
/* 0160 */ sh     $s1, 0xD4($sp)
/* 0164 */ sw     $s0, 0xD0($sp)
/* 0168 */ sw     $s6, 0xC0($sp)
/* 016C */ swc1   $f20, 0xC4($sp)
/* 0170 */ swc1   $f20, 0xC8($sp)
/* 0174 */ swc1   $f20, 0xCC($sp)
/* 0178 */ addiu  $t6, $zero, 0x80
/* 017C */ sb     $zero, 0xEE($v0)
/* 0180 */ sh     $s1, 0xEC($v0)
/* 0184 */ sw     $s0, 0xE8($v0)
/* 0188 */ sw     $t6, 0xD8($v0)
/* 018C */ swc1   $f20, 0xDC($v0)
/* 0190 */ lh     $t7, 0x2($fp)
/* 0194 */ lui    $at, 0x467C
/* 0198 */ addiu  $v0, $v0, 0xF0
/* 019C */ mtc1   $t7, $f4
/* 01A0 */ lui    $t9, 0x40
/* 01A4 */ cvt.s.w $f6, $f4
/* 01A8 */ mtc1   $at, $f4
/* 01AC */ lw     $at, GOT_ro($gp)
/* 01B0 */ swc1   $f6, -0x10($v0)
/* 01B4 */ lh     $t8, 0x0($fp)
/* 01B8 */ mtc1   $t8, $f8
/* 01BC */ nop
/* 01C0 */ cvt.s.w $f10, $f8
/* 01C4 */ lwc1   $f8, %lo(ro_18)($at)
/* 01C8 */ lui    $at, 0x3F80
/* 01CC */ sub.s  $f6, $f10, $f4
/* 01D0 */ mtc1   $at, $f4
/* 01D4 */ add.s  $f10, $f6, $f8
/* 01D8 */ mul.s  $f0, $f22, $f4
/* 01DC */ bnez   $s4, .L220
/* 01E0 */ swc1   $f10, -0xC($v0)
/* 01E4 */ sb     $zero, 0x16($v0)
/* 01E8 */ sh     $s1, 0x14($v0)
/* 01EC */ sw     $s0, 0x10($v0)
/* 01F0 */ bne    $s7, $s6, .L20C
/* 01F4 */ sw     $s5, 0x0($v0)
/* 01F8 */ swc1   $f28, 0x4($v0)
/* 01FC */ swc1   $f28, 0x8($v0)
/* 0200 */ swc1   $f24, 0xC($v0)
/* 0204 */ b      .L274
/* 0208 */ addiu  $v0, $v0, 0x18
.L20C:
/* 020C */ swc1   $f18, 0x4($v0)
/* 0210 */ swc1   $f18, 0x8($v0)
/* 0214 */ swc1   $f24, 0xC($v0)
/* 0218 */ b      .L274
/* 021C */ addiu  $v0, $v0, 0x18
.L220:
/* 0220 */ sb     $zero, 0x16($v0)
/* 0224 */ sh     $s1, 0x14($v0)
/* 0228 */ sw     $s0, 0x10($v0)
/* 022C */ bne    $s7, $s6, .L254
/* 0230 */ sw     $s5, 0x0($v0)
/* 0234 */ lw     $at, GOT_ro($gp)
/* 0238 */ lwc1   $f6, %lo(ro_1C)($at)
/* 023C */ lw     $at, GOT_ro($gp)
/* 0240 */ swc1   $f6, 0x4($v0)
/* 0244 */ lwc1   $f8, %lo(ro_20)($at)
/* 0248 */ swc1   $f24, 0xC($v0)
/* 024C */ b      .L270
/* 0250 */ swc1   $f8, 0x8($v0)
.L254:
/* 0254 */ lw     $at, GOT_ro($gp)
/* 0258 */ lwc1   $f10, %lo(ro_24)($at)
/* 025C */ lw     $at, GOT_ro($gp)
/* 0260 */ swc1   $f10, 0x4($v0)
/* 0264 */ lwc1   $f4, %lo(ro_28)($at)
/* 0268 */ swc1   $f24, 0xC($v0)
/* 026C */ swc1   $f4, 0x8($v0)
.L270:
/* 0270 */ addiu  $v0, $v0, 0x18
.L274:
/* 0274 */ sb     $zero, 0x16($v0)
/* 0278 */ sh     $zero, 0x14($v0)
/* 027C */ sw     $zero, 0x10($v0)
/* 0280 */ sw     $t9, 0x0($v0)
/* 0284 */ lw     $t6, 0x88($sp)
/* 0288 */ sltiu  $at, $t6, 0x5
/* 028C */ beql   $at, $zero, .L300
/* 0290 */ lui    $at, 0x4396
/* 0294 */ lw     $at, GOT_ro($gp)
/* 0298 */ sll    $t6, $t6, 2
/* 029C */ addu   $at, $at, $t6
/* 02A0 */ lw     $t6, %lo(jtbl_2C)($at)
/* 02A4 */ addu   $t6, $t6, $gp
/* 02A8 */ jr     $t6
/* 02AC */ nop
.L2B0:
/* 02B0 */ swc1   $f20, 0x4($v0)
/* 02B4 */ swc1   $f30, 0x8($v0)
/* 02B8 */ b      .L2FC
/* 02BC */ swc1   $f20, 0xC($v0)
.L2C0:
/* 02C0 */ swc1   $f20, 0x4($v0)
/* 02C4 */ swc1   $f16, 0x8($v0)
/* 02C8 */ b      .L2FC
/* 02CC */ swc1   $f20, 0xC($v0)
.L2D0:
/* 02D0 */ swc1   $f30, 0x4($v0)
/* 02D4 */ swc1   $f20, 0x8($v0)
/* 02D8 */ b      .L2FC
/* 02DC */ swc1   $f20, 0xC($v0)
.L2E0:
/* 02E0 */ swc1   $f16, 0x4($v0)
/* 02E4 */ swc1   $f20, 0x8($v0)
/* 02E8 */ b      .L2FC
/* 02EC */ swc1   $f20, 0xC($v0)
.L2F0:
/* 02F0 */ swc1   $f20, 0x4($v0)
/* 02F4 */ swc1   $f26, 0x8($v0)
/* 02F8 */ swc1   $f20, 0xC($v0)
.L2FC:
/* 02FC */ lui    $at, 0x4396
.L300:
/* 0300 */ mtc1   $at, $f6
/* 0304 */ sb     $t1, 0x2E($v0)
/* 0308 */ sh     $s1, 0x2C($v0)
/* 030C */ sw     $s0, 0x28($v0)
/* 0310 */ sw     $s6, 0x18($v0)
/* 0314 */ swc1   $f2, 0x1C($v0)
/* 0318 */ swc1   $f20, 0x20($v0)
/* 031C */ swc1   $f20, 0x24($v0)
/* 0320 */ sb     $t1, 0x46($v0)
/* 0324 */ sh     $s1, 0x44($v0)
/* 0328 */ sw     $s0, 0x40($v0)
/* 032C */ sw     $s5, 0x30($v0)
/* 0330 */ swc1   $f12, 0x34($v0)
/* 0334 */ swc1   $f12, 0x38($v0)
/* 0338 */ sb     $t1, 0x5E($v0)
/* 033C */ sh     $s1, 0x5C($v0)
/* 0340 */ sw     $s0, 0x58($v0)
/* 0344 */ sw     $t2, 0x48($v0)
/* 0348 */ swc1   $f6, 0x3C($v0)
/* 034C */ lwc1   $f8, 0x8C($sp)
/* 0350 */ addiu  $v0, $v0, 0xD8
/* 0354 */ subu   $t6, $v0, $t0
/* 0358 */ lw     $at, GOT_ro($gp)
/* 035C */ swc1   $f0, -0x88($v0)
/* 0360 */ swc1   $f20, -0x84($v0)
/* 0364 */ sb     $t5, -0x62($v0)
/* 0368 */ sh     $s1, -0x64($v0)
/* 036C */ sw     $s0, -0x68($v0)
/* 0370 */ sw     $s6, -0x78($v0)
/* 0374 */ swc1   $f2, -0x74($v0)
/* 0378 */ swc1   $f20, -0x70($v0)
/* 037C */ swc1   $f20, -0x6C($v0)
/* 0380 */ sb     $t5, -0x4A($v0)
/* 0384 */ sh     $s1, -0x4C($v0)
/* 0388 */ sw     $s0, -0x50($v0)
/* 038C */ sw     $t2, -0x60($v0)
/* 0390 */ swc1   $f14, -0x5C($v0)
/* 0394 */ swc1   $f22, -0x58($v0)
/* 0398 */ swc1   $f20, -0x54($v0)
/* 039C */ sb     $t3, -0x32($v0)
/* 03A0 */ sh     $s1, -0x34($v0)
/* 03A4 */ sw     $s0, -0x38($v0)
/* 03A8 */ sw     $t2, -0x48($v0)
/* 03AC */ swc1   $f14, -0x44($v0)
/* 03B0 */ swc1   $f22, -0x40($v0)
/* 03B4 */ swc1   $f20, -0x3C($v0)
/* 03B8 */ sb     $t3, -0x1A($v0)
/* 03BC */ sh     $s1, -0x1C($v0)
/* 03C0 */ sw     $s0, -0x20($v0)
/* 03C4 */ sw     $s6, -0x30($v0)
/* 03C8 */ swc1   $f20, -0x2C($v0)
/* 03CC */ swc1   $f20, -0x28($v0)
/* 03D0 */ swc1   $f20, -0x24($v0)
/* 03D4 */ sb     $t3, -0x2($v0)
/* 03D8 */ sh     $s1, -0x4($v0)
/* 03DC */ sw     $s0, -0x8($v0)
/* 03E0 */ sw     $s5, -0x18($v0)
/* 03E4 */ swc1   $f26, -0x14($v0)
/* 03E8 */ swc1   $f26, -0x10($v0)
/* 03EC */ swc1   $f26, -0xC($v0)
/* 03F0 */ swc1   $f8, -0x8C($v0)
/* 03F4 */ lwc1   $f10, %lo(ro_40)($at)
/* 03F8 */ addiu  $at, $zero, 0x18
/* 03FC */ div    $zero, $t6, $at
/* 0400 */ addiu  $t8, $zero, 0xE
/* 0404 */ addiu  $t9, $zero, 0x28
/* 0408 */ sb     $t8, 0x419($sp)
/* 040C */ sb     $t9, 0x41B($sp)
/* 0410 */ lw     $t9, GOT_data($gp)
/* 0414 */ lw     $t8, GOT_data($gp)
/* 0418 */ lw     $t6, GOT_data($gp)
/* 041C */ addiu  $a1, $zero, 0x3
/* 0420 */ lh     $t9, %lo(data_1F8+2)($t9)
/* 0424 */ lh     $t8, %lo(data_1F8)($t8)
/* 0428 */ lh     $t6, %lo(data_1FC)($t6)
/* 042C */ addiu  $t7, $zero, 0x7
/* 0430 */ sll    $a0, $a1, 1
/* 0434 */ sw     $t7, 0x3FC($sp)
/* 0438 */ addu   $v1, $s3, $a0
/* 043C */ mflo   $t7
/* 0440 */ sb     $t7, 0x41D($sp)
/* 0444 */ sh     $t9, 0x408($sp)
/* 0448 */ sh     $t8, 0x406($sp)
/* 044C */ sh     $t6, 0x40A($sp)
/* 0450 */ lh     $t7, 0x0($v1)
/* 0454 */ sb     $zero, 0x418($sp)
/* 0458 */ sw     $fp, 0x3C4($sp)
/* 045C */ sh     $s7, 0x404($sp)
/* 0460 */ swc1   $f20, 0x3EC($sp)
/* 0464 */ swc1   $f20, 0x3F0($sp)
/* 0468 */ swc1   $f20, 0x3F4($sp)
/* 046C */ swc1   $f20, 0x3E0($sp)
/* 0470 */ swc1   $f20, 0x3E4($sp)
/* 0474 */ swc1   $f20, 0x3E8($sp)
/* 0478 */ sw     $s5, 0x400($sp)
/* 047C */ sb     $zero, 0x41A($sp)
/* 0480 */ addu   $v0, $s2, $a0
/* 0484 */ swc1   $f10, 0x3F8($sp)
/* 0488 */ lh     $t6, 0x6($v1)
/* 048C */ lh     $t8, 0x2($v1)
/* 0490 */ lh     $t9, 0x4($v1)
/* 0494 */ sh     $t7, 0x46($v0)
/* 0498 */ andi   $t7, $ra, 0x1
/* 049C */ sh     $t6, 0x4C($v0)
/* 04A0 */ sh     $t8, 0x48($v0)
/* 04A4 */ sh     $t9, 0x4A($v0)
/* 04A8 */ sw     $t0, 0x3C0($sp)
/* 04AC */ beqz   $t7, .L524
/* 04B0 */ sw     $ra, 0x414($sp)
/* 04B4 */ lw     $t8, 0x3C4($sp)
/* 04B8 */ lwc1   $f4, 0x3EC($sp)
/* 04BC */ lwc1   $f6, 0x3EC($sp)
/* 04C0 */ beql   $t8, $zero, .L4FC
/* 04C4 */ lwc1   $f8, 0xC($t4)
/* 04C8 */ lwc1   $f6, 0x18($t8)
/* 04CC */ lwc1   $f10, 0x3F0($sp)
/* 04D0 */ add.s  $f8, $f4, $f6
/* 04D4 */ swc1   $f8, 0x3EC($sp)
/* 04D8 */ lwc1   $f4, 0x1C($t8)
/* 04DC */ lwc1   $f8, 0x3F4($sp)
/* 04E0 */ add.s  $f6, $f10, $f4
/* 04E4 */ swc1   $f6, 0x3F0($sp)
/* 04E8 */ lwc1   $f10, 0x20($t8)
/* 04EC */ add.s  $f4, $f8, $f10
/* 04F0 */ b      .L524
/* 04F4 */ swc1   $f4, 0x3F4($sp)
/* 04F8 */ lwc1   $f8, 0xC($t4)
.L4FC:
/* 04FC */ lwc1   $f4, 0x3F0($sp)
/* 0500 */ add.s  $f10, $f6, $f8
/* 0504 */ swc1   $f10, 0x3EC($sp)
/* 0508 */ lwc1   $f6, 0x10($t4)
/* 050C */ lwc1   $f10, 0x3F4($sp)
/* 0510 */ add.s  $f8, $f4, $f6
/* 0514 */ swc1   $f8, 0x3F0($sp)
/* 0518 */ lwc1   $f4, 0x14($t4)
/* 051C */ add.s  $f6, $f10, $f4
/* 0520 */ swc1   $f6, 0x3F4($sp)
.L524:
/* 0524 */ lw     $t8, GOT_gDLL_modgfx($gp)
/* 0528 */ lw     $t6, GOT_data($gp)
/* 052C */ addiu  $t9, $zero, 0x18
/* 0530 */ lw     $t8, 0x0($t8)
/* 0534 */ addiu  $t7, $zero, 0xD9
/* 0538 */ addiu  $t6, $t6, %lo(data_D4)
/* 053C */ sw     $t6, 0x14($sp)
/* 0540 */ sw     $t7, 0x18($sp)
/* 0544 */ sw     $t9, 0x10($sp)
/* 0548 */ sw     $zero, 0x1C($sp)
/* 054C */ sw     $ra, 0x90($sp)
/* 0550 */ lw     $t9, 0x0($t8)
/* 0554 */ lw     $a3, GOT_data($gp)
/* 0558 */ or     $a0, $s2, $zero
/* 055C */ lw     $t9, 0x8($t9)  # gDLL_modgfx[1]
/* 0560 */ or     $a1, $zero, $zero
/* 0564 */ or     $a2, $s1, $zero
/* 0568 */ jalr   $t9
/* 056C */ addiu  $a3, $a3, %lo(data_0)
/* 0570 */ lui    $at, 0x437F
/* 0574 */ mtc1   $at, $f2
/* 0578 */ lui    $at, 0x40C0
/* 057C */ mtc1   $at, $f12
/* 0580 */ lui    $at, 0x4000
/* 0584 */ lw     $gp, 0x74($sp)
/* 0588 */ mtc1   $at, $f14
/* 058C */ lui    $at, 0xC1F0
/* 0590 */ mtc1   $at, $f16
/* 0594 */ lw     $at, GOT_ro($gp)
/* 0598 */ addiu  $s4, $s4, 0x1
/* 059C */ sll    $v1, $v0, 16
/* 05A0 */ sra    $t6, $v1, 16
/* 05A4 */ addiu  $t0, $sp, 0xC0
/* 05A8 */ addiu  $t1, $zero, 0x1
/* 05AC */ addiu  $t2, $zero, 0x4000
/* 05B0 */ addiu  $t3, $zero, 0x3
/* 05B4 */ lw     $t4, 0x428($sp)
/* 05B8 */ addiu  $t5, $zero, 0x2
/* 05BC */ lw     $ra, 0x90($sp)
/* 05C0 */ bne    $s4, $s5, .L148
/* 05C4 */ lwc1   $f18, %lo(ro_44)($at)
/* 05C8 */ or     $v0, $t6, $zero
/* 05CC */ lw     $ra, 0x7C($sp)
/* 05D0 */ ldc1   $f20, 0x20($sp)
/* 05D4 */ ldc1   $f22, 0x28($sp)
/* 05D8 */ ldc1   $f24, 0x30($sp)
/* 05DC */ ldc1   $f26, 0x38($sp)
/* 05E0 */ ldc1   $f28, 0x40($sp)
/* 05E4 */ ldc1   $f30, 0x48($sp)
/* 05E8 */ lw     $s0, 0x54($sp)
/* 05EC */ lw     $s1, 0x58($sp)
/* 05F0 */ lw     $s2, 0x5C($sp)
/* 05F4 */ lw     $s3, 0x60($sp)
/* 05F8 */ lw     $s4, 0x64($sp)
/* 05FC */ lw     $s5, 0x68($sp)
/* 0600 */ lw     $s6, 0x6C($sp)
/* 0604 */ lw     $s7, 0x70($sp)
/* 0608 */ lw     $fp, 0x78($sp)
/* 060C */ jr     $ra
/* 0610 */ addiu  $sp, $sp, 0x420
/* 0614 */ nop
/* 0618 */ nop
/* 061C */ nop

dll_rodata
ro_0:
    .word 0xBFD9999A  # -1.7f
ro_4:
    .word 0x3C23D70A  # 0.01f
ro_8:
    .word 0x3D19999A  # 0.0375f
ro_C:
    .word 0x3DCCCCCD  # 0.1f
ro_10:
    .word 0x3C4CCCCD  # 0.0125f
ro_14:
    .word 0xC0866666  # -4.2f
ro_18:
    .word 0x467FFC00  # 16383f
ro_1C:
    .word 0x3CF5C28F  # 0.03f
ro_20:
    .word 0x3CF5C28F  # 0.03f
ro_24:
    .word 0x3C23D70A  # 0.01f
ro_28:
    .word 0x3C23D70A  # 0.01f
jtbl_2C:
    .gpword .L2B0
    .gpword .L2C0
    .gpword .L2D0
    .gpword .L2E0
    .gpword .L2F0
ro_40:
    .word 0x40CCCCCD  # 6.4f
ro_44:
    .word 0x3C4CCCCD  # 0.0125f
    .word 0x00000000
    .word 0x00000000

dll_data
data_0:
    .word 0x000003E8
    .word 0x00000000
    .word 0x00000362
    .word 0x01F40000
    .word 0x00100000
    .word 0x0362FE0C
    .word 0x0000001F
    .word 0x00000000
    .word 0xFC180000
    .word 0x002F0000
    .word 0xFC9EFE0C
    .word 0x0000001F
    .word 0x0000FC9E
    .word 0x01F40000
    .word 0x00100000
    .word 0x000003E8
    .word 0x00000000
    .word 0x00000000
    .word 0x03E80BB8
    .word 0x0000007F
    .word 0x036201F4
    .word 0x0BB80010
    .word 0x007F0362
    .word 0xFE0C0BB8
    .word 0x001F007F
    .word 0x0000FC18
    .word 0x0BB8002F
    .word 0x007FFC9E
    .word 0xFE0C0BB8
    .word 0x001F007F
    .word 0xFC9E01F4
    .word 0x0BB80010
    .word 0x007F0000
    .word 0x03E80BB8
    .word 0x0000007F
    .word 0x000003E8
    .word 0x17700000
    .word 0x00FF0362
    .word 0x01F41770
    .word 0x001000FF
    .word 0x0362FE0C
    .word 0x1770001F
    .word 0x00FF0000
    .word 0xFC181770
    .word 0x002F00FF
    .word 0xFC9EFE0C
    .word 0x1770001F
    .word 0x00FFFC9E
    .word 0x01F41770
    .word 0x001000FF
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
    .word 0x0000002E
data_1FC:
    .word 0x00640010
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
