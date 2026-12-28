# DLL 322 (id 0x8071): coldWaterContro (objects: coldWaterContro)
# text 0x240, rodata 0x0, data 0x0, bss 0x0
.include "dll.inc"

dll_header 7, 1, 0
dll_ctor   coldWaterContro_ctor
dll_dtor   coldWaterContro_dtor
dll_export coldWaterContro_setup  # 0
dll_export coldWaterContro_control  # 1
dll_export coldWaterContro_update  # 2
dll_export coldWaterContro_print  # 3
dll_export coldWaterContro_free  # 4
dll_export coldWaterContro_getModelFlags  # 5
dll_export coldWaterContro_getStateSize  # 6
dll_header_end

dll_got
got_import func_8002635C, 0x10
got_import D_8008C958, 0x14
got_import func_80023914, 0x18
dll_gp_relocs
    .word coldWaterContro_setup
    .word coldWaterContro_control
dll_data_relocs
dll_got_end

dll_text

glabel coldWaterContro_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel coldWaterContro_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel coldWaterContro_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ sw     $a1, 0x4($sp)
/* 0028 */ sw     $a2, 0x8($sp)
/* 002C */ lui    $at, 0xC1F0
/* 0030 */ lw     $v0, 0xB8($a0)
/* 0034 */ mtc1   $at, $f4
/* 0038 */ nop
/* 003C */ swc1   $f4, 0x0($v0)
/* 0040 */ lhu    $t6, 0xB0($a0)
/* 0044 */ ori    $t7, $t6, 0x2000
/* 0048 */ sh     $t7, 0xB0($a0)
/* 004C */ jr     $ra
/* 0050 */ nop

# export 1
glabel coldWaterContro_control
/* 0054 */ lui    $gp, 0x0
/* 0058 */ ori    $gp, $gp, 0x0
/* 005C */ nop
/* 0060 */ addiu  $sp, $sp, -0x28
/* 0064 */ sw     $ra, 0x24($sp)
/* 0068 */ sw     $gp, 0x20($sp)
/* 006C */ sw     $s0, 0x1C($sp)
/* 0070 */ sw     $a0, 0x28($sp)
/* 0074 */ lw     $t6, 0x28($sp)
/* 0078 */ lw     $s0, 0xB8($t6)
/* 007C */ lw     $a1, 0x4($s0)
/* 0080 */ beqz   $a1, .L1B8
/* 0084 */ nop
/* 0088 */ lw     $t7, 0x68($a1)
/* 008C */ or     $a0, $a1, $zero
/* 0090 */ lw     $t8, 0x0($t7)
/* 0094 */ lw     $t9, 0xB0($t8)
/* 0098 */ jalr   $t9
/* 009C */ nop
/* 00A0 */ beqz   $v0, .L15C
/* 00A4 */ lw     $gp, 0x20($sp)
/* 00A8 */ lui    $at, 0xC1F0
/* 00AC */ mtc1   $at, $f4
/* 00B0 */ lwc1   $f0, 0x0($s0)
/* 00B4 */ lw     $a1, 0x28($sp)
/* 00B8 */ addiu  $a2, $zero, 0x1C
/* 00BC */ c.eq.s $f4, $f0
/* 00C0 */ or     $a3, $zero, $zero
/* 00C4 */ bc1f   .LE8
/* 00C8 */ nop
/* 00CC */ lw     $t9, GOT_func_8002635C($gp)
/* 00D0 */ lw     $a0, 0x4($s0)
/* 00D4 */ addiu  $t0, $zero, 0x1
/* 00D8 */ jalr   $t9
/* 00DC */ sw     $t0, 0x10($sp)
/* 00E0 */ lw     $gp, 0x20($sp)
/* 00E4 */ lwc1   $f0, 0x0($s0)
.LE8:
/* 00E8 */ lw     $at, GOT_D_8008C958($gp)
/* 00EC */ addiu  $a2, $zero, 0x1C
/* 00F0 */ addiu  $a3, $zero, 0x1
/* 00F4 */ lwc1   $f6, 0x0($at)
/* 00F8 */ lui    $at, 0x4370
/* 00FC */ mtc1   $at, $f10
/* 0100 */ add.s  $f8, $f0, $f6
/* 0104 */ swc1   $f8, 0x0($s0)
/* 0108 */ lwc1   $f16, 0x0($s0)
/* 010C */ lw     $a1, 0x28($sp)
/* 0110 */ c.lt.s $f10, $f16
/* 0114 */ nop
/* 0118 */ bc1fl  .L1D0
/* 011C */ lw     $ra, 0x24($sp)
/* 0120 */ lw     $t9, GOT_func_8002635C($gp)
/* 0124 */ lw     $a0, 0x4($s0)
/* 0128 */ addiu  $t1, $zero, 0x1
/* 012C */ jalr   $t9
/* 0130 */ sw     $t1, 0x10($sp)
/* 0134 */ lui    $at, 0x4370
/* 0138 */ mtc1   $at, $f4
/* 013C */ lwc1   $f18, 0x0($s0)
/* 0140 */ lw     $t2, 0x8($s0)
/* 0144 */ lw     $gp, 0x20($sp)
/* 0148 */ sub.s  $f6, $f18, $f4
/* 014C */ addiu  $t3, $t2, 0x1
/* 0150 */ sw     $t3, 0x8($s0)
/* 0154 */ b      .L1CC
/* 0158 */ swc1   $f6, 0x0($s0)
.L15C:
/* 015C */ lui    $at, 0xC1F0
/* 0160 */ mtc1   $at, $f8
/* 0164 */ lwc1   $f10, 0x0($s0)
/* 0168 */ c.eq.s $f8, $f10
/* 016C */ nop
/* 0170 */ bc1tl  .L1D0
/* 0174 */ lw     $ra, 0x24($sp)
/* 0178 */ lw     $t4, 0x8($s0)
/* 017C */ lw     $a1, 0x28($sp)
/* 0180 */ addiu  $a2, $zero, 0x1C
/* 0184 */ beqz   $t4, .L1A8
/* 0188 */ addiu  $a3, $zero, 0x7F
/* 018C */ lw     $t9, GOT_func_8002635C($gp)
/* 0190 */ lw     $a0, 0x4($s0)
/* 0194 */ addiu  $t5, $zero, 0x1
/* 0198 */ jalr   $t9
/* 019C */ sw     $t5, 0x10($sp)
/* 01A0 */ lw     $gp, 0x20($sp)
/* 01A4 */ sw     $zero, 0x8($s0)
.L1A8:
/* 01A8 */ lui    $at, 0xC1F0
/* 01AC */ mtc1   $at, $f16
/* 01B0 */ b      .L1CC
/* 01B4 */ swc1   $f16, 0x0($s0)
.L1B8:
/* 01B8 */ lw     $t9, GOT_func_80023914($gp)
/* 01BC */ jalr   $t9
/* 01C0 */ nop
/* 01C4 */ lw     $gp, 0x20($sp)
/* 01C8 */ sw     $v0, 0x4($s0)
.L1CC:
/* 01CC */ lw     $ra, 0x24($sp)
.L1D0:
/* 01D0 */ lw     $s0, 0x1C($sp)
/* 01D4 */ addiu  $sp, $sp, 0x28
/* 01D8 */ jr     $ra
/* 01DC */ nop

# export 2
glabel coldWaterContro_update
/* 01E0 */ sw     $a0, 0x0($sp)
/* 01E4 */ jr     $ra
/* 01E8 */ nop

# export 3
glabel coldWaterContro_print
/* 01EC */ sw     $a0, 0x0($sp)
/* 01F0 */ sw     $a1, 0x4($sp)
/* 01F4 */ sw     $a2, 0x8($sp)
/* 01F8 */ sw     $a3, 0xC($sp)
/* 01FC */ jr     $ra
/* 0200 */ nop

# export 4
glabel coldWaterContro_free
/* 0204 */ sw     $a0, 0x0($sp)
/* 0208 */ sw     $a1, 0x4($sp)
/* 020C */ jr     $ra
/* 0210 */ nop

# export 5
glabel coldWaterContro_getModelFlags
/* 0214 */ sw     $a0, 0x0($sp)
/* 0218 */ or     $v0, $zero, $zero
/* 021C */ jr     $ra
/* 0220 */ nop

# export 6
glabel coldWaterContro_getStateSize
/* 0224 */ sw     $a0, 0x0($sp)
/* 0228 */ sw     $a1, 0x4($sp)
/* 022C */ addiu  $v0, $zero, 0xC
/* 0230 */ jr     $ra
/* 0234 */ nop
/* 0238 */ nop
/* 023C */ nop
