# DLL 553 (id 0x8158): WGmutant (objects: WGmutant)
# text 0x120, rodata 0x0, data 0x0, bss 0x0
.include "dll.inc"

dll_header 7, 1, 0
dll_ctor   WGmutant_ctor
dll_dtor   WGmutant_dtor
dll_export WGmutant_setup  # 0
dll_export WGmutant_control  # 1
dll_export WGmutant_update  # 2
dll_export WGmutant_print  # 3
dll_export WGmutant_free  # 4
dll_export WGmutant_getModelFlags  # 5
dll_export WGmutant_getStateSize  # 6
dll_header_end

dll_got
got_import objDrawModel, 0x10
dll_gp_relocs
    .word WGmutant_setup
    .word WGmutant_print
dll_data_relocs
dll_got_end

dll_text

glabel WGmutant_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel WGmutant_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel WGmutant_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ sw     $a2, 0x8($sp)
/* 0028 */ lw     $v0, 0xB8($a0)
/* 002C */ addiu  $t6, $zero, 0x1
/* 0030 */ lw     $t9, GOT_text($gp)
/* 0034 */ sb     $zero, 0x0($v0)
/* 0038 */ sb     $t6, 0x1($v0)
/* 003C */ lbu    $t7, 0x1F($a1)
/* 0040 */ addiu  $t9, $t9, %lo(WGmutant_emptySeqCallback)
/* 0044 */ sw     $t9, 0xBC($a0)
/* 0048 */ sll    $t8, $t7, 8
/* 004C */ sh     $t8, 0x0($a0)
/* 0050 */ jr     $ra
/* 0054 */ nop

# export 1
glabel WGmutant_control
/* 0058 */ sw     $a0, 0x0($sp)
/* 005C */ jr     $ra
/* 0060 */ nop

# export 2
glabel WGmutant_update
/* 0064 */ sw     $a0, 0x0($sp)
/* 0068 */ jr     $ra
/* 006C */ nop

# export 3
glabel WGmutant_print
/* 0070 */ lui    $gp, 0x0
/* 0074 */ ori    $gp, $gp, 0x0
/* 0078 */ nop
/* 007C */ addiu  $sp, $sp, -0x28
/* 0080 */ sw     $ra, 0x24($sp)
/* 0084 */ sw     $gp, 0x20($sp)
/* 0088 */ lb     $t6, 0x3F($sp)
/* 008C */ lw     $t7, 0x38($sp)
/* 0090 */ lui    $at, 0x3F80
/* 0094 */ beql   $t6, $zero, .LB8
/* 0098 */ lw     $ra, 0x24($sp)
/* 009C */ lw     $t9, GOT_objDrawModel($gp)
/* 00A0 */ mtc1   $at, $f18
/* 00A4 */ sw     $t7, 0x10($sp)
/* 00A8 */ jalr   $t9
/* 00AC */ swc1   $f18, 0x14($sp)
/* 00B0 */ lw     $gp, 0x20($sp)
/* 00B4 */ lw     $ra, 0x24($sp)
.LB8:
/* 00B8 */ addiu  $sp, $sp, 0x28
/* 00BC */ jr     $ra
/* 00C0 */ nop

# export 4
glabel WGmutant_free
/* 00C4 */ sw     $a0, 0x0($sp)
/* 00C8 */ sw     $a1, 0x4($sp)
/* 00CC */ jr     $ra
/* 00D0 */ nop

# export 5
glabel WGmutant_getModelFlags
/* 00D4 */ sw     $a0, 0x0($sp)
/* 00D8 */ or     $v0, $zero, $zero
/* 00DC */ jr     $ra
/* 00E0 */ nop

# export 6
glabel WGmutant_getStateSize
/* 00E4 */ sw     $a0, 0x0($sp)
/* 00E8 */ sw     $a1, 0x4($sp)
/* 00EC */ addiu  $v0, $zero, 0x8
/* 00F0 */ jr     $ra
/* 00F4 */ nop

# same code as dll335_func_B48
glabel WGmutant_emptySeqCallback
/* 00F8 */ sw     $a0, 0x0($sp)
/* 00FC */ sw     $a1, 0x4($sp)
/* 0100 */ sw     $a2, 0x8($sp)
/* 0104 */ sw     $a3, 0xC($sp)
/* 0108 */ or     $v0, $zero, $zero
/* 010C */ jr     $ra
/* 0110 */ nop
/* 0114 */ nop
/* 0118 */ nop
/* 011C */ nop
