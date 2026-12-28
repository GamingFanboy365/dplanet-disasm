# DLL 309 (id 0x8064): KD_Sequences (objects: KD_Sequences, BossDrakor_sequ, KT_RexSequences, CFGoldenPerch, CFKyteGoldPerch, CFseqobject, CFseqobjectlev, WCSeqObject ... (32))
# text 0x5C0, rodata 0x30, data 0x0, bss 0x0
.include "dll.inc"

dll_header 7, 1, 0
dll_ctor   KD_Sequences_ctor
dll_dtor   KD_Sequences_dtor
dll_export KD_Sequences_setup  # 0
dll_export KD_Sequences_control  # 1
dll_export KD_Sequences_update  # 2
dll_export KD_Sequences_print  # 3
dll_export KD_Sequences_free  # 4
dll_export KD_Sequences_getModelFlags  # 5
dll_export KD_Sequences_getStateSize  # 6
dll_header_end

dll_got
got_import objAddObjectType, 0x10
got_import bitTableGet, 0x14
got_import bitTableSet, 0x18
got_import gDLL_animseq, 0x1C
got_import objDrawModel, 0x20
got_import objFreeObjectType, 0x24
got_import mapWarp, 0x28
dll_gp_relocs
    .word KD_Sequences_setup
    .word KD_Sequences_control
    .word KD_Sequences_print
    .word KD_Sequences_free
    .word KD_Sequences_seqCallback
dll_data_relocs
dll_got_end

dll_text

glabel KD_Sequences_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel KD_Sequences_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel KD_Sequences_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x28
/* 0028 */ sw     $a2, 0x30($sp)
/* 002C */ or     $a2, $a0, $zero
/* 0030 */ sw     $ra, 0x1C($sp)
/* 0034 */ sw     $gp, 0x18($sp)
/* 0038 */ sw     $a0, 0x28($sp)
/* 003C */ or     $a3, $a1, $zero
/* 0040 */ lbu    $t6, 0x1C($a3)
/* 0044 */ lw     $t8, GOT_text($gp)
/* 0048 */ lw     $t1, 0x50($a2)
/* 004C */ sll    $t7, $t6, 8
/* 0050 */ addiu  $t8, $t8, %lo(KD_Sequences_seqCallback)
/* 0054 */ sh     $t7, 0x0($a2)
/* 0058 */ sw     $t8, 0xBC($a2)
/* 005C */ lb     $t9, 0x1F($a3)
/* 0060 */ lw     $v1, 0xB8($a2)
/* 0064 */ or     $a0, $a2, $zero
/* 0068 */ sb     $t9, 0xAD($a2)
/* 006C */ lb     $t0, 0xAD($a2)
/* 0070 */ lb     $t2, 0x5D($t1)
/* 0074 */ addiu  $a1, $zero, 0x11
/* 0078 */ slt    $at, $t0, $t2
/* 007C */ bnez   $at, .L88
/* 0080 */ nop
/* 0084 */ sb     $zero, 0xAD($a2)
.L88:
/* 0088 */ lw     $t9, GOT_objAddObjectType($gp)
/* 008C */ sw     $v1, 0x24($sp)
/* 0090 */ sw     $a2, 0x28($sp)
/* 0094 */ jalr   $t9
/* 0098 */ sw     $a3, 0x2C($sp)
/* 009C */ lw     $v1, 0x24($sp)
/* 00A0 */ lw     $a3, 0x2C($sp)
/* 00A4 */ lw     $gp, 0x18($sp)
/* 00A8 */ lw     $a2, 0x28($sp)
/* 00AC */ sb     $zero, 0x0($v1)
/* 00B0 */ lh     $a0, 0x18($a3)
/* 00B4 */ addiu  $at, $zero, -0x1
/* 00B8 */ beql   $a0, $at, .L10C
/* 00BC */ sb     $zero, 0x1($v1)
/* 00C0 */ lw     $t9, GOT_bitTableGet($gp)
/* 00C4 */ sw     $v1, 0x24($sp)
/* 00C8 */ sw     $a2, 0x28($sp)
/* 00CC */ jalr   $t9
/* 00D0 */ sw     $a3, 0x2C($sp)
/* 00D4 */ lw     $gp, 0x18($sp)
/* 00D8 */ lw     $v1, 0x24($sp)
/* 00DC */ lw     $a2, 0x28($sp)
/* 00E0 */ beqz   $v0, .L108
/* 00E4 */ lw     $a3, 0x2C($sp)
/* 00E8 */ lbu    $t3, 0x0($v1)
/* 00EC */ ori    $t4, $t3, 0x1
/* 00F0 */ sb     $t4, 0x0($v1)
/* 00F4 */ lh     $t5, 0x20($a3)
/* 00F8 */ ori    $t7, $t4, 0x2
/* 00FC */ beql   $t5, $zero, .L10C
/* 0100 */ sb     $zero, 0x1($v1)
/* 0104 */ sb     $t7, 0x0($v1)
.L108:
/* 0108 */ sb     $zero, 0x1($v1)
.L10C:
/* 010C */ lhu    $t8, 0xB0($a2)
/* 0110 */ ori    $t9, $t8, 0x2000
/* 0114 */ sh     $t9, 0xB0($a2)
/* 0118 */ lw     $ra, 0x1C($sp)
/* 011C */ jr     $ra
/* 0120 */ addiu  $sp, $sp, 0x28

# export 1
glabel KD_Sequences_control
/* 0124 */ lui    $gp, 0x0
/* 0128 */ ori    $gp, $gp, 0x0
/* 012C */ nop
/* 0130 */ addiu  $sp, $sp, -0x28
/* 0134 */ sw     $ra, 0x1C($sp)
/* 0138 */ sw     $gp, 0x18($sp)
/* 013C */ sw     $s0, 0x14($sp)
/* 0140 */ sw     $a0, 0x28($sp)
/* 0144 */ lw     $t6, 0x28($sp)
/* 0148 */ lw     $a3, 0xB8($t6)
/* 014C */ lw     $s0, 0x4C($t6)
/* 0150 */ lbu    $v1, 0x0($a3)
/* 0154 */ andi   $t7, $v1, 0x4
/* 0158 */ beql   $t7, $zero, .L1E4
/* 015C */ andi   $t3, $v1, 0x1
/* 0160 */ lbu    $v0, 0x1D($s0)
/* 0164 */ andi   $t8, $v0, 0x1
/* 0168 */ beqz   $t8, .L1A0
/* 016C */ andi   $t0, $v0, 0x8
/* 0170 */ andi   $t9, $v0, 0x4
/* 0174 */ bnel   $t9, $zero, .L1D8
/* 0178 */ andi   $t2, $v1, 0xFFFB
/* 017C */ lw     $t9, GOT_bitTableSet($gp)
/* 0180 */ lh     $a0, 0x1A($s0)
/* 0184 */ sw     $a3, 0x24($sp)
/* 0188 */ jalr   $t9
/* 018C */ or     $a1, $zero, $zero
/* 0190 */ lw     $a3, 0x24($sp)
/* 0194 */ lw     $gp, 0x18($sp)
/* 0198 */ b      .L1D4
/* 019C */ lbu    $v1, 0x0($a3)
.L1A0:
/* 01A0 */ beql   $t0, $zero, .L1CC
/* 01A4 */ ori    $t1, $v1, 0x1
/* 01A8 */ lw     $t9, GOT_bitTableSet($gp)
/* 01AC */ lh     $a0, 0x18($s0)
/* 01B0 */ sw     $a3, 0x24($sp)
/* 01B4 */ jalr   $t9
/* 01B8 */ addiu  $a1, $zero, 0x1
/* 01BC */ lw     $a3, 0x24($sp)
/* 01C0 */ lw     $gp, 0x18($sp)
/* 01C4 */ lbu    $v1, 0x0($a3)
/* 01C8 */ ori    $t1, $v1, 0x1
.L1CC:
/* 01CC */ sb     $t1, 0x0($a3)
/* 01D0 */ andi   $v1, $t1, 0xFF
.L1D4:
/* 01D4 */ andi   $t2, $v1, 0xFFFB
.L1D8:
/* 01D8 */ sb     $t2, 0x0($a3)
/* 01DC */ andi   $v1, $t2, 0xFF
/* 01E0 */ andi   $t3, $v1, 0x1
.L1E4:
/* 01E4 */ bnez   $t3, .L2B8
/* 01E8 */ andi   $t2, $v1, 0x2
/* 01EC */ lw     $t9, GOT_bitTableGet($gp)
/* 01F0 */ lh     $a0, 0x18($s0)
/* 01F4 */ sw     $a3, 0x24($sp)
/* 01F8 */ jalr   $t9
/* 01FC */ nop
/* 0200 */ lw     $gp, 0x18($sp)
/* 0204 */ beqz   $v0, .L218
/* 0208 */ lw     $a3, 0x24($sp)
/* 020C */ lbu    $t4, 0x0($a3)
/* 0210 */ ori    $t5, $t4, 0x1
/* 0214 */ sb     $t5, 0x0($a3)
.L218:
/* 0218 */ lw     $t9, GOT_bitTableGet($gp)
/* 021C */ lh     $a0, 0x1A($s0)
/* 0220 */ sw     $a3, 0x24($sp)
/* 0224 */ jalr   $t9
/* 0228 */ nop
/* 022C */ lw     $a3, 0x24($sp)
/* 0230 */ sll    $v1, $v0, 24
/* 0234 */ sra    $t6, $v1, 24
/* 0238 */ lb     $t7, 0x1($a3)
/* 023C */ lw     $gp, 0x18($sp)
/* 0240 */ beql   $t7, $t6, .L3A8
/* 0244 */ lw     $ra, 0x1C($sp)
/* 0248 */ beqz   $t6, .L3A4
/* 024C */ sb     $t6, 0x1($a3)
/* 0250 */ lb     $a0, 0x1E($s0)
/* 0254 */ addiu  $at, $zero, -0x1
/* 0258 */ beql   $a0, $at, .L288
/* 025C */ lbu    $v0, 0x1D($s0)
/* 0260 */ lw     $t8, GOT_gDLL_animseq($gp)
/* 0264 */ lw     $a1, 0x28($sp)
/* 0268 */ addiu  $a2, $zero, -0x1
/* 026C */ lw     $t8, 0x0($t8)
/* 0270 */ lw     $t9, 0x0($t8)
/* 0274 */ lw     $t9, 0x48($t9)  # gDLL_animseq[17]
/* 0278 */ jalr   $t9
/* 027C */ nop
/* 0280 */ lw     $gp, 0x18($sp)
/* 0284 */ lbu    $v0, 0x1D($s0)
.L288:
/* 0288 */ andi   $t0, $v0, 0x1
/* 028C */ bnez   $t0, .L3A4
/* 0290 */ andi   $t1, $v0, 0xA
/* 0294 */ bnel   $t1, $zero, .L3A8
/* 0298 */ lw     $ra, 0x1C($sp)
/* 029C */ lw     $t9, GOT_bitTableSet($gp)
/* 02A0 */ lh     $a0, 0x18($s0)
/* 02A4 */ addiu  $a1, $zero, 0x1
/* 02A8 */ jalr   $t9
/* 02AC */ nop
/* 02B0 */ b      .L3A4
/* 02B4 */ lw     $gp, 0x18($sp)
.L2B8:
/* 02B8 */ beql   $t2, $zero, .L36C
/* 02BC */ lbu    $t4, 0x1D($s0)
/* 02C0 */ lw     $t3, GOT_gDLL_animseq($gp)
/* 02C4 */ lh     $a1, 0x20($s0)
/* 02C8 */ sw     $a3, 0x24($sp)
/* 02CC */ lw     $t3, 0x0($t3)
/* 02D0 */ lw     $a0, 0x28($sp)
/* 02D4 */ lw     $t4, 0x0($t3)
/* 02D8 */ lw     $t9, 0x54($t4)  # gDLL_animseq[20]
/* 02DC */ jalr   $t9
/* 02E0 */ nop
/* 02E4 */ lbu    $t5, 0x1D($s0)
/* 02E8 */ lw     $gp, 0x18($sp)
/* 02EC */ lw     $a3, 0x24($sp)
/* 02F0 */ andi   $t6, $t5, 0x10
/* 02F4 */ beqz   $t6, .L32C
/* 02F8 */ lw     $v0, GOT_gDLL_animseq($gp)
/* 02FC */ lw     $t7, 0x0($v0)
/* 0300 */ lb     $a0, 0x1E($s0)
/* 0304 */ lhu    $a2, 0x22($s0)
/* 0308 */ sw     $a3, 0x24($sp)
/* 030C */ lw     $t8, 0x0($t7)
/* 0310 */ lw     $a1, 0x28($sp)
/* 0314 */ lw     $t9, 0x48($t8)  # gDLL_animseq[17]
/* 0318 */ jalr   $t9
/* 031C */ nop
/* 0320 */ lw     $gp, 0x18($sp)
/* 0324 */ b      .L358
/* 0328 */ lw     $a3, 0x24($sp)
.L32C:
/* 032C */ lw     $t0, 0x0($v0)
/* 0330 */ lb     $a0, 0x1E($s0)
/* 0334 */ sw     $a3, 0x24($sp)
/* 0338 */ lw     $t1, 0x0($t0)
/* 033C */ lw     $a1, 0x28($sp)
/* 0340 */ addiu  $a2, $zero, 0x1
/* 0344 */ lw     $t9, 0x48($t1)  # gDLL_animseq[17]
/* 0348 */ jalr   $t9
/* 034C */ nop
/* 0350 */ lw     $gp, 0x18($sp)
/* 0354 */ lw     $a3, 0x24($sp)
.L358:
/* 0358 */ lbu    $t2, 0x0($a3)
/* 035C */ andi   $t3, $t2, 0xFFFD
/* 0360 */ b      .L3A4
/* 0364 */ sb     $t3, 0x0($a3)
/* 0368 */ lbu    $t4, 0x1D($s0)
.L36C:
/* 036C */ andi   $t5, $t4, 0x1
/* 0370 */ beql   $t5, $zero, .L3A8
/* 0374 */ lw     $ra, 0x1C($sp)
/* 0378 */ lw     $t9, GOT_bitTableGet($gp)
/* 037C */ lh     $a0, 0x18($s0)
/* 0380 */ sw     $a3, 0x24($sp)
/* 0384 */ jalr   $t9
/* 0388 */ nop
/* 038C */ lw     $gp, 0x18($sp)
/* 0390 */ bnez   $v0, .L3A4
/* 0394 */ lw     $a3, 0x24($sp)
/* 0398 */ lbu    $t6, 0x0($a3)
/* 039C */ andi   $t7, $t6, 0xFFFE
/* 03A0 */ sb     $t7, 0x0($a3)
.L3A4:
/* 03A4 */ lw     $ra, 0x1C($sp)
.L3A8:
/* 03A8 */ lw     $s0, 0x14($sp)
/* 03AC */ addiu  $sp, $sp, 0x28
/* 03B0 */ jr     $ra
/* 03B4 */ nop

# export 2
glabel KD_Sequences_update
/* 03B8 */ sw     $a0, 0x0($sp)
/* 03BC */ jr     $ra
/* 03C0 */ nop

# export 3
glabel KD_Sequences_print
/* 03C4 */ lui    $gp, 0x0
/* 03C8 */ ori    $gp, $gp, 0x0
/* 03CC */ nop
/* 03D0 */ addiu  $sp, $sp, -0x28
/* 03D4 */ sw     $ra, 0x24($sp)
/* 03D8 */ sw     $gp, 0x20($sp)
/* 03DC */ lb     $t6, 0x3F($sp)
/* 03E0 */ lw     $t7, 0x38($sp)
/* 03E4 */ lui    $at, 0x3F80
/* 03E8 */ beql   $t6, $zero, .L40C
/* 03EC */ lw     $ra, 0x24($sp)
/* 03F0 */ lw     $t9, GOT_objDrawModel($gp)
/* 03F4 */ mtc1   $at, $f18
/* 03F8 */ sw     $t7, 0x10($sp)
/* 03FC */ jalr   $t9
/* 0400 */ swc1   $f18, 0x14($sp)
/* 0404 */ lw     $gp, 0x20($sp)
/* 0408 */ lw     $ra, 0x24($sp)
.L40C:
/* 040C */ addiu  $sp, $sp, 0x28
/* 0410 */ jr     $ra
/* 0414 */ nop

# export 4
glabel KD_Sequences_free
/* 0418 */ lui    $gp, 0x0
/* 041C */ ori    $gp, $gp, 0x0
/* 0420 */ nop
/* 0424 */ addiu  $sp, $sp, -0x20
/* 0428 */ sw     $ra, 0x1C($sp)
/* 042C */ sw     $gp, 0x18($sp)
/* 0430 */ sw     $a1, 0x24($sp)
/* 0434 */ lw     $t9, GOT_objFreeObjectType($gp)
/* 0438 */ addiu  $a1, $zero, 0x11
/* 043C */ jalr   $t9
/* 0440 */ nop
/* 0444 */ lw     $gp, 0x18($sp)
/* 0448 */ lw     $ra, 0x1C($sp)
/* 044C */ addiu  $sp, $sp, 0x20
/* 0450 */ jr     $ra
/* 0454 */ nop

# export 5
glabel KD_Sequences_getModelFlags
/* 0458 */ sw     $a0, 0x0($sp)
/* 045C */ or     $v0, $zero, $zero
/* 0460 */ jr     $ra
/* 0464 */ nop

# export 6
glabel KD_Sequences_getStateSize
/* 0468 */ sw     $a0, 0x0($sp)
/* 046C */ sw     $a1, 0x4($sp)
/* 0470 */ addiu  $v0, $zero, 0x2
/* 0474 */ jr     $ra
/* 0478 */ nop

# event 1 sets its bit, event 2 warps to a map
glabel KD_Sequences_seqCallback
/* 047C */ lui    $gp, 0x0
/* 0480 */ ori    $gp, $gp, 0x0
/* 0484 */ nop
/* 0488 */ addiu  $sp, $sp, -0x38
/* 048C */ sw     $s0, 0x14($sp)
/* 0490 */ or     $s0, $a2, $zero
/* 0494 */ sw     $ra, 0x2C($sp)
/* 0498 */ sw     $gp, 0x28($sp)
/* 049C */ sw     $s4, 0x24($sp)
/* 04A0 */ sw     $s3, 0x20($sp)
/* 04A4 */ sw     $s2, 0x1C($sp)
/* 04A8 */ sw     $s1, 0x18($sp)
/* 04AC */ sw     $a1, 0x3C($sp)
/* 04B0 */ sw     $a3, 0x44($sp)
/* 04B4 */ lh     $t6, 0xB4($a0)
/* 04B8 */ addiu  $at, $zero, -0x1
/* 04BC */ bnel   $t6, $at, .L4D0
/* 04C0 */ lw     $t7, 0xB8($a0)
/* 04C4 */ b      .L59C
/* 04C8 */ or     $v0, $zero, $zero
/* 04CC */ lw     $t7, 0xB8($a0)
.L4D0:
/* 04D0 */ lw     $s2, 0x4C($a0)
/* 04D4 */ or     $s1, $s0, $zero
/* 04D8 */ sw     $t7, 0x30($sp)
/* 04DC */ lbu    $v1, 0x98($s0)
/* 04E0 */ sb     $zero, 0x62($s0)
/* 04E4 */ addiu  $s4, $zero, 0x2
/* 04E8 */ blez   $v1, .L588
/* 04EC */ addiu  $s3, $zero, 0x1
/* 04F0 */ lbu    $v0, 0x8E($s1)
.L4F4:
/* 04F4 */ beql   $v0, $s3, .L510
/* 04F8 */ lbu    $v0, 0x1D($s2)
/* 04FC */ beql   $v0, $s4, .L550
/* 0500 */ lbu    $v0, 0x24($s2)
/* 0504 */ b      .L578
/* 0508 */ addu   $v0, $v1, $s0
/* 050C */ lbu    $v0, 0x1D($s2)
.L510:
/* 0510 */ andi   $t8, $v0, 0x1
/* 0514 */ bnez   $t8, .L544
/* 0518 */ nop
/* 051C */ andi   $t9, $v0, 0x2
/* 0520 */ beqz   $t9, .L544
/* 0524 */ nop
/* 0528 */ lw     $t9, GOT_bitTableSet($gp)
/* 052C */ lh     $a0, 0x18($s2)
/* 0530 */ addiu  $a1, $zero, 0x1
/* 0534 */ jalr   $t9
/* 0538 */ nop
/* 053C */ lw     $gp, 0x28($sp)
/* 0540 */ lbu    $v1, 0x98($s0)
.L544:
/* 0544 */ b      .L578
/* 0548 */ addu   $v0, $v1, $s0
/* 054C */ lbu    $v0, 0x24($s2)
.L550:
/* 0550 */ beql   $v0, $zero, .L578
/* 0554 */ addu   $v0, $v1, $s0
/* 0558 */ lw     $t9, GOT_mapWarp($gp)
/* 055C */ or     $a0, $v0, $zero
/* 0560 */ or     $a1, $zero, $zero
/* 0564 */ jalr   $t9
/* 0568 */ nop
/* 056C */ lw     $gp, 0x28($sp)
/* 0570 */ lbu    $v1, 0x98($s0)
/* 0574 */ addu   $v0, $v1, $s0
.L578:
/* 0578 */ addiu  $s1, $s1, 0x1
/* 057C */ sltu   $at, $s1, $v0
/* 0580 */ bnel   $at, $zero, .L4F4
/* 0584 */ lbu    $v0, 0x8E($s1)
.L588:
/* 0588 */ lw     $t0, 0x30($sp)
/* 058C */ or     $v0, $zero, $zero
/* 0590 */ lbu    $t1, 0x0($t0)
/* 0594 */ ori    $t2, $t1, 0x4
/* 0598 */ sb     $t2, 0x0($t0)
.L59C:
/* 059C */ lw     $ra, 0x2C($sp)
/* 05A0 */ lw     $s0, 0x14($sp)
/* 05A4 */ lw     $s1, 0x18($sp)
/* 05A8 */ lw     $s2, 0x1C($sp)
/* 05AC */ lw     $s3, 0x20($sp)
/* 05B0 */ lw     $s4, 0x24($sp)
/* 05B4 */ jr     $ra
/* 05B8 */ addiu  $sp, $sp, 0x38
/* 05BC */ nop

dll_rodata
ro_0:
    .asciz "SEQOBJ.c: modelno out of range romdefno=%d\n"
    .balign 4
    .word 0x00000000
