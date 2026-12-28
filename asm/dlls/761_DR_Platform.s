# DLL 761 (id 0x8228): DR_Platform (objects: DR_Platform)
# text 0x6B0, rodata 0x0, data 0x0, bss 0x0
.include "dll.inc"

dll_header 7, 1, 0
dll_ctor   DR_Platform_ctor
dll_dtor   DR_Platform_dtor
dll_export DR_Platform_setup  # 0
dll_export DR_Platform_control  # 1
dll_export DR_Platform_update  # 2
dll_export DR_Platform_print  # 3
dll_export DR_Platform_free  # 4
dll_export DR_Platform_getModelFlags  # 5
dll_export DR_Platform_getStateSize  # 6
dll_header_end

dll_got
got_import bitTableGet, 0x10
got_import sinCosF_A, 0x14
got_import sinCosF_B, 0x18
got_import gDLL_animseq, 0x1C
got_import objDrawModel, 0x20
got_import bitTableSet, 0x24
got_import camGetActive, 0x28
dll_gp_relocs
    .word DR_Platform_setup
    .word DR_Platform_control
    .word DR_Platform_print
    .word DR_Platform_seqCallback
    .word DR_Platform_toggleSideBit
dll_data_relocs
dll_got_end

dll_text

glabel DR_Platform_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel DR_Platform_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel DR_Platform_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x28
/* 0028 */ sw     $s0, 0x14($sp)
/* 002C */ or     $s0, $a0, $zero
/* 0030 */ sw     $ra, 0x1C($sp)
/* 0034 */ sw     $gp, 0x18($sp)
/* 0038 */ sw     $a2, 0x30($sp)
/* 003C */ lw     $v1, 0xB8($s0)
/* 0040 */ addiu  $t6, $zero, 0x1
/* 0044 */ lw     $t9, GOT_text($gp)
/* 0048 */ sb     $t6, 0xD($v1)
/* 004C */ lbu    $t7, 0x1F($a1)
/* 0050 */ lhu    $t0, 0xB0($s0)
/* 0054 */ addiu  $t9, $t9, %lo(DR_Platform_seqCallback)
/* 0058 */ sll    $t8, $t7, 8
/* 005C */ ori    $t1, $t0, 0x6000
/* 0060 */ sh     $t8, 0x0($s0)
/* 0064 */ sw     $t9, 0xBC($s0)
/* 0068 */ sh     $t1, 0xB0($s0)
/* 006C */ lbu    $t2, 0x21($a1)
/* 0070 */ lui    $at, 0x4F80
/* 0074 */ mtc1   $t2, $f4
/* 0078 */ bgez   $t2, .L8C
/* 007C */ cvt.s.w $f6, $f4
/* 0080 */ mtc1   $at, $f8
/* 0084 */ nop
/* 0088 */ add.s  $f6, $f6, $f8
.L8C:
/* 008C */ lui    $at, 0x3C80
/* 0090 */ mtc1   $at, $f10
/* 0094 */ mtc1   $zero, $f18
/* 0098 */ lui    $at, 0x3F80
/* 009C */ mul.s  $f16, $f6, $f10
/* 00A0 */ swc1   $f16, 0x8($s0)
/* 00A4 */ lwc1   $f0, 0x8($s0)
/* 00A8 */ c.eq.s $f18, $f0
/* 00AC */ nop
/* 00B0 */ bc1fl  .LCC
/* 00B4 */ lw     $t3, 0x50($s0)
/* 00B8 */ mtc1   $at, $f4
/* 00BC */ nop
/* 00C0 */ swc1   $f4, 0x8($s0)
/* 00C4 */ lwc1   $f0, 0x8($s0)
/* 00C8 */ lw     $t3, 0x50($s0)
.LCC:
/* 00CC */ addiu  $at, $zero, -0x1
/* 00D0 */ lwc1   $f8, 0x4($t3)
/* 00D4 */ mul.s  $f6, $f0, $f8
/* 00D8 */ swc1   $f6, 0x8($s0)
/* 00DC */ lh     $a0, 0x1A($a1)
/* 00E0 */ beql   $a0, $at, .L10C
/* 00E4 */ sb     $zero, 0xC($v1)
/* 00E8 */ lw     $t9, GOT_bitTableGet($gp)
/* 00EC */ sw     $v1, 0x24($sp)
/* 00F0 */ jalr   $t9
/* 00F4 */ nop
/* 00F8 */ lw     $v1, 0x24($sp)
/* 00FC */ lw     $gp, 0x18($sp)
/* 0100 */ b      .L10C
/* 0104 */ sb     $v0, 0xC($v1)
/* 0108 */ sb     $zero, 0xC($v1)
.L10C:
/* 010C */ lw     $t9, GOT_sinCosF_A($gp)
/* 0110 */ lh     $a0, 0x0($s0)
/* 0114 */ sw     $v1, 0x24($sp)
/* 0118 */ jalr   $t9
/* 011C */ nop
/* 0120 */ lw     $v1, 0x24($sp)
/* 0124 */ lw     $gp, 0x18($sp)
/* 0128 */ swc1   $f0, 0x0($v1)
/* 012C */ lw     $t9, GOT_sinCosF_B($gp)
/* 0130 */ lh     $a0, 0x0($s0)
/* 0134 */ jalr   $t9
/* 0138 */ nop
/* 013C */ lw     $v1, 0x24($sp)
/* 0140 */ lw     $gp, 0x18($sp)
/* 0144 */ swc1   $f0, 0x4($v1)
/* 0148 */ lwc1   $f16, 0xC($s0)
/* 014C */ lwc1   $f10, 0x0($v1)
/* 0150 */ lwc1   $f4, 0x14($s0)
/* 0154 */ mul.s  $f18, $f10, $f16
/* 0158 */ nop
/* 015C */ mul.s  $f8, $f0, $f4
/* 0160 */ add.s  $f6, $f18, $f8
/* 0164 */ neg.s  $f10, $f6
/* 0168 */ swc1   $f10, 0x8($v1)
/* 016C */ lw     $ra, 0x1C($sp)
/* 0170 */ lw     $s0, 0x14($sp)
/* 0174 */ jr     $ra
/* 0178 */ addiu  $sp, $sp, 0x28

# export 1
glabel DR_Platform_control
/* 017C */ lui    $gp, 0x0
/* 0180 */ ori    $gp, $gp, 0x0
/* 0184 */ nop
/* 0188 */ addiu  $sp, $sp, -0x30
/* 018C */ sw     $ra, 0x1C($sp)
/* 0190 */ sw     $gp, 0x18($sp)
/* 0194 */ or     $a3, $a0, $zero
/* 0198 */ lw     $v1, 0xB8($a3)
/* 019C */ lw     $v0, 0x4C($a3)
/* 01A0 */ lbu    $t6, 0xD($v1)
/* 01A4 */ beql   $t6, $zero, .L250
/* 01A8 */ lw     $ra, 0x1C($sp)
/* 01AC */ lh     $a1, 0x1C($v0)
/* 01B0 */ addiu  $a2, $zero, -0x1
/* 01B4 */ beqz   $a1, .L210
/* 01B8 */ nop
/* 01BC */ lbu    $t7, 0xC($v1)
/* 01C0 */ beqz   $t7, .L210
/* 01C4 */ nop
/* 01C8 */ lw     $t8, GOT_gDLL_animseq($gp)
/* 01CC */ lbu    $a2, 0x20($v0)
/* 01D0 */ sw     $a3, 0x30($sp)
/* 01D4 */ lw     $t8, 0x0($t8)
/* 01D8 */ sw     $v1, 0x2C($sp)
/* 01DC */ sw     $v0, 0x28($sp)
/* 01E0 */ sw     $a2, 0x24($sp)
/* 01E4 */ lw     $t9, 0x0($t8)
/* 01E8 */ or     $a0, $a3, $zero
/* 01EC */ lw     $t9, 0x54($t9)  # gDLL_animseq[20]
/* 01F0 */ jalr   $t9
/* 01F4 */ nop
/* 01F8 */ lw     $gp, 0x18($sp)
/* 01FC */ lw     $v0, 0x28($sp)
/* 0200 */ lw     $v1, 0x2C($sp)
/* 0204 */ lw     $a2, 0x24($sp)
/* 0208 */ b      .L210
/* 020C */ lw     $a3, 0x30($sp)
.L210:
/* 0210 */ lb     $a0, 0x1E($v0)
/* 0214 */ addiu  $at, $zero, -0x1
/* 0218 */ beql   $a0, $at, .L24C
/* 021C */ sb     $zero, 0xD($v1)
/* 0220 */ lw     $t0, GOT_gDLL_animseq($gp)
/* 0224 */ sw     $v1, 0x2C($sp)
/* 0228 */ or     $a1, $a3, $zero
/* 022C */ lw     $t0, 0x0($t0)
/* 0230 */ lw     $t1, 0x0($t0)
/* 0234 */ lw     $t9, 0x48($t1)  # gDLL_animseq[17]
/* 0238 */ jalr   $t9
/* 023C */ nop
/* 0240 */ lw     $gp, 0x18($sp)
/* 0244 */ lw     $v1, 0x2C($sp)
/* 0248 */ sb     $zero, 0xD($v1)
.L24C:
/* 024C */ lw     $ra, 0x1C($sp)
.L250:
/* 0250 */ addiu  $sp, $sp, 0x30
/* 0254 */ jr     $ra
/* 0258 */ nop

# export 2
glabel DR_Platform_update
/* 025C */ sw     $a0, 0x0($sp)
/* 0260 */ jr     $ra
/* 0264 */ nop

# export 3
glabel DR_Platform_print
/* 0268 */ lui    $gp, 0x0
/* 026C */ ori    $gp, $gp, 0x0
/* 0270 */ nop
/* 0274 */ addiu  $sp, $sp, -0x28
/* 0278 */ sw     $ra, 0x24($sp)
/* 027C */ sw     $gp, 0x20($sp)
/* 0280 */ lb     $t6, 0x3F($sp)
/* 0284 */ lw     $t7, 0x38($sp)
/* 0288 */ lui    $at, 0x3F80
/* 028C */ beql   $t6, $zero, .L2B0
/* 0290 */ lw     $ra, 0x24($sp)
/* 0294 */ lw     $t9, GOT_objDrawModel($gp)
/* 0298 */ mtc1   $at, $f18
/* 029C */ sw     $t7, 0x10($sp)
/* 02A0 */ jalr   $t9
/* 02A4 */ swc1   $f18, 0x14($sp)
/* 02A8 */ lw     $gp, 0x20($sp)
/* 02AC */ lw     $ra, 0x24($sp)
.L2B0:
/* 02B0 */ addiu  $sp, $sp, 0x28
/* 02B4 */ jr     $ra
/* 02B8 */ nop

# export 4
glabel DR_Platform_free
/* 02BC */ sw     $a0, 0x0($sp)
/* 02C0 */ sw     $a1, 0x4($sp)
/* 02C4 */ jr     $ra
/* 02C8 */ nop

# export 5
glabel DR_Platform_getModelFlags
/* 02CC */ sw     $a0, 0x0($sp)
/* 02D0 */ or     $v0, $zero, $zero
/* 02D4 */ jr     $ra
/* 02D8 */ nop

# export 6
glabel DR_Platform_getStateSize
/* 02DC */ sw     $a0, 0x0($sp)
/* 02E0 */ sw     $a1, 0x4($sp)
/* 02E4 */ addiu  $v0, $zero, 0x10
/* 02E8 */ jr     $ra
/* 02EC */ nop

# moves up or down by its bits; breaks down with bit 0x656
glabel DR_Platform_seqCallback
/* 02F0 */ lui    $gp, 0x0
/* 02F4 */ ori    $gp, $gp, 0x0
/* 02F8 */ nop
/* 02FC */ addiu  $sp, $sp, -0x38
/* 0300 */ sw     $s5, 0x2C($sp)
/* 0304 */ sw     $s0, 0x18($sp)
/* 0308 */ or     $s0, $a0, $zero
/* 030C */ or     $s5, $a2, $zero
/* 0310 */ sw     $ra, 0x34($sp)
/* 0314 */ sw     $gp, 0x30($sp)
/* 0318 */ sw     $s4, 0x28($sp)
/* 031C */ sw     $s3, 0x24($sp)
/* 0320 */ sw     $s2, 0x20($sp)
/* 0324 */ sw     $s1, 0x1C($sp)
/* 0328 */ sw     $a1, 0x3C($sp)
/* 032C */ sw     $a3, 0x44($sp)
/* 0330 */ lw     $t9, GOT_bitTableGet($gp)
/* 0334 */ lw     $s2, 0xB8($s0)
/* 0338 */ lw     $s3, 0x4C($s0)
/* 033C */ jalr   $t9
/* 0340 */ addiu  $a0, $zero, 0x656
/* 0344 */ beqz   $v0, .L370
/* 0348 */ lw     $gp, 0x30($sp)
/* 034C */ lh     $t7, 0xE($s2)
/* 0350 */ bltzl  $t7, .L374
/* 0354 */ lh     $t2, 0xE($s2)
/* 0358 */ lbu    $t8, 0xE($s2)
/* 035C */ addiu  $v0, $zero, 0x4
/* 0360 */ andi   $t9, $t8, 0xFF7F
/* 0364 */ ori    $t0, $t9, 0x80
/* 0368 */ b      .L56C
/* 036C */ sb     $t0, 0xE($s2)
.L370:
/* 0370 */ lh     $t2, 0xE($s2)
.L374:
/* 0374 */ lui    $at, 0x4040
/* 0378 */ bgezl  $t2, .L398
/* 037C */ lbu    $v1, 0xC($s2)
/* 0380 */ lwc1   $f4, 0x10($s0)
/* 0384 */ mtc1   $at, $f6
/* 0388 */ nop
/* 038C */ sub.s  $f8, $f4, $f6
/* 0390 */ swc1   $f8, 0x10($s0)
/* 0394 */ lbu    $v1, 0xC($s2)
.L398:
/* 0398 */ addiu  $at, $zero, 0x1
/* 039C */ bnez   $v1, .L40C
/* 03A0 */ nop
/* 03A4 */ lw     $t9, GOT_bitTableGet($gp)
/* 03A8 */ lh     $a0, 0x18($s3)
/* 03AC */ jalr   $t9
/* 03B0 */ nop
/* 03B4 */ beqz   $v0, .L404
/* 03B8 */ lw     $gp, 0x30($sp)
/* 03BC */ lh     $a0, 0x22($s3)
/* 03C0 */ addiu  $s4, $zero, -0x1
/* 03C4 */ beq    $s4, $a0, .L3E0
/* 03C8 */ nop
/* 03CC */ lw     $t9, GOT_bitTableGet($gp)
/* 03D0 */ jalr   $t9
/* 03D4 */ nop
/* 03D8 */ beqz   $v0, .L404
/* 03DC */ lw     $gp, 0x30($sp)
.L3E0:
/* 03E0 */ lw     $t9, GOT_text($gp)
/* 03E4 */ or     $a0, $s2, $zero
/* 03E8 */ or     $a1, $s3, $zero
/* 03EC */ addiu  $t9, $t9, %lo(DR_Platform_toggleSideBit)
/* 03F0 */ jalr   $t9
/* 03F4 */ nop
/* 03F8 */ lw     $gp, 0x30($sp)
/* 03FC */ addiu  $t3, $zero, 0x2
/* 0400 */ sb     $t3, 0xC($s2)
.L404:
/* 0404 */ b      .L438
/* 0408 */ lbu    $v1, 0xC($s2)
.L40C:
/* 040C */ bnel   $v1, $at, .L438
/* 0410 */ lbu    $v1, 0xC($s2)
/* 0414 */ lw     $t9, GOT_bitTableGet($gp)
/* 0418 */ lh     $a0, 0x18($s3)
/* 041C */ jalr   $t9
/* 0420 */ nop
/* 0424 */ bnez   $v0, .L434
/* 0428 */ lw     $gp, 0x30($sp)
/* 042C */ addiu  $t4, $zero, 0x3
/* 0430 */ sb     $t4, 0xC($s2)
.L434:
/* 0434 */ lbu    $v1, 0xC($s2)
.L438:
/* 0438 */ addiu  $s4, $zero, -0x1
/* 043C */ addiu  $at, $zero, 0x3
/* 0440 */ xori   $a0, $v1, 0x2
/* 0444 */ sltiu  $a0, $a0, 0x1
/* 0448 */ beqz   $a0, .L4C4
/* 044C */ nop
/* 0450 */ lbu    $t5, 0x98($s5)
/* 0454 */ or     $s1, $zero, $zero
/* 0458 */ or     $s0, $s5, $zero
/* 045C */ blezl  $t5, .L558
/* 0460 */ sltiu  $v0, $a0, 0x1
/* 0464 */ lbu    $t6, 0x8E($s0)
.L468:
/* 0468 */ addiu  $at, $zero, 0x2
/* 046C */ addiu  $t7, $zero, 0x1
/* 0470 */ bnel   $t6, $at, .L4A0
/* 0474 */ lbu    $t8, 0x98($s5)
/* 0478 */ sb     $t7, 0xC($s2)
/* 047C */ lh     $a0, 0x1A($s3)
/* 0480 */ beql   $s4, $a0, .L4A0
/* 0484 */ lbu    $t8, 0x98($s5)
/* 0488 */ lw     $t9, GOT_bitTableSet($gp)
/* 048C */ addiu  $a1, $zero, 0x1
/* 0490 */ jalr   $t9
/* 0494 */ nop
/* 0498 */ lw     $gp, 0x30($sp)
/* 049C */ lbu    $t8, 0x98($s5)
.L4A0:
/* 04A0 */ addiu  $s1, $s1, 0x1
/* 04A4 */ addiu  $s0, $s0, 0x1
/* 04A8 */ slt    $at, $s1, $t8
/* 04AC */ bnel   $at, $zero, .L468
/* 04B0 */ lbu    $t6, 0x8E($s0)
/* 04B4 */ lbu    $v1, 0xC($s2)
/* 04B8 */ xori   $a0, $v1, 0x2
/* 04BC */ b      .L554
/* 04C0 */ sltiu  $a0, $a0, 0x1
.L4C4:
/* 04C4 */ bnel   $v1, $at, .L558
/* 04C8 */ sltiu  $v0, $a0, 0x1
/* 04CC */ lbu    $t9, 0x98($s5)
/* 04D0 */ or     $s1, $zero, $zero
/* 04D4 */ or     $s0, $s5, $zero
/* 04D8 */ blezl  $t9, .L558
/* 04DC */ sltiu  $v0, $a0, 0x1
/* 04E0 */ lbu    $t0, 0x8E($s0)
.L4E4:
/* 04E4 */ addiu  $at, $zero, 0x1
/* 04E8 */ bnel   $t0, $at, .L534
/* 04EC */ lbu    $t1, 0x98($s5)
/* 04F0 */ lw     $t9, GOT_text($gp)
/* 04F4 */ or     $a0, $s2, $zero
/* 04F8 */ or     $a1, $s3, $zero
/* 04FC */ addiu  $t9, $t9, %lo(DR_Platform_toggleSideBit)
/* 0500 */ jalr   $t9
/* 0504 */ nop
/* 0508 */ lw     $gp, 0x30($sp)
/* 050C */ sb     $zero, 0xC($s2)
/* 0510 */ lh     $a0, 0x1A($s3)
/* 0514 */ beql   $s4, $a0, .L534
/* 0518 */ lbu    $t1, 0x98($s5)
/* 051C */ lw     $t9, GOT_bitTableSet($gp)
/* 0520 */ or     $a1, $zero, $zero
/* 0524 */ jalr   $t9
/* 0528 */ nop
/* 052C */ lw     $gp, 0x30($sp)
/* 0530 */ lbu    $t1, 0x98($s5)
.L534:
/* 0534 */ addiu  $s1, $s1, 0x1
/* 0538 */ addiu  $s0, $s0, 0x1
/* 053C */ slt    $at, $s1, $t1
/* 0540 */ bnel   $at, $zero, .L4E4
/* 0544 */ lbu    $t0, 0x8E($s0)
/* 0548 */ lbu    $v1, 0xC($s2)
/* 054C */ xori   $a0, $v1, 0x2
/* 0550 */ sltiu  $a0, $a0, 0x1
.L554:
/* 0554 */ sltiu  $v0, $a0, 0x1
.L558:
/* 0558 */ beql   $v0, $zero, .L570
/* 055C */ lw     $ra, 0x34($sp)
/* 0560 */ xori   $v0, $v1, 0x3
/* 0564 */ sltiu  $v0, $v0, 0x1
/* 0568 */ sltiu  $v0, $v0, 0x1
.L56C:
/* 056C */ lw     $ra, 0x34($sp)
.L570:
/* 0570 */ lw     $s0, 0x18($sp)
/* 0574 */ lw     $s1, 0x1C($sp)
/* 0578 */ lw     $s2, 0x20($sp)
/* 057C */ lw     $s3, 0x24($sp)
/* 0580 */ lw     $s4, 0x28($sp)
/* 0584 */ lw     $s5, 0x2C($sp)
/* 0588 */ jr     $ra
/* 058C */ addiu  $sp, $sp, 0x38

# flips one of two bits by the side of a plane the camera is on
glabel DR_Platform_toggleSideBit
/* 0590 */ lui    $gp, 0x0
/* 0594 */ ori    $gp, $gp, 0x0
/* 0598 */ nop
/* 059C */ addiu  $sp, $sp, -0x20
/* 05A0 */ sw     $ra, 0x1C($sp)
/* 05A4 */ sw     $gp, 0x18($sp)
/* 05A8 */ or     $a2, $a1, $zero
/* 05AC */ lw     $t9, GOT_camGetActive($gp)
/* 05B0 */ sw     $a0, 0x20($sp)
/* 05B4 */ sw     $a2, 0x24($sp)
/* 05B8 */ jalr   $t9
/* 05BC */ nop
/* 05C0 */ lw     $a0, 0x20($sp)
/* 05C4 */ lwc1   $f6, 0xC($v0)
/* 05C8 */ lwc1   $f16, 0x14($v0)
/* 05CC */ lwc1   $f4, 0x0($a0)
/* 05D0 */ lwc1   $f10, 0x4($a0)
/* 05D4 */ lw     $gp, 0x18($sp)
/* 05D8 */ mul.s  $f8, $f4, $f6
/* 05DC */ lwc1   $f6, 0x8($a0)
/* 05E0 */ lw     $a2, 0x24($sp)
/* 05E4 */ mul.s  $f18, $f10, $f16
/* 05E8 */ mtc1   $zero, $f10
/* 05EC */ add.s  $f4, $f8, $f18
/* 05F0 */ add.s  $f0, $f4, $f6
/* 05F4 */ c.lt.s $f0, $f10
/* 05F8 */ nop
/* 05FC */ bc1fl  .L654
/* 0600 */ lh     $a0, 0x26($a2)
/* 0604 */ lh     $a0, 0x24($a2)
/* 0608 */ addiu  $at, $zero, -0x1
/* 060C */ beql   $a0, $at, .L6A4
/* 0610 */ lw     $ra, 0x1C($sp)
/* 0614 */ lw     $t9, GOT_bitTableGet($gp)
/* 0618 */ sw     $a2, 0x24($sp)
/* 061C */ jalr   $t9
/* 0620 */ nop
/* 0624 */ lw     $a2, 0x24($sp)
/* 0628 */ lw     $gp, 0x18($sp)
/* 062C */ lbu    $t7, 0x29($a2)
/* 0630 */ lw     $t9, GOT_bitTableSet($gp)
/* 0634 */ lh     $a0, 0x24($a2)
/* 0638 */ xor    $a1, $v0, $t7
/* 063C */ andi   $t8, $a1, 0xFF
/* 0640 */ jalr   $t9
/* 0644 */ or     $a1, $t8, $zero
/* 0648 */ b      .L6A0
/* 064C */ lw     $gp, 0x18($sp)
/* 0650 */ lh     $a0, 0x26($a2)
.L654:
/* 0654 */ addiu  $at, $zero, -0x1
/* 0658 */ beql   $a0, $at, .L6A4
/* 065C */ lw     $ra, 0x1C($sp)
/* 0660 */ lw     $t9, GOT_bitTableGet($gp)
/* 0664 */ sw     $a2, 0x24($sp)
/* 0668 */ jalr   $t9
/* 066C */ nop
/* 0670 */ lw     $a2, 0x24($sp)
/* 0674 */ lw     $gp, 0x18($sp)
/* 0678 */ or     $t9, $v0, $zero
/* 067C */ lbu    $t0, 0x29($a2)
/* 0680 */ lh     $a0, 0x26($a2)
/* 0684 */ xor    $a1, $t9, $t0
/* 0688 */ lw     $t9, GOT_bitTableSet($gp)
/* 068C */ andi   $t1, $a1, 0xFF
/* 0690 */ or     $a1, $t1, $zero
/* 0694 */ jalr   $t9
/* 0698 */ nop
/* 069C */ lw     $gp, 0x18($sp)
.L6A0:
/* 06A0 */ lw     $ra, 0x1C($sp)
.L6A4:
/* 06A4 */ addiu  $sp, $sp, 0x20
/* 06A8 */ jr     $ra
/* 06AC */ nop
