# DLL 526 (id 0x813D): SC_meterblock (objects: SC_meterblock)
# text 0x350, rodata 0x0, data 0x0, bss 0x0
.include "dll.inc"

dll_header 7, 1, 0
dll_ctor   SC_meterblock_ctor
dll_dtor   SC_meterblock_dtor
dll_export SC_meterblock_setup  # 0
dll_export SC_meterblock_control  # 1
dll_export SC_meterblock_update  # 2
dll_export SC_meterblock_print  # 3
dll_export SC_meterblock_free  # 4
dll_export SC_meterblock_getModelFlags  # 5
dll_export SC_meterblock_getStateSize  # 6
dll_header_end

dll_got
got_import func_800147EC, 0x10
got_import func_80014670, 0x14
got_import gDLL_amsfx, 0x18
got_import func_80035000, 0x1C
dll_gp_relocs
    .word SC_meterblock_setup
    .word SC_meterblock_control
    .word SC_meterblock_print
    .word SC_meterblock_free
dll_data_relocs
dll_got_end

dll_text

glabel SC_meterblock_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel SC_meterblock_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel SC_meterblock_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x28
/* 0028 */ sw     $a2, 0x30($sp)
/* 002C */ or     $a2, $a0, $zero
/* 0030 */ sw     $ra, 0x1C($sp)
/* 0034 */ sw     $gp, 0x18($sp)
/* 0038 */ sw     $a0, 0x28($sp)
/* 003C */ lh     $t6, 0x1A($a1)
/* 0040 */ lui    $at, 0x432B
/* 0044 */ mtc1   $at, $f4
/* 0048 */ mtc1   $t6, $f6
/* 004C */ lw     $v1, 0xB8($a2)
/* 0050 */ cvt.s.w $f8, $f6
/* 0054 */ div.s  $f10, $f4, $f8
/* 0058 */ swc1   $f10, 0x8($v1)
/* 005C */ lw     $t9, GOT_func_800147EC($gp)
/* 0060 */ lh     $a0, 0x20($a1)
/* 0064 */ sw     $a2, 0x28($sp)
/* 0068 */ jalr   $t9
/* 006C */ sw     $v1, 0x24($sp)
/* 0070 */ lw     $v1, 0x24($sp)
/* 0074 */ lw     $gp, 0x18($sp)
/* 0078 */ lw     $a2, 0x28($sp)
/* 007C */ sh     $v0, 0xC($v1)
/* 0080 */ lh     $t7, 0xC($v1)
/* 0084 */ lwc1   $f6, 0x8($v1)
/* 0088 */ lwc1   $f8, 0x10($a2)
/* 008C */ mtc1   $t7, $f16
/* 0090 */ lhu    $t8, 0xB0($a2)
/* 0094 */ addiu  $a0, $zero, 0x642
/* 0098 */ cvt.s.w $f18, $f16
/* 009C */ ori    $t9, $t8, 0x6000
/* 00A0 */ sh     $t9, 0xB0($a2)
/* 00A4 */ or     $a1, $zero, $zero
/* 00A8 */ mul.s  $f4, $f18, $f6
/* 00AC */ add.s  $f10, $f8, $f4
/* 00B0 */ swc1   $f10, 0x10($a2)
/* 00B4 */ lw     $t9, GOT_func_80014670($gp)
/* 00B8 */ jalr   $t9
/* 00BC */ nop
/* 00C0 */ lw     $gp, 0x18($sp)
/* 00C4 */ lw     $ra, 0x1C($sp)
/* 00C8 */ addiu  $sp, $sp, 0x28
/* 00CC */ jr     $ra
/* 00D0 */ nop

# export 1
glabel SC_meterblock_control
/* 00D4 */ lui    $gp, 0x0
/* 00D8 */ ori    $gp, $gp, 0x0
/* 00DC */ nop
/* 00E0 */ addiu  $sp, $sp, -0x38
/* 00E4 */ sw     $s2, 0x2C($sp)
/* 00E8 */ or     $s2, $a0, $zero
/* 00EC */ sw     $ra, 0x34($sp)
/* 00F0 */ sw     $gp, 0x30($sp)
/* 00F4 */ sw     $s1, 0x28($sp)
/* 00F8 */ sw     $s0, 0x24($sp)
/* 00FC */ lw     $t9, GOT_func_800147EC($gp)
/* 0100 */ lw     $s1, 0x4C($s2)
/* 0104 */ lw     $s0, 0xB8($s2)
/* 0108 */ jalr   $t9
/* 010C */ lh     $a0, 0x1E($s1)
/* 0110 */ beqz   $v0, .L228
/* 0114 */ lw     $gp, 0x30($sp)
/* 0118 */ lw     $t9, GOT_func_800147EC($gp)
/* 011C */ lh     $a0, 0x1C($s1)
/* 0120 */ jalr   $t9
/* 0124 */ nop
/* 0128 */ bnez   $v0, .L228
/* 012C */ lw     $gp, 0x30($sp)
/* 0130 */ lh     $t6, 0xC($s0)
/* 0134 */ lh     $t7, 0x1A($s1)
/* 0138 */ slt    $at, $t6, $t7
/* 013C */ beql   $at, $zero, .L22C
/* 0140 */ lw     $ra, 0x34($sp)
/* 0144 */ lw     $t9, GOT_func_800147EC($gp)
/* 0148 */ addiu  $a0, $zero, 0x642
/* 014C */ jalr   $t9
/* 0150 */ nop
/* 0154 */ beqz   $v0, .L228
/* 0158 */ lw     $gp, 0x30($sp)
/* 015C */ lw     $t9, GOT_func_80014670($gp)
/* 0160 */ addiu  $a0, $zero, 0x642
/* 0164 */ or     $a1, $zero, $zero
/* 0168 */ jalr   $t9
/* 016C */ nop
/* 0170 */ lw     $gp, 0x30($sp)
/* 0174 */ lh     $a0, 0x20($s1)
/* 0178 */ lh     $a1, 0xC($s0)
/* 017C */ lw     $t9, GOT_func_80014670($gp)
/* 0180 */ jalr   $t9
/* 0184 */ nop
/* 0188 */ lwc1   $f4, 0x10($s2)
/* 018C */ lwc1   $f6, 0x8($s0)
/* 0190 */ lw     $gp, 0x30($sp)
/* 0194 */ add.s  $f8, $f4, $f6
/* 0198 */ swc1   $f8, 0x10($s2)
/* 019C */ lh     $t8, 0xC($s0)
/* 01A0 */ addiu  $t9, $t8, 0x1
/* 01A4 */ sh     $t9, 0xC($s0)
/* 01A8 */ lh     $t1, 0x1A($s1)
/* 01AC */ lh     $t0, 0xC($s0)
/* 01B0 */ slt    $at, $t0, $t1
/* 01B4 */ bnez   $at, .L210
/* 01B8 */ nop
/* 01BC */ lw     $t2, GOT_gDLL_amsfx($gp)
/* 01C0 */ sw     $zero, 0x10($sp)
/* 01C4 */ sw     $zero, 0x14($sp)
/* 01C8 */ lw     $t2, 0x0($t2)
/* 01CC */ sw     $zero, 0x18($sp)
/* 01D0 */ or     $a0, $s2, $zero
/* 01D4 */ lw     $t3, 0x0($t2)
/* 01D8 */ addiu  $a1, $zero, 0x798
/* 01DC */ addiu  $a2, $zero, 0x7F
/* 01E0 */ lw     $t9, 0xC($t3)  # gDLL_amsfx[2]
/* 01E4 */ or     $a3, $zero, $zero
/* 01E8 */ jalr   $t9
/* 01EC */ nop
/* 01F0 */ lw     $gp, 0x30($sp)
/* 01F4 */ addiu  $a0, $zero, 0x647
/* 01F8 */ addiu  $a1, $zero, 0x1
/* 01FC */ lw     $t9, GOT_func_80014670($gp)
/* 0200 */ jalr   $t9
/* 0204 */ nop
/* 0208 */ b      .L228
/* 020C */ lw     $gp, 0x30($sp)
.L210:
/* 0210 */ lw     $t9, GOT_func_80014670($gp)
/* 0214 */ addiu  $a0, $zero, 0x647
/* 0218 */ or     $a1, $zero, $zero
/* 021C */ jalr   $t9
/* 0220 */ nop
/* 0224 */ lw     $gp, 0x30($sp)
.L228:
/* 0228 */ lw     $ra, 0x34($sp)
.L22C:
/* 022C */ lw     $s0, 0x24($sp)
/* 0230 */ lw     $s1, 0x28($sp)
/* 0234 */ lw     $s2, 0x2C($sp)
/* 0238 */ jr     $ra
/* 023C */ addiu  $sp, $sp, 0x38

# export 2
glabel SC_meterblock_update
/* 0240 */ sw     $a0, 0x0($sp)
/* 0244 */ jr     $ra
/* 0248 */ nop

# export 3
glabel SC_meterblock_print
/* 024C */ lui    $gp, 0x0
/* 0250 */ ori    $gp, $gp, 0x0
/* 0254 */ nop
/* 0258 */ addiu  $sp, $sp, -0x28
/* 025C */ sw     $ra, 0x24($sp)
/* 0260 */ sw     $gp, 0x20($sp)
/* 0264 */ lb     $t6, 0x3F($sp)
/* 0268 */ lw     $t7, 0x38($sp)
/* 026C */ lui    $at, 0x3F80
/* 0270 */ beql   $t6, $zero, .L294
/* 0274 */ lw     $ra, 0x24($sp)
/* 0278 */ lw     $t9, GOT_func_80035000($gp)
/* 027C */ mtc1   $at, $f18
/* 0280 */ sw     $t7, 0x10($sp)
/* 0284 */ jalr   $t9
/* 0288 */ swc1   $f18, 0x14($sp)
/* 028C */ lw     $gp, 0x20($sp)
/* 0290 */ lw     $ra, 0x24($sp)
.L294:
/* 0294 */ addiu  $sp, $sp, 0x28
/* 0298 */ jr     $ra
/* 029C */ nop

# export 4
glabel SC_meterblock_free
/* 02A0 */ lui    $gp, 0x0
/* 02A4 */ ori    $gp, $gp, 0x0
/* 02A8 */ nop
/* 02AC */ addiu  $sp, $sp, -0x28
/* 02B0 */ sw     $ra, 0x1C($sp)
/* 02B4 */ sw     $gp, 0x18($sp)
/* 02B8 */ sw     $a1, 0x2C($sp)
/* 02BC */ or     $a2, $a0, $zero
/* 02C0 */ lw     $v0, 0x4C($a2)
/* 02C4 */ lw     $v1, 0xB8($a2)
/* 02C8 */ lw     $t9, GOT_func_80014670($gp)
/* 02CC */ lh     $a0, 0x20($v0)
/* 02D0 */ lh     $a1, 0xC($v1)
/* 02D4 */ jalr   $t9
/* 02D8 */ sw     $v1, 0x20($sp)
/* 02DC */ lw     $v1, 0x20($sp)
/* 02E0 */ lw     $gp, 0x18($sp)
/* 02E4 */ lw     $a0, 0x10($v1)
/* 02E8 */ beql   $a0, $zero, .L31C
/* 02EC */ lw     $ra, 0x1C($sp)
/* 02F0 */ lw     $t6, GOT_gDLL_amsfx($gp)
/* 02F4 */ sw     $v1, 0x20($sp)
/* 02F8 */ lw     $t6, 0x0($t6)
/* 02FC */ lw     $t7, 0x0($t6)
/* 0300 */ lw     $t9, 0x1C($t7)  # gDLL_amsfx[6]
/* 0304 */ jalr   $t9
/* 0308 */ nop
/* 030C */ lw     $v1, 0x20($sp)
/* 0310 */ lw     $gp, 0x18($sp)
/* 0314 */ sw     $zero, 0x10($v1)
/* 0318 */ lw     $ra, 0x1C($sp)
.L31C:
/* 031C */ addiu  $sp, $sp, 0x28
/* 0320 */ jr     $ra
/* 0324 */ nop

# export 5
glabel SC_meterblock_getModelFlags
/* 0328 */ sw     $a0, 0x0($sp)
/* 032C */ or     $v0, $zero, $zero
/* 0330 */ jr     $ra
/* 0334 */ nop

# export 6
glabel SC_meterblock_getStateSize
/* 0338 */ sw     $a0, 0x0($sp)
/* 033C */ sw     $a1, 0x4($sp)
/* 0340 */ addiu  $v0, $zero, 0x14
/* 0344 */ jr     $ra
/* 0348 */ nop
/* 034C */ nop
