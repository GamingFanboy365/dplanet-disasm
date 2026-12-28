# DLL 767 (id 0x822E): SPFruit (objects: SPFruit, SPMeat, SPRedMushroom, SPRedMaggot, SPMagic, SPFishingNet, SPLantern, SPTranslator ... (13))
# text 0x570, rodata 0x10, data 0x0, bss 0x0
.include "dll.inc"

dll_header 7, 1, 0
dll_ctor   SPFruit_ctor
dll_dtor   SPFruit_dtor
dll_export SPFruit_setup  # 0
dll_export SPFruit_control  # 1
dll_export SPFruit_update  # 2
dll_export SPFruit_print  # 3
dll_export SPFruit_free  # 4
dll_export SPFruit_getModelFlags  # 5
dll_export SPFruit_getStateSize  # 6
dll_header_end

dll_got
got_import objGetPlayer, 0x10
got_import objFindNearestInGroup, 0x14
got_import gDLL_animseq, 0x18
got_import joyMaskButtons, 0x1C
got_import D_8008C958, 0x20
got_import objAdvanceAnim, 0x24
got_import gDLL_partfx, 0x28
got_import objDrawModel, 0x2C
dll_gp_relocs
    .word SPFruit_setup
    .word SPFruit_control
    .word SPFruit_print
    .word SPFruit_seqCallback
    .word SPFruit_seqEnd
dll_data_relocs
dll_got_end

dll_text

glabel SPFruit_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel SPFruit_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel SPFruit_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ sw     $a2, 0x8($sp)
/* 0028 */ lhu    $t6, 0xB0($a0)
/* 002C */ lw     $t8, GOT_text($gp)
/* 0030 */ lw     $t5, 0x50($a0)
/* 0034 */ ori    $t7, $t6, 0x2000
/* 0038 */ addiu  $t8, $t8, %lo(SPFruit_seqCallback)
/* 003C */ sh     $t7, 0xB0($a0)
/* 0040 */ sw     $t8, 0xBC($a0)
/* 0044 */ lbu    $t9, 0x18($a1)
/* 0048 */ sb     $t9, 0xAD($a0)
/* 004C */ lbu    $t0, 0x1A($a1)
/* 0050 */ lb     $t4, 0xAD($a0)
/* 0054 */ sll    $t1, $t0, 8
/* 0058 */ sh     $t1, 0x0($a0)
/* 005C */ lbu    $t2, 0x1B($a1)
/* 0060 */ sll    $t3, $t2, 8
/* 0064 */ sh     $t3, 0x2($a0)
/* 0068 */ lb     $t6, 0x5D($t5)
/* 006C */ slt    $at, $t4, $t6
/* 0070 */ bnez   $at, .L7C
/* 0074 */ nop
/* 0078 */ sb     $zero, 0xAD($a0)
.L7C:
/* 007C */ jr     $ra
/* 0080 */ nop

# export 1
glabel SPFruit_control
/* 0084 */ lui    $gp, 0x0
/* 0088 */ ori    $gp, $gp, 0x0
/* 008C */ nop
/* 0090 */ addiu  $sp, $sp, -0x40
/* 0094 */ sw     $s1, 0x1C($sp)
/* 0098 */ or     $s1, $a0, $zero
/* 009C */ sw     $ra, 0x24($sp)
/* 00A0 */ sw     $gp, 0x20($sp)
/* 00A4 */ sw     $s0, 0x18($sp)
/* 00A8 */ lw     $t9, GOT_objGetPlayer($gp)
/* 00AC */ lw     $t6, 0x4C($s1)
/* 00B0 */ jalr   $t9
/* 00B4 */ sw     $t6, 0x34($sp)
/* 00B8 */ lw     $gp, 0x20($sp)
/* 00BC */ lw     $s0, 0xB8($s1)
/* 00C0 */ or     $a2, $v0, $zero
/* 00C4 */ lw     $at, GOT_ro($gp)
/* 00C8 */ lwc1   $f4, %lo(ro_0)($at)
/* 00CC */ swc1   $f4, 0x28($sp)
/* 00D0 */ lw     $t7, 0x0($s0)
/* 00D4 */ bnel   $t7, $zero, .L1A0
/* 00D8 */ lbu    $t4, 0xAF($s1)
/* 00DC */ lw     $t9, GOT_objFindNearestInGroup($gp)
/* 00E0 */ addiu  $a0, $zero, 0xA
/* 00E4 */ or     $a1, $s1, $zero
/* 00E8 */ jalr   $t9
/* 00EC */ addiu  $a2, $sp, 0x28
/* 00F0 */ lw     $gp, 0x20($sp)
/* 00F4 */ beqz   $v0, .L318
/* 00F8 */ sw     $v0, 0x0($s0)
/* 00FC */ lw     $t9, 0x68($v0)
/* 0100 */ lw     $t8, 0x34($sp)
/* 0104 */ or     $a0, $v0, $zero
/* 0108 */ lw     $t0, 0x0($t9)
/* 010C */ lbu    $a1, 0x19($t8)
/* 0110 */ lw     $t9, 0x28($t0)
/* 0114 */ jalr   $t9
/* 0118 */ nop
/* 011C */ beqz   $v0, .L14C
/* 0120 */ lw     $gp, 0x20($sp)
/* 0124 */ lw     $a0, 0x0($s0)
/* 0128 */ lw     $t1, 0x34($sp)
/* 012C */ lw     $t2, 0x68($a0)
/* 0130 */ lbu    $a1, 0x19($t1)
/* 0134 */ lw     $t3, 0x0($t2)
/* 0138 */ lw     $t9, 0x2C($t3)
/* 013C */ jalr   $t9
/* 0140 */ nop
/* 0144 */ beqz   $v0, .L170
/* 0148 */ lw     $gp, 0x20($sp)
.L14C:
/* 014C */ lh     $t4, 0x6($s1)
/* 0150 */ lhu    $t6, 0xB0($s1)
/* 0154 */ lbu    $t8, 0xAF($s1)
/* 0158 */ ori    $t5, $t4, 0x4000
/* 015C */ ori    $t7, $t6, 0x8000
/* 0160 */ ori    $t0, $t8, 0x8
/* 0164 */ sh     $t5, 0x6($s1)
/* 0168 */ sh     $t7, 0xB0($s1)
/* 016C */ sb     $t0, 0xAF($s1)
.L170:
/* 0170 */ lw     $a0, 0x0($s0)
/* 0174 */ lw     $t1, 0x34($sp)
/* 0178 */ lw     $t2, 0x68($a0)
/* 017C */ lbu    $a1, 0x19($t1)
/* 0180 */ lw     $t3, 0x0($t2)
/* 0184 */ lw     $t9, 0x3C($t3)
/* 0188 */ jalr   $t9
/* 018C */ nop
/* 0190 */ lw     $gp, 0x20($sp)
/* 0194 */ b      .L318
/* 0198 */ sh     $v0, 0x4($s0)
/* 019C */ lbu    $t4, 0xAF($s1)
.L1A0:
/* 01A0 */ andi   $t5, $t4, 0x1
/* 01A4 */ beqz   $t5, .L318
/* 01A8 */ nop
/* 01AC */ sw     $a2, 0x30($sp)
/* 01B0 */ lw     $t6, 0x68($a2)
/* 01B4 */ or     $a0, $a2, $zero
/* 01B8 */ lw     $t7, 0x0($t6)
/* 01BC */ lw     $t9, 0x54($t7)
/* 01C0 */ jalr   $t9
/* 01C4 */ nop
/* 01C8 */ sw     $v0, 0x3C($sp)
/* 01CC */ lw     $a0, 0x0($s0)
/* 01D0 */ lw     $t8, 0x34($sp)
/* 01D4 */ lw     $gp, 0x20($sp)
/* 01D8 */ lw     $t0, 0x68($a0)
/* 01DC */ lbu    $a1, 0x19($t8)
/* 01E0 */ lw     $t1, 0x0($t0)
/* 01E4 */ lw     $t9, 0x38($t1)
/* 01E8 */ jalr   $t9
/* 01EC */ nop
/* 01F0 */ sw     $v0, 0x38($sp)
/* 01F4 */ lw     $a0, 0x0($s0)
/* 01F8 */ lw     $t2, 0x34($sp)
/* 01FC */ lw     $gp, 0x20($sp)
/* 0200 */ lw     $t3, 0x68($a0)
/* 0204 */ lbu    $a1, 0x19($t2)
/* 0208 */ lw     $t4, 0x0($t3)
/* 020C */ lw     $t9, 0x40($t4)
/* 0210 */ jalr   $t9
/* 0214 */ nop
/* 0218 */ lw     $t5, 0x3C($sp)
/* 021C */ lw     $t6, 0x38($sp)
/* 0220 */ lw     $gp, 0x20($sp)
/* 0224 */ lw     $a2, 0x30($sp)
/* 0228 */ slt    $at, $t5, $t6
/* 022C */ bnel   $at, $zero, .L2A0
/* 0230 */ lh     $t3, 0x46($a2)
/* 0234 */ lh     $t7, 0x46($a2)
/* 0238 */ addiu  $at, $zero, 0x1F
/* 023C */ bne    $t7, $at, .L270
/* 0240 */ nop
/* 0244 */ lw     $t8, GOT_gDLL_animseq($gp)
/* 0248 */ or     $a0, $zero, $zero
/* 024C */ or     $a1, $s1, $zero
/* 0250 */ lw     $t8, 0x0($t8)
/* 0254 */ addiu  $a2, $zero, -0x1
/* 0258 */ lw     $t0, 0x0($t8)
/* 025C */ lw     $t9, 0x48($t0)  # gDLL_animseq[17]
/* 0260 */ jalr   $t9
/* 0264 */ nop
/* 0268 */ b      .L300
/* 026C */ lw     $gp, 0x20($sp)
.L270:
/* 0270 */ lw     $t1, GOT_gDLL_animseq($gp)
/* 0274 */ addiu  $a0, $zero, 0x2
/* 0278 */ or     $a1, $s1, $zero
/* 027C */ lw     $t1, 0x0($t1)
/* 0280 */ addiu  $a2, $zero, -0x1
/* 0284 */ lw     $t2, 0x0($t1)
/* 0288 */ lw     $t9, 0x48($t2)  # gDLL_animseq[17]
/* 028C */ jalr   $t9
/* 0290 */ nop
/* 0294 */ b      .L300
/* 0298 */ lw     $gp, 0x20($sp)
/* 029C */ lh     $t3, 0x46($a2)
.L2A0:
/* 02A0 */ addiu  $at, $zero, 0x1F
/* 02A4 */ bne    $t3, $at, .L2D8
/* 02A8 */ nop
/* 02AC */ lw     $t4, GOT_gDLL_animseq($gp)
/* 02B0 */ addiu  $a0, $zero, 0x1
/* 02B4 */ or     $a1, $s1, $zero
/* 02B8 */ lw     $t4, 0x0($t4)
/* 02BC */ addiu  $a2, $zero, -0x1
/* 02C0 */ lw     $t5, 0x0($t4)
/* 02C4 */ lw     $t9, 0x48($t5)  # gDLL_animseq[17]
/* 02C8 */ jalr   $t9
/* 02CC */ nop
/* 02D0 */ b      .L300
/* 02D4 */ lw     $gp, 0x20($sp)
.L2D8:
/* 02D8 */ lw     $t6, GOT_gDLL_animseq($gp)
/* 02DC */ addiu  $a0, $zero, 0x3
/* 02E0 */ or     $a1, $s1, $zero
/* 02E4 */ lw     $t6, 0x0($t6)
/* 02E8 */ addiu  $a2, $zero, -0x1
/* 02EC */ lw     $t7, 0x0($t6)
/* 02F0 */ lw     $t9, 0x48($t7)  # gDLL_animseq[17]
/* 02F4 */ jalr   $t9
/* 02F8 */ nop
/* 02FC */ lw     $gp, 0x20($sp)
.L300:
/* 0300 */ lw     $t9, GOT_joyMaskButtons($gp)
/* 0304 */ or     $a0, $zero, $zero
/* 0308 */ ori    $a1, $zero, 0x8000
/* 030C */ jalr   $t9
/* 0310 */ nop
/* 0314 */ lw     $gp, 0x20($sp)
.L318:
/* 0318 */ lw     $t9, GOT_objAdvanceAnim($gp)
/* 031C */ lw     $a2, GOT_D_8008C958($gp)
/* 0320 */ lui    $a1, 0x3BA3
/* 0324 */ ori    $a1, $a1, 0xD70A
/* 0328 */ or     $a0, $s1, $zero
/* 032C */ or     $a3, $zero, $zero
/* 0330 */ jalr   $t9
/* 0334 */ lw     $a2, 0x0($a2)
/* 0338 */ lw     $gp, 0x20($sp)
/* 033C */ lw     $ra, 0x24($sp)
/* 0340 */ lw     $s0, 0x18($sp)
/* 0344 */ lw     $s1, 0x1C($sp)
/* 0348 */ jr     $ra
/* 034C */ addiu  $sp, $sp, 0x40

# export 2
glabel SPFruit_update
/* 0350 */ sw     $a0, 0x0($sp)
/* 0354 */ jr     $ra
/* 0358 */ nop

# export 3
glabel SPFruit_print
/* 035C */ lui    $gp, 0x0
/* 0360 */ ori    $gp, $gp, 0x0
/* 0364 */ nop
/* 0368 */ addiu  $sp, $sp, -0x40
/* 036C */ sw     $ra, 0x24($sp)
/* 0370 */ sw     $gp, 0x20($sp)
/* 0374 */ sw     $a1, 0x44($sp)
/* 0378 */ sw     $a2, 0x48($sp)
/* 037C */ sw     $a3, 0x4C($sp)
/* 0380 */ lb     $t6, 0x57($sp)
/* 0384 */ beql   $t6, $zero, .L434
/* 0388 */ lw     $ra, 0x24($sp)
/* 038C */ lh     $t7, 0x46($a0)
/* 0390 */ addiu  $at, $zero, 0x462
/* 0394 */ bne    $t7, $at, .L404
/* 0398 */ nop
/* 039C */ lb     $t8, 0xAD($a0)
/* 03A0 */ addiu  $t9, $zero, 0x160
/* 03A4 */ addiu  $t1, $zero, 0xDF
/* 03A8 */ bnez   $t8, .L3C0
/* 03AC */ addiu  $t2, $zero, 0x12
/* 03B0 */ addiu  $t0, $zero, 0xF
/* 03B4 */ sh     $t9, 0x2C($sp)
/* 03B8 */ b      .L3C8
/* 03BC */ sh     $t0, 0x2A($sp)
.L3C0:
/* 03C0 */ sh     $t1, 0x2C($sp)
/* 03C4 */ sh     $t2, 0x2A($sp)
.L3C8:
/* 03C8 */ lw     $t4, GOT_gDLL_partfx($gp)
/* 03CC */ addiu  $t3, $zero, -0x1
/* 03D0 */ sw     $t3, 0x10($sp)
/* 03D4 */ lw     $t4, 0x0($t4)
/* 03D8 */ sw     $zero, 0x14($sp)
/* 03DC */ sw     $a0, 0x40($sp)
/* 03E0 */ lw     $t5, 0x0($t4)
/* 03E4 */ addiu  $a1, $zero, 0x136
/* 03E8 */ addiu  $a2, $sp, 0x28
/* 03EC */ lw     $t9, 0x8($t5)  # gDLL_partfx[1]
/* 03F0 */ addiu  $a3, $zero, 0x4
/* 03F4 */ jalr   $t9
/* 03F8 */ nop
/* 03FC */ lw     $gp, 0x20($sp)
/* 0400 */ lw     $a0, 0x40($sp)
.L404:
/* 0404 */ lw     $t9, GOT_objDrawModel($gp)
/* 0408 */ lui    $at, 0x3F80
/* 040C */ mtc1   $at, $f4
/* 0410 */ lw     $t6, 0x50($sp)
/* 0414 */ lw     $a1, 0x44($sp)
/* 0418 */ lw     $a2, 0x48($sp)
/* 041C */ lw     $a3, 0x4C($sp)
/* 0420 */ sw     $t6, 0x10($sp)
/* 0424 */ jalr   $t9
/* 0428 */ swc1   $f4, 0x14($sp)
/* 042C */ lw     $gp, 0x20($sp)
/* 0430 */ lw     $ra, 0x24($sp)
.L434:
/* 0434 */ addiu  $sp, $sp, 0x40
/* 0438 */ jr     $ra
/* 043C */ nop

# export 4
glabel SPFruit_free
/* 0440 */ sw     $a0, 0x0($sp)
/* 0444 */ sw     $a1, 0x4($sp)
/* 0448 */ jr     $ra
/* 044C */ nop

# export 5
glabel SPFruit_getModelFlags
/* 0450 */ lw     $v1, 0x4C($a0)
/* 0454 */ lbu    $v0, 0x18($v1)
/* 0458 */ sll    $t6, $v0, 11
/* 045C */ ori    $v0, $t6, 0x400
/* 0460 */ jr     $ra
/* 0464 */ nop

# export 6
glabel SPFruit_getStateSize
/* 0468 */ sw     $a0, 0x0($sp)
/* 046C */ sw     $a1, 0x4($sp)
/* 0470 */ addiu  $v0, $zero, 0x8
/* 0474 */ jr     $ra
/* 0478 */ nop

# only sets the function for the end of the sequence
glabel SPFruit_seqCallback
/* 047C */ lui    $gp, 0x0
/* 0480 */ ori    $gp, $gp, 0x0
/* 0484 */ nop
/* 0488 */ sw     $a0, 0x0($sp)
/* 048C */ sw     $a1, 0x4($sp)
/* 0490 */ sw     $a3, 0xC($sp)
/* 0494 */ lw     $t6, GOT_text($gp)
/* 0498 */ or     $v0, $zero, $zero
/* 049C */ addiu  $t6, $t6, %lo(SPFruit_seqEnd)
/* 04A0 */ sw     $t6, 0xF4($a2)
/* 04A4 */ jr     $ra
/* 04A8 */ nop

# hides the item if it is sold now and clears the shop's current item
glabel SPFruit_seqEnd
/* 04AC */ lui    $gp, 0x0
/* 04B0 */ ori    $gp, $gp, 0x0
/* 04B4 */ nop
/* 04B8 */ addiu  $sp, $sp, -0x28
/* 04BC */ sw     $a2, 0x30($sp)
/* 04C0 */ or     $a2, $a0, $zero
/* 04C4 */ sw     $ra, 0x1C($sp)
/* 04C8 */ sw     $gp, 0x18($sp)
/* 04CC */ sw     $a0, 0x28($sp)
/* 04D0 */ sw     $a1, 0x2C($sp)
/* 04D4 */ lw     $v1, 0xB8($a2)
/* 04D8 */ lw     $v0, 0x4C($a2)
/* 04DC */ lw     $a0, 0x0($v1)
/* 04E0 */ lbu    $a1, 0x19($v0)
/* 04E4 */ sw     $a2, 0x28($sp)
/* 04E8 */ sw     $v1, 0x24($sp)
/* 04EC */ lw     $t6, 0x68($a0)
/* 04F0 */ lw     $t7, 0x0($t6)
/* 04F4 */ lw     $t9, 0x2C($t7)
/* 04F8 */ jalr   $t9
/* 04FC */ nop
/* 0500 */ lw     $gp, 0x18($sp)
/* 0504 */ lw     $v1, 0x24($sp)
/* 0508 */ beqz   $v0, .L534
/* 050C */ lw     $a2, 0x28($sp)
/* 0510 */ lh     $t8, 0x6($a2)
/* 0514 */ lhu    $t1, 0xB0($a2)
/* 0518 */ lbu    $t3, 0xAF($a2)
/* 051C */ ori    $t0, $t8, 0x4000
/* 0520 */ ori    $t2, $t1, 0x8000
/* 0524 */ ori    $t4, $t3, 0x8
/* 0528 */ sh     $t0, 0x6($a2)
/* 052C */ sh     $t2, 0xB0($a2)
/* 0530 */ sb     $t4, 0xAF($a2)
.L534:
/* 0534 */ lw     $a0, 0x0($v1)
/* 0538 */ addiu  $a1, $zero, -0x1
/* 053C */ lw     $t5, 0x68($a0)
/* 0540 */ lw     $t6, 0x0($t5)
/* 0544 */ lw     $t9, 0x40($t6)
/* 0548 */ jalr   $t9
/* 054C */ nop
/* 0550 */ lw     $gp, 0x18($sp)
/* 0554 */ lw     $ra, 0x1C($sp)
/* 0558 */ addiu  $sp, $sp, 0x28
/* 055C */ jr     $ra
/* 0560 */ nop
/* 0564 */ nop
/* 0568 */ nop
/* 056C */ nop

dll_rodata
ro_0:
    .word 0x461C4000  # 10000f
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
