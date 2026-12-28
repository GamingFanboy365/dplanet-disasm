# DLL 82 (id 0x52): unk
# text 0x5C, rodata 0x0, data 0x0, bss 0x0
.include "dll.inc"

dll_header 1, 0, 0
dll_ctor   dll82_ctor
dll_dtor   dll82_dtor
dll_export trigger82EmptyExport0  # 0
dll_header_end

dll_text

glabel dll82_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel dll82_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# does nothing; its messages "in cave" and "out of cave" are still in the DLL
# export 0
glabel trigger82EmptyExport0
/* 0018 */ sw     $a0, 0x0($sp)
/* 001C */ sw     $a1, 0x4($sp)
/* 0020 */ sw     $a2, 0x8($sp)
/* 0024 */ sw     $a3, 0xC($sp)
/* 0028 */ jr     $ra
/* 002C */ nop

# not code: the texts "in cave" and "out of cave", which no instruction uses
glabel trigger82UnusedText
/* 0030 */ ldl    $t6, 0x2063($t3)
/* 0034 */ daddi  $s6, $t3, 0x650A
/* 0038 */ nop
/* 003C */ ldr    $s5, 0x7420($k1)
/* 0040 */ ldr    $a2, 0x2063($k1)
/* 0044 */ daddi  $s6, $t3, 0x650A
/* 0048 */ nop
/* 004C */ nop
/* 0050 */ nop
/* 0054 */ nop
/* 0058 */ nop
