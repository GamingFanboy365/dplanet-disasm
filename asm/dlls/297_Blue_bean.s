# DLL 297 (id 0x8058): Blue_bean (objects: Blue_bean, Green_scarab, Red_scarab, Gold_scarab, Rain_scarab)
# text 0x17A0, rodata 0x40, data 0x30, bss 0x10
.include "dll.inc"

dll_header 7, 1, 1
dll_ctor   Blue_bean_ctor
dll_dtor   Blue_bean_dtor
dll_export Blue_bean_setup  # 0
dll_export Blue_bean_control  # 1
dll_export Blue_bean_update  # 2
dll_export Blue_bean_print  # 3
dll_export Blue_bean_free  # 4
dll_export Blue_bean_getModelFlags  # 5
dll_export Blue_bean_getStateSize  # 6
dll_header_end

dll_got
got_import mathRnd, 0x10
got_import objAllocMessages, 0x14
got_import objGetPlayer, 0x18
got_import objPopMessage, 0x1C
got_import D_8008C950, 0x20
got_import objFreeObject, 0x24
got_import objHitsOn, 0x28
got_import D_8008C958, 0x2C
got_import gDLL_partfx, 0x30
got_import objGetHit, 0x34
got_import gDLL_amsfx, 0x38
got_import sqrtf, 0x3C
got_import vec3fRotate, 0x40
got_import arctan2f, 0x44
got_import hitTrackGetHeights, 0x48
got_import geomBoxOfSpheres, 0x4C
got_import hitTrackCollect, 0x50
got_import hitTrackMoveSpheres, 0x54
got_import vec3fDistanceXZ, 0x58
got_import bitTableGet, 0x5C
got_import gDLL_animseq, 0x60
got_import objSendMessage, 0x64
got_import bitTableSet, 0x68
got_import objHitsOff, 0x6C
got_import objDrawModel, 0x70
dll_gp_relocs
    .word Blue_bean_setup
    .word Blue_bean_control
    .word Blue_bean_print
    .word Blue_bean_free
    .word Blue_bean_collect
    .word Blue_bean_alignToSurface
    .word Blue_bean_collide
dll_data_relocs
dll_got_end

dll_text

glabel Blue_bean_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel Blue_bean_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel Blue_bean_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x28
/* 0028 */ sw     $a2, 0x30($sp)
/* 002C */ or     $a2, $a0, $zero
/* 0030 */ sw     $ra, 0x1C($sp)
/* 0034 */ sw     $gp, 0x18($sp)
/* 0038 */ sw     $a0, 0x28($sp)
/* 003C */ sw     $a1, 0x2C($sp)
/* 0040 */ lw     $v1, 0xB8($a2)
/* 0044 */ addiu  $a0, $zero, 0x3E8
/* 0048 */ addiu  $a1, $zero, 0xFA0
/* 004C */ sb     $zero, 0x26($v1)
/* 0050 */ lw     $t6, 0x2C($sp)
/* 0054 */ lh     $t7, 0x1A($t6)
/* 0058 */ sh     $t7, 0x18($v1)
/* 005C */ lw     $t9, GOT_mathRnd($gp)
/* 0060 */ sw     $a2, 0x28($sp)
/* 0064 */ sw     $v1, 0x24($sp)
/* 0068 */ jalr   $t9
/* 006C */ nop
/* 0070 */ lw     $v1, 0x24($sp)
/* 0074 */ lw     $gp, 0x18($sp)
/* 0078 */ addiu  $a0, $zero, 0x32
/* 007C */ sh     $v0, 0x1A($v1)
/* 0080 */ lw     $t9, GOT_mathRnd($gp)
/* 0084 */ addiu  $a1, $zero, 0x64
/* 0088 */ jalr   $t9
/* 008C */ nop
/* 0090 */ lw     $v1, 0x24($sp)
/* 0094 */ lw     $a2, 0x28($sp)
/* 0098 */ lw     $gp, 0x18($sp)
/* 009C */ sh     $v0, 0x20($v1)
/* 00A0 */ lw     $t8, 0x2C($sp)
/* 00A4 */ addiu  $at, $zero, 0x3D3
/* 00A8 */ addiu  $t1, $zero, 0xB6E
/* 00AC */ lwc1   $f4, 0xC($t8)
/* 00B0 */ addiu  $t2, $zero, 0x1FF
/* 00B4 */ swc1   $f4, 0x10($v1)
/* 00B8 */ lhu    $t9, 0xB0($a2)
/* 00BC */ lh     $a0, 0x46($a2)
/* 00C0 */ ori    $t0, $t9, 0x2000
/* 00C4 */ beq    $a0, $at, .LF8
/* 00C8 */ sh     $t0, 0xB0($a2)
/* 00CC */ addiu  $at, $zero, 0x3D4
/* 00D0 */ beq    $a0, $at, .L108
/* 00D4 */ addiu  $t3, $zero, 0xB6F
/* 00D8 */ addiu  $at, $zero, 0x3D5
/* 00DC */ beq    $a0, $at, .L120
/* 00E0 */ addiu  $t6, $zero, 0xB70
/* 00E4 */ addiu  $at, $zero, 0x3D6
/* 00E8 */ beq    $a0, $at, .L138
/* 00EC */ addiu  $t9, $zero, 0xB71
/* 00F0 */ b      .L13C
/* 00F4 */ addiu  $t0, $zero, 0x7B
.LF8:
/* 00F8 */ sh     $t1, 0x22($v1)
/* 00FC */ sh     $t2, 0x24($v1)
/* 0100 */ b      .L14C
/* 0104 */ sb     $zero, 0x29($v1)
.L108:
/* 0108 */ addiu  $t4, $zero, 0x79
/* 010C */ addiu  $t5, $zero, 0x1
/* 0110 */ sh     $t3, 0x22($v1)
/* 0114 */ sh     $t4, 0x24($v1)
/* 0118 */ b      .L14C
/* 011C */ sb     $t5, 0x29($v1)
.L120:
/* 0120 */ addiu  $t7, $zero, 0x1FE
/* 0124 */ addiu  $t8, $zero, 0x2
/* 0128 */ sh     $t6, 0x22($v1)
/* 012C */ sh     $t7, 0x24($v1)
/* 0130 */ b      .L14C
/* 0134 */ sb     $t8, 0x29($v1)
.L138:
/* 0138 */ addiu  $t0, $zero, 0x7B
.L13C:
/* 013C */ addiu  $t1, $zero, 0x3
/* 0140 */ sh     $t9, 0x22($v1)
/* 0144 */ sh     $t0, 0x24($v1)
/* 0148 */ sb     $t1, 0x29($v1)
.L14C:
/* 014C */ lw     $t9, GOT_objAllocMessages($gp)
/* 0150 */ or     $a0, $a2, $zero
/* 0154 */ addiu  $a1, $zero, 0x2
/* 0158 */ jalr   $t9
/* 015C */ nop
/* 0160 */ lw     $gp, 0x18($sp)
/* 0164 */ lw     $ra, 0x1C($sp)
/* 0168 */ addiu  $sp, $sp, 0x28
/* 016C */ jr     $ra
/* 0170 */ nop

# export 1
glabel Blue_bean_control
/* 0174 */ lui    $gp, 0x0
/* 0178 */ ori    $gp, $gp, 0x0
/* 017C */ nop
/* 0180 */ addiu  $sp, $sp, -0x138
/* 0184 */ sw     $s0, 0x28($sp)
/* 0188 */ or     $s0, $a0, $zero
/* 018C */ sw     $ra, 0x34($sp)
/* 0190 */ sw     $gp, 0x30($sp)
/* 0194 */ sw     $s1, 0x2C($sp)
/* 0198 */ lw     $t7, GOT_data($gp)
/* 019C */ sw     $zero, 0x110($sp)
/* 01A0 */ sw     $zero, 0x104($sp)
/* 01A4 */ addiu  $t7, $t7, %lo(data_8)
/* 01A8 */ lw     $at, 0x0($t7)
/* 01AC */ addiu  $t6, $sp, 0xEC
/* 01B0 */ lw     $t0, 0x4($t7)
/* 01B4 */ sw     $at, 0x0($t6)
/* 01B8 */ lw     $at, 0x8($t7)
/* 01BC */ lw     $t2, GOT_data($gp)
/* 01C0 */ sw     $t0, 0x4($t6)
/* 01C4 */ sw     $at, 0x8($t6)
/* 01C8 */ addiu  $t2, $t2, %lo(data_14)
/* 01CC */ lw     $at, 0x0($t2)
/* 01D0 */ addiu  $t1, $sp, 0xE0
/* 01D4 */ lw     $t5, 0x4($t2)
/* 01D8 */ sw     $at, 0x0($t1)
/* 01DC */ lw     $at, 0x8($t2)
/* 01E0 */ sw     $t5, 0x4($t1)
/* 01E4 */ sw     $at, 0x8($t1)
/* 01E8 */ lw     $t9, GOT_objGetPlayer($gp)
/* 01EC */ sw     $zero, 0xDC($sp)
/* 01F0 */ lw     $s1, 0xB8($s0)
/* 01F4 */ jalr   $t9
/* 01F8 */ nop
/* 01FC */ sw     $v0, 0x134($sp)
/* 0200 */ lbu    $t9, 0x2A($s1)
/* 0204 */ lw     $gp, 0x30($sp)
/* 0208 */ or     $a0, $s0, $zero
/* 020C */ andi   $t8, $t9, 0x1
/* 0210 */ beql   $t8, $zero, .L2A4
/* 0214 */ lh     $v1, 0x18($s1)
/* 0218 */ lw     $t9, GOT_objPopMessage($gp)
/* 021C */ addiu  $a1, $sp, 0xD0
/* 0220 */ or     $a2, $zero, $zero
/* 0224 */ jalr   $t9
/* 0228 */ or     $a3, $zero, $zero
/* 022C */ beqz   $v0, .L290
/* 0230 */ lw     $gp, 0x30($sp)
.L234:
/* 0234 */ lw     $t6, 0xD0($sp)
/* 0238 */ lui    $at, 0x7
/* 023C */ ori    $at, $at, 0xB
/* 0240 */ bne    $t6, $at, .L270
/* 0244 */ nop
/* 0248 */ lw     $t9, GOT_text($gp)
/* 024C */ or     $a0, $s0, $zero
/* 0250 */ lw     $a1, 0x134($sp)
/* 0254 */ addiu  $t9, $t9, %lo(Blue_bean_collect)
/* 0258 */ jalr   $t9
/* 025C */ or     $a2, $s1, $zero
/* 0260 */ lbu    $t7, 0x2A($s1)
/* 0264 */ lw     $gp, 0x30($sp)
/* 0268 */ andi   $t0, $t7, 0xFFFE
/* 026C */ sb     $t0, 0x2A($s1)
.L270:
/* 0270 */ lw     $t9, GOT_objPopMessage($gp)
/* 0274 */ or     $a0, $s0, $zero
/* 0278 */ addiu  $a1, $sp, 0xD0
/* 027C */ or     $a2, $zero, $zero
/* 0280 */ jalr   $t9
/* 0284 */ or     $a3, $zero, $zero
/* 0288 */ bnez   $v0, .L234
/* 028C */ lw     $gp, 0x30($sp)
.L290:
/* 0290 */ lbu    $t4, 0x2A($s1)
/* 0294 */ andi   $t3, $t4, 0x1
/* 0298 */ bnel   $t3, $zero, .L1154
/* 029C */ lw     $ra, 0x34($sp)
/* 02A0 */ lh     $v1, 0x18($s1)
.L2A4:
/* 02A4 */ bnel   $v1, $zero, .L2EC
/* 02A8 */ lb     $v0, 0x26($s1)
/* 02AC */ lw     $t2, GOT_D_8008C950($gp)
/* 02B0 */ lh     $t1, 0x14($s1)
/* 02B4 */ lbu    $t2, 0x0($t2)
/* 02B8 */ subu   $t5, $t1, $t2
/* 02BC */ sh     $t5, 0x14($s1)
/* 02C0 */ lh     $t9, 0x14($s1)
/* 02C4 */ bgtzl  $t9, .L1154
/* 02C8 */ lw     $ra, 0x34($sp)
/* 02CC */ sh     $zero, 0x14($s1)
/* 02D0 */ lw     $t9, GOT_objFreeObject($gp)
/* 02D4 */ or     $a0, $s0, $zero
/* 02D8 */ jalr   $t9
/* 02DC */ nop
/* 02E0 */ b      .L1150
/* 02E4 */ lw     $gp, 0x30($sp)
/* 02E8 */ lb     $v0, 0x26($s1)
.L2EC:
/* 02EC */ addiu  $at, $zero, 0x2
/* 02F0 */ bnez   $v0, .L51C
/* 02F4 */ nop
/* 02F8 */ lw     $t9, GOT_objHitsOn($gp)
/* 02FC */ or     $a0, $s0, $zero
/* 0300 */ jalr   $t9
/* 0304 */ nop
/* 0308 */ lw     $gp, 0x30($sp)
/* 030C */ lwc1   $f4, 0x24($s0)
/* 0310 */ lwc1   $f10, 0xC($s0)
/* 0314 */ lw     $v1, GOT_D_8008C958($gp)
/* 0318 */ lwc1   $f0, 0x28($s0)
/* 031C */ lui    $at, 0xC170
/* 0320 */ lwc1   $f6, 0x0($v1)
/* 0324 */ mul.s  $f8, $f4, $f6
/* 0328 */ lwc1   $f4, 0x10($s0)
/* 032C */ add.s  $f18, $f10, $f8
/* 0330 */ swc1   $f18, 0xC($s0)
/* 0334 */ lwc1   $f6, 0x0($v1)
/* 0338 */ lwc1   $f18, 0x2C($s0)
/* 033C */ mul.s  $f10, $f0, $f6
/* 0340 */ add.s  $f8, $f4, $f10
/* 0344 */ lwc1   $f10, 0x14($s0)
/* 0348 */ swc1   $f8, 0x10($s0)
/* 034C */ lwc1   $f6, 0x0($v1)
/* 0350 */ mul.s  $f4, $f18, $f6
/* 0354 */ mtc1   $at, $f18
/* 0358 */ nop
/* 035C */ c.lt.s $f18, $f0
/* 0360 */ add.s  $f8, $f10, $f4
/* 0364 */ bc1f   .L384
/* 0368 */ swc1   $f8, 0x14($s0)
/* 036C */ lw     $at, GOT_ro($gp)
/* 0370 */ lwc1   $f10, 0x0($v1)
/* 0374 */ lwc1   $f6, %lo(ro_18)($at)
/* 0378 */ mul.s  $f4, $f6, $f10
/* 037C */ add.s  $f8, $f0, $f4
/* 0380 */ swc1   $f8, 0x28($s0)
.L384:
/* 0384 */ lw     $t6, GOT_D_8008C950($gp)
/* 0388 */ lh     $t8, 0x1A($s1)
/* 038C */ lh     $t0, 0x4($s0)
/* 0390 */ lbu    $t6, 0x0($t6)
/* 0394 */ lw     $t9, GOT_text($gp)
/* 0398 */ or     $a0, $s0, $zero
/* 039C */ multu  $t8, $t6
/* 03A0 */ addiu  $t9, $t9, %lo(Blue_bean_collide)
/* 03A4 */ mflo   $t7
/* 03A8 */ addu   $t4, $t0, $t7
/* 03AC */ jalr   $t9
/* 03B0 */ sh     $t4, 0x4($s0)
/* 03B4 */ beqz   $v0, .L3C4
/* 03B8 */ lw     $gp, 0x30($sp)
/* 03BC */ addiu  $t3, $zero, 0x1
/* 03C0 */ sw     $t3, 0xDC($sp)
.L3C4:
/* 03C4 */ lw     $t1, 0xDC($sp)
/* 03C8 */ addiu  $t2, $zero, 0x1
/* 03CC */ beqz   $t1, .L4C4
/* 03D0 */ nop
/* 03D4 */ sh     $zero, 0x4($s0)
/* 03D8 */ sb     $t2, 0x26($s1)
/* 03DC */ lh     $t5, 0x0($s0)
/* 03E0 */ addiu  $at, $zero, 0x3D3
/* 03E4 */ sh     $t5, 0x1C($s1)
/* 03E8 */ lh     $v0, 0x46($s0)
/* 03EC */ bnel   $v0, $at, .L41C
/* 03F0 */ addiu  $at, $zero, 0x3D4
/* 03F4 */ lw     $at, GOT_ro($gp)
/* 03F8 */ lwc1   $f18, 0x24($s0)
/* 03FC */ lwc1   $f0, %lo(ro_1C)($at)
/* 0400 */ mul.s  $f6, $f18, $f0
/* 0404 */ swc1   $f6, 0x4($s1)
/* 0408 */ lwc1   $f10, 0x2C($s0)
/* 040C */ mul.s  $f4, $f10, $f0
/* 0410 */ b      .L4C4
/* 0414 */ swc1   $f4, 0x8($s1)
/* 0418 */ addiu  $at, $zero, 0x3D4
.L41C:
/* 041C */ bnel   $v0, $at, .L44C
/* 0420 */ addiu  $at, $zero, 0x3D5
/* 0424 */ lw     $at, GOT_ro($gp)
/* 0428 */ lwc1   $f8, 0x24($s0)
/* 042C */ lwc1   $f0, %lo(ro_20)($at)
/* 0430 */ mul.s  $f18, $f8, $f0
/* 0434 */ swc1   $f18, 0x4($s1)
/* 0438 */ lwc1   $f6, 0x2C($s0)
/* 043C */ mul.s  $f10, $f6, $f0
/* 0440 */ b      .L4C4
/* 0444 */ swc1   $f10, 0x8($s1)
/* 0448 */ addiu  $at, $zero, 0x3D5
.L44C:
/* 044C */ bnel   $v0, $at, .L47C
/* 0450 */ addiu  $at, $zero, 0x3D6
/* 0454 */ lw     $at, GOT_ro($gp)
/* 0458 */ lwc1   $f4, 0x24($s0)
/* 045C */ lwc1   $f0, %lo(ro_24)($at)
/* 0460 */ mul.s  $f8, $f4, $f0
/* 0464 */ swc1   $f8, 0x4($s1)
/* 0468 */ lwc1   $f18, 0x2C($s0)
/* 046C */ mul.s  $f6, $f18, $f0
/* 0470 */ b      .L4C4
/* 0474 */ swc1   $f6, 0x8($s1)
/* 0478 */ addiu  $at, $zero, 0x3D6
.L47C:
/* 047C */ bnel   $v0, $at, .L4AC
/* 0480 */ addiu  $at, $zero, 0x3DF
/* 0484 */ lw     $at, GOT_ro($gp)
/* 0488 */ lwc1   $f10, 0x24($s0)
/* 048C */ lwc1   $f0, %lo(ro_28)($at)
/* 0490 */ mul.s  $f4, $f10, $f0
/* 0494 */ swc1   $f4, 0x4($s1)
/* 0498 */ lwc1   $f8, 0x2C($s0)
/* 049C */ mul.s  $f18, $f8, $f0
/* 04A0 */ b      .L4C4
/* 04A4 */ swc1   $f18, 0x8($s1)
/* 04A8 */ addiu  $at, $zero, 0x3DF
.L4AC:
/* 04AC */ bne    $v0, $at, .L4C4
/* 04B0 */ nop
/* 04B4 */ mtc1   $zero, $f0
/* 04B8 */ nop
/* 04BC */ swc1   $f0, 0x4($s1)
/* 04C0 */ swc1   $f0, 0x8($s1)
.L4C4:
/* 04C4 */ lw     $t9, GOT_mathRnd($gp)
/* 04C8 */ or     $a0, $zero, $zero
/* 04CC */ addiu  $a1, $zero, 0x2
/* 04D0 */ jalr   $t9
/* 04D4 */ nop
/* 04D8 */ bnez   $v0, .L1150
/* 04DC */ lw     $gp, 0x30($sp)
/* 04E0 */ lw     $t8, GOT_gDLL_partfx($gp)
/* 04E4 */ addiu  $t9, $zero, -0x1
/* 04E8 */ sw     $t9, 0x10($sp)
/* 04EC */ lw     $t8, 0x0($t8)
/* 04F0 */ sw     $zero, 0x14($sp)
/* 04F4 */ or     $a0, $s0, $zero
/* 04F8 */ lw     $t6, 0x0($t8)
/* 04FC */ addiu  $a1, $zero, 0x519
/* 0500 */ or     $a2, $zero, $zero
/* 0504 */ lw     $t9, 0x8($t6)  # gDLL_partfx[1]
/* 0508 */ addiu  $a3, $zero, 0x1
/* 050C */ jalr   $t9
/* 0510 */ nop
/* 0514 */ b      .L1150
/* 0518 */ lw     $gp, 0x30($sp)
.L51C:
/* 051C */ bnel   $v0, $at, .L760
/* 0520 */ addiu  $at, $zero, 0x1
/* 0524 */ beqz   $v1, .L75C
/* 0528 */ or     $a0, $s0, $zero
/* 052C */ lh     $t0, 0x20($s1)
/* 0530 */ lwc1   $f6, 0xC($s1)
/* 0534 */ mtc1   $t0, $f10
/* 0538 */ nop
/* 053C */ cvt.s.w $f4, $f10
/* 0540 */ c.lt.s $f6, $f4
/* 0544 */ nop
/* 0548 */ bc1f   .L584
/* 054C */ nop
/* 0550 */ lw     $v1, GOT_D_8008C958($gp)
/* 0554 */ lw     $at, GOT_ro($gp)
/* 0558 */ lwc1   $f8, 0x10($s0)
/* 055C */ lwc1   $f18, 0x0($v1)
/* 0560 */ lwc1   $f0, %lo(ro_2C)($at)
/* 0564 */ mul.s  $f10, $f0, $f18
/* 0568 */ add.s  $f6, $f8, $f10
/* 056C */ swc1   $f6, 0x10($s0)
/* 0570 */ lwc1   $f18, 0x0($v1)
/* 0574 */ lwc1   $f4, 0xC($s1)
/* 0578 */ mul.s  $f8, $f0, $f18
/* 057C */ add.s  $f10, $f4, $f8
/* 0580 */ swc1   $f10, 0xC($s1)
.L584:
/* 0584 */ lw     $t9, GOT_objGetHit($gp)
/* 0588 */ or     $a1, $zero, $zero
/* 058C */ or     $a2, $zero, $zero
/* 0590 */ jalr   $t9
/* 0594 */ or     $a3, $zero, $zero
/* 0598 */ addiu  $at, $zero, 0xF
/* 059C */ bne    $v0, $at, .L1150
/* 05A0 */ lw     $gp, 0x30($sp)
/* 05A4 */ lw     $t4, GOT_gDLL_amsfx($gp)
/* 05A8 */ addiu  $t7, $zero, 0xFA
/* 05AC */ sh     $t7, 0x1E($s1)
/* 05B0 */ lw     $t4, 0x0($t4)
/* 05B4 */ sw     $zero, 0x18($sp)
/* 05B8 */ sw     $zero, 0x14($sp)
/* 05BC */ sw     $zero, 0x10($sp)
/* 05C0 */ lw     $t3, 0x0($t4)
/* 05C4 */ or     $a0, $s0, $zero
/* 05C8 */ addiu  $a1, $zero, 0x6BC
/* 05CC */ lw     $t9, 0xC($t3)  # gDLL_amsfx[2]
/* 05D0 */ addiu  $a2, $zero, 0x7F
/* 05D4 */ or     $a3, $zero, $zero
/* 05D8 */ jalr   $t9
/* 05DC */ nop
/* 05E0 */ lw     $a0, 0x0($s1)
/* 05E4 */ lw     $gp, 0x30($sp)
/* 05E8 */ beql   $a0, $zero, .L614
/* 05EC */ lw     $t5, 0x134($sp)
/* 05F0 */ lw     $t1, GOT_gDLL_amsfx($gp)
/* 05F4 */ lw     $t1, 0x0($t1)
/* 05F8 */ lw     $t2, 0x0($t1)
/* 05FC */ lw     $t9, 0x1C($t2)  # gDLL_amsfx[6]
/* 0600 */ jalr   $t9
/* 0604 */ nop
/* 0608 */ lw     $gp, 0x30($sp)
/* 060C */ sw     $zero, 0x0($s1)
/* 0610 */ lw     $t5, 0x134($sp)
.L614:
/* 0614 */ lwc1   $f18, 0xC($s0)
/* 0618 */ lwc1   $f10, 0x14($s0)
/* 061C */ lwc1   $f6, 0xC($t5)
/* 0620 */ mtc1   $zero, $f14
/* 0624 */ sub.s  $f4, $f6, $f18
/* 0628 */ swc1   $f4, 0x24($s0)
/* 062C */ lw     $t8, 0x134($sp)
/* 0630 */ lwc1   $f2, 0x24($s0)
/* 0634 */ lwc1   $f8, 0x14($t8)
/* 0638 */ mul.s  $f18, $f2, $f2
/* 063C */ sh     $zero, 0x0($s0)
/* 0640 */ sub.s  $f6, $f8, $f10
/* 0644 */ swc1   $f6, 0x2C($s0)
/* 0648 */ lwc1   $f16, 0x2C($s0)
/* 064C */ mul.s  $f4, $f16, $f16
/* 0650 */ add.s  $f12, $f18, $f4
/* 0654 */ c.eq.s $f12, $f14
/* 0658 */ nop
/* 065C */ bc1tl  .L684
/* 0660 */ add.s  $f0, $f12, $f12
/* 0664 */ lw     $t9, GOT_sqrtf($gp)
/* 0668 */ jalr   $t9
/* 066C */ nop
/* 0670 */ lw     $gp, 0x30($sp)
/* 0674 */ mov.s  $f12, $f0
/* 0678 */ lwc1   $f2, 0x24($s0)
/* 067C */ lwc1   $f16, 0x2C($s0)
/* 0680 */ add.s  $f0, $f12, $f12
.L684:
/* 0684 */ lw     $at, GOT_ro($gp)
/* 0688 */ sh     $zero, 0x2($s0)
/* 068C */ mtc1   $zero, $f14
/* 0690 */ div.s  $f8, $f2, $f0
/* 0694 */ addiu  $a0, $zero, -0x2710
/* 0698 */ addiu  $a1, $zero, 0x2710
/* 069C */ div.s  $f10, $f16, $f0
/* 06A0 */ swc1   $f8, 0x24($s0)
/* 06A4 */ swc1   $f10, 0x2C($s0)
/* 06A8 */ lwc1   $f6, %lo(ro_30)($at)
/* 06AC */ lui    $at, 0x3F80
/* 06B0 */ mtc1   $at, $f18
/* 06B4 */ swc1   $f6, 0x28($s0)
/* 06B8 */ lw     $t9, GOT_mathRnd($gp)
/* 06BC */ sh     $zero, 0x118($sp)
/* 06C0 */ sh     $zero, 0x116($sp)
/* 06C4 */ swc1   $f14, 0x120($sp)
/* 06C8 */ swc1   $f14, 0x124($sp)
/* 06CC */ swc1   $f14, 0x128($sp)
/* 06D0 */ jalr   $t9
/* 06D4 */ swc1   $f18, 0x11C($sp)
/* 06D8 */ lw     $gp, 0x30($sp)
/* 06DC */ sh     $v0, 0x114($sp)
/* 06E0 */ addiu  $a0, $sp, 0x114
/* 06E4 */ lw     $t9, GOT_vec3fRotate($gp)
/* 06E8 */ addiu  $a1, $s0, 0x24
/* 06EC */ jalr   $t9
/* 06F0 */ nop
/* 06F4 */ lw     $gp, 0x30($sp)
/* 06F8 */ lwc1   $f14, 0x2C($s0)
/* 06FC */ lwc1   $f12, 0x24($s0)
/* 0700 */ lw     $t9, GOT_arctan2f($gp)
/* 0704 */ neg.s  $f14, $f14
/* 0708 */ jalr   $t9
/* 070C */ nop
/* 0710 */ lh     $t6, 0x0($s0)
/* 0714 */ andi   $t0, $v0, 0xFFFF
/* 0718 */ ori    $at, $zero, 0x8001
/* 071C */ subu   $v1, $t6, $t0
/* 0720 */ slt    $at, $v1, $at
/* 0724 */ bnez   $at, .L738
/* 0728 */ lw     $gp, 0x30($sp)
/* 072C */ lui    $at, 0xFFFF
/* 0730 */ ori    $at, $at, 0x1
/* 0734 */ addu   $v1, $v1, $at
.L738:
/* 0738 */ slti   $at, $v1, -0x8000
/* 073C */ beqz   $at, .L748
/* 0740 */ ori    $at, $zero, 0xFFFF
/* 0744 */ addu   $v1, $v1, $at
.L748:
/* 0748 */ mtc1   $zero, $f4
/* 074C */ sh     $v1, 0x0($s0)
/* 0750 */ sb     $zero, 0x26($s1)
/* 0754 */ b      .L1150
/* 0758 */ swc1   $f4, 0xC($s1)
.L75C:
/* 075C */ addiu  $at, $zero, 0x1
.L760:
/* 0760 */ bnel   $v0, $at, .L1154
/* 0764 */ lw     $ra, 0x34($sp)
/* 0768 */ beql   $v1, $zero, .L1154
/* 076C */ lw     $ra, 0x34($sp)
/* 0770 */ lh     $t7, 0x1E($s1)
/* 0774 */ or     $a0, $s0, $zero
/* 0778 */ addiu  $t5, $sp, 0x110
/* 077C */ bnez   $t7, .LB80
/* 0780 */ addiu  $t8, $zero, 0x1
/* 0784 */ lw     $t4, 0x0($s1)
/* 0788 */ bnez   $t4, .L7C8
/* 078C */ nop
/* 0790 */ lw     $t3, GOT_gDLL_amsfx($gp)
/* 0794 */ sw     $zero, 0x10($sp)
/* 0798 */ sw     $zero, 0x14($sp)
/* 079C */ lw     $t3, 0x0($t3)
/* 07A0 */ sw     $zero, 0x18($sp)
/* 07A4 */ or     $a0, $s0, $zero
/* 07A8 */ lw     $t1, 0x0($t3)
/* 07AC */ addiu  $a1, $zero, 0x669
/* 07B0 */ addiu  $a2, $zero, 0x39
/* 07B4 */ lw     $t9, 0xC($t1)  # gDLL_amsfx[2]
/* 07B8 */ or     $a3, $s1, $zero
/* 07BC */ jalr   $t9
/* 07C0 */ nop
/* 07C4 */ lw     $gp, 0x30($sp)
.L7C8:
/* 07C8 */ lw     $at, GOT_ro($gp)
/* 07CC */ lw     $t9, GOT_hitTrackGetHeights($gp)
/* 07D0 */ lw     $a1, 0xC($s0)
/* 07D4 */ lw     $a2, 0x10($s0)
/* 07D8 */ lw     $a3, 0x14($s0)
/* 07DC */ lwc1   $f0, %lo(ro_34)($at)
/* 07E0 */ addiu  $t2, $sp, 0x110
/* 07E4 */ addiu  $t5, $zero, 0x1
/* 07E8 */ sw     $t5, 0x14($sp)
/* 07EC */ sw     $t2, 0x10($sp)
/* 07F0 */ sw     $zero, 0x18($sp)
/* 07F4 */ or     $a0, $s0, $zero
/* 07F8 */ jalr   $t9
/* 07FC */ swc1   $f0, 0xFC($sp)
/* 0800 */ lw     $gp, 0x30($sp)
/* 0804 */ lwc1   $f0, 0xFC($sp)
/* 0808 */ or     $a0, $v0, $zero
/* 080C */ blez   $v0, .L874
/* 0810 */ or     $v1, $zero, $zero
/* 0814 */ lui    $at, 0xBF80
/* 0818 */ mtc1   $at, $f16
/* 081C */ mtc1   $zero, $f14
/* 0820 */ lwc1   $f2, 0x10($s0)
/* 0824 */ lw     $v0, 0x110($sp)
.L828:
/* 0828 */ lw     $t8, 0x0($v0)
/* 082C */ lwc1   $f8, 0x0($t8)
/* 0830 */ sub.s  $f12, $f8, $f2
/* 0834 */ c.lt.s $f12, $f14
/* 0838 */ nop
/* 083C */ bc1fl  .L850
/* 0840 */ c.lt.s $f12, $f0
/* 0844 */ mul.s  $f12, $f12, $f16
/* 0848 */ nop
/* 084C */ c.lt.s $f12, $f0
.L850:
/* 0850 */ nop
/* 0854 */ bc1fl  .L868
/* 0858 */ addiu  $v1, $v1, 0x1
/* 085C */ sw     $v1, 0x104($sp)
/* 0860 */ mov.s  $f0, $f12
/* 0864 */ addiu  $v1, $v1, 0x1
.L868:
/* 0868 */ slt    $at, $v1, $a0
/* 086C */ bnez   $at, .L828
/* 0870 */ addiu  $v0, $v0, 0x4
.L874:
/* 0874 */ lw     $t6, 0x110($sp)
/* 0878 */ beql   $t6, $zero, .L8C8
/* 087C */ lwc1   $f6, 0x10($s1)
/* 0880 */ lw     $v0, 0x104($sp)
/* 0884 */ lw     $t9, GOT_text($gp)
/* 0888 */ or     $a0, $s0, $zero
/* 088C */ sll    $t0, $v0, 2
/* 0890 */ addu   $t7, $t6, $t0
/* 0894 */ lw     $t4, 0x0($t7)
/* 0898 */ addiu  $t9, $t9, %lo(Blue_bean_alignToSurface)
/* 089C */ addiu  $a2, $zero, 0x1
/* 08A0 */ lwc1   $f10, 0x0($t4)
/* 08A4 */ addiu  $a3, $sp, 0x4C
/* 08A8 */ swc1   $f10, 0x10($s0)
/* 08AC */ lw     $t3, 0x110($sp)
/* 08B0 */ addu   $t1, $t3, $t0
/* 08B4 */ jalr   $t9
/* 08B8 */ lw     $a1, 0x0($t1)
/* 08BC */ b      .L8CC
/* 08C0 */ lw     $gp, 0x30($sp)
/* 08C4 */ lwc1   $f6, 0x10($s1)
.L8C8:
/* 08C8 */ swc1   $f6, 0x10($s0)
.L8CC:
/* 08CC */ lh     $t9, 0x46($s0)
/* 08D0 */ addiu  $at, $zero, 0x3D6
/* 08D4 */ bne    $t9, $at, .L934
/* 08D8 */ nop
/* 08DC */ lw     $t2, 0x134($sp)
/* 08E0 */ lw     $t9, GOT_arctan2f($gp)
/* 08E4 */ lwc1   $f4, 0xC($s0)
/* 08E8 */ lwc1   $f10, 0x14($s0)
/* 08EC */ lwc1   $f18, 0xC($t2)
/* 08F0 */ lwc1   $f8, 0x14($t2)
/* 08F4 */ sub.s  $f12, $f18, $f4
/* 08F8 */ jalr   $t9
/* 08FC */ sub.s  $f14, $f8, $f10
/* 0900 */ lw     $gp, 0x30($sp)
/* 0904 */ addiu  $t5, $v0, 0x7FFF
/* 0908 */ sh     $t5, 0x0($s0)
/* 090C */ lw     $t9, GOT_mathRnd($gp)
/* 0910 */ addiu  $a0, $zero, -0x5B4
/* 0914 */ addiu  $a1, $zero, 0x5B4
/* 0918 */ jalr   $t9
/* 091C */ nop
/* 0920 */ lh     $t8, 0x0($s0)
/* 0924 */ lw     $gp, 0x30($sp)
/* 0928 */ addu   $t0, $t8, $v0
/* 092C */ b      .L958
/* 0930 */ sh     $t0, 0x0($s0)
.L934:
/* 0934 */ lw     $t9, GOT_mathRnd($gp)
/* 0938 */ addiu  $a0, $zero, -0x5B4
/* 093C */ addiu  $a1, $zero, 0x5B4
/* 0940 */ jalr   $t9
/* 0944 */ nop
/* 0948 */ lh     $t6, 0x0($s0)
/* 094C */ lw     $gp, 0x30($sp)
/* 0950 */ addu   $t7, $t6, $v0
/* 0954 */ sh     $t7, 0x0($s0)
.L958:
/* 0958 */ lw     $t9, GOT_mathRnd($gp)
/* 095C */ addiu  $a0, $zero, -0x3E8
/* 0960 */ addiu  $a1, $zero, 0x3E8
/* 0964 */ jalr   $t9
/* 0968 */ nop
/* 096C */ lh     $t4, 0x4($s0)
/* 0970 */ lw     $gp, 0x30($sp)
/* 0974 */ mtc1   $zero, $f0
/* 0978 */ addu   $t3, $t4, $v0
/* 097C */ sh     $t3, 0x4($s0)
/* 0980 */ lwc1   $f6, 0x4($s1)
/* 0984 */ swc1   $f0, 0x28($s0)
/* 0988 */ lui    $at, 0x3F80
/* 098C */ swc1   $f6, 0x24($s0)
/* 0990 */ lwc1   $f18, 0x8($s1)
/* 0994 */ mtc1   $at, $f4
/* 0998 */ addiu  $a0, $sp, 0x114
/* 099C */ swc1   $f18, 0x2C($s0)
/* 09A0 */ sh     $zero, 0x118($sp)
/* 09A4 */ sh     $zero, 0x116($sp)
/* 09A8 */ swc1   $f0, 0x120($sp)
/* 09AC */ swc1   $f0, 0x124($sp)
/* 09B0 */ swc1   $f0, 0x128($sp)
/* 09B4 */ swc1   $f4, 0x11C($sp)
/* 09B8 */ lh     $t9, 0x1C($s1)
/* 09BC */ lh     $t1, 0x0($s0)
/* 09C0 */ addiu  $a1, $s0, 0x24
/* 09C4 */ subu   $t2, $t1, $t9
/* 09C8 */ lw     $t9, GOT_vec3fRotate($gp)
/* 09CC */ sh     $t2, 0x114($sp)
/* 09D0 */ jalr   $t9
/* 09D4 */ nop
/* 09D8 */ lw     $gp, 0x30($sp)
/* 09DC */ lh     $t5, 0x18($s1)
/* 09E0 */ lw     $t8, GOT_D_8008C950($gp)
/* 09E4 */ lbu    $t8, 0x0($t8)
/* 09E8 */ subu   $t0, $t5, $t8
/* 09EC */ sh     $t0, 0x18($s1)
/* 09F0 */ lh     $t6, 0x18($s1)
/* 09F4 */ bgtz   $t6, .LA00
/* 09F8 */ nop
/* 09FC */ sh     $zero, 0x18($s1)
.LA00:
/* 0A00 */ lw     $v1, GOT_D_8008C958($gp)
/* 0A04 */ lwc1   $f10, 0x24($s0)
/* 0A08 */ lui    $at, 0x3FC0
/* 0A0C */ lwc1   $f0, 0x0($v1)
/* 0A10 */ mtc1   $at, $f2
/* 0A14 */ lwc1   $f8, 0xC($s0)
/* 0A18 */ mul.s  $f6, $f10, $f0
/* 0A1C */ lui    $at, 0x41F0
/* 0A20 */ mtc1   $at, $f12
/* 0A24 */ lw     $t9, GOT_geomBoxOfSpheres($gp)
/* 0A28 */ addiu  $t7, $zero, -0x1
/* 0A2C */ addiu  $t4, $zero, 0x1
/* 0A30 */ addiu  $a0, $sp, 0xB8
/* 0A34 */ mul.s  $f18, $f6, $f2
/* 0A38 */ addiu  $a1, $sp, 0xEC
/* 0A3C */ addiu  $a2, $sp, 0xE0
/* 0A40 */ addiu  $a3, $sp, 0x8C
/* 0A44 */ add.s  $f4, $f8, $f18
/* 0A48 */ swc1   $f4, 0xE0($sp)
/* 0A4C */ lwc1   $f10, 0x10($s0)
/* 0A50 */ add.s  $f6, $f10, $f12
/* 0A54 */ swc1   $f6, 0xE4($sp)
/* 0A58 */ lwc1   $f18, 0x2C($s0)
/* 0A5C */ lwc1   $f8, 0x14($s0)
/* 0A60 */ mul.s  $f4, $f18, $f0
/* 0A64 */ nop
/* 0A68 */ mul.s  $f10, $f4, $f2
/* 0A6C */ add.s  $f6, $f8, $f10
/* 0A70 */ swc1   $f6, 0xE8($sp)
/* 0A74 */ lwc1   $f18, 0xC($s0)
/* 0A78 */ mtc1   $zero, $f6
/* 0A7C */ swc1   $f18, 0xEC($sp)
/* 0A80 */ lwc1   $f4, 0x10($s0)
/* 0A84 */ add.s  $f8, $f4, $f12
/* 0A88 */ swc1   $f8, 0xF0($sp)
/* 0A8C */ lwc1   $f10, 0x14($s0)
/* 0A90 */ sb     $t7, 0x9C($sp)
/* 0A94 */ sb     $zero, 0xA0($sp)
/* 0A98 */ sw     $t4, 0x10($sp)
/* 0A9C */ swc1   $f6, 0x8C($sp)
/* 0AA0 */ jalr   $t9
/* 0AA4 */ swc1   $f10, 0xF4($sp)
/* 0AA8 */ lw     $gp, 0x30($sp)
/* 0AAC */ or     $a0, $s0, $zero
/* 0AB0 */ addiu  $a1, $sp, 0xB8
/* 0AB4 */ lw     $t9, GOT_hitTrackCollect($gp)
/* 0AB8 */ or     $a2, $zero, $zero
/* 0ABC */ jalr   $t9
/* 0AC0 */ nop
/* 0AC4 */ lw     $gp, 0x30($sp)
/* 0AC8 */ addiu  $t3, $sp, 0x4C
/* 0ACC */ sw     $t3, 0x10($sp)
/* 0AD0 */ lw     $t9, GOT_hitTrackMoveSpheres($gp)
/* 0AD4 */ or     $a0, $s0, $zero
/* 0AD8 */ addiu  $a1, $sp, 0xEC
/* 0ADC */ addiu  $a2, $sp, 0xE0
/* 0AE0 */ addiu  $a3, $zero, 0x1
/* 0AE4 */ jalr   $t9
/* 0AE8 */ sw     $zero, 0x14($sp)
/* 0AEC */ lw     $gp, 0x30($sp)
/* 0AF0 */ sw     $v0, 0xDC($sp)
/* 0AF4 */ beqz   $v0, .LB3C
/* 0AF8 */ lw     $v1, GOT_D_8008C958($gp)
/* 0AFC */ lh     $t1, 0x46($s0)
/* 0B00 */ addiu  $at, $zero, 0x3D5
/* 0B04 */ or     $a0, $s0, $zero
/* 0B08 */ bne    $t1, $at, .LB3C
/* 0B0C */ or     $a1, $zero, $zero
/* 0B10 */ addiu  $t9, $zero, 0x2
/* 0B14 */ sb     $t9, 0x26($s1)
/* 0B18 */ lw     $t9, GOT_text($gp)
/* 0B1C */ mtc1   $zero, $f18
/* 0B20 */ or     $a2, $zero, $zero
/* 0B24 */ addiu  $t9, $t9, %lo(Blue_bean_alignToSurface)
/* 0B28 */ addiu  $a3, $sp, 0x4C
/* 0B2C */ jalr   $t9
/* 0B30 */ swc1   $f18, 0xC($s1)
/* 0B34 */ lw     $gp, 0x30($sp)
/* 0B38 */ lw     $v1, GOT_D_8008C958($gp)
.LB3C:
/* 0B3C */ lw     $t2, 0xDC($sp)
/* 0B40 */ bnez   $t2, .LB78
/* 0B44 */ nop
/* 0B48 */ lwc1   $f4, 0x24($s0)
/* 0B4C */ lwc1   $f8, 0x0($v1)
/* 0B50 */ lwc1   $f6, 0xC($s0)
/* 0B54 */ mul.s  $f10, $f4, $f8
/* 0B58 */ lwc1   $f4, 0x2C($s0)
/* 0B5C */ add.s  $f18, $f6, $f10
/* 0B60 */ lwc1   $f10, 0x14($s0)
/* 0B64 */ swc1   $f18, 0xC($s0)
/* 0B68 */ lwc1   $f8, 0x0($v1)
/* 0B6C */ mul.s  $f6, $f4, $f8
/* 0B70 */ add.s  $f18, $f10, $f6
/* 0B74 */ swc1   $f18, 0x14($s0)
.LB78:
/* 0B78 */ b      .LCA0
/* 0B7C */ lh     $v0, 0x1E($s1)
.LB80:
/* 0B80 */ lw     $at, GOT_ro($gp)
/* 0B84 */ lw     $t9, GOT_hitTrackGetHeights($gp)
/* 0B88 */ lw     $a1, 0xC($s0)
/* 0B8C */ lw     $a2, 0x10($s0)
/* 0B90 */ lw     $a3, 0x14($s0)
/* 0B94 */ lwc1   $f0, %lo(ro_38)($at)
/* 0B98 */ sw     $zero, 0x18($sp)
/* 0B9C */ sw     $t8, 0x14($sp)
/* 0BA0 */ sw     $t5, 0x10($sp)
/* 0BA4 */ jalr   $t9
/* 0BA8 */ swc1   $f0, 0xFC($sp)
/* 0BAC */ lw     $gp, 0x30($sp)
/* 0BB0 */ lwc1   $f0, 0xFC($sp)
/* 0BB4 */ or     $a0, $v0, $zero
/* 0BB8 */ blez   $v0, .LC20
/* 0BBC */ or     $v1, $zero, $zero
/* 0BC0 */ lui    $at, 0xBF80
/* 0BC4 */ mtc1   $at, $f16
/* 0BC8 */ mtc1   $zero, $f14
/* 0BCC */ lwc1   $f2, 0x10($s0)
/* 0BD0 */ lw     $v0, 0x110($sp)
.LBD4:
/* 0BD4 */ lw     $t0, 0x0($v0)
/* 0BD8 */ lwc1   $f4, 0x0($t0)
/* 0BDC */ sub.s  $f12, $f4, $f2
/* 0BE0 */ c.lt.s $f12, $f14
/* 0BE4 */ nop
/* 0BE8 */ bc1fl  .LBFC
/* 0BEC */ c.lt.s $f12, $f0
/* 0BF0 */ mul.s  $f12, $f12, $f16
/* 0BF4 */ nop
/* 0BF8 */ c.lt.s $f12, $f0
.LBFC:
/* 0BFC */ nop
/* 0C00 */ bc1fl  .LC14
/* 0C04 */ addiu  $v1, $v1, 0x1
/* 0C08 */ sw     $v1, 0x104($sp)
/* 0C0C */ mov.s  $f0, $f12
/* 0C10 */ addiu  $v1, $v1, 0x1
.LC14:
/* 0C14 */ slt    $at, $v1, $a0
/* 0C18 */ bnez   $at, .LBD4
/* 0C1C */ addiu  $v0, $v0, 0x4
.LC20:
/* 0C20 */ lw     $t6, 0x110($sp)
/* 0C24 */ lw     $v0, 0x104($sp)
/* 0C28 */ beqz   $t6, .LC70
/* 0C2C */ sll    $t7, $v0, 2
/* 0C30 */ addu   $t4, $t6, $t7
/* 0C34 */ lw     $t3, 0x0($t4)
/* 0C38 */ or     $a0, $s0, $zero
/* 0C3C */ addiu  $a2, $zero, 0x1
/* 0C40 */ lwc1   $f8, 0x0($t3)
/* 0C44 */ addiu  $a3, $sp, 0x4C
/* 0C48 */ swc1   $f8, 0x10($s0)
/* 0C4C */ lw     $t1, 0x110($sp)
/* 0C50 */ addu   $t9, $t1, $t7
/* 0C54 */ lw     $a1, 0x0($t9)
/* 0C58 */ lw     $t9, GOT_text($gp)
/* 0C5C */ addiu  $t9, $t9, %lo(Blue_bean_alignToSurface)
/* 0C60 */ jalr   $t9
/* 0C64 */ nop
/* 0C68 */ b      .LC78
/* 0C6C */ lw     $gp, 0x30($sp)
.LC70:
/* 0C70 */ lwc1   $f10, 0x10($s1)
/* 0C74 */ swc1   $f10, 0x10($s0)
.LC78:
/* 0C78 */ lw     $t5, GOT_D_8008C950($gp)
/* 0C7C */ lh     $t2, 0x1E($s1)
/* 0C80 */ lbu    $t5, 0x0($t5)
/* 0C84 */ subu   $t8, $t2, $t5
/* 0C88 */ sh     $t8, 0x1E($s1)
/* 0C8C */ lh     $v0, 0x1E($s1)
/* 0C90 */ bgtz   $v0, .LCA0
/* 0C94 */ nop
/* 0C98 */ sh     $zero, 0x1E($s1)
/* 0C9C */ lh     $v0, 0x1E($s1)
.LCA0:
/* 0CA0 */ bnez   $v0, .LCB8
/* 0CA4 */ nop
/* 0CA8 */ lh     $t0, 0x46($s0)
/* 0CAC */ addiu  $at, $zero, 0x3D6
/* 0CB0 */ beql   $t0, $at, .LED8
/* 0CB4 */ lh     $v0, 0x1E($s1)
.LCB8:
/* 0CB8 */ lw     $t9, GOT_vec3fDistanceXZ($gp)
/* 0CBC */ lw     $a0, 0x134($sp)
/* 0CC0 */ addiu  $a1, $s0, 0x18
/* 0CC4 */ jalr   $t9
/* 0CC8 */ addiu  $a0, $a0, 0x18
/* 0CCC */ lui    $at, 0x41C8
/* 0CD0 */ mtc1   $at, $f6
/* 0CD4 */ lw     $gp, 0x30($sp)
/* 0CD8 */ c.lt.s $f0, $f6
/* 0CDC */ nop
/* 0CE0 */ bc1fl  .LED8
/* 0CE4 */ lh     $v0, 0x1E($s1)
/* 0CE8 */ lw     $t9, GOT_bitTableGet($gp)
/* 0CEC */ addiu  $a0, $zero, 0x910
/* 0CF0 */ jalr   $t9
/* 0CF4 */ nop
/* 0CF8 */ bnez   $v0, .LD88
/* 0CFC */ lw     $gp, 0x30($sp)
/* 0D00 */ lw     $t1, GOT_gDLL_animseq($gp)
/* 0D04 */ lbu    $t7, 0x29($s1)
/* 0D08 */ lw     $t4, GOT_data($gp)
/* 0D0C */ lw     $t1, 0x0($t1)
/* 0D10 */ sll    $t6, $t7, 1
/* 0D14 */ addiu  $t4, $t4, %lo(data_0)
/* 0D18 */ lw     $t9, 0x0($t1)
/* 0D1C */ addu   $t3, $t6, $t4
/* 0D20 */ lh     $a0, 0x0($t3)
/* 0D24 */ lw     $t9, 0x7C($t9)  # gDLL_animseq[30]
/* 0D28 */ or     $a1, $zero, $zero
/* 0D2C */ or     $a2, $zero, $zero
/* 0D30 */ jalr   $t9
/* 0D34 */ nop
/* 0D38 */ lw     $gp, 0x30($sp)
/* 0D3C */ lui    $a1, 0x7
/* 0D40 */ sw     $zero, 0xD0($sp)
/* 0D44 */ lw     $t9, GOT_objSendMessage($gp)
/* 0D48 */ ori    $a1, $a1, 0xA
/* 0D4C */ lw     $a0, 0x134($sp)
/* 0D50 */ or     $a2, $s0, $zero
/* 0D54 */ jalr   $t9
/* 0D58 */ or     $a3, $zero, $zero
/* 0D5C */ lw     $gp, 0x30($sp)
/* 0D60 */ addiu  $a0, $zero, 0x910
/* 0D64 */ addiu  $a1, $zero, 0x1
/* 0D68 */ lw     $t9, GOT_bitTableSet($gp)
/* 0D6C */ jalr   $t9
/* 0D70 */ nop
/* 0D74 */ lbu    $t2, 0x2A($s1)
/* 0D78 */ lw     $gp, 0x30($sp)
/* 0D7C */ ori    $t5, $t2, 0x1
/* 0D80 */ b      .LDA4
/* 0D84 */ sb     $t5, 0x2A($s1)
.LD88:
/* 0D88 */ lw     $t9, GOT_text($gp)
/* 0D8C */ or     $a0, $s0, $zero
/* 0D90 */ lw     $a1, 0x134($sp)
/* 0D94 */ addiu  $t9, $t9, %lo(Blue_bean_collect)
/* 0D98 */ jalr   $t9
/* 0D9C */ or     $a2, $s1, $zero
/* 0DA0 */ lw     $gp, 0x30($sp)
.LDA4:
/* 0DA4 */ lw     $t9, GOT_objHitsOff($gp)
/* 0DA8 */ or     $a0, $s0, $zero
/* 0DAC */ jalr   $t9
/* 0DB0 */ nop
/* 0DB4 */ lw     $gp, 0x30($sp)
/* 0DB8 */ lhu    $a1, 0x22($s1)
/* 0DBC */ sw     $zero, 0x18($sp)
/* 0DC0 */ lw     $t8, GOT_gDLL_amsfx($gp)
/* 0DC4 */ sw     $zero, 0x14($sp)
/* 0DC8 */ sw     $zero, 0x10($sp)
/* 0DCC */ lw     $t8, 0x0($t8)
/* 0DD0 */ or     $a0, $s0, $zero
/* 0DD4 */ addiu  $a2, $zero, 0x7F
/* 0DD8 */ lw     $t0, 0x0($t8)
/* 0DDC */ or     $a3, $zero, $zero
/* 0DE0 */ lw     $t9, 0xC($t0)  # gDLL_amsfx[2]
/* 0DE4 */ jalr   $t9
/* 0DE8 */ nop
/* 0DEC */ lh     $t7, 0x24($s1)
/* 0DF0 */ lw     $gp, 0x30($sp)
/* 0DF4 */ addiu  $t6, $zero, -0x1
/* 0DF8 */ mtc1   $t7, $f18
/* 0DFC */ lw     $t4, GOT_gDLL_partfx($gp)
/* 0E00 */ sw     $t6, 0x10($sp)
/* 0E04 */ cvt.s.w $f4, $f18
/* 0E08 */ lw     $t4, 0x0($t4)
/* 0E0C */ sw     $zero, 0x14($sp)
/* 0E10 */ or     $a0, $s0, $zero
/* 0E14 */ addiu  $a1, $zero, 0x51A
/* 0E18 */ addiu  $a2, $sp, 0x114
/* 0E1C */ swc1   $f4, 0x11C($sp)
/* 0E20 */ lw     $t3, 0x0($t4)
/* 0E24 */ addiu  $a3, $zero, 0x1
/* 0E28 */ lw     $t9, 0x8($t3)  # gDLL_partfx[1]
/* 0E2C */ jalr   $t9
/* 0E30 */ nop
/* 0E34 */ lw     $gp, 0x30($sp)
/* 0E38 */ addiu  $t1, $zero, -0x1
/* 0E3C */ sw     $t1, 0x10($sp)
/* 0E40 */ lw     $t2, GOT_gDLL_partfx($gp)
/* 0E44 */ sw     $zero, 0x14($sp)
/* 0E48 */ or     $a0, $s0, $zero
/* 0E4C */ lw     $t2, 0x0($t2)
/* 0E50 */ addiu  $a1, $zero, 0x51A
/* 0E54 */ addiu  $a2, $sp, 0x114
/* 0E58 */ lw     $t5, 0x0($t2)
/* 0E5C */ addiu  $a3, $zero, 0x1
/* 0E60 */ lw     $t9, 0x8($t5)  # gDLL_partfx[1]
/* 0E64 */ jalr   $t9
/* 0E68 */ nop
/* 0E6C */ lw     $gp, 0x30($sp)
/* 0E70 */ addiu  $t8, $zero, -0x1
/* 0E74 */ sw     $t8, 0x10($sp)
/* 0E78 */ lw     $t0, GOT_gDLL_partfx($gp)
/* 0E7C */ sw     $zero, 0x14($sp)
/* 0E80 */ or     $a0, $s0, $zero
/* 0E84 */ lw     $t0, 0x0($t0)
/* 0E88 */ addiu  $a1, $zero, 0x51A
/* 0E8C */ addiu  $a2, $sp, 0x114
/* 0E90 */ lw     $t7, 0x0($t0)
/* 0E94 */ addiu  $a3, $zero, 0x1
/* 0E98 */ lw     $t9, 0x8($t7)  # gDLL_partfx[1]
/* 0E9C */ jalr   $t9
/* 0EA0 */ nop
/* 0EA4 */ lw     $a0, 0x0($s1)
/* 0EA8 */ lw     $gp, 0x30($sp)
/* 0EAC */ beql   $a0, $zero, .LED8
/* 0EB0 */ lh     $v0, 0x1E($s1)
/* 0EB4 */ lw     $t6, GOT_gDLL_amsfx($gp)
/* 0EB8 */ lw     $t6, 0x0($t6)
/* 0EBC */ lw     $t4, 0x0($t6)
/* 0EC0 */ lw     $t9, 0x1C($t4)  # gDLL_amsfx[6]
/* 0EC4 */ jalr   $t9
/* 0EC8 */ nop
/* 0ECC */ lw     $gp, 0x30($sp)
/* 0ED0 */ sw     $zero, 0x0($s1)
/* 0ED4 */ lh     $v0, 0x1E($s1)
.LED8:
/* 0ED8 */ bnez   $v0, .L105C
/* 0EDC */ nop
/* 0EE0 */ lh     $t3, 0x46($s0)
/* 0EE4 */ addiu  $at, $zero, 0x3D6
/* 0EE8 */ bne    $t3, $at, .L105C
/* 0EEC */ nop
/* 0EF0 */ lw     $t9, GOT_vec3fDistanceXZ($gp)
/* 0EF4 */ lw     $a0, 0x134($sp)
/* 0EF8 */ addiu  $a1, $s0, 0x18
/* 0EFC */ jalr   $t9
/* 0F00 */ addiu  $a0, $a0, 0x18
/* 0F04 */ lui    $at, 0x41A0
/* 0F08 */ mtc1   $at, $f8
/* 0F0C */ lw     $gp, 0x30($sp)
/* 0F10 */ c.lt.s $f0, $f8
/* 0F14 */ nop
/* 0F18 */ bc1f   .LFC8
/* 0F1C */ nop
/* 0F20 */ lw     $t9, GOT_bitTableGet($gp)
/* 0F24 */ addiu  $a0, $zero, 0x1D9
/* 0F28 */ jalr   $t9
/* 0F2C */ nop
/* 0F30 */ bnez   $v0, .LF58
/* 0F34 */ lw     $gp, 0x30($sp)
/* 0F38 */ lw     $t9, GOT_objSendMessage($gp)
/* 0F3C */ lui    $a1, 0x6
/* 0F40 */ ori    $a1, $a1, 0x4
/* 0F44 */ lw     $a0, 0x134($sp)
/* 0F48 */ or     $a2, $s0, $zero
/* 0F4C */ jalr   $t9
/* 0F50 */ addiu  $a3, $zero, 0x1
/* 0F54 */ lw     $gp, 0x30($sp)
.LF58:
/* 0F58 */ lwc1   $f6, 0x24($s0)
/* 0F5C */ lui    $at, 0x41D0
/* 0F60 */ mtc1   $at, $f0
/* 0F64 */ neg.s  $f18, $f6
/* 0F68 */ lwc1   $f10, 0xC($s0)
/* 0F6C */ mul.s  $f4, $f18, $f0
/* 0F70 */ lwc1   $f18, 0x2C($s0)
/* 0F74 */ lwc1   $f6, 0x14($s0)
/* 0F78 */ lw     $t1, GOT_gDLL_amsfx($gp)
/* 0F7C */ or     $a0, $s0, $zero
/* 0F80 */ addiu  $a1, $zero, 0x6BB
/* 0F84 */ addiu  $a2, $zero, 0x7F
/* 0F88 */ add.s  $f8, $f10, $f4
/* 0F8C */ or     $a3, $zero, $zero
/* 0F90 */ neg.s  $f10, $f18
/* 0F94 */ swc1   $f8, 0xC($s0)
/* 0F98 */ mul.s  $f4, $f10, $f0
/* 0F9C */ add.s  $f8, $f6, $f4
/* 0FA0 */ swc1   $f8, 0x14($s0)
/* 0FA4 */ lw     $t1, 0x0($t1)
/* 0FA8 */ sw     $zero, 0x18($sp)
/* 0FAC */ sw     $zero, 0x14($sp)
/* 0FB0 */ sw     $zero, 0x10($sp)
/* 0FB4 */ lw     $t2, 0x0($t1)
/* 0FB8 */ lw     $t9, 0xC($t2)  # gDLL_amsfx[2]
/* 0FBC */ jalr   $t9
/* 0FC0 */ nop
/* 0FC4 */ lw     $gp, 0x30($sp)
.LFC8:
/* 0FC8 */ lw     $t9, GOT_objGetHit($gp)
/* 0FCC */ or     $a0, $s0, $zero
/* 0FD0 */ or     $a1, $zero, $zero
/* 0FD4 */ or     $a2, $zero, $zero
/* 0FD8 */ jalr   $t9
/* 0FDC */ or     $a3, $zero, $zero
/* 0FE0 */ addiu  $at, $zero, 0xF
/* 0FE4 */ bne    $v0, $at, .L1150
/* 0FE8 */ lw     $gp, 0x30($sp)
/* 0FEC */ lw     $t8, GOT_gDLL_amsfx($gp)
/* 0FF0 */ addiu  $t5, $zero, 0xFA
/* 0FF4 */ sh     $t5, 0x1E($s1)
/* 0FF8 */ lw     $t8, 0x0($t8)
/* 0FFC */ sw     $zero, 0x18($sp)
/* 1000 */ sw     $zero, 0x14($sp)
/* 1004 */ sw     $zero, 0x10($sp)
/* 1008 */ lw     $t0, 0x0($t8)
/* 100C */ or     $a0, $s0, $zero
/* 1010 */ addiu  $a1, $zero, 0x6BC
/* 1014 */ lw     $t9, 0xC($t0)  # gDLL_amsfx[2]
/* 1018 */ addiu  $a2, $zero, 0x7F
/* 101C */ or     $a3, $zero, $zero
/* 1020 */ jalr   $t9
/* 1024 */ nop
/* 1028 */ lw     $a0, 0x0($s1)
/* 102C */ lw     $gp, 0x30($sp)
/* 1030 */ beql   $a0, $zero, .L1154
/* 1034 */ lw     $ra, 0x34($sp)
/* 1038 */ lw     $t7, GOT_gDLL_amsfx($gp)
/* 103C */ lw     $t7, 0x0($t7)
/* 1040 */ lw     $t6, 0x0($t7)
/* 1044 */ lw     $t9, 0x1C($t6)  # gDLL_amsfx[6]
/* 1048 */ jalr   $t9
/* 104C */ nop
/* 1050 */ lw     $gp, 0x30($sp)
/* 1054 */ b      .L1150
/* 1058 */ sw     $zero, 0x0($s1)
.L105C:
/* 105C */ beql   $v0, $zero, .L1154
/* 1060 */ lw     $ra, 0x34($sp)
/* 1064 */ lh     $t4, 0x46($s0)
/* 1068 */ addiu  $at, $zero, 0x3D6
/* 106C */ or     $a0, $s0, $zero
/* 1070 */ bnel   $t4, $at, .L1154
/* 1074 */ lw     $ra, 0x34($sp)
/* 1078 */ lw     $t9, GOT_objGetHit($gp)
/* 107C */ or     $a1, $zero, $zero
/* 1080 */ or     $a2, $zero, $zero
/* 1084 */ jalr   $t9
/* 1088 */ or     $a3, $zero, $zero
/* 108C */ addiu  $at, $zero, 0xF
/* 1090 */ bne    $v0, $at, .L1150
/* 1094 */ lw     $gp, 0x30($sp)
/* 1098 */ lw     $t1, GOT_gDLL_partfx($gp)
/* 109C */ addiu  $t3, $zero, -0x1
/* 10A0 */ sw     $t3, 0x10($sp)
/* 10A4 */ lw     $t1, 0x0($t1)
/* 10A8 */ sw     $zero, 0x14($sp)
/* 10AC */ or     $a0, $s0, $zero
/* 10B0 */ lw     $t2, 0x0($t1)
/* 10B4 */ addiu  $a1, $zero, 0x51A
/* 10B8 */ or     $a2, $zero, $zero
/* 10BC */ lw     $t9, 0x8($t2)  # gDLL_partfx[1]
/* 10C0 */ addiu  $a3, $zero, 0x1
/* 10C4 */ jalr   $t9
/* 10C8 */ nop
/* 10CC */ lw     $gp, 0x30($sp)
/* 10D0 */ sw     $zero, 0x10($sp)
/* 10D4 */ sw     $zero, 0x14($sp)
/* 10D8 */ lw     $t5, GOT_gDLL_amsfx($gp)
/* 10DC */ sw     $zero, 0x18($sp)
/* 10E0 */ or     $a0, $s0, $zero
/* 10E4 */ lw     $t5, 0x0($t5)
/* 10E8 */ addiu  $a1, $zero, 0x6BD
/* 10EC */ addiu  $a2, $zero, 0x7F
/* 10F0 */ lw     $t8, 0x0($t5)
/* 10F4 */ or     $a3, $zero, $zero
/* 10F8 */ lw     $t9, 0xC($t8)  # gDLL_amsfx[2]
/* 10FC */ jalr   $t9
/* 1100 */ nop
/* 1104 */ lw     $a0, 0x0($s1)
/* 1108 */ lw     $gp, 0x30($sp)
/* 110C */ beqz   $a0, .L1134
/* 1110 */ nop
/* 1114 */ lw     $t0, GOT_gDLL_amsfx($gp)
/* 1118 */ lw     $t0, 0x0($t0)
/* 111C */ lw     $t7, 0x0($t0)
/* 1120 */ lw     $t9, 0x1C($t7)  # gDLL_amsfx[6]
/* 1124 */ jalr   $t9
/* 1128 */ nop
/* 112C */ lw     $gp, 0x30($sp)
/* 1130 */ sw     $zero, 0x0($s1)
.L1134:
/* 1134 */ lw     $t9, GOT_text($gp)
/* 1138 */ or     $a0, $s0, $zero
/* 113C */ lw     $a1, 0x134($sp)
/* 1140 */ addiu  $t9, $t9, %lo(Blue_bean_collect)
/* 1144 */ jalr   $t9
/* 1148 */ or     $a2, $s1, $zero
/* 114C */ lw     $gp, 0x30($sp)
.L1150:
/* 1150 */ lw     $ra, 0x34($sp)
.L1154:
/* 1154 */ lw     $s0, 0x28($sp)
/* 1158 */ lw     $s1, 0x2C($sp)
/* 115C */ jr     $ra
/* 1160 */ addiu  $sp, $sp, 0x138

# export 2
glabel Blue_bean_update
/* 1164 */ sw     $a0, 0x0($sp)
/* 1168 */ jr     $ra
/* 116C */ nop

# export 3
glabel Blue_bean_print
/* 1170 */ lui    $gp, 0x0
/* 1174 */ ori    $gp, $gp, 0x0
/* 1178 */ nop
/* 117C */ addiu  $sp, $sp, -0x28
/* 1180 */ sw     $ra, 0x24($sp)
/* 1184 */ sw     $gp, 0x20($sp)
/* 1188 */ lw     $v0, 0xB8($a0)
/* 118C */ lh     $t6, 0x14($v0)
/* 1190 */ bnel   $t6, $zero, .L11EC
/* 1194 */ lw     $ra, 0x24($sp)
/* 1198 */ lw     $t7, 0xE0($a0)
/* 119C */ lb     $t8, 0x3F($sp)
/* 11A0 */ addiu  $at, $zero, -0x1
/* 11A4 */ beql   $t7, $zero, .L11C0
/* 11A8 */ lb     $t9, 0x3F($sp)
/* 11AC */ beq    $t8, $at, .L11C8
/* 11B0 */ nop
/* 11B4 */ b      .L11EC
/* 11B8 */ lw     $ra, 0x24($sp)
/* 11BC */ lb     $t9, 0x3F($sp)
.L11C0:
/* 11C0 */ beql   $t9, $zero, .L11EC
/* 11C4 */ lw     $ra, 0x24($sp)
.L11C8:
/* 11C8 */ lw     $t9, GOT_objDrawModel($gp)
/* 11CC */ lw     $t0, 0x38($sp)
/* 11D0 */ lui    $at, 0x3F80
/* 11D4 */ mtc1   $at, $f18
/* 11D8 */ sw     $t0, 0x10($sp)
/* 11DC */ jalr   $t9
/* 11E0 */ swc1   $f18, 0x14($sp)
/* 11E4 */ lw     $gp, 0x20($sp)
/* 11E8 */ lw     $ra, 0x24($sp)
.L11EC:
/* 11EC */ addiu  $sp, $sp, 0x28
/* 11F0 */ jr     $ra
/* 11F4 */ nop

# export 4
glabel Blue_bean_free
/* 11F8 */ lui    $gp, 0x0
/* 11FC */ ori    $gp, $gp, 0x0
/* 1200 */ nop
/* 1204 */ addiu  $sp, $sp, -0x28
/* 1208 */ sw     $ra, 0x1C($sp)
/* 120C */ sw     $gp, 0x18($sp)
/* 1210 */ sw     $a1, 0x2C($sp)
/* 1214 */ lw     $v0, 0xB8($a0)
/* 1218 */ lw     $a1, 0x0($v0)
/* 121C */ beql   $a1, $zero, .L1254
/* 1220 */ lw     $ra, 0x1C($sp)
/* 1224 */ lw     $t6, GOT_gDLL_amsfx($gp)
/* 1228 */ sw     $v0, 0x24($sp)
/* 122C */ or     $a0, $a1, $zero
/* 1230 */ lw     $t6, 0x0($t6)
/* 1234 */ lw     $t7, 0x0($t6)
/* 1238 */ lw     $t9, 0x1C($t7)  # gDLL_amsfx[6]
/* 123C */ jalr   $t9
/* 1240 */ nop
/* 1244 */ lw     $v0, 0x24($sp)
/* 1248 */ lw     $gp, 0x18($sp)
/* 124C */ sw     $zero, 0x0($v0)
/* 1250 */ lw     $ra, 0x1C($sp)
.L1254:
/* 1254 */ addiu  $sp, $sp, 0x28
/* 1258 */ jr     $ra
/* 125C */ nop

# export 5
glabel Blue_bean_getModelFlags
/* 1260 */ sw     $a0, 0x0($sp)
/* 1264 */ or     $v0, $zero, $zero
/* 1268 */ jr     $ra
/* 126C */ nop

# export 6
glabel Blue_bean_getStateSize
/* 1270 */ sw     $a0, 0x0($sp)
/* 1274 */ sw     $a1, 0x4($sp)
/* 1278 */ addiu  $v0, $zero, 0x2C
/* 127C */ jr     $ra
/* 1280 */ nop

# gives the player the scarab amount of its type; the object goes after 80 ticks
glabel Blue_bean_collect
/* 1284 */ lui    $gp, 0x0
/* 1288 */ ori    $gp, $gp, 0x0
/* 128C */ nop
/* 1290 */ addiu  $sp, $sp, -0x28
/* 1294 */ sw     $ra, 0x1C($sp)
/* 1298 */ sw     $gp, 0x18($sp)
/* 129C */ sw     $a0, 0x28($sp)
/* 12A0 */ addiu  $v0, $sp, 0x24
/* 12A4 */ or     $a3, $a1, $zero
/* 12A8 */ lw     $t6, GOT_data($gp)
/* 12AC */ or     $a0, $a3, $zero
/* 12B0 */ addiu  $t6, $t6, %lo(data_20)
/* 12B4 */ lw     $at, 0x0($t6)
/* 12B8 */ sw     $at, 0x0($v0)
/* 12BC */ lbu    $t0, 0x29($a2)
/* 12C0 */ addu   $t1, $v0, $t0
/* 12C4 */ lbu    $a1, 0x0($t1)
/* 12C8 */ sw     $a2, 0x30($sp)
/* 12CC */ lw     $t2, 0x68($a3)
/* 12D0 */ lw     $t3, 0x0($t2)
/* 12D4 */ lw     $t9, 0x50($t3)
/* 12D8 */ jalr   $t9
/* 12DC */ nop
/* 12E0 */ lw     $a2, 0x30($sp)
/* 12E4 */ lw     $gp, 0x18($sp)
/* 12E8 */ addiu  $t4, $zero, 0x50
/* 12EC */ sh     $t4, 0x14($a2)
/* 12F0 */ sh     $zero, 0x18($a2)
/* 12F4 */ lw     $ra, 0x1C($sp)
/* 12F8 */ addiu  $sp, $sp, 0x28
/* 12FC */ jr     $ra
/* 1300 */ nop

# turns it to the ground below, to a wall it hit, or away from a wall
glabel Blue_bean_alignToSurface
/* 1304 */ lui    $gp, 0x0
/* 1308 */ ori    $gp, $gp, 0x0
/* 130C */ nop
/* 1310 */ addiu  $sp, $sp, -0x68
/* 1314 */ sw     $s0, 0x1C($sp)
/* 1318 */ sw     $a2, 0x70($sp)
/* 131C */ andi   $t6, $a2, 0xFF
/* 1320 */ or     $a2, $t6, $zero
/* 1324 */ or     $s0, $a0, $zero
/* 1328 */ sw     $ra, 0x24($sp)
/* 132C */ sw     $gp, 0x20($sp)
/* 1330 */ sdc1   $f20, 0x10($sp)
/* 1334 */ sw     $a1, 0x6C($sp)
/* 1338 */ addiu  $at, $zero, 0x1
/* 133C */ lw     $v1, 0xB8($s0)
/* 1340 */ bne    $a2, $at, .L1368
/* 1344 */ or     $v0, $a2, $zero
/* 1348 */ lw     $t7, 0x6C($sp)
/* 134C */ lwc1   $f4, 0x4($t7)
/* 1350 */ swc1   $f4, 0x40($sp)
/* 1354 */ lwc1   $f6, 0x8($t7)
/* 1358 */ swc1   $f6, 0x44($sp)
/* 135C */ lwc1   $f8, 0xC($t7)
/* 1360 */ b      .L1440
/* 1364 */ swc1   $f8, 0x48($sp)
.L1368:
/* 1368 */ bnez   $v0, .L138C
/* 136C */ addiu  $at, $zero, 0x2
/* 1370 */ lwc1   $f10, 0x0($a3)
/* 1374 */ swc1   $f10, 0x40($sp)
/* 1378 */ lwc1   $f18, 0x4($a3)
/* 137C */ swc1   $f18, 0x44($sp)
/* 1380 */ lwc1   $f4, 0x8($a3)
/* 1384 */ b      .L1440
/* 1388 */ swc1   $f4, 0x48($sp)
.L138C:
/* 138C */ bnel   $v0, $at, .L1444
/* 1390 */ mtc1   $zero, $f0
/* 1394 */ lwc1   $f6, 0x0($a3)
/* 1398 */ mtc1   $zero, $f4
/* 139C */ swc1   $f6, 0x24($s0)
/* 13A0 */ lwc1   $f8, 0x8($a3)
/* 13A4 */ lwc1   $f2, 0x24($s0)
/* 13A8 */ swc1   $f8, 0x2C($s0)
/* 13AC */ mul.s  $f10, $f2, $f2
/* 13B0 */ lwc1   $f16, 0x2C($s0)
/* 13B4 */ mul.s  $f18, $f16, $f16
/* 13B8 */ add.s  $f20, $f10, $f18
/* 13BC */ c.eq.s $f20, $f4
/* 13C0 */ nop
/* 13C4 */ bc1tl  .L13FC
/* 13C8 */ add.s  $f0, $f20, $f20
/* 13CC */ lw     $t9, GOT_sqrtf($gp)
/* 13D0 */ mov.s  $f12, $f20
/* 13D4 */ sw     $v1, 0x34($sp)
/* 13D8 */ jalr   $t9
/* 13DC */ sw     $a3, 0x74($sp)
/* 13E0 */ lw     $gp, 0x20($sp)
/* 13E4 */ lw     $v1, 0x34($sp)
/* 13E8 */ lw     $a3, 0x74($sp)
/* 13EC */ mov.s  $f20, $f0
/* 13F0 */ lwc1   $f2, 0x24($s0)
/* 13F4 */ lwc1   $f16, 0x2C($s0)
/* 13F8 */ add.s  $f0, $f20, $f20
.L13FC:
/* 13FC */ div.s  $f6, $f2, $f0
/* 1400 */ div.s  $f8, $f16, $f0
/* 1404 */ swc1   $f6, 0x24($s0)
/* 1408 */ lwc1   $f10, 0x24($s0)
/* 140C */ swc1   $f8, 0x2C($s0)
/* 1410 */ swc1   $f10, 0x4($v1)
/* 1414 */ lwc1   $f18, 0x2C($s0)
/* 1418 */ swc1   $f18, 0x8($v1)
/* 141C */ lw     $t9, GOT_arctan2f($gp)
/* 1420 */ lwc1   $f14, 0x8($a3)
/* 1424 */ lwc1   $f12, 0x0($a3)
/* 1428 */ neg.s  $f14, $f14
/* 142C */ jalr   $t9
/* 1430 */ neg.s  $f12, $f12
/* 1434 */ lw     $gp, 0x20($sp)
/* 1438 */ b      .L1530
/* 143C */ sh     $v0, 0x0($s0)
.L1440:
/* 1440 */ mtc1   $zero, $f0
.L1444:
/* 1444 */ lui    $at, 0x3F80
/* 1448 */ mtc1   $at, $f4
/* 144C */ lw     $t9, GOT_vec3fRotate($gp)
/* 1450 */ sh     $zero, 0x54($sp)
/* 1454 */ sh     $zero, 0x52($sp)
/* 1458 */ swc1   $f0, 0x5C($sp)
/* 145C */ swc1   $f0, 0x60($sp)
/* 1460 */ swc1   $f0, 0x64($sp)
/* 1464 */ swc1   $f4, 0x58($sp)
/* 1468 */ lh     $t8, 0x0($s0)
/* 146C */ sw     $a3, 0x74($sp)
/* 1470 */ addiu  $a0, $sp, 0x50
/* 1474 */ addiu  $a1, $sp, 0x40
/* 1478 */ jalr   $t9
/* 147C */ sh     $t8, 0x50($sp)
/* 1480 */ lw     $t9, 0x6C($sp)
/* 1484 */ lw     $gp, 0x20($sp)
/* 1488 */ lw     $a3, 0x74($sp)
/* 148C */ beql   $t9, $zero, .L14DC
/* 1490 */ sh     $zero, 0x4($s0)
/* 1494 */ lw     $t9, GOT_arctan2f($gp)
/* 1498 */ lwc1   $f12, 0x40($sp)
/* 149C */ lwc1   $f14, 0x44($sp)
/* 14A0 */ jalr   $t9
/* 14A4 */ nop
/* 14A8 */ lw     $gp, 0x20($sp)
/* 14AC */ sw     $v0, 0x3C($sp)
/* 14B0 */ lwc1   $f12, 0x48($sp)
/* 14B4 */ lw     $t9, GOT_arctan2f($gp)
/* 14B8 */ lwc1   $f14, 0x44($sp)
/* 14BC */ jalr   $t9
/* 14C0 */ nop
/* 14C4 */ lw     $gp, 0x20($sp)
/* 14C8 */ sh     $v0, 0x2($s0)
/* 14CC */ lw     $t0, 0x3C($sp)
/* 14D0 */ b      .L1530
/* 14D4 */ sh     $t0, 0x4($s0)
/* 14D8 */ sh     $zero, 0x4($s0)
.L14DC:
/* 14DC */ lw     $t9, GOT_arctan2f($gp)
/* 14E0 */ lwc1   $f8, 0x0($a3)
/* 14E4 */ lwc1   $f6, 0x8($a3)
/* 14E8 */ lwc1   $f14, 0x4($a3)
/* 14EC */ sw     $a3, 0x74($sp)
/* 14F0 */ jalr   $t9
/* 14F4 */ add.s  $f12, $f6, $f8
/* 14F8 */ lw     $gp, 0x20($sp)
/* 14FC */ lw     $a3, 0x74($sp)
/* 1500 */ sh     $v0, 0x2($s0)
/* 1504 */ lh     $v1, 0x2($s0)
/* 1508 */ bgez   $v1, .L1514
/* 150C */ negu   $t1, $v1
/* 1510 */ sh     $t1, 0x2($s0)
.L1514:
/* 1514 */ lw     $t9, GOT_arctan2f($gp)
/* 1518 */ lwc1   $f12, 0x0($a3)
/* 151C */ lwc1   $f14, 0x8($a3)
/* 1520 */ jalr   $t9
/* 1524 */ nop
/* 1528 */ lw     $gp, 0x20($sp)
/* 152C */ sh     $v0, 0x0($s0)
.L1530:
/* 1530 */ lw     $ra, 0x24($sp)
/* 1534 */ ldc1   $f20, 0x10($sp)
/* 1538 */ lw     $s0, 0x1C($sp)
/* 153C */ jr     $ra
/* 1540 */ addiu  $sp, $sp, 0x68

# sphere test from the last place; moves it to the contact and returns 1
glabel Blue_bean_collide
/* 1544 */ lui    $gp, 0x0
/* 1548 */ ori    $gp, $gp, 0x0
/* 154C */ nop
/* 1550 */ addiu  $sp, $sp, -0x120
/* 1554 */ sw     $s0, 0x1C($sp)
/* 1558 */ or     $s0, $a0, $zero
/* 155C */ sw     $ra, 0x24($sp)
/* 1560 */ sw     $gp, 0x20($sp)
/* 1564 */ lw     $v1, 0x54($s0)
/* 1568 */ addiu  $a0, $sp, 0x3C
/* 156C */ addiu  $a1, $sp, 0xC0
/* 1570 */ beqz   $v1, .L15D4
/* 1574 */ nop
/* 1578 */ lwc1   $f4, 0xC($s0)
/* 157C */ addiu  $t7, $zero, -0x1
/* 1580 */ addiu  $t8, $zero, 0x3
/* 1584 */ swc1   $f4, 0xF0($sp)
/* 1588 */ lwc1   $f6, 0x10($s0)
/* 158C */ addiu  $t9, $zero, 0x1
/* 1590 */ swc1   $f6, 0xF4($sp)
/* 1594 */ lwc1   $f8, 0x14($s0)
/* 1598 */ swc1   $f8, 0xF8($sp)
/* 159C */ lwc1   $f10, 0x80($s0)
/* 15A0 */ swc1   $f10, 0xC0($sp)
/* 15A4 */ lwc1   $f16, 0x84($s0)
/* 15A8 */ swc1   $f16, 0xC4($sp)
/* 15AC */ lwc1   $f18, 0x88($s0)
/* 15B0 */ swc1   $f18, 0xC8($sp)
/* 15B4 */ lh     $t6, 0x52($v1)
/* 15B8 */ sb     $t7, 0xA4($sp)
/* 15BC */ sb     $t8, 0xA8($sp)
/* 15C0 */ mtc1   $t6, $f4
/* 15C4 */ nop
/* 15C8 */ cvt.s.w $f6, $f4
/* 15CC */ b      .L15DC
/* 15D0 */ swc1   $f6, 0x94($sp)
.L15D4:
/* 15D4 */ b      .L178C
/* 15D8 */ or     $v0, $zero, $zero
.L15DC:
/* 15DC */ sw     $t9, 0x10($sp)
/* 15E0 */ lw     $t9, GOT_geomBoxOfSpheres($gp)
/* 15E4 */ addiu  $a2, $sp, 0xF0
/* 15E8 */ addiu  $a3, $sp, 0x94
/* 15EC */ jalr   $t9
/* 15F0 */ sw     $v1, 0x38($sp)
/* 15F4 */ lw     $gp, 0x20($sp)
/* 15F8 */ lw     $v1, 0x38($sp)
/* 15FC */ or     $a0, $s0, $zero
/* 1600 */ lw     $t9, GOT_hitTrackCollect($gp)
/* 1604 */ addiu  $a1, $sp, 0x3C
/* 1608 */ lbu    $a2, 0xA1($v1)
/* 160C */ jalr   $t9
/* 1610 */ nop
/* 1614 */ lw     $gp, 0x20($sp)
/* 1618 */ addiu  $t0, $sp, 0x54
/* 161C */ sw     $t0, 0x10($sp)
/* 1620 */ lw     $t9, GOT_hitTrackMoveSpheres($gp)
/* 1624 */ or     $a0, $s0, $zero
/* 1628 */ addiu  $a1, $sp, 0xC0
/* 162C */ addiu  $a2, $sp, 0xF0
/* 1630 */ addiu  $a3, $zero, 0x1
/* 1634 */ jalr   $t9
/* 1638 */ sw     $zero, 0x14($sp)
/* 163C */ andi   $a0, $v0, 0xFF
/* 1640 */ lw     $gp, 0x20($sp)
/* 1644 */ lw     $v1, 0x38($sp)
/* 1648 */ beqz   $a0, .L1788
/* 164C */ addiu  $t0, $sp, 0x54
/* 1650 */ andi   $t1, $a0, 0x1
/* 1654 */ beqz   $t1, .L1664
/* 1658 */ or     $v0, $a0, $zero
/* 165C */ b      .L1688
/* 1660 */ or     $a0, $zero, $zero
.L1664:
/* 1664 */ andi   $t2, $v0, 0x2
/* 1668 */ beqz   $t2, .L1678
/* 166C */ andi   $t3, $v0, 0x4
/* 1670 */ b      .L1688
/* 1674 */ addiu  $a0, $zero, 0x1
.L1678:
/* 1678 */ beqz   $t3, .L1688
/* 167C */ addiu  $a0, $zero, 0x3
/* 1680 */ b      .L1688
/* 1684 */ addiu  $a0, $zero, 0x2
.L1688:
/* 1688 */ addu   $t4, $t0, $a0
/* 168C */ lb     $t5, 0x50($t4)
/* 1690 */ sll    $t6, $a0, 2
/* 1694 */ subu   $t6, $t6, $a0
/* 1698 */ sll    $t7, $t6, 2
/* 169C */ addiu  $t8, $sp, 0xF0
/* 16A0 */ addu   $a1, $t7, $t8
/* 16A4 */ sb     $t5, 0x9C($v1)
/* 16A8 */ lwc1   $f8, 0x0($a1)
/* 16AC */ sll    $t9, $a0, 4
/* 16B0 */ lw     $a2, GOT_bss($gp)
/* 16B4 */ swc1   $f8, 0x34($v1)
/* 16B8 */ lwc1   $f10, 0x4($a1)
/* 16BC */ addu   $v0, $t0, $t9
/* 16C0 */ sll    $t1, $a0, 2
/* 16C4 */ swc1   $f10, 0x38($v1)
/* 16C8 */ lwc1   $f16, 0x8($a1)
/* 16CC */ addu   $t2, $t0, $t1
/* 16D0 */ addiu  $a2, $a2, %lo(bss_0)
/* 16D4 */ swc1   $f16, 0x3C($v1)
/* 16D8 */ lw     $t3, 0x58($t2)
/* 16DC */ lwc1   $f18, 0x0($v0)
/* 16E0 */ lwc1   $f4, 0x4($v0)
/* 16E4 */ lwc1   $f6, 0x8($v0)
/* 16E8 */ lwc1   $f8, 0xC($v0)
/* 16EC */ swc1   $f18, 0x0($a2)
/* 16F0 */ swc1   $f4, 0x4($a2)
/* 16F4 */ swc1   $f6, 0x8($a2)
/* 16F8 */ beqz   $t3, .L1744
/* 16FC */ swc1   $f8, 0xC($a2)
/* 1700 */ lb     $t4, 0x9D($v1)
/* 1704 */ lwc1   $f10, 0x34($v1)
/* 1708 */ addiu  $v0, $zero, 0x1
/* 170C */ ori    $t5, $t4, 0x2
/* 1710 */ sb     $t5, 0x9D($v1)
/* 1714 */ swc1   $f10, 0xC($s0)
/* 1718 */ lwc1   $f16, 0x38($v1)
/* 171C */ lwc1   $f4, 0x80($s0)
/* 1720 */ swc1   $f16, 0x10($s0)
/* 1724 */ lwc1   $f18, 0x3C($v1)
/* 1728 */ swc1   $f18, 0x14($s0)
/* 172C */ swc1   $f4, 0x10($v1)
/* 1730 */ lwc1   $f6, 0x84($s0)
/* 1734 */ swc1   $f6, 0x14($v1)
/* 1738 */ lwc1   $f8, 0x88($s0)
/* 173C */ b      .L178C
/* 1740 */ swc1   $f8, 0x18($v1)
.L1744:
/* 1744 */ lb     $t6, 0x9D($v1)
/* 1748 */ lwc1   $f10, 0x34($v1)
/* 174C */ addiu  $v0, $zero, 0x1
/* 1750 */ ori    $t7, $t6, 0x1
/* 1754 */ sb     $t7, 0x9D($v1)
/* 1758 */ swc1   $f10, 0xC($s0)
/* 175C */ lwc1   $f16, 0x38($v1)
/* 1760 */ lwc1   $f4, 0x80($s0)
/* 1764 */ swc1   $f16, 0x10($s0)
/* 1768 */ lwc1   $f18, 0x3C($v1)
/* 176C */ swc1   $f18, 0x14($s0)
/* 1770 */ swc1   $f4, 0x10($v1)
/* 1774 */ lwc1   $f6, 0x84($s0)
/* 1778 */ swc1   $f6, 0x14($v1)
/* 177C */ lwc1   $f8, 0x88($s0)
/* 1780 */ b      .L178C
/* 1784 */ swc1   $f8, 0x18($v1)
.L1788:
/* 1788 */ or     $v0, $zero, $zero
.L178C:
/* 178C */ lw     $ra, 0x24($sp)
/* 1790 */ lw     $s0, 0x1C($sp)
/* 1794 */ addiu  $sp, $sp, 0x120
/* 1798 */ jr     $ra
/* 179C */ nop

dll_rodata
ro_0:
    .asciz "fy %f %f\n"
    .balign 4
    .asciz "Crashed\n"
    .balign 4
ro_18:
    .word 0xBD75C28F  # -0.06f
ro_1C:
    .word 0x3E19999A  # 0.15f
ro_20:
    .word 0x3F266666  # 0.65f
ro_24:
    .word 0x3F99999A  # 1.2f
ro_28:
    .word 0x3EE66666  # 0.45f
ro_2C:
    .word 0x3E4CCCCD  # 0.2f
ro_30:
    .word 0x400CCCCD  # 2.2f
ro_34:
    .word 0x461C4000  # 10000f
ro_38:
    .word 0x461C4000  # 10000f
    .word 0x00000000

dll_data
data_0:
    .word 0x04510452
    .word 0x04530453
data_8:
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
data_14:
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
data_20:
    .word 0x01050A32
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000

dll_bss
bss_0: .space 0x10
