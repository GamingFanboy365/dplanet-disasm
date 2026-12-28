# DLL 700 (id 0x81EB): BossDrakor_Dumm (objects: BossDrakor_Dumm)
# text 0x120, rodata 0x0, data 0x0, bss 0x0
.include "dll.inc"

dll_header 7, 1, 0
dll_ctor   BossDrakor_Dumm_ctor
dll_dtor   BossDrakor_Dumm_dtor
dll_export BossDrakor_Dumm_setup  # 0
dll_export BossDrakor_Dumm_control  # 1
dll_export BossDrakor_Dumm_update  # 2
dll_export BossDrakor_Dumm_print  # 3
dll_export BossDrakor_Dumm_free  # 4
dll_export BossDrakor_Dumm_getModelFlags  # 5
dll_export BossDrakor_Dumm_getStateSize  # 6
dll_header_end

dll_got
got_import func_80003800, 0x10
dll_gp_relocs
    .word BossDrakor_Dumm_control
dll_data_relocs
dll_got_end

dll_text

glabel BossDrakor_Dumm_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel BossDrakor_Dumm_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel BossDrakor_Dumm_setup
/* 0018 */ sw     $a1, 0x4($sp)
/* 001C */ sw     $a2, 0x8($sp)
/* 0020 */ lhu    $t6, 0xB0($a0)
/* 0024 */ sb     $zero, 0x36($a0)
/* 0028 */ ori    $t7, $t6, 0x6000
/* 002C */ sh     $t7, 0xB0($a0)
/* 0030 */ jr     $ra
/* 0034 */ nop

# export 1
glabel BossDrakor_Dumm_control
/* 0038 */ lui    $gp, 0x0
/* 003C */ ori    $gp, $gp, 0x0
/* 0040 */ nop
/* 0044 */ addiu  $sp, $sp, -0x20
/* 0048 */ sw     $ra, 0x1C($sp)
/* 004C */ sw     $gp, 0x18($sp)
/* 0050 */ lw     $t9, GOT_func_80003800($gp)
/* 0054 */ sw     $a0, 0x20($sp)
/* 0058 */ jalr   $t9
/* 005C */ nop
/* 0060 */ lw     $a0, 0x20($sp)
/* 0064 */ lwc1   $f4, 0x14($v0)
/* 0068 */ lw     $gp, 0x18($sp)
/* 006C */ swc1   $f4, 0xC($a0)
/* 0070 */ lwc1   $f6, 0x10($v0)
/* 0074 */ swc1   $f6, 0x10($a0)
/* 0078 */ lwc1   $f8, 0xC($v0)
/* 007C */ swc1   $f8, 0x14($a0)
/* 0080 */ lwc1   $f10, 0x4C($v0)
/* 0084 */ swc1   $f10, 0x18($a0)
/* 0088 */ lwc1   $f16, 0x48($v0)
/* 008C */ swc1   $f16, 0x1C($a0)
/* 0090 */ lwc1   $f18, 0x44($v0)
/* 0094 */ swc1   $f18, 0x20($a0)
/* 0098 */ lh     $t6, 0x4($v0)
/* 009C */ sh     $t6, 0x4($a0)
/* 00A0 */ lh     $t7, 0x2($v0)
/* 00A4 */ sh     $t7, 0x2($a0)
/* 00A8 */ lh     $t8, 0x0($v0)
/* 00AC */ sh     $t8, 0x0($a0)
/* 00B0 */ lw     $ra, 0x1C($sp)
/* 00B4 */ jr     $ra
/* 00B8 */ addiu  $sp, $sp, 0x20

# export 2
glabel BossDrakor_Dumm_update
/* 00BC */ sw     $a0, 0x0($sp)
/* 00C0 */ jr     $ra
/* 00C4 */ nop

# export 3
glabel BossDrakor_Dumm_print
/* 00C8 */ sw     $a0, 0x0($sp)
/* 00CC */ sw     $a1, 0x4($sp)
/* 00D0 */ sw     $a2, 0x8($sp)
/* 00D4 */ sw     $a3, 0xC($sp)
/* 00D8 */ jr     $ra
/* 00DC */ nop

# export 4
glabel BossDrakor_Dumm_free
/* 00E0 */ sw     $a0, 0x0($sp)
/* 00E4 */ sw     $a1, 0x4($sp)
/* 00E8 */ jr     $ra
/* 00EC */ nop

# export 5
glabel BossDrakor_Dumm_getModelFlags
/* 00F0 */ sw     $a0, 0x0($sp)
/* 00F4 */ or     $v0, $zero, $zero
/* 00F8 */ jr     $ra
/* 00FC */ nop

# export 6
glabel BossDrakor_Dumm_getStateSize
/* 0100 */ sw     $a0, 0x0($sp)
/* 0104 */ sw     $a1, 0x4($sp)
/* 0108 */ or     $v0, $zero, $zero
/* 010C */ jr     $ra
/* 0110 */ nop
/* 0114 */ nop
/* 0118 */ nop
/* 011C */ nop
