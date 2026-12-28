# DLL 655 (id 0x81BE): DFP_Platform1 (objects: DFP_Platform1)
# text 0x2E0, rodata 0x0, data 0x0, bss 0x0
.include "dll.inc"

dll_header 7, 1, 0
dll_ctor   DFP_Platform1_ctor
dll_dtor   DFP_Platform1_dtor
dll_export DFP_Platform1_setup  # 0
dll_export DFP_Platform1_control  # 1
dll_export DFP_Platform1_update  # 2
dll_export DFP_Platform1_print  # 3
dll_export DFP_Platform1_free  # 4
dll_export DFP_Platform1_getModelFlags  # 5
dll_export DFP_Platform1_getStateSize  # 6
dll_header_end

dll_got
got_import func_800147EC, 0x10
got_import D_8008C958, 0x14
got_import func_80035000, 0x18
got_import gDLL_expgfx, 0x1C
dll_gp_relocs
    .word DFP_Platform1_setup
    .word DFP_Platform1_control
    .word DFP_Platform1_print
    .word DFP_Platform1_free
dll_data_relocs
dll_got_end

dll_text

glabel DFP_Platform1_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel DFP_Platform1_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel DFP_Platform1_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x28
/* 0028 */ sw     $a2, 0x30($sp)
/* 002C */ or     $a2, $a0, $zero
/* 0030 */ sw     $ra, 0x1C($sp)
/* 0034 */ sw     $gp, 0x18($sp)
/* 0038 */ sw     $a0, 0x28($sp)
/* 003C */ lb     $t6, 0x18($a1)
/* 0040 */ lw     $v1, 0xB8($a2)
/* 0044 */ sll    $t7, $t6, 8
/* 0048 */ sh     $t7, 0x0($a2)
/* 004C */ lh     $t8, 0x1A($a1)
/* 0050 */ sh     $t8, 0x4($a2)
/* 0054 */ lh     $t9, 0x1E($a1)
/* 0058 */ sh     $t9, 0x0($v1)
/* 005C */ lh     $t0, 0x20($a1)
/* 0060 */ lh     $a0, 0x0($v1)
/* 0064 */ sh     $t0, 0x2($v1)
/* 0068 */ lb     $t1, 0x19($a1)
/* 006C */ sb     $t1, 0x4($v1)
/* 0070 */ lw     $t9, GOT_func_800147EC($gp)
/* 0074 */ sw     $a2, 0x28($sp)
/* 0078 */ sw     $v1, 0x24($sp)
/* 007C */ jalr   $t9
/* 0080 */ nop
/* 0084 */ lw     $gp, 0x18($sp)
/* 0088 */ lw     $v1, 0x24($sp)
/* 008C */ bnez   $v0, .LA8
/* 0090 */ lw     $a2, 0x28($sp)
/* 0094 */ lui    $at, 0x4316
/* 0098 */ mtc1   $at, $f6
/* 009C */ lwc1   $f4, 0x14($a2)
/* 00A0 */ add.s  $f8, $f4, $f6
/* 00A4 */ swc1   $f8, 0x14($a2)
.LA8:
/* 00A8 */ lw     $t9, GOT_func_800147EC($gp)
/* 00AC */ lh     $a0, 0x2($v1)
/* 00B0 */ sw     $a2, 0x28($sp)
/* 00B4 */ jalr   $t9
/* 00B8 */ nop
/* 00BC */ lw     $gp, 0x18($sp)
/* 00C0 */ bnez   $v0, .LDC
/* 00C4 */ lw     $a2, 0x28($sp)
/* 00C8 */ lui    $at, 0x4348
/* 00CC */ mtc1   $at, $f16
/* 00D0 */ lwc1   $f10, 0x10($a2)
/* 00D4 */ sub.s  $f18, $f10, $f16
/* 00D8 */ swc1   $f18, 0x10($a2)
.LDC:
/* 00DC */ lhu    $t2, 0xB0($a2)
/* 00E0 */ ori    $t3, $t2, 0x2000
/* 00E4 */ sh     $t3, 0xB0($a2)
/* 00E8 */ lw     $ra, 0x1C($sp)
/* 00EC */ jr     $ra
/* 00F0 */ addiu  $sp, $sp, 0x28

# export 1
glabel DFP_Platform1_control
/* 00F4 */ lui    $gp, 0x0
/* 00F8 */ ori    $gp, $gp, 0x0
/* 00FC */ nop
/* 0100 */ addiu  $sp, $sp, -0x28
/* 0104 */ sw     $ra, 0x1C($sp)
/* 0108 */ sw     $gp, 0x18($sp)
/* 010C */ or     $a1, $a0, $zero
/* 0110 */ lw     $a2, 0xB8($a1)
/* 0114 */ lw     $t9, GOT_func_800147EC($gp)
/* 0118 */ lw     $v1, 0x4C($a1)
/* 011C */ lh     $a0, 0x0($a2)
/* 0120 */ sw     $a1, 0x28($sp)
/* 0124 */ sw     $a2, 0x20($sp)
/* 0128 */ jalr   $t9
/* 012C */ sw     $v1, 0x24($sp)
/* 0130 */ lw     $gp, 0x18($sp)
/* 0134 */ lw     $v1, 0x24($sp)
/* 0138 */ lw     $a1, 0x28($sp)
/* 013C */ beqz   $v0, .L18C
/* 0140 */ lw     $a2, 0x20($sp)
/* 0144 */ lwc1   $f12, 0x14($a1)
/* 0148 */ lwc1   $f4, 0x10($v1)
/* 014C */ c.eq.s $f4, $f12
/* 0150 */ nop
/* 0154 */ bc1t   .L18C
/* 0158 */ nop
/* 015C */ lw     $at, GOT_D_8008C958($gp)
/* 0160 */ lwc1   $f0, 0x0($at)
/* 0164 */ add.s  $f6, $f0, $f0
/* 0168 */ sub.s  $f8, $f12, $f6
/* 016C */ swc1   $f8, 0x14($a1)
/* 0170 */ lwc1   $f10, 0x14($a1)
/* 0174 */ lwc1   $f2, 0x10($v1)
/* 0178 */ c.le.s $f10, $f2
/* 017C */ nop
/* 0180 */ bc1f   .L18C
/* 0184 */ nop
/* 0188 */ swc1   $f2, 0x14($a1)
.L18C:
/* 018C */ lw     $t9, GOT_func_800147EC($gp)
/* 0190 */ lh     $a0, 0x2($a2)
/* 0194 */ sw     $a1, 0x28($sp)
/* 0198 */ jalr   $t9
/* 019C */ sw     $v1, 0x24($sp)
/* 01A0 */ lw     $gp, 0x18($sp)
/* 01A4 */ lw     $v1, 0x24($sp)
/* 01A8 */ beqz   $v0, .L1F8
/* 01AC */ lw     $a1, 0x28($sp)
/* 01B0 */ lwc1   $f12, 0x10($a1)
/* 01B4 */ lwc1   $f16, 0xC($v1)
/* 01B8 */ c.eq.s $f16, $f12
/* 01BC */ nop
/* 01C0 */ bc1tl  .L1FC
/* 01C4 */ lw     $ra, 0x1C($sp)
/* 01C8 */ lw     $at, GOT_D_8008C958($gp)
/* 01CC */ lwc1   $f0, 0x0($at)
/* 01D0 */ add.s  $f18, $f0, $f0
/* 01D4 */ add.s  $f4, $f12, $f18
/* 01D8 */ swc1   $f4, 0x10($a1)
/* 01DC */ lwc1   $f6, 0x10($a1)
/* 01E0 */ lwc1   $f2, 0xC($v1)
/* 01E4 */ c.le.s $f2, $f6
/* 01E8 */ nop
/* 01EC */ bc1fl  .L1FC
/* 01F0 */ lw     $ra, 0x1C($sp)
/* 01F4 */ swc1   $f2, 0x10($a1)
.L1F8:
/* 01F8 */ lw     $ra, 0x1C($sp)
.L1FC:
/* 01FC */ addiu  $sp, $sp, 0x28
/* 0200 */ jr     $ra
/* 0204 */ nop

# export 2
glabel DFP_Platform1_update
/* 0208 */ sw     $a0, 0x0($sp)
/* 020C */ jr     $ra
/* 0210 */ nop

# export 3
glabel DFP_Platform1_print
/* 0214 */ lui    $gp, 0x0
/* 0218 */ ori    $gp, $gp, 0x0
/* 021C */ nop
/* 0220 */ addiu  $sp, $sp, -0x28
/* 0224 */ sw     $ra, 0x24($sp)
/* 0228 */ sw     $gp, 0x20($sp)
/* 022C */ lb     $t6, 0x3F($sp)
/* 0230 */ lw     $t7, 0x38($sp)
/* 0234 */ lui    $at, 0x3F80
/* 0238 */ beql   $t6, $zero, .L25C
/* 023C */ lw     $ra, 0x24($sp)
/* 0240 */ lw     $t9, GOT_func_80035000($gp)
/* 0244 */ mtc1   $at, $f18
/* 0248 */ sw     $t7, 0x10($sp)
/* 024C */ jalr   $t9
/* 0250 */ swc1   $f18, 0x14($sp)
/* 0254 */ lw     $gp, 0x20($sp)
/* 0258 */ lw     $ra, 0x24($sp)
.L25C:
/* 025C */ addiu  $sp, $sp, 0x28
/* 0260 */ jr     $ra
/* 0264 */ nop

# export 4
glabel DFP_Platform1_free
/* 0268 */ lui    $gp, 0x0
/* 026C */ ori    $gp, $gp, 0x0
/* 0270 */ nop
/* 0274 */ addiu  $sp, $sp, -0x20
/* 0278 */ sw     $ra, 0x1C($sp)
/* 027C */ sw     $gp, 0x18($sp)
/* 0280 */ sw     $a1, 0x24($sp)
/* 0284 */ lw     $t6, GOT_gDLL_expgfx($gp)
/* 0288 */ lw     $t6, 0x0($t6)
/* 028C */ lw     $t7, 0x0($t6)
/* 0290 */ lw     $t9, 0x18($t7)  # gDLL_expgfx[5]
/* 0294 */ jalr   $t9
/* 0298 */ nop
/* 029C */ lw     $gp, 0x18($sp)
/* 02A0 */ lw     $ra, 0x1C($sp)
/* 02A4 */ addiu  $sp, $sp, 0x20
/* 02A8 */ jr     $ra
/* 02AC */ nop

# export 5
glabel DFP_Platform1_getModelFlags
/* 02B0 */ sw     $a0, 0x0($sp)
/* 02B4 */ or     $v0, $zero, $zero
/* 02B8 */ jr     $ra
/* 02BC */ nop

# export 6
glabel DFP_Platform1_getStateSize
/* 02C0 */ sw     $a0, 0x0($sp)
/* 02C4 */ sw     $a1, 0x4($sp)
/* 02C8 */ addiu  $v0, $zero, 0x8
/* 02CC */ jr     $ra
/* 02D0 */ nop
/* 02D4 */ nop
/* 02D8 */ nop
/* 02DC */ nop
