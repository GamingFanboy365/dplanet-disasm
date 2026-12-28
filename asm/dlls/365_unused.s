# DLL 365 (id 0x809C): unused (no object definition uses this DLL)
# text 0x100, rodata 0x0, data 0x0, bss 0x0
.include "dll.inc"

dll_header 7, 1, 0
dll_ctor   dll365_ctor
dll_dtor   dll365_dtor
dll_export dll365_setup  # 0
dll_export dll365_control  # 1
dll_export dll365_update  # 2
dll_export dll365_print  # 3
dll_export dll365_free  # 4
dll_export dll365_getModelFlags  # 5
dll_export dll365_getStateSize  # 6
dll_header_end

dll_got
got_import objDrawModel, 0x10
dll_gp_relocs
    .word dll365_setup
    .word dll365_print
dll_data_relocs
dll_got_end

dll_text

glabel dll365_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel dll365_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel dll365_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ sw     $a1, 0x4($sp)
/* 0028 */ sw     $a2, 0x8($sp)
/* 002C */ lw     $t6, GOT_text($gp)
/* 0030 */ sh     $zero, 0x0($a0)
/* 0034 */ addiu  $t6, $t6, %lo(dll365_seqCallback)
/* 0038 */ sw     $t6, 0xBC($a0)
/* 003C */ jr     $ra
/* 0040 */ nop

# export 1
glabel dll365_control
/* 0044 */ sw     $a0, 0x0($sp)
/* 0048 */ jr     $ra
/* 004C */ nop

# export 2
glabel dll365_update
/* 0050 */ sw     $a0, 0x0($sp)
/* 0054 */ jr     $ra
/* 0058 */ nop

# export 3
glabel dll365_print
/* 005C */ lui    $gp, 0x0
/* 0060 */ ori    $gp, $gp, 0x0
/* 0064 */ nop
/* 0068 */ addiu  $sp, $sp, -0x28
/* 006C */ sw     $ra, 0x24($sp)
/* 0070 */ sw     $gp, 0x20($sp)
/* 0074 */ lb     $t6, 0x3F($sp)
/* 0078 */ lw     $t7, 0x38($sp)
/* 007C */ lui    $at, 0x3F80
/* 0080 */ beql   $t6, $zero, .LA4
/* 0084 */ lw     $ra, 0x24($sp)
/* 0088 */ lw     $t9, GOT_objDrawModel($gp)
/* 008C */ mtc1   $at, $f18
/* 0090 */ sw     $t7, 0x10($sp)
/* 0094 */ jalr   $t9
/* 0098 */ swc1   $f18, 0x14($sp)
/* 009C */ lw     $gp, 0x20($sp)
/* 00A0 */ lw     $ra, 0x24($sp)
.LA4:
/* 00A4 */ addiu  $sp, $sp, 0x28
/* 00A8 */ jr     $ra
/* 00AC */ nop

# export 4
glabel dll365_free
/* 00B0 */ sw     $a0, 0x0($sp)
/* 00B4 */ sw     $a1, 0x4($sp)
/* 00B8 */ jr     $ra
/* 00BC */ nop

# export 5
glabel dll365_getModelFlags
/* 00C0 */ sw     $a0, 0x0($sp)
/* 00C4 */ or     $v0, $zero, $zero
/* 00C8 */ jr     $ra
/* 00CC */ nop

# export 6
glabel dll365_getStateSize
/* 00D0 */ sw     $a0, 0x0($sp)
/* 00D4 */ sw     $a1, 0x4($sp)
/* 00D8 */ or     $v0, $zero, $zero
/* 00DC */ jr     $ra
/* 00E0 */ nop

# only clears one field of the sequence data
glabel dll365_seqCallback
/* 00E4 */ sw     $a0, 0x0($sp)
/* 00E8 */ sw     $a1, 0x4($sp)
/* 00EC */ sw     $a3, 0xC($sp)
/* 00F0 */ sb     $zero, 0x62($a2)
/* 00F4 */ or     $v0, $zero, $zero
/* 00F8 */ jr     $ra
/* 00FC */ nop
