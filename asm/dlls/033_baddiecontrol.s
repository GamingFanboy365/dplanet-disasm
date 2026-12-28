# DLL 33 (id 0x21): baddiecontrol (shared enemy behaviour, on top of objfsa)
# text 0x2780, rodata 0x40, data 0x40, bss 0x10
.include "dll.inc"

dll_header 24, 1, 1
dll_ctor   baddiecontrol_ctor
dll_dtor   baddiecontrol_dtor
dll_export baddiecontrol_ctor  # 0
dll_export baddiecontrol_dtor  # 1
dll_export baddiecontrolBlockPassage  # 2
dll_export baddiecontrolTurnAndSpeed  # 3
dll_export baddiecontrolGetTargetAngle  # 4
dll_export baddiecontrolCheckSides  # 5
dll_export baddiecontrolReturnZeroExport6  # 6
dll_export baddiecontrolGetPlacementValue34  # 7
dll_export baddiecontrolGetAimHeight  # 8
dll_export baddiecontrolSetState  # 9
dll_export baddiecontrolStop  # 10
dll_export baddiecontrolCanRun  # 11
dll_export baddiecontrolSequenceApproach  # 12
dll_export baddiecontrolMoveTo  # 13
dll_export baddiecontrolIgnoreLockOn  # 14
dll_export baddiecontrolFree  # 15
dll_export baddiecontrolIsTargetLost  # 16
dll_export baddiecontrolFindTarget  # 17
dll_export baddiecontrolDropItem  # 18
dll_export baddiecontrolHandleHit  # 19
dll_export baddiecontrolHandleMessages  # 20
dll_export baddiecontrolSetup  # 21
dll_export baddiecontrolUpdateHeldObject  # 22
dll_export baddiecontrolGetLifePart  # 23
dll_header_end

dll_got
got_import voxWorldToCell, 0x10
got_import mathSinF, 0x14
got_import mathCosF, 0x18
got_import voxLineOfSight, 0x1C
got_import hitLinesMove, 0x20
got_import arctan2f, 0x24
got_import sqrtf, 0x28
got_import carrierFromWorld, 0x2C
got_import D_8008C958, 0x30
got_import D_8008C950, 0x34
got_import gDLL_objfsa, 0x38
got_import bitTableSet, 0x3C
got_import objSetAttack, 0x40
got_import trackFindBlock, 0x44
got_import objGetPlayer, 0x48
got_import objSetAnim, 0x4C
got_import gDLL_objcollide, 0x50
got_import objNewPlacement, 0x54
got_import objGetNearestType, 0x58
got_import objSetupObject, 0x5C
got_import gDLL_gameplay, 0x60
got_import objGetHitAt, 0x64
got_import D_80092A70, 0x68
got_import D_80092A74, 0x6C
got_import gDLL_amsfx, 0x70
got_import objSendMessage, 0x74
got_import objPopMessage, 0x78
got_func   baddiecontrolSetState, 0x7C
got_import gDLL_camcontrol, 0x80
got_import objAddObjectType, 0x84
got_import objAllocMessages, 0x88
got_import bitTableGet, 0x8C
got_import objHitsOff, 0x90
got_import objHitsOn, 0x94
got_import voxPathAlloc, 0x98
got_import mmAlloc, 0x9C
got_import bzero, 0xA0
got_import gDLL_curves, 0xA4
got_import gDLL_amseq2, 0xA8
got_import voxPathFree, 0xAC
got_import mmFree, 0xB0
got_import objFreeObject, 0xB4
dll_gp_relocs
    .word baddiecontrolCheckSides
    .word baddiecontrolGetTargetAngle
    .word baddiecontrolBlockPassage
    .word baddiecontrolTurnAndSpeed
    .word baddiecontrolSequenceApproach
    .word baddiecontrolMoveTo
    .word baddiecontrolStop
    .word baddiecontrolCanRun
    .word baddiecontrolIsTargetLost
    .word baddiecontrolFindTarget
    .word baddiecontrolSetState
    .word baddiecontrolDropItem
    .word baddiecontrolHandleHit
    .word baddiecontrolHandleMessages
    .word baddiecontrolIgnoreLockOn
    .word baddiecontrolSetup
    .word baddiecontrolFree
    .word baddiecontrolUpdateHeldObject
    .word baddiecontrolGetLifePart
dll_data_relocs
dll_got_end

dll_text

# export 0
glabel baddiecontrol_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

# export 1
glabel baddiecontrol_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# Which of the four sides of an object are free for a distance: one bit each.
# export 5
glabel baddiecontrolCheckSides
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0xF8
/* 0028 */ sdc1   $f24, 0x38($sp)
/* 002C */ sdc1   $f20, 0x28($sp)
/* 0030 */ lui    $at, 0x4120
/* 0034 */ sw     $s6, 0x5C($sp)
/* 0038 */ sw     $s1, 0x48($sp)
/* 003C */ mtc1   $at, $f24
/* 0040 */ mtc1   $a2, $f20
/* 0044 */ or     $s1, $a0, $zero
/* 0048 */ addiu  $s6, $sp, 0xD8
/* 004C */ sw     $ra, 0x6C($sp)
/* 0050 */ sw     $fp, 0x68($sp)
/* 0054 */ sw     $gp, 0x64($sp)
/* 0058 */ sw     $s7, 0x60($sp)
/* 005C */ sw     $s5, 0x58($sp)
/* 0060 */ sw     $s4, 0x54($sp)
/* 0064 */ sw     $s3, 0x50($sp)
/* 0068 */ sw     $s2, 0x4C($sp)
/* 006C */ sw     $s0, 0x44($sp)
/* 0070 */ sdc1   $f22, 0x30($sp)
/* 0074 */ sw     $a1, 0xFC($sp)
/* 0078 */ lwc1   $f4, 0xC($s1)
/* 007C */ lw     $t9, GOT_voxWorldToCell($gp)
/* 0080 */ or     $s5, $zero, $zero
/* 0084 */ swc1   $f4, 0xD8($sp)
/* 0088 */ lwc1   $f6, 0x10($s1)
/* 008C */ or     $a0, $s6, $zero
/* 0090 */ addiu  $a1, $sp, 0xE4
/* 0094 */ add.s  $f8, $f6, $f24
/* 0098 */ swc1   $f8, 0xDC($sp)
/* 009C */ lwc1   $f10, 0x14($s1)
/* 00A0 */ jalr   $t9
/* 00A4 */ swc1   $f10, 0xE0($sp)
/* 00A8 */ lw     $v1, 0x30($s1)
/* 00AC */ lw     $gp, 0x64($sp)
/* 00B0 */ or     $s3, $zero, $zero
/* 00B4 */ beqz   $v1, .LD0
/* 00B8 */ or     $s2, $zero, $zero
/* 00BC */ lh     $t6, 0x0($s1)
/* 00C0 */ lh     $t7, 0x0($v1)
/* 00C4 */ addu   $t9, $t6, $t7
/* 00C8 */ b      .LD8
/* 00CC */ sh     $t9, 0xD0($sp)
.LD0:
/* 00D0 */ lh     $t0, 0x0($s1)
/* 00D4 */ sh     $t0, 0xD0($sp)
.LD8:
/* 00D8 */ lui    $at, 0x3F80
/* 00DC */ mtc1   $at, $f22
/* 00E0 */ addiu  $fp, $sp, 0xD3
/* 00E4 */ addiu  $s7, $sp, 0x7C
/* 00E8 */ addiu  $s4, $sp, 0xEC
.LEC:
/* 00EC */ lh     $v0, 0xD0($sp)
/* 00F0 */ sll    $t1, $s2, 14
/* 00F4 */ lw     $t9, GOT_mathSinF($gp)
/* 00F8 */ addu   $s0, $v0, $t1
/* 00FC */ sll    $t2, $s0, 16
/* 0100 */ sra    $s0, $t2, 16
/* 0104 */ sll    $a0, $s0, 16
/* 0108 */ sra    $t4, $a0, 16
/* 010C */ jalr   $t9
/* 0110 */ or     $a0, $t4, $zero
/* 0114 */ mul.s  $f18, $f0, $f20
/* 0118 */ lwc1   $f16, 0xC($s1)
/* 011C */ lw     $gp, 0x64($sp)
/* 0120 */ sll    $a0, $s0, 16
/* 0124 */ sra    $t5, $a0, 16
/* 0128 */ lw     $t9, GOT_mathCosF($gp)
/* 012C */ or     $a0, $t5, $zero
/* 0130 */ sub.s  $f4, $f16, $f18
/* 0134 */ swc1   $f4, 0xD8($sp)
/* 0138 */ lwc1   $f6, 0x10($s1)
/* 013C */ add.s  $f8, $f6, $f24
/* 0140 */ jalr   $t9
/* 0144 */ swc1   $f8, 0xDC($sp)
/* 0148 */ mul.s  $f16, $f0, $f20
/* 014C */ lw     $gp, 0x64($sp)
/* 0150 */ lwc1   $f10, 0x14($s1)
/* 0154 */ or     $a0, $s6, $zero
/* 0158 */ lw     $t9, GOT_voxWorldToCell($gp)
/* 015C */ or     $a1, $s4, $zero
/* 0160 */ sub.s  $f18, $f10, $f16
/* 0164 */ jalr   $t9
/* 0168 */ swc1   $f18, 0xE0($sp)
/* 016C */ lw     $t6, 0x30($s1)
/* 0170 */ lw     $gp, 0x64($sp)
/* 0174 */ or     $a0, $s4, $zero
/* 0178 */ beqz   $t6, .L188
/* 017C */ addiu  $a1, $sp, 0xE4
/* 0180 */ b      .L1B4
/* 0184 */ addiu  $s0, $zero, 0x1
.L188:
/* 0188 */ lw     $t9, GOT_voxLineOfSight($gp)
/* 018C */ or     $a2, $zero, $zero
/* 0190 */ or     $a3, $fp, $zero
/* 0194 */ jalr   $t9
/* 0198 */ sw     $zero, 0x10($sp)
/* 019C */ lbu    $t7, 0xD3($sp)
/* 01A0 */ addiu  $at, $zero, 0x1
/* 01A4 */ lw     $gp, 0x64($sp)
/* 01A8 */ bne    $t7, $at, .L1B4
/* 01AC */ andi   $s0, $v0, 0xFF
/* 01B0 */ addiu  $s0, $zero, 0x1
.L1B4:
/* 01B4 */ beqz   $s0, .L200
/* 01B8 */ addiu  $a0, $s1, 0xC
/* 01BC */ lw     $t8, 0xFC($sp)
/* 01C0 */ sw     $s7, 0x10($sp)
/* 01C4 */ sw     $s1, 0x14($sp)
/* 01C8 */ lb     $t9, 0x25D($t8)
/* 01CC */ mfc1   $a2, $f22
/* 01D0 */ addiu  $t0, $zero, -0x1
/* 01D4 */ sw     $t9, 0x18($sp)
/* 01D8 */ lw     $t9, GOT_hitLinesMove($gp)
/* 01DC */ sw     $t0, 0x1C($sp)
/* 01E0 */ sw     $zero, 0x24($sp)
/* 01E4 */ sw     $zero, 0x20($sp)
/* 01E8 */ or     $a1, $s6, $zero
/* 01EC */ jalr   $t9
/* 01F0 */ or     $a3, $zero, $zero
/* 01F4 */ beqz   $v0, .L200
/* 01F8 */ lw     $gp, 0x64($sp)
/* 01FC */ or     $s0, $zero, $zero
.L200:
/* 0200 */ sllv   $t1, $s0, $s2
/* 0204 */ addiu  $s3, $s3, 0x1
/* 0208 */ andi   $s2, $s3, 0xFFFF
/* 020C */ or     $s5, $s5, $t1
/* 0210 */ slti   $at, $s2, 0x4
/* 0214 */ andi   $t2, $s5, 0xFF
/* 0218 */ or     $s3, $s2, $zero
/* 021C */ bnez   $at, .LEC
/* 0220 */ or     $s5, $t2, $zero
/* 0224 */ or     $v0, $t2, $zero
/* 0228 */ lw     $ra, 0x6C($sp)
/* 022C */ ldc1   $f20, 0x28($sp)
/* 0230 */ ldc1   $f22, 0x30($sp)
/* 0234 */ ldc1   $f24, 0x38($sp)
/* 0238 */ lw     $s0, 0x44($sp)
/* 023C */ lw     $s1, 0x48($sp)
/* 0240 */ lw     $s2, 0x4C($sp)
/* 0244 */ lw     $s3, 0x50($sp)
/* 0248 */ lw     $s4, 0x54($sp)
/* 024C */ lw     $s5, 0x58($sp)
/* 0250 */ lw     $s6, 0x5C($sp)
/* 0254 */ lw     $s7, 0x60($sp)
/* 0258 */ lw     $fp, 0x68($sp)
/* 025C */ jr     $ra
/* 0260 */ addiu  $sp, $sp, 0xF8

# returns 0
# export 6
glabel baddiecontrolReturnZeroExport6
/* 0264 */ sw     $a0, 0x0($sp)
/* 0268 */ sw     $a1, 0x4($sp)
/* 026C */ or     $v0, $zero, $zero
/* 0270 */ jr     $ra
/* 0274 */ nop

# Angle to the target, against the direction of the object, and distance.
# export 4
glabel baddiecontrolGetTargetAngle
/* 0278 */ lui    $gp, 0x0
/* 027C */ ori    $gp, $gp, 0x0
/* 0280 */ nop
/* 0284 */ addiu  $sp, $sp, -0x30
/* 0288 */ sw     $ra, 0x1C($sp)
/* 028C */ sw     $gp, 0x18($sp)
/* 0290 */ sw     $a2, 0x38($sp)
/* 0294 */ beqz   $a0, .L2A4
/* 0298 */ lw     $t0, 0xB8($a0)
/* 029C */ bnel   $a1, $zero, .L2C0
/* 02A0 */ lwc1   $f4, 0x18($a1)
.L2A4:
/* 02A4 */ sh     $zero, 0x0($a3)
/* 02A8 */ lw     $t6, 0x40($sp)
/* 02AC */ sh     $zero, 0x0($t6)
/* 02B0 */ lw     $t7, 0x44($sp)
/* 02B4 */ b      .L4DC
/* 02B8 */ sh     $zero, 0x0($t7)
/* 02BC */ lwc1   $f4, 0x18($a1)
.L2C0:
/* 02C0 */ lwc1   $f6, 0x18($a0)
/* 02C4 */ lw     $t9, GOT_arctan2f($gp)
/* 02C8 */ sub.s  $f8, $f4, $f6
/* 02CC */ swc1   $f8, 0x20($sp)
/* 02D0 */ lwc1   $f16, 0x1C($a0)
/* 02D4 */ lwc1   $f10, 0x1C($a1)
/* 02D8 */ lwc1   $f12, 0x20($sp)
/* 02DC */ sub.s  $f18, $f10, $f16
/* 02E0 */ neg.s  $f12, $f12
/* 02E4 */ swc1   $f18, 0x24($sp)
/* 02E8 */ lwc1   $f6, 0x20($a0)
/* 02EC */ lwc1   $f4, 0x20($a1)
/* 02F0 */ sw     $t0, 0x2C($sp)
/* 02F4 */ sw     $a3, 0x3C($sp)
/* 02F8 */ sub.s  $f8, $f4, $f6
/* 02FC */ sw     $a0, 0x30($sp)
/* 0300 */ swc1   $f8, 0x28($sp)
/* 0304 */ lwc1   $f14, 0x28($sp)
/* 0308 */ jalr   $t9
/* 030C */ neg.s  $f14, $f14
/* 0310 */ lw     $a0, 0x30($sp)
/* 0314 */ lw     $gp, 0x18($sp)
/* 0318 */ lw     $a3, 0x3C($sp)
/* 031C */ lw     $v1, 0x30($a0)
/* 0320 */ lw     $t0, 0x2C($sp)
/* 0324 */ ori    $at, $zero, 0x8001
/* 0328 */ beqz   $v1, .L34C
/* 032C */ lw     $t4, 0x40($sp)
/* 0330 */ lh     $t8, 0x0($a0)
/* 0334 */ lh     $t9, 0x0($v1)
/* 0338 */ addu   $a1, $t8, $t9
/* 033C */ sll    $t1, $a1, 16
/* 0340 */ sra    $t2, $t1, 16
/* 0344 */ b      .L350
/* 0348 */ or     $a1, $t2, $zero
.L34C:
/* 034C */ lh     $a1, 0x0($a0)
.L350:
/* 0350 */ andi   $t3, $a1, 0xFFFF
/* 0354 */ subu   $a0, $v0, $t3
/* 0358 */ slt    $at, $a0, $at
/* 035C */ bnez   $at, .L370
/* 0360 */ or     $v1, $a0, $zero
/* 0364 */ lui    $at, 0xFFFF
/* 0368 */ ori    $at, $at, 0x1
/* 036C */ addu   $v1, $a0, $at
.L370:
/* 0370 */ slti   $at, $v1, -0x8000
/* 0374 */ beqz   $at, .L380
/* 0378 */ ori    $at, $zero, 0xFFFF
/* 037C */ addu   $v1, $v1, $at
.L380:
/* 0380 */ andi   $v0, $v1, 0xFFFF
/* 0384 */ slti   $at, $v0, 0x31C4
/* 0388 */ bnez   $at, .L3A0
/* 038C */ sh     $v1, 0x0($t4)
/* 0390 */ ori    $at, $zero, 0xCE3C
/* 0394 */ slt    $at, $v0, $at
/* 0398 */ bnel   $at, $zero, .L3B8
/* 039C */ lhu    $t7, 0x3B2($t0)
.L3A0:
/* 03A0 */ lhu    $t5, 0x3B2($t0)
/* 03A4 */ addiu  $at, $zero, -0x11
/* 03A8 */ and    $t6, $t5, $at
/* 03AC */ b      .L3C0
/* 03B0 */ sh     $t6, 0x3B2($t0)
/* 03B4 */ lhu    $t7, 0x3B2($t0)
.L3B8:
/* 03B8 */ ori    $t8, $t7, 0x10
/* 03BC */ sh     $t8, 0x3B2($t0)
.L3C0:
/* 03C0 */ lbu    $t9, 0x3B($sp)
/* 03C4 */ lui    $t1, 0x1
/* 03C8 */ div    $zero, $t1, $t9
/* 03CC */ mflo   $t2
/* 03D0 */ bnez   $t9, .L3DC
/* 03D4 */ nop
/* 03D8 */ break  7
.L3DC:
/* 03DC */ addiu  $at, $zero, -0x1
/* 03E0 */ bne    $t9, $at, .L3F4
/* 03E4 */ lui    $at, 0x8000
/* 03E8 */ bne    $t1, $at, .L3F4
/* 03EC */ nop
/* 03F0 */ break  6
.L3F4:
/* 03F4 */ div    $zero, $v0, $t2
/* 03F8 */ mflo   $t3
/* 03FC */ sh     $t3, 0x0($a3)
/* 0400 */ lwc1   $f10, 0x20($sp)
/* 0404 */ lwc1   $f18, 0x24($sp)
/* 0408 */ lwc1   $f8, 0x28($sp)
/* 040C */ mul.s  $f16, $f10, $f10
/* 0410 */ lw     $t9, GOT_sqrtf($gp)
/* 0414 */ bnez   $t2, .L420
/* 0418 */ nop
/* 041C */ break  7
.L420:
/* 0420 */ addiu  $at, $zero, -0x1
/* 0424 */ bne    $t2, $at, .L438
/* 0428 */ lui    $at, 0x8000
/* 042C */ bne    $v0, $at, .L438
/* 0430 */ nop
/* 0434 */ break  6
.L438:
/* 0438 */ mul.s  $f4, $f18, $f18
/* 043C */ add.s  $f6, $f16, $f4
/* 0440 */ mul.s  $f10, $f8, $f8
/* 0444 */ jalr   $t9
/* 0448 */ add.s  $f12, $f10, $f6
/* 044C */ cfc1   $t4, $31
/* 0450 */ addiu  $t5, $zero, 0x1
/* 0454 */ ctc1   $t5, $31
/* 0458 */ lw     $gp, 0x18($sp)
/* 045C */ lw     $t6, 0x44($sp)
/* 0460 */ cvt.w.s $f18, $f0
/* 0464 */ lui    $at, 0x4F00
/* 0468 */ cfc1   $t5, $31
/* 046C */ nop
/* 0470 */ andi   $t5, $t5, 0x78
/* 0474 */ beql   $t5, $zero, .L4C4
/* 0478 */ mfc1   $t5, $f18
/* 047C */ mtc1   $at, $f18
/* 0480 */ addiu  $t5, $zero, 0x1
/* 0484 */ sub.s  $f18, $f0, $f18
/* 0488 */ ctc1   $t5, $31
/* 048C */ nop
/* 0490 */ cvt.w.s $f18, $f18
/* 0494 */ cfc1   $t5, $31
/* 0498 */ nop
/* 049C */ andi   $t5, $t5, 0x78
/* 04A0 */ bnez   $t5, .L4B8
/* 04A4 */ nop
/* 04A8 */ mfc1   $t5, $f18
/* 04AC */ lui    $at, 0x8000
/* 04B0 */ b      .L4D0
/* 04B4 */ or     $t5, $t5, $at
.L4B8:
/* 04B8 */ b      .L4D0
/* 04BC */ addiu  $t5, $zero, -0x1
/* 04C0 */ mfc1   $t5, $f18
.L4C4:
/* 04C4 */ nop
/* 04C8 */ bltz   $t5, .L4B8
/* 04CC */ nop
.L4D0:
/* 04D0 */ ctc1   $t4, $31
/* 04D4 */ sh     $t5, 0x0($t6)
/* 04D8 */ nop
.L4DC:
/* 04DC */ lw     $ra, 0x1C($sp)
/* 04E0 */ addiu  $sp, $sp, 0x30
/* 04E4 */ jr     $ra
/* 04E8 */ nop

# Keeps an object from going past a line through another.
# export 2
glabel baddiecontrolBlockPassage
/* 04EC */ lui    $gp, 0x0
/* 04F0 */ ori    $gp, $gp, 0x0
/* 04F4 */ nop
/* 04F8 */ addiu  $sp, $sp, -0x60
/* 04FC */ sw     $s1, 0x2C($sp)
/* 0500 */ sw     $s0, 0x28($sp)
/* 0504 */ lw     $s0, 0x70($sp)
/* 0508 */ or     $s1, $a0, $zero
/* 050C */ sw     $ra, 0x34($sp)
/* 0510 */ sw     $gp, 0x30($sp)
/* 0514 */ sw     $a1, 0x64($sp)
/* 0518 */ sw     $a2, 0x68($sp)
/* 051C */ sw     $a3, 0x6C($sp)
/* 0520 */ lwc1   $f4, 0x18($s0)
/* 0524 */ lwc1   $f6, 0x64($sp)
/* 0528 */ lwc1   $f8, 0x20($s0)
/* 052C */ lwc1   $f10, 0x68($sp)
/* 0530 */ sub.s  $f14, $f4, $f6
/* 0534 */ lw     $t9, GOT_sqrtf($gp)
/* 0538 */ sub.s  $f16, $f8, $f10
/* 053C */ mul.s  $f4, $f14, $f14
/* 0540 */ nop
/* 0544 */ mul.s  $f6, $f16, $f16
/* 0548 */ jalr   $t9
/* 054C */ add.s  $f12, $f4, $f6
/* 0550 */ lwc1   $f8, 0x6C($sp)
/* 0554 */ lw     $gp, 0x30($sp)
/* 0558 */ swc1   $f0, 0x40($sp)
/* 055C */ c.lt.s $f0, $f8
/* 0560 */ nop
/* 0564 */ bc1fl  .L6A8
/* 0568 */ lwc1   $f6, 0x40($sp)
/* 056C */ lw     $t9, GOT_mathSinF($gp)
/* 0570 */ lh     $a0, 0x0($s1)
/* 0574 */ jalr   $t9
/* 0578 */ nop
/* 057C */ lw     $gp, 0x30($sp)
/* 0580 */ lh     $a0, 0x0($s1)
/* 0584 */ swc1   $f0, 0x5C($sp)
/* 0588 */ lw     $t9, GOT_mathCosF($gp)
/* 058C */ jalr   $t9
/* 0590 */ nop
/* 0594 */ swc1   $f0, 0x58($sp)
/* 0598 */ lwc1   $f10, 0x20($s0)
/* 059C */ lwc1   $f2, 0x5C($sp)
/* 05A0 */ lwc1   $f4, 0x64($sp)
/* 05A4 */ lwc1   $f18, 0x18($s0)
/* 05A8 */ swc1   $f10, 0x38($sp)
/* 05AC */ sub.s  $f6, $f4, $f2
/* 05B0 */ lwc1   $f10, 0x68($sp)
/* 05B4 */ lw     $gp, 0x30($sp)
/* 05B8 */ lui    $at, 0x3F80
/* 05BC */ sub.s  $f4, $f10, $f0
/* 05C0 */ mul.s  $f8, $f6, $f2
/* 05C4 */ nop
/* 05C8 */ mul.s  $f6, $f4, $f0
/* 05CC */ lwc1   $f4, 0x38($sp)
/* 05D0 */ mul.s  $f10, $f18, $f2
/* 05D4 */ add.s  $f12, $f8, $f6
/* 05D8 */ mul.s  $f8, $f0, $f4
/* 05DC */ lwc1   $f4, 0x8C($s0)
/* 05E0 */ neg.s  $f12, $f12
/* 05E4 */ add.s  $f6, $f10, $f8
/* 05E8 */ mul.s  $f10, $f4, $f2
/* 05EC */ lwc1   $f8, 0x94($s0)
/* 05F0 */ add.s  $f16, $f6, $f12
/* 05F4 */ mul.s  $f6, $f0, $f8
/* 05F8 */ mtc1   $zero, $f8
/* 05FC */ nop
/* 0600 */ c.lt.s $f8, $f16
/* 0604 */ add.s  $f4, $f10, $f6
/* 0608 */ bc1f   .L680
/* 060C */ add.s  $f14, $f4, $f12
/* 0610 */ mtc1   $at, $f10
/* 0614 */ nop
/* 0618 */ c.le.s $f14, $f10
/* 061C */ nop
/* 0620 */ bc1fl  .L684
/* 0624 */ lui    $at, 0x3F80
/* 0628 */ mul.s  $f6, $f2, $f16
/* 062C */ lwc1   $f14, 0x1C($s0)
/* 0630 */ addiu  $t6, $s0, 0x10
/* 0634 */ addiu  $t7, $s0, 0x14
/* 0638 */ addiu  $a3, $s0, 0xC
/* 063C */ sub.s  $f4, $f18, $f6
/* 0640 */ swc1   $f4, 0x18($s0)
/* 0644 */ lwc1   $f10, 0x58($sp)
/* 0648 */ lwc1   $f8, 0x38($sp)
/* 064C */ lwc1   $f12, 0x18($s0)
/* 0650 */ mul.s  $f6, $f10, $f16
/* 0654 */ sub.s  $f4, $f8, $f6
/* 0658 */ swc1   $f4, 0x20($s0)
/* 065C */ lw     $a2, 0x20($s0)
/* 0660 */ lw     $t9, GOT_carrierFromWorld($gp)
/* 0664 */ sw     $t7, 0x14($sp)
/* 0668 */ sw     $t6, 0x10($sp)
/* 066C */ lw     $t8, 0x30($s0)
/* 0670 */ jalr   $t9
/* 0674 */ sw     $t8, 0x18($sp)
/* 0678 */ b      .L6A4
/* 067C */ lw     $gp, 0x30($sp)
.L680:
/* 0680 */ lui    $at, 0x3F80
.L684:
/* 0684 */ mtc1   $at, $f10
/* 0688 */ lwc1   $f0, 0x6C($sp)
/* 068C */ c.lt.s $f10, $f14
/* 0690 */ nop
/* 0694 */ bc1fl  .L6A8
/* 0698 */ lwc1   $f6, 0x40($sp)
/* 069C */ add.s  $f8, $f0, $f0
/* 06A0 */ swc1   $f8, 0x40($sp)
.L6A4:
/* 06A4 */ lwc1   $f6, 0x40($sp)
.L6A8:
/* 06A8 */ lwc1   $f4, 0x6C($sp)
/* 06AC */ lwc1   $f14, 0x64($sp)
/* 06B0 */ lwc1   $f16, 0x68($sp)
/* 06B4 */ c.lt.s $f6, $f4
/* 06B8 */ nop
/* 06BC */ bc1f   .L6D0
/* 06C0 */ nop
/* 06C4 */ lwc1   $f14, 0x18($s0)
/* 06C8 */ b      .L6D0
/* 06CC */ lwc1   $f16, 0x20($s0)
.L6D0:
/* 06D0 */ lh     $a0, 0x0($s1)
/* 06D4 */ swc1   $f16, 0x44($sp)
/* 06D8 */ swc1   $f14, 0x48($sp)
/* 06DC */ addiu  $a0, $a0, 0x4000
/* 06E0 */ sll    $t9, $a0, 16
/* 06E4 */ sra    $a0, $t9, 16
/* 06E8 */ lw     $t9, GOT_mathSinF($gp)
/* 06EC */ jalr   $t9
/* 06F0 */ nop
/* 06F4 */ lw     $gp, 0x30($sp)
/* 06F8 */ lh     $a0, 0x0($s1)
/* 06FC */ swc1   $f0, 0x5C($sp)
/* 0700 */ lw     $t9, GOT_mathCosF($gp)
/* 0704 */ addiu  $a0, $a0, 0x4000
/* 0708 */ sll    $t1, $a0, 16
/* 070C */ jalr   $t9
/* 0710 */ sra    $a0, $t1, 16
/* 0714 */ lwc1   $f2, 0x5C($sp)
/* 0718 */ lwc1   $f10, 0xC($s1)
/* 071C */ lwc1   $f6, 0x14($s1)
/* 0720 */ lwc1   $f14, 0x48($sp)
/* 0724 */ mul.s  $f8, $f10, $f2
/* 0728 */ lwc1   $f16, 0x44($sp)
/* 072C */ lw     $gp, 0x30($sp)
/* 0730 */ mul.s  $f4, $f6, $f0
/* 0734 */ lw     $ra, 0x34($sp)
/* 0738 */ mul.s  $f10, $f2, $f14
/* 073C */ nop
/* 0740 */ mul.s  $f6, $f0, $f16
/* 0744 */ add.s  $f12, $f8, $f4
/* 0748 */ neg.s  $f12, $f12
/* 074C */ add.s  $f8, $f10, $f6
/* 0750 */ add.s  $f0, $f8, $f12
/* 0754 */ neg.s  $f0, $f0
/* 0758 */ lw     $s0, 0x28($sp)
/* 075C */ lw     $s1, 0x2C($sp)
/* 0760 */ jr     $ra
/* 0764 */ addiu  $sp, $sp, 0x60

# Turns the object and brings its speed to the wanted one.
# export 3
glabel baddiecontrolTurnAndSpeed
/* 0768 */ lui    $gp, 0x0
/* 076C */ ori    $gp, $gp, 0x0
/* 0770 */ nop
/* 0774 */ sw     $a2, 0x8($sp)
/* 0778 */ sw     $a3, 0xC($sp)
/* 077C */ lw     $at, GOT_ro($gp)
/* 0780 */ lwc1   $f4, 0x290($a1)
/* 0784 */ lwc1   $f6, %lo(ro_0)($at)
/* 0788 */ c.lt.s $f4, $f6
/* 078C */ nop
/* 0790 */ bc1fl  .L7B0
/* 0794 */ lh     $t6, 0x32A($a1)
/* 0798 */ mtc1   $zero, $f16
/* 079C */ sh     $zero, 0x328($a1)
/* 07A0 */ sh     $zero, 0x32A($a1)
/* 07A4 */ swc1   $f16, 0x290($a1)
/* 07A8 */ swc1   $f16, 0x278($a1)
/* 07AC */ lh     $t6, 0x32A($a1)
.L7B0:
/* 07B0 */ mtc1   $zero, $f16
/* 07B4 */ lw     $v0, GOT_D_8008C958($gp)
/* 07B8 */ mtc1   $t6, $f8
/* 07BC */ swc1   $f16, 0x27C($a1)
/* 07C0 */ lwc1   $f18, 0x0($v0)
/* 07C4 */ cvt.s.w $f10, $f8
/* 07C8 */ lwc1   $f6, 0x10($sp)
/* 07CC */ lh     $t7, 0x0($a0)
/* 07D0 */ lui    $at, 0x4336
/* 07D4 */ mul.s  $f4, $f10, $f18
/* 07D8 */ mtc1   $at, $f10
/* 07DC */ div.s  $f8, $f4, $f6
/* 07E0 */ mtc1   $t7, $f4
/* 07E4 */ nop
/* 07E8 */ cvt.s.w $f6, $f4
/* 07EC */ mul.s  $f18, $f8, $f10
/* 07F0 */ add.s  $f8, $f6, $f18
/* 07F4 */ trunc.w.s $f10, $f8
/* 07F8 */ mfc1   $t9, $f10
/* 07FC */ nop
/* 0800 */ sh     $t9, 0x0($a0)
/* 0804 */ lwc1   $f2, 0x28C($a1)
/* 0808 */ lwc1   $f0, 0x290($a1)
/* 080C */ lwc1   $f12, 0x2B0($a1)
/* 0810 */ lwc1   $f14, 0x278($a1)
/* 0814 */ sub.s  $f4, $f0, $f2
/* 0818 */ lwc1   $f18, 0x0($v0)
/* 081C */ div.s  $f6, $f4, $f12
/* 0820 */ sub.s  $f4, $f0, $f14
/* 0824 */ mul.s  $f8, $f6, $f18
/* 0828 */ div.s  $f6, $f4, $f12
/* 082C */ add.s  $f10, $f2, $f8
/* 0830 */ swc1   $f10, 0x28C($a1)
/* 0834 */ lwc1   $f18, 0x0($v0)
/* 0838 */ mul.s  $f8, $f6, $f18
/* 083C */ lwc1   $f6, 0x28C($a1)
/* 0840 */ add.s  $f10, $f14, $f8
/* 0844 */ swc1   $f10, 0x278($a1)
/* 0848 */ lwc1   $f4, 0xC($sp)
/* 084C */ c.lt.s $f4, $f6
/* 0850 */ nop
/* 0854 */ bc1fl  .L864
/* 0858 */ lwc1   $f18, 0xC($sp)
/* 085C */ swc1   $f4, 0x28C($a1)
/* 0860 */ lwc1   $f18, 0xC($sp)
.L864:
/* 0864 */ lwc1   $f8, 0x278($a1)
/* 0868 */ c.lt.s $f18, $f8
/* 086C */ nop
/* 0870 */ bc1f   .L87C
/* 0874 */ nop
/* 0878 */ swc1   $f18, 0x278($a1)
.L87C:
/* 087C */ jr     $ra
/* 0880 */ nop

# number at 0x34 of the enemy's placement, or 0xD2 without one; never called
# export 7
glabel baddiecontrolGetPlacementValue34
/* 0884 */ lw     $v1, 0x4C($a0)
/* 0888 */ addiu  $v0, $zero, 0xD2
/* 088C */ beqz   $v1, .L89C
/* 0890 */ nop
/* 0894 */ jr     $ra
/* 0898 */ lhu    $v0, 0x34($v1)
.L89C:
/* 089C */ jr     $ra
/* 08A0 */ nop

# last argument of baddiecontrolSetup; the target camera uses it as a height when above 20
# export 8
glabel baddiecontrolGetAimHeight
/* 08A4 */ lw     $v0, 0xB8($a0)
/* 08A8 */ lwc1   $f0, 0x3E4($v0)
/* 08AC */ jr     $ra
/* 08B0 */ nop

# Moves the object to its start place for a sequence.
# export 12
glabel baddiecontrolSequenceApproach
/* 08B4 */ lui    $gp, 0x0
/* 08B8 */ ori    $gp, $gp, 0x0
/* 08BC */ nop
/* 08C0 */ addiu  $sp, $sp, -0x48
/* 08C4 */ sw     $s1, 0x24($sp)
/* 08C8 */ sw     $s0, 0x20($sp)
/* 08CC */ or     $s0, $a1, $zero
/* 08D0 */ or     $s1, $a2, $zero
/* 08D4 */ sw     $ra, 0x2C($sp)
/* 08D8 */ sw     $gp, 0x28($sp)
/* 08DC */ sw     $a3, 0x54($sp)
/* 08E0 */ mtc1   $zero, $f0
/* 08E4 */ sw     $zero, 0x30C($s1)
/* 08E8 */ sw     $zero, 0x310($s1)
/* 08EC */ sh     $zero, 0x324($s1)
/* 08F0 */ swc1   $f0, 0x288($s1)
/* 08F4 */ swc1   $f0, 0x284($s1)
/* 08F8 */ lb     $t6, 0x62($s0)
/* 08FC */ addiu  $v0, $zero, 0x1
/* 0900 */ beql   $v0, $t6, .L93C
/* 0904 */ sh     $zero, 0x7A($s0)
/* 0908 */ lwc1   $f4, 0xC($a0)
/* 090C */ lw     $at, GOT_ro($gp)
/* 0910 */ swc1   $f4, 0x4C($s0)
/* 0914 */ lwc1   $f6, 0x10($a0)
/* 0918 */ swc1   $f6, 0x50($s0)
/* 091C */ lwc1   $f8, 0x14($a0)
/* 0920 */ swc1   $f8, 0x54($s0)
/* 0924 */ lwc1   $f10, %lo(ro_4)($at)
/* 0928 */ lw     $at, GOT_data($gp)
/* 092C */ swc1   $f10, %lo(data_0)($at)
/* 0930 */ lw     $at, GOT_data($gp)
/* 0934 */ sb     $zero, %lo(data_4)($at)
/* 0938 */ sh     $zero, 0x7A($s0)
.L93C:
/* 093C */ sb     $v0, 0x62($s0)
/* 0940 */ lwc1   $f6, 0xC($a0)
/* 0944 */ lwc1   $f4, 0x4C($s0)
/* 0948 */ lwc1   $f10, 0x14($a0)
/* 094C */ lwc1   $f8, 0x54($s0)
/* 0950 */ sub.s  $f0, $f4, $f6
/* 0954 */ lw     $t9, GOT_sqrtf($gp)
/* 0958 */ sw     $a0, 0x48($sp)
/* 095C */ sub.s  $f2, $f8, $f10
/* 0960 */ mul.s  $f4, $f0, $f0
/* 0964 */ nop
/* 0968 */ mul.s  $f6, $f2, $f2
/* 096C */ jalr   $t9
/* 0970 */ add.s  $f12, $f4, $f6
/* 0974 */ lw     $v0, 0x2C8($s1)
/* 0978 */ lw     $gp, 0x28($sp)
/* 097C */ lw     $a0, 0x48($sp)
/* 0980 */ bnez   $v0, .L990
/* 0984 */ mov.s  $f18, $f0
/* 0988 */ b      .LC74
/* 098C */ or     $v0, $zero, $zero
.L990:
/* 0990 */ lwc1   $f8, 0xC($v0)
/* 0994 */ lwc1   $f10, 0x4C($s0)
/* 0998 */ lwc1   $f4, 0x14($v0)
/* 099C */ lwc1   $f6, 0x54($s0)
/* 09A0 */ sub.s  $f14, $f8, $f10
/* 09A4 */ lw     $t9, GOT_sqrtf($gp)
/* 09A8 */ swc1   $f18, 0x30($sp)
/* 09AC */ sub.s  $f16, $f4, $f6
/* 09B0 */ mul.s  $f8, $f14, $f14
/* 09B4 */ swc1   $f14, 0x38($sp)
/* 09B8 */ sw     $a0, 0x48($sp)
/* 09BC */ mul.s  $f10, $f16, $f16
/* 09C0 */ swc1   $f16, 0x34($sp)
/* 09C4 */ jalr   $t9
/* 09C8 */ add.s  $f12, $f8, $f10
/* 09CC */ lw     $gp, 0x28($sp)
/* 09D0 */ lwc1   $f18, 0x30($sp)
/* 09D4 */ lui    $at, 0x3E80
/* 09D8 */ lw     $t0, GOT_D_8008C958($gp)
/* 09DC */ sub.s  $f4, $f0, $f18
/* 09E0 */ mtc1   $at, $f10
/* 09E4 */ lwc1   $f6, 0x0($t0)
/* 09E8 */ lui    $at, 0x4248
/* 09EC */ lw     $a0, 0x48($sp)
/* 09F0 */ mul.s  $f8, $f4, $f6
/* 09F4 */ mtc1   $at, $f4
/* 09F8 */ lwc1   $f14, 0x38($sp)
/* 09FC */ lwc1   $f16, 0x34($sp)
/* 0A00 */ mov.s  $f12, $f0
/* 0A04 */ lui    $at, 0x4170
/* 0A08 */ mul.s  $f2, $f8, $f10
/* 0A0C */ c.lt.s $f4, $f2
/* 0A10 */ nop
/* 0A14 */ bc1fl  .LA30
/* 0A18 */ mtc1   $at, $f6
/* 0A1C */ lui    $at, 0x4248
/* 0A20 */ mtc1   $at, $f2
/* 0A24 */ b      .LA4C
/* 0A28 */ nop
/* 0A2C */ mtc1   $at, $f6
.LA30:
/* 0A30 */ lui    $at, 0x4170
/* 0A34 */ c.lt.s $f2, $f6
/* 0A38 */ nop
/* 0A3C */ bc1f   .LA4C
/* 0A40 */ nop
/* 0A44 */ mtc1   $at, $f2
/* 0A48 */ nop
.LA4C:
/* 0A4C */ lw     $at, GOT_data($gp)
/* 0A50 */ lwc1   $f8, %lo(data_0)($at)
/* 0A54 */ c.le.s $f18, $f8
/* 0A58 */ nop
/* 0A5C */ bc1fl  .LA7C
/* 0A60 */ c.le.s $f0, $f18
/* 0A64 */ lw     $t7, GOT_data($gp)
/* 0A68 */ lw     $at, GOT_data($gp)
/* 0A6C */ lb     $t7, %lo(data_4)($t7)
/* 0A70 */ addiu  $t8, $t7, 0x1
/* 0A74 */ sb     $t8, %lo(data_4)($at)
/* 0A78 */ c.le.s $f0, $f18
.LA7C:
/* 0A7C */ nop
/* 0A80 */ bc1tl  .LAA0
/* 0A84 */ lw     $t1, 0x2C8($s1)
/* 0A88 */ lw     $t9, GOT_data($gp)
/* 0A8C */ lb     $t9, %lo(data_4)($t9)
/* 0A90 */ slti   $at, $t9, 0xA
/* 0A94 */ bnel   $at, $zero, .LBA0
/* 0A98 */ div.s  $f14, $f14, $f12
/* 0A9C */ lw     $t1, 0x2C8($s1)
.LAA0:
/* 0AA0 */ lh     $v1, 0x0($a0)
/* 0AA4 */ ori    $at, $zero, 0x8001
/* 0AA8 */ lh     $t2, 0x0($t1)
/* 0AAC */ andi   $t3, $t2, 0xFFFF
/* 0AB0 */ subu   $v0, $v1, $t3
/* 0AB4 */ slt    $at, $v0, $at
/* 0AB8 */ bnez   $at, .LAC8
/* 0ABC */ lui    $at, 0xFFFF
/* 0AC0 */ ori    $at, $at, 0x1
/* 0AC4 */ addu   $v0, $v0, $at
.LAC8:
/* 0AC8 */ slti   $at, $v0, -0x8000
/* 0ACC */ beqz   $at, .LAD8
/* 0AD0 */ ori    $at, $zero, 0xFFFF
/* 0AD4 */ addu   $v0, $v0, $at
.LAD8:
/* 0AD8 */ slti   $at, $v0, 0x2001
/* 0ADC */ bnel   $at, $zero, .LAEC
/* 0AE0 */ slti   $at, $v0, -0x2000
/* 0AE4 */ addiu  $v0, $zero, 0x2000
/* 0AE8 */ slti   $at, $v0, -0x2000
.LAEC:
/* 0AEC */ beqz   $at, .LAF8
/* 0AF0 */ nop
/* 0AF4 */ addiu  $v0, $zero, -0x2000
.LAF8:
/* 0AF8 */ lw     $t4, GOT_D_8008C950($gp)
/* 0AFC */ lw     $t8, GOT_data($gp)
/* 0B00 */ lbu    $t4, 0x0($t4)
/* 0B04 */ multu  $v0, $t4
/* 0B08 */ mflo   $t5
/* 0B0C */ sra    $t6, $t5, 3
/* 0B10 */ subu   $t7, $v1, $t6
/* 0B14 */ sh     $t7, 0x0($a0)
/* 0B18 */ lb     $t8, %lo(data_4)($t8)
/* 0B1C */ lw     $t2, 0x54($sp)
/* 0B20 */ slti   $at, $t8, 0xB
/* 0B24 */ bnel   $at, $zero, .LB34
/* 0B28 */ slti   $at, $v0, 0x100
/* 0B2C */ or     $v0, $zero, $zero
/* 0B30 */ slti   $at, $v0, 0x100
.LB34:
/* 0B34 */ beqz   $at, .LB58
/* 0B38 */ slti   $at, $v0, -0xFF
/* 0B3C */ bnez   $at, .LB58
/* 0B40 */ nop
/* 0B44 */ lh     $t9, 0x64($s0)
/* 0B48 */ sb     $zero, 0x62($s0)
/* 0B4C */ addiu  $t1, $t9, -0x1
/* 0B50 */ b      .LC1C
/* 0B54 */ sh     $t1, 0x66($s0)
.LB58:
/* 0B58 */ lw     $t4, GOT_gDLL_objfsa($gp)
/* 0B5C */ lw     $t3, 0x58($sp)
/* 0B60 */ sw     $t2, 0x10($sp)
/* 0B64 */ lw     $t4, 0x0($t4)
/* 0B68 */ swc1   $f18, 0x30($sp)
/* 0B6C */ sw     $t3, 0x14($sp)
/* 0B70 */ lw     $t5, 0x0($t4)
/* 0B74 */ lwc1   $f0, 0x0($t0)
/* 0B78 */ or     $a1, $s1, $zero
/* 0B7C */ lw     $t9, 0x8($t5)  # gDLL_objfsa[1]
/* 0B80 */ mfc1   $a2, $f0
/* 0B84 */ mfc1   $a3, $f0
/* 0B88 */ jalr   $t9
/* 0B8C */ nop
/* 0B90 */ lw     $gp, 0x28($sp)
/* 0B94 */ b      .LC1C
/* 0B98 */ lwc1   $f18, 0x30($sp)
/* 0B9C */ div.s  $f14, $f14, $f12
.LBA0:
/* 0BA0 */ lw     $t8, GOT_gDLL_objfsa($gp)
/* 0BA4 */ or     $a1, $s1, $zero
/* 0BA8 */ div.s  $f16, $f16, $f12
/* 0BAC */ neg.s  $f10, $f14
/* 0BB0 */ mul.s  $f4, $f10, $f2
/* 0BB4 */ swc1   $f4, 0x288($s1)
/* 0BB8 */ mul.s  $f6, $f16, $f2
/* 0BBC */ swc1   $f6, 0x284($s1)
/* 0BC0 */ mul.s  $f10, $f18, $f14
/* 0BC4 */ lwc1   $f8, 0x4C($s0)
/* 0BC8 */ add.s  $f4, $f8, $f10
/* 0BCC */ mul.s  $f8, $f18, $f16
/* 0BD0 */ swc1   $f4, 0xC($a0)
/* 0BD4 */ lwc1   $f6, 0x54($s0)
/* 0BD8 */ add.s  $f10, $f6, $f8
/* 0BDC */ swc1   $f10, 0x14($a0)
/* 0BE0 */ lw     $t7, 0x58($sp)
/* 0BE4 */ lw     $t6, 0x54($sp)
/* 0BE8 */ lw     $t8, 0x0($t8)
/* 0BEC */ swc1   $f18, 0x30($sp)
/* 0BF0 */ sw     $t7, 0x14($sp)
/* 0BF4 */ sw     $t6, 0x10($sp)
/* 0BF8 */ lw     $t1, 0x0($t8)
/* 0BFC */ lwc1   $f0, 0x0($t0)
/* 0C00 */ lw     $t9, 0x8($t1)  # gDLL_objfsa[1]
/* 0C04 */ mfc1   $a2, $f0
/* 0C08 */ mfc1   $a3, $f0
/* 0C0C */ jalr   $t9
/* 0C10 */ nop
/* 0C14 */ lw     $gp, 0x28($sp)
/* 0C18 */ lwc1   $f18, 0x30($sp)
.LC1C:
/* 0C1C */ lw     $at, GOT_data($gp)
/* 0C20 */ swc1   $f18, %lo(data_0)($at)
/* 0C24 */ lb     $t2, 0x62($s0)
/* 0C28 */ bnel   $t2, $zero, .LC74
/* 0C2C */ addiu  $v0, $zero, 0x1
/* 0C30 */ sb     $zero, 0x3B4($s1)
/* 0C34 */ lh     $t3, 0x5E($sp)
/* 0C38 */ sw     $zero, 0x2C8($s1)
/* 0C3C */ addiu  $t4, $zero, -0x1
/* 0C40 */ sh     $t3, 0x26C($s1)
/* 0C44 */ sh     $t4, 0x7A($s0)
/* 0C48 */ lh     $t5, 0x7A($s0)
/* 0C4C */ or     $a1, $zero, $zero
/* 0C50 */ andi   $t6, $t5, 0xFFBF
/* 0C54 */ sh     $t6, 0x7A($s0)
/* 0C58 */ sb     $zero, 0x25B($s1)
/* 0C5C */ lw     $t9, GOT_bitTableSet($gp)
/* 0C60 */ lh     $a0, 0x39E($s1)
/* 0C64 */ jalr   $t9
/* 0C68 */ nop
/* 0C6C */ lw     $gp, 0x28($sp)
/* 0C70 */ addiu  $v0, $zero, 0x1
.LC74:
/* 0C74 */ lw     $ra, 0x2C($sp)
/* 0C78 */ lw     $s0, 0x20($sp)
/* 0C7C */ lw     $s1, 0x24($sp)
/* 0C80 */ jr     $ra
/* 0C84 */ addiu  $sp, $sp, 0x48

# Moves the object to a place; clears its target when there.
# export 13
glabel baddiecontrolMoveTo
/* 0C88 */ lui    $gp, 0x0
/* 0C8C */ ori    $gp, $gp, 0x0
/* 0C90 */ nop
/* 0C94 */ addiu  $sp, $sp, -0x30
/* 0C98 */ sw     $s0, 0x1C($sp)
/* 0C9C */ or     $s0, $a1, $zero
/* 0CA0 */ sw     $ra, 0x24($sp)
/* 0CA4 */ sw     $gp, 0x20($sp)
/* 0CA8 */ sw     $a2, 0x38($sp)
/* 0CAC */ sw     $a3, 0x3C($sp)
/* 0CB0 */ lbu    $t6, 0x371($s0)
/* 0CB4 */ or     $v0, $zero, $zero
/* 0CB8 */ beqz   $t6, .LE1C
/* 0CBC */ nop
/* 0CC0 */ mtc1   $zero, $f0
/* 0CC4 */ sw     $zero, 0x30C($s0)
/* 0CC8 */ sw     $zero, 0x310($s0)
/* 0CCC */ sh     $zero, 0x324($s0)
/* 0CD0 */ swc1   $f0, 0x288($s0)
/* 0CD4 */ swc1   $f0, 0x284($s0)
/* 0CD8 */ lw     $t8, 0x4C($sp)
/* 0CDC */ addiu  $t7, $zero, 0x1
/* 0CE0 */ sw     $t7, 0x0($t8)
/* 0CE4 */ lw     $t9, 0x44($sp)
/* 0CE8 */ lwc1   $f6, 0xC($a0)
/* 0CEC */ lw     $t0, 0x48($sp)
/* 0CF0 */ lwc1   $f4, 0x0($t9)
/* 0CF4 */ lwc1   $f10, 0x14($a0)
/* 0CF8 */ lwc1   $f8, 0x0($t0)
/* 0CFC */ sub.s  $f2, $f4, $f6
/* 0D00 */ lw     $t9, GOT_sqrtf($gp)
/* 0D04 */ sw     $a0, 0x30($sp)
/* 0D08 */ sub.s  $f14, $f8, $f10
/* 0D0C */ mul.s  $f18, $f2, $f2
/* 0D10 */ swc1   $f2, 0x2C($sp)
/* 0D14 */ mul.s  $f4, $f14, $f14
/* 0D18 */ swc1   $f14, 0x28($sp)
/* 0D1C */ jalr   $t9
/* 0D20 */ add.s  $f12, $f18, $f4
/* 0D24 */ lui    $at, 0x4120
/* 0D28 */ mtc1   $at, $f6
/* 0D2C */ lw     $gp, 0x20($sp)
/* 0D30 */ lw     $a0, 0x30($sp)
/* 0D34 */ c.lt.s $f0, $f6
/* 0D38 */ lwc1   $f2, 0x2C($sp)
/* 0D3C */ lwc1   $f14, 0x28($sp)
/* 0D40 */ mov.s  $f12, $f0
/* 0D44 */ bc1f   .LD54
/* 0D48 */ lw     $t1, 0x4C($sp)
/* 0D4C */ b      .LDD8
/* 0D50 */ sw     $zero, 0x0($t1)
.LD54:
/* 0D54 */ div.s  $f2, $f2, $f12
/* 0D58 */ lui    $at, 0x4248
/* 0D5C */ mtc1   $at, $f16
/* 0D60 */ lw     $t4, GOT_gDLL_objfsa($gp)
/* 0D64 */ lw     $at, GOT_D_8008C958($gp)
/* 0D68 */ or     $a1, $s0, $zero
/* 0D6C */ div.s  $f14, $f14, $f12
/* 0D70 */ neg.s  $f8, $f2
/* 0D74 */ mul.s  $f10, $f8, $f16
/* 0D78 */ swc1   $f10, 0x288($s0)
/* 0D7C */ mul.s  $f18, $f14, $f16
/* 0D80 */ swc1   $f18, 0x284($s0)
/* 0D84 */ mul.s  $f6, $f12, $f2
/* 0D88 */ lwc1   $f4, 0xC($a0)
/* 0D8C */ lwc1   $f10, 0x14($a0)
/* 0D90 */ mul.s  $f18, $f12, $f14
/* 0D94 */ add.s  $f8, $f4, $f6
/* 0D98 */ add.s  $f4, $f10, $f18
/* 0D9C */ swc1   $f8, 0xC($a0)
/* 0DA0 */ swc1   $f4, 0x14($a0)
/* 0DA4 */ lw     $t3, 0x3C($sp)
/* 0DA8 */ lw     $t2, 0x38($sp)
/* 0DAC */ lw     $t4, 0x0($t4)
/* 0DB0 */ sw     $t3, 0x14($sp)
/* 0DB4 */ sw     $t2, 0x10($sp)
/* 0DB8 */ lw     $t5, 0x0($t4)
/* 0DBC */ lwc1   $f0, 0x0($at)
/* 0DC0 */ lw     $t9, 0x8($t5)  # gDLL_objfsa[1]
/* 0DC4 */ mfc1   $a2, $f0
/* 0DC8 */ mfc1   $a3, $f0
/* 0DCC */ jalr   $t9
/* 0DD0 */ nop
/* 0DD4 */ lw     $gp, 0x20($sp)
.LDD8:
/* 0DD8 */ lw     $t6, 0x4C($sp)
/* 0DDC */ lw     $t7, 0x0($t6)
/* 0DE0 */ bnez   $t7, .LE14
/* 0DE4 */ nop
/* 0DE8 */ sb     $zero, 0x3B4($s0)
/* 0DEC */ lh     $t8, 0x42($sp)
/* 0DF0 */ sw     $zero, 0x2C8($s0)
/* 0DF4 */ sb     $zero, 0x25B($s0)
/* 0DF8 */ sh     $t8, 0x26C($s0)
/* 0DFC */ lw     $t9, GOT_bitTableSet($gp)
/* 0E00 */ lh     $a0, 0x39E($s0)
/* 0E04 */ or     $a1, $zero, $zero
/* 0E08 */ jalr   $t9
/* 0E0C */ nop
/* 0E10 */ lw     $gp, 0x20($sp)
.LE14:
/* 0E14 */ b      .LE1C
/* 0E18 */ addiu  $v0, $zero, 0x1
.LE1C:
/* 0E1C */ lw     $ra, 0x24($sp)
/* 0E20 */ lw     $s0, 0x1C($sp)
/* 0E24 */ addiu  $sp, $sp, 0x30
/* 0E28 */ jr     $ra
/* 0E2C */ nop

# Clears stick, speeds and attack.
# export 10
glabel baddiecontrolStop
/* 0E30 */ lui    $gp, 0x0
/* 0E34 */ ori    $gp, $gp, 0x0
/* 0E38 */ nop
/* 0E3C */ addiu  $sp, $sp, -0x20
/* 0E40 */ sw     $s0, 0x14($sp)
/* 0E44 */ or     $s0, $a1, $zero
/* 0E48 */ sw     $ra, 0x1C($sp)
/* 0E4C */ sw     $gp, 0x18($sp)
/* 0E50 */ sw     $a2, 0x28($sp)
/* 0E54 */ sw     $a3, 0x2C($sp)
/* 0E58 */ lw     $t6, 0x0($s0)
/* 0E5C */ sh     $zero, 0x324($s0)
/* 0E60 */ ori    $t7, $t6, 0x8000
/* 0E64 */ sw     $t7, 0x0($s0)
/* 0E68 */ lw     $t8, 0x54($a0)
/* 0E6C */ beql   $t8, $zero, .LE90
/* 0E70 */ lb     $t9, 0x2F($sp)
/* 0E74 */ lw     $t9, GOT_objSetAttack($gp)
/* 0E78 */ or     $a1, $zero, $zero
/* 0E7C */ or     $a2, $zero, $zero
/* 0E80 */ jalr   $t9
/* 0E84 */ addiu  $a3, $zero, -0x1
/* 0E88 */ lw     $gp, 0x18($sp)
/* 0E8C */ lb     $t9, 0x2F($sp)
.LE90:
/* 0E90 */ addiu  $at, $zero, -0x1
/* 0E94 */ mtc1   $zero, $f0
/* 0E98 */ beql   $t9, $at, .LEA8
/* 0E9C */ lwc1   $f4, 0x28($sp)
/* 0EA0 */ sb     $t9, 0x25B($s0)
/* 0EA4 */ lwc1   $f4, 0x28($sp)
.LEA8:
/* 0EA8 */ swc1   $f0, 0x288($s0)
/* 0EAC */ swc1   $f0, 0x284($s0)
/* 0EB0 */ sw     $zero, 0x310($s0)
/* 0EB4 */ sw     $zero, 0x30C($s0)
/* 0EB8 */ swc1   $f4, 0x29C($s0)
/* 0EBC */ lw     $ra, 0x1C($sp)
/* 0EC0 */ lw     $s0, 0x14($sp)
/* 0EC4 */ addiu  $sp, $sp, 0x20
/* 0EC8 */ jr     $ra
/* 0ECC */ nop

# Has it life left, and is there a track block below it?
# export 11
glabel baddiecontrolCanRun
/* 0ED0 */ lui    $gp, 0x0
/* 0ED4 */ ori    $gp, $gp, 0x0
/* 0ED8 */ nop
/* 0EDC */ addiu  $sp, $sp, -0x20
/* 0EE0 */ sw     $a2, 0x28($sp)
/* 0EE4 */ andi   $t6, $a2, 0xFF
/* 0EE8 */ or     $a2, $t6, $zero
/* 0EEC */ sw     $ra, 0x1C($sp)
/* 0EF0 */ sw     $gp, 0x18($sp)
/* 0EF4 */ beql   $a2, $zero, .LF20
/* 0EF8 */ lw     $t9, 0x30($a0)
/* 0EFC */ lb     $t7, 0x348($a1)
/* 0F00 */ bgtzl  $t7, .LF20
/* 0F04 */ lw     $t9, 0x30($a0)
/* 0F08 */ lbu    $t8, 0x36($a0)
/* 0F0C */ bnel   $t8, $zero, .LF20
/* 0F10 */ lw     $t9, 0x30($a0)
/* 0F14 */ b      .LF50
/* 0F18 */ or     $v0, $zero, $zero
/* 0F1C */ lw     $t9, 0x30($a0)
.LF20:
/* 0F20 */ bnel   $t9, $zero, .LF50
/* 0F24 */ addiu  $v0, $zero, 0x1
/* 0F28 */ lw     $t9, GOT_trackFindBlock($gp)
/* 0F2C */ lwc1   $f12, 0xC($a0)
/* 0F30 */ lwc1   $f14, 0x10($a0)
/* 0F34 */ jalr   $t9
/* 0F38 */ lw     $a2, 0x14($a0)
/* 0F3C */ bgez   $v0, .LF4C
/* 0F40 */ lw     $gp, 0x18($sp)
/* 0F44 */ b      .LF50
/* 0F48 */ or     $v0, $zero, $zero
.LF4C:
/* 0F4C */ addiu  $v0, $zero, 0x1
.LF50:
/* 0F50 */ lw     $ra, 0x1C($sp)
/* 0F54 */ addiu  $sp, $sp, 0x20
/* 0F58 */ jr     $ra
/* 0F5C */ nop

# Is the target out of range, hidden, dead or behind a wall?
# export 16
glabel baddiecontrolIsTargetLost
/* 0F60 */ lui    $gp, 0x0
/* 0F64 */ ori    $gp, $gp, 0x0
/* 0F68 */ nop
/* 0F6C */ addiu  $sp, $sp, -0xA0
/* 0F70 */ sw     $ra, 0x34($sp)
/* 0F74 */ sw     $gp, 0x30($sp)
/* 0F78 */ sw     $s0, 0x2C($sp)
/* 0F7C */ sw     $a0, 0xA0($sp)
/* 0F80 */ sw     $a2, 0xA8($sp)
/* 0F84 */ sw     $a3, 0xAC($sp)
/* 0F88 */ lw     $t9, GOT_objGetPlayer($gp)
/* 0F8C */ sw     $a1, 0xA4($sp)
/* 0F90 */ jalr   $t9
/* 0F94 */ nop
/* 0F98 */ lw     $a1, 0xA4($sp)
/* 0F9C */ lw     $gp, 0x30($sp)
/* 0FA0 */ or     $s0, $v0, $zero
/* 0FA4 */ lb     $t6, 0x33A($a1)
/* 0FA8 */ or     $v1, $zero, $zero
/* 0FAC */ beql   $t6, $zero, .L10E0
/* 0FB0 */ or     $v0, $v1, $zero
/* 0FB4 */ lw     $t7, 0x2C8($a1)
/* 0FB8 */ bnel   $v0, $t7, .L10DC
/* 0FBC */ addiu  $v1, $zero, 0x1
/* 0FC0 */ lb     $t8, 0x348($a1)
/* 0FC4 */ lwc1   $f4, 0xA8($sp)
/* 0FC8 */ beql   $t8, $zero, .L10DC
/* 0FCC */ addiu  $v1, $zero, 0x1
/* 0FD0 */ lwc1   $f6, 0x2B8($a1)
/* 0FD4 */ lw     $t9, 0xAC($sp)
/* 0FD8 */ c.lt.s $f4, $f6
/* 0FDC */ nop
/* 0FE0 */ bc1fl  .LFFC
/* 0FE4 */ sw     $v1, 0x38($sp)
/* 0FE8 */ beql   $t9, $zero, .LFFC
/* 0FEC */ sw     $v1, 0x38($sp)
/* 0FF0 */ b      .L10DC
/* 0FF4 */ addiu  $v1, $zero, 0x1
/* 0FF8 */ sw     $v1, 0x38($sp)
.LFFC:
/* 0FFC */ lw     $t0, 0x68($s0)
/* 1000 */ or     $a0, $s0, $zero
/* 1004 */ addiu  $a1, $zero, 0x1
/* 1008 */ lw     $t1, 0x0($t0)
/* 100C */ lw     $t9, 0x10C($t1)
/* 1010 */ jalr   $t9
/* 1014 */ nop
/* 1018 */ lw     $gp, 0x30($sp)
/* 101C */ bnez   $v0, .L102C
/* 1020 */ lw     $v1, 0x38($sp)
/* 1024 */ b      .L10DC
/* 1028 */ addiu  $v1, $zero, 0x1
.L102C:
/* 102C */ sw     $v1, 0x38($sp)
/* 1030 */ lw     $t2, 0x68($s0)
/* 1034 */ or     $a0, $s0, $zero
/* 1038 */ lw     $t3, 0x0($t2)
/* 103C */ lw     $t9, 0x6C($t3)
/* 1040 */ jalr   $t9
/* 1044 */ nop
/* 1048 */ lw     $gp, 0x30($sp)
/* 104C */ bgtz   $v0, .L105C
/* 1050 */ lw     $v1, 0x38($sp)
/* 1054 */ b      .L10DC
/* 1058 */ addiu  $v1, $zero, 0x1
.L105C:
/* 105C */ lwc1   $f8, 0xC($s0)
/* 1060 */ lui    $at, 0x4120
/* 1064 */ mtc1   $at, $f16
/* 1068 */ swc1   $f8, 0x3C($sp)
/* 106C */ lwc1   $f10, 0x10($s0)
/* 1070 */ lw     $v0, 0xA0($sp)
/* 1074 */ lw     $t9, GOT_hitLinesMove($gp)
/* 1078 */ add.s  $f18, $f10, $f16
/* 107C */ addiu  $t4, $sp, 0x48
/* 1080 */ addiu  $t5, $zero, 0x4
/* 1084 */ addiu  $t6, $zero, -0x1
/* 1088 */ swc1   $f18, 0x40($sp)
/* 108C */ lwc1   $f4, 0x14($s0)
/* 1090 */ sw     $v1, 0x38($sp)
/* 1094 */ sw     $zero, 0x24($sp)
/* 1098 */ sw     $zero, 0x20($sp)
/* 109C */ sw     $t6, 0x1C($sp)
/* 10A0 */ sw     $t5, 0x18($sp)
/* 10A4 */ sw     $t4, 0x10($sp)
/* 10A8 */ addiu  $a1, $sp, 0x3C
/* 10AC */ lui    $a2, 0x3F80
/* 10B0 */ or     $a3, $zero, $zero
/* 10B4 */ sw     $v0, 0x14($sp)
/* 10B8 */ addiu  $a0, $v0, 0xC
/* 10BC */ jalr   $t9
/* 10C0 */ swc1   $f4, 0x44($sp)
/* 10C4 */ lw     $gp, 0x30($sp)
/* 10C8 */ beqz   $v0, .L10DC
/* 10CC */ lw     $v1, 0x38($sp)
/* 10D0 */ b      .L10DC
/* 10D4 */ addiu  $v1, $zero, 0x1
/* 10D8 */ addiu  $v1, $zero, 0x1
.L10DC:
/* 10DC */ or     $v0, $v1, $zero
.L10E0:
/* 10E0 */ lw     $ra, 0x34($sp)
/* 10E4 */ lw     $s0, 0x2C($sp)
/* 10E8 */ addiu  $sp, $sp, 0xA0
/* 10EC */ jr     $ra
/* 10F0 */ nop

# Player if near, in front or loud, and visible.
# export 17
glabel baddiecontrolFindTarget
/* 10F4 */ lui    $gp, 0x0
/* 10F8 */ ori    $gp, $gp, 0x0
/* 10FC */ nop
/* 1100 */ addiu  $sp, $sp, -0x108
/* 1104 */ sw     $s1, 0x38($sp)
/* 1108 */ or     $s1, $a0, $zero
/* 110C */ sw     $ra, 0x5C($sp)
/* 1110 */ sw     $fp, 0x58($sp)
/* 1114 */ sw     $gp, 0x54($sp)
/* 1118 */ sw     $s7, 0x50($sp)
/* 111C */ sw     $s6, 0x4C($sp)
/* 1120 */ sw     $s5, 0x48($sp)
/* 1124 */ sw     $s4, 0x44($sp)
/* 1128 */ sw     $s3, 0x40($sp)
/* 112C */ sw     $s2, 0x3C($sp)
/* 1130 */ sw     $s0, 0x34($sp)
/* 1134 */ sdc1   $f20, 0x28($sp)
/* 1138 */ sw     $a1, 0x10C($sp)
/* 113C */ sw     $a2, 0x110($sp)
/* 1140 */ sw     $a3, 0x114($sp)
/* 1144 */ lw     $t9, GOT_objGetPlayer($gp)
/* 1148 */ or     $s2, $zero, $zero
/* 114C */ jalr   $t9
/* 1150 */ nop
/* 1154 */ lw     $gp, 0x54($sp)
/* 1158 */ sw     $zero, 0xFC($sp)
/* 115C */ or     $s4, $zero, $zero
/* 1160 */ or     $s0, $v0, $zero
/* 1164 */ sw     $v0, 0xF8($sp)
/* 1168 */ beqz   $v0, .L1454
/* 116C */ sw     $v0, 0x104($sp)
/* 1170 */ lui    $at, 0x4120
/* 1174 */ lui    $s6, 0xFFFF
/* 1178 */ mtc1   $at, $f20
/* 117C */ ori    $s6, $s6, 0x1
/* 1180 */ addiu  $fp, $sp, 0xC8
/* 1184 */ ori    $s7, $zero, 0xFFFF
/* 1188 */ ori    $s5, $zero, 0x8001
/* 118C */ addiu  $s3, $sp, 0xBC
/* 1190 */ lwc1   $f4, 0x18($s0)
.L1194:
/* 1194 */ lwc1   $f6, 0x18($s1)
/* 1198 */ lw     $t9, GOT_sqrtf($gp)
/* 119C */ sub.s  $f8, $f4, $f6
/* 11A0 */ swc1   $f8, 0xE0($sp)
/* 11A4 */ lwc1   $f16, 0x1C($s1)
/* 11A8 */ lwc1   $f10, 0x1C($s0)
/* 11AC */ sub.s  $f18, $f10, $f16
/* 11B0 */ lwc1   $f10, 0xE0($sp)
/* 11B4 */ swc1   $f18, 0xE4($sp)
/* 11B8 */ lwc1   $f6, 0x20($s1)
/* 11BC */ lwc1   $f4, 0x20($s0)
/* 11C0 */ mul.s  $f16, $f10, $f10
/* 11C4 */ lwc1   $f18, 0xE4($sp)
/* 11C8 */ sub.s  $f8, $f4, $f6
/* 11CC */ mul.s  $f4, $f18, $f18
/* 11D0 */ swc1   $f8, 0xE8($sp)
/* 11D4 */ lwc1   $f8, 0xE8($sp)
/* 11D8 */ mul.s  $f10, $f8, $f8
/* 11DC */ add.s  $f6, $f16, $f4
/* 11E0 */ jalr   $t9
/* 11E4 */ add.s  $f12, $f10, $f6
/* 11E8 */ lwc1   $f18, 0x110($sp)
/* 11EC */ lw     $gp, 0x54($sp)
/* 11F0 */ lw     $t6, 0x10C($sp)
/* 11F4 */ c.lt.s $f0, $f18
/* 11F8 */ nop
/* 11FC */ bc1fl  .L1430
/* 1200 */ addiu  $s4, $s4, 0x1
/* 1204 */ lb     $t7, 0x348($t6)
/* 1208 */ beql   $t7, $zero, .L1430
/* 120C */ addiu  $s4, $s4, 0x1
/* 1210 */ lw     $t8, 0x68($s0)
/* 1214 */ or     $a0, $s0, $zero
/* 1218 */ lw     $t9, 0x0($t8)
/* 121C */ lw     $t9, 0xE4($t9)
/* 1220 */ jalr   $t9
/* 1224 */ nop
/* 1228 */ lui    $at, 0x3F00
/* 122C */ mtc1   $at, $f16
/* 1230 */ lw     $gp, 0x54($sp)
/* 1234 */ lwc1   $f12, 0xE0($sp)
/* 1238 */ c.lt.s $f16, $f0
/* 123C */ nop
/* 1240 */ bc1f   .L124C
/* 1244 */ nop
/* 1248 */ addiu  $s2, $zero, 0x1
.L124C:
/* 124C */ lw     $t9, GOT_arctan2f($gp)
/* 1250 */ lwc1   $f14, 0xE8($sp)
/* 1254 */ neg.s  $f12, $f12
/* 1258 */ jalr   $t9
/* 125C */ neg.s  $f14, $f14
/* 1260 */ lw     $a0, 0x30($s1)
/* 1264 */ lw     $gp, 0x54($sp)
/* 1268 */ beql   $a0, $zero, .L12AC
/* 126C */ lh     $t4, 0x0($s1)
/* 1270 */ lh     $t0, 0x0($s1)
/* 1274 */ lh     $t1, 0x0($a0)
/* 1278 */ addu   $t2, $t0, $t1
/* 127C */ andi   $t3, $t2, 0xFFFF
/* 1280 */ subu   $v1, $v0, $t3
/* 1284 */ slt    $at, $v1, $s5
/* 1288 */ bnel   $at, $zero, .L1298
/* 128C */ slti   $at, $v1, -0x8000
/* 1290 */ addu   $v1, $v1, $s6
/* 1294 */ slti   $at, $v1, -0x8000
.L1298:
/* 1298 */ beql   $at, $zero, .L12D8
/* 129C */ lw     $v0, 0x114($sp)
/* 12A0 */ b      .L12D4
/* 12A4 */ addu   $v1, $v1, $s7
/* 12A8 */ lh     $t4, 0x0($s1)
.L12AC:
/* 12AC */ andi   $t5, $t4, 0xFFFF
/* 12B0 */ subu   $v1, $v0, $t5
/* 12B4 */ slt    $at, $v1, $s5
/* 12B8 */ bnel   $at, $zero, .L12C8
/* 12BC */ slti   $at, $v1, -0x8000
/* 12C0 */ addu   $v1, $v1, $s6
/* 12C4 */ slti   $at, $v1, -0x8000
.L12C8:
/* 12C8 */ beql   $at, $zero, .L12D8
/* 12CC */ lw     $v0, 0x114($sp)
/* 12D0 */ addu   $v1, $v1, $s7
.L12D4:
/* 12D4 */ lw     $v0, 0x114($sp)
.L12D8:
/* 12D8 */ slt    $at, $v1, $v0
/* 12DC */ beqz   $at, .L12F4
/* 12E0 */ negu   $t6, $v0
/* 12E4 */ slt    $at, $t6, $v1
/* 12E8 */ beql   $at, $zero, .L12F8
/* 12EC */ lw     $t7, 0x68($s0)
/* 12F0 */ addiu  $s2, $zero, 0x1
.L12F4:
/* 12F4 */ lw     $t7, 0x68($s0)
.L12F8:
/* 12F8 */ or     $a0, $s0, $zero
/* 12FC */ addiu  $a1, $zero, 0x1
/* 1300 */ lw     $t8, 0x0($t7)
/* 1304 */ lw     $t9, 0x10C($t8)
/* 1308 */ jalr   $t9
/* 130C */ nop
/* 1310 */ bnez   $v0, .L131C
/* 1314 */ lw     $gp, 0x54($sp)
/* 1318 */ or     $s2, $zero, $zero
.L131C:
/* 131C */ lw     $t0, 0x68($s0)
/* 1320 */ or     $a0, $s0, $zero
/* 1324 */ lw     $t1, 0x0($t0)
/* 1328 */ lw     $t9, 0x6C($t1)
/* 132C */ jalr   $t9
/* 1330 */ nop
/* 1334 */ bgtz   $v0, .L1344
/* 1338 */ lw     $gp, 0x54($sp)
/* 133C */ b      .L142C
/* 1340 */ or     $s2, $zero, $zero
.L1344:
/* 1344 */ lwc1   $f4, 0xC($s1)
/* 1348 */ lw     $t9, GOT_voxWorldToCell($gp)
/* 134C */ or     $a0, $s3, $zero
/* 1350 */ swc1   $f4, 0xBC($sp)
/* 1354 */ lwc1   $f8, 0x10($s1)
/* 1358 */ or     $a1, $fp, $zero
/* 135C */ add.s  $f10, $f8, $f20
/* 1360 */ swc1   $f10, 0xC0($sp)
/* 1364 */ lwc1   $f6, 0x14($s1)
/* 1368 */ jalr   $t9
/* 136C */ swc1   $f6, 0xC4($sp)
/* 1370 */ lwc1   $f18, 0xC($s0)
/* 1374 */ lw     $gp, 0x54($sp)
/* 1378 */ or     $a0, $s3, $zero
/* 137C */ swc1   $f18, 0xBC($sp)
/* 1380 */ lwc1   $f16, 0x10($s0)
/* 1384 */ lw     $t9, GOT_voxWorldToCell($gp)
/* 1388 */ addiu  $a1, $sp, 0xD0
/* 138C */ add.s  $f4, $f16, $f20
/* 1390 */ swc1   $f4, 0xC0($sp)
/* 1394 */ lwc1   $f8, 0x14($s0)
/* 1398 */ jalr   $t9
/* 139C */ swc1   $f8, 0xC4($sp)
/* 13A0 */ lw     $gp, 0x54($sp)
/* 13A4 */ addiu  $a0, $sp, 0xD0
/* 13A8 */ or     $a1, $fp, $zero
/* 13AC */ lw     $t9, GOT_voxLineOfSight($gp)
/* 13B0 */ or     $a2, $zero, $zero
/* 13B4 */ addiu  $a3, $sp, 0x66
/* 13B8 */ jalr   $t9
/* 13BC */ sw     $zero, 0x10($sp)
/* 13C0 */ lbu    $t2, 0x66($sp)
/* 13C4 */ addiu  $at, $zero, 0x1
/* 13C8 */ lw     $gp, 0x54($sp)
/* 13CC */ beq    $t2, $at, .L13DC
/* 13D0 */ andi   $t3, $v0, 0xFF
/* 13D4 */ beql   $t3, $zero, .L142C
/* 13D8 */ or     $s2, $zero, $zero
.L13DC:
/* 13DC */ lw     $t9, GOT_hitLinesMove($gp)
/* 13E0 */ addiu  $t4, $sp, 0x68
/* 13E4 */ addiu  $t5, $zero, 0x4
/* 13E8 */ addiu  $t6, $zero, -0x1
/* 13EC */ sw     $t6, 0x1C($sp)
/* 13F0 */ sw     $t5, 0x18($sp)
/* 13F4 */ sw     $t4, 0x10($sp)
/* 13F8 */ addiu  $a0, $s1, 0xC
/* 13FC */ or     $a1, $s3, $zero
/* 1400 */ lui    $a2, 0x3F80
/* 1404 */ or     $a3, $zero, $zero
/* 1408 */ sw     $s1, 0x14($sp)
/* 140C */ sw     $zero, 0x20($sp)
/* 1410 */ jalr   $t9
/* 1414 */ sw     $zero, 0x24($sp)
/* 1418 */ beqz   $v0, .L142C
/* 141C */ lw     $gp, 0x54($sp)
/* 1420 */ b      .L142C
/* 1424 */ or     $s2, $zero, $zero
/* 1428 */ or     $s2, $zero, $zero
.L142C:
/* 142C */ addiu  $s4, $s4, 0x1
.L1430:
/* 1430 */ bnez   $s2, .L1454
/* 1434 */ sw     $s0, 0x104($sp)
/* 1438 */ sll    $t7, $s4, 2
/* 143C */ addiu  $t8, $sp, 0xF8
/* 1440 */ addu   $t0, $t7, $t8
/* 1444 */ lw     $s0, 0x0($t0)
/* 1448 */ bnel   $s0, $zero, .L1194
/* 144C */ lwc1   $f4, 0x18($s0)
/* 1450 */ sw     $s0, 0x104($sp)
.L1454:
/* 1454 */ lw     $v0, 0x104($sp)
/* 1458 */ lw     $ra, 0x5C($sp)
/* 145C */ ldc1   $f20, 0x28($sp)
/* 1460 */ lw     $s0, 0x34($sp)
/* 1464 */ lw     $s1, 0x38($sp)
/* 1468 */ lw     $s2, 0x3C($sp)
/* 146C */ lw     $s3, 0x40($sp)
/* 1470 */ lw     $s4, 0x44($sp)
/* 1474 */ lw     $s5, 0x48($sp)
/* 1478 */ lw     $s6, 0x4C($sp)
/* 147C */ lw     $s7, 0x50($sp)
/* 1480 */ lw     $fp, 0x58($sp)
/* 1484 */ jr     $ra
/* 1488 */ addiu  $sp, $sp, 0x108

# Sets state, target mode, animation and events together.
# export 9
glabel baddiecontrolSetState
/* 148C */ lui    $gp, 0x0
/* 1490 */ ori    $gp, $gp, 0x0
/* 1494 */ nop
/* 1498 */ addiu  $sp, $sp, -0x20
/* 149C */ sw     $s0, 0x14($sp)
/* 14A0 */ or     $s0, $a1, $zero
/* 14A4 */ sw     $ra, 0x1C($sp)
/* 14A8 */ sw     $gp, 0x18($sp)
/* 14AC */ sw     $a0, 0x20($sp)
/* 14B0 */ sw     $a3, 0x2C($sp)
/* 14B4 */ beqz   $a2, .L14D0
/* 14B8 */ addiu  $t6, $zero, 0x4
/* 14BC */ addiu  $t7, $zero, 0x14
/* 14C0 */ sb     $zero, 0x24($a2)
/* 14C4 */ sb     $zero, 0x25($a2)
/* 14C8 */ sb     $t6, 0x26($a2)
/* 14CC */ sb     $t7, 0x27($a2)
.L14D0:
/* 14D0 */ lh     $v0, 0x36($sp)
/* 14D4 */ addiu  $at, $zero, -0x1
/* 14D8 */ addiu  $t8, $zero, 0x1
/* 14DC */ beql   $v0, $at, .L14F0
/* 14E0 */ lh     $a2, 0x3A($sp)
/* 14E4 */ sh     $v0, 0x268($s0)
/* 14E8 */ sb     $t8, 0x273($s0)
/* 14EC */ lh     $a2, 0x3A($sp)
.L14F0:
/* 14F0 */ addiu  $at, $zero, -0x1
/* 14F4 */ beql   $a2, $at, .L1524
/* 14F8 */ lw     $v0, 0x30($sp)
/* 14FC */ lw     $t9, GOT_gDLL_objfsa($gp)
/* 1500 */ lw     $a0, 0x20($sp)
/* 1504 */ or     $a1, $s0, $zero
/* 1508 */ lw     $t9, 0x0($t9)
/* 150C */ lw     $t0, 0x0($t9)
/* 1510 */ lw     $t9, 0x14($t0)  # gDLL_objfsa[4]
/* 1514 */ jalr   $t9
/* 1518 */ nop
/* 151C */ lw     $gp, 0x18($sp)
/* 1520 */ lw     $v0, 0x30($sp)
.L1524:
/* 1524 */ addiu  $t1, $zero, 0x2
/* 1528 */ beql   $v0, $zero, .L1538
/* 152C */ lw     $a1, 0x3C($sp)
/* 1530 */ sb     $t1, 0x0($v0)
/* 1534 */ lw     $a1, 0x3C($sp)
.L1538:
/* 1538 */ beqz   $a1, .L1558
/* 153C */ nop
/* 1540 */ lw     $t9, GOT_objSetAnim($gp)
/* 1544 */ lw     $a0, 0x20($sp)
/* 1548 */ addiu  $a2, $zero, 0x0
/* 154C */ jalr   $t9
/* 1550 */ or     $a3, $zero, $zero
/* 1554 */ lw     $gp, 0x18($sp)
.L1558:
/* 1558 */ lw     $t2, GOT_gDLL_objcollide($gp)
/* 155C */ lw     $a0, 0x20($sp)
/* 1560 */ addiu  $a1, $s0, 0x4
/* 1564 */ lw     $t2, 0x0($t2)
/* 1568 */ lw     $t3, 0x0($t2)
/* 156C */ lw     $t9, 0x20($t3)  # gDLL_objcollide[7]
/* 1570 */ jalr   $t9
/* 1574 */ nop
/* 1578 */ lb     $v0, 0x43($sp)
/* 157C */ addiu  $at, $zero, -0x1
/* 1580 */ lw     $gp, 0x18($sp)
/* 1584 */ beql   $v0, $at, .L1594
/* 1588 */ lh     $t4, 0x2E($sp)
/* 158C */ sb     $v0, 0x25B($s0)
/* 1590 */ lh     $t4, 0x2E($sp)
.L1594:
/* 1594 */ addiu  $at, $zero, -0x1
/* 1598 */ beql   $t4, $at, .L15BC
/* 159C */ lw     $ra, 0x1C($sp)
/* 15A0 */ lw     $t9, GOT_bitTableSet($gp)
/* 15A4 */ or     $a0, $t4, $zero
/* 15A8 */ addiu  $a1, $zero, 0x1
/* 15AC */ jalr   $t9
/* 15B0 */ nop
/* 15B4 */ lw     $gp, 0x18($sp)
/* 15B8 */ lw     $ra, 0x1C($sp)
.L15BC:
/* 15BC */ lw     $s0, 0x14($sp)
/* 15C0 */ addiu  $sp, $sp, 0x20
/* 15C4 */ jr     $ra
/* 15C8 */ nop

# Creates the object that is left behind, by a number.
# export 18
glabel baddiecontrolDropItem
/* 15CC */ lui    $gp, 0x0
/* 15D0 */ ori    $gp, $gp, 0x0
/* 15D4 */ nop
/* 15D8 */ addiu  $sp, $sp, -0x50
/* 15DC */ sw     $s0, 0x1C($sp)
/* 15E0 */ or     $s0, $a0, $zero
/* 15E4 */ sw     $ra, 0x24($sp)
/* 15E8 */ sw     $gp, 0x20($sp)
/* 15EC */ sw     $a3, 0x5C($sp)
/* 15F0 */ lw     $v1, 0x4C($s0)
/* 15F4 */ addiu  $t6, $a1, -0x1
/* 15F8 */ bnez   $a1, .L1608
/* 15FC */ sw     $v1, 0x4C($sp)
/* 1600 */ b      .L18D0
/* 1604 */ or     $v0, $zero, $zero
.L1608:
/* 1608 */ sltiu  $at, $t6, 0x9
/* 160C */ beqz   $at, .L1814
/* 1610 */ nop
/* 1614 */ lw     $at, GOT_ro($gp)
/* 1618 */ sll    $t6, $t6, 2
/* 161C */ addu   $at, $at, $t6
/* 1620 */ lw     $t6, %lo(jtbl_8)($at)
/* 1624 */ addu   $t6, $t6, $gp
/* 1628 */ jr     $t6
/* 162C */ nop
.L1630:
/* 1630 */ lw     $t9, GOT_objNewPlacement($gp)
/* 1634 */ addiu  $a0, $zero, 0x30
/* 1638 */ addiu  $a1, $zero, 0x2CD
/* 163C */ jalr   $t9
/* 1640 */ nop
/* 1644 */ lw     $gp, 0x20($sp)
/* 1648 */ or     $a0, $v0, $zero
/* 164C */ b      .L181C
/* 1650 */ addiu  $v1, $zero, -0x1
.L1654:
/* 1654 */ lw     $t9, GOT_objNewPlacement($gp)
/* 1658 */ addiu  $a0, $zero, 0x30
/* 165C */ addiu  $a1, $zero, 0x9
/* 1660 */ jalr   $t9
/* 1664 */ nop
/* 1668 */ lw     $gp, 0x20($sp)
/* 166C */ or     $a0, $v0, $zero
/* 1670 */ b      .L181C
/* 1674 */ addiu  $v1, $zero, -0x1
.L1678:
/* 1678 */ lw     $t9, GOT_objNewPlacement($gp)
/* 167C */ addiu  $a0, $zero, 0x30
/* 1680 */ addiu  $a1, $zero, 0xB
/* 1684 */ jalr   $t9
/* 1688 */ nop
/* 168C */ lw     $gp, 0x20($sp)
/* 1690 */ or     $a0, $v0, $zero
/* 1694 */ b      .L181C
/* 1698 */ addiu  $v1, $zero, -0x1
.L169C:
/* 169C */ lw     $t9, GOT_objNewPlacement($gp)
/* 16A0 */ addiu  $a0, $zero, 0x30
/* 16A4 */ addiu  $a1, $zero, 0x2CD
/* 16A8 */ jalr   $t9
/* 16AC */ sw     $a2, 0x58($sp)
/* 16B0 */ lw     $a2, 0x58($sp)
/* 16B4 */ addiu  $v1, $zero, -0x1
/* 16B8 */ lw     $gp, 0x20($sp)
/* 16BC */ beq    $a2, $v1, .L181C
/* 16C0 */ or     $a0, $v0, $zero
/* 16C4 */ b      .L181C
/* 16C8 */ sh     $a2, 0x1C($v0)
.L16CC:
/* 16CC */ lwc1   $f0, 0x18($s0)
/* 16D0 */ lwc1   $f2, 0x1C($s0)
/* 16D4 */ beqz   $v1, .L16F4
/* 16D8 */ lwc1   $f12, 0x20($s0)
/* 16DC */ lwc1   $f4, 0x8($v1)
/* 16E0 */ swc1   $f4, 0x18($s0)
/* 16E4 */ lwc1   $f6, 0xC($v1)
/* 16E8 */ swc1   $f6, 0x1C($s0)
/* 16EC */ lwc1   $f8, 0x10($v1)
/* 16F0 */ swc1   $f8, 0x20($s0)
.L16F4:
/* 16F4 */ lw     $at, GOT_ro($gp)
/* 16F8 */ lw     $t9, GOT_objGetNearestType($gp)
/* 16FC */ addiu  $a0, $zero, 0x5
/* 1700 */ lwc1   $f10, %lo(ro_2C)($at)
/* 1704 */ or     $a1, $s0, $zero
/* 1708 */ addiu  $a2, $sp, 0x34
/* 170C */ swc1   $f0, 0x40($sp)
/* 1710 */ swc1   $f2, 0x3C($sp)
/* 1714 */ swc1   $f12, 0x38($sp)
/* 1718 */ jalr   $t9
/* 171C */ swc1   $f10, 0x34($sp)
/* 1720 */ lwc1   $f0, 0x40($sp)
/* 1724 */ lwc1   $f2, 0x3C($sp)
/* 1728 */ lwc1   $f12, 0x38($sp)
/* 172C */ lw     $gp, 0x20($sp)
/* 1730 */ or     $v1, $v0, $zero
/* 1734 */ swc1   $f0, 0x18($s0)
/* 1738 */ swc1   $f2, 0x1C($s0)
/* 173C */ beqz   $v0, .L1774
/* 1740 */ swc1   $f12, 0x20($s0)
/* 1744 */ lwc1   $f0, 0xC($s0)
/* 1748 */ lui    $at, 0x4170
/* 174C */ mtc1   $at, $f18
/* 1750 */ swc1   $f0, 0x18($v0)
/* 1754 */ swc1   $f0, 0xC($v0)
/* 1758 */ lwc1   $f16, 0x10($s0)
/* 175C */ add.s  $f0, $f16, $f18
/* 1760 */ swc1   $f0, 0x1C($v0)
/* 1764 */ swc1   $f0, 0x10($v0)
/* 1768 */ lwc1   $f0, 0x14($s0)
/* 176C */ swc1   $f0, 0x20($v0)
/* 1770 */ swc1   $f0, 0x14($v0)
.L1774:
/* 1774 */ lw     $at, GOT_bss($gp)
/* 1778 */ or     $v0, $v1, $zero
/* 177C */ b      .L18D0
/* 1780 */ sw     $v1, %lo(bss_0)($at)
.L1784:
/* 1784 */ lw     $t9, GOT_objNewPlacement($gp)
/* 1788 */ addiu  $a0, $zero, 0x30
/* 178C */ addiu  $a1, $zero, 0x2C4
/* 1790 */ jalr   $t9
/* 1794 */ nop
/* 1798 */ lw     $gp, 0x20($sp)
/* 179C */ or     $a0, $v0, $zero
/* 17A0 */ b      .L181C
/* 17A4 */ addiu  $v1, $zero, -0x1
.L17A8:
/* 17A8 */ lw     $t9, GOT_objNewPlacement($gp)
/* 17AC */ addiu  $a0, $zero, 0x30
/* 17B0 */ addiu  $a1, $zero, 0x2CD
/* 17B4 */ jalr   $t9
/* 17B8 */ nop
/* 17BC */ lw     $gp, 0x20($sp)
/* 17C0 */ or     $a0, $v0, $zero
/* 17C4 */ b      .L181C
/* 17C8 */ addiu  $v1, $zero, -0x1
.L17CC:
/* 17CC */ lw     $t9, GOT_objNewPlacement($gp)
/* 17D0 */ addiu  $a0, $zero, 0x30
/* 17D4 */ addiu  $a1, $zero, 0x2CE
/* 17D8 */ jalr   $t9
/* 17DC */ nop
/* 17E0 */ lw     $gp, 0x20($sp)
/* 17E4 */ or     $a0, $v0, $zero
/* 17E8 */ b      .L181C
/* 17EC */ addiu  $v1, $zero, -0x1
.L17F0:
/* 17F0 */ lw     $t9, GOT_objNewPlacement($gp)
/* 17F4 */ addiu  $a0, $zero, 0x30
/* 17F8 */ addiu  $a1, $zero, 0x2CF
/* 17FC */ jalr   $t9
/* 1800 */ nop
/* 1804 */ lw     $gp, 0x20($sp)
/* 1808 */ or     $a0, $v0, $zero
/* 180C */ b      .L181C
/* 1810 */ addiu  $v1, $zero, -0x1
.L1814:
/* 1814 */ b      .L18D0
/* 1818 */ or     $v0, $zero, $zero
.L181C:
/* 181C */ addiu  $t7, $zero, 0x14
/* 1820 */ sb     $t7, 0x1A($v0)
/* 1824 */ sh     $v1, 0x2C($v0)
/* 1828 */ sh     $v1, 0x1C($v0)
/* 182C */ sh     $v1, 0x24($v0)
/* 1830 */ lwc1   $f4, 0xC($s0)
/* 1834 */ lui    $at, 0x41F0
/* 1838 */ mtc1   $at, $f8
/* 183C */ swc1   $f4, 0x8($v0)
/* 1840 */ lwc1   $f6, 0x10($s0)
/* 1844 */ addiu  $t9, $zero, 0x2
/* 1848 */ addiu  $t0, $zero, 0x1
/* 184C */ add.s  $f10, $f6, $f8
/* 1850 */ swc1   $f10, 0xC($v0)
/* 1854 */ lwc1   $f16, 0x14($s0)
/* 1858 */ swc1   $f16, 0x10($v0)
/* 185C */ lbu    $t8, 0x5F($sp)
/* 1860 */ beql   $t8, $zero, .L1874
/* 1864 */ sh     $t0, 0x2E($v0)
/* 1868 */ b      .L1874
/* 186C */ sh     $t9, 0x2E($v0)
/* 1870 */ sh     $t0, 0x2E($v0)
.L1874:
/* 1874 */ lw     $t1, 0x4C($sp)
/* 1878 */ addiu  $a1, $zero, 0x5
/* 187C */ addiu  $a3, $zero, -0x1
/* 1880 */ lbu    $t2, 0x4($t1)
/* 1884 */ sb     $t2, 0x4($a0)
/* 1888 */ lw     $t3, 0x4C($sp)
/* 188C */ lbu    $t4, 0x6($t3)
/* 1890 */ sb     $t4, 0x6($a0)
/* 1894 */ lw     $t5, 0x4C($sp)
/* 1898 */ lbu    $t6, 0x5($t5)
/* 189C */ sb     $t6, 0x5($a0)
/* 18A0 */ lw     $t7, 0x4C($sp)
/* 18A4 */ lbu    $t8, 0x7($t7)
/* 18A8 */ sb     $t8, 0x7($a0)
/* 18AC */ lw     $t9, 0x30($s0)
/* 18B0 */ lb     $a2, 0xAC($s0)
/* 18B4 */ sw     $t9, 0x10($sp)
/* 18B8 */ lw     $t9, GOT_objSetupObject($gp)
/* 18BC */ jalr   $t9
/* 18C0 */ nop
/* 18C4 */ lw     $gp, 0x20($sp)
/* 18C8 */ lw     $at, GOT_bss($gp)
/* 18CC */ sw     $v0, %lo(bss_0)($at)
.L18D0:
/* 18D0 */ lw     $ra, 0x24($sp)
/* 18D4 */ lw     $s0, 0x1C($sp)
/* 18D8 */ addiu  $sp, $sp, 0x50
/* 18DC */ jr     $ra
/* 18E0 */ nop

# Takes damage from a hit; at 0 starts the end and the timer for the return.
# export 19
glabel baddiecontrolHandleHit
/* 18E4 */ lui    $gp, 0x0
/* 18E8 */ ori    $gp, $gp, 0x0
/* 18EC */ nop
/* 18F0 */ addiu  $sp, $sp, -0x68
/* 18F4 */ sw     $ra, 0x2C($sp)
/* 18F8 */ sw     $gp, 0x28($sp)
/* 18FC */ sw     $a0, 0x68($sp)
/* 1900 */ sw     $a1, 0x6C($sp)
/* 1904 */ sw     $a2, 0x70($sp)
/* 1908 */ sw     $a3, 0x74($sp)
/* 190C */ lw     $t6, 0x68($sp)
/* 1910 */ lw     $t9, GOT_objGetPlayer($gp)
/* 1914 */ lw     $t0, 0xB8($t6)
/* 1918 */ jalr   $t9
/* 191C */ sw     $t0, 0x64($sp)
/* 1920 */ lw     $t0, 0x64($sp)
/* 1924 */ sw     $v0, 0x60($sp)
/* 1928 */ mtc1   $zero, $f12
/* 192C */ lwc1   $f0, 0x3E8($t0)
/* 1930 */ lw     $gp, 0x28($sp)
/* 1934 */ lw     $a3, 0x6C($sp)
/* 1938 */ c.lt.s $f12, $f0
/* 193C */ nop
/* 1940 */ bc1fl  .L1A8C
/* 1944 */ lw     $t4, 0x6C($sp)
/* 1948 */ lw     $at, GOT_D_8008C958($gp)
/* 194C */ lwc1   $f2, 0x3EC($t0)
/* 1950 */ lhu    $v1, 0x3B2($t0)
/* 1954 */ lwc1   $f4, 0x0($at)
/* 1958 */ lui    $at, 0x4000
/* 195C */ andi   $t7, $v1, 0x20
/* 1960 */ mul.s  $f6, $f4, $f2
/* 1964 */ andi   $t4, $v1, 0x40
/* 1968 */ add.s  $f8, $f0, $f6
/* 196C */ beqz   $t7, .L19A8
/* 1970 */ swc1   $f8, 0x3E8($t0)
/* 1974 */ mtc1   $at, $f10
/* 1978 */ lwc1   $f16, 0x3E8($t0)
/* 197C */ andi   $t8, $v1, 0xFFDF
/* 1980 */ andi   $t9, $t8, 0xFFFF
/* 1984 */ c.lt.s $f10, $f16
/* 1988 */ sh     $t8, 0x3B2($t0)
/* 198C */ ori    $t1, $t9, 0x40
/* 1990 */ sh     $t1, 0x3B2($t0)
/* 1994 */ bc1f   .L1A88
/* 1998 */ andi   $t3, $t1, 0xFFBF
/* 199C */ swc1   $f12, 0x3E8($t0)
/* 19A0 */ b      .L1A88
/* 19A4 */ sh     $t3, 0x3B2($t0)
.L19A8:
/* 19A8 */ beqz   $t4, .L1A3C
/* 19AC */ lui    $at, 0x4000
/* 19B0 */ mtc1   $at, $f18
/* 19B4 */ lwc1   $f4, 0x3E8($t0)
/* 19B8 */ lw     $t5, 0x68($sp)
/* 19BC */ andi   $t6, $v1, 0xFFBF
/* 19C0 */ c.lt.s $f18, $f4
/* 19C4 */ nop
/* 19C8 */ bc1fl  .L1A8C
/* 19CC */ lw     $t4, 0x6C($sp)
/* 19D0 */ lw     $v0, 0x4C($t5)
/* 19D4 */ swc1   $f12, 0x3E8($t0)
/* 19D8 */ sh     $t6, 0x3B2($t0)
/* 19DC */ sb     $zero, 0x348($a3)
/* 19E0 */ lw     $t7, 0x68($sp)
/* 19E4 */ addiu  $t8, $zero, 0x1
/* 19E8 */ lw     $t2, GOT_gDLL_gameplay($gp)
/* 19EC */ sb     $zero, 0x36($t7)
/* 19F0 */ sw     $t8, 0xDC($t7)
/* 19F4 */ lh     $t9, 0x2C($v0)
/* 19F8 */ lw     $t2, 0x0($t2)
/* 19FC */ lw     $a0, 0x14($v0)
/* 1A00 */ sll    $t1, $t9, 4
/* 1A04 */ subu   $t1, $t1, $t9
/* 1A08 */ sll    $t1, $t1, 2
/* 1A0C */ mtc1   $t1, $f6
/* 1A10 */ sw     $t0, 0x64($sp)
/* 1A14 */ lw     $t3, 0x0($t2)
/* 1A18 */ cvt.s.w $f6, $f6
/* 1A1C */ lw     $t9, 0x64($t3)  # gDLL_gameplay[24]
/* 1A20 */ mfc1   $a1, $f6
/* 1A24 */ jalr   $t9
/* 1A28 */ nop
/* 1A2C */ lw     $gp, 0x28($sp)
/* 1A30 */ lw     $t0, 0x64($sp)
/* 1A34 */ b      .L1A8C
/* 1A38 */ lw     $t4, 0x6C($sp)
.L1A3C:
/* 1A3C */ lwc1   $f0, 0x3E8($t0)
/* 1A40 */ lui    $at, 0x42F0
/* 1A44 */ c.lt.s $f0, $f12
/* 1A48 */ nop
/* 1A4C */ bc1fl  .L1A60
/* 1A50 */ mtc1   $at, $f12
/* 1A54 */ b      .L1A88
/* 1A58 */ swc1   $f12, 0x3E8($t0)
/* 1A5C */ mtc1   $at, $f12
.L1A60:
/* 1A60 */ nop
/* 1A64 */ c.lt.s $f12, $f0
/* 1A68 */ nop
/* 1A6C */ bc1fl  .L1A8C
/* 1A70 */ lw     $t4, 0x6C($sp)
/* 1A74 */ sub.s  $f8, $f0, $f12
/* 1A78 */ neg.s  $f16, $f2
/* 1A7C */ sub.s  $f10, $f12, $f8
/* 1A80 */ swc1   $f16, 0x3EC($t0)
/* 1A84 */ swc1   $f10, 0x3E8($t0)
.L1A88:
/* 1A88 */ lw     $t4, 0x6C($sp)
.L1A8C:
/* 1A8C */ lw     $a0, 0x68($sp)
/* 1A90 */ addiu  $a1, $sp, 0x50
/* 1A94 */ lb     $t5, 0x348($t4)
/* 1A98 */ addiu  $a2, $sp, 0x58
/* 1A9C */ addiu  $a3, $sp, 0x54
/* 1AA0 */ bnez   $t5, .L1AB0
/* 1AA4 */ addiu  $t6, $sp, 0x4C
/* 1AA8 */ b      .L1D78
/* 1AAC */ or     $v0, $zero, $zero
.L1AB0:
/* 1AB0 */ lw     $t9, GOT_objGetHitAt($gp)
/* 1AB4 */ addiu  $t8, $sp, 0x48
/* 1AB8 */ addiu  $t7, $sp, 0x44
/* 1ABC */ sw     $t7, 0x18($sp)
/* 1AC0 */ sw     $t8, 0x14($sp)
/* 1AC4 */ sw     $t6, 0x10($sp)
/* 1AC8 */ jalr   $t9
/* 1ACC */ sw     $t0, 0x64($sp)
/* 1AD0 */ lw     $t0, 0x64($sp)
/* 1AD4 */ lw     $t1, 0x58($sp)
/* 1AD8 */ lw     $gp, 0x28($sp)
/* 1ADC */ lw     $a3, 0x6C($sp)
/* 1AE0 */ sw     $v0, 0x5C($sp)
/* 1AE4 */ sb     $t1, 0x3F0($t0)
/* 1AE8 */ lw     $t2, 0x68($sp)
/* 1AEC */ beqz   $t2, .L1B94
/* 1AF0 */ nop
/* 1AF4 */ beqz   $v0, .L1B94
/* 1AF8 */ lw     $t3, 0x50($sp)
/* 1AFC */ beqz   $t3, .L1B94
/* 1B00 */ nop
/* 1B04 */ lh     $v1, 0x46($t2)
/* 1B08 */ addiu  $at, $zero, 0x427
/* 1B0C */ beq    $v1, $at, .L1B24
/* 1B10 */ addiu  $at, $zero, 0x457
/* 1B14 */ beq    $v1, $at, .L1B50
/* 1B18 */ lw     $t4, 0x50($sp)
/* 1B1C */ b      .L1B94
/* 1B20 */ nop
.L1B24:
/* 1B24 */ lw     $t9, 0x50($sp)
/* 1B28 */ addiu  $at, $zero, 0x23
/* 1B2C */ lh     $v1, 0x46($t9)
/* 1B30 */ beq    $v1, $at, .L1B94
/* 1B34 */ addiu  $at, $zero, 0x69
/* 1B38 */ beq    $v1, $at, .L1B94
/* 1B3C */ addiu  $at, $zero, 0x14B
/* 1B40 */ beq    $v1, $at, .L1B94
/* 1B44 */ nop
/* 1B48 */ b      .L1D78
/* 1B4C */ or     $v0, $zero, $zero
.L1B50:
/* 1B50 */ lh     $v1, 0x46($t4)
/* 1B54 */ addiu  $at, $zero, 0x47B
/* 1B58 */ bnel   $v1, $at, .L1B80
/* 1B5C */ addiu  $at, $zero, 0x482
/* 1B60 */ lw     $t5, 0xB8($t4)
/* 1B64 */ lh     $t6, 0x12($t5)
/* 1B68 */ bnez   $t6, .L1B74
/* 1B6C */ nop
/* 1B70 */ sb     $zero, 0x36($t4)
.L1B74:
/* 1B74 */ b      .L1D78
/* 1B78 */ or     $v0, $zero, $zero
/* 1B7C */ addiu  $at, $zero, 0x482
.L1B80:
/* 1B80 */ bne    $v1, $at, .L1B94
/* 1B84 */ lw     $t8, 0x50($sp)
/* 1B88 */ sb     $zero, 0x36($t8)
/* 1B8C */ b      .L1D78
/* 1B90 */ or     $v0, $zero, $zero
.L1B94:
/* 1B94 */ beqz   $v0, .L1D74
/* 1B98 */ lw     $t7, 0x54($sp)
/* 1B9C */ lw     $v1, 0x88($sp)
/* 1BA0 */ sll    $t1, $t7, 2
/* 1BA4 */ sw     $t1, 0x54($sp)
/* 1BA8 */ beql   $v1, $zero, .L1BE4
/* 1BAC */ lw     $a0, 0x7C($sp)
/* 1BB0 */ lw     $at, GOT_D_80092A70($gp)
/* 1BB4 */ lwc1   $f18, 0x4C($sp)
/* 1BB8 */ lwc1   $f4, 0x0($at)
/* 1BBC */ lw     $at, GOT_D_80092A74($gp)
/* 1BC0 */ add.s  $f6, $f18, $f4
/* 1BC4 */ swc1   $f6, 0xC($v1)
/* 1BC8 */ lwc1   $f8, 0x48($sp)
/* 1BCC */ swc1   $f8, 0x10($v1)
/* 1BD0 */ lwc1   $f10, 0x44($sp)
/* 1BD4 */ lwc1   $f16, 0x0($at)
/* 1BD8 */ add.s  $f18, $f10, $f16
/* 1BDC */ swc1   $f18, 0x14($v1)
/* 1BE0 */ lw     $a0, 0x7C($sp)
.L1BE4:
/* 1BE4 */ beqz   $a0, .L1C04
/* 1BE8 */ addu   $t3, $v0, $a0
/* 1BEC */ lb     $v1, -0x2($t3)
/* 1BF0 */ addiu  $at, $zero, -0x1
/* 1BF4 */ beql   $v1, $at, .L1C0C
/* 1BF8 */ lb     $t2, 0x348($a3)
/* 1BFC */ b      .L1C08
/* 1C00 */ sw     $v1, 0x54($sp)
.L1C04:
/* 1C04 */ sw     $zero, 0x54($sp)
.L1C08:
/* 1C08 */ lb     $t2, 0x348($a3)
.L1C0C:
/* 1C0C */ lw     $t9, 0x54($sp)
/* 1C10 */ lui    $at, 0x3F80
/* 1C14 */ subu   $t5, $t2, $t9
/* 1C18 */ sb     $t5, 0x348($a3)
/* 1C1C */ lb     $t6, 0x348($a3)
/* 1C20 */ lw     $t1, 0x54($sp)
/* 1C24 */ bgtz   $t6, .L1C5C
/* 1C28 */ nop
/* 1C2C */ lhu    $t4, 0x3B2($t0)
/* 1C30 */ mtc1   $at, $f4
/* 1C34 */ lw     $at, GOT_ro($gp)
/* 1C38 */ ori    $t8, $t4, 0x20
/* 1C3C */ sh     $t8, 0x3B2($t0)
/* 1C40 */ swc1   $f4, 0x3E8($t0)
/* 1C44 */ lwc1   $f6, %lo(ro_30)($at)
/* 1C48 */ swc1   $f6, 0x3EC($t0)
/* 1C4C */ lh     $t7, 0x82($sp)
/* 1C50 */ sb     $zero, 0x348($a3)
/* 1C54 */ b      .L1D20
/* 1C58 */ sh     $t7, 0x268($a3)
.L1C5C:
/* 1C5C */ beql   $t1, $zero, .L1D24
/* 1C60 */ lw     $t5, 0x84($sp)
/* 1C64 */ lw     $t3, 0x2C8($a3)
/* 1C68 */ lw     $a0, 0x60($sp)
/* 1C6C */ bnel   $t3, $zero, .L1CB0
/* 1C70 */ lui    $at, 0x3F80
/* 1C74 */ sw     $t0, 0x64($sp)
/* 1C78 */ lw     $t2, 0x68($a0)
/* 1C7C */ addiu  $a1, $zero, 0x1
/* 1C80 */ lw     $t9, 0x0($t2)
/* 1C84 */ lw     $t9, 0x10C($t9)
/* 1C88 */ jalr   $t9
/* 1C8C */ nop
/* 1C90 */ lw     $gp, 0x28($sp)
/* 1C94 */ lw     $a3, 0x6C($sp)
/* 1C98 */ beqz   $v0, .L1CAC
/* 1C9C */ lw     $t0, 0x64($sp)
/* 1CA0 */ lw     $t5, 0x60($sp)
/* 1CA4 */ sb     $zero, 0x33D($a3)
/* 1CA8 */ sw     $t5, 0x2C8($a3)
.L1CAC:
/* 1CAC */ lui    $at, 0x3F80
.L1CB0:
/* 1CB0 */ mtc1   $at, $f8
/* 1CB4 */ lw     $v0, 0x78($sp)
/* 1CB8 */ lui    $at, 0x4140
/* 1CBC */ mtc1   $at, $f10
/* 1CC0 */ swc1   $f8, 0x3E8($t0)
/* 1CC4 */ beqz   $v0, .L1D18
/* 1CC8 */ swc1   $f10, 0x3EC($t0)
/* 1CCC */ lw     $t6, 0x5C($sp)
/* 1CD0 */ addiu  $at, $zero, -0x1
/* 1CD4 */ sll    $t4, $t6, 2
/* 1CD8 */ addu   $t8, $v0, $t4
/* 1CDC */ lw     $a2, -0x8($t8)
/* 1CE0 */ beql   $a2, $at, .L1D1C
/* 1CE4 */ lw     $t2, 0x5C($sp)
/* 1CE8 */ lw     $t7, GOT_gDLL_objfsa($gp)
/* 1CEC */ lw     $a0, 0x68($sp)
/* 1CF0 */ or     $a1, $a3, $zero
/* 1CF4 */ lw     $t7, 0x0($t7)
/* 1CF8 */ lw     $t1, 0x0($t7)
/* 1CFC */ lw     $t9, 0x14($t1)  # gDLL_objfsa[4]
/* 1D00 */ jalr   $t9
/* 1D04 */ nop
/* 1D08 */ lw     $a3, 0x6C($sp)
/* 1D0C */ lh     $t3, 0x82($sp)
/* 1D10 */ lw     $gp, 0x28($sp)
/* 1D14 */ sh     $t3, 0x268($a3)
.L1D18:
/* 1D18 */ lw     $t2, 0x5C($sp)
.L1D1C:
/* 1D1C */ sb     $t2, 0x343($a3)
.L1D20:
/* 1D20 */ lw     $t5, 0x84($sp)
.L1D24:
/* 1D24 */ lw     $a0, 0x0($t5)
/* 1D28 */ beqz   $a0, .L1D54
/* 1D2C */ nop
/* 1D30 */ lw     $t6, GOT_gDLL_amsfx($gp)
/* 1D34 */ lw     $t6, 0x0($t6)
/* 1D38 */ lw     $t4, 0x0($t6)
/* 1D3C */ lw     $t9, 0x1C($t4)  # gDLL_amsfx[6]
/* 1D40 */ jalr   $t9
/* 1D44 */ nop
/* 1D48 */ lw     $t8, 0x84($sp)
/* 1D4C */ lw     $gp, 0x28($sp)
/* 1D50 */ sw     $zero, 0x0($t8)
.L1D54:
/* 1D54 */ lw     $t9, GOT_objSendMessage($gp)
/* 1D58 */ lui    $a1, 0xE
/* 1D5C */ ori    $a1, $a1, 0x1
/* 1D60 */ lw     $a0, 0x50($sp)
/* 1D64 */ lw     $a2, 0x68($sp)
/* 1D68 */ jalr   $t9
/* 1D6C */ or     $a3, $zero, $zero
/* 1D70 */ lw     $gp, 0x28($sp)
.L1D74:
/* 1D74 */ lw     $v0, 0x5C($sp)
.L1D78:
/* 1D78 */ lw     $ra, 0x2C($sp)
/* 1D7C */ addiu  $sp, $sp, 0x68
/* 1D80 */ jr     $ra
/* 1D84 */ nop

# Reads the messages to the object and sets target and state.
# export 20
glabel baddiecontrolHandleMessages
/* 1D88 */ lui    $gp, 0x0
/* 1D8C */ ori    $gp, $gp, 0x0
/* 1D90 */ nop
/* 1D94 */ addiu  $sp, $sp, -0x68
/* 1D98 */ sw     $s1, 0x30($sp)
/* 1D9C */ sw     $s0, 0x2C($sp)
/* 1DA0 */ or     $s0, $a1, $zero
/* 1DA4 */ or     $s1, $a0, $zero
/* 1DA8 */ sw     $ra, 0x54($sp)
/* 1DAC */ sw     $fp, 0x50($sp)
/* 1DB0 */ sw     $gp, 0x4C($sp)
/* 1DB4 */ sw     $s7, 0x48($sp)
/* 1DB8 */ sw     $s6, 0x44($sp)
/* 1DBC */ sw     $s5, 0x40($sp)
/* 1DC0 */ sw     $s4, 0x3C($sp)
/* 1DC4 */ sw     $s3, 0x38($sp)
/* 1DC8 */ sw     $s2, 0x34($sp)
/* 1DCC */ sw     $a2, 0x70($sp)
/* 1DD0 */ sw     $a3, 0x74($sp)
/* 1DD4 */ lw     $t9, GOT_objPopMessage($gp)
/* 1DD8 */ sw     $zero, 0x5C($sp)
/* 1DDC */ or     $a0, $s1, $zero
/* 1DE0 */ addiu  $a1, $sp, 0x60
/* 1DE4 */ addiu  $a2, $sp, 0x64
/* 1DE8 */ jalr   $t9
/* 1DEC */ addiu  $a3, $sp, 0x5C
/* 1DF0 */ beqz   $v0, .L1F78
/* 1DF4 */ lw     $gp, 0x4C($sp)
/* 1DF8 */ lui    $fp, 0xA
/* 1DFC */ ori    $fp, $fp, 0x1
/* 1E00 */ addiu  $s7, $zero, 0xB
/* 1E04 */ addiu  $s6, $zero, 0x4
/* 1E08 */ addiu  $s5, $zero, 0x3
/* 1E0C */ addiu  $s4, $zero, 0x1
/* 1E10 */ lh     $s3, 0x7E($sp)
/* 1E14 */ lh     $s2, 0x82($sp)
.L1E18:
/* 1E18 */ lw     $v0, 0x60($sp)
/* 1E1C */ beql   $v0, $s4, .L1EDC
/* 1E20 */ lh     $t2, 0x268($s0)
/* 1E24 */ beql   $v0, $s5, .L1F3C
/* 1E28 */ lh     $t7, 0x268($s0)
/* 1E2C */ beq    $v0, $s6, .L1E98
/* 1E30 */ lw     $a0, 0x64($sp)
/* 1E34 */ beq    $v0, $s7, .L1ED0
/* 1E38 */ lw     $t1, 0x5C($sp)
/* 1E3C */ beq    $v0, $fp, .L1ED8
/* 1E40 */ lui    $at, 0xE
/* 1E44 */ beq    $v0, $at, .L1EB4
/* 1E48 */ lw     $t8, 0x64($sp)
/* 1E4C */ lui    $at, 0x14
/* 1E50 */ ori    $at, $at, 0x1
/* 1E54 */ bne    $v0, $at, .L1F58
/* 1E58 */ nop
/* 1E5C */ lw     $t6, GOT_gDLL_amsfx($gp)
/* 1E60 */ sw     $zero, 0x10($sp)
/* 1E64 */ sw     $zero, 0x14($sp)
/* 1E68 */ lw     $t6, 0x0($t6)
/* 1E6C */ sw     $zero, 0x18($sp)
/* 1E70 */ or     $a0, $s1, $zero
/* 1E74 */ lw     $t7, 0x0($t6)
/* 1E78 */ addiu  $a1, $zero, 0x1E3
/* 1E7C */ addiu  $a2, $zero, 0x7F
/* 1E80 */ lw     $t9, 0xC($t7)  # gDLL_amsfx[2]
/* 1E84 */ or     $a3, $zero, $zero
/* 1E88 */ jalr   $t9
/* 1E8C */ nop
/* 1E90 */ b      .L1F58
/* 1E94 */ lw     $gp, 0x4C($sp)
.L1E98:
/* 1E98 */ lw     $t9, GOT_objSendMessage($gp)
/* 1E9C */ addiu  $a1, $zero, 0x5
/* 1EA0 */ or     $a2, $s1, $zero
/* 1EA4 */ jalr   $t9
/* 1EA8 */ or     $a3, $zero, $zero
/* 1EAC */ b      .L1F58
/* 1EB0 */ lw     $gp, 0x4C($sp)
.L1EB4:
/* 1EB4 */ lw     $t0, 0x2C8($s0)
/* 1EB8 */ bne    $t8, $t0, .L1F58
/* 1EBC */ nop
/* 1EC0 */ sh     $s3, 0x268($s0)
/* 1EC4 */ sw     $zero, 0x2C8($s0)
/* 1EC8 */ b      .L1F58
/* 1ECC */ sb     $zero, 0x33D($s0)
.L1ED0:
/* 1ED0 */ b      .L1F58
/* 1ED4 */ sb     $t1, 0x342($s0)
.L1ED8:
/* 1ED8 */ lh     $t2, 0x268($s0)
.L1EDC:
/* 1EDC */ beq    $s2, $t2, .L1F58
/* 1EE0 */ nop
/* 1EE4 */ lw     $t9, GOT_baddiecontrolSetState($gp)
/* 1EE8 */ lw     $t3, 0x78($sp)
/* 1EEC */ lh     $t4, 0x86($sp)
/* 1EF0 */ addiu  $t5, $zero, 0x1
/* 1EF4 */ sw     $t5, 0x20($sp)
/* 1EF8 */ or     $a0, $s1, $zero
/* 1EFC */ or     $a1, $s0, $zero
/* 1F00 */ lw     $a2, 0x70($sp)
/* 1F04 */ lh     $a3, 0x76($sp)
/* 1F08 */ sw     $s3, 0x14($sp)
/* 1F0C */ sw     $zero, 0x1C($sp)
/* 1F10 */ sw     $t3, 0x10($sp)
/* 1F14 */ jalr   $t9
/* 1F18 */ sw     $t4, 0x18($sp)
/* 1F1C */ lw     $gp, 0x4C($sp)
/* 1F20 */ sh     $s2, 0x268($s0)
/* 1F24 */ sb     $zero, 0x33D($s0)
/* 1F28 */ lw     $t6, 0x64($sp)
/* 1F2C */ addiu  $v0, $zero, 0x1
/* 1F30 */ b      .L1F7C
/* 1F34 */ sw     $t6, 0x2C8($s0)
/* 1F38 */ lh     $t7, 0x268($s0)
.L1F3C:
/* 1F3C */ bne    $s2, $t7, .L1F58
/* 1F40 */ nop
/* 1F44 */ sb     $zero, 0x33D($s0)
/* 1F48 */ sw     $zero, 0x2C8($s0)
/* 1F4C */ sh     $s3, 0x268($s0)
/* 1F50 */ b      .L1F7C
/* 1F54 */ addiu  $v0, $zero, 0x2
.L1F58:
/* 1F58 */ lw     $t9, GOT_objPopMessage($gp)
/* 1F5C */ or     $a0, $s1, $zero
/* 1F60 */ addiu  $a1, $sp, 0x60
/* 1F64 */ addiu  $a2, $sp, 0x64
/* 1F68 */ jalr   $t9
/* 1F6C */ addiu  $a3, $sp, 0x5C
/* 1F70 */ bnez   $v0, .L1E18
/* 1F74 */ lw     $gp, 0x4C($sp)
.L1F78:
/* 1F78 */ or     $v0, $zero, $zero
.L1F7C:
/* 1F7C */ lw     $ra, 0x54($sp)
/* 1F80 */ lw     $s0, 0x2C($sp)
/* 1F84 */ lw     $s1, 0x30($sp)
/* 1F88 */ lw     $s2, 0x34($sp)
/* 1F8C */ lw     $s3, 0x38($sp)
/* 1F90 */ lw     $s4, 0x3C($sp)
/* 1F94 */ lw     $s5, 0x40($sp)
/* 1F98 */ lw     $s6, 0x44($sp)
/* 1F9C */ lw     $s7, 0x48($sp)
/* 1FA0 */ lw     $fp, 0x50($sp)
/* 1FA4 */ jr     $ra
/* 1FA8 */ addiu  $sp, $sp, 0x68

# asks which object is locked on and does nothing with it; 20 enemies call it each frame
# export 14
glabel baddiecontrolIgnoreLockOn
/* 1FAC */ lui    $gp, 0x0
/* 1FB0 */ ori    $gp, $gp, 0x0
/* 1FB4 */ nop
/* 1FB8 */ addiu  $sp, $sp, -0x20
/* 1FBC */ sw     $ra, 0x1C($sp)
/* 1FC0 */ sw     $gp, 0x18($sp)
/* 1FC4 */ sw     $a0, 0x20($sp)
/* 1FC8 */ sw     $a1, 0x24($sp)
/* 1FCC */ sw     $a2, 0x28($sp)
/* 1FD0 */ sw     $a3, 0x2C($sp)
/* 1FD4 */ lw     $t6, GOT_gDLL_camcontrol($gp)
/* 1FD8 */ lw     $t6, 0x0($t6)
/* 1FDC */ lw     $t7, 0x0($t6)
/* 1FE0 */ lw     $t9, 0x3C($t7)  # gDLL_camcontrol[14]
/* 1FE4 */ jalr   $t9
/* 1FE8 */ nop
/* 1FEC */ lw     $gp, 0x18($sp)
/* 1FF0 */ lw     $ra, 0x1C($sp)
/* 1FF4 */ addiu  $sp, $sp, 0x20
/* 1FF8 */ jr     $ra
/* 1FFC */ nop

# Common start of an enemy from its placement.
# export 21
glabel baddiecontrolSetup
/* 2000 */ lui    $gp, 0x0
/* 2004 */ ori    $gp, $gp, 0x0
/* 2008 */ nop
/* 200C */ addiu  $sp, $sp, -0x50
/* 2010 */ sw     $s2, 0x24($sp)
/* 2014 */ sw     $s1, 0x20($sp)
/* 2018 */ sw     $s0, 0x1C($sp)
/* 201C */ or     $s0, $a2, $zero
/* 2020 */ or     $s1, $a1, $zero
/* 2024 */ or     $s2, $a0, $zero
/* 2028 */ sw     $ra, 0x2C($sp)
/* 202C */ sw     $gp, 0x28($sp)
/* 2030 */ sw     $a3, 0x5C($sp)
/* 2034 */ lw     $t6, GOT_data($gp)
/* 2038 */ addiu  $t7, $zero, 0x1
/* 203C */ sb     $t7, 0x4B($sp)
/* 2040 */ lw     $t6, %lo(data_28)($t6)
/* 2044 */ addiu  $t8, $s0, 0x3FC
/* 2048 */ sw     $t6, 0x4C($sp)
/* 204C */ sw     $t8, 0x3F4($s0)
/* 2050 */ sh     $zero, 0x3B6($s0)
/* 2054 */ lbu    $t9, 0x6B($sp)
/* 2058 */ andi   $t0, $t9, 0x1
/* 205C */ sw     $t0, 0x38($sp)
/* 2060 */ bnez   $t0, .L20A4
/* 2064 */ sw     $t9, 0x3C($sp)
/* 2068 */ andi   $t1, $t9, 0x20
/* 206C */ bnez   $t1, .L20A4
/* 2070 */ nop
/* 2074 */ lw     $t9, GOT_objAddObjectType($gp)
/* 2078 */ or     $a0, $s2, $zero
/* 207C */ addiu  $a1, $zero, 0x4
/* 2080 */ jalr   $t9
/* 2084 */ nop
/* 2088 */ lw     $gp, 0x28($sp)
/* 208C */ or     $a0, $s2, $zero
/* 2090 */ addiu  $a1, $zero, 0x4
/* 2094 */ lw     $t9, GOT_objAllocMessages($gp)
/* 2098 */ jalr   $t9
/* 209C */ nop
/* 20A0 */ lw     $gp, 0x28($sp)
.L20A4:
/* 20A4 */ lw     $t2, GOT_gDLL_objfsa($gp)
/* 20A8 */ or     $a0, $s2, $zero
/* 20AC */ or     $a1, $s0, $zero
/* 20B0 */ lw     $t2, 0x0($t2)
/* 20B4 */ lw     $a2, 0x5C($sp)
/* 20B8 */ lw     $a3, 0x60($sp)
/* 20BC */ lw     $t3, 0x0($t2)
/* 20C0 */ lw     $t9, 0x4($t3)  # gDLL_objfsa[0]
/* 20C4 */ jalr   $t9
/* 20C8 */ nop
/* 20CC */ mtc1   $zero, $f0
/* 20D0 */ lw     $gp, 0x28($sp)
/* 20D4 */ sw     $zero, 0x0($s0)
/* 20D8 */ sb     $zero, 0x33D($s0)
/* 20DC */ swc1   $f0, 0x278($s0)
/* 20E0 */ swc1   $f0, 0x27C($s0)
/* 20E4 */ lbu    $v0, 0x32($s1)
/* 20E8 */ beqz   $v0, .L20F8
/* 20EC */ sll    $t4, $v0, 2
/* 20F0 */ b      .L2100
/* 20F4 */ sb     $t4, 0x348($s0)
.L20F8:
/* 20F8 */ addiu  $t5, $zero, 0x18
/* 20FC */ sb     $t5, 0x348($s0)
.L2100:
/* 2100 */ lh     $t6, 0x30($s1)
/* 2104 */ addiu  $at, $zero, -0x1
/* 2108 */ sh     $t6, 0x39E($s0)
/* 210C */ lh     $t7, 0x1A($s1)
/* 2110 */ lh     $a0, 0x39E($s0)
/* 2114 */ sh     $t7, 0x3A0($s0)
/* 2118 */ lh     $t8, 0x1C($s1)
/* 211C */ beq    $a0, $at, .L2138
/* 2120 */ sh     $t8, 0x3A2($s0)
/* 2124 */ lw     $t9, GOT_bitTableSet($gp)
/* 2128 */ or     $a1, $zero, $zero
/* 212C */ jalr   $t9
/* 2130 */ nop
/* 2134 */ lw     $gp, 0x28($sp)
.L2138:
/* 2138 */ lw     $t0, 0x3C($sp)
/* 213C */ andi   $t1, $t0, 0x2
/* 2140 */ beqz   $t1, .L2188
/* 2144 */ nop
/* 2148 */ lw     $t3, GOT_gDLL_objcollide($gp)
/* 214C */ addiu  $a0, $s0, 0x4
/* 2150 */ sw     $a0, 0x34($sp)
/* 2154 */ lw     $t3, 0x0($t3)
/* 2158 */ lw     $a2, 0x64($sp)
/* 215C */ lui    $at, 0x20
/* 2160 */ lw     $t9, 0x0($t3)
/* 2164 */ or     $t2, $a2, $at
/* 2168 */ or     $a2, $t2, $zero
/* 216C */ lw     $t9, 0x4($t9)  # gDLL_objcollide[0]
/* 2170 */ or     $a1, $zero, $zero
/* 2174 */ addiu  $a3, $zero, 0x1
/* 2178 */ jalr   $t9
/* 217C */ nop
/* 2180 */ b      .L21B8
/* 2184 */ lw     $gp, 0x28($sp)
.L2188:
/* 2188 */ lw     $t4, GOT_gDLL_objcollide($gp)
/* 218C */ addiu  $a0, $s0, 0x4
/* 2190 */ sw     $a0, 0x34($sp)
/* 2194 */ lw     $t4, 0x0($t4)
/* 2198 */ or     $a1, $zero, $zero
/* 219C */ or     $a2, $zero, $zero
/* 21A0 */ lw     $t5, 0x0($t4)
/* 21A4 */ or     $a3, $zero, $zero
/* 21A8 */ lw     $t9, 0x4($t5)  # gDLL_objcollide[0]
/* 21AC */ jalr   $t9
/* 21B0 */ nop
/* 21B4 */ lw     $gp, 0x28($sp)
.L21B8:
/* 21B8 */ lw     $t7, GOT_gDLL_objcollide($gp)
/* 21BC */ addiu  $t6, $zero, 0x4
/* 21C0 */ sw     $t6, 0x10($sp)
/* 21C4 */ lw     $t7, 0x0($t7)
/* 21C8 */ lw     $a2, GOT_data($gp)
/* 21CC */ lw     $a3, GOT_data($gp)
/* 21D0 */ lw     $t8, 0x0($t7)
/* 21D4 */ lw     $a0, 0x34($sp)
/* 21D8 */ addiu  $a1, $zero, 0x1
/* 21DC */ lw     $t9, 0x8($t8)  # gDLL_objcollide[1]
/* 21E0 */ addiu  $a2, $a2, %lo(data_18)
/* 21E4 */ addiu  $a3, $a3, %lo(data_24)
/* 21E8 */ jalr   $t9
/* 21EC */ nop
/* 21F0 */ lw     $t0, 0x3C($sp)
/* 21F4 */ lw     $gp, 0x28($sp)
/* 21F8 */ andi   $t1, $t0, 0x4
/* 21FC */ beqz   $t1, .L2240
/* 2200 */ nop
/* 2204 */ lw     $t3, GOT_gDLL_objcollide($gp)
/* 2208 */ addiu  $t2, $sp, 0x4B
/* 220C */ sw     $t2, 0x10($sp)
/* 2210 */ lw     $t3, 0x0($t3)
/* 2214 */ lw     $a2, GOT_data($gp)
/* 2218 */ lw     $a3, GOT_data($gp)
/* 221C */ lw     $t4, 0x0($t3)
/* 2220 */ lw     $a0, 0x34($sp)
/* 2224 */ addiu  $a1, $zero, 0x1
/* 2228 */ lw     $t9, 0xC($t4)  # gDLL_objcollide[2]
/* 222C */ addiu  $a2, $a2, %lo(data_8)
/* 2230 */ addiu  $a3, $a3, %lo(data_14)
/* 2234 */ jalr   $t9
/* 2238 */ nop
/* 223C */ lw     $gp, 0x28($sp)
.L2240:
/* 2240 */ lw     $t5, GOT_gDLL_objcollide($gp)
/* 2244 */ or     $a0, $s2, $zero
/* 2248 */ lw     $a1, 0x34($sp)
/* 224C */ lw     $t5, 0x0($t5)
/* 2250 */ lw     $t6, 0x0($t5)
/* 2254 */ lw     $t9, 0x20($t6)  # gDLL_objcollide[7]
/* 2258 */ jalr   $t9
/* 225C */ nop
/* 2260 */ lw     $gp, 0x28($sp)
/* 2264 */ sw     $zero, 0x3A8($s0)
/* 2268 */ lbu    $t7, 0x2B($s1)
/* 226C */ sb     $t7, 0x3B0($s0)
/* 2270 */ lh     $t8, 0x22($s1)
/* 2274 */ sh     $t8, 0x3E0($s0)
/* 2278 */ lbu    $t0, 0x2F($s1)
/* 227C */ sb     $t0, 0x3B8($s0)
/* 2280 */ lb     $t1, 0x27($s1)
/* 2284 */ sb     $t1, 0x3B9($s0)
/* 2288 */ lb     $t2, 0x28($s1)
/* 228C */ sb     $t2, 0x3BA($s0)
/* 2290 */ lb     $t4, 0x3BA($s0)
/* 2294 */ lhu    $t3, 0xB0($s2)
/* 2298 */ andi   $t5, $t4, 0x3
/* 229C */ or     $t6, $t3, $t5
/* 22A0 */ sh     $t6, 0xB0($s2)
/* 22A4 */ lw     $t9, 0x3C($sp)
/* 22A8 */ andi   $t7, $t9, 0x8
/* 22AC */ beql   $t7, $zero, .L22CC
/* 22B0 */ sh     $zero, 0x3A4($s0)
/* 22B4 */ lh     $t8, 0x20($s1)
/* 22B8 */ sh     $t8, 0x3A4($s0)
/* 22BC */ lh     $t0, 0x1E($s1)
/* 22C0 */ b      .L22D0
/* 22C4 */ sh     $t0, 0x3A6($s0)
/* 22C8 */ sh     $zero, 0x3A4($s0)
.L22CC:
/* 22CC */ sh     $zero, 0x3A6($s0)
.L22D0:
/* 22D0 */ sh     $zero, 0x3B2($s0)
/* 22D4 */ lbu    $t1, 0x29($s1)
/* 22D8 */ sb     $zero, 0x3B4($s0)
/* 22DC */ addiu  $t5, $zero, 0xFF
/* 22E0 */ sll    $t2, $t1, 3
/* 22E4 */ sh     $t2, 0x3E2($s0)
/* 22E8 */ lwc1   $f4, 0x8($s1)
/* 22EC */ addiu  $at, $zero, -0x1
/* 22F0 */ swc1   $f4, 0xC($s2)
/* 22F4 */ lwc1   $f6, 0xC($s1)
/* 22F8 */ swc1   $f6, 0x10($s2)
/* 22FC */ lwc1   $f8, 0x10($s1)
/* 2300 */ swc1   $f8, 0x14($s2)
/* 2304 */ lwc1   $f10, 0x6C($sp)
/* 2308 */ swc1   $f10, 0x3E4($s0)
/* 230C */ lb     $t4, 0x2A($s1)
/* 2310 */ lbu    $t6, 0xAF($s2)
/* 2314 */ sb     $t5, 0x36($s2)
/* 2318 */ sll    $t3, $t4, 8
/* 231C */ andi   $t9, $t6, 0xFFF7
/* 2320 */ sh     $t3, 0x0($s2)
/* 2324 */ sb     $t9, 0xAF($s2)
/* 2328 */ lh     $t7, 0x18($s1)
/* 232C */ sh     $t7, 0x39C($s0)
/* 2330 */ lh     $a0, 0x39C($s0)
/* 2334 */ beql   $a0, $at, .L2358
/* 2338 */ sw     $zero, 0xDC($s2)
/* 233C */ lw     $t9, GOT_bitTableGet($gp)
/* 2340 */ jalr   $t9
/* 2344 */ nop
/* 2348 */ lw     $gp, 0x28($sp)
/* 234C */ b      .L2358
/* 2350 */ sw     $v0, 0xDC($s2)
/* 2354 */ sw     $zero, 0xDC($s2)
.L2358:
/* 2358 */ lw     $t8, GOT_gDLL_gameplay($gp)
/* 235C */ lw     $a0, 0x14($s1)
/* 2360 */ lw     $t8, 0x0($t8)
/* 2364 */ lw     $t0, 0x0($t8)
/* 2368 */ lw     $t9, 0x68($t0)  # gDLL_gameplay[25]
/* 236C */ jalr   $t9
/* 2370 */ nop
/* 2374 */ bnez   $v0, .L2384
/* 2378 */ lw     $gp, 0x28($sp)
/* 237C */ addiu  $t1, $zero, 0x1
/* 2380 */ sw     $t1, 0xDC($s2)
.L2384:
/* 2384 */ lw     $t2, 0xDC($s2)
/* 2388 */ beqz   $t2, .L23A8
/* 238C */ nop
/* 2390 */ lw     $t9, GOT_objHitsOff($gp)
/* 2394 */ or     $a0, $s2, $zero
/* 2398 */ jalr   $t9
/* 239C */ nop
/* 23A0 */ b      .L24E4
/* 23A4 */ lw     $gp, 0x28($sp)
.L23A8:
/* 23A8 */ lw     $t9, GOT_objHitsOn($gp)
/* 23AC */ or     $a0, $s2, $zero
/* 23B0 */ jalr   $t9
/* 23B4 */ nop
/* 23B8 */ lb     $t4, 0x2E($s1)
/* 23BC */ addiu  $at, $zero, -0x1
/* 23C0 */ lw     $gp, 0x28($sp)
/* 23C4 */ bne    $t4, $at, .L23D4
/* 23C8 */ addiu  $t3, $zero, 0x1
/* 23CC */ b      .L23D8
/* 23D0 */ sw     $t3, 0xE0($s2)
.L23D4:
/* 23D4 */ sw     $zero, 0xE0($s2)
.L23D8:
/* 23D8 */ lw     $t5, 0x38($sp)
/* 23DC */ lw     $t6, 0x3C($sp)
/* 23E0 */ bnez   $t5, .L2414
/* 23E4 */ andi   $t7, $t6, 0x20
/* 23E8 */ bnel   $t7, $zero, .L2418
/* 23EC */ lw     $t9, 0x3C($sp)
/* 23F0 */ lw     $t9, GOT_voxPathAlloc($gp)
/* 23F4 */ addiu  $a0, $s0, 0x374
/* 23F8 */ jalr   $t9
/* 23FC */ nop
/* 2400 */ lw     $gp, 0x28($sp)
/* 2404 */ addiu  $t8, $zero, 0x4
/* 2408 */ addiu  $t0, $zero, 0x14
/* 240C */ sb     $t8, 0x372($s0)
/* 2410 */ sb     $t0, 0x373($s0)
.L2414:
/* 2414 */ lw     $t9, 0x3C($sp)
.L2418:
/* 2418 */ andi   $t1, $t9, 0x10
/* 241C */ beql   $t1, $zero, .L24E4
/* 2420 */ sw     $zero, 0x3F8($s0)
/* 2424 */ lw     $a0, 0x3F8($s0)
/* 2428 */ andi   $t2, $t9, 0x20
/* 242C */ bnez   $a0, .L245C
/* 2430 */ nop
/* 2434 */ bnez   $t2, .L245C
/* 2438 */ nop
/* 243C */ lw     $t9, GOT_mmAlloc($gp)
/* 2440 */ addiu  $a0, $zero, 0x108
/* 2444 */ addiu  $a1, $zero, 0x1A
/* 2448 */ jalr   $t9
/* 244C */ or     $a2, $zero, $zero
/* 2450 */ lw     $gp, 0x28($sp)
/* 2454 */ sw     $v0, 0x3F8($s0)
/* 2458 */ or     $a0, $v0, $zero
.L245C:
/* 245C */ beql   $a0, $zero, .L2480
/* 2460 */ lhu    $t4, 0x3E2($s0)
/* 2464 */ lw     $t9, GOT_bzero($gp)
/* 2468 */ addiu  $a1, $zero, 0x108
/* 246C */ jalr   $t9
/* 2470 */ nop
/* 2474 */ lw     $gp, 0x28($sp)
/* 2478 */ lw     $a0, 0x3F8($s0)
/* 247C */ lhu    $t4, 0x3E2($s0)
.L2480:
/* 2480 */ or     $a1, $s2, $zero
/* 2484 */ lui    $at, 0x4F80
/* 2488 */ mtc1   $t4, $f16
/* 248C */ bgez   $t4, .L24A0
/* 2490 */ cvt.s.w $f16, $f16
/* 2494 */ mtc1   $at, $f18
/* 2498 */ nop
/* 249C */ add.s  $f16, $f16, $f18
.L24A0:
/* 24A0 */ lw     $t5, GOT_gDLL_curves($gp)
/* 24A4 */ addiu  $t3, $zero, -0x1
/* 24A8 */ sw     $t3, 0x10($sp)
/* 24AC */ lw     $t5, 0x0($t5)
/* 24B0 */ mfc1   $a2, $f16
/* 24B4 */ addiu  $a3, $sp, 0x4C
/* 24B8 */ lw     $t6, 0x0($t5)
/* 24BC */ lw     $t9, 0x8C($t6)  # gDLL_curves[34]
/* 24C0 */ jalr   $t9
/* 24C4 */ nop
/* 24C8 */ bnez   $v0, .L24E4
/* 24CC */ lw     $gp, 0x28($sp)
/* 24D0 */ lhu    $t7, 0x3B2($s0)
/* 24D4 */ ori    $t8, $t7, 0x8
/* 24D8 */ b      .L24E4
/* 24DC */ sh     $t8, 0x3B2($s0)
/* 24E0 */ sw     $zero, 0x3F8($s0)
.L24E4:
/* 24E4 */ lw     $ra, 0x2C($sp)
/* 24E8 */ lw     $s0, 0x1C($sp)
/* 24EC */ lw     $s1, 0x20($sp)
/* 24F0 */ lw     $s2, 0x24($sp)
/* 24F4 */ jr     $ra
/* 24F8 */ addiu  $sp, $sp, 0x50

# Stops sounds and frees path and curve.
# export 15
glabel baddiecontrolFree
/* 24FC */ lui    $gp, 0x0
/* 2500 */ ori    $gp, $gp, 0x0
/* 2504 */ nop
/* 2508 */ addiu  $sp, $sp, -0x28
/* 250C */ sw     $s0, 0x1C($sp)
/* 2510 */ or     $s0, $a1, $zero
/* 2514 */ sw     $ra, 0x24($sp)
/* 2518 */ sw     $gp, 0x20($sp)
/* 251C */ sw     $a0, 0x28($sp)
/* 2520 */ sw     $a2, 0x30($sp)
/* 2524 */ lw     $a3, 0x3A8($s0)
/* 2528 */ beql   $a3, $zero, .L2554
/* 252C */ lbu    $t8, 0x3B0($s0)
/* 2530 */ lw     $t6, GOT_gDLL_amsfx($gp)
/* 2534 */ or     $a0, $a3, $zero
/* 2538 */ lw     $t6, 0x0($t6)
/* 253C */ lw     $t7, 0x0($t6)
/* 2540 */ lw     $t9, 0x1C($t7)  # gDLL_amsfx[6]
/* 2544 */ jalr   $t9
/* 2548 */ nop
/* 254C */ lw     $gp, 0x20($sp)
/* 2550 */ lbu    $t8, 0x3B0($s0)
.L2554:
/* 2554 */ lbu    $t0, 0x33($sp)
/* 2558 */ and    $t1, $t8, $t0
/* 255C */ bnez   $t1, .L25DC
/* 2560 */ nop
/* 2564 */ lh     $v0, 0x3A6($s0)
/* 2568 */ beql   $v0, $zero, .L25A4
/* 256C */ lh     $v0, 0x3A4($s0)
/* 2570 */ lw     $t2, GOT_gDLL_amseq2($gp)
/* 2574 */ sw     $zero, 0x10($sp)
/* 2578 */ lw     $a0, 0x28($sp)
/* 257C */ lw     $t2, 0x0($t2)
/* 2580 */ andi   $a1, $v0, 0xFFFF
/* 2584 */ or     $a2, $zero, $zero
/* 2588 */ lw     $t3, 0x0($t2)
/* 258C */ or     $a3, $zero, $zero
/* 2590 */ lw     $t9, 0x8($t3)  # gDLL_amseq2[1]
/* 2594 */ jalr   $t9
/* 2598 */ nop
/* 259C */ lw     $gp, 0x20($sp)
/* 25A0 */ lh     $v0, 0x3A4($s0)
.L25A4:
/* 25A4 */ beqz   $v0, .L25DC
/* 25A8 */ nop
/* 25AC */ lw     $t4, GOT_gDLL_amseq2($gp)
/* 25B0 */ sw     $zero, 0x10($sp)
/* 25B4 */ lw     $a0, 0x28($sp)
/* 25B8 */ lw     $t4, 0x0($t4)
/* 25BC */ andi   $a1, $v0, 0xFFFF
/* 25C0 */ or     $a2, $zero, $zero
/* 25C4 */ lw     $t5, 0x0($t4)
/* 25C8 */ or     $a3, $zero, $zero
/* 25CC */ lw     $t9, 0x8($t5)  # gDLL_amseq2[1]
/* 25D0 */ jalr   $t9
/* 25D4 */ nop
/* 25D8 */ lw     $gp, 0x20($sp)
.L25DC:
/* 25DC */ lw     $t9, GOT_voxPathFree($gp)
/* 25E0 */ addiu  $a0, $s0, 0x374
/* 25E4 */ jalr   $t9
/* 25E8 */ nop
/* 25EC */ lw     $a0, 0x3F8($s0)
/* 25F0 */ lw     $gp, 0x20($sp)
/* 25F4 */ beql   $a0, $zero, .L2614
/* 25F8 */ lw     $ra, 0x24($sp)
/* 25FC */ lw     $t9, GOT_mmFree($gp)
/* 2600 */ jalr   $t9
/* 2604 */ nop
/* 2608 */ lw     $gp, 0x20($sp)
/* 260C */ sw     $zero, 0x3F8($s0)
/* 2610 */ lw     $ra, 0x24($sp)
.L2614:
/* 2614 */ lw     $s0, 0x1C($sp)
/* 2618 */ addiu  $sp, $sp, 0x28
/* 261C */ jr     $ra
/* 2620 */ nop

# Creates the held object that belongs to a number.
# export 22
glabel baddiecontrolUpdateHeldObject
/* 2624 */ lui    $gp, 0x0
/* 2628 */ ori    $gp, $gp, 0x0
/* 262C */ nop
/* 2630 */ addiu  $sp, $sp, -0x48
/* 2634 */ sw     $s1, 0x24($sp)
/* 2638 */ sw     $s0, 0x20($sp)
/* 263C */ or     $s0, $a0, $zero
/* 2640 */ or     $s1, $a1, $zero
/* 2644 */ sw     $ra, 0x2C($sp)
/* 2648 */ sw     $gp, 0x28($sp)
/* 264C */ lw     $t7, GOT_data($gp)
/* 2650 */ addiu  $t6, $sp, 0x3C
/* 2654 */ addiu  $t7, $t7, %lo(data_2C)
/* 2658 */ lw     $at, 0x0($t7)
/* 265C */ lw     $t0, 0x4($t7)
/* 2660 */ sw     $at, 0x0($t6)
/* 2664 */ lhu    $at, 0x8($t7)
/* 2668 */ sw     $t0, 0x4($t6)
/* 266C */ sh     $at, 0x8($t6)
/* 2670 */ lb     $t1, 0x3BB($s1)
/* 2674 */ lb     $v1, 0x3B9($s1)
/* 2678 */ beql   $t1, $v1, .L2708
/* 267C */ lw     $ra, 0x2C($sp)
/* 2680 */ lbu    $t2, 0x36($s0)
/* 2684 */ beql   $t2, $zero, .L2708
/* 2688 */ lw     $ra, 0x2C($sp)
/* 268C */ lw     $a0, 0xC8($s0)
/* 2690 */ beqz   $a0, .L26B0
/* 2694 */ nop
/* 2698 */ lw     $t9, GOT_objFreeObject($gp)
/* 269C */ jalr   $t9
/* 26A0 */ nop
/* 26A4 */ lw     $gp, 0x28($sp)
/* 26A8 */ sw     $zero, 0xC8($s0)
/* 26AC */ lb     $v1, 0x3B9($s1)
.L26B0:
/* 26B0 */ blez   $v1, .L2700
/* 26B4 */ addiu  $a0, $zero, 0x18
/* 26B8 */ lw     $t9, GOT_objNewPlacement($gp)
/* 26BC */ sll    $t3, $v1, 1
/* 26C0 */ addiu  $t4, $sp, 0x3C
/* 26C4 */ addu   $t5, $t3, $t4
/* 26C8 */ jalr   $t9
/* 26CC */ lh     $a1, -0x2($t5)
/* 26D0 */ lw     $t9, 0x30($s0)
/* 26D4 */ lw     $gp, 0x28($sp)
/* 26D8 */ or     $a0, $v0, $zero
/* 26DC */ sw     $t9, 0x10($sp)
/* 26E0 */ lw     $t9, GOT_objSetupObject($gp)
/* 26E4 */ addiu  $a1, $zero, 0x4
/* 26E8 */ addiu  $a2, $zero, -0x1
/* 26EC */ jalr   $t9
/* 26F0 */ addiu  $a3, $zero, -0x1
/* 26F4 */ lw     $gp, 0x28($sp)
/* 26F8 */ sw     $v0, 0xC8($s0)
/* 26FC */ lb     $v1, 0x3B9($s1)
.L2700:
/* 2700 */ sb     $v1, 0x3BB($s1)
/* 2704 */ lw     $ra, 0x2C($sp)
.L2708:
/* 2708 */ lw     $s0, 0x20($sp)
/* 270C */ lw     $s1, 0x24($sp)
/* 2710 */ jr     $ra
/* 2714 */ addiu  $sp, $sp, 0x48

# Life left as a part of the full value.
# export 23
glabel baddiecontrolGetLifePart
/* 2718 */ lui    $gp, 0x0
/* 271C */ ori    $gp, $gp, 0x0
/* 2720 */ nop
/* 2724 */ lw     $v1, 0x4C($a0)
/* 2728 */ lw     $v0, 0xB8($a0)
/* 272C */ lbu    $a1, 0x32($v1)
/* 2730 */ beql   $a1, $zero, .L2764
/* 2734 */ mtc1   $zero, $f2
/* 2738 */ lb     $v1, 0x348($v0)
/* 273C */ sll    $t6, $a1, 2
/* 2740 */ beql   $v1, $zero, .L2764
/* 2744 */ mtc1   $zero, $f2
/* 2748 */ mtc1   $v1, $f4
/* 274C */ mtc1   $t6, $f8
/* 2750 */ cvt.s.w $f6, $f4
/* 2754 */ cvt.s.w $f10, $f8
/* 2758 */ b      .L2768
/* 275C */ div.s  $f2, $f6, $f10
/* 2760 */ mtc1   $zero, $f2
.L2764:
/* 2764 */ nop
.L2768:
/* 2768 */ mov.s  $f0, $f2
/* 276C */ jr     $ra
/* 2770 */ nop
/* 2774 */ nop
/* 2778 */ nop
/* 277C */ nop

dll_rodata
ro_0:
    .word 0x3BA3D70A  # 0.005f
ro_4:
    .word 0x461C4000  # 10000f
jtbl_8:
    .gpword .L1630
    .gpword .L1654
    .gpword .L1678
    .gpword .L169C
    .gpword .L16CC
    .gpword .L1784
    .gpword .L17A8
    .gpword .L17CC
    .gpword .L17F0
ro_2C:
    .word 0x443B8000  # 750f
ro_30:
    .word 0x3C23D70A  # 0.01f
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000

dll_data
data_0:
    .word 0x00000000  # 0f
data_4:
    .word 0x00000000
data_8:
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
data_14:
    .word 0x00000000
data_18:
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
data_24:
    .word 0x41C80000  # 25f
data_28:
    .word 0x00000002
data_2C:
    .word 0x00230069
    .word 0x00330064
    .word 0x001D0000
    .word 0x00000000
    .word 0x00000000

dll_bss
bss_0: .space 0x10
