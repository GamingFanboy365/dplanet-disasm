# DLL 160 (id 0x1038): modgfx56 (effect script for modgfx (DLL 14))
# text 0x5B0, rodata 0x20, data 0x1B0, bss 0x0
.include "dll.inc"

dll_header 1, 1, 1
dll_ctor   modgfx56_ctor
dll_dtor   modgfx56_dtor
dll_export modgfx56_start  # 0
dll_header_end

dll_got
got_import gDLL_modgfx, 0x10
dll_gp_relocs
    .word modgfx56_start
dll_data_relocs
dll_got_end

dll_text

glabel modgfx56_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel modgfx56_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# fire ring as modgfx24 but twice as wide and much taller; dies out without the closing sound
# export 0
glabel modgfx56_start
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ lui    $at, 0x3F80
/* 0028 */ mtc1   $at, $f2
/* 002C */ lui    $at, 0x437F
/* 0030 */ mtc1   $at, $f12
/* 0034 */ lw     $at, GOT_ro($gp)
/* 0038 */ lw     $v0, GOT_data($gp)
/* 003C */ lw     $v1, GOT_data($gp)
/* 0040 */ lwc1   $f14, %lo(ro_0)($at)
/* 0044 */ lw     $at, GOT_ro($gp)
/* 0048 */ lw     $t0, GOT_data($gp)
/* 004C */ lw     $t1, GOT_data($gp)
/* 0050 */ lw     $t2, GOT_data($gp)
/* 0054 */ addiu  $sp, $sp, -0x3A8
/* 0058 */ lwc1   $f16, %lo(ro_4)($at)
/* 005C */ lui    $at, 0x40E0
/* 0060 */ mtc1   $at, $f18
/* 0064 */ mtc1   $zero, $f0
/* 0068 */ sw     $ra, 0x2C($sp)
/* 006C */ sw     $gp, 0x28($sp)
/* 0070 */ addiu  $t3, $sp, 0x48
/* 0074 */ addiu  $v0, $v0, %lo(data_150)
/* 0078 */ addiu  $v1, $v1, %lo(data_114)
/* 007C */ addiu  $t0, $t0, %lo(data_128)
/* 0080 */ addiu  $t1, $t1, %lo(data_188)
/* 0084 */ addiu  $t2, $t2, %lo(data_194)
/* 0088 */ lw     $at, GOT_ro($gp)
/* 008C */ addiu  $t6, $zero, 0x12
/* 0090 */ sh     $t6, 0x5C($sp)
/* 0094 */ addiu  $t7, $zero, 0x4
/* 0098 */ addiu  $t6, $zero, 0x2
/* 009C */ lwc1   $f4, %lo(ro_8)($at)
/* 00A0 */ sw     $t7, 0x48($sp)
/* 00A4 */ sw     $t6, 0x78($sp)
/* 00A8 */ addiu  $t7, $zero, 0x12
/* 00AC */ lui    $at, 0x40A0
/* 00B0 */ addiu  $t6, $zero, 0x1
/* 00B4 */ mtc1   $at, $f6
/* 00B8 */ sb     $t6, 0xD6($sp)
/* 00BC */ sh     $t7, 0xA4($sp)
/* 00C0 */ lui    $at, 0x434D
/* 00C4 */ sh     $t7, 0xD4($sp)
/* 00C8 */ addiu  $t6, $zero, 0x2
/* 00CC */ mtc1   $at, $f8
/* 00D0 */ sw     $t6, 0xD8($sp)
/* 00D4 */ addiu  $t7, $zero, 0x1
/* 00D8 */ lui    $at, 0x4316
/* 00DC */ sb     $t7, 0x106($sp)
/* 00E0 */ lui    $t6, 0x8
/* 00E4 */ mtc1   $at, $f10
/* 00E8 */ sw     $t6, 0x108($sp)
/* 00EC */ addiu  $t7, $zero, 0x2
/* 00F0 */ lui    $at, 0x4120
/* 00F4 */ sb     $t7, 0x136($sp)
/* 00F8 */ addiu  $t6, $zero, 0x9
/* 00FC */ swc1   $f4, 0x80($sp)
/* 0100 */ mtc1   $at, $f4
/* 0104 */ sh     $t6, 0x14C($sp)
/* 0108 */ addiu  $t7, $zero, 0x8
/* 010C */ sw     $t7, 0x138($sp)
/* 0110 */ lui    $at, 0x431B
/* 0114 */ addiu  $t6, $zero, 0x3
/* 0118 */ swc1   $f6, 0x98($sp)
/* 011C */ mtc1   $at, $f6
/* 0120 */ sb     $t6, 0x17E($sp)
/* 0124 */ addiu  $t7, $zero, 0x5
/* 0128 */ lui    $at, 0xC120
/* 012C */ sh     $t7, 0x17C($sp)
/* 0130 */ addiu  $t6, $zero, 0x2
/* 0134 */ sw     $t6, 0x180($sp)
/* 0138 */ addiu  $t7, $zero, 0x4
/* 013C */ swc1   $f8, 0xAC($sp)
/* 0140 */ swc1   $f10, 0xE0($sp)
/* 0144 */ mtc1   $at, $f8
/* 0148 */ mtc1   $at, $f10
/* 014C */ sb     $t7, 0x1AE($sp)
/* 0150 */ addiu  $t6, $zero, 0x12
/* 0154 */ lw     $at, GOT_ro($gp)
/* 0158 */ sh     $t6, 0x1C4($sp)
/* 015C */ addiu  $t7, $zero, 0x100
/* 0160 */ sw     $t7, 0x1B0($sp)
/* 0164 */ addiu  $t6, $zero, 0x4
/* 0168 */ sb     $t6, 0x1F6($sp)
/* 016C */ addiu  $t7, $zero, 0x4
/* 0170 */ swc1   $f4, 0x110($sp)
/* 0174 */ lwc1   $f4, %lo(ro_C)($at)
/* 0178 */ sh     $t7, 0x1F4($sp)
/* 017C */ addiu  $t6, $zero, 0x1000
/* 0180 */ lw     $at, GOT_ro($gp)
/* 0184 */ sw     $t6, 0x1F8($sp)
/* 0188 */ addiu  $t7, $zero, 0x6
/* 018C */ sb     $t7, 0x226($sp)
/* 0190 */ addiu  $t6, $zero, 0x12
/* 0194 */ sh     $t6, 0x23C($sp)
/* 0198 */ addiu  $t7, $zero, 0x2
/* 019C */ swc1   $f6, 0x140($sp)
/* 01A0 */ lwc1   $f6, %lo(ro_10)($at)
/* 01A4 */ sw     $t7, 0x228($sp)
/* 01A8 */ subu   $t6, $t3, $t3
/* 01AC */ addiu  $t7, $t6, 0x1F8
/* 01B0 */ addiu  $at, $zero, 0x18
/* 01B4 */ div    $zero, $t7, $at
/* 01B8 */ addiu  $t8, $zero, 0x9
/* 01BC */ sh     $t8, 0x74($sp)
/* 01C0 */ addiu  $t8, $zero, 0x2
/* 01C4 */ addiu  $t9, $zero, 0x8
/* 01C8 */ addiu  $t5, $zero, 0x9
/* 01CC */ sw     $t8, 0x90($sp)
/* 01D0 */ sw     $t9, 0x60($sp)
/* 01D4 */ sh     $t5, 0x8C($sp)
/* 01D8 */ addiu  $t8, $zero, 0x4
/* 01DC */ addiu  $t9, $zero, 0x9
/* 01E0 */ addiu  $t5, $zero, 0x8
/* 01E4 */ sw     $t8, 0xC0($sp)
/* 01E8 */ sh     $t9, 0xBC($sp)
/* 01EC */ sw     $t5, 0xA8($sp)
/* 01F0 */ addiu  $t8, $zero, 0x9C
/* 01F4 */ addiu  $t9, $zero, 0x1
/* 01F8 */ addiu  $t5, $zero, 0x9
/* 01FC */ sh     $t8, 0x104($sp)
/* 0200 */ sb     $t9, 0xEE($sp)
/* 0204 */ sh     $t5, 0xEC($sp)
/* 0208 */ addiu  $t8, $zero, 0x9D
/* 020C */ lui    $t9, 0x1
/* 0210 */ addiu  $t5, $zero, 0x1
/* 0214 */ sh     $t8, 0x134($sp)
/* 0218 */ sw     $t9, 0xF0($sp)
/* 021C */ sb     $t5, 0x11E($sp)
/* 0220 */ addiu  $t8, $zero, 0x3
/* 0224 */ lui    $t9, 0x2
/* 0228 */ addiu  $t5, $zero, 0x3
/* 022C */ sb     $t8, 0x166($sp)
/* 0230 */ sw     $t9, 0x120($sp)
/* 0234 */ sb     $t5, 0x14E($sp)
/* 0238 */ addiu  $t8, $zero, 0x2
/* 023C */ addiu  $t9, $zero, 0x12
/* 0240 */ addiu  $t5, $zero, 0x100
/* 0244 */ sw     $t8, 0x168($sp)
/* 0248 */ sh     $t9, 0x164($sp)
/* 024C */ sw     $t5, 0x150($sp)
/* 0250 */ addiu  $t8, $zero, 0x9
/* 0254 */ addiu  $t9, $zero, 0x3
/* 0258 */ addiu  $t5, $zero, 0x4
/* 025C */ sh     $t8, 0x1AC($sp)
/* 0260 */ sb     $t9, 0x196($sp)
/* 0264 */ addiu  $t8, $zero, 0x4
/* 0268 */ sh     $t5, 0x194($sp)
/* 026C */ addiu  $t9, $zero, 0x8
/* 0270 */ sb     $t5, 0x1C6($sp)
/* 0274 */ sb     $t8, 0x1DE($sp)
/* 0278 */ sw     $t9, 0x198($sp)
/* 027C */ addiu  $t5, $zero, 0x2
/* 0280 */ addiu  $t8, $zero, 0x2
/* 0284 */ addiu  $t9, $zero, 0x5
/* 0288 */ sw     $t5, 0x1C8($sp)
/* 028C */ sw     $t8, 0x1E0($sp)
/* 0290 */ addiu  $t5, $zero, 0x1
/* 0294 */ addiu  $t8, $zero, 0x12
/* 0298 */ sh     $t9, 0x1DC($sp)
/* 029C */ sb     $t9, 0x20E($sp)
/* 02A0 */ sh     $t5, 0x20C($sp)
/* 02A4 */ sh     $t8, 0x224($sp)
/* 02A8 */ addiu  $t9, $zero, 0x4
/* 02AC */ addiu  $t5, $zero, 0x6
/* 02B0 */ addiu  $t8, $zero, 0x1
/* 02B4 */ sw     $t9, 0x210($sp)
/* 02B8 */ sb     $t5, 0x23E($sp)
/* 02BC */ sw     $t8, 0x388($sp)
/* 02C0 */ addiu  $t9, $zero, 0x12
/* 02C4 */ addiu  $t5, $zero, 0xC
/* 02C8 */ mflo   $t8
/* 02CC */ sb     $t9, 0x3A1($sp)
/* 02D0 */ sb     $t5, 0x3A3($sp)
/* 02D4 */ sb     $t8, 0x3A5($sp)
/* 02D8 */ lw     $t8, GOT_data($gp)
/* 02DC */ lw     $t5, GOT_data($gp)
/* 02E0 */ lw     $t9, GOT_data($gp)
/* 02E4 */ lw     $t6, GOT_data($gp)
/* 02E8 */ sh     $a1, 0x38C($sp)
/* 02EC */ sw     $a0, 0x34C($sp)
/* 02F0 */ addiu  $a1, $zero, 0x3
/* 02F4 */ lh     $t5, %lo(data_19C+2)($t5)
/* 02F8 */ lh     $t9, %lo(data_19C)($t9)
/* 02FC */ lh     $t6, %lo(data_1A0)($t6)
/* 0300 */ sw     $v1, 0x70($sp)
/* 0304 */ sw     $v1, 0x148($sp)
/* 0308 */ sw     $v1, 0x1A8($sp)
/* 030C */ sll    $a0, $a1, 1
/* 0310 */ addiu  $t8, $t8, %lo(data_19C)
/* 0314 */ addu   $v1, $a0, $t8
/* 0318 */ sw     $v0, 0x58($sp)
/* 031C */ sw     $v0, 0xA0($sp)
/* 0320 */ sw     $v0, 0xD0($sp)
/* 0324 */ sw     $v0, 0x160($sp)
/* 0328 */ sw     $v0, 0x1C0($sp)
/* 032C */ sw     $v0, 0x220($sp)
/* 0330 */ sw     $v0, 0x238($sp)
/* 0334 */ lui    $t4, 0x100
/* 0338 */ addiu  $t7, $sp, 0x348
/* 033C */ ori    $t4, $t4, 0x82
/* 0340 */ addu   $v0, $a0, $t7
/* 0344 */ sh     $t5, 0x390($sp)
/* 0348 */ sh     $t9, 0x38E($sp)
/* 034C */ sh     $t6, 0x392($sp)
/* 0350 */ sb     $zero, 0x5E($sp)
/* 0354 */ swc1   $f0, 0x4C($sp)
/* 0358 */ swc1   $f0, 0x50($sp)
/* 035C */ swc1   $f0, 0x54($sp)
/* 0360 */ sb     $zero, 0x76($sp)
/* 0364 */ swc1   $f12, 0x64($sp)
/* 0368 */ swc1   $f12, 0x68($sp)
/* 036C */ swc1   $f0, 0x6C($sp)
/* 0370 */ sb     $zero, 0x8E($sp)
/* 0374 */ sw     $t0, 0x88($sp)
/* 0378 */ swc1   $f2, 0x7C($sp)
/* 037C */ swc1   $f2, 0x84($sp)
/* 0380 */ sb     $zero, 0xA6($sp)
/* 0384 */ swc1   $f18, 0x94($sp)
/* 0388 */ swc1   $f18, 0x9C($sp)
/* 038C */ sb     $zero, 0xBE($sp)
/* 0390 */ sw     $t0, 0xB8($sp)
/* 0394 */ swc1   $f0, 0xB0($sp)
/* 0398 */ swc1   $f0, 0xB4($sp)
/* 039C */ swc1   $f12, 0xC4($sp)
/* 03A0 */ swc1   $f0, 0xC8($sp)
/* 03A4 */ swc1   $f0, 0xCC($sp)
/* 03A8 */ sw     $t0, 0xE8($sp)
/* 03AC */ swc1   $f2, 0xDC($sp)
/* 03B0 */ swc1   $f2, 0xE4($sp)
/* 03B4 */ sw     $zero, 0x100($sp)
/* 03B8 */ swc1   $f0, 0xF4($sp)
/* 03BC */ swc1   $f0, 0xF8($sp)
/* 03C0 */ swc1   $f0, 0xFC($sp)
/* 03C4 */ sh     $zero, 0x11C($sp)
/* 03C8 */ sw     $zero, 0x118($sp)
/* 03CC */ swc1   $f0, 0x10C($sp)
/* 03D0 */ swc1   $f0, 0x114($sp)
/* 03D4 */ sw     $zero, 0x130($sp)
/* 03D8 */ swc1   $f0, 0x124($sp)
/* 03DC */ swc1   $f0, 0x128($sp)
/* 03E0 */ swc1   $f0, 0x12C($sp)
/* 03E4 */ swc1   $f12, 0x13C($sp)
/* 03E8 */ swc1   $f0, 0x144($sp)
/* 03EC */ swc1   $f0, 0x154($sp)
/* 03F0 */ swc1   $f0, 0x158($sp)
/* 03F4 */ sw     $t1, 0x178($sp)
/* 03F8 */ swc1   $f14, 0x16C($sp)
/* 03FC */ swc1   $f2, 0x170($sp)
/* 0400 */ swc1   $f14, 0x174($sp)
/* 0404 */ sw     $t2, 0x190($sp)
/* 0408 */ swc1   $f16, 0x184($sp)
/* 040C */ swc1   $f2, 0x188($sp)
/* 0410 */ swc1   $f16, 0x18C($sp)
/* 0414 */ swc1   $f12, 0x19C($sp)
/* 0418 */ swc1   $f12, 0x1A0($sp)
/* 041C */ swc1   $f0, 0x1A4($sp)
/* 0420 */ swc1   $f0, 0x1B4($sp)
/* 0424 */ swc1   $f0, 0x1B8($sp)
/* 0428 */ sw     $t1, 0x1D8($sp)
/* 042C */ swc1   $f16, 0x1CC($sp)
/* 0430 */ swc1   $f2, 0x1D0($sp)
/* 0434 */ swc1   $f16, 0x1D4($sp)
/* 0438 */ sw     $t2, 0x1F0($sp)
/* 043C */ swc1   $f14, 0x1E4($sp)
/* 0440 */ swc1   $f2, 0x1E8($sp)
/* 0444 */ swc1   $f14, 0x1EC($sp)
/* 0448 */ sw     $zero, 0x208($sp)
/* 044C */ swc1   $f2, 0x1FC($sp)
/* 0450 */ swc1   $f0, 0x200($sp)
/* 0454 */ swc1   $f0, 0x204($sp)
/* 0458 */ swc1   $f0, 0x214($sp)
/* 045C */ swc1   $f0, 0x218($sp)
/* 0460 */ swc1   $f0, 0x21C($sp)
/* 0464 */ swc1   $f2, 0x230($sp)
/* 0468 */ sb     $zero, 0x3A0($sp)
/* 046C */ swc1   $f0, 0x374($sp)
/* 0470 */ swc1   $f0, 0x378($sp)
/* 0474 */ swc1   $f0, 0x37C($sp)
/* 0478 */ swc1   $f0, 0x368($sp)
/* 047C */ swc1   $f0, 0x36C($sp)
/* 0480 */ swc1   $f0, 0x370($sp)
/* 0484 */ swc1   $f2, 0x380($sp)
/* 0488 */ sw     $zero, 0x384($sp)
/* 048C */ sb     $zero, 0x3A2($sp)
/* 0490 */ sw     $t4, 0x39C($sp)
/* 0494 */ swc1   $f8, 0x15C($sp)
/* 0498 */ swc1   $f10, 0x1BC($sp)
/* 049C */ swc1   $f4, 0x22C($sp)
/* 04A0 */ swc1   $f6, 0x234($sp)
/* 04A4 */ lh     $t6, 0x4($v1)
/* 04A8 */ lh     $t9, 0x0($v1)
/* 04AC */ lh     $t5, 0x2($v1)
/* 04B0 */ lh     $t7, 0x6($v1)
/* 04B4 */ sh     $t6, 0x4A($v0)
/* 04B8 */ sh     $t9, 0x46($v0)
/* 04BC */ sh     $t5, 0x48($v0)
/* 04C0 */ sh     $t7, 0x4C($v0)
/* 04C4 */ lw     $t4, 0x39C($sp)
/* 04C8 */ sw     $t3, 0x348($sp)
/* 04CC */ addiu  $t5, $zero, 0x10
/* 04D0 */ or     $t4, $t4, $a3
/* 04D4 */ andi   $t8, $t4, 0x1
/* 04D8 */ beqz   $t8, .L550
/* 04DC */ sw     $t4, 0x39C($sp)
/* 04E0 */ lw     $t9, 0x34C($sp)
/* 04E4 */ lwc1   $f8, 0x374($sp)
/* 04E8 */ lwc1   $f10, 0x374($sp)
/* 04EC */ beql   $t9, $zero, .L528
/* 04F0 */ lwc1   $f4, 0xC($a2)
/* 04F4 */ lwc1   $f10, 0x18($t9)
/* 04F8 */ lwc1   $f6, 0x378($sp)
/* 04FC */ add.s  $f4, $f8, $f10
/* 0500 */ swc1   $f4, 0x374($sp)
/* 0504 */ lwc1   $f8, 0x1C($t9)
/* 0508 */ lwc1   $f4, 0x37C($sp)
/* 050C */ add.s  $f10, $f6, $f8
/* 0510 */ swc1   $f10, 0x378($sp)
/* 0514 */ lwc1   $f6, 0x20($t9)
/* 0518 */ add.s  $f8, $f4, $f6
/* 051C */ b      .L550
/* 0520 */ swc1   $f8, 0x37C($sp)
/* 0524 */ lwc1   $f4, 0xC($a2)
.L528:
/* 0528 */ lwc1   $f8, 0x378($sp)
/* 052C */ add.s  $f6, $f10, $f4
/* 0530 */ swc1   $f6, 0x374($sp)
/* 0534 */ lwc1   $f10, 0x10($a2)
/* 0538 */ lwc1   $f6, 0x37C($sp)
/* 053C */ add.s  $f4, $f8, $f10
/* 0540 */ swc1   $f4, 0x378($sp)
/* 0544 */ lwc1   $f8, 0x14($a2)
/* 0548 */ add.s  $f10, $f6, $f8
/* 054C */ swc1   $f10, 0x37C($sp)
.L550:
/* 0550 */ lw     $t8, GOT_gDLL_modgfx($gp)
/* 0554 */ lw     $t6, GOT_data($gp)
/* 0558 */ addiu  $t7, $zero, 0x45
/* 055C */ lw     $t8, 0x0($t8)
/* 0560 */ addiu  $t6, $t6, %lo(data_B4)
/* 0564 */ sw     $t6, 0x14($sp)
/* 0568 */ sw     $t7, 0x18($sp)
/* 056C */ sw     $t5, 0x10($sp)
/* 0570 */ sw     $zero, 0x1C($sp)
/* 0574 */ lw     $t9, 0x0($t8)
/* 0578 */ lw     $a3, GOT_data($gp)
/* 057C */ addiu  $a0, $sp, 0x348
/* 0580 */ lw     $t9, 0x8($t9)  # gDLL_modgfx[1]
/* 0584 */ or     $a1, $zero, $zero
/* 0588 */ addiu  $a2, $zero, 0x12
/* 058C */ jalr   $t9
/* 0590 */ addiu  $a3, $a3, %lo(data_0)
/* 0594 */ lw     $gp, 0x28($sp)
/* 0598 */ lw     $ra, 0x2C($sp)
/* 059C */ addiu  $sp, $sp, 0x3A8
/* 05A0 */ jr     $ra
/* 05A4 */ nop
/* 05A8 */ nop
/* 05AC */ nop

dll_rodata
ro_0:
    .word 0x3F7AE148  # 0.98f
ro_4:
    .word 0x3F828F5C  # 1.02f
ro_8:
    .word 0x3C23D70A  # 0.01f
ro_C:
    .word 0x3F99999A  # 1.2f
ro_10:
    .word 0x3F99999A  # 1.2f
    .word 0x00000000
    .word 0x00000000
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
