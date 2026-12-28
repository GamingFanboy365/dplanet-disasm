# DLL 552 (id 0x8157): WGboulder (objects: WGboulder)
# text 0x540, rodata 0x20, data 0x10, bss 0x0
.include "dll.inc"

dll_header 7, 1, 1
dll_ctor   WGboulder_ctor
dll_dtor   WGboulder_dtor
dll_export WGboulder_setup  # 0
dll_export WGboulder_control  # 1
dll_export WGboulder_update  # 2
dll_export WGboulder_print  # 3
dll_export WGboulder_free  # 4
dll_export WGboulder_getModelFlags  # 5
dll_export WGboulder_getStateSize  # 6
dll_header_end

dll_got
got_import func_80060B20, 0x10
got_import gDLL_curves, 0x14
got_import curveMoveAdvance, 0x18
got_import objDrawModel, 0x1C
got_import D_8008C958, 0x20
got_import arctan2f, 0x24
got_import sqrtf, 0x28
got_import objMove, 0x2C
got_import hitTrackGetHeights, 0x30
dll_gp_relocs
    .word WGboulder_control
    .word WGboulder_print
    .word WGboulder_rollAlongCurve
dll_data_relocs
dll_got_end

dll_text

glabel WGboulder_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel WGboulder_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel WGboulder_setup
/* 0018 */ sw     $a0, 0x0($sp)
/* 001C */ sw     $a1, 0x4($sp)
/* 0020 */ sw     $a2, 0x8($sp)
/* 0024 */ jr     $ra
/* 0028 */ nop

# export 1
glabel WGboulder_control
/* 002C */ lui    $gp, 0x0
/* 0030 */ ori    $gp, $gp, 0x0
/* 0034 */ nop
/* 0038 */ addiu  $sp, $sp, -0x48
/* 003C */ sw     $s1, 0x24($sp)
/* 0040 */ or     $s1, $a0, $zero
/* 0044 */ sw     $ra, 0x2C($sp)
/* 0048 */ sw     $gp, 0x28($sp)
/* 004C */ sw     $s0, 0x20($sp)
/* 0050 */ lw     $t9, GOT_func_80060B20($gp)
/* 0054 */ lw     $s0, 0xB8($s1)
/* 0058 */ lw     $a0, GOT_ro($gp)
/* 005C */ lbu    $a1, 0x108($s0)
/* 0060 */ jalr   $t9
/* 0064 */ addiu  $a0, $a0, %lo(ro_0)
/* 0068 */ lbu    $v1, 0x108($s0)
/* 006C */ lw     $gp, 0x28($sp)
/* 0070 */ addiu  $t6, $zero, 0x2
/* 0074 */ beqz   $v1, .L90
/* 0078 */ addiu  $t7, $zero, 0x1
/* 007C */ addiu  $at, $zero, 0x1
/* 0080 */ beq    $v1, $at, .L148
/* 0084 */ nop
/* 0088 */ b      .L1B4
/* 008C */ lw     $ra, 0x2C($sp)
.L90:
/* 0090 */ lw     $t8, GOT_gDLL_curves($gp)
/* 0094 */ sw     $t6, 0x38($sp)
/* 0098 */ lw     $a2, 0x14($s1)
/* 009C */ lw     $t8, 0x0($t8)
/* 00A0 */ lwc1   $f14, 0x10($s1)
/* 00A4 */ lwc1   $f12, 0xC($s1)
/* 00A8 */ sw     $zero, 0x14($sp)
/* 00AC */ sw     $t7, 0x10($sp)
/* 00B0 */ lw     $t9, 0x0($t8)
/* 00B4 */ addiu  $a3, $sp, 0x38
/* 00B8 */ lw     $t9, 0x14($t9)  # gDLL_curves[4]
/* 00BC */ jalr   $t9
/* 00C0 */ nop
/* 00C4 */ addiu  $at, $zero, -0x1
/* 00C8 */ lw     $gp, 0x28($sp)
/* 00CC */ beq    $v0, $at, .L100
/* 00D0 */ or     $a0, $v0, $zero
/* 00D4 */ lw     $t0, GOT_gDLL_curves($gp)
/* 00D8 */ lw     $t0, 0x0($t0)
/* 00DC */ lw     $t1, 0x0($t0)
/* 00E0 */ lw     $t9, 0x1C($t1)  # gDLL_curves[6]
/* 00E4 */ jalr   $t9
/* 00E8 */ nop
/* 00EC */ lwc1   $f4, 0x8($v0)
/* 00F0 */ lw     $gp, 0x28($sp)
/* 00F4 */ swc1   $f4, 0xC($s1)
/* 00F8 */ lwc1   $f6, 0x10($v0)
/* 00FC */ swc1   $f6, 0x14($s1)
.L100:
/* 0100 */ lw     $t3, GOT_gDLL_curves($gp)
/* 0104 */ addiu  $t2, $zero, -0x1
/* 0108 */ sw     $t2, 0x10($sp)
/* 010C */ lw     $t3, 0x0($t3)
/* 0110 */ lw     $a3, GOT_data($gp)
/* 0114 */ or     $a0, $s0, $zero
/* 0118 */ lw     $t4, 0x0($t3)
/* 011C */ or     $a1, $s1, $zero
/* 0120 */ lui    $a2, 0x42C8
/* 0124 */ lw     $t9, 0x8C($t4)  # gDLL_curves[34]
/* 0128 */ addiu  $a3, $a3, %lo(data_0)
/* 012C */ jalr   $t9
/* 0130 */ nop
/* 0134 */ bnez   $v0, .L1B0
/* 0138 */ lw     $gp, 0x28($sp)
/* 013C */ addiu  $t5, $zero, 0x1
/* 0140 */ b      .L1B0
/* 0144 */ sb     $t5, 0x108($s0)
.L148:
/* 0148 */ lw     $t9, GOT_curveMoveAdvance($gp)
/* 014C */ or     $a0, $s0, $zero
/* 0150 */ lui    $a1, 0x4000
/* 0154 */ jalr   $t9
/* 0158 */ nop
/* 015C */ bnez   $v0, .L170
/* 0160 */ lw     $gp, 0x28($sp)
/* 0164 */ lw     $t6, 0x10($s0)
/* 0168 */ beqz   $t6, .L198
/* 016C */ nop
.L170:
/* 0170 */ lw     $t7, GOT_gDLL_curves($gp)
/* 0174 */ or     $a0, $s0, $zero
/* 0178 */ lw     $t7, 0x0($t7)
/* 017C */ lw     $t8, 0x0($t7)
/* 0180 */ lw     $t9, 0x90($t8)  # gDLL_curves[35]
/* 0184 */ jalr   $t9
/* 0188 */ nop
/* 018C */ beqz   $v0, .L198
/* 0190 */ lw     $gp, 0x28($sp)
/* 0194 */ sb     $zero, 0x108($s0)
.L198:
/* 0198 */ lw     $t9, GOT_text($gp)
/* 019C */ or     $a0, $s1, $zero
/* 01A0 */ addiu  $t9, $t9, %lo(WGboulder_rollAlongCurve)
/* 01A4 */ jalr   $t9
/* 01A8 */ nop
/* 01AC */ lw     $gp, 0x28($sp)
.L1B0:
/* 01B0 */ lw     $ra, 0x2C($sp)
.L1B4:
/* 01B4 */ lw     $s0, 0x20($sp)
/* 01B8 */ lw     $s1, 0x24($sp)
/* 01BC */ jr     $ra
/* 01C0 */ addiu  $sp, $sp, 0x48

# export 2
glabel WGboulder_update
/* 01C4 */ sw     $a0, 0x0($sp)
/* 01C8 */ jr     $ra
/* 01CC */ nop

# export 3
glabel WGboulder_print
/* 01D0 */ lui    $gp, 0x0
/* 01D4 */ ori    $gp, $gp, 0x0
/* 01D8 */ nop
/* 01DC */ addiu  $sp, $sp, -0x28
/* 01E0 */ sw     $ra, 0x24($sp)
/* 01E4 */ sw     $gp, 0x20($sp)
/* 01E8 */ lb     $t6, 0x3F($sp)
/* 01EC */ lw     $t7, 0x38($sp)
/* 01F0 */ lui    $at, 0x3F80
/* 01F4 */ beql   $t6, $zero, .L218
/* 01F8 */ lw     $ra, 0x24($sp)
/* 01FC */ lw     $t9, GOT_objDrawModel($gp)
/* 0200 */ mtc1   $at, $f18
/* 0204 */ sw     $t7, 0x10($sp)
/* 0208 */ jalr   $t9
/* 020C */ swc1   $f18, 0x14($sp)
/* 0210 */ lw     $gp, 0x20($sp)
/* 0214 */ lw     $ra, 0x24($sp)
.L218:
/* 0218 */ addiu  $sp, $sp, 0x28
/* 021C */ jr     $ra
/* 0220 */ nop

# export 4
glabel WGboulder_free
/* 0224 */ sw     $a0, 0x0($sp)
/* 0228 */ sw     $a1, 0x4($sp)
/* 022C */ jr     $ra
/* 0230 */ nop

# export 5
glabel WGboulder_getModelFlags
/* 0234 */ sw     $a0, 0x0($sp)
/* 0238 */ or     $v0, $zero, $zero
/* 023C */ jr     $ra
/* 0240 */ nop

# export 6
glabel WGboulder_getStateSize
/* 0244 */ sw     $a0, 0x0($sp)
/* 0248 */ sw     $a1, 0x4($sp)
/* 024C */ addiu  $v0, $zero, 0x10C
/* 0250 */ jr     $ra
/* 0254 */ nop

# pulls the boulder to the curve point, spins it by its speed and bounces it off the ground
glabel WGboulder_rollAlongCurve
/* 0258 */ lui    $gp, 0x0
/* 025C */ ori    $gp, $gp, 0x0
/* 0260 */ nop
/* 0264 */ addiu  $sp, $sp, -0x68
/* 0268 */ sw     $s0, 0x2C($sp)
/* 026C */ or     $s0, $a0, $zero
/* 0270 */ sw     $ra, 0x34($sp)
/* 0274 */ sw     $gp, 0x30($sp)
/* 0278 */ sdc1   $f20, 0x20($sp)
/* 027C */ lw     $at, GOT_ro($gp)
/* 0280 */ lwc1   $f10, 0x28($s0)
/* 0284 */ lw     $v1, 0xB8($s0)
/* 0288 */ lwc1   $f20, %lo(ro_C)($at)
/* 028C */ lw     $at, GOT_ro($gp)
/* 0290 */ lwc1   $f4, %lo(ro_10)($at)
/* 0294 */ lw     $at, GOT_D_8008C958($gp)
/* 0298 */ lwc1   $f6, 0x0($at)
/* 029C */ lw     $at, GOT_ro($gp)
/* 02A0 */ mul.s  $f8, $f4, $f6
/* 02A4 */ sub.s  $f16, $f10, $f8
/* 02A8 */ lwc1   $f10, 0xC($s0)
/* 02AC */ swc1   $f16, 0x28($s0)
/* 02B0 */ lwc1   $f18, 0x28($s0)
/* 02B4 */ lwc1   $f4, %lo(ro_14)($at)
/* 02B8 */ lwc1   $f16, 0x14($s0)
/* 02BC */ mul.s  $f6, $f18, $f4
/* 02C0 */ swc1   $f6, 0x28($s0)
/* 02C4 */ lwc1   $f8, 0x68($v1)
/* 02C8 */ lwc1   $f18, 0x70($v1)
/* 02CC */ lw     $t9, GOT_arctan2f($gp)
/* 02D0 */ sub.s  $f0, $f10, $f8
/* 02D4 */ lwc1   $f14, 0x7C($v1)
/* 02D8 */ lwc1   $f12, 0x74($v1)
/* 02DC */ sub.s  $f2, $f16, $f18
/* 02E0 */ swc1   $f0, 0x44($sp)
/* 02E4 */ sw     $v1, 0x64($sp)
/* 02E8 */ jalr   $t9
/* 02EC */ swc1   $f2, 0x40($sp)
/* 02F0 */ lwc1   $f0, 0x44($sp)
/* 02F4 */ lwc1   $f2, 0x40($sp)
/* 02F8 */ lw     $gp, 0x30($sp)
/* 02FC */ mul.s  $f4, $f0, $f0
/* 0300 */ ori    $at, $zero, 0x8000
/* 0304 */ addu   $t6, $v0, $at
/* 0308 */ mul.s  $f6, $f2, $f2
/* 030C */ sh     $t6, 0x0($s0)
/* 0310 */ lw     $t9, GOT_sqrtf($gp)
/* 0314 */ jalr   $t9
/* 0318 */ add.s  $f12, $f4, $f6
/* 031C */ lui    $at, 0x4270
/* 0320 */ mtc1   $at, $f12
/* 0324 */ lw     $gp, 0x30($sp)
/* 0328 */ lw     $v1, 0x64($sp)
/* 032C */ c.lt.s $f12, $f0
/* 0330 */ sub.s  $f2, $f0, $f12
/* 0334 */ bc1tl  .L348
/* 0338 */ lh     $t7, 0x0($s0)
/* 033C */ mtc1   $zero, $f2
/* 0340 */ nop
/* 0344 */ lh     $t7, 0x0($s0)
.L348:
/* 0348 */ lui    $at, 0x42A0
/* 034C */ mtc1   $at, $f16
/* 0350 */ sh     $t7, 0x10A($v1)
/* 0354 */ lh     $t8, 0x2($s0)
/* 0358 */ mul.s  $f18, $f2, $f16
/* 035C */ lw     $at, GOT_ro($gp)
/* 0360 */ mtc1   $t8, $f10
/* 0364 */ lh     $t1, 0x0($s0)
/* 0368 */ or     $a0, $s0, $zero
/* 036C */ cvt.s.w $f8, $f10
/* 0370 */ sub.s  $f4, $f8, $f18
/* 0374 */ lwc1   $f8, 0xC($s0)
/* 0378 */ trunc.w.s $f6, $f4
/* 037C */ mfc1   $t0, $f6
/* 0380 */ nop
/* 0384 */ sh     $t0, 0x2($s0)
/* 0388 */ lwc1   $f10, %lo(ro_18)($at)
/* 038C */ lwc1   $f16, 0x68($v1)
/* 0390 */ lui    $at, 0x4496
/* 0394 */ mul.s  $f2, $f2, $f10
/* 0398 */ sub.s  $f18, $f16, $f8
/* 039C */ lwc1   $f10, 0x14($s0)
/* 03A0 */ mul.s  $f4, $f18, $f2
/* 03A4 */ mtc1   $t1, $f18
/* 03A8 */ swc1   $f4, 0x24($s0)
/* 03AC */ lwc1   $f6, 0x70($v1)
/* 03B0 */ lwc1   $f12, 0x24($s0)
/* 03B4 */ cvt.s.w $f4, $f18
/* 03B8 */ sub.s  $f16, $f6, $f10
/* 03BC */ mtc1   $at, $f6
/* 03C0 */ lw     $at, GOT_D_8008C958($gp)
/* 03C4 */ mul.s  $f8, $f16, $f2
/* 03C8 */ nop
/* 03CC */ mul.s  $f10, $f12, $f6
/* 03D0 */ lwc1   $f6, 0x28($s0)
/* 03D4 */ swc1   $f8, 0x2C($s0)
/* 03D8 */ add.s  $f16, $f4, $f10
/* 03DC */ lwc1   $f10, 0x2C($s0)
/* 03E0 */ trunc.w.s $f8, $f16
/* 03E4 */ mfc1   $t3, $f8
/* 03E8 */ nop
/* 03EC */ sh     $t3, 0x0($s0)
/* 03F0 */ lwc1   $f0, 0x0($at)
/* 03F4 */ lw     $t9, GOT_objMove($gp)
/* 03F8 */ mul.s  $f18, $f12, $f0
/* 03FC */ nop
/* 0400 */ mul.s  $f4, $f6, $f0
/* 0404 */ nop
/* 0408 */ mul.s  $f16, $f10, $f0
/* 040C */ mfc1   $a1, $f18
/* 0410 */ mfc1   $a2, $f4
/* 0414 */ mfc1   $a3, $f16
/* 0418 */ jalr   $t9
/* 041C */ nop
/* 0420 */ lw     $gp, 0x30($sp)
/* 0424 */ lw     $a1, 0xC($s0)
/* 0428 */ lw     $a2, 0x10($s0)
/* 042C */ lw     $t9, GOT_hitTrackGetHeights($gp)
/* 0430 */ lw     $a3, 0x14($s0)
/* 0434 */ addiu  $t4, $sp, 0x60
/* 0438 */ sw     $t4, 0x10($sp)
/* 043C */ sw     $zero, 0x18($sp)
/* 0440 */ sw     $zero, 0x14($sp)
/* 0444 */ jalr   $t9
/* 0448 */ or     $a0, $s0, $zero
/* 044C */ lw     $gp, 0x30($sp)
/* 0450 */ or     $a1, $v0, $zero
/* 0454 */ or     $v1, $zero, $zero
/* 0458 */ blez   $v0, .L4CC
/* 045C */ or     $a0, $zero, $zero
/* 0460 */ lui    $at, 0x420C
/* 0464 */ mtc1   $at, $f18
/* 0468 */ lwc1   $f8, 0x10($s0)
/* 046C */ lui    $at, 0xBF80
/* 0470 */ mtc1   $at, $f2
/* 0474 */ mtc1   $zero, $f14
/* 0478 */ lw     $v0, 0x60($sp)
/* 047C */ sub.s  $f12, $f8, $f18
.L480:
/* 0480 */ lw     $t5, 0x0($v0)
/* 0484 */ lwc1   $f6, 0x0($t5)
/* 0488 */ sub.s  $f0, $f12, $f6
/* 048C */ c.lt.s $f0, $f14
/* 0490 */ nop
/* 0494 */ bc1fl  .L4A8
/* 0498 */ c.lt.s $f0, $f20
/* 049C */ mul.s  $f0, $f0, $f2
/* 04A0 */ nop
/* 04A4 */ c.lt.s $f0, $f20
.L4A8:
/* 04A8 */ nop
/* 04AC */ bc1fl  .L4C0
/* 04B0 */ addiu  $v1, $v1, 0x1
/* 04B4 */ or     $a0, $v1, $zero
/* 04B8 */ mov.s  $f20, $f0
/* 04BC */ addiu  $v1, $v1, 0x1
.L4C0:
/* 04C0 */ slt    $at, $v1, $a1
/* 04C4 */ bnez   $at, .L480
/* 04C8 */ addiu  $v0, $v0, 0x4
.L4CC:
/* 04CC */ lw     $t6, 0x60($sp)
/* 04D0 */ lui    $at, 0x420C
/* 04D4 */ sll    $t7, $a0, 2
/* 04D8 */ mtc1   $at, $f12
/* 04DC */ lwc1   $f4, 0x10($s0)
/* 04E0 */ addu   $t8, $t6, $t7
/* 04E4 */ lw     $t9, 0x0($t8)
/* 04E8 */ sub.s  $f10, $f4, $f12
/* 04EC */ mtc1   $zero, $f14
/* 04F0 */ lwc1   $f2, 0x0($t9)
/* 04F4 */ c.lt.s $f10, $f2
/* 04F8 */ nop
/* 04FC */ bc1fl  .L530
/* 0500 */ lw     $ra, 0x34($sp)
/* 0504 */ lwc1   $f0, 0x28($s0)
/* 0508 */ add.s  $f16, $f2, $f12
/* 050C */ c.lt.s $f0, $f14
/* 0510 */ swc1   $f16, 0x10($s0)
/* 0514 */ bc1fl  .L530
/* 0518 */ lw     $ra, 0x34($sp)
/* 051C */ lw     $at, GOT_ro($gp)
/* 0520 */ lwc1   $f8, %lo(ro_1C)($at)
/* 0524 */ mul.s  $f18, $f0, $f8
/* 0528 */ swc1   $f18, 0x28($s0)
/* 052C */ lw     $ra, 0x34($sp)
.L530:
/* 0530 */ ldc1   $f20, 0x20($sp)
/* 0534 */ lw     $s0, 0x2C($sp)
/* 0538 */ jr     $ra
/* 053C */ addiu  $sp, $sp, 0x68

dll_rodata
ro_0:
    .asciz "state %d\n"
    .balign 4
ro_C:
    .word 0x461C4000  # 10000f
ro_10:
    .word 0x3D8F5C29  # 0.07f
ro_14:
    .word 0x3F7851EC  # 0.97f
ro_18:
    .word 0x3A83126F  # 0.001f
ro_1C:
    .word 0xBF666666  # -0.9f

dll_data
data_0:
    .word 0x00000002
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
