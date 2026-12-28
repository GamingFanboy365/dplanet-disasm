# DLL 326 (id 0x8075): hitscenery (placed model with size and turn; a hit starts a 100-frame wait only; no object definition uses this DLL)
# text 0x1E0, rodata 0x0, data 0x0, bss 0x0
.include "dll.inc"

dll_header 7, 1, 0
dll_ctor   hitscenery_ctor
dll_dtor   hitscenery_dtor
dll_export hitscenery_setup  # 0
dll_export hitscenery_control  # 1
dll_export hitscenery_update  # 2
dll_export hitscenery_print  # 3
dll_export hitscenery_free  # 4
dll_export hitscenery_getModelFlags  # 5
dll_export hitscenery_getStateSize  # 6
dll_header_end

dll_got
got_import D_8008C950, 0x10
got_import objDrawModel, 0x14
dll_gp_relocs
    .word hitscenery_setup
    .word hitscenery_control
    .word hitscenery_print
dll_data_relocs
dll_got_end

dll_text

glabel hitscenery_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel hitscenery_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel hitscenery_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ lui    $at, 0x4120
/* 0028 */ mtc1   $at, $f2
/* 002C */ sw     $a2, 0x8($sp)
/* 0030 */ lh     $t6, 0x6($a0)
/* 0034 */ lui    $at, 0x4280
/* 0038 */ mtc1   $at, $f6
/* 003C */ ori    $t7, $t6, 0x2
/* 0040 */ sh     $t7, 0x6($a0)
/* 0044 */ lbu    $t9, 0x19($a1)
/* 0048 */ mtc1   $t9, $f4
/* 004C */ nop
/* 0050 */ cvt.s.w $f0, $f4
/* 0054 */ c.lt.s $f0, $f2
/* 0058 */ nop
/* 005C */ bc1fl  .L6C
/* 0060 */ div.s  $f0, $f0, $f6
/* 0064 */ mov.s  $f0, $f2
/* 0068 */ div.s  $f0, $f0, $f6
.L6C:
/* 006C */ lw     $v0, 0x50($a0)
/* 0070 */ lw     $v1, 0x64($a0)
/* 0074 */ lwc1   $f8, 0x4($v0)
/* 0078 */ mul.s  $f10, $f8, $f0
/* 007C */ beqz   $v1, .L94
/* 0080 */ swc1   $f10, 0x8($a0)
/* 0084 */ lwc1   $f16, 0x0($v0)
/* 0088 */ mul.s  $f18, $f16, $f0
/* 008C */ swc1   $f18, 0x0($v1)
/* 0090 */ lw     $v0, 0x50($a0)
.L94:
/* 0094 */ lbu    $t0, 0x18($a1)
/* 0098 */ sb     $t0, 0xAD($a0)
/* 009C */ lbu    $t2, 0x1A($a1)
/* 00A0 */ lb     $t4, 0xAD($a0)
/* 00A4 */ sll    $t3, $t2, 10
/* 00A8 */ sh     $t3, 0x0($a0)
/* 00AC */ lb     $t5, 0x5D($v0)
/* 00B0 */ slt    $at, $t4, $t5
/* 00B4 */ bnel   $at, $zero, .LC4
/* 00B8 */ sw     $zero, 0xDC($a0)
/* 00BC */ sb     $zero, 0xAD($a0)
/* 00C0 */ sw     $zero, 0xDC($a0)
.LC4:
/* 00C4 */ sw     $zero, 0xE0($a0)
/* 00C8 */ jr     $ra
/* 00CC */ nop

# export 1
glabel hitscenery_control
/* 00D0 */ lui    $gp, 0x0
/* 00D4 */ ori    $gp, $gp, 0x0
/* 00D8 */ nop
/* 00DC */ lw     $v0, 0x54($a0)
/* 00E0 */ beqz   $v0, .L138
/* 00E4 */ nop
/* 00E8 */ lh     $t6, 0xE0($a0)
/* 00EC */ blezl  $t6, .L114
/* 00F0 */ lh     $t0, 0x58($v0)
/* 00F4 */ lw     $t8, GOT_D_8008C950($gp)
/* 00F8 */ addiu  $v1, $a0, 0xDC
/* 00FC */ lh     $t7, 0x4($v1)
/* 0100 */ lbu    $t8, 0x0($t8)
/* 0104 */ subu   $t9, $t7, $t8
/* 0108 */ sh     $t9, 0x4($v1)
/* 010C */ lw     $v0, 0x54($a0)
/* 0110 */ lh     $t0, 0x58($v0)
.L114:
/* 0114 */ addiu  $v1, $a0, 0xDC
/* 0118 */ andi   $t1, $t0, 0x8
/* 011C */ beqz   $t1, .L138
/* 0120 */ nop
/* 0124 */ lh     $t2, 0x4($v1)
/* 0128 */ addiu  $t3, $zero, 0x64
/* 012C */ bgtz   $t2, .L138
/* 0130 */ nop
/* 0134 */ sh     $t3, 0x4($v1)
.L138:
/* 0138 */ jr     $ra
/* 013C */ nop

# export 2
glabel hitscenery_update
/* 0140 */ sw     $a0, 0x0($sp)
/* 0144 */ jr     $ra
/* 0148 */ nop

# export 3
glabel hitscenery_print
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
glabel hitscenery_free
/* 01A0 */ sw     $a0, 0x0($sp)
/* 01A4 */ sw     $a1, 0x4($sp)
/* 01A8 */ jr     $ra
/* 01AC */ nop

# export 5
glabel hitscenery_getModelFlags
/* 01B0 */ sw     $a0, 0x0($sp)
/* 01B4 */ addiu  $v0, $zero, 0x13
/* 01B8 */ jr     $ra
/* 01BC */ nop

# export 6
glabel hitscenery_getStateSize
/* 01C0 */ sw     $a0, 0x0($sp)
/* 01C4 */ sw     $a1, 0x4($sp)
/* 01C8 */ or     $v0, $zero, $zero
/* 01CC */ jr     $ra
/* 01D0 */ nop
/* 01D4 */ nop
/* 01D8 */ nop
/* 01DC */ nop
