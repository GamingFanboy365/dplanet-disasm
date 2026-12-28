# DLL 148 (id 0x102C): modgfx44 (effect script for modgfx (DLL 14))
# text 0x5C0, rodata 0x20, data 0x2F0, bss 0x0
.include "dll.inc"

dll_header 1, 1, 1
dll_ctor   modgfx44_ctor
dll_dtor   modgfx44_dtor
dll_export modgfx44_start  # 0
dll_header_end

dll_got
got_import gDLL_modgfx, 0x10
dll_gp_relocs
    .word modgfx44_start
dll_data_relocs
dll_got_end

dll_text

glabel modgfx44_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel modgfx44_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# shrine: turning grey mist ring, smaller than modgfx43, 940 ticks
# export 0
glabel modgfx44_start
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ lw     $at, GOT_ro($gp)
/* 0028 */ lw     $v0, GOT_data($gp)
/* 002C */ lw     $t0, GOT_data($gp)
/* 0030 */ lwc1   $f2, %lo(ro_0)($at)
/* 0034 */ lw     $at, GOT_ro($gp)
/* 0038 */ addiu  $sp, $sp, -0x3A8
/* 003C */ mtc1   $zero, $f0
/* 0040 */ lwc1   $f12, %lo(ro_4)($at)
/* 0044 */ lui    $at, 0xC080
/* 0048 */ mtc1   $at, $f14
/* 004C */ lui    $at, 0xC248
/* 0050 */ mtc1   $at, $f16
/* 0054 */ lw     $at, GOT_ro($gp)
/* 0058 */ sw     $ra, 0x2C($sp)
/* 005C */ sw     $gp, 0x28($sp)
/* 0060 */ addiu  $t1, $sp, 0x48
/* 0064 */ lui    $v1, 0x40
/* 0068 */ addiu  $v0, $v0, %lo(data_260)
/* 006C */ addiu  $t0, $t0, %lo(data_2A8)
/* 0070 */ lwc1   $f18, %lo(ro_8)($at)
/* 0074 */ lui    $at, 0x4100
/* 0078 */ mtc1   $at, $f4
/* 007C */ lui    $at, 0x4200
/* 0080 */ mtc1   $at, $f6
/* 0084 */ lui    $at, 0x40A0
/* 0088 */ mtc1   $at, $f8
/* 008C */ lw     $at, GOT_ro($gp)
/* 0090 */ swc1   $f4, 0xC4($sp)
/* 0094 */ swc1   $f6, 0xC8($sp)
/* 0098 */ lwc1   $f10, %lo(ro_C)($at)
/* 009C */ lw     $at, GOT_ro($gp)
/* 00A0 */ addiu  $t9, $zero, 0x9
/* 00A4 */ swc1   $f8, 0xCC($sp)
/* 00A8 */ lwc1   $f4, %lo(ro_10)($at)
/* 00AC */ lw     $at, GOT_ro($gp)
/* 00B0 */ sh     $t9, 0x74($sp)
/* 00B4 */ lw     $t9, GOT_data($gp)
/* 00B8 */ lwc1   $f6, %lo(ro_14)($at)
/* 00BC */ lui    $at, 0x4302
/* 00C0 */ mtc1   $at, $f8
/* 00C4 */ lui    $at, 0x40C0
/* 00C8 */ swc1   $f10, 0xDC($sp)
/* 00CC */ mtc1   $at, $f10
/* 00D0 */ addiu  $t8, $zero, 0x2
/* 00D4 */ lui    $at, 0x4080
/* 00D8 */ swc1   $f4, 0xE0($sp)
/* 00DC */ mtc1   $at, $f4
/* 00E0 */ sw     $t8, 0x48($sp)
/* 00E4 */ addiu  $t9, $t9, %lo(data_204)
/* 00E8 */ addiu  $t8, $zero, 0x9
/* 00EC */ sw     $t9, 0xA0($sp)
/* 00F0 */ lui    $at, 0x40C0
/* 00F4 */ swc1   $f6, 0xE4($sp)
/* 00F8 */ mtc1   $at, $f6
/* 00FC */ sh     $t8, 0xA4($sp)
/* 0100 */ addiu  $t9, $zero, 0x1
/* 0104 */ addiu  $t8, $zero, 0x2
/* 0108 */ sb     $t9, 0x106($sp)
/* 010C */ lui    $at, 0xC100
/* 0110 */ swc1   $f8, 0x124($sp)
/* 0114 */ mtc1   $at, $f8
/* 0118 */ addiu  $t9, $zero, 0x12
/* 011C */ sw     $t8, 0xD8($sp)
/* 0120 */ sb     $t8, 0x136($sp)
/* 0124 */ sh     $t9, 0x134($sp)
/* 0128 */ lui    $at, 0xC200
/* 012C */ swc1   $f10, 0x13C($sp)
/* 0130 */ mtc1   $at, $f10
/* 0134 */ addiu  $t8, $zero, 0x24
/* 0138 */ addiu  $t9, $zero, 0x4000
/* 013C */ sw     $t9, 0x150($sp)
/* 0140 */ lui    $at, 0xC0A0
/* 0144 */ swc1   $f4, 0x140($sp)
/* 0148 */ mtc1   $at, $f4
/* 014C */ sh     $t8, 0x164($sp)
/* 0150 */ sh     $t8, 0x1AC($sp)
/* 0154 */ addiu  $t9, $zero, 0x100
/* 0158 */ sw     $t9, 0x198($sp)
/* 015C */ addiu  $t8, $zero, 0x4000
/* 0160 */ lui    $at, 0xC416
/* 0164 */ swc1   $f6, 0x144($sp)
/* 0168 */ mtc1   $at, $f6
/* 016C */ sw     $t8, 0x1C8($sp)
/* 0170 */ addiu  $t9, $zero, 0x4
/* 0174 */ sb     $t9, 0x1F6($sp)
/* 0178 */ addiu  $t8, $zero, 0x4
/* 017C */ lui    $at, 0x4000
/* 0180 */ swc1   $f8, 0x16C($sp)
/* 0184 */ mtc1   $at, $f8
/* 0188 */ sb     $t8, 0x226($sp)
/* 018C */ addiu  $t9, $zero, 0x24
/* 0190 */ sh     $t9, 0x224($sp)
/* 0194 */ lui    $at, 0x3F80
/* 0198 */ subu   $t8, $t1, $t1
/* 019C */ swc1   $f10, 0x170($sp)
/* 01A0 */ mtc1   $at, $f10
/* 01A4 */ addiu  $t9, $t8, 0x1E0
/* 01A8 */ lui    $at, 0x4000
/* 01AC */ swc1   $f4, 0x174($sp)
/* 01B0 */ mtc1   $at, $f4
/* 01B4 */ lui    $at, 0x3F80
/* 01B8 */ swc1   $f6, 0x1EC($sp)
/* 01BC */ mtc1   $at, $f6
/* 01C0 */ addiu  $at, $zero, 0x18
/* 01C4 */ div    $zero, $t9, $at
/* 01C8 */ addiu  $t6, $zero, 0x9
/* 01CC */ sh     $t6, 0x5C($sp)
/* 01D0 */ lw     $t6, GOT_data($gp)
/* 01D4 */ lw     $t7, GOT_data($gp)
/* 01D8 */ addiu  $t4, $zero, 0x2
/* 01DC */ addiu  $t5, $zero, 0x9
/* 01E0 */ lw     $t3, GOT_data($gp)
/* 01E4 */ sw     $t4, 0x60($sp)
/* 01E8 */ sh     $t5, 0x8C($sp)
/* 01EC */ addiu  $t6, $t6, %lo(data_1F0)
/* 01F0 */ sw     $t6, 0x88($sp)
/* 01F4 */ addiu  $t4, $zero, 0x24
/* 01F8 */ addiu  $t5, $zero, 0x4
/* 01FC */ sh     $t4, 0xBC($sp)
/* 0200 */ sw     $t5, 0xA8($sp)
/* 0204 */ addiu  $t6, $zero, 0x1
/* 0208 */ addiu  $t7, $t7, %lo(data_1C8)
/* 020C */ sw     $t7, 0x58($sp)
/* 0210 */ sb     $t6, 0xEE($sp)
/* 0214 */ addiu  $t4, $zero, 0x4000
/* 0218 */ addiu  $t5, $zero, 0x1
/* 021C */ addiu  $t3, $t3, %lo(data_1DC)
/* 0220 */ sw     $t3, 0x70($sp)
/* 0224 */ addiu  $t7, $zero, 0x2
/* 0228 */ sw     $t4, 0xF0($sp)
/* 022C */ sb     $t5, 0x11E($sp)
/* 0230 */ addiu  $t6, $zero, 0x24
/* 0234 */ sw     $t7, 0x78($sp)
/* 0238 */ addiu  $t3, $zero, 0x2
/* 023C */ sh     $t6, 0x11C($sp)
/* 0240 */ addiu  $t4, $zero, 0x2
/* 0244 */ addiu  $t5, $zero, 0x24
/* 0248 */ sw     $t3, 0x90($sp)
/* 024C */ addiu  $t7, $zero, 0x24
/* 0250 */ addiu  $t6, $zero, 0x2
/* 0254 */ sh     $t7, 0xEC($sp)
/* 0258 */ addiu  $t3, $zero, 0x24
/* 025C */ sb     $t4, 0x14E($sp)
/* 0260 */ sh     $t5, 0x14C($sp)
/* 0264 */ sw     $t6, 0x138($sp)
/* 0268 */ sb     $t4, 0x196($sp)
/* 026C */ sh     $t5, 0x194($sp)
/* 0270 */ sh     $t3, 0x104($sp)
/* 0274 */ addiu  $t7, $zero, 0x100
/* 0278 */ addiu  $t6, $zero, 0x100
/* 027C */ addiu  $t4, $zero, 0x24
/* 0280 */ addiu  $t5, $zero, 0x4000
/* 0284 */ sw     $t7, 0x108($sp)
/* 0288 */ addiu  $t3, $zero, 0x4
/* 028C */ sw     $t6, 0x180($sp)
/* 0290 */ sh     $t4, 0x1C4($sp)
/* 0294 */ sw     $t5, 0x1B0($sp)
/* 0298 */ sw     $t3, 0x120($sp)
/* 029C */ addiu  $t7, $zero, 0x2
/* 02A0 */ addiu  $t6, $zero, 0x4
/* 02A4 */ addiu  $t4, $zero, 0x100
/* 02A8 */ addiu  $t5, $zero, 0x4
/* 02AC */ sb     $t7, 0x166($sp)
/* 02B0 */ addiu  $t3, $zero, 0x2
/* 02B4 */ sb     $t6, 0x1DE($sp)
/* 02B8 */ sw     $t4, 0x1E0($sp)
/* 02BC */ sb     $t5, 0x20E($sp)
/* 02C0 */ sb     $t3, 0x17E($sp)
/* 02C4 */ addiu  $t7, $zero, 0x3
/* 02C8 */ addiu  $t6, $zero, 0x12
/* 02CC */ addiu  $t4, $zero, 0x3
/* 02D0 */ addiu  $t5, $zero, 0x9
/* 02D4 */ sb     $t7, 0x1AE($sp)
/* 02D8 */ addiu  $t3, $zero, 0x3
/* 02DC */ sw     $t4, 0x388($sp)
/* 02E0 */ sw     $t5, 0x384($sp)
/* 02E4 */ lw     $t5, GOT_data($gp)
/* 02E8 */ lw     $t4, GOT_data($gp)
/* 02EC */ lw     $t8, GOT_data($gp)
/* 02F0 */ sb     $t3, 0x1C6($sp)
/* 02F4 */ addiu  $t7, $zero, 0x24
/* 02F8 */ sh     $t6, 0x20C($sp)
/* 02FC */ sb     $t6, 0x3A1($sp)
/* 0300 */ lw     $t6, GOT_data($gp)
/* 0304 */ sh     $t7, 0x1DC($sp)
/* 0308 */ addiu  $t3, $zero, 0x24
/* 030C */ sh     $a1, 0x38C($sp)
/* 0310 */ sh     $t3, 0x1F4($sp)
/* 0314 */ addiu  $t7, $zero, 0x4
/* 0318 */ sw     $a0, 0x34C($sp)
/* 031C */ addiu  $a1, $zero, 0x3
/* 0320 */ lh     $t5, %lo(data_2CC+2)($t5)
/* 0324 */ lh     $t4, %lo(data_2CC)($t4)
/* 0328 */ sw     $v1, 0xC0($sp)
/* 032C */ sw     $v1, 0x168($sp)
/* 0330 */ sw     $t7, 0x1F8($sp)
/* 0334 */ addiu  $t3, $zero, 0x2
/* 0338 */ sll    $a0, $a1, 1
/* 033C */ addiu  $t8, $t8, %lo(data_2CC)
/* 0340 */ lh     $t6, %lo(data_2D0)($t6)
/* 0344 */ sw     $t3, 0x210($sp)
/* 0348 */ addiu  $t7, $zero, 0x10
/* 034C */ addu   $v1, $a0, $t8
/* 0350 */ sb     $t7, 0x3A3($sp)
/* 0354 */ lui    $t2, 0x400
/* 0358 */ mflo   $t3
/* 035C */ sw     $v0, 0xB8($sp)
/* 0360 */ sw     $v0, 0xE8($sp)
/* 0364 */ sw     $v0, 0x100($sp)
/* 0368 */ sw     $v0, 0x118($sp)
/* 036C */ sw     $v0, 0x148($sp)
/* 0370 */ sw     $v0, 0x160($sp)
/* 0374 */ sw     $v0, 0x190($sp)
/* 0378 */ sw     $v0, 0x1A8($sp)
/* 037C */ sw     $v0, 0x1C0($sp)
/* 0380 */ sw     $v0, 0x1D8($sp)
/* 0384 */ sw     $v0, 0x1F0($sp)
/* 0388 */ sw     $v0, 0x220($sp)
/* 038C */ ori    $t2, $t2, 0x484
/* 0390 */ sb     $t3, 0x3A5($sp)
/* 0394 */ addiu  $t7, $sp, 0x348
/* 0398 */ sh     $t5, 0x390($sp)
/* 039C */ sh     $t4, 0x38E($sp)
/* 03A0 */ sb     $zero, 0x5E($sp)
/* 03A4 */ swc1   $f18, 0x4C($sp)
/* 03A8 */ swc1   $f12, 0x50($sp)
/* 03AC */ swc1   $f18, 0x54($sp)
/* 03B0 */ sb     $zero, 0x76($sp)
/* 03B4 */ swc1   $f2, 0x64($sp)
/* 03B8 */ swc1   $f12, 0x68($sp)
/* 03BC */ swc1   $f2, 0x6C($sp)
/* 03C0 */ sb     $zero, 0x8E($sp)
/* 03C4 */ swc1   $f2, 0x7C($sp)
/* 03C8 */ swc1   $f12, 0x80($sp)
/* 03CC */ swc1   $f2, 0x84($sp)
/* 03D0 */ sb     $zero, 0xA6($sp)
/* 03D4 */ swc1   $f2, 0x94($sp)
/* 03D8 */ swc1   $f12, 0x98($sp)
/* 03DC */ swc1   $f2, 0x9C($sp)
/* 03E0 */ sb     $zero, 0xBE($sp)
/* 03E4 */ swc1   $f0, 0xAC($sp)
/* 03E8 */ swc1   $f0, 0xB0($sp)
/* 03EC */ swc1   $f0, 0xB4($sp)
/* 03F0 */ sb     $zero, 0xD6($sp)
/* 03F4 */ sh     $zero, 0xD4($sp)
/* 03F8 */ sw     $zero, 0xD0($sp)
/* 03FC */ swc1   $f0, 0xF4($sp)
/* 0400 */ swc1   $f14, 0xF8($sp)
/* 0404 */ swc1   $f0, 0xFC($sp)
/* 0408 */ swc1   $f0, 0x10C($sp)
/* 040C */ swc1   $f0, 0x110($sp)
/* 0410 */ swc1   $f16, 0x114($sp)
/* 0414 */ sw     $t0, 0x130($sp)
/* 0418 */ swc1   $f0, 0x128($sp)
/* 041C */ swc1   $f0, 0x12C($sp)
/* 0420 */ swc1   $f0, 0x154($sp)
/* 0424 */ swc1   $f14, 0x158($sp)
/* 0428 */ swc1   $f0, 0x15C($sp)
/* 042C */ sh     $zero, 0x17C($sp)
/* 0430 */ sw     $zero, 0x178($sp)
/* 0434 */ swc1   $f0, 0x184($sp)
/* 0438 */ swc1   $f0, 0x188($sp)
/* 043C */ swc1   $f16, 0x18C($sp)
/* 0440 */ swc1   $f0, 0x19C($sp)
/* 0444 */ swc1   $f0, 0x1A0($sp)
/* 0448 */ swc1   $f16, 0x1A4($sp)
/* 044C */ swc1   $f0, 0x1B4($sp)
/* 0450 */ swc1   $f14, 0x1B8($sp)
/* 0454 */ swc1   $f0, 0x1BC($sp)
/* 0458 */ swc1   $f0, 0x1CC($sp)
/* 045C */ swc1   $f14, 0x1D0($sp)
/* 0460 */ swc1   $f0, 0x1D4($sp)
/* 0464 */ swc1   $f0, 0x1E4($sp)
/* 0468 */ swc1   $f0, 0x1E8($sp)
/* 046C */ sw     $t0, 0x208($sp)
/* 0470 */ swc1   $f0, 0x1FC($sp)
/* 0474 */ swc1   $f0, 0x200($sp)
/* 0478 */ swc1   $f0, 0x204($sp)
/* 047C */ sb     $zero, 0x3A0($sp)
/* 0480 */ swc1   $f0, 0x374($sp)
/* 0484 */ swc1   $f0, 0x378($sp)
/* 0488 */ swc1   $f0, 0x37C($sp)
/* 048C */ swc1   $f0, 0x368($sp)
/* 0490 */ swc1   $f0, 0x36C($sp)
/* 0494 */ swc1   $f0, 0x370($sp)
/* 0498 */ sb     $zero, 0x3A2($sp)
/* 049C */ addu   $v0, $a0, $t7
/* 04A0 */ sw     $t2, 0x39C($sp)
/* 04A4 */ swc1   $f8, 0x214($sp)
/* 04A8 */ swc1   $f10, 0x218($sp)
/* 04AC */ swc1   $f4, 0x21C($sp)
/* 04B0 */ swc1   $f6, 0x380($sp)
/* 04B4 */ sh     $t6, 0x392($sp)
/* 04B8 */ lh     $t4, 0x4($v1)
/* 04BC */ lh     $t5, 0x6($v1)
/* 04C0 */ lh     $t3, 0x2($v1)
/* 04C4 */ lh     $t9, 0x0($v1)
/* 04C8 */ sh     $t4, 0x4A($v0)
/* 04CC */ sh     $t5, 0x4C($v0)
/* 04D0 */ sh     $t3, 0x48($v0)
/* 04D4 */ sh     $t9, 0x46($v0)
/* 04D8 */ lw     $t2, 0x39C($sp)
/* 04DC */ sw     $t1, 0x348($sp)
/* 04E0 */ addiu  $t8, $zero, 0x10
/* 04E4 */ or     $t2, $t2, $a3
/* 04E8 */ andi   $t6, $t2, 0x1
/* 04EC */ beqz   $t6, .L564
/* 04F0 */ sw     $t2, 0x39C($sp)
/* 04F4 */ lw     $t7, 0x34C($sp)
/* 04F8 */ lwc1   $f8, 0x374($sp)
/* 04FC */ lwc1   $f10, 0x374($sp)
/* 0500 */ beql   $t7, $zero, .L53C
/* 0504 */ lwc1   $f4, 0xC($a2)
/* 0508 */ lwc1   $f10, 0x18($t7)
/* 050C */ lwc1   $f6, 0x378($sp)
/* 0510 */ add.s  $f4, $f8, $f10
/* 0514 */ swc1   $f4, 0x374($sp)
/* 0518 */ lwc1   $f8, 0x1C($t7)
/* 051C */ lwc1   $f4, 0x37C($sp)
/* 0520 */ add.s  $f10, $f6, $f8
/* 0524 */ swc1   $f10, 0x378($sp)
/* 0528 */ lwc1   $f6, 0x20($t7)
/* 052C */ add.s  $f8, $f4, $f6
/* 0530 */ b      .L564
/* 0534 */ swc1   $f8, 0x37C($sp)
/* 0538 */ lwc1   $f4, 0xC($a2)
.L53C:
/* 053C */ lwc1   $f8, 0x378($sp)
/* 0540 */ add.s  $f6, $f10, $f4
/* 0544 */ swc1   $f6, 0x374($sp)
/* 0548 */ lwc1   $f10, 0x10($a2)
/* 054C */ lwc1   $f6, 0x37C($sp)
/* 0550 */ add.s  $f4, $f8, $f10
/* 0554 */ swc1   $f4, 0x378($sp)
/* 0558 */ lwc1   $f8, 0x14($a2)
/* 055C */ add.s  $f10, $f6, $f8
/* 0560 */ swc1   $f10, 0x37C($sp)
.L564:
/* 0564 */ lw     $t4, GOT_gDLL_modgfx($gp)
/* 0568 */ lw     $t9, GOT_data($gp)
/* 056C */ addiu  $t3, $zero, 0x3F
/* 0570 */ lw     $t4, 0x0($t4)
/* 0574 */ addiu  $t9, $t9, %lo(data_168)
/* 0578 */ sw     $t9, 0x14($sp)
/* 057C */ sw     $t3, 0x18($sp)
/* 0580 */ sw     $t8, 0x10($sp)
/* 0584 */ sw     $zero, 0x1C($sp)
/* 0588 */ lw     $t5, 0x0($t4)
/* 058C */ lw     $a3, GOT_data($gp)
/* 0590 */ addiu  $a0, $sp, 0x348
/* 0594 */ lw     $t9, 0x8($t5)  # gDLL_modgfx[1]
/* 0598 */ or     $a1, $zero, $zero
/* 059C */ addiu  $a2, $zero, 0x24
/* 05A0 */ jalr   $t9
/* 05A4 */ addiu  $a3, $a3, %lo(data_0)
/* 05A8 */ lw     $gp, 0x28($sp)
/* 05AC */ lw     $ra, 0x2C($sp)
/* 05B0 */ addiu  $sp, $sp, 0x3A8
/* 05B4 */ jr     $ra
/* 05B8 */ nop
/* 05BC */ nop

dll_rodata
ro_0:
    .word 0x3E19999A  # 0.15f
ro_4:
    .word 0x3E4CCCCD  # 0.2f
ro_8:
    .word 0x3DCCCCCD  # 0.1f
ro_C:
    .word 0x40D33333  # 6.6f
ro_10:
    .word 0x4019999A  # 2.4f
ro_14:
    .word 0x40D33333  # 6.6f
    .word 0x00000000
    .word 0x00000000

dll_data
data_0:
    .word 0x044C0000
    .word 0x00000000
    .word 0x00000327
    .word 0x0000FD3D
    .word 0x000F0000
    .word 0x00000000
    .word 0xFC18001F
    .word 0x0000FDA1
    .word 0x0000FD3D
    .word 0x002F0000
    .word 0xFC7C0000
    .word 0x0000003F
    .word 0x0000FDA1
    .word 0x000002C3
    .word 0x004F0000
    .word 0x00000000
    .word 0x03E8005F
    .word 0x00000327
    .word 0x000002C3
    .word 0x006F0000
    .word 0x044C0000
    .word 0x0000007F
    .word 0x000004B0
    .word 0x07D00064
    .word 0x0000003F
    .word 0x032707D0
    .word 0xFDA1000F
    .word 0x003F0064
    .word 0x07D0FC7C
    .word 0x001F003F
    .word 0xFDA107D0
    .word 0xFDA1002F
    .word 0x003FFC7C
    .word 0x07D00064
    .word 0x003F003F
    .word 0xFDA107D0
    .word 0x0327004F
    .word 0x003F0000
    .word 0x07D0044C
    .word 0x005F003F
    .word 0x032707D0
    .word 0x0327006F
    .word 0x003F04B0
    .word 0x07D00064
    .word 0x007F003F
    .word 0x03840FA0
    .word 0x00640000
    .word 0x0080025F
    .word 0x0FA0FDA1
    .word 0x000F0080
    .word 0xFF9C0FA0
    .word 0xFC7C001F
    .word 0x0080FCD9
    .word 0x0FA0FDA1
    .word 0x002F0080
    .word 0xFBB40FA0
    .word 0x0064003F
    .word 0x0080FCD9
    .word 0x0FA00327
    .word 0x004F0080
    .word 0x00640FA0
    .word 0x044C005F
    .word 0x0080025F
    .word 0x0FA00327
    .word 0x006F0080
    .word 0x03840FA0
    .word 0x0064007F
    .word 0x008003E8
    .word 0x1770FF9C
    .word 0x000000C0
    .word 0x02C31770
    .word 0xFCD9000F
    .word 0x00C00000
    .word 0x1770FBB4
    .word 0x001F00C0
    .word 0xFD3D1770
    .word 0xFCD9002F
    .word 0x00C0FC18
    .word 0x1770FF9C
    .word 0x003F00C0
    .word 0xFD3D1770
    .word 0x025F004F
    .word 0x00C00000
    .word 0x17700384
    .word 0x005F00C0
    .word 0x02C31770
    .word 0x025F006F
    .word 0x00C003E8
    .word 0x1770FF9C
    .word 0x007F00C0
data_168:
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
data_1C8:
    .word 0x00000001
    .word 0x00020003
    .word 0x00040005
    .word 0x00060007
    .word 0x00080000
data_1DC:
    .word 0x0009000A
    .word 0x000B000C
    .word 0x000D000E
    .word 0x000F0010
    .word 0x00110000
data_1F0:
    .word 0x00120013
    .word 0x00140015
    .word 0x00160017
    .word 0x00180019
    .word 0x001A0000
data_204:
    .word 0x001B001C
    .word 0x001D001E
    .word 0x001F0020
    .word 0x00210022
    .word 0x00230000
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
    .word 0x00180019
    .word 0x001A001B
    .word 0x001C001D
    .word 0x001E001F
    .word 0x00200021
    .word 0x00220023
data_260:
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
    .word 0x00180019
    .word 0x001A001B
    .word 0x001C001D
    .word 0x001E001F
    .word 0x00200021
    .word 0x00220023
data_2A8:
    .word 0x0009000A
    .word 0x000B000C
    .word 0x000D000E
    .word 0x000F0010
    .word 0x00110012
    .word 0x00130014
    .word 0x00150016
    .word 0x00170018
    .word 0x0019001A
data_2CC:
    .word 0x00000064
data_2D0:
    .word 0x005A0294
    .word 0x005A0000
    .word 0x00000000
    .word 0x000001D9
    .word 0x000001FD
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
