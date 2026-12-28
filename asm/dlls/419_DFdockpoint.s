# DLL 419 (id 0x80D2): DFdockpoint (objects: DFdockpoint)
# text 0x230, rodata 0x0, data 0x0, bss 0x0
.include "dll.inc"

dll_header 7, 1, 0
dll_ctor   DFdockpoint_ctor
dll_dtor   DFdockpoint_dtor
dll_export DFdockpoint_setup  # 0
dll_export DFdockpoint_control  # 1
dll_export DFdockpoint_update  # 2
dll_export DFdockpoint_print  # 3
dll_export DFdockpoint_free  # 4
dll_export DFdockpoint_getModelFlags  # 5
dll_export DFdockpoint_getStateSize  # 6
dll_header_end

dll_got
got_import objAddObjectType, 0x10
got_import objGetGroup, 0x14
got_import objNewPlacement, 0x18
got_import objSetupObject, 0x1C
got_import objDrawModel, 0x20
got_import objFreeObjectType, 0x24
dll_gp_relocs
    .word DFdockpoint_setup
    .word DFdockpoint_control
    .word DFdockpoint_print
    .word DFdockpoint_free
dll_data_relocs
dll_got_end

dll_text

glabel DFdockpoint_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel DFdockpoint_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel DFdockpoint_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x20
/* 0028 */ sw     $ra, 0x1C($sp)
/* 002C */ sw     $gp, 0x18($sp)
/* 0030 */ sw     $a0, 0x20($sp)
/* 0034 */ sw     $a1, 0x24($sp)
/* 0038 */ sw     $a2, 0x28($sp)
/* 003C */ lw     $t9, GOT_objAddObjectType($gp)
/* 0040 */ lw     $a0, 0x20($sp)
/* 0044 */ addiu  $a1, $zero, 0x17
/* 0048 */ jalr   $t9
/* 004C */ nop
/* 0050 */ lw     $t6, 0x24($sp)
/* 0054 */ lw     $t0, 0x20($sp)
/* 0058 */ lw     $gp, 0x18($sp)
/* 005C */ lb     $t7, 0x18($t6)
/* 0060 */ andi   $t8, $t7, 0xFF
/* 0064 */ sll    $t9, $t8, 8
/* 0068 */ sh     $t9, 0x0($t0)
/* 006C */ lw     $ra, 0x1C($sp)
/* 0070 */ jr     $ra
/* 0074 */ addiu  $sp, $sp, 0x20

# export 1
glabel DFdockpoint_control
/* 0078 */ lui    $gp, 0x0
/* 007C */ ori    $gp, $gp, 0x0
/* 0080 */ nop
/* 0084 */ addiu  $sp, $sp, -0x38
/* 0088 */ sw     $s0, 0x1C($sp)
/* 008C */ or     $s0, $a0, $zero
/* 0090 */ sw     $ra, 0x24($sp)
/* 0094 */ sw     $gp, 0x20($sp)
/* 0098 */ lw     $v1, 0x4C($s0)
/* 009C */ lb     $t6, 0x19($v1)
/* 00A0 */ bnel   $t6, $zero, .L15C
/* 00A4 */ lw     $ra, 0x24($sp)
/* 00A8 */ lw     $t9, GOT_objGetGroup($gp)
/* 00AC */ addiu  $a0, $zero, 0xB
/* 00B0 */ addiu  $a1, $sp, 0x2C
/* 00B4 */ jalr   $t9
/* 00B8 */ sw     $v1, 0x34($sp)
/* 00BC */ lw     $t7, 0x2C($sp)
/* 00C0 */ lw     $gp, 0x20($sp)
/* 00C4 */ lw     $v1, 0x34($sp)
/* 00C8 */ bnel   $t7, $zero, .L15C
/* 00CC */ lw     $ra, 0x24($sp)
/* 00D0 */ lw     $t9, GOT_objNewPlacement($gp)
/* 00D4 */ addiu  $a0, $zero, 0x24
/* 00D8 */ addiu  $a1, $zero, 0x22
/* 00DC */ jalr   $t9
/* 00E0 */ sw     $v1, 0x34($sp)
/* 00E4 */ lw     $gp, 0x20($sp)
/* 00E8 */ lw     $v1, 0x34($sp)
/* 00EC */ addiu  $t8, $zero, 0x9
/* 00F0 */ addiu  $t9, $zero, 0x4
/* 00F4 */ addiu  $t0, $zero, 0x32
/* 00F8 */ addiu  $t1, $zero, 0x2
/* 00FC */ addiu  $t2, $zero, 0x2D
/* 0100 */ sb     $t8, 0x2($v0)
/* 0104 */ sb     $t9, 0x4($v0)
/* 0108 */ sb     $t0, 0x6($v0)
/* 010C */ sb     $t1, 0x5($v0)
/* 0110 */ sb     $t2, 0x7($v0)
/* 0114 */ lwc1   $f4, 0xC($s0)
/* 0118 */ or     $a0, $v0, $zero
/* 011C */ addiu  $a1, $zero, 0x5
/* 0120 */ swc1   $f4, 0x8($v0)
/* 0124 */ lwc1   $f6, 0x10($s0)
/* 0128 */ addiu  $a3, $zero, -0x1
/* 012C */ swc1   $f6, 0xC($v0)
/* 0130 */ lwc1   $f8, 0x14($s0)
/* 0134 */ swc1   $f8, 0x10($v0)
/* 0138 */ lb     $t3, 0x18($v1)
/* 013C */ sb     $t3, 0x18($v0)
/* 0140 */ lw     $t9, GOT_objSetupObject($gp)
/* 0144 */ lw     $t4, 0x30($s0)
/* 0148 */ lb     $a2, 0xAC($s0)
/* 014C */ jalr   $t9
/* 0150 */ sw     $t4, 0x10($sp)
/* 0154 */ lw     $gp, 0x20($sp)
/* 0158 */ lw     $ra, 0x24($sp)
.L15C:
/* 015C */ lw     $s0, 0x1C($sp)
/* 0160 */ addiu  $sp, $sp, 0x38
/* 0164 */ jr     $ra
/* 0168 */ nop

# export 2
glabel DFdockpoint_update
/* 016C */ sw     $a0, 0x0($sp)
/* 0170 */ jr     $ra
/* 0174 */ nop

# export 3
glabel DFdockpoint_print
/* 0178 */ lui    $gp, 0x0
/* 017C */ ori    $gp, $gp, 0x0
/* 0180 */ nop
/* 0184 */ addiu  $sp, $sp, -0x28
/* 0188 */ sw     $ra, 0x24($sp)
/* 018C */ sw     $gp, 0x20($sp)
/* 0190 */ lb     $t6, 0x3F($sp)
/* 0194 */ lw     $t7, 0x38($sp)
/* 0198 */ lui    $at, 0x3F80
/* 019C */ beql   $t6, $zero, .L1C0
/* 01A0 */ lw     $ra, 0x24($sp)
/* 01A4 */ lw     $t9, GOT_objDrawModel($gp)
/* 01A8 */ mtc1   $at, $f18
/* 01AC */ sw     $t7, 0x10($sp)
/* 01B0 */ jalr   $t9
/* 01B4 */ swc1   $f18, 0x14($sp)
/* 01B8 */ lw     $gp, 0x20($sp)
/* 01BC */ lw     $ra, 0x24($sp)
.L1C0:
/* 01C0 */ addiu  $sp, $sp, 0x28
/* 01C4 */ jr     $ra
/* 01C8 */ nop

# export 4
glabel DFdockpoint_free
/* 01CC */ lui    $gp, 0x0
/* 01D0 */ ori    $gp, $gp, 0x0
/* 01D4 */ nop
/* 01D8 */ addiu  $sp, $sp, -0x20
/* 01DC */ sw     $ra, 0x1C($sp)
/* 01E0 */ sw     $gp, 0x18($sp)
/* 01E4 */ sw     $a1, 0x24($sp)
/* 01E8 */ lw     $t9, GOT_objFreeObjectType($gp)
/* 01EC */ addiu  $a1, $zero, 0x17
/* 01F0 */ jalr   $t9
/* 01F4 */ nop
/* 01F8 */ lw     $gp, 0x18($sp)
/* 01FC */ lw     $ra, 0x1C($sp)
/* 0200 */ addiu  $sp, $sp, 0x20
/* 0204 */ jr     $ra
/* 0208 */ nop

# export 5
glabel DFdockpoint_getModelFlags
/* 020C */ sw     $a0, 0x0($sp)
/* 0210 */ or     $v0, $zero, $zero
/* 0214 */ jr     $ra
/* 0218 */ nop

# export 6
glabel DFdockpoint_getStateSize
/* 021C */ sw     $a0, 0x0($sp)
/* 0220 */ sw     $a1, 0x4($sp)
/* 0224 */ or     $v0, $zero, $zero
/* 0228 */ jr     $ra
/* 022C */ nop
