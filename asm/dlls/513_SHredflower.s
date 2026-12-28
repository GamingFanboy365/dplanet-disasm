# DLL 513 (id 0x8130): SHredflower (objects: SHredflower, SHblueflower)
# text 0x1C0, rodata 0x10, data 0x0, bss 0x0
.include "dll.inc"

dll_header 7, 1, 0
dll_ctor   SHredflower_ctor
dll_dtor   SHredflower_dtor
dll_export SHredflower_setup  # 0
dll_export SHredflower_control  # 1
dll_export SHredflower_update  # 2
dll_export SHredflower_print  # 3
dll_export SHredflower_free  # 4
dll_export SHredflower_getModelFlags  # 5
dll_export SHredflower_getStateSize  # 6
dll_header_end

dll_got
got_import func_80023914, 0x10
got_import func_8001621C, 0x14
got_import gDLL_partfx, 0x18
got_import func_80035000, 0x1C
dll_gp_relocs
    .word SHredflower_setup
    .word SHredflower_print
dll_data_relocs
dll_got_end

dll_text

glabel SHredflower_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel SHredflower_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel SHredflower_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ sw     $a2, 0x8($sp)
/* 0028 */ lbu    $t6, 0x1A($a1)
/* 002C */ lw     $at, GOT_ro($gp)
/* 0030 */ lw     $t2, 0x50($a0)
/* 0034 */ sll    $t7, $t6, 8
/* 0038 */ sh     $t7, 0x0($a0)
/* 003C */ lbu    $t8, 0x19($a1)
/* 0040 */ sll    $t9, $t8, 8
/* 0044 */ sh     $t9, 0x2($a0)
/* 0048 */ lbu    $t0, 0x18($a1)
/* 004C */ sll    $t1, $t0, 8
/* 0050 */ sh     $t1, 0x4($a0)
/* 0054 */ lwc1   $f4, 0x1C($a1)
/* 0058 */ lwc1   $f6, %lo(ro_0)($at)
/* 005C */ lwc1   $f10, 0x4($t2)
/* 0060 */ mul.s  $f8, $f4, $f6
/* 0064 */ add.s  $f16, $f10, $f8
/* 0068 */ swc1   $f16, 0x8($a0)
/* 006C */ jr     $ra
/* 0070 */ nop

# export 1
glabel SHredflower_control
/* 0074 */ sw     $a0, 0x0($sp)
/* 0078 */ jr     $ra
/* 007C */ nop

# export 2
glabel SHredflower_update
/* 0080 */ sw     $a0, 0x0($sp)
/* 0084 */ jr     $ra
/* 0088 */ nop

# export 3
glabel SHredflower_print
/* 008C */ lui    $gp, 0x0
/* 0090 */ ori    $gp, $gp, 0x0
/* 0094 */ nop
/* 0098 */ addiu  $sp, $sp, -0x48
/* 009C */ sw     $ra, 0x24($sp)
/* 00A0 */ sw     $gp, 0x20($sp)
/* 00A4 */ sw     $a0, 0x48($sp)
/* 00A8 */ sw     $a1, 0x4C($sp)
/* 00AC */ sw     $a2, 0x50($sp)
/* 00B0 */ sw     $a3, 0x54($sp)
/* 00B4 */ lb     $t6, 0x5F($sp)
/* 00B8 */ beql   $t6, $zero, .L180
/* 00BC */ lw     $ra, 0x24($sp)
/* 00C0 */ lw     $t9, GOT_func_80023914($gp)
/* 00C4 */ jalr   $t9
/* 00C8 */ nop
/* 00CC */ lw     $gp, 0x20($sp)
/* 00D0 */ lw     $a0, 0x48($sp)
/* 00D4 */ addiu  $a1, $v0, 0x18
/* 00D8 */ lw     $t9, GOT_func_8001621C($gp)
/* 00DC */ addiu  $a0, $a0, 0x18
/* 00E0 */ jalr   $t9
/* 00E4 */ nop
/* 00E8 */ lui    $at, 0x42C8
/* 00EC */ mtc1   $at, $f4
/* 00F0 */ lw     $gp, 0x20($sp)
/* 00F4 */ lw     $a0, 0x48($sp)
/* 00F8 */ c.le.s $f0, $f4
/* 00FC */ lui    $at, 0x4120
/* 0100 */ bc1f   .L14C
/* 0104 */ nop
/* 0108 */ lwc1   $f6, 0x8($a0)
/* 010C */ mtc1   $at, $f8
/* 0110 */ lw     $t8, GOT_gDLL_partfx($gp)
/* 0114 */ addiu  $t7, $zero, -0x1
/* 0118 */ mul.s  $f10, $f6, $f8
/* 011C */ lw     $t8, 0x0($t8)
/* 0120 */ sw     $t7, 0x10($sp)
/* 0124 */ sw     $zero, 0x14($sp)
/* 0128 */ addiu  $a1, $zero, 0x3EA
/* 012C */ addiu  $a2, $sp, 0x30
/* 0130 */ addiu  $a3, $zero, 0x2
/* 0134 */ swc1   $f10, 0x38($sp)
/* 0138 */ lw     $t9, 0x0($t8)
/* 013C */ lw     $t9, 0x8($t9)  # gDLL_partfx[1]
/* 0140 */ jalr   $t9
/* 0144 */ nop
/* 0148 */ lw     $gp, 0x20($sp)
.L14C:
/* 014C */ lw     $t9, GOT_func_80035000($gp)
/* 0150 */ lui    $at, 0x3F80
/* 0154 */ mtc1   $at, $f16
/* 0158 */ lw     $t0, 0x58($sp)
/* 015C */ lw     $a0, 0x48($sp)
/* 0160 */ lw     $a1, 0x4C($sp)
/* 0164 */ lw     $a2, 0x50($sp)
/* 0168 */ lw     $a3, 0x54($sp)
/* 016C */ sw     $t0, 0x10($sp)
/* 0170 */ jalr   $t9
/* 0174 */ swc1   $f16, 0x14($sp)
/* 0178 */ lw     $gp, 0x20($sp)
/* 017C */ lw     $ra, 0x24($sp)
.L180:
/* 0180 */ addiu  $sp, $sp, 0x48
/* 0184 */ jr     $ra
/* 0188 */ nop

# export 4
glabel SHredflower_free
/* 018C */ sw     $a0, 0x0($sp)
/* 0190 */ sw     $a1, 0x4($sp)
/* 0194 */ jr     $ra
/* 0198 */ nop

# export 5
glabel SHredflower_getModelFlags
/* 019C */ sw     $a0, 0x0($sp)
/* 01A0 */ or     $v0, $zero, $zero
/* 01A4 */ jr     $ra
/* 01A8 */ nop

# export 6
glabel SHredflower_getStateSize
/* 01AC */ sw     $a0, 0x0($sp)
/* 01B0 */ sw     $a1, 0x4($sp)
/* 01B4 */ or     $v0, $zero, $zero
/* 01B8 */ jr     $ra
/* 01BC */ nop

dll_rodata
ro_0:
    .word 0x3E19999A  # 0.15f
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
