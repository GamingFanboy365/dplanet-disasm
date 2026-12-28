# DLL 501 (id 0x8124): SHtricky (objects: SHtricky)
# text 0x200, rodata 0x0, data 0x0, bss 0x0
.include "dll.inc"

dll_header 7, 1, 0
dll_ctor   SHtricky_ctor
dll_dtor   SHtricky_dtor
dll_export SHtricky_setup  # 0
dll_export SHtricky_control  # 1
dll_export SHtricky_update  # 2
dll_export SHtricky_print  # 3
dll_export SHtricky_free  # 4
dll_export SHtricky_getModelFlags  # 5
dll_export SHtricky_getStateSize  # 6
dll_header_end

dll_got
got_import func_800147EC, 0x10
got_import func_80014670, 0x14
got_import func_8002394C, 0x18
got_import gDLL_animseq, 0x1C
dll_gp_relocs
    .word SHtricky_setup
    .word SHtricky_control
dll_data_relocs
dll_got_end

dll_text

glabel SHtricky_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel SHtricky_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel SHtricky_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x28
/* 0028 */ sw     $ra, 0x1C($sp)
/* 002C */ sw     $gp, 0x18($sp)
/* 0030 */ sw     $a0, 0x28($sp)
/* 0034 */ sw     $a1, 0x2C($sp)
/* 0038 */ sw     $a2, 0x30($sp)
/* 003C */ lw     $t6, 0x28($sp)
/* 0040 */ lw     $t9, GOT_func_800147EC($gp)
/* 0044 */ addiu  $a0, $zero, 0xB0
/* 0048 */ lw     $t7, 0xB8($t6)
/* 004C */ jalr   $t9
/* 0050 */ sw     $t7, 0x24($sp)
/* 0054 */ beqz   $v0, .L6C
/* 0058 */ lw     $gp, 0x18($sp)
/* 005C */ lw     $t9, 0x24($sp)
/* 0060 */ addiu  $t8, $zero, 0x3
/* 0064 */ b      .L8C
/* 0068 */ sb     $t8, 0x0($t9)
.L6C:
/* 006C */ lw     $t9, GOT_func_80014670($gp)
/* 0070 */ addiu  $a0, $zero, 0xC3
/* 0074 */ or     $a1, $zero, $zero
/* 0078 */ jalr   $t9
/* 007C */ nop
/* 0080 */ lw     $t0, 0x24($sp)
/* 0084 */ lw     $gp, 0x18($sp)
/* 0088 */ sb     $zero, 0x0($t0)
.L8C:
/* 008C */ lw     $v0, 0x28($sp)
/* 0090 */ lhu    $t1, 0xB0($v0)
/* 0094 */ ori    $t2, $t1, 0x2000
/* 0098 */ sh     $t2, 0xB0($v0)
/* 009C */ lw     $ra, 0x1C($sp)
/* 00A0 */ jr     $ra
/* 00A4 */ addiu  $sp, $sp, 0x28

# export 1
glabel SHtricky_control
/* 00A8 */ lui    $gp, 0x0
/* 00AC */ ori    $gp, $gp, 0x0
/* 00B0 */ nop
/* 00B4 */ addiu  $sp, $sp, -0x28
/* 00B8 */ sw     $ra, 0x1C($sp)
/* 00BC */ sw     $gp, 0x18($sp)
/* 00C0 */ sw     $s0, 0x14($sp)
/* 00C4 */ sw     $a0, 0x28($sp)
/* 00C8 */ lw     $t9, GOT_func_8002394C($gp)
/* 00CC */ lw     $t6, 0x28($sp)
/* 00D0 */ jalr   $t9
/* 00D4 */ lw     $s0, 0xB8($t6)
/* 00D8 */ lbu    $v1, 0x0($s0)
/* 00DC */ lw     $gp, 0x18($sp)
/* 00E0 */ or     $a3, $v0, $zero
/* 00E4 */ beqz   $v1, .L110
/* 00E8 */ addiu  $at, $zero, 0x1
/* 00EC */ beq    $v1, $at, .L164
/* 00F0 */ addiu  $t1, $zero, 0x2
/* 00F4 */ addiu  $at, $zero, 0x2
/* 00F8 */ beq    $v1, $at, .L16C
/* 00FC */ addiu  $at, $zero, 0x3
/* 0100 */ beql   $v1, $at, .L198
/* 0104 */ lw     $ra, 0x1C($sp)
/* 0108 */ b      .L198
/* 010C */ lw     $ra, 0x1C($sp)
.L110:
/* 0110 */ lw     $t9, GOT_func_800147EC($gp)
/* 0114 */ addiu  $a0, $zero, 0xC3
/* 0118 */ sw     $a3, 0x20($sp)
/* 011C */ jalr   $t9
/* 0120 */ nop
/* 0124 */ lw     $gp, 0x18($sp)
/* 0128 */ beqz   $v0, .L194
/* 012C */ lw     $a3, 0x20($sp)
/* 0130 */ lw     $t7, GOT_gDLL_animseq($gp)
/* 0134 */ addiu  $a0, $zero, 0x3
/* 0138 */ or     $a1, $a3, $zero
/* 013C */ lw     $t7, 0x0($t7)
/* 0140 */ addiu  $a2, $zero, -0x1
/* 0144 */ lw     $t8, 0x0($t7)
/* 0148 */ lw     $t9, 0x48($t8)  # gDLL_animseq[17]
/* 014C */ jalr   $t9
/* 0150 */ nop
/* 0154 */ lw     $gp, 0x18($sp)
/* 0158 */ addiu  $t0, $zero, 0x1
/* 015C */ b      .L194
/* 0160 */ sb     $t0, 0x0($s0)
.L164:
/* 0164 */ b      .L194
/* 0168 */ sb     $t1, 0x0($s0)
.L16C:
/* 016C */ lw     $t2, 0x68($a3)
/* 0170 */ or     $a0, $a3, $zero
/* 0174 */ lw     $a1, 0x28($sp)
/* 0178 */ lw     $t3, 0x0($t2)
/* 017C */ lw     $t9, 0x5C($t3)
/* 0180 */ jalr   $t9
/* 0184 */ nop
/* 0188 */ lw     $gp, 0x18($sp)
/* 018C */ addiu  $t4, $zero, 0x3
/* 0190 */ sb     $t4, 0x0($s0)
.L194:
/* 0194 */ lw     $ra, 0x1C($sp)
.L198:
/* 0198 */ lw     $s0, 0x14($sp)
/* 019C */ addiu  $sp, $sp, 0x28
/* 01A0 */ jr     $ra
/* 01A4 */ nop

# export 2
glabel SHtricky_update
/* 01A8 */ sw     $a0, 0x0($sp)
/* 01AC */ jr     $ra
/* 01B0 */ nop

# export 3
glabel SHtricky_print
/* 01B4 */ sw     $a0, 0x0($sp)
/* 01B8 */ sw     $a1, 0x4($sp)
/* 01BC */ sw     $a2, 0x8($sp)
/* 01C0 */ sw     $a3, 0xC($sp)
/* 01C4 */ jr     $ra
/* 01C8 */ nop

# export 4
glabel SHtricky_free
/* 01CC */ sw     $a0, 0x0($sp)
/* 01D0 */ sw     $a1, 0x4($sp)
/* 01D4 */ jr     $ra
/* 01D8 */ nop

# export 5
glabel SHtricky_getModelFlags
/* 01DC */ sw     $a0, 0x0($sp)
/* 01E0 */ or     $v0, $zero, $zero
/* 01E4 */ jr     $ra
/* 01E8 */ nop

# export 6
glabel SHtricky_getStateSize
/* 01EC */ sw     $a0, 0x0($sp)
/* 01F0 */ sw     $a1, 0x4($sp)
/* 01F4 */ addiu  $v0, $zero, 0x1
/* 01F8 */ jr     $ra
/* 01FC */ nop
