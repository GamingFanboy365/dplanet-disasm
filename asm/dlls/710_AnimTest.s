# DLL 710 (id 0x81F5): AnimTest (objects: AnimTest)
# text 0x140, rodata 0x0, data 0x0, bss 0x0
.include "dll.inc"

dll_header 7, 1, 0
dll_ctor   AnimTest_ctor
dll_dtor   AnimTest_dtor
dll_export AnimTest_setup  # 0
dll_export AnimTest_control  # 1
dll_export AnimTest_update  # 2
dll_export AnimTest_print  # 3
dll_export AnimTest_free  # 4
dll_export AnimTest_getModelFlags  # 5
dll_export AnimTest_getStateSize  # 6
dll_header_end

dll_got
got_import gDLL_amsfx, 0x10
got_import objGetSidekick, 0x14
got_import objSendMessageToAll, 0x18
got_import objDrawModel, 0x1C
dll_gp_relocs
    .word AnimTest_control
    .word AnimTest_print
dll_data_relocs
dll_got_end

dll_text

glabel AnimTest_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel AnimTest_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel AnimTest_setup
/* 0018 */ sw     $a0, 0x0($sp)
/* 001C */ sw     $a1, 0x4($sp)
/* 0020 */ sw     $a2, 0x8($sp)
/* 0024 */ jr     $ra
/* 0028 */ nop

# export 1
glabel AnimTest_control
/* 002C */ lui    $gp, 0x0
/* 0030 */ ori    $gp, $gp, 0x0
/* 0034 */ nop
/* 0038 */ addiu  $sp, $sp, -0x28
/* 003C */ sw     $ra, 0x24($sp)
/* 0040 */ sw     $gp, 0x20($sp)
/* 0044 */ sw     $a0, 0x28($sp)
/* 0048 */ lw     $t6, GOT_gDLL_amsfx($gp)
/* 004C */ lw     $t6, 0x0($t6)
/* 0050 */ lw     $t7, 0x0($t6)
/* 0054 */ lw     $t9, 0x4C($t7)  # gDLL_amsfx[18]
/* 0058 */ jalr   $t9
/* 005C */ nop
/* 0060 */ lw     $gp, 0x20($sp)
/* 0064 */ lw     $t9, GOT_objGetSidekick($gp)
/* 0068 */ jalr   $t9
/* 006C */ nop
/* 0070 */ bnez   $v0, .L98
/* 0074 */ lw     $gp, 0x20($sp)
/* 0078 */ lw     $t9, GOT_objSendMessageToAll($gp)
/* 007C */ addiu  $a0, $zero, 0x1F
/* 0080 */ or     $a1, $zero, $zero
/* 0084 */ lw     $a2, 0x28($sp)
/* 0088 */ addiu  $a3, $zero, 0x11
/* 008C */ jalr   $t9
/* 0090 */ sw     $zero, 0x10($sp)
/* 0094 */ lw     $gp, 0x20($sp)
.L98:
/* 0098 */ lw     $ra, 0x24($sp)
/* 009C */ addiu  $sp, $sp, 0x28
/* 00A0 */ jr     $ra
/* 00A4 */ nop

# export 2
glabel AnimTest_update
/* 00A8 */ sw     $a0, 0x0($sp)
/* 00AC */ jr     $ra
/* 00B0 */ nop

# export 3
glabel AnimTest_print
/* 00B4 */ lui    $gp, 0x0
/* 00B8 */ ori    $gp, $gp, 0x0
/* 00BC */ nop
/* 00C0 */ addiu  $sp, $sp, -0x28
/* 00C4 */ sw     $ra, 0x24($sp)
/* 00C8 */ sw     $gp, 0x20($sp)
/* 00CC */ lb     $t6, 0x3F($sp)
/* 00D0 */ lw     $t7, 0x38($sp)
/* 00D4 */ lui    $at, 0x3F80
/* 00D8 */ beql   $t6, $zero, .LFC
/* 00DC */ lw     $ra, 0x24($sp)
/* 00E0 */ lw     $t9, GOT_objDrawModel($gp)
/* 00E4 */ mtc1   $at, $f18
/* 00E8 */ sw     $t7, 0x10($sp)
/* 00EC */ jalr   $t9
/* 00F0 */ swc1   $f18, 0x14($sp)
/* 00F4 */ lw     $gp, 0x20($sp)
/* 00F8 */ lw     $ra, 0x24($sp)
.LFC:
/* 00FC */ addiu  $sp, $sp, 0x28
/* 0100 */ jr     $ra
/* 0104 */ nop

# export 4
glabel AnimTest_free
/* 0108 */ sw     $a0, 0x0($sp)
/* 010C */ sw     $a1, 0x4($sp)
/* 0110 */ jr     $ra
/* 0114 */ nop

# export 5
glabel AnimTest_getModelFlags
/* 0118 */ sw     $a0, 0x0($sp)
/* 011C */ or     $v0, $zero, $zero
/* 0120 */ jr     $ra
/* 0124 */ nop

# export 6
glabel AnimTest_getStateSize
/* 0128 */ sw     $a0, 0x0($sp)
/* 012C */ sw     $a1, 0x4($sp)
/* 0130 */ or     $v0, $zero, $zero
/* 0134 */ jr     $ra
/* 0138 */ nop
/* 013C */ nop
