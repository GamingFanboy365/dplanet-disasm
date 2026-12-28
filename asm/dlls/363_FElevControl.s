# DLL 363 (id 0x809A): FElevControl (objects: FElevControl)
# text 0x100, rodata 0x0, data 0x0, bss 0x0
.include "dll.inc"

dll_header 7, 1, 0
dll_ctor   FElevControl_ctor
dll_dtor   FElevControl_dtor
dll_export FElevControl_setup  # 0
dll_export FElevControl_control  # 1
dll_export FElevControl_update  # 2
dll_export FElevControl_print  # 3
dll_export FElevControl_free  # 4
dll_export FElevControl_getModelFlags  # 5
dll_export FElevControl_getStateSize  # 6
dll_header_end

dll_got
got_import objAllocMessages, 0x10
got_import objDrawModel, 0x14
dll_gp_relocs
    .word FElevControl_setup
    .word FElevControl_print
dll_data_relocs
dll_got_end

dll_text

glabel FElevControl_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel FElevControl_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel FElevControl_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x20
/* 0028 */ sw     $ra, 0x1C($sp)
/* 002C */ sw     $gp, 0x18($sp)
/* 0030 */ sw     $a1, 0x24($sp)
/* 0034 */ sw     $a2, 0x28($sp)
/* 0038 */ lw     $t9, GOT_objAllocMessages($gp)
/* 003C */ addiu  $a1, $zero, 0x2
/* 0040 */ jalr   $t9
/* 0044 */ nop
/* 0048 */ lw     $gp, 0x18($sp)
/* 004C */ lw     $ra, 0x1C($sp)
/* 0050 */ addiu  $sp, $sp, 0x20
/* 0054 */ jr     $ra
/* 0058 */ nop

# export 1
glabel FElevControl_control
/* 005C */ sw     $a0, 0x0($sp)
/* 0060 */ jr     $ra
/* 0064 */ nop

# export 2
glabel FElevControl_update
/* 0068 */ sw     $a0, 0x0($sp)
/* 006C */ jr     $ra
/* 0070 */ nop

# export 3
glabel FElevControl_print
/* 0074 */ lui    $gp, 0x0
/* 0078 */ ori    $gp, $gp, 0x0
/* 007C */ nop
/* 0080 */ addiu  $sp, $sp, -0x28
/* 0084 */ sw     $ra, 0x24($sp)
/* 0088 */ sw     $gp, 0x20($sp)
/* 008C */ lb     $t6, 0x3F($sp)
/* 0090 */ lw     $t7, 0x38($sp)
/* 0094 */ lui    $at, 0x3F80
/* 0098 */ beql   $t6, $zero, .LBC
/* 009C */ lw     $ra, 0x24($sp)
/* 00A0 */ lw     $t9, GOT_objDrawModel($gp)
/* 00A4 */ mtc1   $at, $f18
/* 00A8 */ sw     $t7, 0x10($sp)
/* 00AC */ jalr   $t9
/* 00B0 */ swc1   $f18, 0x14($sp)
/* 00B4 */ lw     $gp, 0x20($sp)
/* 00B8 */ lw     $ra, 0x24($sp)
.LBC:
/* 00BC */ addiu  $sp, $sp, 0x28
/* 00C0 */ jr     $ra
/* 00C4 */ nop

# export 4
glabel FElevControl_free
/* 00C8 */ sw     $a0, 0x0($sp)
/* 00CC */ sw     $a1, 0x4($sp)
/* 00D0 */ jr     $ra
/* 00D4 */ nop

# export 5
glabel FElevControl_getModelFlags
/* 00D8 */ sw     $a0, 0x0($sp)
/* 00DC */ or     $v0, $zero, $zero
/* 00E0 */ jr     $ra
/* 00E4 */ nop

# export 6
glabel FElevControl_getStateSize
/* 00E8 */ sw     $a0, 0x0($sp)
/* 00EC */ sw     $a1, 0x4($sp)
/* 00F0 */ or     $v0, $zero, $zero
/* 00F4 */ jr     $ra
/* 00F8 */ nop
/* 00FC */ nop
