# DLL 588 (id 0x817B): DIMFlag (objects: DIMFlag, SB_ShipFlag)
# text 0x180, rodata 0x0, data 0x0, bss 0x0
.include "dll.inc"

dll_header 7, 1, 0
dll_ctor   DIMFlag_ctor
dll_dtor   DIMFlag_dtor
dll_export DIMFlag_setup  # 0
dll_export DIMFlag_control  # 1
dll_export DIMFlag_update  # 2
dll_export DIMFlag_print  # 3
dll_export DIMFlag_free  # 4
dll_export DIMFlag_getModelFlags  # 5
dll_export DIMFlag_getStateSize  # 6
dll_header_end

dll_got
got_import func_80023D30, 0x10
got_import D_8008C950, 0x14
got_import func_80024108, 0x18
got_import func_80035000, 0x1C
dll_gp_relocs
    .word DIMFlag_setup
    .word DIMFlag_control
    .word DIMFlag_print
dll_data_relocs
dll_got_end

dll_text

glabel DIMFlag_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel DIMFlag_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel DIMFlag_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x20
/* 0028 */ sw     $ra, 0x1C($sp)
/* 002C */ sw     $gp, 0x18($sp)
/* 0030 */ sw     $a1, 0x24($sp)
/* 0034 */ sw     $a2, 0x28($sp)
/* 0038 */ lw     $t6, 0x24($sp)
/* 003C */ or     $a1, $zero, $zero
/* 0040 */ addiu  $a2, $zero, 0x0
/* 0044 */ lb     $t7, 0x18($t6)
/* 0048 */ or     $a3, $zero, $zero
/* 004C */ sll    $t8, $t7, 8
/* 0050 */ sh     $t8, 0x0($a0)
/* 0054 */ lw     $t9, GOT_func_80023D30($gp)
/* 0058 */ jalr   $t9
/* 005C */ nop
/* 0060 */ lw     $gp, 0x18($sp)
/* 0064 */ lw     $ra, 0x1C($sp)
/* 0068 */ addiu  $sp, $sp, 0x20
/* 006C */ jr     $ra
/* 0070 */ nop

# export 1
glabel DIMFlag_control
/* 0074 */ lui    $gp, 0x0
/* 0078 */ ori    $gp, $gp, 0x0
/* 007C */ nop
/* 0080 */ addiu  $sp, $sp, -0x20
/* 0084 */ sw     $ra, 0x1C($sp)
/* 0088 */ sw     $gp, 0x18($sp)
/* 008C */ lw     $t6, GOT_D_8008C950($gp)
/* 0090 */ lui    $a1, 0x3BE5
/* 0094 */ ori    $a1, $a1, 0x6042
/* 0098 */ lbu    $t6, 0x0($t6)
/* 009C */ lui    $at, 0x4F80
/* 00A0 */ mtc1   $t6, $f4
/* 00A4 */ bgez   $t6, .LB8
/* 00A8 */ cvt.s.w $f4, $f4
/* 00AC */ mtc1   $at, $f6
/* 00B0 */ nop
/* 00B4 */ add.s  $f4, $f4, $f6
.LB8:
/* 00B8 */ lw     $t9, GOT_func_80024108($gp)
/* 00BC */ mfc1   $a2, $f4
/* 00C0 */ or     $a3, $zero, $zero
/* 00C4 */ jalr   $t9
/* 00C8 */ nop
/* 00CC */ lw     $gp, 0x18($sp)
/* 00D0 */ lw     $ra, 0x1C($sp)
/* 00D4 */ addiu  $sp, $sp, 0x20
/* 00D8 */ jr     $ra
/* 00DC */ nop

# export 2
glabel DIMFlag_update
/* 00E0 */ sw     $a0, 0x0($sp)
/* 00E4 */ jr     $ra
/* 00E8 */ nop

# export 3
glabel DIMFlag_print
/* 00EC */ lui    $gp, 0x0
/* 00F0 */ ori    $gp, $gp, 0x0
/* 00F4 */ nop
/* 00F8 */ addiu  $sp, $sp, -0x28
/* 00FC */ sw     $ra, 0x24($sp)
/* 0100 */ sw     $gp, 0x20($sp)
/* 0104 */ lb     $t6, 0x3F($sp)
/* 0108 */ lw     $t7, 0x38($sp)
/* 010C */ lui    $at, 0x3F80
/* 0110 */ beql   $t6, $zero, .L134
/* 0114 */ lw     $ra, 0x24($sp)
/* 0118 */ lw     $t9, GOT_func_80035000($gp)
/* 011C */ mtc1   $at, $f18
/* 0120 */ sw     $t7, 0x10($sp)
/* 0124 */ jalr   $t9
/* 0128 */ swc1   $f18, 0x14($sp)
/* 012C */ lw     $gp, 0x20($sp)
/* 0130 */ lw     $ra, 0x24($sp)
.L134:
/* 0134 */ addiu  $sp, $sp, 0x28
/* 0138 */ jr     $ra
/* 013C */ nop

# export 4
glabel DIMFlag_free
/* 0140 */ sw     $a0, 0x0($sp)
/* 0144 */ sw     $a1, 0x4($sp)
/* 0148 */ jr     $ra
/* 014C */ nop

# export 5
glabel DIMFlag_getModelFlags
/* 0150 */ sw     $a0, 0x0($sp)
/* 0154 */ or     $v0, $zero, $zero
/* 0158 */ jr     $ra
/* 015C */ nop

# export 6
glabel DIMFlag_getStateSize
/* 0160 */ sw     $a0, 0x0($sp)
/* 0164 */ sw     $a1, 0x4($sp)
/* 0168 */ or     $v0, $zero, $zero
/* 016C */ jr     $ra
/* 0170 */ nop
/* 0174 */ nop
/* 0178 */ nop
/* 017C */ nop
