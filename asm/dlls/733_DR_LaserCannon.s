# DLL 733 (id 0x820C): DR_LaserCannon (objects: DR_LaserCannon, DR_IonCannon)
# text 0xFF0, rodata 0x70, data 0x10, bss 0x0
.include "dll.inc"

dll_header 7, 1, 1
dll_ctor   DR_LaserCannon_ctor
dll_dtor   DR_LaserCannon_dtor
dll_export DR_LaserCannon_setup  # 0
dll_export DR_LaserCannon_control  # 1
dll_export DR_LaserCannon_update  # 2
dll_export DR_LaserCannon_print  # 3
dll_export DR_LaserCannon_free  # 4
dll_export DR_LaserCannon_getModelFlags  # 5
dll_export DR_LaserCannon_getStateSize  # 6
dll_header_end

dll_got
got_import objHitsOn, 0x10
got_import bitTableGet, 0x14
got_import objListRemove, 0x18
got_import func_800267A4, 0x1C
got_import objAddToGroup, 0x20
got_import objSetAnim, 0x24
got_import vec3fDistanceXZ, 0x28
got_import D_8008C950, 0x2C
got_import func_8002394C, 0x30
got_import gDLL_animseq, 0x34
got_import objGetAngleTo, 0x38
got_import gDLL_amsfx, 0x3C
got_import func_80060B20, 0x40
got_import D_8008C958, 0x44
got_import objAdvanceAnim, 0x48
got_import bzero, 0x4C
got_import objGetHit, 0x50
got_import bitTableSet, 0x54
got_import dllLoad, 0x58
got_import dllFree, 0x5C
got_import objDrawModel, 0x60
got_import objGetAttachPoint, 0x64
got_import objRemoveFromGroup, 0x68
got_import objGetPlayer, 0x6C
got_import objFindJoint, 0x70
got_import sqrtf, 0x74
got_import arctan2f, 0x78
got_import objNewPlacement, 0x7C
got_import objCreate, 0x80
got_import objFindTexture, 0x84
dll_gp_relocs
    .word DR_LaserCannon_setup
    .word DR_LaserCannon_control
    .word DR_LaserCannon_update
    .word DR_LaserCannon_print
    .word DR_LaserCannon_free
    .word DR_LaserCannon_findTarget
    .word DR_LaserCannon_aim
    .word DR_LaserCannon_fireBullet
    .word DR_LaserCannon_createBullet
    .word DR_LaserCannon_scrollTexture
dll_data_relocs
dll_got_end

dll_text

glabel DR_LaserCannon_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel DR_LaserCannon_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel DR_LaserCannon_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x38
/* 0028 */ sw     $s3, 0x24($sp)
/* 002C */ sw     $s2, 0x20($sp)
/* 0030 */ sw     $s0, 0x18($sp)
/* 0034 */ or     $s0, $a2, $zero
/* 0038 */ or     $s2, $a0, $zero
/* 003C */ addiu  $s3, $zero, 0x5
/* 0040 */ sw     $ra, 0x2C($sp)
/* 0044 */ sw     $gp, 0x28($sp)
/* 0048 */ sw     $s1, 0x1C($sp)
/* 004C */ sw     $a1, 0x3C($sp)
/* 0050 */ lw     $v0, 0xB8($s2)
/* 0054 */ or     $a0, $s2, $zero
/* 0058 */ sb     $s3, 0x7C($v0)
/* 005C */ lw     $t9, GOT_objHitsOn($gp)
/* 0060 */ sw     $v0, 0x34($sp)
/* 0064 */ jalr   $t9
/* 0068 */ nop
/* 006C */ lw     $gp, 0x28($sp)
/* 0070 */ lw     $t6, 0x3C($sp)
/* 0074 */ lw     $t9, GOT_bitTableGet($gp)
/* 0078 */ lh     $a0, 0x1E($t6)
/* 007C */ jalr   $t9
/* 0080 */ nop
/* 0084 */ beqz   $v0, .LC0
/* 0088 */ lw     $gp, 0x28($sp)
/* 008C */ lh     $t7, 0x6($s2)
/* 0090 */ or     $a0, $s2, $zero
/* 0094 */ ori    $t8, $t7, 0x4000
/* 0098 */ sh     $t8, 0x6($s2)
/* 009C */ lw     $t9, GOT_objListRemove($gp)
/* 00A0 */ jalr   $t9
/* 00A4 */ nop
/* 00A8 */ lw     $gp, 0x28($sp)
/* 00AC */ or     $a0, $s2, $zero
/* 00B0 */ lw     $t9, GOT_func_800267A4($gp)
/* 00B4 */ jalr   $t9
/* 00B8 */ nop
/* 00BC */ lw     $gp, 0x28($sp)
.LC0:
/* 00C0 */ lw     $t9, GOT_objAddToGroup($gp)
/* 00C4 */ or     $a0, $s2, $zero
/* 00C8 */ addiu  $a1, $zero, 0x4
/* 00CC */ jalr   $t9
/* 00D0 */ nop
/* 00D4 */ lh     $t9, 0x46($s2)
/* 00D8 */ addiu  $at, $zero, 0x417
/* 00DC */ lw     $gp, 0x28($sp)
/* 00E0 */ beq    $t9, $at, .L100
/* 00E4 */ or     $a0, $s2, $zero
/* 00E8 */ lw     $t9, GOT_objSetAnim($gp)
/* 00EC */ addiu  $a1, $zero, 0x3
/* 00F0 */ lui    $a2, 0x3F80
/* 00F4 */ jalr   $t9
/* 00F8 */ or     $a3, $zero, $zero
/* 00FC */ lw     $gp, 0x28($sp)
.L100:
/* 0100 */ bnez   $s0, .L134
/* 0104 */ lw     $s1, 0x34($sp)
/* 0108 */ or     $s0, $zero, $zero
.L10C:
/* 010C */ lw     $t9, GOT_text($gp)
/* 0110 */ or     $a0, $s2, $zero
/* 0114 */ addiu  $t9, $t9, %lo(DR_LaserCannon_createBullet)
/* 0118 */ jalr   $t9
/* 011C */ nop
/* 0120 */ addiu  $s0, $s0, 0x1
/* 0124 */ lw     $gp, 0x28($sp)
/* 0128 */ addiu  $s1, $s1, 0x4
/* 012C */ bne    $s0, $s3, .L10C
/* 0130 */ sw     $v0, -0x4($s1)
.L134:
/* 0134 */ lw     $t0, 0x3C($sp)
/* 0138 */ addiu  $t3, $zero, 0x258
/* 013C */ lb     $t1, 0x18($t0)
/* 0140 */ sll    $t2, $t1, 8
/* 0144 */ sh     $t2, 0x0($s2)
/* 0148 */ lw     $t4, 0x34($sp)
/* 014C */ sw     $t3, 0x24($t4)
/* 0150 */ lw     $ra, 0x2C($sp)
/* 0154 */ lw     $s0, 0x18($sp)
/* 0158 */ lw     $s1, 0x1C($sp)
/* 015C */ lw     $s2, 0x20($sp)
/* 0160 */ lw     $s3, 0x24($sp)
/* 0164 */ jr     $ra
/* 0168 */ addiu  $sp, $sp, 0x38

# export 1
glabel DR_LaserCannon_control
/* 016C */ lui    $gp, 0x0
/* 0170 */ ori    $gp, $gp, 0x0
/* 0174 */ nop
/* 0178 */ addiu  $sp, $sp, -0x50
/* 017C */ sw     $s1, 0x2C($sp)
/* 0180 */ or     $s1, $a0, $zero
/* 0184 */ sw     $ra, 0x34($sp)
/* 0188 */ sw     $gp, 0x30($sp)
/* 018C */ sw     $s0, 0x28($sp)
/* 0190 */ lw     $t6, 0x4C($s1)
/* 0194 */ lw     $s0, 0xB8($s1)
/* 0198 */ sw     $t6, 0x40($sp)
/* 019C */ lw     $t7, 0x28($s0)
/* 01A0 */ srl    $t8, $t7, 31
/* 01A4 */ beqz   $t8, .L1E4
/* 01A8 */ nop
/* 01AC */ lh     $t9, 0x6($s1)
/* 01B0 */ or     $a0, $s1, $zero
/* 01B4 */ ori    $t0, $t9, 0x4000
/* 01B8 */ sh     $t0, 0x6($s1)
/* 01BC */ lw     $t9, GOT_objListRemove($gp)
/* 01C0 */ jalr   $t9
/* 01C4 */ nop
/* 01C8 */ lw     $gp, 0x30($sp)
/* 01CC */ or     $a0, $s1, $zero
/* 01D0 */ lw     $t9, GOT_func_800267A4($gp)
/* 01D4 */ jalr   $t9
/* 01D8 */ nop
/* 01DC */ b      .L688
/* 01E0 */ lw     $gp, 0x30($sp)
.L1E4:
/* 01E4 */ lw     $t9, GOT_text($gp)
/* 01E8 */ or     $a0, $s1, $zero
/* 01EC */ addiu  $a1, $s0, 0x24
/* 01F0 */ addiu  $t9, $t9, %lo(DR_LaserCannon_findTarget)
/* 01F4 */ jalr   $t9
/* 01F8 */ nop
/* 01FC */ beqz   $v0, .L618
/* 0200 */ lw     $gp, 0x30($sp)
/* 0204 */ lw     $t9, GOT_vec3fDistanceXZ($gp)
/* 0208 */ addiu  $a0, $v0, 0x18
/* 020C */ addiu  $a1, $s1, 0x18
/* 0210 */ jalr   $t9
/* 0214 */ sw     $v0, 0x4C($sp)
/* 0218 */ lw     $gp, 0x30($sp)
/* 021C */ lw     $t1, 0x2C($s0)
/* 0220 */ mov.s  $f2, $f0
/* 0224 */ lw     $t2, GOT_D_8008C950($gp)
/* 0228 */ lbu    $t2, 0x0($t2)
/* 022C */ addu   $t3, $t1, $t2
/* 0230 */ sw     $t3, 0x2C($s0)
/* 0234 */ lw     $t4, 0x40($sp)
/* 0238 */ lh     $t5, 0x1A($t4)
/* 023C */ mtc1   $t5, $f4
/* 0240 */ nop
/* 0244 */ cvt.s.w $f6, $f4
/* 0248 */ c.lt.s $f0, $f6
/* 024C */ nop
/* 0250 */ bc1fl  .L5D8
/* 0254 */ lw     $t4, 0x28($s0)
/* 0258 */ lw     $t9, GOT_func_8002394C($gp)
/* 025C */ swc1   $f2, 0x3C($sp)
/* 0260 */ jalr   $t9
/* 0264 */ nop
/* 0268 */ lw     $t6, 0x4C($sp)
/* 026C */ lw     $gp, 0x30($sp)
/* 0270 */ lwc1   $f2, 0x3C($sp)
/* 0274 */ beql   $v0, $t6, .L350
/* 0278 */ lw     $t0, 0x7C($s0)
/* 027C */ lh     $t7, 0x46($s1)
/* 0280 */ addiu  $at, $zero, 0x417
/* 0284 */ bnel   $t7, $at, .L350
/* 0288 */ lw     $t0, 0x7C($s0)
/* 028C */ lw     $v0, 0x7C($s0)
/* 0290 */ lui    $at, 0x4316
/* 0294 */ sll    $t8, $v0, 9
/* 0298 */ srl    $v0, $t8, 31
/* 029C */ bnez   $v0, .L2F4
/* 02A0 */ nop
/* 02A4 */ mtc1   $at, $f8
/* 02A8 */ nop
/* 02AC */ c.lt.s $f2, $f8
/* 02B0 */ nop
/* 02B4 */ bc1f   .L2F4
/* 02B8 */ nop
/* 02BC */ lw     $t0, GOT_gDLL_animseq($gp)
/* 02C0 */ addiu  $a0, $zero, 0x4
/* 02C4 */ or     $a1, $s1, $zero
/* 02C8 */ lw     $t0, 0x0($t0)
/* 02CC */ addiu  $a2, $zero, -0x1
/* 02D0 */ lw     $t1, 0x0($t0)
/* 02D4 */ lw     $t9, 0x48($t1)  # gDLL_animseq[17]
/* 02D8 */ jalr   $t9
/* 02DC */ nop
/* 02E0 */ lbu    $t3, 0x7D($s0)
/* 02E4 */ lw     $gp, 0x30($sp)
/* 02E8 */ ori    $t4, $t3, 0x40
/* 02EC */ b      .L688
/* 02F0 */ sb     $t4, 0x7D($s0)
.L2F4:
/* 02F4 */ beqz   $v0, .L34C
/* 02F8 */ lui    $at, 0x432A
/* 02FC */ mtc1   $at, $f10
/* 0300 */ nop
/* 0304 */ c.lt.s $f10, $f2
/* 0308 */ nop
/* 030C */ bc1fl  .L350
/* 0310 */ lw     $t0, 0x7C($s0)
/* 0314 */ lw     $t5, GOT_gDLL_animseq($gp)
/* 0318 */ addiu  $a0, $zero, 0x3
/* 031C */ or     $a1, $s1, $zero
/* 0320 */ lw     $t5, 0x0($t5)
/* 0324 */ addiu  $a2, $zero, -0x1
/* 0328 */ lw     $t6, 0x0($t5)
/* 032C */ lw     $t9, 0x48($t6)  # gDLL_animseq[17]
/* 0330 */ jalr   $t9
/* 0334 */ nop
/* 0338 */ lbu    $t7, 0x7D($s0)
/* 033C */ lw     $gp, 0x30($sp)
/* 0340 */ andi   $t8, $t7, 0xFFBF
/* 0344 */ b      .L688
/* 0348 */ sb     $t8, 0x7D($s0)
.L34C:
/* 034C */ lw     $t0, 0x7C($s0)
.L350:
/* 0350 */ sll    $t2, $t0, 9
/* 0354 */ bltz   $t2, .L618
/* 0358 */ nop
/* 035C */ lh     $t3, 0x46($s1)
/* 0360 */ addiu  $at, $zero, 0x417
/* 0364 */ bnel   $t3, $at, .L38C
/* 0368 */ lw     $t4, 0x28($s0)
/* 036C */ lw     $t9, GOT_text($gp)
/* 0370 */ or     $a0, $s1, $zero
/* 0374 */ or     $a1, $zero, $zero
/* 0378 */ addiu  $t9, $t9, %lo(DR_LaserCannon_scrollTexture)
/* 037C */ jalr   $t9
/* 0380 */ nop
/* 0384 */ lw     $gp, 0x30($sp)
/* 0388 */ lw     $t4, 0x28($s0)
.L38C:
/* 038C */ lw     $t2, 0x40($sp)
/* 0390 */ sll    $t6, $t4, 1
/* 0394 */ bltzl  $t6, .L3D8
/* 0398 */ lb     $t3, 0x19($t2)
/* 039C */ lw     $t9, GOT_gDLL_animseq($gp)
/* 03A0 */ addiu  $a0, $zero, 0x1
/* 03A4 */ or     $a1, $s1, $zero
/* 03A8 */ lw     $t9, 0x0($t9)
/* 03AC */ addiu  $a2, $zero, -0x1
/* 03B0 */ lw     $t7, 0x0($t9)
/* 03B4 */ lw     $t9, 0x48($t7)  # gDLL_animseq[17]
/* 03B8 */ jalr   $t9
/* 03BC */ nop
/* 03C0 */ lbu    $t0, 0x28($s0)
/* 03C4 */ lw     $gp, 0x30($sp)
/* 03C8 */ ori    $t1, $t0, 0x40
/* 03CC */ b      .L688
/* 03D0 */ sb     $t1, 0x28($s0)
/* 03D4 */ lb     $t3, 0x19($t2)
.L3D8:
/* 03D8 */ lw     $t5, 0x2C($s0)
/* 03DC */ sll    $t4, $t3, 2
/* 03E0 */ sltu   $at, $t4, $t5
/* 03E4 */ beqz   $at, .L54C
/* 03E8 */ nop
/* 03EC */ lh     $t6, 0x1C($t2)
/* 03F0 */ addiu  $at, $zero, 0x168
/* 03F4 */ beq    $t6, $at, .L494
/* 03F8 */ nop
/* 03FC */ lw     $t9, GOT_objGetAngleTo($gp)
/* 0400 */ or     $a0, $s1, $zero
/* 0404 */ lw     $a1, 0x4C($sp)
/* 0408 */ jalr   $t9
/* 040C */ or     $a2, $zero, $zero
/* 0410 */ bltz   $v0, .L438
/* 0414 */ lw     $gp, 0x30($sp)
/* 0418 */ lw     $t9, GOT_objGetAngleTo($gp)
/* 041C */ or     $a0, $s1, $zero
/* 0420 */ lw     $a1, 0x4C($sp)
/* 0424 */ jalr   $t9
/* 0428 */ or     $a2, $zero, $zero
/* 042C */ lw     $gp, 0x30($sp)
/* 0430 */ b      .L454
/* 0434 */ or     $v1, $v0, $zero
.L438:
/* 0438 */ lw     $t9, GOT_objGetAngleTo($gp)
/* 043C */ or     $a0, $s1, $zero
/* 0440 */ lw     $a1, 0x4C($sp)
/* 0444 */ jalr   $t9
/* 0448 */ or     $a2, $zero, $zero
/* 044C */ lw     $gp, 0x30($sp)
/* 0450 */ negu   $v1, $v0
.L454:
/* 0454 */ lw     $t7, 0x40($sp)
/* 0458 */ lw     $at, GOT_ro($gp)
/* 045C */ lh     $t9, 0x1C($t7)
/* 0460 */ lwc1   $f4, %lo(ro_64)($at)
/* 0464 */ mtc1   $t9, $f16
/* 0468 */ nop
/* 046C */ cvt.s.w $f18, $f16
/* 0470 */ mul.s  $f6, $f18, $f4
/* 0474 */ trunc.w.s $f8, $f6
/* 0478 */ mfc1   $t0, $f8
/* 047C */ nop
/* 0480 */ sll    $t1, $t0, 16
/* 0484 */ sra    $t3, $t1, 16
/* 0488 */ slt    $at, $v1, $t3
/* 048C */ beqz   $at, .L54C
/* 0490 */ nop
.L494:
/* 0494 */ lw     $t4, GOT_gDLL_amsfx($gp)
/* 0498 */ sw     $zero, 0x10($sp)
/* 049C */ sw     $zero, 0x14($sp)
/* 04A0 */ lw     $t4, 0x0($t4)
/* 04A4 */ sw     $zero, 0x18($sp)
/* 04A8 */ or     $a0, $s1, $zero
/* 04AC */ lw     $t5, 0x0($t4)
/* 04B0 */ addiu  $a1, $zero, 0x84A
/* 04B4 */ addiu  $a2, $zero, 0x7F
/* 04B8 */ lw     $t9, 0xC($t5)  # gDLL_amsfx[2]
/* 04BC */ or     $a3, $zero, $zero
/* 04C0 */ jalr   $t9
/* 04C4 */ nop
/* 04C8 */ lw     $gp, 0x30($sp)
/* 04CC */ or     $a0, $s1, $zero
/* 04D0 */ lw     $a1, 0x4C($sp)
/* 04D4 */ lw     $t9, GOT_text($gp)
/* 04D8 */ lui    $a2, 0x40C0
/* 04DC */ addiu  $a3, $s0, 0x18
/* 04E0 */ addiu  $t9, $t9, %lo(DR_LaserCannon_fireBullet)
/* 04E4 */ jalr   $t9
/* 04E8 */ nop
/* 04EC */ lw     $gp, 0x30($sp)
/* 04F0 */ or     $a0, $s1, $zero
/* 04F4 */ or     $a1, $zero, $zero
/* 04F8 */ lw     $t9, GOT_objSetAnim($gp)
/* 04FC */ addiu  $a2, $zero, 0x0
/* 0500 */ or     $a3, $zero, $zero
/* 0504 */ jalr   $t9
/* 0508 */ nop
/* 050C */ lw     $gp, 0x30($sp)
/* 0510 */ sw     $zero, 0x10($sp)
/* 0514 */ sw     $zero, 0x14($sp)
/* 0518 */ lw     $t2, GOT_gDLL_amsfx($gp)
/* 051C */ sw     $zero, 0x18($sp)
/* 0520 */ or     $a0, $s1, $zero
/* 0524 */ lw     $t2, 0x0($t2)
/* 0528 */ addiu  $a1, $zero, 0x84B
/* 052C */ addiu  $a2, $zero, 0x7F
/* 0530 */ lw     $t6, 0x0($t2)
/* 0534 */ or     $a3, $zero, $zero
/* 0538 */ lw     $t9, 0xC($t6)  # gDLL_amsfx[2]
/* 053C */ jalr   $t9
/* 0540 */ nop
/* 0544 */ lw     $gp, 0x30($sp)
/* 0548 */ sw     $zero, 0x2C($s0)
.L54C:
/* 054C */ lw     $t9, GOT_text($gp)
/* 0550 */ lw     $t7, 0x40($sp)
/* 0554 */ or     $a0, $s1, $zero
/* 0558 */ addiu  $t9, $t9, %lo(DR_LaserCannon_aim)
/* 055C */ lw     $a1, 0x4C($sp)
/* 0560 */ addiu  $a2, $s0, 0x34
/* 0564 */ jalr   $t9
/* 0568 */ lh     $a3, 0x1C($t7)
/* 056C */ beqz   $v0, .L618
/* 0570 */ lw     $gp, 0x30($sp)
/* 0574 */ lw     $t8, GOT_gDLL_amsfx($gp)
/* 0578 */ lw     $a0, 0x30($s0)
/* 057C */ lw     $t8, 0x0($t8)
/* 0580 */ lw     $t0, 0x0($t8)
/* 0584 */ lw     $t9, 0x24($t0)  # gDLL_amsfx[8]
/* 0588 */ jalr   $t9
/* 058C */ nop
/* 0590 */ bnez   $v0, .L618
/* 0594 */ lw     $gp, 0x30($sp)
/* 0598 */ lw     $t1, GOT_gDLL_amsfx($gp)
/* 059C */ sw     $zero, 0x10($sp)
/* 05A0 */ sw     $zero, 0x14($sp)
/* 05A4 */ lw     $t1, 0x0($t1)
/* 05A8 */ sw     $zero, 0x18($sp)
/* 05AC */ or     $a0, $s1, $zero
/* 05B0 */ lw     $t3, 0x0($t1)
/* 05B4 */ addiu  $a1, $zero, 0x850
/* 05B8 */ addiu  $a2, $zero, 0x64
/* 05BC */ lw     $t9, 0xC($t3)  # gDLL_amsfx[2]
/* 05C0 */ addiu  $a3, $s0, 0x30
/* 05C4 */ jalr   $t9
/* 05C8 */ nop
/* 05CC */ b      .L618
/* 05D0 */ lw     $gp, 0x30($sp)
/* 05D4 */ lw     $t4, 0x28($s0)
.L5D8:
/* 05D8 */ sll    $t2, $t4, 1
/* 05DC */ bgez   $t2, .L618
/* 05E0 */ nop
/* 05E4 */ lw     $t6, GOT_gDLL_animseq($gp)
/* 05E8 */ addiu  $a0, $zero, 0x2
/* 05EC */ or     $a1, $s1, $zero
/* 05F0 */ lw     $t6, 0x0($t6)
/* 05F4 */ addiu  $a2, $zero, -0x1
/* 05F8 */ lw     $t7, 0x0($t6)
/* 05FC */ lw     $t9, 0x48($t7)  # gDLL_animseq[17]
/* 0600 */ jalr   $t9
/* 0604 */ nop
/* 0608 */ lbu    $t8, 0x28($s0)
/* 060C */ lw     $gp, 0x30($sp)
/* 0610 */ andi   $t0, $t8, 0xFFBF
/* 0614 */ sb     $t0, 0x28($s0)
.L618:
/* 0618 */ lw     $t9, GOT_func_80060B20($gp)
/* 061C */ lw     $a0, GOT_ro($gp)
/* 0620 */ lw     $a1, 0x2C($s0)
/* 0624 */ jalr   $t9
/* 0628 */ addiu  $a0, $a0, %lo(ro_0)
/* 062C */ lw     $gp, 0x30($sp)
/* 0630 */ lw     $t9, GOT_func_8002394C($gp)
/* 0634 */ jalr   $t9
/* 0638 */ nop
/* 063C */ lw     $gp, 0x30($sp)
/* 0640 */ beqz   $v0, .L664
/* 0644 */ or     $a0, $v0, $zero
/* 0648 */ lw     $t1, 0x68($v0)
/* 064C */ addiu  $a1, $zero, 0x2
/* 0650 */ lw     $t3, 0x0($t1)
/* 0654 */ lw     $t9, 0x3C($t3)
/* 0658 */ jalr   $t9
/* 065C */ nop
/* 0660 */ lw     $gp, 0x30($sp)
.L664:
/* 0664 */ lw     $t9, GOT_objAdvanceAnim($gp)
/* 0668 */ lw     $a2, GOT_D_8008C958($gp)
/* 066C */ lui    $a1, 0x3C93
/* 0670 */ ori    $a1, $a1, 0x74BC
/* 0674 */ or     $a0, $s1, $zero
/* 0678 */ or     $a3, $zero, $zero
/* 067C */ jalr   $t9
/* 0680 */ lw     $a2, 0x0($a2)
/* 0684 */ lw     $gp, 0x30($sp)
.L688:
/* 0688 */ lw     $ra, 0x34($sp)
/* 068C */ lw     $s0, 0x28($sp)
/* 0690 */ lw     $s1, 0x2C($sp)
/* 0694 */ jr     $ra
/* 0698 */ addiu  $sp, $sp, 0x50

# export 2
glabel DR_LaserCannon_update
/* 069C */ lui    $gp, 0x0
/* 06A0 */ ori    $gp, $gp, 0x0
/* 06A4 */ nop
/* 06A8 */ addiu  $sp, $sp, -0x60
/* 06AC */ sw     $ra, 0x24($sp)
/* 06B0 */ sw     $gp, 0x20($sp)
/* 06B4 */ sw     $s0, 0x1C($sp)
/* 06B8 */ sw     $a0, 0x60($sp)
/* 06BC */ lw     $t7, GOT_data($gp)
/* 06C0 */ lw     $t6, 0x60($sp)
/* 06C4 */ lw     $t9, GOT_func_8002394C($gp)
/* 06C8 */ lw     $t7, %lo(data_0)($t7)
/* 06CC */ lw     $s0, 0xB8($t6)
/* 06D0 */ jalr   $t9
/* 06D4 */ sw     $t7, 0x50($sp)
/* 06D8 */ lw     $t8, 0x60($sp)
/* 06DC */ sw     $v0, 0x48($sp)
/* 06E0 */ lw     $gp, 0x20($sp)
/* 06E4 */ lw     $t9, 0x4C($t8)
/* 06E8 */ addiu  $a0, $sp, 0x28
/* 06EC */ addiu  $a1, $zero, 0x18
/* 06F0 */ sw     $t9, 0x40($sp)
/* 06F4 */ lw     $t9, GOT_bzero($gp)
/* 06F8 */ jalr   $t9
/* 06FC */ nop
/* 0700 */ lw     $t0, 0x28($s0)
/* 0704 */ lw     $gp, 0x20($sp)
/* 0708 */ lw     $a0, 0x60($sp)
/* 070C */ srl    $t1, $t0, 31
/* 0710 */ bnel   $t1, $zero, .L858
/* 0714 */ lw     $ra, 0x24($sp)
/* 0718 */ lw     $t9, GOT_objGetHit($gp)
/* 071C */ addiu  $a1, $sp, 0x44
/* 0720 */ or     $a2, $zero, $zero
/* 0724 */ jalr   $t9
/* 0728 */ addiu  $a3, $sp, 0x54
/* 072C */ addiu  $at, $zero, 0x5
/* 0730 */ lw     $gp, 0x20($sp)
/* 0734 */ bne    $v0, $at, .L844
/* 0738 */ sw     $v0, 0x58($sp)
/* 073C */ lw     $t2, 0x44($sp)
/* 0740 */ lw     $t3, 0x14($s0)
/* 0744 */ beql   $t2, $t3, .L848
/* 0748 */ lw     $t0, 0x58($sp)
/* 074C */ sw     $t2, 0x14($s0)
/* 0750 */ lw     $t5, 0x54($sp)
/* 0754 */ lb     $t4, 0x7C($s0)
/* 0758 */ subu   $t6, $t4, $t5
/* 075C */ sb     $t6, 0x7C($s0)
/* 0760 */ lb     $t7, 0x7C($s0)
/* 0764 */ bgtzl  $t7, .L848
/* 0768 */ lw     $t0, 0x58($sp)
/* 076C */ lbu    $t9, 0x28($s0)
/* 0770 */ addiu  $a1, $zero, 0x1
/* 0774 */ ori    $t0, $t9, 0x80
/* 0778 */ sb     $t0, 0x28($s0)
/* 077C */ lw     $t9, GOT_bitTableSet($gp)
/* 0780 */ lw     $t1, 0x40($sp)
/* 0784 */ jalr   $t9
/* 0788 */ lh     $a0, 0x1E($t1)
/* 078C */ lw     $a0, 0x48($sp)
/* 0790 */ lw     $gp, 0x20($sp)
/* 0794 */ beqz   $a0, .L7BC
/* 0798 */ nop
/* 079C */ lw     $t3, 0x68($a0)
/* 07A0 */ or     $a1, $zero, $zero
/* 07A4 */ or     $a2, $zero, $zero
/* 07A8 */ lw     $t2, 0x0($t3)
/* 07AC */ lw     $t9, 0x58($t2)
/* 07B0 */ jalr   $t9
/* 07B4 */ nop
/* 07B8 */ lw     $gp, 0x20($sp)
.L7BC:
/* 07BC */ lw     $t9, GOT_dllLoad($gp)
/* 07C0 */ addiu  $a0, $zero, 0x104C
/* 07C4 */ addiu  $a1, $zero, 0x1
/* 07C8 */ jalr   $t9
/* 07CC */ nop
/* 07D0 */ addiu  $t4, $zero, -0x1
/* 07D4 */ addiu  $t5, $sp, 0x50
/* 07D8 */ sw     $v0, 0x4C($sp)
/* 07DC */ sw     $t5, 0x14($sp)
/* 07E0 */ sw     $t4, 0x10($sp)
/* 07E4 */ lw     $t6, 0x0($v0)
/* 07E8 */ lw     $gp, 0x20($sp)
/* 07EC */ lw     $a0, 0x60($sp)
/* 07F0 */ lw     $t9, 0x4($t6)
/* 07F4 */ or     $a1, $zero, $zero
/* 07F8 */ addiu  $a2, $sp, 0x28
/* 07FC */ jalr   $t9
/* 0800 */ addiu  $a3, $zero, 0x2
/* 0804 */ lw     $gp, 0x20($sp)
/* 0808 */ lw     $a0, 0x4C($sp)
/* 080C */ lw     $t9, GOT_dllFree($gp)
/* 0810 */ jalr   $t9
/* 0814 */ nop
/* 0818 */ lw     $gp, 0x20($sp)
/* 081C */ or     $a0, $zero, $zero
/* 0820 */ lw     $a1, 0x60($sp)
/* 0824 */ lw     $t7, GOT_gDLL_animseq($gp)
/* 0828 */ addiu  $a2, $zero, -0x1
/* 082C */ lw     $t7, 0x0($t7)
/* 0830 */ lw     $t8, 0x0($t7)
/* 0834 */ lw     $t9, 0x48($t8)  # gDLL_animseq[17]
/* 0838 */ jalr   $t9
/* 083C */ nop
/* 0840 */ lw     $gp, 0x20($sp)
.L844:
/* 0844 */ lw     $t0, 0x58($sp)
.L848:
/* 0848 */ bnel   $t0, $zero, .L858
/* 084C */ lw     $ra, 0x24($sp)
/* 0850 */ sw     $zero, 0x14($s0)
/* 0854 */ lw     $ra, 0x24($sp)
.L858:
/* 0858 */ lw     $s0, 0x1C($sp)
/* 085C */ addiu  $sp, $sp, 0x60
/* 0860 */ jr     $ra
/* 0864 */ nop

# export 3
glabel DR_LaserCannon_print
/* 0868 */ lui    $gp, 0x0
/* 086C */ ori    $gp, $gp, 0x0
/* 0870 */ nop
/* 0874 */ addiu  $sp, $sp, -0x30
/* 0878 */ sw     $ra, 0x24($sp)
/* 087C */ sw     $gp, 0x20($sp)
/* 0880 */ lb     $t6, 0x47($sp)
/* 0884 */ lw     $v0, 0xB8($a0)
/* 0888 */ lw     $t7, 0x40($sp)
/* 088C */ beqz   $t6, .L8E0
/* 0890 */ lui    $at, 0x3F80
/* 0894 */ lw     $t9, GOT_objDrawModel($gp)
/* 0898 */ mtc1   $at, $f4
/* 089C */ sw     $t7, 0x10($sp)
/* 08A0 */ sw     $v0, 0x2C($sp)
/* 08A4 */ sw     $a0, 0x30($sp)
/* 08A8 */ jalr   $t9
/* 08AC */ swc1   $f4, 0x14($sp)
/* 08B0 */ lw     $gp, 0x20($sp)
/* 08B4 */ lw     $v0, 0x2C($sp)
/* 08B8 */ lw     $a0, 0x30($sp)
/* 08BC */ lw     $t9, GOT_objGetAttachPoint($gp)
/* 08C0 */ addiu  $t8, $v0, 0x20
/* 08C4 */ sw     $t8, 0x10($sp)
/* 08C8 */ or     $a1, $zero, $zero
/* 08CC */ sw     $zero, 0x14($sp)
/* 08D0 */ addiu  $a2, $v0, 0x18
/* 08D4 */ jalr   $t9
/* 08D8 */ addiu  $a3, $v0, 0x1C
/* 08DC */ lw     $gp, 0x20($sp)
.L8E0:
/* 08E0 */ lw     $ra, 0x24($sp)
/* 08E4 */ addiu  $sp, $sp, 0x30
/* 08E8 */ jr     $ra
/* 08EC */ nop

# export 4
glabel DR_LaserCannon_free
/* 08F0 */ lui    $gp, 0x0
/* 08F4 */ ori    $gp, $gp, 0x0
/* 08F8 */ nop
/* 08FC */ addiu  $sp, $sp, -0x28
/* 0900 */ sw     $s0, 0x14($sp)
/* 0904 */ or     $s0, $a1, $zero
/* 0908 */ sw     $ra, 0x24($sp)
/* 090C */ sw     $gp, 0x20($sp)
/* 0910 */ sw     $s2, 0x1C($sp)
/* 0914 */ sw     $s1, 0x18($sp)
/* 0918 */ lw     $t9, GOT_objRemoveFromGroup($gp)
/* 091C */ lw     $s2, 0xB8($a0)
/* 0920 */ addiu  $a1, $zero, 0x4
/* 0924 */ jalr   $t9
/* 0928 */ nop
/* 092C */ bnez   $s0, .L968
/* 0930 */ lw     $gp, 0x20($sp)
/* 0934 */ or     $s1, $s2, $zero
/* 0938 */ addiu  $s2, $zero, 0x14
/* 093C */ or     $s0, $zero, $zero
.L940:
/* 0940 */ lw     $a0, 0x0($s1)
/* 0944 */ lw     $t6, 0x68($a0)
/* 0948 */ lw     $t7, 0x0($t6)
/* 094C */ lw     $t9, 0x28($t7)
/* 0950 */ jalr   $t9
/* 0954 */ nop
/* 0958 */ addiu  $s0, $s0, 0x4
/* 095C */ addiu  $s1, $s1, 0x4
/* 0960 */ bne    $s0, $s2, .L940
/* 0964 */ lw     $gp, 0x20($sp)
.L968:
/* 0968 */ lw     $ra, 0x24($sp)
/* 096C */ lw     $s0, 0x14($sp)
/* 0970 */ lw     $s1, 0x18($sp)
/* 0974 */ lw     $s2, 0x1C($sp)
/* 0978 */ jr     $ra
/* 097C */ addiu  $sp, $sp, 0x28

# export 5
glabel DR_LaserCannon_getModelFlags
/* 0980 */ sw     $a0, 0x0($sp)
/* 0984 */ or     $v0, $zero, $zero
/* 0988 */ jr     $ra
/* 098C */ nop

# export 6
glabel DR_LaserCannon_getStateSize
/* 0990 */ sw     $a0, 0x0($sp)
/* 0994 */ sw     $a1, 0x4($sp)
/* 0998 */ addiu  $v0, $zero, 0x80
/* 099C */ jr     $ra
/* 09A0 */ nop

# sidekick being a decoy for 600 ticks, else the player's mount, else the player
glabel DR_LaserCannon_findTarget
/* 09A4 */ lui    $gp, 0x0
/* 09A8 */ ori    $gp, $gp, 0x0
/* 09AC */ nop
/* 09B0 */ addiu  $sp, $sp, -0x28
/* 09B4 */ sw     $s1, 0x1C($sp)
/* 09B8 */ or     $s1, $a1, $zero
/* 09BC */ sw     $ra, 0x24($sp)
/* 09C0 */ sw     $gp, 0x20($sp)
/* 09C4 */ sw     $s0, 0x18($sp)
/* 09C8 */ sw     $a0, 0x28($sp)
/* 09CC */ lw     $t9, GOT_func_8002394C($gp)
/* 09D0 */ jalr   $t9
/* 09D4 */ nop
/* 09D8 */ lw     $gp, 0x20($sp)
/* 09DC */ or     $s0, $v0, $zero
/* 09E0 */ lw     $a1, 0x0($s1)
/* 09E4 */ lw     $t9, GOT_func_80060B20($gp)
/* 09E8 */ lw     $a0, GOT_ro($gp)
/* 09EC */ jalr   $t9
/* 09F0 */ addiu  $a0, $a0, %lo(ro_24)
/* 09F4 */ beqz   $s0, .LA70
/* 09F8 */ lw     $gp, 0x20($sp)
/* 09FC */ beqz   $s1, .LA70
/* 0A00 */ nop
/* 0A04 */ lw     $t6, 0x68($s0)
/* 0A08 */ or     $a0, $s0, $zero
/* 0A0C */ lw     $t7, 0x0($t6)
/* 0A10 */ lw     $t9, 0x64($t7)
/* 0A14 */ jalr   $t9
/* 0A18 */ nop
/* 0A1C */ beqz   $v0, .LA70
/* 0A20 */ lw     $gp, 0x20($sp)
/* 0A24 */ lw     $t0, GOT_D_8008C950($gp)
/* 0A28 */ lw     $t8, 0x0($s1)
/* 0A2C */ lbu    $t0, 0x0($t0)
/* 0A30 */ subu   $t1, $t8, $t0
/* 0A34 */ bgez   $t1, .LA68
/* 0A38 */ sw     $t1, 0x0($s1)
/* 0A3C */ lw     $t3, 0x68($s0)
/* 0A40 */ or     $a0, $s0, $zero
/* 0A44 */ or     $a1, $zero, $zero
/* 0A48 */ lw     $t4, 0x0($t3)
/* 0A4C */ or     $a2, $zero, $zero
/* 0A50 */ lw     $t9, 0x58($t4)
/* 0A54 */ jalr   $t9
/* 0A58 */ nop
/* 0A5C */ lw     $gp, 0x20($sp)
/* 0A60 */ addiu  $t5, $zero, 0x258
/* 0A64 */ sw     $t5, 0x0($s1)
.LA68:
/* 0A68 */ b      .LADC
/* 0A6C */ or     $v0, $s0, $zero
.LA70:
/* 0A70 */ lw     $t9, GOT_objGetPlayer($gp)
/* 0A74 */ jalr   $t9
/* 0A78 */ nop
/* 0A7C */ lw     $gp, 0x20($sp)
/* 0A80 */ beqz   $v0, .LAD8
/* 0A84 */ or     $s0, $v0, $zero
/* 0A88 */ lw     $t6, 0x68($v0)
/* 0A8C */ or     $a0, $v0, $zero
/* 0A90 */ lw     $t7, 0x0($t6)
/* 0A94 */ lw     $t9, 0x20($t7)
/* 0A98 */ jalr   $t9
/* 0A9C */ nop
/* 0AA0 */ beqz   $v0, .LAC0
/* 0AA4 */ lw     $gp, 0x20($sp)
/* 0AA8 */ lhu    $t8, 0xB0($v0)
/* 0AAC */ andi   $t0, $t8, 0x1000
/* 0AB0 */ bnel   $t0, $zero, .LAC4
/* 0AB4 */ lhu    $t1, 0xB0($s0)
/* 0AB8 */ b      .LAE0
/* 0ABC */ lw     $ra, 0x24($sp)
.LAC0:
/* 0AC0 */ lhu    $t1, 0xB0($s0)
.LAC4:
/* 0AC4 */ andi   $t2, $t1, 0x1000
/* 0AC8 */ bnel   $t2, $zero, .LADC
/* 0ACC */ or     $v0, $zero, $zero
/* 0AD0 */ b      .LADC
/* 0AD4 */ or     $v0, $s0, $zero
.LAD8:
/* 0AD8 */ or     $v0, $zero, $zero
.LADC:
/* 0ADC */ lw     $ra, 0x24($sp)
.LAE0:
/* 0AE0 */ lw     $s0, 0x18($sp)
/* 0AE4 */ lw     $s1, 0x1C($sp)
/* 0AE8 */ jr     $ra
/* 0AEC */ addiu  $sp, $sp, 0x28

# turns joint 0 to the target by a delayed angle; true if still off by more than 0x100
glabel DR_LaserCannon_aim
/* 0AF0 */ lui    $gp, 0x0
/* 0AF4 */ ori    $gp, $gp, 0x0
/* 0AF8 */ nop
/* 0AFC */ addiu  $sp, $sp, -0x50
/* 0B00 */ sw     $ra, 0x1C($sp)
/* 0B04 */ sw     $gp, 0x18($sp)
/* 0B08 */ sw     $a0, 0x50($sp)
/* 0B0C */ sw     $a1, 0x54($sp)
/* 0B10 */ sw     $a2, 0x58($sp)
/* 0B14 */ lw     $t9, GOT_objFindJoint($gp)
/* 0B18 */ lw     $a0, 0x50($sp)
/* 0B1C */ or     $a1, $zero, $zero
/* 0B20 */ jalr   $t9
/* 0B24 */ sw     $a3, 0x5C($sp)
/* 0B28 */ lw     $gp, 0x18($sp)
/* 0B2C */ lw     $v1, 0x54($sp)
/* 0B30 */ lw     $a3, 0x5C($sp)
/* 0B34 */ bnez   $v0, .LB44
/* 0B38 */ or     $t0, $v0, $zero
/* 0B3C */ b      .LD64
/* 0B40 */ or     $v0, $zero, $zero
.LB44:
/* 0B44 */ bnez   $v1, .LB6C
/* 0B48 */ lw     $v0, 0x50($sp)
/* 0B4C */ lh     $t6, 0x2($t0)
/* 0B50 */ lh     $t8, 0x0($t0)
/* 0B54 */ or     $v0, $zero, $zero
/* 0B58 */ sra    $t7, $t6, 1
/* 0B5C */ sra    $t9, $t8, 1
/* 0B60 */ sh     $t7, 0x2($t0)
/* 0B64 */ b      .LD64
/* 0B68 */ sh     $t9, 0x0($t0)
.LB6C:
/* 0B6C */ lwc1   $f4, 0xC($v1)
/* 0B70 */ lwc1   $f6, 0xC($v0)
/* 0B74 */ lwc1   $f8, 0x14($v1)
/* 0B78 */ lwc1   $f10, 0x14($v0)
/* 0B7C */ sub.s  $f0, $f4, $f6
/* 0B80 */ lwc1   $f16, 0x10($v1)
/* 0B84 */ lwc1   $f18, 0x10($v0)
/* 0B88 */ sub.s  $f14, $f8, $f10
/* 0B8C */ mul.s  $f6, $f0, $f0
/* 0B90 */ lw     $t9, GOT_sqrtf($gp)
/* 0B94 */ sub.s  $f4, $f16, $f18
/* 0B98 */ mul.s  $f8, $f14, $f14
/* 0B9C */ swc1   $f14, 0x48($sp)
/* 0BA0 */ swc1   $f0, 0x4C($sp)
/* 0BA4 */ swc1   $f4, 0x44($sp)
/* 0BA8 */ sw     $t0, 0x3C($sp)
/* 0BAC */ sw     $a3, 0x5C($sp)
/* 0BB0 */ jalr   $t9
/* 0BB4 */ add.s  $f12, $f6, $f8
/* 0BB8 */ lw     $gp, 0x18($sp)
/* 0BBC */ lwc1   $f14, 0x48($sp)
/* 0BC0 */ swc1   $f0, 0x40($sp)
/* 0BC4 */ lw     $t9, GOT_arctan2f($gp)
/* 0BC8 */ lwc1   $f12, 0x4C($sp)
/* 0BCC */ jalr   $t9
/* 0BD0 */ nop
/* 0BD4 */ lw     $t4, 0x50($sp)
/* 0BD8 */ sll    $t2, $v0, 16
/* 0BDC */ sra    $t3, $t2, 16
/* 0BE0 */ lh     $t5, 0x0($t4)
/* 0BE4 */ ori    $at, $zero, 0x8001
/* 0BE8 */ lw     $gp, 0x18($sp)
/* 0BEC */ andi   $t6, $t5, 0xFFFF
/* 0BF0 */ subu   $t7, $t3, $t6
/* 0BF4 */ sll    $t8, $t7, 16
/* 0BF8 */ sra    $t9, $t8, 16
/* 0BFC */ slt    $at, $t9, $at
/* 0C00 */ sh     $t7, 0x34($sp)
/* 0C04 */ lw     $a3, 0x5C($sp)
/* 0C08 */ bnez   $at, .LC20
/* 0C0C */ lw     $t0, 0x3C($sp)
/* 0C10 */ lui    $at, 0xFFFF
/* 0C14 */ ori    $at, $at, 0x1
/* 0C18 */ addu   $t6, $t7, $at
/* 0C1C */ sh     $t6, 0x34($sp)
.LC20:
/* 0C20 */ lh     $v0, 0x34($sp)
/* 0C24 */ slti   $at, $v0, -0x8000
/* 0C28 */ beqz   $at, .LC38
/* 0C2C */ ori    $at, $zero, 0xFFFF
/* 0C30 */ addu   $t9, $v0, $at
/* 0C34 */ sh     $t9, 0x34($sp)
.LC38:
/* 0C38 */ lw     $t9, GOT_arctan2f($gp)
/* 0C3C */ lwc1   $f12, 0x44($sp)
/* 0C40 */ lwc1   $f14, 0x40($sp)
/* 0C44 */ sw     $a3, 0x5C($sp)
/* 0C48 */ jalr   $t9
/* 0C4C */ sw     $t0, 0x3C($sp)
/* 0C50 */ lw     $t7, 0x50($sp)
/* 0C54 */ sh     $v0, 0x36($sp)
/* 0C58 */ addiu  $at, $zero, 0x417
/* 0C5C */ lh     $t2, 0x46($t7)
/* 0C60 */ lw     $gp, 0x18($sp)
/* 0C64 */ lw     $a3, 0x5C($sp)
/* 0C68 */ lw     $t0, 0x3C($sp)
/* 0C6C */ beq    $t2, $at, .LC84
/* 0C70 */ lw     $t1, 0x58($sp)
/* 0C74 */ lh     $v0, 0x34($sp)
/* 0C78 */ ori    $at, $zero, 0x8000
/* 0C7C */ addu   $t5, $v0, $at
/* 0C80 */ sh     $t5, 0x34($sp)
.LC84:
/* 0C84 */ slti   $at, $a3, 0x168
/* 0C88 */ beqz   $at, .LD0C
/* 0C8C */ lh     $t7, 0x34($sp)
/* 0C90 */ mtc1   $a3, $f10
/* 0C94 */ lw     $at, GOT_ro($gp)
/* 0C98 */ or     $v0, $t1, $zero
/* 0C9C */ cvt.s.w $f16, $f10
/* 0CA0 */ lwc1   $f18, %lo(ro_68)($at)
/* 0CA4 */ addiu  $a0, $sp, 0x34
/* 0CA8 */ addiu  $a2, $sp, 0x38
/* 0CAC */ mul.s  $f4, $f16, $f18
/* 0CB0 */ trunc.w.s $f6, $f4
/* 0CB4 */ mfc1   $a3, $f6
/* 0CB8 */ nop
/* 0CBC */ sll    $t6, $a3, 16
/* 0CC0 */ sra    $a3, $t6, 16
/* 0CC4 */ negu   $a1, $a3
.LCC8:
/* 0CC8 */ lh     $t9, 0x0($a0)
/* 0CCC */ addiu  $a0, $a0, 0x2
/* 0CD0 */ sh     $t9, 0x14($v0)
/* 0CD4 */ lh     $v1, 0x14($v0)
/* 0CD8 */ slt    $at, $a3, $v1
/* 0CDC */ beql   $at, $zero, .LCF0
/* 0CE0 */ slt    $at, $v1, $a1
/* 0CE4 */ sh     $a3, 0x14($v0)
/* 0CE8 */ lh     $v1, 0x14($v0)
/* 0CEC */ slt    $at, $v1, $a1
.LCF0:
/* 0CF0 */ beqz   $at, .LCFC
/* 0CF4 */ nop
/* 0CF8 */ sh     $a1, 0x14($v0)
.LCFC:
/* 0CFC */ bne    $a0, $a2, .LCC8
/* 0D00 */ addiu  $v0, $v0, 0x24
/* 0D04 */ b      .LD1C
/* 0D08 */ lh     $t4, 0x14($t1)
.LD0C:
/* 0D0C */ sh     $t7, 0x14($t1)
/* 0D10 */ lh     $t2, 0x36($sp)
/* 0D14 */ sh     $t2, 0x38($t1)
/* 0D18 */ lh     $t4, 0x14($t1)
.LD1C:
/* 0D1C */ lh     $t5, 0x2($t0)
/* 0D20 */ lh     $t9, 0x0($t0)
/* 0D24 */ addu   $t3, $t4, $t5
/* 0D28 */ sra    $t6, $t3, 1
/* 0D2C */ sh     $t6, 0x2($t0)
/* 0D30 */ lh     $t8, 0x38($t1)
/* 0D34 */ lh     $t4, 0x2($t0)
/* 0D38 */ addu   $t7, $t8, $t9
/* 0D3C */ sra    $t2, $t7, 1
/* 0D40 */ sh     $t2, 0x0($t0)
/* 0D44 */ lh     $t5, 0x14($t1)
/* 0D48 */ subu   $v0, $t4, $t5
/* 0D4C */ bltz   $v0, .LD5C
/* 0D50 */ negu   $v1, $v0
/* 0D54 */ b      .LD5C
/* 0D58 */ or     $v1, $v0, $zero
.LD5C:
/* 0D5C */ slti   $v0, $v1, 0x101
/* 0D60 */ xori   $v0, $v0, 0x1
.LD64:
/* 0D64 */ lw     $ra, 0x1C($sp)
/* 0D68 */ addiu  $sp, $sp, 0x50
/* 0D6C */ jr     $ra
/* 0D70 */ nop

# takes the first free of its 5 bullets and fires it at the target
glabel DR_LaserCannon_fireBullet
/* 0D74 */ lui    $gp, 0x0
/* 0D78 */ ori    $gp, $gp, 0x0
/* 0D7C */ nop
/* 0D80 */ addiu  $sp, $sp, -0x68
/* 0D84 */ sw     $ra, 0x24($sp)
/* 0D88 */ sw     $gp, 0x20($sp)
/* 0D8C */ sw     $s1, 0x1C($sp)
/* 0D90 */ sw     $s0, 0x18($sp)
/* 0D94 */ sw     $a1, 0x6C($sp)
/* 0D98 */ sw     $a2, 0x70($sp)
/* 0D9C */ sw     $a3, 0x74($sp)
/* 0DA0 */ lw     $s1, 0xB8($a0)
/* 0DA4 */ or     $s0, $zero, $zero
/* 0DA8 */ lw     $a0, 0x0($s1)
/* 0DAC */ lw     $t6, 0x68($a0)
/* 0DB0 */ lw     $t7, 0x0($t6)
/* 0DB4 */ lw     $t9, 0x20($t7)
/* 0DB8 */ jalr   $t9
/* 0DBC */ nop
/* 0DC0 */ bnez   $v0, .LDFC
/* 0DC4 */ lw     $gp, 0x20($sp)
.LDC8:
/* 0DC8 */ addiu  $s0, $s0, 0x1
/* 0DCC */ slti   $at, $s0, 0x5
/* 0DD0 */ beqz   $at, .LDFC
/* 0DD4 */ sll    $t8, $s0, 2
/* 0DD8 */ addu   $t0, $s1, $t8
/* 0DDC */ lw     $a0, 0x0($t0)
/* 0DE0 */ lw     $t1, 0x68($a0)
/* 0DE4 */ lw     $t2, 0x0($t1)
/* 0DE8 */ lw     $t9, 0x20($t2)
/* 0DEC */ jalr   $t9
/* 0DF0 */ nop
/* 0DF4 */ beqz   $v0, .LDC8
/* 0DF8 */ lw     $gp, 0x20($sp)
.LDFC:
/* 0DFC */ addiu  $at, $zero, 0x5
/* 0E00 */ bne    $s0, $at, .LE10
/* 0E04 */ lw     $v0, 0x74($sp)
/* 0E08 */ b      .LE84
/* 0E0C */ or     $v0, $zero, $zero
.LE10:
/* 0E10 */ lwc1   $f4, 0x0($v0)
/* 0E14 */ sll    $t3, $s0, 2
/* 0E18 */ addu   $t4, $s1, $t3
/* 0E1C */ lw     $a0, 0x0($t4)
/* 0E20 */ swc1   $f4, 0x54($sp)
/* 0E24 */ lwc1   $f6, 0x4($v0)
/* 0E28 */ lw     $v1, 0x6C($sp)
/* 0E2C */ lui    $at, 0x41A0
/* 0E30 */ swc1   $f6, 0x58($sp)
/* 0E34 */ lwc1   $f8, 0x8($v0)
/* 0E38 */ mtc1   $at, $f18
/* 0E3C */ addiu  $a1, $sp, 0x48
/* 0E40 */ swc1   $f8, 0x5C($sp)
/* 0E44 */ lwc1   $f10, 0xC($v1)
/* 0E48 */ addiu  $a2, $sp, 0x30
/* 0E4C */ lw     $a3, 0x70($sp)
/* 0E50 */ swc1   $f10, 0x3C($sp)
/* 0E54 */ lwc1   $f16, 0x10($v1)
/* 0E58 */ add.s  $f4, $f16, $f18
/* 0E5C */ swc1   $f4, 0x40($sp)
/* 0E60 */ lwc1   $f6, 0x14($v1)
/* 0E64 */ swc1   $f6, 0x44($sp)
/* 0E68 */ lw     $t5, 0x68($a0)
/* 0E6C */ lw     $t6, 0x0($t5)
/* 0E70 */ lw     $t9, 0x24($t6)
/* 0E74 */ jalr   $t9
/* 0E78 */ nop
/* 0E7C */ lw     $gp, 0x20($sp)
/* 0E80 */ addiu  $v0, $zero, 0x1
.LE84:
/* 0E84 */ lw     $ra, 0x24($sp)
/* 0E88 */ lw     $s0, 0x18($sp)
/* 0E8C */ lw     $s1, 0x1C($sp)
/* 0E90 */ jr     $ra
/* 0E94 */ addiu  $sp, $sp, 0x68

# creates bullet object 0x429 80 above
glabel DR_LaserCannon_createBullet
/* 0E98 */ lui    $gp, 0x0
/* 0E9C */ ori    $gp, $gp, 0x0
/* 0EA0 */ nop
/* 0EA4 */ addiu  $sp, $sp, -0x28
/* 0EA8 */ sw     $ra, 0x24($sp)
/* 0EAC */ sw     $gp, 0x20($sp)
/* 0EB0 */ sw     $a0, 0x28($sp)
/* 0EB4 */ lw     $t9, GOT_objNewPlacement($gp)
/* 0EB8 */ addiu  $a0, $zero, 0x20
/* 0EBC */ addiu  $a1, $zero, 0x429
/* 0EC0 */ jalr   $t9
/* 0EC4 */ nop
/* 0EC8 */ lw     $v1, 0x28($sp)
/* 0ECC */ lw     $gp, 0x20($sp)
/* 0ED0 */ addiu  $t0, $zero, 0xFF
/* 0ED4 */ addiu  $t6, $zero, 0x429
/* 0ED8 */ addiu  $t7, $zero, 0x8
/* 0EDC */ addiu  $t8, $zero, 0x2
/* 0EE0 */ addiu  $t9, $zero, 0x1
/* 0EE4 */ sh     $t6, 0x0($v0)
/* 0EE8 */ sb     $t7, 0x2($v0)
/* 0EEC */ sb     $t8, 0x4($v0)
/* 0EF0 */ sb     $t0, 0x6($v0)
/* 0EF4 */ sb     $t9, 0x5($v0)
/* 0EF8 */ sb     $t0, 0x7($v0)
/* 0EFC */ lwc1   $f4, 0xC($v1)
/* 0F00 */ lui    $at, 0x42A0
/* 0F04 */ mtc1   $at, $f8
/* 0F08 */ swc1   $f4, 0x8($v0)
/* 0F0C */ lwc1   $f6, 0x10($v1)
/* 0F10 */ or     $a0, $v0, $zero
/* 0F14 */ addiu  $a1, $zero, 0x5
/* 0F18 */ add.s  $f10, $f6, $f8
/* 0F1C */ addiu  $a2, $zero, -0x1
/* 0F20 */ addiu  $a3, $zero, -0x1
/* 0F24 */ swc1   $f10, 0xC($v0)
/* 0F28 */ lwc1   $f16, 0x14($v1)
/* 0F2C */ swc1   $f16, 0x10($v0)
/* 0F30 */ lw     $t9, GOT_objCreate($gp)
/* 0F34 */ sw     $zero, 0x10($sp)
/* 0F38 */ jalr   $t9
/* 0F3C */ nop
/* 0F40 */ lw     $gp, 0x20($sp)
/* 0F44 */ lw     $ra, 0x24($sp)
/* 0F48 */ addiu  $sp, $sp, 0x28
/* 0F4C */ jr     $ra
/* 0F50 */ nop

# moves texture 0 by 8 per tick, wraps at 512
glabel DR_LaserCannon_scrollTexture
/* 0F54 */ lui    $gp, 0x0
/* 0F58 */ ori    $gp, $gp, 0x0
/* 0F5C */ nop
/* 0F60 */ addiu  $sp, $sp, -0x28
/* 0F64 */ sw     $ra, 0x1C($sp)
/* 0F68 */ sw     $gp, 0x18($sp)
/* 0F6C */ sw     $a1, 0x2C($sp)
/* 0F70 */ lw     $t9, GOT_objFindTexture($gp)
/* 0F74 */ lw     $a1, 0x2C($sp)
/* 0F78 */ or     $a2, $zero, $zero
/* 0F7C */ jalr   $t9
/* 0F80 */ nop
/* 0F84 */ beqz   $v0, .LFD4
/* 0F88 */ lw     $gp, 0x18($sp)
/* 0F8C */ lw     $t9, GOT_func_80060B20($gp)
/* 0F90 */ lw     $a0, GOT_ro($gp)
/* 0F94 */ lw     $a1, 0x2C($sp)
/* 0F98 */ sw     $v0, 0x24($sp)
/* 0F9C */ jalr   $t9
/* 0FA0 */ addiu  $a0, $a0, %lo(ro_58)
/* 0FA4 */ lw     $gp, 0x18($sp)
/* 0FA8 */ lw     $a2, 0x24($sp)
/* 0FAC */ lw     $t7, GOT_D_8008C950($gp)
/* 0FB0 */ lw     $t6, 0x0($a2)
/* 0FB4 */ lbu    $t7, 0x0($t7)
/* 0FB8 */ sll    $t8, $t7, 3
/* 0FBC */ addu   $v1, $t6, $t8
/* 0FC0 */ slti   $at, $v1, 0x201
/* 0FC4 */ bnel   $at, $zero, .LFD4
/* 0FC8 */ sw     $v1, 0x0($a2)
/* 0FCC */ addiu  $v1, $v1, -0x200
/* 0FD0 */ sw     $v1, 0x0($a2)
.LFD4:
/* 0FD4 */ lw     $ra, 0x1C($sp)
/* 0FD8 */ addiu  $sp, $sp, 0x28
/* 0FDC */ jr     $ra
/* 0FE0 */ nop
/* 0FE4 */ nop
/* 0FE8 */ nop
/* 0FEC */ nop

dll_rodata
ro_0:
    .asciz " Turret Timer %i "
    .balign 4
    .asciz " HHITS %i %i "
    .balign 4
ro_24:
    .asciz " DTIME %i "
    .balign 4
    .asciz " WARNING EXPR: This Object has no Head "
    .balign 4
ro_58:
    .asciz " Anim %i "
    .balign 4
ro_64:
    .word 0x43360A3D  # 182.04f
ro_68:
    .asciz "C6\n="
    .balign 4

dll_data
data_0:
    .word 0x000F0014
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
