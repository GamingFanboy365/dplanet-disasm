# DLL 156 (id 0x1034): modgfx52 (effect script for modgfx (DLL 14))
# text 0x580, rodata 0x20, data 0x1F0, bss 0x0
.include "dll.inc"

dll_header 1, 1, 1
dll_ctor   modgfx52_ctor
dll_dtor   modgfx52_dtor
dll_export modgfx52_start  # 0
dll_header_end

dll_got
got_import gDLL_modgfx, 0x10
dll_gp_relocs
    .word modgfx52_start
dll_data_relocs
dll_got_end

dll_text

glabel modgfx52_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel modgfx52_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# flame of a fireball: turning fire tube, size and spin from the given record, about 300 ticks
# export 0
glabel modgfx52_start
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x3A8
/* 0028 */ lw     $t1, GOT_data($gp)
/* 002C */ mtc1   $zero, $f0
/* 0030 */ sw     $ra, 0x2C($sp)
/* 0034 */ sw     $gp, 0x28($sp)
/* 0038 */ sw     $a0, 0x3A8($sp)
/* 003C */ sw     $a1, 0x3AC($sp)
/* 0040 */ sw     $a3, 0x3B4($sp)
/* 0044 */ addiu  $t1, $t1, %lo(data_1B0)
/* 0048 */ lw     $t9, GOT_data($gp)
/* 004C */ addiu  $t6, $zero, 0x15
/* 0050 */ addiu  $t7, $zero, 0x4
/* 0054 */ addiu  $t8, $zero, 0xE
/* 0058 */ addiu  $t5, $zero, 0x2
/* 005C */ addiu  $t9, $t9, %lo(data_194)
/* 0060 */ sb     $zero, 0x5E($sp)
/* 0064 */ sh     $t6, 0x5C($sp)
/* 0068 */ sw     $t1, 0x58($sp)
/* 006C */ sw     $t7, 0x48($sp)
/* 0070 */ swc1   $f0, 0x4C($sp)
/* 0074 */ swc1   $f0, 0x50($sp)
/* 0078 */ swc1   $f0, 0x54($sp)
/* 007C */ sb     $zero, 0x76($sp)
/* 0080 */ sh     $t8, 0x74($sp)
/* 0084 */ sw     $t9, 0x70($sp)
/* 0088 */ beqz   $a2, .L104
/* 008C */ sw     $t5, 0x60($sp)
/* 0090 */ lh     $t6, 0x4($a2)
/* 0094 */ lw     $at, GOT_ro($gp)
/* 0098 */ mtc1   $t6, $f4
/* 009C */ lwc1   $f2, %lo(ro_0)($at)
/* 00A0 */ lw     $at, GOT_ro($gp)
/* 00A4 */ cvt.s.w $f6, $f4
/* 00A8 */ lwc1   $f12, %lo(ro_4)($at)
/* 00AC */ lw     $at, GOT_ro($gp)
/* 00B0 */ mul.s  $f8, $f6, $f2
/* 00B4 */ lwc1   $f14, %lo(ro_8)($at)
/* 00B8 */ mul.s  $f10, $f8, $f12
/* 00BC */ swc1   $f10, 0x64($sp)
/* 00C0 */ lh     $t7, 0x0($a2)
/* 00C4 */ mtc1   $t7, $f16
/* 00C8 */ nop
/* 00CC */ cvt.s.w $f18, $f16
/* 00D0 */ mul.s  $f4, $f18, $f14
/* 00D4 */ nop
/* 00D8 */ mul.s  $f6, $f4, $f12
/* 00DC */ swc1   $f6, 0x68($sp)
/* 00E0 */ lh     $t8, 0x4($a2)
/* 00E4 */ mtc1   $t8, $f8
/* 00E8 */ nop
/* 00EC */ cvt.s.w $f10, $f8
/* 00F0 */ mul.s  $f16, $f10, $f2
/* 00F4 */ nop
/* 00F8 */ mul.s  $f18, $f16, $f12
/* 00FC */ b      .L128
/* 0100 */ swc1   $f18, 0x6C($sp)
.L104:
/* 0104 */ lw     $at, GOT_ro($gp)
/* 0108 */ lwc1   $f2, %lo(ro_C)($at)
/* 010C */ lw     $at, GOT_ro($gp)
/* 0110 */ swc1   $f2, 0x64($sp)
/* 0114 */ lwc1   $f14, %lo(ro_10)($at)
/* 0118 */ lw     $at, GOT_ro($gp)
/* 011C */ swc1   $f2, 0x6C($sp)
/* 0120 */ swc1   $f14, 0x68($sp)
/* 0124 */ lwc1   $f12, %lo(ro_14)($at)
.L128:
/* 0128 */ lw     $t3, GOT_data($gp)
/* 012C */ addiu  $v0, $sp, 0x78
/* 0130 */ addiu  $a0, $zero, 0x7
/* 0134 */ addiu  $t9, $zero, 0x2
/* 0138 */ addiu  $t3, $t3, %lo(data_174)
/* 013C */ sb     $zero, 0x16($v0)
/* 0140 */ sh     $a0, 0x14($v0)
/* 0144 */ sw     $t3, 0x10($v0)
/* 0148 */ beqz   $a2, .L1BC
/* 014C */ sw     $t9, 0x0($v0)
/* 0150 */ lh     $t5, 0x4($a2)
/* 0154 */ lw     $at, GOT_ro($gp)
/* 0158 */ mtc1   $t5, $f4
/* 015C */ nop
/* 0160 */ cvt.s.w $f6, $f4
/* 0164 */ mul.s  $f8, $f6, $f2
/* 0168 */ nop
/* 016C */ mul.s  $f10, $f8, $f12
/* 0170 */ swc1   $f10, 0x4($v0)
/* 0174 */ lh     $t6, 0x0($a2)
/* 0178 */ lwc1   $f4, %lo(ro_18)($at)
/* 017C */ mtc1   $t6, $f16
/* 0180 */ nop
/* 0184 */ cvt.s.w $f18, $f16
/* 0188 */ mul.s  $f6, $f18, $f4
/* 018C */ nop
/* 0190 */ mul.s  $f8, $f6, $f12
/* 0194 */ swc1   $f8, 0x8($v0)
/* 0198 */ lh     $t7, 0x4($a2)
/* 019C */ mtc1   $t7, $f10
/* 01A0 */ nop
/* 01A4 */ cvt.s.w $f16, $f10
/* 01A8 */ mul.s  $f18, $f16, $f2
/* 01AC */ nop
/* 01B0 */ mul.s  $f4, $f18, $f12
/* 01B4 */ b      .L1C8
/* 01B8 */ swc1   $f4, 0xC($v0)
.L1BC:
/* 01BC */ swc1   $f2, 0x4($v0)
/* 01C0 */ swc1   $f14, 0x8($v0)
/* 01C4 */ swc1   $f2, 0xC($v0)
.L1C8:
/* 01C8 */ lw     $t4, GOT_data($gp)
/* 01CC */ lui    $at, 0x437F
/* 01D0 */ mtc1   $at, $f2
/* 01D4 */ addiu  $v1, $zero, 0x1
/* 01D8 */ addiu  $a1, $zero, 0x4
/* 01DC */ addiu  $a3, $zero, 0x15
/* 01E0 */ addiu  $t0, $zero, 0x100
/* 01E4 */ addiu  $t4, $t4, %lo(data_184)
/* 01E8 */ sb     $v1, 0x2E($v0)
/* 01EC */ sh     $a0, 0x2C($v0)
/* 01F0 */ sw     $t3, 0x28($v0)
/* 01F4 */ sw     $a1, 0x18($v0)
/* 01F8 */ swc1   $f0, 0x20($v0)
/* 01FC */ swc1   $f0, 0x24($v0)
/* 0200 */ sb     $v1, 0x46($v0)
/* 0204 */ sh     $a0, 0x44($v0)
/* 0208 */ sw     $t4, 0x40($v0)
/* 020C */ sw     $a1, 0x30($v0)
/* 0210 */ swc1   $f0, 0x38($v0)
/* 0214 */ swc1   $f0, 0x3C($v0)
/* 0218 */ addiu  $v0, $v0, 0x48
/* 021C */ sb     $v1, 0x16($v0)
/* 0220 */ sh     $a3, 0x14($v0)
/* 0224 */ sw     $t1, 0x10($v0)
/* 0228 */ sw     $t0, 0x0($v0)
/* 022C */ swc1   $f0, 0x4($v0)
/* 0230 */ swc1   $f0, 0x8($v0)
/* 0234 */ swc1   $f2, -0x2C($v0)
/* 0238 */ beqz   $a2, .L260
/* 023C */ swc1   $f2, -0x14($v0)
/* 0240 */ lh     $t8, 0x2($a2)
/* 0244 */ lui    $at, 0x4120
/* 0248 */ mtc1   $at, $f12
/* 024C */ mtc1   $t8, $f6
/* 0250 */ nop
/* 0254 */ cvt.s.w $f8, $f6
/* 0258 */ b      .L270
/* 025C */ swc1   $f8, 0xC($v0)
.L260:
/* 0260 */ lui    $at, 0x4120
/* 0264 */ mtc1   $at, $f12
/* 0268 */ nop
/* 026C */ swc1   $f12, 0xC($v0)
.L270:
/* 0270 */ lui    $at, 0x3F80
/* 0274 */ mtc1   $at, $f2
/* 0278 */ lui    $at, 0x40A0
/* 027C */ mtc1   $at, $f14
/* 0280 */ addiu  $v1, $zero, 0x2
/* 0284 */ lui    $t2, 0x180
/* 0288 */ addiu  $t9, $zero, 0x3A
/* 028C */ sb     $v1, 0x2E($v0)
/* 0290 */ sh     $t9, 0x2C($v0)
/* 0294 */ sw     $zero, 0x28($v0)
/* 0298 */ sw     $t2, 0x18($v0)
/* 029C */ swc1   $f0, 0x20($v0)
/* 02A0 */ addiu  $v0, $v0, 0x30
/* 02A4 */ sb     $v1, 0x16($v0)
/* 02A8 */ sh     $a3, 0x14($v0)
/* 02AC */ sw     $t1, 0x10($v0)
/* 02B0 */ sw     $t0, 0x0($v0)
/* 02B4 */ swc1   $f0, 0x4($v0)
/* 02B8 */ swc1   $f0, 0x8($v0)
/* 02BC */ swc1   $f2, -0x14($v0)
/* 02C0 */ beqz   $a2, .L2E0
/* 02C4 */ swc1   $f14, -0xC($v0)
/* 02C8 */ lh     $t5, 0x2($a2)
/* 02CC */ mtc1   $t5, $f10
/* 02D0 */ nop
/* 02D4 */ cvt.s.w $f16, $f10
/* 02D8 */ b      .L2E4
/* 02DC */ swc1   $f16, 0xC($v0)
.L2E0:
/* 02E0 */ swc1   $f12, 0xC($v0)
.L2E4:
/* 02E4 */ addiu  $v1, $zero, 0x3
/* 02E8 */ addiu  $t6, $zero, 0x3B8
/* 02EC */ sb     $v1, 0x2E($v0)
/* 02F0 */ sh     $t6, 0x2C($v0)
/* 02F4 */ sw     $zero, 0x28($v0)
/* 02F8 */ sw     $t2, 0x18($v0)
/* 02FC */ swc1   $f2, 0x1C($v0)
/* 0300 */ swc1   $f0, 0x20($v0)
/* 0304 */ swc1   $f14, 0x24($v0)
/* 0308 */ addiu  $v0, $v0, 0x30
/* 030C */ sb     $v1, 0x16($v0)
/* 0310 */ sh     $a3, 0x14($v0)
/* 0314 */ sw     $t1, 0x10($v0)
/* 0318 */ sw     $t0, 0x0($v0)
/* 031C */ swc1   $f0, 0x4($v0)
/* 0320 */ beqz   $a2, .L340
/* 0324 */ swc1   $f0, 0x8($v0)
/* 0328 */ lh     $t7, 0x2($a2)
/* 032C */ mtc1   $t7, $f18
/* 0330 */ nop
/* 0334 */ cvt.s.w $f4, $f18
/* 0338 */ b      .L344
/* 033C */ swc1   $f4, 0xC($v0)
.L340:
/* 0340 */ swc1   $f12, 0xC($v0)
.L344:
/* 0344 */ addiu  $v1, $zero, 0x5
/* 0348 */ lui    $at, 0x4000
/* 034C */ mtc1   $at, $f6
/* 0350 */ addiu  $t8, $zero, 0x4
/* 0354 */ addiu  $t9, $zero, 0x1000
/* 0358 */ sb     $t8, 0x2E($v0)
/* 035C */ sw     $t9, 0x18($v0)
/* 0360 */ sb     $v1, 0x46($v0)
/* 0364 */ sh     $a0, 0x44($v0)
/* 0368 */ sw     $a1, 0x30($v0)
/* 036C */ sb     $v1, 0x5E($v0)
/* 0370 */ sh     $a0, 0x5C($v0)
/* 0374 */ sw     $a1, 0x48($v0)
/* 0378 */ sb     $v1, 0x76($v0)
/* 037C */ sh     $zero, 0x2C($v0)
/* 0380 */ sw     $zero, 0x28($v0)
/* 0384 */ swc1   $f0, 0x20($v0)
/* 0388 */ swc1   $f0, 0x24($v0)
/* 038C */ sw     $t3, 0x40($v0)
/* 0390 */ swc1   $f0, 0x34($v0)
/* 0394 */ swc1   $f0, 0x38($v0)
/* 0398 */ swc1   $f0, 0x3C($v0)
/* 039C */ sw     $t4, 0x58($v0)
/* 03A0 */ swc1   $f0, 0x4C($v0)
/* 03A4 */ swc1   $f0, 0x50($v0)
/* 03A8 */ swc1   $f0, 0x54($v0)
/* 03AC */ sh     $a3, 0x74($v0)
/* 03B0 */ sw     $t1, 0x70($v0)
/* 03B4 */ sw     $t0, 0x60($v0)
/* 03B8 */ swc1   $f0, 0x64($v0)
/* 03BC */ swc1   $f0, 0x68($v0)
/* 03C0 */ swc1   $f12, 0x6C($v0)
/* 03C4 */ swc1   $f6, 0x1C($v0)
/* 03C8 */ lw     $t6, 0x3AC($sp)
/* 03CC */ addiu  $t7, $zero, 0x2
/* 03D0 */ addiu  $t8, $zero, 0x7
/* 03D4 */ sh     $t6, 0x38C($sp)
/* 03D8 */ addiu  $t9, $zero, 0xE
/* 03DC */ addiu  $t6, $zero, 0xE
/* 03E0 */ lw     $t5, 0x3A8($sp)
/* 03E4 */ sw     $t7, 0x388($sp)
/* 03E8 */ sw     $t8, 0x384($sp)
/* 03EC */ sb     $t9, 0x3A1($sp)
/* 03F0 */ sb     $t6, 0x3A5($sp)
/* 03F4 */ lw     $t6, GOT_data($gp)
/* 03F8 */ lw     $t9, GOT_data($gp)
/* 03FC */ lw     $t8, GOT_data($gp)
/* 0400 */ lw     $t7, GOT_data($gp)
/* 0404 */ addiu  $a1, $zero, 0x3
/* 0408 */ sw     $t5, 0x34C($sp)
/* 040C */ lh     $t9, %lo(data_1E0)($t9)
/* 0410 */ lh     $t8, %lo(data_1DC+2)($t8)
/* 0414 */ lh     $t7, %lo(data_1DC)($t7)
/* 0418 */ addiu  $t5, $zero, 0x1E
/* 041C */ sll    $a0, $a1, 1
/* 0420 */ addiu  $t6, $t6, %lo(data_1DC)
/* 0424 */ sb     $t5, 0x3A3($sp)
/* 0428 */ addu   $v1, $a0, $t6
/* 042C */ addiu  $v0, $v0, 0x60
/* 0430 */ addiu  $t5, $sp, 0x348
/* 0434 */ addu   $v0, $a0, $t5
/* 0438 */ sh     $t9, 0x392($sp)
/* 043C */ sh     $t8, 0x390($sp)
/* 0440 */ sh     $t7, 0x38E($sp)
/* 0444 */ sb     $zero, 0x3A0($sp)
/* 0448 */ swc1   $f0, 0x374($sp)
/* 044C */ swc1   $f0, 0x378($sp)
/* 0450 */ swc1   $f0, 0x37C($sp)
/* 0454 */ swc1   $f0, 0x368($sp)
/* 0458 */ swc1   $f0, 0x36C($sp)
/* 045C */ swc1   $f0, 0x370($sp)
/* 0460 */ swc1   $f2, 0x380($sp)
/* 0464 */ sb     $zero, 0x3A2($sp)
/* 0468 */ lh     $t7, 0x0($v1)
/* 046C */ lh     $t8, 0x2($v1)
/* 0470 */ lh     $t9, 0x4($v1)
/* 0474 */ lh     $t5, 0x6($v1)
/* 0478 */ sh     $t7, 0x46($v0)
/* 047C */ sh     $t8, 0x48($v0)
/* 0480 */ sh     $t9, 0x4A($v0)
/* 0484 */ sh     $t5, 0x4C($v0)
/* 0488 */ lw     $v0, 0x3B4($sp)
/* 048C */ lui    $at, 0xC00
/* 0490 */ ori    $at, $at, 0xC0
/* 0494 */ or     $t7, $v0, $at
/* 0498 */ addiu  $t6, $sp, 0x48
/* 049C */ andi   $t8, $t7, 0x1
/* 04A0 */ sw     $t6, 0x348($sp)
/* 04A4 */ beqz   $t8, .L51C
/* 04A8 */ sw     $t7, 0x39C($sp)
/* 04AC */ lw     $t9, 0x34C($sp)
/* 04B0 */ lwc1   $f8, 0x374($sp)
/* 04B4 */ lwc1   $f18, 0x374($sp)
/* 04B8 */ beql   $t9, $zero, .L4F4
/* 04BC */ lwc1   $f4, 0xC($a2)
/* 04C0 */ lwc1   $f10, 0x18($t9)
/* 04C4 */ lwc1   $f18, 0x378($sp)
/* 04C8 */ add.s  $f16, $f8, $f10
/* 04CC */ lwc1   $f8, 0x37C($sp)
/* 04D0 */ swc1   $f16, 0x374($sp)
/* 04D4 */ lwc1   $f4, 0x1C($t9)
/* 04D8 */ add.s  $f6, $f18, $f4
/* 04DC */ swc1   $f6, 0x378($sp)
/* 04E0 */ lwc1   $f10, 0x20($t9)
/* 04E4 */ add.s  $f16, $f8, $f10
/* 04E8 */ b      .L51C
/* 04EC */ swc1   $f16, 0x37C($sp)
/* 04F0 */ lwc1   $f4, 0xC($a2)
.L4F4:
/* 04F4 */ lwc1   $f8, 0x378($sp)
/* 04F8 */ add.s  $f6, $f18, $f4
/* 04FC */ lwc1   $f18, 0x37C($sp)
/* 0500 */ swc1   $f6, 0x374($sp)
/* 0504 */ lwc1   $f10, 0x10($a2)
/* 0508 */ add.s  $f16, $f8, $f10
/* 050C */ swc1   $f16, 0x378($sp)
/* 0510 */ lwc1   $f4, 0x14($a2)
/* 0514 */ add.s  $f6, $f18, $f4
/* 0518 */ swc1   $f6, 0x37C($sp)
.L51C:
/* 051C */ lw     $t8, GOT_gDLL_modgfx($gp)
/* 0520 */ lw     $t6, GOT_data($gp)
/* 0524 */ addiu  $t5, $zero, 0x18
/* 0528 */ lw     $t8, 0x0($t8)
/* 052C */ addiu  $t7, $zero, 0x8E
/* 0530 */ addiu  $t6, $t6, %lo(data_D4)
/* 0534 */ sw     $t6, 0x14($sp)
/* 0538 */ sw     $t7, 0x18($sp)
/* 053C */ sw     $t5, 0x10($sp)
/* 0540 */ sw     $zero, 0x1C($sp)
/* 0544 */ lw     $t9, 0x0($t8)
/* 0548 */ lw     $a3, GOT_data($gp)
/* 054C */ addiu  $a0, $sp, 0x348
/* 0550 */ lw     $t9, 0x8($t9)  # gDLL_modgfx[1]
/* 0554 */ or     $a1, $zero, $zero
/* 0558 */ addiu  $a2, $zero, 0x15
/* 055C */ jalr   $t9
/* 0560 */ addiu  $a3, $a3, %lo(data_0)
/* 0564 */ lw     $gp, 0x28($sp)
/* 0568 */ lw     $ra, 0x2C($sp)
/* 056C */ addiu  $sp, $sp, 0x3A8
/* 0570 */ jr     $ra
/* 0574 */ nop
/* 0578 */ nop
/* 057C */ nop

dll_rodata
ro_0:
    .word 0x3F733333  # 0.95f
ro_4:
    .word 0x3C23D70A  # 0.01f
ro_8:
    .word 0x3E4CCCCD  # 0.2f
ro_C:
    .word 0x3F733333  # 0.95f
ro_10:
    .word 0x3E4CCCCD  # 0.2f
ro_14:
    .word 0x3C23D70A  # 0.01f
ro_18:
    .word 0x3E99999A  # 0.3f
    .word 0x00000000

dll_data
data_0:
    .word 0x00000000
    .word 0x03E80000
    .word 0x00000362
    .word 0x000001F4
    .word 0x000B0000
    .word 0x03620000
    .word 0xFE0C0016
    .word 0x00000000
    .word 0x0000FC18
    .word 0x00200000
    .word 0xFC9E0000
    .word 0xFE0C002A
    .word 0x0000FC9E
    .word 0x000001F4
    .word 0x00340000
    .word 0x00000000
    .word 0x03E8003F
    .word 0x00000000
    .word 0x064003E8
    .word 0x0000000F
    .word 0x03620640
    .word 0x01F4000B
    .word 0x000F0362
    .word 0x0640FE0C
    .word 0x0016000F
    .word 0x00000640
    .word 0xFC180020
    .word 0x000FFC9E
    .word 0x0640FE0C
    .word 0x002A000F
    .word 0xFC9E0640
    .word 0x01F40034
    .word 0x000F0000
    .word 0x064003E8
    .word 0x003F000F
    .word 0x00001770
    .word 0x03E80000
    .word 0x001F0362
    .word 0x177001F4
    .word 0x000B001F
    .word 0x03621770
    .word 0xFE0C0016
    .word 0x001F0000
    .word 0x1770FC18
    .word 0x0020001F
    .word 0xFC9E1770
    .word 0xFE0C002A
    .word 0x001FFC9E
    .word 0x177001F4
    .word 0x0034001F
    .word 0x00001770
    .word 0x03E8003F
    .word 0x001F0000
data_D4:
    .word 0x00000001
    .word 0x00080000
    .word 0x00080007
    .word 0x00010002
    .word 0x00090001
    .word 0x00090008
    .word 0x00020003
    .word 0x000A0002
    .word 0x000A0009
    .word 0x00030004
    .word 0x000B0003
    .word 0x000B000A
    .word 0x00040005
    .word 0x000C0004
    .word 0x000C000B
    .word 0x00050006
    .word 0x000D0005
    .word 0x000D000C
    .word 0x00070008
    .word 0x000F0007
    .word 0x000F000E
    .word 0x00080009
    .word 0x00100008
    .word 0x0010000F
    .word 0x0009000A
    .word 0x00110009
    .word 0x00110010
    .word 0x000A000B
    .word 0x0012000A
    .word 0x00120011
    .word 0x000B000C
    .word 0x0013000B
    .word 0x00130012
    .word 0x000C000D
    .word 0x0014000C
    .word 0x00140013
    .word 0x00000001
    .word 0x00020003
    .word 0x00040005
    .word 0x00060000
data_174:
    .word 0x00070008
    .word 0x0009000A
    .word 0x000B000C
    .word 0x000D0000
data_184:
    .word 0x000E000F
    .word 0x00100011
    .word 0x00120013
    .word 0x00140000
data_194:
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
data_1DC:
    .word 0x0000003C
data_1E0:
    .word 0x003C003C
    .word 0x0001003C
    .word 0x00000000
    .word 0x00000000
