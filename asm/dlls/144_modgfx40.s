# DLL 144 (id 0x1028): modgfx40 (effect script for modgfx (DLL 14))
# text 0x340, rodata 0x10, data 0xD0, bss 0x0
.include "dll.inc"

dll_header 1, 1, 1
dll_ctor   modgfx40_ctor
dll_dtor   modgfx40_dtor
dll_export modgfx40_start  # 0
dll_header_end

dll_got
got_import gDLL_modgfx, 0x10
dll_gp_relocs
    .word modgfx40_start
dll_data_relocs
dll_got_end

dll_text

glabel modgfx40_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel modgfx40_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# short flash: cone of blue lightning, 15 ticks
# export 0
glabel modgfx40_start
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x3A8
/* 0028 */ lw     $t0, GOT_data($gp)
/* 002C */ mtc1   $zero, $f0
/* 0030 */ sw     $ra, 0x2C($sp)
/* 0034 */ sw     $gp, 0x28($sp)
/* 0038 */ sw     $a0, 0x3A8($sp)
/* 003C */ sw     $a3, 0x3B4($sp)
/* 0040 */ addiu  $t0, $t0, %lo(data_8C)
/* 0044 */ lw     $at, GOT_ro($gp)
/* 0048 */ addiu  $t6, $zero, 0x9
/* 004C */ addiu  $t7, $zero, 0x80
/* 0050 */ lwc1   $f4, %lo(ro_0)($at)
/* 0054 */ addiu  $at, $zero, 0x1
/* 0058 */ sb     $zero, 0x5E($sp)
/* 005C */ sh     $t6, 0x5C($sp)
/* 0060 */ sw     $t0, 0x58($sp)
/* 0064 */ sw     $t7, 0x48($sp)
/* 0068 */ swc1   $f0, 0x4C($sp)
/* 006C */ swc1   $f0, 0x50($sp)
/* 0070 */ bne    $a1, $at, .LBC
/* 0074 */ swc1   $f4, 0x54($sp)
/* 0078 */ lw     $at, GOT_ro($gp)
/* 007C */ lw     $t9, GOT_data($gp)
/* 0080 */ addiu  $t8, $zero, 0x8
/* 0084 */ lwc1   $f2, %lo(ro_4)($at)
/* 0088 */ lui    $at, 0x41A0
/* 008C */ mtc1   $at, $f6
/* 0090 */ addiu  $t1, $zero, 0x2
/* 0094 */ addiu  $t9, $t9, %lo(data_A4)
/* 0098 */ sb     $zero, 0x76($sp)
/* 009C */ sh     $t8, 0x74($sp)
/* 00A0 */ sw     $t9, 0x70($sp)
/* 00A4 */ sw     $t1, 0x60($sp)
/* 00A8 */ addiu  $v0, $sp, 0x78
/* 00AC */ swc1   $f2, 0x64($sp)
/* 00B0 */ swc1   $f2, 0x68($sp)
/* 00B4 */ b      .LFC
/* 00B8 */ swc1   $f6, 0x6C($sp)
.LBC:
/* 00BC */ lw     $at, GOT_ro($gp)
/* 00C0 */ lw     $t3, GOT_data($gp)
/* 00C4 */ addiu  $t2, $zero, 0x8
/* 00C8 */ lwc1   $f2, %lo(ro_8)($at)
/* 00CC */ lui    $at, 0x4000
/* 00D0 */ mtc1   $at, $f8
/* 00D4 */ addiu  $t4, $zero, 0x2
/* 00D8 */ addiu  $t3, $t3, %lo(data_A4)
/* 00DC */ sb     $zero, 0x76($sp)
/* 00E0 */ sh     $t2, 0x74($sp)
/* 00E4 */ sw     $t3, 0x70($sp)
/* 00E8 */ sw     $t4, 0x60($sp)
/* 00EC */ addiu  $v0, $sp, 0x78
/* 00F0 */ swc1   $f2, 0x64($sp)
/* 00F4 */ swc1   $f2, 0x68($sp)
/* 00F8 */ swc1   $f8, 0x6C($sp)
.LFC:
/* 00FC */ lui    $at, 0x4000
/* 0100 */ mtc1   $at, $f2
/* 0104 */ lui    $at, 0x3F80
/* 0108 */ mtc1   $at, $f12
/* 010C */ lui    $at, 0xC461
/* 0110 */ mtc1   $at, $f10
/* 0114 */ addiu  $a3, $sp, 0x48
/* 0118 */ addiu  $v0, $v0, 0x48
/* 011C */ subu   $t4, $v0, $a3
/* 0120 */ addiu  $at, $zero, 0x18
/* 0124 */ div    $zero, $t4, $at
/* 0128 */ addiu  $v1, $zero, 0x1
/* 012C */ addiu  $a0, $zero, 0x9
/* 0130 */ addiu  $t5, $zero, 0x8
/* 0134 */ addiu  $t6, $zero, 0x2
/* 0138 */ addiu  $t7, $zero, 0x100
/* 013C */ addiu  $t8, $zero, 0x4
/* 0140 */ sb     $v1, -0x32($v0)
/* 0144 */ sh     $t5, -0x34($v0)
/* 0148 */ sw     $t6, -0x48($v0)
/* 014C */ sb     $v1, -0x1A($v0)
/* 0150 */ sh     $a0, -0x1C($v0)
/* 0154 */ sw     $t7, -0x30($v0)
/* 0158 */ sb     $v1, -0x2($v0)
/* 015C */ sh     $a0, -0x4($v0)
/* 0160 */ sw     $t8, -0x18($v0)
/* 0164 */ sw     $t0, -0x38($v0)
/* 0168 */ sw     $t0, -0x20($v0)
/* 016C */ swc1   $f0, -0x28($v0)
/* 0170 */ swc1   $f0, -0x24($v0)
/* 0174 */ sw     $t0, -0x8($v0)
/* 0178 */ swc1   $f0, -0x14($v0)
/* 017C */ swc1   $f0, -0x10($v0)
/* 0180 */ swc1   $f0, -0xC($v0)
/* 0184 */ swc1   $f2, -0x44($v0)
/* 0188 */ swc1   $f2, -0x40($v0)
/* 018C */ swc1   $f12, -0x3C($v0)
/* 0190 */ swc1   $f10, -0x2C($v0)
/* 0194 */ addiu  $t1, $zero, 0x1
/* 0198 */ sw     $t1, 0x388($sp)
/* 019C */ lw     $t1, GOT_data($gp)
/* 01A0 */ lw     $t8, GOT_data($gp)
/* 01A4 */ lw     $t7, GOT_data($gp)
/* 01A8 */ lw     $t6, GOT_data($gp)
/* 01AC */ sh     $a1, 0x38C($sp)
/* 01B0 */ lw     $t9, 0x3A8($sp)
/* 01B4 */ addiu  $a1, $zero, 0x3
/* 01B8 */ sll    $a0, $a1, 1
/* 01BC */ addiu  $t1, $t1, %lo(data_B4)
/* 01C0 */ lh     $t8, %lo(data_B8)($t8)
/* 01C4 */ lh     $t7, %lo(data_B4+2)($t7)
/* 01C8 */ lh     $t6, %lo(data_B4)($t6)
/* 01CC */ addu   $v1, $a0, $t1
/* 01D0 */ addiu  $t2, $zero, 0x9
/* 01D4 */ addiu  $t3, $zero, 0x20
/* 01D8 */ mflo   $t5
/* 01DC */ sw     $t9, 0x34C($sp)
/* 01E0 */ sb     $t2, 0x3A1($sp)
/* 01E4 */ sb     $t3, 0x3A3($sp)
/* 01E8 */ sb     $t5, 0x3A5($sp)
/* 01EC */ addiu  $t9, $sp, 0x348
/* 01F0 */ swc1   $f0, 0x374($sp)
/* 01F4 */ swc1   $f0, 0x378($sp)
/* 01F8 */ swc1   $f0, 0x37C($sp)
/* 01FC */ swc1   $f0, 0x368($sp)
/* 0200 */ swc1   $f0, 0x36C($sp)
/* 0204 */ swc1   $f0, 0x370($sp)
/* 0208 */ sw     $zero, 0x384($sp)
/* 020C */ sb     $zero, 0x3A2($sp)
/* 0210 */ addu   $v0, $a0, $t9
/* 0214 */ swc1   $f12, 0x380($sp)
/* 0218 */ sh     $t8, 0x392($sp)
/* 021C */ sh     $t7, 0x390($sp)
/* 0220 */ sh     $t6, 0x38E($sp)
/* 0224 */ lh     $t5, 0x6($v1)
/* 0228 */ lh     $t3, 0x2($v1)
/* 022C */ lh     $t2, 0x0($v1)
/* 0230 */ lh     $t4, 0x4($v1)
/* 0234 */ sh     $t5, 0x4C($v0)
/* 0238 */ sh     $t3, 0x48($v0)
/* 023C */ sh     $t2, 0x46($v0)
/* 0240 */ sh     $t4, 0x4A($v0)
/* 0244 */ lw     $v0, 0x3B4($sp)
/* 0248 */ lui    $at, 0x400
/* 024C */ ori    $at, $at, 0x10
/* 0250 */ or     $t6, $v0, $at
/* 0254 */ andi   $t7, $t6, 0x1
/* 0258 */ sw     $a3, 0x348($sp)
/* 025C */ beqz   $t7, .L2D4
/* 0260 */ sw     $t6, 0x39C($sp)
/* 0264 */ lw     $t8, 0x34C($sp)
/* 0268 */ lwc1   $f16, 0x374($sp)
/* 026C */ lwc1   $f6, 0x374($sp)
/* 0270 */ beql   $t8, $zero, .L2AC
/* 0274 */ lwc1   $f8, 0xC($a2)
/* 0278 */ lwc1   $f18, 0x18($t8)
/* 027C */ lwc1   $f6, 0x378($sp)
/* 0280 */ add.s  $f4, $f16, $f18
/* 0284 */ lwc1   $f16, 0x37C($sp)
/* 0288 */ swc1   $f4, 0x374($sp)
/* 028C */ lwc1   $f8, 0x1C($t8)
/* 0290 */ add.s  $f10, $f6, $f8
/* 0294 */ swc1   $f10, 0x378($sp)
/* 0298 */ lwc1   $f18, 0x20($t8)
/* 029C */ add.s  $f4, $f16, $f18
/* 02A0 */ b      .L2D4
/* 02A4 */ swc1   $f4, 0x37C($sp)
/* 02A8 */ lwc1   $f8, 0xC($a2)
.L2AC:
/* 02AC */ lwc1   $f16, 0x378($sp)
/* 02B0 */ add.s  $f10, $f6, $f8
/* 02B4 */ lwc1   $f6, 0x37C($sp)
/* 02B8 */ swc1   $f10, 0x374($sp)
/* 02BC */ lwc1   $f18, 0x10($a2)
/* 02C0 */ add.s  $f4, $f16, $f18
/* 02C4 */ swc1   $f4, 0x378($sp)
/* 02C8 */ lwc1   $f8, 0x14($a2)
/* 02CC */ add.s  $f10, $f6, $f8
/* 02D0 */ swc1   $f10, 0x37C($sp)
.L2D4:
/* 02D4 */ lw     $t3, GOT_gDLL_modgfx($gp)
/* 02D8 */ lw     $t1, GOT_data($gp)
/* 02DC */ addiu  $t9, $zero, 0x8
/* 02E0 */ lw     $t3, 0x0($t3)
/* 02E4 */ addiu  $t2, $zero, 0x156
/* 02E8 */ addiu  $t1, $t1, %lo(data_5C)
/* 02EC */ sb     $zero, 0x3A0($sp)
/* 02F0 */ sw     $t1, 0x14($sp)
/* 02F4 */ sw     $t2, 0x18($sp)
/* 02F8 */ sw     $t9, 0x10($sp)
/* 02FC */ sw     $zero, 0x1C($sp)
/* 0300 */ lw     $t4, 0x0($t3)
/* 0304 */ lw     $a3, GOT_data($gp)
/* 0308 */ addiu  $a0, $sp, 0x348
/* 030C */ lw     $t9, 0x8($t4)  # gDLL_modgfx[1]
/* 0310 */ or     $a1, $zero, $zero
/* 0314 */ addiu  $a2, $zero, 0x9
/* 0318 */ jalr   $t9
/* 031C */ addiu  $a3, $a3, %lo(data_0)
/* 0320 */ lw     $gp, 0x28($sp)
/* 0324 */ lw     $ra, 0x2C($sp)
/* 0328 */ addiu  $sp, $sp, 0x3A8
/* 032C */ jr     $ra
/* 0330 */ nop
/* 0334 */ nop
/* 0338 */ nop
/* 033C */ nop

dll_rodata
ro_0:
    .word 0x467FFC00  # 16383f
ro_4:
    .word 0x40866666  # 4.2f
ro_8:
    .word 0x3ED70A3D  # 0.42f
    .word 0x00000000

dll_data
data_0:
    .word 0x03E80000
    .word 0x0190001F
    .word 0x001F0453
    .word 0xFBAD0190
    .word 0x0000001F
    .word 0x0000FC18
    .word 0x0190001F
    .word 0x001FFBAD
    .word 0xFBAD0190
    .word 0x0000001F
    .word 0xFC180000
    .word 0x0190001F
    .word 0x001FFBAD
    .word 0x04530190
    .word 0x0000001F
    .word 0x000003E8
    .word 0x0190001F
    .word 0x001F0453
    .word 0x04530190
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
    .word 0x0000000F
data_B8:
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
