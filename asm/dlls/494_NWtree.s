# DLL 494 (id 0x811D): NWtree (objects: NWtree, NWtreebridge, NWtreebridge2)
# text 0x610, rodata 0x0, data 0x0, bss 0x0
.include "dll.inc"

dll_header 7, 1, 0
dll_ctor   NWtree_ctor
dll_dtor   NWtree_dtor
dll_export NWtree_setup  # 0
dll_export NWtree_control  # 1
dll_export NWtree_update  # 2
dll_export NWtree_print  # 3
dll_export NWtree_free  # 4
dll_export NWtree_getModelFlags  # 5
dll_export NWtree_getStateSize  # 6
dll_header_end

dll_got
got_import func_80023A00, 0x10
got_import bitTableGet, 0x14
got_import objFindNearestInGroup, 0x18
got_import gDLL_animseq, 0x1C
got_import objDrawModel, 0x20
got_import objGetAttachPoint, 0x24
got_import gDLL_partfx, 0x28
dll_gp_relocs
    .word NWtree_setup
    .word NWtree_control
    .word NWtree_print
    .word NWtree_seqCallback
dll_data_relocs
dll_got_end

dll_text

glabel NWtree_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel NWtree_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel NWtree_setup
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
/* 0040 */ lw     $t9, GOT_func_80023A00($gp)
/* 0044 */ lw     $v1, 0xB8($a2)
/* 0048 */ sw     $a3, 0x2C($sp)
/* 004C */ sw     $a2, 0x28($sp)
/* 0050 */ or     $a0, $a2, $zero
/* 0054 */ addiu  $a1, $zero, 0x5A
/* 0058 */ jalr   $t9
/* 005C */ sw     $v1, 0x24($sp)
/* 0060 */ lw     $gp, 0x18($sp)
/* 0064 */ lw     $a2, 0x28($sp)
/* 0068 */ lw     $a3, 0x2C($sp)
/* 006C */ lw     $t6, GOT_text($gp)
/* 0070 */ lw     $v1, 0x24($sp)
/* 0074 */ addiu  $t6, $t6, %lo(NWtree_seqCallback)
/* 0078 */ sw     $t6, 0xBC($a2)
/* 007C */ lb     $t7, 0x18($a3)
/* 0080 */ sll    $t8, $t7, 8
/* 0084 */ sh     $t8, 0x0($a2)
/* 0088 */ lb     $t9, 0x19($a3)
/* 008C */ sh     $t9, 0x2($v1)
/* 0090 */ lh     $t0, 0x1E($a3)
/* 0094 */ sh     $t0, 0x0($v1)
/* 0098 */ lw     $t9, GOT_bitTableGet($gp)
/* 009C */ lh     $a0, 0x0($v1)
/* 00A0 */ jalr   $t9
/* 00A4 */ nop
/* 00A8 */ lw     $gp, 0x18($sp)
/* 00AC */ beqz   $v0, .LBC
/* 00B0 */ lw     $v1, 0x24($sp)
/* 00B4 */ addiu  $t1, $zero, 0x17C
/* 00B8 */ sh     $t1, 0x4($v1)
.LBC:
/* 00BC */ addiu  $t2, $zero, 0x4
/* 00C0 */ sb     $t2, 0x7($v1)
/* 00C4 */ lw     $ra, 0x1C($sp)
/* 00C8 */ addiu  $sp, $sp, 0x28
/* 00CC */ jr     $ra
/* 00D0 */ nop

# export 1
glabel NWtree_control
/* 00D4 */ lui    $gp, 0x0
/* 00D8 */ ori    $gp, $gp, 0x0
/* 00DC */ nop
/* 00E0 */ addiu  $sp, $sp, -0x30
/* 00E4 */ sw     $ra, 0x1C($sp)
/* 00E8 */ sw     $gp, 0x18($sp)
/* 00EC */ or     $a3, $a0, $zero
/* 00F0 */ lui    $at, 0x42C8
/* 00F4 */ mtc1   $at, $f4
/* 00F8 */ lw     $v1, 0xB8($a3)
/* 00FC */ addiu  $a0, $zero, 0x5
/* 0100 */ swc1   $f4, 0x28($sp)
/* 0104 */ lbu    $t6, 0x7($v1)
/* 0108 */ beql   $t6, $zero, .L150
/* 010C */ lbu    $t9, 0x6($v1)
/* 0110 */ lw     $t9, GOT_objFindNearestInGroup($gp)
/* 0114 */ or     $a1, $a3, $zero
/* 0118 */ addiu  $a2, $sp, 0x28
/* 011C */ jalr   $t9
/* 0120 */ sw     $v1, 0x2C($sp)
/* 0124 */ lw     $v1, 0x2C($sp)
/* 0128 */ lw     $gp, 0x18($sp)
/* 012C */ beqz   $v0, .L13C
/* 0130 */ sw     $v0, 0x8($v1)
/* 0134 */ b      .L1BC
/* 0138 */ sb     $zero, 0x7($v1)
.L13C:
/* 013C */ lbu    $t7, 0x7($v1)
/* 0140 */ addiu  $t8, $t7, -0x1
/* 0144 */ b      .L1BC
/* 0148 */ sb     $t8, 0x7($v1)
/* 014C */ lbu    $t9, 0x6($v1)
.L150:
/* 0150 */ bnel   $t9, $zero, .L1C0
/* 0154 */ lw     $ra, 0x1C($sp)
/* 0158 */ lh     $a1, 0x4($v1)
/* 015C */ beqz   $a1, .L194
/* 0160 */ nop
/* 0164 */ lw     $t0, GOT_gDLL_animseq($gp)
/* 0168 */ sw     $v1, 0x2C($sp)
/* 016C */ sw     $a3, 0x30($sp)
/* 0170 */ lw     $t0, 0x0($t0)
/* 0174 */ or     $a0, $a3, $zero
/* 0178 */ lw     $t1, 0x0($t0)
/* 017C */ lw     $t9, 0x54($t1)  # gDLL_animseq[20]
/* 0180 */ jalr   $t9
/* 0184 */ nop
/* 0188 */ lw     $gp, 0x18($sp)
/* 018C */ lw     $v1, 0x2C($sp)
/* 0190 */ lw     $a3, 0x30($sp)
.L194:
/* 0194 */ lw     $t2, GOT_gDLL_animseq($gp)
/* 0198 */ lh     $a0, 0x2($v1)
/* 019C */ or     $a1, $a3, $zero
/* 01A0 */ lw     $t2, 0x0($t2)
/* 01A4 */ addiu  $a2, $zero, -0x1
/* 01A8 */ lw     $t3, 0x0($t2)
/* 01AC */ lw     $t9, 0x48($t3)  # gDLL_animseq[17]
/* 01B0 */ jalr   $t9
/* 01B4 */ nop
/* 01B8 */ lw     $gp, 0x18($sp)
.L1BC:
/* 01BC */ lw     $ra, 0x1C($sp)
.L1C0:
/* 01C0 */ addiu  $sp, $sp, 0x30
/* 01C4 */ jr     $ra
/* 01C8 */ nop

# export 2
glabel NWtree_update
/* 01CC */ sw     $a0, 0x0($sp)
/* 01D0 */ jr     $ra
/* 01D4 */ nop

# export 3
glabel NWtree_print
/* 01D8 */ lui    $gp, 0x0
/* 01DC */ ori    $gp, $gp, 0x0
/* 01E0 */ nop
/* 01E4 */ addiu  $sp, $sp, -0x38
/* 01E8 */ sw     $ra, 0x24($sp)
/* 01EC */ sw     $gp, 0x20($sp)
/* 01F0 */ lb     $t6, 0x4F($sp)
/* 01F4 */ lw     $v0, 0xB8($a0)
/* 01F8 */ lw     $t7, 0x48($sp)
/* 01FC */ beqz   $t6, .L22C
/* 0200 */ lui    $at, 0x3F80
/* 0204 */ lw     $t9, GOT_objDrawModel($gp)
/* 0208 */ mtc1   $at, $f4
/* 020C */ sw     $t7, 0x10($sp)
/* 0210 */ sw     $v0, 0x34($sp)
/* 0214 */ sw     $a0, 0x38($sp)
/* 0218 */ jalr   $t9
/* 021C */ swc1   $f4, 0x14($sp)
/* 0220 */ lw     $gp, 0x20($sp)
/* 0224 */ lw     $v0, 0x34($sp)
/* 0228 */ lw     $a0, 0x38($sp)
.L22C:
/* 022C */ lw     $t8, 0x8($v0)
/* 0230 */ or     $a1, $zero, $zero
/* 0234 */ addiu  $a2, $sp, 0x30
/* 0238 */ beql   $t8, $zero, .L28C
/* 023C */ lw     $ra, 0x24($sp)
/* 0240 */ addiu  $t9, $sp, 0x28
/* 0244 */ sw     $t9, 0x10($sp)
/* 0248 */ lw     $t9, GOT_objGetAttachPoint($gp)
/* 024C */ addiu  $a3, $sp, 0x2C
/* 0250 */ sw     $zero, 0x14($sp)
/* 0254 */ jalr   $t9
/* 0258 */ sw     $v0, 0x34($sp)
/* 025C */ lw     $v0, 0x34($sp)
/* 0260 */ lwc1   $f6, 0x30($sp)
/* 0264 */ lw     $gp, 0x20($sp)
/* 0268 */ lw     $t0, 0x8($v0)
/* 026C */ swc1   $f6, 0xC($t0)
/* 0270 */ lwc1   $f8, 0x2C($sp)
/* 0274 */ lw     $t1, 0x8($v0)
/* 0278 */ swc1   $f8, 0x10($t1)
/* 027C */ lwc1   $f10, 0x28($sp)
/* 0280 */ lw     $t2, 0x8($v0)
/* 0284 */ swc1   $f10, 0x14($t2)
/* 0288 */ lw     $ra, 0x24($sp)
.L28C:
/* 028C */ addiu  $sp, $sp, 0x38
/* 0290 */ jr     $ra
/* 0294 */ nop

# export 4
glabel NWtree_free
/* 0298 */ sw     $a0, 0x0($sp)
/* 029C */ sw     $a1, 0x4($sp)
/* 02A0 */ jr     $ra
/* 02A4 */ nop

# export 5
glabel NWtree_getModelFlags
/* 02A8 */ sw     $a0, 0x0($sp)
/* 02AC */ or     $v0, $zero, $zero
/* 02B0 */ jr     $ra
/* 02B4 */ nop

# export 6
glabel NWtree_getStateSize
/* 02B8 */ sw     $a0, 0x0($sp)
/* 02BC */ sw     $a1, 0x4($sp)
/* 02C0 */ addiu  $v0, $zero, 0xC
/* 02C4 */ jr     $ra
/* 02C8 */ nop

# Events 1 to 3 emit snow and splinter particles, by kind of tree.
glabel NWtree_seqCallback
/* 02CC */ lui    $gp, 0x0
/* 02D0 */ ori    $gp, $gp, 0x0
/* 02D4 */ nop
/* 02D8 */ addiu  $sp, $sp, -0x48
/* 02DC */ sw     $s3, 0x2C($sp)
/* 02E0 */ sw     $s2, 0x28($sp)
/* 02E4 */ or     $s2, $a0, $zero
/* 02E8 */ or     $s3, $a2, $zero
/* 02EC */ sw     $ra, 0x44($sp)
/* 02F0 */ sw     $gp, 0x40($sp)
/* 02F4 */ sw     $s7, 0x3C($sp)
/* 02F8 */ sw     $s6, 0x38($sp)
/* 02FC */ sw     $s5, 0x34($sp)
/* 0300 */ sw     $s4, 0x30($sp)
/* 0304 */ sw     $s1, 0x24($sp)
/* 0308 */ sw     $s0, 0x20($sp)
/* 030C */ sw     $a1, 0x4C($sp)
/* 0310 */ lw     $s6, 0xB8($s2)
/* 0314 */ sb     $zero, 0x62($s3)
/* 0318 */ lbu    $t6, 0x6($s6)
/* 031C */ bnel   $t6, $zero, .L354
/* 0320 */ lbu    $v1, 0x98($s3)
/* 0324 */ lw     $t9, GOT_bitTableGet($gp)
/* 0328 */ lh     $a0, 0x0($s6)
/* 032C */ jalr   $t9
/* 0330 */ nop
/* 0334 */ beqz   $v0, .L348
/* 0338 */ lw     $gp, 0x40($sp)
/* 033C */ addiu  $t7, $zero, 0x1
/* 0340 */ b      .L350
/* 0344 */ sb     $t7, 0x6($s6)
.L348:
/* 0348 */ b      .L5DC
/* 034C */ addiu  $v0, $zero, 0x1
.L350:
/* 0350 */ lbu    $v1, 0x98($s3)
.L354:
/* 0354 */ or     $s4, $s3, $zero
/* 0358 */ addiu  $s7, $zero, 0x5D
/* 035C */ blez   $v1, .L5D8
/* 0360 */ addiu  $s5, $zero, 0x1
/* 0364 */ lw     $s1, GOT_gDLL_partfx($gp)
/* 0368 */ lbu    $v0, 0x8E($s4)
.L36C:
/* 036C */ addiu  $at, $zero, 0x2
/* 0370 */ addiu  $s0, $zero, 0xC8
/* 0374 */ beq    $v0, $s5, .L394
/* 0378 */ nop
/* 037C */ beq    $v0, $at, .L3DC
/* 0380 */ addiu  $at, $zero, 0x3
/* 0384 */ beql   $v0, $at, .L4DC
/* 0388 */ lh     $t2, 0x46($s2)
/* 038C */ b      .L5C8
/* 0390 */ addu   $v0, $v1, $s3
.L394:
/* 0394 */ lw     $t9, 0x0($s1)
/* 0398 */ addiu  $t8, $zero, -0x1
/* 039C */ sw     $t8, 0x10($sp)
/* 03A0 */ sw     $zero, 0x14($sp)
/* 03A4 */ lw     $t0, 0x0($t9)
/* 03A8 */ or     $a0, $s2, $zero
/* 03AC */ addiu  $a1, $zero, 0xCC
/* 03B0 */ lw     $t9, 0x8($t0)  # gDLL_partfx[1]
/* 03B4 */ or     $a2, $zero, $zero
/* 03B8 */ addiu  $a3, $zero, 0x1
/* 03BC */ jalr   $t9
/* 03C0 */ nop
/* 03C4 */ addiu  $s0, $s0, -0x1
/* 03C8 */ bnez   $s0, .L394
/* 03CC */ lw     $gp, 0x40($sp)
/* 03D0 */ lbu    $v1, 0x98($s3)
/* 03D4 */ b      .L5C8
/* 03D8 */ addu   $v0, $v1, $s3
.L3DC:
/* 03DC */ lh     $t1, 0x46($s2)
/* 03E0 */ addiu  $s0, $zero, 0x64
/* 03E4 */ bnel   $s7, $t1, .L438
/* 03E8 */ lh     $v0, 0x2($s6)
.L3EC:
/* 03EC */ lw     $t3, 0x0($s1)
/* 03F0 */ addiu  $t2, $zero, -0x1
/* 03F4 */ sw     $t2, 0x10($sp)
/* 03F8 */ sw     $zero, 0x14($sp)
/* 03FC */ lw     $t4, 0x0($t3)
/* 0400 */ or     $a0, $s2, $zero
/* 0404 */ addiu  $a1, $zero, 0xD3
/* 0408 */ lw     $t9, 0x8($t4)  # gDLL_partfx[1]
/* 040C */ or     $a2, $zero, $zero
/* 0410 */ addiu  $a3, $zero, 0x1
/* 0414 */ jalr   $t9
/* 0418 */ nop
/* 041C */ addiu  $s0, $s0, -0x1
/* 0420 */ bnez   $s0, .L3EC
/* 0424 */ lw     $gp, 0x40($sp)
/* 0428 */ lbu    $v1, 0x98($s3)
/* 042C */ b      .L5C8
/* 0430 */ addu   $v0, $v1, $s3
/* 0434 */ lh     $v0, 0x2($s6)
.L438:
/* 0438 */ bnez   $v0, .L488
/* 043C */ nop
.L440:
/* 0440 */ lw     $t6, 0x0($s1)
/* 0444 */ addiu  $t5, $zero, -0x1
/* 0448 */ sw     $t5, 0x10($sp)
/* 044C */ sw     $zero, 0x14($sp)
/* 0450 */ lw     $t7, 0x0($t6)
/* 0454 */ or     $a0, $s2, $zero
/* 0458 */ addiu  $a1, $zero, 0xCD
/* 045C */ lw     $t9, 0x8($t7)  # gDLL_partfx[1]
/* 0460 */ or     $a2, $zero, $zero
/* 0464 */ addiu  $a3, $zero, 0x1
/* 0468 */ jalr   $t9
/* 046C */ nop
/* 0470 */ addiu  $s0, $s0, -0x1
/* 0474 */ bnez   $s0, .L440
/* 0478 */ lw     $gp, 0x40($sp)
/* 047C */ lbu    $v1, 0x98($s3)
/* 0480 */ b      .L5C8
/* 0484 */ addu   $v0, $v1, $s3
.L488:
/* 0488 */ bne    $s5, $v0, .L4D0
/* 048C */ nop
.L490:
/* 0490 */ lw     $t0, 0x0($s1)
/* 0494 */ addiu  $t8, $zero, -0x1
/* 0498 */ sw     $t8, 0x10($sp)
/* 049C */ sw     $zero, 0x14($sp)
/* 04A0 */ lw     $t1, 0x0($t0)
/* 04A4 */ or     $a0, $s2, $zero
/* 04A8 */ addiu  $a1, $zero, 0xCF
/* 04AC */ lw     $t9, 0x8($t1)  # gDLL_partfx[1]
/* 04B0 */ or     $a2, $zero, $zero
/* 04B4 */ addiu  $a3, $zero, 0x1
/* 04B8 */ jalr   $t9
/* 04BC */ nop
/* 04C0 */ addiu  $s0, $s0, -0x1
/* 04C4 */ bnez   $s0, .L490
/* 04C8 */ lw     $gp, 0x40($sp)
/* 04CC */ lbu    $v1, 0x98($s3)
.L4D0:
/* 04D0 */ b      .L5C8
/* 04D4 */ addu   $v0, $v1, $s3
/* 04D8 */ lh     $t2, 0x46($s2)
.L4DC:
/* 04DC */ addiu  $s0, $zero, 0x5
/* 04E0 */ bnel   $s7, $t2, .L530
/* 04E4 */ lh     $v0, 0x2($s6)
.L4E8:
/* 04E8 */ lw     $t4, 0x0($s1)
/* 04EC */ addiu  $t3, $zero, -0x1
/* 04F0 */ sw     $t3, 0x10($sp)
/* 04F4 */ sw     $zero, 0x14($sp)
/* 04F8 */ lw     $t5, 0x0($t4)
/* 04FC */ or     $a0, $s2, $zero
/* 0500 */ addiu  $a1, $zero, 0xD4
/* 0504 */ lw     $t9, 0x8($t5)  # gDLL_partfx[1]
/* 0508 */ or     $a2, $zero, $zero
/* 050C */ addiu  $a3, $zero, 0x1
/* 0510 */ jalr   $t9
/* 0514 */ nop
/* 0518 */ addiu  $s0, $s0, -0x1
/* 051C */ bnez   $s0, .L4E8
/* 0520 */ lw     $gp, 0x40($sp)
/* 0524 */ b      .L5C4
/* 0528 */ lbu    $v1, 0x98($s3)
/* 052C */ lh     $v0, 0x2($s6)
.L530:
/* 0530 */ bnez   $v0, .L57C
/* 0534 */ nop
.L538:
/* 0538 */ lw     $t7, 0x0($s1)
/* 053C */ addiu  $t6, $zero, -0x1
/* 0540 */ sw     $t6, 0x10($sp)
/* 0544 */ sw     $zero, 0x14($sp)
/* 0548 */ lw     $t8, 0x0($t7)
/* 054C */ or     $a0, $s2, $zero
/* 0550 */ addiu  $a1, $zero, 0xCE
/* 0554 */ lw     $t9, 0x8($t8)  # gDLL_partfx[1]
/* 0558 */ or     $a2, $zero, $zero
/* 055C */ addiu  $a3, $zero, 0x1
/* 0560 */ jalr   $t9
/* 0564 */ nop
/* 0568 */ addiu  $s0, $s0, -0x1
/* 056C */ bnez   $s0, .L538
/* 0570 */ lw     $gp, 0x40($sp)
/* 0574 */ b      .L5C4
/* 0578 */ lbu    $v1, 0x98($s3)
.L57C:
/* 057C */ bnel   $s5, $v0, .L5C8
/* 0580 */ addu   $v0, $v1, $s3
.L584:
/* 0584 */ lw     $t1, 0x0($s1)
/* 0588 */ addiu  $t0, $zero, -0x1
/* 058C */ sw     $t0, 0x10($sp)
/* 0590 */ sw     $zero, 0x14($sp)
/* 0594 */ lw     $t2, 0x0($t1)
/* 0598 */ or     $a0, $s2, $zero
/* 059C */ addiu  $a1, $zero, 0xD0
/* 05A0 */ lw     $t9, 0x8($t2)  # gDLL_partfx[1]
/* 05A4 */ or     $a2, $zero, $zero
/* 05A8 */ addiu  $a3, $zero, 0x1
/* 05AC */ jalr   $t9
/* 05B0 */ nop
/* 05B4 */ addiu  $s0, $s0, -0x1
/* 05B8 */ bnez   $s0, .L584
/* 05BC */ lw     $gp, 0x40($sp)
/* 05C0 */ lbu    $v1, 0x98($s3)
.L5C4:
/* 05C4 */ addu   $v0, $v1, $s3
.L5C8:
/* 05C8 */ addiu  $s4, $s4, 0x1
/* 05CC */ sltu   $at, $s4, $v0
/* 05D0 */ bnel   $at, $zero, .L36C
/* 05D4 */ lbu    $v0, 0x8E($s4)
.L5D8:
/* 05D8 */ or     $v0, $zero, $zero
.L5DC:
/* 05DC */ lw     $ra, 0x44($sp)
/* 05E0 */ lw     $s0, 0x20($sp)
/* 05E4 */ lw     $s1, 0x24($sp)
/* 05E8 */ lw     $s2, 0x28($sp)
/* 05EC */ lw     $s3, 0x2C($sp)
/* 05F0 */ lw     $s4, 0x30($sp)
/* 05F4 */ lw     $s5, 0x34($sp)
/* 05F8 */ lw     $s6, 0x38($sp)
/* 05FC */ lw     $s7, 0x3C($sp)
/* 0600 */ jr     $ra
/* 0604 */ addiu  $sp, $sp, 0x48
/* 0608 */ nop
/* 060C */ nop
