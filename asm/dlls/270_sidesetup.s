# DLL 270 (id 0x803D): sidesetup (objects: sidesetup)
# text 0xA4, rodata 0x0, data 0x0, bss 0x0
.include "dll.inc"

dll_header 7, 0, 0
dll_ctor   sidesetup_ctor
dll_dtor   sidesetup_dtor
dll_export sidesetup_setup  # 0
dll_export sidesetup_control  # 1
dll_export sidesetup_update  # 2
dll_export sidesetup_print  # 3
dll_export sidesetup_free  # 4
dll_export sidesetup_getModelFlags  # 5
dll_export sidesetup_getStateSize  # 6
dll_header_end

dll_text

glabel sidesetup_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel sidesetup_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel sidesetup_setup
/* 0018 */ sw     $a0, 0x0($sp)
/* 001C */ sw     $a2, 0x8($sp)
/* 0020 */ lbu    $t6, 0x18($a1)
/* 0024 */ addiu  $t8, $zero, -0x1
/* 0028 */ sh     $t8, 0x18($a1)
/* 002C */ addiu  $t7, $t6, -0x1
/* 0030 */ sb     $t7, 0x1A($a1)
/* 0034 */ jr     $ra
/* 0038 */ nop

# export 1
glabel sidesetup_control
/* 003C */ sw     $a0, 0x0($sp)
/* 0040 */ jr     $ra
/* 0044 */ nop

# export 2
glabel sidesetup_update
/* 0048 */ sw     $a0, 0x0($sp)
/* 004C */ jr     $ra
/* 0050 */ nop

# export 3
glabel sidesetup_print
/* 0054 */ sw     $a0, 0x0($sp)
/* 0058 */ sw     $a1, 0x4($sp)
/* 005C */ sw     $a2, 0x8($sp)
/* 0060 */ sw     $a3, 0xC($sp)
/* 0064 */ jr     $ra
/* 0068 */ nop

# export 4
glabel sidesetup_free
/* 006C */ sw     $a0, 0x0($sp)
/* 0070 */ sw     $a1, 0x4($sp)
/* 0074 */ jr     $ra
/* 0078 */ nop

# export 5
glabel sidesetup_getModelFlags
/* 007C */ sw     $a0, 0x0($sp)
/* 0080 */ or     $v0, $zero, $zero
/* 0084 */ jr     $ra
/* 0088 */ nop

# export 6
glabel sidesetup_getStateSize
/* 008C */ sw     $a0, 0x0($sp)
/* 0090 */ sw     $a1, 0x4($sp)
/* 0094 */ or     $v0, $zero, $zero
/* 0098 */ jr     $ra
/* 009C */ nop
/* 00A0 */ nop
