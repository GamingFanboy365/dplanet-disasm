# DLL 686 (id 0x81DD): DBkillboulder (objects: DBkillboulder)
# text 0xBE0, rodata 0xB0, data 0x0, bss 0x0
.include "dll.inc"

dll_header 12, 1, 0
dll_ctor   DBkillboulder_ctor
dll_dtor   DBkillboulder_dtor
dll_export DBkillboulder_setup  # 0
dll_export DBkillboulder_control  # 1
dll_export DBkillboulder_update  # 2
dll_export DBkillboulder_print  # 3
dll_export DBkillboulder_free  # 4
dll_export DBkillboulder_getModelFlags  # 5
dll_export DBkillboulder_getStateSize  # 6
dll_export DBkillboulder_getPhase  # 7
dll_export DBkillboulder_start  # 8
dll_export DBkillboulder_setDeleteFlag  # 9
dll_export DBkillboulder_breakNow  # 10
dll_export DBkillboulder_getPushPoint  # 11
dll_header_end

dll_got
got_import objAddObjectType, 0x10
got_import objGetPlayer, 0x14
got_import gDLL_amsfx, 0x18
got_import objMove, 0x1C
got_import D_8008C958, 0x20
got_import mathRnd, 0x24
got_import objGetGroup, 0x28
got_import hitTrackHeightNearest, 0x2C
got_import objFreeObject, 0x30
got_import objSetModelNo, 0x34
got_import D_8008C950, 0x38
got_import objDrawModel, 0x3C
got_import objFreeObjectType, 0x40
got_import vec3fDistanceXZ, 0x44
got_import guNormalize, 0x48
dll_gp_relocs
    .word DBkillboulder_setup
    .word DBkillboulder_control
    .word DBkillboulder_print
    .word DBkillboulder_free
    .word DBkillboulder_getPhase
    .word DBkillboulder_getPushPoint
dll_data_relocs
dll_got_end

dll_text

glabel DBkillboulder_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel DBkillboulder_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel DBkillboulder_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x28
/* 0028 */ sw     $a2, 0x30($sp)
/* 002C */ or     $a2, $a1, $zero
/* 0030 */ sw     $ra, 0x1C($sp)
/* 0034 */ sw     $gp, 0x18($sp)
/* 0038 */ sw     $a1, 0x2C($sp)
/* 003C */ lw     $t9, GOT_objAddObjectType($gp)
/* 0040 */ lw     $v1, 0xB8($a0)
/* 0044 */ sw     $a2, 0x2C($sp)
/* 0048 */ sw     $a0, 0x28($sp)
/* 004C */ addiu  $a1, $zero, 0x2D
/* 0050 */ jalr   $t9
/* 0054 */ sw     $v1, 0x24($sp)
/* 0058 */ lw     $a0, 0x28($sp)
/* 005C */ lw     $a2, 0x2C($sp)
/* 0060 */ lw     $gp, 0x18($sp)
/* 0064 */ lw     $t7, 0x54($a0)
/* 0068 */ lw     $v1, 0x24($sp)
/* 006C */ addiu  $t6, $zero, 0x12
/* 0070 */ sb     $t6, 0x5F($t7)
/* 0074 */ lw     $t9, 0x54($a0)
/* 0078 */ addiu  $t8, $zero, 0x1
/* 007C */ lui    $at, 0x42F0
/* 0080 */ sb     $t8, 0x60($t9)
/* 0084 */ lw     $v0, 0x54($a0)
/* 0088 */ mtc1   $at, $f0
/* 008C */ lui    $at, 0x4F80
/* 0090 */ lh     $t0, 0x58($v0)
/* 0094 */ andi   $t1, $t0, 0xFFFE
/* 0098 */ sh     $t1, 0x58($v0)
/* 009C */ lwc1   $f4, 0x8($a2)
/* 00A0 */ lw     $a1, 0x50($a0)
/* 00A4 */ swc1   $f4, 0xC($a0)
/* 00A8 */ lwc1   $f6, 0xC($a2)
/* 00AC */ swc1   $f6, 0x10($a0)
/* 00B0 */ lwc1   $f8, 0x10($a2)
/* 00B4 */ swc1   $f8, 0x14($a0)
/* 00B8 */ lbu    $t2, 0x18($a2)
/* 00BC */ lwc1   $f10, 0x4($a1)
/* 00C0 */ mtc1   $t2, $f16
/* 00C4 */ bgez   $t2, .LD8
/* 00C8 */ cvt.s.w $f18, $f16
/* 00CC */ mtc1   $at, $f4
/* 00D0 */ nop
/* 00D4 */ add.s  $f18, $f18, $f4
.LD8:
/* 00D8 */ div.s  $f6, $f18, $f0
/* 00DC */ lui    $at, 0x4F80
/* 00E0 */ mul.s  $f8, $f10, $f6
/* 00E4 */ swc1   $f8, 0x8($a0)
/* 00E8 */ lbu    $t3, 0x18($a2)
/* 00EC */ lwc1   $f16, 0x4($a1)
/* 00F0 */ mtc1   $t3, $f4
/* 00F4 */ bgez   $t3, .L108
/* 00F8 */ cvt.s.w $f18, $f4
/* 00FC */ mtc1   $at, $f10
/* 0100 */ nop
/* 0104 */ add.s  $f18, $f18, $f10
.L108:
/* 0108 */ div.s  $f6, $f18, $f0
/* 010C */ lui    $at, 0x41A0
/* 0110 */ mtc1   $at, $f10
/* 0114 */ mul.s  $f8, $f16, $f6
/* 0118 */ swc1   $f8, 0x8($v1)
/* 011C */ lwc1   $f4, 0x1C($a2)
/* 0120 */ mul.s  $f18, $f4, $f10
/* 0124 */ swc1   $f18, 0x0($v1)
/* 0128 */ lbu    $t4, 0x19($a2)
/* 012C */ sll    $t5, $t4, 2
/* 0130 */ sw     $t5, 0x10($v1)
/* 0134 */ lw     $v0, 0x64($a0)
/* 0138 */ beql   $v0, $zero, .L160
/* 013C */ sb     $zero, 0x14($v1)
/* 0140 */ lw     $t6, 0x30($v0)
/* 0144 */ ori    $t7, $t6, 0xA30
/* 0148 */ sw     $t7, 0x30($v0)
/* 014C */ lw     $v0, 0x64($a0)
/* 0150 */ lw     $t8, 0x30($v0)
/* 0154 */ ori    $t9, $t8, 0x8000
/* 0158 */ sw     $t9, 0x30($v0)
/* 015C */ sb     $zero, 0x14($v1)
.L160:
/* 0160 */ sb     $zero, 0x15($v1)
/* 0164 */ lw     $v0, 0x64($a0)
/* 0168 */ lw     $t0, 0x30($v0)
/* 016C */ ori    $t1, $t0, 0x1000
/* 0170 */ sw     $t1, 0x30($v0)
/* 0174 */ sw     $zero, 0xC($v1)
/* 0178 */ lw     $ra, 0x1C($sp)
/* 017C */ jr     $ra
/* 0180 */ addiu  $sp, $sp, 0x28

# export 1
glabel DBkillboulder_control
/* 0184 */ lui    $gp, 0x0
/* 0188 */ ori    $gp, $gp, 0x0
/* 018C */ nop
/* 0190 */ addiu  $sp, $sp, -0x98
/* 0194 */ sw     $s2, 0x38($sp)
/* 0198 */ or     $s2, $a0, $zero
/* 019C */ sw     $ra, 0x44($sp)
/* 01A0 */ sw     $gp, 0x40($sp)
/* 01A4 */ sw     $s3, 0x3C($sp)
/* 01A8 */ sw     $s1, 0x34($sp)
/* 01AC */ sw     $s0, 0x30($sp)
/* 01B0 */ sdc1   $f20, 0x28($sp)
/* 01B4 */ lw     $t9, GOT_objGetPlayer($gp)
/* 01B8 */ lw     $s3, 0xB8($s2)
/* 01BC */ lw     $s1, 0x4C($s2)
/* 01C0 */ jalr   $t9
/* 01C4 */ nop
/* 01C8 */ sw     $v0, 0x8C($sp)
/* 01CC */ lbu    $t6, 0x14($s3)
/* 01D0 */ lw     $gp, 0x40($sp)
/* 01D4 */ sltiu  $at, $t6, 0x8
/* 01D8 */ beql   $at, $zero, .L834
/* 01DC */ lw     $t8, 0x68($s2)
/* 01E0 */ lw     $at, GOT_ro($gp)
/* 01E4 */ sll    $t6, $t6, 2
/* 01E8 */ addu   $at, $at, $t6
/* 01EC */ lw     $t6, %lo(jtbl_4C)($at)
/* 01F0 */ addu   $t6, $t6, $gp
/* 01F4 */ jr     $t6
/* 01F8 */ nop
.L1FC:
/* 01FC */ lwc1   $f4, 0x8($s3)
/* 0200 */ lw     $t7, 0x50($s2)
/* 0204 */ lw     $t8, 0x64($s2)
/* 0208 */ swc1   $f4, 0x8($s2)
/* 020C */ lwc1   $f6, 0x0($t7)
/* 0210 */ b      .L830
/* 0214 */ swc1   $f6, 0x0($t8)
.L218:
/* 0218 */ lw     $s0, GOT_gDLL_amsfx($gp)
/* 021C */ lw     $a0, 0xC($s3)
/* 0220 */ lw     $t9, 0x0($s0)
/* 0224 */ lw     $t0, 0x0($t9)
/* 0228 */ lw     $t9, 0x24($t0)  # gDLL_amsfx[8]
/* 022C */ jalr   $t9
/* 0230 */ nop
/* 0234 */ beqz   $v0, .L258
/* 0238 */ lw     $gp, 0x40($sp)
/* 023C */ lw     $t1, 0x0($s0)
/* 0240 */ lw     $a0, 0xC($s3)
/* 0244 */ lw     $t2, 0x0($t1)
/* 0248 */ lw     $t9, 0x1C($t2)  # gDLL_amsfx[6]
/* 024C */ jalr   $t9
/* 0250 */ nop
/* 0254 */ lw     $gp, 0x40($sp)
.L258:
/* 0258 */ lw     $t3, 0x0($s0)
/* 025C */ sw     $zero, 0x10($sp)
/* 0260 */ sw     $zero, 0x14($sp)
/* 0264 */ sw     $zero, 0x18($sp)
/* 0268 */ lw     $t4, 0x0($t3)
/* 026C */ or     $a0, $s2, $zero
/* 0270 */ addiu  $a1, $zero, 0x389
/* 0274 */ lw     $t9, 0xC($t4)  # gDLL_amsfx[2]
/* 0278 */ addiu  $a2, $zero, 0x7F
/* 027C */ addiu  $a3, $s3, 0xC
/* 0280 */ jalr   $t9
/* 0284 */ nop
/* 0288 */ lbu    $t5, 0x15($s3)
/* 028C */ mtc1   $zero, $f8
/* 0290 */ mtc1   $zero, $f10
/* 0294 */ lw     $gp, 0x40($sp)
/* 0298 */ ori    $t6, $t5, 0x2
/* 029C */ sb     $t6, 0x15($s3)
/* 02A0 */ swc1   $f8, 0x24($s2)
/* 02A4 */ swc1   $f10, 0x2C($s2)
/* 02A8 */ lwc1   $f16, 0x0($s3)
/* 02AC */ lui    $at, 0x4120
/* 02B0 */ mtc1   $at, $f18
/* 02B4 */ lw     $t7, 0x64($s2)
/* 02B8 */ swc1   $f16, 0x28($s2)
/* 02BC */ addiu  $t8, $zero, 0x2
/* 02C0 */ swc1   $f18, 0x0($t7)
/* 02C4 */ sb     $t8, 0x14($s3)
.L2C8:
/* 02C8 */ lw     $t9, GOT_objMove($gp)
/* 02CC */ or     $a0, $s2, $zero
/* 02D0 */ lw     $a1, 0x24($s2)
/* 02D4 */ lw     $a2, 0x28($s2)
/* 02D8 */ jalr   $t9
/* 02DC */ lw     $a3, 0x2C($s2)
/* 02E0 */ lwc1   $f4, 0x10($s2)
/* 02E4 */ lwc1   $f6, 0xC($s1)
/* 02E8 */ lui    $at, 0x43C8
/* 02EC */ mtc1   $at, $f8
/* 02F0 */ sub.s  $f2, $f4, $f6
/* 02F4 */ lw     $gp, 0x40($sp)
/* 02F8 */ addiu  $t0, $zero, 0x3
/* 02FC */ c.lt.s $f8, $f2
/* 0300 */ nop
/* 0304 */ bc1f   .L310
/* 0308 */ nop
/* 030C */ sb     $t0, 0x14($s3)
.L310:
/* 0310 */ lw     $at, GOT_ro($gp)
/* 0314 */ lwc1   $f8, 0x8($s2)
/* 0318 */ lwc1   $f10, %lo(ro_6C)($at)
/* 031C */ lw     $at, GOT_D_8008C958($gp)
/* 0320 */ lwc1   $f16, 0x0($at)
/* 0324 */ lui    $at, 0x3F80
/* 0328 */ mtc1   $at, $f4
/* 032C */ mul.s  $f18, $f10, $f16
/* 0330 */ sub.s  $f6, $f4, $f18
/* 0334 */ mul.s  $f10, $f8, $f6
/* 0338 */ b      .L830
/* 033C */ swc1   $f10, 0x8($s2)
.L340:
/* 0340 */ lw     $v1, 0x64($s2)
/* 0344 */ addiu  $at, $zero, -0x1001
/* 0348 */ lw     $t1, 0x30($v1)
/* 034C */ and    $t2, $t1, $at
/* 0350 */ sw     $t2, 0x30($v1)
/* 0354 */ lwc1   $f16, 0x8($s3)
/* 0358 */ swc1   $f16, 0x8($s2)
/* 035C */ lw     $t9, GOT_mathRnd($gp)
/* 0360 */ lw     $s0, 0x10($s3)
/* 0364 */ negu   $a0, $s0
/* 0368 */ jalr   $t9
/* 036C */ or     $a1, $s0, $zero
/* 0370 */ mtc1   $v0, $f4
/* 0374 */ lw     $t3, 0x8C($sp)
/* 0378 */ lw     $gp, 0x40($sp)
/* 037C */ cvt.s.w $f18, $f4
/* 0380 */ lwc1   $f8, 0xC($t3)
/* 0384 */ add.s  $f6, $f18, $f8
/* 0388 */ swc1   $f6, 0xC($s2)
/* 038C */ lw     $s0, 0x10($s3)
/* 0390 */ lw     $t9, GOT_mathRnd($gp)
/* 0394 */ negu   $a0, $s0
/* 0398 */ jalr   $t9
/* 039C */ or     $a1, $s0, $zero
/* 03A0 */ mtc1   $v0, $f10
/* 03A4 */ lw     $t4, 0x8C($sp)
/* 03A8 */ lw     $gp, 0x40($sp)
/* 03AC */ cvt.s.w $f16, $f10
/* 03B0 */ lwc1   $f4, 0x14($t4)
/* 03B4 */ lw     $at, GOT_ro($gp)
/* 03B8 */ add.s  $f18, $f16, $f4
/* 03BC */ swc1   $f18, 0x14($s2)
/* 03C0 */ lwc1   $f6, 0x14($s2)
/* 03C4 */ lwc1   $f8, %lo(ro_70)($at)
/* 03C8 */ c.lt.s $f8, $f6
/* 03CC */ nop
/* 03D0 */ bc1f   .L404
/* 03D4 */ nop
/* 03D8 */ lw     $t9, GOT_mathRnd($gp)
/* 03DC */ addiu  $a0, $zero, 0x12C
/* 03E0 */ addiu  $a1, $zero, 0x190
/* 03E4 */ jalr   $t9
/* 03E8 */ nop
/* 03EC */ mtc1   $v0, $f16
/* 03F0 */ lwc1   $f10, 0x14($s2)
/* 03F4 */ lw     $gp, 0x40($sp)
/* 03F8 */ cvt.s.w $f4, $f16
/* 03FC */ sub.s  $f18, $f10, $f4
/* 0400 */ swc1   $f18, 0x14($s2)
.L404:
/* 0404 */ lw     $t9, GOT_objGetGroup($gp)
/* 0408 */ addiu  $a0, $zero, 0x2D
/* 040C */ addiu  $a1, $sp, 0x84
/* 0410 */ jalr   $t9
/* 0414 */ nop
/* 0418 */ lw     $t9, 0x84($sp)
/* 041C */ mtc1   $zero, $f8
/* 0420 */ mtc1   $zero, $f6
/* 0424 */ mtc1   $zero, $f16
/* 0428 */ mtc1   $zero, $f20
/* 042C */ lw     $gp, 0x40($sp)
/* 0430 */ or     $s1, $zero, $zero
/* 0434 */ swc1   $f8, 0x6C($sp)
/* 0438 */ swc1   $f6, 0x74($sp)
/* 043C */ blez   $t9, .L4E4
/* 0440 */ swc1   $f16, 0x70($sp)
/* 0444 */ or     $s0, $v0, $zero
/* 0448 */ lw     $a0, 0x0($s0)
.L44C:
/* 044C */ beql   $s2, $a0, .L4D0
/* 0450 */ lw     $t0, 0x84($sp)
/* 0454 */ lw     $t5, 0x68($a0)
/* 0458 */ lw     $t6, 0x0($t5)
/* 045C */ lw     $t9, 0x20($t6)
/* 0460 */ jalr   $t9
/* 0464 */ nop
/* 0468 */ addiu  $at, $zero, 0x1
/* 046C */ bne    $v0, $at, .L4CC
/* 0470 */ lw     $gp, 0x40($sp)
/* 0474 */ lw     $a0, 0x0($s0)
/* 0478 */ or     $a1, $s2, $zero
/* 047C */ lui    $a2, 0x4348
/* 0480 */ lw     $t7, 0x68($a0)
/* 0484 */ addiu  $a3, $sp, 0x60
/* 0488 */ lw     $t8, 0x0($t7)
/* 048C */ lw     $t9, 0x30($t8)
/* 0490 */ jalr   $t9
/* 0494 */ nop
/* 0498 */ beqz   $v0, .L4CC
/* 049C */ lw     $gp, 0x40($sp)
/* 04A0 */ lui    $at, 0x3F80
/* 04A4 */ mtc1   $at, $f10
/* 04A8 */ lwc1   $f4, 0x6C($sp)
/* 04AC */ lwc1   $f18, 0x60($sp)
/* 04B0 */ lwc1   $f6, 0x74($sp)
/* 04B4 */ lwc1   $f16, 0x68($sp)
/* 04B8 */ add.s  $f20, $f20, $f10
/* 04BC */ add.s  $f8, $f4, $f18
/* 04C0 */ add.s  $f10, $f6, $f16
/* 04C4 */ swc1   $f8, 0x6C($sp)
/* 04C8 */ swc1   $f10, 0x74($sp)
.L4CC:
/* 04CC */ lw     $t0, 0x84($sp)
.L4D0:
/* 04D0 */ addiu  $s1, $s1, 0x1
/* 04D4 */ addiu  $s0, $s0, 0x4
/* 04D8 */ slt    $at, $s1, $t0
/* 04DC */ bnel   $at, $zero, .L44C
/* 04E0 */ lw     $a0, 0x0($s0)
.L4E4:
/* 04E4 */ mtc1   $zero, $f4
/* 04E8 */ lwc1   $f18, 0x6C($sp)
/* 04EC */ or     $a0, $s2, $zero
/* 04F0 */ c.eq.s $f20, $f4
/* 04F4 */ mtc1   $zero, $f4
/* 04F8 */ addiu  $t1, $s3, 0x4
/* 04FC */ bc1tl  .L528
/* 0500 */ mtc1   $zero, $f18
/* 0504 */ lwc1   $f6, 0x74($sp)
/* 0508 */ div.s  $f8, $f18, $f20
/* 050C */ div.s  $f16, $f6, $f20
/* 0510 */ swc1   $f8, 0x6C($sp)
/* 0514 */ swc1   $f16, 0x74($sp)
/* 0518 */ swc1   $f8, 0xC($s2)
/* 051C */ lwc1   $f10, 0x74($sp)
/* 0520 */ swc1   $f10, 0x14($s2)
/* 0524 */ mtc1   $zero, $f18
.L528:
/* 0528 */ lw     $at, GOT_ro($gp)
/* 052C */ swc1   $f4, 0x24($s2)
/* 0530 */ swc1   $f18, 0x2C($s2)
/* 0534 */ lwc1   $f6, %lo(ro_74)($at)
/* 0538 */ lw     $a1, 0xC($s2)
/* 053C */ lw     $a2, 0x10($s2)
/* 0540 */ swc1   $f6, 0x28($s2)
/* 0544 */ lw     $t9, GOT_hitTrackHeightNearest($gp)
/* 0548 */ lw     $a3, 0x14($s2)
/* 054C */ sw     $zero, 0x14($sp)
/* 0550 */ jalr   $t9
/* 0554 */ sw     $t1, 0x10($sp)
/* 0558 */ lwc1   $f16, 0x10($s2)
/* 055C */ lwc1   $f8, 0x4($s3)
/* 0560 */ lw     $gp, 0x40($sp)
/* 0564 */ addiu  $t4, $zero, 0x4
/* 0568 */ sub.s  $f10, $f16, $f8
/* 056C */ swc1   $f10, 0x4($s3)
/* 0570 */ lw     $a0, 0x54($s2)
/* 0574 */ lh     $t2, 0x58($a0)
/* 0578 */ ori    $t3, $t2, 0x1
/* 057C */ sh     $t3, 0x58($a0)
/* 0580 */ sb     $t4, 0x14($s3)
.L584:
/* 0584 */ lw     $at, GOT_ro($gp)
/* 0588 */ lwc1   $f4, 0x10($s2)
/* 058C */ lwc1   $f18, 0x4($s3)
/* 0590 */ lwc1   $f14, %lo(ro_78)($at)
/* 0594 */ lui    $at, 0x3F80
/* 0598 */ mtc1   $at, $f6
/* 059C */ sub.s  $f2, $f4, $f18
/* 05A0 */ lui    $at, 0x43C8
/* 05A4 */ mtc1   $at, $f16
/* 05A8 */ nop
/* 05AC */ div.s  $f8, $f2, $f16
/* 05B0 */ sub.s  $f0, $f6, $f8
/* 05B4 */ c.lt.s $f0, $f14
/* 05B8 */ nop
/* 05BC */ bc1f   .L5C4
/* 05C0 */ nop
.L5C4:
/* 05C4 */ lw     $at, GOT_ro($gp)
/* 05C8 */ lwc1   $f10, 0x28($s2)
/* 05CC */ or     $a0, $s2, $zero
/* 05D0 */ lwc1   $f4, %lo(ro_7C)($at)
/* 05D4 */ lw     $at, GOT_ro($gp)
/* 05D8 */ lw     $a1, 0x24($s2)
/* 05DC */ mul.s  $f18, $f10, $f4
/* 05E0 */ lw     $a3, 0x2C($s2)
/* 05E4 */ swc1   $f18, 0x28($s2)
/* 05E8 */ lwc1   $f16, 0x28($s2)
/* 05EC */ lwc1   $f6, %lo(ro_80)($at)
/* 05F0 */ add.s  $f8, $f16, $f6
/* 05F4 */ swc1   $f8, 0x28($s2)
/* 05F8 */ lw     $t9, GOT_objMove($gp)
/* 05FC */ lw     $a2, 0x28($s2)
/* 0600 */ jalr   $t9
/* 0604 */ nop
/* 0608 */ lwc1   $f10, 0x10($s2)
/* 060C */ lwc1   $f4, 0x4($s3)
/* 0610 */ lw     $gp, 0x40($sp)
/* 0614 */ c.lt.s $f10, $f4
/* 0618 */ nop
/* 061C */ bc1fl  .L654
/* 0620 */ lw     $t8, 0x54($s2)
/* 0624 */ lbu    $t5, 0x15($s3)
/* 0628 */ andi   $t6, $t5, 0x1
/* 062C */ beql   $t6, $zero, .L64C
/* 0630 */ addiu  $t7, $zero, 0x5
/* 0634 */ lw     $t9, GOT_objFreeObject($gp)
/* 0638 */ or     $a0, $s2, $zero
/* 063C */ jalr   $t9
/* 0640 */ nop
/* 0644 */ lw     $gp, 0x40($sp)
/* 0648 */ addiu  $t7, $zero, 0x5
.L64C:
/* 064C */ sb     $t7, 0x14($s3)
/* 0650 */ lw     $t8, 0x54($s2)
.L654:
/* 0654 */ addiu  $a1, $zero, 0x10
/* 0658 */ sw     $a1, 0x44($t8)
/* 065C */ lw     $t9, 0x54($s2)
/* 0660 */ b      .L830
/* 0664 */ sw     $a1, 0x40($t9)
.L668:
/* 0668 */ lw     $s0, GOT_gDLL_amsfx($gp)
/* 066C */ lw     $a0, 0xC($s3)
/* 0670 */ lw     $t0, 0x0($s0)
/* 0674 */ lw     $t1, 0x0($t0)
/* 0678 */ lw     $t9, 0x24($t1)  # gDLL_amsfx[8]
/* 067C */ jalr   $t9
/* 0680 */ nop
/* 0684 */ beqz   $v0, .L6A8
/* 0688 */ lw     $gp, 0x40($sp)
/* 068C */ lw     $t2, 0x0($s0)
/* 0690 */ lw     $a0, 0xC($s3)
/* 0694 */ lw     $t3, 0x0($t2)
/* 0698 */ lw     $t9, 0x1C($t3)  # gDLL_amsfx[6]
/* 069C */ jalr   $t9
/* 06A0 */ nop
/* 06A4 */ lw     $gp, 0x40($sp)
.L6A8:
/* 06A8 */ lw     $t4, 0x0($s0)
/* 06AC */ sw     $zero, 0x10($sp)
/* 06B0 */ sw     $zero, 0x14($sp)
/* 06B4 */ sw     $zero, 0x18($sp)
/* 06B8 */ lw     $t5, 0x0($t4)
/* 06BC */ or     $a0, $s2, $zero
/* 06C0 */ addiu  $a1, $zero, 0x389
/* 06C4 */ lw     $t9, 0xC($t5)  # gDLL_amsfx[2]
/* 06C8 */ addiu  $a2, $zero, 0x7F
/* 06CC */ addiu  $a3, $s3, 0xC
/* 06D0 */ jalr   $t9
/* 06D4 */ nop
/* 06D8 */ lw     $v1, 0x64($s2)
/* 06DC */ lw     $gp, 0x40($sp)
/* 06E0 */ addiu  $t8, $zero, 0x4000
/* 06E4 */ lw     $t6, 0x30($v1)
/* 06E8 */ or     $a0, $s2, $zero
/* 06EC */ addiu  $a1, $zero, 0x1
/* 06F0 */ ori    $t7, $t6, 0x1000
/* 06F4 */ sw     $t7, 0x30($v1)
/* 06F8 */ sh     $t8, 0x2($s2)
/* 06FC */ lw     $t9, GOT_objSetModelNo($gp)
/* 0700 */ jalr   $t9
/* 0704 */ nop
/* 0708 */ lw     $t0, 0x50($s2)
/* 070C */ lui    $at, 0x4040
/* 0710 */ mtc1   $at, $f16
/* 0714 */ lwc1   $f18, 0x4($t0)
/* 0718 */ lw     $gp, 0x40($sp)
/* 071C */ addiu  $t1, $zero, 0x3C
/* 0720 */ mul.s  $f6, $f18, $f16
/* 0724 */ addiu  $t2, $zero, 0x6
/* 0728 */ swc1   $f6, 0x8($s2)
/* 072C */ sw     $t1, 0x18($s3)
/* 0730 */ b      .L830
/* 0734 */ sb     $t2, 0x14($s3)
.L738:
/* 0738 */ lw     $v1, 0x64($s2)
/* 073C */ addiu  $a1, $zero, 0x10
/* 0740 */ lw     $a2, GOT_D_8008C950($gp)
/* 0744 */ lw     $t3, 0x30($v1)
/* 0748 */ lw     $at, GOT_ro($gp)
/* 074C */ addiu  $t0, $zero, 0x7
/* 0750 */ ori    $t4, $t3, 0x1000
/* 0754 */ sw     $t4, 0x30($v1)
/* 0758 */ lw     $t5, 0x54($s2)
/* 075C */ sw     $a1, 0x44($t5)
/* 0760 */ lw     $t9, 0x54($s2)
/* 0764 */ sw     $a1, 0x40($t9)
/* 0768 */ lw     $a0, 0x54($s2)
/* 076C */ lh     $t6, 0x58($a0)
/* 0770 */ ori    $t7, $t6, 0x1
/* 0774 */ sh     $t7, 0x58($a0)
/* 0778 */ lbu    $t8, 0x0($a2)
/* 077C */ lwc1   $f8, %lo(ro_84)($at)
/* 0780 */ lui    $at, 0x4F80
/* 0784 */ mtc1   $t8, $f10
/* 0788 */ bgez   $t8, .L79C
/* 078C */ cvt.s.w $f4, $f10
/* 0790 */ mtc1   $at, $f18
/* 0794 */ nop
/* 0798 */ add.s  $f4, $f4, $f18
.L79C:
/* 079C */ mul.s  $f16, $f8, $f4
/* 07A0 */ lui    $at, 0x3F80
/* 07A4 */ mtc1   $at, $f6
/* 07A8 */ lwc1   $f18, 0x8($s2)
/* 07AC */ add.s  $f10, $f6, $f16
/* 07B0 */ mul.s  $f8, $f18, $f10
/* 07B4 */ swc1   $f8, 0x8($s2)
/* 07B8 */ lw     $v0, 0x18($s3)
/* 07BC */ bgezl  $v0, .L7D0
/* 07C0 */ lbu    $t1, 0x0($a2)
/* 07C4 */ sb     $t0, 0x14($s3)
/* 07C8 */ lw     $v0, 0x18($s3)
/* 07CC */ lbu    $t1, 0x0($a2)
.L7D0:
/* 07D0 */ subu   $t2, $v0, $t1
/* 07D4 */ b      .L830
/* 07D8 */ sw     $t2, 0x18($s3)
.L7DC:
/* 07DC */ lw     $v1, 0x64($s2)
/* 07E0 */ or     $a0, $s2, $zero
/* 07E4 */ or     $a1, $zero, $zero
/* 07E8 */ lw     $t3, 0x30($v1)
/* 07EC */ ori    $t4, $t3, 0x1000
/* 07F0 */ sw     $t4, 0x30($v1)
/* 07F4 */ lw     $t9, GOT_objSetModelNo($gp)
/* 07F8 */ jalr   $t9
/* 07FC */ nop
/* 0800 */ lwc1   $f4, 0x8($s3)
/* 0804 */ lw     $gp, 0x40($sp)
/* 0808 */ swc1   $f4, 0x8($s2)
/* 080C */ lbu    $t5, 0x15($s3)
/* 0810 */ andi   $t9, $t5, 0xFFFD
/* 0814 */ sb     $t9, 0x15($s3)
/* 0818 */ lw     $a0, 0x54($s2)
/* 081C */ lh     $t6, 0x58($a0)
/* 0820 */ andi   $t7, $t6, 0xFFFE
/* 0824 */ sh     $t7, 0x58($a0)
/* 0828 */ sb     $zero, 0x14($s3)
/* 082C */ sh     $zero, 0x2($s2)
.L830:
/* 0830 */ lw     $t8, 0x68($s2)
.L834:
/* 0834 */ lw     $s0, 0x64($s2)
/* 0838 */ or     $a0, $s2, $zero
/* 083C */ lw     $t0, 0x0($t8)
/* 0840 */ lw     $t9, 0x20($t0)
/* 0844 */ jalr   $t9
/* 0848 */ nop
/* 084C */ addiu  $at, $zero, 0x1
/* 0850 */ bne    $v0, $at, .L888
/* 0854 */ lw     $gp, 0x40($sp)
/* 0858 */ lw     $t1, 0x30($s0)
/* 085C */ addiu  $at, $zero, -0x1001
/* 0860 */ and    $t2, $t1, $at
/* 0864 */ sw     $t2, 0x30($s0)
/* 0868 */ lwc1   $f6, 0xC($s2)
/* 086C */ swc1   $f6, 0x20($s0)
/* 0870 */ lwc1   $f16, 0x14($s2)
/* 0874 */ swc1   $f16, 0x28($s0)
/* 0878 */ lw     $t3, 0x8C($sp)
/* 087C */ lwc1   $f18, 0x10($t3)
/* 0880 */ b      .L894
/* 0884 */ swc1   $f18, 0x24($s0)
.L888:
/* 0888 */ lw     $t4, 0x30($s0)
/* 088C */ ori    $t5, $t4, 0x1000
/* 0890 */ sw     $t5, 0x30($s0)
.L894:
/* 0894 */ lw     $ra, 0x44($sp)
/* 0898 */ ldc1   $f20, 0x28($sp)
/* 089C */ lw     $s0, 0x30($sp)
/* 08A0 */ lw     $s1, 0x34($sp)
/* 08A4 */ lw     $s2, 0x38($sp)
/* 08A8 */ lw     $s3, 0x3C($sp)
/* 08AC */ jr     $ra
/* 08B0 */ addiu  $sp, $sp, 0x98

# export 2
glabel DBkillboulder_update
/* 08B4 */ sw     $a0, 0x0($sp)
/* 08B8 */ jr     $ra
/* 08BC */ nop

# export 3
glabel DBkillboulder_print
/* 08C0 */ lui    $gp, 0x0
/* 08C4 */ ori    $gp, $gp, 0x0
/* 08C8 */ nop
/* 08CC */ addiu  $sp, $sp, -0x28
/* 08D0 */ sw     $ra, 0x24($sp)
/* 08D4 */ sw     $gp, 0x20($sp)
/* 08D8 */ lw     $v0, 0xB8($a0)
/* 08DC */ lw     $t7, 0x38($sp)
/* 08E0 */ lui    $at, 0x3F80
/* 08E4 */ lbu    $t6, 0x14($v0)
/* 08E8 */ beql   $t6, $zero, .L90C
/* 08EC */ lw     $ra, 0x24($sp)
/* 08F0 */ lw     $t9, GOT_objDrawModel($gp)
/* 08F4 */ mtc1   $at, $f18
/* 08F8 */ sw     $t7, 0x10($sp)
/* 08FC */ jalr   $t9
/* 0900 */ swc1   $f18, 0x14($sp)
/* 0904 */ lw     $gp, 0x20($sp)
/* 0908 */ lw     $ra, 0x24($sp)
.L90C:
/* 090C */ addiu  $sp, $sp, 0x28
/* 0910 */ jr     $ra
/* 0914 */ nop

# export 4
glabel DBkillboulder_free
/* 0918 */ lui    $gp, 0x0
/* 091C */ ori    $gp, $gp, 0x0
/* 0920 */ nop
/* 0924 */ addiu  $sp, $sp, -0x20
/* 0928 */ sw     $ra, 0x1C($sp)
/* 092C */ sw     $gp, 0x18($sp)
/* 0930 */ sw     $a1, 0x24($sp)
/* 0934 */ or     $a2, $a0, $zero
/* 0938 */ lw     $v0, 0xB8($a2)
/* 093C */ lw     $a1, 0xC($v0)
/* 0940 */ beqz   $a1, .L970
/* 0944 */ nop
/* 0948 */ lw     $t6, GOT_gDLL_amsfx($gp)
/* 094C */ sw     $a2, 0x20($sp)
/* 0950 */ or     $a0, $a1, $zero
/* 0954 */ lw     $t6, 0x0($t6)
/* 0958 */ lw     $t7, 0x0($t6)
/* 095C */ lw     $t9, 0x1C($t7)  # gDLL_amsfx[6]
/* 0960 */ jalr   $t9
/* 0964 */ nop
/* 0968 */ lw     $gp, 0x18($sp)
/* 096C */ lw     $a2, 0x20($sp)
.L970:
/* 0970 */ lw     $t9, GOT_objFreeObjectType($gp)
/* 0974 */ or     $a0, $a2, $zero
/* 0978 */ addiu  $a1, $zero, 0x2D
/* 097C */ jalr   $t9
/* 0980 */ nop
/* 0984 */ lw     $gp, 0x18($sp)
/* 0988 */ lw     $ra, 0x1C($sp)
/* 098C */ addiu  $sp, $sp, 0x20
/* 0990 */ jr     $ra
/* 0994 */ nop

# export 5
glabel DBkillboulder_getModelFlags
/* 0998 */ sw     $a0, 0x0($sp)
/* 099C */ or     $v0, $zero, $zero
/* 09A0 */ jr     $ra
/* 09A4 */ nop

# export 6
glabel DBkillboulder_getStateSize
/* 09A8 */ sw     $a0, 0x0($sp)
/* 09AC */ sw     $a1, 0x4($sp)
/* 09B0 */ addiu  $v0, $zero, 0x1C
/* 09B4 */ jr     $ra
/* 09B8 */ nop

# export 7; 0 at rest, 2 going up, 1 falling, 3 broken on the floor (from state 0-7)
# export 7
glabel DBkillboulder_getPhase
/* 09BC */ lui    $gp, 0x0
/* 09C0 */ ori    $gp, $gp, 0x0
/* 09C4 */ nop
/* 09C8 */ lw     $v0, 0xB8($a0)
/* 09CC */ lbu    $t6, 0x14($v0)
/* 09D0 */ or     $v0, $zero, $zero
/* 09D4 */ sltiu  $at, $t6, 0x8
/* 09D8 */ beqz   $at, .LA1C
/* 09DC */ nop
/* 09E0 */ lw     $at, GOT_ro($gp)
/* 09E4 */ sll    $t6, $t6, 2
/* 09E8 */ addu   $at, $at, $t6
/* 09EC */ lw     $t6, %lo(jtbl_88)($at)
/* 09F0 */ addu   $t6, $t6, $gp
/* 09F4 */ jr     $t6
/* 09F8 */ nop
.L9FC:
/* 09FC */ jr     $ra
/* 0A00 */ or     $v0, $zero, $zero
.LA04:
/* 0A04 */ jr     $ra
/* 0A08 */ addiu  $v0, $zero, 0x2
.LA0C:
/* 0A0C */ jr     $ra
/* 0A10 */ addiu  $v0, $zero, 0x1
.LA14:
/* 0A14 */ jr     $ra
/* 0A18 */ addiu  $v0, $zero, 0x3
.LA1C:
/* 0A1C */ jr     $ra
/* 0A20 */ nop

# export 8; takes the place of the caller (kill bot) and goes to state 1
# export 8
glabel DBkillboulder_start
/* 0A24 */ lwc1   $f4, 0xC($a1)
/* 0A28 */ lw     $v0, 0xB8($a0)
/* 0A2C */ addiu  $t6, $zero, 0x1
/* 0A30 */ swc1   $f4, 0xC($a0)
/* 0A34 */ lwc1   $f6, 0x10($a1)
/* 0A38 */ swc1   $f6, 0x10($a0)
/* 0A3C */ lwc1   $f8, 0x14($a1)
/* 0A40 */ swc1   $f8, 0x14($a0)
/* 0A44 */ sb     $t6, 0x14($v0)
/* 0A48 */ jr     $ra
/* 0A4C */ nop

# export 9; flag 1: deletes itself when it reaches the floor
# export 9
glabel DBkillboulder_setDeleteFlag
/* 0A50 */ lw     $v0, 0xB8($a0)
/* 0A54 */ lbu    $t6, 0x15($v0)
/* 0A58 */ ori    $t7, $t6, 0x1
/* 0A5C */ sb     $t7, 0x15($v0)
/* 0A60 */ jr     $ra
/* 0A64 */ nop

# export 10; if flag 2 goes to state 5, where it breaks on the floor
# export 10
glabel DBkillboulder_breakNow
/* 0A68 */ lw     $v0, 0xB8($a0)
/* 0A6C */ addiu  $t8, $zero, 0x5
/* 0A70 */ lbu    $t6, 0x15($v0)
/* 0A74 */ andi   $t7, $t6, 0x2
/* 0A78 */ beqz   $t7, .LA84
/* 0A7C */ nop
/* 0A80 */ sb     $t8, 0x14($v0)
.LA84:
/* 0A84 */ jr     $ra
/* 0A88 */ nop

# export 11; if the object is near, gives a point at radius + 200 away from the boulder
# export 11
glabel DBkillboulder_getPushPoint
/* 0A8C */ lui    $gp, 0x0
/* 0A90 */ ori    $gp, $gp, 0x0
/* 0A94 */ nop
/* 0A98 */ addiu  $sp, $sp, -0x38
/* 0A9C */ sw     $s0, 0x14($sp)
/* 0AA0 */ sw     $a2, 0x40($sp)
/* 0AA4 */ or     $a2, $a1, $zero
/* 0AA8 */ or     $s0, $a0, $zero
/* 0AAC */ sw     $ra, 0x1C($sp)
/* 0AB0 */ sw     $gp, 0x18($sp)
/* 0AB4 */ sw     $a1, 0x3C($sp)
/* 0AB8 */ sw     $a3, 0x44($sp)
/* 0ABC */ lw     $t9, GOT_vec3fDistanceXZ($gp)
/* 0AC0 */ addiu  $a0, $s0, 0x18
/* 0AC4 */ addiu  $a1, $a2, 0x18
/* 0AC8 */ jalr   $t9
/* 0ACC */ sw     $a2, 0x3C($sp)
/* 0AD0 */ lui    $at, 0x4348
/* 0AD4 */ mtc1   $at, $f6
/* 0AD8 */ lwc1   $f4, 0x40($sp)
/* 0ADC */ lw     $gp, 0x18($sp)
/* 0AE0 */ lw     $v1, 0x44($sp)
/* 0AE4 */ add.s  $f2, $f4, $f6
/* 0AE8 */ lw     $a2, 0x3C($sp)
/* 0AEC */ or     $v0, $zero, $zero
/* 0AF0 */ c.lt.s $f0, $f2
/* 0AF4 */ nop
/* 0AF8 */ bc1f   .LBCC
/* 0AFC */ nop
/* 0B00 */ lwc1   $f8, 0xC($a2)
/* 0B04 */ lwc1   $f10, 0xC($s0)
/* 0B08 */ mtc1   $zero, $f0
/* 0B0C */ addiu  $a0, $sp, 0x30
/* 0B10 */ sub.s  $f16, $f8, $f10
/* 0B14 */ swc1   $f16, 0x30($sp)
/* 0B18 */ lwc1   $f4, 0x10($s0)
/* 0B1C */ lwc1   $f18, 0x10($a2)
/* 0B20 */ sub.s  $f6, $f18, $f4
/* 0B24 */ lwc1   $f18, 0x30($sp)
/* 0B28 */ swc1   $f6, 0x2C($sp)
/* 0B2C */ lwc1   $f10, 0x14($s0)
/* 0B30 */ lwc1   $f8, 0x14($a2)
/* 0B34 */ c.eq.s $f18, $f0
/* 0B38 */ lwc1   $f4, 0x2C($sp)
/* 0B3C */ sub.s  $f16, $f8, $f10
/* 0B40 */ bc1f   .LB68
/* 0B44 */ swc1   $f16, 0x28($sp)
/* 0B48 */ c.eq.s $f4, $f0
/* 0B4C */ lwc1   $f6, 0x28($sp)
/* 0B50 */ bc1f   .LB68
/* 0B54 */ nop
/* 0B58 */ c.eq.s $f6, $f0
/* 0B5C */ nop
/* 0B60 */ bc1tl  .LB8C
/* 0B64 */ lwc1   $f10, 0x30($sp)
.LB68:
/* 0B68 */ lw     $t9, GOT_guNormalize($gp)
/* 0B6C */ addiu  $a1, $sp, 0x2C
/* 0B70 */ addiu  $a2, $sp, 0x28
/* 0B74 */ jalr   $t9
/* 0B78 */ swc1   $f2, 0x24($sp)
/* 0B7C */ lw     $gp, 0x18($sp)
/* 0B80 */ lw     $v1, 0x44($sp)
/* 0B84 */ lwc1   $f2, 0x24($sp)
/* 0B88 */ lwc1   $f10, 0x30($sp)
.LB8C:
/* 0B8C */ lwc1   $f8, 0xC($s0)
/* 0B90 */ addiu  $v0, $zero, 0x1
/* 0B94 */ mul.s  $f16, $f10, $f2
/* 0B98 */ add.s  $f18, $f8, $f16
/* 0B9C */ swc1   $f18, 0x0($v1)
/* 0BA0 */ lwc1   $f6, 0x2C($sp)
/* 0BA4 */ lwc1   $f4, 0x10($s0)
/* 0BA8 */ mul.s  $f10, $f6, $f2
/* 0BAC */ add.s  $f8, $f4, $f10
/* 0BB0 */ swc1   $f8, 0x4($v1)
/* 0BB4 */ lwc1   $f18, 0x28($sp)
/* 0BB8 */ lwc1   $f16, 0x14($s0)
/* 0BBC */ mul.s  $f6, $f18, $f2
/* 0BC0 */ add.s  $f4, $f16, $f6
/* 0BC4 */ b      .LBCC
/* 0BC8 */ swc1   $f4, 0x8($v1)
.LBCC:
/* 0BCC */ lw     $ra, 0x1C($sp)
/* 0BD0 */ lw     $s0, 0x14($sp)
/* 0BD4 */ addiu  $sp, $sp, 0x38
/* 0BD8 */ jr     $ra
/* 0BDC */ nop

dll_rodata
ro_0:
    .asciz " weight %f \n"
    .balign 4
    .asciz " Crashing "
    .balign 4
    .asciz " Killing Boulder y  %f  yvel %f "
    .balign 4
    .asciz " Kill Me "
    .balign 4
jtbl_4C:
    .gpword .L1FC
    .gpword .L218
    .gpword .L2C8
    .gpword .L340
    .gpword .L584
    .gpword .L668
    .gpword .L738
    .gpword .L7DC
ro_6C:
    .word 0x3C23D70A  # 0.01f
ro_70:
    .word 0x466D3000  # 15180f
ro_74:
    .word 0xBECCCCCD  # -0.4f
ro_78:
    .word 0x3D4CCCCD  # 0.05f
ro_7C:
    .word 0x3F7FFF58  # 0.99999f
ro_80:
    .word 0xBECCCCCD  # -0.4f
ro_84:
    .word 0x3C23D70A  # 0.01f
jtbl_88:
    .gpword .L9FC
    .gpword .LA04
    .gpword .LA04
    .gpword .LA0C
    .gpword .LA0C
    .gpword .LA14
    .gpword .LA14
    .gpword .L9FC
    .word 0x00000000
    .word 0x00000000
