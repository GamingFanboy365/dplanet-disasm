# DLL 670 (id 0x81CD): DBExpbit (objects: DBExpbit)
# text 0x190, rodata 0x0, data 0x0, bss 0x0
.include "dll.inc"

dll_header 7, 1, 0
dll_ctor   DBExpbit_ctor
dll_dtor   DBExpbit_dtor
dll_export DBExpbit_setup  # 0
dll_export DBExpbit_control  # 1
dll_export DBExpbit_update  # 2
dll_export DBExpbit_print  # 3
dll_export DBExpbit_free  # 4
dll_export DBExpbit_getModelFlags  # 5
dll_export DBExpbit_getStateSize  # 6
dll_header_end

dll_got
got_import objSetModelNo, 0x10
got_import objAddObjectType, 0x14
got_import objDrawModel, 0x18
got_import objFreeObjectType, 0x1C
dll_gp_relocs
    .word DBExpbit_setup
    .word DBExpbit_print
    .word DBExpbit_free
dll_data_relocs
dll_got_end

dll_text

glabel DBExpbit_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel DBExpbit_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel DBExpbit_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x20
/* 0028 */ sw     $ra, 0x1C($sp)
/* 002C */ sw     $gp, 0x18($sp)
/* 0030 */ or     $a3, $a1, $zero
/* 0034 */ lw     $v0, 0xB8($a0)
/* 0038 */ sb     $a2, 0x0($v0)
/* 003C */ lw     $t9, GOT_objSetModelNo($gp)
/* 0040 */ lh     $a1, 0x1A($a3)
/* 0044 */ sw     $a3, 0x24($sp)
/* 0048 */ jalr   $t9
/* 004C */ sw     $a0, 0x20($sp)
/* 0050 */ lw     $a3, 0x24($sp)
/* 0054 */ lw     $a0, 0x20($sp)
/* 0058 */ lw     $gp, 0x18($sp)
/* 005C */ lwc1   $f4, 0x8($a3)
/* 0060 */ addiu  $a1, $zero, 0x29
/* 0064 */ swc1   $f4, 0xC($a0)
/* 0068 */ lwc1   $f6, 0xC($a3)
/* 006C */ swc1   $f6, 0x10($a0)
/* 0070 */ lwc1   $f8, 0x10($a3)
/* 0074 */ swc1   $f8, 0x14($a0)
/* 0078 */ lw     $t9, GOT_objAddObjectType($gp)
/* 007C */ jalr   $t9
/* 0080 */ nop
/* 0084 */ lw     $gp, 0x18($sp)
/* 0088 */ lw     $ra, 0x1C($sp)
/* 008C */ addiu  $sp, $sp, 0x20
/* 0090 */ jr     $ra
/* 0094 */ nop

# export 1
glabel DBExpbit_control
/* 0098 */ lw     $v0, 0xB8($a0)
/* 009C */ sb     $zero, 0x0($v0)
/* 00A0 */ jr     $ra
/* 00A4 */ nop

# export 2
glabel DBExpbit_update
/* 00A8 */ sw     $a0, 0x0($sp)
/* 00AC */ jr     $ra
/* 00B0 */ nop

# export 3
glabel DBExpbit_print
/* 00B4 */ lui    $gp, 0x0
/* 00B8 */ ori    $gp, $gp, 0x0
/* 00BC */ nop
/* 00C0 */ addiu  $sp, $sp, -0x28
/* 00C4 */ sw     $ra, 0x24($sp)
/* 00C8 */ sw     $gp, 0x20($sp)
/* 00CC */ lb     $t6, 0x3F($sp)
/* 00D0 */ lw     $v0, 0x4C($a0)
/* 00D4 */ lw     $v1, 0xB8($a0)
/* 00D8 */ beql   $t6, $zero, .L120
/* 00DC */ lw     $ra, 0x24($sp)
/* 00E0 */ lh     $t7, 0x1C($v0)
/* 00E4 */ bnel   $t7, $zero, .LFC
/* 00E8 */ lw     $t9, 0x38($sp)
/* 00EC */ lbu    $t8, 0x0($v1)
/* 00F0 */ beql   $t8, $zero, .L120
/* 00F4 */ lw     $ra, 0x24($sp)
/* 00F8 */ lw     $t9, 0x38($sp)
.LFC:
/* 00FC */ lui    $at, 0x3F80
/* 0100 */ mtc1   $at, $f4
/* 0104 */ sw     $t9, 0x10($sp)
/* 0108 */ lw     $t9, GOT_objDrawModel($gp)
/* 010C */ swc1   $f4, 0x14($sp)
/* 0110 */ jalr   $t9
/* 0114 */ nop
/* 0118 */ lw     $gp, 0x20($sp)
/* 011C */ lw     $ra, 0x24($sp)
.L120:
/* 0120 */ addiu  $sp, $sp, 0x28
/* 0124 */ jr     $ra
/* 0128 */ nop

# export 4
glabel DBExpbit_free
/* 012C */ lui    $gp, 0x0
/* 0130 */ ori    $gp, $gp, 0x0
/* 0134 */ nop
/* 0138 */ addiu  $sp, $sp, -0x20
/* 013C */ sw     $ra, 0x1C($sp)
/* 0140 */ sw     $gp, 0x18($sp)
/* 0144 */ sw     $a1, 0x24($sp)
/* 0148 */ lw     $t9, GOT_objFreeObjectType($gp)
/* 014C */ addiu  $a1, $zero, 0x29
/* 0150 */ jalr   $t9
/* 0154 */ nop
/* 0158 */ lw     $gp, 0x18($sp)
/* 015C */ lw     $ra, 0x1C($sp)
/* 0160 */ addiu  $sp, $sp, 0x20
/* 0164 */ jr     $ra
/* 0168 */ nop

# export 5
glabel DBExpbit_getModelFlags
/* 016C */ sw     $a0, 0x0($sp)
/* 0170 */ or     $v0, $zero, $zero
/* 0174 */ jr     $ra
/* 0178 */ nop

# export 6
glabel DBExpbit_getStateSize
/* 017C */ sw     $a0, 0x0($sp)
/* 0180 */ sw     $a1, 0x4($sp)
/* 0184 */ addiu  $v0, $zero, 0x1
/* 0188 */ jr     $ra
/* 018C */ nop
