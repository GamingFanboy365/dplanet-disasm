# DLL 426 (id 0x80D9): DFcavedoor (objects: DFcavedoor)
# text 0x150, rodata 0x0, data 0x0, bss 0x0
.include "dll.inc"

dll_header 7, 1, 0
dll_ctor   DFcavedoor_ctor
dll_dtor   DFcavedoor_dtor
dll_export DFcavedoor_setup  # 0
dll_export DFcavedoor_control  # 1
dll_export DFcavedoor_update  # 2
dll_export DFcavedoor_print  # 3
dll_export DFcavedoor_free  # 4
dll_export DFcavedoor_getModelFlags  # 5
dll_export DFcavedoor_getStateSize  # 6
dll_header_end

dll_got
got_import func_800147EC, 0x10
got_import func_80035000, 0x14
dll_gp_relocs
    .word DFcavedoor_control
    .word DFcavedoor_print
dll_data_relocs
dll_got_end

dll_text

glabel DFcavedoor_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel DFcavedoor_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel DFcavedoor_setup
/* 0018 */ sw     $a2, 0x8($sp)
/* 001C */ lbu    $t6, 0x18($a1)
/* 0020 */ sll    $t7, $t6, 8
/* 0024 */ sh     $t7, 0x4($a0)
/* 0028 */ lbu    $t8, 0x19($a1)
/* 002C */ sll    $t9, $t8, 8
/* 0030 */ sh     $t9, 0x2($a0)
/* 0034 */ lbu    $t0, 0x1A($a1)
/* 0038 */ sll    $t1, $t0, 8
/* 003C */ sh     $t1, 0x0($a0)
/* 0040 */ jr     $ra
/* 0044 */ nop

# export 1
glabel DFcavedoor_control
/* 0048 */ lui    $gp, 0x0
/* 004C */ ori    $gp, $gp, 0x0
/* 0050 */ nop
/* 0054 */ addiu  $sp, $sp, -0x20
/* 0058 */ sw     $ra, 0x1C($sp)
/* 005C */ sw     $gp, 0x18($sp)
/* 0060 */ or     $a1, $a0, $zero
/* 0064 */ lh     $t6, 0x6($a1)
/* 0068 */ andi   $t7, $t6, 0x4000
/* 006C */ bnel   $t7, $zero, .LA4
/* 0070 */ lw     $ra, 0x1C($sp)
/* 0074 */ lw     $t9, GOT_func_800147EC($gp)
/* 0078 */ addiu  $a0, $zero, 0x293
/* 007C */ sw     $a1, 0x20($sp)
/* 0080 */ jalr   $t9
/* 0084 */ nop
/* 0088 */ lw     $gp, 0x18($sp)
/* 008C */ beqz   $v0, .LA0
/* 0090 */ lw     $a1, 0x20($sp)
/* 0094 */ lh     $t8, 0x6($a1)
/* 0098 */ ori    $t9, $t8, 0x4000
/* 009C */ sh     $t9, 0x6($a1)
.LA0:
/* 00A0 */ lw     $ra, 0x1C($sp)
.LA4:
/* 00A4 */ addiu  $sp, $sp, 0x20
/* 00A8 */ jr     $ra
/* 00AC */ nop

# export 2
glabel DFcavedoor_update
/* 00B0 */ sw     $a0, 0x0($sp)
/* 00B4 */ jr     $ra
/* 00B8 */ nop

# export 3
glabel DFcavedoor_print
/* 00BC */ lui    $gp, 0x0
/* 00C0 */ ori    $gp, $gp, 0x0
/* 00C4 */ nop
/* 00C8 */ addiu  $sp, $sp, -0x28
/* 00CC */ sw     $ra, 0x24($sp)
/* 00D0 */ sw     $gp, 0x20($sp)
/* 00D4 */ lb     $t6, 0x3F($sp)
/* 00D8 */ lw     $t7, 0x38($sp)
/* 00DC */ lui    $at, 0x3F80
/* 00E0 */ beql   $t6, $zero, .L104
/* 00E4 */ lw     $ra, 0x24($sp)
/* 00E8 */ lw     $t9, GOT_func_80035000($gp)
/* 00EC */ mtc1   $at, $f18
/* 00F0 */ sw     $t7, 0x10($sp)
/* 00F4 */ jalr   $t9
/* 00F8 */ swc1   $f18, 0x14($sp)
/* 00FC */ lw     $gp, 0x20($sp)
/* 0100 */ lw     $ra, 0x24($sp)
.L104:
/* 0104 */ addiu  $sp, $sp, 0x28
/* 0108 */ jr     $ra
/* 010C */ nop

# export 4
glabel DFcavedoor_free
/* 0110 */ sw     $a0, 0x0($sp)
/* 0114 */ sw     $a1, 0x4($sp)
/* 0118 */ jr     $ra
/* 011C */ nop

# export 5
glabel DFcavedoor_getModelFlags
/* 0120 */ sw     $a0, 0x0($sp)
/* 0124 */ or     $v0, $zero, $zero
/* 0128 */ jr     $ra
/* 012C */ nop

# export 6
glabel DFcavedoor_getStateSize
/* 0130 */ sw     $a0, 0x0($sp)
/* 0134 */ sw     $a1, 0x4($sp)
/* 0138 */ or     $v0, $zero, $zero
/* 013C */ jr     $ra
/* 0140 */ nop
/* 0144 */ nop
/* 0148 */ nop
/* 014C */ nop
