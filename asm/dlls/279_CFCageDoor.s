# DLL 279 (id 0x8046): CFCageDoor (objects: CFCageDoor, CFPowerDoor1, CFTrPuzzleDoor, VFP_SmallRoundD, VFP_RoundDoor, VFP_Maindoor, VFP_Door2, DFP_SmallBrownD ... (25))
# text 0x1160, rodata 0x20, data 0x0, bss 0x0
.include "dll.inc"

dll_header 7, 1, 0
dll_ctor   CFCageDoor_ctor
dll_dtor   CFCageDoor_dtor
dll_export CFCageDoor_setup  # 0
dll_export CFCageDoor_control  # 1
dll_export CFCageDoor_update  # 2
dll_export CFCageDoor_print  # 3
dll_export CFCageDoor_free  # 4
dll_export CFCageDoor_getModelFlags  # 5
dll_export CFCageDoor_getStateSize  # 6
dll_header_end

dll_got
got_import objAllocMessages, 0x10
got_import objAddToGroup, 0x14
got_import sinCosF_A, 0x18
got_import sinCosF_B, 0x1C
got_import bitTableGet, 0x20
got_import gDLL_animseq, 0x24
got_import objDrawModel, 0x28
got_import objGetList, 0x2C
got_import objGetPlayer, 0x30
got_import sqrtf, 0x34
got_import objPeekMessage, 0x38
got_import bitTableSet, 0x3C
got_import objPopMessage, 0x40
got_import objSendMessage, 0x44
got_import objSendMessageInRange, 0x48
got_import camGetActive, 0x4C
dll_gp_relocs
    .word CFCageDoor_setup
    .word CFCageDoor_control
    .word CFCageDoor_print
    .word CFCageDoor_seqCallback
    .word CFCageDoor_toggleSideBit
dll_data_relocs
dll_got_end

dll_text

glabel CFCageDoor_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel CFCageDoor_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel CFCageDoor_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x28
/* 0028 */ sw     $s0, 0x18($sp)
/* 002C */ sw     $a2, 0x30($sp)
/* 0030 */ or     $a2, $a1, $zero
/* 0034 */ or     $s0, $a0, $zero
/* 0038 */ sw     $ra, 0x24($sp)
/* 003C */ sw     $gp, 0x20($sp)
/* 0040 */ sw     $s1, 0x1C($sp)
/* 0044 */ sw     $a1, 0x2C($sp)
/* 0048 */ lw     $t9, GOT_objAllocMessages($gp)
/* 004C */ lw     $s1, 0xB8($s0)
/* 0050 */ sw     $a2, 0x2C($sp)
/* 0054 */ or     $a0, $s0, $zero
/* 0058 */ jalr   $t9
/* 005C */ addiu  $a1, $zero, 0x4
/* 0060 */ lw     $a2, 0x2C($sp)
/* 0064 */ lw     $gp, 0x20($sp)
/* 0068 */ lbu    $t9, 0xAF($s0)
/* 006C */ lb     $t6, 0x18($a2)
/* 0070 */ lhu    $t1, 0xB0($s0)
/* 0074 */ lw     $t8, GOT_text($gp)
/* 0078 */ ori    $t0, $t9, 0x8
/* 007C */ sll    $t7, $t6, 8
/* 0080 */ ori    $t2, $t1, 0x6000
/* 0084 */ addiu  $t8, $t8, %lo(CFCageDoor_seqCallback)
/* 0088 */ sh     $t7, 0x0($s0)
/* 008C */ sw     $t8, 0xBC($s0)
/* 0090 */ sb     $t0, 0xAF($s0)
/* 0094 */ sh     $t2, 0xB0($s0)
/* 0098 */ lh     $t3, 0x1E($a2)
/* 009C */ addiu  $at, $zero, 0xC1
/* 00A0 */ addiu  $t6, $zero, 0x44
/* 00A4 */ sw     $t3, 0xC($s1)
/* 00A8 */ lh     $t4, 0x20($a2)
/* 00AC */ sw     $t4, 0x14($s1)
/* 00B0 */ lh     $v0, 0x46($s0)
/* 00B4 */ beq    $v0, $at, .LE0
/* 00B8 */ addiu  $at, $zero, 0xC4
/* 00BC */ beq    $v0, $at, .LE0
/* 00C0 */ addiu  $at, $zero, 0x11B
/* 00C4 */ beq    $v0, $at, .LE8
/* 00C8 */ addiu  $t7, $zero, 0x98
/* 00CC */ addiu  $at, $zero, 0x11C
/* 00D0 */ beq    $v0, $at, .LE8
/* 00D4 */ addiu  $t5, $zero, -0x1
/* 00D8 */ b      .LEC
/* 00DC */ sw     $t5, 0x10($s1)
.LE0:
/* 00E0 */ b      .LEC
/* 00E4 */ sw     $t6, 0x10($s1)
.LE8:
/* 00E8 */ sw     $t7, 0x10($s1)
.LEC:
/* 00EC */ lw     $t9, GOT_objAddToGroup($gp)
/* 00F0 */ or     $a0, $s0, $zero
/* 00F4 */ addiu  $a1, $zero, 0x10
/* 00F8 */ jalr   $t9
/* 00FC */ nop
/* 0100 */ lw     $gp, 0x20($sp)
/* 0104 */ lh     $a0, 0x0($s0)
/* 0108 */ lw     $t9, GOT_sinCosF_A($gp)
/* 010C */ jalr   $t9
/* 0110 */ nop
/* 0114 */ lw     $gp, 0x20($sp)
/* 0118 */ swc1   $f0, 0x0($s1)
/* 011C */ lh     $a0, 0x0($s0)
/* 0120 */ lw     $t9, GOT_sinCosF_B($gp)
/* 0124 */ jalr   $t9
/* 0128 */ nop
/* 012C */ lw     $gp, 0x20($sp)
/* 0130 */ swc1   $f0, 0x4($s1)
/* 0134 */ lwc1   $f6, 0xC($s0)
/* 0138 */ lwc1   $f4, 0x0($s1)
/* 013C */ lwc1   $f10, 0x14($s0)
/* 0140 */ mul.s  $f8, $f4, $f6
/* 0144 */ nop
/* 0148 */ mul.s  $f16, $f0, $f10
/* 014C */ add.s  $f18, $f8, $f16
/* 0150 */ neg.s  $f4, $f18
/* 0154 */ swc1   $f4, 0x8($s1)
/* 0158 */ lw     $ra, 0x24($sp)
/* 015C */ lw     $s0, 0x18($sp)
/* 0160 */ lw     $s1, 0x1C($sp)
/* 0164 */ jr     $ra
/* 0168 */ addiu  $sp, $sp, 0x28

# export 1
glabel CFCageDoor_control
/* 016C */ lui    $gp, 0x0
/* 0170 */ ori    $gp, $gp, 0x0
/* 0174 */ nop
/* 0178 */ addiu  $sp, $sp, -0x28
/* 017C */ sw     $s0, 0x18($sp)
/* 0180 */ or     $s0, $a0, $zero
/* 0184 */ sw     $ra, 0x24($sp)
/* 0188 */ sw     $gp, 0x20($sp)
/* 018C */ sw     $s1, 0x1C($sp)
/* 0190 */ lw     $s1, 0xB8($s0)
/* 0194 */ sb     $zero, 0x19($s1)
/* 0198 */ lw     $t6, 0xDC($s0)
/* 019C */ bnel   $t6, $zero, .L2F8
/* 01A0 */ lw     $ra, 0x24($sp)
/* 01A4 */ lw     $v0, 0x4C($s0)
/* 01A8 */ lh     $v1, 0x46($s0)
/* 01AC */ addiu  $at, $zero, 0x13E
/* 01B0 */ lwc1   $f4, 0x8($v0)
/* 01B4 */ swc1   $f4, 0xC($s0)
/* 01B8 */ lwc1   $f6, 0xC($v0)
/* 01BC */ swc1   $f6, 0x10($s0)
/* 01C0 */ lwc1   $f8, 0x10($v0)
/* 01C4 */ swc1   $f8, 0x14($s0)
/* 01C8 */ lb     $t7, 0x18($v0)
/* 01CC */ sll    $t8, $t7, 8
/* 01D0 */ bne    $v1, $at, .L248
/* 01D4 */ sh     $t8, 0x0($s0)
/* 01D8 */ lw     $t9, GOT_bitTableGet($gp)
/* 01DC */ lw     $a0, 0xC($s1)
/* 01E0 */ jalr   $t9
/* 01E4 */ nop
/* 01E8 */ beqz   $v0, .L21C
/* 01EC */ lw     $gp, 0x20($sp)
/* 01F0 */ lw     $t9, GOT_gDLL_animseq($gp)
/* 01F4 */ or     $a0, $s0, $zero
/* 01F8 */ addiu  $a1, $zero, 0x82
/* 01FC */ lw     $t9, 0x0($t9)
/* 0200 */ lw     $t0, 0x0($t9)
/* 0204 */ lw     $t9, 0x54($t0)  # gDLL_animseq[20]
/* 0208 */ jalr   $t9
/* 020C */ nop
/* 0210 */ lw     $gp, 0x20($sp)
/* 0214 */ addiu  $t1, $zero, 0x1
/* 0218 */ sb     $t1, 0x19($s1)
.L21C:
/* 021C */ lw     $t2, GOT_gDLL_animseq($gp)
/* 0220 */ or     $a0, $zero, $zero
/* 0224 */ or     $a1, $s0, $zero
/* 0228 */ lw     $t2, 0x0($t2)
/* 022C */ addiu  $a2, $zero, -0x1
/* 0230 */ lw     $t3, 0x0($t2)
/* 0234 */ lw     $t9, 0x48($t3)  # gDLL_animseq[17]
/* 0238 */ jalr   $t9
/* 023C */ nop
/* 0240 */ b      .L2EC
/* 0244 */ lw     $gp, 0x20($sp)
.L248:
/* 0248 */ addiu  $at, $zero, 0x151
/* 024C */ bne    $v1, $at, .L2C4
/* 0250 */ nop
/* 0254 */ lw     $t9, GOT_bitTableGet($gp)
/* 0258 */ lw     $a0, 0xC($s1)
/* 025C */ jalr   $t9
/* 0260 */ nop
/* 0264 */ beqz   $v0, .L298
/* 0268 */ lw     $gp, 0x20($sp)
/* 026C */ lw     $t4, GOT_gDLL_animseq($gp)
/* 0270 */ or     $a0, $s0, $zero
/* 0274 */ addiu  $a1, $zero, 0x75
/* 0278 */ lw     $t4, 0x0($t4)
/* 027C */ lw     $t5, 0x0($t4)
/* 0280 */ lw     $t9, 0x54($t5)  # gDLL_animseq[20]
/* 0284 */ jalr   $t9
/* 0288 */ nop
/* 028C */ lw     $gp, 0x20($sp)
/* 0290 */ addiu  $t6, $zero, 0x1
/* 0294 */ sb     $t6, 0x19($s1)
.L298:
/* 0298 */ lw     $t7, GOT_gDLL_animseq($gp)
/* 029C */ or     $a0, $zero, $zero
/* 02A0 */ or     $a1, $s0, $zero
/* 02A4 */ lw     $t7, 0x0($t7)
/* 02A8 */ addiu  $a2, $zero, -0x1
/* 02AC */ lw     $t8, 0x0($t7)
/* 02B0 */ lw     $t9, 0x48($t8)  # gDLL_animseq[17]
/* 02B4 */ jalr   $t9
/* 02B8 */ nop
/* 02BC */ b      .L2EC
/* 02C0 */ lw     $gp, 0x20($sp)
.L2C4:
/* 02C4 */ lw     $t0, GOT_gDLL_animseq($gp)
/* 02C8 */ or     $a0, $zero, $zero
/* 02CC */ or     $a1, $s0, $zero
/* 02D0 */ lw     $t0, 0x0($t0)
/* 02D4 */ addiu  $a2, $zero, -0x1
/* 02D8 */ lw     $t1, 0x0($t0)
/* 02DC */ lw     $t9, 0x48($t1)  # gDLL_animseq[17]
/* 02E0 */ jalr   $t9
/* 02E4 */ nop
/* 02E8 */ lw     $gp, 0x20($sp)
.L2EC:
/* 02EC */ addiu  $t2, $zero, 0x1
/* 02F0 */ sw     $t2, 0xDC($s0)
/* 02F4 */ lw     $ra, 0x24($sp)
.L2F8:
/* 02F8 */ lw     $s0, 0x18($sp)
/* 02FC */ lw     $s1, 0x1C($sp)
/* 0300 */ jr     $ra
/* 0304 */ addiu  $sp, $sp, 0x28

# export 2
glabel CFCageDoor_update
/* 0308 */ sw     $a0, 0x0($sp)
/* 030C */ jr     $ra
/* 0310 */ nop

# export 3
glabel CFCageDoor_print
/* 0314 */ lui    $gp, 0x0
/* 0318 */ ori    $gp, $gp, 0x0
/* 031C */ nop
/* 0320 */ addiu  $sp, $sp, -0x28
/* 0324 */ sw     $ra, 0x24($sp)
/* 0328 */ sw     $gp, 0x20($sp)
/* 032C */ lb     $t6, 0x3F($sp)
/* 0330 */ lw     $t7, 0x38($sp)
/* 0334 */ lui    $at, 0x3F80
/* 0338 */ beql   $t6, $zero, .L35C
/* 033C */ lw     $ra, 0x24($sp)
/* 0340 */ lw     $t9, GOT_objDrawModel($gp)
/* 0344 */ mtc1   $at, $f18
/* 0348 */ sw     $t7, 0x10($sp)
/* 034C */ jalr   $t9
/* 0350 */ swc1   $f18, 0x14($sp)
/* 0354 */ lw     $gp, 0x20($sp)
/* 0358 */ lw     $ra, 0x24($sp)
.L35C:
/* 035C */ addiu  $sp, $sp, 0x28
/* 0360 */ jr     $ra
/* 0364 */ nop

# export 4
glabel CFCageDoor_free
/* 0368 */ sw     $a0, 0x0($sp)
/* 036C */ sw     $a1, 0x4($sp)
/* 0370 */ jr     $ra
/* 0374 */ nop

# export 5
glabel CFCageDoor_getModelFlags
/* 0378 */ sw     $a0, 0x0($sp)
/* 037C */ addiu  $v0, $zero, 0x1
/* 0380 */ jr     $ra
/* 0384 */ nop

# export 6
glabel CFCageDoor_getStateSize
/* 0388 */ sw     $a0, 0x0($sp)
/* 038C */ sw     $a1, 0x4($sp)
/* 0390 */ addiu  $v0, $zero, 0x1C
/* 0394 */ jr     $ra
/* 0398 */ nop

# decides by its type (bit, player near, in front, object near) if it opens, plays door events
glabel CFCageDoor_seqCallback
/* 039C */ lui    $gp, 0x0
/* 03A0 */ ori    $gp, $gp, 0x0
/* 03A4 */ nop
/* 03A8 */ addiu  $sp, $sp, -0xA8
/* 03AC */ sw     $s2, 0x34($sp)
/* 03B0 */ or     $s2, $a0, $zero
/* 03B4 */ sw     $ra, 0x44($sp)
/* 03B8 */ sw     $gp, 0x40($sp)
/* 03BC */ sw     $s4, 0x3C($sp)
/* 03C0 */ sw     $s3, 0x38($sp)
/* 03C4 */ sw     $s1, 0x30($sp)
/* 03C8 */ sw     $s0, 0x2C($sp)
/* 03CC */ sdc1   $f22, 0x20($sp)
/* 03D0 */ sdc1   $f20, 0x18($sp)
/* 03D4 */ sw     $a1, 0xAC($sp)
/* 03D8 */ sw     $a2, 0xB0($sp)
/* 03DC */ sw     $a3, 0xB4($sp)
/* 03E0 */ lw     $t9, GOT_objGetList($gp)
/* 03E4 */ lw     $t6, 0xB8($s2)
/* 03E8 */ lw     $s4, 0x4C($s2)
/* 03EC */ mtc1   $zero, $f22
/* 03F0 */ addiu  $a0, $sp, 0x60
/* 03F4 */ addiu  $a1, $sp, 0x64
/* 03F8 */ jalr   $t9
/* 03FC */ sw     $t6, 0xA0($sp)
/* 0400 */ lw     $t7, 0xB0($sp)
/* 0404 */ lw     $gp, 0x40($sp)
/* 0408 */ sw     $v0, 0x5C($sp)
/* 040C */ sb     $zero, 0x62($t7)
/* 0410 */ lw     $t9, GOT_objGetPlayer($gp)
/* 0414 */ jalr   $t9
/* 0418 */ nop
/* 041C */ lwc1   $f4, 0xC($v0)
/* 0420 */ lwc1   $f6, 0x8($s4)
/* 0424 */ lwc1   $f8, 0x14($v0)
/* 0428 */ lwc1   $f10, 0x10($s4)
/* 042C */ sub.s  $f0, $f4, $f6
/* 0430 */ lw     $gp, 0x40($sp)
/* 0434 */ or     $s1, $v0, $zero
/* 0438 */ sub.s  $f2, $f8, $f10
/* 043C */ mul.s  $f16, $f0, $f0
/* 0440 */ lw     $t9, GOT_sqrtf($gp)
/* 0444 */ mul.s  $f18, $f2, $f2
/* 0448 */ jalr   $t9
/* 044C */ add.s  $f12, $f16, $f18
/* 0450 */ lw     $t8, 0xA0($sp)
/* 0454 */ addiu  $at, $zero, -0x1
/* 0458 */ lw     $gp, 0x40($sp)
/* 045C */ lw     $a0, 0xC($t8)
/* 0460 */ mov.s  $f20, $f0
/* 0464 */ bne    $a0, $at, .L474
/* 0468 */ nop
/* 046C */ b      .L488
/* 0470 */ addiu  $s0, $zero, 0x1
.L474:
/* 0474 */ lw     $t9, GOT_bitTableGet($gp)
/* 0478 */ jalr   $t9
/* 047C */ nop
/* 0480 */ lw     $gp, 0x40($sp)
/* 0484 */ or     $s0, $v0, $zero
.L488:
/* 0488 */ lw     $t9, GOT_objPeekMessage($gp)
/* 048C */ or     $a0, $s2, $zero
/* 0490 */ addiu  $a1, $sp, 0x68
/* 0494 */ or     $a2, $zero, $zero
/* 0498 */ jalr   $t9
/* 049C */ or     $a3, $zero, $zero
/* 04A0 */ beqz   $v0, .L4E4
/* 04A4 */ lw     $gp, 0x40($sp)
/* 04A8 */ lw     $a1, 0x68($sp)
/* 04AC */ lui    $at, 0x3
/* 04B0 */ ori    $at, $at, 0x2
/* 04B4 */ beq    $a1, $at, .L4D4
/* 04B8 */ lw     $t0, 0xA0($sp)
/* 04BC */ lui    $at, 0x3
/* 04C0 */ ori    $at, $at, 0x3
/* 04C4 */ beq    $a1, $at, .L4E0
/* 04C8 */ lw     $t1, 0xA0($sp)
/* 04CC */ b      .L4E8
/* 04D0 */ lw     $t2, 0xA0($sp)
.L4D4:
/* 04D4 */ addiu  $t9, $zero, 0x1
/* 04D8 */ b      .L4E4
/* 04DC */ sb     $t9, 0x18($t0)
.L4E0:
/* 04E0 */ sb     $zero, 0x18($t1)
.L4E4:
/* 04E4 */ lw     $t2, 0xA0($sp)
.L4E8:
/* 04E8 */ lb     $t3, 0x18($t2)
/* 04EC */ sw     $t3, 0x6C($sp)
/* 04F0 */ lbu    $t4, 0x19($s4)
/* 04F4 */ sltiu  $at, $t4, 0x7
/* 04F8 */ beql   $at, $zero, .LB50
/* 04FC */ lw     $v0, 0xE0($s2)
/* 0500 */ lw     $at, GOT_ro($gp)
/* 0504 */ sll    $t4, $t4, 2
/* 0508 */ addu   $at, $at, $t4
/* 050C */ lw     $t4, %lo(jtbl_0)($at)
/* 0510 */ addu   $t4, $t4, $gp
/* 0514 */ jr     $t4
/* 0518 */ nop
.L51C:
/* 051C */ beqz   $s0, .L528
/* 0520 */ addiu  $t5, $zero, 0x1
/* 0524 */ sw     $t5, 0x6C($sp)
.L528:
/* 0528 */ b      .LB50
/* 052C */ lw     $v0, 0xE0($s2)
.L530:
/* 0530 */ lui    $at, 0x4348
/* 0534 */ mtc1   $at, $f4
/* 0538 */ nop
/* 053C */ c.lt.s $f20, $f4
/* 0540 */ nop
/* 0544 */ bc1f   .L5FC
/* 0548 */ nop
/* 054C */ beqz   $s0, .L5FC
/* 0550 */ nop
/* 0554 */ lb     $t6, 0x18($s4)
/* 0558 */ lw     $t9, GOT_sinCosF_A($gp)
/* 055C */ sll    $a0, $t6, 24
/* 0560 */ sra    $t7, $a0, 16
/* 0564 */ or     $a0, $t7, $zero
/* 0568 */ jalr   $t9
/* 056C */ sw     $t7, 0x54($sp)
/* 0570 */ lw     $gp, 0x40($sp)
/* 0574 */ lw     $a0, 0x54($sp)
/* 0578 */ swc1   $f0, 0x88($sp)
/* 057C */ lw     $t9, GOT_sinCosF_B($gp)
/* 0580 */ jalr   $t9
/* 0584 */ nop
/* 0588 */ lwc1   $f2, 0x88($sp)
/* 058C */ lwc1   $f6, 0x8($s4)
/* 0590 */ lwc1   $f10, 0x10($s4)
/* 0594 */ lwc1   $f18, 0xC($s1)
/* 0598 */ mul.s  $f8, $f6, $f2
/* 059C */ lwc1   $f6, 0x14($s1)
/* 05A0 */ lui    $at, 0x4348
/* 05A4 */ mul.s  $f16, $f10, $f0
/* 05A8 */ lw     $gp, 0x40($sp)
/* 05AC */ mul.s  $f4, $f18, $f2
/* 05B0 */ nop
/* 05B4 */ mul.s  $f10, $f0, $f6
/* 05B8 */ add.s  $f12, $f8, $f16
/* 05BC */ mtc1   $at, $f16
/* 05C0 */ lui    $at, 0xC348
/* 05C4 */ neg.s  $f12, $f12
/* 05C8 */ add.s  $f8, $f4, $f10
/* 05CC */ add.s  $f22, $f8, $f12
/* 05D0 */ c.lt.s $f22, $f16
/* 05D4 */ nop
/* 05D8 */ bc1f   .L5FC
/* 05DC */ nop
/* 05E0 */ mtc1   $at, $f18
/* 05E4 */ addiu  $t8, $zero, 0x1
/* 05E8 */ c.lt.s $f18, $f22
/* 05EC */ nop
/* 05F0 */ bc1f   .L5FC
/* 05F4 */ nop
/* 05F8 */ sw     $t8, 0x6C($sp)
.L5FC:
/* 05FC */ b      .LB50
/* 0600 */ lw     $v0, 0xE0($s2)
.L604:
/* 0604 */ lui    $at, 0x4348
/* 0608 */ mtc1   $at, $f6
/* 060C */ nop
/* 0610 */ c.lt.s $f20, $f6
/* 0614 */ nop
/* 0618 */ bc1f   .L710
/* 061C */ nop
/* 0620 */ beqz   $s0, .L710
/* 0624 */ nop
/* 0628 */ lb     $t9, 0x18($s4)
/* 062C */ sll    $a0, $t9, 24
/* 0630 */ lw     $t9, GOT_sinCosF_A($gp)
/* 0634 */ sra    $t0, $a0, 16
/* 0638 */ or     $a0, $t0, $zero
/* 063C */ jalr   $t9
/* 0640 */ sw     $t0, 0x54($sp)
/* 0644 */ lw     $gp, 0x40($sp)
/* 0648 */ lw     $a0, 0x54($sp)
/* 064C */ swc1   $f0, 0x88($sp)
/* 0650 */ lw     $t9, GOT_sinCosF_B($gp)
/* 0654 */ jalr   $t9
/* 0658 */ nop
/* 065C */ lwc1   $f2, 0x88($sp)
/* 0660 */ lwc1   $f4, 0x8($s4)
/* 0664 */ lwc1   $f8, 0x10($s4)
/* 0668 */ lwc1   $f18, 0xC($s1)
/* 066C */ mul.s  $f10, $f4, $f2
/* 0670 */ lwc1   $f4, 0x14($s1)
/* 0674 */ lw     $t1, 0xE0($s2)
/* 0678 */ mul.s  $f16, $f8, $f0
/* 067C */ lw     $gp, 0x40($sp)
/* 0680 */ lui    $at, 0x41F0
/* 0684 */ mul.s  $f6, $f18, $f2
/* 0688 */ nop
/* 068C */ mul.s  $f8, $f0, $f4
/* 0690 */ add.s  $f12, $f10, $f16
/* 0694 */ neg.s  $f12, $f12
/* 0698 */ add.s  $f10, $f6, $f8
/* 069C */ bnez   $t1, .L6DC
/* 06A0 */ add.s  $f22, $f10, $f12
/* 06A4 */ mtc1   $zero, $f16
/* 06A8 */ lui    $at, 0xC1F0
/* 06AC */ c.lt.s $f22, $f16
/* 06B0 */ nop
/* 06B4 */ bc1f   .L710
/* 06B8 */ nop
/* 06BC */ mtc1   $at, $f18
/* 06C0 */ addiu  $t2, $zero, 0x1
/* 06C4 */ c.lt.s $f18, $f22
/* 06C8 */ nop
/* 06CC */ bc1f   .L710
/* 06D0 */ nop
/* 06D4 */ b      .L710
/* 06D8 */ sw     $t2, 0x6C($sp)
.L6DC:
/* 06DC */ mtc1   $at, $f4
/* 06E0 */ lui    $at, 0xC1F0
/* 06E4 */ c.lt.s $f22, $f4
/* 06E8 */ nop
/* 06EC */ bc1f   .L710
/* 06F0 */ nop
/* 06F4 */ mtc1   $at, $f6
/* 06F8 */ addiu  $t3, $zero, 0x1
/* 06FC */ c.lt.s $f6, $f22
/* 0700 */ nop
/* 0704 */ bc1f   .L710
/* 0708 */ nop
/* 070C */ sw     $t3, 0x6C($sp)
.L710:
/* 0710 */ b      .LB50
/* 0714 */ lw     $v0, 0xE0($s2)
.L718:
/* 0718 */ bnez   $s0, .L788
/* 071C */ nop
/* 0720 */ lbu    $t4, 0xAF($s2)
/* 0724 */ andi   $t5, $t4, 0x8
/* 0728 */ beql   $t5, $zero, .L758
/* 072C */ lbu    $v0, 0xAF($s2)
/* 0730 */ lw     $t9, GOT_bitTableGet($gp)
/* 0734 */ addiu  $a0, $zero, 0x2C
/* 0738 */ jalr   $t9
/* 073C */ nop
/* 0740 */ beqz   $v0, .L754
/* 0744 */ lw     $gp, 0x40($sp)
/* 0748 */ lbu    $t6, 0xAF($s2)
/* 074C */ andi   $t7, $t6, 0xFFF7
/* 0750 */ sb     $t7, 0xAF($s2)
.L754:
/* 0754 */ lbu    $v0, 0xAF($s2)
.L758:
/* 0758 */ andi   $t8, $v0, 0x1
/* 075C */ beqz   $t8, .L780
/* 0760 */ ori    $t9, $v0, 0x8
/* 0764 */ sb     $t9, 0xAF($s2)
/* 0768 */ lw     $t9, GOT_bitTableSet($gp)
/* 076C */ lw     $t0, 0xA0($sp)
/* 0770 */ addiu  $a1, $zero, 0x1
/* 0774 */ jalr   $t9
/* 0778 */ lw     $a0, 0xC($t0)
/* 077C */ lw     $gp, 0x40($sp)
.L780:
/* 0780 */ b      .LB50
/* 0784 */ lw     $v0, 0xE0($s2)
.L788:
/* 0788 */ beqz   $s0, .L794
/* 078C */ addiu  $t1, $zero, 0x1
/* 0790 */ sw     $t1, 0x6C($sp)
.L794:
/* 0794 */ b      .LB50
/* 0798 */ lw     $v0, 0xE0($s2)
.L79C:
/* 079C */ lbu    $t2, 0xAF($s2)
/* 07A0 */ andi   $t3, $t2, 0xFFF7
/* 07A4 */ beqz   $s0, .L9CC
/* 07A8 */ sb     $t3, 0xAF($s2)
/* 07AC */ lw     $v0, 0x60($sp)
/* 07B0 */ lw     $t4, 0x64($sp)
/* 07B4 */ lw     $t5, 0x6C($sp)
/* 07B8 */ or     $s3, $v0, $zero
/* 07BC */ slt    $at, $v0, $t4
/* 07C0 */ beql   $at, $zero, .L918
/* 07C4 */ lw     $t4, 0x6C($sp)
/* 07C8 */ bnez   $t5, .L914
/* 07CC */ lw     $t6, 0x5C($sp)
/* 07D0 */ lui    $at, 0x43A0
/* 07D4 */ sll    $t7, $v0, 2
/* 07D8 */ mtc1   $at, $f20
/* 07DC */ addu   $v1, $t6, $t7
/* 07E0 */ addiu  $s1, $zero, 0x7C
/* 07E4 */ lw     $s0, 0x0($v1)
.L7E8:
/* 07E8 */ lh     $t8, 0x46($s0)
/* 07EC */ bnel   $s1, $t8, .L8F0
/* 07F0 */ lw     $t2, 0x64($sp)
/* 07F4 */ lwc1   $f8, 0xC($s0)
/* 07F8 */ lwc1   $f10, 0x8($s4)
/* 07FC */ lwc1   $f16, 0x14($s0)
/* 0800 */ lwc1   $f18, 0x10($s4)
/* 0804 */ sub.s  $f0, $f8, $f10
/* 0808 */ lw     $t9, GOT_sqrtf($gp)
/* 080C */ sw     $v1, 0x50($sp)
/* 0810 */ sub.s  $f2, $f16, $f18
/* 0814 */ mul.s  $f4, $f0, $f0
/* 0818 */ nop
/* 081C */ mul.s  $f6, $f2, $f2
/* 0820 */ jalr   $t9
/* 0824 */ add.s  $f12, $f4, $f6
/* 0828 */ c.lt.s $f0, $f20
/* 082C */ lw     $gp, 0x40($sp)
/* 0830 */ lw     $v1, 0x50($sp)
/* 0834 */ bc1fl  .L8F0
/* 0838 */ lw     $t2, 0x64($sp)
/* 083C */ lb     $t9, 0x18($s4)
/* 0840 */ sw     $v1, 0x50($sp)
/* 0844 */ sll    $a0, $t9, 24
/* 0848 */ lw     $t9, GOT_sinCosF_A($gp)
/* 084C */ sra    $t0, $a0, 16
/* 0850 */ or     $a0, $t0, $zero
/* 0854 */ jalr   $t9
/* 0858 */ sw     $t0, 0x54($sp)
/* 085C */ lw     $gp, 0x40($sp)
/* 0860 */ lw     $a0, 0x54($sp)
/* 0864 */ swc1   $f0, 0x88($sp)
/* 0868 */ lw     $t9, GOT_sinCosF_B($gp)
/* 086C */ jalr   $t9
/* 0870 */ nop
/* 0874 */ lwc1   $f2, 0x88($sp)
/* 0878 */ lwc1   $f8, 0x8($s4)
/* 087C */ lwc1   $f16, 0x10($s4)
/* 0880 */ lwc1   $f4, 0xC($s0)
/* 0884 */ mul.s  $f10, $f8, $f2
/* 0888 */ lwc1   $f8, 0x14($s0)
/* 088C */ lui    $at, 0x4320
/* 0890 */ mul.s  $f18, $f16, $f0
/* 0894 */ lw     $gp, 0x40($sp)
/* 0898 */ lw     $v1, 0x50($sp)
/* 089C */ mul.s  $f6, $f4, $f2
/* 08A0 */ nop
/* 08A4 */ mul.s  $f16, $f0, $f8
/* 08A8 */ add.s  $f12, $f10, $f18
/* 08AC */ mtc1   $at, $f18
/* 08B0 */ lui    $at, 0xC348
/* 08B4 */ neg.s  $f12, $f12
/* 08B8 */ add.s  $f10, $f6, $f16
/* 08BC */ add.s  $f22, $f10, $f12
/* 08C0 */ c.lt.s $f22, $f18
/* 08C4 */ nop
/* 08C8 */ bc1f   .L8EC
/* 08CC */ nop
/* 08D0 */ mtc1   $at, $f4
/* 08D4 */ addiu  $t1, $zero, 0x1
/* 08D8 */ c.lt.s $f4, $f22
/* 08DC */ nop
/* 08E0 */ bc1fl  .L8F0
/* 08E4 */ lw     $t2, 0x64($sp)
/* 08E8 */ sw     $t1, 0x6C($sp)
.L8EC:
/* 08EC */ lw     $t2, 0x64($sp)
.L8F0:
/* 08F0 */ addiu  $s3, $s3, 0x1
/* 08F4 */ addiu  $v1, $v1, 0x4
/* 08F8 */ slt    $at, $s3, $t2
/* 08FC */ beqz   $at, .L914
/* 0900 */ sw     $s0, 0x98($sp)
/* 0904 */ lw     $t3, 0x6C($sp)
/* 0908 */ beql   $t3, $zero, .L7E8
/* 090C */ lw     $s0, 0x0($v1)
/* 0910 */ sw     $s0, 0x98($sp)
.L914:
/* 0914 */ lw     $t4, 0x6C($sp)
.L918:
/* 0918 */ lw     $s0, 0x98($sp)
/* 091C */ or     $a0, $s2, $zero
/* 0920 */ beql   $t4, $zero, .L9B0
/* 0924 */ lw     $t9, 0xE0($s2)
/* 0928 */ lw     $t9, GOT_objPopMessage($gp)
/* 092C */ addiu  $a1, $sp, 0x68
/* 0930 */ or     $a2, $zero, $zero
/* 0934 */ jalr   $t9
/* 0938 */ or     $a3, $zero, $zero
/* 093C */ beqz   $v0, .L974
/* 0940 */ lw     $gp, 0x40($sp)
/* 0944 */ lw     $a1, 0x68($sp)
/* 0948 */ addiu  $at, $zero, 0x8
/* 094C */ beq    $a1, $at, .L95C
/* 0950 */ addiu  $at, $zero, 0x9
/* 0954 */ bnel   $a1, $at, .L978
/* 0958 */ mtc1   $zero, $f8
.L95C:
/* 095C */ lw     $t9, GOT_objSendMessage($gp)
/* 0960 */ or     $a0, $s0, $zero
/* 0964 */ or     $a2, $s2, $zero
/* 0968 */ jalr   $t9
/* 096C */ or     $a3, $zero, $zero
/* 0970 */ lw     $gp, 0x40($sp)
.L974:
/* 0974 */ mtc1   $zero, $f8
.L978:
/* 0978 */ nop
/* 097C */ c.lt.s $f22, $f8
/* 0980 */ nop
/* 0984 */ bc1f   .L9CC
/* 0988 */ nop
/* 098C */ lw     $t5, 0xE0($s2)
/* 0990 */ lw     $t6, 0xB0($sp)
/* 0994 */ bnez   $t5, .L9CC
/* 0998 */ nop
/* 099C */ lbu    $t7, 0x9D($t6)
/* 09A0 */ ori    $t8, $t7, 0x14
/* 09A4 */ b      .L9CC
/* 09A8 */ sb     $t8, 0x9D($t6)
/* 09AC */ lw     $t9, 0xE0($s2)
.L9B0:
/* 09B0 */ addiu  $at, $zero, 0x1
/* 09B4 */ lw     $t0, 0xB0($sp)
/* 09B8 */ bne    $t9, $at, .L9CC
/* 09BC */ nop
/* 09C0 */ lbu    $t1, 0x9D($t0)
/* 09C4 */ ori    $t2, $t1, 0x8
/* 09C8 */ sb     $t2, 0x9D($t0)
.L9CC:
/* 09CC */ b      .LB50
/* 09D0 */ lw     $v0, 0xE0($s2)
.L9D4:
/* 09D4 */ lui    $at, 0x4348
/* 09D8 */ mtc1   $at, $f6
/* 09DC */ nop
/* 09E0 */ c.lt.s $f20, $f6
/* 09E4 */ nop
/* 09E8 */ bc1f   .LAA0
/* 09EC */ nop
/* 09F0 */ beqz   $s0, .LAA0
/* 09F4 */ nop
/* 09F8 */ lb     $t3, 0x18($s4)
/* 09FC */ lw     $t9, GOT_sinCosF_A($gp)
/* 0A00 */ sll    $a0, $t3, 24
/* 0A04 */ sra    $t4, $a0, 16
/* 0A08 */ or     $a0, $t4, $zero
/* 0A0C */ jalr   $t9
/* 0A10 */ sw     $t4, 0x54($sp)
/* 0A14 */ lw     $gp, 0x40($sp)
/* 0A18 */ lw     $a0, 0x54($sp)
/* 0A1C */ swc1   $f0, 0x88($sp)
/* 0A20 */ lw     $t9, GOT_sinCosF_B($gp)
/* 0A24 */ jalr   $t9
/* 0A28 */ nop
/* 0A2C */ lwc1   $f2, 0x88($sp)
/* 0A30 */ lwc1   $f16, 0x8($s4)
/* 0A34 */ lwc1   $f18, 0x10($s4)
/* 0A38 */ lwc1   $f8, 0xC($s1)
/* 0A3C */ mul.s  $f10, $f16, $f2
/* 0A40 */ lwc1   $f16, 0x14($s1)
/* 0A44 */ lui    $at, 0x4270
/* 0A48 */ mul.s  $f4, $f18, $f0
/* 0A4C */ lw     $gp, 0x40($sp)
/* 0A50 */ mul.s  $f6, $f8, $f2
/* 0A54 */ nop
/* 0A58 */ mul.s  $f18, $f0, $f16
/* 0A5C */ add.s  $f12, $f10, $f4
/* 0A60 */ mtc1   $at, $f4
/* 0A64 */ lui    $at, 0xC270
/* 0A68 */ neg.s  $f12, $f12
/* 0A6C */ add.s  $f10, $f6, $f18
/* 0A70 */ add.s  $f22, $f10, $f12
/* 0A74 */ c.lt.s $f22, $f4
/* 0A78 */ nop
/* 0A7C */ bc1f   .LAA0
/* 0A80 */ nop
/* 0A84 */ mtc1   $at, $f8
/* 0A88 */ addiu  $t5, $zero, 0x1
/* 0A8C */ c.lt.s $f8, $f22
/* 0A90 */ nop
/* 0A94 */ bc1f   .LAA0
/* 0A98 */ nop
/* 0A9C */ sw     $t5, 0x6C($sp)
.LAA0:
/* 0AA0 */ b      .LB50
/* 0AA4 */ lw     $v0, 0xE0($s2)
.LAA8:
/* 0AA8 */ lw     $t9, GOT_bitTableGet($gp)
/* 0AAC */ lw     $t7, 0xA0($sp)
/* 0AB0 */ jalr   $t9
/* 0AB4 */ lw     $a0, 0x10($t7)
/* 0AB8 */ beqz   $v0, .LB2C
/* 0ABC */ lw     $gp, 0x40($sp)
/* 0AC0 */ bnez   $s0, .LB2C
/* 0AC4 */ nop
/* 0AC8 */ lbu    $t8, 0xAF($s2)
/* 0ACC */ addiu  $a1, $zero, 0x1
/* 0AD0 */ andi   $t6, $t8, 0xFFF7
/* 0AD4 */ andi   $v0, $t6, 0xFF
/* 0AD8 */ andi   $t9, $v0, 0x1
/* 0ADC */ beqz   $t9, .LB2C
/* 0AE0 */ sb     $t6, 0xAF($s2)
/* 0AE4 */ ori    $t1, $v0, 0x8
/* 0AE8 */ sb     $t1, 0xAF($s2)
/* 0AEC */ lw     $t9, GOT_bitTableSet($gp)
/* 0AF0 */ lw     $t2, 0xA0($sp)
/* 0AF4 */ addiu  $s0, $zero, 0x1
/* 0AF8 */ jalr   $t9
/* 0AFC */ lw     $a0, 0xC($t2)
/* 0B00 */ lw     $gp, 0x40($sp)
/* 0B04 */ addiu  $a0, $zero, 0x1
/* 0B08 */ or     $a1, $s2, $zero
/* 0B0C */ lw     $t0, GOT_gDLL_animseq($gp)
/* 0B10 */ addiu  $a2, $zero, -0x1
/* 0B14 */ lw     $t0, 0x0($t0)
/* 0B18 */ lw     $t3, 0x0($t0)
/* 0B1C */ lw     $t9, 0x48($t3)  # gDLL_animseq[17]
/* 0B20 */ jalr   $t9
/* 0B24 */ nop
/* 0B28 */ lw     $gp, 0x40($sp)
.LB2C:
/* 0B2C */ beqz   $s0, .LB44
/* 0B30 */ addiu  $t4, $zero, 0x1
/* 0B34 */ sw     $t4, 0x6C($sp)
/* 0B38 */ lbu    $t5, 0xAF($s2)
/* 0B3C */ ori    $t7, $t5, 0x8
/* 0B40 */ sb     $t7, 0xAF($s2)
.LB44:
/* 0B44 */ b      .LB50
/* 0B48 */ lw     $v0, 0xE0($s2)
/* 0B4C */ lw     $v0, 0xE0($s2)
.LB50:
/* 0B50 */ bnez   $v0, .LB7C
/* 0B54 */ addiu  $at, $zero, 0x13E
/* 0B58 */ lw     $t8, 0x6C($sp)
/* 0B5C */ lw     $v1, 0xB0($sp)
/* 0B60 */ beqz   $t8, .LB74
/* 0B64 */ nop
/* 0B68 */ lbu    $t6, 0x9D($v1)
/* 0B6C */ ori    $t1, $t6, 0x1
/* 0B70 */ sb     $t1, 0x9D($v1)
.LB74:
/* 0B74 */ b      .LB9C
/* 0B78 */ lh     $v0, 0x46($s2)
.LB7C:
/* 0B7C */ lw     $t2, 0x6C($sp)
/* 0B80 */ lw     $t0, 0xB0($sp)
/* 0B84 */ bnel   $t2, $zero, .LB9C
/* 0B88 */ lh     $v0, 0x46($s2)
/* 0B8C */ lbu    $t3, 0x9D($t0)
/* 0B90 */ ori    $t9, $t3, 0x2
/* 0B94 */ sb     $t9, 0x9D($t0)
/* 0B98 */ lh     $v0, 0x46($s2)
.LB9C:
/* 0B9C */ lw     $t4, 0x6C($sp)
/* 0BA0 */ lw     $v1, 0xB0($sp)
/* 0BA4 */ beq    $v0, $at, .LBB8
/* 0BA8 */ sw     $t4, 0xE0($s2)
/* 0BAC */ addiu  $at, $zero, 0x151
/* 0BB0 */ bne    $v0, $at, .LBD4
/* 0BB4 */ nop
.LBB8:
/* 0BB8 */ lw     $t5, 0xA0($sp)
/* 0BBC */ lbu    $t7, 0x19($t5)
/* 0BC0 */ beqz   $t7, .LBD4
/* 0BC4 */ nop
/* 0BC8 */ lbu    $t8, 0x9D($v1)
/* 0BCC */ ori    $t6, $t8, 0x1
/* 0BD0 */ sb     $t6, 0x9D($v1)
.LBD4:
/* 0BD4 */ lw     $t9, GOT_objPopMessage($gp)
/* 0BD8 */ or     $a0, $s2, $zero
/* 0BDC */ addiu  $a1, $sp, 0x68
/* 0BE0 */ or     $a2, $zero, $zero
/* 0BE4 */ jalr   $t9
/* 0BE8 */ or     $a3, $zero, $zero
/* 0BEC */ beqz   $v0, .LC14
/* 0BF0 */ lw     $gp, 0x40($sp)
.LBF4:
/* 0BF4 */ lw     $t9, GOT_objPopMessage($gp)
/* 0BF8 */ or     $a0, $s2, $zero
/* 0BFC */ addiu  $a1, $sp, 0x68
/* 0C00 */ or     $a2, $zero, $zero
/* 0C04 */ jalr   $t9
/* 0C08 */ or     $a3, $zero, $zero
/* 0C0C */ bnez   $v0, .LBF4
/* 0C10 */ lw     $gp, 0x40($sp)
.LC14:
/* 0C14 */ lw     $a3, 0xB0($sp)
/* 0C18 */ lui    $s1, 0x3
/* 0C1C */ ori    $s1, $s1, 0x6
/* 0C20 */ lbu    $v0, 0x98($a3)
/* 0C24 */ or     $s3, $zero, $zero
/* 0C28 */ lui    $at, 0x447A
/* 0C2C */ blez   $v0, .LFF0
/* 0C30 */ or     $a2, $a3, $zero
/* 0C34 */ lui    $s0, 0x3
/* 0C38 */ mtc1   $at, $f20
/* 0C3C */ ori    $s0, $s0, 0x5
.LC40:
/* 0C40 */ lbu    $v1, 0x8E($a2)
/* 0C44 */ addiu  $at, $zero, 0x1
/* 0C48 */ beql   $v1, $zero, .LFE4
/* 0C4C */ addiu  $s3, $s3, 0x1
/* 0C50 */ beq    $v1, $at, .LC68
/* 0C54 */ addiu  $at, $zero, 0x2
/* 0C58 */ beq    $v1, $at, .LE2C
/* 0C5C */ nop
/* 0C60 */ b      .LFDC
/* 0C64 */ sb     $zero, 0x8E($a2)
.LC68:
/* 0C68 */ lw     $t9, GOT_text($gp)
/* 0C6C */ lw     $a0, 0xA0($sp)
/* 0C70 */ or     $a1, $s4, $zero
/* 0C74 */ addiu  $t9, $t9, %lo(CFCageDoor_toggleSideBit)
/* 0C78 */ jalr   $t9
/* 0C7C */ sw     $a2, 0x50($sp)
/* 0C80 */ mtc1   $zero, $f16
/* 0C84 */ lw     $gp, 0x40($sp)
/* 0C88 */ c.le.s $f22, $f16
/* 0C8C */ nop
/* 0C90 */ bc1fl  .LE24
/* 0C94 */ lw     $a3, 0xB0($sp)
/* 0C98 */ lh     $v0, 0x46($s2)
/* 0C9C */ addiu  $at, $zero, 0x1A2
/* 0CA0 */ addiu  $a0, $zero, 0x19C
/* 0CA4 */ beq    $v0, $at, .LD08
/* 0CA8 */ or     $a2, $zero, $zero
/* 0CAC */ addiu  $at, $zero, 0x1AD
/* 0CB0 */ beq    $v0, $at, .LD28
/* 0CB4 */ addiu  $a0, $zero, 0x1AC
/* 0CB8 */ addiu  $at, $zero, 0x1BB
/* 0CBC */ beq    $v0, $at, .LD4C
/* 0CC0 */ addiu  $a0, $zero, 0x1B9
/* 0CC4 */ addiu  $at, $zero, 0x1EA
/* 0CC8 */ beq    $v0, $at, .LD70
/* 0CCC */ addiu  $a0, $zero, 0x1E7
/* 0CD0 */ addiu  $at, $zero, 0x205
/* 0CD4 */ beq    $v0, $at, .LD94
/* 0CD8 */ addiu  $a0, $zero, 0x202
/* 0CDC */ addiu  $at, $zero, 0x21A
/* 0CE0 */ beq    $v0, $at, .LDB8
/* 0CE4 */ addiu  $a0, $zero, 0x217
/* 0CE8 */ addiu  $at, $zero, 0x238
/* 0CEC */ beq    $v0, $at, .LDDC
/* 0CF0 */ addiu  $a0, $zero, 0x233
/* 0CF4 */ addiu  $at, $zero, 0x23F
/* 0CF8 */ beq    $v0, $at, .LE00
/* 0CFC */ addiu  $a0, $zero, 0x23C
/* 0D00 */ b      .LE24
/* 0D04 */ lw     $a3, 0xB0($sp)
.LD08:
/* 0D08 */ lw     $t9, GOT_objSendMessageInRange($gp)
/* 0D0C */ mfc1   $a1, $f20
/* 0D10 */ or     $a3, $s2, $zero
/* 0D14 */ sw     $s1, 0x10($sp)
/* 0D18 */ jalr   $t9
/* 0D1C */ sw     $zero, 0x14($sp)
/* 0D20 */ b      .LE20
/* 0D24 */ lw     $gp, 0x40($sp)
.LD28:
/* 0D28 */ lw     $t9, GOT_objSendMessageInRange($gp)
/* 0D2C */ mfc1   $a1, $f20
/* 0D30 */ or     $a2, $zero, $zero
/* 0D34 */ or     $a3, $s2, $zero
/* 0D38 */ sw     $s1, 0x10($sp)
/* 0D3C */ jalr   $t9
/* 0D40 */ sw     $zero, 0x14($sp)
/* 0D44 */ b      .LE20
/* 0D48 */ lw     $gp, 0x40($sp)
.LD4C:
/* 0D4C */ lw     $t9, GOT_objSendMessageInRange($gp)
/* 0D50 */ mfc1   $a1, $f20
/* 0D54 */ or     $a2, $zero, $zero
/* 0D58 */ or     $a3, $s2, $zero
/* 0D5C */ sw     $s1, 0x10($sp)
/* 0D60 */ jalr   $t9
/* 0D64 */ sw     $zero, 0x14($sp)
/* 0D68 */ b      .LE20
/* 0D6C */ lw     $gp, 0x40($sp)
.LD70:
/* 0D70 */ lw     $t9, GOT_objSendMessageInRange($gp)
/* 0D74 */ mfc1   $a1, $f20
/* 0D78 */ or     $a2, $zero, $zero
/* 0D7C */ or     $a3, $s2, $zero
/* 0D80 */ sw     $s1, 0x10($sp)
/* 0D84 */ jalr   $t9
/* 0D88 */ sw     $zero, 0x14($sp)
/* 0D8C */ b      .LE20
/* 0D90 */ lw     $gp, 0x40($sp)
.LD94:
/* 0D94 */ lw     $t9, GOT_objSendMessageInRange($gp)
/* 0D98 */ mfc1   $a1, $f20
/* 0D9C */ or     $a2, $zero, $zero
/* 0DA0 */ or     $a3, $s2, $zero
/* 0DA4 */ sw     $s1, 0x10($sp)
/* 0DA8 */ jalr   $t9
/* 0DAC */ sw     $zero, 0x14($sp)
/* 0DB0 */ b      .LE20
/* 0DB4 */ lw     $gp, 0x40($sp)
.LDB8:
/* 0DB8 */ lw     $t9, GOT_objSendMessageInRange($gp)
/* 0DBC */ mfc1   $a1, $f20
/* 0DC0 */ or     $a2, $zero, $zero
/* 0DC4 */ or     $a3, $s2, $zero
/* 0DC8 */ sw     $s1, 0x10($sp)
/* 0DCC */ jalr   $t9
/* 0DD0 */ sw     $zero, 0x14($sp)
/* 0DD4 */ b      .LE20
/* 0DD8 */ lw     $gp, 0x40($sp)
.LDDC:
/* 0DDC */ lw     $t9, GOT_objSendMessageInRange($gp)
/* 0DE0 */ mfc1   $a1, $f20
/* 0DE4 */ or     $a2, $zero, $zero
/* 0DE8 */ or     $a3, $s2, $zero
/* 0DEC */ sw     $s1, 0x10($sp)
/* 0DF0 */ jalr   $t9
/* 0DF4 */ sw     $zero, 0x14($sp)
/* 0DF8 */ b      .LE20
/* 0DFC */ lw     $gp, 0x40($sp)
.LE00:
/* 0E00 */ lw     $t9, GOT_objSendMessageInRange($gp)
/* 0E04 */ mfc1   $a1, $f20
/* 0E08 */ or     $a2, $zero, $zero
/* 0E0C */ or     $a3, $s2, $zero
/* 0E10 */ sw     $s1, 0x10($sp)
/* 0E14 */ jalr   $t9
/* 0E18 */ sw     $zero, 0x14($sp)
/* 0E1C */ lw     $gp, 0x40($sp)
.LE20:
/* 0E20 */ lw     $a3, 0xB0($sp)
.LE24:
/* 0E24 */ b      .LFD8
/* 0E28 */ lw     $a2, 0x50($sp)
.LE2C:
/* 0E2C */ lw     $t9, GOT_text($gp)
/* 0E30 */ lw     $a0, 0xA0($sp)
/* 0E34 */ or     $a1, $s4, $zero
/* 0E38 */ addiu  $t9, $t9, %lo(CFCageDoor_toggleSideBit)
/* 0E3C */ jalr   $t9
/* 0E40 */ sw     $a2, 0x50($sp)
/* 0E44 */ lh     $v0, 0x46($s2)
/* 0E48 */ addiu  $at, $zero, 0x1A2
/* 0E4C */ lw     $gp, 0x40($sp)
/* 0E50 */ beq    $v0, $at, .LEB4
/* 0E54 */ addiu  $a0, $zero, 0x19C
/* 0E58 */ addiu  $at, $zero, 0x1AD
/* 0E5C */ beq    $v0, $at, .LED8
/* 0E60 */ addiu  $a0, $zero, 0x1AC
/* 0E64 */ addiu  $at, $zero, 0x1BB
/* 0E68 */ beq    $v0, $at, .LEFC
/* 0E6C */ addiu  $a0, $zero, 0x1B9
/* 0E70 */ addiu  $at, $zero, 0x1EA
/* 0E74 */ beq    $v0, $at, .LF20
/* 0E78 */ addiu  $a0, $zero, 0x1E7
/* 0E7C */ addiu  $at, $zero, 0x205
/* 0E80 */ beq    $v0, $at, .LF44
/* 0E84 */ addiu  $a0, $zero, 0x202
/* 0E88 */ addiu  $at, $zero, 0x21A
/* 0E8C */ beq    $v0, $at, .LF68
/* 0E90 */ addiu  $a0, $zero, 0x217
/* 0E94 */ addiu  $at, $zero, 0x238
/* 0E98 */ beq    $v0, $at, .LF8C
/* 0E9C */ addiu  $a0, $zero, 0x233
/* 0EA0 */ addiu  $at, $zero, 0x23F
/* 0EA4 */ beq    $v0, $at, .LFB0
/* 0EA8 */ addiu  $a0, $zero, 0x23C
/* 0EAC */ b      .LFD4
/* 0EB0 */ lw     $a3, 0xB0($sp)
.LEB4:
/* 0EB4 */ lw     $t9, GOT_objSendMessageInRange($gp)
/* 0EB8 */ mfc1   $a1, $f20
/* 0EBC */ or     $a2, $zero, $zero
/* 0EC0 */ or     $a3, $s2, $zero
/* 0EC4 */ sw     $s0, 0x10($sp)
/* 0EC8 */ jalr   $t9
/* 0ECC */ sw     $zero, 0x14($sp)
/* 0ED0 */ b      .LFD0
/* 0ED4 */ lw     $gp, 0x40($sp)
.LED8:
/* 0ED8 */ lw     $t9, GOT_objSendMessageInRange($gp)
/* 0EDC */ mfc1   $a1, $f20
/* 0EE0 */ or     $a2, $zero, $zero
/* 0EE4 */ or     $a3, $s2, $zero
/* 0EE8 */ sw     $s0, 0x10($sp)
/* 0EEC */ jalr   $t9
/* 0EF0 */ sw     $zero, 0x14($sp)
/* 0EF4 */ b      .LFD0
/* 0EF8 */ lw     $gp, 0x40($sp)
.LEFC:
/* 0EFC */ lw     $t9, GOT_objSendMessageInRange($gp)
/* 0F00 */ mfc1   $a1, $f20
/* 0F04 */ or     $a2, $zero, $zero
/* 0F08 */ or     $a3, $s2, $zero
/* 0F0C */ sw     $s0, 0x10($sp)
/* 0F10 */ jalr   $t9
/* 0F14 */ sw     $zero, 0x14($sp)
/* 0F18 */ b      .LFD0
/* 0F1C */ lw     $gp, 0x40($sp)
.LF20:
/* 0F20 */ lw     $t9, GOT_objSendMessageInRange($gp)
/* 0F24 */ mfc1   $a1, $f20
/* 0F28 */ or     $a2, $zero, $zero
/* 0F2C */ or     $a3, $s2, $zero
/* 0F30 */ sw     $s0, 0x10($sp)
/* 0F34 */ jalr   $t9
/* 0F38 */ sw     $zero, 0x14($sp)
/* 0F3C */ b      .LFD0
/* 0F40 */ lw     $gp, 0x40($sp)
.LF44:
/* 0F44 */ lw     $t9, GOT_objSendMessageInRange($gp)
/* 0F48 */ mfc1   $a1, $f20
/* 0F4C */ or     $a2, $zero, $zero
/* 0F50 */ or     $a3, $s2, $zero
/* 0F54 */ sw     $s0, 0x10($sp)
/* 0F58 */ jalr   $t9
/* 0F5C */ sw     $zero, 0x14($sp)
/* 0F60 */ b      .LFD0
/* 0F64 */ lw     $gp, 0x40($sp)
.LF68:
/* 0F68 */ lw     $t9, GOT_objSendMessageInRange($gp)
/* 0F6C */ mfc1   $a1, $f20
/* 0F70 */ or     $a2, $zero, $zero
/* 0F74 */ or     $a3, $s2, $zero
/* 0F78 */ sw     $s0, 0x10($sp)
/* 0F7C */ jalr   $t9
/* 0F80 */ sw     $zero, 0x14($sp)
/* 0F84 */ b      .LFD0
/* 0F88 */ lw     $gp, 0x40($sp)
.LF8C:
/* 0F8C */ lw     $t9, GOT_objSendMessageInRange($gp)
/* 0F90 */ mfc1   $a1, $f20
/* 0F94 */ or     $a2, $zero, $zero
/* 0F98 */ or     $a3, $s2, $zero
/* 0F9C */ sw     $s0, 0x10($sp)
/* 0FA0 */ jalr   $t9
/* 0FA4 */ sw     $zero, 0x14($sp)
/* 0FA8 */ b      .LFD0
/* 0FAC */ lw     $gp, 0x40($sp)
.LFB0:
/* 0FB0 */ lw     $t9, GOT_objSendMessageInRange($gp)
/* 0FB4 */ mfc1   $a1, $f20
/* 0FB8 */ or     $a2, $zero, $zero
/* 0FBC */ or     $a3, $s2, $zero
/* 0FC0 */ sw     $s0, 0x10($sp)
/* 0FC4 */ jalr   $t9
/* 0FC8 */ sw     $zero, 0x14($sp)
/* 0FCC */ lw     $gp, 0x40($sp)
.LFD0:
/* 0FD0 */ lw     $a3, 0xB0($sp)
.LFD4:
/* 0FD4 */ lw     $a2, 0x50($sp)
.LFD8:
/* 0FD8 */ sb     $zero, 0x8E($a2)
.LFDC:
/* 0FDC */ lbu    $v0, 0x98($a3)
/* 0FE0 */ addiu  $s3, $s3, 0x1
.LFE4:
/* 0FE4 */ slt    $at, $s3, $v0
/* 0FE8 */ bnez   $at, .LC40
/* 0FEC */ addiu  $a2, $a2, 0x1
.LFF0:
/* 0FF0 */ lw     $t1, 0xDC($s2)
/* 0FF4 */ or     $v0, $zero, $zero
/* 0FF8 */ beqz   $t1, .L100C
/* 0FFC */ nop
/* 1000 */ sw     $zero, 0xDC($s2)
/* 1004 */ b      .L100C
/* 1008 */ addiu  $v0, $zero, 0x3
.L100C:
/* 100C */ lw     $ra, 0x44($sp)
/* 1010 */ ldc1   $f20, 0x18($sp)
/* 1014 */ ldc1   $f22, 0x20($sp)
/* 1018 */ lw     $s0, 0x2C($sp)
/* 101C */ lw     $s1, 0x30($sp)
/* 1020 */ lw     $s2, 0x34($sp)
/* 1024 */ lw     $s3, 0x38($sp)
/* 1028 */ lw     $s4, 0x3C($sp)
/* 102C */ jr     $ra
/* 1030 */ addiu  $sp, $sp, 0xA8

# flips a bit for the side of the door the camera is on
glabel CFCageDoor_toggleSideBit
/* 1034 */ lui    $gp, 0x0
/* 1038 */ ori    $gp, $gp, 0x0
/* 103C */ nop
/* 1040 */ addiu  $sp, $sp, -0x20
/* 1044 */ sw     $ra, 0x1C($sp)
/* 1048 */ sw     $gp, 0x18($sp)
/* 104C */ or     $a2, $a1, $zero
/* 1050 */ lw     $t9, GOT_camGetActive($gp)
/* 1054 */ sw     $a0, 0x20($sp)
/* 1058 */ sw     $a2, 0x24($sp)
/* 105C */ jalr   $t9
/* 1060 */ nop
/* 1064 */ lw     $a0, 0x20($sp)
/* 1068 */ lwc1   $f6, 0xC($v0)
/* 106C */ lwc1   $f16, 0x14($v0)
/* 1070 */ lwc1   $f4, 0x0($a0)
/* 1074 */ lwc1   $f10, 0x4($a0)
/* 1078 */ lw     $gp, 0x18($sp)
/* 107C */ mul.s  $f8, $f4, $f6
/* 1080 */ lwc1   $f6, 0x8($a0)
/* 1084 */ lw     $a2, 0x24($sp)
/* 1088 */ mul.s  $f18, $f10, $f16
/* 108C */ mtc1   $zero, $f10
/* 1090 */ add.s  $f4, $f8, $f18
/* 1094 */ add.s  $f0, $f4, $f6
/* 1098 */ c.lt.s $f0, $f10
/* 109C */ nop
/* 10A0 */ bc1fl  .L10F8
/* 10A4 */ lh     $a0, 0x1A($a2)
/* 10A8 */ lh     $a0, 0x20($a2)
/* 10AC */ addiu  $at, $zero, -0x1
/* 10B0 */ beql   $a0, $at, .L1148
/* 10B4 */ lw     $ra, 0x1C($sp)
/* 10B8 */ lw     $t9, GOT_bitTableGet($gp)
/* 10BC */ sw     $a2, 0x24($sp)
/* 10C0 */ jalr   $t9
/* 10C4 */ nop
/* 10C8 */ lw     $a2, 0x24($sp)
/* 10CC */ lw     $gp, 0x18($sp)
/* 10D0 */ lbu    $v1, 0x1D($a2)
/* 10D4 */ lw     $t9, GOT_bitTableSet($gp)
/* 10D8 */ lh     $a0, 0x20($a2)
/* 10DC */ xor    $a1, $v0, $v1
/* 10E0 */ andi   $t7, $a1, 0xFF
/* 10E4 */ jalr   $t9
/* 10E8 */ or     $a1, $t7, $zero
/* 10EC */ b      .L1144
/* 10F0 */ lw     $gp, 0x18($sp)
/* 10F4 */ lh     $a0, 0x1A($a2)
.L10F8:
/* 10F8 */ addiu  $at, $zero, -0x1
/* 10FC */ beql   $a0, $at, .L1148
/* 1100 */ lw     $ra, 0x1C($sp)
/* 1104 */ lw     $t9, GOT_bitTableGet($gp)
/* 1108 */ sw     $a2, 0x24($sp)
/* 110C */ jalr   $t9
/* 1110 */ nop
/* 1114 */ lw     $a2, 0x24($sp)
/* 1118 */ lw     $gp, 0x18($sp)
/* 111C */ lh     $v1, 0x1C($a2)
/* 1120 */ lh     $a0, 0x1A($a2)
/* 1124 */ sra    $t9, $v1, 8
/* 1128 */ xor    $a1, $v0, $t9
/* 112C */ lw     $t9, GOT_bitTableSet($gp)
/* 1130 */ andi   $t1, $a1, 0xFF
/* 1134 */ or     $a1, $t1, $zero
/* 1138 */ jalr   $t9
/* 113C */ nop
/* 1140 */ lw     $gp, 0x18($sp)
.L1144:
/* 1144 */ lw     $ra, 0x1C($sp)
.L1148:
/* 1148 */ addiu  $sp, $sp, 0x20
/* 114C */ jr     $ra
/* 1150 */ nop
/* 1154 */ nop
/* 1158 */ nop
/* 115C */ nop

dll_rodata
jtbl_0:
    .gpword .L530
    .gpword .L604
    .gpword .L718
    .gpword .L9D4
    .gpword .L79C
    .gpword .LAA8
    .gpword .L51C
    .word 0x00000000
