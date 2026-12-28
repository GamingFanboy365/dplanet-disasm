# DLL 715 (id 0x81FA): StaticCamera (objects: StaticCamera)
# text 0x180, rodata 0x0, data 0x0, bss 0x0
.include "dll.inc"

dll_header 7, 1, 0
dll_ctor   StaticCamera_ctor
dll_dtor   StaticCamera_dtor
dll_export StaticCamera_setup  # 0
dll_export StaticCamera_control  # 1
dll_export StaticCamera_update  # 2
dll_export StaticCamera_print  # 3
dll_export StaticCamera_free  # 4
dll_export StaticCamera_getModelFlags  # 5
dll_export StaticCamera_getStateSize  # 6
dll_header_end

dll_got
got_import objAddObjectType, 0x10
got_import objDrawModel, 0x14
got_import objFreeObjectType, 0x18
dll_gp_relocs
    .word StaticCamera_setup
    .word StaticCamera_print
    .word StaticCamera_free
dll_data_relocs
dll_got_end

dll_text

glabel StaticCamera_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel StaticCamera_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel StaticCamera_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x20
/* 0028 */ sw     $ra, 0x1C($sp)
/* 002C */ sw     $gp, 0x18($sp)
/* 0030 */ lh     $t6, 0x1C($a1)
/* 0034 */ lw     $v0, 0xB8($a0)
/* 0038 */ lui    $at, 0x4F80
/* 003C */ negu   $t7, $t6
/* 0040 */ sh     $t7, 0x0($a0)
/* 0044 */ lh     $t8, 0x1E($a1)
/* 0048 */ negu   $t9, $t8
/* 004C */ sh     $t9, 0x2($a0)
/* 0050 */ lh     $t0, 0x20($a1)
/* 0054 */ negu   $t1, $t0
/* 0058 */ sh     $t1, 0x4($a0)
/* 005C */ lbu    $t2, 0x19($a1)
/* 0060 */ sb     $t2, 0x0($v0)
/* 0064 */ lbu    $t3, 0x1A($a1)
/* 0068 */ mtc1   $t3, $f4
/* 006C */ bgez   $t3, .L80
/* 0070 */ cvt.s.w $f6, $f4
/* 0074 */ mtc1   $at, $f8
/* 0078 */ nop
/* 007C */ add.s  $f6, $f6, $f8
.L80:
/* 0080 */ swc1   $f6, 0x4($v0)
/* 0084 */ bnez   $a2, .LA0
/* 0088 */ sb     $zero, 0x1($v0)
/* 008C */ lw     $t9, GOT_objAddObjectType($gp)
/* 0090 */ addiu  $a1, $zero, 0x8
/* 0094 */ jalr   $t9
/* 0098 */ nop
/* 009C */ lw     $gp, 0x18($sp)
.LA0:
/* 00A0 */ lw     $ra, 0x1C($sp)
/* 00A4 */ addiu  $sp, $sp, 0x20
/* 00A8 */ jr     $ra
/* 00AC */ nop

# export 1
glabel StaticCamera_control
/* 00B0 */ sw     $a0, 0x0($sp)
/* 00B4 */ jr     $ra
/* 00B8 */ nop

# export 2
glabel StaticCamera_update
/* 00BC */ sw     $a0, 0x0($sp)
/* 00C0 */ jr     $ra
/* 00C4 */ nop

# export 3
glabel StaticCamera_print
/* 00C8 */ lui    $gp, 0x0
/* 00CC */ ori    $gp, $gp, 0x0
/* 00D0 */ nop
/* 00D4 */ addiu  $sp, $sp, -0x28
/* 00D8 */ sw     $ra, 0x24($sp)
/* 00DC */ sw     $gp, 0x20($sp)
/* 00E0 */ lb     $t6, 0x3F($sp)
/* 00E4 */ lw     $t7, 0x38($sp)
/* 00E8 */ lui    $at, 0x3F80
/* 00EC */ beql   $t6, $zero, .L110
/* 00F0 */ lw     $ra, 0x24($sp)
/* 00F4 */ lw     $t9, GOT_objDrawModel($gp)
/* 00F8 */ mtc1   $at, $f18
/* 00FC */ sw     $t7, 0x10($sp)
/* 0100 */ jalr   $t9
/* 0104 */ swc1   $f18, 0x14($sp)
/* 0108 */ lw     $gp, 0x20($sp)
/* 010C */ lw     $ra, 0x24($sp)
.L110:
/* 0110 */ addiu  $sp, $sp, 0x28
/* 0114 */ jr     $ra
/* 0118 */ nop

# export 4
glabel StaticCamera_free
/* 011C */ lui    $gp, 0x0
/* 0120 */ ori    $gp, $gp, 0x0
/* 0124 */ nop
/* 0128 */ addiu  $sp, $sp, -0x20
/* 012C */ sw     $ra, 0x1C($sp)
/* 0130 */ sw     $gp, 0x18($sp)
/* 0134 */ sw     $a1, 0x24($sp)
/* 0138 */ lw     $t9, GOT_objFreeObjectType($gp)
/* 013C */ addiu  $a1, $zero, 0x8
/* 0140 */ jalr   $t9
/* 0144 */ nop
/* 0148 */ lw     $gp, 0x18($sp)
/* 014C */ lw     $ra, 0x1C($sp)
/* 0150 */ addiu  $sp, $sp, 0x20
/* 0154 */ jr     $ra
/* 0158 */ nop

# export 5
glabel StaticCamera_getModelFlags
/* 015C */ sw     $a0, 0x0($sp)
/* 0160 */ or     $v0, $zero, $zero
/* 0164 */ jr     $ra
/* 0168 */ nop

# export 6
glabel StaticCamera_getStateSize
/* 016C */ sw     $a0, 0x0($sp)
/* 0170 */ sw     $a1, 0x4($sp)
/* 0174 */ addiu  $v0, $zero, 0x8
/* 0178 */ jr     $ra
/* 017C */ nop
