# DLL 385 (id 0x80B0): seqprop385 (model moved by sequences only, drawn early (order 0x5A); no object definition uses this DLL)
# text 0x140, rodata 0x0, data 0x0, bss 0x0
.include "dll.inc"

dll_header 7, 1, 0
dll_ctor   seqprop385_ctor
dll_dtor   seqprop385_dtor
dll_export seqprop385_setup  # 0
dll_export seqprop385_control  # 1
dll_export seqprop385_update  # 2
dll_export seqprop385_print  # 3
dll_export seqprop385_free  # 4
dll_export seqprop385_getModelFlags  # 5
dll_export seqprop385_getStateSize  # 6
dll_header_end

dll_got
got_import objSetOrder, 0x10
got_import objDrawModel, 0x14
dll_gp_relocs
    .word seqprop385_setup
    .word seqprop385_print
dll_data_relocs
dll_got_end

dll_text

glabel seqprop385_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel seqprop385_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel seqprop385_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x20
/* 0028 */ sw     $ra, 0x1C($sp)
/* 002C */ sw     $gp, 0x18($sp)
/* 0030 */ sw     $a0, 0x20($sp)
/* 0034 */ sw     $a1, 0x24($sp)
/* 0038 */ sw     $a2, 0x28($sp)
/* 003C */ lw     $t9, GOT_objSetOrder($gp)
/* 0040 */ lw     $a0, 0x20($sp)
/* 0044 */ addiu  $a1, $zero, 0x5A
/* 0048 */ jalr   $t9
/* 004C */ nop
/* 0050 */ lw     $gp, 0x18($sp)
/* 0054 */ lw     $t7, 0x20($sp)
/* 0058 */ lw     $t6, GOT_text($gp)
/* 005C */ addiu  $t6, $t6, %lo(seqprop385_seqCallback)
/* 0060 */ sw     $t6, 0xBC($t7)
/* 0064 */ lw     $ra, 0x1C($sp)
/* 0068 */ jr     $ra
/* 006C */ addiu  $sp, $sp, 0x20

# export 1
glabel seqprop385_control
/* 0070 */ sw     $a0, 0x0($sp)
/* 0074 */ jr     $ra
/* 0078 */ nop

# export 2
glabel seqprop385_update
/* 007C */ sw     $a0, 0x0($sp)
/* 0080 */ jr     $ra
/* 0084 */ nop

# export 3
glabel seqprop385_print
/* 0088 */ lui    $gp, 0x0
/* 008C */ ori    $gp, $gp, 0x0
/* 0090 */ nop
/* 0094 */ addiu  $sp, $sp, -0x28
/* 0098 */ sw     $ra, 0x24($sp)
/* 009C */ sw     $gp, 0x20($sp)
/* 00A0 */ lb     $t6, 0x3F($sp)
/* 00A4 */ lw     $t7, 0x38($sp)
/* 00A8 */ lui    $at, 0x3F80
/* 00AC */ beql   $t6, $zero, .LD0
/* 00B0 */ lw     $ra, 0x24($sp)
/* 00B4 */ lw     $t9, GOT_objDrawModel($gp)
/* 00B8 */ mtc1   $at, $f18
/* 00BC */ sw     $t7, 0x10($sp)
/* 00C0 */ jalr   $t9
/* 00C4 */ swc1   $f18, 0x14($sp)
/* 00C8 */ lw     $gp, 0x20($sp)
/* 00CC */ lw     $ra, 0x24($sp)
.LD0:
/* 00D0 */ addiu  $sp, $sp, 0x28
/* 00D4 */ jr     $ra
/* 00D8 */ nop

# export 4
glabel seqprop385_free
/* 00DC */ sw     $a0, 0x0($sp)
/* 00E0 */ sw     $a1, 0x4($sp)
/* 00E4 */ jr     $ra
/* 00E8 */ nop

# export 5
glabel seqprop385_getModelFlags
/* 00EC */ sw     $a0, 0x0($sp)
/* 00F0 */ or     $v0, $zero, $zero
/* 00F4 */ jr     $ra
/* 00F8 */ nop

# export 6
glabel seqprop385_getStateSize
/* 00FC */ sw     $a0, 0x0($sp)
/* 0100 */ sw     $a1, 0x4($sp)
/* 0104 */ or     $v0, $zero, $zero
/* 0108 */ jr     $ra
/* 010C */ nop

# only resets two fields of the sequence data
glabel seqprop385_seqCallback
/* 0110 */ sw     $a0, 0x0($sp)
/* 0114 */ sw     $a1, 0x4($sp)
/* 0118 */ sw     $a3, 0xC($sp)
/* 011C */ addiu  $t6, $zero, -0x1
/* 0120 */ sh     $t6, 0x7A($a2)
/* 0124 */ sb     $zero, 0x62($a2)
/* 0128 */ or     $v0, $zero, $zero
/* 012C */ jr     $ra
/* 0130 */ nop
/* 0134 */ nop
/* 0138 */ nop
/* 013C */ nop
