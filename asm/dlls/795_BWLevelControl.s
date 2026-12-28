# DLL 795 (id 0x824A): BWLevelControl (objects: BWLevelControl)
# text 0x170, rodata 0x0, data 0x0, bss 0x0
.include "dll.inc"

dll_header 7, 1, 0
dll_ctor   BWLevelControl_ctor
dll_dtor   BWLevelControl_dtor
dll_export BWLevelControl_setup  # 0
dll_export BWLevelControl_control  # 1
dll_export BWLevelControl_update  # 2
dll_export BWLevelControl_print  # 3
dll_export BWLevelControl_free  # 4
dll_export BWLevelControl_getModelFlags  # 5
dll_export BWLevelControl_getStateSize  # 6
dll_header_end

dll_got
got_import objAddObjectType, 0x10
got_import gDLL_amsfx, 0x14
got_import objDrawModel, 0x18
got_import objFreeObjectType, 0x1C
dll_gp_relocs
    .word BWLevelControl_setup
    .word BWLevelControl_control
    .word BWLevelControl_print
    .word BWLevelControl_free
dll_data_relocs
dll_got_end

dll_text

glabel BWLevelControl_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel BWLevelControl_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel BWLevelControl_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x20
/* 0028 */ sw     $ra, 0x1C($sp)
/* 002C */ sw     $gp, 0x18($sp)
/* 0030 */ sw     $a1, 0x24($sp)
/* 0034 */ sw     $a2, 0x28($sp)
/* 0038 */ lw     $t9, GOT_objAddObjectType($gp)
/* 003C */ addiu  $a1, $zero, 0xA
/* 0040 */ jalr   $t9
/* 0044 */ nop
/* 0048 */ lw     $gp, 0x18($sp)
/* 004C */ lw     $ra, 0x1C($sp)
/* 0050 */ addiu  $sp, $sp, 0x20
/* 0054 */ jr     $ra
/* 0058 */ nop

# export 1
glabel BWLevelControl_control
/* 005C */ lui    $gp, 0x0
/* 0060 */ ori    $gp, $gp, 0x0
/* 0064 */ nop
/* 0068 */ addiu  $sp, $sp, -0x20
/* 006C */ sw     $ra, 0x1C($sp)
/* 0070 */ sw     $gp, 0x18($sp)
/* 0074 */ sw     $a0, 0x20($sp)
/* 0078 */ lw     $t6, GOT_gDLL_amsfx($gp)
/* 007C */ lw     $t6, 0x0($t6)
/* 0080 */ lw     $t7, 0x0($t6)
/* 0084 */ lw     $t9, 0x4C($t7)  # gDLL_amsfx[18]
/* 0088 */ jalr   $t9
/* 008C */ nop
/* 0090 */ lw     $gp, 0x18($sp)
/* 0094 */ lw     $ra, 0x1C($sp)
/* 0098 */ addiu  $sp, $sp, 0x20
/* 009C */ jr     $ra
/* 00A0 */ nop

# export 2
glabel BWLevelControl_update
/* 00A4 */ sw     $a0, 0x0($sp)
/* 00A8 */ jr     $ra
/* 00AC */ nop

# export 3
glabel BWLevelControl_print
/* 00B0 */ lui    $gp, 0x0
/* 00B4 */ ori    $gp, $gp, 0x0
/* 00B8 */ nop
/* 00BC */ addiu  $sp, $sp, -0x28
/* 00C0 */ sw     $ra, 0x24($sp)
/* 00C4 */ sw     $gp, 0x20($sp)
/* 00C8 */ lb     $t6, 0x3F($sp)
/* 00CC */ lw     $t7, 0x38($sp)
/* 00D0 */ lui    $at, 0x3F80
/* 00D4 */ beql   $t6, $zero, .LF8
/* 00D8 */ lw     $ra, 0x24($sp)
/* 00DC */ lw     $t9, GOT_objDrawModel($gp)
/* 00E0 */ mtc1   $at, $f18
/* 00E4 */ sw     $t7, 0x10($sp)
/* 00E8 */ jalr   $t9
/* 00EC */ swc1   $f18, 0x14($sp)
/* 00F0 */ lw     $gp, 0x20($sp)
/* 00F4 */ lw     $ra, 0x24($sp)
.LF8:
/* 00F8 */ addiu  $sp, $sp, 0x28
/* 00FC */ jr     $ra
/* 0100 */ nop

# export 4
glabel BWLevelControl_free
/* 0104 */ lui    $gp, 0x0
/* 0108 */ ori    $gp, $gp, 0x0
/* 010C */ nop
/* 0110 */ addiu  $sp, $sp, -0x20
/* 0114 */ sw     $ra, 0x1C($sp)
/* 0118 */ sw     $gp, 0x18($sp)
/* 011C */ sw     $a1, 0x24($sp)
/* 0120 */ lw     $t9, GOT_objFreeObjectType($gp)
/* 0124 */ addiu  $a1, $zero, 0xA
/* 0128 */ jalr   $t9
/* 012C */ nop
/* 0130 */ lw     $gp, 0x18($sp)
/* 0134 */ lw     $ra, 0x1C($sp)
/* 0138 */ addiu  $sp, $sp, 0x20
/* 013C */ jr     $ra
/* 0140 */ nop

# export 5
glabel BWLevelControl_getModelFlags
/* 0144 */ sw     $a0, 0x0($sp)
/* 0148 */ or     $v0, $zero, $zero
/* 014C */ jr     $ra
/* 0150 */ nop

# export 6
glabel BWLevelControl_getStateSize
/* 0154 */ sw     $a0, 0x0($sp)
/* 0158 */ sw     $a1, 0x4($sp)
/* 015C */ or     $v0, $zero, $zero
/* 0160 */ jr     $ra
/* 0164 */ nop
/* 0168 */ nop
/* 016C */ nop
