# DLL 113 (id 0x1009): modgfx09 (effect script for modgfx (DLL 14))
# text 0x4D0, rodata 0x10, data 0xD0, bss 0x0
.include "dll.inc"

dll_header 1, 1, 1
dll_ctor   modgfx09_ctor
dll_dtor   modgfx09_dtor
dll_export modgfx09_start  # 0
dll_header_end

dll_got
got_import mathRnd, 0x10
got_import gDLL_modgfx, 0x14
dll_gp_relocs
    .word modgfx09_start
dll_data_relocs
dll_got_end

dll_text

glabel modgfx09_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel modgfx09_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# spinning yellow ring disc flying 200 units forward in 80 ticks; hits things, own light, sound
# export 0
glabel modgfx09_start
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x3B0
/* 0028 */ lw     $t0, GOT_data($gp)
/* 002C */ lui    $at, 0x42FA
/* 0030 */ mtc1   $at, $f2
/* 0034 */ mtc1   $zero, $f0
/* 0038 */ sw     $ra, 0x2C($sp)
/* 003C */ sw     $gp, 0x28($sp)
/* 0040 */ sw     $a0, 0x3B0($sp)
/* 0044 */ sw     $a1, 0x3B4($sp)
/* 0048 */ sw     $a3, 0x3BC($sp)
/* 004C */ addiu  $t0, $t0, %lo(data_8C)
/* 0050 */ lui    $at, 0x437F
/* 0054 */ mtc1   $at, $f4
/* 0058 */ lw     $t7, GOT_data($gp)
/* 005C */ lui    $at, 0x4188
/* 0060 */ mtc1   $at, $f6
/* 0064 */ addiu  $t8, $zero, 0x4
/* 0068 */ lui    $at, 0xC188
/* 006C */ mtc1   $at, $f8
/* 0070 */ addiu  $t6, $zero, 0x8
/* 0074 */ sw     $t8, 0x50($sp)
/* 0078 */ addiu  $t7, $t7, %lo(data_A4)
/* 007C */ lw     $t8, 0x3B0($sp)
/* 0080 */ sh     $t6, 0x64($sp)
/* 0084 */ sw     $t7, 0x60($sp)
/* 0088 */ lui    $t4, 0x200
/* 008C */ addiu  $t9, $zero, 0x1
/* 0090 */ ori    $t4, $t4, 0x8000
/* 0094 */ lui    $t5, 0x208
/* 0098 */ addiu  $t6, $zero, 0x9
/* 009C */ addiu  $t7, $zero, 0x80
/* 00A0 */ sb     $zero, 0x66($sp)
/* 00A4 */ swc1   $f0, 0x54($sp)
/* 00A8 */ swc1   $f0, 0x58($sp)
/* 00AC */ swc1   $f0, 0x5C($sp)
/* 00B0 */ sb     $zero, 0x7E($sp)
/* 00B4 */ sh     $t9, 0x7C($sp)
/* 00B8 */ sw     $zero, 0x78($sp)
/* 00BC */ sw     $t4, 0x68($sp)
/* 00C0 */ swc1   $f2, 0x6C($sp)
/* 00C4 */ swc1   $f2, 0x74($sp)
/* 00C8 */ sb     $zero, 0x96($sp)
/* 00CC */ sh     $zero, 0x94($sp)
/* 00D0 */ sw     $zero, 0x90($sp)
/* 00D4 */ sw     $t5, 0x80($sp)
/* 00D8 */ swc1   $f0, 0x84($sp)
/* 00DC */ sb     $zero, 0xAE($sp)
/* 00E0 */ sh     $t6, 0xAC($sp)
/* 00E4 */ sw     $t0, 0xA8($sp)
/* 00E8 */ sw     $t7, 0x98($sp)
/* 00EC */ swc1   $f0, 0x9C($sp)
/* 00F0 */ swc1   $f0, 0xA0($sp)
/* 00F4 */ swc1   $f4, 0x70($sp)
/* 00F8 */ swc1   $f6, 0x88($sp)
/* 00FC */ swc1   $f8, 0x8C($sp)
/* 0100 */ lh     $t9, 0x0($t8)
/* 0104 */ addiu  $t4, $zero, 0xA8
/* 0108 */ lui    $t5, 0x1
/* 010C */ mtc1   $t9, $f10
/* 0110 */ lw     $t9, GOT_mathRnd($gp)
/* 0114 */ addiu  $t7, $zero, 0x2
/* 0118 */ cvt.s.w $f4, $f10
/* 011C */ sb     $zero, 0xC6($sp)
/* 0120 */ sh     $t4, 0xC4($sp)
/* 0124 */ sw     $zero, 0xC0($sp)
/* 0128 */ sw     $t5, 0xB0($sp)
/* 012C */ swc1   $f0, 0xB4($sp)
/* 0130 */ swc1   $f4, 0xA4($sp)
/* 0134 */ swc1   $f0, 0xB8($sp)
/* 0138 */ swc1   $f0, 0xBC($sp)
/* 013C */ sb     $zero, 0xDE($sp)
/* 0140 */ sh     $t6, 0xDC($sp)
/* 0144 */ sw     $t0, 0xD8($sp)
/* 0148 */ sw     $t7, 0xC8($sp)
/* 014C */ sw     $a2, 0x3B8($sp)
/* 0150 */ or     $a0, $zero, $zero
/* 0154 */ jalr   $t9
/* 0158 */ addiu  $a1, $zero, 0xC
/* 015C */ lui    $at, 0xC080
/* 0160 */ mtc1   $at, $f14
/* 0164 */ lw     $gp, 0x28($sp)
/* 0168 */ mtc1   $v0, $f6
/* 016C */ lui    $at, 0x4188
/* 0170 */ mtc1   $at, $f18
/* 0174 */ cvt.s.w $f8, $f6
/* 0178 */ lw     $at, GOT_ro($gp)
/* 017C */ addiu  $a3, $zero, 0x4000
/* 0180 */ sw     $a3, 0xF8($sp)
/* 0184 */ lwc1   $f10, %lo(ro_0)($at)
/* 0188 */ lw     $at, GOT_ro($gp)
/* 018C */ sw     $a3, 0x158($sp)
/* 0190 */ mul.s  $f4, $f8, $f10
/* 0194 */ lwc1   $f6, %lo(ro_4)($at)
/* 0198 */ lui    $at, 0x41E8
/* 019C */ mtc1   $at, $f8
/* 01A0 */ lui    $at, 0x4000
/* 01A4 */ mtc1   $at, $f10
/* 01A8 */ lui    $at, 0x4416
/* 01AC */ add.s  $f2, $f6, $f4
/* 01B0 */ addiu  $t7, $zero, 0x4
/* 01B4 */ addiu  $a3, $sp, 0x50
/* 01B8 */ sw     $t7, 0x188($sp)
/* 01BC */ swc1   $f2, 0xCC($sp)
/* 01C0 */ swc1   $f2, 0xD0($sp)
/* 01C4 */ swc1   $f2, 0xD4($sp)
/* 01C8 */ mtc1   $at, $f2
/* 01CC */ lui    $at, 0xC348
/* 01D0 */ addiu  $v1, $sp, 0x1B8
/* 01D4 */ mtc1   $at, $f16
/* 01D8 */ subu   $t7, $v1, $a3
/* 01DC */ lui    $at, 0xC220
/* 01E0 */ mtc1   $at, $f6
/* 01E4 */ lui    $at, 0x3F80
/* 01E8 */ mtc1   $at, $f4
/* 01EC */ addiu  $at, $zero, 0x18
/* 01F0 */ div    $zero, $t7, $at
/* 01F4 */ mtc1   $zero, $f0
/* 01F8 */ lui    $t9, 0x40
/* 01FC */ lui    $t4, 0x208
/* 0200 */ sw     $t9, 0x128($sp)
/* 0204 */ sw     $t4, 0x140($sp)
/* 0208 */ lw     $t9, 0x3B0($sp)
/* 020C */ lw     $t4, 0x3B4($sp)
/* 0210 */ addiu  $a0, $zero, 0x1
/* 0214 */ addiu  $t5, $zero, 0x1
/* 0218 */ lw     $t6, GOT_data($gp)
/* 021C */ addiu  $a1, $zero, 0x8
/* 0220 */ sh     $t5, 0x19C($sp)
/* 0224 */ sw     $t5, 0x390($sp)
/* 0228 */ sw     $t9, 0x354($sp)
/* 022C */ sh     $t4, 0x394($sp)
/* 0230 */ lw     $t4, GOT_data($gp)
/* 0234 */ lw     $t9, GOT_data($gp)
/* 0238 */ lw     $t5, GOT_data($gp)
/* 023C */ lw     $t7, GOT_data($gp)
/* 0240 */ lui    $t8, 0x1000
/* 0244 */ sw     $t8, 0xE0($sp)
/* 0248 */ sh     $a1, 0x10C($sp)
/* 024C */ sh     $a1, 0x16C($sp)
/* 0250 */ lw     $t0, GOT_data($gp)
/* 0254 */ lw     $t3, GOT_data($gp)
/* 0258 */ sb     $a0, 0xF6($sp)
/* 025C */ sb     $a0, 0x10E($sp)
/* 0260 */ sb     $a0, 0x126($sp)
/* 0264 */ sb     $a0, 0x13E($sp)
/* 0268 */ sb     $a0, 0x156($sp)
/* 026C */ addiu  $v0, $zero, 0x2
/* 0270 */ lui    $t8, 0x200
/* 0274 */ addiu  $a1, $zero, 0x3
/* 0278 */ addiu  $t6, $t6, %lo(data_A0)
/* 027C */ mtc1   $zero, $f12
/* 0280 */ lh     $t4, %lo(data_B4+2)($t4)
/* 0284 */ lh     $t9, %lo(data_B4)($t9)
/* 0288 */ lh     $t5, %lo(data_B8)($t5)
/* 028C */ sw     $t6, 0x198($sp)
/* 0290 */ ori    $t8, $t8, 0x8000
/* 0294 */ sll    $a0, $a1, 1
/* 0298 */ addiu  $t7, $t7, %lo(data_B4)
/* 029C */ sw     $t8, 0x1A0($sp)
/* 02A0 */ addiu  $t6, $zero, 0x9
/* 02A4 */ addu   $v1, $a0, $t7
/* 02A8 */ addiu  $t1, $zero, 0x9
/* 02AC */ addiu  $t2, $zero, 0x100
/* 02B0 */ sb     $t6, 0x3A9($sp)
/* 02B4 */ mflo   $t8
/* 02B8 */ addiu  $t0, $t0, %lo(data_8C)
/* 02BC */ addiu  $t3, $t3, %lo(data_A4)
/* 02C0 */ sb     $v0, 0x16E($sp)
/* 02C4 */ sb     $v0, 0x186($sp)
/* 02C8 */ sb     $v0, 0x19E($sp)
/* 02CC */ sb     $v0, 0x1B6($sp)
/* 02D0 */ sb     $t8, 0x3AD($sp)
/* 02D4 */ addiu  $t6, $sp, 0x350
/* 02D8 */ sh     $t4, 0x398($sp)
/* 02DC */ sh     $t9, 0x396($sp)
/* 02E0 */ sh     $t5, 0x39A($sp)
/* 02E4 */ lw     $a2, 0x3B8($sp)
/* 02E8 */ sh     $zero, 0xF4($sp)
/* 02EC */ sw     $zero, 0xF0($sp)
/* 02F0 */ sw     $t3, 0x108($sp)
/* 02F4 */ sh     $t1, 0x124($sp)
/* 02F8 */ sw     $t0, 0x120($sp)
/* 02FC */ sw     $t2, 0x110($sp)
/* 0300 */ sh     $zero, 0x13C($sp)
/* 0304 */ sw     $zero, 0x138($sp)
/* 0308 */ sh     $zero, 0x154($sp)
/* 030C */ sw     $zero, 0x150($sp)
/* 0310 */ sw     $t3, 0x168($sp)
/* 0314 */ sh     $t1, 0x184($sp)
/* 0318 */ sw     $t0, 0x180($sp)
/* 031C */ sw     $t2, 0x170($sp)
/* 0320 */ sh     $zero, 0x1B4($sp)
/* 0324 */ sw     $zero, 0x1B0($sp)
/* 0328 */ sb     $zero, 0x3A8($sp)
/* 032C */ sw     $zero, 0x38C($sp)
/* 0330 */ sb     $zero, 0x3AA($sp)
/* 0334 */ sb     $zero, 0x3AB($sp)
/* 0338 */ addu   $v0, $a0, $t6
/* 033C */ swc1   $f14, 0x100($sp)
/* 0340 */ swc1   $f14, 0x160($sp)
/* 0344 */ swc1   $f18, 0x148($sp)
/* 0348 */ swc1   $f18, 0x380($sp)
/* 034C */ swc1   $f8, 0xE4($sp)
/* 0350 */ swc1   $f10, 0xE8($sp)
/* 0354 */ swc1   $f2, 0x114($sp)
/* 0358 */ swc1   $f2, 0x174($sp)
/* 035C */ swc1   $f16, 0x134($sp)
/* 0360 */ swc1   $f16, 0x14C($sp)
/* 0364 */ swc1   $f6, 0x384($sp)
/* 0368 */ swc1   $f4, 0x388($sp)
/* 036C */ swc1   $f0, 0xFC($sp)
/* 0370 */ swc1   $f0, 0x104($sp)
/* 0374 */ swc1   $f0, 0x118($sp)
/* 0378 */ swc1   $f0, 0x11C($sp)
/* 037C */ swc1   $f0, 0x12C($sp)
/* 0380 */ swc1   $f0, 0x130($sp)
/* 0384 */ swc1   $f0, 0x144($sp)
/* 0388 */ swc1   $f0, 0x15C($sp)
/* 038C */ swc1   $f0, 0x164($sp)
/* 0390 */ swc1   $f0, 0x178($sp)
/* 0394 */ swc1   $f0, 0x17C($sp)
/* 0398 */ swc1   $f0, 0x18C($sp)
/* 039C */ swc1   $f0, 0x190($sp)
/* 03A0 */ swc1   $f0, 0x194($sp)
/* 03A4 */ swc1   $f0, 0x1A4($sp)
/* 03A8 */ swc1   $f0, 0x1A8($sp)
/* 03AC */ swc1   $f0, 0x1AC($sp)
/* 03B0 */ swc1   $f0, 0x370($sp)
/* 03B4 */ swc1   $f0, 0x374($sp)
/* 03B8 */ swc1   $f0, 0x378($sp)
/* 03BC */ swc1   $f12, 0xEC($sp)
/* 03C0 */ swc1   $f12, 0x37C($sp)
/* 03C4 */ lh     $t5, 0x6($v1)
/* 03C8 */ lh     $t9, 0x2($v1)
/* 03CC */ lh     $t4, 0x4($v1)
/* 03D0 */ lh     $t8, 0x0($v1)
/* 03D4 */ sh     $t5, 0x4C($v0)
/* 03D8 */ sh     $t9, 0x48($v0)
/* 03DC */ sh     $t4, 0x4A($v0)
/* 03E0 */ sh     $t8, 0x46($v0)
/* 03E4 */ lw     $v0, 0x3BC($sp)
/* 03E8 */ lui    $at, 0x400
/* 03EC */ ori    $at, $at, 0x10
/* 03F0 */ or     $t6, $v0, $at
/* 03F4 */ andi   $t7, $t6, 0x1
/* 03F8 */ sw     $a3, 0x350($sp)
/* 03FC */ beqz   $t7, .L474
/* 0400 */ sw     $t6, 0x3A4($sp)
/* 0404 */ lw     $t8, 0x354($sp)
/* 0408 */ lwc1   $f8, 0x37C($sp)
/* 040C */ lwc1   $f10, 0x37C($sp)
/* 0410 */ beql   $t8, $zero, .L44C
/* 0414 */ lwc1   $f6, 0xC($a2)
/* 0418 */ lwc1   $f10, 0x18($t8)
/* 041C */ lwc1   $f4, 0x380($sp)
/* 0420 */ add.s  $f6, $f8, $f10
/* 0424 */ swc1   $f6, 0x37C($sp)
/* 0428 */ lwc1   $f8, 0x1C($t8)
/* 042C */ lwc1   $f6, 0x384($sp)
/* 0430 */ add.s  $f10, $f4, $f8
/* 0434 */ swc1   $f10, 0x380($sp)
/* 0438 */ lwc1   $f4, 0x20($t8)
/* 043C */ add.s  $f8, $f6, $f4
/* 0440 */ b      .L474
/* 0444 */ swc1   $f8, 0x384($sp)
/* 0448 */ lwc1   $f6, 0xC($a2)
.L44C:
/* 044C */ lwc1   $f8, 0x380($sp)
/* 0450 */ add.s  $f4, $f10, $f6
/* 0454 */ swc1   $f4, 0x37C($sp)
/* 0458 */ lwc1   $f10, 0x10($a2)
/* 045C */ lwc1   $f4, 0x384($sp)
/* 0460 */ add.s  $f6, $f8, $f10
/* 0464 */ swc1   $f6, 0x380($sp)
/* 0468 */ lwc1   $f8, 0x14($a2)
/* 046C */ add.s  $f10, $f4, $f8
/* 0470 */ swc1   $f10, 0x384($sp)
.L474:
/* 0474 */ lw     $t6, GOT_gDLL_modgfx($gp)
/* 0478 */ lw     $t4, GOT_data($gp)
/* 047C */ addiu  $t9, $zero, 0x8
/* 0480 */ lw     $t6, 0x0($t6)
/* 0484 */ addiu  $t5, $zero, 0x90
/* 0488 */ addiu  $t4, $t4, %lo(data_5C)
/* 048C */ sw     $t4, 0x14($sp)
/* 0490 */ sw     $t5, 0x18($sp)
/* 0494 */ sw     $t9, 0x10($sp)
/* 0498 */ sw     $zero, 0x1C($sp)
/* 049C */ lw     $t7, 0x0($t6)
/* 04A0 */ lw     $a3, GOT_data($gp)
/* 04A4 */ addiu  $a0, $sp, 0x350
/* 04A8 */ lw     $t9, 0x8($t7)  # gDLL_modgfx[1]
/* 04AC */ or     $a1, $zero, $zero
/* 04B0 */ addiu  $a2, $zero, 0x9
/* 04B4 */ jalr   $t9
/* 04B8 */ addiu  $a3, $a3, %lo(data_0)
/* 04BC */ lw     $gp, 0x28($sp)
/* 04C0 */ lw     $ra, 0x2C($sp)
/* 04C4 */ addiu  $sp, $sp, 0x3B0
/* 04C8 */ jr     $ra
/* 04CC */ nop

dll_rodata
ro_0:
    .word 0x3D4CCCCD  # 0.05f
ro_4:
    .word 0x40266666  # 2.6f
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
data_A0:
    .word 0x00080000
data_A4:
    .word 0x00000001
    .word 0x00020003
    .word 0x00040005
    .word 0x00060007
data_B4:
    .word 0x00000050
data_B8:
    .word 0x001E0000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
