# DLL 122 (id 0x1012): modgfx18 (effect script for modgfx (DLL 14))
# text 0x440, rodata 0x10, data 0x180, bss 0x0
.include "dll.inc"

dll_header 1, 1, 1
dll_ctor   modgfx18_ctor
dll_dtor   modgfx18_dtor
dll_export modgfx18_start  # 0
dll_header_end

dll_got
got_import gDLL_modgfx, 0x10
dll_gp_relocs
    .word modgfx18_start
dll_data_relocs
dll_got_end

dll_text

glabel modgfx18_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel modgfx18_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# shrine: blue pillar that flattens into a wide low spiked ring, turns until modgfxFinish, then shrinks
# export 0
glabel modgfx18_start
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ lw     $at, GOT_ro($gp)
/* 0028 */ lw     $v0, GOT_data($gp)
/* 002C */ addiu  $sp, $sp, -0x3A8
/* 0030 */ lwc1   $f2, %lo(ro_0)($at)
/* 0034 */ lui    $at, 0x4170
/* 0038 */ mtc1   $at, $f12
/* 003C */ lw     $at, GOT_ro($gp)
/* 0040 */ mtc1   $zero, $f0
/* 0044 */ sw     $ra, 0x2C($sp)
/* 0048 */ sw     $gp, 0x28($sp)
/* 004C */ addiu  $t0, $sp, 0x48
/* 0050 */ addiu  $v0, $v0, %lo(data_128)
/* 0054 */ lwc1   $f14, %lo(ro_4)($at)
/* 0058 */ addiu  $t6, $zero, 0x12
/* 005C */ sh     $t6, 0x5C($sp)
/* 0060 */ lw     $t6, GOT_data($gp)
/* 0064 */ sll    $t5, $a1, 2
/* 0068 */ addiu  $t7, $zero, 0x4
/* 006C */ subu   $t5, $t5, $a1
/* 0070 */ addiu  $t6, $t6, %lo(data_170)
/* 0074 */ sw     $t7, 0x48($sp)
/* 0078 */ addu   $v1, $t5, $t6
/* 007C */ lbu    $t7, 0x0($v1)
/* 0080 */ lw     $t3, GOT_data($gp)
/* 0084 */ lui    $at, 0x4080
/* 0088 */ mtc1   $at, $f4
/* 008C */ mtc1   $t7, $f6
/* 0090 */ addiu  $t8, $zero, 0x12
/* 0094 */ addiu  $t9, $zero, 0x2
/* 0098 */ addiu  $t2, $zero, 0x9
/* 009C */ addiu  $t4, $zero, 0x8
/* 00A0 */ addiu  $t3, $t3, %lo(data_114)
/* 00A4 */ sb     $zero, 0x5E($sp)
/* 00A8 */ sw     $v0, 0x58($sp)
/* 00AC */ swc1   $f0, 0x4C($sp)
/* 00B0 */ swc1   $f0, 0x50($sp)
/* 00B4 */ swc1   $f0, 0x54($sp)
/* 00B8 */ sb     $zero, 0x76($sp)
/* 00BC */ sh     $t8, 0x74($sp)
/* 00C0 */ sw     $v0, 0x70($sp)
/* 00C4 */ sw     $t9, 0x60($sp)
/* 00C8 */ swc1   $f2, 0x64($sp)
/* 00CC */ swc1   $f2, 0x6C($sp)
/* 00D0 */ sb     $zero, 0x8E($sp)
/* 00D4 */ sh     $t2, 0x8C($sp)
/* 00D8 */ sw     $t3, 0x88($sp)
/* 00DC */ sw     $t4, 0x78($sp)
/* 00E0 */ swc1   $f4, 0x68($sp)
/* 00E4 */ bgez   $t7, .LFC
/* 00E8 */ cvt.s.w $f8, $f6
/* 00EC */ lui    $at, 0x4F80
/* 00F0 */ mtc1   $at, $f10
/* 00F4 */ nop
/* 00F8 */ add.s  $f8, $f8, $f10
.LFC:
/* 00FC */ lbu    $t8, 0x1($v1)
/* 0100 */ swc1   $f8, 0x7C($sp)
/* 0104 */ addiu  $t2, $zero, 0x1
/* 0108 */ mtc1   $t8, $f16
/* 010C */ addiu  $t3, $zero, 0x12
/* 0110 */ bgez   $t8, .L128
/* 0114 */ cvt.s.w $f18, $f16
/* 0118 */ lui    $at, 0x4F80
/* 011C */ mtc1   $at, $f4
/* 0120 */ nop
/* 0124 */ add.s  $f18, $f18, $f4
.L128:
/* 0128 */ lbu    $t9, 0x2($v1)
/* 012C */ swc1   $f18, 0x80($sp)
/* 0130 */ addiu  $t4, $zero, 0x4
/* 0134 */ mtc1   $t9, $f6
/* 0138 */ addiu  $t5, $zero, 0x1
/* 013C */ bgez   $t9, .L154
/* 0140 */ cvt.s.w $f10, $f6
/* 0144 */ lui    $at, 0x4F80
/* 0148 */ mtc1   $at, $f8
/* 014C */ nop
/* 0150 */ add.s  $f10, $f10, $f8
.L154:
/* 0154 */ lui    $at, 0x42AA
/* 0158 */ mtc1   $at, $f16
/* 015C */ lw     $at, GOT_ro($gp)
/* 0160 */ sb     $t2, 0xA6($sp)
/* 0164 */ sh     $t3, 0xA4($sp)
/* 0168 */ lwc1   $f4, %lo(ro_8)($at)
/* 016C */ lui    $at, 0x41F0
/* 0170 */ mtc1   $at, $f18
/* 0174 */ addiu  $t2, $zero, 0x100
/* 0178 */ sw     $t2, 0xC0($sp)
/* 017C */ addiu  $t3, $zero, 0x4
/* 0180 */ lui    $at, 0x4120
/* 0184 */ mtc1   $at, $f6
/* 0188 */ sb     $t3, 0xEE($sp)
/* 018C */ addiu  $t2, $zero, 0x12
/* 0190 */ sh     $t2, 0x11C($sp)
/* 0194 */ addiu  $t3, $zero, 0x2
/* 0198 */ lui    $at, 0x3F80
/* 019C */ mtc1   $at, $f8
/* 01A0 */ sw     $t3, 0x108($sp)
/* 01A4 */ subu   $t2, $t0, $t0
/* 01A8 */ addiu  $t3, $t2, 0xF0
/* 01AC */ addiu  $at, $zero, 0x18
/* 01B0 */ div    $zero, $t3, $at
/* 01B4 */ addiu  $t9, $zero, 0x12
/* 01B8 */ sb     $t5, 0xBE($sp)
/* 01BC */ addiu  $t6, $zero, 0x12
/* 01C0 */ addiu  $t7, $zero, 0x2
/* 01C4 */ sh     $t9, 0xD4($sp)
/* 01C8 */ sh     $t6, 0xBC($sp)
/* 01CC */ sw     $t7, 0xA8($sp)
/* 01D0 */ addiu  $t5, $zero, 0x2000
/* 01D4 */ addiu  $t9, $zero, 0x5
/* 01D8 */ sw     $t4, 0x90($sp)
/* 01DC */ addiu  $t8, $zero, 0x3
/* 01E0 */ sw     $t5, 0xD8($sp)
/* 01E4 */ addiu  $t6, $zero, 0x5
/* 01E8 */ addiu  $t7, $zero, 0x12
/* 01EC */ sb     $t9, 0x11E($sp)
/* 01F0 */ sb     $t8, 0xD6($sp)
/* 01F4 */ addiu  $t4, $zero, 0x2
/* 01F8 */ sb     $t6, 0x106($sp)
/* 01FC */ sh     $t7, 0x104($sp)
/* 0200 */ addiu  $t5, $zero, 0xB2
/* 0204 */ addiu  $t9, $zero, 0x10
/* 0208 */ sh     $t4, 0xEC($sp)
/* 020C */ addiu  $t8, $zero, 0x4
/* 0210 */ sh     $t5, 0x134($sp)
/* 0214 */ lui    $t6, 0x1
/* 0218 */ addiu  $t7, $zero, 0x1
/* 021C */ sb     $t9, 0x3A3($sp)
/* 0220 */ lw     $t9, GOT_data($gp)
/* 0224 */ lw     $t5, GOT_data($gp)
/* 0228 */ sw     $t8, 0xF0($sp)
/* 022C */ addiu  $t4, $zero, 0x5
/* 0230 */ sw     $t6, 0x120($sp)
/* 0234 */ sw     $t7, 0x388($sp)
/* 0238 */ lw     $t7, GOT_data($gp)
/* 023C */ lw     $t6, GOT_data($gp)
/* 0240 */ sb     $t4, 0x136($sp)
/* 0244 */ sh     $a1, 0x38C($sp)
/* 0248 */ addiu  $t8, $zero, 0x12
/* 024C */ sw     $v0, 0xA0($sp)
/* 0250 */ sw     $v0, 0xB8($sp)
/* 0254 */ sw     $v0, 0xD0($sp)
/* 0258 */ sw     $v0, 0x100($sp)
/* 025C */ sw     $v0, 0x118($sp)
/* 0260 */ sw     $a0, 0x34C($sp)
/* 0264 */ sb     $t8, 0x3A1($sp)
/* 0268 */ mflo   $t4
/* 026C */ addiu  $a1, $zero, 0x3
/* 0270 */ lh     $t5, %lo(data_160)($t5)
/* 0274 */ swc1   $f10, 0x84($sp)
/* 0278 */ swc1   $f0, 0x98($sp)
/* 027C */ swc1   $f0, 0x9C($sp)
/* 0280 */ swc1   $f12, 0xAC($sp)
/* 0284 */ swc1   $f12, 0xB4($sp)
/* 0288 */ swc1   $f0, 0xC4($sp)
/* 028C */ swc1   $f0, 0xC8($sp)
/* 0290 */ sw     $zero, 0xE8($sp)
/* 0294 */ swc1   $f0, 0xDC($sp)
/* 0298 */ swc1   $f0, 0xE0($sp)
/* 029C */ swc1   $f0, 0xE4($sp)
/* 02A0 */ swc1   $f0, 0xF4($sp)
/* 02A4 */ swc1   $f0, 0xF8($sp)
/* 02A8 */ swc1   $f0, 0xFC($sp)
/* 02AC */ swc1   $f14, 0x10C($sp)
/* 02B0 */ swc1   $f14, 0x114($sp)
/* 02B4 */ sw     $zero, 0x130($sp)
/* 02B8 */ swc1   $f0, 0x124($sp)
/* 02BC */ swc1   $f0, 0x128($sp)
/* 02C0 */ swc1   $f0, 0x12C($sp)
/* 02C4 */ sb     $zero, 0x3A0($sp)
/* 02C8 */ swc1   $f0, 0x374($sp)
/* 02CC */ swc1   $f0, 0x378($sp)
/* 02D0 */ swc1   $f0, 0x37C($sp)
/* 02D4 */ swc1   $f0, 0x368($sp)
/* 02D8 */ swc1   $f0, 0x36C($sp)
/* 02DC */ swc1   $f0, 0x370($sp)
/* 02E0 */ sw     $zero, 0x384($sp)
/* 02E4 */ sb     $zero, 0x3A2($sp)
/* 02E8 */ sb     $t4, 0x3A5($sp)
/* 02EC */ sll    $a0, $a1, 1
/* 02F0 */ swc1   $f16, 0x94($sp)
/* 02F4 */ swc1   $f4, 0xB0($sp)
/* 02F8 */ swc1   $f18, 0xCC($sp)
/* 02FC */ swc1   $f6, 0x110($sp)
/* 0300 */ swc1   $f8, 0x380($sp)
/* 0304 */ addiu  $t9, $t9, %lo(data_160)
/* 0308 */ lh     $t7, %lo(data_164)($t7)
/* 030C */ lh     $t6, %lo(data_160+2)($t6)
/* 0310 */ addu   $v1, $a0, $t9
/* 0314 */ lui    $t1, 0x500
/* 0318 */ ori    $t1, $t1, 0x4
/* 031C */ addiu  $t8, $sp, 0x348
/* 0320 */ sh     $t5, 0x38E($sp)
/* 0324 */ addu   $v0, $a0, $t8
/* 0328 */ sw     $t1, 0x39C($sp)
/* 032C */ sh     $t7, 0x392($sp)
/* 0330 */ sh     $t6, 0x390($sp)
/* 0334 */ lh     $t5, 0x6($v1)
/* 0338 */ lh     $t2, 0x0($v1)
/* 033C */ lh     $t3, 0x2($v1)
/* 0340 */ lh     $t4, 0x4($v1)
/* 0344 */ sh     $t5, 0x4C($v0)
/* 0348 */ sh     $t2, 0x46($v0)
/* 034C */ sh     $t3, 0x48($v0)
/* 0350 */ sh     $t4, 0x4A($v0)
/* 0354 */ lw     $t1, 0x39C($sp)
/* 0358 */ sw     $t0, 0x348($sp)
/* 035C */ addiu  $t8, $zero, 0x10
/* 0360 */ or     $t1, $t1, $a3
/* 0364 */ andi   $t6, $t1, 0x1
/* 0368 */ beqz   $t6, .L3E0
/* 036C */ sw     $t1, 0x39C($sp)
/* 0370 */ lw     $t7, 0x34C($sp)
/* 0374 */ lwc1   $f10, 0x374($sp)
/* 0378 */ lwc1   $f18, 0x374($sp)
/* 037C */ beql   $t7, $zero, .L3B8
/* 0380 */ lwc1   $f6, 0xC($a2)
/* 0384 */ lwc1   $f16, 0x18($t7)
/* 0388 */ lwc1   $f18, 0x378($sp)
/* 038C */ add.s  $f4, $f10, $f16
/* 0390 */ lwc1   $f10, 0x37C($sp)
/* 0394 */ swc1   $f4, 0x374($sp)
/* 0398 */ lwc1   $f6, 0x1C($t7)
/* 039C */ add.s  $f8, $f18, $f6
/* 03A0 */ swc1   $f8, 0x378($sp)
/* 03A4 */ lwc1   $f16, 0x20($t7)
/* 03A8 */ add.s  $f4, $f10, $f16
/* 03AC */ b      .L3E0
/* 03B0 */ swc1   $f4, 0x37C($sp)
/* 03B4 */ lwc1   $f6, 0xC($a2)
.L3B8:
/* 03B8 */ lwc1   $f10, 0x378($sp)
/* 03BC */ add.s  $f8, $f18, $f6
/* 03C0 */ lwc1   $f18, 0x37C($sp)
/* 03C4 */ swc1   $f8, 0x374($sp)
/* 03C8 */ lwc1   $f16, 0x10($a2)
/* 03CC */ add.s  $f4, $f10, $f16
/* 03D0 */ swc1   $f4, 0x378($sp)
/* 03D4 */ lwc1   $f6, 0x14($a2)
/* 03D8 */ add.s  $f8, $f18, $f6
/* 03DC */ swc1   $f8, 0x37C($sp)
.L3E0:
/* 03E0 */ lw     $t3, GOT_gDLL_modgfx($gp)
/* 03E4 */ lw     $t9, GOT_data($gp)
/* 03E8 */ addiu  $t2, $zero, 0x3E
/* 03EC */ lw     $t3, 0x0($t3)
/* 03F0 */ addiu  $t9, $t9, %lo(data_B4)
/* 03F4 */ sw     $t9, 0x14($sp)
/* 03F8 */ sw     $t2, 0x18($sp)
/* 03FC */ sw     $t8, 0x10($sp)
/* 0400 */ sw     $zero, 0x1C($sp)
/* 0404 */ lw     $t4, 0x0($t3)
/* 0408 */ lw     $a3, GOT_data($gp)
/* 040C */ addiu  $a0, $sp, 0x348
/* 0410 */ lw     $t9, 0x8($t4)  # gDLL_modgfx[1]
/* 0414 */ or     $a1, $zero, $zero
/* 0418 */ addiu  $a2, $zero, 0x12
/* 041C */ jalr   $t9
/* 0420 */ addiu  $a3, $a3, %lo(data_0)
/* 0424 */ lw     $gp, 0x28($sp)
/* 0428 */ lw     $ra, 0x2C($sp)
/* 042C */ addiu  $sp, $sp, 0x3A8
/* 0430 */ jr     $ra
/* 0434 */ nop
/* 0438 */ nop
/* 043C */ nop

dll_rodata
ro_0:
    .word 0x3E4CCCCD  # 0.2f
ro_4:
    .word 0x3DCCCCCD  # 0.1f
ro_8:
    .word 0x3E19999A  # 0.15f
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
    .word 0x0000000F
    .word 0x02C307D0
    .word 0xFD3D000F
    .word 0x000F0000
    .word 0x07D0FC18
    .word 0x001F000F
    .word 0xFD3D07D0
    .word 0xFD3D002F
    .word 0x000FFC18
    .word 0x07D00000
    .word 0x003F000F
    .word 0xFD3D07D0
    .word 0x02C3004F
    .word 0x000F0000
    .word 0x07D003E8
    .word 0x005F000F
    .word 0x02C307D0
    .word 0x02C3006F
    .word 0x000F03E8
    .word 0x07D00000
    .word 0x007F000F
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
data_114:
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
data_170:
    .word 0x3296FF32
    .word 0xFF969B64
    .word 0x0AFF6482
    .word 0x00000000
