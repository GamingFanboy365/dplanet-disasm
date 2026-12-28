# DLL 313 (id 0x8068): WL_Column (objects: WL_Column, WL_Column_Top, GPSHpickobjroot, GPSHpickobjnugg, GPSHpickobjegg, GPSHpickobjgem, GPSHpickobjbarr, GPSHpickobjplan)
# text 0x200, rodata 0x30, data 0x0, bss 0x0
.include "dll.inc"

dll_header 7, 1, 0
dll_ctor   WL_Column_ctor
dll_dtor   WL_Column_dtor
dll_export WL_Column_setup  # 0
dll_export WL_Column_control  # 1
dll_export WL_Column_update  # 2
dll_export WL_Column_print  # 3
dll_export WL_Column_free  # 4
dll_export WL_Column_getModelFlags  # 5
dll_export WL_Column_getStateSize  # 6
dll_header_end

dll_got
got_import gDLL_carryable, 0x10
got_import objDrawModel, 0x14
dll_gp_relocs
    .word WL_Column_setup
    .word WL_Column_control
    .word WL_Column_print
    .word WL_Column_free
dll_data_relocs
dll_got_end

dll_text

glabel WL_Column_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel WL_Column_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel WL_Column_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x28
/* 0028 */ sw     $ra, 0x1C($sp)
/* 002C */ sw     $gp, 0x18($sp)
/* 0030 */ sw     $a2, 0x30($sp)
/* 0034 */ or     $a3, $a1, $zero
/* 0038 */ lw     $t6, 0xB8($a0)
/* 003C */ sw     $t6, 0x24($sp)
/* 0040 */ lbu    $t7, 0x18($a3)
/* 0044 */ lhu    $t9, 0xB0($a0)
/* 0048 */ lw     $t3, 0x50($a0)
/* 004C */ sll    $t8, $t7, 8
/* 0050 */ ori    $t0, $t9, 0x2000
/* 0054 */ sh     $t8, 0x0($a0)
/* 0058 */ sh     $t0, 0xB0($a0)
/* 005C */ lbu    $t1, 0x19($a3)
/* 0060 */ sb     $t1, 0xAD($a0)
/* 0064 */ lb     $t2, 0xAD($a0)
/* 0068 */ lb     $t4, 0x5D($t3)
/* 006C */ slt    $at, $t2, $t4
/* 0070 */ bnez   $at, .L7C
/* 0074 */ nop
/* 0078 */ sb     $zero, 0xAD($a0)
.L7C:
/* 007C */ lw     $t5, GOT_gDLL_carryable($gp)
/* 0080 */ lw     $a1, 0x24($sp)
/* 0084 */ lh     $a2, 0x1A($a3)
/* 0088 */ lw     $t5, 0x0($t5)
/* 008C */ lw     $t6, 0x0($t5)
/* 0090 */ lw     $t9, 0x4($t6)  # gDLL_carryable[0]
/* 0094 */ jalr   $t9
/* 0098 */ nop
/* 009C */ lw     $gp, 0x18($sp)
/* 00A0 */ lw     $ra, 0x1C($sp)
/* 00A4 */ addiu  $sp, $sp, 0x28
/* 00A8 */ jr     $ra
/* 00AC */ nop

# export 1
glabel WL_Column_control
/* 00B0 */ lui    $gp, 0x0
/* 00B4 */ ori    $gp, $gp, 0x0
/* 00B8 */ nop
/* 00BC */ addiu  $sp, $sp, -0x20
/* 00C0 */ sw     $ra, 0x1C($sp)
/* 00C4 */ sw     $gp, 0x18($sp)
/* 00C8 */ lw     $t6, GOT_gDLL_carryable($gp)
/* 00CC */ lw     $a1, 0xB8($a0)
/* 00D0 */ lw     $t6, 0x0($t6)
/* 00D4 */ lw     $t7, 0x0($t6)
/* 00D8 */ lw     $t9, 0x8($t7)  # gDLL_carryable[1]
/* 00DC */ jalr   $t9
/* 00E0 */ nop
/* 00E4 */ lw     $gp, 0x18($sp)
/* 00E8 */ lw     $ra, 0x1C($sp)
/* 00EC */ addiu  $sp, $sp, 0x20
/* 00F0 */ jr     $ra
/* 00F4 */ nop

# export 2
glabel WL_Column_update
/* 00F8 */ sw     $a0, 0x0($sp)
/* 00FC */ jr     $ra
/* 0100 */ nop

# export 3
glabel WL_Column_print
/* 0104 */ lui    $gp, 0x0
/* 0108 */ ori    $gp, $gp, 0x0
/* 010C */ nop
/* 0110 */ addiu  $sp, $sp, -0x28
/* 0114 */ sw     $ra, 0x24($sp)
/* 0118 */ sw     $gp, 0x20($sp)
/* 011C */ sw     $a0, 0x28($sp)
/* 0120 */ sw     $a1, 0x2C($sp)
/* 0124 */ sw     $a2, 0x30($sp)
/* 0128 */ sw     $a3, 0x34($sp)
/* 012C */ lw     $t6, GOT_gDLL_carryable($gp)
/* 0130 */ lw     $a0, 0x28($sp)
/* 0134 */ lb     $a1, 0x3F($sp)
/* 0138 */ lw     $t6, 0x0($t6)
/* 013C */ lw     $t7, 0x0($t6)
/* 0140 */ lw     $t9, 0xC($t7)  # gDLL_carryable[2]
/* 0144 */ jalr   $t9
/* 0148 */ nop
/* 014C */ beqz   $v0, .L184
/* 0150 */ lw     $gp, 0x20($sp)
/* 0154 */ lw     $t9, GOT_objDrawModel($gp)
/* 0158 */ lui    $at, 0x3F80
/* 015C */ mtc1   $at, $f4
/* 0160 */ lw     $t8, 0x38($sp)
/* 0164 */ lw     $a0, 0x28($sp)
/* 0168 */ lw     $a1, 0x2C($sp)
/* 016C */ lw     $a2, 0x30($sp)
/* 0170 */ lw     $a3, 0x34($sp)
/* 0174 */ sw     $t8, 0x10($sp)
/* 0178 */ jalr   $t9
/* 017C */ swc1   $f4, 0x14($sp)
/* 0180 */ lw     $gp, 0x20($sp)
.L184:
/* 0184 */ lw     $ra, 0x24($sp)
/* 0188 */ addiu  $sp, $sp, 0x28
/* 018C */ jr     $ra
/* 0190 */ nop

# export 4
glabel WL_Column_free
/* 0194 */ lui    $gp, 0x0
/* 0198 */ ori    $gp, $gp, 0x0
/* 019C */ nop
/* 01A0 */ addiu  $sp, $sp, -0x20
/* 01A4 */ sw     $ra, 0x1C($sp)
/* 01A8 */ sw     $gp, 0x18($sp)
/* 01AC */ sw     $a1, 0x24($sp)
/* 01B0 */ lw     $t6, GOT_gDLL_carryable($gp)
/* 01B4 */ lw     $t6, 0x0($t6)
/* 01B8 */ lw     $t7, 0x0($t6)
/* 01BC */ lw     $t9, 0x10($t7)  # gDLL_carryable[3]
/* 01C0 */ jalr   $t9
/* 01C4 */ nop
/* 01C8 */ lw     $gp, 0x18($sp)
/* 01CC */ lw     $ra, 0x1C($sp)
/* 01D0 */ addiu  $sp, $sp, 0x20
/* 01D4 */ jr     $ra
/* 01D8 */ nop

# export 5
glabel WL_Column_getModelFlags
/* 01DC */ sw     $a0, 0x0($sp)
/* 01E0 */ or     $v0, $zero, $zero
/* 01E4 */ jr     $ra
/* 01E8 */ nop

# export 6
glabel WL_Column_getStateSize
/* 01EC */ sw     $a0, 0x0($sp)
/* 01F0 */ sw     $a1, 0x4($sp)
/* 01F4 */ addiu  $v0, $zero, 0xA
/* 01F8 */ jr     $ra
/* 01FC */ nop

dll_rodata
ro_0:
    .asciz "SEQOBJ.c: modelno out of range romdefno=%d\n"
    .balign 4
    .word 0x00000000
