# DLL 269 (id 0x803C): sideload (objects: sideload)
# text 0x1E0, rodata 0x0, data 0x10, bss 0x0
.include "dll.inc"

dll_header 7, 1, 1
dll_ctor   sideload_ctor
dll_dtor   sideload_dtor
dll_export sideload_setup  # 0
dll_export sideload_control  # 1
dll_export sideload_update  # 2
dll_export sideload_print  # 3
dll_export sideload_free  # 4
dll_export sideload_getModelFlags  # 5
dll_export sideload_getStateSize  # 6
dll_header_end

dll_got
got_import objGetPlayer, 0x10
got_import objGetSidekick, 0x14
got_import bitTableGet, 0x18
got_import objCreateSidekick, 0x1C
got_import objDrawModel, 0x20
dll_gp_relocs
    .word sideload_control
    .word sideload_print
dll_data_relocs
dll_got_end

dll_text

glabel sideload_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel sideload_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel sideload_setup
/* 0018 */ sw     $a2, 0x8($sp)
/* 001C */ lw     $v0, 0xB8($a0)
/* 0020 */ sb     $zero, 0x0($v0)
/* 0024 */ lhu    $t6, 0xB0($a0)
/* 0028 */ ori    $t7, $t6, 0x6000
/* 002C */ sh     $t7, 0xB0($a0)
/* 0030 */ lbu    $t8, 0x1A($a1)
/* 0034 */ bnel   $t8, $zero, .L58
/* 0038 */ lh     $t1, 0x18($a1)
/* 003C */ lh     $t9, 0x18($a1)
/* 0040 */ addiu  $t0, $zero, 0x4E5
/* 0044 */ bgezl  $t9, .L58
/* 0048 */ lh     $t1, 0x18($a1)
/* 004C */ jr     $ra
/* 0050 */ sh     $t0, 0x18($a1)
/* 0054 */ lh     $t1, 0x18($a1)
.L58:
/* 0058 */ addiu  $t2, $zero, 0x2C5
/* 005C */ bgez   $t1, .L68
/* 0060 */ nop
/* 0064 */ sh     $t2, 0x18($a1)
.L68:
/* 0068 */ jr     $ra
/* 006C */ nop

# export 1
glabel sideload_control
/* 0070 */ lui    $gp, 0x0
/* 0074 */ ori    $gp, $gp, 0x0
/* 0078 */ nop
/* 007C */ addiu  $sp, $sp, -0x30
/* 0080 */ sw     $ra, 0x1C($sp)
/* 0084 */ sw     $gp, 0x18($sp)
/* 0088 */ lw     $t6, 0xB8($a0)
/* 008C */ lw     $t8, GOT_data($gp)
/* 0090 */ lw     $t9, GOT_objGetPlayer($gp)
/* 0094 */ sw     $t6, 0x2C($sp)
/* 0098 */ lw     $t7, 0x4C($a0)
/* 009C */ lw     $t8, %lo(data_0)($t8)
/* 00A0 */ sw     $a0, 0x30($sp)
/* 00A4 */ sw     $t7, 0x28($sp)
/* 00A8 */ jalr   $t9
/* 00AC */ sw     $t8, 0x24($sp)
/* 00B0 */ beqz   $v0, .L138
/* 00B4 */ lw     $gp, 0x18($sp)
/* 00B8 */ lw     $t9, GOT_objGetSidekick($gp)
/* 00BC */ jalr   $t9
/* 00C0 */ nop
/* 00C4 */ bnez   $v0, .L138
/* 00C8 */ lw     $gp, 0x18($sp)
/* 00CC */ lw     $t9, 0x2C($sp)
/* 00D0 */ lw     $t1, 0x28($sp)
/* 00D4 */ lbu    $t0, 0x0($t9)
/* 00D8 */ bnel   $t0, $zero, .L13C
/* 00DC */ lw     $ra, 0x1C($sp)
/* 00E0 */ lh     $a0, 0x18($t1)
/* 00E4 */ addiu  $at, $zero, -0x1
/* 00E8 */ beql   $a0, $at, .L108
/* 00EC */ lw     $t3, 0x2C($sp)
/* 00F0 */ lw     $t9, GOT_bitTableGet($gp)
/* 00F4 */ jalr   $t9
/* 00F8 */ nop
/* 00FC */ beqz   $v0, .L138
/* 0100 */ lw     $gp, 0x18($sp)
/* 0104 */ lw     $t3, 0x2C($sp)
.L108:
/* 0108 */ addiu  $t2, $zero, 0x1
/* 010C */ addiu  $t7, $sp, 0x24
/* 0110 */ sb     $t2, 0x0($t3)
/* 0114 */ lw     $t4, 0x28($sp)
/* 0118 */ lw     $t9, GOT_objCreateSidekick($gp)
/* 011C */ lw     $a0, 0x30($sp)
/* 0120 */ lbu    $t5, 0x1A($t4)
/* 0124 */ sll    $t6, $t5, 1
/* 0128 */ addu   $t8, $t6, $t7
/* 012C */ jalr   $t9
/* 0130 */ lh     $a1, 0x0($t8)
/* 0134 */ lw     $gp, 0x18($sp)
.L138:
/* 0138 */ lw     $ra, 0x1C($sp)
.L13C:
/* 013C */ addiu  $sp, $sp, 0x30
/* 0140 */ jr     $ra
/* 0144 */ nop

# export 2
glabel sideload_update
/* 0148 */ sw     $a0, 0x0($sp)
/* 014C */ jr     $ra
/* 0150 */ nop

# export 3
glabel sideload_print
/* 0154 */ lui    $gp, 0x0
/* 0158 */ ori    $gp, $gp, 0x0
/* 015C */ nop
/* 0160 */ addiu  $sp, $sp, -0x28
/* 0164 */ sw     $ra, 0x24($sp)
/* 0168 */ sw     $gp, 0x20($sp)
/* 016C */ lb     $t6, 0x3F($sp)
/* 0170 */ lw     $t7, 0x38($sp)
/* 0174 */ lui    $at, 0x3F80
/* 0178 */ beql   $t6, $zero, .L19C
/* 017C */ lw     $ra, 0x24($sp)
/* 0180 */ lw     $t9, GOT_objDrawModel($gp)
/* 0184 */ mtc1   $at, $f18
/* 0188 */ sw     $t7, 0x10($sp)
/* 018C */ jalr   $t9
/* 0190 */ swc1   $f18, 0x14($sp)
/* 0194 */ lw     $gp, 0x20($sp)
/* 0198 */ lw     $ra, 0x24($sp)
.L19C:
/* 019C */ addiu  $sp, $sp, 0x28
/* 01A0 */ jr     $ra
/* 01A4 */ nop

# export 4
glabel sideload_free
/* 01A8 */ sw     $a0, 0x0($sp)
/* 01AC */ sw     $a1, 0x4($sp)
/* 01B0 */ jr     $ra
/* 01B4 */ nop

# export 5
glabel sideload_getModelFlags
/* 01B8 */ sw     $a0, 0x0($sp)
/* 01BC */ or     $v0, $zero, $zero
/* 01C0 */ jr     $ra
/* 01C4 */ nop

# export 6
glabel sideload_getStateSize
/* 01C8 */ sw     $a0, 0x0($sp)
/* 01CC */ sw     $a1, 0x4($sp)
/* 01D0 */ addiu  $v0, $zero, 0x1
/* 01D4 */ jr     $ra
/* 01D8 */ nop
/* 01DC */ nop

dll_data
data_0:
    .word 0x00240025
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
