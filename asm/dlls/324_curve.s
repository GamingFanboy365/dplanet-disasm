# DLL 324 (id 0x8073): curve (objects: curve)
# text 0x190, rodata 0x10, data 0x10, bss 0x10
.include "dll.inc"

dll_header 9, 1, 1
dll_ctor   curve_ctor
dll_dtor   curve_dtor
dll_export curve_setup  # 0
dll_export curve_control  # 1
dll_export curve_update  # 2
dll_export curve_print  # 3
dll_export curve_free  # 4
dll_export curve_getModelFlags  # 5
dll_export curve_getStateSize  # 6
dll_export curve_emptyExport7  # 7
dll_export curve_getUnusedNumber  # 8
dll_header_end

dll_got
got_import objDrawModel, 0x10
dll_gp_relocs
    .word curve_ctor
    .word curve_setup
    .word curve_print
    .word curve_getUnusedNumber
dll_data_relocs
dll_got_end

dll_text

glabel curve_ctor
/* 0000 */ lui    $gp, 0x0
/* 0004 */ ori    $gp, $gp, 0x0
/* 0008 */ nop
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ lw     $at, GOT_bss($gp)
/* 0014 */ addiu  $t6, $zero, -0x1
/* 0018 */ sw     $t6, %lo(bss_4)($at)
/* 001C */ jr     $ra
/* 0020 */ nop

glabel curve_dtor
/* 0024 */ sw     $a0, 0x0($sp)
/* 0028 */ jr     $ra
/* 002C */ nop

# export 0
glabel curve_setup
/* 0030 */ lui    $gp, 0x0
/* 0034 */ ori    $gp, $gp, 0x0
/* 0038 */ nop
/* 003C */ sw     $a2, 0x8($sp)
/* 0040 */ lb     $t6, 0x2C($a1)
/* 0044 */ addiu  $at, $zero, 0x8
/* 0048 */ sll    $t7, $t6, 8
/* 004C */ sh     $t7, 0x0($a0)
/* 0050 */ lb     $t8, 0x2D($a1)
/* 0054 */ sll    $t9, $t8, 8
/* 0058 */ sh     $t9, 0x2($a0)
/* 005C */ lb     $v0, 0x19($a1)
/* 0060 */ beq    $v0, $at, .L70
/* 0064 */ addiu  $at, $zero, 0x1A
/* 0068 */ bnel   $v0, $at, .L80
/* 006C */ addiu  $at, $zero, 0x15
.L70:
/* 0070 */ lh     $t0, 0x38($a1)
/* 0074 */ sh     $t0, 0x4($a0)
/* 0078 */ lb     $v0, 0x19($a1)
/* 007C */ addiu  $at, $zero, 0x15
.L80:
/* 0080 */ bne    $v0, $at, .L94
/* 0084 */ lui    $at, 0x3FA0
/* 0088 */ mtc1   $at, $f4
/* 008C */ jr     $ra
/* 0090 */ swc1   $f4, 0x8($a0)
.L94:
/* 0094 */ addiu  $at, $zero, 0x16
/* 0098 */ bnel   $v0, $at, .LB4
/* 009C */ lw     $t1, 0x50($a0)
/* 00A0 */ lw     $at, GOT_ro($gp)
/* 00A4 */ lwc1   $f6, %lo(ro_0)($at)
/* 00A8 */ jr     $ra
/* 00AC */ swc1   $f6, 0x8($a0)
/* 00B0 */ lw     $t1, 0x50($a0)
.LB4:
/* 00B4 */ lwc1   $f8, 0x4($t1)
/* 00B8 */ swc1   $f8, 0x8($a0)
/* 00BC */ jr     $ra
/* 00C0 */ nop

# export 1
glabel curve_control
/* 00C4 */ sw     $a0, 0x0($sp)
/* 00C8 */ jr     $ra
/* 00CC */ nop

# export 2
glabel curve_update
/* 00D0 */ sw     $a0, 0x0($sp)
/* 00D4 */ jr     $ra
/* 00D8 */ nop

# export 3
glabel curve_print
/* 00DC */ lui    $gp, 0x0
/* 00E0 */ ori    $gp, $gp, 0x0
/* 00E4 */ nop
/* 00E8 */ addiu  $sp, $sp, -0x28
/* 00EC */ sw     $ra, 0x24($sp)
/* 00F0 */ sw     $gp, 0x20($sp)
/* 00F4 */ lb     $t6, 0x3F($sp)
/* 00F8 */ lw     $t7, 0x38($sp)
/* 00FC */ lui    $at, 0x3F80
/* 0100 */ beql   $t6, $zero, .L124
/* 0104 */ lw     $ra, 0x24($sp)
/* 0108 */ lw     $t9, GOT_objDrawModel($gp)
/* 010C */ mtc1   $at, $f18
/* 0110 */ sw     $t7, 0x10($sp)
/* 0114 */ jalr   $t9
/* 0118 */ swc1   $f18, 0x14($sp)
/* 011C */ lw     $gp, 0x20($sp)
/* 0120 */ lw     $ra, 0x24($sp)
.L124:
/* 0124 */ addiu  $sp, $sp, 0x28
/* 0128 */ jr     $ra
/* 012C */ nop

# export 4
glabel curve_free
/* 0130 */ sw     $a0, 0x0($sp)
/* 0134 */ sw     $a1, 0x4($sp)
/* 0138 */ jr     $ra
/* 013C */ nop

# export 5
glabel curve_getModelFlags
/* 0140 */ sw     $a0, 0x0($sp)
/* 0144 */ or     $v0, $zero, $zero
/* 0148 */ jr     $ra
/* 014C */ nop

# export 6
glabel curve_getStateSize
/* 0150 */ sw     $a0, 0x0($sp)
/* 0154 */ sw     $a1, 0x4($sp)
/* 0158 */ or     $v0, $zero, $zero
/* 015C */ jr     $ra
/* 0160 */ nop

# does nothing
# export 7
glabel curve_emptyExport7
/* 0164 */ sw     $a0, 0x0($sp)
/* 0168 */ jr     $ra
/* 016C */ nop

# returns a value that is -1 from the constructor on and never changes
# export 8
glabel curve_getUnusedNumber
/* 0170 */ lui    $gp, 0x0
/* 0174 */ ori    $gp, $gp, 0x0
/* 0178 */ nop
/* 017C */ lw     $v0, GOT_bss($gp)
/* 0180 */ lw     $v0, %lo(bss_4)($v0)
/* 0184 */ jr     $ra
/* 0188 */ nop
/* 018C */ nop

dll_rodata
ro_0:
    .word 0x3F8CCCCD  # 1.1f
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000

dll_data
data_0:
    .word 0xFFFFFFFF
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000

dll_bss
bss_0: .space 0x4
bss_4: .space 0xC
