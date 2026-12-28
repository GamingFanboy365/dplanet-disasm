# DLL 425 (id 0x80D8): DFbarrelcreator (objects: DFbarrelcreator)
# text 0x1E0, rodata 0x0, data 0x0, bss 0x0
.include "dll.inc"

dll_header 7, 1, 0
dll_ctor   DFbarrelcreator_ctor
dll_dtor   DFbarrelcreator_dtor
dll_export DFbarrelcreator_setup  # 0
dll_export DFbarrelcreator_control  # 1
dll_export DFbarrelcreator_update  # 2
dll_export DFbarrelcreator_print  # 3
dll_export DFbarrelcreator_free  # 4
dll_export DFbarrelcreator_getModelFlags  # 5
dll_export DFbarrelcreator_getStateSize  # 6
dll_header_end

dll_got
got_import bitTableGet, 0x10
got_import objGetNearestType, 0x14
got_import objNewPlacement, 0x18
got_import objSetupObject, 0x1C
got_import objDrawModel, 0x20
dll_gp_relocs
    .word DFbarrelcreator_control
    .word DFbarrelcreator_print
dll_data_relocs
dll_got_end

dll_text

glabel DFbarrelcreator_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel DFbarrelcreator_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel DFbarrelcreator_setup
/* 0018 */ sw     $a0, 0x0($sp)
/* 001C */ sw     $a1, 0x4($sp)
/* 0020 */ sw     $a2, 0x8($sp)
/* 0024 */ jr     $ra
/* 0028 */ nop

# export 1
glabel DFbarrelcreator_control
/* 002C */ lui    $gp, 0x0
/* 0030 */ ori    $gp, $gp, 0x0
/* 0034 */ nop
/* 0038 */ addiu  $sp, $sp, -0x38
/* 003C */ sw     $s0, 0x1C($sp)
/* 0040 */ or     $s0, $a0, $zero
/* 0044 */ sw     $ra, 0x24($sp)
/* 0048 */ sw     $gp, 0x20($sp)
/* 004C */ lw     $v1, 0x4C($s0)
/* 0050 */ addiu  $at, $zero, -0x1
/* 0054 */ lh     $a1, 0x1A($v1)
/* 0058 */ beql   $a1, $at, .L84
/* 005C */ lbu    $t6, 0x18($v1)
/* 0060 */ lw     $t9, GOT_bitTableGet($gp)
/* 0064 */ or     $a0, $a1, $zero
/* 0068 */ sw     $v1, 0x34($sp)
/* 006C */ jalr   $t9
/* 0070 */ nop
/* 0074 */ lw     $gp, 0x20($sp)
/* 0078 */ bnez   $v0, .L12C
/* 007C */ lw     $v1, 0x34($sp)
/* 0080 */ lbu    $t6, 0x18($v1)
.L84:
/* 0084 */ lw     $t9, GOT_objGetNearestType($gp)
/* 0088 */ addiu  $a0, $zero, 0x1B
/* 008C */ sll    $t7, $t6, 2
/* 0090 */ mtc1   $t7, $f4
/* 0094 */ or     $a1, $s0, $zero
/* 0098 */ addiu  $a2, $sp, 0x2C
/* 009C */ cvt.s.w $f6, $f4
/* 00A0 */ jalr   $t9
/* 00A4 */ swc1   $f6, 0x2C($sp)
/* 00A8 */ bnez   $v0, .L12C
/* 00AC */ lw     $gp, 0x20($sp)
/* 00B0 */ lw     $t9, GOT_objNewPlacement($gp)
/* 00B4 */ addiu  $a0, $zero, 0x20
/* 00B8 */ addiu  $a1, $zero, 0x94
/* 00BC */ jalr   $t9
/* 00C0 */ nop
/* 00C4 */ lw     $gp, 0x20($sp)
/* 00C8 */ addiu  $v1, $zero, 0x4
/* 00CC */ addiu  $t8, $zero, 0x64
/* 00D0 */ addiu  $t9, $zero, 0x50
/* 00D4 */ sb     $t8, 0x6($v0)
/* 00D8 */ sb     $t9, 0x7($v0)
/* 00DC */ sb     $v1, 0x4($v0)
/* 00E0 */ sb     $v1, 0x5($v0)
/* 00E4 */ lwc1   $f8, 0xC($s0)
/* 00E8 */ lui    $at, 0x41F0
/* 00EC */ mtc1   $at, $f16
/* 00F0 */ swc1   $f8, 0x8($v0)
/* 00F4 */ lwc1   $f10, 0x10($s0)
/* 00F8 */ or     $a0, $v0, $zero
/* 00FC */ addiu  $a1, $zero, 0x5
/* 0100 */ sub.s  $f18, $f10, $f16
/* 0104 */ addiu  $a3, $zero, -0x1
/* 0108 */ swc1   $f18, 0xC($v0)
/* 010C */ lwc1   $f4, 0x14($s0)
/* 0110 */ swc1   $f4, 0x10($v0)
/* 0114 */ lw     $t9, GOT_objSetupObject($gp)
/* 0118 */ lb     $a2, 0xAC($s0)
/* 011C */ sw     $zero, 0x10($sp)
/* 0120 */ jalr   $t9
/* 0124 */ nop
/* 0128 */ lw     $gp, 0x20($sp)
.L12C:
/* 012C */ lw     $ra, 0x24($sp)
/* 0130 */ lw     $s0, 0x1C($sp)
/* 0134 */ addiu  $sp, $sp, 0x38
/* 0138 */ jr     $ra
/* 013C */ nop

# export 2
glabel DFbarrelcreator_update
/* 0140 */ sw     $a0, 0x0($sp)
/* 0144 */ jr     $ra
/* 0148 */ nop

# export 3
glabel DFbarrelcreator_print
/* 014C */ lui    $gp, 0x0
/* 0150 */ ori    $gp, $gp, 0x0
/* 0154 */ nop
/* 0158 */ addiu  $sp, $sp, -0x28
/* 015C */ sw     $ra, 0x24($sp)
/* 0160 */ sw     $gp, 0x20($sp)
/* 0164 */ lb     $t6, 0x3F($sp)
/* 0168 */ lw     $t7, 0x38($sp)
/* 016C */ lui    $at, 0x3F80
/* 0170 */ beql   $t6, $zero, .L194
/* 0174 */ lw     $ra, 0x24($sp)
/* 0178 */ lw     $t9, GOT_objDrawModel($gp)
/* 017C */ mtc1   $at, $f18
/* 0180 */ sw     $t7, 0x10($sp)
/* 0184 */ jalr   $t9
/* 0188 */ swc1   $f18, 0x14($sp)
/* 018C */ lw     $gp, 0x20($sp)
/* 0190 */ lw     $ra, 0x24($sp)
.L194:
/* 0194 */ addiu  $sp, $sp, 0x28
/* 0198 */ jr     $ra
/* 019C */ nop

# export 4
glabel DFbarrelcreator_free
/* 01A0 */ sw     $a0, 0x0($sp)
/* 01A4 */ sw     $a1, 0x4($sp)
/* 01A8 */ jr     $ra
/* 01AC */ nop

# export 5
glabel DFbarrelcreator_getModelFlags
/* 01B0 */ sw     $a0, 0x0($sp)
/* 01B4 */ or     $v0, $zero, $zero
/* 01B8 */ jr     $ra
/* 01BC */ nop

# export 6
glabel DFbarrelcreator_getStateSize
/* 01C0 */ sw     $a0, 0x0($sp)
/* 01C4 */ sw     $a1, 0x4($sp)
/* 01C8 */ or     $v0, $zero, $zero
/* 01CC */ jr     $ra
/* 01D0 */ nop
/* 01D4 */ nop
/* 01D8 */ nop
/* 01DC */ nop
