# DLL 376 (id 0x80A7): CFPrisonUncle (objects: CFPrisonUncle)
# text 0xA80, rodata 0x0, data 0x10, bss 0x0
.include "dll.inc"

dll_header 7, 1, 1
dll_ctor   CFPrisonUncle_ctor
dll_dtor   CFPrisonUncle_dtor
dll_export CFPrisonUncle_setup  # 0
dll_export CFPrisonUncle_control  # 1
dll_export CFPrisonUncle_update  # 2
dll_export CFPrisonUncle_print  # 3
dll_export CFPrisonUncle_free  # 4
dll_export CFPrisonUncle_getModelFlags  # 5
dll_export CFPrisonUncle_getStateSize  # 6
dll_header_end

dll_got
got_import objAllocMessages, 0x10
got_import bitTableGet, 0x14
got_import bitTableSet, 0x18
got_import objPopMessage, 0x1C
got_import objGetList, 0x20
got_import objGetPlayer, 0x24
got_import objSetAnim, 0x28
got_import objFindJoint, 0x2C
got_import mathRnd, 0x30
got_import gDLL_amsfx, 0x34
got_import objStartDefaultJawSound, 0x38
got_import gDLL_animseq, 0x3C
got_import objUpdateJawSound, 0x40
got_import vec3fDistance, 0x44
got_import D_8008C950, 0x48
got_import objAdvanceAnim, 0x4C
got_import objCalcOpacity, 0x50
got_import objDrawModel, 0x54
got_import D_80092A70, 0x58
got_import D_80092A74, 0x5C
got_import objNewPlacement, 0x60
got_import objSetupObject, 0x64
got_import objTurnHeadTo3d, 0x68
dll_gp_relocs
    .word CFPrisonUncle_setup
    .word CFPrisonUncle_control
    .word CFPrisonUncle_print
    .word CFPrisonUncle_seqCallback
    .word CFPrisonUncle_resetHead
    .word CFPrisonUncle_turnHead
dll_data_relocs
dll_got_end

dll_text

glabel CFPrisonUncle_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel CFPrisonUncle_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel CFPrisonUncle_setup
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
/* 0040 */ lw     $t9, GOT_objAllocMessages($gp)
/* 0044 */ or     $a0, $a2, $zero
/* 0048 */ addiu  $a1, $zero, 0x1
/* 004C */ jalr   $t9
/* 0050 */ sw     $a2, 0x20($sp)
/* 0054 */ lw     $gp, 0x18($sp)
/* 0058 */ lw     $a2, 0x20($sp)
/* 005C */ addiu  $t7, $zero, 0x1D0
/* 0060 */ lw     $t6, GOT_text($gp)
/* 0064 */ lw     $v0, 0xB8($a2)
/* 0068 */ addiu  $t8, $zero, 0x1D1
/* 006C */ addiu  $t6, $t6, %lo(CFPrisonUncle_seqCallback)
/* 0070 */ sw     $t6, 0xBC($a2)
/* 0074 */ sw     $t7, 0x4C($v0)
/* 0078 */ sw     $t8, 0x50($v0)
/* 007C */ sh     $zero, 0x5C($v0)
/* 0080 */ sb     $zero, 0x60($v0)
/* 0084 */ lw     $t9, GOT_bitTableGet($gp)
/* 0088 */ addiu  $a0, $zero, 0x4D
/* 008C */ jalr   $t9
/* 0090 */ nop
/* 0094 */ beqz   $v0, .LB4
/* 0098 */ lw     $gp, 0x18($sp)
/* 009C */ lw     $t9, GOT_bitTableSet($gp)
/* 00A0 */ addiu  $a0, $zero, 0x50
/* 00A4 */ addiu  $a1, $zero, 0x1
/* 00A8 */ jalr   $t9
/* 00AC */ nop
/* 00B0 */ lw     $gp, 0x18($sp)
.LB4:
/* 00B4 */ lw     $ra, 0x1C($sp)
/* 00B8 */ addiu  $sp, $sp, 0x20
/* 00BC */ jr     $ra
/* 00C0 */ nop

# export 1
glabel CFPrisonUncle_control
/* 00C4 */ lui    $gp, 0x0
/* 00C8 */ ori    $gp, $gp, 0x0
/* 00CC */ nop
/* 00D0 */ addiu  $sp, $sp, -0x68
/* 00D4 */ sw     $s1, 0x2C($sp)
/* 00D8 */ or     $s1, $a0, $zero
/* 00DC */ sw     $ra, 0x34($sp)
/* 00E0 */ sw     $gp, 0x30($sp)
/* 00E4 */ sw     $s0, 0x28($sp)
/* 00E8 */ lw     $s0, 0xB8($s1)
/* 00EC */ beql   $s0, $zero, .L580
/* 00F0 */ lw     $ra, 0x34($sp)
/* 00F4 */ lw     $t9, GOT_bitTableGet($gp)
/* 00F8 */ addiu  $a0, $zero, 0x50
/* 00FC */ jalr   $t9
/* 0100 */ nop
/* 0104 */ bnez   $v0, .L57C
/* 0108 */ lw     $gp, 0x30($sp)
/* 010C */ lw     $t9, GOT_objPopMessage($gp)
/* 0110 */ or     $a0, $s1, $zero
/* 0114 */ addiu  $a1, $sp, 0x48
/* 0118 */ addiu  $a2, $sp, 0x5C
/* 011C */ jalr   $t9
/* 0120 */ addiu  $a3, $sp, 0x44
/* 0124 */ beqz   $v0, .L130
/* 0128 */ lw     $gp, 0x30($sp)
/* 012C */ sw     $zero, 0x0($s0)
.L130:
/* 0130 */ lw     $t6, 0x0($s0)
/* 0134 */ bnez   $t6, .L19C
/* 0138 */ nop
/* 013C */ lw     $t9, GOT_objGetList($gp)
/* 0140 */ addiu  $a0, $sp, 0x54
/* 0144 */ addiu  $a1, $sp, 0x50
/* 0148 */ jalr   $t9
/* 014C */ nop
/* 0150 */ lw     $v1, 0x54($sp)
/* 0154 */ lw     $t7, 0x50($sp)
/* 0158 */ lw     $gp, 0x30($sp)
/* 015C */ addiu  $a1, $zero, 0x40
/* 0160 */ slt    $at, $v1, $t7
/* 0164 */ beqz   $at, .L19C
/* 0168 */ sll    $t8, $v1, 2
.L16C:
/* 016C */ addu   $t9, $v0, $t8
/* 0170 */ lw     $a0, 0x0($t9)
/* 0174 */ lh     $t0, 0x44($a0)
/* 0178 */ bnel   $a1, $t0, .L18C
/* 017C */ lw     $t1, 0x50($sp)
/* 0180 */ sw     $a0, 0x0($s0)
/* 0184 */ lw     $v1, 0x50($sp)
/* 0188 */ lw     $t1, 0x50($sp)
.L18C:
/* 018C */ addiu  $v1, $v1, 0x1
/* 0190 */ slt    $at, $v1, $t1
/* 0194 */ bnel   $at, $zero, .L16C
/* 0198 */ sll    $t8, $v1, 2
.L19C:
/* 019C */ lw     $t9, GOT_bitTableGet($gp)
/* 01A0 */ addiu  $a0, $zero, 0x4D
/* 01A4 */ jalr   $t9
/* 01A8 */ nop
/* 01AC */ lw     $gp, 0x30($sp)
/* 01B0 */ sb     $v0, 0x5F($s0)
/* 01B4 */ lb     $t2, 0x5F($s0)
/* 01B8 */ bnel   $t2, $zero, .L540
/* 01BC */ lbu    $t0, 0xAF($s1)
/* 01C0 */ lw     $t9, GOT_objGetPlayer($gp)
/* 01C4 */ jalr   $t9
/* 01C8 */ nop
/* 01CC */ sw     $v0, 0x58($sp)
/* 01D0 */ lw     $t3, 0x58($s0)
/* 01D4 */ lw     $gp, 0x30($sp)
/* 01D8 */ or     $a0, $s1, $zero
/* 01DC */ beqz   $t3, .L2BC
/* 01E0 */ or     $a1, $zero, $zero
/* 01E4 */ lw     $t9, GOT_objSetAnim($gp)
/* 01E8 */ lui    $a2, 0x3DD7
/* 01EC */ ori    $a2, $a2, 0xA3D
/* 01F0 */ jalr   $t9
/* 01F4 */ or     $a3, $zero, $zero
/* 01F8 */ lw     $gp, 0x30($sp)
/* 01FC */ or     $a0, $s1, $zero
/* 0200 */ lw     $a1, 0x58($sp)
/* 0204 */ lw     $t9, GOT_text($gp)
/* 0208 */ addiu  $t9, $t9, %lo(CFPrisonUncle_turnHead)
/* 020C */ jalr   $t9
/* 0210 */ nop
/* 0214 */ lw     $gp, 0x30($sp)
/* 0218 */ or     $a0, $s1, $zero
/* 021C */ addiu  $a1, $zero, 0x1
/* 0220 */ lw     $t9, GOT_objFindJoint($gp)
/* 0224 */ jalr   $t9
/* 0228 */ nop
/* 022C */ lw     $gp, 0x30($sp)
/* 0230 */ sw     $v0, 0x40($sp)
/* 0234 */ or     $a0, $zero, $zero
/* 0238 */ lw     $t9, GOT_mathRnd($gp)
/* 023C */ addiu  $a1, $zero, 0x8
/* 0240 */ jalr   $t9
/* 0244 */ nop
/* 0248 */ beqz   $v0, .L260
/* 024C */ lw     $gp, 0x30($sp)
/* 0250 */ lw     $t5, 0x40($sp)
/* 0254 */ addiu  $t4, $zero, -0xAAA
/* 0258 */ b      .L268
/* 025C */ sh     $t4, 0x0($t5)
.L260:
/* 0260 */ lw     $t6, 0x40($sp)
/* 0264 */ sh     $zero, 0x0($t6)
.L268:
/* 0268 */ lw     $t7, GOT_gDLL_amsfx($gp)
/* 026C */ lw     $a0, 0x58($s0)
/* 0270 */ lw     $t7, 0x0($t7)
/* 0274 */ lw     $t8, 0x0($t7)
/* 0278 */ lw     $t9, 0x24($t8)  # gDLL_amsfx[8]
/* 027C */ jalr   $t9
/* 0280 */ nop
/* 0284 */ bnez   $v0, .L330
/* 0288 */ lw     $gp, 0x30($sp)
/* 028C */ lw     $t0, GOT_gDLL_amsfx($gp)
/* 0290 */ lw     $a0, 0x58($s0)
/* 0294 */ lw     $t0, 0x0($t0)
/* 0298 */ lw     $t1, 0x0($t0)
/* 029C */ lw     $t9, 0x1C($t1)  # gDLL_amsfx[6]
/* 02A0 */ jalr   $t9
/* 02A4 */ nop
/* 02A8 */ lw     $gp, 0x30($sp)
/* 02AC */ sw     $zero, 0x58($s0)
/* 02B0 */ lw     $t2, 0x40($sp)
/* 02B4 */ b      .L330
/* 02B8 */ sh     $zero, 0x0($t2)
.L2BC:
/* 02BC */ lw     $t9, GOT_text($gp)
/* 02C0 */ or     $a0, $s1, $zero
/* 02C4 */ addiu  $t9, $t9, %lo(CFPrisonUncle_resetHead)
/* 02C8 */ jalr   $t9
/* 02CC */ nop
/* 02D0 */ lw     $gp, 0x30($sp)
/* 02D4 */ or     $a0, $zero, $zero
/* 02D8 */ addiu  $a1, $zero, 0x1E
/* 02DC */ lw     $t9, GOT_mathRnd($gp)
/* 02E0 */ jalr   $t9
/* 02E4 */ nop
/* 02E8 */ bnez   $v0, .L330
/* 02EC */ lw     $gp, 0x30($sp)
/* 02F0 */ lw     $t9, GOT_mathRnd($gp)
/* 02F4 */ or     $a0, $zero, $zero
/* 02F8 */ addiu  $a1, $zero, 0x3
/* 02FC */ jalr   $t9
/* 0300 */ nop
/* 0304 */ lw     $gp, 0x30($sp)
/* 0308 */ sll    $t3, $v0, 1
/* 030C */ or     $a0, $s1, $zero
/* 0310 */ lw     $t4, GOT_data($gp)
/* 0314 */ lw     $t9, GOT_objStartDefaultJawSound($gp)
/* 0318 */ addiu  $a1, $s0, 0x28
/* 031C */ addiu  $t4, $t4, %lo(data_0)
/* 0320 */ addu   $t5, $t3, $t4
/* 0324 */ jalr   $t9
/* 0328 */ lh     $a2, 0x0($t5)
/* 032C */ lw     $gp, 0x30($sp)
.L330:
/* 0330 */ lbu    $t6, 0xAF($s1)
/* 0334 */ andi   $t7, $t6, 0x1
/* 0338 */ beqz   $t7, .L3A8
/* 033C */ nop
/* 0340 */ lw     $t9, GOT_text($gp)
/* 0344 */ or     $a0, $s1, $zero
/* 0348 */ lw     $a1, 0x58($sp)
/* 034C */ addiu  $t9, $t9, %lo(CFPrisonUncle_turnHead)
/* 0350 */ jalr   $t9
/* 0354 */ nop
/* 0358 */ lw     $gp, 0x30($sp)
/* 035C */ or     $a0, $s1, $zero
/* 0360 */ addiu  $a1, $zero, 0x1
/* 0364 */ lw     $t9, GOT_objFindJoint($gp)
/* 0368 */ jalr   $t9
/* 036C */ nop
/* 0370 */ lw     $gp, 0x30($sp)
/* 0374 */ addiu  $t8, $zero, -0xAAA
/* 0378 */ sh     $t8, 0x0($v0)
/* 037C */ lw     $t0, GOT_gDLL_animseq($gp)
/* 0380 */ addiu  $a0, $zero, 0x1
/* 0384 */ or     $a1, $s1, $zero
/* 0388 */ lw     $t0, 0x0($t0)
/* 038C */ addiu  $a2, $zero, -0x1
/* 0390 */ lw     $t1, 0x0($t0)
/* 0394 */ lw     $t9, 0x48($t1)  # gDLL_animseq[17]
/* 0398 */ jalr   $t9
/* 039C */ nop
/* 03A0 */ b      .L57C
/* 03A4 */ lw     $gp, 0x30($sp)
.L3A8:
/* 03A8 */ lw     $t9, GOT_objUpdateJawSound($gp)
/* 03AC */ or     $a0, $s1, $zero
/* 03B0 */ addiu  $a1, $s0, 0x28
/* 03B4 */ jalr   $t9
/* 03B8 */ nop
/* 03BC */ lw     $t2, 0x58($s0)
/* 03C0 */ lw     $gp, 0x30($sp)
/* 03C4 */ bnel   $t2, $zero, .L4D8
/* 03C8 */ lh     $v0, 0x5C($s0)
/* 03CC */ lh     $t3, 0x5C($s0)
/* 03D0 */ lw     $t4, 0x58($sp)
/* 03D4 */ bgtzl  $t3, .L4D8
/* 03D8 */ lh     $v0, 0x5C($s0)
/* 03DC */ beql   $t4, $zero, .L4D8
/* 03E0 */ lh     $v0, 0x5C($s0)
/* 03E4 */ lw     $t9, GOT_vec3fDistance($gp)
/* 03E8 */ addiu  $a0, $s1, 0x18
/* 03EC */ addiu  $a1, $t4, 0x18
/* 03F0 */ jalr   $t9
/* 03F4 */ nop
/* 03F8 */ lui    $at, 0x4348
/* 03FC */ mtc1   $at, $f4
/* 0400 */ lw     $gp, 0x30($sp)
/* 0404 */ c.lt.s $f0, $f4
/* 0408 */ nop
/* 040C */ bc1fl  .L4D8
/* 0410 */ lh     $v0, 0x5C($s0)
/* 0414 */ lb     $t5, 0x5E($s0)
/* 0418 */ lw     $t8, GOT_gDLL_amsfx($gp)
/* 041C */ or     $a0, $s1, $zero
/* 0420 */ sll    $t6, $t5, 2
/* 0424 */ addu   $t7, $s0, $t6
/* 0428 */ lhu    $a1, 0x4E($t7)
/* 042C */ lw     $t8, 0x0($t8)
/* 0430 */ sw     $zero, 0x18($sp)
/* 0434 */ sw     $zero, 0x14($sp)
/* 0438 */ sw     $zero, 0x10($sp)
/* 043C */ lw     $t0, 0x0($t8)
/* 0440 */ addiu  $a2, $zero, 0x7F
/* 0444 */ addiu  $a3, $s0, 0x58
/* 0448 */ lw     $t9, 0xC($t0)  # gDLL_amsfx[2]
/* 044C */ jalr   $t9
/* 0450 */ nop
/* 0454 */ lw     $gp, 0x30($sp)
/* 0458 */ or     $a0, $zero, $zero
/* 045C */ addiu  $a1, $zero, 0x64
/* 0460 */ lw     $t9, GOT_mathRnd($gp)
/* 0464 */ jalr   $t9
/* 0468 */ nop
/* 046C */ slti   $at, $v0, 0x32
/* 0470 */ beqz   $at, .L488
/* 0474 */ lw     $gp, 0x30($sp)
/* 0478 */ lb     $t1, 0x5E($s0)
/* 047C */ addiu  $t2, $t1, 0x1
/* 0480 */ b      .L494
/* 0484 */ sb     $t2, 0x5E($s0)
.L488:
/* 0488 */ lb     $t3, 0x5E($s0)
/* 048C */ addiu  $t4, $t3, -0x1
/* 0490 */ sb     $t4, 0x5E($s0)
.L494:
/* 0494 */ lb     $v0, 0x5E($s0)
/* 0498 */ addiu  $t5, $zero, 0x1
/* 049C */ bgez   $v0, .L4AC
/* 04A0 */ slti   $at, $v0, 0x2
/* 04A4 */ b      .L4B8
/* 04A8 */ sb     $t5, 0x5E($s0)
.L4AC:
/* 04AC */ bnez   $at, .L4B8
/* 04B0 */ nop
/* 04B4 */ sb     $zero, 0x5E($s0)
.L4B8:
/* 04B8 */ lw     $t9, GOT_mathRnd($gp)
/* 04BC */ addiu  $a0, $zero, 0x3E8
/* 04C0 */ addiu  $a1, $zero, 0x1388
/* 04C4 */ jalr   $t9
/* 04C8 */ nop
/* 04CC */ lw     $gp, 0x30($sp)
/* 04D0 */ sh     $v0, 0x5C($s0)
/* 04D4 */ lh     $v0, 0x5C($s0)
.L4D8:
/* 04D8 */ lui    $at, 0x4F80
/* 04DC */ blez   $v0, .L4F4
/* 04E0 */ nop
/* 04E4 */ lw     $t6, GOT_D_8008C950($gp)
/* 04E8 */ lbu    $t6, 0x0($t6)
/* 04EC */ subu   $t7, $v0, $t6
/* 04F0 */ sh     $t7, 0x5C($s0)
.L4F4:
/* 04F4 */ lw     $t8, GOT_D_8008C950($gp)
/* 04F8 */ lui    $a1, 0x3BA3
/* 04FC */ ori    $a1, $a1, 0xD70A
/* 0500 */ lbu    $t8, 0x0($t8)
/* 0504 */ or     $a0, $s1, $zero
/* 0508 */ mtc1   $t8, $f6
/* 050C */ bgez   $t8, .L520
/* 0510 */ cvt.s.w $f6, $f6
/* 0514 */ mtc1   $at, $f8
/* 0518 */ nop
/* 051C */ add.s  $f6, $f6, $f8
.L520:
/* 0520 */ lw     $t9, GOT_objAdvanceAnim($gp)
/* 0524 */ mfc1   $a2, $f6
/* 0528 */ or     $a3, $zero, $zero
/* 052C */ jalr   $t9
/* 0530 */ nop
/* 0534 */ b      .L57C
/* 0538 */ lw     $gp, 0x30($sp)
/* 053C */ lbu    $t0, 0xAF($s1)
.L540:
/* 0540 */ lh     $t1, 0xB4($s1)
/* 0544 */ addiu  $at, $zero, -0x1
/* 0548 */ ori    $t9, $t0, 0x8
/* 054C */ bne    $t1, $at, .L57C
/* 0550 */ sb     $t9, 0xAF($s1)
/* 0554 */ lw     $t2, GOT_gDLL_animseq($gp)
/* 0558 */ or     $a0, $zero, $zero
/* 055C */ or     $a1, $s1, $zero
/* 0560 */ lw     $t2, 0x0($t2)
/* 0564 */ addiu  $a2, $zero, -0x1
/* 0568 */ lw     $t3, 0x0($t2)
/* 056C */ lw     $t9, 0x48($t3)  # gDLL_animseq[17]
/* 0570 */ jalr   $t9
/* 0574 */ nop
/* 0578 */ lw     $gp, 0x30($sp)
.L57C:
/* 057C */ lw     $ra, 0x34($sp)
.L580:
/* 0580 */ lw     $s0, 0x28($sp)
/* 0584 */ lw     $s1, 0x2C($sp)
/* 0588 */ jr     $ra
/* 058C */ addiu  $sp, $sp, 0x68

# export 2
glabel CFPrisonUncle_update
/* 0590 */ sw     $a0, 0x0($sp)
/* 0594 */ jr     $ra
/* 0598 */ nop

# export 3
glabel CFPrisonUncle_print
/* 059C */ lui    $gp, 0x0
/* 05A0 */ ori    $gp, $gp, 0x0
/* 05A4 */ nop
/* 05A8 */ addiu  $sp, $sp, -0x40
/* 05AC */ sw     $s0, 0x1C($sp)
/* 05B0 */ or     $s0, $a0, $zero
/* 05B4 */ sw     $ra, 0x24($sp)
/* 05B8 */ sw     $gp, 0x20($sp)
/* 05BC */ sw     $a1, 0x44($sp)
/* 05C0 */ sw     $a2, 0x48($sp)
/* 05C4 */ sw     $a3, 0x4C($sp)
/* 05C8 */ lw     $t9, GOT_bitTableGet($gp)
/* 05CC */ lw     $v1, 0xB8($s0)
/* 05D0 */ addiu  $a0, $zero, 0x50
/* 05D4 */ jalr   $t9
/* 05D8 */ sw     $v1, 0x2C($sp)
/* 05DC */ lw     $gp, 0x20($sp)
/* 05E0 */ beqz   $v0, .L644
/* 05E4 */ lw     $v1, 0x2C($sp)
/* 05E8 */ lw     $a0, 0x0($v1)
/* 05EC */ beql   $a0, $zero, .L8B0
/* 05F0 */ lw     $ra, 0x24($sp)
/* 05F4 */ lw     $t9, GOT_objCalcOpacity($gp)
/* 05F8 */ sw     $v1, 0x2C($sp)
/* 05FC */ jalr   $t9
/* 0600 */ nop
/* 0604 */ lw     $gp, 0x20($sp)
/* 0608 */ beqz   $v0, .L8AC
/* 060C */ lw     $v1, 0x2C($sp)
/* 0610 */ lw     $t9, GOT_objDrawModel($gp)
/* 0614 */ lui    $at, 0x3F80
/* 0618 */ mtc1   $at, $f4
/* 061C */ lw     $t6, 0x50($sp)
/* 0620 */ lw     $a0, 0x0($v1)
/* 0624 */ lw     $a1, 0x44($sp)
/* 0628 */ lw     $a2, 0x48($sp)
/* 062C */ lw     $a3, 0x4C($sp)
/* 0630 */ swc1   $f4, 0x14($sp)
/* 0634 */ jalr   $t9
/* 0638 */ sw     $t6, 0x10($sp)
/* 063C */ b      .L8AC
/* 0640 */ lw     $gp, 0x20($sp)
.L644:
/* 0644 */ lw     $t9, GOT_bitTableGet($gp)
/* 0648 */ addiu  $a0, $zero, 0x4D
/* 064C */ sw     $v1, 0x2C($sp)
/* 0650 */ jalr   $t9
/* 0654 */ nop
/* 0658 */ lw     $gp, 0x20($sp)
/* 065C */ beqz   $v0, .L700
/* 0660 */ lw     $v1, 0x2C($sp)
/* 0664 */ lb     $t7, 0x57($sp)
/* 0668 */ or     $a0, $s0, $zero
/* 066C */ lw     $a1, 0x44($sp)
/* 0670 */ beqz   $t7, .L700
/* 0674 */ lw     $a2, 0x48($sp)
/* 0678 */ lw     $t9, GOT_objDrawModel($gp)
/* 067C */ lui    $at, 0x3F80
/* 0680 */ mtc1   $at, $f6
/* 0684 */ lw     $t8, 0x50($sp)
/* 0688 */ lw     $a3, 0x4C($sp)
/* 068C */ sw     $v1, 0x2C($sp)
/* 0690 */ sw     $t8, 0x10($sp)
/* 0694 */ jalr   $t9
/* 0698 */ swc1   $f6, 0x14($sp)
/* 069C */ lw     $v1, 0x2C($sp)
/* 06A0 */ lw     $gp, 0x20($sp)
/* 06A4 */ lw     $a0, 0x0($v1)
/* 06A8 */ beql   $a0, $zero, .L8B0
/* 06AC */ lw     $ra, 0x24($sp)
/* 06B0 */ lw     $t9, GOT_objCalcOpacity($gp)
/* 06B4 */ sw     $v1, 0x2C($sp)
/* 06B8 */ jalr   $t9
/* 06BC */ nop
/* 06C0 */ lw     $gp, 0x20($sp)
/* 06C4 */ beqz   $v0, .L8AC
/* 06C8 */ lw     $v1, 0x2C($sp)
/* 06CC */ lw     $t9, 0x50($sp)
/* 06D0 */ lw     $a0, 0x0($v1)
/* 06D4 */ lui    $at, 0x3F80
/* 06D8 */ sw     $t9, 0x10($sp)
/* 06DC */ lw     $t9, GOT_objDrawModel($gp)
/* 06E0 */ mtc1   $at, $f8
/* 06E4 */ lw     $a1, 0x44($sp)
/* 06E8 */ lw     $a2, 0x48($sp)
/* 06EC */ lw     $a3, 0x4C($sp)
/* 06F0 */ jalr   $t9
/* 06F4 */ swc1   $f8, 0x14($sp)
/* 06F8 */ b      .L8AC
/* 06FC */ lw     $gp, 0x20($sp)
.L700:
/* 0700 */ beql   $v1, $zero, .L8B0
/* 0704 */ lw     $ra, 0x24($sp)
/* 0708 */ lw     $a0, 0x0($v1)
/* 070C */ beql   $a0, $zero, .L8B0
/* 0710 */ lw     $ra, 0x24($sp)
/* 0714 */ lb     $t0, 0x5F($v1)
/* 0718 */ lb     $t1, 0x57($sp)
/* 071C */ bnez   $t0, .L828
/* 0720 */ nop
/* 0724 */ beqz   $t1, .L8AC
/* 0728 */ lw     $a1, 0x44($sp)
/* 072C */ lw     $t9, GOT_objDrawModel($gp)
/* 0730 */ lui    $at, 0x3F80
/* 0734 */ mtc1   $at, $f10
/* 0738 */ lw     $t2, 0x50($sp)
/* 073C */ lw     $a2, 0x48($sp)
/* 0740 */ lw     $a3, 0x4C($sp)
/* 0744 */ sw     $v1, 0x2C($sp)
/* 0748 */ sw     $t2, 0x10($sp)
/* 074C */ jalr   $t9
/* 0750 */ swc1   $f10, 0x14($sp)
/* 0754 */ lw     $v1, 0x2C($sp)
/* 0758 */ lw     $gp, 0x20($sp)
/* 075C */ lw     $a0, 0x0($v1)
/* 0760 */ lw     $a1, 0x50($a0)
/* 0764 */ lb     $t4, 0xAD($a0)
/* 0768 */ lw     $t3, 0x7C($a0)
/* 076C */ lbu    $t7, 0x70($a1)
/* 0770 */ sll    $t5, $t4, 2
/* 0774 */ addu   $t6, $t3, $t5
/* 0778 */ beqz   $t7, .L7F4
/* 077C */ lw     $a2, 0x0($t6)
/* 0780 */ lhu    $t1, 0x34($a2)
/* 0784 */ lw     $t8, 0x2C($a1)
/* 0788 */ lb     $t9, 0xAD($s0)
/* 078C */ andi   $t2, $t1, 0x1
/* 0790 */ sll    $t4, $t2, 2
/* 0794 */ addu   $t0, $t8, $t9
/* 0798 */ lb     $t6, 0x12($t0)
/* 079C */ addu   $t3, $a2, $t4
/* 07A0 */ lw     $t5, 0xC($t3)
/* 07A4 */ lw     $at, GOT_D_80092A70($gp)
/* 07A8 */ sll    $t7, $t6, 6
/* 07AC */ addu   $v0, $t5, $t7
/* 07B0 */ lwc1   $f16, 0x30($v0)
/* 07B4 */ lwc1   $f18, 0x0($at)
/* 07B8 */ lw     $at, GOT_D_80092A74($gp)
/* 07BC */ add.s  $f0, $f16, $f18
/* 07C0 */ swc1   $f0, 0x18($s0)
/* 07C4 */ swc1   $f0, 0xC($s0)
/* 07C8 */ lwc1   $f0, 0x34($v0)
/* 07CC */ swc1   $f0, 0x1C($s0)
/* 07D0 */ swc1   $f0, 0x10($s0)
/* 07D4 */ lwc1   $f4, 0x38($v0)
/* 07D8 */ lwc1   $f6, 0x0($at)
/* 07DC */ sh     $zero, 0x0($s0)
/* 07E0 */ sh     $zero, 0x2($s0)
/* 07E4 */ add.s  $f0, $f4, $f6
/* 07E8 */ sh     $zero, 0x4($s0)
/* 07EC */ swc1   $f0, 0x20($s0)
/* 07F0 */ swc1   $f0, 0x14($s0)
.L7F4:
/* 07F4 */ lw     $t9, GOT_objDrawModel($gp)
/* 07F8 */ lui    $at, 0x3F80
/* 07FC */ mtc1   $at, $f8
/* 0800 */ lw     $t8, 0x50($sp)
/* 0804 */ or     $a0, $s0, $zero
/* 0808 */ lw     $a1, 0x44($sp)
/* 080C */ lw     $a2, 0x48($sp)
/* 0810 */ lw     $a3, 0x4C($sp)
/* 0814 */ sw     $t8, 0x10($sp)
/* 0818 */ jalr   $t9
/* 081C */ swc1   $f8, 0x14($sp)
/* 0820 */ b      .L8AC
/* 0824 */ lw     $gp, 0x20($sp)
.L828:
/* 0828 */ lw     $t9, GOT_objCalcOpacity($gp)
/* 082C */ sw     $v1, 0x2C($sp)
/* 0830 */ jalr   $t9
/* 0834 */ nop
/* 0838 */ lw     $gp, 0x20($sp)
/* 083C */ beqz   $v0, .L874
/* 0840 */ lw     $v1, 0x2C($sp)
/* 0844 */ lw     $t9, 0x50($sp)
/* 0848 */ lw     $a0, 0x0($v1)
/* 084C */ lui    $at, 0x3F80
/* 0850 */ sw     $t9, 0x10($sp)
/* 0854 */ lw     $t9, GOT_objDrawModel($gp)
/* 0858 */ mtc1   $at, $f10
/* 085C */ lw     $a1, 0x44($sp)
/* 0860 */ lw     $a2, 0x48($sp)
/* 0864 */ lw     $a3, 0x4C($sp)
/* 0868 */ jalr   $t9
/* 086C */ swc1   $f10, 0x14($sp)
/* 0870 */ lw     $gp, 0x20($sp)
.L874:
/* 0874 */ lb     $t0, 0x57($sp)
/* 0878 */ or     $a0, $s0, $zero
/* 087C */ lw     $a1, 0x44($sp)
/* 0880 */ beqz   $t0, .L8AC
/* 0884 */ lw     $a2, 0x48($sp)
/* 0888 */ lw     $t9, GOT_objDrawModel($gp)
/* 088C */ lui    $at, 0x3F80
/* 0890 */ mtc1   $at, $f16
/* 0894 */ lw     $t1, 0x50($sp)
/* 0898 */ lw     $a3, 0x4C($sp)
/* 089C */ swc1   $f16, 0x14($sp)
/* 08A0 */ jalr   $t9
/* 08A4 */ sw     $t1, 0x10($sp)
/* 08A8 */ lw     $gp, 0x20($sp)
.L8AC:
/* 08AC */ lw     $ra, 0x24($sp)
.L8B0:
/* 08B0 */ lw     $s0, 0x1C($sp)
/* 08B4 */ addiu  $sp, $sp, 0x40
/* 08B8 */ jr     $ra
/* 08BC */ nop

# export 4
glabel CFPrisonUncle_free
/* 08C0 */ sw     $a0, 0x0($sp)
/* 08C4 */ sw     $a1, 0x4($sp)
/* 08C8 */ jr     $ra
/* 08CC */ nop

# export 5
glabel CFPrisonUncle_getModelFlags
/* 08D0 */ sw     $a0, 0x0($sp)
/* 08D4 */ addiu  $v0, $zero, 0x9
/* 08D8 */ jr     $ra
/* 08DC */ nop

# export 6
glabel CFPrisonUncle_getStateSize
/* 08E0 */ sw     $a0, 0x0($sp)
/* 08E4 */ sw     $a1, 0x4($sp)
/* 08E8 */ addiu  $v0, $zero, 0x94
/* 08EC */ jr     $ra
/* 08F0 */ nop

# command 2 makes a BoneDust above it once
glabel CFPrisonUncle_seqCallback
/* 08F4 */ lui    $gp, 0x0
/* 08F8 */ ori    $gp, $gp, 0x0
/* 08FC */ nop
/* 0900 */ addiu  $sp, $sp, -0x28
/* 0904 */ sw     $s0, 0x1C($sp)
/* 0908 */ or     $s0, $a0, $zero
/* 090C */ sw     $ra, 0x24($sp)
/* 0910 */ sw     $gp, 0x20($sp)
/* 0914 */ sw     $a1, 0x2C($sp)
/* 0918 */ sw     $a3, 0x34($sp)
/* 091C */ lw     $v0, 0xB8($s0)
/* 0920 */ lb     $t6, 0x60($v0)
/* 0924 */ beql   $t6, $zero, .L938
/* 0928 */ lbu    $t7, 0x8D($a2)
/* 092C */ b      .L9E4
/* 0930 */ or     $v0, $zero, $zero
/* 0934 */ lbu    $t7, 0x8D($a2)
.L938:
/* 0938 */ addiu  $at, $zero, 0x2
/* 093C */ addiu  $t8, $zero, 0x1
/* 0940 */ bnel   $t7, $at, .L9E4
/* 0944 */ or     $v0, $zero, $zero
/* 0948 */ sb     $t8, 0x60($v0)
/* 094C */ lw     $t9, GOT_objNewPlacement($gp)
/* 0950 */ addiu  $a0, $zero, 0x30
/* 0954 */ addiu  $a1, $zero, 0x49
/* 0958 */ jalr   $t9
/* 095C */ nop
/* 0960 */ lw     $gp, 0x20($sp)
/* 0964 */ addiu  $a3, $zero, -0x1
/* 0968 */ addiu  $t9, $zero, 0x2
/* 096C */ sb     $t9, 0x1A($v0)
/* 0970 */ sh     $a3, 0x2C($v0)
/* 0974 */ sh     $a3, 0x1C($v0)
/* 0978 */ lwc1   $f4, 0xC($s0)
/* 097C */ lui    $at, 0x4170
/* 0980 */ mtc1   $at, $f8
/* 0984 */ swc1   $f4, 0x8($v0)
/* 0988 */ lwc1   $f6, 0x10($s0)
/* 098C */ addiu  $t0, $zero, 0x4
/* 0990 */ addiu  $t1, $zero, 0x28
/* 0994 */ add.s  $f10, $f6, $f8
/* 0998 */ addiu  $t2, $zero, 0xFF
/* 099C */ or     $a0, $v0, $zero
/* 09A0 */ addiu  $a1, $zero, 0x5
/* 09A4 */ swc1   $f10, 0xC($v0)
/* 09A8 */ lwc1   $f16, 0x14($s0)
/* 09AC */ sh     $a3, 0x24($v0)
/* 09B0 */ sb     $t0, 0x4($v0)
/* 09B4 */ sb     $t0, 0x5($v0)
/* 09B8 */ sb     $t1, 0x6($v0)
/* 09BC */ sb     $t2, 0x7($v0)
/* 09C0 */ sb     $zero, 0x27($v0)
/* 09C4 */ swc1   $f16, 0x10($v0)
/* 09C8 */ lw     $t9, GOT_objSetupObject($gp)
/* 09CC */ lb     $a2, 0xAC($s0)
/* 09D0 */ sw     $zero, 0x10($sp)
/* 09D4 */ jalr   $t9
/* 09D8 */ nop
/* 09DC */ lw     $gp, 0x20($sp)
/* 09E0 */ or     $v0, $zero, $zero
.L9E4:
/* 09E4 */ lw     $ra, 0x24($sp)
/* 09E8 */ lw     $s0, 0x1C($sp)
/* 09EC */ addiu  $sp, $sp, 0x28
/* 09F0 */ jr     $ra
/* 09F4 */ nop

# sets the turn of its first joint to 0
glabel CFPrisonUncle_resetHead
/* 09F8 */ lui    $gp, 0x0
/* 09FC */ ori    $gp, $gp, 0x0
/* 0A00 */ nop
/* 0A04 */ addiu  $sp, $sp, -0x20
/* 0A08 */ sw     $ra, 0x1C($sp)
/* 0A0C */ sw     $gp, 0x18($sp)
/* 0A10 */ lw     $t9, GOT_objFindJoint($gp)
/* 0A14 */ or     $a1, $zero, $zero
/* 0A18 */ jalr   $t9
/* 0A1C */ nop
/* 0A20 */ lw     $gp, 0x18($sp)
/* 0A24 */ sh     $zero, 0x0($v0)
/* 0A28 */ sh     $zero, 0x2($v0)
/* 0A2C */ lw     $ra, 0x1C($sp)
/* 0A30 */ addiu  $sp, $sp, 0x20
/* 0A34 */ jr     $ra
/* 0A38 */ nop

# turns the head to an object
glabel CFPrisonUncle_turnHead
/* 0A3C */ lui    $gp, 0x0
/* 0A40 */ ori    $gp, $gp, 0x0
/* 0A44 */ nop
/* 0A48 */ addiu  $sp, $sp, -0x20
/* 0A4C */ sw     $ra, 0x1C($sp)
/* 0A50 */ sw     $gp, 0x18($sp)
/* 0A54 */ lw     $t9, GOT_objTurnHeadTo3d($gp)
/* 0A58 */ lw     $v0, 0xB8($a0)
/* 0A5C */ addiu  $a3, $zero, 0x23
/* 0A60 */ jalr   $t9
/* 0A64 */ addiu  $a2, $v0, 0x4
/* 0A68 */ lw     $gp, 0x18($sp)
/* 0A6C */ lw     $ra, 0x1C($sp)
/* 0A70 */ addiu  $sp, $sp, 0x20
/* 0A74 */ jr     $ra
/* 0A78 */ nop
/* 0A7C */ nop

dll_data
data_0:
    .word 0x00C200C3
    .word 0x00C400C5
    .word 0x00000000
    .word 0x00000000
