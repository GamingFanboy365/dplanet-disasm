# DLL 572 (id 0x816B): SB_Galleon (objects: SB_Galleon)
# text 0x2B30, rodata 0xF0, data 0x10, bss 0x0
.include "dll.inc"

dll_header 12, 1, 1
dll_ctor   SB_Galleon_ctor
dll_dtor   SB_Galleon_dtor
dll_export SB_Galleon_setup  # 0
dll_export SB_Galleon_control  # 1
dll_export SB_Galleon_update  # 2
dll_export SB_Galleon_print  # 3
dll_export SB_Galleon_free  # 4
dll_export SB_Galleon_getModelFlags  # 5
dll_export SB_Galleon_getStateSize  # 6
dll_export SB_Galleon_addDamage  # 7
dll_export SB_Galleon_getDamage  # 8
dll_export SB_Galleon_getPhase  # 9
dll_export SB_Galleon_getSeqMode  # 10
dll_export SB_Galleon_getAttackDelay  # 11
dll_header_end

dll_got
got_import objAddToGroup, 0x10
got_import func_80023A00, 0x14
got_import func_8003CD7C, 0x18
got_import gDLL_gameplay, 0x1C
got_import envLightFxStart, 0x20
got_import bitTableGet, 0x24
got_import gDLL_screenfade, 0x28
got_import gDLL_animseq, 0x2C
got_import objDrawModel, 0x30
got_import texFree, 0x34
got_import gDLL_amsfx, 0x38
got_import objRemoveFromGroup, 0x3C
got_import dllLoad, 0x40
got_import objGetList, 0x44
got_import dllFree, 0x48
got_import gDLL_minic, 0x4C
got_import D_8008C950, 0x50
got_import bitTableSet, 0x54
got_import objGetPlayer, 0x58
got_import envFxActionStart, 0x5C
got_import sinCosF_A, 0x60
got_import gDLL_camcontrol, 0x64
got_import sinCosF_B, 0x68
got_import joyGetPressed, 0x6C
got_import gDLL_subtitles, 0x70
got_import D_8008C958, 0x74
got_import sqrtf, 0x78
got_import mathRnd, 0x7C
got_import arctan2f, 0x80
got_import mtxfFromTransform, 0x84
got_import mtxfTransformPoint, 0x88
got_import gDLL_tasktext, 0x8C
dll_gp_relocs
    .word SB_Galleon_setup
    .word SB_Galleon_control
    .word SB_Galleon_print
    .word SB_Galleon_free
    .word SB_Galleon_addDamage
    .word SB_Galleon_seqCallback
    .word SB_Galleon_rockAtAnchor
    .word SB_Galleon_updateBattle
dll_data_relocs
dll_got_end

dll_text

glabel SB_Galleon_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel SB_Galleon_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel SB_Galleon_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x30
/* 0028 */ sw     $s0, 0x20($sp)
/* 002C */ or     $s0, $a0, $zero
/* 0030 */ sw     $ra, 0x2C($sp)
/* 0034 */ sw     $gp, 0x28($sp)
/* 0038 */ sw     $s1, 0x24($sp)
/* 003C */ sw     $a1, 0x34($sp)
/* 0040 */ sw     $a2, 0x38($sp)
/* 0044 */ lw     $t9, GOT_objAddToGroup($gp)
/* 0048 */ lw     $s1, 0xB8($s0)
/* 004C */ or     $a0, $s0, $zero
/* 0050 */ jalr   $t9
/* 0054 */ addiu  $a1, $zero, 0x4
/* 0058 */ lw     $gp, 0x28($sp)
/* 005C */ or     $a0, $s0, $zero
/* 0060 */ addiu  $a1, $zero, 0x5A
/* 0064 */ lw     $t9, GOT_func_80023A00($gp)
/* 0068 */ jalr   $t9
/* 006C */ nop
/* 0070 */ lw     $gp, 0x28($sp)
/* 0074 */ lwc1   $f4, 0xC($s0)
/* 0078 */ addiu  $v0, $zero, 0xF0
/* 007C */ lw     $t6, GOT_text($gp)
/* 0080 */ addiu  $t7, $zero, 0x1
/* 0084 */ addiu  $t8, $zero, 0xC8
/* 0088 */ addiu  $t6, $t6, %lo(SB_Galleon_seqCallback)
/* 008C */ sw     $t6, 0xBC($s0)
/* 0090 */ swc1   $f4, 0x2C($s1)
/* 0094 */ lwc1   $f6, 0x10($s0)
/* 0098 */ addiu  $t0, $zero, 0x4000
/* 009C */ addiu  $a0, $zero, 0x16D
/* 00A0 */ swc1   $f6, 0x30($s1)
/* 00A4 */ lwc1   $f8, 0x14($s0)
/* 00A8 */ sb     $t7, 0x2A($s1)
/* 00AC */ sh     $v0, 0x26($s1)
/* 00B0 */ sh     $v0, 0x7A($s1)
/* 00B4 */ sb     $zero, 0x80($s1)
/* 00B8 */ sh     $t8, 0x8C($s1)
/* 00BC */ swc1   $f8, 0x34($s1)
/* 00C0 */ lb     $t9, 0xAC($s0)
/* 00C4 */ sh     $t9, 0x7E($s1)
/* 00C8 */ sh     $t0, 0x0($s0)
/* 00CC */ sh     $zero, 0x2($s0)
/* 00D0 */ sh     $zero, 0x4($s0)
/* 00D4 */ lw     $t9, GOT_func_8003CD7C($gp)
/* 00D8 */ jalr   $t9
/* 00DC */ nop
/* 00E0 */ lw     $gp, 0x28($sp)
/* 00E4 */ addiu  $a0, $zero, 0x89
/* 00E8 */ lw     $t9, GOT_func_8003CD7C($gp)
/* 00EC */ lw     $at, GOT_data($gp)
/* 00F0 */ jalr   $t9
/* 00F4 */ sw     $v0, %lo(data_0)($at)
/* 00F8 */ lw     $gp, 0x28($sp)
/* 00FC */ addiu  $t1, $zero, 0x64
/* 0100 */ addiu  $a1, $zero, 0x1
/* 0104 */ lw     $at, GOT_data($gp)
/* 0108 */ lw     $t2, GOT_gDLL_gameplay($gp)
/* 010C */ sw     $v0, %lo(data_4)($at)
/* 0110 */ sw     $zero, 0x70($s1)
/* 0114 */ sb     $t1, 0x8E($s1)
/* 0118 */ lw     $t2, 0x0($t2)
/* 011C */ lb     $a0, 0xAC($s0)
/* 0120 */ lw     $t3, 0x0($t2)
/* 0124 */ lw     $t9, 0x44($t3)  # gDLL_gameplay[16]
/* 0128 */ jalr   $t9
/* 012C */ nop
/* 0130 */ lw     $gp, 0x28($sp)
/* 0134 */ or     $a0, $s0, $zero
/* 0138 */ or     $a1, $s0, $zero
/* 013C */ lw     $t9, GOT_envLightFxStart($gp)
/* 0140 */ addiu  $a2, $zero, 0x58
/* 0144 */ or     $a3, $zero, $zero
/* 0148 */ sw     $zero, 0x10($sp)
/* 014C */ jalr   $t9
/* 0150 */ sw     $zero, 0x14($sp)
/* 0154 */ lw     $gp, 0x28($sp)
/* 0158 */ lw     $ra, 0x2C($sp)
/* 015C */ lw     $s0, 0x20($sp)
/* 0160 */ lw     $s1, 0x24($sp)
/* 0164 */ jr     $ra
/* 0168 */ addiu  $sp, $sp, 0x30

# export 1
glabel SB_Galleon_control
/* 016C */ lui    $gp, 0x0
/* 0170 */ ori    $gp, $gp, 0x0
/* 0174 */ nop
/* 0178 */ addiu  $sp, $sp, -0x28
/* 017C */ sw     $s0, 0x14($sp)
/* 0180 */ or     $s0, $a0, $zero
/* 0184 */ sw     $ra, 0x1C($sp)
/* 0188 */ sw     $gp, 0x18($sp)
/* 018C */ lw     $v0, 0xB8($s0)
/* 0190 */ addiu  $a0, $zero, 0x75
/* 0194 */ lh     $t6, 0x7E($v0)
/* 0198 */ sb     $t6, 0xAC($s0)
/* 019C */ lw     $t9, GOT_bitTableGet($gp)
/* 01A0 */ sw     $v0, 0x24($sp)
/* 01A4 */ jalr   $t9
/* 01A8 */ nop
/* 01AC */ bnez   $v0, .L25C
/* 01B0 */ lw     $gp, 0x18($sp)
/* 01B4 */ lw     $t7, GOT_gDLL_gameplay($gp)
/* 01B8 */ lbu    $a0, 0x34($s0)
/* 01BC */ addiu  $a1, $zero, 0x1
/* 01C0 */ lw     $t7, 0x0($t7)
/* 01C4 */ lw     $t8, 0x0($t7)
/* 01C8 */ lw     $t9, 0x4C($t8)  # gDLL_gameplay[18]
/* 01CC */ jalr   $t9
/* 01D0 */ nop
/* 01D4 */ bnez   $v0, .L204
/* 01D8 */ lw     $gp, 0x18($sp)
/* 01DC */ lw     $t0, GOT_gDLL_gameplay($gp)
/* 01E0 */ lbu    $a0, 0x34($s0)
/* 01E4 */ addiu  $a1, $zero, 0x1
/* 01E8 */ lw     $t0, 0x0($t0)
/* 01EC */ addiu  $a2, $zero, 0x1
/* 01F0 */ lw     $t1, 0x0($t0)
/* 01F4 */ lw     $t9, 0x50($t1)  # gDLL_gameplay[19]
/* 01F8 */ jalr   $t9
/* 01FC */ nop
/* 0200 */ lw     $gp, 0x18($sp)
.L204:
/* 0204 */ lw     $t2, GOT_gDLL_gameplay($gp)
/* 0208 */ lbu    $a0, 0x34($s0)
/* 020C */ addiu  $a1, $zero, 0x3
/* 0210 */ lw     $t2, 0x0($t2)
/* 0214 */ lw     $t3, 0x0($t2)
/* 0218 */ lw     $t9, 0x4C($t3)  # gDLL_gameplay[18]
/* 021C */ jalr   $t9
/* 0220 */ nop
/* 0224 */ bnez   $v0, .L254
/* 0228 */ lw     $gp, 0x18($sp)
/* 022C */ lw     $t4, GOT_gDLL_gameplay($gp)
/* 0230 */ lbu    $a0, 0x34($s0)
/* 0234 */ addiu  $a1, $zero, 0x3
/* 0238 */ lw     $t4, 0x0($t4)
/* 023C */ addiu  $a2, $zero, 0x1
/* 0240 */ lw     $t5, 0x0($t4)
/* 0244 */ lw     $t9, 0x50($t5)  # gDLL_gameplay[19]
/* 0248 */ jalr   $t9
/* 024C */ nop
/* 0250 */ lw     $gp, 0x18($sp)
.L254:
/* 0254 */ b      .L418
/* 0258 */ sw     $zero, 0xDC($s0)
.L25C:
/* 025C */ lw     $v1, 0x24($sp)
/* 0260 */ addiu  $at, $zero, 0x1
/* 0264 */ lbu    $t6, 0x8A($v1)
/* 0268 */ bnel   $t6, $zero, .L288
/* 026C */ lb     $v0, 0x7C($v1)
/* 0270 */ lb     $t7, 0x7C($v1)
/* 0274 */ addiu  $t8, $zero, 0x1
/* 0278 */ blezl  $t7, .L288
/* 027C */ lb     $v0, 0x7C($v1)
/* 0280 */ sb     $t8, 0x8A($v1)
/* 0284 */ lb     $v0, 0x7C($v1)
.L288:
/* 0288 */ beqz   $v0, .L2B0
/* 028C */ nop
/* 0290 */ beq    $v0, $at, .L2CC
/* 0294 */ addiu  $at, $zero, 0x2
/* 0298 */ beq    $v0, $at, .L328
/* 029C */ addiu  $at, $zero, 0x3
/* 02A0 */ beq    $v0, $at, .L344
/* 02A4 */ nop
/* 02A8 */ b      .L41C
/* 02AC */ lw     $ra, 0x1C($sp)
.L2B0:
/* 02B0 */ lw     $t9, GOT_text($gp)
/* 02B4 */ or     $a0, $s0, $zero
/* 02B8 */ addiu  $t9, $t9, %lo(SB_Galleon_updateBattle)
/* 02BC */ jalr   $t9
/* 02C0 */ nop
/* 02C4 */ b      .L418
/* 02C8 */ lw     $gp, 0x18($sp)
.L2CC:
/* 02CC */ lw     $t0, GOT_gDLL_screenfade($gp)
/* 02D0 */ addiu  $a0, $zero, 0xA
/* 02D4 */ addiu  $a1, $zero, 0x1
/* 02D8 */ lw     $t0, 0x0($t0)
/* 02DC */ lw     $t1, 0x0($t0)
/* 02E0 */ lw     $t9, 0xC($t1)  # gDLL_screenfade[2]
/* 02E4 */ jalr   $t9
/* 02E8 */ nop
/* 02EC */ lw     $gp, 0x18($sp)
/* 02F0 */ addiu  $a0, $zero, 0x3
/* 02F4 */ or     $a1, $s0, $zero
/* 02F8 */ lw     $t2, GOT_gDLL_animseq($gp)
/* 02FC */ addiu  $a2, $zero, -0x1
/* 0300 */ lw     $t2, 0x0($t2)
/* 0304 */ lw     $t3, 0x0($t2)
/* 0308 */ lw     $t9, 0x48($t3)  # gDLL_animseq[17]
/* 030C */ jalr   $t9
/* 0310 */ nop
/* 0314 */ lw     $t5, 0x24($sp)
/* 0318 */ lw     $gp, 0x18($sp)
/* 031C */ addiu  $t4, $zero, 0x2
/* 0320 */ b      .L418
/* 0324 */ sb     $t4, 0x7C($t5)
.L328:
/* 0328 */ lw     $t9, GOT_text($gp)
/* 032C */ or     $a0, $s0, $zero
/* 0330 */ addiu  $t9, $t9, %lo(SB_Galleon_rockAtAnchor)
/* 0334 */ jalr   $t9
/* 0338 */ nop
/* 033C */ b      .L418
/* 0340 */ lw     $gp, 0x18($sp)
.L344:
/* 0344 */ lw     $t6, GOT_gDLL_gameplay($gp)
/* 0348 */ addiu  $a0, $zero, 0xB
/* 034C */ addiu  $a1, $zero, 0x1
/* 0350 */ lw     $t6, 0x0($t6)
/* 0354 */ lw     $t7, 0x0($t6)
/* 0358 */ lw     $t9, 0x44($t7)  # gDLL_gameplay[16]
/* 035C */ jalr   $t9
/* 0360 */ nop
/* 0364 */ lw     $gp, 0x18($sp)
/* 0368 */ addiu  $t8, $zero, -0x1
/* 036C */ sb     $t8, 0xAC($s0)
/* 0370 */ lw     $t0, GOT_gDLL_screenfade($gp)
/* 0374 */ addiu  $a0, $zero, 0x50
/* 0378 */ addiu  $a1, $zero, 0x1
/* 037C */ lw     $t0, 0x0($t0)
/* 0380 */ lw     $t1, 0x0($t0)
/* 0384 */ lw     $t9, 0xC($t1)  # gDLL_screenfade[2]
/* 0388 */ jalr   $t9
/* 038C */ nop
/* 0390 */ lw     $gp, 0x18($sp)
/* 0394 */ addiu  $a0, $zero, 0x2
/* 0398 */ or     $a1, $s0, $zero
/* 039C */ lw     $t2, GOT_gDLL_animseq($gp)
/* 03A0 */ addiu  $a2, $zero, -0x1
/* 03A4 */ lw     $t2, 0x0($t2)
/* 03A8 */ lw     $t3, 0x0($t2)
/* 03AC */ lw     $t9, 0x48($t3)  # gDLL_animseq[17]
/* 03B0 */ jalr   $t9
/* 03B4 */ nop
/* 03B8 */ lw     $gp, 0x18($sp)
/* 03BC */ addiu  $a0, $zero, 0x50
/* 03C0 */ addiu  $a1, $zero, 0x5
/* 03C4 */ lw     $t4, GOT_gDLL_gameplay($gp)
/* 03C8 */ lw     $t4, 0x0($t4)
/* 03CC */ lw     $t5, 0x0($t4)
/* 03D0 */ lw     $t9, 0x4C($t5)  # gDLL_gameplay[18]
/* 03D4 */ jalr   $t9
/* 03D8 */ nop
/* 03DC */ beqz   $v0, .L40C
/* 03E0 */ lw     $gp, 0x18($sp)
/* 03E4 */ lw     $t6, GOT_gDLL_gameplay($gp)
/* 03E8 */ addiu  $a0, $zero, 0x50
/* 03EC */ addiu  $a1, $zero, 0x5
/* 03F0 */ lw     $t6, 0x0($t6)
/* 03F4 */ or     $a2, $zero, $zero
/* 03F8 */ lw     $t7, 0x0($t6)
/* 03FC */ lw     $t9, 0x50($t7)  # gDLL_gameplay[19]
/* 0400 */ jalr   $t9
/* 0404 */ nop
/* 0408 */ lw     $gp, 0x18($sp)
.L40C:
/* 040C */ lw     $t0, 0x24($sp)
/* 0410 */ addiu  $t8, $zero, 0x4
/* 0414 */ sb     $t8, 0x7C($t0)
.L418:
/* 0418 */ lw     $ra, 0x1C($sp)
.L41C:
/* 041C */ lw     $s0, 0x14($sp)
/* 0420 */ addiu  $sp, $sp, 0x28
/* 0424 */ jr     $ra
/* 0428 */ nop

# export 2
glabel SB_Galleon_update
/* 042C */ sw     $a0, 0x0($sp)
/* 0430 */ jr     $ra
/* 0434 */ nop

# export 3
glabel SB_Galleon_print
/* 0438 */ lui    $gp, 0x0
/* 043C */ ori    $gp, $gp, 0x0
/* 0440 */ nop
/* 0444 */ addiu  $sp, $sp, -0x28
/* 0448 */ sw     $ra, 0x24($sp)
/* 044C */ sw     $gp, 0x20($sp)
/* 0450 */ lb     $t6, 0x3F($sp)
/* 0454 */ lw     $t7, 0x38($sp)
/* 0458 */ lui    $at, 0x3F80
/* 045C */ beql   $t6, $zero, .L480
/* 0460 */ lw     $ra, 0x24($sp)
/* 0464 */ lw     $t9, GOT_objDrawModel($gp)
/* 0468 */ mtc1   $at, $f18
/* 046C */ sw     $t7, 0x10($sp)
/* 0470 */ jalr   $t9
/* 0474 */ swc1   $f18, 0x14($sp)
/* 0478 */ lw     $gp, 0x20($sp)
/* 047C */ lw     $ra, 0x24($sp)
.L480:
/* 0480 */ addiu  $sp, $sp, 0x28
/* 0484 */ jr     $ra
/* 0488 */ nop

# export 4
glabel SB_Galleon_free
/* 048C */ lui    $gp, 0x0
/* 0490 */ ori    $gp, $gp, 0x0
/* 0494 */ nop
/* 0498 */ addiu  $sp, $sp, -0x20
/* 049C */ sw     $ra, 0x1C($sp)
/* 04A0 */ sw     $gp, 0x18($sp)
/* 04A4 */ sw     $s0, 0x14($sp)
/* 04A8 */ sw     $a0, 0x20($sp)
/* 04AC */ sw     $a1, 0x24($sp)
/* 04B0 */ lw     $a2, GOT_data($gp)
/* 04B4 */ lw     $t6, 0x20($sp)
/* 04B8 */ lw     $a2, %lo(data_0)($a2)
/* 04BC */ lw     $s0, 0xB8($t6)
/* 04C0 */ beqz   $a2, .L4E4
/* 04C4 */ nop
/* 04C8 */ lw     $t9, GOT_texFree($gp)
/* 04CC */ or     $a0, $a2, $zero
/* 04D0 */ jalr   $t9
/* 04D4 */ nop
/* 04D8 */ lw     $gp, 0x18($sp)
/* 04DC */ lw     $at, GOT_data($gp)
/* 04E0 */ sw     $zero, %lo(data_0)($at)
.L4E4:
/* 04E4 */ lw     $a0, GOT_data($gp)
/* 04E8 */ lw     $a0, %lo(data_4)($a0)
/* 04EC */ beql   $a0, $zero, .L510
/* 04F0 */ lw     $a0, 0x6C($s0)
/* 04F4 */ lw     $t9, GOT_texFree($gp)
/* 04F8 */ jalr   $t9
/* 04FC */ nop
/* 0500 */ lw     $gp, 0x18($sp)
/* 0504 */ lw     $at, GOT_data($gp)
/* 0508 */ sw     $zero, %lo(data_4)($at)
/* 050C */ lw     $a0, 0x6C($s0)
.L510:
/* 0510 */ beql   $a0, $zero, .L538
/* 0514 */ lw     $a0, 0x70($s0)
/* 0518 */ lw     $t7, GOT_gDLL_amsfx($gp)
/* 051C */ lw     $t7, 0x0($t7)
/* 0520 */ lw     $t8, 0x0($t7)
/* 0524 */ lw     $t9, 0x1C($t8)  # gDLL_amsfx[6]
/* 0528 */ jalr   $t9
/* 052C */ nop
/* 0530 */ lw     $gp, 0x18($sp)
/* 0534 */ lw     $a0, 0x70($s0)
.L538:
/* 0538 */ beqz   $a0, .L55C
/* 053C */ nop
/* 0540 */ lw     $t0, GOT_gDLL_amsfx($gp)
/* 0544 */ lw     $t0, 0x0($t0)
/* 0548 */ lw     $t1, 0x0($t0)
/* 054C */ lw     $t9, 0x1C($t1)  # gDLL_amsfx[6]
/* 0550 */ jalr   $t9
/* 0554 */ nop
/* 0558 */ lw     $gp, 0x18($sp)
.L55C:
/* 055C */ lw     $t9, GOT_objRemoveFromGroup($gp)
/* 0560 */ lw     $a0, 0x20($sp)
/* 0564 */ addiu  $a1, $zero, 0x4
/* 0568 */ jalr   $t9
/* 056C */ nop
/* 0570 */ lbu    $t2, 0x8A($s0)
/* 0574 */ lw     $gp, 0x18($sp)
/* 0578 */ lw     $t3, 0x24($sp)
/* 057C */ beql   $t2, $zero, .L594
/* 0580 */ lw     $ra, 0x1C($sp)
/* 0584 */ bnel   $t3, $zero, .L594
/* 0588 */ lw     $ra, 0x1C($sp)
/* 058C */ sb     $zero, 0x8A($s0)
/* 0590 */ lw     $ra, 0x1C($sp)
.L594:
/* 0594 */ lw     $s0, 0x14($sp)
/* 0598 */ addiu  $sp, $sp, 0x20
/* 059C */ jr     $ra
/* 05A0 */ nop

# export 5
glabel SB_Galleon_getModelFlags
/* 05A4 */ sw     $a0, 0x0($sp)
/* 05A8 */ or     $v0, $zero, $zero
/* 05AC */ jr     $ra
/* 05B0 */ nop

# export 6
glabel SB_Galleon_getStateSize
/* 05B4 */ sw     $a0, 0x0($sp)
/* 05B8 */ sw     $a1, 0x4($sp)
/* 05BC */ addiu  $v0, $zero, 0x90
/* 05C0 */ jr     $ra
/* 05C4 */ nop

# export 7, called when a propeller, a gun or the head is hit; counts up
# export 7
glabel SB_Galleon_addDamage
/* 05C8 */ lui    $gp, 0x0
/* 05CC */ ori    $gp, $gp, 0x0
/* 05D0 */ nop
/* 05D4 */ addiu  $sp, $sp, -0x38
/* 05D8 */ sw     $ra, 0x2C($sp)
/* 05DC */ sw     $gp, 0x28($sp)
/* 05E0 */ addiu  $a1, $zero, 0x1
/* 05E4 */ lw     $v1, 0xB8($a0)
/* 05E8 */ lb     $v0, 0x29($v1)
/* 05EC */ beq    $a1, $v0, .L650
/* 05F0 */ slti   $at, $v0, 0x2
/* 05F4 */ bnel   $at, $zero, .L640
/* 05F8 */ lb     $t8, 0x2B($v1)
/* 05FC */ lw     $t6, GOT_gDLL_amsfx($gp)
/* 0600 */ sw     $zero, 0x10($sp)
/* 0604 */ sw     $zero, 0x14($sp)
/* 0608 */ lw     $t6, 0x0($t6)
/* 060C */ sw     $zero, 0x18($sp)
/* 0610 */ sw     $v1, 0x34($sp)
/* 0614 */ lw     $t7, 0x0($t6)
/* 0618 */ or     $a0, $zero, $zero
/* 061C */ addiu  $a1, $zero, 0x10A
/* 0620 */ lw     $t9, 0xC($t7)  # gDLL_amsfx[2]
/* 0624 */ addiu  $a2, $zero, 0x61
/* 0628 */ or     $a3, $zero, $zero
/* 062C */ jalr   $t9
/* 0630 */ nop
/* 0634 */ lw     $gp, 0x28($sp)
/* 0638 */ lw     $v1, 0x34($sp)
/* 063C */ lb     $t8, 0x2B($v1)
.L640:
/* 0640 */ addiu  $v0, $zero, 0x1
/* 0644 */ addiu  $t0, $t8, 0x1
/* 0648 */ b      .L67C
/* 064C */ sb     $t0, 0x2B($v1)
.L650:
/* 0650 */ lb     $v0, 0x84($v1)
/* 0654 */ beql   $v0, $zero, .L668
/* 0658 */ lb     $t1, 0x86($v1)
/* 065C */ bnel   $a1, $v0, .L67C
/* 0660 */ or     $v0, $zero, $zero
/* 0664 */ lb     $t1, 0x86($v1)
.L668:
/* 0668 */ addiu  $v0, $zero, 0x1
/* 066C */ addiu  $t2, $t1, 0x1
/* 0670 */ b      .L67C
/* 0674 */ sb     $t2, 0x86($v1)
/* 0678 */ or     $v0, $zero, $zero
.L67C:
/* 067C */ lw     $ra, 0x2C($sp)
/* 0680 */ addiu  $sp, $sp, 0x38
/* 0684 */ jr     $ra
/* 0688 */ nop

# export 8; returns the number of hits that counted
# export 8
glabel SB_Galleon_getDamage
/* 068C */ lw     $v1, 0xB8($a0)
/* 0690 */ lb     $v0, 0x2B($v1)
/* 0694 */ jr     $ra
/* 0698 */ nop

# export 9; phase 0x29, or -2/-1 while the guns have to stay in
# export 9
glabel SB_Galleon_getPhase
/* 069C */ lw     $v0, 0xB8($a0)
/* 06A0 */ addiu  $at, $zero, 0x1
/* 06A4 */ lb     $v1, 0x29($v0)
/* 06A8 */ bnez   $v1, .L6C4
/* 06AC */ nop
/* 06B0 */ lh     $t6, 0x26($v0)
/* 06B4 */ blez   $t6, .L6C4
/* 06B8 */ nop
/* 06BC */ jr     $ra
/* 06C0 */ addiu  $v0, $zero, -0x2
.L6C4:
/* 06C4 */ bnel   $v1, $at, .L6F8
/* 06C8 */ or     $v0, $v1, $zero
/* 06CC */ lb     $a0, 0x84($v0)
/* 06D0 */ addiu  $at, $zero, 0x2
/* 06D4 */ beq    $a0, $at, .L6EC
/* 06D8 */ addiu  $at, $zero, 0x3
/* 06DC */ beq    $a0, $at, .L6EC
/* 06E0 */ addiu  $at, $zero, 0x5
/* 06E4 */ bnel   $a0, $at, .L6F8
/* 06E8 */ or     $v0, $v1, $zero
.L6EC:
/* 06EC */ jr     $ra
/* 06F0 */ addiu  $v0, $zero, -0x1
/* 06F4 */ or     $v0, $v1, $zero
.L6F8:
/* 06F8 */ jr     $ra
/* 06FC */ nop

# export 10; returns 0x80, which sequence events and the last three hits set; the head reads it
# export 10
glabel SB_Galleon_getSeqMode
/* 0700 */ lw     $v1, 0xB8($a0)
/* 0704 */ lbu    $v0, 0x80($v1)
/* 0708 */ jr     $ra
/* 070C */ nop

# export 11; 540 minus 90 per hit in phase 1, else 1600
# export 11
glabel SB_Galleon_getAttackDelay
/* 0710 */ lw     $v0, 0xB8($a0)
/* 0714 */ addiu  $at, $zero, 0x1
/* 0718 */ lb     $t6, 0x29($v0)
/* 071C */ bnel   $t6, $at, .L768
/* 0720 */ addiu  $v0, $zero, 0x640
/* 0724 */ lb     $a0, 0x86($v0)
/* 0728 */ slti   $at, $a0, 0x5
/* 072C */ bnez   $at, .L73C
/* 0730 */ or     $v1, $a0, $zero
/* 0734 */ b      .L73C
/* 0738 */ addiu  $v1, $a0, -0x5
.L73C:
/* 073C */ negu   $v0, $v1
/* 0740 */ sll    $t7, $v0, 2
/* 0744 */ subu   $t7, $t7, $v0
/* 0748 */ sll    $t7, $t7, 2
/* 074C */ subu   $t7, $t7, $v0
/* 0750 */ sll    $t7, $t7, 2
/* 0754 */ addu   $t7, $t7, $v0
/* 0758 */ sll    $t7, $t7, 1
/* 075C */ jr     $ra
/* 0760 */ addiu  $v0, $t7, 0x21C
/* 0764 */ addiu  $v0, $zero, 0x640
.L768:
/* 0768 */ jr     $ra
/* 076C */ nop

# sequence callback; events set mode, sounds and an effect on the ship's head
glabel SB_Galleon_seqCallback
/* 0770 */ lui    $gp, 0x0
/* 0774 */ ori    $gp, $gp, 0x0
/* 0778 */ nop
/* 077C */ addiu  $sp, $sp, -0x70
/* 0780 */ sw     $s3, 0x34($sp)
/* 0784 */ or     $s3, $a2, $zero
/* 0788 */ sw     $ra, 0x4C($sp)
/* 078C */ sw     $gp, 0x48($sp)
/* 0790 */ sw     $s7, 0x44($sp)
/* 0794 */ sw     $s6, 0x40($sp)
/* 0798 */ sw     $s5, 0x3C($sp)
/* 079C */ sw     $s4, 0x38($sp)
/* 07A0 */ sw     $s2, 0x30($sp)
/* 07A4 */ sw     $s1, 0x2C($sp)
/* 07A8 */ sw     $s0, 0x28($sp)
/* 07AC */ sw     $a0, 0x70($sp)
/* 07B0 */ sw     $a1, 0x74($sp)
/* 07B4 */ sw     $a3, 0x7C($sp)
/* 07B8 */ lw     $t6, 0x70($sp)
/* 07BC */ addiu  $t7, $zero, -0x1
/* 07C0 */ mtc1   $zero, $f4
/* 07C4 */ lw     $s1, 0xB8($t6)
/* 07C8 */ sb     $t7, 0xAC($t6)
/* 07CC */ mtc1   $zero, $f6
/* 07D0 */ mtc1   $zero, $f8
/* 07D4 */ mtc1   $zero, $f10
/* 07D8 */ lw     $t8, GOT_text($gp)
/* 07DC */ swc1   $f4, 0x44($s1)
/* 07E0 */ swc1   $f6, 0x38($s1)
/* 07E4 */ swc1   $f8, 0x3C($s1)
/* 07E8 */ swc1   $f10, 0x40($s1)
/* 07EC */ lbu    $v1, 0x98($s3)
/* 07F0 */ addiu  $t8, $t8, %lo(SB_Galleon_seqMoveCallback)
/* 07F4 */ sw     $t8, 0xF4($s3)
/* 07F8 */ blez   $v1, .LA34
/* 07FC */ or     $s0, $zero, $zero
/* 0800 */ lw     $s7, GOT_gDLL_amsfx($gp)
/* 0804 */ addiu  $s6, $zero, 0x1
/* 0808 */ addiu  $s5, $zero, 0x1
/* 080C */ addiu  $s2, $zero, 0xF7
/* 0810 */ addu   $t9, $s3, $s0
.L814:
/* 0814 */ lbu    $t0, 0x8E($t9)
/* 0818 */ addiu  $t1, $t0, -0x1
/* 081C */ sltiu  $at, $t1, 0x8
/* 0820 */ beql   $at, $zero, .LA28
/* 0824 */ addiu  $s0, $s0, 0x1
/* 0828 */ lw     $at, GOT_ro($gp)
/* 082C */ sll    $t1, $t1, 2
/* 0830 */ addu   $at, $at, $t1
/* 0834 */ lw     $t1, %lo(jtbl_0)($at)
/* 0838 */ addu   $t1, $t1, $gp
/* 083C */ jr     $t1
/* 0840 */ nop
.L844:
/* 0844 */ lb     $t2, 0x7D($s1)
/* 0848 */ subu   $t3, $s5, $t2
/* 084C */ sb     $t3, 0x7D($s1)
/* 0850 */ b      .LA24
/* 0854 */ lbu    $v1, 0x98($s3)
.L858:
/* 0858 */ lbu    $t4, 0x80($s1)
/* 085C */ bnel   $s5, $t4, .L870
/* 0860 */ sb     $s6, 0x80($s1)
/* 0864 */ b      .L870
/* 0868 */ sb     $zero, 0x80($s1)
/* 086C */ sb     $s6, 0x80($s1)
.L870:
/* 0870 */ b      .LA24
/* 0874 */ lbu    $v1, 0x98($s3)
.L878:
/* 0878 */ lw     $t9, GOT_dllLoad($gp)
/* 087C */ addiu  $a0, $zero, 0x1023
/* 0880 */ andi   $a1, $s6, 0xFFFF
/* 0884 */ jalr   $t9
/* 0888 */ nop
/* 088C */ lw     $gp, 0x48($sp)
/* 0890 */ sw     $v0, 0x50($s1)
/* 0894 */ or     $s4, $v0, $zero
/* 0898 */ lw     $t9, GOT_objGetList($gp)
/* 089C */ addiu  $a0, $sp, 0x5C
/* 08A0 */ addiu  $a1, $sp, 0x58
/* 08A4 */ jalr   $t9
/* 08A8 */ nop
/* 08AC */ lw     $s0, 0x5C($sp)
/* 08B0 */ lw     $t5, 0x58($sp)
/* 08B4 */ lw     $gp, 0x48($sp)
/* 08B8 */ addiu  $t0, $zero, -0x1
/* 08BC */ slt    $at, $s0, $t5
/* 08C0 */ beqz   $at, .L8F8
/* 08C4 */ sll    $t7, $s0, 2
.L8C8:
/* 08C8 */ addu   $t6, $v0, $t7
/* 08CC */ lw     $v1, 0x0($t6)
/* 08D0 */ lh     $t8, 0x46($v1)
/* 08D4 */ bnel   $s2, $t8, .L8E8
/* 08D8 */ lw     $t9, 0x58($sp)
/* 08DC */ sw     $v1, 0x4C($s1)
/* 08E0 */ lw     $s0, 0x58($sp)
/* 08E4 */ lw     $t9, 0x58($sp)
.L8E8:
/* 08E8 */ addiu  $s0, $s0, 0x1
/* 08EC */ slt    $at, $s0, $t9
/* 08F0 */ bnel   $at, $zero, .L8C8
/* 08F4 */ sll    $t7, $s0, 2
.L8F8:
/* 08F8 */ lw     $a0, 0x4C($s1)
/* 08FC */ beql   $a0, $zero, .L934
/* 0900 */ sh     $zero, 0x82($s1)
/* 0904 */ sw     $t0, 0x10($sp)
/* 0908 */ sw     $zero, 0x14($sp)
/* 090C */ lw     $t1, 0x0($s4)
/* 0910 */ lui    $a3, 0x1
/* 0914 */ ori    $a3, $a3, 0x2
/* 0918 */ lw     $t9, 0x4($t1)
/* 091C */ or     $a1, $s5, $zero
/* 0920 */ or     $a2, $zero, $zero
/* 0924 */ jalr   $t9
/* 0928 */ nop
/* 092C */ lw     $gp, 0x48($sp)
/* 0930 */ sh     $zero, 0x82($s1)
.L934:
/* 0934 */ b      .LA24
/* 0938 */ lbu    $v1, 0x98($s3)
.L93C:
/* 093C */ lw     $t9, GOT_dllFree($gp)
/* 0940 */ lw     $a0, 0x50($s1)
/* 0944 */ jalr   $t9
/* 0948 */ nop
/* 094C */ lw     $gp, 0x48($sp)
/* 0950 */ sw     $zero, 0x50($s1)
/* 0954 */ b      .LA24
/* 0958 */ lbu    $v1, 0x98($s3)
.L95C:
/* 095C */ lbu    $t2, 0x80($s1)
/* 0960 */ addiu  $at, $zero, 0x2
/* 0964 */ addiu  $t3, $zero, 0x2
/* 0968 */ bnel   $t2, $at, .L97C
/* 096C */ sb     $t3, 0x80($s1)
/* 0970 */ b      .L97C
/* 0974 */ sb     $zero, 0x80($s1)
/* 0978 */ sb     $t3, 0x80($s1)
.L97C:
/* 097C */ b      .LA24
/* 0980 */ lbu    $v1, 0x98($s3)
.L984:
/* 0984 */ lw     $t4, 0x6C($s1)
/* 0988 */ bnel   $t4, $zero, .LA28
/* 098C */ addiu  $s0, $s0, 0x1
/* 0990 */ lw     $t5, 0x0($s7)
/* 0994 */ sw     $zero, 0x10($sp)
/* 0998 */ sw     $zero, 0x14($sp)
/* 099C */ sw     $zero, 0x18($sp)
/* 09A0 */ lw     $t7, 0x0($t5)
/* 09A4 */ lw     $a0, 0x70($sp)
/* 09A8 */ addiu  $a1, $zero, 0x17B
/* 09AC */ lw     $t9, 0xC($t7)  # gDLL_amsfx[2]
/* 09B0 */ addiu  $a2, $zero, 0x7F
/* 09B4 */ or     $a3, $zero, $zero
/* 09B8 */ jalr   $t9
/* 09BC */ nop
/* 09C0 */ lw     $gp, 0x48($sp)
/* 09C4 */ sw     $v0, 0x6C($s1)
/* 09C8 */ b      .LA24
/* 09CC */ lbu    $v1, 0x98($s3)
.L9D0:
/* 09D0 */ lw     $a0, 0x6C($s1)
/* 09D4 */ beql   $a0, $zero, .LA28
/* 09D8 */ addiu  $s0, $s0, 0x1
/* 09DC */ lw     $t6, 0x0($s7)
/* 09E0 */ lw     $t8, 0x0($t6)
/* 09E4 */ lw     $t9, 0x1C($t8)  # gDLL_amsfx[6]
/* 09E8 */ jalr   $t9
/* 09EC */ nop
/* 09F0 */ lw     $gp, 0x48($sp)
/* 09F4 */ sw     $zero, 0x6C($s1)
/* 09F8 */ b      .LA24
/* 09FC */ lbu    $v1, 0x98($s3)
.LA00:
/* 0A00 */ lbu    $t0, 0x80($s1)
/* 0A04 */ addiu  $at, $zero, 0x8
/* 0A08 */ addiu  $t1, $zero, 0x8
/* 0A0C */ bnel   $t0, $at, .LA20
/* 0A10 */ sb     $t1, 0x80($s1)
/* 0A14 */ b      .LA20
/* 0A18 */ sb     $s6, 0x80($s1)
/* 0A1C */ sb     $t1, 0x80($s1)
.LA20:
/* 0A20 */ lbu    $v1, 0x98($s3)
.LA24:
/* 0A24 */ addiu  $s0, $s0, 0x1
.LA28:
/* 0A28 */ slt    $at, $s0, $v1
/* 0A2C */ bnel   $at, $zero, .L814
/* 0A30 */ addu   $t9, $s3, $s0
.LA34:
/* 0A34 */ lb     $t2, 0x7D($s1)
/* 0A38 */ lw     $t4, 0x70($sp)
/* 0A3C */ lw     $t7, 0x70($sp)
/* 0A40 */ bnez   $t2, .LA50
/* 0A44 */ addiu  $t3, $zero, 0x7
/* 0A48 */ b      .LA58
/* 0A4C */ sw     $t3, 0xDC($t4)
.LA50:
/* 0A50 */ addiu  $t5, $zero, 0x8
/* 0A54 */ sw     $t5, 0xDC($t7)
.LA58:
/* 0A58 */ lw     $t6, 0x70($sp)
/* 0A5C */ addiu  $at, $zero, 0x8
/* 0A60 */ lw     $t8, 0xDC($t6)
/* 0A64 */ bne    $t8, $at, .LAB0
/* 0A68 */ nop
/* 0A6C */ lw     $s0, GOT_gDLL_minic($gp)
/* 0A70 */ lui    $at, 0xC1C8
/* 0A74 */ mtc1   $at, $f12
/* 0A78 */ lw     $t9, 0x0($s0)
/* 0A7C */ mtc1   $zero, $f14
/* 0A80 */ lw     $t0, 0x0($t9)
/* 0A84 */ lw     $t9, 0x28($t0)  # gDLL_minic[9]
/* 0A88 */ jalr   $t9
/* 0A8C */ nop
/* 0A90 */ lw     $t1, 0x0($s0)
/* 0A94 */ lw     $gp, 0x48($sp)
/* 0A98 */ or     $a0, $zero, $zero
/* 0A9C */ lw     $t2, 0x0($t1)
/* 0AA0 */ lw     $t9, 0x20($t2)  # gDLL_minic[7]
/* 0AA4 */ jalr   $t9
/* 0AA8 */ nop
/* 0AAC */ lw     $gp, 0x48($sp)
.LAB0:
/* 0AB0 */ lw     $t5, GOT_D_8008C950($gp)
/* 0AB4 */ addiu  $t3, $zero, -0x1
/* 0AB8 */ sh     $t3, 0x7A($s3)
/* 0ABC */ sb     $zero, 0x62($s3)
/* 0AC0 */ lh     $t4, 0x82($s1)
/* 0AC4 */ lbu    $t5, 0x0($t5)
/* 0AC8 */ subu   $t7, $t4, $t5
/* 0ACC */ sh     $t7, 0x82($s1)
/* 0AD0 */ lh     $t6, 0x82($s1)
/* 0AD4 */ bgtzl  $t6, .LB30
/* 0AD8 */ or     $v0, $zero, $zero
/* 0ADC */ lw     $t8, 0x50($s1)
/* 0AE0 */ beql   $t8, $zero, .LB30
/* 0AE4 */ or     $v0, $zero, $zero
/* 0AE8 */ lw     $a0, 0x4C($s1)
/* 0AEC */ addiu  $t0, $zero, 0x32
/* 0AF0 */ sh     $t0, 0x82($s1)
/* 0AF4 */ beqz   $a0, .LB2C
/* 0AF8 */ addiu  $t1, $zero, -0x1
/* 0AFC */ lw     $s4, 0x50($s1)
/* 0B00 */ sw     $zero, 0x14($sp)
/* 0B04 */ sw     $t1, 0x10($sp)
/* 0B08 */ lw     $t2, 0x0($s4)
/* 0B0C */ lui    $a3, 0x1
/* 0B10 */ ori    $a3, $a3, 0x2
/* 0B14 */ lw     $t9, 0x4($t2)
/* 0B18 */ or     $a1, $zero, $zero
/* 0B1C */ or     $a2, $zero, $zero
/* 0B20 */ jalr   $t9
/* 0B24 */ nop
/* 0B28 */ lw     $gp, 0x48($sp)
.LB2C:
/* 0B2C */ or     $v0, $zero, $zero
.LB30:
/* 0B30 */ lw     $ra, 0x4C($sp)
/* 0B34 */ lw     $s0, 0x28($sp)
/* 0B38 */ lw     $s1, 0x2C($sp)
/* 0B3C */ lw     $s2, 0x30($sp)
/* 0B40 */ lw     $s3, 0x34($sp)
/* 0B44 */ lw     $s4, 0x38($sp)
/* 0B48 */ lw     $s5, 0x3C($sp)
/* 0B4C */ lw     $s6, 0x40($sp)
/* 0B50 */ lw     $s7, 0x44($sp)
/* 0B54 */ jr     $ra
/* 0B58 */ addiu  $sp, $sp, 0x70

# set as 0xF4 of the sequence; copies the position to 0x2C-0x34
glabel SB_Galleon_seqMoveCallback
/* 0B5C */ sw     $a1, 0x4($sp)
/* 0B60 */ sw     $a2, 0x8($sp)
/* 0B64 */ lw     $v0, 0xB8($a0)
/* 0B68 */ lwc1   $f4, 0xC($a0)
/* 0B6C */ swc1   $f4, 0x2C($v0)
/* 0B70 */ lwc1   $f6, 0x10($a0)
/* 0B74 */ swc1   $f6, 0x30($v0)
/* 0B78 */ lwc1   $f8, 0x14($a0)
/* 0B7C */ swc1   $f8, 0x34($v0)
/* 0B80 */ jr     $ra
/* 0B84 */ nop

# rolls the ship with creaking sounds, starts sequence 1 on bit 0x9F
glabel SB_Galleon_rockAtAnchor
/* 0B88 */ lui    $gp, 0x0
/* 0B8C */ ori    $gp, $gp, 0x0
/* 0B90 */ nop
/* 0B94 */ addiu  $sp, $sp, -0x48
/* 0B98 */ sw     $ra, 0x2C($sp)
/* 0B9C */ sw     $gp, 0x28($sp)
/* 0BA0 */ sw     $s0, 0x24($sp)
/* 0BA4 */ or     $a1, $a0, $zero
/* 0BA8 */ addiu  $t6, $zero, 0x7
/* 0BAC */ sw     $t6, 0xDC($a1)
/* 0BB0 */ lw     $t9, GOT_bitTableGet($gp)
/* 0BB4 */ lw     $s0, 0xB8($a1)
/* 0BB8 */ sw     $a1, 0x48($sp)
/* 0BBC */ jalr   $t9
/* 0BC0 */ addiu  $a0, $zero, 0x9F
/* 0BC4 */ beqz   $v0, .LC28
/* 0BC8 */ lw     $gp, 0x28($sp)
/* 0BCC */ lw     $t9, GOT_bitTableGet($gp)
/* 0BD0 */ addiu  $a0, $zero, 0xA0
/* 0BD4 */ jalr   $t9
/* 0BD8 */ nop
/* 0BDC */ bnez   $v0, .LC28
/* 0BE0 */ lw     $gp, 0x28($sp)
/* 0BE4 */ lw     $t9, GOT_bitTableSet($gp)
/* 0BE8 */ lw     $at, GOT_data($gp)
/* 0BEC */ addiu  $t7, $zero, 0x1
/* 0BF0 */ addiu  $a0, $zero, 0xA0
/* 0BF4 */ addiu  $a1, $zero, 0x1
/* 0BF8 */ jalr   $t9
/* 0BFC */ sb     $t7, %lo(data_8)($at)
/* 0C00 */ lw     $gp, 0x28($sp)
/* 0C04 */ addiu  $a0, $zero, 0xA
/* 0C08 */ addiu  $a1, $zero, 0x1
/* 0C0C */ lw     $t8, GOT_gDLL_screenfade($gp)
/* 0C10 */ lw     $t8, 0x0($t8)
/* 0C14 */ lw     $t9, 0x0($t8)
/* 0C18 */ lw     $t9, 0x8($t9)  # gDLL_screenfade[1]
/* 0C1C */ jalr   $t9
/* 0C20 */ nop
/* 0C24 */ lw     $gp, 0x28($sp)
.LC28:
/* 0C28 */ lb     $t0, 0x8E($s0)
/* 0C2C */ beqz   $t0, .LC7C
/* 0C30 */ nop
/* 0C34 */ lw     $t9, GOT_objGetPlayer($gp)
/* 0C38 */ jalr   $t9
/* 0C3C */ nop
/* 0C40 */ lw     $gp, 0x28($sp)
/* 0C44 */ sw     $v0, 0x34($sp)
/* 0C48 */ lw     $t9, GOT_objGetPlayer($gp)
/* 0C4C */ jalr   $t9
/* 0C50 */ nop
/* 0C54 */ lw     $gp, 0x28($sp)
/* 0C58 */ lw     $a0, 0x34($sp)
/* 0C5C */ or     $a1, $v0, $zero
/* 0C60 */ lw     $t9, GOT_envFxActionStart($gp)
/* 0C64 */ addiu  $a2, $zero, 0x94
/* 0C68 */ or     $a3, $zero, $zero
/* 0C6C */ jalr   $t9
/* 0C70 */ nop
/* 0C74 */ lw     $gp, 0x28($sp)
/* 0C78 */ sb     $zero, 0x8E($s0)
.LC7C:
/* 0C7C */ lw     $t1, GOT_data($gp)
/* 0C80 */ lb     $t1, %lo(data_8)($t1)
/* 0C84 */ beqz   $t1, .LD08
/* 0C88 */ nop
/* 0C8C */ lw     $t2, GOT_gDLL_screenfade($gp)
/* 0C90 */ lw     $t2, 0x0($t2)
/* 0C94 */ lw     $t3, 0x0($t2)
/* 0C98 */ lw     $t9, 0x14($t3)  # gDLL_screenfade[4]
/* 0C9C */ jalr   $t9
/* 0CA0 */ nop
/* 0CA4 */ beqz   $v0, .LD08
/* 0CA8 */ lw     $gp, 0x28($sp)
/* 0CAC */ lw     $t4, GOT_gDLL_screenfade($gp)
/* 0CB0 */ addiu  $a0, $zero, 0x50
/* 0CB4 */ addiu  $a1, $zero, 0x1
/* 0CB8 */ lw     $t4, 0x0($t4)
/* 0CBC */ lw     $t5, 0x0($t4)
/* 0CC0 */ lw     $t9, 0xC($t5)  # gDLL_screenfade[2]
/* 0CC4 */ jalr   $t9
/* 0CC8 */ nop
/* 0CCC */ lw     $gp, 0x28($sp)
/* 0CD0 */ addiu  $a0, $zero, 0x1
/* 0CD4 */ lw     $a1, 0x48($sp)
/* 0CD8 */ lw     $t6, GOT_gDLL_animseq($gp)
/* 0CDC */ addiu  $a2, $zero, -0x1
/* 0CE0 */ lw     $t6, 0x0($t6)
/* 0CE4 */ lw     $t7, 0x0($t6)
/* 0CE8 */ lw     $t9, 0x48($t7)  # gDLL_animseq[17]
/* 0CEC */ jalr   $t9
/* 0CF0 */ nop
/* 0CF4 */ lw     $gp, 0x28($sp)
/* 0CF8 */ addiu  $t8, $zero, 0x3
/* 0CFC */ sb     $t8, 0x7C($s0)
/* 0D00 */ lw     $at, GOT_data($gp)
/* 0D04 */ sb     $zero, %lo(data_8)($at)
.LD08:
/* 0D08 */ lw     $t0, GOT_gDLL_minic($gp)
/* 0D0C */ lui    $at, 0xC1C8
/* 0D10 */ mtc1   $at, $f12
/* 0D14 */ lw     $t0, 0x0($t0)
/* 0D18 */ mtc1   $zero, $f14
/* 0D1C */ lw     $t1, 0x0($t0)
/* 0D20 */ lw     $t9, 0x28($t1)  # gDLL_minic[9]
/* 0D24 */ jalr   $t9
/* 0D28 */ nop
/* 0D2C */ lw     $gp, 0x28($sp)
/* 0D30 */ or     $a0, $zero, $zero
/* 0D34 */ lw     $t2, GOT_gDLL_minic($gp)
/* 0D38 */ lw     $t2, 0x0($t2)
/* 0D3C */ lw     $t3, 0x0($t2)
/* 0D40 */ lw     $t9, 0x20($t3)  # gDLL_minic[7]
/* 0D44 */ jalr   $t9
/* 0D48 */ nop
/* 0D4C */ lw     $gp, 0x28($sp)
/* 0D50 */ lh     $a0, 0x74($s0)
/* 0D54 */ lw     $t9, GOT_sinCosF_A($gp)
/* 0D58 */ jalr   $t9
/* 0D5C */ nop
/* 0D60 */ swc1   $f0, 0x3C($sp)
/* 0D64 */ lbu    $t4, 0x8B($s0)
/* 0D68 */ lw     $gp, 0x28($sp)
/* 0D6C */ bnez   $t4, .LE2C
/* 0D70 */ nop
/* 0D74 */ lw     $at, GOT_ro($gp)
/* 0D78 */ lwc1   $f4, %lo(ro_20)($at)
/* 0D7C */ c.lt.s $f0, $f4
/* 0D80 */ nop
/* 0D84 */ bc1f   .LDD0
/* 0D88 */ nop
/* 0D8C */ lw     $t5, GOT_gDLL_amsfx($gp)
/* 0D90 */ sw     $zero, 0x10($sp)
/* 0D94 */ sw     $zero, 0x14($sp)
/* 0D98 */ lw     $t5, 0x0($t5)
/* 0D9C */ sw     $zero, 0x18($sp)
/* 0DA0 */ or     $a0, $zero, $zero
/* 0DA4 */ lw     $t6, 0x0($t5)
/* 0DA8 */ addiu  $a1, $zero, 0x27A
/* 0DAC */ addiu  $a2, $zero, 0x7F
/* 0DB0 */ lw     $t9, 0xC($t6)  # gDLL_amsfx[2]
/* 0DB4 */ or     $a3, $zero, $zero
/* 0DB8 */ jalr   $t9
/* 0DBC */ nop
/* 0DC0 */ lw     $gp, 0x28($sp)
/* 0DC4 */ addiu  $t7, $zero, 0x1
/* 0DC8 */ b      .LE60
/* 0DCC */ sb     $t7, 0x8B($s0)
.LDD0:
/* 0DD0 */ lw     $at, GOT_ro($gp)
/* 0DD4 */ lwc1   $f6, %lo(ro_24)($at)
/* 0DD8 */ c.lt.s $f6, $f0
/* 0DDC */ nop
/* 0DE0 */ bc1fl  .LE64
/* 0DE4 */ lui    $at, 0x43D8
/* 0DE8 */ lw     $t8, GOT_gDLL_amsfx($gp)
/* 0DEC */ sw     $zero, 0x10($sp)
/* 0DF0 */ sw     $zero, 0x14($sp)
/* 0DF4 */ lw     $t8, 0x0($t8)
/* 0DF8 */ sw     $zero, 0x18($sp)
/* 0DFC */ or     $a0, $zero, $zero
/* 0E00 */ lw     $t0, 0x0($t8)
/* 0E04 */ addiu  $a1, $zero, 0x27B
/* 0E08 */ addiu  $a2, $zero, 0x7F
/* 0E0C */ lw     $t9, 0xC($t0)  # gDLL_amsfx[2]
/* 0E10 */ or     $a3, $zero, $zero
/* 0E14 */ jalr   $t9
/* 0E18 */ nop
/* 0E1C */ lw     $gp, 0x28($sp)
/* 0E20 */ addiu  $t1, $zero, 0x1
/* 0E24 */ b      .LE60
/* 0E28 */ sb     $t1, 0x8B($s0)
.LE2C:
/* 0E2C */ lw     $at, GOT_ro($gp)
/* 0E30 */ lwc1   $f8, %lo(ro_28)($at)
/* 0E34 */ c.lt.s $f8, $f0
/* 0E38 */ nop
/* 0E3C */ bc1fl  .LE64
/* 0E40 */ lui    $at, 0x43D8
/* 0E44 */ lw     $at, GOT_ro($gp)
/* 0E48 */ lwc1   $f10, %lo(ro_2C)($at)
/* 0E4C */ c.lt.s $f0, $f10
/* 0E50 */ nop
/* 0E54 */ bc1fl  .LE64
/* 0E58 */ lui    $at, 0x43D8
/* 0E5C */ sb     $zero, 0x8B($s0)
.LE60:
/* 0E60 */ lui    $at, 0x43D8
.LE64:
/* 0E64 */ mtc1   $at, $f18
/* 0E68 */ lwc1   $f16, 0x3C($sp)
/* 0E6C */ lw     $t4, 0x48($sp)
/* 0E70 */ lw     $t6, GOT_D_8008C950($gp)
/* 0E74 */ mul.s  $f4, $f16, $f18
/* 0E78 */ trunc.w.s $f6, $f4
/* 0E7C */ mfc1   $t3, $f6
/* 0E80 */ nop
/* 0E84 */ sh     $t3, 0x4($t4)
/* 0E88 */ lbu    $t6, 0x0($t6)
/* 0E8C */ lhu    $t5, 0x74($s0)
/* 0E90 */ sll    $t7, $t6, 7
/* 0E94 */ addu   $v0, $t5, $t7
/* 0E98 */ sh     $v0, 0x74($s0)
/* 0E9C */ lw     $ra, 0x2C($sp)
/* 0EA0 */ lw     $s0, 0x24($sp)
/* 0EA4 */ jr     $ra
/* 0EA8 */ addiu  $sp, $sp, 0x48

# the whole flying fight: phases 0-8, movement around the Cloudrunner, taunts, end
glabel SB_Galleon_updateBattle
/* 0EAC */ lui    $gp, 0x0
/* 0EB0 */ ori    $gp, $gp, 0x0
/* 0EB4 */ nop
/* 0EB8 */ addiu  $sp, $sp, -0xF8
/* 0EBC */ sw     $ra, 0x2C($sp)
/* 0EC0 */ sw     $gp, 0x28($sp)
/* 0EC4 */ sw     $a0, 0xF8($sp)
/* 0EC8 */ lw     $t6, 0xF8($sp)
/* 0ECC */ lui    $at, 0x42F0
/* 0ED0 */ mtc1   $at, $f4
/* 0ED4 */ lw     $t7, 0x4C($t6)
/* 0ED8 */ addiu  $t8, $zero, -0x1
/* 0EDC */ sw     $t7, 0xAC($sp)
/* 0EE0 */ lw     $t0, 0xB8($t6)
/* 0EE4 */ swc1   $f4, 0x84($sp)
/* 0EE8 */ sb     $t8, 0xAC($t6)
/* 0EEC */ lw     $v0, 0x48($t0)
/* 0EF0 */ beqz   $v0, .LF10
/* 0EF4 */ nop
/* 0EF8 */ lh     $t9, 0x6($v0)
/* 0EFC */ andi   $t2, $t9, 0x40
/* 0F00 */ beqz   $t2, .LF10
/* 0F04 */ nop
/* 0F08 */ sw     $zero, 0x48($t0)
/* 0F0C */ or     $v0, $zero, $zero
.LF10:
/* 0F10 */ bnel   $v0, $zero, .LF80
/* 0F14 */ lb     $t6, 0x29($t0)
/* 0F18 */ lw     $t9, GOT_objGetList($gp)
/* 0F1C */ addiu  $a0, $sp, 0xC0
/* 0F20 */ addiu  $a1, $sp, 0xBC
/* 0F24 */ jalr   $t9
/* 0F28 */ sw     $t0, 0xA8($sp)
/* 0F2C */ lw     $a0, 0xC0($sp)
/* 0F30 */ lw     $t3, 0xBC($sp)
/* 0F34 */ lw     $gp, 0x28($sp)
/* 0F38 */ lw     $t0, 0xA8($sp)
/* 0F3C */ slt    $at, $a0, $t3
/* 0F40 */ beqz   $at, .LF7C
/* 0F44 */ addiu  $a1, $zero, 0x8C
/* 0F48 */ sll    $t4, $a0, 2
.LF4C:
/* 0F4C */ addu   $t5, $v0, $t4
/* 0F50 */ lw     $v1, 0x0($t5)
/* 0F54 */ lh     $t7, 0x46($v1)
/* 0F58 */ bnel   $a1, $t7, .LF6C
/* 0F5C */ lw     $t8, 0xBC($sp)
/* 0F60 */ sw     $v1, 0x48($t0)
/* 0F64 */ lw     $a0, 0xBC($sp)
/* 0F68 */ lw     $t8, 0xBC($sp)
.LF6C:
/* 0F6C */ addiu  $a0, $a0, 0x1
/* 0F70 */ slt    $at, $a0, $t8
/* 0F74 */ bnel   $at, $zero, .LF4C
/* 0F78 */ sll    $t4, $a0, 2
.LF7C:
/* 0F7C */ lb     $t6, 0x29($t0)
.LF80:
/* 0F80 */ slti   $at, $t6, 0x2
/* 0F84 */ bnel   $at, $zero, .LFE4
/* 0F88 */ lw     $a0, 0x6C($t0)
/* 0F8C */ lw     $t9, 0x6C($t0)
/* 0F90 */ bnel   $t9, $zero, .L1018
/* 0F94 */ lw     $t7, 0x48($t0)
/* 0F98 */ lw     $t2, GOT_gDLL_amsfx($gp)
/* 0F9C */ sw     $zero, 0x10($sp)
/* 0FA0 */ sw     $zero, 0x14($sp)
/* 0FA4 */ lw     $t2, 0x0($t2)
/* 0FA8 */ sw     $zero, 0x18($sp)
/* 0FAC */ sw     $t0, 0xA8($sp)
/* 0FB0 */ lw     $t3, 0x0($t2)
/* 0FB4 */ lw     $a0, 0xF8($sp)
/* 0FB8 */ addiu  $a1, $zero, 0x17B
/* 0FBC */ lw     $t9, 0xC($t3)  # gDLL_amsfx[2]
/* 0FC0 */ addiu  $a2, $zero, 0x7F
/* 0FC4 */ or     $a3, $zero, $zero
/* 0FC8 */ jalr   $t9
/* 0FCC */ nop
/* 0FD0 */ lw     $t0, 0xA8($sp)
/* 0FD4 */ lw     $gp, 0x28($sp)
/* 0FD8 */ b      .L1014
/* 0FDC */ sw     $v0, 0x6C($t0)
/* 0FE0 */ lw     $a0, 0x6C($t0)
.LFE4:
/* 0FE4 */ beql   $a0, $zero, .L1018
/* 0FE8 */ lw     $t7, 0x48($t0)
/* 0FEC */ lw     $t4, GOT_gDLL_amsfx($gp)
/* 0FF0 */ sw     $t0, 0xA8($sp)
/* 0FF4 */ lw     $t4, 0x0($t4)
/* 0FF8 */ lw     $t5, 0x0($t4)
/* 0FFC */ lw     $t9, 0x1C($t5)  # gDLL_amsfx[6]
/* 1000 */ jalr   $t9
/* 1004 */ nop
/* 1008 */ lw     $t0, 0xA8($sp)
/* 100C */ lw     $gp, 0x28($sp)
/* 1010 */ sw     $zero, 0x6C($t0)
.L1014:
/* 1014 */ lw     $t7, 0x48($t0)
.L1018:
/* 1018 */ beqz   $t7, .L2B18
/* 101C */ sw     $t7, 0xA4($sp)
/* 1020 */ beqz   $t7, .L1064
/* 1024 */ nop
/* 1028 */ lw     $t2, 0xDC($t7)
/* 102C */ bnez   $t2, .L1064
/* 1030 */ nop
/* 1034 */ sw     $t0, 0xA8($sp)
/* 1038 */ lw     $t3, 0x68($t7)
/* 103C */ or     $a0, $t7, $zero
/* 1040 */ addiu  $a1, $t0, 0x54
/* 1044 */ lw     $t4, 0x0($t3)
/* 1048 */ addiu  $a2, $t0, 0x58
/* 104C */ addiu  $a3, $t0, 0x5C
/* 1050 */ lw     $t9, 0x20($t4)
/* 1054 */ jalr   $t9
/* 1058 */ nop
/* 105C */ lw     $gp, 0x28($sp)
/* 1060 */ lw     $t0, 0xA8($sp)
.L1064:
/* 1064 */ lw     $t7, GOT_D_8008C950($gp)
/* 1068 */ lh     $t5, 0x26($t0)
/* 106C */ lbu    $t7, 0x0($t7)
/* 1070 */ subu   $t8, $t5, $t7
/* 1074 */ sh     $t8, 0x26($t0)
/* 1078 */ lh     $t2, 0x26($t0)
/* 107C */ bgezl  $t2, .L108C
/* 1080 */ lb     $v0, 0x2B($t0)
/* 1084 */ sh     $zero, 0x26($t0)
/* 1088 */ lb     $v0, 0x2B($t0)
.L108C:
/* 108C */ addiu  $at, $zero, 0x7
/* 1090 */ bne    $v0, $at, .L10A0
/* 1094 */ addiu  $t6, $zero, 0x3
/* 1098 */ b      .L10C4
/* 109C */ sb     $t6, 0x80($t0)
.L10A0:
/* 10A0 */ addiu  $at, $zero, 0x8
/* 10A4 */ bne    $v0, $at, .L10B4
/* 10A8 */ addiu  $t3, $zero, 0x4
/* 10AC */ b      .L10C4
/* 10B0 */ sb     $t3, 0x80($t0)
.L10B4:
/* 10B4 */ addiu  $at, $zero, 0x9
/* 10B8 */ bne    $v0, $at, .L10C4
/* 10BC */ addiu  $t4, $zero, 0x5
/* 10C0 */ sb     $t4, 0x80($t0)
.L10C4:
/* 10C4 */ lbu    $t9, 0x29($t0)
/* 10C8 */ sltiu  $at, $t9, 0x9
/* 10CC */ beql   $at, $zero, .L2848
/* 10D0 */ lw     $t5, 0xF8($sp)
/* 10D4 */ lw     $at, GOT_ro($gp)
/* 10D8 */ sll    $t9, $t9, 2
/* 10DC */ addu   $at, $at, $t9
/* 10E0 */ lw     $t9, %lo(jtbl_30)($at)
/* 10E4 */ addu   $t9, $t9, $gp
/* 10E8 */ jr     $t9
/* 10EC */ nop
.L10F0:
/* 10F0 */ lui    $at, 0x42F0
/* 10F4 */ mtc1   $at, $f6
/* 10F8 */ nop
/* 10FC */ swc1   $f6, 0x84($sp)
/* 1100 */ lw     $a0, 0x70($t0)
/* 1104 */ beqz   $a0, .L1134
/* 1108 */ nop
/* 110C */ lw     $t5, GOT_gDLL_amsfx($gp)
/* 1110 */ sw     $t0, 0xA8($sp)
/* 1114 */ lw     $t5, 0x0($t5)
/* 1118 */ lw     $t7, 0x0($t5)
/* 111C */ lw     $t9, 0x1C($t7)  # gDLL_amsfx[6]
/* 1120 */ jalr   $t9
/* 1124 */ nop
/* 1128 */ lw     $t0, 0xA8($sp)
/* 112C */ lw     $gp, 0x28($sp)
/* 1130 */ sw     $zero, 0x70($t0)
.L1134:
/* 1134 */ lw     $t8, GOT_gDLL_camcontrol($gp)
/* 1138 */ sw     $t0, 0xA8($sp)
/* 113C */ addiu  $a0, $sp, 0x84
/* 1140 */ lw     $t8, 0x0($t8)
/* 1144 */ or     $a1, $zero, $zero
/* 1148 */ lw     $t2, 0x0($t8)
/* 114C */ lw     $t9, 0x5C($t2)  # gDLL_camcontrol[22]
/* 1150 */ jalr   $t9
/* 1154 */ nop
/* 1158 */ lw     $t3, 0xF8($sp)
/* 115C */ lw     $t0, 0xA8($sp)
/* 1160 */ lw     $gp, 0x28($sp)
/* 1164 */ addiu  $t6, $zero, 0x1
/* 1168 */ lui    $at, 0x44C8
/* 116C */ sw     $t6, 0xDC($t3)
/* 1170 */ mtc1   $at, $f10
/* 1174 */ lwc1   $f8, 0x54($t0)
/* 1178 */ lw     $t9, GOT_sinCosF_B($gp)
/* 117C */ sub.s  $f4, $f8, $f10
/* 1180 */ swc1   $f4, 0xE4($sp)
/* 1184 */ jalr   $t9
/* 1188 */ lh     $a0, 0x20($t0)
/* 118C */ lui    $at, 0x4316
/* 1190 */ mtc1   $at, $f6
/* 1194 */ lw     $t0, 0xA8($sp)
/* 1198 */ lw     $gp, 0x28($sp)
/* 119C */ mul.s  $f8, $f0, $f6
/* 11A0 */ lwc1   $f10, 0x5C($t0)
/* 11A4 */ lw     $t9, GOT_sinCosF_A($gp)
/* 11A8 */ add.s  $f4, $f8, $f10
/* 11AC */ swc1   $f4, 0xDC($sp)
/* 11B0 */ jalr   $t9
/* 11B4 */ lh     $a0, 0x20($t0)
/* 11B8 */ lw     $gp, 0x28($sp)
/* 11BC */ lui    $at, 0x3D00
/* 11C0 */ mtc1   $at, $f2
/* 11C4 */ lw     $a1, GOT_D_8008C950($gp)
/* 11C8 */ lw     $t0, 0xA8($sp)
/* 11CC */ lui    $at, 0x4396
/* 11D0 */ lbu    $t5, 0x0($a1)
/* 11D4 */ mtc1   $at, $f8
/* 11D8 */ lwc1   $f6, 0x58($t0)
/* 11DC */ sll    $t7, $t5, 2
/* 11E0 */ subu   $t7, $t7, $t5
/* 11E4 */ sll    $t7, $t7, 3
/* 11E8 */ lui    $at, 0x4270
/* 11EC */ subu   $t7, $t7, $t5
/* 11F0 */ mtc1   $at, $f4
/* 11F4 */ lh     $t4, 0x20($t0)
/* 11F8 */ sll    $t7, $t7, 2
/* 11FC */ subu   $t7, $t7, $t5
/* 1200 */ sub.s  $f10, $f6, $f8
/* 1204 */ lw     $v1, 0xF8($sp)
/* 1208 */ sll    $t7, $t7, 1
/* 120C */ mul.s  $f6, $f0, $f4
/* 1210 */ addu   $t8, $t4, $t7
/* 1214 */ sh     $t8, 0x20($t0)
/* 1218 */ lwc1   $f8, 0xE4($sp)
/* 121C */ lwc1   $f4, 0xC($v1)
/* 1220 */ lui    $at, 0x4040
/* 1224 */ sub.s  $f14, $f8, $f4
/* 1228 */ lwc1   $f8, 0x14($v1)
/* 122C */ mtc1   $at, $f4
/* 1230 */ add.s  $f16, $f6, $f10
/* 1234 */ lwc1   $f6, 0x10($v1)
/* 1238 */ mul.s  $f14, $f14, $f2
/* 123C */ lwc1   $f10, 0xDC($sp)
/* 1240 */ sub.s  $f12, $f16, $f6
/* 1244 */ mtc1   $at, $f6
/* 1248 */ swc1   $f4, 0x1C($t0)
/* 124C */ sub.s  $f18, $f10, $f8
/* 1250 */ mul.s  $f12, $f12, $f2
/* 1254 */ c.lt.s $f6, $f14
/* 1258 */ mul.s  $f18, $f18, $f2
/* 125C */ bc1fl  .L126C
/* 1260 */ lwc1   $f0, 0x1C($t0)
/* 1264 */ lwc1   $f14, 0x1C($t0)
/* 1268 */ lwc1   $f0, 0x1C($t0)
.L126C:
/* 126C */ neg.s  $f2, $f0
/* 1270 */ c.lt.s $f14, $f2
/* 1274 */ nop
/* 1278 */ bc1fl  .L1288
/* 127C */ c.lt.s $f0, $f12
/* 1280 */ mov.s  $f14, $f2
/* 1284 */ c.lt.s $f0, $f12
.L1288:
/* 1288 */ nop
/* 128C */ bc1fl  .L129C
/* 1290 */ c.lt.s $f12, $f2
/* 1294 */ mov.s  $f12, $f0
/* 1298 */ c.lt.s $f12, $f2
.L129C:
/* 129C */ nop
/* 12A0 */ bc1fl  .L12B0
/* 12A4 */ c.lt.s $f0, $f18
/* 12A8 */ mov.s  $f12, $f2
/* 12AC */ c.lt.s $f0, $f18
.L12B0:
/* 12B0 */ nop
/* 12B4 */ bc1fl  .L12C4
/* 12B8 */ c.lt.s $f18, $f2
/* 12BC */ mov.s  $f18, $f0
/* 12C0 */ c.lt.s $f18, $f2
.L12C4:
/* 12C4 */ nop
/* 12C8 */ bc1fl  .L12D8
/* 12CC */ lh     $v0, 0x7A($t0)
/* 12D0 */ mov.s  $f18, $f2
/* 12D4 */ lh     $v0, 0x7A($t0)
.L12D8:
/* 12D8 */ slti   $at, $v0, 0x78
/* 12DC */ beql   $at, $zero, .L12FC
/* 12E0 */ slti   $at, $v0, 0xB4
/* 12E4 */ mtc1   $zero, $f12
/* 12E8 */ swc1   $f14, 0xF4($sp)
/* 12EC */ swc1   $f18, 0xEC($sp)
/* 12F0 */ b      .L1338
/* 12F4 */ swc1   $f12, 0xF0($sp)
/* 12F8 */ slti   $at, $v0, 0xB4
.L12FC:
/* 12FC */ swc1   $f12, 0xF0($sp)
/* 1300 */ swc1   $f14, 0xF4($sp)
/* 1304 */ beqz   $at, .L1338
/* 1308 */ swc1   $f18, 0xEC($sp)
/* 130C */ addiu  $t2, $v0, -0x78
/* 1310 */ mtc1   $t2, $f10
/* 1314 */ lui    $at, 0x4270
/* 1318 */ mtc1   $at, $f4
/* 131C */ cvt.s.w $f8, $f10
/* 1320 */ swc1   $f14, 0xF4($sp)
/* 1324 */ swc1   $f18, 0xEC($sp)
/* 1328 */ div.s  $f6, $f8, $f4
/* 132C */ mul.s  $f12, $f12, $f6
/* 1330 */ swc1   $f6, 0xD4($sp)
/* 1334 */ swc1   $f12, 0xF0($sp)
.L1338:
/* 1338 */ lbu    $t9, 0x0($a1)
/* 133C */ lwc1   $f2, 0x0($t0)
/* 1340 */ lui    $at, 0x3D80
/* 1344 */ addu   $t6, $v0, $t9
/* 1348 */ sh     $t6, 0x7A($t0)
/* 134C */ lwc1   $f10, 0xF4($sp)
/* 1350 */ mtc1   $at, $f0
/* 1354 */ lwc1   $f12, 0x4($t0)
/* 1358 */ sub.s  $f8, $f10, $f2
/* 135C */ lwc1   $f14, 0x8($t0)
/* 1360 */ lw     $at, GOT_ro($gp)
/* 1364 */ or     $a0, $zero, $zero
/* 1368 */ mul.s  $f4, $f8, $f0
/* 136C */ add.s  $f6, $f2, $f4
/* 1370 */ swc1   $f6, 0x0($t0)
/* 1374 */ lwc1   $f10, 0xF0($sp)
/* 1378 */ sub.s  $f8, $f10, $f12
/* 137C */ mul.s  $f4, $f8, $f0
/* 1380 */ add.s  $f6, $f12, $f4
/* 1384 */ swc1   $f6, 0x4($t0)
/* 1388 */ lwc1   $f10, 0xEC($sp)
/* 138C */ sub.s  $f8, $f10, $f14
/* 1390 */ mul.s  $f4, $f8, $f0
/* 1394 */ add.s  $f6, $f14, $f4
/* 1398 */ swc1   $f6, 0x8($t0)
/* 139C */ lwc1   $f10, %lo(ro_54)($at)
/* 13A0 */ lw     $at, GOT_ro($gp)
/* 13A4 */ lw     $t9, GOT_joyGetPressed($gp)
/* 13A8 */ sw     $t0, 0xA8($sp)
/* 13AC */ lwc1   $f8, %lo(ro_58)($at)
/* 13B0 */ lui    $at, 0x4120
/* 13B4 */ mtc1   $at, $f4
/* 13B8 */ swc1   $f10, 0xD8($sp)
/* 13BC */ swc1   $f8, 0xD4($sp)
/* 13C0 */ jalr   $t9
/* 13C4 */ swc1   $f4, 0xD0($sp)
/* 13C8 */ andi   $t3, $v0, 0x800
/* 13CC */ lw     $gp, 0x28($sp)
/* 13D0 */ beqz   $t3, .L13E4
/* 13D4 */ lw     $t0, 0xA8($sp)
/* 13D8 */ lb     $t5, 0x2B($t0)
/* 13DC */ addiu  $t4, $t5, 0x1
/* 13E0 */ sb     $t4, 0x2B($t0)
.L13E4:
/* 13E4 */ lb     $t7, 0x28($t0)
/* 13E8 */ bnel   $t7, $zero, .L14BC
/* 13EC */ lb     $v0, 0x2B($t0)
/* 13F0 */ lb     $v0, 0x2B($t0)
/* 13F4 */ addiu  $v1, $zero, 0x1
/* 13F8 */ beql   $v0, $zero, .L1430
/* 13FC */ lh     $v0, 0x8C($t0)
/* 1400 */ beq    $v0, $v1, .L157C
/* 1404 */ addiu  $t8, $zero, 0x2
/* 1408 */ addiu  $t2, $zero, 0xC8
/* 140C */ sh     $t2, 0x8C($t0)
/* 1410 */ sb     $t8, 0x2B($t0)
/* 1414 */ sh     $zero, 0x7A($t0)
/* 1418 */ sb     $v1, 0x29($t0)
/* 141C */ sb     $v1, 0x28($t0)
/* 1420 */ sb     $zero, 0x86($t0)
/* 1424 */ b      .L157C
/* 1428 */ sb     $zero, 0x84($t0)
/* 142C */ lh     $v0, 0x8C($t0)
.L1430:
/* 1430 */ beqz   $v0, .L157C
/* 1434 */ nop
/* 1438 */ addiu  $t9, $v0, -0x1
/* 143C */ sh     $t9, 0x8C($t0)
/* 1440 */ lh     $t6, 0x8C($t0)
/* 1444 */ bgtz   $t6, .L157C
/* 1448 */ nop
/* 144C */ lw     $t3, GOT_gDLL_subtitles($gp)
/* 1450 */ sw     $t0, 0xA8($sp)
/* 1454 */ addiu  $a0, $zero, 0x7
/* 1458 */ lw     $t3, 0x0($t3)
/* 145C */ lw     $t5, 0x0($t3)
/* 1460 */ lw     $t9, 0x10($t5)  # gDLL_subtitles[3]
/* 1464 */ jalr   $t9
/* 1468 */ nop
/* 146C */ lw     $gp, 0x28($sp)
/* 1470 */ sw     $zero, 0x10($sp)
/* 1474 */ sw     $zero, 0x14($sp)
/* 1478 */ lw     $t4, GOT_gDLL_amsfx($gp)
/* 147C */ sw     $zero, 0x18($sp)
/* 1480 */ or     $a0, $zero, $zero
/* 1484 */ lw     $t4, 0x0($t4)
/* 1488 */ addiu  $a1, $zero, 0x25F
/* 148C */ addiu  $a2, $zero, 0x7F
/* 1490 */ lw     $t7, 0x0($t4)
/* 1494 */ or     $a3, $zero, $zero
/* 1498 */ lw     $t9, 0xC($t7)  # gDLL_amsfx[2]
/* 149C */ jalr   $t9
/* 14A0 */ nop
/* 14A4 */ lw     $t0, 0xA8($sp)
/* 14A8 */ lw     $gp, 0x28($sp)
/* 14AC */ addiu  $t8, $zero, 0xC8
/* 14B0 */ b      .L157C
/* 14B4 */ sh     $t8, 0x8C($t0)
/* 14B8 */ lb     $v0, 0x2B($t0)
.L14BC:
/* 14BC */ addiu  $at, $zero, 0x3
/* 14C0 */ beq    $v0, $at, .L14F8
/* 14C4 */ addiu  $at, $zero, 0x4
/* 14C8 */ beq    $v0, $at, .L157C
/* 14CC */ addiu  $t2, $zero, 0x5
/* 14D0 */ addiu  $t6, $zero, 0x1
/* 14D4 */ addiu  $t3, $zero, 0x2
/* 14D8 */ addiu  $t5, $zero, 0xC8
/* 14DC */ sh     $t5, 0x8C($t0)
/* 14E0 */ sb     $t3, 0x28($t0)
/* 14E4 */ sb     $t6, 0x29($t0)
/* 14E8 */ sb     $t2, 0x2B($t0)
/* 14EC */ sh     $zero, 0x7A($t0)
/* 14F0 */ b      .L157C
/* 14F4 */ sb     $zero, 0x84($t0)
.L14F8:
/* 14F8 */ lh     $v0, 0x8C($t0)
/* 14FC */ beqz   $v0, .L157C
/* 1500 */ addiu  $t4, $v0, -0x1
/* 1504 */ sh     $t4, 0x8C($t0)
/* 1508 */ lh     $t7, 0x8C($t0)
/* 150C */ bgtz   $t7, .L157C
/* 1510 */ nop
/* 1514 */ lw     $t9, GOT_gDLL_subtitles($gp)
/* 1518 */ sw     $t0, 0xA8($sp)
/* 151C */ addiu  $a0, $zero, 0x7
/* 1520 */ lw     $t9, 0x0($t9)
/* 1524 */ lw     $t8, 0x0($t9)
/* 1528 */ lw     $t9, 0x10($t8)  # gDLL_subtitles[3]
/* 152C */ jalr   $t9
/* 1530 */ nop
/* 1534 */ lw     $gp, 0x28($sp)
/* 1538 */ sw     $zero, 0x10($sp)
/* 153C */ sw     $zero, 0x14($sp)
/* 1540 */ lw     $t2, GOT_gDLL_amsfx($gp)
/* 1544 */ sw     $zero, 0x18($sp)
/* 1548 */ or     $a0, $zero, $zero
/* 154C */ lw     $t2, 0x0($t2)
/* 1550 */ addiu  $a1, $zero, 0x25F
/* 1554 */ addiu  $a2, $zero, 0x7F
/* 1558 */ lw     $t6, 0x0($t2)
/* 155C */ or     $a3, $zero, $zero
/* 1560 */ lw     $t9, 0xC($t6)  # gDLL_amsfx[2]
/* 1564 */ jalr   $t9
/* 1568 */ nop
/* 156C */ lw     $t0, 0xA8($sp)
/* 1570 */ lw     $gp, 0x28($sp)
/* 1574 */ addiu  $t3, $zero, 0xC8
/* 1578 */ sh     $t3, 0x8C($t0)
.L157C:
/* 157C */ b      .L2854
/* 1580 */ lw     $t1, GOT_D_8008C958($gp)
.L1584:
/* 1584 */ lw     $t4, 0xF8($sp)
/* 1588 */ lw     $t7, GOT_gDLL_camcontrol($gp)
/* 158C */ addiu  $t5, $zero, 0x2
/* 1590 */ lui    $at, 0x42F0
/* 1594 */ mtc1   $at, $f6
/* 1598 */ sw     $t5, 0xDC($t4)
/* 159C */ lw     $t7, 0x0($t7)
/* 15A0 */ sw     $t0, 0xA8($sp)
/* 15A4 */ swc1   $f6, 0x84($sp)
/* 15A8 */ lw     $t8, 0x0($t7)
/* 15AC */ addiu  $a0, $sp, 0x84
/* 15B0 */ or     $a1, $zero, $zero
/* 15B4 */ lw     $t9, 0x5C($t8)  # gDLL_camcontrol[22]
/* 15B8 */ jalr   $t9
/* 15BC */ nop
/* 15C0 */ lw     $t0, 0xA8($sp)
/* 15C4 */ lw     $gp, 0x28($sp)
/* 15C8 */ lh     $v0, 0x8C($t0)
/* 15CC */ beqz   $v0, .L15D8
/* 15D0 */ addiu  $t2, $v0, -0x1
/* 15D4 */ sh     $t2, 0x8C($t0)
.L15D8:
/* 15D8 */ lbu    $t6, 0x84($t0)
/* 15DC */ sltiu  $at, $t6, 0x6
/* 15E0 */ beql   $at, $zero, .L18D8
/* 15E4 */ lui    $at, 0x445C
/* 15E8 */ lw     $at, GOT_ro($gp)
/* 15EC */ sll    $t6, $t6, 2
/* 15F0 */ addu   $at, $at, $t6
/* 15F4 */ lw     $t6, %lo(jtbl_5C)($at)
/* 15F8 */ addu   $t6, $t6, $gp
/* 15FC */ jr     $t6
/* 1600 */ nop
.L1604:
/* 1604 */ lw     $at, GOT_ro($gp)
/* 1608 */ lwc1   $f10, 0x54($t0)
/* 160C */ lw     $t3, 0xA4($sp)
/* 1610 */ lwc1   $f8, %lo(ro_74)($at)
/* 1614 */ lui    $at, 0x4382
/* 1618 */ sub.s  $f4, $f10, $f8
/* 161C */ mtc1   $at, $f8
/* 1620 */ swc1   $f4, 0xE4($sp)
/* 1624 */ lwc1   $f6, 0x5C($t0)
/* 1628 */ swc1   $f6, 0xDC($sp)
/* 162C */ lwc1   $f10, 0x10($t3)
/* 1630 */ add.s  $f4, $f10, $f8
/* 1634 */ swc1   $f4, 0xE0($sp)
/* 1638 */ lh     $t5, 0x8C($t0)
/* 163C */ bgtzl  $t5, .L16C8
/* 1640 */ lw     $t3, 0x70($t0)
/* 1644 */ lb     $v0, 0x86($t0)
/* 1648 */ addiu  $at, $zero, 0x5
/* 164C */ beqz   $v0, .L165C
/* 1650 */ nop
/* 1654 */ bnel   $v0, $at, .L16C8
/* 1658 */ lw     $t3, 0x70($t0)
.L165C:
/* 165C */ lw     $t4, GOT_gDLL_subtitles($gp)
/* 1660 */ sw     $t0, 0xA8($sp)
/* 1664 */ addiu  $a0, $zero, 0x65
/* 1668 */ lw     $t4, 0x0($t4)
/* 166C */ lw     $t7, 0x0($t4)
/* 1670 */ lw     $t9, 0x10($t7)  # gDLL_subtitles[3]
/* 1674 */ jalr   $t9
/* 1678 */ nop
/* 167C */ lw     $gp, 0x28($sp)
/* 1680 */ sw     $zero, 0x10($sp)
/* 1684 */ sw     $zero, 0x14($sp)
/* 1688 */ lw     $t8, GOT_gDLL_amsfx($gp)
/* 168C */ sw     $zero, 0x18($sp)
/* 1690 */ or     $a0, $zero, $zero
/* 1694 */ lw     $t8, 0x0($t8)
/* 1698 */ addiu  $a1, $zero, 0x260
/* 169C */ addiu  $a2, $zero, 0x7F
/* 16A0 */ lw     $t2, 0x0($t8)
/* 16A4 */ or     $a3, $zero, $zero
/* 16A8 */ lw     $t9, 0xC($t2)  # gDLL_amsfx[2]
/* 16AC */ jalr   $t9
/* 16B0 */ nop
/* 16B4 */ lw     $t0, 0xA8($sp)
/* 16B8 */ lw     $gp, 0x28($sp)
/* 16BC */ addiu  $t6, $zero, 0xC8
/* 16C0 */ sh     $t6, 0x8C($t0)
/* 16C4 */ lw     $t3, 0x70($t0)
.L16C8:
/* 16C8 */ bnel   $t3, $zero, .L1910
/* 16CC */ lw     $t8, 0xF8($sp)
/* 16D0 */ lw     $t5, GOT_gDLL_amsfx($gp)
/* 16D4 */ sw     $zero, 0x10($sp)
/* 16D8 */ sw     $zero, 0x14($sp)
/* 16DC */ lw     $t5, 0x0($t5)
/* 16E0 */ sw     $zero, 0x18($sp)
/* 16E4 */ sw     $t0, 0xA8($sp)
/* 16E8 */ lw     $t4, 0x0($t5)
/* 16EC */ or     $a0, $zero, $zero
/* 16F0 */ addiu  $a1, $zero, 0x140
/* 16F4 */ lw     $t9, 0xC($t4)  # gDLL_amsfx[2]
/* 16F8 */ addiu  $a2, $zero, 0x50
/* 16FC */ addiu  $a3, $t0, 0x70
/* 1700 */ jalr   $t9
/* 1704 */ nop
/* 1708 */ lw     $gp, 0x28($sp)
/* 170C */ sw     $zero, 0x10($sp)
/* 1710 */ sw     $zero, 0x14($sp)
/* 1714 */ lw     $t7, GOT_gDLL_amsfx($gp)
/* 1718 */ sw     $zero, 0x18($sp)
/* 171C */ or     $a0, $zero, $zero
/* 1720 */ lw     $t7, 0x0($t7)
/* 1724 */ addiu  $a1, $zero, 0x277
/* 1728 */ addiu  $a2, $zero, 0x7F
/* 172C */ lw     $t8, 0x0($t7)
/* 1730 */ or     $a3, $zero, $zero
/* 1734 */ lw     $t9, 0xC($t8)  # gDLL_amsfx[2]
/* 1738 */ jalr   $t9
/* 173C */ nop
/* 1740 */ lw     $gp, 0x28($sp)
/* 1744 */ b      .L190C
/* 1748 */ lw     $t0, 0xA8($sp)
.L174C:
/* 174C */ lui    $at, 0x4448
/* 1750 */ mtc1   $at, $f10
/* 1754 */ lwc1   $f6, 0x54($t0)
/* 1758 */ lw     $t2, 0xA4($sp)
/* 175C */ lui    $at, 0x4382
/* 1760 */ sub.s  $f8, $f6, $f10
/* 1764 */ mtc1   $at, $f10
/* 1768 */ swc1   $f8, 0xE4($sp)
/* 176C */ lwc1   $f4, 0x5C($t0)
/* 1770 */ swc1   $f4, 0xDC($sp)
/* 1774 */ lwc1   $f6, 0x10($t2)
/* 1778 */ add.s  $f8, $f6, $f10
/* 177C */ b      .L190C
/* 1780 */ swc1   $f8, 0xE0($sp)
.L1784:
/* 1784 */ lw     $t6, 0xA4($sp)
/* 1788 */ lw     $at, GOT_ro($gp)
/* 178C */ lwc1   $f4, 0xC($t6)
/* 1790 */ lwc1   $f6, %lo(ro_78)($at)
/* 1794 */ lui    $at, 0x42C8
/* 1798 */ sub.s  $f10, $f4, $f6
/* 179C */ mtc1   $at, $f4
/* 17A0 */ lui    $at, 0x437A
/* 17A4 */ swc1   $f10, 0xE4($sp)
/* 17A8 */ lwc1   $f8, 0x5C($t0)
/* 17AC */ sub.s  $f6, $f8, $f4
/* 17B0 */ mtc1   $at, $f8
/* 17B4 */ swc1   $f6, 0xDC($sp)
/* 17B8 */ lwc1   $f10, 0x10($t6)
/* 17BC */ add.s  $f4, $f10, $f8
/* 17C0 */ swc1   $f4, 0xE0($sp)
/* 17C4 */ b      .L190C
/* 17C8 */ sb     $zero, 0x85($t0)
.L17CC:
/* 17CC */ lw     $t3, 0xA4($sp)
/* 17D0 */ lw     $at, GOT_ro($gp)
/* 17D4 */ lwc1   $f6, 0xC($t3)
/* 17D8 */ lwc1   $f10, %lo(ro_7C)($at)
/* 17DC */ lui    $at, 0x435C
/* 17E0 */ sub.s  $f8, $f6, $f10
/* 17E4 */ mtc1   $at, $f6
/* 17E8 */ lui    $at, 0x437A
/* 17EC */ swc1   $f8, 0xE4($sp)
/* 17F0 */ lwc1   $f4, 0x5C($t0)
/* 17F4 */ add.s  $f10, $f4, $f6
/* 17F8 */ mtc1   $at, $f4
/* 17FC */ swc1   $f10, 0xDC($sp)
/* 1800 */ lwc1   $f8, 0x10($t3)
/* 1804 */ add.s  $f6, $f8, $f4
/* 1808 */ lwc1   $f4, 0xDC($sp)
/* 180C */ swc1   $f6, 0xE0($sp)
/* 1810 */ lwc1   $f8, 0x34($t0)
/* 1814 */ lwc1   $f10, 0x14($t3)
/* 1818 */ sub.s  $f0, $f10, $f8
/* 181C */ add.s  $f6, $f4, $f0
/* 1820 */ swc1   $f6, 0xDC($sp)
/* 1824 */ b      .L190C
/* 1828 */ sb     $zero, 0x85($t0)
.L182C:
/* 182C */ lw     $t5, 0xA4($sp)
/* 1830 */ lw     $at, GOT_ro($gp)
/* 1834 */ lwc1   $f10, 0xC($t5)
/* 1838 */ lwc1   $f8, %lo(ro_80)($at)
/* 183C */ lui    $at, 0x42C8
/* 1840 */ sub.s  $f4, $f10, $f8
/* 1844 */ mtc1   $at, $f10
/* 1848 */ lui    $at, 0x437A
/* 184C */ swc1   $f4, 0xE4($sp)
/* 1850 */ lwc1   $f6, 0x5C($t0)
/* 1854 */ add.s  $f8, $f6, $f10
/* 1858 */ mtc1   $at, $f6
/* 185C */ swc1   $f8, 0xDC($sp)
/* 1860 */ lwc1   $f4, 0x10($t5)
/* 1864 */ add.s  $f10, $f4, $f6
/* 1868 */ swc1   $f10, 0xE0($sp)
/* 186C */ b      .L190C
/* 1870 */ sb     $zero, 0x85($t0)
.L1874:
/* 1874 */ lw     $t4, 0xA4($sp)
/* 1878 */ lw     $at, GOT_ro($gp)
/* 187C */ lwc1   $f8, 0xC($t4)
/* 1880 */ lwc1   $f4, %lo(ro_84)($at)
/* 1884 */ lui    $at, 0x435C
/* 1888 */ sub.s  $f6, $f8, $f4
/* 188C */ mtc1   $at, $f8
/* 1890 */ lui    $at, 0x437A
/* 1894 */ swc1   $f6, 0xE4($sp)
/* 1898 */ lwc1   $f10, 0x5C($t0)
/* 189C */ sub.s  $f4, $f10, $f8
/* 18A0 */ mtc1   $at, $f10
/* 18A4 */ swc1   $f4, 0xDC($sp)
/* 18A8 */ lwc1   $f6, 0x10($t4)
/* 18AC */ add.s  $f8, $f6, $f10
/* 18B0 */ lwc1   $f10, 0xDC($sp)
/* 18B4 */ swc1   $f8, 0xE0($sp)
/* 18B8 */ lwc1   $f6, 0x34($t0)
/* 18BC */ lwc1   $f4, 0x14($t4)
/* 18C0 */ sub.s  $f0, $f4, $f6
/* 18C4 */ add.s  $f8, $f10, $f0
/* 18C8 */ swc1   $f8, 0xDC($sp)
/* 18CC */ b      .L190C
/* 18D0 */ sb     $zero, 0x85($t0)
/* 18D4 */ lui    $at, 0x445C
.L18D8:
/* 18D8 */ mtc1   $at, $f6
/* 18DC */ lwc1   $f4, 0x54($t0)
/* 18E0 */ sb     $zero, 0x85($t0)
/* 18E4 */ lw     $t7, 0xA4($sp)
/* 18E8 */ sub.s  $f10, $f4, $f6
/* 18EC */ lui    $at, 0x4382
/* 18F0 */ mtc1   $at, $f6
/* 18F4 */ swc1   $f10, 0xE4($sp)
/* 18F8 */ lwc1   $f8, 0x5C($t0)
/* 18FC */ swc1   $f8, 0xDC($sp)
/* 1900 */ lwc1   $f4, 0x10($t7)
/* 1904 */ add.s  $f10, $f4, $f6
/* 1908 */ swc1   $f10, 0xE0($sp)
.L190C:
/* 190C */ lw     $t8, 0xF8($sp)
.L1910:
/* 1910 */ lwc1   $f8, 0xE4($sp)
/* 1914 */ lwc1   $f6, 0xE0($sp)
/* 1918 */ lwc1   $f4, 0xC($t8)
/* 191C */ lwc1   $f10, 0x10($t8)
/* 1920 */ lui    $at, 0x4040
/* 1924 */ sub.s  $f2, $f8, $f4
/* 1928 */ lwc1   $f8, 0xDC($sp)
/* 192C */ lwc1   $f4, 0x14($t8)
/* 1930 */ sub.s  $f14, $f6, $f10
/* 1934 */ mul.s  $f10, $f2, $f2
/* 1938 */ mtc1   $at, $f6
/* 193C */ sub.s  $f0, $f8, $f4
/* 1940 */ mul.s  $f8, $f14, $f14
/* 1944 */ swc1   $f6, 0x1C($t0)
/* 1948 */ lw     $t9, GOT_sqrtf($gp)
/* 194C */ mul.s  $f6, $f0, $f0
/* 1950 */ swc1   $f14, 0xF0($sp)
/* 1954 */ swc1   $f2, 0xF4($sp)
/* 1958 */ swc1   $f0, 0xEC($sp)
/* 195C */ sw     $t0, 0xA8($sp)
/* 1960 */ add.s  $f4, $f10, $f8
/* 1964 */ jalr   $t9
/* 1968 */ add.s  $f12, $f4, $f6
/* 196C */ lui    $at, 0x3D00
/* 1970 */ mtc1   $at, $f2
/* 1974 */ lwc1   $f10, 0xF4($sp)
/* 1978 */ lwc1   $f4, 0xF0($sp)
/* 197C */ lui    $at, 0x4080
/* 1980 */ mul.s  $f8, $f10, $f2
/* 1984 */ mtc1   $at, $f12
/* 1988 */ lwc1   $f14, 0xEC($sp)
/* 198C */ mul.s  $f6, $f4, $f2
/* 1990 */ lui    $at, 0xC080
/* 1994 */ lw     $gp, 0x28($sp)
/* 1998 */ mul.s  $f14, $f14, $f2
/* 199C */ mtc1   $at, $f2
/* 19A0 */ c.lt.s $f12, $f8
/* 19A4 */ lw     $t0, 0xA8($sp)
/* 19A8 */ swc1   $f8, 0xF4($sp)
/* 19AC */ swc1   $f6, 0xF0($sp)
/* 19B0 */ bc1f   .L19BC
/* 19B4 */ lui    $at, 0x3FC0
/* 19B8 */ swc1   $f12, 0xF4($sp)
.L19BC:
/* 19BC */ lwc1   $f10, 0xF4($sp)
/* 19C0 */ c.lt.s $f10, $f2
/* 19C4 */ nop
/* 19C8 */ bc1fl  .L19D8
/* 19CC */ mtc1   $at, $f2
/* 19D0 */ swc1   $f2, 0xF4($sp)
/* 19D4 */ mtc1   $at, $f2
.L19D8:
/* 19D8 */ lwc1   $f4, 0xF0($sp)
/* 19DC */ lui    $at, 0xBFC0
/* 19E0 */ c.lt.s $f2, $f4
/* 19E4 */ nop
/* 19E8 */ bc1fl  .L19F8
/* 19EC */ mtc1   $at, $f2
/* 19F0 */ swc1   $f2, 0xF0($sp)
/* 19F4 */ mtc1   $at, $f2
.L19F8:
/* 19F8 */ lwc1   $f6, 0xF0($sp)
/* 19FC */ lui    $at, 0x4060
/* 1A00 */ c.lt.s $f6, $f2
/* 1A04 */ nop
/* 1A08 */ bc1fl  .L1A18
/* 1A0C */ mtc1   $at, $f2
/* 1A10 */ swc1   $f2, 0xF0($sp)
/* 1A14 */ mtc1   $at, $f2
.L1A18:
/* 1A18 */ lui    $at, 0xC060
/* 1A1C */ swc1   $f14, 0xEC($sp)
/* 1A20 */ c.lt.s $f2, $f14
/* 1A24 */ nop
/* 1A28 */ bc1fl  .L1A38
/* 1A2C */ mtc1   $at, $f2
/* 1A30 */ swc1   $f2, 0xEC($sp)
/* 1A34 */ mtc1   $at, $f2
.L1A38:
/* 1A38 */ lwc1   $f18, 0xEC($sp)
/* 1A3C */ c.lt.s $f18, $f2
/* 1A40 */ nop
/* 1A44 */ bc1f   .L1A50
/* 1A48 */ nop
/* 1A4C */ mov.s  $f18, $f2
.L1A50:
/* 1A50 */ lw     $t2, GOT_D_8008C950($gp)
/* 1A54 */ lh     $t9, 0x7A($t0)
/* 1A58 */ lwc1   $f2, 0x0($t0)
/* 1A5C */ lbu    $t2, 0x0($t2)
/* 1A60 */ lui    $at, 0x3E00
/* 1A64 */ mtc1   $at, $f4
/* 1A68 */ addu   $t6, $t9, $t2
/* 1A6C */ sh     $t6, 0x7A($t0)
/* 1A70 */ lwc1   $f8, 0xF4($sp)
/* 1A74 */ lwc1   $f12, 0x4($t0)
/* 1A78 */ lui    $at, 0x4160
/* 1A7C */ sub.s  $f10, $f8, $f2
/* 1A80 */ lwc1   $f14, 0x8($t0)
/* 1A84 */ mtc1   $zero, $f16
/* 1A88 */ mul.s  $f6, $f10, $f4
/* 1A8C */ add.s  $f8, $f2, $f6
/* 1A90 */ mtc1   $at, $f6
/* 1A94 */ lui    $at, 0x41C0
/* 1A98 */ swc1   $f8, 0x0($t0)
/* 1A9C */ lwc1   $f10, 0xF0($sp)
/* 1AA0 */ sub.s  $f4, $f10, $f12
/* 1AA4 */ div.s  $f8, $f4, $f6
/* 1AA8 */ mtc1   $at, $f6
/* 1AAC */ lw     $at, GOT_ro($gp)
/* 1AB0 */ sub.s  $f4, $f18, $f14
/* 1AB4 */ add.s  $f10, $f12, $f8
/* 1AB8 */ div.s  $f8, $f4, $f6
/* 1ABC */ swc1   $f10, 0x4($t0)
/* 1AC0 */ add.s  $f10, $f14, $f8
/* 1AC4 */ swc1   $f10, 0x8($t0)
/* 1AC8 */ lwc1   $f4, %lo(ro_88)($at)
/* 1ACC */ lw     $at, GOT_ro($gp)
/* 1AD0 */ swc1   $f16, 0xD0($sp)
/* 1AD4 */ swc1   $f4, 0xD8($sp)
/* 1AD8 */ lwc1   $f6, %lo(ro_8C)($at)
/* 1ADC */ swc1   $f6, 0xD4($sp)
/* 1AE0 */ lbu    $t3, 0x84($t0)
/* 1AE4 */ sltiu  $at, $t3, 0x6
/* 1AE8 */ beql   $at, $zero, .L1C60
/* 1AEC */ lui    $at, 0x41C8
/* 1AF0 */ lw     $at, GOT_ro($gp)
/* 1AF4 */ sll    $t3, $t3, 2
/* 1AF8 */ addu   $at, $at, $t3
/* 1AFC */ lw     $t3, %lo(jtbl_90)($at)
/* 1B00 */ addu   $t3, $t3, $gp
/* 1B04 */ jr     $t3
/* 1B08 */ nop
.L1B0C:
/* 1B0C */ lui    $at, 0x4170
/* 1B10 */ mtc1   $at, $f8
/* 1B14 */ addiu  $t5, $zero, 0x1
/* 1B18 */ c.lt.s $f0, $f8
/* 1B1C */ nop
/* 1B20 */ bc1fl  .L1CB8
/* 1B24 */ lb     $v0, 0x86($t0)
/* 1B28 */ sb     $t5, 0x84($t0)
/* 1B2C */ b      .L1CB4
/* 1B30 */ sh     $zero, 0x7A($t0)
.L1B34:
/* 1B34 */ lui    $at, 0x4120
/* 1B38 */ mtc1   $at, $f10
/* 1B3C */ addiu  $t4, $zero, 0x2
/* 1B40 */ c.lt.s $f0, $f10
/* 1B44 */ nop
/* 1B48 */ bc1fl  .L1CB8
/* 1B4C */ lb     $v0, 0x86($t0)
/* 1B50 */ sb     $t4, 0x84($t0)
/* 1B54 */ lw     $t7, 0xA4($sp)
/* 1B58 */ lwc1   $f6, 0x34($t0)
/* 1B5C */ lwc1   $f4, 0x14($t7)
/* 1B60 */ sub.s  $f0, $f4, $f6
/* 1B64 */ c.lt.s $f16, $f0
/* 1B68 */ nop
/* 1B6C */ bc1tl  .L1CB8
/* 1B70 */ lb     $v0, 0x86($t0)
/* 1B74 */ c.lt.s $f0, $f16
/* 1B78 */ addiu  $t8, $zero, 0x4
/* 1B7C */ bc1f   .L1B8C
/* 1B80 */ nop
/* 1B84 */ b      .L1CB4
/* 1B88 */ sb     $t8, 0x84($t0)
.L1B8C:
/* 1B8C */ lw     $t9, GOT_mathRnd($gp)
/* 1B90 */ addiu  $a0, $zero, 0x1
/* 1B94 */ addiu  $a1, $zero, 0x2
/* 1B98 */ jalr   $t9
/* 1B9C */ sw     $t0, 0xA8($sp)
/* 1BA0 */ lw     $t0, 0xA8($sp)
/* 1BA4 */ lw     $gp, 0x28($sp)
/* 1BA8 */ sll    $t9, $v0, 1
/* 1BAC */ b      .L1CB4
/* 1BB0 */ sb     $t9, 0x84($t0)
.L1BB4:
/* 1BB4 */ lui    $at, 0x4120
/* 1BB8 */ mtc1   $at, $f8
/* 1BBC */ addiu  $t2, $zero, 0x3
/* 1BC0 */ addiu  $t6, $zero, 0x3
/* 1BC4 */ c.lt.s $f0, $f8
/* 1BC8 */ nop
/* 1BCC */ bc1fl  .L1CB8
/* 1BD0 */ lb     $v0, 0x86($t0)
/* 1BD4 */ sb     $t2, 0x84($t0)
/* 1BD8 */ b      .L1CB4
/* 1BDC */ sh     $t6, 0x7A($t0)
.L1BE0:
/* 1BE0 */ lui    $at, 0x4120
/* 1BE4 */ mtc1   $at, $f10
/* 1BE8 */ nop
/* 1BEC */ c.lt.s $f0, $f10
/* 1BF0 */ nop
/* 1BF4 */ bc1fl  .L1CB8
/* 1BF8 */ lb     $v0, 0x86($t0)
/* 1BFC */ sb     $zero, 0x84($t0)
/* 1C00 */ b      .L1CB4
/* 1C04 */ sh     $zero, 0x7A($t0)
.L1C08:
/* 1C08 */ lui    $at, 0x4120
/* 1C0C */ mtc1   $at, $f4
/* 1C10 */ addiu  $t3, $zero, 0x5
/* 1C14 */ addiu  $t5, $zero, 0x3
/* 1C18 */ c.lt.s $f0, $f4
/* 1C1C */ nop
/* 1C20 */ bc1fl  .L1CB8
/* 1C24 */ lb     $v0, 0x86($t0)
/* 1C28 */ sb     $t3, 0x84($t0)
/* 1C2C */ b      .L1CB4
/* 1C30 */ sh     $t5, 0x7A($t0)
.L1C34:
/* 1C34 */ lui    $at, 0x4120
/* 1C38 */ mtc1   $at, $f6
/* 1C3C */ nop
/* 1C40 */ c.lt.s $f0, $f6
/* 1C44 */ nop
/* 1C48 */ bc1fl  .L1CB8
/* 1C4C */ lb     $v0, 0x86($t0)
/* 1C50 */ sb     $zero, 0x84($t0)
/* 1C54 */ b      .L1CB4
/* 1C58 */ sh     $zero, 0x7A($t0)
/* 1C5C */ lui    $at, 0x41C8
.L1C60:
/* 1C60 */ mtc1   $at, $f8
/* 1C64 */ nop
/* 1C68 */ c.lt.s $f0, $f8
/* 1C6C */ nop
/* 1C70 */ bc1fl  .L1CB8
/* 1C74 */ lb     $v0, 0x86($t0)
/* 1C78 */ lb     $v0, 0x2B($t0)
/* 1C7C */ addiu  $at, $zero, 0x2
/* 1C80 */ addiu  $t4, $zero, 0x3
/* 1C84 */ bnel   $v0, $at, .L1CA0
/* 1C88 */ addiu  $at, $zero, 0x5
/* 1C8C */ sh     $zero, 0x7A($t0)
/* 1C90 */ sb     $zero, 0x29($t0)
/* 1C94 */ b      .L1CB4
/* 1C98 */ sb     $t4, 0x2B($t0)
/* 1C9C */ addiu  $at, $zero, 0x5
.L1CA0:
/* 1CA0 */ bne    $v0, $at, .L1CB4
/* 1CA4 */ addiu  $t7, $zero, 0x2
/* 1CA8 */ addiu  $t8, $zero, 0x6
/* 1CAC */ sb     $t7, 0x29($t0)
/* 1CB0 */ sb     $t8, 0x2B($t0)
.L1CB4:
/* 1CB4 */ lb     $v0, 0x86($t0)
.L1CB8:
/* 1CB8 */ addiu  $t9, $zero, 0x12C
/* 1CBC */ sh     $t9, 0x26($t0)
/* 1CC0 */ slti   $at, $v0, 0x5
/* 1CC4 */ bnel   $at, $zero, .L1D04
/* 1CC8 */ slti   $at, $v0, 0x5
/* 1CCC */ lb     $t2, 0x2B($t0)
/* 1CD0 */ addiu  $t6, $zero, 0x1
/* 1CD4 */ addiu  $t3, $zero, 0x3
/* 1CD8 */ slti   $at, $t2, 0x3
/* 1CDC */ beqz   $at, .L1D00
/* 1CE0 */ addiu  $t5, $zero, 0x5
/* 1CE4 */ addiu  $t4, $zero, 0xC8
/* 1CE8 */ sb     $zero, 0x29($t0)
/* 1CEC */ sb     $t6, 0x28($t0)
/* 1CF0 */ sb     $t3, 0x2B($t0)
/* 1CF4 */ sb     $t5, 0x86($t0)
/* 1CF8 */ b      .L1D34
/* 1CFC */ sh     $t4, 0x8C($t0)
.L1D00:
/* 1D00 */ slti   $at, $v0, 0x5
.L1D04:
/* 1D04 */ bnez   $at, .L1D34
/* 1D08 */ addiu  $t7, $zero, 0x2
/* 1D0C */ addiu  $t8, $zero, 0x3
/* 1D10 */ addiu  $t9, $zero, 0x6
/* 1D14 */ addiu  $t2, $zero, 0xC8
/* 1D18 */ sb     $t7, 0x29($t0)
/* 1D1C */ sb     $t8, 0x28($t0)
/* 1D20 */ sb     $t9, 0x2B($t0)
/* 1D24 */ sh     $t2, 0x8C($t0)
/* 1D28 */ lw     $t6, 0xA4($sp)
/* 1D2C */ lwc1   $f10, 0x14($t6)
/* 1D30 */ swc1   $f10, 0xC($t0)
.L1D34:
/* 1D34 */ b      .L2854
/* 1D38 */ lw     $t1, GOT_D_8008C958($gp)
.L1D3C:
/* 1D3C */ lui    $at, 0x42F0
/* 1D40 */ mtc1   $at, $f4
/* 1D44 */ nop
/* 1D48 */ swc1   $f4, 0x84($sp)
/* 1D4C */ lw     $a0, 0x70($t0)
/* 1D50 */ beqz   $a0, .L1D80
/* 1D54 */ nop
/* 1D58 */ lw     $t3, GOT_gDLL_amsfx($gp)
/* 1D5C */ sw     $t0, 0xA8($sp)
/* 1D60 */ lw     $t3, 0x0($t3)
/* 1D64 */ lw     $t5, 0x0($t3)
/* 1D68 */ lw     $t9, 0x1C($t5)  # gDLL_amsfx[6]
/* 1D6C */ jalr   $t9
/* 1D70 */ nop
/* 1D74 */ lw     $t0, 0xA8($sp)
/* 1D78 */ lw     $gp, 0x28($sp)
/* 1D7C */ sw     $zero, 0x70($t0)
.L1D80:
/* 1D80 */ lw     $t4, GOT_gDLL_camcontrol($gp)
/* 1D84 */ sw     $t0, 0xA8($sp)
/* 1D88 */ addiu  $a0, $sp, 0x84
/* 1D8C */ lw     $t4, 0x0($t4)
/* 1D90 */ or     $a1, $zero, $zero
/* 1D94 */ lw     $t7, 0x0($t4)
/* 1D98 */ lw     $t9, 0x5C($t7)  # gDLL_camcontrol[22]
/* 1D9C */ jalr   $t9
/* 1DA0 */ nop
/* 1DA4 */ lw     $t2, 0xF8($sp)
/* 1DA8 */ lw     $t0, 0xA8($sp)
/* 1DAC */ lw     $gp, 0x28($sp)
/* 1DB0 */ addiu  $t8, $zero, 0x3
/* 1DB4 */ sw     $t8, 0xDC($t2)
/* 1DB8 */ lh     $v0, 0x8C($t0)
/* 1DBC */ beqz   $v0, .L1DC8
/* 1DC0 */ addiu  $t6, $v0, -0x1
/* 1DC4 */ sh     $t6, 0x8C($t0)
.L1DC8:
/* 1DC8 */ lb     $t3, 0x29($t0)
/* 1DCC */ addiu  $t5, $t3, -0x2
/* 1DD0 */ sltiu  $at, $t5, 0x7
/* 1DD4 */ beql   $at, $zero, .L2150
/* 1DD8 */ lwc1   $f6, 0xE4($sp)
/* 1DDC */ lw     $at, GOT_ro($gp)
/* 1DE0 */ sll    $t5, $t5, 2
/* 1DE4 */ addu   $at, $at, $t5
/* 1DE8 */ lw     $t5, %lo(jtbl_A8)($at)
/* 1DEC */ addu   $t5, $t5, $gp
/* 1DF0 */ jr     $t5
/* 1DF4 */ nop
.L1DF8:
/* 1DF8 */ lui    $at, 0x41A0
/* 1DFC */ mtc1   $at, $f6
/* 1E00 */ lw     $at, GOT_ro($gp)
/* 1E04 */ addiu  $t7, $zero, 0x3
/* 1E08 */ swc1   $f6, 0xC8($sp)
/* 1E0C */ lwc1   $f8, 0x54($t0)
/* 1E10 */ lwc1   $f10, %lo(ro_C4)($at)
/* 1E14 */ lw     $at, GOT_ro($gp)
/* 1E18 */ sub.s  $f4, $f8, $f10
/* 1E1C */ lwc1   $f6, %lo(ro_C8)($at)
/* 1E20 */ lui    $at, 0x447A
/* 1E24 */ swc1   $f4, 0xE4($sp)
/* 1E28 */ lb     $t4, 0x2A($t0)
/* 1E2C */ mtc1   $t4, $f8
/* 1E30 */ nop
/* 1E34 */ cvt.s.w $f10, $f8
/* 1E38 */ lwc1   $f8, 0x5C($t0)
/* 1E3C */ mul.s  $f4, $f6, $f10
/* 1E40 */ sub.s  $f6, $f8, $f4
/* 1E44 */ mtc1   $at, $f8
/* 1E48 */ swc1   $f6, 0xDC($sp)
/* 1E4C */ lwc1   $f10, 0x58($t0)
/* 1E50 */ sw     $t7, 0xB0($sp)
/* 1E54 */ swc1   $f8, 0xCC($sp)
/* 1E58 */ b      .L214C
/* 1E5C */ swc1   $f10, 0xE0($sp)
.L1E60:
/* 1E60 */ lui    $at, 0x4140
/* 1E64 */ mtc1   $at, $f4
/* 1E68 */ lw     $at, GOT_ro($gp)
/* 1E6C */ addiu  $t8, $zero, 0x4
/* 1E70 */ swc1   $f4, 0xC8($sp)
/* 1E74 */ lwc1   $f6, 0x54($t0)
/* 1E78 */ lwc1   $f10, %lo(ro_CC)($at)
/* 1E7C */ lui    $at, 0x447A
/* 1E80 */ mtc1   $at, $f4
/* 1E84 */ sub.s  $f8, $f6, $f10
/* 1E88 */ lui    $at, 0x42C8
/* 1E8C */ swc1   $f8, 0xE4($sp)
/* 1E90 */ lb     $t9, 0x2A($t0)
/* 1E94 */ mtc1   $t9, $f6
/* 1E98 */ nop
/* 1E9C */ cvt.s.w $f10, $f6
/* 1EA0 */ lwc1   $f6, 0x5C($t0)
/* 1EA4 */ mul.s  $f8, $f4, $f10
/* 1EA8 */ sub.s  $f4, $f6, $f8
/* 1EAC */ mtc1   $at, $f6
/* 1EB0 */ lui    $at, 0x442F
/* 1EB4 */ swc1   $f4, 0xDC($sp)
/* 1EB8 */ lwc1   $f10, 0x58($t0)
/* 1EBC */ mtc1   $at, $f4
/* 1EC0 */ sw     $t8, 0xB0($sp)
/* 1EC4 */ add.s  $f8, $f10, $f6
/* 1EC8 */ swc1   $f4, 0xCC($sp)
/* 1ECC */ b      .L214C
/* 1ED0 */ swc1   $f8, 0xE0($sp)
.L1ED4:
/* 1ED4 */ lui    $at, 0x4140
/* 1ED8 */ mtc1   $at, $f10
/* 1EDC */ lw     $at, GOT_ro($gp)
/* 1EE0 */ addiu  $t6, $zero, 0x5
/* 1EE4 */ swc1   $f10, 0xC8($sp)
/* 1EE8 */ lwc1   $f6, 0x54($t0)
/* 1EEC */ lwc1   $f8, %lo(ro_D0)($at)
/* 1EF0 */ lui    $at, 0x4120
/* 1EF4 */ mtc1   $at, $f10
/* 1EF8 */ sub.s  $f4, $f6, $f8
/* 1EFC */ lui    $at, 0x42C8
/* 1F00 */ swc1   $f4, 0xE4($sp)
/* 1F04 */ lb     $t2, 0x2A($t0)
/* 1F08 */ mtc1   $t2, $f6
/* 1F0C */ nop
/* 1F10 */ cvt.s.w $f8, $f6
/* 1F14 */ lwc1   $f6, 0x5C($t0)
/* 1F18 */ mul.s  $f4, $f10, $f8
/* 1F1C */ sub.s  $f10, $f6, $f4
/* 1F20 */ mtc1   $at, $f6
/* 1F24 */ lui    $at, 0x442F
/* 1F28 */ swc1   $f10, 0xDC($sp)
/* 1F2C */ lwc1   $f8, 0x58($t0)
/* 1F30 */ mtc1   $at, $f10
/* 1F34 */ sw     $t6, 0xB0($sp)
/* 1F38 */ add.s  $f4, $f8, $f6
/* 1F3C */ swc1   $f10, 0xCC($sp)
/* 1F40 */ b      .L214C
/* 1F44 */ swc1   $f4, 0xE0($sp)
.L1F48:
/* 1F48 */ lui    $at, 0x4120
/* 1F4C */ mtc1   $at, $f8
/* 1F50 */ lw     $t5, 0xF8($sp)
/* 1F54 */ lw     $at, GOT_ro($gp)
/* 1F58 */ addiu  $t3, $zero, 0x4
/* 1F5C */ swc1   $f8, 0xC8($sp)
/* 1F60 */ sw     $t3, 0xDC($t5)
/* 1F64 */ lwc1   $f6, 0x54($t0)
/* 1F68 */ lwc1   $f4, %lo(ro_D4)($at)
/* 1F6C */ lui    $at, 0x42C8
/* 1F70 */ addiu  $t4, $zero, 0x6
/* 1F74 */ sub.s  $f10, $f6, $f4
/* 1F78 */ mtc1   $at, $f4
/* 1F7C */ lui    $at, 0x442F
/* 1F80 */ swc1   $f10, 0xE4($sp)
/* 1F84 */ lwc1   $f8, 0x5C($t0)
/* 1F88 */ swc1   $f8, 0xDC($sp)
/* 1F8C */ lwc1   $f6, 0x58($t0)
/* 1F90 */ mtc1   $at, $f8
/* 1F94 */ sw     $t4, 0xB0($sp)
/* 1F98 */ sub.s  $f10, $f6, $f4
/* 1F9C */ swc1   $f8, 0xCC($sp)
/* 1FA0 */ swc1   $f10, 0xE0($sp)
/* 1FA4 */ lh     $t7, 0x8C($t0)
/* 1FA8 */ bgtzl  $t7, .L2150
/* 1FAC */ lwc1   $f6, 0xE4($sp)
/* 1FB0 */ lb     $t9, 0x2B($t0)
/* 1FB4 */ addiu  $at, $zero, 0x6
/* 1FB8 */ bnel   $t9, $at, .L2150
/* 1FBC */ lwc1   $f6, 0xE4($sp)
/* 1FC0 */ lw     $t8, GOT_gDLL_subtitles($gp)
/* 1FC4 */ sw     $t0, 0xA8($sp)
/* 1FC8 */ addiu  $a0, $zero, 0x69
/* 1FCC */ lw     $t8, 0x0($t8)
/* 1FD0 */ lw     $t2, 0x0($t8)
/* 1FD4 */ lw     $t9, 0x10($t2)  # gDLL_subtitles[3]
/* 1FD8 */ jalr   $t9
/* 1FDC */ nop
/* 1FE0 */ lw     $gp, 0x28($sp)
/* 1FE4 */ sw     $zero, 0x10($sp)
/* 1FE8 */ sw     $zero, 0x14($sp)
/* 1FEC */ lw     $t6, GOT_gDLL_amsfx($gp)
/* 1FF0 */ sw     $zero, 0x18($sp)
/* 1FF4 */ or     $a0, $zero, $zero
/* 1FF8 */ lw     $t6, 0x0($t6)
/* 1FFC */ addiu  $a1, $zero, 0x261
/* 2000 */ addiu  $a2, $zero, 0x7F
/* 2004 */ lw     $t3, 0x0($t6)
/* 2008 */ or     $a3, $zero, $zero
/* 200C */ lw     $t9, 0xC($t3)  # gDLL_amsfx[2]
/* 2010 */ jalr   $t9
/* 2014 */ nop
/* 2018 */ lw     $t0, 0xA8($sp)
/* 201C */ lw     $gp, 0x28($sp)
/* 2020 */ addiu  $t5, $zero, 0xC8
/* 2024 */ b      .L214C
/* 2028 */ sh     $t5, 0x8C($t0)
.L202C:
/* 202C */ lui    $at, 0x4080
/* 2030 */ mtc1   $at, $f12
/* 2034 */ lui    $at, 0x4348
/* 2038 */ mtc1   $at, $f4
/* 203C */ swc1   $f12, 0xC8($sp)
/* 2040 */ lwc1   $f6, 0x54($t0)
/* 2044 */ lw     $at, GOT_ro($gp)
/* 2048 */ addiu  $t7, $zero, 0x7
/* 204C */ add.s  $f10, $f6, $f4
/* 2050 */ lwc1   $f8, %lo(ro_D8)($at)
/* 2054 */ lui    $at, 0x437A
/* 2058 */ swc1   $f10, 0xE4($sp)
/* 205C */ lb     $t4, 0x2A($t0)
/* 2060 */ mtc1   $t4, $f6
/* 2064 */ nop
/* 2068 */ cvt.s.w $f4, $f6
/* 206C */ lwc1   $f6, 0x5C($t0)
/* 2070 */ mul.s  $f10, $f8, $f4
/* 2074 */ sub.s  $f8, $f6, $f10
/* 2078 */ mtc1   $at, $f6
/* 207C */ lui    $at, 0x42C8
/* 2080 */ swc1   $f8, 0xDC($sp)
/* 2084 */ lwc1   $f4, 0x58($t0)
/* 2088 */ mtc1   $at, $f8
/* 208C */ sw     $t7, 0xB0($sp)
/* 2090 */ add.s  $f10, $f4, $f6
/* 2094 */ swc1   $f8, 0xCC($sp)
/* 2098 */ b      .L214C
/* 209C */ swc1   $f10, 0xE0($sp)
.L20A0:
/* 20A0 */ lui    $at, 0x4080
/* 20A4 */ mtc1   $at, $f12
/* 20A8 */ lui    $at, 0x44AF
/* 20AC */ mtc1   $at, $f6
/* 20B0 */ swc1   $f12, 0xC8($sp)
/* 20B4 */ lwc1   $f4, 0x54($t0)
/* 20B8 */ lw     $t8, 0xA4($sp)
/* 20BC */ lui    $at, 0x438C
/* 20C0 */ add.s  $f10, $f4, $f6
/* 20C4 */ mtc1   $at, $f6
/* 20C8 */ lui    $at, 0x42C8
/* 20CC */ addiu  $t2, $zero, 0x8
/* 20D0 */ swc1   $f10, 0xE4($sp)
/* 20D4 */ lwc1   $f8, 0x5C($t0)
/* 20D8 */ swc1   $f8, 0xDC($sp)
/* 20DC */ lwc1   $f4, 0x10($t8)
/* 20E0 */ mtc1   $at, $f8
/* 20E4 */ sw     $t2, 0xB0($sp)
/* 20E8 */ add.s  $f10, $f4, $f6
/* 20EC */ swc1   $f8, 0xCC($sp)
/* 20F0 */ b      .L214C
/* 20F4 */ swc1   $f10, 0xE0($sp)
.L20F8:
/* 20F8 */ lui    $at, 0x4100
/* 20FC */ mtc1   $at, $f4
/* 2100 */ lui    $at, 0x4496
/* 2104 */ mtc1   $at, $f10
/* 2108 */ swc1   $f4, 0xC8($sp)
/* 210C */ lwc1   $f6, 0x54($t0)
/* 2110 */ lw     $t6, 0xA4($sp)
/* 2114 */ lui    $at, 0x42C8
/* 2118 */ sub.s  $f8, $f6, $f10
/* 211C */ mtc1   $at, $f10
/* 2120 */ lui    $at, 0x4348
/* 2124 */ addiu  $t3, $zero, 0x2
/* 2128 */ swc1   $f8, 0xE4($sp)
/* 212C */ lwc1   $f4, 0x5C($t0)
/* 2130 */ swc1   $f4, 0xDC($sp)
/* 2134 */ lwc1   $f6, 0x10($t6)
/* 2138 */ mtc1   $at, $f4
/* 213C */ sw     $t3, 0xB0($sp)
/* 2140 */ add.s  $f8, $f6, $f10
/* 2144 */ swc1   $f4, 0xCC($sp)
/* 2148 */ swc1   $f8, 0xE0($sp)
.L214C:
/* 214C */ lwc1   $f6, 0xE4($sp)
.L2150:
/* 2150 */ lwc1   $f10, 0x2C($t0)
/* 2154 */ lwc1   $f8, 0xE0($sp)
/* 2158 */ lwc1   $f4, 0x30($t0)
/* 215C */ sub.s  $f14, $f6, $f10
/* 2160 */ lwc1   $f10, 0xDC($sp)
/* 2164 */ lui    $at, 0x41F0
/* 2168 */ sub.s  $f6, $f8, $f4
/* 216C */ lwc1   $f4, 0xC8($sp)
/* 2170 */ swc1   $f6, 0xF0($sp)
/* 2174 */ lwc1   $f8, 0x34($t0)
/* 2178 */ lwc1   $f0, 0x1C($t0)
/* 217C */ sub.s  $f2, $f10, $f8
/* 2180 */ mtc1   $at, $f10
/* 2184 */ sub.s  $f6, $f4, $f0
/* 2188 */ div.s  $f8, $f6, $f10
/* 218C */ mul.s  $f6, $f14, $f14
/* 2190 */ nop
/* 2194 */ mul.s  $f10, $f2, $f2
/* 2198 */ add.s  $f12, $f6, $f10
/* 219C */ add.s  $f4, $f0, $f8
/* 21A0 */ swc1   $f4, 0x1C($t0)
/* 21A4 */ lw     $t9, GOT_sqrtf($gp)
/* 21A8 */ swc1   $f14, 0xF4($sp)
/* 21AC */ swc1   $f2, 0xEC($sp)
/* 21B0 */ jalr   $t9
/* 21B4 */ sw     $t0, 0xA8($sp)
/* 21B8 */ lw     $t0, 0xA8($sp)
/* 21BC */ swc1   $f0, 0xE8($sp)
/* 21C0 */ addiu  $v0, $zero, 0x5
/* 21C4 */ lb     $t9, 0x29($t0)
/* 21C8 */ lw     $gp, 0x28($sp)
/* 21CC */ lwc1   $f14, 0xEC($sp)
/* 21D0 */ bnel   $v0, $t9, .L21FC
/* 21D4 */ lwc1   $f4, 0xCC($sp)
/* 21D8 */ lw     $at, GOT_ro($gp)
/* 21DC */ lw     $t5, 0xF8($sp)
/* 21E0 */ lwc1   $f8, %lo(ro_DC)($at)
/* 21E4 */ c.lt.s $f0, $f8
/* 21E8 */ nop
/* 21EC */ bc1fl  .L21FC
/* 21F0 */ lwc1   $f4, 0xCC($sp)
/* 21F4 */ sw     $v0, 0xDC($t5)
/* 21F8 */ lwc1   $f4, 0xCC($sp)
.L21FC:
/* 21FC */ c.lt.s $f0, $f4
/* 2200 */ nop
/* 2204 */ bc1f   .L222C
/* 2208 */ nop
/* 220C */ lb     $t4, 0x29($t0)
/* 2210 */ bnel   $v0, $t4, .L2228
/* 2214 */ lw     $t2, 0xB0($sp)
/* 2218 */ lb     $t7, 0x2A($t0)
/* 221C */ negu   $t8, $t7
/* 2220 */ sb     $t8, 0x2A($t0)
/* 2224 */ lw     $t2, 0xB0($sp)
.L2228:
/* 2228 */ sb     $t2, 0x29($t0)
.L222C:
/* 222C */ lw     $t9, GOT_arctan2f($gp)
/* 2230 */ lwc1   $f12, 0xF4($sp)
/* 2234 */ sw     $t0, 0xA8($sp)
/* 2238 */ jalr   $t9
/* 223C */ nop
/* 2240 */ lw     $gp, 0x28($sp)
/* 2244 */ ori    $at, $zero, 0x8000
/* 2248 */ addu   $v1, $v0, $at
/* 224C */ lw     $t9, GOT_arctan2f($gp)
/* 2250 */ sw     $v1, 0xB8($sp)
/* 2254 */ lwc1   $f12, 0xF0($sp)
/* 2258 */ jalr   $t9
/* 225C */ lwc1   $f14, 0xE8($sp)
/* 2260 */ lw     $a2, 0xF8($sp)
/* 2264 */ lw     $v1, 0xB8($sp)
/* 2268 */ ori    $a3, $zero, 0x8001
/* 226C */ lh     $t6, 0x0($a2)
/* 2270 */ lw     $gp, 0x28($sp)
/* 2274 */ lw     $t0, 0xA8($sp)
/* 2278 */ andi   $t3, $t6, 0xFFFF
/* 227C */ subu   $a0, $v1, $t3
/* 2280 */ slt    $at, $a0, $a3
/* 2284 */ bnez   $at, .L2294
/* 2288 */ lui    $at, 0xFFFF
/* 228C */ ori    $at, $at, 0x1
/* 2290 */ addu   $a0, $a0, $at
.L2294:
/* 2294 */ slti   $at, $a0, -0x8000
/* 2298 */ beqz   $at, .L22A4
/* 229C */ ori    $at, $zero, 0xFFFF
/* 22A0 */ addu   $a0, $a0, $at
.L22A4:
/* 22A4 */ lw     $t1, GOT_D_8008C950($gp)
/* 22A8 */ lh     $v1, 0x24($t0)
/* 22AC */ lb     $a1, 0x29($t0)
/* 22B0 */ lbu    $t5, 0x0($t1)
/* 22B4 */ subu   $t9, $a0, $v1
/* 22B8 */ addiu  $at, $zero, 0x3
/* 22BC */ multu  $t9, $t5
/* 22C0 */ mflo   $t4
/* 22C4 */ sra    $t7, $t4, 4
/* 22C8 */ addu   $t8, $v1, $t7
/* 22CC */ beq    $a1, $at, .L22E0
/* 22D0 */ sh     $t8, 0x24($t0)
/* 22D4 */ addiu  $at, $zero, 0x4
/* 22D8 */ bnel   $a1, $at, .L2318
/* 22DC */ addiu  $at, $zero, 0x6
.L22E0:
/* 22E0 */ lh     $t2, 0x24($t0)
/* 22E4 */ lbu    $t6, 0x0($t1)
/* 22E8 */ addiu  $at, $zero, 0x3C
/* 22EC */ lh     $t5, 0x0($a2)
/* 22F0 */ multu  $t2, $t6
/* 22F4 */ mflo   $t3
/* 22F8 */ nop
/* 22FC */ nop
/* 2300 */ div    $zero, $t3, $at
/* 2304 */ mflo   $t9
/* 2308 */ addu   $t4, $t5, $t9
/* 230C */ b      .L238C
/* 2310 */ sh     $t4, 0x0($a2)
/* 2314 */ addiu  $at, $zero, 0x6
.L2318:
/* 2318 */ beq    $a1, $at, .L2328
/* 231C */ addiu  $at, $zero, 0x2
/* 2320 */ bnel   $a1, $at, .L2360
/* 2324 */ lh     $t9, 0x24($t0)
.L2328:
/* 2328 */ lh     $t7, 0x24($t0)
/* 232C */ lbu    $t8, 0x0($t1)
/* 2330 */ addiu  $at, $zero, 0x78
/* 2334 */ lh     $t3, 0x0($a2)
/* 2338 */ multu  $t7, $t8
/* 233C */ mflo   $t2
/* 2340 */ nop
/* 2344 */ nop
/* 2348 */ div    $zero, $t2, $at
/* 234C */ mflo   $t6
/* 2350 */ addu   $t5, $t3, $t6
/* 2354 */ b      .L238C
/* 2358 */ sh     $t5, 0x0($a2)
/* 235C */ lh     $t9, 0x24($t0)
.L2360:
/* 2360 */ lbu    $t4, 0x0($t1)
/* 2364 */ addiu  $at, $zero, 0x3C
/* 2368 */ lh     $t2, 0x0($a2)
/* 236C */ multu  $t9, $t4
/* 2370 */ mflo   $t7
/* 2374 */ nop
/* 2378 */ nop
/* 237C */ div    $zero, $t7, $at
/* 2380 */ mflo   $t8
/* 2384 */ addu   $t3, $t2, $t8
/* 2388 */ sh     $t3, 0x0($a2)
.L238C:
/* 238C */ lh     $a1, 0x2($a2)
/* 2390 */ andi   $t6, $a1, 0xFFFF
/* 2394 */ subu   $a0, $v0, $t6
/* 2398 */ slt    $at, $a0, $a3
/* 239C */ bnez   $at, .L23AC
/* 23A0 */ lui    $at, 0xFFFF
/* 23A4 */ ori    $at, $at, 0x1
/* 23A8 */ addu   $a0, $a0, $at
.L23AC:
/* 23AC */ slti   $at, $a0, -0x8000
/* 23B0 */ beqz   $at, .L23BC
/* 23B4 */ ori    $at, $zero, 0xFFFF
/* 23B8 */ addu   $a0, $a0, $at
.L23BC:
/* 23BC */ lbu    $t5, 0x0($t1)
/* 23C0 */ lwc1   $f10, 0xC($a2)
/* 23C4 */ lwc1   $f4, 0x14($a2)
/* 23C8 */ multu  $a0, $t5
/* 23CC */ mflo   $t9
/* 23D0 */ sra    $t4, $t9, 6
/* 23D4 */ addu   $t7, $a1, $t4
/* 23D8 */ sh     $t7, 0x2($a2)
/* 23DC */ lwc1   $f6, 0x54($t0)
/* 23E0 */ lwc1   $f8, 0x5C($t0)
/* 23E4 */ lw     $t9, GOT_sqrtf($gp)
/* 23E8 */ sub.s  $f2, $f6, $f10
/* 23EC */ sw     $t0, 0xA8($sp)
/* 23F0 */ sub.s  $f0, $f8, $f4
/* 23F4 */ mul.s  $f6, $f2, $f2
/* 23F8 */ nop
/* 23FC */ mul.s  $f10, $f0, $f0
/* 2400 */ jalr   $t9
/* 2404 */ add.s  $f12, $f6, $f10
/* 2408 */ lw     $gp, 0x28($sp)
/* 240C */ lw     $t0, 0xA8($sp)
/* 2410 */ lw     $a2, 0xF8($sp)
/* 2414 */ lh     $t2, 0x24($t0)
/* 2418 */ lw     $at, GOT_ro($gp)
/* 241C */ lh     $a0, 0x4($a2)
/* 2420 */ mtc1   $t2, $f8
/* 2424 */ lwc1   $f6, %lo(ro_E0)($at)
/* 2428 */ mtc1   $zero, $f16
/* 242C */ cvt.s.w $f4, $f8
/* 2430 */ mul.s  $f10, $f4, $f6
/* 2434 */ trunc.w.s $f8, $f10
/* 2438 */ mfc1   $v1, $f8
/* 243C */ nop
/* 2440 */ subu   $v0, $v1, $a0
/* 2444 */ sra    $t3, $v0, 3
/* 2448 */ slti   $at, $t3, 0x3D
/* 244C */ bnez   $at, .L2458
/* 2450 */ or     $v0, $t3, $zero
/* 2454 */ addiu  $v0, $zero, 0x3C
.L2458:
/* 2458 */ slti   $at, $v0, -0x3C
/* 245C */ beql   $at, $zero, .L246C
/* 2460 */ mtc1   $v0, $f4
/* 2464 */ addiu  $v0, $zero, -0x3C
/* 2468 */ mtc1   $v0, $f4
.L246C:
/* 246C */ lw     $t1, GOT_D_8008C958($gp)
/* 2470 */ lui    $at, 0x3F80
/* 2474 */ cvt.s.w $f6, $f4
/* 2478 */ lwc1   $f10, 0x0($t1)
/* 247C */ mtc1   $a0, $f4
/* 2480 */ mul.s  $f8, $f6, $f10
/* 2484 */ cvt.s.w $f6, $f4
/* 2488 */ add.s  $f10, $f6, $f8
/* 248C */ mtc1   $at, $f6
/* 2490 */ trunc.w.s $f4, $f10
/* 2494 */ mfc1   $t5, $f4
/* 2498 */ nop
/* 249C */ sh     $t5, 0x4($a2)
/* 24A0 */ swc1   $f16, 0x94($sp)
/* 24A4 */ swc1   $f16, 0x98($sp)
/* 24A8 */ swc1   $f16, 0x9C($sp)
/* 24AC */ swc1   $f6, 0x90($sp)
/* 24B0 */ lh     $t9, 0x0($a2)
/* 24B4 */ addiu  $a0, $sp, 0x44
/* 24B8 */ addiu  $a1, $sp, 0x88
/* 24BC */ sh     $t9, 0x88($sp)
/* 24C0 */ lh     $t4, 0x2($a2)
/* 24C4 */ lw     $t9, GOT_mtxfFromTransform($gp)
/* 24C8 */ sh     $t4, 0x8A($sp)
/* 24CC */ lh     $t7, 0x4($a2)
/* 24D0 */ sw     $t0, 0xA8($sp)
/* 24D4 */ jalr   $t9
/* 24D8 */ sh     $t7, 0x8C($sp)
/* 24DC */ lw     $gp, 0x28($sp)
/* 24E0 */ lw     $t0, 0xA8($sp)
/* 24E4 */ mtc1   $zero, $f16
/* 24E8 */ lw     $t1, GOT_D_8008C958($gp)
/* 24EC */ lwc1   $f8, 0x1C($t0)
/* 24F0 */ lw     $t9, GOT_mtxfTransformPoint($gp)
/* 24F4 */ lwc1   $f4, 0x0($t1)
/* 24F8 */ neg.s  $f10, $f8
/* 24FC */ addiu  $t2, $t0, 0x4
/* 2500 */ mul.s  $f6, $f10, $f4
/* 2504 */ addiu  $t8, $t0, 0x8
/* 2508 */ mfc1   $a1, $f16
/* 250C */ mfc1   $a2, $f16
/* 2510 */ sw     $t8, 0x18($sp)
/* 2514 */ sw     $t2, 0x14($sp)
/* 2518 */ addiu  $a0, $sp, 0x44
/* 251C */ mfc1   $a3, $f6
/* 2520 */ jalr   $t9
/* 2524 */ sw     $t0, 0x10($sp)
/* 2528 */ lw     $t0, 0xA8($sp)
/* 252C */ lw     $gp, 0x28($sp)
/* 2530 */ mtc1   $zero, $f16
/* 2534 */ lb     $t3, 0x29($t0)
/* 2538 */ addiu  $at, $zero, 0x7
/* 253C */ lwc1   $f8, 0xE4($sp)
/* 2540 */ bne    $t3, $at, .L256C
/* 2544 */ lw     $t1, GOT_D_8008C958($gp)
/* 2548 */ swc1   $f8, 0x2C($t0)
/* 254C */ lwc1   $f10, 0xE0($sp)
/* 2550 */ swc1   $f10, 0x30($t0)
/* 2554 */ lwc1   $f4, 0xDC($sp)
/* 2558 */ swc1   $f16, 0x38($t0)
/* 255C */ swc1   $f16, 0x3C($t0)
/* 2560 */ swc1   $f16, 0x40($t0)
/* 2564 */ b      .L259C
/* 2568 */ swc1   $f4, 0x34($t0)
.L256C:
/* 256C */ lwc1   $f6, 0x2C($t0)
/* 2570 */ lwc1   $f8, 0x0($t0)
/* 2574 */ lwc1   $f4, 0x30($t0)
/* 2578 */ add.s  $f10, $f6, $f8
/* 257C */ lwc1   $f6, 0x4($t0)
/* 2580 */ add.s  $f8, $f4, $f6
/* 2584 */ swc1   $f10, 0x2C($t0)
/* 2588 */ lwc1   $f10, 0x34($t0)
/* 258C */ lwc1   $f4, 0x8($t0)
/* 2590 */ swc1   $f8, 0x30($t0)
/* 2594 */ add.s  $f6, $f10, $f4
/* 2598 */ swc1   $f6, 0x34($t0)
.L259C:
/* 259C */ lw     $at, GOT_ro($gp)
/* 25A0 */ lw     $t6, 0xF8($sp)
/* 25A4 */ lwc1   $f8, %lo(ro_E4)($at)
/* 25A8 */ swc1   $f8, 0xD4($sp)
/* 25AC */ lwc1   $f4, 0x38($t0)
/* 25B0 */ lwc1   $f10, 0x2C($t0)
/* 25B4 */ add.s  $f6, $f10, $f4
/* 25B8 */ swc1   $f6, 0xC($t6)
/* 25BC */ lwc1   $f10, 0x3C($t0)
/* 25C0 */ lwc1   $f8, 0x30($t0)
/* 25C4 */ add.s  $f4, $f8, $f10
/* 25C8 */ swc1   $f4, 0x10($t6)
/* 25CC */ lwc1   $f8, 0x40($t0)
/* 25D0 */ lwc1   $f6, 0x34($t0)
/* 25D4 */ lw     $t5, 0xA4($sp)
/* 25D8 */ add.s  $f10, $f6, $f8
/* 25DC */ lwc1   $f6, 0xC($t0)
/* 25E0 */ lwc1   $f4, 0x14($t5)
/* 25E4 */ sub.s  $f8, $f4, $f6
/* 25E8 */ add.s  $f4, $f10, $f8
/* 25EC */ swc1   $f4, 0x14($t6)
/* 25F0 */ lb     $t9, 0x2B($t0)
/* 25F4 */ slti   $at, $t9, 0x7
/* 25F8 */ bnel   $at, $zero, .L2858
/* 25FC */ lb     $t6, 0x29($t0)
/* 2600 */ lh     $v0, 0x78($t0)
/* 2604 */ bnez   $v0, .L2640
/* 2608 */ nop
/* 260C */ lw     $t4, GOT_gDLL_screenfade($gp)
/* 2610 */ sw     $t0, 0xA8($sp)
/* 2614 */ addiu  $a0, $zero, 0x41
/* 2618 */ lw     $t4, 0x0($t4)
/* 261C */ addiu  $a1, $zero, 0x1
/* 2620 */ lw     $t7, 0x0($t4)
/* 2624 */ lw     $t9, 0x8($t7)  # gDLL_screenfade[1]
/* 2628 */ jalr   $t9
/* 262C */ nop
/* 2630 */ lw     $gp, 0x28($sp)
/* 2634 */ lw     $t0, 0xA8($sp)
/* 2638 */ lw     $t1, GOT_D_8008C958($gp)
/* 263C */ lh     $v0, 0x78($t0)
.L2640:
/* 2640 */ lw     $t2, GOT_D_8008C950($gp)
/* 2644 */ addiu  $t5, $zero, 0x4000
/* 2648 */ addiu  $t4, $zero, 0x6
/* 264C */ lbu    $t2, 0x0($t2)
/* 2650 */ addu   $t8, $v0, $t2
/* 2654 */ sh     $t8, 0x78($t0)
/* 2658 */ lh     $t3, 0x78($t0)
/* 265C */ lw     $t6, 0xF8($sp)
/* 2660 */ slti   $at, $t3, 0x42
/* 2664 */ bnel   $at, $zero, .L2858
/* 2668 */ lb     $t6, 0x29($t0)
/* 266C */ lw     $t7, GOT_gDLL_minic($gp)
/* 2670 */ sh     $t5, 0x0($t6)
/* 2674 */ sb     $t4, 0x29($t0)
/* 2678 */ lw     $t7, 0x0($t7)
/* 267C */ sw     $t0, 0xA8($sp)
/* 2680 */ or     $a0, $zero, $zero
/* 2684 */ lw     $t9, 0x0($t7)
/* 2688 */ lw     $t9, 0x20($t9)  # gDLL_minic[7]
/* 268C */ jalr   $t9
/* 2690 */ nop
/* 2694 */ lw     $gp, 0x28($sp)
/* 2698 */ or     $a0, $zero, $zero
/* 269C */ lw     $t2, GOT_gDLL_minic($gp)
/* 26A0 */ lw     $t2, 0x0($t2)
/* 26A4 */ lw     $t8, 0x0($t2)
/* 26A8 */ lw     $t9, 0x24($t8)  # gDLL_minic[8]
/* 26AC */ jalr   $t9
/* 26B0 */ nop
/* 26B4 */ lw     $gp, 0x28($sp)
/* 26B8 */ lui    $at, 0x41C8
/* 26BC */ mtc1   $at, $f14
/* 26C0 */ lw     $t3, GOT_gDLL_minic($gp)
/* 26C4 */ mtc1   $zero, $f12
/* 26C8 */ lw     $t3, 0x0($t3)
/* 26CC */ lw     $t5, 0x0($t3)
/* 26D0 */ lw     $t9, 0x28($t5)  # gDLL_minic[9]
/* 26D4 */ jalr   $t9
/* 26D8 */ nop
/* 26DC */ lw     $t0, 0xA8($sp)
/* 26E0 */ lw     $gp, 0x28($sp)
/* 26E4 */ addiu  $t4, $zero, 0x1
/* 26E8 */ lbu    $t6, 0x8A($t0)
/* 26EC */ bnez   $t6, .L26F8
/* 26F0 */ nop
/* 26F4 */ sb     $t4, 0x8A($t0)
.L26F8:
/* 26F8 */ lw     $t2, GOT_gDLL_screenfade($gp)
/* 26FC */ addiu  $t7, $zero, 0x1
/* 2700 */ sb     $t7, 0x7C($t0)
/* 2704 */ lw     $t2, 0x0($t2)
/* 2708 */ sw     $t0, 0xA8($sp)
/* 270C */ addiu  $a0, $zero, 0x19
/* 2710 */ lw     $t8, 0x0($t2)
/* 2714 */ addiu  $a1, $zero, 0x1
/* 2718 */ lw     $t9, 0xC($t8)  # gDLL_screenfade[2]
/* 271C */ jalr   $t9
/* 2720 */ nop
/* 2724 */ lw     $t3, 0xAC($sp)
/* 2728 */ lw     $t5, 0xF8($sp)
/* 272C */ lw     $t0, 0xA8($sp)
/* 2730 */ lwc1   $f6, 0x8($t3)
/* 2734 */ lw     $gp, 0x28($sp)
/* 2738 */ swc1   $f6, 0xC($t5)
/* 273C */ lwc1   $f10, 0xC($t3)
/* 2740 */ swc1   $f10, 0x10($t5)
/* 2744 */ lwc1   $f8, 0x10($t3)
/* 2748 */ swc1   $f8, 0x14($t5)
/* 274C */ lw     $a0, 0x6C($t0)
/* 2750 */ beqz   $a0, .L2780
/* 2754 */ nop
/* 2758 */ lw     $t6, GOT_gDLL_amsfx($gp)
/* 275C */ sw     $t0, 0xA8($sp)
/* 2760 */ lw     $t6, 0x0($t6)
/* 2764 */ lw     $t4, 0x0($t6)
/* 2768 */ lw     $t9, 0x1C($t4)  # gDLL_amsfx[6]
/* 276C */ jalr   $t9
/* 2770 */ nop
/* 2774 */ lw     $t0, 0xA8($sp)
/* 2778 */ lw     $gp, 0x28($sp)
/* 277C */ sw     $zero, 0x6C($t0)
.L2780:
/* 2780 */ lw     $t7, GOT_gDLL_gameplay($gp)
/* 2784 */ addiu  $a0, $zero, 0x50
/* 2788 */ addiu  $a1, $zero, 0x3
/* 278C */ lw     $t7, 0x0($t7)
/* 2790 */ or     $a2, $zero, $zero
/* 2794 */ lw     $t2, 0x0($t7)
/* 2798 */ lw     $t9, 0x50($t2)  # gDLL_gameplay[19]
/* 279C */ jalr   $t9
/* 27A0 */ nop
/* 27A4 */ lw     $gp, 0x28($sp)
/* 27A8 */ addiu  $a0, $zero, 0x50
/* 27AC */ addiu  $a1, $zero, 0x2
/* 27B0 */ lw     $t8, GOT_gDLL_gameplay($gp)
/* 27B4 */ addiu  $a2, $zero, 0x1
/* 27B8 */ lw     $t8, 0x0($t8)
/* 27BC */ lw     $t3, 0x0($t8)
/* 27C0 */ lw     $t9, 0x50($t3)  # gDLL_gameplay[19]
/* 27C4 */ jalr   $t9
/* 27C8 */ nop
/* 27CC */ lw     $gp, 0x28($sp)
/* 27D0 */ addiu  $a0, $zero, 0x50
/* 27D4 */ addiu  $a1, $zero, 0x5
/* 27D8 */ lw     $t5, GOT_gDLL_gameplay($gp)
/* 27DC */ addiu  $a2, $zero, 0x1
/* 27E0 */ lw     $t5, 0x0($t5)
/* 27E4 */ lw     $t6, 0x0($t5)
/* 27E8 */ lw     $t9, 0x50($t6)  # gDLL_gameplay[19]
/* 27EC */ jalr   $t9
/* 27F0 */ nop
/* 27F4 */ lw     $gp, 0x28($sp)
/* 27F8 */ or     $a0, $zero, $zero
/* 27FC */ lw     $a1, 0xF8($sp)
/* 2800 */ lw     $t4, GOT_gDLL_animseq($gp)
/* 2804 */ addiu  $a2, $zero, -0x1
/* 2808 */ lw     $t4, 0x0($t4)
/* 280C */ lw     $t7, 0x0($t4)
/* 2810 */ lw     $t9, 0x48($t7)  # gDLL_animseq[17]
/* 2814 */ jalr   $t9
/* 2818 */ nop
/* 281C */ lw     $gp, 0x28($sp)
/* 2820 */ addiu  $a0, $zero, 0x1
/* 2824 */ lw     $t2, GOT_gDLL_tasktext($gp)
/* 2828 */ lw     $t2, 0x0($t2)
/* 282C */ lw     $t8, 0x0($t2)
/* 2830 */ lw     $t9, 0x8($t8)  # gDLL_tasktext[1]
/* 2834 */ jalr   $t9
/* 2838 */ nop
/* 283C */ b      .L2B18
/* 2840 */ lw     $gp, 0x28($sp)
/* 2844 */ lw     $t5, 0xF8($sp)
.L2848:
/* 2848 */ addiu  $t3, $zero, 0x7
/* 284C */ lw     $t1, GOT_D_8008C958($gp)
/* 2850 */ sw     $t3, 0xDC($t5)
.L2854:
/* 2854 */ lb     $t6, 0x29($t0)
.L2858:
/* 2858 */ slti   $at, $t6, 0x2
/* 285C */ beql   $at, $zero, .L2B1C
/* 2860 */ lw     $ra, 0x2C($sp)
/* 2864 */ lwc1   $f4, 0x0($t0)
/* 2868 */ lwc1   $f6, 0x0($t1)
/* 286C */ lwc1   $f0, 0x44($t0)
/* 2870 */ lui    $at, 0x3F80
/* 2874 */ mul.s  $f10, $f4, $f6
/* 2878 */ lwc1   $f4, 0x2C($t0)
/* 287C */ mtc1   $at, $f2
/* 2880 */ lw     $at, GOT_ro($gp)
/* 2884 */ mul.s  $f8, $f10, $f0
/* 2888 */ lwc1   $f10, 0x4($t0)
/* 288C */ add.s  $f6, $f4, $f8
/* 2890 */ swc1   $f6, 0x2C($t0)
/* 2894 */ lwc1   $f4, 0x0($t1)
/* 2898 */ mul.s  $f8, $f10, $f4
/* 289C */ lwc1   $f10, 0x30($t0)
/* 28A0 */ mul.s  $f6, $f8, $f0
/* 28A4 */ lwc1   $f8, 0x8($t0)
/* 28A8 */ add.s  $f4, $f10, $f6
/* 28AC */ swc1   $f4, 0x30($t0)
/* 28B0 */ lwc1   $f10, 0x0($t1)
/* 28B4 */ mul.s  $f6, $f8, $f10
/* 28B8 */ lwc1   $f8, 0x34($t0)
/* 28BC */ mul.s  $f4, $f6, $f0
/* 28C0 */ add.s  $f10, $f8, $f4
/* 28C4 */ swc1   $f10, 0x34($t0)
/* 28C8 */ lwc1   $f6, %lo(ro_E8)($at)
/* 28CC */ add.s  $f8, $f0, $f6
/* 28D0 */ swc1   $f8, 0x44($t0)
/* 28D4 */ lwc1   $f4, 0x44($t0)
/* 28D8 */ c.lt.s $f2, $f4
/* 28DC */ nop
/* 28E0 */ bc1fl  .L28F0
/* 28E4 */ lwc1   $f14, 0x60($t0)
/* 28E8 */ swc1   $f2, 0x44($t0)
/* 28EC */ lwc1   $f14, 0x60($t0)
.L28F0:
/* 28F0 */ lwc1   $f10, 0xD8($sp)
/* 28F4 */ lwc1   $f8, 0x0($t1)
/* 28F8 */ lui    $at, 0x3D80
/* 28FC */ sub.s  $f6, $f10, $f14
/* 2900 */ mtc1   $at, $f2
/* 2904 */ lwc1   $f16, 0x64($t0)
/* 2908 */ lwc1   $f0, 0x68($t0)
/* 290C */ mul.s  $f4, $f6, $f8
/* 2910 */ lb     $t4, 0x29($t0)
/* 2914 */ mul.s  $f10, $f4, $f2
/* 2918 */ add.s  $f6, $f14, $f10
/* 291C */ swc1   $f6, 0x60($t0)
/* 2920 */ lwc1   $f8, 0xD0($sp)
/* 2924 */ lwc1   $f10, 0x0($t1)
/* 2928 */ sub.s  $f4, $f8, $f16
/* 292C */ mul.s  $f6, $f4, $f10
/* 2930 */ nop
/* 2934 */ mul.s  $f8, $f6, $f2
/* 2938 */ add.s  $f4, $f16, $f8
/* 293C */ swc1   $f4, 0x64($t0)
/* 2940 */ lwc1   $f10, 0xD4($sp)
/* 2944 */ lwc1   $f8, 0x0($t1)
/* 2948 */ sub.s  $f6, $f10, $f0
/* 294C */ mul.s  $f4, $f6, $f8
/* 2950 */ nop
/* 2954 */ mul.s  $f10, $f4, $f2
/* 2958 */ add.s  $f6, $f0, $f10
/* 295C */ bnez   $t4, .L2A30
/* 2960 */ swc1   $f6, 0x68($t0)
/* 2964 */ lw     $t7, 0xA4($sp)
/* 2968 */ lwc1   $f14, 0x60($t0)
/* 296C */ lwc1   $f8, 0x40($t0)
/* 2970 */ lh     $t2, 0x4($t7)
/* 2974 */ lwc1   $f0, 0x68($t0)
/* 2978 */ lwc1   $f16, 0x64($t0)
/* 297C */ mtc1   $t2, $f4
/* 2980 */ lui    $at, 0x3F00
/* 2984 */ cvt.s.w $f10, $f4
/* 2988 */ div.s  $f6, $f10, $f14
/* 298C */ lwc1   $f10, 0x3C($t0)
/* 2990 */ sub.s  $f4, $f8, $f6
/* 2994 */ swc1   $f4, 0x40($t0)
/* 2998 */ lw     $t8, 0xA4($sp)
/* 299C */ lwc1   $f12, 0x40($t0)
/* 29A0 */ lh     $t9, 0x2($t8)
/* 29A4 */ mtc1   $t9, $f8
/* 29A8 */ nop
/* 29AC */ cvt.s.w $f6, $f8
/* 29B0 */ div.s  $f4, $f6, $f14
/* 29B4 */ mul.s  $f6, $f12, $f0
/* 29B8 */ sub.s  $f8, $f10, $f4
/* 29BC */ swc1   $f8, 0x3C($t0)
/* 29C0 */ lwc1   $f10, 0x0($t1)
/* 29C4 */ lwc1   $f2, 0x3C($t0)
/* 29C8 */ mul.s  $f4, $f6, $f10
/* 29CC */ sub.s  $f8, $f12, $f4
/* 29D0 */ mul.s  $f6, $f2, $f0
/* 29D4 */ swc1   $f8, 0x40($t0)
/* 29D8 */ lwc1   $f10, 0x0($t1)
/* 29DC */ mul.s  $f4, $f6, $f10
/* 29E0 */ lwc1   $f6, 0x40($t0)
/* 29E4 */ neg.s  $f10, $f6
/* 29E8 */ sub.s  $f8, $f2, $f4
/* 29EC */ mul.s  $f4, $f10, $f16
/* 29F0 */ swc1   $f8, 0x3C($t0)
/* 29F4 */ lwc1   $f6, 0x3C($t0)
/* 29F8 */ trunc.w.s $f8, $f4
/* 29FC */ neg.s  $f10, $f6
/* 2A00 */ mfc1   $v1, $f8
/* 2A04 */ mul.s  $f4, $f10, $f16
/* 2A08 */ mtc1   $at, $f8
/* 2A0C */ sll    $t5, $v1, 16
/* 2A10 */ sra    $v1, $t5, 16
/* 2A14 */ mul.s  $f6, $f4, $f8
/* 2A18 */ trunc.w.s $f10, $f6
/* 2A1C */ mfc1   $a0, $f10
/* 2A20 */ nop
/* 2A24 */ sll    $t7, $a0, 16
/* 2A28 */ b      .L2A6C
/* 2A2C */ sra    $a0, $t7, 16
.L2A30:
/* 2A30 */ lwc1   $f12, 0x40($t0)
/* 2A34 */ lwc1   $f0, 0x68($t0)
/* 2A38 */ lwc1   $f8, 0x0($t1)
/* 2A3C */ lwc1   $f2, 0x3C($t0)
/* 2A40 */ mul.s  $f4, $f12, $f0
/* 2A44 */ or     $v1, $zero, $zero
/* 2A48 */ or     $a0, $zero, $zero
/* 2A4C */ mul.s  $f6, $f4, $f8
/* 2A50 */ sub.s  $f10, $f12, $f6
/* 2A54 */ mul.s  $f4, $f2, $f0
/* 2A58 */ swc1   $f10, 0x40($t0)
/* 2A5C */ lwc1   $f8, 0x0($t1)
/* 2A60 */ mul.s  $f6, $f4, $f8
/* 2A64 */ sub.s  $f10, $f2, $f6
/* 2A68 */ swc1   $f10, 0x3C($t0)
.L2A6C:
/* 2A6C */ lwc1   $f4, 0x38($t0)
/* 2A70 */ lwc1   $f8, 0x44($t0)
/* 2A74 */ lwc1   $f10, 0x2C($t0)
/* 2A78 */ lw     $t8, 0xF8($sp)
/* 2A7C */ mul.s  $f6, $f4, $f8
/* 2A80 */ lw     $t3, GOT_D_8008C950($gp)
/* 2A84 */ add.s  $f4, $f10, $f6
/* 2A88 */ swc1   $f4, 0xC($t8)
/* 2A8C */ lwc1   $f10, 0x44($t0)
/* 2A90 */ lwc1   $f8, 0x3C($t0)
/* 2A94 */ lwc1   $f4, 0x30($t0)
/* 2A98 */ mul.s  $f6, $f8, $f10
/* 2A9C */ add.s  $f8, $f4, $f6
/* 2AA0 */ swc1   $f8, 0x10($t8)
/* 2AA4 */ lwc1   $f4, 0x44($t0)
/* 2AA8 */ lwc1   $f10, 0x40($t0)
/* 2AAC */ lwc1   $f8, 0x34($t0)
/* 2AB0 */ mul.s  $f6, $f10, $f4
/* 2AB4 */ add.s  $f10, $f8, $f6
/* 2AB8 */ swc1   $f10, 0x14($t8)
/* 2ABC */ lh     $v0, 0x22($t0)
/* 2AC0 */ lbu    $t3, 0x0($t3)
/* 2AC4 */ lw     $t8, GOT_D_8008C950($gp)
/* 2AC8 */ subu   $t9, $v1, $v0
/* 2ACC */ multu  $t9, $t3
/* 2AD0 */ mflo   $t5
/* 2AD4 */ sra    $t6, $t5, 4
/* 2AD8 */ addu   $t4, $v0, $t6
/* 2ADC */ sh     $t4, 0x22($t0)
/* 2AE0 */ lw     $t7, 0xF8($sp)
/* 2AE4 */ lbu    $t8, 0x0($t8)
/* 2AE8 */ lh     $a1, 0x2($t7)
/* 2AEC */ subu   $t2, $a0, $a1
/* 2AF0 */ multu  $t2, $t8
/* 2AF4 */ mflo   $t9
/* 2AF8 */ sra    $t3, $t9, 4
/* 2AFC */ addu   $t5, $a1, $t3
/* 2B00 */ sh     $t5, 0x2($t7)
/* 2B04 */ lh     $t6, 0x22($t0)
/* 2B08 */ addiu  $t4, $t6, 0x4000
/* 2B0C */ addiu  $t2, $t4, -0x4000
/* 2B10 */ sh     $t4, 0x0($t7)
/* 2B14 */ sh     $t2, 0x4($t7)
.L2B18:
/* 2B18 */ lw     $ra, 0x2C($sp)
.L2B1C:
/* 2B1C */ addiu  $sp, $sp, 0xF8
/* 2B20 */ jr     $ra
/* 2B24 */ nop
/* 2B28 */ nop
/* 2B2C */ nop

dll_rodata
jtbl_0:
    .gpword .L844
    .gpword .L858
    .gpword .L878
    .gpword .L93C
    .gpword .L95C
    .gpword .L984
    .gpword .L9D0
    .gpword .LA00
ro_20:
    .word 0xBF666666  # -0.9f
ro_24:
    .word 0x3F666666  # 0.9f
ro_28:
    .word 0xBDCCCCCD  # -0.1f
ro_2C:
    .word 0x3DCCCCCD  # 0.1f
jtbl_30:
    .gpword .L10F0
    .gpword .L1584
    .gpword .L1D3C
    .gpword .L1D3C
    .gpword .L1D3C
    .gpword .L1D3C
    .gpword .L1D3C
    .gpword .L1D3C
    .gpword .L1D3C
ro_54:
    .word 0x441F4000  # 637f
ro_58:
    .word 0x3C23D70A  # 0.01f
jtbl_5C:
    .gpword .L1604
    .gpword .L174C
    .gpword .L1784
    .gpword .L17CC
    .gpword .L182C
    .gpword .L1874
ro_74:
    .word 0x44D48000  # 1700f
ro_78:
    .word 0x4405C000  # 535f
ro_7C:
    .word 0x4405C000  # 535f
ro_80:
    .word 0x4405C000  # 535f
ro_84:
    .word 0x4405C000  # 535f
ro_88:
    .word 0x441F4000  # 637f
ro_8C:
    .word 0x3BA3D70A  # 0.005f
jtbl_90:
    .gpword .L1B0C
    .gpword .L1B34
    .gpword .L1BB4
    .gpword .L1BE0
    .gpword .L1C08
    .gpword .L1C34
jtbl_A8:
    .gpword .L1DF8
    .gpword .L1E60
    .gpword .L1ED4
    .gpword .L1F48
    .gpword .L202C
    .gpword .L20A0
    .gpword .L20F8
ro_C4:
    .word 0x4592E000  # 4700f
ro_C8:
    .word 0x44BB8000  # 1500f
ro_CC:
    .word 0x459C4000  # 5000f
ro_D0:
    .word 0x4592E000  # 4700f
ro_D4:
    .word 0x44898000  # 1100f
ro_D8:
    .word 0x44BB8000  # 1500f
ro_DC:
    .word 0x453B8000  # 3000f
ro_E0:
    .word 0x3EE66666  # 0.45f
ro_E4:
    .word 0x3E2E147B  # 0.17f
ro_E8:
    .word 0x3B888889  # 0.00416667f
    .word 0x00000000

dll_data
data_0:
    .word 0x00000000
data_4:
    .word 0x00000000
data_8:
    .word 0x00000000
    .word 0x00000000
