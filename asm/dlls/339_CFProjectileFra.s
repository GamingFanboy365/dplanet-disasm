# DLL 339 (id 0x8082): CFProjectileFra (objects: CFProjectileFra, CF_GangPlank, CF_DFBackGround, CF_MMPBackGroun, CFColumn, CFledge, WCSunDoor, WCMoonDoor ... (32))
# text 0x180, rodata 0x0, data 0x0, bss 0x0
.include "dll.inc"

dll_header 7, 1, 0
dll_ctor   CFProjectileFra_ctor
dll_dtor   CFProjectileFra_dtor
dll_export CFProjectileFra_setup  # 0
dll_export CFProjectileFra_control  # 1
dll_export CFProjectileFra_update  # 2
dll_export CFProjectileFra_print  # 3
dll_export CFProjectileFra_free  # 4
dll_export CFProjectileFra_getModelFlags  # 5
dll_export CFProjectileFra_getStateSize  # 6
dll_header_end

dll_got
got_import func_80035000, 0x10
dll_gp_relocs
    .word CFProjectileFra_setup
    .word CFProjectileFra_print
dll_data_relocs
dll_got_end

dll_text

glabel CFProjectileFra_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel CFProjectileFra_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel CFProjectileFra_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ sw     $a2, 0x8($sp)
/* 0028 */ lbu    $t6, 0x18($a1)
/* 002C */ sll    $t7, $t6, 8
/* 0030 */ sh     $t7, 0x4($a0)
/* 0034 */ lbu    $t8, 0x19($a1)
/* 0038 */ sll    $t9, $t8, 8
/* 003C */ sh     $t9, 0x2($a0)
/* 0040 */ lbu    $t0, 0x1A($a1)
/* 0044 */ sll    $t1, $t0, 8
/* 0048 */ sh     $t1, 0x0($a0)
/* 004C */ lbu    $v0, 0x1B($a1)
/* 0050 */ beql   $v0, $zero, .LC4
/* 0054 */ lhu    $t3, 0xB0($a0)
/* 0058 */ mtc1   $v0, $f4
/* 005C */ lui    $at, 0x4F80
/* 0060 */ bgez   $v0, .L74
/* 0064 */ cvt.s.w $f6, $f4
/* 0068 */ mtc1   $at, $f8
/* 006C */ nop
/* 0070 */ add.s  $f6, $f6, $f8
.L74:
/* 0074 */ lui    $at, 0x437F
/* 0078 */ mtc1   $at, $f10
/* 007C */ mtc1   $zero, $f18
/* 0080 */ lui    $at, 0x3F80
/* 0084 */ div.s  $f16, $f6, $f10
/* 0088 */ swc1   $f16, 0x8($a0)
/* 008C */ lwc1   $f0, 0x8($a0)
/* 0090 */ c.eq.s $f18, $f0
/* 0094 */ nop
/* 0098 */ bc1fl  .LB4
/* 009C */ lw     $t2, 0x50($a0)
/* 00A0 */ mtc1   $at, $f4
/* 00A4 */ nop
/* 00A8 */ swc1   $f4, 0x8($a0)
/* 00AC */ lwc1   $f0, 0x8($a0)
/* 00B0 */ lw     $t2, 0x50($a0)
.LB4:
/* 00B4 */ lwc1   $f8, 0x4($t2)
/* 00B8 */ mul.s  $f6, $f0, $f8
/* 00BC */ swc1   $f6, 0x8($a0)
/* 00C0 */ lhu    $t3, 0xB0($a0)
.LC4:
/* 00C4 */ ori    $t4, $t3, 0xA000
/* 00C8 */ sh     $t4, 0xB0($a0)
/* 00CC */ jr     $ra
/* 00D0 */ nop

# export 1
glabel CFProjectileFra_control
/* 00D4 */ sw     $a0, 0x0($sp)
/* 00D8 */ jr     $ra
/* 00DC */ nop

# export 2
glabel CFProjectileFra_update
/* 00E0 */ sw     $a0, 0x0($sp)
/* 00E4 */ jr     $ra
/* 00E8 */ nop

# export 3
glabel CFProjectileFra_print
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
glabel CFProjectileFra_free
/* 0140 */ sw     $a0, 0x0($sp)
/* 0144 */ sw     $a1, 0x4($sp)
/* 0148 */ jr     $ra
/* 014C */ nop

# export 5
glabel CFProjectileFra_getModelFlags
/* 0150 */ sw     $a0, 0x0($sp)
/* 0154 */ or     $v0, $zero, $zero
/* 0158 */ jr     $ra
/* 015C */ nop

# export 6
glabel CFProjectileFra_getStateSize
/* 0160 */ sw     $a0, 0x0($sp)
/* 0164 */ sw     $a1, 0x4($sp)
/* 0168 */ or     $v0, $zero, $zero
/* 016C */ jr     $ra
/* 0170 */ nop
/* 0174 */ nop
/* 0178 */ nop
/* 017C */ nop
