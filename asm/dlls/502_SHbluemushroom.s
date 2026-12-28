# DLL 502 (id 0x8125): SHbluemushroom (objects: SHbluemushroom)
# text 0x17C0, rodata 0x90, data 0x40, bss 0x0
.include "dll.inc"

dll_header 7, 1, 1
dll_ctor   SHbluemushroom_ctor
dll_dtor   SHbluemushroom_dtor
dll_export SHbluemushroom_setup  # 0
dll_export SHbluemushroom_control  # 1
dll_export SHbluemushroom_update  # 2
dll_export SHbluemushroom_print  # 3
dll_export SHbluemushroom_free  # 4
dll_export SHbluemushroom_getModelFlags  # 5
dll_export SHbluemushroom_getStateSize  # 6
dll_header_end

dll_got
got_import objGetPlayer, 0x10
got_import bitTableGet, 0x14
got_import objSetAnim, 0x18
got_import objAdvanceAnim, 0x1C
got_import objAllocMessages, 0x20
got_import gDLL_curves, 0x24
got_import vec3fDistance, 0x28
got_import objAddToGroup, 0x2C
got_import objSelectTargetPicture, 0x30
got_import objGetSidekick, 0x34
got_import objPopMessage, 0x38
got_import bitTableIncrement, 0x3C
got_import vec3fDistanceSquared, 0x40
got_import sqrtf, 0x44
got_import objGetHit, 0x48
got_import gDLL_amsfx, 0x4C
got_import objHitsOff, 0x50
got_import hitTrackGetHeights, 0x54
got_import hitLinesMove, 0x58
got_import objRemoveFromGroup, 0x5C
got_import arctan2f, 0x60
got_import sinCosF_A, 0x64
got_import sinCosF_B, 0x68
got_import curveMoveAdvance, 0x6C
got_import D_8008C958, 0x70
got_import mathRnd, 0x74
got_import gDLL_expgfx, 0x78
got_import gDLL_partfx, 0x7C
got_import gDLL_animseq, 0x80
got_import bitTableSet, 0x84
got_import objSendMessage, 0x88
got_import objMove, 0x8C
dll_gp_relocs
    .word SHbluemushroom_setup
    .word SHbluemushroom_control
    .word SHbluemushroom_free
    .word SHbluemushroom_findFleeAngle
    .word SHbluemushroom_getCurveAngle
    .word SHbluemushroom_updateState
dll_data_relocs
dll_got_end

dll_text

glabel SHbluemushroom_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel SHbluemushroom_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel SHbluemushroom_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x68
/* 0028 */ sw     $s1, 0x24($sp)
/* 002C */ or     $s1, $a0, $zero
/* 0030 */ sw     $ra, 0x2C($sp)
/* 0034 */ sw     $gp, 0x28($sp)
/* 0038 */ sw     $s0, 0x20($sp)
/* 003C */ sw     $a1, 0x6C($sp)
/* 0040 */ sw     $a2, 0x70($sp)
/* 0044 */ lw     $t9, GOT_objGetPlayer($gp)
/* 0048 */ lw     $s0, 0xB8($s1)
/* 004C */ addiu  $t6, $zero, 0x19
/* 0050 */ jalr   $t9
/* 0054 */ sw     $t6, 0x44($sp)
/* 0058 */ sw     $v0, 0x40($sp)
/* 005C */ lhu    $t7, 0xB0($s1)
/* 0060 */ lw     $gp, 0x28($sp)
/* 0064 */ ori    $t8, $t7, 0x6000
/* 0068 */ sh     $t8, 0xB0($s1)
/* 006C */ lw     $t9, 0x6C($sp)
/* 0070 */ lh     $a0, 0x1A($t9)
/* 0074 */ lw     $t9, GOT_bitTableGet($gp)
/* 0078 */ jalr   $t9
/* 007C */ nop
/* 0080 */ beqz   $v0, .LAC
/* 0084 */ lw     $gp, 0x28($sp)
/* 0088 */ addiu  $t0, $zero, 0x8
/* 008C */ sb     $t0, 0x136($s0)
/* 0090 */ lw     $v0, 0x54($s1)
/* 0094 */ lh     $t1, 0x58($v0)
/* 0098 */ andi   $t2, $t1, 0xFFFE
/* 009C */ sh     $t2, 0x58($v0)
/* 00A0 */ lh     $t3, 0x6($s1)
/* 00A4 */ ori    $t4, $t3, 0x4000
/* 00A8 */ sh     $t4, 0x6($s1)
.LAC:
/* 00AC */ lw     $v1, 0x6C($sp)
/* 00B0 */ lw     $t7, 0x50($s1)
/* 00B4 */ lbu    $t5, 0x20($v1)
/* 00B8 */ sb     $t5, 0xAD($s1)
/* 00BC */ lb     $t6, 0xAD($s1)
/* 00C0 */ lb     $t8, 0x5D($t7)
/* 00C4 */ slt    $at, $t6, $t8
/* 00C8 */ bnel   $at, $zero, .LD8
/* 00CC */ lw     $v0, 0x64($s1)
/* 00D0 */ sb     $zero, 0xAD($s1)
/* 00D4 */ lw     $v0, 0x64($s1)
.LD8:
/* 00D8 */ lui    $at, 0x437F
/* 00DC */ mtc1   $at, $f2
/* 00E0 */ lwc1   $f0, 0x0($v0)
/* 00E4 */ add.s  $f4, $f0, $f0
/* 00E8 */ swc1   $f4, 0x2C($v0)
/* 00EC */ lw     $v0, 0x64($s1)
/* 00F0 */ lw     $t9, 0x30($v0)
/* 00F4 */ ori    $t0, $t9, 0x810
/* 00F8 */ sw     $t0, 0x30($v0)
/* 00FC */ lbu    $t1, 0x1D($v1)
/* 0100 */ mtc1   $t1, $f6
/* 0104 */ bgez   $t1, .L11C
/* 0108 */ cvt.s.w $f8, $f6
/* 010C */ lui    $at, 0x4F80
/* 0110 */ mtc1   $at, $f10
/* 0114 */ nop
/* 0118 */ add.s  $f8, $f8, $f10
.L11C:
/* 011C */ div.s  $f16, $f8, $f2
/* 0120 */ swc1   $f16, 0x110($s0)
/* 0124 */ lbu    $t2, 0x1C($v1)
/* 0128 */ mtc1   $t2, $f18
/* 012C */ bgez   $t2, .L144
/* 0130 */ cvt.s.w $f4, $f18
/* 0134 */ lui    $at, 0x4F80
/* 0138 */ mtc1   $at, $f6
/* 013C */ nop
/* 0140 */ add.s  $f4, $f4, $f6
.L144:
/* 0144 */ div.s  $f10, $f4, $f2
/* 0148 */ lw     $at, GOT_ro($gp)
/* 014C */ or     $a0, $s1, $zero
/* 0150 */ addiu  $a1, $zero, 0x1
/* 0154 */ lwc1   $f8, %lo(ro_38)($at)
/* 0158 */ addiu  $a2, $zero, 0x0
/* 015C */ or     $a3, $zero, $zero
/* 0160 */ mul.s  $f16, $f10, $f8
/* 0164 */ swc1   $f16, 0x114($s0)
/* 0168 */ lw     $t3, 0x50($s1)
/* 016C */ lwc1   $f18, 0x4($t3)
/* 0170 */ swc1   $f18, 0x8($s1)
/* 0174 */ lw     $t9, GOT_objSetAnim($gp)
/* 0178 */ jalr   $t9
/* 017C */ nop
/* 0180 */ lw     $gp, 0x28($sp)
/* 0184 */ lui    $at, 0x3F80
/* 0188 */ mtc1   $at, $f0
/* 018C */ lw     $t9, GOT_objAdvanceAnim($gp)
/* 0190 */ or     $a0, $s1, $zero
/* 0194 */ mfc1   $a1, $f0
/* 0198 */ mfc1   $a2, $f0
/* 019C */ jalr   $t9
/* 01A0 */ addiu  $a3, $sp, 0x48
/* 01A4 */ lwc1   $f6, 0x48($sp)
/* 01A8 */ lw     $gp, 0x28($sp)
/* 01AC */ mtc1   $zero, $f2
/* 01B0 */ swc1   $f6, 0x118($s0)
/* 01B4 */ lwc1   $f0, 0x118($s0)
/* 01B8 */ c.lt.s $f0, $f2
/* 01BC */ nop
/* 01C0 */ bc1fl  .L1D8
/* 01C4 */ lwc1   $f10, 0x110($s0)
/* 01C8 */ neg.s  $f4, $f0
/* 01CC */ swc1   $f4, 0x118($s0)
/* 01D0 */ lwc1   $f0, 0x118($s0)
/* 01D4 */ lwc1   $f10, 0x110($s0)
.L1D8:
/* 01D8 */ lui    $at, 0x41A0
/* 01DC */ mtc1   $at, $f18
/* 01E0 */ mul.s  $f8, $f0, $f10
/* 01E4 */ mfc1   $a2, $f2
/* 01E8 */ or     $a0, $s1, $zero
/* 01EC */ addiu  $a1, $zero, 0x4
/* 01F0 */ or     $a3, $zero, $zero
/* 01F4 */ swc1   $f8, 0x118($s0)
/* 01F8 */ lwc1   $f16, 0x118($s0)
/* 01FC */ add.s  $f6, $f16, $f18
/* 0200 */ swc1   $f6, 0x118($s0)
/* 0204 */ lw     $t9, GOT_objSetAnim($gp)
/* 0208 */ jalr   $t9
/* 020C */ nop
/* 0210 */ lw     $gp, 0x28($sp)
/* 0214 */ lui    $at, 0x3F80
/* 0218 */ mtc1   $at, $f0
/* 021C */ lw     $t9, GOT_objAdvanceAnim($gp)
/* 0220 */ or     $a0, $s1, $zero
/* 0224 */ mfc1   $a1, $f0
/* 0228 */ mfc1   $a2, $f0
/* 022C */ jalr   $t9
/* 0230 */ addiu  $a3, $sp, 0x48
/* 0234 */ lwc1   $f4, 0x50($sp)
/* 0238 */ lw     $gp, 0x28($sp)
/* 023C */ mtc1   $zero, $f10
/* 0240 */ swc1   $f4, 0x11C($s0)
/* 0244 */ lwc1   $f0, 0x11C($s0)
/* 0248 */ lui    $at, 0x41A0
/* 024C */ mtc1   $at, $f16
/* 0250 */ c.lt.s $f0, $f10
/* 0254 */ nop
/* 0258 */ bc1fl  .L270
/* 025C */ add.s  $f18, $f0, $f16
/* 0260 */ neg.s  $f8, $f0
/* 0264 */ swc1   $f8, 0x11C($s0)
/* 0268 */ lwc1   $f0, 0x11C($s0)
/* 026C */ add.s  $f18, $f0, $f16
.L270:
/* 0270 */ or     $a0, $s1, $zero
/* 0274 */ addiu  $a1, $zero, 0x1
/* 0278 */ swc1   $f18, 0x11C($s0)
/* 027C */ lw     $t9, GOT_objAllocMessages($gp)
/* 0280 */ jalr   $t9
/* 0284 */ nop
/* 0288 */ lw     $t4, 0x6C($sp)
/* 028C */ addiu  $at, $zero, 0x4
/* 0290 */ lw     $gp, 0x28($sp)
/* 0294 */ lbu    $v0, 0x18($t4)
/* 0298 */ beq    $v0, $at, .L2A8
/* 029C */ addiu  $at, $zero, 0x5
/* 02A0 */ bnel   $v0, $at, .L2FC
/* 02A4 */ lw     $v0, 0x40($sp)
.L2A8:
/* 02A8 */ lbu    $t5, 0x137($s0)
/* 02AC */ lw     $t8, GOT_gDLL_curves($gp)
/* 02B0 */ addiu  $t6, $zero, -0x1
/* 02B4 */ ori    $t7, $t5, 0x2
/* 02B8 */ sb     $t7, 0x137($s0)
/* 02BC */ lw     $t8, 0x0($t8)
/* 02C0 */ sw     $t6, 0x10($sp)
/* 02C4 */ or     $a0, $s0, $zero
/* 02C8 */ lw     $t9, 0x0($t8)
/* 02CC */ or     $a1, $s1, $zero
/* 02D0 */ lui    $a2, 0x447A
/* 02D4 */ lw     $t9, 0x8C($t9)  # gDLL_curves[34]
/* 02D8 */ addiu  $a3, $sp, 0x44
/* 02DC */ jalr   $t9
/* 02E0 */ nop
/* 02E4 */ lwc1   $f6, 0x68($s0)
/* 02E8 */ lw     $gp, 0x28($sp)
/* 02EC */ swc1   $f6, 0xC($s1)
/* 02F0 */ lwc1   $f4, 0x70($s0)
/* 02F4 */ swc1   $f4, 0x14($s1)
/* 02F8 */ lw     $v0, 0x40($sp)
.L2FC:
/* 02FC */ lui    $at, 0x40A0
/* 0300 */ mtc1   $at, $f10
/* 0304 */ lui    $at, 0x4348
/* 0308 */ beqz   $v0, .L334
/* 030C */ swc1   $f10, 0x120($s0)
/* 0310 */ lw     $t9, GOT_vec3fDistance($gp)
/* 0314 */ addiu  $a0, $v0, 0x18
/* 0318 */ addiu  $a1, $s1, 0x18
/* 031C */ jalr   $t9
/* 0320 */ nop
/* 0324 */ lw     $gp, 0x28($sp)
/* 0328 */ swc1   $f0, 0x10C($s0)
/* 032C */ b      .L344
/* 0330 */ swc1   $f0, 0x108($s0)
.L334:
/* 0334 */ mtc1   $at, $f0
/* 0338 */ nop
/* 033C */ swc1   $f0, 0x108($s0)
/* 0340 */ swc1   $f0, 0x10C($s0)
.L344:
/* 0344 */ lw     $t9, GOT_objAddToGroup($gp)
/* 0348 */ or     $a0, $s1, $zero
/* 034C */ addiu  $a1, $zero, 0x33
/* 0350 */ jalr   $t9
/* 0354 */ nop
/* 0358 */ lb     $t0, 0xAD($s1)
/* 035C */ lw     $gp, 0x28($sp)
/* 0360 */ addiu  $t1, $zero, 0xC1
/* 0364 */ bnez   $t0, .L374
/* 0368 */ addiu  $t2, $zero, 0x66D
/* 036C */ b      .L378
/* 0370 */ sh     $t1, 0x134($s0)
.L374:
/* 0374 */ sh     $t2, 0x134($s0)
.L378:
/* 0378 */ lb     $a1, 0xAD($s1)
/* 037C */ lw     $t9, GOT_objSelectTargetPicture($gp)
/* 0380 */ or     $a0, $s1, $zero
/* 0384 */ andi   $t3, $a1, 0xFFFF
/* 0388 */ jalr   $t9
/* 038C */ or     $a1, $t3, $zero
/* 0390 */ lw     $gp, 0x28($sp)
/* 0394 */ lw     $ra, 0x2C($sp)
/* 0398 */ lw     $s0, 0x20($sp)
/* 039C */ lw     $s1, 0x24($sp)
/* 03A0 */ jr     $ra
/* 03A4 */ addiu  $sp, $sp, 0x68

# export 1
glabel SHbluemushroom_control
/* 03A8 */ lui    $gp, 0x0
/* 03AC */ ori    $gp, $gp, 0x0
/* 03B0 */ nop
/* 03B4 */ addiu  $sp, $sp, -0xE0
/* 03B8 */ sw     $s2, 0x38($sp)
/* 03BC */ or     $s2, $a0, $zero
/* 03C0 */ sw     $ra, 0x44($sp)
/* 03C4 */ sw     $gp, 0x40($sp)
/* 03C8 */ sw     $s3, 0x3C($sp)
/* 03CC */ sw     $s1, 0x34($sp)
/* 03D0 */ sw     $s0, 0x30($sp)
/* 03D4 */ lw     $t9, GOT_objGetPlayer($gp)
/* 03D8 */ lw     $t6, 0x4C($s2)
/* 03DC */ lw     $s3, 0xB8($s2)
/* 03E0 */ jalr   $t9
/* 03E4 */ sw     $t6, 0xD8($sp)
/* 03E8 */ lw     $gp, 0x40($sp)
/* 03EC */ or     $s1, $v0, $zero
/* 03F0 */ lw     $t9, GOT_objGetSidekick($gp)
/* 03F4 */ jalr   $t9
/* 03F8 */ nop
/* 03FC */ sw     $v0, 0xD0($sp)
/* 0400 */ lbu    $t7, 0x136($s3)
/* 0404 */ addiu  $at, $zero, 0x8
/* 0408 */ lw     $gp, 0x40($sp)
/* 040C */ bne    $t7, $at, .L50C
/* 0410 */ or     $a0, $s2, $zero
/* 0414 */ lw     $t9, GOT_objPopMessage($gp)
/* 0418 */ addiu  $a1, $sp, 0xAC
/* 041C */ or     $a2, $zero, $zero
/* 0420 */ jalr   $t9
/* 0424 */ or     $a3, $zero, $zero
/* 0428 */ beqz   $v0, .L82C
/* 042C */ lw     $gp, 0x40($sp)
.L430:
/* 0430 */ lw     $t8, 0xAC($sp)
/* 0434 */ lui    $at, 0x7
/* 0438 */ ori    $at, $at, 0xB
/* 043C */ bne    $t8, $at, .L4E4
/* 0440 */ nop
/* 0444 */ lb     $t9, 0xAD($s2)
/* 0448 */ bnez   $t9, .L4D0
/* 044C */ nop
/* 0450 */ lw     $t0, 0x68($s1)
/* 0454 */ or     $a0, $s1, $zero
/* 0458 */ addiu  $a1, $zero, 0x10
/* 045C */ lw     $t1, 0x0($t0)
/* 0460 */ lw     $t9, 0x10C($t1)
/* 0464 */ jalr   $t9
/* 0468 */ nop
/* 046C */ lw     $t2, 0x68($v0)
/* 0470 */ lw     $gp, 0x40($sp)
/* 0474 */ or     $s0, $v0, $zero
/* 0478 */ lw     $t3, 0x0($t2)
/* 047C */ or     $a0, $v0, $zero
/* 0480 */ lw     $t9, 0x20($t3)
/* 0484 */ jalr   $t9
/* 0488 */ nop
/* 048C */ beqz   $v0, .L4B8
/* 0490 */ lw     $gp, 0x40($sp)
/* 0494 */ lw     $t4, 0x68($s0)
/* 0498 */ or     $a0, $s0, $zero
/* 049C */ addiu  $a1, $zero, 0x1
/* 04A0 */ lw     $t5, 0x0($t4)
/* 04A4 */ lw     $t9, 0x30($t5)
/* 04A8 */ jalr   $t9
/* 04AC */ nop
/* 04B0 */ b      .L4E4
/* 04B4 */ lw     $gp, 0x40($sp)
.L4B8:
/* 04B8 */ lw     $t9, GOT_bitTableIncrement($gp)
/* 04BC */ lh     $a0, 0x134($s3)
/* 04C0 */ jalr   $t9
/* 04C4 */ nop
/* 04C8 */ b      .L4E4
/* 04CC */ lw     $gp, 0x40($sp)
.L4D0:
/* 04D0 */ lw     $t9, GOT_bitTableIncrement($gp)
/* 04D4 */ lh     $a0, 0x134($s3)
/* 04D8 */ jalr   $t9
/* 04DC */ nop
/* 04E0 */ lw     $gp, 0x40($sp)
.L4E4:
/* 04E4 */ lw     $t9, GOT_objPopMessage($gp)
/* 04E8 */ or     $a0, $s2, $zero
/* 04EC */ addiu  $a1, $sp, 0xAC
/* 04F0 */ or     $a2, $zero, $zero
/* 04F4 */ jalr   $t9
/* 04F8 */ or     $a3, $zero, $zero
/* 04FC */ bnez   $v0, .L430
/* 0500 */ lw     $gp, 0x40($sp)
/* 0504 */ b      .L830
/* 0508 */ lw     $ra, 0x44($sp)
.L50C:
/* 050C */ lwc1   $f4, 0x108($s3)
/* 0510 */ addiu  $s0, $s2, 0x18
/* 0514 */ or     $a1, $s0, $zero
/* 0518 */ swc1   $f4, 0x10C($s3)
/* 051C */ lw     $t9, GOT_vec3fDistanceSquared($gp)
/* 0520 */ addiu  $a0, $s1, 0x18
/* 0524 */ jalr   $t9
/* 0528 */ nop
/* 052C */ lw     $s1, 0xD0($sp)
/* 0530 */ lw     $gp, 0x40($sp)
/* 0534 */ mov.s  $f12, $f0
/* 0538 */ bnez   $s1, .L558
/* 053C */ nop
/* 0540 */ lw     $t9, GOT_sqrtf($gp)
/* 0544 */ jalr   $t9
/* 0548 */ nop
/* 054C */ lw     $gp, 0x40($sp)
/* 0550 */ b      .L610
/* 0554 */ swc1   $f0, 0x108($s3)
.L558:
/* 0558 */ lw     $t9, GOT_vec3fDistanceSquared($gp)
/* 055C */ addiu  $a0, $s1, 0x18
/* 0560 */ or     $a1, $s0, $zero
/* 0564 */ jalr   $t9
/* 0568 */ swc1   $f12, 0xC4($sp)
/* 056C */ lwc1   $f12, 0xC4($sp)
/* 0570 */ lw     $gp, 0x40($sp)
/* 0574 */ mov.s  $f14, $f0
/* 0578 */ c.lt.s $f12, $f0
/* 057C */ nop
/* 0580 */ bc1f   .L5A0
/* 0584 */ nop
/* 0588 */ lw     $t9, GOT_sqrtf($gp)
/* 058C */ jalr   $t9
/* 0590 */ nop
/* 0594 */ lw     $gp, 0x40($sp)
/* 0598 */ b      .L5B8
/* 059C */ swc1   $f0, 0x108($s3)
.L5A0:
/* 05A0 */ lw     $t9, GOT_sqrtf($gp)
/* 05A4 */ mov.s  $f12, $f14
/* 05A8 */ jalr   $t9
/* 05AC */ nop
/* 05B0 */ lw     $gp, 0x40($sp)
/* 05B4 */ swc1   $f0, 0x108($s3)
.L5B8:
/* 05B8 */ lw     $t6, 0xD8($sp)
/* 05BC */ lwc1   $f6, 0x108($s3)
/* 05C0 */ lui    $at, 0x4F80
/* 05C4 */ lbu    $t7, 0x1F($t6)
/* 05C8 */ mtc1   $t7, $f8
/* 05CC */ bgez   $t7, .L5E0
/* 05D0 */ cvt.s.w $f10, $f8
/* 05D4 */ mtc1   $at, $f16
/* 05D8 */ nop
/* 05DC */ add.s  $f10, $f10, $f16
.L5E0:
/* 05E0 */ c.lt.s $f6, $f10
/* 05E4 */ nop
/* 05E8 */ bc1f   .L610
/* 05EC */ nop
/* 05F0 */ lw     $t8, 0x68($s1)
/* 05F4 */ or     $a0, $s1, $zero
/* 05F8 */ addiu  $a1, $zero, 0x1
/* 05FC */ lw     $t0, 0x0($t8)
/* 0600 */ lw     $t9, 0x3C($t0)
/* 0604 */ jalr   $t9
/* 0608 */ nop
/* 060C */ lw     $gp, 0x40($sp)
.L610:
/* 0610 */ lw     $t9, GOT_objGetHit($gp)
/* 0614 */ or     $a0, $s2, $zero
/* 0618 */ addiu  $a1, $sp, 0xCC
/* 061C */ or     $a2, $zero, $zero
/* 0620 */ jalr   $t9
/* 0624 */ or     $a3, $zero, $zero
/* 0628 */ beqz   $v0, .L6D8
/* 062C */ lw     $gp, 0x40($sp)
/* 0630 */ lw     $t1, GOT_gDLL_amsfx($gp)
/* 0634 */ sw     $zero, 0x10($sp)
/* 0638 */ sw     $zero, 0x14($sp)
/* 063C */ lw     $t1, 0x0($t1)
/* 0640 */ sw     $zero, 0x18($sp)
/* 0644 */ or     $a0, $s2, $zero
/* 0648 */ lw     $t2, 0x0($t1)
/* 064C */ addiu  $a1, $zero, 0x744
/* 0650 */ addiu  $a2, $zero, 0x7F
/* 0654 */ lw     $t9, 0xC($t2)  # gDLL_amsfx[2]
/* 0658 */ or     $a3, $zero, $zero
/* 065C */ jalr   $t9
/* 0660 */ nop
/* 0664 */ lw     $t3, 0xCC($sp)
/* 0668 */ addiu  $at, $zero, 0x416
/* 066C */ lw     $gp, 0x40($sp)
/* 0670 */ lh     $t4, 0x46($t3)
/* 0674 */ addiu  $t5, $zero, 0x8
/* 0678 */ bnel   $t4, $at, .L6D0
/* 067C */ lbu    $t2, 0x137($s3)
/* 0680 */ sb     $t5, 0x136($s3)
/* 0684 */ lw     $a0, 0xCC($sp)
/* 0688 */ addiu  $a1, $zero, 0x1
/* 068C */ or     $a2, $s2, $zero
/* 0690 */ lw     $t7, 0x68($a0)
/* 0694 */ lw     $t8, 0x0($t7)
/* 0698 */ lw     $t9, 0x54($t8)
/* 069C */ jalr   $t9
/* 06A0 */ nop
/* 06A4 */ lh     $t0, 0x6($s2)
/* 06A8 */ lw     $gp, 0x40($sp)
/* 06AC */ or     $a0, $s2, $zero
/* 06B0 */ ori    $t1, $t0, 0x4000
/* 06B4 */ sh     $t1, 0x6($s2)
/* 06B8 */ lw     $t9, GOT_objHitsOff($gp)
/* 06BC */ jalr   $t9
/* 06C0 */ nop
/* 06C4 */ b      .L6D8
/* 06C8 */ lw     $gp, 0x40($sp)
/* 06CC */ lbu    $t2, 0x137($s3)
.L6D0:
/* 06D0 */ ori    $t3, $t2, 0x10
/* 06D4 */ sb     $t3, 0x137($s3)
.L6D8:
/* 06D8 */ lw     $a2, 0xD8($sp)
/* 06DC */ lbu    $t4, 0x18($a2)
/* 06E0 */ addiu  $t5, $t4, -0x1
/* 06E4 */ sltiu  $at, $t5, 0x5
/* 06E8 */ beqz   $at, .L70C
/* 06EC */ nop
/* 06F0 */ lw     $at, GOT_ro($gp)
/* 06F4 */ sll    $t5, $t5, 2
/* 06F8 */ addu   $at, $at, $t5
/* 06FC */ lw     $t5, %lo(jtbl_3C)($at)
/* 0700 */ addu   $t5, $t5, $gp
/* 0704 */ jr     $t5
/* 0708 */ nop
.L70C:
/* 070C */ lw     $t9, GOT_text($gp)
/* 0710 */ or     $a0, $s2, $zero
/* 0714 */ or     $a1, $s3, $zero
/* 0718 */ addiu  $t9, $t9, %lo(SHbluemushroom_updateState)
/* 071C */ jalr   $t9
/* 0720 */ nop
/* 0724 */ lbu    $t6, 0x137($s3)
/* 0728 */ lw     $gp, 0x40($sp)
/* 072C */ or     $a0, $s2, $zero
/* 0730 */ andi   $t7, $t6, 0x8
/* 0734 */ beqz   $t7, .L82C
/* 0738 */ addiu  $t8, $sp, 0xBC
/* 073C */ lw     $t9, GOT_hitTrackGetHeights($gp)
/* 0740 */ lw     $a1, 0xC($s2)
/* 0744 */ lw     $a2, 0x10($s2)
/* 0748 */ lw     $a3, 0x14($s2)
/* 074C */ sw     $zero, 0x18($sp)
/* 0750 */ sw     $zero, 0x14($sp)
/* 0754 */ jalr   $t9
/* 0758 */ sw     $t8, 0x10($sp)
/* 075C */ lw     $gp, 0x40($sp)
/* 0760 */ or     $a0, $v0, $zero
/* 0764 */ blez   $v0, .L7B0
/* 0768 */ or     $v1, $zero, $zero
/* 076C */ lui    $at, 0x4120
/* 0770 */ mtc1   $at, $f4
/* 0774 */ lwc1   $f18, 0x10($s2)
/* 0778 */ lw     $v0, 0xBC($sp)
/* 077C */ add.s  $f2, $f18, $f4
.L780:
/* 0780 */ lw     $t9, 0x0($v0)
/* 0784 */ addiu  $v1, $v1, 0x1
/* 0788 */ slt    $at, $v1, $a0
/* 078C */ lwc1   $f0, 0x0($t9)
/* 0790 */ c.lt.s $f0, $f2
/* 0794 */ nop
/* 0798 */ bc1f   .L7A8
/* 079C */ nop
/* 07A0 */ b      .L7B0
/* 07A4 */ swc1   $f0, 0x10($s2)
.L7A8:
/* 07A8 */ bnez   $at, .L780
/* 07AC */ addiu  $v0, $v0, 0x4
.L7B0:
/* 07B0 */ lw     $t9, GOT_hitLinesMove($gp)
/* 07B4 */ addiu  $t0, $sp, 0x58
/* 07B8 */ addiu  $t1, $zero, 0x8
/* 07BC */ addiu  $t2, $zero, -0x1
/* 07C0 */ addiu  $t3, $zero, 0xFF
/* 07C4 */ addiu  $t4, $zero, 0x14
/* 07C8 */ sw     $t4, 0x24($sp)
/* 07CC */ sw     $t3, 0x20($sp)
/* 07D0 */ sw     $t2, 0x1C($sp)
/* 07D4 */ sw     $t1, 0x18($sp)
/* 07D8 */ sw     $t0, 0x10($sp)
/* 07DC */ addiu  $a0, $s2, 0x80
/* 07E0 */ addiu  $a1, $s2, 0xC
/* 07E4 */ lui    $a2, 0x40C0
/* 07E8 */ addiu  $a3, $zero, 0x2
/* 07EC */ jalr   $t9
/* 07F0 */ sw     $s2, 0x14($sp)
/* 07F4 */ lw     $t5, 0xD8($sp)
/* 07F8 */ addiu  $at, $zero, 0x4
/* 07FC */ lw     $gp, 0x40($sp)
/* 0800 */ lbu    $t6, 0x18($t5)
/* 0804 */ bnel   $t6, $at, .L830
/* 0808 */ lw     $ra, 0x44($sp)
/* 080C */ beqz   $v0, .L82C
/* 0810 */ lb     $t7, 0xA8($sp)
/* 0814 */ addiu  $at, $zero, 0xD
/* 0818 */ bnel   $t7, $at, .L830
/* 081C */ lw     $ra, 0x44($sp)
/* 0820 */ lbu    $t8, 0x137($s3)
/* 0824 */ ori    $t9, $t8, 0x4
/* 0828 */ sb     $t9, 0x137($s3)
.L82C:
/* 082C */ lw     $ra, 0x44($sp)
.L830:
/* 0830 */ lw     $s0, 0x30($sp)
/* 0834 */ lw     $s1, 0x34($sp)
/* 0838 */ lw     $s2, 0x38($sp)
/* 083C */ lw     $s3, 0x3C($sp)
/* 0840 */ jr     $ra
/* 0844 */ addiu  $sp, $sp, 0xE0

# export 2
glabel SHbluemushroom_update
/* 0848 */ sw     $a0, 0x0($sp)
/* 084C */ jr     $ra
/* 0850 */ nop

# export 3
glabel SHbluemushroom_print
/* 0854 */ sw     $a0, 0x0($sp)
/* 0858 */ sw     $a1, 0x4($sp)
/* 085C */ sw     $a2, 0x8($sp)
/* 0860 */ sw     $a3, 0xC($sp)
/* 0864 */ jr     $ra
/* 0868 */ nop

# export 4
glabel SHbluemushroom_free
/* 086C */ lui    $gp, 0x0
/* 0870 */ ori    $gp, $gp, 0x0
/* 0874 */ nop
/* 0878 */ addiu  $sp, $sp, -0x28
/* 087C */ sw     $ra, 0x1C($sp)
/* 0880 */ sw     $gp, 0x18($sp)
/* 0884 */ sw     $a1, 0x2C($sp)
/* 0888 */ lw     $t9, GOT_objRemoveFromGroup($gp)
/* 088C */ lw     $t6, 0xB8($a0)
/* 0890 */ addiu  $a1, $zero, 0x33
/* 0894 */ jalr   $t9
/* 0898 */ sw     $t6, 0x24($sp)
/* 089C */ lw     $t7, 0x24($sp)
/* 08A0 */ lw     $gp, 0x18($sp)
/* 08A4 */ lw     $a0, 0x12C($t7)
/* 08A8 */ beql   $a0, $zero, .L8D8
/* 08AC */ lw     $ra, 0x1C($sp)
/* 08B0 */ lw     $t8, GOT_gDLL_amsfx($gp)
/* 08B4 */ lw     $t8, 0x0($t8)
/* 08B8 */ lw     $t9, 0x0($t8)
/* 08BC */ lw     $t9, 0x1C($t9)  # gDLL_amsfx[6]
/* 08C0 */ jalr   $t9
/* 08C4 */ nop
/* 08C8 */ lw     $t0, 0x24($sp)
/* 08CC */ lw     $gp, 0x18($sp)
/* 08D0 */ sw     $zero, 0x12C($t0)
/* 08D4 */ lw     $ra, 0x1C($sp)
.L8D8:
/* 08D8 */ addiu  $sp, $sp, 0x28
/* 08DC */ jr     $ra
/* 08E0 */ nop

# export 5
glabel SHbluemushroom_getModelFlags
/* 08E4 */ lw     $v1, 0x4C($a0)
/* 08E8 */ lbu    $v0, 0x20($v1)
/* 08EC */ sll    $t6, $v0, 11
/* 08F0 */ ori    $v0, $t6, 0x400
/* 08F4 */ jr     $ra
/* 08F8 */ nop

# export 6
glabel SHbluemushroom_getStateSize
/* 08FC */ sw     $a0, 0x0($sp)
/* 0900 */ sw     $a1, 0x4($sp)
/* 0904 */ addiu  $v0, $zero, 0x13C
/* 0908 */ jr     $ra
/* 090C */ nop

# Angle away from the player; tries steps of 20 degrees when a wall is in the way.
glabel SHbluemushroom_findFleeAngle
/* 0910 */ lui    $gp, 0x0
/* 0914 */ ori    $gp, $gp, 0x0
/* 0918 */ nop
/* 091C */ addiu  $sp, $sp, -0xB8
/* 0920 */ sdc1   $f20, 0x28($sp)
/* 0924 */ sw     $s0, 0x3C($sp)
/* 0928 */ mtc1   $a3, $f20
/* 092C */ or     $s0, $a0, $zero
/* 0930 */ sw     $ra, 0x5C($sp)
/* 0934 */ sw     $gp, 0x58($sp)
/* 0938 */ sw     $s6, 0x54($sp)
/* 093C */ sw     $s5, 0x50($sp)
/* 0940 */ sw     $s4, 0x4C($sp)
/* 0944 */ sw     $s3, 0x48($sp)
/* 0948 */ sw     $s2, 0x44($sp)
/* 094C */ sw     $s1, 0x40($sp)
/* 0950 */ sdc1   $f22, 0x30($sp)
/* 0954 */ sw     $a2, 0xC0($sp)
/* 0958 */ lwc1   $f4, 0xC($s0)
/* 095C */ lwc1   $f6, 0xC($a1)
/* 0960 */ lwc1   $f8, 0x14($s0)
/* 0964 */ lwc1   $f10, 0x14($a1)
/* 0968 */ sub.s  $f0, $f4, $f6
/* 096C */ lw     $t9, GOT_arctan2f($gp)
/* 0970 */ sub.s  $f2, $f8, $f10
/* 0974 */ neg.s  $f12, $f0
/* 0978 */ jalr   $t9
/* 097C */ neg.s  $f14, $f2
/* 0980 */ lw     $gp, 0x58($sp)
/* 0984 */ sll    $a0, $v0, 16
/* 0988 */ sra    $t6, $a0, 16
/* 098C */ lw     $t9, GOT_sinCosF_A($gp)
/* 0990 */ sh     $v0, 0xB6($sp)
/* 0994 */ or     $a0, $t6, $zero
/* 0998 */ jalr   $t9
/* 099C */ nop
/* 09A0 */ lw     $gp, 0x58($sp)
/* 09A4 */ lh     $a0, 0xB6($sp)
/* 09A8 */ swc1   $f0, 0xA4($sp)
/* 09AC */ lw     $t9, GOT_sinCosF_B($gp)
/* 09B0 */ jalr   $t9
/* 09B4 */ nop
/* 09B8 */ lwc1   $f2, 0xA4($sp)
/* 09BC */ swc1   $f0, 0xA0($sp)
/* 09C0 */ lwc1   $f16, 0xC($s0)
/* 09C4 */ mul.s  $f18, $f20, $f2
/* 09C8 */ lw     $gp, 0x58($sp)
/* 09CC */ addiu  $t9, $zero, 0xFF
/* 09D0 */ mul.s  $f10, $f20, $f0
/* 09D4 */ lw     $at, GOT_ro($gp)
/* 09D8 */ addiu  $s5, $sp, 0x74
/* 09DC */ addiu  $s2, $s0, 0xC
/* 09E0 */ lwc1   $f22, %lo(ro_50)($at)
/* 09E4 */ sub.s  $f4, $f16, $f18
/* 09E8 */ addiu  $t7, $zero, 0x8
/* 09EC */ addiu  $t8, $zero, -0x1
/* 09F0 */ mfc1   $a2, $f22
/* 09F4 */ swc1   $f4, 0x74($sp)
/* 09F8 */ lwc1   $f6, 0x10($s0)
/* 09FC */ or     $a0, $s2, $zero
/* 0A00 */ or     $a1, $s5, $zero
/* 0A04 */ swc1   $f6, 0x78($sp)
/* 0A08 */ lwc1   $f8, 0x14($s0)
/* 0A0C */ sw     $t9, 0x20($sp)
/* 0A10 */ lw     $t9, GOT_hitLinesMove($gp)
/* 0A14 */ sub.s  $f16, $f8, $f10
/* 0A18 */ sw     $zero, 0x24($sp)
/* 0A1C */ sw     $t8, 0x1C($sp)
/* 0A20 */ sw     $t7, 0x18($sp)
/* 0A24 */ swc1   $f16, 0x7C($sp)
/* 0A28 */ sw     $s0, 0x14($sp)
/* 0A2C */ sw     $zero, 0x10($sp)
/* 0A30 */ jalr   $t9
/* 0A34 */ addiu  $a3, $zero, 0x3
/* 0A38 */ lw     $gp, 0x58($sp)
/* 0A3C */ beqz   $v0, .LC3C
/* 0A40 */ lwc1   $f2, 0xA4($sp)
/* 0A44 */ lh     $v0, 0xB6($sp)
/* 0A48 */ lw     $t9, GOT_sinCosF_A($gp)
/* 0A4C */ mov.s  $f0, $f2
/* 0A50 */ sll    $s3, $v0, 16
/* 0A54 */ sll    $s4, $v0, 16
/* 0A58 */ sra    $t0, $s3, 16
/* 0A5C */ sra    $t1, $s4, 16
/* 0A60 */ or     $s3, $t0, $zero
/* 0A64 */ or     $s4, $t1, $zero
/* 0A68 */ swc1   $f0, 0x98($sp)
/* 0A6C */ swc1   $f0, 0x9C($sp)
/* 0A70 */ jalr   $t9
/* 0A74 */ addiu  $a0, $zero, 0xE38
/* 0A78 */ lw     $gp, 0x58($sp)
/* 0A7C */ swc1   $f0, 0x88($sp)
/* 0A80 */ addiu  $a0, $zero, -0xE38
/* 0A84 */ lw     $t9, GOT_sinCosF_A($gp)
/* 0A88 */ jalr   $t9
/* 0A8C */ nop
/* 0A90 */ lw     $gp, 0x58($sp)
/* 0A94 */ lwc1   $f2, 0xA0($sp)
/* 0A98 */ swc1   $f0, 0x8C($sp)
/* 0A9C */ lw     $t9, GOT_sinCosF_B($gp)
/* 0AA0 */ addiu  $a0, $zero, 0xE38
/* 0AA4 */ swc1   $f2, 0x90($sp)
/* 0AA8 */ jalr   $t9
/* 0AAC */ swc1   $f2, 0x94($sp)
/* 0AB0 */ lw     $gp, 0x58($sp)
/* 0AB4 */ swc1   $f0, 0x80($sp)
/* 0AB8 */ addiu  $a0, $zero, -0xE38
/* 0ABC */ lw     $t9, GOT_sinCosF_B($gp)
/* 0AC0 */ jalr   $t9
/* 0AC4 */ nop
/* 0AC8 */ lw     $gp, 0x58($sp)
/* 0ACC */ swc1   $f0, 0x84($sp)
/* 0AD0 */ or     $s1, $zero, $zero
/* 0AD4 */ addiu  $s6, $zero, 0x8
/* 0AD8 */ lwc1   $f18, 0x88($sp)
.LADC:
/* 0ADC */ lwc1   $f4, 0x90($sp)
/* 0AE0 */ lwc1   $f8, 0x98($sp)
/* 0AE4 */ lwc1   $f10, 0x80($sp)
/* 0AE8 */ mul.s  $f6, $f18, $f4
/* 0AEC */ lw     $t9, GOT_hitLinesMove($gp)
/* 0AF0 */ addiu  $s3, $s3, 0xE38
/* 0AF4 */ mul.s  $f16, $f8, $f10
/* 0AF8 */ sll    $t2, $s3, 16
/* 0AFC */ mfc1   $a2, $f22
/* 0B00 */ addiu  $t4, $zero, -0x1
/* 0B04 */ addiu  $t5, $zero, 0xFF
/* 0B08 */ sra    $s3, $t2, 16
/* 0B0C */ or     $a0, $s2, $zero
/* 0B10 */ add.s  $f2, $f6, $f16
/* 0B14 */ mul.s  $f6, $f4, $f10
/* 0B18 */ or     $a1, $s5, $zero
/* 0B1C */ addiu  $a3, $zero, 0x1
/* 0B20 */ mul.s  $f16, $f18, $f8
/* 0B24 */ swc1   $f2, 0x98($sp)
/* 0B28 */ lwc1   $f18, 0x98($sp)
/* 0B2C */ mul.s  $f8, $f18, $f20
/* 0B30 */ sub.s  $f4, $f6, $f16
/* 0B34 */ swc1   $f4, 0x90($sp)
/* 0B38 */ lwc1   $f10, 0xC($s0)
/* 0B3C */ lwc1   $f4, 0x90($sp)
/* 0B40 */ sub.s  $f6, $f10, $f8
/* 0B44 */ mul.s  $f18, $f4, $f20
/* 0B48 */ swc1   $f6, 0x74($sp)
/* 0B4C */ lwc1   $f16, 0x14($s0)
/* 0B50 */ sw     $zero, 0x24($sp)
/* 0B54 */ sw     $t5, 0x20($sp)
/* 0B58 */ sub.s  $f10, $f16, $f18
/* 0B5C */ sw     $t4, 0x1C($sp)
/* 0B60 */ sw     $s6, 0x18($sp)
/* 0B64 */ sw     $s0, 0x14($sp)
/* 0B68 */ swc1   $f10, 0x7C($sp)
/* 0B6C */ jalr   $t9
/* 0B70 */ sw     $zero, 0x10($sp)
/* 0B74 */ bnez   $v0, .LB84
/* 0B78 */ lw     $gp, 0x58($sp)
/* 0B7C */ b      .LC40
/* 0B80 */ or     $v0, $s3, $zero
.LB84:
/* 0B84 */ lwc1   $f8, 0x8C($sp)
/* 0B88 */ lwc1   $f6, 0x94($sp)
/* 0B8C */ lwc1   $f16, 0x9C($sp)
/* 0B90 */ lwc1   $f18, 0x84($sp)
/* 0B94 */ mul.s  $f4, $f8, $f6
/* 0B98 */ addiu  $t9, $zero, 0xFF
/* 0B9C */ addiu  $s4, $s4, -0xE38
/* 0BA0 */ mul.s  $f10, $f16, $f18
/* 0BA4 */ sll    $t6, $s4, 16
/* 0BA8 */ mfc1   $a2, $f22
/* 0BAC */ addiu  $t8, $zero, -0x1
/* 0BB0 */ sra    $s4, $t6, 16
/* 0BB4 */ or     $a0, $s2, $zero
/* 0BB8 */ or     $a1, $s5, $zero
/* 0BBC */ add.s  $f2, $f4, $f10
/* 0BC0 */ mul.s  $f4, $f6, $f18
/* 0BC4 */ addiu  $a3, $zero, 0x1
/* 0BC8 */ mul.s  $f10, $f8, $f16
/* 0BCC */ swc1   $f2, 0x9C($sp)
/* 0BD0 */ lwc1   $f8, 0x9C($sp)
/* 0BD4 */ mul.s  $f16, $f8, $f20
/* 0BD8 */ sub.s  $f6, $f4, $f10
/* 0BDC */ swc1   $f6, 0x94($sp)
/* 0BE0 */ lwc1   $f18, 0xC($s0)
/* 0BE4 */ lwc1   $f6, 0x94($sp)
/* 0BE8 */ sub.s  $f4, $f18, $f16
/* 0BEC */ mul.s  $f8, $f6, $f20
/* 0BF0 */ swc1   $f4, 0x74($sp)
/* 0BF4 */ lwc1   $f10, 0x14($s0)
/* 0BF8 */ sw     $t9, 0x20($sp)
/* 0BFC */ lw     $t9, GOT_hitLinesMove($gp)
/* 0C00 */ sub.s  $f18, $f10, $f8
/* 0C04 */ sw     $zero, 0x24($sp)
/* 0C08 */ sw     $t8, 0x1C($sp)
/* 0C0C */ sw     $s6, 0x18($sp)
/* 0C10 */ swc1   $f18, 0x7C($sp)
/* 0C14 */ sw     $s0, 0x14($sp)
/* 0C18 */ jalr   $t9
/* 0C1C */ sw     $zero, 0x10($sp)
/* 0C20 */ bnez   $v0, .LC30
/* 0C24 */ lw     $gp, 0x58($sp)
/* 0C28 */ b      .LC40
/* 0C2C */ or     $v0, $s4, $zero
.LC30:
/* 0C30 */ addiu  $s1, $s1, 0x1
/* 0C34 */ bnel   $s1, $s6, .LADC
/* 0C38 */ lwc1   $f18, 0x88($sp)
.LC3C:
/* 0C3C */ lh     $v0, 0xB6($sp)
.LC40:
/* 0C40 */ lw     $ra, 0x5C($sp)
/* 0C44 */ ldc1   $f20, 0x28($sp)
/* 0C48 */ ldc1   $f22, 0x30($sp)
/* 0C4C */ lw     $s0, 0x3C($sp)
/* 0C50 */ lw     $s1, 0x40($sp)
/* 0C54 */ lw     $s2, 0x44($sp)
/* 0C58 */ lw     $s3, 0x48($sp)
/* 0C5C */ lw     $s4, 0x4C($sp)
/* 0C60 */ lw     $s5, 0x50($sp)
/* 0C64 */ lw     $s6, 0x54($sp)
/* 0C68 */ jr     $ra
/* 0C6C */ addiu  $sp, $sp, 0xB8

# Keeps the path point ahead and returns the angle to it.
glabel SHbluemushroom_getCurveAngle
/* 0C70 */ lui    $gp, 0x0
/* 0C74 */ ori    $gp, $gp, 0x0
/* 0C78 */ nop
/* 0C7C */ addiu  $sp, $sp, -0x30
/* 0C80 */ sw     $s1, 0x20($sp)
/* 0C84 */ sw     $s0, 0x1C($sp)
/* 0C88 */ mtc1   $a3, $f12
/* 0C8C */ or     $s0, $a2, $zero
/* 0C90 */ or     $s1, $a0, $zero
/* 0C94 */ sw     $ra, 0x2C($sp)
/* 0C98 */ sw     $gp, 0x28($sp)
/* 0C9C */ sw     $s2, 0x24($sp)
/* 0CA0 */ sdc1   $f20, 0x10($sp)
/* 0CA4 */ sw     $a1, 0x34($sp)
/* 0CA8 */ mul.s  $f20, $f12, $f12
/* 0CAC */ lw     $s2, GOT_gDLL_curves($gp)
.LCB0:
/* 0CB0 */ lwc1   $f4, 0x68($s0)
.LCB4:
/* 0CB4 */ lwc1   $f6, 0xC($s1)
/* 0CB8 */ lwc1   $f8, 0x70($s0)
/* 0CBC */ lwc1   $f10, 0x14($s1)
/* 0CC0 */ sub.s  $f0, $f4, $f6
/* 0CC4 */ sub.s  $f2, $f8, $f10
/* 0CC8 */ mul.s  $f16, $f0, $f0
/* 0CCC */ nop
/* 0CD0 */ mul.s  $f18, $f2, $f2
/* 0CD4 */ add.s  $f4, $f16, $f18
/* 0CD8 */ c.lt.s $f4, $f20
/* 0CDC */ nop
/* 0CE0 */ bc1f   .LD38
/* 0CE4 */ nop
/* 0CE8 */ lw     $t9, GOT_curveMoveAdvance($gp)
/* 0CEC */ or     $a0, $s0, $zero
/* 0CF0 */ lw     $a1, 0x120($s0)
/* 0CF4 */ jalr   $t9
/* 0CF8 */ nop
/* 0CFC */ bnez   $v0, .LD10
/* 0D00 */ lw     $gp, 0x28($sp)
/* 0D04 */ lw     $t6, 0x10($s0)
/* 0D08 */ beql   $t6, $zero, .LCB4
/* 0D0C */ lwc1   $f4, 0x68($s0)
.LD10:
/* 0D10 */ lw     $t7, 0x0($s2)
/* 0D14 */ or     $a0, $s0, $zero
/* 0D18 */ lw     $t8, 0x0($t7)
/* 0D1C */ lw     $t9, 0x90($t8)  # gDLL_curves[35]
/* 0D20 */ jalr   $t9
/* 0D24 */ nop
/* 0D28 */ beqz   $v0, .LCB0
/* 0D2C */ lw     $gp, 0x28($sp)
/* 0D30 */ b      .LCB4
/* 0D34 */ lwc1   $f4, 0x68($s0)
.LD38:
/* 0D38 */ lw     $t9, GOT_arctan2f($gp)
/* 0D3C */ neg.s  $f12, $f0
/* 0D40 */ neg.s  $f14, $f2
/* 0D44 */ jalr   $t9
/* 0D48 */ nop
/* 0D4C */ sll    $t0, $v0, 16
/* 0D50 */ sra    $v0, $t0, 16
/* 0D54 */ lw     $gp, 0x28($sp)
/* 0D58 */ lw     $ra, 0x2C($sp)
/* 0D5C */ ldc1   $f20, 0x10($sp)
/* 0D60 */ lw     $s0, 0x1C($sp)
/* 0D64 */ lw     $s1, 0x20($sp)
/* 0D68 */ lw     $s2, 0x24($sp)
/* 0D6C */ jr     $ra
/* 0D70 */ addiu  $sp, $sp, 0x30

# Watch, sneak off, flee, stunned (240-300 ticks), collected.
glabel SHbluemushroom_updateState
/* 0D74 */ lui    $gp, 0x0
/* 0D78 */ ori    $gp, $gp, 0x0
/* 0D7C */ nop
/* 0D80 */ addiu  $sp, $sp, -0x88
/* 0D84 */ sw     $s1, 0x2C($sp)
/* 0D88 */ sw     $s0, 0x28($sp)
/* 0D8C */ or     $s0, $a1, $zero
/* 0D90 */ or     $s1, $a0, $zero
/* 0D94 */ sw     $ra, 0x34($sp)
/* 0D98 */ sw     $gp, 0x30($sp)
/* 0D9C */ sw     $a2, 0x90($sp)
/* 0DA0 */ lw     $t9, GOT_objGetPlayer($gp)
/* 0DA4 */ jalr   $t9
/* 0DA8 */ nop
/* 0DAC */ sw     $v0, 0x44($sp)
/* 0DB0 */ lbu    $t6, 0x137($s0)
/* 0DB4 */ lw     $gp, 0x30($sp)
/* 0DB8 */ andi   $t8, $t6, 0xFFF7
/* 0DBC */ andi   $t9, $t8, 0x4
/* 0DC0 */ beqz   $t9, .LDD0
/* 0DC4 */ sb     $t8, 0x137($s0)
/* 0DC8 */ addiu  $t0, $zero, 0x6
/* 0DCC */ sb     $t0, 0x136($s0)
.LDD0:
/* 0DD0 */ lw     $at, GOT_D_8008C958($gp)
/* 0DD4 */ lbu    $t1, 0xAF($s1)
/* 0DD8 */ lwc1   $f4, 0x10C($s0)
/* 0DDC */ lwc1   $f6, 0x108($s0)
/* 0DE0 */ lwc1   $f10, 0x0($at)
/* 0DE4 */ ori    $t2, $t1, 0x8
/* 0DE8 */ sb     $t2, 0xAF($s1)
/* 0DEC */ lbu    $v1, 0x136($s0)
/* 0DF0 */ sub.s  $f8, $f4, $f6
/* 0DF4 */ sltiu  $at, $v1, 0xA
/* 0DF8 */ beqz   $at, .L1544
/* 0DFC */ div.s  $f16, $f8, $f10
/* 0E00 */ lw     $at, GOT_ro($gp)
/* 0E04 */ sll    $t3, $v1, 2
/* 0E08 */ addu   $at, $at, $t3
/* 0E0C */ lw     $t3, %lo(jtbl_54)($at)
/* 0E10 */ addu   $t3, $t3, $gp
/* 0E14 */ jr     $t3
/* 0E18 */ nop
.LE1C:
/* 0E1C */ lbu    $v0, 0x137($s0)
/* 0E20 */ addiu  $t5, $zero, 0x9
/* 0E24 */ lw     $t6, 0x90($sp)
/* 0E28 */ andi   $t4, $v0, 0x10
/* 0E2C */ beql   $t4, $zero, .LE40
/* 0E30 */ lbu    $t7, 0x19($t6)
/* 0E34 */ b      .L1544
/* 0E38 */ sb     $t5, 0x136($s0)
/* 0E3C */ lbu    $t7, 0x19($t6)
.LE40:
/* 0E40 */ lwc1   $f0, 0x108($s0)
/* 0E44 */ lui    $at, 0x4F80
/* 0E48 */ mtc1   $t7, $f18
/* 0E4C */ lw     $t4, 0x90($sp)
/* 0E50 */ bgez   $t7, .LE64
/* 0E54 */ cvt.s.w $f4, $f18
/* 0E58 */ mtc1   $at, $f6
/* 0E5C */ nop
/* 0E60 */ add.s  $f4, $f4, $f6
.LE64:
/* 0E64 */ c.lt.s $f0, $f4
/* 0E68 */ andi   $t8, $v0, 0x2
/* 0E6C */ bc1fl  .LF18
/* 0E70 */ lbu    $t5, 0x1F($t4)
/* 0E74 */ beqz   $t8, .LEA4
/* 0E78 */ or     $a0, $s1, $zero
/* 0E7C */ lw     $t9, GOT_text($gp)
/* 0E80 */ or     $a0, $s1, $zero
/* 0E84 */ lw     $a1, 0x44($sp)
/* 0E88 */ addiu  $t9, $t9, %lo(SHbluemushroom_getCurveAngle)
/* 0E8C */ or     $a2, $s0, $zero
/* 0E90 */ jalr   $t9
/* 0E94 */ lw     $a3, 0x118($s0)
/* 0E98 */ lw     $gp, 0x30($sp)
/* 0E9C */ b      .LEC4
/* 0EA0 */ sh     $v0, 0x130($s0)
.LEA4:
/* 0EA4 */ lw     $t9, GOT_text($gp)
/* 0EA8 */ lw     $a1, 0x44($sp)
/* 0EAC */ or     $a2, $s0, $zero
/* 0EB0 */ addiu  $t9, $t9, %lo(SHbluemushroom_findFleeAngle)
/* 0EB4 */ jalr   $t9
/* 0EB8 */ lw     $a3, 0x118($s0)
/* 0EBC */ lw     $gp, 0x30($sp)
/* 0EC0 */ sh     $v0, 0x130($s0)
.LEC4:
/* 0EC4 */ lw     $t0, GOT_gDLL_amsfx($gp)
/* 0EC8 */ addiu  $t9, $zero, 0x1
/* 0ECC */ sb     $t9, 0x136($s0)
/* 0ED0 */ lw     $t0, 0x0($t0)
/* 0ED4 */ sw     $zero, 0x18($sp)
/* 0ED8 */ sw     $zero, 0x14($sp)
/* 0EDC */ sw     $zero, 0x10($sp)
/* 0EE0 */ lw     $t1, 0x0($t0)
/* 0EE4 */ or     $a0, $s1, $zero
/* 0EE8 */ addiu  $a1, $zero, 0x53C
/* 0EEC */ lw     $t9, 0xC($t1)  # gDLL_amsfx[2]
/* 0EF0 */ addiu  $a2, $zero, 0x7F
/* 0EF4 */ or     $a3, $zero, $zero
/* 0EF8 */ jalr   $t9
/* 0EFC */ nop
/* 0F00 */ lh     $t2, 0x130($s0)
/* 0F04 */ lw     $gp, 0x30($sp)
/* 0F08 */ addiu  $t3, $t2, -0x4000
/* 0F0C */ b      .L1544
/* 0F10 */ sh     $t3, 0x0($s1)
/* 0F14 */ lbu    $t5, 0x1F($t4)
.LF18:
/* 0F18 */ lui    $at, 0x4F80
/* 0F1C */ addiu  $t6, $zero, 0x3
/* 0F20 */ mtc1   $t5, $f8
/* 0F24 */ bgez   $t5, .LF38
/* 0F28 */ cvt.s.w $f10, $f8
/* 0F2C */ mtc1   $at, $f18
/* 0F30 */ nop
/* 0F34 */ add.s  $f10, $f10, $f18
.LF38:
/* 0F38 */ c.lt.s $f0, $f10
/* 0F3C */ nop
/* 0F40 */ bc1fl  .L1548
/* 0F44 */ lbu    $t1, 0xAF($s1)
/* 0F48 */ b      .L1544
/* 0F4C */ sb     $t6, 0x136($s0)
.LF50:
/* 0F50 */ lbu    $v0, 0x137($s0)
/* 0F54 */ addiu  $t8, $zero, 0x9
/* 0F58 */ andi   $t7, $v0, 0x10
/* 0F5C */ beqz   $t7, .LF6C
/* 0F60 */ ori    $t1, $v0, 0x8
/* 0F64 */ b      .L1544
/* 0F68 */ sb     $t8, 0x136($s0)
.LF6C:
/* 0F6C */ andi   $t9, $t1, 0x1
/* 0F70 */ beqz   $t9, .L1544
/* 0F74 */ sb     $t1, 0x137($s0)
/* 0F78 */ b      .L1544
/* 0F7C */ sb     $zero, 0x136($s0)
.LF80:
/* 0F80 */ lbu    $v0, 0x137($s0)
/* 0F84 */ addiu  $t3, $zero, 0x9
/* 0F88 */ andi   $t2, $v0, 0x10
/* 0F8C */ beqz   $t2, .LF9C
/* 0F90 */ andi   $t4, $v0, 0x1
/* 0F94 */ b      .L1544
/* 0F98 */ sb     $t3, 0x136($s0)
.LF9C:
/* 0F9C */ beqz   $t4, .LFBC
/* 0FA0 */ addiu  $at, $zero, 0x3
/* 0FA4 */ bne    $v1, $at, .LFB4
/* 0FA8 */ addiu  $t5, $zero, 0x4
/* 0FAC */ b      .L1544
/* 0FB0 */ sb     $t5, 0x136($s0)
.LFB4:
/* 0FB4 */ b      .L1544
/* 0FB8 */ sb     $zero, 0x136($s0)
.LFBC:
/* 0FBC */ lbu    $t6, 0x137($s0)
/* 0FC0 */ addiu  $t8, $zero, 0x9
/* 0FC4 */ lw     $t0, 0x44($sp)
/* 0FC8 */ andi   $t7, $t6, 0x10
/* 0FCC */ beql   $t7, $zero, .LFE0
/* 0FD0 */ lwc1   $f6, 0xC($s1)
/* 0FD4 */ b      .L1544
/* 0FD8 */ sb     $t8, 0x136($s0)
/* 0FDC */ lwc1   $f6, 0xC($s1)
.LFE0:
/* 0FE0 */ lwc1   $f4, 0xC($t0)
/* 0FE4 */ lwc1   $f8, 0x14($s1)
/* 0FE8 */ lwc1   $f18, 0x14($t0)
/* 0FEC */ sub.s  $f0, $f6, $f4
/* 0FF0 */ lw     $t9, GOT_arctan2f($gp)
/* 0FF4 */ swc1   $f16, 0x84($sp)
/* 0FF8 */ sub.s  $f2, $f8, $f18
/* 0FFC */ neg.s  $f12, $f0
/* 1000 */ jalr   $t9
/* 1004 */ neg.s  $f14, $f2
/* 1008 */ lw     $gp, 0x30($sp)
/* 100C */ lwc1   $f16, 0x84($sp)
/* 1010 */ sh     $v0, 0x0($s1)
/* 1014 */ lw     $t1, 0x90($sp)
/* 1018 */ lwc1   $f0, 0x108($s0)
/* 101C */ lui    $at, 0x4F80
/* 1020 */ lbu    $t9, 0x1F($t1)
/* 1024 */ addiu  $t2, $zero, 0x7
/* 1028 */ lw     $t3, 0x90($sp)
/* 102C */ mtc1   $t9, $f10
/* 1030 */ bgez   $t9, .L1044
/* 1034 */ cvt.s.w $f6, $f10
/* 1038 */ mtc1   $at, $f4
/* 103C */ nop
/* 1040 */ add.s  $f6, $f6, $f4
.L1044:
/* 1044 */ lui    $at, 0x4120
/* 1048 */ mtc1   $at, $f8
/* 104C */ nop
/* 1050 */ add.s  $f18, $f6, $f8
/* 1054 */ c.lt.s $f18, $f0
/* 1058 */ nop
/* 105C */ bc1fl  .L1070
/* 1060 */ lbu    $t4, 0x19($t3)
/* 1064 */ b      .L1544
/* 1068 */ sb     $t2, 0x136($s0)
/* 106C */ lbu    $t4, 0x19($t3)
.L1070:
/* 1070 */ lui    $at, 0x4F80
/* 1074 */ mtc1   $t4, $f10
/* 1078 */ bgez   $t4, .L108C
/* 107C */ cvt.s.w $f4, $f10
/* 1080 */ mtc1   $at, $f6
/* 1084 */ nop
/* 1088 */ add.s  $f4, $f4, $f6
.L108C:
/* 108C */ c.lt.s $f0, $f4
/* 1090 */ nop
/* 1094 */ bc1fl  .L1548
/* 1098 */ lbu    $t1, 0xAF($s1)
/* 109C */ lw     $at, GOT_ro($gp)
/* 10A0 */ lwc1   $f8, %lo(ro_7C)($at)
/* 10A4 */ c.le.s $f8, $f16
/* 10A8 */ nop
/* 10AC */ bc1fl  .L1164
/* 10B0 */ lbu    $t3, 0x137($s0)
/* 10B4 */ lbu    $t5, 0x137($s0)
/* 10B8 */ lw     $a1, 0x44($sp)
/* 10BC */ or     $a0, $s1, $zero
/* 10C0 */ andi   $t6, $t5, 0x2
/* 10C4 */ beqz   $t6, .L10F0
/* 10C8 */ nop
/* 10CC */ lw     $t9, GOT_text($gp)
/* 10D0 */ or     $a0, $s1, $zero
/* 10D4 */ or     $a2, $s0, $zero
/* 10D8 */ addiu  $t9, $t9, %lo(SHbluemushroom_getCurveAngle)
/* 10DC */ jalr   $t9
/* 10E0 */ lw     $a3, 0x118($s0)
/* 10E4 */ lw     $gp, 0x30($sp)
/* 10E8 */ b      .L1110
/* 10EC */ sh     $v0, 0x130($s0)
.L10F0:
/* 10F0 */ lw     $t9, GOT_text($gp)
/* 10F4 */ lw     $a1, 0x44($sp)
/* 10F8 */ or     $a2, $s0, $zero
/* 10FC */ addiu  $t9, $t9, %lo(SHbluemushroom_findFleeAngle)
/* 1100 */ jalr   $t9
/* 1104 */ lw     $a3, 0x118($s0)
/* 1108 */ lw     $gp, 0x30($sp)
/* 110C */ sh     $v0, 0x130($s0)
.L1110:
/* 1110 */ lw     $t8, GOT_gDLL_amsfx($gp)
/* 1114 */ addiu  $t7, $zero, 0x1
/* 1118 */ sb     $t7, 0x136($s0)
/* 111C */ lw     $t8, 0x0($t8)
/* 1120 */ sw     $zero, 0x18($sp)
/* 1124 */ sw     $zero, 0x14($sp)
/* 1128 */ sw     $zero, 0x10($sp)
/* 112C */ lw     $t0, 0x0($t8)
/* 1130 */ or     $a0, $s1, $zero
/* 1134 */ addiu  $a1, $zero, 0x53C
/* 1138 */ lw     $t9, 0xC($t0)  # gDLL_amsfx[2]
/* 113C */ addiu  $a2, $zero, 0x7F
/* 1140 */ or     $a3, $zero, $zero
/* 1144 */ jalr   $t9
/* 1148 */ nop
/* 114C */ lh     $t1, 0x130($s0)
/* 1150 */ lw     $gp, 0x30($sp)
/* 1154 */ addiu  $t2, $t1, -0x4000
/* 1158 */ b      .L1544
/* 115C */ sh     $t2, 0x0($s1)
/* 1160 */ lbu    $t3, 0x137($s0)
.L1164:
/* 1164 */ lw     $a1, 0x44($sp)
/* 1168 */ or     $a0, $s1, $zero
/* 116C */ andi   $t4, $t3, 0x2
/* 1170 */ beqz   $t4, .L119C
/* 1174 */ nop
/* 1178 */ lw     $t9, GOT_text($gp)
/* 117C */ or     $a0, $s1, $zero
/* 1180 */ or     $a2, $s0, $zero
/* 1184 */ addiu  $t9, $t9, %lo(SHbluemushroom_getCurveAngle)
/* 1188 */ jalr   $t9
/* 118C */ lw     $a3, 0x11C($s0)
/* 1190 */ lw     $gp, 0x30($sp)
/* 1194 */ b      .L11BC
/* 1198 */ sh     $v0, 0x130($s0)
.L119C:
/* 119C */ lw     $t9, GOT_text($gp)
/* 11A0 */ lw     $a1, 0x44($sp)
/* 11A4 */ or     $a2, $s0, $zero
/* 11A8 */ addiu  $t9, $t9, %lo(SHbluemushroom_findFleeAngle)
/* 11AC */ jalr   $t9
/* 11B0 */ lw     $a3, 0x11C($s0)
/* 11B4 */ lw     $gp, 0x30($sp)
/* 11B8 */ sh     $v0, 0x130($s0)
.L11BC:
/* 11BC */ lw     $t6, GOT_gDLL_amsfx($gp)
/* 11C0 */ addiu  $t5, $zero, 0x5
/* 11C4 */ sb     $t5, 0x136($s0)
/* 11C8 */ lw     $t6, 0x0($t6)
/* 11CC */ sw     $zero, 0x18($sp)
/* 11D0 */ sw     $zero, 0x14($sp)
/* 11D4 */ sw     $zero, 0x10($sp)
/* 11D8 */ lw     $t7, 0x0($t6)
/* 11DC */ or     $a0, $s1, $zero
/* 11E0 */ addiu  $a1, $zero, 0x53C
/* 11E4 */ lw     $t9, 0xC($t7)  # gDLL_amsfx[2]
/* 11E8 */ addiu  $a2, $zero, 0x7F
/* 11EC */ or     $a3, $zero, $zero
/* 11F0 */ jalr   $t9
/* 11F4 */ nop
/* 11F8 */ lh     $t8, 0x130($s0)
/* 11FC */ lw     $gp, 0x30($sp)
/* 1200 */ b      .L1544
/* 1204 */ sh     $t8, 0x0($s1)
.L1208:
/* 1208 */ lbu    $v0, 0x137($s0)
/* 120C */ addiu  $at, $zero, 0x11
/* 1210 */ addiu  $t1, $zero, 0x9
/* 1214 */ andi   $t0, $v0, 0x11
/* 1218 */ bnel   $t0, $at, .L122C
/* 121C */ ori    $t2, $v0, 0x8
/* 1220 */ sb     $t1, 0x136($s0)
/* 1224 */ lbu    $v0, 0x137($s0)
/* 1228 */ ori    $t2, $v0, 0x8
.L122C:
/* 122C */ sb     $t2, 0x137($s0)
/* 1230 */ lw     $t3, 0x90($sp)
/* 1234 */ lui    $at, 0x4F80
/* 1238 */ lbu    $t4, 0x19($t3)
/* 123C */ mtc1   $t4, $f18
/* 1240 */ bgez   $t4, .L1254
/* 1244 */ cvt.s.w $f10, $f18
/* 1248 */ mtc1   $at, $f6
/* 124C */ nop
/* 1250 */ add.s  $f10, $f10, $f6
.L1254:
/* 1254 */ lui    $at, 0x4120
/* 1258 */ mtc1   $at, $f4
/* 125C */ lwc1   $f18, 0x108($s0)
/* 1260 */ add.s  $f8, $f10, $f4
/* 1264 */ c.lt.s $f8, $f18
/* 1268 */ nop
/* 126C */ bc1f   .L1290
/* 1270 */ nop
/* 1274 */ lbu    $t5, 0x137($s0)
/* 1278 */ addiu  $t7, $zero, 0x4
/* 127C */ andi   $t6, $t5, 0x1
/* 1280 */ beqz   $t6, .L1290
/* 1284 */ nop
/* 1288 */ b      .L1544
/* 128C */ sb     $t7, 0x136($s0)
.L1290:
/* 1290 */ lw     $at, GOT_ro($gp)
/* 1294 */ lwc1   $f6, %lo(ro_80)($at)
/* 1298 */ c.le.s $f6, $f16
/* 129C */ nop
/* 12A0 */ bc1fl  .L1548
/* 12A4 */ lbu    $t1, 0xAF($s1)
/* 12A8 */ lbu    $t9, 0x137($s0)
/* 12AC */ lw     $a1, 0x44($sp)
/* 12B0 */ or     $a0, $s1, $zero
/* 12B4 */ andi   $t8, $t9, 0x2
/* 12B8 */ beqz   $t8, .L12E4
/* 12BC */ nop
/* 12C0 */ lw     $t9, GOT_text($gp)
/* 12C4 */ or     $a0, $s1, $zero
/* 12C8 */ or     $a2, $s0, $zero
/* 12CC */ addiu  $t9, $t9, %lo(SHbluemushroom_getCurveAngle)
/* 12D0 */ jalr   $t9
/* 12D4 */ lw     $a3, 0x118($s0)
/* 12D8 */ lw     $gp, 0x30($sp)
/* 12DC */ b      .L1304
/* 12E0 */ sh     $v0, 0x130($s0)
.L12E4:
/* 12E4 */ lw     $t9, GOT_text($gp)
/* 12E8 */ lw     $a1, 0x44($sp)
/* 12EC */ or     $a2, $s0, $zero
/* 12F0 */ addiu  $t9, $t9, %lo(SHbluemushroom_findFleeAngle)
/* 12F4 */ jalr   $t9
/* 12F8 */ lw     $a3, 0x118($s0)
/* 12FC */ lw     $gp, 0x30($sp)
/* 1300 */ sh     $v0, 0x130($s0)
.L1304:
/* 1304 */ lw     $t1, GOT_gDLL_amsfx($gp)
/* 1308 */ addiu  $t0, $zero, 0x1
/* 130C */ sb     $t0, 0x136($s0)
/* 1310 */ lw     $t1, 0x0($t1)
/* 1314 */ sw     $zero, 0x18($sp)
/* 1318 */ sw     $zero, 0x14($sp)
/* 131C */ sw     $zero, 0x10($sp)
/* 1320 */ lw     $t2, 0x0($t1)
/* 1324 */ or     $a0, $s1, $zero
/* 1328 */ addiu  $a1, $zero, 0x53C
/* 132C */ lw     $t9, 0xC($t2)  # gDLL_amsfx[2]
/* 1330 */ addiu  $a2, $zero, 0x7F
/* 1334 */ or     $a3, $zero, $zero
/* 1338 */ jalr   $t9
/* 133C */ nop
/* 1340 */ lh     $t3, 0x130($s0)
/* 1344 */ lw     $gp, 0x30($sp)
/* 1348 */ addiu  $t4, $t3, -0x4000
/* 134C */ b      .L1544
/* 1350 */ sh     $t4, 0x0($s1)
.L1354:
/* 1354 */ lbu    $t5, 0x137($s0)
/* 1358 */ addiu  $t7, $zero, 0x8
/* 135C */ andi   $t6, $t5, 0x1
/* 1360 */ beql   $t6, $zero, .L1548
/* 1364 */ lbu    $t1, 0xAF($s1)
/* 1368 */ sb     $t7, 0x136($s0)
/* 136C */ lh     $t8, 0x6($s1)
/* 1370 */ or     $a0, $s1, $zero
/* 1374 */ ori    $t0, $t8, 0x4000
/* 1378 */ sh     $t0, 0x6($s1)
/* 137C */ lw     $t9, GOT_objHitsOff($gp)
/* 1380 */ jalr   $t9
/* 1384 */ nop
/* 1388 */ b      .L1544
/* 138C */ lw     $gp, 0x30($sp)
.L1390:
/* 1390 */ mtc1   $zero, $f2
/* 1394 */ lwc1   $f0, 0x124($s0)
/* 1398 */ c.le.s $f0, $f2
/* 139C */ nop
/* 13A0 */ bc1f   .L140C
/* 13A4 */ nop
/* 13A8 */ lw     $t1, GOT_gDLL_amsfx($gp)
/* 13AC */ sw     $zero, 0x10($sp)
/* 13B0 */ sw     $zero, 0x14($sp)
/* 13B4 */ lw     $t1, 0x0($t1)
/* 13B8 */ sw     $zero, 0x18($sp)
/* 13BC */ or     $a0, $s1, $zero
/* 13C0 */ lw     $t2, 0x0($t1)
/* 13C4 */ addiu  $a1, $zero, 0x745
/* 13C8 */ addiu  $a2, $zero, 0x7F
/* 13CC */ lw     $t9, 0xC($t2)  # gDLL_amsfx[2]
/* 13D0 */ addiu  $a3, $s0, 0x12C
/* 13D4 */ jalr   $t9
/* 13D8 */ nop
/* 13DC */ lw     $gp, 0x30($sp)
/* 13E0 */ addiu  $a0, $zero, 0xF0
/* 13E4 */ addiu  $a1, $zero, 0x12C
/* 13E8 */ lw     $t9, GOT_mathRnd($gp)
/* 13EC */ jalr   $t9
/* 13F0 */ nop
/* 13F4 */ mtc1   $v0, $f10
/* 13F8 */ lw     $gp, 0x30($sp)
/* 13FC */ mtc1   $zero, $f2
/* 1400 */ cvt.s.w $f4, $f10
/* 1404 */ swc1   $f4, 0x124($s0)
/* 1408 */ lwc1   $f0, 0x124($s0)
.L140C:
/* 140C */ lw     $at, GOT_D_8008C958($gp)
/* 1410 */ lwc1   $f8, 0x0($at)
/* 1414 */ sub.s  $f18, $f0, $f8
/* 1418 */ swc1   $f18, 0x124($s0)
/* 141C */ lwc1   $f6, 0x124($s0)
/* 1420 */ c.le.s $f6, $f2
/* 1424 */ nop
/* 1428 */ bc1f   .L148C
/* 142C */ nop
/* 1430 */ lw     $t3, GOT_gDLL_expgfx($gp)
/* 1434 */ or     $a0, $s1, $zero
/* 1438 */ lw     $t3, 0x0($t3)
/* 143C */ lw     $t4, 0x0($t3)
/* 1440 */ lw     $t9, 0x14($t4)  # gDLL_expgfx[4]
/* 1444 */ jalr   $t9
/* 1448 */ nop
/* 144C */ lbu    $t5, 0x137($s0)
/* 1450 */ lw     $a0, 0x12C($s0)
/* 1454 */ lw     $gp, 0x30($sp)
/* 1458 */ andi   $t6, $t5, 0xFFEF
/* 145C */ sb     $zero, 0x136($s0)
/* 1460 */ beqz   $a0, .L1544
/* 1464 */ sb     $t6, 0x137($s0)
/* 1468 */ lw     $t7, GOT_gDLL_amsfx($gp)
/* 146C */ lw     $t7, 0x0($t7)
/* 1470 */ lw     $t8, 0x0($t7)
/* 1474 */ lw     $t9, 0x1C($t8)  # gDLL_amsfx[6]
/* 1478 */ jalr   $t9
/* 147C */ nop
/* 1480 */ lw     $gp, 0x30($sp)
/* 1484 */ b      .L1544
/* 1488 */ sw     $zero, 0x12C($s0)
.L148C:
/* 148C */ lw     $at, GOT_D_8008C958($gp)
/* 1490 */ lwc1   $f10, 0x128($s0)
/* 1494 */ addiu  $t0, $zero, -0x1
/* 1498 */ lwc1   $f4, 0x0($at)
/* 149C */ lui    $at, 0x4120
/* 14A0 */ sub.s  $f8, $f10, $f4
/* 14A4 */ swc1   $f8, 0x128($s0)
/* 14A8 */ lwc1   $f18, 0x128($s0)
/* 14AC */ c.le.s $f18, $f2
/* 14B0 */ nop
/* 14B4 */ bc1fl  .L1514
/* 14B8 */ lbu    $t3, 0xAF($s1)
/* 14BC */ mtc1   $at, $f6
/* 14C0 */ lw     $t1, GOT_gDLL_partfx($gp)
/* 14C4 */ lui    $at, 0x4140
/* 14C8 */ mtc1   $at, $f10
/* 14CC */ lw     $t1, 0x0($t1)
/* 14D0 */ sw     $t0, 0x10($sp)
/* 14D4 */ sw     $zero, 0x14($sp)
/* 14D8 */ swc1   $f6, 0x54($sp)
/* 14DC */ swc1   $f10, 0x58($sp)
/* 14E0 */ lw     $t2, 0x0($t1)
/* 14E4 */ or     $a0, $s1, $zero
/* 14E8 */ addiu  $a1, $zero, 0x51D
/* 14EC */ lw     $t9, 0x8($t2)  # gDLL_partfx[1]
/* 14F0 */ addiu  $a2, $sp, 0x48
/* 14F4 */ addiu  $a3, $zero, 0x2
/* 14F8 */ jalr   $t9
/* 14FC */ nop
/* 1500 */ lui    $at, 0x41A0
/* 1504 */ mtc1   $at, $f4
/* 1508 */ lw     $gp, 0x30($sp)
/* 150C */ swc1   $f4, 0x128($s0)
/* 1510 */ lbu    $t3, 0xAF($s1)
.L1514:
/* 1514 */ andi   $t4, $t3, 0xFFF7
/* 1518 */ b      .L1544
/* 151C */ sb     $t4, 0xAF($s1)
.L1520:
/* 1520 */ lbu    $t5, 0x137($s0)
/* 1524 */ addiu  $t7, $zero, 0x9
/* 1528 */ andi   $t6, $t5, 0x10
/* 152C */ beql   $t6, $zero, .L153C
/* 1530 */ lbu    $t8, 0xAF($s1)
/* 1534 */ sb     $t7, 0x136($s0)
/* 1538 */ lbu    $t8, 0xAF($s1)
.L153C:
/* 153C */ andi   $t0, $t8, 0xFFF7
/* 1540 */ sb     $t0, 0xAF($s1)
.L1544:
/* 1544 */ lbu    $t1, 0xAF($s1)
.L1548:
/* 1548 */ andi   $t2, $t1, 0x1
/* 154C */ beql   $t2, $zero, .L1644
/* 1550 */ lbu    $v1, 0x136($s0)
/* 1554 */ lb     $t9, 0xAD($s1)
/* 1558 */ bnez   $t9, .L15B8
/* 155C */ nop
/* 1560 */ lw     $t9, GOT_bitTableGet($gp)
/* 1564 */ addiu  $a0, $zero, 0x911
/* 1568 */ jalr   $t9
/* 156C */ nop
/* 1570 */ bnez   $v0, .L15B8
/* 1574 */ lw     $gp, 0x30($sp)
/* 1578 */ lw     $t3, GOT_gDLL_animseq($gp)
/* 157C */ addiu  $a0, $zero, 0x169
/* 1580 */ or     $a1, $zero, $zero
/* 1584 */ lw     $t3, 0x0($t3)
/* 1588 */ or     $a2, $zero, $zero
/* 158C */ lw     $t4, 0x0($t3)
/* 1590 */ lw     $t9, 0x7C($t4)  # gDLL_animseq[30]
/* 1594 */ jalr   $t9
/* 1598 */ nop
/* 159C */ lw     $gp, 0x30($sp)
/* 15A0 */ addiu  $a0, $zero, 0x911
/* 15A4 */ addiu  $a1, $zero, 0x1
/* 15A8 */ lw     $t9, GOT_bitTableSet($gp)
/* 15AC */ jalr   $t9
/* 15B0 */ nop
/* 15B4 */ lw     $gp, 0x30($sp)
.L15B8:
/* 15B8 */ lw     $t9, GOT_objSendMessage($gp)
/* 15BC */ lui    $a1, 0x7
/* 15C0 */ ori    $a1, $a1, 0xA
/* 15C4 */ lw     $a0, 0x44($sp)
/* 15C8 */ or     $a2, $s1, $zero
/* 15CC */ jalr   $t9
/* 15D0 */ addiu  $a3, $zero, 0x119
/* 15D4 */ lw     $t5, 0x90($sp)
/* 15D8 */ addiu  $at, $zero, -0x1
/* 15DC */ lw     $gp, 0x30($sp)
/* 15E0 */ lh     $a0, 0x1A($t5)
/* 15E4 */ beql   $a0, $at, .L1604
/* 15E8 */ lbu    $t6, 0xAF($s1)
/* 15EC */ lw     $t9, GOT_bitTableSet($gp)
/* 15F0 */ addiu  $a1, $zero, 0x1
/* 15F4 */ jalr   $t9
/* 15F8 */ nop
/* 15FC */ lw     $gp, 0x30($sp)
/* 1600 */ lbu    $t6, 0xAF($s1)
.L1604:
/* 1604 */ addiu  $t8, $zero, 0x2
/* 1608 */ ori    $t7, $t6, 0x8
/* 160C */ sb     $t7, 0xAF($s1)
/* 1610 */ lw     $a0, 0x12C($s0)
/* 1614 */ sb     $t8, 0x136($s0)
/* 1618 */ beql   $a0, $zero, .L1644
/* 161C */ lbu    $v1, 0x136($s0)
/* 1620 */ lw     $t0, GOT_gDLL_amsfx($gp)
/* 1624 */ lw     $t0, 0x0($t0)
/* 1628 */ lw     $t1, 0x0($t0)
/* 162C */ lw     $t9, 0x1C($t1)  # gDLL_amsfx[6]
/* 1630 */ jalr   $t9
/* 1634 */ nop
/* 1638 */ lw     $gp, 0x30($sp)
/* 163C */ sw     $zero, 0x12C($s0)
/* 1640 */ lbu    $v1, 0x136($s0)
.L1644:
/* 1644 */ lw     $t3, GOT_data($gp)
/* 1648 */ lh     $t5, 0xA0($s1)
/* 164C */ sll    $t2, $v1, 1
/* 1650 */ addiu  $t3, $t3, %lo(data_0)
/* 1654 */ addu   $t4, $t2, $t3
/* 1658 */ lh     $a1, 0x0($t4)
/* 165C */ beq    $t5, $a1, .L1680
/* 1660 */ nop
/* 1664 */ lw     $t9, GOT_objSetAnim($gp)
/* 1668 */ or     $a0, $s1, $zero
/* 166C */ lui    $a2, 0x3E80
/* 1670 */ jalr   $t9
/* 1674 */ or     $a3, $zero, $zero
/* 1678 */ lw     $gp, 0x30($sp)
/* 167C */ lbu    $v1, 0x136($s0)
.L1680:
/* 1680 */ lw     $t7, GOT_data($gp)
/* 1684 */ lw     $t9, GOT_objAdvanceAnim($gp)
/* 1688 */ lw     $a2, GOT_D_8008C958($gp)
/* 168C */ sll    $t6, $v1, 2
/* 1690 */ addiu  $t7, $t7, %lo(data_14)
/* 1694 */ addu   $t8, $t6, $t7
/* 1698 */ lw     $a1, 0x0($t8)
/* 169C */ or     $a0, $s1, $zero
/* 16A0 */ addiu  $a3, $sp, 0x60
/* 16A4 */ jalr   $t9
/* 16A8 */ lw     $a2, 0x0($a2)
/* 16AC */ beqz   $v0, .L16C4
/* 16B0 */ lw     $gp, 0x30($sp)
/* 16B4 */ lbu    $t0, 0x137($s0)
/* 16B8 */ ori    $t1, $t0, 0x1
/* 16BC */ b      .L16D0
/* 16C0 */ sb     $t1, 0x137($s0)
.L16C4:
/* 16C4 */ lbu    $t9, 0x137($s0)
/* 16C8 */ andi   $t2, $t9, 0xFFFE
/* 16CC */ sb     $t2, 0x137($s0)
.L16D0:
/* 16D0 */ lbu    $v1, 0x136($s0)
/* 16D4 */ addiu  $at, $zero, 0x1
/* 16D8 */ bnel   $v1, $at, .L1704
/* 16DC */ addiu  $at, $zero, 0x5
/* 16E0 */ lw     $at, GOT_D_8008C958($gp)
/* 16E4 */ lwc1   $f8, 0x60($sp)
/* 16E8 */ lwc1   $f10, 0x110($s0)
/* 16EC */ lwc1   $f18, 0x0($at)
/* 16F0 */ div.s  $f6, $f8, $f18
/* 16F4 */ mul.s  $f16, $f6, $f10
/* 16F8 */ b      .L1728
/* 16FC */ nop
/* 1700 */ addiu  $at, $zero, 0x5
.L1704:
/* 1704 */ bnel   $v1, $at, .L1724
/* 1708 */ mtc1   $zero, $f16
/* 170C */ lw     $at, GOT_D_8008C958($gp)
/* 1710 */ lwc1   $f4, 0x68($sp)
/* 1714 */ lwc1   $f8, 0x0($at)
/* 1718 */ b      .L1728
/* 171C */ div.s  $f16, $f4, $f8
/* 1720 */ mtc1   $zero, $f16
.L1724:
/* 1724 */ nop
.L1728:
/* 1728 */ lw     $t9, GOT_sinCosF_A($gp)
/* 172C */ lh     $a0, 0x130($s0)
/* 1730 */ swc1   $f16, 0x84($sp)
/* 1734 */ jalr   $t9
/* 1738 */ nop
/* 173C */ lwc1   $f16, 0x84($sp)
/* 1740 */ lw     $gp, 0x30($sp)
/* 1744 */ mul.s  $f18, $f0, $f16
/* 1748 */ swc1   $f18, 0x24($s1)
/* 174C */ lw     $t9, GOT_sinCosF_B($gp)
/* 1750 */ lh     $a0, 0x130($s0)
/* 1754 */ jalr   $t9
/* 1758 */ nop
/* 175C */ lwc1   $f16, 0x84($sp)
/* 1760 */ lw     $gp, 0x30($sp)
/* 1764 */ lwc1   $f6, 0x24($s1)
/* 1768 */ mul.s  $f12, $f0, $f16
/* 176C */ lw     $at, GOT_D_8008C958($gp)
/* 1770 */ or     $a0, $s1, $zero
/* 1774 */ addiu  $a2, $zero, 0x0
/* 1778 */ swc1   $f12, 0x2C($s1)
/* 177C */ lwc1   $f2, 0x0($at)
/* 1780 */ lw     $t9, GOT_objMove($gp)
/* 1784 */ mul.s  $f10, $f6, $f2
/* 1788 */ nop
/* 178C */ mul.s  $f4, $f12, $f2
/* 1790 */ mfc1   $a1, $f10
/* 1794 */ mfc1   $a3, $f4
/* 1798 */ jalr   $t9
/* 179C */ nop
/* 17A0 */ lw     $gp, 0x30($sp)
/* 17A4 */ lw     $ra, 0x34($sp)
/* 17A8 */ lw     $s0, 0x28($sp)
/* 17AC */ lw     $s1, 0x2C($sp)
/* 17B0 */ jr     $ra
/* 17B4 */ addiu  $sp, $sp, 0x88
/* 17B8 */ nop
/* 17BC */ nop

dll_rodata
ro_0:
    .asciz "MUSHROOM: trapped!!!!\n"
    .balign 4
    .asciz "MUSHROOM ERROR: no node found\n"
    .balign 4
ro_38:
    .word 0x3E4CCCCD  # 0.2f
jtbl_3C:
    .gpword .L70C
    .gpword .L70C
    .gpword .L70C
    .gpword .L70C
    .gpword .L70C
ro_50:
    .word 0x3DCCCCCD  # 0.1f
jtbl_54:
    .gpword .LE1C
    .gpword .LF50
    .gpword .L1354
    .gpword .LF80
    .gpword .LFBC
    .gpword .L1208
    .gpword .L1520
    .gpword .LF80
    .gpword .L1544
    .gpword .L1390
ro_7C:
    .word 0x3F0A3D71  # 0.54f
ro_80:
    .word 0x3F0A3D71  # 0.54f
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000

dll_data
data_0:
    .word 0x00000001
    .word 0x00060002
    .word 0x00030004
    .word 0x00000005
    .word 0x00060007
data_14:
    .word 0x3BA3D70A  # 0.005f
    .word 0x3C23D70A  # 0.01f
    .word 0x3BA3D70A  # 0.005f
    .word 0x3C23D70A  # 0.01f
    .word 0x3C23D70A  # 0.01f
    .word 0x3C75C28F  # 0.015f
    .word 0x3BA3D70A  # 0.005f
    .word 0x3C23D70A  # 0.01f
    .word 0x3BA3D70A  # 0.005f
    .word 0x3C449BA6  # 0.012f
    .word 0x00000000
