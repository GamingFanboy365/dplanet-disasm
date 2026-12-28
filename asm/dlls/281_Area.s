# DLL 281 (id 0x8048): Area (objects: Area)
# text 0xA4, rodata 0x0, data 0x0, bss 0x0
.include "dll.inc"

dll_header 7, 0, 0
dll_ctor   Area_ctor
dll_dtor   Area_dtor
dll_export Area_setup  # 0
dll_export Area_control  # 1
dll_export Area_update  # 2
dll_export Area_print  # 3
dll_export Area_free  # 4
dll_export Area_getModelFlags  # 5
dll_export Area_getStateSize  # 6
dll_header_end

dll_text

glabel Area_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel Area_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel Area_setup
/* 0018 */ sw     $a1, 0x4($sp)
/* 001C */ lhu    $t6, 0xB0($a0)
/* 0020 */ ori    $t7, $t6, 0xA000
/* 0024 */ sh     $t7, 0xB0($a0)
/* 0028 */ jr     $ra
/* 002C */ nop

# export 1
glabel Area_control
/* 0030 */ sw     $a0, 0x0($sp)
/* 0034 */ jr     $ra
/* 0038 */ nop

# export 2
glabel Area_update
/* 003C */ sw     $a0, 0x0($sp)
/* 0040 */ jr     $ra
/* 0044 */ nop

# export 3
glabel Area_print
/* 0048 */ sw     $a0, 0x0($sp)
/* 004C */ sw     $a1, 0x4($sp)
/* 0050 */ sw     $a2, 0x8($sp)
/* 0054 */ sw     $a3, 0xC($sp)
/* 0058 */ jr     $ra
/* 005C */ nop

# export 4
glabel Area_free
/* 0060 */ sw     $a0, 0x0($sp)
/* 0064 */ sw     $a1, 0x4($sp)
/* 0068 */ jr     $ra
/* 006C */ nop

# export 5
glabel Area_getModelFlags
/* 0070 */ sw     $a0, 0x0($sp)
/* 0074 */ or     $v0, $zero, $zero
/* 0078 */ jr     $ra
/* 007C */ nop

# export 6
glabel Area_getStateSize
/* 0080 */ sw     $a0, 0x0($sp)
/* 0084 */ sw     $a1, 0x4($sp)
/* 0088 */ or     $v0, $zero, $zero
/* 008C */ jr     $ra
/* 0090 */ nop
/* 0094 */ nop
/* 0098 */ nop
/* 009C */ nop
/* 00A0 */ nop
