# DLL 415 (id 0x80CE): IMSpaceRing (objects: IMSpaceRing)
# text 0x200, rodata 0x0, data 0x0, bss 0x0
.include "dll.inc"

dll_header 7, 1, 0
dll_ctor   IMSpaceRing_ctor
dll_dtor   IMSpaceRing_dtor
dll_export IMSpaceRing_setup  # 0
dll_export IMSpaceRing_control  # 1
dll_export IMSpaceRing_update  # 2
dll_export IMSpaceRing_print  # 3
dll_export IMSpaceRing_free  # 4
dll_export IMSpaceRing_getModelFlags  # 5
dll_export IMSpaceRing_getStateSize  # 6
dll_header_end

dll_got
got_import func_800155C4, 0x10
got_import D_8008C950, 0x14
got_import func_800239C0, 0x18
got_import func_80035000, 0x1C
dll_gp_relocs
    .word IMSpaceRing_setup
    .word IMSpaceRing_control
    .word IMSpaceRing_print
dll_data_relocs
dll_got_end

dll_text

glabel IMSpaceRing_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel IMSpaceRing_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel IMSpaceRing_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x20
/* 0028 */ sw     $a2, 0x28($sp)
/* 002C */ or     $a2, $a1, $zero
/* 0030 */ sw     $ra, 0x1C($sp)
/* 0034 */ sw     $gp, 0x18($sp)
/* 0038 */ sw     $a0, 0x20($sp)
/* 003C */ sw     $a1, 0x24($sp)
/* 0040 */ lb     $t6, 0x18($a2)
/* 0044 */ lw     $t8, 0x20($sp)
/* 0048 */ or     $a0, $zero, $zero
/* 004C */ sll    $t7, $t6, 8
/* 0050 */ sh     $t7, 0x0($t8)
/* 0054 */ lw     $t9, GOT_func_800155C4($gp)
/* 0058 */ addiu  $a1, $zero, 0x1
/* 005C */ jalr   $t9
/* 0060 */ nop
/* 0064 */ lw     $t9, 0x20($sp)
/* 0068 */ lw     $gp, 0x18($sp)
/* 006C */ sw     $v0, 0xDC($t9)
/* 0070 */ lw     $ra, 0x1C($sp)
/* 0074 */ jr     $ra
/* 0078 */ addiu  $sp, $sp, 0x20

# export 1
glabel IMSpaceRing_control
/* 007C */ lui    $gp, 0x0
/* 0080 */ ori    $gp, $gp, 0x0
/* 0084 */ nop
/* 0088 */ addiu  $sp, $sp, -0x20
/* 008C */ sw     $ra, 0x1C($sp)
/* 0090 */ sw     $gp, 0x18($sp)
/* 0094 */ lw     $t6, 0xDC($a0)
/* 0098 */ lw     $v1, 0x4C($a0)
/* 009C */ beqz   $t6, .LC8
/* 00A0 */ nop
/* 00A4 */ lw     $a1, GOT_D_8008C950($gp)
/* 00A8 */ lh     $t7, 0x1A($v1)
/* 00AC */ lh     $t0, 0x0($a0)
/* 00B0 */ lbu    $t8, 0x0($a1)
/* 00B4 */ multu  $t7, $t8
/* 00B8 */ mflo   $t9
/* 00BC */ addu   $t1, $t0, $t9
/* 00C0 */ b      .LE8
/* 00C4 */ sh     $t1, 0x0($a0)
.LC8:
/* 00C8 */ lw     $a1, GOT_D_8008C950($gp)
/* 00CC */ lh     $t2, 0x1A($v1)
/* 00D0 */ lh     $t5, 0x2($a0)
/* 00D4 */ lbu    $t3, 0x0($a1)
/* 00D8 */ multu  $t2, $t3
/* 00DC */ mflo   $t4
/* 00E0 */ addu   $t6, $t5, $t4
/* 00E4 */ sh     $t6, 0x2($a0)
.LE8:
/* 00E8 */ lh     $t7, 0x1C($v1)
/* 00EC */ lbu    $t8, 0x0($a1)
/* 00F0 */ lh     $t9, 0x4($a0)
/* 00F4 */ lw     $v0, 0xC4($a0)
/* 00F8 */ multu  $t7, $t8
/* 00FC */ mflo   $t0
/* 0100 */ addu   $t1, $t9, $t0
/* 0104 */ beqz   $v0, .L154
/* 0108 */ sh     $t1, 0x4($a0)
/* 010C */ lbu    $t2, 0x36($v0)
/* 0110 */ lwc1   $f6, 0xC($a0)
/* 0114 */ lwc1   $f10, 0x10($a0)
/* 0118 */ sb     $t2, 0x36($a0)
/* 011C */ lwc1   $f4, 0xC($v0)
/* 0120 */ lwc1   $f8, 0x10($v0)
/* 0124 */ lwc1   $f16, 0x14($v0)
/* 0128 */ lwc1   $f18, 0x14($a0)
/* 012C */ sub.s  $f0, $f4, $f6
/* 0130 */ lw     $t9, GOT_func_800239C0($gp)
/* 0134 */ sub.s  $f2, $f8, $f10
/* 0138 */ mfc1   $a1, $f0
/* 013C */ sub.s  $f12, $f16, $f18
/* 0140 */ mfc1   $a2, $f2
/* 0144 */ mfc1   $a3, $f12
/* 0148 */ jalr   $t9
/* 014C */ nop
/* 0150 */ lw     $gp, 0x18($sp)
.L154:
/* 0154 */ lw     $ra, 0x1C($sp)
/* 0158 */ addiu  $sp, $sp, 0x20
/* 015C */ jr     $ra
/* 0160 */ nop

# export 2
glabel IMSpaceRing_update
/* 0164 */ sw     $a0, 0x0($sp)
/* 0168 */ jr     $ra
/* 016C */ nop

# export 3
glabel IMSpaceRing_print
/* 0170 */ lui    $gp, 0x0
/* 0174 */ ori    $gp, $gp, 0x0
/* 0178 */ nop
/* 017C */ addiu  $sp, $sp, -0x28
/* 0180 */ sw     $ra, 0x24($sp)
/* 0184 */ sw     $gp, 0x20($sp)
/* 0188 */ lb     $t6, 0x3F($sp)
/* 018C */ lw     $t7, 0x38($sp)
/* 0190 */ lui    $at, 0x3F80
/* 0194 */ beql   $t6, $zero, .L1B8
/* 0198 */ lw     $ra, 0x24($sp)
/* 019C */ lw     $t9, GOT_func_80035000($gp)
/* 01A0 */ mtc1   $at, $f18
/* 01A4 */ sw     $t7, 0x10($sp)
/* 01A8 */ jalr   $t9
/* 01AC */ swc1   $f18, 0x14($sp)
/* 01B0 */ lw     $gp, 0x20($sp)
/* 01B4 */ lw     $ra, 0x24($sp)
.L1B8:
/* 01B8 */ addiu  $sp, $sp, 0x28
/* 01BC */ jr     $ra
/* 01C0 */ nop

# export 4
glabel IMSpaceRing_free
/* 01C4 */ sw     $a0, 0x0($sp)
/* 01C8 */ sw     $a1, 0x4($sp)
/* 01CC */ jr     $ra
/* 01D0 */ nop

# export 5
glabel IMSpaceRing_getModelFlags
/* 01D4 */ sw     $a0, 0x0($sp)
/* 01D8 */ or     $v0, $zero, $zero
/* 01DC */ jr     $ra
/* 01E0 */ nop

# export 6
glabel IMSpaceRing_getStateSize
/* 01E4 */ sw     $a0, 0x0($sp)
/* 01E8 */ sw     $a1, 0x4($sp)
/* 01EC */ or     $v0, $zero, $zero
/* 01F0 */ jr     $ra
/* 01F4 */ nop
/* 01F8 */ nop
/* 01FC */ nop
