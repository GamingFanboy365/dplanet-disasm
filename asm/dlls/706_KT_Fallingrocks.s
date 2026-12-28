# DLL 706 (id 0x81F1): KT_Fallingrocks (objects: KT_Fallingrocks)
# text 0x220, rodata 0x0, data 0x0, bss 0x0
.include "dll.inc"

dll_header 7, 1, 0
dll_ctor   KT_Fallingrocks_ctor
dll_dtor   KT_Fallingrocks_dtor
dll_export KT_Fallingrocks_setup  # 0
dll_export KT_Fallingrocks_control  # 1
dll_export KT_Fallingrocks_update  # 2
dll_export KT_Fallingrocks_print  # 3
dll_export KT_Fallingrocks_free  # 4
dll_export KT_Fallingrocks_getModelFlags  # 5
dll_export KT_Fallingrocks_getStateSize  # 6
dll_header_end

dll_got
got_import func_800147EC, 0x10
got_import func_80023914, 0x14
got_import D_8008C9C4, 0x18
got_import func_800155C4, 0x1C
got_import func_80014670, 0x20
got_import D_8008C9B4, 0x24
dll_gp_relocs
    .word KT_Fallingrocks_control
    .word KT_Fallingrocks_free
dll_data_relocs
dll_got_end

dll_text

glabel KT_Fallingrocks_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel KT_Fallingrocks_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel KT_Fallingrocks_setup
/* 0018 */ sw     $a1, 0x4($sp)
/* 001C */ sw     $a2, 0x8($sp)
/* 0020 */ sw     $zero, 0xBC($a0)
/* 0024 */ jr     $ra
/* 0028 */ nop

# export 1
glabel KT_Fallingrocks_control
/* 002C */ lui    $gp, 0x0
/* 0030 */ ori    $gp, $gp, 0x0
/* 0034 */ nop
/* 0038 */ addiu  $sp, $sp, -0x68
/* 003C */ sw     $s1, 0x20($sp)
/* 0040 */ or     $s1, $a0, $zero
/* 0044 */ sw     $ra, 0x3C($sp)
/* 0048 */ sw     $gp, 0x38($sp)
/* 004C */ sw     $s6, 0x34($sp)
/* 0050 */ sw     $s5, 0x30($sp)
/* 0054 */ sw     $s4, 0x2C($sp)
/* 0058 */ sw     $s3, 0x28($sp)
/* 005C */ sw     $s2, 0x24($sp)
/* 0060 */ sw     $s0, 0x1C($sp)
/* 0064 */ lw     $t9, GOT_func_800147EC($gp)
/* 0068 */ lw     $s6, 0x4C($s1)
/* 006C */ jalr   $t9
/* 0070 */ lh     $a0, 0x24($s6)
/* 0074 */ beqz   $v0, .L168
/* 0078 */ lw     $gp, 0x38($sp)
/* 007C */ lw     $t9, GOT_func_80023914($gp)
/* 0080 */ jalr   $t9
/* 0084 */ nop
/* 0088 */ beqz   $v0, .L168
/* 008C */ lw     $gp, 0x38($sp)
/* 0090 */ lwc1   $f4, 0xC($v0)
/* 0094 */ lui    $s3, 0x20
/* 0098 */ ori    $s3, $s3, 0x1
/* 009C */ swc1   $f4, 0xC($s1)
/* 00A0 */ lwc1   $f6, 0x14($v0)
/* 00A4 */ or     $s0, $zero, $zero
/* 00A8 */ addiu  $s5, $zero, 0xA
/* 00AC */ lw     $s4, GOT_D_8008C9C4($gp)
/* 00B0 */ addiu  $s2, $sp, 0x48
/* 00B4 */ swc1   $f6, 0x14($s1)
.LB8:
/* 00B8 */ lw     $t9, GOT_func_800155C4($gp)
/* 00BC */ addiu  $a0, $zero, -0xC8
/* 00C0 */ addiu  $a1, $zero, 0xC8
/* 00C4 */ jalr   $t9
/* 00C8 */ nop
/* 00CC */ mtc1   $v0, $f8
/* 00D0 */ lwc1   $f16, 0xC($s1)
/* 00D4 */ lw     $gp, 0x38($sp)
/* 00D8 */ cvt.s.w $f10, $f8
/* 00DC */ addiu  $a0, $zero, -0xC8
/* 00E0 */ lw     $t9, GOT_func_800155C4($gp)
/* 00E4 */ addiu  $a1, $zero, 0xC8
/* 00E8 */ add.s  $f18, $f10, $f16
/* 00EC */ swc1   $f18, 0x54($sp)
/* 00F0 */ lwc1   $f4, 0x10($s1)
/* 00F4 */ jalr   $t9
/* 00F8 */ swc1   $f4, 0x58($sp)
/* 00FC */ mtc1   $v0, $f6
/* 0100 */ lwc1   $f10, 0x14($s1)
/* 0104 */ lw     $t7, 0x0($s4)
/* 0108 */ cvt.s.w $f8, $f6
/* 010C */ addiu  $t6, $zero, -0x1
/* 0110 */ lw     $gp, 0x38($sp)
/* 0114 */ or     $a0, $s1, $zero
/* 0118 */ or     $a2, $s2, $zero
/* 011C */ or     $a3, $s3, $zero
/* 0120 */ add.s  $f16, $f8, $f10
/* 0124 */ swc1   $f16, 0x5C($sp)
/* 0128 */ lhu    $a1, 0x20($s6)
/* 012C */ sw     $zero, 0x14($sp)
/* 0130 */ sw     $t6, 0x10($sp)
/* 0134 */ lw     $t8, 0x0($t7)
/* 0138 */ lw     $t9, 0x8($t8)  # D_8008C9C4[1]
/* 013C */ jalr   $t9
/* 0140 */ nop
/* 0144 */ addiu  $s0, $s0, 0x1
/* 0148 */ bne    $s0, $s5, .LB8
/* 014C */ lw     $gp, 0x38($sp)
/* 0150 */ lw     $t9, GOT_func_80014670($gp)
/* 0154 */ lh     $a0, 0x24($s6)
/* 0158 */ or     $a1, $zero, $zero
/* 015C */ jalr   $t9
/* 0160 */ nop
/* 0164 */ lw     $gp, 0x38($sp)
.L168:
/* 0168 */ lw     $ra, 0x3C($sp)
/* 016C */ lw     $s0, 0x1C($sp)
/* 0170 */ lw     $s1, 0x20($sp)
/* 0174 */ lw     $s2, 0x24($sp)
/* 0178 */ lw     $s3, 0x28($sp)
/* 017C */ lw     $s4, 0x2C($sp)
/* 0180 */ lw     $s5, 0x30($sp)
/* 0184 */ lw     $s6, 0x34($sp)
/* 0188 */ jr     $ra
/* 018C */ addiu  $sp, $sp, 0x68

# export 2
glabel KT_Fallingrocks_update
/* 0190 */ sw     $a0, 0x0($sp)
/* 0194 */ jr     $ra
/* 0198 */ nop

# export 3
glabel KT_Fallingrocks_print
/* 019C */ sw     $a0, 0x0($sp)
/* 01A0 */ sw     $a1, 0x4($sp)
/* 01A4 */ sw     $a2, 0x8($sp)
/* 01A8 */ sw     $a3, 0xC($sp)
/* 01AC */ jr     $ra
/* 01B0 */ nop

# export 4
glabel KT_Fallingrocks_free
/* 01B4 */ lui    $gp, 0x0
/* 01B8 */ ori    $gp, $gp, 0x0
/* 01BC */ nop
/* 01C0 */ addiu  $sp, $sp, -0x20
/* 01C4 */ sw     $ra, 0x1C($sp)
/* 01C8 */ sw     $gp, 0x18($sp)
/* 01CC */ sw     $a1, 0x24($sp)
/* 01D0 */ lw     $t6, GOT_D_8008C9B4($gp)
/* 01D4 */ lw     $t6, 0x0($t6)
/* 01D8 */ lw     $t7, 0x0($t6)
/* 01DC */ lw     $t9, 0x18($t7)  # D_8008C9B4[5]
/* 01E0 */ jalr   $t9
/* 01E4 */ nop
/* 01E8 */ lw     $gp, 0x18($sp)
/* 01EC */ lw     $ra, 0x1C($sp)
/* 01F0 */ addiu  $sp, $sp, 0x20
/* 01F4 */ jr     $ra
/* 01F8 */ nop

# export 5
glabel KT_Fallingrocks_getModelFlags
/* 01FC */ sw     $a0, 0x0($sp)
/* 0200 */ or     $v0, $zero, $zero
/* 0204 */ jr     $ra
/* 0208 */ nop

# export 6
glabel KT_Fallingrocks_getStateSize
/* 020C */ sw     $a0, 0x0($sp)
/* 0210 */ sw     $a1, 0x4($sp)
/* 0214 */ or     $v0, $zero, $zero
/* 0218 */ jr     $ra
/* 021C */ nop
