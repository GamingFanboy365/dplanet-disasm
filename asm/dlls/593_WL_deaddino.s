# DLL 593 (id 0x8180): WL_deaddino (objects: WL_deaddino)
# text 0x9C0, rodata 0x10, data 0x230, bss 0x0
.include "dll.inc"

dll_header 7, 1, 1
dll_ctor   WL_deaddino_ctor
dll_dtor   WL_deaddino_dtor
dll_export WL_deaddino_setup  # 0
dll_export WL_deaddino_control  # 1
dll_export WL_deaddino_update  # 2
dll_export WL_deaddino_print  # 3
dll_export WL_deaddino_free  # 4
dll_export WL_deaddino_getModelFlags  # 5
dll_export WL_deaddino_getStateSize  # 6
dll_header_end

dll_got
got_import objAllocMessages, 0x10
got_import bitTableGet, 0x14
got_import gDLL_animseq, 0x18
got_import bitTableSet, 0x1C
got_import objReactToHit, 0x20
got_import objPopMessage, 0x24
got_import objGetPlayer, 0x28
got_import objGetAngleTo, 0x2C
got_import D_8008C950, 0x30
got_import joyMaskButtons, 0x34
got_import gDLL_amsfx, 0x38
got_import mathRnd, 0x3C
got_import objSetAnim, 0x40
got_import D_8008C958, 0x44
got_import objAdvanceAnim, 0x48
got_import objFindTexture, 0x4C
got_import objDrawModel, 0x50
got_import gDLL_partpoints, 0x54
got_import objNewPlacement, 0x58
got_import objSetupObject, 0x5C
dll_gp_relocs
    .word WL_deaddino_setup
    .word WL_deaddino_control
    .word WL_deaddino_print
    .word WL_deaddino_seqCallback
    .word WL_deaddino_createMagic
dll_data_relocs
dll_got_end

dll_text

glabel WL_deaddino_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel WL_deaddino_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel WL_deaddino_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x28
/* 0028 */ sw     $a2, 0x30($sp)
/* 002C */ or     $a2, $a0, $zero
/* 0030 */ sw     $ra, 0x1C($sp)
/* 0034 */ sw     $gp, 0x18($sp)
/* 0038 */ sw     $a0, 0x28($sp)
/* 003C */ sw     $a1, 0x2C($sp)
/* 0040 */ lw     $t9, GOT_objAllocMessages($gp)
/* 0044 */ lw     $t6, 0xB8($a2)
/* 0048 */ sw     $a2, 0x28($sp)
/* 004C */ or     $a0, $a2, $zero
/* 0050 */ addiu  $a1, $zero, 0x4
/* 0054 */ jalr   $t9
/* 0058 */ sw     $t6, 0x24($sp)
/* 005C */ lw     $gp, 0x18($sp)
/* 0060 */ lw     $a2, 0x28($sp)
/* 0064 */ lw     $v0, 0x2C($sp)
/* 0068 */ lw     $t7, GOT_text($gp)
/* 006C */ addiu  $a0, $zero, 0xBD
/* 0070 */ addiu  $t7, $t7, %lo(WL_deaddino_seqCallback)
/* 0074 */ sw     $t7, 0xBC($a2)
/* 0078 */ lb     $t8, 0x18($v0)
/* 007C */ sll    $t9, $t8, 8
/* 0080 */ sh     $t9, 0x0($a2)
/* 0084 */ lh     $t0, 0x1C($v0)
/* 0088 */ sh     $t0, 0x2($a2)
/* 008C */ lw     $t9, GOT_bitTableGet($gp)
/* 0090 */ jalr   $t9
/* 0094 */ nop
/* 0098 */ lw     $gp, 0x18($sp)
/* 009C */ beqz   $v0, .LC0
/* 00A0 */ lw     $a2, 0x28($sp)
/* 00A4 */ lw     $v0, 0x54($a2)
/* 00A8 */ addiu  $t3, $zero, 0x1
/* 00AC */ lh     $t1, 0x58($v0)
/* 00B0 */ andi   $t2, $t1, 0xFFFE
/* 00B4 */ sh     $t2, 0x58($v0)
/* 00B8 */ lw     $t4, 0x24($sp)
/* 00BC */ sb     $t3, 0x11($t4)
.LC0:
/* 00C0 */ mtc1   $zero, $f4
/* 00C4 */ lw     $t5, 0x24($sp)
/* 00C8 */ swc1   $f4, 0x8($t5)
/* 00CC */ lw     $ra, 0x1C($sp)
/* 00D0 */ jr     $ra
/* 00D4 */ addiu  $sp, $sp, 0x28

# export 1
glabel WL_deaddino_control
/* 00D8 */ lui    $gp, 0x0
/* 00DC */ ori    $gp, $gp, 0x0
/* 00E0 */ nop
/* 00E4 */ addiu  $sp, $sp, -0x68
/* 00E8 */ sw     $s1, 0x2C($sp)
/* 00EC */ or     $s1, $a0, $zero
/* 00F0 */ sw     $ra, 0x34($sp)
/* 00F4 */ sw     $gp, 0x30($sp)
/* 00F8 */ sw     $s0, 0x28($sp)
/* 00FC */ lw     $t6, 0x4C($s1)
/* 0100 */ sw     $t6, 0x64($sp)
/* 0104 */ lbu    $t7, 0xAF($s1)
/* 0108 */ lw     $s0, 0xB8($s1)
/* 010C */ ori    $t8, $t7, 0x8
/* 0110 */ andi   $t9, $t8, 0xFF
/* 0114 */ andi   $t0, $t9, 0x4
/* 0118 */ beqz   $t0, .L17C
/* 011C */ sb     $t8, 0xAF($s1)
/* 0120 */ lw     $t9, GOT_bitTableGet($gp)
/* 0124 */ addiu  $a0, $zero, 0x915
/* 0128 */ jalr   $t9
/* 012C */ nop
/* 0130 */ bnez   $v0, .L17C
/* 0134 */ lw     $gp, 0x30($sp)
/* 0138 */ lw     $t1, GOT_gDLL_animseq($gp)
/* 013C */ addiu  $a0, $zero, 0x2
/* 0140 */ or     $a1, $s1, $zero
/* 0144 */ lw     $t1, 0x0($t1)
/* 0148 */ addiu  $a2, $zero, -0x1
/* 014C */ lw     $t2, 0x0($t1)
/* 0150 */ lw     $t9, 0x48($t2)  # gDLL_animseq[17]
/* 0154 */ jalr   $t9
/* 0158 */ nop
/* 015C */ lw     $gp, 0x30($sp)
/* 0160 */ addiu  $a0, $zero, 0x915
/* 0164 */ addiu  $a1, $zero, 0x1
/* 0168 */ lw     $t9, GOT_bitTableSet($gp)
/* 016C */ jalr   $t9
/* 0170 */ nop
/* 0174 */ b      .L608
/* 0178 */ lw     $gp, 0x30($sp)
.L17C:
/* 017C */ lbu    $t3, 0x11($s0)
/* 0180 */ or     $a0, $s1, $zero
/* 0184 */ addiu  $a2, $zero, 0x1C
/* 0188 */ beqz   $t3, .L1A4
/* 018C */ addiu  $t8, $s0, 0x4
/* 0190 */ lw     $v0, 0x54($s1)
/* 0194 */ lh     $t4, 0x58($v0)
/* 0198 */ andi   $t5, $t4, 0xFFFE
/* 019C */ b      .L608
/* 01A0 */ sh     $t5, 0x58($v0)
.L1A4:
/* 01A4 */ lbu    $t6, 0x12($s0)
/* 01A8 */ or     $v0, $zero, $zero
/* 01AC */ andi   $t7, $t6, 0x1
/* 01B0 */ beqz   $t7, .L1C0
/* 01B4 */ nop
/* 01B8 */ b      .L1C0
/* 01BC */ addiu  $v0, $zero, 0x1
.L1C0:
/* 01C0 */ lw     $t9, GOT_objReactToHit($gp)
/* 01C4 */ lw     $a1, GOT_data($gp)
/* 01C8 */ andi   $a3, $v0, 0xFF
/* 01CC */ sw     $t8, 0x10($sp)
/* 01D0 */ jalr   $t9
/* 01D4 */ addiu  $a1, $a1, %lo(data_0)
/* 01D8 */ beqz   $v0, .L1F0
/* 01DC */ lw     $gp, 0x30($sp)
/* 01E0 */ lbu    $t0, 0x12($s0)
/* 01E4 */ ori    $t1, $t0, 0x1
/* 01E8 */ b      .L608
/* 01EC */ sb     $t1, 0x12($s0)
.L1F0:
/* 01F0 */ lbu    $t2, 0x12($s0)
/* 01F4 */ or     $a0, $s1, $zero
/* 01F8 */ addiu  $a1, $sp, 0x4C
/* 01FC */ andi   $t9, $t2, 0xFFFE
/* 0200 */ sb     $t9, 0x12($s0)
/* 0204 */ lw     $t9, GOT_objPopMessage($gp)
/* 0208 */ or     $a2, $zero, $zero
/* 020C */ or     $a3, $zero, $zero
/* 0210 */ jalr   $t9
/* 0214 */ nop
/* 0218 */ beqz   $v0, .L240
/* 021C */ lw     $gp, 0x30($sp)
.L220:
/* 0220 */ lw     $t9, GOT_objPopMessage($gp)
/* 0224 */ or     $a0, $s1, $zero
/* 0228 */ addiu  $a1, $sp, 0x4C
/* 022C */ or     $a2, $zero, $zero
/* 0230 */ jalr   $t9
/* 0234 */ or     $a3, $zero, $zero
/* 0238 */ bnez   $v0, .L220
/* 023C */ lw     $gp, 0x30($sp)
.L240:
/* 0240 */ lw     $t9, GOT_bitTableGet($gp)
/* 0244 */ addiu  $t3, $zero, 0x1
/* 0248 */ sb     $t3, 0x52($sp)
/* 024C */ jalr   $t9
/* 0250 */ addiu  $a0, $zero, 0xBD
/* 0254 */ bnez   $v0, .L414
/* 0258 */ lw     $gp, 0x30($sp)
/* 025C */ lw     $t4, 0x64($sp)
/* 0260 */ lb     $t5, 0x19($t4)
/* 0264 */ bnel   $t5, $zero, .L28C
/* 0268 */ lbu    $t0, 0xAF($s1)
/* 026C */ lh     $a1, 0x1A($t4)
/* 0270 */ mtc1   $zero, $f4
/* 0274 */ ori    $t6, $a1, 0x100
/* 0278 */ sll    $t7, $t6, 16
/* 027C */ sra    $a1, $t7, 16
/* 0280 */ b      .L40C
/* 0284 */ swc1   $f4, 0x40($sp)
/* 0288 */ lbu    $t0, 0xAF($s1)
.L28C:
/* 028C */ lw     $at, GOT_ro($gp)
/* 0290 */ andi   $t1, $t0, 0xFFF7
/* 0294 */ sb     $t1, 0xAF($s1)
/* 0298 */ lw     $t9, GOT_objGetPlayer($gp)
/* 029C */ lwc1   $f6, %lo(ro_0)($at)
/* 02A0 */ jalr   $t9
/* 02A4 */ swc1   $f6, 0x40($sp)
/* 02A8 */ lw     $gp, 0x30($sp)
/* 02AC */ beqz   $v0, .L408
/* 02B0 */ or     $a1, $v0, $zero
/* 02B4 */ lw     $t9, GOT_objGetAngleTo($gp)
/* 02B8 */ or     $a0, $s1, $zero
/* 02BC */ addiu  $a2, $sp, 0x44
/* 02C0 */ jalr   $t9
/* 02C4 */ nop
/* 02C8 */ lbu    $v1, 0x14($s0)
/* 02CC */ addiu  $at, $zero, 0x1
/* 02D0 */ lw     $gp, 0x30($sp)
/* 02D4 */ bne    $v1, $at, .L378
/* 02D8 */ lwc1   $f10, 0x44($sp)
/* 02DC */ lui    $at, 0x430C
/* 02E0 */ mtc1   $at, $f8
/* 02E4 */ nop
/* 02E8 */ c.lt.s $f8, $f10
/* 02EC */ nop
/* 02F0 */ bc1tl  .L308
/* 02F4 */ sb     $zero, 0x14($s0)
/* 02F8 */ lh     $v0, 0xE($s0)
/* 02FC */ bgtz   $v0, .L30C
/* 0300 */ nop
/* 0304 */ sb     $zero, 0x14($s0)
.L308:
/* 0308 */ lh     $v0, 0xE($s0)
.L30C:
/* 030C */ lw     $t2, GOT_D_8008C950($gp)
/* 0310 */ lbu    $t2, 0x0($t2)
/* 0314 */ subu   $t9, $v0, $t2
/* 0318 */ sh     $t9, 0xE($s0)
/* 031C */ lbu    $t3, 0xAF($s1)
/* 0320 */ andi   $t5, $t3, 0x1
/* 0324 */ beql   $t5, $zero, .L40C
/* 0328 */ addiu  $a1, $zero, 0x102
/* 032C */ lw     $t4, GOT_gDLL_animseq($gp)
/* 0330 */ addiu  $a0, $zero, 0x1
/* 0334 */ or     $a1, $s1, $zero
/* 0338 */ lw     $t4, 0x0($t4)
/* 033C */ addiu  $a2, $zero, -0x1
/* 0340 */ lw     $t6, 0x0($t4)
/* 0344 */ lw     $t9, 0x48($t6)  # gDLL_animseq[17]
/* 0348 */ jalr   $t9
/* 034C */ nop
/* 0350 */ lw     $gp, 0x30($sp)
/* 0354 */ addiu  $t7, $zero, 0x2
/* 0358 */ sb     $t7, 0x14($s0)
/* 035C */ lw     $t9, GOT_joyMaskButtons($gp)
/* 0360 */ or     $a0, $zero, $zero
/* 0364 */ ori    $a1, $zero, 0x8000
/* 0368 */ jalr   $t9
/* 036C */ nop
/* 0370 */ b      .L408
/* 0374 */ lw     $gp, 0x30($sp)
.L378:
/* 0378 */ bnez   $v1, .L3FC
/* 037C */ lwc1   $f16, 0x44($sp)
/* 0380 */ lui    $at, 0x42F0
/* 0384 */ mtc1   $at, $f18
/* 0388 */ nop
/* 038C */ c.lt.s $f16, $f18
/* 0390 */ nop
/* 0394 */ bc1fl  .L40C
/* 0398 */ addiu  $a1, $zero, 0x102
/* 039C */ lw     $t8, GOT_gDLL_amsfx($gp)
/* 03A0 */ sw     $zero, 0x10($sp)
/* 03A4 */ sw     $zero, 0x14($sp)
/* 03A8 */ lw     $t8, 0x0($t8)
/* 03AC */ sw     $zero, 0x18($sp)
/* 03B0 */ or     $a0, $s1, $zero
/* 03B4 */ lw     $t0, 0x0($t8)
/* 03B8 */ addiu  $a1, $zero, 0x1FB
/* 03BC */ addiu  $a2, $zero, 0x7F
/* 03C0 */ lw     $t9, 0xC($t0)  # gDLL_amsfx[2]
/* 03C4 */ or     $a3, $zero, $zero
/* 03C8 */ jalr   $t9
/* 03CC */ nop
/* 03D0 */ lw     $gp, 0x30($sp)
/* 03D4 */ addiu  $t1, $zero, 0x1
/* 03D8 */ sb     $t1, 0x14($s0)
/* 03DC */ lw     $t9, GOT_mathRnd($gp)
/* 03E0 */ addiu  $a0, $zero, 0x190
/* 03E4 */ addiu  $a1, $zero, 0x258
/* 03E8 */ jalr   $t9
/* 03EC */ nop
/* 03F0 */ lw     $gp, 0x30($sp)
/* 03F4 */ b      .L408
/* 03F8 */ sh     $v0, 0xE($s0)
.L3FC:
/* 03FC */ mtc1   $zero, $f4
/* 0400 */ nop
/* 0404 */ swc1   $f4, 0x40($sp)
.L408:
/* 0408 */ addiu  $a1, $zero, 0x102
.L40C:
/* 040C */ b      .L48C
/* 0410 */ sh     $a1, 0x62($sp)
.L414:
/* 0414 */ mtc1   $zero, $f6
/* 0418 */ lwc1   $f8, 0x8($s0)
/* 041C */ c.eq.s $f6, $f8
/* 0420 */ nop
/* 0424 */ bc1fl  .L490
/* 0428 */ lbu    $t5, 0x52($sp)
/* 042C */ lw     $t9, GOT_bitTableGet($gp)
/* 0430 */ addiu  $a0, $zero, 0xBD
/* 0434 */ jalr   $t9
/* 0438 */ nop
/* 043C */ beqz   $v0, .L48C
/* 0440 */ lw     $gp, 0x30($sp)
/* 0444 */ lui    $at, 0x3F80
/* 0448 */ mtc1   $at, $f10
/* 044C */ lw     $t2, GOT_gDLL_amsfx($gp)
/* 0450 */ or     $a0, $s1, $zero
/* 0454 */ swc1   $f10, 0x8($s0)
/* 0458 */ lw     $t2, 0x0($t2)
/* 045C */ sw     $zero, 0x18($sp)
/* 0460 */ sw     $zero, 0x14($sp)
/* 0464 */ sw     $zero, 0x10($sp)
/* 0468 */ lw     $t3, 0x0($t2)
/* 046C */ addiu  $a1, $zero, 0xB21
/* 0470 */ addiu  $a2, $zero, 0x7F
/* 0474 */ lw     $t9, 0xC($t3)  # gDLL_amsfx[2]
/* 0478 */ or     $a3, $zero, $zero
/* 047C */ jalr   $t9
/* 0480 */ nop
/* 0484 */ lw     $gp, 0x30($sp)
/* 0488 */ sb     $zero, 0x52($sp)
.L48C:
/* 048C */ lbu    $t5, 0x52($sp)
.L490:
/* 0490 */ lh     $a1, 0x62($sp)
/* 0494 */ beql   $t5, $zero, .L4F0
/* 0498 */ mtc1   $zero, $f16
/* 049C */ lbu    $t4, 0x11($s0)
/* 04A0 */ bnel   $t4, $zero, .L4F0
/* 04A4 */ mtc1   $zero, $f16
/* 04A8 */ lh     $t6, 0xA0($s1)
/* 04AC */ beq    $a1, $t6, .L4CC
/* 04B0 */ nop
/* 04B4 */ lw     $t9, GOT_objSetAnim($gp)
/* 04B8 */ or     $a0, $s1, $zero
/* 04BC */ addiu  $a2, $zero, 0x0
/* 04C0 */ jalr   $t9
/* 04C4 */ or     $a3, $zero, $zero
/* 04C8 */ lw     $gp, 0x30($sp)
.L4CC:
/* 04CC */ lw     $t9, GOT_objAdvanceAnim($gp)
/* 04D0 */ lw     $a2, GOT_D_8008C958($gp)
/* 04D4 */ or     $a0, $s1, $zero
/* 04D8 */ lw     $a1, 0x40($sp)
/* 04DC */ or     $a3, $zero, $zero
/* 04E0 */ jalr   $t9
/* 04E4 */ lw     $a2, 0x0($a2)
/* 04E8 */ lw     $gp, 0x30($sp)
/* 04EC */ mtc1   $zero, $f16
.L4F0:
/* 04F0 */ lwc1   $f18, 0x8($s0)
/* 04F4 */ lw     $t7, 0x64($sp)
/* 04F8 */ c.eq.s $f16, $f18
/* 04FC */ nop
/* 0500 */ bc1tl  .L60C
/* 0504 */ lw     $ra, 0x34($sp)
/* 0508 */ lb     $t8, 0x19($t7)
/* 050C */ lbu    $v1, 0x13($s0)
/* 0510 */ addiu  $t1, $zero, 0x1
/* 0514 */ beqz   $t8, .L52C
/* 0518 */ nop
/* 051C */ lbu    $t0, 0x14($s0)
/* 0520 */ slti   $at, $t0, 0x2
/* 0524 */ bnez   $at, .L534
/* 0528 */ nop
.L52C:
/* 052C */ b      .L598
/* 0530 */ sb     $t1, 0x13($s0)
.L534:
/* 0534 */ lw     $t3, GOT_D_8008C950($gp)
/* 0538 */ lh     $t2, 0xC($s0)
/* 053C */ lbu    $t3, 0x0($t3)
/* 0540 */ subu   $t9, $t2, $t3
/* 0544 */ sh     $t9, 0xC($s0)
/* 0548 */ lh     $t5, 0xC($s0)
/* 054C */ bgezl  $t5, .L59C
/* 0550 */ lbu    $t8, 0x13($s0)
/* 0554 */ lbu    $t4, 0x13($s0)
/* 0558 */ addiu  $t6, $zero, 0x1
/* 055C */ addiu  $t7, $zero, 0xA
/* 0560 */ beql   $t4, $zero, .L594
/* 0564 */ sb     $t6, 0x13($s0)
/* 0568 */ sb     $zero, 0x13($s0)
/* 056C */ lw     $t9, GOT_mathRnd($gp)
/* 0570 */ sb     $v1, 0x53($sp)
/* 0574 */ addiu  $a0, $zero, 0x3C
/* 0578 */ jalr   $t9
/* 057C */ addiu  $a1, $zero, 0x12C
/* 0580 */ lw     $gp, 0x30($sp)
/* 0584 */ lbu    $v1, 0x53($sp)
/* 0588 */ b      .L598
/* 058C */ sh     $v0, 0xC($s0)
/* 0590 */ sb     $t6, 0x13($s0)
.L594:
/* 0594 */ sh     $t7, 0xC($s0)
.L598:
/* 0598 */ lbu    $t8, 0x13($s0)
.L59C:
/* 059C */ beql   $v1, $t8, .L60C
/* 05A0 */ lw     $ra, 0x34($sp)
/* 05A4 */ lw     $t9, GOT_objFindTexture($gp)
/* 05A8 */ or     $a0, $s1, $zero
/* 05AC */ addiu  $a1, $zero, 0x5
/* 05B0 */ jalr   $t9
/* 05B4 */ or     $a2, $zero, $zero
/* 05B8 */ lw     $gp, 0x30($sp)
/* 05BC */ or     $a0, $s1, $zero
/* 05C0 */ addiu  $a1, $zero, 0x4
/* 05C4 */ lw     $t9, GOT_objFindTexture($gp)
/* 05C8 */ or     $a2, $zero, $zero
/* 05CC */ sw     $v0, 0x5C($sp)
/* 05D0 */ jalr   $t9
/* 05D4 */ nop
/* 05D8 */ lw     $v1, 0x5C($sp)
/* 05DC */ lw     $gp, 0x30($sp)
/* 05E0 */ beql   $v1, $zero, .L60C
/* 05E4 */ lw     $ra, 0x34($sp)
/* 05E8 */ beql   $v0, $zero, .L60C
/* 05EC */ lw     $ra, 0x34($sp)
/* 05F0 */ lbu    $t0, 0x13($s0)
/* 05F4 */ sll    $t1, $t0, 8
/* 05F8 */ sw     $t1, 0x0($v1)
/* 05FC */ lbu    $t2, 0x13($s0)
/* 0600 */ sll    $t3, $t2, 8
/* 0604 */ sw     $t3, 0x0($v0)
.L608:
/* 0608 */ lw     $ra, 0x34($sp)
.L60C:
/* 060C */ lw     $s0, 0x28($sp)
/* 0610 */ lw     $s1, 0x2C($sp)
/* 0614 */ jr     $ra
/* 0618 */ addiu  $sp, $sp, 0x68

# export 2
glabel WL_deaddino_update
/* 061C */ sw     $a0, 0x0($sp)
/* 0620 */ jr     $ra
/* 0624 */ nop

# export 3
glabel WL_deaddino_print
/* 0628 */ lui    $gp, 0x0
/* 062C */ ori    $gp, $gp, 0x0
/* 0630 */ nop
/* 0634 */ addiu  $sp, $sp, -0x38
/* 0638 */ sw     $s1, 0x2C($sp)
/* 063C */ or     $s1, $a0, $zero
/* 0640 */ sw     $ra, 0x34($sp)
/* 0644 */ sw     $gp, 0x30($sp)
/* 0648 */ sw     $s0, 0x28($sp)
/* 064C */ lb     $t6, 0x4F($sp)
/* 0650 */ lw     $s0, 0xB8($s1)
/* 0654 */ beql   $t6, $zero, .L7AC
/* 0658 */ lw     $ra, 0x34($sp)
/* 065C */ lbu    $t7, 0x11($s0)
/* 0660 */ lw     $t8, 0x48($sp)
/* 0664 */ lui    $at, 0x3F80
/* 0668 */ bnel   $t7, $zero, .L7AC
/* 066C */ lw     $ra, 0x34($sp)
/* 0670 */ lw     $t9, GOT_objDrawModel($gp)
/* 0674 */ mtc1   $at, $f4
/* 0678 */ or     $a0, $s1, $zero
/* 067C */ sw     $t8, 0x10($sp)
/* 0680 */ jalr   $t9
/* 0684 */ swc1   $f4, 0x14($sp)
/* 0688 */ lwc1   $f0, 0x8($s0)
/* 068C */ mtc1   $zero, $f6
/* 0690 */ lw     $gp, 0x30($sp)
/* 0694 */ c.eq.s $f6, $f0
/* 0698 */ nop
/* 069C */ bc1tl  .L7AC
/* 06A0 */ lw     $ra, 0x34($sp)
/* 06A4 */ lw     $at, GOT_ro($gp)
/* 06A8 */ lwc1   $f8, %lo(ro_4)($at)
/* 06AC */ c.le.s $f8, $f0
/* 06B0 */ nop
/* 06B4 */ bc1f   .L6E8
/* 06B8 */ nop
/* 06BC */ lw     $t9, GOT_gDLL_partpoints($gp)
/* 06C0 */ or     $a0, $s1, $zero
/* 06C4 */ addiu  $a1, $zero, 0x330
/* 06C8 */ lw     $t9, 0x0($t9)
/* 06CC */ or     $a2, $zero, $zero
/* 06D0 */ lw     $t0, 0x0($t9)
/* 06D4 */ lw     $t9, 0xC($t0)  # gDLL_partpoints[2]
/* 06D8 */ jalr   $t9
/* 06DC */ nop
/* 06E0 */ b      .L710
/* 06E4 */ lw     $gp, 0x30($sp)
.L6E8:
/* 06E8 */ lw     $t1, GOT_gDLL_partpoints($gp)
/* 06EC */ or     $a0, $s1, $zero
/* 06F0 */ addiu  $a1, $zero, 0x32F
/* 06F4 */ lw     $t1, 0x0($t1)
/* 06F8 */ addiu  $a2, $s0, 0x8
/* 06FC */ lw     $t2, 0x0($t1)
/* 0700 */ lw     $t9, 0xC($t2)  # gDLL_partpoints[2]
/* 0704 */ jalr   $t9
/* 0708 */ nop
/* 070C */ lw     $gp, 0x30($sp)
.L710:
/* 0710 */ lw     $at, GOT_D_8008C958($gp)
/* 0714 */ lwc1   $f4, 0x8($s0)
/* 0718 */ lwc1   $f10, 0x0($at)
/* 071C */ lw     $at, GOT_ro($gp)
/* 0720 */ lwc1   $f16, %lo(ro_8)($at)
/* 0724 */ lui    $at, 0x4000
/* 0728 */ mul.s  $f18, $f10, $f16
/* 072C */ mtc1   $at, $f10
/* 0730 */ add.s  $f6, $f4, $f18
/* 0734 */ swc1   $f6, 0x8($s0)
/* 0738 */ lwc1   $f8, 0x8($s0)
/* 073C */ c.le.s $f10, $f8
/* 0740 */ nop
/* 0744 */ bc1fl  .L7AC
/* 0748 */ lw     $ra, 0x34($sp)
/* 074C */ lw     $t3, GOT_gDLL_amsfx($gp)
/* 0750 */ sw     $zero, 0x10($sp)
/* 0754 */ sw     $zero, 0x14($sp)
/* 0758 */ lw     $t3, 0x0($t3)
/* 075C */ sw     $zero, 0x18($sp)
/* 0760 */ or     $a0, $s1, $zero
/* 0764 */ lw     $t4, 0x0($t3)
/* 0768 */ addiu  $a1, $zero, 0xB1F
/* 076C */ addiu  $a2, $zero, 0x7F
/* 0770 */ lw     $t9, 0xC($t4)  # gDLL_amsfx[2]
/* 0774 */ or     $a3, $zero, $zero
/* 0778 */ jalr   $t9
/* 077C */ nop
/* 0780 */ lw     $gp, 0x30($sp)
/* 0784 */ mtc1   $zero, $f16
/* 0788 */ addiu  $t5, $zero, 0x1
/* 078C */ lw     $t9, GOT_text($gp)
/* 0790 */ sb     $t5, 0x11($s0)
/* 0794 */ or     $a0, $s1, $zero
/* 0798 */ addiu  $t9, $t9, %lo(WL_deaddino_createMagic)
/* 079C */ jalr   $t9
/* 07A0 */ swc1   $f16, 0x8($s0)
/* 07A4 */ lw     $gp, 0x30($sp)
/* 07A8 */ lw     $ra, 0x34($sp)
.L7AC:
/* 07AC */ lw     $s0, 0x28($sp)
/* 07B0 */ lw     $s1, 0x2C($sp)
/* 07B4 */ jr     $ra
/* 07B8 */ addiu  $sp, $sp, 0x38

# export 4
glabel WL_deaddino_free
/* 07BC */ sw     $a0, 0x0($sp)
/* 07C0 */ sw     $a1, 0x4($sp)
/* 07C4 */ jr     $ra
/* 07C8 */ nop

# export 5
glabel WL_deaddino_getModelFlags
/* 07CC */ sw     $a0, 0x0($sp)
/* 07D0 */ addiu  $v0, $zero, 0x1
/* 07D4 */ jr     $ra
/* 07D8 */ nop

# export 6
glabel WL_deaddino_getStateSize
/* 07DC */ sw     $a0, 0x0($sp)
/* 07E0 */ sw     $a1, 0x4($sp)
/* 07E4 */ addiu  $v0, $zero, 0x18
/* 07E8 */ jr     $ra
/* 07EC */ nop

# sequence callback; event 1 sets bit 0xBD, after which it dissolves
glabel WL_deaddino_seqCallback
/* 07F0 */ lui    $gp, 0x0
/* 07F4 */ ori    $gp, $gp, 0x0
/* 07F8 */ nop
/* 07FC */ addiu  $sp, $sp, -0x38
/* 0800 */ sw     $s2, 0x20($sp)
/* 0804 */ or     $s2, $a2, $zero
/* 0808 */ sw     $ra, 0x34($sp)
/* 080C */ sw     $gp, 0x30($sp)
/* 0810 */ sw     $s5, 0x2C($sp)
/* 0814 */ sw     $s4, 0x28($sp)
/* 0818 */ sw     $s3, 0x24($sp)
/* 081C */ sw     $s1, 0x1C($sp)
/* 0820 */ sw     $s0, 0x18($sp)
/* 0824 */ sw     $a1, 0x3C($sp)
/* 0828 */ sw     $a3, 0x44($sp)
/* 082C */ lbu    $t6, 0xAF($a0)
/* 0830 */ lw     $s5, 0xB8($a0)
/* 0834 */ addiu  $t8, $zero, -0x1
/* 0838 */ ori    $t7, $t6, 0x8
/* 083C */ sb     $t7, 0xAF($a0)
/* 0840 */ lbu    $v0, 0x98($s2)
/* 0844 */ sh     $t8, 0x7A($s2)
/* 0848 */ sb     $zero, 0x62($s2)
/* 084C */ blez   $v0, .L8A0
/* 0850 */ or     $s1, $zero, $zero
/* 0854 */ or     $s0, $s2, $zero
/* 0858 */ addiu  $s4, $zero, 0x3
/* 085C */ addiu  $s3, $zero, 0x1
.L860:
/* 0860 */ lbu    $t9, 0x8E($s0)
/* 0864 */ bnel   $s3, $t9, .L894
/* 0868 */ addiu  $s1, $s1, 0x1
/* 086C */ sb     $s4, 0x14($s5)
/* 0870 */ lw     $t9, GOT_bitTableSet($gp)
/* 0874 */ addiu  $a0, $zero, 0xBD
/* 0878 */ addiu  $a1, $zero, 0x1
/* 087C */ jalr   $t9
/* 0880 */ nop
/* 0884 */ lw     $gp, 0x30($sp)
/* 0888 */ sb     $zero, 0x8E($s0)
/* 088C */ lbu    $v0, 0x98($s2)
/* 0890 */ addiu  $s1, $s1, 0x1
.L894:
/* 0894 */ slt    $at, $s1, $v0
/* 0898 */ bnez   $at, .L860
/* 089C */ addiu  $s0, $s0, 0x1
.L8A0:
/* 08A0 */ lbu    $t0, 0x14($s5)
/* 08A4 */ addiu  $at, $zero, 0x3
/* 08A8 */ or     $v0, $zero, $zero
/* 08AC */ bne    $t0, $at, .L8C0
/* 08B0 */ nop
/* 08B4 */ lh     $t1, 0x7A($s2)
/* 08B8 */ andi   $t2, $t1, 0xFFDB
/* 08BC */ sh     $t2, 0x7A($s2)
.L8C0:
/* 08C0 */ lw     $ra, 0x34($sp)
/* 08C4 */ lw     $s0, 0x18($sp)
/* 08C8 */ lw     $s1, 0x1C($sp)
/* 08CC */ lw     $s2, 0x20($sp)
/* 08D0 */ lw     $s3, 0x24($sp)
/* 08D4 */ lw     $s4, 0x28($sp)
/* 08D8 */ lw     $s5, 0x2C($sp)
/* 08DC */ jr     $ra
/* 08E0 */ addiu  $sp, $sp, 0x38

# does nothing, no caller
glabel WL_deaddino_emptyFunction
/* 08E4 */ jr     $ra
/* 08E8 */ nop

# creates a MagicDustMid (0x2CD) above it when it has dissolved
glabel WL_deaddino_createMagic
/* 08EC */ lui    $gp, 0x0
/* 08F0 */ ori    $gp, $gp, 0x0
/* 08F4 */ nop
/* 08F8 */ addiu  $sp, $sp, -0x28
/* 08FC */ sw     $s0, 0x1C($sp)
/* 0900 */ or     $s0, $a0, $zero
/* 0904 */ sw     $ra, 0x24($sp)
/* 0908 */ sw     $gp, 0x20($sp)
/* 090C */ lw     $t9, GOT_objNewPlacement($gp)
/* 0910 */ addiu  $a0, $zero, 0x30
/* 0914 */ addiu  $a1, $zero, 0x2CD
/* 0918 */ jalr   $t9
/* 091C */ nop
/* 0920 */ lw     $gp, 0x20($sp)
/* 0924 */ addiu  $a3, $zero, -0x1
/* 0928 */ addiu  $t6, $zero, 0x14
/* 092C */ sb     $t6, 0x1A($v0)
/* 0930 */ sh     $a3, 0x2C($v0)
/* 0934 */ sh     $a3, 0x1C($v0)
/* 0938 */ lwc1   $f4, 0xC($s0)
/* 093C */ lui    $at, 0x4220
/* 0940 */ mtc1   $at, $f8
/* 0944 */ swc1   $f4, 0x8($v0)
/* 0948 */ lwc1   $f6, 0x10($s0)
/* 094C */ addiu  $t0, $zero, 0xFF
/* 0950 */ addiu  $t7, $zero, 0x2
/* 0954 */ add.s  $f10, $f6, $f8
/* 0958 */ addiu  $t8, $zero, 0x1
/* 095C */ addiu  $t9, $zero, 0x2CD
/* 0960 */ or     $a0, $v0, $zero
/* 0964 */ swc1   $f10, 0xC($v0)
/* 0968 */ lwc1   $f16, 0x14($s0)
/* 096C */ sh     $a3, 0x24($v0)
/* 0970 */ sb     $t7, 0x4($v0)
/* 0974 */ sb     $t8, 0x5($v0)
/* 0978 */ sb     $t0, 0x6($v0)
/* 097C */ sb     $t0, 0x7($v0)
/* 0980 */ sh     $t9, 0x0($v0)
/* 0984 */ swc1   $f16, 0x10($v0)
/* 0988 */ lw     $t9, GOT_objSetupObject($gp)
/* 098C */ lw     $t1, 0x30($s0)
/* 0990 */ lb     $a2, 0xAC($s0)
/* 0994 */ addiu  $a1, $zero, 0x5
/* 0998 */ jalr   $t9
/* 099C */ sw     $t1, 0x10($sp)
/* 09A0 */ lw     $gp, 0x20($sp)
/* 09A4 */ lw     $ra, 0x24($sp)
/* 09A8 */ lw     $s0, 0x1C($sp)
/* 09AC */ addiu  $sp, $sp, 0x28
/* 09B0 */ jr     $ra
/* 09B4 */ nop
/* 09B8 */ nop
/* 09BC */ nop

dll_rodata
ro_0:
    .word 0x3BA3D70A  # 0.005f
ro_4:
    .word 0x3FE66666  # 1.8f
ro_8:
    .word 0x3C23D70A  # 0.01f
    .word 0x00000000

dll_data
data_0:
    .word 0x0377FFFF
    .word 0xFFFFFFFF
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x0377FFFF
    .word 0xFFFFFFFF
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x0377FFFF
    .word 0xFFFFFFFF
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x0677FFFF
    .word 0xFFFFFFFF
    .word 0x01000000
    .word 0x00000000
    .word 0x00000000
    .word 0x0377FFFF
    .word 0xFFFFFFFF
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x0377FFFF
    .word 0xFFFFFFFF
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x0377FFFF
    .word 0xFFFFFFFF
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x0377FFFF
    .word 0xFFFFFFFF
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
