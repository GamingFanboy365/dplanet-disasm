# DLL 484 (id 0x8113): NWSH_Sacrifice (objects: NWSH_Sacrifice)
# text 0x210, rodata 0x10, data 0x10, bss 0x0
.include "dll.inc"

dll_header 7, 1, 1
dll_ctor   NWSH_Sacrifice_ctor
dll_dtor   NWSH_Sacrifice_dtor
dll_export NWSH_Sacrifice_setup  # 0
dll_export NWSH_Sacrifice_control  # 1
dll_export NWSH_Sacrifice_update  # 2
dll_export NWSH_Sacrifice_print  # 3
dll_export NWSH_Sacrifice_free  # 4
dll_export NWSH_Sacrifice_getModelFlags  # 5
dll_export NWSH_Sacrifice_getStateSize  # 6
dll_header_end

dll_got
got_import func_80014670, 0x10
got_import func_80023914, 0x14
got_import func_8001621C, 0x18
got_import func_800147EC, 0x1C
got_import gDLL_expgfx, 0x20
dll_gp_relocs
    .word NWSH_Sacrifice_setup
    .word NWSH_Sacrifice_control
    .word NWSH_Sacrifice_free
dll_data_relocs
dll_got_end

dll_text

glabel NWSH_Sacrifice_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel NWSH_Sacrifice_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel NWSH_Sacrifice_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x20
/* 0028 */ sw     $a2, 0x28($sp)
/* 002C */ or     $a2, $a1, $zero
/* 0030 */ sw     $ra, 0x1C($sp)
/* 0034 */ sw     $gp, 0x18($sp)
/* 0038 */ sw     $a1, 0x24($sp)
/* 003C */ or     $a3, $a0, $zero
/* 0040 */ lw     $v0, 0xB8($a3)
/* 0044 */ sh     $zero, 0x0($a3)
/* 0048 */ addiu  $t6, $zero, 0xA
/* 004C */ sh     $t6, 0x10($v0)
/* 0050 */ lh     $v1, 0x1A($a2)
/* 0054 */ blez   $v1, .L60
/* 0058 */ sra    $t7, $v1, 8
/* 005C */ sh     $t7, 0x10($v0)
.L60:
/* 0060 */ lb     $t8, 0x18($a2)
/* 0064 */ lw     $at, GOT_ro($gp)
/* 0068 */ addiu  $a0, $zero, 0x1CC
/* 006C */ sll    $t9, $t8, 2
/* 0070 */ mtc1   $t9, $f4
/* 0074 */ or     $a1, $zero, $zero
/* 0078 */ cvt.s.w $f6, $f4
/* 007C */ swc1   $f6, 0x0($v0)
/* 0080 */ lb     $t0, 0x19($a2)
/* 0084 */ sh     $t0, 0x4($v0)
/* 0088 */ lh     $t1, 0x1C($a2)
/* 008C */ sh     $t1, 0x8($v0)
/* 0090 */ lwc1   $f8, %lo(ro_0)($at)
/* 0094 */ swc1   $f8, 0x8($a3)
/* 0098 */ lh     $t2, 0x1E($a2)
/* 009C */ sh     $zero, 0xE($v0)
/* 00A0 */ sh     $t2, 0xC($v0)
/* 00A4 */ lw     $t9, GOT_func_80014670($gp)
/* 00A8 */ jalr   $t9
/* 00AC */ nop
/* 00B0 */ lw     $gp, 0x18($sp)
/* 00B4 */ lw     $ra, 0x1C($sp)
/* 00B8 */ addiu  $sp, $sp, 0x20
/* 00BC */ jr     $ra
/* 00C0 */ nop

# export 1
glabel NWSH_Sacrifice_control
/* 00C4 */ lui    $gp, 0x0
/* 00C8 */ ori    $gp, $gp, 0x0
/* 00CC */ nop
/* 00D0 */ addiu  $sp, $sp, -0x28
/* 00D4 */ sw     $ra, 0x1C($sp)
/* 00D8 */ sw     $gp, 0x18($sp)
/* 00DC */ sw     $a0, 0x28($sp)
/* 00E0 */ lw     $t6, 0x28($sp)
/* 00E4 */ lw     $t9, GOT_func_80023914($gp)
/* 00E8 */ lw     $t7, 0xB8($t6)
/* 00EC */ jalr   $t9
/* 00F0 */ sw     $t7, 0x24($sp)
/* 00F4 */ beqz   $v0, .L168
/* 00F8 */ lw     $gp, 0x18($sp)
/* 00FC */ lw     $t9, GOT_func_8001621C($gp)
/* 0100 */ lw     $a0, 0x28($sp)
/* 0104 */ addiu  $a1, $v0, 0x18
/* 0108 */ jalr   $t9
/* 010C */ addiu  $a0, $a0, 0x18
/* 0110 */ lw     $t8, 0x24($sp)
/* 0114 */ lw     $gp, 0x18($sp)
/* 0118 */ lh     $t9, 0x10($t8)
/* 011C */ mtc1   $t9, $f4
/* 0120 */ nop
/* 0124 */ cvt.s.w $f6, $f4
/* 0128 */ c.lt.s $f0, $f6
/* 012C */ nop
/* 0130 */ bc1fl  .L16C
/* 0134 */ lw     $ra, 0x1C($sp)
/* 0138 */ lw     $t9, GOT_func_800147EC($gp)
/* 013C */ addiu  $a0, $zero, 0x1CB
/* 0140 */ jalr   $t9
/* 0144 */ nop
/* 0148 */ beqz   $v0, .L168
/* 014C */ lw     $gp, 0x18($sp)
/* 0150 */ lw     $t9, GOT_func_80014670($gp)
/* 0154 */ addiu  $a0, $zero, 0x1CC
/* 0158 */ addiu  $a1, $zero, 0x1
/* 015C */ jalr   $t9
/* 0160 */ nop
/* 0164 */ lw     $gp, 0x18($sp)
.L168:
/* 0168 */ lw     $ra, 0x1C($sp)
.L16C:
/* 016C */ addiu  $sp, $sp, 0x28
/* 0170 */ jr     $ra
/* 0174 */ nop

# export 2
glabel NWSH_Sacrifice_update
/* 0178 */ sw     $a0, 0x0($sp)
/* 017C */ jr     $ra
/* 0180 */ nop

# export 3
glabel NWSH_Sacrifice_print
/* 0184 */ sw     $a0, 0x0($sp)
/* 0188 */ sw     $a1, 0x4($sp)
/* 018C */ sw     $a2, 0x8($sp)
/* 0190 */ sw     $a3, 0xC($sp)
/* 0194 */ jr     $ra
/* 0198 */ nop

# export 4
glabel NWSH_Sacrifice_free
/* 019C */ lui    $gp, 0x0
/* 01A0 */ ori    $gp, $gp, 0x0
/* 01A4 */ nop
/* 01A8 */ addiu  $sp, $sp, -0x20
/* 01AC */ sw     $ra, 0x1C($sp)
/* 01B0 */ sw     $gp, 0x18($sp)
/* 01B4 */ sw     $a1, 0x24($sp)
/* 01B8 */ lw     $t6, GOT_gDLL_expgfx($gp)
/* 01BC */ lw     $t6, 0x0($t6)
/* 01C0 */ lw     $t7, 0x0($t6)
/* 01C4 */ lw     $t9, 0x18($t7)  # gDLL_expgfx[5]
/* 01C8 */ jalr   $t9
/* 01CC */ nop
/* 01D0 */ lw     $gp, 0x18($sp)
/* 01D4 */ lw     $ra, 0x1C($sp)
/* 01D8 */ addiu  $sp, $sp, 0x20
/* 01DC */ jr     $ra
/* 01E0 */ nop

# export 5
glabel NWSH_Sacrifice_getModelFlags
/* 01E4 */ sw     $a0, 0x0($sp)
/* 01E8 */ or     $v0, $zero, $zero
/* 01EC */ jr     $ra
/* 01F0 */ nop

# export 6
glabel NWSH_Sacrifice_getStateSize
/* 01F4 */ sw     $a0, 0x0($sp)
/* 01F8 */ sw     $a1, 0x4($sp)
/* 01FC */ addiu  $v0, $zero, 0x14
/* 0200 */ jr     $ra
/* 0204 */ nop
/* 0208 */ nop
/* 020C */ nop

dll_rodata
ro_0:
    .word 0x3DCCCCCD  # 0.1f
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000

dll_data
data_0:
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
