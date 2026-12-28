# DLL 634 (id 0x81A9): VFP_flamepoint (objects: VFP_flamepoint)
# text 0x2B0, rodata 0x0, data 0x0, bss 0x0
.include "dll.inc"

dll_header 8, 1, 0
dll_ctor   VFP_flamepoint_ctor
dll_dtor   VFP_flamepoint_dtor
dll_export VFP_flamepoint_setup  # 0
dll_export VFP_flamepoint_control  # 1
dll_export VFP_flamepoint_update  # 2
dll_export VFP_flamepoint_print  # 3
dll_export VFP_flamepoint_free  # 4
dll_export VFP_flamepoint_getModelFlags  # 5
dll_export VFP_flamepoint_getStateSize  # 6
dll_export VFP_flamepoint_takeDamage  # 7
dll_header_end

dll_got
got_import objAddObjectType, 0x10
got_import bitTableSet, 0x14
got_import objGetSidekick, 0x18
got_import objGetPlayer, 0x1C
got_import vec3fDistanceSquared, 0x20
got_import objDrawModel, 0x24
got_import objFreeObjectType, 0x28
dll_gp_relocs
    .word VFP_flamepoint_setup
    .word VFP_flamepoint_control
    .word VFP_flamepoint_print
    .word VFP_flamepoint_free
dll_data_relocs
dll_got_end

dll_text

glabel VFP_flamepoint_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel VFP_flamepoint_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel VFP_flamepoint_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x20
/* 0028 */ sw     $a2, 0x28($sp)
/* 002C */ or     $a2, $a1, $zero
/* 0030 */ sw     $ra, 0x1C($sp)
/* 0034 */ sw     $gp, 0x18($sp)
/* 0038 */ sw     $a1, 0x24($sp)
/* 003C */ lw     $v0, 0xB8($a0)
/* 0040 */ lh     $t6, 0x1A($a2)
/* 0044 */ addiu  $a1, $zero, 0x33
/* 0048 */ sb     $t6, 0x2($v0)
/* 004C */ lh     $t7, 0x1C($a2)
/* 0050 */ sb     $t7, 0x4($v0)
/* 0054 */ lh     $t8, 0x1E($a2)
/* 0058 */ sh     $t8, 0x0($v0)
/* 005C */ lw     $t9, GOT_objAddObjectType($gp)
/* 0060 */ sw     $a0, 0x20($sp)
/* 0064 */ jalr   $t9
/* 0068 */ nop
/* 006C */ lw     $a0, 0x20($sp)
/* 0070 */ lw     $gp, 0x18($sp)
/* 0074 */ lhu    $t9, 0xB0($a0)
/* 0078 */ ori    $t0, $t9, 0x6000
/* 007C */ sh     $t0, 0xB0($a0)
/* 0080 */ lw     $ra, 0x1C($sp)
/* 0084 */ jr     $ra
/* 0088 */ addiu  $sp, $sp, 0x20

# export 1
glabel VFP_flamepoint_control
/* 008C */ lui    $gp, 0x0
/* 0090 */ ori    $gp, $gp, 0x0
/* 0094 */ nop
/* 0098 */ addiu  $sp, $sp, -0x30
/* 009C */ sw     $ra, 0x1C($sp)
/* 00A0 */ sw     $gp, 0x18($sp)
/* 00A4 */ or     $a3, $a0, $zero
/* 00A8 */ lw     $t6, 0x4C($a3)
/* 00AC */ sw     $t6, 0x28($sp)
/* 00B0 */ lw     $v0, 0xB8($a3)
/* 00B4 */ lb     $v1, 0x3($v0)
/* 00B8 */ bnel   $v1, $zero, .L1B0
/* 00BC */ lw     $ra, 0x1C($sp)
/* 00C0 */ lb     $t7, 0x2($v0)
/* 00C4 */ bgtz   $t7, .L10C
/* 00C8 */ nop
/* 00CC */ bnez   $v1, .L10C
/* 00D0 */ nop
/* 00D4 */ lh     $a0, 0x0($v0)
/* 00D8 */ addiu  $at, $zero, -0x1
/* 00DC */ beql   $a0, $at, .L1B0
/* 00E0 */ lw     $ra, 0x1C($sp)
/* 00E4 */ lw     $t9, GOT_bitTableSet($gp)
/* 00E8 */ addiu  $a1, $zero, 0x1
/* 00EC */ sw     $v0, 0x2C($sp)
/* 00F0 */ jalr   $t9
/* 00F4 */ nop
/* 00F8 */ lw     $v0, 0x2C($sp)
/* 00FC */ lw     $gp, 0x18($sp)
/* 0100 */ addiu  $t8, $zero, 0x1
/* 0104 */ b      .L1AC
/* 0108 */ sb     $t8, 0x3($v0)
.L10C:
/* 010C */ lw     $t9, GOT_objGetSidekick($gp)
/* 0110 */ sw     $a3, 0x30($sp)
/* 0114 */ jalr   $t9
/* 0118 */ nop
/* 011C */ lw     $gp, 0x18($sp)
/* 0120 */ beqz   $v0, .L1AC
/* 0124 */ lw     $a3, 0x30($sp)
/* 0128 */ lw     $t9, GOT_objGetPlayer($gp)
/* 012C */ sw     $v0, 0x24($sp)
/* 0130 */ sw     $a3, 0x30($sp)
/* 0134 */ jalr   $t9
/* 0138 */ nop
/* 013C */ lw     $gp, 0x18($sp)
/* 0140 */ lw     $a3, 0x30($sp)
/* 0144 */ addiu  $a1, $v0, 0x18
/* 0148 */ lw     $t9, GOT_vec3fDistanceSquared($gp)
/* 014C */ addiu  $a0, $a3, 0x18
/* 0150 */ jalr   $t9
/* 0154 */ nop
/* 0158 */ lw     $t9, 0x28($sp)
/* 015C */ lw     $gp, 0x18($sp)
/* 0160 */ lw     $a2, 0x24($sp)
/* 0164 */ lh     $v0, 0x1C($t9)
/* 0168 */ multu  $v0, $v0
/* 016C */ mflo   $t0
/* 0170 */ mtc1   $t0, $f4
/* 0174 */ nop
/* 0178 */ cvt.s.w $f6, $f4
/* 017C */ c.le.s $f0, $f6
/* 0180 */ nop
/* 0184 */ bc1fl  .L1B0
/* 0188 */ lw     $ra, 0x1C($sp)
/* 018C */ lw     $t1, 0x68($a2)
/* 0190 */ or     $a0, $a2, $zero
/* 0194 */ addiu  $a1, $zero, 0x4
/* 0198 */ lw     $t2, 0x0($t1)
/* 019C */ lw     $t9, 0x3C($t2)
/* 01A0 */ jalr   $t9
/* 01A4 */ nop
/* 01A8 */ lw     $gp, 0x18($sp)
.L1AC:
/* 01AC */ lw     $ra, 0x1C($sp)
.L1B0:
/* 01B0 */ addiu  $sp, $sp, 0x30
/* 01B4 */ jr     $ra
/* 01B8 */ nop

# export 2
glabel VFP_flamepoint_update
/* 01BC */ sw     $a0, 0x0($sp)
/* 01C0 */ jr     $ra
/* 01C4 */ nop

# export 3
glabel VFP_flamepoint_print
/* 01C8 */ lui    $gp, 0x0
/* 01CC */ ori    $gp, $gp, 0x0
/* 01D0 */ nop
/* 01D4 */ addiu  $sp, $sp, -0x28
/* 01D8 */ sw     $ra, 0x24($sp)
/* 01DC */ sw     $gp, 0x20($sp)
/* 01E0 */ lb     $t6, 0x3F($sp)
/* 01E4 */ lw     $t7, 0x38($sp)
/* 01E8 */ lui    $at, 0x3F80
/* 01EC */ beql   $t6, $zero, .L210
/* 01F0 */ lw     $ra, 0x24($sp)
/* 01F4 */ lw     $t9, GOT_objDrawModel($gp)
/* 01F8 */ mtc1   $at, $f18
/* 01FC */ sw     $t7, 0x10($sp)
/* 0200 */ jalr   $t9
/* 0204 */ swc1   $f18, 0x14($sp)
/* 0208 */ lw     $gp, 0x20($sp)
/* 020C */ lw     $ra, 0x24($sp)
.L210:
/* 0210 */ addiu  $sp, $sp, 0x28
/* 0214 */ jr     $ra
/* 0218 */ nop

# export 4
glabel VFP_flamepoint_free
/* 021C */ lui    $gp, 0x0
/* 0220 */ ori    $gp, $gp, 0x0
/* 0224 */ nop
/* 0228 */ addiu  $sp, $sp, -0x20
/* 022C */ sw     $ra, 0x1C($sp)
/* 0230 */ sw     $gp, 0x18($sp)
/* 0234 */ sw     $a1, 0x24($sp)
/* 0238 */ lw     $t9, GOT_objFreeObjectType($gp)
/* 023C */ addiu  $a1, $zero, 0x33
/* 0240 */ jalr   $t9
/* 0244 */ nop
/* 0248 */ lw     $gp, 0x18($sp)
/* 024C */ lw     $ra, 0x1C($sp)
/* 0250 */ addiu  $sp, $sp, 0x20
/* 0254 */ jr     $ra
/* 0258 */ nop

# export 5
glabel VFP_flamepoint_getModelFlags
/* 025C */ sw     $a0, 0x0($sp)
/* 0260 */ or     $v0, $zero, $zero
/* 0264 */ jr     $ra
/* 0268 */ nop

# export 6
glabel VFP_flamepoint_getStateSize
/* 026C */ sw     $a0, 0x0($sp)
/* 0270 */ sw     $a1, 0x4($sp)
/* 0274 */ addiu  $v0, $zero, 0x6
/* 0278 */ jr     $ra
/* 027C */ nop

# export 7; takes an amount from its strength, returns 1 when used up
# export 7
glabel VFP_flamepoint_takeDamage
/* 0280 */ lw     $v0, 0xB8($a0)
/* 0284 */ lb     $t6, 0x2($v0)
/* 0288 */ subu   $t7, $t6, $a1
/* 028C */ sb     $t7, 0x2($v0)
/* 0290 */ lb     $t8, 0x2($v0)
/* 0294 */ or     $v0, $zero, $zero
/* 0298 */ bgtz   $t8, .L2A8
/* 029C */ nop
/* 02A0 */ jr     $ra
/* 02A4 */ addiu  $v0, $zero, 0x1
.L2A8:
/* 02A8 */ jr     $ra
/* 02AC */ nop
