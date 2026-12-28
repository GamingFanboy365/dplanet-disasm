# DLL 69 (id 0x45): menuempty12 (menu 12: only empty functions; nothing asks for it)
# text 0x44, rodata 0x0, data 0x0, bss 0x0
.include "dll.inc"

dll_header 3, 0, 0
dll_ctor   menuempty12_ctor
dll_dtor   menuempty12_dtor
dll_export menuempty12EmptyUpdate  # 0
dll_export menuempty12EmptyExport1  # 1
dll_export menuempty12EmptyDraw  # 2
dll_header_end

dll_text

glabel menuempty12_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel menuempty12_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0, called per frame: returns 0
# export 0
glabel menuempty12EmptyUpdate
/* 0018 */ or     $v0, $zero, $zero
/* 001C */ jr     $ra
/* 0020 */ nop

# does nothing
# export 1
glabel menuempty12EmptyExport1
/* 0024 */ jr     $ra
/* 0028 */ nop

# draws nothing: the whole menu is empty
# export 2
glabel menuempty12EmptyDraw
/* 002C */ sw     $a0, 0x0($sp)
/* 0030 */ sw     $a1, 0x4($sp)
/* 0034 */ sw     $a2, 0x8($sp)
/* 0038 */ jr     $ra
/* 003C */ nop
/* 0040 */ nop
