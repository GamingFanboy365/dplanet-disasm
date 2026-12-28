# DLL 429 (id 0x80DC): DFSH_Door1Speci (objects: DFSH_Door1Speci)
# text 0x630, rodata 0x0, data 0x0, bss 0x0
.include "dll.inc"

dll_header 7, 1, 0
dll_ctor   DFSH_Door1Speci_ctor
dll_dtor   DFSH_Door1Speci_dtor
dll_export DFSH_Door1Speci_setup  # 0
dll_export DFSH_Door1Speci_control  # 1
dll_export DFSH_Door1Speci_update  # 2
dll_export DFSH_Door1Speci_print  # 3
dll_export DFSH_Door1Speci_free  # 4
dll_export DFSH_Door1Speci_getModelFlags  # 5
dll_export DFSH_Door1Speci_getStateSize  # 6
dll_header_end

dll_got
got_import bitTableGet, 0x10
got_import objFindTexture, 0x14
got_import gDLL_animseq, 0x18
got_import objDrawModel, 0x1C
got_import D_8008C950, 0x20
got_import sinCosF_B, 0x24
got_import bitTableSet, 0x28
dll_gp_relocs
    .word DFSH_Door1Speci_setup
    .word DFSH_Door1Speci_control
    .word DFSH_Door1Speci_print
    .word DFSH_Door1Speci_seqCallback
dll_data_relocs
dll_got_end

dll_text

glabel DFSH_Door1Speci_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel DFSH_Door1Speci_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel DFSH_Door1Speci_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x28
/* 0028 */ sw     $s0, 0x14($sp)
/* 002C */ or     $s0, $a1, $zero
/* 0030 */ sw     $ra, 0x1C($sp)
/* 0034 */ sw     $gp, 0x18($sp)
/* 0038 */ sw     $a2, 0x30($sp)
/* 003C */ or     $a3, $a0, $zero
/* 0040 */ lw     $t9, GOT_bitTableGet($gp)
/* 0044 */ lw     $v1, 0xB8($a3)
/* 0048 */ lh     $a0, 0x22($s0)
/* 004C */ sw     $a3, 0x28($sp)
/* 0050 */ jalr   $t9
/* 0054 */ sw     $v1, 0x24($sp)
/* 0058 */ lw     $gp, 0x18($sp)
/* 005C */ lw     $v1, 0x24($sp)
/* 0060 */ beqz   $v0, .L74
/* 0064 */ lw     $a3, 0x28($sp)
/* 0068 */ addiu  $t6, $zero, 0x2
/* 006C */ b      .L78
/* 0070 */ sb     $t6, 0x3($v1)
.L74:
/* 0074 */ sb     $zero, 0x3($v1)
.L78:
/* 0078 */ lw     $t9, GOT_objFindTexture($gp)
/* 007C */ or     $a0, $a3, $zero
/* 0080 */ or     $a1, $zero, $zero
/* 0084 */ or     $a2, $zero, $zero
/* 0088 */ sw     $v1, 0x24($sp)
/* 008C */ jalr   $t9
/* 0090 */ sw     $a3, 0x28($sp)
/* 0094 */ lw     $gp, 0x18($sp)
/* 0098 */ lw     $v1, 0x24($sp)
/* 009C */ beqz   $v0, .LC4
/* 00A0 */ lw     $a3, 0x28($sp)
/* 00A4 */ lbu    $t7, 0x3($v1)
/* 00A8 */ addiu  $at, $zero, 0x2
/* 00AC */ addiu  $t8, $zero, 0x1
/* 00B0 */ bnel   $t7, $at, .LC4
/* 00B4 */ sw     $zero, 0x0($v0)
/* 00B8 */ b      .LC4
/* 00BC */ sw     $t8, 0x0($v0)
/* 00C0 */ sw     $zero, 0x0($v0)
.LC4:
/* 00C4 */ addiu  $t9, $zero, 0x1
/* 00C8 */ sb     $t9, 0x4($v1)
/* 00CC */ lbu    $t0, 0x1F($s0)
/* 00D0 */ lw     $t2, GOT_text($gp)
/* 00D4 */ addiu  $t3, $zero, 0x40
/* 00D8 */ sll    $t1, $t0, 8
/* 00DC */ addiu  $t2, $t2, %lo(DFSH_Door1Speci_seqCallback)
/* 00E0 */ sh     $t1, 0x0($a3)
/* 00E4 */ sw     $t2, 0xBC($a3)
/* 00E8 */ lbu    $v0, 0x21($s0)
/* 00EC */ lui    $at, 0x4F80
/* 00F0 */ bnel   $v0, $zero, .L104
/* 00F4 */ mtc1   $v0, $f4
/* 00F8 */ sb     $t3, 0x21($s0)
/* 00FC */ andi   $v0, $t3, 0xFF
/* 0100 */ mtc1   $v0, $f4
.L104:
/* 0104 */ bgez   $v0, .L118
/* 0108 */ cvt.s.w $f6, $f4
/* 010C */ mtc1   $at, $f8
/* 0110 */ nop
/* 0114 */ add.s  $f6, $f6, $f8
.L118:
/* 0118 */ lui    $at, 0x3C80
/* 011C */ mtc1   $at, $f10
/* 0120 */ mtc1   $zero, $f18
/* 0124 */ lui    $at, 0x3F80
/* 0128 */ mul.s  $f16, $f6, $f10
/* 012C */ swc1   $f16, 0x8($a3)
/* 0130 */ lwc1   $f0, 0x8($a3)
/* 0134 */ c.eq.s $f18, $f0
/* 0138 */ nop
/* 013C */ bc1fl  .L158
/* 0140 */ lw     $t4, 0x50($a3)
/* 0144 */ mtc1   $at, $f4
/* 0148 */ nop
/* 014C */ swc1   $f4, 0x8($a3)
/* 0150 */ lwc1   $f0, 0x8($a3)
/* 0154 */ lw     $t4, 0x50($a3)
.L158:
/* 0158 */ addiu  $at, $zero, -0x1
/* 015C */ lwc1   $f8, 0x4($t4)
/* 0160 */ mul.s  $f6, $f0, $f8
/* 0164 */ swc1   $f6, 0x8($a3)
/* 0168 */ lh     $a0, 0x1A($s0)
/* 016C */ beql   $a0, $at, .L198
/* 0170 */ sb     $zero, 0x2($v1)
/* 0174 */ lw     $t9, GOT_bitTableGet($gp)
/* 0178 */ sw     $v1, 0x24($sp)
/* 017C */ jalr   $t9
/* 0180 */ nop
/* 0184 */ lw     $v1, 0x24($sp)
/* 0188 */ lw     $gp, 0x18($sp)
/* 018C */ b      .L198
/* 0190 */ sb     $v0, 0x2($v1)
/* 0194 */ sb     $zero, 0x2($v1)
.L198:
/* 0198 */ sh     $zero, 0x0($v1)
/* 019C */ lw     $ra, 0x1C($sp)
/* 01A0 */ lw     $s0, 0x14($sp)
/* 01A4 */ addiu  $sp, $sp, 0x28
/* 01A8 */ jr     $ra
/* 01AC */ nop

# export 1
glabel DFSH_Door1Speci_control
/* 01B0 */ lui    $gp, 0x0
/* 01B4 */ ori    $gp, $gp, 0x0
/* 01B8 */ nop
/* 01BC */ addiu  $sp, $sp, -0x30
/* 01C0 */ sw     $ra, 0x1C($sp)
/* 01C4 */ sw     $gp, 0x18($sp)
/* 01C8 */ or     $a3, $a0, $zero
/* 01CC */ lw     $v1, 0xB8($a3)
/* 01D0 */ lw     $v0, 0x4C($a3)
/* 01D4 */ lbu    $t6, 0x4($v1)
/* 01D8 */ beql   $t6, $zero, .L284
/* 01DC */ lw     $ra, 0x1C($sp)
/* 01E0 */ lh     $a1, 0x1C($v0)
/* 01E4 */ addiu  $a2, $zero, -0x1
/* 01E8 */ beqz   $a1, .L244
/* 01EC */ nop
/* 01F0 */ lbu    $t7, 0x2($v1)
/* 01F4 */ beqz   $t7, .L244
/* 01F8 */ nop
/* 01FC */ lw     $t8, GOT_gDLL_animseq($gp)
/* 0200 */ lbu    $a2, 0x20($v0)
/* 0204 */ sw     $a3, 0x30($sp)
/* 0208 */ lw     $t8, 0x0($t8)
/* 020C */ sw     $v1, 0x2C($sp)
/* 0210 */ sw     $v0, 0x28($sp)
/* 0214 */ sw     $a2, 0x24($sp)
/* 0218 */ lw     $t9, 0x0($t8)
/* 021C */ or     $a0, $a3, $zero
/* 0220 */ lw     $t9, 0x54($t9)  # gDLL_animseq[20]
/* 0224 */ jalr   $t9
/* 0228 */ nop
/* 022C */ lw     $gp, 0x18($sp)
/* 0230 */ lw     $v0, 0x28($sp)
/* 0234 */ lw     $v1, 0x2C($sp)
/* 0238 */ lw     $a2, 0x24($sp)
/* 023C */ b      .L244
/* 0240 */ lw     $a3, 0x30($sp)
.L244:
/* 0244 */ lb     $a0, 0x1E($v0)
/* 0248 */ addiu  $at, $zero, -0x1
/* 024C */ beql   $a0, $at, .L280
/* 0250 */ sb     $zero, 0x4($v1)
/* 0254 */ lw     $t0, GOT_gDLL_animseq($gp)
/* 0258 */ sw     $v1, 0x2C($sp)
/* 025C */ or     $a1, $a3, $zero
/* 0260 */ lw     $t0, 0x0($t0)
/* 0264 */ lw     $t1, 0x0($t0)
/* 0268 */ lw     $t9, 0x48($t1)  # gDLL_animseq[17]
/* 026C */ jalr   $t9
/* 0270 */ nop
/* 0274 */ lw     $gp, 0x18($sp)
/* 0278 */ lw     $v1, 0x2C($sp)
/* 027C */ sb     $zero, 0x4($v1)
.L280:
/* 0280 */ lw     $ra, 0x1C($sp)
.L284:
/* 0284 */ addiu  $sp, $sp, 0x30
/* 0288 */ jr     $ra
/* 028C */ nop

# export 2
glabel DFSH_Door1Speci_update
/* 0290 */ sw     $a0, 0x0($sp)
/* 0294 */ jr     $ra
/* 0298 */ nop

# export 3
glabel DFSH_Door1Speci_print
/* 029C */ lui    $gp, 0x0
/* 02A0 */ ori    $gp, $gp, 0x0
/* 02A4 */ nop
/* 02A8 */ addiu  $sp, $sp, -0x28
/* 02AC */ sw     $ra, 0x24($sp)
/* 02B0 */ sw     $gp, 0x20($sp)
/* 02B4 */ lb     $t6, 0x3F($sp)
/* 02B8 */ lw     $t7, 0x38($sp)
/* 02BC */ lui    $at, 0x3F80
/* 02C0 */ beql   $t6, $zero, .L2E4
/* 02C4 */ lw     $ra, 0x24($sp)
/* 02C8 */ lw     $t9, GOT_objDrawModel($gp)
/* 02CC */ mtc1   $at, $f18
/* 02D0 */ sw     $t7, 0x10($sp)
/* 02D4 */ jalr   $t9
/* 02D8 */ swc1   $f18, 0x14($sp)
/* 02DC */ lw     $gp, 0x20($sp)
/* 02E0 */ lw     $ra, 0x24($sp)
.L2E4:
/* 02E4 */ addiu  $sp, $sp, 0x28
/* 02E8 */ jr     $ra
/* 02EC */ nop

# export 4
glabel DFSH_Door1Speci_free
/* 02F0 */ sw     $a0, 0x0($sp)
/* 02F4 */ sw     $a1, 0x4($sp)
/* 02F8 */ jr     $ra
/* 02FC */ nop

# export 5
glabel DFSH_Door1Speci_getModelFlags
/* 0300 */ sw     $a0, 0x0($sp)
/* 0304 */ or     $v0, $zero, $zero
/* 0308 */ jr     $ra
/* 030C */ nop

# export 6
glabel DFSH_Door1Speci_getStateSize
/* 0310 */ sw     $a0, 0x0($sp)
/* 0314 */ sw     $a1, 0x4($sp)
/* 0318 */ addiu  $v0, $zero, 0x6
/* 031C */ jr     $ra
/* 0320 */ nop

# Lights up the door by bit 0x22 of its placement, opens and closes it by another bit.
glabel DFSH_Door1Speci_seqCallback
/* 0324 */ lui    $gp, 0x0
/* 0328 */ ori    $gp, $gp, 0x0
/* 032C */ nop
/* 0330 */ addiu  $sp, $sp, -0x38
/* 0334 */ sw     $s5, 0x2C($sp)
/* 0338 */ or     $s5, $a2, $zero
/* 033C */ sw     $ra, 0x34($sp)
/* 0340 */ sw     $gp, 0x30($sp)
/* 0344 */ sw     $s4, 0x28($sp)
/* 0348 */ sw     $s3, 0x24($sp)
/* 034C */ sw     $s2, 0x20($sp)
/* 0350 */ sw     $s1, 0x1C($sp)
/* 0354 */ sw     $s0, 0x18($sp)
/* 0358 */ sw     $a1, 0x3C($sp)
/* 035C */ sw     $a3, 0x44($sp)
/* 0360 */ lw     $s2, 0xB8($a0)
/* 0364 */ lw     $s4, 0x4C($a0)
/* 0368 */ addiu  $s3, $zero, 0x1
/* 036C */ lbu    $v0, 0x3($s2)
/* 0370 */ beqz   $v0, .L390
/* 0374 */ nop
/* 0378 */ beq    $v0, $s3, .L3B8
/* 037C */ addiu  $at, $zero, 0x2
/* 0380 */ beq    $v0, $at, .L408
/* 0384 */ nop
/* 0388 */ b      .L408
/* 038C */ nop
.L390:
/* 0390 */ lw     $t9, GOT_bitTableGet($gp)
/* 0394 */ lh     $a0, 0x22($s4)
/* 0398 */ jalr   $t9
/* 039C */ nop
/* 03A0 */ beqz   $v0, .L3B0
/* 03A4 */ lw     $gp, 0x30($sp)
/* 03A8 */ addiu  $t6, $zero, 0x1
/* 03AC */ sb     $t6, 0x3($s2)
.L3B0:
/* 03B0 */ b      .L498
/* 03B4 */ addiu  $s3, $zero, 0x1
.L3B8:
/* 03B8 */ lw     $t9, GOT_objFindTexture($gp)
/* 03BC */ or     $a1, $zero, $zero
/* 03C0 */ or     $a2, $zero, $zero
/* 03C4 */ jalr   $t9
/* 03C8 */ nop
/* 03CC */ beqz   $v0, .L498
/* 03D0 */ lw     $gp, 0x30($sp)
/* 03D4 */ lw     $t8, GOT_D_8008C950($gp)
/* 03D8 */ lw     $t7, 0x0($v0)
/* 03DC */ addiu  $t0, $zero, 0x2
/* 03E0 */ lbu    $t8, 0x0($t8)
/* 03E4 */ sll    $t9, $t8, 3
/* 03E8 */ addu   $v1, $t7, $t9
/* 03EC */ slti   $at, $v1, 0x101
/* 03F0 */ bnez   $at, .L400
/* 03F4 */ nop
/* 03F8 */ addiu  $v1, $zero, 0x100
/* 03FC */ sb     $t0, 0x3($s2)
.L400:
/* 0400 */ b      .L498
/* 0404 */ sw     $v1, 0x0($v0)
.L408:
/* 0408 */ lw     $t9, GOT_objFindTexture($gp)
/* 040C */ or     $a1, $zero, $zero
/* 0410 */ or     $a2, $zero, $zero
/* 0414 */ jalr   $t9
/* 0418 */ nop
/* 041C */ lw     $gp, 0x30($sp)
/* 0420 */ beqz   $v0, .L498
/* 0424 */ or     $s0, $v0, $zero
/* 0428 */ lw     $t2, GOT_D_8008C950($gp)
/* 042C */ lhu    $t1, 0x0($s2)
/* 0430 */ lbu    $t2, 0x0($t2)
/* 0434 */ sll    $t3, $t2, 2
/* 0438 */ subu   $t3, $t3, $t2
/* 043C */ sll    $t3, $t3, 3
/* 0440 */ addu   $t3, $t3, $t2
/* 0444 */ sll    $t3, $t3, 5
/* 0448 */ addu   $t4, $t1, $t3
/* 044C */ sh     $t4, 0x0($s2)
/* 0450 */ lw     $t9, GOT_sinCosF_B($gp)
/* 0454 */ lh     $a0, 0x0($s2)
/* 0458 */ jalr   $t9
/* 045C */ nop
/* 0460 */ lui    $at, 0x3F80
/* 0464 */ mtc1   $at, $f4
/* 0468 */ lui    $at, 0x4248
/* 046C */ mtc1   $at, $f8
/* 0470 */ sub.s  $f6, $f4, $f0
/* 0474 */ lui    $at, 0x4380
/* 0478 */ mtc1   $at, $f16
/* 047C */ lw     $gp, 0x30($sp)
/* 0480 */ mul.s  $f10, $f6, $f8
/* 0484 */ sub.s  $f18, $f16, $f10
/* 0488 */ trunc.w.s $f4, $f18
/* 048C */ mfc1   $t6, $f4
/* 0490 */ nop
/* 0494 */ sw     $t6, 0x0($s0)
.L498:
/* 0498 */ lbu    $v1, 0x2($s2)
/* 049C */ bnez   $v1, .L4C8
/* 04A0 */ nop
/* 04A4 */ lw     $t9, GOT_bitTableGet($gp)
/* 04A8 */ lh     $a0, 0x18($s4)
/* 04AC */ jalr   $t9
/* 04B0 */ nop
/* 04B4 */ beqz   $v0, .L4F0
/* 04B8 */ lw     $gp, 0x30($sp)
/* 04BC */ addiu  $t8, $zero, 0x2
/* 04C0 */ b      .L4F0
/* 04C4 */ sb     $t8, 0x2($s2)
.L4C8:
/* 04C8 */ bnel   $s3, $v1, .L4F4
/* 04CC */ lbu    $v1, 0x2($s2)
/* 04D0 */ lw     $t9, GOT_bitTableGet($gp)
/* 04D4 */ lh     $a0, 0x18($s4)
/* 04D8 */ jalr   $t9
/* 04DC */ nop
/* 04E0 */ bnez   $v0, .L4F0
/* 04E4 */ lw     $gp, 0x30($sp)
/* 04E8 */ addiu  $t7, $zero, 0x3
/* 04EC */ sb     $t7, 0x2($s2)
.L4F0:
/* 04F0 */ lbu    $v1, 0x2($s2)
.L4F4:
/* 04F4 */ addiu  $at, $zero, 0x3
/* 04F8 */ xori   $a0, $v1, 0x2
/* 04FC */ sltiu  $a0, $a0, 0x1
/* 0500 */ beqz   $a0, .L580
/* 0504 */ nop
/* 0508 */ lbu    $t9, 0x98($s5)
/* 050C */ or     $s1, $zero, $zero
/* 0510 */ or     $s0, $s5, $zero
/* 0514 */ blezl  $t9, .L5F4
/* 0518 */ sltiu  $v0, $a0, 0x1
/* 051C */ lbu    $t0, 0x8E($s0)
.L520:
/* 0520 */ addiu  $at, $zero, 0x2
/* 0524 */ addiu  $t2, $zero, 0x1
/* 0528 */ bnel   $t0, $at, .L55C
/* 052C */ lbu    $t1, 0x98($s5)
/* 0530 */ sb     $t2, 0x2($s2)
/* 0534 */ lh     $a0, 0x1A($s4)
/* 0538 */ addiu  $at, $zero, -0x1
/* 053C */ beql   $a0, $at, .L55C
/* 0540 */ lbu    $t1, 0x98($s5)
/* 0544 */ lw     $t9, GOT_bitTableSet($gp)
/* 0548 */ addiu  $a1, $zero, 0x1
/* 054C */ jalr   $t9
/* 0550 */ nop
/* 0554 */ lw     $gp, 0x30($sp)
/* 0558 */ lbu    $t1, 0x98($s5)
.L55C:
/* 055C */ addiu  $s1, $s1, 0x1
/* 0560 */ addiu  $s0, $s0, 0x1
/* 0564 */ slt    $at, $s1, $t1
/* 0568 */ bnel   $at, $zero, .L520
/* 056C */ lbu    $t0, 0x8E($s0)
/* 0570 */ lbu    $v1, 0x2($s2)
/* 0574 */ xori   $a0, $v1, 0x2
/* 0578 */ b      .L5F0
/* 057C */ sltiu  $a0, $a0, 0x1
.L580:
/* 0580 */ bnel   $v1, $at, .L5F4
/* 0584 */ sltiu  $v0, $a0, 0x1
/* 0588 */ lbu    $t3, 0x98($s5)
/* 058C */ or     $s1, $zero, $zero
/* 0590 */ or     $s0, $s5, $zero
/* 0594 */ blezl  $t3, .L5F4
/* 0598 */ sltiu  $v0, $a0, 0x1
/* 059C */ lbu    $t4, 0x8E($s0)
.L5A0:
/* 05A0 */ bnel   $s3, $t4, .L5D0
/* 05A4 */ lbu    $t5, 0x98($s5)
/* 05A8 */ sb     $zero, 0x2($s2)
/* 05AC */ lh     $a0, 0x1A($s4)
/* 05B0 */ beql   $s3, $a0, .L5D0
/* 05B4 */ lbu    $t5, 0x98($s5)
/* 05B8 */ lw     $t9, GOT_bitTableSet($gp)
/* 05BC */ or     $a1, $zero, $zero
/* 05C0 */ jalr   $t9
/* 05C4 */ nop
/* 05C8 */ lw     $gp, 0x30($sp)
/* 05CC */ lbu    $t5, 0x98($s5)
.L5D0:
/* 05D0 */ addiu  $s1, $s1, 0x1
/* 05D4 */ addiu  $s0, $s0, 0x1
/* 05D8 */ slt    $at, $s1, $t5
/* 05DC */ bnel   $at, $zero, .L5A0
/* 05E0 */ lbu    $t4, 0x8E($s0)
/* 05E4 */ lbu    $v1, 0x2($s2)
/* 05E8 */ xori   $a0, $v1, 0x2
/* 05EC */ sltiu  $a0, $a0, 0x1
.L5F0:
/* 05F0 */ sltiu  $v0, $a0, 0x1
.L5F4:
/* 05F4 */ beqz   $v0, .L608
/* 05F8 */ lw     $s0, 0x18($sp)
/* 05FC */ xori   $v0, $v1, 0x3
/* 0600 */ sltiu  $v0, $v0, 0x1
/* 0604 */ sltiu  $v0, $v0, 0x1
.L608:
/* 0608 */ lw     $ra, 0x34($sp)
/* 060C */ lw     $s1, 0x1C($sp)
/* 0610 */ lw     $s2, 0x20($sp)
/* 0614 */ lw     $s3, 0x24($sp)
/* 0618 */ lw     $s4, 0x28($sp)
/* 061C */ lw     $s5, 0x2C($sp)
/* 0620 */ jr     $ra
/* 0624 */ addiu  $sp, $sp, 0x38
/* 0628 */ nop
/* 062C */ nop
