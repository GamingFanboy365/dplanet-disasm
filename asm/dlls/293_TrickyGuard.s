# DLL 293 (id 0x8054): TrickyGuard (objects: TrickyGuard)
# text 0x220, rodata 0x0, data 0x0, bss 0x0
.include "dll.inc"

dll_header 7, 1, 0
dll_ctor   TrickyGuard_ctor
dll_dtor   TrickyGuard_dtor
dll_export TrickyGuard_setup  # 0
dll_export TrickyGuard_control  # 1
dll_export TrickyGuard_update  # 2
dll_export TrickyGuard_print  # 3
dll_export TrickyGuard_free  # 4
dll_export TrickyGuard_getModelFlags  # 5
dll_export TrickyGuard_getStateSize  # 6
dll_header_end

dll_got
got_import objAddObjectType, 0x10
got_import bitTableGet, 0x14
got_import objGetPlayer, 0x18
got_import objGetSidekick, 0x1C
got_import vec3fDistanceSquared, 0x20
got_import objFreeObjectType, 0x24
dll_gp_relocs
    .word TrickyGuard_setup
    .word TrickyGuard_control
    .word TrickyGuard_free
dll_data_relocs
dll_got_end

dll_text

glabel TrickyGuard_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel TrickyGuard_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel TrickyGuard_setup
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
glabel TrickyGuard_control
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
/* 0098 */ lh     $a1, 0x1A($t7)
/* 009C */ beq    $a1, $at, .LBC
/* 00A0 */ nop
/* 00A4 */ lw     $t9, GOT_bitTableGet($gp)
/* 00A8 */ or     $a0, $a1, $zero
/* 00AC */ jalr   $t9
/* 00B0 */ nop
/* 00B4 */ beqz   $v0, .L17C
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
/* 00DC */ beqz   $v0, .L17C
/* 00E0 */ lw     $gp, 0x18($sp)
/* 00E4 */ sw     $v0, 0x24($sp)
/* 00E8 */ lw     $t8, 0x68($v0)
/* 00EC */ or     $a0, $v0, $zero
/* 00F0 */ lw     $t9, 0x0($t8)
/* 00F4 */ lw     $t9, 0x68($t9)
/* 00F8 */ jalr   $t9
/* 00FC */ nop
/* 0100 */ lw     $gp, 0x18($sp)
/* 0104 */ bnez   $v0, .L17C
/* 0108 */ lw     $a2, 0x24($sp)
/* 010C */ lw     $t9, GOT_vec3fDistanceSquared($gp)
/* 0110 */ lw     $a0, 0x30($sp)
/* 0114 */ lw     $a1, 0x28($sp)
/* 0118 */ sw     $a2, 0x24($sp)
/* 011C */ addiu  $a0, $a0, 0x18
/* 0120 */ jalr   $t9
/* 0124 */ addiu  $a1, $a1, 0x18
/* 0128 */ lw     $t0, 0x2C($sp)
/* 012C */ lw     $gp, 0x18($sp)
/* 0130 */ lw     $a2, 0x24($sp)
/* 0134 */ lbu    $v0, 0x19($t0)
/* 0138 */ multu  $v0, $v0
/* 013C */ mflo   $t1
/* 0140 */ mtc1   $t1, $f4
/* 0144 */ nop
/* 0148 */ cvt.s.w $f6, $f4
/* 014C */ c.le.s $f0, $f6
/* 0150 */ nop
/* 0154 */ bc1fl  .L180
/* 0158 */ lw     $ra, 0x1C($sp)
/* 015C */ lw     $t2, 0x68($a2)
/* 0160 */ or     $a0, $a2, $zero
/* 0164 */ addiu  $a1, $zero, 0x3
/* 0168 */ lw     $t3, 0x0($t2)
/* 016C */ lw     $t9, 0x3C($t3)
/* 0170 */ jalr   $t9
/* 0174 */ nop
/* 0178 */ lw     $gp, 0x18($sp)
.L17C:
/* 017C */ lw     $ra, 0x1C($sp)
.L180:
/* 0180 */ addiu  $sp, $sp, 0x30
/* 0184 */ jr     $ra
/* 0188 */ nop

# export 2
glabel TrickyGuard_update
/* 018C */ sw     $a0, 0x0($sp)
/* 0190 */ jr     $ra
/* 0194 */ nop

# export 3
glabel TrickyGuard_print
/* 0198 */ sw     $a0, 0x0($sp)
/* 019C */ sw     $a1, 0x4($sp)
/* 01A0 */ sw     $a2, 0x8($sp)
/* 01A4 */ sw     $a3, 0xC($sp)
/* 01A8 */ jr     $ra
/* 01AC */ nop

# export 4
glabel TrickyGuard_free
/* 01B0 */ lui    $gp, 0x0
/* 01B4 */ ori    $gp, $gp, 0x0
/* 01B8 */ nop
/* 01BC */ addiu  $sp, $sp, -0x20
/* 01C0 */ sw     $ra, 0x1C($sp)
/* 01C4 */ sw     $gp, 0x18($sp)
/* 01C8 */ sw     $a1, 0x24($sp)
/* 01CC */ lw     $t9, GOT_objFreeObjectType($gp)
/* 01D0 */ addiu  $a1, $zero, 0x33
/* 01D4 */ jalr   $t9
/* 01D8 */ nop
/* 01DC */ lw     $gp, 0x18($sp)
/* 01E0 */ lw     $ra, 0x1C($sp)
/* 01E4 */ addiu  $sp, $sp, 0x20
/* 01E8 */ jr     $ra
/* 01EC */ nop

# export 5
glabel TrickyGuard_getModelFlags
/* 01F0 */ sw     $a0, 0x0($sp)
/* 01F4 */ or     $v0, $zero, $zero
/* 01F8 */ jr     $ra
/* 01FC */ nop

# export 6
glabel TrickyGuard_getStateSize
/* 0200 */ sw     $a0, 0x0($sp)
/* 0204 */ sw     $a1, 0x4($sp)
/* 0208 */ or     $v0, $zero, $zero
/* 020C */ jr     $ra
/* 0210 */ nop
/* 0214 */ nop
/* 0218 */ nop
/* 021C */ nop
