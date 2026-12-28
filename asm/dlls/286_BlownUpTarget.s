# DLL 286 (id 0x804D): BlownUpTarget (objects: BlownUpTarget)
# text 0x360, rodata 0x10, data 0x0, bss 0x0
.include "dll.inc"

dll_header 7, 1, 0
dll_ctor   BlownUpTarget_ctor
dll_dtor   BlownUpTarget_dtor
dll_export BlownUpTarget_setup  # 0
dll_export BlownUpTarget_control  # 1
dll_export BlownUpTarget_update  # 2
dll_export BlownUpTarget_print  # 3
dll_export BlownUpTarget_free  # 4
dll_export BlownUpTarget_getModelFlags  # 5
dll_export BlownUpTarget_getStateSize  # 6
dll_header_end

dll_got
got_import func_80026940, 0x10
got_import func_800147EC, 0x14
got_import D_8008C950, 0x18
got_import func_80014670, 0x1C
got_import func_80025F40, 0x20
dll_gp_relocs
    .word BlownUpTarget_setup
    .word BlownUpTarget_control
dll_data_relocs
dll_got_end

dll_text

glabel BlownUpTarget_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel BlownUpTarget_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel BlownUpTarget_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x28
/* 0028 */ sw     $a2, 0x30($sp)
/* 002C */ or     $a2, $a1, $zero
/* 0030 */ sw     $ra, 0x1C($sp)
/* 0034 */ sw     $gp, 0x18($sp)
/* 0038 */ sw     $a1, 0x2C($sp)
/* 003C */ lw     $t6, 0xB8($a0)
/* 0040 */ addiu  $t9, $zero, 0x40
/* 0044 */ lui    $at, 0x4F80
/* 0048 */ sw     $t6, 0x24($sp)
/* 004C */ lhu    $t7, 0xB0($a0)
/* 0050 */ ori    $t8, $t7, 0x2000
/* 0054 */ sh     $t8, 0xB0($a0)
/* 0058 */ lbu    $v1, 0x1D($a2)
/* 005C */ bnel   $v1, $zero, .L70
/* 0060 */ mtc1   $v1, $f4
/* 0064 */ sb     $t9, 0x1D($a2)
/* 0068 */ andi   $v1, $t9, 0xFF
/* 006C */ mtc1   $v1, $f4
.L70:
/* 0070 */ lw     $v0, 0x50($a0)
/* 0074 */ bgez   $v1, .L88
/* 0078 */ cvt.s.w $f6, $f4
/* 007C */ mtc1   $at, $f8
/* 0080 */ nop
/* 0084 */ add.s  $f6, $f6, $f8
.L88:
/* 0088 */ lwc1   $f10, 0x4($v0)
/* 008C */ lui    $at, 0x3C80
/* 0090 */ mtc1   $at, $f18
/* 0094 */ mul.s  $f16, $f6, $f10
/* 0098 */ nop
/* 009C */ mul.s  $f4, $f16, $f18
/* 00A0 */ swc1   $f4, 0x8($a0)
/* 00A4 */ lbu    $t1, 0x90($v0)
/* 00A8 */ lbu    $t0, 0x1D($a2)
/* 00AC */ lw     $t9, GOT_func_80026940($gp)
/* 00B0 */ sw     $a2, 0x2C($sp)
/* 00B4 */ multu  $t0, $t1
/* 00B8 */ mflo   $a1
/* 00BC */ bgez   $a1, .LCC
/* 00C0 */ sra    $t2, $a1, 6
/* 00C4 */ addiu  $at, $a1, 0x3F
/* 00C8 */ sra    $t2, $at, 6
.LCC:
/* 00CC */ sll    $t3, $t2, 16
/* 00D0 */ jalr   $t9
/* 00D4 */ sra    $a1, $t3, 16
/* 00D8 */ lw     $gp, 0x18($sp)
/* 00DC */ lw     $a2, 0x2C($sp)
/* 00E0 */ lw     $t9, GOT_func_800147EC($gp)
/* 00E4 */ lh     $a0, 0x18($a2)
/* 00E8 */ jalr   $t9
/* 00EC */ nop
/* 00F0 */ lw     $t5, 0x24($sp)
/* 00F4 */ lw     $gp, 0x18($sp)
/* 00F8 */ sb     $v0, 0x0($t5)
/* 00FC */ lw     $ra, 0x1C($sp)
/* 0100 */ jr     $ra
/* 0104 */ addiu  $sp, $sp, 0x28

# export 1
glabel BlownUpTarget_control
/* 0108 */ lui    $gp, 0x0
/* 010C */ ori    $gp, $gp, 0x0
/* 0110 */ nop
/* 0114 */ addiu  $sp, $sp, -0x28
/* 0118 */ sw     $ra, 0x24($sp)
/* 011C */ sw     $gp, 0x20($sp)
/* 0120 */ sw     $s1, 0x1C($sp)
/* 0124 */ sw     $s0, 0x18($sp)
/* 0128 */ sw     $a0, 0x28($sp)
/* 012C */ lw     $t6, 0x28($sp)
/* 0130 */ lw     $s0, 0xB8($t6)
/* 0134 */ lw     $s1, 0x4C($t6)
/* 0138 */ lbu    $t7, 0x0($s0)
/* 013C */ beql   $t7, $zero, .L164
/* 0140 */ lhu    $v0, 0x2($s0)
/* 0144 */ lw     $t9, GOT_func_800147EC($gp)
/* 0148 */ lh     $a0, 0x18($s1)
/* 014C */ jalr   $t9
/* 0150 */ nop
/* 0154 */ bnez   $v0, .L160
/* 0158 */ lw     $gp, 0x20($sp)
/* 015C */ sb     $zero, 0x0($s0)
.L160:
/* 0160 */ lhu    $v0, 0x2($s0)
.L164:
/* 0164 */ beqz   $v0, .L1A8
/* 0168 */ nop
/* 016C */ lw     $v1, GOT_D_8008C950($gp)
/* 0170 */ or     $a0, $v0, $zero
/* 0174 */ lbu    $v1, 0x0($v1)
/* 0178 */ slt    $at, $v1, $v0
/* 017C */ bnez   $at, .L1A4
/* 0180 */ subu   $t8, $a0, $v1
/* 0184 */ sh     $zero, 0x2($s0)
/* 0188 */ lw     $t9, GOT_func_80014670($gp)
/* 018C */ lh     $a0, 0x18($s1)
/* 0190 */ or     $a1, $zero, $zero
/* 0194 */ jalr   $t9
/* 0198 */ nop
/* 019C */ b      .L1A8
/* 01A0 */ lw     $gp, 0x20($sp)
.L1A4:
/* 01A4 */ sh     $t8, 0x2($s0)
.L1A8:
/* 01A8 */ lw     $t9, GOT_func_80025F40($gp)
/* 01AC */ lw     $a0, 0x28($sp)
/* 01B0 */ or     $a1, $zero, $zero
/* 01B4 */ or     $a2, $zero, $zero
/* 01B8 */ jalr   $t9
/* 01BC */ or     $a3, $zero, $zero
/* 01C0 */ addiu  $at, $zero, 0x5
/* 01C4 */ bne    $v0, $at, .L2EC
/* 01C8 */ lw     $gp, 0x20($sp)
/* 01CC */ lbu    $t9, 0x0($s0)
/* 01D0 */ addiu  $t1, $zero, 0x1
/* 01D4 */ beql   $t9, $zero, .L210
/* 01D8 */ sb     $t1, 0x0($s0)
/* 01DC */ lbu    $t0, 0x1E($s1)
/* 01E0 */ addiu  $at, $zero, 0x1
/* 01E4 */ bnel   $t0, $at, .L2F0
/* 01E8 */ lw     $ra, 0x24($sp)
/* 01EC */ sb     $zero, 0x0($s0)
/* 01F0 */ lw     $t9, GOT_func_80014670($gp)
/* 01F4 */ lh     $a0, 0x18($s1)
/* 01F8 */ or     $a1, $zero, $zero
/* 01FC */ jalr   $t9
/* 0200 */ nop
/* 0204 */ b      .L2EC
/* 0208 */ lw     $gp, 0x20($sp)
/* 020C */ sb     $t1, 0x0($s0)
.L210:
/* 0210 */ lw     $t9, GOT_func_80014670($gp)
/* 0214 */ lh     $a0, 0x18($s1)
/* 0218 */ addiu  $a1, $zero, 0x1
/* 021C */ jalr   $t9
/* 0220 */ nop
/* 0224 */ lbu    $t2, 0x1E($s1)
/* 0228 */ addiu  $at, $zero, 0x2
/* 022C */ lw     $gp, 0x20($sp)
/* 0230 */ bnel   $t2, $at, .L2F0
/* 0234 */ lw     $ra, 0x24($sp)
/* 0238 */ lh     $t3, 0x1A($s1)
/* 023C */ lw     $at, GOT_ro($gp)
/* 0240 */ addiu  $t5, $zero, 0x1
/* 0244 */ mtc1   $t3, $f4
/* 0248 */ lwc1   $f8, %lo(ro_0)($at)
/* 024C */ lui    $at, 0x4270
/* 0250 */ cvt.s.w $f6, $f4
/* 0254 */ mtc1   $at, $f16
/* 0258 */ lui    $at, 0x4F00
/* 025C */ mul.s  $f10, $f6, $f8
/* 0260 */ nop
/* 0264 */ mul.s  $f18, $f10, $f16
/* 0268 */ cfc1   $t4, $31
/* 026C */ ctc1   $t5, $31
/* 0270 */ nop
/* 0274 */ cvt.w.s $f4, $f18
/* 0278 */ cfc1   $t5, $31
/* 027C */ nop
/* 0280 */ andi   $t5, $t5, 0x78
/* 0284 */ beqz   $t5, .L2D0
/* 0288 */ nop
/* 028C */ mtc1   $at, $f4
/* 0290 */ addiu  $t5, $zero, 0x1
/* 0294 */ sub.s  $f4, $f18, $f4
/* 0298 */ ctc1   $t5, $31
/* 029C */ nop
/* 02A0 */ cvt.w.s $f4, $f4
/* 02A4 */ cfc1   $t5, $31
/* 02A8 */ nop
/* 02AC */ andi   $t5, $t5, 0x78
/* 02B0 */ bnez   $t5, .L2C8
/* 02B4 */ nop
/* 02B8 */ mfc1   $t5, $f4
/* 02BC */ lui    $at, 0x8000
/* 02C0 */ b      .L2E0
/* 02C4 */ or     $t5, $t5, $at
.L2C8:
/* 02C8 */ b      .L2E0
/* 02CC */ addiu  $t5, $zero, -0x1
.L2D0:
/* 02D0 */ mfc1   $t5, $f4
/* 02D4 */ nop
/* 02D8 */ bltz   $t5, .L2C8
/* 02DC */ nop
.L2E0:
/* 02E0 */ ctc1   $t4, $31
/* 02E4 */ sh     $t5, 0x2($s0)
/* 02E8 */ nop
.L2EC:
/* 02EC */ lw     $ra, 0x24($sp)
.L2F0:
/* 02F0 */ lw     $s0, 0x18($sp)
/* 02F4 */ lw     $s1, 0x1C($sp)
/* 02F8 */ jr     $ra
/* 02FC */ addiu  $sp, $sp, 0x28

# export 2
glabel BlownUpTarget_update
/* 0300 */ sw     $a0, 0x0($sp)
/* 0304 */ jr     $ra
/* 0308 */ nop

# export 3
glabel BlownUpTarget_print
/* 030C */ sw     $a0, 0x0($sp)
/* 0310 */ sw     $a1, 0x4($sp)
/* 0314 */ sw     $a2, 0x8($sp)
/* 0318 */ sw     $a3, 0xC($sp)
/* 031C */ jr     $ra
/* 0320 */ nop

# export 4
glabel BlownUpTarget_free
/* 0324 */ sw     $a0, 0x0($sp)
/* 0328 */ sw     $a1, 0x4($sp)
/* 032C */ jr     $ra
/* 0330 */ nop

# export 5
glabel BlownUpTarget_getModelFlags
/* 0334 */ sw     $a0, 0x0($sp)
/* 0338 */ or     $v0, $zero, $zero
/* 033C */ jr     $ra
/* 0340 */ nop

# export 6
glabel BlownUpTarget_getStateSize
/* 0344 */ sw     $a0, 0x0($sp)
/* 0348 */ sw     $a1, 0x4($sp)
/* 034C */ addiu  $v0, $zero, 0x4
/* 0350 */ jr     $ra
/* 0354 */ nop
/* 0358 */ nop
/* 035C */ nop

dll_rodata
ro_0:
    .word 0x3DCCCCCD  # 0.1f
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
