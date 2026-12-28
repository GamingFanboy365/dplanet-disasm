# DLL 256 (id 0x802F): FlameThrowerSpe (objects: FlameThrowerSpe, FlameBall)
# text 0xBC0, rodata 0x10, data 0x0, bss 0x0
.include "dll.inc"

dll_header 10, 1, 0
dll_ctor   FlameThrowerSpe_ctor
dll_dtor   FlameThrowerSpe_dtor
dll_export FlameThrowerSpe_setup  # 0
dll_export FlameThrowerSpe_control  # 1
dll_export FlameThrowerSpe_update  # 2
dll_export FlameThrowerSpe_print  # 3
dll_export FlameThrowerSpe_free  # 4
dll_export FlameThrowerSpe_getModelFlags  # 5
dll_export FlameThrowerSpe_getStateSize  # 6
dll_export FlameThrowerSpe_setPose  # 7
dll_export FlameThrowerSpe_setOn  # 8
dll_export FlameThrowerSpe_emptyExport9  # 9
dll_header_end

dll_got
got_import objNewPlacement, 0x10
got_import objSetupObject, 0x14
got_import mathRnd, 0x18
got_import objGetSidekick, 0x1C
got_import mtxfFromTransform, 0x20
got_import gDLL_amsfx, 0x24
got_import D_8008C950, 0x28
got_import mtxfTransformPoint, 0x2C
got_import arctan2f, 0x30
got_import sqrtf, 0x34
got_import D_8008C958, 0x38
got_import mathSinF, 0x3C
got_import objDrawModel, 0x40
got_import gDLL_expgfx, 0x44
got_import objFreeObject, 0x48
dll_gp_relocs
    .word FlameThrowerSpe_setup
    .word FlameThrowerSpe_control
    .word FlameThrowerSpe_print
    .word FlameThrowerSpe_free
dll_data_relocs
dll_got_end

dll_text

glabel FlameThrowerSpe_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel FlameThrowerSpe_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel FlameThrowerSpe_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x58
/* 0028 */ sw     $a2, 0x60($sp)
/* 002C */ or     $a2, $a0, $zero
/* 0030 */ sw     $ra, 0x54($sp)
/* 0034 */ sw     $fp, 0x50($sp)
/* 0038 */ sw     $gp, 0x4C($sp)
/* 003C */ sw     $s7, 0x48($sp)
/* 0040 */ sw     $s6, 0x44($sp)
/* 0044 */ sw     $s5, 0x40($sp)
/* 0048 */ sw     $s4, 0x3C($sp)
/* 004C */ sw     $s3, 0x38($sp)
/* 0050 */ sw     $s2, 0x34($sp)
/* 0054 */ sw     $s1, 0x30($sp)
/* 0058 */ sw     $s0, 0x2C($sp)
/* 005C */ sdc1   $f22, 0x20($sp)
/* 0060 */ sdc1   $f20, 0x18($sp)
/* 0064 */ sw     $a0, 0x58($sp)
/* 0068 */ sw     $a1, 0x5C($sp)
/* 006C */ lh     $t6, 0x46($a2)
/* 0070 */ addiu  $at, $zero, 0x1B7
/* 0074 */ or     $s3, $zero, $zero
/* 0078 */ bne    $t6, $at, .L94
/* 007C */ addiu  $fp, $zero, 0x2
/* 0080 */ lw     $v0, 0x54($a2)
/* 0084 */ lh     $t7, 0x58($v0)
/* 0088 */ andi   $t8, $t7, 0xFFFE
/* 008C */ b      .L1C4
/* 0090 */ sh     $t8, 0x58($v0)
.L94:
/* 0094 */ lw     $s5, 0xB8($a2)
/* 0098 */ addiu  $t9, $zero, 0x1
/* 009C */ lui    $at, 0x4248
/* 00A0 */ sb     $t9, 0x44($s5)
/* 00A4 */ mtc1   $at, $f22
/* 00A8 */ mtc1   $zero, $f20
/* 00AC */ sw     $a2, 0x58($sp)
/* 00B0 */ addiu  $s7, $zero, 0xA
/* 00B4 */ addiu  $s6, $zero, 0x4
/* 00B8 */ addiu  $s4, $zero, 0x28
/* 00BC */ or     $s0, $s5, $zero
/* 00C0 */ or     $s1, $s5, $zero
/* 00C4 */ or     $s2, $s5, $zero
.LC8:
/* 00C8 */ lw     $t9, GOT_objNewPlacement($gp)
/* 00CC */ addiu  $a0, $zero, 0x24
/* 00D0 */ addiu  $a1, $zero, 0x1B7
/* 00D4 */ jalr   $t9
/* 00D8 */ nop
/* 00DC */ lw     $gp, 0x4C($sp)
/* 00E0 */ or     $a0, $v0, $zero
/* 00E4 */ addiu  $a1, $zero, 0x5
/* 00E8 */ lw     $t9, GOT_objSetupObject($gp)
/* 00EC */ addiu  $a2, $zero, -0x1
/* 00F0 */ addiu  $a3, $zero, -0x1
/* 00F4 */ jalr   $t9
/* 00F8 */ sw     $zero, 0x10($sp)
/* 00FC */ lw     $gp, 0x4C($sp)
/* 0100 */ sw     $v0, 0x4($s0)
/* 0104 */ sh     $s4, 0x8($s1)
/* 0108 */ sh     $s4, 0xA($s1)
/* 010C */ sh     $zero, 0xC($s1)
/* 0110 */ sh     $zero, 0xE($s1)
/* 0114 */ lw     $t9, GOT_mathRnd($gp)
/* 0118 */ addiu  $a0, $zero, -0x1F4
/* 011C */ addiu  $a1, $zero, 0x1F4
/* 0120 */ jalr   $t9
/* 0124 */ nop
/* 0128 */ mtc1   $v0, $f4
/* 012C */ lw     $gp, 0x4C($sp)
/* 0130 */ addiu  $a0, $zero, -0xC8
/* 0134 */ cvt.s.w $f6, $f4
/* 0138 */ addiu  $a1, $zero, 0xC8
/* 013C */ div.s  $f8, $f6, $f22
/* 0140 */ swc1   $f8, 0x10($s0)
/* 0144 */ lw     $t9, GOT_mathRnd($gp)
/* 0148 */ jalr   $t9
/* 014C */ nop
/* 0150 */ mtc1   $v0, $f10
/* 0154 */ lw     $gp, 0x4C($sp)
/* 0158 */ swc1   $f20, 0x18($s0)
/* 015C */ cvt.s.w $f16, $f10
/* 0160 */ swc1   $f20, 0x1C($s0)
/* 0164 */ swc1   $f20, 0x20($s0)
/* 0168 */ addiu  $s3, $s3, 0x2
/* 016C */ addiu  $s0, $s0, 0x4
/* 0170 */ addiu  $s1, $s1, 0x2
/* 0174 */ div.s  $f18, $f16, $f22
/* 0178 */ addiu  $s2, $s2, 0x1
/* 017C */ swc1   $f18, 0x10($s0)
/* 0180 */ sb     $zero, 0x23($s2)
/* 0184 */ sb     $s6, 0x42($s5)
/* 0188 */ sb     $zero, 0x41($s5)
/* 018C */ bne    $s3, $fp, .LC8
/* 0190 */ sb     $s7, 0x25($s2)
/* 0194 */ lw     $t9, GOT_objGetSidekick($gp)
/* 0198 */ jalr   $t9
/* 019C */ nop
/* 01A0 */ beqz   $v0, .L1C4
/* 01A4 */ lw     $gp, 0x4C($sp)
/* 01A8 */ lh     $t0, 0x0($v0)
/* 01AC */ lw     $t1, 0x58($sp)
/* 01B0 */ sh     $t0, 0x0($t1)
/* 01B4 */ lh     $t2, 0x2($v0)
/* 01B8 */ sh     $t2, 0x2($t1)
/* 01BC */ lh     $t3, 0x4($v0)
/* 01C0 */ sh     $t3, 0x4($t1)
.L1C4:
/* 01C4 */ lw     $ra, 0x54($sp)
/* 01C8 */ ldc1   $f20, 0x18($sp)
/* 01CC */ ldc1   $f22, 0x20($sp)
/* 01D0 */ lw     $s0, 0x2C($sp)
/* 01D4 */ lw     $s1, 0x30($sp)
/* 01D8 */ lw     $s2, 0x34($sp)
/* 01DC */ lw     $s3, 0x38($sp)
/* 01E0 */ lw     $s4, 0x3C($sp)
/* 01E4 */ lw     $s5, 0x40($sp)
/* 01E8 */ lw     $s6, 0x44($sp)
/* 01EC */ lw     $s7, 0x48($sp)
/* 01F0 */ lw     $fp, 0x50($sp)
/* 01F4 */ jr     $ra
/* 01F8 */ addiu  $sp, $sp, 0x58

# export 1
glabel FlameThrowerSpe_control
/* 01FC */ lui    $gp, 0x0
/* 0200 */ ori    $gp, $gp, 0x0
/* 0204 */ nop
/* 0208 */ addiu  $sp, $sp, -0x170
/* 020C */ sw     $s0, 0x2C($sp)
/* 0210 */ or     $s0, $a0, $zero
/* 0214 */ sw     $ra, 0x54($sp)
/* 0218 */ sw     $fp, 0x50($sp)
/* 021C */ sw     $gp, 0x4C($sp)
/* 0220 */ sw     $s7, 0x48($sp)
/* 0224 */ sw     $s6, 0x44($sp)
/* 0228 */ sw     $s5, 0x40($sp)
/* 022C */ sw     $s4, 0x3C($sp)
/* 0230 */ sw     $s3, 0x38($sp)
/* 0234 */ sw     $s2, 0x34($sp)
/* 0238 */ sw     $s1, 0x30($sp)
/* 023C */ sdc1   $f20, 0x20($sp)
/* 0240 */ lh     $t6, 0x46($s0)
/* 0244 */ addiu  $at, $zero, 0x1B7
/* 0248 */ beql   $t6, $at, .L9C4
/* 024C */ lw     $ra, 0x54($sp)
/* 0250 */ lwc1   $f4, 0xC($s0)
/* 0254 */ lw     $s7, 0xB8($s0)
/* 0258 */ lw     $t9, GOT_mtxfFromTransform($gp)
/* 025C */ swc1   $f4, 0x8C($sp)
/* 0260 */ lwc1   $f6, 0x10($s0)
/* 0264 */ lui    $at, 0x3F80
/* 0268 */ mtc1   $at, $f10
/* 026C */ swc1   $f6, 0x90($sp)
/* 0270 */ lwc1   $f8, 0x14($s0)
/* 0274 */ addiu  $s1, $sp, 0x12C
/* 0278 */ or     $a0, $s1, $zero
/* 027C */ swc1   $f8, 0x94($sp)
/* 0280 */ lh     $t7, 0x0($s0)
/* 0284 */ addiu  $a1, $sp, 0x80
/* 0288 */ sh     $t7, 0x80($sp)
/* 028C */ lh     $t8, 0x2($s0)
/* 0290 */ sh     $zero, 0x84($sp)
/* 0294 */ swc1   $f10, 0x88($sp)
/* 0298 */ jalr   $t9
/* 029C */ sh     $t8, 0x82($sp)
/* 02A0 */ lw     $gp, 0x4C($sp)
/* 02A4 */ mtc1   $zero, $f20
/* 02A8 */ addiu  $fp, $sp, 0xEC
/* 02AC */ lw     $t9, GOT_mtxfFromTransform($gp)
/* 02B0 */ or     $a0, $fp, $zero
/* 02B4 */ addiu  $a1, $sp, 0x80
/* 02B8 */ swc1   $f20, 0x8C($sp)
/* 02BC */ swc1   $f20, 0x90($sp)
/* 02C0 */ jalr   $t9
/* 02C4 */ swc1   $f20, 0x94($sp)
/* 02C8 */ lbu    $v1, 0x44($s7)
/* 02CC */ lw     $gp, 0x4C($sp)
/* 02D0 */ bnel   $v1, $zero, .L310
/* 02D4 */ lw     $t1, 0x0($s7)
/* 02D8 */ lw     $a0, 0x0($s7)
/* 02DC */ beqz   $a0, .L354
/* 02E0 */ nop
/* 02E4 */ lw     $t9, GOT_gDLL_amsfx($gp)
/* 02E8 */ lw     $t9, 0x0($t9)
/* 02EC */ lw     $t0, 0x0($t9)
/* 02F0 */ lw     $t9, 0x1C($t0)  # gDLL_amsfx[6]
/* 02F4 */ jalr   $t9
/* 02F8 */ nop
/* 02FC */ lw     $gp, 0x4C($sp)
/* 0300 */ sw     $zero, 0x0($s7)
/* 0304 */ b      .L354
/* 0308 */ lbu    $v1, 0x44($s7)
/* 030C */ lw     $t1, 0x0($s7)
.L310:
/* 0310 */ bnez   $t1, .L354
/* 0314 */ nop
/* 0318 */ lw     $t2, GOT_gDLL_amsfx($gp)
/* 031C */ sw     $zero, 0x10($sp)
/* 0320 */ sw     $zero, 0x14($sp)
/* 0324 */ lw     $t2, 0x0($t2)
/* 0328 */ sw     $zero, 0x18($sp)
/* 032C */ or     $a0, $s0, $zero
/* 0330 */ lw     $t3, 0x0($t2)
/* 0334 */ addiu  $a1, $zero, 0x304
/* 0338 */ addiu  $a2, $zero, 0x7F
/* 033C */ lw     $t9, 0xC($t3)  # gDLL_amsfx[2]
/* 0340 */ or     $a3, $s7, $zero
/* 0344 */ jalr   $t9
/* 0348 */ nop
/* 034C */ lw     $gp, 0x4C($sp)
/* 0350 */ lbu    $v1, 0x44($s7)
.L354:
/* 0354 */ beql   $v1, $zero, .L6AC
/* 0358 */ lb     $v0, 0x43($s7)
/* 035C */ lw     $s5, GOT_D_8008C950($gp)
/* 0360 */ lb     $t4, 0x42($s7)
/* 0364 */ addiu  $s6, $zero, -0x1
/* 0368 */ lbu    $t5, 0x0($s5)
/* 036C */ or     $s4, $zero, $zero
/* 0370 */ or     $s3, $s7, $zero
/* 0374 */ subu   $t6, $t4, $t5
/* 0378 */ sb     $t6, 0x42($s7)
/* 037C */ lb     $t7, 0x42($s7)
/* 0380 */ addiu  $at, $zero, -0x1
/* 0384 */ bgtzl  $t7, .L6AC
/* 0388 */ lb     $v0, 0x43($s7)
.L38C:
/* 038C */ lbu    $t8, 0x24($s3)
/* 0390 */ bnel   $t8, $zero, .L3A4
/* 0394 */ addiu  $s4, $s4, 0x1
/* 0398 */ b      .L3AC
/* 039C */ or     $s6, $s4, $zero
/* 03A0 */ addiu  $s4, $s4, 0x1
.L3A4:
/* 03A4 */ blez   $s4, .L38C
/* 03A8 */ addiu  $s3, $s3, 0x1
.L3AC:
/* 03AC */ beq    $s6, $at, .L6A0
/* 03B0 */ sll    $t0, $s6, 2
/* 03B4 */ addu   $s2, $s7, $t0
/* 03B8 */ lw     $s0, 0x4($s2)
/* 03BC */ addu   $s3, $s7, $s6
/* 03C0 */ addiu  $t1, $zero, 0x1
/* 03C4 */ sb     $t1, 0x24($s3)
/* 03C8 */ lw     $t9, GOT_mathRnd($gp)
/* 03CC */ addiu  $a0, $zero, -0x1F4
/* 03D0 */ addiu  $a1, $zero, 0x1F4
/* 03D4 */ jalr   $t9
/* 03D8 */ nop
/* 03DC */ mtc1   $v0, $f16
/* 03E0 */ lui    $at, 0x42C8
/* 03E4 */ mtc1   $at, $f4
/* 03E8 */ cvt.s.w $f18, $f16
/* 03EC */ lw     $gp, 0x4C($sp)
/* 03F0 */ addiu  $a0, $zero, -0xC8
/* 03F4 */ addiu  $a1, $zero, 0xC8
/* 03F8 */ lw     $t9, GOT_mathRnd($gp)
/* 03FC */ div.s  $f6, $f18, $f4
/* 0400 */ jalr   $t9
/* 0404 */ swc1   $f6, 0xA8($sp)
/* 0408 */ mtc1   $v0, $f8
/* 040C */ lui    $at, 0x42C8
/* 0410 */ mtc1   $at, $f16
/* 0414 */ cvt.s.w $f10, $f8
/* 0418 */ lui    $at, 0x4000
/* 041C */ mtc1   $at, $f4
/* 0420 */ lw     $gp, 0x4C($sp)
/* 0424 */ addiu  $t9, $s0, 0x14
/* 0428 */ sw     $t9, 0x18($sp)
/* 042C */ div.s  $f18, $f10, $f16
/* 0430 */ lw     $t9, GOT_mtxfTransformPoint($gp)
/* 0434 */ mfc1   $a3, $f20
/* 0438 */ addiu  $t2, $s0, 0xC
/* 043C */ addiu  $t3, $s0, 0x10
/* 0440 */ sw     $t3, 0x14($sp)
/* 0444 */ sw     $t2, 0x10($sp)
/* 0448 */ or     $a0, $s1, $zero
/* 044C */ lw     $a1, 0xA8($sp)
/* 0450 */ add.s  $f6, $f4, $f18
/* 0454 */ mfc1   $a2, $f6
/* 0458 */ jalr   $t9
/* 045C */ nop
/* 0460 */ lw     $gp, 0x4C($sp)
/* 0464 */ mfc1   $a1, $f20
/* 0468 */ mfc1   $a2, $f20
/* 046C */ lw     $t9, GOT_mtxfTransformPoint($gp)
/* 0470 */ addiu  $t4, $s0, 0x24
/* 0474 */ addiu  $t5, $s0, 0x28
/* 0478 */ addiu  $t6, $s0, 0x2C
/* 047C */ sw     $t6, 0x18($sp)
/* 0480 */ sw     $t5, 0x14($sp)
/* 0484 */ sw     $t4, 0x10($sp)
/* 0488 */ or     $a0, $fp, $zero
/* 048C */ jalr   $t9
/* 0490 */ lui    $a3, 0xBF80
/* 0494 */ lw     $gp, 0x4C($sp)
/* 0498 */ addiu  $a0, $zero, -0x64
/* 049C */ addiu  $a1, $zero, 0x64
/* 04A0 */ lw     $t9, GOT_mathRnd($gp)
/* 04A4 */ jalr   $t9
/* 04A8 */ nop
/* 04AC */ mtc1   $v0, $f8
/* 04B0 */ lui    $at, 0x43C8
/* 04B4 */ mtc1   $at, $f16
/* 04B8 */ cvt.s.w $f10, $f8
/* 04BC */ lui    $at, 0x3F80
/* 04C0 */ mtc1   $at, $f18
/* 04C4 */ lwc1   $f6, 0x24($s0)
/* 04C8 */ lw     $gp, 0x4C($sp)
/* 04CC */ or     $a0, $zero, $zero
/* 04D0 */ div.s  $f4, $f10, $f16
/* 04D4 */ lwc1   $f10, 0x28($s0)
/* 04D8 */ addiu  $a1, $zero, 0x64
/* 04DC */ add.s  $f0, $f4, $f18
/* 04E0 */ lwc1   $f4, 0x2C($s0)
/* 04E4 */ mul.s  $f8, $f6, $f0
/* 04E8 */ nop
/* 04EC */ mul.s  $f16, $f10, $f0
/* 04F0 */ nop
/* 04F4 */ mul.s  $f18, $f4, $f0
/* 04F8 */ swc1   $f8, 0x24($s0)
/* 04FC */ swc1   $f16, 0x28($s0)
/* 0500 */ swc1   $f18, 0x2C($s0)
/* 0504 */ lw     $t9, GOT_mathRnd($gp)
/* 0508 */ jalr   $t9
/* 050C */ nop
/* 0510 */ lw     $gp, 0x4C($sp)
/* 0514 */ mtc1   $v0, $f6
/* 0518 */ lwc1   $f12, 0x24($s0)
/* 051C */ lw     $at, GOT_ro($gp)
/* 0520 */ cvt.s.w $f8, $f6
/* 0524 */ lwc1   $f14, 0x2C($s0)
/* 0528 */ lwc1   $f10, %lo(ro_0)($at)
/* 052C */ lw     $at, GOT_ro($gp)
/* 0530 */ div.s  $f16, $f8, $f10
/* 0534 */ lwc1   $f4, %lo(ro_4)($at)
/* 0538 */ sub.s  $f18, $f4, $f16
/* 053C */ swc1   $f18, 0x8($s0)
/* 0540 */ lw     $t9, GOT_arctan2f($gp)
/* 0544 */ jalr   $t9
/* 0548 */ nop
/* 054C */ lwc1   $f0, 0x24($s0)
/* 0550 */ lwc1   $f2, 0x2C($s0)
/* 0554 */ lw     $gp, 0x4C($sp)
/* 0558 */ mul.s  $f6, $f0, $f0
/* 055C */ sh     $v0, 0x0($s0)
/* 0560 */ lw     $t9, GOT_sqrtf($gp)
/* 0564 */ mul.s  $f8, $f2, $f2
/* 0568 */ jalr   $t9
/* 056C */ add.s  $f12, $f6, $f8
/* 0570 */ lw     $gp, 0x4C($sp)
/* 0574 */ lwc1   $f12, 0x28($s0)
/* 0578 */ mov.s  $f14, $f0
/* 057C */ lw     $t9, GOT_arctan2f($gp)
/* 0580 */ jalr   $t9
/* 0584 */ nop
/* 0588 */ lw     $gp, 0x4C($sp)
/* 058C */ lw     $v1, 0x54($s0)
/* 0590 */ negu   $t7, $v0
/* 0594 */ sh     $t7, 0x2($s0)
/* 0598 */ sh     $zero, 0x4($s0)
/* 059C */ sb     $zero, 0x36($s0)
/* 05A0 */ lh     $t8, 0x58($v1)
/* 05A4 */ sll    $t1, $s6, 1
/* 05A8 */ addu   $s1, $s7, $t1
/* 05AC */ andi   $t0, $t8, 0xFFFE
/* 05B0 */ sh     $t0, 0x58($v1)
/* 05B4 */ sh     $zero, 0xA($s1)
/* 05B8 */ sh     $zero, 0xC($s1)
/* 05BC */ lw     $t9, GOT_mathRnd($gp)
/* 05C0 */ or     $a0, $zero, $zero
/* 05C4 */ ori    $a1, $zero, 0xFFFF
/* 05C8 */ jalr   $t9
/* 05CC */ nop
/* 05D0 */ lw     $gp, 0x4C($sp)
/* 05D4 */ sh     $v0, 0xE($s1)
/* 05D8 */ addiu  $a0, $zero, -0x1F4
/* 05DC */ lw     $t9, GOT_mathRnd($gp)
/* 05E0 */ addiu  $a1, $zero, 0x1F4
/* 05E4 */ jalr   $t9
/* 05E8 */ nop
/* 05EC */ mtc1   $v0, $f10
/* 05F0 */ lui    $at, 0x4248
/* 05F4 */ mtc1   $at, $f16
/* 05F8 */ cvt.s.w $f4, $f10
/* 05FC */ lw     $gp, 0x4C($sp)
/* 0600 */ addiu  $a0, $zero, -0x64
/* 0604 */ addiu  $a1, $zero, 0x64
/* 0608 */ div.s  $f18, $f4, $f16
/* 060C */ swc1   $f18, 0x10($s2)
/* 0610 */ lw     $t9, GOT_mathRnd($gp)
/* 0614 */ jalr   $t9
/* 0618 */ nop
/* 061C */ mtc1   $v0, $f6
/* 0620 */ lui    $at, 0x4248
/* 0624 */ mtc1   $at, $f10
/* 0628 */ cvt.s.w $f8, $f6
/* 062C */ lw     $gp, 0x4C($sp)
/* 0630 */ addiu  $v1, $zero, 0xA
/* 0634 */ div.s  $f4, $f8, $f10
/* 0638 */ swc1   $f4, 0x14($s2)
/* 063C */ lwc1   $f16, 0xC($s0)
/* 0640 */ swc1   $f16, 0x18($s2)
/* 0644 */ lwc1   $f18, 0x10($s0)
/* 0648 */ swc1   $f18, 0x1C($s2)
/* 064C */ lwc1   $f6, 0x14($s0)
/* 0650 */ swc1   $f6, 0x20($s2)
/* 0654 */ lbu    $t2, 0x41($s7)
/* 0658 */ sb     $t2, 0x25($s3)
/* 065C */ lbu    $t3, 0x41($s7)
/* 0660 */ xori   $t9, $t3, 0x1
/* 0664 */ sb     $t9, 0x41($s7)
/* 0668 */ sb     $v1, 0x26($s3)
/* 066C */ lwc1   $f8, 0xC($s0)
/* 0670 */ lwc1   $f10, 0x10($s0)
/* 0674 */ lwc1   $f4, 0x14($s0)
/* 0678 */ swc1   $f8, 0x18($s0)
/* 067C */ swc1   $f10, 0x1C($s0)
/* 0680 */ swc1   $f4, 0x20($s0)
/* 0684 */ lbu    $t4, 0x44($s7)
/* 0688 */ beql   $t4, $zero, .L6A4
/* 068C */ addiu  $t6, $zero, 0x4
/* 0690 */ lb     $t5, 0x43($s7)
/* 0694 */ bgtzl  $t5, .L6A4
/* 0698 */ addiu  $t6, $zero, 0x4
/* 069C */ sb     $v1, 0x43($s7)
.L6A0:
/* 06A0 */ addiu  $t6, $zero, 0x4
.L6A4:
/* 06A4 */ sb     $t6, 0x42($s7)
/* 06A8 */ lb     $v0, 0x43($s7)
.L6AC:
/* 06AC */ lw     $s5, GOT_D_8008C950($gp)
/* 06B0 */ or     $s4, $zero, $zero
/* 06B4 */ blez   $v0, .L6C8
/* 06B8 */ or     $s3, $s7, $zero
/* 06BC */ lbu    $t7, 0x0($s5)
/* 06C0 */ subu   $t8, $v0, $t7
/* 06C4 */ sb     $t8, 0x43($s7)
.L6C8:
/* 06C8 */ addiu  $fp, $zero, 0x1
/* 06CC */ lw     $s6, GOT_D_8008C958($gp)
/* 06D0 */ addiu  $a2, $zero, 0x10
/* 06D4 */ addiu  $a0, $zero, -0x2
.L6D8:
/* 06D8 */ lbu    $t0, 0x24($s3)
/* 06DC */ sll    $t1, $s4, 2
/* 06E0 */ addu   $s1, $s7, $t1
/* 06E4 */ beql   $t0, $zero, .L99C
/* 06E8 */ addiu  $s4, $s4, 0x1
/* 06EC */ lb     $v0, 0x26($s3)
/* 06F0 */ sll    $t2, $s4, 1
/* 06F4 */ lw     $s0, 0x4($s1)
/* 06F8 */ bgez   $v0, .L718
/* 06FC */ addu   $s2, $s7, $t2
/* 0700 */ lw     $v1, 0x54($s0)
/* 0704 */ lh     $t3, 0x58($v1)
/* 0708 */ ori    $t9, $t3, 0x1
/* 070C */ sh     $t9, 0x58($v1)
/* 0710 */ b      .L774
/* 0714 */ sb     $zero, 0x26($s3)
.L718:
/* 0718 */ bnel   $v0, $zero, .L74C
/* 071C */ lbu    $t0, 0x0($s5)
/* 0720 */ lw     $t4, 0x54($s0)
/* 0724 */ addiu  $t7, $zero, 0x1A
/* 0728 */ sw     $a2, 0x44($t4)
/* 072C */ lw     $t5, 0x54($s0)
/* 0730 */ sw     $a2, 0x40($t5)
/* 0734 */ lw     $t6, 0x54($s0)
/* 0738 */ sb     $fp, 0x60($t6)
/* 073C */ lw     $t8, 0x54($s0)
/* 0740 */ b      .L774
/* 0744 */ sb     $t7, 0x5F($t8)
/* 0748 */ lbu    $t0, 0x0($s5)
.L74C:
/* 074C */ subu   $t1, $v0, $t0
/* 0750 */ sb     $t1, 0x26($s3)
/* 0754 */ lb     $v0, 0x26($s3)
/* 0758 */ bnez   $v0, .L764
/* 075C */ addiu  $t2, $v0, -0x1
/* 0760 */ sb     $t2, 0x26($s3)
.L764:
/* 0764 */ lw     $v1, 0x54($s0)
/* 0768 */ lh     $t3, 0x58($v1)
/* 076C */ and    $t9, $t3, $a0
/* 0770 */ sh     $t9, 0x58($v1)
.L774:
/* 0774 */ lh     $t4, 0xA($s2)
/* 0778 */ lh     $t5, 0x8($s2)
/* 077C */ slt    $at, $t4, $t5
/* 0780 */ bnel   $at, $zero, .L7CC
/* 0784 */ lbu    $t9, 0x0($s5)
/* 0788 */ lbu    $t7, 0x0($s5)
/* 078C */ lbu    $t6, 0x36($s0)
/* 0790 */ sll    $t8, $t7, 4
/* 0794 */ subu   $v0, $t6, $t8
/* 0798 */ bgezl  $v0, .L7A8
/* 079C */ andi   $t0, $v0, 0xFF
/* 07A0 */ or     $v0, $zero, $zero
/* 07A4 */ andi   $t0, $v0, 0xFF
.L7A8:
/* 07A8 */ bnez   $t0, .L7FC
/* 07AC */ sb     $v0, 0x36($s0)
/* 07B0 */ sb     $zero, 0x24($s3)
/* 07B4 */ lw     $v1, 0x54($s0)
/* 07B8 */ lh     $t1, 0x58($v1)
/* 07BC */ and    $t2, $t1, $a0
/* 07C0 */ b      .L998
/* 07C4 */ sh     $t2, 0x58($v1)
/* 07C8 */ lbu    $t9, 0x0($s5)
.L7CC:
/* 07CC */ lbu    $t3, 0x36($s0)
/* 07D0 */ sll    $t4, $t9, 4
/* 07D4 */ addu   $v0, $t3, $t4
/* 07D8 */ slti   $at, $v0, 0x100
/* 07DC */ bnel   $at, $zero, .L7EC
/* 07E0 */ sb     $v0, 0x36($s0)
/* 07E4 */ addiu  $v0, $zero, 0xFF
/* 07E8 */ sb     $v0, 0x36($s0)
.L7EC:
/* 07EC */ lh     $t5, 0xA($s2)
/* 07F0 */ lbu    $t7, 0x0($s5)
/* 07F4 */ addu   $t6, $t5, $t7
/* 07F8 */ sh     $t6, 0xA($s2)
.L7FC:
/* 07FC */ lbu    $t0, 0x0($s5)
/* 0800 */ lhu    $t8, 0xC($s2)
/* 0804 */ lhu    $t9, 0xE($s2)
/* 0808 */ sll    $t1, $t0, 9
/* 080C */ addu   $t2, $t8, $t1
/* 0810 */ sh     $t2, 0xC($s2)
/* 0814 */ lbu    $t3, 0x0($s5)
/* 0818 */ lui    $at, 0x3F80
/* 081C */ addiu  $a0, $sp, 0xAC
/* 0820 */ sll    $t4, $t3, 10
/* 0824 */ addu   $t5, $t9, $t4
/* 0828 */ sh     $t5, 0xE($s2)
/* 082C */ lwc1   $f16, 0xC($s0)
/* 0830 */ lwc1   $f18, 0x10($s0)
/* 0834 */ lwc1   $f6, 0x14($s0)
/* 0838 */ swc1   $f16, 0x80($s0)
/* 083C */ swc1   $f18, 0x84($s0)
/* 0840 */ swc1   $f6, 0x88($s0)
/* 0844 */ lwc1   $f10, 0x0($s6)
/* 0848 */ lwc1   $f8, 0x24($s0)
/* 084C */ lwc1   $f16, 0x18($s1)
/* 0850 */ addiu  $a1, $sp, 0x80
/* 0854 */ mul.s  $f4, $f8, $f10
/* 0858 */ add.s  $f18, $f16, $f4
/* 085C */ lwc1   $f16, 0x1C($s1)
/* 0860 */ swc1   $f18, 0x18($s1)
/* 0864 */ lwc1   $f8, 0x0($s6)
/* 0868 */ lwc1   $f6, 0x28($s0)
/* 086C */ mul.s  $f10, $f6, $f8
/* 0870 */ add.s  $f4, $f16, $f10
/* 0874 */ lwc1   $f16, 0x20($s1)
/* 0878 */ swc1   $f4, 0x1C($s1)
/* 087C */ lwc1   $f6, 0x0($s6)
/* 0880 */ lwc1   $f18, 0x2C($s0)
/* 0884 */ mtc1   $at, $f4
/* 0888 */ mul.s  $f8, $f18, $f6
/* 088C */ add.s  $f10, $f16, $f8
/* 0890 */ swc1   $f10, 0x20($s1)
/* 0894 */ swc1   $f20, 0x8C($sp)
/* 0898 */ swc1   $f20, 0x90($sp)
/* 089C */ swc1   $f20, 0x94($sp)
/* 08A0 */ lh     $t7, 0x0($s0)
/* 08A4 */ lw     $t9, GOT_mtxfFromTransform($gp)
/* 08A8 */ sh     $t7, 0x80($sp)
/* 08AC */ lh     $t6, 0x2($s0)
/* 08B0 */ sh     $zero, 0x84($sp)
/* 08B4 */ swc1   $f4, 0x88($sp)
/* 08B8 */ jalr   $t9
/* 08BC */ sh     $t6, 0x82($sp)
/* 08C0 */ lw     $gp, 0x4C($sp)
/* 08C4 */ lh     $a0, 0xC($s2)
/* 08C8 */ lw     $t9, GOT_mathSinF($gp)
/* 08CC */ jalr   $t9
/* 08D0 */ nop
/* 08D4 */ lwc1   $f18, 0x10($s1)
/* 08D8 */ lw     $gp, 0x4C($sp)
/* 08DC */ mul.s  $f6, $f18, $f0
/* 08E0 */ lw     $t9, GOT_mathSinF($gp)
/* 08E4 */ swc1   $f6, 0xA0($sp)
/* 08E8 */ jalr   $t9
/* 08EC */ lh     $a0, 0xE($s2)
/* 08F0 */ lwc1   $f16, 0x14($s1)
/* 08F4 */ lw     $gp, 0x4C($sp)
/* 08F8 */ mfc1   $a3, $f20
/* 08FC */ mul.s  $f8, $f16, $f0
/* 0900 */ lw     $t9, GOT_mtxfTransformPoint($gp)
/* 0904 */ addiu  $t0, $sp, 0xA0
/* 0908 */ addiu  $t8, $sp, 0x9C
/* 090C */ addiu  $t1, $sp, 0x98
/* 0910 */ sw     $t1, 0x18($sp)
/* 0914 */ sw     $t8, 0x14($sp)
/* 0918 */ swc1   $f8, 0x9C($sp)
/* 091C */ lw     $a2, 0x9C($sp)
/* 0920 */ sw     $t0, 0x10($sp)
/* 0924 */ addiu  $a0, $sp, 0xAC
/* 0928 */ jalr   $t9
/* 092C */ lw     $a1, 0xA0($sp)
/* 0930 */ lwc1   $f10, 0x18($s1)
/* 0934 */ lwc1   $f4, 0xA0($sp)
/* 0938 */ lw     $gp, 0x4C($sp)
/* 093C */ lh     $t2, 0x4($s0)
/* 0940 */ add.s  $f18, $f10, $f4
/* 0944 */ addiu  $a2, $zero, 0x10
/* 0948 */ addiu  $a0, $zero, -0x2
/* 094C */ swc1   $f18, 0xC($s0)
/* 0950 */ lwc1   $f16, 0x9C($sp)
/* 0954 */ lwc1   $f6, 0x1C($s1)
/* 0958 */ add.s  $f8, $f6, $f16
/* 095C */ lwc1   $f6, 0xC($s0)
/* 0960 */ swc1   $f8, 0x10($s0)
/* 0964 */ lwc1   $f4, 0x98($sp)
/* 0968 */ lwc1   $f10, 0x20($s1)
/* 096C */ lwc1   $f16, 0x10($s0)
/* 0970 */ add.s  $f18, $f10, $f4
/* 0974 */ swc1   $f18, 0x14($s0)
/* 0978 */ lbu    $t3, 0x0($s5)
/* 097C */ lwc1   $f8, 0x14($s0)
/* 0980 */ swc1   $f6, 0x18($s0)
/* 0984 */ sll    $t9, $t3, 10
/* 0988 */ addu   $t4, $t2, $t9
/* 098C */ sh     $t4, 0x4($s0)
/* 0990 */ swc1   $f16, 0x1C($s0)
/* 0994 */ swc1   $f8, 0x20($s0)
.L998:
/* 0998 */ addiu  $s4, $s4, 0x1
.L99C:
/* 099C */ bne    $s4, $fp, .L6D8
/* 09A0 */ addiu  $s3, $s3, 0x1
/* 09A4 */ lbu    $v0, 0x40($s7)
/* 09A8 */ beql   $v0, $zero, .L9C4
/* 09AC */ lw     $ra, 0x54($sp)
/* 09B0 */ beq    $v0, $fp, .L9C0
/* 09B4 */ addiu  $at, $zero, 0x2
/* 09B8 */ beql   $v0, $at, .L9C4
/* 09BC */ lw     $ra, 0x54($sp)
.L9C0:
/* 09C0 */ lw     $ra, 0x54($sp)
.L9C4:
/* 09C4 */ ldc1   $f20, 0x20($sp)
/* 09C8 */ lw     $s0, 0x2C($sp)
/* 09CC */ lw     $s1, 0x30($sp)
/* 09D0 */ lw     $s2, 0x34($sp)
/* 09D4 */ lw     $s3, 0x38($sp)
/* 09D8 */ lw     $s4, 0x3C($sp)
/* 09DC */ lw     $s5, 0x40($sp)
/* 09E0 */ lw     $s6, 0x44($sp)
/* 09E4 */ lw     $s7, 0x48($sp)
/* 09E8 */ lw     $fp, 0x50($sp)
/* 09EC */ jr     $ra
/* 09F0 */ addiu  $sp, $sp, 0x170

# export 2
glabel FlameThrowerSpe_update
/* 09F4 */ sw     $a0, 0x0($sp)
/* 09F8 */ jr     $ra
/* 09FC */ nop

# export 3
glabel FlameThrowerSpe_print
/* 0A00 */ lui    $gp, 0x0
/* 0A04 */ ori    $gp, $gp, 0x0
/* 0A08 */ nop
/* 0A0C */ addiu  $sp, $sp, -0x28
/* 0A10 */ sw     $ra, 0x24($sp)
/* 0A14 */ sw     $gp, 0x20($sp)
/* 0A18 */ lw     $t9, GOT_objDrawModel($gp)
/* 0A1C */ lw     $t6, 0x38($sp)
/* 0A20 */ lui    $at, 0x3F80
/* 0A24 */ mtc1   $at, $f18
/* 0A28 */ sw     $t6, 0x10($sp)
/* 0A2C */ jalr   $t9
/* 0A30 */ swc1   $f18, 0x14($sp)
/* 0A34 */ lw     $gp, 0x20($sp)
/* 0A38 */ lw     $ra, 0x24($sp)
/* 0A3C */ addiu  $sp, $sp, 0x28
/* 0A40 */ jr     $ra
/* 0A44 */ nop

# export 4
glabel FlameThrowerSpe_free
/* 0A48 */ lui    $gp, 0x0
/* 0A4C */ ori    $gp, $gp, 0x0
/* 0A50 */ nop
/* 0A54 */ addiu  $sp, $sp, -0x30
/* 0A58 */ sw     $ra, 0x24($sp)
/* 0A5C */ sw     $gp, 0x20($sp)
/* 0A60 */ sw     $s2, 0x1C($sp)
/* 0A64 */ sw     $s1, 0x18($sp)
/* 0A68 */ sw     $s0, 0x14($sp)
/* 0A6C */ lh     $t6, 0x46($a0)
/* 0A70 */ addiu  $at, $zero, 0x1B7
/* 0A74 */ bnel   $t6, $at, .LAA0
/* 0A78 */ lw     $t0, 0xB8($a0)
/* 0A7C */ lw     $t7, GOT_gDLL_expgfx($gp)
/* 0A80 */ lw     $t7, 0x0($t7)
/* 0A84 */ lw     $t8, 0x0($t7)
/* 0A88 */ lw     $t9, 0x18($t8)  # gDLL_expgfx[5]
/* 0A8C */ jalr   $t9
/* 0A90 */ nop
/* 0A94 */ b      .LB08
/* 0A98 */ lw     $gp, 0x20($sp)
/* 0A9C */ lw     $t0, 0xB8($a0)
.LAA0:
/* 0AA0 */ or     $s0, $zero, $zero
/* 0AA4 */ bnez   $a1, .LAD4
/* 0AA8 */ sw     $t0, 0x28($sp)
/* 0AAC */ or     $s1, $t0, $zero
/* 0AB0 */ addiu  $s2, $zero, 0x4
.LAB4:
/* 0AB4 */ lw     $t9, GOT_objFreeObject($gp)
/* 0AB8 */ lw     $a0, 0x4($s1)
/* 0ABC */ jalr   $t9
/* 0AC0 */ nop
/* 0AC4 */ addiu  $s0, $s0, 0x4
/* 0AC8 */ addiu  $s1, $s1, 0x4
/* 0ACC */ bne    $s0, $s2, .LAB4
/* 0AD0 */ lw     $gp, 0x20($sp)
.LAD4:
/* 0AD4 */ lw     $t1, 0x28($sp)
/* 0AD8 */ lw     $a0, 0x0($t1)
/* 0ADC */ beql   $a0, $zero, .LB0C
/* 0AE0 */ lw     $ra, 0x24($sp)
/* 0AE4 */ lw     $t2, GOT_gDLL_amsfx($gp)
/* 0AE8 */ lw     $t2, 0x0($t2)
/* 0AEC */ lw     $t3, 0x0($t2)
/* 0AF0 */ lw     $t9, 0x1C($t3)  # gDLL_amsfx[6]
/* 0AF4 */ jalr   $t9
/* 0AF8 */ nop
/* 0AFC */ lw     $t4, 0x28($sp)
/* 0B00 */ lw     $gp, 0x20($sp)
/* 0B04 */ sw     $zero, 0x0($t4)
.LB08:
/* 0B08 */ lw     $ra, 0x24($sp)
.LB0C:
/* 0B0C */ lw     $s0, 0x14($sp)
/* 0B10 */ lw     $s1, 0x18($sp)
/* 0B14 */ lw     $s2, 0x1C($sp)
/* 0B18 */ jr     $ra
/* 0B1C */ addiu  $sp, $sp, 0x30

# export 5
glabel FlameThrowerSpe_getModelFlags
/* 0B20 */ sw     $a0, 0x0($sp)
/* 0B24 */ or     $v0, $zero, $zero
/* 0B28 */ jr     $ra
/* 0B2C */ nop

# export 6
glabel FlameThrowerSpe_getStateSize
/* 0B30 */ sw     $a1, 0x4($sp)
/* 0B34 */ lh     $t6, 0x46($a0)
/* 0B38 */ addiu  $at, $zero, 0x1B7
/* 0B3C */ addiu  $v0, $zero, 0x48
/* 0B40 */ bne    $t6, $at, .LB50
/* 0B44 */ nop
/* 0B48 */ jr     $ra
/* 0B4C */ or     $v0, $zero, $zero
.LB50:
/* 0B50 */ jr     $ra
/* 0B54 */ nop

# sets position and two angles
# export 7
glabel FlameThrowerSpe_setPose
/* 0B58 */ mtc1   $a1, $f12
/* 0B5C */ mtc1   $a2, $f14
/* 0B60 */ sw     $a3, 0xC($sp)
/* 0B64 */ swc1   $f12, 0xC($a0)
/* 0B68 */ swc1   $f14, 0x10($a0)
/* 0B6C */ lwc1   $f4, 0xC($sp)
/* 0B70 */ swc1   $f4, 0x14($a0)
/* 0B74 */ lh     $t6, 0x12($sp)
/* 0B78 */ sh     $t6, 0x2($a0)
/* 0B7C */ lh     $t7, 0x16($sp)
/* 0B80 */ sh     $t7, 0x0($a0)
/* 0B84 */ jr     $ra
/* 0B88 */ nop

# switches the flame on or off
# export 8
glabel FlameThrowerSpe_setOn
/* 0B8C */ lw     $v0, 0xB8($a0)
/* 0B90 */ sb     $a1, 0x44($v0)
/* 0B94 */ jr     $ra
/* 0B98 */ nop

# same code as dll81_func_4DC
# export 9
glabel FlameThrowerSpe_emptyExport9
/* 0B9C */ sw     $a0, 0x0($sp)
/* 0BA0 */ sw     $a1, 0x4($sp)
/* 0BA4 */ sw     $a2, 0x8($sp)
/* 0BA8 */ sw     $a3, 0xC($sp)
/* 0BAC */ jr     $ra
/* 0BB0 */ nop
/* 0BB4 */ nop
/* 0BB8 */ nop
/* 0BBC */ nop

dll_rodata
ro_0:
    .word 0x461C4000  # 10000f
ro_4:
    .word 0x3CC49BA6  # 0.024f
    .word 0x00000000
    .word 0x00000000
