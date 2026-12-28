# DLL 186 (id 0x2000): projgfx00 (effect script for projgfx (DLL 15))
# text 0x4C, rodata 0x0, data 0x0, bss 0x0
.include "dll.inc"

dll_header 1, 0, 0
dll_ctor   projgfx00_ctor
dll_dtor   projgfx00_dtor
dll_export projgfx00_emptyStart  # 0
dll_header_end

dll_text

glabel projgfx00_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel projgfx00_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# same code as modgfx00_emptyStart: the only export: returns 0, starts no effect
# export 0
glabel projgfx00_emptyStart
/* 0018 */ sw     $a0, 0x0($sp)
/* 001C */ sw     $a1, 0x4($sp)
/* 0020 */ sw     $a2, 0x8($sp)
/* 0024 */ sw     $a3, 0xC($sp)
/* 0028 */ or     $v0, $zero, $zero
/* 002C */ jr     $ra
/* 0030 */ nop
/* 0034 */ nop
/* 0038 */ nop
/* 003C */ nop
/* 0040 */ nop
/* 0044 */ nop
/* 0048 */ nop
