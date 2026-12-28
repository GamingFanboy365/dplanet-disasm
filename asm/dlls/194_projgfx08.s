# DLL 194 (id 0x2008): projgfx08 (effect script for projgfx (DLL 15))
# text 0x4A0, rodata 0x20, data 0x0, bss 0x0
.include "dll.inc"

dll_header 1, 1, 0
dll_ctor   projgfx08_ctor
dll_dtor   projgfx08_dtor
dll_export projgfx08_createSkyLightning  # 0
dll_header_end

dll_got
got_import mathRnd, 0x10
got_import gDLL_projgfx, 0x14
got_import gDLL_newclouds, 0x18
dll_gp_relocs
    .word projgfx08_createSkyLightning
dll_data_relocs
dll_got_end

dll_text

glabel projgfx08_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel projgfx08_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# bolt from 425 units above to 280 below with random bends, then a flash of the sky (newcloudsFlash)
# export 0
glabel projgfx08_createSkyLightning
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x1A0
/* 0028 */ sw     $s0, 0x14($sp)
/* 002C */ or     $s0, $a0, $zero
/* 0030 */ sw     $ra, 0x1C($sp)
/* 0034 */ sw     $gp, 0x18($sp)
/* 0038 */ sw     $a1, 0x1A4($sp)
/* 003C */ sw     $a2, 0x1A8($sp)
/* 0040 */ lw     $t9, GOT_mathRnd($gp)
/* 0044 */ lui    $at, 0x8
/* 0048 */ ori    $at, $at, 0x41
/* 004C */ or     $t6, $a3, $at
/* 0050 */ addiu  $t7, $zero, 0x1
/* 0054 */ sw     $t6, 0x6C($sp)
/* 0058 */ sw     $t7, 0x70($sp)
/* 005C */ addiu  $a0, $zero, -0xC8
/* 0060 */ jalr   $t9
/* 0064 */ addiu  $a1, $zero, 0xC8
/* 0068 */ mtc1   $v0, $f4
/* 006C */ lui    $at, 0xC334
/* 0070 */ mtc1   $at, $f8
/* 0074 */ cvt.s.w $f6, $f4
/* 0078 */ lw     $gp, 0x18($sp)
/* 007C */ lui    $at, 0xC38C
/* 0080 */ mtc1   $at, $f4
/* 0084 */ lw     $t9, GOT_mathRnd($gp)
/* 0088 */ addiu  $a0, $zero, -0xC8
/* 008C */ add.s  $f10, $f6, $f8
/* 0090 */ addiu  $a1, $zero, 0xC8
/* 0094 */ swc1   $f4, 0xC8($sp)
/* 0098 */ jalr   $t9
/* 009C */ swc1   $f10, 0xB0($sp)
/* 00A0 */ mtc1   $v0, $f6
/* 00A4 */ lw     $gp, 0x18($sp)
/* 00A8 */ addiu  $a0, $zero, -0x64
/* 00AC */ cvt.s.w $f16, $f6
/* 00B0 */ lw     $t9, GOT_mathRnd($gp)
/* 00B4 */ addiu  $a1, $zero, 0x64
/* 00B8 */ jalr   $t9
/* 00BC */ swc1   $f16, 0xE0($sp)
/* 00C0 */ mtc1   $v0, $f8
/* 00C4 */ lw     $gp, 0x18($sp)
/* 00C8 */ lui    $at, 0xC334
/* 00CC */ cvt.s.w $f10, $f8
/* 00D0 */ mtc1   $at, $f4
/* 00D4 */ lw     $at, GOT_ro($gp)
/* 00D8 */ lw     $t9, GOT_mathRnd($gp)
/* 00DC */ addiu  $a0, $zero, -0x64
/* 00E0 */ lwc1   $f14, %lo(ro_0)($at)
/* 00E4 */ add.s  $f12, $f10, $f4
/* 00E8 */ addiu  $a1, $zero, 0x64
/* 00EC */ swc1   $f14, 0xBC($sp)
/* 00F0 */ jalr   $t9
/* 00F4 */ swc1   $f12, 0xA4($sp)
/* 00F8 */ mtc1   $v0, $f6
/* 00FC */ lw     $gp, 0x18($sp)
/* 0100 */ addiu  $a0, $zero, -0x28
/* 0104 */ cvt.s.w $f2, $f6
/* 0108 */ lw     $t9, GOT_mathRnd($gp)
/* 010C */ addiu  $a1, $zero, 0x28
/* 0110 */ jalr   $t9
/* 0114 */ swc1   $f2, 0xD4($sp)
/* 0118 */ lw     $gp, 0x18($sp)
/* 011C */ lwc1   $f12, 0xA4($sp)
/* 0120 */ lwc1   $f8, 0xB0($sp)
/* 0124 */ mtc1   $v0, $f6
/* 0128 */ lw     $at, GOT_ro($gp)
/* 012C */ sub.s  $f10, $f8, $f12
/* 0130 */ lwc1   $f14, 0xBC($sp)
/* 0134 */ lwc1   $f0, %lo(ro_4)($at)
/* 0138 */ cvt.s.w $f8, $f6
/* 013C */ lui    $at, 0x41A0
/* 0140 */ mul.s  $f4, $f10, $f0
/* 0144 */ lw     $t9, GOT_mathRnd($gp)
/* 0148 */ addiu  $a0, $zero, -0x28
/* 014C */ addiu  $a1, $zero, 0x28
/* 0150 */ add.s  $f10, $f8, $f12
/* 0154 */ lwc1   $f8, 0xC8($sp)
/* 0158 */ add.s  $f6, $f4, $f10
/* 015C */ sub.s  $f4, $f8, $f14
/* 0160 */ swc1   $f6, 0xA8($sp)
/* 0164 */ mtc1   $at, $f6
/* 0168 */ mul.s  $f10, $f4, $f0
/* 016C */ add.s  $f8, $f6, $f14
/* 0170 */ add.s  $f4, $f10, $f8
/* 0174 */ jalr   $t9
/* 0178 */ swc1   $f4, 0xC0($sp)
/* 017C */ lw     $gp, 0x18($sp)
/* 0180 */ lui    $at, 0xBF80
/* 0184 */ mtc1   $at, $f0
/* 0188 */ lwc1   $f2, 0xD4($sp)
/* 018C */ lwc1   $f16, 0xE0($sp)
/* 0190 */ lw     $at, GOT_ro($gp)
/* 0194 */ mtc1   $v0, $f4
/* 0198 */ sub.s  $f6, $f16, $f2
/* 019C */ lwc1   $f10, %lo(ro_8)($at)
/* 01A0 */ lwc1   $f12, 0xA4($sp)
/* 01A4 */ lwc1   $f14, 0xBC($sp)
/* 01A8 */ mul.s  $f8, $f6, $f10
/* 01AC */ lw     $t9, GOT_mathRnd($gp)
/* 01B0 */ addiu  $a0, $zero, -0x28
/* 01B4 */ addiu  $a1, $zero, 0x28
/* 01B8 */ cvt.s.w $f6, $f4
/* 01BC */ lwc1   $f4, 0xA8($sp)
/* 01C0 */ add.s  $f10, $f6, $f2
/* 01C4 */ sub.s  $f6, $f4, $f12
/* 01C8 */ lwc1   $f4, 0xC0($sp)
/* 01CC */ add.s  $f18, $f8, $f10
/* 01D0 */ mul.s  $f8, $f6, $f0
/* 01D4 */ sub.s  $f6, $f4, $f14
/* 01D8 */ swc1   $f18, 0xD8($sp)
/* 01DC */ sub.s  $f4, $f18, $f2
/* 01E0 */ add.s  $f10, $f8, $f12
/* 01E4 */ mul.s  $f8, $f6, $f0
/* 01E8 */ nop
/* 01EC */ mul.s  $f6, $f4, $f0
/* 01F0 */ swc1   $f10, 0xA0($sp)
/* 01F4 */ add.s  $f10, $f8, $f14
/* 01F8 */ add.s  $f8, $f6, $f2
/* 01FC */ swc1   $f10, 0xB8($sp)
/* 0200 */ jalr   $t9
/* 0204 */ swc1   $f8, 0xD0($sp)
/* 0208 */ lw     $gp, 0x18($sp)
/* 020C */ lwc1   $f12, 0xA4($sp)
/* 0210 */ lwc1   $f10, 0xB0($sp)
/* 0214 */ mtc1   $v0, $f8
/* 0218 */ lw     $at, GOT_ro($gp)
/* 021C */ sub.s  $f4, $f10, $f12
/* 0220 */ lwc1   $f14, 0xBC($sp)
/* 0224 */ lwc1   $f2, %lo(ro_C)($at)
/* 0228 */ cvt.s.w $f10, $f8
/* 022C */ lui    $at, 0x41A0
/* 0230 */ mul.s  $f6, $f4, $f2
/* 0234 */ lw     $t9, GOT_mathRnd($gp)
/* 0238 */ addiu  $a0, $zero, -0x28
/* 023C */ addiu  $a1, $zero, 0x28
/* 0240 */ add.s  $f4, $f10, $f12
/* 0244 */ lwc1   $f10, 0xC8($sp)
/* 0248 */ add.s  $f8, $f6, $f4
/* 024C */ sub.s  $f6, $f10, $f14
/* 0250 */ swc1   $f8, 0xAC($sp)
/* 0254 */ mtc1   $at, $f8
/* 0258 */ mul.s  $f4, $f6, $f2
/* 025C */ add.s  $f10, $f8, $f14
/* 0260 */ add.s  $f6, $f4, $f10
/* 0264 */ jalr   $t9
/* 0268 */ swc1   $f6, 0xC4($sp)
/* 026C */ lw     $gp, 0x18($sp)
/* 0270 */ lui    $at, 0xBF80
/* 0274 */ mtc1   $at, $f0
/* 0278 */ lwc1   $f2, 0xD4($sp)
/* 027C */ lwc1   $f16, 0xE0($sp)
/* 0280 */ lw     $at, GOT_ro($gp)
/* 0284 */ mtc1   $v0, $f6
/* 0288 */ sub.s  $f8, $f16, $f2
/* 028C */ lwc1   $f4, %lo(ro_10)($at)
/* 0290 */ lwc1   $f14, 0xB0($sp)
/* 0294 */ lwc1   $f18, 0xC8($sp)
/* 0298 */ mul.s  $f10, $f8, $f4
/* 029C */ lui    $at, 0x3F80
/* 02A0 */ sb     $zero, 0x86($sp)
/* 02A4 */ sw     $zero, 0x24($sp)
/* 02A8 */ lw     $v0, 0x1A8($sp)
/* 02AC */ addiu  $t8, $zero, 0x6
/* 02B0 */ cvt.s.w $f8, $f6
/* 02B4 */ lwc1   $f6, 0xAC($sp)
/* 02B8 */ addiu  $t9, $zero, 0x1
/* 02BC */ addiu  $t0, $zero, 0x1E
/* 02C0 */ addiu  $t1, $zero, 0x10
/* 02C4 */ addiu  $t2, $zero, -0x1
/* 02C8 */ add.s  $f4, $f8, $f2
/* 02CC */ mtc1   $at, $f2
/* 02D0 */ addiu  $t3, $zero, 0x6
/* 02D4 */ sub.s  $f8, $f6, $f14
/* 02D8 */ lwc1   $f6, 0xC4($sp)
/* 02DC */ addiu  $t4, $sp, 0xA0
/* 02E0 */ add.s  $f12, $f10, $f4
/* 02E4 */ mul.s  $f10, $f8, $f0
/* 02E8 */ addiu  $t5, $zero, 0x3
/* 02EC */ sub.s  $f8, $f6, $f18
/* 02F0 */ swc1   $f12, 0xDC($sp)
/* 02F4 */ addiu  $t6, $zero, 0x1
/* 02F8 */ sub.s  $f6, $f12, $f16
/* 02FC */ addiu  $t7, $zero, 0xFF
/* 0300 */ add.s  $f4, $f10, $f14
/* 0304 */ mul.s  $f10, $f8, $f0
/* 0308 */ nop
/* 030C */ mul.s  $f8, $f6, $f0
/* 0310 */ swc1   $f4, 0xB4($sp)
/* 0314 */ mtc1   $zero, $f0
/* 0318 */ add.s  $f4, $f10, $f18
/* 031C */ add.s  $f10, $f8, $f16
/* 0320 */ swc1   $f4, 0xCC($sp)
/* 0324 */ beqz   $s0, .L348
/* 0328 */ swc1   $f10, 0xE4($sp)
/* 032C */ lwc1   $f4, 0x18($s0)
/* 0330 */ swc1   $f4, 0x34($sp)
/* 0334 */ lwc1   $f6, 0x1C($s0)
/* 0338 */ swc1   $f6, 0x38($sp)
/* 033C */ lwc1   $f8, 0x20($s0)
/* 0340 */ b      .L360
/* 0344 */ swc1   $f8, 0x3C($sp)
.L348:
/* 0348 */ lwc1   $f10, 0xC($v0)
/* 034C */ swc1   $f10, 0x34($sp)
/* 0350 */ lwc1   $f4, 0x10($v0)
/* 0354 */ swc1   $f4, 0x38($sp)
/* 0358 */ lwc1   $f6, 0x14($v0)
/* 035C */ swc1   $f6, 0x3C($sp)
.L360:
/* 0360 */ sw     $t0, 0x68($sp)
/* 0364 */ addiu  $t0, $zero, 0xFF
/* 0368 */ lw     $at, GOT_ro($gp)
/* 036C */ sb     $t0, 0x95($sp)
/* 0370 */ lw     $t0, GOT_gDLL_projgfx($gp)
/* 0374 */ sb     $t8, 0x8A($sp)
/* 0378 */ sb     $t9, 0x87($sp)
/* 037C */ lwc1   $f8, %lo(ro_14)($at)
/* 0380 */ addiu  $t8, $zero, 0x8
/* 0384 */ addiu  $t9, $zero, 0xFF
/* 0388 */ lw     $t0, 0x0($t0)
/* 038C */ sb     $t1, 0x8B($sp)
/* 0390 */ sb     $t2, 0x8C($sp)
/* 0394 */ sb     $t3, 0x8E($sp)
/* 0398 */ sw     $t4, 0x40($sp)
/* 039C */ sb     $t5, 0x8F($sp)
/* 03A0 */ sw     $t6, 0x74($sp)
/* 03A4 */ sb     $t7, 0x88($sp)
/* 03A8 */ sb     $t8, 0x89($sp)
/* 03AC */ sb     $t9, 0x94($sp)
/* 03B0 */ addiu  $t1, $zero, 0xFF
/* 03B4 */ addiu  $t2, $zero, 0xFF
/* 03B8 */ addiu  $t3, $zero, 0xFF
/* 03BC */ addiu  $t4, $zero, 0xFF
/* 03C0 */ addiu  $t5, $zero, 0xFF
/* 03C4 */ addiu  $t6, $zero, 0xFF
/* 03C8 */ addiu  $t7, $zero, -0xA
/* 03CC */ addiu  $t8, $zero, 0x2E
/* 03D0 */ addiu  $t9, $zero, 0x78
/* 03D4 */ swc1   $f2, 0x30($sp)
/* 03D8 */ sh     $zero, 0x2C($sp)
/* 03DC */ sh     $zero, 0x2A($sp)
/* 03E0 */ sh     $zero, 0x28($sp)
/* 03E4 */ swc1   $f0, 0x44($sp)
/* 03E8 */ swc1   $f0, 0x48($sp)
/* 03EC */ swc1   $f0, 0x4C($sp)
/* 03F0 */ swc1   $f2, 0x5C($sp)
/* 03F4 */ sb     $zero, 0x8D($sp)
/* 03F8 */ sh     $zero, 0x78($sp)
/* 03FC */ sh     $zero, 0x7A($sp)
/* 0400 */ sh     $zero, 0x7C($sp)
/* 0404 */ sb     $t1, 0x96($sp)
/* 0408 */ sb     $t2, 0x97($sp)
/* 040C */ sb     $t3, 0x98($sp)
/* 0410 */ sb     $t4, 0x99($sp)
/* 0414 */ sb     $t5, 0x9A($sp)
/* 0418 */ sb     $t6, 0x9B($sp)
/* 041C */ sh     $zero, 0x7E($sp)
/* 0420 */ sh     $t7, 0x80($sp)
/* 0424 */ sb     $zero, 0x90($sp)
/* 0428 */ sb     $zero, 0x91($sp)
/* 042C */ sb     $zero, 0x92($sp)
/* 0430 */ sb     $zero, 0x93($sp)
/* 0434 */ sh     $t8, 0x82($sp)
/* 0438 */ sh     $t9, 0x84($sp)
/* 043C */ swc1   $f8, 0x64($sp)
/* 0440 */ lw     $t1, 0x0($t0)
/* 0444 */ addiu  $a0, $sp, 0x24
/* 0448 */ or     $a1, $s0, $zero
/* 044C */ lw     $t9, 0x8($t1)  # gDLL_projgfx[1]
/* 0450 */ or     $a2, $zero, $zero
/* 0454 */ jalr   $t9
/* 0458 */ nop
/* 045C */ lw     $gp, 0x18($sp)
/* 0460 */ or     $a0, $zero, $zero
/* 0464 */ or     $a1, $zero, $zero
/* 0468 */ lw     $t2, GOT_gDLL_newclouds($gp)
/* 046C */ addiu  $a2, $zero, 0x1
/* 0470 */ lw     $t2, 0x0($t2)
/* 0474 */ lw     $t3, 0x0($t2)
/* 0478 */ lw     $t9, 0x1C($t3)  # gDLL_newclouds[6]
/* 047C */ jalr   $t9
/* 0480 */ nop
/* 0484 */ lw     $gp, 0x18($sp)
/* 0488 */ or     $v0, $zero, $zero
/* 048C */ lw     $ra, 0x1C($sp)
/* 0490 */ lw     $s0, 0x14($sp)
/* 0494 */ addiu  $sp, $sp, 0x1A0
/* 0498 */ jr     $ra
/* 049C */ nop

dll_rodata
ro_0:
    .word 0x43D48000  # 425f
ro_4:
    .word 0x3EA8F5C3  # 0.33f
ro_8:
    .word 0x3EA8F5C3  # 0.33f
ro_C:
    .word 0x3F28F5C3  # 0.66f
ro_10:
    .word 0x3F28F5C3  # 0.66f
ro_14:
    .word 0x3FCCCCCD  # 1.6f
    .word 0x00000000
    .word 0x00000000
