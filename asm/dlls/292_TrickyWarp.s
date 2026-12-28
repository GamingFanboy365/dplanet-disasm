# DLL 292 (id 0x8053): TrickyWarp (objects: TrickyWarp)
# text 0x230, rodata 0x0, data 0x0, bss 0x0
.include "dll.inc"

dll_header 7, 1, 0
dll_ctor   TrickyWarp_ctor
dll_dtor   TrickyWarp_dtor
dll_export TrickyWarp_setup  # 0
dll_export TrickyWarp_control  # 1
dll_export TrickyWarp_update  # 2
dll_export TrickyWarp_print  # 3
dll_export TrickyWarp_free  # 4
dll_export TrickyWarp_getModelFlags  # 5
dll_export TrickyWarp_getStateSize  # 6
dll_header_end

dll_got
got_import objAddObjectType, 0x10
got_import bitTableGet, 0x14
got_import objGetPlayer, 0x18
got_import objGetSidekick, 0x1C
got_import vec3fDistanceSquared, 0x20
got_import objDrawModel, 0x24
got_import objFreeObjectType, 0x28
dll_gp_relocs
    .word TrickyWarp_setup
    .word TrickyWarp_control
    .word TrickyWarp_print
    .word TrickyWarp_free
dll_data_relocs
dll_got_end

dll_text

glabel TrickyWarp_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel TrickyWarp_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel TrickyWarp_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x20
/* 0028 */ sw     $a2, 0x28($sp)
/* 002C */ or     $a2, $a1, $zero
/* 0030 */ sw     $ra, 0x1C($sp)
/* 0034 */ sw     $gp, 0x18($sp)
/* 0038 */ sw     $a1, 0x24($sp)
/* 003C */ lbu    $t6, 0x18($a2)
/* 0040 */ addiu  $a1, $zero, 0x33
/* 0044 */ sll    $t7, $t6, 8
/* 0048 */ sh     $t7, 0x0($a0)
/* 004C */ lw     $t9, GOT_objAddObjectType($gp)
/* 0050 */ jalr   $t9
/* 0054 */ nop
/* 0058 */ lw     $gp, 0x18($sp)
/* 005C */ lw     $ra, 0x1C($sp)
/* 0060 */ addiu  $sp, $sp, 0x20
/* 0064 */ jr     $ra
/* 0068 */ nop

# export 1
glabel TrickyWarp_control
/* 006C */ lui    $gp, 0x0
/* 0070 */ ori    $gp, $gp, 0x0
/* 0074 */ nop
/* 0078 */ addiu  $sp, $sp, -0x30
/* 007C */ sw     $ra, 0x1C($sp)
/* 0080 */ sw     $gp, 0x18($sp)
/* 0084 */ sw     $a0, 0x30($sp)
/* 0088 */ lw     $t6, 0x30($sp)
/* 008C */ addiu  $at, $zero, -0x1
/* 0090 */ lw     $t7, 0x4C($t6)
/* 0094 */ sw     $t7, 0x2C($sp)
/* 0098 */ lh     $a1, 0x20($t7)
/* 009C */ beq    $a1, $at, .LBC
/* 00A0 */ nop
/* 00A4 */ lw     $t9, GOT_bitTableGet($gp)
/* 00A8 */ or     $a0, $a1, $zero
/* 00AC */ jalr   $t9
/* 00B0 */ nop
/* 00B4 */ beqz   $v0, .L154
/* 00B8 */ lw     $gp, 0x18($sp)
.LBC:
/* 00BC */ lw     $t9, GOT_objGetPlayer($gp)
/* 00C0 */ jalr   $t9
/* 00C4 */ nop
/* 00C8 */ lw     $gp, 0x18($sp)
/* 00CC */ sw     $v0, 0x28($sp)
/* 00D0 */ lw     $t9, GOT_objGetSidekick($gp)
/* 00D4 */ jalr   $t9
/* 00D8 */ nop
/* 00DC */ beqz   $v0, .L154
/* 00E0 */ lw     $gp, 0x18($sp)
/* 00E4 */ lw     $t9, GOT_vec3fDistanceSquared($gp)
/* 00E8 */ lw     $a0, 0x30($sp)
/* 00EC */ lw     $a1, 0x28($sp)
/* 00F0 */ sw     $v0, 0x24($sp)
/* 00F4 */ addiu  $a0, $a0, 0x18
/* 00F8 */ jalr   $t9
/* 00FC */ addiu  $a1, $a1, 0x18
/* 0100 */ lw     $t8, 0x2C($sp)
/* 0104 */ lw     $gp, 0x18($sp)
/* 0108 */ lw     $a2, 0x24($sp)
/* 010C */ lh     $v0, 0x1A($t8)
/* 0110 */ multu  $v0, $v0
/* 0114 */ mflo   $t9
/* 0118 */ mtc1   $t9, $f4
/* 011C */ nop
/* 0120 */ cvt.s.w $f6, $f4
/* 0124 */ c.le.s $f0, $f6
/* 0128 */ nop
/* 012C */ bc1fl  .L158
/* 0130 */ lw     $ra, 0x1C($sp)
/* 0134 */ lw     $t0, 0x68($a2)
/* 0138 */ or     $a0, $a2, $zero
/* 013C */ addiu  $a1, $zero, 0x1
/* 0140 */ lw     $t1, 0x0($t0)
/* 0144 */ lw     $t9, 0x3C($t1)
/* 0148 */ jalr   $t9
/* 014C */ nop
/* 0150 */ lw     $gp, 0x18($sp)
.L154:
/* 0154 */ lw     $ra, 0x1C($sp)
.L158:
/* 0158 */ addiu  $sp, $sp, 0x30
/* 015C */ jr     $ra
/* 0160 */ nop

# export 2
glabel TrickyWarp_update
/* 0164 */ sw     $a0, 0x0($sp)
/* 0168 */ jr     $ra
/* 016C */ nop

# export 3
glabel TrickyWarp_print
/* 0170 */ lui    $gp, 0x0
/* 0174 */ ori    $gp, $gp, 0x0
/* 0178 */ nop
/* 017C */ addiu  $sp, $sp, -0x28
/* 0180 */ sw     $ra, 0x24($sp)
/* 0184 */ sw     $gp, 0x20($sp)
/* 0188 */ lb     $t6, 0x3F($sp)
/* 018C */ lw     $t7, 0x38($sp)
/* 0190 */ lui    $at, 0x3F80
/* 0194 */ beql   $t6, $zero, .L1B8
/* 0198 */ lw     $ra, 0x24($sp)
/* 019C */ lw     $t9, GOT_objDrawModel($gp)
/* 01A0 */ mtc1   $at, $f18
/* 01A4 */ sw     $t7, 0x10($sp)
/* 01A8 */ jalr   $t9
/* 01AC */ swc1   $f18, 0x14($sp)
/* 01B0 */ lw     $gp, 0x20($sp)
/* 01B4 */ lw     $ra, 0x24($sp)
.L1B8:
/* 01B8 */ addiu  $sp, $sp, 0x28
/* 01BC */ jr     $ra
/* 01C0 */ nop

# export 4
glabel TrickyWarp_free
/* 01C4 */ lui    $gp, 0x0
/* 01C8 */ ori    $gp, $gp, 0x0
/* 01CC */ nop
/* 01D0 */ addiu  $sp, $sp, -0x20
/* 01D4 */ sw     $ra, 0x1C($sp)
/* 01D8 */ sw     $gp, 0x18($sp)
/* 01DC */ sw     $a1, 0x24($sp)
/* 01E0 */ lw     $t9, GOT_objFreeObjectType($gp)
/* 01E4 */ addiu  $a1, $zero, 0x33
/* 01E8 */ jalr   $t9
/* 01EC */ nop
/* 01F0 */ lw     $gp, 0x18($sp)
/* 01F4 */ lw     $ra, 0x1C($sp)
/* 01F8 */ addiu  $sp, $sp, 0x20
/* 01FC */ jr     $ra
/* 0200 */ nop

# export 5
glabel TrickyWarp_getModelFlags
/* 0204 */ sw     $a0, 0x0($sp)
/* 0208 */ or     $v0, $zero, $zero
/* 020C */ jr     $ra
/* 0210 */ nop

# export 6
glabel TrickyWarp_getStateSize
/* 0214 */ sw     $a0, 0x0($sp)
/* 0218 */ sw     $a1, 0x4($sp)
/* 021C */ or     $v0, $zero, $zero
/* 0220 */ jr     $ra
/* 0224 */ nop
/* 0228 */ nop
/* 022C */ nop
