# DLL 154 (id 0x1032): modgfx50 (effect script for modgfx (DLL 14))
# text 0x230, rodata 0x0, data 0xC0, bss 0x0
.include "dll.inc"

dll_header 1, 1, 1
dll_ctor   modgfx50_ctor
dll_dtor   modgfx50_dtor
dll_export modgfx50_start  # 0
dll_header_end

dll_got
got_import gDLL_modgfx, 0x10
dll_gp_relocs
    .word modgfx50_start
dll_data_relocs
dll_got_end

dll_text

glabel modgfx50_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel modgfx50_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# box of green cloud texture, 5 units, for 10 ticks
# export 0
glabel modgfx50_start
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x3A8
/* 0028 */ lui    $at, 0x3F00
/* 002C */ mtc1   $at, $f2
/* 0030 */ mtc1   $zero, $f0
/* 0034 */ sw     $ra, 0x2C($sp)
/* 0038 */ sw     $gp, 0x28($sp)
/* 003C */ addiu  $t0, $sp, 0x48
/* 0040 */ lui    $at, 0x3F80
/* 0044 */ mtc1   $at, $f4
/* 0048 */ subu   $t3, $t0, $t0
/* 004C */ addiu  $t4, $t3, 0x18
/* 0050 */ addiu  $at, $zero, 0x18
/* 0054 */ div    $zero, $t4, $at
/* 0058 */ lw     $t7, GOT_data($gp)
/* 005C */ addiu  $t1, $zero, 0x8
/* 0060 */ addiu  $t6, $zero, 0x8
/* 0064 */ addiu  $t8, $zero, 0x2
/* 0068 */ sb     $t1, 0x3A1($sp)
/* 006C */ addiu  $t7, $t7, %lo(data_98)
/* 0070 */ lw     $t1, GOT_data($gp)
/* 0074 */ sh     $t6, 0x5C($sp)
/* 0078 */ sw     $t7, 0x58($sp)
/* 007C */ sw     $t8, 0x48($sp)
/* 0080 */ lw     $t8, GOT_data($gp)
/* 0084 */ lw     $t7, GOT_data($gp)
/* 0088 */ lw     $t6, GOT_data($gp)
/* 008C */ sh     $a1, 0x38C($sp)
/* 0090 */ sw     $a0, 0x34C($sp)
/* 0094 */ addiu  $a1, $zero, 0x3
/* 0098 */ sll    $a0, $a1, 1
/* 009C */ addiu  $t1, $t1, %lo(data_A8)
/* 00A0 */ lh     $t8, %lo(data_AC)($t8)
/* 00A4 */ lh     $t7, %lo(data_A8+2)($t7)
/* 00A8 */ lh     $t6, %lo(data_A8)($t6)
/* 00AC */ addiu  $t9, $zero, 0x1
/* 00B0 */ lui    $v0, 0x200
/* 00B4 */ addu   $v1, $a0, $t1
/* 00B8 */ sw     $t9, 0x388($sp)
/* 00BC */ addiu  $t2, $zero, 0x10
/* 00C0 */ ori    $v0, $v0, 0x492
/* 00C4 */ mflo   $t5
/* 00C8 */ sb     $t2, 0x3A3($sp)
/* 00CC */ sb     $t5, 0x3A5($sp)
/* 00D0 */ sw     $v0, 0x39C($sp)
/* 00D4 */ addiu  $t9, $sp, 0x348
/* 00D8 */ sb     $zero, 0x5E($sp)
/* 00DC */ swc1   $f2, 0x4C($sp)
/* 00E0 */ swc1   $f2, 0x50($sp)
/* 00E4 */ swc1   $f2, 0x54($sp)
/* 00E8 */ sb     $zero, 0x3A0($sp)
/* 00EC */ swc1   $f0, 0x374($sp)
/* 00F0 */ swc1   $f0, 0x378($sp)
/* 00F4 */ swc1   $f0, 0x37C($sp)
/* 00F8 */ swc1   $f0, 0x368($sp)
/* 00FC */ swc1   $f0, 0x36C($sp)
/* 0100 */ swc1   $f0, 0x370($sp)
/* 0104 */ sw     $zero, 0x384($sp)
/* 0108 */ sb     $zero, 0x3A2($sp)
/* 010C */ addu   $v0, $a0, $t9
/* 0110 */ swc1   $f4, 0x380($sp)
/* 0114 */ sh     $t8, 0x392($sp)
/* 0118 */ sh     $t7, 0x390($sp)
/* 011C */ sh     $t6, 0x38E($sp)
/* 0120 */ lh     $t5, 0x6($v1)
/* 0124 */ lh     $t2, 0x0($v1)
/* 0128 */ lh     $t3, 0x2($v1)
/* 012C */ lh     $t4, 0x4($v1)
/* 0130 */ sh     $t5, 0x4C($v0)
/* 0134 */ sh     $t2, 0x46($v0)
/* 0138 */ sh     $t3, 0x48($v0)
/* 013C */ sh     $t4, 0x4A($v0)
/* 0140 */ lw     $v0, 0x39C($sp)
/* 0144 */ sw     $t0, 0x348($sp)
/* 0148 */ addiu  $t8, $zero, 0xC
/* 014C */ or     $v0, $v0, $a3
/* 0150 */ andi   $t6, $v0, 0x1
/* 0154 */ beqz   $t6, .L1CC
/* 0158 */ sw     $v0, 0x39C($sp)
/* 015C */ lw     $t7, 0x34C($sp)
/* 0160 */ lwc1   $f6, 0x374($sp)
/* 0164 */ lwc1   $f16, 0x374($sp)
/* 0168 */ beql   $t7, $zero, .L1A4
/* 016C */ lwc1   $f18, 0xC($a2)
/* 0170 */ lwc1   $f8, 0x18($t7)
/* 0174 */ lwc1   $f16, 0x378($sp)
/* 0178 */ add.s  $f10, $f6, $f8
/* 017C */ lwc1   $f6, 0x37C($sp)
/* 0180 */ swc1   $f10, 0x374($sp)
/* 0184 */ lwc1   $f18, 0x1C($t7)
/* 0188 */ add.s  $f4, $f16, $f18
/* 018C */ swc1   $f4, 0x378($sp)
/* 0190 */ lwc1   $f8, 0x20($t7)
/* 0194 */ add.s  $f10, $f6, $f8
/* 0198 */ b      .L1CC
/* 019C */ swc1   $f10, 0x37C($sp)
/* 01A0 */ lwc1   $f18, 0xC($a2)
.L1A4:
/* 01A4 */ lwc1   $f6, 0x378($sp)
/* 01A8 */ add.s  $f4, $f16, $f18
/* 01AC */ lwc1   $f16, 0x37C($sp)
/* 01B0 */ swc1   $f4, 0x374($sp)
/* 01B4 */ lwc1   $f8, 0x10($a2)
/* 01B8 */ add.s  $f10, $f6, $f8
/* 01BC */ swc1   $f10, 0x378($sp)
/* 01C0 */ lwc1   $f18, 0x14($a2)
/* 01C4 */ add.s  $f4, $f16, $f18
/* 01C8 */ swc1   $f4, 0x37C($sp)
.L1CC:
/* 01CC */ lw     $t2, GOT_gDLL_modgfx($gp)
/* 01D0 */ lw     $t9, GOT_data($gp)
/* 01D4 */ addiu  $t1, $zero, 0x1FD
/* 01D8 */ lw     $t2, 0x0($t2)
/* 01DC */ addiu  $t9, $t9, %lo(data_50)
/* 01E0 */ sw     $t9, 0x14($sp)
/* 01E4 */ sw     $t1, 0x18($sp)
/* 01E8 */ sw     $t8, 0x10($sp)
/* 01EC */ sw     $zero, 0x1C($sp)
/* 01F0 */ lw     $t3, 0x0($t2)
/* 01F4 */ lw     $a3, GOT_data($gp)
/* 01F8 */ addiu  $a0, $sp, 0x348
/* 01FC */ lw     $t9, 0x8($t3)  # gDLL_modgfx[1]
/* 0200 */ or     $a1, $zero, $zero
/* 0204 */ addiu  $a2, $zero, 0x8
/* 0208 */ jalr   $t9
/* 020C */ addiu  $a3, $a3, %lo(data_0)
/* 0210 */ lw     $gp, 0x28($sp)
/* 0214 */ lw     $ra, 0x2C($sp)
/* 0218 */ addiu  $sp, $sp, 0x3A8
/* 021C */ jr     $ra
/* 0220 */ nop
/* 0224 */ nop
/* 0228 */ nop
/* 022C */ nop

dll_data
data_0:
    .word 0xFE0CFE0C
    .word 0xFE0C0000
    .word 0x000001F4
    .word 0xFE0CFE0C
    .word 0x00200020
    .word 0x01F4FE0C
    .word 0x01F40000
    .word 0x0000FE0C
    .word 0xFE0C01F4
    .word 0x00200020
    .word 0xFE0C01F4
    .word 0xFE0C0000
    .word 0x000001F4
    .word 0x01F4FE0C
    .word 0x00200020
    .word 0x01F401F4
    .word 0x01F40000
    .word 0x0000FE0C
    .word 0x01F401F4
    .word 0x00200020
data_50:
    .word 0x00000004
    .word 0x00050000
    .word 0x00050001
    .word 0x00010005
    .word 0x00060001
    .word 0x00060002
    .word 0x00020006
    .word 0x00070002
    .word 0x00070003
    .word 0x00030007
    .word 0x00040003
    .word 0x00040000
    .word 0x00000001
    .word 0x00020000
    .word 0x00020003
    .word 0x00040007
    .word 0x00060004
    .word 0x00060005
data_98:
    .word 0x00000001
    .word 0x00020003
    .word 0x00040005
    .word 0x00060007
data_A8:
    .word 0x0000000A
data_AC:
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
