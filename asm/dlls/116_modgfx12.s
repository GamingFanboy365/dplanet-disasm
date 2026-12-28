# DLL 116 (id 0x100C): modgfx12 (effect script for modgfx (DLL 14))
# text 0x3E0, rodata 0x10, data 0x120, bss 0x0
.include "dll.inc"

dll_header 1, 1, 1
dll_ctor   modgfx12_ctor
dll_dtor   modgfx12_dtor
dll_export modgfx12_start  # 0
dll_header_end

dll_got
got_import gDLL_modgfx, 0x10
dll_gp_relocs
    .word modgfx12_start
dll_data_relocs
dll_got_end

dll_text

glabel modgfx12_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel modgfx12_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# inner flame of a fire: turning cone of fire texture, 18 high, until modgfxFinish
# export 0
glabel modgfx12_start
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x3B0
/* 0028 */ sw     $ra, 0x2C($sp)
/* 002C */ sw     $gp, 0x28($sp)
/* 0030 */ sw     $a0, 0x3B0($sp)
/* 0034 */ sw     $a1, 0x3B4($sp)
/* 0038 */ sw     $a2, 0x3B8($sp)
/* 003C */ lw     $t6, 0x3B4($sp)
/* 0040 */ addiu  $at, $zero, 0x1
/* 0044 */ mtc1   $zero, $f0
/* 0048 */ bne    $t6, $at, .L5C
/* 004C */ addiu  $t8, $zero, 0x7
/* 0050 */ lw     $a2, GOT_data($gp)
/* 0054 */ addiu  $a2, $a2, %lo(data_110)
/* 0058 */ sh     $zero, 0x2($a2)
.L5C:
/* 005C */ lw     $t7, 0x3B0($sp)
/* 0060 */ lui    $at, 0x41A0
/* 0064 */ mtc1   $at, $f2
/* 0068 */ lw     $v1, 0x4C($t7)
/* 006C */ lui    $at, 0x3F40
/* 0070 */ mtc1   $at, $f12
/* 0074 */ lbu    $a1, 0x1A($v1)
/* 0078 */ lw     $at, GOT_ro($gp)
/* 007C */ lw     $t9, GOT_data($gp)
/* 0080 */ lw     $v0, GOT_data($gp)
/* 0084 */ lwc1   $f14, %lo(ro_0)($at)
/* 0088 */ lui    $at, 0x3F80
/* 008C */ mtc1   $at, $f16
/* 0090 */ lw     $at, GOT_ro($gp)
/* 0094 */ addiu  $t3, $zero, 0xE
/* 0098 */ addiu  $t4, $zero, 0x4
/* 009C */ lw     $a0, GOT_data($gp)
/* 00A0 */ addiu  $t0, $zero, 0x2
/* 00A4 */ addiu  $t1, $zero, 0x7
/* 00A8 */ addiu  $t2, $zero, 0x2
/* 00AC */ sh     $t3, 0x94($sp)
/* 00B0 */ sw     $t4, 0x80($sp)
/* 00B4 */ addiu  $t9, $t9, %lo(data_F0)
/* 00B8 */ lwc1   $f4, %lo(ro_4)($at)
/* 00BC */ sh     $t8, 0x64($sp)
/* 00C0 */ sw     $t9, 0x60($sp)
/* 00C4 */ sw     $t0, 0x50($sp)
/* 00C8 */ sh     $t1, 0x7C($sp)
/* 00CC */ sw     $t2, 0x68($sp)
/* 00D0 */ addiu  $t3, $zero, 0x100
/* 00D4 */ addiu  $t4, $zero, 0x3
/* 00D8 */ addiu  $t6, $zero, 0x7
/* 00DC */ lui    $at, 0x4348
/* 00E0 */ addiu  $t8, $zero, 0x1
/* 00E4 */ addiu  $t9, $zero, 0xE
/* 00E8 */ addiu  $t0, $zero, 0x100
/* 00EC */ addiu  $t1, $zero, 0x2
/* 00F0 */ addiu  $t2, $zero, 0xE
/* 00F4 */ sw     $t3, 0xC8($sp)
/* 00F8 */ sb     $t4, 0xF6($sp)
/* 00FC */ addiu  $v0, $v0, %lo(data_D4)
/* 0100 */ lw     $a2, GOT_data($gp)
/* 0104 */ mtc1   $at, $f6
/* 0108 */ lw     $t3, 0x3B0($sp)
/* 010C */ lw     $t4, 0x3B4($sp)
/* 0110 */ sh     $t6, 0xAC($sp)
/* 0114 */ sb     $t8, 0xC6($sp)
/* 0118 */ sh     $t9, 0xC4($sp)
/* 011C */ sw     $t0, 0xB0($sp)
/* 0120 */ sb     $t1, 0xDE($sp)
/* 0124 */ sh     $t2, 0xDC($sp)
/* 0128 */ addiu  $a0, $a0, %lo(data_100)
/* 012C */ addiu  $t5, $zero, 0x1
/* 0130 */ addiu  $t7, $zero, 0x4
/* 0134 */ addiu  $t6, $zero, 0x2000
/* 0138 */ addiu  $t8, $zero, 0x7
/* 013C */ addiu  $t9, $zero, 0x4
/* 0140 */ addiu  $t0, $zero, 0x4
/* 0144 */ addiu  $t1, $zero, 0xE
/* 0148 */ addiu  $t2, $zero, 0x100
/* 014C */ sb     $zero, 0x66($sp)
/* 0150 */ sb     $zero, 0x7E($sp)
/* 0154 */ sw     $a0, 0x78($sp)
/* 0158 */ sb     $zero, 0x96($sp)
/* 015C */ sw     $v0, 0x90($sp)
/* 0160 */ swc1   $f0, 0x84($sp)
/* 0164 */ swc1   $f0, 0x88($sp)
/* 0168 */ swc1   $f0, 0x8C($sp)
/* 016C */ sb     $t5, 0xAE($sp)
/* 0170 */ sw     $a0, 0xA8($sp)
/* 0174 */ sw     $t7, 0x98($sp)
/* 0178 */ swc1   $f0, 0xA0($sp)
/* 017C */ swc1   $f0, 0xA4($sp)
/* 0180 */ sw     $v0, 0xC0($sp)
/* 0184 */ swc1   $f0, 0xB4($sp)
/* 0188 */ swc1   $f0, 0xB8($sp)
/* 018C */ sw     $v0, 0xD8($sp)
/* 0190 */ swc1   $f0, 0xCC($sp)
/* 0194 */ swc1   $f0, 0xD0($sp)
/* 0198 */ sh     $t5, 0xF4($sp)
/* 019C */ sw     $zero, 0xF0($sp)
/* 01A0 */ sw     $t6, 0xE0($sp)
/* 01A4 */ swc1   $f0, 0xE4($sp)
/* 01A8 */ swc1   $f0, 0xE8($sp)
/* 01AC */ swc1   $f0, 0xEC($sp)
/* 01B0 */ sb     $t7, 0x10E($sp)
/* 01B4 */ sh     $t8, 0x10C($sp)
/* 01B8 */ sw     $a0, 0x108($sp)
/* 01BC */ sw     $t9, 0xF8($sp)
/* 01C0 */ swc1   $f0, 0xFC($sp)
/* 01C4 */ swc1   $f0, 0x100($sp)
/* 01C8 */ swc1   $f0, 0x104($sp)
/* 01CC */ sb     $t0, 0x126($sp)
/* 01D0 */ sh     $t1, 0x124($sp)
/* 01D4 */ sw     $v0, 0x120($sp)
/* 01D8 */ sw     $t2, 0x110($sp)
/* 01DC */ swc1   $f0, 0x114($sp)
/* 01E0 */ swc1   $f0, 0x118($sp)
/* 01E4 */ sb     $zero, 0x3A8($sp)
/* 01E8 */ swc1   $f0, 0x37C($sp)
/* 01EC */ swc1   $f0, 0x380($sp)
/* 01F0 */ swc1   $f0, 0x384($sp)
/* 01F4 */ swc1   $f0, 0x370($sp)
/* 01F8 */ swc1   $f0, 0x374($sp)
/* 01FC */ swc1   $f0, 0x378($sp)
/* 0200 */ swc1   $f2, 0xBC($sp)
/* 0204 */ swc1   $f2, 0xD4($sp)
/* 0208 */ swc1   $f2, 0x11C($sp)
/* 020C */ swc1   $f12, 0x54($sp)
/* 0210 */ swc1   $f12, 0x5C($sp)
/* 0214 */ swc1   $f14, 0x6C($sp)
/* 0218 */ swc1   $f14, 0x74($sp)
/* 021C */ swc1   $f16, 0x58($sp)
/* 0220 */ swc1   $f4, 0x70($sp)
/* 0224 */ addiu  $a2, $a2, %lo(data_110)
/* 0228 */ swc1   $f6, 0x9C($sp)
/* 022C */ sw     $t3, 0x354($sp)
/* 0230 */ beqz   $a1, .L268
/* 0234 */ sh     $t4, 0x394($sp)
/* 0238 */ mtc1   $a1, $f8
/* 023C */ lui    $at, 0x4F80
/* 0240 */ bgez   $a1, .L254
/* 0244 */ cvt.s.w $f10, $f8
/* 0248 */ mtc1   $at, $f18
/* 024C */ nop
/* 0250 */ add.s  $f10, $f10, $f18
.L254:
/* 0254 */ lw     $at, GOT_ro($gp)
/* 0258 */ lwc1   $f4, %lo(ro_8)($at)
/* 025C */ mul.s  $f6, $f10, $f4
/* 0260 */ b      .L26C
/* 0264 */ swc1   $f6, 0x388($sp)
.L268:
/* 0268 */ swc1   $f16, 0x388($sp)
.L26C:
/* 026C */ lw     $t9, GOT_data($gp)
/* 0270 */ lw     $t0, GOT_data($gp)
/* 0274 */ lw     $t1, GOT_data($gp)
/* 0278 */ addiu  $a1, $zero, 0x3
/* 027C */ sll    $a0, $a1, 1
/* 0280 */ lh     $t9, %lo(data_110)($t9)
/* 0284 */ lh     $t0, %lo(data_110+2)($t0)
/* 0288 */ lh     $t1, %lo(data_114)($t1)
/* 028C */ addu   $v1, $a2, $a0
/* 0290 */ addiu  $t5, $zero, 0x1
/* 0294 */ addiu  $t6, $zero, 0xE
/* 0298 */ sw     $t5, 0x390($sp)
/* 029C */ sb     $t6, 0x3A9($sp)
/* 02A0 */ addiu  $t7, $zero, 0x1E
/* 02A4 */ addiu  $t8, $zero, 0x9
/* 02A8 */ addiu  $t2, $sp, 0x350
/* 02AC */ sw     $zero, 0x38C($sp)
/* 02B0 */ sb     $zero, 0x3AA($sp)
/* 02B4 */ sb     $t7, 0x3AB($sp)
/* 02B8 */ sb     $t8, 0x3AD($sp)
/* 02BC */ addu   $v0, $a0, $t2
/* 02C0 */ sh     $t9, 0x396($sp)
/* 02C4 */ sh     $t0, 0x398($sp)
/* 02C8 */ sh     $t1, 0x39A($sp)
/* 02CC */ lh     $t6, 0x6($v1)
/* 02D0 */ lh     $t5, 0x4($v1)
/* 02D4 */ lh     $t3, 0x0($v1)
/* 02D8 */ lh     $t4, 0x2($v1)
/* 02DC */ lui    $at, 0x400
/* 02E0 */ ori    $at, $at, 0x80
/* 02E4 */ sh     $t6, 0x4C($v0)
/* 02E8 */ sh     $t5, 0x4A($v0)
/* 02EC */ sh     $t3, 0x46($v0)
/* 02F0 */ sh     $t4, 0x48($v0)
/* 02F4 */ or     $v0, $a3, $at
/* 02F8 */ addiu  $t7, $sp, 0x50
/* 02FC */ andi   $t8, $v0, 0x1
/* 0300 */ sw     $t7, 0x350($sp)
/* 0304 */ beqz   $t8, .L380
/* 0308 */ sw     $v0, 0x3A4($sp)
/* 030C */ lw     $t9, 0x354($sp)
/* 0310 */ lwc1   $f8, 0x37C($sp)
/* 0314 */ lw     $t0, 0x3B8($sp)
/* 0318 */ beql   $t9, $zero, .L354
/* 031C */ lwc1   $f6, 0x37C($sp)
/* 0320 */ lwc1   $f18, 0x18($t9)
/* 0324 */ lwc1   $f4, 0x380($sp)
/* 0328 */ add.s  $f10, $f8, $f18
/* 032C */ lwc1   $f18, 0x384($sp)
/* 0330 */ swc1   $f10, 0x37C($sp)
/* 0334 */ lwc1   $f6, 0x1C($t9)
/* 0338 */ add.s  $f8, $f4, $f6
/* 033C */ swc1   $f8, 0x380($sp)
/* 0340 */ lwc1   $f10, 0x20($t9)
/* 0344 */ add.s  $f4, $f18, $f10
/* 0348 */ b      .L380
/* 034C */ swc1   $f4, 0x384($sp)
/* 0350 */ lwc1   $f6, 0x37C($sp)
.L354:
/* 0354 */ lwc1   $f8, 0xC($t0)
/* 0358 */ lwc1   $f10, 0x380($sp)
/* 035C */ add.s  $f18, $f6, $f8
/* 0360 */ lwc1   $f8, 0x384($sp)
/* 0364 */ swc1   $f18, 0x37C($sp)
/* 0368 */ lwc1   $f4, 0x10($t0)
/* 036C */ add.s  $f6, $f10, $f4
/* 0370 */ swc1   $f6, 0x380($sp)
/* 0374 */ lwc1   $f18, 0x14($t0)
/* 0378 */ add.s  $f10, $f8, $f18
/* 037C */ swc1   $f10, 0x384($sp)
.L380:
/* 0380 */ lw     $t4, GOT_gDLL_modgfx($gp)
/* 0384 */ lw     $t2, GOT_data($gp)
/* 0388 */ addiu  $t1, $zero, 0xC
/* 038C */ lw     $t4, 0x0($t4)
/* 0390 */ addiu  $t3, $zero, 0x8E
/* 0394 */ addiu  $t2, $t2, %lo(data_8C)
/* 0398 */ sw     $t2, 0x14($sp)
/* 039C */ sw     $t3, 0x18($sp)
/* 03A0 */ sw     $t1, 0x10($sp)
/* 03A4 */ sw     $zero, 0x1C($sp)
/* 03A8 */ lw     $t5, 0x0($t4)
/* 03AC */ lw     $a3, GOT_data($gp)
/* 03B0 */ addiu  $a0, $sp, 0x350
/* 03B4 */ lw     $t9, 0x8($t5)  # gDLL_modgfx[1]
/* 03B8 */ or     $a1, $zero, $zero
/* 03BC */ addiu  $a2, $zero, 0xE
/* 03C0 */ jalr   $t9
/* 03C4 */ addiu  $a3, $a3, %lo(data_0)
/* 03C8 */ lw     $gp, 0x28($sp)
/* 03CC */ lw     $ra, 0x2C($sp)
/* 03D0 */ addiu  $sp, $sp, 0x3B0
/* 03D4 */ jr     $ra
/* 03D8 */ nop
/* 03DC */ nop

dll_rodata
ro_0:
    .word 0x3EE66666  # 0.45f
ro_4:
    .word 0x3F19999A  # 0.6f
ro_8:
    .word 0x3DCCCCCD  # 0.1f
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
    .word 0xFE0C002A
    .word 0x0000FC9E
    .word 0x000001F4
    .word 0x00340000
    .word 0x00000000
    .word 0x03E8003F
    .word 0x00000000
    .word 0x0BB803E8
    .word 0x0000001F
    .word 0x03620BB8
    .word 0x01F4000B
    .word 0x001F0362
    .word 0x0BB8FE0C
    .word 0x0016001F
    .word 0x00000BB8
    .word 0xFC180020
    .word 0x001FFC9E
    .word 0x0BB8FE0C
    .word 0x002A001F
    .word 0xFC9E0BB8
    .word 0x01F40034
    .word 0x001F0000
    .word 0x0BB803E8
    .word 0x003F001F
data_8C:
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
data_D4:
    .word 0x00000001
    .word 0x00020003
    .word 0x00040005
    .word 0x00060007
    .word 0x00080009
    .word 0x000A000B
    .word 0x000C000D
data_F0:
    .word 0x00000001
    .word 0x00020003
    .word 0x00040005
    .word 0x00060000
data_100:
    .word 0x00070008
    .word 0x0009000A
    .word 0x000B000C
    .word 0x000D0000
data_110:
    .word 0x00000104
data_114:
    .word 0x003C0001
    .word 0x01040000
    .word 0x00000000
