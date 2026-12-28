# DLL 165 (id 0x103D): modgfx61 (effect script for modgfx (DLL 14))
# text 0x2A0, rodata 0x10, data 0xB0, bss 0x0
.include "dll.inc"

dll_header 1, 1, 1
dll_ctor   modgfx61_ctor
dll_dtor   modgfx61_dtor
dll_export modgfx61_start  # 0
dll_header_end

dll_got
got_import gDLL_modgfx, 0x10
dll_gp_relocs
    .word modgfx61_start
dll_data_relocs
dll_got_end

dll_text

glabel modgfx61_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel modgfx61_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# square of flames that sinks 80 units while it spreads, 800 ticks (tent burning down)
# export 0
glabel modgfx61_start
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ lui    $at, 0x437F
/* 0028 */ mtc1   $at, $f2
/* 002C */ addiu  $sp, $sp, -0x3A0
/* 0030 */ lui    $at, 0x42C8
/* 0034 */ mtc1   $at, $f12
/* 0038 */ lw     $at, GOT_ro($gp)
/* 003C */ lw     $v0, GOT_data($gp)
/* 0040 */ sw     $a2, 0x3A8($sp)
/* 0044 */ sw     $a3, 0x3AC($sp)
/* 0048 */ mtc1   $zero, $f0
/* 004C */ addiu  $a3, $sp, 0x40
/* 0050 */ lui    $a2, 0x40
/* 0054 */ sw     $ra, 0x2C($sp)
/* 0058 */ sw     $gp, 0x28($sp)
/* 005C */ sw     $s0, 0x24($sp)
/* 0060 */ lwc1   $f14, %lo(ro_0)($at)
/* 0064 */ addiu  $v0, $v0, %lo(data_90)
/* 0068 */ lw     $at, GOT_ro($gp)
/* 006C */ addiu  $t3, $zero, 0x1
/* 0070 */ sb     $t3, 0xB6($sp)
/* 0074 */ lwc1   $f4, %lo(ro_4)($at)
/* 0078 */ lui    $at, 0x42AA
/* 007C */ mtc1   $at, $f6
/* 0080 */ lui    $at, 0x42A0
/* 0084 */ mtc1   $at, $f8
/* 0088 */ lui    $at, 0xC2A0
/* 008C */ mtc1   $at, $f10
/* 0090 */ addiu  $t4, $zero, 0x8
/* 0094 */ lui    $at, 0x4000
/* 0098 */ mtc1   $at, $f16
/* 009C */ sh     $t4, 0xB4($sp)
/* 00A0 */ subu   $t3, $a3, $a3
/* 00A4 */ addiu  $t4, $t3, 0xA8
/* 00A8 */ addiu  $at, $zero, 0x18
/* 00AC */ div    $zero, $t4, $at
/* 00B0 */ lw     $t9, GOT_data($gp)
/* 00B4 */ addiu  $t5, $zero, 0x2
/* 00B8 */ sw     $a0, 0x344($sp)
/* 00BC */ lw     $a0, GOT_data($gp)
/* 00C0 */ addiu  $t6, $zero, 0x8
/* 00C4 */ addiu  $t8, $zero, 0x4
/* 00C8 */ addiu  $t0, $zero, 0x8
/* 00CC */ addiu  $t1, $zero, 0x4
/* 00D0 */ addiu  $t2, $zero, 0x8
/* 00D4 */ sw     $t5, 0xA0($sp)
/* 00D8 */ addiu  $t9, $t9, %lo(data_88)
/* 00DC */ sh     $t6, 0x54($sp)
/* 00E0 */ addiu  $t7, $zero, 0x2
/* 00E4 */ sh     $t8, 0x6C($sp)
/* 00E8 */ sw     $t9, 0x68($sp)
/* 00EC */ sw     $t0, 0x58($sp)
/* 00F0 */ sh     $t1, 0x84($sp)
/* 00F4 */ sw     $t2, 0x70($sp)
/* 00F8 */ mflo   $t5
/* 00FC */ addiu  $t6, $zero, 0x1
/* 0100 */ addiu  $t8, $zero, 0x8
/* 0104 */ addiu  $t9, $zero, 0x4
/* 0108 */ addiu  $t0, $zero, 0x1
/* 010C */ addiu  $t1, $zero, 0x8
/* 0110 */ addiu  $t2, $zero, 0x3C
/* 0114 */ sb     $zero, 0x56($sp)
/* 0118 */ sw     $v0, 0x50($sp)
/* 011C */ sw     $t7, 0x40($sp)
/* 0120 */ swc1   $f14, 0x44($sp)
/* 0124 */ swc1   $f14, 0x4C($sp)
/* 0128 */ sb     $zero, 0x6E($sp)
/* 012C */ swc1   $f2, 0x5C($sp)
/* 0130 */ swc1   $f2, 0x60($sp)
/* 0134 */ swc1   $f0, 0x64($sp)
/* 0138 */ sb     $zero, 0x86($sp)
/* 013C */ sw     $v0, 0x80($sp)
/* 0140 */ swc1   $f2, 0x74($sp)
/* 0144 */ swc1   $f0, 0x7C($sp)
/* 0148 */ sb     $zero, 0x9E($sp)
/* 014C */ sh     $zero, 0x9C($sp)
/* 0150 */ sw     $zero, 0x98($sp)
/* 0154 */ sw     $a2, 0x88($sp)
/* 0158 */ swc1   $f0, 0x8C($sp)
/* 015C */ swc1   $f0, 0x94($sp)
/* 0160 */ sw     $v0, 0xB0($sp)
/* 0164 */ swc1   $f12, 0xA4($sp)
/* 0168 */ swc1   $f12, 0xA8($sp)
/* 016C */ swc1   $f12, 0xAC($sp)
/* 0170 */ sb     $t6, 0xCE($sp)
/* 0174 */ sh     $zero, 0xCC($sp)
/* 0178 */ sw     $zero, 0xC8($sp)
/* 017C */ sw     $a2, 0xB8($sp)
/* 0180 */ swc1   $f0, 0xBC($sp)
/* 0184 */ swc1   $f0, 0xC4($sp)
/* 0188 */ sb     $t7, 0xE6($sp)
/* 018C */ sh     $t8, 0xE4($sp)
/* 0190 */ sw     $v0, 0xE0($sp)
/* 0194 */ sw     $t9, 0xD0($sp)
/* 0198 */ swc1   $f0, 0xD4($sp)
/* 019C */ swc1   $f0, 0xD8($sp)
/* 01A0 */ swc1   $f0, 0xDC($sp)
/* 01A4 */ sb     $zero, 0x398($sp)
/* 01A8 */ sh     $a1, 0x384($sp)
/* 01AC */ swc1   $f0, 0x36C($sp)
/* 01B0 */ swc1   $f0, 0x370($sp)
/* 01B4 */ swc1   $f0, 0x374($sp)
/* 01B8 */ swc1   $f0, 0x360($sp)
/* 01BC */ swc1   $f0, 0x364($sp)
/* 01C0 */ swc1   $f0, 0x368($sp)
/* 01C4 */ sw     $t0, 0x380($sp)
/* 01C8 */ sw     $zero, 0x37C($sp)
/* 01CC */ sb     $t1, 0x399($sp)
/* 01D0 */ sb     $zero, 0x39A($sp)
/* 01D4 */ sb     $t2, 0x39B($sp)
/* 01D8 */ sb     $t5, 0x39D($sp)
/* 01DC */ or     $v1, $zero, $zero
/* 01E0 */ addiu  $s0, $sp, 0x340
/* 01E4 */ swc1   $f4, 0x48($sp)
/* 01E8 */ swc1   $f6, 0x78($sp)
/* 01EC */ swc1   $f8, 0x90($sp)
/* 01F0 */ swc1   $f10, 0xC0($sp)
/* 01F4 */ swc1   $f16, 0x378($sp)
/* 01F8 */ addiu  $a0, $a0, %lo(data_A0)
.L1FC:
/* 01FC */ sll    $v0, $v1, 1
/* 0200 */ addiu  $v1, $v1, 0x1
/* 0204 */ sll    $t9, $v1, 16
/* 0208 */ addu   $t6, $a0, $v0
/* 020C */ lh     $t7, 0x0($t6)
/* 0210 */ sra    $v1, $t9, 16
/* 0214 */ slti   $at, $v1, 0x7
/* 0218 */ addu   $t8, $s0, $v0
/* 021C */ bnez   $at, .L1FC
/* 0220 */ sh     $t7, 0x46($t8)
/* 0224 */ lw     $t5, GOT_gDLL_modgfx($gp)
/* 0228 */ lw     $t3, GOT_data($gp)
/* 022C */ lui    $t1, 0x400
/* 0230 */ lw     $t5, 0x0($t5)
/* 0234 */ ori    $t1, $t1, 0x2400
/* 0238 */ addiu  $t2, $zero, 0x8
/* 023C */ addiu  $t4, $zero, 0x46
/* 0240 */ addiu  $t3, $t3, %lo(data_50)
/* 0244 */ sw     $a3, 0x340($sp)
/* 0248 */ sw     $t1, 0x394($sp)
/* 024C */ sw     $t3, 0x14($sp)
/* 0250 */ sw     $t4, 0x18($sp)
/* 0254 */ sw     $t2, 0x10($sp)
/* 0258 */ sw     $zero, 0x1C($sp)
/* 025C */ lw     $t6, 0x0($t5)
/* 0260 */ lw     $a3, GOT_data($gp)
/* 0264 */ or     $a0, $s0, $zero
/* 0268 */ lw     $t9, 0x8($t6)  # gDLL_modgfx[1]
/* 026C */ or     $a1, $zero, $zero
/* 0270 */ addiu  $a2, $zero, 0x8
/* 0274 */ jalr   $t9
/* 0278 */ addiu  $a3, $a3, %lo(data_0)
/* 027C */ lw     $gp, 0x28($sp)
/* 0280 */ lw     $ra, 0x2C($sp)
/* 0284 */ lw     $s0, 0x24($sp)
/* 0288 */ addiu  $sp, $sp, 0x3A0
/* 028C */ jr     $ra
/* 0290 */ nop
/* 0294 */ nop
/* 0298 */ nop
/* 029C */ nop

dll_rodata
ro_0:
    .word 0x3C656042  # 0.014f
ro_4:
    .word 0x3CF5C28F  # 0.03f
    .word 0x00000000
    .word 0x00000000

dll_data
data_0:
    .word 0xFCE001F4
    .word 0xFCE00008
    .word 0x001F0320
    .word 0x01F4FCE0
    .word 0x0078001F
    .word 0x032001F4
    .word 0x03200008
    .word 0x001FFCE0
    .word 0x01F40320
    .word 0x0078001F
    .word 0xFC180000
    .word 0xFC180008
    .word 0x000003E8
    .word 0x0000FC18
    .word 0x00780000
    .word 0x03E80000
    .word 0x03E80008
    .word 0x0000FC18
    .word 0x000003E8
    .word 0x00780000
data_50:
    .word 0x00000001
    .word 0x00050000
    .word 0x00050004
    .word 0x00010002
    .word 0x00060001
    .word 0x00060005
    .word 0x00020003
    .word 0x00070002
    .word 0x00070006
    .word 0x00030000
    .word 0x00040003
    .word 0x00040007
    .word 0x00000001
    .word 0x00020003
data_88:
    .word 0x00040005
    .word 0x00060007
data_90:
    .word 0x00000001
    .word 0x00020003
    .word 0x00040005
    .word 0x00060007
data_A0:
    .word 0x00000316
    .word 0x000A0000
    .word 0x00000000
    .word 0x00000000
