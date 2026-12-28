# DLL 476 (id 0x810B): GPSH_Colrise (objects: GPSH_Colrise)
# text 0x390, rodata 0x0, data 0x0, bss 0x0
.include "dll.inc"

dll_header 7, 1, 0
dll_ctor   GPSH_Colrise_ctor
dll_dtor   GPSH_Colrise_dtor
dll_export GPSH_Colrise_setup  # 0
dll_export GPSH_Colrise_control  # 1
dll_export GPSH_Colrise_update  # 2
dll_export GPSH_Colrise_print  # 3
dll_export GPSH_Colrise_free  # 4
dll_export GPSH_Colrise_getModelFlags  # 5
dll_export GPSH_Colrise_getStateSize  # 6
dll_header_end

dll_got
got_import D_8008C958, 0x10
got_import gDLL_amsfx, 0x14
got_import objDrawModel, 0x18
dll_gp_relocs
    .word GPSH_Colrise_setup
    .word GPSH_Colrise_control
    .word GPSH_Colrise_print
    .word GPSH_Colrise_free
dll_data_relocs
dll_got_end

dll_text

glabel GPSH_Colrise_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel GPSH_Colrise_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel GPSH_Colrise_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ sw     $a2, 0x8($sp)
/* 0028 */ lw     $t6, GOT_text($gp)
/* 002C */ lw     $v0, 0xB8($a0)
/* 0030 */ addiu  $t6, $t6, %lo(GPSH_Colrise_seqCallback)
/* 0034 */ sw     $t6, 0xBC($a0)
/* 0038 */ lb     $t7, 0x18($a1)
/* 003C */ sll    $t8, $t7, 8
/* 0040 */ sh     $t8, 0x0($a0)
/* 0044 */ lh     $t9, 0x1E($a1)
/* 0048 */ sh     $t9, 0x0($v0)
/* 004C */ jr     $ra
/* 0050 */ nop

# export 1
glabel GPSH_Colrise_control
/* 0054 */ lui    $gp, 0x0
/* 0058 */ ori    $gp, $gp, 0x0
/* 005C */ nop
/* 0060 */ addiu  $sp, $sp, -0x40
/* 0064 */ sw     $s0, 0x24($sp)
/* 0068 */ or     $s0, $a0, $zero
/* 006C */ sw     $ra, 0x2C($sp)
/* 0070 */ sw     $gp, 0x28($sp)
/* 0074 */ lw     $t0, 0xB8($s0)
/* 0078 */ lw     $t1, 0x4C($s0)
/* 007C */ lb     $t6, 0x8($t0)
/* 0080 */ addiu  $t7, $t6, -0x1
/* 0084 */ sb     $t7, 0x8($t0)
/* 0088 */ lb     $t8, 0x8($t0)
/* 008C */ bgezl  $t8, .L9C
/* 0090 */ lw     $a1, 0x58($s0)
/* 0094 */ sb     $zero, 0x8($t0)
/* 0098 */ lw     $a1, 0x58($s0)
.L9C:
/* 009C */ lb     $a2, 0x10F($a1)
/* 00A0 */ blezl  $a2, .L104
/* 00A4 */ lb     $t2, 0x8($t0)
/* 00A8 */ blez   $a2, .L100
/* 00AC */ or     $v1, $zero, $zero
/* 00B0 */ lui    $at, 0x4040
/* 00B4 */ mtc1   $at, $f2
/* 00B8 */ or     $a0, $zero, $zero
/* 00BC */ addiu  $a3, $zero, 0x3C
.LC0:
/* 00C0 */ addu   $t9, $a1, $a0
/* 00C4 */ lw     $v0, 0x100($t9)
/* 00C8 */ lwc1   $f6, 0x10($s0)
/* 00CC */ addiu  $v1, $v1, 0x1
/* 00D0 */ lwc1   $f4, 0x10($v0)
/* 00D4 */ sub.s  $f0, $f4, $f6
/* 00D8 */ c.lt.s $f2, $f0
/* 00DC */ nop
/* 00E0 */ bc1fl  .LF8
/* 00E4 */ slt    $at, $v1, $a2
/* 00E8 */ sb     $a3, 0x8($t0)
/* 00EC */ lw     $a1, 0x58($s0)
/* 00F0 */ lb     $a2, 0x10F($a1)
/* 00F4 */ slt    $at, $v1, $a2
.LF8:
/* 00F8 */ bnez   $at, .LC0
/* 00FC */ addiu  $a0, $a0, 0x4
.L100:
/* 0100 */ lb     $t2, 0x8($t0)
.L104:
/* 0104 */ or     $v0, $zero, $zero
/* 0108 */ lwc1   $f2, 0x10($s0)
/* 010C */ beqz   $t2, .L1B0
/* 0110 */ lui    $at, 0x3E00
/* 0114 */ lui    $at, 0x41A0
/* 0118 */ mtc1   $at, $f12
/* 011C */ lwc1   $f8, 0xC($t1)
/* 0120 */ lui    $at, 0x3E80
/* 0124 */ add.s  $f10, $f8, $f12
/* 0128 */ add.s  $f0, $f10, $f12
/* 012C */ c.lt.s $f0, $f2
/* 0130 */ nop
/* 0134 */ bc1fl  .L178
/* 0138 */ mtc1   $at, $f10
/* 013C */ lui    $at, 0x3F00
/* 0140 */ mtc1   $at, $f16
/* 0144 */ lw     $at, GOT_D_8008C958($gp)
/* 0148 */ lwc1   $f18, 0x0($at)
/* 014C */ mul.s  $f4, $f16, $f18
/* 0150 */ sub.s  $f6, $f2, $f4
/* 0154 */ swc1   $f6, 0x10($s0)
/* 0158 */ lwc1   $f8, 0x10($s0)
/* 015C */ c.lt.s $f0, $f8
/* 0160 */ nop
/* 0164 */ bc1f   .L1EC
/* 0168 */ nop
/* 016C */ b      .L1EC
/* 0170 */ swc1   $f0, 0x10($s0)
/* 0174 */ mtc1   $at, $f10
.L178:
/* 0178 */ lw     $at, GOT_D_8008C958($gp)
/* 017C */ lwc1   $f16, 0x0($at)
/* 0180 */ mul.s  $f18, $f10, $f16
/* 0184 */ add.s  $f4, $f2, $f18
/* 0188 */ swc1   $f4, 0x10($s0)
/* 018C */ lwc1   $f6, 0x10($s0)
/* 0190 */ c.lt.s $f0, $f6
/* 0194 */ nop
/* 0198 */ bc1f   .L1A8
/* 019C */ nop
/* 01A0 */ b      .L1EC
/* 01A4 */ swc1   $f0, 0x10($s0)
.L1A8:
/* 01A8 */ b      .L1EC
/* 01AC */ addiu  $v0, $zero, 0x1
.L1B0:
/* 01B0 */ mtc1   $at, $f8
/* 01B4 */ lw     $at, GOT_D_8008C958($gp)
/* 01B8 */ lwc1   $f10, 0x0($at)
/* 01BC */ mul.s  $f16, $f8, $f10
/* 01C0 */ sub.s  $f18, $f2, $f16
/* 01C4 */ swc1   $f18, 0x10($s0)
/* 01C8 */ lwc1   $f4, 0x10($s0)
/* 01CC */ lwc1   $f0, 0xC($t1)
/* 01D0 */ c.lt.s $f4, $f0
/* 01D4 */ nop
/* 01D8 */ bc1fl  .L1EC
/* 01DC */ addiu  $v0, $zero, 0x1
/* 01E0 */ b      .L1EC
/* 01E4 */ swc1   $f0, 0x10($s0)
/* 01E8 */ addiu  $v0, $zero, 0x1
.L1EC:
/* 01EC */ beql   $v0, $zero, .L240
/* 01F0 */ lw     $a0, 0x4($t0)
/* 01F4 */ lw     $t3, 0x4($t0)
/* 01F8 */ bnel   $t3, $zero, .L274
/* 01FC */ lw     $ra, 0x2C($sp)
/* 0200 */ lw     $t4, GOT_gDLL_amsfx($gp)
/* 0204 */ sw     $zero, 0x10($sp)
/* 0208 */ sw     $zero, 0x14($sp)
/* 020C */ lw     $t4, 0x0($t4)
/* 0210 */ sw     $zero, 0x18($sp)
/* 0214 */ or     $a0, $s0, $zero
/* 0218 */ lw     $t5, 0x0($t4)
/* 021C */ addiu  $a1, $zero, 0x1E1
/* 0220 */ addiu  $a2, $zero, 0x7F
/* 0224 */ lw     $t9, 0xC($t5)  # gDLL_amsfx[2]
/* 0228 */ addiu  $a3, $t0, 0x4
/* 022C */ jalr   $t9
/* 0230 */ nop
/* 0234 */ b      .L270
/* 0238 */ lw     $gp, 0x28($sp)
/* 023C */ lw     $a0, 0x4($t0)
.L240:
/* 0240 */ beql   $a0, $zero, .L274
/* 0244 */ lw     $ra, 0x2C($sp)
/* 0248 */ lw     $t6, GOT_gDLL_amsfx($gp)
/* 024C */ sw     $t0, 0x30($sp)
/* 0250 */ lw     $t6, 0x0($t6)
/* 0254 */ lw     $t7, 0x0($t6)
/* 0258 */ lw     $t9, 0x1C($t7)  # gDLL_amsfx[6]
/* 025C */ jalr   $t9
/* 0260 */ nop
/* 0264 */ lw     $t0, 0x30($sp)
/* 0268 */ lw     $gp, 0x28($sp)
/* 026C */ sw     $zero, 0x4($t0)
.L270:
/* 0270 */ lw     $ra, 0x2C($sp)
.L274:
/* 0274 */ lw     $s0, 0x24($sp)
/* 0278 */ addiu  $sp, $sp, 0x40
/* 027C */ jr     $ra
/* 0280 */ nop

# export 2
glabel GPSH_Colrise_update
/* 0284 */ sw     $a0, 0x0($sp)
/* 0288 */ jr     $ra
/* 028C */ nop

# export 3
glabel GPSH_Colrise_print
/* 0290 */ lui    $gp, 0x0
/* 0294 */ ori    $gp, $gp, 0x0
/* 0298 */ nop
/* 029C */ addiu  $sp, $sp, -0x28
/* 02A0 */ sw     $ra, 0x24($sp)
/* 02A4 */ sw     $gp, 0x20($sp)
/* 02A8 */ lb     $t6, 0x3F($sp)
/* 02AC */ lw     $t7, 0x38($sp)
/* 02B0 */ lui    $at, 0x3F80
/* 02B4 */ beql   $t6, $zero, .L2D8
/* 02B8 */ lw     $ra, 0x24($sp)
/* 02BC */ lw     $t9, GOT_objDrawModel($gp)
/* 02C0 */ mtc1   $at, $f18
/* 02C4 */ sw     $t7, 0x10($sp)
/* 02C8 */ jalr   $t9
/* 02CC */ swc1   $f18, 0x14($sp)
/* 02D0 */ lw     $gp, 0x20($sp)
/* 02D4 */ lw     $ra, 0x24($sp)
.L2D8:
/* 02D8 */ addiu  $sp, $sp, 0x28
/* 02DC */ jr     $ra
/* 02E0 */ nop

# export 4
glabel GPSH_Colrise_free
/* 02E4 */ lui    $gp, 0x0
/* 02E8 */ ori    $gp, $gp, 0x0
/* 02EC */ nop
/* 02F0 */ addiu  $sp, $sp, -0x20
/* 02F4 */ sw     $ra, 0x1C($sp)
/* 02F8 */ sw     $gp, 0x18($sp)
/* 02FC */ sw     $a1, 0x24($sp)
/* 0300 */ lw     $v0, 0xB8($a0)
/* 0304 */ lw     $a1, 0x4($v0)
/* 0308 */ beql   $a1, $zero, .L334
/* 030C */ lw     $ra, 0x1C($sp)
/* 0310 */ lw     $t6, GOT_gDLL_amsfx($gp)
/* 0314 */ or     $a0, $a1, $zero
/* 0318 */ lw     $t6, 0x0($t6)
/* 031C */ lw     $t7, 0x0($t6)
/* 0320 */ lw     $t9, 0x1C($t7)  # gDLL_amsfx[6]
/* 0324 */ jalr   $t9
/* 0328 */ nop
/* 032C */ lw     $gp, 0x18($sp)
/* 0330 */ lw     $ra, 0x1C($sp)
.L334:
/* 0334 */ addiu  $sp, $sp, 0x20
/* 0338 */ jr     $ra
/* 033C */ nop

# export 5
glabel GPSH_Colrise_getModelFlags
/* 0340 */ sw     $a0, 0x0($sp)
/* 0344 */ or     $v0, $zero, $zero
/* 0348 */ jr     $ra
/* 034C */ nop

# export 6
glabel GPSH_Colrise_getStateSize
/* 0350 */ sw     $a0, 0x0($sp)
/* 0354 */ sw     $a1, 0x4($sp)
/* 0358 */ addiu  $v0, $zero, 0xC
/* 035C */ jr     $ra
/* 0360 */ nop

# Only sets two fields of the sequence.
glabel GPSH_Colrise_seqCallback
/* 0364 */ sw     $a0, 0x0($sp)
/* 0368 */ sw     $a1, 0x4($sp)
/* 036C */ sw     $a3, 0xC($sp)
/* 0370 */ addiu  $t6, $zero, -0x1
/* 0374 */ sh     $t6, 0x7A($a2)
/* 0378 */ sb     $zero, 0x62($a2)
/* 037C */ or     $v0, $zero, $zero
/* 0380 */ jr     $ra
/* 0384 */ nop
/* 0388 */ nop
/* 038C */ nop
