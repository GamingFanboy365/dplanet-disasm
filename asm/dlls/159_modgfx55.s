# DLL 159 (id 0x1037): modgfx55 (effect script for modgfx (DLL 14))
# text 0x3A0, rodata 0x10, data 0x180, bss 0x0
.include "dll.inc"

dll_header 1, 1, 1
dll_ctor   modgfx55_ctor
dll_dtor   modgfx55_dtor
dll_export modgfx55_start  # 0
dll_header_end

dll_got
got_import gDLL_modgfx, 0x10
dll_gp_relocs
    .word modgfx55_start
dll_data_relocs
dll_got_end

dll_text

glabel modgfx55_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel modgfx55_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# blue energy ring: spreads flat to 36 units, then draws in to a tall pillar and fades (200 ticks)
# export 0
glabel modgfx55_start
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ lui    $at, 0x4396
/* 0028 */ mtc1   $at, $f2
/* 002C */ lw     $at, GOT_ro($gp)
/* 0030 */ lw     $v0, GOT_data($gp)
/* 0034 */ addiu  $sp, $sp, -0x3A8
/* 0038 */ lwc1   $f12, %lo(ro_0)($at)
/* 003C */ lui    $at, 0x4110
/* 0040 */ mtc1   $at, $f14
/* 0044 */ lw     $at, GOT_ro($gp)
/* 0048 */ mtc1   $zero, $f0
/* 004C */ sw     $ra, 0x2C($sp)
/* 0050 */ sw     $gp, 0x28($sp)
/* 0054 */ addiu  $t0, $sp, 0x48
/* 0058 */ addiu  $v0, $v0, %lo(data_128)
/* 005C */ lwc1   $f16, %lo(ro_4)($at)
/* 0060 */ lui    $at, 0x4000
/* 0064 */ mtc1   $at, $f4
/* 0068 */ lui    $at, 0x4339
/* 006C */ mtc1   $at, $f6
/* 0070 */ lw     $at, GOT_ro($gp)
/* 0074 */ addiu  $t9, $zero, 0x2
/* 0078 */ sw     $t9, 0x60($sp)
/* 007C */ lwc1   $f8, %lo(ro_8)($at)
/* 0080 */ addiu  $t9, $zero, 0x1
/* 0084 */ addiu  $t1, $zero, 0x12
/* 0088 */ sb     $t9, 0xD6($sp)
/* 008C */ lui    $at, 0x40E0
/* 0090 */ mtc1   $at, $f10
/* 0094 */ addiu  $t9, $zero, 0x3
/* 0098 */ sb     $t9, 0x11E($sp)
/* 009C */ lui    $at, 0x3F80
/* 00A0 */ mtc1   $at, $f18
/* 00A4 */ sh     $t1, 0x8C($sp)
/* 00A8 */ sh     $t1, 0xD4($sp)
/* 00AC */ sh     $t1, 0x11C($sp)
/* 00B0 */ subu   $t9, $t0, $t0
/* 00B4 */ addiu  $t1, $t9, 0xF0
/* 00B8 */ addiu  $at, $zero, 0x18
/* 00BC */ div    $zero, $t1, $at
/* 00C0 */ addiu  $t7, $zero, 0x4
/* 00C4 */ sw     $t7, 0x48($sp)
/* 00C8 */ addiu  $t3, $zero, 0x1
/* 00CC */ sb     $t3, 0xA6($sp)
/* 00D0 */ addiu  $t5, $zero, 0x4
/* 00D4 */ addiu  $t7, $zero, 0x12
/* 00D8 */ addiu  $t4, $zero, 0x12
/* 00DC */ sw     $t5, 0x90($sp)
/* 00E0 */ addiu  $t3, $zero, 0x2
/* 00E4 */ addiu  $t6, $zero, 0x12
/* 00E8 */ sb     $t3, 0xEE($sp)
/* 00EC */ addiu  $t5, $zero, 0x100
/* 00F0 */ sh     $t6, 0x5C($sp)
/* 00F4 */ addiu  $t8, $zero, 0x12
/* 00F8 */ sh     $t7, 0xBC($sp)
/* 00FC */ sh     $t7, 0x104($sp)
/* 0100 */ addiu  $t3, $zero, 0x3
/* 0104 */ sb     $t7, 0x3A1($sp)
/* 0108 */ lw     $t7, GOT_data($gp)
/* 010C */ sh     $t8, 0x74($sp)
/* 0110 */ addiu  $t2, $zero, 0x100
/* 0114 */ sh     $t4, 0xA4($sp)
/* 0118 */ addiu  $t6, $zero, 0x1
/* 011C */ sh     $t4, 0xEC($sp)
/* 0120 */ sw     $t5, 0xD8($sp)
/* 0124 */ sb     $t3, 0x136($sp)
/* 0128 */ sh     $t4, 0x134($sp)
/* 012C */ sw     $t5, 0x120($sp)
/* 0130 */ lw     $t5, GOT_data($gp)
/* 0134 */ lw     $t4, GOT_data($gp)
/* 0138 */ lw     $t3, GOT_data($gp)
/* 013C */ sb     $t6, 0xBE($sp)
/* 0140 */ addiu  $t8, $zero, 0x2
/* 0144 */ sh     $a1, 0x38C($sp)
/* 0148 */ sw     $t2, 0x78($sp)
/* 014C */ sw     $t8, 0xA8($sp)
/* 0150 */ sw     $t2, 0xC0($sp)
/* 0154 */ addiu  $t6, $zero, 0x3
/* 0158 */ sw     $a0, 0x34C($sp)
/* 015C */ lui    $v1, 0x400
/* 0160 */ addiu  $a1, $zero, 0x3
/* 0164 */ sb     $t6, 0x106($sp)
/* 0168 */ addiu  $t8, $zero, 0x4
/* 016C */ addiu  $t2, $zero, 0x2
/* 0170 */ sll    $a0, $a1, 1
/* 0174 */ sw     $v1, 0x39C($sp)
/* 0178 */ addiu  $t7, $t7, %lo(data_160)
/* 017C */ lh     $t5, %lo(data_164)($t5)
/* 0180 */ lh     $t4, %lo(data_160+2)($t4)
/* 0184 */ lh     $t3, %lo(data_160)($t3)
/* 0188 */ sw     $t8, 0xF0($sp)
/* 018C */ sw     $t2, 0x108($sp)
/* 0190 */ addiu  $t6, $zero, 0x1
/* 0194 */ addu   $v1, $a0, $t7
/* 0198 */ sw     $t6, 0x388($sp)
/* 019C */ addiu  $t8, $zero, 0x10
/* 01A0 */ mflo   $t2
/* 01A4 */ sw     $v0, 0x58($sp)
/* 01A8 */ sw     $v0, 0x70($sp)
/* 01AC */ sw     $v0, 0x88($sp)
/* 01B0 */ sw     $v0, 0xA0($sp)
/* 01B4 */ sw     $v0, 0xB8($sp)
/* 01B8 */ sw     $v0, 0xD0($sp)
/* 01BC */ sw     $v0, 0xE8($sp)
/* 01C0 */ sw     $v0, 0x100($sp)
/* 01C4 */ sw     $v0, 0x118($sp)
/* 01C8 */ sw     $v0, 0x130($sp)
/* 01CC */ sb     $t8, 0x3A3($sp)
/* 01D0 */ sb     $t2, 0x3A5($sp)
/* 01D4 */ addiu  $t6, $sp, 0x348
/* 01D8 */ sb     $zero, 0x5E($sp)
/* 01DC */ swc1   $f0, 0x4C($sp)
/* 01E0 */ swc1   $f0, 0x50($sp)
/* 01E4 */ swc1   $f0, 0x54($sp)
/* 01E8 */ sb     $zero, 0x76($sp)
/* 01EC */ swc1   $f12, 0x64($sp)
/* 01F0 */ swc1   $f12, 0x6C($sp)
/* 01F4 */ sb     $zero, 0x8E($sp)
/* 01F8 */ swc1   $f0, 0x7C($sp)
/* 01FC */ swc1   $f0, 0x80($sp)
/* 0200 */ swc1   $f2, 0x84($sp)
/* 0204 */ swc1   $f0, 0x98($sp)
/* 0208 */ swc1   $f0, 0x9C($sp)
/* 020C */ swc1   $f14, 0xAC($sp)
/* 0210 */ swc1   $f14, 0xB4($sp)
/* 0214 */ swc1   $f0, 0xC4($sp)
/* 0218 */ swc1   $f0, 0xC8($sp)
/* 021C */ swc1   $f2, 0xCC($sp)
/* 0220 */ swc1   $f0, 0xDC($sp)
/* 0224 */ swc1   $f0, 0xE0($sp)
/* 0228 */ swc1   $f2, 0xE4($sp)
/* 022C */ swc1   $f0, 0xF4($sp)
/* 0230 */ swc1   $f0, 0xF8($sp)
/* 0234 */ swc1   $f0, 0xFC($sp)
/* 0238 */ swc1   $f16, 0x10C($sp)
/* 023C */ swc1   $f16, 0x114($sp)
/* 0240 */ swc1   $f0, 0x124($sp)
/* 0244 */ swc1   $f0, 0x128($sp)
/* 0248 */ swc1   $f2, 0x12C($sp)
/* 024C */ sb     $zero, 0x3A0($sp)
/* 0250 */ swc1   $f0, 0x374($sp)
/* 0254 */ swc1   $f0, 0x378($sp)
/* 0258 */ swc1   $f0, 0x37C($sp)
/* 025C */ swc1   $f0, 0x368($sp)
/* 0260 */ swc1   $f0, 0x36C($sp)
/* 0264 */ swc1   $f0, 0x370($sp)
/* 0268 */ sw     $zero, 0x384($sp)
/* 026C */ sb     $zero, 0x3A2($sp)
/* 0270 */ addu   $v0, $a0, $t6
/* 0274 */ swc1   $f4, 0x68($sp)
/* 0278 */ swc1   $f6, 0x94($sp)
/* 027C */ swc1   $f8, 0xB0($sp)
/* 0280 */ swc1   $f10, 0x110($sp)
/* 0284 */ swc1   $f18, 0x380($sp)
/* 0288 */ sh     $t5, 0x392($sp)
/* 028C */ sh     $t4, 0x390($sp)
/* 0290 */ sh     $t3, 0x38E($sp)
/* 0294 */ lh     $t2, 0x6($v1)
/* 0298 */ lh     $t8, 0x0($v1)
/* 029C */ lh     $t9, 0x2($v1)
/* 02A0 */ lh     $t1, 0x4($v1)
/* 02A4 */ sh     $t2, 0x4C($v0)
/* 02A8 */ sh     $t8, 0x46($v0)
/* 02AC */ sh     $t9, 0x48($v0)
/* 02B0 */ sh     $t1, 0x4A($v0)
/* 02B4 */ lw     $v1, 0x39C($sp)
/* 02B8 */ sw     $t0, 0x348($sp)
/* 02BC */ addiu  $t5, $zero, 0x10
/* 02C0 */ or     $v1, $v1, $a3
/* 02C4 */ andi   $t3, $v1, 0x1
/* 02C8 */ beqz   $t3, .L340
/* 02CC */ sw     $v1, 0x39C($sp)
/* 02D0 */ lw     $t4, 0x34C($sp)
/* 02D4 */ lwc1   $f4, 0x374($sp)
/* 02D8 */ lwc1   $f18, 0x374($sp)
/* 02DC */ beql   $t4, $zero, .L318
/* 02E0 */ lwc1   $f4, 0xC($a2)
/* 02E4 */ lwc1   $f6, 0x18($t4)
/* 02E8 */ lwc1   $f10, 0x378($sp)
/* 02EC */ add.s  $f8, $f4, $f6
/* 02F0 */ lwc1   $f6, 0x37C($sp)
/* 02F4 */ swc1   $f8, 0x374($sp)
/* 02F8 */ lwc1   $f18, 0x1C($t4)
/* 02FC */ add.s  $f4, $f10, $f18
/* 0300 */ swc1   $f4, 0x378($sp)
/* 0304 */ lwc1   $f8, 0x20($t4)
/* 0308 */ add.s  $f10, $f6, $f8
/* 030C */ b      .L340
/* 0310 */ swc1   $f10, 0x37C($sp)
/* 0314 */ lwc1   $f4, 0xC($a2)
.L318:
/* 0318 */ lwc1   $f8, 0x378($sp)
/* 031C */ add.s  $f6, $f18, $f4
/* 0320 */ lwc1   $f4, 0x37C($sp)
/* 0324 */ swc1   $f6, 0x374($sp)
/* 0328 */ lwc1   $f10, 0x10($a2)
/* 032C */ add.s  $f18, $f8, $f10
/* 0330 */ swc1   $f18, 0x378($sp)
/* 0334 */ lwc1   $f6, 0x14($a2)
/* 0338 */ add.s  $f8, $f4, $f6
/* 033C */ swc1   $f8, 0x37C($sp)
.L340:
/* 0340 */ lw     $t8, GOT_gDLL_modgfx($gp)
/* 0344 */ lw     $t6, GOT_data($gp)
/* 0348 */ addiu  $t7, $zero, 0x2E
/* 034C */ lw     $t8, 0x0($t8)
/* 0350 */ addiu  $t6, $t6, %lo(data_B4)
/* 0354 */ sw     $t6, 0x14($sp)
/* 0358 */ sw     $t7, 0x18($sp)
/* 035C */ sw     $t5, 0x10($sp)
/* 0360 */ sw     $zero, 0x1C($sp)
/* 0364 */ lw     $t9, 0x0($t8)
/* 0368 */ lw     $a3, GOT_data($gp)
/* 036C */ addiu  $a0, $sp, 0x348
/* 0370 */ lw     $t9, 0x8($t9)  # gDLL_modgfx[1]
/* 0374 */ or     $a1, $zero, $zero
/* 0378 */ addiu  $a2, $zero, 0x12
/* 037C */ jalr   $t9
/* 0380 */ addiu  $a3, $a3, %lo(data_0)
/* 0384 */ lw     $gp, 0x28($sp)
/* 0388 */ lw     $ra, 0x2C($sp)
/* 038C */ addiu  $sp, $sp, 0x3A8
/* 0390 */ jr     $ra
/* 0394 */ nop
/* 0398 */ nop
/* 039C */ nop

dll_rodata
ro_0:
    .word 0x3E4CCCCD  # 0.2f
ro_4:
    .word 0x3DCCCCCD  # 0.1f
ro_8:
    .word 0x3E99999A  # 0.3f
    .word 0x00000000

dll_data
data_0:
    .word 0x03E80000
    .word 0x00000000
    .word 0x000002C3
    .word 0x0000FD3D
    .word 0x000F0000
    .word 0x00000000
    .word 0xFC18001F
    .word 0x0000FD3D
    .word 0x0000FD3D
    .word 0x002F0000
    .word 0xFC180000
    .word 0x0000003F
    .word 0x0000FD3D
    .word 0x000002C3
    .word 0x004F0000
    .word 0x00000000
    .word 0x03E8005F
    .word 0x000002C3
    .word 0x000002C3
    .word 0x006F0000
    .word 0x03E80000
    .word 0x0000007F
    .word 0x000003E8
    .word 0x07D00000
    .word 0x0000001F
    .word 0x02C307D0
    .word 0xFD3D000F
    .word 0x001F0000
    .word 0x07D0FC18
    .word 0x001F001F
    .word 0xFD3D07D0
    .word 0xFD3D002F
    .word 0x001FFC18
    .word 0x07D00000
    .word 0x003F001F
    .word 0xFD3D07D0
    .word 0x02C3004F
    .word 0x001F0000
    .word 0x07D003E8
    .word 0x005F001F
    .word 0x02C307D0
    .word 0x02C3006F
    .word 0x001F03E8
    .word 0x07D00000
    .word 0x007F001F
data_B4:
    .word 0x00000001
    .word 0x000A0000
    .word 0x000A0009
    .word 0x00010002
    .word 0x000B0001
    .word 0x000B000A
    .word 0x00020003
    .word 0x000C0002
    .word 0x000C000B
    .word 0x00030004
    .word 0x000D0003
    .word 0x000D000C
    .word 0x00040005
    .word 0x000E0004
    .word 0x000E000D
    .word 0x00050006
    .word 0x000F0005
    .word 0x000F000E
    .word 0x00060007
    .word 0x00100006
    .word 0x0010000F
    .word 0x00070008
    .word 0x00110007
    .word 0x00110010
    .word 0x00000001
    .word 0x00020003
    .word 0x00040005
    .word 0x00060007
    .word 0x00080000
data_128:
    .word 0x00000001
    .word 0x00020003
    .word 0x00040005
    .word 0x00060007
    .word 0x00080009
    .word 0x000A000B
    .word 0x000C000D
    .word 0x000E000F
    .word 0x00100011
    .word 0x0009000A
    .word 0x000B000C
    .word 0x000D000E
    .word 0x000F0010
    .word 0x00110000
data_160:
    .word 0x00000032
data_164:
    .word 0x00000064
    .word 0x00000032
    .word 0x00000000
    .word 0x0032FA32
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
