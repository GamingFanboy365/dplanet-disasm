# DLL 506 (id 0x8129): SHplantspore (objects: SHplantspore)
# text 0x1E0, rodata 0x0, data 0x0, bss 0x0
.include "dll.inc"

dll_header 7, 1, 0
dll_ctor   SHplantspore_ctor
dll_dtor   SHplantspore_dtor
dll_export SHplantspore_setup  # 0
dll_export SHplantspore_control  # 1
dll_export SHplantspore_update  # 2
dll_export SHplantspore_print  # 3
dll_export SHplantspore_free  # 4
dll_export SHplantspore_getModelFlags  # 5
dll_export SHplantspore_getStateSize  # 6
dll_header_end

dll_got
got_import func_800147EC, 0x10
got_import D_8008C994, 0x14
got_import func_800149AC, 0x18
got_import func_80014670, 0x1C
got_import func_80036438, 0x20
dll_gp_relocs
    .word SHplantspore_control
dll_data_relocs
dll_got_end

dll_text

glabel SHplantspore_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel SHplantspore_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel SHplantspore_setup
/* 0018 */ sw     $a1, 0x4($sp)
/* 001C */ sw     $a2, 0x8($sp)
/* 0020 */ lhu    $t6, 0xB0($a0)
/* 0024 */ ori    $t7, $t6, 0x2000
/* 0028 */ sh     $t7, 0xB0($a0)
/* 002C */ jr     $ra
/* 0030 */ nop

# export 1
glabel SHplantspore_control
/* 0034 */ lui    $gp, 0x0
/* 0038 */ ori    $gp, $gp, 0x0
/* 003C */ nop
/* 0040 */ addiu  $sp, $sp, -0x28
/* 0044 */ sw     $s0, 0x14($sp)
/* 0048 */ or     $s0, $a0, $zero
/* 004C */ sw     $ra, 0x1C($sp)
/* 0050 */ sw     $gp, 0x18($sp)
/* 0054 */ lw     $t6, 0x4C($s0)
/* 0058 */ addiu  $at, $zero, -0x1
/* 005C */ sw     $t6, 0x24($sp)
/* 0060 */ lh     $a1, 0x20($t6)
/* 0064 */ beq    $a1, $at, .L94
/* 0068 */ nop
/* 006C */ lw     $t9, GOT_func_800147EC($gp)
/* 0070 */ or     $a0, $a1, $zero
/* 0074 */ jalr   $t9
/* 0078 */ nop
/* 007C */ bnez   $v0, .L94
/* 0080 */ lw     $gp, 0x18($sp)
/* 0084 */ lbu    $t8, 0xAF($s0)
/* 0088 */ ori    $t9, $t8, 0x8
/* 008C */ b      .L170
/* 0090 */ sb     $t9, 0xAF($s0)
.L94:
/* 0094 */ lw     $t9, GOT_func_800147EC($gp)
/* 0098 */ addiu  $a0, $zero, 0x66C
/* 009C */ jalr   $t9
/* 00A0 */ nop
/* 00A4 */ bnez   $v0, .LBC
/* 00A8 */ lw     $gp, 0x18($sp)
/* 00AC */ lbu    $t0, 0xAF($s0)
/* 00B0 */ ori    $t1, $t0, 0x10
/* 00B4 */ b      .LC8
/* 00B8 */ sb     $t1, 0xAF($s0)
.LBC:
/* 00BC */ lbu    $t2, 0xAF($s0)
/* 00C0 */ andi   $t3, $t2, 0xFFEF
/* 00C4 */ sb     $t3, 0xAF($s0)
.LC8:
/* 00C8 */ lbu    $t4, 0xAF($s0)
/* 00CC */ andi   $t5, $t4, 0x1
/* 00D0 */ beqz   $t5, .L138
/* 00D4 */ nop
/* 00D8 */ lw     $t6, GOT_D_8008C994($gp)
/* 00DC */ addiu  $a0, $zero, 0x66C
/* 00E0 */ lw     $t6, 0x0($t6)
/* 00E4 */ lw     $t7, 0x0($t6)
/* 00E8 */ lw     $t9, 0x20($t7)  # D_8008C994[7]
/* 00EC */ jalr   $t9
/* 00F0 */ nop
/* 00F4 */ beqz   $v0, .L138
/* 00F8 */ lw     $gp, 0x18($sp)
/* 00FC */ lw     $t9, GOT_func_800149AC($gp)
/* 0100 */ addiu  $a0, $zero, 0x66C
/* 0104 */ jalr   $t9
/* 0108 */ nop
/* 010C */ lw     $gp, 0x18($sp)
/* 0110 */ lw     $t8, 0x24($sp)
/* 0114 */ addiu  $a1, $zero, 0x1
/* 0118 */ lw     $t9, GOT_func_80014670($gp)
/* 011C */ lh     $a0, 0x1E($t8)
/* 0120 */ jalr   $t9
/* 0124 */ nop
/* 0128 */ lbu    $t0, 0xAF($s0)
/* 012C */ lw     $gp, 0x18($sp)
/* 0130 */ ori    $t1, $t0, 0x8
/* 0134 */ sb     $t1, 0xAF($s0)
.L138:
/* 0138 */ lw     $t9, GOT_func_800147EC($gp)
/* 013C */ lw     $t2, 0x24($sp)
/* 0140 */ jalr   $t9
/* 0144 */ lh     $a0, 0x1E($t2)
/* 0148 */ bnez   $v0, .L15C
/* 014C */ lw     $gp, 0x18($sp)
/* 0150 */ lbu    $t3, 0xAF($s0)
/* 0154 */ andi   $t4, $t3, 0xFFF7
/* 0158 */ sb     $t4, 0xAF($s0)
.L15C:
/* 015C */ lw     $t9, GOT_func_80036438($gp)
/* 0160 */ or     $a0, $s0, $zero
/* 0164 */ jalr   $t9
/* 0168 */ nop
/* 016C */ lw     $gp, 0x18($sp)
.L170:
/* 0170 */ lw     $ra, 0x1C($sp)
/* 0174 */ lw     $s0, 0x14($sp)
/* 0178 */ addiu  $sp, $sp, 0x28
/* 017C */ jr     $ra
/* 0180 */ nop

# export 2
glabel SHplantspore_update
/* 0184 */ sw     $a0, 0x0($sp)
/* 0188 */ jr     $ra
/* 018C */ nop

# export 3
glabel SHplantspore_print
/* 0190 */ sw     $a0, 0x0($sp)
/* 0194 */ sw     $a1, 0x4($sp)
/* 0198 */ sw     $a2, 0x8($sp)
/* 019C */ sw     $a3, 0xC($sp)
/* 01A0 */ jr     $ra
/* 01A4 */ nop

# export 4
glabel SHplantspore_free
/* 01A8 */ sw     $a0, 0x0($sp)
/* 01AC */ sw     $a1, 0x4($sp)
/* 01B0 */ jr     $ra
/* 01B4 */ nop

# export 5
glabel SHplantspore_getModelFlags
/* 01B8 */ sw     $a0, 0x0($sp)
/* 01BC */ or     $v0, $zero, $zero
/* 01C0 */ jr     $ra
/* 01C4 */ nop

# export 6
glabel SHplantspore_getStateSize
/* 01C8 */ sw     $a0, 0x0($sp)
/* 01CC */ sw     $a1, 0x4($sp)
/* 01D0 */ or     $v0, $zero, $zero
/* 01D4 */ jr     $ra
/* 01D8 */ nop
/* 01DC */ nop
