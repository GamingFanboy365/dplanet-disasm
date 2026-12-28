# DLL 448 (id 0x80EF): CCcage (objects: CCcage)
# text 0xC40, rodata 0x40, data 0x0, bss 0x0
.include "dll.inc"

dll_header 7, 1, 0
dll_ctor   CCcage_ctor
dll_dtor   CCcage_dtor
dll_export CCcage_setup  # 0
dll_export CCcage_control  # 1
dll_export CCcage_update  # 2
dll_export CCcage_print  # 3
dll_export CCcage_free  # 4
dll_export CCcage_getModelFlags  # 5
dll_export CCcage_getStateSize  # 6
dll_header_end

dll_got
got_import bitTableGet, 0x10
got_import objFindNearestInGroup, 0x14
got_import gDLL_animseq, 0x18
got_import D_8008C958, 0x1C
got_import objGetHit, 0x20
got_import gDLL_amsfx, 0x24
got_import bitTableSet, 0x28
got_import objAdvanceAnim, 0x2C
got_import objDrawModel, 0x30
got_import vec3fRotateYpr, 0x34
got_import gDLL_partfx, 0x38
got_import objGetPlayer, 0x3C
dll_gp_relocs
    .word CCcage_setup
    .word CCcage_control
    .word CCcage_print
    .word CCcage_placeContent
    .word CCcage_hitGround
    .word CCcage_push
dll_data_relocs
dll_got_end

dll_text

glabel CCcage_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel CCcage_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel CCcage_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x28
/* 0028 */ sw     $a2, 0x30($sp)
/* 002C */ mtc1   $zero, $f0
/* 0030 */ or     $a2, $a0, $zero
/* 0034 */ sw     $ra, 0x1C($sp)
/* 0038 */ sw     $gp, 0x18($sp)
/* 003C */ sw     $a0, 0x28($sp)
/* 0040 */ addiu  $v0, $zero, 0x2
/* 0044 */ lw     $v1, 0xB8($a2)
/* 0048 */ lui    $at, 0x40C0
/* 004C */ mtc1   $at, $f4
/* 0050 */ lui    $at, 0x40E0
/* 0054 */ mtc1   $at, $f6
/* 0058 */ sb     $v0, 0x2($v1)
/* 005C */ swc1   $f0, 0xC($v1)
/* 0060 */ sb     $v0, 0x3($v1)
/* 0064 */ swc1   $f0, 0x10($v1)
/* 0068 */ swc1   $f4, 0x4($v1)
/* 006C */ swc1   $f6, 0x8($v1)
/* 0070 */ lbu    $t6, 0x1A($a1)
/* 0074 */ addiu  $a0, $zero, 0x3C3
/* 0078 */ sll    $t7, $t6, 8
/* 007C */ sh     $t7, 0x0($a2)
/* 0080 */ lw     $t9, GOT_bitTableGet($gp)
/* 0084 */ sw     $a2, 0x28($sp)
/* 0088 */ sw     $v1, 0x24($sp)
/* 008C */ jalr   $t9
/* 0090 */ nop
/* 0094 */ lw     $gp, 0x18($sp)
/* 0098 */ lw     $v1, 0x24($sp)
/* 009C */ beqz   $v0, .LB0
/* 00A0 */ lw     $a2, 0x28($sp)
/* 00A4 */ addiu  $t8, $zero, 0x1
/* 00A8 */ b      .LB4
/* 00AC */ sb     $t8, 0x1($v1)
.LB0:
/* 00B0 */ sb     $zero, 0x1($v1)
.LB4:
/* 00B4 */ mtc1   $zero, $f8
/* 00B8 */ nop
/* 00BC */ swc1   $f8, 0x3C($v1)
/* 00C0 */ lhu    $t9, 0xB0($a2)
/* 00C4 */ ori    $t0, $t9, 0x6000
/* 00C8 */ sh     $t0, 0xB0($a2)
/* 00CC */ lw     $ra, 0x1C($sp)
/* 00D0 */ jr     $ra
/* 00D4 */ addiu  $sp, $sp, 0x28

# export 1
glabel CCcage_control
/* 00D8 */ lui    $gp, 0x0
/* 00DC */ ori    $gp, $gp, 0x0
/* 00E0 */ nop
/* 00E4 */ addiu  $sp, $sp, -0x60
/* 00E8 */ sw     $s1, 0x28($sp)
/* 00EC */ or     $s1, $a0, $zero
/* 00F0 */ sw     $ra, 0x34($sp)
/* 00F4 */ sw     $gp, 0x30($sp)
/* 00F8 */ sw     $s2, 0x2C($sp)
/* 00FC */ sw     $s0, 0x24($sp)
/* 0100 */ lui    $at, 0x42C8
/* 0104 */ mtc1   $at, $f4
/* 0108 */ nop
/* 010C */ swc1   $f4, 0x5C($sp)
/* 0110 */ lw     $t6, 0x4C($s1)
/* 0114 */ lw     $s2, 0xB8($s1)
/* 0118 */ sw     $t6, 0x4C($sp)
/* 011C */ lw     $t7, 0x14($s2)
/* 0120 */ bnel   $t7, $zero, .L17C
/* 0124 */ lw     $t8, 0x18($s2)
/* 0128 */ lw     $t9, GOT_objFindNearestInGroup($gp)
/* 012C */ addiu  $a0, $zero, 0x28
/* 0130 */ or     $a1, $s1, $zero
/* 0134 */ jalr   $t9
/* 0138 */ addiu  $a2, $sp, 0x5C
/* 013C */ lw     $gp, 0x30($sp)
/* 0140 */ beqz   $v0, .L88C
/* 0144 */ sw     $v0, 0x14($s2)
/* 0148 */ lwc1   $f6, 0xC($v0)
/* 014C */ lwc1   $f8, 0xC($s1)
/* 0150 */ sub.s  $f10, $f6, $f8
/* 0154 */ swc1   $f10, 0x1C($s2)
/* 0158 */ lwc1   $f4, 0x10($s1)
/* 015C */ lwc1   $f18, 0x10($v0)
/* 0160 */ sub.s  $f6, $f18, $f4
/* 0164 */ swc1   $f6, 0x20($s2)
/* 0168 */ lwc1   $f10, 0x14($s1)
/* 016C */ lwc1   $f8, 0x14($v0)
/* 0170 */ sub.s  $f18, $f8, $f10
/* 0174 */ swc1   $f18, 0x24($s2)
/* 0178 */ lw     $t8, 0x18($s2)
.L17C:
/* 017C */ bnel   $t8, $zero, .L1D8
/* 0180 */ lbu    $v0, 0x1($s2)
/* 0184 */ lw     $t9, GOT_objFindNearestInGroup($gp)
/* 0188 */ addiu  $a0, $zero, 0x5
/* 018C */ or     $a1, $s1, $zero
/* 0190 */ jalr   $t9
/* 0194 */ addiu  $a2, $sp, 0x5C
/* 0198 */ lw     $gp, 0x30($sp)
/* 019C */ beqz   $v0, .L88C
/* 01A0 */ sw     $v0, 0x18($s2)
/* 01A4 */ lwc1   $f4, 0xC($v0)
/* 01A8 */ lwc1   $f6, 0xC($s1)
/* 01AC */ sub.s  $f8, $f4, $f6
/* 01B0 */ swc1   $f8, 0x28($s2)
/* 01B4 */ lwc1   $f18, 0x10($s1)
/* 01B8 */ lwc1   $f10, 0x10($v0)
/* 01BC */ sub.s  $f4, $f10, $f18
/* 01C0 */ swc1   $f4, 0x2C($s2)
/* 01C4 */ lwc1   $f8, 0x14($s1)
/* 01C8 */ lwc1   $f6, 0x14($v0)
/* 01CC */ sub.s  $f10, $f6, $f8
/* 01D0 */ swc1   $f10, 0x30($s2)
/* 01D4 */ lbu    $v0, 0x1($s2)
.L1D8:
/* 01D8 */ beqz   $v0, .L2A4
/* 01DC */ addiu  $at, $zero, 0x1
/* 01E0 */ beq    $v0, $at, .L200
/* 01E4 */ addiu  $at, $zero, 0x2
/* 01E8 */ beq    $v0, $at, .L714
/* 01EC */ addiu  $at, $zero, 0x3
/* 01F0 */ beq    $v0, $at, .L86C
/* 01F4 */ nop
/* 01F8 */ b      .L86C
/* 01FC */ nop
.L200:
/* 0200 */ lw     $t9, GOT_text($gp)
/* 0204 */ or     $a0, $s1, $zero
/* 0208 */ addiu  $t9, $t9, %lo(CCcage_hitGround)
/* 020C */ jalr   $t9
/* 0210 */ nop
/* 0214 */ lui    $at, 0x3F80
/* 0218 */ mtc1   $at, $f18
/* 021C */ lw     $gp, 0x30($sp)
/* 0220 */ addiu  $a0, $zero, 0x3B0
/* 0224 */ swc1   $f18, 0x3C($s2)
/* 0228 */ lw     $t9, GOT_bitTableGet($gp)
/* 022C */ jalr   $t9
/* 0230 */ nop
/* 0234 */ bnez   $v0, .L298
/* 0238 */ lw     $gp, 0x30($sp)
/* 023C */ or     $s0, $zero, $zero
.L240:
/* 0240 */ lw     $t9, GOT_text($gp)
/* 0244 */ or     $a0, $s1, $zero
/* 0248 */ or     $a1, $s0, $zero
/* 024C */ addiu  $t9, $t9, %lo(CCcage_placeContent)
/* 0250 */ jalr   $t9
/* 0254 */ nop
/* 0258 */ addiu  $s0, $s0, 0x1
/* 025C */ sll    $t9, $s0, 16
/* 0260 */ sra    $s0, $t9, 16
/* 0264 */ slti   $at, $s0, 0x2
/* 0268 */ bnez   $at, .L240
/* 026C */ lw     $gp, 0x30($sp)
/* 0270 */ lw     $t1, GOT_gDLL_animseq($gp)
/* 0274 */ or     $a0, $zero, $zero
/* 0278 */ lw     $a1, 0x14($s2)
/* 027C */ lw     $t1, 0x0($t1)
/* 0280 */ addiu  $a2, $zero, -0x1
/* 0284 */ lw     $t2, 0x0($t1)
/* 0288 */ lw     $t9, 0x48($t2)  # gDLL_animseq[17]
/* 028C */ jalr   $t9
/* 0290 */ nop
/* 0294 */ lw     $gp, 0x30($sp)
.L298:
/* 0298 */ addiu  $t3, $zero, 0x3
/* 029C */ b      .L86C
/* 02A0 */ sb     $t3, 0x1($s2)
.L2A4:
/* 02A4 */ lh     $t4, 0x2($s1)
/* 02A8 */ bgtzl  $t4, .L2FC
/* 02AC */ lbu    $t6, 0x2($s2)
/* 02B0 */ lbu    $t5, 0x2($s2)
/* 02B4 */ lui    $at, 0x4120
/* 02B8 */ mtc1   $at, $f0
/* 02BC */ mtc1   $t5, $f4
/* 02C0 */ lui    $at, 0x4F80
/* 02C4 */ bgez   $t5, .L2D8
/* 02C8 */ cvt.s.w $f6, $f4
/* 02CC */ mtc1   $at, $f8
/* 02D0 */ nop
/* 02D4 */ add.s  $f6, $f6, $f8
.L2D8:
/* 02D8 */ lw     $at, GOT_D_8008C958($gp)
/* 02DC */ lwc1   $f8, 0x4($s2)
/* 02E0 */ lwc1   $f10, 0x0($at)
/* 02E4 */ mul.s  $f18, $f6, $f10
/* 02E8 */ div.s  $f4, $f18, $f0
/* 02EC */ add.s  $f6, $f8, $f4
/* 02F0 */ b      .L33C
/* 02F4 */ swc1   $f6, 0x4($s2)
/* 02F8 */ lbu    $t6, 0x2($s2)
.L2FC:
/* 02FC */ lui    $at, 0x4120
/* 0300 */ mtc1   $at, $f0
/* 0304 */ mtc1   $t6, $f10
/* 0308 */ lui    $at, 0x4F80
/* 030C */ bgez   $t6, .L320
/* 0310 */ cvt.s.w $f18, $f10
/* 0314 */ mtc1   $at, $f8
/* 0318 */ nop
/* 031C */ add.s  $f18, $f18, $f8
.L320:
/* 0320 */ lw     $at, GOT_D_8008C958($gp)
/* 0324 */ lwc1   $f8, 0x4($s2)
/* 0328 */ lwc1   $f4, 0x0($at)
/* 032C */ mul.s  $f6, $f18, $f4
/* 0330 */ div.s  $f10, $f6, $f0
/* 0334 */ sub.s  $f18, $f8, $f10
/* 0338 */ swc1   $f18, 0x4($s2)
.L33C:
/* 033C */ lw     $at, GOT_D_8008C958($gp)
/* 0340 */ lh     $t7, 0x2($s1)
/* 0344 */ lwc1   $f4, 0x4($s2)
/* 0348 */ lwc1   $f6, 0x0($at)
/* 034C */ mtc1   $t7, $f10
/* 0350 */ lh     $t1, 0x4($s1)
/* 0354 */ mul.s  $f8, $f4, $f6
/* 0358 */ cvt.s.w $f18, $f10
/* 035C */ add.s  $f4, $f18, $f8
/* 0360 */ trunc.w.s $f6, $f4
/* 0364 */ mfc1   $t0, $f6
/* 0368 */ bgtz   $t1, .L3B0
/* 036C */ sh     $t0, 0x2($s1)
/* 0370 */ lbu    $t2, 0x3($s2)
/* 0374 */ lui    $at, 0x4F80
/* 0378 */ mtc1   $t2, $f10
/* 037C */ bgez   $t2, .L390
/* 0380 */ cvt.s.w $f18, $f10
/* 0384 */ mtc1   $at, $f8
/* 0388 */ nop
/* 038C */ add.s  $f18, $f18, $f8
.L390:
/* 0390 */ lw     $at, GOT_D_8008C958($gp)
/* 0394 */ lwc1   $f8, 0x8($s2)
/* 0398 */ lwc1   $f4, 0x0($at)
/* 039C */ mul.s  $f6, $f18, $f4
/* 03A0 */ div.s  $f10, $f6, $f0
/* 03A4 */ add.s  $f18, $f8, $f10
/* 03A8 */ b      .L3EC
/* 03AC */ swc1   $f18, 0x8($s2)
.L3B0:
/* 03B0 */ lbu    $t9, 0x3($s2)
/* 03B4 */ lui    $at, 0x4F80
/* 03B8 */ mtc1   $t9, $f4
/* 03BC */ bgez   $t9, .L3D0
/* 03C0 */ cvt.s.w $f6, $f4
/* 03C4 */ mtc1   $at, $f8
/* 03C8 */ nop
/* 03CC */ add.s  $f6, $f6, $f8
.L3D0:
/* 03D0 */ lw     $at, GOT_D_8008C958($gp)
/* 03D4 */ lwc1   $f8, 0x8($s2)
/* 03D8 */ lwc1   $f10, 0x0($at)
/* 03DC */ mul.s  $f18, $f6, $f10
/* 03E0 */ div.s  $f4, $f18, $f0
/* 03E4 */ sub.s  $f6, $f8, $f4
/* 03E8 */ swc1   $f6, 0x8($s2)
.L3EC:
/* 03EC */ lw     $at, GOT_D_8008C958($gp)
/* 03F0 */ lh     $t3, 0x4($s1)
/* 03F4 */ lwc1   $f10, 0x8($s2)
/* 03F8 */ lwc1   $f18, 0x0($at)
/* 03FC */ mtc1   $t3, $f4
/* 0400 */ mtc1   $zero, $f0
/* 0404 */ mul.s  $f8, $f10, $f18
/* 0408 */ cvt.s.w $f6, $f4
/* 040C */ add.s  $f10, $f6, $f8
/* 0410 */ trunc.w.s $f18, $f10
/* 0414 */ mfc1   $t5, $f18
/* 0418 */ nop
/* 041C */ sh     $t5, 0x4($s1)
/* 0420 */ lwc1   $f2, 0xC($s2)
/* 0424 */ c.lt.s $f2, $f0
/* 0428 */ nop
/* 042C */ bc1fl  .L4A4
/* 0430 */ c.lt.s $f0, $f2
/* 0434 */ lh     $t6, 0x2($s1)
/* 0438 */ bltzl  $t6, .L4A4
/* 043C */ c.lt.s $f0, $f2
/* 0440 */ lbu    $v0, 0x2($s2)
/* 0444 */ slti   $at, $v0, 0x3
/* 0448 */ bnez   $at, .L478
/* 044C */ lui    $at, 0x42A6
/* 0450 */ mtc1   $at, $f6
/* 0454 */ lwc1   $f4, 0x4($s2)
/* 0458 */ lui    $at, 0x42C8
/* 045C */ mtc1   $at, $f10
/* 0460 */ mul.s  $f8, $f4, $f6
/* 0464 */ addiu  $t7, $v0, -0x2
/* 0468 */ sb     $t7, 0x2($s2)
/* 046C */ div.s  $f18, $f8, $f10
/* 0470 */ b      .L498
/* 0474 */ swc1   $f18, 0x4($s2)
.L478:
/* 0478 */ neg.s  $f4, $f2
/* 047C */ lui    $at, 0x40C0
/* 0480 */ trunc.w.s $f6, $f4
/* 0484 */ mtc1   $at, $f8
/* 0488 */ mfc1   $t0, $f6
/* 048C */ nop
/* 0490 */ sh     $t0, 0x2($s1)
/* 0494 */ swc1   $f8, 0x4($s2)
.L498:
/* 0498 */ b      .L518
/* 049C */ lh     $v1, 0x2($s1)
/* 04A0 */ c.lt.s $f0, $f2
.L4A4:
/* 04A4 */ lh     $v1, 0x2($s1)
/* 04A8 */ bc1fl  .L51C
/* 04AC */ mtc1   $v1, $f6
/* 04B0 */ bgtzl  $v1, .L51C
/* 04B4 */ mtc1   $v1, $f6
/* 04B8 */ lbu    $v0, 0x2($s2)
/* 04BC */ slti   $at, $v0, 0x3
/* 04C0 */ bnez   $at, .L4F4
/* 04C4 */ lui    $at, 0x42A4
/* 04C8 */ mtc1   $at, $f18
/* 04CC */ lwc1   $f10, 0x4($s2)
/* 04D0 */ lui    $at, 0x42C8
/* 04D4 */ mtc1   $at, $f6
/* 04D8 */ mul.s  $f4, $f10, $f18
/* 04DC */ addiu  $t1, $v0, -0x2
/* 04E0 */ sb     $t1, 0x2($s2)
/* 04E4 */ div.s  $f8, $f4, $f6
/* 04E8 */ swc1   $f8, 0x4($s2)
/* 04EC */ b      .L518
/* 04F0 */ lh     $v1, 0x2($s1)
.L4F4:
/* 04F4 */ neg.s  $f10, $f2
/* 04F8 */ lui    $at, 0xC0C0
/* 04FC */ trunc.w.s $f18, $f10
/* 0500 */ mtc1   $at, $f4
/* 0504 */ mfc1   $t9, $f18
/* 0508 */ nop
/* 050C */ sh     $t9, 0x2($s1)
/* 0510 */ swc1   $f4, 0x4($s2)
/* 0514 */ lh     $v1, 0x2($s1)
.L518:
/* 0518 */ mtc1   $v1, $f6
.L51C:
/* 051C */ lwc1   $f12, 0x10($s2)
/* 0520 */ cvt.s.w $f8, $f6
/* 0524 */ c.lt.s $f12, $f0
/* 0528 */ swc1   $f8, 0xC($s2)
/* 052C */ bc1fl  .L5A4
/* 0530 */ c.lt.s $f0, $f12
/* 0534 */ lh     $t3, 0x4($s1)
/* 0538 */ bltzl  $t3, .L5A4
/* 053C */ c.lt.s $f0, $f12
/* 0540 */ lbu    $v0, 0x3($s2)
/* 0544 */ slti   $at, $v0, 0x3
/* 0548 */ bnez   $at, .L578
/* 054C */ lui    $at, 0x42A4
/* 0550 */ mtc1   $at, $f18
/* 0554 */ lwc1   $f10, 0x8($s2)
/* 0558 */ lui    $at, 0x42C8
/* 055C */ mtc1   $at, $f6
/* 0560 */ mul.s  $f4, $f10, $f18
/* 0564 */ addiu  $t4, $v0, -0x2
/* 0568 */ sb     $t4, 0x3($s2)
/* 056C */ div.s  $f8, $f4, $f6
/* 0570 */ b      .L598
/* 0574 */ swc1   $f8, 0x8($s2)
.L578:
/* 0578 */ neg.s  $f10, $f12
/* 057C */ lui    $at, 0x40E0
/* 0580 */ trunc.w.s $f18, $f10
/* 0584 */ mtc1   $at, $f4
/* 0588 */ mfc1   $t6, $f18
/* 058C */ nop
/* 0590 */ sh     $t6, 0x4($s1)
/* 0594 */ swc1   $f4, 0x8($s2)
.L598:
/* 0598 */ b      .L618
/* 059C */ lh     $v1, 0x4($s1)
/* 05A0 */ c.lt.s $f0, $f12
.L5A4:
/* 05A4 */ lh     $v1, 0x4($s1)
/* 05A8 */ bc1fl  .L61C
/* 05AC */ mtc1   $v1, $f18
/* 05B0 */ bgtzl  $v1, .L61C
/* 05B4 */ mtc1   $v1, $f18
/* 05B8 */ lbu    $v0, 0x3($s2)
/* 05BC */ slti   $at, $v0, 0x3
/* 05C0 */ bnez   $at, .L5F4
/* 05C4 */ lui    $at, 0x42A2
/* 05C8 */ mtc1   $at, $f8
/* 05CC */ lwc1   $f6, 0x8($s2)
/* 05D0 */ lui    $at, 0x42C8
/* 05D4 */ mtc1   $at, $f18
/* 05D8 */ mul.s  $f10, $f6, $f8
/* 05DC */ addiu  $t7, $v0, -0x2
/* 05E0 */ sb     $t7, 0x3($s2)
/* 05E4 */ div.s  $f4, $f10, $f18
/* 05E8 */ swc1   $f4, 0x8($s2)
/* 05EC */ b      .L618
/* 05F0 */ lh     $v1, 0x4($s1)
.L5F4:
/* 05F4 */ neg.s  $f6, $f12
/* 05F8 */ lui    $at, 0xC0E0
/* 05FC */ trunc.w.s $f8, $f6
/* 0600 */ mtc1   $at, $f10
/* 0604 */ mfc1   $t0, $f8
/* 0608 */ nop
/* 060C */ sh     $t0, 0x4($s1)
/* 0610 */ swc1   $f10, 0x8($s2)
/* 0614 */ lh     $v1, 0x4($s1)
.L618:
/* 0618 */ mtc1   $v1, $f18
.L61C:
/* 061C */ or     $a0, $s1, $zero
/* 0620 */ or     $a1, $zero, $zero
/* 0624 */ cvt.s.w $f4, $f18
/* 0628 */ or     $a2, $zero, $zero
/* 062C */ or     $a3, $zero, $zero
/* 0630 */ swc1   $f4, 0x10($s2)
/* 0634 */ lw     $t9, GOT_objGetHit($gp)
/* 0638 */ jalr   $t9
/* 063C */ nop
/* 0640 */ addiu  $at, $zero, 0xF
/* 0644 */ bne    $v0, $at, .L6D8
/* 0648 */ lw     $gp, 0x30($sp)
/* 064C */ lw     $t1, GOT_gDLL_amsfx($gp)
/* 0650 */ sw     $zero, 0x10($sp)
/* 0654 */ sw     $zero, 0x14($sp)
/* 0658 */ lw     $t1, 0x0($t1)
/* 065C */ sw     $zero, 0x18($sp)
/* 0660 */ or     $a0, $zero, $zero
/* 0664 */ lw     $t2, 0x0($t1)
/* 0668 */ addiu  $a1, $zero, 0x4B7
/* 066C */ addiu  $a2, $zero, 0x7F
/* 0670 */ lw     $t9, 0xC($t2)  # gDLL_amsfx[2]
/* 0674 */ or     $a3, $zero, $zero
/* 0678 */ jalr   $t9
/* 067C */ nop
/* 0680 */ lbu    $t3, 0x0($s2)
/* 0684 */ lw     $gp, 0x30($sp)
/* 0688 */ beqz   $t3, .L6BC
/* 068C */ nop
/* 0690 */ lw     $at, GOT_ro($gp)
/* 0694 */ mtc1   $zero, $f8
/* 0698 */ addiu  $t4, $zero, 0x2
/* 069C */ lwc1   $f6, %lo(ro_30)($at)
/* 06A0 */ lw     $at, GOT_ro($gp)
/* 06A4 */ swc1   $f8, 0x34($s2)
/* 06A8 */ swc1   $f6, 0x38($s2)
/* 06AC */ lwc1   $f10, %lo(ro_34)($at)
/* 06B0 */ sb     $t4, 0x1($s2)
/* 06B4 */ b      .L6D8
/* 06B8 */ swc1   $f10, 0x3C($s2)
.L6BC:
/* 06BC */ lw     $t9, GOT_text($gp)
/* 06C0 */ addiu  $t5, $zero, 0x1
/* 06C4 */ sb     $t5, 0x0($s2)
/* 06C8 */ addiu  $t9, $t9, %lo(CCcage_push)
/* 06CC */ jalr   $t9
/* 06D0 */ or     $a0, $s1, $zero
/* 06D4 */ lw     $gp, 0x30($sp)
.L6D8:
/* 06D8 */ or     $s0, $zero, $zero
.L6DC:
/* 06DC */ lw     $t9, GOT_text($gp)
/* 06E0 */ or     $a0, $s1, $zero
/* 06E4 */ or     $a1, $s0, $zero
/* 06E8 */ addiu  $t9, $t9, %lo(CCcage_placeContent)
/* 06EC */ jalr   $t9
/* 06F0 */ nop
/* 06F4 */ addiu  $s0, $s0, 0x1
/* 06F8 */ sll    $t6, $s0, 16
/* 06FC */ sra    $s0, $t6, 16
/* 0700 */ slti   $at, $s0, 0x2
/* 0704 */ bnez   $at, .L6DC
/* 0708 */ lw     $gp, 0x30($sp)
/* 070C */ b      .L86C
/* 0710 */ nop
.L714:
/* 0714 */ lw     $at, GOT_D_8008C958($gp)
/* 0718 */ lwc1   $f18, 0x34($s2)
/* 071C */ lwc1   $f16, 0x38($s2)
/* 0720 */ lwc1   $f4, 0x0($at)
/* 0724 */ add.s  $f6, $f18, $f4
/* 0728 */ swc1   $f6, 0x34($s2)
/* 072C */ lwc1   $f14, 0x34($s2)
/* 0730 */ c.le.s $f16, $f14
/* 0734 */ nop
/* 0738 */ bc1f   .L7D8
/* 073C */ nop
/* 0740 */ lw     $t9, GOT_text($gp)
/* 0744 */ or     $a0, $s1, $zero
/* 0748 */ addiu  $t9, $t9, %lo(CCcage_hitGround)
/* 074C */ jalr   $t9
/* 0750 */ nop
/* 0754 */ lw     $gp, 0x30($sp)
/* 0758 */ or     $s0, $zero, $zero
.L75C:
/* 075C */ lw     $t9, GOT_text($gp)
/* 0760 */ or     $a0, $s1, $zero
/* 0764 */ or     $a1, $s0, $zero
/* 0768 */ addiu  $t9, $t9, %lo(CCcage_placeContent)
/* 076C */ jalr   $t9
/* 0770 */ nop
/* 0774 */ addiu  $s0, $s0, 0x1
/* 0778 */ sll    $t8, $s0, 16
/* 077C */ sra    $s0, $t8, 16
/* 0780 */ slti   $at, $s0, 0x2
/* 0784 */ bnez   $at, .L75C
/* 0788 */ lw     $gp, 0x30($sp)
/* 078C */ lw     $t9, GOT_bitTableSet($gp)
/* 0790 */ addiu  $a0, $zero, 0x3C3
/* 0794 */ addiu  $a1, $zero, 0x1
/* 0798 */ jalr   $t9
/* 079C */ nop
/* 07A0 */ lw     $gp, 0x30($sp)
/* 07A4 */ or     $a0, $zero, $zero
/* 07A8 */ lw     $a1, 0x14($s2)
/* 07AC */ lw     $t1, GOT_gDLL_animseq($gp)
/* 07B0 */ addiu  $a2, $zero, -0x1
/* 07B4 */ lw     $t1, 0x0($t1)
/* 07B8 */ lw     $t2, 0x0($t1)
/* 07BC */ lw     $t9, 0x48($t2)  # gDLL_animseq[17]
/* 07C0 */ jalr   $t9
/* 07C4 */ nop
/* 07C8 */ lw     $gp, 0x30($sp)
/* 07CC */ addiu  $t3, $zero, 0x3
/* 07D0 */ b      .L86C
/* 07D4 */ sb     $t3, 0x1($s2)
.L7D8:
/* 07D8 */ lw     $at, GOT_ro($gp)
/* 07DC */ div.s  $f0, $f14, $f16
/* 07E0 */ lw     $t4, 0x4C($sp)
/* 07E4 */ lwc1   $f10, %lo(ro_38)($at)
/* 07E8 */ or     $s0, $zero, $zero
/* 07EC */ lwc1   $f8, 0xC($t4)
/* 07F0 */ mul.s  $f18, $f10, $f14
/* 07F4 */ nop
/* 07F8 */ mul.s  $f4, $f18, $f14
/* 07FC */ add.s  $f6, $f8, $f4
/* 0800 */ swc1   $f6, 0x10($s1)
/* 0804 */ lwc1   $f2, 0xC($s2)
/* 0808 */ mul.s  $f10, $f2, $f0
/* 080C */ sub.s  $f18, $f2, $f10
/* 0810 */ trunc.w.s $f8, $f18
/* 0814 */ mfc1   $t6, $f8
/* 0818 */ nop
/* 081C */ sh     $t6, 0x2($s1)
/* 0820 */ lwc1   $f12, 0x10($s2)
/* 0824 */ mul.s  $f4, $f12, $f0
/* 0828 */ sub.s  $f6, $f12, $f4
/* 082C */ trunc.w.s $f10, $f6
/* 0830 */ mfc1   $t8, $f10
/* 0834 */ nop
/* 0838 */ sh     $t8, 0x4($s1)
.L83C:
/* 083C */ lw     $t9, GOT_text($gp)
/* 0840 */ or     $a0, $s1, $zero
/* 0844 */ or     $a1, $s0, $zero
/* 0848 */ addiu  $t9, $t9, %lo(CCcage_placeContent)
/* 084C */ jalr   $t9
/* 0850 */ nop
/* 0854 */ addiu  $s0, $s0, 0x1
/* 0858 */ sll    $t0, $s0, 16
/* 085C */ sra    $s0, $t0, 16
/* 0860 */ slti   $at, $s0, 0x2
/* 0864 */ bnez   $at, .L83C
/* 0868 */ lw     $gp, 0x30($sp)
.L86C:
/* 086C */ lw     $t9, GOT_objAdvanceAnim($gp)
/* 0870 */ lw     $a2, GOT_D_8008C958($gp)
/* 0874 */ or     $a0, $s1, $zero
/* 0878 */ lw     $a1, 0x3C($s2)
/* 087C */ or     $a3, $zero, $zero
/* 0880 */ jalr   $t9
/* 0884 */ lw     $a2, 0x0($a2)
/* 0888 */ lw     $gp, 0x30($sp)
.L88C:
/* 088C */ lw     $ra, 0x34($sp)
/* 0890 */ lw     $s0, 0x24($sp)
/* 0894 */ lw     $s1, 0x28($sp)
/* 0898 */ lw     $s2, 0x2C($sp)
/* 089C */ jr     $ra
/* 08A0 */ addiu  $sp, $sp, 0x60

# export 2
glabel CCcage_update
/* 08A4 */ sw     $a0, 0x0($sp)
/* 08A8 */ jr     $ra
/* 08AC */ nop

# export 3
glabel CCcage_print
/* 08B0 */ lui    $gp, 0x0
/* 08B4 */ ori    $gp, $gp, 0x0
/* 08B8 */ nop
/* 08BC */ addiu  $sp, $sp, -0x28
/* 08C0 */ sw     $ra, 0x24($sp)
/* 08C4 */ sw     $gp, 0x20($sp)
/* 08C8 */ lb     $t6, 0x3F($sp)
/* 08CC */ lw     $t7, 0x38($sp)
/* 08D0 */ lui    $at, 0x3F80
/* 08D4 */ beql   $t6, $zero, .L8F8
/* 08D8 */ lw     $ra, 0x24($sp)
/* 08DC */ lw     $t9, GOT_objDrawModel($gp)
/* 08E0 */ mtc1   $at, $f18
/* 08E4 */ sw     $t7, 0x10($sp)
/* 08E8 */ jalr   $t9
/* 08EC */ swc1   $f18, 0x14($sp)
/* 08F0 */ lw     $gp, 0x20($sp)
/* 08F4 */ lw     $ra, 0x24($sp)
.L8F8:
/* 08F8 */ addiu  $sp, $sp, 0x28
/* 08FC */ jr     $ra
/* 0900 */ nop

# export 4
glabel CCcage_free
/* 0904 */ sw     $a0, 0x0($sp)
/* 0908 */ sw     $a1, 0x4($sp)
/* 090C */ jr     $ra
/* 0910 */ nop

# export 5
glabel CCcage_getModelFlags
/* 0914 */ sw     $a0, 0x0($sp)
/* 0918 */ or     $v0, $zero, $zero
/* 091C */ jr     $ra
/* 0920 */ nop

# export 6
glabel CCcage_getStateSize
/* 0924 */ sw     $a0, 0x0($sp)
/* 0928 */ sw     $a1, 0x4($sp)
/* 092C */ addiu  $v0, $zero, 0x40
/* 0930 */ jr     $ra
/* 0934 */ nop

# Moves one of the two objects in the cage with the swinging cage.
glabel CCcage_placeContent
/* 0938 */ lui    $gp, 0x0
/* 093C */ ori    $gp, $gp, 0x0
/* 0940 */ nop
/* 0944 */ addiu  $sp, $sp, -0x40
/* 0948 */ sw     $ra, 0x1C($sp)
/* 094C */ sw     $gp, 0x18($sp)
/* 0950 */ sw     $a1, 0x44($sp)
/* 0954 */ or     $a2, $a0, $zero
/* 0958 */ lw     $v1, 0xB8($a2)
/* 095C */ sh     $zero, 0x34($sp)
/* 0960 */ lh     $t6, 0x2($a2)
/* 0964 */ lw     $t8, 0x44($sp)
/* 0968 */ addiu  $a0, $sp, 0x34
/* 096C */ sh     $t6, 0x36($sp)
/* 0970 */ lh     $t7, 0x4($a2)
/* 0974 */ sll    $t9, $t8, 2
/* 0978 */ subu   $t9, $t9, $t8
/* 097C */ sll    $t9, $t9, 2
/* 0980 */ addu   $v0, $v1, $t9
/* 0984 */ sh     $t7, 0x38($sp)
/* 0988 */ lwc1   $f4, 0x1C($v0)
/* 098C */ lw     $t9, GOT_vec3fRotateYpr($gp)
/* 0990 */ addiu  $a1, $sp, 0x28
/* 0994 */ swc1   $f4, 0x28($sp)
/* 0998 */ lwc1   $f6, 0x20($v0)
/* 099C */ swc1   $f6, 0x2C($sp)
/* 09A0 */ lwc1   $f8, 0x24($v0)
/* 09A4 */ sw     $a2, 0x40($sp)
/* 09A8 */ sw     $v1, 0x3C($sp)
/* 09AC */ jalr   $t9
/* 09B0 */ swc1   $f8, 0x30($sp)
/* 09B4 */ lw     $a2, 0x40($sp)
/* 09B8 */ lw     $t0, 0x44($sp)
/* 09BC */ lw     $v1, 0x3C($sp)
/* 09C0 */ lwc1   $f10, 0x28($sp)
/* 09C4 */ lwc1   $f16, 0xC($a2)
/* 09C8 */ sll    $t1, $t0, 2
/* 09CC */ addu   $v0, $v1, $t1
/* 09D0 */ add.s  $f18, $f10, $f16
/* 09D4 */ lw     $t2, 0x14($v0)
/* 09D8 */ lw     $gp, 0x18($sp)
/* 09DC */ swc1   $f18, 0xC($t2)
/* 09E0 */ lwc1   $f4, 0x2C($sp)
/* 09E4 */ lwc1   $f6, 0x10($a2)
/* 09E8 */ lw     $t3, 0x14($v0)
/* 09EC */ add.s  $f8, $f4, $f6
/* 09F0 */ swc1   $f8, 0x10($t3)
/* 09F4 */ lwc1   $f10, 0x30($sp)
/* 09F8 */ lwc1   $f16, 0x14($a2)
/* 09FC */ lw     $t4, 0x14($v0)
/* 0A00 */ add.s  $f18, $f10, $f16
/* 0A04 */ swc1   $f18, 0x14($t4)
/* 0A08 */ lh     $t5, 0x2($a2)
/* 0A0C */ lw     $t7, 0x14($v0)
/* 0A10 */ negu   $t6, $t5
/* 0A14 */ sh     $t6, 0x2($t7)
/* 0A18 */ lh     $t8, 0x4($a2)
/* 0A1C */ lw     $t0, 0x14($v0)
/* 0A20 */ negu   $t9, $t8
/* 0A24 */ sh     $t9, 0x4($t0)
/* 0A28 */ lw     $ra, 0x1C($sp)
/* 0A2C */ jr     $ra
/* 0A30 */ addiu  $sp, $sp, 0x40

# Straightens the cage 50 below its place and emits nine dust particles.
glabel CCcage_hitGround
/* 0A34 */ lui    $gp, 0x0
/* 0A38 */ ori    $gp, $gp, 0x0
/* 0A3C */ nop
/* 0A40 */ addiu  $sp, $sp, -0x80
/* 0A44 */ sw     $s4, 0x40($sp)
/* 0A48 */ or     $s4, $a0, $zero
/* 0A4C */ sw     $ra, 0x4C($sp)
/* 0A50 */ sw     $gp, 0x48($sp)
/* 0A54 */ sw     $s5, 0x44($sp)
/* 0A58 */ sw     $s3, 0x3C($sp)
/* 0A5C */ sw     $s2, 0x38($sp)
/* 0A60 */ sw     $s1, 0x34($sp)
/* 0A64 */ sw     $s0, 0x30($sp)
/* 0A68 */ sdc1   $f22, 0x28($sp)
/* 0A6C */ sdc1   $f20, 0x20($sp)
/* 0A70 */ lw     $v0, 0x4C($s4)
/* 0A74 */ lui    $at, 0x4248
/* 0A78 */ mtc1   $at, $f6
/* 0A7C */ lwc1   $f4, 0xC($v0)
/* 0A80 */ lw     $v1, 0xB8($s4)
/* 0A84 */ sh     $zero, 0x2($s4)
/* 0A88 */ sub.s  $f8, $f4, $f6
/* 0A8C */ sh     $zero, 0x4($s4)
/* 0A90 */ lui    $at, 0x4160
/* 0A94 */ mtc1   $at, $f22
/* 0A98 */ swc1   $f8, 0x10($s4)
/* 0A9C */ lw     $t6, 0x14($v1)
/* 0AA0 */ lwc1   $f16, 0x10($s4)
/* 0AA4 */ addiu  $s5, $zero, -0x1
/* 0AA8 */ lwc1   $f10, 0x10($t6)
/* 0AAC */ lw     $s3, GOT_gDLL_partfx($gp)
/* 0AB0 */ addiu  $s2, $sp, 0x60
/* 0AB4 */ sub.s  $f18, $f10, $f16
/* 0AB8 */ addiu  $s1, $zero, 0x2
/* 0ABC */ swc1   $f18, 0x70($sp)
/* 0AC0 */ mtc1   $s5, $f4
.LAC4:
/* 0AC4 */ addiu  $s0, $zero, -0x1
/* 0AC8 */ cvt.s.w $f6, $f4
/* 0ACC */ mul.s  $f20, $f6, $f22
/* 0AD0 */ nop
.LAD4:
/* 0AD4 */ mtc1   $s0, $f8
/* 0AD8 */ lw     $t8, 0x0($s3)
/* 0ADC */ addiu  $t7, $zero, -0x1
/* 0AE0 */ cvt.s.w $f10, $f8
/* 0AE4 */ swc1   $f20, 0x6C($sp)
/* 0AE8 */ sw     $t7, 0x10($sp)
/* 0AEC */ sw     $zero, 0x14($sp)
/* 0AF0 */ or     $a0, $s4, $zero
/* 0AF4 */ addiu  $a1, $zero, 0x3DE
/* 0AF8 */ mul.s  $f16, $f10, $f22
/* 0AFC */ or     $a2, $s2, $zero
/* 0B00 */ or     $a3, $zero, $zero
/* 0B04 */ swc1   $f16, 0x74($sp)
/* 0B08 */ lw     $t9, 0x0($t8)
/* 0B0C */ lw     $t9, 0x8($t9)  # gDLL_partfx[1]
/* 0B10 */ jalr   $t9
/* 0B14 */ nop
/* 0B18 */ addiu  $s0, $s0, 0x1
/* 0B1C */ bne    $s0, $s1, .LAD4
/* 0B20 */ lw     $gp, 0x48($sp)
/* 0B24 */ addiu  $s5, $s5, 0x1
/* 0B28 */ bnel   $s5, $s1, .LAC4
/* 0B2C */ mtc1   $s5, $f4
/* 0B30 */ lw     $ra, 0x4C($sp)
/* 0B34 */ ldc1   $f20, 0x20($sp)
/* 0B38 */ ldc1   $f22, 0x28($sp)
/* 0B3C */ lw     $s0, 0x30($sp)
/* 0B40 */ lw     $s1, 0x34($sp)
/* 0B44 */ lw     $s2, 0x38($sp)
/* 0B48 */ lw     $s3, 0x3C($sp)
/* 0B4C */ lw     $s4, 0x40($sp)
/* 0B50 */ lw     $s5, 0x44($sp)
/* 0B54 */ jr     $ra
/* 0B58 */ addiu  $sp, $sp, 0x80

# Tilts the cage by the player's side and makes the swing 20 times stronger.
glabel CCcage_push
/* 0B5C */ lui    $gp, 0x0
/* 0B60 */ ori    $gp, $gp, 0x0
/* 0B64 */ nop
/* 0B68 */ addiu  $sp, $sp, -0x28
/* 0B6C */ sw     $ra, 0x1C($sp)
/* 0B70 */ sw     $gp, 0x18($sp)
/* 0B74 */ lw     $t9, GOT_objGetPlayer($gp)
/* 0B78 */ sw     $a0, 0x28($sp)
/* 0B7C */ jalr   $t9
/* 0B80 */ nop
/* 0B84 */ lw     $a0, 0x28($sp)
/* 0B88 */ lwc1   $f4, 0xC($v0)
/* 0B8C */ mtc1   $zero, $f0
/* 0B90 */ lwc1   $f6, 0xC($a0)
/* 0B94 */ lw     $v1, 0xB8($a0)
/* 0B98 */ lw     $gp, 0x18($sp)
/* 0B9C */ sub.s  $f8, $f4, $f6
/* 0BA0 */ swc1   $f8, 0x20($sp)
/* 0BA4 */ lwc1   $f4, 0x20($sp)
/* 0BA8 */ lwc1   $f10, 0x14($v0)
/* 0BAC */ lwc1   $f16, 0x14($a0)
/* 0BB0 */ c.lt.s $f0, $f4
/* 0BB4 */ sub.s  $f18, $f10, $f16
/* 0BB8 */ bc1f   .LBD0
/* 0BBC */ swc1   $f18, 0x24($sp)
/* 0BC0 */ lh     $t6, 0x2($a0)
/* 0BC4 */ addiu  $t7, $t6, 0x1000
/* 0BC8 */ b      .LBDC
/* 0BCC */ sh     $t7, 0x2($a0)
.LBD0:
/* 0BD0 */ lh     $t8, 0x2($a0)
/* 0BD4 */ addiu  $t9, $t8, -0x1000
/* 0BD8 */ sh     $t9, 0x2($a0)
.LBDC:
/* 0BDC */ lwc1   $f6, 0x24($sp)
/* 0BE0 */ c.lt.s $f0, $f6
/* 0BE4 */ nop
/* 0BE8 */ bc1fl  .LC04
/* 0BEC */ lh     $t2, 0x4($a0)
/* 0BF0 */ lh     $t0, 0x4($a0)
/* 0BF4 */ addiu  $t1, $t0, 0x1000
/* 0BF8 */ b      .LC0C
/* 0BFC */ sh     $t1, 0x4($a0)
/* 0C00 */ lh     $t2, 0x4($a0)
.LC04:
/* 0C04 */ addiu  $t3, $t2, -0x1000
/* 0C08 */ sh     $t3, 0x4($a0)
.LC0C:
/* 0C0C */ lbu    $t4, 0x2($v1)
/* 0C10 */ addiu  $v0, $zero, 0x14
/* 0C14 */ lbu    $t6, 0x3($v1)
/* 0C18 */ multu  $t4, $v0
/* 0C1C */ mflo   $t5
/* 0C20 */ sb     $t5, 0x2($v1)
/* 0C24 */ nop
/* 0C28 */ multu  $t6, $v0
/* 0C2C */ mflo   $t7
/* 0C30 */ sb     $t7, 0x3($v1)
/* 0C34 */ lw     $ra, 0x1C($sp)
/* 0C38 */ jr     $ra
/* 0C3C */ addiu  $sp, $sp, 0x28

dll_rodata
ro_0:
    .asciz "can't find lightfoot\n"
    .balign 4
    .asciz "can't find lightfoot\n"
    .balign 4
ro_30:
    .word 0x420D6B85  # 35.355f
ro_34:
    .word 0x3CF5C28F  # 0.03f
ro_38:
    .word 0xBD23D70A  # -0.04f
    .word 0x00000000
