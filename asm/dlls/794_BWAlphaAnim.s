# DLL 794 (id 0x8249): BWAlphaAnim (objects: BWAlphaAnim)
# text 0x3E0, rodata 0x30, data 0x0, bss 0x0
.include "dll.inc"

dll_header 7, 1, 0
dll_ctor   BWAlphaAnim_ctor
dll_dtor   BWAlphaAnim_dtor
dll_export BWAlphaAnim_setup  # 0
dll_export BWAlphaAnim_control  # 1
dll_export BWAlphaAnim_update  # 2
dll_export BWAlphaAnim_print  # 3
dll_export BWAlphaAnim_free  # 4
dll_export BWAlphaAnim_getModelFlags  # 5
dll_export BWAlphaAnim_getStateSize  # 6
dll_header_end

dll_got
got_import trackFindBlock, 0x10
got_import trackGetBlockByIndex, 0x14
got_import blockCountVertices, 0x18
got_import trackGetBlockCorner, 0x1C
got_import D_8008C950, 0x20
got_import mathRnd, 0x24
dll_gp_relocs
    .word BWAlphaAnim_control
    .word BWAlphaAnim_flickerAlpha
dll_data_relocs
dll_got_end

dll_text

glabel BWAlphaAnim_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel BWAlphaAnim_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel BWAlphaAnim_setup
/* 0018 */ sw     $a0, 0x0($sp)
/* 001C */ sw     $a1, 0x4($sp)
/* 0020 */ sw     $a2, 0x8($sp)
/* 0024 */ jr     $ra
/* 0028 */ nop

# export 1
glabel BWAlphaAnim_control
/* 002C */ lui    $gp, 0x0
/* 0030 */ ori    $gp, $gp, 0x0
/* 0034 */ nop
/* 0038 */ addiu  $sp, $sp, -0x40
/* 003C */ sw     $s1, 0x24($sp)
/* 0040 */ or     $s1, $a0, $zero
/* 0044 */ sw     $ra, 0x2C($sp)
/* 0048 */ sw     $gp, 0x28($sp)
/* 004C */ sw     $s0, 0x20($sp)
/* 0050 */ lw     $t6, 0x4C($s1)
/* 0054 */ lw     $t9, GOT_trackFindBlock($gp)
/* 0058 */ sw     $t6, 0x3C($sp)
/* 005C */ lw     $s0, 0xB8($s1)
/* 0060 */ lw     $a2, 0x14($s1)
/* 0064 */ lwc1   $f14, 0x10($s1)
/* 0068 */ jalr   $t9
/* 006C */ lwc1   $f12, 0xC($s1)
/* 0070 */ lw     $gp, 0x28($sp)
/* 0074 */ or     $a0, $v0, $zero
/* 0078 */ lw     $t9, GOT_trackGetBlockByIndex($gp)
/* 007C */ jalr   $t9
/* 0080 */ nop
/* 0084 */ lw     $gp, 0x28($sp)
/* 0088 */ bnez   $v0, .L98
/* 008C */ sw     $v0, 0x34($sp)
/* 0090 */ b      .L164
/* 0094 */ sb     $zero, 0x22($s0)
.L98:
/* 0098 */ lh     $t7, 0x30($v0)
/* 009C */ andi   $t8, $t7, 0x8
/* 00A0 */ beql   $t8, $zero, .L168
/* 00A4 */ lw     $ra, 0x2C($sp)
/* 00A8 */ lw     $t9, 0x0($s0)
/* 00AC */ addiu  $t0, $zero, 0x1
/* 00B0 */ bnel   $t9, $zero, .L134
/* 00B4 */ lb     $t6, 0x20($s0)
/* 00B8 */ sb     $t0, 0x23($s0)
/* 00BC */ lw     $t1, 0x3C($sp)
/* 00C0 */ or     $a0, $s1, $zero
/* 00C4 */ lb     $t2, 0x1E($t1)
/* 00C8 */ sb     $t2, 0x20($s0)
/* 00CC */ lw     $t9, GOT_blockCountVertices($gp)
/* 00D0 */ andi   $a1, $t2, 0xFF
/* 00D4 */ jalr   $t9
/* 00D8 */ nop
/* 00DC */ lw     $gp, 0x28($sp)
/* 00E0 */ slti   $at, $v0, 0x65
/* 00E4 */ bnez   $at, .LF0
/* 00E8 */ sw     $v0, 0x0($s0)
/* 00EC */ sb     $zero, 0x20($s0)
.LF0:
/* 00F0 */ lw     $t3, 0x0($s0)
/* 00F4 */ addiu  $a3, $s0, 0x14
/* 00F8 */ addiu  $t5, $s0, 0x18
/* 00FC */ bnel   $t3, $zero, .L10C
/* 0100 */ lb     $t4, 0x20($s0)
/* 0104 */ sb     $zero, 0x20($s0)
/* 0108 */ lb     $t4, 0x20($s0)
.L10C:
/* 010C */ beql   $t4, $zero, .L168
/* 0110 */ lw     $ra, 0x2C($sp)
/* 0114 */ lw     $t9, GOT_trackGetBlockCorner($gp)
/* 0118 */ lwc1   $f12, 0xC($s1)
/* 011C */ lwc1   $f14, 0x10($s1)
/* 0120 */ lw     $a2, 0x14($s1)
/* 0124 */ jalr   $t9
/* 0128 */ sw     $t5, 0x10($sp)
/* 012C */ lw     $gp, 0x28($sp)
/* 0130 */ lb     $t6, 0x20($s0)
.L134:
/* 0134 */ or     $a0, $s1, $zero
/* 0138 */ or     $a1, $s0, $zero
/* 013C */ beqz   $t6, .L164
/* 0140 */ lw     $a2, 0x3C($sp)
/* 0144 */ lw     $t9, GOT_text($gp)
/* 0148 */ lb     $t7, 0x23($s0)
/* 014C */ lw     $a3, 0x34($sp)
/* 0150 */ addiu  $t9, $t9, %lo(BWAlphaAnim_flickerAlpha)
/* 0154 */ jalr   $t9
/* 0158 */ sw     $t7, 0x10($sp)
/* 015C */ lw     $gp, 0x28($sp)
/* 0160 */ sb     $zero, 0x23($s0)
.L164:
/* 0164 */ lw     $ra, 0x2C($sp)
.L168:
/* 0168 */ lw     $s0, 0x20($sp)
/* 016C */ lw     $s1, 0x24($sp)
/* 0170 */ jr     $ra
/* 0174 */ addiu  $sp, $sp, 0x40

# lets the opacity of the tagged points swing between 180 and 255
glabel BWAlphaAnim_flickerAlpha
/* 0178 */ lui    $gp, 0x0
/* 017C */ ori    $gp, $gp, 0x0
/* 0180 */ nop
/* 0184 */ addiu  $sp, $sp, -0x50
/* 0188 */ sw     $ra, 0x3C($sp)
/* 018C */ sw     $fp, 0x38($sp)
/* 0190 */ sw     $gp, 0x34($sp)
/* 0194 */ sw     $s7, 0x30($sp)
/* 0198 */ sw     $s6, 0x2C($sp)
/* 019C */ sw     $s5, 0x28($sp)
/* 01A0 */ sw     $s4, 0x24($sp)
/* 01A4 */ sw     $s3, 0x20($sp)
/* 01A8 */ sw     $s2, 0x1C($sp)
/* 01AC */ sw     $s1, 0x18($sp)
/* 01B0 */ sw     $s0, 0x14($sp)
/* 01B4 */ sw     $a0, 0x50($sp)
/* 01B8 */ sw     $a1, 0x54($sp)
/* 01BC */ sw     $a2, 0x58($sp)
/* 01C0 */ sw     $a3, 0x5C($sp)
/* 01C4 */ lw     $t6, 0x5C($sp)
/* 01C8 */ or     $s4, $zero, $zero
/* 01CC */ lw     $s7, 0x60($sp)
/* 01D0 */ lh     $v1, 0x30($t6)
/* 01D4 */ andi   $t7, $v1, 0x1
/* 01D8 */ sll    $t8, $t7, 2
/* 01DC */ addu   $t9, $t6, $t8
/* 01E0 */ lw     $t0, 0x20($t9)
/* 01E4 */ xori   $t1, $t7, 0x1
/* 01E8 */ sll    $t2, $t1, 2
/* 01EC */ addu   $t3, $t6, $t2
/* 01F0 */ sw     $t0, 0x44($sp)
/* 01F4 */ lw     $s6, 0x20($t3)
/* 01F8 */ sw     $zero, 0x40($sp)
/* 01FC */ lh     $v0, 0x36($t6)
/* 0200 */ lw     $a0, 0xC($t6)
/* 0204 */ blez   $v0, .L34C
/* 0208 */ or     $s5, $a0, $zero
/* 020C */ lw     $fp, GOT_D_8008C950($gp)
.L210:
/* 0210 */ lw     $t4, 0x54($sp)
/* 0214 */ lbu    $t7, 0x14($s5)
/* 0218 */ lb     $t5, 0x20($t4)
/* 021C */ bnel   $t5, $t7, .L338
/* 0220 */ lw     $t1, 0x40($sp)
/* 0224 */ lh     $s2, 0x4($s5)
/* 0228 */ lh     $t8, 0x1C($s5)
/* 022C */ slt    $at, $s2, $t8
/* 0230 */ beql   $at, $zero, .L338
/* 0234 */ lw     $t1, 0x40($sp)
/* 0238 */ lw     $t9, 0x44($sp)
/* 023C */ sll    $s3, $s2, 4
/* 0240 */ addu   $s0, $t4, $s4
/* 0244 */ addu   $s1, $t9, $s3
.L248:
/* 0248 */ beql   $s7, $zero, .L2B8
/* 024C */ lb     $v1, 0x25($s0)
/* 0250 */ lw     $t9, GOT_mathRnd($gp)
/* 0254 */ addiu  $a0, $zero, 0xB4
/* 0258 */ addiu  $a1, $zero, 0xFF
/* 025C */ jalr   $t9
/* 0260 */ nop
/* 0264 */ lw     $gp, 0x34($sp)
/* 0268 */ sb     $v0, 0xF($s1)
/* 026C */ addiu  $a0, $zero, 0x1
/* 0270 */ lw     $t9, GOT_mathRnd($gp)
/* 0274 */ addiu  $a1, $zero, 0x3
/* 0278 */ jalr   $t9
/* 027C */ nop
/* 0280 */ lw     $gp, 0x34($sp)
/* 0284 */ sb     $v0, 0x25($s0)
/* 0288 */ or     $a0, $zero, $zero
/* 028C */ lw     $t9, GOT_mathRnd($gp)
/* 0290 */ addiu  $a1, $zero, 0x1
/* 0294 */ jalr   $t9
/* 0298 */ nop
/* 029C */ beqz   $v0, .L30C
/* 02A0 */ lw     $gp, 0x34($sp)
/* 02A4 */ lb     $t0, 0x25($s0)
/* 02A8 */ negu   $t1, $t0
/* 02AC */ b      .L30C
/* 02B0 */ sb     $t1, 0x25($s0)
/* 02B4 */ lb     $v1, 0x25($s0)
.L2B8:
/* 02B8 */ lbu    $t3, 0x0($fp)
/* 02BC */ addu   $t2, $s6, $s3
/* 02C0 */ lbu    $v0, 0xF($t2)
/* 02C4 */ multu  $v1, $t3
/* 02C8 */ addiu  $t5, $zero, 0x1FE
/* 02CC */ negu   $t7, $v1
/* 02D0 */ mflo   $t6
/* 02D4 */ addu   $v0, $v0, $t6
/* 02D8 */ slti   $at, $v0, 0x100
/* 02DC */ bnel   $at, $zero, .L2F4
/* 02E0 */ slti   $at, $v0, 0xB4
/* 02E4 */ subu   $v0, $t5, $v0
/* 02E8 */ b      .L308
/* 02EC */ sb     $t7, 0x25($s0)
/* 02F0 */ slti   $at, $v0, 0xB4
.L2F4:
/* 02F4 */ beqz   $at, .L308
/* 02F8 */ addiu  $t8, $zero, 0x168
/* 02FC */ negu   $t9, $v1
/* 0300 */ subu   $v0, $t8, $v0
/* 0304 */ sb     $t9, 0x25($s0)
.L308:
/* 0308 */ sb     $v0, 0xF($s1)
.L30C:
/* 030C */ lh     $t4, 0x1C($s5)
/* 0310 */ addiu  $s2, $s2, 0x1
/* 0314 */ addiu  $s3, $s3, 0x10
/* 0318 */ slt    $at, $s2, $t4
/* 031C */ addiu  $s1, $s1, 0x10
/* 0320 */ addiu  $s4, $s4, 0x1
/* 0324 */ bnez   $at, .L248
/* 0328 */ addiu  $s0, $s0, 0x1
/* 032C */ lw     $t0, 0x5C($sp)
/* 0330 */ lh     $v0, 0x36($t0)
/* 0334 */ lw     $t1, 0x40($sp)
.L338:
/* 0338 */ addiu  $s5, $s5, 0x18
/* 033C */ addiu  $t2, $t1, 0x1
/* 0340 */ slt    $at, $t2, $v0
/* 0344 */ bnez   $at, .L210
/* 0348 */ sw     $t2, 0x40($sp)
.L34C:
/* 034C */ lw     $ra, 0x3C($sp)
/* 0350 */ lw     $s0, 0x14($sp)
/* 0354 */ lw     $s1, 0x18($sp)
/* 0358 */ lw     $s2, 0x1C($sp)
/* 035C */ lw     $s3, 0x20($sp)
/* 0360 */ lw     $s4, 0x24($sp)
/* 0364 */ lw     $s5, 0x28($sp)
/* 0368 */ lw     $s6, 0x2C($sp)
/* 036C */ lw     $s7, 0x30($sp)
/* 0370 */ lw     $fp, 0x38($sp)
/* 0374 */ jr     $ra
/* 0378 */ addiu  $sp, $sp, 0x50

# export 2
glabel BWAlphaAnim_update
/* 037C */ sw     $a0, 0x0($sp)
/* 0380 */ jr     $ra
/* 0384 */ nop

# export 3
glabel BWAlphaAnim_print
/* 0388 */ sw     $a0, 0x0($sp)
/* 038C */ sw     $a1, 0x4($sp)
/* 0390 */ sw     $a2, 0x8($sp)
/* 0394 */ sw     $a3, 0xC($sp)
/* 0398 */ jr     $ra
/* 039C */ nop

# export 4
glabel BWAlphaAnim_free
/* 03A0 */ sw     $a0, 0x0($sp)
/* 03A4 */ sw     $a1, 0x4($sp)
/* 03A8 */ jr     $ra
/* 03AC */ nop

# export 5
glabel BWAlphaAnim_getModelFlags
/* 03B0 */ sw     $a0, 0x0($sp)
/* 03B4 */ or     $v0, $zero, $zero
/* 03B8 */ jr     $ra
/* 03BC */ nop

# export 6
glabel BWAlphaAnim_getStateSize
/* 03C0 */ sw     $a0, 0x0($sp)
/* 03C4 */ sw     $a1, 0x4($sp)
/* 03C8 */ addiu  $v0, $zero, 0x8C
/* 03CC */ jr     $ra
/* 03D0 */ nop
/* 03D4 */ nop
/* 03D8 */ nop
/* 03DC */ nop

dll_rodata
ro_0:
    .asciz "Error: BWalphaanim.c : MAX_SPEEDS exceeded!\n"
    .balign 4
