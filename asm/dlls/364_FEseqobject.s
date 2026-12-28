# DLL 364 (id 0x809B): FEseqobject (objects: FEseqobject)
# text 0x5E0, rodata 0x20, data 0x10, bss 0x0
.include "dll.inc"

dll_header 7, 1, 1
dll_ctor   FEseqobject_ctor
dll_dtor   FEseqobject_dtor
dll_export FEseqobject_setup  # 0
dll_export FEseqobject_control  # 1
dll_export FEseqobject_update  # 2
dll_export FEseqobject_print  # 3
dll_export FEseqobject_free  # 4
dll_export FEseqobject_getModelFlags  # 5
dll_export FEseqobject_getStateSize  # 6
dll_header_end

dll_got
got_import objAllocMessages, 0x10
got_import bitTableGet, 0x14
got_import gDLL_animseq, 0x18
got_import objDrawModel, 0x1C
got_import gDLL_partfx, 0x20
got_import bitTableSet, 0x24
got_import objPopMessage, 0x28
got_import objGetGroup, 0x2C
got_import objSendMessage, 0x30
dll_gp_relocs
    .word FEseqobject_setup
    .word FEseqobject_control
    .word FEseqobject_print
    .word FEseqobject_seqCallback
dll_data_relocs
dll_got_end

dll_text

glabel FEseqobject_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel FEseqobject_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel FEseqobject_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x20
/* 0028 */ sw     $ra, 0x1C($sp)
/* 002C */ sw     $gp, 0x18($sp)
/* 0030 */ sw     $a1, 0x24($sp)
/* 0034 */ sw     $a2, 0x28($sp)
/* 0038 */ lw     $t6, GOT_text($gp)
/* 003C */ sh     $zero, 0x0($a0)
/* 0040 */ addiu  $a1, $zero, 0xA
/* 0044 */ addiu  $t6, $t6, %lo(FEseqobject_seqCallback)
/* 0048 */ sw     $t6, 0xBC($a0)
/* 004C */ lw     $t9, GOT_objAllocMessages($gp)
/* 0050 */ jalr   $t9
/* 0054 */ nop
/* 0058 */ lw     $gp, 0x18($sp)
/* 005C */ lw     $ra, 0x1C($sp)
/* 0060 */ addiu  $sp, $sp, 0x20
/* 0064 */ jr     $ra
/* 0068 */ nop

# export 1
glabel FEseqobject_control
/* 006C */ lui    $gp, 0x0
/* 0070 */ ori    $gp, $gp, 0x0
/* 0074 */ nop
/* 0078 */ addiu  $sp, $sp, -0x20
/* 007C */ sw     $ra, 0x1C($sp)
/* 0080 */ sw     $gp, 0x18($sp)
/* 0084 */ sw     $a0, 0x20($sp)
/* 0088 */ lw     $t7, 0x20($sp)
/* 008C */ addiu  $t6, $zero, 0x2000
/* 0090 */ addiu  $a0, $zero, 0x75
/* 0094 */ sh     $t6, 0x0($t7)
/* 0098 */ lw     $t9, GOT_bitTableGet($gp)
/* 009C */ jalr   $t9
/* 00A0 */ nop
/* 00A4 */ bnez   $v0, .LD4
/* 00A8 */ lw     $gp, 0x18($sp)
/* 00AC */ lw     $t8, GOT_gDLL_animseq($gp)
/* 00B0 */ or     $a0, $zero, $zero
/* 00B4 */ lw     $a1, 0x20($sp)
/* 00B8 */ lw     $t8, 0x0($t8)
/* 00BC */ addiu  $a2, $zero, -0x1
/* 00C0 */ lw     $t9, 0x0($t8)
/* 00C4 */ lw     $t9, 0x48($t9)  # gDLL_animseq[17]
/* 00C8 */ jalr   $t9
/* 00CC */ nop
/* 00D0 */ lw     $gp, 0x18($sp)
.LD4:
/* 00D4 */ lw     $ra, 0x1C($sp)
/* 00D8 */ addiu  $sp, $sp, 0x20
/* 00DC */ jr     $ra
/* 00E0 */ nop

# export 2
glabel FEseqobject_update
/* 00E4 */ sw     $a0, 0x0($sp)
/* 00E8 */ jr     $ra
/* 00EC */ nop

# export 3
glabel FEseqobject_print
/* 00F0 */ lui    $gp, 0x0
/* 00F4 */ ori    $gp, $gp, 0x0
/* 00F8 */ nop
/* 00FC */ addiu  $sp, $sp, -0x28
/* 0100 */ sw     $ra, 0x24($sp)
/* 0104 */ sw     $gp, 0x20($sp)
/* 0108 */ lb     $t6, 0x3F($sp)
/* 010C */ lw     $t7, 0x38($sp)
/* 0110 */ lui    $at, 0x3F80
/* 0114 */ beql   $t6, $zero, .L138
/* 0118 */ lw     $ra, 0x24($sp)
/* 011C */ lw     $t9, GOT_objDrawModel($gp)
/* 0120 */ mtc1   $at, $f18
/* 0124 */ sw     $t7, 0x10($sp)
/* 0128 */ jalr   $t9
/* 012C */ swc1   $f18, 0x14($sp)
/* 0130 */ lw     $gp, 0x20($sp)
/* 0134 */ lw     $ra, 0x24($sp)
.L138:
/* 0138 */ addiu  $sp, $sp, 0x28
/* 013C */ jr     $ra
/* 0140 */ nop

# export 4
glabel FEseqobject_free
/* 0144 */ sw     $a0, 0x0($sp)
/* 0148 */ sw     $a1, 0x4($sp)
/* 014C */ jr     $ra
/* 0150 */ nop

# export 5
glabel FEseqobject_getModelFlags
/* 0154 */ sw     $a0, 0x0($sp)
/* 0158 */ or     $v0, $zero, $zero
/* 015C */ jr     $ra
/* 0160 */ nop

# export 6
glabel FEseqobject_getStateSize
/* 0164 */ sw     $a0, 0x0($sp)
/* 0168 */ sw     $a1, 0x4($sp)
/* 016C */ addiu  $v0, $zero, 0x1
/* 0170 */ jr     $ra
/* 0174 */ nop

# sets bit 0x75, particles, and passes messages on to the SB_ShipHead
glabel FEseqobject_seqCallback
/* 0178 */ lui    $gp, 0x0
/* 017C */ ori    $gp, $gp, 0x0
/* 0180 */ nop
/* 0184 */ addiu  $sp, $sp, -0x88
/* 0188 */ sw     $s6, 0x3C($sp)
/* 018C */ sw     $s5, 0x38($sp)
/* 0190 */ or     $s5, $a0, $zero
/* 0194 */ or     $s6, $a2, $zero
/* 0198 */ sw     $ra, 0x44($sp)
/* 019C */ sw     $gp, 0x40($sp)
/* 01A0 */ sw     $s4, 0x34($sp)
/* 01A4 */ sw     $s3, 0x30($sp)
/* 01A8 */ sw     $s2, 0x2C($sp)
/* 01AC */ sw     $s1, 0x28($sp)
/* 01B0 */ sw     $s0, 0x24($sp)
/* 01B4 */ sdc1   $f20, 0x18($sp)
/* 01B8 */ sw     $a1, 0x8C($sp)
/* 01BC */ sw     $a3, 0x94($sp)
/* 01C0 */ lbu    $t6, 0x98($s6)
/* 01C4 */ or     $s2, $zero, $zero
/* 01C8 */ or     $s0, $zero, $zero
/* 01CC */ blez   $t6, .L39C
/* 01D0 */ or     $s4, $s6, $zero
/* 01D4 */ mtc1   $zero, $f20
/* 01D8 */ lw     $s3, GOT_gDLL_partfx($gp)
/* 01DC */ addiu  $s1, $sp, 0x54
/* 01E0 */ lui    $at, 0x3F80
.L1E4:
/* 01E4 */ mtc1   $at, $f4
/* 01E8 */ swc1   $f20, 0x60($sp)
/* 01EC */ swc1   $f20, 0x64($sp)
/* 01F0 */ swc1   $f20, 0x68($sp)
/* 01F4 */ sh     $zero, 0x56($sp)
/* 01F8 */ sh     $zero, 0x54($sp)
/* 01FC */ sh     $zero, 0x58($sp)
/* 0200 */ swc1   $f4, 0x5C($sp)
/* 0204 */ lbu    $t7, 0x8E($s4)
/* 0208 */ addiu  $t8, $t7, -0x1
/* 020C */ sltiu  $at, $t8, 0x6
/* 0210 */ beql   $at, $zero, .L388
/* 0214 */ lbu    $t0, 0x98($s6)
/* 0218 */ lw     $at, GOT_ro($gp)
/* 021C */ sll    $t8, $t8, 2
/* 0220 */ addu   $at, $at, $t8
/* 0224 */ lw     $t8, %lo(jtbl_0)($at)
/* 0228 */ addu   $t8, $t8, $gp
/* 022C */ jr     $t8
/* 0230 */ nop
.L234:
/* 0234 */ lw     $t9, GOT_bitTableSet($gp)
/* 0238 */ addiu  $a0, $zero, 0x75
/* 023C */ addiu  $a1, $zero, 0x1
/* 0240 */ jalr   $t9
/* 0244 */ nop
/* 0248 */ b      .L384
/* 024C */ lw     $gp, 0x40($sp)
.L250:
/* 0250 */ lw     $t0, 0x0($s3)
/* 0254 */ addiu  $t9, $zero, -0x1
/* 0258 */ sw     $t9, 0x10($sp)
/* 025C */ sw     $zero, 0x14($sp)
/* 0260 */ lw     $t1, 0x0($t0)
/* 0264 */ or     $a0, $s5, $zero
/* 0268 */ addiu  $a1, $zero, 0x85
/* 026C */ lw     $t9, 0x8($t1)  # gDLL_partfx[1]
/* 0270 */ or     $a2, $s1, $zero
/* 0274 */ addiu  $a3, $zero, 0x1
/* 0278 */ jalr   $t9
/* 027C */ nop
/* 0280 */ b      .L384
/* 0284 */ lw     $gp, 0x40($sp)
.L288:
/* 0288 */ lw     $t4, 0x0($s3)
/* 028C */ addiu  $t2, $zero, 0x1
/* 0290 */ addiu  $t3, $zero, -0x1
/* 0294 */ sh     $t2, 0x58($sp)
/* 0298 */ sw     $t3, 0x10($sp)
/* 029C */ sw     $zero, 0x14($sp)
/* 02A0 */ lw     $t5, 0x0($t4)
/* 02A4 */ or     $a0, $s5, $zero
/* 02A8 */ addiu  $a1, $zero, 0x85
/* 02AC */ lw     $t9, 0x8($t5)  # gDLL_partfx[1]
/* 02B0 */ or     $a2, $s1, $zero
/* 02B4 */ addiu  $a3, $zero, 0x1
/* 02B8 */ jalr   $t9
/* 02BC */ nop
/* 02C0 */ b      .L384
/* 02C4 */ lw     $gp, 0x40($sp)
.L2C8:
/* 02C8 */ lw     $t8, 0x0($s3)
/* 02CC */ addiu  $t6, $zero, 0x2
/* 02D0 */ addiu  $t7, $zero, -0x1
/* 02D4 */ sh     $t6, 0x58($sp)
/* 02D8 */ sw     $t7, 0x10($sp)
/* 02DC */ sw     $zero, 0x14($sp)
/* 02E0 */ lw     $t0, 0x0($t8)
/* 02E4 */ or     $a0, $s5, $zero
/* 02E8 */ addiu  $a1, $zero, 0x85
/* 02EC */ lw     $t9, 0x8($t0)  # gDLL_partfx[1]
/* 02F0 */ or     $a2, $s1, $zero
/* 02F4 */ addiu  $a3, $zero, 0x1
/* 02F8 */ jalr   $t9
/* 02FC */ nop
/* 0300 */ b      .L384
/* 0304 */ lw     $gp, 0x40($sp)
.L308:
/* 0308 */ lw     $t3, 0x0($s3)
/* 030C */ addiu  $t1, $zero, 0x3
/* 0310 */ addiu  $t2, $zero, -0x1
/* 0314 */ sh     $t1, 0x58($sp)
/* 0318 */ sw     $t2, 0x10($sp)
/* 031C */ sw     $zero, 0x14($sp)
/* 0320 */ lw     $t4, 0x0($t3)
/* 0324 */ or     $a0, $s5, $zero
/* 0328 */ addiu  $a1, $zero, 0x85
/* 032C */ lw     $t9, 0x8($t4)  # gDLL_partfx[1]
/* 0330 */ or     $a2, $s1, $zero
/* 0334 */ addiu  $a3, $zero, 0x1
/* 0338 */ jalr   $t9
/* 033C */ nop
/* 0340 */ b      .L384
/* 0344 */ lw     $gp, 0x40($sp)
.L348:
/* 0348 */ lw     $t7, 0x0($s3)
/* 034C */ addiu  $t5, $zero, 0x4
/* 0350 */ addiu  $t6, $zero, -0x1
/* 0354 */ sh     $t5, 0x58($sp)
/* 0358 */ sw     $t6, 0x10($sp)
/* 035C */ sw     $zero, 0x14($sp)
/* 0360 */ lw     $t8, 0x0($t7)
/* 0364 */ or     $a0, $s5, $zero
/* 0368 */ addiu  $a1, $zero, 0x85
/* 036C */ lw     $t9, 0x8($t8)  # gDLL_partfx[1]
/* 0370 */ or     $a2, $s1, $zero
/* 0374 */ addiu  $a3, $zero, 0x1
/* 0378 */ jalr   $t9
/* 037C */ nop
/* 0380 */ lw     $gp, 0x40($sp)
.L384:
/* 0384 */ lbu    $t0, 0x98($s6)
.L388:
/* 0388 */ addiu  $s0, $s0, 0x1
/* 038C */ addiu  $s4, $s4, 0x1
/* 0390 */ slt    $at, $s0, $t0
/* 0394 */ bnel   $at, $zero, .L1E4
/* 0398 */ lui    $at, 0x3F80
.L39C:
/* 039C */ lw     $t9, GOT_objPopMessage($gp)
/* 03A0 */ or     $a0, $s5, $zero
/* 03A4 */ addiu  $a1, $sp, 0x7C
/* 03A8 */ addiu  $a2, $sp, 0x84
/* 03AC */ jalr   $t9
/* 03B0 */ addiu  $a3, $sp, 0x78
/* 03B4 */ beqz   $v0, .L5A4
/* 03B8 */ lw     $gp, 0x40($sp)
/* 03BC */ lui    $s4, 0xF
/* 03C0 */ ori    $s4, $s4, 0xB
/* 03C4 */ addiu  $s3, $sp, 0x6C
/* 03C8 */ addiu  $s1, $zero, 0xF7
.L3CC:
/* 03CC */ lbu    $t1, 0x9D($s6)
/* 03D0 */ lw     $v0, 0x7C($sp)
/* 03D4 */ andi   $t2, $t1, 0x80
/* 03D8 */ bnez   $t2, .L584
/* 03DC */ nop
/* 03E0 */ beq    $v0, $s4, .L408
/* 03E4 */ lui    $at, 0xF
/* 03E8 */ ori    $at, $at, 0xC
/* 03EC */ beq    $v0, $at, .L488
/* 03F0 */ lui    $at, 0xF
/* 03F4 */ ori    $at, $at, 0xD
/* 03F8 */ beq    $v0, $at, .L508
/* 03FC */ nop
/* 0400 */ b      .L584
/* 0404 */ nop
.L408:
/* 0408 */ lw     $t9, GOT_objGetGroup($gp)
/* 040C */ addiu  $a0, $zero, 0x4
/* 0410 */ or     $a1, $s3, $zero
/* 0414 */ jalr   $t9
/* 0418 */ or     $s0, $zero, $zero
/* 041C */ lw     $t3, 0x6C($sp)
/* 0420 */ lui    $a1, 0x13
/* 0424 */ lw     $gp, 0x40($sp)
/* 0428 */ blez   $t3, .L464
/* 042C */ ori    $a1, $a1, 0x1
/* 0430 */ sll    $t4, $s0, 2
.L434:
/* 0434 */ addu   $t5, $v0, $t4
/* 0438 */ lw     $v1, 0x0($t5)
/* 043C */ lw     $t7, 0x6C($sp)
/* 0440 */ lh     $t6, 0x46($v1)
/* 0444 */ bnel   $s1, $t6, .L458
/* 0448 */ addiu  $s0, $s0, 0x1
/* 044C */ or     $s2, $v1, $zero
/* 0450 */ lw     $s0, 0x6C($sp)
/* 0454 */ addiu  $s0, $s0, 0x1
.L458:
/* 0458 */ slt    $at, $s0, $t7
/* 045C */ bnel   $at, $zero, .L434
/* 0460 */ sll    $t4, $s0, 2
.L464:
/* 0464 */ beqz   $s2, .L584
/* 0468 */ nop
/* 046C */ lw     $t9, GOT_objSendMessage($gp)
/* 0470 */ or     $a0, $s2, $zero
/* 0474 */ or     $a2, $s5, $zero
/* 0478 */ jalr   $t9
/* 047C */ or     $a3, $zero, $zero
/* 0480 */ b      .L584
/* 0484 */ lw     $gp, 0x40($sp)
.L488:
/* 0488 */ lw     $t9, GOT_objGetGroup($gp)
/* 048C */ addiu  $a0, $zero, 0x4
/* 0490 */ or     $a1, $s3, $zero
/* 0494 */ jalr   $t9
/* 0498 */ or     $s0, $zero, $zero
/* 049C */ lw     $t8, 0x6C($sp)
/* 04A0 */ lui    $a1, 0x13
/* 04A4 */ lw     $gp, 0x40($sp)
/* 04A8 */ blez   $t8, .L4E4
/* 04AC */ ori    $a1, $a1, 0x2
/* 04B0 */ sll    $t9, $s0, 2
.L4B4:
/* 04B4 */ addu   $t0, $v0, $t9
/* 04B8 */ lw     $v1, 0x0($t0)
/* 04BC */ lw     $t2, 0x6C($sp)
/* 04C0 */ lh     $t1, 0x46($v1)
/* 04C4 */ bnel   $s1, $t1, .L4D8
/* 04C8 */ addiu  $s0, $s0, 0x1
/* 04CC */ or     $s2, $v1, $zero
/* 04D0 */ lw     $s0, 0x6C($sp)
/* 04D4 */ addiu  $s0, $s0, 0x1
.L4D8:
/* 04D8 */ slt    $at, $s0, $t2
/* 04DC */ bnel   $at, $zero, .L4B4
/* 04E0 */ sll    $t9, $s0, 2
.L4E4:
/* 04E4 */ beqz   $s2, .L584
/* 04E8 */ nop
/* 04EC */ lw     $t9, GOT_objSendMessage($gp)
/* 04F0 */ or     $a0, $s2, $zero
/* 04F4 */ or     $a2, $s5, $zero
/* 04F8 */ jalr   $t9
/* 04FC */ or     $a3, $zero, $zero
/* 0500 */ b      .L584
/* 0504 */ lw     $gp, 0x40($sp)
.L508:
/* 0508 */ lw     $t9, GOT_objGetGroup($gp)
/* 050C */ addiu  $a0, $zero, 0x4
/* 0510 */ or     $a1, $s3, $zero
/* 0514 */ jalr   $t9
/* 0518 */ or     $s0, $zero, $zero
/* 051C */ lw     $t3, 0x6C($sp)
/* 0520 */ lui    $a1, 0x13
/* 0524 */ lw     $gp, 0x40($sp)
/* 0528 */ blez   $t3, .L564
/* 052C */ ori    $a1, $a1, 0x3
/* 0530 */ sll    $t4, $s0, 2
.L534:
/* 0534 */ addu   $t5, $v0, $t4
/* 0538 */ lw     $v1, 0x0($t5)
/* 053C */ lw     $t7, 0x6C($sp)
/* 0540 */ lh     $t6, 0x46($v1)
/* 0544 */ bnel   $s1, $t6, .L558
/* 0548 */ addiu  $s0, $s0, 0x1
/* 054C */ or     $s2, $v1, $zero
/* 0550 */ lw     $s0, 0x6C($sp)
/* 0554 */ addiu  $s0, $s0, 0x1
.L558:
/* 0558 */ slt    $at, $s0, $t7
/* 055C */ bnel   $at, $zero, .L534
/* 0560 */ sll    $t4, $s0, 2
.L564:
/* 0564 */ beqz   $s2, .L584
/* 0568 */ nop
/* 056C */ lw     $t9, GOT_objSendMessage($gp)
/* 0570 */ or     $a0, $s2, $zero
/* 0574 */ or     $a2, $s5, $zero
/* 0578 */ jalr   $t9
/* 057C */ or     $a3, $zero, $zero
/* 0580 */ lw     $gp, 0x40($sp)
.L584:
/* 0584 */ lw     $t9, GOT_objPopMessage($gp)
/* 0588 */ or     $a0, $s5, $zero
/* 058C */ addiu  $a1, $sp, 0x7C
/* 0590 */ addiu  $a2, $sp, 0x84
/* 0594 */ jalr   $t9
/* 0598 */ addiu  $a3, $sp, 0x78
/* 059C */ bnez   $v0, .L3CC
/* 05A0 */ lw     $gp, 0x40($sp)
.L5A4:
/* 05A4 */ sb     $zero, 0x62($s6)
/* 05A8 */ or     $v0, $zero, $zero
/* 05AC */ lw     $ra, 0x44($sp)
/* 05B0 */ ldc1   $f20, 0x18($sp)
/* 05B4 */ lw     $s0, 0x24($sp)
/* 05B8 */ lw     $s1, 0x28($sp)
/* 05BC */ lw     $s2, 0x2C($sp)
/* 05C0 */ lw     $s3, 0x30($sp)
/* 05C4 */ lw     $s4, 0x34($sp)
/* 05C8 */ lw     $s5, 0x38($sp)
/* 05CC */ lw     $s6, 0x3C($sp)
/* 05D0 */ jr     $ra
/* 05D4 */ addiu  $sp, $sp, 0x88
/* 05D8 */ nop
/* 05DC */ nop

dll_rodata
jtbl_0:
    .gpword .L234
    .gpword .L250
    .gpword .L288
    .gpword .L2C8
    .gpword .L308
    .gpword .L348
    .word 0x00000000
    .word 0x00000000

dll_data
data_0:
    .word 0x00000000
    .word 0x0019FFFF
    .word 0x80000000
    .word 0x00190000
