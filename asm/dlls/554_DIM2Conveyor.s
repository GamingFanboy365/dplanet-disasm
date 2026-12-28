# DLL 554 (id 0x8159): DIM2Conveyor (objects: DIM2Conveyor)
# text 0x2D0, rodata 0x0, data 0x0, bss 0x0
.include "dll.inc"

dll_header 8, 1, 0
dll_ctor   DIM2Conveyor_ctor
dll_dtor   DIM2Conveyor_dtor
dll_export DIM2Conveyor_setup  # 0
dll_export DIM2Conveyor_control  # 1
dll_export DIM2Conveyor_update  # 2
dll_export DIM2Conveyor_print  # 3
dll_export DIM2Conveyor_free  # 4
dll_export DIM2Conveyor_getModelFlags  # 5
dll_export DIM2Conveyor_getStateSize  # 6
dll_export DIM2Conveyor_moveObject  # 7
dll_header_end

dll_got
got_import mathSinF, 0x10
got_import mathCosF, 0x14
got_import objAddObjectType, 0x18
got_import gDLL_amsfx, 0x1C
got_import objDrawModel, 0x20
got_import objFreeObjectType, 0x24
got_import objMove, 0x28
dll_gp_relocs
    .word DIM2Conveyor_setup
    .word DIM2Conveyor_control
    .word DIM2Conveyor_print
    .word DIM2Conveyor_free
    .word DIM2Conveyor_moveObject
dll_data_relocs
dll_got_end

dll_text

glabel DIM2Conveyor_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel DIM2Conveyor_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel DIM2Conveyor_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x28
/* 0028 */ sw     $s0, 0x14($sp)
/* 002C */ or     $s0, $a0, $zero
/* 0030 */ sw     $ra, 0x1C($sp)
/* 0034 */ sw     $gp, 0x18($sp)
/* 0038 */ sw     $a2, 0x30($sp)
/* 003C */ lh     $t6, 0x1A($a1)
/* 0040 */ lui    $at, 0x40A0
/* 0044 */ mtc1   $at, $f8
/* 0048 */ mtc1   $t6, $f4
/* 004C */ nop
/* 0050 */ cvt.s.w $f6, $f4
/* 0054 */ div.s  $f10, $f6, $f8
/* 0058 */ swc1   $f10, 0x24($sp)
/* 005C */ lb     $t7, 0x18($a1)
/* 0060 */ lw     $t9, 0xB8($s0)
/* 0064 */ sll    $t8, $t7, 8
/* 0068 */ sh     $t8, 0x0($s0)
/* 006C */ sw     $t9, 0x20($sp)
/* 0070 */ lw     $t9, GOT_mathSinF($gp)
/* 0074 */ lh     $a0, 0x0($s0)
/* 0078 */ jalr   $t9
/* 007C */ nop
/* 0080 */ lwc1   $f16, 0x24($sp)
/* 0084 */ lw     $t0, 0x20($sp)
/* 0088 */ lw     $gp, 0x18($sp)
/* 008C */ mul.s  $f18, $f0, $f16
/* 0090 */ swc1   $f18, 0x0($t0)
/* 0094 */ lw     $t9, GOT_mathCosF($gp)
/* 0098 */ lh     $a0, 0x0($s0)
/* 009C */ jalr   $t9
/* 00A0 */ nop
/* 00A4 */ lwc1   $f4, 0x24($sp)
/* 00A8 */ lw     $t1, 0x20($sp)
/* 00AC */ lw     $gp, 0x18($sp)
/* 00B0 */ mul.s  $f6, $f0, $f4
/* 00B4 */ or     $a0, $s0, $zero
/* 00B8 */ addiu  $a1, $zero, 0x18
/* 00BC */ swc1   $f6, 0x4($t1)
/* 00C0 */ lw     $t9, GOT_objAddObjectType($gp)
/* 00C4 */ jalr   $t9
/* 00C8 */ nop
/* 00CC */ lhu    $t2, 0xB0($s0)
/* 00D0 */ lw     $gp, 0x18($sp)
/* 00D4 */ ori    $t3, $t2, 0x2000
/* 00D8 */ sh     $t3, 0xB0($s0)
/* 00DC */ lw     $ra, 0x1C($sp)
/* 00E0 */ lw     $s0, 0x14($sp)
/* 00E4 */ jr     $ra
/* 00E8 */ addiu  $sp, $sp, 0x28

# export 1
glabel DIM2Conveyor_control
/* 00EC */ lui    $gp, 0x0
/* 00F0 */ ori    $gp, $gp, 0x0
/* 00F4 */ nop
/* 00F8 */ addiu  $sp, $sp, -0x30
/* 00FC */ sw     $ra, 0x2C($sp)
/* 0100 */ sw     $gp, 0x28($sp)
/* 0104 */ lw     $v0, 0xB8($a0)
/* 0108 */ lw     $t6, 0x8($v0)
/* 010C */ bnel   $t6, $zero, .L14C
/* 0110 */ lw     $ra, 0x2C($sp)
/* 0114 */ lw     $t7, GOT_gDLL_amsfx($gp)
/* 0118 */ sw     $zero, 0x10($sp)
/* 011C */ sw     $zero, 0x14($sp)
/* 0120 */ lw     $t7, 0x0($t7)
/* 0124 */ sw     $zero, 0x18($sp)
/* 0128 */ addiu  $a1, $zero, 0x3C4
/* 012C */ lw     $t8, 0x0($t7)
/* 0130 */ addiu  $a2, $zero, 0x7F
/* 0134 */ addiu  $a3, $v0, 0x8
/* 0138 */ lw     $t9, 0xC($t8)  # gDLL_amsfx[2]
/* 013C */ jalr   $t9
/* 0140 */ nop
/* 0144 */ lw     $gp, 0x28($sp)
/* 0148 */ lw     $ra, 0x2C($sp)
.L14C:
/* 014C */ addiu  $sp, $sp, 0x30
/* 0150 */ jr     $ra
/* 0154 */ nop

# export 2
glabel DIM2Conveyor_update
/* 0158 */ sw     $a0, 0x0($sp)
/* 015C */ jr     $ra
/* 0160 */ nop

# export 3
glabel DIM2Conveyor_print
/* 0164 */ lui    $gp, 0x0
/* 0168 */ ori    $gp, $gp, 0x0
/* 016C */ nop
/* 0170 */ addiu  $sp, $sp, -0x28
/* 0174 */ sw     $ra, 0x24($sp)
/* 0178 */ sw     $gp, 0x20($sp)
/* 017C */ lb     $t6, 0x3F($sp)
/* 0180 */ lw     $t7, 0x38($sp)
/* 0184 */ lui    $at, 0x3F80
/* 0188 */ beql   $t6, $zero, .L1AC
/* 018C */ lw     $ra, 0x24($sp)
/* 0190 */ lw     $t9, GOT_objDrawModel($gp)
/* 0194 */ mtc1   $at, $f18
/* 0198 */ sw     $t7, 0x10($sp)
/* 019C */ jalr   $t9
/* 01A0 */ swc1   $f18, 0x14($sp)
/* 01A4 */ lw     $gp, 0x20($sp)
/* 01A8 */ lw     $ra, 0x24($sp)
.L1AC:
/* 01AC */ addiu  $sp, $sp, 0x28
/* 01B0 */ jr     $ra
/* 01B4 */ nop

# export 4
glabel DIM2Conveyor_free
/* 01B8 */ lui    $gp, 0x0
/* 01BC */ ori    $gp, $gp, 0x0
/* 01C0 */ nop
/* 01C4 */ addiu  $sp, $sp, -0x20
/* 01C8 */ sw     $ra, 0x1C($sp)
/* 01CC */ sw     $gp, 0x18($sp)
/* 01D0 */ sw     $a0, 0x20($sp)
/* 01D4 */ sw     $a1, 0x24($sp)
/* 01D8 */ lw     $t9, GOT_objFreeObjectType($gp)
/* 01DC */ lw     $a0, 0x20($sp)
/* 01E0 */ addiu  $a1, $zero, 0x18
/* 01E4 */ jalr   $t9
/* 01E8 */ nop
/* 01EC */ lw     $t6, 0x20($sp)
/* 01F0 */ lw     $gp, 0x18($sp)
/* 01F4 */ lw     $v0, 0xB8($t6)
/* 01F8 */ lw     $a0, 0x8($v0)
/* 01FC */ beql   $a0, $zero, .L224
/* 0200 */ lw     $ra, 0x1C($sp)
/* 0204 */ lw     $t7, GOT_gDLL_amsfx($gp)
/* 0208 */ lw     $t7, 0x0($t7)
/* 020C */ lw     $t8, 0x0($t7)
/* 0210 */ lw     $t9, 0x1C($t8)  # gDLL_amsfx[6]
/* 0214 */ jalr   $t9
/* 0218 */ nop
/* 021C */ lw     $gp, 0x18($sp)
/* 0220 */ lw     $ra, 0x1C($sp)
.L224:
/* 0224 */ addiu  $sp, $sp, 0x20
/* 0228 */ jr     $ra
/* 022C */ nop

# export 5
glabel DIM2Conveyor_getModelFlags
/* 0230 */ sw     $a0, 0x0($sp)
/* 0234 */ or     $v0, $zero, $zero
/* 0238 */ jr     $ra
/* 023C */ nop

# export 6
glabel DIM2Conveyor_getStateSize
/* 0240 */ sw     $a0, 0x0($sp)
/* 0244 */ sw     $a1, 0x4($sp)
/* 0248 */ addiu  $v0, $zero, 0xC
/* 024C */ jr     $ra
/* 0250 */ nop

# export 7; moves a given object by the belt's direction and speed
# export 7
glabel DIM2Conveyor_moveObject
/* 0254 */ lui    $gp, 0x0
/* 0258 */ ori    $gp, $gp, 0x0
/* 025C */ nop
/* 0260 */ addiu  $sp, $sp, -0x20
/* 0264 */ mtc1   $a2, $f12
/* 0268 */ sw     $ra, 0x1C($sp)
/* 026C */ sw     $gp, 0x18($sp)
/* 0270 */ sw     $a0, 0x20($sp)
/* 0274 */ sw     $a1, 0x24($sp)
/* 0278 */ lw     $t6, 0x20($sp)
/* 027C */ lw     $t9, GOT_objMove($gp)
/* 0280 */ lw     $a0, 0x24($sp)
/* 0284 */ lw     $v0, 0xB8($t6)
/* 0288 */ addiu  $a2, $zero, 0x0
/* 028C */ lwc1   $f4, 0x0($v0)
/* 0290 */ lwc1   $f8, 0x4($v0)
/* 0294 */ mul.s  $f6, $f4, $f12
/* 0298 */ nop
/* 029C */ mul.s  $f10, $f8, $f12
/* 02A0 */ mfc1   $a1, $f6
/* 02A4 */ mfc1   $a3, $f10
/* 02A8 */ jalr   $t9
/* 02AC */ nop
/* 02B0 */ lw     $gp, 0x18($sp)
/* 02B4 */ lw     $ra, 0x1C($sp)
/* 02B8 */ addiu  $sp, $sp, 0x20
/* 02BC */ jr     $ra
/* 02C0 */ nop
/* 02C4 */ nop
/* 02C8 */ nop
/* 02CC */ nop
