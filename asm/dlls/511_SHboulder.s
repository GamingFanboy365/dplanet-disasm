# DLL 511 (id 0x812E): SHboulder (objects: SHboulder)
# text 0x160, rodata 0x0, data 0x0, bss 0x0
.include "dll.inc"

dll_header 7, 1, 0
dll_ctor   SHboulder_ctor
dll_dtor   SHboulder_dtor
dll_export SHboulder_setup  # 0
dll_export SHboulder_control  # 1
dll_export SHboulder_update  # 2
dll_export SHboulder_print  # 3
dll_export SHboulder_free  # 4
dll_export SHboulder_getModelFlags  # 5
dll_export SHboulder_getStateSize  # 6
dll_header_end

dll_got
got_import D_8008C950, 0x10
got_import func_80025F40, 0x14
got_import func_80035000, 0x18
dll_gp_relocs
    .word SHboulder_control
    .word SHboulder_print
dll_data_relocs
dll_got_end

dll_text

glabel SHboulder_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel SHboulder_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel SHboulder_setup
/* 0018 */ sw     $a0, 0x0($sp)
/* 001C */ sw     $a1, 0x4($sp)
/* 0020 */ sw     $a2, 0x8($sp)
/* 0024 */ jr     $ra
/* 0028 */ nop

# export 1
glabel SHboulder_control
/* 002C */ lui    $gp, 0x0
/* 0030 */ ori    $gp, $gp, 0x0
/* 0034 */ nop
/* 0038 */ addiu  $sp, $sp, -0x40
/* 003C */ sw     $ra, 0x1C($sp)
/* 0040 */ sw     $gp, 0x18($sp)
/* 0044 */ lw     $v1, 0xB8($a0)
/* 0048 */ addiu  $at, $zero, 0x1
/* 004C */ addiu  $a1, $sp, 0x2C
/* 0050 */ lbu    $v0, 0x0($v1)
/* 0054 */ beqz   $v0, .L8C
/* 0058 */ nop
/* 005C */ bne    $v0, $at, .L8C
/* 0060 */ nop
/* 0064 */ lw     $t7, GOT_D_8008C950($gp)
/* 0068 */ lbu    $t6, 0x36($a0)
/* 006C */ lbu    $t7, 0x0($t7)
/* 0070 */ subu   $v0, $t6, $t7
/* 0074 */ sll    $t8, $v0, 2
/* 0078 */ bgez   $t8, .L84
/* 007C */ or     $v0, $t8, $zero
/* 0080 */ or     $v0, $zero, $zero
.L84:
/* 0084 */ b      .LB8
/* 0088 */ sb     $v0, 0x36($a0)
.L8C:
/* 008C */ lw     $t9, GOT_func_80025F40($gp)
/* 0090 */ addiu  $a2, $sp, 0x3C
/* 0094 */ addiu  $a3, $sp, 0x38
/* 0098 */ jalr   $t9
/* 009C */ sw     $v1, 0x28($sp)
/* 00A0 */ addiu  $at, $zero, 0x5
/* 00A4 */ lw     $gp, 0x18($sp)
/* 00A8 */ bne    $v0, $at, .LB8
/* 00AC */ lw     $v1, 0x28($sp)
/* 00B0 */ addiu  $t9, $zero, 0x1
/* 00B4 */ sb     $t9, 0x0($v1)
.LB8:
/* 00B8 */ lw     $ra, 0x1C($sp)
/* 00BC */ addiu  $sp, $sp, 0x40
/* 00C0 */ jr     $ra
/* 00C4 */ nop

# export 2
glabel SHboulder_update
/* 00C8 */ sw     $a0, 0x0($sp)
/* 00CC */ jr     $ra
/* 00D0 */ nop

# export 3
glabel SHboulder_print
/* 00D4 */ lui    $gp, 0x0
/* 00D8 */ ori    $gp, $gp, 0x0
/* 00DC */ nop
/* 00E0 */ addiu  $sp, $sp, -0x28
/* 00E4 */ sw     $ra, 0x24($sp)
/* 00E8 */ sw     $gp, 0x20($sp)
/* 00EC */ lb     $t6, 0x3F($sp)
/* 00F0 */ lw     $t7, 0x38($sp)
/* 00F4 */ lui    $at, 0x3F80
/* 00F8 */ beql   $t6, $zero, .L11C
/* 00FC */ lw     $ra, 0x24($sp)
/* 0100 */ lw     $t9, GOT_func_80035000($gp)
/* 0104 */ mtc1   $at, $f18
/* 0108 */ sw     $t7, 0x10($sp)
/* 010C */ jalr   $t9
/* 0110 */ swc1   $f18, 0x14($sp)
/* 0114 */ lw     $gp, 0x20($sp)
/* 0118 */ lw     $ra, 0x24($sp)
.L11C:
/* 011C */ addiu  $sp, $sp, 0x28
/* 0120 */ jr     $ra
/* 0124 */ nop

# export 4
glabel SHboulder_free
/* 0128 */ sw     $a0, 0x0($sp)
/* 012C */ sw     $a1, 0x4($sp)
/* 0130 */ jr     $ra
/* 0134 */ nop

# export 5
glabel SHboulder_getModelFlags
/* 0138 */ sw     $a0, 0x0($sp)
/* 013C */ or     $v0, $zero, $zero
/* 0140 */ jr     $ra
/* 0144 */ nop

# export 6
glabel SHboulder_getStateSize
/* 0148 */ sw     $a0, 0x0($sp)
/* 014C */ sw     $a1, 0x4($sp)
/* 0150 */ or     $v0, $zero, $zero
/* 0154 */ jr     $ra
/* 0158 */ nop
/* 015C */ nop
