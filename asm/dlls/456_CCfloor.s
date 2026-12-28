# DLL 456 (id 0x80F7): CCfloor (objects: CCfloor)
# text 0x1F0, rodata 0x0, data 0x0, bss 0x0
.include "dll.inc"

dll_header 7, 1, 0
dll_ctor   CCfloor_ctor
dll_dtor   CCfloor_dtor
dll_export CCfloor_setup  # 0
dll_export CCfloor_control  # 1
dll_export CCfloor_update  # 2
dll_export CCfloor_print  # 3
dll_export CCfloor_free  # 4
dll_export CCfloor_getModelFlags  # 5
dll_export CCfloor_getStateSize  # 6
dll_header_end

dll_got
got_import D_8008C978, 0x10
got_import func_80016110, 0x14
got_import func_80016144, 0x18
dll_gp_relocs
    .word CCfloor_setup
    .word CCfloor_print
dll_data_relocs
dll_got_end

dll_text

glabel CCfloor_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel CCfloor_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel CCfloor_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ sw     $a2, 0x8($sp)
/* 0028 */ lw     $t6, 0x50($a0)
/* 002C */ lwc1   $f4, 0x1C($a1)
/* 0030 */ lui    $at, 0x42C8
/* 0034 */ lwc1   $f6, 0x4($t6)
/* 0038 */ mtc1   $at, $f10
/* 003C */ lhu    $t7, 0xB0($a0)
/* 0040 */ mul.s  $f8, $f4, $f6
/* 0044 */ addiu  $t9, $zero, 0xC0
/* 0048 */ ori    $t8, $t7, 0xA000
/* 004C */ sh     $t8, 0xB0($a0)
/* 0050 */ sb     $t9, 0x36($a0)
/* 0054 */ mul.s  $f16, $f8, $f10
/* 0058 */ swc1   $f16, 0x8($a0)
/* 005C */ jr     $ra
/* 0060 */ nop

# export 1
glabel CCfloor_control
/* 0064 */ sw     $a0, 0x0($sp)
/* 0068 */ jr     $ra
/* 006C */ nop

# export 2
glabel CCfloor_update
/* 0070 */ sw     $a0, 0x0($sp)
/* 0074 */ jr     $ra
/* 0078 */ nop

# export 3
glabel CCfloor_print
/* 007C */ lui    $gp, 0x0
/* 0080 */ ori    $gp, $gp, 0x0
/* 0084 */ nop
/* 0088 */ addiu  $sp, $sp, -0x28
/* 008C */ sw     $s0, 0x14($sp)
/* 0090 */ or     $s0, $a0, $zero
/* 0094 */ sw     $ra, 0x1C($sp)
/* 0098 */ sw     $gp, 0x18($sp)
/* 009C */ sw     $a1, 0x2C($sp)
/* 00A0 */ sw     $a2, 0x30($sp)
/* 00A4 */ sw     $a3, 0x34($sp)
/* 00A8 */ lw     $t6, GOT_D_8008C978($gp)
/* 00AC */ lw     $t6, 0x0($t6)
/* 00B0 */ lw     $t7, 0x0($t6)
/* 00B4 */ lw     $t9, 0xC($t7)  # D_8008C978[2]
/* 00B8 */ jalr   $t9
/* 00BC */ nop
/* 00C0 */ lh     $t8, 0x0($v0)
/* 00C4 */ lw     $gp, 0x18($sp)
/* 00C8 */ ori    $at, $zero, 0x8000
/* 00CC */ negu   $t0, $t8
/* 00D0 */ addu   $t1, $t0, $at
/* 00D4 */ sh     $t1, 0x0($s0)
/* 00D8 */ lw     $t9, GOT_func_80016110($gp)
/* 00DC */ lw     $a1, 0x4C($s0)
/* 00E0 */ lh     $a0, 0x0($v0)
/* 00E4 */ sw     $v0, 0x24($sp)
/* 00E8 */ jalr   $t9
/* 00EC */ sw     $a1, 0x20($sp)
/* 00F0 */ lw     $a1, 0x20($sp)
/* 00F4 */ lw     $v1, 0x24($sp)
/* 00F8 */ lw     $gp, 0x18($sp)
/* 00FC */ lbu    $t2, 0x1A($a1)
/* 0100 */ lwc1   $f4, 0xC($v1)
/* 0104 */ lui    $at, 0x4F80
/* 0108 */ sll    $t3, $t2, 4
/* 010C */ mtc1   $t3, $f6
/* 0110 */ nop
/* 0114 */ cvt.s.w $f8, $f6
/* 0118 */ mul.s  $f10, $f0, $f8
/* 011C */ sub.s  $f16, $f4, $f10
/* 0120 */ swc1   $f16, 0xC($s0)
/* 0124 */ lbu    $t4, 0x1B($a1)
/* 0128 */ lwc1   $f18, 0xC($a1)
/* 012C */ mtc1   $t4, $f6
/* 0130 */ bgez   $t4, .L144
/* 0134 */ cvt.s.w $f8, $f6
/* 0138 */ mtc1   $at, $f4
/* 013C */ nop
/* 0140 */ add.s  $f8, $f8, $f4
.L144:
/* 0144 */ sub.s  $f10, $f18, $f8
/* 0148 */ swc1   $f10, 0x10($s0)
/* 014C */ lw     $t9, GOT_func_80016144($gp)
/* 0150 */ lh     $a0, 0x0($v1)
/* 0154 */ jalr   $t9
/* 0158 */ nop
/* 015C */ lw     $a1, 0x20($sp)
/* 0160 */ lw     $v1, 0x24($sp)
/* 0164 */ lw     $gp, 0x18($sp)
/* 0168 */ lbu    $t5, 0x1A($a1)
/* 016C */ lwc1   $f18, 0x14($v1)
/* 0170 */ sll    $t6, $t5, 4
/* 0174 */ mtc1   $t6, $f16
/* 0178 */ nop
/* 017C */ cvt.s.w $f6, $f16
/* 0180 */ mul.s  $f4, $f0, $f6
/* 0184 */ add.s  $f8, $f4, $f18
/* 0188 */ swc1   $f8, 0x14($s0)
/* 018C */ lwc1   $f10, 0xC($v1)
/* 0190 */ swc1   $f10, 0xC($s0)
/* 0194 */ lwc1   $f16, 0x10($v1)
/* 0198 */ swc1   $f16, 0x10($s0)
/* 019C */ lwc1   $f6, 0x14($v1)
/* 01A0 */ swc1   $f6, 0x14($s0)
/* 01A4 */ lw     $ra, 0x1C($sp)
/* 01A8 */ lw     $s0, 0x14($sp)
/* 01AC */ jr     $ra
/* 01B0 */ addiu  $sp, $sp, 0x28

# export 4
glabel CCfloor_free
/* 01B4 */ sw     $a0, 0x0($sp)
/* 01B8 */ sw     $a1, 0x4($sp)
/* 01BC */ jr     $ra
/* 01C0 */ nop

# export 5
glabel CCfloor_getModelFlags
/* 01C4 */ sw     $a0, 0x0($sp)
/* 01C8 */ or     $v0, $zero, $zero
/* 01CC */ jr     $ra
/* 01D0 */ nop

# export 6
glabel CCfloor_getStateSize
/* 01D4 */ sw     $a0, 0x0($sp)
/* 01D8 */ sw     $a1, 0x4($sp)
/* 01DC */ or     $v0, $zero, $zero
/* 01E0 */ jr     $ra
/* 01E4 */ nop
/* 01E8 */ nop
/* 01EC */ nop
