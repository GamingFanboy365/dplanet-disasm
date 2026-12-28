# DLL 407 (id 0x80C6): CFBrickTest (objects: CFBrickTest, CFBrickTest2)
# text 0xA30, rodata 0x70, data 0x0, bss 0x0
.include "dll.inc"

dll_header 7, 1, 0
dll_ctor   CFBrickTest_ctor
dll_dtor   CFBrickTest_dtor
dll_export CFBrickTest_setup  # 0
dll_export CFBrickTest_control  # 1
dll_export CFBrickTest_update  # 2
dll_export CFBrickTest_print  # 3
dll_export CFBrickTest_free  # 4
dll_export CFBrickTest_getModelFlags  # 5
dll_export CFBrickTest_getStateSize  # 6
dll_header_end

dll_got
got_import sqrtf, 0x10
got_import mtxfFromTransform, 0x14
got_import mtxfTransformPoint, 0x18
got_import objDrawModel, 0x1C
got_import camGetDirectionFrom, 0x20
got_import guNormalize, 0x24
dll_gp_relocs
    .word CFBrickTest_setup
    .word CFBrickTest_print
    .word CFBrickTest_calcParallax
    .word CFBrickTest_crossNormalized
dll_data_relocs
dll_got_end

dll_text

glabel CFBrickTest_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel CFBrickTest_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel CFBrickTest_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x58
/* 0028 */ sw     $ra, 0x1C($sp)
/* 002C */ sw     $gp, 0x18($sp)
/* 0030 */ sw     $s0, 0x14($sp)
/* 0034 */ sw     $a2, 0x60($sp)
/* 0038 */ or     $a3, $a1, $zero
/* 003C */ lh     $t6, 0x1A($a3)
/* 0040 */ lui    $at, 0x4348
/* 0044 */ mtc1   $at, $f8
/* 0048 */ mtc1   $t6, $f4
/* 004C */ lw     $s0, 0xB8($a0)
/* 0050 */ lw     $t9, GOT_text($gp)
/* 0054 */ cvt.s.w $f6, $f4
/* 0058 */ addiu  $a1, $sp, 0x48
/* 005C */ addiu  $t9, $t9, %lo(CFBrickTest_calcBounds)
/* 0060 */ addiu  $a2, $sp, 0x3C
/* 0064 */ div.s  $f10, $f6, $f8
/* 0068 */ swc1   $f10, 0x28($s0)
/* 006C */ sw     $a3, 0x5C($sp)
/* 0070 */ jalr   $t9
/* 0074 */ sw     $a0, 0x58($sp)
/* 0078 */ mtc1   $zero, $f2
/* 007C */ lw     $gp, 0x18($sp)
/* 0080 */ lw     $a3, 0x5C($sp)
/* 0084 */ swc1   $f2, 0x0($s0)
/* 0088 */ swc1   $f2, 0x4($s0)
/* 008C */ lwc1   $f4, 0x44($sp)
/* 0090 */ lwc1   $f18, 0x50($sp)
/* 0094 */ swc1   $f2, 0xC($s0)
/* 0098 */ sub.s  $f6, $f18, $f4
/* 009C */ swc1   $f6, 0x8($s0)
/* 00A0 */ lwc1   $f10, 0x40($sp)
/* 00A4 */ lwc1   $f8, 0x4C($sp)
/* 00A8 */ swc1   $f2, 0x14($s0)
/* 00AC */ lwc1   $f0, 0x8($s0)
/* 00B0 */ sub.s  $f18, $f8, $f10
/* 00B4 */ mul.s  $f12, $f0, $f0
/* 00B8 */ swc1   $f18, 0x10($s0)
/* 00BC */ lb     $t7, 0x19($a3)
/* 00C0 */ sll    $t8, $t7, 6
/* 00C4 */ mtc1   $t8, $f4
/* 00C8 */ nop
/* 00CC */ cvt.s.w $f6, $f4
/* 00D0 */ swc1   $f6, 0x20($s0)
/* 00D4 */ lh     $t9, 0x1C($a3)
/* 00D8 */ sll    $t0, $t9, 6
/* 00DC */ mtc1   $t0, $f8
/* 00E0 */ nop
/* 00E4 */ cvt.s.w $f10, $f8
/* 00E8 */ swc1   $f10, 0x24($s0)
/* 00EC */ lw     $t9, GOT_sqrtf($gp)
/* 00F0 */ jalr   $t9
/* 00F4 */ nop
/* 00F8 */ lwc1   $f14, 0xC($s0)
/* 00FC */ lwc1   $f16, 0x10($s0)
/* 0100 */ lwc1   $f2, 0x14($s0)
/* 0104 */ mul.s  $f18, $f14, $f14
/* 0108 */ lw     $gp, 0x18($sp)
/* 010C */ swc1   $f0, 0x18($s0)
/* 0110 */ mul.s  $f4, $f16, $f16
/* 0114 */ lw     $t9, GOT_sqrtf($gp)
/* 0118 */ mul.s  $f8, $f2, $f2
/* 011C */ add.s  $f6, $f18, $f4
/* 0120 */ jalr   $t9
/* 0124 */ add.s  $f12, $f8, $f6
/* 0128 */ lui    $at, 0x3F80
/* 012C */ mtc1   $at, $f14
/* 0130 */ lwc1   $f10, 0x18($s0)
/* 0134 */ lwc1   $f18, 0x0($s0)
/* 0138 */ div.s  $f12, $f14, $f0
/* 013C */ lwc1   $f8, 0x4($s0)
/* 0140 */ lw     $gp, 0x18($sp)
/* 0144 */ swc1   $f0, 0x1C($s0)
/* 0148 */ addiu  $a1, $sp, 0x34
/* 014C */ lw     $t9, GOT_text($gp)
/* 0150 */ addiu  $a2, $sp, 0x30
/* 0154 */ addiu  $t9, $t9, %lo(CFBrickTest_findBatch)
/* 0158 */ div.s  $f2, $f14, $f10
/* 015C */ lwc1   $f10, 0x8($s0)
/* 0160 */ mul.s  $f4, $f18, $f2
/* 0164 */ nop
/* 0168 */ mul.s  $f6, $f8, $f2
/* 016C */ swc1   $f4, 0x0($s0)
/* 0170 */ mul.s  $f18, $f10, $f2
/* 0174 */ lwc1   $f4, 0xC($s0)
/* 0178 */ swc1   $f6, 0x4($s0)
/* 017C */ lwc1   $f6, 0x10($s0)
/* 0180 */ mul.s  $f8, $f4, $f12
/* 0184 */ swc1   $f18, 0x8($s0)
/* 0188 */ mul.s  $f10, $f6, $f12
/* 018C */ lwc1   $f18, 0x14($s0)
/* 0190 */ swc1   $f8, 0xC($s0)
/* 0194 */ mul.s  $f4, $f18, $f12
/* 0198 */ swc1   $f10, 0x10($s0)
/* 019C */ swc1   $f4, 0x14($s0)
/* 01A0 */ jalr   $t9
/* 01A4 */ lw     $a0, 0x58($sp)
/* 01A8 */ lw     $gp, 0x18($sp)
/* 01AC */ lw     $a0, 0x58($sp)
/* 01B0 */ or     $a1, $zero, $zero
/* 01B4 */ lw     $t9, GOT_text($gp)
/* 01B8 */ addiu  $t9, $t9, %lo(CFBrickTest_getVertex)
/* 01BC */ jalr   $t9
/* 01C0 */ nop
/* 01C4 */ lw     $v1, 0x34($sp)
/* 01C8 */ lw     $t1, 0x30($sp)
/* 01CC */ lw     $gp, 0x18($sp)
/* 01D0 */ or     $a1, $v1, $zero
/* 01D4 */ slt    $at, $v1, $t1
/* 01D8 */ beqz   $at, .L218
/* 01DC */ sll    $t2, $v1, 2
/* 01E0 */ sll    $t3, $a1, 4
/* 01E4 */ addu   $a0, $v0, $t3
/* 01E8 */ addu   $v1, $s0, $t2
/* 01EC */ lh     $t4, 0x8($a0)
.L1F0:
/* 01F0 */ addiu  $a1, $a1, 0x1
/* 01F4 */ addiu  $v1, $v1, 0x4
/* 01F8 */ sh     $t4, 0x28($v1)
/* 01FC */ lh     $t5, 0xA($a0)
/* 0200 */ addiu  $a0, $a0, 0x10
/* 0204 */ sh     $t5, 0x2A($v1)
/* 0208 */ lw     $t6, 0x30($sp)
/* 020C */ slt    $at, $a1, $t6
/* 0210 */ bnel   $at, $zero, .L1F0
/* 0214 */ lh     $t4, 0x8($a0)
.L218:
/* 0218 */ lw     $ra, 0x1C($sp)
/* 021C */ lw     $s0, 0x14($sp)
/* 0220 */ addiu  $sp, $sp, 0x58
/* 0224 */ jr     $ra
/* 0228 */ nop

# export 1
glabel CFBrickTest_control
/* 022C */ sw     $a0, 0x0($sp)
/* 0230 */ jr     $ra
/* 0234 */ nop

# export 2
glabel CFBrickTest_update
/* 0238 */ sw     $a0, 0x0($sp)
/* 023C */ jr     $ra
/* 0240 */ nop

# export 3
glabel CFBrickTest_print
/* 0244 */ lui    $gp, 0x0
/* 0248 */ ori    $gp, $gp, 0x0
/* 024C */ nop
/* 0250 */ addiu  $sp, $sp, -0xC8
/* 0254 */ sw     $a1, 0xCC($sp)
/* 0258 */ or     $a1, $a0, $zero
/* 025C */ sw     $ra, 0x54($sp)
/* 0260 */ sw     $fp, 0x50($sp)
/* 0264 */ sw     $gp, 0x4C($sp)
/* 0268 */ sw     $s7, 0x48($sp)
/* 026C */ sw     $s6, 0x44($sp)
/* 0270 */ sw     $s5, 0x40($sp)
/* 0274 */ sw     $s4, 0x3C($sp)
/* 0278 */ sw     $s3, 0x38($sp)
/* 027C */ sw     $s2, 0x34($sp)
/* 0280 */ sw     $s1, 0x30($sp)
/* 0284 */ sw     $s0, 0x2C($sp)
/* 0288 */ sw     $a0, 0xC8($sp)
/* 028C */ sw     $a2, 0xD0($sp)
/* 0290 */ sw     $a3, 0xD4($sp)
/* 0294 */ lw     $t9, GOT_mtxfFromTransform($gp)
/* 0298 */ lw     $s1, 0xB8($a1)
/* 029C */ sw     $a1, 0xC8($sp)
/* 02A0 */ jalr   $t9
/* 02A4 */ addiu  $a0, $sp, 0x74
/* 02A8 */ lw     $gp, 0x4C($sp)
/* 02AC */ lw     $a0, 0xC8($sp)
/* 02B0 */ addiu  $a1, $sp, 0x68
/* 02B4 */ lw     $t9, GOT_text($gp)
/* 02B8 */ addiu  $a2, $sp, 0x64
/* 02BC */ addiu  $t9, $t9, %lo(CFBrickTest_findBatch)
/* 02C0 */ jalr   $t9
/* 02C4 */ nop
/* 02C8 */ lw     $gp, 0x4C($sp)
/* 02CC */ lw     $a1, 0x68($sp)
/* 02D0 */ lw     $a0, 0xC8($sp)
/* 02D4 */ lw     $t9, GOT_text($gp)
/* 02D8 */ addiu  $t9, $t9, %lo(CFBrickTest_getVertex)
/* 02DC */ jalr   $t9
/* 02E0 */ nop
/* 02E4 */ lw     $s2, 0x68($sp)
/* 02E8 */ lw     $t6, 0x64($sp)
/* 02EC */ lw     $gp, 0x4C($sp)
/* 02F0 */ or     $s0, $v0, $zero
/* 02F4 */ slt    $at, $s2, $t6
/* 02F8 */ beqz   $at, .L3F4
/* 02FC */ or     $s3, $s2, $zero
/* 0300 */ sll    $t7, $s2, 2
/* 0304 */ addu   $s2, $s1, $t7
/* 0308 */ addiu  $s5, $s1, 0xC
/* 030C */ addiu  $fp, $sp, 0xB4
/* 0310 */ addiu  $s7, $sp, 0xC0
/* 0314 */ addiu  $s6, $sp, 0xBC
/* 0318 */ addiu  $s4, $sp, 0xB8
/* 031C */ lh     $t8, 0x0($s0)
.L320:
/* 0320 */ lh     $t9, 0x2($s0)
/* 0324 */ lh     $t0, 0x4($s0)
/* 0328 */ mtc1   $t8, $f4
/* 032C */ mtc1   $t9, $f6
/* 0330 */ mtc1   $t0, $f8
/* 0334 */ cvt.s.w $f4, $f4
/* 0338 */ lw     $t9, GOT_mtxfTransformPoint($gp)
/* 033C */ sw     $s7, 0x18($sp)
/* 0340 */ sw     $s6, 0x14($sp)
/* 0344 */ sw     $s4, 0x10($sp)
/* 0348 */ cvt.s.w $f6, $f6
/* 034C */ mfc1   $a1, $f4
/* 0350 */ addiu  $a0, $sp, 0x74
/* 0354 */ cvt.s.w $f8, $f8
/* 0358 */ mfc1   $a2, $f6
/* 035C */ mfc1   $a3, $f8
/* 0360 */ jalr   $t9
/* 0364 */ nop
/* 0368 */ lwc1   $f10, 0x20($s1)
/* 036C */ lw     $gp, 0x4C($sp)
/* 0370 */ lw     $a0, 0xC8($sp)
/* 0374 */ swc1   $f10, 0x10($sp)
/* 0378 */ lwc1   $f16, 0x24($s1)
/* 037C */ lw     $t9, GOT_text($gp)
/* 0380 */ or     $a1, $s4, $zero
/* 0384 */ swc1   $f16, 0x14($sp)
/* 0388 */ lwc1   $f18, 0x28($s1)
/* 038C */ addiu  $t9, $t9, %lo(CFBrickTest_calcParallax)
/* 0390 */ or     $a2, $s1, $zero
/* 0394 */ swc1   $f18, 0x18($sp)
/* 0398 */ lwc1   $f4, 0x18($s1)
/* 039C */ or     $a3, $s5, $zero
/* 03A0 */ swc1   $f4, 0x1C($sp)
/* 03A4 */ lwc1   $f6, 0x1C($s1)
/* 03A8 */ sw     $fp, 0x24($sp)
/* 03AC */ jalr   $t9
/* 03B0 */ swc1   $f6, 0x20($sp)
/* 03B4 */ lh     $t1, 0xB6($sp)
/* 03B8 */ lh     $t2, 0x2C($s2)
/* 03BC */ lw     $gp, 0x4C($sp)
/* 03C0 */ addiu  $s3, $s3, 0x1
/* 03C4 */ addu   $t3, $t1, $t2
/* 03C8 */ sh     $t3, 0x8($s0)
/* 03CC */ lh     $t5, 0x2E($s2)
/* 03D0 */ lh     $t4, 0xB4($sp)
/* 03D4 */ addiu  $s2, $s2, 0x4
/* 03D8 */ addiu  $s0, $s0, 0x10
/* 03DC */ addu   $t6, $t4, $t5
/* 03E0 */ sh     $t6, -0x6($s0)
/* 03E4 */ lw     $t7, 0x64($sp)
/* 03E8 */ slt    $at, $s3, $t7
/* 03EC */ bnel   $at, $zero, .L320
/* 03F0 */ lh     $t8, 0x0($s0)
.L3F4:
/* 03F4 */ lb     $t8, 0xDF($sp)
/* 03F8 */ lw     $a0, 0xC8($sp)
/* 03FC */ lw     $a1, 0xCC($sp)
/* 0400 */ beql   $t8, $zero, .L434
/* 0404 */ lw     $ra, 0x54($sp)
/* 0408 */ lw     $t9, 0xD8($sp)
/* 040C */ lui    $at, 0x3F80
/* 0410 */ mtc1   $at, $f8
/* 0414 */ sw     $t9, 0x10($sp)
/* 0418 */ lw     $t9, GOT_objDrawModel($gp)
/* 041C */ lw     $a2, 0xD0($sp)
/* 0420 */ lw     $a3, 0xD4($sp)
/* 0424 */ jalr   $t9
/* 0428 */ swc1   $f8, 0x14($sp)
/* 042C */ lw     $gp, 0x4C($sp)
/* 0430 */ lw     $ra, 0x54($sp)
.L434:
/* 0434 */ lw     $s0, 0x2C($sp)
/* 0438 */ lw     $s1, 0x30($sp)
/* 043C */ lw     $s2, 0x34($sp)
/* 0440 */ lw     $s3, 0x38($sp)
/* 0444 */ lw     $s4, 0x3C($sp)
/* 0448 */ lw     $s5, 0x40($sp)
/* 044C */ lw     $s6, 0x44($sp)
/* 0450 */ lw     $s7, 0x48($sp)
/* 0454 */ lw     $fp, 0x50($sp)
/* 0458 */ jr     $ra
/* 045C */ addiu  $sp, $sp, 0xC8

# export 4
glabel CFBrickTest_free
/* 0460 */ sw     $a0, 0x0($sp)
/* 0464 */ sw     $a1, 0x4($sp)
/* 0468 */ jr     $ra
/* 046C */ nop

# export 5
glabel CFBrickTest_getModelFlags
/* 0470 */ sw     $a0, 0x0($sp)
/* 0474 */ or     $v0, $zero, $zero
/* 0478 */ jr     $ra
/* 047C */ nop

# export 6
glabel CFBrickTest_getStateSize
/* 0480 */ sw     $a0, 0x0($sp)
/* 0484 */ sw     $a1, 0x4($sp)
/* 0488 */ addiu  $v0, $zero, 0x7C
/* 048C */ jr     $ra
/* 0490 */ nop

# Texture shift of one vertex from the view direction, limited to 128.
glabel CFBrickTest_calcParallax
/* 0494 */ lui    $gp, 0x0
/* 0498 */ ori    $gp, $gp, 0x0
/* 049C */ nop
/* 04A0 */ addiu  $sp, $sp, -0x58
/* 04A4 */ sw     $ra, 0x2C($sp)
/* 04A8 */ sw     $gp, 0x28($sp)
/* 04AC */ sw     $a0, 0x58($sp)
/* 04B0 */ sw     $a2, 0x60($sp)
/* 04B4 */ sw     $a3, 0x64($sp)
/* 04B8 */ lw     $t9, GOT_camGetDirectionFrom($gp)
/* 04BC */ lwc1   $f12, 0x0($a1)
/* 04C0 */ lwc1   $f14, 0x4($a1)
/* 04C4 */ lw     $a2, 0x8($a1)
/* 04C8 */ addiu  $t6, $sp, 0x50
/* 04CC */ addiu  $t7, $sp, 0x54
/* 04D0 */ sw     $t7, 0x14($sp)
/* 04D4 */ sw     $t6, 0x10($sp)
/* 04D8 */ jalr   $t9
/* 04DC */ addiu  $a3, $sp, 0x4C
/* 04E0 */ lw     $v0, 0x60($sp)
/* 04E4 */ lw     $v1, 0x64($sp)
/* 04E8 */ lw     $gp, 0x28($sp)
/* 04EC */ lw     $at, 0x0($v0)
/* 04F0 */ addiu  $t2, $sp, 0x40
/* 04F4 */ lw     $t9, GOT_text($gp)
/* 04F8 */ sw     $at, 0x0($sp)
/* 04FC */ lw     $a1, 0x4($v0)
/* 0500 */ addiu  $t9, $t9, %lo(CFBrickTest_crossNormalized)
/* 0504 */ lw     $a0, 0x0($sp)
/* 0508 */ sw     $a1, 0x4($sp)
/* 050C */ lw     $at, 0x8($v0)
/* 0510 */ sw     $at, 0x8($sp)
/* 0514 */ lw     $at, 0x0($v1)
/* 0518 */ lw     $a2, 0x8($sp)
/* 051C */ sw     $at, 0xC($sp)
/* 0520 */ lw     $t1, 0x4($v1)
/* 0524 */ lw     $a3, 0xC($sp)
/* 0528 */ sw     $t1, 0x10($sp)
/* 052C */ lw     $at, 0x8($v1)
/* 0530 */ sw     $t2, 0x18($sp)
/* 0534 */ jalr   $t9
/* 0538 */ sw     $at, 0x14($sp)
/* 053C */ lwc1   $f4, 0x4C($sp)
/* 0540 */ lwc1   $f6, 0x40($sp)
/* 0544 */ lwc1   $f10, 0x50($sp)
/* 0548 */ lwc1   $f18, 0x44($sp)
/* 054C */ mul.s  $f8, $f4, $f6
/* 0550 */ lw     $gp, 0x28($sp)
/* 0554 */ lw     $v0, 0x60($sp)
/* 0558 */ mul.s  $f4, $f10, $f18
/* 055C */ lwc1   $f18, 0x54($sp)
/* 0560 */ lwc1   $f10, 0x48($sp)
/* 0564 */ lw     $v1, 0x64($sp)
/* 0568 */ add.s  $f6, $f8, $f4
/* 056C */ mul.s  $f8, $f10, $f18
/* 0570 */ mtc1   $zero, $f4
/* 0574 */ lwc1   $f10, 0x70($sp)
/* 0578 */ add.s  $f0, $f8, $f6
/* 057C */ c.eq.s $f0, $f4
/* 0580 */ nop
/* 0584 */ bc1fl  .L598
/* 0588 */ div.s  $f0, $f10, $f0
/* 058C */ lw     $at, GOT_ro($gp)
/* 0590 */ lwc1   $f0, %lo(ro_64)($at)
/* 0594 */ div.s  $f0, $f10, $f0
.L598:
/* 0598 */ lwc1   $f18, 0x4C($sp)
/* 059C */ lwc1   $f6, 0x50($sp)
/* 05A0 */ lwc1   $f10, 0x54($sp)
/* 05A4 */ lui    $at, 0xC300
/* 05A8 */ mtc1   $at, $f14
/* 05AC */ lui    $at, 0x4300
/* 05B0 */ mul.s  $f8, $f18, $f0
/* 05B4 */ nop
/* 05B8 */ mul.s  $f4, $f6, $f0
/* 05BC */ nop
/* 05C0 */ mul.s  $f18, $f10, $f0
/* 05C4 */ swc1   $f8, 0x4C($sp)
/* 05C8 */ swc1   $f4, 0x50($sp)
/* 05CC */ swc1   $f18, 0x54($sp)
/* 05D0 */ lwc1   $f6, 0x0($v0)
/* 05D4 */ mul.s  $f10, $f8, $f6
/* 05D8 */ lwc1   $f6, 0x4($v0)
/* 05DC */ mul.s  $f6, $f4, $f6
/* 05E0 */ add.s  $f10, $f10, $f6
/* 05E4 */ lwc1   $f6, 0x8($v0)
/* 05E8 */ mul.s  $f6, $f6, $f18
/* 05EC */ add.s  $f6, $f6, $f10
/* 05F0 */ lwc1   $f10, 0x74($sp)
/* 05F4 */ div.s  $f2, $f6, $f10
/* 05F8 */ lwc1   $f6, 0x6C($sp)
/* 05FC */ lwc1   $f10, 0x0($v1)
/* 0600 */ mul.s  $f2, $f2, $f6
/* 0604 */ nop
/* 0608 */ mul.s  $f6, $f8, $f10
/* 060C */ lwc1   $f8, 0x4($v1)
/* 0610 */ mul.s  $f10, $f4, $f8
/* 0614 */ lwc1   $f8, 0x8($v1)
/* 0618 */ c.lt.s $f2, $f14
/* 061C */ add.s  $f4, $f6, $f10
/* 0620 */ mul.s  $f6, $f8, $f18
/* 0624 */ lwc1   $f8, 0x78($sp)
/* 0628 */ lwc1   $f18, 0x68($sp)
/* 062C */ add.s  $f10, $f6, $f4
/* 0630 */ div.s  $f12, $f10, $f8
/* 0634 */ mul.s  $f12, $f12, $f18
/* 0638 */ bc1f   .L650
/* 063C */ nop
/* 0640 */ lui    $at, 0x4300
/* 0644 */ mtc1   $at, $f16
/* 0648 */ b      .L678
/* 064C */ mov.s  $f2, $f14
.L650:
/* 0650 */ mtc1   $at, $f16
/* 0654 */ nop
/* 0658 */ c.lt.s $f16, $f2
/* 065C */ nop
/* 0660 */ bc1fl  .L674
/* 0664 */ mov.s  $f0, $f2
/* 0668 */ b      .L674
/* 066C */ mov.s  $f0, $f16
/* 0670 */ mov.s  $f0, $f2
.L674:
/* 0674 */ mov.s  $f2, $f0
.L678:
/* 0678 */ c.lt.s $f12, $f14
/* 067C */ trunc.w.s $f10, $f2
/* 0680 */ bc1fl  .L694
/* 0684 */ c.lt.s $f16, $f12
/* 0688 */ b      .L6B0
/* 068C */ mov.s  $f12, $f14
/* 0690 */ c.lt.s $f16, $f12
.L694:
/* 0694 */ nop
/* 0698 */ bc1fl  .L6AC
/* 069C */ mov.s  $f0, $f12
/* 06A0 */ b      .L6AC
/* 06A4 */ mov.s  $f0, $f16
/* 06A8 */ mov.s  $f0, $f12
.L6AC:
/* 06AC */ mov.s  $f12, $f0
.L6B0:
/* 06B0 */ neg.s  $f6, $f12
/* 06B4 */ lw     $v0, 0x7C($sp)
/* 06B8 */ trunc.w.s $f4, $f6
/* 06BC */ mfc1   $t6, $f10
/* 06C0 */ mfc1   $t4, $f4
/* 06C4 */ sh     $t6, 0x2($v0)
/* 06C8 */ sh     $t4, 0x0($v0)
/* 06CC */ lw     $ra, 0x2C($sp)
/* 06D0 */ jr     $ra
/* 06D4 */ addiu  $sp, $sp, 0x58

# Cross product of two vectors, normalised.
glabel CFBrickTest_crossNormalized
/* 06D8 */ lui    $gp, 0x0
/* 06DC */ ori    $gp, $gp, 0x0
/* 06E0 */ nop
/* 06E4 */ addiu  $sp, $sp, -0x20
/* 06E8 */ sw     $a0, 0x20($sp)
/* 06EC */ sw     $a1, 0x24($sp)
/* 06F0 */ lwc1   $f12, 0x24($sp)
/* 06F4 */ lw     $a0, 0x38($sp)
/* 06F8 */ sw     $ra, 0x1C($sp)
/* 06FC */ sw     $gp, 0x18($sp)
/* 0700 */ sw     $a2, 0x28($sp)
/* 0704 */ sw     $a3, 0x2C($sp)
/* 0708 */ lwc1   $f14, 0x34($sp)
/* 070C */ mul.s  $f0, $f12, $f14
/* 0710 */ lwc1   $f4, 0x28($sp)
/* 0714 */ lwc1   $f6, 0x30($sp)
/* 0718 */ mul.s  $f2, $f4, $f6
/* 071C */ sub.s  $f8, $f0, $f2
/* 0720 */ c.eq.s $f2, $f0
/* 0724 */ swc1   $f8, 0x0($a0)
/* 0728 */ lwc1   $f16, 0x2C($sp)
/* 072C */ lwc1   $f10, 0x28($sp)
/* 0730 */ lwc1   $f4, 0x20($sp)
/* 0734 */ mul.s  $f18, $f10, $f16
/* 0738 */ nop
/* 073C */ mul.s  $f6, $f4, $f14
/* 0740 */ sub.s  $f8, $f18, $f6
/* 0744 */ swc1   $f8, 0x4($a0)
/* 0748 */ lwc1   $f16, 0x30($sp)
/* 074C */ lwc1   $f10, 0x20($sp)
/* 0750 */ lwc1   $f18, 0x2C($sp)
/* 0754 */ mul.s  $f4, $f10, $f16
/* 0758 */ nop
/* 075C */ mul.s  $f6, $f12, $f18
/* 0760 */ sub.s  $f8, $f4, $f6
/* 0764 */ bc1f   .L798
/* 0768 */ swc1   $f8, 0x8($a0)
/* 076C */ mtc1   $zero, $f0
/* 0770 */ lwc1   $f10, 0x4($a0)
/* 0774 */ c.eq.s $f0, $f10
/* 0778 */ nop
/* 077C */ bc1f   .L798
/* 0780 */ nop
/* 0784 */ lwc1   $f16, 0x8($a0)
/* 0788 */ c.eq.s $f0, $f16
/* 078C */ nop
/* 0790 */ bc1tl  .L7B4
/* 0794 */ lw     $ra, 0x1C($sp)
.L798:
/* 0798 */ lw     $t9, GOT_guNormalize($gp)
/* 079C */ addiu  $a1, $a0, 0x4
/* 07A0 */ addiu  $a2, $a0, 0x8
/* 07A4 */ jalr   $t9
/* 07A8 */ nop
/* 07AC */ lw     $gp, 0x18($sp)
/* 07B0 */ lw     $ra, 0x1C($sp)
.L7B4:
/* 07B4 */ addiu  $sp, $sp, 0x20
/* 07B8 */ jr     $ra
/* 07BC */ nop

# Largest and smallest coordinates of the model's vertices, scaled.
glabel CFBrickTest_calcBounds
/* 07C0 */ addiu  $sp, $sp, -0x8
/* 07C4 */ sw     $s0, 0x4($sp)
/* 07C8 */ lw     $t6, 0x7C($a0)
/* 07CC */ or     $t0, $zero, $zero
/* 07D0 */ or     $t1, $a1, $zero
/* 07D4 */ lw     $v0, 0x0($t6)
/* 07D8 */ or     $t3, $a2, $zero
/* 07DC */ addiu  $t5, $zero, 0x3
/* 07E0 */ lw     $v1, 0x0($v0)
/* 07E4 */ lw     $t2, 0x4($v1)
/* 07E8 */ addiu  $t0, $t0, 0x1
/* 07EC */ beq    $t0, $t5, .L82C
/* 07F0 */ lh     $t7, 0x0($t2)
.L7F4:
/* 07F4 */ mtc1   $t7, $f18
/* 07F8 */ addiu  $t0, $t0, 0x1
/* 07FC */ addiu  $t1, $t1, 0x4
/* 0800 */ cvt.s.w $f18, $f18
/* 0804 */ addiu  $t2, $t2, 0x2
/* 0808 */ addiu  $t3, $t3, 0x4
/* 080C */ swc1   $f18, -0x4($t1)
/* 0810 */ lh     $t8, -0x2($t2)
/* 0814 */ mtc1   $t8, $f18
/* 0818 */ nop
/* 081C */ cvt.s.w $f18, $f18
/* 0820 */ swc1   $f18, -0x4($t3)
/* 0824 */ bne    $t0, $t5, .L7F4
/* 0828 */ lh     $t7, 0x0($t2)
.L82C:
/* 082C */ mtc1   $t7, $f18
/* 0830 */ addiu  $t1, $t1, 0x4
/* 0834 */ addiu  $t2, $t2, 0x2
/* 0838 */ cvt.s.w $f18, $f18
/* 083C */ addiu  $t3, $t3, 0x4
/* 0840 */ swc1   $f18, -0x4($t1)
/* 0844 */ lh     $t8, -0x2($t2)
/* 0848 */ mtc1   $t8, $f18
/* 084C */ nop
/* 0850 */ cvt.s.w $f18, $f18
/* 0854 */ swc1   $f18, -0x4($t3)
/* 0858 */ lh     $t9, 0x62($v1)
/* 085C */ addiu  $t4, $zero, 0x1
/* 0860 */ addiu  $s0, $zero, 0x6
/* 0864 */ slti   $at, $t9, 0x2
/* 0868 */ bnel   $at, $zero, .L904
/* 086C */ or     $t4, $zero, $zero
/* 0870 */ lw     $t6, 0x4($v1)
.L874:
/* 0874 */ sll    $t7, $t4, 4
/* 0878 */ or     $t1, $a1, $zero
/* 087C */ or     $v0, $zero, $zero
/* 0880 */ or     $t3, $a2, $zero
/* 0884 */ addu   $t2, $t6, $t7
.L888:
/* 0888 */ lh     $t8, 0x0($t2)
/* 088C */ lwc1   $f18, 0x0($t1)
/* 0890 */ addiu  $v0, $v0, 0x2
/* 0894 */ mtc1   $t8, $f16
/* 0898 */ nop
/* 089C */ cvt.s.w $f0, $f16
/* 08A0 */ c.lt.s $f18, $f0
/* 08A4 */ nop
/* 08A8 */ bc1fl  .L8C8
/* 08AC */ lwc1   $f6, 0x0($t3)
/* 08B0 */ swc1   $f0, 0x0($t1)
/* 08B4 */ lh     $t9, 0x0($t2)
/* 08B8 */ mtc1   $t9, $f4
/* 08BC */ nop
/* 08C0 */ cvt.s.w $f0, $f4
/* 08C4 */ lwc1   $f6, 0x0($t3)
.L8C8:
/* 08C8 */ addiu  $t1, $t1, 0x4
/* 08CC */ addiu  $t2, $t2, 0x2
/* 08D0 */ c.lt.s $f0, $f6
/* 08D4 */ nop
/* 08D8 */ bc1f   .L8E4
/* 08DC */ nop
/* 08E0 */ swc1   $f0, 0x0($t3)
.L8E4:
/* 08E4 */ bne    $v0, $s0, .L888
/* 08E8 */ addiu  $t3, $t3, 0x4
/* 08EC */ lh     $v0, 0x62($v1)
/* 08F0 */ addiu  $t4, $t4, 0x1
/* 08F4 */ slt    $at, $t4, $v0
/* 08F8 */ bnel   $at, $zero, .L874
/* 08FC */ lw     $t6, 0x4($v1)
/* 0900 */ or     $t4, $zero, $zero
.L904:
/* 0904 */ or     $v0, $a1, $zero
/* 0908 */ or     $v1, $a2, $zero
/* 090C */ lwc1   $f14, 0x0($v0)
/* 0910 */ lwc1   $f16, 0x8($a0)
/* 0914 */ addiu  $t4, $t4, 0x1
/* 0918 */ mul.s  $f18, $f14, $f16
/* 091C */ beql   $t4, $t5, .L95C
/* 0920 */ swc1   $f18, 0x0($v0)
/* 0924 */ swc1   $f18, 0x0($v0)
.L928:
/* 0928 */ lwc1   $f16, 0x0($v1)
/* 092C */ lwc1   $f14, 0x8($a0)
/* 0930 */ addiu  $t4, $t4, 0x1
/* 0934 */ addiu  $v0, $v0, 0x4
/* 0938 */ mul.s  $f14, $f16, $f14
/* 093C */ addiu  $v1, $v1, 0x4
/* 0940 */ swc1   $f14, -0x4($v1)
/* 0944 */ lwc1   $f14, 0x0($v0)
/* 0948 */ lwc1   $f16, 0x8($a0)
/* 094C */ mul.s  $f18, $f14, $f16
/* 0950 */ bnel   $t4, $t5, .L928
/* 0954 */ swc1   $f18, 0x0($v0)
/* 0958 */ swc1   $f18, 0x0($v0)
.L95C:
/* 095C */ lwc1   $f16, 0x0($v1)
/* 0960 */ lwc1   $f14, 0x8($a0)
/* 0964 */ addiu  $v0, $v0, 0x4
/* 0968 */ addiu  $v1, $v1, 0x4
/* 096C */ mul.s  $f14, $f16, $f14
/* 0970 */ swc1   $f14, -0x4($v1)
/* 0974 */ or     $v0, $zero, $zero
/* 0978 */ lw     $s0, 0x4($sp)
/* 097C */ jr     $ra
/* 0980 */ addiu  $sp, $sp, 0x8

# First and last vertex of the batch with flag 0x100000.
glabel CFBrickTest_findBatch
/* 0984 */ lb     $t7, 0xAD($a0)
/* 0988 */ lw     $t6, 0x7C($a0)
/* 098C */ or     $t0, $zero, $zero
/* 0990 */ sll    $t8, $t7, 2
/* 0994 */ addu   $t9, $t6, $t8
/* 0998 */ lw     $v0, 0x0($t9)
/* 099C */ lw     $v1, 0x0($v0)
/* 09A0 */ lui    $v0, 0x10
/* 09A4 */ lbu    $t1, 0x70($v1)
/* 09A8 */ lw     $a3, 0x8($v1)
/* 09AC */ blez   $t1, .L9E8
/* 09B0 */ nop
.L9B4:
/* 09B4 */ lw     $t2, 0xC($a3)
/* 09B8 */ addiu  $t0, $t0, 0x1
/* 09BC */ and    $t3, $t2, $v0
/* 09C0 */ beql   $t3, $zero, .L9E0
/* 09C4 */ slt    $at, $t0, $t1
/* 09C8 */ lh     $t4, 0x6($a3)
/* 09CC */ sw     $t4, 0x0($a1)
/* 09D0 */ lh     $t5, 0x16($a3)
/* 09D4 */ sw     $t5, 0x0($a2)
/* 09D8 */ lbu    $t1, 0x70($v1)
/* 09DC */ slt    $at, $t0, $t1
.L9E0:
/* 09E0 */ bnez   $at, .L9B4
/* 09E4 */ addiu  $a3, $a3, 0x10
.L9E8:
/* 09E8 */ jr     $ra
/* 09EC */ nop

# Address of a vertex in the vertex buffer in use.
glabel CFBrickTest_getVertex
/* 09F0 */ lb     $t7, 0xAD($a0)
/* 09F4 */ lw     $t6, 0x7C($a0)
/* 09F8 */ sll    $t8, $t7, 2
/* 09FC */ addu   $t9, $t6, $t8
/* 0A00 */ lw     $v1, 0x0($t9)
/* 0A04 */ sll    $t7, $a1, 4
/* 0A08 */ lhu    $t0, 0x34($v1)
/* 0A0C */ sra    $t1, $t0, 1
/* 0A10 */ andi   $t2, $t1, 0x1
/* 0A14 */ xori   $t3, $t2, 0x1
/* 0A18 */ sll    $t4, $t3, 2
/* 0A1C */ addu   $t5, $v1, $t4
/* 0A20 */ lw     $a2, 0x4($t5)
/* 0A24 */ addu   $v0, $t7, $a2
/* 0A28 */ jr     $ra
/* 0A2C */ nop

dll_rodata
ro_0:
    .asciz " WARNING 3D Tex WALL: exceeded maximumm no of vertices \n"
    .balign 4
    .asciz " tex s %i t %i \n"
    .balign 4
    .asciz " start %i End %i \n"
    .balign 4
ro_64:
    .word 0x3A83126F  # 0.001f
    .word 0x00000000
    .word 0x00000000
