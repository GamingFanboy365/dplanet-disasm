# DLL 453 (id 0x80F4): CCfirecrystalin (objects: CCfirecrystalin)
# text 0x230, rodata 0x0, data 0x0, bss 0x0
.include "dll.inc"

dll_header 7, 1, 0
dll_ctor   CCfirecrystalin_ctor
dll_dtor   CCfirecrystalin_dtor
dll_export CCfirecrystalin_setup  # 0
dll_export CCfirecrystalin_control  # 1
dll_export CCfirecrystalin_update  # 2
dll_export CCfirecrystalin_print  # 3
dll_export CCfirecrystalin_free  # 4
dll_export CCfirecrystalin_getModelFlags  # 5
dll_export CCfirecrystalin_getStateSize  # 6
dll_header_end

dll_got
got_import func_800348A0, 0x10
got_import D_8008C958, 0x14
got_import func_80035000, 0x18
dll_gp_relocs
    .word CCfirecrystalin_control
    .word CCfirecrystalin_print
dll_data_relocs
dll_got_end

dll_text

glabel CCfirecrystalin_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel CCfirecrystalin_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel CCfirecrystalin_setup
/* 0018 */ sw     $a2, 0x8($sp)
/* 001C */ lb     $t6, 0x1D($a1)
/* 0020 */ lhu    $t8, 0xB0($a0)
/* 0024 */ sll    $t7, $t6, 8
/* 0028 */ ori    $t9, $t8, 0x6000
/* 002C */ sh     $t7, 0x0($a0)
/* 0030 */ sh     $t9, 0xB0($a0)
/* 0034 */ jr     $ra
/* 0038 */ nop

# export 1
glabel CCfirecrystalin_control
/* 003C */ lui    $gp, 0x0
/* 0040 */ ori    $gp, $gp, 0x0
/* 0044 */ nop
/* 0048 */ addiu  $sp, $sp, -0x30
/* 004C */ sw     $ra, 0x1C($sp)
/* 0050 */ sw     $gp, 0x18($sp)
/* 0054 */ lw     $t9, GOT_func_800348A0($gp)
/* 0058 */ lw     $v1, 0x4C($a0)
/* 005C */ sw     $a0, 0x30($sp)
/* 0060 */ or     $a1, $zero, $zero
/* 0064 */ or     $a2, $zero, $zero
/* 0068 */ jalr   $t9
/* 006C */ sw     $v1, 0x24($sp)
/* 0070 */ lw     $v1, 0x24($sp)
/* 0074 */ lw     $gp, 0x18($sp)
/* 0078 */ lh     $a1, 0xA($v0)
/* 007C */ lbu    $t8, 0x1E($v1)
/* 0080 */ lw     $a3, GOT_D_8008C958($gp)
/* 0084 */ negu   $a1, $a1
/* 0088 */ mtc1   $t8, $f6
/* 008C */ sll    $t6, $a1, 16
/* 0090 */ lw     $a0, 0x30($sp)
/* 0094 */ sra    $a1, $t6, 16
/* 0098 */ lwc1   $f4, 0x0($a3)
/* 009C */ bgez   $t8, .LB4
/* 00A0 */ cvt.s.w $f8, $f6
/* 00A4 */ lui    $at, 0x4F80
/* 00A8 */ mtc1   $at, $f10
/* 00AC */ nop
/* 00B0 */ add.s  $f8, $f8, $f10
.LB4:
/* 00B4 */ mtc1   $a1, $f18
/* 00B8 */ mul.s  $f16, $f4, $f8
/* 00BC */ cvt.s.w $f6, $f18
/* 00C0 */ add.s  $f10, $f6, $f16
/* 00C4 */ trunc.w.s $f4, $f10
/* 00C8 */ mfc1   $a1, $f4
/* 00CC */ nop
/* 00D0 */ sll    $t0, $a1, 16
/* 00D4 */ sra    $t1, $t0, 16
/* 00D8 */ slti   $at, $t1, 0x801
/* 00DC */ bnez   $at, .LF0
/* 00E0 */ or     $a1, $t1, $zero
/* 00E4 */ addiu  $a1, $t1, -0x800
/* 00E8 */ sll    $t2, $a1, 16
/* 00EC */ sra    $a1, $t2, 16
.LF0:
/* 00F0 */ negu   $t4, $a1
/* 00F4 */ sh     $t4, 0xA($v0)
/* 00F8 */ lb     $t5, 0x1C($v1)
/* 00FC */ lh     $t6, 0x0($a0)
/* 0100 */ lwc1   $f8, 0x0($a3)
/* 0104 */ mtc1   $t5, $f18
/* 0108 */ mtc1   $t6, $f10
/* 010C */ lw     $t0, 0x50($a0)
/* 0110 */ cvt.s.w $f6, $f18
/* 0114 */ cvt.s.w $f4, $f10
/* 0118 */ mul.s  $f16, $f8, $f6
/* 011C */ add.s  $f18, $f4, $f16
/* 0120 */ trunc.w.s $f8, $f18
/* 0124 */ mfc1   $t8, $f8
/* 0128 */ nop
/* 012C */ sh     $t8, 0x0($a0)
/* 0130 */ lw     $a2, 0x18($v1)
/* 0134 */ lwc1   $f4, 0x4($t0)
/* 0138 */ lw     $t9, 0x50($a2)
/* 013C */ lwc1   $f6, 0x8($a2)
/* 0140 */ lwc1   $f10, 0x4($t9)
/* 0144 */ div.s  $f0, $f6, $f10
/* 0148 */ mul.s  $f16, $f4, $f0
/* 014C */ swc1   $f16, 0x8($a0)
/* 0150 */ lw     $t1, 0x18($v1)
/* 0154 */ lwc1   $f18, 0xC($t1)
/* 0158 */ swc1   $f18, 0xC($a0)
/* 015C */ lw     $t2, 0x18($v1)
/* 0160 */ lwc1   $f8, 0x10($t2)
/* 0164 */ swc1   $f8, 0x10($a0)
/* 0168 */ lw     $t3, 0x18($v1)
/* 016C */ lwc1   $f6, 0x14($t3)
/* 0170 */ swc1   $f6, 0x14($a0)
/* 0174 */ lw     $t4, 0x18($v1)
/* 0178 */ lh     $t5, 0x4($t4)
/* 017C */ sh     $t5, 0x4($a0)
/* 0180 */ lw     $t6, 0x18($v1)
/* 0184 */ lh     $t7, 0x2($t6)
/* 0188 */ sh     $t7, 0x2($a0)
/* 018C */ lw     $ra, 0x1C($sp)
/* 0190 */ jr     $ra
/* 0194 */ addiu  $sp, $sp, 0x30

# export 2
glabel CCfirecrystalin_update
/* 0198 */ sw     $a0, 0x0($sp)
/* 019C */ jr     $ra
/* 01A0 */ nop

# export 3
glabel CCfirecrystalin_print
/* 01A4 */ lui    $gp, 0x0
/* 01A8 */ ori    $gp, $gp, 0x0
/* 01AC */ nop
/* 01B0 */ addiu  $sp, $sp, -0x28
/* 01B4 */ sw     $ra, 0x24($sp)
/* 01B8 */ sw     $gp, 0x20($sp)
/* 01BC */ lb     $t6, 0x3F($sp)
/* 01C0 */ lw     $t7, 0x38($sp)
/* 01C4 */ lui    $at, 0x3F80
/* 01C8 */ beql   $t6, $zero, .L1EC
/* 01CC */ lw     $ra, 0x24($sp)
/* 01D0 */ lw     $t9, GOT_func_80035000($gp)
/* 01D4 */ mtc1   $at, $f18
/* 01D8 */ sw     $t7, 0x10($sp)
/* 01DC */ jalr   $t9
/* 01E0 */ swc1   $f18, 0x14($sp)
/* 01E4 */ lw     $gp, 0x20($sp)
/* 01E8 */ lw     $ra, 0x24($sp)
.L1EC:
/* 01EC */ addiu  $sp, $sp, 0x28
/* 01F0 */ jr     $ra
/* 01F4 */ nop

# export 4
glabel CCfirecrystalin_free
/* 01F8 */ sw     $a0, 0x0($sp)
/* 01FC */ sw     $a1, 0x4($sp)
/* 0200 */ jr     $ra
/* 0204 */ nop

# export 5
glabel CCfirecrystalin_getModelFlags
/* 0208 */ sw     $a0, 0x0($sp)
/* 020C */ or     $v0, $zero, $zero
/* 0210 */ jr     $ra
/* 0214 */ nop

# export 6
glabel CCfirecrystalin_getStateSize
/* 0218 */ sw     $a0, 0x0($sp)
/* 021C */ sw     $a1, 0x4($sp)
/* 0220 */ or     $v0, $zero, $zero
/* 0224 */ jr     $ra
/* 0228 */ nop
/* 022C */ nop
