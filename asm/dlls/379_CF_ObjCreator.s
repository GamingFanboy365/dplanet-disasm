# DLL 379 (id 0x80AA): CF_ObjCreator (objects: CF_ObjCreator)
# text 0xD0, rodata 0x0, data 0x0, bss 0x0
.include "dll.inc"

dll_header 7, 1, 0
dll_ctor   CF_ObjCreator_ctor
dll_dtor   CF_ObjCreator_dtor
dll_export CF_ObjCreator_setup  # 0
dll_export CF_ObjCreator_control  # 1
dll_export CF_ObjCreator_update  # 2
dll_export CF_ObjCreator_print  # 3
dll_export CF_ObjCreator_free  # 4
dll_export CF_ObjCreator_getModelFlags  # 5
dll_export CF_ObjCreator_getStateSize  # 6
dll_header_end

dll_got
got_import func_80035000, 0x10
dll_gp_relocs
    .word CF_ObjCreator_print
dll_data_relocs
dll_got_end

dll_text

glabel CF_ObjCreator_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel CF_ObjCreator_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel CF_ObjCreator_setup
/* 0018 */ sw     $a2, 0x8($sp)
/* 001C */ lb     $t6, 0x1E($a1)
/* 0020 */ sll    $t7, $t6, 8
/* 0024 */ sh     $t7, 0x0($a0)
/* 0028 */ jr     $ra
/* 002C */ nop

# export 1
glabel CF_ObjCreator_control
/* 0030 */ sw     $a0, 0x0($sp)
/* 0034 */ jr     $ra
/* 0038 */ nop

# export 2
glabel CF_ObjCreator_update
/* 003C */ sw     $a0, 0x0($sp)
/* 0040 */ jr     $ra
/* 0044 */ nop

# export 3
glabel CF_ObjCreator_print
/* 0048 */ lui    $gp, 0x0
/* 004C */ ori    $gp, $gp, 0x0
/* 0050 */ nop
/* 0054 */ addiu  $sp, $sp, -0x28
/* 0058 */ sw     $ra, 0x24($sp)
/* 005C */ sw     $gp, 0x20($sp)
/* 0060 */ lb     $t6, 0x3F($sp)
/* 0064 */ lw     $t7, 0x38($sp)
/* 0068 */ lui    $at, 0x3F80
/* 006C */ beql   $t6, $zero, .L90
/* 0070 */ lw     $ra, 0x24($sp)
/* 0074 */ lw     $t9, GOT_func_80035000($gp)
/* 0078 */ mtc1   $at, $f18
/* 007C */ sw     $t7, 0x10($sp)
/* 0080 */ jalr   $t9
/* 0084 */ swc1   $f18, 0x14($sp)
/* 0088 */ lw     $gp, 0x20($sp)
/* 008C */ lw     $ra, 0x24($sp)
.L90:
/* 0090 */ addiu  $sp, $sp, 0x28
/* 0094 */ jr     $ra
/* 0098 */ nop

# export 4
glabel CF_ObjCreator_free
/* 009C */ sw     $a0, 0x0($sp)
/* 00A0 */ sw     $a1, 0x4($sp)
/* 00A4 */ jr     $ra
/* 00A8 */ nop

# export 5
glabel CF_ObjCreator_getModelFlags
/* 00AC */ sw     $a0, 0x0($sp)
/* 00B0 */ or     $v0, $zero, $zero
/* 00B4 */ jr     $ra
/* 00B8 */ nop

# export 6
glabel CF_ObjCreator_getStateSize
/* 00BC */ sw     $a0, 0x0($sp)
/* 00C0 */ sw     $a1, 0x4($sp)
/* 00C4 */ or     $v0, $zero, $zero
/* 00C8 */ jr     $ra
/* 00CC */ nop
