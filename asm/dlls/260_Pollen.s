# DLL 260 (id 0x8033): Pollen (objects: Pollen)
# text 0x6F0, rodata 0x10, data 0x0, bss 0x0
.include "dll.inc"

dll_header 7, 1, 0
dll_ctor   Pollen_ctor
dll_dtor   Pollen_dtor
dll_export Pollen_setup  # 0
dll_export Pollen_control  # 1
dll_export Pollen_update  # 2
dll_export Pollen_print  # 3
dll_export Pollen_free  # 4
dll_export Pollen_getModelFlags  # 5
dll_export Pollen_getStateSize  # 6
dll_header_end

dll_got
got_import mathRnd, 0x10
got_import objHitsOff, 0x14
got_import objNewPlacement, 0x18
got_import objSetupObject, 0x1C
got_import D_8008C958, 0x20
got_import objMove, 0x24
got_import objSetAttack, 0x28
got_import objSetHitRadius, 0x2C
got_import objHitsOn, 0x30
got_import objGetPlayer, 0x34
got_import objGetSidekick, 0x38
got_import camEnableShakeOffset, 0x3C
got_import camSetShake, 0x40
got_import gDLL_amsfx, 0x44
got_import gDLL_partfx, 0x48
got_import objFreeObject, 0x4C
got_import objDrawModel, 0x50
got_import camDisableShakeOffset, 0x54
dll_gp_relocs
    .word Pollen_setup
    .word Pollen_burst
    .word Pollen_control
    .word Pollen_update
    .word Pollen_print
    .word Pollen_free
dll_data_relocs
dll_got_end

dll_text

glabel Pollen_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel Pollen_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel Pollen_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x28
/* 0028 */ sw     $s1, 0x1C($sp)
/* 002C */ or     $s1, $a0, $zero
/* 0030 */ sw     $ra, 0x24($sp)
/* 0034 */ sw     $gp, 0x20($sp)
/* 0038 */ sw     $s0, 0x18($sp)
/* 003C */ sw     $a1, 0x2C($sp)
/* 0040 */ sw     $a2, 0x30($sp)
/* 0044 */ lw     $t9, GOT_mathRnd($gp)
/* 0048 */ lw     $s0, 0xB8($s1)
/* 004C */ addiu  $a0, $zero, -0x8000
/* 0050 */ jalr   $t9
/* 0054 */ addiu  $a1, $zero, 0x7FFF
/* 0058 */ lw     $gp, 0x20($sp)
/* 005C */ sh     $v0, 0x0($s0)
/* 0060 */ addiu  $a0, $zero, 0xFA0
/* 0064 */ lw     $t9, GOT_mathRnd($gp)
/* 0068 */ addiu  $a1, $zero, 0x1388
/* 006C */ jalr   $t9
/* 0070 */ nop
/* 0074 */ lw     $gp, 0x20($sp)
/* 0078 */ mtc1   $v0, $f4
/* 007C */ addiu  $a0, $zero, -0x8000
/* 0080 */ lw     $at, GOT_ro($gp)
/* 0084 */ cvt.s.w $f6, $f4
/* 0088 */ addiu  $a1, $zero, 0x7FFF
/* 008C */ lwc1   $f8, %lo(ro_0)($at)
/* 0090 */ mul.s  $f10, $f6, $f8
/* 0094 */ swc1   $f10, 0xC($s0)
/* 0098 */ lw     $t9, GOT_mathRnd($gp)
/* 009C */ jalr   $t9
/* 00A0 */ nop
/* 00A4 */ lw     $gp, 0x20($sp)
/* 00A8 */ mtc1   $zero, $f16
/* 00AC */ sh     $v0, 0x4($s0)
/* 00B0 */ addiu  $a0, $zero, 0xE6
/* 00B4 */ swc1   $f16, 0x8($s0)
/* 00B8 */ lw     $t9, GOT_mathRnd($gp)
/* 00BC */ addiu  $a1, $zero, 0x1F4
/* 00C0 */ jalr   $t9
/* 00C4 */ nop
/* 00C8 */ lw     $gp, 0x20($sp)
/* 00CC */ addiu  $t6, $zero, 0xA
/* 00D0 */ sh     $v0, 0x6($s0)
/* 00D4 */ sh     $zero, 0x10($s0)
/* 00D8 */ sh     $t6, 0x12($s0)
/* 00DC */ addiu  $t7, $zero, 0xFF
/* 00E0 */ sb     $t7, 0x36($s1)
/* 00E4 */ lw     $t9, GOT_objHitsOff($gp)
/* 00E8 */ or     $a0, $s1, $zero
/* 00EC */ jalr   $t9
/* 00F0 */ nop
/* 00F4 */ lw     $v0, 0x64($s1)
/* 00F8 */ lw     $gp, 0x20($sp)
/* 00FC */ beql   $v0, $zero, .L12C
/* 0100 */ lw     $ra, 0x24($sp)
/* 0104 */ lw     $t8, 0x30($v0)
/* 0108 */ lui    $at, 0x4020
/* 010C */ mtc1   $at, $f4
/* 0110 */ ori    $t9, $t8, 0x810
/* 0114 */ sw     $t9, 0x30($v0)
/* 0118 */ lw     $v0, 0x64($s1)
/* 011C */ lwc1   $f18, 0x0($v0)
/* 0120 */ mul.s  $f6, $f18, $f4
/* 0124 */ swc1   $f6, 0x2C($v0)
/* 0128 */ lw     $ra, 0x24($sp)
.L12C:
/* 012C */ lw     $s0, 0x18($sp)
/* 0130 */ lw     $s1, 0x1C($sp)
/* 0134 */ jr     $ra
/* 0138 */ addiu  $sp, $sp, 0x28

# creates six PollenFragments (0x482) with random speeds
glabel Pollen_burst
/* 013C */ lui    $gp, 0x0
/* 0140 */ ori    $gp, $gp, 0x0
/* 0144 */ nop
/* 0148 */ addiu  $sp, $sp, -0x40
/* 014C */ sw     $s1, 0x28($sp)
/* 0150 */ or     $s1, $a0, $zero
/* 0154 */ sw     $ra, 0x3C($sp)
/* 0158 */ sw     $gp, 0x38($sp)
/* 015C */ sw     $s4, 0x34($sp)
/* 0160 */ sw     $s3, 0x30($sp)
/* 0164 */ sw     $s2, 0x2C($sp)
/* 0168 */ sw     $s0, 0x24($sp)
/* 016C */ sdc1   $f20, 0x18($sp)
/* 0170 */ lw     $at, GOT_ro($gp)
/* 0174 */ addiu  $s2, $zero, 0x5
/* 0178 */ addiu  $s4, $zero, 0xFF
/* 017C */ addiu  $s3, $zero, 0x1
/* 0180 */ lwc1   $f20, %lo(ro_4)($at)
.L184:
/* 0184 */ lw     $t9, GOT_objNewPlacement($gp)
/* 0188 */ addiu  $a0, $zero, 0x24
/* 018C */ addiu  $a1, $zero, 0x482
/* 0190 */ jalr   $t9
/* 0194 */ nop
/* 0198 */ lwc1   $f4, 0xC($s1)
/* 019C */ lw     $gp, 0x38($sp)
/* 01A0 */ or     $a0, $v0, $zero
/* 01A4 */ swc1   $f4, 0x8($v0)
/* 01A8 */ lwc1   $f6, 0x10($s1)
/* 01AC */ addiu  $a1, $zero, 0x5
/* 01B0 */ addiu  $a2, $zero, -0x1
/* 01B4 */ swc1   $f6, 0xC($v0)
/* 01B8 */ lwc1   $f8, 0x14($s1)
/* 01BC */ sb     $s3, 0x4($v0)
/* 01C0 */ sb     $s3, 0x5($v0)
/* 01C4 */ sb     $s4, 0x6($v0)
/* 01C8 */ sb     $s4, 0x7($v0)
/* 01CC */ swc1   $f8, 0x10($v0)
/* 01D0 */ lw     $t9, GOT_objSetupObject($gp)
/* 01D4 */ sw     $zero, 0x10($sp)
/* 01D8 */ addiu  $a3, $zero, -0x1
/* 01DC */ jalr   $t9
/* 01E0 */ nop
/* 01E4 */ lw     $gp, 0x38($sp)
/* 01E8 */ beqz   $v0, .L274
/* 01EC */ or     $s0, $v0, $zero
/* 01F0 */ sh     $zero, 0x2($v0)
/* 01F4 */ sh     $zero, 0x0($v0)
/* 01F8 */ lw     $t9, GOT_mathRnd($gp)
/* 01FC */ addiu  $a0, $zero, -0x32
/* 0200 */ addiu  $a1, $zero, 0x32
/* 0204 */ jalr   $t9
/* 0208 */ nop
/* 020C */ mtc1   $v0, $f10
/* 0210 */ lw     $gp, 0x38($sp)
/* 0214 */ or     $a0, $zero, $zero
/* 0218 */ cvt.s.w $f16, $f10
/* 021C */ addiu  $a1, $zero, 0x1E
/* 0220 */ mul.s  $f18, $f16, $f20
/* 0224 */ swc1   $f18, 0x24($s0)
/* 0228 */ lw     $t9, GOT_mathRnd($gp)
/* 022C */ jalr   $t9
/* 0230 */ nop
/* 0234 */ mtc1   $v0, $f4
/* 0238 */ lw     $gp, 0x38($sp)
/* 023C */ addiu  $a0, $zero, -0x32
/* 0240 */ cvt.s.w $f6, $f4
/* 0244 */ addiu  $a1, $zero, 0x32
/* 0248 */ mul.s  $f8, $f6, $f20
/* 024C */ swc1   $f8, 0x28($s0)
/* 0250 */ lw     $t9, GOT_mathRnd($gp)
/* 0254 */ jalr   $t9
/* 0258 */ nop
/* 025C */ mtc1   $v0, $f10
/* 0260 */ lw     $gp, 0x38($sp)
/* 0264 */ sw     $s1, 0xC4($s0)
/* 0268 */ cvt.s.w $f16, $f10
/* 026C */ mul.s  $f18, $f16, $f20
/* 0270 */ swc1   $f18, 0x2C($s0)
.L274:
/* 0274 */ or     $v0, $s2, $zero
/* 0278 */ bnez   $s2, .L184
/* 027C */ addiu  $s2, $s2, -0x1
/* 0280 */ lw     $ra, 0x3C($sp)
/* 0284 */ ldc1   $f20, 0x18($sp)
/* 0288 */ lw     $s0, 0x24($sp)
/* 028C */ lw     $s1, 0x28($sp)
/* 0290 */ lw     $s2, 0x2C($sp)
/* 0294 */ lw     $s3, 0x30($sp)
/* 0298 */ lw     $s4, 0x34($sp)
/* 029C */ jr     $ra
/* 02A0 */ addiu  $sp, $sp, 0x40

# export 1
glabel Pollen_control
/* 02A4 */ lui    $gp, 0x0
/* 02A8 */ ori    $gp, $gp, 0x0
/* 02AC */ nop
/* 02B0 */ addiu  $sp, $sp, -0x48
/* 02B4 */ sw     $s3, 0x34($sp)
/* 02B8 */ or     $s3, $a0, $zero
/* 02BC */ sw     $ra, 0x3C($sp)
/* 02C0 */ sw     $gp, 0x38($sp)
/* 02C4 */ sw     $s2, 0x30($sp)
/* 02C8 */ sw     $s1, 0x2C($sp)
/* 02CC */ sw     $s0, 0x28($sp)
/* 02D0 */ lw     $v1, 0xB8($s3)
/* 02D4 */ lw     $t0, 0xC4($s3)
/* 02D8 */ lh     $a1, 0x12($v1)
/* 02DC */ lw     $v0, 0xB8($t0)
/* 02E0 */ beqz   $a1, .L2F0
/* 02E4 */ lw     $s1, 0x3F4($v0)
/* 02E8 */ addiu  $t6, $a1, -0x1
/* 02EC */ sh     $t6, 0x12($v1)
.L2F0:
/* 02F0 */ lw     $v0, GOT_D_8008C958($gp)
/* 02F4 */ lw     $at, GOT_ro($gp)
/* 02F8 */ lwc1   $f10, 0x28($s3)
/* 02FC */ lwc1   $f6, 0x0($v0)
/* 0300 */ lwc1   $f4, %lo(ro_8)($at)
/* 0304 */ lwc1   $f18, 0x24($s3)
/* 0308 */ or     $a0, $s3, $zero
/* 030C */ mul.s  $f8, $f4, $f6
/* 0310 */ sub.s  $f16, $f10, $f8
/* 0314 */ lwc1   $f8, 0x2C($s3)
/* 0318 */ swc1   $f16, 0x28($s3)
/* 031C */ lwc1   $f0, 0x0($v0)
/* 0320 */ lwc1   $f6, 0x28($s3)
/* 0324 */ lw     $t9, GOT_objMove($gp)
/* 0328 */ mul.s  $f4, $f18, $f0
/* 032C */ sw     $t0, 0x44($sp)
/* 0330 */ mul.s  $f10, $f6, $f0
/* 0334 */ nop
/* 0338 */ mul.s  $f16, $f8, $f0
/* 033C */ mfc1   $a1, $f4
/* 0340 */ mfc1   $a2, $f10
/* 0344 */ mfc1   $a3, $f16
/* 0348 */ jalr   $t9
/* 034C */ nop
/* 0350 */ lw     $gp, 0x38($sp)
/* 0354 */ or     $a0, $s3, $zero
/* 0358 */ addiu  $a1, $zero, 0x15
/* 035C */ lw     $t9, GOT_objSetAttack($gp)
/* 0360 */ addiu  $a2, $zero, 0x1
/* 0364 */ or     $a3, $zero, $zero
/* 0368 */ jalr   $t9
/* 036C */ nop
/* 0370 */ lw     $gp, 0x38($sp)
/* 0374 */ or     $a0, $s3, $zero
/* 0378 */ addiu  $a1, $zero, 0x7
/* 037C */ lw     $t9, GOT_objSetHitRadius($gp)
/* 0380 */ jalr   $t9
/* 0384 */ nop
/* 0388 */ lw     $gp, 0x38($sp)
/* 038C */ or     $a0, $s3, $zero
/* 0390 */ lw     $t9, GOT_objHitsOn($gp)
/* 0394 */ jalr   $t9
/* 0398 */ nop
/* 039C */ lw     $t7, 0x54($s3)
/* 03A0 */ lw     $gp, 0x38($sp)
/* 03A4 */ lw     $t8, 0x48($t7)
/* 03A8 */ beql   $t8, $zero, .L46C
/* 03AC */ addiu  $s0, $zero, 0x2
/* 03B0 */ lw     $t9, GOT_objGetPlayer($gp)
/* 03B4 */ jalr   $t9
/* 03B8 */ nop
/* 03BC */ lw     $t9, 0x54($s3)
/* 03C0 */ lw     $gp, 0x38($sp)
/* 03C4 */ lw     $t1, 0x48($t9)
/* 03C8 */ beq    $v0, $t1, .L3F0
/* 03CC */ nop
/* 03D0 */ lw     $t9, GOT_objGetSidekick($gp)
/* 03D4 */ jalr   $t9
/* 03D8 */ nop
/* 03DC */ lw     $t2, 0x54($s3)
/* 03E0 */ lw     $gp, 0x38($sp)
/* 03E4 */ lw     $t3, 0x48($t2)
/* 03E8 */ bnel   $v0, $t3, .L46C
/* 03EC */ addiu  $s0, $zero, 0x2
.L3F0:
/* 03F0 */ lw     $t9, GOT_camEnableShakeOffset($gp)
/* 03F4 */ jalr   $t9
/* 03F8 */ nop
/* 03FC */ lw     $gp, 0x38($sp)
/* 0400 */ lui    $at, 0x3F80
/* 0404 */ mtc1   $at, $f12
/* 0408 */ lw     $t9, GOT_camSetShake($gp)
/* 040C */ jalr   $t9
/* 0410 */ nop
/* 0414 */ lw     $gp, 0x38($sp)
/* 0418 */ sw     $zero, 0x10($sp)
/* 041C */ sw     $zero, 0x14($sp)
/* 0420 */ lw     $t4, GOT_gDLL_amsfx($gp)
/* 0424 */ sw     $zero, 0x18($sp)
/* 0428 */ or     $a0, $s3, $zero
/* 042C */ lw     $t4, 0x0($t4)
/* 0430 */ addiu  $a1, $zero, 0xAFF
/* 0434 */ addiu  $a2, $zero, 0x7F
/* 0438 */ lw     $t5, 0x0($t4)
/* 043C */ or     $a3, $zero, $zero
/* 0440 */ lw     $t9, 0xC($t5)  # gDLL_amsfx[2]
/* 0444 */ jalr   $t9
/* 0448 */ nop
/* 044C */ lw     $gp, 0x38($sp)
/* 0450 */ sb     $zero, 0x36($s3)
/* 0454 */ or     $a0, $s3, $zero
/* 0458 */ lw     $t9, GOT_objHitsOff($gp)
/* 045C */ jalr   $t9
/* 0460 */ nop
/* 0464 */ lw     $gp, 0x38($sp)
/* 0468 */ addiu  $s0, $zero, 0x2
.L46C:
/* 046C */ lw     $s2, GOT_gDLL_partfx($gp)
.L470:
/* 0470 */ lw     $t7, 0x0($s2)
/* 0474 */ addiu  $t6, $zero, -0x1
/* 0478 */ sw     $t6, 0x10($sp)
/* 047C */ sw     $zero, 0x14($sp)
/* 0480 */ lw     $t8, 0x0($t7)
/* 0484 */ or     $a0, $s3, $zero
/* 0488 */ addiu  $a1, $zero, 0x4BA
/* 048C */ lw     $t9, 0x8($t8)  # gDLL_partfx[1]
/* 0490 */ or     $a2, $zero, $zero
/* 0494 */ addiu  $a3, $zero, 0x1
/* 0498 */ jalr   $t9
/* 049C */ nop
/* 04A0 */ or     $v1, $s0, $zero
/* 04A4 */ lw     $gp, 0x38($sp)
/* 04A8 */ bnez   $s0, .L470
/* 04AC */ addiu  $s0, $s0, -0x1
/* 04B0 */ lbu    $t1, 0x36($s3)
/* 04B4 */ lw     $t2, 0x44($sp)
/* 04B8 */ bnel   $t1, $zero, .L5A8
/* 04BC */ lw     $ra, 0x3C($sp)
/* 04C0 */ lh     $t3, 0x46($t2)
/* 04C4 */ addiu  $at, $zero, 0x457
/* 04C8 */ bne    $t3, $at, .L540
/* 04CC */ nop
/* 04D0 */ lhu    $s0, 0x6($s1)
/* 04D4 */ srl    $t4, $s0, 13
/* 04D8 */ or     $s0, $t4, $zero
/* 04DC */ or     $v1, $t4, $zero
/* 04E0 */ beqz   $s0, .L540
/* 04E4 */ addiu  $s0, $s0, -0x1
/* 04E8 */ sll    $t5, $s0, 2
/* 04EC */ addu   $a0, $s1, $t5
.L4F0:
/* 04F0 */ lw     $t6, 0x8($a0)
/* 04F4 */ or     $v1, $s0, $zero
/* 04F8 */ bnel   $s3, $t6, .L538
/* 04FC */ addiu  $a0, $a0, -0x4
/* 0500 */ lhu    $v0, 0x6($s1)
/* 0504 */ lbu    $t2, 0x6($s1)
/* 0508 */ srl    $t7, $v0, 13
/* 050C */ addiu  $v0, $t7, -0x1
/* 0510 */ andi   $t8, $v0, 0x7
/* 0514 */ sll    $t1, $t8, 5
/* 0518 */ andi   $t3, $t2, 0xFF1F
/* 051C */ or     $t4, $t1, $t3
/* 0520 */ sll    $t5, $t8, 2
/* 0524 */ addu   $t6, $s1, $t5
/* 0528 */ sb     $t4, 0x6($s1)
/* 052C */ lw     $t7, 0x8($t6)
/* 0530 */ sw     $t7, 0x8($a0)
/* 0534 */ addiu  $a0, $a0, -0x4
.L538:
/* 0538 */ bnez   $s0, .L4F0
/* 053C */ addiu  $s0, $s0, -0x1
.L540:
/* 0540 */ lw     $t9, GOT_text($gp)
/* 0544 */ or     $a0, $s3, $zero
/* 0548 */ addiu  $t9, $t9, %lo(Pollen_burst)
/* 054C */ jalr   $t9
/* 0550 */ nop
/* 0554 */ lw     $gp, 0x38($sp)
/* 0558 */ sw     $zero, 0x10($sp)
/* 055C */ sw     $zero, 0x14($sp)
/* 0560 */ lw     $t8, GOT_gDLL_amsfx($gp)
/* 0564 */ sw     $zero, 0x18($sp)
/* 0568 */ or     $a0, $s3, $zero
/* 056C */ lw     $t8, 0x0($t8)
/* 0570 */ addiu  $a1, $zero, 0x722
/* 0574 */ addiu  $a2, $zero, 0x40
/* 0578 */ lw     $t9, 0x0($t8)
/* 057C */ or     $a3, $zero, $zero
/* 0580 */ lw     $t9, 0xC($t9)  # gDLL_amsfx[2]
/* 0584 */ jalr   $t9
/* 0588 */ nop
/* 058C */ lw     $gp, 0x38($sp)
/* 0590 */ or     $a0, $s3, $zero
/* 0594 */ lw     $t9, GOT_objFreeObject($gp)
/* 0598 */ jalr   $t9
/* 059C */ nop
/* 05A0 */ lw     $gp, 0x38($sp)
/* 05A4 */ lw     $ra, 0x3C($sp)
.L5A8:
/* 05A8 */ lw     $s0, 0x28($sp)
/* 05AC */ lw     $s1, 0x2C($sp)
/* 05B0 */ lw     $s2, 0x30($sp)
/* 05B4 */ lw     $s3, 0x34($sp)
/* 05B8 */ jr     $ra
/* 05BC */ addiu  $sp, $sp, 0x48

# export 2
glabel Pollen_update
/* 05C0 */ lui    $gp, 0x0
/* 05C4 */ ori    $gp, $gp, 0x0
/* 05C8 */ nop
/* 05CC */ addiu  $sp, $sp, -0x20
/* 05D0 */ sw     $ra, 0x1C($sp)
/* 05D4 */ sw     $gp, 0x18($sp)
/* 05D8 */ lw     $v0, 0x54($a0)
/* 05DC */ lb     $t6, 0x9D($v0)
/* 05E0 */ beql   $t6, $zero, .L628
/* 05E4 */ lw     $ra, 0x1C($sp)
/* 05E8 */ lwc1   $f4, 0x34($v0)
/* 05EC */ mtc1   $zero, $f0
/* 05F0 */ swc1   $f4, 0xC($a0)
/* 05F4 */ lwc1   $f6, 0x38($v0)
/* 05F8 */ swc1   $f6, 0x10($a0)
/* 05FC */ lwc1   $f8, 0x3C($v0)
/* 0600 */ sb     $zero, 0x36($a0)
/* 0604 */ swc1   $f0, 0x24($a0)
/* 0608 */ swc1   $f0, 0x28($a0)
/* 060C */ swc1   $f0, 0x2C($a0)
/* 0610 */ swc1   $f8, 0x14($a0)
/* 0614 */ lw     $t9, GOT_objHitsOff($gp)
/* 0618 */ jalr   $t9
/* 061C */ nop
/* 0620 */ lw     $gp, 0x18($sp)
/* 0624 */ lw     $ra, 0x1C($sp)
.L628:
/* 0628 */ addiu  $sp, $sp, 0x20
/* 062C */ jr     $ra
/* 0630 */ nop

# export 3
glabel Pollen_print
/* 0634 */ lui    $gp, 0x0
/* 0638 */ ori    $gp, $gp, 0x0
/* 063C */ nop
/* 0640 */ addiu  $sp, $sp, -0x28
/* 0644 */ sw     $ra, 0x24($sp)
/* 0648 */ sw     $gp, 0x20($sp)
/* 064C */ lb     $t6, 0x3F($sp)
/* 0650 */ lw     $t7, 0x38($sp)
/* 0654 */ lui    $at, 0x3F80
/* 0658 */ beql   $t6, $zero, .L67C
/* 065C */ lw     $ra, 0x24($sp)
/* 0660 */ lw     $t9, GOT_objDrawModel($gp)
/* 0664 */ mtc1   $at, $f18
/* 0668 */ sw     $t7, 0x10($sp)
/* 066C */ jalr   $t9
/* 0670 */ swc1   $f18, 0x14($sp)
/* 0674 */ lw     $gp, 0x20($sp)
/* 0678 */ lw     $ra, 0x24($sp)
.L67C:
/* 067C */ addiu  $sp, $sp, 0x28
/* 0680 */ jr     $ra
/* 0684 */ nop

# export 4
glabel Pollen_free
/* 0688 */ lui    $gp, 0x0
/* 068C */ ori    $gp, $gp, 0x0
/* 0690 */ nop
/* 0694 */ addiu  $sp, $sp, -0x20
/* 0698 */ sw     $ra, 0x1C($sp)
/* 069C */ sw     $gp, 0x18($sp)
/* 06A0 */ sw     $a0, 0x20($sp)
/* 06A4 */ sw     $a1, 0x24($sp)
/* 06A8 */ lw     $t9, GOT_camDisableShakeOffset($gp)
/* 06AC */ jalr   $t9
/* 06B0 */ nop
/* 06B4 */ lw     $gp, 0x18($sp)
/* 06B8 */ lw     $ra, 0x1C($sp)
/* 06BC */ addiu  $sp, $sp, 0x20
/* 06C0 */ jr     $ra
/* 06C4 */ nop

# export 5
glabel Pollen_getModelFlags
/* 06C8 */ sw     $a0, 0x0($sp)
/* 06CC */ or     $v0, $zero, $zero
/* 06D0 */ jr     $ra
/* 06D4 */ nop

# export 6
glabel Pollen_getStateSize
/* 06D8 */ sw     $a0, 0x0($sp)
/* 06DC */ sw     $a1, 0x4($sp)
/* 06E0 */ addiu  $v0, $zero, 0x14
/* 06E4 */ jr     $ra
/* 06E8 */ nop
/* 06EC */ nop

dll_rodata
ro_0:
    .word 0x3C23D70A  # 0.01f
ro_4:
    .word 0x3C23D70A  # 0.01f
ro_8:
    .word 0x3D3851EC  # 0.045f
    .word 0x00000000
