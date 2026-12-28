# DLL 268 (id 0x803B): setuppoint (objects: setuppoint)
# text 0x100, rodata 0x0, data 0x0, bss 0x0
.include "dll.inc"

dll_header 7, 1, 0
dll_ctor   setuppoint_ctor
dll_dtor   setuppoint_dtor
dll_export setuppoint_setup  # 0
dll_export setuppoint_control  # 1
dll_export setuppoint_update  # 2
dll_export setuppoint_print  # 3
dll_export setuppoint_free  # 4
dll_export setuppoint_getModelFlags  # 5
dll_export setuppoint_getStateSize  # 6
dll_header_end

dll_got
got_import func_80035000, 0x10
dll_gp_relocs
    .word setuppoint_print
dll_data_relocs
dll_got_end

dll_text

glabel setuppoint_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel setuppoint_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel setuppoint_setup
/* 0018 */ sw     $a2, 0x8($sp)
/* 001C */ lbu    $t7, 0x19($a1)
/* 0020 */ addiu  $t6, $zero, 0x8
/* 0024 */ sb     $t6, 0x4($a1)
/* 0028 */ sb     $zero, 0x6($a1)
/* 002C */ sb     $zero, 0x7($a1)
/* 0030 */ sw     $t7, 0xE0($a0)
/* 0034 */ lbu    $t8, 0x1A($a1)
/* 0038 */ lhu    $t1, 0xB0($a0)
/* 003C */ andi   $t9, $t8, 0x3F
/* 0040 */ sll    $t0, $t9, 10
/* 0044 */ ori    $t2, $t1, 0x2000
/* 0048 */ sh     $t0, 0x0($a0)
/* 004C */ sh     $t2, 0xB0($a0)
/* 0050 */ jr     $ra
/* 0054 */ nop

# export 1
glabel setuppoint_control
/* 0058 */ sw     $a0, 0x0($sp)
/* 005C */ jr     $ra
/* 0060 */ nop

# export 2
glabel setuppoint_update
/* 0064 */ sw     $a0, 0x0($sp)
/* 0068 */ jr     $ra
/* 006C */ nop

# export 3
glabel setuppoint_print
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
/* 009C */ lw     $t9, GOT_func_80035000($gp)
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
glabel setuppoint_free
/* 00C4 */ sw     $a0, 0x0($sp)
/* 00C8 */ sw     $a1, 0x4($sp)
/* 00CC */ jr     $ra
/* 00D0 */ nop

# export 5
glabel setuppoint_getModelFlags
/* 00D4 */ sw     $a0, 0x0($sp)
/* 00D8 */ or     $v0, $zero, $zero
/* 00DC */ jr     $ra
/* 00E0 */ nop

# export 6
glabel setuppoint_getStateSize
/* 00E4 */ sw     $a0, 0x0($sp)
/* 00E8 */ sw     $a1, 0x4($sp)
/* 00EC */ or     $v0, $zero, $zero
/* 00F0 */ jr     $ra
/* 00F4 */ nop
/* 00F8 */ nop
/* 00FC */ nop
