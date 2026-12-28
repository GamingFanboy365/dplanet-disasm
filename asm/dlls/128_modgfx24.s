# DLL 128 (id 0x1018): modgfx24 (effect script for modgfx (DLL 14))
# text 0x680, rodata 0x10, data 0x1B0, bss 0x0
.include "dll.inc"

dll_header 1, 1, 1
dll_ctor   modgfx24_ctor
dll_dtor   modgfx24_dtor
dll_export modgfx24_start  # 0
dll_header_end

dll_got
got_import gDLL_modgfx, 0x10
dll_gp_relocs
    .word modgfx24_start
dll_data_relocs
dll_got_end

dll_text

glabel modgfx24_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel modgfx24_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# ring of fire 70 wide: flames rise from the ground, flicker for a while, spread and die; sounds, light
# export 0
glabel modgfx24_start
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ lui    $at, 0x3F80
/* 0028 */ mtc1   $at, $f2
/* 002C */ lui    $at, 0x437F
/* 0030 */ mtc1   $at, $f12
/* 0034 */ lw     $at, GOT_ro($gp)
/* 0038 */ lw     $v0, GOT_data($gp)
/* 003C */ lw     $t0, GOT_data($gp)
/* 0040 */ lwc1   $f14, %lo(ro_0)($at)
/* 0044 */ lw     $at, GOT_ro($gp)
/* 0048 */ lw     $t1, GOT_data($gp)
/* 004C */ lw     $t4, GOT_data($gp)
/* 0050 */ lw     $t5, GOT_data($gp)
/* 0054 */ lwc1   $f16, %lo(ro_4)($at)
/* 0058 */ lui    $at, 0x4060
/* 005C */ addiu  $sp, $sp, -0x3A8
/* 0060 */ mtc1   $at, $f18
/* 0064 */ mtc1   $zero, $f0
/* 0068 */ sw     $ra, 0x2C($sp)
/* 006C */ sw     $gp, 0x28($sp)
/* 0070 */ lui    $v1, 0x8
/* 0074 */ lui    $t2, 0x1
/* 0078 */ lui    $t3, 0x2
/* 007C */ addiu  $v0, $v0, %lo(data_150)
/* 0080 */ addiu  $t0, $t0, %lo(data_114)
/* 0084 */ addiu  $t1, $t1, %lo(data_128)
/* 0088 */ addiu  $t4, $t4, %lo(data_188)
/* 008C */ addiu  $t5, $t5, %lo(data_194)
/* 0090 */ addiu  $t6, $zero, 0x12
/* 0094 */ addiu  $t7, $zero, 0x4
/* 0098 */ lw     $at, GOT_ro($gp)
/* 009C */ sh     $t6, 0x5C($sp)
/* 00A0 */ sw     $t7, 0x48($sp)
/* 00A4 */ addiu  $t8, $zero, 0x9
/* 00A8 */ addiu  $t9, $zero, 0x8
/* 00AC */ addiu  $t6, $zero, 0x9
/* 00B0 */ addiu  $t7, $zero, 0x2
/* 00B4 */ sh     $t8, 0x74($sp)
/* 00B8 */ sw     $t9, 0x60($sp)
/* 00BC */ sw     $t7, 0x78($sp)
/* 00C0 */ lwc1   $f4, %lo(ro_8)($at)
/* 00C4 */ sh     $t6, 0x8C($sp)
/* 00C8 */ addiu  $t8, $zero, 0x12
/* 00CC */ addiu  $t9, $zero, 0x2
/* 00D0 */ sh     $t6, 0xBC($sp)
/* 00D4 */ addiu  $t7, $zero, 0x8
/* 00D8 */ sh     $t8, 0xA4($sp)
/* 00DC */ sw     $t9, 0x90($sp)
/* 00E0 */ sw     $t7, 0xA8($sp)
/* 00E4 */ lui    $at, 0x434D
/* 00E8 */ addiu  $t6, $zero, 0x1
/* 00EC */ mtc1   $at, $f6
/* 00F0 */ addiu  $t8, $zero, 0x1
/* 00F4 */ ori    $t9, $zero, 0x8000
/* 00F8 */ sb     $t6, 0x106($sp)
/* 00FC */ addiu  $t7, $zero, 0x12
/* 0100 */ sh     $t8, 0xD4($sp)
/* 0104 */ sw     $t9, 0xC0($sp)
/* 0108 */ lui    $at, 0x42FA
/* 010C */ sh     $t7, 0x104($sp)
/* 0110 */ addiu  $t6, $zero, 0x9
/* 0114 */ mtc1   $at, $f8
/* 0118 */ addiu  $t8, $zero, 0x4
/* 011C */ addiu  $t9, $zero, 0x1
/* 0120 */ sh     $t6, 0x11C($sp)
/* 0124 */ addiu  $t7, $zero, 0x2
/* 0128 */ lui    $at, 0x4120
/* 012C */ sw     $t8, 0xF0($sp)
/* 0130 */ sb     $t9, 0x11E($sp)
/* 0134 */ addiu  $t6, $zero, 0x1
/* 0138 */ mtc1   $at, $f10
/* 013C */ sw     $t7, 0x108($sp)
/* 0140 */ addiu  $t8, $zero, 0x1
/* 0144 */ addiu  $t9, $zero, 0x9C
/* 0148 */ sb     $t6, 0x14E($sp)
/* 014C */ sb     $t7, 0x166($sp)
/* 0150 */ lui    $at, 0x4316
/* 0154 */ sb     $t8, 0x136($sp)
/* 0158 */ sh     $t9, 0x134($sp)
/* 015C */ addiu  $t6, $zero, 0x9
/* 0160 */ addiu  $t7, $zero, 0x8
/* 0164 */ swc1   $f4, 0x80($sp)
/* 0168 */ mtc1   $at, $f4
/* 016C */ addiu  $t8, $zero, 0x9D
/* 0170 */ addiu  $t9, $zero, 0x3
/* 0174 */ sh     $t6, 0x17C($sp)
/* 0178 */ sw     $t7, 0x168($sp)
/* 017C */ lui    $at, 0x4120
/* 0180 */ sh     $t8, 0x164($sp)
/* 0184 */ sb     $t9, 0x17E($sp)
/* 0188 */ addiu  $t6, $zero, 0x100
/* 018C */ addiu  $t7, $zero, 0x3
/* 0190 */ swc1   $f6, 0xAC($sp)
/* 0194 */ mtc1   $at, $f6
/* 0198 */ addiu  $t8, $zero, 0x3
/* 019C */ addiu  $t9, $zero, 0x12
/* 01A0 */ sw     $t6, 0x180($sp)
/* 01A4 */ sb     $t7, 0x1AE($sp)
/* 01A8 */ lui    $at, 0x431B
/* 01AC */ sb     $t8, 0x196($sp)
/* 01B0 */ sh     $t9, 0x194($sp)
/* 01B4 */ addiu  $t6, $zero, 0x3
/* 01B8 */ addiu  $t7, $zero, 0x4
/* 01BC */ swc1   $f8, 0xC8($sp)
/* 01C0 */ mtc1   $at, $f8
/* 01C4 */ addiu  $t8, $zero, 0x5
/* 01C8 */ addiu  $t9, $zero, 0x2
/* 01CC */ sb     $t6, 0x1C6($sp)
/* 01D0 */ sh     $t7, 0x1C4($sp)
/* 01D4 */ lui    $at, 0xC120
/* 01D8 */ sh     $t8, 0x1AC($sp)
/* 01DC */ sw     $t9, 0x198($sp)
/* 01E0 */ addiu  $t6, $zero, 0x4
/* 01E4 */ addiu  $t7, $zero, 0x9
/* 01E8 */ swc1   $f10, 0xE0($sp)
/* 01EC */ mtc1   $at, $f10
/* 01F0 */ addiu  $t8, $zero, 0x2
/* 01F4 */ addiu  $t9, $zero, 0x3
/* 01F8 */ sb     $t6, 0x1F6($sp)
/* 01FC */ sh     $t7, 0x1F4($sp)
/* 0200 */ sw     $t8, 0x1B0($sp)
/* 0204 */ sb     $t9, 0x1DE($sp)
/* 0208 */ lui    $at, 0xC1F0
/* 020C */ addiu  $t6, $zero, 0x12
/* 0210 */ addiu  $t7, $zero, 0x100
/* 0214 */ swc1   $f4, 0x110($sp)
/* 0218 */ mtc1   $at, $f4
/* 021C */ addiu  $t8, $zero, 0x8
/* 0220 */ addiu  $t9, $zero, 0x4
/* 0224 */ sh     $t6, 0x20C($sp)
/* 0228 */ sw     $t7, 0x1F8($sp)
/* 022C */ sw     $t8, 0x1E0($sp)
/* 0230 */ sb     $t9, 0x20E($sp)
/* 0234 */ lui    $at, 0xC120
/* 0238 */ addiu  $t6, $zero, 0x2
/* 023C */ addiu  $t7, $zero, 0x4
/* 0240 */ swc1   $f6, 0x140($sp)
/* 0244 */ mtc1   $at, $f6
/* 0248 */ addiu  $t8, $zero, 0x4
/* 024C */ addiu  $t9, $zero, 0x5
/* 0250 */ sw     $t6, 0x210($sp)
/* 0254 */ sb     $t7, 0x23E($sp)
/* 0258 */ sh     $t9, 0x224($sp)
/* 025C */ addiu  $t6, $zero, 0x5
/* 0260 */ addiu  $t7, $zero, 0x2
/* 0264 */ lui    $at, 0x4000
/* 0268 */ sb     $t8, 0x226($sp)
/* 026C */ sh     $t8, 0x23C($sp)
/* 0270 */ addiu  $t9, $zero, 0x2
/* 0274 */ sb     $t6, 0x256($sp)
/* 0278 */ sh     $t7, 0x254($sp)
/* 027C */ swc1   $f8, 0x170($sp)
/* 0280 */ swc1   $f10, 0x18C($sp)
/* 0284 */ mtc1   $at, $f8
/* 0288 */ mtc1   $at, $f10
/* 028C */ sw     $t9, 0x228($sp)
/* 0290 */ addiu  $t8, $zero, 0x1000
/* 0294 */ addiu  $t6, $zero, 0x9D
/* 0298 */ addiu  $t7, $zero, 0x6
/* 029C */ sw     $t8, 0x240($sp)
/* 02A0 */ addiu  $t9, $zero, 0x6
/* 02A4 */ sh     $t6, 0x26C($sp)
/* 02A8 */ sb     $t7, 0x286($sp)
/* 02AC */ lui    $at, 0xC1F0
/* 02B0 */ swc1   $f4, 0x1D0($sp)
/* 02B4 */ mtc1   $at, $f4
/* 02B8 */ addiu  $t8, $zero, 0x9B
/* 02BC */ addiu  $t6, $zero, 0x12
/* 02C0 */ addiu  $t7, $zero, 0x4
/* 02C4 */ sb     $t9, 0x26E($sp)
/* 02C8 */ sh     $t8, 0x284($sp)
/* 02CC */ sb     $t9, 0x29E($sp)
/* 02D0 */ sh     $t6, 0x29C($sp)
/* 02D4 */ sw     $t7, 0x288($sp)
/* 02D8 */ addiu  $t8, $zero, 0x6
/* 02DC */ addiu  $t9, $zero, 0x12
/* 02E0 */ addiu  $t6, $zero, 0x2
/* 02E4 */ addiu  $t7, $zero, 0x6
/* 02E8 */ sb     $zero, 0x5E($sp)
/* 02EC */ sw     $v0, 0x58($sp)
/* 02F0 */ swc1   $f0, 0x4C($sp)
/* 02F4 */ swc1   $f0, 0x50($sp)
/* 02F8 */ swc1   $f0, 0x54($sp)
/* 02FC */ sb     $zero, 0x76($sp)
/* 0300 */ sw     $t0, 0x70($sp)
/* 0304 */ swc1   $f12, 0x64($sp)
/* 0308 */ swc1   $f12, 0x68($sp)
/* 030C */ swc1   $f0, 0x6C($sp)
/* 0310 */ sb     $zero, 0x8E($sp)
/* 0314 */ sw     $t1, 0x88($sp)
/* 0318 */ swc1   $f2, 0x7C($sp)
/* 031C */ swc1   $f2, 0x84($sp)
/* 0320 */ sb     $zero, 0xA6($sp)
/* 0324 */ sw     $v0, 0xA0($sp)
/* 0328 */ swc1   $f18, 0x94($sp)
/* 032C */ swc1   $f2, 0x98($sp)
/* 0330 */ swc1   $f18, 0x9C($sp)
/* 0334 */ sb     $zero, 0xBE($sp)
/* 0338 */ sw     $t1, 0xB8($sp)
/* 033C */ swc1   $f0, 0xB0($sp)
/* 0340 */ swc1   $f0, 0xB4($sp)
/* 0344 */ sb     $zero, 0xD6($sp)
/* 0348 */ sw     $zero, 0xD0($sp)
/* 034C */ swc1   $f12, 0xC4($sp)
/* 0350 */ swc1   $f0, 0xCC($sp)
/* 0354 */ sb     $zero, 0xEE($sp)
/* 0358 */ sh     $zero, 0xEC($sp)
/* 035C */ sw     $zero, 0xE8($sp)
/* 0360 */ sw     $v1, 0xD8($sp)
/* 0364 */ swc1   $f0, 0xDC($sp)
/* 0368 */ swc1   $f0, 0xE4($sp)
/* 036C */ sw     $v0, 0x100($sp)
/* 0370 */ swc1   $f12, 0xF4($sp)
/* 0374 */ swc1   $f0, 0xF8($sp)
/* 0378 */ swc1   $f0, 0xFC($sp)
/* 037C */ sw     $t1, 0x118($sp)
/* 0380 */ swc1   $f2, 0x10C($sp)
/* 0384 */ swc1   $f2, 0x114($sp)
/* 0388 */ sw     $zero, 0x130($sp)
/* 038C */ sw     $t2, 0x120($sp)
/* 0390 */ swc1   $f0, 0x124($sp)
/* 0394 */ swc1   $f0, 0x128($sp)
/* 0398 */ swc1   $f0, 0x12C($sp)
/* 039C */ sh     $zero, 0x14C($sp)
/* 03A0 */ sw     $zero, 0x148($sp)
/* 03A4 */ sw     $v1, 0x138($sp)
/* 03A8 */ swc1   $f0, 0x13C($sp)
/* 03AC */ swc1   $f0, 0x144($sp)
/* 03B0 */ sw     $zero, 0x160($sp)
/* 03B4 */ sw     $t3, 0x150($sp)
/* 03B8 */ swc1   $f0, 0x154($sp)
/* 03BC */ swc1   $f0, 0x158($sp)
/* 03C0 */ swc1   $f0, 0x15C($sp)
/* 03C4 */ sw     $t0, 0x178($sp)
/* 03C8 */ swc1   $f12, 0x16C($sp)
/* 03CC */ swc1   $f0, 0x174($sp)
/* 03D0 */ sw     $v0, 0x190($sp)
/* 03D4 */ swc1   $f0, 0x184($sp)
/* 03D8 */ swc1   $f0, 0x188($sp)
/* 03DC */ sw     $t4, 0x1A8($sp)
/* 03E0 */ swc1   $f14, 0x19C($sp)
/* 03E4 */ swc1   $f2, 0x1A0($sp)
/* 03E8 */ swc1   $f14, 0x1A4($sp)
/* 03EC */ sw     $t5, 0x1C0($sp)
/* 03F0 */ swc1   $f16, 0x1B4($sp)
/* 03F4 */ swc1   $f2, 0x1B8($sp)
/* 03F8 */ swc1   $f16, 0x1BC($sp)
/* 03FC */ sh     $zero, 0x1DC($sp)
/* 0400 */ sw     $zero, 0x1D8($sp)
/* 0404 */ sw     $v1, 0x1C8($sp)
/* 0408 */ swc1   $f0, 0x1CC($sp)
/* 040C */ swc1   $f0, 0x1D4($sp)
/* 0410 */ sw     $t0, 0x1F0($sp)
/* 0414 */ swc1   $f12, 0x1E4($sp)
/* 0418 */ swc1   $f12, 0x1E8($sp)
/* 041C */ swc1   $f0, 0x1EC($sp)
/* 0420 */ sw     $v0, 0x208($sp)
/* 0424 */ swc1   $f0, 0x1FC($sp)
/* 0428 */ swc1   $f0, 0x200($sp)
/* 042C */ sw     $t4, 0x220($sp)
/* 0430 */ swc1   $f16, 0x214($sp)
/* 0434 */ swc1   $f2, 0x218($sp)
/* 0438 */ swc1   $f16, 0x21C($sp)
/* 043C */ sw     $t5, 0x238($sp)
/* 0440 */ swc1   $f14, 0x22C($sp)
/* 0444 */ swc1   $f2, 0x230($sp)
/* 0448 */ swc1   $f14, 0x234($sp)
/* 044C */ sw     $zero, 0x250($sp)
/* 0450 */ swc1   $f2, 0x244($sp)
/* 0454 */ swc1   $f0, 0x248($sp)
/* 0458 */ swc1   $f0, 0x24C($sp)
/* 045C */ sw     $zero, 0x268($sp)
/* 0460 */ sw     $t3, 0x258($sp)
/* 0464 */ swc1   $f0, 0x25C($sp)
/* 0468 */ swc1   $f0, 0x260($sp)
/* 046C */ swc1   $f0, 0x264($sp)
/* 0470 */ sw     $zero, 0x280($sp)
/* 0474 */ sw     $t2, 0x270($sp)
/* 0478 */ swc1   $f0, 0x274($sp)
/* 047C */ swc1   $f0, 0x278($sp)
/* 0480 */ swc1   $f0, 0x27C($sp)
/* 0484 */ sw     $v0, 0x298($sp)
/* 0488 */ swc1   $f0, 0x28C($sp)
/* 048C */ swc1   $f0, 0x290($sp)
/* 0490 */ swc1   $f0, 0x294($sp)
/* 0494 */ sb     $t8, 0x2B6($sp)
/* 0498 */ sh     $t9, 0x2B4($sp)
/* 049C */ sw     $v0, 0x2B0($sp)
/* 04A0 */ sw     $t6, 0x2A0($sp)
/* 04A4 */ swc1   $f2, 0x2A8($sp)
/* 04A8 */ sb     $t7, 0x2CE($sp)
/* 04AC */ sh     $zero, 0x2CC($sp)
/* 04B0 */ sw     $zero, 0x2C8($sp)
/* 04B4 */ sw     $v1, 0x2B8($sp)
/* 04B8 */ swc1   $f0, 0x2BC($sp)
/* 04BC */ swc1   $f0, 0x2C4($sp)
/* 04C0 */ sb     $zero, 0x3A0($sp)
/* 04C4 */ sw     $a0, 0x34C($sp)
/* 04C8 */ sh     $a1, 0x38C($sp)
/* 04CC */ swc1   $f0, 0x374($sp)
/* 04D0 */ swc1   $f0, 0x378($sp)
/* 04D4 */ swc1   $f0, 0x37C($sp)
/* 04D8 */ swc1   $f0, 0x368($sp)
/* 04DC */ swc1   $f0, 0x36C($sp)
/* 04E0 */ swc1   $f0, 0x370($sp)
/* 04E4 */ swc1   $f6, 0x204($sp)
/* 04E8 */ swc1   $f8, 0x2A4($sp)
/* 04EC */ swc1   $f10, 0x2AC($sp)
/* 04F0 */ swc1   $f4, 0x2C0($sp)
/* 04F4 */ addiu  $t8, $zero, 0x1
/* 04F8 */ sw     $t8, 0x388($sp)
/* 04FC */ lw     $t8, GOT_data($gp)
/* 0500 */ addiu  $t9, $zero, 0x12
/* 0504 */ addiu  $t6, $zero, 0xC
/* 0508 */ lh     $t8, %lo(data_19C)($t8)
/* 050C */ sb     $t9, 0x3A1($sp)
/* 0510 */ sb     $t6, 0x3A3($sp)
/* 0514 */ sh     $t8, 0x38E($sp)
/* 0518 */ lw     $t8, GOT_data($gp)
/* 051C */ lw     $t6, GOT_data($gp)
/* 0520 */ lw     $t9, GOT_data($gp)
/* 0524 */ addiu  $a1, $zero, 0x3
/* 0528 */ lh     $t6, %lo(data_1A0)($t6)
/* 052C */ lh     $t9, %lo(data_19C+2)($t9)
/* 0530 */ addiu  $t7, $zero, 0x1B
/* 0534 */ sll    $a0, $a1, 1
/* 0538 */ addiu  $t8, $t8, %lo(data_19C)
/* 053C */ sb     $t7, 0x3A5($sp)
/* 0540 */ addu   $v1, $a0, $t8
/* 0544 */ lui    $ra, 0x100
/* 0548 */ addiu  $t7, $sp, 0x348
/* 054C */ ori    $ra, $ra, 0x82
/* 0550 */ addu   $v0, $a0, $t7
/* 0554 */ sh     $t6, 0x392($sp)
/* 0558 */ sh     $t9, 0x390($sp)
/* 055C */ swc1   $f2, 0x380($sp)
/* 0560 */ sw     $zero, 0x384($sp)
/* 0564 */ sb     $zero, 0x3A2($sp)
/* 0568 */ sw     $ra, 0x39C($sp)
/* 056C */ lh     $t9, 0x0($v1)
/* 0570 */ lh     $t6, 0x2($v1)
/* 0574 */ lh     $t7, 0x4($v1)
/* 0578 */ lh     $t8, 0x6($v1)
/* 057C */ sh     $t9, 0x46($v0)
/* 0580 */ sh     $t6, 0x48($v0)
/* 0584 */ sh     $t7, 0x4A($v0)
/* 0588 */ sh     $t8, 0x4C($v0)
/* 058C */ lw     $ra, 0x39C($sp)
/* 0590 */ addiu  $t9, $sp, 0x48
/* 0594 */ sw     $t9, 0x348($sp)
/* 0598 */ or     $ra, $ra, $a3
/* 059C */ andi   $t6, $ra, 0x1
/* 05A0 */ beqz   $t6, .L618
/* 05A4 */ sw     $ra, 0x39C($sp)
/* 05A8 */ lw     $t7, 0x34C($sp)
/* 05AC */ lwc1   $f6, 0x374($sp)
/* 05B0 */ lwc1   $f8, 0x374($sp)
/* 05B4 */ beql   $t7, $zero, .L5F0
/* 05B8 */ lwc1   $f10, 0xC($a2)
/* 05BC */ lwc1   $f8, 0x18($t7)
/* 05C0 */ lwc1   $f4, 0x378($sp)
/* 05C4 */ add.s  $f10, $f6, $f8
/* 05C8 */ swc1   $f10, 0x374($sp)
/* 05CC */ lwc1   $f6, 0x1C($t7)
/* 05D0 */ lwc1   $f10, 0x37C($sp)
/* 05D4 */ add.s  $f8, $f4, $f6
/* 05D8 */ swc1   $f8, 0x378($sp)
/* 05DC */ lwc1   $f4, 0x20($t7)
/* 05E0 */ add.s  $f6, $f10, $f4
/* 05E4 */ b      .L618
/* 05E8 */ swc1   $f6, 0x37C($sp)
/* 05EC */ lwc1   $f10, 0xC($a2)
.L5F0:
/* 05F0 */ lwc1   $f6, 0x378($sp)
/* 05F4 */ add.s  $f4, $f8, $f10
/* 05F8 */ swc1   $f4, 0x374($sp)
/* 05FC */ lwc1   $f8, 0x10($a2)
/* 0600 */ lwc1   $f4, 0x37C($sp)
/* 0604 */ add.s  $f10, $f6, $f8
/* 0608 */ swc1   $f10, 0x378($sp)
/* 060C */ lwc1   $f6, 0x14($a2)
/* 0610 */ add.s  $f8, $f4, $f6
/* 0614 */ swc1   $f8, 0x37C($sp)
.L618:
/* 0618 */ lw     $t7, GOT_gDLL_modgfx($gp)
/* 061C */ lw     $t9, GOT_data($gp)
/* 0620 */ addiu  $t8, $zero, 0x10
/* 0624 */ lw     $t7, 0x0($t7)
/* 0628 */ addiu  $t6, $zero, 0x45
/* 062C */ addiu  $t9, $t9, %lo(data_B4)
/* 0630 */ sw     $t9, 0x14($sp)
/* 0634 */ sw     $t6, 0x18($sp)
/* 0638 */ sw     $t8, 0x10($sp)
/* 063C */ sw     $zero, 0x1C($sp)
/* 0640 */ lw     $t8, 0x0($t7)
/* 0644 */ lw     $a3, GOT_data($gp)
/* 0648 */ addiu  $a0, $sp, 0x348
/* 064C */ lw     $t9, 0x8($t8)  # gDLL_modgfx[1]
/* 0650 */ or     $a1, $zero, $zero
/* 0654 */ addiu  $a2, $zero, 0x12
/* 0658 */ jalr   $t9
/* 065C */ addiu  $a3, $a3, %lo(data_0)
/* 0660 */ lw     $gp, 0x28($sp)
/* 0664 */ lw     $ra, 0x2C($sp)
/* 0668 */ addiu  $sp, $sp, 0x3A8
/* 066C */ jr     $ra
/* 0670 */ nop
/* 0674 */ nop
/* 0678 */ nop
/* 067C */ nop

dll_rodata
ro_0:
    .word 0x3F7AE148  # 0.98f
ro_4:
    .word 0x3F828F5C  # 1.02f
ro_8:
    .word 0x3C23D70A  # 0.01f
    .word 0x00000000

dll_data
data_0:
    .word 0x03E80000
    .word 0x00000000
    .word 0x000002C3
    .word 0x0000FD3D
    .word 0x000F0000
    .word 0x00000000
    .word 0xFC18001F
    .word 0x0000FD3D
    .word 0x0000FD3D
    .word 0x002F0000
    .word 0xFC180000
    .word 0x0000003F
    .word 0x0000FD3D
    .word 0x000002C3
    .word 0x004F0000
    .word 0x00000000
    .word 0x03E8005F
    .word 0x000002C3
    .word 0x000002C3
    .word 0x006F0000
    .word 0x03E80000
    .word 0x0000007F
    .word 0x000003E8
    .word 0x07D00000
    .word 0x0000001F
    .word 0x02C307D0
    .word 0xFD3D000F
    .word 0x001F0000
    .word 0x07D0FC18
    .word 0x001F001F
    .word 0xFD3D07D0
    .word 0xFD3D002F
    .word 0x001FFC18
    .word 0x07D00000
    .word 0x003F001F
    .word 0xFD3D07D0
    .word 0x02C3004F
    .word 0x001F0000
    .word 0x07D003E8
    .word 0x005F001F
    .word 0x02C307D0
    .word 0x02C3006F
    .word 0x001F03E8
    .word 0x07D00000
    .word 0x007F001F
data_B4:
    .word 0x00000001
    .word 0x000A0000
    .word 0x000A0009
    .word 0x00010002
    .word 0x000B0001
    .word 0x000B000A
    .word 0x00020003
    .word 0x000C0002
    .word 0x000C000B
    .word 0x00030004
    .word 0x000D0003
    .word 0x000D000C
    .word 0x00040005
    .word 0x000E0004
    .word 0x000E000D
    .word 0x00050006
    .word 0x000F0005
    .word 0x000F000E
    .word 0x00060007
    .word 0x00100006
    .word 0x0010000F
    .word 0x00070008
    .word 0x00110007
    .word 0x00110010
data_114:
    .word 0x00000001
    .word 0x00020003
    .word 0x00040005
    .word 0x00060007
    .word 0x00080000
data_128:
    .word 0x0009000A
    .word 0x000B000C
    .word 0x000D000E
    .word 0x000F0010
    .word 0x00110000
    .word 0x00120013
    .word 0x00140015
    .word 0x00160017
    .word 0x00180019
    .word 0x001A0000
data_150:
    .word 0x00000001
    .word 0x00020003
    .word 0x00040005
    .word 0x00060007
    .word 0x00080009
    .word 0x000A000B
    .word 0x000C000D
    .word 0x000E000F
    .word 0x00100011
    .word 0x00000002
    .word 0x00040006
    .word 0x0008000A
    .word 0x000C000E
    .word 0x00100000
data_188:
    .word 0x0009000B
    .word 0x000D000F
    .word 0x00110000
data_194:
    .word 0x000A000C
    .word 0x000E0010
data_19C:
    .word 0x0000002D
data_1A0:
    .word 0x00000012
    .word 0x00120000
    .word 0x001E0000
    .word 0x00000000
