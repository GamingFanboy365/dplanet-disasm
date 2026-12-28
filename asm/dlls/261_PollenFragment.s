# DLL 261 (id 0x8034): PollenFragment (objects: PollenFragment)
# text 0x3C0, rodata 0x10, data 0x0, bss 0x0
.include "dll.inc"

dll_header 7, 1, 0
dll_ctor   PollenFragment_ctor
dll_dtor   PollenFragment_dtor
dll_export PollenFragment_setup  # 0
dll_export PollenFragment_control  # 1
dll_export PollenFragment_update  # 2
dll_export PollenFragment_print  # 3
dll_export PollenFragment_free  # 4
dll_export PollenFragment_getModelFlags  # 5
dll_export PollenFragment_getStateSize  # 6
dll_header_end

dll_got
got_import func_800267A4, 0x10
got_import func_800155C4, 0x14
got_import D_8008C9A4, 0x18
got_import D_8008C950, 0x1C
got_import func_80022338, 0x20
got_import D_8008C958, 0x24
got_import func_800239C0, 0x28
got_import func_80026128, 0x2C
got_import func_80026940, 0x30
got_import func_8002674C, 0x34
got_import D_8008C9C4, 0x38
got_import func_80035000, 0x3C
got_import func_800013D0, 0x40
dll_gp_relocs
    .word PollenFragment_setup
    .word PollenFragment_control
    .word PollenFragment_print
    .word PollenFragment_free
dll_data_relocs
dll_got_end

dll_text

glabel PollenFragment_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel PollenFragment_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel PollenFragment_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x38
/* 0028 */ sw     $ra, 0x2C($sp)
/* 002C */ sw     $gp, 0x28($sp)
/* 0030 */ sw     $a1, 0x3C($sp)
/* 0034 */ sw     $a2, 0x40($sp)
/* 0038 */ lw     $t9, GOT_func_800267A4($gp)
/* 003C */ lw     $t6, 0xB8($a0)
/* 0040 */ sw     $a0, 0x38($sp)
/* 0044 */ jalr   $t9
/* 0048 */ sw     $t6, 0x34($sp)
/* 004C */ lw     $gp, 0x28($sp)
/* 0050 */ addiu  $a0, $zero, 0xB4
/* 0054 */ addiu  $a1, $zero, 0x12C
/* 0058 */ lw     $t9, GOT_func_800155C4($gp)
/* 005C */ jalr   $t9
/* 0060 */ nop
/* 0064 */ lw     $gp, 0x28($sp)
/* 0068 */ lw     $t7, 0x34($sp)
/* 006C */ addiu  $a1, $zero, 0xB02
/* 0070 */ lw     $t8, GOT_D_8008C9A4($gp)
/* 0074 */ sw     $v0, 0x0($t7)
/* 0078 */ sw     $zero, 0x18($sp)
/* 007C */ lw     $t8, 0x0($t8)
/* 0080 */ sw     $zero, 0x14($sp)
/* 0084 */ sw     $zero, 0x10($sp)
/* 0088 */ lw     $t9, 0x0($t8)
/* 008C */ lw     $a0, 0x38($sp)
/* 0090 */ addiu  $a2, $zero, 0x7F
/* 0094 */ lw     $t9, 0xC($t9)  # D_8008C9A4[2]
/* 0098 */ or     $a3, $zero, $zero
/* 009C */ jalr   $t9
/* 00A0 */ nop
/* 00A4 */ lw     $gp, 0x28($sp)
/* 00A8 */ sw     $zero, 0x10($sp)
/* 00AC */ sw     $zero, 0x14($sp)
/* 00B0 */ lw     $t0, GOT_D_8008C9A4($gp)
/* 00B4 */ sw     $zero, 0x18($sp)
/* 00B8 */ lw     $a3, 0x34($sp)
/* 00BC */ lw     $t0, 0x0($t0)
/* 00C0 */ lw     $a0, 0x38($sp)
/* 00C4 */ addiu  $a1, $zero, 0xB03
/* 00C8 */ lw     $t1, 0x0($t0)
/* 00CC */ addiu  $a2, $zero, 0x7F
/* 00D0 */ addiu  $a3, $a3, 0x4
/* 00D4 */ lw     $t9, 0xC($t1)  # D_8008C9A4[2]
/* 00D8 */ jalr   $t9
/* 00DC */ nop
/* 00E0 */ lw     $gp, 0x28($sp)
/* 00E4 */ lw     $ra, 0x2C($sp)
/* 00E8 */ addiu  $sp, $sp, 0x38
/* 00EC */ jr     $ra
/* 00F0 */ nop

# export 1
glabel PollenFragment_control
/* 00F4 */ lui    $gp, 0x0
/* 00F8 */ ori    $gp, $gp, 0x0
/* 00FC */ nop
/* 0100 */ addiu  $sp, $sp, -0x28
/* 0104 */ sw     $s0, 0x1C($sp)
/* 0108 */ or     $s0, $a0, $zero
/* 010C */ sw     $ra, 0x24($sp)
/* 0110 */ sw     $gp, 0x20($sp)
/* 0114 */ lw     $a2, GOT_D_8008C950($gp)
/* 0118 */ lw     $v0, 0xB8($s0)
/* 011C */ lbu    $a1, 0x0($a2)
/* 0120 */ lw     $v1, 0x0($v0)
/* 0124 */ sltu   $at, $v1, $a1
/* 0128 */ bnez   $at, .L138
/* 012C */ subu   $t6, $v1, $a1
/* 0130 */ b      .L178
/* 0134 */ sw     $t6, 0x0($v0)
.L138:
/* 0138 */ sw     $zero, 0x0($v0)
/* 013C */ lbu    $a0, 0x0($a2)
/* 0140 */ lbu    $v1, 0x36($s0)
/* 0144 */ sll    $t7, $a0, 2
/* 0148 */ slt    $at, $v1, $t7
/* 014C */ bnez   $at, .L15C
/* 0150 */ subu   $t8, $v1, $t7
/* 0154 */ b      .L178
/* 0158 */ sb     $t8, 0x36($s0)
.L15C:
/* 015C */ sb     $zero, 0x36($s0)
/* 0160 */ lw     $t9, GOT_func_80022338($gp)
/* 0164 */ or     $a0, $s0, $zero
/* 0168 */ jalr   $t9
/* 016C */ nop
/* 0170 */ b      .L2DC
/* 0174 */ lw     $gp, 0x20($sp)
.L178:
/* 0178 */ lw     $at, GOT_ro($gp)
/* 017C */ lwc1   $f4, 0x24($s0)
/* 0180 */ lwc1   $f8, 0x2C($s0)
/* 0184 */ lwc1   $f0, %lo(ro_0)($at)
/* 0188 */ lwc1   $f16, 0x28($s0)
/* 018C */ lw     $at, GOT_ro($gp)
/* 0190 */ mul.s  $f6, $f4, $f0
/* 0194 */ lw     $t1, GOT_D_8008C9A4($gp)
/* 0198 */ lbu    $a1, 0x36($s0)
/* 019C */ mul.s  $f10, $f8, $f0
/* 01A0 */ nop
/* 01A4 */ mul.s  $f18, $f16, $f0
/* 01A8 */ swc1   $f6, 0x24($s0)
/* 01AC */ swc1   $f10, 0x2C($s0)
/* 01B0 */ swc1   $f18, 0x28($s0)
/* 01B4 */ lwc1   $f4, %lo(ro_4)($at)
/* 01B8 */ lw     $at, GOT_D_8008C958($gp)
/* 01BC */ lwc1   $f10, 0x28($s0)
/* 01C0 */ lwc1   $f6, 0x0($at)
/* 01C4 */ mul.s  $f8, $f4, $f6
/* 01C8 */ add.s  $f16, $f10, $f8
/* 01CC */ swc1   $f16, 0x28($s0)
/* 01D0 */ lw     $t1, 0x0($t1)
/* 01D4 */ lw     $a0, 0x4($v0)
/* 01D8 */ bgez   $a1, .L1E8
/* 01DC */ sra    $t9, $a1, 1
/* 01E0 */ addiu  $at, $a1, 0x1
/* 01E4 */ sra    $t9, $at, 1
.L1E8:
/* 01E8 */ lw     $t2, 0x0($t1)
/* 01EC */ andi   $a1, $t9, 0xFF
/* 01F0 */ lw     $t9, 0x14($t2)  # D_8008C9A4[4]
/* 01F4 */ jalr   $t9
/* 01F8 */ nop
/* 01FC */ lw     $gp, 0x20($sp)
/* 0200 */ lwc1   $f18, 0x24($s0)
/* 0204 */ lwc1   $f6, 0x28($s0)
/* 0208 */ lw     $at, GOT_D_8008C958($gp)
/* 020C */ lwc1   $f8, 0x2C($s0)
/* 0210 */ lw     $t9, GOT_func_800239C0($gp)
/* 0214 */ lwc1   $f0, 0x0($at)
/* 0218 */ or     $a0, $s0, $zero
/* 021C */ mul.s  $f4, $f18, $f0
/* 0220 */ nop
/* 0224 */ mul.s  $f10, $f6, $f0
/* 0228 */ nop
/* 022C */ mul.s  $f16, $f8, $f0
/* 0230 */ mfc1   $a1, $f4
/* 0234 */ mfc1   $a2, $f10
/* 0238 */ mfc1   $a3, $f16
/* 023C */ jalr   $t9
/* 0240 */ nop
/* 0244 */ lw     $gp, 0x20($sp)
/* 0248 */ or     $a0, $s0, $zero
/* 024C */ addiu  $a1, $zero, 0x15
/* 0250 */ lw     $t9, GOT_func_80026128($gp)
/* 0254 */ addiu  $a2, $zero, 0x1
/* 0258 */ or     $a3, $zero, $zero
/* 025C */ jalr   $t9
/* 0260 */ nop
/* 0264 */ lw     $gp, 0x20($sp)
/* 0268 */ or     $a0, $s0, $zero
/* 026C */ addiu  $a1, $zero, 0x7
/* 0270 */ lw     $t9, GOT_func_80026940($gp)
/* 0274 */ jalr   $t9
/* 0278 */ nop
/* 027C */ lw     $gp, 0x20($sp)
/* 0280 */ or     $a0, $s0, $zero
/* 0284 */ lw     $t9, GOT_func_8002674C($gp)
/* 0288 */ jalr   $t9
/* 028C */ nop
/* 0290 */ lbu    $t3, 0x36($s0)
/* 0294 */ addiu  $at, $zero, 0xFF
/* 0298 */ lw     $gp, 0x20($sp)
/* 029C */ bnel   $t3, $at, .L2E0
/* 02A0 */ lw     $ra, 0x24($sp)
/* 02A4 */ lw     $t5, GOT_D_8008C9C4($gp)
/* 02A8 */ addiu  $t4, $zero, -0x1
/* 02AC */ sw     $t4, 0x10($sp)
/* 02B0 */ lw     $t5, 0x0($t5)
/* 02B4 */ sw     $zero, 0x14($sp)
/* 02B8 */ or     $a0, $s0, $zero
/* 02BC */ lw     $t6, 0x0($t5)
/* 02C0 */ addiu  $a1, $zero, 0x4BA
/* 02C4 */ or     $a2, $zero, $zero
/* 02C8 */ lw     $t9, 0x8($t6)  # D_8008C9C4[1]
/* 02CC */ addiu  $a3, $zero, 0x1
/* 02D0 */ jalr   $t9
/* 02D4 */ nop
/* 02D8 */ lw     $gp, 0x20($sp)
.L2DC:
/* 02DC */ lw     $ra, 0x24($sp)
.L2E0:
/* 02E0 */ lw     $s0, 0x1C($sp)
/* 02E4 */ addiu  $sp, $sp, 0x28
/* 02E8 */ jr     $ra
/* 02EC */ nop

# export 2
glabel PollenFragment_update
/* 02F0 */ sw     $a0, 0x0($sp)
/* 02F4 */ jr     $ra
/* 02F8 */ nop

# export 3
glabel PollenFragment_print
/* 02FC */ lui    $gp, 0x0
/* 0300 */ ori    $gp, $gp, 0x0
/* 0304 */ nop
/* 0308 */ addiu  $sp, $sp, -0x28
/* 030C */ sw     $ra, 0x24($sp)
/* 0310 */ sw     $gp, 0x20($sp)
/* 0314 */ lb     $t6, 0x3F($sp)
/* 0318 */ lw     $t7, 0x38($sp)
/* 031C */ lui    $at, 0x3F80
/* 0320 */ beql   $t6, $zero, .L344
/* 0324 */ lw     $ra, 0x24($sp)
/* 0328 */ lw     $t9, GOT_func_80035000($gp)
/* 032C */ mtc1   $at, $f18
/* 0330 */ sw     $t7, 0x10($sp)
/* 0334 */ jalr   $t9
/* 0338 */ swc1   $f18, 0x14($sp)
/* 033C */ lw     $gp, 0x20($sp)
/* 0340 */ lw     $ra, 0x24($sp)
.L344:
/* 0344 */ addiu  $sp, $sp, 0x28
/* 0348 */ jr     $ra
/* 034C */ nop

# export 4
glabel PollenFragment_free
/* 0350 */ lui    $gp, 0x0
/* 0354 */ ori    $gp, $gp, 0x0
/* 0358 */ nop
/* 035C */ addiu  $sp, $sp, -0x20
/* 0360 */ sw     $ra, 0x1C($sp)
/* 0364 */ sw     $gp, 0x18($sp)
/* 0368 */ sw     $a0, 0x20($sp)
/* 036C */ sw     $a1, 0x24($sp)
/* 0370 */ lw     $t9, GOT_func_800013D0($gp)
/* 0374 */ jalr   $t9
/* 0378 */ nop
/* 037C */ lw     $gp, 0x18($sp)
/* 0380 */ lw     $ra, 0x1C($sp)
/* 0384 */ addiu  $sp, $sp, 0x20
/* 0388 */ jr     $ra
/* 038C */ nop

# export 5
glabel PollenFragment_getModelFlags
/* 0390 */ sw     $a0, 0x0($sp)
/* 0394 */ or     $v0, $zero, $zero
/* 0398 */ jr     $ra
/* 039C */ nop

# export 6
glabel PollenFragment_getStateSize
/* 03A0 */ sw     $a0, 0x0($sp)
/* 03A4 */ sw     $a1, 0x4($sp)
/* 03A8 */ addiu  $v0, $zero, 0x8
/* 03AC */ jr     $ra
/* 03B0 */ nop
/* 03B4 */ nop
/* 03B8 */ nop
/* 03BC */ nop

dll_rodata
ro_0:
    .word 0x3F733333  # 0.95f
ro_4:
    .word 0x3A83126F  # 0.001f
    .word 0x00000000
    .word 0x00000000
