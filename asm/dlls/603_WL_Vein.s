# DLL 603 (id 0x818A): WL_Vein (objects: WL_Vein)
# text 0x360, rodata 0x0, data 0x10, bss 0x0
.include "dll.inc"

dll_header 7, 1, 1
dll_ctor   WL_Vein_ctor
dll_dtor   WL_Vein_dtor
dll_export WL_Vein_setup  # 0
dll_export WL_Vein_control  # 1
dll_export WL_Vein_update  # 2
dll_export WL_Vein_print  # 3
dll_export WL_Vein_free  # 4
dll_export WL_Vein_getModelFlags  # 5
dll_export WL_Vein_getStateSize  # 6
dll_header_end

dll_got
got_import func_800155C4, 0x10
got_import func_80023914, 0x14
got_import sqrtf, 0x18
got_import dllLoad, 0x1C
got_import dllFree, 0x20
got_import D_8008C950, 0x24
got_import D_8008C9B8, 0x28
got_import D_8008C9B4, 0x2C
dll_gp_relocs
    .word WL_Vein_setup
    .word WL_Vein_control
    .word WL_Vein_free
dll_data_relocs
dll_got_end

dll_text

glabel WL_Vein_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel WL_Vein_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel WL_Vein_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x28
/* 0028 */ sw     $a2, 0x30($sp)
/* 002C */ mtc1   $zero, $f0
/* 0030 */ or     $a2, $a1, $zero
/* 0034 */ sw     $ra, 0x1C($sp)
/* 0038 */ sw     $gp, 0x18($sp)
/* 003C */ sw     $a1, 0x2C($sp)
/* 0040 */ or     $a3, $a0, $zero
/* 0044 */ sh     $zero, 0x0($a3)
/* 0048 */ lb     $t6, 0x18($a2)
/* 004C */ lw     $v1, 0xB8($a3)
/* 0050 */ addiu  $a0, $zero, 0x190
/* 0054 */ sll    $t7, $t6, 2
/* 0058 */ mtc1   $t7, $f4
/* 005C */ addiu  $a1, $zero, 0x258
/* 0060 */ cvt.s.w $f6, $f4
/* 0064 */ swc1   $f6, 0x0($v1)
/* 0068 */ lb     $t8, 0x19($a2)
/* 006C */ sh     $t8, 0x14($v1)
/* 0070 */ lh     $t9, 0x1A($a2)
/* 0074 */ sh     $t9, 0x16($v1)
/* 0078 */ lh     $t0, 0x1C($a2)
/* 007C */ sh     $zero, 0x1A($v1)
/* 0080 */ swc1   $f0, 0x4($v1)
/* 0084 */ swc1   $f0, 0x8($v1)
/* 0088 */ swc1   $f0, 0xC($v1)
/* 008C */ swc1   $f0, 0x10($v1)
/* 0090 */ sh     $t0, 0x18($v1)
/* 0094 */ lw     $t9, GOT_func_800155C4($gp)
/* 0098 */ sw     $v1, 0x24($sp)
/* 009C */ jalr   $t9
/* 00A0 */ nop
/* 00A4 */ lw     $v1, 0x24($sp)
/* 00A8 */ lw     $gp, 0x18($sp)
/* 00AC */ addiu  $a0, $zero, 0x64
/* 00B0 */ sh     $v0, 0x1C($v1)
/* 00B4 */ sh     $zero, 0x1E($v1)
/* 00B8 */ lw     $t9, GOT_func_800155C4($gp)
/* 00BC */ addiu  $a1, $zero, 0xC8
/* 00C0 */ jalr   $t9
/* 00C4 */ nop
/* 00C8 */ lw     $v1, 0x24($sp)
/* 00CC */ lw     $gp, 0x18($sp)
/* 00D0 */ addiu  $t1, $zero, -0x1
/* 00D4 */ sh     $v0, 0x20($v1)
/* 00D8 */ sh     $t1, 0x22($v1)
/* 00DC */ lw     $ra, 0x1C($sp)
/* 00E0 */ addiu  $sp, $sp, 0x28
/* 00E4 */ jr     $ra
/* 00E8 */ nop

# export 1
glabel WL_Vein_control
/* 00EC */ lui    $gp, 0x0
/* 00F0 */ ori    $gp, $gp, 0x0
/* 00F4 */ nop
/* 00F8 */ addiu  $sp, $sp, -0x48
/* 00FC */ sw     $s1, 0x24($sp)
/* 0100 */ or     $s1, $a0, $zero
/* 0104 */ sw     $ra, 0x2C($sp)
/* 0108 */ sw     $gp, 0x28($sp)
/* 010C */ sw     $s0, 0x20($sp)
/* 0110 */ lw     $t9, GOT_func_80023914($gp)
/* 0114 */ lw     $s0, 0xB8($s1)
/* 0118 */ jalr   $t9
/* 011C */ nop
/* 0120 */ beqz   $v0, .L290
/* 0124 */ lw     $gp, 0x28($sp)
/* 0128 */ lwc1   $f4, 0x18($s1)
/* 012C */ lwc1   $f6, 0x18($v0)
/* 0130 */ lw     $t9, GOT_sqrtf($gp)
/* 0134 */ sub.s  $f8, $f4, $f6
/* 0138 */ swc1   $f8, 0x38($sp)
/* 013C */ lwc1   $f16, 0x1C($v0)
/* 0140 */ lwc1   $f10, 0x1C($s1)
/* 0144 */ sub.s  $f18, $f10, $f16
/* 0148 */ lwc1   $f10, 0x38($sp)
/* 014C */ swc1   $f18, 0x3C($sp)
/* 0150 */ lwc1   $f6, 0x20($v0)
/* 0154 */ lwc1   $f4, 0x20($s1)
/* 0158 */ mul.s  $f16, $f10, $f10
/* 015C */ lwc1   $f18, 0x3C($sp)
/* 0160 */ sub.s  $f8, $f4, $f6
/* 0164 */ mul.s  $f4, $f18, $f18
/* 0168 */ swc1   $f8, 0x40($sp)
/* 016C */ lwc1   $f8, 0x40($sp)
/* 0170 */ mul.s  $f10, $f8, $f8
/* 0174 */ add.s  $f6, $f16, $f4
/* 0178 */ jalr   $t9
/* 017C */ add.s  $f12, $f10, $f6
/* 0180 */ lwc1   $f2, 0x0($s0)
/* 0184 */ lw     $gp, 0x28($sp)
/* 0188 */ c.le.s $f0, $f2
/* 018C */ nop
/* 0190 */ bc1fl  .L250
/* 0194 */ c.lt.s $f2, $f0
/* 0198 */ lh     $t6, 0x1A($s0)
/* 019C */ bnel   $t6, $zero, .L21C
/* 01A0 */ lh     $t1, 0x18($s0)
/* 01A4 */ lh     $a0, 0x16($s0)
/* 01A8 */ lw     $t9, GOT_dllLoad($gp)
/* 01AC */ addiu  $a1, $zero, 0x1
/* 01B0 */ addiu  $a0, $a0, 0x1000
/* 01B4 */ andi   $t7, $a0, 0xFFFF
/* 01B8 */ jalr   $t9
/* 01BC */ or     $a0, $t7, $zero
/* 01C0 */ sw     $v0, 0x30($sp)
/* 01C4 */ lh     $a1, 0x14($s0)
/* 01C8 */ addiu  $t8, $zero, -0x1
/* 01CC */ sw     $t8, 0x10($sp)
/* 01D0 */ sw     $zero, 0x14($sp)
/* 01D4 */ lw     $t9, 0x0($v0)
/* 01D8 */ lw     $gp, 0x28($sp)
/* 01DC */ or     $a0, $s1, $zero
/* 01E0 */ lw     $t9, 0x4($t9)
/* 01E4 */ or     $a2, $zero, $zero
/* 01E8 */ addiu  $a3, $zero, 0x1
/* 01EC */ jalr   $t9
/* 01F0 */ nop
/* 01F4 */ lw     $gp, 0x28($sp)
/* 01F8 */ sh     $v0, 0x22($s0)
/* 01FC */ lw     $a0, 0x30($sp)
/* 0200 */ lw     $t9, GOT_dllFree($gp)
/* 0204 */ jalr   $t9
/* 0208 */ nop
/* 020C */ lw     $gp, 0x28($sp)
/* 0210 */ addiu  $t0, $zero, 0x1
/* 0214 */ sh     $t0, 0x1A($s0)
/* 0218 */ lh     $t1, 0x18($s0)
.L21C:
/* 021C */ addiu  $at, $zero, 0x1
/* 0220 */ bnel   $t1, $at, .L294
/* 0224 */ lw     $ra, 0x2C($sp)
/* 0228 */ lw     $t3, GOT_D_8008C950($gp)
/* 022C */ lh     $t2, 0x1C($s0)
/* 0230 */ lh     $t5, 0x4($s1)
/* 0234 */ lbu    $t3, 0x0($t3)
/* 0238 */ multu  $t2, $t3
/* 023C */ mflo   $t4
/* 0240 */ addu   $t6, $t5, $t4
/* 0244 */ b      .L290
/* 0248 */ sh     $t6, 0x4($s1)
/* 024C */ c.lt.s $f2, $f0
.L250:
/* 0250 */ nop
/* 0254 */ bc1fl  .L294
/* 0258 */ lw     $ra, 0x2C($sp)
/* 025C */ lh     $t7, 0x1A($s0)
/* 0260 */ addiu  $at, $zero, 0x1
/* 0264 */ bnel   $t7, $at, .L294
/* 0268 */ lw     $ra, 0x2C($sp)
/* 026C */ lw     $t8, GOT_D_8008C9B8($gp)
/* 0270 */ addiu  $a0, $s0, 0x22
/* 0274 */ lw     $t8, 0x0($t8)
/* 0278 */ lw     $t9, 0x0($t8)
/* 027C */ lw     $t9, 0x20($t9)  # D_8008C9B8[7]
/* 0280 */ jalr   $t9
/* 0284 */ nop
/* 0288 */ lw     $gp, 0x28($sp)
/* 028C */ sh     $zero, 0x1A($s0)
.L290:
/* 0290 */ lw     $ra, 0x2C($sp)
.L294:
/* 0294 */ lw     $s0, 0x20($sp)
/* 0298 */ lw     $s1, 0x24($sp)
/* 029C */ jr     $ra
/* 02A0 */ addiu  $sp, $sp, 0x48

# export 2
glabel WL_Vein_update
/* 02A4 */ sw     $a0, 0x0($sp)
/* 02A8 */ jr     $ra
/* 02AC */ nop

# export 3
glabel WL_Vein_print
/* 02B0 */ sw     $a0, 0x0($sp)
/* 02B4 */ sw     $a1, 0x4($sp)
/* 02B8 */ sw     $a2, 0x8($sp)
/* 02BC */ sw     $a3, 0xC($sp)
/* 02C0 */ jr     $ra
/* 02C4 */ nop

# export 4
glabel WL_Vein_free
/* 02C8 */ lui    $gp, 0x0
/* 02CC */ ori    $gp, $gp, 0x0
/* 02D0 */ nop
/* 02D4 */ addiu  $sp, $sp, -0x20
/* 02D8 */ sw     $ra, 0x1C($sp)
/* 02DC */ sw     $gp, 0x18($sp)
/* 02E0 */ sw     $a0, 0x20($sp)
/* 02E4 */ sw     $a1, 0x24($sp)
/* 02E8 */ lw     $t6, GOT_D_8008C9B4($gp)
/* 02EC */ lw     $a0, 0x20($sp)
/* 02F0 */ lw     $t6, 0x0($t6)
/* 02F4 */ lw     $t7, 0x0($t6)
/* 02F8 */ lw     $t9, 0x18($t7)  # D_8008C9B4[5]
/* 02FC */ jalr   $t9
/* 0300 */ nop
/* 0304 */ lw     $gp, 0x18($sp)
/* 0308 */ lw     $a0, 0x20($sp)
/* 030C */ lw     $t8, GOT_D_8008C9B8($gp)
/* 0310 */ lw     $t8, 0x0($t8)
/* 0314 */ lw     $t0, 0x0($t8)
/* 0318 */ lw     $t9, 0x14($t0)  # D_8008C9B8[4]
/* 031C */ jalr   $t9
/* 0320 */ nop
/* 0324 */ lw     $gp, 0x18($sp)
/* 0328 */ lw     $ra, 0x1C($sp)
/* 032C */ addiu  $sp, $sp, 0x20
/* 0330 */ jr     $ra
/* 0334 */ nop

# export 5
glabel WL_Vein_getModelFlags
/* 0338 */ sw     $a0, 0x0($sp)
/* 033C */ or     $v0, $zero, $zero
/* 0340 */ jr     $ra
/* 0344 */ nop

# export 6
glabel WL_Vein_getStateSize
/* 0348 */ sw     $a0, 0x0($sp)
/* 034C */ sw     $a1, 0x4($sp)
/* 0350 */ addiu  $v0, $zero, 0x24
/* 0354 */ jr     $ra
/* 0358 */ nop
/* 035C */ nop

dll_data
data_0:
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
