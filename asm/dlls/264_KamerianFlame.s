# DLL 264 (id 0x8037): KamerianFlame (objects: KamerianFlame)
# text 0x690, rodata 0x10, data 0x0, bss 0x10
.include "dll.inc"

dll_header 7, 1, 0
dll_ctor   KamerianFlame_ctor
dll_dtor   KamerianFlame_dtor
dll_export KamerianFlame_setup  # 0
dll_export KamerianFlame_control  # 1
dll_export KamerianFlame_update  # 2
dll_export KamerianFlame_print  # 3
dll_export KamerianFlame_free  # 4
dll_export KamerianFlame_getModelFlags  # 5
dll_export KamerianFlame_getStateSize  # 6
dll_header_end

dll_got
got_import objHitsOff, 0x10
got_import gDLL_amsfx, 0x14
got_import gDLL_partfx, 0x18
got_import D_8008C950, 0x1C
got_import objFreeObject, 0x20
got_import D_8008C958, 0x24
got_import arctan2f, 0x28
got_import sqrtf, 0x2C
got_import objMove, 0x30
got_import objSetAttack, 0x34
got_import objSetHitRadius, 0x38
got_import objHitsOn, 0x3C
got_import objGetPlayer, 0x40
got_import objGetSidekick, 0x44
got_import camEnableShakeOffset, 0x48
got_import camSetShake, 0x4C
got_import camDisableShakeOffset, 0x50
dll_gp_relocs
    .word KamerianFlame_setup
    .word KamerianFlame_emitTrail
    .word KamerianFlame_control
    .word KamerianFlame_update
    .word KamerianFlame_free
dll_data_relocs
dll_got_end

dll_text

glabel KamerianFlame_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel KamerianFlame_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel KamerianFlame_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x30
/* 0028 */ sw     $ra, 0x2C($sp)
/* 002C */ sw     $gp, 0x28($sp)
/* 0030 */ sw     $a1, 0x34($sp)
/* 0034 */ sw     $a2, 0x38($sp)
/* 0038 */ addiu  $t6, $zero, 0xFF
/* 003C */ sb     $t6, 0x36($a0)
/* 0040 */ lw     $t9, GOT_objHitsOff($gp)
/* 0044 */ sw     $a0, 0x30($sp)
/* 0048 */ jalr   $t9
/* 004C */ nop
/* 0050 */ lw     $a0, 0x30($sp)
/* 0054 */ lw     $gp, 0x28($sp)
/* 0058 */ lw     $v0, 0x64($a0)
/* 005C */ beqz   $v0, .L88
/* 0060 */ nop
/* 0064 */ lw     $t7, 0x30($v0)
/* 0068 */ lui    $at, 0x4020
/* 006C */ mtc1   $at, $f6
/* 0070 */ ori    $t8, $t7, 0x810
/* 0074 */ sw     $t8, 0x30($v0)
/* 0078 */ lw     $v0, 0x64($a0)
/* 007C */ lwc1   $f4, 0x0($v0)
/* 0080 */ mul.s  $f8, $f4, $f6
/* 0084 */ swc1   $f8, 0x2C($v0)
.L88:
/* 0088 */ lw     $t9, GOT_gDLL_amsfx($gp)
/* 008C */ sw     $zero, 0x10($sp)
/* 0090 */ sw     $zero, 0x14($sp)
/* 0094 */ lw     $t9, 0x0($t9)
/* 0098 */ sw     $zero, 0x18($sp)
/* 009C */ sw     $a0, 0x30($sp)
/* 00A0 */ lw     $t0, 0x0($t9)
/* 00A4 */ addiu  $a1, $zero, 0x9B1
/* 00A8 */ addiu  $a2, $zero, 0x7F
/* 00AC */ lw     $t9, 0xC($t0)  # gDLL_amsfx[2]
/* 00B0 */ or     $a3, $zero, $zero
/* 00B4 */ jalr   $t9
/* 00B8 */ nop
/* 00BC */ lw     $gp, 0x28($sp)
/* 00C0 */ lw     $a0, 0x30($sp)
/* 00C4 */ lw     $a3, GOT_bss($gp)
/* 00C8 */ addiu  $a3, $a3, %lo(bss_4)
/* 00CC */ lw     $t1, 0x0($a3)
/* 00D0 */ bnel   $t1, $zero, .L10C
/* 00D4 */ lw     $ra, 0x2C($sp)
/* 00D8 */ lw     $t2, GOT_gDLL_amsfx($gp)
/* 00DC */ sw     $zero, 0x10($sp)
/* 00E0 */ sw     $zero, 0x14($sp)
/* 00E4 */ lw     $t2, 0x0($t2)
/* 00E8 */ sw     $zero, 0x18($sp)
/* 00EC */ addiu  $a1, $zero, 0x9B2
/* 00F0 */ lw     $t3, 0x0($t2)
/* 00F4 */ addiu  $a2, $zero, 0x7F
/* 00F8 */ lw     $t9, 0xC($t3)  # gDLL_amsfx[2]
/* 00FC */ jalr   $t9
/* 0100 */ nop
/* 0104 */ lw     $gp, 0x28($sp)
/* 0108 */ lw     $ra, 0x2C($sp)
.L10C:
/* 010C */ addiu  $sp, $sp, 0x30
/* 0110 */ jr     $ra
/* 0114 */ nop

# particle 0x680 at three places along the way of the last frame
glabel KamerianFlame_emitTrail
/* 0118 */ lui    $gp, 0x0
/* 011C */ ori    $gp, $gp, 0x0
/* 0120 */ nop
/* 0124 */ addiu  $sp, $sp, -0x50
/* 0128 */ mtc1   $zero, $f0
/* 012C */ sw     $ra, 0x24($sp)
/* 0130 */ sw     $gp, 0x20($sp)
/* 0134 */ lw     $at, GOT_ro($gp)
/* 0138 */ lw     $t7, GOT_gDLL_partfx($gp)
/* 013C */ addiu  $t6, $zero, -0x1
/* 0140 */ lwc1   $f4, %lo(ro_0)($at)
/* 0144 */ lw     $t7, 0x0($t7)
/* 0148 */ swc1   $f0, 0x38($sp)
/* 014C */ swc1   $f0, 0x3C($sp)
/* 0150 */ swc1   $f0, 0x40($sp)
/* 0154 */ sh     $zero, 0x30($sp)
/* 0158 */ sh     $zero, 0x2E($sp)
/* 015C */ sh     $zero, 0x2C($sp)
/* 0160 */ sw     $t6, 0x10($sp)
/* 0164 */ sw     $zero, 0x14($sp)
/* 0168 */ sw     $a0, 0x50($sp)
/* 016C */ swc1   $f4, 0x34($sp)
/* 0170 */ lw     $t8, 0x0($t7)
/* 0174 */ addiu  $a1, $zero, 0x680
/* 0178 */ addiu  $a2, $sp, 0x2C
/* 017C */ lw     $t9, 0x8($t8)  # gDLL_partfx[1]
/* 0180 */ addiu  $a3, $zero, 0x1
/* 0184 */ jalr   $t9
/* 0188 */ nop
/* 018C */ lw     $a0, 0x50($sp)
/* 0190 */ lui    $at, 0x4040
/* 0194 */ mtc1   $at, $f14
/* 0198 */ lwc1   $f6, 0xC($a0)
/* 019C */ lwc1   $f8, 0x80($a0)
/* 01A0 */ lwc1   $f10, 0x10($a0)
/* 01A4 */ lwc1   $f16, 0x84($a0)
/* 01A8 */ lwc1   $f18, 0x14($a0)
/* 01AC */ lwc1   $f4, 0x88($a0)
/* 01B0 */ sub.s  $f0, $f6, $f8
/* 01B4 */ lw     $gp, 0x20($sp)
/* 01B8 */ addiu  $t0, $zero, -0x1
/* 01BC */ sub.s  $f2, $f10, $f16
/* 01C0 */ lw     $t1, GOT_gDLL_partfx($gp)
/* 01C4 */ sw     $t0, 0x10($sp)
/* 01C8 */ sub.s  $f12, $f18, $f4
/* 01CC */ lw     $t1, 0x0($t1)
/* 01D0 */ sw     $zero, 0x14($sp)
/* 01D4 */ div.s  $f6, $f0, $f14
/* 01D8 */ addiu  $a1, $zero, 0x680
/* 01DC */ addiu  $a2, $sp, 0x2C
/* 01E0 */ addiu  $a3, $zero, 0x1
/* 01E4 */ div.s  $f8, $f2, $f14
/* 01E8 */ swc1   $f6, 0x38($sp)
/* 01EC */ div.s  $f10, $f12, $f14
/* 01F0 */ swc1   $f8, 0x3C($sp)
/* 01F4 */ swc1   $f10, 0x40($sp)
/* 01F8 */ lw     $t2, 0x0($t1)
/* 01FC */ lw     $t9, 0x8($t2)  # gDLL_partfx[1]
/* 0200 */ jalr   $t9
/* 0204 */ nop
/* 0208 */ lui    $at, 0x4080
/* 020C */ mtc1   $at, $f0
/* 0210 */ lwc1   $f16, 0x38($sp)
/* 0214 */ lwc1   $f4, 0x3C($sp)
/* 0218 */ lwc1   $f8, 0x40($sp)
/* 021C */ mul.s  $f18, $f16, $f0
/* 0220 */ lw     $gp, 0x20($sp)
/* 0224 */ addiu  $t3, $zero, -0x1
/* 0228 */ mul.s  $f6, $f4, $f0
/* 022C */ lw     $t4, GOT_gDLL_partfx($gp)
/* 0230 */ sw     $t3, 0x10($sp)
/* 0234 */ mul.s  $f10, $f8, $f0
/* 0238 */ lw     $t4, 0x0($t4)
/* 023C */ swc1   $f18, 0x38($sp)
/* 0240 */ sw     $zero, 0x14($sp)
/* 0244 */ swc1   $f6, 0x3C($sp)
/* 0248 */ lw     $a0, 0x50($sp)
/* 024C */ addiu  $a1, $zero, 0x680
/* 0250 */ swc1   $f10, 0x40($sp)
/* 0254 */ lw     $t5, 0x0($t4)
/* 0258 */ addiu  $a2, $sp, 0x2C
/* 025C */ addiu  $a3, $zero, 0x1
/* 0260 */ lw     $t9, 0x8($t5)  # gDLL_partfx[1]
/* 0264 */ jalr   $t9
/* 0268 */ nop
/* 026C */ lw     $gp, 0x20($sp)
/* 0270 */ lw     $ra, 0x24($sp)
/* 0274 */ addiu  $sp, $sp, 0x50
/* 0278 */ jr     $ra
/* 027C */ nop

# export 1
glabel KamerianFlame_control
/* 0280 */ lui    $gp, 0x0
/* 0284 */ ori    $gp, $gp, 0x0
/* 0288 */ nop
/* 028C */ addiu  $sp, $sp, -0x30
/* 0290 */ sw     $s1, 0x20($sp)
/* 0294 */ or     $s1, $a0, $zero
/* 0298 */ sw     $ra, 0x2C($sp)
/* 029C */ sw     $gp, 0x28($sp)
/* 02A0 */ sw     $s2, 0x24($sp)
/* 02A4 */ sw     $s0, 0x1C($sp)
/* 02A8 */ lw     $v1, GOT_D_8008C950($gp)
/* 02AC */ lbu    $v0, 0x36($s1)
/* 02B0 */ lbu    $v1, 0x0($v1)
/* 02B4 */ sll    $t6, $v1, 2
/* 02B8 */ subu   $t6, $t6, $v1
/* 02BC */ slt    $at, $t6, $v0
/* 02C0 */ bnez   $at, .L2E4
/* 02C4 */ or     $v1, $t6, $zero
/* 02C8 */ sb     $zero, 0x36($s1)
/* 02CC */ lw     $t9, GOT_objFreeObject($gp)
/* 02D0 */ or     $a0, $s1, $zero
/* 02D4 */ jalr   $t9
/* 02D8 */ nop
/* 02DC */ b      .L500
/* 02E0 */ lw     $gp, 0x28($sp)
.L2E4:
/* 02E4 */ addiu  $at, $zero, 0xFF
/* 02E8 */ beq    $v0, $at, .L2F8
/* 02EC */ subu   $t7, $v0, $v1
/* 02F0 */ b      .L500
/* 02F4 */ sb     $t7, 0x36($s1)
.L2F8:
/* 02F8 */ lw     $s0, GOT_D_8008C958($gp)
/* 02FC */ lw     $at, GOT_ro($gp)
/* 0300 */ lwc1   $f10, 0x28($s1)
/* 0304 */ lwc1   $f6, 0x0($s0)
/* 0308 */ lwc1   $f4, %lo(ro_4)($at)
/* 030C */ lwc1   $f12, 0x24($s1)
/* 0310 */ lwc1   $f14, 0x2C($s1)
/* 0314 */ mul.s  $f8, $f4, $f6
/* 0318 */ add.s  $f16, $f10, $f8
/* 031C */ swc1   $f16, 0x28($s1)
/* 0320 */ lw     $t9, GOT_arctan2f($gp)
/* 0324 */ jalr   $t9
/* 0328 */ nop
/* 032C */ lwc1   $f0, 0x24($s1)
/* 0330 */ lwc1   $f2, 0x2C($s1)
/* 0334 */ lw     $gp, 0x28($sp)
/* 0338 */ mul.s  $f18, $f0, $f0
/* 033C */ sh     $v0, 0x0($s1)
/* 0340 */ lw     $t9, GOT_sqrtf($gp)
/* 0344 */ mul.s  $f4, $f2, $f2
/* 0348 */ jalr   $t9
/* 034C */ add.s  $f12, $f18, $f4
/* 0350 */ lw     $gp, 0x28($sp)
/* 0354 */ mov.s  $f12, $f0
/* 0358 */ lwc1   $f14, 0x28($s1)
/* 035C */ lw     $t9, GOT_arctan2f($gp)
/* 0360 */ jalr   $t9
/* 0364 */ nop
/* 0368 */ lw     $gp, 0x28($sp)
/* 036C */ addiu  $t8, $v0, -0x4000
/* 0370 */ sh     $t8, 0x2($s1)
/* 0374 */ lwc1   $f0, 0x0($s0)
/* 0378 */ lwc1   $f6, 0x24($s1)
/* 037C */ lwc1   $f8, 0x28($s1)
/* 0380 */ lwc1   $f18, 0x2C($s1)
/* 0384 */ mul.s  $f10, $f6, $f0
/* 0388 */ lw     $t9, GOT_objMove($gp)
/* 038C */ or     $a0, $s1, $zero
/* 0390 */ mul.s  $f16, $f8, $f0
/* 0394 */ nop
/* 0398 */ mul.s  $f4, $f18, $f0
/* 039C */ mfc1   $a1, $f10
/* 03A0 */ mfc1   $a2, $f16
/* 03A4 */ mfc1   $a3, $f4
/* 03A8 */ jalr   $t9
/* 03AC */ nop
/* 03B0 */ lw     $gp, 0x28($sp)
/* 03B4 */ or     $a0, $s1, $zero
/* 03B8 */ addiu  $a1, $zero, 0xA
/* 03BC */ lw     $t9, GOT_objSetAttack($gp)
/* 03C0 */ addiu  $a2, $zero, 0x1
/* 03C4 */ or     $a3, $zero, $zero
/* 03C8 */ jalr   $t9
/* 03CC */ nop
/* 03D0 */ lw     $gp, 0x28($sp)
/* 03D4 */ or     $a0, $s1, $zero
/* 03D8 */ addiu  $a1, $zero, 0x10
/* 03DC */ lw     $t9, GOT_objSetHitRadius($gp)
/* 03E0 */ jalr   $t9
/* 03E4 */ nop
/* 03E8 */ lw     $gp, 0x28($sp)
/* 03EC */ or     $a0, $s1, $zero
/* 03F0 */ lw     $t9, GOT_objHitsOn($gp)
/* 03F4 */ jalr   $t9
/* 03F8 */ nop
/* 03FC */ lw     $t9, 0x54($s1)
/* 0400 */ lw     $gp, 0x28($sp)
/* 0404 */ lw     $t0, 0x48($t9)
/* 0408 */ beqz   $t0, .L4E8
/* 040C */ nop
/* 0410 */ lw     $t9, GOT_objGetPlayer($gp)
/* 0414 */ jalr   $t9
/* 0418 */ nop
/* 041C */ lw     $t1, 0x54($s1)
/* 0420 */ lw     $gp, 0x28($sp)
/* 0424 */ lw     $t2, 0x48($t1)
/* 0428 */ beq    $v0, $t2, .L450
/* 042C */ nop
/* 0430 */ lw     $t9, GOT_objGetSidekick($gp)
/* 0434 */ jalr   $t9
/* 0438 */ nop
/* 043C */ lw     $t3, 0x54($s1)
/* 0440 */ lw     $gp, 0x28($sp)
/* 0444 */ lw     $t4, 0x48($t3)
/* 0448 */ bne    $v0, $t4, .L4E8
/* 044C */ nop
.L450:
/* 0450 */ lw     $t9, GOT_camEnableShakeOffset($gp)
/* 0454 */ jalr   $t9
/* 0458 */ nop
/* 045C */ lw     $gp, 0x28($sp)
/* 0460 */ lui    $at, 0x3F80
/* 0464 */ mtc1   $at, $f12
/* 0468 */ lw     $t9, GOT_camSetShake($gp)
/* 046C */ jalr   $t9
/* 0470 */ nop
/* 0474 */ lw     $gp, 0x28($sp)
/* 0478 */ addiu  $t5, $zero, 0x9B5
/* 047C */ addiu  $s0, $zero, 0x18
/* 0480 */ lw     $at, GOT_bss($gp)
/* 0484 */ lw     $s2, GOT_gDLL_partfx($gp)
/* 0488 */ sw     $t5, %lo(bss_0)($at)
.L48C:
/* 048C */ lw     $t7, 0x0($s2)
/* 0490 */ addiu  $t6, $zero, -0x1
/* 0494 */ sw     $t6, 0x10($sp)
/* 0498 */ sw     $zero, 0x14($sp)
/* 049C */ lw     $t8, 0x0($t7)
/* 04A0 */ or     $a0, $s1, $zero
/* 04A4 */ addiu  $a1, $zero, 0x343
/* 04A8 */ lw     $t9, 0x8($t8)  # gDLL_partfx[1]
/* 04AC */ or     $a2, $zero, $zero
/* 04B0 */ addiu  $a3, $zero, 0x1
/* 04B4 */ jalr   $t9
/* 04B8 */ nop
/* 04BC */ or     $v1, $s0, $zero
/* 04C0 */ lw     $gp, 0x28($sp)
/* 04C4 */ bnez   $s0, .L48C
/* 04C8 */ addiu  $s0, $s0, -0x1
/* 04CC */ sb     $zero, 0x36($s1)
/* 04D0 */ lw     $t9, GOT_objHitsOff($gp)
/* 04D4 */ or     $a0, $s1, $zero
/* 04D8 */ jalr   $t9
/* 04DC */ nop
/* 04E0 */ b      .L500
/* 04E4 */ lw     $gp, 0x28($sp)
.L4E8:
/* 04E8 */ lw     $t9, GOT_text($gp)
/* 04EC */ or     $a0, $s1, $zero
/* 04F0 */ addiu  $t9, $t9, %lo(KamerianFlame_emitTrail)
/* 04F4 */ jalr   $t9
/* 04F8 */ nop
/* 04FC */ lw     $gp, 0x28($sp)
.L500:
/* 0500 */ lw     $ra, 0x2C($sp)
/* 0504 */ lw     $s0, 0x1C($sp)
/* 0508 */ lw     $s1, 0x20($sp)
/* 050C */ lw     $s2, 0x24($sp)
/* 0510 */ jr     $ra
/* 0514 */ addiu  $sp, $sp, 0x30

# export 2
glabel KamerianFlame_update
/* 0518 */ lui    $gp, 0x0
/* 051C */ ori    $gp, $gp, 0x0
/* 0520 */ nop
/* 0524 */ addiu  $sp, $sp, -0x20
/* 0528 */ sw     $ra, 0x1C($sp)
/* 052C */ sw     $gp, 0x18($sp)
/* 0530 */ lw     $v0, 0x54($a0)
/* 0534 */ lb     $t6, 0x9D($v0)
/* 0538 */ beql   $t6, $zero, .L590
/* 053C */ lw     $ra, 0x1C($sp)
/* 0540 */ lwc1   $f4, 0x34($v0)
/* 0544 */ mtc1   $zero, $f0
/* 0548 */ addiu  $t7, $zero, 0xFE
/* 054C */ swc1   $f4, 0xC($a0)
/* 0550 */ lwc1   $f6, 0x38($v0)
/* 0554 */ swc1   $f6, 0x10($a0)
/* 0558 */ lwc1   $f8, 0x3C($v0)
/* 055C */ sb     $t7, 0x36($a0)
/* 0560 */ swc1   $f0, 0x24($a0)
/* 0564 */ swc1   $f0, 0x28($a0)
/* 0568 */ swc1   $f0, 0x2C($a0)
/* 056C */ swc1   $f8, 0x14($a0)
/* 0570 */ lw     $t9, GOT_objHitsOff($gp)
/* 0574 */ jalr   $t9
/* 0578 */ nop
/* 057C */ lw     $gp, 0x18($sp)
/* 0580 */ addiu  $t8, $zero, 0x9B4
/* 0584 */ lw     $at, GOT_bss($gp)
/* 0588 */ sw     $t8, %lo(bss_0)($at)
/* 058C */ lw     $ra, 0x1C($sp)
.L590:
/* 0590 */ addiu  $sp, $sp, 0x20
/* 0594 */ jr     $ra
/* 0598 */ nop

# export 3
glabel KamerianFlame_print
/* 059C */ sw     $a0, 0x0($sp)
/* 05A0 */ sw     $a1, 0x4($sp)
/* 05A4 */ sw     $a2, 0x8($sp)
/* 05A8 */ sw     $a3, 0xC($sp)
/* 05AC */ jr     $ra
/* 05B0 */ nop

# export 4
glabel KamerianFlame_free
/* 05B4 */ lui    $gp, 0x0
/* 05B8 */ ori    $gp, $gp, 0x0
/* 05BC */ nop
/* 05C0 */ addiu  $sp, $sp, -0x30
/* 05C4 */ sw     $ra, 0x2C($sp)
/* 05C8 */ sw     $gp, 0x28($sp)
/* 05CC */ sw     $a0, 0x30($sp)
/* 05D0 */ sw     $a1, 0x34($sp)
/* 05D4 */ lw     $a1, GOT_bss($gp)
/* 05D8 */ lw     $a1, %lo(bss_4)($a1)
/* 05DC */ beqz   $a1, .L60C
/* 05E0 */ nop
/* 05E4 */ lw     $t6, GOT_gDLL_amsfx($gp)
/* 05E8 */ or     $a0, $a1, $zero
/* 05EC */ lw     $t6, 0x0($t6)
/* 05F0 */ lw     $t7, 0x0($t6)
/* 05F4 */ lw     $t9, 0x1C($t7)  # gDLL_amsfx[6]
/* 05F8 */ jalr   $t9
/* 05FC */ nop
/* 0600 */ lw     $gp, 0x28($sp)
/* 0604 */ lw     $at, GOT_bss($gp)
/* 0608 */ sw     $zero, %lo(bss_4)($at)
.L60C:
/* 060C */ lw     $t8, GOT_gDLL_amsfx($gp)
/* 0610 */ sw     $zero, 0x10($sp)
/* 0614 */ sw     $zero, 0x14($sp)
/* 0618 */ lw     $t8, 0x0($t8)
/* 061C */ sw     $zero, 0x18($sp)
/* 0620 */ lw     $a1, GOT_bss($gp)
/* 0624 */ lw     $t0, 0x0($t8)
/* 0628 */ lw     $a0, 0x30($sp)
/* 062C */ addiu  $a2, $zero, 0x7F
/* 0630 */ lw     $t9, 0xC($t0)  # gDLL_amsfx[2]
/* 0634 */ or     $a3, $zero, $zero
/* 0638 */ lhu    $a1, %lo(bss_2)($a1)
/* 063C */ jalr   $t9
/* 0640 */ nop
/* 0644 */ lw     $gp, 0x28($sp)
/* 0648 */ lw     $t9, GOT_camDisableShakeOffset($gp)
/* 064C */ jalr   $t9
/* 0650 */ nop
/* 0654 */ lw     $gp, 0x28($sp)
/* 0658 */ lw     $ra, 0x2C($sp)
/* 065C */ addiu  $sp, $sp, 0x30
/* 0660 */ jr     $ra
/* 0664 */ nop

# export 5
glabel KamerianFlame_getModelFlags
/* 0668 */ sw     $a0, 0x0($sp)
/* 066C */ or     $v0, $zero, $zero
/* 0670 */ jr     $ra
/* 0674 */ nop

# export 6
glabel KamerianFlame_getStateSize
/* 0678 */ sw     $a0, 0x0($sp)
/* 067C */ sw     $a1, 0x4($sp)
/* 0680 */ or     $v0, $zero, $zero
/* 0684 */ jr     $ra
/* 0688 */ nop
/* 068C */ nop

dll_rodata
ro_0:
    .word 0x3B449BA6  # 0.003f
ro_4:
    .word 0xBD3C6A7F  # -0.046f
    .word 0x00000000
    .word 0x00000000

dll_bss
bss_0: .space 0x2
bss_2: .space 0x2
bss_4: .space 0xC
