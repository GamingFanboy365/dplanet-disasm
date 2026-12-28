# DLL 589 (id 0x817C): SB_ShipGunBroke (objects: SB_ShipGunBroke)
# text 0x1E0, rodata 0x0, data 0x0, bss 0x0
.include "dll.inc"

dll_header 7, 1, 0
dll_ctor   SB_ShipGunBroke_ctor
dll_dtor   SB_ShipGunBroke_dtor
dll_export SB_ShipGunBroke_setup  # 0
dll_export SB_ShipGunBroke_control  # 1
dll_export SB_ShipGunBroke_update  # 2
dll_export SB_ShipGunBroke_print  # 3
dll_export SB_ShipGunBroke_free  # 4
dll_export SB_ShipGunBroke_getModelFlags  # 5
dll_export SB_ShipGunBroke_getStateSize  # 6
dll_header_end

dll_got
got_import func_800147EC, 0x10
got_import gDLL_amsfx, 0x14
got_import func_80035000, 0x18
dll_gp_relocs
    .word SB_ShipGunBroke_control
    .word SB_ShipGunBroke_print
    .word SB_ShipGunBroke_free
dll_data_relocs
dll_got_end

dll_text

glabel SB_ShipGunBroke_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel SB_ShipGunBroke_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel SB_ShipGunBroke_setup
/* 0018 */ sw     $a0, 0x0($sp)
/* 001C */ sw     $a1, 0x4($sp)
/* 0020 */ sw     $a2, 0x8($sp)
/* 0024 */ jr     $ra
/* 0028 */ nop

# export 1
glabel SB_ShipGunBroke_control
/* 002C */ lui    $gp, 0x0
/* 0030 */ ori    $gp, $gp, 0x0
/* 0034 */ nop
/* 0038 */ addiu  $sp, $sp, -0x38
/* 003C */ sw     $ra, 0x2C($sp)
/* 0040 */ sw     $gp, 0x28($sp)
/* 0044 */ or     $a1, $a0, $zero
/* 0048 */ lw     $v0, 0x4C($a1)
/* 004C */ lw     $t9, GOT_func_800147EC($gp)
/* 0050 */ lw     $a3, 0xB8($a1)
/* 0054 */ lh     $a0, 0x1E($v0)
/* 0058 */ sw     $a1, 0x38($sp)
/* 005C */ jalr   $t9
/* 0060 */ sw     $a3, 0x30($sp)
/* 0064 */ lw     $gp, 0x28($sp)
/* 0068 */ beqz   $v0, .LB0
/* 006C */ lw     $a3, 0x30($sp)
/* 0070 */ lw     $t6, 0x0($a3)
/* 0074 */ bnel   $t6, $zero, .LB4
/* 0078 */ lw     $ra, 0x2C($sp)
/* 007C */ lw     $t7, GOT_gDLL_amsfx($gp)
/* 0080 */ sw     $zero, 0x10($sp)
/* 0084 */ sw     $zero, 0x14($sp)
/* 0088 */ lw     $t7, 0x0($t7)
/* 008C */ sw     $zero, 0x18($sp)
/* 0090 */ lw     $a0, 0x38($sp)
/* 0094 */ lw     $t8, 0x0($t7)
/* 0098 */ addiu  $a1, $zero, 0xBA3
/* 009C */ addiu  $a2, $zero, 0x7F
/* 00A0 */ lw     $t9, 0xC($t8)  # gDLL_amsfx[2]
/* 00A4 */ jalr   $t9
/* 00A8 */ nop
/* 00AC */ lw     $gp, 0x28($sp)
.LB0:
/* 00B0 */ lw     $ra, 0x2C($sp)
.LB4:
/* 00B4 */ addiu  $sp, $sp, 0x38
/* 00B8 */ jr     $ra
/* 00BC */ nop

# export 2
glabel SB_ShipGunBroke_update
/* 00C0 */ sw     $a0, 0x0($sp)
/* 00C4 */ jr     $ra
/* 00C8 */ nop

# export 3
glabel SB_ShipGunBroke_print
/* 00CC */ lui    $gp, 0x0
/* 00D0 */ ori    $gp, $gp, 0x0
/* 00D4 */ nop
/* 00D8 */ addiu  $sp, $sp, -0x28
/* 00DC */ sw     $ra, 0x24($sp)
/* 00E0 */ sw     $gp, 0x20($sp)
/* 00E4 */ sw     $a0, 0x28($sp)
/* 00E8 */ sw     $a1, 0x2C($sp)
/* 00EC */ sw     $a2, 0x30($sp)
/* 00F0 */ sw     $a3, 0x34($sp)
/* 00F4 */ lw     $t6, 0x28($sp)
/* 00F8 */ lw     $t9, GOT_func_800147EC($gp)
/* 00FC */ lw     $v0, 0x4C($t6)
/* 0100 */ jalr   $t9
/* 0104 */ lh     $a0, 0x1E($v0)
/* 0108 */ beqz   $v0, .L140
/* 010C */ lw     $gp, 0x20($sp)
/* 0110 */ lw     $t9, GOT_func_80035000($gp)
/* 0114 */ lui    $at, 0x3F80
/* 0118 */ mtc1   $at, $f4
/* 011C */ lw     $t7, 0x38($sp)
/* 0120 */ lw     $a0, 0x28($sp)
/* 0124 */ lw     $a1, 0x2C($sp)
/* 0128 */ lw     $a2, 0x30($sp)
/* 012C */ lw     $a3, 0x34($sp)
/* 0130 */ sw     $t7, 0x10($sp)
/* 0134 */ jalr   $t9
/* 0138 */ swc1   $f4, 0x14($sp)
/* 013C */ lw     $gp, 0x20($sp)
.L140:
/* 0140 */ lw     $ra, 0x24($sp)
/* 0144 */ addiu  $sp, $sp, 0x28
/* 0148 */ jr     $ra
/* 014C */ nop

# export 4
glabel SB_ShipGunBroke_free
/* 0150 */ lui    $gp, 0x0
/* 0154 */ ori    $gp, $gp, 0x0
/* 0158 */ nop
/* 015C */ addiu  $sp, $sp, -0x28
/* 0160 */ sw     $ra, 0x1C($sp)
/* 0164 */ sw     $gp, 0x18($sp)
/* 0168 */ sw     $a1, 0x2C($sp)
/* 016C */ lw     $v0, 0xB8($a0)
/* 0170 */ lw     $a1, 0x0($v0)
/* 0174 */ beql   $a1, $zero, .L1AC
/* 0178 */ lw     $ra, 0x1C($sp)
/* 017C */ lw     $t6, GOT_gDLL_amsfx($gp)
/* 0180 */ sw     $v0, 0x24($sp)
/* 0184 */ or     $a0, $a1, $zero
/* 0188 */ lw     $t6, 0x0($t6)
/* 018C */ lw     $t7, 0x0($t6)
/* 0190 */ lw     $t9, 0x1C($t7)  # gDLL_amsfx[6]
/* 0194 */ jalr   $t9
/* 0198 */ nop
/* 019C */ lw     $v0, 0x24($sp)
/* 01A0 */ lw     $gp, 0x18($sp)
/* 01A4 */ sw     $zero, 0x0($v0)
/* 01A8 */ lw     $ra, 0x1C($sp)
.L1AC:
/* 01AC */ addiu  $sp, $sp, 0x28
/* 01B0 */ jr     $ra
/* 01B4 */ nop

# export 5
glabel SB_ShipGunBroke_getModelFlags
/* 01B8 */ sw     $a0, 0x0($sp)
/* 01BC */ or     $v0, $zero, $zero
/* 01C0 */ jr     $ra
/* 01C4 */ nop

# export 6
glabel SB_ShipGunBroke_getStateSize
/* 01C8 */ sw     $a0, 0x0($sp)
/* 01CC */ sw     $a1, 0x4($sp)
/* 01D0 */ addiu  $v0, $zero, 0x8
/* 01D4 */ jr     $ra
/* 01D8 */ nop
/* 01DC */ nop
