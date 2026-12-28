# DLL 613 (id 0x8194): WL_SpiritSet (objects: WL_SpiritSet)
# text 0x150, rodata 0x10, data 0x0, bss 0x0
.include "dll.inc"

dll_header 7, 1, 0
dll_ctor   WL_SpiritSet_ctor
dll_dtor   WL_SpiritSet_dtor
dll_export WL_SpiritSet_setup  # 0
dll_export WL_SpiritSet_control  # 1
dll_export WL_SpiritSet_update  # 2
dll_export WL_SpiritSet_print  # 3
dll_export WL_SpiritSet_free  # 4
dll_export WL_SpiritSet_getModelFlags  # 5
dll_export WL_SpiritSet_getStateSize  # 6
dll_header_end

dll_got
got_import func_800147EC, 0x10
got_import func_80035000, 0x14
dll_gp_relocs
    .word WL_SpiritSet_setup
    .word WL_SpiritSet_print
dll_data_relocs
dll_got_end

dll_text

glabel WL_SpiritSet_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel WL_SpiritSet_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel WL_SpiritSet_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ sw     $a2, 0x8($sp)
/* 0028 */ lb     $t6, 0x18($a1)
/* 002C */ lh     $t8, 0x46($a0)
/* 0030 */ addiu  $at, $zero, 0x264
/* 0034 */ sll    $t7, $t6, 8
/* 0038 */ lw     $v0, 0xB8($a0)
/* 003C */ bne    $t8, $at, .L50
/* 0040 */ sh     $t7, 0x0($a0)
/* 0044 */ lw     $at, GOT_ro($gp)
/* 0048 */ lwc1   $f4, %lo(ro_0)($at)
/* 004C */ swc1   $f4, 0x8($a0)
.L50:
/* 0050 */ lh     $t9, 0x1E($a1)
/* 0054 */ sh     $t9, 0x0($v0)
/* 0058 */ jr     $ra
/* 005C */ nop

# export 1
glabel WL_SpiritSet_control
/* 0060 */ sw     $a0, 0x0($sp)
/* 0064 */ jr     $ra
/* 0068 */ nop

# export 2
glabel WL_SpiritSet_update
/* 006C */ sw     $a0, 0x0($sp)
/* 0070 */ jr     $ra
/* 0074 */ nop

# export 3
glabel WL_SpiritSet_print
/* 0078 */ lui    $gp, 0x0
/* 007C */ ori    $gp, $gp, 0x0
/* 0080 */ nop
/* 0084 */ addiu  $sp, $sp, -0x28
/* 0088 */ sw     $ra, 0x24($sp)
/* 008C */ sw     $gp, 0x20($sp)
/* 0090 */ sw     $a0, 0x28($sp)
/* 0094 */ sw     $a1, 0x2C($sp)
/* 0098 */ sw     $a2, 0x30($sp)
/* 009C */ sw     $a3, 0x34($sp)
/* 00A0 */ lw     $t6, 0x28($sp)
/* 00A4 */ addiu  $at, $zero, -0x1
/* 00A8 */ lw     $v0, 0xB8($t6)
/* 00AC */ lh     $a0, 0x0($v0)
/* 00B0 */ beql   $a0, $at, .LD0
/* 00B4 */ lb     $t7, 0x3F($sp)
/* 00B8 */ lw     $t9, GOT_func_800147EC($gp)
/* 00BC */ jalr   $t9
/* 00C0 */ nop
/* 00C4 */ beqz   $v0, .L104
/* 00C8 */ lw     $gp, 0x20($sp)
/* 00CC */ lb     $t7, 0x3F($sp)
.LD0:
/* 00D0 */ lw     $a0, 0x28($sp)
/* 00D4 */ lw     $a1, 0x2C($sp)
/* 00D8 */ beqz   $t7, .L104
/* 00DC */ lw     $a2, 0x30($sp)
/* 00E0 */ lw     $t9, GOT_func_80035000($gp)
/* 00E4 */ lui    $at, 0x3F80
/* 00E8 */ mtc1   $at, $f4
/* 00EC */ lw     $t8, 0x38($sp)
/* 00F0 */ lw     $a3, 0x34($sp)
/* 00F4 */ swc1   $f4, 0x14($sp)
/* 00F8 */ jalr   $t9
/* 00FC */ sw     $t8, 0x10($sp)
/* 0100 */ lw     $gp, 0x20($sp)
.L104:
/* 0104 */ lw     $ra, 0x24($sp)
/* 0108 */ addiu  $sp, $sp, 0x28
/* 010C */ jr     $ra
/* 0110 */ nop

# export 4
glabel WL_SpiritSet_free
/* 0114 */ sw     $a0, 0x0($sp)
/* 0118 */ sw     $a1, 0x4($sp)
/* 011C */ jr     $ra
/* 0120 */ nop

# export 5
glabel WL_SpiritSet_getModelFlags
/* 0124 */ sw     $a0, 0x0($sp)
/* 0128 */ or     $v0, $zero, $zero
/* 012C */ jr     $ra
/* 0130 */ nop

# export 6
glabel WL_SpiritSet_getStateSize
/* 0134 */ sw     $a0, 0x0($sp)
/* 0138 */ sw     $a1, 0x4($sp)
/* 013C */ addiu  $v0, $zero, 0x2
/* 0140 */ jr     $ra
/* 0144 */ nop
/* 0148 */ nop
/* 014C */ nop

dll_rodata
ro_0:
    .word 0x3C0B4396  # 0.0085f
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
