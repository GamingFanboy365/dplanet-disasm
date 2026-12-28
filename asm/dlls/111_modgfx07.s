# DLL 111 (id 0x1007): modgfx07 (effect script for modgfx (DLL 14))
# text 0x410, rodata 0x10, data 0x120, bss 0x0
.include "dll.inc"

dll_header 1, 1, 1
dll_ctor   modgfx07_ctor
dll_dtor   modgfx07_dtor
dll_export modgfx07_start  # 0
dll_header_end

dll_got
got_import gDLL_modgfx, 0x10
dll_gp_relocs
    .word modgfx07_start
dll_data_relocs
dll_got_end

dll_text

glabel modgfx07_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel modgfx07_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# six-sided column of smoke texture, 60 high, 190 ticks; its 13 steps never run (step count stored as 0)
# export 0
glabel modgfx07_start
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ lui    $at, 0x3F80
/* 0028 */ mtc1   $at, $f2
/* 002C */ lui    $at, 0x437F
/* 0030 */ mtc1   $at, $f12
/* 0034 */ lw     $at, GOT_ro($gp)
/* 0038 */ lw     $v0, GOT_data($gp)
/* 003C */ lw     $v1, GOT_data($gp)
/* 0040 */ lwc1   $f14, %lo(ro_0)($at)
/* 0044 */ lw     $at, GOT_ro($gp)
/* 0048 */ addiu  $sp, $sp, -0x3A8
/* 004C */ mtc1   $zero, $f0
/* 0050 */ lwc1   $f16, %lo(ro_4)($at)
/* 0054 */ lui    $at, 0x42E6
/* 0058 */ mtc1   $at, $f18
/* 005C */ sw     $ra, 0x2C($sp)
/* 0060 */ sw     $gp, 0x28($sp)
/* 0064 */ lui    $t0, 0x8
/* 0068 */ addiu  $v0, $v0, %lo(data_100)
/* 006C */ addiu  $v1, $v1, %lo(data_F0)
/* 0070 */ addiu  $t5, $zero, 0x7
/* 0074 */ addiu  $t1, $zero, 0x7
/* 0078 */ addiu  $t2, $zero, 0x4
/* 007C */ addiu  $t3, $zero, 0x7
/* 0080 */ sh     $t5, 0xBC($sp)
/* 0084 */ lui    $at, 0xBF80
/* 0088 */ mtc1   $at, $f4
/* 008C */ lui    $t9, 0x1
/* 0090 */ sh     $t1, 0x8C($sp)
/* 0094 */ sw     $t2, 0x78($sp)
/* 0098 */ sh     $t3, 0xA4($sp)
/* 009C */ addiu  $t5, $zero, 0x1
/* 00A0 */ sw     $t9, 0x60($sp)
/* 00A4 */ lui    $at, 0x4320
/* 00A8 */ addiu  $t1, $zero, 0x8
/* 00AC */ addiu  $t2, $zero, 0x1
/* 00B0 */ ori    $t3, $zero, 0x8000
/* 00B4 */ sb     $t5, 0x136($sp)
/* 00B8 */ mtc1   $at, $f6
/* 00BC */ addiu  $t9, $zero, 0x7
/* 00C0 */ sw     $t1, 0xD8($sp)
/* 00C4 */ sh     $t2, 0x104($sp)
/* 00C8 */ sw     $t3, 0xF0($sp)
/* 00CC */ addiu  $t5, $zero, 0x2
/* 00D0 */ lui    $t7, 0x80
/* 00D4 */ sh     $t9, 0xEC($sp)
/* 00D8 */ lui    $at, 0xC302
/* 00DC */ addiu  $t1, $zero, 0x4000
/* 00E0 */ addiu  $t2, $zero, 0x2
/* 00E4 */ addiu  $t3, $zero, 0x7
/* 00E8 */ sb     $t5, 0x17E($sp)
/* 00EC */ mtc1   $at, $f8
/* 00F0 */ lw     $t9, GOT_data($gp)
/* 00F4 */ lw     $t5, GOT_data($gp)
/* 00F8 */ addiu  $t6, $zero, 0x32
/* 00FC */ sw     $t7, 0x48($sp)
/* 0100 */ addiu  $t8, $zero, 0x9B
/* 0104 */ addiu  $t4, $zero, 0x2
/* 0108 */ sw     $t1, 0x138($sp)
/* 010C */ sb     $t2, 0x166($sp)
/* 0110 */ sh     $t3, 0x164($sp)
/* 0114 */ lw     $t3, GOT_data($gp)
/* 0118 */ lw     $t2, GOT_data($gp)
/* 011C */ lw     $t1, GOT_data($gp)
/* 0120 */ sh     $t6, 0x5C($sp)
/* 0124 */ sh     $t8, 0x74($sp)
/* 0128 */ sw     $t4, 0x90($sp)
/* 012C */ addiu  $t7, $zero, 0x7
/* 0130 */ lui    $at, 0xC080
/* 0134 */ sh     $a1, 0x38C($sp)
/* 0138 */ mtc1   $at, $f10
/* 013C */ addiu  $t6, $zero, 0x2
/* 0140 */ sh     $t7, 0xD4($sp)
/* 0144 */ addiu  $t8, $zero, 0x8
/* 0148 */ addiu  $t4, $zero, 0x1
/* 014C */ sw     $a0, 0x34C($sp)
/* 0150 */ addiu  $a1, $zero, 0x3
/* 0154 */ sw     $v1, 0xA0($sp)
/* 0158 */ sw     $t6, 0xA8($sp)
/* 015C */ sw     $v1, 0xD0($sp)
/* 0160 */ sw     $t8, 0xC0($sp)
/* 0164 */ sh     $t4, 0x11C($sp)
/* 0168 */ addiu  $t7, $zero, 0x2
/* 016C */ sw     $v1, 0x160($sp)
/* 0170 */ lui    $at, 0x42B4
/* 0174 */ sll    $a0, $a1, 1
/* 0178 */ swc1   $f4, 0xB0($sp)
/* 017C */ addiu  $t9, $t9, %lo(data_D4)
/* 0180 */ addiu  $t5, $t5, %lo(data_110)
/* 0184 */ mtc1   $at, $f4
/* 0188 */ lh     $t3, %lo(data_114)($t3)
/* 018C */ lh     $t2, %lo(data_110+2)($t2)
/* 0190 */ lh     $t1, %lo(data_110)($t1)
/* 0194 */ addiu  $t6, $zero, 0x1
/* 0198 */ sb     $t7, 0x14E($sp)
/* 019C */ addiu  $t8, $zero, 0xE
/* 01A0 */ sw     $t9, 0x148($sp)
/* 01A4 */ addiu  $t4, $zero, 0x4
/* 01A8 */ addu   $v1, $a0, $t5
/* 01AC */ sw     $t4, 0x150($sp)
/* 01B0 */ addiu  $t7, $zero, 0x1
/* 01B4 */ addiu  $t9, $zero, 0x10
/* 01B8 */ sw     $v0, 0x88($sp)
/* 01BC */ sw     $v0, 0xB8($sp)
/* 01C0 */ sw     $v0, 0xE8($sp)
/* 01C4 */ sh     $t6, 0x134($sp)
/* 01C8 */ sh     $t8, 0x14C($sp)
/* 01CC */ sh     $t6, 0x17C($sp)
/* 01D0 */ sw     $t7, 0x388($sp)
/* 01D4 */ sb     $t8, 0x3A1($sp)
/* 01D8 */ sb     $t9, 0x3A3($sp)
/* 01DC */ addiu  $t4, $sp, 0x348
/* 01E0 */ sb     $zero, 0x5E($sp)
/* 01E4 */ sw     $zero, 0x58($sp)
/* 01E8 */ swc1   $f2, 0x4C($sp)
/* 01EC */ swc1   $f0, 0x50($sp)
/* 01F0 */ swc1   $f0, 0x54($sp)
/* 01F4 */ sb     $zero, 0x76($sp)
/* 01F8 */ sw     $zero, 0x70($sp)
/* 01FC */ swc1   $f0, 0x64($sp)
/* 0200 */ swc1   $f0, 0x68($sp)
/* 0204 */ swc1   $f0, 0x6C($sp)
/* 0208 */ sb     $zero, 0x8E($sp)
/* 020C */ swc1   $f0, 0x7C($sp)
/* 0210 */ swc1   $f0, 0x80($sp)
/* 0214 */ swc1   $f0, 0x84($sp)
/* 0218 */ sb     $zero, 0xA6($sp)
/* 021C */ swc1   $f14, 0x94($sp)
/* 0220 */ swc1   $f2, 0x98($sp)
/* 0224 */ swc1   $f14, 0x9C($sp)
/* 0228 */ sb     $zero, 0xBE($sp)
/* 022C */ swc1   $f16, 0xAC($sp)
/* 0230 */ swc1   $f16, 0xB4($sp)
/* 0234 */ sb     $zero, 0xD6($sp)
/* 0238 */ swc1   $f0, 0xC4($sp)
/* 023C */ swc1   $f18, 0xCC($sp)
/* 0240 */ sb     $zero, 0xEE($sp)
/* 0244 */ swc1   $f12, 0xDC($sp)
/* 0248 */ swc1   $f12, 0xE0($sp)
/* 024C */ swc1   $f18, 0xE4($sp)
/* 0250 */ sb     $zero, 0x106($sp)
/* 0254 */ sw     $zero, 0x100($sp)
/* 0258 */ swc1   $f0, 0xF4($sp)
/* 025C */ swc1   $f12, 0xF8($sp)
/* 0260 */ swc1   $f0, 0xFC($sp)
/* 0264 */ sb     $zero, 0x11E($sp)
/* 0268 */ sw     $zero, 0x118($sp)
/* 026C */ sw     $t0, 0x108($sp)
/* 0270 */ swc1   $f0, 0x10C($sp)
/* 0274 */ swc1   $f0, 0x114($sp)
/* 0278 */ sw     $zero, 0x130($sp)
/* 027C */ sw     $t0, 0x120($sp)
/* 0280 */ swc1   $f0, 0x124($sp)
/* 0284 */ swc1   $f0, 0x128($sp)
/* 0288 */ swc1   $f0, 0x12C($sp)
/* 028C */ swc1   $f0, 0x13C($sp)
/* 0290 */ swc1   $f0, 0x144($sp)
/* 0294 */ swc1   $f0, 0x154($sp)
/* 0298 */ swc1   $f0, 0x158($sp)
/* 029C */ swc1   $f0, 0x15C($sp)
/* 02A0 */ sw     $zero, 0x178($sp)
/* 02A4 */ sw     $t0, 0x168($sp)
/* 02A8 */ swc1   $f0, 0x16C($sp)
/* 02AC */ swc1   $f0, 0x174($sp)
/* 02B0 */ sb     $zero, 0x3A0($sp)
/* 02B4 */ swc1   $f0, 0x374($sp)
/* 02B8 */ swc1   $f0, 0x378($sp)
/* 02BC */ swc1   $f0, 0x37C($sp)
/* 02C0 */ swc1   $f0, 0x368($sp)
/* 02C4 */ swc1   $f0, 0x36C($sp)
/* 02C8 */ swc1   $f0, 0x370($sp)
/* 02CC */ swc1   $f2, 0x380($sp)
/* 02D0 */ sw     $zero, 0x384($sp)
/* 02D4 */ sb     $zero, 0x3A2($sp)
/* 02D8 */ sb     $zero, 0x3A5($sp)
/* 02DC */ addu   $v0, $a0, $t4
/* 02E0 */ swc1   $f6, 0xC8($sp)
/* 02E4 */ swc1   $f8, 0x110($sp)
/* 02E8 */ swc1   $f10, 0x140($sp)
/* 02EC */ swc1   $f4, 0x170($sp)
/* 02F0 */ sh     $t3, 0x392($sp)
/* 02F4 */ sh     $t2, 0x390($sp)
/* 02F8 */ sh     $t1, 0x38E($sp)
/* 02FC */ lh     $t9, 0x6($v1)
/* 0300 */ lh     $t8, 0x4($v1)
/* 0304 */ lh     $t7, 0x2($v1)
/* 0308 */ lh     $t6, 0x0($v1)
/* 030C */ lui    $at, 0x400
/* 0310 */ ori    $at, $at, 0x2
/* 0314 */ sh     $t9, 0x4C($v0)
/* 0318 */ sh     $t8, 0x4A($v0)
/* 031C */ sh     $t7, 0x48($v0)
/* 0320 */ sh     $t6, 0x46($v0)
/* 0324 */ or     $v0, $a3, $at
/* 0328 */ addiu  $t1, $sp, 0x48
/* 032C */ andi   $t2, $v0, 0x1
/* 0330 */ sw     $t1, 0x348($sp)
/* 0334 */ beqz   $t2, .L3AC
/* 0338 */ sw     $v0, 0x39C($sp)
/* 033C */ lw     $t3, 0x34C($sp)
/* 0340 */ lwc1   $f6, 0x374($sp)
/* 0344 */ lwc1   $f8, 0x374($sp)
/* 0348 */ beql   $t3, $zero, .L384
/* 034C */ lwc1   $f10, 0xC($a2)
/* 0350 */ lwc1   $f8, 0x18($t3)
/* 0354 */ lwc1   $f4, 0x378($sp)
/* 0358 */ add.s  $f10, $f6, $f8
/* 035C */ swc1   $f10, 0x374($sp)
/* 0360 */ lwc1   $f6, 0x1C($t3)
/* 0364 */ lwc1   $f10, 0x37C($sp)
/* 0368 */ add.s  $f8, $f4, $f6
/* 036C */ swc1   $f8, 0x378($sp)
/* 0370 */ lwc1   $f4, 0x20($t3)
/* 0374 */ add.s  $f6, $f10, $f4
/* 0378 */ b      .L3AC
/* 037C */ swc1   $f6, 0x37C($sp)
/* 0380 */ lwc1   $f10, 0xC($a2)
.L384:
/* 0384 */ lwc1   $f6, 0x378($sp)
/* 0388 */ add.s  $f4, $f8, $f10
/* 038C */ swc1   $f4, 0x374($sp)
/* 0390 */ lwc1   $f8, 0x10($a2)
/* 0394 */ lwc1   $f4, 0x37C($sp)
/* 0398 */ add.s  $f10, $f6, $f8
/* 039C */ swc1   $f10, 0x378($sp)
/* 03A0 */ lwc1   $f6, 0x14($a2)
/* 03A4 */ add.s  $f8, $f4, $f6
/* 03A8 */ swc1   $f8, 0x37C($sp)
.L3AC:
/* 03AC */ lw     $t7, GOT_gDLL_modgfx($gp)
/* 03B0 */ lw     $t5, GOT_data($gp)
/* 03B4 */ addiu  $t4, $zero, 0xC
/* 03B8 */ lw     $t7, 0x0($t7)
/* 03BC */ addiu  $t6, $zero, 0x48
/* 03C0 */ addiu  $t5, $t5, %lo(data_8C)
/* 03C4 */ sw     $t5, 0x14($sp)
/* 03C8 */ sw     $t6, 0x18($sp)
/* 03CC */ sw     $t4, 0x10($sp)
/* 03D0 */ sw     $zero, 0x1C($sp)
/* 03D4 */ lw     $t8, 0x0($t7)
/* 03D8 */ lw     $a3, GOT_data($gp)
/* 03DC */ addiu  $a0, $sp, 0x348
/* 03E0 */ lw     $t9, 0x8($t8)  # gDLL_modgfx[1]
/* 03E4 */ or     $a1, $zero, $zero
/* 03E8 */ addiu  $a2, $zero, 0xE
/* 03EC */ jalr   $t9
/* 03F0 */ addiu  $a3, $a3, %lo(data_0)
/* 03F4 */ lw     $gp, 0x28($sp)
/* 03F8 */ lw     $ra, 0x2C($sp)
/* 03FC */ addiu  $sp, $sp, 0x3A8
/* 0400 */ jr     $ra
/* 0404 */ nop
/* 0408 */ nop
/* 040C */ nop

dll_rodata
ro_0:
    .word 0x3F333333  # 0.7f
ro_4:
    .word 0x3F99999A  # 1.2f
    .word 0x00000000
    .word 0x00000000

dll_data
data_0:
    .word 0x00000000
    .word 0x03E80000
    .word 0x00000362
    .word 0x000001F4
    .word 0x001F0000
    .word 0x03620000
    .word 0xFE0C003F
    .word 0x00000000
    .word 0x0000FC18
    .word 0x005F0000
    .word 0xFC9E0000
    .word 0xFE0C007F
    .word 0x0000FC9E
    .word 0x000001F4
    .word 0x009F0000
    .word 0x00000000
    .word 0x03E800BF
    .word 0x00000000
    .word 0x177003E8
    .word 0x0000003F
    .word 0x03621770
    .word 0x01F4001F
    .word 0x003F0362
    .word 0x1770FE0C
    .word 0x003F003F
    .word 0x00001770
    .word 0xFC18005F
    .word 0x003FFC9E
    .word 0x1770FE0C
    .word 0x007F003F
    .word 0xFC9E1770
    .word 0x01F4009F
    .word 0x003F0000
    .word 0x177003E8
    .word 0x00BF003F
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
    .word 0x00000014
data_114:
    .word 0x00AA0000
    .word 0x00000000
    .word 0x00000000
