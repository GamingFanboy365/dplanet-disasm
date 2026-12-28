# DLL 272 (id 0x803F): CFPrisonKey (objects: CFPrisonKey, CFPowerCrystal1, CFPowerCrystal2, CFPowerCrystal3, CFPowerRoomKey, CFExplosiveKey, WCSunStone, WCMoonStone ... (44))
# text 0x18F0, rodata 0x30, data 0x0, bss 0x0
.include "dll.inc"

dll_header 14, 1, 0
dll_ctor   CFPrisonKey_ctor
dll_dtor   CFPrisonKey_dtor
dll_export CFPrisonKey_setup  # 0
dll_export CFPrisonKey_control  # 1
dll_export CFPrisonKey_update  # 2
dll_export CFPrisonKey_print  # 3
dll_export CFPrisonKey_free  # 4
dll_export CFPrisonKey_getModelFlags  # 5
dll_export CFPrisonKey_getStateSize  # 6
dll_export CFPrisonKey_isCollected  # 7
dll_export CFPrisonKey_setPaused  # 8
dll_export CFPrisonKey_getHitZone  # 9
dll_export CFPrisonKey_throw  # 10
dll_export CFPrisonKey_setHidden  # 11
dll_export CFPrisonKey_isHidden  # 12
dll_export CFPrisonKey_setPosition  # 13
dll_header_end

dll_got
got_import objAddObjectType, 0x10
got_import objAllocMessages, 0x14
got_import bzero, 0x18
got_import bitTableGet, 0x1C
got_import gDLL_amsfx, 0x20
got_import gDLL_partfx, 0x24
got_import gDLL_newlfx, 0x28
got_import D_8008C958, 0x2C
got_import objFreeObject, 0x30
got_import gDLL_newday, 0x34
got_import D_8008C950, 0x38
got_import objPopMessage, 0x3C
got_import objGetPlayer, 0x40
got_import vec3fDistanceXZ, 0x44
got_import gDLL_expgfx, 0x48
got_import gDLL_animseq, 0x4C
got_import objSendMessage, 0x50
got_import bitTableSet, 0x54
got_import objSetNextTint, 0x58
got_import objDrawModel, 0x5C
got_import objFreeObjectType, 0x60
got_import mathSinF, 0x64
got_import mathCosF, 0x68
got_func   CFPrisonKey_throw, 0x6C
got_import shadowSetChanged, 0x70
got_import shadowGetStrength, 0x74
got_import mathRnd, 0x78
got_import hitTrackGetHeights, 0x7C
got_import sqrtf, 0x80
got_import objMove, 0x84
got_import objGetSidekick, 0x88
got_import bitTableIncrement, 0x8C
got_import hitsFindZone, 0x90
got_import mapSaveObjectPosition, 0x94
dll_gp_relocs
    .word CFPrisonKey_setup
    .word CFPrisonKey_control
    .word CFPrisonKey_print
    .word CFPrisonKey_free
    .word CFPrisonKey_seqCallback
    .word CFPrisonKey_animate
    .word CFPrisonKey_bounce
    .word CFPrisonKey_collect
    .word CFPrisonKey_getHitZone
    .word CFPrisonKey_setPosition
dll_data_relocs
dll_got_end

dll_text

glabel CFPrisonKey_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel CFPrisonKey_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel CFPrisonKey_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x80
/* 0028 */ sw     $s2, 0x2C($sp)
/* 002C */ sw     $s0, 0x24($sp)
/* 0030 */ or     $s0, $a0, $zero
/* 0034 */ or     $s2, $a1, $zero
/* 0038 */ sw     $ra, 0x34($sp)
/* 003C */ sw     $gp, 0x30($sp)
/* 0040 */ sw     $s1, 0x28($sp)
/* 0044 */ sw     $a2, 0x88($sp)
/* 0048 */ lw     $t9, GOT_objAddObjectType($gp)
/* 004C */ lw     $s1, 0xB8($s0)
/* 0050 */ or     $a0, $s0, $zero
/* 0054 */ jalr   $t9
/* 0058 */ addiu  $a1, $zero, 0x5
/* 005C */ lw     $gp, 0x30($sp)
/* 0060 */ or     $a0, $s0, $zero
/* 0064 */ addiu  $a1, $zero, 0x2
/* 0068 */ lw     $t9, GOT_objAllocMessages($gp)
/* 006C */ jalr   $t9
/* 0070 */ nop
/* 0074 */ lbu    $t6, 0x1B($s2)
/* 0078 */ lw     $gp, 0x30($sp)
/* 007C */ lw     $t2, 0x50($s0)
/* 0080 */ sll    $t7, $t6, 8
/* 0084 */ sh     $t7, 0x0($s0)
/* 0088 */ lbu    $t8, 0x22($s2)
/* 008C */ lw     $t3, GOT_text($gp)
/* 0090 */ lhu    $t5, 0xB0($s0)
/* 0094 */ sll    $t9, $t8, 8
/* 0098 */ sh     $t9, 0x2($s0)
/* 009C */ lbu    $t0, 0x23($s2)
/* 00A0 */ addiu  $t3, $t3, %lo(CFPrisonKey_seqCallback)
/* 00A4 */ ori    $t6, $t5, 0x2000
/* 00A8 */ sll    $t1, $t0, 8
/* 00AC */ sh     $t1, 0x4($s0)
/* 00B0 */ lwc1   $f4, 0x4($t2)
/* 00B4 */ sw     $t3, 0xBC($s0)
/* 00B8 */ or     $a0, $s1, $zero
/* 00BC */ swc1   $f4, 0x8($s0)
/* 00C0 */ lbu    $t4, 0x26($s2)
/* 00C4 */ sh     $t6, 0xB0($s0)
/* 00C8 */ addiu  $a1, $zero, 0x44
/* 00CC */ sb     $t4, 0xAD($s0)
/* 00D0 */ lw     $t9, GOT_bzero($gp)
/* 00D4 */ jalr   $t9
/* 00D8 */ nop
/* 00DC */ lb     $t7, 0x19($s2)
/* 00E0 */ lw     $gp, 0x30($sp)
/* 00E4 */ addiu  $t9, $zero, -0x2
/* 00E8 */ sb     $t7, 0x10($s1)
/* 00EC */ lbu    $t8, 0x1A($s2)
/* 00F0 */ addiu  $t0, $zero, 0x3C
/* 00F4 */ sb     $zero, 0x13($s1)
/* 00F8 */ sw     $t9, 0x1C($s1)
/* 00FC */ sb     $zero, 0x21($s1)
/* 0100 */ sb     $t0, 0x20($s1)
/* 0104 */ sb     $t8, 0x11($s1)
/* 0108 */ lh     $t1, 0x24($s2)
/* 010C */ addiu  $at, $zero, -0x1
/* 0110 */ sh     $t1, 0x18($s1)
/* 0114 */ lw     $t2, 0x14($s2)
/* 0118 */ lh     $a0, 0x18($s1)
/* 011C */ sw     $t2, 0x24($s1)
/* 0120 */ lwc1   $f6, 0xC($s0)
/* 0124 */ swc1   $f6, 0x28($s1)
/* 0128 */ lwc1   $f8, 0x10($s0)
/* 012C */ swc1   $f8, 0x2C($s1)
/* 0130 */ lwc1   $f10, 0x14($s0)
/* 0134 */ swc1   $f10, 0x30($s1)
/* 0138 */ lbu    $t3, 0x27($s2)
/* 013C */ beq    $a0, $at, .L15C
/* 0140 */ sb     $t3, 0x3A($s1)
/* 0144 */ lw     $t9, GOT_bitTableGet($gp)
/* 0148 */ jalr   $t9
/* 014C */ nop
/* 0150 */ lw     $gp, 0x30($sp)
/* 0154 */ sltiu  $t4, $v0, 0x1
/* 0158 */ sb     $t4, 0x22($s1)
.L15C:
/* 015C */ lh     $t5, 0x1C($s2)
/* 0160 */ addiu  $at, $zero, -0x1
/* 0164 */ sh     $t5, 0x14($s1)
/* 0168 */ lh     $a0, 0x14($s1)
/* 016C */ beql   $a0, $at, .L190
/* 0170 */ sw     $zero, 0xDC($s0)
/* 0174 */ lw     $t9, GOT_bitTableGet($gp)
/* 0178 */ jalr   $t9
/* 017C */ nop
/* 0180 */ lw     $gp, 0x30($sp)
/* 0184 */ b      .L190
/* 0188 */ sw     $v0, 0xDC($s0)
/* 018C */ sw     $zero, 0xDC($s0)
.L190:
/* 0190 */ lw     $t6, 0xDC($s0)
/* 0194 */ bnel   $t6, $zero, .L41C
/* 0198 */ lw     $ra, 0x34($sp)
/* 019C */ lw     $t7, 0x50($s0)
/* 01A0 */ lw     $t8, 0x18($t7)
/* 01A4 */ sw     $t8, 0x78($sp)
/* 01A8 */ beqz   $t8, .L260
/* 01AC */ or     $t9, $t8, $zero
/* 01B0 */ lh     $t0, 0x2($t8)
/* 01B4 */ addiu  $at, $zero, 0x40
/* 01B8 */ lw     $t1, 0x88($sp)
/* 01BC */ bnel   $t0, $at, .L264
/* 01C0 */ lw     $t7, 0x78($sp)
/* 01C4 */ bnel   $t1, $zero, .L208
/* 01C8 */ addiu  $v1, $zero, 0xA
/* 01CC */ lw     $t2, GOT_gDLL_amsfx($gp)
/* 01D0 */ sw     $zero, 0x10($sp)
/* 01D4 */ sw     $zero, 0x14($sp)
/* 01D8 */ lw     $t2, 0x0($t2)
/* 01DC */ sw     $zero, 0x18($sp)
/* 01E0 */ or     $a0, $s0, $zero
/* 01E4 */ lw     $t3, 0x0($t2)
/* 01E8 */ addiu  $a1, $zero, 0x8E
/* 01EC */ addiu  $a2, $zero, 0x7F
/* 01F0 */ lw     $t9, 0xC($t3)  # gDLL_amsfx[2]
/* 01F4 */ or     $a3, $zero, $zero
/* 01F8 */ jalr   $t9
/* 01FC */ nop
/* 0200 */ lw     $gp, 0x30($sp)
/* 0204 */ addiu  $v1, $zero, 0xA
.L208:
/* 0208 */ lw     $t5, GOT_gDLL_partfx($gp)
/* 020C */ addiu  $t4, $zero, -0x1
/* 0210 */ sw     $t4, 0x10($sp)
/* 0214 */ lw     $t5, 0x0($t5)
/* 0218 */ sw     $zero, 0x14($sp)
/* 021C */ sw     $v1, 0x4C($sp)
/* 0220 */ lw     $t6, 0x0($t5)
/* 0224 */ or     $a0, $s0, $zero
/* 0228 */ addiu  $a1, $zero, 0x42
/* 022C */ lw     $t9, 0x8($t6)  # gDLL_partfx[1]
/* 0230 */ or     $a2, $zero, $zero
/* 0234 */ addiu  $a3, $zero, 0x4
/* 0238 */ jalr   $t9
/* 023C */ nop
/* 0240 */ lw     $v1, 0x4C($sp)
/* 0244 */ lw     $gp, 0x30($sp)
/* 0248 */ addiu  $v1, $v1, -0x1
/* 024C */ bnez   $v1, .L208
/* 0250 */ nop
/* 0254 */ lw     $at, GOT_ro($gp)
/* 0258 */ lwc1   $f16, %lo(ro_0)($at)
/* 025C */ swc1   $f16, 0x28($s0)
.L260:
/* 0260 */ lw     $t7, 0x78($sp)
.L264:
/* 0264 */ lui    $at, 0x4170
/* 0268 */ addiu  $t4, $zero, 0x19
/* 026C */ beql   $t7, $zero, .L290
/* 0270 */ mtc1   $at, $f6
/* 0274 */ lb     $t8, 0x8($t7)
/* 0278 */ mtc1   $t8, $f18
/* 027C */ nop
/* 0280 */ cvt.s.w $f4, $f18
/* 0284 */ b      .L298
/* 0288 */ swc1   $f4, 0x8($s1)
/* 028C */ mtc1   $at, $f6
.L290:
/* 0290 */ nop
/* 0294 */ swc1   $f6, 0x8($s1)
.L298:
/* 0298 */ lw     $v0, 0x50($s0)
/* 029C */ lw     $v1, 0x40($v0)
/* 02A0 */ beql   $v1, $zero, .L2C8
/* 02A4 */ lbu    $t2, 0x87($v0)
/* 02A8 */ lbu    $t0, 0xC($v1)
/* 02AC */ sll    $t1, $t0, 2
/* 02B0 */ mtc1   $t1, $f8
/* 02B4 */ nop
/* 02B8 */ cvt.s.w $f10, $f8
/* 02BC */ swc1   $f10, 0x8($s1)
/* 02C0 */ lw     $v0, 0x50($s0)
/* 02C4 */ lbu    $t2, 0x87($v0)
.L2C8:
/* 02C8 */ andi   $t3, $t2, 0x10
/* 02CC */ beql   $t3, $zero, .L3A8
/* 02D0 */ lw     $v0, 0x64($s0)
/* 02D4 */ sb     $t4, 0x62($sp)
/* 02D8 */ sh     $zero, 0x5E($sp)
/* 02DC */ sb     $zero, 0x65($sp)
/* 02E0 */ sb     $zero, 0x66($sp)
/* 02E4 */ sb     $zero, 0x67($sp)
/* 02E8 */ lw     $t5, 0x50($s0)
/* 02EC */ ori    $t1, $zero, 0xFFFE
/* 02F0 */ addiu  $t2, $zero, 0x54
/* 02F4 */ lbu    $t6, 0x89($t5)
/* 02F8 */ addiu  $t3, $zero, 0x25
/* 02FC */ addiu  $t4, $zero, 0xFF
/* 0300 */ sb     $t6, 0x68($sp)
/* 0304 */ lw     $t9, 0x50($s0)
/* 0308 */ or     $a0, $s0, $zero
/* 030C */ or     $a1, $s0, $zero
/* 0310 */ lbu    $t7, 0x8A($t9)
/* 0314 */ addiu  $a2, $sp, 0x50
/* 0318 */ or     $a3, $zero, $zero
/* 031C */ sb     $t7, 0x69($sp)
/* 0320 */ lw     $t8, 0x50($s0)
/* 0324 */ lbu    $t0, 0x8B($t8)
/* 0328 */ sh     $t1, 0x60($sp)
/* 032C */ sb     $zero, 0x6B($sp)
/* 0330 */ sb     $zero, 0x6C($sp)
/* 0334 */ sh     $zero, 0x50($sp)
/* 0338 */ sh     $zero, 0x52($sp)
/* 033C */ sh     $zero, 0x58($sp)
/* 0340 */ sh     $zero, 0x56($sp)
/* 0344 */ sh     $zero, 0x54($sp)
/* 0348 */ sh     $t2, 0x5A($sp)
/* 034C */ sh     $t3, 0x5C($sp)
/* 0350 */ sb     $t4, 0x6D($sp)
/* 0354 */ sb     $zero, 0x6E($sp)
/* 0358 */ sb     $t0, 0x6A($sp)
/* 035C */ lw     $t5, 0x50($s0)
/* 0360 */ lw     $t8, GOT_gDLL_newlfx($gp)
/* 0364 */ lbu    $t6, 0x8D($t5)
/* 0368 */ lw     $t8, 0x0($t8)
/* 036C */ sb     $t6, 0x6F($sp)
/* 0370 */ lw     $t9, 0x50($s0)
/* 0374 */ lbu    $t7, 0x8C($t9)
/* 0378 */ sb     $zero, 0x71($sp)
/* 037C */ sw     $zero, 0x14($sp)
/* 0380 */ sw     $zero, 0x10($sp)
/* 0384 */ sb     $t7, 0x70($sp)
/* 0388 */ lw     $t0, 0x0($t8)
/* 038C */ lw     $t9, 0x4($t0)  # gDLL_newlfx[0]
/* 0390 */ jalr   $t9
/* 0394 */ nop
/* 0398 */ lhu    $t1, 0x60($sp)
/* 039C */ lw     $gp, 0x30($sp)
/* 03A0 */ sb     $t1, 0xD6($s0)
/* 03A4 */ lw     $v0, 0x64($s0)
.L3A8:
/* 03A8 */ addiu  $t2, $zero, 0x810
/* 03AC */ beql   $v0, $zero, .L3E4
/* 03B0 */ lw     $t5, 0x50($s0)
/* 03B4 */ sw     $t2, 0x30($v0)
/* 03B8 */ lh     $v1, 0x46($s0)
/* 03BC */ addiu  $at, $zero, 0x49
/* 03C0 */ beq    $v1, $at, .L3D0
/* 03C4 */ addiu  $at, $zero, 0x272
/* 03C8 */ bnel   $v1, $at, .L3E4
/* 03CC */ lw     $t5, 0x50($s0)
.L3D0:
/* 03D0 */ lw     $v0, 0x64($s0)
/* 03D4 */ lw     $t3, 0x30($v0)
/* 03D8 */ ori    $t4, $t3, 0x400
/* 03DC */ sw     $t4, 0x30($v0)
/* 03E0 */ lw     $t5, 0x50($s0)
.L3E4:
/* 03E4 */ lw     $t6, 0x44($t5)
/* 03E8 */ sll    $t7, $t6, 15
/* 03EC */ bgezl  $t7, .L41C
/* 03F0 */ lw     $ra, 0x34($sp)
/* 03F4 */ lbu    $t8, 0x3A($s1)
/* 03F8 */ beql   $t8, $zero, .L41C
/* 03FC */ lw     $ra, 0x34($sp)
/* 0400 */ lbu    $t0, 0x28($s2)
/* 0404 */ sb     $t0, 0x3C($s1)
/* 0408 */ lbu    $t9, 0x29($s2)
/* 040C */ sb     $t9, 0x3D($s1)
/* 0410 */ lbu    $t1, 0x2A($s2)
/* 0414 */ sb     $t1, 0x3E($s1)
/* 0418 */ lw     $ra, 0x34($sp)
.L41C:
/* 041C */ lw     $s0, 0x24($sp)
/* 0420 */ lw     $s1, 0x28($sp)
/* 0424 */ lw     $s2, 0x2C($sp)
/* 0428 */ jr     $ra
/* 042C */ addiu  $sp, $sp, 0x80

# export 1
glabel CFPrisonKey_control
/* 0430 */ lui    $gp, 0x0
/* 0434 */ ori    $gp, $gp, 0x0
/* 0438 */ nop
/* 043C */ addiu  $sp, $sp, -0x60
/* 0440 */ sw     $s0, 0x20($sp)
/* 0444 */ mtc1   $zero, $f2
/* 0448 */ or     $s0, $a0, $zero
/* 044C */ sw     $ra, 0x2C($sp)
/* 0450 */ sw     $gp, 0x28($sp)
/* 0454 */ sw     $s1, 0x24($sp)
/* 0458 */ lw     $t6, 0x4C($s0)
/* 045C */ lw     $s1, 0xB8($s0)
/* 0460 */ lui    $at, 0x3F80
/* 0464 */ sw     $t6, 0x58($sp)
/* 0468 */ lw     $t7, 0x50($s0)
/* 046C */ mtc1   $at, $f4
/* 0470 */ lw     $t8, 0x18($t7)
/* 0474 */ swc1   $f4, 0x38($sp)
/* 0478 */ sw     $t8, 0x4C($sp)
/* 047C */ lwc1   $f0, 0xC($s1)
/* 0480 */ c.eq.s $f2, $f0
/* 0484 */ nop
/* 0488 */ bc1t   .L4D4
/* 048C */ nop
/* 0490 */ lw     $at, GOT_D_8008C958($gp)
/* 0494 */ lwc1   $f6, 0x0($at)
/* 0498 */ sub.s  $f8, $f0, $f6
/* 049C */ swc1   $f8, 0xC($s1)
/* 04A0 */ lwc1   $f10, 0xC($s1)
/* 04A4 */ c.le.s $f10, $f2
/* 04A8 */ nop
/* 04AC */ bc1fl  .L984
/* 04B0 */ lw     $ra, 0x2C($sp)
/* 04B4 */ lw     $t9, GOT_objFreeObject($gp)
/* 04B8 */ or     $a0, $s0, $zero
/* 04BC */ jalr   $t9
/* 04C0 */ nop
/* 04C4 */ mtc1   $zero, $f2
/* 04C8 */ lw     $gp, 0x28($sp)
/* 04CC */ b      .L980
/* 04D0 */ swc1   $f2, 0xC($s1)
.L4D4:
/* 04D4 */ lw     $t9, GOT_gDLL_newday($gp)
/* 04D8 */ addiu  $a0, $sp, 0x38
/* 04DC */ lw     $t9, 0x0($t9)
/* 04E0 */ lw     $t0, 0x0($t9)
/* 04E4 */ lw     $t9, 0x18($t0)  # gDLL_newday[5]
/* 04E8 */ jalr   $t9
/* 04EC */ nop
/* 04F0 */ lbu    $t1, 0xAF($s0)
/* 04F4 */ lw     $gp, 0x28($sp)
/* 04F8 */ addiu  $at, $zero, -0x1
/* 04FC */ ori    $t2, $t1, 0x8
/* 0500 */ sb     $t2, 0xAF($s0)
/* 0504 */ lh     $a0, 0x18($s1)
/* 0508 */ beql   $a0, $at, .L52C
/* 050C */ lbu    $t4, 0x22($s1)
/* 0510 */ lw     $t9, GOT_bitTableGet($gp)
/* 0514 */ jalr   $t9
/* 0518 */ nop
/* 051C */ lw     $gp, 0x28($sp)
/* 0520 */ sltiu  $t3, $v0, 0x1
/* 0524 */ sb     $t3, 0x22($s1)
/* 0528 */ lbu    $t4, 0x22($s1)
.L52C:
/* 052C */ bnel   $t4, $zero, .L984
/* 0530 */ lw     $ra, 0x2C($sp)
/* 0534 */ lbu    $t5, 0x13($s1)
/* 0538 */ bnel   $t5, $zero, .L984
/* 053C */ lw     $ra, 0x2C($sp)
/* 0540 */ lw     $v0, 0xE0($s0)
/* 0544 */ or     $a0, $s0, $zero
/* 0548 */ beqz   $v0, .L5A0
/* 054C */ nop
/* 0550 */ lw     $at, GOT_D_8008C958($gp)
/* 0554 */ lwc1   $f16, 0x0($at)
/* 0558 */ lui    $at, 0x4040
/* 055C */ mtc1   $at, $f18
/* 0560 */ nop
/* 0564 */ mul.s  $f4, $f16, $f18
/* 0568 */ trunc.w.s $f6, $f4
/* 056C */ mfc1   $t7, $f6
/* 0570 */ nop
/* 0574 */ sll    $t8, $t7, 16
/* 0578 */ sra    $t0, $t8, 16
/* 057C */ subu   $t9, $v0, $t0
/* 0580 */ bgtz   $t9, .L5A0
/* 0584 */ sw     $t9, 0xE0($s0)
/* 0588 */ lw     $t9, GOT_objFreeObject($gp)
/* 058C */ or     $a0, $s0, $zero
/* 0590 */ jalr   $t9
/* 0594 */ nop
/* 0598 */ b      .L980
/* 059C */ lw     $gp, 0x28($sp)
.L5A0:
/* 05A0 */ lw     $t3, GOT_D_8008C950($gp)
/* 05A4 */ lb     $t2, 0x20($s1)
/* 05A8 */ lbu    $t3, 0x0($t3)
/* 05AC */ subu   $t4, $t2, $t3
/* 05B0 */ sb     $t4, 0x20($s1)
/* 05B4 */ lb     $t5, 0x20($s1)
/* 05B8 */ bgez   $t5, .L5C4
/* 05BC */ nop
/* 05C0 */ sb     $zero, 0x20($s1)
.L5C4:
/* 05C4 */ lw     $t9, GOT_objPopMessage($gp)
/* 05C8 */ addiu  $a1, $sp, 0x44
/* 05CC */ addiu  $a2, $sp, 0x54
/* 05D0 */ jalr   $t9
/* 05D4 */ or     $a3, $zero, $zero
/* 05D8 */ beqz   $v0, .L630
/* 05DC */ lw     $gp, 0x28($sp)
.L5E0:
/* 05E0 */ lw     $t6, 0x44($sp)
/* 05E4 */ lui    $at, 0x7
/* 05E8 */ ori    $at, $at, 0xB
/* 05EC */ bne    $t6, $at, .L610
/* 05F0 */ or     $a0, $s0, $zero
/* 05F4 */ lw     $t9, GOT_text($gp)
/* 05F8 */ lui    $at, 0x4334
/* 05FC */ mtc1   $at, $f8
/* 0600 */ addiu  $t9, $t9, %lo(CFPrisonKey_collect)
/* 0604 */ jalr   $t9
/* 0608 */ swc1   $f8, 0xC($s1)
/* 060C */ lw     $gp, 0x28($sp)
.L610:
/* 0610 */ lw     $t9, GOT_objPopMessage($gp)
/* 0614 */ or     $a0, $s0, $zero
/* 0618 */ addiu  $a1, $sp, 0x44
/* 061C */ addiu  $a2, $sp, 0x54
/* 0620 */ jalr   $t9
/* 0624 */ or     $a3, $zero, $zero
/* 0628 */ bnez   $v0, .L5E0
/* 062C */ lw     $gp, 0x28($sp)
.L630:
/* 0630 */ lh     $t7, 0x46($s0)
/* 0634 */ addiu  $at, $zero, 0x319
/* 0638 */ bnel   $t7, $at, .L67C
/* 063C */ lh     $t2, 0x6($s0)
/* 0640 */ lh     $v0, 0x40($s1)
/* 0644 */ beql   $v0, $zero, .L67C
/* 0648 */ lh     $t2, 0x6($s0)
/* 064C */ lw     $t8, GOT_D_8008C950($gp)
/* 0650 */ addiu  $t1, $zero, 0xFF
/* 0654 */ lbu    $t8, 0x0($t8)
/* 0658 */ subu   $t0, $v0, $t8
/* 065C */ sh     $t0, 0x40($s1)
/* 0660 */ lh     $t9, 0x40($s1)
/* 0664 */ bgtzl  $t9, .L67C
/* 0668 */ lh     $t2, 0x6($s0)
/* 066C */ sh     $zero, 0x40($s1)
/* 0670 */ sb     $t1, 0x36($s0)
/* 0674 */ sw     $zero, 0xDC($s0)
/* 0678 */ lh     $t2, 0x6($s0)
.L67C:
/* 067C */ andi   $t3, $t2, 0x4000
/* 0680 */ bnel   $t3, $zero, .L984
/* 0684 */ lw     $ra, 0x2C($sp)
/* 0688 */ lw     $t4, 0xDC($s0)
/* 068C */ beql   $t4, $zero, .L6DC
/* 0690 */ lbu    $t7, 0xAF($s0)
/* 0694 */ lw     $v0, 0x54($s0)
/* 0698 */ beql   $v0, $zero, .L6B0
/* 069C */ lh     $a0, 0x14($s1)
/* 06A0 */ lh     $t5, 0x58($v0)
/* 06A4 */ ori    $t6, $t5, 0x100
/* 06A8 */ sh     $t6, 0x58($v0)
/* 06AC */ lh     $a0, 0x14($s1)
.L6B0:
/* 06B0 */ addiu  $at, $zero, -0x1
/* 06B4 */ beql   $a0, $at, .L984
/* 06B8 */ lw     $ra, 0x2C($sp)
/* 06BC */ lw     $t9, GOT_bitTableGet($gp)
/* 06C0 */ jalr   $t9
/* 06C4 */ nop
/* 06C8 */ bnez   $v0, .L980
/* 06CC */ lw     $gp, 0x28($sp)
/* 06D0 */ b      .L980
/* 06D4 */ sw     $zero, 0xDC($s0)
/* 06D8 */ lbu    $t7, 0xAF($s0)
.L6DC:
/* 06DC */ lw     $t9, GOT_text($gp)
/* 06E0 */ or     $a0, $s0, $zero
/* 06E4 */ andi   $t8, $t7, 0xFFF7
/* 06E8 */ addiu  $t9, $t9, %lo(CFPrisonKey_animate)
/* 06EC */ jalr   $t9
/* 06F0 */ sb     $t8, 0xAF($s0)
/* 06F4 */ lbu    $t0, 0x21($s1)
/* 06F8 */ lw     $gp, 0x28($sp)
/* 06FC */ beqz   $t0, .L71C
/* 0700 */ nop
/* 0704 */ lw     $t9, GOT_text($gp)
/* 0708 */ or     $a0, $s0, $zero
/* 070C */ addiu  $t9, $t9, %lo(CFPrisonKey_bounce)
/* 0710 */ jalr   $t9
/* 0714 */ nop
/* 0718 */ lw     $gp, 0x28($sp)
.L71C:
/* 071C */ lw     $t9, GOT_objGetPlayer($gp)
/* 0720 */ jalr   $t9
/* 0724 */ nop
/* 0728 */ beqz   $v0, .L980
/* 072C */ lw     $gp, 0x28($sp)
/* 0730 */ lbu    $t9, 0x3B($s1)
/* 0734 */ andi   $t1, $t9, 0x1
/* 0738 */ bnel   $t1, $zero, .L984
/* 073C */ lw     $ra, 0x2C($sp)
/* 0740 */ lw     $t2, 0x50($s0)
/* 0744 */ lw     $t3, 0x18($t2)
/* 0748 */ beql   $t3, $zero, .L984
/* 074C */ lw     $ra, 0x2C($sp)
/* 0750 */ lw     $t9, GOT_vec3fDistanceXZ($gp)
/* 0754 */ addiu  $a0, $s0, 0x18
/* 0758 */ addiu  $a1, $v0, 0x18
/* 075C */ jalr   $t9
/* 0760 */ sw     $v0, 0x50($sp)
/* 0764 */ swc1   $f0, 0x48($sp)
/* 0768 */ lwc1   $f10, 0x8($s1)
/* 076C */ lw     $gp, 0x28($sp)
/* 0770 */ c.lt.s $f0, $f10
/* 0774 */ nop
/* 0778 */ bc1fl  .L97C
/* 077C */ lwc1   $f18, 0x48($sp)
/* 0780 */ lb     $t4, 0x20($s1)
/* 0784 */ bnel   $t4, $zero, .L97C
/* 0788 */ lwc1   $f18, 0x48($sp)
/* 078C */ lh     $v0, 0x46($s0)
/* 0790 */ addiu  $at, $zero, 0xB
/* 0794 */ beq    $v0, $at, .L7CC
/* 0798 */ addiu  $at, $zero, 0x49
/* 079C */ beq    $v0, $at, .L8F0
/* 07A0 */ addiu  $at, $zero, 0x272
/* 07A4 */ beq    $v0, $at, .L8F0
/* 07A8 */ addiu  $at, $zero, 0x2DA
/* 07AC */ beq    $v0, $at, .L8F0
/* 07B0 */ addiu  $at, $zero, 0x319
/* 07B4 */ beq    $v0, $at, .L8F0
/* 07B8 */ addiu  $at, $zero, 0x3CD
/* 07BC */ beql   $v0, $at, .L8F4
/* 07C0 */ lbu    $t6, 0x3B($s1)
/* 07C4 */ b      .L918
/* 07C8 */ lbu    $t0, 0xAF($s0)
.L7CC:
/* 07CC */ lbu    $t5, 0x3B($s1)
/* 07D0 */ lw     $t7, GOT_gDLL_expgfx($gp)
/* 07D4 */ or     $a0, $s0, $zero
/* 07D8 */ ori    $t6, $t5, 0x1
/* 07DC */ sb     $t6, 0x3B($s1)
/* 07E0 */ lw     $t7, 0x0($t7)
/* 07E4 */ lw     $t8, 0x0($t7)
/* 07E8 */ lw     $t9, 0x18($t8)  # gDLL_expgfx[5]
/* 07EC */ jalr   $t9
/* 07F0 */ nop
/* 07F4 */ lw     $gp, 0x28($sp)
/* 07F8 */ addiu  $v1, $zero, 0xA
.L7FC:
/* 07FC */ lw     $t1, GOT_gDLL_partfx($gp)
/* 0800 */ addiu  $t0, $zero, -0x1
/* 0804 */ sw     $t0, 0x10($sp)
/* 0808 */ lw     $t1, 0x0($t1)
/* 080C */ sw     $zero, 0x14($sp)
/* 0810 */ sw     $v1, 0x3C($sp)
/* 0814 */ lw     $t2, 0x0($t1)
/* 0818 */ or     $a0, $s0, $zero
/* 081C */ addiu  $a1, $zero, 0x549
/* 0820 */ lw     $t9, 0x8($t2)  # gDLL_partfx[1]
/* 0824 */ or     $a2, $zero, $zero
/* 0828 */ addiu  $a3, $zero, 0x1
/* 082C */ jalr   $t9
/* 0830 */ nop
/* 0834 */ lw     $v1, 0x3C($sp)
/* 0838 */ lw     $gp, 0x28($sp)
/* 083C */ addiu  $v1, $v1, -0x1
/* 0840 */ bnez   $v1, .L7FC
/* 0844 */ nop
/* 0848 */ lw     $t9, GOT_bitTableGet($gp)
/* 084C */ addiu  $a0, $zero, 0x90E
/* 0850 */ jalr   $t9
/* 0854 */ nop
/* 0858 */ bnez   $v0, .L8CC
/* 085C */ lw     $gp, 0x28($sp)
/* 0860 */ lw     $t4, GOT_gDLL_animseq($gp)
/* 0864 */ lw     $t3, 0x4C($sp)
/* 0868 */ or     $a1, $zero, $zero
/* 086C */ lw     $t4, 0x0($t4)
/* 0870 */ or     $a2, $zero, $zero
/* 0874 */ lh     $a0, 0x6($t3)
/* 0878 */ lw     $t5, 0x0($t4)
/* 087C */ lw     $t9, 0x7C($t5)  # gDLL_animseq[30]
/* 0880 */ jalr   $t9
/* 0884 */ nop
/* 0888 */ lw     $gp, 0x28($sp)
/* 088C */ lui    $a1, 0x7
/* 0890 */ sw     $zero, 0x44($sp)
/* 0894 */ lw     $t9, GOT_objSendMessage($gp)
/* 0898 */ ori    $a1, $a1, 0xA
/* 089C */ lw     $a0, 0x50($sp)
/* 08A0 */ or     $a2, $s0, $zero
/* 08A4 */ jalr   $t9
/* 08A8 */ or     $a3, $zero, $zero
/* 08AC */ lw     $gp, 0x28($sp)
/* 08B0 */ addiu  $a0, $zero, 0x90E
/* 08B4 */ addiu  $a1, $zero, 0x1
/* 08B8 */ lw     $t9, GOT_bitTableSet($gp)
/* 08BC */ jalr   $t9
/* 08C0 */ nop
/* 08C4 */ b      .L978
/* 08C8 */ lw     $gp, 0x28($sp)
.L8CC:
/* 08CC */ lw     $t9, GOT_text($gp)
/* 08D0 */ lui    $at, 0x4334
/* 08D4 */ mtc1   $at, $f16
/* 08D8 */ addiu  $t9, $t9, %lo(CFPrisonKey_collect)
/* 08DC */ or     $a0, $s0, $zero
/* 08E0 */ jalr   $t9
/* 08E4 */ swc1   $f16, 0xC($s1)
/* 08E8 */ b      .L978
/* 08EC */ lw     $gp, 0x28($sp)
.L8F0:
/* 08F0 */ lbu    $t6, 0x3B($s1)
.L8F4:
/* 08F4 */ lw     $t9, GOT_text($gp)
/* 08F8 */ or     $a0, $s0, $zero
/* 08FC */ ori    $t7, $t6, 0x1
/* 0900 */ addiu  $t9, $t9, %lo(CFPrisonKey_collect)
/* 0904 */ jalr   $t9
/* 0908 */ sb     $t7, 0x3B($s1)
/* 090C */ b      .L978
/* 0910 */ lw     $gp, 0x28($sp)
/* 0914 */ lbu    $t0, 0xAF($s0)
.L918:
/* 0918 */ lw     $t8, 0x58($sp)
/* 091C */ andi   $t1, $t0, 0x1
/* 0920 */ beqz   $t1, .L978
/* 0924 */ lh     $a3, 0x1E($t8)
/* 0928 */ lw     $t3, GOT_gDLL_animseq($gp)
/* 092C */ lw     $t2, 0x4C($sp)
/* 0930 */ or     $a1, $zero, $zero
/* 0934 */ lw     $t3, 0x0($t3)
/* 0938 */ lh     $a0, 0x6($t2)
/* 093C */ sw     $a3, 0x40($sp)
/* 0940 */ lw     $t4, 0x0($t3)
/* 0944 */ or     $a2, $zero, $zero
/* 0948 */ lw     $t9, 0x7C($t4)  # gDLL_animseq[30]
/* 094C */ jalr   $t9
/* 0950 */ nop
/* 0954 */ lw     $gp, 0x28($sp)
/* 0958 */ lui    $a1, 0x7
/* 095C */ lw     $a3, 0x40($sp)
/* 0960 */ lw     $t9, GOT_objSendMessage($gp)
/* 0964 */ ori    $a1, $a1, 0xA
/* 0968 */ lw     $a0, 0x50($sp)
/* 096C */ jalr   $t9
/* 0970 */ or     $a2, $s0, $zero
/* 0974 */ lw     $gp, 0x28($sp)
.L978:
/* 0978 */ lwc1   $f18, 0x48($sp)
.L97C:
/* 097C */ swc1   $f18, 0x4($s1)
.L980:
/* 0980 */ lw     $ra, 0x2C($sp)
.L984:
/* 0984 */ lw     $s0, 0x20($sp)
/* 0988 */ lw     $s1, 0x24($sp)
/* 098C */ jr     $ra
/* 0990 */ addiu  $sp, $sp, 0x60

# export 2
glabel CFPrisonKey_update
/* 0994 */ sw     $a0, 0x0($sp)
/* 0998 */ jr     $ra
/* 099C */ nop

# export 3
glabel CFPrisonKey_print
/* 09A0 */ lui    $gp, 0x0
/* 09A4 */ ori    $gp, $gp, 0x0
/* 09A8 */ nop
/* 09AC */ addiu  $sp, $sp, -0x28
/* 09B0 */ sw     $ra, 0x24($sp)
/* 09B4 */ sw     $gp, 0x20($sp)
/* 09B8 */ sw     $a0, 0x28($sp)
/* 09BC */ sw     $a1, 0x2C($sp)
/* 09C0 */ sw     $a2, 0x30($sp)
/* 09C4 */ sw     $a3, 0x34($sp)
/* 09C8 */ lb     $t7, 0x3F($sp)
/* 09CC */ lw     $t6, 0x28($sp)
/* 09D0 */ beqz   $t7, .LA78
/* 09D4 */ lw     $v0, 0xB8($t6)
/* 09D8 */ mtc1   $zero, $f4
/* 09DC */ lwc1   $f6, 0xC($v0)
/* 09E0 */ lw     $t8, 0x28($sp)
/* 09E4 */ c.eq.s $f4, $f6
/* 09E8 */ nop
/* 09EC */ bc1fl  .LA7C
/* 09F0 */ lw     $ra, 0x24($sp)
/* 09F4 */ lw     $t9, 0xDC($t8)
/* 09F8 */ bnel   $t9, $zero, .LA7C
/* 09FC */ lw     $ra, 0x24($sp)
/* 0A00 */ lbu    $t0, 0x22($v0)
/* 0A04 */ lw     $t1, 0x28($sp)
/* 0A08 */ bnel   $t0, $zero, .LA7C
/* 0A0C */ lw     $ra, 0x24($sp)
/* 0A10 */ lw     $t2, 0x50($t1)
/* 0A14 */ lw     $t3, 0x44($t2)
/* 0A18 */ sll    $t4, $t3, 15
/* 0A1C */ bgez   $t4, .LA48
/* 0A20 */ nop
/* 0A24 */ lbu    $t5, 0x3A($v0)
/* 0A28 */ beqz   $t5, .LA48
/* 0A2C */ nop
/* 0A30 */ lw     $t9, GOT_objSetNextTint($gp)
/* 0A34 */ lbu    $a0, 0x3C($v0)
/* 0A38 */ lbu    $a1, 0x3D($v0)
/* 0A3C */ jalr   $t9
/* 0A40 */ lbu    $a2, 0x3E($v0)
/* 0A44 */ lw     $gp, 0x20($sp)
.LA48:
/* 0A48 */ lw     $t9, GOT_objDrawModel($gp)
/* 0A4C */ lui    $at, 0x3F80
/* 0A50 */ mtc1   $at, $f8
/* 0A54 */ lw     $t6, 0x38($sp)
/* 0A58 */ lw     $a0, 0x28($sp)
/* 0A5C */ lw     $a1, 0x2C($sp)
/* 0A60 */ lw     $a2, 0x30($sp)
/* 0A64 */ lw     $a3, 0x34($sp)
/* 0A68 */ sw     $t6, 0x10($sp)
/* 0A6C */ jalr   $t9
/* 0A70 */ swc1   $f8, 0x14($sp)
/* 0A74 */ lw     $gp, 0x20($sp)
.LA78:
/* 0A78 */ lw     $ra, 0x24($sp)
.LA7C:
/* 0A7C */ addiu  $sp, $sp, 0x28
/* 0A80 */ jr     $ra
/* 0A84 */ nop

# export 4
glabel CFPrisonKey_free
/* 0A88 */ lui    $gp, 0x0
/* 0A8C */ ori    $gp, $gp, 0x0
/* 0A90 */ nop
/* 0A94 */ addiu  $sp, $sp, -0x28
/* 0A98 */ sw     $ra, 0x1C($sp)
/* 0A9C */ sw     $gp, 0x18($sp)
/* 0AA0 */ sw     $a1, 0x2C($sp)
/* 0AA4 */ lw     $t9, GOT_objFreeObjectType($gp)
/* 0AA8 */ lw     $t6, 0xB8($a0)
/* 0AAC */ addiu  $a1, $zero, 0x5
/* 0AB0 */ jalr   $t9
/* 0AB4 */ sw     $t6, 0x24($sp)
/* 0AB8 */ lw     $t7, 0x24($sp)
/* 0ABC */ lw     $gp, 0x18($sp)
/* 0AC0 */ lw     $a0, 0x0($t7)
/* 0AC4 */ beql   $a0, $zero, .LAF4
/* 0AC8 */ lw     $ra, 0x1C($sp)
/* 0ACC */ lw     $t8, GOT_gDLL_amsfx($gp)
/* 0AD0 */ lw     $t8, 0x0($t8)
/* 0AD4 */ lw     $t9, 0x0($t8)
/* 0AD8 */ lw     $t9, 0x1C($t9)  # gDLL_amsfx[6]
/* 0ADC */ jalr   $t9
/* 0AE0 */ nop
/* 0AE4 */ lw     $t0, 0x24($sp)
/* 0AE8 */ lw     $gp, 0x18($sp)
/* 0AEC */ sw     $zero, 0x0($t0)
/* 0AF0 */ lw     $ra, 0x1C($sp)
.LAF4:
/* 0AF4 */ addiu  $sp, $sp, 0x28
/* 0AF8 */ jr     $ra
/* 0AFC */ nop

# export 5
glabel CFPrisonKey_getModelFlags
/* 0B00 */ sw     $a0, 0x0($sp)
/* 0B04 */ addiu  $v0, $zero, 0x13
/* 0B08 */ jr     $ra
/* 0B0C */ nop

# export 6
glabel CFPrisonKey_getStateSize
/* 0B10 */ sw     $a0, 0x0($sp)
/* 0B14 */ sw     $a1, 0x4($sp)
/* 0B18 */ addiu  $v0, $zero, 0x44
/* 0B1C */ jr     $ra
/* 0B20 */ nop

# sequence command 1: throws the item out in a fixed direction
glabel CFPrisonKey_seqCallback
/* 0B24 */ lui    $gp, 0x0
/* 0B28 */ ori    $gp, $gp, 0x0
/* 0B2C */ nop
/* 0B30 */ addiu  $sp, $sp, -0x28
/* 0B34 */ sw     $ra, 0x1C($sp)
/* 0B38 */ sw     $gp, 0x18($sp)
/* 0B3C */ sw     $a0, 0x28($sp)
/* 0B40 */ sw     $a1, 0x2C($sp)
/* 0B44 */ lbu    $t6, 0x8D($a2)
/* 0B48 */ addiu  $at, $zero, 0x1
/* 0B4C */ sb     $zero, 0x62($a2)
/* 0B50 */ bnel   $t6, $at, .LBE8
/* 0B54 */ or     $v0, $zero, $zero
/* 0B58 */ lw     $t9, GOT_mathSinF($gp)
/* 0B5C */ addiu  $a0, $zero, 0x6900
/* 0B60 */ sw     $a2, 0x30($sp)
/* 0B64 */ jalr   $t9
/* 0B68 */ nop
/* 0B6C */ lw     $gp, 0x18($sp)
/* 0B70 */ swc1   $f0, 0x20($sp)
/* 0B74 */ addiu  $a0, $zero, 0x6900
/* 0B78 */ lw     $t9, GOT_mathCosF($gp)
/* 0B7C */ jalr   $t9
/* 0B80 */ nop
/* 0B84 */ lui    $at, 0x4100
/* 0B88 */ mtc1   $at, $f2
/* 0B8C */ lwc1   $f4, 0x20($sp)
/* 0B90 */ lw     $gp, 0x18($sp)
/* 0B94 */ lw     $a0, 0x28($sp)
/* 0B98 */ mul.s  $f6, $f4, $f2
/* 0B9C */ lw     $t9, GOT_CFPrisonKey_throw($gp)
/* 0BA0 */ lui    $a2, 0x4000
/* 0BA4 */ mul.s  $f8, $f0, $f2
/* 0BA8 */ mfc1   $a1, $f6
/* 0BAC */ mfc1   $a3, $f8
/* 0BB0 */ jalr   $t9
/* 0BB4 */ nop
/* 0BB8 */ lw     $gp, 0x18($sp)
/* 0BBC */ lw     $a0, 0x28($sp)
/* 0BC0 */ lui    $a1, 0x4080
/* 0BC4 */ lw     $t9, GOT_CFPrisonKey_throw($gp)
/* 0BC8 */ lui    $a2, 0x4000
/* 0BCC */ addiu  $a3, $zero, 0x0
/* 0BD0 */ jalr   $t9
/* 0BD4 */ nop
/* 0BD8 */ lw     $t7, 0x30($sp)
/* 0BDC */ lw     $gp, 0x18($sp)
/* 0BE0 */ sb     $zero, 0x8D($t7)
/* 0BE4 */ or     $v0, $zero, $zero
.LBE8:
/* 0BE8 */ lw     $ra, 0x1C($sp)
/* 0BEC */ addiu  $sp, $sp, 0x28
/* 0BF0 */ jr     $ra
/* 0BF4 */ nop

# idle animation by type: spin, bob, rattle, sparkles, shadow
glabel CFPrisonKey_animate
/* 0BF8 */ lui    $gp, 0x0
/* 0BFC */ ori    $gp, $gp, 0x0
/* 0C00 */ nop
/* 0C04 */ addiu  $sp, $sp, -0x40
/* 0C08 */ sw     $s0, 0x24($sp)
/* 0C0C */ or     $s0, $a0, $zero
/* 0C10 */ sw     $ra, 0x2C($sp)
/* 0C14 */ sw     $gp, 0x28($sp)
/* 0C18 */ lw     $t6, 0x50($s0)
/* 0C1C */ lw     $v0, 0x18($t6)
/* 0C20 */ beql   $v0, $zero, .L10B8
/* 0C24 */ lw     $ra, 0x2C($sp)
/* 0C28 */ lh     $t7, 0x2($v0)
/* 0C2C */ addiu  $at, $zero, 0x40
/* 0C30 */ lw     $t0, 0xB8($s0)
/* 0C34 */ bnel   $t7, $at, .LDCC
/* 0C38 */ lh     $v0, 0x46($s0)
/* 0C3C */ lh     $t8, 0x0($s0)
/* 0C40 */ lh     $t1, 0x2($s0)
/* 0C44 */ lh     $t3, 0x4($s0)
/* 0C48 */ lw     $at, GOT_ro($gp)
/* 0C4C */ addiu  $t9, $t8, 0x32
/* 0C50 */ addiu  $t2, $t1, 0x32
/* 0C54 */ addiu  $t4, $t3, 0x32
/* 0C58 */ sh     $t9, 0x0($s0)
/* 0C5C */ sh     $t2, 0x2($s0)
/* 0C60 */ sh     $t4, 0x4($s0)
/* 0C64 */ lwc1   $f0, 0x8($s0)
/* 0C68 */ lwc1   $f4, %lo(ro_4)($at)
/* 0C6C */ mtc1   $zero, $f2
/* 0C70 */ c.lt.s $f0, $f4
/* 0C74 */ nop
/* 0C78 */ bc1fl  .LC94
/* 0C7C */ lwc1   $f0, 0x28($s0)
/* 0C80 */ lw     $at, GOT_ro($gp)
/* 0C84 */ lwc1   $f6, %lo(ro_8)($at)
/* 0C88 */ add.s  $f8, $f0, $f6
/* 0C8C */ swc1   $f8, 0x8($s0)
/* 0C90 */ lwc1   $f0, 0x28($s0)
.LC94:
/* 0C94 */ c.lt.s $f0, $f2
/* 0C98 */ nop
/* 0C9C */ bc1fl  .LCFC
/* 0CA0 */ lw     $a1, 0x64($s0)
/* 0CA4 */ lwc1   $f10, 0x10($s0)
/* 0CA8 */ lw     $at, GOT_ro($gp)
/* 0CAC */ add.s  $f16, $f10, $f0
/* 0CB0 */ swc1   $f16, 0x10($s0)
/* 0CB4 */ lwc1   $f18, %lo(ro_C)($at)
/* 0CB8 */ add.s  $f4, $f0, $f18
/* 0CBC */ swc1   $f4, 0x28($s0)
/* 0CC0 */ lwc1   $f6, 0x28($s0)
/* 0CC4 */ c.le.s $f2, $f6
/* 0CC8 */ nop
/* 0CCC */ bc1f   .LD68
/* 0CD0 */ nop
/* 0CD4 */ lw     $t9, GOT_shadowSetChanged($gp)
/* 0CD8 */ addiu  $a0, $zero, 0x1
/* 0CDC */ sw     $t0, 0x38($sp)
/* 0CE0 */ jalr   $t9
/* 0CE4 */ nop
/* 0CE8 */ lw     $t0, 0x38($sp)
/* 0CEC */ lw     $gp, 0x28($sp)
/* 0CF0 */ b      .LD68
/* 0CF4 */ sb     $zero, 0x1A($t0)
/* 0CF8 */ lw     $a1, 0x64($s0)
.LCFC:
/* 0CFC */ or     $a0, $s0, $zero
/* 0D00 */ beqz   $a1, .LD68
/* 0D04 */ nop
/* 0D08 */ lw     $t6, GOT_D_8008C950($gp)
/* 0D0C */ lbu    $t5, 0x1A($t0)
/* 0D10 */ lbu    $t6, 0x0($t6)
/* 0D14 */ sll    $t7, $t6, 3
/* 0D18 */ addu   $v1, $t5, $t7
/* 0D1C */ slti   $at, $v1, 0x100
/* 0D20 */ bnel   $at, $zero, .LD30
/* 0D24 */ sb     $v1, 0x1A($t0)
/* 0D28 */ addiu  $v1, $zero, 0xFF
/* 0D2C */ sb     $v1, 0x1A($t0)
.LD30:
/* 0D30 */ lw     $t9, GOT_shadowGetStrength($gp)
/* 0D34 */ sw     $t0, 0x38($sp)
/* 0D38 */ sw     $a1, 0x34($sp)
/* 0D3C */ jalr   $t9
/* 0D40 */ sw     $v1, 0x30($sp)
/* 0D44 */ lw     $v1, 0x30($sp)
/* 0D48 */ lw     $a1, 0x34($sp)
/* 0D4C */ lw     $gp, 0x28($sp)
/* 0D50 */ addiu  $t8, $v1, 0x1
/* 0D54 */ multu  $t8, $v0
/* 0D58 */ lw     $t0, 0x38($sp)
/* 0D5C */ mflo   $t9
/* 0D60 */ sra    $t1, $t9, 8
/* 0D64 */ sb     $t1, 0x40($a1)
.LD68:
/* 0D68 */ lw     $t9, GOT_mathRnd($gp)
/* 0D6C */ or     $a0, $zero, $zero
/* 0D70 */ addiu  $a1, $zero, 0x50
/* 0D74 */ jalr   $t9
/* 0D78 */ sw     $t0, 0x38($sp)
/* 0D7C */ lw     $gp, 0x28($sp)
/* 0D80 */ bnez   $v0, .LDC8
/* 0D84 */ lw     $t0, 0x38($sp)
/* 0D88 */ lw     $t3, GOT_gDLL_partfx($gp)
/* 0D8C */ addiu  $t2, $zero, -0x1
/* 0D90 */ sw     $t2, 0x10($sp)
/* 0D94 */ lw     $t3, 0x0($t3)
/* 0D98 */ sw     $zero, 0x14($sp)
/* 0D9C */ sw     $t0, 0x38($sp)
/* 0DA0 */ lw     $t4, 0x0($t3)
/* 0DA4 */ or     $a0, $s0, $zero
/* 0DA8 */ addiu  $a1, $zero, 0x47
/* 0DAC */ lw     $t9, 0x8($t4)  # gDLL_partfx[1]
/* 0DB0 */ or     $a2, $zero, $zero
/* 0DB4 */ addiu  $a3, $zero, 0x4
/* 0DB8 */ jalr   $t9
/* 0DBC */ nop
/* 0DC0 */ lw     $gp, 0x28($sp)
/* 0DC4 */ lw     $t0, 0x38($sp)
.LDC8:
/* 0DC8 */ lh     $v0, 0x46($s0)
.LDCC:
/* 0DCC */ addiu  $at, $zero, 0xB
/* 0DD0 */ beq    $v0, $at, .LE18
/* 0DD4 */ addiu  $at, $zero, 0x12D
/* 0DD8 */ beq    $v0, $at, .LF04
/* 0DDC */ addiu  $at, $zero, 0x135
/* 0DE0 */ beq    $v0, $at, .LF04
/* 0DE4 */ addiu  $at, $zero, 0x137
/* 0DE8 */ beq    $v0, $at, .LF04
/* 0DEC */ addiu  $at, $zero, 0x156
/* 0DF0 */ beq    $v0, $at, .LF04
/* 0DF4 */ addiu  $at, $zero, 0x246
/* 0DF8 */ beq    $v0, $at, .LF04
/* 0DFC */ addiu  $at, $zero, 0x27F
/* 0E00 */ beq    $v0, $at, .LF30
/* 0E04 */ addiu  $at, $zero, 0x522
/* 0E08 */ beql   $v0, $at, .LFD4
/* 0E0C */ lui    $at, 0x4348
/* 0E10 */ b      .L10B8
/* 0E14 */ lw     $ra, 0x2C($sp)
.LE18:
/* 0E18 */ lw     $t5, GOT_D_8008C950($gp)
/* 0E1C */ lh     $t6, 0x38($t0)
/* 0E20 */ lbu    $t5, 0x0($t5)
/* 0E24 */ subu   $t7, $t6, $t5
/* 0E28 */ sh     $t7, 0x38($t0)
/* 0E2C */ lh     $t8, 0x38($t0)
/* 0E30 */ bgtzl  $t8, .LEC0
/* 0E34 */ lwc1   $f16, 0x34($t0)
/* 0E38 */ lw     $t9, GOT_mathRnd($gp)
/* 0E3C */ addiu  $a0, $zero, 0x258
/* 0E40 */ addiu  $a1, $zero, 0x320
/* 0E44 */ jalr   $t9
/* 0E48 */ sw     $t0, 0x38($sp)
/* 0E4C */ mtc1   $v0, $f8
/* 0E50 */ lw     $t0, 0x38($sp)
/* 0E54 */ lw     $gp, 0x28($sp)
/* 0E58 */ cvt.s.w $f10, $f8
/* 0E5C */ addiu  $a0, $zero, 0xB4
/* 0E60 */ addiu  $a1, $zero, 0xF0
/* 0E64 */ swc1   $f10, 0x34($t0)
/* 0E68 */ lw     $t9, GOT_mathRnd($gp)
/* 0E6C */ jalr   $t9
/* 0E70 */ nop
/* 0E74 */ lw     $gp, 0x28($sp)
/* 0E78 */ lw     $t0, 0x38($sp)
/* 0E7C */ or     $a0, $s0, $zero
/* 0E80 */ lw     $t1, GOT_gDLL_amsfx($gp)
/* 0E84 */ sh     $v0, 0x38($t0)
/* 0E88 */ sw     $zero, 0x18($sp)
/* 0E8C */ lw     $t1, 0x0($t1)
/* 0E90 */ sw     $zero, 0x14($sp)
/* 0E94 */ sw     $zero, 0x10($sp)
/* 0E98 */ lw     $t2, 0x0($t1)
/* 0E9C */ addiu  $a1, $zero, 0x8FC
/* 0EA0 */ addiu  $a2, $zero, 0x7F
/* 0EA4 */ lw     $t9, 0xC($t2)  # gDLL_amsfx[2]
/* 0EA8 */ or     $a3, $zero, $zero
/* 0EAC */ jalr   $t9
/* 0EB0 */ nop
/* 0EB4 */ lw     $gp, 0x28($sp)
/* 0EB8 */ lw     $t0, 0x38($sp)
/* 0EBC */ lwc1   $f16, 0x34($t0)
.LEC0:
/* 0EC0 */ lw     $at, GOT_ro($gp)
/* 0EC4 */ trunc.w.s $f18, $f16
/* 0EC8 */ mfc1   $t4, $f18
/* 0ECC */ nop
/* 0ED0 */ sh     $t4, 0x2($s0)
/* 0ED4 */ lwc1   $f4, 0x34($t0)
/* 0ED8 */ lwc1   $f6, %lo(ro_10)($at)
/* 0EDC */ mul.s  $f8, $f4, $f6
/* 0EE0 */ swc1   $f8, 0x34($t0)
/* 0EE4 */ lh     $v0, 0x2($s0)
/* 0EE8 */ slti   $at, $v0, 0xA
/* 0EEC */ beqz   $at, .L10B4
/* 0EF0 */ slti   $at, $v0, -0x9
/* 0EF4 */ bnel   $at, $zero, .L10B8
/* 0EF8 */ lw     $ra, 0x2C($sp)
/* 0EFC */ b      .L10B4
/* 0F00 */ sh     $zero, 0x2($s0)
.LF04:
/* 0F04 */ lw     $t5, GOT_D_8008C950($gp)
/* 0F08 */ lh     $t6, 0x0($s0)
/* 0F0C */ lbu    $t5, 0x0($t5)
/* 0F10 */ sll    $t7, $t5, 2
/* 0F14 */ subu   $t7, $t7, $t5
/* 0F18 */ sll    $t7, $t7, 3
/* 0F1C */ addu   $t7, $t7, $t5
/* 0F20 */ sll    $t7, $t7, 3
/* 0F24 */ addu   $t8, $t6, $t7
/* 0F28 */ b      .L10B4
/* 0F2C */ sh     $t8, 0x0($s0)
.LF30:
/* 0F30 */ lui    $at, 0x4348
/* 0F34 */ mtc1   $at, $f16
/* 0F38 */ lwc1   $f10, 0x4($t0)
/* 0F3C */ c.lt.s $f10, $f16
/* 0F40 */ nop
/* 0F44 */ bc1fl  .L10B8
/* 0F48 */ lw     $ra, 0x2C($sp)
/* 0F4C */ lw     $t9, GOT_mathRnd($gp)
/* 0F50 */ or     $a0, $zero, $zero
/* 0F54 */ addiu  $a1, $zero, 0xA
/* 0F58 */ jalr   $t9
/* 0F5C */ nop
/* 0F60 */ bnez   $v0, .LFA0
/* 0F64 */ lw     $gp, 0x28($sp)
/* 0F68 */ lw     $t2, GOT_gDLL_partfx($gp)
/* 0F6C */ addiu  $t1, $zero, -0x1
/* 0F70 */ sw     $t1, 0x10($sp)
/* 0F74 */ lw     $t2, 0x0($t2)
/* 0F78 */ sw     $zero, 0x14($sp)
/* 0F7C */ or     $a0, $s0, $zero
/* 0F80 */ lw     $t9, 0x0($t2)
/* 0F84 */ addiu  $a1, $zero, 0x423
/* 0F88 */ or     $a2, $zero, $zero
/* 0F8C */ lw     $t9, 0x8($t9)  # gDLL_partfx[1]
/* 0F90 */ addiu  $a3, $zero, 0x2
/* 0F94 */ jalr   $t9
/* 0F98 */ nop
/* 0F9C */ lw     $gp, 0x28($sp)
.LFA0:
/* 0FA0 */ lui    $at, 0x4336
/* 0FA4 */ mtc1   $at, $f18
/* 0FA8 */ lw     $at, GOT_D_8008C958($gp)
/* 0FAC */ lh     $t7, 0x0($s0)
/* 0FB0 */ lwc1   $f4, 0x0($at)
/* 0FB4 */ mul.s  $f6, $f18, $f4
/* 0FB8 */ trunc.w.s $f8, $f6
/* 0FBC */ mfc1   $t6, $f8
/* 0FC0 */ nop
/* 0FC4 */ addu   $t8, $t7, $t6
/* 0FC8 */ b      .L10B4
/* 0FCC */ sh     $t8, 0x0($s0)
/* 0FD0 */ lui    $at, 0x4348
.LFD4:
/* 0FD4 */ mtc1   $at, $f16
/* 0FD8 */ lwc1   $f10, 0x4($t0)
/* 0FDC */ c.lt.s $f10, $f16
/* 0FE0 */ nop
/* 0FE4 */ bc1fl  .L10B8
/* 0FE8 */ lw     $ra, 0x2C($sp)
/* 0FEC */ lw     $t9, GOT_mathRnd($gp)
/* 0FF0 */ or     $a0, $zero, $zero
/* 0FF4 */ addiu  $a1, $zero, 0xA
/* 0FF8 */ jalr   $t9
/* 0FFC */ nop
/* 1000 */ bnez   $v0, .L1088
/* 1004 */ lw     $gp, 0x28($sp)
/* 1008 */ lb     $t1, 0xAD($s0)
/* 100C */ bnez   $t1, .L1050
/* 1010 */ nop
/* 1014 */ lw     $t9, GOT_gDLL_partfx($gp)
/* 1018 */ addiu  $t2, $zero, -0x1
/* 101C */ sw     $t2, 0x10($sp)
/* 1020 */ lw     $t9, 0x0($t9)
/* 1024 */ sw     $zero, 0x14($sp)
/* 1028 */ or     $a0, $s0, $zero
/* 102C */ lw     $t3, 0x0($t9)
/* 1030 */ addiu  $a1, $zero, 0x73D
/* 1034 */ or     $a2, $zero, $zero
/* 1038 */ lw     $t9, 0x8($t3)  # gDLL_partfx[1]
/* 103C */ addiu  $a3, $zero, 0x2
/* 1040 */ jalr   $t9
/* 1044 */ nop
/* 1048 */ b      .L1088
/* 104C */ lw     $gp, 0x28($sp)
.L1050:
/* 1050 */ lw     $t5, GOT_gDLL_partfx($gp)
/* 1054 */ addiu  $t4, $zero, -0x1
/* 1058 */ sw     $t4, 0x10($sp)
/* 105C */ lw     $t5, 0x0($t5)
/* 1060 */ sw     $zero, 0x14($sp)
/* 1064 */ or     $a0, $s0, $zero
/* 1068 */ lw     $t7, 0x0($t5)
/* 106C */ addiu  $a1, $zero, 0x73E
/* 1070 */ or     $a2, $zero, $zero
/* 1074 */ lw     $t9, 0x8($t7)  # gDLL_partfx[1]
/* 1078 */ addiu  $a3, $zero, 0x2
/* 107C */ jalr   $t9
/* 1080 */ nop
/* 1084 */ lw     $gp, 0x28($sp)
.L1088:
/* 1088 */ lui    $at, 0x4336
/* 108C */ mtc1   $at, $f18
/* 1090 */ lw     $at, GOT_D_8008C958($gp)
/* 1094 */ lh     $t3, 0x0($s0)
/* 1098 */ lwc1   $f4, 0x0($at)
/* 109C */ mul.s  $f6, $f18, $f4
/* 10A0 */ trunc.w.s $f8, $f6
/* 10A4 */ mfc1   $t2, $f8
/* 10A8 */ nop
/* 10AC */ addu   $t4, $t3, $t2
/* 10B0 */ sh     $t4, 0x0($s0)
.L10B4:
/* 10B4 */ lw     $ra, 0x2C($sp)
.L10B8:
/* 10B8 */ lw     $s0, 0x24($sp)
/* 10BC */ addiu  $sp, $sp, 0x40
/* 10C0 */ jr     $ra
/* 10C4 */ nop

# flight and bouncing on the ground until it has come to rest
glabel CFPrisonKey_bounce
/* 10C8 */ lui    $gp, 0x0
/* 10CC */ ori    $gp, $gp, 0x0
/* 10D0 */ nop
/* 10D4 */ addiu  $sp, $sp, -0x58
/* 10D8 */ sw     $ra, 0x2C($sp)
/* 10DC */ sw     $gp, 0x28($sp)
/* 10E0 */ lw     $t0, 0xB8($a0)
/* 10E4 */ lw     $a1, 0xC($a0)
/* 10E8 */ lw     $a2, 0x10($a0)
/* 10EC */ lw     $a3, 0x14($a0)
/* 10F0 */ lw     $t9, GOT_hitTrackGetHeights($gp)
/* 10F4 */ addiu  $t6, $sp, 0x50
/* 10F8 */ sw     $t6, 0x10($sp)
/* 10FC */ sw     $a0, 0x58($sp)
/* 1100 */ sw     $zero, 0x18($sp)
/* 1104 */ sw     $zero, 0x14($sp)
/* 1108 */ jalr   $t9
/* 110C */ sw     $t0, 0x54($sp)
/* 1110 */ lw     $gp, 0x28($sp)
/* 1114 */ lw     $a0, 0x58($sp)
/* 1118 */ lw     $t0, 0x54($sp)
/* 111C */ lw     $at, GOT_ro($gp)
/* 1120 */ or     $a1, $v0, $zero
/* 1124 */ blez   $v0, .L1184
/* 1128 */ lwc1   $f2, %lo(ro_14)($at)
/* 112C */ lui    $at, 0x41F0
/* 1130 */ mtc1   $at, $f6
/* 1134 */ lw     $v0, 0x50($sp)
/* 1138 */ lwc1   $f4, 0x10($a0)
/* 113C */ sll    $t8, $a1, 2
/* 1140 */ addu   $v1, $t8, $v0
/* 1144 */ add.s  $f12, $f4, $f6
/* 1148 */ lw     $t9, 0x0($v0)
.L114C:
/* 114C */ addiu  $v0, $v0, 0x4
/* 1150 */ sltu   $at, $v0, $v1
/* 1154 */ lwc1   $f0, 0x0($t9)
/* 1158 */ c.lt.s $f0, $f12
/* 115C */ nop
/* 1160 */ bc1f   .L117C
/* 1164 */ nop
/* 1168 */ c.lt.s $f2, $f0
/* 116C */ nop
/* 1170 */ bc1f   .L117C
/* 1174 */ nop
/* 1178 */ mov.s  $f2, $f0
.L117C:
/* 117C */ bnel   $at, $zero, .L114C
/* 1180 */ lw     $t9, 0x0($v0)
.L1184:
/* 1184 */ lui    $at, 0x4120
/* 1188 */ mtc1   $at, $f8
/* 118C */ lwc1   $f10, 0x10($a0)
/* 1190 */ add.s  $f14, $f2, $f8
/* 1194 */ c.lt.s $f10, $f14
/* 1198 */ nop
/* 119C */ bc1f   .L1270
/* 11A0 */ nop
/* 11A4 */ mtc1   $zero, $f18
/* 11A8 */ lwc1   $f4, 0x28($a0)
/* 11AC */ lw     $at, GOT_ro($gp)
/* 11B0 */ sub.s  $f6, $f18, $f4
/* 11B4 */ lwc1   $f16, %lo(ro_18)($at)
/* 11B8 */ lw     $at, GOT_ro($gp)
/* 11BC */ swc1   $f14, 0x10($a0)
/* 11C0 */ swc1   $f6, 0x28($a0)
/* 11C4 */ lwc1   $f8, 0x28($a0)
/* 11C8 */ lwc1   $f10, %lo(ro_1C)($at)
/* 11CC */ lwc1   $f4, 0x24($a0)
/* 11D0 */ mul.s  $f18, $f8, $f10
/* 11D4 */ lwc1   $f8, 0x2C($a0)
/* 11D8 */ mul.s  $f6, $f4, $f16
/* 11DC */ swc1   $f18, 0x28($a0)
/* 11E0 */ mul.s  $f10, $f8, $f16
/* 11E4 */ swc1   $f6, 0x24($a0)
/* 11E8 */ lwc1   $f0, 0x24($a0)
/* 11EC */ mul.s  $f18, $f0, $f0
/* 11F0 */ swc1   $f10, 0x2C($a0)
/* 11F4 */ lwc1   $f2, 0x2C($a0)
/* 11F8 */ lw     $t9, GOT_sqrtf($gp)
/* 11FC */ sw     $t0, 0x54($sp)
/* 1200 */ mul.s  $f4, $f2, $f2
/* 1204 */ sw     $a0, 0x58($sp)
/* 1208 */ jalr   $t9
/* 120C */ add.s  $f12, $f18, $f4
/* 1210 */ lw     $gp, 0x28($sp)
/* 1214 */ lw     $a0, 0x58($sp)
/* 1218 */ lw     $t0, 0x54($sp)
/* 121C */ lw     $at, GOT_ro($gp)
/* 1220 */ lwc1   $f6, %lo(ro_20)($at)
/* 1224 */ c.lt.s $f0, $f6
/* 1228 */ nop
/* 122C */ bc1f   .L1298
/* 1230 */ nop
/* 1234 */ lbu    $t1, 0x21($t0)
/* 1238 */ lui    $at, 0x3F00
/* 123C */ mtc1   $at, $f10
/* 1240 */ addiu  $t2, $t1, -0x1
/* 1244 */ sb     $t2, 0x21($t0)
/* 1248 */ lwc1   $f8, 0x28($a0)
/* 124C */ mul.s  $f18, $f8, $f10
/* 1250 */ swc1   $f18, 0x28($a0)
/* 1254 */ lbu    $t3, 0x21($t0)
/* 1258 */ bgtz   $t3, .L1298
/* 125C */ nop
/* 1260 */ mtc1   $zero, $f4
/* 1264 */ sb     $zero, 0x21($t0)
/* 1268 */ b      .L1298
/* 126C */ swc1   $f4, 0x28($a0)
.L1270:
/* 1270 */ lw     $at, GOT_ro($gp)
/* 1274 */ lwc1   $f6, 0x28($a0)
/* 1278 */ lwc1   $f8, %lo(ro_24)($at)
/* 127C */ lw     $at, GOT_ro($gp)
/* 1280 */ mul.s  $f10, $f6, $f8
/* 1284 */ swc1   $f10, 0x28($a0)
/* 1288 */ lwc1   $f18, 0x28($a0)
/* 128C */ lwc1   $f4, %lo(ro_28)($at)
/* 1290 */ sub.s  $f6, $f18, $f4
/* 1294 */ swc1   $f6, 0x28($a0)
.L1298:
/* 1298 */ lw     $t4, GOT_D_8008C950($gp)
/* 129C */ lui    $at, 0x4F80
/* 12A0 */ lbu    $t4, 0x0($t4)
/* 12A4 */ mtc1   $t4, $f8
/* 12A8 */ bgez   $t4, .L12BC
/* 12AC */ cvt.s.w $f0, $f8
/* 12B0 */ mtc1   $at, $f10
/* 12B4 */ nop
/* 12B8 */ add.s  $f0, $f0, $f10
.L12BC:
/* 12BC */ lwc1   $f18, 0x24($a0)
/* 12C0 */ lwc1   $f6, 0x28($a0)
/* 12C4 */ lwc1   $f10, 0x2C($a0)
/* 12C8 */ mul.s  $f4, $f18, $f0
/* 12CC */ lw     $t9, GOT_objMove($gp)
/* 12D0 */ mul.s  $f8, $f6, $f0
/* 12D4 */ nop
/* 12D8 */ mul.s  $f18, $f10, $f0
/* 12DC */ mfc1   $a1, $f4
/* 12E0 */ mfc1   $a2, $f8
/* 12E4 */ mfc1   $a3, $f18
/* 12E8 */ jalr   $t9
/* 12EC */ nop
/* 12F0 */ lw     $gp, 0x28($sp)
/* 12F4 */ lw     $ra, 0x2C($sp)
/* 12F8 */ addiu  $sp, $sp, 0x58
/* 12FC */ jr     $ra
/* 1300 */ nop

# sets its bits and gives the item to player or sidekick by the kind in the definition
glabel CFPrisonKey_collect
/* 1304 */ lui    $gp, 0x0
/* 1308 */ ori    $gp, $gp, 0x0
/* 130C */ nop
/* 1310 */ addiu  $sp, $sp, -0x80
/* 1314 */ sw     $s0, 0x24($sp)
/* 1318 */ or     $s0, $a0, $zero
/* 131C */ sw     $ra, 0x2C($sp)
/* 1320 */ sw     $gp, 0x28($sp)
/* 1324 */ lw     $t6, 0xB8($s0)
/* 1328 */ lw     $t9, GOT_objGetPlayer($gp)
/* 132C */ sw     $t6, 0x7C($sp)
/* 1330 */ lw     $t7, 0x4C($s0)
/* 1334 */ jalr   $t9
/* 1338 */ sw     $t7, 0x78($sp)
/* 133C */ lw     $gp, 0x28($sp)
/* 1340 */ sw     $v0, 0x70($sp)
/* 1344 */ lw     $t9, GOT_objGetSidekick($gp)
/* 1348 */ jalr   $t9
/* 134C */ nop
/* 1350 */ sw     $v0, 0x6C($sp)
/* 1354 */ lw     $t8, 0x50($s0)
/* 1358 */ lw     $gp, 0x28($sp)
/* 135C */ lw     $a2, 0x70($sp)
/* 1360 */ lw     $t0, 0x18($t8)
/* 1364 */ lw     $v0, 0x7C($sp)
/* 1368 */ beql   $t0, $zero, .L1770
/* 136C */ lw     $ra, 0x2C($sp)
/* 1370 */ lh     $a0, 0x14($v0)
/* 1374 */ addiu  $at, $zero, -0x1
/* 1378 */ beql   $a0, $at, .L13A8
/* 137C */ lw     $t9, 0x78($sp)
/* 1380 */ lw     $t9, GOT_bitTableSet($gp)
/* 1384 */ addiu  $a1, $zero, 0x1
/* 1388 */ sw     $a2, 0x70($sp)
/* 138C */ jalr   $t9
/* 1390 */ sw     $t0, 0x74($sp)
/* 1394 */ lw     $gp, 0x28($sp)
/* 1398 */ lw     $a2, 0x70($sp)
/* 139C */ lw     $t0, 0x74($sp)
/* 13A0 */ lw     $v0, 0x7C($sp)
/* 13A4 */ lw     $t9, 0x78($sp)
.L13A8:
/* 13A8 */ lh     $a0, 0x2C($t9)
/* 13AC */ blezl  $a0, .L13DC
/* 13B0 */ lh     $v1, 0x2($t0)
/* 13B4 */ lw     $t9, GOT_bitTableIncrement($gp)
/* 13B8 */ sw     $a2, 0x70($sp)
/* 13BC */ sw     $t0, 0x74($sp)
/* 13C0 */ jalr   $t9
/* 13C4 */ nop
/* 13C8 */ lw     $gp, 0x28($sp)
/* 13CC */ lw     $a2, 0x70($sp)
/* 13D0 */ lw     $t0, 0x74($sp)
/* 13D4 */ lw     $v0, 0x7C($sp)
/* 13D8 */ lh     $v1, 0x2($t0)
.L13DC:
/* 13DC */ addiu  $at, $zero, 0x1
/* 13E0 */ beq    $v1, $at, .L1420
/* 13E4 */ addiu  $at, $zero, 0x4
/* 13E8 */ beq    $v1, $at, .L150C
/* 13EC */ addiu  $at, $zero, 0x8
/* 13F0 */ beq    $v1, $at, .L1600
/* 13F4 */ lw     $a0, 0x6C($sp)
/* 13F8 */ addiu  $at, $zero, 0x10
/* 13FC */ beq    $v1, $at, .L162C
/* 1400 */ lw     $a0, 0x6C($sp)
/* 1404 */ addiu  $at, $zero, 0x40
/* 1408 */ beq    $v1, $at, .L1658
/* 140C */ addiu  $at, $zero, 0x80
/* 1410 */ beq    $v1, $at, .L16D8
/* 1414 */ lw     $a0, 0x6C($sp)
/* 1418 */ b      .L1700
/* 141C */ lw     $v1, 0x50($s0)
.L1420:
/* 1420 */ lh     $v1, 0x46($s0)
/* 1424 */ addiu  $at, $zero, 0x5A
/* 1428 */ beq    $v1, $at, .L1458
/* 142C */ addiu  $at, $zero, 0x20A
/* 1430 */ beq    $v1, $at, .L14C8
/* 1434 */ addiu  $at, $zero, 0x20B
/* 1438 */ beq    $v1, $at, .L14C8
/* 143C */ addiu  $at, $zero, 0x20C
/* 1440 */ beq    $v1, $at, .L14C8
/* 1444 */ addiu  $at, $zero, 0x319
/* 1448 */ beq    $v1, $at, .L1460
/* 144C */ nop
/* 1450 */ b      .L1700
/* 1454 */ lw     $v1, 0x50($s0)
.L1458:
/* 1458 */ b      .L1700
/* 145C */ lw     $v1, 0x50($s0)
.L1460:
/* 1460 */ lw     $t1, GOT_gDLL_amsfx($gp)
/* 1464 */ sw     $zero, 0x10($sp)
/* 1468 */ sw     $zero, 0x14($sp)
/* 146C */ lw     $t1, 0x0($t1)
/* 1470 */ sw     $zero, 0x18($sp)
/* 1474 */ or     $a0, $s0, $zero
/* 1478 */ lw     $t2, 0x0($t1)
/* 147C */ addiu  $a1, $zero, 0x506
/* 1480 */ addiu  $a2, $zero, 0x7F
/* 1484 */ lw     $t9, 0xC($t2)  # gDLL_amsfx[2]
/* 1488 */ or     $a3, $zero, $zero
/* 148C */ jalr   $t9
/* 1490 */ nop
/* 1494 */ lw     $gp, 0x28($sp)
/* 1498 */ addiu  $a0, $zero, 0x3E9
/* 149C */ addiu  $a1, $zero, 0x1
/* 14A0 */ lw     $t9, GOT_bitTableSet($gp)
/* 14A4 */ jalr   $t9
/* 14A8 */ nop
/* 14AC */ lw     $gp, 0x28($sp)
/* 14B0 */ addiu  $t3, $zero, 0x1
/* 14B4 */ sw     $t3, 0xDC($s0)
/* 14B8 */ lw     $t5, 0x7C($sp)
/* 14BC */ addiu  $t4, $zero, 0x4B0
/* 14C0 */ b      .L176C
/* 14C4 */ sh     $t4, 0x40($t5)
.L14C8:
/* 14C8 */ lw     $t6, 0x68($a2)
/* 14CC */ or     $a0, $a2, $zero
/* 14D0 */ addiu  $a1, $zero, 0xF
/* 14D4 */ lw     $t7, 0x0($t6)
/* 14D8 */ lw     $t9, 0x10C($t7)
/* 14DC */ jalr   $t9
/* 14E0 */ nop
/* 14E4 */ lw     $t8, 0x68($v0)
/* 14E8 */ lw     $gp, 0x28($sp)
/* 14EC */ or     $a0, $v0, $zero
/* 14F0 */ lw     $t1, 0x0($t8)
/* 14F4 */ lw     $t9, 0x2C($t1)
/* 14F8 */ jalr   $t9
/* 14FC */ nop
/* 1500 */ lw     $gp, 0x28($sp)
/* 1504 */ b      .L1700
/* 1508 */ lw     $v1, 0x50($s0)
.L150C:
/* 150C */ lw     $t2, 0x68($a2)
/* 1510 */ or     $a0, $a2, $zero
/* 1514 */ addiu  $a1, $zero, 0xF
/* 1518 */ lw     $t3, 0x0($t2)
/* 151C */ lw     $t9, 0x10C($t3)
/* 1520 */ jalr   $t9
/* 1524 */ nop
/* 1528 */ lh     $v1, 0x46($s0)
/* 152C */ addiu  $at, $zero, 0xB
/* 1530 */ lw     $gp, 0x28($sp)
/* 1534 */ beq    $v1, $at, .L1558
/* 1538 */ or     $a0, $v0, $zero
/* 153C */ addiu  $at, $zero, 0x2DA
/* 1540 */ beq    $v1, $at, .L15DC
/* 1544 */ addiu  $at, $zero, 0x3CD
/* 1548 */ beql   $v1, $at, .L1594
/* 154C */ lw     $t6, 0x68($a0)
/* 1550 */ b      .L15F8
/* 1554 */ nop
.L1558:
/* 1558 */ lw     $t4, 0x68($a0)
/* 155C */ addiu  $a1, $zero, 0x20
/* 1560 */ lw     $t5, 0x0($t4)
/* 1564 */ lw     $t9, 0x30($t5)
/* 1568 */ jalr   $t9
/* 156C */ nop
/* 1570 */ lw     $gp, 0x28($sp)
/* 1574 */ or     $a0, $s0, $zero
/* 1578 */ addiu  $a1, $zero, 0x5
/* 157C */ lw     $t9, GOT_objFreeObjectType($gp)
/* 1580 */ jalr   $t9
/* 1584 */ nop
/* 1588 */ b      .L176C
/* 158C */ lw     $gp, 0x28($sp)
/* 1590 */ lw     $t6, 0x68($a0)
.L1594:
/* 1594 */ addiu  $a1, $zero, 0x2
/* 1598 */ lw     $t7, 0x0($t6)
/* 159C */ lw     $t9, 0x30($t7)
/* 15A0 */ jalr   $t9
/* 15A4 */ nop
/* 15A8 */ lw     $gp, 0x28($sp)
/* 15AC */ or     $a0, $s0, $zero
/* 15B0 */ addiu  $a1, $zero, 0x5
/* 15B4 */ lw     $t9, GOT_objFreeObjectType($gp)
/* 15B8 */ jalr   $t9
/* 15BC */ nop
/* 15C0 */ lw     $gp, 0x28($sp)
/* 15C4 */ or     $a0, $s0, $zero
/* 15C8 */ lw     $t9, GOT_objFreeObject($gp)
/* 15CC */ jalr   $t9
/* 15D0 */ nop
/* 15D4 */ b      .L176C
/* 15D8 */ lw     $gp, 0x28($sp)
.L15DC:
/* 15DC */ lw     $t8, 0x68($a0)
/* 15E0 */ addiu  $a1, $zero, 0x400
/* 15E4 */ lw     $t1, 0x0($t8)
/* 15E8 */ lw     $t9, 0x30($t1)
/* 15EC */ jalr   $t9
/* 15F0 */ nop
/* 15F4 */ lw     $gp, 0x28($sp)
.L15F8:
/* 15F8 */ b      .L1700
/* 15FC */ lw     $v1, 0x50($s0)
.L1600:
/* 1600 */ lw     $t9, GOT_objSendMessage($gp)
/* 1604 */ lb     $t2, 0xB($t0)
/* 1608 */ lb     $t3, 0x10($v0)
/* 160C */ lui    $a1, 0x7
/* 1610 */ ori    $a1, $a1, 0x4
/* 1614 */ or     $a2, $s0, $zero
/* 1618 */ jalr   $t9
/* 161C */ addu   $a3, $t2, $t3
/* 1620 */ lw     $gp, 0x28($sp)
/* 1624 */ b      .L1700
/* 1628 */ lw     $v1, 0x50($s0)
.L162C:
/* 162C */ lw     $t9, GOT_objSendMessage($gp)
/* 1630 */ lb     $t4, 0xB($t0)
/* 1634 */ lb     $t5, 0x10($v0)
/* 1638 */ lui    $a1, 0x7
/* 163C */ ori    $a1, $a1, 0x5
/* 1640 */ or     $a2, $s0, $zero
/* 1644 */ jalr   $t9
/* 1648 */ addu   $a3, $t4, $t5
/* 164C */ lw     $gp, 0x28($sp)
/* 1650 */ b      .L1700
/* 1654 */ lw     $v1, 0x50($s0)
.L1658:
/* 1658 */ lw     $t6, 0x68($a2)
/* 165C */ or     $a0, $a2, $zero
/* 1660 */ lb     $a1, 0xB($t0)
/* 1664 */ lw     $t7, 0x0($t6)
/* 1668 */ lw     $t9, 0x3C($t7)
/* 166C */ jalr   $t9
/* 1670 */ nop
/* 1674 */ lw     $gp, 0x28($sp)
/* 1678 */ or     $a0, $s0, $zero
/* 167C */ lw     $t8, GOT_gDLL_expgfx($gp)
/* 1680 */ lw     $t8, 0x0($t8)
/* 1684 */ lw     $t1, 0x0($t8)
/* 1688 */ lw     $t9, 0x18($t1)  # gDLL_expgfx[5]
/* 168C */ jalr   $t9
/* 1690 */ nop
/* 1694 */ lw     $gp, 0x28($sp)
/* 1698 */ sw     $zero, 0x10($sp)
/* 169C */ sw     $zero, 0x14($sp)
/* 16A0 */ lw     $t2, GOT_gDLL_amsfx($gp)
/* 16A4 */ sw     $zero, 0x18($sp)
/* 16A8 */ or     $a0, $s0, $zero
/* 16AC */ lw     $t2, 0x0($t2)
/* 16B0 */ addiu  $a1, $zero, 0x8E
/* 16B4 */ addiu  $a2, $zero, 0x7F
/* 16B8 */ lw     $t3, 0x0($t2)
/* 16BC */ or     $a3, $zero, $zero
/* 16C0 */ lw     $t9, 0xC($t3)  # gDLL_amsfx[2]
/* 16C4 */ jalr   $t9
/* 16C8 */ nop
/* 16CC */ lw     $gp, 0x28($sp)
/* 16D0 */ b      .L1700
/* 16D4 */ lw     $v1, 0x50($s0)
.L16D8:
/* 16D8 */ lw     $t9, GOT_objSendMessage($gp)
/* 16DC */ lb     $t4, 0xB($t0)
/* 16E0 */ lb     $t5, 0x10($v0)
/* 16E4 */ lui    $a1, 0x7
/* 16E8 */ ori    $a1, $a1, 0x8
/* 16EC */ or     $a2, $s0, $zero
/* 16F0 */ jalr   $t9
/* 16F4 */ addu   $a3, $t4, $t5
/* 16F8 */ lw     $gp, 0x28($sp)
/* 16FC */ lw     $v1, 0x50($s0)
.L1700:
/* 1700 */ lwc1   $f4, 0x4($v1)
/* 1704 */ addiu  $t6, $zero, 0x1
/* 1708 */ sw     $t6, 0xDC($s0)
/* 170C */ swc1   $f4, 0x8($s0)
/* 1710 */ lbu    $t7, 0x87($v1)
/* 1714 */ addiu  $t1, $zero, 0x2
/* 1718 */ andi   $t8, $t7, 0x10
/* 171C */ beql   $t8, $zero, .L1770
/* 1720 */ lw     $ra, 0x2C($sp)
/* 1724 */ lw     $t3, GOT_gDLL_newlfx($gp)
/* 1728 */ sb     $t1, 0x52($sp)
/* 172C */ sh     $zero, 0x4E($sp)
/* 1730 */ sb     $zero, 0x5B($sp)
/* 1734 */ lbu    $t2, 0xD6($s0)
/* 1738 */ lw     $t3, 0x0($t3)
/* 173C */ sw     $zero, 0x14($sp)
/* 1740 */ sw     $zero, 0x10($sp)
/* 1744 */ sh     $t2, 0x50($sp)
/* 1748 */ lw     $t9, 0x0($t3)
/* 174C */ or     $a0, $s0, $zero
/* 1750 */ or     $a1, $s0, $zero
/* 1754 */ lw     $t9, 0x4($t9)  # gDLL_newlfx[0]
/* 1758 */ addiu  $a2, $sp, 0x40
/* 175C */ or     $a3, $zero, $zero
/* 1760 */ jalr   $t9
/* 1764 */ nop
/* 1768 */ lw     $gp, 0x28($sp)
.L176C:
/* 176C */ lw     $ra, 0x2C($sp)
.L1770:
/* 1770 */ lw     $s0, 0x24($sp)
/* 1774 */ addiu  $sp, $sp, 0x80
/* 1778 */ jr     $ra
/* 177C */ nop

# returns the collected flag
# export 7
glabel CFPrisonKey_isCollected
/* 1780 */ lw     $v0, 0xDC($a0)
/* 1784 */ jr     $ra
/* 1788 */ nop

# stops its control while set
# export 8
glabel CFPrisonKey_setPaused
/* 178C */ lw     $v0, 0xB8($a0)
/* 1790 */ sb     $a1, 0x13($v0)
/* 1794 */ jr     $ra
/* 1798 */ nop

# hit zone it lies in, looked up once
# export 9
glabel CFPrisonKey_getHitZone
/* 179C */ lui    $gp, 0x0
/* 17A0 */ ori    $gp, $gp, 0x0
/* 17A4 */ nop
/* 17A8 */ addiu  $sp, $sp, -0x28
/* 17AC */ sw     $ra, 0x1C($sp)
/* 17B0 */ sw     $gp, 0x18($sp)
/* 17B4 */ lw     $v1, 0xB8($a0)
/* 17B8 */ addiu  $at, $zero, -0x2
/* 17BC */ lw     $a1, 0x1C($v1)
/* 17C0 */ bnel   $a1, $at, .L17F4
/* 17C4 */ or     $v0, $a1, $zero
/* 17C8 */ lw     $t9, GOT_hitsFindZone($gp)
/* 17CC */ lwc1   $f12, 0x18($a0)
/* 17D0 */ lwc1   $f14, 0x1C($a0)
/* 17D4 */ lw     $a2, 0x20($a0)
/* 17D8 */ jalr   $t9
/* 17DC */ sw     $v1, 0x24($sp)
/* 17E0 */ lw     $v1, 0x24($sp)
/* 17E4 */ lw     $gp, 0x18($sp)
/* 17E8 */ or     $a1, $v0, $zero
/* 17EC */ sw     $v0, 0x1C($v1)
/* 17F0 */ or     $v0, $a1, $zero
.L17F4:
/* 17F4 */ lw     $ra, 0x1C($sp)
/* 17F8 */ addiu  $sp, $sp, 0x28
/* 17FC */ jr     $ra
/* 1800 */ nop

# hides it: neither drawn nor controlled
# export 11
glabel CFPrisonKey_setHidden
/* 1804 */ lw     $v0, 0xB8($a0)
/* 1808 */ sb     $a1, 0x22($v0)
/* 180C */ jr     $ra
/* 1810 */ nop

# returns the hidden flag
# export 12
glabel CFPrisonKey_isHidden
/* 1814 */ lw     $v1, 0xB8($a0)
/* 1818 */ lbu    $v0, 0x22($v1)
/* 181C */ jr     $ra
/* 1820 */ nop

# gives it a speed and up to 8 bounces
# export 10
glabel CFPrisonKey_throw
/* 1824 */ mtc1   $a1, $f12
/* 1828 */ mtc1   $a2, $f14
/* 182C */ sw     $a3, 0xC($sp)
/* 1830 */ lw     $v0, 0xB8($a0)
/* 1834 */ addiu  $t6, $zero, 0x8
/* 1838 */ sb     $t6, 0x21($v0)
/* 183C */ swc1   $f12, 0x24($a0)
/* 1840 */ swc1   $f14, 0x28($a0)
/* 1844 */ lwc1   $f4, 0xC($sp)
/* 1848 */ swc1   $f4, 0x2C($a0)
/* 184C */ jr     $ra
/* 1850 */ nop

# moves it and saves the place in the map data
# export 13
glabel CFPrisonKey_setPosition
/* 1854 */ lui    $gp, 0x0
/* 1858 */ ori    $gp, $gp, 0x0
/* 185C */ nop
/* 1860 */ addiu  $sp, $sp, -0x28
/* 1864 */ sw     $s0, 0x1C($sp)
/* 1868 */ mtc1   $a1, $f12
/* 186C */ mtc1   $a2, $f14
/* 1870 */ or     $s0, $a0, $zero
/* 1874 */ sw     $ra, 0x24($sp)
/* 1878 */ sw     $gp, 0x20($sp)
/* 187C */ sw     $a3, 0x34($sp)
/* 1880 */ lw     $t6, 0x4C($s0)
/* 1884 */ lw     $v0, 0xB8($s0)
/* 1888 */ beql   $t6, $zero, .L18D8
/* 188C */ lw     $ra, 0x24($sp)
/* 1890 */ swc1   $f12, 0xC($s0)
/* 1894 */ swc1   $f12, 0x28($v0)
/* 1898 */ swc1   $f14, 0x10($s0)
/* 189C */ swc1   $f14, 0x2C($v0)
/* 18A0 */ lwc1   $f4, 0x34($sp)
/* 18A4 */ swc1   $f4, 0x14($s0)
/* 18A8 */ lwc1   $f6, 0x34($sp)
/* 18AC */ swc1   $f6, 0x30($v0)
/* 18B0 */ lw     $t9, GOT_mapSaveObjectPosition($gp)
/* 18B4 */ lwc1   $f8, 0x14($s0)
/* 18B8 */ lw     $a3, 0x10($s0)
/* 18BC */ lw     $a2, 0xC($s0)
/* 18C0 */ lb     $a1, 0xAC($s0)
/* 18C4 */ lw     $a0, 0x4C($s0)
/* 18C8 */ jalr   $t9
/* 18CC */ swc1   $f8, 0x10($sp)
/* 18D0 */ lw     $gp, 0x20($sp)
/* 18D4 */ lw     $ra, 0x24($sp)
.L18D8:
/* 18D8 */ lw     $s0, 0x1C($sp)
/* 18DC */ addiu  $sp, $sp, 0x28
/* 18E0 */ jr     $ra
/* 18E4 */ nop
/* 18E8 */ nop
/* 18EC */ nop

dll_rodata
ro_0:
    .word 0xBF99999A  # -1.2f
ro_4:
    .word 0x3C03126F  # 0.008f
ro_8:
    .word 0x3951B717  # 0.0002f
ro_C:
    .word 0x3CF5C28F  # 0.03f
ro_10:
    .word 0xBF4CCCCD  # -0.8f
ro_14:
    .word 0xC61C4000  # -10000f
ro_18:
    .word 0x3F333333  # 0.7f
ro_1C:
    .word 0x3F7D70A4  # 0.99f
ro_20:
    .word 0x3CF5C28F  # 0.03f
ro_24:
    .word 0x3F7D70A4  # 0.99f
ro_28:
    .word 0x3D8F5C29  # 0.07f
    .word 0x00000000
