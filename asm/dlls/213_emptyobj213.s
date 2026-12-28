# DLL 213 (id 0x8004): emptyobj213 (object with only empty functions and no model; no object definition uses this DLL)
# text 0xA4, rodata 0x0, data 0x0, bss 0x0
.include "dll.inc"

dll_header 7, 0, 0
dll_ctor   emptyobj213_ctor
dll_dtor   emptyobj213_dtor
dll_export emptyobj213_setup  # 0
dll_export emptyobj213_control  # 1
dll_export emptyobj213_update  # 2
dll_export emptyobj213_print  # 3
dll_export emptyobj213_free  # 4
dll_export emptyobj213_getModelFlags  # 5
dll_export emptyobj213_getStateSize  # 6
dll_header_end

dll_text

glabel emptyobj213_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel emptyobj213_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel emptyobj213_setup
/* 0018 */ sw     $a1, 0x4($sp)
/* 001C */ sw     $a2, 0x8($sp)
/* 0020 */ lhu    $t6, 0xB0($a0)
/* 0024 */ ori    $t7, $t6, 0x6000
/* 0028 */ sh     $t7, 0xB0($a0)
/* 002C */ jr     $ra
/* 0030 */ nop

# export 1
glabel emptyobj213_control
/* 0034 */ sw     $a0, 0x0($sp)
/* 0038 */ jr     $ra
/* 003C */ nop

# export 2
glabel emptyobj213_update
/* 0040 */ sw     $a0, 0x0($sp)
/* 0044 */ jr     $ra
/* 0048 */ nop

# export 3
glabel emptyobj213_print
/* 004C */ sw     $a0, 0x0($sp)
/* 0050 */ sw     $a1, 0x4($sp)
/* 0054 */ sw     $a2, 0x8($sp)
/* 0058 */ sw     $a3, 0xC($sp)
/* 005C */ jr     $ra
/* 0060 */ nop

# export 4
glabel emptyobj213_free
/* 0064 */ sw     $a0, 0x0($sp)
/* 0068 */ sw     $a1, 0x4($sp)
/* 006C */ jr     $ra
/* 0070 */ nop

# export 5
glabel emptyobj213_getModelFlags
/* 0074 */ sw     $a0, 0x0($sp)
/* 0078 */ or     $v0, $zero, $zero
/* 007C */ jr     $ra
/* 0080 */ nop

# export 6
glabel emptyobj213_getStateSize
/* 0084 */ sw     $a0, 0x0($sp)
/* 0088 */ sw     $a1, 0x4($sp)
/* 008C */ or     $v0, $zero, $zero
/* 0090 */ jr     $ra
/* 0094 */ nop
/* 0098 */ nop
/* 009C */ nop
/* 00A0 */ nop
