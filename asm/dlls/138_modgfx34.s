# DLL 138 (id 0x1022): modgfx34 (effect script for modgfx (DLL 14))
# text 0x4D0, rodata 0x20, data 0xD0, bss 0x0
.include "dll.inc"

dll_header 1, 1, 1
dll_ctor   modgfx34_ctor
dll_dtor   modgfx34_dtor
dll_export modgfx34_start  # 0
dll_header_end

dll_got
got_import mathRnd, 0x10
got_import gDLL_modgfx, 0x14
dll_gp_relocs
    .word modgfx34_start
dll_data_relocs
dll_got_end

dll_text

glabel modgfx34_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel modgfx34_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# glowing lightning cone flying off 500-1500 units with a trail of particles 156; variant 1 flames
# export 0
glabel modgfx34_start
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x3A8
/* 0028 */ mtc1   $zero, $f0
/* 002C */ sw     $ra, 0x2C($sp)
/* 0030 */ sw     $gp, 0x28($sp)
/* 0034 */ sw     $a0, 0x3A8($sp)
/* 0038 */ sw     $a1, 0x3AC($sp)
/* 003C */ sw     $a2, 0x3B0($sp)
/* 0040 */ sw     $a3, 0x3B4($sp)
/* 0044 */ addiu  $t9, $zero, 0x8
/* 0048 */ lw     $t7, GOT_data($gp)
/* 004C */ lw     $t0, GOT_data($gp)
/* 0050 */ sh     $t9, 0x74($sp)
/* 0054 */ lw     $t9, GOT_mathRnd($gp)
/* 0058 */ addiu  $t6, $zero, 0x8
/* 005C */ addiu  $t8, $zero, 0x4
/* 0060 */ addiu  $t1, $zero, 0x2
/* 0064 */ addiu  $t7, $t7, %lo(data_A4)
/* 0068 */ addiu  $t0, $t0, %lo(data_8C)
/* 006C */ sh     $zero, 0x3E($sp)
/* 0070 */ sb     $zero, 0x5E($sp)
/* 0074 */ sh     $t6, 0x5C($sp)
/* 0078 */ sw     $t7, 0x58($sp)
/* 007C */ sw     $t8, 0x48($sp)
/* 0080 */ swc1   $f0, 0x4C($sp)
/* 0084 */ swc1   $f0, 0x50($sp)
/* 0088 */ swc1   $f0, 0x54($sp)
/* 008C */ sb     $zero, 0x76($sp)
/* 0090 */ sw     $t0, 0x70($sp)
/* 0094 */ sw     $t1, 0x60($sp)
/* 0098 */ addiu  $a0, $zero, 0xA
/* 009C */ jalr   $t9
/* 00A0 */ addiu  $a1, $zero, 0xF
/* 00A4 */ lw     $gp, 0x28($sp)
/* 00A8 */ mtc1   $v0, $f4
/* 00AC */ addiu  $a0, $zero, 0xA
/* 00B0 */ lw     $at, GOT_ro($gp)
/* 00B4 */ cvt.s.w $f6, $f4
/* 00B8 */ lw     $t9, GOT_mathRnd($gp)
/* 00BC */ lwc1   $f8, %lo(ro_0)($at)
/* 00C0 */ addiu  $a1, $zero, 0xF
/* 00C4 */ mul.s  $f10, $f6, $f8
/* 00C8 */ jalr   $t9
/* 00CC */ swc1   $f10, 0x64($sp)
/* 00D0 */ lw     $gp, 0x28($sp)
/* 00D4 */ mtc1   $v0, $f16
/* 00D8 */ addiu  $a0, $zero, 0xA
/* 00DC */ lw     $at, GOT_ro($gp)
/* 00E0 */ cvt.s.w $f18, $f16
/* 00E4 */ lw     $t9, GOT_mathRnd($gp)
/* 00E8 */ lwc1   $f4, %lo(ro_4)($at)
/* 00EC */ addiu  $a1, $zero, 0xF
/* 00F0 */ mul.s  $f6, $f18, $f4
/* 00F4 */ jalr   $t9
/* 00F8 */ swc1   $f6, 0x68($sp)
/* 00FC */ lw     $gp, 0x28($sp)
/* 0100 */ mtc1   $v0, $f8
/* 0104 */ mtc1   $zero, $f0
/* 0108 */ lw     $at, GOT_ro($gp)
/* 010C */ cvt.s.w $f10, $f8
/* 0110 */ lw     $t3, GOT_data($gp)
/* 0114 */ lwc1   $f16, %lo(ro_8)($at)
/* 0118 */ lw     $at, GOT_ro($gp)
/* 011C */ addiu  $a2, $zero, 0x1
/* 0120 */ addiu  $t2, $zero, 0x9
/* 0124 */ mul.s  $f18, $f10, $f16
/* 0128 */ lwc1   $f4, %lo(ro_C)($at)
/* 012C */ lui    $at, 0x4000
/* 0130 */ mtc1   $at, $f6
/* 0134 */ lui    $at, 0x3F80
/* 0138 */ mtc1   $at, $f8
/* 013C */ addiu  $t4, $zero, 0x80
/* 0140 */ addiu  $t5, $zero, 0x9C
/* 0144 */ lui    $t6, 0x80
/* 0148 */ addiu  $t3, $t3, %lo(data_8C)
/* 014C */ swc1   $f18, 0x6C($sp)
/* 0150 */ sb     $zero, 0x8E($sp)
/* 0154 */ sh     $t2, 0x8C($sp)
/* 0158 */ sw     $t3, 0x88($sp)
/* 015C */ sw     $t4, 0x78($sp)
/* 0160 */ sb     $a2, 0xA6($sp)
/* 0164 */ sh     $t5, 0xA4($sp)
/* 0168 */ sw     $zero, 0xA0($sp)
/* 016C */ sw     $t6, 0x90($sp)
/* 0170 */ addiu  $v1, $sp, 0xA8
/* 0174 */ swc1   $f0, 0x7C($sp)
/* 0178 */ swc1   $f0, 0x80($sp)
/* 017C */ swc1   $f0, 0x9C($sp)
/* 0180 */ swc1   $f4, 0x84($sp)
/* 0184 */ swc1   $f6, 0x94($sp)
/* 0188 */ swc1   $f8, 0x98($sp)
/* 018C */ lui    $t7, 0x40
/* 0190 */ sb     $a2, 0x16($v1)
/* 0194 */ sh     $zero, 0x14($v1)
/* 0198 */ sw     $zero, 0x10($v1)
/* 019C */ sw     $t7, 0x0($v1)
/* 01A0 */ lw     $t9, GOT_mathRnd($gp)
/* 01A4 */ sw     $v1, 0x44($sp)
/* 01A8 */ addiu  $a0, $zero, -0x7D0
/* 01AC */ jalr   $t9
/* 01B0 */ addiu  $a1, $zero, 0xC8
/* 01B4 */ mtc1   $v0, $f10
/* 01B8 */ lw     $v1, 0x44($sp)
/* 01BC */ lw     $gp, 0x28($sp)
/* 01C0 */ cvt.s.w $f16, $f10
/* 01C4 */ addiu  $a0, $zero, -0xC8
/* 01C8 */ addiu  $a1, $zero, 0xC8
/* 01CC */ swc1   $f16, 0x4($v1)
/* 01D0 */ lw     $t9, GOT_mathRnd($gp)
/* 01D4 */ jalr   $t9
/* 01D8 */ nop
/* 01DC */ mtc1   $v0, $f18
/* 01E0 */ lw     $v1, 0x44($sp)
/* 01E4 */ lw     $gp, 0x28($sp)
/* 01E8 */ cvt.s.w $f4, $f18
/* 01EC */ addiu  $a0, $zero, -0xC8
/* 01F0 */ addiu  $a1, $zero, 0xC8
/* 01F4 */ swc1   $f4, 0x8($v1)
/* 01F8 */ lw     $t9, GOT_mathRnd($gp)
/* 01FC */ jalr   $t9
/* 0200 */ nop
/* 0204 */ lw     $v1, 0x44($sp)
/* 0208 */ lw     $gp, 0x28($sp)
/* 020C */ lw     $a2, 0x3AC($sp)
/* 0210 */ mtc1   $v0, $f6
/* 0214 */ mtc1   $zero, $f0
/* 0218 */ lw     $t0, GOT_data($gp)
/* 021C */ cvt.s.w $f8, $f6
/* 0220 */ addiu  $t8, $zero, 0x1
/* 0224 */ addiu  $t9, $zero, 0x9
/* 0228 */ addiu  $t1, $zero, 0x4
/* 022C */ addiu  $t0, $t0, %lo(data_8C)
/* 0230 */ sb     $t8, 0x2E($v1)
/* 0234 */ swc1   $f8, 0xC($v1)
/* 0238 */ sh     $t9, 0x2C($v1)
/* 023C */ sw     $t0, 0x28($v1)
/* 0240 */ sw     $t1, 0x18($v1)
/* 0244 */ addiu  $v1, $v1, 0x30
/* 0248 */ swc1   $f0, -0x14($v1)
/* 024C */ swc1   $f0, -0x10($v1)
/* 0250 */ bnez   $a2, .L298
/* 0254 */ swc1   $f0, -0xC($v1)
/* 0258 */ lw     $at, GOT_ro($gp)
/* 025C */ addiu  $t2, $zero, 0x3
/* 0260 */ lui    $t3, 0x2000
/* 0264 */ sb     $t2, 0x16($v1)
/* 0268 */ sh     $zero, 0x14($v1)
/* 026C */ sw     $zero, 0x10($v1)
/* 0270 */ sw     $t3, 0x0($v1)
/* 0274 */ lwc1   $f10, %lo(ro_10)($at)
/* 0278 */ lui    $at, 0x42BC
/* 027C */ mtc1   $at, $f16
/* 0280 */ lui    $at, 0x42BE
/* 0284 */ mtc1   $at, $f18
/* 0288 */ addiu  $v1, $v1, 0x18
/* 028C */ swc1   $f10, -0x14($v1)
/* 0290 */ swc1   $f16, -0x10($v1)
/* 0294 */ swc1   $f18, -0xC($v1)
.L298:
/* 0298 */ lw     $t4, 0x3A8($sp)
/* 029C */ sh     $a2, 0x38C($sp)
/* 02A0 */ bnez   $a2, .L2B8
/* 02A4 */ sw     $t4, 0x34C($sp)
/* 02A8 */ swc1   $f0, 0x374($sp)
/* 02AC */ swc1   $f0, 0x378($sp)
/* 02B0 */ b      .L2CC
/* 02B4 */ swc1   $f0, 0x37C($sp)
.L2B8:
/* 02B8 */ lui    $at, 0x4307
/* 02BC */ mtc1   $at, $f4
/* 02C0 */ swc1   $f0, 0x374($sp)
/* 02C4 */ swc1   $f0, 0x37C($sp)
/* 02C8 */ swc1   $f4, 0x378($sp)
.L2CC:
/* 02CC */ addiu  $a3, $sp, 0x48
/* 02D0 */ lui    $at, 0x3F80
/* 02D4 */ subu   $t7, $v1, $a3
/* 02D8 */ mtc1   $at, $f6
/* 02DC */ addiu  $at, $zero, 0x18
/* 02E0 */ div    $zero, $t7, $at
/* 02E4 */ lw     $t3, GOT_data($gp)
/* 02E8 */ lw     $t9, GOT_data($gp)
/* 02EC */ lw     $t0, GOT_data($gp)
/* 02F0 */ lw     $t1, GOT_data($gp)
/* 02F4 */ addiu  $a1, $zero, 0x3
/* 02F8 */ sll    $a0, $a1, 1
/* 02FC */ addiu  $t3, $t3, %lo(data_B4)
/* 0300 */ lh     $t9, %lo(data_B4)($t9)
/* 0304 */ lh     $t0, %lo(data_B4+2)($t0)
/* 0308 */ lh     $t1, %lo(data_B8)($t1)
/* 030C */ addu   $v1, $a0, $t3
/* 0310 */ addiu  $t5, $zero, 0x1
/* 0314 */ addiu  $t6, $zero, 0x9
/* 0318 */ sw     $t5, 0x388($sp)
/* 031C */ sb     $t6, 0x3A1($sp)
/* 0320 */ mflo   $t8
/* 0324 */ addiu  $t2, $sp, 0x348
/* 0328 */ swc1   $f0, 0x368($sp)
/* 032C */ swc1   $f0, 0x36C($sp)
/* 0330 */ swc1   $f0, 0x370($sp)
/* 0334 */ sw     $zero, 0x384($sp)
/* 0338 */ sb     $zero, 0x3A2($sp)
/* 033C */ sb     $zero, 0x3A3($sp)
/* 0340 */ sb     $t8, 0x3A5($sp)
/* 0344 */ addu   $v0, $a0, $t2
/* 0348 */ swc1   $f6, 0x380($sp)
/* 034C */ sh     $t9, 0x38E($sp)
/* 0350 */ sh     $t0, 0x390($sp)
/* 0354 */ sh     $t1, 0x392($sp)
/* 0358 */ lh     $t6, 0x4($v1)
/* 035C */ lh     $t5, 0x2($v1)
/* 0360 */ lh     $t4, 0x0($v1)
/* 0364 */ lh     $t7, 0x6($v1)
/* 0368 */ sh     $t6, 0x4A($v0)
/* 036C */ sh     $t5, 0x48($v0)
/* 0370 */ sh     $t4, 0x46($v0)
/* 0374 */ sh     $t7, 0x4C($v0)
/* 0378 */ lw     $v0, 0x3B4($sp)
/* 037C */ lui    $at, 0x400
/* 0380 */ sw     $a3, 0x348($sp)
/* 0384 */ or     $t8, $v0, $at
/* 0388 */ andi   $t9, $t8, 0x1
/* 038C */ beqz   $t9, .L404
/* 0390 */ sw     $t8, 0x39C($sp)
/* 0394 */ lw     $t0, 0x34C($sp)
/* 0398 */ lwc1   $f8, 0x374($sp)
/* 039C */ lw     $v0, 0x3B0($sp)
/* 03A0 */ beqz   $t0, .L3D8
/* 03A4 */ lwc1   $f18, 0x374($sp)
/* 03A8 */ lwc1   $f10, 0x18($t0)
/* 03AC */ lwc1   $f18, 0x378($sp)
/* 03B0 */ add.s  $f16, $f8, $f10
/* 03B4 */ lwc1   $f8, 0x37C($sp)
/* 03B8 */ swc1   $f16, 0x374($sp)
/* 03BC */ lwc1   $f4, 0x1C($t0)
/* 03C0 */ add.s  $f6, $f18, $f4
/* 03C4 */ swc1   $f6, 0x378($sp)
/* 03C8 */ lwc1   $f10, 0x20($t0)
/* 03CC */ add.s  $f16, $f8, $f10
/* 03D0 */ b      .L404
/* 03D4 */ swc1   $f16, 0x37C($sp)
.L3D8:
/* 03D8 */ lwc1   $f4, 0xC($v0)
/* 03DC */ lwc1   $f8, 0x378($sp)
/* 03E0 */ add.s  $f6, $f18, $f4
/* 03E4 */ lwc1   $f18, 0x37C($sp)
/* 03E8 */ swc1   $f6, 0x374($sp)
/* 03EC */ lwc1   $f10, 0x10($v0)
/* 03F0 */ add.s  $f16, $f8, $f10
/* 03F4 */ swc1   $f16, 0x378($sp)
/* 03F8 */ lwc1   $f4, 0x14($v0)
/* 03FC */ add.s  $f6, $f18, $f4
/* 0400 */ swc1   $f6, 0x37C($sp)
.L404:
/* 0404 */ bnez   $a2, .L464
/* 0408 */ addiu  $at, $zero, 0x1
/* 040C */ lw     $t4, GOT_gDLL_modgfx($gp)
/* 0410 */ lw     $t2, GOT_data($gp)
/* 0414 */ addiu  $t1, $zero, 0x8
/* 0418 */ lw     $t4, 0x0($t4)
/* 041C */ addiu  $t3, $zero, 0x156
/* 0420 */ addiu  $t2, $t2, %lo(data_5C)
/* 0424 */ sb     $zero, 0x3A0($sp)
/* 0428 */ sw     $t2, 0x14($sp)
/* 042C */ sw     $t3, 0x18($sp)
/* 0430 */ sw     $t1, 0x10($sp)
/* 0434 */ sw     $zero, 0x1C($sp)
/* 0438 */ lw     $t5, 0x0($t4)
/* 043C */ lw     $a3, GOT_data($gp)
/* 0440 */ addiu  $a0, $sp, 0x348
/* 0444 */ lw     $t9, 0x8($t5)  # gDLL_modgfx[1]
/* 0448 */ or     $a1, $zero, $zero
/* 044C */ addiu  $a2, $zero, 0x9
/* 0450 */ jalr   $t9
/* 0454 */ addiu  $a3, $a3, %lo(data_0)
/* 0458 */ lw     $gp, 0x28($sp)
/* 045C */ b      .L4BC
/* 0460 */ sh     $v0, 0x3E($sp)
.L464:
/* 0464 */ bne    $a2, $at, .L4BC
/* 0468 */ addiu  $t6, $zero, 0x8
/* 046C */ lw     $t0, GOT_gDLL_modgfx($gp)
/* 0470 */ lw     $t7, GOT_data($gp)
/* 0474 */ addiu  $t8, $zero, 0x47
/* 0478 */ lw     $t0, 0x0($t0)
/* 047C */ addiu  $t7, $t7, %lo(data_5C)
/* 0480 */ sb     $zero, 0x3A0($sp)
/* 0484 */ sw     $t7, 0x14($sp)
/* 0488 */ sw     $t8, 0x18($sp)
/* 048C */ sw     $t6, 0x10($sp)
/* 0490 */ sw     $zero, 0x1C($sp)
/* 0494 */ lw     $t1, 0x0($t0)
/* 0498 */ lw     $a3, GOT_data($gp)
/* 049C */ addiu  $a0, $sp, 0x348
/* 04A0 */ lw     $t9, 0x8($t1)  # gDLL_modgfx[1]
/* 04A4 */ or     $a1, $zero, $zero
/* 04A8 */ addiu  $a2, $zero, 0x9
/* 04AC */ jalr   $t9
/* 04B0 */ addiu  $a3, $a3, %lo(data_0)
/* 04B4 */ lw     $gp, 0x28($sp)
/* 04B8 */ sh     $v0, 0x3E($sp)
.L4BC:
/* 04BC */ lh     $v0, 0x3E($sp)
/* 04C0 */ lw     $ra, 0x2C($sp)
/* 04C4 */ addiu  $sp, $sp, 0x3A8
/* 04C8 */ jr     $ra
/* 04CC */ nop

dll_rodata
ro_0:
    .word 0x3ECCCCCD  # 0.4f
ro_4:
    .word 0x3ECCCCCD  # 0.4f
ro_8:
    .word 0x3F4CCCCD  # 0.8f
ro_C:
    .word 0xC67FFC00  # -16383f
ro_10:
    .word 0x4479C000  # 999f
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000

dll_data
data_0:
    .word 0x03E80000
    .word 0x0190001F
    .word 0x001F02C3
    .word 0xFD3D0190
    .word 0x0000001F
    .word 0x0000FC18
    .word 0x0190001F
    .word 0x001FFD3D
    .word 0xFD3D0190
    .word 0x0000001F
    .word 0xFC180000
    .word 0x0190001F
    .word 0x001FFD3D
    .word 0x02C30190
    .word 0x0000001F
    .word 0x000003E8
    .word 0x0190001F
    .word 0x001F02C3
    .word 0x02C30190
    .word 0x0000001F
    .word 0x00000000
    .word 0x0000000F
    .word 0x00000000
data_5C:
    .word 0x00000001
    .word 0x00080001
    .word 0x00020008
    .word 0x00020003
    .word 0x00080003
    .word 0x00040008
    .word 0x00040005
    .word 0x00080005
    .word 0x00060008
    .word 0x00060007
    .word 0x00080007
    .word 0x00000008
data_8C:
    .word 0x00000001
    .word 0x00020003
    .word 0x00040005
    .word 0x00060007
    .word 0x00080000
    .word 0x00080000
data_A4:
    .word 0x00000001
    .word 0x00020003
    .word 0x00040005
    .word 0x00060007
data_B4:
    .word 0x00000064
data_B8:
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
