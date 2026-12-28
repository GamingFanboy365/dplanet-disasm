# DLL 254 (id 0x802D): PineCone (objects: PineCone)
# text 0x110, rodata 0x0, data 0x0, bss 0x0
.include "dll.inc"

dll_header 7, 1, 0
dll_ctor   PineCone_ctor
dll_dtor   PineCone_dtor
dll_export PineCone_setup  # 0
dll_export PineCone_control  # 1
dll_export PineCone_update  # 2
dll_export PineCone_print  # 3
dll_export PineCone_free  # 4
dll_export PineCone_getModelFlags  # 5
dll_export PineCone_getStateSize  # 6
dll_header_end

dll_got
got_import func_80035000, 0x10
got_import gDLL_expgfx, 0x14
dll_gp_relocs
    .word PineCone_print
    .word PineCone_free
dll_data_relocs
dll_got_end

dll_text

glabel PineCone_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel PineCone_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel PineCone_setup
/* 0018 */ sw     $a0, 0x0($sp)
/* 001C */ sw     $a1, 0x4($sp)
/* 0020 */ sw     $a2, 0x8($sp)
/* 0024 */ jr     $ra
/* 0028 */ nop

# export 1
glabel PineCone_control
/* 002C */ sw     $a0, 0x0($sp)
/* 0030 */ jr     $ra
/* 0034 */ nop

# export 2
glabel PineCone_update
/* 0038 */ sw     $a0, 0x0($sp)
/* 003C */ jr     $ra
/* 0040 */ nop

# export 3
glabel PineCone_print
/* 0044 */ lui    $gp, 0x0
/* 0048 */ ori    $gp, $gp, 0x0
/* 004C */ nop
/* 0050 */ addiu  $sp, $sp, -0x28
/* 0054 */ sw     $ra, 0x24($sp)
/* 0058 */ sw     $gp, 0x20($sp)
/* 005C */ lb     $t6, 0x3F($sp)
/* 0060 */ lw     $t7, 0x38($sp)
/* 0064 */ lui    $at, 0x3F80
/* 0068 */ beql   $t6, $zero, .L8C
/* 006C */ lw     $ra, 0x24($sp)
/* 0070 */ lw     $t9, GOT_func_80035000($gp)
/* 0074 */ mtc1   $at, $f18
/* 0078 */ sw     $t7, 0x10($sp)
/* 007C */ jalr   $t9
/* 0080 */ swc1   $f18, 0x14($sp)
/* 0084 */ lw     $gp, 0x20($sp)
/* 0088 */ lw     $ra, 0x24($sp)
.L8C:
/* 008C */ addiu  $sp, $sp, 0x28
/* 0090 */ jr     $ra
/* 0094 */ nop

# export 4
glabel PineCone_free
/* 0098 */ lui    $gp, 0x0
/* 009C */ ori    $gp, $gp, 0x0
/* 00A0 */ nop
/* 00A4 */ addiu  $sp, $sp, -0x20
/* 00A8 */ sw     $ra, 0x1C($sp)
/* 00AC */ sw     $gp, 0x18($sp)
/* 00B0 */ sw     $a1, 0x24($sp)
/* 00B4 */ lw     $t6, GOT_gDLL_expgfx($gp)
/* 00B8 */ lw     $t6, 0x0($t6)
/* 00BC */ lw     $t7, 0x0($t6)
/* 00C0 */ lw     $t9, 0x18($t7)  # gDLL_expgfx[5]
/* 00C4 */ jalr   $t9
/* 00C8 */ nop
/* 00CC */ lw     $gp, 0x18($sp)
/* 00D0 */ lw     $ra, 0x1C($sp)
/* 00D4 */ addiu  $sp, $sp, 0x20
/* 00D8 */ jr     $ra
/* 00DC */ nop

# export 5
glabel PineCone_getModelFlags
/* 00E0 */ sw     $a0, 0x0($sp)
/* 00E4 */ or     $v0, $zero, $zero
/* 00E8 */ jr     $ra
/* 00EC */ nop

# export 6
glabel PineCone_getStateSize
/* 00F0 */ sw     $a0, 0x0($sp)
/* 00F4 */ sw     $a1, 0x4($sp)
/* 00F8 */ addiu  $v0, $zero, 0x2
/* 00FC */ jr     $ra
/* 0100 */ nop
/* 0104 */ nop
/* 0108 */ nop
/* 010C */ nop
