# DLL 668 (id 0x81CB): DBDiamond (objects: DBDiamond)
# text 0x2E0, rodata 0x0, data 0x0, bss 0x0
.include "dll.inc"

dll_header 7, 1, 0
dll_ctor   DBDiamond_ctor
dll_dtor   DBDiamond_dtor
dll_export DBDiamond_setup  # 0
dll_export DBDiamond_control  # 1
dll_export DBDiamond_update  # 2
dll_export DBDiamond_print  # 3
dll_export DBDiamond_free  # 4
dll_export DBDiamond_getModelFlags  # 5
dll_export DBDiamond_getStateSize  # 6
dll_header_end

dll_got
got_import bitTableGet, 0x10
got_import objAddObjectType, 0x14
got_import objGetPlayer, 0x18
got_import vec3fDistanceXZ, 0x1C
got_import objFreeObjectType, 0x20
got_import bitTableSet, 0x24
got_import objSendMessage, 0x28
got_import objFindJoint, 0x2C
got_import objDrawModel, 0x30
dll_gp_relocs
    .word DBDiamond_setup
    .word DBDiamond_control
    .word DBDiamond_print
    .word DBDiamond_free
dll_data_relocs
dll_got_end

dll_text

glabel DBDiamond_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel DBDiamond_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel DBDiamond_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x28
/* 0028 */ sw     $ra, 0x1C($sp)
/* 002C */ sw     $gp, 0x18($sp)
/* 0030 */ sw     $a0, 0x28($sp)
/* 0034 */ sw     $a1, 0x2C($sp)
/* 0038 */ sw     $a2, 0x30($sp)
/* 003C */ lw     $t6, 0x28($sp)
/* 0040 */ lw     $t7, 0x2C($sp)
/* 0044 */ lw     $t9, GOT_bitTableGet($gp)
/* 0048 */ lw     $v1, 0xB8($t6)
/* 004C */ lh     $a0, 0x1C($t7)
/* 0050 */ jalr   $t9
/* 0054 */ sw     $v1, 0x24($sp)
/* 0058 */ lw     $gp, 0x18($sp)
/* 005C */ beqz   $v0, .L70
/* 0060 */ lw     $v1, 0x24($sp)
/* 0064 */ addiu  $t8, $zero, 0x1
/* 0068 */ b      .LC0
/* 006C */ sb     $t8, 0x0($v1)
.L70:
/* 0070 */ lw     $t9, 0x2C($sp)
/* 0074 */ lh     $a0, 0x24($t9)
/* 0078 */ lw     $t9, GOT_bitTableGet($gp)
/* 007C */ sw     $v1, 0x24($sp)
/* 0080 */ jalr   $t9
/* 0084 */ nop
/* 0088 */ lw     $gp, 0x18($sp)
/* 008C */ beqz   $v0, .LB8
/* 0090 */ lw     $v1, 0x24($sp)
/* 0094 */ addiu  $t0, $zero, 0x2
/* 0098 */ sb     $t0, 0x0($v1)
/* 009C */ lw     $t9, GOT_objAddObjectType($gp)
/* 00A0 */ lw     $a0, 0x28($sp)
/* 00A4 */ addiu  $a1, $zero, 0x27
/* 00A8 */ jalr   $t9
/* 00AC */ nop
/* 00B0 */ b      .LC0
/* 00B4 */ lw     $gp, 0x18($sp)
.LB8:
/* 00B8 */ addiu  $t1, $zero, 0x4
/* 00BC */ sb     $t1, 0x0($v1)
.LC0:
/* 00C0 */ lw     $ra, 0x1C($sp)
/* 00C4 */ addiu  $sp, $sp, 0x28
/* 00C8 */ jr     $ra
/* 00CC */ nop

# export 1
glabel DBDiamond_control
/* 00D0 */ lui    $gp, 0x0
/* 00D4 */ ori    $gp, $gp, 0x0
/* 00D8 */ nop
/* 00DC */ addiu  $sp, $sp, -0x30
/* 00E0 */ sw     $s0, 0x14($sp)
/* 00E4 */ or     $s0, $a0, $zero
/* 00E8 */ sw     $ra, 0x1C($sp)
/* 00EC */ sw     $gp, 0x18($sp)
/* 00F0 */ lw     $t9, GOT_objGetPlayer($gp)
/* 00F4 */ jalr   $t9
/* 00F8 */ nop
/* 00FC */ lw     $t6, 0x4C($s0)
/* 0100 */ addiu  $at, $zero, 0x1
/* 0104 */ lw     $gp, 0x18($sp)
/* 0108 */ sw     $t6, 0x28($sp)
/* 010C */ lw     $a3, 0xB8($s0)
/* 0110 */ lbu    $v1, 0x0($a3)
/* 0114 */ beq    $v1, $at, .L1D0
/* 0118 */ addiu  $at, $zero, 0x2
/* 011C */ bne    $v1, $at, .L1D0
/* 0120 */ nop
/* 0124 */ lbu    $t7, 0xAF($s0)
/* 0128 */ addiu  $a0, $s0, 0x18
/* 012C */ andi   $t8, $t7, 0x1
/* 0130 */ beqz   $t8, .L1D0
/* 0134 */ nop
/* 0138 */ lw     $t9, GOT_vec3fDistanceXZ($gp)
/* 013C */ addiu  $a1, $v0, 0x18
/* 0140 */ sw     $v0, 0x2C($sp)
/* 0144 */ jalr   $t9
/* 0148 */ sw     $a3, 0x24($sp)
/* 014C */ lui    $at, 0x4270
/* 0150 */ mtc1   $at, $f4
/* 0154 */ lw     $gp, 0x18($sp)
/* 0158 */ c.lt.s $f0, $f4
/* 015C */ nop
/* 0160 */ bc1f   .L1D0
/* 0164 */ nop
/* 0168 */ lw     $t9, GOT_objFreeObjectType($gp)
/* 016C */ or     $a0, $s0, $zero
/* 0170 */ addiu  $a1, $zero, 0x27
/* 0174 */ jalr   $t9
/* 0178 */ nop
/* 017C */ lbu    $t9, 0xAF($s0)
/* 0180 */ lw     $gp, 0x18($sp)
/* 0184 */ addiu  $a1, $zero, 0x1
/* 0188 */ ori    $t0, $t9, 0x8
/* 018C */ sb     $t0, 0xAF($s0)
/* 0190 */ lw     $t9, GOT_bitTableSet($gp)
/* 0194 */ lw     $t1, 0x28($sp)
/* 0198 */ jalr   $t9
/* 019C */ lh     $a0, 0x1C($t1)
/* 01A0 */ lw     $gp, 0x18($sp)
/* 01A4 */ lui    $a1, 0x7
/* 01A8 */ ori    $a1, $a1, 0xA
/* 01AC */ lw     $t9, GOT_objSendMessage($gp)
/* 01B0 */ lw     $a0, 0x2C($sp)
/* 01B4 */ or     $a2, $s0, $zero
/* 01B8 */ jalr   $t9
/* 01BC */ lui    $a3, 0x1
/* 01C0 */ lw     $t3, 0x24($sp)
/* 01C4 */ lw     $gp, 0x18($sp)
/* 01C8 */ addiu  $t2, $zero, 0x1
/* 01CC */ sb     $t2, 0x0($t3)
.L1D0:
/* 01D0 */ lw     $t9, GOT_objFindJoint($gp)
/* 01D4 */ or     $a0, $s0, $zero
/* 01D8 */ or     $a1, $zero, $zero
/* 01DC */ jalr   $t9
/* 01E0 */ nop
/* 01E4 */ lh     $t4, 0x2($v0)
/* 01E8 */ lw     $gp, 0x18($sp)
/* 01EC */ addiu  $t5, $t4, 0x650
/* 01F0 */ sh     $t5, 0x2($v0)
/* 01F4 */ lw     $ra, 0x1C($sp)
/* 01F8 */ lw     $s0, 0x14($sp)
/* 01FC */ jr     $ra
/* 0200 */ addiu  $sp, $sp, 0x30

# export 2
glabel DBDiamond_update
/* 0204 */ sw     $a0, 0x0($sp)
/* 0208 */ jr     $ra
/* 020C */ nop

# export 3
glabel DBDiamond_print
/* 0210 */ lui    $gp, 0x0
/* 0214 */ ori    $gp, $gp, 0x0
/* 0218 */ nop
/* 021C */ addiu  $sp, $sp, -0x28
/* 0220 */ sw     $ra, 0x24($sp)
/* 0224 */ sw     $gp, 0x20($sp)
/* 0228 */ lb     $t6, 0x3F($sp)
/* 022C */ lw     $v0, 0xB8($a0)
/* 0230 */ beql   $t6, $zero, .L270
/* 0234 */ lw     $ra, 0x24($sp)
/* 0238 */ lbu    $t7, 0x0($v0)
/* 023C */ andi   $t8, $t7, 0x3
/* 0240 */ beql   $t8, $zero, .L270
/* 0244 */ lw     $ra, 0x24($sp)
/* 0248 */ lw     $t9, 0x38($sp)
/* 024C */ lui    $at, 0x3F80
/* 0250 */ mtc1   $at, $f4
/* 0254 */ sw     $t9, 0x10($sp)
/* 0258 */ lw     $t9, GOT_objDrawModel($gp)
/* 025C */ swc1   $f4, 0x14($sp)
/* 0260 */ jalr   $t9
/* 0264 */ nop
/* 0268 */ lw     $gp, 0x20($sp)
/* 026C */ lw     $ra, 0x24($sp)
.L270:
/* 0270 */ addiu  $sp, $sp, 0x28
/* 0274 */ jr     $ra
/* 0278 */ nop

# export 4
glabel DBDiamond_free
/* 027C */ lui    $gp, 0x0
/* 0280 */ ori    $gp, $gp, 0x0
/* 0284 */ nop
/* 0288 */ addiu  $sp, $sp, -0x20
/* 028C */ sw     $ra, 0x1C($sp)
/* 0290 */ sw     $gp, 0x18($sp)
/* 0294 */ sw     $a1, 0x24($sp)
/* 0298 */ lw     $t9, GOT_objFreeObjectType($gp)
/* 029C */ addiu  $a1, $zero, 0x27
/* 02A0 */ jalr   $t9
/* 02A4 */ nop
/* 02A8 */ lw     $gp, 0x18($sp)
/* 02AC */ lw     $ra, 0x1C($sp)
/* 02B0 */ addiu  $sp, $sp, 0x20
/* 02B4 */ jr     $ra
/* 02B8 */ nop

# export 5
glabel DBDiamond_getModelFlags
/* 02BC */ sw     $a0, 0x0($sp)
/* 02C0 */ or     $v0, $zero, $zero
/* 02C4 */ jr     $ra
/* 02C8 */ nop

# export 6
glabel DBDiamond_getStateSize
/* 02CC */ sw     $a0, 0x0($sp)
/* 02D0 */ sw     $a1, 0x4($sp)
/* 02D4 */ addiu  $v0, $zero, 0x1
/* 02D8 */ jr     $ra
/* 02DC */ nop
