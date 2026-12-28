# DLL 94 (id 0x5E): camcopy (camera mode: takes position and angles from a record)
# text 0x90, rodata 0x0, data 0x0, bss 0x0
.include "dll.inc"

dll_header 4, 0, 0
dll_ctor   camcopy_ctor
dll_dtor   camcopy_dtor
dll_export camCopyStart  # 0
dll_export camCopyEmptyUpdate  # 1
dll_export camCopyEmptyEnd  # 2
dll_export camCopyEmptySetValues  # 3
dll_header_end

dll_text

glabel camcopy_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel camcopy_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# Takes position, angles and view angle from a record.
# export 0
glabel camCopyStart
/* 0018 */ sw     $a1, 0x4($sp)
/* 001C */ beqz   $a2, .L5C
/* 0020 */ nop
/* 0024 */ lwc1   $f4, 0xC($a2)
/* 0028 */ swc1   $f4, 0xC($a0)
/* 002C */ lwc1   $f6, 0x10($a2)
/* 0030 */ swc1   $f6, 0x10($a0)
/* 0034 */ lwc1   $f8, 0x14($a2)
/* 0038 */ swc1   $f8, 0x14($a0)
/* 003C */ lh     $t6, 0x0($a2)
/* 0040 */ sh     $t6, 0x0($a0)
/* 0044 */ lh     $t7, 0x2($a2)
/* 0048 */ sh     $t7, 0x2($a0)
/* 004C */ lh     $t8, 0x4($a2)
/* 0050 */ sh     $t8, 0x4($a0)
/* 0054 */ lwc1   $f10, 0xB0($a2)
/* 0058 */ swc1   $f10, 0xB0($a0)
.L5C:
/* 005C */ jr     $ra
/* 0060 */ nop

# export 1, per frame: does nothing, the sequence player writes the camera record itself
# export 1
glabel camCopyEmptyUpdate
/* 0064 */ sw     $a0, 0x0($sp)
/* 0068 */ jr     $ra
/* 006C */ nop

# export 2: does nothing
# export 2
glabel camCopyEmptyEnd
/* 0070 */ sw     $a0, 0x0($sp)
/* 0074 */ jr     $ra
/* 0078 */ nop

# export 3 (values from camcontrolCallExport3): does nothing
# export 3
glabel camCopyEmptySetValues
/* 007C */ sw     $a0, 0x0($sp)
/* 0080 */ sw     $a1, 0x4($sp)
/* 0084 */ jr     $ra
/* 0088 */ nop
/* 008C */ nop
