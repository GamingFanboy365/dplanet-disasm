# DLL 351 (id 0x808E): GroundAnimator (objects: GroundAnimator)
# text 0xE50, rodata 0x20, data 0x10, bss 0x0
.include "dll.inc"

dll_header 10, 1, 1
dll_ctor   GroundAnimator_ctor
dll_dtor   GroundAnimator_dtor
dll_export GroundAnimator_setup  # 0
dll_export GroundAnimator_control  # 1
dll_export GroundAnimator_update  # 2
dll_export GroundAnimator_print  # 3
dll_export GroundAnimator_free  # 4
dll_export GroundAnimator_getModelFlags  # 5
dll_export GroundAnimator_getStateSize  # 6
dll_export GroundAnimator_dig  # 7
dll_export GroundAnimator_isDug  # 8
dll_export GroundAnimator_getType  # 9
dll_header_end

dll_got
got_import bitTableGet, 0x10
got_import objAddToGroup, 0x14
got_import dllLoad, 0x18
got_import dllFree, 0x1C
got_import objGetPlayer, 0x20
got_import vec3fDistanceXZ, 0x24
got_import gDLL_animseq, 0x28
got_import trackFindBlock, 0x2C
got_import blockCountVertices, 0x30
got_import mmAlloc, 0x34
got_import objFindNearestInGroup, 0x38
got_import trackGetBlockByIndex, 0x3C
got_import bitTableSet, 0x40
got_import gDLL_amsfx, 0x44
got_import func_8002394C, 0x48
got_import vec3fDistanceSquared, 0x4C
got_import mmFree, 0x50
got_import objRemoveFromGroup, 0x54
got_import gDLL_modgfx, 0x58
got_import D_80092A70, 0x5C
got_import func_8001647C, 0x60
got_import D_80092A74, 0x64
dll_gp_relocs
    .word GroundAnimator_setup
    .word GroundAnimator_control
    .word GroundAnimator_free
    .word GroundAnimator_measure
    .word GroundAnimator_dig
dll_data_relocs
dll_got_end

dll_text

glabel GroundAnimator_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel GroundAnimator_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel GroundAnimator_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x28
/* 0028 */ sw     $a2, 0x30($sp)
/* 002C */ or     $a2, $a1, $zero
/* 0030 */ sw     $ra, 0x1C($sp)
/* 0034 */ sw     $gp, 0x18($sp)
/* 0038 */ sw     $a1, 0x2C($sp)
/* 003C */ or     $a3, $a0, $zero
/* 0040 */ lh     $t6, 0x1E($a2)
/* 0044 */ lw     $v1, 0xB8($a3)
/* 0048 */ addiu  $t1, $zero, -0x1
/* 004C */ andi   $v0, $t6, 0xFF
/* 0050 */ slti   $at, $v0, 0x3
/* 0054 */ bnez   $at, .L70
/* 0058 */ sb     $t6, 0x24($v1)
/* 005C */ lbu    $t7, 0x26($v1)
/* 0060 */ addiu  $t9, $v0, -0x3
/* 0064 */ sb     $t9, 0x24($v1)
/* 0068 */ ori    $t8, $t7, 0x8
/* 006C */ sb     $t8, 0x26($v1)
.L70:
/* 0070 */ lbu    $t0, 0x27($a2)
/* 0074 */ lui    $at, 0x4F80
/* 0078 */ mtc1   $t0, $f4
/* 007C */ bgez   $t0, .L90
/* 0080 */ cvt.s.w $f6, $f4
/* 0084 */ mtc1   $at, $f8
/* 0088 */ nop
/* 008C */ add.s  $f6, $f6, $f8
.L90:
/* 0090 */ swc1   $f6, 0x10($v1)
/* 0094 */ sb     $t1, 0x23($v1)
/* 0098 */ lbu    $t2, 0x26($a2)
/* 009C */ lui    $at, 0x4F80
/* 00A0 */ mtc1   $t2, $f10
/* 00A4 */ bgez   $t2, .LB8
/* 00A8 */ cvt.s.w $f16, $f10
/* 00AC */ mtc1   $at, $f18
/* 00B0 */ nop
/* 00B4 */ add.s  $f16, $f16, $f18
.LB8:
/* 00B8 */ swc1   $f16, 0xC($v1)
/* 00BC */ lbu    $t3, 0x25($a2)
/* 00C0 */ beql   $t3, $zero, .L164
/* 00C4 */ lw     $ra, 0x1C($sp)
/* 00C8 */ lw     $t9, GOT_bitTableGet($gp)
/* 00CC */ lh     $a0, 0x18($a2)
/* 00D0 */ sw     $a3, 0x28($sp)
/* 00D4 */ sw     $a2, 0x2C($sp)
/* 00D8 */ jalr   $t9
/* 00DC */ sw     $v1, 0x24($sp)
/* 00E0 */ lw     $gp, 0x18($sp)
/* 00E4 */ lw     $v1, 0x24($sp)
/* 00E8 */ lw     $a2, 0x2C($sp)
/* 00EC */ beqz   $v0, .L130
/* 00F0 */ lw     $a3, 0x28($sp)
/* 00F4 */ lbu    $t4, 0x20($a2)
/* 00F8 */ lbu    $t6, 0x26($v1)
/* 00FC */ sll    $t5, $t4, 2
/* 0100 */ subu   $t5, $t5, $t4
/* 0104 */ sll    $t5, $t5, 3
/* 0108 */ ori    $t7, $t6, 0x2
/* 010C */ andi   $v0, $t7, 0xFF
/* 0110 */ addu   $t5, $t5, $t4
/* 0114 */ sll    $t5, $t5, 2
/* 0118 */ andi   $t8, $v0, 0x8
/* 011C */ sw     $t5, 0x8($v1)
/* 0120 */ beqz   $t8, .L130
/* 0124 */ sb     $t7, 0x26($v1)
/* 0128 */ ori    $t9, $v0, 0x20
/* 012C */ sb     $t9, 0x26($v1)
.L130:
/* 0130 */ lw     $t9, GOT_objAddToGroup($gp)
/* 0134 */ or     $a0, $a3, $zero
/* 0138 */ addiu  $a1, $zero, 0x33
/* 013C */ jalr   $t9
/* 0140 */ sw     $a2, 0x2C($sp)
/* 0144 */ lw     $a2, 0x2C($sp)
/* 0148 */ lw     $gp, 0x18($sp)
/* 014C */ lbu    $t0, 0x21($a2)
/* 0150 */ slti   $at, $t0, 0x2
/* 0154 */ bnel   $at, $zero, .L164
/* 0158 */ lw     $ra, 0x1C($sp)
/* 015C */ sb     $zero, 0x21($a2)
/* 0160 */ lw     $ra, 0x1C($sp)
.L164:
/* 0164 */ addiu  $sp, $sp, 0x28
/* 0168 */ jr     $ra
/* 016C */ nop

# export 1
glabel GroundAnimator_control
/* 0170 */ lui    $gp, 0x0
/* 0174 */ ori    $gp, $gp, 0x0
/* 0178 */ nop
/* 017C */ addiu  $sp, $sp, -0xA0
/* 0180 */ sw     $ra, 0x3C($sp)
/* 0184 */ sw     $gp, 0x38($sp)
/* 0188 */ sw     $s2, 0x34($sp)
/* 018C */ sw     $s1, 0x30($sp)
/* 0190 */ sw     $s0, 0x2C($sp)
/* 0194 */ sdc1   $f20, 0x20($sp)
/* 0198 */ sw     $a0, 0xA0($sp)
/* 019C */ lui    $at, 0x42C8
/* 01A0 */ mtc1   $at, $f4
/* 01A4 */ lw     $t6, 0xA0($sp)
/* 01A8 */ swc1   $f4, 0x70($sp)
/* 01AC */ lw     $t7, 0x4C($t6)
/* 01B0 */ lw     $s0, 0xB8($t6)
/* 01B4 */ sw     $t7, 0x94($sp)
/* 01B8 */ lbu    $v1, 0x26($s0)
/* 01BC */ andi   $t8, $v1, 0x8
/* 01C0 */ beql   $t8, $zero, .L2F4
/* 01C4 */ lw     $t7, 0x94($sp)
/* 01C8 */ andi   $t9, $v1, 0x20
/* 01CC */ beqz   $t9, .L278
/* 01D0 */ andi   $t6, $v1, 0x10
/* 01D4 */ bnel   $t6, $zero, .L27C
/* 01D8 */ andi   $t8, $v1, 0x2
/* 01DC */ lw     $t9, GOT_dllLoad($gp)
/* 01E0 */ addiu  $a0, $zero, 0x1050
/* 01E4 */ addiu  $a1, $zero, 0x1
/* 01E8 */ jalr   $t9
/* 01EC */ nop
/* 01F0 */ addiu  $t7, $zero, -0x1
/* 01F4 */ sw     $t7, 0x10($sp)
/* 01F8 */ sw     $zero, 0x14($sp)
/* 01FC */ lw     $t8, 0x0($v0)
/* 0200 */ lw     $gp, 0x38($sp)
/* 0204 */ or     $s1, $v0, $zero
/* 0208 */ lw     $t9, 0x4($t8)
/* 020C */ lw     $a0, 0xA0($sp)
/* 0210 */ or     $a1, $zero, $zero
/* 0214 */ or     $a2, $zero, $zero
/* 0218 */ jalr   $t9
/* 021C */ or     $a3, $zero, $zero
/* 0220 */ addiu  $t6, $zero, -0x1
/* 0224 */ addiu  $t7, $sp, 0x90
/* 0228 */ sw     $t7, 0x14($sp)
/* 022C */ sw     $t6, 0x10($sp)
/* 0230 */ lw     $t8, 0x0($s1)
/* 0234 */ lw     $gp, 0x38($sp)
/* 0238 */ lw     $a0, 0xA0($sp)
/* 023C */ lw     $t9, 0x4($t8)
/* 0240 */ or     $a1, $zero, $zero
/* 0244 */ or     $a2, $zero, $zero
/* 0248 */ jalr   $t9
/* 024C */ or     $a3, $zero, $zero
/* 0250 */ lw     $gp, 0x38($sp)
/* 0254 */ or     $a0, $s1, $zero
/* 0258 */ lw     $t9, GOT_dllFree($gp)
/* 025C */ jalr   $t9
/* 0260 */ nop
/* 0264 */ lbu    $t6, 0x26($s0)
/* 0268 */ lw     $gp, 0x38($sp)
/* 026C */ ori    $t7, $t6, 0x10
/* 0270 */ sb     $t7, 0x26($s0)
/* 0274 */ andi   $v1, $t7, 0xFF
.L278:
/* 0278 */ andi   $t8, $v1, 0x2
.L27C:
/* 027C */ beql   $t8, $zero, .L2F4
/* 0280 */ lw     $t7, 0x94($sp)
/* 0284 */ lw     $t9, GOT_objGetPlayer($gp)
/* 0288 */ jalr   $t9
/* 028C */ nop
/* 0290 */ lw     $gp, 0x38($sp)
/* 0294 */ lw     $a0, 0xA0($sp)
/* 0298 */ addiu  $a1, $v0, 0x18
/* 029C */ lw     $t9, GOT_vec3fDistanceXZ($gp)
/* 02A0 */ addiu  $a0, $a0, 0x18
/* 02A4 */ jalr   $t9
/* 02A8 */ nop
/* 02AC */ lui    $at, 0x4120
/* 02B0 */ mtc1   $at, $f6
/* 02B4 */ lw     $gp, 0x38($sp)
/* 02B8 */ c.lt.s $f0, $f6
/* 02BC */ nop
/* 02C0 */ bc1fl  .L2F4
/* 02C4 */ lw     $t7, 0x94($sp)
/* 02C8 */ lw     $t9, GOT_gDLL_animseq($gp)
/* 02CC */ or     $a0, $zero, $zero
/* 02D0 */ lw     $a1, 0xA0($sp)
/* 02D4 */ lw     $t9, 0x0($t9)
/* 02D8 */ addiu  $a2, $zero, -0x1
/* 02DC */ lw     $t6, 0x0($t9)
/* 02E0 */ lw     $t9, 0x48($t6)  # gDLL_animseq[17]
/* 02E4 */ jalr   $t9
/* 02E8 */ nop
/* 02EC */ lw     $gp, 0x38($sp)
/* 02F0 */ lw     $t7, 0x94($sp)
.L2F4:
/* 02F4 */ lw     $t6, 0xA0($sp)
/* 02F8 */ lbu    $t8, 0x25($t7)
/* 02FC */ beql   $t8, $zero, .L938
/* 0300 */ lw     $ra, 0x3C($sp)
/* 0304 */ lw     $t9, GOT_trackFindBlock($gp)
/* 0308 */ lwc1   $f12, 0xC($t6)
/* 030C */ lwc1   $f14, 0x10($t6)
/* 0310 */ jalr   $t9
/* 0314 */ lw     $a2, 0x14($t6)
/* 0318 */ lbu    $v1, 0x26($s0)
/* 031C */ sll    $s2, $v0, 24
/* 0320 */ sll    $t8, $v0, 24
/* 0324 */ or     $a0, $v1, $zero
/* 0328 */ sra    $t9, $s2, 24
/* 032C */ andi   $t7, $a0, 0x1
/* 0330 */ sra    $t6, $t8, 24
/* 0334 */ or     $s2, $t9, $zero
/* 0338 */ lw     $gp, 0x38($sp)
/* 033C */ bltz   $t6, .L350
/* 0340 */ or     $a0, $t7, $zero
/* 0344 */ ori    $t9, $v1, 0x1
/* 0348 */ b      .L358
/* 034C */ sb     $t9, 0x26($s0)
.L350:
/* 0350 */ andi   $t7, $v1, 0xFFFE
/* 0354 */ sb     $t7, 0x26($s0)
.L358:
/* 0358 */ lbu    $v0, 0x26($s0)
/* 035C */ andi   $t8, $v0, 0x1
/* 0360 */ beq    $a0, $t8, .L37C
/* 0364 */ or     $v0, $t8, $zero
/* 0368 */ lbu    $v0, 0x26($s0)
/* 036C */ addiu  $t6, $zero, 0x2
/* 0370 */ sb     $t6, 0x25($s0)
/* 0374 */ andi   $t9, $v0, 0x1
/* 0378 */ or     $v0, $t9, $zero
.L37C:
/* 037C */ beql   $v0, $zero, .L938
/* 0380 */ lw     $ra, 0x3C($sp)
/* 0384 */ beql   $v0, $zero, .L400
/* 0388 */ lh     $t6, 0x20($s0)
/* 038C */ lw     $t7, 0x0($s0)
/* 0390 */ bnel   $t7, $zero, .L400
/* 0394 */ lh     $t6, 0x20($s0)
/* 0398 */ lw     $t9, GOT_blockCountVertices($gp)
/* 039C */ lw     $t8, 0x94($sp)
/* 03A0 */ lw     $a0, 0xA0($sp)
/* 03A4 */ jalr   $t9
/* 03A8 */ lbu    $a1, 0x25($t8)
/* 03AC */ lw     $gp, 0x38($sp)
/* 03B0 */ sh     $v0, 0x20($s0)
/* 03B4 */ lh     $v1, 0x20($s0)
/* 03B8 */ blezl  $v1, .L400
/* 03BC */ lh     $t6, 0x20($s0)
/* 03C0 */ lw     $t9, GOT_mmAlloc($gp)
/* 03C4 */ sll    $a0, $v1, 2
/* 03C8 */ addiu  $a1, $zero, 0x5
/* 03CC */ jalr   $t9
/* 03D0 */ or     $a2, $zero, $zero
/* 03D4 */ lw     $gp, 0x38($sp)
/* 03D8 */ sw     $v0, 0x0($s0)
/* 03DC */ lw     $a2, 0x94($sp)
/* 03E0 */ lw     $t9, GOT_text($gp)
/* 03E4 */ lw     $a0, 0xA0($sp)
/* 03E8 */ or     $a1, $s0, $zero
/* 03EC */ addiu  $t9, $t9, %lo(GroundAnimator_measure)
/* 03F0 */ jalr   $t9
/* 03F4 */ nop
/* 03F8 */ lw     $gp, 0x38($sp)
/* 03FC */ lh     $t6, 0x20($s0)
.L400:
/* 0400 */ beql   $t6, $zero, .L938
/* 0404 */ lw     $ra, 0x3C($sp)
/* 0408 */ lw     $a0, 0x4($s0)
/* 040C */ bnel   $a0, $zero, .L4A8
/* 0410 */ lhu    $t7, 0xB0($a0)
/* 0414 */ lw     $t9, GOT_objFindNearestInGroup($gp)
/* 0418 */ addiu  $a0, $zero, 0x5
/* 041C */ lw     $a1, 0xA0($sp)
/* 0420 */ jalr   $t9
/* 0424 */ addiu  $a2, $sp, 0x70
/* 0428 */ lw     $gp, 0x38($sp)
/* 042C */ sw     $v0, 0x4($s0)
/* 0430 */ beqz   $v0, .L4B8
/* 0434 */ or     $s1, $v0, $zero
/* 0438 */ lbu    $t9, 0x26($s0)
/* 043C */ andi   $t7, $t9, 0x2
/* 0440 */ bnel   $t7, $zero, .L46C
/* 0444 */ lw     $t7, 0xA0($sp)
/* 0448 */ lw     $t8, 0x68($v0)
/* 044C */ or     $a0, $v0, $zero
/* 0450 */ addiu  $a1, $zero, 0x1
/* 0454 */ lw     $t6, 0x0($t8)
/* 0458 */ lw     $t9, 0x24($t6)
/* 045C */ jalr   $t9
/* 0460 */ nop
/* 0464 */ lw     $gp, 0x38($sp)
/* 0468 */ lw     $t7, 0xA0($sp)
.L46C:
/* 046C */ lw     $t8, 0x68($s1)
/* 0470 */ lwc1   $f10, 0x10($s0)
/* 0474 */ lwc1   $f8, 0x10($t7)
/* 0478 */ lw     $t6, 0x0($t8)
/* 047C */ or     $a0, $s1, $zero
/* 0480 */ sub.s  $f4, $f8, $f10
/* 0484 */ lw     $t9, 0x38($t6)
/* 0488 */ lw     $a1, 0xC($t7)
/* 048C */ lw     $a3, 0x14($t7)
/* 0490 */ mfc1   $a2, $f4
/* 0494 */ jalr   $t9
/* 0498 */ nop
/* 049C */ b      .L4B8
/* 04A0 */ lw     $gp, 0x38($sp)
/* 04A4 */ lhu    $t7, 0xB0($a0)
.L4A8:
/* 04A8 */ andi   $t8, $t7, 0x40
/* 04AC */ beqz   $t8, .L4B8
/* 04B0 */ nop
/* 04B4 */ sw     $zero, 0x4($s0)
.L4B8:
/* 04B8 */ lw     $t9, GOT_trackGetBlockByIndex($gp)
/* 04BC */ or     $a0, $s2, $zero
/* 04C0 */ jalr   $t9
/* 04C4 */ nop
/* 04C8 */ lw     $gp, 0x38($sp)
/* 04CC */ beqz   $v0, .L934
/* 04D0 */ or     $t1, $v0, $zero
/* 04D4 */ lh     $t6, 0x30($v0)
/* 04D8 */ andi   $t9, $t6, 0x8
/* 04DC */ beql   $t9, $zero, .L938
/* 04E0 */ lw     $ra, 0x3C($sp)
/* 04E4 */ lw     $v0, 0x8($s0)
/* 04E8 */ beql   $v0, $zero, .L894
/* 04EC */ lbu    $t6, 0x26($s0)
/* 04F0 */ lb     $t7, 0x23($s0)
/* 04F4 */ addiu  $t8, $zero, 0x2
/* 04F8 */ beql   $t7, $v0, .L50C
/* 04FC */ lbu    $v1, 0x25($s0)
/* 0500 */ sb     $t8, 0x25($s0)
/* 0504 */ sb     $v0, 0x23($s0)
/* 0508 */ lbu    $v1, 0x25($s0)
.L50C:
/* 050C */ beqz   $v1, .L890
/* 0510 */ addiu  $t6, $v1, -0x1
/* 0514 */ sb     $t6, 0x25($s0)
/* 0518 */ lw     $t9, 0x94($sp)
/* 051C */ addiu  $ra, $zero, 0x64
/* 0520 */ lbu    $t7, 0x20($t9)
/* 0524 */ multu  $t7, $ra
/* 0528 */ mflo   $a1
/* 052C */ slt    $at, $a1, $v0
/* 0530 */ beql   $at, $zero, .L5FC
/* 0534 */ lh     $t6, 0x30($t1)
/* 0538 */ lw     $a0, 0x4($s0)
/* 053C */ sw     $a1, 0x8($s0)
/* 0540 */ beql   $a0, $zero, .L57C
/* 0544 */ lw     $t7, 0x94($sp)
/* 0548 */ lw     $t8, 0xB8($a0)
/* 054C */ beql   $t8, $zero, .L57C
/* 0550 */ lw     $t7, 0x94($sp)
/* 0554 */ sw     $t1, 0x98($sp)
/* 0558 */ lw     $t6, 0x68($a0)
/* 055C */ or     $a1, $zero, $zero
/* 0560 */ lw     $t9, 0x0($t6)
/* 0564 */ lw     $t9, 0x24($t9)
/* 0568 */ jalr   $t9
/* 056C */ nop
/* 0570 */ lw     $gp, 0x38($sp)
/* 0574 */ lw     $t1, 0x98($sp)
/* 0578 */ lw     $t7, 0x94($sp)
.L57C:
/* 057C */ lw     $t9, GOT_bitTableSet($gp)
/* 0580 */ addiu  $a1, $zero, 0x1
/* 0584 */ lh     $a0, 0x18($t7)
/* 0588 */ jalr   $t9
/* 058C */ sw     $t1, 0x98($sp)
/* 0590 */ lbu    $t8, 0x26($s0)
/* 0594 */ lw     $gp, 0x38($sp)
/* 0598 */ addiu  $a2, $zero, 0x7F
/* 059C */ ori    $t6, $t8, 0x22
/* 05A0 */ sb     $t6, 0x26($s0)
/* 05A4 */ lw     $t9, 0x94($sp)
/* 05A8 */ lw     $t6, GOT_data($gp)
/* 05AC */ lw     $a0, 0xA0($sp)
/* 05B0 */ lbu    $t7, 0x21($t9)
/* 05B4 */ addiu  $t6, $t6, %lo(data_0)
/* 05B8 */ or     $a3, $zero, $zero
/* 05BC */ sll    $t8, $t7, 1
/* 05C0 */ lw     $t7, GOT_gDLL_amsfx($gp)
/* 05C4 */ addu   $t9, $t8, $t6
/* 05C8 */ lhu    $a1, 0x0($t9)
/* 05CC */ lw     $t7, 0x0($t7)
/* 05D0 */ sw     $zero, 0x18($sp)
/* 05D4 */ sw     $zero, 0x14($sp)
/* 05D8 */ sw     $zero, 0x10($sp)
/* 05DC */ lw     $t8, 0x0($t7)
/* 05E0 */ lw     $t9, 0xC($t8)  # gDLL_amsfx[2]
/* 05E4 */ jalr   $t9
/* 05E8 */ nop
/* 05EC */ lw     $gp, 0x38($sp)
/* 05F0 */ lw     $t1, 0x98($sp)
/* 05F4 */ addiu  $ra, $zero, 0x64
/* 05F8 */ lh     $t6, 0x30($t1)
.L5FC:
/* 05FC */ or     $s1, $zero, $zero
/* 0600 */ or     $t0, $zero, $zero
/* 0604 */ andi   $t7, $t6, 0x1
/* 0608 */ lbu    $t6, 0x22($s0)
/* 060C */ sll    $t8, $t7, 2
/* 0610 */ addu   $t9, $t1, $t8
/* 0614 */ lw     $t3, 0x20($t9)
/* 0618 */ blez   $t6, .L890
/* 061C */ lw     $t2, 0xC($t1)
/* 0620 */ lui    $at, 0x41A0
/* 0624 */ mtc1   $at, $f20
/* 0628 */ lui    $at, 0x437F
/* 062C */ mtc1   $at, $f18
/* 0630 */ lui    $at, 0x3F80
/* 0634 */ mtc1   $at, $f16
/* 0638 */ lui    $at, 0x40A0
/* 063C */ mtc1   $at, $f14
/* 0640 */ mtc1   $zero, $f12
/* 0644 */ or     $s2, $s0, $zero
/* 0648 */ addiu  $t5, $zero, 0xFF
/* 064C */ lui    $t4, 0x2000
/* 0650 */ lh     $t7, 0x14($s2)
.L654:
/* 0654 */ sll    $a3, $t0, 2
/* 0658 */ sll    $t9, $t7, 2
/* 065C */ subu   $t9, $t9, $t7
/* 0660 */ sll    $t9, $t9, 3
/* 0664 */ addu   $v1, $t2, $t9
/* 0668 */ sw     $t7, 0x90($sp)
/* 066C */ lh     $a0, 0x1C($v1)
/* 0670 */ lh     $a2, 0x4($v1)
/* 0674 */ slt    $at, $a2, $a0
/* 0678 */ beql   $at, $zero, .L87C
/* 067C */ lbu    $t9, 0x22($s0)
.L680:
/* 0680 */ lw     $t6, 0x0($s0)
/* 0684 */ addiu  $t0, $t0, 0x1
/* 0688 */ addu   $t7, $t6, $a3
/* 068C */ lwc1   $f2, 0x0($t7)
/* 0690 */ c.lt.s $f12, $f2
/* 0694 */ nop
/* 0698 */ bc1fl  .L86C
/* 069C */ addiu  $a2, $a2, 0x1
/* 06A0 */ lw     $t8, 0x8($s0)
/* 06A4 */ lw     $t6, 0x0($v1)
/* 06A8 */ sll    $v0, $a2, 4
/* 06AC */ div    $zero, $t8, $ra
/* 06B0 */ mflo   $t9
/* 06B4 */ mtc1   $t9, $f6
/* 06B8 */ bnez   $ra, .L6C4
/* 06BC */ nop
/* 06C0 */ break  7
.L6C4:
/* 06C4 */ addiu  $at, $zero, -0x1
/* 06C8 */ bne    $ra, $at, .L6DC
/* 06CC */ lui    $at, 0x8000
/* 06D0 */ bne    $t8, $at, .L6DC
/* 06D4 */ nop
/* 06D8 */ break  6
.L6DC:
/* 06DC */ cvt.s.w $f8, $f6
/* 06E0 */ and    $t7, $t6, $t4
/* 06E4 */ addu   $a1, $t3, $v0
/* 06E8 */ mul.s  $f0, $f2, $f8
/* 06EC */ bnel   $t7, $zero, .L724
/* 06F0 */ lw     $t9, 0x4($t1)
/* 06F4 */ lw     $t8, 0x4($t1)
/* 06F8 */ addu   $t9, $t8, $v0
/* 06FC */ lh     $t6, 0x2($t9)
/* 0700 */ mtc1   $t6, $f10
/* 0704 */ nop
/* 0708 */ cvt.s.w $f4, $f10
/* 070C */ sub.s  $f6, $f4, $f0
/* 0710 */ trunc.w.s $f8, $f6
/* 0714 */ mfc1   $t8, $f8
/* 0718 */ b      .L758
/* 071C */ sh     $t8, 0x2($a1)
/* 0720 */ lw     $t9, 0x4($t1)
.L724:
/* 0724 */ lh     $t8, 0x40($t1)
/* 0728 */ addu   $t6, $t9, $v0
/* 072C */ lh     $t7, 0x2($t6)
/* 0730 */ subu   $t9, $t7, $t8
/* 0734 */ mtc1   $t9, $f10
/* 0738 */ nop
/* 073C */ cvt.s.w $f4, $f10
/* 0740 */ sub.s  $f6, $f4, $f0
/* 0744 */ mul.s  $f8, $f6, $f20
/* 0748 */ trunc.w.s $f10, $f8
/* 074C */ mfc1   $t7, $f10
/* 0750 */ nop
/* 0754 */ sh     $t7, 0x2($a1)
.L758:
/* 0758 */ c.lt.s $f0, $f12
/* 075C */ nop
/* 0760 */ bc1fl  .L774
/* 0764 */ c.lt.s $f14, $f0
/* 0768 */ b      .L848
/* 076C */ or     $v0, $zero, $zero
/* 0770 */ c.lt.s $f14, $f0
.L774:
/* 0774 */ nop
/* 0778 */ bc1fl  .L78C
/* 077C */ div.s  $f0, $f0, $f14
/* 0780 */ b      .L848
/* 0784 */ addiu  $v0, $zero, 0xFF
/* 0788 */ div.s  $f0, $f0, $f14
.L78C:
/* 078C */ lui    $at, 0x4F00
/* 0790 */ c.lt.s $f0, $f12
/* 0794 */ nop
/* 0798 */ bc1fl  .L7AC
/* 079C */ c.lt.s $f16, $f0
/* 07A0 */ b      .L7BC
/* 07A4 */ mov.s  $f0, $f12
/* 07A8 */ c.lt.s $f16, $f0
.L7AC:
/* 07AC */ nop
/* 07B0 */ bc1f   .L7BC
/* 07B4 */ nop
/* 07B8 */ mov.s  $f0, $f16
.L7BC:
/* 07BC */ mul.s  $f4, $f0, $f18
/* 07C0 */ addiu  $v0, $zero, 0x1
/* 07C4 */ cfc1   $t8, $31
/* 07C8 */ ctc1   $v0, $31
/* 07CC */ nop
/* 07D0 */ cvt.w.s $f6, $f4
/* 07D4 */ cfc1   $v0, $31
/* 07D8 */ nop
/* 07DC */ andi   $v0, $v0, 0x78
/* 07E0 */ beql   $v0, $zero, .L830
/* 07E4 */ mfc1   $v0, $f6
/* 07E8 */ mtc1   $at, $f6
/* 07EC */ addiu  $v0, $zero, 0x1
/* 07F0 */ sub.s  $f6, $f4, $f6
/* 07F4 */ ctc1   $v0, $31
/* 07F8 */ nop
/* 07FC */ cvt.w.s $f6, $f6
/* 0800 */ cfc1   $v0, $31
/* 0804 */ nop
/* 0808 */ andi   $v0, $v0, 0x78
/* 080C */ bnez   $v0, .L824
/* 0810 */ nop
/* 0814 */ mfc1   $v0, $f6
/* 0818 */ lui    $at, 0x8000
/* 081C */ b      .L83C
/* 0820 */ or     $v0, $v0, $at
.L824:
/* 0824 */ b      .L83C
/* 0828 */ addiu  $v0, $zero, -0x1
/* 082C */ mfc1   $v0, $f6
.L830:
/* 0830 */ nop
/* 0834 */ bltz   $v0, .L824
/* 0838 */ nop
.L83C:
/* 083C */ ctc1   $t8, $31
/* 0840 */ andi   $t9, $v0, 0xFF
/* 0844 */ or     $v0, $t9, $zero
.L848:
/* 0848 */ subu   $t6, $t5, $v0
/* 084C */ sb     $t6, 0xF($a1)
/* 0850 */ lw     $t7, 0x90($sp)
/* 0854 */ sll    $t8, $t7, 2
/* 0858 */ subu   $t8, $t8, $t7
/* 085C */ sll    $t8, $t8, 3
/* 0860 */ addu   $v1, $t2, $t8
/* 0864 */ lh     $a0, 0x1C($v1)
/* 0868 */ addiu  $a2, $a2, 0x1
.L86C:
/* 086C */ slt    $at, $a2, $a0
/* 0870 */ bnez   $at, .L680
/* 0874 */ addiu  $a3, $a3, 0x4
/* 0878 */ lbu    $t9, 0x22($s0)
.L87C:
/* 087C */ addiu  $s1, $s1, 0x1
/* 0880 */ addiu  $s2, $s2, 0x2
/* 0884 */ slt    $at, $s1, $t9
/* 0888 */ bnel   $at, $zero, .L654
/* 088C */ lh     $t7, 0x14($s2)
.L890:
/* 0890 */ lbu    $t6, 0x26($s0)
.L894:
/* 0894 */ andi   $t7, $t6, 0x2
/* 0898 */ bnel   $t7, $zero, .L938
/* 089C */ lw     $ra, 0x3C($sp)
/* 08A0 */ lw     $t9, GOT_objGetPlayer($gp)
/* 08A4 */ jalr   $t9
/* 08A8 */ nop
/* 08AC */ lw     $gp, 0x38($sp)
/* 08B0 */ or     $s1, $v0, $zero
/* 08B4 */ lw     $t9, GOT_func_8002394C($gp)
/* 08B8 */ jalr   $t9
/* 08BC */ nop
/* 08C0 */ lw     $gp, 0x38($sp)
/* 08C4 */ beqz   $v0, .L934
/* 08C8 */ or     $s0, $v0, $zero
/* 08CC */ lw     $t9, GOT_vec3fDistanceSquared($gp)
/* 08D0 */ lw     $a0, 0xA0($sp)
/* 08D4 */ addiu  $a1, $s1, 0x18
/* 08D8 */ jalr   $t9
/* 08DC */ addiu  $a0, $a0, 0x18
/* 08E0 */ lw     $t8, 0x94($sp)
/* 08E4 */ swc1   $f0, 0x70($sp)
/* 08E8 */ lw     $gp, 0x38($sp)
/* 08EC */ lbu    $v0, 0x23($t8)
/* 08F0 */ multu  $v0, $v0
/* 08F4 */ mflo   $t9
/* 08F8 */ mtc1   $t9, $f8
/* 08FC */ nop
/* 0900 */ cvt.s.w $f10, $f8
/* 0904 */ c.le.s $f0, $f10
/* 0908 */ nop
/* 090C */ bc1fl  .L938
/* 0910 */ lw     $ra, 0x3C($sp)
/* 0914 */ lw     $t6, 0x68($s0)
/* 0918 */ or     $a0, $s0, $zero
/* 091C */ addiu  $a1, $zero, 0x1
/* 0920 */ lw     $t7, 0x0($t6)
/* 0924 */ lw     $t9, 0x3C($t7)
/* 0928 */ jalr   $t9
/* 092C */ nop
/* 0930 */ lw     $gp, 0x38($sp)
.L934:
/* 0934 */ lw     $ra, 0x3C($sp)
.L938:
/* 0938 */ ldc1   $f20, 0x20($sp)
/* 093C */ lw     $s0, 0x2C($sp)
/* 0940 */ lw     $s1, 0x30($sp)
/* 0944 */ lw     $s2, 0x34($sp)
/* 0948 */ jr     $ra
/* 094C */ addiu  $sp, $sp, 0xA0

# export 2
glabel GroundAnimator_update
/* 0950 */ sw     $a0, 0x0($sp)
/* 0954 */ jr     $ra
/* 0958 */ nop

# export 3
glabel GroundAnimator_print
/* 095C */ sw     $a0, 0x0($sp)
/* 0960 */ sw     $a1, 0x4($sp)
/* 0964 */ sw     $a2, 0x8($sp)
/* 0968 */ sw     $a3, 0xC($sp)
/* 096C */ jr     $ra
/* 0970 */ nop

# export 4
glabel GroundAnimator_free
/* 0974 */ lui    $gp, 0x0
/* 0978 */ ori    $gp, $gp, 0x0
/* 097C */ nop
/* 0980 */ addiu  $sp, $sp, -0x20
/* 0984 */ sw     $ra, 0x1C($sp)
/* 0988 */ sw     $gp, 0x18($sp)
/* 098C */ sw     $a0, 0x20($sp)
/* 0990 */ sw     $a1, 0x24($sp)
/* 0994 */ lw     $t6, 0x20($sp)
/* 0998 */ lw     $v0, 0xB8($t6)
/* 099C */ lw     $a1, 0x0($v0)
/* 09A0 */ beqz   $a1, .L9BC
/* 09A4 */ nop
/* 09A8 */ lw     $t9, GOT_mmFree($gp)
/* 09AC */ or     $a0, $a1, $zero
/* 09B0 */ jalr   $t9
/* 09B4 */ nop
/* 09B8 */ lw     $gp, 0x18($sp)
.L9BC:
/* 09BC */ lw     $t9, GOT_objRemoveFromGroup($gp)
/* 09C0 */ lw     $a0, 0x20($sp)
/* 09C4 */ addiu  $a1, $zero, 0x33
/* 09C8 */ jalr   $t9
/* 09CC */ nop
/* 09D0 */ lw     $gp, 0x18($sp)
/* 09D4 */ lw     $a0, 0x20($sp)
/* 09D8 */ lw     $t7, GOT_gDLL_modgfx($gp)
/* 09DC */ lw     $t7, 0x0($t7)
/* 09E0 */ lw     $t8, 0x0($t7)
/* 09E4 */ lw     $t9, 0x14($t8)  # gDLL_modgfx[4]
/* 09E8 */ jalr   $t9
/* 09EC */ nop
/* 09F0 */ lw     $gp, 0x18($sp)
/* 09F4 */ lw     $ra, 0x1C($sp)
/* 09F8 */ addiu  $sp, $sp, 0x20
/* 09FC */ jr     $ra
/* 0A00 */ nop

# export 5
glabel GroundAnimator_getModelFlags
/* 0A04 */ sw     $a0, 0x0($sp)
/* 0A08 */ or     $v0, $zero, $zero
/* 0A0C */ jr     $ra
/* 0A10 */ nop

# export 6
glabel GroundAnimator_getStateSize
/* 0A14 */ sw     $a0, 0x0($sp)
/* 0A18 */ sw     $a1, 0x4($sp)
/* 0A1C */ addiu  $v0, $zero, 0x28
/* 0A20 */ jr     $ra
/* 0A24 */ nop

# stores the weight of each vertex by its distance from the middle
glabel GroundAnimator_measure
/* 0A28 */ lui    $gp, 0x0
/* 0A2C */ ori    $gp, $gp, 0x0
/* 0A30 */ nop
/* 0A34 */ addiu  $sp, $sp, -0x70
/* 0A38 */ sw     $s1, 0x34($sp)
/* 0A3C */ sw     $s0, 0x30($sp)
/* 0A40 */ or     $s0, $a0, $zero
/* 0A44 */ or     $s1, $a2, $zero
/* 0A48 */ sw     $ra, 0x3C($sp)
/* 0A4C */ sw     $gp, 0x38($sp)
/* 0A50 */ sdc1   $f24, 0x28($sp)
/* 0A54 */ sdc1   $f22, 0x20($sp)
/* 0A58 */ sdc1   $f20, 0x18($sp)
/* 0A5C */ or     $a3, $a1, $zero
/* 0A60 */ lw     $t9, GOT_trackFindBlock($gp)
/* 0A64 */ lwc1   $f12, 0xC($s0)
/* 0A68 */ lwc1   $f14, 0x10($s0)
/* 0A6C */ lw     $a2, 0x14($s0)
/* 0A70 */ jalr   $t9
/* 0A74 */ sw     $a3, 0x74($sp)
/* 0A78 */ lw     $gp, 0x38($sp)
/* 0A7C */ or     $a0, $v0, $zero
/* 0A80 */ lw     $t9, GOT_trackGetBlockByIndex($gp)
/* 0A84 */ jalr   $t9
/* 0A88 */ nop
/* 0A8C */ lw     $gp, 0x38($sp)
/* 0A90 */ beqz   $v0, .LC70
/* 0A94 */ lw     $a3, 0x74($sp)
/* 0A98 */ lh     $t6, 0x30($v0)
/* 0A9C */ lui    $at, 0x4420
/* 0AA0 */ andi   $t7, $t6, 0x8
/* 0AA4 */ beql   $t7, $zero, .LC74
/* 0AA8 */ lw     $ra, 0x3C($sp)
/* 0AAC */ mtc1   $at, $f20
/* 0AB0 */ lw     $at, GOT_D_80092A70($gp)
/* 0AB4 */ lwc1   $f4, 0xC($s0)
/* 0AB8 */ lw     $t9, GOT_func_8001647C($gp)
/* 0ABC */ lwc1   $f6, 0x0($at)
/* 0AC0 */ sw     $v0, 0x40($sp)
/* 0AC4 */ sw     $a3, 0x74($sp)
/* 0AC8 */ sub.s  $f8, $f4, $f6
/* 0ACC */ jalr   $t9
/* 0AD0 */ div.s  $f12, $f8, $f20
/* 0AD4 */ lw     $gp, 0x38($sp)
/* 0AD8 */ sw     $v0, 0x48($sp)
/* 0ADC */ lwc1   $f10, 0x14($s0)
/* 0AE0 */ lw     $at, GOT_D_80092A74($gp)
/* 0AE4 */ lw     $t9, GOT_func_8001647C($gp)
/* 0AE8 */ lwc1   $f4, 0x0($at)
/* 0AEC */ sub.s  $f6, $f10, $f4
/* 0AF0 */ jalr   $t9
/* 0AF4 */ div.s  $f12, $f6, $f20
/* 0AF8 */ lw     $t8, 0x48($sp)
/* 0AFC */ lw     $gp, 0x38($sp)
/* 0B00 */ lw     $a3, 0x74($sp)
/* 0B04 */ mtc1   $t8, $f8
/* 0B08 */ lw     $at, GOT_D_80092A70($gp)
/* 0B0C */ lw     $t1, 0x40($sp)
/* 0B10 */ cvt.s.w $f10, $f8
/* 0B14 */ lwc1   $f6, 0x0($at)
/* 0B18 */ lw     $at, GOT_D_80092A74($gp)
/* 0B1C */ or     $t2, $zero, $zero
/* 0B20 */ or     $a2, $zero, $zero
/* 0B24 */ mul.s  $f4, $f10, $f20
/* 0B28 */ lwc1   $f10, 0xC($s0)
/* 0B2C */ add.s  $f8, $f4, $f6
/* 0B30 */ mtc1   $v0, $f4
/* 0B34 */ nop
/* 0B38 */ cvt.s.w $f6, $f4
/* 0B3C */ sub.s  $f22, $f10, $f8
/* 0B40 */ mul.s  $f10, $f6, $f20
/* 0B44 */ lwc1   $f8, 0x0($at)
/* 0B48 */ lwc1   $f6, 0x14($s0)
/* 0B4C */ sb     $zero, 0x22($a3)
/* 0B50 */ lh     $t9, 0x36($t1)
/* 0B54 */ lui    $at, 0x3F80
/* 0B58 */ lw     $v1, 0xC($t1)
/* 0B5C */ add.s  $f4, $f10, $f8
/* 0B60 */ blez   $t9, .LC70
/* 0B64 */ sub.s  $f24, $f6, $f4
/* 0B68 */ mtc1   $at, $f20
/* 0B6C */ or     $t0, $v1, $zero
/* 0B70 */ lbu    $t3, 0x25($s1)
.LB74:
/* 0B74 */ lbu    $t4, 0x14($t0)
/* 0B78 */ bnel   $t3, $t4, .LC5C
/* 0B7C */ lh     $t5, 0x36($t1)
/* 0B80 */ lh     $v1, 0x4($t0)
/* 0B84 */ lh     $t5, 0x1C($t0)
/* 0B88 */ sll    $a1, $a2, 2
/* 0B8C */ sll    $a0, $v1, 4
/* 0B90 */ slt    $at, $v1, $t5
/* 0B94 */ beql   $at, $zero, .LC2C
/* 0B98 */ lw     $t5, 0x0($t0)
/* 0B9C */ lw     $t6, 0x4($t1)
.LBA0:
/* 0BA0 */ lwc1   $f14, 0xC($a3)
/* 0BA4 */ addu   $v0, $t6, $a0
/* 0BA8 */ lh     $t7, 0x0($v0)
/* 0BAC */ lh     $t8, 0x4($v0)
/* 0BB0 */ mul.s  $f18, $f14, $f14
/* 0BB4 */ mtc1   $t7, $f10
/* 0BB8 */ mtc1   $t8, $f8
/* 0BBC */ cvt.s.w $f0, $f10
/* 0BC0 */ cvt.s.w $f2, $f8
/* 0BC4 */ sub.s  $f0, $f0, $f22
/* 0BC8 */ sub.s  $f2, $f2, $f24
/* 0BCC */ mul.s  $f6, $f0, $f0
/* 0BD0 */ nop
/* 0BD4 */ mul.s  $f4, $f2, $f2
/* 0BD8 */ add.s  $f10, $f6, $f4
/* 0BDC */ div.s  $f12, $f10, $f18
/* 0BE0 */ c.lt.s $f20, $f12
/* 0BE4 */ nop
/* 0BE8 */ bc1f   .LBF4
/* 0BEC */ nop
/* 0BF0 */ mov.s  $f12, $f20
.LBF4:
/* 0BF4 */ mul.s  $f12, $f12, $f12
/* 0BF8 */ lw     $t9, 0x0($a3)
/* 0BFC */ addiu  $v1, $v1, 0x1
/* 0C00 */ addiu  $a0, $a0, 0x10
/* 0C04 */ addu   $t3, $t9, $a1
/* 0C08 */ addiu  $a1, $a1, 0x4
/* 0C0C */ addiu  $a2, $a2, 0x1
/* 0C10 */ sub.s  $f12, $f20, $f12
/* 0C14 */ swc1   $f12, 0x0($t3)
/* 0C18 */ lh     $t4, 0x1C($t0)
/* 0C1C */ slt    $at, $v1, $t4
/* 0C20 */ bnel   $at, $zero, .LBA0
/* 0C24 */ lw     $t6, 0x4($t1)
/* 0C28 */ lw     $t5, 0x0($t0)
.LC2C:
/* 0C2C */ andi   $t6, $t5, 0x200
/* 0C30 */ bnel   $t6, $zero, .LC40
/* 0C34 */ lbu    $t7, 0x22($a3)
/* 0C38 */ sh     $t2, 0x1E($a3)
/* 0C3C */ lbu    $t7, 0x22($a3)
.LC40:
/* 0C40 */ sll    $t8, $t7, 1
/* 0C44 */ addu   $t9, $a3, $t8
/* 0C48 */ sh     $t2, 0x14($t9)
/* 0C4C */ lbu    $t3, 0x22($a3)
/* 0C50 */ addiu  $t4, $t3, 0x1
/* 0C54 */ sb     $t4, 0x22($a3)
/* 0C58 */ lh     $t5, 0x36($t1)
.LC5C:
/* 0C5C */ addiu  $t2, $t2, 0x1
/* 0C60 */ addiu  $t0, $t0, 0x18
/* 0C64 */ slt    $at, $t2, $t5
/* 0C68 */ bnel   $at, $zero, .LB74
/* 0C6C */ lbu    $t3, 0x25($s1)
.LC70:
/* 0C70 */ lw     $ra, 0x3C($sp)
.LC74:
/* 0C74 */ ldc1   $f20, 0x18($sp)
/* 0C78 */ ldc1   $f22, 0x20($sp)
/* 0C7C */ ldc1   $f24, 0x28($sp)
/* 0C80 */ lw     $s0, 0x30($sp)
/* 0C84 */ lw     $s1, 0x34($sp)
/* 0C88 */ jr     $ra
/* 0C8C */ addiu  $sp, $sp, 0x70

# digger in reach: deepens the hole by 35, returns the depth; -1 if too far away
# export 7
glabel GroundAnimator_dig
/* 0C90 */ lui    $gp, 0x0
/* 0C94 */ ori    $gp, $gp, 0x0
/* 0C98 */ nop
/* 0C9C */ addiu  $sp, $sp, -0x28
/* 0CA0 */ sw     $ra, 0x1C($sp)
/* 0CA4 */ sw     $gp, 0x18($sp)
/* 0CA8 */ lwc1   $f4, 0x10($a1)
/* 0CAC */ lwc1   $f6, 0x10($a0)
/* 0CB0 */ lui    $at, 0xC1A0
/* 0CB4 */ mtc1   $at, $f8
/* 0CB8 */ sub.s  $f0, $f4, $f6
/* 0CBC */ lw     $v0, 0xB8($a0)
/* 0CC0 */ lw     $a2, 0x4C($a0)
/* 0CC4 */ lui    $at, 0x41A0
/* 0CC8 */ c.lt.s $f0, $f8
/* 0CCC */ nop
/* 0CD0 */ bc1tl  .LCF4
/* 0CD4 */ mtc1   $zero, $f0
/* 0CD8 */ mtc1   $at, $f10
/* 0CDC */ lui    $at, 0x4120
/* 0CE0 */ c.lt.s $f10, $f0
/* 0CE4 */ nop
/* 0CE8 */ bc1fl  .LD00
/* 0CEC */ lwc1   $f14, 0xC($v0)
/* 0CF0 */ mtc1   $zero, $f0
.LCF4:
/* 0CF4 */ b      .LDF0
/* 0CF8 */ lw     $ra, 0x1C($sp)
/* 0CFC */ lwc1   $f14, 0xC($v0)
.LD00:
/* 0D00 */ mtc1   $at, $f8
/* 0D04 */ lwc1   $f16, 0xC($a1)
/* 0D08 */ lwc1   $f18, 0xC($a0)
/* 0D0C */ add.s  $f0, $f14, $f8
/* 0D10 */ lwc1   $f4, 0x14($a1)
/* 0D14 */ lwc1   $f6, 0x14($a0)
/* 0D18 */ sub.s  $f2, $f16, $f18
/* 0D1C */ mul.s  $f0, $f0, $f0
/* 0D20 */ lui    $at, 0xBF80
/* 0D24 */ sub.s  $f12, $f4, $f6
/* 0D28 */ mul.s  $f10, $f2, $f2
/* 0D2C */ nop
/* 0D30 */ mul.s  $f16, $f12, $f12
/* 0D34 */ add.s  $f18, $f10, $f16
/* 0D38 */ c.lt.s $f0, $f18
/* 0D3C */ nop
/* 0D40 */ bc1f   .LD54
/* 0D44 */ nop
/* 0D48 */ mtc1   $at, $f0
/* 0D4C */ b      .LDF0
/* 0D50 */ lw     $ra, 0x1C($sp)
.LD54:
/* 0D54 */ lw     $v1, 0x8($v0)
/* 0D58 */ bnel   $v1, $zero, .LDA4
/* 0D5C */ addiu  $t8, $v1, 0x23
/* 0D60 */ lw     $a0, 0x4($v0)
/* 0D64 */ beql   $a0, $zero, .LDA4
/* 0D68 */ addiu  $t8, $v1, 0x23
/* 0D6C */ sw     $v0, 0x20($sp)
/* 0D70 */ sw     $a2, 0x24($sp)
/* 0D74 */ lw     $t6, 0x68($a0)
/* 0D78 */ or     $a1, $zero, $zero
/* 0D7C */ lw     $t7, 0x0($t6)
/* 0D80 */ lw     $t9, 0x24($t7)
/* 0D84 */ jalr   $t9
/* 0D88 */ nop
/* 0D8C */ lw     $v0, 0x20($sp)
/* 0D90 */ lw     $gp, 0x18($sp)
/* 0D94 */ lw     $a2, 0x24($sp)
/* 0D98 */ lwc1   $f14, 0xC($v0)
/* 0D9C */ lw     $v1, 0x8($v0)
/* 0DA0 */ addiu  $t8, $v1, 0x23
.LDA4:
/* 0DA4 */ sw     $t8, 0x8($v0)
/* 0DA8 */ lbu    $t0, 0x20($a2)
/* 0DAC */ lui    $at, 0x4F80
/* 0DB0 */ mtc1   $t0, $f4
/* 0DB4 */ bgez   $t0, .LDC8
/* 0DB8 */ cvt.s.w $f6, $f4
/* 0DBC */ mtc1   $at, $f8
/* 0DC0 */ nop
/* 0DC4 */ add.s  $f6, $f6, $f8
.LDC8:
/* 0DC8 */ lw     $t1, 0x8($v0)
/* 0DCC */ lui    $at, 0x42C8
/* 0DD0 */ mtc1   $at, $f10
/* 0DD4 */ mtc1   $t1, $f18
/* 0DD8 */ mul.s  $f16, $f6, $f10
/* 0DDC */ cvt.s.w $f4, $f18
/* 0DE0 */ div.s  $f8, $f4, $f16
/* 0DE4 */ mul.s  $f0, $f8, $f14
/* 0DE8 */ nop
/* 0DEC */ lw     $ra, 0x1C($sp)
.LDF0:
/* 0DF0 */ addiu  $sp, $sp, 0x28
/* 0DF4 */ jr     $ra
/* 0DF8 */ nop

# has the hole its full depth?
# export 8
glabel GroundAnimator_isDug
/* 0DFC */ lw     $a1, 0x4C($a0)
/* 0E00 */ lw     $v1, 0xB8($a0)
/* 0E04 */ lbu    $t7, 0x20($a1)
/* 0E08 */ lw     $t6, 0x8($v1)
/* 0E0C */ sll    $t8, $t7, 2
/* 0E10 */ subu   $t8, $t8, $t7
/* 0E14 */ sll    $t8, $t8, 3
/* 0E18 */ addu   $t8, $t8, $t7
/* 0E1C */ sll    $t8, $t8, 2
/* 0E20 */ slt    $v0, $t6, $t8
/* 0E24 */ xori   $v0, $v0, 0x1
/* 0E28 */ andi   $t9, $v0, 0xFF
/* 0E2C */ or     $v0, $t9, $zero
/* 0E30 */ jr     $ra
/* 0E34 */ nop

# returns a byte from the placement
# export 9
glabel GroundAnimator_getType
/* 0E38 */ lw     $v1, 0xB8($a0)
/* 0E3C */ lbu    $v0, 0x24($v1)
/* 0E40 */ jr     $ra
/* 0E44 */ nop
/* 0E48 */ nop
/* 0E4C */ nop

dll_rodata
ro_0:
    .asciz "groundanim group overflow\n"
    .balign 4
    .word 0x00000000

dll_data
data_0:
    .word 0x0B010798
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
