# DLL 508 (id 0x812B): SHthorntail (objects: SHthorntail)
# text 0x1F80, rodata 0xB0, data 0x230, bss 0x0
.include "dll.inc"

dll_header 7, 1, 1
dll_ctor   SHthorntail_ctor
dll_dtor   SHthorntail_dtor
dll_export SHthorntail_setup  # 0
dll_export SHthorntail_control  # 1
dll_export SHthorntail_update  # 2
dll_export SHthorntail_print  # 3
dll_export SHthorntail_free  # 4
dll_export SHthorntail_getModelFlags  # 5
dll_export SHthorntail_getStateSize  # 6
dll_header_end

dll_got
got_import gDLL_objcollide, 0x10
got_import menuSet, 0x14
got_import D_8008CA24, 0x18
got_import objAddObjectType, 0x1C
got_import objGetPlayer, 0x20
got_import objReactToHit, 0x24
got_import gDLL_gameplay, 0x28
got_import vec3fDistance, 0x2C
got_import D_8008C958, 0x30
got_import objBlinkEyes, 0x34
got_import objDrawModel, 0x38
got_import menuUnset, 0x3C
got_import objFreeObjectType, 0x40
got_import mtxfFromTransform, 0x44
got_import mtxfTransformPoint, 0x48
got_import gDLL_curves, 0x4C
got_import objAdvanceAnim, 0x50
got_import bitTableGet, 0x54
got_import mathRnd, 0x58
got_import gDLL_animseq, 0x5C
got_import D_8008C950, 0x60
got_import gDLL_newday, 0x64
got_import joyGetPressed, 0x68
got_import vec3fDistanceXZ, 0x6C
got_import arctan2f, 0x70
got_import objMove, 0x74
got_import objCalcAnimSpeed, 0x78
got_import objSetAnim, 0x7C
got_import objSetBlendAnim, 0x80
got_import objFindTexture, 0x84
got_import objGetSidekick, 0x88
got_import vec3fDistanceSquared, 0x8C
got_import bitTableSet, 0x90
dll_gp_relocs
    .word SHthorntail_setup
    .word SHthorntail_control
    .word SHthorntail_print
    .word SHthorntail_free
    .word SHthorntail_updateShadowPos
    .word SHthorntail_findCurvePoint
    .word SHthorntail_seqCallback
    .word SHthorntail_setupKind1
    .word SHthorntail_initWander
    .word SHthorntail_updateKind1
    .word SHthorntail_updateWander
    .word SHthorntail_setupKind2
    .word SHthorntail_initWanderKind2
    .word SHthorntail_updateKind2
    .word SHthorntail_updateKind2Act1
    .word SHthorntail_setupKind3
    .word SHthorntail_initWanderKind3
    .word SHthorntail_updateKind3
dll_data_relocs
dll_got_end

dll_text

glabel SHthorntail_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel SHthorntail_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel SHthorntail_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x48
/* 0028 */ sw     $s0, 0x20($sp)
/* 002C */ or     $s0, $a0, $zero
/* 0030 */ sw     $ra, 0x2C($sp)
/* 0034 */ sw     $gp, 0x28($sp)
/* 0038 */ sw     $s1, 0x24($sp)
/* 003C */ or     $a2, $a1, $zero
/* 0040 */ lw     $t6, GOT_data($gp)
/* 0044 */ lw     $s1, 0xB8($s0)
/* 0048 */ addiu  $at, $zero, 0x1
/* 004C */ lw     $t6, %lo(data_224)($t6)
/* 0050 */ sw     $t6, 0x3C($sp)
/* 0054 */ lbu    $v0, 0x18($a2)
/* 0058 */ beq    $v0, $at, .L78
/* 005C */ addiu  $at, $zero, 0x2
/* 0060 */ beq    $v0, $at, .L98
/* 0064 */ addiu  $at, $zero, 0x3
/* 0068 */ beq    $v0, $at, .LB8
/* 006C */ nop
/* 0070 */ b      .LD4
/* 0074 */ nop
.L78:
/* 0078 */ lw     $t9, GOT_text($gp)
/* 007C */ or     $a0, $s0, $zero
/* 0080 */ or     $a1, $s1, $zero
/* 0084 */ addiu  $t9, $t9, %lo(SHthorntail_setupKind1)
/* 0088 */ jalr   $t9
/* 008C */ nop
/* 0090 */ b      .LD4
/* 0094 */ lw     $gp, 0x28($sp)
.L98:
/* 0098 */ lw     $t9, GOT_text($gp)
/* 009C */ or     $a0, $s0, $zero
/* 00A0 */ or     $a1, $s1, $zero
/* 00A4 */ addiu  $t9, $t9, %lo(SHthorntail_setupKind2)
/* 00A8 */ jalr   $t9
/* 00AC */ nop
/* 00B0 */ b      .LD4
/* 00B4 */ lw     $gp, 0x28($sp)
.LB8:
/* 00B8 */ lw     $t9, GOT_text($gp)
/* 00BC */ or     $a0, $s0, $zero
/* 00C0 */ or     $a1, $s1, $zero
/* 00C4 */ addiu  $t9, $t9, %lo(SHthorntail_setupKind3)
/* 00C8 */ jalr   $t9
/* 00CC */ nop
/* 00D0 */ lw     $gp, 0x28($sp)
.LD4:
/* 00D4 */ lw     $t7, GOT_gDLL_objcollide($gp)
/* 00D8 */ addiu  $a0, $s1, 0x4E4
/* 00DC */ sw     $a0, 0x34($sp)
/* 00E0 */ lw     $t7, 0x0($t7)
/* 00E4 */ lui    $a1, 0x600
/* 00E8 */ addiu  $a2, $zero, 0x400
/* 00EC */ lw     $t8, 0x0($t7)
/* 00F0 */ addiu  $a3, $zero, 0x1
/* 00F4 */ lw     $t9, 0x4($t8)  # gDLL_objcollide[0]
/* 00F8 */ jalr   $t9
/* 00FC */ nop
/* 0100 */ lw     $gp, 0x28($sp)
/* 0104 */ addiu  $t0, $sp, 0x3C
/* 0108 */ sw     $t0, 0x10($sp)
/* 010C */ lw     $t1, GOT_gDLL_objcollide($gp)
/* 0110 */ lw     $a2, GOT_data($gp)
/* 0114 */ lw     $a3, GOT_data($gp)
/* 0118 */ lw     $t1, 0x0($t1)
/* 011C */ lw     $a0, 0x34($sp)
/* 0120 */ addiu  $a1, $zero, 0x4
/* 0124 */ lw     $t2, 0x0($t1)
/* 0128 */ addiu  $a2, $a2, %lo(data_0)
/* 012C */ addiu  $a3, $a3, %lo(data_30)
/* 0130 */ lw     $t9, 0xC($t2)  # gDLL_objcollide[2]
/* 0134 */ jalr   $t9
/* 0138 */ nop
/* 013C */ lw     $gp, 0x28($sp)
/* 0140 */ or     $a0, $s0, $zero
/* 0144 */ lw     $a1, 0x34($sp)
/* 0148 */ lw     $t3, GOT_gDLL_objcollide($gp)
/* 014C */ lw     $t3, 0x0($t3)
/* 0150 */ lw     $t4, 0x0($t3)
/* 0154 */ lw     $t9, 0x20($t4)  # gDLL_objcollide[7]
/* 0158 */ jalr   $t9
/* 015C */ nop
/* 0160 */ lw     $v0, 0x64($s0)
/* 0164 */ lw     $gp, 0x28($sp)
/* 0168 */ addiu  $t7, $zero, 0x80
/* 016C */ lw     $t5, 0x30($v0)
/* 0170 */ lw     $t2, GOT_text($gp)
/* 0174 */ addiu  $t0, $zero, 0x5A
/* 0178 */ ori    $t6, $t5, 0xA30
/* 017C */ sw     $t6, 0x30($v0)
/* 0180 */ lw     $t8, 0x64($s0)
/* 0184 */ addiu  $t2, $t2, %lo(SHthorntail_seqCallback)
/* 0188 */ addiu  $t3, $zero, -0x1
/* 018C */ sb     $t7, 0x3A($t8)
/* 0190 */ lw     $t1, 0x64($s0)
/* 0194 */ addiu  $a0, $zero, 0x35
/* 0198 */ sb     $t0, 0x3B($t1)
/* 019C */ sw     $t2, 0xBC($s0)
/* 01A0 */ sb     $t3, 0x4B8($s1)
/* 01A4 */ lw     $t9, GOT_menuSet($gp)
/* 01A8 */ jalr   $t9
/* 01AC */ nop
/* 01B0 */ lw     $gp, 0x28($sp)
/* 01B4 */ addiu  $t4, $zero, 0x3
/* 01B8 */ sw     $t4, 0x10($sp)
/* 01BC */ lw     $t9, GOT_D_8008CA24($gp)
/* 01C0 */ or     $a0, $s0, $zero
/* 01C4 */ or     $a1, $s1, $zero
/* 01C8 */ lw     $t9, 0x4($t9)
/* 01CC */ addiu  $a2, $zero, -0x1FFF
/* 01D0 */ addiu  $a3, $zero, 0x2AAA
/* 01D4 */ lw     $t5, 0x0($t9)
/* 01D8 */ lw     $t9, 0xC($t5)
/* 01DC */ jalr   $t9
/* 01E0 */ nop
/* 01E4 */ lw     $gp, 0x28($sp)
/* 01E8 */ or     $a0, $s1, $zero
/* 01EC */ addiu  $a1, $zero, 0x190
/* 01F0 */ lw     $t6, GOT_D_8008CA24($gp)
/* 01F4 */ addiu  $a2, $zero, 0x1E
/* 01F8 */ lw     $t6, 0x4($t6)
/* 01FC */ lw     $t7, 0x0($t6)
/* 0200 */ lw     $t9, 0x18($t7)
/* 0204 */ jalr   $t9
/* 0208 */ nop
/* 020C */ lbu    $t8, 0x4A9($s1)
/* 0210 */ lw     $gp, 0x28($sp)
/* 0214 */ or     $a0, $s0, $zero
/* 0218 */ andi   $t0, $t8, 0xFFF7
/* 021C */ sb     $t0, 0x4A9($s1)
/* 0220 */ lw     $t9, GOT_objAddObjectType($gp)
/* 0224 */ addiu  $a1, $zero, 0x28
/* 0228 */ jalr   $t9
/* 022C */ nop
/* 0230 */ lw     $gp, 0x28($sp)
/* 0234 */ lw     $ra, 0x2C($sp)
/* 0238 */ lw     $s0, 0x20($sp)
/* 023C */ lw     $s1, 0x24($sp)
/* 0240 */ jr     $ra
/* 0244 */ addiu  $sp, $sp, 0x48

# export 1
glabel SHthorntail_control
/* 0248 */ lui    $gp, 0x0
/* 024C */ ori    $gp, $gp, 0x0
/* 0250 */ nop
/* 0254 */ addiu  $sp, $sp, -0x48
/* 0258 */ sw     $s0, 0x20($sp)
/* 025C */ or     $s0, $a0, $zero
/* 0260 */ sw     $ra, 0x2C($sp)
/* 0264 */ sw     $gp, 0x28($sp)
/* 0268 */ sw     $s1, 0x24($sp)
/* 026C */ lw     $t9, GOT_objGetPlayer($gp)
/* 0270 */ lw     $t6, 0x4C($s0)
/* 0274 */ lw     $s1, 0xB8($s0)
/* 0278 */ jalr   $t9
/* 027C */ sw     $t6, 0x40($sp)
/* 0280 */ sw     $v0, 0x3C($sp)
/* 0284 */ lbu    $t7, 0xAF($s0)
/* 0288 */ lw     $gp, 0x28($sp)
/* 028C */ addiu  $t9, $s1, 0x84C
/* 0290 */ andi   $t8, $t7, 0xFFF7
/* 0294 */ sb     $t8, 0xAF($s0)
/* 0298 */ lbu    $a3, 0x874($s1)
/* 029C */ sw     $t9, 0x10($sp)
/* 02A0 */ lw     $t9, GOT_objReactToHit($gp)
/* 02A4 */ lw     $a1, GOT_data($gp)
/* 02A8 */ or     $a0, $s0, $zero
/* 02AC */ addiu  $a2, $zero, 0xF
/* 02B0 */ jalr   $t9
/* 02B4 */ addiu  $a1, $a1, %lo(data_40)
/* 02B8 */ bnez   $v0, .L460
/* 02BC */ lw     $gp, 0x28($sp)
/* 02C0 */ lw     $t0, GOT_gDLL_gameplay($gp)
/* 02C4 */ sb     $zero, 0x874($s1)
/* 02C8 */ lb     $a0, 0xAC($s0)
/* 02CC */ lw     $t0, 0x0($t0)
/* 02D0 */ lw     $t1, 0x0($t0)
/* 02D4 */ lw     $t9, 0x40($t1)  # gDLL_gameplay[15]
/* 02D8 */ jalr   $t9
/* 02DC */ nop
/* 02E0 */ lw     $gp, 0x28($sp)
/* 02E4 */ sb     $v0, 0x4BB($s1)
/* 02E8 */ lw     $a1, 0x3C($sp)
/* 02EC */ lw     $t9, GOT_vec3fDistance($gp)
/* 02F0 */ addiu  $a0, $s0, 0x18
/* 02F4 */ addiu  $a1, $a1, 0x18
/* 02F8 */ jalr   $t9
/* 02FC */ nop
/* 0300 */ lw     $a2, 0x40($sp)
/* 0304 */ lw     $gp, 0x28($sp)
/* 0308 */ swc1   $f0, 0x840($s1)
/* 030C */ lbu    $v0, 0x18($a2)
/* 0310 */ addiu  $at, $zero, 0x1
/* 0314 */ beq    $v0, $at, .L334
/* 0318 */ addiu  $at, $zero, 0x2
/* 031C */ beq    $v0, $at, .L354
/* 0320 */ addiu  $at, $zero, 0x3
/* 0324 */ beq    $v0, $at, .L374
/* 0328 */ nop
/* 032C */ b      .L390
/* 0330 */ nop
.L334:
/* 0334 */ lw     $t9, GOT_text($gp)
/* 0338 */ or     $a0, $s0, $zero
/* 033C */ or     $a1, $s1, $zero
/* 0340 */ addiu  $t9, $t9, %lo(SHthorntail_updateKind1)
/* 0344 */ jalr   $t9
/* 0348 */ nop
/* 034C */ b      .L390
/* 0350 */ lw     $gp, 0x28($sp)
.L354:
/* 0354 */ lw     $t9, GOT_text($gp)
/* 0358 */ or     $a0, $s0, $zero
/* 035C */ or     $a1, $s1, $zero
/* 0360 */ addiu  $t9, $t9, %lo(SHthorntail_updateKind2)
/* 0364 */ jalr   $t9
/* 0368 */ nop
/* 036C */ b      .L390
/* 0370 */ lw     $gp, 0x28($sp)
.L374:
/* 0374 */ lw     $t9, GOT_text($gp)
/* 0378 */ or     $a0, $s0, $zero
/* 037C */ or     $a1, $s1, $zero
/* 0380 */ addiu  $t9, $t9, %lo(SHthorntail_updateKind3)
/* 0384 */ jalr   $t9
/* 0388 */ nop
/* 038C */ lw     $gp, 0x28($sp)
.L390:
/* 0390 */ lw     $t9, GOT_text($gp)
/* 0394 */ or     $a0, $s0, $zero
/* 0398 */ addiu  $t9, $t9, %lo(SHthorntail_updateShadowPos)
/* 039C */ jalr   $t9
/* 03A0 */ nop
/* 03A4 */ lw     $gp, 0x28($sp)
/* 03A8 */ addiu  $a1, $s1, 0x4E4
/* 03AC */ sw     $a1, 0x34($sp)
/* 03B0 */ lw     $t2, GOT_gDLL_objcollide($gp)
/* 03B4 */ lw     $a2, GOT_D_8008C958($gp)
/* 03B8 */ or     $a0, $s0, $zero
/* 03BC */ lw     $t2, 0x0($t2)
/* 03C0 */ lw     $a2, 0x0($a2)
/* 03C4 */ lw     $t3, 0x0($t2)
/* 03C8 */ lw     $t9, 0x10($t3)  # gDLL_objcollide[3]
/* 03CC */ jalr   $t9
/* 03D0 */ nop
/* 03D4 */ lw     $gp, 0x28($sp)
/* 03D8 */ or     $a0, $s0, $zero
/* 03DC */ lw     $a1, 0x34($sp)
/* 03E0 */ lw     $t4, GOT_gDLL_objcollide($gp)
/* 03E4 */ lw     $t4, 0x0($t4)
/* 03E8 */ lw     $t5, 0x0($t4)
/* 03EC */ lw     $t9, 0x14($t5)  # gDLL_objcollide[4]
/* 03F0 */ jalr   $t9
/* 03F4 */ nop
/* 03F8 */ lw     $gp, 0x28($sp)
/* 03FC */ or     $a0, $s0, $zero
/* 0400 */ lw     $a1, 0x34($sp)
/* 0404 */ lw     $t6, GOT_gDLL_objcollide($gp)
/* 0408 */ lw     $a2, GOT_D_8008C958($gp)
/* 040C */ lw     $t6, 0x0($t6)
/* 0410 */ lw     $a2, 0x0($a2)
/* 0414 */ lw     $t7, 0x0($t6)
/* 0418 */ lw     $t9, 0x18($t7)  # gDLL_objcollide[5]
/* 041C */ jalr   $t9
/* 0420 */ nop
/* 0424 */ lw     $gp, 0x28($sp)
/* 0428 */ lb     $t8, 0x4B8($s1)
/* 042C */ lw     $t0, GOT_data($gp)
/* 0430 */ addiu  $t0, $t0, %lo(data_1A8)
/* 0434 */ addu   $t1, $t8, $t0
/* 0438 */ lbu    $t2, 0x0($t1)
/* 043C */ andi   $t3, $t2, 0x2
/* 0440 */ bnel   $t3, $zero, .L464
/* 0444 */ lw     $ra, 0x2C($sp)
/* 0448 */ lw     $t9, GOT_objBlinkEyes($gp)
/* 044C */ or     $a0, $s0, $zero
/* 0450 */ addiu  $a1, $s1, 0x850
/* 0454 */ jalr   $t9
/* 0458 */ nop
/* 045C */ lw     $gp, 0x28($sp)
.L460:
/* 0460 */ lw     $ra, 0x2C($sp)
.L464:
/* 0464 */ lw     $s0, 0x20($sp)
/* 0468 */ lw     $s1, 0x24($sp)
/* 046C */ jr     $ra
/* 0470 */ addiu  $sp, $sp, 0x48

# export 2
glabel SHthorntail_update
/* 0474 */ sw     $a0, 0x0($sp)
/* 0478 */ jr     $ra
/* 047C */ nop

# export 3
glabel SHthorntail_print
/* 0480 */ lui    $gp, 0x0
/* 0484 */ ori    $gp, $gp, 0x0
/* 0488 */ nop
/* 048C */ addiu  $sp, $sp, -0x30
/* 0490 */ sw     $ra, 0x24($sp)
/* 0494 */ sw     $gp, 0x20($sp)
/* 0498 */ lb     $t7, 0x47($sp)
/* 049C */ lw     $t6, 0xB8($a0)
/* 04A0 */ lw     $t8, 0x40($sp)
/* 04A4 */ beqz   $t7, .L4F4
/* 04A8 */ sw     $t6, 0x2C($sp)
/* 04AC */ lw     $t9, GOT_objDrawModel($gp)
/* 04B0 */ lui    $at, 0x3F80
/* 04B4 */ mtc1   $at, $f4
/* 04B8 */ sw     $t8, 0x10($sp)
/* 04BC */ sw     $a0, 0x30($sp)
/* 04C0 */ jalr   $t9
/* 04C4 */ swc1   $f4, 0x14($sp)
/* 04C8 */ lw     $gp, 0x20($sp)
/* 04CC */ lw     $a0, 0x30($sp)
/* 04D0 */ lw     $a1, 0x2C($sp)
/* 04D4 */ lw     $t9, GOT_D_8008CA24($gp)
/* 04D8 */ or     $a2, $zero, $zero
/* 04DC */ lw     $t9, 0x4($t9)
/* 04E0 */ lw     $t0, 0x0($t9)
/* 04E4 */ lw     $t9, 0x10($t0)
/* 04E8 */ jalr   $t9
/* 04EC */ nop
/* 04F0 */ lw     $gp, 0x20($sp)
.L4F4:
/* 04F4 */ lw     $ra, 0x24($sp)
/* 04F8 */ addiu  $sp, $sp, 0x30
/* 04FC */ jr     $ra
/* 0500 */ nop

# export 4
glabel SHthorntail_free
/* 0504 */ lui    $gp, 0x0
/* 0508 */ ori    $gp, $gp, 0x0
/* 050C */ nop
/* 0510 */ addiu  $sp, $sp, -0x20
/* 0514 */ sw     $ra, 0x1C($sp)
/* 0518 */ sw     $gp, 0x18($sp)
/* 051C */ sw     $a0, 0x20($sp)
/* 0520 */ sw     $a1, 0x24($sp)
/* 0524 */ lw     $t9, GOT_menuUnset($gp)
/* 0528 */ addiu  $a0, $zero, 0x35
/* 052C */ jalr   $t9
/* 0530 */ nop
/* 0534 */ lw     $gp, 0x18($sp)
/* 0538 */ lw     $a0, 0x20($sp)
/* 053C */ addiu  $a1, $zero, 0x28
/* 0540 */ lw     $t9, GOT_objFreeObjectType($gp)
/* 0544 */ jalr   $t9
/* 0548 */ nop
/* 054C */ lw     $gp, 0x18($sp)
/* 0550 */ lw     $ra, 0x1C($sp)
/* 0554 */ addiu  $sp, $sp, 0x20
/* 0558 */ jr     $ra
/* 055C */ nop

# export 5
glabel SHthorntail_getModelFlags
/* 0560 */ sw     $a0, 0x0($sp)
/* 0564 */ addiu  $v0, $zero, 0x4B
/* 0568 */ jr     $ra
/* 056C */ nop

# export 6
glabel SHthorntail_getStateSize
/* 0570 */ sw     $a0, 0x0($sp)
/* 0574 */ sw     $a1, 0x4($sp)
/* 0578 */ addiu  $v0, $zero, 0x878
/* 057C */ jr     $ra
/* 0580 */ nop

# Puts the position from the object's matrix into its shadow data.
glabel SHthorntail_updateShadowPos
/* 0584 */ lui    $gp, 0x0
/* 0588 */ ori    $gp, $gp, 0x0
/* 058C */ nop
/* 0590 */ addiu  $sp, $sp, -0x70
/* 0594 */ sw     $ra, 0x2C($sp)
/* 0598 */ sw     $gp, 0x28($sp)
/* 059C */ sw     $a0, 0x70($sp)
/* 05A0 */ lw     $t9, GOT_mtxfFromTransform($gp)
/* 05A4 */ addiu  $a0, $sp, 0x30
/* 05A8 */ lw     $a1, 0x70($sp)
/* 05AC */ jalr   $t9
/* 05B0 */ nop
/* 05B4 */ lw     $t6, 0x70($sp)
/* 05B8 */ lw     $gp, 0x28($sp)
/* 05BC */ mtc1   $zero, $f0
/* 05C0 */ lw     $v0, 0x64($t6)
/* 05C4 */ addiu  $a0, $sp, 0x30
/* 05C8 */ mfc1   $a1, $f0
/* 05CC */ addiu  $t9, $v0, 0x28
/* 05D0 */ sw     $t9, 0x18($sp)
/* 05D4 */ lw     $t9, GOT_mtxfTransformPoint($gp)
/* 05D8 */ addiu  $t7, $v0, 0x20
/* 05DC */ addiu  $t8, $v0, 0x24
/* 05E0 */ mfc1   $a2, $f0
/* 05E4 */ mfc1   $a3, $f0
/* 05E8 */ sw     $t8, 0x14($sp)
/* 05EC */ jalr   $t9
/* 05F0 */ sw     $t7, 0x10($sp)
/* 05F4 */ lw     $gp, 0x28($sp)
/* 05F8 */ lw     $ra, 0x2C($sp)
/* 05FC */ addiu  $sp, $sp, 0x70
/* 0600 */ jr     $ra
/* 0604 */ nop

# Nearest path point of kind 0x1D with a given number.
glabel SHthorntail_findCurvePoint
/* 0608 */ lui    $gp, 0x0
/* 060C */ ori    $gp, $gp, 0x0
/* 0610 */ nop
/* 0614 */ addiu  $sp, $sp, -0x70
/* 0618 */ sdc1   $f24, 0x20($sp)
/* 061C */ sw     $s0, 0x2C($sp)
/* 0620 */ sdc1   $f22, 0x18($sp)
/* 0624 */ sdc1   $f20, 0x10($sp)
/* 0628 */ mtc1   $a2, $f24
/* 062C */ mov.s  $f20, $f12
/* 0630 */ mov.s  $f22, $f14
/* 0634 */ or     $s0, $a3, $zero
/* 0638 */ sw     $ra, 0x34($sp)
/* 063C */ sw     $gp, 0x30($sp)
/* 0640 */ lw     $t6, GOT_gDLL_curves($gp)
/* 0644 */ addiu  $a0, $sp, 0x4C
/* 0648 */ lw     $t6, 0x0($t6)
/* 064C */ lw     $t7, 0x0($t6)
/* 0650 */ lw     $t9, 0x10($t7)  # gDLL_curves[3]
/* 0654 */ jalr   $t9
/* 0658 */ nop
/* 065C */ lw     $gp, 0x30($sp)
/* 0660 */ lw     $t8, 0x4C($sp)
/* 0664 */ or     $t0, $zero, $zero
/* 0668 */ lw     $at, GOT_ro($gp)
/* 066C */ or     $a2, $zero, $zero
/* 0670 */ blez   $t8, .L8AC
/* 0674 */ lwc1   $f14, %lo(ro_64)($at)
/* 0678 */ andi   $v1, $t8, 0x3
/* 067C */ beqz   $v1, .L708
/* 0680 */ or     $t1, $v1, $zero
/* 0684 */ sll    $t3, $zero, 3
/* 0688 */ addu   $a1, $v0, $t3
/* 068C */ addiu  $a3, $zero, 0x1D
.L690:
/* 0690 */ lw     $a0, 0x4($a1)
/* 0694 */ addiu  $a2, $a2, 0x1
/* 0698 */ lb     $t4, 0x19($a0)
/* 069C */ bne    $a3, $t4, .L6F4
/* 06A0 */ nop
/* 06A4 */ lbu    $t5, 0x34($a0)
/* 06A8 */ bne    $s0, $t5, .L6F4
/* 06AC */ nop
/* 06B0 */ lwc1   $f4, 0x8($a0)
/* 06B4 */ lwc1   $f6, 0xC($a0)
/* 06B8 */ lwc1   $f8, 0x10($a0)
/* 06BC */ sub.s  $f0, $f4, $f20
/* 06C0 */ sub.s  $f2, $f6, $f22
/* 06C4 */ mul.s  $f10, $f0, $f0
/* 06C8 */ sub.s  $f12, $f8, $f24
/* 06CC */ mul.s  $f16, $f2, $f2
/* 06D0 */ add.s  $f18, $f10, $f16
/* 06D4 */ mul.s  $f4, $f12, $f12
/* 06D8 */ add.s  $f0, $f18, $f4
/* 06DC */ c.lt.s $f0, $f14
/* 06E0 */ nop
/* 06E4 */ bc1f   .L6F4
/* 06E8 */ nop
/* 06EC */ mov.s  $f14, $f0
/* 06F0 */ or     $t0, $a0, $zero
.L6F4:
/* 06F4 */ bne    $t1, $a2, .L690
/* 06F8 */ addiu  $a1, $a1, 0x8
/* 06FC */ lw     $t6, 0x4C($sp)
/* 0700 */ beql   $a2, $t6, .L8B0
/* 0704 */ or     $v0, $t0, $zero
.L708:
/* 0708 */ lw     $t2, 0x4C($sp)
/* 070C */ sll    $t1, $a2, 3
/* 0710 */ addu   $a1, $v0, $t1
/* 0714 */ sll    $t7, $t2, 3
/* 0718 */ or     $t2, $t7, $zero
/* 071C */ addiu  $a3, $zero, 0x1D
.L720:
/* 0720 */ lw     $a0, 0x4($a1)
/* 0724 */ addiu  $t1, $t1, 0x20
/* 0728 */ lb     $t9, 0x19($a0)
/* 072C */ bnel   $a3, $t9, .L788
/* 0730 */ lw     $v1, 0xC($a1)
/* 0734 */ lbu    $t8, 0x34($a0)
/* 0738 */ bnel   $s0, $t8, .L788
/* 073C */ lw     $v1, 0xC($a1)
/* 0740 */ lwc1   $f6, 0x8($a0)
/* 0744 */ lwc1   $f8, 0xC($a0)
/* 0748 */ lwc1   $f10, 0x10($a0)
/* 074C */ sub.s  $f0, $f6, $f20
/* 0750 */ sub.s  $f2, $f8, $f22
/* 0754 */ mul.s  $f16, $f0, $f0
/* 0758 */ sub.s  $f12, $f10, $f24
/* 075C */ mul.s  $f18, $f2, $f2
/* 0760 */ add.s  $f4, $f16, $f18
/* 0764 */ mul.s  $f6, $f12, $f12
/* 0768 */ add.s  $f0, $f4, $f6
/* 076C */ c.lt.s $f0, $f14
/* 0770 */ nop
/* 0774 */ bc1fl  .L788
/* 0778 */ lw     $v1, 0xC($a1)
/* 077C */ mov.s  $f14, $f0
/* 0780 */ or     $t0, $a0, $zero
/* 0784 */ lw     $v1, 0xC($a1)
.L788:
/* 0788 */ lb     $t3, 0x19($v1)
/* 078C */ bnel   $a3, $t3, .L7E8
/* 0790 */ lw     $v1, 0x14($a1)
/* 0794 */ lbu    $t4, 0x34($v1)
/* 0798 */ bnel   $s0, $t4, .L7E8
/* 079C */ lw     $v1, 0x14($a1)
/* 07A0 */ lwc1   $f8, 0x8($v1)
/* 07A4 */ lwc1   $f10, 0xC($v1)
/* 07A8 */ lwc1   $f16, 0x10($v1)
/* 07AC */ sub.s  $f0, $f8, $f20
/* 07B0 */ sub.s  $f2, $f10, $f22
/* 07B4 */ mul.s  $f18, $f0, $f0
/* 07B8 */ sub.s  $f12, $f16, $f24
/* 07BC */ mul.s  $f4, $f2, $f2
/* 07C0 */ add.s  $f6, $f18, $f4
/* 07C4 */ mul.s  $f8, $f12, $f12
/* 07C8 */ add.s  $f0, $f6, $f8
/* 07CC */ c.lt.s $f0, $f14
/* 07D0 */ nop
/* 07D4 */ bc1fl  .L7E8
/* 07D8 */ lw     $v1, 0x14($a1)
/* 07DC */ mov.s  $f14, $f0
/* 07E0 */ or     $t0, $v1, $zero
/* 07E4 */ lw     $v1, 0x14($a1)
.L7E8:
/* 07E8 */ lb     $t5, 0x19($v1)
/* 07EC */ bnel   $a3, $t5, .L848
/* 07F0 */ lw     $v1, 0x1C($a1)
/* 07F4 */ lbu    $t6, 0x34($v1)
/* 07F8 */ bnel   $s0, $t6, .L848
/* 07FC */ lw     $v1, 0x1C($a1)
/* 0800 */ lwc1   $f10, 0x8($v1)
/* 0804 */ lwc1   $f16, 0xC($v1)
/* 0808 */ lwc1   $f18, 0x10($v1)
/* 080C */ sub.s  $f0, $f10, $f20
/* 0810 */ sub.s  $f2, $f16, $f22
/* 0814 */ mul.s  $f4, $f0, $f0
/* 0818 */ sub.s  $f12, $f18, $f24
/* 081C */ mul.s  $f6, $f2, $f2
/* 0820 */ add.s  $f8, $f4, $f6
/* 0824 */ mul.s  $f10, $f12, $f12
/* 0828 */ add.s  $f0, $f8, $f10
/* 082C */ c.lt.s $f0, $f14
/* 0830 */ nop
/* 0834 */ bc1fl  .L848
/* 0838 */ lw     $v1, 0x1C($a1)
/* 083C */ mov.s  $f14, $f0
/* 0840 */ or     $t0, $v1, $zero
/* 0844 */ lw     $v1, 0x1C($a1)
.L848:
/* 0848 */ lb     $t7, 0x19($v1)
/* 084C */ bne    $a3, $t7, .L8A4
/* 0850 */ nop
/* 0854 */ lbu    $t9, 0x34($v1)
/* 0858 */ bne    $s0, $t9, .L8A4
/* 085C */ nop
/* 0860 */ lwc1   $f16, 0x8($v1)
/* 0864 */ lwc1   $f18, 0xC($v1)
/* 0868 */ lwc1   $f4, 0x10($v1)
/* 086C */ sub.s  $f0, $f16, $f20
/* 0870 */ sub.s  $f2, $f18, $f22
/* 0874 */ mul.s  $f6, $f0, $f0
/* 0878 */ sub.s  $f12, $f4, $f24
/* 087C */ mul.s  $f8, $f2, $f2
/* 0880 */ add.s  $f10, $f6, $f8
/* 0884 */ mul.s  $f16, $f12, $f12
/* 0888 */ add.s  $f0, $f10, $f16
/* 088C */ c.lt.s $f0, $f14
/* 0890 */ nop
/* 0894 */ bc1f   .L8A4
/* 0898 */ nop
/* 089C */ mov.s  $f14, $f0
/* 08A0 */ or     $t0, $v1, $zero
.L8A4:
/* 08A4 */ bne    $t1, $t2, .L720
/* 08A8 */ addiu  $a1, $a1, 0x20
.L8AC:
/* 08AC */ or     $v0, $t0, $zero
.L8B0:
/* 08B0 */ lw     $ra, 0x34($sp)
/* 08B4 */ ldc1   $f20, 0x10($sp)
/* 08B8 */ ldc1   $f22, 0x18($sp)
/* 08BC */ ldc1   $f24, 0x20($sp)
/* 08C0 */ lw     $s0, 0x2C($sp)
/* 08C4 */ jr     $ra
/* 08C8 */ addiu  $sp, $sp, 0x70

# Sequence callback: keeps the current animation going; no events of its own.
glabel SHthorntail_seqCallback
/* 08CC */ lui    $gp, 0x0
/* 08D0 */ ori    $gp, $gp, 0x0
/* 08D4 */ nop
/* 08D8 */ addiu  $sp, $sp, -0x30
/* 08DC */ sw     $ra, 0x24($sp)
/* 08E0 */ sw     $gp, 0x20($sp)
/* 08E4 */ sw     $a1, 0x34($sp)
/* 08E8 */ sw     $a2, 0x38($sp)
/* 08EC */ sw     $a3, 0x3C($sp)
/* 08F0 */ lw     $t7, GOT_D_8008CA24($gp)
/* 08F4 */ lw     $a2, 0xB8($a0)
/* 08F8 */ addiu  $t6, $zero, 0x1
/* 08FC */ lw     $t7, 0x4($t7)
/* 0900 */ sw     $t6, 0x10($sp)
/* 0904 */ sw     $a0, 0x30($sp)
/* 0908 */ sw     $a2, 0x2C($sp)
/* 090C */ lw     $t8, 0x0($t7)
/* 0910 */ lw     $a1, 0x38($sp)
/* 0914 */ addiu  $a3, $zero, 0x1
/* 0918 */ lw     $t9, 0x14($t8)
/* 091C */ jalr   $t9
/* 0920 */ nop
/* 0924 */ lw     $gp, 0x20($sp)
/* 0928 */ lw     $v1, 0x38($sp)
/* 092C */ beqz   $v0, .L93C
/* 0930 */ lw     $a0, 0x30($sp)
/* 0934 */ b      .L9A8
/* 0938 */ addiu  $v0, $zero, 0x1
.L93C:
/* 093C */ lb     $t0, 0x3F($sp)
/* 0940 */ lw     $t1, 0x2C($sp)
/* 0944 */ or     $a3, $zero, $zero
/* 0948 */ beql   $t0, $zero, .L98C
/* 094C */ lh     $t6, 0x7A($v1)
/* 0950 */ lb     $t2, 0x4B8($t1)
/* 0954 */ lw     $t4, GOT_data($gp)
/* 0958 */ lw     $t9, GOT_objAdvanceAnim($gp)
/* 095C */ sll    $t3, $t2, 2
/* 0960 */ addiu  $t4, $t4, %lo(data_1B8)
/* 0964 */ lw     $a2, GOT_D_8008C958($gp)
/* 0968 */ addu   $t5, $t3, $t4
/* 096C */ lw     $a1, 0x0($t5)
/* 0970 */ sw     $a0, 0x30($sp)
/* 0974 */ jalr   $t9
/* 0978 */ lw     $a2, 0x0($a2)
/* 097C */ lw     $gp, 0x20($sp)
/* 0980 */ lw     $v1, 0x38($sp)
/* 0984 */ lw     $a0, 0x30($sp)
/* 0988 */ lh     $t6, 0x7A($v1)
.L98C:
/* 098C */ sb     $zero, 0x62($v1)
/* 0990 */ or     $v0, $zero, $zero
/* 0994 */ andi   $t7, $t6, 0xFFB7
/* 0998 */ sh     $t7, 0x7A($v1)
/* 099C */ lbu    $t8, 0xAF($a0)
/* 09A0 */ ori    $t9, $t8, 0x8
/* 09A4 */ sb     $t9, 0xAF($a0)
.L9A8:
/* 09A8 */ lw     $ra, 0x24($sp)
/* 09AC */ addiu  $sp, $sp, 0x30
/* 09B0 */ jr     $ra
/* 09B4 */ nop

# Kind 1: uses bit 0xBF, then the common start.
glabel SHthorntail_setupKind1
/* 09B8 */ lui    $gp, 0x0
/* 09BC */ ori    $gp, $gp, 0x0
/* 09C0 */ nop
/* 09C4 */ addiu  $sp, $sp, -0x20
/* 09C8 */ sw     $ra, 0x1C($sp)
/* 09CC */ sw     $gp, 0x18($sp)
/* 09D0 */ lbu    $t6, 0x4BA($a1)
/* 09D4 */ lw     $t9, GOT_text($gp)
/* 09D8 */ addiu  $t8, $zero, 0xBF
/* 09DC */ ori    $t7, $t6, 0x40
/* 09E0 */ addiu  $t9, $t9, %lo(SHthorntail_initWander)
/* 09E4 */ sb     $t7, 0x4BA($a1)
/* 09E8 */ jalr   $t9
/* 09EC */ sh     $t8, 0x4DC($a1)
/* 09F0 */ lw     $gp, 0x18($sp)
/* 09F4 */ lw     $ra, 0x1C($sp)
/* 09F8 */ addiu  $sp, $sp, 0x20
/* 09FC */ jr     $ra
/* 0A00 */ nop

# Start point by the bit, random times to graze and sleep.
glabel SHthorntail_initWander
/* 0A04 */ lui    $gp, 0x0
/* 0A08 */ ori    $gp, $gp, 0x0
/* 0A0C */ nop
/* 0A10 */ addiu  $sp, $sp, -0x28
/* 0A14 */ sw     $s1, 0x1C($sp)
/* 0A18 */ sw     $s0, 0x18($sp)
/* 0A1C */ or     $s0, $a1, $zero
/* 0A20 */ or     $s1, $a0, $zero
/* 0A24 */ sw     $ra, 0x24($sp)
/* 0A28 */ sw     $gp, 0x20($sp)
/* 0A2C */ sw     $a2, 0x30($sp)
/* 0A30 */ lw     $t9, GOT_bitTableGet($gp)
/* 0A34 */ lh     $a0, 0x4DC($s0)
/* 0A38 */ jalr   $t9
/* 0A3C */ nop
/* 0A40 */ bnez   $v0, .LA5C
/* 0A44 */ lw     $gp, 0x20($sp)
/* 0A48 */ lbu    $t6, 0x4BA($s0)
/* 0A4C */ addiu  $a3, $zero, 0x3
/* 0A50 */ ori    $t7, $t6, 0x20
/* 0A54 */ b      .LA68
/* 0A58 */ sb     $t7, 0x4BA($s0)
.LA5C:
/* 0A5C */ addiu  $t8, $zero, -0x1
/* 0A60 */ sh     $t8, 0x4DC($s0)
/* 0A64 */ addiu  $a3, $zero, 0x8
.LA68:
/* 0A68 */ lw     $t9, GOT_text($gp)
/* 0A6C */ lwc1   $f12, 0xC($s1)
/* 0A70 */ lwc1   $f14, 0x10($s1)
/* 0A74 */ addiu  $t9, $t9, %lo(SHthorntail_findCurvePoint)
/* 0A78 */ jalr   $t9
/* 0A7C */ lw     $a2, 0x14($s1)
/* 0A80 */ lbu    $t9, 0x4BA($s0)
/* 0A84 */ lw     $gp, 0x20($sp)
/* 0A88 */ sw     $v0, 0x760($s0)
/* 0A8C */ ori    $t0, $t9, 0x2
/* 0A90 */ sb     $t0, 0x4BA($s0)
/* 0A94 */ lwc1   $f4, 0x8($v0)
/* 0A98 */ addiu  $a0, $zero, 0x1F4
/* 0A9C */ addiu  $a1, $zero, 0x320
/* 0AA0 */ swc1   $f4, 0xC($s1)
/* 0AA4 */ lw     $t2, 0x760($s0)
/* 0AA8 */ lwc1   $f6, 0xC($t2)
/* 0AAC */ swc1   $f6, 0x10($s1)
/* 0AB0 */ lw     $t3, 0x760($s0)
/* 0AB4 */ lwc1   $f8, 0x10($t3)
/* 0AB8 */ swc1   $f8, 0x14($s1)
/* 0ABC */ lw     $t4, 0x760($s0)
/* 0AC0 */ lb     $t5, 0x2C($t4)
/* 0AC4 */ sll    $t6, $t5, 8
/* 0AC8 */ sh     $t6, 0x0($s1)
/* 0ACC */ lw     $t9, GOT_mathRnd($gp)
/* 0AD0 */ jalr   $t9
/* 0AD4 */ nop
/* 0AD8 */ lw     $gp, 0x20($sp)
/* 0ADC */ sh     $v0, 0x4D0($s0)
/* 0AE0 */ addiu  $a0, $zero, 0x7D0
/* 0AE4 */ lw     $t9, GOT_mathRnd($gp)
/* 0AE8 */ addiu  $a1, $zero, 0xBB8
/* 0AEC */ jalr   $t9
/* 0AF0 */ nop
/* 0AF4 */ lw     $gp, 0x20($sp)
/* 0AF8 */ sh     $v0, 0x4D2($s0)
/* 0AFC */ addiu  $a0, $zero, 0x1
/* 0B00 */ lw     $t9, GOT_mathRnd($gp)
/* 0B04 */ addiu  $a1, $zero, 0x2
/* 0B08 */ jalr   $t9
/* 0B0C */ nop
/* 0B10 */ lw     $gp, 0x20($sp)
/* 0B14 */ addiu  $t8, $zero, 0x1
/* 0B18 */ sb     $v0, 0x4BC($s0)
/* 0B1C */ lw     $t7, GOT_data($gp)
/* 0B20 */ sb     $t8, 0x4C4($s0)
/* 0B24 */ addiu  $t7, $t7, %lo(data_1F4)
/* 0B28 */ sw     $t7, 0x4C0($s0)
/* 0B2C */ lw     $ra, 0x24($sp)
/* 0B30 */ lw     $s0, 0x18($sp)
/* 0B34 */ lw     $s1, 0x1C($sp)
/* 0B38 */ jr     $ra
/* 0B3C */ addiu  $sp, $sp, 0x28

# Calls the function for the act; only act 1 does something.
glabel SHthorntail_updateKind1
/* 0B40 */ lui    $gp, 0x0
/* 0B44 */ ori    $gp, $gp, 0x0
/* 0B48 */ nop
/* 0B4C */ addiu  $sp, $sp, -0x20
/* 0B50 */ sw     $ra, 0x1C($sp)
/* 0B54 */ sw     $gp, 0x18($sp)
/* 0B58 */ lbu    $v0, 0x4BB($a1)
/* 0B5C */ addiu  $at, $zero, 0x1
/* 0B60 */ beq    $v0, $at, .LB80
/* 0B64 */ addiu  $at, $zero, 0x2
/* 0B68 */ beq    $v0, $at, .LB98
/* 0B6C */ addiu  $at, $zero, 0x3
/* 0B70 */ beq    $v0, $at, .LBB0
/* 0B74 */ addiu  $at, $zero, 0x4
/* 0B78 */ beq    $v0, $at, .LBC8
/* 0B7C */ nop
.LB80:
/* 0B80 */ lw     $t9, GOT_text($gp)
/* 0B84 */ addiu  $t9, $t9, %lo(SHthorntail_updateWander)
/* 0B88 */ jalr   $t9
/* 0B8C */ nop
/* 0B90 */ b      .LBDC
/* 0B94 */ lw     $gp, 0x18($sp)
.LB98:
/* 0B98 */ lw     $t9, GOT_text($gp)
/* 0B9C */ addiu  $t9, $t9, %lo(SHthorntail_emptyKind1Act2)
/* 0BA0 */ jalr   $t9
/* 0BA4 */ nop
/* 0BA8 */ b      .LBDC
/* 0BAC */ lw     $gp, 0x18($sp)
.LBB0:
/* 0BB0 */ lw     $t9, GOT_text($gp)
/* 0BB4 */ addiu  $t9, $t9, %lo(SHthorntail_emptyKind1Act3)
/* 0BB8 */ jalr   $t9
/* 0BBC */ nop
/* 0BC0 */ b      .LBDC
/* 0BC4 */ lw     $gp, 0x18($sp)
.LBC8:
/* 0BC8 */ lw     $t9, GOT_text($gp)
/* 0BCC */ addiu  $t9, $t9, %lo(SHthorntail_emptyKind1Act4)
/* 0BD0 */ jalr   $t9
/* 0BD4 */ nop
/* 0BD8 */ lw     $gp, 0x18($sp)
.LBDC:
/* 0BDC */ lw     $ra, 0x1C($sp)
/* 0BE0 */ addiu  $sp, $sp, 0x20
/* 0BE4 */ jr     $ra
/* 0BE8 */ nop

# Walks between path points, grazes, sleeps; talks when activated.
glabel SHthorntail_updateWander
/* 0BEC */ lui    $gp, 0x0
/* 0BF0 */ ori    $gp, $gp, 0x0
/* 0BF4 */ nop
/* 0BF8 */ addiu  $sp, $sp, -0xA0
/* 0BFC */ sw     $s0, 0x14($sp)
/* 0C00 */ or     $s0, $a1, $zero
/* 0C04 */ sw     $ra, 0x1C($sp)
/* 0C08 */ sw     $gp, 0x18($sp)
/* 0C0C */ sw     $a0, 0xA0($sp)
/* 0C10 */ sw     $a2, 0xA8($sp)
/* 0C14 */ lbu    $t6, 0x4BA($s0)
/* 0C18 */ andi   $t7, $t6, 0xFFFB
/* 0C1C */ sb     $t7, 0x4BA($s0)
/* 0C20 */ lw     $t8, 0xA0($sp)
/* 0C24 */ lbu    $t9, 0xAF($t8)
/* 0C28 */ andi   $t2, $t9, 0x1
/* 0C2C */ beql   $t2, $zero, .LCA0
/* 0C30 */ lbu    $v1, 0x4BA($s0)
/* 0C34 */ lw     $t6, GOT_gDLL_animseq($gp)
/* 0C38 */ lw     $t3, 0x4C0($s0)
/* 0C3C */ lbu    $t4, 0x4BD($s0)
/* 0C40 */ lw     $t6, 0x0($t6)
/* 0C44 */ or     $a1, $t8, $zero
/* 0C48 */ addu   $t5, $t3, $t4
/* 0C4C */ lw     $t7, 0x0($t6)
/* 0C50 */ lbu    $a0, 0x0($t5)
/* 0C54 */ addiu  $a2, $zero, -0x1
/* 0C58 */ lw     $t9, 0x48($t7)  # gDLL_animseq[17]
/* 0C5C */ jalr   $t9
/* 0C60 */ nop
/* 0C64 */ lbu    $t2, 0x4BA($s0)
/* 0C68 */ lw     $gp, 0x18($sp)
/* 0C6C */ andi   $t3, $t2, 0x40
/* 0C70 */ beql   $t3, $zero, .L19D0
/* 0C74 */ lw     $ra, 0x1C($sp)
/* 0C78 */ lbu    $t4, 0x4BD($s0)
/* 0C7C */ lbu    $t6, 0x4C4($s0)
/* 0C80 */ addiu  $t5, $t4, 0x1
/* 0C84 */ andi   $t8, $t5, 0xFF
/* 0C88 */ slt    $at, $t8, $t6
/* 0C8C */ bnez   $at, .L19CC
/* 0C90 */ sb     $t5, 0x4BD($s0)
/* 0C94 */ b      .L19CC
/* 0C98 */ sb     $zero, 0x4BD($s0)
/* 0C9C */ lbu    $v1, 0x4BA($s0)
.LCA0:
/* 0CA0 */ andi   $t7, $v1, 0x10
/* 0CA4 */ beql   $t7, $zero, .LE84
/* 0CA8 */ andi   $t7, $v1, 0x2
/* 0CAC */ lw     $v0, 0x75C($s0)
/* 0CB0 */ addiu  $a1, $zero, -0x1
/* 0CB4 */ beql   $v0, $zero, .LCDC
/* 0CB8 */ lw     $a0, 0x760($s0)
/* 0CBC */ lw     $a0, 0x760($s0)
/* 0CC0 */ addiu  $at, $zero, 0x4
/* 0CC4 */ lbu    $t9, 0x34($a0)
/* 0CC8 */ beql   $t9, $at, .LCDC
/* 0CCC */ lw     $a0, 0x760($s0)
/* 0CD0 */ b      .LCDC
/* 0CD4 */ lw     $a1, 0x14($v0)
/* 0CD8 */ lw     $a0, 0x760($s0)
.LCDC:
/* 0CDC */ lw     $t2, GOT_gDLL_curves($gp)
/* 0CE0 */ addiu  $a2, $sp, 0x80
/* 0CE4 */ lw     $t2, 0x0($t2)
/* 0CE8 */ lw     $t3, 0x0($t2)
/* 0CEC */ lw     $t9, 0x58($t3)  # gDLL_curves[21]
/* 0CF0 */ jalr   $t9
/* 0CF4 */ nop
/* 0CF8 */ lw     $gp, 0x18($sp)
/* 0CFC */ or     $a3, $v0, $zero
/* 0D00 */ blez   $v0, .LDE8
/* 0D04 */ or     $a2, $zero, $zero
/* 0D08 */ addiu  $a1, $sp, 0x80
/* 0D0C */ sll    $t5, $v0, 2
/* 0D10 */ addu   $t1, $t5, $a1
.LD14:
/* 0D14 */ lw     $t8, GOT_gDLL_curves($gp)
/* 0D18 */ lw     $a0, 0x0($a1)
/* 0D1C */ sw     $t1, 0x28($sp)
/* 0D20 */ lw     $t8, 0x0($t8)
/* 0D24 */ sw     $a3, 0x94($sp)
/* 0D28 */ sw     $a2, 0x90($sp)
/* 0D2C */ sw     $a1, 0x2C($sp)
/* 0D30 */ lw     $t6, 0x0($t8)
/* 0D34 */ lw     $t9, 0x1C($t6)  # gDLL_curves[6]
/* 0D38 */ jalr   $t9
/* 0D3C */ nop
/* 0D40 */ lw     $gp, 0x18($sp)
/* 0D44 */ lw     $a1, 0x2C($sp)
/* 0D48 */ lw     $a2, 0x90($sp)
/* 0D4C */ lw     $a3, 0x94($sp)
/* 0D50 */ addiu  $t0, $zero, 0x9
/* 0D54 */ beqz   $v0, .LDD8
/* 0D58 */ lw     $t1, 0x28($sp)
/* 0D5C */ lw     $v1, 0x4E0($s0)
/* 0D60 */ addiu  $at, $zero, 0x8
/* 0D64 */ or     $a0, $zero, $zero
/* 0D68 */ beq    $v1, $at, .LDA0
/* 0D6C */ sll    $t7, $a2, 2
/* 0D70 */ bnel   $v1, $t0, .LDA4
/* 0D74 */ lbu    $v1, 0x34($v0)
/* 0D78 */ lbu    $v1, 0x34($v0)
/* 0D7C */ addiu  $at, $zero, 0x4
/* 0D80 */ beq    $t0, $v1, .LD98
/* 0D84 */ nop
/* 0D88 */ beq    $v1, $at, .LD98
/* 0D8C */ nop
/* 0D90 */ bnez   $v1, .LDC4
/* 0D94 */ nop
.LD98:
/* 0D98 */ b      .LDC4
/* 0D9C */ addiu  $a0, $zero, 0x1
.LDA0:
/* 0DA0 */ lbu    $v1, 0x34($v0)
.LDA4:
/* 0DA4 */ addiu  $at, $zero, 0x8
/* 0DA8 */ beql   $v1, $at, .LDC4
/* 0DAC */ addiu  $a0, $zero, 0x1
/* 0DB0 */ beql   $t0, $v1, .LDC4
/* 0DB4 */ addiu  $a0, $zero, 0x1
/* 0DB8 */ bnez   $v1, .LDC4
/* 0DBC */ nop
/* 0DC0 */ addiu  $a0, $zero, 0x1
.LDC4:
/* 0DC4 */ beqz   $a0, .LDD8
/* 0DC8 */ addiu  $t2, $sp, 0x68
/* 0DCC */ addu   $t3, $t7, $t2
/* 0DD0 */ sw     $v0, 0x0($t3)
/* 0DD4 */ addiu  $a2, $a2, 0x1
.LDD8:
/* 0DD8 */ addiu  $a1, $a1, 0x4
/* 0DDC */ sltu   $at, $a1, $t1
/* 0DE0 */ bnez   $at, .LD14
/* 0DE4 */ nop
.LDE8:
/* 0DE8 */ beqz   $a2, .LE34
/* 0DEC */ lw     $t3, 0xA0($sp)
/* 0DF0 */ lw     $t9, GOT_mathRnd($gp)
/* 0DF4 */ or     $a0, $zero, $zero
/* 0DF8 */ addiu  $a1, $a2, -0x1
/* 0DFC */ jalr   $t9
/* 0E00 */ nop
/* 0E04 */ lbu    $t7, 0x4BA($s0)
/* 0E08 */ sll    $t5, $v0, 2
/* 0E0C */ addiu  $t4, $sp, 0x68
/* 0E10 */ addu   $t8, $t5, $t4
/* 0E14 */ lw     $t6, 0x0($t8)
/* 0E18 */ lw     $t9, 0x760($s0)
/* 0E1C */ lw     $gp, 0x18($sp)
/* 0E20 */ andi   $t2, $t7, 0xFFFD
/* 0E24 */ sb     $t2, 0x4BA($s0)
/* 0E28 */ sw     $t6, 0x764($s0)
/* 0E2C */ b      .LE70
/* 0E30 */ sw     $t9, 0x75C($s0)
.LE34:
/* 0E34 */ lw     $t9, GOT_text($gp)
/* 0E38 */ lwc1   $f12, 0xC($t3)
/* 0E3C */ lwc1   $f14, 0x10($t3)
/* 0E40 */ addiu  $t9, $t9, %lo(SHthorntail_findCurvePoint)
/* 0E44 */ lw     $a2, 0x14($t3)
/* 0E48 */ jalr   $t9
/* 0E4C */ or     $a3, $zero, $zero
/* 0E50 */ lw     $gp, 0x18($sp)
/* 0E54 */ beqz   $v0, .LE70
/* 0E58 */ sw     $v0, 0x764($s0)
/* 0E5C */ lbu    $t4, 0x4BA($s0)
/* 0E60 */ lw     $t5, 0x760($s0)
/* 0E64 */ andi   $t8, $t4, 0xFFFD
/* 0E68 */ sb     $t8, 0x4BA($s0)
/* 0E6C */ sw     $t5, 0x75C($s0)
.LE70:
/* 0E70 */ lbu    $t6, 0x4BA($s0)
/* 0E74 */ andi   $t9, $t6, 0xFFEF
/* 0E78 */ sb     $t9, 0x4BA($s0)
/* 0E7C */ andi   $v1, $t9, 0xFF
/* 0E80 */ andi   $t7, $v1, 0x2
.LE84:
/* 0E84 */ beqz   $t7, .L12E0
/* 0E88 */ addiu  $t0, $zero, 0x9
/* 0E8C */ lw     $v1, GOT_D_8008C950($gp)
/* 0E90 */ lh     $t2, 0x4D2($s0)
/* 0E94 */ lbu    $t3, 0x0($v1)
/* 0E98 */ subu   $t5, $t2, $t3
/* 0E9C */ sh     $t5, 0x4D2($s0)
/* 0EA0 */ lh     $t4, 0x4D2($s0)
/* 0EA4 */ bgez   $t4, .LEB0
/* 0EA8 */ nop
/* 0EAC */ sh     $zero, 0x4D2($s0)
.LEB0:
/* 0EB0 */ lw     $t6, GOT_data($gp)
/* 0EB4 */ lb     $t8, 0x4B8($s0)
/* 0EB8 */ addiu  $t6, $t6, %lo(data_1A8)
/* 0EBC */ addu   $t9, $t8, $t6
/* 0EC0 */ lbu    $t7, 0x0($t9)
/* 0EC4 */ andi   $t2, $t7, 0x2
/* 0EC8 */ bnel   $t2, $zero, .LF08
/* 0ECC */ lb     $a0, 0x4B8($s0)
/* 0ED0 */ lw     $t3, GOT_gDLL_newday($gp)
/* 0ED4 */ addiu  $a0, $sp, 0x58
/* 0ED8 */ lw     $t3, 0x0($t3)
/* 0EDC */ lw     $t5, 0x0($t3)
/* 0EE0 */ lw     $t9, 0x24($t5)  # gDLL_newday[8]
/* 0EE4 */ jalr   $t9
/* 0EE8 */ nop
/* 0EEC */ lw     $gp, 0x18($sp)
/* 0EF0 */ addiu  $t0, $zero, 0x9
/* 0EF4 */ beqz   $v0, .LF04
/* 0EF8 */ lw     $v1, GOT_D_8008C950($gp)
/* 0EFC */ addiu  $t4, $zero, 0xE
/* 0F00 */ sb     $t4, 0x4B8($s0)
.LF04:
/* 0F04 */ lb     $a0, 0x4B8($s0)
.LF08:
/* 0F08 */ sltiu  $at, $a0, 0xF
/* 0F0C */ beql   $at, $zero, .L1234
/* 0F10 */ lbu    $t7, 0x4BA($s0)
/* 0F14 */ lw     $at, GOT_ro($gp)
/* 0F18 */ sll    $t8, $a0, 2
/* 0F1C */ addu   $at, $at, $t8
/* 0F20 */ lw     $t8, %lo(jtbl_68)($at)
/* 0F24 */ addu   $t8, $t8, $gp
/* 0F28 */ jr     $t8
/* 0F2C */ nop
.LF30:
/* 0F30 */ lh     $t6, 0x4D0($s0)
/* 0F34 */ lbu    $t7, 0x0($v1)
/* 0F38 */ subu   $t2, $t6, $t7
/* 0F3C */ sh     $t2, 0x4D0($s0)
/* 0F40 */ lh     $t3, 0x4D0($s0)
/* 0F44 */ bgezl  $t3, .LF54
/* 0F48 */ lbu    $t5, 0x4BA($s0)
/* 0F4C */ sh     $zero, 0x4D0($s0)
/* 0F50 */ lbu    $t5, 0x4BA($s0)
.LF54:
/* 0F54 */ andi   $t9, $t5, 0x1
/* 0F58 */ beql   $t9, $zero, .LF90
/* 0F5C */ lh     $t2, 0x4D2($s0)
/* 0F60 */ lh     $t4, 0x4D0($s0)
/* 0F64 */ bgtzl  $t4, .LF90
/* 0F68 */ lh     $t2, 0x4D2($s0)
/* 0F6C */ lb     $t8, 0x4BC($s0)
/* 0F70 */ addiu  $t6, $zero, 0x2
/* 0F74 */ addiu  $t7, $zero, 0x1
/* 0F78 */ bgtzl  $t8, .LF8C
/* 0F7C */ sb     $t7, 0x4B8($s0)
/* 0F80 */ b      .LF8C
/* 0F84 */ sb     $t6, 0x4B8($s0)
/* 0F88 */ sb     $t7, 0x4B8($s0)
.LF8C:
/* 0F8C */ lh     $t2, 0x4D2($s0)
.LF90:
/* 0F90 */ bgtz   $t2, .LFC0
/* 0F94 */ nop
/* 0F98 */ lw     $t3, 0x4E0($s0)
/* 0F9C */ addiu  $t4, $zero, 0xC
/* 0FA0 */ bne    $t0, $t3, .LFB8
/* 0FA4 */ nop
/* 0FA8 */ lbu    $t5, 0x4BA($s0)
/* 0FAC */ ori    $t9, $t5, 0x10
/* 0FB0 */ b      .LFF0
/* 0FB4 */ sb     $t9, 0x4BA($s0)
.LFB8:
/* 0FB8 */ b      .LFF0
/* 0FBC */ sb     $t4, 0x4B8($s0)
.LFC0:
/* 0FC0 */ lw     $t9, GOT_joyGetPressed($gp)
/* 0FC4 */ or     $a0, $zero, $zero
/* 0FC8 */ jalr   $t9
/* 0FCC */ nop
/* 0FD0 */ andi   $t8, $v0, 0x400
/* 0FD4 */ lw     $gp, 0x18($sp)
/* 0FD8 */ beqz   $t8, .LFF0
/* 0FDC */ addiu  $t0, $zero, 0x9
/* 0FE0 */ lbu    $t6, 0x4BA($s0)
/* 0FE4 */ sw     $t0, 0x4E0($s0)
/* 0FE8 */ ori    $t7, $t6, 0x10
/* 0FEC */ sb     $t7, 0x4BA($s0)
.LFF0:
/* 0FF0 */ b      .L17FC
/* 0FF4 */ lb     $a0, 0x4B8($s0)
.LFF8:
/* 0FF8 */ lbu    $v1, 0x4BA($s0)
/* 0FFC */ addiu  $t3, $zero, 0x8
/* 1000 */ andi   $t2, $v1, 0x1
/* 1004 */ beqz   $t2, .L17FC
/* 1008 */ ori    $t5, $v1, 0x10
/* 100C */ sw     $t3, 0x4E0($s0)
/* 1010 */ sb     $t5, 0x4BA($s0)
/* 1014 */ b      .L17FC
/* 1018 */ lb     $a0, 0x4B8($s0)
.L101C:
/* 101C */ lbu    $t9, 0x4BA($s0)
/* 1020 */ andi   $t4, $t9, 0x1
/* 1024 */ beql   $t4, $zero, .L1800
/* 1028 */ addiu  $at, $zero, -0x1
/* 102C */ lb     $t8, 0x4BC($s0)
/* 1030 */ sb     $zero, 0x4B8($s0)
/* 1034 */ addiu  $a0, $zero, 0x1F4
/* 1038 */ addiu  $t6, $t8, -0x1
/* 103C */ sb     $t6, 0x4BC($s0)
/* 1040 */ lw     $t9, GOT_mathRnd($gp)
/* 1044 */ addiu  $a1, $zero, 0x320
/* 1048 */ jalr   $t9
/* 104C */ nop
/* 1050 */ lw     $gp, 0x18($sp)
/* 1054 */ sh     $v0, 0x4D0($s0)
/* 1058 */ b      .L17FC
/* 105C */ lb     $a0, 0x4B8($s0)
.L1060:
/* 1060 */ lbu    $t7, 0x4BA($s0)
/* 1064 */ andi   $t2, $t7, 0x1
/* 1068 */ beql   $t2, $zero, .L1800
/* 106C */ addiu  $at, $zero, -0x1
/* 1070 */ sb     $zero, 0x4B8($s0)
/* 1074 */ lw     $t9, GOT_mathRnd($gp)
/* 1078 */ addiu  $a0, $zero, 0x1
/* 107C */ addiu  $a1, $zero, 0x2
/* 1080 */ jalr   $t9
/* 1084 */ nop
/* 1088 */ lw     $gp, 0x18($sp)
/* 108C */ sb     $v0, 0x4BC($s0)
/* 1090 */ addiu  $a0, $zero, 0x1F4
/* 1094 */ lw     $t9, GOT_mathRnd($gp)
/* 1098 */ addiu  $a1, $zero, 0x320
/* 109C */ jalr   $t9
/* 10A0 */ nop
/* 10A4 */ lw     $gp, 0x18($sp)
/* 10A8 */ sh     $v0, 0x4D0($s0)
/* 10AC */ b      .L17FC
/* 10B0 */ lb     $a0, 0x4B8($s0)
.L10B4:
/* 10B4 */ lbu    $t3, 0x4BA($s0)
/* 10B8 */ addiu  $t9, $zero, 0x7
/* 10BC */ andi   $t5, $t3, 0x1
/* 10C0 */ beql   $t5, $zero, .L1800
/* 10C4 */ addiu  $at, $zero, -0x1
/* 10C8 */ sb     $t9, 0x4B8($s0)
/* 10CC */ lw     $t9, GOT_mathRnd($gp)
/* 10D0 */ addiu  $a0, $zero, 0x3E8
/* 10D4 */ addiu  $a1, $zero, 0x7D0
/* 10D8 */ jalr   $t9
/* 10DC */ nop
/* 10E0 */ lw     $gp, 0x18($sp)
/* 10E4 */ sh     $v0, 0x4D4($s0)
/* 10E8 */ b      .L17FC
/* 10EC */ lb     $a0, 0x4B8($s0)
.L10F0:
/* 10F0 */ lh     $t4, 0x4D4($s0)
/* 10F4 */ lbu    $t8, 0x0($v1)
/* 10F8 */ subu   $t6, $t4, $t8
/* 10FC */ sh     $t6, 0x4D4($s0)
/* 1100 */ lh     $t7, 0x4D4($s0)
/* 1104 */ bgezl  $t7, .L1114
/* 1108 */ lbu    $t2, 0x4BA($s0)
/* 110C */ sh     $zero, 0x4D4($s0)
/* 1110 */ lbu    $t2, 0x4BA($s0)
.L1114:
/* 1114 */ andi   $t3, $t2, 0x1
/* 1118 */ beqz   $t3, .L1134
/* 111C */ nop
/* 1120 */ lh     $t5, 0x4D4($s0)
/* 1124 */ addiu  $t9, $zero, 0x8
/* 1128 */ bgtz   $t5, .L1134
/* 112C */ nop
/* 1130 */ sb     $t9, 0x4B8($s0)
.L1134:
/* 1134 */ b      .L17FC
/* 1138 */ lb     $a0, 0x4B8($s0)
.L113C:
/* 113C */ lbu    $t4, 0x4BA($s0)
/* 1140 */ andi   $t8, $t4, 0x1
/* 1144 */ beql   $t8, $zero, .L1800
/* 1148 */ addiu  $at, $zero, -0x1
/* 114C */ sb     $t0, 0x4B8($s0)
/* 1150 */ b      .L17FC
/* 1154 */ lb     $a0, 0x4B8($s0)
.L1158:
/* 1158 */ lbu    $v1, 0x4BA($s0)
/* 115C */ addiu  $t7, $zero, 0x8
/* 1160 */ andi   $t6, $v1, 0x1
/* 1164 */ beqz   $t6, .L17FC
/* 1168 */ ori    $t2, $v1, 0x10
/* 116C */ sw     $t7, 0x4E0($s0)
/* 1170 */ sb     $t2, 0x4BA($s0)
/* 1174 */ b      .L17FC
/* 1178 */ lb     $a0, 0x4B8($s0)
.L117C:
/* 117C */ lw     $t9, GOT_bitTableGet($gp)
/* 1180 */ lh     $a0, 0x4DC($s0)
/* 1184 */ jalr   $t9
/* 1188 */ nop
/* 118C */ beqz   $v0, .L11B0
/* 1190 */ lw     $gp, 0x18($sp)
/* 1194 */ lbu    $t3, 0x4BA($s0)
/* 1198 */ addiu  $t8, $zero, 0xB
/* 119C */ sb     $t8, 0x4B8($s0)
/* 11A0 */ andi   $t9, $t3, 0xFFDF
/* 11A4 */ sb     $t9, 0x4BA($s0)
/* 11A8 */ ori    $t4, $t9, 0x8
/* 11AC */ sb     $t4, 0x4BA($s0)
.L11B0:
/* 11B0 */ b      .L17FC
/* 11B4 */ lb     $a0, 0x4B8($s0)
.L11B8:
/* 11B8 */ lbu    $v1, 0x4BA($s0)
/* 11BC */ addiu  $t7, $zero, 0x8
/* 11C0 */ andi   $t6, $v1, 0x1
/* 11C4 */ beqz   $t6, .L17FC
/* 11C8 */ ori    $t2, $v1, 0x10
/* 11CC */ sw     $t7, 0x4E0($s0)
/* 11D0 */ sb     $t2, 0x4BA($s0)
/* 11D4 */ b      .L17FC
/* 11D8 */ lb     $a0, 0x4B8($s0)
.L11DC:
/* 11DC */ lbu    $t3, 0x4BA($s0)
/* 11E0 */ addiu  $t9, $zero, 0xD
/* 11E4 */ andi   $t5, $t3, 0x1
/* 11E8 */ beql   $t5, $zero, .L1800
/* 11EC */ addiu  $at, $zero, -0x1
/* 11F0 */ sb     $t9, 0x4B8($s0)
/* 11F4 */ b      .L17FC
/* 11F8 */ lb     $a0, 0x4B8($s0)
.L11FC:
/* 11FC */ lw     $t4, GOT_gDLL_newday($gp)
/* 1200 */ addiu  $a0, $sp, 0x58
/* 1204 */ lw     $t4, 0x0($t4)
/* 1208 */ lw     $t8, 0x0($t4)
/* 120C */ lw     $t9, 0x24($t8)  # gDLL_newday[8]
/* 1210 */ jalr   $t9
/* 1214 */ nop
/* 1218 */ bnez   $v0, .L1228
/* 121C */ lw     $gp, 0x18($sp)
/* 1220 */ addiu  $t6, $zero, 0xB
/* 1224 */ sb     $t6, 0x4B8($s0)
.L1228:
/* 1228 */ b      .L17FC
/* 122C */ lb     $a0, 0x4B8($s0)
.L1230:
/* 1230 */ lbu    $t7, 0x4BA($s0)
.L1234:
/* 1234 */ addiu  $t3, $zero, 0xA
/* 1238 */ andi   $t2, $t7, 0x20
/* 123C */ beql   $t2, $zero, .L1250
/* 1240 */ lw     $t5, 0x760($s0)
/* 1244 */ b      .L12D8
/* 1248 */ sb     $t3, 0x4B8($s0)
/* 124C */ lw     $t5, 0x760($s0)
.L1250:
/* 1250 */ addiu  $at, $zero, 0x4
/* 1254 */ addiu  $t8, $zero, 0x6
/* 1258 */ lbu    $t4, 0x34($t5)
/* 125C */ bne    $t4, $at, .L126C
/* 1260 */ nop
/* 1264 */ b      .L12D8
/* 1268 */ sb     $t8, 0x4B8($s0)
.L126C:
/* 126C */ lw     $t9, GOT_gDLL_newday($gp)
/* 1270 */ addiu  $a0, $sp, 0x58
/* 1274 */ lw     $t9, 0x0($t9)
/* 1278 */ lw     $t6, 0x0($t9)
/* 127C */ lw     $t9, 0x24($t6)  # gDLL_newday[8]
/* 1280 */ jalr   $t9
/* 1284 */ nop
/* 1288 */ beqz   $v0, .L129C
/* 128C */ lw     $gp, 0x18($sp)
/* 1290 */ addiu  $t7, $zero, 0xE
/* 1294 */ b      .L12D8
/* 1298 */ sb     $t7, 0x4B8($s0)
.L129C:
/* 129C */ sb     $zero, 0x4B8($s0)
/* 12A0 */ lw     $t9, GOT_mathRnd($gp)
/* 12A4 */ addiu  $a0, $zero, 0x1F4
/* 12A8 */ addiu  $a1, $zero, 0x320
/* 12AC */ jalr   $t9
/* 12B0 */ nop
/* 12B4 */ lw     $gp, 0x18($sp)
/* 12B8 */ sh     $v0, 0x4D0($s0)
/* 12BC */ addiu  $a0, $zero, 0x7D0
/* 12C0 */ lw     $t9, GOT_mathRnd($gp)
/* 12C4 */ addiu  $a1, $zero, 0xBB8
/* 12C8 */ jalr   $t9
/* 12CC */ nop
/* 12D0 */ lw     $gp, 0x18($sp)
/* 12D4 */ sh     $v0, 0x4D2($s0)
.L12D8:
/* 12D8 */ b      .L17FC
/* 12DC */ lb     $a0, 0x4B8($s0)
.L12E0:
/* 12E0 */ lw     $t9, GOT_vec3fDistanceXZ($gp)
/* 12E4 */ lw     $a0, 0xA0($sp)
/* 12E8 */ lw     $a1, 0x764($s0)
/* 12EC */ addiu  $a0, $a0, 0x18
/* 12F0 */ jalr   $t9
/* 12F4 */ addiu  $a1, $a1, 0x8
/* 12F8 */ lui    $at, 0x41F0
/* 12FC */ mtc1   $at, $f4
/* 1300 */ lw     $gp, 0x18($sp)
/* 1304 */ swc1   $f0, 0x844($s0)
/* 1308 */ c.lt.s $f0, $f4
/* 130C */ addiu  $t0, $zero, 0x9
/* 1310 */ bc1fl  .L137C
/* 1314 */ lb     $v1, 0x4B8($s0)
/* 1318 */ lbu    $v1, 0x4BA($s0)
/* 131C */ andi   $t2, $v1, 0x1
/* 1320 */ beqz   $t2, .L1378
/* 1324 */ ori    $t3, $v1, 0x2
/* 1328 */ lw     $t4, 0x4E0($s0)
/* 132C */ lw     $t5, 0x764($s0)
/* 1330 */ sb     $t3, 0x4BA($s0)
/* 1334 */ bne    $t0, $t4, .L134C
/* 1338 */ sw     $t5, 0x760($s0)
/* 133C */ lbu    $t6, 0x34($t5)
/* 1340 */ addiu  $at, $zero, 0x4
/* 1344 */ bnel   $t6, $at, .L1360
/* 1348 */ lbu    $t3, 0x4BA($s0)
.L134C:
/* 134C */ lw     $t9, 0x760($s0)
/* 1350 */ lbu    $t7, 0x34($t9)
/* 1354 */ bnez   $t7, .L1370
/* 1358 */ nop
/* 135C */ lbu    $t3, 0x4BA($s0)
.L1360:
/* 1360 */ addiu  $t2, $zero, -0x1
/* 1364 */ sb     $t2, 0x4B8($s0)
/* 1368 */ ori    $t5, $t3, 0x10
/* 136C */ sb     $t5, 0x4BA($s0)
.L1370:
/* 1370 */ b      .L17FC
/* 1374 */ lb     $a0, 0x4B8($s0)
.L1378:
/* 1378 */ lb     $v1, 0x4B8($s0)
.L137C:
/* 137C */ addiu  $at, $zero, 0x3
/* 1380 */ beql   $v1, $zero, .L13A4
/* 1384 */ lw     $v1, 0x764($s0)
/* 1388 */ beq    $v1, $at, .L1510
/* 138C */ addiu  $at, $zero, 0x4
/* 1390 */ beq    $v1, $at, .L1668
/* 1394 */ addiu  $at, $zero, 0x5
/* 1398 */ beql   $v1, $at, .L166C
/* 139C */ lbu    $t7, 0x4BA($s0)
/* 13A0 */ lw     $v1, 0x764($s0)
.L13A4:
/* 13A4 */ lw     $v0, 0x75C($s0)
/* 13A8 */ lw     $t9, GOT_arctan2f($gp)
/* 13AC */ lwc1   $f6, 0x8($v1)
/* 13B0 */ lwc1   $f10, 0x10($v1)
/* 13B4 */ lwc1   $f8, 0x8($v0)
/* 13B8 */ lwc1   $f18, 0x10($v0)
/* 13BC */ sub.s  $f0, $f6, $f8
/* 13C0 */ sub.s  $f2, $f10, $f18
/* 13C4 */ neg.s  $f12, $f0
/* 13C8 */ jalr   $t9
/* 13CC */ neg.s  $f14, $f2
/* 13D0 */ lw     $a1, 0xA0($sp)
/* 13D4 */ lw     $gp, 0x18($sp)
/* 13D8 */ sh     $v0, 0x4D6($s0)
/* 13DC */ lh     $t4, 0x0($a1)
/* 13E0 */ lh     $t9, 0x4D6($s0)
/* 13E4 */ ori    $at, $zero, 0x8001
/* 13E8 */ sh     $t4, 0x4DA($s0)
/* 13EC */ lh     $t8, 0x0($a1)
/* 13F0 */ subu   $t7, $t8, $t9
/* 13F4 */ sh     $t7, 0x4D8($s0)
/* 13F8 */ lh     $v1, 0x4D8($s0)
/* 13FC */ slt    $at, $v1, $at
/* 1400 */ bnez   $at, .L1418
/* 1404 */ lui    $at, 0xFFFF
/* 1408 */ ori    $at, $at, 0x1
/* 140C */ addu   $t2, $v1, $at
/* 1410 */ sh     $t2, 0x4D8($s0)
/* 1414 */ lh     $v1, 0x4D8($s0)
.L1418:
/* 1418 */ slti   $at, $v1, -0x8000
/* 141C */ beqz   $at, .L1430
/* 1420 */ ori    $at, $zero, 0xFFFF
/* 1424 */ addu   $t3, $v1, $at
/* 1428 */ sh     $t3, 0x4D8($s0)
/* 142C */ lh     $v1, 0x4D8($s0)
.L1430:
/* 1430 */ slti   $at, $v1, 0x1F4
/* 1434 */ beqz   $at, .L144C
/* 1438 */ slti   $at, $v1, -0x1F3
/* 143C */ bnez   $at, .L144C
/* 1440 */ addiu  $t5, $zero, 0x3
/* 1444 */ b      .L1508
/* 1448 */ sb     $t5, 0x4B8($s0)
.L144C:
/* 144C */ slti   $at, $v1, 0x4001
/* 1450 */ bnez   $at, .L1464
/* 1454 */ addiu  $t4, $zero, 0x4000
/* 1458 */ sh     $t4, 0x4D8($s0)
/* 145C */ b      .L1478
/* 1460 */ lh     $v1, 0x4D8($s0)
.L1464:
/* 1464 */ slti   $at, $v1, -0x4000
/* 1468 */ beqz   $at, .L1478
/* 146C */ addiu  $t6, $zero, -0x4000
/* 1470 */ sh     $t6, 0x4D8($s0)
/* 1474 */ lh     $v1, 0x4D8($s0)
.L1478:
/* 1478 */ bgez   $v1, .L149C
/* 147C */ lui    $at, 0x3F80
/* 1480 */ negu   $t9, $v1
/* 1484 */ mtc1   $t9, $f4
/* 1488 */ addiu  $t8, $zero, 0x4
/* 148C */ sb     $t8, 0x4B8($s0)
/* 1490 */ cvt.s.w $f6, $f4
/* 1494 */ b      .L14B0
/* 1498 */ swc1   $f6, 0x848($s0)
.L149C:
/* 149C */ mtc1   $v1, $f8
/* 14A0 */ addiu  $t7, $zero, 0x5
/* 14A4 */ sb     $t7, 0x4B8($s0)
/* 14A8 */ cvt.s.w $f10, $f8
/* 14AC */ swc1   $f10, 0x848($s0)
.L14B0:
/* 14B0 */ mtc1   $at, $f2
/* 14B4 */ lui    $at, 0x4680
/* 14B8 */ mtc1   $at, $f4
/* 14BC */ lwc1   $f18, 0x848($s0)
/* 14C0 */ div.s  $f6, $f18, $f4
/* 14C4 */ swc1   $f6, 0x848($s0)
/* 14C8 */ lwc1   $f0, 0x848($s0)
/* 14CC */ c.lt.s $f2, $f0
/* 14D0 */ nop
/* 14D4 */ bc1fl  .L14E8
/* 14D8 */ mtc1   $zero, $f8
/* 14DC */ b      .L1508
/* 14E0 */ swc1   $f2, 0x848($s0)
/* 14E4 */ mtc1   $zero, $f8
.L14E8:
/* 14E8 */ nop
/* 14EC */ c.lt.s $f0, $f8
/* 14F0 */ nop
/* 14F4 */ bc1f   .L1508
/* 14F8 */ nop
/* 14FC */ mtc1   $zero, $f10
/* 1500 */ nop
/* 1504 */ swc1   $f10, 0x848($s0)
.L1508:
/* 1508 */ b      .L17FC
/* 150C */ lb     $a0, 0x4B8($s0)
.L1510:
/* 1510 */ lw     $t2, 0x4E0($s0)
/* 1514 */ addiu  $at, $zero, 0x8
/* 1518 */ bnel   $t2, $at, .L159C
/* 151C */ lui    $at, 0x3F80
/* 1520 */ lw     $t3, 0x764($s0)
/* 1524 */ lui    $at, 0x420C
/* 1528 */ lbu    $t5, 0x34($t3)
/* 152C */ beql   $t5, $zero, .L159C
/* 1530 */ lui    $at, 0x3F80
/* 1534 */ lwc1   $f12, 0x844($s0)
/* 1538 */ mtc1   $at, $f18
/* 153C */ lui    $at, 0x4234
/* 1540 */ mtc1   $at, $f6
/* 1544 */ sub.s  $f4, $f12, $f18
/* 1548 */ mtc1   $zero, $f8
/* 154C */ lui    $at, 0x3F80
/* 1550 */ div.s  $f0, $f4, $f6
/* 1554 */ c.lt.s $f0, $f8
/* 1558 */ swc1   $f0, 0x848($s0)
/* 155C */ bc1fl  .L1578
/* 1560 */ mtc1   $at, $f2
/* 1564 */ mtc1   $zero, $f10
/* 1568 */ lwc1   $f12, 0x844($s0)
/* 156C */ b      .L15A8
/* 1570 */ swc1   $f10, 0x848($s0)
/* 1574 */ mtc1   $at, $f2
.L1578:
/* 1578 */ lwc1   $f18, 0x848($s0)
/* 157C */ c.lt.s $f2, $f18
/* 1580 */ nop
/* 1584 */ bc1fl  .L15AC
/* 1588 */ mtc1   $zero, $f18
/* 158C */ swc1   $f2, 0x848($s0)
/* 1590 */ b      .L15A8
/* 1594 */ lwc1   $f12, 0x844($s0)
/* 1598 */ lui    $at, 0x3F80
.L159C:
/* 159C */ mtc1   $at, $f2
/* 15A0 */ lwc1   $f12, 0x844($s0)
/* 15A4 */ swc1   $f2, 0x848($s0)
.L15A8:
/* 15A8 */ mtc1   $zero, $f18
.L15AC:
/* 15AC */ lw     $v1, 0x764($s0)
/* 15B0 */ lw     $t4, 0xA0($sp)
/* 15B4 */ c.eq.s $f18, $f12
/* 15B8 */ lwc1   $f4, 0x8($v1)
/* 15BC */ lwc1   $f8, 0x10($v1)
/* 15C0 */ lwc1   $f6, 0xC($t4)
/* 15C4 */ lwc1   $f10, 0x14($t4)
/* 15C8 */ sub.s  $f0, $f4, $f6
/* 15CC */ bc1t   .L15DC
/* 15D0 */ sub.s  $f2, $f8, $f10
/* 15D4 */ div.s  $f0, $f0, $f12
/* 15D8 */ div.s  $f2, $f2, $f12
.L15DC:
/* 15DC */ lw     $at, GOT_ro($gp)
/* 15E0 */ lbu    $t6, 0x4BA($s0)
/* 15E4 */ addiu  $a2, $zero, 0x0
/* 15E8 */ lwc1   $f16, %lo(ro_A4)($at)
/* 15EC */ ori    $t8, $t6, 0x4
/* 15F0 */ sb     $t8, 0x4BA($s0)
/* 15F4 */ mul.s  $f12, $f16, $f0
/* 15F8 */ swc1   $f16, 0x808($s0)
/* 15FC */ lw     $t9, 0xA0($sp)
/* 1600 */ lw     $at, GOT_D_8008C958($gp)
/* 1604 */ or     $a0, $t9, $zero
/* 1608 */ swc1   $f12, 0x24($t9)
/* 160C */ lwc1   $f4, 0x808($s0)
/* 1610 */ mul.s  $f6, $f4, $f2
/* 1614 */ swc1   $f6, 0x2C($t9)
/* 1618 */ lwc1   $f14, 0x0($at)
/* 161C */ lwc1   $f10, 0x2C($t9)
/* 1620 */ lw     $t9, GOT_objMove($gp)
/* 1624 */ mul.s  $f8, $f12, $f14
/* 1628 */ nop
/* 162C */ mul.s  $f18, $f10, $f14
/* 1630 */ mfc1   $a1, $f8
/* 1634 */ mfc1   $a3, $f18
/* 1638 */ jalr   $t9
/* 163C */ nop
/* 1640 */ lw     $gp, 0x18($sp)
/* 1644 */ lw     $a0, 0xA0($sp)
/* 1648 */ lw     $a1, 0x808($s0)
/* 164C */ lw     $t9, GOT_objCalcAnimSpeed($gp)
/* 1650 */ addiu  $a2, $s0, 0x804
/* 1654 */ jalr   $t9
/* 1658 */ nop
/* 165C */ lw     $gp, 0x18($sp)
/* 1660 */ b      .L17FC
/* 1664 */ lb     $a0, 0x4B8($s0)
.L1668:
/* 1668 */ lbu    $t7, 0x4BA($s0)
.L166C:
/* 166C */ lw     $t3, 0xA0($sp)
/* 1670 */ andi   $t2, $t7, 0x1
/* 1674 */ beql   $t2, $zero, .L17C4
/* 1678 */ lh     $t3, 0x4D8($s0)
/* 167C */ lh     $t5, 0x0($t3)
/* 1680 */ lh     $t9, 0x4D6($s0)
/* 1684 */ ori    $at, $zero, 0x8001
/* 1688 */ sh     $t5, 0x4DA($s0)
/* 168C */ lw     $t4, 0xA0($sp)
/* 1690 */ lh     $t6, 0x0($t4)
/* 1694 */ subu   $t7, $t6, $t9
/* 1698 */ sh     $t7, 0x4D8($s0)
/* 169C */ lh     $v1, 0x4D8($s0)
/* 16A0 */ slt    $at, $v1, $at
/* 16A4 */ bnez   $at, .L16BC
/* 16A8 */ lui    $at, 0xFFFF
/* 16AC */ ori    $at, $at, 0x1
/* 16B0 */ addu   $t2, $v1, $at
/* 16B4 */ sh     $t2, 0x4D8($s0)
/* 16B8 */ lh     $v1, 0x4D8($s0)
.L16BC:
/* 16BC */ slti   $at, $v1, -0x8000
/* 16C0 */ beqz   $at, .L16D4
/* 16C4 */ ori    $at, $zero, 0xFFFF
/* 16C8 */ addu   $t3, $v1, $at
/* 16CC */ sh     $t3, 0x4D8($s0)
/* 16D0 */ lh     $v1, 0x4D8($s0)
.L16D4:
/* 16D4 */ slti   $at, $v1, 0x1F4
/* 16D8 */ beqz   $at, .L16FC
/* 16DC */ slti   $at, $v1, -0x1F3
/* 16E0 */ bnez   $at, .L16FC
/* 16E4 */ addiu  $t5, $zero, 0x3
/* 16E8 */ lui    $at, 0x3F80
/* 16EC */ mtc1   $at, $f2
/* 16F0 */ sb     $t5, 0x4B8($s0)
/* 16F4 */ b      .L17F8
/* 16F8 */ swc1   $f2, 0x848($s0)
.L16FC:
/* 16FC */ slti   $at, $v1, 0x4001
/* 1700 */ bnez   $at, .L1714
/* 1704 */ addiu  $t4, $zero, 0x4000
/* 1708 */ sh     $t4, 0x4D8($s0)
/* 170C */ b      .L1728
/* 1710 */ lh     $v1, 0x4D8($s0)
.L1714:
/* 1714 */ slti   $at, $v1, -0x4000
/* 1718 */ beqz   $at, .L1728
/* 171C */ addiu  $t8, $zero, 0x4000
/* 1720 */ sh     $t8, 0x4D8($s0)
/* 1724 */ lh     $v1, 0x4D8($s0)
.L1728:
/* 1728 */ bgez   $v1, .L1748
/* 172C */ lui    $at, 0x3F80
/* 1730 */ negu   $t6, $v1
/* 1734 */ mtc1   $t6, $f4
/* 1738 */ nop
/* 173C */ cvt.s.w $f6, $f4
/* 1740 */ b      .L1758
/* 1744 */ swc1   $f6, 0x848($s0)
.L1748:
/* 1748 */ mtc1   $v1, $f8
/* 174C */ nop
/* 1750 */ cvt.s.w $f10, $f8
/* 1754 */ swc1   $f10, 0x848($s0)
.L1758:
/* 1758 */ mtc1   $at, $f2
/* 175C */ lui    $at, 0x4680
/* 1760 */ mtc1   $at, $f4
/* 1764 */ lwc1   $f18, 0x848($s0)
/* 1768 */ div.s  $f6, $f18, $f4
/* 176C */ swc1   $f6, 0x848($s0)
/* 1770 */ lwc1   $f0, 0x848($s0)
/* 1774 */ c.lt.s $f2, $f0
/* 1778 */ nop
/* 177C */ bc1fl  .L1790
/* 1780 */ mtc1   $zero, $f8
/* 1784 */ b      .L17B0
/* 1788 */ swc1   $f2, 0x848($s0)
/* 178C */ mtc1   $zero, $f8
.L1790:
/* 1790 */ nop
/* 1794 */ c.lt.s $f0, $f8
/* 1798 */ nop
/* 179C */ bc1fl  .L17B4
/* 17A0 */ lbu    $t9, 0x4BA($s0)
/* 17A4 */ mtc1   $zero, $f10
/* 17A8 */ nop
/* 17AC */ swc1   $f10, 0x848($s0)
.L17B0:
/* 17B0 */ lbu    $t9, 0x4BA($s0)
.L17B4:
/* 17B4 */ ori    $t7, $t9, 0x8
/* 17B8 */ b      .L17F8
/* 17BC */ sb     $t7, 0x4BA($s0)
/* 17C0 */ lh     $t3, 0x4D8($s0)
.L17C4:
/* 17C4 */ lw     $t2, 0xA0($sp)
/* 17C8 */ lh     $t5, 0x4DA($s0)
/* 17CC */ mtc1   $t3, $f4
/* 17D0 */ lwc1   $f18, 0x98($t2)
/* 17D4 */ mtc1   $t5, $f10
/* 17D8 */ cvt.s.w $f6, $f4
/* 17DC */ cvt.s.w $f4, $f10
/* 17E0 */ mul.s  $f8, $f18, $f6
/* 17E4 */ sub.s  $f18, $f4, $f8
/* 17E8 */ trunc.w.s $f6, $f18
/* 17EC */ mfc1   $t8, $f6
/* 17F0 */ nop
/* 17F4 */ sh     $t8, 0x0($t2)
.L17F8:
/* 17F8 */ lb     $a0, 0x4B8($s0)
.L17FC:
/* 17FC */ addiu  $at, $zero, -0x1
.L1800:
/* 1800 */ beq    $a0, $at, .L18CC
/* 1804 */ lw     $t7, 0xA0($sp)
/* 1808 */ lw     $t9, GOT_data($gp)
/* 180C */ sll    $t6, $a0, 2
/* 1810 */ lh     $t3, 0xA0($t7)
/* 1814 */ addiu  $t9, $t9, %lo(data_16C)
/* 1818 */ addu   $t0, $t6, $t9
/* 181C */ lh     $a1, 0x0($t0)
/* 1820 */ lw     $a0, 0xA0($sp)
/* 1824 */ bne    $t3, $a1, .L183C
/* 1828 */ nop
/* 182C */ lbu    $t5, 0x4BA($s0)
/* 1830 */ andi   $t4, $t5, 0x8
/* 1834 */ beql   $t4, $zero, .L1894
/* 1838 */ lh     $a1, 0x2($t0)
.L183C:
/* 183C */ lw     $t9, GOT_objSetAnim($gp)
/* 1840 */ addiu  $a2, $zero, 0x0
/* 1844 */ or     $a3, $zero, $zero
/* 1848 */ jalr   $t9
/* 184C */ sw     $t0, 0x24($sp)
/* 1850 */ lbu    $v1, 0x4BA($s0)
/* 1854 */ lw     $gp, 0x18($sp)
/* 1858 */ lw     $t0, 0x24($sp)
/* 185C */ andi   $t8, $v1, 0x4
/* 1860 */ bnel   $t8, $zero, .L188C
/* 1864 */ andi   $t3, $v1, 0xFFF6
/* 1868 */ lb     $t2, 0x4B8($s0)
/* 186C */ lw     $t9, GOT_data($gp)
/* 1870 */ lbu    $v1, 0x4BA($s0)
/* 1874 */ sll    $t6, $t2, 2
/* 1878 */ addiu  $t9, $t9, %lo(data_1B8)
/* 187C */ addu   $t7, $t6, $t9
/* 1880 */ lwc1   $f10, 0x0($t7)
/* 1884 */ swc1   $f10, 0x804($s0)
/* 1888 */ andi   $t3, $v1, 0xFFF6
.L188C:
/* 188C */ sb     $t3, 0x4BA($s0)
/* 1890 */ lh     $a1, 0x2($t0)
.L1894:
/* 1894 */ addiu  $at, $zero, -0x1
/* 1898 */ beq    $a1, $at, .L18CC
/* 189C */ nop
/* 18A0 */ lw     $at, GOT_ro($gp)
/* 18A4 */ lwc1   $f4, 0x848($s0)
/* 18A8 */ lw     $t9, GOT_objSetBlendAnim($gp)
/* 18AC */ lwc1   $f8, %lo(ro_A8)($at)
/* 18B0 */ lw     $a0, 0xA0($sp)
/* 18B4 */ mul.s  $f18, $f4, $f8
/* 18B8 */ trunc.w.s $f6, $f18
/* 18BC */ mfc1   $a2, $f6
/* 18C0 */ jalr   $t9
/* 18C4 */ nop
/* 18C8 */ lw     $gp, 0x18($sp)
.L18CC:
/* 18CC */ lw     $t8, GOT_data($gp)
/* 18D0 */ lb     $t4, 0x4B8($s0)
/* 18D4 */ lw     $t7, 0xA0($sp)
/* 18D8 */ addiu  $t8, $t8, %lo(data_1A8)
/* 18DC */ addu   $t2, $t4, $t8
/* 18E0 */ lbu    $t6, 0x0($t2)
/* 18E4 */ andi   $t9, $t6, 0x1
/* 18E8 */ beqz   $t9, .L18FC
/* 18EC */ nop
/* 18F0 */ lbu    $t3, 0xAF($t7)
/* 18F4 */ ori    $t5, $t3, 0x8
/* 18F8 */ sb     $t5, 0xAF($t7)
.L18FC:
/* 18FC */ lw     $t9, GOT_objFindTexture($gp)
/* 1900 */ lw     $a0, 0xA0($sp)
/* 1904 */ addiu  $a1, $zero, 0x5
/* 1908 */ jalr   $t9
/* 190C */ or     $a2, $zero, $zero
/* 1910 */ lw     $gp, 0x18($sp)
/* 1914 */ lw     $a0, 0xA0($sp)
/* 1918 */ addiu  $a1, $zero, 0x4
/* 191C */ lw     $t9, GOT_objFindTexture($gp)
/* 1920 */ or     $a2, $zero, $zero
/* 1924 */ sw     $v0, 0x38($sp)
/* 1928 */ jalr   $t9
/* 192C */ nop
/* 1930 */ lw     $gp, 0x18($sp)
/* 1934 */ lb     $t4, 0x4B8($s0)
/* 1938 */ lw     $v1, 0x38($sp)
/* 193C */ lw     $t8, GOT_data($gp)
/* 1940 */ addiu  $a3, $sp, 0x3C
/* 1944 */ addiu  $t8, $t8, %lo(data_1A8)
/* 1948 */ addu   $t2, $t4, $t8
/* 194C */ lbu    $t6, 0x0($t2)
/* 1950 */ andi   $t9, $t6, 0x2
/* 1954 */ beqz   $t9, .L1978
/* 1958 */ nop
/* 195C */ beqz   $v1, .L1968
/* 1960 */ addiu  $t3, $zero, 0x200
/* 1964 */ sw     $t3, 0x0($v1)
.L1968:
/* 1968 */ beqz   $v0, .L1990
/* 196C */ addiu  $t5, $zero, 0x200
/* 1970 */ b      .L1990
/* 1974 */ sw     $t5, 0x0($v0)
.L1978:
/* 1978 */ beqz   $v1, .L1984
/* 197C */ nop
/* 1980 */ sw     $zero, 0x0($v1)
.L1984:
/* 1984 */ beqz   $v0, .L1990
/* 1988 */ nop
/* 198C */ sw     $zero, 0x0($v0)
.L1990:
/* 1990 */ lw     $t9, GOT_objAdvanceAnim($gp)
/* 1994 */ lw     $a2, GOT_D_8008C958($gp)
/* 1998 */ lw     $a0, 0xA0($sp)
/* 199C */ lw     $a1, 0x804($s0)
/* 19A0 */ jalr   $t9
/* 19A4 */ lw     $a2, 0x0($a2)
/* 19A8 */ beqz   $v0, .L19C0
/* 19AC */ lw     $gp, 0x18($sp)
/* 19B0 */ lbu    $t7, 0x4BA($s0)
/* 19B4 */ ori    $t4, $t7, 0x1
/* 19B8 */ b      .L19CC
/* 19BC */ sb     $t4, 0x4BA($s0)
.L19C0:
/* 19C0 */ lbu    $t8, 0x4BA($s0)
/* 19C4 */ andi   $t2, $t8, 0xFFFE
/* 19C8 */ sb     $t2, 0x4BA($s0)
.L19CC:
/* 19CC */ lw     $ra, 0x1C($sp)
.L19D0:
/* 19D0 */ lw     $s0, 0x14($sp)
/* 19D4 */ addiu  $sp, $sp, 0xA0
/* 19D8 */ jr     $ra
/* 19DC */ nop

# Empty.
glabel SHthorntail_emptyKind1Act2
/* 19E0 */ sw     $a0, 0x0($sp)
/* 19E4 */ sw     $a1, 0x4($sp)
/* 19E8 */ sw     $a2, 0x8($sp)
/* 19EC */ jr     $ra
/* 19F0 */ nop

# Empty.
glabel SHthorntail_emptyKind1Act3
/* 19F4 */ sw     $a0, 0x0($sp)
/* 19F8 */ sw     $a1, 0x4($sp)
/* 19FC */ sw     $a2, 0x8($sp)
/* 1A00 */ jr     $ra
/* 1A04 */ nop

# Empty.
glabel SHthorntail_emptyKind1Act4
/* 1A08 */ sw     $a0, 0x0($sp)
/* 1A0C */ sw     $a1, 0x4($sp)
/* 1A10 */ sw     $a2, 0x8($sp)
/* 1A14 */ jr     $ra
/* 1A18 */ nop

# Kind 2: calls initWanderKind2.
glabel SHthorntail_setupKind2
/* 1A1C */ lui    $gp, 0x0
/* 1A20 */ ori    $gp, $gp, 0x0
/* 1A24 */ nop
/* 1A28 */ addiu  $sp, $sp, -0x20
/* 1A2C */ sw     $ra, 0x1C($sp)
/* 1A30 */ sw     $gp, 0x18($sp)
/* 1A34 */ lw     $t9, GOT_text($gp)
/* 1A38 */ addiu  $t9, $t9, %lo(SHthorntail_initWanderKind2)
/* 1A3C */ jalr   $t9
/* 1A40 */ nop
/* 1A44 */ lw     $gp, 0x18($sp)
/* 1A48 */ lw     $ra, 0x1C($sp)
/* 1A4C */ addiu  $sp, $sp, 0x20
/* 1A50 */ jr     $ra
/* 1A54 */ nop

# As initWander, with bit 0x14 and other sequences.
glabel SHthorntail_initWanderKind2
/* 1A58 */ lui    $gp, 0x0
/* 1A5C */ ori    $gp, $gp, 0x0
/* 1A60 */ nop
/* 1A64 */ addiu  $sp, $sp, -0x28
/* 1A68 */ sw     $s1, 0x1C($sp)
/* 1A6C */ sw     $s0, 0x18($sp)
/* 1A70 */ or     $s0, $a1, $zero
/* 1A74 */ or     $s1, $a0, $zero
/* 1A78 */ sw     $ra, 0x24($sp)
/* 1A7C */ sw     $gp, 0x20($sp)
/* 1A80 */ sw     $a2, 0x30($sp)
/* 1A84 */ lw     $t9, GOT_bitTableGet($gp)
/* 1A88 */ addiu  $a0, $zero, 0x14
/* 1A8C */ jalr   $t9
/* 1A90 */ nop
/* 1A94 */ bnez   $v0, .L1AB8
/* 1A98 */ lw     $gp, 0x20($sp)
/* 1A9C */ lbu    $t7, 0x4BA($s0)
/* 1AA0 */ addiu  $t6, $zero, 0x14
/* 1AA4 */ sh     $t6, 0x4DC($s0)
/* 1AA8 */ ori    $t8, $t7, 0x20
/* 1AAC */ sb     $t8, 0x4BA($s0)
/* 1AB0 */ b      .L1AC4
/* 1AB4 */ addiu  $a3, $zero, 0x3
.L1AB8:
/* 1AB8 */ addiu  $t9, $zero, -0x1
/* 1ABC */ sh     $t9, 0x4DC($s0)
/* 1AC0 */ addiu  $a3, $zero, 0x8
.L1AC4:
/* 1AC4 */ lw     $t9, GOT_text($gp)
/* 1AC8 */ lwc1   $f12, 0xC($s1)
/* 1ACC */ lwc1   $f14, 0x10($s1)
/* 1AD0 */ addiu  $t9, $t9, %lo(SHthorntail_findCurvePoint)
/* 1AD4 */ jalr   $t9
/* 1AD8 */ lw     $a2, 0x14($s1)
/* 1ADC */ lbu    $t0, 0x4BA($s0)
/* 1AE0 */ lw     $gp, 0x20($sp)
/* 1AE4 */ sw     $v0, 0x760($s0)
/* 1AE8 */ ori    $t1, $t0, 0x2
/* 1AEC */ sb     $t1, 0x4BA($s0)
/* 1AF0 */ lwc1   $f4, 0x8($v0)
/* 1AF4 */ addiu  $a0, $zero, 0x1F4
/* 1AF8 */ addiu  $a1, $zero, 0x320
/* 1AFC */ swc1   $f4, 0xC($s1)
/* 1B00 */ lw     $t3, 0x760($s0)
/* 1B04 */ lwc1   $f6, 0xC($t3)
/* 1B08 */ swc1   $f6, 0x10($s1)
/* 1B0C */ lw     $t4, 0x760($s0)
/* 1B10 */ lwc1   $f8, 0x10($t4)
/* 1B14 */ swc1   $f8, 0x14($s1)
/* 1B18 */ lw     $t5, 0x760($s0)
/* 1B1C */ lb     $t6, 0x2C($t5)
/* 1B20 */ sll    $t7, $t6, 8
/* 1B24 */ sh     $t7, 0x0($s1)
/* 1B28 */ lw     $t9, GOT_mathRnd($gp)
/* 1B2C */ jalr   $t9
/* 1B30 */ nop
/* 1B34 */ lw     $gp, 0x20($sp)
/* 1B38 */ sh     $v0, 0x4D0($s0)
/* 1B3C */ addiu  $a0, $zero, 0x7D0
/* 1B40 */ lw     $t9, GOT_mathRnd($gp)
/* 1B44 */ addiu  $a1, $zero, 0xBB8
/* 1B48 */ jalr   $t9
/* 1B4C */ nop
/* 1B50 */ lw     $gp, 0x20($sp)
/* 1B54 */ sh     $v0, 0x4D2($s0)
/* 1B58 */ addiu  $a0, $zero, 0x1
/* 1B5C */ lw     $t9, GOT_mathRnd($gp)
/* 1B60 */ addiu  $a1, $zero, 0x2
/* 1B64 */ jalr   $t9
/* 1B68 */ nop
/* 1B6C */ lw     $gp, 0x20($sp)
/* 1B70 */ addiu  $t9, $zero, 0x3
/* 1B74 */ sb     $v0, 0x4BC($s0)
/* 1B78 */ lw     $t8, GOT_data($gp)
/* 1B7C */ sb     $t9, 0x4C4($s0)
/* 1B80 */ addiu  $t8, $t8, %lo(data_1F8)
/* 1B84 */ sw     $t8, 0x4C0($s0)
/* 1B88 */ lw     $ra, 0x24($sp)
/* 1B8C */ lw     $s0, 0x18($sp)
/* 1B90 */ lw     $s1, 0x1C($sp)
/* 1B94 */ jr     $ra
/* 1B98 */ addiu  $sp, $sp, 0x28

# same code as SHthorntail_updateKind1
glabel SHthorntail_updateKind2
/* 1B9C */ lui    $gp, 0x0
/* 1BA0 */ ori    $gp, $gp, 0x0
/* 1BA4 */ nop
/* 1BA8 */ addiu  $sp, $sp, -0x20
/* 1BAC */ sw     $ra, 0x1C($sp)
/* 1BB0 */ sw     $gp, 0x18($sp)
/* 1BB4 */ lbu    $v0, 0x4BB($a1)
/* 1BB8 */ addiu  $at, $zero, 0x1
/* 1BBC */ beq    $v0, $at, .L1BDC
/* 1BC0 */ addiu  $at, $zero, 0x2
/* 1BC4 */ beq    $v0, $at, .L1BF4
/* 1BC8 */ addiu  $at, $zero, 0x3
/* 1BCC */ beq    $v0, $at, .L1C0C
/* 1BD0 */ addiu  $at, $zero, 0x4
/* 1BD4 */ beq    $v0, $at, .L1C24
/* 1BD8 */ nop
.L1BDC:
/* 1BDC */ lw     $t9, GOT_text($gp)
/* 1BE0 */ addiu  $t9, $t9, %lo(SHthorntail_updateKind2Act1)
/* 1BE4 */ jalr   $t9
/* 1BE8 */ nop
/* 1BEC */ b      .L1C38
/* 1BF0 */ lw     $gp, 0x18($sp)
.L1BF4:
/* 1BF4 */ lw     $t9, GOT_text($gp)
/* 1BF8 */ addiu  $t9, $t9, %lo(SHthorntail_emptyKind2Act2)
/* 1BFC */ jalr   $t9
/* 1C00 */ nop
/* 1C04 */ b      .L1C38
/* 1C08 */ lw     $gp, 0x18($sp)
.L1C0C:
/* 1C0C */ lw     $t9, GOT_text($gp)
/* 1C10 */ addiu  $t9, $t9, %lo(SHthorntail_emptyKind2Act3)
/* 1C14 */ jalr   $t9
/* 1C18 */ nop
/* 1C1C */ b      .L1C38
/* 1C20 */ lw     $gp, 0x18($sp)
.L1C24:
/* 1C24 */ lw     $t9, GOT_text($gp)
/* 1C28 */ addiu  $t9, $t9, %lo(SHthorntail_emptyKind2Act4)
/* 1C2C */ jalr   $t9
/* 1C30 */ nop
/* 1C34 */ lw     $gp, 0x18($sp)
.L1C38:
/* 1C38 */ lw     $ra, 0x1C($sp)
/* 1C3C */ addiu  $sp, $sp, 0x20
/* 1C40 */ jr     $ra
/* 1C44 */ nop

# Wanders; in state 0xA offers the sidekick a job and sets the bit once it is done.
glabel SHthorntail_updateKind2Act1
/* 1C48 */ lui    $gp, 0x0
/* 1C4C */ ori    $gp, $gp, 0x0
/* 1C50 */ nop
/* 1C54 */ addiu  $sp, $sp, -0x28
/* 1C58 */ sw     $ra, 0x1C($sp)
/* 1C5C */ sw     $gp, 0x18($sp)
/* 1C60 */ sw     $s0, 0x14($sp)
/* 1C64 */ sw     $a0, 0x28($sp)
/* 1C68 */ sw     $a1, 0x2C($sp)
/* 1C6C */ sw     $a2, 0x30($sp)
/* 1C70 */ lw     $t9, GOT_objGetSidekick($gp)
/* 1C74 */ jalr   $t9
/* 1C78 */ nop
/* 1C7C */ lw     $gp, 0x18($sp)
/* 1C80 */ or     $s0, $v0, $zero
/* 1C84 */ lw     $t9, GOT_objGetPlayer($gp)
/* 1C88 */ jalr   $t9
/* 1C8C */ nop
/* 1C90 */ lw     $gp, 0x18($sp)
/* 1C94 */ sw     $v0, 0x20($sp)
/* 1C98 */ lw     $a0, 0x28($sp)
/* 1C9C */ lw     $t9, GOT_text($gp)
/* 1CA0 */ lw     $a1, 0x2C($sp)
/* 1CA4 */ lw     $a2, 0x30($sp)
/* 1CA8 */ addiu  $t9, $t9, %lo(SHthorntail_updateWander)
/* 1CAC */ jalr   $t9
/* 1CB0 */ nop
/* 1CB4 */ lw     $t6, 0x2C($sp)
/* 1CB8 */ addiu  $at, $zero, 0xA
/* 1CBC */ lw     $gp, 0x18($sp)
/* 1CC0 */ lb     $t7, 0x4B8($t6)
/* 1CC4 */ bnel   $t7, $at, .L1D60
/* 1CC8 */ lw     $ra, 0x1C($sp)
/* 1CCC */ beqz   $s0, .L1D5C
/* 1CD0 */ lw     $a0, 0x20($sp)
/* 1CD4 */ lw     $t9, GOT_vec3fDistanceSquared($gp)
/* 1CD8 */ lw     $a1, 0x28($sp)
/* 1CDC */ addiu  $a0, $a0, 0x18
/* 1CE0 */ jalr   $t9
/* 1CE4 */ addiu  $a1, $a1, 0x18
/* 1CE8 */ lw     $gp, 0x18($sp)
/* 1CEC */ lw     $at, GOT_ro($gp)
/* 1CF0 */ lwc1   $f4, %lo(ro_AC)($at)
/* 1CF4 */ c.lt.s $f0, $f4
/* 1CF8 */ nop
/* 1CFC */ bc1fl  .L1D28
/* 1D00 */ lw     $t0, 0x68($s0)
/* 1D04 */ lw     $t8, 0x68($s0)
/* 1D08 */ or     $a0, $s0, $zero
/* 1D0C */ addiu  $a1, $zero, 0x2
/* 1D10 */ lw     $t9, 0x0($t8)
/* 1D14 */ lw     $t9, 0x3C($t9)
/* 1D18 */ jalr   $t9
/* 1D1C */ nop
/* 1D20 */ lw     $gp, 0x18($sp)
/* 1D24 */ lw     $t0, 0x68($s0)
.L1D28:
/* 1D28 */ or     $a0, $s0, $zero
/* 1D2C */ lw     $t1, 0x0($t0)
/* 1D30 */ lw     $t9, 0x64($t1)
/* 1D34 */ jalr   $t9
/* 1D38 */ nop
/* 1D3C */ beqz   $v0, .L1D5C
/* 1D40 */ lw     $gp, 0x18($sp)
/* 1D44 */ lw     $t9, GOT_bitTableSet($gp)
/* 1D48 */ lw     $t2, 0x2C($sp)
/* 1D4C */ addiu  $a1, $zero, 0x1
/* 1D50 */ jalr   $t9
/* 1D54 */ lh     $a0, 0x4DC($t2)
/* 1D58 */ lw     $gp, 0x18($sp)
.L1D5C:
/* 1D5C */ lw     $ra, 0x1C($sp)
.L1D60:
/* 1D60 */ lw     $s0, 0x14($sp)
/* 1D64 */ addiu  $sp, $sp, 0x28
/* 1D68 */ jr     $ra
/* 1D6C */ nop

# Empty.
glabel SHthorntail_emptyKind2Act2
/* 1D70 */ sw     $a0, 0x0($sp)
/* 1D74 */ sw     $a1, 0x4($sp)
/* 1D78 */ sw     $a2, 0x8($sp)
/* 1D7C */ jr     $ra
/* 1D80 */ nop

# Empty.
glabel SHthorntail_emptyKind2Act3
/* 1D84 */ sw     $a0, 0x0($sp)
/* 1D88 */ sw     $a1, 0x4($sp)
/* 1D8C */ sw     $a2, 0x8($sp)
/* 1D90 */ jr     $ra
/* 1D94 */ nop

# Empty.
glabel SHthorntail_emptyKind2Act4
/* 1D98 */ sw     $a0, 0x0($sp)
/* 1D9C */ sw     $a1, 0x4($sp)
/* 1DA0 */ sw     $a2, 0x8($sp)
/* 1DA4 */ jr     $ra
/* 1DA8 */ nop

# Kind 3: uses bit 0x8D4.
glabel SHthorntail_setupKind3
/* 1DAC */ lui    $gp, 0x0
/* 1DB0 */ ori    $gp, $gp, 0x0
/* 1DB4 */ nop
/* 1DB8 */ addiu  $sp, $sp, -0x20
/* 1DBC */ sw     $ra, 0x1C($sp)
/* 1DC0 */ sw     $gp, 0x18($sp)
/* 1DC4 */ lbu    $t6, 0x4BA($a1)
/* 1DC8 */ lw     $t9, GOT_text($gp)
/* 1DCC */ addiu  $t8, $zero, 0x8D4
/* 1DD0 */ ori    $t7, $t6, 0x40
/* 1DD4 */ addiu  $t9, $t9, %lo(SHthorntail_initWanderKind3)
/* 1DD8 */ sb     $t7, 0x4BA($a1)
/* 1DDC */ jalr   $t9
/* 1DE0 */ sh     $t8, 0x4DC($a1)
/* 1DE4 */ lw     $gp, 0x18($sp)
/* 1DE8 */ lw     $ra, 0x1C($sp)
/* 1DEC */ addiu  $sp, $sp, 0x20
/* 1DF0 */ jr     $ra
/* 1DF4 */ nop

# initWander with its own sequence.
glabel SHthorntail_initWanderKind3
/* 1DF8 */ lui    $gp, 0x0
/* 1DFC */ ori    $gp, $gp, 0x0
/* 1E00 */ nop
/* 1E04 */ addiu  $sp, $sp, -0x20
/* 1E08 */ sw     $ra, 0x1C($sp)
/* 1E0C */ sw     $gp, 0x18($sp)
/* 1E10 */ lw     $t9, GOT_text($gp)
/* 1E14 */ sw     $a1, 0x24($sp)
/* 1E18 */ addiu  $t9, $t9, %lo(SHthorntail_initWander)
/* 1E1C */ jalr   $t9
/* 1E20 */ nop
/* 1E24 */ lw     $gp, 0x18($sp)
/* 1E28 */ lw     $a1, 0x24($sp)
/* 1E2C */ addiu  $t7, $zero, 0x1
/* 1E30 */ lw     $t6, GOT_data($gp)
/* 1E34 */ sb     $t7, 0x4C4($a1)
/* 1E38 */ addiu  $t6, $t6, %lo(data_1FC)
/* 1E3C */ sw     $t6, 0x4C0($a1)
/* 1E40 */ lw     $ra, 0x1C($sp)
/* 1E44 */ jr     $ra
/* 1E48 */ addiu  $sp, $sp, 0x20

# As kind 1, then its own function for the act (all empty).
glabel SHthorntail_updateKind3
/* 1E4C */ lui    $gp, 0x0
/* 1E50 */ ori    $gp, $gp, 0x0
/* 1E54 */ nop
/* 1E58 */ addiu  $sp, $sp, -0x20
/* 1E5C */ sw     $ra, 0x1C($sp)
/* 1E60 */ sw     $gp, 0x18($sp)
/* 1E64 */ lw     $t9, GOT_text($gp)
/* 1E68 */ sw     $a0, 0x20($sp)
/* 1E6C */ sw     $a1, 0x24($sp)
/* 1E70 */ addiu  $t9, $t9, %lo(SHthorntail_updateKind1)
/* 1E74 */ jalr   $t9
/* 1E78 */ sw     $a2, 0x28($sp)
/* 1E7C */ lw     $a1, 0x24($sp)
/* 1E80 */ addiu  $at, $zero, 0x1
/* 1E84 */ lw     $gp, 0x18($sp)
/* 1E88 */ lbu    $v0, 0x4BB($a1)
/* 1E8C */ lw     $a0, 0x20($sp)
/* 1E90 */ lw     $a2, 0x28($sp)
/* 1E94 */ beq    $v0, $at, .L1EBC
/* 1E98 */ addiu  $at, $zero, 0x2
/* 1E9C */ beq    $v0, $at, .L1ED4
/* 1EA0 */ addiu  $at, $zero, 0x3
/* 1EA4 */ beq    $v0, $at, .L1EEC
/* 1EA8 */ addiu  $at, $zero, 0x4
/* 1EAC */ beq    $v0, $at, .L1F04
/* 1EB0 */ nop
/* 1EB4 */ b      .L1F1C
/* 1EB8 */ lw     $ra, 0x1C($sp)
.L1EBC:
/* 1EBC */ lw     $t9, GOT_text($gp)
/* 1EC0 */ addiu  $t9, $t9, %lo(SHthorntail_emptyKind3Act1)
/* 1EC4 */ jalr   $t9
/* 1EC8 */ nop
/* 1ECC */ b      .L1F18
/* 1ED0 */ lw     $gp, 0x18($sp)
.L1ED4:
/* 1ED4 */ lw     $t9, GOT_text($gp)
/* 1ED8 */ addiu  $t9, $t9, %lo(SHthorntail_emptyKind3Act2)
/* 1EDC */ jalr   $t9
/* 1EE0 */ nop
/* 1EE4 */ b      .L1F18
/* 1EE8 */ lw     $gp, 0x18($sp)
.L1EEC:
/* 1EEC */ lw     $t9, GOT_text($gp)
/* 1EF0 */ addiu  $t9, $t9, %lo(SHthorntail_emptyKind3Act3)
/* 1EF4 */ jalr   $t9
/* 1EF8 */ nop
/* 1EFC */ b      .L1F18
/* 1F00 */ lw     $gp, 0x18($sp)
.L1F04:
/* 1F04 */ lw     $t9, GOT_text($gp)
/* 1F08 */ addiu  $t9, $t9, %lo(SHthorntail_emptyKind3Act)
/* 1F0C */ jalr   $t9
/* 1F10 */ nop
/* 1F14 */ lw     $gp, 0x18($sp)
.L1F18:
/* 1F18 */ lw     $ra, 0x1C($sp)
.L1F1C:
/* 1F1C */ addiu  $sp, $sp, 0x20
/* 1F20 */ jr     $ra
/* 1F24 */ nop

# Empty.
glabel SHthorntail_emptyKind3Act1
/* 1F28 */ sw     $a0, 0x0($sp)
/* 1F2C */ sw     $a1, 0x4($sp)
/* 1F30 */ sw     $a2, 0x8($sp)
/* 1F34 */ jr     $ra
/* 1F38 */ nop

# Empty.
glabel SHthorntail_emptyKind3Act2
/* 1F3C */ sw     $a0, 0x0($sp)
/* 1F40 */ sw     $a1, 0x4($sp)
/* 1F44 */ sw     $a2, 0x8($sp)
/* 1F48 */ jr     $ra
/* 1F4C */ nop

# Empty.
glabel SHthorntail_emptyKind3Act3
/* 1F50 */ sw     $a0, 0x0($sp)
/* 1F54 */ sw     $a1, 0x4($sp)
/* 1F58 */ sw     $a2, 0x8($sp)
/* 1F5C */ jr     $ra
/* 1F60 */ nop

# same code as DFlog_emptyExport20
glabel SHthorntail_emptyKind3Act
/* 1F64 */ sw     $a0, 0x0($sp)
/* 1F68 */ sw     $a1, 0x4($sp)
/* 1F6C */ sw     $a2, 0x8($sp)
/* 1F70 */ jr     $ra
/* 1F74 */ nop
/* 1F78 */ nop
/* 1F7C */ nop

dll_rodata
ro_0:
    .asciz "THORNTAIL: cannot find a node\n"
    .balign 4
    .asciz "THORNTAIL: help cannot find a node\n"
    .balign 4
    .asciz "THORNTAIL: cannot find a node\n"
    .balign 4
ro_64:
    .word 0x4F1502F9  # 2.5e+09f
jtbl_68:
    .gpword .LF30
    .gpword .L101C
    .gpword .L1060
    .gpword .L1230
    .gpword .L1230
    .gpword .L1230
    .gpword .L10B4
    .gpword .L10F0
    .gpword .L113C
    .gpword .L1158
    .gpword .L117C
    .gpword .L11B8
    .gpword .LFF8
    .gpword .L11FC
    .gpword .L11DC
ro_A4:
    .word 0x3E8F5C29  # 0.28f
ro_A8:
    .word 0x447FC000  # 1023f
ro_AC:
    .word 0x45992000  # 4900f

dll_data
data_0:
    .word 0xC1000000  # -8f
    .word 0x00000000
    .word 0xC1000000  # -8f
    .word 0x41000000  # 8f
    .word 0x00000000
    .word 0xC1000000  # -8f
    .word 0x41000000  # 8f
    .word 0x00000000
    .word 0x41000000  # 8f
    .word 0xC1000000  # -8f
    .word 0x00000000
    .word 0x41000000  # 8f
data_30:
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
data_40:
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
data_16C:
    .word 0x0007FFFF
    .word 0x0008FFFF
    .word 0x0009FFFF
    .word 0x000F0001
    .word 0x000C0000
    .word 0x000D0000
    .word 0x0010FFFF
    .word 0x0011FFFF
    .word 0x0012FFFF
    .word 0x0000FFFF
    .word 0x0004FFFF
    .word 0x0005FFFF
    .word 0x0013FFFF
    .word 0x0004FFFF
    .word 0x0003FFFF
data_1A8:
    .word 0x00000000
    .word 0x00000000
    .word 0x00000301
    .word 0x00030300
data_1B8:
    .word 0x3BC49BA6  # 0.006f
    .word 0x3B83126F  # 0.004f
    .word 0x3BC49BA6  # 0.006f
    .word 0x3BD4FDF4  # 0.0065f
    .word 0x3BE56042  # 0.007f
    .word 0x3BE56042  # 0.007f
    .word 0x3BC49BA6  # 0.006f
    .word 0x3BC49BA6  # 0.006f
    .word 0x3BC49BA6  # 0.006f
    .word 0x3BC49BA6  # 0.006f
    .word 0x3BC49BA6  # 0.006f
    .word 0x3BC49BA6  # 0.006f
    .word 0x3B449BA6  # 0.003f
    .word 0x3BC49BA6  # 0.006f
    .word 0x3BC49BA6  # 0.006f
data_1F4:
    .word 0x00000000
data_1F8:
    .word 0x01020300
data_1FC:
    .word 0x08000000
    .word 0x04050607
    .word 0xFFFFFFFF
    .word 0xFFFF0000
    .word 0xFFFFFFFF
    .word 0xFFFF0000
    .word 0xFFFFFFFF
    .word 0xFFFF0000
    .word 0xFFFFFFFF
    .word 0xFFFF0000
data_224:
    .word 0x01010101
    .word 0x00000000
    .word 0x00000000
