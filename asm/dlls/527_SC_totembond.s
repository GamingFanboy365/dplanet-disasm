# DLL 527 (id 0x813E): SC_totembond (objects: SC_totembond)
# text 0xC50, rodata 0x0, data 0x20, bss 0x0
.include "dll.inc"

dll_header 7, 1, 1
dll_ctor   SC_totembond_ctor
dll_dtor   SC_totembond_dtor
dll_export SC_totembond_setup  # 0
dll_export SC_totembond_control  # 1
dll_export SC_totembond_update  # 2
dll_export SC_totembond_print  # 3
dll_export SC_totembond_free  # 4
dll_export SC_totembond_getModelFlags  # 5
dll_export SC_totembond_getStateSize  # 6
dll_header_end

dll_got
got_import objGetPlayer, 0x10
got_import objGetSidekick, 0x14
got_import bitTableGet, 0x18
got_import bitTableSet, 0x1C
got_import gDLL_amsfx, 0x20
got_import D_8008C958, 0x24
got_import objDrawModel, 0x28
got_import gDLL_animseq, 0x2C
got_import objNewPlacement, 0x30
got_import mathSinF, 0x34
got_import mathCosF, 0x38
got_import objSetupObject, 0x3C
got_import objHitsOff, 0x40
got_import trackGetLayer, 0x44
got_import gDLL_gameplay, 0x48
got_import gDLL_camcontrol, 0x4C
got_import objHitsOn, 0x50
got_import mathRnd, 0x54
got_import objGetList, 0x58
dll_gp_relocs
    .word SC_totembond_setup
    .word SC_totembond_control
    .word SC_totembond_print
    .word SC_totembond_free
    .word SC_totembond_seqCallback
    .word SC_totembond_spawnTargets
    .word SC_totembond_startGame
    .word SC_totembond_endGame
    .word SC_totembond_chooseTarget
    .word SC_totembond_setLevelState
dll_data_relocs
dll_got_end

dll_text

glabel SC_totembond_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel SC_totembond_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel SC_totembond_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ sw     $a1, 0x4($sp)
/* 0028 */ sw     $a2, 0x8($sp)
/* 002C */ lhu    $t6, 0x0($a0)
/* 0030 */ lw     $v0, 0xB8($a0)
/* 0034 */ lw     $t8, GOT_text($gp)
/* 0038 */ bgez   $t6, .L48
/* 003C */ sra    $t7, $t6, 14
/* 0040 */ addiu  $at, $t6, 0x3FFF
/* 0044 */ sra    $t7, $at, 14
.L48:
/* 0048 */ sh     $t7, 0x2($v0)
/* 004C */ lhu    $t9, 0xB0($a0)
/* 0050 */ addiu  $t8, $t8, %lo(SC_totembond_seqCallback)
/* 0054 */ sw     $t8, 0xBC($a0)
/* 0058 */ ori    $t0, $t9, 0x6000
/* 005C */ sh     $t0, 0xB0($a0)
/* 0060 */ jr     $ra
/* 0064 */ nop

# export 1
glabel SC_totembond_control
/* 0068 */ lui    $gp, 0x0
/* 006C */ ori    $gp, $gp, 0x0
/* 0070 */ nop
/* 0074 */ addiu  $sp, $sp, -0x48
/* 0078 */ sw     $s1, 0x2C($sp)
/* 007C */ or     $s1, $a0, $zero
/* 0080 */ sw     $ra, 0x34($sp)
/* 0084 */ sw     $gp, 0x30($sp)
/* 0088 */ sw     $s0, 0x28($sp)
/* 008C */ lw     $t9, GOT_objGetPlayer($gp)
/* 0090 */ lw     $s0, 0xB8($s1)
/* 0094 */ jalr   $t9
/* 0098 */ nop
/* 009C */ lw     $gp, 0x30($sp)
/* 00A0 */ sw     $v0, 0x40($sp)
/* 00A4 */ lw     $t9, GOT_objGetSidekick($gp)
/* 00A8 */ jalr   $t9
/* 00AC */ nop
/* 00B0 */ lbu    $v1, 0x0($s0)
/* 00B4 */ lw     $gp, 0x30($sp)
/* 00B8 */ or     $a2, $v0, $zero
/* 00BC */ andi   $t6, $v1, 0x1
/* 00C0 */ beql   $t6, $zero, .LF0
/* 00C4 */ andi   $t7, $v1, 0x2
/* 00C8 */ lw     $t9, GOT_text($gp)
/* 00CC */ or     $a0, $s1, $zero
/* 00D0 */ or     $a1, $s0, $zero
/* 00D4 */ addiu  $t9, $t9, %lo(SC_totembond_startGame)
/* 00D8 */ jalr   $t9
/* 00DC */ sw     $v0, 0x3C($sp)
/* 00E0 */ lw     $gp, 0x30($sp)
/* 00E4 */ lw     $a2, 0x3C($sp)
/* 00E8 */ lbu    $v1, 0x0($s0)
/* 00EC */ andi   $t7, $v1, 0x2
.LF0:
/* 00F0 */ beql   $t7, $zero, .L2A8
/* 00F4 */ lw     $ra, 0x34($sp)
/* 00F8 */ beql   $a2, $zero, .L124
/* 00FC */ lw     $a0, 0x40($sp)
/* 0100 */ lw     $t8, 0x68($a2)
/* 0104 */ or     $a0, $a2, $zero
/* 0108 */ lw     $a1, 0x8($s0)
/* 010C */ lw     $t9, 0x0($t8)
/* 0110 */ lw     $t9, 0x4C($t9)
/* 0114 */ jalr   $t9
/* 0118 */ nop
/* 011C */ lw     $gp, 0x30($sp)
/* 0120 */ lw     $a0, 0x40($sp)
.L124:
/* 0124 */ addiu  $a1, $s1, 0xC
/* 0128 */ or     $a2, $s1, $zero
/* 012C */ lw     $t0, 0x68($a0)
/* 0130 */ or     $a3, $zero, $zero
/* 0134 */ lw     $t1, 0x0($t0)
/* 0138 */ lw     $t9, 0x120($t1)
/* 013C */ jalr   $t9
/* 0140 */ nop
/* 0144 */ lw     $gp, 0x30($sp)
/* 0148 */ addiu  $a0, $zero, 0x64C
/* 014C */ lw     $t9, GOT_bitTableGet($gp)
/* 0150 */ jalr   $t9
/* 0154 */ nop
/* 0158 */ beqz   $v0, .L1E0
/* 015C */ lw     $gp, 0x30($sp)
/* 0160 */ lw     $t9, GOT_bitTableSet($gp)
/* 0164 */ addiu  $a0, $zero, 0x64C
/* 0168 */ or     $a1, $zero, $zero
/* 016C */ jalr   $t9
/* 0170 */ nop
/* 0174 */ lw     $gp, 0x30($sp)
/* 0178 */ or     $a0, $s1, $zero
/* 017C */ or     $a1, $s0, $zero
/* 0180 */ lw     $t9, GOT_text($gp)
/* 0184 */ addiu  $t9, $t9, %lo(SC_totembond_chooseTarget)
/* 0188 */ jalr   $t9
/* 018C */ nop
/* 0190 */ beqz   $v0, .L1A4
/* 0194 */ lw     $gp, 0x30($sp)
/* 0198 */ lbu    $t2, 0x0($s0)
/* 019C */ ori    $t3, $t2, 0x4
/* 01A0 */ sb     $t3, 0x0($s0)
.L1A4:
/* 01A4 */ lw     $t4, GOT_gDLL_amsfx($gp)
/* 01A8 */ sw     $zero, 0x10($sp)
/* 01AC */ sw     $zero, 0x14($sp)
/* 01B0 */ lw     $t4, 0x0($t4)
/* 01B4 */ sw     $zero, 0x18($sp)
/* 01B8 */ or     $a0, $s1, $zero
/* 01BC */ lw     $t5, 0x0($t4)
/* 01C0 */ addiu  $a1, $zero, 0x796
/* 01C4 */ addiu  $a2, $zero, 0x7F
/* 01C8 */ lw     $t9, 0xC($t5)  # gDLL_amsfx[2]
/* 01CC */ or     $a3, $zero, $zero
/* 01D0 */ jalr   $t9
/* 01D4 */ nop
/* 01D8 */ lw     $gp, 0x30($sp)
/* 01DC */ sw     $v0, 0x4($s0)
.L1E0:
/* 01E0 */ lh     $v1, 0x0($s1)
/* 01E4 */ lh     $t6, 0x2($s0)
/* 01E8 */ andi   $t7, $v1, 0xFFFF
/* 01EC */ bgez   $t7, .L1FC
/* 01F0 */ sra    $t8, $t7, 14
/* 01F4 */ addiu  $at, $t7, 0x3FFF
/* 01F8 */ sra    $t8, $at, 14
.L1FC:
/* 01FC */ beq    $t6, $t8, .L278
/* 0200 */ lui    $at, 0x4380
/* 0204 */ mtc1   $at, $f4
/* 0208 */ lw     $at, GOT_D_8008C958($gp)
/* 020C */ mtc1   $v1, $f10
/* 0210 */ lwc1   $f6, 0x0($at)
/* 0214 */ cvt.s.w $f16, $f10
/* 0218 */ mul.s  $f8, $f4, $f6
/* 021C */ sub.s  $f18, $f16, $f8
/* 0220 */ trunc.w.s $f4, $f18
/* 0224 */ mfc1   $t1, $f4
/* 0228 */ nop
/* 022C */ sh     $t1, 0x0($s1)
/* 0230 */ lh     $v0, 0x2($s0)
/* 0234 */ andi   $t2, $t1, 0xFFFF
/* 0238 */ bgez   $t2, .L248
/* 023C */ sra    $t3, $t2, 14
/* 0240 */ addiu  $at, $t2, 0x3FFF
/* 0244 */ sra    $t3, $at, 14
.L248:
/* 0248 */ bnel   $v0, $t3, .L27C
/* 024C */ lbu    $t7, 0x0($s0)
/* 0250 */ lw     $t5, GOT_data($gp)
/* 0254 */ sll    $t4, $v0, 1
/* 0258 */ addiu  $a1, $zero, 0x1
/* 025C */ addiu  $t5, $t5, %lo(data_0)
/* 0260 */ addu   $t9, $t4, $t5
/* 0264 */ lhu    $a0, 0x0($t9)
/* 0268 */ lw     $t9, GOT_bitTableSet($gp)
/* 026C */ jalr   $t9
/* 0270 */ nop
/* 0274 */ lw     $gp, 0x30($sp)
.L278:
/* 0278 */ lbu    $t7, 0x0($s0)
.L27C:
/* 027C */ andi   $t6, $t7, 0xC
/* 0280 */ beql   $t6, $zero, .L2A8
/* 0284 */ lw     $ra, 0x34($sp)
/* 0288 */ lw     $t9, GOT_text($gp)
/* 028C */ or     $a0, $s1, $zero
/* 0290 */ or     $a1, $s0, $zero
/* 0294 */ addiu  $t9, $t9, %lo(SC_totembond_endGame)
/* 0298 */ jalr   $t9
/* 029C */ nop
/* 02A0 */ lw     $gp, 0x30($sp)
/* 02A4 */ lw     $ra, 0x34($sp)
.L2A8:
/* 02A8 */ lw     $s0, 0x28($sp)
/* 02AC */ lw     $s1, 0x2C($sp)
/* 02B0 */ jr     $ra
/* 02B4 */ addiu  $sp, $sp, 0x48

# export 2
glabel SC_totembond_update
/* 02B8 */ sw     $a0, 0x0($sp)
/* 02BC */ jr     $ra
/* 02C0 */ nop

# export 3
glabel SC_totembond_print
/* 02C4 */ lui    $gp, 0x0
/* 02C8 */ ori    $gp, $gp, 0x0
/* 02CC */ nop
/* 02D0 */ addiu  $sp, $sp, -0x28
/* 02D4 */ sw     $ra, 0x24($sp)
/* 02D8 */ sw     $gp, 0x20($sp)
/* 02DC */ lb     $t6, 0x3F($sp)
/* 02E0 */ lw     $t7, 0x38($sp)
/* 02E4 */ lui    $at, 0x3F80
/* 02E8 */ beql   $t6, $zero, .L30C
/* 02EC */ lw     $ra, 0x24($sp)
/* 02F0 */ lw     $t9, GOT_objDrawModel($gp)
/* 02F4 */ mtc1   $at, $f18
/* 02F8 */ sw     $t7, 0x10($sp)
/* 02FC */ jalr   $t9
/* 0300 */ swc1   $f18, 0x14($sp)
/* 0304 */ lw     $gp, 0x20($sp)
/* 0308 */ lw     $ra, 0x24($sp)
.L30C:
/* 030C */ addiu  $sp, $sp, 0x28
/* 0310 */ jr     $ra
/* 0314 */ nop

# export 4
glabel SC_totembond_free
/* 0318 */ lui    $gp, 0x0
/* 031C */ ori    $gp, $gp, 0x0
/* 0320 */ nop
/* 0324 */ addiu  $sp, $sp, -0x28
/* 0328 */ sw     $ra, 0x1C($sp)
/* 032C */ sw     $gp, 0x18($sp)
/* 0330 */ sw     $a1, 0x2C($sp)
/* 0334 */ lw     $v0, 0xB8($a0)
/* 0338 */ lw     $a1, 0x4($v0)
/* 033C */ beql   $a1, $zero, .L374
/* 0340 */ lw     $ra, 0x1C($sp)
/* 0344 */ lw     $t6, GOT_gDLL_amsfx($gp)
/* 0348 */ sw     $v0, 0x24($sp)
/* 034C */ or     $a0, $a1, $zero
/* 0350 */ lw     $t6, 0x0($t6)
/* 0354 */ lw     $t7, 0x0($t6)
/* 0358 */ lw     $t9, 0x1C($t7)  # gDLL_amsfx[6]
/* 035C */ jalr   $t9
/* 0360 */ nop
/* 0364 */ lw     $v0, 0x24($sp)
/* 0368 */ lw     $gp, 0x18($sp)
/* 036C */ sw     $zero, 0x4($v0)
/* 0370 */ lw     $ra, 0x1C($sp)
.L374:
/* 0374 */ addiu  $sp, $sp, 0x28
/* 0378 */ jr     $ra
/* 037C */ nop

# export 5
glabel SC_totembond_getModelFlags
/* 0380 */ sw     $a0, 0x0($sp)
/* 0384 */ or     $v0, $zero, $zero
/* 0388 */ jr     $ra
/* 038C */ nop

# export 6
glabel SC_totembond_getStateSize
/* 0390 */ sw     $a0, 0x0($sp)
/* 0394 */ sw     $a1, 0x4($sp)
/* 0398 */ addiu  $v0, $zero, 0xC
/* 039C */ jr     $ra
/* 03A0 */ nop

# Event 1 starts the game with camera 0x56; 2 and 3 set the level state.
glabel SC_totembond_seqCallback
/* 03A4 */ lui    $gp, 0x0
/* 03A8 */ ori    $gp, $gp, 0x0
/* 03AC */ nop
/* 03B0 */ addiu  $sp, $sp, -0x40
/* 03B4 */ sw     $s2, 0x1C($sp)
/* 03B8 */ sw     $s0, 0x14($sp)
/* 03BC */ or     $s0, $a2, $zero
/* 03C0 */ or     $s2, $a0, $zero
/* 03C4 */ sw     $ra, 0x3C($sp)
/* 03C8 */ sw     $fp, 0x38($sp)
/* 03CC */ sw     $gp, 0x34($sp)
/* 03D0 */ sw     $s7, 0x30($sp)
/* 03D4 */ sw     $s6, 0x2C($sp)
/* 03D8 */ sw     $s5, 0x28($sp)
/* 03DC */ sw     $s4, 0x24($sp)
/* 03E0 */ sw     $s3, 0x20($sp)
/* 03E4 */ sw     $s1, 0x18($sp)
/* 03E8 */ sw     $a1, 0x44($sp)
/* 03EC */ sw     $a3, 0x4C($sp)
/* 03F0 */ lbu    $v1, 0x98($s0)
/* 03F4 */ lw     $s3, 0xB8($s2)
/* 03F8 */ sb     $zero, 0x62($s0)
/* 03FC */ blez   $v1, .L4DC
/* 0400 */ or     $s1, $s0, $zero
/* 0404 */ lw     $fp, GOT_gDLL_animseq($gp)
/* 0408 */ addiu  $s7, $zero, 0x7FFF
/* 040C */ addiu  $s6, $zero, 0x3
/* 0410 */ addiu  $s5, $zero, 0x2
/* 0414 */ addiu  $s4, $zero, 0x1
/* 0418 */ lbu    $v0, 0x8E($s1)
.L41C:
/* 041C */ beql   $v0, $s4, .L440
/* 0420 */ lbu    $t6, 0x0($s3)
/* 0424 */ beq    $v0, $s5, .L480
/* 0428 */ nop
/* 042C */ beq    $v0, $s6, .L4A8
/* 0430 */ nop
/* 0434 */ b      .L4CC
/* 0438 */ addu   $v0, $v1, $s0
/* 043C */ lbu    $t6, 0x0($s3)
.L440:
/* 0440 */ addiu  $a0, $zero, 0x56
/* 0444 */ or     $a1, $s4, $zero
/* 0448 */ ori    $t7, $t6, 0x1
/* 044C */ sb     $t7, 0x0($s3)
/* 0450 */ sh     $s7, 0x0($s2)
/* 0454 */ lw     $t8, 0x0($fp)
/* 0458 */ or     $a2, $zero, $zero
/* 045C */ or     $a3, $zero, $zero
/* 0460 */ lw     $t9, 0x0($t8)
/* 0464 */ lw     $t9, 0x50($t9)  # gDLL_animseq[19]
/* 0468 */ jalr   $t9
/* 046C */ nop
/* 0470 */ lbu    $v1, 0x98($s0)
/* 0474 */ lw     $gp, 0x34($sp)
/* 0478 */ b      .L4CC
/* 047C */ addu   $v0, $v1, $s0
.L480:
/* 0480 */ lw     $t9, GOT_text($gp)
/* 0484 */ or     $a0, $s2, $zero
/* 0488 */ addiu  $a1, $zero, 0x3
/* 048C */ addiu  $t9, $t9, %lo(SC_totembond_setLevelState)
/* 0490 */ jalr   $t9
/* 0494 */ nop
/* 0498 */ lbu    $v1, 0x98($s0)
/* 049C */ lw     $gp, 0x34($sp)
/* 04A0 */ b      .L4CC
/* 04A4 */ addu   $v0, $v1, $s0
.L4A8:
/* 04A8 */ lw     $t9, GOT_text($gp)
/* 04AC */ or     $a0, $s2, $zero
/* 04B0 */ addiu  $a1, $zero, 0x2
/* 04B4 */ addiu  $t9, $t9, %lo(SC_totembond_setLevelState)
/* 04B8 */ jalr   $t9
/* 04BC */ nop
/* 04C0 */ lbu    $v1, 0x98($s0)
/* 04C4 */ lw     $gp, 0x34($sp)
/* 04C8 */ addu   $v0, $v1, $s0
.L4CC:
/* 04CC */ addiu  $s1, $s1, 0x1
/* 04D0 */ sltu   $at, $s1, $v0
/* 04D4 */ bnel   $at, $zero, .L41C
/* 04D8 */ lbu    $v0, 0x8E($s1)
.L4DC:
/* 04DC */ or     $v0, $zero, $zero
/* 04E0 */ lw     $ra, 0x3C($sp)
/* 04E4 */ lw     $s0, 0x14($sp)
/* 04E8 */ lw     $s1, 0x18($sp)
/* 04EC */ lw     $s2, 0x1C($sp)
/* 04F0 */ lw     $s3, 0x20($sp)
/* 04F4 */ lw     $s4, 0x24($sp)
/* 04F8 */ lw     $s5, 0x28($sp)
/* 04FC */ lw     $s6, 0x2C($sp)
/* 0500 */ lw     $s7, 0x30($sp)
/* 0504 */ lw     $fp, 0x38($sp)
/* 0508 */ jr     $ra
/* 050C */ addiu  $sp, $sp, 0x40

# Four SC_lightfootSpe and four flames in a circle around the pole.
glabel SC_totembond_spawnTargets
/* 0510 */ lui    $gp, 0x0
/* 0514 */ ori    $gp, $gp, 0x0
/* 0518 */ nop
/* 051C */ addiu  $sp, $sp, -0x50
/* 0520 */ sdc1   $f20, 0x18($sp)
/* 0524 */ sw     $s3, 0x30($sp)
/* 0528 */ mtc1   $a2, $f20
/* 052C */ or     $s3, $a0, $zero
/* 0530 */ sw     $ra, 0x4C($sp)
/* 0534 */ sw     $fp, 0x48($sp)
/* 0538 */ sw     $gp, 0x44($sp)
/* 053C */ sw     $s7, 0x40($sp)
/* 0540 */ sw     $s6, 0x3C($sp)
/* 0544 */ sw     $s5, 0x38($sp)
/* 0548 */ sw     $s4, 0x34($sp)
/* 054C */ sw     $s2, 0x2C($sp)
/* 0550 */ sw     $s1, 0x28($sp)
/* 0554 */ sw     $s0, 0x24($sp)
/* 0558 */ sw     $a1, 0x54($sp)
/* 055C */ or     $s7, $zero, $zero
/* 0560 */ addiu  $s6, $zero, 0x1
/* 0564 */ ori    $fp, $zero, 0x8000
.L568:
/* 0568 */ lw     $t9, GOT_objNewPlacement($gp)
/* 056C */ lw     $s2, 0x4C($s3)
/* 0570 */ addiu  $a0, $zero, 0x38
/* 0574 */ jalr   $t9
/* 0578 */ addiu  $a1, $zero, 0x360
/* 057C */ lw     $gp, 0x44($sp)
/* 0580 */ lh     $t6, 0x0($s3)
/* 0584 */ sll    $s4, $s7, 14
/* 0588 */ lw     $t9, GOT_mathSinF($gp)
/* 058C */ addu   $a0, $t6, $s4
/* 0590 */ sll    $t7, $a0, 16
/* 0594 */ or     $s1, $v0, $zero
/* 0598 */ jalr   $t9
/* 059C */ sra    $a0, $t7, 16
/* 05A0 */ mul.s  $f4, $f0, $f20
/* 05A4 */ lwc1   $f6, 0xC($s3)
/* 05A8 */ lw     $gp, 0x44($sp)
/* 05AC */ add.s  $f8, $f4, $f6
/* 05B0 */ swc1   $f8, 0x8($s1)
/* 05B4 */ lwc1   $f10, 0x10($s3)
/* 05B8 */ swc1   $f10, 0xC($s1)
/* 05BC */ lh     $t9, 0x0($s3)
/* 05C0 */ addu   $a0, $t9, $s4
/* 05C4 */ lw     $t9, GOT_mathCosF($gp)
/* 05C8 */ sll    $t0, $a0, 16
/* 05CC */ sra    $a0, $t0, 16
/* 05D0 */ jalr   $t9
/* 05D4 */ nop
/* 05D8 */ mul.s  $f16, $f0, $f20
/* 05DC */ lwc1   $f18, 0x14($s3)
/* 05E0 */ lw     $gp, 0x44($sp)
/* 05E4 */ addiu  $t6, $zero, -0x1
/* 05E8 */ addiu  $t7, $zero, 0x64C
/* 05EC */ lw     $t8, GOT_data($gp)
/* 05F0 */ sll    $s5, $s6, 1
/* 05F4 */ add.s  $f4, $f16, $f18
/* 05F8 */ addiu  $t8, $t8, %lo(data_8)
/* 05FC */ lw     $t1, GOT_data($gp)
/* 0600 */ addu   $t9, $s5, $t8
/* 0604 */ swc1   $f4, 0x10($s1)
/* 0608 */ lbu    $t2, 0x4($s2)
/* 060C */ addiu  $t1, $t1, %lo(data_0)
/* 0610 */ addiu  $t8, $zero, 0x1
/* 0614 */ sb     $t2, 0x4($s1)
/* 0618 */ lbu    $t3, 0x5($s2)
/* 061C */ addu   $t2, $s5, $t1
/* 0620 */ addiu  $a0, $zero, 0x20
/* 0624 */ sb     $t3, 0x5($s1)
/* 0628 */ lbu    $t4, 0x6($s2)
/* 062C */ addiu  $a1, $zero, 0x4C2
/* 0630 */ sb     $t4, 0x6($s1)
/* 0634 */ lbu    $t5, 0x7($s2)
/* 0638 */ sh     $t6, 0x18($s1)
/* 063C */ sh     $t7, 0x1A($s1)
/* 0640 */ sb     $t5, 0x7($s1)
/* 0644 */ lhu    $t0, 0x0($t9)
/* 0648 */ sh     $t0, 0x1C($s1)
/* 064C */ lhu    $t3, 0x0($t2)
/* 0650 */ sh     $t3, 0x30($s1)
/* 0654 */ lh     $t4, 0x0($s3)
/* 0658 */ sb     $t8, 0x32($s1)
/* 065C */ addu   $t5, $t4, $s4
/* 0660 */ addu   $t6, $t5, $fp
/* 0664 */ sra    $t7, $t6, 8
/* 0668 */ sb     $t7, 0x2A($s1)
/* 066C */ lw     $t9, GOT_objNewPlacement($gp)
/* 0670 */ jalr   $t9
/* 0674 */ nop
/* 0678 */ lh     $t9, 0x0($s3)
/* 067C */ lw     $gp, 0x44($sp)
/* 0680 */ or     $s0, $v0, $zero
/* 0684 */ addu   $a0, $t9, $s4
/* 0688 */ lw     $t9, GOT_mathSinF($gp)
/* 068C */ sll    $t0, $a0, 16
/* 0690 */ sra    $a0, $t0, 16
/* 0694 */ jalr   $t9
/* 0698 */ nop
/* 069C */ mul.s  $f6, $f0, $f20
/* 06A0 */ lwc1   $f8, 0xC($s3)
/* 06A4 */ lw     $gp, 0x44($sp)
/* 06A8 */ add.s  $f10, $f6, $f8
/* 06AC */ swc1   $f10, 0x8($s0)
/* 06B0 */ lwc1   $f16, 0x10($s3)
/* 06B4 */ swc1   $f16, 0xC($s0)
/* 06B8 */ lh     $t2, 0x0($s3)
/* 06BC */ lw     $t9, GOT_mathCosF($gp)
/* 06C0 */ addu   $a0, $t2, $s4
/* 06C4 */ sll    $t3, $a0, 16
/* 06C8 */ jalr   $t9
/* 06CC */ sra    $a0, $t3, 16
/* 06D0 */ mul.s  $f18, $f0, $f20
/* 06D4 */ lwc1   $f4, 0x14($s3)
/* 06D8 */ lw     $gp, 0x44($sp)
/* 06DC */ addiu  $t9, $zero, 0x4B
/* 06E0 */ addiu  $v0, $zero, 0x7
/* 06E4 */ lw     $t0, GOT_data($gp)
/* 06E8 */ addiu  $t3, $zero, 0x5
/* 06EC */ add.s  $f6, $f18, $f4
/* 06F0 */ addiu  $t0, $t0, %lo(data_10)
/* 06F4 */ addu   $t1, $s5, $t0
/* 06F8 */ or     $a0, $s1, $zero
/* 06FC */ swc1   $f6, 0x10($s0)
/* 0700 */ lbu    $t5, 0x4($s2)
/* 0704 */ addiu  $a1, $zero, 0x5
/* 0708 */ addiu  $a2, $zero, -0x1
/* 070C */ sb     $t5, 0x4($s0)
/* 0710 */ lbu    $t6, 0x5($s2)
/* 0714 */ addiu  $a3, $zero, -0x1
/* 0718 */ sb     $t6, 0x5($s0)
/* 071C */ lbu    $t7, 0x6($s2)
/* 0720 */ sb     $t7, 0x6($s0)
/* 0724 */ lbu    $t8, 0x7($s2)
/* 0728 */ sb     $t9, 0x18($s0)
/* 072C */ sb     $zero, 0x19($s0)
/* 0730 */ sb     $t8, 0x7($s0)
/* 0734 */ lhu    $t2, 0x0($t1)
/* 0738 */ sb     $t3, 0x1C($s0)
/* 073C */ sb     $v0, 0x1D($s0)
/* 0740 */ sb     $v0, 0x1E($s0)
/* 0744 */ sh     $t2, 0x1A($s0)
/* 0748 */ lh     $t4, 0x0($s3)
/* 074C */ addu   $t5, $t4, $s4
/* 0750 */ addu   $t6, $t5, $fp
/* 0754 */ sra    $t7, $t6, 8
/* 0758 */ sb     $t7, 0x1F($s0)
/* 075C */ lw     $t9, GOT_objSetupObject($gp)
/* 0760 */ sw     $zero, 0x10($sp)
/* 0764 */ jalr   $t9
/* 0768 */ nop
/* 076C */ lw     $gp, 0x44($sp)
/* 0770 */ or     $a0, $s0, $zero
/* 0774 */ addiu  $a1, $zero, 0x5
/* 0778 */ lw     $t9, GOT_objSetupObject($gp)
/* 077C */ addiu  $a2, $zero, -0x1
/* 0780 */ addiu  $a3, $zero, -0x1
/* 0784 */ jalr   $t9
/* 0788 */ sw     $zero, 0x10($sp)
/* 078C */ addiu  $s6, $s6, 0x1
/* 0790 */ sll    $t8, $s6, 24
/* 0794 */ sra    $t9, $t8, 24
/* 0798 */ slti   $at, $t9, 0x4
/* 079C */ lw     $gp, 0x44($sp)
/* 07A0 */ bnez   $at, .L7AC
/* 07A4 */ or     $s6, $t9, $zero
/* 07A8 */ or     $s6, $zero, $zero
.L7AC:
/* 07AC */ addiu  $s7, $s7, 0x1
/* 07B0 */ sll    $t0, $s7, 24
/* 07B4 */ sra    $s7, $t0, 24
/* 07B8 */ slti   $at, $s7, 0x4
/* 07BC */ bnez   $at, .L568
/* 07C0 */ nop
/* 07C4 */ lw     $ra, 0x4C($sp)
/* 07C8 */ ldc1   $f20, 0x18($sp)
/* 07CC */ lw     $s0, 0x24($sp)
/* 07D0 */ lw     $s1, 0x28($sp)
/* 07D4 */ lw     $s2, 0x2C($sp)
/* 07D8 */ lw     $s3, 0x30($sp)
/* 07DC */ lw     $s4, 0x34($sp)
/* 07E0 */ lw     $s5, 0x38($sp)
/* 07E4 */ lw     $s6, 0x3C($sp)
/* 07E8 */ lw     $s7, 0x40($sp)
/* 07EC */ lw     $fp, 0x48($sp)
/* 07F0 */ jr     $ra
/* 07F4 */ addiu  $sp, $sp, 0x50

# Hides the pole, creates the targets, sets the restart point.
glabel SC_totembond_startGame
/* 07F8 */ lui    $gp, 0x0
/* 07FC */ ori    $gp, $gp, 0x0
/* 0800 */ nop
/* 0804 */ addiu  $sp, $sp, -0x20
/* 0808 */ sw     $s0, 0x14($sp)
/* 080C */ or     $s0, $a1, $zero
/* 0810 */ sw     $ra, 0x1C($sp)
/* 0814 */ sw     $gp, 0x18($sp)
/* 0818 */ sw     $a0, 0x20($sp)
/* 081C */ lw     $t9, GOT_objGetSidekick($gp)
/* 0820 */ jalr   $t9
/* 0824 */ nop
/* 0828 */ lw     $gp, 0x18($sp)
/* 082C */ beqz   $v0, .L860
/* 0830 */ or     $a0, $v0, $zero
/* 0834 */ lw     $t6, 0x68($v0)
/* 0838 */ lw     $t7, 0x0($t6)
/* 083C */ lw     $t9, 0x44($t7)
/* 0840 */ jalr   $t9
/* 0844 */ nop
/* 0848 */ lw     $gp, 0x18($sp)
/* 084C */ bgtz   $v0, .L868
/* 0850 */ sw     $v0, 0x8($s0)
/* 0854 */ addiu  $t8, $zero, 0x1
/* 0858 */ b      .L868
/* 085C */ sw     $t8, 0x8($s0)
.L860:
/* 0860 */ addiu  $t0, $zero, 0x1
/* 0864 */ sw     $t0, 0x8($s0)
.L868:
/* 0868 */ lw     $a0, 0x20($sp)
/* 086C */ addiu  $t1, $zero, 0x7FFF
/* 0870 */ sh     $t1, 0x0($a0)
/* 0874 */ lw     $t9, GOT_objHitsOff($gp)
/* 0878 */ jalr   $t9
/* 087C */ nop
/* 0880 */ lw     $gp, 0x18($sp)
/* 0884 */ lw     $a0, 0x20($sp)
/* 0888 */ or     $a1, $s0, $zero
/* 088C */ lw     $t9, GOT_text($gp)
/* 0890 */ lui    $a2, 0xC28C
/* 0894 */ addiu  $t9, $t9, %lo(SC_totembond_spawnTargets)
/* 0898 */ jalr   $t9
/* 089C */ nop
/* 08A0 */ lw     $gp, 0x18($sp)
/* 08A4 */ lh     $t2, 0x2($s0)
/* 08A8 */ addiu  $a1, $zero, 0x1
/* 08AC */ lw     $t4, GOT_data($gp)
/* 08B0 */ lw     $t9, GOT_bitTableSet($gp)
/* 08B4 */ sll    $t3, $t2, 1
/* 08B8 */ addiu  $t4, $t4, %lo(data_0)
/* 08BC */ addu   $t5, $t3, $t4
/* 08C0 */ jalr   $t9
/* 08C4 */ lhu    $a0, 0x0($t5)
/* 08C8 */ lw     $t6, 0x20($sp)
/* 08CC */ lw     $gp, 0x18($sp)
/* 08D0 */ addiu  $a0, $zero, 0x46E
/* 08D4 */ sb     $zero, 0x36($t6)
/* 08D8 */ lbu    $t7, 0x0($s0)
/* 08DC */ addiu  $a1, $zero, 0x83
/* 08E0 */ andi   $t8, $t7, 0xFFFE
/* 08E4 */ sb     $t8, 0x0($s0)
/* 08E8 */ ori    $t0, $t8, 0x2
/* 08EC */ sb     $t0, 0x0($s0)
/* 08F0 */ lw     $t9, GOT_bitTableSet($gp)
/* 08F4 */ jalr   $t9
/* 08F8 */ nop
/* 08FC */ lw     $gp, 0x18($sp)
/* 0900 */ lw     $t9, GOT_objGetPlayer($gp)
/* 0904 */ jalr   $t9
/* 0908 */ nop
/* 090C */ lw     $gp, 0x18($sp)
/* 0910 */ or     $s0, $v0, $zero
/* 0914 */ lw     $t9, GOT_trackGetLayer($gp)
/* 0918 */ jalr   $t9
/* 091C */ nop
/* 0920 */ lw     $gp, 0x18($sp)
/* 0924 */ addiu  $a0, $s0, 0xC
/* 0928 */ lh     $a1, 0x0($s0)
/* 092C */ lw     $t1, GOT_gDLL_gameplay($gp)
/* 0930 */ or     $a2, $v0, $zero
/* 0934 */ lw     $t1, 0x0($t1)
/* 0938 */ lw     $t2, 0x0($t1)
/* 093C */ lw     $t9, 0x24($t2)  # gDLL_gameplay[8]
/* 0940 */ jalr   $t9
/* 0944 */ nop
/* 0948 */ lw     $gp, 0x18($sp)
/* 094C */ lw     $ra, 0x1C($sp)
/* 0950 */ lw     $s0, 0x14($sp)
/* 0954 */ addiu  $sp, $sp, 0x20
/* 0958 */ jr     $ra
/* 095C */ nop

# Normal camera back; bit 0x2BC if the game was won.
glabel SC_totembond_endGame
/* 0960 */ lui    $gp, 0x0
/* 0964 */ ori    $gp, $gp, 0x0
/* 0968 */ nop
/* 096C */ addiu  $sp, $sp, -0x38
/* 0970 */ sw     $ra, 0x2C($sp)
/* 0974 */ sw     $gp, 0x28($sp)
/* 0978 */ sw     $a0, 0x38($sp)
/* 097C */ sw     $a1, 0x3C($sp)
/* 0980 */ lw     $t9, GOT_objGetPlayer($gp)
/* 0984 */ jalr   $t9
/* 0988 */ nop
/* 098C */ lw     $gp, 0x28($sp)
/* 0990 */ sw     $v0, 0x34($sp)
/* 0994 */ lw     $t6, GOT_gDLL_gameplay($gp)
/* 0998 */ lw     $t6, 0x0($t6)
/* 099C */ lw     $t7, 0x0($t6)
/* 09A0 */ lw     $t9, 0x2C($t7)  # gDLL_gameplay[10]
/* 09A4 */ jalr   $t9
/* 09A8 */ nop
/* 09AC */ lw     $gp, 0x28($sp)
/* 09B0 */ sw     $zero, 0x10($sp)
/* 09B4 */ sw     $zero, 0x14($sp)
/* 09B8 */ lw     $t8, GOT_gDLL_camcontrol($gp)
/* 09BC */ sw     $zero, 0x18($sp)
/* 09C0 */ addiu  $a0, $zero, 0x54
/* 09C4 */ lw     $t8, 0x0($t8)
/* 09C8 */ or     $a1, $zero, $zero
/* 09CC */ addiu  $a2, $zero, 0x3
/* 09D0 */ lw     $t0, 0x0($t8)
/* 09D4 */ or     $a3, $zero, $zero
/* 09D8 */ lw     $t9, 0x1C($t0)  # gDLL_camcontrol[6]
/* 09DC */ jalr   $t9
/* 09E0 */ nop
/* 09E4 */ lw     $t2, 0x38($sp)
/* 09E8 */ lw     $a0, 0x34($sp)
/* 09EC */ lw     $gp, 0x28($sp)
/* 09F0 */ addiu  $t1, $zero, 0xFF
/* 09F4 */ sb     $t1, 0x36($t2)
/* 09F8 */ lw     $t3, 0x68($a0)
/* 09FC */ or     $a1, $zero, $zero
/* 0A00 */ or     $a2, $zero, $zero
/* 0A04 */ lw     $t4, 0x0($t3)
/* 0A08 */ or     $a3, $zero, $zero
/* 0A0C */ lw     $t9, 0x120($t4)
/* 0A10 */ jalr   $t9
/* 0A14 */ nop
/* 0A18 */ lw     $gp, 0x28($sp)
/* 0A1C */ lw     $a0, 0x38($sp)
/* 0A20 */ lw     $t9, GOT_objHitsOn($gp)
/* 0A24 */ jalr   $t9
/* 0A28 */ nop
/* 0A2C */ lw     $t5, 0x3C($sp)
/* 0A30 */ lw     $gp, 0x28($sp)
/* 0A34 */ lbu    $t6, 0x0($t5)
/* 0A38 */ andi   $t7, $t6, 0x4
/* 0A3C */ beql   $t7, $zero, .LA60
/* 0A40 */ lw     $t8, 0x3C($sp)
/* 0A44 */ lw     $t9, GOT_bitTableSet($gp)
/* 0A48 */ addiu  $a0, $zero, 0x2BC
/* 0A4C */ addiu  $a1, $zero, 0x1
/* 0A50 */ jalr   $t9
/* 0A54 */ nop
/* 0A58 */ lw     $gp, 0x28($sp)
/* 0A5C */ lw     $t8, 0x3C($sp)
.LA60:
/* 0A60 */ sb     $zero, 0x0($t8)
/* 0A64 */ lw     $ra, 0x2C($sp)
/* 0A68 */ jr     $ra
/* 0A6C */ addiu  $sp, $sp, 0x38

# Random one of the targets that are left; true if none is.
glabel SC_totembond_chooseTarget
/* 0A70 */ lui    $gp, 0x0
/* 0A74 */ ori    $gp, $gp, 0x0
/* 0A78 */ nop
/* 0A7C */ addiu  $sp, $sp, -0x48
/* 0A80 */ sw     $ra, 0x2C($sp)
/* 0A84 */ sw     $gp, 0x28($sp)
/* 0A88 */ sw     $s3, 0x24($sp)
/* 0A8C */ sw     $s2, 0x20($sp)
/* 0A90 */ sw     $s1, 0x1C($sp)
/* 0A94 */ sw     $s0, 0x18($sp)
/* 0A98 */ sw     $a0, 0x48($sp)
/* 0A9C */ sw     $a1, 0x4C($sp)
/* 0AA0 */ lw     $s2, GOT_data($gp)
/* 0AA4 */ or     $s0, $zero, $zero
/* 0AA8 */ or     $s1, $zero, $zero
/* 0AAC */ addiu  $s3, $sp, 0x44
/* 0AB0 */ addiu  $s2, $s2, %lo(data_8)
.LAB4:
/* 0AB4 */ lw     $t9, GOT_bitTableGet($gp)
/* 0AB8 */ sll    $t6, $s0, 1
/* 0ABC */ addu   $t7, $s2, $t6
/* 0AC0 */ jalr   $t9
/* 0AC4 */ lhu    $a0, 0x0($t7)
/* 0AC8 */ bnez   $v0, .LAE4
/* 0ACC */ lw     $gp, 0x28($sp)
/* 0AD0 */ addu   $t8, $s3, $s1
/* 0AD4 */ addiu  $s1, $s1, 0x1
/* 0AD8 */ andi   $t9, $s1, 0xFF
/* 0ADC */ or     $s1, $t9, $zero
/* 0AE0 */ sb     $s0, 0x0($t8)
.LAE4:
/* 0AE4 */ addiu  $s0, $s0, 0x1
/* 0AE8 */ andi   $t0, $s0, 0xFF
/* 0AEC */ slti   $at, $t0, 0x4
/* 0AF0 */ bnez   $at, .LAB4
/* 0AF4 */ or     $s0, $t0, $zero
/* 0AF8 */ bnez   $s1, .LB08
/* 0AFC */ nop
/* 0B00 */ b      .LB64
/* 0B04 */ addiu  $v0, $zero, 0x1
.LB08:
/* 0B08 */ lw     $t9, GOT_mathRnd($gp)
/* 0B0C */ or     $a0, $zero, $zero
/* 0B10 */ addiu  $a1, $s1, -0x1
/* 0B14 */ jalr   $t9
/* 0B18 */ nop
/* 0B1C */ lw     $t2, 0x4C($sp)
/* 0B20 */ addu   $t1, $s3, $v0
/* 0B24 */ lbu    $s0, 0x0($t1)
/* 0B28 */ lh     $a2, 0x2($t2)
/* 0B2C */ lw     $gp, 0x28($sp)
/* 0B30 */ bne    $s0, $a2, .LB58
/* 0B34 */ sll    $t3, $a2, 1
/* 0B38 */ lw     $t4, GOT_data($gp)
/* 0B3C */ lw     $t9, GOT_bitTableSet($gp)
/* 0B40 */ addiu  $a1, $zero, 0x1
/* 0B44 */ addiu  $t4, $t4, %lo(data_0)
/* 0B48 */ addu   $t5, $t3, $t4
/* 0B4C */ jalr   $t9
/* 0B50 */ lhu    $a0, 0x0($t5)
/* 0B54 */ lw     $gp, 0x28($sp)
.LB58:
/* 0B58 */ lw     $t6, 0x4C($sp)
/* 0B5C */ or     $v0, $zero, $zero
/* 0B60 */ sh     $s0, 0x2($t6)
.LB64:
/* 0B64 */ lw     $ra, 0x2C($sp)
/* 0B68 */ lw     $s0, 0x18($sp)
/* 0B6C */ lw     $s1, 0x1C($sp)
/* 0B70 */ lw     $s2, 0x20($sp)
/* 0B74 */ lw     $s3, 0x24($sp)
/* 0B78 */ jr     $ra
/* 0B7C */ addiu  $sp, $sp, 0x48

# Finds SC_levelcontrol and passes the state to its export 7.
glabel SC_totembond_setLevelState
/* 0B80 */ lui    $gp, 0x0
/* 0B84 */ ori    $gp, $gp, 0x0
/* 0B88 */ nop
/* 0B8C */ addiu  $sp, $sp, -0x38
/* 0B90 */ sw     $ra, 0x1C($sp)
/* 0B94 */ sw     $gp, 0x18($sp)
/* 0B98 */ sw     $a1, 0x3C($sp)
/* 0B9C */ or     $a3, $a0, $zero
/* 0BA0 */ lw     $t9, GOT_objGetList($gp)
/* 0BA4 */ addiu  $a0, $sp, 0x30
/* 0BA8 */ addiu  $a1, $sp, 0x2C
/* 0BAC */ jalr   $t9
/* 0BB0 */ sw     $a3, 0x38($sp)
/* 0BB4 */ lw     $a0, 0x30($sp)
/* 0BB8 */ lw     $t6, 0x2C($sp)
/* 0BBC */ lw     $gp, 0x18($sp)
/* 0BC0 */ lw     $a3, 0x38($sp)
/* 0BC4 */ slt    $at, $a0, $t6
/* 0BC8 */ beqz   $at, .LC38
/* 0BCC */ or     $t0, $v0, $zero
/* 0BD0 */ sll    $a2, $a0, 2
/* 0BD4 */ addu   $v1, $v0, $a2
/* 0BD8 */ addiu  $a1, $zero, 0x282
.LBDC:
/* 0BDC */ lw     $a0, 0x0($v1)
/* 0BE0 */ addiu  $v1, $v1, 0x4
/* 0BE4 */ beql   $a3, $a0, .LC20
/* 0BE8 */ lw     $a0, 0x30($sp)
/* 0BEC */ lh     $t7, 0x46($a0)
/* 0BF0 */ bne    $a1, $t7, .LC1C
/* 0BF4 */ addu   $t8, $t0, $a2
/* 0BF8 */ lw     $a0, 0x0($t8)
/* 0BFC */ lbu    $a1, 0x3F($sp)
/* 0C00 */ lw     $t9, 0x68($a0)
/* 0C04 */ lw     $t1, 0x0($t9)
/* 0C08 */ lw     $t9, 0x20($t1)
/* 0C0C */ jalr   $t9
/* 0C10 */ nop
/* 0C14 */ b      .LC38
/* 0C18 */ lw     $gp, 0x18($sp)
.LC1C:
/* 0C1C */ lw     $a0, 0x30($sp)
.LC20:
/* 0C20 */ lw     $t2, 0x2C($sp)
/* 0C24 */ addiu  $a2, $a2, 0x4
/* 0C28 */ addiu  $a0, $a0, 0x1
/* 0C2C */ slt    $at, $a0, $t2
/* 0C30 */ bnez   $at, .LBDC
/* 0C34 */ sw     $a0, 0x30($sp)
.LC38:
/* 0C38 */ lw     $ra, 0x1C($sp)
/* 0C3C */ addiu  $sp, $sp, 0x38
/* 0C40 */ jr     $ra
/* 0C44 */ nop
/* 0C48 */ nop
/* 0C4C */ nop

dll_data
data_0:
    .word 0x064D064E
    .word 0x064F0650
data_8:
    .word 0x07680769
    .word 0x076A076B
data_10:
    .word 0x00840085
    .word 0x00860087
    .word 0x00000000
    .word 0x00000000
