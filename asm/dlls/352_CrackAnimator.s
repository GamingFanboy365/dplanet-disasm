# DLL 352 (id 0x808F): CrackAnimator (objects: CrackAnimator)
# text 0x1540, rodata 0x20, data 0x10, bss 0x0
.include "dll.inc"

dll_header 7, 1, 1
dll_ctor   CrackAnimator_ctor
dll_dtor   CrackAnimator_dtor
dll_export CrackAnimator_setup  # 0
dll_export CrackAnimator_control  # 1
dll_export CrackAnimator_update  # 2
dll_export CrackAnimator_print  # 3
dll_export CrackAnimator_free  # 4
dll_export CrackAnimator_getModelFlags  # 5
dll_export CrackAnimator_getStateSize  # 6
dll_header_end

dll_got
got_import mathRnd, 0x10
got_import bitTableSet, 0x14
got_import blockCountVertices, 0x18
got_import mmAlloc, 0x1C
got_import queueReadFilePart, 0x20
got_import envFxActionStart, 0x24
got_import objAddToGroup, 0x28
got_import trackFindBlock, 0x2C
got_import trackGetBlockByIndex, 0x30
got_import bitTableGet, 0x34
got_import objSendMessageToAll, 0x38
got_import D_8008C958, 0x3C
got_import gDLL_partfx, 0x40
got_import gDLL_newlfx, 0x44
got_import mmFree, 0x48
got_import D_80092A74, 0x4C
got_import func_8001647C, 0x50
got_import sinCosF_B, 0x54
got_import sinCosF_A, 0x58
got_import objGetPlayer, 0x5C
got_import gDLL_amsfx, 0x60
got_import objSendMessage, 0x64
dll_gp_relocs
    .word CrackAnimator_setup
    .word CrackAnimator_control
    .word CrackAnimator_free
    .word CrackAnimator_measure
    .word CrackAnimator_checkPlayer
dll_data_relocs
dll_got_end

dll_text

glabel CrackAnimator_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel CrackAnimator_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel CrackAnimator_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x20
/* 0028 */ mtc1   $zero, $f0
/* 002C */ sw     $ra, 0x1C($sp)
/* 0030 */ sw     $gp, 0x18($sp)
/* 0034 */ sw     $s0, 0x14($sp)
/* 0038 */ sw     $a0, 0x20($sp)
/* 003C */ sw     $a1, 0x24($sp)
/* 0040 */ sw     $a2, 0x28($sp)
/* 0044 */ lw     $t6, 0x20($sp)
/* 0048 */ lui    $at, 0xC248
/* 004C */ mtc1   $at, $f4
/* 0050 */ lw     $s0, 0xB8($t6)
/* 0054 */ addiu  $t7, $zero, 0x1
/* 0058 */ addiu  $t0, $zero, 0x28
/* 005C */ sb     $t7, 0x35($s0)
/* 0060 */ swc1   $f0, 0x10($s0)
/* 0064 */ swc1   $f0, 0x18($s0)
/* 0068 */ swc1   $f0, 0x14($s0)
/* 006C */ swc1   $f0, 0x1C($s0)
/* 0070 */ swc1   $f4, 0x20($s0)
/* 0074 */ sh     $zero, 0x38($s0)
/* 0078 */ lw     $t8, 0x24($sp)
/* 007C */ addiu  $t1, $zero, 0x9
/* 0080 */ addiu  $a0, $zero, 0x1
/* 0084 */ lh     $t9, 0x1E($t8)
/* 0088 */ sh     $t0, 0x3C($s0)
/* 008C */ sh     $t1, 0x3E($s0)
/* 0090 */ sh     $t9, 0x3A($s0)
/* 0094 */ lw     $t9, GOT_mathRnd($gp)
/* 0098 */ addiu  $a1, $zero, 0x5
/* 009C */ jalr   $t9
/* 00A0 */ nop
/* 00A4 */ mtc1   $v0, $f6
/* 00A8 */ lui    $at, 0x4020
/* 00AC */ mtc1   $at, $f10
/* 00B0 */ cvt.s.w $f8, $f6
/* 00B4 */ lw     $gp, 0x18($sp)
/* 00B8 */ mtc1   $zero, $f0
/* 00BC */ addiu  $a0, $zero, 0x1
/* 00C0 */ addiu  $a1, $zero, 0x5
/* 00C4 */ swc1   $f0, 0x28($s0)
/* 00C8 */ mul.s  $f16, $f8, $f10
/* 00CC */ swc1   $f16, 0x24($s0)
/* 00D0 */ lw     $t9, GOT_mathRnd($gp)
/* 00D4 */ jalr   $t9
/* 00D8 */ nop
/* 00DC */ mtc1   $v0, $f18
/* 00E0 */ lui    $at, 0x4020
/* 00E4 */ mtc1   $at, $f6
/* 00E8 */ cvt.s.w $f4, $f18
/* 00EC */ mtc1   $zero, $f0
/* 00F0 */ lw     $gp, 0x18($sp)
/* 00F4 */ swc1   $f0, 0x30($s0)
/* 00F8 */ mul.s  $f8, $f4, $f6
/* 00FC */ swc1   $f8, 0x2C($s0)
/* 0100 */ lw     $t2, 0x24($sp)
/* 0104 */ lb     $t3, 0x19($t2)
/* 0108 */ sh     $t3, 0x40($s0)
/* 010C */ lh     $v1, 0x40($s0)
/* 0110 */ beqz   $v1, .L134
/* 0114 */ nop
/* 0118 */ lw     $t9, GOT_bitTableSet($gp)
/* 011C */ addiu  $a0, $zero, 0x1C9
/* 0120 */ or     $a1, $zero, $zero
/* 0124 */ jalr   $t9
/* 0128 */ nop
/* 012C */ lw     $gp, 0x18($sp)
/* 0130 */ lh     $v1, 0x40($s0)
.L134:
/* 0134 */ beqz   $v1, .L154
/* 0138 */ nop
/* 013C */ lw     $t9, GOT_bitTableSet($gp)
/* 0140 */ addiu  $a0, $zero, 0x1CB
/* 0144 */ or     $a1, $zero, $zero
/* 0148 */ jalr   $t9
/* 014C */ nop
/* 0150 */ lw     $gp, 0x18($sp)
.L154:
/* 0154 */ lw     $t9, GOT_blockCountVertices($gp)
/* 0158 */ lw     $a0, 0x20($sp)
/* 015C */ lbu    $a1, 0x35($s0)
/* 0160 */ jalr   $t9
/* 0164 */ nop
/* 0168 */ lw     $gp, 0x18($sp)
/* 016C */ bnez   $v0, .L178
/* 0170 */ or     $v1, $v0, $zero
/* 0174 */ sb     $zero, 0x35($s0)
.L178:
/* 0178 */ lbu    $t4, 0x35($s0)
/* 017C */ lw     $t5, 0x28($sp)
/* 0180 */ beql   $t4, $zero, .L2B8
/* 0184 */ lw     $ra, 0x1C($sp)
/* 0188 */ bnez   $t5, .L1C8
/* 018C */ nop
/* 0190 */ lw     $t9, GOT_mmAlloc($gp)
/* 0194 */ sll    $a0, $v1, 2
/* 0198 */ addiu  $a1, $zero, 0x5
/* 019C */ jalr   $t9
/* 01A0 */ or     $a2, $zero, $zero
/* 01A4 */ lw     $gp, 0x18($sp)
/* 01A8 */ sw     $v0, 0x8($s0)
/* 01AC */ lw     $a0, 0x20($sp)
/* 01B0 */ lw     $t9, GOT_text($gp)
/* 01B4 */ or     $a1, $s0, $zero
/* 01B8 */ addiu  $t9, $t9, %lo(CrackAnimator_measure)
/* 01BC */ jalr   $t9
/* 01C0 */ nop
/* 01C4 */ lw     $gp, 0x18($sp)
.L1C8:
/* 01C8 */ lw     $t9, GOT_mmAlloc($gp)
/* 01CC */ addiu  $a0, $zero, 0x28
/* 01D0 */ addiu  $a1, $zero, 0x12
/* 01D4 */ jalr   $t9
/* 01D8 */ or     $a2, $zero, $zero
/* 01DC */ lw     $gp, 0x18($sp)
/* 01E0 */ sw     $v0, 0x0($s0)
/* 01E4 */ or     $a0, $v0, $zero
/* 01E8 */ lw     $a2, GOT_data($gp)
/* 01EC */ lw     $t9, GOT_queueReadFilePart($gp)
/* 01F0 */ addiu  $a1, $zero, 0xC
/* 01F4 */ lbu    $a2, %lo(data_0)($a2)
/* 01F8 */ addiu  $a3, $zero, 0x28
/* 01FC */ sll    $t6, $a2, 2
/* 0200 */ addu   $t6, $t6, $a2
/* 0204 */ sll    $t6, $t6, 3
/* 0208 */ jalr   $t9
/* 020C */ addiu  $a2, $t6, 0x2508
/* 0210 */ lw     $gp, 0x18($sp)
/* 0214 */ addiu  $a0, $zero, 0x28
/* 0218 */ addiu  $a1, $zero, 0x12
/* 021C */ lw     $t9, GOT_mmAlloc($gp)
/* 0220 */ or     $a2, $zero, $zero
/* 0224 */ jalr   $t9
/* 0228 */ nop
/* 022C */ lw     $gp, 0x18($sp)
/* 0230 */ sw     $v0, 0x4($s0)
/* 0234 */ or     $a0, $v0, $zero
/* 0238 */ lw     $a2, GOT_data($gp)
/* 023C */ lw     $t9, GOT_queueReadFilePart($gp)
/* 0240 */ addiu  $a1, $zero, 0xC
/* 0244 */ lbu    $a2, %lo(data_0)($a2)
/* 0248 */ addiu  $a3, $zero, 0x28
/* 024C */ sll    $t7, $a2, 2
/* 0250 */ addu   $t7, $t7, $a2
/* 0254 */ sll    $t7, $t7, 3
/* 0258 */ jalr   $t9
/* 025C */ addiu  $a2, $t7, 0x2558
/* 0260 */ lw     $gp, 0x18($sp)
/* 0264 */ lw     $a1, 0x20($sp)
/* 0268 */ lw     $t8, GOT_data($gp)
/* 026C */ lbu    $t8, %lo(data_0)($t8)
/* 0270 */ bnez   $t8, .L29C
/* 0274 */ nop
/* 0278 */ lw     $t9, GOT_envFxActionStart($gp)
/* 027C */ or     $a0, $a1, $zero
/* 0280 */ addiu  $a2, $zero, 0xD6
/* 0284 */ jalr   $t9
/* 0288 */ or     $a3, $zero, $zero
/* 028C */ lw     $gp, 0x18($sp)
/* 0290 */ addiu  $t0, $zero, 0x1
/* 0294 */ lw     $at, GOT_data($gp)
/* 0298 */ sb     $t0, %lo(data_0)($at)
.L29C:
/* 029C */ lw     $t9, GOT_objAddToGroup($gp)
/* 02A0 */ lw     $a0, 0x20($sp)
/* 02A4 */ addiu  $a1, $zero, 0x13
/* 02A8 */ jalr   $t9
/* 02AC */ nop
/* 02B0 */ lw     $gp, 0x18($sp)
/* 02B4 */ lw     $ra, 0x1C($sp)
.L2B8:
/* 02B8 */ lw     $s0, 0x14($sp)
/* 02BC */ addiu  $sp, $sp, 0x20
/* 02C0 */ jr     $ra
/* 02C4 */ nop

# export 1
glabel CrackAnimator_control
/* 02C8 */ lui    $gp, 0x0
/* 02CC */ ori    $gp, $gp, 0x0
/* 02D0 */ nop
/* 02D4 */ addiu  $sp, $sp, -0xA0
/* 02D8 */ sw     $s5, 0x34($sp)
/* 02DC */ or     $s5, $a0, $zero
/* 02E0 */ sw     $ra, 0x3C($sp)
/* 02E4 */ sw     $gp, 0x38($sp)
/* 02E8 */ sw     $s4, 0x30($sp)
/* 02EC */ sw     $s3, 0x2C($sp)
/* 02F0 */ sw     $s2, 0x28($sp)
/* 02F4 */ sw     $s1, 0x24($sp)
/* 02F8 */ sw     $s0, 0x20($sp)
/* 02FC */ lw     $s0, 0xB8($s5)
/* 0300 */ lbu    $t6, 0x35($s0)
/* 0304 */ beql   $t6, $zero, .LEC0
/* 0308 */ lw     $ra, 0x3C($sp)
/* 030C */ lw     $t9, GOT_trackFindBlock($gp)
/* 0310 */ lwc1   $f12, 0xC($s5)
/* 0314 */ lwc1   $f14, 0x10($s5)
/* 0318 */ jalr   $t9
/* 031C */ lw     $a2, 0x14($s5)
/* 0320 */ lw     $gp, 0x38($sp)
/* 0324 */ or     $a0, $v0, $zero
/* 0328 */ lw     $t9, GOT_trackGetBlockByIndex($gp)
/* 032C */ jalr   $t9
/* 0330 */ nop
/* 0334 */ beqz   $v0, .LEBC
/* 0338 */ lw     $gp, 0x38($sp)
/* 033C */ lh     $t7, 0x30($v0)
/* 0340 */ andi   $t8, $t7, 0x8
/* 0344 */ beql   $t8, $zero, .LEC0
/* 0348 */ lw     $ra, 0x3C($sp)
/* 034C */ lw     $t9, GOT_bitTableGet($gp)
/* 0350 */ addiu  $a0, $zero, 0x5C6
/* 0354 */ sw     $v0, 0x98($sp)
/* 0358 */ jalr   $t9
/* 035C */ nop
/* 0360 */ lw     $gp, 0x38($sp)
/* 0364 */ beqz   $v0, .LEBC
/* 0368 */ lw     $t3, 0x98($sp)
/* 036C */ lh     $t9, 0x40($s0)
/* 0370 */ addiu  $s2, $zero, 0x1
/* 0374 */ addiu  $a0, $zero, 0x3D
/* 0378 */ bne    $s2, $t9, .L3A8
/* 037C */ addiu  $a1, $zero, 0x3
/* 0380 */ lw     $t9, GOT_objSendMessageToAll($gp)
/* 0384 */ lui    $a3, 0x4
/* 0388 */ addiu  $t6, $s0, 0x18
/* 038C */ sw     $t6, 0x10($sp)
/* 0390 */ ori    $a3, $a3, 0x1
/* 0394 */ or     $a2, $s5, $zero
/* 0398 */ jalr   $t9
/* 039C */ sw     $t3, 0x98($sp)
/* 03A0 */ lw     $gp, 0x38($sp)
/* 03A4 */ lw     $t3, 0x98($sp)
.L3A8:
/* 03A8 */ lui    $at, 0x43AF
/* 03AC */ mtc1   $at, $f6
/* 03B0 */ lwc1   $f4, 0x18($s0)
/* 03B4 */ c.lt.s $f4, $f6
/* 03B8 */ nop
/* 03BC */ bc1fl  .LC70
/* 03C0 */ lh     $t7, 0x40($s0)
/* 03C4 */ lw     $t9, GOT_bitTableGet($gp)
/* 03C8 */ addiu  $a0, $zero, 0x5BE
/* 03CC */ sw     $t3, 0x98($sp)
/* 03D0 */ jalr   $t9
/* 03D4 */ nop
/* 03D8 */ lw     $gp, 0x38($sp)
/* 03DC */ bnez   $v0, .LC6C
/* 03E0 */ lw     $t3, 0x98($sp)
/* 03E4 */ lh     $t7, 0x30($t3)
/* 03E8 */ lh     $v1, 0x36($t3)
/* 03EC */ or     $s3, $zero, $zero
/* 03F0 */ andi   $t8, $t7, 0x1
/* 03F4 */ sll    $t9, $t8, 2
/* 03F8 */ addu   $t6, $t3, $t9
/* 03FC */ lw     $s1, 0x20($t6)
/* 0400 */ or     $t5, $zero, $zero
/* 0404 */ blez   $v1, .L600
/* 0408 */ lw     $v0, 0xC($t3)
/* 040C */ lui    $at, 0x43C8
/* 0410 */ mtc1   $at, $f12
/* 0414 */ or     $t4, $v0, $zero
/* 0418 */ addiu  $ra, $zero, 0x6
.L41C:
/* 041C */ lbu    $t7, 0x35($s0)
/* 0420 */ lbu    $t8, 0x14($t4)
/* 0424 */ addiu  $s3, $s3, 0x1
/* 0428 */ bnel   $t7, $t8, .L5F8
/* 042C */ slt    $at, $s3, $v1
/* 0430 */ lh     $t1, 0x4($t4)
/* 0434 */ lh     $v0, 0x1C($t4)
/* 0438 */ sll    $t2, $t5, 2
/* 043C */ slt    $at, $t1, $v0
/* 0440 */ beql   $at, $zero, .L5F8
/* 0444 */ slt    $at, $s3, $v1
.L448:
/* 0448 */ lw     $t9, 0x8($s0)
/* 044C */ lwc1   $f8, 0x18($s0)
/* 0450 */ addiu  $t5, $t5, 0x1
/* 0454 */ addu   $t6, $t9, $t2
/* 0458 */ lwc1   $f2, 0x0($t6)
/* 045C */ c.lt.s $f2, $f8
/* 0460 */ nop
/* 0464 */ bc1fl  .L5E4
/* 0468 */ addiu  $t1, $t1, 0x1
/* 046C */ sub.s  $f0, $f12, $f2
/* 0470 */ sll    $a0, $t1, 4
/* 0474 */ lwc1   $f10, 0x10($s0)
/* 0478 */ addu   $a1, $s1, $a0
/* 047C */ div.s  $f0, $f0, $f12
/* 0480 */ lbu    $t7, 0xF($a1)
/* 0484 */ mul.s  $f0, $f0, $f10
/* 0488 */ bnel   $s2, $t7, .L550
/* 048C */ trunc.w.s $f10, $f0
/* 0490 */ lw     $t8, 0x4($t3)
/* 0494 */ lh     $t7, 0x40($t3)
/* 0498 */ trunc.w.s $f8, $f0
/* 049C */ addu   $t9, $t8, $a0
/* 04A0 */ lh     $t6, 0x2($t9)
/* 04A4 */ mfc1   $t9, $f8
/* 04A8 */ subu   $t8, $t6, $t7
/* 04AC */ mtc1   $t8, $f16
/* 04B0 */ nop
/* 04B4 */ cvt.s.w $f18, $f16
/* 04B8 */ add.s  $f4, $f18, $f0
/* 04BC */ trunc.w.s $f6, $f4
/* 04C0 */ mfc1   $t6, $f6
/* 04C4 */ nop
/* 04C8 */ sh     $t6, 0x2($a1)
/* 04CC */ lw     $t7, 0x4($t3)
/* 04D0 */ sll    $t6, $t9, 16
/* 04D4 */ addu   $v0, $t7, $a0
/* 04D8 */ sra    $t7, $t6, 16
/* 04DC */ multu  $t7, $ra
/* 04E0 */ lbu    $t8, 0xC($v0)
/* 04E4 */ lbu    $t7, 0xD($v0)
/* 04E8 */ lbu    $t6, 0xE($v0)
/* 04EC */ mflo   $v1
/* 04F0 */ subu   $a2, $t8, $v1
/* 04F4 */ sll    $t9, $a2, 16
/* 04F8 */ addu   $a3, $t7, $v1
/* 04FC */ sra    $a2, $t9, 16
/* 0500 */ addu   $t0, $t6, $v1
/* 0504 */ sll    $t8, $a3, 16
/* 0508 */ sll    $t7, $t0, 16
/* 050C */ slti   $at, $a2, 0x100
/* 0510 */ sra    $a3, $t8, 16
/* 0514 */ bnez   $at, .L520
/* 0518 */ sra    $t0, $t7, 16
/* 051C */ addiu  $a2, $zero, 0xFF
.L520:
/* 0520 */ bgez   $a3, .L52C
/* 0524 */ nop
/* 0528 */ or     $a3, $zero, $zero
.L52C:
/* 052C */ bgezl  $t0, .L53C
/* 0530 */ sb     $a2, 0xC($a1)
/* 0534 */ or     $t0, $zero, $zero
/* 0538 */ sb     $a2, 0xC($a1)
.L53C:
/* 053C */ sb     $a3, 0xD($a1)
/* 0540 */ sb     $t0, 0xE($a1)
/* 0544 */ b      .L5E0
/* 0548 */ lh     $v0, 0x1C($t4)
/* 054C */ trunc.w.s $f10, $f0
.L550:
/* 0550 */ lw     $t9, 0x4($t3)
/* 0554 */ mfc1   $v1, $f10
/* 0558 */ addu   $v0, $t9, $a0
/* 055C */ lbu    $t6, 0xC($v0)
/* 0560 */ sll    $t7, $v1, 16
/* 0564 */ sra    $t8, $t7, 16
/* 0568 */ or     $v1, $t8, $zero
/* 056C */ bgez   $v1, .L57C
/* 0570 */ sra    $t9, $v1, 1
/* 0574 */ addiu  $at, $v1, 0x1
/* 0578 */ sra    $t9, $at, 1
.L57C:
/* 057C */ or     $v1, $t9, $zero
/* 0580 */ subu   $a2, $t6, $t9
/* 0584 */ lbu    $t9, 0xD($v0)
/* 0588 */ lbu    $t8, 0xE($v0)
/* 058C */ sll    $t7, $a2, 16
/* 0590 */ addu   $a3, $t9, $v1
/* 0594 */ sra    $a2, $t7, 16
/* 0598 */ addu   $t0, $t8, $v1
/* 059C */ sll    $t6, $a3, 16
/* 05A0 */ sll    $t9, $t0, 16
/* 05A4 */ slti   $at, $a2, 0x100
/* 05A8 */ sra    $a3, $t6, 16
/* 05AC */ bnez   $at, .L5B8
/* 05B0 */ sra    $t0, $t9, 16
/* 05B4 */ addiu  $a2, $zero, 0xFF
.L5B8:
/* 05B8 */ bgez   $a3, .L5C4
/* 05BC */ nop
/* 05C0 */ or     $a3, $zero, $zero
.L5C4:
/* 05C4 */ bgezl  $t0, .L5D4
/* 05C8 */ sb     $a2, 0xC($a1)
/* 05CC */ or     $t0, $zero, $zero
/* 05D0 */ sb     $a2, 0xC($a1)
.L5D4:
/* 05D4 */ sb     $a3, 0xD($a1)
/* 05D8 */ sb     $t0, 0xE($a1)
/* 05DC */ lh     $v0, 0x1C($t4)
.L5E0:
/* 05E0 */ addiu  $t1, $t1, 0x1
.L5E4:
/* 05E4 */ slt    $at, $t1, $v0
/* 05E8 */ bnez   $at, .L448
/* 05EC */ addiu  $t2, $t2, 0x4
/* 05F0 */ lh     $v1, 0x36($t3)
/* 05F4 */ slt    $at, $s3, $v1
.L5F8:
/* 05F8 */ bnez   $at, .L41C
/* 05FC */ addiu  $t4, $t4, 0x18
.L600:
/* 0600 */ lw     $t9, GOT_bitTableGet($gp)
/* 0604 */ addiu  $a0, $zero, 0x1C9
/* 0608 */ jalr   $t9
/* 060C */ nop
/* 0610 */ bnez   $v0, .L654
/* 0614 */ lw     $gp, 0x38($sp)
/* 0618 */ lw     $v0, GOT_D_8008C958($gp)
/* 061C */ lw     $at, GOT_ro($gp)
/* 0620 */ lwc1   $f6, 0x1C($s0)
/* 0624 */ lwc1   $f18, 0x0($v0)
/* 0628 */ lwc1   $f16, %lo(ro_0)($at)
/* 062C */ lw     $at, GOT_ro($gp)
/* 0630 */ mul.s  $f4, $f16, $f18
/* 0634 */ add.s  $f8, $f6, $f4
/* 0638 */ lwc1   $f6, 0x14($s0)
/* 063C */ swc1   $f8, 0x1C($s0)
/* 0640 */ lwc1   $f16, 0x0($v0)
/* 0644 */ lwc1   $f10, %lo(ro_4)($at)
/* 0648 */ mul.s  $f18, $f10, $f16
/* 064C */ sub.s  $f4, $f6, $f18
/* 0650 */ swc1   $f4, 0x14($s0)
.L654:
/* 0654 */ lw     $t9, GOT_bitTableGet($gp)
/* 0658 */ lh     $a0, 0x3A($s0)
/* 065C */ jalr   $t9
/* 0660 */ nop
/* 0664 */ beqz   $v0, .L7C4
/* 0668 */ lw     $gp, 0x38($sp)
/* 066C */ lui    $at, 0x3F80
/* 0670 */ mtc1   $at, $f8
/* 0674 */ sh     $zero, 0x60($sp)
/* 0678 */ sh     $zero, 0x5E($sp)
/* 067C */ sh     $zero, 0x5C($sp)
/* 0680 */ swc1   $f8, 0x64($sp)
/* 0684 */ lh     $t7, 0x3C($s0)
/* 0688 */ lwc1   $f6, 0x18($s0)
/* 068C */ lui    $at, 0x442F
/* 0690 */ mtc1   $t7, $f10
/* 0694 */ mtc1   $at, $f4
/* 0698 */ or     $s1, $zero, $zero
/* 069C */ cvt.s.w $f16, $f10
/* 06A0 */ addiu  $s4, $sp, 0x5C
/* 06A4 */ mul.s  $f18, $f16, $f6
/* 06A8 */ div.s  $f8, $f18, $f4
/* 06AC */ trunc.w.s $f10, $f8
/* 06B0 */ mfc1   $v0, $f10
/* 06B4 */ nop
/* 06B8 */ sll    $t9, $v0, 16
/* 06BC */ sra    $t6, $t9, 16
/* 06C0 */ blezl  $t6, .L7B8
/* 06C4 */ lwc1   $f18, 0x1C($s0)
/* 06C8 */ sh     $t6, 0x74($sp)
/* 06CC */ lw     $s3, GOT_gDLL_partfx($gp)
.L6D0:
/* 06D0 */ lw     $t9, GOT_mathRnd($gp)
/* 06D4 */ addiu  $a0, $zero, -0x5
/* 06D8 */ addiu  $a1, $zero, 0x5
/* 06DC */ jalr   $t9
/* 06E0 */ nop
/* 06E4 */ mtc1   $v0, $f16
/* 06E8 */ lw     $gp, 0x38($sp)
/* 06EC */ or     $a0, $s2, $zero
/* 06F0 */ cvt.s.w $f6, $f16
/* 06F4 */ lw     $t9, GOT_mathRnd($gp)
/* 06F8 */ addiu  $a1, $zero, 0xA
/* 06FC */ jalr   $t9
/* 0700 */ swc1   $f6, 0x68($sp)
/* 0704 */ mtc1   $v0, $f18
/* 0708 */ lw     $gp, 0x38($sp)
/* 070C */ or     $a0, $zero, $zero
/* 0710 */ cvt.s.w $f4, $f18
/* 0714 */ lw     $t9, GOT_mathRnd($gp)
/* 0718 */ swc1   $f4, 0x6C($sp)
/* 071C */ lwc1   $f8, 0x18($s0)
/* 0720 */ trunc.w.s $f10, $f8
/* 0724 */ mfc1   $a1, $f10
/* 0728 */ jalr   $t9
/* 072C */ nop
/* 0730 */ mtc1   $v0, $f16
/* 0734 */ lw     $t9, 0x0($s3)
/* 0738 */ addiu  $t8, $zero, -0x1
/* 073C */ cvt.s.w $f6, $f16
/* 0740 */ sw     $t8, 0x10($sp)
/* 0744 */ sw     $zero, 0x14($sp)
/* 0748 */ lw     $gp, 0x38($sp)
/* 074C */ or     $a0, $s5, $zero
/* 0750 */ addiu  $a1, $zero, 0x282
/* 0754 */ swc1   $f6, 0x70($sp)
/* 0758 */ lw     $t6, 0x0($t9)
/* 075C */ or     $a2, $s4, $zero
/* 0760 */ or     $a3, $zero, $zero
/* 0764 */ lw     $t9, 0x8($t6)  # gDLL_partfx[1]
/* 0768 */ jalr   $t9
/* 076C */ nop
/* 0770 */ lw     $t8, 0x0($s3)
/* 0774 */ addiu  $t7, $zero, -0x1
/* 0778 */ sw     $t7, 0x10($sp)
/* 077C */ sw     $zero, 0x14($sp)
/* 0780 */ lw     $t6, 0x0($t8)
/* 0784 */ lw     $gp, 0x38($sp)
/* 0788 */ or     $a0, $s5, $zero
/* 078C */ lw     $t9, 0x8($t6)  # gDLL_partfx[1]
/* 0790 */ addiu  $a1, $zero, 0x283
/* 0794 */ or     $a2, $s4, $zero
/* 0798 */ jalr   $t9
/* 079C */ or     $a3, $zero, $zero
/* 07A0 */ lh     $t7, 0x74($sp)
/* 07A4 */ addiu  $s1, $s1, 0x1
/* 07A8 */ lw     $gp, 0x38($sp)
/* 07AC */ bne    $s1, $t7, .L6D0
/* 07B0 */ nop
/* 07B4 */ lwc1   $f18, 0x1C($s0)
.L7B8:
/* 07B8 */ lwc1   $f4, 0x14($s0)
/* 07BC */ swc1   $f18, 0x18($s0)
/* 07C0 */ swc1   $f4, 0x10($s0)
.L7C4:
/* 07C4 */ lh     $t8, 0x3E($s0)
/* 07C8 */ lwc1   $f16, 0x18($s0)
/* 07CC */ lui    $at, 0x442F
/* 07D0 */ mtc1   $t8, $f8
/* 07D4 */ mtc1   $at, $f18
/* 07D8 */ lw     $s3, GOT_gDLL_partfx($gp)
/* 07DC */ cvt.s.w $f10, $f8
/* 07E0 */ addiu  $s4, $sp, 0x5C
/* 07E4 */ or     $s1, $zero, $zero
/* 07E8 */ mul.s  $f6, $f10, $f16
/* 07EC */ div.s  $f4, $f6, $f18
/* 07F0 */ trunc.w.s $f8, $f4
/* 07F4 */ mfc1   $v0, $f8
/* 07F8 */ nop
/* 07FC */ sll    $t9, $v0, 16
/* 0800 */ sra    $v0, $t9, 16
/* 0804 */ bgtz   $v0, .L818
/* 0808 */ nop
/* 080C */ sll    $v0, $s2, 16
/* 0810 */ sra    $t8, $v0, 16
/* 0814 */ or     $v0, $t8, $zero
.L818:
/* 0818 */ blezl  $v0, .L97C
/* 081C */ lw     $t7, 0x0($s0)
/* 0820 */ sh     $v0, 0x74($sp)
.L824:
/* 0824 */ lw     $t9, GOT_mathRnd($gp)
/* 0828 */ addiu  $a0, $zero, -0x2
/* 082C */ addiu  $a1, $zero, 0x2
/* 0830 */ jalr   $t9
/* 0834 */ nop
/* 0838 */ mtc1   $v0, $f10
/* 083C */ lw     $gp, 0x38($sp)
/* 0840 */ or     $a0, $s2, $zero
/* 0844 */ cvt.s.w $f16, $f10
/* 0848 */ lw     $t9, GOT_mathRnd($gp)
/* 084C */ addiu  $a1, $zero, 0x3
/* 0850 */ jalr   $t9
/* 0854 */ swc1   $f16, 0x68($sp)
/* 0858 */ mtc1   $v0, $f6
/* 085C */ lw     $gp, 0x38($sp)
/* 0860 */ or     $a0, $zero, $zero
/* 0864 */ cvt.s.w $f18, $f6
/* 0868 */ lw     $t9, GOT_mathRnd($gp)
/* 086C */ swc1   $f18, 0x6C($sp)
/* 0870 */ lwc1   $f4, 0x18($s0)
/* 0874 */ trunc.w.s $f8, $f4
/* 0878 */ mfc1   $a1, $f8
/* 087C */ jalr   $t9
/* 0880 */ nop
/* 0884 */ mtc1   $v0, $f10
/* 0888 */ lw     $t7, 0x0($s3)
/* 088C */ addiu  $t9, $zero, -0x1
/* 0890 */ cvt.s.w $f16, $f10
/* 0894 */ sw     $t9, 0x10($sp)
/* 0898 */ sw     $zero, 0x14($sp)
/* 089C */ lw     $gp, 0x38($sp)
/* 08A0 */ or     $a0, $s5, $zero
/* 08A4 */ addiu  $a1, $zero, 0x285
/* 08A8 */ swc1   $f16, 0x70($sp)
/* 08AC */ lw     $t8, 0x0($t7)
/* 08B0 */ or     $a2, $s4, $zero
/* 08B4 */ or     $a3, $zero, $zero
/* 08B8 */ lw     $t9, 0x8($t8)  # gDLL_partfx[1]
/* 08BC */ jalr   $t9
/* 08C0 */ nop
/* 08C4 */ lw     $gp, 0x38($sp)
/* 08C8 */ or     $a0, $zero, $zero
/* 08CC */ addiu  $a1, $zero, 0x8
/* 08D0 */ lw     $t9, GOT_mathRnd($gp)
/* 08D4 */ jalr   $t9
/* 08D8 */ nop
/* 08DC */ bnez   $v0, .L918
/* 08E0 */ lw     $gp, 0x38($sp)
/* 08E4 */ lw     $t7, 0x0($s3)
/* 08E8 */ addiu  $t6, $zero, -0x1
/* 08EC */ sw     $t6, 0x10($sp)
/* 08F0 */ sw     $zero, 0x14($sp)
/* 08F4 */ lw     $t8, 0x0($t7)
/* 08F8 */ or     $a0, $s5, $zero
/* 08FC */ addiu  $a1, $zero, 0x282
/* 0900 */ lw     $t9, 0x8($t8)  # gDLL_partfx[1]
/* 0904 */ or     $a2, $s4, $zero
/* 0908 */ or     $a3, $zero, $zero
/* 090C */ jalr   $t9
/* 0910 */ nop
/* 0914 */ lw     $gp, 0x38($sp)
.L918:
/* 0918 */ lw     $t9, GOT_mathRnd($gp)
/* 091C */ or     $a0, $zero, $zero
/* 0920 */ addiu  $a1, $zero, 0x8
/* 0924 */ jalr   $t9
/* 0928 */ nop
/* 092C */ bnez   $v0, .L968
/* 0930 */ lw     $gp, 0x38($sp)
/* 0934 */ lw     $t7, 0x0($s3)
/* 0938 */ addiu  $t6, $zero, -0x1
/* 093C */ sw     $t6, 0x10($sp)
/* 0940 */ sw     $zero, 0x14($sp)
/* 0944 */ lw     $t8, 0x0($t7)
/* 0948 */ or     $a0, $s5, $zero
/* 094C */ addiu  $a1, $zero, 0x283
/* 0950 */ lw     $t9, 0x8($t8)  # gDLL_partfx[1]
/* 0954 */ or     $a2, $s4, $zero
/* 0958 */ or     $a3, $zero, $zero
/* 095C */ jalr   $t9
/* 0960 */ nop
/* 0964 */ lw     $gp, 0x38($sp)
.L968:
/* 0968 */ lh     $t6, 0x74($sp)
/* 096C */ addiu  $s1, $s1, 0x1
/* 0970 */ bne    $s1, $t6, .L824
/* 0974 */ nop
/* 0978 */ lw     $t7, 0x0($s0)
.L97C:
/* 097C */ beql   $t7, $zero, .LAE0
/* 0980 */ lw     $t6, 0x4($s0)
/* 0984 */ lwc1   $f0, 0x24($s0)
/* 0988 */ lwc1   $f6, 0x28($s0)
/* 098C */ lui    $at, 0x437F
/* 0990 */ mtc1   $at, $f4
/* 0994 */ add.s  $f18, $f6, $f0
/* 0998 */ lui    $at, 0x3F40
/* 099C */ swc1   $f18, 0x28($s0)
/* 09A0 */ lwc1   $f2, 0x28($s0)
/* 09A4 */ c.lt.s $f4, $f2
/* 09A8 */ nop
/* 09AC */ bc1tl  .L9D4
/* 09B0 */ lui    $at, 0xBF80
/* 09B4 */ lwc1   $f8, 0x18($s0)
/* 09B8 */ mtc1   $at, $f10
/* 09BC */ nop
/* 09C0 */ mul.s  $f16, $f8, $f10
/* 09C4 */ c.lt.s $f16, $f2
/* 09C8 */ nop
/* 09CC */ bc1f   .L9F8
/* 09D0 */ lui    $at, 0xBF80
.L9D4:
/* 09D4 */ mtc1   $at, $f6
/* 09D8 */ nop
/* 09DC */ mul.s  $f18, $f0, $f6
/* 09E0 */ swc1   $f18, 0x24($s0)
/* 09E4 */ lwc1   $f4, 0x24($s0)
/* 09E8 */ add.s  $f8, $f2, $f4
/* 09EC */ swc1   $f8, 0x28($s0)
/* 09F0 */ b      .LA50
/* 09F4 */ lwc1   $f2, 0x28($s0)
.L9F8:
/* 09F8 */ mtc1   $zero, $f10
/* 09FC */ nop
/* 0A00 */ c.lt.s $f2, $f10
/* 0A04 */ nop
/* 0A08 */ bc1fl  .LA54
/* 0A0C */ trunc.w.s $f10, $f2
/* 0A10 */ lw     $t9, GOT_mathRnd($gp)
/* 0A14 */ or     $a0, $s2, $zero
/* 0A18 */ addiu  $a1, $zero, 0x5
/* 0A1C */ jalr   $t9
/* 0A20 */ nop
/* 0A24 */ mtc1   $v0, $f16
/* 0A28 */ lui    $at, 0x4020
/* 0A2C */ mtc1   $at, $f18
/* 0A30 */ cvt.s.w $f6, $f16
/* 0A34 */ lwc1   $f4, 0x28($s0)
/* 0A38 */ lw     $gp, 0x38($sp)
/* 0A3C */ mul.s  $f0, $f6, $f18
/* 0A40 */ add.s  $f8, $f4, $f0
/* 0A44 */ swc1   $f0, 0x24($s0)
/* 0A48 */ swc1   $f8, 0x28($s0)
/* 0A4C */ lwc1   $f2, 0x28($s0)
.LA50:
/* 0A50 */ trunc.w.s $f10, $f2
.LA54:
/* 0A54 */ lw     $t6, 0x0($s0)
/* 0A58 */ or     $a0, $s5, $zero
/* 0A5C */ or     $a1, $s5, $zero
/* 0A60 */ mfc1   $t9, $f10
/* 0A64 */ or     $a3, $zero, $zero
/* 0A68 */ sh     $t9, 0x8($t6)
/* 0A6C */ lw     $t7, 0x0($s0)
/* 0A70 */ sb     $zero, 0x1B($t7)
/* 0A74 */ lw     $s1, 0x0($s0)
/* 0A78 */ lbu    $t8, 0x12($s1)
/* 0A7C */ ori    $t9, $t8, 0x1
/* 0A80 */ sb     $t9, 0x12($s1)
/* 0A84 */ lw     $s1, 0x0($s0)
/* 0A88 */ lw     $t8, GOT_gDLL_newlfx($gp)
/* 0A8C */ lbu    $t6, 0x13($s1)
/* 0A90 */ ori    $t7, $t6, 0x8
/* 0A94 */ sb     $t7, 0x13($s1)
/* 0A98 */ lw     $t8, 0x0($t8)
/* 0A9C */ lw     $a2, 0x0($s0)
/* 0AA0 */ sw     $s4, 0x14($sp)
/* 0AA4 */ sw     $zero, 0x10($sp)
/* 0AA8 */ lw     $t9, 0x0($t8)
/* 0AAC */ lw     $t9, 0x4($t9)  # gDLL_newlfx[0]
/* 0AB0 */ jalr   $t9
/* 0AB4 */ nop
/* 0AB8 */ lw     $s1, 0x0($s0)
/* 0ABC */ lw     $gp, 0x38($sp)
/* 0AC0 */ lbu    $t6, 0x13($s1)
/* 0AC4 */ xori   $t7, $t6, 0x8
/* 0AC8 */ sb     $t7, 0x13($s1)
/* 0ACC */ lw     $s1, 0x0($s0)
/* 0AD0 */ lbu    $t8, 0x12($s1)
/* 0AD4 */ xori   $t9, $t8, 0x1
/* 0AD8 */ sb     $t9, 0x12($s1)
/* 0ADC */ lw     $t6, 0x4($s0)
.LAE0:
/* 0AE0 */ beql   $t6, $zero, .LC44
/* 0AE4 */ lh     $t6, 0x40($s0)
/* 0AE8 */ lwc1   $f0, 0x2C($s0)
/* 0AEC */ lwc1   $f16, 0x30($s0)
/* 0AF0 */ lui    $at, 0x437F
/* 0AF4 */ mtc1   $at, $f18
/* 0AF8 */ add.s  $f6, $f16, $f0
/* 0AFC */ lui    $at, 0x3F40
/* 0B00 */ swc1   $f6, 0x30($s0)
/* 0B04 */ lwc1   $f2, 0x30($s0)
/* 0B08 */ c.lt.s $f18, $f2
/* 0B0C */ nop
/* 0B10 */ bc1tl  .LB38
/* 0B14 */ lui    $at, 0xBF80
/* 0B18 */ lwc1   $f4, 0x18($s0)
/* 0B1C */ mtc1   $at, $f8
/* 0B20 */ nop
/* 0B24 */ mul.s  $f10, $f4, $f8
/* 0B28 */ c.lt.s $f10, $f2
/* 0B2C */ nop
/* 0B30 */ bc1f   .LB5C
/* 0B34 */ lui    $at, 0xBF80
.LB38:
/* 0B38 */ mtc1   $at, $f16
/* 0B3C */ nop
/* 0B40 */ mul.s  $f6, $f0, $f16
/* 0B44 */ swc1   $f6, 0x2C($s0)
/* 0B48 */ lwc1   $f18, 0x2C($s0)
/* 0B4C */ add.s  $f4, $f2, $f18
/* 0B50 */ swc1   $f4, 0x30($s0)
/* 0B54 */ b      .LBB4
/* 0B58 */ lwc1   $f2, 0x30($s0)
.LB5C:
/* 0B5C */ mtc1   $zero, $f8
/* 0B60 */ nop
/* 0B64 */ c.lt.s $f2, $f8
/* 0B68 */ nop
/* 0B6C */ bc1fl  .LBB8
/* 0B70 */ trunc.w.s $f8, $f2
/* 0B74 */ lw     $t9, GOT_mathRnd($gp)
/* 0B78 */ or     $a0, $s2, $zero
/* 0B7C */ addiu  $a1, $zero, 0x5
/* 0B80 */ jalr   $t9
/* 0B84 */ nop
/* 0B88 */ mtc1   $v0, $f10
/* 0B8C */ lui    $at, 0x4020
/* 0B90 */ mtc1   $at, $f6
/* 0B94 */ cvt.s.w $f16, $f10
/* 0B98 */ lwc1   $f18, 0x30($s0)
/* 0B9C */ lw     $gp, 0x38($sp)
/* 0BA0 */ mul.s  $f0, $f16, $f6
/* 0BA4 */ add.s  $f4, $f18, $f0
/* 0BA8 */ swc1   $f0, 0x2C($s0)
/* 0BAC */ swc1   $f4, 0x30($s0)
/* 0BB0 */ lwc1   $f2, 0x30($s0)
.LBB4:
/* 0BB4 */ trunc.w.s $f8, $f2
.LBB8:
/* 0BB8 */ lw     $t9, 0x4($s0)
/* 0BBC */ or     $a0, $s5, $zero
/* 0BC0 */ or     $a1, $s5, $zero
/* 0BC4 */ mfc1   $t8, $f8
/* 0BC8 */ or     $a3, $zero, $zero
/* 0BCC */ sh     $t8, 0x8($t9)
/* 0BD0 */ lw     $t6, 0x4($s0)
/* 0BD4 */ sb     $zero, 0x1B($t6)
/* 0BD8 */ lw     $s1, 0x4($s0)
/* 0BDC */ lbu    $t7, 0x12($s1)
/* 0BE0 */ ori    $t8, $t7, 0x1
/* 0BE4 */ sb     $t8, 0x12($s1)
/* 0BE8 */ lw     $s1, 0x4($s0)
/* 0BEC */ lw     $t7, GOT_gDLL_newlfx($gp)
/* 0BF0 */ lbu    $t9, 0x13($s1)
/* 0BF4 */ ori    $t6, $t9, 0x8
/* 0BF8 */ sb     $t6, 0x13($s1)
/* 0BFC */ lw     $t7, 0x0($t7)
/* 0C00 */ lw     $a2, 0x4($s0)
/* 0C04 */ sw     $s4, 0x14($sp)
/* 0C08 */ sw     $zero, 0x10($sp)
/* 0C0C */ lw     $t8, 0x0($t7)
/* 0C10 */ lw     $t9, 0x4($t8)  # gDLL_newlfx[0]
/* 0C14 */ jalr   $t9
/* 0C18 */ nop
/* 0C1C */ lw     $s1, 0x4($s0)
/* 0C20 */ lw     $gp, 0x38($sp)
/* 0C24 */ lbu    $t6, 0x13($s1)
/* 0C28 */ xori   $t7, $t6, 0x8
/* 0C2C */ sb     $t7, 0x13($s1)
/* 0C30 */ lw     $s1, 0x4($s0)
/* 0C34 */ lbu    $t8, 0x12($s1)
/* 0C38 */ xori   $t9, $t8, 0x1
/* 0C3C */ sb     $t9, 0x12($s1)
/* 0C40 */ lh     $t6, 0x40($s0)
.LC44:
/* 0C44 */ bnel   $s2, $t6, .LEC0
/* 0C48 */ lw     $ra, 0x3C($sp)
/* 0C4C */ lw     $t9, GOT_text($gp)
/* 0C50 */ or     $a0, $s5, $zero
/* 0C54 */ or     $a1, $s0, $zero
/* 0C58 */ addiu  $t9, $t9, %lo(CrackAnimator_checkPlayer)
/* 0C5C */ jalr   $t9
/* 0C60 */ nop
/* 0C64 */ b      .LEBC
/* 0C68 */ lw     $gp, 0x38($sp)
.LC6C:
/* 0C6C */ lh     $t7, 0x40($s0)
.LC70:
/* 0C70 */ beql   $t7, $zero, .LC98
/* 0C74 */ lh     $t8, 0x30($t3)
/* 0C78 */ lw     $t9, GOT_bitTableSet($gp)
/* 0C7C */ addiu  $a0, $zero, 0x1CB
/* 0C80 */ addiu  $a1, $zero, 0x1
/* 0C84 */ jalr   $t9
/* 0C88 */ sw     $t3, 0x98($sp)
/* 0C8C */ lw     $gp, 0x38($sp)
/* 0C90 */ lw     $t3, 0x98($sp)
/* 0C94 */ lh     $t8, 0x30($t3)
.LC98:
/* 0C98 */ mtc1   $zero, $f10
/* 0C9C */ or     $s3, $zero, $zero
/* 0CA0 */ andi   $t9, $t8, 0x1
/* 0CA4 */ sll    $t6, $t9, 2
/* 0CA8 */ addu   $t7, $t3, $t6
/* 0CAC */ lw     $s1, 0x20($t7)
/* 0CB0 */ swc1   $f10, 0x10($s0)
/* 0CB4 */ lh     $v1, 0x36($t3)
/* 0CB8 */ lw     $v0, 0xC($t3)
/* 0CBC */ or     $t5, $zero, $zero
/* 0CC0 */ blez   $v1, .LEBC
/* 0CC4 */ or     $t4, $v0, $zero
/* 0CC8 */ lui    $at, 0x43C8
/* 0CCC */ mtc1   $at, $f12
/* 0CD0 */ addiu  $ra, $zero, 0x6
.LCD4:
/* 0CD4 */ lbu    $t8, 0x35($s0)
/* 0CD8 */ lbu    $t9, 0x14($t4)
/* 0CDC */ addiu  $s3, $s3, 0x1
/* 0CE0 */ bnel   $t8, $t9, .LEB4
/* 0CE4 */ slt    $at, $s3, $v1
/* 0CE8 */ lh     $t1, 0x4($t4)
/* 0CEC */ lh     $v0, 0x1C($t4)
/* 0CF0 */ sll    $t2, $t5, 2
/* 0CF4 */ slt    $at, $t1, $v0
/* 0CF8 */ beql   $at, $zero, .LEB4
/* 0CFC */ slt    $at, $s3, $v1
.LD00:
/* 0D00 */ lw     $t6, 0x8($s0)
/* 0D04 */ lwc1   $f16, 0x18($s0)
/* 0D08 */ addiu  $t5, $t5, 0x1
/* 0D0C */ addu   $t7, $t6, $t2
/* 0D10 */ lwc1   $f2, 0x0($t7)
/* 0D14 */ c.lt.s $f2, $f16
/* 0D18 */ nop
/* 0D1C */ bc1fl  .LEA0
/* 0D20 */ addiu  $t1, $t1, 0x1
/* 0D24 */ sub.s  $f0, $f12, $f2
/* 0D28 */ sll    $a0, $t1, 4
/* 0D2C */ lwc1   $f6, 0x10($s0)
/* 0D30 */ addu   $a1, $s1, $a0
/* 0D34 */ div.s  $f0, $f0, $f12
/* 0D38 */ lbu    $t8, 0xF($a1)
/* 0D3C */ mul.s  $f0, $f0, $f6
/* 0D40 */ bnel   $s2, $t8, .LE0C
/* 0D44 */ trunc.w.s $f6, $f0
/* 0D48 */ lw     $t9, 0x4($t3)
/* 0D4C */ lh     $t8, 0x40($t3)
/* 0D50 */ trunc.w.s $f16, $f0
/* 0D54 */ addu   $t6, $t9, $a0
/* 0D58 */ lh     $t7, 0x2($t6)
/* 0D5C */ mfc1   $t6, $f16
/* 0D60 */ subu   $t9, $t7, $t8
/* 0D64 */ mtc1   $t9, $f18
/* 0D68 */ nop
/* 0D6C */ cvt.s.w $f4, $f18
/* 0D70 */ add.s  $f8, $f4, $f0
/* 0D74 */ trunc.w.s $f10, $f8
/* 0D78 */ mfc1   $t7, $f10
/* 0D7C */ nop
/* 0D80 */ sh     $t7, 0x2($a1)
/* 0D84 */ lw     $t8, 0x4($t3)
/* 0D88 */ sll    $t7, $t6, 16
/* 0D8C */ addu   $v0, $t8, $a0
/* 0D90 */ sra    $t8, $t7, 16
/* 0D94 */ multu  $t8, $ra
/* 0D98 */ lbu    $t9, 0xC($v0)
/* 0D9C */ lbu    $t8, 0xD($v0)
/* 0DA0 */ lbu    $t7, 0xE($v0)
/* 0DA4 */ mflo   $v1
/* 0DA8 */ subu   $a2, $t9, $v1
/* 0DAC */ addu   $a3, $t8, $v1
/* 0DB0 */ sll    $t6, $a2, 16
/* 0DB4 */ sll    $t9, $a3, 16
/* 0DB8 */ addu   $t0, $t7, $v1
/* 0DBC */ sra    $a2, $t6, 16
/* 0DC0 */ sra    $a3, $t9, 16
/* 0DC4 */ sll    $t8, $t0, 16
/* 0DC8 */ sra    $t9, $t8, 16
/* 0DCC */ slti   $at, $a2, 0x100
/* 0DD0 */ bnez   $at, .LDDC
/* 0DD4 */ or     $t0, $t9, $zero
/* 0DD8 */ addiu  $a2, $zero, 0xFF
.LDDC:
/* 0DDC */ bgez   $a3, .LDE8
/* 0DE0 */ nop
/* 0DE4 */ or     $a3, $zero, $zero
.LDE8:
/* 0DE8 */ bgezl  $t0, .LDF8
/* 0DEC */ sb     $a2, 0xC($a1)
/* 0DF0 */ or     $t0, $zero, $zero
/* 0DF4 */ sb     $a2, 0xC($a1)
.LDF8:
/* 0DF8 */ sb     $a3, 0xD($a1)
/* 0DFC */ sb     $t0, 0xE($a1)
/* 0E00 */ b      .LE9C
/* 0E04 */ lh     $v0, 0x1C($t4)
/* 0E08 */ trunc.w.s $f6, $f0
.LE0C:
/* 0E0C */ lw     $t6, 0x4($t3)
/* 0E10 */ mfc1   $v1, $f6
/* 0E14 */ addu   $v0, $t6, $a0
/* 0E18 */ lbu    $t7, 0xC($v0)
/* 0E1C */ sll    $t8, $v1, 16
/* 0E20 */ sra    $t9, $t8, 16
/* 0E24 */ or     $v1, $t9, $zero
/* 0E28 */ bgez   $v1, .LE38
/* 0E2C */ sra    $t6, $v1, 1
/* 0E30 */ addiu  $at, $v1, 0x1
/* 0E34 */ sra    $t6, $at, 1
.LE38:
/* 0E38 */ or     $v1, $t6, $zero
/* 0E3C */ subu   $a2, $t7, $t6
/* 0E40 */ lbu    $t6, 0xD($v0)
/* 0E44 */ lbu    $t9, 0xE($v0)
/* 0E48 */ sll    $t8, $a2, 16
/* 0E4C */ addu   $a3, $t6, $v1
/* 0E50 */ sra    $a2, $t8, 16
/* 0E54 */ addu   $t0, $t9, $v1
/* 0E58 */ sll    $t7, $a3, 16
/* 0E5C */ sll    $t6, $t0, 16
/* 0E60 */ slti   $at, $a2, 0x100
/* 0E64 */ sra    $a3, $t7, 16
/* 0E68 */ bnez   $at, .LE74
/* 0E6C */ sra    $t0, $t6, 16
/* 0E70 */ addiu  $a2, $zero, 0xFF
.LE74:
/* 0E74 */ bgez   $a3, .LE80
/* 0E78 */ nop
/* 0E7C */ or     $a3, $zero, $zero
.LE80:
/* 0E80 */ bgezl  $t0, .LE90
/* 0E84 */ sb     $a2, 0xC($a1)
/* 0E88 */ or     $t0, $zero, $zero
/* 0E8C */ sb     $a2, 0xC($a1)
.LE90:
/* 0E90 */ sb     $a3, 0xD($a1)
/* 0E94 */ sb     $t0, 0xE($a1)
/* 0E98 */ lh     $v0, 0x1C($t4)
.LE9C:
/* 0E9C */ addiu  $t1, $t1, 0x1
.LEA0:
/* 0EA0 */ slt    $at, $t1, $v0
/* 0EA4 */ bnez   $at, .LD00
/* 0EA8 */ addiu  $t2, $t2, 0x4
/* 0EAC */ lh     $v1, 0x36($t3)
/* 0EB0 */ slt    $at, $s3, $v1
.LEB4:
/* 0EB4 */ bnez   $at, .LCD4
/* 0EB8 */ addiu  $t4, $t4, 0x18
.LEBC:
/* 0EBC */ lw     $ra, 0x3C($sp)
.LEC0:
/* 0EC0 */ lw     $s0, 0x20($sp)
/* 0EC4 */ lw     $s1, 0x24($sp)
/* 0EC8 */ lw     $s2, 0x28($sp)
/* 0ECC */ lw     $s3, 0x2C($sp)
/* 0ED0 */ lw     $s4, 0x30($sp)
/* 0ED4 */ lw     $s5, 0x34($sp)
/* 0ED8 */ jr     $ra
/* 0EDC */ addiu  $sp, $sp, 0xA0

# export 2
glabel CrackAnimator_update
/* 0EE0 */ sw     $a0, 0x0($sp)
/* 0EE4 */ jr     $ra
/* 0EE8 */ nop

# export 3
glabel CrackAnimator_print
/* 0EEC */ sw     $a0, 0x0($sp)
/* 0EF0 */ sw     $a1, 0x4($sp)
/* 0EF4 */ sw     $a2, 0x8($sp)
/* 0EF8 */ sw     $a3, 0xC($sp)
/* 0EFC */ jr     $ra
/* 0F00 */ nop

# export 4
glabel CrackAnimator_free
/* 0F04 */ lui    $gp, 0x0
/* 0F08 */ ori    $gp, $gp, 0x0
/* 0F0C */ nop
/* 0F10 */ addiu  $sp, $sp, -0x28
/* 0F14 */ sw     $ra, 0x24($sp)
/* 0F18 */ sw     $gp, 0x20($sp)
/* 0F1C */ sw     $s0, 0x1C($sp)
/* 0F20 */ sw     $a0, 0x28($sp)
/* 0F24 */ sw     $a1, 0x2C($sp)
/* 0F28 */ lw     $t6, 0x28($sp)
/* 0F2C */ lw     $s0, 0xB8($t6)
/* 0F30 */ lw     $a1, 0x8($s0)
/* 0F34 */ beql   $a1, $zero, .LF54
/* 0F38 */ lw     $v0, 0x0($s0)
/* 0F3C */ lw     $t9, GOT_mmFree($gp)
/* 0F40 */ or     $a0, $a1, $zero
/* 0F44 */ jalr   $t9
/* 0F48 */ nop
/* 0F4C */ lw     $gp, 0x20($sp)
/* 0F50 */ lw     $v0, 0x0($s0)
.LF54:
/* 0F54 */ addiu  $t7, $zero, 0x2
/* 0F58 */ beql   $v0, $zero, .LFD4
/* 0F5C */ lw     $ra, 0x24($sp)
/* 0F60 */ sb     $t7, 0x12($v0)
/* 0F64 */ lw     $t8, 0x0($s0)
/* 0F68 */ lw     $t4, GOT_gDLL_newlfx($gp)
/* 0F6C */ or     $a3, $zero, $zero
/* 0F70 */ sh     $zero, 0xE($t8)
/* 0F74 */ lw     $t9, 0x0($s0)
/* 0F78 */ sb     $zero, 0x1B($t9)
/* 0F7C */ lw     $t0, 0x28($sp)
/* 0F80 */ lw     $t2, 0x0($s0)
/* 0F84 */ lbu    $t1, 0xD6($t0)
/* 0F88 */ sh     $t1, 0x10($t2)
/* 0F8C */ lw     $t4, 0x0($t4)
/* 0F90 */ lw     $a2, 0x0($s0)
/* 0F94 */ sw     $zero, 0x14($sp)
/* 0F98 */ sw     $zero, 0x10($sp)
/* 0F9C */ lw     $t5, 0x0($t4)
/* 0FA0 */ lw     $a1, 0x28($sp)
/* 0FA4 */ lw     $t9, 0x4($t5)  # gDLL_newlfx[0]
/* 0FA8 */ or     $a0, $a1, $zero
/* 0FAC */ jalr   $t9
/* 0FB0 */ nop
/* 0FB4 */ lw     $gp, 0x20($sp)
/* 0FB8 */ lw     $a0, 0x0($s0)
/* 0FBC */ lw     $t9, GOT_mmFree($gp)
/* 0FC0 */ jalr   $t9
/* 0FC4 */ nop
/* 0FC8 */ lw     $gp, 0x20($sp)
/* 0FCC */ sw     $zero, 0x0($s0)
/* 0FD0 */ lw     $ra, 0x24($sp)
.LFD4:
/* 0FD4 */ lw     $s0, 0x1C($sp)
/* 0FD8 */ addiu  $sp, $sp, 0x28
/* 0FDC */ jr     $ra
/* 0FE0 */ nop

# export 5
glabel CrackAnimator_getModelFlags
/* 0FE4 */ sw     $a0, 0x0($sp)
/* 0FE8 */ or     $v0, $zero, $zero
/* 0FEC */ jr     $ra
/* 0FF0 */ nop

# export 6
glabel CrackAnimator_getStateSize
/* 0FF4 */ sw     $a0, 0x0($sp)
/* 0FF8 */ sw     $a1, 0x4($sp)
/* 0FFC */ addiu  $v0, $zero, 0x44
/* 1000 */ jr     $ra
/* 1004 */ nop

# stores the distance of each vertex from the line of the crack
glabel CrackAnimator_measure
/* 1008 */ lui    $gp, 0x0
/* 100C */ ori    $gp, $gp, 0x0
/* 1010 */ nop
/* 1014 */ addiu  $sp, $sp, -0x48
/* 1018 */ sw     $s1, 0x1C($sp)
/* 101C */ sw     $s0, 0x18($sp)
/* 1020 */ or     $s0, $a1, $zero
/* 1024 */ or     $s1, $a0, $zero
/* 1028 */ sw     $ra, 0x24($sp)
/* 102C */ sw     $gp, 0x20($sp)
/* 1030 */ lw     $t9, GOT_trackFindBlock($gp)
/* 1034 */ lwc1   $f12, 0xC($s1)
/* 1038 */ lwc1   $f14, 0x10($s1)
/* 103C */ jalr   $t9
/* 1040 */ lw     $a2, 0x14($s1)
/* 1044 */ lw     $gp, 0x20($sp)
/* 1048 */ or     $a0, $v0, $zero
/* 104C */ lw     $t9, GOT_trackGetBlockByIndex($gp)
/* 1050 */ jalr   $t9
/* 1054 */ nop
/* 1058 */ beqz   $v0, .L118C
/* 105C */ lw     $gp, 0x20($sp)
/* 1060 */ lh     $t6, 0x30($v0)
/* 1064 */ andi   $t7, $t6, 0x8
/* 1068 */ beql   $t7, $zero, .L1190
/* 106C */ lw     $ra, 0x24($sp)
/* 1070 */ lw     $at, GOT_D_80092A74($gp)
/* 1074 */ lwc1   $f4, 0x14($s1)
/* 1078 */ lw     $t9, GOT_func_8001647C($gp)
/* 107C */ lwc1   $f6, 0x0($at)
/* 1080 */ lui    $at, 0x4420
/* 1084 */ mtc1   $at, $f10
/* 1088 */ sub.s  $f8, $f4, $f6
/* 108C */ sw     $v0, 0x2C($sp)
/* 1090 */ jalr   $t9
/* 1094 */ div.s  $f12, $f8, $f10
/* 1098 */ mtc1   $v0, $f16
/* 109C */ lui    $at, 0x4420
/* 10A0 */ mtc1   $at, $f4
/* 10A4 */ cvt.s.w $f18, $f16
/* 10A8 */ lw     $gp, 0x20($sp)
/* 10AC */ lw     $a3, 0x2C($sp)
/* 10B0 */ lwc1   $f16, 0x14($s1)
/* 10B4 */ lw     $at, GOT_D_80092A74($gp)
/* 10B8 */ lh     $v1, 0x36($a3)
/* 10BC */ mul.s  $f6, $f18, $f4
/* 10C0 */ lwc1   $f8, 0x0($at)
/* 10C4 */ or     $t0, $zero, $zero
/* 10C8 */ or     $a1, $zero, $zero
/* 10CC */ lui    $at, 0xBF80
/* 10D0 */ lw     $a0, 0xC($a3)
/* 10D4 */ add.s  $f10, $f6, $f8
/* 10D8 */ blez   $v1, .L118C
/* 10DC */ sub.s  $f14, $f16, $f10
/* 10E0 */ mtc1   $at, $f12
/* 10E4 */ mtc1   $zero, $f2
/* 10E8 */ or     $a2, $a0, $zero
.L10EC:
/* 10EC */ lbu    $t8, 0x35($s0)
/* 10F0 */ lbu    $t9, 0x14($a2)
/* 10F4 */ addiu  $t0, $t0, 0x1
/* 10F8 */ bnel   $t8, $t9, .L1184
/* 10FC */ slt    $at, $t0, $v1
/* 1100 */ lh     $v0, 0x4($a2)
/* 1104 */ lh     $t1, 0x1C($a2)
/* 1108 */ sll    $a0, $a1, 2
/* 110C */ slt    $at, $v0, $t1
/* 1110 */ beql   $at, $zero, .L1184
/* 1114 */ slt    $at, $t0, $v1
/* 1118 */ sll    $v1, $v0, 4
/* 111C */ lw     $t2, 0x4($a3)
.L1120:
/* 1120 */ addu   $t3, $t2, $v1
/* 1124 */ lh     $t4, 0x4($t3)
/* 1128 */ mtc1   $t4, $f18
/* 112C */ nop
/* 1130 */ cvt.s.w $f0, $f18
/* 1134 */ sub.s  $f0, $f0, $f14
/* 1138 */ c.lt.s $f0, $f2
/* 113C */ nop
/* 1140 */ bc1fl  .L1154
/* 1144 */ lw     $t5, 0x8($s0)
/* 1148 */ mul.s  $f0, $f0, $f12
/* 114C */ nop
/* 1150 */ lw     $t5, 0x8($s0)
.L1154:
/* 1154 */ addiu  $v0, $v0, 0x1
/* 1158 */ addiu  $v1, $v1, 0x10
/* 115C */ addu   $t6, $t5, $a0
/* 1160 */ swc1   $f0, 0x0($t6)
/* 1164 */ lh     $t7, 0x1C($a2)
/* 1168 */ addiu  $a0, $a0, 0x4
/* 116C */ addiu  $a1, $a1, 0x1
/* 1170 */ slt    $at, $v0, $t7
/* 1174 */ bnel   $at, $zero, .L1120
/* 1178 */ lw     $t2, 0x4($a3)
/* 117C */ lh     $v1, 0x36($a3)
/* 1180 */ slt    $at, $t0, $v1
.L1184:
/* 1184 */ bnez   $at, .L10EC
/* 1188 */ addiu  $a2, $a2, 0x18
.L118C:
/* 118C */ lw     $ra, 0x24($sp)
.L1190:
/* 1190 */ lw     $s0, 0x18($sp)
/* 1194 */ lw     $s1, 0x1C($sp)
/* 1198 */ jr     $ra
/* 119C */ addiu  $sp, $sp, 0x48

# player crosses the crack: message 0x60003 with a point 20 beside it; with bit 0x1D9 set only bit 0x468
glabel CrackAnimator_checkPlayer
/* 11A0 */ lui    $gp, 0x0
/* 11A4 */ ori    $gp, $gp, 0x0
/* 11A8 */ nop
/* 11AC */ addiu  $sp, $sp, -0xA0
/* 11B0 */ mtc1   $zero, $f2
/* 11B4 */ sw     $ra, 0x2C($sp)
/* 11B8 */ sw     $gp, 0x28($sp)
/* 11BC */ sw     $s0, 0x24($sp)
/* 11C0 */ sw     $a0, 0xA0($sp)
/* 11C4 */ lwc1   $f0, 0x18($a1)
/* 11C8 */ lui    $at, 0x41A0
/* 11CC */ c.le.s $f0, $f2
/* 11D0 */ nop
/* 11D4 */ bc1tl  .L1530
/* 11D8 */ lw     $ra, 0x2C($sp)
/* 11DC */ mtc1   $at, $f4
/* 11E0 */ lw     $t6, 0xA0($sp)
/* 11E4 */ sub.s  $f16, $f0, $f4
/* 11E8 */ c.le.s $f16, $f2
/* 11EC */ nop
/* 11F0 */ bc1tl  .L1530
/* 11F4 */ lw     $ra, 0x2C($sp)
/* 11F8 */ lw     $t9, GOT_sinCosF_B($gp)
/* 11FC */ lh     $a0, 0x0($t6)
/* 1200 */ swc1   $f16, 0x9C($sp)
/* 1204 */ jalr   $t9
/* 1208 */ nop
/* 120C */ lw     $gp, 0x28($sp)
/* 1210 */ lw     $t7, 0xA0($sp)
/* 1214 */ swc1   $f0, 0x80($sp)
/* 1218 */ lw     $t9, GOT_sinCosF_A($gp)
/* 121C */ lh     $a0, 0x0($t7)
/* 1220 */ jalr   $t9
/* 1224 */ nop
/* 1228 */ lw     $v0, 0xA0($sp)
/* 122C */ swc1   $f0, 0x7C($sp)
/* 1230 */ lwc1   $f8, 0x80($sp)
/* 1234 */ lwc1   $f6, 0xC($v0)
/* 1238 */ lwc1   $f4, 0x14($v0)
/* 123C */ lw     $gp, 0x28($sp)
/* 1240 */ mul.s  $f10, $f6, $f8
/* 1244 */ lw     $t9, GOT_objGetPlayer($gp)
/* 1248 */ mul.s  $f6, $f4, $f0
/* 124C */ add.s  $f8, $f10, $f6
/* 1250 */ neg.s  $f4, $f8
/* 1254 */ jalr   $t9
/* 1258 */ swc1   $f4, 0x78($sp)
/* 125C */ lw     $gp, 0x28($sp)
/* 1260 */ lwc1   $f16, 0x9C($sp)
/* 1264 */ beqz   $v0, .L152C
/* 1268 */ or     $s0, $v0, $zero
/* 126C */ lw     $v1, 0xA0($sp)
/* 1270 */ lwc1   $f10, 0x10($v0)
/* 1274 */ lui    $at, 0x4120
/* 1278 */ lwc1   $f6, 0x10($v1)
/* 127C */ mtc1   $at, $f18
/* 1280 */ lui    $at, 0x41A0
/* 1284 */ sub.s  $f0, $f10, $f6
/* 1288 */ c.lt.s $f0, $f18
/* 128C */ nop
/* 1290 */ bc1fl  .L1530
/* 1294 */ lw     $ra, 0x2C($sp)
/* 1298 */ mtc1   $at, $f8
/* 129C */ nop
/* 12A0 */ add.s  $f4, $f18, $f8
/* 12A4 */ neg.s  $f10, $f4
/* 12A8 */ c.lt.s $f10, $f0
/* 12AC */ nop
/* 12B0 */ bc1fl  .L1530
/* 12B4 */ lw     $ra, 0x2C($sp)
/* 12B8 */ lwc1   $f12, 0xC($v0)
/* 12BC */ lwc1   $f6, 0xC($v1)
/* 12C0 */ lwc1   $f14, 0x14($v0)
/* 12C4 */ lwc1   $f8, 0x14($v1)
/* 12C8 */ sub.s  $f0, $f12, $f6
/* 12CC */ sub.s  $f2, $f14, $f8
/* 12D0 */ mul.s  $f4, $f0, $f0
/* 12D4 */ nop
/* 12D8 */ mul.s  $f10, $f2, $f2
/* 12DC */ add.s  $f6, $f4, $f10
/* 12E0 */ mul.s  $f8, $f16, $f16
/* 12E4 */ lwc1   $f4, 0x80($sp)
/* 12E8 */ c.lt.s $f6, $f8
/* 12EC */ lwc1   $f6, 0x7C($sp)
/* 12F0 */ bc1f   .L152C
/* 12F4 */ nop
/* 12F8 */ mul.s  $f10, $f12, $f4
/* 12FC */ lwc1   $f16, 0x78($sp)
/* 1300 */ mul.s  $f8, $f6, $f14
/* 1304 */ mtc1   $zero, $f6
/* 1308 */ add.s  $f4, $f10, $f8
/* 130C */ add.s  $f0, $f4, $f16
/* 1310 */ c.lt.s $f0, $f6
/* 1314 */ nop
/* 1318 */ bc1fl  .L1324
/* 131C */ c.lt.s $f0, $f18
/* 1320 */ c.lt.s $f0, $f18
.L1324:
/* 1324 */ nop
/* 1328 */ bc1fl  .L1530
/* 132C */ lw     $ra, 0x2C($sp)
/* 1330 */ neg.s  $f10, $f18
/* 1334 */ lwc1   $f4, 0x80($sp)
/* 1338 */ c.lt.s $f10, $f0
/* 133C */ nop
/* 1340 */ bc1fl  .L1530
/* 1344 */ lw     $ra, 0x2C($sp)
/* 1348 */ lwc1   $f8, 0x80($v0)
/* 134C */ lwc1   $f10, 0x7C($sp)
/* 1350 */ lui    $at, 0x41A0
/* 1354 */ mul.s  $f6, $f8, $f4
/* 1358 */ lwc1   $f8, 0x88($v0)
/* 135C */ mul.s  $f4, $f10, $f8
/* 1360 */ mtc1   $zero, $f8
/* 1364 */ add.s  $f10, $f6, $f4
/* 1368 */ add.s  $f0, $f10, $f16
/* 136C */ c.lt.s $f0, $f8
/* 1370 */ nop
/* 1374 */ bc1fl  .L1390
/* 1378 */ mtc1   $at, $f4
/* 137C */ lui    $at, 0xC1A0
/* 1380 */ mtc1   $at, $f6
/* 1384 */ b      .L1398
/* 1388 */ swc1   $f6, 0x70($sp)
/* 138C */ mtc1   $at, $f4
.L1390:
/* 1390 */ nop
/* 1394 */ swc1   $f4, 0x70($sp)
.L1398:
/* 1398 */ lw     $t9, GOT_bitTableGet($gp)
/* 139C */ addiu  $a0, $zero, 0x1D9
/* 13A0 */ jalr   $t9
/* 13A4 */ nop
/* 13A8 */ bnez   $v0, .L1514
/* 13AC */ lw     $gp, 0x28($sp)
/* 13B0 */ lw     $t8, GOT_gDLL_amsfx($gp)
/* 13B4 */ sw     $zero, 0x10($sp)
/* 13B8 */ sw     $zero, 0x14($sp)
/* 13BC */ lw     $t8, 0x0($t8)
/* 13C0 */ sw     $zero, 0x18($sp)
/* 13C4 */ lw     $a0, 0xA0($sp)
/* 13C8 */ lw     $t9, 0x0($t8)
/* 13CC */ addiu  $a1, $zero, 0x228
/* 13D0 */ addiu  $a2, $zero, 0x7F
/* 13D4 */ lw     $t9, 0xC($t9)  # gDLL_amsfx[2]
/* 13D8 */ or     $a3, $zero, $zero
/* 13DC */ jalr   $t9
/* 13E0 */ nop
/* 13E4 */ lw     $gp, 0x28($sp)
/* 13E8 */ or     $v1, $zero, $zero
.L13EC:
/* 13EC */ lw     $t1, GOT_gDLL_partfx($gp)
/* 13F0 */ addiu  $t0, $zero, -0x1
/* 13F4 */ sw     $t0, 0x10($sp)
/* 13F8 */ lw     $t1, 0x0($t1)
/* 13FC */ sw     $zero, 0x14($sp)
/* 1400 */ sh     $v1, 0x3A($sp)
/* 1404 */ lw     $t2, 0x0($t1)
/* 1408 */ or     $a0, $s0, $zero
/* 140C */ addiu  $a1, $zero, 0x2A9
/* 1410 */ lw     $t9, 0x8($t2)  # gDLL_partfx[1]
/* 1414 */ or     $a2, $zero, $zero
/* 1418 */ addiu  $a3, $zero, 0x4
/* 141C */ jalr   $t9
/* 1420 */ nop
/* 1424 */ lh     $v1, 0x3A($sp)
/* 1428 */ lw     $gp, 0x28($sp)
/* 142C */ addiu  $v1, $v1, 0x1
/* 1430 */ sll    $t3, $v1, 16
/* 1434 */ sra    $v1, $t3, 16
/* 1438 */ slti   $at, $v1, 0x8
/* 143C */ bnez   $at, .L13EC
/* 1440 */ nop
/* 1444 */ lwc1   $f10, 0xC($s0)
/* 1448 */ lwc1   $f0, 0x70($sp)
/* 144C */ lwc1   $f4, 0x80($sp)
/* 1450 */ swc1   $f10, 0x48($sp)
/* 1454 */ lwc1   $f8, 0x14($s0)
/* 1458 */ mul.s  $f10, $f4, $f0
/* 145C */ lw     $at, GOT_ro($gp)
/* 1460 */ swc1   $f8, 0x50($sp)
/* 1464 */ lwc1   $f6, 0xC($s0)
/* 1468 */ lwc1   $f2, %lo(ro_8)($at)
/* 146C */ lw     $t5, 0xA0($sp)
/* 1470 */ or     $a0, $s0, $zero
/* 1474 */ add.s  $f8, $f6, $f10
/* 1478 */ lwc1   $f6, 0x7C($sp)
/* 147C */ lui    $a1, 0x6
/* 1480 */ mul.s  $f10, $f6, $f0
/* 1484 */ swc1   $f8, 0x48($sp)
/* 1488 */ lwc1   $f6, 0x48($sp)
/* 148C */ lwc1   $f4, 0x14($s0)
/* 1490 */ c.lt.s $f6, $f2
/* 1494 */ add.s  $f8, $f4, $f10
/* 1498 */ bc1t   .L14B8
/* 149C */ swc1   $f8, 0x50($sp)
/* 14A0 */ lw     $at, GOT_ro($gp)
/* 14A4 */ lwc1   $f4, %lo(ro_C)($at)
/* 14A8 */ c.lt.s $f4, $f6
/* 14AC */ nop
/* 14B0 */ bc1fl  .L14C4
/* 14B4 */ lwc1   $f0, 0x50($sp)
.L14B8:
/* 14B8 */ lwc1   $f10, 0xC($t5)
/* 14BC */ swc1   $f10, 0x48($sp)
/* 14C0 */ lwc1   $f0, 0x50($sp)
.L14C4:
/* 14C4 */ lw     $t6, 0xA0($sp)
/* 14C8 */ c.lt.s $f0, $f2
/* 14CC */ nop
/* 14D0 */ bc1tl  .L14F4
/* 14D4 */ lwc1   $f4, 0x14($t6)
/* 14D8 */ lw     $at, GOT_ro($gp)
/* 14DC */ lwc1   $f8, %lo(ro_10)($at)
/* 14E0 */ c.lt.s $f8, $f0
/* 14E4 */ nop
/* 14E8 */ bc1f   .L14F8
/* 14EC */ nop
/* 14F0 */ lwc1   $f4, 0x14($t6)
.L14F4:
/* 14F4 */ swc1   $f4, 0x50($sp)
.L14F8:
/* 14F8 */ lw     $t9, GOT_objSendMessage($gp)
/* 14FC */ ori    $a1, $a1, 0x3
/* 1500 */ addiu  $a2, $sp, 0x3C
/* 1504 */ jalr   $t9
/* 1508 */ or     $a3, $zero, $zero
/* 150C */ b      .L152C
/* 1510 */ lw     $gp, 0x28($sp)
.L1514:
/* 1514 */ lw     $t9, GOT_bitTableSet($gp)
/* 1518 */ addiu  $a0, $zero, 0x468
/* 151C */ addiu  $a1, $zero, 0x1
/* 1520 */ jalr   $t9
/* 1524 */ nop
/* 1528 */ lw     $gp, 0x28($sp)
.L152C:
/* 152C */ lw     $ra, 0x2C($sp)
.L1530:
/* 1530 */ lw     $s0, 0x24($sp)
/* 1534 */ addiu  $sp, $sp, 0xA0
/* 1538 */ jr     $ra
/* 153C */ nop

dll_rodata
ro_0:
    .word 0x3DB851EC  # 0.09f
ro_4:
    .word 0x3B449BA6  # 0.003f
ro_8:
    .word 0xC77FFF00  # -65535f
ro_C:
    .word 0x477FFF00  # 65535f
ro_10:
    .word 0x477FFF00  # 65535f
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000

dll_data
data_0:
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
