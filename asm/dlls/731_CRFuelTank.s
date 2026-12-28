# DLL 731 (id 0x820A): CRFuelTank (objects: CRFuelTank)
# text 0x2B0, rodata 0x10, data 0x0, bss 0x0
.include "dll.inc"

dll_header 7, 1, 0
dll_ctor   CRFuelTank_ctor
dll_dtor   CRFuelTank_dtor
dll_export CRFuelTank_setup  # 0
dll_export CRFuelTank_control  # 1
dll_export CRFuelTank_update  # 2
dll_export CRFuelTank_print  # 3
dll_export CRFuelTank_free  # 4
dll_export CRFuelTank_getModelFlags  # 5
dll_export CRFuelTank_getStateSize  # 6
dll_header_end

dll_got
got_import func_8002674C, 0x10
got_import func_80026128, 0x14
got_import func_800147EC, 0x18
got_import func_80026160, 0x1C
got_import func_800267A4, 0x20
got_import D_8008C950, 0x24
got_import D_8008C9A4, 0x28
got_import func_80014670, 0x2C
dll_gp_relocs
    .word CRFuelTank_setup
    .word CRFuelTank_control
    .word CRFuelTank_update
dll_data_relocs
dll_got_end

dll_text

glabel CRFuelTank_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel CRFuelTank_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel CRFuelTank_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x20
/* 0028 */ sw     $s0, 0x14($sp)
/* 002C */ or     $s0, $a0, $zero
/* 0030 */ sw     $ra, 0x1C($sp)
/* 0034 */ sw     $gp, 0x18($sp)
/* 0038 */ sw     $a1, 0x24($sp)
/* 003C */ sw     $a2, 0x28($sp)
/* 0040 */ lhu    $t6, 0xB0($s0)
/* 0044 */ or     $a0, $s0, $zero
/* 0048 */ ori    $t7, $t6, 0x4000
/* 004C */ sh     $t7, 0xB0($s0)
/* 0050 */ lw     $t9, GOT_func_8002674C($gp)
/* 0054 */ jalr   $t9
/* 0058 */ nop
/* 005C */ lw     $t8, 0x24($sp)
/* 0060 */ addiu  $at, $zero, 0xA
/* 0064 */ lw     $gp, 0x18($sp)
/* 0068 */ lh     $a2, 0x1A($t8)
/* 006C */ or     $a0, $s0, $zero
/* 0070 */ lw     $t9, GOT_func_80026128($gp)
/* 0074 */ div    $zero, $a2, $at
/* 0078 */ mflo   $a2
/* 007C */ addiu  $a1, $zero, 0x1D
/* 0080 */ jalr   $t9
/* 0084 */ or     $a3, $zero, $zero
/* 0088 */ lw     $t0, 0x24($sp)
/* 008C */ addiu  $at, $zero, -0x1
/* 0090 */ lw     $gp, 0x18($sp)
/* 0094 */ lh     $a0, 0x1E($t0)
/* 0098 */ beql   $a0, $at, .LEC
/* 009C */ lw     $ra, 0x1C($sp)
/* 00A0 */ lw     $t9, GOT_func_800147EC($gp)
/* 00A4 */ jalr   $t9
/* 00A8 */ nop
/* 00AC */ beqz   $v0, .LE8
/* 00B0 */ lw     $gp, 0x18($sp)
/* 00B4 */ lw     $t9, GOT_func_80026160($gp)
/* 00B8 */ or     $a0, $s0, $zero
/* 00BC */ jalr   $t9
/* 00C0 */ nop
/* 00C4 */ lw     $gp, 0x18($sp)
/* 00C8 */ or     $a0, $s0, $zero
/* 00CC */ lw     $t9, GOT_func_800267A4($gp)
/* 00D0 */ jalr   $t9
/* 00D4 */ nop
/* 00D8 */ lh     $t1, 0x6($s0)
/* 00DC */ lw     $gp, 0x18($sp)
/* 00E0 */ ori    $t2, $t1, 0x4000
/* 00E4 */ sh     $t2, 0x6($s0)
.LE8:
/* 00E8 */ lw     $ra, 0x1C($sp)
.LEC:
/* 00EC */ lw     $s0, 0x14($sp)
/* 00F0 */ addiu  $sp, $sp, 0x20
/* 00F4 */ jr     $ra
/* 00F8 */ nop

# export 1
glabel CRFuelTank_control
/* 00FC */ lui    $gp, 0x0
/* 0100 */ ori    $gp, $gp, 0x0
/* 0104 */ nop
/* 0108 */ lbu    $v0, 0x36($a0)
/* 010C */ slti   $at, $v0, 0xFF
/* 0110 */ beqz   $at, .L15C
/* 0114 */ nop
/* 0118 */ lw     $v1, GOT_D_8008C950($gp)
/* 011C */ lbu    $v1, 0x0($v1)
/* 0120 */ slt    $at, $v1, $v0
/* 0124 */ bnez   $at, .L13C
/* 0128 */ sll    $t8, $v1, 1
/* 012C */ lh     $t6, 0x6($a0)
/* 0130 */ ori    $t7, $t6, 0x4000
/* 0134 */ jr     $ra
/* 0138 */ sh     $t7, 0x6($a0)
.L13C:
/* 013C */ lw     $at, GOT_ro($gp)
/* 0140 */ subu   $t9, $v0, $t8
/* 0144 */ sb     $t9, 0x36($a0)
/* 0148 */ lwc1   $f4, 0x8($a0)
/* 014C */ lwc1   $f6, %lo(ro_0)($at)
/* 0150 */ sw     $zero, 0xE0($a0)
/* 0154 */ mul.s  $f8, $f4, $f6
/* 0158 */ swc1   $f8, 0x8($a0)
.L15C:
/* 015C */ jr     $ra
/* 0160 */ nop

# export 2
glabel CRFuelTank_update
/* 0164 */ lui    $gp, 0x0
/* 0168 */ ori    $gp, $gp, 0x0
/* 016C */ nop
/* 0170 */ addiu  $sp, $sp, -0x38
/* 0174 */ sw     $s0, 0x24($sp)
/* 0178 */ or     $s0, $a0, $zero
/* 017C */ sw     $ra, 0x2C($sp)
/* 0180 */ sw     $gp, 0x28($sp)
/* 0184 */ lw     $t6, 0x4C($s0)
/* 0188 */ lw     $v0, 0x54($s0)
/* 018C */ sw     $t6, 0x30($sp)
/* 0190 */ lw     $v1, 0x48($v0)
/* 0194 */ beql   $v1, $zero, .L248
/* 0198 */ lw     $ra, 0x2C($sp)
/* 019C */ lh     $t7, 0x46($v1)
/* 01A0 */ addiu  $at, $zero, 0x38C
/* 01A4 */ bnel   $t7, $at, .L248
/* 01A8 */ lw     $ra, 0x2C($sp)
/* 01AC */ lw     $t9, GOT_func_80026160($gp)
/* 01B0 */ or     $a0, $s0, $zero
/* 01B4 */ jalr   $t9
/* 01B8 */ nop
/* 01BC */ lw     $gp, 0x28($sp)
/* 01C0 */ or     $a0, $s0, $zero
/* 01C4 */ lw     $t9, GOT_func_800267A4($gp)
/* 01C8 */ jalr   $t9
/* 01CC */ nop
/* 01D0 */ lw     $gp, 0x28($sp)
/* 01D4 */ sw     $zero, 0x10($sp)
/* 01D8 */ sw     $zero, 0x14($sp)
/* 01DC */ lw     $t8, GOT_D_8008C9A4($gp)
/* 01E0 */ sw     $zero, 0x18($sp)
/* 01E4 */ or     $a0, $s0, $zero
/* 01E8 */ lw     $t8, 0x0($t8)
/* 01EC */ addiu  $a1, $zero, 0xB3C
/* 01F0 */ addiu  $a2, $zero, 0x7F
/* 01F4 */ lw     $t9, 0x0($t8)
/* 01F8 */ or     $a3, $zero, $zero
/* 01FC */ lw     $t9, 0xC($t9)  # D_8008C9A4[2]
/* 0200 */ jalr   $t9
/* 0204 */ nop
/* 0208 */ lw     $gp, 0x28($sp)
/* 020C */ addiu  $t0, $zero, 0xFA
/* 0210 */ addiu  $t1, $zero, 0x1
/* 0214 */ sb     $t0, 0x36($s0)
/* 0218 */ sw     $t1, 0xE0($s0)
/* 021C */ lw     $t2, 0x30($sp)
/* 0220 */ addiu  $at, $zero, -0x1
/* 0224 */ lh     $a0, 0x1E($t2)
/* 0228 */ beql   $a0, $at, .L248
/* 022C */ lw     $ra, 0x2C($sp)
/* 0230 */ lw     $t9, GOT_func_80014670($gp)
/* 0234 */ addiu  $a1, $zero, 0x1
/* 0238 */ jalr   $t9
/* 023C */ nop
/* 0240 */ lw     $gp, 0x28($sp)
/* 0244 */ lw     $ra, 0x2C($sp)
.L248:
/* 0248 */ lw     $s0, 0x24($sp)
/* 024C */ addiu  $sp, $sp, 0x38
/* 0250 */ jr     $ra
/* 0254 */ nop

# export 3
glabel CRFuelTank_print
/* 0258 */ sw     $a0, 0x0($sp)
/* 025C */ sw     $a1, 0x4($sp)
/* 0260 */ sw     $a2, 0x8($sp)
/* 0264 */ sw     $a3, 0xC($sp)
/* 0268 */ jr     $ra
/* 026C */ nop

# export 4
glabel CRFuelTank_free
/* 0270 */ sw     $a0, 0x0($sp)
/* 0274 */ sw     $a1, 0x4($sp)
/* 0278 */ jr     $ra
/* 027C */ nop

# export 5
glabel CRFuelTank_getModelFlags
/* 0280 */ sw     $a0, 0x0($sp)
/* 0284 */ or     $v0, $zero, $zero
/* 0288 */ jr     $ra
/* 028C */ nop

# export 6
glabel CRFuelTank_getStateSize
/* 0290 */ sw     $a0, 0x0($sp)
/* 0294 */ sw     $a1, 0x4($sp)
/* 0298 */ addiu  $v0, $zero, 0x4
/* 029C */ jr     $ra
/* 02A0 */ nop
/* 02A4 */ nop
/* 02A8 */ nop
/* 02AC */ nop

dll_rodata
ro_0:
    .word 0x3F8CCCCD  # 1.1f
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
