# DLL 153 (id 0x1031): modgfx49 (effect script for modgfx (DLL 14))
# text 0x3C0, rodata 0x10, data 0x1E0, bss 0x0
.include "dll.inc"

dll_header 1, 1, 1
dll_ctor   modgfx49_ctor
dll_dtor   modgfx49_dtor
dll_export modgfx49_start  # 0
dll_header_end

dll_got
got_import gDLL_modgfx, 0x10
dll_gp_relocs
    .word modgfx49_start
dll_data_relocs
dll_got_end

dll_text

glabel modgfx49_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel modgfx49_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# copy of modgfx47 (green mist disc) with scale 0, so nothing is visible; nothing starts it by number
# export 0
glabel modgfx49_start
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ lui    $at, 0x3F80
/* 0028 */ mtc1   $at, $f2
/* 002C */ lw     $at, GOT_ro($gp)
/* 0030 */ lw     $v0, GOT_data($gp)
/* 0034 */ addiu  $sp, $sp, -0x3A8
/* 0038 */ lwc1   $f12, %lo(ro_0)($at)
/* 003C */ lw     $at, GOT_ro($gp)
/* 0040 */ mtc1   $zero, $f0
/* 0044 */ sw     $ra, 0x2C($sp)
/* 0048 */ lwc1   $f14, %lo(ro_4)($at)
/* 004C */ lw     $at, GOT_ro($gp)
/* 0050 */ sw     $gp, 0x28($sp)
/* 0054 */ addiu  $t0, $sp, 0x48
/* 0058 */ addiu  $v0, $v0, %lo(data_1B0)
/* 005C */ lwc1   $f16, %lo(ro_8)($at)
/* 0060 */ lui    $t1, 0x40
/* 0064 */ sw     $t1, 0x78($sp)
/* 0068 */ lw     $t1, GOT_data($gp)
/* 006C */ lui    $at, 0x4100
/* 0070 */ mtc1   $at, $f4
/* 0074 */ lui    $at, 0x4290
/* 0078 */ addiu  $t2, $zero, 0x1
/* 007C */ mtc1   $at, $f6
/* 0080 */ sb     $t2, 0xA6($sp)
/* 0084 */ addiu  $t1, $t1, %lo(data_198)
/* 0088 */ lui    $at, 0x40A0
/* 008C */ sw     $t1, 0xD0($sp)
/* 0090 */ addiu  $t2, $zero, 0x4
/* 0094 */ mtc1   $at, $f8
/* 0098 */ sw     $t2, 0xC0($sp)
/* 009C */ addiu  $t1, $zero, 0xA
/* 00A0 */ lui    $at, 0x437F
/* 00A4 */ sh     $t1, 0x11C($sp)
/* 00A8 */ addiu  $t2, $zero, 0x4000
/* 00AC */ mtc1   $at, $f10
/* 00B0 */ sw     $t2, 0x108($sp)
/* 00B4 */ subu   $t1, $t0, $t0
/* 00B8 */ addiu  $t2, $t1, 0xF0
/* 00BC */ addiu  $at, $zero, 0x18
/* 00C0 */ div    $zero, $t2, $at
/* 00C4 */ addiu  $t6, $zero, 0xA
/* 00C8 */ sh     $t6, 0x5C($sp)
/* 00CC */ lw     $t6, GOT_data($gp)
/* 00D0 */ addiu  $t8, $zero, 0xA
/* 00D4 */ sh     $t8, 0x74($sp)
/* 00D8 */ addiu  $t8, $zero, 0x2
/* 00DC */ addiu  $t5, $zero, 0x9
/* 00E0 */ sb     $t8, 0xD6($sp)
/* 00E4 */ addiu  $t6, $t6, %lo(data_19C)
/* 00E8 */ addiu  $t4, $zero, 0x4000
/* 00EC */ sh     $t5, 0xBC($sp)
/* 00F0 */ sw     $t6, 0xB8($sp)
/* 00F4 */ addiu  $t8, $zero, 0x4000
/* 00F8 */ sw     $t4, 0x90($sp)
/* 00FC */ addiu  $t5, $zero, 0x4000
/* 0100 */ addiu  $t6, $zero, 0x3
/* 0104 */ sw     $t8, 0xF0($sp)
/* 0108 */ addiu  $t4, $zero, 0xA
/* 010C */ sw     $t5, 0xD8($sp)
/* 0110 */ sb     $t6, 0x106($sp)
/* 0114 */ addiu  $t8, $zero, 0xA
/* 0118 */ addiu  $t9, $zero, 0x4
/* 011C */ addiu  $t3, $zero, 0xA
/* 0120 */ addiu  $t5, $zero, 0x4
/* 0124 */ addiu  $t6, $zero, 0x1
/* 0128 */ sb     $t8, 0x3A1($sp)
/* 012C */ lw     $t8, GOT_data($gp)
/* 0130 */ addiu  $t7, $zero, 0x2
/* 0134 */ sw     $t9, 0x60($sp)
/* 0138 */ sh     $t3, 0xA4($sp)
/* 013C */ sh     $t4, 0xEC($sp)
/* 0140 */ sh     $t4, 0x134($sp)
/* 0144 */ sw     $t5, 0x120($sp)
/* 0148 */ sw     $t6, 0x388($sp)
/* 014C */ lw     $t6, GOT_data($gp)
/* 0150 */ lw     $t5, GOT_data($gp)
/* 0154 */ lw     $t4, GOT_data($gp)
/* 0158 */ addiu  $t9, $zero, 0x1
/* 015C */ addiu  $t3, $zero, 0x2
/* 0160 */ sh     $a1, 0x38C($sp)
/* 0164 */ lui    $v1, 0x400
/* 0168 */ sw     $t7, 0x48($sp)
/* 016C */ sw     $t7, 0xA8($sp)
/* 0170 */ sh     $t9, 0xD4($sp)
/* 0174 */ sb     $t3, 0xEE($sp)
/* 0178 */ sw     $a0, 0x34C($sp)
/* 017C */ ori    $v1, $v1, 0x494
/* 0180 */ addiu  $a1, $zero, 0x3
/* 0184 */ addiu  $t7, $zero, 0xA
/* 0188 */ addiu  $t9, $zero, 0x4
/* 018C */ addiu  $t3, $zero, 0x4
/* 0190 */ sll    $a0, $a1, 1
/* 0194 */ sw     $v1, 0x39C($sp)
/* 0198 */ addiu  $t8, $t8, %lo(data_1C4)
/* 019C */ lh     $t6, %lo(data_1C8)($t6)
/* 01A0 */ lh     $t5, %lo(data_1C4+2)($t5)
/* 01A4 */ lh     $t4, %lo(data_1C4)($t4)
/* 01A8 */ sb     $t9, 0x11E($sp)
/* 01AC */ sb     $t3, 0x136($sp)
/* 01B0 */ addu   $v1, $a0, $t8
/* 01B4 */ sh     $t7, 0x104($sp)
/* 01B8 */ sw     $t7, 0x384($sp)
/* 01BC */ addiu  $t9, $zero, 0x10
/* 01C0 */ mflo   $t3
/* 01C4 */ sw     $v0, 0x58($sp)
/* 01C8 */ sw     $v0, 0x70($sp)
/* 01CC */ sw     $v0, 0xA0($sp)
/* 01D0 */ sw     $v0, 0xE8($sp)
/* 01D4 */ sw     $v0, 0x100($sp)
/* 01D8 */ sw     $v0, 0x118($sp)
/* 01DC */ sw     $v0, 0x130($sp)
/* 01E0 */ sb     $t9, 0x3A3($sp)
/* 01E4 */ sb     $t3, 0x3A5($sp)
/* 01E8 */ addiu  $t7, $sp, 0x348
/* 01EC */ sb     $zero, 0x5E($sp)
/* 01F0 */ swc1   $f12, 0x4C($sp)
/* 01F4 */ swc1   $f14, 0x50($sp)
/* 01F8 */ swc1   $f12, 0x54($sp)
/* 01FC */ sb     $zero, 0x76($sp)
/* 0200 */ swc1   $f0, 0x64($sp)
/* 0204 */ swc1   $f0, 0x68($sp)
/* 0208 */ swc1   $f0, 0x6C($sp)
/* 020C */ sb     $zero, 0x8E($sp)
/* 0210 */ sh     $zero, 0x8C($sp)
/* 0214 */ sw     $zero, 0x88($sp)
/* 0218 */ swc1   $f2, 0x94($sp)
/* 021C */ swc1   $f2, 0x98($sp)
/* 0220 */ swc1   $f0, 0x9C($sp)
/* 0224 */ sb     $zero, 0xBE($sp)
/* 0228 */ swc1   $f16, 0xAC($sp)
/* 022C */ swc1   $f14, 0xB0($sp)
/* 0230 */ swc1   $f16, 0xB4($sp)
/* 0234 */ swc1   $f0, 0xC8($sp)
/* 0238 */ swc1   $f0, 0xCC($sp)
/* 023C */ swc1   $f2, 0xDC($sp)
/* 0240 */ swc1   $f2, 0xE0($sp)
/* 0244 */ swc1   $f0, 0xE4($sp)
/* 0248 */ swc1   $f2, 0xF4($sp)
/* 024C */ swc1   $f2, 0xF8($sp)
/* 0250 */ swc1   $f0, 0xFC($sp)
/* 0254 */ swc1   $f2, 0x10C($sp)
/* 0258 */ swc1   $f2, 0x110($sp)
/* 025C */ swc1   $f0, 0x114($sp)
/* 0260 */ swc1   $f0, 0x124($sp)
/* 0264 */ swc1   $f0, 0x128($sp)
/* 0268 */ swc1   $f0, 0x12C($sp)
/* 026C */ sb     $zero, 0x3A0($sp)
/* 0270 */ swc1   $f0, 0x374($sp)
/* 0274 */ swc1   $f0, 0x378($sp)
/* 0278 */ swc1   $f0, 0x37C($sp)
/* 027C */ swc1   $f0, 0x368($sp)
/* 0280 */ swc1   $f0, 0x36C($sp)
/* 0284 */ swc1   $f0, 0x370($sp)
/* 0288 */ swc1   $f0, 0x380($sp)
/* 028C */ sb     $zero, 0x3A2($sp)
/* 0290 */ addu   $v0, $a0, $t7
/* 0294 */ swc1   $f4, 0x7C($sp)
/* 0298 */ swc1   $f6, 0x80($sp)
/* 029C */ swc1   $f8, 0x84($sp)
/* 02A0 */ swc1   $f10, 0xC4($sp)
/* 02A4 */ sh     $t6, 0x392($sp)
/* 02A8 */ sh     $t5, 0x390($sp)
/* 02AC */ sh     $t4, 0x38E($sp)
/* 02B0 */ lh     $t3, 0x6($v1)
/* 02B4 */ lh     $t9, 0x0($v1)
/* 02B8 */ lh     $t1, 0x2($v1)
/* 02BC */ lh     $t2, 0x4($v1)
/* 02C0 */ sh     $t3, 0x4C($v0)
/* 02C4 */ sh     $t9, 0x46($v0)
/* 02C8 */ sh     $t1, 0x48($v0)
/* 02CC */ sh     $t2, 0x4A($v0)
/* 02D0 */ lw     $v1, 0x39C($sp)
/* 02D4 */ sw     $t0, 0x348($sp)
/* 02D8 */ addiu  $t6, $zero, 0x8
/* 02DC */ or     $v1, $v1, $a3
/* 02E0 */ andi   $t4, $v1, 0x1
/* 02E4 */ beqz   $t4, .L35C
/* 02E8 */ sw     $v1, 0x39C($sp)
/* 02EC */ lw     $t5, 0x34C($sp)
/* 02F0 */ lwc1   $f18, 0x374($sp)
/* 02F4 */ lwc1   $f10, 0x374($sp)
/* 02F8 */ beql   $t5, $zero, .L334
/* 02FC */ lwc1   $f18, 0xC($a2)
/* 0300 */ lwc1   $f4, 0x18($t5)
/* 0304 */ lwc1   $f8, 0x378($sp)
/* 0308 */ add.s  $f6, $f18, $f4
/* 030C */ lwc1   $f4, 0x37C($sp)
/* 0310 */ swc1   $f6, 0x374($sp)
/* 0314 */ lwc1   $f10, 0x1C($t5)
/* 0318 */ add.s  $f18, $f8, $f10
/* 031C */ swc1   $f18, 0x378($sp)
/* 0320 */ lwc1   $f6, 0x20($t5)
/* 0324 */ add.s  $f8, $f4, $f6
/* 0328 */ b      .L35C
/* 032C */ swc1   $f8, 0x37C($sp)
/* 0330 */ lwc1   $f18, 0xC($a2)
.L334:
/* 0334 */ lwc1   $f6, 0x378($sp)
/* 0338 */ add.s  $f4, $f10, $f18
/* 033C */ lwc1   $f18, 0x37C($sp)
/* 0340 */ swc1   $f4, 0x374($sp)
/* 0344 */ lwc1   $f8, 0x10($a2)
/* 0348 */ add.s  $f10, $f6, $f8
/* 034C */ swc1   $f10, 0x378($sp)
/* 0350 */ lwc1   $f4, 0x14($a2)
/* 0354 */ add.s  $f6, $f18, $f4
/* 0358 */ swc1   $f6, 0x37C($sp)
.L35C:
/* 035C */ lw     $t9, GOT_gDLL_modgfx($gp)
/* 0360 */ lw     $t7, GOT_data($gp)
/* 0364 */ addiu  $t8, $zero, 0x1FD
/* 0368 */ lw     $t9, 0x0($t9)
/* 036C */ addiu  $t7, $t7, %lo(data_168)
/* 0370 */ sw     $t7, 0x14($sp)
/* 0374 */ sw     $t8, 0x18($sp)
/* 0378 */ sw     $t6, 0x10($sp)
/* 037C */ sw     $zero, 0x1C($sp)
/* 0380 */ lw     $t1, 0x0($t9)
/* 0384 */ lw     $a3, GOT_data($gp)
/* 0388 */ addiu  $a0, $sp, 0x348
/* 038C */ lw     $t9, 0x8($t1)  # gDLL_modgfx[1]
/* 0390 */ or     $a1, $zero, $zero
/* 0394 */ addiu  $a2, $zero, 0xA
/* 0398 */ jalr   $t9
/* 039C */ addiu  $a3, $a3, %lo(data_0)
/* 03A0 */ lw     $gp, 0x28($sp)
/* 03A4 */ lw     $ra, 0x2C($sp)
/* 03A8 */ addiu  $sp, $sp, 0x3A8
/* 03AC */ jr     $ra
/* 03B0 */ nop
/* 03B4 */ nop
/* 03B8 */ nop
/* 03BC */ nop

dll_rodata
ro_0:
    .word 0x3F8CCCCD  # 1.1f
ro_4:
    .word 0x3F99999A  # 1.2f
ro_8:
    .word 0x42006666  # 32.1f
    .word 0x00000000

dll_data
data_0:
    .word 0x0000F830
    .word 0x00000000
    .word 0x000003E8
    .word 0x03E80000
    .word 0x00200020
    .word 0x02C303E8
    .word 0xFD3D0000
    .word 0x00200000
    .word 0x03E8FC18
    .word 0x00200020
    .word 0xFD3D03E8
    .word 0xFD3D0000
    .word 0x0020FC18
    .word 0x03E80000
    .word 0x00200020
    .word 0xFD3D03E8
    .word 0x02C30000
    .word 0x00200000
    .word 0x03E803E8
    .word 0x00200020
    .word 0x02C303E8
    .word 0x02C30000
    .word 0x002003E8
    .word 0x03E80000
    .word 0x00200020
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
data_168:
    .word 0x00000001
    .word 0x00020000
    .word 0x00020003
    .word 0x00000003
    .word 0x00040000
    .word 0x00040005
    .word 0x00000005
    .word 0x00060000
    .word 0x00060007
    .word 0x00000007
    .word 0x00080000
    .word 0x00080009
data_198:
    .word 0x00000000
data_19C:
    .word 0x00010002
    .word 0x00030004
    .word 0x00050006
    .word 0x00070008
    .word 0x00090000
data_1B0:
    .word 0x00000001
    .word 0x00020003
    .word 0x00040005
    .word 0x00060007
    .word 0x00080009
data_1C4:
    .word 0x0000005A
data_1C8:
    .word 0x00C8005A
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
