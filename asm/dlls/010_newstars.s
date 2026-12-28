# DLL 10 (id 0xA): newstars (star field: "newstars dll")
# text 0x12C0, rodata 0x70, data 0x130, bss 0x170
.include "dll.inc"

dll_header 3, 1, 1
dll_ctor   newstars_ctor
dll_dtor   newstars_dtor
dll_export newstarsCreate  # 0
dll_export newstarsDraw  # 1
dll_export newstarsFree  # 2
dll_header_end

dll_got
got_import func_8003CD7C, 0x10
got_import mmFree, 0x14
got_import mmAlloc, 0x18
got_import vec3fRotate, 0x1C
got_import mathRnd, 0x20
got_import gDLL_newday, 0x24
got_import camGetView, 0x28
got_import sinCosF_B, 0x2C
got_import sinCosF_A, 0x30
got_import D_80092A70, 0x34
got_import D_80092A74, 0x38
got_import func_800038BC, 0x3C
got_import func_800038CC, 0x40
got_import guMtxL2F, 0x44
got_import mtxfMul, 0x48
got_import mtxfToMtx, 0x4C
got_import texAnimate, 0x50
got_import texSetup, 0x54
got_import dlSetPrimColour, 0x58
got_import dlTriangles, 0x5C
got_import sqrtf, 0x60
dll_gp_relocs
    .word newstarsCreate
    .word newstarsDraw
    .word newstarsFree
    .word newstarsAngle
dll_data_relocs
dll_got_end

dll_text

glabel newstars_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel newstars_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# Makes the points of the stars and loads the two star textures.
# export 0
glabel newstarsCreate
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x1E8
/* 0028 */ sw     $ra, 0x6C($sp)
/* 002C */ sw     $fp, 0x68($sp)
/* 0030 */ sw     $gp, 0x64($sp)
/* 0034 */ sw     $s7, 0x60($sp)
/* 0038 */ sw     $s6, 0x5C($sp)
/* 003C */ sw     $s5, 0x58($sp)
/* 0040 */ sw     $s4, 0x54($sp)
/* 0044 */ sw     $s3, 0x50($sp)
/* 0048 */ sw     $s2, 0x4C($sp)
/* 004C */ sw     $s1, 0x48($sp)
/* 0050 */ sw     $s0, 0x44($sp)
/* 0054 */ sdc1   $f30, 0x38($sp)
/* 0058 */ sdc1   $f28, 0x30($sp)
/* 005C */ sdc1   $f26, 0x28($sp)
/* 0060 */ sdc1   $f24, 0x20($sp)
/* 0064 */ sdc1   $f22, 0x18($sp)
/* 0068 */ sdc1   $f20, 0x10($sp)
/* 006C */ lw     $t7, GOT_data($gp)
/* 0070 */ addiu  $t6, $sp, 0x84
/* 0074 */ addiu  $t7, $t7, %lo(data_C)
/* 0078 */ addiu  $t4, $t7, 0x114
.L7C:
/* 007C */ lw     $at, 0x0($t7)
/* 0080 */ addiu  $t7, $t7, 0xC
/* 0084 */ addiu  $t6, $t6, 0xC
/* 0088 */ sw     $at, -0xC($t6)
/* 008C */ lw     $at, -0x8($t7)
/* 0090 */ sw     $at, -0x8($t6)
/* 0094 */ lw     $at, -0x4($t7)
/* 0098 */ bne    $t7, $t4, .L7C
/* 009C */ sw     $at, -0x4($t6)
/* 00A0 */ lw     $at, 0x0($t7)
/* 00A4 */ lw     $t4, 0x4($t7)
/* 00A8 */ lw     $t5, GOT_data($gp)
/* 00AC */ sw     $at, 0x0($t6)
/* 00B0 */ sw     $t4, 0x4($t6)
/* 00B4 */ lw     $t5, %lo(data_128)($t5)
/* 00B8 */ beql   $t5, $zero, .L9D8
/* 00BC */ lw     $ra, 0x6C($sp)
/* 00C0 */ lw     $t9, GOT_func_8003CD7C($gp)
/* 00C4 */ lw     $at, GOT_data($gp)
/* 00C8 */ addiu  $a0, $zero, 0x22
/* 00CC */ jalr   $t9
/* 00D0 */ sw     $zero, %lo(data_128)($at)
/* 00D4 */ lw     $gp, 0x64($sp)
/* 00D8 */ addiu  $a0, $zero, 0xDF
/* 00DC */ lw     $t9, GOT_func_8003CD7C($gp)
/* 00E0 */ lw     $at, GOT_data($gp)
/* 00E4 */ jalr   $t9
/* 00E8 */ sw     $v0, %lo(data_4)($at)
/* 00EC */ lw     $gp, 0x64($sp)
/* 00F0 */ lui    $at, 0x3F80
/* 00F4 */ mtc1   $at, $f0
/* 00F8 */ lw     $v1, GOT_bss($gp)
/* 00FC */ lui    $at, 0x3F00
/* 0100 */ mtc1   $at, $f2
/* 0104 */ lw     $at, GOT_data($gp)
/* 0108 */ addiu  $v1, $v1, %lo(bss_8)
/* 010C */ lw     $t0, GOT_data($gp)
/* 0110 */ sw     $v0, %lo(data_8)($at)
/* 0114 */ addiu  $t1, $zero, 0x1
/* 0118 */ sh     $t1, 0x24($v1)
/* 011C */ addiu  $t0, $t0, %lo(data_0)
/* 0120 */ lw     $t4, 0x0($t0)
/* 0124 */ lh     $t7, 0x24($v1)
/* 0128 */ addiu  $t5, $zero, 0x7
/* 012C */ sh     $t5, 0x4C($v1)
/* 0130 */ addiu  $t8, $zero, 0x22
/* 0134 */ addiu  $t5, $zero, 0xF
/* 0138 */ addu   $t6, $t4, $t7
/* 013C */ lh     $t4, 0x4C($v1)
/* 0140 */ sw     $t8, 0x4($v1)
/* 0144 */ sh     $t5, 0x74($v1)
/* 0148 */ lh     $t8, 0x74($v1)
/* 014C */ mtc1   $zero, $f30
/* 0150 */ addiu  $t5, $zero, 0x15
/* 0154 */ addu   $t7, $t6, $t4
/* 0158 */ sh     $t5, 0x9C($v1)
/* 015C */ addu   $t4, $t7, $t8
/* 0160 */ lh     $t8, 0x9C($v1)
/* 0164 */ sw     $t6, 0x0($t0)
/* 0168 */ sw     $t7, 0x0($t0)
/* 016C */ sw     $t4, 0x0($t0)
/* 0170 */ addu   $t4, $t4, $t8
/* 0174 */ addiu  $t9, $zero, 0x258
/* 0178 */ addiu  $t6, $zero, 0x3E80
/* 017C */ addiu  $t5, $zero, 0x1C
/* 0180 */ addiu  $a3, $zero, 0x23
/* 0184 */ sh     $t9, 0x26($v1)
/* 0188 */ sh     $t6, 0x70($v1)
/* 018C */ addiu  $t7, $zero, 0x1B58
/* 0190 */ sw     $t4, 0x0($t0)
/* 0194 */ sh     $t5, 0xC4($v1)
/* 0198 */ or     $t8, $t4, $zero
/* 019C */ lh     $t4, 0xC4($v1)
/* 01A0 */ addiu  $a2, $zero, 0x2710
/* 01A4 */ addiu  $t9, $zero, 0x1F4
/* 01A8 */ sh     $t7, 0x94($v1)
/* 01AC */ addiu  $t6, $zero, 0x7D00
/* 01B0 */ lw     $s2, GOT_bss($gp)
/* 01B4 */ addiu  $t2, $zero, 0x190
/* 01B8 */ sh     $t9, 0x4E($v1)
/* 01BC */ sh     $t6, 0x98($v1)
/* 01C0 */ addiu  $t7, $zero, 0x1F40
/* 01C4 */ sh     $a2, 0x44($v1)
/* 01C8 */ sh     $a2, 0x6C($v1)
/* 01CC */ sh     $t7, 0xBC($v1)
/* 01D0 */ addiu  $t6, $zero, -0x4480
/* 01D4 */ addiu  $t9, $zero, 0xFA
/* 01D8 */ sh     $zero, 0x1C($v1)
/* 01DC */ sh     $zero, 0x20($v1)
/* 01E0 */ sw     $t1, 0x0($v1)
/* 01E4 */ sh     $zero, 0x1E($v1)
/* 01E8 */ sh     $zero, 0x22($v1)
/* 01EC */ sw     $zero, 0x8($v1)
/* 01F0 */ sh     $t1, 0x48($v1)
/* 01F4 */ sw     $zero, 0x28($v1)
/* 01F8 */ sh     $zero, 0x46($v1)
/* 01FC */ sh     $zero, 0x4A($v1)
/* 0200 */ sw     $zero, 0x30($v1)
/* 0204 */ sw     $a3, 0x2C($v1)
/* 0208 */ sw     $t1, 0x50($v1)
/* 020C */ sh     $zero, 0x6E($v1)
/* 0210 */ sh     $zero, 0x72($v1)
/* 0214 */ sh     $t2, 0x76($v1)
/* 0218 */ sw     $zero, 0x58($v1)
/* 021C */ sw     $a3, 0x54($v1)
/* 0220 */ sw     $t1, 0x78($v1)
/* 0224 */ sh     $zero, 0x96($v1)
/* 0228 */ sh     $zero, 0x9A($v1)
/* 022C */ sh     $t2, 0x9E($v1)
/* 0230 */ sw     $zero, 0x80($v1)
/* 0234 */ sw     $a3, 0x7C($v1)
/* 0238 */ sh     $t6, 0xC0($v1)
/* 023C */ sw     $t1, 0xA0($v1)
/* 0240 */ sh     $zero, 0xBE($v1)
/* 0244 */ sh     $zero, 0xC2($v1)
/* 0248 */ sh     $t9, 0xC6($v1)
/* 024C */ sw     $zero, 0xA8($v1)
/* 0250 */ sw     $a3, 0xA4($v1)
/* 0254 */ lui    $a2, 0x1
/* 0258 */ swc1   $f0, 0x14($v1)
/* 025C */ swc1   $f0, 0x3C($v1)
/* 0260 */ swc1   $f0, 0x64($v1)
/* 0264 */ swc1   $f0, 0x8C($v1)
/* 0268 */ swc1   $f0, 0xB4($v1)
/* 026C */ swc1   $f2, 0x18($v1)
/* 0270 */ swc1   $f2, 0x40($v1)
/* 0274 */ swc1   $f2, 0x68($v1)
/* 0278 */ swc1   $f2, 0x90($v1)
/* 027C */ swc1   $f2, 0xB8($v1)
/* 0280 */ swc1   $f30, 0xC($v1)
/* 0284 */ swc1   $f30, 0x10($v1)
/* 0288 */ swc1   $f30, 0x34($v1)
/* 028C */ swc1   $f30, 0x38($v1)
/* 0290 */ swc1   $f30, 0x5C($v1)
/* 0294 */ swc1   $f30, 0x60($v1)
/* 0298 */ swc1   $f30, 0x84($v1)
/* 029C */ swc1   $f30, 0x88($v1)
/* 02A0 */ swc1   $f30, 0xAC($v1)
/* 02A4 */ swc1   $f30, 0xB0($v1)
/* 02A8 */ addu   $t7, $t8, $t4
/* 02AC */ sw     $t7, 0x0($t0)
/* 02B0 */ addiu  $v1, $zero, 0xC
/* 02B4 */ ori    $a2, $a2, 0x1F3C
/* 02B8 */ addiu  $v0, $zero, 0x7D0
/* 02BC */ addiu  $a0, $zero, 0x1F40
/* 02C0 */ addiu  $a1, $zero, 0x28A
/* 02C4 */ addiu  $s2, $s2, %lo(bss_D0)
.L2C8:
/* 02C8 */ sh     $v1, 0x24($s2)
/* 02CC */ lh     $t5, 0x24($s2)
/* 02D0 */ lw     $t6, 0x0($t0)
/* 02D4 */ sh     $a0, 0x20($s2)
/* 02D8 */ addiu  $a0, $a0, 0x3FFF
/* 02DC */ slt    $at, $a0, $a2
/* 02E0 */ addu   $t9, $t6, $t5
/* 02E4 */ addiu  $s2, $s2, 0x28
/* 02E8 */ sh     $v0, -0xC($s2)
/* 02EC */ sw     $t1, -0x28($s2)
/* 02F0 */ sh     $zero, -0xA($s2)
/* 02F4 */ sh     $zero, -0x6($s2)
/* 02F8 */ swc1   $f0, -0x10($s2)
/* 02FC */ sh     $a1, -0x2($s2)
/* 0300 */ sw     $zero, -0x20($s2)
/* 0304 */ sw     $a3, -0x24($s2)
/* 0308 */ swc1   $f30, -0x1C($s2)
/* 030C */ swc1   $f30, -0x18($s2)
/* 0310 */ swc1   $f0, -0x14($s2)
/* 0314 */ bnez   $at, .L2C8
/* 0318 */ sw     $t9, 0x0($t0)
/* 031C */ lw     $a3, GOT_bss($gp)
/* 0320 */ lw     $a3, %lo(bss_0)($a3)
/* 0324 */ beqz   $a3, .L35C
/* 0328 */ nop
/* 032C */ lw     $a0, 0xC4($a3)
/* 0330 */ beqz   $a0, .L35C
/* 0334 */ nop
/* 0338 */ lw     $t9, GOT_mmFree($gp)
/* 033C */ jalr   $t9
/* 0340 */ nop
/* 0344 */ lw     $gp, 0x64($sp)
/* 0348 */ lw     $t8, GOT_bss($gp)
/* 034C */ lw     $a3, GOT_bss($gp)
/* 0350 */ lw     $t8, %lo(bss_0)($t8)
/* 0354 */ sw     $zero, 0xC4($t8)
/* 0358 */ lw     $a3, %lo(bss_0)($a3)
.L35C:
/* 035C */ beqz   $a3, .L380
/* 0360 */ nop
/* 0364 */ lw     $t9, GOT_mmFree($gp)
/* 0368 */ or     $a0, $a3, $zero
/* 036C */ jalr   $t9
/* 0370 */ nop
/* 0374 */ lw     $gp, 0x64($sp)
/* 0378 */ lw     $at, GOT_bss($gp)
/* 037C */ sw     $zero, %lo(bss_0)($at)
.L380:
/* 0380 */ lw     $t9, GOT_mmAlloc($gp)
/* 0384 */ lw     $at, GOT_bss($gp)
/* 0388 */ addiu  $a0, $zero, 0xC8
/* 038C */ addiu  $a1, $zero, 0x17
/* 0390 */ or     $a2, $zero, $zero
/* 0394 */ jalr   $t9
/* 0398 */ sw     $zero, %lo(bss_0)($at)
/* 039C */ lw     $gp, 0x64($sp)
/* 03A0 */ lw     $v1, GOT_bss($gp)
/* 03A4 */ addiu  $v1, $v1, %lo(bss_0)
/* 03A8 */ beqz   $v0, .L9D4
/* 03AC */ sw     $v0, 0x0($v1)
/* 03B0 */ sw     $zero, 0x10($v0)
/* 03B4 */ lw     $t4, 0x0($v1)
/* 03B8 */ lw     $v0, GOT_data($gp)
/* 03BC */ addiu  $a1, $zero, 0x17
/* 03C0 */ sw     $zero, 0x14($t4)
/* 03C4 */ lw     $t7, 0x0($v1)
/* 03C8 */ or     $a2, $zero, $zero
/* 03CC */ sw     $zero, 0x0($t7)
/* 03D0 */ lw     $t6, 0x0($v1)
/* 03D4 */ sw     $zero, 0x4($t6)
/* 03D8 */ lw     $t5, 0x0($v1)
/* 03DC */ sw     $zero, 0x8($t5)
/* 03E0 */ lw     $t9, 0x0($v1)
/* 03E4 */ sw     $zero, 0xC($t9)
/* 03E8 */ lw     $t8, 0x0($v1)
/* 03EC */ sw     $zero, 0x1C($t8)
/* 03F0 */ lw     $t4, 0x0($v1)
/* 03F4 */ sw     $zero, 0x18($t4)
/* 03F8 */ lw     $t7, 0x0($v1)
/* 03FC */ sw     $zero, 0x20($t7)
/* 0400 */ lw     $v0, %lo(data_0)($v0)
/* 0404 */ lw     $t9, GOT_mmAlloc($gp)
/* 0408 */ sll    $t6, $v0, 2
/* 040C */ subu   $t6, $t6, $v0
/* 0410 */ sll    $t5, $t6, 4
/* 0414 */ addiu  $a0, $t5, 0x240
/* 0418 */ addu   $a0, $a0, $t5
/* 041C */ jalr   $t9
/* 0420 */ addiu  $a0, $a0, 0x100
/* 0424 */ lw     $gp, 0x64($sp)
/* 0428 */ or     $s7, $zero, $zero
/* 042C */ addiu  $fp, $zero, 0x1E0
/* 0430 */ lw     $a0, GOT_bss($gp)
/* 0434 */ addiu  $s6, $sp, 0x1C8
/* 0438 */ addiu  $s5, $sp, 0x1A4
/* 043C */ addiu  $a0, $a0, %lo(bss_0)
/* 0440 */ lw     $t9, 0x0($a0)
/* 0444 */ addiu  $s3, $zero, 0xFF
/* 0448 */ beqz   $v0, .L9D4
/* 044C */ sw     $v0, 0xC4($t9)
/* 0450 */ lw     $t8, 0x0($a0)
/* 0454 */ addiu  $v1, $v0, 0x120
/* 0458 */ lw     $t3, GOT_data($gp)
/* 045C */ sw     $v0, 0x8($t8)
/* 0460 */ lw     $t4, 0x0($a0)
/* 0464 */ addiu  $t3, $t3, %lo(data_0)
/* 0468 */ addiu  $t2, $zero, 0x3
/* 046C */ sw     $v1, 0xC($t4)
/* 0470 */ lw     $t7, 0x0($a0)
/* 0474 */ addiu  $v1, $v1, 0x120
/* 0478 */ or     $a1, $zero, $zero
/* 047C */ sw     $v1, 0x0($t7)
/* 0480 */ lw     $t6, 0x0($t3)
/* 0484 */ lw     $t8, 0x0($a0)
/* 0488 */ addiu  $t1, $zero, 0x1
/* 048C */ multu  $t6, $t2
/* 0490 */ addiu  $t0, $zero, 0x1
/* 0494 */ mflo   $t5
/* 0498 */ sll    $t9, $t5, 4
/* 049C */ addu   $v1, $v1, $t9
/* 04A0 */ sw     $v1, 0x4($t8)
/* 04A4 */ lw     $t4, 0x0($t3)
/* 04A8 */ lw     $t5, 0x0($a0)
/* 04AC */ multu  $t4, $t2
/* 04B0 */ mflo   $t7
/* 04B4 */ sll    $t6, $t7, 4
/* 04B8 */ addu   $v1, $v1, $t6
/* 04BC */ sw     $v1, 0x10($t5)
/* 04C0 */ lw     $t9, 0x0($a0)
/* 04C4 */ addiu  $v1, $v1, 0x80
/* 04C8 */ sw     $v1, 0x14($t9)
/* 04CC */ lw     $a3, 0x0($a0)
/* 04D0 */ addiu  $v1, $zero, 0x8
/* 04D4 */ lw     $t8, 0x18($a3)
/* 04D8 */ sll    $t4, $t8, 2
/* 04DC */ addu   $t7, $a3, $t4
/* 04E0 */ lw     $a2, 0x0($t7)
/* 04E4 */ sw     $a2, 0x1C4($sp)
/* 04E8 */ sw     $a2, 0x1C0($sp)
/* 04EC */ addiu  $a2, $zero, 0x2
.L4F0:
/* 04F0 */ lw     $a3, 0x0($a0)
/* 04F4 */ or     $s1, $zero, $zero
/* 04F8 */ or     $s4, $zero, $zero
/* 04FC */ lw     $t6, 0x1C($a3)
/* 0500 */ sll    $t5, $t6, 2
/* 0504 */ addu   $t9, $a3, $t5
/* 0508 */ lw     $v0, 0x8($t9)
/* 050C */ sb     $zero, 0x1($v0)
/* 0510 */ sb     $a2, 0x2($v0)
/* 0514 */ sb     $t0, 0x3($v0)
/* 0518 */ addiu  $v0, $v0, 0x10
.L51C:
/* 051C */ sb     $s1, 0x1($v0)
/* 0520 */ addiu  $t8, $s1, 0x2
/* 0524 */ addiu  $t4, $s1, 0x1
/* 0528 */ addiu  $s1, $s1, 0x3
/* 052C */ sb     $s1, 0x11($v0)
/* 0530 */ addiu  $t7, $s1, 0x2
/* 0534 */ addiu  $t6, $s1, 0x1
/* 0538 */ addiu  $s1, $s1, 0x3
/* 053C */ sb     $s1, 0x21($v0)
/* 0540 */ addiu  $t5, $s1, 0x2
/* 0544 */ addiu  $t9, $s1, 0x1
/* 0548 */ addiu  $s1, $s1, 0x3
/* 054C */ sb     $t4, 0x3($v0)
/* 0550 */ sb     $t8, 0x2($v0)
/* 0554 */ addiu  $t8, $s1, 0x2
/* 0558 */ addiu  $t4, $s1, 0x1
/* 055C */ sb     $s1, 0x31($v0)
/* 0560 */ addiu  $s4, $s4, 0x4
/* 0564 */ addiu  $s1, $s1, 0x3
/* 0568 */ sb     $t4, 0x33($v0)
/* 056C */ sb     $t8, 0x32($v0)
/* 0570 */ sb     $t9, 0x23($v0)
/* 0574 */ sb     $t5, 0x22($v0)
/* 0578 */ sb     $t6, 0x13($v0)
/* 057C */ sb     $t7, 0x12($v0)
/* 0580 */ bne    $s4, $v1, .L51C
/* 0584 */ addiu  $v0, $v0, 0x40
/* 0588 */ lw     $a3, 0x0($a0)
/* 058C */ addiu  $a1, $a1, 0x1
/* 0590 */ slti   $at, $a1, 0x2
/* 0594 */ lw     $t7, 0x1C($a3)
/* 0598 */ subu   $t6, $t1, $t7
/* 059C */ bnez   $at, .L4F0
/* 05A0 */ sw     $t6, 0x1C($a3)
/* 05A4 */ lui    $at, 0x41C8
/* 05A8 */ mtc1   $at, $f28
/* 05AC */ lui    $at, 0x41A0
/* 05B0 */ mtc1   $at, $f26
/* 05B4 */ lui    $at, 0xC1C8
/* 05B8 */ mtc1   $at, $f24
/* 05BC */ lw     $a2, GOT_bss($gp)
/* 05C0 */ lui    $at, 0xC1A0
/* 05C4 */ lw     $s2, GOT_bss($gp)
/* 05C8 */ mtc1   $at, $f22
/* 05CC */ lui    $at, 0x44FA
/* 05D0 */ addiu  $a2, $a2, %lo(bss_14)
/* 05D4 */ mtc1   $at, $f20
/* 05D8 */ or     $s1, $zero, $zero
/* 05DC */ swc1   $f30, 0x1B0($sp)
/* 05E0 */ swc1   $f30, 0x1B4($sp)
/* 05E4 */ swc1   $f30, 0x1B8($sp)
/* 05E8 */ sw     $a2, 0x78($sp)
/* 05EC */ addiu  $s2, $s2, %lo(bss_8)
.L5F0:
/* 05F0 */ lw     $t9, GOT_vec3fRotate($gp)
/* 05F4 */ lh     $t5, 0x20($s2)
/* 05F8 */ lw     $a1, 0x78($sp)
/* 05FC */ sh     $zero, 0x1A8($sp)
/* 0600 */ sh     $zero, 0x1A6($sp)
/* 0604 */ or     $a0, $s5, $zero
/* 0608 */ or     $s4, $zero, $zero
/* 060C */ jalr   $t9
/* 0610 */ sh     $t5, 0x1A4($sp)
/* 0614 */ lh     $t9, 0x24($s2)
/* 0618 */ lw     $gp, 0x64($sp)
/* 061C */ lw     $t8, 0x1C4($sp)
/* 0620 */ blez   $t9, .L890
/* 0624 */ sll    $t4, $s1, 4
/* 0628 */ addu   $s0, $t8, $t4
.L62C:
/* 062C */ lw     $t6, GOT_bss($gp)
/* 0630 */ lw     $t7, 0x78($sp)
/* 0634 */ sll    $t5, $s7, 1
/* 0638 */ addiu  $t6, $t6, %lo(bss_DC)
/* 063C */ sltu   $at, $t7, $t6
/* 0640 */ beqz   $at, .L690
/* 0644 */ addiu  $t9, $sp, 0x84
/* 0648 */ addu   $v1, $t5, $t9
/* 064C */ lh     $t4, 0x0($v1)
/* 0650 */ lh     $v0, 0x26($s2)
/* 0654 */ lh     $t8, 0x1C($s2)
/* 0658 */ lh     $t5, 0x1E($s2)
/* 065C */ multu  $v0, $t4
/* 0660 */ addiu  $s7, $s7, 0x2
/* 0664 */ mflo   $t7
/* 0668 */ addu   $t6, $t8, $t7
/* 066C */ sh     $t6, 0x1A8($sp)
/* 0670 */ lh     $t9, 0x2($v1)
/* 0674 */ lh     $t7, 0x20($s2)
/* 0678 */ multu  $v0, $t9
/* 067C */ sh     $t7, 0x1A4($sp)
/* 0680 */ mflo   $t4
/* 0684 */ addu   $t8, $t5, $t4
/* 0688 */ b      .L6FC
/* 068C */ sh     $t8, 0x1A6($sp)
.L690:
/* 0690 */ lw     $t9, GOT_mathRnd($gp)
/* 0694 */ or     $a0, $zero, $zero
/* 0698 */ addiu  $a1, $zero, 0x14
/* 069C */ jalr   $t9
/* 06A0 */ nop
/* 06A4 */ lh     $t9, 0x26($s2)
/* 06A8 */ lw     $gp, 0x64($sp)
/* 06AC */ lh     $t6, 0x1C($s2)
/* 06B0 */ multu  $t9, $v0
/* 06B4 */ lw     $t9, GOT_mathRnd($gp)
/* 06B8 */ or     $a0, $zero, $zero
/* 06BC */ addiu  $a1, $zero, 0x28
/* 06C0 */ mflo   $t5
/* 06C4 */ addu   $t4, $t6, $t5
/* 06C8 */ jalr   $t9
/* 06CC */ sh     $t4, 0x1A8($sp)
/* 06D0 */ lh     $t8, 0x26($s2)
/* 06D4 */ addiu  $t7, $zero, 0x14
/* 06D8 */ subu   $t9, $t7, $v0
/* 06DC */ multu  $t8, $t9
/* 06E0 */ lh     $t5, 0x1E($s2)
/* 06E4 */ lh     $t7, 0x20($s2)
/* 06E8 */ lw     $gp, 0x64($sp)
/* 06EC */ sh     $t7, 0x1A4($sp)
/* 06F0 */ mflo   $t6
/* 06F4 */ addu   $t4, $t5, $t6
/* 06F8 */ sh     $t4, 0x1A6($sp)
.L6FC:
/* 06FC */ lwc1   $f0, 0x18($s2)
/* 0700 */ lw     $t9, GOT_vec3fRotate($gp)
/* 0704 */ swc1   $f20, 0x1CC($sp)
/* 0708 */ mul.s  $f4, $f0, $f22
/* 070C */ or     $a0, $s5, $zero
/* 0710 */ or     $a1, $s6, $zero
/* 0714 */ mul.s  $f6, $f0, $f24
/* 0718 */ swc1   $f4, 0x1C8($sp)
/* 071C */ jalr   $t9
/* 0720 */ swc1   $f6, 0x1D0($sp)
/* 0724 */ lwc1   $f8, 0x1C8($sp)
/* 0728 */ lw     $gp, 0x64($sp)
/* 072C */ or     $a0, $s5, $zero
/* 0730 */ trunc.w.s $f10, $f8
/* 0734 */ or     $a1, $s6, $zero
/* 0738 */ mfc1   $t9, $f10
/* 073C */ nop
/* 0740 */ sh     $t9, 0x0($s0)
/* 0744 */ lwc1   $f16, 0x1CC($sp)
/* 0748 */ trunc.w.s $f18, $f16
/* 074C */ mfc1   $t6, $f18
/* 0750 */ nop
/* 0754 */ sh     $t6, 0x2($s0)
/* 0758 */ lwc1   $f4, 0x1D0($sp)
/* 075C */ sb     $s3, 0xC($s0)
/* 0760 */ sb     $s3, 0xD($s0)
/* 0764 */ trunc.w.s $f6, $f4
/* 0768 */ sb     $s3, 0xE($s0)
/* 076C */ sb     $s3, 0xF($s0)
/* 0770 */ sh     $zero, 0x8($s0)
/* 0774 */ mfc1   $t7, $f6
/* 0778 */ sh     $zero, 0xA($s0)
/* 077C */ sh     $t7, 0x4($s0)
/* 0780 */ lwc1   $f8, 0x18($s2)
/* 0784 */ lw     $t9, GOT_vec3fRotate($gp)
/* 0788 */ swc1   $f20, 0x1CC($sp)
/* 078C */ mul.s  $f10, $f8, $f26
/* 0790 */ swc1   $f30, 0x1D0($sp)
/* 0794 */ jalr   $t9
/* 0798 */ swc1   $f10, 0x1C8($sp)
/* 079C */ lwc1   $f16, 0x1C8($sp)
/* 07A0 */ lw     $gp, 0x64($sp)
/* 07A4 */ addiu  $t8, $zero, 0xE0
/* 07A8 */ trunc.w.s $f18, $f16
/* 07AC */ or     $a0, $s5, $zero
/* 07B0 */ or     $a1, $s6, $zero
/* 07B4 */ mfc1   $t9, $f18
/* 07B8 */ nop
/* 07BC */ sh     $t9, 0x10($s0)
/* 07C0 */ lwc1   $f4, 0x1CC($sp)
/* 07C4 */ trunc.w.s $f6, $f4
/* 07C8 */ mfc1   $t6, $f6
/* 07CC */ nop
/* 07D0 */ sh     $t6, 0x12($s0)
/* 07D4 */ lwc1   $f8, 0x1D0($sp)
/* 07D8 */ sb     $s3, 0x1C($s0)
/* 07DC */ sb     $s3, 0x1D($s0)
/* 07E0 */ trunc.w.s $f10, $f8
/* 07E4 */ sb     $s3, 0x1E($s0)
/* 07E8 */ sb     $s3, 0x1F($s0)
/* 07EC */ sh     $t8, 0x18($s0)
/* 07F0 */ mfc1   $t7, $f10
/* 07F4 */ sh     $fp, 0x1A($s0)
/* 07F8 */ sh     $t7, 0x14($s0)
/* 07FC */ lwc1   $f0, 0x18($s2)
/* 0800 */ lw     $t9, GOT_vec3fRotate($gp)
/* 0804 */ swc1   $f20, 0x1CC($sp)
/* 0808 */ mul.s  $f16, $f0, $f22
/* 080C */ nop
/* 0810 */ mul.s  $f18, $f0, $f28
/* 0814 */ swc1   $f16, 0x1C8($sp)
/* 0818 */ jalr   $t9
/* 081C */ swc1   $f18, 0x1D0($sp)
/* 0820 */ lwc1   $f4, 0x1C8($sp)
/* 0824 */ lw     $gp, 0x64($sp)
/* 0828 */ addiu  $s4, $s4, 0x1
/* 082C */ trunc.w.s $f6, $f4
/* 0830 */ addiu  $s1, $s1, 0x3
/* 0834 */ addiu  $s0, $s0, 0x30
/* 0838 */ mfc1   $t5, $f6
/* 083C */ nop
/* 0840 */ sh     $t5, -0x10($s0)
/* 0844 */ lwc1   $f8, 0x1CC($sp)
/* 0848 */ trunc.w.s $f10, $f8
/* 084C */ mfc1   $t4, $f10
/* 0850 */ nop
/* 0854 */ sh     $t4, -0xE($s0)
/* 0858 */ lwc1   $f16, 0x1D0($sp)
/* 085C */ sb     $s3, -0x4($s0)
/* 0860 */ sb     $s3, -0x3($s0)
/* 0864 */ trunc.w.s $f18, $f16
/* 0868 */ sb     $s3, -0x2($s0)
/* 086C */ sb     $s3, -0x1($s0)
/* 0870 */ sh     $fp, -0x8($s0)
/* 0874 */ mfc1   $t8, $f18
/* 0878 */ sh     $zero, -0x6($s0)
/* 087C */ sh     $t8, -0xC($s0)
/* 0880 */ lh     $t9, 0x24($s2)
/* 0884 */ slt    $at, $s4, $t9
/* 0888 */ bnez   $at, .L62C
/* 088C */ nop
.L890:
/* 0890 */ lw     $t5, 0x78($sp)
/* 0894 */ lw     $t4, GOT_bss($gp)
/* 0898 */ addiu  $s2, $s2, 0x28
/* 089C */ addiu  $t6, $t5, 0x28
/* 08A0 */ addiu  $t4, $t4, 0x17C
/* 08A4 */ sltu   $at, $t6, $t4
/* 08A8 */ bnez   $at, .L5F0
/* 08AC */ sw     $t6, 0x78($sp)
/* 08B0 */ lw     $v0, GOT_bss($gp)
/* 08B4 */ lw     $t2, GOT_data($gp)
/* 08B8 */ addiu  $t1, $zero, 0x1
/* 08BC */ addiu  $v0, $v0, %lo(bss_0)
/* 08C0 */ lw     $a3, 0x0($v0)
/* 08C4 */ addiu  $t2, $t2, %lo(data_0)
/* 08C8 */ addiu  $t0, $zero, 0x3
/* 08CC */ lw     $t7, 0x18($a3)
/* 08D0 */ or     $a1, $zero, $zero
/* 08D4 */ addiu  $a2, $zero, 0x2
/* 08D8 */ subu   $t8, $t1, $t7
/* 08DC */ sw     $t8, 0x18($a3)
/* 08E0 */ lw     $t4, 0x0($t2)
/* 08E4 */ lw     $a3, 0x0($v0)
/* 08E8 */ lw     $a0, 0x1C0($sp)
/* 08EC */ multu  $t4, $t0
/* 08F0 */ lw     $t9, 0x18($a3)
/* 08F4 */ sll    $t5, $t9, 2
/* 08F8 */ addu   $t6, $a3, $t5
/* 08FC */ lw     $v1, 0x0($t6)
/* 0900 */ mflo   $t7
/* 0904 */ blezl  $t7, .L9D8
/* 0908 */ lw     $ra, 0x6C($sp)
.L90C:
/* 090C */ div    $zero, $a1, $t0
/* 0910 */ lh     $t8, 0x0($a0)
/* 0914 */ mfhi   $v0
/* 0918 */ sh     $t8, 0x0($v1)
/* 091C */ lh     $t9, 0x2($a0)
/* 0920 */ sh     $t9, 0x2($v1)
/* 0924 */ lh     $t5, 0x4($a0)
/* 0928 */ sh     $t5, 0x4($v1)
/* 092C */ lbu    $t6, 0xC($a0)
/* 0930 */ sb     $t6, 0xC($v1)
/* 0934 */ lbu    $t4, 0xD($a0)
/* 0938 */ sb     $t4, 0xD($v1)
/* 093C */ lbu    $t7, 0xE($a0)
/* 0940 */ sb     $t7, 0xE($v1)
/* 0944 */ lbu    $t8, 0xF($a0)
/* 0948 */ sb     $t8, 0xF($v1)
/* 094C */ bnez   $t0, .L958
/* 0950 */ nop
/* 0954 */ break  7
.L958:
/* 0958 */ addiu  $at, $zero, -0x1
/* 095C */ bne    $t0, $at, .L970
/* 0960 */ lui    $at, 0x8000
/* 0964 */ bne    $a1, $at, .L970
/* 0968 */ nop
/* 096C */ break  6
.L970:
/* 0970 */ bnez   $v0, .L984
/* 0974 */ nop
/* 0978 */ sh     $zero, 0x8($v1)
/* 097C */ b      .L9AC
/* 0980 */ sh     $zero, 0xA($v1)
.L984:
/* 0984 */ bne    $v0, $t1, .L99C
/* 0988 */ nop
/* 098C */ addiu  $t9, $zero, 0xE0
/* 0990 */ sh     $t9, 0x8($v1)
/* 0994 */ b      .L9AC
/* 0998 */ sh     $fp, 0xA($v1)
.L99C:
/* 099C */ bnel   $v0, $a2, .L9B0
/* 09A0 */ lw     $t5, 0x0($t2)
/* 09A4 */ sh     $fp, 0x8($v1)
/* 09A8 */ sh     $zero, 0xA($v1)
.L9AC:
/* 09AC */ lw     $t5, 0x0($t2)
.L9B0:
/* 09B0 */ addiu  $a1, $a1, 0x1
/* 09B4 */ addiu  $v1, $v1, 0x10
/* 09B8 */ multu  $t5, $t0
/* 09BC */ addiu  $a0, $a0, 0x10
/* 09C0 */ mflo   $t6
/* 09C4 */ slt    $at, $a1, $t6
/* 09C8 */ bnez   $at, .L90C
/* 09CC */ nop
/* 09D0 */ sw     $a0, 0x1C0($sp)
.L9D4:
/* 09D4 */ lw     $ra, 0x6C($sp)
.L9D8:
/* 09D8 */ ldc1   $f20, 0x10($sp)
/* 09DC */ ldc1   $f22, 0x18($sp)
/* 09E0 */ ldc1   $f24, 0x20($sp)
/* 09E4 */ ldc1   $f26, 0x28($sp)
/* 09E8 */ ldc1   $f28, 0x30($sp)
/* 09EC */ ldc1   $f30, 0x38($sp)
/* 09F0 */ lw     $s0, 0x44($sp)
/* 09F4 */ lw     $s1, 0x48($sp)
/* 09F8 */ lw     $s2, 0x4C($sp)
/* 09FC */ lw     $s3, 0x50($sp)
/* 0A00 */ lw     $s4, 0x54($sp)
/* 0A04 */ lw     $s5, 0x58($sp)
/* 0A08 */ lw     $s6, 0x5C($sp)
/* 0A0C */ lw     $s7, 0x60($sp)
/* 0A10 */ lw     $fp, 0x68($sp)
/* 0A14 */ jr     $ra
/* 0A18 */ addiu  $sp, $sp, 0x1E8

# Draws the stars, fading with the time of day.
# export 1
glabel newstarsDraw
/* 0A1C */ lui    $gp, 0x0
/* 0A20 */ ori    $gp, $gp, 0x0
/* 0A24 */ nop
/* 0A28 */ addiu  $sp, $sp, -0x1E8
/* 0A2C */ sw     $s3, 0x30($sp)
/* 0A30 */ mtc1   $zero, $f0
/* 0A34 */ or     $s3, $a0, $zero
/* 0A38 */ sw     $ra, 0x4C($sp)
/* 0A3C */ sw     $fp, 0x48($sp)
/* 0A40 */ sw     $gp, 0x44($sp)
/* 0A44 */ sw     $s7, 0x40($sp)
/* 0A48 */ sw     $s6, 0x3C($sp)
/* 0A4C */ sw     $s5, 0x38($sp)
/* 0A50 */ sw     $s4, 0x34($sp)
/* 0A54 */ sw     $s2, 0x2C($sp)
/* 0A58 */ sw     $s1, 0x28($sp)
/* 0A5C */ sw     $s0, 0x24($sp)
/* 0A60 */ lw     $t7, GOT_gDLL_newday($gp)
/* 0A64 */ addiu  $t6, $zero, 0x1
/* 0A68 */ sw     $t6, 0x1DC($sp)
/* 0A6C */ lw     $t7, 0x0($t7)
/* 0A70 */ swc1   $f0, 0xA8($sp)
/* 0A74 */ swc1   $f0, 0x88($sp)
/* 0A78 */ lw     $t8, 0x0($t7)
/* 0A7C */ addiu  $a0, $sp, 0x88
/* 0A80 */ lw     $t9, 0x24($t8)  # gDLL_newday[8]
/* 0A84 */ jalr   $t9
/* 0A88 */ nop
/* 0A8C */ mtc1   $zero, $f0
/* 0A90 */ beqz   $v0, .LAE0
/* 0A94 */ lw     $gp, 0x44($sp)
/* 0A98 */ lui    $at, 0x457A
/* 0A9C */ mtc1   $at, $f12
/* 0AA0 */ lwc1   $f2, 0x88($sp)
/* 0AA4 */ lui    $at, 0x437F
/* 0AA8 */ c.lt.s $f12, $f2
/* 0AAC */ nop
/* 0AB0 */ bc1fl  .LAC8
/* 0AB4 */ div.s  $f4, $f2, $f12
/* 0AB8 */ mtc1   $at, $f2
/* 0ABC */ b      .LB28
/* 0AC0 */ swc1   $f2, 0x88($sp)
/* 0AC4 */ div.s  $f4, $f2, $f12
.LAC8:
/* 0AC8 */ lui    $at, 0x437F
/* 0ACC */ mtc1   $at, $f14
/* 0AD0 */ nop
/* 0AD4 */ mul.s  $f2, $f4, $f14
/* 0AD8 */ b      .LB28
/* 0ADC */ swc1   $f2, 0x88($sp)
.LAE0:
/* 0AE0 */ lw     $at, GOT_ro($gp)
/* 0AE4 */ lwc1   $f2, 0x88($sp)
/* 0AE8 */ lwc1   $f12, %lo(ro_68)($at)
/* 0AEC */ c.lt.s $f12, $f2
/* 0AF0 */ nop
/* 0AF4 */ bc1tl  .L10EC
/* 0AF8 */ lw     $ra, 0x4C($sp)
/* 0AFC */ c.eq.s $f2, $f0
/* 0B00 */ nop
/* 0B04 */ bc1tl  .L10EC
/* 0B08 */ lw     $ra, 0x4C($sp)
/* 0B0C */ div.s  $f6, $f2, $f12
/* 0B10 */ lui    $at, 0x437F
/* 0B14 */ mtc1   $at, $f14
/* 0B18 */ nop
/* 0B1C */ mul.s  $f8, $f6, $f14
/* 0B20 */ sub.s  $f2, $f14, $f8
/* 0B24 */ swc1   $f2, 0x88($sp)
.LB28:
/* 0B28 */ lw     $t9, GOT_camGetView($gp)
/* 0B2C */ jalr   $t9
/* 0B30 */ nop
/* 0B34 */ mtc1   $zero, $f0
/* 0B38 */ lui    $at, 0x3F80
/* 0B3C */ mtc1   $at, $f2
/* 0B40 */ lw     $gp, 0x44($sp)
/* 0B44 */ sh     $zero, 0x90($sp)
/* 0B48 */ sh     $zero, 0x8E($sp)
/* 0B4C */ swc1   $f0, 0xB8($sp)
/* 0B50 */ swc1   $f0, 0xBC($sp)
/* 0B54 */ swc1   $f0, 0xAC($sp)
/* 0B58 */ swc1   $f0, 0xB0($sp)
/* 0B5C */ swc1   $f0, 0x98($sp)
/* 0B60 */ swc1   $f0, 0x9C($sp)
/* 0B64 */ swc1   $f0, 0xA0($sp)
/* 0B68 */ swc1   $f2, 0xC0($sp)
/* 0B6C */ swc1   $f2, 0xB4($sp)
/* 0B70 */ lh     $t2, 0x0($v0)
/* 0B74 */ lw     $t9, GOT_vec3fRotate($gp)
/* 0B78 */ addiu  $t3, $zero, 0x4000
/* 0B7C */ subu   $t4, $t3, $t2
/* 0B80 */ or     $s1, $v0, $zero
/* 0B84 */ sh     $t4, 0x8C($sp)
/* 0B88 */ addiu  $a0, $sp, 0x8C
/* 0B8C */ jalr   $t9
/* 0B90 */ addiu  $a1, $sp, 0xB8
/* 0B94 */ lw     $gp, 0x44($sp)
/* 0B98 */ addiu  $a0, $sp, 0xB8
/* 0B9C */ addiu  $a1, $sp, 0xAC
/* 0BA0 */ lw     $t9, GOT_text($gp)
/* 0BA4 */ addiu  $a2, $sp, 0xA8
/* 0BA8 */ addiu  $t9, $t9, %lo(newstarsAngle)
/* 0BAC */ jalr   $t9
/* 0BB0 */ nop
/* 0BB4 */ lw     $gp, 0x44($sp)
/* 0BB8 */ mtc1   $zero, $f0
/* 0BBC */ addiu  $t6, $zero, 0x1
/* 0BC0 */ lw     $a1, GOT_bss($gp)
/* 0BC4 */ trunc.w.s $f10, $f0
/* 0BC8 */ addiu  $v1, $sp, 0xD0
/* 0BCC */ addiu  $a1, $a1, %lo(bss_0)
/* 0BD0 */ lw     $a3, 0x0($a1)
/* 0BD4 */ addiu  $v0, $sp, 0x110
/* 0BD8 */ lw     $t5, 0x20($a3)
/* 0BDC */ subu   $t7, $t6, $t5
/* 0BE0 */ sw     $t7, 0x20($a3)
/* 0BE4 */ lw     $a3, 0x0($a1)
/* 0BE8 */ mfc1   $t6, $f10
/* 0BEC */ lw     $t8, 0x20($a3)
/* 0BF0 */ negu   $s0, $t6
/* 0BF4 */ sll    $t5, $s0, 16
/* 0BF8 */ sll    $t9, $t8, 2
/* 0BFC */ addu   $t3, $a3, $t9
/* 0C00 */ lw     $s4, 0x10($t3)
.LC04:
/* 0C04 */ addiu  $v1, $v1, 0x4
/* 0C08 */ sltu   $at, $v1, $v0
/* 0C0C */ bnez   $at, .LC04
/* 0C10 */ swc1   $f0, -0x4($v1)
/* 0C14 */ lui    $at, 0x3F80
/* 0C18 */ mtc1   $at, $f2
/* 0C1C */ lw     $t9, GOT_sinCosF_B($gp)
/* 0C20 */ sra    $s0, $t5, 16
/* 0C24 */ sll    $a0, $s0, 16
/* 0C28 */ sra    $t8, $a0, 16
/* 0C2C */ or     $a0, $t8, $zero
/* 0C30 */ swc1   $f2, 0xE4($sp)
/* 0C34 */ jalr   $t9
/* 0C38 */ swc1   $f2, 0x10C($sp)
/* 0C3C */ lw     $gp, 0x44($sp)
/* 0C40 */ sll    $a0, $s0, 16
/* 0C44 */ sra    $t9, $a0, 16
/* 0C48 */ or     $a0, $t9, $zero
/* 0C4C */ lw     $t9, GOT_sinCosF_A($gp)
/* 0C50 */ swc1   $f0, 0xD0($sp)
/* 0C54 */ jalr   $t9
/* 0C58 */ nop
/* 0C5C */ lw     $gp, 0x44($sp)
/* 0C60 */ sll    $a0, $s0, 16
/* 0C64 */ sra    $t3, $a0, 16
/* 0C68 */ lw     $t9, GOT_sinCosF_A($gp)
/* 0C6C */ swc1   $f0, 0xD8($sp)
/* 0C70 */ or     $a0, $t3, $zero
/* 0C74 */ jalr   $t9
/* 0C78 */ nop
/* 0C7C */ lw     $gp, 0x44($sp)
/* 0C80 */ sll    $a0, $s0, 16
/* 0C84 */ neg.s  $f16, $f0
/* 0C88 */ lw     $t9, GOT_sinCosF_B($gp)
/* 0C8C */ sra    $t2, $a0, 16
/* 0C90 */ swc1   $f16, 0xF0($sp)
/* 0C94 */ jalr   $t9
/* 0C98 */ or     $a0, $t2, $zero
/* 0C9C */ lw     $gp, 0x44($sp)
/* 0CA0 */ swc1   $f0, 0xF8($sp)
/* 0CA4 */ lwc1   $f18, 0xC($s1)
/* 0CA8 */ lw     $at, GOT_D_80092A70($gp)
/* 0CAC */ lw     $t9, GOT_func_800038BC($gp)
/* 0CB0 */ lwc1   $f4, 0x0($at)
/* 0CB4 */ lw     $at, GOT_D_80092A74($gp)
/* 0CB8 */ sub.s  $f6, $f18, $f4
/* 0CBC */ lwc1   $f16, 0x0($at)
/* 0CC0 */ swc1   $f6, 0x100($sp)
/* 0CC4 */ lwc1   $f8, 0x10($s1)
/* 0CC8 */ swc1   $f8, 0x104($sp)
/* 0CCC */ lwc1   $f10, 0x14($s1)
/* 0CD0 */ sub.s  $f18, $f10, $f16
/* 0CD4 */ jalr   $t9
/* 0CD8 */ swc1   $f18, 0x108($sp)
/* 0CDC */ lw     $gp, 0x44($sp)
/* 0CE0 */ or     $s1, $v0, $zero
/* 0CE4 */ lw     $t9, GOT_func_800038CC($gp)
/* 0CE8 */ jalr   $t9
/* 0CEC */ nop
/* 0CF0 */ lw     $gp, 0x44($sp)
/* 0CF4 */ addiu  $s2, $sp, 0x194
/* 0CF8 */ or     $s0, $v0, $zero
/* 0CFC */ lw     $t9, GOT_guMtxL2F($gp)
/* 0D00 */ or     $a0, $s2, $zero
/* 0D04 */ or     $a1, $s1, $zero
/* 0D08 */ jalr   $t9
/* 0D0C */ nop
/* 0D10 */ lw     $gp, 0x44($sp)
/* 0D14 */ addiu  $s1, $sp, 0x150
/* 0D18 */ or     $a2, $s1, $zero
/* 0D1C */ lw     $t9, GOT_mtxfMul($gp)
/* 0D20 */ or     $a0, $s0, $zero
/* 0D24 */ or     $a1, $s2, $zero
/* 0D28 */ jalr   $t9
/* 0D2C */ nop
/* 0D30 */ lw     $gp, 0x44($sp)
/* 0D34 */ addiu  $s0, $sp, 0x110
/* 0D38 */ or     $a2, $s0, $zero
/* 0D3C */ lw     $t9, GOT_mtxfMul($gp)
/* 0D40 */ addiu  $a0, $sp, 0xD0
/* 0D44 */ or     $a1, $s1, $zero
/* 0D48 */ jalr   $t9
/* 0D4C */ nop
/* 0D50 */ lw     $gp, 0x44($sp)
/* 0D54 */ or     $a0, $s0, $zero
/* 0D58 */ or     $a1, $s4, $zero
/* 0D5C */ lw     $t9, GOT_mtxfToMtx($gp)
/* 0D60 */ jalr   $t9
/* 0D64 */ nop
/* 0D68 */ lw     $gp, 0x44($sp)
/* 0D6C */ lui    $s6, 0x8000
/* 0D70 */ lui    $t6, 0xDC38
/* 0D74 */ lw     $t1, GOT_data($gp)
/* 0D78 */ addiu  $t1, $t1, %lo(data_8)
/* 0D7C */ lw     $v0, 0x0($s3)
/* 0D80 */ ori    $t6, $t6, 0xE
/* 0D84 */ addu   $t5, $s4, $s6
/* 0D88 */ addiu  $t4, $v0, 0x8
/* 0D8C */ sw     $t4, 0x0($s3)
/* 0D90 */ sw     $t5, 0x4($v0)
/* 0D94 */ sw     $t6, 0x0($v0)
/* 0D98 */ lw     $v0, 0x0($s3)
/* 0D9C */ lui    $t8, 0xDB0C
/* 0DA0 */ lui    $t9, 0x1
/* 0DA4 */ addiu  $t7, $v0, 0x8
/* 0DA8 */ sw     $t7, 0x0($s3)
/* 0DAC */ sw     $t9, 0x4($v0)
/* 0DB0 */ sw     $t8, 0x0($v0)
/* 0DB4 */ lw     $a3, GOT_bss($gp)
/* 0DB8 */ lw     $t9, 0x0($t1)
/* 0DBC */ lw     $a2, GOT_data($gp)
/* 0DC0 */ lw     $a3, %lo(bss_0)($a3)
/* 0DC4 */ or     $s2, $zero, $zero
/* 0DC8 */ addiu  $a1, $sp, 0x7C
/* 0DCC */ lw     $t3, 0x1C($a3)
/* 0DD0 */ addiu  $a2, $a2, %lo(data_12C)
/* 0DD4 */ sll    $t2, $t3, 2
/* 0DD8 */ addu   $t4, $a3, $t2
/* 0DDC */ lw     $t6, 0x8($t4)
/* 0DE0 */ sw     $t6, 0x1D4($sp)
/* 0DE4 */ lw     $t5, 0x18($a3)
/* 0DE8 */ sll    $t7, $t5, 2
/* 0DEC */ addu   $t8, $a3, $t7
/* 0DF0 */ lw     $s5, 0x0($t8)
/* 0DF4 */ sh     $zero, 0xE($t9)
/* 0DF8 */ lw     $t9, GOT_texAnimate($gp)
/* 0DFC */ lw     $a0, 0x0($t1)
/* 0E00 */ jalr   $t9
/* 0E04 */ nop
/* 0E08 */ lw     $gp, 0x44($sp)
/* 0E0C */ lui    $fp, 0x101
/* 0E10 */ ori    $fp, $fp, 0x8030
/* 0E14 */ lw     $t3, GOT_bss($gp)
/* 0E18 */ lw     $t2, GOT_bss($gp)
/* 0E1C */ addiu  $s7, $zero, 0x3
/* 0E20 */ addiu  $t3, $t3, %lo(bss_8)
/* 0E24 */ addiu  $t2, $t2, %lo(bss_14)
/* 0E28 */ sw     $t2, 0x58($sp)
/* 0E2C */ sw     $t3, 0x5C($sp)
.LE30:
/* 0E30 */ lw     $t9, GOT_text($gp)
/* 0E34 */ addiu  $a0, $sp, 0xB8
/* 0E38 */ lw     $a1, 0x58($sp)
/* 0E3C */ addiu  $t9, $t9, %lo(newstarsAngle)
/* 0E40 */ jalr   $t9
/* 0E44 */ addiu  $a2, $sp, 0xA8
/* 0E48 */ lui    $at, 0x3F00
/* 0E4C */ mtc1   $at, $f4
/* 0E50 */ lwc1   $f6, 0xA8($sp)
/* 0E54 */ lw     $gp, 0x44($sp)
/* 0E58 */ lw     $t4, 0x1DC($sp)
/* 0E5C */ c.lt.s $f4, $f6
/* 0E60 */ lw     $t6, 0x5C($sp)
/* 0E64 */ bc1fl  .L1084
/* 0E68 */ lh     $t7, 0x24($t6)
/* 0E6C */ beqz   $t4, .LEB0
/* 0E70 */ or     $a0, $s3, $zero
/* 0E74 */ lw     $t6, GOT_data($gp)
/* 0E78 */ lw     $t9, GOT_texSetup($gp)
/* 0E7C */ lw     $a1, GOT_data($gp)
/* 0E80 */ lw     $t6, %lo(data_12C)($t6)
/* 0E84 */ addiu  $t7, $zero, 0x1
/* 0E88 */ sw     $t7, 0x18($sp)
/* 0E8C */ sll    $t5, $t6, 8
/* 0E90 */ sw     $t5, 0x10($sp)
/* 0E94 */ or     $a2, $zero, $zero
/* 0E98 */ lui    $a3, 0x8000
/* 0E9C */ sw     $zero, 0x14($sp)
/* 0EA0 */ sw     $zero, 0x1DC($sp)
/* 0EA4 */ jalr   $t9
/* 0EA8 */ lw     $a1, %lo(data_8)($a1)
/* 0EAC */ lw     $gp, 0x44($sp)
.LEB0:
/* 0EB0 */ lw     $t8, 0x5C($sp)
/* 0EB4 */ lw     $s4, 0x1D4($sp)
/* 0EB8 */ lh     $s0, 0x24($t8)
/* 0EBC */ addiu  $s4, $s4, 0x10
/* 0EC0 */ beqz   $s0, .L1094
/* 0EC4 */ slti   $at, $s0, 0x9
.LEC8:
/* 0EC8 */ bnez   $at, .LFAC
/* 0ECC */ nop
/* 0ED0 */ bgez   $s0, .LEE4
/* 0ED4 */ andi   $t9, $s0, 0x3
/* 0ED8 */ beqz   $t9, .LEE4
/* 0EDC */ nop
/* 0EE0 */ addiu  $t9, $t9, -0x4
.LEE4:
/* 0EE4 */ beqz   $t9, .LF48
/* 0EE8 */ or     $a0, $s3, $zero
/* 0EEC */ lw     $t9, GOT_mathRnd($gp)
/* 0EF0 */ or     $a0, $zero, $zero
/* 0EF4 */ addiu  $a1, $zero, 0xFF
/* 0EF8 */ jalr   $t9
/* 0EFC */ nop
/* 0F00 */ lwc1   $f2, 0x88($sp)
/* 0F04 */ lw     $gp, 0x44($sp)
/* 0F08 */ or     $a0, $s3, $zero
/* 0F0C */ trunc.w.s $f8, $f2
/* 0F10 */ lw     $t9, GOT_dlSetPrimColour($gp)
/* 0F14 */ addiu  $a1, $zero, 0xFF
/* 0F18 */ addiu  $a2, $zero, 0xFF
/* 0F1C */ mfc1   $t2, $f8
/* 0F20 */ addiu  $a3, $zero, 0xFF
/* 0F24 */ sll    $t4, $t2, 16
/* 0F28 */ sra    $t6, $t4, 16
/* 0F2C */ multu  $v0, $t6
/* 0F30 */ mflo   $t5
/* 0F34 */ sra    $t7, $t5, 8
/* 0F38 */ jalr   $t9
/* 0F3C */ sw     $t7, 0x10($sp)
/* 0F40 */ b      .LF68
/* 0F44 */ lw     $gp, 0x44($sp)
.LF48:
/* 0F48 */ lw     $t9, GOT_dlSetPrimColour($gp)
/* 0F4C */ addiu  $t8, $zero, 0x9B
/* 0F50 */ sw     $t8, 0x10($sp)
/* 0F54 */ addiu  $a1, $zero, 0xFF
/* 0F58 */ addiu  $a2, $zero, 0xFF
/* 0F5C */ jalr   $t9
/* 0F60 */ addiu  $a3, $zero, 0xFF
/* 0F64 */ lw     $gp, 0x44($sp)
.LF68:
/* 0F68 */ lw     $v0, 0x0($s3)
/* 0F6C */ sll    $t3, $s2, 4
/* 0F70 */ addu   $t2, $t3, $s5
/* 0F74 */ addiu  $t9, $v0, 0x8
/* 0F78 */ sw     $t9, 0x0($s3)
/* 0F7C */ addu   $t4, $t2, $s6
/* 0F80 */ sw     $t4, 0x4($v0)
/* 0F84 */ sw     $fp, 0x0($v0)
/* 0F88 */ lw     $t9, GOT_dlTriangles($gp)
/* 0F8C */ or     $a0, $s3, $zero
/* 0F90 */ or     $a1, $s4, $zero
/* 0F94 */ jalr   $t9
/* 0F98 */ addiu  $a2, $zero, 0x8
/* 0F9C */ lw     $gp, 0x44($sp)
/* 0FA0 */ addiu  $s2, $s2, 0x18
/* 0FA4 */ b      .L1070
/* 0FA8 */ addiu  $s0, $s0, -0x8
.LFAC:
/* 0FAC */ lw     $t9, GOT_mathRnd($gp)
/* 0FB0 */ or     $a0, $zero, $zero
/* 0FB4 */ addiu  $a1, $zero, 0xFF
/* 0FB8 */ jalr   $t9
/* 0FBC */ nop
/* 0FC0 */ lwc1   $f2, 0x88($sp)
/* 0FC4 */ lw     $gp, 0x44($sp)
/* 0FC8 */ or     $a0, $s3, $zero
/* 0FCC */ trunc.w.s $f10, $f2
/* 0FD0 */ addiu  $a1, $zero, 0xFF
/* 0FD4 */ addiu  $a2, $zero, 0xFF
/* 0FD8 */ addiu  $a3, $zero, 0xFF
/* 0FDC */ mfc1   $t5, $f10
/* 0FE0 */ nop
/* 0FE4 */ sll    $t7, $t5, 16
/* 0FE8 */ sra    $t8, $t7, 16
/* 0FEC */ multu  $v0, $t8
/* 0FF0 */ mflo   $t9
/* 0FF4 */ sra    $t3, $t9, 8
/* 0FF8 */ lw     $t9, GOT_dlSetPrimColour($gp)
/* 0FFC */ sw     $t3, 0x10($sp)
/* 1000 */ jalr   $t9
/* 1004 */ nop
/* 1008 */ lw     $gp, 0x44($sp)
/* 100C */ multu  $s0, $s7
/* 1010 */ lw     $v0, 0x0($s3)
/* 1014 */ lui    $at, 0x100
/* 1018 */ sll    $t3, $s2, 4
/* 101C */ addiu  $t2, $v0, 0x8
/* 1020 */ sw     $t2, 0x0($s3)
/* 1024 */ addu   $t2, $t3, $s5
/* 1028 */ mflo   $s1
/* 102C */ andi   $t4, $s1, 0xFF
/* 1030 */ sll    $t6, $t4, 12
/* 1034 */ andi   $t7, $s1, 0x7F
/* 1038 */ sll    $t8, $t7, 1
/* 103C */ or     $t5, $t6, $at
/* 1040 */ or     $t9, $t5, $t8
/* 1044 */ addu   $t4, $t2, $s6
/* 1048 */ sw     $t4, 0x4($v0)
/* 104C */ sw     $t9, 0x0($v0)
/* 1050 */ lw     $t9, GOT_dlTriangles($gp)
/* 1054 */ or     $a0, $s3, $zero
/* 1058 */ or     $a1, $s4, $zero
/* 105C */ jalr   $t9
/* 1060 */ or     $a2, $s0, $zero
/* 1064 */ lw     $gp, 0x44($sp)
/* 1068 */ addu   $s2, $s2, $s1
/* 106C */ or     $s0, $zero, $zero
.L1070:
/* 1070 */ bnel   $s0, $zero, .LEC8
/* 1074 */ slti   $at, $s0, 0x9
/* 1078 */ b      .L1094
/* 107C */ nop
/* 1080 */ lh     $t7, 0x24($t6)
.L1084:
/* 1084 */ multu  $t7, $s7
/* 1088 */ mflo   $t5
/* 108C */ sll    $t8, $t5, 4
/* 1090 */ addu   $s5, $s5, $t8
.L1094:
/* 1094 */ lw     $t2, GOT_bss($gp)
/* 1098 */ lw     $v0, 0x58($sp)
/* 109C */ lw     $t9, 0x5C($sp)
/* 10A0 */ addiu  $t2, $t2, 0x17C
/* 10A4 */ addiu  $v0, $v0, 0x28
/* 10A8 */ sltu   $at, $v0, $t2
/* 10AC */ addiu  $t3, $t9, 0x28
/* 10B0 */ sw     $t3, 0x5C($sp)
/* 10B4 */ bnez   $at, .LE30
/* 10B8 */ sw     $v0, 0x58($sp)
/* 10BC */ lw     $a3, GOT_bss($gp)
/* 10C0 */ addiu  $v0, $zero, 0x1
/* 10C4 */ lw     $a3, %lo(bss_0)($a3)
/* 10C8 */ lw     $t4, 0x1C($a3)
/* 10CC */ subu   $t6, $v0, $t4
/* 10D0 */ sw     $t6, 0x1C($a3)
/* 10D4 */ lw     $a3, GOT_bss($gp)
/* 10D8 */ lw     $a3, %lo(bss_0)($a3)
/* 10DC */ lw     $t7, 0x18($a3)
/* 10E0 */ subu   $t5, $v0, $t7
/* 10E4 */ sw     $t5, 0x18($a3)
/* 10E8 */ lw     $ra, 0x4C($sp)
.L10EC:
/* 10EC */ lw     $s0, 0x24($sp)
/* 10F0 */ lw     $s1, 0x28($sp)
/* 10F4 */ lw     $s2, 0x2C($sp)
/* 10F8 */ lw     $s3, 0x30($sp)
/* 10FC */ lw     $s4, 0x34($sp)
/* 1100 */ lw     $s5, 0x38($sp)
/* 1104 */ lw     $s6, 0x3C($sp)
/* 1108 */ lw     $s7, 0x40($sp)
/* 110C */ lw     $fp, 0x48($sp)
/* 1110 */ jr     $ra
/* 1114 */ addiu  $sp, $sp, 0x1E8

# Frees the star data.
# export 2
glabel newstarsFree
/* 1118 */ lui    $gp, 0x0
/* 111C */ ori    $gp, $gp, 0x0
/* 1120 */ nop
/* 1124 */ addiu  $sp, $sp, -0x20
/* 1128 */ sw     $ra, 0x1C($sp)
/* 112C */ sw     $gp, 0x18($sp)
/* 1130 */ lw     $a0, GOT_bss($gp)
/* 1134 */ lw     $a0, %lo(bss_0)($a0)
/* 1138 */ lw     $a1, 0xC4($a0)
/* 113C */ beqz   $a1, .L116C
/* 1140 */ nop
/* 1144 */ lw     $t9, GOT_mmFree($gp)
/* 1148 */ or     $a0, $a1, $zero
/* 114C */ jalr   $t9
/* 1150 */ nop
/* 1154 */ lw     $gp, 0x18($sp)
/* 1158 */ lw     $t6, GOT_bss($gp)
/* 115C */ lw     $a0, GOT_bss($gp)
/* 1160 */ lw     $t6, %lo(bss_0)($t6)
/* 1164 */ sw     $zero, 0xC4($t6)
/* 1168 */ lw     $a0, %lo(bss_0)($a0)
.L116C:
/* 116C */ beql   $a0, $zero, .L1190
/* 1170 */ lw     $ra, 0x1C($sp)
/* 1174 */ lw     $t9, GOT_mmFree($gp)
/* 1178 */ jalr   $t9
/* 117C */ nop
/* 1180 */ lw     $gp, 0x18($sp)
/* 1184 */ lw     $at, GOT_bss($gp)
/* 1188 */ sw     $zero, %lo(bss_0)($at)
/* 118C */ lw     $ra, 0x1C($sp)
.L1190:
/* 1190 */ addiu  $sp, $sp, 0x20
/* 1194 */ jr     $ra
/* 1198 */ nop

# Cosine of the angle between two vectors, and its sign.
glabel newstarsAngle
/* 119C */ lui    $gp, 0x0
/* 11A0 */ ori    $gp, $gp, 0x0
/* 11A4 */ nop
/* 11A8 */ addiu  $sp, $sp, -0x48
/* 11AC */ sw     $ra, 0x1C($sp)
/* 11B0 */ sw     $gp, 0x18($sp)
/* 11B4 */ lwc1   $f4, 0x4($a0)
/* 11B8 */ lwc1   $f0, 0x8($a1)
/* 11BC */ lwc1   $f14, 0x8($a0)
/* 11C0 */ lwc1   $f16, 0x0($a0)
/* 11C4 */ lwc1   $f18, 0x0($a1)
/* 11C8 */ swc1   $f4, 0x24($sp)
/* 11CC */ lwc1   $f6, 0x4($a1)
/* 11D0 */ lwc1   $f8, 0x24($sp)
/* 11D4 */ addiu  $v1, $zero, -0x1
/* 11D8 */ swc1   $f6, 0x20($sp)
/* 11DC */ lwc1   $f10, 0x20($sp)
/* 11E0 */ mul.s  $f4, $f8, $f10
/* 11E4 */ nop
/* 11E8 */ mul.s  $f6, $f16, $f18
/* 11EC */ add.s  $f8, $f6, $f4
/* 11F0 */ mul.s  $f10, $f0, $f14
/* 11F4 */ mtc1   $zero, $f4
/* 11F8 */ add.s  $f6, $f10, $f8
/* 11FC */ lwc1   $f10, 0x24($sp)
/* 1200 */ c.le.s $f4, $f6
/* 1204 */ mul.s  $f8, $f10, $f10
/* 1208 */ swc1   $f6, 0x44($sp)
/* 120C */ mul.s  $f6, $f16, $f16
/* 1210 */ bc1f   .L121C
/* 1214 */ nop
/* 1218 */ addiu  $v1, $zero, 0x1
.L121C:
/* 121C */ mul.s  $f10, $f14, $f14
/* 1220 */ add.s  $f4, $f6, $f8
/* 1224 */ lwc1   $f6, 0x20($sp)
/* 1228 */ mul.s  $f8, $f6, $f6
/* 122C */ add.s  $f12, $f10, $f4
/* 1230 */ mul.s  $f10, $f18, $f18
/* 1234 */ add.s  $f4, $f10, $f8
/* 1238 */ mul.s  $f6, $f0, $f0
/* 123C */ mtc1   $zero, $f10
/* 1240 */ add.s  $f2, $f6, $f4
/* 1244 */ mul.s  $f12, $f12, $f2
/* 1248 */ c.eq.s $f12, $f10
/* 124C */ nop
/* 1250 */ bc1tl  .L1280
/* 1254 */ mtc1   $zero, $f8
/* 1258 */ lw     $t9, GOT_sqrtf($gp)
/* 125C */ sw     $v1, 0x38($sp)
/* 1260 */ sw     $a2, 0x50($sp)
/* 1264 */ jalr   $t9
/* 1268 */ nop
/* 126C */ lw     $gp, 0x18($sp)
/* 1270 */ lw     $v1, 0x38($sp)
/* 1274 */ lw     $a2, 0x50($sp)
/* 1278 */ mov.s  $f2, $f0
/* 127C */ mtc1   $zero, $f8
.L1280:
/* 1280 */ lwc1   $f6, 0x44($sp)
/* 1284 */ or     $v0, $v1, $zero
/* 1288 */ c.eq.s $f2, $f8
/* 128C */ nop
/* 1290 */ bc1tl  .L12A8
/* 1294 */ mtc1   $zero, $f10
/* 1298 */ div.s  $f4, $f6, $f2
/* 129C */ b      .L12B0
/* 12A0 */ swc1   $f4, 0x0($a2)
/* 12A4 */ mtc1   $zero, $f10
.L12A8:
/* 12A8 */ nop
/* 12AC */ swc1   $f10, 0x0($a2)
.L12B0:
/* 12B0 */ lw     $ra, 0x1C($sp)
/* 12B4 */ addiu  $sp, $sp, 0x48
/* 12B8 */ jr     $ra
/* 12BC */ nop

dll_rodata
ro_0:
    .asciz "warning in newstars dll no spare memory available\n"
    .balign 4
    .asciz "warning in newstars dll no spare memory available\n"
    .balign 4
ro_68:
    .word 0x463B8000  # 12000f
    .word 0x00000000

dll_data
data_0:
    .word 0x00000000
data_4:
    .word 0x00000000
data_8:
    .word 0x00000000
data_C:
    .word 0x00000000
    .word 0xFFFD0007
    .word 0xFFFD0003
    .word 0xFFFE0001
    .word 0xFFFFFFFE
    .word 0x0002FFFD
    .word 0xFFFEFFF8
    .word 0x0001FFF7
    .word 0xFFF40000
    .word 0xFFF60002
    .word 0xFFFA0004
    .word 0xFFFCFFFF
    .word 0xFFFD0003
    .word 0xFFFEFFFC
    .word 0x00030003
    .word 0x00030001
    .word 0x0003FFFF
    .word 0x00070007
    .word 0x0008FFFA
    .word 0xFFFAFFF5
    .word 0xFFFEFFF5
    .word 0x0001FFF6
    .word 0x0005FFFE
    .word 0xFFF40004
    .word 0xFFF30002
    .word 0xFFF60001
    .word 0xFFFA0000
    .word 0xFFFC0001
    .word 0xFFF3FFFB
    .word 0xFFF6FFF8
    .word 0xFFF9FFFA
    .word 0xFFFBFFFB
    .word 0x00030001
    .word 0x0002FFFA
    .word 0xFFFF0007
    .word 0x00030008
    .word 0x00050006
    .word 0x00070002
    .word 0x00090004
    .word 0x00080006
    .word 0x00070007
    .word 0x00090009
    .word 0x000D000A
    .word 0x000F0005
    .word 0xFFFF000D
    .word 0xFFFA0000
    .word 0x000DFFFC
    .word 0x0000FFF2
    .word 0xFFEB0001
    .word 0xFFF1FFF6
    .word 0x0000000A
    .word 0x0000FFFE
    .word 0x0003000C
    .word 0x0004FFFD
    .word 0x00060000
    .word 0x0004FFEC
    .word 0x0006FFF2
    .word 0xFFEDFFFC
    .word 0xFFF7000A
    .word 0xFFF70004
    .word 0x0006FFF9
    .word 0x00060007
    .word 0xFFF4FFF9
    .word 0xFFFE0007
    .word 0x0002FFF9
    .word 0x000C0007
    .word 0x0006FFEF
    .word 0x00060007
    .word 0x0009FFFC
    .word 0x0009000A
    .word 0x00130004
data_128:
    .word 0x00000001
data_12C:
    .word 0x00000000

dll_bss
bss_0: .space 0x8
bss_8: .space 0xC
bss_14: .space 0xBC
bss_D0: .space 0xC
bss_DC: .space 0x94
