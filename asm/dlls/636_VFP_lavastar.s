# DLL 636 (id 0x81AB): VFP_lavastar (objects: VFP_lavastar)
# text 0x3C0, rodata 0x10, data 0x10, bss 0x0
.include "dll.inc"

dll_header 7, 1, 1
dll_ctor   VFP_lavastar_ctor
dll_dtor   VFP_lavastar_dtor
dll_export VFP_lavastar_setup  # 0
dll_export VFP_lavastar_control  # 1
dll_export VFP_lavastar_update  # 2
dll_export VFP_lavastar_print  # 3
dll_export VFP_lavastar_free  # 4
dll_export VFP_lavastar_getModelFlags  # 5
dll_export VFP_lavastar_getStateSize  # 6
dll_header_end

dll_got
got_import func_800155C4, 0x10
got_import dllLoad, 0x14
got_import D_8008C9C4, 0x18
got_import D_8008C958, 0x1C
got_import D_8008C9A4, 0x20
got_import D_8008C9B4, 0x24
got_import D_8008C9B8, 0x28
got_import dllFree, 0x2C
dll_gp_relocs
    .word VFP_lavastar_setup
    .word VFP_lavastar_control
    .word VFP_lavastar_free
dll_data_relocs
dll_got_end

dll_text

glabel VFP_lavastar_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel VFP_lavastar_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel VFP_lavastar_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x30
/* 0028 */ sw     $s0, 0x1C($sp)
/* 002C */ sw     $a2, 0x38($sp)
/* 0030 */ or     $a2, $a1, $zero
/* 0034 */ or     $s0, $a0, $zero
/* 0038 */ sw     $ra, 0x24($sp)
/* 003C */ sw     $gp, 0x20($sp)
/* 0040 */ sw     $a1, 0x34($sp)
/* 0044 */ lw     $v1, 0xB8($s0)
/* 0048 */ lh     $t6, 0x1E($a2)
/* 004C */ addiu  $a0, $zero, 0x5
/* 0050 */ addiu  $a1, $zero, 0x14
/* 0054 */ sh     $t6, 0x4($v1)
/* 0058 */ lw     $t9, GOT_func_800155C4($gp)
/* 005C */ sw     $a2, 0x34($sp)
/* 0060 */ sw     $v1, 0x2C($sp)
/* 0064 */ jalr   $t9
/* 0068 */ nop
/* 006C */ lw     $gp, 0x20($sp)
/* 0070 */ mtc1   $v0, $f4
/* 0074 */ lw     $v1, 0x2C($sp)
/* 0078 */ lw     $at, GOT_ro($gp)
/* 007C */ cvt.s.w $f6, $f4
/* 0080 */ lw     $a2, 0x34($sp)
/* 0084 */ lwc1   $f8, %lo(ro_0)($at)
/* 0088 */ addiu  $a0, $zero, 0x104E
/* 008C */ addiu  $a1, $zero, 0x1
/* 0090 */ mul.s  $f10, $f6, $f8
/* 0094 */ swc1   $f10, 0x0($v1)
/* 0098 */ lh     $t7, 0x1A($a2)
/* 009C */ lwc1   $f4, 0xC($a2)
/* 00A0 */ lhu    $t8, 0xB0($s0)
/* 00A4 */ mtc1   $t7, $f16
/* 00A8 */ ori    $t9, $t8, 0x2000
/* 00AC */ cvt.s.w $f18, $f16
/* 00B0 */ sh     $t9, 0xB0($s0)
/* 00B4 */ add.s  $f6, $f18, $f4
/* 00B8 */ swc1   $f6, 0x10($s0)
/* 00BC */ lw     $t9, GOT_dllLoad($gp)
/* 00C0 */ jalr   $t9
/* 00C4 */ nop
/* 00C8 */ lw     $gp, 0x20($sp)
/* 00CC */ addiu  $t0, $zero, -0x1
/* 00D0 */ sw     $t0, 0x10($sp)
/* 00D4 */ lw     $t1, GOT_D_8008C9C4($gp)
/* 00D8 */ lw     $at, GOT_data($gp)
/* 00DC */ sw     $zero, 0x14($sp)
/* 00E0 */ lw     $t1, 0x0($t1)
/* 00E4 */ sw     $v0, %lo(data_0)($at)
/* 00E8 */ or     $a0, $s0, $zero
/* 00EC */ lw     $t2, 0x0($t1)
/* 00F0 */ addiu  $a1, $zero, 0x3A3
/* 00F4 */ or     $a2, $zero, $zero
/* 00F8 */ lw     $t9, 0x8($t2)  # D_8008C9C4[1]
/* 00FC */ addiu  $a3, $zero, 0x802
/* 0100 */ jalr   $t9
/* 0104 */ nop
/* 0108 */ lw     $gp, 0x20($sp)
/* 010C */ addiu  $t3, $zero, -0x1
/* 0110 */ sw     $t3, 0x10($sp)
/* 0114 */ lw     $t4, GOT_D_8008C9C4($gp)
/* 0118 */ sw     $zero, 0x14($sp)
/* 011C */ or     $a0, $s0, $zero
/* 0120 */ lw     $t4, 0x0($t4)
/* 0124 */ addiu  $a1, $zero, 0x3A4
/* 0128 */ or     $a2, $zero, $zero
/* 012C */ lw     $t5, 0x0($t4)
/* 0130 */ addiu  $a3, $zero, 0x802
/* 0134 */ lw     $t9, 0x8($t5)  # D_8008C9C4[1]
/* 0138 */ jalr   $t9
/* 013C */ nop
/* 0140 */ lw     $gp, 0x20($sp)
/* 0144 */ lw     $ra, 0x24($sp)
/* 0148 */ lw     $s0, 0x1C($sp)
/* 014C */ addiu  $sp, $sp, 0x30
/* 0150 */ jr     $ra
/* 0154 */ nop

# export 1
glabel VFP_lavastar_control
/* 0158 */ lui    $gp, 0x0
/* 015C */ ori    $gp, $gp, 0x0
/* 0160 */ nop
/* 0164 */ addiu  $sp, $sp, -0x38
/* 0168 */ sw     $s0, 0x24($sp)
/* 016C */ or     $s0, $a0, $zero
/* 0170 */ sw     $ra, 0x2C($sp)
/* 0174 */ sw     $gp, 0x28($sp)
/* 0178 */ lw     $v1, 0xB8($s0)
/* 017C */ lw     $at, GOT_D_8008C958($gp)
/* 0180 */ lwc1   $f10, 0x10($s0)
/* 0184 */ lwc1   $f6, 0x0($v1)
/* 0188 */ lwc1   $f4, 0x0($at)
/* 018C */ lw     $a2, 0x4C($s0)
/* 0190 */ lui    $at, 0x4496
/* 0194 */ mul.s  $f8, $f4, $f6
/* 0198 */ mtc1   $at, $f4
/* 019C */ addiu  $a0, $zero, 0x5
/* 01A0 */ add.s  $f16, $f10, $f8
/* 01A4 */ swc1   $f16, 0x10($s0)
/* 01A8 */ lwc1   $f18, 0xC($a2)
/* 01AC */ lwc1   $f10, 0x10($s0)
/* 01B0 */ add.s  $f6, $f18, $f4
/* 01B4 */ c.lt.s $f6, $f10
/* 01B8 */ nop
/* 01BC */ bc1f   .L204
/* 01C0 */ nop
/* 01C4 */ lw     $t9, GOT_func_800155C4($gp)
/* 01C8 */ addiu  $a1, $zero, 0x14
/* 01CC */ sw     $v1, 0x30($sp)
/* 01D0 */ jalr   $t9
/* 01D4 */ sw     $a2, 0x34($sp)
/* 01D8 */ lw     $gp, 0x28($sp)
/* 01DC */ mtc1   $v0, $f8
/* 01E0 */ lw     $v1, 0x30($sp)
/* 01E4 */ lw     $at, GOT_ro($gp)
/* 01E8 */ cvt.s.w $f16, $f8
/* 01EC */ lw     $a2, 0x34($sp)
/* 01F0 */ lwc1   $f18, %lo(ro_4)($at)
/* 01F4 */ mul.s  $f4, $f16, $f18
/* 01F8 */ swc1   $f4, 0x0($v1)
/* 01FC */ lwc1   $f6, 0xC($a2)
/* 0200 */ swc1   $f6, 0x10($s0)
.L204:
/* 0204 */ lw     $t9, GOT_func_800155C4($gp)
/* 0208 */ or     $a0, $zero, $zero
/* 020C */ addiu  $a1, $zero, 0x3
/* 0210 */ jalr   $t9
/* 0214 */ sw     $v1, 0x30($sp)
/* 0218 */ lw     $gp, 0x28($sp)
/* 021C */ bnez   $v0, .L264
/* 0220 */ lw     $v1, 0x30($sp)
/* 0224 */ lw     $t7, GOT_data($gp)
/* 0228 */ addiu  $t6, $zero, -0x1
/* 022C */ sw     $t6, 0x10($sp)
/* 0230 */ lw     $t7, %lo(data_0)($t7)
/* 0234 */ sw     $zero, 0x14($sp)
/* 0238 */ sw     $v1, 0x30($sp)
/* 023C */ lw     $t8, 0x0($t7)
/* 0240 */ or     $a0, $s0, $zero
/* 0244 */ or     $a1, $zero, $zero
/* 0248 */ lw     $t9, 0x4($t8)
/* 024C */ or     $a2, $zero, $zero
/* 0250 */ addiu  $a3, $zero, 0x4
/* 0254 */ jalr   $t9
/* 0258 */ nop
/* 025C */ lw     $gp, 0x28($sp)
/* 0260 */ lw     $v1, 0x30($sp)
.L264:
/* 0264 */ lw     $t0, 0x8($v1)
/* 0268 */ bnel   $t0, $zero, .L2AC
/* 026C */ lw     $ra, 0x2C($sp)
/* 0270 */ lw     $t1, GOT_D_8008C9A4($gp)
/* 0274 */ sw     $zero, 0x10($sp)
/* 0278 */ sw     $zero, 0x14($sp)
/* 027C */ lw     $t1, 0x0($t1)
/* 0280 */ sw     $zero, 0x18($sp)
/* 0284 */ or     $a0, $s0, $zero
/* 0288 */ lw     $t2, 0x0($t1)
/* 028C */ addiu  $a1, $zero, 0xAAE
/* 0290 */ addiu  $a2, $zero, 0x7F
/* 0294 */ lw     $t9, 0xC($t2)  # D_8008C9A4[2]
/* 0298 */ addiu  $a3, $v1, 0x8
/* 029C */ jalr   $t9
/* 02A0 */ nop
/* 02A4 */ lw     $gp, 0x28($sp)
/* 02A8 */ lw     $ra, 0x2C($sp)
.L2AC:
/* 02AC */ lw     $s0, 0x24($sp)
/* 02B0 */ addiu  $sp, $sp, 0x38
/* 02B4 */ jr     $ra
/* 02B8 */ nop

# export 2
glabel VFP_lavastar_update
/* 02BC */ sw     $a0, 0x0($sp)
/* 02C0 */ jr     $ra
/* 02C4 */ nop

# export 3
glabel VFP_lavastar_print
/* 02C8 */ sw     $a0, 0x0($sp)
/* 02CC */ sw     $a1, 0x4($sp)
/* 02D0 */ sw     $a2, 0x8($sp)
/* 02D4 */ sw     $a3, 0xC($sp)
/* 02D8 */ jr     $ra
/* 02DC */ nop

# export 4
glabel VFP_lavastar_free
/* 02E0 */ lui    $gp, 0x0
/* 02E4 */ ori    $gp, $gp, 0x0
/* 02E8 */ nop
/* 02EC */ addiu  $sp, $sp, -0x28
/* 02F0 */ sw     $ra, 0x1C($sp)
/* 02F4 */ sw     $gp, 0x18($sp)
/* 02F8 */ sw     $a1, 0x2C($sp)
/* 02FC */ lw     $t7, GOT_D_8008C9B4($gp)
/* 0300 */ lw     $t6, 0xB8($a0)
/* 0304 */ sw     $a0, 0x28($sp)
/* 0308 */ lw     $t7, 0x0($t7)
/* 030C */ sw     $t6, 0x24($sp)
/* 0310 */ lw     $t8, 0x0($t7)
/* 0314 */ lw     $t9, 0x18($t8)  # D_8008C9B4[5]
/* 0318 */ jalr   $t9
/* 031C */ nop
/* 0320 */ lw     $gp, 0x18($sp)
/* 0324 */ lw     $a0, 0x28($sp)
/* 0328 */ lw     $t0, GOT_D_8008C9B8($gp)
/* 032C */ lw     $t0, 0x0($t0)
/* 0330 */ lw     $t1, 0x0($t0)
/* 0334 */ lw     $t9, 0x14($t1)  # D_8008C9B8[4]
/* 0338 */ jalr   $t9
/* 033C */ nop
/* 0340 */ lw     $gp, 0x18($sp)
/* 0344 */ lw     $t9, GOT_dllFree($gp)
/* 0348 */ lw     $a0, GOT_data($gp)
/* 034C */ jalr   $t9
/* 0350 */ lw     $a0, %lo(data_0)($a0)
/* 0354 */ lw     $gp, 0x18($sp)
/* 0358 */ lw     $t2, 0x24($sp)
/* 035C */ lw     $t3, GOT_D_8008C9A4($gp)
/* 0360 */ lw     $a0, 0x8($t2)
/* 0364 */ lw     $t3, 0x0($t3)
/* 0368 */ lw     $t4, 0x0($t3)
/* 036C */ lw     $t9, 0x1C($t4)  # D_8008C9A4[6]
/* 0370 */ jalr   $t9
/* 0374 */ nop
/* 0378 */ lw     $t5, 0x24($sp)
/* 037C */ lw     $gp, 0x18($sp)
/* 0380 */ sw     $zero, 0x8($t5)
/* 0384 */ lw     $ra, 0x1C($sp)
/* 0388 */ jr     $ra
/* 038C */ addiu  $sp, $sp, 0x28

# export 5
glabel VFP_lavastar_getModelFlags
/* 0390 */ sw     $a0, 0x0($sp)
/* 0394 */ or     $v0, $zero, $zero
/* 0398 */ jr     $ra
/* 039C */ nop

# export 6
glabel VFP_lavastar_getStateSize
/* 03A0 */ sw     $a0, 0x0($sp)
/* 03A4 */ sw     $a1, 0x4($sp)
/* 03A8 */ addiu  $v0, $zero, 0xC
/* 03AC */ jr     $ra
/* 03B0 */ nop
/* 03B4 */ nop
/* 03B8 */ nop
/* 03BC */ nop

dll_rodata
ro_0:
    .word 0x3DCCCCCD  # 0.1f
ro_4:
    .word 0x3DCCCCCD  # 0.1f
    .word 0x00000000
    .word 0x00000000

dll_data
data_0:
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
