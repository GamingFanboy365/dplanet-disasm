# DLL 147 (id 0x102B): modgfx43 (effect script for modgfx (DLL 14))
# text 0x5C0, rodata 0x10, data 0x2F0, bss 0x0
.include "dll.inc"

dll_header 1, 1, 1
dll_ctor   modgfx43_ctor
dll_dtor   modgfx43_dtor
dll_export modgfx43_start  # 0
dll_header_end

dll_got
got_import gDLL_modgfx, 0x10
dll_gp_relocs
    .word modgfx43_start
dll_data_relocs
dll_got_end

dll_text

glabel modgfx43_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel modgfx43_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# shrine: turning bowl of blue cloud texture that closes in around the object, 940 ticks
# export 0
glabel modgfx43_start
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ lui    $at, 0x4080
/* 0028 */ mtc1   $at, $f2
/* 002C */ lw     $at, GOT_ro($gp)
/* 0030 */ addiu  $sp, $sp, -0x3A8
/* 0034 */ lw     $v0, GOT_data($gp)
/* 0038 */ lwc1   $f12, %lo(ro_0)($at)
/* 003C */ lw     $at, GOT_ro($gp)
/* 0040 */ lw     $t0, GOT_data($gp)
/* 0044 */ mtc1   $zero, $f0
/* 0048 */ lwc1   $f14, %lo(ro_4)($at)
/* 004C */ lui    $at, 0x42A0
/* 0050 */ mtc1   $at, $f16
/* 0054 */ lw     $at, GOT_ro($gp)
/* 0058 */ sw     $ra, 0x2C($sp)
/* 005C */ sw     $gp, 0x28($sp)
/* 0060 */ sw     $a1, 0x3AC($sp)
/* 0064 */ addiu  $t1, $sp, 0x48
/* 0068 */ lui    $v1, 0x40
/* 006C */ addiu  $v0, $v0, %lo(data_260)
/* 0070 */ addiu  $t0, $t0, %lo(data_2A8)
/* 0074 */ lwc1   $f18, %lo(ro_8)($at)
/* 0078 */ lui    $at, 0x4100
/* 007C */ mtc1   $at, $f4
/* 0080 */ lui    $at, 0x4200
/* 0084 */ mtc1   $at, $f6
/* 0088 */ lui    $at, 0x40A0
/* 008C */ mtc1   $at, $f8
/* 0090 */ lui    $at, 0x4194
/* 0094 */ mtc1   $at, $f10
/* 0098 */ addiu  $t9, $zero, 0x9
/* 009C */ lw     $t3, GOT_data($gp)
/* 00A0 */ lw     $at, GOT_ro($gp)
/* 00A4 */ sh     $t9, 0x74($sp)
/* 00A8 */ lw     $t9, GOT_data($gp)
/* 00AC */ swc1   $f4, 0xC4($sp)
/* 00B0 */ lwc1   $f4, %lo(ro_C)($at)
/* 00B4 */ addiu  $t3, $t3, %lo(data_1DC)
/* 00B8 */ sw     $t3, 0x70($sp)
/* 00BC */ lui    $at, 0x4194
/* 00C0 */ swc1   $f6, 0xC8($sp)
/* 00C4 */ addiu  $t9, $t9, %lo(data_204)
/* 00C8 */ mtc1   $at, $f6
/* 00CC */ sw     $t9, 0xA0($sp)
/* 00D0 */ addiu  $t3, $zero, 0x2
/* 00D4 */ sw     $t3, 0x90($sp)
/* 00D8 */ addiu  $t9, $zero, 0x1
/* 00DC */ lui    $at, 0x4348
/* 00E0 */ swc1   $f8, 0xCC($sp)
/* 00E4 */ mtc1   $at, $f8
/* 00E8 */ sb     $t9, 0x106($sp)
/* 00EC */ addiu  $t3, $zero, 0x24
/* 00F0 */ sh     $t3, 0x104($sp)
/* 00F4 */ addiu  $t9, $zero, 0x12
/* 00F8 */ lui    $at, 0xC100
/* 00FC */ swc1   $f10, 0xDC($sp)
/* 0100 */ mtc1   $at, $f10
/* 0104 */ sh     $t9, 0x134($sp)
/* 0108 */ addiu  $t3, $zero, 0x4
/* 010C */ sw     $t3, 0x120($sp)
/* 0110 */ addiu  $t9, $zero, 0x4000
/* 0114 */ lui    $at, 0xC200
/* 0118 */ swc1   $f4, 0xE0($sp)
/* 011C */ mtc1   $at, $f4
/* 0120 */ sw     $t9, 0x150($sp)
/* 0124 */ addiu  $t3, $zero, 0x2
/* 0128 */ sb     $t3, 0x17E($sp)
/* 012C */ lui    $at, 0xC0A0
/* 0130 */ addiu  $t9, $zero, 0x100
/* 0134 */ swc1   $f6, 0xE4($sp)
/* 0138 */ mtc1   $at, $f6
/* 013C */ sw     $t9, 0x198($sp)
/* 0140 */ addiu  $t3, $zero, 0x3
/* 0144 */ sb     $t3, 0x1C6($sp)
/* 0148 */ addiu  $t9, $zero, 0x4
/* 014C */ lui    $at, 0x4348
/* 0150 */ swc1   $f8, 0x124($sp)
/* 0154 */ mtc1   $at, $f8
/* 0158 */ sb     $t9, 0x1F6($sp)
/* 015C */ addiu  $t3, $zero, 0x24
/* 0160 */ sh     $t3, 0x1F4($sp)
/* 0164 */ addiu  $t9, $zero, 0x24
/* 0168 */ lui    $at, 0x4000
/* 016C */ swc1   $f10, 0x16C($sp)
/* 0170 */ mtc1   $at, $f10
/* 0174 */ sh     $t9, 0x224($sp)
/* 0178 */ addiu  $t3, $zero, 0x2
/* 017C */ sw     $t3, 0x210($sp)
/* 0180 */ lui    $at, 0x3F80
/* 0184 */ subu   $t9, $t1, $t1
/* 0188 */ swc1   $f4, 0x170($sp)
/* 018C */ mtc1   $at, $f4
/* 0190 */ addiu  $t3, $t9, 0x1E0
/* 0194 */ lui    $at, 0x4000
/* 0198 */ swc1   $f6, 0x174($sp)
/* 019C */ mtc1   $at, $f6
/* 01A0 */ lui    $at, 0x3F80
/* 01A4 */ swc1   $f8, 0x1EC($sp)
/* 01A8 */ mtc1   $at, $f8
/* 01AC */ addiu  $at, $zero, 0x18
/* 01B0 */ div    $zero, $t3, $at
/* 01B4 */ addiu  $t6, $zero, 0x9
/* 01B8 */ lw     $t7, GOT_data($gp)
/* 01BC */ sh     $t6, 0x5C($sp)
/* 01C0 */ lw     $t6, GOT_data($gp)
/* 01C4 */ addiu  $t7, $t7, %lo(data_1C8)
/* 01C8 */ sw     $t7, 0x58($sp)
/* 01CC */ addiu  $t6, $t6, %lo(data_1F0)
/* 01D0 */ addiu  $t5, $zero, 0x9
/* 01D4 */ sw     $t6, 0x88($sp)
/* 01D8 */ addiu  $t7, $zero, 0x2
/* 01DC */ sh     $t5, 0x8C($sp)
/* 01E0 */ sw     $t7, 0x78($sp)
/* 01E4 */ addiu  $t6, $zero, 0x1
/* 01E8 */ addiu  $t5, $zero, 0x4
/* 01EC */ sb     $t6, 0xEE($sp)
/* 01F0 */ addiu  $t7, $zero, 0x24
/* 01F4 */ addiu  $t4, $zero, 0x2
/* 01F8 */ sw     $t5, 0xA8($sp)
/* 01FC */ sh     $t7, 0xEC($sp)
/* 0200 */ addiu  $t6, $zero, 0x24
/* 0204 */ sw     $t4, 0x60($sp)
/* 0208 */ addiu  $t5, $zero, 0x1
/* 020C */ sh     $t6, 0x11C($sp)
/* 0210 */ addiu  $t7, $zero, 0x100
/* 0214 */ addiu  $t8, $zero, 0x2
/* 0218 */ addiu  $t4, $zero, 0x24
/* 021C */ sb     $t5, 0x11E($sp)
/* 0220 */ sw     $t7, 0x108($sp)
/* 0224 */ addiu  $t6, $zero, 0x2
/* 0228 */ sw     $t8, 0x48($sp)
/* 022C */ sh     $t4, 0xBC($sp)
/* 0230 */ addiu  $t5, $zero, 0x24
/* 0234 */ sw     $t6, 0x138($sp)
/* 0238 */ addiu  $t7, $zero, 0x2
/* 023C */ addiu  $t8, $zero, 0x9
/* 0240 */ addiu  $t4, $zero, 0x4000
/* 0244 */ sb     $t7, 0x166($sp)
/* 0248 */ addiu  $t6, $zero, 0x100
/* 024C */ sh     $t8, 0xA4($sp)
/* 0250 */ sw     $t4, 0xF0($sp)
/* 0254 */ sh     $t5, 0x14C($sp)
/* 0258 */ sh     $t5, 0x194($sp)
/* 025C */ sw     $t6, 0x180($sp)
/* 0260 */ addiu  $t7, $zero, 0x3
/* 0264 */ addiu  $t8, $zero, 0x2
/* 0268 */ addiu  $t4, $zero, 0x2
/* 026C */ sb     $t7, 0x1AE($sp)
/* 0270 */ addiu  $t5, $zero, 0x4000
/* 0274 */ addiu  $t6, $zero, 0x4
/* 0278 */ sw     $t5, 0x1B0($sp)
/* 027C */ sb     $t6, 0x1DE($sp)
/* 0280 */ addiu  $t7, $zero, 0x24
/* 0284 */ sw     $t8, 0xD8($sp)
/* 0288 */ sb     $t8, 0x136($sp)
/* 028C */ sb     $t4, 0x14E($sp)
/* 0290 */ sb     $t4, 0x196($sp)
/* 0294 */ sh     $t7, 0x1DC($sp)
/* 0298 */ addiu  $t5, $zero, 0x4
/* 029C */ addiu  $t6, $zero, 0x12
/* 02A0 */ addiu  $t8, $zero, 0x24
/* 02A4 */ addiu  $t4, $zero, 0x24
/* 02A8 */ sb     $t5, 0x20E($sp)
/* 02AC */ sh     $t6, 0x20C($sp)
/* 02B0 */ addiu  $t7, $zero, 0x4
/* 02B4 */ sh     $t4, 0x1C4($sp)
/* 02B8 */ sw     $t7, 0x1F8($sp)
/* 02BC */ addiu  $t5, $zero, 0x3
/* 02C0 */ addiu  $t6, $zero, 0x9
/* 02C4 */ sh     $t8, 0x164($sp)
/* 02C8 */ sh     $t8, 0x1AC($sp)
/* 02CC */ addiu  $t4, $zero, 0x100
/* 02D0 */ sw     $t5, 0x388($sp)
/* 02D4 */ sw     $t6, 0x384($sp)
/* 02D8 */ addiu  $t7, $zero, 0x12
/* 02DC */ lw     $t6, GOT_data($gp)
/* 02E0 */ lw     $t5, GOT_data($gp)
/* 02E4 */ lw     $t9, GOT_data($gp)
/* 02E8 */ addiu  $t8, $zero, 0x4000
/* 02EC */ sw     $t4, 0x1E0($sp)
/* 02F0 */ sb     $t7, 0x3A1($sp)
/* 02F4 */ lw     $t4, 0x3AC($sp)
/* 02F8 */ lw     $t7, GOT_data($gp)
/* 02FC */ sw     $t8, 0x1C8($sp)
/* 0300 */ addiu  $t8, $zero, 0x4
/* 0304 */ sw     $a0, 0x34C($sp)
/* 0308 */ addiu  $a1, $zero, 0x3
/* 030C */ lh     $t6, %lo(data_2CC+2)($t6)
/* 0310 */ lh     $t5, %lo(data_2CC)($t5)
/* 0314 */ sw     $v1, 0xC0($sp)
/* 0318 */ sw     $v1, 0x168($sp)
/* 031C */ sb     $t8, 0x226($sp)
/* 0320 */ sll    $a0, $a1, 1
/* 0324 */ addiu  $t9, $t9, %lo(data_2CC)
/* 0328 */ lh     $t7, %lo(data_2D0)($t7)
/* 032C */ addiu  $t8, $zero, 0x10
/* 0330 */ addu   $v1, $a0, $t9
/* 0334 */ sh     $t4, 0x38C($sp)
/* 0338 */ sb     $t8, 0x3A3($sp)
/* 033C */ lui    $t2, 0x400
/* 0340 */ mflo   $t4
/* 0344 */ sw     $v0, 0xB8($sp)
/* 0348 */ sw     $v0, 0xE8($sp)
/* 034C */ sw     $v0, 0x100($sp)
/* 0350 */ sw     $v0, 0x118($sp)
/* 0354 */ sw     $v0, 0x148($sp)
/* 0358 */ sw     $v0, 0x160($sp)
/* 035C */ sw     $v0, 0x190($sp)
/* 0360 */ sw     $v0, 0x1A8($sp)
/* 0364 */ sw     $v0, 0x1C0($sp)
/* 0368 */ sw     $v0, 0x1D8($sp)
/* 036C */ sw     $v0, 0x1F0($sp)
/* 0370 */ sw     $v0, 0x220($sp)
/* 0374 */ ori    $t2, $t2, 0x484
/* 0378 */ sb     $t4, 0x3A5($sp)
/* 037C */ addiu  $t8, $sp, 0x348
/* 0380 */ sh     $t6, 0x390($sp)
/* 0384 */ sh     $t5, 0x38E($sp)
/* 0388 */ sb     $zero, 0x5E($sp)
/* 038C */ swc1   $f18, 0x4C($sp)
/* 0390 */ swc1   $f14, 0x50($sp)
/* 0394 */ swc1   $f18, 0x54($sp)
/* 0398 */ sb     $zero, 0x76($sp)
/* 039C */ swc1   $f12, 0x64($sp)
/* 03A0 */ swc1   $f14, 0x68($sp)
/* 03A4 */ swc1   $f12, 0x6C($sp)
/* 03A8 */ sb     $zero, 0x8E($sp)
/* 03AC */ swc1   $f12, 0x7C($sp)
/* 03B0 */ swc1   $f14, 0x80($sp)
/* 03B4 */ swc1   $f12, 0x84($sp)
/* 03B8 */ sb     $zero, 0xA6($sp)
/* 03BC */ swc1   $f12, 0x94($sp)
/* 03C0 */ swc1   $f14, 0x98($sp)
/* 03C4 */ swc1   $f12, 0x9C($sp)
/* 03C8 */ sb     $zero, 0xBE($sp)
/* 03CC */ swc1   $f0, 0xAC($sp)
/* 03D0 */ swc1   $f0, 0xB0($sp)
/* 03D4 */ swc1   $f0, 0xB4($sp)
/* 03D8 */ sb     $zero, 0xD6($sp)
/* 03DC */ sh     $zero, 0xD4($sp)
/* 03E0 */ sw     $zero, 0xD0($sp)
/* 03E4 */ swc1   $f0, 0xF4($sp)
/* 03E8 */ swc1   $f2, 0xF8($sp)
/* 03EC */ swc1   $f0, 0xFC($sp)
/* 03F0 */ swc1   $f0, 0x10C($sp)
/* 03F4 */ swc1   $f0, 0x110($sp)
/* 03F8 */ swc1   $f16, 0x114($sp)
/* 03FC */ sw     $t0, 0x130($sp)
/* 0400 */ swc1   $f0, 0x128($sp)
/* 0404 */ swc1   $f0, 0x12C($sp)
/* 0408 */ swc1   $f2, 0x13C($sp)
/* 040C */ swc1   $f2, 0x140($sp)
/* 0410 */ swc1   $f2, 0x144($sp)
/* 0414 */ swc1   $f0, 0x154($sp)
/* 0418 */ swc1   $f2, 0x158($sp)
/* 041C */ swc1   $f0, 0x15C($sp)
/* 0420 */ sh     $zero, 0x17C($sp)
/* 0424 */ sw     $zero, 0x178($sp)
/* 0428 */ swc1   $f0, 0x184($sp)
/* 042C */ swc1   $f0, 0x188($sp)
/* 0430 */ swc1   $f16, 0x18C($sp)
/* 0434 */ swc1   $f0, 0x19C($sp)
/* 0438 */ swc1   $f0, 0x1A0($sp)
/* 043C */ swc1   $f16, 0x1A4($sp)
/* 0440 */ swc1   $f0, 0x1B4($sp)
/* 0444 */ swc1   $f2, 0x1B8($sp)
/* 0448 */ swc1   $f0, 0x1BC($sp)
/* 044C */ swc1   $f0, 0x1CC($sp)
/* 0450 */ swc1   $f2, 0x1D0($sp)
/* 0454 */ swc1   $f0, 0x1D4($sp)
/* 0458 */ swc1   $f0, 0x1E4($sp)
/* 045C */ swc1   $f0, 0x1E8($sp)
/* 0460 */ sw     $t0, 0x208($sp)
/* 0464 */ swc1   $f0, 0x1FC($sp)
/* 0468 */ swc1   $f0, 0x200($sp)
/* 046C */ swc1   $f0, 0x204($sp)
/* 0470 */ sb     $zero, 0x3A0($sp)
/* 0474 */ swc1   $f0, 0x374($sp)
/* 0478 */ swc1   $f0, 0x378($sp)
/* 047C */ swc1   $f0, 0x37C($sp)
/* 0480 */ swc1   $f0, 0x368($sp)
/* 0484 */ swc1   $f0, 0x36C($sp)
/* 0488 */ swc1   $f0, 0x370($sp)
/* 048C */ sb     $zero, 0x3A2($sp)
/* 0490 */ addu   $v0, $a0, $t8
/* 0494 */ sw     $t2, 0x39C($sp)
/* 0498 */ swc1   $f10, 0x214($sp)
/* 049C */ swc1   $f4, 0x218($sp)
/* 04A0 */ swc1   $f6, 0x21C($sp)
/* 04A4 */ swc1   $f8, 0x380($sp)
/* 04A8 */ sh     $t7, 0x392($sp)
/* 04AC */ lh     $t5, 0x4($v1)
/* 04B0 */ lh     $t6, 0x6($v1)
/* 04B4 */ lh     $t4, 0x2($v1)
/* 04B8 */ lh     $t3, 0x0($v1)
/* 04BC */ sh     $t5, 0x4A($v0)
/* 04C0 */ sh     $t6, 0x4C($v0)
/* 04C4 */ sh     $t4, 0x48($v0)
/* 04C8 */ sh     $t3, 0x46($v0)
/* 04CC */ lw     $t2, 0x39C($sp)
/* 04D0 */ sw     $t1, 0x348($sp)
/* 04D4 */ addiu  $t9, $zero, 0x10
/* 04D8 */ or     $t2, $t2, $a3
/* 04DC */ sw     $t2, 0x39C($sp)
/* 04E0 */ andi   $t7, $t2, 0x1
/* 04E4 */ beqz   $t7, .L554
/* 04E8 */ lw     $t8, 0x34C($sp)
/* 04EC */ beqz   $t8, .L528
/* 04F0 */ lwc1   $f4, 0x374($sp)
/* 04F4 */ lwc1   $f10, 0x374($sp)
/* 04F8 */ lwc1   $f4, 0x18($t8)
/* 04FC */ lwc1   $f8, 0x378($sp)
/* 0500 */ add.s  $f6, $f10, $f4
/* 0504 */ swc1   $f6, 0x374($sp)
/* 0508 */ lwc1   $f10, 0x1C($t8)
/* 050C */ lwc1   $f6, 0x37C($sp)
/* 0510 */ add.s  $f4, $f8, $f10
/* 0514 */ swc1   $f4, 0x378($sp)
/* 0518 */ lwc1   $f8, 0x20($t8)
/* 051C */ add.s  $f10, $f6, $f8
/* 0520 */ b      .L554
/* 0524 */ swc1   $f10, 0x37C($sp)
.L528:
/* 0528 */ lwc1   $f6, 0xC($a2)
/* 052C */ lwc1   $f10, 0x378($sp)
/* 0530 */ add.s  $f8, $f4, $f6
/* 0534 */ swc1   $f8, 0x374($sp)
/* 0538 */ lwc1   $f4, 0x10($a2)
/* 053C */ lwc1   $f8, 0x37C($sp)
/* 0540 */ add.s  $f6, $f10, $f4
/* 0544 */ swc1   $f6, 0x378($sp)
/* 0548 */ lwc1   $f10, 0x14($a2)
/* 054C */ add.s  $f4, $f8, $f10
/* 0550 */ swc1   $f4, 0x37C($sp)
.L554:
/* 0554 */ lw     $t3, GOT_data($gp)
/* 0558 */ lw     $t4, 0x3AC($sp)
/* 055C */ lw     $t6, GOT_data($gp)
/* 0560 */ sw     $t9, 0x10($sp)
/* 0564 */ lw     $t9, GOT_gDLL_modgfx($gp)
/* 0568 */ addiu  $t3, $t3, %lo(data_168)
/* 056C */ sll    $t5, $t4, 2
/* 0570 */ addiu  $t6, $t6, %lo(data_2DC)
/* 0574 */ addu   $t7, $t5, $t6
/* 0578 */ sw     $t3, 0x14($sp)
/* 057C */ lw     $t8, 0x0($t7)
/* 0580 */ lw     $t9, 0x0($t9)
/* 0584 */ sw     $zero, 0x1C($sp)
/* 0588 */ sw     $t8, 0x18($sp)
/* 058C */ lw     $t3, 0x0($t9)
/* 0590 */ lw     $a3, GOT_data($gp)
/* 0594 */ addiu  $a0, $sp, 0x348
/* 0598 */ lw     $t9, 0x8($t3)  # gDLL_modgfx[1]
/* 059C */ or     $a1, $zero, $zero
/* 05A0 */ addiu  $a2, $zero, 0x24
/* 05A4 */ jalr   $t9
/* 05A8 */ addiu  $a3, $a3, %lo(data_0)
/* 05AC */ lw     $gp, 0x28($sp)
/* 05B0 */ lw     $ra, 0x2C($sp)
/* 05B4 */ addiu  $sp, $sp, 0x3A8
/* 05B8 */ jr     $ra
/* 05BC */ nop

dll_rodata
ro_0:
    .word 0x3E19999A  # 0.15f
ro_4:
    .word 0x3E4CCCCD  # 0.2f
ro_8:
    .word 0x3DCCCCCD  # 0.1f
ro_C:
    .word 0x40ACCCCD  # 5.4f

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
    .word 0x0000001F
    .word 0x032707D0
    .word 0xFDA1000F
    .word 0x001F0064
    .word 0x07D0FC7C
    .word 0x001F001F
    .word 0xFDA107D0
    .word 0xFDA1002F
    .word 0x001FFC7C
    .word 0x07D00064
    .word 0x003F001F
    .word 0xFDA107D0
    .word 0x0327004F
    .word 0x001F0000
    .word 0x07D0044C
    .word 0x005F001F
    .word 0x032707D0
    .word 0x0327006F
    .word 0x001F04B0
    .word 0x07D00064
    .word 0x007F001F
    .word 0x03840FA0
    .word 0x00640000
    .word 0x003F025F
    .word 0x0FA0FDA1
    .word 0x000F003F
    .word 0xFF9C0FA0
    .word 0xFC7C001F
    .word 0x003FFCD9
    .word 0x0FA0FDA1
    .word 0x002F003F
    .word 0xFBB40FA0
    .word 0x0064003F
    .word 0x003FFCD9
    .word 0x0FA00327
    .word 0x004F003F
    .word 0x00640FA0
    .word 0x044C005F
    .word 0x003F025F
    .word 0x0FA00327
    .word 0x006F003F
    .word 0x03840FA0
    .word 0x0064007F
    .word 0x003F03E8
    .word 0x1770FF9C
    .word 0x0000005E
    .word 0x02C31770
    .word 0xFCD9000F
    .word 0x005E0000
    .word 0x1770FBB4
    .word 0x001F005E
    .word 0xFD3D1770
    .word 0xFCD9002F
    .word 0x005EFC18
    .word 0x1770FF9C
    .word 0x003F005E
    .word 0xFD3D1770
    .word 0x025F004F
    .word 0x005E0000
    .word 0x17700384
    .word 0x005F005E
    .word 0x02C31770
    .word 0x025F006F
    .word 0x005E03E8
    .word 0x1770FF9C
    .word 0x007F005E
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
data_2DC:
    .word 0x000001D9
    .word 0x000001FD
    .word 0x00000201
    .word 0x00000203
    .word 0x00000000
