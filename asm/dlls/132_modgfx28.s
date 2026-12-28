# DLL 132 (id 0x101C): modgfx28 (effect script for modgfx (DLL 14))
# text 0x540, rodata 0x10, data 0x230, bss 0x0
.include "dll.inc"

dll_header 1, 1, 1
dll_ctor   modgfx28_ctor
dll_dtor   modgfx28_dtor
dll_export modgfx28_start  # 0
dll_header_end

dll_got
got_import gDLL_modgfx, 0x10
dll_gp_relocs
    .word modgfx28_start
dll_data_relocs
dll_got_end

dll_text

glabel modgfx28_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel modgfx28_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# energy tube that spreads into a wide cone and fades (230 ticks): blue, variant 1 yellow and taller
# export 0
glabel modgfx28_start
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
/* 0048 */ addiu  $t0, $t0, %lo(data_1B4)
/* 004C */ lw     $t8, 0x3AC($sp)
/* 0050 */ addiu  $t6, $zero, 0x15
/* 0054 */ addiu  $t7, $zero, 0x4
/* 0058 */ sb     $zero, 0x5E($sp)
/* 005C */ sh     $t6, 0x5C($sp)
/* 0060 */ sw     $t0, 0x58($sp)
/* 0064 */ sw     $t7, 0x48($sp)
/* 0068 */ swc1   $f0, 0x4C($sp)
/* 006C */ swc1   $f0, 0x50($sp)
/* 0070 */ bnez   $t8, .LB4
/* 0074 */ swc1   $f0, 0x54($sp)
/* 0078 */ lw     $at, GOT_ro($gp)
/* 007C */ addiu  $t9, $zero, 0x15
/* 0080 */ addiu  $t4, $zero, 0x2
/* 0084 */ lwc1   $f2, %lo(ro_0)($at)
/* 0088 */ lui    $at, 0x3F80
/* 008C */ mtc1   $at, $f14
/* 0090 */ sb     $zero, 0x76($sp)
/* 0094 */ sh     $t9, 0x74($sp)
/* 0098 */ sw     $t0, 0x70($sp)
/* 009C */ sw     $t4, 0x60($sp)
/* 00A0 */ addiu  $v0, $sp, 0x78
/* 00A4 */ swc1   $f2, 0x64($sp)
/* 00A8 */ swc1   $f2, 0x6C($sp)
/* 00AC */ b      .LF4
/* 00B0 */ swc1   $f14, 0x68($sp)
.LB4:
/* 00B4 */ lw     $at, GOT_ro($gp)
/* 00B8 */ addiu  $t5, $zero, 0x15
/* 00BC */ addiu  $t6, $zero, 0x2
/* 00C0 */ lwc1   $f2, %lo(ro_4)($at)
/* 00C4 */ lui    $at, 0x4040
/* 00C8 */ mtc1   $at, $f4
/* 00CC */ lui    $at, 0x3F80
/* 00D0 */ mtc1   $at, $f14
/* 00D4 */ sb     $zero, 0x76($sp)
/* 00D8 */ sh     $t5, 0x74($sp)
/* 00DC */ sw     $t0, 0x70($sp)
/* 00E0 */ sw     $t6, 0x60($sp)
/* 00E4 */ addiu  $v0, $sp, 0x78
/* 00E8 */ swc1   $f2, 0x64($sp)
/* 00EC */ swc1   $f2, 0x6C($sp)
/* 00F0 */ swc1   $f4, 0x68($sp)
.LF4:
/* 00F4 */ lw     $t7, 0x3AC($sp)
/* 00F8 */ addiu  $v1, $zero, 0x1
/* 00FC */ addiu  $a0, $zero, 0x15
/* 0100 */ bnez   $t7, .L138
/* 0104 */ addiu  $a1, $zero, 0x2
/* 0108 */ lui    $at, 0xC2B4
/* 010C */ mtc1   $at, $f6
/* 0110 */ lui    $t8, 0x40
/* 0114 */ sb     $zero, 0x16($v0)
/* 0118 */ sh     $zero, 0x14($v0)
/* 011C */ sw     $zero, 0x10($v0)
/* 0120 */ sw     $t8, 0x0($v0)
/* 0124 */ swc1   $f0, 0x4($v0)
/* 0128 */ swc1   $f0, 0xC($v0)
/* 012C */ addiu  $v0, $v0, 0x18
/* 0130 */ b      .L164
/* 0134 */ swc1   $f6, -0x10($v0)
.L138:
/* 0138 */ lui    $at, 0xC391
/* 013C */ mtc1   $at, $f8
/* 0140 */ lui    $t9, 0x40
/* 0144 */ sb     $zero, 0x16($v0)
/* 0148 */ sh     $zero, 0x14($v0)
/* 014C */ sw     $zero, 0x10($v0)
/* 0150 */ sw     $t9, 0x0($v0)
/* 0154 */ swc1   $f0, 0x4($v0)
/* 0158 */ swc1   $f0, 0xC($v0)
/* 015C */ addiu  $v0, $v0, 0x18
/* 0160 */ swc1   $f8, -0x10($v0)
.L164:
/* 0164 */ lui    $at, 0x428C
/* 0168 */ mtc1   $at, $f2
/* 016C */ lui    $at, 0x3FC0
/* 0170 */ mtc1   $at, $f12
/* 0174 */ lw     $t2, GOT_data($gp)
/* 0178 */ lui    $at, 0x437F
/* 017C */ mtc1   $at, $f10
/* 0180 */ addiu  $t1, $zero, 0xE
/* 0184 */ addiu  $t3, $zero, 0x4
/* 0188 */ addiu  $t2, $t2, %lo(data_1FC)
/* 018C */ sb     $v1, 0x16($v0)
/* 0190 */ sh     $a0, 0x14($v0)
/* 0194 */ sw     $t0, 0x10($v0)
/* 0198 */ sw     $a1, 0x0($v0)
/* 019C */ sb     $v1, 0x2E($v0)
/* 01A0 */ sh     $t1, 0x2C($v0)
/* 01A4 */ sw     $t2, 0x28($v0)
/* 01A8 */ sw     $t3, 0x18($v0)
/* 01AC */ swc1   $f0, 0x20($v0)
/* 01B0 */ swc1   $f0, 0x24($v0)
/* 01B4 */ swc1   $f2, 0x4($v0)
/* 01B8 */ swc1   $f2, 0xC($v0)
/* 01BC */ swc1   $f12, 0x8($v0)
/* 01C0 */ swc1   $f10, 0x1C($v0)
/* 01C4 */ lw     $t4, 0x3AC($sp)
/* 01C8 */ addiu  $v0, $v0, 0x30
/* 01CC */ addiu  $a2, $zero, 0x4000
/* 01D0 */ bnez   $t4, .L208
/* 01D4 */ addiu  $a3, $zero, 0x7
/* 01D8 */ lui    $at, 0x4080
/* 01DC */ mtc1   $at, $f16
/* 01E0 */ addiu  $a2, $zero, 0x4000
/* 01E4 */ sb     $v1, 0x16($v0)
/* 01E8 */ sh     $a0, 0x14($v0)
/* 01EC */ sw     $t0, 0x10($v0)
/* 01F0 */ sw     $a2, 0x0($v0)
/* 01F4 */ swc1   $f0, 0x4($v0)
/* 01F8 */ swc1   $f0, 0xC($v0)
/* 01FC */ addiu  $v0, $v0, 0x18
/* 0200 */ b      .L230
/* 0204 */ swc1   $f16, -0x10($v0)
.L208:
/* 0208 */ lui    $at, 0xC080
/* 020C */ mtc1   $at, $f18
/* 0210 */ sb     $v1, 0x16($v0)
/* 0214 */ sh     $a0, 0x14($v0)
/* 0218 */ sw     $t0, 0x10($v0)
/* 021C */ sw     $a2, 0x0($v0)
/* 0220 */ swc1   $f0, 0x4($v0)
/* 0224 */ swc1   $f0, 0xC($v0)
/* 0228 */ addiu  $v0, $v0, 0x18
/* 022C */ swc1   $f18, -0x10($v0)
.L230:
/* 0230 */ lui    $at, 0x4188
/* 0234 */ mtc1   $at, $f2
/* 0238 */ lw     $t5, GOT_data($gp)
/* 023C */ lw     $t6, GOT_data($gp)
/* 0240 */ addiu  $v1, $zero, 0x2
/* 0244 */ addiu  $t5, $t5, %lo(data_168)
/* 0248 */ addiu  $t6, $t6, %lo(data_178)
/* 024C */ sb     $v1, 0x16($v0)
/* 0250 */ sh     $a3, 0x14($v0)
/* 0254 */ sw     $t5, 0x10($v0)
/* 0258 */ sw     $a1, 0x0($v0)
/* 025C */ swc1   $f14, 0x8($v0)
/* 0260 */ sb     $v1, 0x2E($v0)
/* 0264 */ sh     $a3, 0x2C($v0)
/* 0268 */ sw     $t6, 0x28($v0)
/* 026C */ sw     $a1, 0x18($v0)
/* 0270 */ swc1   $f12, 0x1C($v0)
/* 0274 */ swc1   $f14, 0x20($v0)
/* 0278 */ swc1   $f12, 0x24($v0)
/* 027C */ swc1   $f2, 0x4($v0)
/* 0280 */ swc1   $f2, 0xC($v0)
/* 0284 */ lw     $t7, 0x3AC($sp)
/* 0288 */ addiu  $v0, $v0, 0x30
/* 028C */ addiu  $t4, $zero, 0x2
/* 0290 */ bnez   $t7, .L2C4
/* 0294 */ addiu  $t5, $zero, 0x7
/* 0298 */ lui    $at, 0x4080
/* 029C */ mtc1   $at, $f4
/* 02A0 */ sb     $v1, 0x16($v0)
/* 02A4 */ sh     $a0, 0x14($v0)
/* 02A8 */ sw     $t0, 0x10($v0)
/* 02AC */ sw     $a2, 0x0($v0)
/* 02B0 */ swc1   $f0, 0x4($v0)
/* 02B4 */ swc1   $f0, 0xC($v0)
/* 02B8 */ addiu  $v0, $v0, 0x18
/* 02BC */ b      .L2EC
/* 02C0 */ swc1   $f4, -0x10($v0)
.L2C4:
/* 02C4 */ lui    $at, 0xC080
/* 02C8 */ mtc1   $at, $f6
/* 02CC */ sb     $v1, 0x16($v0)
/* 02D0 */ sh     $a0, 0x14($v0)
/* 02D4 */ sw     $t0, 0x10($v0)
/* 02D8 */ sw     $a2, 0x0($v0)
/* 02DC */ swc1   $f0, 0x4($v0)
/* 02E0 */ swc1   $f0, 0xC($v0)
/* 02E4 */ addiu  $v0, $v0, 0x18
/* 02E8 */ swc1   $f6, -0x10($v0)
.L2EC:
/* 02EC */ sb     $v1, 0x16($v0)
/* 02F0 */ sh     $t1, 0x14($v0)
/* 02F4 */ sw     $t2, 0x10($v0)
/* 02F8 */ sw     $t3, 0x0($v0)
/* 02FC */ swc1   $f0, 0x4($v0)
/* 0300 */ swc1   $f0, 0x8($v0)
/* 0304 */ swc1   $f0, 0xC($v0)
/* 0308 */ lw     $t8, 0x3A8($sp)
/* 030C */ addiu  $a2, $sp, 0x48
/* 0310 */ addiu  $v0, $v0, 0x18
/* 0314 */ sw     $t8, 0x34C($sp)
/* 0318 */ subu   $t8, $v0, $a2
/* 031C */ addiu  $at, $zero, 0x18
/* 0320 */ div    $zero, $t8, $at
/* 0324 */ addiu  $t6, $zero, 0xE
/* 0328 */ sw     $t4, 0x388($sp)
/* 032C */ sw     $t5, 0x384($sp)
/* 0330 */ sb     $t6, 0x3A1($sp)
/* 0334 */ lw     $t6, GOT_data($gp)
/* 0338 */ lw     $t5, GOT_data($gp)
/* 033C */ lw     $t4, GOT_data($gp)
/* 0340 */ lw     $t8, GOT_data($gp)
/* 0344 */ lw     $t9, 0x3AC($sp)
/* 0348 */ addiu  $a1, $zero, 0x3
/* 034C */ lh     $t6, %lo(data_21C)($t6)
/* 0350 */ lh     $t5, %lo(data_218+2)($t5)
/* 0354 */ lh     $t4, %lo(data_218)($t4)
/* 0358 */ sll    $a0, $a1, 1
/* 035C */ addiu  $t8, $t8, %lo(data_218)
/* 0360 */ addiu  $t7, $zero, 0x1E
/* 0364 */ addu   $v1, $a0, $t8
/* 0368 */ sh     $t9, 0x38C($sp)
/* 036C */ sb     $t7, 0x3A3($sp)
/* 0370 */ mflo   $t9
/* 0374 */ sb     $t9, 0x3A5($sp)
/* 0378 */ addiu  $t7, $sp, 0x348
/* 037C */ sh     $t6, 0x392($sp)
/* 0380 */ sh     $t5, 0x390($sp)
/* 0384 */ sh     $t4, 0x38E($sp)
/* 0388 */ sb     $zero, 0x3A0($sp)
/* 038C */ swc1   $f0, 0x374($sp)
/* 0390 */ swc1   $f0, 0x378($sp)
/* 0394 */ swc1   $f0, 0x37C($sp)
/* 0398 */ swc1   $f0, 0x368($sp)
/* 039C */ swc1   $f0, 0x36C($sp)
/* 03A0 */ swc1   $f0, 0x370($sp)
/* 03A4 */ swc1   $f14, 0x380($sp)
/* 03A8 */ sb     $zero, 0x3A2($sp)
/* 03AC */ addu   $v0, $a0, $t7
/* 03B0 */ lh     $t4, 0x2($v1)
/* 03B4 */ lh     $t5, 0x4($v1)
/* 03B8 */ lh     $t6, 0x6($v1)
/* 03BC */ lh     $t9, 0x0($v1)
/* 03C0 */ sh     $t4, 0x48($v0)
/* 03C4 */ sh     $t5, 0x4A($v0)
/* 03C8 */ sh     $t6, 0x4C($v0)
/* 03CC */ sh     $t9, 0x46($v0)
/* 03D0 */ lw     $v0, 0x3B4($sp)
/* 03D4 */ lui    $at, 0xC01
/* 03D8 */ ori    $at, $at, 0x4C0
/* 03DC */ or     $t7, $v0, $at
/* 03E0 */ andi   $t8, $t7, 0x1
/* 03E4 */ sw     $a2, 0x348($sp)
/* 03E8 */ beqz   $t8, .L464
/* 03EC */ sw     $t7, 0x39C($sp)
/* 03F0 */ lw     $t9, 0x34C($sp)
/* 03F4 */ lwc1   $f8, 0x374($sp)
/* 03F8 */ lw     $t4, 0x3B0($sp)
/* 03FC */ beql   $t9, $zero, .L438
/* 0400 */ lwc1   $f18, 0x374($sp)
/* 0404 */ lwc1   $f10, 0xC($t9)
/* 0408 */ lwc1   $f18, 0x378($sp)
/* 040C */ add.s  $f16, $f8, $f10
/* 0410 */ lwc1   $f8, 0x37C($sp)
/* 0414 */ swc1   $f16, 0x374($sp)
/* 0418 */ lwc1   $f4, 0x10($t9)
/* 041C */ add.s  $f6, $f18, $f4
/* 0420 */ swc1   $f6, 0x378($sp)
/* 0424 */ lwc1   $f10, 0x14($t9)
/* 0428 */ add.s  $f16, $f8, $f10
/* 042C */ b      .L464
/* 0430 */ swc1   $f16, 0x37C($sp)
/* 0434 */ lwc1   $f18, 0x374($sp)
.L438:
/* 0438 */ lwc1   $f4, 0xC($t4)
/* 043C */ lwc1   $f8, 0x378($sp)
/* 0440 */ add.s  $f6, $f18, $f4
/* 0444 */ lwc1   $f18, 0x37C($sp)
/* 0448 */ swc1   $f6, 0x374($sp)
/* 044C */ lwc1   $f10, 0x10($t4)
/* 0450 */ add.s  $f16, $f8, $f10
/* 0454 */ swc1   $f16, 0x378($sp)
/* 0458 */ lwc1   $f4, 0x14($t4)
/* 045C */ add.s  $f6, $f18, $f4
/* 0460 */ swc1   $f6, 0x37C($sp)
.L464:
/* 0464 */ lw     $t5, 0x3AC($sp)
/* 0468 */ addiu  $t6, $zero, 0x18
/* 046C */ addiu  $t8, $zero, 0xD9
/* 0470 */ bnez   $t5, .L4D4
/* 0474 */ nop
/* 0478 */ lw     $t9, GOT_gDLL_modgfx($gp)
/* 047C */ lw     $t7, GOT_data($gp)
/* 0480 */ addiu  $t6, $zero, 0x18
/* 0484 */ lw     $t9, 0x0($t9)
/* 0488 */ addiu  $t8, $zero, 0x2E
/* 048C */ addiu  $t7, $t7, %lo(data_D8)
/* 0490 */ sw     $t7, 0x14($sp)
/* 0494 */ sw     $t8, 0x18($sp)
/* 0498 */ sw     $t6, 0x10($sp)
/* 049C */ sw     $zero, 0x1C($sp)
/* 04A0 */ lw     $t4, 0x0($t9)
/* 04A4 */ lw     $a3, GOT_data($gp)
/* 04A8 */ addiu  $a0, $sp, 0x348
/* 04AC */ lw     $t9, 0x8($t4)  # gDLL_modgfx[1]
/* 04B0 */ or     $a1, $zero, $zero
/* 04B4 */ addiu  $a2, $zero, 0x15
/* 04B8 */ jalr   $t9
/* 04BC */ addiu  $a3, $a3, %lo(data_4)
/* 04C0 */ sll    $v1, $v0, 16
/* 04C4 */ sra    $t5, $v1, 16
/* 04C8 */ or     $v1, $t5, $zero
/* 04CC */ b      .L524
/* 04D0 */ lw     $gp, 0x28($sp)
.L4D4:
/* 04D4 */ lw     $t4, GOT_gDLL_modgfx($gp)
/* 04D8 */ lw     $t7, GOT_data($gp)
/* 04DC */ sw     $t6, 0x10($sp)
/* 04E0 */ lw     $t4, 0x0($t4)
/* 04E4 */ addiu  $t7, $t7, %lo(data_D8)
/* 04E8 */ sw     $t7, 0x14($sp)
/* 04EC */ sw     $t8, 0x18($sp)
/* 04F0 */ sw     $zero, 0x1C($sp)
/* 04F4 */ lw     $t9, 0x0($t4)
/* 04F8 */ lw     $a3, GOT_data($gp)
/* 04FC */ addiu  $a0, $sp, 0x348
/* 0500 */ lw     $t9, 0x8($t9)  # gDLL_modgfx[1]
/* 0504 */ or     $a1, $zero, $zero
/* 0508 */ addiu  $a2, $zero, 0x15
/* 050C */ jalr   $t9
/* 0510 */ addiu  $a3, $a3, %lo(data_4)
/* 0514 */ sll    $v1, $v0, 16
/* 0518 */ sra    $t5, $v1, 16
/* 051C */ or     $v1, $t5, $zero
/* 0520 */ lw     $gp, 0x28($sp)
.L524:
/* 0524 */ or     $v0, $v1, $zero
/* 0528 */ lw     $ra, 0x2C($sp)
/* 052C */ addiu  $sp, $sp, 0x3A8
/* 0530 */ jr     $ra
/* 0534 */ nop
/* 0538 */ nop
/* 053C */ nop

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
    .word 0x157C03E8
    .word 0x0000003B
    .word 0x0362157C
    .word 0x01F4000B
    .word 0x003B0362
    .word 0x157CFE0C
    .word 0x0016003B
    .word 0x0000157C
    .word 0xFC180020
    .word 0x003BFC9E
    .word 0x157CFE0C
    .word 0x0016003B
    .word 0xFC9E157C
    .word 0x01F4000B
    .word 0x003B0000
    .word 0x157C03E8
    .word 0x0000003B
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
data_168:
    .word 0x00000001
    .word 0x00020003
    .word 0x00040005
    .word 0x00060000
data_178:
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
    .word 0x00070008
    .word 0x0009000A
    .word 0x000B000C
    .word 0x000D000E
    .word 0x000F0010
    .word 0x00110012
    .word 0x00130014
data_1FC:
    .word 0x00000001
    .word 0x00020003
    .word 0x00040005
    .word 0x00060007
    .word 0x00080009
    .word 0x000A000B
    .word 0x000C000D
data_218:
    .word 0x0000000A
data_21C:
    .word 0x00B40028
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
