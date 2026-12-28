# DLL 717 (id 0x81FC): FlameObject (objects: FlameObject)
# text 0x600, rodata 0x20, data 0x0, bss 0x0
.include "dll.inc"

dll_header 11, 1, 0
dll_ctor   FlameObject_ctor
dll_dtor   FlameObject_dtor
dll_export FlameObject_setup  # 0
dll_export FlameObject_control  # 1
dll_export FlameObject_update  # 2
dll_export FlameObject_print  # 3
dll_export FlameObject_free  # 4
dll_export FlameObject_getModelFlags  # 5
dll_export FlameObject_getStateSize  # 6
dll_export FlameObject_kyteCommand  # 7
dll_export FlameObject_emptyExport8  # 8
dll_export FlameObject_kyteQuery  # 9
dll_export FlameObject_getKyteTargetType  # 10
dll_header_end

dll_got
got_import objAddObjectType, 0x10
got_import gDLL_walkgroups, 0x14
got_import bitTableGet, 0x18
got_import objGetSidekick, 0x1C
got_import objGetPlayer, 0x20
got_import vec3fDistanceSquaredXZ, 0x24
got_import gDLL_hud, 0x28
got_import bitTableSet, 0x2C
got_import gDLL_partfx, 0x30
got_import mathRnd, 0x34
got_import D_8008C958, 0x38
got_import gDLL_amsfx, 0x3C
got_import objDrawModel, 0x40
got_import objFreeObjectType, 0x44
dll_gp_relocs
    .word FlameObject_setup
    .word FlameObject_control
    .word FlameObject_print
    .word FlameObject_free
    .word FlameObject_kyteCommand
dll_data_relocs
dll_got_end

dll_text

glabel FlameObject_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel FlameObject_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel FlameObject_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x20
/* 0028 */ sw     $a2, 0x28($sp)
/* 002C */ or     $a2, $a1, $zero
/* 0030 */ sw     $ra, 0x1C($sp)
/* 0034 */ sw     $gp, 0x18($sp)
/* 0038 */ sw     $a1, 0x24($sp)
/* 003C */ lbu    $t6, 0x1F($a2)
/* 0040 */ lw     $v0, 0xB8($a0)
/* 0044 */ mtc1   $zero, $f4
/* 0048 */ sll    $t7, $t6, 8
/* 004C */ sh     $t7, 0x0($a0)
/* 0050 */ sb     $zero, 0x0($v0)
/* 0054 */ swc1   $f4, 0xC($v0)
/* 0058 */ lw     $t9, GOT_objAddObjectType($gp)
/* 005C */ addiu  $a1, $zero, 0x30
/* 0060 */ jalr   $t9
/* 0064 */ nop
/* 0068 */ lw     $gp, 0x18($sp)
/* 006C */ lw     $ra, 0x1C($sp)
/* 0070 */ addiu  $sp, $sp, 0x20
/* 0074 */ jr     $ra
/* 0078 */ nop

# export 1
glabel FlameObject_control
/* 007C */ lui    $gp, 0x0
/* 0080 */ ori    $gp, $gp, 0x0
/* 0084 */ nop
/* 0088 */ addiu  $sp, $sp, -0x68
/* 008C */ sw     $s4, 0x2C($sp)
/* 0090 */ or     $s4, $a0, $zero
/* 0094 */ sw     $ra, 0x34($sp)
/* 0098 */ sw     $gp, 0x30($sp)
/* 009C */ sw     $s3, 0x28($sp)
/* 00A0 */ sw     $s2, 0x24($sp)
/* 00A4 */ sw     $s1, 0x20($sp)
/* 00A8 */ sw     $s0, 0x1C($sp)
/* 00AC */ lw     $s0, 0xB8($s4)
/* 00B0 */ lw     $s2, 0x4C($s4)
/* 00B4 */ lbu    $t6, 0x0($s0)
/* 00B8 */ sltiu  $at, $t6, 0x5
/* 00BC */ beql   $at, $zero, .L434
/* 00C0 */ lw     $ra, 0x34($sp)
/* 00C4 */ lw     $at, GOT_ro($gp)
/* 00C8 */ sll    $t6, $t6, 2
/* 00CC */ addu   $at, $at, $t6
/* 00D0 */ lw     $t6, %lo(jtbl_0)($at)
/* 00D4 */ addu   $t6, $t6, $gp
/* 00D8 */ jr     $t6
/* 00DC */ nop
.LE0:
/* 00E0 */ lw     $t7, GOT_gDLL_walkgroups($gp)
/* 00E4 */ or     $a0, $s4, $zero
/* 00E8 */ lhu    $a1, 0x1A($s2)
/* 00EC */ lw     $t7, 0x0($t7)
/* 00F0 */ lw     $t8, 0x0($t7)
/* 00F4 */ lw     $t9, 0x38($t8)  # gDLL_walkgroups[13]
/* 00F8 */ jalr   $t9
/* 00FC */ nop
/* 0100 */ lw     $gp, 0x30($sp)
/* 0104 */ beqz   $v0, .L430
/* 0108 */ sw     $v0, 0x4($s0)
/* 010C */ lh     $a0, 0x32($v0)
/* 0110 */ addiu  $at, $zero, -0x1
/* 0114 */ beql   $a0, $at, .L140
/* 0118 */ addiu  $t2, $zero, 0x1
/* 011C */ lw     $t9, GOT_bitTableGet($gp)
/* 0120 */ jalr   $t9
/* 0124 */ nop
/* 0128 */ beqz   $v0, .L13C
/* 012C */ lw     $gp, 0x30($sp)
/* 0130 */ addiu  $t1, $zero, 0x4
/* 0134 */ b      .L430
/* 0138 */ sb     $t1, 0x0($s0)
.L13C:
/* 013C */ addiu  $t2, $zero, 0x1
.L140:
/* 0140 */ b      .L430
/* 0144 */ sb     $t2, 0x0($s0)
.L148:
/* 0148 */ lw     $t9, GOT_objGetSidekick($gp)
/* 014C */ jalr   $t9
/* 0150 */ nop
/* 0154 */ lw     $gp, 0x30($sp)
/* 0158 */ beqz   $v0, .L430
/* 015C */ or     $s0, $v0, $zero
/* 0160 */ lw     $t9, GOT_objGetPlayer($gp)
/* 0164 */ jalr   $t9
/* 0168 */ nop
/* 016C */ lw     $gp, 0x30($sp)
/* 0170 */ addiu  $a0, $v0, 0x18
/* 0174 */ addiu  $a1, $s4, 0x18
/* 0178 */ lw     $t9, GOT_vec3fDistanceSquaredXZ($gp)
/* 017C */ jalr   $t9
/* 0180 */ nop
/* 0184 */ lbu    $v0, 0x18($s2)
/* 0188 */ lw     $gp, 0x30($sp)
/* 018C */ multu  $v0, $v0
/* 0190 */ mflo   $t3
/* 0194 */ mtc1   $t3, $f4
/* 0198 */ nop
/* 019C */ cvt.s.w $f6, $f4
/* 01A0 */ c.le.s $f0, $f6
/* 01A4 */ nop
/* 01A8 */ bc1fl  .L434
/* 01AC */ lw     $ra, 0x34($sp)
/* 01B0 */ lw     $t4, 0x68($s0)
/* 01B4 */ or     $a0, $s0, $zero
/* 01B8 */ addiu  $a1, $zero, 0x4
/* 01BC */ lw     $t5, 0x0($t4)
/* 01C0 */ lw     $t9, 0x3C($t5)
/* 01C4 */ jalr   $t9
/* 01C8 */ nop
/* 01CC */ lw     $gp, 0x30($sp)
/* 01D0 */ addiu  $a0, $zero, 0x4
/* 01D4 */ lw     $t6, GOT_gDLL_hud($gp)
/* 01D8 */ lw     $t6, 0x0($t6)
/* 01DC */ lw     $t7, 0x0($t6)
/* 01E0 */ lw     $t9, 0x20($t7)  # gDLL_hud[7]
/* 01E4 */ jalr   $t9
/* 01E8 */ nop
/* 01EC */ beqz   $v0, .L430
/* 01F0 */ lw     $gp, 0x30($sp)
/* 01F4 */ lw     $t9, GOT_bitTableSet($gp)
/* 01F8 */ addiu  $a0, $zero, 0x46E
/* 01FC */ lhu    $a1, 0x1A($s2)
/* 0200 */ jalr   $t9
/* 0204 */ nop
/* 0208 */ b      .L430
/* 020C */ lw     $gp, 0x30($sp)
.L210:
/* 0210 */ lbu    $t8, 0x1C($s2)
/* 0214 */ or     $s1, $zero, $zero
/* 0218 */ blezl  $t8, .L434
/* 021C */ lw     $ra, 0x34($sp)
/* 0220 */ lw     $s3, GOT_gDLL_partfx($gp)
.L224:
/* 0224 */ lw     $t9, GOT_mathRnd($gp)
/* 0228 */ lbu    $a1, 0x1D($s2)
/* 022C */ jalr   $t9
/* 0230 */ negu   $a0, $a1
/* 0234 */ mtc1   $v0, $f8
/* 0238 */ lw     $gp, 0x30($sp)
/* 023C */ cvt.s.w $f10, $f8
/* 0240 */ lw     $t9, GOT_mathRnd($gp)
/* 0244 */ swc1   $f10, 0x50($sp)
/* 0248 */ lbu    $s0, 0x1E($s2)
/* 024C */ negu   $a0, $s0
/* 0250 */ jalr   $t9
/* 0254 */ or     $a1, $s0, $zero
/* 0258 */ mtc1   $v0, $f16
/* 025C */ lw     $gp, 0x30($sp)
/* 0260 */ cvt.s.w $f18, $f16
/* 0264 */ lw     $t9, GOT_mathRnd($gp)
/* 0268 */ swc1   $f18, 0x4C($sp)
/* 026C */ lbu    $s0, 0x1E($s2)
/* 0270 */ negu   $a0, $s0
/* 0274 */ jalr   $t9
/* 0278 */ or     $a1, $s0, $zero
/* 027C */ mtc1   $v0, $f4
/* 0280 */ lw     $t1, 0x0($s3)
/* 0284 */ addiu  $t0, $zero, -0x1
/* 0288 */ cvt.s.w $f6, $f4
/* 028C */ sw     $t0, 0x10($sp)
/* 0290 */ sw     $zero, 0x14($sp)
/* 0294 */ lw     $gp, 0x30($sp)
/* 0298 */ or     $a0, $s4, $zero
/* 029C */ addiu  $a1, $zero, 0x3DE
/* 02A0 */ swc1   $f6, 0x54($sp)
/* 02A4 */ lw     $t2, 0x0($t1)
/* 02A8 */ addiu  $a2, $sp, 0x40
/* 02AC */ or     $a3, $zero, $zero
/* 02B0 */ lw     $t9, 0x8($t2)  # gDLL_partfx[1]
/* 02B4 */ jalr   $t9
/* 02B8 */ nop
/* 02BC */ lbu    $t3, 0x1C($s2)
/* 02C0 */ addiu  $s1, $s1, 0x1
/* 02C4 */ lw     $gp, 0x30($sp)
/* 02C8 */ slt    $at, $s1, $t3
/* 02CC */ bnez   $at, .L224
/* 02D0 */ nop
/* 02D4 */ b      .L434
/* 02D8 */ lw     $ra, 0x34($sp)
.L2DC:
/* 02DC */ lui    $at, 0x4270
/* 02E0 */ mtc1   $at, $f2
/* 02E4 */ lw     $at, GOT_D_8008C958($gp)
/* 02E8 */ lwc1   $f8, 0xC($s0)
/* 02EC */ lwc1   $f10, 0x0($at)
/* 02F0 */ lui    $at, 0x437F
/* 02F4 */ add.s  $f16, $f8, $f10
/* 02F8 */ swc1   $f16, 0xC($s0)
/* 02FC */ lwc1   $f0, 0xC($s0)
/* 0300 */ c.lt.s $f2, $f0
/* 0304 */ nop
/* 0308 */ bc1fl  .L36C
/* 030C */ mtc1   $at, $f4
/* 0310 */ lw     $t4, GOT_gDLL_amsfx($gp)
/* 0314 */ sb     $zero, 0x36($s4)
/* 0318 */ lw     $a0, 0x8($s0)
/* 031C */ lw     $t4, 0x0($t4)
/* 0320 */ lw     $t5, 0x0($t4)
/* 0324 */ lw     $t9, 0x1C($t5)  # gDLL_amsfx[6]
/* 0328 */ jalr   $t9
/* 032C */ nop
/* 0330 */ lw     $t6, 0x4($s0)
/* 0334 */ addiu  $at, $zero, -0x1
/* 0338 */ lw     $gp, 0x30($sp)
/* 033C */ lh     $a0, 0x32($t6)
/* 0340 */ beql   $a0, $at, .L360
/* 0344 */ addiu  $t7, $zero, 0x4
/* 0348 */ lw     $t9, GOT_bitTableSet($gp)
/* 034C */ addiu  $a1, $zero, 0x1
/* 0350 */ jalr   $t9
/* 0354 */ nop
/* 0358 */ lw     $gp, 0x30($sp)
/* 035C */ addiu  $t7, $zero, 0x4
.L360:
/* 0360 */ b      .L430
/* 0364 */ sb     $t7, 0x0($s0)
/* 0368 */ mtc1   $at, $f4
.L36C:
/* 036C */ mtc1   $at, $f18
/* 0370 */ addiu  $t2, $zero, 0x1
/* 0374 */ mul.s  $f6, $f0, $f4
/* 0378 */ lui    $at, 0x4F00
/* 037C */ trunc.w.s $f8, $f6
/* 0380 */ mfc1   $t0, $f8
/* 0384 */ nop
/* 0388 */ mtc1   $t0, $f10
/* 038C */ nop
/* 0390 */ cvt.s.w $f16, $f10
/* 0394 */ div.s  $f4, $f16, $f2
/* 0398 */ sub.s  $f6, $f18, $f4
/* 039C */ cfc1   $t1, $31
/* 03A0 */ ctc1   $t2, $31
/* 03A4 */ nop
/* 03A8 */ cvt.w.s $f8, $f6
/* 03AC */ cfc1   $t2, $31
/* 03B0 */ nop
/* 03B4 */ andi   $t2, $t2, 0x78
/* 03B8 */ beql   $t2, $zero, .L408
/* 03BC */ mfc1   $t2, $f8
/* 03C0 */ mtc1   $at, $f8
/* 03C4 */ addiu  $t2, $zero, 0x1
/* 03C8 */ sub.s  $f8, $f6, $f8
/* 03CC */ ctc1   $t2, $31
/* 03D0 */ nop
/* 03D4 */ cvt.w.s $f8, $f8
/* 03D8 */ cfc1   $t2, $31
/* 03DC */ nop
/* 03E0 */ andi   $t2, $t2, 0x78
/* 03E4 */ bnez   $t2, .L3FC
/* 03E8 */ nop
/* 03EC */ mfc1   $t2, $f8
/* 03F0 */ lui    $at, 0x8000
/* 03F4 */ b      .L414
/* 03F8 */ or     $t2, $t2, $at
.L3FC:
/* 03FC */ b      .L414
/* 0400 */ addiu  $t2, $zero, -0x1
/* 0404 */ mfc1   $t2, $f8
.L408:
/* 0408 */ nop
/* 040C */ bltz   $t2, .L3FC
/* 0410 */ nop
.L414:
/* 0414 */ ctc1   $t1, $31
/* 0418 */ b      .L430
/* 041C */ sb     $t2, 0x36($s4)
.L420:
/* 0420 */ lw     $t4, 0x54($s4)
/* 0424 */ sb     $zero, 0x36($s4)
/* 0428 */ addiu  $t3, $zero, 0x100
/* 042C */ sh     $t3, 0x58($t4)
.L430:
/* 0430 */ lw     $ra, 0x34($sp)
.L434:
/* 0434 */ lw     $s0, 0x1C($sp)
/* 0438 */ lw     $s1, 0x20($sp)
/* 043C */ lw     $s2, 0x24($sp)
/* 0440 */ lw     $s3, 0x28($sp)
/* 0444 */ lw     $s4, 0x2C($sp)
/* 0448 */ jr     $ra
/* 044C */ addiu  $sp, $sp, 0x68

# export 2
glabel FlameObject_update
/* 0450 */ sw     $a0, 0x0($sp)
/* 0454 */ jr     $ra
/* 0458 */ nop

# export 3
glabel FlameObject_print
/* 045C */ lui    $gp, 0x0
/* 0460 */ ori    $gp, $gp, 0x0
/* 0464 */ nop
/* 0468 */ addiu  $sp, $sp, -0x28
/* 046C */ sw     $ra, 0x24($sp)
/* 0470 */ sw     $gp, 0x20($sp)
/* 0474 */ lb     $t6, 0x3F($sp)
/* 0478 */ lw     $t7, 0x38($sp)
/* 047C */ lui    $at, 0x3F80
/* 0480 */ beql   $t6, $zero, .L4A4
/* 0484 */ lw     $ra, 0x24($sp)
/* 0488 */ lw     $t9, GOT_objDrawModel($gp)
/* 048C */ mtc1   $at, $f18
/* 0490 */ sw     $t7, 0x10($sp)
/* 0494 */ jalr   $t9
/* 0498 */ swc1   $f18, 0x14($sp)
/* 049C */ lw     $gp, 0x20($sp)
/* 04A0 */ lw     $ra, 0x24($sp)
.L4A4:
/* 04A4 */ addiu  $sp, $sp, 0x28
/* 04A8 */ jr     $ra
/* 04AC */ nop

# export 4
glabel FlameObject_free
/* 04B0 */ lui    $gp, 0x0
/* 04B4 */ ori    $gp, $gp, 0x0
/* 04B8 */ nop
/* 04BC */ addiu  $sp, $sp, -0x20
/* 04C0 */ sw     $ra, 0x1C($sp)
/* 04C4 */ sw     $gp, 0x18($sp)
/* 04C8 */ sw     $a1, 0x24($sp)
/* 04CC */ lw     $t9, GOT_objFreeObjectType($gp)
/* 04D0 */ addiu  $a1, $zero, 0x30
/* 04D4 */ jalr   $t9
/* 04D8 */ nop
/* 04DC */ lw     $gp, 0x18($sp)
/* 04E0 */ lw     $ra, 0x1C($sp)
/* 04E4 */ addiu  $sp, $sp, 0x20
/* 04E8 */ jr     $ra
/* 04EC */ nop

# export 5
glabel FlameObject_getModelFlags
/* 04F0 */ sw     $a0, 0x0($sp)
/* 04F4 */ or     $v0, $zero, $zero
/* 04F8 */ jr     $ra
/* 04FC */ nop

# export 6
glabel FlameObject_getStateSize
/* 0500 */ sw     $a0, 0x0($sp)
/* 0504 */ sw     $a1, 0x4($sp)
/* 0508 */ addiu  $v0, $zero, 0x10
/* 050C */ jr     $ra
/* 0510 */ nop

# 0: Kyte starts to flame it (sound 0x591), 1: Kyte stops
# export 7
glabel FlameObject_kyteCommand
/* 0514 */ lui    $gp, 0x0
/* 0518 */ ori    $gp, $gp, 0x0
/* 051C */ nop
/* 0520 */ addiu  $sp, $sp, -0x38
/* 0524 */ sw     $ra, 0x2C($sp)
/* 0528 */ sw     $gp, 0x28($sp)
/* 052C */ lw     $v1, 0xB8($a0)
/* 0530 */ bnez   $a1, .L588
/* 0534 */ or     $a2, $zero, $zero
/* 0538 */ addiu  $t6, $zero, 0x2
/* 053C */ lw     $t7, GOT_gDLL_amsfx($gp)
/* 0540 */ sb     $t6, 0x0($v1)
/* 0544 */ sw     $v1, 0x34($sp)
/* 0548 */ lw     $t7, 0x0($t7)
/* 054C */ sw     $zero, 0x18($sp)
/* 0550 */ sw     $zero, 0x14($sp)
/* 0554 */ sw     $zero, 0x10($sp)
/* 0558 */ lw     $t8, 0x0($t7)
/* 055C */ addiu  $a1, $zero, 0x591
/* 0560 */ addiu  $a2, $zero, 0x7F
/* 0564 */ lw     $t9, 0xC($t8)  # gDLL_amsfx[2]
/* 0568 */ or     $a3, $zero, $zero
/* 056C */ jalr   $t9
/* 0570 */ nop
/* 0574 */ lw     $v1, 0x34($sp)
/* 0578 */ lw     $gp, 0x28($sp)
/* 057C */ addiu  $a2, $zero, 0x1
/* 0580 */ b      .L5AC
/* 0584 */ sw     $v0, 0x8($v1)
.L588:
/* 0588 */ addiu  $v0, $zero, 0x1
/* 058C */ bnel   $a1, $v0, .L5B0
/* 0590 */ or     $v0, $a2, $zero
/* 0594 */ lbu    $t0, 0x0($v1)
/* 0598 */ addiu  $t1, $zero, 0x3
/* 059C */ beql   $v0, $t0, .L5B0
/* 05A0 */ or     $v0, $a2, $zero
/* 05A4 */ sb     $t1, 0x0($v1)
/* 05A8 */ addiu  $a2, $zero, 0x1
.L5AC:
/* 05AC */ or     $v0, $a2, $zero
.L5B0:
/* 05B0 */ lw     $ra, 0x2C($sp)
/* 05B4 */ addiu  $sp, $sp, 0x38
/* 05B8 */ jr     $ra
/* 05BC */ nop

# returns 0
# export 8
glabel FlameObject_emptyExport8
/* 05C0 */ sw     $a0, 0x0($sp)
/* 05C4 */ sw     $a1, 0x4($sp)
/* 05C8 */ sw     $a2, 0x8($sp)
/* 05CC */ or     $v0, $zero, $zero
/* 05D0 */ jr     $ra
/* 05D4 */ nop

# always 0
# export 9
glabel FlameObject_kyteQuery
/* 05D8 */ sw     $a0, 0x0($sp)
/* 05DC */ sw     $a1, 0x4($sp)
/* 05E0 */ sw     $a2, 0x8($sp)
/* 05E4 */ or     $v0, $zero, $zero
/* 05E8 */ jr     $ra
/* 05EC */ nop

# 2: target for flaming
# export 10
glabel FlameObject_getKyteTargetType
/* 05F0 */ sw     $a0, 0x0($sp)
/* 05F4 */ addiu  $v0, $zero, 0x2
/* 05F8 */ jr     $ra
/* 05FC */ nop

dll_rodata
jtbl_0:
    .gpword .LE0
    .gpword .L148
    .gpword .L210
    .gpword .L2DC
    .gpword .L420
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
