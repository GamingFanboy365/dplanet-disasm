# DLL 140 (id 0x1024): modgfx36 (effect script for modgfx (DLL 14))
# text 0x5D0, rodata 0x30, data 0x210, bss 0x0
.include "dll.inc"

dll_header 1, 1, 1
dll_ctor   modgfx36_ctor
dll_dtor   modgfx36_dtor
dll_export modgfx36_start  # 0
dll_header_end

dll_got
got_import gDLL_modgfx, 0x10
dll_gp_relocs
    .word modgfx36_start
dll_data_relocs
dll_got_end

dll_text

glabel modgfx36_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel modgfx36_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# thin rings of blue energy rising 80 units around the object, sound; variants set place and size
# export 0
glabel modgfx36_start
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x3A8
/* 0028 */ lw     $t0, GOT_data($gp)
/* 002C */ mtc1   $zero, $f0
/* 0030 */ sw     $ra, 0x2C($sp)
/* 0034 */ sw     $gp, 0x28($sp)
/* 0038 */ sw     $a0, 0x3A8($sp)
/* 003C */ sw     $a1, 0x3AC($sp)
/* 0040 */ sw     $a2, 0x3B0($sp)
/* 0044 */ sw     $a3, 0x3B4($sp)
/* 0048 */ addiu  $t0, $t0, %lo(data_1B0)
/* 004C */ lw     $t8, 0x3AC($sp)
/* 0050 */ addiu  $t6, $zero, 0x15
/* 0054 */ addiu  $t7, $zero, 0x4
/* 0058 */ sb     $zero, 0x5E($sp)
/* 005C */ sh     $t6, 0x5C($sp)
/* 0060 */ sw     $t0, 0x58($sp)
/* 0064 */ sw     $t7, 0x48($sp)
/* 0068 */ swc1   $f0, 0x4C($sp)
/* 006C */ swc1   $f0, 0x50($sp)
/* 0070 */ beqz   $t8, .L84
/* 0074 */ swc1   $f0, 0x54($sp)
/* 0078 */ addiu  $at, $zero, 0x3
/* 007C */ bne    $t8, $at, .LC0
/* 0080 */ lw     $t7, 0x3AC($sp)
.L84:
/* 0084 */ lui    $at, 0x3F00
/* 0088 */ mtc1   $at, $f2
/* 008C */ lw     $at, GOT_ro($gp)
/* 0090 */ addiu  $t9, $zero, 0x15
/* 0094 */ addiu  $t6, $zero, 0x2
/* 0098 */ lwc1   $f4, %lo(ro_0)($at)
/* 009C */ sb     $zero, 0x76($sp)
/* 00A0 */ sh     $t9, 0x74($sp)
/* 00A4 */ sw     $t0, 0x70($sp)
/* 00A8 */ sw     $t6, 0x60($sp)
/* 00AC */ addiu  $v0, $sp, 0x78
/* 00B0 */ swc1   $f2, 0x64($sp)
/* 00B4 */ swc1   $f2, 0x6C($sp)
/* 00B8 */ b      .L144
/* 00BC */ swc1   $f4, 0x68($sp)
.LC0:
/* 00C0 */ addiu  $at, $zero, 0x1
/* 00C4 */ beq    $t7, $at, .LD8
/* 00C8 */ addiu  $t8, $zero, 0x15
/* 00CC */ addiu  $at, $zero, 0x2
/* 00D0 */ bne    $t7, $at, .L110
/* 00D4 */ addiu  $t6, $zero, 0x15
.LD8:
/* 00D8 */ lw     $at, GOT_ro($gp)
/* 00DC */ addiu  $t9, $zero, 0x2
/* 00E0 */ sb     $zero, 0x76($sp)
/* 00E4 */ lwc1   $f2, %lo(ro_4)($at)
/* 00E8 */ lw     $at, GOT_ro($gp)
/* 00EC */ sh     $t8, 0x74($sp)
/* 00F0 */ sw     $t0, 0x70($sp)
/* 00F4 */ lwc1   $f6, %lo(ro_8)($at)
/* 00F8 */ sw     $t9, 0x60($sp)
/* 00FC */ addiu  $v0, $sp, 0x78
/* 0100 */ swc1   $f2, 0x64($sp)
/* 0104 */ swc1   $f2, 0x6C($sp)
/* 0108 */ b      .L144
/* 010C */ swc1   $f6, 0x68($sp)
.L110:
/* 0110 */ lw     $at, GOT_ro($gp)
/* 0114 */ addiu  $t7, $zero, 0x2
/* 0118 */ sb     $zero, 0x76($sp)
/* 011C */ lwc1   $f2, %lo(ro_C)($at)
/* 0120 */ lw     $at, GOT_ro($gp)
/* 0124 */ sh     $t6, 0x74($sp)
/* 0128 */ sw     $t0, 0x70($sp)
/* 012C */ lwc1   $f8, %lo(ro_10)($at)
/* 0130 */ sw     $t7, 0x60($sp)
/* 0134 */ addiu  $v0, $sp, 0x78
/* 0138 */ swc1   $f2, 0x64($sp)
/* 013C */ swc1   $f2, 0x6C($sp)
/* 0140 */ swc1   $f8, 0x68($sp)
.L144:
/* 0144 */ lui    $at, 0x3F80
/* 0148 */ mtc1   $at, $f14
/* 014C */ lui    $at, 0xC120
/* 0150 */ mtc1   $at, $f10
/* 0154 */ lui    $at, 0x4120
/* 0158 */ mtc1   $at, $f18
/* 015C */ lui    $at, 0x4080
/* 0160 */ mtc1   $at, $f2
/* 0164 */ lui    $at, 0x4100
/* 0168 */ mtc1   $at, $f12
/* 016C */ addiu  $v1, $zero, 0x1
/* 0170 */ lui    $at, 0x431B
/* 0174 */ mtc1   $at, $f4
/* 0178 */ lui    $at, 0x425C
/* 017C */ mtc1   $at, $f6
/* 0180 */ sb     $v1, 0x2E($v0)
/* 0184 */ sb     $v1, 0x46($v0)
/* 0188 */ sb     $v1, 0x5E($v0)
/* 018C */ sb     $v1, 0x76($v0)
/* 0190 */ lui    $at, 0x4170
/* 0194 */ sb     $v1, 0x8E($v0)
/* 0198 */ lw     $t3, GOT_data($gp)
/* 019C */ lw     $t4, GOT_data($gp)
/* 01A0 */ mtc1   $at, $f16
/* 01A4 */ addiu  $v1, $zero, 0x3
/* 01A8 */ addiu  $a0, $zero, 0x15
/* 01AC */ addiu  $a1, $zero, 0x7
/* 01B0 */ addiu  $a2, $zero, 0x4
/* 01B4 */ lui    $a3, 0x40
/* 01B8 */ lui    $at, 0x41F0
/* 01BC */ mtc1   $at, $f8
/* 01C0 */ addiu  $t1, $zero, 0x4000
/* 01C4 */ addiu  $t2, $zero, 0x2
/* 01C8 */ addiu  $t5, $zero, 0x1E
/* 01CC */ lui    $ra, 0x2
/* 01D0 */ addiu  $t3, $t3, %lo(data_164)
/* 01D4 */ addiu  $t4, $t4, %lo(data_174)
/* 01D8 */ addiu  $t8, $zero, 0x2
/* 01DC */ sb     $zero, 0x16($v0)
/* 01E0 */ sh     $zero, 0x14($v0)
/* 01E4 */ sw     $zero, 0x10($v0)
/* 01E8 */ sw     $a3, 0x0($v0)
/* 01EC */ swc1   $f0, 0x4($v0)
/* 01F0 */ swc1   $f0, 0xC($v0)
/* 01F4 */ sh     $a0, 0x2C($v0)
/* 01F8 */ sw     $t0, 0x28($v0)
/* 01FC */ sw     $t8, 0x18($v0)
/* 0200 */ sh     $a1, 0x44($v0)
/* 0204 */ sw     $t3, 0x40($v0)
/* 0208 */ sw     $a2, 0x30($v0)
/* 020C */ swc1   $f0, 0x38($v0)
/* 0210 */ swc1   $f0, 0x3C($v0)
/* 0214 */ sh     $a1, 0x5C($v0)
/* 0218 */ sw     $t4, 0x58($v0)
/* 021C */ sw     $a2, 0x48($v0)
/* 0220 */ swc1   $f0, 0x50($v0)
/* 0224 */ swc1   $f0, 0x54($v0)
/* 0228 */ sh     $a0, 0x74($v0)
/* 022C */ sw     $t0, 0x70($v0)
/* 0230 */ sw     $t1, 0x60($v0)
/* 0234 */ swc1   $f0, 0x6C($v0)
/* 0238 */ sh     $zero, 0x8C($v0)
/* 023C */ sw     $zero, 0x88($v0)
/* 0240 */ sw     $a3, 0x78($v0)
/* 0244 */ swc1   $f0, 0x7C($v0)
/* 0248 */ swc1   $f0, 0x84($v0)
/* 024C */ sb     $t2, 0xA6($v0)
/* 0250 */ sh     $t5, 0xA4($v0)
/* 0254 */ sw     $zero, 0xA0($v0)
/* 0258 */ sw     $ra, 0x90($v0)
/* 025C */ swc1   $f0, 0x98($v0)
/* 0260 */ swc1   $f0, 0x9C($v0)
/* 0264 */ sb     $t2, 0xBE($v0)
/* 0268 */ sh     $a0, 0xBC($v0)
/* 026C */ sw     $t0, 0xB8($v0)
/* 0270 */ sw     $t1, 0xA8($v0)
/* 0274 */ swc1   $f0, 0xB4($v0)
/* 0278 */ sb     $t2, 0xD6($v0)
/* 027C */ sh     $zero, 0xD4($v0)
/* 0280 */ sw     $zero, 0xD0($v0)
/* 0284 */ sw     $a3, 0xC0($v0)
/* 0288 */ swc1   $f0, 0xC4($v0)
/* 028C */ swc1   $f0, 0xCC($v0)
/* 0290 */ sb     $v1, 0xEE($v0)
/* 0294 */ sh     $a0, 0xEC($v0)
/* 0298 */ sw     $t0, 0xE8($v0)
/* 029C */ sw     $t1, 0xD8($v0)
/* 02A0 */ swc1   $f0, 0xE4($v0)
/* 02A4 */ sb     $v1, 0x106($v0)
/* 02A8 */ sh     $a1, 0x104($v0)
/* 02AC */ sw     $t3, 0x100($v0)
/* 02B0 */ sw     $a2, 0xF0($v0)
/* 02B4 */ swc1   $f0, 0xF4($v0)
/* 02B8 */ swc1   $f0, 0xF8($v0)
/* 02BC */ swc1   $f0, 0xFC($v0)
/* 02C0 */ sb     $v1, 0x11E($v0)
/* 02C4 */ sh     $a1, 0x11C($v0)
/* 02C8 */ sw     $t4, 0x118($v0)
/* 02CC */ sw     $a2, 0x108($v0)
/* 02D0 */ swc1   $f0, 0x10C($v0)
/* 02D4 */ swc1   $f0, 0x110($v0)
/* 02D8 */ swc1   $f0, 0x114($v0)
/* 02DC */ sb     $v1, 0x136($v0)
/* 02E0 */ sh     $t5, 0x134($v0)
/* 02E4 */ sw     $zero, 0x130($v0)
/* 02E8 */ sw     $ra, 0x120($v0)
/* 02EC */ swc1   $f0, 0x128($v0)
/* 02F0 */ swc1   $f0, 0x12C($v0)
/* 02F4 */ sb     $v1, 0x14E($v0)
/* 02F8 */ sh     $zero, 0x14C($v0)
/* 02FC */ sw     $zero, 0x148($v0)
/* 0300 */ sw     $a3, 0x138($v0)
/* 0304 */ swc1   $f0, 0x13C($v0)
/* 0308 */ swc1   $f0, 0x144($v0)
/* 030C */ swc1   $f14, 0x1C($v0)
/* 0310 */ swc1   $f14, 0x24($v0)
/* 0314 */ swc1   $f14, 0x94($v0)
/* 0318 */ swc1   $f14, 0x124($v0)
/* 031C */ swc1   $f10, 0x8($v0)
/* 0320 */ swc1   $f18, 0x20($v0)
/* 0324 */ swc1   $f2, 0x64($v0)
/* 0328 */ swc1   $f2, 0xAC($v0)
/* 032C */ swc1   $f2, 0xDC($v0)
/* 0330 */ swc1   $f12, 0x68($v0)
/* 0334 */ swc1   $f12, 0xB0($v0)
/* 0338 */ swc1   $f12, 0xE0($v0)
/* 033C */ swc1   $f4, 0x34($v0)
/* 0340 */ swc1   $f6, 0x4C($v0)
/* 0344 */ swc1   $f16, 0x80($v0)
/* 0348 */ swc1   $f16, 0x140($v0)
/* 034C */ swc1   $f8, 0xC8($v0)
/* 0350 */ lw     $t7, 0x3AC($sp)
/* 0354 */ lw     $t9, 0x3A8($sp)
/* 0358 */ lw     $t6, 0x3AC($sp)
/* 035C */ sltiu  $at, $t7, 0x6
/* 0360 */ addiu  $v0, $v0, 0x150
/* 0364 */ sb     $zero, 0x3A0($sp)
/* 0368 */ swc1   $f0, 0x374($sp)
/* 036C */ swc1   $f0, 0x378($sp)
/* 0370 */ swc1   $f0, 0x37C($sp)
/* 0374 */ sw     $t9, 0x34C($sp)
/* 0378 */ beqz   $at, .L428
/* 037C */ sh     $t6, 0x38C($sp)
/* 0380 */ lw     $at, GOT_ro($gp)
/* 0384 */ sll    $t7, $t7, 2
/* 0388 */ addu   $at, $at, $t7
/* 038C */ lw     $t7, %lo(jtbl_14)($at)
/* 0390 */ addu   $t7, $t7, $gp
/* 0394 */ jr     $t7
/* 0398 */ nop
.L39C:
/* 039C */ lui    $at, 0x41B8
/* 03A0 */ mtc1   $at, $f10
/* 03A4 */ b      .L428
/* 03A8 */ swc1   $f10, 0x37C($sp)
.L3AC:
/* 03AC */ lui    $at, 0xC188
/* 03B0 */ mtc1   $at, $f18
/* 03B4 */ lui    $at, 0x4190
/* 03B8 */ mtc1   $at, $f4
/* 03BC */ swc1   $f18, 0x374($sp)
/* 03C0 */ b      .L428
/* 03C4 */ swc1   $f4, 0x37C($sp)
.L3C8:
/* 03C8 */ lui    $at, 0x4188
/* 03CC */ mtc1   $at, $f6
/* 03D0 */ lui    $at, 0x4190
/* 03D4 */ mtc1   $at, $f8
/* 03D8 */ swc1   $f6, 0x374($sp)
/* 03DC */ b      .L428
/* 03E0 */ swc1   $f8, 0x37C($sp)
.L3E4:
/* 03E4 */ lui    $at, 0xC1D0
/* 03E8 */ mtc1   $at, $f10
/* 03EC */ b      .L428
/* 03F0 */ swc1   $f10, 0x37C($sp)
.L3F4:
/* 03F4 */ lui    $at, 0xC188
/* 03F8 */ mtc1   $at, $f18
/* 03FC */ lui    $at, 0xC140
/* 0400 */ mtc1   $at, $f4
/* 0404 */ swc1   $f18, 0x374($sp)
/* 0408 */ b      .L428
/* 040C */ swc1   $f4, 0x37C($sp)
.L410:
/* 0410 */ lui    $at, 0x4188
/* 0414 */ mtc1   $at, $f6
/* 0418 */ lui    $at, 0xC140
/* 041C */ mtc1   $at, $f8
/* 0420 */ swc1   $f6, 0x374($sp)
/* 0424 */ swc1   $f8, 0x37C($sp)
.L428:
/* 0428 */ addiu  $t8, $zero, 0x2
/* 042C */ addiu  $a2, $sp, 0x48
/* 0430 */ sw     $t8, 0x388($sp)
/* 0434 */ subu   $t8, $v0, $a2
/* 0438 */ addiu  $at, $zero, 0x18
/* 043C */ div    $zero, $t8, $at
/* 0440 */ addiu  $t6, $zero, 0xE
/* 0444 */ sb     $t6, 0x3A1($sp)
/* 0448 */ lw     $t6, GOT_data($gp)
/* 044C */ addiu  $t7, $zero, 0xA
/* 0450 */ sb     $t7, 0x3A3($sp)
/* 0454 */ lh     $t6, %lo(data_1F8)($t6)
/* 0458 */ lw     $t7, GOT_data($gp)
/* 045C */ lw     $t8, GOT_data($gp)
/* 0460 */ sh     $t6, 0x38E($sp)
/* 0464 */ lw     $t6, GOT_data($gp)
/* 0468 */ addiu  $t9, $zero, 0x7
/* 046C */ sw     $t9, 0x384($sp)
/* 0470 */ addiu  $a1, $zero, 0x3
/* 0474 */ lh     $t7, %lo(data_1F8+2)($t7)
/* 0478 */ lh     $t8, %lo(data_1FC)($t8)
/* 047C */ mflo   $t9
/* 0480 */ sll    $a0, $a1, 1
/* 0484 */ addiu  $t6, $t6, %lo(data_1F8)
/* 0488 */ sb     $t9, 0x3A5($sp)
/* 048C */ addu   $v1, $a0, $t6
/* 0490 */ addiu  $t9, $sp, 0x348
/* 0494 */ addu   $v0, $a0, $t9
/* 0498 */ sh     $t7, 0x390($sp)
/* 049C */ sh     $t8, 0x392($sp)
/* 04A0 */ swc1   $f0, 0x368($sp)
/* 04A4 */ swc1   $f0, 0x36C($sp)
/* 04A8 */ swc1   $f0, 0x370($sp)
/* 04AC */ swc1   $f14, 0x380($sp)
/* 04B0 */ sb     $zero, 0x3A2($sp)
/* 04B4 */ lh     $t8, 0x2($v1)
/* 04B8 */ lh     $t7, 0x0($v1)
/* 04BC */ lh     $t9, 0x4($v1)
/* 04C0 */ lh     $t6, 0x6($v1)
/* 04C4 */ sh     $t8, 0x48($v0)
/* 04C8 */ sh     $t7, 0x46($v0)
/* 04CC */ sh     $t9, 0x4A($v0)
/* 04D0 */ sh     $t6, 0x4C($v0)
/* 04D4 */ lw     $v0, 0x3B4($sp)
/* 04D8 */ lui    $at, 0xC01
/* 04DC */ ori    $at, $at, 0x80
/* 04E0 */ or     $t7, $v0, $at
/* 04E4 */ andi   $t8, $t7, 0x1
/* 04E8 */ sw     $a2, 0x348($sp)
/* 04EC */ beqz   $t8, .L568
/* 04F0 */ sw     $t7, 0x39C($sp)
/* 04F4 */ lw     $t9, 0x34C($sp)
/* 04F8 */ lwc1   $f10, 0x374($sp)
/* 04FC */ lw     $t6, 0x3B0($sp)
/* 0500 */ beql   $t9, $zero, .L53C
/* 0504 */ lwc1   $f8, 0x374($sp)
/* 0508 */ lwc1   $f18, 0x18($t9)
/* 050C */ lwc1   $f6, 0x378($sp)
/* 0510 */ add.s  $f4, $f10, $f18
/* 0514 */ lwc1   $f18, 0x37C($sp)
/* 0518 */ swc1   $f4, 0x374($sp)
/* 051C */ lwc1   $f8, 0x1C($t9)
/* 0520 */ add.s  $f10, $f6, $f8
/* 0524 */ swc1   $f10, 0x378($sp)
/* 0528 */ lwc1   $f4, 0x20($t9)
/* 052C */ add.s  $f6, $f18, $f4
/* 0530 */ b      .L568
/* 0534 */ swc1   $f6, 0x37C($sp)
/* 0538 */ lwc1   $f8, 0x374($sp)
.L53C:
/* 053C */ lwc1   $f10, 0xC($t6)
/* 0540 */ lwc1   $f4, 0x378($sp)
/* 0544 */ add.s  $f18, $f8, $f10
/* 0548 */ lwc1   $f10, 0x37C($sp)
/* 054C */ swc1   $f18, 0x374($sp)
/* 0550 */ lwc1   $f6, 0x10($t6)
/* 0554 */ add.s  $f8, $f4, $f6
/* 0558 */ swc1   $f8, 0x378($sp)
/* 055C */ lwc1   $f18, 0x14($t6)
/* 0560 */ add.s  $f4, $f10, $f18
/* 0564 */ swc1   $f4, 0x37C($sp)
.L568:
/* 0568 */ lw     $t6, GOT_gDLL_modgfx($gp)
/* 056C */ lw     $t8, GOT_data($gp)
/* 0570 */ addiu  $t7, $zero, 0x18
/* 0574 */ lw     $t6, 0x0($t6)
/* 0578 */ addiu  $t9, $zero, 0x2E
/* 057C */ addiu  $t8, $t8, %lo(data_D4)
/* 0580 */ sw     $t8, 0x14($sp)
/* 0584 */ sw     $t9, 0x18($sp)
/* 0588 */ sw     $t7, 0x10($sp)
/* 058C */ sw     $zero, 0x1C($sp)
/* 0590 */ lw     $t7, 0x0($t6)
/* 0594 */ lw     $a3, GOT_data($gp)
/* 0598 */ addiu  $a0, $sp, 0x348
/* 059C */ lw     $t9, 0x8($t7)  # gDLL_modgfx[1]
/* 05A0 */ or     $a1, $zero, $zero
/* 05A4 */ addiu  $a2, $zero, 0x15
/* 05A8 */ jalr   $t9
/* 05AC */ addiu  $a3, $a3, %lo(data_0)
/* 05B0 */ lw     $gp, 0x28($sp)
/* 05B4 */ lw     $ra, 0x2C($sp)
/* 05B8 */ addiu  $sp, $sp, 0x3A8
/* 05BC */ jr     $ra
/* 05C0 */ nop
/* 05C4 */ nop
/* 05C8 */ nop
/* 05CC */ nop

dll_rodata
ro_0:
    .word 0x3D4CCCCD  # 0.05f
ro_4:
    .word 0x3EB33333  # 0.35f
ro_8:
    .word 0x3D4CCCCD  # 0.05f
ro_C:
    .word 0x3EB33333  # 0.35f
ro_10:
    .word 0x3D4CCCCD  # 0.05f
jtbl_14:
    .gpword .L39C
    .gpword .L3AC
    .gpword .L3C8
    .gpword .L3E4
    .gpword .L3F4
    .gpword .L410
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
    .word 0xFE0C0016
    .word 0x0000FC9E
    .word 0x000001F4
    .word 0x000B0000
    .word 0x00000000
    .word 0x03E80000
    .word 0x00000000
    .word 0x01F403E8
    .word 0x0000000F
    .word 0x036201F4
    .word 0x01F4000B
    .word 0x000F0362
    .word 0x01F4FE0C
    .word 0x0016000F
    .word 0x000001F4
    .word 0xFC180020
    .word 0x000FFC9E
    .word 0x01F4FE0C
    .word 0x0016000F
    .word 0xFC9E01F4
    .word 0x01F4000B
    .word 0x000F0000
    .word 0x01F403E8
    .word 0x0000000F
    .word 0x00001770
    .word 0x03E80000
    .word 0x007F0362
    .word 0x177001F4
    .word 0x000B007F
    .word 0x03621770
    .word 0xFE0C0016
    .word 0x007F0000
    .word 0x1770FC18
    .word 0x0020007F
    .word 0xFC9E1770
    .word 0xFE0C0016
    .word 0x007FFC9E
    .word 0x177001F4
    .word 0x000B007F
    .word 0x00001770
    .word 0x03E80000
    .word 0x007F0000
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
data_164:
    .word 0x00000001
    .word 0x00020003
    .word 0x00040005
    .word 0x00060000
data_174:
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
    .word 0x0000001E
data_1FC:
    .word 0x003C001E
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
