# DLL 127 (id 0x1017): modgfx23 (effect script for modgfx (DLL 14))
# text 0x6A0, rodata 0x10, data 0x1C0, bss 0x0
.include "dll.inc"

dll_header 1, 1, 1
dll_ctor   modgfx23_ctor
dll_dtor   modgfx23_dtor
dll_export modgfx23_start  # 0
dll_header_end

dll_got
got_import gDLL_modgfx, 0x10
dll_gp_relocs
    .word modgfx23_start
dll_data_relocs
dll_got_end

dll_text

glabel modgfx23_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel modgfx23_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# flat yellow-red fire burst, 60 wide, 96 ticks, with sparks, light, sound; only 20 of its 30 steps run
# export 0
glabel modgfx23_start
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ lui    $at, 0x437F
/* 0028 */ mtc1   $at, $f2
/* 002C */ lui    $at, 0x4348
/* 0030 */ mtc1   $at, $f12
/* 0034 */ lui    $at, 0x431B
/* 0038 */ mtc1   $at, $f14
/* 003C */ lw     $at, GOT_ro($gp)
/* 0040 */ lw     $v0, GOT_data($gp)
/* 0044 */ lw     $v1, GOT_data($gp)
/* 0048 */ lw     $t0, GOT_data($gp)
/* 004C */ lw     $t5, GOT_data($gp)
/* 0050 */ lwc1   $f16, %lo(ro_0)($at)
/* 0054 */ lui    $at, 0x3F80
/* 0058 */ addiu  $sp, $sp, -0x3A8
/* 005C */ lui    $t3, 0x200
/* 0060 */ mtc1   $at, $f18
/* 0064 */ mtc1   $zero, $f0
/* 0068 */ ori    $t3, $t3, 0x8000
/* 006C */ sw     $ra, 0x2C($sp)
/* 0070 */ sw     $gp, 0x28($sp)
/* 0074 */ lui    $t1, 0x1
/* 0078 */ lui    $t2, 0x80
/* 007C */ lui    $t4, 0x8
/* 0080 */ addiu  $v0, $v0, %lo(data_158)
/* 0084 */ addiu  $v1, $v1, %lo(data_188)
/* 0088 */ addiu  $t0, $t0, %lo(data_198)
/* 008C */ addiu  $t5, $t5, %lo(data_150)
/* 0090 */ addiu  $t7, $zero, 0x2
/* 0094 */ sw     $t7, 0x48($sp)
/* 0098 */ addiu  $t6, $zero, 0x18
/* 009C */ addiu  $t7, $zero, 0x8
/* 00A0 */ addiu  $t8, $zero, 0x18
/* 00A4 */ sh     $t6, 0x5C($sp)
/* 00A8 */ addiu  $t9, $zero, 0x4
/* 00AC */ sh     $t6, 0x8C($sp)
/* 00B0 */ sw     $t7, 0x78($sp)
/* 00B4 */ sw     $t7, 0xA8($sp)
/* 00B8 */ sh     $t8, 0x74($sp)
/* 00BC */ sw     $t9, 0x60($sp)
/* 00C0 */ sh     $t8, 0xA4($sp)
/* 00C4 */ addiu  $t6, $zero, 0x8
/* 00C8 */ addiu  $t7, $zero, 0x14
/* 00CC */ addiu  $t9, $zero, 0x8
/* 00D0 */ sh     $t6, 0xBC($sp)
/* 00D4 */ addiu  $t8, $zero, 0xC
/* 00D8 */ sh     $t7, 0x104($sp)
/* 00DC */ sh     $t8, 0xD4($sp)
/* 00E0 */ addiu  $t6, $zero, 0xA4
/* 00E4 */ addiu  $t7, $zero, 0x1
/* 00E8 */ lui    $at, 0x4040
/* 00EC */ sw     $t9, 0x90($sp)
/* 00F0 */ sw     $t9, 0xC0($sp)
/* 00F4 */ sh     $t6, 0xEC($sp)
/* 00F8 */ addiu  $t8, $zero, 0x11
/* 00FC */ sb     $t7, 0x17E($sp)
/* 0100 */ mtc1   $at, $f4
/* 0104 */ sh     $t8, 0x11C($sp)
/* 0108 */ addiu  $t9, $zero, 0x1
/* 010C */ addiu  $t6, $zero, 0x100
/* 0110 */ addiu  $t7, $zero, 0x8
/* 0114 */ lui    $at, 0x4180
/* 0118 */ sh     $t9, 0x134($sp)
/* 011C */ sw     $t6, 0x150($sp)
/* 0120 */ addiu  $t8, $zero, 0x4
/* 0124 */ sh     $t7, 0x194($sp)
/* 0128 */ mtc1   $at, $f6
/* 012C */ addiu  $t9, $zero, 0x4
/* 0130 */ addiu  $t6, $zero, 0x1
/* 0134 */ addiu  $t7, $zero, 0x4000
/* 0138 */ lui    $at, 0x4040
/* 013C */ sh     $t8, 0x17C($sp)
/* 0140 */ sw     $t9, 0x168($sp)
/* 0144 */ sb     $t6, 0x196($sp)
/* 0148 */ sw     $t8, 0x180($sp)
/* 014C */ sw     $t7, 0x198($sp)
/* 0150 */ mtc1   $at, $f8
/* 0154 */ addiu  $t9, $zero, 0x1
/* 0158 */ addiu  $t6, $zero, 0x18
/* 015C */ addiu  $t8, $zero, 0x1
/* 0160 */ addiu  $t7, $zero, 0x100
/* 0164 */ lui    $at, 0x436B
/* 0168 */ sb     $t9, 0x1AE($sp)
/* 016C */ sh     $t6, 0x1AC($sp)
/* 0170 */ sb     $t8, 0x1C6($sp)
/* 0174 */ sw     $t7, 0x1C8($sp)
/* 0178 */ mtc1   $at, $f10
/* 017C */ addiu  $t9, $zero, 0x9C
/* 0180 */ addiu  $t6, $zero, 0x1
/* 0184 */ addiu  $t8, $zero, 0x2
/* 0188 */ addiu  $t7, $zero, 0x2
/* 018C */ lui    $at, 0x4220
/* 0190 */ sh     $t9, 0x1C4($sp)
/* 0194 */ sb     $t6, 0x1DE($sp)
/* 0198 */ sb     $t8, 0x1F6($sp)
/* 019C */ sb     $t7, 0x20E($sp)
/* 01A0 */ swc1   $f4, 0x4C($sp)
/* 01A4 */ mtc1   $at, $f4
/* 01A8 */ addiu  $t9, $zero, 0x4
/* 01AC */ addiu  $t6, $zero, 0x4
/* 01B0 */ addiu  $t8, $zero, 0x8
/* 01B4 */ addiu  $t7, $zero, 0x18
/* 01B8 */ lui    $at, 0x4120
/* 01BC */ sw     $t6, 0x1E0($sp)
/* 01C0 */ sh     $t8, 0x20C($sp)
/* 01C4 */ sh     $t7, 0x224($sp)
/* 01C8 */ swc1   $f6, 0x50($sp)
/* 01CC */ mtc1   $at, $f6
/* 01D0 */ sh     $t9, 0x1F4($sp)
/* 01D4 */ sw     $t9, 0x1F8($sp)
/* 01D8 */ addiu  $t6, $zero, 0x2
/* 01DC */ addiu  $t8, $zero, 0x4000
/* 01E0 */ addiu  $t7, $zero, 0x100
/* 01E4 */ lui    $at, 0x42AA
/* 01E8 */ sw     $t8, 0x210($sp)
/* 01EC */ addiu  $t9, $zero, 0x2
/* 01F0 */ sw     $t7, 0x240($sp)
/* 01F4 */ swc1   $f8, 0x54($sp)
/* 01F8 */ mtc1   $at, $f8
/* 01FC */ sb     $t6, 0x226($sp)
/* 0200 */ sb     $t9, 0x23E($sp)
/* 0204 */ sb     $t6, 0x256($sp)
/* 0208 */ addiu  $t8, $zero, 0x3
/* 020C */ addiu  $t7, $zero, 0x3
/* 0210 */ lui    $at, 0x41C8
/* 0214 */ sb     $t8, 0x26E($sp)
/* 0218 */ addiu  $t9, $zero, 0x8
/* 021C */ addiu  $t6, $zero, 0x4
/* 0220 */ sb     $t7, 0x286($sp)
/* 0224 */ swc1   $f10, 0xC4($sp)
/* 0228 */ mtc1   $at, $f10
/* 022C */ sh     $t9, 0x26C($sp)
/* 0230 */ sw     $t6, 0x258($sp)
/* 0234 */ addiu  $t8, $zero, 0xC
/* 0238 */ addiu  $t7, $zero, 0x18
/* 023C */ lui    $at, 0x41F0
/* 0240 */ sh     $t8, 0x284($sp)
/* 0244 */ addiu  $t9, $zero, 0x4
/* 0248 */ addiu  $t6, $zero, 0x3
/* 024C */ sh     $t7, 0x29C($sp)
/* 0250 */ swc1   $f4, 0x10C($sp)
/* 0254 */ mtc1   $at, $f4
/* 0258 */ sw     $t9, 0x270($sp)
/* 025C */ sb     $t6, 0x29E($sp)
/* 0260 */ addiu  $t8, $zero, 0x4000
/* 0264 */ addiu  $t7, $zero, 0x4
/* 0268 */ lui    $at, 0x42E6
/* 026C */ sw     $t8, 0x288($sp)
/* 0270 */ addiu  $t9, $zero, 0x3
/* 0274 */ addiu  $t6, $zero, 0x100
/* 0278 */ sb     $t7, 0x2CE($sp)
/* 027C */ swc1   $f6, 0x140($sp)
/* 0280 */ mtc1   $at, $f6
/* 0284 */ sb     $t9, 0x2B6($sp)
/* 0288 */ sw     $t6, 0x2A0($sp)
/* 028C */ addiu  $t8, $zero, 0xC
/* 0290 */ addiu  $t7, $zero, 0x18
/* 0294 */ sh     $t8, 0x2CC($sp)
/* 0298 */ addiu  $t9, $zero, 0x4
/* 029C */ addiu  $t6, $zero, 0x4
/* 02A0 */ sh     $t7, 0x2E4($sp)
/* 02A4 */ addiu  $t8, $zero, 0x4000
/* 02A8 */ addiu  $t7, $zero, 0x100
/* 02AC */ sb     $zero, 0x5E($sp)
/* 02B0 */ sw     $v0, 0x58($sp)
/* 02B4 */ sb     $zero, 0x76($sp)
/* 02B8 */ sw     $v0, 0x70($sp)
/* 02BC */ swc1   $f0, 0x64($sp)
/* 02C0 */ swc1   $f0, 0x68($sp)
/* 02C4 */ swc1   $f0, 0x6C($sp)
/* 02C8 */ sb     $zero, 0x8E($sp)
/* 02CC */ sw     $v0, 0x88($sp)
/* 02D0 */ swc1   $f2, 0x7C($sp)
/* 02D4 */ swc1   $f2, 0x80($sp)
/* 02D8 */ swc1   $f0, 0x84($sp)
/* 02DC */ sb     $zero, 0xA6($sp)
/* 02E0 */ sw     $v0, 0xA0($sp)
/* 02E4 */ swc1   $f2, 0x94($sp)
/* 02E8 */ swc1   $f2, 0x98($sp)
/* 02EC */ swc1   $f0, 0x9C($sp)
/* 02F0 */ sb     $zero, 0xBE($sp)
/* 02F4 */ sw     $v1, 0xB8($sp)
/* 02F8 */ swc1   $f2, 0xAC($sp)
/* 02FC */ swc1   $f14, 0xB0($sp)
/* 0300 */ swc1   $f0, 0xB4($sp)
/* 0304 */ sb     $zero, 0xD6($sp)
/* 0308 */ sw     $t0, 0xD0($sp)
/* 030C */ swc1   $f0, 0xC8($sp)
/* 0310 */ swc1   $f0, 0xCC($sp)
/* 0314 */ sb     $zero, 0xEE($sp)
/* 0318 */ sw     $zero, 0xE8($sp)
/* 031C */ sw     $t1, 0xD8($sp)
/* 0320 */ swc1   $f0, 0xDC($sp)
/* 0324 */ swc1   $f0, 0xE0($sp)
/* 0328 */ swc1   $f0, 0xE4($sp)
/* 032C */ sb     $zero, 0x106($sp)
/* 0330 */ sw     $zero, 0x100($sp)
/* 0334 */ sw     $t2, 0xF0($sp)
/* 0338 */ swc1   $f18, 0xF4($sp)
/* 033C */ swc1   $f0, 0xF8($sp)
/* 0340 */ swc1   $f0, 0xFC($sp)
/* 0344 */ sb     $zero, 0x11E($sp)
/* 0348 */ sw     $zero, 0x118($sp)
/* 034C */ sw     $t2, 0x108($sp)
/* 0350 */ swc1   $f0, 0x110($sp)
/* 0354 */ swc1   $f0, 0x114($sp)
/* 0358 */ sb     $zero, 0x136($sp)
/* 035C */ sw     $zero, 0x130($sp)
/* 0360 */ sw     $t3, 0x120($sp)
/* 0364 */ swc1   $f2, 0x124($sp)
/* 0368 */ swc1   $f14, 0x128($sp)
/* 036C */ swc1   $f0, 0x12C($sp)
/* 0370 */ sb     $zero, 0x14E($sp)
/* 0374 */ sh     $zero, 0x14C($sp)
/* 0378 */ sw     $zero, 0x148($sp)
/* 037C */ sw     $t4, 0x138($sp)
/* 0380 */ swc1   $f0, 0x13C($sp)
/* 0384 */ swc1   $f0, 0x144($sp)
/* 0388 */ sb     $zero, 0x166($sp)
/* 038C */ sh     $zero, 0x164($sp)
/* 0390 */ sw     $zero, 0x160($sp)
/* 0394 */ swc1   $f0, 0x154($sp)
/* 0398 */ swc1   $f0, 0x158($sp)
/* 039C */ swc1   $f12, 0x15C($sp)
/* 03A0 */ sw     $t5, 0x178($sp)
/* 03A4 */ swc1   $f0, 0x170($sp)
/* 03A8 */ swc1   $f0, 0x174($sp)
/* 03AC */ sw     $v1, 0x190($sp)
/* 03B0 */ swc1   $f0, 0x188($sp)
/* 03B4 */ swc1   $f0, 0x18C($sp)
/* 03B8 */ sw     $v0, 0x1A8($sp)
/* 03BC */ swc1   $f0, 0x19C($sp)
/* 03C0 */ swc1   $f16, 0x1A0($sp)
/* 03C4 */ swc1   $f0, 0x1A4($sp)
/* 03C8 */ sw     $zero, 0x1C0($sp)
/* 03CC */ sw     $t1, 0x1B0($sp)
/* 03D0 */ swc1   $f18, 0x1B4($sp)
/* 03D4 */ swc1   $f0, 0x1B8($sp)
/* 03D8 */ swc1   $f0, 0x1BC($sp)
/* 03DC */ sh     $zero, 0x1DC($sp)
/* 03E0 */ sw     $zero, 0x1D8($sp)
/* 03E4 */ swc1   $f0, 0x1CC($sp)
/* 03E8 */ swc1   $f0, 0x1D0($sp)
/* 03EC */ swc1   $f12, 0x1D4($sp)
/* 03F0 */ sw     $t5, 0x1F0($sp)
/* 03F4 */ swc1   $f0, 0x1E4($sp)
/* 03F8 */ swc1   $f0, 0x1E8($sp)
/* 03FC */ swc1   $f0, 0x1EC($sp)
/* 0400 */ sw     $v1, 0x208($sp)
/* 0404 */ swc1   $f14, 0x1FC($sp)
/* 0408 */ swc1   $f0, 0x200($sp)
/* 040C */ swc1   $f0, 0x204($sp)
/* 0410 */ sw     $v0, 0x220($sp)
/* 0414 */ swc1   $f0, 0x214($sp)
/* 0418 */ swc1   $f16, 0x218($sp)
/* 041C */ swc1   $f0, 0x21C($sp)
/* 0420 */ sh     $zero, 0x23C($sp)
/* 0424 */ sw     $zero, 0x238($sp)
/* 0428 */ sw     $t4, 0x228($sp)
/* 042C */ swc1   $f0, 0x22C($sp)
/* 0430 */ swc1   $f0, 0x234($sp)
/* 0434 */ sh     $zero, 0x254($sp)
/* 0438 */ sw     $zero, 0x250($sp)
/* 043C */ swc1   $f0, 0x244($sp)
/* 0440 */ swc1   $f0, 0x248($sp)
/* 0444 */ swc1   $f12, 0x24C($sp)
/* 0448 */ sw     $v1, 0x268($sp)
/* 044C */ swc1   $f0, 0x25C($sp)
/* 0450 */ swc1   $f0, 0x260($sp)
/* 0454 */ swc1   $f0, 0x264($sp)
/* 0458 */ sw     $t0, 0x280($sp)
/* 045C */ swc1   $f0, 0x278($sp)
/* 0460 */ swc1   $f0, 0x27C($sp)
/* 0464 */ sw     $v0, 0x298($sp)
/* 0468 */ swc1   $f0, 0x28C($sp)
/* 046C */ swc1   $f16, 0x290($sp)
/* 0470 */ swc1   $f0, 0x294($sp)
/* 0474 */ sh     $zero, 0x2B4($sp)
/* 0478 */ sw     $zero, 0x2B0($sp)
/* 047C */ swc1   $f0, 0x2A4($sp)
/* 0480 */ swc1   $f0, 0x2A8($sp)
/* 0484 */ swc1   $f12, 0x2AC($sp)
/* 0488 */ sw     $t0, 0x2C8($sp)
/* 048C */ sw     $t9, 0x2B8($sp)
/* 0490 */ swc1   $f0, 0x2BC($sp)
/* 0494 */ swc1   $f0, 0x2C0($sp)
/* 0498 */ swc1   $f0, 0x2C4($sp)
/* 049C */ sb     $t6, 0x2E6($sp)
/* 04A0 */ sw     $v0, 0x2E0($sp)
/* 04A4 */ sw     $t8, 0x2D0($sp)
/* 04A8 */ swc1   $f0, 0x2D4($sp)
/* 04AC */ swc1   $f16, 0x2D8($sp)
/* 04B0 */ swc1   $f0, 0x2DC($sp)
/* 04B4 */ sb     $t9, 0x2FE($sp)
/* 04B8 */ sh     $zero, 0x2FC($sp)
/* 04BC */ sw     $zero, 0x2F8($sp)
/* 04C0 */ sw     $t3, 0x2E8($sp)
/* 04C4 */ swc1   $f2, 0x2EC($sp)
/* 04C8 */ swc1   $f14, 0x2F0($sp)
/* 04CC */ swc1   $f0, 0x2F4($sp)
/* 04D0 */ sb     $t6, 0x316($sp)
/* 04D4 */ sh     $zero, 0x314($sp)
/* 04D8 */ sw     $zero, 0x310($sp)
/* 04DC */ sw     $t7, 0x300($sp)
/* 04E0 */ swc1   $f0, 0x304($sp)
/* 04E4 */ swc1   $f8, 0x16C($sp)
/* 04E8 */ swc1   $f10, 0x184($sp)
/* 04EC */ swc1   $f4, 0x230($sp)
/* 04F0 */ swc1   $f6, 0x274($sp)
/* 04F4 */ addiu  $t8, $zero, 0x1
/* 04F8 */ sw     $t8, 0x388($sp)
/* 04FC */ lw     $t8, GOT_data($gp)
/* 0500 */ addiu  $t9, $zero, 0x18
/* 0504 */ addiu  $t6, $zero, 0x10
/* 0508 */ lh     $t8, %lo(data_1B0)($t8)
/* 050C */ sb     $t9, 0x3A1($sp)
/* 0510 */ sb     $t6, 0x3A3($sp)
/* 0514 */ sh     $t8, 0x38E($sp)
/* 0518 */ lw     $t8, GOT_data($gp)
/* 051C */ lw     $t6, GOT_data($gp)
/* 0520 */ lw     $t9, GOT_data($gp)
/* 0524 */ sh     $a1, 0x38C($sp)
/* 0528 */ sw     $a0, 0x34C($sp)
/* 052C */ addiu  $a1, $zero, 0x3
/* 0530 */ lh     $t6, %lo(data_1B4)($t6)
/* 0534 */ lh     $t9, %lo(data_1B0+2)($t9)
/* 0538 */ addiu  $t7, $zero, 0x14
/* 053C */ sll    $a0, $a1, 1
/* 0540 */ addiu  $t8, $t8, %lo(data_1B0)
/* 0544 */ sb     $t7, 0x3A5($sp)
/* 0548 */ addu   $v1, $a0, $t8
/* 054C */ lui    $ra, 0x400
/* 0550 */ addiu  $t7, $sp, 0x348
/* 0554 */ ori    $ra, $ra, 0x84
/* 0558 */ addu   $v0, $a0, $t7
/* 055C */ sh     $t6, 0x392($sp)
/* 0560 */ sh     $t9, 0x390($sp)
/* 0564 */ swc1   $f0, 0x308($sp)
/* 0568 */ swc1   $f12, 0x30C($sp)
/* 056C */ sb     $zero, 0x3A0($sp)
/* 0570 */ swc1   $f0, 0x374($sp)
/* 0574 */ swc1   $f0, 0x378($sp)
/* 0578 */ swc1   $f0, 0x37C($sp)
/* 057C */ swc1   $f0, 0x368($sp)
/* 0580 */ swc1   $f0, 0x36C($sp)
/* 0584 */ swc1   $f0, 0x370($sp)
/* 0588 */ swc1   $f18, 0x380($sp)
/* 058C */ sw     $zero, 0x384($sp)
/* 0590 */ sb     $zero, 0x3A2($sp)
/* 0594 */ sw     $ra, 0x39C($sp)
/* 0598 */ lh     $t9, 0x0($v1)
/* 059C */ lh     $t6, 0x2($v1)
/* 05A0 */ lh     $t7, 0x4($v1)
/* 05A4 */ lh     $t8, 0x6($v1)
/* 05A8 */ sh     $t9, 0x46($v0)
/* 05AC */ sh     $t6, 0x48($v0)
/* 05B0 */ sh     $t7, 0x4A($v0)
/* 05B4 */ sh     $t8, 0x4C($v0)
/* 05B8 */ lw     $ra, 0x39C($sp)
/* 05BC */ addiu  $t9, $sp, 0x48
/* 05C0 */ sw     $t9, 0x348($sp)
/* 05C4 */ or     $ra, $ra, $a3
/* 05C8 */ andi   $t6, $ra, 0x1
/* 05CC */ beqz   $t6, .L644
/* 05D0 */ sw     $ra, 0x39C($sp)
/* 05D4 */ lw     $t7, 0x34C($sp)
/* 05D8 */ lwc1   $f8, 0x374($sp)
/* 05DC */ lwc1   $f10, 0x374($sp)
/* 05E0 */ beql   $t7, $zero, .L61C
/* 05E4 */ lwc1   $f4, 0xC($a2)
/* 05E8 */ lwc1   $f10, 0x18($t7)
/* 05EC */ lwc1   $f6, 0x378($sp)
/* 05F0 */ add.s  $f4, $f8, $f10
/* 05F4 */ swc1   $f4, 0x374($sp)
/* 05F8 */ lwc1   $f8, 0x1C($t7)
/* 05FC */ lwc1   $f4, 0x37C($sp)
/* 0600 */ add.s  $f10, $f6, $f8
/* 0604 */ swc1   $f10, 0x378($sp)
/* 0608 */ lwc1   $f6, 0x20($t7)
/* 060C */ add.s  $f8, $f4, $f6
/* 0610 */ b      .L644
/* 0614 */ swc1   $f8, 0x37C($sp)
/* 0618 */ lwc1   $f4, 0xC($a2)
.L61C:
/* 061C */ lwc1   $f8, 0x378($sp)
/* 0620 */ add.s  $f6, $f10, $f4
/* 0624 */ swc1   $f6, 0x374($sp)
/* 0628 */ lwc1   $f10, 0x10($a2)
/* 062C */ lwc1   $f6, 0x37C($sp)
/* 0630 */ add.s  $f4, $f8, $f10
/* 0634 */ swc1   $f4, 0x378($sp)
/* 0638 */ lwc1   $f8, 0x14($a2)
/* 063C */ add.s  $f10, $f6, $f8
/* 0640 */ swc1   $f10, 0x37C($sp)
.L644:
/* 0644 */ lw     $t7, GOT_gDLL_modgfx($gp)
/* 0648 */ lw     $t9, GOT_data($gp)
/* 064C */ addiu  $t8, $zero, 0x10
/* 0650 */ lw     $t7, 0x0($t7)
/* 0654 */ addiu  $t6, $zero, 0x48
/* 0658 */ addiu  $t9, $t9, %lo(data_F0)
/* 065C */ sw     $t9, 0x14($sp)
/* 0660 */ sw     $t6, 0x18($sp)
/* 0664 */ sw     $t8, 0x10($sp)
/* 0668 */ sw     $zero, 0x1C($sp)
/* 066C */ lw     $t8, 0x0($t7)
/* 0670 */ lw     $a3, GOT_data($gp)
/* 0674 */ addiu  $a0, $sp, 0x348
/* 0678 */ lw     $t9, 0x8($t8)  # gDLL_modgfx[1]
/* 067C */ or     $a1, $zero, $zero
/* 0680 */ addiu  $a2, $zero, 0x18
/* 0684 */ jalr   $t9
/* 0688 */ addiu  $a3, $a3, %lo(data_0)
/* 068C */ lw     $gp, 0x28($sp)
/* 0690 */ lw     $ra, 0x2C($sp)
/* 0694 */ addiu  $sp, $sp, 0x3A8
/* 0698 */ jr     $ra
/* 069C */ nop

dll_rodata
ro_0:
    .word 0xBF19999A  # -0.6f
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000

dll_data
data_0:
    .word 0x00000000
    .word 0x0000000F
    .word 0x0000014D
    .word 0x00280000
    .word 0x0000000B
    .word 0x00EB0028
    .word 0xFF15001F
    .word 0x000B03E8
    .word 0x00000000
    .word 0x0000001F
    .word 0x03550000
    .word 0xFE9F000F
    .word 0x001F02C3
    .word 0x0000FD3D
    .word 0x001F001F
    .word 0x00000000
    .word 0x0000000F
    .word 0x00000000
    .word 0x0028FEB3
    .word 0x0000000B
    .word 0xFF160028
    .word 0xFF15001F
    .word 0x000B0000
    .word 0x0000FC18
    .word 0x0000001F
    .word 0xFEA00000
    .word 0xFCAB000F
    .word 0x001FFD3E
    .word 0x0000FD3D
    .word 0x001F001F
    .word 0x00000000
    .word 0x0000000F
    .word 0x0000FEB3
    .word 0x00280000
    .word 0x0000000B
    .word 0xFF150028
    .word 0x00EA001F
    .word 0x000BFC18
    .word 0x00000000
    .word 0x0000001F
    .word 0xFCAB0000
    .word 0x0160000F
    .word 0x001FFD3D
    .word 0x000002C2
    .word 0x001F001F
    .word 0x00000000
    .word 0x0000000F
    .word 0x00000000
    .word 0x0028014D
    .word 0x0000000B
    .word 0x00EA0028
    .word 0x00EB001F
    .word 0x000B0000
    .word 0x000003E8
    .word 0x0000001F
    .word 0x01600000
    .word 0x0355000F
    .word 0x001F02C2
    .word 0x000002C3
    .word 0x001F001F
data_F0:
    .word 0x00000002
    .word 0x00010001
    .word 0x00040003
    .word 0x00010002
    .word 0x00040002
    .word 0x00050004
    .word 0x00060008
    .word 0x00070007
    .word 0x000A0009
    .word 0x00070008
    .word 0x000A0008
    .word 0x000B000A
    .word 0x000C000E
    .word 0x000D000D
    .word 0x0010000F
    .word 0x000D000E
    .word 0x0010000E
    .word 0x00110010
    .word 0x00120013
    .word 0x00140013
    .word 0x00160015
    .word 0x00130014
    .word 0x00160014
    .word 0x00170016
data_150:
    .word 0x00000006
    .word 0x000C0012
data_158:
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
    .word 0x00140015
    .word 0x00160017
data_188:
    .word 0x00010002
    .word 0x00070008
    .word 0x000D000E
    .word 0x00130014
data_198:
    .word 0x00030004
    .word 0x00050009
    .word 0x000A000B
    .word 0x000F0010
    .word 0x00110015
    .word 0x00160017
data_1B0:
    .word 0x00000018
data_1B4:
    .word 0x00180018
    .word 0x00180000
    .word 0x00000000
