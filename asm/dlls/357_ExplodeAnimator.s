# DLL 357 (id 0x8094): ExplodeAnimator (objects: ExplodeAnimator)
# text 0x350, rodata 0x10, data 0x0, bss 0x0
.include "dll.inc"

dll_header 7, 1, 0
dll_ctor   ExplodeAnimator_ctor
dll_dtor   ExplodeAnimator_dtor
dll_export ExplodeAnimator_setup  # 0
dll_export ExplodeAnimator_control  # 1
dll_export ExplodeAnimator_update  # 2
dll_export ExplodeAnimator_print  # 3
dll_export ExplodeAnimator_free  # 4
dll_export ExplodeAnimator_getModelFlags  # 5
dll_export ExplodeAnimator_getStateSize  # 6
dll_header_end

dll_got
got_import bitTableGet, 0x10
got_import objAddObjectType, 0x14
got_import bitTableSet, 0x18
got_import objFreeObjectType, 0x1C
got_import gDLL_partfx, 0x20
got_import mathRnd, 0x24
dll_gp_relocs
    .word ExplodeAnimator_setup
    .word ExplodeAnimator_control
    .word ExplodeAnimator_free
    .word ExplodeAnimator_burst
dll_data_relocs
dll_got_end

dll_text

glabel ExplodeAnimator_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel ExplodeAnimator_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel ExplodeAnimator_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x28
/* 0028 */ sw     $ra, 0x1C($sp)
/* 002C */ sw     $gp, 0x18($sp)
/* 0030 */ sw     $a0, 0x28($sp)
/* 0034 */ sw     $a2, 0x30($sp)
/* 0038 */ lw     $t6, 0x28($sp)
/* 003C */ lw     $t9, GOT_bitTableGet($gp)
/* 0040 */ lh     $a0, 0x32($a1)
/* 0044 */ lw     $v1, 0xB8($t6)
/* 0048 */ jalr   $t9
/* 004C */ sw     $v1, 0x24($sp)
/* 0050 */ lw     $gp, 0x18($sp)
/* 0054 */ beqz   $v0, .L68
/* 0058 */ lw     $v1, 0x24($sp)
/* 005C */ addiu  $t7, $zero, 0x1
/* 0060 */ b      .L6C
/* 0064 */ sb     $t7, 0x2($v1)
.L68:
/* 0068 */ sb     $zero, 0x2($v1)
.L6C:
/* 006C */ lw     $t9, GOT_objAddObjectType($gp)
/* 0070 */ lw     $a0, 0x28($sp)
/* 0074 */ addiu  $a1, $zero, 0x1C
/* 0078 */ jalr   $t9
/* 007C */ nop
/* 0080 */ lw     $gp, 0x18($sp)
/* 0084 */ lw     $ra, 0x1C($sp)
/* 0088 */ addiu  $sp, $sp, 0x28
/* 008C */ jr     $ra
/* 0090 */ nop

# export 1
glabel ExplodeAnimator_control
/* 0094 */ lui    $gp, 0x0
/* 0098 */ ori    $gp, $gp, 0x0
/* 009C */ nop
/* 00A0 */ addiu  $sp, $sp, -0x28
/* 00A4 */ sw     $ra, 0x1C($sp)
/* 00A8 */ sw     $gp, 0x18($sp)
/* 00AC */ or     $a1, $a0, $zero
/* 00B0 */ lw     $v1, 0xB8($a1)
/* 00B4 */ lbu    $t6, 0x2($v1)
/* 00B8 */ andi   $t7, $t6, 0x1
/* 00BC */ bnel   $t7, $zero, .L134
/* 00C0 */ lw     $ra, 0x1C($sp)
/* 00C4 */ lw     $v0, 0x4C($a1)
/* 00C8 */ lw     $t9, GOT_bitTableGet($gp)
/* 00CC */ lh     $a0, 0x34($v0)
/* 00D0 */ sw     $a1, 0x28($sp)
/* 00D4 */ sw     $v1, 0x24($sp)
/* 00D8 */ jalr   $t9
/* 00DC */ sw     $v0, 0x20($sp)
/* 00E0 */ lw     $gp, 0x18($sp)
/* 00E4 */ beqz   $v0, .L130
/* 00E8 */ lw     $v1, 0x24($sp)
/* 00EC */ lw     $t8, 0x20($sp)
/* 00F0 */ lw     $t9, GOT_bitTableSet($gp)
/* 00F4 */ addiu  $a1, $zero, 0x1
/* 00F8 */ lh     $a0, 0x32($t8)
/* 00FC */ jalr   $t9
/* 0100 */ sw     $v1, 0x24($sp)
/* 0104 */ lw     $v1, 0x24($sp)
/* 0108 */ lw     $gp, 0x18($sp)
/* 010C */ lbu    $t9, 0x2($v1)
/* 0110 */ ori    $t0, $t9, 0x1
/* 0114 */ lw     $t9, GOT_text($gp)
/* 0118 */ sb     $t0, 0x2($v1)
/* 011C */ lw     $a1, 0x20($sp)
/* 0120 */ addiu  $t9, $t9, %lo(ExplodeAnimator_burst)
/* 0124 */ jalr   $t9
/* 0128 */ lw     $a0, 0x28($sp)
/* 012C */ lw     $gp, 0x18($sp)
.L130:
/* 0130 */ lw     $ra, 0x1C($sp)
.L134:
/* 0134 */ addiu  $sp, $sp, 0x28
/* 0138 */ jr     $ra
/* 013C */ nop

# export 2
glabel ExplodeAnimator_update
/* 0140 */ sw     $a0, 0x0($sp)
/* 0144 */ jr     $ra
/* 0148 */ nop

# export 3
glabel ExplodeAnimator_print
/* 014C */ sw     $a0, 0x0($sp)
/* 0150 */ sw     $a1, 0x4($sp)
/* 0154 */ sw     $a2, 0x8($sp)
/* 0158 */ sw     $a3, 0xC($sp)
/* 015C */ jr     $ra
/* 0160 */ nop

# export 4
glabel ExplodeAnimator_free
/* 0164 */ lui    $gp, 0x0
/* 0168 */ ori    $gp, $gp, 0x0
/* 016C */ nop
/* 0170 */ addiu  $sp, $sp, -0x20
/* 0174 */ sw     $ra, 0x1C($sp)
/* 0178 */ sw     $gp, 0x18($sp)
/* 017C */ sw     $a1, 0x24($sp)
/* 0180 */ lw     $t9, GOT_objFreeObjectType($gp)
/* 0184 */ addiu  $a1, $zero, 0x1C
/* 0188 */ jalr   $t9
/* 018C */ nop
/* 0190 */ lw     $gp, 0x18($sp)
/* 0194 */ lw     $ra, 0x1C($sp)
/* 0198 */ addiu  $sp, $sp, 0x20
/* 019C */ jr     $ra
/* 01A0 */ nop

# export 5
glabel ExplodeAnimator_getModelFlags
/* 01A4 */ sw     $a0, 0x0($sp)
/* 01A8 */ or     $v0, $zero, $zero
/* 01AC */ jr     $ra
/* 01B0 */ nop

# export 6
glabel ExplodeAnimator_getStateSize
/* 01B4 */ sw     $a0, 0x0($sp)
/* 01B8 */ sw     $a1, 0x4($sp)
/* 01BC */ addiu  $v0, $zero, 0x4
/* 01C0 */ jr     $ra
/* 01C4 */ nop

# particles at random places of a box with random speed
glabel ExplodeAnimator_burst
/* 01C8 */ lui    $gp, 0x0
/* 01CC */ ori    $gp, $gp, 0x0
/* 01D0 */ nop
/* 01D4 */ addiu  $sp, $sp, -0x70
/* 01D8 */ sw     $s2, 0x30($sp)
/* 01DC */ sw     $s0, 0x28($sp)
/* 01E0 */ or     $s0, $a1, $zero
/* 01E4 */ or     $s2, $a0, $zero
/* 01E8 */ sw     $ra, 0x44($sp)
/* 01EC */ sw     $gp, 0x40($sp)
/* 01F0 */ sw     $s5, 0x3C($sp)
/* 01F4 */ sw     $s4, 0x38($sp)
/* 01F8 */ sw     $s3, 0x34($sp)
/* 01FC */ sw     $s1, 0x2C($sp)
/* 0200 */ sdc1   $f20, 0x20($sp)
/* 0204 */ lbu    $t6, 0x2C($s0)
/* 0208 */ or     $s1, $zero, $zero
/* 020C */ addiu  $s4, $sp, 0x4C
/* 0210 */ blezl  $t6, .L320
/* 0214 */ lw     $ra, 0x44($sp)
/* 0218 */ lw     $at, GOT_ro($gp)
/* 021C */ lw     $s5, GOT_gDLL_partfx($gp)
/* 0220 */ addiu  $s3, $sp, 0x54
/* 0224 */ lwc1   $f20, %lo(ro_0)($at)
.L228:
/* 0228 */ lw     $t9, GOT_mathRnd($gp)
/* 022C */ lh     $a0, 0x2E($s0)
/* 0230 */ lh     $a1, 0x28($s0)
/* 0234 */ jalr   $t9
/* 0238 */ nop
/* 023C */ mtc1   $v0, $f4
/* 0240 */ lw     $gp, 0x40($sp)
/* 0244 */ cvt.s.w $f6, $f4
/* 0248 */ lw     $t9, GOT_mathRnd($gp)
/* 024C */ mul.s  $f8, $f6, $f20
/* 0250 */ swc1   $f8, 0x4C($sp)
/* 0254 */ lh     $a1, 0x2A($s0)
/* 0258 */ jalr   $t9
/* 025C */ lh     $a0, 0x30($s0)
/* 0260 */ mtc1   $v0, $f10
/* 0264 */ lw     $gp, 0x40($sp)
/* 0268 */ cvt.s.w $f16, $f10
/* 026C */ lw     $t9, GOT_mathRnd($gp)
/* 0270 */ mul.s  $f18, $f16, $f20
/* 0274 */ swc1   $f18, 0x50($sp)
/* 0278 */ lh     $a1, 0x1E($s0)
/* 027C */ jalr   $t9
/* 0280 */ lh     $a0, 0x18($s0)
/* 0284 */ mtc1   $v0, $f4
/* 0288 */ lw     $gp, 0x40($sp)
/* 028C */ cvt.s.w $f6, $f4
/* 0290 */ lw     $t9, GOT_mathRnd($gp)
/* 0294 */ swc1   $f6, 0x60($sp)
/* 0298 */ lh     $a1, 0x20($s0)
/* 029C */ jalr   $t9
/* 02A0 */ lh     $a0, 0x1A($s0)
/* 02A4 */ mtc1   $v0, $f8
/* 02A8 */ lw     $gp, 0x40($sp)
/* 02AC */ cvt.s.w $f10, $f8
/* 02B0 */ lw     $t9, GOT_mathRnd($gp)
/* 02B4 */ swc1   $f10, 0x64($sp)
/* 02B8 */ lh     $a1, 0x22($s0)
/* 02BC */ jalr   $t9
/* 02C0 */ lh     $a0, 0x1C($s0)
/* 02C4 */ mtc1   $v0, $f16
/* 02C8 */ lw     $t8, 0x0($s5)
/* 02CC */ addiu  $t7, $zero, -0x1
/* 02D0 */ cvt.s.w $f18, $f16
/* 02D4 */ lw     $gp, 0x40($sp)
/* 02D8 */ or     $a0, $s2, $zero
/* 02DC */ or     $a2, $s3, $zero
/* 02E0 */ addiu  $a3, $zero, 0x2
/* 02E4 */ swc1   $f18, 0x68($sp)
/* 02E8 */ lh     $a1, 0x24($s0)
/* 02EC */ sw     $s4, 0x14($sp)
/* 02F0 */ sw     $t7, 0x10($sp)
/* 02F4 */ lw     $t9, 0x0($t8)
/* 02F8 */ lw     $t9, 0x8($t9)  # gDLL_partfx[1]
/* 02FC */ jalr   $t9
/* 0300 */ nop
/* 0304 */ lbu    $t0, 0x2C($s0)
/* 0308 */ addiu  $s1, $s1, 0x1
/* 030C */ lw     $gp, 0x40($sp)
/* 0310 */ slt    $at, $s1, $t0
/* 0314 */ bnez   $at, .L228
/* 0318 */ nop
/* 031C */ lw     $ra, 0x44($sp)
.L320:
/* 0320 */ ldc1   $f20, 0x20($sp)
/* 0324 */ lw     $s0, 0x28($sp)
/* 0328 */ lw     $s1, 0x2C($sp)
/* 032C */ lw     $s2, 0x30($sp)
/* 0330 */ lw     $s3, 0x34($sp)
/* 0334 */ lw     $s4, 0x38($sp)
/* 0338 */ lw     $s5, 0x3C($sp)
/* 033C */ jr     $ra
/* 0340 */ addiu  $sp, $sp, 0x70
/* 0344 */ nop
/* 0348 */ nop
/* 034C */ nop

dll_rodata
ro_0:
    .word 0x3C23D70A  # 0.01f
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
