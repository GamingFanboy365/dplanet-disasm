# DLL 570 (id 0x8169): DIM_BossSpit (objects: DIM_BossSpit)
# text 0x8F0, rodata 0x10, data 0x0, bss 0x10
.include "dll.inc"

dll_header 7, 1, 0
dll_ctor   DIM_BossSpit_ctor
dll_dtor   DIM_BossSpit_dtor
dll_export DIM_BossSpit_setup  # 0
dll_export DIM_BossSpit_control  # 1
dll_export DIM_BossSpit_update  # 2
dll_export DIM_BossSpit_print  # 3
dll_export DIM_BossSpit_free  # 4
dll_export DIM_BossSpit_getModelFlags  # 5
dll_export DIM_BossSpit_getStateSize  # 6
dll_header_end

dll_got
got_import objSetAttack, 0x10
got_import objSetHitRadius, 0x14
got_import objHitsOn, 0x18
got_import D_8008C950, 0x1C
got_import objFreeObject, 0x20
got_import objDrawModel, 0x24
got_import gDLL_expgfx, 0x28
got_import objNewPlacement, 0x2C
got_import objSetupObject, 0x30
got_import D_8008C958, 0x34
got_import objMove, 0x38
got_import gDLL_partfx, 0x3C
got_import gDLL_amsfx, 0x40
got_import camSetShake, 0x44
got_import gDLL_newlfx, 0x48
dll_gp_relocs
    .word DIM_BossSpit_setup
    .word DIM_BossSpit_control
    .word DIM_BossSpit_print
    .word DIM_BossSpit_free
    .word DIM_BossSpit_createLight
    .word DIM_BossSpit_fly
    .word DIM_BossSpit_explode
dll_data_relocs
dll_got_end

dll_text

glabel DIM_BossSpit_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel DIM_BossSpit_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel DIM_BossSpit_setup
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
/* 0040 */ lw     $t9, GOT_text($gp)
/* 0044 */ lw     $t6, 0xB8($s0)
/* 0048 */ or     $a0, $s0, $zero
/* 004C */ addiu  $t9, $t9, %lo(DIM_BossSpit_createLight)
/* 0050 */ jalr   $t9
/* 0054 */ sw     $t6, 0x24($sp)
/* 0058 */ lw     $gp, 0x18($sp)
/* 005C */ addiu  $t7, $zero, 0xB4
/* 0060 */ sw     $t7, 0xDC($s0)
/* 0064 */ lw     $t9, GOT_objSetAttack($gp)
/* 0068 */ or     $a0, $s0, $zero
/* 006C */ or     $a1, $zero, $zero
/* 0070 */ or     $a2, $zero, $zero
/* 0074 */ jalr   $t9
/* 0078 */ or     $a3, $zero, $zero
/* 007C */ lw     $gp, 0x18($sp)
/* 0080 */ or     $a0, $s0, $zero
/* 0084 */ or     $a1, $zero, $zero
/* 0088 */ lw     $t9, GOT_objSetHitRadius($gp)
/* 008C */ jalr   $t9
/* 0090 */ nop
/* 0094 */ lw     $v0, 0x24($sp)
/* 0098 */ lw     $gp, 0x18($sp)
/* 009C */ or     $a0, $s0, $zero
/* 00A0 */ sh     $zero, 0x0($v0)
/* 00A4 */ sh     $zero, 0x2($v0)
/* 00A8 */ lw     $t9, GOT_objHitsOn($gp)
/* 00AC */ jalr   $t9
/* 00B0 */ nop
/* 00B4 */ lw     $gp, 0x18($sp)
/* 00B8 */ lw     $ra, 0x1C($sp)
/* 00BC */ lw     $s0, 0x14($sp)
/* 00C0 */ addiu  $sp, $sp, 0x28
/* 00C4 */ jr     $ra
/* 00C8 */ nop

# export 1
glabel DIM_BossSpit_control
/* 00CC */ lui    $gp, 0x0
/* 00D0 */ ori    $gp, $gp, 0x0
/* 00D4 */ nop
/* 00D8 */ addiu  $sp, $sp, -0x28
/* 00DC */ sw     $ra, 0x1C($sp)
/* 00E0 */ sw     $gp, 0x18($sp)
/* 00E4 */ lw     $v1, 0xB8($a0)
/* 00E8 */ lh     $t6, 0x0($v1)
/* 00EC */ bnez   $t6, .L184
/* 00F0 */ nop
/* 00F4 */ lw     $t8, GOT_D_8008C950($gp)
/* 00F8 */ lw     $t7, 0xDC($a0)
/* 00FC */ lbu    $t8, 0x0($t8)
/* 0100 */ subu   $t9, $t7, $t8
/* 0104 */ bgez   $t9, .L120
/* 0108 */ sw     $t9, 0xDC($a0)
/* 010C */ lw     $t9, GOT_objFreeObject($gp)
/* 0110 */ jalr   $t9
/* 0114 */ nop
/* 0118 */ b      .L198
/* 011C */ lw     $gp, 0x18($sp)
.L120:
/* 0120 */ lw     $t9, GOT_text($gp)
/* 0124 */ sw     $v1, 0x24($sp)
/* 0128 */ sw     $a0, 0x28($sp)
/* 012C */ addiu  $t9, $t9, %lo(DIM_BossSpit_fly)
/* 0130 */ jalr   $t9
/* 0134 */ nop
/* 0138 */ lw     $a0, 0x28($sp)
/* 013C */ lw     $gp, 0x18($sp)
/* 0140 */ lw     $v1, 0x24($sp)
/* 0144 */ lw     $v0, 0x54($a0)
/* 0148 */ lb     $t1, 0x9D($v0)
/* 014C */ beql   $t1, $zero, .L19C
/* 0150 */ lw     $ra, 0x1C($sp)
/* 0154 */ lwc1   $f4, 0x34($v0)
/* 0158 */ lui    $at, 0x4120
/* 015C */ mtc1   $at, $f8
/* 0160 */ swc1   $f4, 0xC($a0)
/* 0164 */ lwc1   $f6, 0x38($v0)
/* 0168 */ addiu  $t2, $zero, 0x1
/* 016C */ sub.s  $f10, $f6, $f8
/* 0170 */ swc1   $f10, 0x10($a0)
/* 0174 */ lwc1   $f16, 0x3C($v0)
/* 0178 */ swc1   $f16, 0x14($a0)
/* 017C */ b      .L198
/* 0180 */ sh     $t2, 0x0($v1)
.L184:
/* 0184 */ lw     $t9, GOT_text($gp)
/* 0188 */ addiu  $t9, $t9, %lo(DIM_BossSpit_explode)
/* 018C */ jalr   $t9
/* 0190 */ nop
/* 0194 */ lw     $gp, 0x18($sp)
.L198:
/* 0198 */ lw     $ra, 0x1C($sp)
.L19C:
/* 019C */ addiu  $sp, $sp, 0x28
/* 01A0 */ jr     $ra
/* 01A4 */ nop

# export 2
glabel DIM_BossSpit_update
/* 01A8 */ sw     $a0, 0x0($sp)
/* 01AC */ jr     $ra
/* 01B0 */ nop

# export 3
glabel DIM_BossSpit_print
/* 01B4 */ lui    $gp, 0x0
/* 01B8 */ ori    $gp, $gp, 0x0
/* 01BC */ nop
/* 01C0 */ addiu  $sp, $sp, -0x28
/* 01C4 */ sw     $ra, 0x24($sp)
/* 01C8 */ sw     $gp, 0x20($sp)
/* 01CC */ lb     $t6, 0x3F($sp)
/* 01D0 */ lw     $t7, 0x38($sp)
/* 01D4 */ lui    $at, 0x3F80
/* 01D8 */ beql   $t6, $zero, .L1FC
/* 01DC */ lw     $ra, 0x24($sp)
/* 01E0 */ lw     $t9, GOT_objDrawModel($gp)
/* 01E4 */ mtc1   $at, $f18
/* 01E8 */ sw     $t7, 0x10($sp)
/* 01EC */ jalr   $t9
/* 01F0 */ swc1   $f18, 0x14($sp)
/* 01F4 */ lw     $gp, 0x20($sp)
/* 01F8 */ lw     $ra, 0x24($sp)
.L1FC:
/* 01FC */ addiu  $sp, $sp, 0x28
/* 0200 */ jr     $ra
/* 0204 */ nop

# export 4
glabel DIM_BossSpit_free
/* 0208 */ lui    $gp, 0x0
/* 020C */ ori    $gp, $gp, 0x0
/* 0210 */ nop
/* 0214 */ addiu  $sp, $sp, -0x20
/* 0218 */ sw     $ra, 0x1C($sp)
/* 021C */ sw     $gp, 0x18($sp)
/* 0220 */ or     $a3, $a0, $zero
/* 0224 */ lw     $v0, 0xB8($a3)
/* 0228 */ lw     $a2, 0x4($v0)
/* 022C */ beqz   $a2, .L258
/* 0230 */ nop
/* 0234 */ bnez   $a1, .L258
/* 0238 */ nop
/* 023C */ lw     $t9, GOT_objFreeObject($gp)
/* 0240 */ or     $a0, $a2, $zero
/* 0244 */ sw     $a3, 0x20($sp)
/* 0248 */ jalr   $t9
/* 024C */ nop
/* 0250 */ lw     $gp, 0x18($sp)
/* 0254 */ lw     $a3, 0x20($sp)
.L258:
/* 0258 */ lw     $t6, GOT_gDLL_expgfx($gp)
/* 025C */ or     $a0, $a3, $zero
/* 0260 */ lw     $t6, 0x0($t6)
/* 0264 */ lw     $t7, 0x0($t6)
/* 0268 */ lw     $t9, 0x18($t7)  # gDLL_expgfx[5]
/* 026C */ jalr   $t9
/* 0270 */ nop
/* 0274 */ lw     $gp, 0x18($sp)
/* 0278 */ lw     $ra, 0x1C($sp)
/* 027C */ addiu  $sp, $sp, 0x20
/* 0280 */ jr     $ra
/* 0284 */ nop

# export 5
glabel DIM_BossSpit_getModelFlags
/* 0288 */ sw     $a0, 0x0($sp)
/* 028C */ or     $v0, $zero, $zero
/* 0290 */ jr     $ra
/* 0294 */ nop

# export 6
glabel DIM_BossSpit_getStateSize
/* 0298 */ sw     $a0, 0x0($sp)
/* 029C */ sw     $a1, 0x4($sp)
/* 02A0 */ addiu  $v0, $zero, 0x8
/* 02A4 */ jr     $ra
/* 02A8 */ nop

# creates an LFXEmitter (0x263) with number 0x145 that follows it
glabel DIM_BossSpit_createLight
/* 02AC */ lui    $gp, 0x0
/* 02B0 */ ori    $gp, $gp, 0x0
/* 02B4 */ nop
/* 02B8 */ addiu  $sp, $sp, -0x30
/* 02BC */ sw     $ra, 0x24($sp)
/* 02C0 */ sw     $gp, 0x20($sp)
/* 02C4 */ sw     $a0, 0x30($sp)
/* 02C8 */ lw     $t6, 0x30($sp)
/* 02CC */ lw     $t9, GOT_objNewPlacement($gp)
/* 02D0 */ addiu  $a0, $zero, 0x28
/* 02D4 */ lw     $t7, 0xB8($t6)
/* 02D8 */ addiu  $a1, $zero, 0x263
/* 02DC */ jalr   $t9
/* 02E0 */ sw     $t7, 0x2C($sp)
/* 02E4 */ lw     $v1, 0x30($sp)
/* 02E8 */ lw     $gp, 0x20($sp)
/* 02EC */ addiu  $t0, $zero, 0x1
/* 02F0 */ lwc1   $f4, 0xC($v1)
/* 02F4 */ addiu  $t1, $zero, 0xFF
/* 02F8 */ addiu  $t8, $zero, 0x145
/* 02FC */ swc1   $f4, 0x8($v0)
/* 0300 */ lwc1   $f6, 0x10($v1)
/* 0304 */ addiu  $t9, $zero, -0x1
/* 0308 */ or     $a0, $v0, $zero
/* 030C */ swc1   $f6, 0xC($v0)
/* 0310 */ lwc1   $f8, 0x14($v1)
/* 0314 */ sh     $t8, 0x1E($v0)
/* 0318 */ sh     $t9, 0x22($v0)
/* 031C */ sb     $t0, 0x4($v0)
/* 0320 */ sb     $t0, 0x5($v0)
/* 0324 */ sb     $t1, 0x6($v0)
/* 0328 */ sb     $t1, 0x7($v0)
/* 032C */ swc1   $f8, 0x10($v0)
/* 0330 */ lw     $t9, GOT_objSetupObject($gp)
/* 0334 */ sw     $zero, 0x10($sp)
/* 0338 */ addiu  $a1, $zero, 0x5
/* 033C */ addiu  $a2, $zero, -0x1
/* 0340 */ jalr   $t9
/* 0344 */ addiu  $a3, $zero, -0x1
/* 0348 */ lw     $t2, 0x2C($sp)
/* 034C */ lw     $gp, 0x20($sp)
/* 0350 */ sw     $v0, 0x4($t2)
/* 0354 */ lw     $ra, 0x24($sp)
/* 0358 */ jr     $ra
/* 035C */ addiu  $sp, $sp, 0x30

# falls and spins, moves its light, trail particles
glabel DIM_BossSpit_fly
/* 0360 */ lui    $gp, 0x0
/* 0364 */ ori    $gp, $gp, 0x0
/* 0368 */ nop
/* 036C */ addiu  $sp, $sp, -0x38
/* 0370 */ sw     $s1, 0x24($sp)
/* 0374 */ or     $s1, $a0, $zero
/* 0378 */ sw     $ra, 0x34($sp)
/* 037C */ sw     $gp, 0x30($sp)
/* 0380 */ sw     $s3, 0x2C($sp)
/* 0384 */ sw     $s2, 0x28($sp)
/* 0388 */ sw     $s0, 0x20($sp)
/* 038C */ lw     $t9, GOT_objSetAttack($gp)
/* 0390 */ lw     $s0, 0xB8($s1)
/* 0394 */ or     $a0, $s1, $zero
/* 0398 */ addiu  $a1, $zero, 0x5
/* 039C */ addiu  $a2, $zero, 0x4
/* 03A0 */ jalr   $t9
/* 03A4 */ or     $a3, $zero, $zero
/* 03A8 */ lw     $gp, 0x30($sp)
/* 03AC */ or     $a0, $s1, $zero
/* 03B0 */ addiu  $a1, $zero, 0xA
/* 03B4 */ lw     $t9, GOT_objSetHitRadius($gp)
/* 03B8 */ jalr   $t9
/* 03BC */ nop
/* 03C0 */ lw     $gp, 0x30($sp)
/* 03C4 */ lwc1   $f4, 0xC($s1)
/* 03C8 */ lwc1   $f6, 0x10($s1)
/* 03CC */ lwc1   $f8, 0x14($s1)
/* 03D0 */ lw     $v0, GOT_D_8008C958($gp)
/* 03D4 */ lw     $at, GOT_ro($gp)
/* 03D8 */ swc1   $f4, 0x80($s1)
/* 03DC */ swc1   $f6, 0x84($s1)
/* 03E0 */ swc1   $f8, 0x88($s1)
/* 03E4 */ lwc1   $f16, 0x0($v0)
/* 03E8 */ lwc1   $f10, %lo(ro_0)($at)
/* 03EC */ lwc1   $f4, 0x28($s1)
/* 03F0 */ lw     $at, GOT_ro($gp)
/* 03F4 */ mul.s  $f18, $f10, $f16
/* 03F8 */ lh     $t6, 0x0($s1)
/* 03FC */ lh     $t8, 0x4($s1)
/* 0400 */ lh     $t0, 0x2($s1)
/* 0404 */ addiu  $t7, $t6, 0xAAA
/* 0408 */ addiu  $t9, $t8, 0x38E
/* 040C */ addiu  $t1, $t0, 0x38E
/* 0410 */ sub.s  $f6, $f4, $f18
/* 0414 */ lwc1   $f4, 0x24($s1)
/* 0418 */ or     $a0, $s1, $zero
/* 041C */ swc1   $f6, 0x28($s1)
/* 0420 */ lwc1   $f8, 0x28($s1)
/* 0424 */ lwc1   $f10, %lo(ro_4)($at)
/* 0428 */ sh     $t7, 0x0($s1)
/* 042C */ sh     $t9, 0x4($s1)
/* 0430 */ mul.s  $f16, $f8, $f10
/* 0434 */ sh     $t1, 0x2($s1)
/* 0438 */ lwc1   $f10, 0x2C($s1)
/* 043C */ swc1   $f16, 0x28($s1)
/* 0440 */ lwc1   $f0, 0x0($v0)
/* 0444 */ lwc1   $f6, 0x28($s1)
/* 0448 */ lw     $t9, GOT_objMove($gp)
/* 044C */ mul.s  $f18, $f4, $f0
/* 0450 */ nop
/* 0454 */ mul.s  $f8, $f6, $f0
/* 0458 */ nop
/* 045C */ mul.s  $f16, $f10, $f0
/* 0460 */ mfc1   $a1, $f18
/* 0464 */ mfc1   $a2, $f8
/* 0468 */ mfc1   $a3, $f16
/* 046C */ jalr   $t9
/* 0470 */ nop
/* 0474 */ lw     $v0, 0x4($s0)
/* 0478 */ lw     $gp, 0x30($sp)
/* 047C */ beqz   $v0, .L4A4
/* 0480 */ nop
/* 0484 */ lwc1   $f4, 0xC($s1)
/* 0488 */ swc1   $f4, 0xC($v0)
/* 048C */ lw     $t2, 0x4($s0)
/* 0490 */ lwc1   $f18, 0x10($s1)
/* 0494 */ swc1   $f18, 0x10($t2)
/* 0498 */ lw     $t3, 0x4($s0)
/* 049C */ lwc1   $f6, 0x14($s1)
/* 04A0 */ swc1   $f6, 0x14($t3)
.L4A4:
/* 04A4 */ lw     $s2, GOT_gDLL_partfx($gp)
/* 04A8 */ addiu  $t4, $zero, -0x1
/* 04AC */ sw     $t4, 0x10($sp)
/* 04B0 */ lw     $t5, 0x0($s2)
/* 04B4 */ sw     $zero, 0x14($sp)
/* 04B8 */ or     $a0, $s1, $zero
/* 04BC */ lw     $t6, 0x0($t5)
/* 04C0 */ addiu  $a1, $zero, 0x4B5
/* 04C4 */ or     $a2, $zero, $zero
/* 04C8 */ lw     $t9, 0x8($t6)  # gDLL_partfx[1]
/* 04CC */ addiu  $a3, $zero, 0x1
/* 04D0 */ jalr   $t9
/* 04D4 */ nop
/* 04D8 */ lw     $gp, 0x30($sp)
/* 04DC */ or     $s0, $zero, $zero
/* 04E0 */ addiu  $s3, $zero, 0x4
.L4E4:
/* 04E4 */ lw     $t8, 0x0($s2)
/* 04E8 */ addiu  $t7, $zero, -0x1
/* 04EC */ sw     $t7, 0x10($sp)
/* 04F0 */ sw     $zero, 0x14($sp)
/* 04F4 */ lw     $t0, 0x0($t8)
/* 04F8 */ or     $a0, $s1, $zero
/* 04FC */ addiu  $a1, $zero, 0x4BA
/* 0500 */ lw     $t9, 0x8($t0)  # gDLL_partfx[1]
/* 0504 */ or     $a2, $zero, $zero
/* 0508 */ addiu  $a3, $zero, 0x1
/* 050C */ jalr   $t9
/* 0510 */ nop
/* 0514 */ addiu  $s0, $s0, 0x1
/* 0518 */ bne    $s0, $s3, .L4E4
/* 051C */ lw     $gp, 0x30($sp)
/* 0520 */ lw     $ra, 0x34($sp)
/* 0524 */ lw     $s0, 0x20($sp)
/* 0528 */ lw     $s1, 0x24($sp)
/* 052C */ lw     $s2, 0x28($sp)
/* 0530 */ lw     $s3, 0x2C($sp)
/* 0534 */ jr     $ra
/* 0538 */ addiu  $sp, $sp, 0x38

# after the impact: burst, shake, growing hit radius, fades and deletes itself
glabel DIM_BossSpit_explode
/* 053C */ lui    $gp, 0x0
/* 0540 */ ori    $gp, $gp, 0x0
/* 0544 */ nop
/* 0548 */ addiu  $sp, $sp, -0x40
/* 054C */ sw     $s2, 0x2C($sp)
/* 0550 */ or     $s2, $a0, $zero
/* 0554 */ sw     $ra, 0x3C($sp)
/* 0558 */ sw     $gp, 0x38($sp)
/* 055C */ sw     $s4, 0x34($sp)
/* 0560 */ sw     $s3, 0x30($sp)
/* 0564 */ sw     $s1, 0x28($sp)
/* 0568 */ sw     $s0, 0x24($sp)
/* 056C */ lw     $at, GOT_ro($gp)
/* 0570 */ lwc1   $f4, 0x8($s2)
/* 0574 */ lh     $t6, 0x0($s2)
/* 0578 */ lwc1   $f6, %lo(ro_8)($at)
/* 057C */ lh     $t8, 0x4($s2)
/* 0580 */ lh     $t0, 0x2($s2)
/* 0584 */ add.s  $f8, $f4, $f6
/* 0588 */ lw     $s3, 0xB8($s2)
/* 058C */ addiu  $t7, $t6, 0xAAA
/* 0590 */ addiu  $t9, $t8, 0x38E
/* 0594 */ addiu  $t1, $t0, 0x38E
/* 0598 */ swc1   $f8, 0x8($s2)
/* 059C */ sh     $t7, 0x0($s2)
/* 05A0 */ sh     $t9, 0x4($s2)
/* 05A4 */ sh     $t1, 0x2($s2)
/* 05A8 */ lh     $v0, 0x0($s3)
/* 05AC */ addiu  $at, $zero, 0x1
/* 05B0 */ or     $s0, $zero, $zero
/* 05B4 */ bne    $v0, $at, .L6B4
/* 05B8 */ addiu  $s1, $zero, 0x12
/* 05BC */ lw     $s4, GOT_gDLL_partfx($gp)
.L5C0:
/* 05C0 */ lw     $t3, 0x0($s4)
/* 05C4 */ addiu  $t2, $zero, -0x1
/* 05C8 */ sw     $t2, 0x10($sp)
/* 05CC */ sw     $zero, 0x14($sp)
/* 05D0 */ lw     $t4, 0x0($t3)
/* 05D4 */ or     $a0, $s2, $zero
/* 05D8 */ addiu  $a1, $zero, 0x340
/* 05DC */ lw     $t9, 0x8($t4)  # gDLL_partfx[1]
/* 05E0 */ or     $a2, $zero, $zero
/* 05E4 */ addiu  $a3, $zero, 0x1
/* 05E8 */ jalr   $t9
/* 05EC */ nop
/* 05F0 */ addiu  $s0, $s0, 0x1
/* 05F4 */ bne    $s0, $s1, .L5C0
/* 05F8 */ lw     $gp, 0x38($sp)
/* 05FC */ lw     $t6, 0x0($s4)
/* 0600 */ addiu  $t5, $zero, -0x1
/* 0604 */ sw     $t5, 0x10($sp)
/* 0608 */ sw     $zero, 0x14($sp)
/* 060C */ lw     $t7, 0x0($t6)
/* 0610 */ or     $a0, $s2, $zero
/* 0614 */ addiu  $a1, $zero, 0x4BB
/* 0618 */ lw     $t9, 0x8($t7)  # gDLL_partfx[1]
/* 061C */ or     $a2, $zero, $zero
/* 0620 */ addiu  $a3, $zero, 0x1
/* 0624 */ jalr   $t9
/* 0628 */ nop
/* 062C */ lw     $gp, 0x38($sp)
/* 0630 */ sw     $zero, 0x10($sp)
/* 0634 */ sw     $zero, 0x14($sp)
/* 0638 */ lw     $s0, GOT_gDLL_amsfx($gp)
/* 063C */ sw     $zero, 0x18($sp)
/* 0640 */ or     $a0, $s2, $zero
/* 0644 */ lw     $t8, 0x0($s0)
/* 0648 */ addiu  $a1, $zero, 0x380
/* 064C */ addiu  $a2, $zero, 0x7F
/* 0650 */ lw     $t0, 0x0($t8)
/* 0654 */ or     $a3, $zero, $zero
/* 0658 */ lw     $t9, 0xC($t0)  # gDLL_amsfx[2]
/* 065C */ jalr   $t9
/* 0660 */ nop
/* 0664 */ lw     $t1, 0x0($s0)
/* 0668 */ sw     $zero, 0x10($sp)
/* 066C */ sw     $zero, 0x14($sp)
/* 0670 */ sw     $zero, 0x18($sp)
/* 0674 */ lw     $t2, 0x0($t1)
/* 0678 */ lw     $gp, 0x38($sp)
/* 067C */ or     $a0, $s2, $zero
/* 0680 */ lw     $t9, 0xC($t2)  # gDLL_amsfx[2]
/* 0684 */ addiu  $a1, $zero, 0x386
/* 0688 */ addiu  $a2, $zero, 0x7F
/* 068C */ jalr   $t9
/* 0690 */ or     $a3, $zero, $zero
/* 0694 */ lw     $gp, 0x38($sp)
/* 0698 */ lui    $at, 0x4040
/* 069C */ mtc1   $at, $f12
/* 06A0 */ lw     $t9, GOT_camSetShake($gp)
/* 06A4 */ jalr   $t9
/* 06A8 */ nop
/* 06AC */ lw     $gp, 0x38($sp)
/* 06B0 */ lh     $v0, 0x0($s3)
.L6B4:
/* 06B4 */ lw     $t3, GOT_D_8008C950($gp)
/* 06B8 */ lw     $s4, GOT_gDLL_partfx($gp)
/* 06BC */ lbu    $t3, 0x0($t3)
/* 06C0 */ addu   $t4, $v0, $t3
/* 06C4 */ sh     $t4, 0x0($s3)
/* 06C8 */ lh     $v0, 0x0($s3)
/* 06CC */ slti   $at, $v0, 0x201
/* 06D0 */ bnel   $at, $zero, .L6F4
/* 06D4 */ mtc1   $v0, $f10
/* 06D8 */ lw     $t9, GOT_objFreeObject($gp)
/* 06DC */ or     $a0, $s2, $zero
/* 06E0 */ jalr   $t9
/* 06E4 */ nop
/* 06E8 */ lw     $gp, 0x38($sp)
/* 06EC */ lh     $v0, 0x0($s3)
/* 06F0 */ mtc1   $v0, $f10
.L6F4:
/* 06F4 */ lui    $at, 0x4280
/* 06F8 */ mtc1   $at, $f18
/* 06FC */ cvt.s.w $f16, $f10
/* 0700 */ lui    $at, 0x437F
/* 0704 */ mtc1   $at, $f6
/* 0708 */ lw     $at, GOT_bss($gp)
/* 070C */ addiu  $t7, $zero, 0xFF
/* 0710 */ sra    $t8, $v0, 2
/* 0714 */ div.s  $f4, $f16, $f18
/* 0718 */ addiu  $t0, $zero, 0x94
/* 071C */ subu   $t1, $t0, $t8
/* 0720 */ or     $a0, $s2, $zero
/* 0724 */ sw     $t1, %lo(bss_0)($at)
/* 0728 */ mul.s  $f8, $f4, $f6
/* 072C */ trunc.w.s $f10, $f8
/* 0730 */ mfc1   $t6, $f10
/* 0734 */ nop
/* 0738 */ subu   $s0, $t7, $t6
/* 073C */ bltzl  $s0, .L7EC
/* 0740 */ lw     $a3, 0x4($s3)
/* 0744 */ lw     $t9, GOT_objSetAttack($gp)
/* 0748 */ addiu  $a1, $zero, 0x5
/* 074C */ addiu  $a2, $zero, 0x2
/* 0750 */ jalr   $t9
/* 0754 */ or     $a3, $zero, $zero
/* 0758 */ lw     $t2, 0x54($s2)
/* 075C */ lw     $gp, 0x38($sp)
/* 0760 */ or     $a0, $s2, $zero
/* 0764 */ lh     $t9, 0x52($t2)
/* 0768 */ lw     $at, GOT_ro($gp)
/* 076C */ mtc1   $t9, $f16
/* 0770 */ lwc1   $f4, %lo(ro_C)($at)
/* 0774 */ lw     $t9, GOT_objSetHitRadius($gp)
/* 0778 */ cvt.s.w $f18, $f16
/* 077C */ add.s  $f6, $f18, $f4
/* 0780 */ trunc.w.s $f8, $f6
/* 0784 */ mfc1   $a1, $f8
/* 0788 */ nop
/* 078C */ sll    $t4, $a1, 16
/* 0790 */ jalr   $t9
/* 0794 */ sra    $a1, $t4, 16
/* 0798 */ lw     $gp, 0x38($sp)
/* 079C */ sb     $s0, 0x36($s2)
/* 07A0 */ lw     $a3, 0x4($s3)
/* 07A4 */ beqz   $a3, .L888
/* 07A8 */ nop
/* 07AC */ lw     $t0, GOT_gDLL_newlfx($gp)
/* 07B0 */ lw     $v0, 0xB8($a3)
/* 07B4 */ sll    $a2, $s0, 16
/* 07B8 */ lw     $t0, 0x0($t0)
/* 07BC */ lw     $t7, 0x108($v0)
/* 07C0 */ sra    $t6, $a2, 16
/* 07C4 */ lw     $t8, 0x0($t0)
/* 07C8 */ or     $a2, $t6, $zero
/* 07CC */ or     $a1, $zero, $zero
/* 07D0 */ lw     $t9, 0x1C($t8)  # gDLL_newlfx[6]
/* 07D4 */ lhu    $a0, 0x10($t7)
/* 07D8 */ jalr   $t9
/* 07DC */ nop
/* 07E0 */ b      .L888
/* 07E4 */ lw     $gp, 0x38($sp)
/* 07E8 */ lw     $a3, 0x4($s3)
.L7EC:
/* 07EC */ beqz   $a3, .L80C
/* 07F0 */ nop
/* 07F4 */ lw     $t9, GOT_objFreeObject($gp)
/* 07F8 */ or     $a0, $a3, $zero
/* 07FC */ jalr   $t9
/* 0800 */ nop
/* 0804 */ lw     $gp, 0x38($sp)
/* 0808 */ sw     $zero, 0x4($s3)
.L80C:
/* 080C */ lw     $t1, GOT_bss($gp)
/* 0810 */ sb     $zero, 0x36($s2)
/* 0814 */ lui    $at, 0x4120
/* 0818 */ lw     $t1, %lo(bss_0)($t1)
/* 081C */ mtc1   $at, $f10
/* 0820 */ or     $a0, $s2, $zero
/* 0824 */ addiu  $t2, $t1, -0x40
/* 0828 */ sra    $t3, $t2, 1
/* 082C */ mtc1   $t3, $f16
/* 0830 */ nop
/* 0834 */ cvt.s.w $f18, $f16
/* 0838 */ c.lt.s $f10, $f18
/* 083C */ nop
/* 0840 */ bc1f   .L888
/* 0844 */ nop
/* 0848 */ lw     $t9, GOT_objSetAttack($gp)
/* 084C */ addiu  $a1, $zero, 0x9
/* 0850 */ addiu  $a2, $zero, 0x1
/* 0854 */ jalr   $t9
/* 0858 */ or     $a3, $zero, $zero
/* 085C */ lw     $gp, 0x38($sp)
/* 0860 */ or     $a0, $s2, $zero
/* 0864 */ lw     $a1, GOT_bss($gp)
/* 0868 */ lw     $t9, GOT_objSetHitRadius($gp)
/* 086C */ lw     $a1, %lo(bss_0)($a1)
/* 0870 */ addiu  $a1, $a1, -0x40
/* 0874 */ sra    $t4, $a1, 1
/* 0878 */ sll    $t5, $t4, 16
/* 087C */ jalr   $t9
/* 0880 */ sra    $a1, $t5, 16
/* 0884 */ lw     $gp, 0x38($sp)
.L888:
/* 0888 */ lw     $t0, GOT_bss($gp)
/* 088C */ lw     $t8, 0x0($s4)
/* 0890 */ addiu  $t6, $zero, -0x1
/* 0894 */ addiu  $t0, $t0, %lo(bss_0)
/* 0898 */ sw     $t0, 0x14($sp)
/* 089C */ sw     $t6, 0x10($sp)
/* 08A0 */ lw     $t9, 0x0($t8)
/* 08A4 */ or     $a0, $s2, $zero
/* 08A8 */ addiu  $a1, $zero, 0x4BC
/* 08AC */ lw     $t9, 0x8($t9)  # gDLL_partfx[1]
/* 08B0 */ or     $a2, $zero, $zero
/* 08B4 */ addiu  $a3, $zero, 0x1
/* 08B8 */ jalr   $t9
/* 08BC */ nop
/* 08C0 */ lw     $gp, 0x38($sp)
/* 08C4 */ lw     $ra, 0x3C($sp)
/* 08C8 */ lw     $s0, 0x24($sp)
/* 08CC */ lw     $s1, 0x28($sp)
/* 08D0 */ lw     $s2, 0x2C($sp)
/* 08D4 */ lw     $s3, 0x30($sp)
/* 08D8 */ lw     $s4, 0x34($sp)
/* 08DC */ jr     $ra
/* 08E0 */ addiu  $sp, $sp, 0x40
/* 08E4 */ nop
/* 08E8 */ nop
/* 08EC */ nop

dll_rodata
ro_0:
    .word 0x3D8F5C29  # 0.07f
ro_4:
    .word 0x3F7851EC  # 0.97f
ro_8:
    .word 0x3DCCCCCD  # 0.1f
ro_C:
    .word 0x40066666  # 2.1f

dll_bss
bss_0: .space 0x10
