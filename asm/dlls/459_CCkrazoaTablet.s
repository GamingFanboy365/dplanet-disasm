# DLL 459 (id 0x80FA): CCkrazoaTablet (objects: CCkrazoaTablet)
# text 0x5D0, rodata 0x10, data 0x0, bss 0x0
.include "dll.inc"

dll_header 7, 1, 0
dll_ctor   CCkrazoaTablet_ctor
dll_dtor   CCkrazoaTablet_dtor
dll_export CCkrazoaTablet_setup  # 0
dll_export CCkrazoaTablet_control  # 1
dll_export CCkrazoaTablet_update  # 2
dll_export CCkrazoaTablet_print  # 3
dll_export CCkrazoaTablet_free  # 4
dll_export CCkrazoaTablet_getModelFlags  # 5
dll_export CCkrazoaTablet_getStateSize  # 6
dll_header_end

dll_got
got_import bitTableGet, 0x10
got_import objIsActivated, 0x14
got_import objFindNearestInGroup, 0x18
got_import gDLL_animseq, 0x1C
got_import bitTableSet, 0x20
got_import bitTableDecrement, 0x24
got_import bitTableIncrement, 0x28
got_import D_8008C958, 0x2C
got_import objFindTexture, 0x30
dll_gp_relocs
    .word CCkrazoaTablet_setup
    .word CCkrazoaTablet_control
    .word CCkrazoaTablet_seqCallback
    .word CCkrazoaTablet_areAllPlaced
    .word CCkrazoaTablet_updateGlow
dll_data_relocs
dll_got_end

dll_text

glabel CCkrazoaTablet_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel CCkrazoaTablet_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel CCkrazoaTablet_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x28
/* 0028 */ sw     $a2, 0x30($sp)
/* 002C */ or     $a2, $a0, $zero
/* 0030 */ sw     $ra, 0x1C($sp)
/* 0034 */ sw     $gp, 0x18($sp)
/* 0038 */ sw     $a0, 0x28($sp)
/* 003C */ lw     $t6, GOT_text($gp)
/* 0040 */ lhu    $t7, 0xB0($a2)
/* 0044 */ lw     $v1, 0xB8($a2)
/* 0048 */ addiu  $t6, $t6, %lo(CCkrazoaTablet_seqCallback)
/* 004C */ ori    $t8, $t7, 0x6000
/* 0050 */ sw     $t6, 0xBC($a2)
/* 0054 */ sh     $t8, 0xB0($a2)
/* 0058 */ lb     $t9, 0x18($a1)
/* 005C */ sll    $t0, $t9, 8
/* 0060 */ sh     $t0, 0x0($a2)
/* 0064 */ lw     $t9, GOT_bitTableGet($gp)
/* 0068 */ lh     $a0, 0x1E($a1)
/* 006C */ sw     $a2, 0x28($sp)
/* 0070 */ jalr   $t9
/* 0074 */ sw     $v1, 0x24($sp)
/* 0078 */ lw     $gp, 0x18($sp)
/* 007C */ lw     $v1, 0x24($sp)
/* 0080 */ beqz   $v0, .L98
/* 0084 */ lw     $a2, 0x28($sp)
/* 0088 */ lbu    $t1, 0x0($v1)
/* 008C */ ori    $t2, $t1, 0x1
/* 0090 */ b      .LA4
/* 0094 */ sb     $t2, 0x0($v1)
.L98:
/* 0098 */ lbu    $t3, 0xAF($a2)
/* 009C */ ori    $t4, $t3, 0x8
/* 00A0 */ sb     $t4, 0xAF($a2)
.LA4:
/* 00A4 */ lw     $ra, 0x1C($sp)
/* 00A8 */ addiu  $sp, $sp, 0x28
/* 00AC */ jr     $ra
/* 00B0 */ nop

# export 1
glabel CCkrazoaTablet_control
/* 00B4 */ lui    $gp, 0x0
/* 00B8 */ ori    $gp, $gp, 0x0
/* 00BC */ nop
/* 00C0 */ addiu  $sp, $sp, -0x28
/* 00C4 */ sw     $s0, 0x14($sp)
/* 00C8 */ or     $s0, $a0, $zero
/* 00CC */ sw     $ra, 0x1C($sp)
/* 00D0 */ sw     $gp, 0x18($sp)
/* 00D4 */ lw     $t6, 0x4C($s0)
/* 00D8 */ lw     $t9, GOT_text($gp)
/* 00DC */ or     $a0, $s0, $zero
/* 00E0 */ sw     $t6, 0x24($sp)
/* 00E4 */ lw     $a1, 0xB8($s0)
/* 00E8 */ addiu  $t9, $t9, %lo(CCkrazoaTablet_updateGlow)
/* 00EC */ jalr   $t9
/* 00F0 */ sw     $a1, 0x20($sp)
/* 00F4 */ lw     $a1, 0x20($sp)
/* 00F8 */ lw     $gp, 0x18($sp)
/* 00FC */ lbu    $t7, 0x0($a1)
/* 0100 */ andi   $t8, $t7, 0x2
/* 0104 */ bnel   $t8, $zero, .L1AC
/* 0108 */ lw     $ra, 0x1C($sp)
/* 010C */ lw     $t9, GOT_bitTableGet($gp)
/* 0110 */ addiu  $a0, $zero, 0x3A9
/* 0114 */ sw     $a1, 0x20($sp)
/* 0118 */ jalr   $t9
/* 011C */ nop
/* 0120 */ lw     $gp, 0x18($sp)
/* 0124 */ beqz   $v0, .L148
/* 0128 */ lw     $a1, 0x20($sp)
/* 012C */ lbu    $t9, 0x0($a1)
/* 0130 */ ori    $t0, $t9, 0x2
/* 0134 */ sb     $t0, 0x0($a1)
/* 0138 */ lbu    $t1, 0xAF($s0)
/* 013C */ ori    $t2, $t1, 0x8
/* 0140 */ b      .L1A8
/* 0144 */ sb     $t2, 0xAF($s0)
.L148:
/* 0148 */ lw     $t9, GOT_objIsActivated($gp)
/* 014C */ or     $a0, $s0, $zero
/* 0150 */ jalr   $t9
/* 0154 */ nop
/* 0158 */ beqz   $v0, .L1A8
/* 015C */ lw     $gp, 0x18($sp)
/* 0160 */ lw     $t9, GOT_objFindNearestInGroup($gp)
/* 0164 */ addiu  $a0, $zero, 0x11
/* 0168 */ or     $a1, $s0, $zero
/* 016C */ jalr   $t9
/* 0170 */ or     $a2, $zero, $zero
/* 0174 */ lw     $gp, 0x18($sp)
/* 0178 */ lw     $t3, 0x24($sp)
/* 017C */ or     $a1, $v0, $zero
/* 0180 */ lw     $t4, GOT_gDLL_animseq($gp)
/* 0184 */ lb     $a0, 0x19($t3)
/* 0188 */ addiu  $a2, $zero, -0x1
/* 018C */ lw     $t4, 0x0($t4)
/* 0190 */ addiu  $a0, $a0, 0x3
/* 0194 */ lw     $t5, 0x0($t4)
/* 0198 */ lw     $t9, 0x48($t5)  # gDLL_animseq[17]
/* 019C */ jalr   $t9
/* 01A0 */ nop
/* 01A4 */ lw     $gp, 0x18($sp)
.L1A8:
/* 01A8 */ lw     $ra, 0x1C($sp)
.L1AC:
/* 01AC */ lw     $s0, 0x14($sp)
/* 01B0 */ addiu  $sp, $sp, 0x28
/* 01B4 */ jr     $ra
/* 01B8 */ nop

# export 2
glabel CCkrazoaTablet_update
/* 01BC */ sw     $a0, 0x0($sp)
/* 01C0 */ jr     $ra
/* 01C4 */ nop

# export 3
glabel CCkrazoaTablet_print
/* 01C8 */ sw     $a0, 0x0($sp)
/* 01CC */ sw     $a1, 0x4($sp)
/* 01D0 */ sw     $a2, 0x8($sp)
/* 01D4 */ sw     $a3, 0xC($sp)
/* 01D8 */ jr     $ra
/* 01DC */ nop

# export 4
glabel CCkrazoaTablet_free
/* 01E0 */ sw     $a0, 0x0($sp)
/* 01E4 */ sw     $a1, 0x4($sp)
/* 01E8 */ jr     $ra
/* 01EC */ nop

# export 5
glabel CCkrazoaTablet_getModelFlags
/* 01F0 */ sw     $a0, 0x0($sp)
/* 01F4 */ or     $v0, $zero, $zero
/* 01F8 */ jr     $ra
/* 01FC */ nop

# export 6
glabel CCkrazoaTablet_getStateSize
/* 0200 */ sw     $a0, 0x0($sp)
/* 0204 */ sw     $a1, 0x4($sp)
/* 0208 */ addiu  $v0, $zero, 0x8
/* 020C */ jr     $ra
/* 0210 */ nop

# Event 1: tablet placed, bit set and one item less; event 2: taken out again.
glabel CCkrazoaTablet_seqCallback
/* 0214 */ lui    $gp, 0x0
/* 0218 */ ori    $gp, $gp, 0x0
/* 021C */ nop
/* 0220 */ addiu  $sp, $sp, -0x50
/* 0224 */ sw     $s2, 0x2C($sp)
/* 0228 */ sw     $s0, 0x24($sp)
/* 022C */ or     $s0, $a2, $zero
/* 0230 */ or     $s2, $a0, $zero
/* 0234 */ sw     $ra, 0x4C($sp)
/* 0238 */ sw     $fp, 0x48($sp)
/* 023C */ sw     $gp, 0x44($sp)
/* 0240 */ sw     $s7, 0x40($sp)
/* 0244 */ sw     $s6, 0x3C($sp)
/* 0248 */ sw     $s5, 0x38($sp)
/* 024C */ sw     $s4, 0x34($sp)
/* 0250 */ sw     $s3, 0x30($sp)
/* 0254 */ sw     $s1, 0x28($sp)
/* 0258 */ sdc1   $f22, 0x18($sp)
/* 025C */ sdc1   $f20, 0x10($sp)
/* 0260 */ sw     $a1, 0x54($sp)
/* 0264 */ sw     $a3, 0x5C($sp)
/* 0268 */ lw     $t9, GOT_text($gp)
/* 026C */ lw     $s1, 0xB8($s2)
/* 0270 */ lw     $s4, 0x4C($s2)
/* 0274 */ addiu  $t9, $t9, %lo(CCkrazoaTablet_updateGlow)
/* 0278 */ or     $a0, $s2, $zero
/* 027C */ jalr   $t9
/* 0280 */ or     $a1, $s1, $zero
/* 0284 */ lbu    $a0, 0x98($s0)
/* 0288 */ lw     $gp, 0x44($sp)
/* 028C */ or     $s3, $s0, $zero
/* 0290 */ blez   $a0, .L3BC
/* 0294 */ lui    $at, 0x4380
/* 0298 */ mtc1   $zero, $f22
/* 029C */ mtc1   $at, $f20
/* 02A0 */ addiu  $fp, $zero, -0x9
/* 02A4 */ addiu  $s7, $zero, -0x2
/* 02A8 */ addiu  $s6, $zero, 0x2
/* 02AC */ addiu  $s5, $zero, 0x1
/* 02B0 */ lbu    $v0, 0x8E($s3)
.L2B4:
/* 02B4 */ beq    $v0, $s5, .L2CC
/* 02B8 */ nop
/* 02BC */ beq    $v0, $s6, .L35C
/* 02C0 */ nop
/* 02C4 */ b      .L3AC
/* 02C8 */ addu   $v1, $a0, $s0
.L2CC:
/* 02CC */ lw     $t9, GOT_bitTableSet($gp)
/* 02D0 */ lh     $a0, 0x1E($s4)
/* 02D4 */ addiu  $a1, $zero, 0x1
/* 02D8 */ jalr   $t9
/* 02DC */ nop
/* 02E0 */ lw     $gp, 0x44($sp)
/* 02E4 */ addiu  $a0, $zero, 0x23B
/* 02E8 */ lw     $t9, GOT_bitTableDecrement($gp)
/* 02EC */ jalr   $t9
/* 02F0 */ nop
/* 02F4 */ lbu    $t6, 0xAF($s2)
/* 02F8 */ lw     $gp, 0x44($sp)
/* 02FC */ and    $t7, $t6, $fp
/* 0300 */ sb     $t7, 0xAF($s2)
/* 0304 */ lbu    $t8, 0x0($s1)
/* 0308 */ swc1   $f22, 0x4($s1)
/* 030C */ ori    $t9, $t8, 0x1
/* 0310 */ sb     $t9, 0x0($s1)
/* 0314 */ lw     $t9, GOT_text($gp)
/* 0318 */ addiu  $t9, $t9, %lo(CCkrazoaTablet_areAllPlaced)
/* 031C */ jalr   $t9
/* 0320 */ nop
/* 0324 */ beqz   $v0, .L350
/* 0328 */ lw     $gp, 0x44($sp)
/* 032C */ lbu    $t0, 0x9D($s0)
/* 0330 */ addiu  $a0, $zero, 0x3A9
/* 0334 */ addiu  $a1, $zero, 0x1
/* 0338 */ ori    $t1, $t0, 0x4
/* 033C */ sb     $t1, 0x9D($s0)
/* 0340 */ lw     $t9, GOT_bitTableSet($gp)
/* 0344 */ jalr   $t9
/* 0348 */ nop
/* 034C */ lw     $gp, 0x44($sp)
.L350:
/* 0350 */ lbu    $a0, 0x98($s0)
/* 0354 */ b      .L3AC
/* 0358 */ addu   $v1, $a0, $s0
.L35C:
/* 035C */ lw     $t9, GOT_bitTableSet($gp)
/* 0360 */ lh     $a0, 0x1E($s4)
/* 0364 */ or     $a1, $zero, $zero
/* 0368 */ jalr   $t9
/* 036C */ nop
/* 0370 */ lw     $gp, 0x44($sp)
/* 0374 */ addiu  $a0, $zero, 0x23B
/* 0378 */ lw     $t9, GOT_bitTableIncrement($gp)
/* 037C */ jalr   $t9
/* 0380 */ nop
/* 0384 */ lbu    $t2, 0xAF($s2)
/* 0388 */ lw     $gp, 0x44($sp)
/* 038C */ ori    $t3, $t2, 0x8
/* 0390 */ sb     $t3, 0xAF($s2)
/* 0394 */ lbu    $t4, 0x0($s1)
/* 0398 */ swc1   $f20, 0x4($s1)
/* 039C */ and    $t5, $t4, $s7
/* 03A0 */ sb     $t5, 0x0($s1)
/* 03A4 */ lbu    $a0, 0x98($s0)
/* 03A8 */ addu   $v1, $a0, $s0
.L3AC:
/* 03AC */ addiu  $s3, $s3, 0x1
/* 03B0 */ sltu   $at, $s3, $v1
/* 03B4 */ bnel   $at, $zero, .L2B4
/* 03B8 */ lbu    $v0, 0x8E($s3)
.L3BC:
/* 03BC */ or     $v0, $zero, $zero
/* 03C0 */ lw     $ra, 0x4C($sp)
/* 03C4 */ ldc1   $f20, 0x10($sp)
/* 03C8 */ ldc1   $f22, 0x18($sp)
/* 03CC */ lw     $s0, 0x24($sp)
/* 03D0 */ lw     $s1, 0x28($sp)
/* 03D4 */ lw     $s2, 0x2C($sp)
/* 03D8 */ lw     $s3, 0x30($sp)
/* 03DC */ lw     $s4, 0x34($sp)
/* 03E0 */ lw     $s5, 0x38($sp)
/* 03E4 */ lw     $s6, 0x3C($sp)
/* 03E8 */ lw     $s7, 0x40($sp)
/* 03EC */ lw     $fp, 0x48($sp)
/* 03F0 */ jr     $ra
/* 03F4 */ addiu  $sp, $sp, 0x50

# True once when bits 0x238 to 0x23A are all set.
glabel CCkrazoaTablet_areAllPlaced
/* 03F8 */ lui    $gp, 0x0
/* 03FC */ ori    $gp, $gp, 0x0
/* 0400 */ nop
/* 0404 */ addiu  $sp, $sp, -0x20
/* 0408 */ sw     $ra, 0x1C($sp)
/* 040C */ sw     $gp, 0x18($sp)
/* 0410 */ lw     $t9, GOT_bitTableGet($gp)
/* 0414 */ addiu  $a0, $zero, 0x3A9
/* 0418 */ jalr   $t9
/* 041C */ nop
/* 0420 */ bnez   $v0, .L478
/* 0424 */ lw     $gp, 0x18($sp)
/* 0428 */ lw     $t9, GOT_bitTableGet($gp)
/* 042C */ addiu  $a0, $zero, 0x238
/* 0430 */ jalr   $t9
/* 0434 */ nop
/* 0438 */ beqz   $v0, .L478
/* 043C */ lw     $gp, 0x18($sp)
/* 0440 */ lw     $t9, GOT_bitTableGet($gp)
/* 0444 */ addiu  $a0, $zero, 0x239
/* 0448 */ jalr   $t9
/* 044C */ nop
/* 0450 */ beqz   $v0, .L478
/* 0454 */ lw     $gp, 0x18($sp)
/* 0458 */ lw     $t9, GOT_bitTableGet($gp)
/* 045C */ addiu  $a0, $zero, 0x23A
/* 0460 */ jalr   $t9
/* 0464 */ nop
/* 0468 */ beqz   $v0, .L478
/* 046C */ lw     $gp, 0x18($sp)
/* 0470 */ b      .L47C
/* 0474 */ addiu  $v0, $zero, 0x1
.L478:
/* 0478 */ or     $v0, $zero, $zero
.L47C:
/* 047C */ lw     $ra, 0x1C($sp)
/* 0480 */ addiu  $sp, $sp, 0x20
/* 0484 */ jr     $ra
/* 0488 */ nop

# Pulsing texture while placed, fades out otherwise.
glabel CCkrazoaTablet_updateGlow
/* 048C */ lui    $gp, 0x0
/* 0490 */ ori    $gp, $gp, 0x0
/* 0494 */ nop
/* 0498 */ addiu  $sp, $sp, -0x20
/* 049C */ sw     $ra, 0x1C($sp)
/* 04A0 */ sw     $gp, 0x18($sp)
/* 04A4 */ or     $a3, $a1, $zero
/* 04A8 */ lbu    $t6, 0x0($a3)
/* 04AC */ andi   $t7, $t6, 0x1
/* 04B0 */ beqz   $t7, .L50C
/* 04B4 */ nop
/* 04B8 */ lw     $at, GOT_D_8008C958($gp)
/* 04BC */ lwc1   $f10, 0x4($a3)
/* 04C0 */ lwc1   $f4, 0x0($at)
/* 04C4 */ lui    $at, 0x40A0
/* 04C8 */ mtc1   $at, $f6
/* 04CC */ lui    $at, 0x4400
/* 04D0 */ mtc1   $at, $f18
/* 04D4 */ mul.s  $f8, $f4, $f6
/* 04D8 */ lui    $at, 0x4400
/* 04DC */ add.s  $f16, $f10, $f8
/* 04E0 */ swc1   $f16, 0x4($a3)
/* 04E4 */ lwc1   $f0, 0x4($a3)
/* 04E8 */ c.lt.s $f18, $f0
/* 04EC */ nop
/* 04F0 */ bc1f   .L54C
/* 04F4 */ nop
/* 04F8 */ mtc1   $at, $f4
/* 04FC */ nop
/* 0500 */ sub.s  $f6, $f0, $f4
/* 0504 */ b      .L54C
/* 0508 */ swc1   $f6, 0x4($a3)
.L50C:
/* 050C */ lw     $at, GOT_D_8008C958($gp)
/* 0510 */ lwc1   $f18, 0x4($a3)
/* 0514 */ mtc1   $zero, $f0
/* 0518 */ lwc1   $f10, 0x0($at)
/* 051C */ lui    $at, 0x40A0
/* 0520 */ mtc1   $at, $f8
/* 0524 */ nop
/* 0528 */ mul.s  $f16, $f10, $f8
/* 052C */ sub.s  $f4, $f18, $f16
/* 0530 */ swc1   $f4, 0x4($a3)
/* 0534 */ lwc1   $f6, 0x4($a3)
/* 0538 */ c.lt.s $f6, $f0
/* 053C */ nop
/* 0540 */ bc1f   .L54C
/* 0544 */ nop
/* 0548 */ swc1   $f0, 0x4($a3)
.L54C:
/* 054C */ lw     $t9, GOT_objFindTexture($gp)
/* 0550 */ or     $a1, $zero, $zero
/* 0554 */ or     $a2, $zero, $zero
/* 0558 */ jalr   $t9
/* 055C */ sw     $a3, 0x24($sp)
/* 0560 */ lw     $gp, 0x18($sp)
/* 0564 */ lw     $a3, 0x24($sp)
/* 0568 */ lw     $at, GOT_ro($gp)
/* 056C */ lwc1   $f0, 0x4($a3)
/* 0570 */ lwc1   $f10, %lo(ro_0)($at)
/* 0574 */ lui    $at, 0x4400
/* 0578 */ c.le.s $f10, $f0
/* 057C */ nop
/* 0580 */ bc1fl  .L5A8
/* 0584 */ trunc.w.s $f4, $f0
/* 0588 */ mtc1   $at, $f8
/* 058C */ nop
/* 0590 */ sub.s  $f18, $f8, $f0
/* 0594 */ trunc.w.s $f16, $f18
/* 0598 */ mfc1   $t9, $f16
/* 059C */ b      .L5B4
/* 05A0 */ sw     $t9, 0x0($v0)
/* 05A4 */ trunc.w.s $f4, $f0
.L5A8:
/* 05A8 */ mfc1   $t1, $f4
/* 05AC */ nop
/* 05B0 */ sw     $t1, 0x0($v0)
.L5B4:
/* 05B4 */ lw     $ra, 0x1C($sp)
/* 05B8 */ addiu  $sp, $sp, 0x20
/* 05BC */ jr     $ra
/* 05C0 */ nop
/* 05C4 */ nop
/* 05C8 */ nop
/* 05CC */ nop

dll_rodata
ro_0:
    .word 0x43804000  # 256.5f
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
