# DLL 540 (id 0x814B): DIMDismountPoin (objects: DIMDismountPoin)
# text 0x2F0, rodata 0x0, data 0x0, bss 0x0
.include "dll.inc"

dll_header 9, 1, 0
dll_ctor   DIMDismountPoin_ctor
dll_dtor   DIMDismountPoin_dtor
dll_export DIMDismountPoin_setup  # 0
dll_export DIMDismountPoin_control  # 1
dll_export DIMDismountPoin_update  # 2
dll_export DIMDismountPoin_print  # 3
dll_export DIMDismountPoin_free  # 4
dll_export DIMDismountPoin_getModelFlags  # 5
dll_export DIMDismountPoin_getStateSize  # 6
dll_export DIMDismountPoin_playSide  # 7
dll_export DIMDismountPoin_playOtherSide  # 8
dll_header_end

dll_got
got_import objAddObjectType, 0x10
got_import mathSinF, 0x14
got_import mathCosF, 0x18
got_import objDrawModel, 0x1C
got_import objFreeObjectType, 0x20
got_import objGetPlayer, 0x24
got_import gDLL_animseq, 0x28
dll_gp_relocs
    .word DIMDismountPoin_setup
    .word DIMDismountPoin_print
    .word DIMDismountPoin_free
    .word DIMDismountPoin_playSide
    .word DIMDismountPoin_playOtherSide
dll_data_relocs
dll_got_end

dll_text

glabel DIMDismountPoin_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel DIMDismountPoin_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel DIMDismountPoin_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x28
/* 0028 */ sw     $s0, 0x14($sp)
/* 002C */ or     $s0, $a0, $zero
/* 0030 */ sw     $ra, 0x1C($sp)
/* 0034 */ sw     $gp, 0x18($sp)
/* 0038 */ sw     $a1, 0x2C($sp)
/* 003C */ sw     $a2, 0x30($sp)
/* 0040 */ lw     $t9, GOT_objAddObjectType($gp)
/* 0044 */ or     $a0, $s0, $zero
/* 0048 */ addiu  $a1, $zero, 0x15
/* 004C */ jalr   $t9
/* 0050 */ nop
/* 0054 */ lw     $t6, 0x2C($sp)
/* 0058 */ lw     $gp, 0x18($sp)
/* 005C */ lw     $v0, 0xB8($s0)
/* 0060 */ lb     $t7, 0x18($t6)
/* 0064 */ sll    $t8, $t7, 8
/* 0068 */ sh     $t8, 0x0($s0)
/* 006C */ lw     $t9, GOT_mathSinF($gp)
/* 0070 */ lh     $a0, 0x0($s0)
/* 0074 */ sw     $v0, 0x24($sp)
/* 0078 */ jalr   $t9
/* 007C */ nop
/* 0080 */ lw     $v0, 0x24($sp)
/* 0084 */ lw     $gp, 0x18($sp)
/* 0088 */ mtc1   $zero, $f4
/* 008C */ swc1   $f0, 0x0($v0)
/* 0090 */ swc1   $f4, 0x4($v0)
/* 0094 */ lw     $t9, GOT_mathCosF($gp)
/* 0098 */ lh     $a0, 0x0($s0)
/* 009C */ jalr   $t9
/* 00A0 */ nop
/* 00A4 */ lw     $v0, 0x24($sp)
/* 00A8 */ lw     $gp, 0x18($sp)
/* 00AC */ swc1   $f0, 0x8($v0)
/* 00B0 */ lwc1   $f8, 0xC($s0)
/* 00B4 */ lwc1   $f6, 0x0($v0)
/* 00B8 */ lwc1   $f18, 0x10($s0)
/* 00BC */ lwc1   $f16, 0x4($v0)
/* 00C0 */ mul.s  $f10, $f6, $f8
/* 00C4 */ lwc1   $f8, 0x14($s0)
/* 00C8 */ mul.s  $f4, $f16, $f18
/* 00CC */ add.s  $f6, $f10, $f4
/* 00D0 */ mul.s  $f16, $f8, $f0
/* 00D4 */ add.s  $f18, $f16, $f6
/* 00D8 */ neg.s  $f10, $f18
/* 00DC */ swc1   $f10, 0xC($v0)
/* 00E0 */ lhu    $t9, 0xB0($s0)
/* 00E4 */ ori    $t0, $t9, 0xE000
/* 00E8 */ sh     $t0, 0xB0($s0)
/* 00EC */ lw     $ra, 0x1C($sp)
/* 00F0 */ lw     $s0, 0x14($sp)
/* 00F4 */ jr     $ra
/* 00F8 */ addiu  $sp, $sp, 0x28

# export 1
glabel DIMDismountPoin_control
/* 00FC */ sw     $a0, 0x0($sp)
/* 0100 */ jr     $ra
/* 0104 */ nop

# export 2
glabel DIMDismountPoin_update
/* 0108 */ sw     $a0, 0x0($sp)
/* 010C */ jr     $ra
/* 0110 */ nop

# export 3
glabel DIMDismountPoin_print
/* 0114 */ lui    $gp, 0x0
/* 0118 */ ori    $gp, $gp, 0x0
/* 011C */ nop
/* 0120 */ addiu  $sp, $sp, -0x28
/* 0124 */ sw     $ra, 0x24($sp)
/* 0128 */ sw     $gp, 0x20($sp)
/* 012C */ lb     $t6, 0x3F($sp)
/* 0130 */ lw     $t7, 0x38($sp)
/* 0134 */ lui    $at, 0x3F80
/* 0138 */ beql   $t6, $zero, .L15C
/* 013C */ lw     $ra, 0x24($sp)
/* 0140 */ lw     $t9, GOT_objDrawModel($gp)
/* 0144 */ mtc1   $at, $f18
/* 0148 */ sw     $t7, 0x10($sp)
/* 014C */ jalr   $t9
/* 0150 */ swc1   $f18, 0x14($sp)
/* 0154 */ lw     $gp, 0x20($sp)
/* 0158 */ lw     $ra, 0x24($sp)
.L15C:
/* 015C */ addiu  $sp, $sp, 0x28
/* 0160 */ jr     $ra
/* 0164 */ nop

# export 4
glabel DIMDismountPoin_free
/* 0168 */ lui    $gp, 0x0
/* 016C */ ori    $gp, $gp, 0x0
/* 0170 */ nop
/* 0174 */ addiu  $sp, $sp, -0x20
/* 0178 */ sw     $ra, 0x1C($sp)
/* 017C */ sw     $gp, 0x18($sp)
/* 0180 */ sw     $a1, 0x24($sp)
/* 0184 */ lw     $t9, GOT_objFreeObjectType($gp)
/* 0188 */ addiu  $a1, $zero, 0x15
/* 018C */ jalr   $t9
/* 0190 */ nop
/* 0194 */ lw     $gp, 0x18($sp)
/* 0198 */ lw     $ra, 0x1C($sp)
/* 019C */ addiu  $sp, $sp, 0x20
/* 01A0 */ jr     $ra
/* 01A4 */ nop

# export 5
glabel DIMDismountPoin_getModelFlags
/* 01A8 */ sw     $a0, 0x0($sp)
/* 01AC */ or     $v0, $zero, $zero
/* 01B0 */ jr     $ra
/* 01B4 */ nop

# export 6
glabel DIMDismountPoin_getStateSize
/* 01B8 */ sw     $a0, 0x0($sp)
/* 01BC */ sw     $a1, 0x4($sp)
/* 01C0 */ addiu  $v0, $zero, 0x10
/* 01C4 */ jr     $ra
/* 01C8 */ nop

# Plays sequence 0 or 1 by the side of the plane the player is on; returns it.
# export 7
glabel DIMDismountPoin_playSide
/* 01CC */ lui    $gp, 0x0
/* 01D0 */ ori    $gp, $gp, 0x0
/* 01D4 */ nop
/* 01D8 */ addiu  $sp, $sp, -0x30
/* 01DC */ sw     $ra, 0x1C($sp)
/* 01E0 */ sw     $gp, 0x18($sp)
/* 01E4 */ sw     $a0, 0x30($sp)
/* 01E8 */ lw     $t9, GOT_objGetPlayer($gp)
/* 01EC */ jalr   $t9
/* 01F0 */ nop
/* 01F4 */ lw     $a1, 0x30($sp)
/* 01F8 */ lwc1   $f6, 0xC($v0)
/* 01FC */ lwc1   $f16, 0x10($v0)
/* 0200 */ lw     $v1, 0xB8($a1)
/* 0204 */ lw     $gp, 0x18($sp)
/* 0208 */ addiu  $a0, $zero, 0x1
/* 020C */ lwc1   $f4, 0x0($v1)
/* 0210 */ lwc1   $f10, 0x4($v1)
/* 0214 */ mul.s  $f8, $f4, $f6
/* 0218 */ lwc1   $f6, 0x14($v0)
/* 021C */ mul.s  $f18, $f10, $f16
/* 0220 */ lwc1   $f10, 0x8($v1)
/* 0224 */ mul.s  $f16, $f6, $f10
/* 0228 */ mtc1   $zero, $f6
/* 022C */ add.s  $f4, $f8, $f18
/* 0230 */ lwc1   $f18, 0xC($v1)
/* 0234 */ add.s  $f8, $f16, $f4
/* 0238 */ add.s  $f0, $f8, $f18
/* 023C */ c.le.s $f6, $f0
/* 0240 */ nop
/* 0244 */ bc1f   .L254
/* 0248 */ nop
/* 024C */ b      .L254
/* 0250 */ or     $a0, $zero, $zero
.L254:
/* 0254 */ lw     $t6, GOT_gDLL_animseq($gp)
/* 0258 */ sw     $a0, 0x24($sp)
/* 025C */ addiu  $a2, $zero, -0x1
/* 0260 */ lw     $t6, 0x0($t6)
/* 0264 */ lw     $t7, 0x0($t6)
/* 0268 */ lw     $t9, 0x48($t7)  # gDLL_animseq[17]
/* 026C */ jalr   $t9
/* 0270 */ nop
/* 0274 */ lw     $gp, 0x18($sp)
/* 0278 */ lw     $v0, 0x24($sp)
/* 027C */ lw     $ra, 0x1C($sp)
/* 0280 */ addiu  $sp, $sp, 0x30
/* 0284 */ jr     $ra
/* 0288 */ nop

# Plays sequence 2 or 3 for the opposite side.
# export 8
glabel DIMDismountPoin_playOtherSide
/* 028C */ lui    $gp, 0x0
/* 0290 */ ori    $gp, $gp, 0x0
/* 0294 */ nop
/* 0298 */ addiu  $sp, $sp, -0x20
/* 029C */ or     $a3, $a1, $zero
/* 02A0 */ or     $a1, $a0, $zero
/* 02A4 */ sw     $ra, 0x1C($sp)
/* 02A8 */ sw     $gp, 0x18($sp)
/* 02AC */ sw     $a0, 0x20($sp)
/* 02B0 */ lw     $t6, GOT_gDLL_animseq($gp)
/* 02B4 */ xori   $a0, $a3, 0x1
/* 02B8 */ addiu  $a0, $a0, 0x2
/* 02BC */ lw     $t6, 0x0($t6)
/* 02C0 */ addiu  $a2, $zero, -0x1
/* 02C4 */ lw     $t7, 0x0($t6)
/* 02C8 */ lw     $t9, 0x48($t7)  # gDLL_animseq[17]
/* 02CC */ jalr   $t9
/* 02D0 */ nop
/* 02D4 */ lw     $gp, 0x18($sp)
/* 02D8 */ lw     $ra, 0x1C($sp)
/* 02DC */ addiu  $sp, $sp, 0x20
/* 02E0 */ jr     $ra
/* 02E4 */ nop
/* 02E8 */ nop
/* 02EC */ nop
