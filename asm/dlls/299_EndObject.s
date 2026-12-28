# DLL 299 (id 0x805A): EndObject (objects: EndObject)
# text 0x94, rodata 0x0, data 0x0, bss 0x0
.include "dll.inc"

dll_header 7, 0, 0
dll_ctor   EndObject_ctor
dll_dtor   EndObject_dtor
dll_export EndObject_setup  # 0
dll_export EndObject_control  # 1
dll_export EndObject_update  # 2
dll_export EndObject_print  # 3
dll_export EndObject_free  # 4
dll_export EndObject_getModelFlags  # 5
dll_export EndObject_getStateSize  # 6
dll_header_end

dll_text

glabel EndObject_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel EndObject_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel EndObject_setup
/* 0018 */ sw     $a0, 0x0($sp)
/* 001C */ sw     $a1, 0x4($sp)
/* 0020 */ sw     $a2, 0x8($sp)
/* 0024 */ jr     $ra
/* 0028 */ nop

# export 1
glabel EndObject_control
/* 002C */ sw     $a0, 0x0($sp)
/* 0030 */ jr     $ra
/* 0034 */ nop

# export 2
glabel EndObject_update
/* 0038 */ sw     $a0, 0x0($sp)
/* 003C */ jr     $ra
/* 0040 */ nop

# export 3
glabel EndObject_print
/* 0044 */ sw     $a0, 0x0($sp)
/* 0048 */ sw     $a1, 0x4($sp)
/* 004C */ sw     $a2, 0x8($sp)
/* 0050 */ sw     $a3, 0xC($sp)
/* 0054 */ jr     $ra
/* 0058 */ nop

# export 4
glabel EndObject_free
/* 005C */ sw     $a0, 0x0($sp)
/* 0060 */ sw     $a1, 0x4($sp)
/* 0064 */ jr     $ra
/* 0068 */ nop

# export 5
glabel EndObject_getModelFlags
/* 006C */ sw     $a0, 0x0($sp)
/* 0070 */ or     $v0, $zero, $zero
/* 0074 */ jr     $ra
/* 0078 */ nop

# export 6
glabel EndObject_getStateSize
/* 007C */ sw     $a0, 0x0($sp)
/* 0080 */ sw     $a1, 0x4($sp)
/* 0084 */ or     $v0, $zero, $zero
/* 0088 */ jr     $ra
/* 008C */ nop
/* 0090 */ nop
