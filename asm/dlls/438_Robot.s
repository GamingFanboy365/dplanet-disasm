# DLL 438 (id 0x80E5): Robot (objects: RobotBeam, RobotBeam2, RobottrackBeam)
# text 0x94, rodata 0x0, data 0x0, bss 0x0
.include "dll.inc"

dll_header 7, 0, 0
dll_ctor   Robot_ctor
dll_dtor   Robot_dtor
dll_export Robot_setup  # 0
dll_export Robot_control  # 1
dll_export Robot_update  # 2
dll_export Robot_print  # 3
dll_export Robot_free  # 4
dll_export Robot_getModelFlags  # 5
dll_export Robot_getStateSize  # 6
dll_header_end

dll_text

glabel Robot_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel Robot_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel Robot_setup
/* 0018 */ sw     $a0, 0x0($sp)
/* 001C */ sw     $a1, 0x4($sp)
/* 0020 */ sw     $a2, 0x8($sp)
/* 0024 */ jr     $ra
/* 0028 */ nop

# export 1
glabel Robot_control
/* 002C */ sw     $a0, 0x0($sp)
/* 0030 */ jr     $ra
/* 0034 */ nop

# export 2
glabel Robot_update
/* 0038 */ sw     $a0, 0x0($sp)
/* 003C */ jr     $ra
/* 0040 */ nop

# export 3
glabel Robot_print
/* 0044 */ sw     $a0, 0x0($sp)
/* 0048 */ sw     $a1, 0x4($sp)
/* 004C */ sw     $a2, 0x8($sp)
/* 0050 */ sw     $a3, 0xC($sp)
/* 0054 */ jr     $ra
/* 0058 */ nop

# export 4
glabel Robot_free
/* 005C */ sw     $a0, 0x0($sp)
/* 0060 */ sw     $a1, 0x4($sp)
/* 0064 */ jr     $ra
/* 0068 */ nop

# export 5
glabel Robot_getModelFlags
/* 006C */ sw     $a0, 0x0($sp)
/* 0070 */ addiu  $v0, $zero, 0x3
/* 0074 */ jr     $ra
/* 0078 */ nop

# export 6
glabel Robot_getStateSize
/* 007C */ sw     $a0, 0x0($sp)
/* 0080 */ sw     $a1, 0x4($sp)
/* 0084 */ or     $v0, $zero, $zero
/* 0088 */ jr     $ra
/* 008C */ nop
/* 0090 */ nop
