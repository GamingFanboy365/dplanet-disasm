# DLL 530 (id 0x8141): DIMLavaBallGene (objects: DIMLavaBallGene)
# text 0x630, rodata 0x0, data 0x0, bss 0x0
.include "dll.inc"

dll_header 9, 1, 0
dll_ctor   DIMLavaBallGene_ctor
dll_dtor   DIMLavaBallGene_dtor
dll_export DIMLavaBallGene_setup  # 0
dll_export DIMLavaBallGene_control  # 1
dll_export DIMLavaBallGene_update  # 2
dll_export DIMLavaBallGene_print  # 3
dll_export DIMLavaBallGene_free  # 4
dll_export DIMLavaBallGene_getModelFlags  # 5
dll_export DIMLavaBallGene_getStateSize  # 6
dll_export DIMLavaBallGene_startLight  # 7
dll_export DIMLavaBallGene_endLight  # 8
dll_header_end

dll_got
got_import bitTableGet, 0x10
got_import mmAlloc, 0x14
got_import queueReadFilePart, 0x18
got_import objNewPlacement, 0x1C
got_import objSetupObject, 0x20
got_import D_8008C950, 0x24
got_import objDrawModel, 0x28
got_import gDLL_newlfx, 0x2C
got_import mmFree, 0x30
got_import objFreeObject, 0x34
dll_gp_relocs
    .word DIMLavaBallGene_setup
    .word DIMLavaBallGene_control
    .word DIMLavaBallGene_print
    .word DIMLavaBallGene_free
    .word DIMLavaBallGene_startLight
    .word DIMLavaBallGene_endLight
dll_data_relocs
dll_got_end

dll_text

glabel DIMLavaBallGene_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel DIMLavaBallGene_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel DIMLavaBallGene_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x20
/* 0028 */ sw     $ra, 0x1C($sp)
/* 002C */ sw     $gp, 0x18($sp)
/* 0030 */ sw     $s0, 0x14($sp)
/* 0034 */ sw     $a2, 0x28($sp)
/* 0038 */ or     $a3, $a0, $zero
/* 003C */ lbu    $t6, 0x1C($a1)
/* 0040 */ lw     $s0, 0xB8($a3)
/* 0044 */ sll    $t7, $t6, 8
/* 0048 */ sh     $t7, 0x0($a3)
/* 004C */ lh     $t8, 0x18($a1)
/* 0050 */ sh     $zero, 0xC($s0)
/* 0054 */ sh     $t8, 0xE($s0)
/* 0058 */ lbu    $t9, 0x1D($a1)
/* 005C */ sh     $t9, 0x10($s0)
/* 0060 */ lw     $t9, GOT_bitTableGet($gp)
/* 0064 */ lh     $a0, 0x22($a1)
/* 0068 */ sw     $a3, 0x20($sp)
/* 006C */ jalr   $t9
/* 0070 */ sw     $a1, 0x24($sp)
/* 0074 */ lw     $a1, 0x24($sp)
/* 0078 */ lw     $gp, 0x18($sp)
/* 007C */ sb     $v0, 0x14($s0)
/* 0080 */ lh     $t0, 0x24($a1)
/* 0084 */ addiu  $at, $zero, -0x1
/* 0088 */ andi   $t1, $v0, 0xFF
/* 008C */ bnel   $t0, $at, .LA4
/* 0090 */ lh     $t3, 0x10($s0)
/* 0094 */ bnez   $t1, .LA0
/* 0098 */ addiu  $t2, $zero, 0x1
/* 009C */ sb     $t2, 0x17($s0)
.LA0:
/* 00A0 */ lh     $t3, 0x10($s0)
.LA4:
/* 00A4 */ lw     $t4, 0x28($sp)
/* 00A8 */ beql   $t3, $zero, .LF8
/* 00AC */ lw     $v0, 0x20($sp)
/* 00B0 */ bnel   $t4, $zero, .LF8
/* 00B4 */ lw     $v0, 0x20($sp)
/* 00B8 */ lw     $t9, GOT_mmAlloc($gp)
/* 00BC */ addiu  $a0, $zero, 0x28
/* 00C0 */ addiu  $a1, $zero, 0xE
/* 00C4 */ jalr   $t9
/* 00C8 */ or     $a2, $zero, $zero
/* 00CC */ lw     $gp, 0x18($sp)
/* 00D0 */ sw     $v0, 0x0($s0)
/* 00D4 */ addiu  $a0, $zero, 0x28
/* 00D8 */ lw     $t9, GOT_mmAlloc($gp)
/* 00DC */ addiu  $a1, $zero, 0xE
/* 00E0 */ or     $a2, $zero, $zero
/* 00E4 */ jalr   $t9
/* 00E8 */ nop
/* 00EC */ lw     $gp, 0x18($sp)
/* 00F0 */ sw     $v0, 0x4($s0)
/* 00F4 */ lw     $v0, 0x20($sp)
.LF8:
/* 00F8 */ lhu    $t5, 0xB0($v0)
/* 00FC */ ori    $t6, $t5, 0x6000
/* 0100 */ sh     $t6, 0xB0($v0)
/* 0104 */ lw     $ra, 0x1C($sp)
/* 0108 */ lw     $s0, 0x14($sp)
/* 010C */ jr     $ra
/* 0110 */ addiu  $sp, $sp, 0x20

# export 1
glabel DIMLavaBallGene_control
/* 0114 */ lui    $gp, 0x0
/* 0118 */ ori    $gp, $gp, 0x0
/* 011C */ nop
/* 0120 */ addiu  $sp, $sp, -0x40
/* 0124 */ sw     $ra, 0x2C($sp)
/* 0128 */ sw     $gp, 0x28($sp)
/* 012C */ sw     $s1, 0x24($sp)
/* 0130 */ sw     $s0, 0x20($sp)
/* 0134 */ sw     $a0, 0x40($sp)
/* 0138 */ lw     $t6, 0x40($sp)
/* 013C */ lw     $s0, 0xB8($t6)
/* 0140 */ lw     $s1, 0x4C($t6)
/* 0144 */ lh     $v0, 0x10($s0)
/* 0148 */ beqz   $v0, .L1B0
/* 014C */ nop
/* 0150 */ lbu    $t7, 0x15($s0)
/* 0154 */ sll    $a2, $v0, 2
/* 0158 */ addu   $a2, $a2, $v0
/* 015C */ bnez   $t7, .L1B0
/* 0160 */ addiu  $a1, $zero, 0xC
/* 0164 */ lw     $t9, GOT_queueReadFilePart($gp)
/* 0168 */ lw     $a0, 0x0($s0)
/* 016C */ sll    $a2, $a2, 3
/* 0170 */ jalr   $t9
/* 0174 */ addiu  $a3, $zero, 0x28
/* 0178 */ lw     $gp, 0x28($sp)
/* 017C */ lh     $a2, 0x10($s0)
/* 0180 */ lw     $a0, 0x4($s0)
/* 0184 */ lw     $t9, GOT_queueReadFilePart($gp)
/* 0188 */ sll    $t8, $a2, 2
/* 018C */ addu   $t8, $t8, $a2
/* 0190 */ sll    $t8, $t8, 3
/* 0194 */ addiu  $a2, $t8, 0x28
/* 0198 */ addiu  $a1, $zero, 0xC
/* 019C */ jalr   $t9
/* 01A0 */ addiu  $a3, $zero, 0x28
/* 01A4 */ lw     $gp, 0x28($sp)
/* 01A8 */ addiu  $t9, $zero, 0x1
/* 01AC */ sb     $t9, 0x15($s0)
.L1B0:
/* 01B0 */ lw     $t9, GOT_bitTableGet($gp)
/* 01B4 */ lh     $a0, 0x24($s1)
/* 01B8 */ jalr   $t9
/* 01BC */ nop
/* 01C0 */ lbu    $t0, 0x17($s0)
/* 01C4 */ lw     $gp, 0x28($sp)
/* 01C8 */ sb     $v0, 0x16($s0)
/* 01CC */ beql   $t0, $zero, .L208
/* 01D0 */ lw     $v1, 0x8($s0)
/* 01D4 */ lw     $t9, GOT_bitTableGet($gp)
/* 01D8 */ lh     $a0, 0x1E($s1)
/* 01DC */ jalr   $t9
/* 01E0 */ nop
/* 01E4 */ beqz   $v0, .L200
/* 01E8 */ lw     $gp, 0x28($sp)
/* 01EC */ addiu  $t1, $zero, 0x1
/* 01F0 */ sb     $t1, 0x16($s0)
/* 01F4 */ sb     $zero, 0x17($s0)
/* 01F8 */ b      .L204
/* 01FC */ sh     $zero, 0xC($s0)
.L200:
/* 0200 */ sb     $zero, 0x16($s0)
.L204:
/* 0204 */ lw     $v1, 0x8($s0)
.L208:
/* 0208 */ bnez   $v1, .L2B8
/* 020C */ nop
/* 0210 */ lw     $t9, GOT_objNewPlacement($gp)
/* 0214 */ addiu  $a0, $zero, 0x24
/* 0218 */ addiu  $a1, $zero, 0x18D
/* 021C */ jalr   $t9
/* 0220 */ nop
/* 0224 */ lw     $v1, 0x40($sp)
/* 0228 */ lw     $gp, 0x28($sp)
/* 022C */ addiu  $t2, $zero, 0x9
/* 0230 */ addiu  $t3, $zero, 0x2
/* 0234 */ addiu  $t4, $zero, 0xFF
/* 0238 */ addiu  $t5, $zero, 0x4
/* 023C */ addiu  $t6, $zero, 0x50
/* 0240 */ sb     $t2, 0x2($v0)
/* 0244 */ sb     $t3, 0x4($v0)
/* 0248 */ sb     $t4, 0x6($v0)
/* 024C */ sb     $t5, 0x5($v0)
/* 0250 */ sb     $t6, 0x7($v0)
/* 0254 */ lwc1   $f4, 0xC($v1)
/* 0258 */ or     $a0, $v0, $zero
/* 025C */ addiu  $a1, $zero, 0x5
/* 0260 */ swc1   $f4, 0x8($v0)
/* 0264 */ lwc1   $f6, 0x10($v1)
/* 0268 */ addiu  $a3, $zero, -0x1
/* 026C */ swc1   $f6, 0xC($v0)
/* 0270 */ lwc1   $f8, 0x14($v1)
/* 0274 */ swc1   $f8, 0x10($v0)
/* 0278 */ lbu    $t7, 0x1C($s1)
/* 027C */ sb     $t7, 0x18($v0)
/* 0280 */ lbu    $t8, 0x1A($s1)
/* 0284 */ sh     $t8, 0x1A($v0)
/* 0288 */ lbu    $t9, 0x1B($s1)
/* 028C */ sh     $t9, 0x1C($v0)
/* 0290 */ lw     $t0, 0x14($s1)
/* 0294 */ sw     $t0, 0x14($v0)
/* 0298 */ lw     $t9, GOT_objSetupObject($gp)
/* 029C */ lb     $a2, 0xAC($v1)
/* 02A0 */ sw     $zero, 0x10($sp)
/* 02A4 */ jalr   $t9
/* 02A8 */ nop
/* 02AC */ lw     $gp, 0x28($sp)
/* 02B0 */ sw     $v0, 0x8($s0)
/* 02B4 */ or     $v1, $v0, $zero
.L2B8:
/* 02B8 */ lw     $t2, GOT_D_8008C950($gp)
/* 02BC */ lh     $t1, 0xC($s0)
/* 02C0 */ lbu    $t2, 0x0($t2)
/* 02C4 */ subu   $t3, $t1, $t2
/* 02C8 */ sh     $t3, 0xC($s0)
/* 02CC */ lh     $t4, 0xC($s0)
/* 02D0 */ bgtzl  $t4, .L378
/* 02D4 */ lw     $ra, 0x2C($sp)
/* 02D8 */ sw     $v1, 0x30($sp)
/* 02DC */ lw     $t5, 0x68($v1)
/* 02E0 */ or     $a0, $v1, $zero
/* 02E4 */ lw     $t6, 0x0($t5)
/* 02E8 */ lw     $t9, 0x24($t6)
/* 02EC */ jalr   $t9
/* 02F0 */ nop
/* 02F4 */ lw     $gp, 0x28($sp)
/* 02F8 */ beqz   $v0, .L374
/* 02FC */ lw     $a3, 0x30($sp)
/* 0300 */ lbu    $t7, 0x16($s0)
/* 0304 */ beql   $t7, $zero, .L370
/* 0308 */ lh     $t3, 0xE($s0)
/* 030C */ lw     $t9, GOT_bitTableGet($gp)
/* 0310 */ lh     $a0, 0x1E($s1)
/* 0314 */ sw     $a3, 0x30($sp)
/* 0318 */ jalr   $t9
/* 031C */ nop
/* 0320 */ lw     $gp, 0x28($sp)
/* 0324 */ beqz   $v0, .L348
/* 0328 */ lw     $a3, 0x30($sp)
/* 032C */ lbu    $t8, 0x14($s0)
/* 0330 */ addiu  $t0, $zero, 0x1
/* 0334 */ bnel   $t8, $zero, .L34C
/* 0338 */ lbu    $a1, 0x1A($s1)
/* 033C */ lbu    $a1, 0x20($s1)
/* 0340 */ b      .L34C
/* 0344 */ sb     $t0, 0x14($s0)
.L348:
/* 0348 */ lbu    $a1, 0x1A($s1)
.L34C:
/* 034C */ lw     $t1, 0x68($a3)
/* 0350 */ or     $a0, $a3, $zero
/* 0354 */ lbu    $a2, 0x1B($s1)
/* 0358 */ lw     $t2, 0x0($t1)
/* 035C */ lw     $t9, 0x20($t2)
/* 0360 */ jalr   $t9
/* 0364 */ nop
/* 0368 */ lw     $gp, 0x28($sp)
/* 036C */ lh     $t3, 0xE($s0)
.L370:
/* 0370 */ sh     $t3, 0xC($s0)
.L374:
/* 0374 */ lw     $ra, 0x2C($sp)
.L378:
/* 0378 */ lw     $s0, 0x20($sp)
/* 037C */ lw     $s1, 0x24($sp)
/* 0380 */ jr     $ra
/* 0384 */ addiu  $sp, $sp, 0x40

# export 2
glabel DIMLavaBallGene_update
/* 0388 */ sw     $a0, 0x0($sp)
/* 038C */ jr     $ra
/* 0390 */ nop

# export 3
glabel DIMLavaBallGene_print
/* 0394 */ lui    $gp, 0x0
/* 0398 */ ori    $gp, $gp, 0x0
/* 039C */ nop
/* 03A0 */ addiu  $sp, $sp, -0x28
/* 03A4 */ sw     $ra, 0x24($sp)
/* 03A8 */ sw     $gp, 0x20($sp)
/* 03AC */ lb     $t6, 0x3F($sp)
/* 03B0 */ lw     $t7, 0x38($sp)
/* 03B4 */ lui    $at, 0x3F80
/* 03B8 */ beql   $t6, $zero, .L3DC
/* 03BC */ lw     $ra, 0x24($sp)
/* 03C0 */ lw     $t9, GOT_objDrawModel($gp)
/* 03C4 */ mtc1   $at, $f18
/* 03C8 */ sw     $t7, 0x10($sp)
/* 03CC */ jalr   $t9
/* 03D0 */ swc1   $f18, 0x14($sp)
/* 03D4 */ lw     $gp, 0x20($sp)
/* 03D8 */ lw     $ra, 0x24($sp)
.L3DC:
/* 03DC */ addiu  $sp, $sp, 0x28
/* 03E0 */ jr     $ra
/* 03E4 */ nop

# export 4
glabel DIMLavaBallGene_free
/* 03E8 */ lui    $gp, 0x0
/* 03EC */ ori    $gp, $gp, 0x0
/* 03F0 */ nop
/* 03F4 */ addiu  $sp, $sp, -0x30
/* 03F8 */ sw     $ra, 0x24($sp)
/* 03FC */ sw     $gp, 0x20($sp)
/* 0400 */ sw     $a1, 0x34($sp)
/* 0404 */ lw     $v0, 0xB8($a0)
/* 0408 */ lh     $t6, 0x10($v0)
/* 040C */ beql   $t6, $zero, .L4A4
/* 0410 */ lw     $t0, 0x34($sp)
/* 0414 */ lh     $t7, 0x12($v0)
/* 0418 */ beql   $t7, $zero, .L4A4
/* 041C */ lw     $t0, 0x34($sp)
/* 0420 */ lw     $t8, GOT_gDLL_newlfx($gp)
/* 0424 */ lw     $a2, 0x4($v0)
/* 0428 */ sw     $v0, 0x2C($sp)
/* 042C */ lw     $t8, 0x0($t8)
/* 0430 */ sw     $zero, 0x14($sp)
/* 0434 */ sw     $zero, 0x10($sp)
/* 0438 */ lw     $t9, 0x0($t8)
/* 043C */ or     $a1, $a0, $zero
/* 0440 */ or     $a3, $zero, $zero
/* 0444 */ lw     $t9, 0x4($t9)  # gDLL_newlfx[0]
/* 0448 */ jalr   $t9
/* 044C */ nop
/* 0450 */ lw     $v0, 0x2C($sp)
/* 0454 */ lw     $gp, 0x20($sp)
/* 0458 */ lw     $a0, 0x0($v0)
/* 045C */ beql   $a0, $zero, .L480
/* 0460 */ lw     $a0, 0x4($v0)
/* 0464 */ lw     $t9, GOT_mmFree($gp)
/* 0468 */ sw     $v0, 0x2C($sp)
/* 046C */ jalr   $t9
/* 0470 */ nop
/* 0474 */ lw     $gp, 0x20($sp)
/* 0478 */ lw     $v0, 0x2C($sp)
/* 047C */ lw     $a0, 0x4($v0)
.L480:
/* 0480 */ beql   $a0, $zero, .L4A4
/* 0484 */ lw     $t0, 0x34($sp)
/* 0488 */ lw     $t9, GOT_mmFree($gp)
/* 048C */ sw     $v0, 0x2C($sp)
/* 0490 */ jalr   $t9
/* 0494 */ nop
/* 0498 */ lw     $gp, 0x20($sp)
/* 049C */ lw     $v0, 0x2C($sp)
/* 04A0 */ lw     $t0, 0x34($sp)
.L4A4:
/* 04A4 */ bnel   $t0, $zero, .L4CC
/* 04A8 */ lw     $ra, 0x24($sp)
/* 04AC */ lw     $a0, 0x8($v0)
/* 04B0 */ beql   $a0, $zero, .L4CC
/* 04B4 */ lw     $ra, 0x24($sp)
/* 04B8 */ lw     $t9, GOT_objFreeObject($gp)
/* 04BC */ jalr   $t9
/* 04C0 */ nop
/* 04C4 */ lw     $gp, 0x20($sp)
/* 04C8 */ lw     $ra, 0x24($sp)
.L4CC:
/* 04CC */ addiu  $sp, $sp, 0x30
/* 04D0 */ jr     $ra
/* 04D4 */ nop

# export 5
glabel DIMLavaBallGene_getModelFlags
/* 04D8 */ sw     $a0, 0x0($sp)
/* 04DC */ or     $v0, $zero, $zero
/* 04E0 */ jr     $ra
/* 04E4 */ nop

# export 6
glabel DIMLavaBallGene_getStateSize
/* 04E8 */ sw     $a0, 0x0($sp)
/* 04EC */ sw     $a1, 0x4($sp)
/* 04F0 */ addiu  $v0, $zero, 0x18
/* 04F4 */ jr     $ra
/* 04F8 */ nop

# Starts the first light action for a ball; true if it did.
# export 7
glabel DIMLavaBallGene_startLight
/* 04FC */ lui    $gp, 0x0
/* 0500 */ ori    $gp, $gp, 0x0
/* 0504 */ nop
/* 0508 */ addiu  $sp, $sp, -0x30
/* 050C */ sw     $ra, 0x24($sp)
/* 0510 */ sw     $gp, 0x20($sp)
/* 0514 */ sw     $a1, 0x34($sp)
/* 0518 */ lw     $v1, 0xB8($a0)
/* 051C */ lh     $t6, 0x10($v1)
/* 0520 */ bnel   $t6, $zero, .L534
/* 0524 */ lh     $t7, 0x12($v1)
/* 0528 */ b      .L58C
/* 052C */ or     $v0, $zero, $zero
/* 0530 */ lh     $t7, 0x12($v1)
.L534:
/* 0534 */ or     $v0, $zero, $zero
/* 0538 */ bnez   $t7, .L58C
/* 053C */ nop
/* 0540 */ lw     $t9, GOT_gDLL_newlfx($gp)
/* 0544 */ lw     $a2, 0x0($v1)
/* 0548 */ sw     $v1, 0x2C($sp)
/* 054C */ lw     $t9, 0x0($t9)
/* 0550 */ sw     $zero, 0x14($sp)
/* 0554 */ sw     $zero, 0x10($sp)
/* 0558 */ lw     $t0, 0x0($t9)
/* 055C */ lw     $a1, 0x34($sp)
/* 0560 */ or     $a3, $zero, $zero
/* 0564 */ lw     $t9, 0x4($t0)  # gDLL_newlfx[0]
/* 0568 */ or     $a0, $a1, $zero
/* 056C */ jalr   $t9
/* 0570 */ nop
/* 0574 */ lw     $v1, 0x2C($sp)
/* 0578 */ lw     $gp, 0x20($sp)
/* 057C */ addiu  $t1, $zero, 0x1
/* 0580 */ addiu  $v0, $zero, 0x1
/* 0584 */ b      .L58C
/* 0588 */ sh     $t1, 0x12($v1)
.L58C:
/* 058C */ lw     $ra, 0x24($sp)
/* 0590 */ addiu  $sp, $sp, 0x30
/* 0594 */ jr     $ra
/* 0598 */ nop

# Starts the second light action for a ball that comes down.
# export 8
glabel DIMLavaBallGene_endLight
/* 059C */ lui    $gp, 0x0
/* 05A0 */ ori    $gp, $gp, 0x0
/* 05A4 */ nop
/* 05A8 */ addiu  $sp, $sp, -0x30
/* 05AC */ sw     $ra, 0x24($sp)
/* 05B0 */ sw     $gp, 0x20($sp)
/* 05B4 */ sw     $a1, 0x34($sp)
/* 05B8 */ lw     $v0, 0xB8($a0)
/* 05BC */ lh     $t6, 0x10($v0)
/* 05C0 */ beql   $t6, $zero, .L618
/* 05C4 */ lw     $ra, 0x24($sp)
/* 05C8 */ lh     $t7, 0x12($v0)
/* 05CC */ beql   $t7, $zero, .L618
/* 05D0 */ lw     $ra, 0x24($sp)
/* 05D4 */ lw     $t9, GOT_gDLL_newlfx($gp)
/* 05D8 */ lw     $a2, 0x4($v0)
/* 05DC */ sw     $v0, 0x2C($sp)
/* 05E0 */ lw     $t9, 0x0($t9)
/* 05E4 */ sw     $zero, 0x14($sp)
/* 05E8 */ sw     $zero, 0x10($sp)
/* 05EC */ lw     $t0, 0x0($t9)
/* 05F0 */ lw     $a1, 0x34($sp)
/* 05F4 */ or     $a3, $zero, $zero
/* 05F8 */ lw     $t9, 0x4($t0)  # gDLL_newlfx[0]
/* 05FC */ or     $a0, $a1, $zero
/* 0600 */ jalr   $t9
/* 0604 */ nop
/* 0608 */ lw     $v0, 0x2C($sp)
/* 060C */ lw     $gp, 0x20($sp)
/* 0610 */ sh     $zero, 0x12($v0)
/* 0614 */ lw     $ra, 0x24($sp)
.L618:
/* 0618 */ addiu  $sp, $sp, 0x30
/* 061C */ jr     $ra
/* 0620 */ nop
/* 0624 */ nop
/* 0628 */ nop
/* 062C */ nop
