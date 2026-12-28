# DLL 307 (id 0x8062): KT_RexDoorPlaye (objects: KT_RexDoorPlaye, KT_RexDoorTrex, CFPrisonDoor, CFWaterDoor, CF_MovDeckDoor, CFMainDoorA, WCSunTempleDoor, WCMoonTempleDoo ... (44))
# text 0x810, rodata 0x0, data 0x0, bss 0x0
.include "dll.inc"

dll_header 7, 1, 0
dll_ctor   KT_RexDoorPlaye_ctor
dll_dtor   KT_RexDoorPlaye_dtor
dll_export KT_RexDoorPlaye_setup  # 0
dll_export KT_RexDoorPlaye_control  # 1
dll_export KT_RexDoorPlaye_update  # 2
dll_export KT_RexDoorPlaye_print  # 3
dll_export KT_RexDoorPlaye_free  # 4
dll_export KT_RexDoorPlaye_getModelFlags  # 5
dll_export KT_RexDoorPlaye_getStateSize  # 6
dll_header_end

dll_got
got_import bitTableGet, 0x10
got_import sinCosF_A, 0x14
got_import sinCosF_B, 0x18
got_import gDLL_animseq, 0x1C
got_import objDrawModel, 0x20
got_import objFindTexture, 0x24
got_import gDLL_amsfx, 0x28
got_import bitTableSet, 0x2C
got_import camGetActive, 0x30
dll_gp_relocs
    .word KT_RexDoorPlaye_setup
    .word KT_RexDoorPlaye_control
    .word KT_RexDoorPlaye_print
    .word KT_RexDoorPlaye_seqCallback
    .word KT_RexDoorPlaye_toggleSideBit
dll_data_relocs
dll_got_end

dll_text

glabel KT_RexDoorPlaye_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel KT_RexDoorPlaye_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel KT_RexDoorPlaye_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x28
/* 0028 */ sw     $s2, 0x1C($sp)
/* 002C */ sw     $s0, 0x14($sp)
/* 0030 */ or     $s0, $a0, $zero
/* 0034 */ or     $s2, $a1, $zero
/* 0038 */ sw     $ra, 0x24($sp)
/* 003C */ sw     $gp, 0x20($sp)
/* 0040 */ sw     $s1, 0x18($sp)
/* 0044 */ sw     $a2, 0x30($sp)
/* 0048 */ lw     $s1, 0xB8($s0)
/* 004C */ addiu  $t6, $zero, 0x1
/* 0050 */ lw     $t9, GOT_text($gp)
/* 0054 */ sb     $t6, 0xD($s1)
/* 0058 */ lbu    $t7, 0x1F($s2)
/* 005C */ lhu    $t0, 0xB0($s0)
/* 0060 */ addiu  $t9, $t9, %lo(KT_RexDoorPlaye_seqCallback)
/* 0064 */ sll    $t8, $t7, 8
/* 0068 */ ori    $t1, $t0, 0x2000
/* 006C */ sh     $t8, 0x0($s0)
/* 0070 */ sw     $t9, 0xBC($s0)
/* 0074 */ sh     $t1, 0xB0($s0)
/* 0078 */ lbu    $t2, 0x21($s2)
/* 007C */ lui    $at, 0x4F80
/* 0080 */ mtc1   $t2, $f4
/* 0084 */ bgez   $t2, .L98
/* 0088 */ cvt.s.w $f6, $f4
/* 008C */ mtc1   $at, $f8
/* 0090 */ nop
/* 0094 */ add.s  $f6, $f6, $f8
.L98:
/* 0098 */ lui    $at, 0x3C80
/* 009C */ mtc1   $at, $f10
/* 00A0 */ mtc1   $zero, $f18
/* 00A4 */ lui    $at, 0x3F80
/* 00A8 */ mul.s  $f16, $f6, $f10
/* 00AC */ swc1   $f16, 0x8($s0)
/* 00B0 */ lwc1   $f0, 0x8($s0)
/* 00B4 */ c.eq.s $f18, $f0
/* 00B8 */ nop
/* 00BC */ bc1fl  .LD8
/* 00C0 */ lw     $t3, 0x50($s0)
/* 00C4 */ mtc1   $at, $f4
/* 00C8 */ nop
/* 00CC */ swc1   $f4, 0x8($s0)
/* 00D0 */ lwc1   $f0, 0x8($s0)
/* 00D4 */ lw     $t3, 0x50($s0)
.LD8:
/* 00D8 */ addiu  $at, $zero, -0x1
/* 00DC */ lwc1   $f8, 0x4($t3)
/* 00E0 */ mul.s  $f6, $f0, $f8
/* 00E4 */ swc1   $f6, 0x8($s0)
/* 00E8 */ lh     $a0, 0x1A($s2)
/* 00EC */ beql   $a0, $at, .L110
/* 00F0 */ sb     $zero, 0xC($s1)
/* 00F4 */ lw     $t9, GOT_bitTableGet($gp)
/* 00F8 */ jalr   $t9
/* 00FC */ nop
/* 0100 */ lw     $gp, 0x20($sp)
/* 0104 */ b      .L110
/* 0108 */ sb     $v0, 0xC($s1)
/* 010C */ sb     $zero, 0xC($s1)
.L110:
/* 0110 */ lw     $t9, GOT_sinCosF_A($gp)
/* 0114 */ lh     $a0, 0x0($s0)
/* 0118 */ jalr   $t9
/* 011C */ nop
/* 0120 */ lw     $gp, 0x20($sp)
/* 0124 */ swc1   $f0, 0x0($s1)
/* 0128 */ lh     $a0, 0x0($s0)
/* 012C */ lw     $t9, GOT_sinCosF_B($gp)
/* 0130 */ jalr   $t9
/* 0134 */ nop
/* 0138 */ lw     $gp, 0x20($sp)
/* 013C */ swc1   $f0, 0x4($s1)
/* 0140 */ lwc1   $f16, 0xC($s0)
/* 0144 */ lwc1   $f10, 0x0($s1)
/* 0148 */ lwc1   $f4, 0x14($s0)
/* 014C */ sb     $zero, 0xE($s1)
/* 0150 */ mul.s  $f18, $f10, $f16
/* 0154 */ nop
/* 0158 */ mul.s  $f8, $f0, $f4
/* 015C */ add.s  $f6, $f18, $f8
/* 0160 */ neg.s  $f10, $f6
/* 0164 */ swc1   $f10, 0x8($s1)
/* 0168 */ lw     $t9, GOT_bitTableGet($gp)
/* 016C */ lh     $a0, 0x18($s2)
/* 0170 */ jalr   $t9
/* 0174 */ nop
/* 0178 */ beqz   $v0, .L18C
/* 017C */ lw     $gp, 0x20($sp)
/* 0180 */ lbu    $t4, 0xE($s1)
/* 0184 */ ori    $t5, $t4, 0x1
/* 0188 */ sb     $t5, 0xE($s1)
.L18C:
/* 018C */ lw     $t9, GOT_bitTableGet($gp)
/* 0190 */ lh     $a0, 0x22($s2)
/* 0194 */ jalr   $t9
/* 0198 */ nop
/* 019C */ beqz   $v0, .L1B0
/* 01A0 */ lw     $gp, 0x20($sp)
/* 01A4 */ lbu    $t6, 0xE($s1)
/* 01A8 */ ori    $t7, $t6, 0x2
/* 01AC */ sb     $t7, 0xE($s1)
.L1B0:
/* 01B0 */ lw     $ra, 0x24($sp)
/* 01B4 */ lw     $s0, 0x14($sp)
/* 01B8 */ lw     $s1, 0x18($sp)
/* 01BC */ lw     $s2, 0x1C($sp)
/* 01C0 */ jr     $ra
/* 01C4 */ addiu  $sp, $sp, 0x28

# export 1
glabel KT_RexDoorPlaye_control
/* 01C8 */ lui    $gp, 0x0
/* 01CC */ ori    $gp, $gp, 0x0
/* 01D0 */ nop
/* 01D4 */ addiu  $sp, $sp, -0x30
/* 01D8 */ sw     $ra, 0x1C($sp)
/* 01DC */ sw     $gp, 0x18($sp)
/* 01E0 */ or     $a3, $a0, $zero
/* 01E4 */ lw     $v1, 0xB8($a3)
/* 01E8 */ lw     $v0, 0x4C($a3)
/* 01EC */ lbu    $t6, 0xD($v1)
/* 01F0 */ beql   $t6, $zero, .L29C
/* 01F4 */ lw     $ra, 0x1C($sp)
/* 01F8 */ lh     $a1, 0x1C($v0)
/* 01FC */ addiu  $a2, $zero, -0x1
/* 0200 */ beqz   $a1, .L25C
/* 0204 */ nop
/* 0208 */ lbu    $t7, 0xC($v1)
/* 020C */ beqz   $t7, .L25C
/* 0210 */ nop
/* 0214 */ lw     $t8, GOT_gDLL_animseq($gp)
/* 0218 */ lbu    $a2, 0x20($v0)
/* 021C */ sw     $a3, 0x30($sp)
/* 0220 */ lw     $t8, 0x0($t8)
/* 0224 */ sw     $v1, 0x2C($sp)
/* 0228 */ sw     $v0, 0x28($sp)
/* 022C */ sw     $a2, 0x24($sp)
/* 0230 */ lw     $t9, 0x0($t8)
/* 0234 */ or     $a0, $a3, $zero
/* 0238 */ lw     $t9, 0x54($t9)  # gDLL_animseq[20]
/* 023C */ jalr   $t9
/* 0240 */ nop
/* 0244 */ lw     $gp, 0x18($sp)
/* 0248 */ lw     $v0, 0x28($sp)
/* 024C */ lw     $v1, 0x2C($sp)
/* 0250 */ lw     $a2, 0x24($sp)
/* 0254 */ b      .L25C
/* 0258 */ lw     $a3, 0x30($sp)
.L25C:
/* 025C */ lb     $a0, 0x1E($v0)
/* 0260 */ addiu  $at, $zero, -0x1
/* 0264 */ beql   $a0, $at, .L298
/* 0268 */ sb     $zero, 0xD($v1)
/* 026C */ lw     $t0, GOT_gDLL_animseq($gp)
/* 0270 */ sw     $v1, 0x2C($sp)
/* 0274 */ or     $a1, $a3, $zero
/* 0278 */ lw     $t0, 0x0($t0)
/* 027C */ lw     $t1, 0x0($t0)
/* 0280 */ lw     $t9, 0x48($t1)  # gDLL_animseq[17]
/* 0284 */ jalr   $t9
/* 0288 */ nop
/* 028C */ lw     $gp, 0x18($sp)
/* 0290 */ lw     $v1, 0x2C($sp)
/* 0294 */ sb     $zero, 0xD($v1)
.L298:
/* 0298 */ lw     $ra, 0x1C($sp)
.L29C:
/* 029C */ addiu  $sp, $sp, 0x30
/* 02A0 */ jr     $ra
/* 02A4 */ nop

# export 2
glabel KT_RexDoorPlaye_update
/* 02A8 */ sw     $a0, 0x0($sp)
/* 02AC */ jr     $ra
/* 02B0 */ nop

# export 3
glabel KT_RexDoorPlaye_print
/* 02B4 */ lui    $gp, 0x0
/* 02B8 */ ori    $gp, $gp, 0x0
/* 02BC */ nop
/* 02C0 */ addiu  $sp, $sp, -0x28
/* 02C4 */ sw     $ra, 0x24($sp)
/* 02C8 */ sw     $gp, 0x20($sp)
/* 02CC */ lb     $t6, 0x3F($sp)
/* 02D0 */ lw     $t7, 0x38($sp)
/* 02D4 */ lui    $at, 0x3F80
/* 02D8 */ beql   $t6, $zero, .L2FC
/* 02DC */ lw     $ra, 0x24($sp)
/* 02E0 */ lw     $t9, GOT_objDrawModel($gp)
/* 02E4 */ mtc1   $at, $f18
/* 02E8 */ sw     $t7, 0x10($sp)
/* 02EC */ jalr   $t9
/* 02F0 */ swc1   $f18, 0x14($sp)
/* 02F4 */ lw     $gp, 0x20($sp)
/* 02F8 */ lw     $ra, 0x24($sp)
.L2FC:
/* 02FC */ addiu  $sp, $sp, 0x28
/* 0300 */ jr     $ra
/* 0304 */ nop

# export 4
glabel KT_RexDoorPlaye_free
/* 0308 */ sw     $a0, 0x0($sp)
/* 030C */ sw     $a1, 0x4($sp)
/* 0310 */ jr     $ra
/* 0314 */ nop

# export 5
glabel KT_RexDoorPlaye_getModelFlags
/* 0318 */ sw     $a0, 0x0($sp)
/* 031C */ or     $v0, $zero, $zero
/* 0320 */ jr     $ra
/* 0324 */ nop

# export 6
glabel KT_RexDoorPlaye_getStateSize
/* 0328 */ sw     $a0, 0x0($sp)
/* 032C */ sw     $a1, 0x4($sp)
/* 0330 */ addiu  $v0, $zero, 0x10
/* 0334 */ jr     $ra
/* 0338 */ nop

# door sequence: waits for one or two bits, opens, shuts when the bit is cleared
glabel KT_RexDoorPlaye_seqCallback
/* 033C */ lui    $gp, 0x0
/* 0340 */ ori    $gp, $gp, 0x0
/* 0344 */ nop
/* 0348 */ addiu  $sp, $sp, -0x58
/* 034C */ sw     $s5, 0x3C($sp)
/* 0350 */ sw     $s0, 0x28($sp)
/* 0354 */ or     $s0, $a0, $zero
/* 0358 */ or     $s5, $a2, $zero
/* 035C */ sw     $ra, 0x44($sp)
/* 0360 */ sw     $gp, 0x40($sp)
/* 0364 */ sw     $s4, 0x38($sp)
/* 0368 */ sw     $s3, 0x34($sp)
/* 036C */ sw     $s2, 0x30($sp)
/* 0370 */ sw     $s1, 0x2C($sp)
/* 0374 */ sw     $a1, 0x5C($sp)
/* 0378 */ sw     $a3, 0x64($sp)
/* 037C */ lw     $t6, 0x50($s0)
/* 0380 */ lw     $s2, 0xB8($s0)
/* 0384 */ lw     $s3, 0x4C($s0)
/* 0388 */ lbu    $t7, 0x71($t6)
/* 038C */ beql   $t7, $zero, .L400
/* 0390 */ lbu    $v1, 0xC($s2)
/* 0394 */ lbu    $t8, 0xE($s2)
/* 0398 */ andi   $t9, $t8, 0x1
/* 039C */ beql   $t9, $zero, .L3CC
/* 03A0 */ lbu    $t1, 0xE($s2)
/* 03A4 */ lw     $t9, GOT_objFindTexture($gp)
/* 03A8 */ or     $a0, $s0, $zero
/* 03AC */ or     $a1, $zero, $zero
/* 03B0 */ jalr   $t9
/* 03B4 */ or     $a2, $zero, $zero
/* 03B8 */ beqz   $v0, .L3C8
/* 03BC */ lw     $gp, 0x40($sp)
/* 03C0 */ addiu  $t0, $zero, 0x100
/* 03C4 */ sw     $t0, 0x0($v0)
.L3C8:
/* 03C8 */ lbu    $t1, 0xE($s2)
.L3CC:
/* 03CC */ andi   $t2, $t1, 0x2
/* 03D0 */ beql   $t2, $zero, .L400
/* 03D4 */ lbu    $v1, 0xC($s2)
/* 03D8 */ lw     $t9, GOT_objFindTexture($gp)
/* 03DC */ or     $a0, $s0, $zero
/* 03E0 */ addiu  $a1, $zero, 0x1
/* 03E4 */ jalr   $t9
/* 03E8 */ or     $a2, $zero, $zero
/* 03EC */ beqz   $v0, .L3FC
/* 03F0 */ lw     $gp, 0x40($sp)
/* 03F4 */ addiu  $t3, $zero, 0x100
/* 03F8 */ sw     $t3, 0x0($v0)
.L3FC:
/* 03FC */ lbu    $v1, 0xC($s2)
.L400:
/* 0400 */ addiu  $at, $zero, 0x1
/* 0404 */ bnez   $v1, .L560
/* 0408 */ nop
/* 040C */ lw     $t9, GOT_bitTableGet($gp)
/* 0410 */ lh     $a0, 0x18($s3)
/* 0414 */ jalr   $t9
/* 0418 */ nop
/* 041C */ lh     $a0, 0x22($s3)
/* 0420 */ addiu  $s4, $zero, -0x1
/* 0424 */ lw     $gp, 0x40($sp)
/* 0428 */ or     $v1, $v0, $zero
/* 042C */ beq    $s4, $a0, .L450
/* 0430 */ or     $s1, $zero, $zero
/* 0434 */ lw     $t9, GOT_bitTableGet($gp)
/* 0438 */ sw     $v0, 0x48($sp)
/* 043C */ jalr   $t9
/* 0440 */ nop
/* 0444 */ lw     $gp, 0x40($sp)
/* 0448 */ beqz   $v0, .L454
/* 044C */ lw     $v1, 0x48($sp)
.L450:
/* 0450 */ addiu  $s1, $zero, 0x1
.L454:
/* 0454 */ beqz   $v1, .L4C0
/* 0458 */ nop
/* 045C */ lbu    $v1, 0xE($s2)
/* 0460 */ andi   $t4, $v1, 0x1
/* 0464 */ bnez   $t4, .L4C0
/* 0468 */ nop
/* 046C */ lw     $t5, 0x50($s0)
/* 0470 */ lbu    $t6, 0x71($t5)
/* 0474 */ beql   $t6, $zero, .L4BC
/* 0478 */ ori    $t0, $v1, 0x1
/* 047C */ lw     $t7, GOT_gDLL_amsfx($gp)
/* 0480 */ sw     $zero, 0x10($sp)
/* 0484 */ sw     $zero, 0x14($sp)
/* 0488 */ lw     $t7, 0x0($t7)
/* 048C */ sw     $zero, 0x18($sp)
/* 0490 */ or     $a0, $s0, $zero
/* 0494 */ lw     $t8, 0x0($t7)
/* 0498 */ addiu  $a1, $zero, 0x9A3
/* 049C */ addiu  $a2, $zero, 0x7F
/* 04A0 */ lw     $t9, 0xC($t8)  # gDLL_amsfx[2]
/* 04A4 */ or     $a3, $zero, $zero
/* 04A8 */ jalr   $t9
/* 04AC */ nop
/* 04B0 */ lw     $gp, 0x40($sp)
/* 04B4 */ lbu    $v1, 0xE($s2)
/* 04B8 */ ori    $t0, $v1, 0x1
.L4BC:
/* 04BC */ sb     $t0, 0xE($s2)
.L4C0:
/* 04C0 */ beqz   $s1, .L52C
/* 04C4 */ lbu    $v1, 0xE($s2)
/* 04C8 */ andi   $t1, $v1, 0x2
/* 04CC */ bnel   $t1, $zero, .L530
/* 04D0 */ addiu  $at, $zero, 0x3
/* 04D4 */ lw     $t2, 0x50($s0)
/* 04D8 */ lbu    $t3, 0x71($t2)
/* 04DC */ beql   $t3, $zero, .L524
/* 04E0 */ ori    $t6, $v1, 0x2
/* 04E4 */ lw     $t4, GOT_gDLL_amsfx($gp)
/* 04E8 */ sw     $zero, 0x10($sp)
/* 04EC */ sw     $zero, 0x14($sp)
/* 04F0 */ lw     $t4, 0x0($t4)
/* 04F4 */ sw     $zero, 0x18($sp)
/* 04F8 */ or     $a0, $s0, $zero
/* 04FC */ lw     $t5, 0x0($t4)
/* 0500 */ addiu  $a1, $zero, 0x9A3
/* 0504 */ addiu  $a2, $zero, 0x7F
/* 0508 */ lw     $t9, 0xC($t5)  # gDLL_amsfx[2]
/* 050C */ or     $a3, $zero, $zero
/* 0510 */ jalr   $t9
/* 0514 */ nop
/* 0518 */ lw     $gp, 0x40($sp)
/* 051C */ lbu    $v1, 0xE($s2)
/* 0520 */ ori    $t6, $v1, 0x2
.L524:
/* 0524 */ sb     $t6, 0xE($s2)
/* 0528 */ andi   $v1, $t6, 0xFF
.L52C:
/* 052C */ addiu  $at, $zero, 0x3
.L530:
/* 0530 */ bnel   $v1, $at, .L58C
/* 0534 */ lbu    $v1, 0xC($s2)
/* 0538 */ lw     $t9, GOT_text($gp)
/* 053C */ or     $a0, $s2, $zero
/* 0540 */ or     $a1, $s3, $zero
/* 0544 */ addiu  $t9, $t9, %lo(KT_RexDoorPlaye_toggleSideBit)
/* 0548 */ jalr   $t9
/* 054C */ nop
/* 0550 */ lw     $gp, 0x40($sp)
/* 0554 */ addiu  $t7, $zero, 0x2
/* 0558 */ b      .L588
/* 055C */ sb     $t7, 0xC($s2)
.L560:
/* 0560 */ bnel   $v1, $at, .L58C
/* 0564 */ lbu    $v1, 0xC($s2)
/* 0568 */ lw     $t9, GOT_bitTableGet($gp)
/* 056C */ lh     $a0, 0x18($s3)
/* 0570 */ jalr   $t9
/* 0574 */ nop
/* 0578 */ bnez   $v0, .L588
/* 057C */ lw     $gp, 0x40($sp)
/* 0580 */ addiu  $t8, $zero, 0x3
/* 0584 */ sb     $t8, 0xC($s2)
.L588:
/* 0588 */ lbu    $v1, 0xC($s2)
.L58C:
/* 058C */ addiu  $s4, $zero, -0x1
/* 0590 */ addiu  $at, $zero, 0x3
/* 0594 */ xori   $a0, $v1, 0x2
/* 0598 */ sltiu  $a0, $a0, 0x1
/* 059C */ beqz   $a0, .L618
/* 05A0 */ nop
/* 05A4 */ lbu    $t0, 0x98($s5)
/* 05A8 */ or     $s1, $zero, $zero
/* 05AC */ or     $s0, $s5, $zero
/* 05B0 */ blezl  $t0, .L6B0
/* 05B4 */ sltiu  $v0, $a0, 0x1
/* 05B8 */ lbu    $t1, 0x8E($s0)
.L5BC:
/* 05BC */ addiu  $at, $zero, 0x2
/* 05C0 */ addiu  $t2, $zero, 0x1
/* 05C4 */ bnel   $t1, $at, .L5F4
/* 05C8 */ lbu    $t3, 0x98($s5)
/* 05CC */ sb     $t2, 0xC($s2)
/* 05D0 */ lh     $a0, 0x1A($s3)
/* 05D4 */ beql   $s4, $a0, .L5F4
/* 05D8 */ lbu    $t3, 0x98($s5)
/* 05DC */ lw     $t9, GOT_bitTableSet($gp)
/* 05E0 */ addiu  $a1, $zero, 0x1
/* 05E4 */ jalr   $t9
/* 05E8 */ nop
/* 05EC */ lw     $gp, 0x40($sp)
/* 05F0 */ lbu    $t3, 0x98($s5)
.L5F4:
/* 05F4 */ addiu  $s1, $s1, 0x1
/* 05F8 */ addiu  $s0, $s0, 0x1
/* 05FC */ slt    $at, $s1, $t3
/* 0600 */ bnel   $at, $zero, .L5BC
/* 0604 */ lbu    $t1, 0x8E($s0)
/* 0608 */ lbu    $v1, 0xC($s2)
/* 060C */ xori   $a0, $v1, 0x2
/* 0610 */ b      .L6AC
/* 0614 */ sltiu  $a0, $a0, 0x1
.L618:
/* 0618 */ bnel   $v1, $at, .L6B0
/* 061C */ sltiu  $v0, $a0, 0x1
/* 0620 */ lbu    $t4, 0x98($s5)
/* 0624 */ or     $s1, $zero, $zero
/* 0628 */ or     $s0, $s5, $zero
/* 062C */ blezl  $t4, .L6B0
/* 0630 */ sltiu  $v0, $a0, 0x1
/* 0634 */ lbu    $t5, 0x8E($s0)
.L638:
/* 0638 */ addiu  $at, $zero, 0x1
/* 063C */ bnel   $t5, $at, .L68C
/* 0640 */ lbu    $t9, 0x98($s5)
/* 0644 */ lw     $t9, GOT_text($gp)
/* 0648 */ or     $a0, $s2, $zero
/* 064C */ or     $a1, $s3, $zero
/* 0650 */ addiu  $t9, $t9, %lo(KT_RexDoorPlaye_toggleSideBit)
/* 0654 */ jalr   $t9
/* 0658 */ nop
/* 065C */ lw     $gp, 0x40($sp)
/* 0660 */ sb     $zero, 0xC($s2)
/* 0664 */ sb     $zero, 0xE($s2)
/* 0668 */ lh     $a0, 0x1A($s3)
/* 066C */ beql   $s4, $a0, .L68C
/* 0670 */ lbu    $t9, 0x98($s5)
/* 0674 */ lw     $t9, GOT_bitTableSet($gp)
/* 0678 */ or     $a1, $zero, $zero
/* 067C */ jalr   $t9
/* 0680 */ nop
/* 0684 */ lw     $gp, 0x40($sp)
/* 0688 */ lbu    $t9, 0x98($s5)
.L68C:
/* 068C */ addiu  $s1, $s1, 0x1
/* 0690 */ addiu  $s0, $s0, 0x1
/* 0694 */ slt    $at, $s1, $t9
/* 0698 */ bnel   $at, $zero, .L638
/* 069C */ lbu    $t5, 0x8E($s0)
/* 06A0 */ lbu    $v1, 0xC($s2)
/* 06A4 */ xori   $a0, $v1, 0x2
/* 06A8 */ sltiu  $a0, $a0, 0x1
.L6AC:
/* 06AC */ sltiu  $v0, $a0, 0x1
.L6B0:
/* 06B0 */ beqz   $v0, .L6C4
/* 06B4 */ lw     $s0, 0x28($sp)
/* 06B8 */ xori   $v0, $v1, 0x3
/* 06BC */ sltiu  $v0, $v0, 0x1
/* 06C0 */ sltiu  $v0, $v0, 0x1
.L6C4:
/* 06C4 */ lw     $ra, 0x44($sp)
/* 06C8 */ lw     $s1, 0x2C($sp)
/* 06CC */ lw     $s2, 0x30($sp)
/* 06D0 */ lw     $s3, 0x34($sp)
/* 06D4 */ lw     $s4, 0x38($sp)
/* 06D8 */ lw     $s5, 0x3C($sp)
/* 06DC */ jr     $ra
/* 06E0 */ addiu  $sp, $sp, 0x58

# flips a bit for the side of the door the camera is on
glabel KT_RexDoorPlaye_toggleSideBit
/* 06E4 */ lui    $gp, 0x0
/* 06E8 */ ori    $gp, $gp, 0x0
/* 06EC */ nop
/* 06F0 */ addiu  $sp, $sp, -0x20
/* 06F4 */ sw     $ra, 0x1C($sp)
/* 06F8 */ sw     $gp, 0x18($sp)
/* 06FC */ or     $a2, $a1, $zero
/* 0700 */ lw     $t9, GOT_camGetActive($gp)
/* 0704 */ sw     $a0, 0x20($sp)
/* 0708 */ sw     $a2, 0x24($sp)
/* 070C */ jalr   $t9
/* 0710 */ nop
/* 0714 */ lw     $a0, 0x20($sp)
/* 0718 */ lwc1   $f6, 0xC($v0)
/* 071C */ lwc1   $f16, 0x14($v0)
/* 0720 */ lwc1   $f4, 0x0($a0)
/* 0724 */ lwc1   $f10, 0x4($a0)
/* 0728 */ lw     $gp, 0x18($sp)
/* 072C */ mul.s  $f8, $f4, $f6
/* 0730 */ lwc1   $f6, 0x8($a0)
/* 0734 */ lw     $a2, 0x24($sp)
/* 0738 */ mul.s  $f18, $f10, $f16
/* 073C */ mtc1   $zero, $f10
/* 0740 */ add.s  $f4, $f8, $f18
/* 0744 */ add.s  $f0, $f4, $f6
/* 0748 */ c.lt.s $f0, $f10
/* 074C */ nop
/* 0750 */ bc1fl  .L7A8
/* 0754 */ lh     $a0, 0x26($a2)
/* 0758 */ lh     $a0, 0x24($a2)
/* 075C */ addiu  $at, $zero, -0x1
/* 0760 */ beql   $a0, $at, .L7F8
/* 0764 */ lw     $ra, 0x1C($sp)
/* 0768 */ lw     $t9, GOT_bitTableGet($gp)
/* 076C */ sw     $a2, 0x24($sp)
/* 0770 */ jalr   $t9
/* 0774 */ nop
/* 0778 */ lw     $a2, 0x24($sp)
/* 077C */ lw     $gp, 0x18($sp)
/* 0780 */ lbu    $t7, 0x28($a2)
/* 0784 */ lw     $t9, GOT_bitTableSet($gp)
/* 0788 */ lh     $a0, 0x24($a2)
/* 078C */ xor    $a1, $v0, $t7
/* 0790 */ andi   $t8, $a1, 0xFF
/* 0794 */ jalr   $t9
/* 0798 */ or     $a1, $t8, $zero
/* 079C */ b      .L7F4
/* 07A0 */ lw     $gp, 0x18($sp)
/* 07A4 */ lh     $a0, 0x26($a2)
.L7A8:
/* 07A8 */ addiu  $at, $zero, -0x1
/* 07AC */ beql   $a0, $at, .L7F8
/* 07B0 */ lw     $ra, 0x1C($sp)
/* 07B4 */ lw     $t9, GOT_bitTableGet($gp)
/* 07B8 */ sw     $a2, 0x24($sp)
/* 07BC */ jalr   $t9
/* 07C0 */ nop
/* 07C4 */ lw     $a2, 0x24($sp)
/* 07C8 */ lw     $gp, 0x18($sp)
/* 07CC */ or     $t9, $v0, $zero
/* 07D0 */ lbu    $t0, 0x29($a2)
/* 07D4 */ lh     $a0, 0x26($a2)
/* 07D8 */ xor    $a1, $t9, $t0
/* 07DC */ lw     $t9, GOT_bitTableSet($gp)
/* 07E0 */ andi   $t1, $a1, 0xFF
/* 07E4 */ or     $a1, $t1, $zero
/* 07E8 */ jalr   $t9
/* 07EC */ nop
/* 07F0 */ lw     $gp, 0x18($sp)
.L7F4:
/* 07F4 */ lw     $ra, 0x1C($sp)
.L7F8:
/* 07F8 */ addiu  $sp, $sp, 0x20
/* 07FC */ jr     $ra
/* 0800 */ nop
/* 0804 */ nop
/* 0808 */ nop
/* 080C */ nop
