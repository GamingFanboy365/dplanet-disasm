# DLL 627 (id 0x81A2): VFP_Block1 (objects: VFP_Block1)
# text 0x330, rodata 0x0, data 0x0, bss 0x0
.include "dll.inc"

dll_header 7, 1, 0
dll_ctor   VFP_Block1_ctor
dll_dtor   VFP_Block1_dtor
dll_export VFP_Block1_setup  # 0
dll_export VFP_Block1_control  # 1
dll_export VFP_Block1_update  # 2
dll_export VFP_Block1_print  # 3
dll_export VFP_Block1_free  # 4
dll_export VFP_Block1_getModelFlags  # 5
dll_export VFP_Block1_getStateSize  # 6
dll_header_end

dll_got
got_import func_800147EC, 0x10
got_import func_80025F40, 0x14
got_import func_80014670, 0x18
got_import gDLL_amsfx, 0x1C
got_import gDLL_partfx, 0x20
got_import func_80023914, 0x24
got_import func_8001621C, 0x28
got_import gDLL_expgfx, 0x2C
dll_gp_relocs
    .word VFP_Block1_control
    .word VFP_Block1_free
dll_data_relocs
dll_got_end

dll_text

glabel VFP_Block1_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel VFP_Block1_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel VFP_Block1_setup
/* 0018 */ sw     $a2, 0x8($sp)
/* 001C */ lb     $t6, 0x18($a1)
/* 0020 */ lw     $v0, 0xB8($a0)
/* 0024 */ sll    $t7, $t6, 8
/* 0028 */ sh     $t7, 0x0($a0)
/* 002C */ lh     $t8, 0x1E($a1)
/* 0030 */ sh     $t8, 0x0($v0)
/* 0034 */ lhu    $t9, 0xB0($a0)
/* 0038 */ ori    $t0, $t9, 0x6000
/* 003C */ sh     $t0, 0xB0($a0)
/* 0040 */ jr     $ra
/* 0044 */ nop

# export 1
glabel VFP_Block1_control
/* 0048 */ lui    $gp, 0x0
/* 004C */ ori    $gp, $gp, 0x0
/* 0050 */ nop
/* 0054 */ addiu  $sp, $sp, -0x68
/* 0058 */ sw     $s0, 0x28($sp)
/* 005C */ or     $s0, $a0, $zero
/* 0060 */ sw     $ra, 0x34($sp)
/* 0064 */ sw     $gp, 0x30($sp)
/* 0068 */ sw     $s1, 0x2C($sp)
/* 006C */ lw     $s1, 0xB8($s0)
/* 0070 */ lw     $t9, GOT_func_800147EC($gp)
/* 0074 */ sw     $zero, 0x5C($sp)
/* 0078 */ lh     $a0, 0x0($s1)
/* 007C */ jalr   $t9
/* 0080 */ nop
/* 0084 */ bnez   $v0, .L11C
/* 0088 */ lw     $gp, 0x30($sp)
/* 008C */ lw     $t9, GOT_func_80025F40($gp)
/* 0090 */ or     $a0, $s0, $zero
/* 0094 */ addiu  $a1, $sp, 0x5C
/* 0098 */ or     $a2, $zero, $zero
/* 009C */ jalr   $t9
/* 00A0 */ or     $a3, $zero, $zero
/* 00A4 */ beqz   $v0, .L28C
/* 00A8 */ lw     $gp, 0x30($sp)
/* 00AC */ lw     $t6, 0x5C($sp)
/* 00B0 */ beql   $t6, $zero, .L290
/* 00B4 */ lw     $ra, 0x34($sp)
/* 00B8 */ lh     $t7, 0x46($t6)
/* 00BC */ addiu  $at, $zero, 0x14B
/* 00C0 */ bnel   $t7, $at, .L290
/* 00C4 */ lw     $ra, 0x34($sp)
/* 00C8 */ lw     $t9, GOT_func_80014670($gp)
/* 00CC */ lh     $a0, 0x0($s1)
/* 00D0 */ addiu  $a1, $zero, 0x1
/* 00D4 */ jalr   $t9
/* 00D8 */ nop
/* 00DC */ lw     $gp, 0x30($sp)
/* 00E0 */ sw     $zero, 0x10($sp)
/* 00E4 */ sw     $zero, 0x14($sp)
/* 00E8 */ lw     $t8, GOT_gDLL_amsfx($gp)
/* 00EC */ sw     $zero, 0x18($sp)
/* 00F0 */ or     $a0, $s0, $zero
/* 00F4 */ lw     $t8, 0x0($t8)
/* 00F8 */ addiu  $a1, $zero, 0x424
/* 00FC */ addiu  $a2, $zero, 0x7F
/* 0100 */ lw     $t9, 0x0($t8)
/* 0104 */ or     $a3, $zero, $zero
/* 0108 */ lw     $t9, 0xC($t9)  # gDLL_amsfx[2]
/* 010C */ jalr   $t9
/* 0110 */ nop
/* 0114 */ b      .L28C
/* 0118 */ lw     $gp, 0x30($sp)
.L11C:
/* 011C */ lui    $at, 0x4100
/* 0120 */ mtc1   $at, $f6
/* 0124 */ lui    $at, 0x41A0
/* 0128 */ mtc1   $at, $f8
/* 012C */ lw     $t1, GOT_gDLL_partfx($gp)
/* 0130 */ lui    $at, 0x3F80
/* 0134 */ mtc1   $zero, $f4
/* 0138 */ mtc1   $at, $f10
/* 013C */ lw     $t1, 0x0($t1)
/* 0140 */ addiu  $t0, $zero, -0x1
/* 0144 */ sh     $zero, 0x44($sp)
/* 0148 */ sh     $zero, 0x46($sp)
/* 014C */ sh     $zero, 0x48($sp)
/* 0150 */ sw     $t0, 0x10($sp)
/* 0154 */ sw     $zero, 0x14($sp)
/* 0158 */ swc1   $f6, 0x54($sp)
/* 015C */ swc1   $f8, 0x50($sp)
/* 0160 */ swc1   $f4, 0x58($sp)
/* 0164 */ swc1   $f10, 0x4C($sp)
/* 0168 */ lw     $t2, 0x0($t1)
/* 016C */ or     $a0, $s0, $zero
/* 0170 */ addiu  $a1, $zero, 0x3A5
/* 0174 */ lw     $t9, 0x8($t2)  # gDLL_partfx[1]
/* 0178 */ addiu  $a2, $sp, 0x44
/* 017C */ addiu  $a3, $zero, 0x4
/* 0180 */ jalr   $t9
/* 0184 */ nop
/* 0188 */ lw     $gp, 0x30($sp)
/* 018C */ addiu  $t3, $zero, -0x1
/* 0190 */ sw     $t3, 0x10($sp)
/* 0194 */ lw     $t4, GOT_gDLL_partfx($gp)
/* 0198 */ sw     $zero, 0x14($sp)
/* 019C */ or     $a0, $s0, $zero
/* 01A0 */ lw     $t4, 0x0($t4)
/* 01A4 */ addiu  $a1, $zero, 0x3A6
/* 01A8 */ addiu  $a2, $sp, 0x44
/* 01AC */ lw     $t5, 0x0($t4)
/* 01B0 */ addiu  $a3, $zero, 0x4
/* 01B4 */ lw     $t9, 0x8($t5)  # gDLL_partfx[1]
/* 01B8 */ jalr   $t9
/* 01BC */ nop
/* 01C0 */ lw     $gp, 0x30($sp)
/* 01C4 */ lw     $t9, GOT_func_80023914($gp)
/* 01C8 */ jalr   $t9
/* 01CC */ nop
/* 01D0 */ lw     $gp, 0x30($sp)
/* 01D4 */ addiu  $a0, $v0, 0x18
/* 01D8 */ addiu  $a1, $s0, 0x18
/* 01DC */ lw     $t9, GOT_func_8001621C($gp)
/* 01E0 */ jalr   $t9
/* 01E4 */ nop
/* 01E8 */ lw     $a0, 0x4($s1)
/* 01EC */ lw     $gp, 0x30($sp)
/* 01F0 */ lui    $at, 0x42B4
/* 01F4 */ bnel   $a0, $zero, .L258
/* 01F8 */ mtc1   $at, $f18
/* 01FC */ lui    $at, 0x42B4
/* 0200 */ mtc1   $at, $f16
/* 0204 */ nop
/* 0208 */ c.lt.s $f0, $f16
/* 020C */ nop
/* 0210 */ bc1fl  .L290
/* 0214 */ lw     $ra, 0x34($sp)
/* 0218 */ lw     $t6, GOT_gDLL_amsfx($gp)
/* 021C */ sw     $zero, 0x10($sp)
/* 0220 */ sw     $zero, 0x14($sp)
/* 0224 */ lw     $t6, 0x0($t6)
/* 0228 */ sw     $zero, 0x18($sp)
/* 022C */ or     $a0, $s0, $zero
/* 0230 */ lw     $t7, 0x0($t6)
/* 0234 */ addiu  $a1, $zero, 0x1D3
/* 0238 */ addiu  $a2, $zero, 0x7F
/* 023C */ lw     $t9, 0xC($t7)  # gDLL_amsfx[2]
/* 0240 */ addiu  $a3, $s1, 0x4
/* 0244 */ jalr   $t9
/* 0248 */ nop
/* 024C */ b      .L28C
/* 0250 */ lw     $gp, 0x30($sp)
/* 0254 */ mtc1   $at, $f18
.L258:
/* 0258 */ nop
/* 025C */ c.le.s $f18, $f0
/* 0260 */ nop
/* 0264 */ bc1fl  .L290
/* 0268 */ lw     $ra, 0x34($sp)
/* 026C */ lw     $t8, GOT_gDLL_amsfx($gp)
/* 0270 */ lw     $t8, 0x0($t8)
/* 0274 */ lw     $t0, 0x0($t8)
/* 0278 */ lw     $t9, 0x1C($t0)  # gDLL_amsfx[6]
/* 027C */ jalr   $t9
/* 0280 */ nop
/* 0284 */ lw     $gp, 0x30($sp)
/* 0288 */ sw     $zero, 0x4($s1)
.L28C:
/* 028C */ lw     $ra, 0x34($sp)
.L290:
/* 0290 */ lw     $s0, 0x28($sp)
/* 0294 */ lw     $s1, 0x2C($sp)
/* 0298 */ jr     $ra
/* 029C */ addiu  $sp, $sp, 0x68

# export 2
glabel VFP_Block1_update
/* 02A0 */ sw     $a0, 0x0($sp)
/* 02A4 */ jr     $ra
/* 02A8 */ nop

# export 3
glabel VFP_Block1_print
/* 02AC */ sw     $a0, 0x0($sp)
/* 02B0 */ sw     $a1, 0x4($sp)
/* 02B4 */ sw     $a2, 0x8($sp)
/* 02B8 */ sw     $a3, 0xC($sp)
/* 02BC */ jr     $ra
/* 02C0 */ nop

# export 4
glabel VFP_Block1_free
/* 02C4 */ lui    $gp, 0x0
/* 02C8 */ ori    $gp, $gp, 0x0
/* 02CC */ nop
/* 02D0 */ addiu  $sp, $sp, -0x20
/* 02D4 */ sw     $ra, 0x1C($sp)
/* 02D8 */ sw     $gp, 0x18($sp)
/* 02DC */ sw     $a1, 0x24($sp)
/* 02E0 */ lw     $t6, GOT_gDLL_expgfx($gp)
/* 02E4 */ lw     $t6, 0x0($t6)
/* 02E8 */ lw     $t7, 0x0($t6)
/* 02EC */ lw     $t9, 0x18($t7)  # gDLL_expgfx[5]
/* 02F0 */ jalr   $t9
/* 02F4 */ nop
/* 02F8 */ lw     $gp, 0x18($sp)
/* 02FC */ lw     $ra, 0x1C($sp)
/* 0300 */ addiu  $sp, $sp, 0x20
/* 0304 */ jr     $ra
/* 0308 */ nop

# export 5
glabel VFP_Block1_getModelFlags
/* 030C */ sw     $a0, 0x0($sp)
/* 0310 */ or     $v0, $zero, $zero
/* 0314 */ jr     $ra
/* 0318 */ nop

# export 6
glabel VFP_Block1_getStateSize
/* 031C */ sw     $a0, 0x0($sp)
/* 0320 */ sw     $a1, 0x4($sp)
/* 0324 */ addiu  $v0, $zero, 0x8
/* 0328 */ jr     $ra
/* 032C */ nop
