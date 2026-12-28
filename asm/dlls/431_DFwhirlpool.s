# DLL 431 (id 0x80DE): DFwhirlpool (objects: DFwhirlpool)
# text 0x370, rodata 0x10, data 0x0, bss 0x0
.include "dll.inc"

dll_header 7, 1, 0
dll_ctor   DFwhirlpool_ctor
dll_dtor   DFwhirlpool_dtor
dll_export DFwhirlpool_setup  # 0
dll_export DFwhirlpool_control  # 1
dll_export DFwhirlpool_update  # 2
dll_export DFwhirlpool_print  # 3
dll_export DFwhirlpool_free  # 4
dll_export DFwhirlpool_getModelFlags  # 5
dll_export DFwhirlpool_getStateSize  # 6
dll_header_end

dll_got
got_import func_800147EC, 0x10
got_import D_8008C9A4, 0x14
got_import D_8008C950, 0x18
got_import func_80035000, 0x1C
dll_gp_relocs
    .word DFwhirlpool_setup
    .word DFwhirlpool_control
    .word DFwhirlpool_print
dll_data_relocs
dll_got_end

dll_text

glabel DFwhirlpool_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel DFwhirlpool_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel DFwhirlpool_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x38
/* 0028 */ sw     $ra, 0x2C($sp)
/* 002C */ sw     $gp, 0x28($sp)
/* 0030 */ sw     $a0, 0x38($sp)
/* 0034 */ sw     $a1, 0x3C($sp)
/* 0038 */ sw     $a2, 0x40($sp)
/* 003C */ lw     $t6, 0x38($sp)
/* 0040 */ lw     $t9, GOT_func_800147EC($gp)
/* 0044 */ addiu  $a0, $zero, 0x106
/* 0048 */ lw     $t7, 0xB8($t6)
/* 004C */ jalr   $t9
/* 0050 */ sw     $t7, 0x34($sp)
/* 0054 */ lw     $gp, 0x28($sp)
/* 0058 */ beqz   $v0, .L88
/* 005C */ lw     $a0, 0x38($sp)
/* 0060 */ lw     $t9, 0x34($sp)
/* 0064 */ addiu  $t8, $zero, 0x2
/* 0068 */ lui    $at, 0x4264
/* 006C */ sb     $t8, 0x0($t9)
/* 0070 */ lwc1   $f4, 0x10($a0)
/* 0074 */ mtc1   $at, $f6
/* 0078 */ nop
/* 007C */ sub.s  $f8, $f4, $f6
/* 0080 */ b      .LC4
/* 0084 */ swc1   $f8, 0x10($a0)
.L88:
/* 0088 */ lw     $t0, GOT_D_8008C9A4($gp)
/* 008C */ sw     $zero, 0x10($sp)
/* 0090 */ sw     $zero, 0x14($sp)
/* 0094 */ lw     $t0, 0x0($t0)
/* 0098 */ sw     $zero, 0x18($sp)
/* 009C */ addiu  $a1, $zero, 0x779
/* 00A0 */ lw     $t1, 0x0($t0)
/* 00A4 */ addiu  $a2, $zero, 0x7F
/* 00A8 */ or     $a3, $zero, $zero
/* 00AC */ lw     $t9, 0xC($t1)  # D_8008C9A4[2]
/* 00B0 */ jalr   $t9
/* 00B4 */ nop
/* 00B8 */ lw     $t2, 0x34($sp)
/* 00BC */ lw     $gp, 0x28($sp)
/* 00C0 */ sw     $v0, 0x4($t2)
.LC4:
/* 00C4 */ lw     $ra, 0x2C($sp)
/* 00C8 */ addiu  $sp, $sp, 0x38
/* 00CC */ jr     $ra
/* 00D0 */ nop

# export 1
glabel DFwhirlpool_control
/* 00D4 */ lui    $gp, 0x0
/* 00D8 */ ori    $gp, $gp, 0x0
/* 00DC */ nop
/* 00E0 */ addiu  $sp, $sp, -0x38
/* 00E4 */ sw     $s1, 0x2C($sp)
/* 00E8 */ or     $s1, $a0, $zero
/* 00EC */ sw     $ra, 0x34($sp)
/* 00F0 */ sw     $gp, 0x30($sp)
/* 00F4 */ sw     $s0, 0x28($sp)
/* 00F8 */ lw     $s0, 0xB8($s1)
/* 00FC */ addiu  $at, $zero, 0x1
/* 0100 */ lbu    $v0, 0x0($s0)
/* 0104 */ beqz   $v0, .L124
/* 0108 */ nop
/* 010C */ beq    $v0, $at, .L1C4
/* 0110 */ addiu  $at, $zero, 0x2
/* 0114 */ beql   $v0, $at, .L278
/* 0118 */ lh     $v0, 0x2($s0)
/* 011C */ b      .L2C4
/* 0120 */ lw     $ra, 0x34($sp)
.L124:
/* 0124 */ lw     $v1, GOT_D_8008C950($gp)
/* 0128 */ lh     $t6, 0x0($s1)
/* 012C */ addiu  $a0, $zero, 0x105
/* 0130 */ lbu    $t7, 0x0($v1)
/* 0134 */ sll    $t8, $t7, 4
/* 0138 */ subu   $t8, $t8, $t7
/* 013C */ sll    $t8, $t8, 1
/* 0140 */ subu   $t9, $t6, $t8
/* 0144 */ sh     $t9, 0x0($s1)
/* 0148 */ lw     $t9, GOT_func_800147EC($gp)
/* 014C */ jalr   $t9
/* 0150 */ nop
/* 0154 */ beqz   $v0, .L2C0
/* 0158 */ lw     $gp, 0x30($sp)
/* 015C */ lw     $t1, GOT_D_8008C9A4($gp)
/* 0160 */ addiu  $t0, $zero, 0x1
/* 0164 */ sb     $t0, 0x0($s0)
/* 0168 */ lw     $t1, 0x0($t1)
/* 016C */ lw     $a0, 0x4($s0)
/* 0170 */ lw     $t2, 0x0($t1)
/* 0174 */ lw     $t9, 0x1C($t2)  # D_8008C9A4[6]
/* 0178 */ jalr   $t9
/* 017C */ nop
/* 0180 */ lw     $gp, 0x30($sp)
/* 0184 */ sw     $zero, 0x10($sp)
/* 0188 */ sw     $zero, 0x14($sp)
/* 018C */ lw     $t3, GOT_D_8008C9A4($gp)
/* 0190 */ sw     $zero, 0x18($sp)
/* 0194 */ or     $a0, $s1, $zero
/* 0198 */ lw     $t3, 0x0($t3)
/* 019C */ addiu  $a1, $zero, 0x77A
/* 01A0 */ addiu  $a2, $zero, 0x7F
/* 01A4 */ lw     $t4, 0x0($t3)
/* 01A8 */ or     $a3, $zero, $zero
/* 01AC */ lw     $t9, 0xC($t4)  # D_8008C9A4[2]
/* 01B0 */ jalr   $t9
/* 01B4 */ nop
/* 01B8 */ lw     $gp, 0x30($sp)
/* 01BC */ b      .L2C0
/* 01C0 */ sw     $v0, 0x4($s0)
.L1C4:
/* 01C4 */ lw     $v1, GOT_D_8008C950($gp)
/* 01C8 */ lh     $t5, 0x2($s0)
/* 01CC */ lh     $t0, 0x0($s1)
/* 01D0 */ lbu    $t6, 0x0($v1)
/* 01D4 */ addiu  $t7, $t5, 0x1E
/* 01D8 */ lw     $at, GOT_ro($gp)
/* 01DC */ multu  $t7, $t6
/* 01E0 */ mflo   $t8
/* 01E4 */ subu   $t1, $t0, $t8
/* 01E8 */ sh     $t1, 0x0($s1)
/* 01EC */ lh     $t2, 0x2($s0)
/* 01F0 */ lbu    $t3, 0x0($v1)
/* 01F4 */ addu   $t4, $t2, $t3
/* 01F8 */ sh     $t4, 0x2($s0)
/* 01FC */ lbu    $t9, 0x0($v1)
/* 0200 */ lwc1   $f4, %lo(ro_0)($at)
/* 0204 */ lui    $at, 0x4F80
/* 0208 */ mtc1   $t9, $f6
/* 020C */ bgez   $t9, .L220
/* 0210 */ cvt.s.w $f8, $f6
/* 0214 */ mtc1   $at, $f10
/* 0218 */ nop
/* 021C */ add.s  $f8, $f8, $f10
.L220:
/* 0220 */ mul.s  $f16, $f4, $f8
/* 0224 */ lwc1   $f18, 0x10($s1)
/* 0228 */ sub.s  $f6, $f18, $f16
/* 022C */ swc1   $f6, 0x10($s1)
/* 0230 */ lh     $t5, 0x2($s0)
/* 0234 */ slti   $at, $t5, 0x12D
/* 0238 */ bnel   $at, $zero, .L2C4
/* 023C */ lw     $ra, 0x34($sp)
/* 0240 */ lw     $t7, GOT_D_8008C9A4($gp)
/* 0244 */ lw     $a0, 0x4($s0)
/* 0248 */ lw     $t7, 0x0($t7)
/* 024C */ lw     $t6, 0x0($t7)
/* 0250 */ lw     $t9, 0x1C($t6)  # D_8008C9A4[6]
/* 0254 */ jalr   $t9
/* 0258 */ nop
/* 025C */ lw     $gp, 0x30($sp)
/* 0260 */ addiu  $t0, $zero, 0x2
/* 0264 */ addiu  $t8, $zero, 0x140
/* 0268 */ sb     $t0, 0x0($s0)
/* 026C */ b      .L2C0
/* 0270 */ sh     $t8, 0x2($s0)
/* 0274 */ lh     $v0, 0x2($s0)
.L278:
/* 0278 */ blezl  $v0, .L29C
/* 027C */ sh     $zero, 0x2($s0)
/* 0280 */ lw     $v1, GOT_D_8008C950($gp)
/* 0284 */ lbu    $t1, 0x0($v1)
/* 0288 */ sll    $t2, $t1, 1
/* 028C */ subu   $t3, $v0, $t2
/* 0290 */ b      .L2A0
/* 0294 */ sh     $t3, 0x2($s0)
/* 0298 */ sh     $zero, 0x2($s0)
.L29C:
/* 029C */ lw     $v1, GOT_D_8008C950($gp)
.L2A0:
/* 02A0 */ lh     $t4, 0x2($s0)
/* 02A4 */ lbu    $t7, 0x0($v1)
/* 02A8 */ lh     $t9, 0x0($s1)
/* 02AC */ addiu  $t5, $t4, 0xA
/* 02B0 */ multu  $t5, $t7
/* 02B4 */ mflo   $t6
/* 02B8 */ subu   $t0, $t9, $t6
/* 02BC */ sh     $t0, 0x0($s1)
.L2C0:
/* 02C0 */ lw     $ra, 0x34($sp)
.L2C4:
/* 02C4 */ lw     $s0, 0x28($sp)
/* 02C8 */ lw     $s1, 0x2C($sp)
/* 02CC */ jr     $ra
/* 02D0 */ addiu  $sp, $sp, 0x38

# export 2
glabel DFwhirlpool_update
/* 02D4 */ sw     $a0, 0x0($sp)
/* 02D8 */ jr     $ra
/* 02DC */ nop

# export 3
glabel DFwhirlpool_print
/* 02E0 */ lui    $gp, 0x0
/* 02E4 */ ori    $gp, $gp, 0x0
/* 02E8 */ nop
/* 02EC */ addiu  $sp, $sp, -0x28
/* 02F0 */ sw     $ra, 0x24($sp)
/* 02F4 */ sw     $gp, 0x20($sp)
/* 02F8 */ lb     $t6, 0x3F($sp)
/* 02FC */ lw     $t7, 0x38($sp)
/* 0300 */ lui    $at, 0x3F80
/* 0304 */ beql   $t6, $zero, .L328
/* 0308 */ lw     $ra, 0x24($sp)
/* 030C */ lw     $t9, GOT_func_80035000($gp)
/* 0310 */ mtc1   $at, $f18
/* 0314 */ sw     $t7, 0x10($sp)
/* 0318 */ jalr   $t9
/* 031C */ swc1   $f18, 0x14($sp)
/* 0320 */ lw     $gp, 0x20($sp)
/* 0324 */ lw     $ra, 0x24($sp)
.L328:
/* 0328 */ addiu  $sp, $sp, 0x28
/* 032C */ jr     $ra
/* 0330 */ nop

# export 4
glabel DFwhirlpool_free
/* 0334 */ sw     $a0, 0x0($sp)
/* 0338 */ sw     $a1, 0x4($sp)
/* 033C */ jr     $ra
/* 0340 */ nop

# export 5
glabel DFwhirlpool_getModelFlags
/* 0344 */ sw     $a0, 0x0($sp)
/* 0348 */ or     $v0, $zero, $zero
/* 034C */ jr     $ra
/* 0350 */ nop

# export 6
glabel DFwhirlpool_getStateSize
/* 0354 */ sw     $a0, 0x0($sp)
/* 0358 */ sw     $a1, 0x4($sp)
/* 035C */ addiu  $v0, $zero, 0x8
/* 0360 */ jr     $ra
/* 0364 */ nop
/* 0368 */ nop
/* 036C */ nop

dll_rodata
ro_0:
    .word 0x3E4CCCCD  # 0.2f
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
