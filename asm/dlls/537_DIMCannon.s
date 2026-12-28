# DLL 537 (id 0x8148): DIMCannon (objects: DIMCannon, DIMCannonBall)
# text 0x1760, rodata 0x50, data 0x10, bss 0x0
.include "dll.inc"

dll_header 7, 1, 1
dll_ctor   DIMCannon_ctor
dll_dtor   DIMCannon_dtor
dll_export DIMCannon_setup  # 0
dll_export DIMCannon_control  # 1
dll_export DIMCannon_update  # 2
dll_export DIMCannon_print  # 3
dll_export DIMCannon_free  # 4
dll_export DIMCannon_getModelFlags  # 5
dll_export DIMCannon_getStateSize  # 6
dll_header_end

dll_got
got_import objAllocMessages, 0x10
got_import objSetOrder, 0x14
got_import dllLoad, 0x18
got_import bitTableGet, 0x1C
got_import objAddObjectType, 0x20
got_import objGetSidekick, 0x24
got_import objGetPlayer, 0x28
got_import objSetAnim, 0x2C
got_import D_8008C950, 0x30
got_import gDLL_camcontrol, 0x34
got_import gDLL_animseq, 0x38
got_import vec3fDistanceSquaredXZ, 0x3C
got_import bitTableSet, 0x40
got_import D_8008C958, 0x44
got_import objAdvanceAnim, 0x48
got_import objDrawModel, 0x4C
got_import objGetAttachPoint, 0x50
got_import dllFree, 0x54
got_import objFreeObjectType, 0x58
got_import objFindJoint, 0x5C
got_import joyClampStickX, 0x60
got_import joyGetButtons, 0x64
got_import joyGetReleased, 0x68
got_import joyGetPressed, 0x6C
got_import sqrtf, 0x70
got_import arctan2f, 0x74
got_import mathSinF, 0x78
got_import mathCosF, 0x7C
got_import objNewPlacement, 0x80
got_import objSetupObject, 0x84
got_import mathRnd, 0x88
got_import objMove, 0x8C
got_import objSetAttack, 0x90
got_import objFreeObject, 0x94
got_import gDLL_modgfx, 0x98
got_import gDLL_expgfx, 0x9C
dll_gp_relocs
    .word DIMCannon_setup
    .word DIMCannon_control
    .word DIMCannon_print
    .word DIMCannon_free
    .word DIMCannon_seqCallback
    .word DIMCannon_aimAt
    .word DIMCannon_fire
    .word DIMCannon_setupBall
    .word DIMCannon_updateBall
    .word DIMCannon_freeBall
    .word DIMCannon_explode
dll_data_relocs
dll_got_end

dll_text

glabel DIMCannon_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel DIMCannon_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel DIMCannon_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x28
/* 0028 */ sw     $s0, 0x14($sp)
/* 002C */ or     $s0, $a0, $zero
/* 0030 */ sw     $ra, 0x1C($sp)
/* 0034 */ sw     $gp, 0x18($sp)
/* 0038 */ sw     $a1, 0x2C($sp)
/* 003C */ sw     $a2, 0x30($sp)
/* 0040 */ lw     $t9, GOT_objAllocMessages($gp)
/* 0044 */ or     $a0, $s0, $zero
/* 0048 */ addiu  $a1, $zero, 0x4
/* 004C */ jalr   $t9
/* 0050 */ nop
/* 0054 */ lh     $t6, 0x46($s0)
/* 0058 */ addiu  $at, $zero, 0x1D6
/* 005C */ lw     $gp, 0x18($sp)
/* 0060 */ bne    $t6, $at, .L88
/* 0064 */ nop
/* 0068 */ lw     $t9, GOT_text($gp)
/* 006C */ or     $a0, $s0, $zero
/* 0070 */ lw     $a1, 0x2C($sp)
/* 0074 */ addiu  $t9, $t9, %lo(DIMCannon_setupBall)
/* 0078 */ jalr   $t9
/* 007C */ nop
/* 0080 */ b      .L144
/* 0084 */ lw     $gp, 0x18($sp)
.L88:
/* 0088 */ lw     $t9, GOT_objSetOrder($gp)
/* 008C */ or     $a0, $s0, $zero
/* 0090 */ addiu  $a1, $zero, 0x5A
/* 0094 */ jalr   $t9
/* 0098 */ nop
/* 009C */ lw     $t7, 0xB8($s0)
/* 00A0 */ lw     $gp, 0x18($sp)
/* 00A4 */ addiu  $a0, $zero, 0x1021
/* 00A8 */ sw     $t7, 0x24($sp)
/* 00AC */ lbu    $t8, 0xAF($s0)
/* 00B0 */ lw     $t0, GOT_text($gp)
/* 00B4 */ addiu  $a1, $zero, 0x1
/* 00B8 */ ori    $t9, $t8, 0x8
/* 00BC */ addiu  $t0, $t0, %lo(DIMCannon_seqCallback)
/* 00C0 */ sb     $t9, 0xAF($s0)
/* 00C4 */ sw     $t0, 0xBC($s0)
/* 00C8 */ lw     $t1, 0x2C($sp)
/* 00CC */ lb     $t2, 0x28($t1)
/* 00D0 */ sll    $t3, $t2, 8
/* 00D4 */ sh     $t3, 0x0($s0)
/* 00D8 */ lw     $t9, GOT_dllLoad($gp)
/* 00DC */ jalr   $t9
/* 00E0 */ nop
/* 00E4 */ lw     $gp, 0x18($sp)
/* 00E8 */ lw     $t4, 0x2C($sp)
/* 00EC */ lw     $at, GOT_data($gp)
/* 00F0 */ lw     $t9, GOT_bitTableGet($gp)
/* 00F4 */ sw     $v0, %lo(data_0)($at)
/* 00F8 */ jalr   $t9
/* 00FC */ lh     $a0, 0x1A($t4)
/* 0100 */ beqz   $v0, .L120
/* 0104 */ lw     $gp, 0x18($sp)
/* 0108 */ lw     $v0, 0x24($sp)
/* 010C */ addiu  $t5, $zero, 0x3C
/* 0110 */ addiu  $t6, $zero, 0x5
/* 0114 */ sb     $t5, 0x27($v0)
/* 0118 */ b      .L144
/* 011C */ sb     $t6, 0x24($v0)
.L120:
/* 0120 */ lw     $t9, GOT_bitTableGet($gp)
/* 0124 */ lw     $t7, 0x2C($sp)
/* 0128 */ jalr   $t9
/* 012C */ lh     $a0, 0x1C($t7)
/* 0130 */ beqz   $v0, .L144
/* 0134 */ lw     $gp, 0x18($sp)
/* 0138 */ lw     $t9, 0x24($sp)
/* 013C */ addiu  $t8, $zero, 0x4
/* 0140 */ sb     $t8, 0x24($t9)
.L144:
/* 0144 */ lw     $t9, GOT_objAddObjectType($gp)
/* 0148 */ or     $a0, $s0, $zero
/* 014C */ addiu  $a1, $zero, 0x4
/* 0150 */ jalr   $t9
/* 0154 */ nop
/* 0158 */ lhu    $t0, 0xB0($s0)
/* 015C */ lw     $gp, 0x18($sp)
/* 0160 */ ori    $t1, $t0, 0x2000
/* 0164 */ sh     $t1, 0xB0($s0)
/* 0168 */ lw     $ra, 0x1C($sp)
/* 016C */ lw     $s0, 0x14($sp)
/* 0170 */ jr     $ra
/* 0174 */ addiu  $sp, $sp, 0x28

# export 1
glabel DIMCannon_control
/* 0178 */ lui    $gp, 0x0
/* 017C */ ori    $gp, $gp, 0x0
/* 0180 */ nop
/* 0184 */ addiu  $sp, $sp, -0x58
/* 0188 */ sw     $ra, 0x2C($sp)
/* 018C */ sw     $gp, 0x28($sp)
/* 0190 */ sw     $s0, 0x24($sp)
/* 0194 */ sw     $a0, 0x58($sp)
/* 0198 */ lw     $t6, 0x58($sp)
/* 019C */ lw     $t9, GOT_objGetSidekick($gp)
/* 01A0 */ lw     $t7, 0x4C($t6)
/* 01A4 */ jalr   $t9
/* 01A8 */ sw     $t7, 0x50($sp)
/* 01AC */ lw     $t8, 0x58($sp)
/* 01B0 */ addiu  $at, $zero, 0x1D6
/* 01B4 */ lw     $gp, 0x28($sp)
/* 01B8 */ lh     $t9, 0x46($t8)
/* 01BC */ or     $a3, $v0, $zero
/* 01C0 */ lw     $t0, 0x58($sp)
/* 01C4 */ bnel   $t9, $at, .L1EC
/* 01C8 */ lbu    $t1, 0xAF($t0)
/* 01CC */ lw     $t9, GOT_text($gp)
/* 01D0 */ or     $a0, $t8, $zero
/* 01D4 */ addiu  $t9, $t9, %lo(DIMCannon_updateBall)
/* 01D8 */ jalr   $t9
/* 01DC */ nop
/* 01E0 */ b      .L8DC
/* 01E4 */ lw     $gp, 0x28($sp)
/* 01E8 */ lbu    $t1, 0xAF($t0)
.L1EC:
/* 01EC */ lw     $t3, 0x50($sp)
/* 01F0 */ andi   $t2, $t1, 0x8
/* 01F4 */ beql   $t2, $zero, .L230
/* 01F8 */ lw     $t7, 0x58($sp)
/* 01FC */ lw     $t9, GOT_bitTableGet($gp)
/* 0200 */ lh     $a0, 0x1A($t3)
/* 0204 */ sw     $a3, 0x48($sp)
/* 0208 */ jalr   $t9
/* 020C */ nop
/* 0210 */ lw     $gp, 0x28($sp)
/* 0214 */ beqz   $v0, .L22C
/* 0218 */ lw     $a3, 0x48($sp)
/* 021C */ lw     $t4, 0x58($sp)
/* 0220 */ lbu    $t5, 0xAF($t4)
/* 0224 */ andi   $t6, $t5, 0xFFF7
/* 0228 */ sb     $t6, 0xAF($t4)
.L22C:
/* 022C */ lw     $t7, 0x58($sp)
.L230:
/* 0230 */ andi   $v0, $zero, 0xFF
/* 0234 */ beqz   $a3, .L2E4
/* 0238 */ lw     $s0, 0xB8($t7)
/* 023C */ sw     $a3, 0x48($sp)
/* 0240 */ lw     $t9, 0x68($a3)
/* 0244 */ or     $a0, $a3, $zero
/* 0248 */ lw     $t8, 0x0($t9)
/* 024C */ lw     $t9, 0x64($t8)
/* 0250 */ jalr   $t9
/* 0254 */ nop
/* 0258 */ lbu    $t0, 0x24($s0)
/* 025C */ lw     $gp, 0x28($sp)
/* 0260 */ lw     $a3, 0x48($sp)
/* 0264 */ addiu  $at, $zero, 0x6
/* 0268 */ beq    $t0, $at, .L2A0
/* 026C */ sb     $v0, 0x26($s0)
/* 0270 */ sw     $a3, 0x48($sp)
/* 0274 */ lw     $t1, 0x68($a3)
/* 0278 */ or     $a0, $a3, $zero
/* 027C */ addiu  $a1, $zero, 0x2
/* 0280 */ lw     $t2, 0x0($t1)
/* 0284 */ lw     $t9, 0x3C($t2)
/* 0288 */ jalr   $t9
/* 028C */ nop
/* 0290 */ lw     $gp, 0x28($sp)
/* 0294 */ lw     $a3, 0x48($sp)
/* 0298 */ b      .L2E8
/* 029C */ lbu    $v0, 0x26($s0)
.L2A0:
/* 02A0 */ lbu    $v0, 0x26($s0)
/* 02A4 */ beqz   $v0, .L2E8
/* 02A8 */ nop
/* 02AC */ sw     $a3, 0x48($sp)
/* 02B0 */ lw     $t3, 0x68($a3)
/* 02B4 */ or     $a0, $a3, $zero
/* 02B8 */ or     $a1, $zero, $zero
/* 02BC */ lw     $t5, 0x0($t3)
/* 02C0 */ or     $a2, $zero, $zero
/* 02C4 */ lw     $t9, 0x58($t5)
/* 02C8 */ jalr   $t9
/* 02CC */ nop
/* 02D0 */ lw     $gp, 0x28($sp)
/* 02D4 */ lw     $a3, 0x48($sp)
/* 02D8 */ sb     $zero, 0x26($s0)
/* 02DC */ b      .L2E8
/* 02E0 */ andi   $v0, $zero, 0xFF
.L2E4:
/* 02E4 */ sb     $zero, 0x26($s0)
.L2E8:
/* 02E8 */ beqz   $v0, .L2F8
/* 02EC */ nop
/* 02F0 */ b      .L33C
/* 02F4 */ sw     $a3, 0x0($s0)
.L2F8:
/* 02F8 */ lw     $t9, GOT_objGetPlayer($gp)
/* 02FC */ jalr   $t9
/* 0300 */ nop
/* 0304 */ sw     $v0, 0x4C($sp)
/* 0308 */ lw     $t6, 0x68($v0)
/* 030C */ lw     $gp, 0x28($sp)
/* 0310 */ or     $a0, $v0, $zero
/* 0314 */ lw     $t4, 0x0($t6)
/* 0318 */ lw     $t9, 0x20($t4)
/* 031C */ jalr   $t9
/* 0320 */ nop
/* 0324 */ beqz   $v0, .L334
/* 0328 */ lw     $gp, 0x28($sp)
/* 032C */ b      .L33C
/* 0330 */ sw     $zero, 0x0($s0)
.L334:
/* 0334 */ lw     $t7, 0x4C($sp)
/* 0338 */ sw     $t7, 0x0($s0)
.L33C:
/* 033C */ lw     $t8, 0x58($sp)
/* 0340 */ addiu  $at, $zero, 0x1
/* 0344 */ lh     $t0, 0xA0($t8)
/* 0348 */ bne    $t0, $at, .L384
/* 034C */ lui    $at, 0x3F80
/* 0350 */ mtc1   $at, $f6
/* 0354 */ lwc1   $f4, 0x98($t8)
/* 0358 */ or     $a0, $t8, $zero
/* 035C */ c.le.s $f6, $f4
/* 0360 */ nop
/* 0364 */ bc1fl  .L388
/* 0368 */ lw     $t1, 0x58($sp)
/* 036C */ lw     $t9, GOT_objSetAnim($gp)
/* 0370 */ or     $a1, $zero, $zero
/* 0374 */ addiu  $a2, $zero, 0x0
/* 0378 */ jalr   $t9
/* 037C */ or     $a3, $zero, $zero
/* 0380 */ lw     $gp, 0x28($sp)
.L384:
/* 0384 */ lw     $t1, 0x58($sp)
.L388:
/* 0388 */ lh     $t2, 0x6($t1)
/* 038C */ andi   $t3, $t2, 0xBFFF
/* 0390 */ sh     $t3, 0x6($t1)
/* 0394 */ lbu    $t5, 0x24($s0)
/* 0398 */ addiu  $t6, $t5, -0x1
/* 039C */ sltiu  $at, $t6, 0x6
/* 03A0 */ beql   $at, $zero, .L890
/* 03A4 */ lw     $t7, 0x58($sp)
/* 03A8 */ lw     $at, GOT_ro($gp)
/* 03AC */ sll    $t6, $t6, 2
/* 03B0 */ addu   $at, $at, $t6
/* 03B4 */ lw     $t6, %lo(jtbl_0)($at)
/* 03B8 */ addu   $t6, $t6, $gp
/* 03BC */ jr     $t6
/* 03C0 */ nop
.L3C4:
/* 03C4 */ lb     $v0, 0x27($s0)
/* 03C8 */ lw     $t7, 0x58($sp)
/* 03CC */ blezl  $v0, .L3EC
/* 03D0 */ lbu    $t0, 0xAF($t7)
/* 03D4 */ lw     $t4, GOT_D_8008C950($gp)
/* 03D8 */ lbu    $t4, 0x0($t4)
/* 03DC */ subu   $t9, $v0, $t4
/* 03E0 */ b      .L484
/* 03E4 */ sb     $t9, 0x27($s0)
/* 03E8 */ lbu    $t0, 0xAF($t7)
.L3EC:
/* 03EC */ addiu  $t2, $sp, 0x3C
/* 03F0 */ addiu  $t3, $zero, 0x32
/* 03F4 */ andi   $t8, $t0, 0x1
/* 03F8 */ beqz   $t8, .L484
/* 03FC */ addiu  $t1, $zero, 0xFF
/* 0400 */ lw     $t5, GOT_gDLL_camcontrol($gp)
/* 0404 */ sw     $t7, 0x3C($sp)
/* 0408 */ sw     $t2, 0x10($sp)
/* 040C */ lw     $t5, 0x0($t5)
/* 0410 */ sw     $t3, 0x14($sp)
/* 0414 */ sw     $t1, 0x18($sp)
/* 0418 */ lw     $t6, 0x0($t5)
/* 041C */ addiu  $a0, $zero, 0x63
/* 0420 */ addiu  $a1, $zero, 0x1
/* 0424 */ lw     $t9, 0x1C($t6)  # gDLL_camcontrol[6]
/* 0428 */ or     $a2, $zero, $zero
/* 042C */ addiu  $a3, $zero, 0x4
/* 0430 */ jalr   $t9
/* 0434 */ nop
/* 0438 */ lw     $gp, 0x28($sp)
/* 043C */ addiu  $t4, $zero, 0x3
/* 0440 */ sb     $t4, 0x24($s0)
/* 0444 */ lw     $t0, GOT_gDLL_animseq($gp)
/* 0448 */ lw     $a1, 0x58($sp)
/* 044C */ or     $a0, $zero, $zero
/* 0450 */ lw     $t0, 0x0($t0)
/* 0454 */ addiu  $a2, $zero, -0x1
/* 0458 */ lw     $t8, 0x0($t0)
/* 045C */ lw     $t9, 0x48($t8)  # gDLL_animseq[17]
/* 0460 */ jalr   $t9
/* 0464 */ nop
/* 0468 */ lw     $gp, 0x28($sp)
/* 046C */ addiu  $t7, $zero, 0x3C
/* 0470 */ sb     $t7, 0x27($s0)
/* 0474 */ lw     $t2, 0x58($sp)
/* 0478 */ lbu    $t3, 0xAF($t2)
/* 047C */ ori    $t1, $t3, 0x8
/* 0480 */ sb     $t1, 0xAF($t2)
.L484:
/* 0484 */ sb     $zero, 0x25($s0)
/* 0488 */ sh     $zero, 0x20($s0)
/* 048C */ b      .L88C
/* 0490 */ sh     $zero, 0x22($s0)
.L494:
/* 0494 */ lw     $t9, GOT_text($gp)
/* 0498 */ lwc1   $f8, 0x10($s0)
/* 049C */ lw     $a1, 0x4($s0)
/* 04A0 */ lw     $a2, 0x8($s0)
/* 04A4 */ lw     $a3, 0xC($s0)
/* 04A8 */ addiu  $t9, $t9, %lo(DIMCannon_aimAt)
/* 04AC */ lw     $a0, 0x58($sp)
/* 04B0 */ jalr   $t9
/* 04B4 */ swc1   $f8, 0x10($sp)
/* 04B8 */ lw     $gp, 0x28($sp)
/* 04BC */ lw     $t5, 0x50($sp)
/* 04C0 */ lw     $t9, GOT_bitTableGet($gp)
/* 04C4 */ lh     $a0, 0x1A($t5)
/* 04C8 */ jalr   $t9
/* 04CC */ nop
/* 04D0 */ beqz   $v0, .L4E4
/* 04D4 */ lw     $gp, 0x28($sp)
/* 04D8 */ addiu  $t6, $zero, 0x5
/* 04DC */ b      .L564
/* 04E0 */ sb     $t6, 0x24($s0)
.L4E4:
/* 04E4 */ lw     $t4, 0x0($s0)
/* 04E8 */ beql   $t4, $zero, .L568
/* 04EC */ sb     $zero, 0x25($s0)
/* 04F0 */ lw     $t9, GOT_bitTableGet($gp)
/* 04F4 */ lw     $t0, 0x50($sp)
/* 04F8 */ jalr   $t9
/* 04FC */ lh     $a0, 0x1E($t0)
/* 0500 */ bnez   $v0, .L564
/* 0504 */ lw     $gp, 0x28($sp)
/* 0508 */ lw     $t9, GOT_vec3fDistanceSquaredXZ($gp)
/* 050C */ lw     $a0, 0x58($sp)
/* 0510 */ lw     $a1, 0x0($s0)
/* 0514 */ addiu  $a0, $a0, 0x18
/* 0518 */ jalr   $t9
/* 051C */ addiu  $a1, $a1, 0x18
/* 0520 */ lw     $t8, 0x50($sp)
/* 0524 */ lw     $gp, 0x28($sp)
/* 0528 */ addiu  $t7, $zero, 0x1
/* 052C */ lh     $t9, 0x26($t8)
/* 0530 */ lw     $at, GOT_ro($gp)
/* 0534 */ mtc1   $t9, $f10
/* 0538 */ lwc1   $f18, %lo(ro_18)($at)
/* 053C */ lui    $at, 0x42C8
/* 0540 */ cvt.s.w $f16, $f10
/* 0544 */ mtc1   $at, $f6
/* 0548 */ mul.s  $f4, $f16, $f18
/* 054C */ div.s  $f8, $f4, $f6
/* 0550 */ c.lt.s $f0, $f8
/* 0554 */ nop
/* 0558 */ bc1fl  .L568
/* 055C */ sb     $zero, 0x25($s0)
/* 0560 */ sb     $t7, 0x24($s0)
.L564:
/* 0564 */ sb     $zero, 0x25($s0)
.L568:
/* 0568 */ sh     $zero, 0x20($s0)
/* 056C */ b      .L88C
/* 0570 */ sh     $zero, 0x22($s0)
.L574:
/* 0574 */ lw     $t9, GOT_bitTableGet($gp)
/* 0578 */ lw     $t3, 0x50($sp)
/* 057C */ jalr   $t9
/* 0580 */ lh     $a0, 0x1A($t3)
/* 0584 */ beqz   $v0, .L598
/* 0588 */ lw     $gp, 0x28($sp)
/* 058C */ addiu  $t1, $zero, 0x5
/* 0590 */ b      .L88C
/* 0594 */ sb     $t1, 0x24($s0)
.L598:
/* 0598 */ lw     $t9, GOT_bitTableGet($gp)
/* 059C */ lw     $t2, 0x50($sp)
/* 05A0 */ jalr   $t9
/* 05A4 */ lh     $a0, 0x1E($t2)
/* 05A8 */ beqz   $v0, .L5BC
/* 05AC */ lw     $gp, 0x28($sp)
/* 05B0 */ addiu  $t5, $zero, 0x4
/* 05B4 */ b      .L88C
/* 05B8 */ sb     $t5, 0x24($s0)
.L5BC:
/* 05BC */ lw     $v0, 0x0($s0)
/* 05C0 */ addiu  $t7, $zero, 0x4
/* 05C4 */ beqz   $v0, .L754
/* 05C8 */ nop
/* 05CC */ lwc1   $f10, 0xC($v0)
/* 05D0 */ lh     $v1, 0x20($s0)
/* 05D4 */ swc1   $f10, 0x4($s0)
/* 05D8 */ lwc1   $f16, 0x10($v0)
/* 05DC */ swc1   $f16, 0x8($s0)
/* 05E0 */ lwc1   $f18, 0x14($v0)
/* 05E4 */ blez   $v1, .L5FC
/* 05E8 */ swc1   $f18, 0xC($s0)
/* 05EC */ lw     $t6, GOT_D_8008C950($gp)
/* 05F0 */ lbu    $t6, 0x0($t6)
/* 05F4 */ subu   $t4, $v1, $t6
/* 05F8 */ sh     $t4, 0x20($s0)
.L5FC:
/* 05FC */ lh     $v0, 0x22($s0)
/* 0600 */ blez   $v0, .L618
/* 0604 */ nop
/* 0608 */ lw     $t0, GOT_D_8008C950($gp)
/* 060C */ lbu    $t0, 0x0($t0)
/* 0610 */ subu   $t8, $v0, $t0
/* 0614 */ sh     $t8, 0x22($s0)
.L618:
/* 0618 */ lw     $t9, GOT_vec3fDistanceSquaredXZ($gp)
/* 061C */ lw     $a0, 0x58($sp)
/* 0620 */ lw     $a1, 0x0($s0)
/* 0624 */ addiu  $a0, $a0, 0x18
/* 0628 */ jalr   $t9
/* 062C */ addiu  $a1, $a1, 0x18
/* 0630 */ lw     $gp, 0x28($sp)
/* 0634 */ swc1   $f0, 0x10($s0)
/* 0638 */ lw     $t9, 0x50($sp)
/* 063C */ lw     $a0, 0x58($sp)
/* 0640 */ lbu    $v0, 0x2B($t9)
/* 0644 */ multu  $v0, $v0
/* 0648 */ mflo   $t7
/* 064C */ mtc1   $t7, $f4
/* 0650 */ nop
/* 0654 */ cvt.s.w $f6, $f4
/* 0658 */ c.lt.s $f0, $f6
/* 065C */ nop
/* 0660 */ bc1f   .L6D0
/* 0664 */ nop
/* 0668 */ lbu    $t3, 0x26($s0)
/* 066C */ bnez   $t3, .L6D0
/* 0670 */ nop
/* 0674 */ lw     $t9, GOT_objGetSidekick($gp)
/* 0678 */ jalr   $t9
/* 067C */ nop
/* 0680 */ beqz   $v0, .L6AC
/* 0684 */ lw     $gp, 0x28($sp)
/* 0688 */ lw     $t1, 0x68($v0)
/* 068C */ or     $a0, $v0, $zero
/* 0690 */ or     $a1, $zero, $zero
/* 0694 */ lw     $t2, 0x0($t1)
/* 0698 */ or     $a2, $zero, $zero
/* 069C */ lw     $t9, 0x58($t2)
/* 06A0 */ jalr   $t9
/* 06A4 */ nop
/* 06A8 */ lw     $gp, 0x28($sp)
.L6AC:
/* 06AC */ lw     $t9, GOT_bitTableSet($gp)
/* 06B0 */ lw     $t5, 0x50($sp)
/* 06B4 */ addiu  $a1, $zero, 0x1
/* 06B8 */ jalr   $t9
/* 06BC */ lh     $a0, 0x20($t5)
/* 06C0 */ lw     $gp, 0x28($sp)
/* 06C4 */ addiu  $t6, $zero, 0x6
/* 06C8 */ b      .L88C
/* 06CC */ sb     $t6, 0x24($s0)
.L6D0:
/* 06D0 */ lw     $t9, GOT_text($gp)
/* 06D4 */ lwc1   $f8, 0x10($s0)
/* 06D8 */ lw     $a1, 0x4($s0)
/* 06DC */ lw     $a2, 0x8($s0)
/* 06E0 */ lw     $a3, 0xC($s0)
/* 06E4 */ addiu  $t9, $t9, %lo(DIMCannon_aimAt)
/* 06E8 */ jalr   $t9
/* 06EC */ swc1   $f8, 0x10($sp)
/* 06F0 */ lw     $gp, 0x28($sp)
/* 06F4 */ lw     $a0, 0x58($sp)
/* 06F8 */ lw     $t9, GOT_text($gp)
/* 06FC */ addiu  $t9, $t9, %lo(DIMCannon_fire)
/* 0700 */ jalr   $t9
/* 0704 */ nop
/* 0708 */ lw     $t4, 0x50($sp)
/* 070C */ lw     $gp, 0x28($sp)
/* 0710 */ addiu  $t8, $zero, 0x4
/* 0714 */ lh     $t0, 0x26($t4)
/* 0718 */ lw     $at, GOT_ro($gp)
/* 071C */ mtc1   $t0, $f10
/* 0720 */ lwc1   $f18, %lo(ro_1C)($at)
/* 0724 */ lui    $at, 0x42C8
/* 0728 */ cvt.s.w $f16, $f10
/* 072C */ mtc1   $at, $f6
/* 0730 */ lwc1   $f10, 0x10($s0)
/* 0734 */ mul.s  $f4, $f16, $f18
/* 0738 */ div.s  $f8, $f4, $f6
/* 073C */ c.lt.s $f8, $f10
/* 0740 */ nop
/* 0744 */ bc1fl  .L890
/* 0748 */ lw     $t7, 0x58($sp)
/* 074C */ b      .L88C
/* 0750 */ sb     $t8, 0x24($s0)
.L754:
/* 0754 */ b      .L88C
/* 0758 */ sb     $t7, 0x24($s0)
.L75C:
/* 075C */ lw     $v0, 0x0($s0)
/* 0760 */ beql   $v0, $zero, .L890
/* 0764 */ lw     $t7, 0x58($sp)
/* 0768 */ lwc1   $f16, 0xC($v0)
/* 076C */ addiu  $a1, $v0, 0x18
/* 0770 */ swc1   $f16, 0x4($s0)
/* 0774 */ lwc1   $f18, 0x10($v0)
/* 0778 */ swc1   $f18, 0x8($s0)
/* 077C */ lwc1   $f4, 0x14($v0)
/* 0780 */ swc1   $f4, 0xC($s0)
/* 0784 */ lw     $t9, GOT_vec3fDistanceSquaredXZ($gp)
/* 0788 */ lw     $a0, 0x58($sp)
/* 078C */ jalr   $t9
/* 0790 */ addiu  $a0, $a0, 0x18
/* 0794 */ lw     $v0, 0x50($sp)
/* 0798 */ lw     $gp, 0x28($sp)
/* 079C */ swc1   $f0, 0x10($s0)
/* 07A0 */ lh     $t3, 0x26($v0)
/* 07A4 */ lw     $at, GOT_ro($gp)
/* 07A8 */ mtc1   $t3, $f6
/* 07AC */ lwc1   $f10, %lo(ro_20)($at)
/* 07B0 */ lui    $at, 0x42C8
/* 07B4 */ cvt.s.w $f8, $f6
/* 07B8 */ mtc1   $at, $f18
/* 07BC */ mul.s  $f16, $f8, $f10
/* 07C0 */ div.s  $f4, $f16, $f18
/* 07C4 */ c.lt.s $f4, $f0
/* 07C8 */ nop
/* 07CC */ bc1fl  .L890
/* 07D0 */ lw     $t7, 0x58($sp)
/* 07D4 */ lw     $t9, GOT_bitTableSet($gp)
/* 07D8 */ lh     $a0, 0x22($v0)
/* 07DC */ addiu  $a1, $zero, 0x1
/* 07E0 */ jalr   $t9
/* 07E4 */ nop
/* 07E8 */ lw     $gp, 0x28($sp)
/* 07EC */ addiu  $t1, $zero, 0x1
/* 07F0 */ b      .L88C
/* 07F4 */ sb     $t1, 0x24($s0)
.L7F8:
/* 07F8 */ lw     $t2, 0x50($sp)
/* 07FC */ lwc1   $f6, 0x10($s0)
/* 0800 */ lbu    $v0, 0x2B($t2)
/* 0804 */ multu  $v0, $v0
/* 0808 */ mflo   $t9
/* 080C */ mtc1   $t9, $f8
/* 0810 */ nop
/* 0814 */ cvt.s.w $f10, $f8
/* 0818 */ c.lt.s $f6, $f10
/* 081C */ nop
/* 0820 */ bc1fl  .L890
/* 0824 */ lw     $t7, 0x58($sp)
/* 0828 */ lbu    $t5, 0x26($s0)
/* 082C */ bnel   $t5, $zero, .L890
/* 0830 */ lw     $t7, 0x58($sp)
/* 0834 */ lw     $t9, GOT_objGetSidekick($gp)
/* 0838 */ jalr   $t9
/* 083C */ nop
/* 0840 */ beqz   $v0, .L86C
/* 0844 */ lw     $gp, 0x28($sp)
/* 0848 */ lw     $t6, 0x68($v0)
/* 084C */ or     $a0, $v0, $zero
/* 0850 */ or     $a1, $zero, $zero
/* 0854 */ lw     $t4, 0x0($t6)
/* 0858 */ or     $a2, $zero, $zero
/* 085C */ lw     $t9, 0x58($t4)
/* 0860 */ jalr   $t9
/* 0864 */ nop
/* 0868 */ lw     $gp, 0x28($sp)
.L86C:
/* 086C */ lw     $t9, GOT_bitTableSet($gp)
/* 0870 */ lw     $t0, 0x50($sp)
/* 0874 */ addiu  $a1, $zero, 0x1
/* 0878 */ jalr   $t9
/* 087C */ lh     $a0, 0x20($t0)
/* 0880 */ lw     $gp, 0x28($sp)
/* 0884 */ addiu  $t8, $zero, 0x6
/* 0888 */ sb     $t8, 0x24($s0)
.L88C:
/* 088C */ lw     $t7, 0x58($sp)
.L890:
/* 0890 */ addiu  $at, $zero, 0x1
/* 0894 */ lw     $a0, 0x58($sp)
/* 0898 */ lh     $v0, 0xA0($t7)
/* 089C */ or     $a3, $zero, $zero
/* 08A0 */ beqz   $v0, .L8B0
/* 08A4 */ nop
/* 08A8 */ beq    $v0, $at, .L8BC
/* 08AC */ nop
.L8B0:
/* 08B0 */ lw     $at, GOT_ro($gp)
/* 08B4 */ b      .L8C4
/* 08B8 */ lwc1   $f0, %lo(ro_24)($at)
.L8BC:
/* 08BC */ lw     $at, GOT_ro($gp)
/* 08C0 */ lwc1   $f0, %lo(ro_28)($at)
.L8C4:
/* 08C4 */ lw     $t9, GOT_objAdvanceAnim($gp)
/* 08C8 */ lw     $a2, GOT_D_8008C958($gp)
/* 08CC */ mfc1   $a1, $f0
/* 08D0 */ jalr   $t9
/* 08D4 */ lw     $a2, 0x0($a2)
/* 08D8 */ lw     $gp, 0x28($sp)
.L8DC:
/* 08DC */ lw     $ra, 0x2C($sp)
/* 08E0 */ lw     $s0, 0x24($sp)
/* 08E4 */ addiu  $sp, $sp, 0x58
/* 08E8 */ jr     $ra
/* 08EC */ nop

# export 2
glabel DIMCannon_update
/* 08F0 */ sw     $a0, 0x0($sp)
/* 08F4 */ jr     $ra
/* 08F8 */ nop

# export 3
glabel DIMCannon_print
/* 08FC */ lui    $gp, 0x0
/* 0900 */ ori    $gp, $gp, 0x0
/* 0904 */ nop
/* 0908 */ addiu  $sp, $sp, -0x30
/* 090C */ sw     $ra, 0x24($sp)
/* 0910 */ sw     $gp, 0x20($sp)
/* 0914 */ lh     $t6, 0x46($a0)
/* 0918 */ addiu  $at, $zero, 0x1D6
/* 091C */ lb     $t7, 0x47($sp)
/* 0920 */ beq    $t6, $at, .L988
/* 0924 */ lb     $t0, 0x47($sp)
/* 0928 */ beqz   $t7, .L9AC
/* 092C */ lw     $v0, 0xB8($a0)
/* 0930 */ lw     $t9, GOT_objDrawModel($gp)
/* 0934 */ lui    $at, 0x3F80
/* 0938 */ mtc1   $at, $f4
/* 093C */ lw     $t8, 0x40($sp)
/* 0940 */ sw     $v0, 0x2C($sp)
/* 0944 */ sw     $a0, 0x30($sp)
/* 0948 */ sw     $t8, 0x10($sp)
/* 094C */ jalr   $t9
/* 0950 */ swc1   $f4, 0x14($sp)
/* 0954 */ lw     $v0, 0x2C($sp)
/* 0958 */ lw     $gp, 0x20($sp)
/* 095C */ lw     $a0, 0x30($sp)
/* 0960 */ addiu  $t9, $v0, 0x1C
/* 0964 */ sw     $t9, 0x10($sp)
/* 0968 */ lw     $t9, GOT_objGetAttachPoint($gp)
/* 096C */ addiu  $a1, $zero, 0x1
/* 0970 */ sw     $zero, 0x14($sp)
/* 0974 */ addiu  $a2, $v0, 0x14
/* 0978 */ jalr   $t9
/* 097C */ addiu  $a3, $v0, 0x18
/* 0980 */ b      .L9AC
/* 0984 */ lw     $gp, 0x20($sp)
.L988:
/* 0988 */ beqz   $t0, .L9AC
/* 098C */ lw     $t1, 0x40($sp)
/* 0990 */ lw     $t9, GOT_objDrawModel($gp)
/* 0994 */ lui    $at, 0x3F80
/* 0998 */ mtc1   $at, $f18
/* 099C */ sw     $t1, 0x10($sp)
/* 09A0 */ jalr   $t9
/* 09A4 */ swc1   $f18, 0x14($sp)
/* 09A8 */ lw     $gp, 0x20($sp)
.L9AC:
/* 09AC */ lw     $ra, 0x24($sp)
/* 09B0 */ addiu  $sp, $sp, 0x30
/* 09B4 */ jr     $ra
/* 09B8 */ nop

# export 4
glabel DIMCannon_free
/* 09BC */ lui    $gp, 0x0
/* 09C0 */ ori    $gp, $gp, 0x0
/* 09C4 */ nop
/* 09C8 */ addiu  $sp, $sp, -0x20
/* 09CC */ sw     $ra, 0x1C($sp)
/* 09D0 */ sw     $gp, 0x18($sp)
/* 09D4 */ sw     $a0, 0x20($sp)
/* 09D8 */ sw     $a1, 0x24($sp)
/* 09DC */ lw     $t6, 0x20($sp)
/* 09E0 */ addiu  $at, $zero, 0x1D6
/* 09E4 */ lh     $t7, 0x46($t6)
/* 09E8 */ bne    $t7, $at, .LA0C
/* 09EC */ nop
/* 09F0 */ lw     $t9, GOT_text($gp)
/* 09F4 */ or     $a0, $t6, $zero
/* 09F8 */ addiu  $t9, $t9, %lo(DIMCannon_freeBall)
/* 09FC */ jalr   $t9
/* 0A00 */ nop
/* 0A04 */ b      .LA20
/* 0A08 */ lw     $gp, 0x18($sp)
.LA0C:
/* 0A0C */ lw     $t9, GOT_dllFree($gp)
/* 0A10 */ lw     $a0, GOT_data($gp)
/* 0A14 */ jalr   $t9
/* 0A18 */ lw     $a0, %lo(data_0)($a0)
/* 0A1C */ lw     $gp, 0x18($sp)
.LA20:
/* 0A20 */ lw     $t9, GOT_objFreeObjectType($gp)
/* 0A24 */ lw     $a0, 0x20($sp)
/* 0A28 */ addiu  $a1, $zero, 0x4
/* 0A2C */ jalr   $t9
/* 0A30 */ nop
/* 0A34 */ lw     $gp, 0x18($sp)
/* 0A38 */ lw     $ra, 0x1C($sp)
/* 0A3C */ addiu  $sp, $sp, 0x20
/* 0A40 */ jr     $ra
/* 0A44 */ nop

# export 5
glabel DIMCannon_getModelFlags
/* 0A48 */ lh     $t6, 0x46($a0)
/* 0A4C */ addiu  $at, $zero, 0x1D6
/* 0A50 */ or     $v0, $zero, $zero
/* 0A54 */ bne    $t6, $at, .LA64
/* 0A58 */ nop
/* 0A5C */ jr     $ra
/* 0A60 */ or     $v0, $zero, $zero
.LA64:
/* 0A64 */ jr     $ra
/* 0A68 */ nop

# export 6
glabel DIMCannon_getStateSize
/* 0A6C */ sw     $a1, 0x4($sp)
/* 0A70 */ lh     $t6, 0x46($a0)
/* 0A74 */ addiu  $at, $zero, 0x1D6
/* 0A78 */ addiu  $v0, $zero, 0x28
/* 0A7C */ bne    $t6, $at, .LA8C
/* 0A80 */ nop
/* 0A84 */ jr     $ra
/* 0A88 */ addiu  $v0, $zero, 0x1
.LA8C:
/* 0A8C */ jr     $ra
/* 0A90 */ nop

# The player works the cannon: stick turns, hold A to raise, let go to fire, Z ends.
glabel DIMCannon_seqCallback
/* 0A94 */ lui    $gp, 0x0
/* 0A98 */ ori    $gp, $gp, 0x0
/* 0A9C */ nop
/* 0AA0 */ addiu  $sp, $sp, -0x48
/* 0AA4 */ sw     $a3, 0x54($sp)
/* 0AA8 */ or     $a3, $a0, $zero
/* 0AAC */ sw     $ra, 0x2C($sp)
/* 0AB0 */ sw     $gp, 0x28($sp)
/* 0AB4 */ sw     $a0, 0x48($sp)
/* 0AB8 */ sw     $a1, 0x4C($sp)
/* 0ABC */ lh     $t6, 0x7A($a2)
/* 0AC0 */ sb     $zero, 0x62($a2)
/* 0AC4 */ addiu  $at, $zero, 0x3
/* 0AC8 */ andi   $t7, $t6, 0xF9F7
/* 0ACC */ sh     $t7, 0x7A($a2)
/* 0AD0 */ lw     $t0, 0xB8($a3)
/* 0AD4 */ lbu    $t8, 0x24($t0)
/* 0AD8 */ bnel   $t8, $at, .LD3C
/* 0ADC */ lh     $t4, 0x6($a3)
/* 0AE0 */ lb     $v0, 0x27($t0)
/* 0AE4 */ or     $a0, $a3, $zero
/* 0AE8 */ or     $a1, $zero, $zero
/* 0AEC */ blez   $v0, .LB08
/* 0AF0 */ nop
/* 0AF4 */ lw     $t9, GOT_D_8008C950($gp)
/* 0AF8 */ lbu    $t9, 0x0($t9)
/* 0AFC */ subu   $t1, $v0, $t9
/* 0B00 */ b      .LD98
/* 0B04 */ sb     $t1, 0x27($t0)
.LB08:
/* 0B08 */ lw     $t9, GOT_objFindJoint($gp)
/* 0B0C */ sw     $a2, 0x50($sp)
/* 0B10 */ sw     $a3, 0x48($sp)
/* 0B14 */ jalr   $t9
/* 0B18 */ sw     $t0, 0x44($sp)
/* 0B1C */ lw     $gp, 0x28($sp)
/* 0B20 */ sw     $v0, 0x38($sp)
/* 0B24 */ lh     $v1, 0x0($v0)
/* 0B28 */ lw     $t9, GOT_joyClampStickX($gp)
/* 0B2C */ or     $a0, $zero, $zero
/* 0B30 */ negu   $v1, $v1
/* 0B34 */ jalr   $t9
/* 0B38 */ sw     $v1, 0x34($sp)
/* 0B3C */ lw     $a1, 0x48($sp)
/* 0B40 */ lw     $t0, 0x44($sp)
/* 0B44 */ sll    $t3, $v0, 2
/* 0B48 */ lh     $t2, 0x0($a1)
/* 0B4C */ lw     $gp, 0x28($sp)
/* 0B50 */ lw     $v1, 0x34($sp)
/* 0B54 */ subu   $t4, $t2, $t3
/* 0B58 */ sh     $t4, 0x0($a1)
/* 0B5C */ lh     $a0, 0x20($t0)
/* 0B60 */ blezl  $a0, .LB7C
/* 0B64 */ lh     $v0, 0x22($t0)
/* 0B68 */ lw     $t5, GOT_D_8008C950($gp)
/* 0B6C */ lbu    $t5, 0x0($t5)
/* 0B70 */ subu   $t6, $a0, $t5
/* 0B74 */ sh     $t6, 0x20($t0)
/* 0B78 */ lh     $v0, 0x22($t0)
.LB7C:
/* 0B7C */ blez   $v0, .LB94
/* 0B80 */ nop
/* 0B84 */ lw     $t7, GOT_D_8008C950($gp)
/* 0B88 */ lbu    $t7, 0x0($t7)
/* 0B8C */ subu   $t8, $v0, $t7
/* 0B90 */ sh     $t8, 0x22($t0)
.LB94:
/* 0B94 */ lw     $t9, GOT_joyGetButtons($gp)
/* 0B98 */ or     $a0, $zero, $zero
/* 0B9C */ sw     $v1, 0x34($sp)
/* 0BA0 */ jalr   $t9
/* 0BA4 */ sw     $t0, 0x44($sp)
/* 0BA8 */ andi   $t9, $v0, 0x8000
/* 0BAC */ lw     $gp, 0x28($sp)
/* 0BB0 */ lw     $v1, 0x34($sp)
/* 0BB4 */ beqz   $t9, .LBD0
/* 0BB8 */ lw     $t0, 0x44($sp)
/* 0BBC */ lh     $t1, 0x20($t0)
/* 0BC0 */ bgtzl  $t1, .LBD4
/* 0BC4 */ addiu  $v1, $v1, -0x4B0
/* 0BC8 */ b      .LBD4
/* 0BCC */ addiu  $v1, $v1, 0x320
.LBD0:
/* 0BD0 */ addiu  $v1, $v1, -0x4B0
.LBD4:
/* 0BD4 */ slti   $at, $v1, 0x2001
/* 0BD8 */ bnez   $at, .LBE4
/* 0BDC */ nop
/* 0BE0 */ addiu  $v1, $zero, 0x2000
.LBE4:
/* 0BE4 */ bgez   $v1, .LBF0
/* 0BE8 */ nop
/* 0BEC */ or     $v1, $zero, $zero
.LBF0:
/* 0BF0 */ lw     $t9, GOT_joyGetReleased($gp)
/* 0BF4 */ or     $a0, $zero, $zero
/* 0BF8 */ sw     $v1, 0x34($sp)
/* 0BFC */ jalr   $t9
/* 0C00 */ sw     $t0, 0x44($sp)
/* 0C04 */ andi   $t2, $v0, 0x8000
/* 0C08 */ lw     $gp, 0x28($sp)
/* 0C0C */ lw     $v1, 0x34($sp)
/* 0C10 */ beqz   $t2, .LC2C
/* 0C14 */ lw     $t0, 0x44($sp)
/* 0C18 */ lh     $t3, 0x20($t0)
/* 0C1C */ addiu  $t4, $zero, 0x1
/* 0C20 */ bgtz   $t3, .LC2C
/* 0C24 */ nop
/* 0C28 */ sb     $t4, 0x25($t0)
.LC2C:
/* 0C2C */ lw     $t9, GOT_text($gp)
/* 0C30 */ lw     $a0, 0x48($sp)
/* 0C34 */ sw     $v1, 0x34($sp)
/* 0C38 */ addiu  $t9, $t9, %lo(DIMCannon_fire)
/* 0C3C */ jalr   $t9
/* 0C40 */ sw     $t0, 0x44($sp)
/* 0C44 */ lw     $gp, 0x28($sp)
/* 0C48 */ or     $a0, $zero, $zero
/* 0C4C */ lw     $t9, GOT_joyGetPressed($gp)
/* 0C50 */ jalr   $t9
/* 0C54 */ nop
/* 0C58 */ andi   $t5, $v0, 0x2000
/* 0C5C */ lw     $gp, 0x28($sp)
/* 0C60 */ lw     $v1, 0x34($sp)
/* 0C64 */ beqz   $t5, .LCE8
/* 0C68 */ lw     $t0, 0x44($sp)
/* 0C6C */ lw     $t7, GOT_gDLL_camcontrol($gp)
/* 0C70 */ addiu  $t6, $zero, 0xFF
/* 0C74 */ sw     $t6, 0x18($sp)
/* 0C78 */ lw     $t7, 0x0($t7)
/* 0C7C */ sw     $zero, 0x10($sp)
/* 0C80 */ sw     $zero, 0x14($sp)
/* 0C84 */ sw     $v1, 0x34($sp)
/* 0C88 */ sw     $t0, 0x44($sp)
/* 0C8C */ lw     $t8, 0x0($t7)
/* 0C90 */ addiu  $a0, $zero, 0x54
/* 0C94 */ or     $a1, $zero, $zero
/* 0C98 */ lw     $t9, 0x1C($t8)  # gDLL_camcontrol[6]
/* 0C9C */ addiu  $a2, $zero, 0x1
/* 0CA0 */ or     $a3, $zero, $zero
/* 0CA4 */ jalr   $t9
/* 0CA8 */ nop
/* 0CAC */ lw     $t0, 0x44($sp)
/* 0CB0 */ lw     $gp, 0x28($sp)
/* 0CB4 */ lw     $v1, 0x34($sp)
/* 0CB8 */ addiu  $t1, $zero, 0x5
/* 0CBC */ addiu  $t2, $zero, 0x3C
/* 0CC0 */ sb     $t1, 0x24($t0)
/* 0CC4 */ sb     $t2, 0x27($t0)
/* 0CC8 */ lw     $t3, 0x50($sp)
/* 0CCC */ lbu    $t4, 0x9D($t3)
/* 0CD0 */ ori    $t5, $t4, 0x4
/* 0CD4 */ sb     $t5, 0x9D($t3)
/* 0CD8 */ lw     $t6, 0x48($sp)
/* 0CDC */ lbu    $t7, 0xAF($t6)
/* 0CE0 */ andi   $t8, $t7, 0xFFF7
/* 0CE4 */ sb     $t8, 0xAF($t6)
.LCE8:
/* 0CE8 */ lw     $a0, 0x38($sp)
/* 0CEC */ negu   $v1, $v1
/* 0CF0 */ ori    $at, $zero, 0x8001
/* 0CF4 */ lh     $v0, 0x0($a0)
/* 0CF8 */ andi   $t9, $v0, 0xFFFF
/* 0CFC */ subu   $v1, $v1, $t9
/* 0D00 */ slt    $at, $v1, $at
/* 0D04 */ bnez   $at, .LD14
/* 0D08 */ lui    $at, 0xFFFF
/* 0D0C */ ori    $at, $at, 0x1
/* 0D10 */ addu   $v1, $v1, $at
.LD14:
/* 0D14 */ slti   $at, $v1, -0x8000
/* 0D18 */ beqz   $at, .LD24
/* 0D1C */ ori    $at, $zero, 0xFFFF
/* 0D20 */ addu   $v1, $v1, $at
.LD24:
/* 0D24 */ sra    $t1, $v1, 2
/* 0D28 */ addu   $t2, $v0, $t1
/* 0D2C */ sh     $t2, 0x0($a0)
/* 0D30 */ b      .LD9C
/* 0D34 */ or     $v0, $zero, $zero
/* 0D38 */ lh     $t4, 0x6($a3)
.LD3C:
/* 0D3C */ addiu  $at, $zero, 0x1
/* 0D40 */ andi   $t5, $t4, 0xBFFF
/* 0D44 */ sh     $t5, 0x6($a3)
/* 0D48 */ lbu    $t3, 0x8D($a2)
/* 0D4C */ bnel   $t3, $at, .LD80
/* 0D50 */ sb     $zero, 0x8D($a2)
/* 0D54 */ lw     $v0, 0x4C($a3)
/* 0D58 */ lw     $t9, GOT_bitTableSet($gp)
/* 0D5C */ addiu  $a1, $zero, 0x1
/* 0D60 */ lh     $a0, 0x18($v0)
/* 0D64 */ sw     $t0, 0x44($sp)
/* 0D68 */ jalr   $t9
/* 0D6C */ sw     $a2, 0x50($sp)
/* 0D70 */ lw     $gp, 0x28($sp)
/* 0D74 */ lw     $t0, 0x44($sp)
/* 0D78 */ lw     $a2, 0x50($sp)
/* 0D7C */ sb     $zero, 0x8D($a2)
.LD80:
/* 0D80 */ lbu    $t7, 0x24($t0)
/* 0D84 */ addiu  $at, $zero, 0x6
/* 0D88 */ addiu  $t8, $zero, 0x4
/* 0D8C */ beql   $t7, $at, .LD9C
/* 0D90 */ or     $v0, $zero, $zero
/* 0D94 */ sb     $t8, 0x24($t0)
.LD98:
/* 0D98 */ or     $v0, $zero, $zero
.LD9C:
/* 0D9C */ lw     $ra, 0x2C($sp)
/* 0DA0 */ addiu  $sp, $sp, 0x48
/* 0DA4 */ jr     $ra
/* 0DA8 */ nop

# Works out the angle for the target's distance and turns the gun; fires when in line.
glabel DIMCannon_aimAt
/* 0DAC */ lui    $gp, 0x0
/* 0DB0 */ ori    $gp, $gp, 0x0
/* 0DB4 */ nop
/* 0DB8 */ addiu  $sp, $sp, -0x98
/* 0DBC */ sdc1   $f26, 0x30($sp)
/* 0DC0 */ mtc1   $a2, $f26
/* 0DC4 */ sw     $ra, 0x54($sp)
/* 0DC8 */ sw     $gp, 0x50($sp)
/* 0DCC */ sw     $s3, 0x4C($sp)
/* 0DD0 */ sw     $s2, 0x48($sp)
/* 0DD4 */ sw     $s1, 0x44($sp)
/* 0DD8 */ sw     $s0, 0x40($sp)
/* 0DDC */ sdc1   $f28, 0x38($sp)
/* 0DE0 */ sdc1   $f24, 0x28($sp)
/* 0DE4 */ sdc1   $f22, 0x20($sp)
/* 0DE8 */ sdc1   $f20, 0x18($sp)
/* 0DEC */ sw     $a1, 0x9C($sp)
/* 0DF0 */ sw     $a3, 0xA4($sp)
/* 0DF4 */ lw     $v0, 0xB8($a0)
/* 0DF8 */ lh     $t6, 0x22($v0)
/* 0DFC */ bgtzl  $t6, .L1124
/* 0E00 */ lw     $ra, 0x54($sp)
/* 0E04 */ lw     $t9, GOT_objFindJoint($gp)
/* 0E08 */ or     $a1, $zero, $zero
/* 0E0C */ sw     $v0, 0x58($sp)
/* 0E10 */ jalr   $t9
/* 0E14 */ sw     $a0, 0x98($sp)
/* 0E18 */ lw     $gp, 0x50($sp)
/* 0E1C */ lwc1   $f12, 0xA8($sp)
/* 0E20 */ sw     $v0, 0x78($sp)
/* 0E24 */ lw     $t9, GOT_sqrtf($gp)
/* 0E28 */ lw     $at, GOT_ro($gp)
/* 0E2C */ jalr   $t9
/* 0E30 */ lwc1   $f24, %lo(ro_2C)($at)
/* 0E34 */ lw     $gp, 0x50($sp)
/* 0E38 */ mtc1   $zero, $f10
/* 0E3C */ mov.s  $f28, $f0
/* 0E40 */ lw     $at, GOT_ro($gp)
/* 0E44 */ or     $s2, $zero, $zero
/* 0E48 */ lwc1   $f4, %lo(ro_30)($at)
/* 0E4C */ mul.s  $f22, $f0, $f4
/* 0E50 */ nop
/* 0E54 */ mul.s  $f6, $f24, $f24
/* 0E58 */ nop
/* 0E5C */ mul.s  $f8, $f22, $f22
/* 0E60 */ sub.s  $f20, $f6, $f8
/* 0E64 */ c.le.s $f10, $f20
/* 0E68 */ nop
/* 0E6C */ bc1f   .LEA8
/* 0E70 */ nop
/* 0E74 */ lw     $t9, GOT_sqrtf($gp)
/* 0E78 */ mov.s  $f12, $f20
/* 0E7C */ jalr   $t9
/* 0E80 */ nop
/* 0E84 */ lw     $gp, 0x50($sp)
/* 0E88 */ mov.s  $f12, $f22
/* 0E8C */ mov.s  $f14, $f0
/* 0E90 */ lw     $t9, GOT_arctan2f($gp)
/* 0E94 */ jalr   $t9
/* 0E98 */ nop
/* 0E9C */ lw     $gp, 0x50($sp)
/* 0EA0 */ b      .LEB0
/* 0EA4 */ sra    $s1, $v0, 1
.LEA8:
/* 0EA8 */ addiu  $s1, $zero, 0x2000
/* 0EAC */ addiu  $s2, $zero, 0x1
.LEB0:
/* 0EB0 */ lw     $t7, 0x58($sp)
/* 0EB4 */ lui    $at, 0x4120
/* 0EB8 */ mtc1   $at, $f4
/* 0EBC */ lwc1   $f16, 0x18($t7)
/* 0EC0 */ mtc1   $zero, $f6
/* 0EC4 */ sub.s  $f18, $f16, $f26
/* 0EC8 */ sub.s  $f0, $f18, $f4
/* 0ECC */ c.lt.s $f6, $f0
/* 0ED0 */ nop
/* 0ED4 */ bc1fl  .LEE8
/* 0ED8 */ addiu  $s3, $zero, 0xB6
/* 0EDC */ b      .LEE8
/* 0EE0 */ addiu  $s3, $zero, -0xB6
/* 0EE4 */ addiu  $s3, $zero, 0xB6
.LEE8:
/* 0EE8 */ bnez   $s2, .L100C
/* 0EEC */ lui    $at, 0x4080
/* 0EF0 */ mtc1   $at, $f8
/* 0EF4 */ lw     $at, GOT_ro($gp)
/* 0EF8 */ lwc1   $f10, %lo(ro_34)($at)
/* 0EFC */ lui    $at, 0x4248
/* 0F00 */ mtc1   $at, $f26
/* 0F04 */ mul.s  $f16, $f8, $f10
/* 0F08 */ nop
/* 0F0C */ mul.s  $f24, $f16, $f0
/* 0F10 */ nop
/* 0F14 */ sll    $s0, $s1, 16
.LF18:
/* 0F18 */ sra    $t8, $s0, 16
/* 0F1C */ sll    $a0, $t8, 16
/* 0F20 */ sra    $t9, $a0, 16
/* 0F24 */ or     $a0, $t9, $zero
/* 0F28 */ lw     $t9, GOT_mathSinF($gp)
/* 0F2C */ or     $s0, $t8, $zero
/* 0F30 */ jalr   $t9
/* 0F34 */ nop
/* 0F38 */ mul.s  $f14, $f0, $f26
/* 0F3C */ lw     $gp, 0x50($sp)
/* 0F40 */ mul.s  $f12, $f14, $f14
/* 0F44 */ c.le.s $f24, $f12
/* 0F48 */ sub.s  $f22, $f12, $f24
/* 0F4C */ bc1f   .LF80
/* 0F50 */ nop
/* 0F54 */ lw     $at, GOT_ro($gp)
/* 0F58 */ lw     $t9, GOT_sqrtf($gp)
/* 0F5C */ mov.s  $f12, $f22
/* 0F60 */ lwc1   $f18, %lo(ro_38)($at)
/* 0F64 */ lw     $at, GOT_ro($gp)
/* 0F68 */ swc1   $f14, 0x70($sp)
/* 0F6C */ lwc1   $f4, %lo(ro_3C)($at)
/* 0F70 */ jalr   $t9
/* 0F74 */ add.s  $f20, $f18, $f4
/* 0F78 */ lw     $gp, 0x50($sp)
/* 0F7C */ mov.s  $f22, $f0
.LF80:
/* 0F80 */ lw     $t9, GOT_mathCosF($gp)
/* 0F84 */ sll    $a0, $s0, 16
/* 0F88 */ sra    $t0, $a0, 16
/* 0F8C */ jalr   $t9
/* 0F90 */ or     $a0, $t0, $zero
/* 0F94 */ mul.s  $f6, $f0, $f26
/* 0F98 */ addu   $s1, $s1, $s3
/* 0F9C */ lw     $gp, 0x50($sp)
/* 0FA0 */ slti   $at, $s1, 0x2001
/* 0FA4 */ mul.s  $f2, $f6, $f22
/* 0FA8 */ c.lt.s $f28, $f2
/* 0FAC */ nop
/* 0FB0 */ bc1fl  .LFC8
/* 0FB4 */ c.lt.s $f2, $f28
/* 0FB8 */ blezl  $s3, .LFC8
/* 0FBC */ c.lt.s $f2, $f28
/* 0FC0 */ addiu  $s2, $zero, 0x1
/* 0FC4 */ c.lt.s $f2, $f28
.LFC8:
/* 0FC8 */ nop
/* 0FCC */ bc1f   .LFE0
/* 0FD0 */ nop
/* 0FD4 */ bgez   $s3, .LFE0
/* 0FD8 */ nop
/* 0FDC */ addiu  $s2, $zero, 0x1
.LFE0:
/* 0FE0 */ bnez   $at, .LFF4
/* 0FE4 */ nop
/* 0FE8 */ addiu  $s1, $zero, 0x2000
/* 0FEC */ b      .L1004
/* 0FF0 */ addiu  $s2, $zero, 0x1
.LFF4:
/* 0FF4 */ bgez   $s1, .L1004
/* 0FF8 */ nop
/* 0FFC */ or     $s1, $zero, $zero
/* 1000 */ addiu  $s2, $zero, 0x1
.L1004:
/* 1004 */ beql   $s2, $zero, .LF18
/* 1008 */ sll    $s0, $s1, 16
.L100C:
/* 100C */ lw     $a0, 0x78($sp)
/* 1010 */ negu   $s1, $s1
/* 1014 */ ori    $s0, $zero, 0x8001
/* 1018 */ lh     $v0, 0x0($a0)
/* 101C */ lw     $v1, 0x98($sp)
/* 1020 */ lwc1   $f12, 0x9C($sp)
/* 1024 */ andi   $t1, $v0, 0xFFFF
/* 1028 */ subu   $s1, $s1, $t1
/* 102C */ slt    $at, $s1, $s0
/* 1030 */ bnez   $at, .L1044
/* 1034 */ lwc1   $f14, 0xA4($sp)
/* 1038 */ lui    $at, 0xFFFF
/* 103C */ ori    $at, $at, 0x1
/* 1040 */ addu   $s1, $s1, $at
.L1044:
/* 1044 */ slti   $at, $s1, -0x8000
/* 1048 */ beqz   $at, .L1054
/* 104C */ ori    $at, $zero, 0xFFFF
/* 1050 */ addu   $s1, $s1, $at
.L1054:
/* 1054 */ sra    $t2, $s1, 2
/* 1058 */ addu   $t3, $v0, $t2
/* 105C */ sh     $t3, 0x0($a0)
/* 1060 */ lw     $t9, GOT_arctan2f($gp)
/* 1064 */ lwc1   $f8, 0xC($v1)
/* 1068 */ lwc1   $f10, 0x14($v1)
/* 106C */ sub.s  $f12, $f12, $f8
/* 1070 */ jalr   $t9
/* 1074 */ sub.s  $f14, $f14, $f10
/* 1078 */ lw     $a0, 0x98($sp)
/* 107C */ lw     $gp, 0x50($sp)
/* 1080 */ lh     $t4, 0x0($a0)
/* 1084 */ andi   $t5, $t4, 0xFFFF
/* 1088 */ subu   $v1, $v0, $t5
/* 108C */ slt    $at, $v1, $s0
/* 1090 */ bnez   $at, .L10A0
/* 1094 */ lui    $at, 0xFFFF
/* 1098 */ ori    $at, $at, 0x1
/* 109C */ addu   $v1, $v1, $at
.L10A0:
/* 10A0 */ slti   $at, $v1, -0x8000
/* 10A4 */ beqz   $at, .L10B0
/* 10A8 */ ori    $at, $zero, 0xFFFF
/* 10AC */ addu   $v1, $v1, $at
.L10B0:
/* 10B0 */ slti   $at, $v1, 0x1001
/* 10B4 */ bnel   $at, $zero, .L10C4
/* 10B8 */ slti   $at, $v1, -0x1000
/* 10BC */ addiu  $v1, $zero, 0x1000
/* 10C0 */ slti   $at, $v1, -0x1000
.L10C4:
/* 10C4 */ beql   $at, $zero, .L10D4
/* 10C8 */ slti   $at, $v1, 0x800
/* 10CC */ addiu  $v1, $zero, -0x1000
/* 10D0 */ slti   $at, $v1, 0x800
.L10D4:
/* 10D4 */ beqz   $at, .L10EC
/* 10D8 */ slti   $at, $v1, -0x7FF
/* 10DC */ bnez   $at, .L10EC
/* 10E0 */ lw     $t7, 0x58($sp)
/* 10E4 */ addiu  $t6, $zero, 0x1
/* 10E8 */ sb     $t6, 0x25($t7)
.L10EC:
/* 10EC */ lw     $t8, 0x58($sp)
/* 10F0 */ lw     $at, GOT_ro($gp)
/* 10F4 */ lwc1   $f16, 0x10($t8)
/* 10F8 */ lwc1   $f18, %lo(ro_40)($at)
/* 10FC */ c.lt.s $f16, $f18
/* 1100 */ nop
/* 1104 */ bc1fl  .L1114
/* 1108 */ lh     $t9, 0x0($a0)
/* 110C */ sb     $zero, 0x25($t8)
/* 1110 */ lh     $t9, 0x0($a0)
.L1114:
/* 1114 */ sra    $t0, $v1, 2
/* 1118 */ addu   $t1, $t9, $t0
/* 111C */ sh     $t1, 0x0($a0)
/* 1120 */ lw     $ra, 0x54($sp)
.L1124:
/* 1124 */ ldc1   $f20, 0x18($sp)
/* 1128 */ ldc1   $f22, 0x20($sp)
/* 112C */ ldc1   $f24, 0x28($sp)
/* 1130 */ ldc1   $f26, 0x30($sp)
/* 1134 */ ldc1   $f28, 0x38($sp)
/* 1138 */ lw     $s0, 0x40($sp)
/* 113C */ lw     $s1, 0x44($sp)
/* 1140 */ lw     $s2, 0x48($sp)
/* 1144 */ lw     $s3, 0x4C($sp)
/* 1148 */ jr     $ra
/* 114C */ addiu  $sp, $sp, 0x98

# Creates a DIMCannonBall at the muzzle and starts the wait for the next one.
glabel DIMCannon_fire
/* 1150 */ lui    $gp, 0x0
/* 1154 */ ori    $gp, $gp, 0x0
/* 1158 */ nop
/* 115C */ addiu  $sp, $sp, -0x40
/* 1160 */ sw     $s2, 0x24($sp)
/* 1164 */ or     $s2, $a0, $zero
/* 1168 */ sw     $ra, 0x2C($sp)
/* 116C */ sw     $gp, 0x28($sp)
/* 1170 */ sw     $s1, 0x20($sp)
/* 1174 */ sw     $s0, 0x1C($sp)
/* 1178 */ lw     $s0, 0xB8($s2)
/* 117C */ lw     $s1, 0x4C($s2)
/* 1180 */ lbu    $t6, 0x25($s0)
/* 1184 */ beql   $t6, $zero, .L1300
/* 1188 */ lw     $ra, 0x2C($sp)
/* 118C */ lh     $t7, 0x20($s0)
/* 1190 */ bgtzl  $t7, .L1300
/* 1194 */ lw     $ra, 0x2C($sp)
/* 1198 */ lw     $t9, GOT_objFindJoint($gp)
/* 119C */ or     $a0, $s2, $zero
/* 11A0 */ or     $a1, $zero, $zero
/* 11A4 */ jalr   $t9
/* 11A8 */ nop
/* 11AC */ lw     $gp, 0x28($sp)
/* 11B0 */ sw     $v0, 0x34($sp)
/* 11B4 */ addiu  $a0, $zero, 0x24
/* 11B8 */ lw     $t9, GOT_objNewPlacement($gp)
/* 11BC */ addiu  $a1, $zero, 0x1D6
/* 11C0 */ jalr   $t9
/* 11C4 */ nop
/* 11C8 */ sw     $v0, 0x3C($sp)
/* 11CC */ lbu    $t8, 0x4($s1)
/* 11D0 */ lw     $gp, 0x28($sp)
/* 11D4 */ sb     $t8, 0x4($v0)
/* 11D8 */ lbu    $t9, 0x6($s1)
/* 11DC */ sb     $t9, 0x6($v0)
/* 11E0 */ lbu    $t0, 0x5($s1)
/* 11E4 */ sb     $t0, 0x5($v0)
/* 11E8 */ lbu    $t1, 0x7($s1)
/* 11EC */ sb     $t1, 0x7($v0)
/* 11F0 */ lwc1   $f4, 0x14($s0)
/* 11F4 */ swc1   $f4, 0x8($v0)
/* 11F8 */ lwc1   $f6, 0x18($s0)
/* 11FC */ swc1   $f6, 0xC($v0)
/* 1200 */ lwc1   $f8, 0x1C($s0)
/* 1204 */ swc1   $f8, 0x10($v0)
/* 1208 */ lh     $t2, 0x0($s2)
/* 120C */ sra    $t3, $t2, 8
/* 1210 */ sb     $t3, 0x18($v0)
/* 1214 */ lw     $t9, GOT_mathSinF($gp)
/* 1218 */ lw     $t4, 0x34($sp)
/* 121C */ jalr   $t9
/* 1220 */ lh     $a0, 0x0($t4)
/* 1224 */ lui    $at, 0x4248
/* 1228 */ mtc1   $at, $f10
/* 122C */ lw     $t7, 0x3C($sp)
/* 1230 */ lw     $gp, 0x28($sp)
/* 1234 */ mul.s  $f16, $f0, $f10
/* 1238 */ trunc.w.s $f18, $f16
/* 123C */ mfc1   $t6, $f18
/* 1240 */ nop
/* 1244 */ sh     $t6, 0x1A($t7)
/* 1248 */ lw     $t9, GOT_mathCosF($gp)
/* 124C */ lw     $t8, 0x34($sp)
/* 1250 */ jalr   $t9
/* 1254 */ lh     $a0, 0x0($t8)
/* 1258 */ lui    $at, 0x4248
/* 125C */ mtc1   $at, $f4
/* 1260 */ lw     $a0, 0x3C($sp)
/* 1264 */ lw     $gp, 0x28($sp)
/* 1268 */ mul.s  $f6, $f0, $f4
/* 126C */ addiu  $a1, $zero, 0x5
/* 1270 */ addiu  $a3, $zero, -0x1
/* 1274 */ trunc.w.s $f8, $f6
/* 1278 */ mfc1   $t0, $f8
/* 127C */ nop
/* 1280 */ sh     $t0, 0x1C($a0)
/* 1284 */ lw     $t9, GOT_objSetupObject($gp)
/* 1288 */ lb     $a2, 0xAC($s2)
/* 128C */ sw     $zero, 0x10($sp)
/* 1290 */ jalr   $t9
/* 1294 */ nop
/* 1298 */ lw     $gp, 0x28($sp)
/* 129C */ sw     $s2, 0xC4($v0)
/* 12A0 */ lbu    $t2, 0x24($s0)
/* 12A4 */ addiu  $t1, $zero, 0x32
/* 12A8 */ addiu  $at, $zero, 0x3
/* 12AC */ sb     $zero, 0x25($s0)
/* 12B0 */ bne    $t2, $at, .L12C4
/* 12B4 */ sh     $t1, 0x22($s0)
/* 12B8 */ addiu  $t3, $zero, 0x64
/* 12BC */ b      .L12E0
/* 12C0 */ sh     $t3, 0x20($s0)
.L12C4:
/* 12C4 */ lw     $t9, GOT_mathRnd($gp)
/* 12C8 */ lbu    $a0, 0x29($s1)
/* 12CC */ lbu    $a1, 0x2A($s1)
/* 12D0 */ jalr   $t9
/* 12D4 */ nop
/* 12D8 */ lw     $gp, 0x28($sp)
/* 12DC */ sh     $v0, 0x20($s0)
.L12E0:
/* 12E0 */ lw     $t9, GOT_objSetAnim($gp)
/* 12E4 */ or     $a0, $s2, $zero
/* 12E8 */ addiu  $a1, $zero, 0x1
/* 12EC */ addiu  $a2, $zero, 0x0
/* 12F0 */ jalr   $t9
/* 12F4 */ or     $a3, $zero, $zero
/* 12F8 */ lw     $gp, 0x28($sp)
/* 12FC */ lw     $ra, 0x2C($sp)
.L1300:
/* 1300 */ lw     $s0, 0x1C($sp)
/* 1304 */ lw     $s1, 0x20($sp)
/* 1308 */ lw     $s2, 0x24($sp)
/* 130C */ jr     $ra
/* 1310 */ addiu  $sp, $sp, 0x40

# DIMCannonBall: speeds from the placement.
glabel DIMCannon_setupBall
/* 1314 */ lui    $gp, 0x0
/* 1318 */ ori    $gp, $gp, 0x0
/* 131C */ nop
/* 1320 */ lw     $at, GOT_ro($gp)
/* 1324 */ addiu  $sp, $sp, -0x28
/* 1328 */ sw     $ra, 0x1C($sp)
/* 132C */ sw     $gp, 0x18($sp)
/* 1330 */ or     $a2, $a0, $zero
/* 1334 */ lwc1   $f0, %lo(ro_44)($at)
/* 1338 */ lb     $t6, 0x18($a1)
/* 133C */ sll    $t7, $t6, 8
/* 1340 */ sh     $t7, 0x0($a2)
/* 1344 */ lh     $t8, 0x1A($a1)
/* 1348 */ mtc1   $t8, $f4
/* 134C */ nop
/* 1350 */ cvt.s.w $f6, $f4
/* 1354 */ mul.s  $f8, $f6, $f0
/* 1358 */ swc1   $f8, 0x24($sp)
/* 135C */ lh     $t9, 0x1C($a1)
/* 1360 */ mtc1   $t9, $f10
/* 1364 */ lw     $t9, GOT_mathSinF($gp)
/* 1368 */ cvt.s.w $f16, $f10
/* 136C */ mul.s  $f18, $f16, $f0
/* 1370 */ swc1   $f18, 0x20($sp)
/* 1374 */ lh     $a0, 0x0($a2)
/* 1378 */ jalr   $t9
/* 137C */ sw     $a2, 0x28($sp)
/* 1380 */ lwc1   $f4, 0x20($sp)
/* 1384 */ lw     $a2, 0x28($sp)
/* 1388 */ lw     $gp, 0x18($sp)
/* 138C */ mul.s  $f6, $f0, $f4
/* 1390 */ lh     $a0, 0x0($a2)
/* 1394 */ swc1   $f6, 0x24($a2)
/* 1398 */ lwc1   $f8, 0x24($sp)
/* 139C */ neg.s  $f10, $f8
/* 13A0 */ swc1   $f10, 0x28($a2)
/* 13A4 */ lw     $t9, GOT_mathCosF($gp)
/* 13A8 */ jalr   $t9
/* 13AC */ nop
/* 13B0 */ lwc1   $f16, 0x20($sp)
/* 13B4 */ lw     $a2, 0x28($sp)
/* 13B8 */ lw     $gp, 0x18($sp)
/* 13BC */ mul.s  $f18, $f0, $f16
/* 13C0 */ lw     $v0, 0x64($a2)
/* 13C4 */ sw     $zero, 0xDC($a2)
/* 13C8 */ beqz   $v0, .L13FC
/* 13CC */ swc1   $f18, 0x2C($a2)
/* 13D0 */ lw     $t0, 0x30($v0)
/* 13D4 */ ori    $t1, $t0, 0xC10
/* 13D8 */ sw     $t1, 0x30($v0)
/* 13DC */ lw     $v0, 0x64($a2)
/* 13E0 */ lw     $t2, 0x30($v0)
/* 13E4 */ ori    $t3, $t2, 0x8000
/* 13E8 */ sw     $t3, 0x30($v0)
/* 13EC */ lw     $v0, 0x64($a2)
/* 13F0 */ lwc1   $f0, 0x0($v0)
/* 13F4 */ add.s  $f4, $f0, $f0
/* 13F8 */ swc1   $f4, 0x2C($v0)
.L13FC:
/* 13FC */ lw     $v0, 0xB8($a2)
/* 1400 */ addiu  $a0, $zero, 0x1
/* 1404 */ sb     $a0, 0x0($v0)
/* 1408 */ lw     $v1, 0x54($a2)
/* 140C */ beql   $v1, $zero, .L141C
/* 1410 */ lhu    $t4, 0xB0($a2)
/* 1414 */ sb     $a0, 0xA1($v1)
/* 1418 */ lhu    $t4, 0xB0($a2)
.L141C:
/* 141C */ ori    $t5, $t4, 0x4000
/* 1420 */ sh     $t5, 0xB0($a2)
/* 1424 */ lw     $ra, 0x1C($sp)
/* 1428 */ jr     $ra
/* 142C */ addiu  $sp, $sp, 0x28

# DIMCannonBall: flies until it hits something or 1200 ticks are over.
glabel DIMCannon_updateBall
/* 1430 */ lui    $gp, 0x0
/* 1434 */ ori    $gp, $gp, 0x0
/* 1438 */ nop
/* 143C */ addiu  $sp, $sp, -0x38
/* 1440 */ sw     $s0, 0x1C($sp)
/* 1444 */ or     $s0, $a0, $zero
/* 1448 */ sw     $ra, 0x24($sp)
/* 144C */ sw     $gp, 0x20($sp)
/* 1450 */ lw     $v0, GOT_D_8008C958($gp)
/* 1454 */ lw     $at, GOT_ro($gp)
/* 1458 */ lwc1   $f6, 0x0($v0)
/* 145C */ lwc1   $f10, 0x28($s0)
/* 1460 */ lwc1   $f4, %lo(ro_48)($at)
/* 1464 */ lwc1   $f18, 0x24($s0)
/* 1468 */ or     $a0, $s0, $zero
/* 146C */ mul.s  $f8, $f4, $f6
/* 1470 */ add.s  $f16, $f10, $f8
/* 1474 */ lwc1   $f8, 0x2C($s0)
/* 1478 */ swc1   $f16, 0x28($s0)
/* 147C */ lwc1   $f0, 0x0($v0)
/* 1480 */ lwc1   $f6, 0x28($s0)
/* 1484 */ lw     $t9, GOT_objMove($gp)
/* 1488 */ mul.s  $f4, $f18, $f0
/* 148C */ nop
/* 1490 */ mul.s  $f10, $f6, $f0
/* 1494 */ nop
/* 1498 */ mul.s  $f16, $f8, $f0
/* 149C */ mfc1   $a1, $f4
/* 14A0 */ mfc1   $a2, $f10
/* 14A4 */ mfc1   $a3, $f16
/* 14A8 */ jalr   $t9
/* 14AC */ nop
/* 14B0 */ lw     $v1, 0x54($s0)
/* 14B4 */ lw     $gp, 0x20($sp)
/* 14B8 */ or     $a0, $s0, $zero
/* 14BC */ beqz   $v1, .L1524
/* 14C0 */ addiu  $a1, $zero, 0x5
/* 14C4 */ lw     $t9, GOT_objSetAttack($gp)
/* 14C8 */ addiu  $a2, $zero, 0x1
/* 14CC */ or     $a3, $zero, $zero
/* 14D0 */ jalr   $t9
/* 14D4 */ sw     $v1, 0x34($sp)
/* 14D8 */ lw     $v1, 0x34($sp)
/* 14DC */ lw     $gp, 0x20($sp)
/* 14E0 */ lw     $v0, 0x48($v1)
/* 14E4 */ beql   $v0, $zero, .L1528
/* 14E8 */ lw     $t7, 0x54($s0)
/* 14EC */ lw     $t6, 0xC4($s0)
/* 14F0 */ beql   $t6, $v0, .L1528
/* 14F4 */ lw     $t7, 0x54($s0)
/* 14F8 */ lw     $t9, GOT_text($gp)
/* 14FC */ or     $a0, $s0, $zero
/* 1500 */ addiu  $t9, $t9, %lo(DIMCannon_explode)
/* 1504 */ jalr   $t9
/* 1508 */ nop
/* 150C */ lw     $gp, 0x20($sp)
/* 1510 */ or     $a0, $s0, $zero
/* 1514 */ lw     $t9, GOT_objFreeObject($gp)
/* 1518 */ jalr   $t9
/* 151C */ nop
/* 1520 */ lw     $gp, 0x20($sp)
.L1524:
/* 1524 */ lw     $t7, 0x54($s0)
.L1528:
/* 1528 */ lb     $t8, 0x9D($t7)
/* 152C */ beqz   $t8, .L1560
/* 1530 */ nop
/* 1534 */ lw     $t9, GOT_text($gp)
/* 1538 */ or     $a0, $s0, $zero
/* 153C */ addiu  $t9, $t9, %lo(DIMCannon_explode)
/* 1540 */ jalr   $t9
/* 1544 */ nop
/* 1548 */ lw     $gp, 0x20($sp)
/* 154C */ or     $a0, $s0, $zero
/* 1550 */ lw     $t9, GOT_objFreeObject($gp)
/* 1554 */ jalr   $t9
/* 1558 */ nop
/* 155C */ lw     $gp, 0x20($sp)
.L1560:
/* 1560 */ lw     $t0, GOT_D_8008C950($gp)
/* 1564 */ lw     $t9, 0xDC($s0)
/* 1568 */ lbu    $t0, 0x0($t0)
/* 156C */ addu   $t1, $t9, $t0
/* 1570 */ slti   $at, $t1, 0x4B1
/* 1574 */ bnez   $at, .L1590
/* 1578 */ sw     $t1, 0xDC($s0)
/* 157C */ lw     $t9, GOT_objFreeObject($gp)
/* 1580 */ or     $a0, $s0, $zero
/* 1584 */ jalr   $t9
/* 1588 */ nop
/* 158C */ lw     $gp, 0x20($sp)
.L1590:
/* 1590 */ lw     $t3, 0xB8($s0)
/* 1594 */ lw     $t9, GOT_sqrtf($gp)
/* 1598 */ sw     $t3, 0x2C($sp)
/* 159C */ lwc1   $f0, 0x24($s0)
/* 15A0 */ lwc1   $f2, 0x2C($s0)
/* 15A4 */ mul.s  $f18, $f0, $f0
/* 15A8 */ nop
/* 15AC */ mul.s  $f4, $f2, $f2
/* 15B0 */ jalr   $t9
/* 15B4 */ add.s  $f12, $f18, $f4
/* 15B8 */ lw     $gp, 0x20($sp)
/* 15BC */ lwc1   $f12, 0x28($s0)
/* 15C0 */ mov.s  $f14, $f0
/* 15C4 */ lw     $t9, GOT_arctan2f($gp)
/* 15C8 */ jalr   $t9
/* 15CC */ nop
/* 15D0 */ lw     $gp, 0x20($sp)
/* 15D4 */ sh     $v0, 0x2($s0)
/* 15D8 */ lw     $t4, 0x2C($sp)
/* 15DC */ lbu    $t5, 0x0($t4)
/* 15E0 */ beql   $t5, $zero, .L1630
/* 15E4 */ lw     $ra, 0x24($sp)
/* 15E8 */ lw     $t7, GOT_data($gp)
/* 15EC */ addiu  $t6, $zero, -0x1
/* 15F0 */ sw     $t6, 0x10($sp)
/* 15F4 */ lw     $t7, %lo(data_0)($t7)
/* 15F8 */ sw     $zero, 0x14($sp)
/* 15FC */ lui    $a3, 0x1
/* 1600 */ lw     $t8, 0x0($t7)
/* 1604 */ ori    $a3, $a3, 0x2
/* 1608 */ or     $a0, $s0, $zero
/* 160C */ lw     $t9, 0x4($t8)
/* 1610 */ addiu  $a1, $zero, 0x2
/* 1614 */ or     $a2, $zero, $zero
/* 1618 */ jalr   $t9
/* 161C */ nop
/* 1620 */ lw     $t0, 0x2C($sp)
/* 1624 */ lw     $gp, 0x20($sp)
/* 1628 */ sb     $zero, 0x0($t0)
/* 162C */ lw     $ra, 0x24($sp)
.L1630:
/* 1630 */ lw     $s0, 0x1C($sp)
/* 1634 */ addiu  $sp, $sp, 0x38
/* 1638 */ jr     $ra
/* 163C */ nop

# DIMCannonBall: frees its effects.
glabel DIMCannon_freeBall
/* 1640 */ lui    $gp, 0x0
/* 1644 */ ori    $gp, $gp, 0x0
/* 1648 */ nop
/* 164C */ addiu  $sp, $sp, -0x20
/* 1650 */ sw     $ra, 0x1C($sp)
/* 1654 */ sw     $gp, 0x18($sp)
/* 1658 */ sw     $a0, 0x20($sp)
/* 165C */ lw     $t6, GOT_gDLL_modgfx($gp)
/* 1660 */ lw     $a0, 0x20($sp)
/* 1664 */ lw     $t6, 0x0($t6)
/* 1668 */ lw     $t7, 0x0($t6)
/* 166C */ lw     $t9, 0x18($t7)  # gDLL_modgfx[5]
/* 1670 */ jalr   $t9
/* 1674 */ nop
/* 1678 */ lw     $gp, 0x18($sp)
/* 167C */ lw     $a0, 0x20($sp)
/* 1680 */ lw     $t8, GOT_gDLL_expgfx($gp)
/* 1684 */ lw     $t8, 0x0($t8)
/* 1688 */ lw     $t0, 0x0($t8)
/* 168C */ lw     $t9, 0x18($t0)  # gDLL_expgfx[5]
/* 1690 */ jalr   $t9
/* 1694 */ nop
/* 1698 */ lw     $gp, 0x18($sp)
/* 169C */ lw     $ra, 0x1C($sp)
/* 16A0 */ addiu  $sp, $sp, 0x20
/* 16A4 */ jr     $ra
/* 16A8 */ nop

# Creates a DIMExplosion where the ball is.
glabel DIMCannon_explode
/* 16AC */ lui    $gp, 0x0
/* 16B0 */ ori    $gp, $gp, 0x0
/* 16B4 */ nop
/* 16B8 */ addiu  $sp, $sp, -0x30
/* 16BC */ sw     $s0, 0x1C($sp)
/* 16C0 */ or     $s0, $a0, $zero
/* 16C4 */ sw     $ra, 0x24($sp)
/* 16C8 */ sw     $gp, 0x20($sp)
/* 16CC */ lw     $t9, GOT_objNewPlacement($gp)
/* 16D0 */ lw     $v1, 0xB8($s0)
/* 16D4 */ addiu  $a0, $zero, 0x24
/* 16D8 */ addiu  $a1, $zero, 0x253
/* 16DC */ jalr   $t9
/* 16E0 */ sw     $v1, 0x2C($sp)
/* 16E4 */ lw     $v1, 0x2C($sp)
/* 16E8 */ lw     $gp, 0x20($sp)
/* 16EC */ or     $a0, $v0, $zero
/* 16F0 */ lbu    $t6, 0x4($v1)
/* 16F4 */ addiu  $a1, $zero, 0x5
/* 16F8 */ addiu  $a3, $zero, -0x1
/* 16FC */ sb     $t6, 0x4($v0)
/* 1700 */ lbu    $t7, 0x6($v1)
/* 1704 */ sb     $t7, 0x6($v0)
/* 1708 */ lbu    $t8, 0x5($v1)
/* 170C */ sb     $t8, 0x5($v0)
/* 1710 */ lbu    $t9, 0x7($v1)
/* 1714 */ sb     $t9, 0x7($v0)
/* 1718 */ lwc1   $f4, 0xC($s0)
/* 171C */ swc1   $f4, 0x8($v0)
/* 1720 */ lwc1   $f6, 0x10($s0)
/* 1724 */ swc1   $f6, 0xC($v0)
/* 1728 */ lwc1   $f8, 0x14($s0)
/* 172C */ swc1   $f8, 0x10($v0)
/* 1730 */ lw     $t9, GOT_objSetupObject($gp)
/* 1734 */ lw     $t0, 0x30($s0)
/* 1738 */ lb     $a2, 0xAC($s0)
/* 173C */ jalr   $t9
/* 1740 */ sw     $t0, 0x10($sp)
/* 1744 */ lw     $gp, 0x20($sp)
/* 1748 */ lw     $ra, 0x24($sp)
/* 174C */ lw     $s0, 0x1C($sp)
/* 1750 */ addiu  $sp, $sp, 0x30
/* 1754 */ jr     $ra
/* 1758 */ nop
/* 175C */ nop

dll_rodata
jtbl_0:
    .gpword .L574
    .gpword .L7F8
    .gpword .L88C
    .gpword .L494
    .gpword .L3C4
    .gpword .L75C
ro_18:
    .word 0x48742400  # 250000f
ro_1C:
    .word 0x487E0100  # 260100f
ro_20:
    .word 0x47AFC800  # 90000f
ro_24:
    .word 0x3C23D70A  # 0.01f
ro_28:
    .word 0x3CCCCCCD  # 0.025f
ro_2C:
    .word 0x451C4000  # 2500f
ro_30:
    .word 0x400CCCCD  # 2.2f
ro_34:
    .word 0xBF8CCCCD  # -1.1f
ro_38:
    .word 0xBF8CCCCD  # -1.1f
ro_3C:
    .word 0xBF8CCCCD  # -1.1f
ro_40:
    .word 0x461C4000  # 10000f
ro_44:
    .word 0x3DCCCCCD  # 0.1f
ro_48:
    .word 0xBCB43958  # -0.022f
    .word 0x00000000

dll_data
data_0:
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
