# DLL 345 (id 0x8088): WaterFallSpray (objects: WaterFallSpray)
# text 0x390, rodata 0x0, data 0x0, bss 0x0
.include "dll.inc"

dll_header 7, 1, 0
dll_ctor   WaterFallSpray_ctor
dll_dtor   WaterFallSpray_dtor
dll_export WaterFallSpray_setup  # 0
dll_export WaterFallSpray_control  # 1
dll_export WaterFallSpray_update  # 2
dll_export WaterFallSpray_print  # 3
dll_export WaterFallSpray_free  # 4
dll_export WaterFallSpray_getModelFlags  # 5
dll_export WaterFallSpray_getStateSize  # 6
dll_header_end

dll_got
got_import func_80023914, 0x10
got_import sqrtf, 0x14
got_import D_8008C9C4, 0x18
got_import func_800155C4, 0x1C
got_import D_8008C950, 0x20
got_import D_8008C9B4, 0x24
dll_gp_relocs
    .word WaterFallSpray_control
    .word WaterFallSpray_free
dll_data_relocs
dll_got_end

dll_text

glabel WaterFallSpray_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel WaterFallSpray_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel WaterFallSpray_setup
/* 0018 */ sw     $a2, 0x8($sp)
/* 001C */ lb     $t6, 0x1A($a1)
/* 0020 */ lhu    $t2, 0xB0($a0)
/* 0024 */ sll    $t7, $t6, 8
/* 0028 */ sh     $t7, 0x4($a0)
/* 002C */ lb     $t8, 0x1B($a1)
/* 0030 */ ori    $t3, $t2, 0x2000
/* 0034 */ sll    $t9, $t8, 8
/* 0038 */ sh     $t9, 0x2($a0)
/* 003C */ lb     $t0, 0x1C($a1)
/* 0040 */ sw     $zero, 0xDC($a0)
/* 0044 */ sh     $t3, 0xB0($a0)
/* 0048 */ sll    $t1, $t0, 8
/* 004C */ sh     $t1, 0x0($a0)
/* 0050 */ jr     $ra
/* 0054 */ nop

# export 1
glabel WaterFallSpray_control
/* 0058 */ lui    $gp, 0x0
/* 005C */ ori    $gp, $gp, 0x0
/* 0060 */ nop
/* 0064 */ addiu  $sp, $sp, -0x70
/* 0068 */ sw     $s3, 0x28($sp)
/* 006C */ or     $s3, $a0, $zero
/* 0070 */ sw     $ra, 0x34($sp)
/* 0074 */ sw     $gp, 0x30($sp)
/* 0078 */ sw     $s4, 0x2C($sp)
/* 007C */ sw     $s2, 0x24($sp)
/* 0080 */ sw     $s1, 0x20($sp)
/* 0084 */ sw     $s0, 0x1C($sp)
/* 0088 */ lw     $t9, GOT_func_80023914($gp)
/* 008C */ lw     $s0, 0x4C($s3)
/* 0090 */ jalr   $t9
/* 0094 */ nop
/* 0098 */ lw     $gp, 0x30($sp)
/* 009C */ beqz   $v0, .L2E0
/* 00A0 */ or     $v1, $v0, $zero
/* 00A4 */ lw     $v0, 0xDC($s3)
/* 00A8 */ bgtz   $v0, .L2C8
/* 00AC */ nop
/* 00B0 */ lwc1   $f4, 0x18($s3)
/* 00B4 */ lwc1   $f6, 0x18($v1)
/* 00B8 */ lwc1   $f8, 0x1C($s3)
/* 00BC */ lwc1   $f10, 0x1C($v1)
/* 00C0 */ sub.s  $f0, $f4, $f6
/* 00C4 */ lwc1   $f16, 0x20($s3)
/* 00C8 */ lwc1   $f18, 0x20($v1)
/* 00CC */ sub.s  $f2, $f8, $f10
/* 00D0 */ mul.s  $f4, $f0, $f0
/* 00D4 */ lw     $t9, GOT_sqrtf($gp)
/* 00D8 */ sub.s  $f14, $f16, $f18
/* 00DC */ mul.s  $f6, $f2, $f2
/* 00E0 */ add.s  $f8, $f4, $f6
/* 00E4 */ mul.s  $f10, $f14, $f14
/* 00E8 */ jalr   $t9
/* 00EC */ add.s  $f12, $f8, $f10
/* 00F0 */ lbu    $v0, 0x20($s0)
/* 00F4 */ lw     $gp, 0x30($sp)
/* 00F8 */ sll    $t6, $v0, 4
/* 00FC */ mtc1   $t6, $f16
/* 0100 */ nop
/* 0104 */ cvt.s.w $f18, $f16
/* 0108 */ c.le.s $f0, $f18
/* 010C */ nop
/* 0110 */ bc1tl  .L124
/* 0114 */ lbu    $t7, 0x24($s0)
/* 0118 */ bnel   $v0, $zero, .L2BC
/* 011C */ lbu    $t8, 0x24($s0)
/* 0120 */ lbu    $t7, 0x24($s0)
.L124:
/* 0124 */ or     $s4, $zero, $zero
/* 0128 */ addiu  $s1, $sp, 0x40
/* 012C */ blezl  $t7, .L2BC
/* 0130 */ lbu    $t8, 0x24($s0)
/* 0134 */ lw     $s2, GOT_D_8008C9C4($gp)
.L138:
/* 0138 */ lw     $t9, GOT_func_800155C4($gp)
/* 013C */ lbu    $a1, 0x1D($s0)
/* 0140 */ jalr   $t9
/* 0144 */ negu   $a0, $a1
/* 0148 */ mtc1   $v0, $f4
/* 014C */ lw     $gp, 0x30($sp)
/* 0150 */ cvt.s.w $f6, $f4
/* 0154 */ lw     $t9, GOT_func_800155C4($gp)
/* 0158 */ swc1   $f6, 0x4C($sp)
/* 015C */ lbu    $a1, 0x1F($s0)
/* 0160 */ jalr   $t9
/* 0164 */ negu   $a0, $a1
/* 0168 */ mtc1   $v0, $f8
/* 016C */ lw     $gp, 0x30($sp)
/* 0170 */ cvt.s.w $f10, $f8
/* 0174 */ lw     $t9, GOT_func_800155C4($gp)
/* 0178 */ swc1   $f10, 0x50($sp)
/* 017C */ lbu    $a1, 0x1E($s0)
/* 0180 */ jalr   $t9
/* 0184 */ negu   $a0, $a1
/* 0188 */ mtc1   $v0, $f16
/* 018C */ lw     $gp, 0x30($sp)
/* 0190 */ cvt.s.w $f18, $f16
/* 0194 */ swc1   $f18, 0x54($sp)
/* 0198 */ lbu    $v1, 0x23($s0)
/* 019C */ andi   $t8, $v1, 0x1
/* 01A0 */ beql   $t8, $zero, .L1E4
/* 01A4 */ andi   $t2, $v1, 0x2
/* 01A8 */ lw     $t0, 0x0($s2)
/* 01AC */ addiu  $t9, $zero, -0x1
/* 01B0 */ sw     $t9, 0x10($sp)
/* 01B4 */ sw     $zero, 0x14($sp)
/* 01B8 */ lw     $t1, 0x0($t0)
/* 01BC */ or     $a0, $s3, $zero
/* 01C0 */ addiu  $a1, $zero, 0x320
/* 01C4 */ lw     $t9, 0x8($t1)  # D_8008C9C4[1]
/* 01C8 */ or     $a2, $s1, $zero
/* 01CC */ addiu  $a3, $zero, 0x4
/* 01D0 */ jalr   $t9
/* 01D4 */ nop
/* 01D8 */ lw     $gp, 0x30($sp)
/* 01DC */ lbu    $v1, 0x23($s0)
/* 01E0 */ andi   $t2, $v1, 0x2
.L1E4:
/* 01E4 */ beqz   $t2, .L220
/* 01E8 */ addiu  $t3, $zero, -0x1
/* 01EC */ lw     $t4, 0x0($s2)
/* 01F0 */ sw     $t3, 0x10($sp)
/* 01F4 */ sw     $zero, 0x14($sp)
/* 01F8 */ lw     $t5, 0x0($t4)
/* 01FC */ or     $a0, $s3, $zero
/* 0200 */ addiu  $a1, $zero, 0x321
/* 0204 */ lw     $t9, 0x8($t5)  # D_8008C9C4[1]
/* 0208 */ or     $a2, $s1, $zero
/* 020C */ addiu  $a3, $zero, 0x4
/* 0210 */ jalr   $t9
/* 0214 */ nop
/* 0218 */ lw     $gp, 0x30($sp)
/* 021C */ lbu    $v1, 0x23($s0)
.L220:
/* 0220 */ andi   $t6, $v1, 0x4
/* 0224 */ beqz   $t6, .L260
/* 0228 */ addiu  $t7, $zero, -0x1
/* 022C */ lw     $t8, 0x0($s2)
/* 0230 */ sw     $t7, 0x10($sp)
/* 0234 */ sw     $zero, 0x14($sp)
/* 0238 */ lw     $t0, 0x0($t8)
/* 023C */ or     $a0, $s3, $zero
/* 0240 */ addiu  $a1, $zero, 0x322
/* 0244 */ lw     $t9, 0x8($t0)  # D_8008C9C4[1]
/* 0248 */ or     $a2, $s1, $zero
/* 024C */ addiu  $a3, $zero, 0x4
/* 0250 */ jalr   $t9
/* 0254 */ nop
/* 0258 */ lw     $gp, 0x30($sp)
/* 025C */ lbu    $v1, 0x23($s0)
.L260:
/* 0260 */ andi   $t1, $v1, 0x8
/* 0264 */ beqz   $t1, .L29C
/* 0268 */ addiu  $t2, $zero, -0x1
/* 026C */ lw     $t3, 0x0($s2)
/* 0270 */ sw     $t2, 0x10($sp)
/* 0274 */ sw     $zero, 0x14($sp)
/* 0278 */ lw     $t4, 0x0($t3)
/* 027C */ or     $a0, $s3, $zero
/* 0280 */ addiu  $a1, $zero, 0x351
/* 0284 */ lw     $t9, 0x8($t4)  # D_8008C9C4[1]
/* 0288 */ or     $a2, $s1, $zero
/* 028C */ addiu  $a3, $zero, 0x4
/* 0290 */ jalr   $t9
/* 0294 */ nop
/* 0298 */ lw     $gp, 0x30($sp)
.L29C:
/* 029C */ lbu    $t7, 0x24($s0)
/* 02A0 */ addiu  $s4, $s4, 0x1
/* 02A4 */ sll    $t5, $s4, 16
/* 02A8 */ sra    $s4, $t5, 16
/* 02AC */ slt    $at, $s4, $t7
/* 02B0 */ bnez   $at, .L138
/* 02B4 */ nop
/* 02B8 */ lbu    $t8, 0x24($s0)
.L2BC:
/* 02BC */ negu   $t0, $t8
/* 02C0 */ b      .L2E0
/* 02C4 */ sw     $t0, 0xDC($s3)
.L2C8:
/* 02C8 */ blezl  $v0, .L2E4
/* 02CC */ lw     $ra, 0x34($sp)
/* 02D0 */ lw     $t1, GOT_D_8008C950($gp)
/* 02D4 */ lbu    $t1, 0x0($t1)
/* 02D8 */ subu   $t2, $v0, $t1
/* 02DC */ sw     $t2, 0xDC($s3)
.L2E0:
/* 02E0 */ lw     $ra, 0x34($sp)
.L2E4:
/* 02E4 */ lw     $s0, 0x1C($sp)
/* 02E8 */ lw     $s1, 0x20($sp)
/* 02EC */ lw     $s2, 0x24($sp)
/* 02F0 */ lw     $s3, 0x28($sp)
/* 02F4 */ lw     $s4, 0x2C($sp)
/* 02F8 */ jr     $ra
/* 02FC */ addiu  $sp, $sp, 0x70

# export 2
glabel WaterFallSpray_update
/* 0300 */ sw     $a0, 0x0($sp)
/* 0304 */ jr     $ra
/* 0308 */ nop

# export 3
glabel WaterFallSpray_print
/* 030C */ sw     $a0, 0x0($sp)
/* 0310 */ sw     $a1, 0x4($sp)
/* 0314 */ sw     $a2, 0x8($sp)
/* 0318 */ sw     $a3, 0xC($sp)
/* 031C */ jr     $ra
/* 0320 */ nop

# export 4
glabel WaterFallSpray_free
/* 0324 */ lui    $gp, 0x0
/* 0328 */ ori    $gp, $gp, 0x0
/* 032C */ nop
/* 0330 */ addiu  $sp, $sp, -0x20
/* 0334 */ sw     $ra, 0x1C($sp)
/* 0338 */ sw     $gp, 0x18($sp)
/* 033C */ sw     $a1, 0x24($sp)
/* 0340 */ lw     $t6, GOT_D_8008C9B4($gp)
/* 0344 */ lw     $t6, 0x0($t6)
/* 0348 */ lw     $t7, 0x0($t6)
/* 034C */ lw     $t9, 0x18($t7)  # D_8008C9B4[5]
/* 0350 */ jalr   $t9
/* 0354 */ nop
/* 0358 */ lw     $gp, 0x18($sp)
/* 035C */ lw     $ra, 0x1C($sp)
/* 0360 */ addiu  $sp, $sp, 0x20
/* 0364 */ jr     $ra
/* 0368 */ nop

# export 5
glabel WaterFallSpray_getModelFlags
/* 036C */ sw     $a0, 0x0($sp)
/* 0370 */ or     $v0, $zero, $zero
/* 0374 */ jr     $ra
/* 0378 */ nop

# export 6
glabel WaterFallSpray_getStateSize
/* 037C */ sw     $a0, 0x0($sp)
/* 0380 */ sw     $a1, 0x4($sp)
/* 0384 */ or     $v0, $zero, $zero
/* 0388 */ jr     $ra
/* 038C */ nop
