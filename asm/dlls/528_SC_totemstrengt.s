# DLL 528 (id 0x813F): SC_totemstrengt (objects: SC_totemstrengt)
# text 0x1010, rodata 0x50, data 0x10, bss 0x10
.include "dll.inc"

dll_header 7, 1, 1
dll_ctor   SC_totemstrengt_ctor
dll_dtor   SC_totemstrengt_dtor
dll_export SC_totemstrengt_setup  # 0
dll_export SC_totemstrengt_control  # 1
dll_export SC_totemstrengt_update  # 2
dll_export SC_totemstrengt_print  # 3
dll_export SC_totemstrengt_free  # 4
dll_export SC_totemstrengt_getModelFlags  # 5
dll_export SC_totemstrengt_getStateSize  # 6
dll_header_end

dll_got
got_import bitTableSet, 0x10
got_import gDLL_gameplay, 0x14
got_import gDLL_animseq, 0x18
got_import gDLL_amsfx, 0x1C
got_import gDLL_camcontrol, 0x20
got_import objDrawModel, 0x24
got_import objGetPlayer, 0x28
got_import objGetList, 0x2C
got_import objSetAnim, 0x30
got_import D_8008C950, 0x34
got_import D_8008C958, 0x38
got_import joyGetReleasedAt, 0x3C
got_import objAdvanceAnim, 0x40
got_import mathRnd, 0x44
dll_gp_relocs
    .word SC_totemstrengt_setup
    .word SC_totemstrengt_control
    .word SC_totemstrengt_print
    .word SC_totemstrengt_free
    .word SC_totemstrengt_seqCallback
    .word SC_totemstrengt_setLevelState
dll_data_relocs
dll_got_end

dll_text

glabel SC_totemstrengt_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel SC_totemstrengt_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel SC_totemstrengt_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x20
/* 0028 */ sw     $a2, 0x28($sp)
/* 002C */ or     $a2, $a0, $zero
/* 0030 */ sw     $ra, 0x1C($sp)
/* 0034 */ sw     $gp, 0x18($sp)
/* 0038 */ sw     $a0, 0x20($sp)
/* 003C */ sw     $a1, 0x24($sp)
/* 0040 */ addiu  $v1, $zero, -0x2900
/* 0044 */ lw     $t6, GOT_text($gp)
/* 0048 */ lhu    $t7, 0xB0($a2)
/* 004C */ lw     $v0, 0xB8($a2)
/* 0050 */ addiu  $t6, $t6, %lo(SC_totemstrengt_seqCallback)
/* 0054 */ ori    $t8, $t7, 0x6000
/* 0058 */ sw     $t6, 0xBC($a2)
/* 005C */ sh     $t8, 0xB0($a2)
/* 0060 */ sh     $v1, 0x0($a2)
/* 0064 */ sw     $v1, 0xC($v0)
/* 0068 */ sh     $zero, 0x16($v0)
/* 006C */ sw     $zero, 0x0($v0)
/* 0070 */ lwc1   $f4, 0xC($a2)
/* 0074 */ addiu  $a0, $zero, 0x780
/* 0078 */ addiu  $a1, $zero, 0x1
/* 007C */ swc1   $f4, 0x24($v0)
/* 0080 */ lwc1   $f6, 0x10($a2)
/* 0084 */ swc1   $f6, 0x28($v0)
/* 0088 */ lwc1   $f8, 0x14($a2)
/* 008C */ swc1   $f8, 0x2C($v0)
/* 0090 */ lw     $t9, GOT_bitTableSet($gp)
/* 0094 */ jalr   $t9
/* 0098 */ nop
/* 009C */ lw     $gp, 0x18($sp)
/* 00A0 */ lw     $ra, 0x1C($sp)
/* 00A4 */ addiu  $sp, $sp, 0x20
/* 00A8 */ jr     $ra
/* 00AC */ nop

# export 1
glabel SC_totemstrengt_control
/* 00B0 */ lui    $gp, 0x0
/* 00B4 */ ori    $gp, $gp, 0x0
/* 00B8 */ nop
/* 00BC */ addiu  $sp, $sp, -0x38
/* 00C0 */ sw     $s1, 0x2C($sp)
/* 00C4 */ or     $s1, $a0, $zero
/* 00C8 */ sw     $ra, 0x34($sp)
/* 00CC */ sw     $gp, 0x30($sp)
/* 00D0 */ sw     $s0, 0x28($sp)
/* 00D4 */ lw     $t6, GOT_gDLL_gameplay($gp)
/* 00D8 */ lw     $s0, 0xB8($s1)
/* 00DC */ addiu  $a0, $zero, 0xE
/* 00E0 */ lw     $t6, 0x0($t6)
/* 00E4 */ lw     $t7, 0x0($t6)
/* 00E8 */ lw     $t9, 0x40($t7)  # gDLL_gameplay[15]
/* 00EC */ jalr   $t9
/* 00F0 */ nop
/* 00F4 */ addiu  $at, $zero, 0x6
/* 00F8 */ bne    $v0, $at, .L378
/* 00FC */ lw     $gp, 0x30($sp)
/* 0100 */ lbu    $v1, 0x20($s0)
/* 0104 */ andi   $t8, $v1, 0x4
/* 0108 */ beql   $t8, $zero, .L164
/* 010C */ andi   $t3, $v1, 0x2
/* 0110 */ lwc1   $f4, 0x24($s0)
/* 0114 */ andi   $t0, $v1, 0xFFFB
/* 0118 */ sb     $t0, 0x20($s0)
/* 011C */ swc1   $f4, 0xC($s1)
/* 0120 */ lwc1   $f6, 0x28($s0)
/* 0124 */ addiu  $t1, $zero, -0x2900
/* 0128 */ addiu  $a0, $zero, 0x780
/* 012C */ swc1   $f6, 0x10($s1)
/* 0130 */ lwc1   $f8, 0x2C($s0)
/* 0134 */ sh     $t1, 0x0($s1)
/* 0138 */ lh     $t2, 0x0($s1)
/* 013C */ swc1   $f8, 0x14($s1)
/* 0140 */ sw     $zero, 0x0($s0)
/* 0144 */ sw     $t2, 0xC($s0)
/* 0148 */ lw     $t9, GOT_bitTableSet($gp)
/* 014C */ addiu  $a1, $zero, 0x1
/* 0150 */ jalr   $t9
/* 0154 */ nop
/* 0158 */ lw     $gp, 0x30($sp)
/* 015C */ lbu    $v1, 0x20($s0)
/* 0160 */ andi   $t3, $v1, 0x2
.L164:
/* 0164 */ beql   $t3, $zero, .L37C
/* 0168 */ lw     $ra, 0x34($sp)
/* 016C */ lh     $v0, 0x16($s0)
/* 0170 */ addiu  $t4, $zero, -0x2900
/* 0174 */ addiu  $t6, $zero, 0x1
/* 0178 */ bnez   $v0, .L1B0
/* 017C */ addiu  $at, $zero, 0x1
/* 0180 */ sh     $t4, 0x0($s1)
/* 0184 */ lh     $t5, 0x0($s1)
/* 0188 */ lbu    $t7, 0x20($s0)
/* 018C */ mtc1   $zero, $f0
/* 0190 */ addiu  $at, $zero, -0x2
/* 0194 */ and    $t9, $t7, $at
/* 0198 */ sh     $t6, 0x16($s0)
/* 019C */ sb     $t9, 0x20($s0)
/* 01A0 */ sw     $t5, 0xC($s0)
/* 01A4 */ swc1   $f0, 0x4($s0)
/* 01A8 */ b      .L378
/* 01AC */ swc1   $f0, 0x8($s0)
.L1B0:
/* 01B0 */ bnel   $v0, $at, .L1EC
/* 01B4 */ addiu  $at, $zero, 0x2
/* 01B8 */ lw     $t8, GOT_gDLL_animseq($gp)
/* 01BC */ or     $a0, $zero, $zero
/* 01C0 */ or     $a1, $s1, $zero
/* 01C4 */ lw     $t8, 0x0($t8)
/* 01C8 */ addiu  $a2, $zero, -0x1
/* 01CC */ lw     $t0, 0x0($t8)
/* 01D0 */ lw     $t9, 0x48($t0)  # gDLL_animseq[17]
/* 01D4 */ jalr   $t9
/* 01D8 */ nop
/* 01DC */ lw     $gp, 0x30($sp)
/* 01E0 */ b      .L378
/* 01E4 */ sw     $v0, 0x10($s0)
/* 01E8 */ addiu  $at, $zero, 0x2
.L1EC:
/* 01EC */ bne    $v0, $at, .L2A0
/* 01F0 */ andi   $t1, $v1, 0xFFFC
/* 01F4 */ lw     $t3, GOT_gDLL_amsfx($gp)
/* 01F8 */ addiu  $t2, $zero, -0x46DC
/* 01FC */ sb     $t1, 0x20($s0)
/* 0200 */ sh     $zero, 0x16($s0)
/* 0204 */ sw     $t2, 0xC($s0)
/* 0208 */ lw     $t3, 0x0($t3)
/* 020C */ sw     $zero, 0x18($sp)
/* 0210 */ sw     $zero, 0x14($sp)
/* 0214 */ sw     $zero, 0x10($sp)
/* 0218 */ lw     $t4, 0x0($t3)
/* 021C */ or     $a0, $s1, $zero
/* 0220 */ addiu  $a1, $zero, 0x798
/* 0224 */ lw     $t9, 0xC($t4)  # gDLL_amsfx[2]
/* 0228 */ addiu  $a2, $zero, 0x7F
/* 022C */ or     $a3, $zero, $zero
/* 0230 */ jalr   $t9
/* 0234 */ nop
/* 0238 */ lw     $gp, 0x30($sp)
/* 023C */ lw     $a0, 0x10($s0)
/* 0240 */ lw     $a1, 0xC($s0)
/* 0244 */ lw     $t5, GOT_gDLL_animseq($gp)
/* 0248 */ lw     $t5, 0x0($t5)
/* 024C */ lw     $t6, 0x0($t5)
/* 0250 */ lw     $t9, 0x74($t6)  # gDLL_animseq[28]
/* 0254 */ jalr   $t9
/* 0258 */ nop
/* 025C */ lw     $gp, 0x30($sp)
/* 0260 */ addiu  $a0, $zero, 0x784
/* 0264 */ addiu  $a1, $zero, 0x1
/* 0268 */ lw     $t9, GOT_bitTableSet($gp)
/* 026C */ jalr   $t9
/* 0270 */ nop
/* 0274 */ lw     $gp, 0x30($sp)
/* 0278 */ lw     $a0, 0x18($s0)
/* 027C */ lw     $t7, GOT_gDLL_amsfx($gp)
/* 0280 */ lw     $t7, 0x0($t7)
/* 0284 */ lw     $t8, 0x0($t7)
/* 0288 */ lw     $t9, 0x1C($t8)  # gDLL_amsfx[6]
/* 028C */ jalr   $t9
/* 0290 */ nop
/* 0294 */ lw     $gp, 0x30($sp)
/* 0298 */ b      .L378
/* 029C */ sw     $zero, 0x18($s0)
.L2A0:
/* 02A0 */ addiu  $at, $zero, 0x3
/* 02A4 */ bne    $v0, $at, .L378
/* 02A8 */ andi   $t0, $v1, 0xFFFC
/* 02AC */ lw     $t2, GOT_gDLL_amsfx($gp)
/* 02B0 */ addiu  $t1, $zero, -0xB24
/* 02B4 */ sb     $t0, 0x20($s0)
/* 02B8 */ sh     $zero, 0x16($s0)
/* 02BC */ sw     $t1, 0xC($s0)
/* 02C0 */ lw     $t2, 0x0($t2)
/* 02C4 */ sw     $zero, 0x18($sp)
/* 02C8 */ sw     $zero, 0x14($sp)
/* 02CC */ sw     $zero, 0x10($sp)
/* 02D0 */ lw     $t3, 0x0($t2)
/* 02D4 */ or     $a0, $s1, $zero
/* 02D8 */ addiu  $a1, $zero, 0x912
/* 02DC */ lw     $t9, 0xC($t3)  # gDLL_amsfx[2]
/* 02E0 */ addiu  $a2, $zero, 0x7F
/* 02E4 */ or     $a3, $zero, $zero
/* 02E8 */ jalr   $t9
/* 02EC */ nop
/* 02F0 */ lw     $gp, 0x30($sp)
/* 02F4 */ addiu  $a0, $zero, 0x3
/* 02F8 */ or     $a1, $zero, $zero
/* 02FC */ lw     $t4, GOT_gDLL_camcontrol($gp)
/* 0300 */ lw     $t4, 0x0($t4)
/* 0304 */ lw     $t5, 0x0($t4)
/* 0308 */ lw     $t9, 0x24($t5)  # gDLL_camcontrol[8]
/* 030C */ jalr   $t9
/* 0310 */ nop
/* 0314 */ lw     $gp, 0x30($sp)
/* 0318 */ lw     $a0, 0x10($s0)
/* 031C */ lw     $a1, 0xC($s0)
/* 0320 */ lw     $t6, GOT_gDLL_animseq($gp)
/* 0324 */ lw     $t6, 0x0($t6)
/* 0328 */ lw     $t7, 0x0($t6)
/* 032C */ lw     $t9, 0x74($t7)  # gDLL_animseq[28]
/* 0330 */ jalr   $t9
/* 0334 */ nop
/* 0338 */ lw     $gp, 0x30($sp)
/* 033C */ addiu  $a0, $zero, 0x786
/* 0340 */ addiu  $a1, $zero, 0x1
/* 0344 */ lw     $t9, GOT_bitTableSet($gp)
/* 0348 */ jalr   $t9
/* 034C */ nop
/* 0350 */ lw     $gp, 0x30($sp)
/* 0354 */ lw     $a0, 0x18($s0)
/* 0358 */ lw     $t8, GOT_gDLL_amsfx($gp)
/* 035C */ lw     $t8, 0x0($t8)
/* 0360 */ lw     $t0, 0x0($t8)
/* 0364 */ lw     $t9, 0x1C($t0)  # gDLL_amsfx[6]
/* 0368 */ jalr   $t9
/* 036C */ nop
/* 0370 */ lw     $gp, 0x30($sp)
/* 0374 */ sw     $zero, 0x18($s0)
.L378:
/* 0378 */ lw     $ra, 0x34($sp)
.L37C:
/* 037C */ lw     $s0, 0x28($sp)
/* 0380 */ lw     $s1, 0x2C($sp)
/* 0384 */ jr     $ra
/* 0388 */ addiu  $sp, $sp, 0x38

# export 2
glabel SC_totemstrengt_update
/* 038C */ sw     $a0, 0x0($sp)
/* 0390 */ jr     $ra
/* 0394 */ nop

# export 3
glabel SC_totemstrengt_print
/* 0398 */ lui    $gp, 0x0
/* 039C */ ori    $gp, $gp, 0x0
/* 03A0 */ nop
/* 03A4 */ addiu  $sp, $sp, -0x28
/* 03A8 */ sw     $ra, 0x24($sp)
/* 03AC */ sw     $gp, 0x20($sp)
/* 03B0 */ lw     $t9, GOT_objDrawModel($gp)
/* 03B4 */ lw     $t6, 0x38($sp)
/* 03B8 */ lui    $at, 0x3F80
/* 03BC */ mtc1   $at, $f18
/* 03C0 */ sw     $t6, 0x10($sp)
/* 03C4 */ jalr   $t9
/* 03C8 */ swc1   $f18, 0x14($sp)
/* 03CC */ lw     $gp, 0x20($sp)
/* 03D0 */ lw     $ra, 0x24($sp)
/* 03D4 */ addiu  $sp, $sp, 0x28
/* 03D8 */ jr     $ra
/* 03DC */ nop

# export 4
glabel SC_totemstrengt_free
/* 03E0 */ lui    $gp, 0x0
/* 03E4 */ ori    $gp, $gp, 0x0
/* 03E8 */ nop
/* 03EC */ addiu  $sp, $sp, -0x28
/* 03F0 */ sw     $ra, 0x1C($sp)
/* 03F4 */ sw     $gp, 0x18($sp)
/* 03F8 */ sw     $a1, 0x2C($sp)
/* 03FC */ lw     $v0, 0xB8($a0)
/* 0400 */ lw     $a1, 0x18($v0)
/* 0404 */ beql   $a1, $zero, .L43C
/* 0408 */ lw     $ra, 0x1C($sp)
/* 040C */ lw     $t6, GOT_gDLL_amsfx($gp)
/* 0410 */ sw     $v0, 0x24($sp)
/* 0414 */ or     $a0, $a1, $zero
/* 0418 */ lw     $t6, 0x0($t6)
/* 041C */ lw     $t7, 0x0($t6)
/* 0420 */ lw     $t9, 0x1C($t7)  # gDLL_amsfx[6]
/* 0424 */ jalr   $t9
/* 0428 */ nop
/* 042C */ lw     $v0, 0x24($sp)
/* 0430 */ lw     $gp, 0x18($sp)
/* 0434 */ sw     $zero, 0x18($v0)
/* 0438 */ lw     $ra, 0x1C($sp)
.L43C:
/* 043C */ addiu  $sp, $sp, 0x28
/* 0440 */ jr     $ra
/* 0444 */ nop

# export 5
glabel SC_totemstrengt_getModelFlags
/* 0448 */ sw     $a0, 0x0($sp)
/* 044C */ or     $v0, $zero, $zero
/* 0450 */ jr     $ra
/* 0454 */ nop

# export 6
glabel SC_totemstrengt_getStateSize
/* 0458 */ sw     $a0, 0x0($sp)
/* 045C */ sw     $a1, 0x4($sp)
/* 0460 */ addiu  $v0, $zero, 0x38
/* 0464 */ jr     $ra
/* 0468 */ nop

# Pushing match with the muscle lightfoot: A button against its growing strength.
glabel SC_totemstrengt_seqCallback
/* 046C */ lui    $gp, 0x0
/* 0470 */ ori    $gp, $gp, 0x0
/* 0474 */ nop
/* 0478 */ addiu  $sp, $sp, -0x98
/* 047C */ sw     $s0, 0x44($sp)
/* 0480 */ or     $s0, $a2, $zero
/* 0484 */ sw     $ra, 0x5C($sp)
/* 0488 */ sw     $gp, 0x58($sp)
/* 048C */ sw     $s4, 0x54($sp)
/* 0490 */ sw     $s3, 0x50($sp)
/* 0494 */ sw     $s2, 0x4C($sp)
/* 0498 */ sw     $s1, 0x48($sp)
/* 049C */ sdc1   $f26, 0x38($sp)
/* 04A0 */ sdc1   $f24, 0x30($sp)
/* 04A4 */ sdc1   $f22, 0x28($sp)
/* 04A8 */ sdc1   $f20, 0x20($sp)
/* 04AC */ sw     $a0, 0x98($sp)
/* 04B0 */ sw     $a1, 0x9C($sp)
/* 04B4 */ sw     $a3, 0xA4($sp)
/* 04B8 */ lw     $t9, GOT_objGetPlayer($gp)
/* 04BC */ lw     $t6, 0x98($sp)
/* 04C0 */ jalr   $t9
/* 04C4 */ lw     $s1, 0xB8($t6)
/* 04C8 */ lbu    $t7, 0x20($s1)
/* 04CC */ lw     $gp, 0x58($sp)
/* 04D0 */ or     $s4, $v0, $zero
/* 04D4 */ ori    $t8, $t7, 0x4
/* 04D8 */ sb     $t8, 0x20($s1)
/* 04DC */ lw     $t9, GOT_bitTableSet($gp)
/* 04E0 */ addiu  $a0, $zero, 0x780
/* 04E4 */ or     $a1, $zero, $zero
/* 04E8 */ jalr   $t9
/* 04EC */ nop
/* 04F0 */ lbu    $v0, 0x98($s0)
/* 04F4 */ lw     $gp, 0x58($sp)
/* 04F8 */ or     $s3, $s0, $zero
/* 04FC */ blez   $v0, .L6FC
/* 0500 */ lui    $at, 0x3F80
/* 0504 */ mtc1   $at, $f26
/* 0508 */ mtc1   $zero, $f24
/* 050C */ addiu  $s2, $zero, 0x3FF
/* 0510 */ lbu    $t9, 0x8E($s3)
.L514:
/* 0514 */ addiu  $t0, $t9, -0x1
/* 0518 */ sltiu  $at, $t0, 0x5
/* 051C */ beql   $at, $zero, .L6EC
/* 0520 */ addu   $v1, $v0, $s0
/* 0524 */ lw     $at, GOT_ro($gp)
/* 0528 */ sll    $t0, $t0, 2
/* 052C */ addu   $at, $at, $t0
/* 0530 */ lw     $t0, %lo(jtbl_18)($at)
/* 0534 */ addu   $t0, $t0, $gp
/* 0538 */ jr     $t0
/* 053C */ nop
.L540:
/* 0540 */ lbu    $t1, 0x20($s1)
/* 0544 */ ori    $t2, $t1, 0x1
/* 0548 */ sb     $t2, 0x20($s1)
/* 054C */ lbu    $v0, 0x98($s0)
/* 0550 */ b      .L6EC
/* 0554 */ addu   $v1, $v0, $s0
.L558:
/* 0558 */ lbu    $t3, 0x20($s1)
/* 055C */ sh     $zero, 0x16($s1)
/* 0560 */ addiu  $a0, $sp, 0x84
/* 0564 */ ori    $t4, $t3, 0x2
/* 0568 */ sb     $t4, 0x20($s1)
/* 056C */ lw     $t9, GOT_objGetList($gp)
/* 0570 */ addiu  $a1, $sp, 0x80
/* 0574 */ jalr   $t9
/* 0578 */ nop
/* 057C */ lw     $t5, 0x84($sp)
/* 0580 */ lw     $t6, 0x80($sp)
/* 0584 */ lw     $gp, 0x58($sp)
/* 0588 */ or     $a0, $s4, $zero
/* 058C */ slt    $at, $t5, $t6
/* 0590 */ beqz   $at, .L5E4
/* 0594 */ nop
/* 0598 */ lw     $t7, 0x84($sp)
.L59C:
/* 059C */ sll    $t8, $t7, 2
/* 05A0 */ addu   $t9, $v0, $t8
/* 05A4 */ lw     $t0, 0x0($t9)
/* 05A8 */ sw     $t0, 0x0($s1)
/* 05AC */ lw     $t1, 0x84($sp)
/* 05B0 */ lw     $t5, 0x80($sp)
/* 05B4 */ addiu  $t2, $t1, 0x1
/* 05B8 */ sw     $t2, 0x84($sp)
/* 05BC */ lw     $t3, 0x0($s1)
/* 05C0 */ lh     $t4, 0x46($t3)
/* 05C4 */ bnel   $s2, $t4, .L5D4
/* 05C8 */ lw     $t6, 0x84($sp)
/* 05CC */ sw     $t5, 0x84($sp)
/* 05D0 */ lw     $t6, 0x84($sp)
.L5D4:
/* 05D4 */ lw     $t7, 0x80($sp)
/* 05D8 */ slt    $at, $t6, $t7
/* 05DC */ bnel   $at, $zero, .L59C
/* 05E0 */ lw     $t7, 0x84($sp)
.L5E4:
/* 05E4 */ lw     $t9, GOT_objSetAnim($gp)
/* 05E8 */ mfc1   $a2, $f24
/* 05EC */ addiu  $a1, $zero, 0x401
/* 05F0 */ jalr   $t9
/* 05F4 */ or     $a3, $zero, $zero
/* 05F8 */ lw     $gp, 0x58($sp)
/* 05FC */ mfc1   $a2, $f26
/* 0600 */ lw     $a0, 0x0($s1)
/* 0604 */ lw     $t9, GOT_objSetAnim($gp)
/* 0608 */ or     $a1, $zero, $zero
/* 060C */ or     $a3, $zero, $zero
/* 0610 */ jalr   $t9
/* 0614 */ nop
/* 0618 */ lw     $gp, 0x58($sp)
/* 061C */ addiu  $a0, $zero, 0x5A
/* 0620 */ addiu  $a1, $zero, 0x3
/* 0624 */ lw     $t8, GOT_gDLL_animseq($gp)
/* 0628 */ or     $a2, $zero, $zero
/* 062C */ or     $a3, $zero, $zero
/* 0630 */ lw     $t8, 0x0($t8)
/* 0634 */ lw     $t9, 0x0($t8)
/* 0638 */ lw     $t9, 0x50($t9)  # gDLL_animseq[19]
/* 063C */ jalr   $t9
/* 0640 */ nop
/* 0644 */ lbu    $v0, 0x98($s0)
/* 0648 */ lw     $gp, 0x58($sp)
/* 064C */ b      .L6EC
/* 0650 */ addu   $v1, $v0, $s0
.L654:
/* 0654 */ lw     $t9, GOT_text($gp)
/* 0658 */ lw     $a0, 0x98($sp)
/* 065C */ addiu  $a1, $zero, 0x3
/* 0660 */ addiu  $t9, $t9, %lo(SC_totemstrengt_setLevelState)
/* 0664 */ jalr   $t9
/* 0668 */ nop
/* 066C */ lbu    $v0, 0x98($s0)
/* 0670 */ lw     $gp, 0x58($sp)
/* 0674 */ b      .L6EC
/* 0678 */ addu   $v1, $v0, $s0
.L67C:
/* 067C */ lw     $t9, GOT_text($gp)
/* 0680 */ lw     $a0, 0x98($sp)
/* 0684 */ addiu  $a1, $zero, 0x4
/* 0688 */ addiu  $t9, $t9, %lo(SC_totemstrengt_setLevelState)
/* 068C */ jalr   $t9
/* 0690 */ nop
/* 0694 */ lbu    $v0, 0x98($s0)
/* 0698 */ lw     $gp, 0x58($sp)
/* 069C */ b      .L6EC
/* 06A0 */ addu   $v1, $v0, $s0
.L6A4:
/* 06A4 */ lw     $t0, 0x68($s4)
/* 06A8 */ or     $a0, $s4, $zero
/* 06AC */ addiu  $a1, $zero, 0x7F
/* 06B0 */ lw     $t1, 0x0($t0)
/* 06B4 */ lw     $t9, 0x5C($t1)
/* 06B8 */ jalr   $t9
/* 06BC */ nop
/* 06C0 */ lw     $t2, 0x68($s4)
/* 06C4 */ lw     $gp, 0x58($sp)
/* 06C8 */ or     $a0, $s4, $zero
/* 06CC */ lw     $t3, 0x0($t2)
/* 06D0 */ addiu  $a1, $zero, 0xFF
/* 06D4 */ lw     $t9, 0x34($t3)
/* 06D8 */ jalr   $t9
/* 06DC */ nop
/* 06E0 */ lw     $gp, 0x58($sp)
/* 06E4 */ lbu    $v0, 0x98($s0)
/* 06E8 */ addu   $v1, $v0, $s0
.L6EC:
/* 06EC */ addiu  $s3, $s3, 0x1
/* 06F0 */ sltu   $at, $s3, $v1
/* 06F4 */ bnel   $at, $zero, .L514
/* 06F8 */ lbu    $t9, 0x8E($s3)
.L6FC:
/* 06FC */ lbu    $t4, 0x20($s1)
/* 0700 */ lui    $at, 0x3F80
/* 0704 */ mtc1   $at, $f26
/* 0708 */ mtc1   $zero, $f24
/* 070C */ andi   $t5, $t4, 0x1
/* 0710 */ bnez   $t5, .L720
/* 0714 */ addiu  $s2, $zero, 0x3FF
/* 0718 */ b      .LF14
/* 071C */ or     $v0, $zero, $zero
.L720:
/* 0720 */ addiu  $t6, $zero, -0x1
/* 0724 */ sh     $t6, 0x7A($s0)
/* 0728 */ sb     $zero, 0x62($s0)
/* 072C */ lw     $t9, GOT_objGetList($gp)
/* 0730 */ addiu  $a0, $sp, 0x84
/* 0734 */ addiu  $a1, $sp, 0x80
/* 0738 */ jalr   $t9
/* 073C */ or     $s3, $zero, $zero
/* 0740 */ lw     $t7, 0x84($sp)
/* 0744 */ lw     $t8, 0x80($sp)
/* 0748 */ lw     $gp, 0x58($sp)
/* 074C */ slt    $at, $t7, $t8
/* 0750 */ beql   $at, $zero, .L7A8
/* 0754 */ lw     $t1, 0x18($s1)
/* 0758 */ lw     $t0, 0x84($sp)
.L75C:
/* 075C */ sll    $t1, $t0, 2
/* 0760 */ addu   $t2, $v0, $t1
/* 0764 */ lw     $t3, 0x0($t2)
/* 0768 */ sw     $t3, 0x0($s1)
/* 076C */ lw     $t9, 0x84($sp)
/* 0770 */ lw     $t7, 0x80($sp)
/* 0774 */ addiu  $t4, $t9, 0x1
/* 0778 */ sw     $t4, 0x84($sp)
/* 077C */ lw     $t5, 0x0($s1)
/* 0780 */ lh     $t6, 0x46($t5)
/* 0784 */ bnel   $s2, $t6, .L794
/* 0788 */ lw     $t8, 0x84($sp)
/* 078C */ sw     $t7, 0x84($sp)
/* 0790 */ lw     $t8, 0x84($sp)
.L794:
/* 0794 */ lw     $t0, 0x80($sp)
/* 0798 */ slt    $at, $t8, $t0
/* 079C */ bnel   $at, $zero, .L75C
/* 07A0 */ lw     $t0, 0x84($sp)
/* 07A4 */ lw     $t1, 0x18($s1)
.L7A8:
/* 07A8 */ bnez   $t1, .L814
/* 07AC */ nop
/* 07B0 */ lw     $t2, GOT_gDLL_amsfx($gp)
/* 07B4 */ sw     $zero, 0x10($sp)
/* 07B8 */ sw     $zero, 0x14($sp)
/* 07BC */ lw     $t2, 0x0($t2)
/* 07C0 */ sw     $zero, 0x18($sp)
/* 07C4 */ lw     $a0, 0x98($sp)
/* 07C8 */ lw     $t3, 0x0($t2)
/* 07CC */ addiu  $a1, $zero, 0x776
/* 07D0 */ addiu  $a2, $zero, 0x7F
/* 07D4 */ lw     $t9, 0xC($t3)  # gDLL_amsfx[2]
/* 07D8 */ or     $a3, $zero, $zero
/* 07DC */ jalr   $t9
/* 07E0 */ nop
/* 07E4 */ lw     $gp, 0x58($sp)
/* 07E8 */ sw     $v0, 0x18($s1)
/* 07EC */ lui    $a1, 0x3F4C
/* 07F0 */ lw     $t4, GOT_gDLL_amsfx($gp)
/* 07F4 */ ori    $a1, $a1, 0xCCCD
/* 07F8 */ or     $a0, $v0, $zero
/* 07FC */ lw     $t4, 0x0($t4)
/* 0800 */ lw     $t5, 0x0($t4)
/* 0804 */ lw     $t9, 0x18($t5)  # gDLL_amsfx[5]
/* 0808 */ jalr   $t9
/* 080C */ nop
/* 0810 */ lw     $gp, 0x58($sp)
.L814:
/* 0814 */ lw     $t6, GOT_D_8008C950($gp)
/* 0818 */ lbu    $t6, 0x0($t6)
/* 081C */ blez   $t6, .LC1C
/* 0820 */ nop
/* 0824 */ lw     $at, GOT_ro($gp)
/* 0828 */ lw     $s2, GOT_D_8008C958($gp)
/* 082C */ lwc1   $f22, %lo(ro_2C)($at)
/* 0830 */ lw     $t7, 0x0($s1)
.L834:
/* 0834 */ bnel   $t7, $zero, .L848
/* 0838 */ lw     $t8, 0xC($s1)
/* 083C */ b      .LF14
/* 0840 */ or     $v0, $zero, $zero
/* 0844 */ lw     $t8, 0xC($s1)
.L848:
/* 0848 */ lw     $at, GOT_ro($gp)
/* 084C */ mtc1   $zero, $f18
/* 0850 */ addiu  $t0, $t8, 0xB24
/* 0854 */ mtc1   $t0, $f4
/* 0858 */ lwc1   $f8, %lo(ro_30)($at)
/* 085C */ lui    $at, 0xBF80
/* 0860 */ cvt.s.w $f6, $f4
/* 0864 */ mtc1   $at, $f16
/* 0868 */ div.s  $f20, $f6, $f8
/* 086C */ add.s  $f10, $f20, $f20
/* 0870 */ add.s  $f0, $f10, $f16
/* 0874 */ c.lt.s $f0, $f18
/* 0878 */ nop
/* 087C */ bc1fl  .L890
/* 0880 */ mov.s  $f2, $f0
/* 0884 */ b      .L890
/* 0888 */ neg.s  $f2, $f0
/* 088C */ mov.s  $f2, $f0
.L890:
/* 0890 */ lw     $at, GOT_ro($gp)
/* 0894 */ lw     $t9, GOT_joyGetReleasedAt($gp)
/* 0898 */ or     $a0, $zero, $zero
/* 089C */ lwc1   $f4, %lo(ro_34)($at)
/* 08A0 */ lw     $at, GOT_ro($gp)
/* 08A4 */ or     $a1, $s3, $zero
/* 08A8 */ mul.s  $f6, $f20, $f4
/* 08AC */ lwc1   $f8, %lo(ro_38)($at)
/* 08B0 */ add.s  $f10, $f6, $f8
/* 08B4 */ mul.s  $f16, $f2, $f10
/* 08B8 */ jalr   $t9
/* 08BC */ add.s  $f20, $f16, $f26
/* 08C0 */ andi   $t1, $v0, 0x8000
/* 08C4 */ beqz   $t1, .L8E0
/* 08C8 */ lw     $gp, 0x58($sp)
/* 08CC */ lui    $at, 0x4020
/* 08D0 */ mtc1   $at, $f4
/* 08D4 */ lwc1   $f18, 0x8($s1)
/* 08D8 */ sub.s  $f6, $f18, $f4
/* 08DC */ swc1   $f6, 0x8($s1)
.L8E0:
/* 08E0 */ lui    $at, 0xC220
/* 08E4 */ mtc1   $at, $f0
/* 08E8 */ lwc1   $f8, 0x8($s1)
/* 08EC */ c.lt.s $f8, $f0
/* 08F0 */ nop
/* 08F4 */ bc1fl  .L904
/* 08F8 */ lw     $s0, 0xC($s1)
/* 08FC */ swc1   $f0, 0x8($s1)
/* 0900 */ lw     $s0, 0xC($s1)
.L904:
/* 0904 */ slti   $at, $s0, -0x46DC
/* 0908 */ bnez   $at, .L938
/* 090C */ slti   $at, $s0, -0xB23
/* 0910 */ beqz   $at, .L938
/* 0914 */ nop
/* 0918 */ mtc1   $s0, $f10
/* 091C */ lwc1   $f18, 0x8($s1)
/* 0920 */ cvt.s.w $f16, $f10
/* 0924 */ add.s  $f4, $f16, $f18
/* 0928 */ trunc.w.s $f6, $f4
/* 092C */ mfc1   $s0, $f6
/* 0930 */ nop
/* 0934 */ sw     $s0, 0xC($s1)
.L938:
/* 0938 */ lw     $t4, GOT_bss($gp)
/* 093C */ mtc1   $s0, $f16
/* 0940 */ lui    $at, 0x4220
/* 0944 */ lw     $t4, %lo(bss_0)($t4)
/* 0948 */ cvt.s.w $f18, $f16
/* 094C */ mtc1   $at, $f6
/* 0950 */ mtc1   $t4, $f8
/* 0954 */ slti   $at, $s0, -0x46DC
/* 0958 */ cvt.s.w $f10, $f8
/* 095C */ sub.s  $f4, $f10, $f18
/* 0960 */ div.s  $f8, $f4, $f6
/* 0964 */ beqz   $at, .L9C4
/* 0968 */ swc1   $f8, 0x78($sp)
/* 096C */ lw     $at, GOT_bss($gp)
/* 0970 */ addiu  $t5, $zero, -0x2900
/* 0974 */ addiu  $t9, $zero, 0x2
/* 0978 */ sw     $t5, %lo(bss_0)($at)
/* 097C */ sh     $t9, 0x16($s1)
/* 0980 */ lw     $t9, GOT_objSetAnim($gp)
/* 0984 */ mfc1   $a2, $f24
/* 0988 */ or     $a0, $s4, $zero
/* 098C */ or     $a1, $zero, $zero
/* 0990 */ jalr   $t9
/* 0994 */ or     $a3, $zero, $zero
/* 0998 */ lw     $gp, 0x58($sp)
/* 099C */ lw     $a0, 0x10($s1)
/* 09A0 */ lw     $t6, GOT_gDLL_animseq($gp)
/* 09A4 */ lw     $t6, 0x0($t6)
/* 09A8 */ lw     $t7, 0x0($t6)
/* 09AC */ lw     $t9, 0x4C($t7)  # gDLL_animseq[18]
/* 09B0 */ jalr   $t9
/* 09B4 */ nop
/* 09B8 */ lw     $gp, 0x58($sp)
/* 09BC */ b      .LF14
/* 09C0 */ addiu  $v0, $zero, 0x4
.L9C4:
/* 09C4 */ lw     $t8, GOT_gDLL_animseq($gp)
/* 09C8 */ lw     $a0, 0x10($s1)
/* 09CC */ or     $a1, $s0, $zero
/* 09D0 */ lw     $t8, 0x0($t8)
/* 09D4 */ lw     $t0, 0x0($t8)
/* 09D8 */ lw     $t9, 0x74($t0)  # gDLL_animseq[28]
/* 09DC */ jalr   $t9
/* 09E0 */ nop
/* 09E4 */ lw     $s0, 0xC($s1)
/* 09E8 */ lw     $gp, 0x58($sp)
/* 09EC */ slti   $at, $s0, -0xB23
/* 09F0 */ bnel   $at, $zero, .LA54
/* 09F4 */ lui    $at, 0x4220
/* 09F8 */ lw     $at, GOT_bss($gp)
/* 09FC */ addiu  $t1, $zero, -0x2900
/* 0A00 */ addiu  $t2, $zero, 0x3
/* 0A04 */ sw     $t1, %lo(bss_0)($at)
/* 0A08 */ sh     $t2, 0x16($s1)
/* 0A0C */ lw     $t9, GOT_objSetAnim($gp)
/* 0A10 */ mfc1   $a2, $f24
/* 0A14 */ or     $a0, $s4, $zero
/* 0A18 */ or     $a1, $zero, $zero
/* 0A1C */ jalr   $t9
/* 0A20 */ or     $a3, $zero, $zero
/* 0A24 */ lw     $gp, 0x58($sp)
/* 0A28 */ lw     $a0, 0x10($s1)
/* 0A2C */ lw     $t3, GOT_gDLL_animseq($gp)
/* 0A30 */ lw     $t3, 0x0($t3)
/* 0A34 */ lw     $t4, 0x0($t3)
/* 0A38 */ lw     $t9, 0x4C($t4)  # gDLL_animseq[18]
/* 0A3C */ jalr   $t9
/* 0A40 */ nop
/* 0A44 */ lw     $gp, 0x58($sp)
/* 0A48 */ b      .LF14
/* 0A4C */ addiu  $v0, $zero, 0x4
/* 0A50 */ lui    $at, 0x4220
.LA54:
/* 0A54 */ mtc1   $at, $f16
/* 0A58 */ lwc1   $f0, 0x8($s1)
/* 0A5C */ c.lt.s $f0, $f16
/* 0A60 */ nop
/* 0A64 */ bc1f   .LA84
/* 0A68 */ nop
/* 0A6C */ lw     $at, GOT_ro($gp)
/* 0A70 */ lw     $s0, 0xC($s1)
/* 0A74 */ lwc1   $f10, %lo(ro_3C)($at)
/* 0A78 */ mul.s  $f18, $f10, $f20
/* 0A7C */ add.s  $f4, $f0, $f18
/* 0A80 */ swc1   $f4, 0x8($s1)
.LA84:
/* 0A84 */ lw     $t5, GOT_bss($gp)
/* 0A88 */ mtc1   $s0, $f16
/* 0A8C */ lw     $t9, GOT_objAdvanceAnim($gp)
/* 0A90 */ lw     $t5, %lo(bss_0)($t5)
/* 0A94 */ cvt.s.w $f10, $f16
/* 0A98 */ or     $a0, $s4, $zero
/* 0A9C */ mtc1   $t5, $f6
/* 0AA0 */ lw     $a2, 0x0($s2)
/* 0AA4 */ or     $a3, $zero, $zero
/* 0AA8 */ cvt.s.w $f8, $f6
/* 0AAC */ sub.s  $f18, $f8, $f10
/* 0AB0 */ div.s  $f4, $f18, $f22
/* 0AB4 */ mfc1   $a1, $f4
/* 0AB8 */ jalr   $t9
/* 0ABC */ nop
/* 0AC0 */ beqz   $v0, .LB38
/* 0AC4 */ lw     $gp, 0x58($sp)
/* 0AC8 */ lw     $t6, GOT_bss($gp)
/* 0ACC */ lw     $t7, 0xC($s1)
/* 0AD0 */ addiu  $a1, $zero, 0x401
/* 0AD4 */ lw     $t6, %lo(bss_0)($t6)
/* 0AD8 */ mtc1   $t7, $f8
/* 0ADC */ or     $a0, $s4, $zero
/* 0AE0 */ mtc1   $t6, $f6
/* 0AE4 */ cvt.s.w $f10, $f8
/* 0AE8 */ cvt.s.w $f16, $f6
/* 0AEC */ sub.s  $f18, $f16, $f10
/* 0AF0 */ div.s  $f4, $f18, $f22
/* 0AF4 */ c.lt.s $f4, $f24
/* 0AF8 */ nop
/* 0AFC */ bc1f   .LB20
/* 0B00 */ nop
/* 0B04 */ lw     $t9, GOT_objSetAnim($gp)
/* 0B08 */ mfc1   $a2, $f26
/* 0B0C */ or     $a0, $s4, $zero
/* 0B10 */ jalr   $t9
/* 0B14 */ or     $a3, $zero, $zero
/* 0B18 */ b      .LB38
/* 0B1C */ lw     $gp, 0x58($sp)
.LB20:
/* 0B20 */ lw     $t9, GOT_objSetAnim($gp)
/* 0B24 */ mfc1   $a2, $f24
/* 0B28 */ addiu  $a1, $zero, 0x401
/* 0B2C */ jalr   $t9
/* 0B30 */ or     $a3, $zero, $zero
/* 0B34 */ lw     $gp, 0x58($sp)
.LB38:
/* 0B38 */ lw     $t8, GOT_bss($gp)
/* 0B3C */ lw     $t0, 0xC($s1)
/* 0B40 */ lw     $t9, GOT_objAdvanceAnim($gp)
/* 0B44 */ lw     $t8, %lo(bss_0)($t8)
/* 0B48 */ mtc1   $t0, $f16
/* 0B4C */ lw     $a0, 0x0($s1)
/* 0B50 */ mtc1   $t8, $f6
/* 0B54 */ cvt.s.w $f10, $f16
/* 0B58 */ lw     $a2, 0x0($s2)
/* 0B5C */ or     $a3, $zero, $zero
/* 0B60 */ cvt.s.w $f8, $f6
/* 0B64 */ sub.s  $f18, $f8, $f10
/* 0B68 */ div.s  $f4, $f18, $f22
/* 0B6C */ neg.s  $f6, $f4
/* 0B70 */ mfc1   $a1, $f6
/* 0B74 */ jalr   $t9
/* 0B78 */ nop
/* 0B7C */ beqz   $v0, .LBF8
/* 0B80 */ lw     $gp, 0x58($sp)
/* 0B84 */ lw     $t1, GOT_bss($gp)
/* 0B88 */ lw     $t2, 0xC($s1)
/* 0B8C */ or     $a3, $zero, $zero
/* 0B90 */ lw     $t1, %lo(bss_0)($t1)
/* 0B94 */ mtc1   $t2, $f10
/* 0B98 */ or     $a1, $zero, $zero
/* 0B9C */ mtc1   $t1, $f16
/* 0BA0 */ cvt.s.w $f18, $f10
/* 0BA4 */ cvt.s.w $f8, $f16
/* 0BA8 */ sub.s  $f4, $f8, $f18
/* 0BAC */ div.s  $f6, $f4, $f22
/* 0BB0 */ neg.s  $f16, $f6
/* 0BB4 */ c.lt.s $f16, $f24
/* 0BB8 */ nop
/* 0BBC */ bc1f   .LBE0
/* 0BC0 */ nop
/* 0BC4 */ lw     $t9, GOT_objSetAnim($gp)
/* 0BC8 */ mfc1   $a2, $f26
/* 0BCC */ lw     $a0, 0x0($s1)
/* 0BD0 */ jalr   $t9
/* 0BD4 */ or     $a1, $zero, $zero
/* 0BD8 */ b      .LBF8
/* 0BDC */ lw     $gp, 0x58($sp)
.LBE0:
/* 0BE0 */ lw     $t9, GOT_objSetAnim($gp)
/* 0BE4 */ mfc1   $a2, $f24
/* 0BE8 */ lw     $a0, 0x0($s1)
/* 0BEC */ jalr   $t9
/* 0BF0 */ or     $a3, $zero, $zero
/* 0BF4 */ lw     $gp, 0x58($sp)
.LBF8:
/* 0BF8 */ lw     $t4, GOT_D_8008C950($gp)
/* 0BFC */ lw     $t3, 0xC($s1)
/* 0C00 */ lw     $at, GOT_bss($gp)
/* 0C04 */ lbu    $t4, 0x0($t4)
/* 0C08 */ addiu  $s3, $s3, 0x1
/* 0C0C */ sw     $t3, %lo(bss_0)($at)
/* 0C10 */ slt    $at, $s3, $t4
/* 0C14 */ bnel   $at, $zero, .L834
/* 0C18 */ lw     $t7, 0x0($s1)
.LC1C:
/* 0C1C */ lw     $s2, GOT_D_8008C958($gp)
/* 0C20 */ lwc1   $f10, 0x30($s1)
/* 0C24 */ lwc1   $f8, 0x0($s2)
/* 0C28 */ sub.s  $f18, $f10, $f8
/* 0C2C */ swc1   $f18, 0x30($s1)
/* 0C30 */ lwc1   $f4, 0x30($s1)
/* 0C34 */ lwc1   $f6, 0x78($sp)
/* 0C38 */ c.lt.s $f4, $f24
/* 0C3C */ nop
/* 0C40 */ bc1fl  .LD08
/* 0C44 */ lwc1   $f4, 0x34($s1)
/* 0C48 */ c.lt.s $f6, $f24
/* 0C4C */ nop
/* 0C50 */ bc1f   .LC80
/* 0C54 */ nop
/* 0C58 */ lw     $t9, GOT_mathRnd($gp)
/* 0C5C */ addiu  $a0, $zero, 0x28
/* 0C60 */ addiu  $a1, $zero, 0x64
/* 0C64 */ jalr   $t9
/* 0C68 */ nop
/* 0C6C */ mtc1   $v0, $f16
/* 0C70 */ lw     $gp, 0x58($sp)
/* 0C74 */ cvt.s.w $f10, $f16
/* 0C78 */ b      .LCA4
/* 0C7C */ swc1   $f10, 0x30($s1)
.LC80:
/* 0C80 */ lw     $t9, GOT_mathRnd($gp)
/* 0C84 */ addiu  $a0, $zero, 0x78
/* 0C88 */ addiu  $a1, $zero, 0xF0
/* 0C8C */ jalr   $t9
/* 0C90 */ nop
/* 0C94 */ mtc1   $v0, $f8
/* 0C98 */ lw     $gp, 0x58($sp)
/* 0C9C */ cvt.s.w $f18, $f8
/* 0CA0 */ swc1   $f18, 0x30($s1)
.LCA4:
/* 0CA4 */ lw     $t9, GOT_mathRnd($gp)
/* 0CA8 */ or     $a0, $zero, $zero
/* 0CAC */ addiu  $a1, $zero, 0x2
/* 0CB0 */ jalr   $t9
/* 0CB4 */ nop
/* 0CB8 */ lw     $gp, 0x58($sp)
/* 0CBC */ sll    $t9, $v0, 1
/* 0CC0 */ lw     $a0, 0x98($sp)
/* 0CC4 */ lw     $t5, GOT_data($gp)
/* 0CC8 */ lw     $t7, GOT_gDLL_amsfx($gp)
/* 0CCC */ addiu  $a2, $zero, 0x7F
/* 0CD0 */ addiu  $t5, $t5, %lo(data_8)
/* 0CD4 */ addu   $t6, $t9, $t5
/* 0CD8 */ lhu    $a1, 0x0($t6)
/* 0CDC */ lw     $t7, 0x0($t7)
/* 0CE0 */ sw     $zero, 0x18($sp)
/* 0CE4 */ sw     $zero, 0x14($sp)
/* 0CE8 */ sw     $zero, 0x10($sp)
/* 0CEC */ lw     $t8, 0x0($t7)
/* 0CF0 */ or     $a3, $zero, $zero
/* 0CF4 */ lw     $t9, 0xC($t8)  # gDLL_amsfx[2]
/* 0CF8 */ jalr   $t9
/* 0CFC */ nop
/* 0D00 */ lw     $gp, 0x58($sp)
/* 0D04 */ lwc1   $f4, 0x34($s1)
.LD08:
/* 0D08 */ lwc1   $f6, 0x0($s2)
/* 0D0C */ sub.s  $f16, $f4, $f6
/* 0D10 */ swc1   $f16, 0x34($s1)
/* 0D14 */ lwc1   $f10, 0x34($s1)
/* 0D18 */ lwc1   $f8, 0x78($sp)
/* 0D1C */ c.lt.s $f10, $f24
/* 0D20 */ nop
/* 0D24 */ bc1fl  .LDEC
/* 0D28 */ lwc1   $f10, 0x78($sp)
/* 0D2C */ c.lt.s $f24, $f8
/* 0D30 */ nop
/* 0D34 */ bc1f   .LD64
/* 0D38 */ nop
/* 0D3C */ lw     $t9, GOT_mathRnd($gp)
/* 0D40 */ addiu  $a0, $zero, 0x28
/* 0D44 */ addiu  $a1, $zero, 0x64
/* 0D48 */ jalr   $t9
/* 0D4C */ nop
/* 0D50 */ mtc1   $v0, $f18
/* 0D54 */ lw     $gp, 0x58($sp)
/* 0D58 */ cvt.s.w $f4, $f18
/* 0D5C */ b      .LD88
/* 0D60 */ swc1   $f4, 0x34($s1)
.LD64:
/* 0D64 */ lw     $t9, GOT_mathRnd($gp)
/* 0D68 */ addiu  $a0, $zero, 0x78
/* 0D6C */ addiu  $a1, $zero, 0xF0
/* 0D70 */ jalr   $t9
/* 0D74 */ nop
/* 0D78 */ mtc1   $v0, $f6
/* 0D7C */ lw     $gp, 0x58($sp)
/* 0D80 */ cvt.s.w $f16, $f6
/* 0D84 */ swc1   $f16, 0x34($s1)
.LD88:
/* 0D88 */ lw     $t9, GOT_mathRnd($gp)
/* 0D8C */ or     $a0, $zero, $zero
/* 0D90 */ addiu  $a1, $zero, 0x2
/* 0D94 */ jalr   $t9
/* 0D98 */ nop
/* 0D9C */ lw     $gp, 0x58($sp)
/* 0DA0 */ sll    $t0, $v0, 1
/* 0DA4 */ lw     $a0, 0x98($sp)
/* 0DA8 */ lw     $t1, GOT_data($gp)
/* 0DAC */ lw     $t3, GOT_gDLL_amsfx($gp)
/* 0DB0 */ addiu  $a2, $zero, 0x7F
/* 0DB4 */ addiu  $t1, $t1, %lo(data_0)
/* 0DB8 */ addu   $t2, $t0, $t1
/* 0DBC */ lhu    $a1, 0x0($t2)
/* 0DC0 */ lw     $t3, 0x0($t3)
/* 0DC4 */ sw     $zero, 0x18($sp)
/* 0DC8 */ sw     $zero, 0x14($sp)
/* 0DCC */ sw     $zero, 0x10($sp)
/* 0DD0 */ lw     $t4, 0x0($t3)
/* 0DD4 */ addiu  $a3, $s1, 0x1C
/* 0DD8 */ lw     $t9, 0xC($t4)  # gDLL_amsfx[2]
/* 0DDC */ jalr   $t9
/* 0DE0 */ nop
/* 0DE4 */ lw     $gp, 0x58($sp)
/* 0DE8 */ lwc1   $f10, 0x78($sp)
.LDEC:
/* 0DEC */ mtc1   $zero, $f8
/* 0DF0 */ nop
/* 0DF4 */ c.lt.s $f10, $f8
/* 0DF8 */ nop
/* 0DFC */ bc1f   .LE0C
/* 0E00 */ nop
/* 0E04 */ neg.s  $f18, $f10
/* 0E08 */ swc1   $f18, 0x78($sp)
.LE0C:
/* 0E0C */ lw     $at, GOT_ro($gp)
/* 0E10 */ lwc1   $f4, 0x78($sp)
/* 0E14 */ lw     $t5, GOT_gDLL_amsfx($gp)
/* 0E18 */ lwc1   $f6, %lo(ro_40)($at)
/* 0E1C */ lw     $at, GOT_ro($gp)
/* 0E20 */ lw     $t5, 0x0($t5)
/* 0E24 */ mul.s  $f16, $f4, $f6
/* 0E28 */ lwc1   $f8, %lo(ro_44)($at)
/* 0E2C */ lw     $t6, 0x0($t5)
/* 0E30 */ lw     $a0, 0x18($s1)
/* 0E34 */ lw     $t9, 0x18($t6)  # gDLL_amsfx[5]
/* 0E38 */ add.s  $f10, $f16, $f8
/* 0E3C */ mfc1   $a1, $f10
/* 0E40 */ jalr   $t9
/* 0E44 */ nop
/* 0E48 */ lui    $at, 0x4280
/* 0E4C */ mtc1   $at, $f4
/* 0E50 */ lwc1   $f18, 0x78($sp)
/* 0E54 */ addiu  $a1, $zero, 0x1
/* 0E58 */ lw     $gp, 0x58($sp)
/* 0E5C */ mul.s  $f6, $f18, $f4
/* 0E60 */ lui    $at, 0x4F00
/* 0E64 */ lw     $a0, 0x18($s1)
/* 0E68 */ cfc1   $t7, $31
/* 0E6C */ ctc1   $a1, $31
/* 0E70 */ nop
/* 0E74 */ cvt.w.s $f16, $f6
/* 0E78 */ cfc1   $a1, $31
/* 0E7C */ nop
/* 0E80 */ andi   $a1, $a1, 0x78
/* 0E84 */ beql   $a1, $zero, .LED4
/* 0E88 */ mfc1   $a1, $f16
/* 0E8C */ mtc1   $at, $f16
/* 0E90 */ addiu  $a1, $zero, 0x1
/* 0E94 */ sub.s  $f16, $f6, $f16
/* 0E98 */ ctc1   $a1, $31
/* 0E9C */ nop
/* 0EA0 */ cvt.w.s $f16, $f16
/* 0EA4 */ cfc1   $a1, $31
/* 0EA8 */ nop
/* 0EAC */ andi   $a1, $a1, 0x78
/* 0EB0 */ bnez   $a1, .LEC8
/* 0EB4 */ nop
/* 0EB8 */ mfc1   $a1, $f16
/* 0EBC */ lui    $at, 0x8000
/* 0EC0 */ b      .LEE0
/* 0EC4 */ or     $a1, $a1, $at
.LEC8:
/* 0EC8 */ b      .LEE0
/* 0ECC */ addiu  $a1, $zero, -0x1
/* 0ED0 */ mfc1   $a1, $f16
.LED4:
/* 0ED4 */ nop
/* 0ED8 */ bltz   $a1, .LEC8
/* 0EDC */ nop
.LEE0:
/* 0EE0 */ lw     $t1, GOT_gDLL_amsfx($gp)
/* 0EE4 */ or     $t8, $a1, $zero
/* 0EE8 */ addiu  $a1, $t8, 0x20
/* 0EEC */ lw     $t1, 0x0($t1)
/* 0EF0 */ andi   $t0, $a1, 0xFF
/* 0EF4 */ ctc1   $t7, $31
/* 0EF8 */ lw     $t2, 0x0($t1)
/* 0EFC */ or     $a1, $t0, $zero
/* 0F00 */ lw     $t9, 0x14($t2)  # gDLL_amsfx[4]
/* 0F04 */ jalr   $t9
/* 0F08 */ nop
/* 0F0C */ lw     $gp, 0x58($sp)
/* 0F10 */ or     $v0, $zero, $zero
.LF14:
/* 0F14 */ lw     $ra, 0x5C($sp)
/* 0F18 */ ldc1   $f20, 0x20($sp)
/* 0F1C */ ldc1   $f22, 0x28($sp)
/* 0F20 */ ldc1   $f24, 0x30($sp)
/* 0F24 */ ldc1   $f26, 0x38($sp)
/* 0F28 */ lw     $s0, 0x44($sp)
/* 0F2C */ lw     $s1, 0x48($sp)
/* 0F30 */ lw     $s2, 0x4C($sp)
/* 0F34 */ lw     $s3, 0x50($sp)
/* 0F38 */ lw     $s4, 0x54($sp)
/* 0F3C */ jr     $ra
/* 0F40 */ addiu  $sp, $sp, 0x98

# Finds SC_levelcontrol and passes the state to its export 7.
glabel SC_totemstrengt_setLevelState
/* 0F44 */ lui    $gp, 0x0
/* 0F48 */ ori    $gp, $gp, 0x0
/* 0F4C */ nop
/* 0F50 */ addiu  $sp, $sp, -0x38
/* 0F54 */ sw     $ra, 0x1C($sp)
/* 0F58 */ sw     $gp, 0x18($sp)
/* 0F5C */ sw     $a1, 0x3C($sp)
/* 0F60 */ or     $a3, $a0, $zero
/* 0F64 */ lw     $t9, GOT_objGetList($gp)
/* 0F68 */ addiu  $a0, $sp, 0x30
/* 0F6C */ addiu  $a1, $sp, 0x2C
/* 0F70 */ jalr   $t9
/* 0F74 */ sw     $a3, 0x38($sp)
/* 0F78 */ lw     $a0, 0x30($sp)
/* 0F7C */ lw     $t6, 0x2C($sp)
/* 0F80 */ lw     $gp, 0x18($sp)
/* 0F84 */ lw     $a3, 0x38($sp)
/* 0F88 */ slt    $at, $a0, $t6
/* 0F8C */ beqz   $at, .LFFC
/* 0F90 */ or     $t0, $v0, $zero
/* 0F94 */ sll    $a2, $a0, 2
/* 0F98 */ addu   $v1, $v0, $a2
/* 0F9C */ addiu  $a1, $zero, 0x282
.LFA0:
/* 0FA0 */ lw     $a0, 0x0($v1)
/* 0FA4 */ addiu  $v1, $v1, 0x4
/* 0FA8 */ beql   $a3, $a0, .LFE4
/* 0FAC */ lw     $a0, 0x30($sp)
/* 0FB0 */ lh     $t7, 0x46($a0)
/* 0FB4 */ bne    $a1, $t7, .LFE0
/* 0FB8 */ addu   $t8, $t0, $a2
/* 0FBC */ lw     $a0, 0x0($t8)
/* 0FC0 */ lbu    $a1, 0x3F($sp)
/* 0FC4 */ lw     $t9, 0x68($a0)
/* 0FC8 */ lw     $t1, 0x0($t9)
/* 0FCC */ lw     $t9, 0x20($t1)
/* 0FD0 */ jalr   $t9
/* 0FD4 */ nop
/* 0FD8 */ b      .LFFC
/* 0FDC */ lw     $gp, 0x18($sp)
.LFE0:
/* 0FE0 */ lw     $a0, 0x30($sp)
.LFE4:
/* 0FE4 */ lw     $t2, 0x2C($sp)
/* 0FE8 */ addiu  $a2, $a2, 0x4
/* 0FEC */ addiu  $a0, $a0, 0x1
/* 0FF0 */ slt    $at, $a0, $t2
/* 0FF4 */ bnez   $at, .LFA0
/* 0FF8 */ sw     $a0, 0x30($sp)
.LFFC:
/* 0FFC */ lw     $ra, 0x1C($sp)
/* 1000 */ addiu  $sp, $sp, 0x38
/* 1004 */ jr     $ra
/* 1008 */ nop
/* 100C */ nop

dll_rodata
ro_0:
    .asciz "Enable music change\n"
    .balign 4
jtbl_18:
    .gpword .L540
    .gpword .L558
    .gpword .L654
    .gpword .L67C
    .gpword .L6A4
ro_2C:
    .word 0x46147000  # 9500f
ro_30:
    .word 0xC66EE000  # -15288f
ro_34:
    .word 0x3FD9999A  # 1.7f
ro_38:
    .word 0x3E4CCCCD  # 0.2f
ro_3C:
    .word 0x3E4CCCCD  # 0.2f
ro_40:
    .word 0x3E99999A  # 0.3f
ro_44:
    .word 0x3F59999A  # 0.85f
    .word 0x00000000
    .word 0x00000000

dll_data
data_0:
    .word 0x090F0910
    .word 0x09110000
data_8:
    .word 0x00D900E1
    .word 0x00E70000

dll_bss
bss_0: .space 0x10
