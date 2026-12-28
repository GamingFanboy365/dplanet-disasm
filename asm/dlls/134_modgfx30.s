# DLL 134 (id 0x101E): modgfx30 (effect script for modgfx (DLL 14))
# text 0x2C0, rodata 0x10, data 0x10, bss 0x0
.include "dll.inc"

dll_header 1, 1, 1
dll_ctor   modgfx30_ctor
dll_dtor   modgfx30_dtor
dll_export modgfx30_start  # 0
dll_header_end

dll_got
got_import gDLL_modgfx, 0x10
dll_gp_relocs
    .word modgfx30_start
dll_data_relocs
dll_got_end

dll_text

glabel modgfx30_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel modgfx30_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# no mesh: light (sky records 83, 84) that rises, stays until modgfxFinish and sinks again
# export 0
glabel modgfx30_start
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ lw     $at, GOT_ro($gp)
/* 0028 */ addiu  $sp, $sp, -0x3A8
/* 002C */ mtc1   $zero, $f0
/* 0030 */ lwc1   $f2, %lo(ro_0)($at)
/* 0034 */ lui    $at, 0x42A6
/* 0038 */ mtc1   $at, $f12
/* 003C */ lui    $at, 0x42A8
/* 0040 */ mtc1   $at, $f14
/* 0044 */ lui    $at, 0x4348
/* 0048 */ mtc1   $at, $f16
/* 004C */ sw     $ra, 0x2C($sp)
/* 0050 */ sw     $gp, 0x28($sp)
/* 0054 */ addiu  $t0, $sp, 0x48
/* 0058 */ lui    $v0, 0x8
/* 005C */ lui    $v1, 0x2000
/* 0060 */ lui    $at, 0x3F80
/* 0064 */ mtc1   $at, $f4
/* 0068 */ subu   $t4, $t0, $t0
/* 006C */ addiu  $t5, $t4, 0x90
/* 0070 */ addiu  $at, $zero, 0x18
/* 0074 */ div    $zero, $t5, $at
/* 0078 */ addiu  $t2, $zero, 0x4
/* 007C */ addiu  $t7, $zero, 0x1
/* 0080 */ addiu  $t8, $zero, 0x3
/* 0084 */ addiu  $t9, $zero, 0x1
/* 0088 */ sb     $t2, 0xBE($sp)
/* 008C */ lw     $t2, GOT_data($gp)
/* 0090 */ sb     $t7, 0x8E($sp)
/* 0094 */ sb     $t8, 0xA6($sp)
/* 0098 */ sh     $t9, 0xA4($sp)
/* 009C */ lw     $t9, GOT_data($gp)
/* 00A0 */ lw     $t8, GOT_data($gp)
/* 00A4 */ lw     $t7, GOT_data($gp)
/* 00A8 */ sh     $a1, 0x38C($sp)
/* 00AC */ sw     $a0, 0x34C($sp)
/* 00B0 */ addiu  $a1, $zero, 0x3
/* 00B4 */ addiu  $t6, $zero, 0x8C
/* 00B8 */ sw     $v1, 0x48($sp)
/* 00BC */ sw     $v1, 0xC0($sp)
/* 00C0 */ sll    $a0, $a1, 1
/* 00C4 */ addiu  $t2, $t2, %lo(data_0)
/* 00C8 */ lh     $t9, %lo(data_4)($t9)
/* 00CC */ lh     $t8, %lo(data_0+2)($t8)
/* 00D0 */ lh     $t7, %lo(data_0)($t7)
/* 00D4 */ sh     $t6, 0x5C($sp)
/* 00D8 */ addiu  $t1, $zero, 0x2000
/* 00DC */ addu   $v1, $a0, $t2
/* 00E0 */ sw     $t1, 0x90($sp)
/* 00E4 */ addiu  $t3, $zero, 0x5
/* 00E8 */ mflo   $t6
/* 00EC */ sw     $v0, 0x60($sp)
/* 00F0 */ sw     $v0, 0x78($sp)
/* 00F4 */ sw     $v0, 0xA8($sp)
/* 00F8 */ sb     $t3, 0xD6($sp)
/* 00FC */ sb     $t6, 0x3A5($sp)
/* 0100 */ addiu  $t1, $sp, 0x348
/* 0104 */ sb     $zero, 0x5E($sp)
/* 0108 */ sw     $zero, 0x58($sp)
/* 010C */ swc1   $f2, 0x4C($sp)
/* 0110 */ swc1   $f12, 0x50($sp)
/* 0114 */ swc1   $f14, 0x54($sp)
/* 0118 */ sb     $zero, 0x76($sp)
/* 011C */ sh     $zero, 0x74($sp)
/* 0120 */ sw     $zero, 0x70($sp)
/* 0124 */ swc1   $f0, 0x64($sp)
/* 0128 */ swc1   $f16, 0x68($sp)
/* 012C */ swc1   $f0, 0x6C($sp)
/* 0130 */ sh     $zero, 0x8C($sp)
/* 0134 */ sw     $zero, 0x88($sp)
/* 0138 */ swc1   $f0, 0x7C($sp)
/* 013C */ swc1   $f0, 0x80($sp)
/* 0140 */ swc1   $f0, 0x84($sp)
/* 0144 */ sw     $zero, 0xA0($sp)
/* 0148 */ swc1   $f0, 0x94($sp)
/* 014C */ swc1   $f0, 0x98($sp)
/* 0150 */ swc1   $f0, 0x9C($sp)
/* 0154 */ sh     $zero, 0xBC($sp)
/* 0158 */ sw     $zero, 0xB8($sp)
/* 015C */ swc1   $f0, 0xAC($sp)
/* 0160 */ swc1   $f16, 0xB0($sp)
/* 0164 */ swc1   $f0, 0xB4($sp)
/* 0168 */ sh     $zero, 0xD4($sp)
/* 016C */ sw     $zero, 0xD0($sp)
/* 0170 */ swc1   $f2, 0xC4($sp)
/* 0174 */ swc1   $f12, 0xC8($sp)
/* 0178 */ swc1   $f14, 0xCC($sp)
/* 017C */ sb     $zero, 0x3A0($sp)
/* 0180 */ swc1   $f0, 0x374($sp)
/* 0184 */ swc1   $f0, 0x378($sp)
/* 0188 */ swc1   $f0, 0x37C($sp)
/* 018C */ swc1   $f0, 0x368($sp)
/* 0190 */ swc1   $f0, 0x36C($sp)
/* 0194 */ swc1   $f0, 0x370($sp)
/* 0198 */ sw     $zero, 0x388($sp)
/* 019C */ sw     $zero, 0x384($sp)
/* 01A0 */ sb     $zero, 0x3A1($sp)
/* 01A4 */ sb     $zero, 0x3A2($sp)
/* 01A8 */ sb     $zero, 0x3A3($sp)
/* 01AC */ addu   $v0, $a0, $t1
/* 01B0 */ swc1   $f4, 0x380($sp)
/* 01B4 */ sh     $t9, 0x392($sp)
/* 01B8 */ sh     $t8, 0x390($sp)
/* 01BC */ sh     $t7, 0x38E($sp)
/* 01C0 */ lh     $t6, 0x6($v1)
/* 01C4 */ lh     $t3, 0x0($v1)
/* 01C8 */ lh     $t4, 0x2($v1)
/* 01CC */ lh     $t5, 0x4($v1)
/* 01D0 */ lui    $at, 0x1
/* 01D4 */ ori    $at, $at, 0xC00
/* 01D8 */ sh     $t6, 0x4C($v0)
/* 01DC */ sh     $t3, 0x46($v0)
/* 01E0 */ sh     $t4, 0x48($v0)
/* 01E4 */ sh     $t5, 0x4A($v0)
/* 01E8 */ or     $v0, $a3, $at
/* 01EC */ andi   $t7, $v0, 0x1
/* 01F0 */ sw     $t0, 0x348($sp)
/* 01F4 */ beqz   $t7, .L26C
/* 01F8 */ sw     $v0, 0x39C($sp)
/* 01FC */ lw     $t8, 0x34C($sp)
/* 0200 */ lwc1   $f6, 0x374($sp)
/* 0204 */ lwc1   $f4, 0x374($sp)
/* 0208 */ beql   $t8, $zero, .L244
/* 020C */ lwc1   $f6, 0xC($a2)
/* 0210 */ lwc1   $f8, 0x18($t8)
/* 0214 */ lwc1   $f18, 0x378($sp)
/* 0218 */ add.s  $f10, $f6, $f8
/* 021C */ lwc1   $f8, 0x37C($sp)
/* 0220 */ swc1   $f10, 0x374($sp)
/* 0224 */ lwc1   $f4, 0x1C($t8)
/* 0228 */ add.s  $f6, $f18, $f4
/* 022C */ swc1   $f6, 0x378($sp)
/* 0230 */ lwc1   $f10, 0x20($t8)
/* 0234 */ add.s  $f18, $f8, $f10
/* 0238 */ b      .L26C
/* 023C */ swc1   $f18, 0x37C($sp)
/* 0240 */ lwc1   $f6, 0xC($a2)
.L244:
/* 0244 */ lwc1   $f10, 0x378($sp)
/* 0248 */ add.s  $f8, $f4, $f6
/* 024C */ lwc1   $f6, 0x37C($sp)
/* 0250 */ swc1   $f8, 0x374($sp)
/* 0254 */ lwc1   $f18, 0x10($a2)
/* 0258 */ add.s  $f4, $f10, $f18
/* 025C */ swc1   $f4, 0x378($sp)
/* 0260 */ lwc1   $f8, 0x14($a2)
/* 0264 */ add.s  $f10, $f6, $f8
/* 0268 */ swc1   $f10, 0x37C($sp)
.L26C:
/* 026C */ lw     $t9, GOT_gDLL_modgfx($gp)
/* 0270 */ sw     $zero, 0x10($sp)
/* 0274 */ sw     $zero, 0x14($sp)
/* 0278 */ lw     $t9, 0x0($t9)
/* 027C */ sw     $zero, 0x18($sp)
/* 0280 */ sw     $zero, 0x1C($sp)
/* 0284 */ lw     $t1, 0x0($t9)
/* 0288 */ addiu  $a0, $sp, 0x348
/* 028C */ or     $a1, $zero, $zero
/* 0290 */ lw     $t9, 0x8($t1)  # gDLL_modgfx[1]
/* 0294 */ or     $a2, $zero, $zero
/* 0298 */ or     $a3, $zero, $zero
/* 029C */ jalr   $t9
/* 02A0 */ nop
/* 02A4 */ lw     $gp, 0x28($sp)
/* 02A8 */ lw     $ra, 0x2C($sp)
/* 02AC */ addiu  $sp, $sp, 0x3A8
/* 02B0 */ jr     $ra
/* 02B4 */ nop
/* 02B8 */ nop
/* 02BC */ nop

dll_rodata
ro_0:
    .word 0x4479C000  # 999f
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000

dll_data
data_0:
    .word 0x0000009B
data_4:
    .word 0x00C80001
    .word 0x009B0000
    .word 0x00000000
