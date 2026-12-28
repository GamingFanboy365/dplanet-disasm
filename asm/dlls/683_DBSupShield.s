# DLL 683 (id 0x81DA): DBSupShield (objects: DBSupShield)
# text 0x140, rodata 0x20, data 0x0, bss 0x0
.include "dll.inc"

dll_header 7, 1, 0
dll_ctor   DBSupShield_ctor
dll_dtor   DBSupShield_dtor
dll_export DBSupShield_setup  # 0
dll_export DBSupShield_control  # 1
dll_export DBSupShield_update  # 2
dll_export DBSupShield_print  # 3
dll_export DBSupShield_free  # 4
dll_export DBSupShield_getModelFlags  # 5
dll_export DBSupShield_getStateSize  # 6
dll_header_end

dll_got
got_import func_80026940, 0x10
got_import func_80025F40, 0x14
dll_gp_relocs
    .word DBSupShield_setup
    .word DBSupShield_update
dll_data_relocs
dll_got_end

dll_text

glabel DBSupShield_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel DBSupShield_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel DBSupShield_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x20
/* 0028 */ sw     $ra, 0x1C($sp)
/* 002C */ sw     $gp, 0x18($sp)
/* 0030 */ sw     $a2, 0x28($sp)
/* 0034 */ lh     $a2, 0x1A($a1)
/* 0038 */ beql   $a2, $zero, .L5C
/* 003C */ lw     $ra, 0x1C($sp)
/* 0040 */ lw     $t9, GOT_func_80026940($gp)
/* 0044 */ sll    $a1, $a2, 16
/* 0048 */ sra    $t6, $a1, 16
/* 004C */ jalr   $t9
/* 0050 */ or     $a1, $t6, $zero
/* 0054 */ lw     $gp, 0x18($sp)
/* 0058 */ lw     $ra, 0x1C($sp)
.L5C:
/* 005C */ addiu  $sp, $sp, 0x20
/* 0060 */ jr     $ra
/* 0064 */ nop

# export 1
glabel DBSupShield_control
/* 0068 */ sw     $a0, 0x0($sp)
/* 006C */ jr     $ra
/* 0070 */ nop

# export 2
glabel DBSupShield_update
/* 0074 */ lui    $gp, 0x0
/* 0078 */ ori    $gp, $gp, 0x0
/* 007C */ nop
/* 0080 */ addiu  $sp, $sp, -0x28
/* 0084 */ sw     $ra, 0x1C($sp)
/* 0088 */ sw     $gp, 0x18($sp)
/* 008C */ lw     $t9, GOT_func_80025F40($gp)
/* 0090 */ addiu  $a1, $sp, 0x20
/* 0094 */ or     $a2, $zero, $zero
/* 0098 */ jalr   $t9
/* 009C */ or     $a3, $zero, $zero
/* 00A0 */ addiu  $at, $zero, 0x12
/* 00A4 */ bne    $v0, $at, .LE4
/* 00A8 */ lw     $gp, 0x18($sp)
/* 00AC */ lw     $t7, 0x20($sp)
/* 00B0 */ addiu  $t6, $zero, 0x34D
/* 00B4 */ sh     $t6, 0x46($t7)
/* 00B8 */ lw     $t8, 0x20($sp)
/* 00BC */ lh     $t9, 0x46($t8)
/* 00C0 */ beql   $t9, $zero, .LE8
/* 00C4 */ lw     $ra, 0x1C($sp)
/* 00C8 */ lw     $t0, 0x68($t8)
/* 00CC */ or     $a0, $t8, $zero
/* 00D0 */ lw     $t1, 0x0($t0)
/* 00D4 */ lw     $t9, 0x2C($t1)
/* 00D8 */ jalr   $t9
/* 00DC */ nop
/* 00E0 */ lw     $gp, 0x18($sp)
.LE4:
/* 00E4 */ lw     $ra, 0x1C($sp)
.LE8:
/* 00E8 */ addiu  $sp, $sp, 0x28
/* 00EC */ jr     $ra
/* 00F0 */ nop

# export 3
glabel DBSupShield_print
/* 00F4 */ sw     $a0, 0x0($sp)
/* 00F8 */ sw     $a1, 0x4($sp)
/* 00FC */ sw     $a2, 0x8($sp)
/* 0100 */ sw     $a3, 0xC($sp)
/* 0104 */ jr     $ra
/* 0108 */ nop

# export 4
glabel DBSupShield_free
/* 010C */ sw     $a0, 0x0($sp)
/* 0110 */ sw     $a1, 0x4($sp)
/* 0114 */ jr     $ra
/* 0118 */ nop

# export 5
glabel DBSupShield_getModelFlags
/* 011C */ sw     $a0, 0x0($sp)
/* 0120 */ or     $v0, $zero, $zero
/* 0124 */ jr     $ra
/* 0128 */ nop

# export 6
glabel DBSupShield_getStateSize
/* 012C */ sw     $a0, 0x0($sp)
/* 0130 */ sw     $a1, 0x4($sp)
/* 0134 */ or     $v0, $zero, $zero
/* 0138 */ jr     $ra
/* 013C */ nop

dll_rodata
ro_0:
    .asciz " Killing Bullet "
    .balign 4
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
