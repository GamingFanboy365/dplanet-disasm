# DLL 197 (id 0x200B): projgfx11 (effect script for projgfx (DLL 15))
# text 0x420, rodata 0x20, data 0x0, bss 0x0
.include "dll.inc"

dll_header 1, 1, 0
dll_ctor   projgfx11_ctor
dll_dtor   projgfx11_dtor
dll_export projgfx11_createBeamToPoint  # 0
dll_header_end

dll_got
got_import vec3fRotate, 0x10
got_import gDLL_projgfx, 0x14
dll_gp_relocs
    .word projgfx11_createBeamToPoint
dll_data_relocs
dll_got_end

dll_text

glabel projgfx11_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel projgfx11_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# ribbon that arches from the object, or an offset turned by arg2, to the point arg2
# export 0
glabel projgfx11_createBeamToPoint
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x1E8
/* 0028 */ sw     $s0, 0x14($sp)
/* 002C */ mtc1   $zero, $f2
/* 0030 */ or     $s0, $a0, $zero
/* 0034 */ sw     $ra, 0x1C($sp)
/* 0038 */ sw     $gp, 0x18($sp)
/* 003C */ sw     $a1, 0x1EC($sp)
/* 0040 */ lui    $at, 0x461
/* 0044 */ ori    $at, $at, 0x1
/* 0048 */ or     $t0, $a3, $at
/* 004C */ sw     $t0, 0xA8($sp)
/* 0050 */ sw     $zero, 0xAC($sp)
/* 0054 */ lwc1   $f4, 0x18($s0)
/* 0058 */ lwc1   $f8, 0xC($a2)
/* 005C */ lui    $at, 0x40A0
/* 0060 */ sll    $t1, $a3, 7
/* 0064 */ sub.s  $f6, $f8, $f4
/* 0068 */ mtc1   $at, $f8
/* 006C */ lui    $at, 0x3F80
/* 0070 */ addiu  $a0, $sp, 0x48
/* 0074 */ swc1   $f6, 0xF8($sp)
/* 0078 */ lwc1   $f10, 0x10($a2)
/* 007C */ lwc1   $f6, 0x1C($s0)
/* 0080 */ addiu  $a1, $sp, 0xDC
/* 0084 */ add.s  $f4, $f10, $f8
/* 0088 */ sub.s  $f10, $f4, $f6
/* 008C */ swc1   $f10, 0x110($sp)
/* 0090 */ lwc1   $f4, 0x20($s0)
/* 0094 */ lwc1   $f8, 0x14($a2)
/* 0098 */ swc1   $f2, 0xEC($sp)
/* 009C */ swc1   $f2, 0x104($sp)
/* 00A0 */ sub.s  $f6, $f8, $f4
/* 00A4 */ swc1   $f2, 0x11C($sp)
/* 00A8 */ bgez   $t1, .L110
/* 00AC */ swc1   $f6, 0x128($sp)
/* 00B0 */ mtc1   $at, $f10
/* 00B4 */ lw     $t9, GOT_vec3fRotate($gp)
/* 00B8 */ swc1   $f2, 0xDC($sp)
/* 00BC */ swc1   $f2, 0xE0($sp)
/* 00C0 */ swc1   $f2, 0xE4($sp)
/* 00C4 */ swc1   $f2, 0x54($sp)
/* 00C8 */ swc1   $f2, 0x58($sp)
/* 00CC */ swc1   $f2, 0x5C($sp)
/* 00D0 */ sh     $zero, 0x4C($sp)
/* 00D4 */ sh     $zero, 0x4A($sp)
/* 00D8 */ swc1   $f10, 0x50($sp)
/* 00DC */ lh     $t2, 0x0($a2)
/* 00E0 */ sw     $a2, 0x1F0($sp)
/* 00E4 */ jalr   $t9
/* 00E8 */ sh     $t2, 0x48($sp)
/* 00EC */ lwc1   $f8, 0xDC($sp)
/* 00F0 */ lwc1   $f4, 0xE0($sp)
/* 00F4 */ lwc1   $f6, 0xE4($sp)
/* 00F8 */ mtc1   $zero, $f2
/* 00FC */ lw     $gp, 0x18($sp)
/* 0100 */ lw     $a2, 0x1F0($sp)
/* 0104 */ swc1   $f8, 0xEC($sp)
/* 0108 */ swc1   $f4, 0x104($sp)
/* 010C */ swc1   $f6, 0x11C($sp)
.L110:
/* 0110 */ lui    $at, 0xBF80
/* 0114 */ mtc1   $at, $f0
/* 0118 */ lwc1   $f10, 0xF8($sp)
/* 011C */ lwc1   $f8, 0xEC($sp)
/* 0120 */ lw     $at, GOT_ro($gp)
/* 0124 */ swc1   $f10, 0x20($sp)
/* 0128 */ sub.s  $f12, $f10, $f8
/* 012C */ lwc1   $f4, %lo(ro_0)($at)
/* 0130 */ lui    $at, 0x41A0
/* 0134 */ swc1   $f8, 0x24($sp)
/* 0138 */ mul.s  $f6, $f12, $f4
/* 013C */ lwc1   $f10, 0x104($sp)
/* 0140 */ sw     $zero, 0x60($sp)
/* 0144 */ addiu  $t5, $zero, 0x1
/* 0148 */ swc1   $f10, 0x30($sp)
/* 014C */ addiu  $t6, $zero, 0xC
/* 0150 */ addiu  $t7, $zero, 0x10
/* 0154 */ add.s  $f4, $f6, $f8
/* 0158 */ mtc1   $at, $f8
/* 015C */ lwc1   $f6, 0x110($sp)
/* 0160 */ lw     $at, GOT_ro($gp)
/* 0164 */ add.s  $f16, $f8, $f10
/* 0168 */ swc1   $f4, 0xF0($sp)
/* 016C */ lwc1   $f8, %lo(ro_4)($at)
/* 0170 */ sub.s  $f14, $f6, $f10
/* 0174 */ swc1   $f4, 0x28($sp)
/* 0178 */ lwc1   $f4, 0x128($sp)
/* 017C */ swc1   $f6, 0x2C($sp)
/* 0180 */ mul.s  $f8, $f14, $f8
/* 0184 */ lwc1   $f6, 0x11C($sp)
/* 0188 */ lw     $at, GOT_ro($gp)
/* 018C */ addiu  $t8, $zero, -0x1
/* 0190 */ addiu  $t9, $zero, 0x6
/* 0194 */ sub.s  $f18, $f4, $f6
/* 0198 */ lwc1   $f10, %lo(ro_8)($at)
/* 019C */ lw     $at, GOT_ro($gp)
/* 01A0 */ add.s  $f8, $f8, $f16
/* 01A4 */ mul.s  $f10, $f18, $f10
/* 01A8 */ addiu  $t0, $sp, 0xE8
/* 01AC */ addiu  $t1, $zero, 0x2
/* 01B0 */ swc1   $f8, 0x108($sp)
/* 01B4 */ swc1   $f8, 0x34($sp)
/* 01B8 */ lwc1   $f8, 0x28($sp)
/* 01BC */ swc1   $f4, 0x28($sp)
/* 01C0 */ lwc1   $f4, 0x24($sp)
/* 01C4 */ add.s  $f10, $f10, $f6
/* 01C8 */ addiu  $t2, $zero, 0x2
/* 01CC */ sub.s  $f8, $f8, $f4
/* 01D0 */ swc1   $f10, 0x120($sp)
/* 01D4 */ mul.s  $f8, $f8, $f0
/* 01D8 */ add.s  $f8, $f8, $f4
/* 01DC */ swc1   $f8, 0xE8($sp)
/* 01E0 */ lwc1   $f8, 0x34($sp)
/* 01E4 */ swc1   $f6, 0x34($sp)
/* 01E8 */ lwc1   $f6, 0x30($sp)
/* 01EC */ sub.s  $f8, $f8, $f6
/* 01F0 */ mul.s  $f8, $f8, $f0
/* 01F4 */ add.s  $f8, $f8, $f6
/* 01F8 */ lwc1   $f6, 0x34($sp)
/* 01FC */ swc1   $f8, 0x100($sp)
/* 0200 */ sub.s  $f8, $f10, $f6
/* 0204 */ mul.s  $f10, $f8, $f0
/* 0208 */ add.s  $f8, $f10, $f6
/* 020C */ lwc1   $f10, %lo(ro_C)($at)
/* 0210 */ lw     $at, GOT_ro($gp)
/* 0214 */ swc1   $f8, 0x118($sp)
/* 0218 */ mul.s  $f8, $f12, $f10
/* 021C */ add.s  $f10, $f8, $f4
/* 0220 */ lwc1   $f8, %lo(ro_10)($at)
/* 0224 */ lw     $at, GOT_ro($gp)
/* 0228 */ mul.s  $f4, $f14, $f8
/* 022C */ lwc1   $f8, %lo(ro_14)($at)
/* 0230 */ swc1   $f10, 0xF4($sp)
/* 0234 */ lui    $at, 0x3F80
/* 0238 */ add.s  $f10, $f4, $f16
/* 023C */ mul.s  $f4, $f18, $f8
/* 0240 */ lwc1   $f8, 0xF4($sp)
/* 0244 */ swc1   $f10, 0x10C($sp)
/* 0248 */ add.s  $f10, $f4, $f6
/* 024C */ lwc1   $f4, 0x20($sp)
/* 0250 */ sub.s  $f6, $f8, $f4
/* 0254 */ swc1   $f10, 0x124($sp)
/* 0258 */ mul.s  $f10, $f6, $f0
/* 025C */ lwc1   $f6, 0x10C($sp)
/* 0260 */ add.s  $f8, $f10, $f4
/* 0264 */ lwc1   $f10, 0x2C($sp)
/* 0268 */ sub.s  $f4, $f6, $f10
/* 026C */ swc1   $f8, 0xFC($sp)
/* 0270 */ mul.s  $f8, $f4, $f0
/* 0274 */ lwc1   $f4, 0x124($sp)
/* 0278 */ add.s  $f6, $f8, $f10
/* 027C */ lwc1   $f8, 0x28($sp)
/* 0280 */ sub.s  $f10, $f4, $f8
/* 0284 */ swc1   $f6, 0x114($sp)
/* 0288 */ mul.s  $f6, $f10, $f0
/* 028C */ add.s  $f4, $f6, $f8
/* 0290 */ beqz   $s0, .L2BC
/* 0294 */ swc1   $f4, 0x12C($sp)
/* 0298 */ lwc1   $f10, 0x18($s0)
/* 029C */ swc1   $f10, 0x70($sp)
/* 02A0 */ lwc1   $f6, 0x1C($s0)
/* 02A4 */ swc1   $f6, 0x74($sp)
/* 02A8 */ lwc1   $f8, 0x20($s0)
/* 02AC */ swc1   $f8, 0x78($sp)
/* 02B0 */ lh     $t3, 0x0($a2)
/* 02B4 */ b      .L2DC
/* 02B8 */ sh     $t3, 0x64($sp)
.L2BC:
/* 02BC */ lwc1   $f4, 0xC($a2)
/* 02C0 */ swc1   $f4, 0x70($sp)
/* 02C4 */ lwc1   $f10, 0x10($a2)
/* 02C8 */ swc1   $f10, 0x74($sp)
/* 02CC */ lwc1   $f6, 0x14($a2)
/* 02D0 */ swc1   $f6, 0x78($sp)
/* 02D4 */ lh     $t4, 0x0($a2)
/* 02D8 */ sh     $t4, 0x64($sp)
.L2DC:
/* 02DC */ sb     $t1, 0xCB($sp)
/* 02E0 */ mtc1   $at, $f8
/* 02E4 */ mtc1   $at, $f4
/* 02E8 */ addiu  $t1, $zero, 0xFF
/* 02EC */ lw     $at, GOT_ro($gp)
/* 02F0 */ sb     $t1, 0xD5($sp)
/* 02F4 */ lw     $t1, GOT_gDLL_projgfx($gp)
/* 02F8 */ sb     $t5, 0xC3($sp)
/* 02FC */ sw     $t6, 0xA4($sp)
/* 0300 */ sb     $t7, 0xC7($sp)
/* 0304 */ sb     $t8, 0xC8($sp)
/* 0308 */ sb     $t9, 0xCA($sp)
/* 030C */ sw     $t0, 0x7C($sp)
/* 0310 */ lwc1   $f10, %lo(ro_18)($at)
/* 0314 */ addiu  $t3, $zero, 0x1
/* 0318 */ addiu  $t4, $zero, 0x37
/* 031C */ addiu  $t5, $zero, 0xC
/* 0320 */ addiu  $t6, $zero, 0xFF
/* 0324 */ addiu  $t7, $zero, 0xFF
/* 0328 */ addiu  $t8, $zero, 0xFF
/* 032C */ addiu  $t9, $zero, 0xFF
/* 0330 */ addiu  $t0, $zero, 0xFF
/* 0334 */ lw     $t1, 0x0($t1)
/* 0338 */ sb     $t2, 0xC6($sp)
/* 033C */ sw     $t3, 0xB0($sp)
/* 0340 */ sb     $t4, 0xC4($sp)
/* 0344 */ sb     $t5, 0xC5($sp)
/* 0348 */ sb     $t6, 0xD0($sp)
/* 034C */ sb     $t7, 0xD1($sp)
/* 0350 */ sb     $t8, 0xD2($sp)
/* 0354 */ sb     $t9, 0xD3($sp)
/* 0358 */ sb     $t0, 0xD4($sp)
/* 035C */ addiu  $t2, $zero, 0xFF
/* 0360 */ addiu  $t3, $zero, 0xFF
/* 0364 */ addiu  $t4, $zero, -0x18
/* 0368 */ addiu  $t5, $zero, 0x1C
/* 036C */ addiu  $t6, $zero, 0x8
/* 0370 */ addiu  $t7, $zero, 0x20
/* 0374 */ addiu  $t8, $zero, 0x1
/* 0378 */ addiu  $t9, $zero, 0x34
/* 037C */ addiu  $t0, $zero, 0x9E
/* 0380 */ sb     $zero, 0xC2($sp)
/* 0384 */ sh     $zero, 0x68($sp)
/* 0388 */ sh     $zero, 0x66($sp)
/* 038C */ swc1   $f2, 0x80($sp)
/* 0390 */ swc1   $f2, 0x84($sp)
/* 0394 */ swc1   $f2, 0x88($sp)
/* 0398 */ sb     $zero, 0xC9($sp)
/* 039C */ sh     $zero, 0xB4($sp)
/* 03A0 */ sh     $zero, 0xB6($sp)
/* 03A4 */ sh     $zero, 0xB8($sp)
/* 03A8 */ sb     $t2, 0xD6($sp)
/* 03AC */ sb     $t3, 0xD7($sp)
/* 03B0 */ sh     $t4, 0xBA($sp)
/* 03B4 */ sh     $zero, 0xBC($sp)
/* 03B8 */ sb     $t5, 0xCC($sp)
/* 03BC */ sb     $t6, 0xCD($sp)
/* 03C0 */ sb     $t7, 0xCE($sp)
/* 03C4 */ sb     $t8, 0xCF($sp)
/* 03C8 */ sh     $t9, 0xBE($sp)
/* 03CC */ sh     $t0, 0xC0($sp)
/* 03D0 */ swc1   $f8, 0x6C($sp)
/* 03D4 */ swc1   $f4, 0x98($sp)
/* 03D8 */ swc1   $f10, 0xA0($sp)
/* 03DC */ lw     $t2, 0x0($t1)
/* 03E0 */ addiu  $a0, $sp, 0x60
/* 03E4 */ or     $a1, $s0, $zero
/* 03E8 */ lw     $t9, 0x8($t2)  # gDLL_projgfx[1]
/* 03EC */ or     $a2, $zero, $zero
/* 03F0 */ jalr   $t9
/* 03F4 */ nop
/* 03F8 */ lw     $gp, 0x18($sp)
/* 03FC */ or     $v0, $zero, $zero
/* 0400 */ lw     $ra, 0x1C($sp)
/* 0404 */ lw     $s0, 0x14($sp)
/* 0408 */ addiu  $sp, $sp, 0x1E8
/* 040C */ jr     $ra
/* 0410 */ nop
/* 0414 */ nop
/* 0418 */ nop
/* 041C */ nop

dll_rodata
ro_0:
    .word 0x3EA8F5C3  # 0.33f
ro_4:
    .word 0x3EA8F5C3  # 0.33f
ro_8:
    .word 0x3EA8F5C3  # 0.33f
ro_C:
    .word 0x3F28F5C3  # 0.66f
ro_10:
    .word 0x3F28F5C3  # 0.66f
ro_14:
    .word 0x3F28F5C3  # 0.66f
ro_18:
    .word 0x3F4CCCCD  # 0.8f
    .word 0x00000000
