# DLL 131 (id 0x101B): modgfx27 (effect script for modgfx (DLL 14))
# text 0x570, rodata 0x10, data 0x210, bss 0x0
.include "dll.inc"

dll_header 1, 1, 1
dll_ctor   modgfx27_ctor
dll_dtor   modgfx27_dtor
dll_export modgfx27_start  # 0
dll_header_end

dll_got
got_import mathRnd, 0x10
got_import gDLL_modgfx, 0x14
dll_gp_relocs
    .word modgfx27_start
dll_data_relocs
dll_got_end

dll_text

glabel modgfx27_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel modgfx27_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# tube of yellow energy bands, 270 high, opens, turns blue-white to yellow, closes (250 ticks); sound
# export 0
glabel modgfx27_start
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ lw     $at, GOT_ro($gp)
/* 0028 */ addiu  $sp, $sp, -0x3B0
/* 002C */ lw     $t0, GOT_data($gp)
/* 0030 */ lwc1   $f2, %lo(ro_0)($at)
/* 0034 */ lui    $at, 0x4348
/* 0038 */ mtc1   $at, $f12
/* 003C */ mtc1   $zero, $f0
/* 0040 */ sw     $ra, 0x2C($sp)
/* 0044 */ sw     $gp, 0x28($sp)
/* 0048 */ sw     $a0, 0x3B0($sp)
/* 004C */ sw     $a1, 0x3B4($sp)
/* 0050 */ sw     $a2, 0x3B8($sp)
/* 0054 */ sw     $a3, 0x3BC($sp)
/* 0058 */ lui    $v0, 0x40
/* 005C */ addiu  $t0, $t0, %lo(data_1B4)
/* 0060 */ lui    $at, 0x4040
/* 0064 */ mtc1   $at, $f4
/* 0068 */ lui    $at, 0x42C8
/* 006C */ mtc1   $at, $f6
/* 0070 */ lui    $at, 0x3FC0
/* 0074 */ mtc1   $at, $f8
/* 0078 */ lui    $at, 0x437F
/* 007C */ mtc1   $at, $f10
/* 0080 */ addiu  $t9, $zero, 0x2
/* 0084 */ lui    $at, 0x4000
/* 0088 */ mtc1   $at, $f16
/* 008C */ addiu  $t8, $zero, 0x15
/* 0090 */ sw     $t9, 0x68($sp)
/* 0094 */ addiu  $t6, $zero, 0x15
/* 0098 */ addiu  $t7, $zero, 0x4
/* 009C */ sh     $t8, 0x7C($sp)
/* 00A0 */ addiu  $t9, $zero, 0x4
/* 00A4 */ lui    $at, 0x4080
/* 00A8 */ lw     $t8, GOT_data($gp)
/* 00AC */ mtc1   $at, $f18
/* 00B0 */ sh     $t6, 0x64($sp)
/* 00B4 */ sw     $t7, 0x50($sp)
/* 00B8 */ sw     $t9, 0xC8($sp)
/* 00BC */ lw     $t9, GOT_mathRnd($gp)
/* 00C0 */ addiu  $t1, $zero, 0x124
/* 00C4 */ lui    $t2, 0x2
/* 00C8 */ addiu  $t3, $zero, 0x1
/* 00CC */ addiu  $t4, $zero, 0x15
/* 00D0 */ addiu  $t5, $zero, 0x2
/* 00D4 */ addiu  $t6, $zero, 0x1
/* 00D8 */ addiu  $t7, $zero, 0xE
/* 00DC */ lui    $at, 0xC2C8
/* 00E0 */ swc1   $f4, 0x70($sp)
/* 00E4 */ mtc1   $at, $f4
/* 00E8 */ sh     $t1, 0xAC($sp)
/* 00EC */ sw     $t2, 0x98($sp)
/* 00F0 */ sb     $t3, 0xC6($sp)
/* 00F4 */ sh     $t4, 0xC4($sp)
/* 00F8 */ sw     $t5, 0xB0($sp)
/* 00FC */ sb     $t6, 0xDE($sp)
/* 0100 */ sh     $t7, 0xDC($sp)
/* 0104 */ addiu  $t1, $zero, 0x1
/* 0108 */ addiu  $t2, $zero, 0x15
/* 010C */ addiu  $t3, $zero, 0x4000
/* 0110 */ addiu  $t4, $zero, 0x1
/* 0114 */ addiu  $t5, $zero, 0x1
/* 0118 */ addiu  $t6, $zero, 0x15
/* 011C */ addiu  $t7, $zero, 0x8
/* 0120 */ addiu  $t8, $t8, %lo(data_1E0)
/* 0124 */ sb     $zero, 0x66($sp)
/* 0128 */ sw     $t0, 0x60($sp)
/* 012C */ swc1   $f0, 0x54($sp)
/* 0130 */ swc1   $f0, 0x58($sp)
/* 0134 */ swc1   $f0, 0x5C($sp)
/* 0138 */ sb     $zero, 0x7E($sp)
/* 013C */ sw     $t0, 0x78($sp)
/* 0140 */ swc1   $f2, 0x6C($sp)
/* 0144 */ swc1   $f2, 0x74($sp)
/* 0148 */ sb     $zero, 0x96($sp)
/* 014C */ sh     $zero, 0x94($sp)
/* 0150 */ sw     $zero, 0x90($sp)
/* 0154 */ sw     $v0, 0x80($sp)
/* 0158 */ swc1   $f0, 0x84($sp)
/* 015C */ swc1   $f0, 0x8C($sp)
/* 0160 */ sb     $zero, 0xAE($sp)
/* 0164 */ sw     $zero, 0xA8($sp)
/* 0168 */ swc1   $f0, 0x9C($sp)
/* 016C */ swc1   $f0, 0xA0($sp)
/* 0170 */ swc1   $f0, 0xA4($sp)
/* 0174 */ sw     $t0, 0xC0($sp)
/* 0178 */ swc1   $f12, 0xB4($sp)
/* 017C */ swc1   $f12, 0xBC($sp)
/* 0180 */ sw     $t8, 0xD8($sp)
/* 0184 */ swc1   $f0, 0xD0($sp)
/* 0188 */ swc1   $f0, 0xD4($sp)
/* 018C */ sb     $t1, 0xF6($sp)
/* 0190 */ sh     $t2, 0xF4($sp)
/* 0194 */ sw     $t0, 0xF0($sp)
/* 0198 */ sw     $t3, 0xE0($sp)
/* 019C */ swc1   $f0, 0xEC($sp)
/* 01A0 */ sb     $t4, 0x10E($sp)
/* 01A4 */ sh     $zero, 0x10C($sp)
/* 01A8 */ sw     $zero, 0x108($sp)
/* 01AC */ sw     $v0, 0xF8($sp)
/* 01B0 */ swc1   $f0, 0xFC($sp)
/* 01B4 */ swc1   $f0, 0x104($sp)
/* 01B8 */ sb     $t5, 0x126($sp)
/* 01BC */ sh     $t6, 0x124($sp)
/* 01C0 */ sw     $t0, 0x120($sp)
/* 01C4 */ sw     $t7, 0x110($sp)
/* 01C8 */ addiu  $a0, $zero, 0x64
/* 01CC */ addiu  $a1, $zero, 0xFF
/* 01D0 */ swc1   $f6, 0x88($sp)
/* 01D4 */ swc1   $f8, 0xB8($sp)
/* 01D8 */ swc1   $f10, 0xCC($sp)
/* 01DC */ swc1   $f16, 0xE4($sp)
/* 01E0 */ swc1   $f18, 0xE8($sp)
/* 01E4 */ jalr   $t9
/* 01E8 */ swc1   $f4, 0x100($sp)
/* 01EC */ mtc1   $v0, $f6
/* 01F0 */ lui    $at, 0x437F
/* 01F4 */ mtc1   $at, $f2
/* 01F8 */ lw     $gp, 0x28($sp)
/* 01FC */ cvt.s.w $f8, $f6
/* 0200 */ lui    $at, 0x4000
/* 0204 */ mtc1   $at, $f10
/* 0208 */ lw     $t0, GOT_data($gp)
/* 020C */ lui    $at, 0x4080
/* 0210 */ mtc1   $zero, $f0
/* 0214 */ mtc1   $at, $f16
/* 0218 */ addiu  $a2, $zero, 0x15
/* 021C */ addiu  $a3, $zero, 0x2
/* 0220 */ addiu  $t8, $zero, 0x4000
/* 0224 */ addiu  $t0, $t0, %lo(data_1B4)
/* 0228 */ swc1   $f8, 0x114($sp)
/* 022C */ sb     $a3, 0x13E($sp)
/* 0230 */ sh     $a2, 0x13C($sp)
/* 0234 */ sw     $t0, 0x138($sp)
/* 0238 */ sw     $t8, 0x128($sp)
/* 023C */ addiu  $v1, $sp, 0x140
/* 0240 */ swc1   $f2, 0x118($sp)
/* 0244 */ swc1   $f2, 0x11C($sp)
/* 0248 */ swc1   $f10, 0x12C($sp)
/* 024C */ swc1   $f0, 0x134($sp)
/* 0250 */ swc1   $f16, 0x130($sp)
/* 0254 */ addiu  $t9, $zero, 0x8
/* 0258 */ sb     $a3, 0x16($v1)
/* 025C */ sh     $a2, 0x14($v1)
/* 0260 */ sw     $t0, 0x10($v1)
/* 0264 */ sw     $t9, 0x0($v1)
/* 0268 */ lw     $t9, GOT_mathRnd($gp)
/* 026C */ sw     $v1, 0x4C($sp)
/* 0270 */ addiu  $a0, $zero, 0x64
/* 0274 */ jalr   $t9
/* 0278 */ addiu  $a1, $zero, 0xFF
/* 027C */ lw     $gp, 0x28($sp)
/* 0280 */ lw     $v1, 0x4C($sp)
/* 0284 */ mtc1   $v0, $f18
/* 0288 */ lui    $at, 0x437F
/* 028C */ mtc1   $at, $f2
/* 0290 */ mtc1   $zero, $f0
/* 0294 */ cvt.s.w $f4, $f18
/* 0298 */ lw     $t4, GOT_data($gp)
/* 029C */ lui    $at, 0x3F80
/* 02A0 */ swc1   $f2, 0x8($v1)
/* 02A4 */ swc1   $f2, 0xC($v1)
/* 02A8 */ mtc1   $at, $f2
/* 02AC */ lw     $at, GOT_ro($gp)
/* 02B0 */ addiu  $a0, $zero, 0x3
/* 02B4 */ addiu  $t1, $zero, 0x124
/* 02B8 */ lui    $t2, 0x2
/* 02BC */ addiu  $t3, $zero, 0xE
/* 02C0 */ addiu  $t5, $zero, 0x4
/* 02C4 */ addiu  $t4, $t4, %lo(data_1E0)
/* 02C8 */ swc1   $f4, 0x4($v1)
/* 02CC */ sb     $a0, 0x2E($v1)
/* 02D0 */ sh     $t1, 0x2C($v1)
/* 02D4 */ sw     $zero, 0x28($v1)
/* 02D8 */ sw     $t2, 0x18($v1)
/* 02DC */ sb     $a0, 0x46($v1)
/* 02E0 */ sh     $t3, 0x44($v1)
/* 02E4 */ sw     $t4, 0x40($v1)
/* 02E8 */ sw     $t5, 0x30($v1)
/* 02EC */ swc1   $f0, 0x1C($v1)
/* 02F0 */ swc1   $f0, 0x20($v1)
/* 02F4 */ swc1   $f0, 0x24($v1)
/* 02F8 */ swc1   $f0, 0x34($v1)
/* 02FC */ swc1   $f0, 0x38($v1)
/* 0300 */ swc1   $f0, 0x3C($v1)
/* 0304 */ lwc1   $f12, %lo(ro_4)($at)
/* 0308 */ lui    $at, 0x4000
/* 030C */ mtc1   $at, $f6
/* 0310 */ lui    $at, 0x4080
/* 0314 */ mtc1   $at, $f8
/* 0318 */ addiu  $a2, $zero, 0x15
/* 031C */ lui    $at, 0x42C8
/* 0320 */ mtc1   $at, $f10
/* 0324 */ addiu  $t7, $zero, 0x2
/* 0328 */ sh     $a2, 0x5C($v1)
/* 032C */ sh     $a2, 0x74($v1)
/* 0330 */ addiu  $a2, $sp, 0x50
/* 0334 */ lui    $at, 0x43C8
/* 0338 */ sw     $t7, 0x60($v1)
/* 033C */ addiu  $v1, $v1, 0xA8
/* 0340 */ mtc1   $at, $f16
/* 0344 */ subu   $t7, $v1, $a2
/* 0348 */ addiu  $at, $zero, 0x18
/* 034C */ div    $zero, $t7, $at
/* 0350 */ lw     $t0, GOT_data($gp)
/* 0354 */ addiu  $t6, $zero, 0x4000
/* 0358 */ lui    $t8, 0x40
/* 035C */ lui    $t9, 0x8
/* 0360 */ addiu  $t0, $t0, %lo(data_1B4)
/* 0364 */ sb     $a0, -0x4A($v1)
/* 0368 */ sw     $t6, -0x60($v1)
/* 036C */ sb     $a0, -0x32($v1)
/* 0370 */ sb     $a0, -0x1A($v1)
/* 0374 */ sw     $t8, -0x30($v1)
/* 0378 */ sb     $a0, -0x2($v1)
/* 037C */ sw     $t9, -0x18($v1)
/* 0380 */ sw     $t0, -0x50($v1)
/* 0384 */ sw     $t0, -0x38($v1)
/* 0388 */ sh     $zero, -0x1C($v1)
/* 038C */ sw     $zero, -0x20($v1)
/* 0390 */ sh     $zero, -0x4($v1)
/* 0394 */ sw     $zero, -0x8($v1)
/* 0398 */ swc1   $f0, -0x54($v1)
/* 039C */ swc1   $f0, -0x2C($v1)
/* 03A0 */ swc1   $f0, -0x24($v1)
/* 03A4 */ swc1   $f0, -0x14($v1)
/* 03A8 */ swc1   $f0, -0xC($v1)
/* 03AC */ swc1   $f2, -0x40($v1)
/* 03B0 */ swc1   $f12, -0x44($v1)
/* 03B4 */ swc1   $f12, -0x3C($v1)
/* 03B8 */ swc1   $f6, -0x5C($v1)
/* 03BC */ swc1   $f8, -0x58($v1)
/* 03C0 */ swc1   $f10, -0x28($v1)
/* 03C4 */ swc1   $f16, -0x10($v1)
/* 03C8 */ lw     $t1, 0x3B0($sp)
/* 03CC */ lw     $t2, 0x3B4($sp)
/* 03D0 */ addiu  $t4, $zero, 0x7
/* 03D4 */ sw     $t4, 0x38C($sp)
/* 03D8 */ lw     $t4, GOT_data($gp)
/* 03DC */ sw     $t1, 0x354($sp)
/* 03E0 */ sh     $t2, 0x394($sp)
/* 03E4 */ lw     $t2, GOT_data($gp)
/* 03E8 */ lw     $t1, GOT_data($gp)
/* 03EC */ lw     $t9, GOT_data($gp)
/* 03F0 */ addiu  $a1, $zero, 0x3
/* 03F4 */ sll    $a0, $a1, 1
/* 03F8 */ addiu  $t4, $t4, %lo(data_1FC)
/* 03FC */ lh     $t2, %lo(data_200)($t2)
/* 0400 */ lh     $t1, %lo(data_1FC+2)($t1)
/* 0404 */ lh     $t9, %lo(data_1FC)($t9)
/* 0408 */ addiu  $t3, $zero, 0x2
/* 040C */ addu   $v1, $a0, $t4
/* 0410 */ sw     $t3, 0x390($sp)
/* 0414 */ addiu  $t5, $zero, 0xE
/* 0418 */ addiu  $t6, $zero, 0x1E
/* 041C */ mflo   $t8
/* 0420 */ sb     $t5, 0x3A9($sp)
/* 0424 */ sb     $t6, 0x3AB($sp)
/* 0428 */ sb     $t8, 0x3AD($sp)
/* 042C */ addiu  $t3, $sp, 0x350
/* 0430 */ sb     $zero, 0x3A8($sp)
/* 0434 */ sb     $zero, 0x3AA($sp)
/* 0438 */ addu   $v0, $a0, $t3
/* 043C */ swc1   $f0, 0x37C($sp)
/* 0440 */ swc1   $f0, 0x380($sp)
/* 0444 */ swc1   $f0, 0x384($sp)
/* 0448 */ swc1   $f0, 0x370($sp)
/* 044C */ swc1   $f0, 0x374($sp)
/* 0450 */ swc1   $f0, 0x378($sp)
/* 0454 */ swc1   $f2, 0x388($sp)
/* 0458 */ sh     $t2, 0x39A($sp)
/* 045C */ sh     $t1, 0x398($sp)
/* 0460 */ sh     $t9, 0x396($sp)
/* 0464 */ lh     $t8, 0x6($v1)
/* 0468 */ lh     $t6, 0x2($v1)
/* 046C */ lh     $t5, 0x0($v1)
/* 0470 */ lh     $t7, 0x4($v1)
/* 0474 */ sh     $t8, 0x4C($v0)
/* 0478 */ sh     $t6, 0x48($v0)
/* 047C */ sh     $t5, 0x46($v0)
/* 0480 */ sh     $t7, 0x4A($v0)
/* 0484 */ lw     $v0, 0x3BC($sp)
/* 0488 */ lui    $at, 0xC01
/* 048C */ ori    $at, $at, 0x4C0
/* 0490 */ or     $t9, $v0, $at
/* 0494 */ andi   $t1, $t9, 0x1
/* 0498 */ sw     $a2, 0x350($sp)
/* 049C */ beqz   $t1, .L514
/* 04A0 */ sw     $t9, 0x3A4($sp)
/* 04A4 */ lw     $t2, 0x354($sp)
/* 04A8 */ lwc1   $f18, 0x37C($sp)
/* 04AC */ lw     $v0, 0x3B8($sp)
/* 04B0 */ beqz   $t2, .L4E8
/* 04B4 */ lwc1   $f8, 0x37C($sp)
/* 04B8 */ lwc1   $f4, 0xC($t2)
/* 04BC */ lwc1   $f8, 0x380($sp)
/* 04C0 */ add.s  $f6, $f18, $f4
/* 04C4 */ lwc1   $f18, 0x384($sp)
/* 04C8 */ swc1   $f6, 0x37C($sp)
/* 04CC */ lwc1   $f10, 0x10($t2)
/* 04D0 */ add.s  $f16, $f8, $f10
/* 04D4 */ swc1   $f16, 0x380($sp)
/* 04D8 */ lwc1   $f4, 0x14($t2)
/* 04DC */ add.s  $f6, $f18, $f4
/* 04E0 */ b      .L514
/* 04E4 */ swc1   $f6, 0x384($sp)
.L4E8:
/* 04E8 */ lwc1   $f10, 0xC($v0)
/* 04EC */ lwc1   $f18, 0x380($sp)
/* 04F0 */ add.s  $f16, $f8, $f10
/* 04F4 */ lwc1   $f8, 0x384($sp)
/* 04F8 */ swc1   $f16, 0x37C($sp)
/* 04FC */ lwc1   $f4, 0x10($v0)
/* 0500 */ add.s  $f6, $f18, $f4
/* 0504 */ swc1   $f6, 0x380($sp)
/* 0508 */ lwc1   $f10, 0x14($v0)
/* 050C */ add.s  $f16, $f8, $f10
/* 0510 */ swc1   $f16, 0x384($sp)
.L514:
/* 0514 */ lw     $t6, GOT_gDLL_modgfx($gp)
/* 0518 */ lw     $t4, GOT_data($gp)
/* 051C */ addiu  $t3, $zero, 0x18
/* 0520 */ lw     $t6, 0x0($t6)
/* 0524 */ addiu  $t5, $zero, 0xD9
/* 0528 */ addiu  $t4, $t4, %lo(data_D8)
/* 052C */ sw     $t4, 0x14($sp)
/* 0530 */ sw     $t5, 0x18($sp)
/* 0534 */ sw     $t3, 0x10($sp)
/* 0538 */ sw     $zero, 0x1C($sp)
/* 053C */ lw     $t7, 0x0($t6)
/* 0540 */ lw     $a3, GOT_data($gp)
/* 0544 */ addiu  $a0, $sp, 0x350
/* 0548 */ lw     $t9, 0x8($t7)  # gDLL_modgfx[1]
/* 054C */ or     $a1, $zero, $zero
/* 0550 */ addiu  $a2, $zero, 0x15
/* 0554 */ jalr   $t9
/* 0558 */ addiu  $a3, $a3, %lo(data_4)
/* 055C */ lw     $gp, 0x28($sp)
/* 0560 */ lw     $ra, 0x2C($sp)
/* 0564 */ addiu  $sp, $sp, 0x3B0
/* 0568 */ jr     $ra
/* 056C */ nop

dll_rodata
ro_0:
    .word 0x3C23D70A  # 0.01f
ro_4:
    .word 0x3C23D70A  # 0.01f
    .word 0x00000000
    .word 0x00000000

dll_data
data_0:
    .word 0x00000000
data_4:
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
    .word 0xFE0C0016
    .word 0x0000FC9E
    .word 0x000001F4
    .word 0x000B0000
    .word 0x00000000
    .word 0x03E80000
    .word 0x00000000
    .word 0x01F403E8
    .word 0x00000004
    .word 0x036201F4
    .word 0x01F4000B
    .word 0x00040362
    .word 0x01F4FE0C
    .word 0x00160004
    .word 0x000001F4
    .word 0xFC180020
    .word 0x0004FC9E
    .word 0x01F4FE0C
    .word 0x00160004
    .word 0xFC9E01F4
    .word 0x01F4000B
    .word 0x00040000
    .word 0x01F403E8
    .word 0x00000004
    .word 0x00001770
    .word 0x03E80000
    .word 0x003F0362
    .word 0x177001F4
    .word 0x000B003F
    .word 0x03621770
    .word 0xFE0C0016
    .word 0x003F0000
    .word 0x1770FC18
    .word 0x0020003F
    .word 0xFC9E1770
    .word 0xFE0C0016
    .word 0x003FFC9E
    .word 0x177001F4
    .word 0x000B003F
    .word 0x00001770
    .word 0x03E80000
    .word 0x003F0000
data_D8:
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
data_1B4:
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
data_1E0:
    .word 0x00070008
    .word 0x0009000A
    .word 0x000B000C
    .word 0x000D000E
    .word 0x000F0010
    .word 0x00110012
    .word 0x00130014
data_1FC:
    .word 0x00000032
data_200:
    .word 0x00960032
    .word 0x00010000
    .word 0x00000000
    .word 0x00000000
