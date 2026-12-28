# DLL 208 (id 0x2016): projgfx22 (effect script for projgfx (DLL 15))
# text 0x3A0, rodata 0x20, data 0x0, bss 0x0
.include "dll.inc"

dll_header 1, 1, 0
dll_ctor   projgfx22_ctor
dll_dtor   projgfx22_dtor
dll_export projgfx22_createForwardBeam  # 0
dll_header_end

dll_got
got_import mathRnd, 0x10
got_import gDLL_projgfx, 0x14
dll_gp_relocs
    .word projgfx22_createForwardBeam
dll_data_relocs
dll_got_end

dll_text

glabel projgfx22_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel projgfx22_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# ribbon 140 units along z at height 25 with random bends
# export 0
glabel projgfx22_createForwardBeam
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x1B0
/* 0028 */ sdc1   $f20, 0x18($sp)
/* 002C */ lui    $at, 0x41C8
/* 0030 */ mtc1   $at, $f16
/* 0034 */ mtc1   $zero, $f20
/* 0038 */ sw     $ra, 0x2C($sp)
/* 003C */ sw     $gp, 0x28($sp)
/* 0040 */ sdc1   $f22, 0x20($sp)
/* 0044 */ sw     $a0, 0x1B0($sp)
/* 0048 */ sw     $a1, 0x1B4($sp)
/* 004C */ sw     $a2, 0x1B8($sp)
/* 0050 */ lui    $at, 0x440
/* 0054 */ or     $t6, $a3, $at
/* 0058 */ lui    $at, 0x430C
/* 005C */ mtc1   $at, $f4
/* 0060 */ lw     $at, GOT_ro($gp)
/* 0064 */ sub.s  $f6, $f20, $f20
/* 0068 */ lw     $t9, GOT_mathRnd($gp)
/* 006C */ lwc1   $f8, %lo(ro_0)($at)
/* 0070 */ sw     $t6, 0x7C($sp)
/* 0074 */ sw     $zero, 0x80($sp)
/* 0078 */ mul.s  $f10, $f6, $f8
/* 007C */ swc1   $f16, 0xD8($sp)
/* 0080 */ addiu  $a0, $zero, -0xA
/* 0084 */ addiu  $a1, $zero, 0xA
/* 0088 */ swc1   $f20, 0xB4($sp)
/* 008C */ swc1   $f16, 0xCC($sp)
/* 0090 */ swc1   $f20, 0xE4($sp)
/* 0094 */ add.s  $f18, $f10, $f20
/* 0098 */ swc1   $f20, 0xC0($sp)
/* 009C */ swc1   $f4, 0xF0($sp)
/* 00A0 */ jalr   $t9
/* 00A4 */ swc1   $f18, 0xB8($sp)
/* 00A8 */ lw     $gp, 0x28($sp)
/* 00AC */ lwc1   $f2, 0xCC($sp)
/* 00B0 */ lwc1   $f4, 0xD8($sp)
/* 00B4 */ mtc1   $v0, $f10
/* 00B8 */ lw     $at, GOT_ro($gp)
/* 00BC */ sub.s  $f6, $f4, $f2
/* 00C0 */ lwc1   $f12, 0xE4($sp)
/* 00C4 */ lwc1   $f14, %lo(ro_4)($at)
/* 00C8 */ cvt.s.w $f18, $f10
/* 00CC */ lwc1   $f10, 0xF0($sp)
/* 00D0 */ mul.s  $f8, $f6, $f14
/* 00D4 */ lwc1   $f0, 0xB4($sp)
/* 00D8 */ lui    $at, 0xBF80
/* 00DC */ mtc1   $at, $f22
/* 00E0 */ lw     $t9, GOT_mathRnd($gp)
/* 00E4 */ add.s  $f4, $f18, $f2
/* 00E8 */ addiu  $a0, $zero, -0xA
/* 00EC */ addiu  $a1, $zero, 0xA
/* 00F0 */ sub.s  $f18, $f10, $f12
/* 00F4 */ add.s  $f6, $f8, $f4
/* 00F8 */ mul.s  $f8, $f18, $f14
/* 00FC */ swc1   $f6, 0xD0($sp)
/* 0100 */ lwc1   $f6, 0xB8($sp)
/* 0104 */ sub.s  $f10, $f6, $f0
/* 0108 */ add.s  $f4, $f8, $f12
/* 010C */ mul.s  $f18, $f10, $f22
/* 0110 */ swc1   $f4, 0xE8($sp)
/* 0114 */ add.s  $f8, $f18, $f0
/* 0118 */ jalr   $t9
/* 011C */ swc1   $f8, 0xB0($sp)
/* 0120 */ lwc1   $f2, 0xCC($sp)
/* 0124 */ lwc1   $f4, 0xD0($sp)
/* 0128 */ mtc1   $v0, $f18
/* 012C */ lwc1   $f12, 0xE4($sp)
/* 0130 */ sub.s  $f6, $f4, $f2
/* 0134 */ lw     $gp, 0x28($sp)
/* 0138 */ lwc1   $f0, 0xB4($sp)
/* 013C */ cvt.s.w $f8, $f18
/* 0140 */ mul.s  $f10, $f6, $f22
/* 0144 */ lwc1   $f18, 0xE8($sp)
/* 0148 */ lwc1   $f14, 0xC0($sp)
/* 014C */ lw     $at, GOT_ro($gp)
/* 0150 */ lw     $t9, GOT_mathRnd($gp)
/* 0154 */ add.s  $f4, $f8, $f2
/* 0158 */ addiu  $a0, $zero, -0xA
/* 015C */ addiu  $a1, $zero, 0xA
/* 0160 */ sub.s  $f8, $f18, $f12
/* 0164 */ lwc1   $f18, %lo(ro_8)($at)
/* 0168 */ add.s  $f6, $f10, $f4
/* 016C */ mul.s  $f10, $f8, $f22
/* 0170 */ swc1   $f6, 0xC8($sp)
/* 0174 */ sub.s  $f6, $f14, $f0
/* 0178 */ add.s  $f4, $f10, $f12
/* 017C */ mul.s  $f8, $f6, $f18
/* 0180 */ swc1   $f4, 0xE0($sp)
/* 0184 */ add.s  $f10, $f8, $f0
/* 0188 */ jalr   $t9
/* 018C */ swc1   $f10, 0xBC($sp)
/* 0190 */ lw     $gp, 0x28($sp)
/* 0194 */ lwc1   $f2, 0xCC($sp)
/* 0198 */ lwc1   $f4, 0xD8($sp)
/* 019C */ mtc1   $v0, $f8
/* 01A0 */ lw     $at, GOT_ro($gp)
/* 01A4 */ sub.s  $f6, $f4, $f2
/* 01A8 */ lwc1   $f12, 0xE4($sp)
/* 01AC */ lwc1   $f0, %lo(ro_C)($at)
/* 01B0 */ cvt.s.w $f10, $f8
/* 01B4 */ lwc1   $f8, 0xF0($sp)
/* 01B8 */ mul.s  $f18, $f6, $f0
/* 01BC */ lwc1   $f14, 0xC0($sp)
/* 01C0 */ lw     $t9, GOT_mathRnd($gp)
/* 01C4 */ addiu  $a0, $zero, -0xA
/* 01C8 */ addiu  $a1, $zero, 0xA
/* 01CC */ add.s  $f4, $f10, $f2
/* 01D0 */ sub.s  $f10, $f8, $f12
/* 01D4 */ add.s  $f6, $f18, $f4
/* 01D8 */ mul.s  $f18, $f10, $f0
/* 01DC */ swc1   $f6, 0xD4($sp)
/* 01E0 */ lwc1   $f6, 0xBC($sp)
/* 01E4 */ sub.s  $f8, $f6, $f14
/* 01E8 */ add.s  $f4, $f18, $f12
/* 01EC */ mul.s  $f10, $f8, $f22
/* 01F0 */ swc1   $f4, 0xEC($sp)
/* 01F4 */ add.s  $f18, $f10, $f14
/* 01F8 */ jalr   $t9
/* 01FC */ swc1   $f18, 0xC4($sp)
/* 0200 */ lwc1   $f4, 0xD4($sp)
/* 0204 */ lwc1   $f6, 0xD8($sp)
/* 0208 */ mtc1   $v0, $f18
/* 020C */ lw     $gp, 0x28($sp)
/* 0210 */ sub.s  $f8, $f4, $f6
/* 0214 */ addiu  $t8, $zero, 0x1
/* 0218 */ lui    $at, 0x3F80
/* 021C */ cvt.s.w $f4, $f18
/* 0220 */ mul.s  $f10, $f8, $f22
/* 0224 */ sb     $t8, 0x97($sp)
/* 0228 */ mtc1   $at, $f0
/* 022C */ addiu  $t8, $zero, -0x3
/* 0230 */ lw     $at, GOT_ro($gp)
/* 0234 */ add.s  $f8, $f4, $f6
/* 0238 */ lwc1   $f6, 0xF0($sp)
/* 023C */ lwc1   $f4, 0xEC($sp)
/* 0240 */ sh     $t8, 0x90($sp)
/* 0244 */ add.s  $f18, $f10, $f8
/* 0248 */ lw     $t8, GOT_gDLL_projgfx($gp)
/* 024C */ addiu  $t7, $zero, 0x2
/* 0250 */ sub.s  $f10, $f4, $f6
/* 0254 */ swc1   $f18, 0xDC($sp)
/* 0258 */ sb     $t7, 0x9A($sp)
/* 025C */ lw     $a1, 0x1B0($sp)
/* 0260 */ mul.s  $f8, $f10, $f22
/* 0264 */ lwc1   $f4, %lo(ro_10)($at)
/* 0268 */ addiu  $t9, $zero, -0x1
/* 026C */ addiu  $t0, $zero, 0x6
/* 0270 */ addiu  $t1, $sp, 0xB0
/* 0274 */ addiu  $t2, $zero, 0x1
/* 0278 */ addiu  $t3, $zero, 0x1
/* 027C */ add.s  $f18, $f8, $f6
/* 0280 */ addiu  $t4, $zero, 0xFF
/* 0284 */ addiu  $t5, $zero, 0x3
/* 0288 */ addiu  $t6, $zero, 0x4
/* 028C */ addiu  $t7, $zero, 0x89
/* 0290 */ lw     $t8, 0x0($t8)
/* 0294 */ sb     $t9, 0x9C($sp)
/* 0298 */ sb     $t0, 0x9E($sp)
/* 029C */ sw     $t1, 0x50($sp)
/* 02A0 */ sb     $t2, 0x9F($sp)
/* 02A4 */ sw     $t3, 0x84($sp)
/* 02A8 */ sb     $t4, 0x98($sp)
/* 02AC */ sb     $t5, 0x99($sp)
/* 02B0 */ sw     $t6, 0x78($sp)
/* 02B4 */ sh     $t7, 0x92($sp)
/* 02B8 */ addiu  $t9, $zero, 0xFF
/* 02BC */ addiu  $t0, $zero, 0x69
/* 02C0 */ addiu  $t1, $zero, 0x37
/* 02C4 */ addiu  $t2, $zero, 0xFF
/* 02C8 */ addiu  $t3, $zero, 0xFF
/* 02CC */ addiu  $t4, $zero, 0xE1
/* 02D0 */ addiu  $t5, $zero, 0xFF
/* 02D4 */ addiu  $t6, $zero, 0x2C
/* 02D8 */ addiu  $t7, $zero, 0x1
/* 02DC */ swc1   $f18, 0xF4($sp)
/* 02E0 */ sb     $zero, 0x96($sp)
/* 02E4 */ swc1   $f20, 0x44($sp)
/* 02E8 */ swc1   $f20, 0x48($sp)
/* 02EC */ swc1   $f20, 0x4C($sp)
/* 02F0 */ sh     $zero, 0x3C($sp)
/* 02F4 */ sh     $zero, 0x3A($sp)
/* 02F8 */ sh     $zero, 0x38($sp)
/* 02FC */ swc1   $f20, 0x54($sp)
/* 0300 */ swc1   $f20, 0x58($sp)
/* 0304 */ swc1   $f20, 0x5C($sp)
/* 0308 */ sb     $zero, 0x9B($sp)
/* 030C */ sb     $zero, 0x9D($sp)
/* 0310 */ sh     $zero, 0x88($sp)
/* 0314 */ sh     $zero, 0x8A($sp)
/* 0318 */ sh     $zero, 0x8C($sp)
/* 031C */ sh     $zero, 0x8E($sp)
/* 0320 */ sb     $t9, 0xA4($sp)
/* 0324 */ sb     $t0, 0xA5($sp)
/* 0328 */ sb     $t1, 0xA6($sp)
/* 032C */ sb     $t2, 0xA8($sp)
/* 0330 */ sb     $t3, 0xA9($sp)
/* 0334 */ sb     $t4, 0xAA($sp)
/* 0338 */ sb     $t5, 0xAB($sp)
/* 033C */ sb     $t6, 0xA0($sp)
/* 0340 */ sb     $t7, 0xA1($sp)
/* 0344 */ sb     $zero, 0xA2($sp)
/* 0348 */ sb     $zero, 0xA3($sp)
/* 034C */ sh     $zero, 0x94($sp)
/* 0350 */ swc1   $f0, 0x40($sp)
/* 0354 */ swc1   $f0, 0x6C($sp)
/* 0358 */ sw     $a1, 0x34($sp)
/* 035C */ swc1   $f4, 0x74($sp)
/* 0360 */ lw     $t9, 0x0($t8)
/* 0364 */ addiu  $a0, $sp, 0x34
/* 0368 */ or     $a2, $zero, $zero
/* 036C */ lw     $t9, 0x8($t9)  # gDLL_projgfx[1]
/* 0370 */ jalr   $t9
/* 0374 */ nop
/* 0378 */ lw     $gp, 0x28($sp)
/* 037C */ or     $v0, $zero, $zero
/* 0380 */ lw     $ra, 0x2C($sp)
/* 0384 */ ldc1   $f20, 0x18($sp)
/* 0388 */ ldc1   $f22, 0x20($sp)
/* 038C */ jr     $ra
/* 0390 */ addiu  $sp, $sp, 0x1B0
/* 0394 */ nop
/* 0398 */ nop
/* 039C */ nop

dll_rodata
ro_0:
    .word 0x3EA8F5C3  # 0.33f
ro_4:
    .word 0x3EA8F5C3  # 0.33f
ro_8:
    .word 0x3F28F5C3  # 0.66f
ro_C:
    .word 0x3F28F5C3  # 0.66f
ro_10:
    .asciz "?333"
    .balign 4
    .word 0x00000000
    .word 0x00000000
