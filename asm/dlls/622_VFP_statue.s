# DLL 622 (id 0x819D): VFP_statue (objects: VFP_statue, VFP_statueb, VFP_statuea)
# text 0x220, rodata 0x10, data 0x0, bss 0x0
.include "dll.inc"

dll_header 7, 1, 0
dll_ctor   VFP_statue_ctor
dll_dtor   VFP_statue_dtor
dll_export VFP_statue_setup  # 0
dll_export VFP_statue_control  # 1
dll_export VFP_statue_update  # 2
dll_export VFP_statue_print  # 3
dll_export VFP_statue_free  # 4
dll_export VFP_statue_getModelFlags  # 5
dll_export VFP_statue_getStateSize  # 6
dll_header_end

dll_got
got_import func_800147EC, 0x10
got_import gDLL_expgfx, 0x14
dll_gp_relocs
    .word VFP_statue_control
    .word VFP_statue_free
dll_data_relocs
dll_got_end

dll_text

glabel VFP_statue_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel VFP_statue_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel VFP_statue_setup
/* 0018 */ sw     $a2, 0x8($sp)
/* 001C */ lb     $t6, 0x18($a1)
/* 0020 */ lw     $v0, 0xB8($a0)
/* 0024 */ sll    $t7, $t6, 8
/* 0028 */ sh     $t7, 0x0($a0)
/* 002C */ lh     $t8, 0x1E($a1)
/* 0030 */ sh     $t8, 0x0($v0)
/* 0034 */ lhu    $t9, 0xB0($a0)
/* 0038 */ ori    $t0, $t9, 0x6000
/* 003C */ sh     $t0, 0xB0($a0)
/* 0040 */ jr     $ra
/* 0044 */ nop

# export 1
glabel VFP_statue_control
/* 0048 */ lui    $gp, 0x0
/* 004C */ ori    $gp, $gp, 0x0
/* 0050 */ nop
/* 0054 */ addiu  $sp, $sp, -0x28
/* 0058 */ sw     $ra, 0x1C($sp)
/* 005C */ sw     $gp, 0x18($sp)
/* 0060 */ or     $a1, $a0, $zero
/* 0064 */ lh     $v0, 0x46($a1)
/* 0068 */ addiu  $at, $zero, 0x3A6
/* 006C */ lw     $v1, 0x4C($a1)
/* 0070 */ beq    $v0, $at, .L94
/* 0074 */ lw     $a2, 0xB8($a1)
/* 0078 */ addiu  $at, $zero, 0x3AD
/* 007C */ beq    $v0, $at, .L180
/* 0080 */ addiu  $at, $zero, 0x3AE
/* 0084 */ beql   $v0, $at, .L184
/* 0088 */ lw     $ra, 0x1C($sp)
/* 008C */ b      .L184
/* 0090 */ lw     $ra, 0x1C($sp)
.L94:
/* 0094 */ lw     $t9, GOT_func_800147EC($gp)
/* 0098 */ lh     $a0, 0x0($a2)
/* 009C */ sw     $a2, 0x20($sp)
/* 00A0 */ sw     $a1, 0x28($sp)
/* 00A4 */ jalr   $t9
/* 00A8 */ sw     $v1, 0x24($sp)
/* 00AC */ lw     $gp, 0x18($sp)
/* 00B0 */ lw     $v1, 0x24($sp)
/* 00B4 */ lw     $a1, 0x28($sp)
/* 00B8 */ beqz   $v0, .L118
/* 00BC */ lw     $a2, 0x20($sp)
/* 00C0 */ lui    $at, 0x41F0
/* 00C4 */ mtc1   $at, $f12
/* 00C8 */ lwc1   $f4, 0x8($v1)
/* 00CC */ lwc1   $f0, 0xC($a1)
/* 00D0 */ sub.s  $f6, $f4, $f12
/* 00D4 */ c.lt.s $f6, $f0
/* 00D8 */ nop
/* 00DC */ bc1f   .L118
/* 00E0 */ nop
/* 00E4 */ lw     $at, GOT_ro($gp)
/* 00E8 */ lwc1   $f8, %lo(ro_0)($at)
/* 00EC */ sub.s  $f10, $f0, $f8
/* 00F0 */ swc1   $f10, 0xC($a1)
/* 00F4 */ lwc1   $f16, 0x8($v1)
/* 00F8 */ lwc1   $f18, 0xC($a1)
/* 00FC */ sub.s  $f2, $f16, $f12
/* 0100 */ c.lt.s $f18, $f2
/* 0104 */ nop
/* 0108 */ bc1fl  .L184
/* 010C */ lw     $ra, 0x1C($sp)
/* 0110 */ b      .L180
/* 0114 */ swc1   $f2, 0xC($a1)
.L118:
/* 0118 */ lw     $t9, GOT_func_800147EC($gp)
/* 011C */ lh     $a0, 0x0($a2)
/* 0120 */ sw     $a1, 0x28($sp)
/* 0124 */ jalr   $t9
/* 0128 */ sw     $v1, 0x24($sp)
/* 012C */ lw     $gp, 0x18($sp)
/* 0130 */ lw     $v1, 0x24($sp)
/* 0134 */ bnez   $v0, .L180
/* 0138 */ lw     $a1, 0x28($sp)
/* 013C */ lwc1   $f0, 0xC($a1)
/* 0140 */ lwc1   $f4, 0x8($v1)
/* 0144 */ c.lt.s $f0, $f4
/* 0148 */ nop
/* 014C */ bc1fl  .L184
/* 0150 */ lw     $ra, 0x1C($sp)
/* 0154 */ lw     $at, GOT_ro($gp)
/* 0158 */ lwc1   $f6, %lo(ro_4)($at)
/* 015C */ add.s  $f8, $f0, $f6
/* 0160 */ swc1   $f8, 0xC($a1)
/* 0164 */ lwc1   $f10, 0xC($a1)
/* 0168 */ lwc1   $f2, 0x8($v1)
/* 016C */ c.lt.s $f2, $f10
/* 0170 */ nop
/* 0174 */ bc1fl  .L184
/* 0178 */ lw     $ra, 0x1C($sp)
/* 017C */ swc1   $f2, 0xC($a1)
.L180:
/* 0180 */ lw     $ra, 0x1C($sp)
.L184:
/* 0184 */ addiu  $sp, $sp, 0x28
/* 0188 */ jr     $ra
/* 018C */ nop

# export 2
glabel VFP_statue_update
/* 0190 */ sw     $a0, 0x0($sp)
/* 0194 */ jr     $ra
/* 0198 */ nop

# export 3
glabel VFP_statue_print
/* 019C */ sw     $a0, 0x0($sp)
/* 01A0 */ sw     $a1, 0x4($sp)
/* 01A4 */ sw     $a2, 0x8($sp)
/* 01A8 */ sw     $a3, 0xC($sp)
/* 01AC */ jr     $ra
/* 01B0 */ nop

# export 4
glabel VFP_statue_free
/* 01B4 */ lui    $gp, 0x0
/* 01B8 */ ori    $gp, $gp, 0x0
/* 01BC */ nop
/* 01C0 */ addiu  $sp, $sp, -0x20
/* 01C4 */ sw     $ra, 0x1C($sp)
/* 01C8 */ sw     $gp, 0x18($sp)
/* 01CC */ sw     $a1, 0x24($sp)
/* 01D0 */ lw     $t6, GOT_gDLL_expgfx($gp)
/* 01D4 */ lw     $t6, 0x0($t6)
/* 01D8 */ lw     $t7, 0x0($t6)
/* 01DC */ lw     $t9, 0x18($t7)  # gDLL_expgfx[5]
/* 01E0 */ jalr   $t9
/* 01E4 */ nop
/* 01E8 */ lw     $gp, 0x18($sp)
/* 01EC */ lw     $ra, 0x1C($sp)
/* 01F0 */ addiu  $sp, $sp, 0x20
/* 01F4 */ jr     $ra
/* 01F8 */ nop

# export 5
glabel VFP_statue_getModelFlags
/* 01FC */ sw     $a0, 0x0($sp)
/* 0200 */ or     $v0, $zero, $zero
/* 0204 */ jr     $ra
/* 0208 */ nop

# export 6
glabel VFP_statue_getStateSize
/* 020C */ sw     $a0, 0x0($sp)
/* 0210 */ sw     $a1, 0x4($sp)
/* 0214 */ addiu  $v0, $zero, 0x4
/* 0218 */ jr     $ra
/* 021C */ nop

dll_rodata
ro_0:
    .word 0x3ECCCCCD  # 0.4f
ro_4:
    .word 0x3E4CCCCD  # 0.2f
    .word 0x00000000
    .word 0x00000000
