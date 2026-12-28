# DLL 395 (id 0x80BA): CFAttractor (objects: CFAttractor)
# text 0x280, rodata 0x0, data 0x0, bss 0x0
.include "dll.inc"

dll_header 9, 1, 0
dll_ctor   CFAttractor_ctor
dll_dtor   CFAttractor_dtor
dll_export CFAttractor_setup  # 0
dll_export CFAttractor_control  # 1
dll_export CFAttractor_update  # 2
dll_export CFAttractor_print  # 3
dll_export CFAttractor_free  # 4
dll_export CFAttractor_getModelFlags  # 5
dll_export CFAttractor_getStateSize  # 6
dll_export CFAttractor_getPullTurn  # 7
dll_export CFAttractor_getTarget  # 8
dll_header_end

dll_got
got_import objAddObjectType, 0x10
got_import mapSaveObjectPosition, 0x14
got_import objDrawModel, 0x18
got_import objFreeObjectType, 0x1C
got_import objGetPlayer, 0x20
got_import atan2s, 0x24
dll_gp_relocs
    .word CFAttractor_setup
    .word CFAttractor_control
    .word CFAttractor_print
    .word CFAttractor_free
    .word CFAttractor_getTarget
dll_data_relocs
dll_got_end

dll_text

glabel CFAttractor_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel CFAttractor_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel CFAttractor_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x20
/* 0028 */ sw     $ra, 0x1C($sp)
/* 002C */ sw     $gp, 0x18($sp)
/* 0030 */ sw     $a0, 0x20($sp)
/* 0034 */ sw     $a1, 0x24($sp)
/* 0038 */ sw     $a2, 0x28($sp)
/* 003C */ lw     $t9, GOT_objAddObjectType($gp)
/* 0040 */ lw     $a0, 0x20($sp)
/* 0044 */ addiu  $a1, $zero, 0x20
/* 0048 */ jalr   $t9
/* 004C */ nop
/* 0050 */ lw     $t6, 0x24($sp)
/* 0054 */ lw     $t9, 0x20($sp)
/* 0058 */ lw     $gp, 0x18($sp)
/* 005C */ lb     $t7, 0x18($t6)
/* 0060 */ sll    $t8, $t7, 8
/* 0064 */ sh     $t8, 0x0($t9)
/* 0068 */ lw     $ra, 0x1C($sp)
/* 006C */ jr     $ra
/* 0070 */ addiu  $sp, $sp, 0x20

# export 1
glabel CFAttractor_control
/* 0074 */ lui    $gp, 0x0
/* 0078 */ ori    $gp, $gp, 0x0
/* 007C */ nop
/* 0080 */ addiu  $sp, $sp, -0x28
/* 0084 */ sw     $s0, 0x1C($sp)
/* 0088 */ or     $s0, $a0, $zero
/* 008C */ sw     $ra, 0x24($sp)
/* 0090 */ sw     $gp, 0x20($sp)
/* 0094 */ lw     $t9, GOT_mapSaveObjectPosition($gp)
/* 0098 */ lwc1   $f4, 0x14($s0)
/* 009C */ lw     $a0, 0x4C($s0)
/* 00A0 */ lb     $a1, 0xAC($s0)
/* 00A4 */ lw     $a2, 0xC($s0)
/* 00A8 */ lw     $a3, 0x10($s0)
/* 00AC */ jalr   $t9
/* 00B0 */ swc1   $f4, 0x10($sp)
/* 00B4 */ lw     $gp, 0x20($sp)
/* 00B8 */ lw     $ra, 0x24($sp)
/* 00BC */ lw     $s0, 0x1C($sp)
/* 00C0 */ addiu  $sp, $sp, 0x28
/* 00C4 */ jr     $ra
/* 00C8 */ nop

# export 2
glabel CFAttractor_update
/* 00CC */ sw     $a0, 0x0($sp)
/* 00D0 */ jr     $ra
/* 00D4 */ nop

# export 3
glabel CFAttractor_print
/* 00D8 */ lui    $gp, 0x0
/* 00DC */ ori    $gp, $gp, 0x0
/* 00E0 */ nop
/* 00E4 */ addiu  $sp, $sp, -0x28
/* 00E8 */ sw     $ra, 0x24($sp)
/* 00EC */ sw     $gp, 0x20($sp)
/* 00F0 */ lb     $t6, 0x3F($sp)
/* 00F4 */ lw     $t7, 0x38($sp)
/* 00F8 */ lui    $at, 0x3F80
/* 00FC */ beql   $t6, $zero, .L120
/* 0100 */ lw     $ra, 0x24($sp)
/* 0104 */ lw     $t9, GOT_objDrawModel($gp)
/* 0108 */ mtc1   $at, $f18
/* 010C */ sw     $t7, 0x10($sp)
/* 0110 */ jalr   $t9
/* 0114 */ swc1   $f18, 0x14($sp)
/* 0118 */ lw     $gp, 0x20($sp)
/* 011C */ lw     $ra, 0x24($sp)
.L120:
/* 0120 */ addiu  $sp, $sp, 0x28
/* 0124 */ jr     $ra
/* 0128 */ nop

# export 4
glabel CFAttractor_free
/* 012C */ lui    $gp, 0x0
/* 0130 */ ori    $gp, $gp, 0x0
/* 0134 */ nop
/* 0138 */ addiu  $sp, $sp, -0x20
/* 013C */ sw     $ra, 0x1C($sp)
/* 0140 */ sw     $gp, 0x18($sp)
/* 0144 */ sw     $a1, 0x24($sp)
/* 0148 */ lw     $t9, GOT_objFreeObjectType($gp)
/* 014C */ addiu  $a1, $zero, 0x20
/* 0150 */ jalr   $t9
/* 0154 */ nop
/* 0158 */ lw     $gp, 0x18($sp)
/* 015C */ lw     $ra, 0x1C($sp)
/* 0160 */ addiu  $sp, $sp, 0x20
/* 0164 */ jr     $ra
/* 0168 */ nop

# export 5
glabel CFAttractor_getModelFlags
/* 016C */ sw     $a0, 0x0($sp)
/* 0170 */ or     $v0, $zero, $zero
/* 0174 */ jr     $ra
/* 0178 */ nop

# export 6
glabel CFAttractor_getStateSize
/* 017C */ sw     $a0, 0x0($sp)
/* 0180 */ sw     $a1, 0x4($sp)
/* 0184 */ or     $v0, $zero, $zero
/* 0188 */ jr     $ra
/* 018C */ nop

# Export: placement value 0x1A, or 0 if the attractor's kind is 0.
# export 7
glabel CFAttractor_getPullTurn
/* 0190 */ lw     $v1, 0x4C($a0)
/* 0194 */ lb     $t6, 0x19($v1)
/* 0198 */ bnel   $t6, $zero, .L1AC
/* 019C */ lh     $v0, 0x1A($v1)
/* 01A0 */ jr     $ra
/* 01A4 */ or     $v0, $zero, $zero
/* 01A8 */ lh     $v0, 0x1A($v1)
.L1AC:
/* 01AC */ jr     $ra
/* 01B0 */ nop

# Export: returns itself as target (kind 1), or itself turned to the player (kind 2).
# export 8
glabel CFAttractor_getTarget
/* 01B4 */ lui    $gp, 0x0
/* 01B8 */ ori    $gp, $gp, 0x0
/* 01BC */ nop
/* 01C0 */ addiu  $sp, $sp, -0x20
/* 01C4 */ sw     $ra, 0x1C($sp)
/* 01C8 */ sw     $gp, 0x18($sp)
/* 01CC */ sw     $a1, 0x24($sp)
/* 01D0 */ or     $a2, $a0, $zero
/* 01D4 */ lw     $v0, 0x4C($a2)
/* 01D8 */ or     $a3, $zero, $zero
/* 01DC */ addiu  $at, $zero, 0x1
/* 01E0 */ lb     $v1, 0x19($v0)
/* 01E4 */ beql   $v1, $zero, .L270
/* 01E8 */ lw     $t9, 0x24($sp)
/* 01EC */ beq    $v1, $at, .L204
/* 01F0 */ addiu  $at, $zero, 0x2
/* 01F4 */ beq    $v1, $at, .L20C
/* 01F8 */ nop
/* 01FC */ b      .L270
/* 0200 */ lw     $t9, 0x24($sp)
.L204:
/* 0204 */ b      .L26C
/* 0208 */ or     $a3, $a2, $zero
.L20C:
/* 020C */ lw     $t9, GOT_objGetPlayer($gp)
/* 0210 */ sw     $a2, 0x20($sp)
/* 0214 */ jalr   $t9
/* 0218 */ nop
/* 021C */ lw     $a2, 0x20($sp)
/* 0220 */ lwc1   $f4, 0xC($v0)
/* 0224 */ lwc1   $f8, 0x14($v0)
/* 0228 */ lwc1   $f6, 0xC($a2)
/* 022C */ lwc1   $f10, 0x14($a2)
/* 0230 */ lw     $gp, 0x18($sp)
/* 0234 */ sub.s  $f0, $f4, $f6
/* 0238 */ lw     $t9, GOT_atan2s($gp)
/* 023C */ sub.s  $f2, $f8, $f10
/* 0240 */ trunc.w.s $f16, $f0
/* 0244 */ trunc.w.s $f18, $f2
/* 0248 */ mfc1   $a0, $f16
/* 024C */ mfc1   $a1, $f18
/* 0250 */ jalr   $t9
/* 0254 */ nop
/* 0258 */ lw     $a3, 0x20($sp)
/* 025C */ ori    $at, $zero, 0x8000
/* 0260 */ addu   $t8, $v0, $at
/* 0264 */ lw     $gp, 0x18($sp)
/* 0268 */ sh     $t8, 0x0($a3)
.L26C:
/* 026C */ lw     $t9, 0x24($sp)
.L270:
/* 0270 */ sw     $a3, 0x0($t9)
/* 0274 */ lw     $ra, 0x1C($sp)
/* 0278 */ jr     $ra
/* 027C */ addiu  $sp, $sp, 0x20
