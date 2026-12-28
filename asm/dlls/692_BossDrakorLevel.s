# DLL 692 (id 0x81E3): BossDrakorLevel (objects: BossDrakorLevel)
# text 0x1050, rodata 0x10, data 0x30, bss 0x0
.include "dll.inc"

dll_header 8, 1, 1
dll_ctor   BossDrakorLevel_ctor
dll_dtor   BossDrakorLevel_dtor
dll_export BossDrakorLevel_setup  # 0
dll_export BossDrakorLevel_control  # 1
dll_export BossDrakorLevel_update  # 2
dll_export BossDrakorLevel_print  # 3
dll_export BossDrakorLevel_free  # 4
dll_export BossDrakorLevel_getModelFlags  # 5
dll_export BossDrakorLevel_getStateSize  # 6
dll_export BossDrakorLevel_setDiamondFree  # 7
dll_header_end

dll_got
got_import bitTableSet, 0x10
got_import gDLL_camcontrol, 0x14
got_import D_8008C958, 0x18
got_import objDrawModel, 0x1C
got_func   BossDrakorLevel_control, 0x20
got_import vec3fRotate, 0x24
got_import objNewPlacement, 0x28
got_import objSetupObject, 0x2C
got_import vec3fCross, 0x30
got_import sqrtf, 0x34
got_import objSetHitRadius, 0x38
got_import objHitsOn, 0x3C
got_import objGetList, 0x40
got_import objGetPlayer, 0x44
got_import envFxActionStart, 0x48
got_import mathRnd, 0x4C
dll_gp_relocs
    .word BossDrakorLevel_setup
    .word BossDrakorLevel_control
    .word BossDrakorLevel_print
    .word BossDrakorLevel_setDiamondFree
    .word BossDrakorLevel_seqCallback
    .word BossDrakorLevel_createNebula
    .word BossDrakorLevel_createAsteroid
    .word BossDrakorLevel_findParts
    .word BossDrakorLevel_createParts
    .word BossDrakorLevel_showNebulae
    .word BossDrakorLevel_moveParts
dll_data_relocs
dll_got_end

dll_text

glabel BossDrakorLevel_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel BossDrakorLevel_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel BossDrakorLevel_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x20
/* 0028 */ sw     $a2, 0x28($sp)
/* 002C */ or     $a2, $a0, $zero
/* 0030 */ sw     $ra, 0x1C($sp)
/* 0034 */ sw     $gp, 0x18($sp)
/* 0038 */ sw     $a0, 0x20($sp)
/* 003C */ sw     $a1, 0x24($sp)
/* 0040 */ lw     $v0, 0xB8($a2)
/* 0044 */ addiu  $t6, $zero, 0x2D
/* 0048 */ lw     $t7, GOT_text($gp)
/* 004C */ sh     $t6, 0x0($v0)
/* 0050 */ lhu    $t8, 0xB0($a2)
/* 0054 */ addiu  $t7, $t7, %lo(BossDrakorLevel_seqCallback)
/* 0058 */ sw     $t7, 0xBC($a2)
/* 005C */ ori    $t9, $t8, 0x6000
/* 0060 */ sh     $t9, 0xB0($a2)
/* 0064 */ lw     $t0, 0x8($v0)
/* 0068 */ addiu  $a0, $zero, 0x7AC
/* 006C */ addiu  $a1, $zero, 0x1
/* 0070 */ ori    $t1, $t0, 0x8
/* 0074 */ sw     $t1, 0x8($v0)
/* 0078 */ lw     $t9, GOT_bitTableSet($gp)
/* 007C */ jalr   $t9
/* 0080 */ nop
/* 0084 */ lw     $gp, 0x18($sp)
/* 0088 */ lw     $ra, 0x1C($sp)
/* 008C */ addiu  $sp, $sp, 0x20
/* 0090 */ jr     $ra
/* 0094 */ nop

# export 1
glabel BossDrakorLevel_control
/* 0098 */ lui    $gp, 0x0
/* 009C */ ori    $gp, $gp, 0x0
/* 00A0 */ nop
/* 00A4 */ addiu  $sp, $sp, -0x28
/* 00A8 */ sw     $s0, 0x18($sp)
/* 00AC */ or     $s0, $a0, $zero
/* 00B0 */ sw     $ra, 0x24($sp)
/* 00B4 */ sw     $gp, 0x20($sp)
/* 00B8 */ sw     $s1, 0x1C($sp)
/* 00BC */ lw     $s1, 0xB8($s0)
/* 00C0 */ lw     $v0, 0x8($s1)
/* 00C4 */ andi   $t6, $v0, 0x10
/* 00C8 */ bnez   $t6, .L140
/* 00CC */ andi   $t7, $v0, 0x20
/* 00D0 */ bnez   $t7, .L140
/* 00D4 */ nop
/* 00D8 */ lw     $t8, GOT_gDLL_camcontrol($gp)
/* 00DC */ lw     $t8, 0x0($t8)
/* 00E0 */ lw     $t9, 0x0($t8)
/* 00E4 */ lw     $t9, 0x10($t9)  # gDLL_camcontrol[3]
/* 00E8 */ jalr   $t9
/* 00EC */ nop
/* 00F0 */ addiu  $at, $zero, 0x66
/* 00F4 */ beq    $v0, $at, .L140
/* 00F8 */ lw     $gp, 0x20($sp)
/* 00FC */ addiu  $at, $zero, 0x64
/* 0100 */ beq    $v0, $at, .L140
/* 0104 */ nop
/* 0108 */ lw     $a0, 0xC($s1)
/* 010C */ beqz   $a0, .L140
/* 0110 */ nop
/* 0114 */ lw     $t0, 0x68($a0)
/* 0118 */ lw     $t1, 0x0($t0)
/* 011C */ lw     $t9, 0xBC($t1)
/* 0120 */ jalr   $t9
/* 0124 */ nop
/* 0128 */ beqz   $v0, .L140
/* 012C */ lw     $gp, 0x20($sp)
/* 0130 */ lw     $t2, 0x8($s1)
/* 0134 */ addiu  $at, $zero, -0x9
/* 0138 */ and    $t3, $t2, $at
/* 013C */ sw     $t3, 0x8($s1)
.L140:
/* 0140 */ lw     $t9, GOT_text($gp)
/* 0144 */ or     $a0, $s0, $zero
/* 0148 */ addiu  $t9, $t9, %lo(BossDrakorLevel_createParts)
/* 014C */ jalr   $t9
/* 0150 */ nop
/* 0154 */ lw     $gp, 0x20($sp)
/* 0158 */ or     $a0, $s0, $zero
/* 015C */ lw     $t9, GOT_text($gp)
/* 0160 */ addiu  $t9, $t9, %lo(BossDrakorLevel_findParts)
/* 0164 */ jalr   $t9
/* 0168 */ nop
/* 016C */ lw     $gp, 0x20($sp)
/* 0170 */ or     $a0, $s0, $zero
/* 0174 */ lw     $t9, GOT_text($gp)
/* 0178 */ addiu  $t9, $t9, %lo(BossDrakorLevel_showNebulae)
/* 017C */ jalr   $t9
/* 0180 */ nop
/* 0184 */ lw     $gp, 0x20($sp)
/* 0188 */ or     $a0, $s0, $zero
/* 018C */ lw     $t9, GOT_text($gp)
/* 0190 */ addiu  $t9, $t9, %lo(BossDrakorLevel_moveParts)
/* 0194 */ jalr   $t9
/* 0198 */ nop
/* 019C */ lh     $t4, 0x0($s1)
/* 01A0 */ lw     $gp, 0x20($sp)
/* 01A4 */ lh     $t5, 0x0($s0)
/* 01A8 */ mtc1   $t4, $f4
/* 01AC */ lw     $v0, GOT_D_8008C958($gp)
/* 01B0 */ mtc1   $t5, $f16
/* 01B4 */ cvt.s.w $f6, $f4
/* 01B8 */ lwc1   $f8, 0x0($v0)
/* 01BC */ lh     $t0, 0x2($s0)
/* 01C0 */ lh     $t3, 0x4($s0)
/* 01C4 */ addiu  $at, $zero, -0x11
/* 01C8 */ cvt.s.w $f18, $f16
/* 01CC */ mul.s  $f10, $f6, $f8
/* 01D0 */ add.s  $f4, $f18, $f10
/* 01D4 */ trunc.w.s $f6, $f4
/* 01D8 */ mtc1   $t0, $f4
/* 01DC */ mfc1   $t7, $f6
/* 01E0 */ cvt.s.w $f6, $f4
/* 01E4 */ sh     $t7, 0x0($s0)
/* 01E8 */ lh     $t8, 0x2($s1)
/* 01EC */ lwc1   $f18, 0x0($v0)
/* 01F0 */ mtc1   $t8, $f8
/* 01F4 */ nop
/* 01F8 */ cvt.s.w $f16, $f8
/* 01FC */ mul.s  $f10, $f16, $f18
/* 0200 */ add.s  $f8, $f6, $f10
/* 0204 */ trunc.w.s $f16, $f8
/* 0208 */ mtc1   $t3, $f8
/* 020C */ mfc1   $t9, $f16
/* 0210 */ cvt.s.w $f16, $f8
/* 0214 */ sh     $t9, 0x2($s0)
/* 0218 */ lh     $t2, 0x4($s1)
/* 021C */ lwc1   $f6, 0x0($v0)
/* 0220 */ mtc1   $t2, $f18
/* 0224 */ nop
/* 0228 */ cvt.s.w $f4, $f18
/* 022C */ mul.s  $f10, $f4, $f6
/* 0230 */ add.s  $f18, $f16, $f10
/* 0234 */ trunc.w.s $f4, $f18
/* 0238 */ mfc1   $t5, $f4
/* 023C */ nop
/* 0240 */ sh     $t5, 0x4($s0)
/* 0244 */ lw     $t6, 0x8($s1)
/* 0248 */ and    $t7, $t6, $at
/* 024C */ sw     $t7, 0x8($s1)
/* 0250 */ lw     $ra, 0x24($sp)
/* 0254 */ lw     $s0, 0x18($sp)
/* 0258 */ lw     $s1, 0x1C($sp)
/* 025C */ jr     $ra
/* 0260 */ addiu  $sp, $sp, 0x28

# export 2
glabel BossDrakorLevel_update
/* 0264 */ sw     $a0, 0x0($sp)
/* 0268 */ jr     $ra
/* 026C */ nop

# export 3
glabel BossDrakorLevel_print
/* 0270 */ lui    $gp, 0x0
/* 0274 */ ori    $gp, $gp, 0x0
/* 0278 */ nop
/* 027C */ addiu  $sp, $sp, -0x28
/* 0280 */ sw     $ra, 0x24($sp)
/* 0284 */ sw     $gp, 0x20($sp)
/* 0288 */ lb     $t6, 0x3F($sp)
/* 028C */ lw     $t7, 0x38($sp)
/* 0290 */ lui    $at, 0x3F80
/* 0294 */ beql   $t6, $zero, .L2B8
/* 0298 */ lw     $ra, 0x24($sp)
/* 029C */ lw     $t9, GOT_objDrawModel($gp)
/* 02A0 */ mtc1   $at, $f18
/* 02A4 */ sw     $t7, 0x10($sp)
/* 02A8 */ jalr   $t9
/* 02AC */ swc1   $f18, 0x14($sp)
/* 02B0 */ lw     $gp, 0x20($sp)
/* 02B4 */ lw     $ra, 0x24($sp)
.L2B8:
/* 02B8 */ addiu  $sp, $sp, 0x28
/* 02BC */ jr     $ra
/* 02C0 */ nop

# export 4
glabel BossDrakorLevel_free
/* 02C4 */ sw     $a0, 0x0($sp)
/* 02C8 */ sw     $a1, 0x4($sp)
/* 02CC */ jr     $ra
/* 02D0 */ nop

# export 5
glabel BossDrakorLevel_getModelFlags
/* 02D4 */ sw     $a0, 0x0($sp)
/* 02D8 */ or     $v0, $zero, $zero
/* 02DC */ jr     $ra
/* 02E0 */ nop

# export 6
glabel BossDrakorLevel_getStateSize
/* 02E4 */ sw     $a0, 0x0($sp)
/* 02E8 */ sw     $a1, 0x4($sp)
/* 02EC */ addiu  $v0, $zero, 0x40
/* 02F0 */ jr     $ra
/* 02F4 */ nop

# export 7; 1: bit 0x7C6, flag 0x20, the BossDrakorDiamo no longer follows Drakor; 0: bit 0x7C5
# export 7
glabel BossDrakorLevel_setDiamondFree
/* 02F8 */ lui    $gp, 0x0
/* 02FC */ ori    $gp, $gp, 0x0
/* 0300 */ nop
/* 0304 */ addiu  $sp, $sp, -0x28
/* 0308 */ sw     $a1, 0x2C($sp)
/* 030C */ andi   $t6, $a1, 0xFF
/* 0310 */ or     $a1, $t6, $zero
/* 0314 */ sw     $ra, 0x1C($sp)
/* 0318 */ sw     $gp, 0x18($sp)
/* 031C */ lw     $v0, 0xB8($a0)
/* 0320 */ lw     $t7, 0x18($v0)
/* 0324 */ beql   $t7, $zero, .L390
/* 0328 */ lw     $ra, 0x1C($sp)
/* 032C */ beqz   $a1, .L360
/* 0330 */ nop
/* 0334 */ lw     $t9, GOT_bitTableSet($gp)
/* 0338 */ addiu  $a0, $zero, 0x7C6
/* 033C */ addiu  $a1, $zero, 0x1
/* 0340 */ jalr   $t9
/* 0344 */ sw     $v0, 0x24($sp)
/* 0348 */ lw     $v0, 0x24($sp)
/* 034C */ lw     $gp, 0x18($sp)
/* 0350 */ lw     $t8, 0x8($v0)
/* 0354 */ ori    $t9, $t8, 0x20
/* 0358 */ b      .L38C
/* 035C */ sw     $t9, 0x8($v0)
.L360:
/* 0360 */ lw     $t9, GOT_bitTableSet($gp)
/* 0364 */ addiu  $a0, $zero, 0x7C5
/* 0368 */ addiu  $a1, $zero, 0x1
/* 036C */ jalr   $t9
/* 0370 */ sw     $v0, 0x24($sp)
/* 0374 */ lw     $v0, 0x24($sp)
/* 0378 */ addiu  $at, $zero, -0x21
/* 037C */ lw     $gp, 0x18($sp)
/* 0380 */ lw     $t0, 0x8($v0)
/* 0384 */ and    $t1, $t0, $at
/* 0388 */ sw     $t1, 0x8($v0)
.L38C:
/* 038C */ lw     $ra, 0x1C($sp)
.L390:
/* 0390 */ addiu  $sp, $sp, 0x28
/* 0394 */ jr     $ra
/* 0398 */ nop

# sequence callback; events 2 and 3 fade the galaxy in and out with its export 7
glabel BossDrakorLevel_seqCallback
/* 039C */ lui    $gp, 0x0
/* 03A0 */ ori    $gp, $gp, 0x0
/* 03A4 */ nop
/* 03A8 */ addiu  $sp, $sp, -0x30
/* 03AC */ sw     $s1, 0x18($sp)
/* 03B0 */ or     $s1, $a2, $zero
/* 03B4 */ sw     $ra, 0x2C($sp)
/* 03B8 */ sw     $gp, 0x28($sp)
/* 03BC */ sw     $s4, 0x24($sp)
/* 03C0 */ sw     $s3, 0x20($sp)
/* 03C4 */ sw     $s2, 0x1C($sp)
/* 03C8 */ sw     $s0, 0x14($sp)
/* 03CC */ sw     $a1, 0x34($sp)
/* 03D0 */ sw     $a3, 0x3C($sp)
/* 03D4 */ lw     $s2, 0xB8($a0)
/* 03D8 */ lw     $t6, 0x8($s2)
/* 03DC */ ori    $t7, $t6, 0x10
/* 03E0 */ sw     $t7, 0x8($s2)
/* 03E4 */ lw     $t9, GOT_BossDrakorLevel_control($gp)
/* 03E8 */ jalr   $t9
/* 03EC */ nop
/* 03F0 */ lbu    $v1, 0x98($s1)
/* 03F4 */ lw     $gp, 0x28($sp)
/* 03F8 */ or     $s0, $zero, $zero
/* 03FC */ blez   $v1, .L488
/* 0400 */ addiu  $s4, $zero, 0x3
/* 0404 */ addiu  $s3, $zero, 0x2
.L408:
/* 0408 */ addu   $t8, $s1, $s0
/* 040C */ lbu    $v0, 0x8E($t8)
/* 0410 */ beql   $v0, $s3, .L42C
/* 0414 */ lw     $a0, 0x18($s2)
/* 0418 */ beql   $v0, $s4, .L454
/* 041C */ lw     $a0, 0x18($s2)
/* 0420 */ b      .L478
/* 0424 */ addiu  $s0, $s0, 0x1
/* 0428 */ lw     $a0, 0x18($s2)
.L42C:
/* 042C */ addiu  $a1, $zero, 0x4
/* 0430 */ lw     $t9, 0x68($a0)
/* 0434 */ lw     $t0, 0x0($t9)
/* 0438 */ lw     $t9, 0x20($t0)
/* 043C */ jalr   $t9
/* 0440 */ nop
/* 0444 */ lw     $gp, 0x28($sp)
/* 0448 */ b      .L474
/* 044C */ lbu    $v1, 0x98($s1)
/* 0450 */ lw     $a0, 0x18($s2)
.L454:
/* 0454 */ addiu  $a1, $zero, 0x1
/* 0458 */ lw     $t1, 0x68($a0)
/* 045C */ lw     $t2, 0x0($t1)
/* 0460 */ lw     $t9, 0x20($t2)
/* 0464 */ jalr   $t9
/* 0468 */ nop
/* 046C */ lw     $gp, 0x28($sp)
/* 0470 */ lbu    $v1, 0x98($s1)
.L474:
/* 0474 */ addiu  $s0, $s0, 0x1
.L478:
/* 0478 */ andi   $t3, $s0, 0xFF
/* 047C */ slt    $at, $t3, $v1
/* 0480 */ bnez   $at, .L408
/* 0484 */ or     $s0, $t3, $zero
.L488:
/* 0488 */ or     $v0, $zero, $zero
/* 048C */ lw     $ra, 0x2C($sp)
/* 0490 */ lw     $s0, 0x14($sp)
/* 0494 */ lw     $s1, 0x18($sp)
/* 0498 */ lw     $s2, 0x1C($sp)
/* 049C */ lw     $s3, 0x20($sp)
/* 04A0 */ lw     $s4, 0x24($sp)
/* 04A4 */ jr     $ra
/* 04A8 */ addiu  $sp, $sp, 0x30

# creates BossDrakorNebul (0x364) at a distance in a direction, with size and model
glabel BossDrakorLevel_createNebula
/* 04AC */ lui    $gp, 0x0
/* 04B0 */ ori    $gp, $gp, 0x0
/* 04B4 */ nop
/* 04B8 */ addiu  $sp, $sp, -0x48
/* 04BC */ sw     $a3, 0x54($sp)
/* 04C0 */ sll    $t6, $a3, 16
/* 04C4 */ mtc1   $a2, $f12
/* 04C8 */ mtc1   $zero, $f0
/* 04CC */ sra    $a3, $t6, 16
/* 04D0 */ sw     $ra, 0x24($sp)
/* 04D4 */ sw     $gp, 0x20($sp)
/* 04D8 */ sw     $a0, 0x48($sp)
/* 04DC */ sw     $a1, 0x4C($sp)
/* 04E0 */ lh     $t9, 0x5A($sp)
/* 04E4 */ lh     $t8, 0x5E($sp)
/* 04E8 */ swc1   $f0, 0x34($sp)
/* 04EC */ sh     $t9, 0x2E($sp)
/* 04F0 */ lw     $t9, GOT_vec3fRotate($gp)
/* 04F4 */ swc1   $f0, 0x38($sp)
/* 04F8 */ swc1   $f12, 0x3C($sp)
/* 04FC */ sh     $a3, 0x30($sp)
/* 0500 */ addiu  $a0, $sp, 0x2C
/* 0504 */ addiu  $a1, $sp, 0x34
/* 0508 */ jalr   $t9
/* 050C */ sh     $t8, 0x2C($sp)
/* 0510 */ lw     $gp, 0x20($sp)
/* 0514 */ addiu  $a0, $zero, 0x24
/* 0518 */ addiu  $a1, $zero, 0x364
/* 051C */ lw     $t9, GOT_objNewPlacement($gp)
/* 0520 */ jalr   $t9
/* 0524 */ nop
/* 0528 */ lw     $t0, 0x48($sp)
/* 052C */ lwc1   $f4, 0x34($sp)
/* 0530 */ lw     $gp, 0x20($sp)
/* 0534 */ lwc1   $f6, 0xC($t0)
/* 0538 */ addiu  $v1, $zero, 0x7F
/* 053C */ addiu  $t1, $zero, 0x2
/* 0540 */ add.s  $f8, $f4, $f6
/* 0544 */ addiu  $t2, $zero, 0x1
/* 0548 */ or     $a0, $v0, $zero
/* 054C */ addiu  $a1, $zero, 0x5
/* 0550 */ swc1   $f8, 0x8($v0)
/* 0554 */ lwc1   $f10, 0x38($sp)
/* 0558 */ lwc1   $f16, 0x10($t0)
/* 055C */ addiu  $a2, $zero, -0x1
/* 0560 */ addiu  $a3, $zero, -0x1
/* 0564 */ add.s  $f18, $f10, $f16
/* 0568 */ swc1   $f18, 0xC($v0)
/* 056C */ lwc1   $f4, 0x3C($sp)
/* 0570 */ lwc1   $f6, 0x14($t0)
/* 0574 */ sb     $t1, 0x4($v0)
/* 0578 */ sb     $t2, 0x5($v0)
/* 057C */ add.s  $f8, $f4, $f6
/* 0580 */ sb     $v1, 0x6($v0)
/* 0584 */ sb     $v1, 0x7($v0)
/* 0588 */ swc1   $f8, 0x10($v0)
/* 058C */ lw     $t9, GOT_objSetupObject($gp)
/* 0590 */ sw     $zero, 0x10($sp)
/* 0594 */ jalr   $t9
/* 0598 */ nop
/* 059C */ lw     $gp, 0x20($sp)
/* 05A0 */ beqz   $v0, .L5EC
/* 05A4 */ or     $v1, $v0, $zero
/* 05A8 */ lh     $t3, 0x2C($sp)
/* 05AC */ lwc1   $f0, 0x4C($sp)
/* 05B0 */ lui    $at, 0x3F80
/* 05B4 */ mtc1   $at, $f16
/* 05B8 */ sh     $t3, 0x0($v0)
/* 05BC */ lh     $t4, 0x2E($sp)
/* 05C0 */ sub.s  $f18, $f0, $f16
/* 05C4 */ lwc1   $f10, 0xA8($v0)
/* 05C8 */ addiu  $t5, $t4, -0x4000
/* 05CC */ sh     $t5, 0x2($v0)
/* 05D0 */ mul.s  $f4, $f10, $f18
/* 05D4 */ lh     $t6, 0x30($sp)
/* 05D8 */ swc1   $f0, 0x8($v0)
/* 05DC */ sh     $t6, 0x4($v0)
/* 05E0 */ lbu    $t7, 0x63($sp)
/* 05E4 */ swc1   $f4, 0xA8($v0)
/* 05E8 */ sb     $t7, 0xAD($v0)
.L5EC:
/* 05EC */ or     $v0, $v1, $zero
/* 05F0 */ lw     $ra, 0x24($sp)
/* 05F4 */ addiu  $sp, $sp, 0x48
/* 05F8 */ jr     $ra
/* 05FC */ nop

# creates BossDrakorAster (0x4DB) at a distance with a sideways direction of flight and a hit radius
glabel BossDrakorLevel_createAsteroid
/* 0600 */ lui    $gp, 0x0
/* 0604 */ ori    $gp, $gp, 0x0
/* 0608 */ nop
/* 060C */ addiu  $sp, $sp, -0x70
/* 0610 */ sw     $s1, 0x24($sp)
/* 0614 */ sw     $a2, 0x78($sp)
/* 0618 */ sw     $a3, 0x7C($sp)
/* 061C */ sll    $t6, $a2, 16
/* 0620 */ sll    $t8, $a3, 16
/* 0624 */ mtc1   $a1, $f12
/* 0628 */ mtc1   $zero, $f0
/* 062C */ sra    $a3, $t8, 16
/* 0630 */ sra    $a2, $t6, 16
/* 0634 */ or     $s1, $a0, $zero
/* 0638 */ sw     $ra, 0x2C($sp)
/* 063C */ sw     $gp, 0x28($sp)
/* 0640 */ sw     $s0, 0x20($sp)
/* 0644 */ lw     $t1, GOT_data($gp)
/* 0648 */ addiu  $t0, $sp, 0x3C
/* 064C */ addiu  $a0, $sp, 0x54
/* 0650 */ addiu  $t1, $t1, %lo(data_1C)
/* 0654 */ lw     $at, 0x0($t1)
/* 0658 */ lw     $t4, 0x4($t1)
/* 065C */ addiu  $a1, $sp, 0x5C
/* 0660 */ sw     $at, 0x0($t0)
/* 0664 */ lw     $at, 0x8($t1)
/* 0668 */ sw     $t4, 0x4($t0)
/* 066C */ sw     $at, 0x8($t0)
/* 0670 */ lw     $t9, GOT_vec3fRotate($gp)
/* 0674 */ lh     $t5, 0x82($sp)
/* 0678 */ swc1   $f0, 0x5C($sp)
/* 067C */ swc1   $f0, 0x60($sp)
/* 0680 */ swc1   $f12, 0x64($sp)
/* 0684 */ sh     $a3, 0x56($sp)
/* 0688 */ sh     $a2, 0x58($sp)
/* 068C */ jalr   $t9
/* 0690 */ sh     $t5, 0x54($sp)
/* 0694 */ lw     $gp, 0x28($sp)
/* 0698 */ addiu  $a0, $zero, 0x24
/* 069C */ addiu  $a1, $zero, 0x4DB
/* 06A0 */ lw     $t9, GOT_objNewPlacement($gp)
/* 06A4 */ jalr   $t9
/* 06A8 */ nop
/* 06AC */ lwc1   $f4, 0x5C($sp)
/* 06B0 */ lwc1   $f6, 0xC($s1)
/* 06B4 */ lw     $gp, 0x28($sp)
/* 06B8 */ addiu  $v1, $zero, 0xFE
/* 06BC */ add.s  $f8, $f4, $f6
/* 06C0 */ addiu  $t6, $zero, 0x2
/* 06C4 */ addiu  $t7, $zero, 0x1
/* 06C8 */ or     $a0, $v0, $zero
/* 06CC */ swc1   $f8, 0x8($v0)
/* 06D0 */ lwc1   $f16, 0x10($s1)
/* 06D4 */ lwc1   $f10, 0x60($sp)
/* 06D8 */ addiu  $a1, $zero, 0x5
/* 06DC */ addiu  $a2, $zero, -0x1
/* 06E0 */ add.s  $f18, $f10, $f16
/* 06E4 */ addiu  $a3, $zero, -0x1
/* 06E8 */ swc1   $f18, 0xC($v0)
/* 06EC */ lwc1   $f6, 0x14($s1)
/* 06F0 */ lwc1   $f4, 0x64($sp)
/* 06F4 */ sb     $t6, 0x4($v0)
/* 06F8 */ sb     $t7, 0x5($v0)
/* 06FC */ add.s  $f8, $f4, $f6
/* 0700 */ sb     $v1, 0x6($v0)
/* 0704 */ sb     $v1, 0x7($v0)
/* 0708 */ swc1   $f8, 0x10($v0)
/* 070C */ lw     $t9, GOT_objSetupObject($gp)
/* 0710 */ sw     $zero, 0x10($sp)
/* 0714 */ jalr   $t9
/* 0718 */ nop
/* 071C */ lw     $gp, 0x28($sp)
/* 0720 */ beqz   $v0, .L834
/* 0724 */ or     $s0, $v0, $zero
/* 0728 */ lbu    $t8, 0x87($sp)
/* 072C */ lwc1   $f16, 0xC($v0)
/* 0730 */ addiu  $a0, $sp, 0x48
/* 0734 */ sb     $t8, 0xAD($v0)
/* 0738 */ lwc1   $f10, 0xC($s1)
/* 073C */ lw     $t9, GOT_vec3fCross($gp)
/* 0740 */ addiu  $a1, $sp, 0x3C
/* 0744 */ sub.s  $f18, $f10, $f16
/* 0748 */ addiu  $a2, $sp, 0x30
/* 074C */ swc1   $f18, 0x48($sp)
/* 0750 */ lwc1   $f6, 0x10($v0)
/* 0754 */ lwc1   $f4, 0x10($s1)
/* 0758 */ sub.s  $f8, $f4, $f6
/* 075C */ swc1   $f8, 0x4C($sp)
/* 0760 */ lwc1   $f16, 0x14($v0)
/* 0764 */ lwc1   $f10, 0x14($s1)
/* 0768 */ sub.s  $f18, $f10, $f16
/* 076C */ jalr   $t9
/* 0770 */ swc1   $f18, 0x50($sp)
/* 0774 */ lwc1   $f2, 0x30($sp)
/* 0778 */ lwc1   $f14, 0x34($sp)
/* 077C */ lwc1   $f0, 0x38($sp)
/* 0780 */ mul.s  $f4, $f2, $f2
/* 0784 */ lw     $gp, 0x28($sp)
/* 0788 */ mul.s  $f6, $f14, $f14
/* 078C */ lw     $t9, GOT_sqrtf($gp)
/* 0790 */ mul.s  $f10, $f0, $f0
/* 0794 */ add.s  $f8, $f4, $f6
/* 0798 */ jalr   $t9
/* 079C */ add.s  $f12, $f10, $f8
/* 07A0 */ mtc1   $zero, $f16
/* 07A4 */ lw     $gp, 0x28($sp)
/* 07A8 */ mov.s  $f12, $f0
/* 07AC */ c.eq.s $f0, $f16
/* 07B0 */ lwc1   $f18, 0x30($sp)
/* 07B4 */ bc1fl  .L7C8
/* 07B8 */ div.s  $f4, $f18, $f12
/* 07BC */ lw     $at, GOT_ro($gp)
/* 07C0 */ lwc1   $f12, %lo(ro_0)($at)
/* 07C4 */ div.s  $f4, $f18, $f12
.L7C8:
/* 07C8 */ lb     $t9, 0xAD($s0)
/* 07CC */ lw     $t2, GOT_data($gp)
/* 07D0 */ or     $a0, $s0, $zero
/* 07D4 */ sll    $t3, $t9, 2
/* 07D8 */ addiu  $t2, $t2, %lo(data_0)
/* 07DC */ addu   $t0, $t3, $t2
/* 07E0 */ swc1   $f4, 0x24($s0)
/* 07E4 */ lwc1   $f6, 0x34($sp)
/* 07E8 */ div.s  $f10, $f6, $f12
/* 07EC */ swc1   $f10, 0x28($s0)
/* 07F0 */ lwc1   $f8, 0x38($sp)
/* 07F4 */ div.s  $f16, $f8, $f12
/* 07F8 */ swc1   $f16, 0x2C($s0)
/* 07FC */ lwc1   $f18, 0x0($t0)
/* 0800 */ lw     $t9, GOT_objSetHitRadius($gp)
/* 0804 */ trunc.w.s $f4, $f18
/* 0808 */ mfc1   $a1, $f4
/* 080C */ nop
/* 0810 */ sll    $t4, $a1, 16
/* 0814 */ jalr   $t9
/* 0818 */ sra    $a1, $t4, 16
/* 081C */ lw     $gp, 0x28($sp)
/* 0820 */ or     $a0, $s0, $zero
/* 0824 */ lw     $t9, GOT_objHitsOn($gp)
/* 0828 */ jalr   $t9
/* 082C */ nop
/* 0830 */ lw     $gp, 0x28($sp)
.L834:
/* 0834 */ or     $v0, $s0, $zero
/* 0838 */ lw     $ra, 0x2C($sp)
/* 083C */ lw     $s0, 0x20($sp)
/* 0840 */ lw     $s1, 0x24($sp)
/* 0844 */ jr     $ra
/* 0848 */ addiu  $sp, $sp, 0x70

# searches the object list for Drakor, galaxy, nebulae, diamond and the flat rock
glabel BossDrakorLevel_findParts
/* 084C */ lui    $gp, 0x0
/* 0850 */ ori    $gp, $gp, 0x0
/* 0854 */ nop
/* 0858 */ addiu  $sp, $sp, -0x40
/* 085C */ sw     $s0, 0x14($sp)
/* 0860 */ or     $s0, $a0, $zero
/* 0864 */ sw     $ra, 0x1C($sp)
/* 0868 */ sw     $gp, 0x18($sp)
/* 086C */ lw     $a2, 0xB8($s0)
/* 0870 */ addiu  $a0, $sp, 0x38
/* 0874 */ sw     $zero, 0x14($a2)
/* 0878 */ sw     $zero, 0x18($a2)
/* 087C */ sw     $zero, 0x1C($a2)
/* 0880 */ sw     $zero, 0x20($a2)
/* 0884 */ sw     $zero, 0x38($sp)
.L888:
/* 0888 */ lw     $t6, 0x38($sp)
/* 088C */ sll    $t7, $t6, 2
/* 0890 */ addu   $t8, $a2, $t7
/* 0894 */ addiu  $t9, $t6, 0x1
/* 0898 */ slti   $at, $t9, 0x4
/* 089C */ sw     $zero, 0x2C($t8)
/* 08A0 */ bnez   $at, .L888
/* 08A4 */ sw     $t9, 0x38($sp)
/* 08A8 */ lw     $t9, GOT_objGetList($gp)
/* 08AC */ addiu  $a1, $sp, 0x34
/* 08B0 */ sw     $a2, 0x3C($sp)
/* 08B4 */ jalr   $t9
/* 08B8 */ sw     $zero, 0x30($sp)
/* 08BC */ lw     $t5, 0x38($sp)
/* 08C0 */ lw     $t7, 0x34($sp)
/* 08C4 */ lw     $gp, 0x18($sp)
/* 08C8 */ lw     $a2, 0x3C($sp)
/* 08CC */ slt    $at, $t5, $t7
/* 08D0 */ beqz   $at, .L998
/* 08D4 */ lw     $a3, 0x30($sp)
/* 08D8 */ addiu  $t4, $zero, 0x4DC
/* 08DC */ addiu  $t3, $zero, 0x376
/* 08E0 */ addiu  $t2, $zero, 0x370
/* 08E4 */ addiu  $t1, $zero, 0x364
/* 08E8 */ addiu  $t0, $zero, 0x310
/* 08EC */ addiu  $a1, $zero, 0x2AB
.L8F0:
/* 08F0 */ lw     $t8, 0x38($sp)
/* 08F4 */ sll    $t6, $t8, 2
/* 08F8 */ addu   $t9, $v0, $t6
/* 08FC */ lw     $a0, 0x0($t9)
/* 0900 */ beql   $s0, $a0, .L984
/* 0904 */ lw     $t8, 0x38($sp)
/* 0908 */ lh     $v1, 0x46($a0)
/* 090C */ beq    $v1, $a1, .L944
/* 0910 */ nop
/* 0914 */ beq    $v1, $t0, .L954
/* 0918 */ nop
/* 091C */ beq    $v1, $t1, .L96C
/* 0920 */ slti   $at, $a3, 0x4
/* 0924 */ beq    $v1, $t2, .L95C
/* 0928 */ nop
/* 092C */ beq    $v1, $t3, .L964
/* 0930 */ nop
/* 0934 */ beq    $v1, $t4, .L94C
/* 0938 */ nop
/* 093C */ b      .L984
/* 0940 */ lw     $t8, 0x38($sp)
.L944:
/* 0944 */ b      .L980
/* 0948 */ sw     $a0, 0x14($a2)
.L94C:
/* 094C */ b      .L980
/* 0950 */ sw     $a0, 0x10($a2)
.L954:
/* 0954 */ b      .L980
/* 0958 */ sw     $a0, 0x18($a2)
.L95C:
/* 095C */ b      .L980
/* 0960 */ sw     $a0, 0x1C($a2)
.L964:
/* 0964 */ b      .L980
/* 0968 */ sw     $a0, 0x20($a2)
.L96C:
/* 096C */ beqz   $at, .L980
/* 0970 */ sll    $t5, $a3, 2
/* 0974 */ addu   $t7, $a2, $t5
/* 0978 */ sw     $a0, 0x2C($t7)
/* 097C */ addiu  $a3, $a3, 0x1
.L980:
/* 0980 */ lw     $t8, 0x38($sp)
.L984:
/* 0984 */ lw     $t9, 0x34($sp)
/* 0988 */ addiu  $t6, $t8, 0x1
/* 098C */ slt    $at, $t6, $t9
/* 0990 */ bnez   $at, .L8F0
/* 0994 */ sw     $t6, 0x38($sp)
.L998:
/* 0998 */ lw     $t9, GOT_objGetPlayer($gp)
/* 099C */ sw     $a2, 0x3C($sp)
/* 09A0 */ jalr   $t9
/* 09A4 */ nop
/* 09A8 */ lw     $a2, 0x3C($sp)
/* 09AC */ lw     $gp, 0x18($sp)
/* 09B0 */ lw     $a0, 0x18($a2)
/* 09B4 */ sw     $v0, 0xC($a2)
/* 09B8 */ beql   $a0, $zero, .L9F0
/* 09BC */ lw     $ra, 0x1C($sp)
/* 09C0 */ lbu    $t5, 0x3C($a2)
/* 09C4 */ sb     $t5, 0x3D($a2)
/* 09C8 */ sw     $a2, 0x3C($sp)
/* 09CC */ lw     $t7, 0x68($a0)
/* 09D0 */ lw     $t8, 0x0($t7)
/* 09D4 */ lw     $t9, 0x24($t8)
/* 09D8 */ jalr   $t9
/* 09DC */ nop
/* 09E0 */ lw     $a2, 0x3C($sp)
/* 09E4 */ lw     $gp, 0x18($sp)
/* 09E8 */ sb     $v0, 0x3C($a2)
/* 09EC */ lw     $ra, 0x1C($sp)
.L9F0:
/* 09F0 */ lw     $s0, 0x14($sp)
/* 09F4 */ addiu  $sp, $sp, 0x40
/* 09F8 */ jr     $ra
/* 09FC */ nop

# once: sky effects, four nebulae, the asteroids, camera mode 0x66
glabel BossDrakorLevel_createParts
/* 0A00 */ lui    $gp, 0x0
/* 0A04 */ ori    $gp, $gp, 0x0
/* 0A08 */ nop
/* 0A0C */ addiu  $sp, $sp, -0x48
/* 0A10 */ sw     $s5, 0x38($sp)
/* 0A14 */ or     $s5, $a0, $zero
/* 0A18 */ sw     $ra, 0x44($sp)
/* 0A1C */ sw     $gp, 0x40($sp)
/* 0A20 */ sw     $s6, 0x3C($sp)
/* 0A24 */ sw     $s4, 0x34($sp)
/* 0A28 */ sw     $s3, 0x30($sp)
/* 0A2C */ sw     $s2, 0x2C($sp)
/* 0A30 */ sw     $s1, 0x28($sp)
/* 0A34 */ sw     $s0, 0x24($sp)
/* 0A38 */ lw     $s6, 0xB8($s5)
/* 0A3C */ lw     $v1, 0x8($s6)
/* 0A40 */ andi   $t6, $v1, 0x4
/* 0A44 */ bnel   $t6, $zero, .LAAC
/* 0A48 */ andi   $t9, $v1, 0x1
/* 0A4C */ lw     $t9, GOT_objGetPlayer($gp)
/* 0A50 */ jalr   $t9
/* 0A54 */ nop
/* 0A58 */ lw     $gp, 0x40($sp)
/* 0A5C */ or     $s0, $v0, $zero
/* 0A60 */ or     $a0, $s5, $zero
/* 0A64 */ lw     $t9, GOT_envFxActionStart($gp)
/* 0A68 */ or     $a1, $v0, $zero
/* 0A6C */ addiu  $a2, $zero, 0x23
/* 0A70 */ jalr   $t9
/* 0A74 */ or     $a3, $zero, $zero
/* 0A78 */ lw     $gp, 0x40($sp)
/* 0A7C */ or     $a0, $s5, $zero
/* 0A80 */ or     $a1, $s0, $zero
/* 0A84 */ lw     $t9, GOT_envFxActionStart($gp)
/* 0A88 */ addiu  $a2, $zero, 0x28
/* 0A8C */ or     $a3, $zero, $zero
/* 0A90 */ jalr   $t9
/* 0A94 */ nop
/* 0A98 */ lw     $t7, 0x8($s6)
/* 0A9C */ lw     $gp, 0x40($sp)
/* 0AA0 */ ori    $v1, $t7, 0x4
/* 0AA4 */ sw     $v1, 0x8($s6)
/* 0AA8 */ andi   $t9, $v1, 0x1
.LAAC:
/* 0AAC */ bnez   $t9, .LB90
/* 0AB0 */ or     $a0, $s5, $zero
/* 0AB4 */ lw     $t9, GOT_text($gp)
/* 0AB8 */ addiu  $t0, $zero, 0x1388
/* 0ABC */ addiu  $t1, $zero, -0x1B58
/* 0AC0 */ addiu  $t2, $zero, 0x1
/* 0AC4 */ addiu  $t9, $t9, %lo(BossDrakorLevel_createNebula)
/* 0AC8 */ sw     $t2, 0x18($sp)
/* 0ACC */ sw     $t1, 0x14($sp)
/* 0AD0 */ sw     $t0, 0x10($sp)
/* 0AD4 */ lui    $a1, 0x4150
/* 0AD8 */ lui    $a2, 0x45FA
/* 0ADC */ jalr   $t9
/* 0AE0 */ or     $a3, $zero, $zero
/* 0AE4 */ lw     $gp, 0x40($sp)
/* 0AE8 */ addiu  $t3, $zero, 0x1B58
/* 0AEC */ addiu  $t4, $zero, 0x6710
/* 0AF0 */ lw     $t9, GOT_text($gp)
/* 0AF4 */ sw     $t4, 0x14($sp)
/* 0AF8 */ sw     $t3, 0x10($sp)
/* 0AFC */ addiu  $t9, $t9, %lo(BossDrakorLevel_createNebula)
/* 0B00 */ or     $a0, $s5, $zero
/* 0B04 */ lui    $a1, 0x41A0
/* 0B08 */ lui    $a2, 0x45FA
/* 0B0C */ or     $a3, $zero, $zero
/* 0B10 */ jalr   $t9
/* 0B14 */ sw     $zero, 0x18($sp)
/* 0B18 */ lw     $gp, 0x40($sp)
/* 0B1C */ addiu  $t5, $zero, -0x1388
/* 0B20 */ addiu  $t6, $zero, -0x4E20
/* 0B24 */ lw     $t9, GOT_text($gp)
/* 0B28 */ sw     $t6, 0x14($sp)
/* 0B2C */ sw     $t5, 0x10($sp)
/* 0B30 */ addiu  $t9, $t9, %lo(BossDrakorLevel_createNebula)
/* 0B34 */ or     $a0, $s5, $zero
/* 0B38 */ lui    $a1, 0x4150
/* 0B3C */ lui    $a2, 0x45FA
/* 0B40 */ addiu  $a3, $zero, 0xBB8
/* 0B44 */ jalr   $t9
/* 0B48 */ sw     $zero, 0x18($sp)
/* 0B4C */ lw     $gp, 0x40($sp)
/* 0B50 */ addiu  $t7, $zero, -0x1F40
/* 0B54 */ addiu  $t8, $zero, 0x1
/* 0B58 */ lw     $t9, GOT_text($gp)
/* 0B5C */ sw     $t8, 0x18($sp)
/* 0B60 */ sw     $t7, 0x10($sp)
/* 0B64 */ addiu  $t9, $t9, %lo(BossDrakorLevel_createNebula)
/* 0B68 */ or     $a0, $s5, $zero
/* 0B6C */ lui    $a1, 0x41C0
/* 0B70 */ lui    $a2, 0x45FA
/* 0B74 */ or     $a3, $zero, $zero
/* 0B78 */ jalr   $t9
/* 0B7C */ sw     $zero, 0x14($sp)
/* 0B80 */ lw     $t9, 0x8($s6)
/* 0B84 */ lw     $gp, 0x40($sp)
/* 0B88 */ ori    $v1, $t9, 0x1
/* 0B8C */ sw     $v1, 0x8($s6)
.LB90:
/* 0B90 */ andi   $t1, $v1, 0x40
/* 0B94 */ bnel   $t1, $zero, .LC74
/* 0B98 */ andi   $t7, $v1, 0x10
/* 0B9C */ lw     $s0, GOT_data($gp)
/* 0BA0 */ lw     $s4, GOT_data($gp)
/* 0BA4 */ addiu  $s0, $s0, %lo(data_C)
/* 0BA8 */ addiu  $s4, $s4, %lo(data_1C)
.LBAC:
/* 0BAC */ lw     $t9, GOT_mathRnd($gp)
/* 0BB0 */ addiu  $a0, $zero, 0xC8
/* 0BB4 */ addiu  $a1, $zero, 0x1F4
/* 0BB8 */ jalr   $t9
/* 0BBC */ nop
/* 0BC0 */ lw     $gp, 0x40($sp)
/* 0BC4 */ or     $s1, $v0, $zero
/* 0BC8 */ addiu  $a0, $zero, -0x3E80
/* 0BCC */ lw     $t9, GOT_mathRnd($gp)
/* 0BD0 */ addiu  $a1, $zero, 0x3E80
/* 0BD4 */ jalr   $t9
/* 0BD8 */ nop
/* 0BDC */ lw     $gp, 0x40($sp)
/* 0BE0 */ or     $s2, $v0, $zero
/* 0BE4 */ addiu  $a0, $zero, -0x3E80
/* 0BE8 */ lw     $t9, GOT_mathRnd($gp)
/* 0BEC */ addiu  $a1, $zero, 0x3E80
/* 0BF0 */ jalr   $t9
/* 0BF4 */ nop
/* 0BF8 */ lw     $gp, 0x40($sp)
/* 0BFC */ or     $s3, $v0, $zero
/* 0C00 */ addiu  $a0, $zero, -0x7FFF
/* 0C04 */ lw     $t9, GOT_mathRnd($gp)
/* 0C08 */ addiu  $a1, $zero, 0x7FFF
/* 0C0C */ jalr   $t9
/* 0C10 */ nop
/* 0C14 */ mtc1   $s1, $f4
/* 0C18 */ lw     $gp, 0x40($sp)
/* 0C1C */ lbu    $t4, 0x0($s0)
/* 0C20 */ cvt.s.w $f4, $f4
/* 0C24 */ lw     $t9, GOT_text($gp)
/* 0C28 */ sll    $a2, $s2, 16
/* 0C2C */ sll    $a3, $s3, 16
/* 0C30 */ sra    $t3, $a3, 16
/* 0C34 */ sra    $t2, $a2, 16
/* 0C38 */ mfc1   $a1, $f4
/* 0C3C */ addiu  $t9, $t9, %lo(BossDrakorLevel_createAsteroid)
/* 0C40 */ or     $a2, $t2, $zero
/* 0C44 */ or     $a3, $t3, $zero
/* 0C48 */ or     $a0, $s5, $zero
/* 0C4C */ sw     $v0, 0x10($sp)
/* 0C50 */ jalr   $t9
/* 0C54 */ sw     $t4, 0x14($sp)
/* 0C58 */ addiu  $s0, $s0, 0x1
/* 0C5C */ bne    $s0, $s4, .LBAC
/* 0C60 */ lw     $gp, 0x40($sp)
/* 0C64 */ lw     $t5, 0x8($s6)
/* 0C68 */ ori    $v1, $t5, 0x40
/* 0C6C */ sw     $v1, 0x8($s6)
/* 0C70 */ andi   $t7, $v1, 0x10
.LC74:
/* 0C74 */ bnez   $t7, .LCCC
/* 0C78 */ andi   $t8, $v1, 0x8
/* 0C7C */ bnel   $t8, $zero, .LCD0
/* 0C80 */ lw     $ra, 0x44($sp)
/* 0C84 */ lw     $t0, GOT_gDLL_camcontrol($gp)
/* 0C88 */ addiu  $t9, $zero, 0xFF
/* 0C8C */ sw     $t9, 0x18($sp)
/* 0C90 */ lw     $t0, 0x0($t0)
/* 0C94 */ sw     $zero, 0x10($sp)
/* 0C98 */ sw     $zero, 0x14($sp)
/* 0C9C */ lw     $t1, 0x0($t0)
/* 0CA0 */ addiu  $a0, $zero, 0x66
/* 0CA4 */ addiu  $a1, $zero, 0x1
/* 0CA8 */ lw     $t9, 0x1C($t1)  # gDLL_camcontrol[6]
/* 0CAC */ or     $a2, $zero, $zero
/* 0CB0 */ or     $a3, $zero, $zero
/* 0CB4 */ jalr   $t9
/* 0CB8 */ nop
/* 0CBC */ lw     $t2, 0x8($s6)
/* 0CC0 */ lw     $gp, 0x40($sp)
/* 0CC4 */ ori    $t3, $t2, 0x8
/* 0CC8 */ sw     $t3, 0x8($s6)
.LCCC:
/* 0CCC */ lw     $ra, 0x44($sp)
.LCD0:
/* 0CD0 */ lw     $s0, 0x24($sp)
/* 0CD4 */ lw     $s1, 0x28($sp)
/* 0CD8 */ lw     $s2, 0x2C($sp)
/* 0CDC */ lw     $s3, 0x30($sp)
/* 0CE0 */ lw     $s4, 0x34($sp)
/* 0CE4 */ lw     $s5, 0x38($sp)
/* 0CE8 */ lw     $s6, 0x3C($sp)
/* 0CEC */ jr     $ra
/* 0CF0 */ addiu  $sp, $sp, 0x48

# hides the four nebulae while the galaxy is shown, else shows them
glabel BossDrakorLevel_showNebulae
/* 0CF4 */ lui    $gp, 0x0
/* 0CF8 */ ori    $gp, $gp, 0x0
/* 0CFC */ nop
/* 0D00 */ addiu  $sp, $sp, -0x20
/* 0D04 */ sw     $ra, 0x1C($sp)
/* 0D08 */ sw     $gp, 0x18($sp)
/* 0D0C */ lw     $a2, 0xB8($a0)
/* 0D10 */ lw     $t6, 0x18($a2)
/* 0D14 */ beql   $t6, $zero, .LE28
/* 0D18 */ lw     $ra, 0x1C($sp)
/* 0D1C */ lbu    $v0, 0x3C($a2)
/* 0D20 */ lbu    $t7, 0x3D($a2)
/* 0D24 */ andi   $t8, $v0, 0x4
/* 0D28 */ beql   $t7, $v0, .LE28
/* 0D2C */ lw     $ra, 0x1C($sp)
/* 0D30 */ beql   $t8, $zero, .LD88
/* 0D34 */ lw     $v0, 0x2C($a2)
/* 0D38 */ lw     $v0, 0x2C($a2)
/* 0D3C */ or     $v1, $a2, $zero
/* 0D40 */ beql   $v0, $zero, .LD50
/* 0D44 */ lw     $v0, 0x30($v1)
/* 0D48 */ sb     $zero, 0x36($v0)
/* 0D4C */ lw     $v0, 0x30($v1)
.LD50:
/* 0D50 */ beql   $v0, $zero, .LD60
/* 0D54 */ lw     $v0, 0x34($v1)
/* 0D58 */ sb     $zero, 0x36($v0)
/* 0D5C */ lw     $v0, 0x34($v1)
.LD60:
/* 0D60 */ beql   $v0, $zero, .LD70
/* 0D64 */ lw     $v0, 0x38($v1)
/* 0D68 */ sb     $zero, 0x36($v0)
/* 0D6C */ lw     $v0, 0x38($v1)
.LD70:
/* 0D70 */ beqz   $v0, .LD7C
/* 0D74 */ nop
/* 0D78 */ sb     $zero, 0x36($v0)
.LD7C:
/* 0D7C */ b      .LDD4
/* 0D80 */ lbu    $v0, 0x3C($a2)
/* 0D84 */ lw     $v0, 0x2C($a2)
.LD88:
/* 0D88 */ or     $v1, $a2, $zero
/* 0D8C */ addiu  $a0, $zero, 0xFF
/* 0D90 */ beql   $v0, $zero, .LDA0
/* 0D94 */ lw     $v0, 0x30($v1)
/* 0D98 */ sb     $a0, 0x36($v0)
/* 0D9C */ lw     $v0, 0x30($v1)
.LDA0:
/* 0DA0 */ addiu  $a0, $zero, 0xFF
/* 0DA4 */ beql   $v0, $zero, .LDB4
/* 0DA8 */ lw     $v0, 0x34($v1)
/* 0DAC */ sb     $a0, 0x36($v0)
/* 0DB0 */ lw     $v0, 0x34($v1)
.LDB4:
/* 0DB4 */ beql   $v0, $zero, .LDC4
/* 0DB8 */ lw     $v0, 0x38($v1)
/* 0DBC */ sb     $a0, 0x36($v0)
/* 0DC0 */ lw     $v0, 0x38($v1)
.LDC4:
/* 0DC4 */ beql   $v0, $zero, .LDD4
/* 0DC8 */ lbu    $v0, 0x3C($a2)
/* 0DCC */ sb     $a0, 0x36($v0)
/* 0DD0 */ lbu    $v0, 0x3C($a2)
.LDD4:
/* 0DD4 */ andi   $t9, $v0, 0x6
/* 0DD8 */ beql   $t9, $zero, .LE08
/* 0DDC */ lw     $a0, 0x1C($a2)
/* 0DE0 */ lw     $a0, 0x1C($a2)
/* 0DE4 */ addiu  $a1, $zero, 0x1
/* 0DE8 */ lw     $t0, 0x68($a0)
/* 0DEC */ lw     $t1, 0x0($t0)
/* 0DF0 */ lw     $t9, 0x20($t1)
/* 0DF4 */ jalr   $t9
/* 0DF8 */ nop
/* 0DFC */ b      .LE24
/* 0E00 */ lw     $gp, 0x18($sp)
/* 0E04 */ lw     $a0, 0x1C($a2)
.LE08:
/* 0E08 */ addiu  $a1, $zero, 0x4
/* 0E0C */ lw     $t2, 0x68($a0)
/* 0E10 */ lw     $t3, 0x0($t2)
/* 0E14 */ lw     $t9, 0x20($t3)
/* 0E18 */ jalr   $t9
/* 0E1C */ nop
/* 0E20 */ lw     $gp, 0x18($sp)
.LE24:
/* 0E24 */ lw     $ra, 0x1C($sp)
.LE28:
/* 0E28 */ addiu  $sp, $sp, 0x20
/* 0E2C */ jr     $ra
/* 0E30 */ nop

# puts the parts on their places; player within 50 of the free diamond sets bit 0x7AE
glabel BossDrakorLevel_moveParts
/* 0E34 */ lui    $gp, 0x0
/* 0E38 */ ori    $gp, $gp, 0x0
/* 0E3C */ nop
/* 0E40 */ addiu  $sp, $sp, -0x20
/* 0E44 */ sw     $ra, 0x1C($sp)
/* 0E48 */ sw     $gp, 0x18($sp)
/* 0E4C */ lw     $v0, 0xB8($a0)
/* 0E50 */ lw     $v1, 0x1C($v0)
/* 0E54 */ beql   $v1, $zero, .LEC8
/* 0E58 */ lw     $v1, 0x20($v0)
/* 0E5C */ lh     $t6, 0x0($a0)
/* 0E60 */ sh     $t6, 0x0($v1)
/* 0E64 */ lw     $t8, 0x1C($v0)
/* 0E68 */ lh     $t7, 0x2($a0)
/* 0E6C */ sh     $t7, 0x2($t8)
/* 0E70 */ lw     $t0, 0x1C($v0)
/* 0E74 */ lh     $t9, 0x4($a0)
/* 0E78 */ sh     $t9, 0x4($t0)
/* 0E7C */ lw     $t1, 0x1C($v0)
/* 0E80 */ lwc1   $f4, 0xC($a0)
/* 0E84 */ swc1   $f4, 0xC($t1)
/* 0E88 */ lw     $t2, 0x1C($v0)
/* 0E8C */ lwc1   $f6, 0x10($a0)
/* 0E90 */ swc1   $f6, 0x10($t2)
/* 0E94 */ lw     $t3, 0x1C($v0)
/* 0E98 */ lwc1   $f8, 0x14($a0)
/* 0E9C */ swc1   $f8, 0x14($t3)
/* 0EA0 */ lw     $t4, 0x1C($v0)
/* 0EA4 */ lwc1   $f10, 0x18($a0)
/* 0EA8 */ swc1   $f10, 0x18($t4)
/* 0EAC */ lw     $t5, 0x1C($v0)
/* 0EB0 */ lwc1   $f16, 0x1C($a0)
/* 0EB4 */ swc1   $f16, 0x1C($t5)
/* 0EB8 */ lw     $t6, 0x1C($v0)
/* 0EBC */ lwc1   $f18, 0x20($a0)
/* 0EC0 */ swc1   $f18, 0x20($t6)
/* 0EC4 */ lw     $v1, 0x20($v0)
.LEC8:
/* 0EC8 */ beql   $v1, $zero, .LF60
/* 0ECC */ lw     $v1, 0x18($v0)
/* 0ED0 */ lw     $t7, 0x8($v0)
/* 0ED4 */ andi   $t8, $t7, 0x20
/* 0ED8 */ bnel   $t8, $zero, .LF60
/* 0EDC */ lw     $v1, 0x18($v0)
/* 0EE0 */ lw     $t9, 0x14($v0)
/* 0EE4 */ lh     $t0, 0x2($t9)
/* 0EE8 */ sh     $t0, 0x2($v1)
/* 0EEC */ lw     $t1, 0x14($v0)
/* 0EF0 */ lw     $t3, 0x20($v0)
/* 0EF4 */ lh     $t2, 0x4($t1)
/* 0EF8 */ sh     $t2, 0x4($t3)
/* 0EFC */ lw     $t4, 0x14($v0)
/* 0F00 */ lw     $t5, 0x20($v0)
/* 0F04 */ lwc1   $f4, 0xC($t4)
/* 0F08 */ swc1   $f4, 0xC($t5)
/* 0F0C */ lw     $t6, 0x14($v0)
/* 0F10 */ lw     $t7, 0x20($v0)
/* 0F14 */ lwc1   $f6, 0x10($t6)
/* 0F18 */ swc1   $f6, 0x10($t7)
/* 0F1C */ lw     $t8, 0x14($v0)
/* 0F20 */ lw     $t9, 0x20($v0)
/* 0F24 */ lwc1   $f8, 0x14($t8)
/* 0F28 */ swc1   $f8, 0x14($t9)
/* 0F2C */ lw     $t0, 0x14($v0)
/* 0F30 */ lw     $t1, 0x20($v0)
/* 0F34 */ lwc1   $f10, 0x18($t0)
/* 0F38 */ swc1   $f10, 0x18($t1)
/* 0F3C */ lw     $t2, 0x14($v0)
/* 0F40 */ lw     $t3, 0x20($v0)
/* 0F44 */ lwc1   $f16, 0x1C($t2)
/* 0F48 */ swc1   $f16, 0x1C($t3)
/* 0F4C */ lw     $t4, 0x14($v0)
/* 0F50 */ lw     $t5, 0x20($v0)
/* 0F54 */ lwc1   $f18, 0x20($t4)
/* 0F58 */ swc1   $f18, 0x20($t5)
/* 0F5C */ lw     $v1, 0x18($v0)
.LF60:
/* 0F60 */ beql   $v1, $zero, .LFB0
/* 0F64 */ lw     $t1, 0x8($v0)
/* 0F68 */ lwc1   $f4, 0xC($a0)
/* 0F6C */ swc1   $f4, 0xC($v1)
/* 0F70 */ lw     $t6, 0x18($v0)
/* 0F74 */ lwc1   $f6, 0x10($a0)
/* 0F78 */ swc1   $f6, 0x10($t6)
/* 0F7C */ lw     $t7, 0x18($v0)
/* 0F80 */ lwc1   $f8, 0x14($a0)
/* 0F84 */ swc1   $f8, 0x14($t7)
/* 0F88 */ lw     $t8, 0x18($v0)
/* 0F8C */ lwc1   $f10, 0x18($a0)
/* 0F90 */ swc1   $f10, 0x18($t8)
/* 0F94 */ lw     $t9, 0x18($v0)
/* 0F98 */ lwc1   $f16, 0x1C($a0)
/* 0F9C */ swc1   $f16, 0x1C($t9)
/* 0FA0 */ lw     $t0, 0x18($v0)
/* 0FA4 */ lwc1   $f18, 0x20($a0)
/* 0FA8 */ swc1   $f18, 0x20($t0)
/* 0FAC */ lw     $t1, 0x8($v0)
.LFB0:
/* 0FB0 */ andi   $t2, $t1, 0x20
/* 0FB4 */ beql   $t2, $zero, .L103C
/* 0FB8 */ lw     $ra, 0x1C($sp)
/* 0FBC */ lw     $v1, 0x20($v0)
/* 0FC0 */ beql   $v1, $zero, .L103C
/* 0FC4 */ lw     $ra, 0x1C($sp)
/* 0FC8 */ lw     $a0, 0xC($v0)
/* 0FCC */ beql   $a0, $zero, .L103C
/* 0FD0 */ lw     $ra, 0x1C($sp)
/* 0FD4 */ lwc1   $f4, 0xC($v1)
/* 0FD8 */ lwc1   $f6, 0xC($a0)
/* 0FDC */ lwc1   $f8, 0x14($v1)
/* 0FE0 */ lwc1   $f10, 0x14($a0)
/* 0FE4 */ sub.s  $f0, $f4, $f6
/* 0FE8 */ lw     $t9, GOT_sqrtf($gp)
/* 0FEC */ sub.s  $f2, $f8, $f10
/* 0FF0 */ mul.s  $f16, $f0, $f0
/* 0FF4 */ nop
/* 0FF8 */ mul.s  $f18, $f2, $f2
/* 0FFC */ jalr   $t9
/* 1000 */ add.s  $f12, $f16, $f18
/* 1004 */ lui    $at, 0x4248
/* 1008 */ mtc1   $at, $f4
/* 100C */ lw     $gp, 0x18($sp)
/* 1010 */ c.lt.s $f0, $f4
/* 1014 */ nop
/* 1018 */ bc1fl  .L103C
/* 101C */ lw     $ra, 0x1C($sp)
/* 1020 */ lw     $t9, GOT_bitTableSet($gp)
/* 1024 */ addiu  $a0, $zero, 0x7AE
/* 1028 */ addiu  $a1, $zero, 0x1
/* 102C */ jalr   $t9
/* 1030 */ nop
/* 1034 */ lw     $gp, 0x18($sp)
/* 1038 */ lw     $ra, 0x1C($sp)
.L103C:
/* 103C */ addiu  $sp, $sp, 0x20
/* 1040 */ jr     $ra
/* 1044 */ nop
/* 1048 */ nop
/* 104C */ nop

dll_rodata
ro_0:
    .word 0x3C23D70A  # 0.01f
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000

dll_data
data_0:
    .word 0x41480000  # 12.5f
    .word 0x41C00000  # 24f
    .word 0x42340000  # 45f
data_C:
    .word 0x00000000
    .word 0x00000101
    .word 0x01010102
    .word 0x02020202
data_1C:
    .word 0x00000000
    .word 0x3F800000  # 1f
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
