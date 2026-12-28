# DLL 568 (id 0x8167): DIM_BossGutSpik (objects: DIM_BossGutSpik)
# text 0xC60, rodata 0x30, data 0x0, bss 0x0
.include "dll.inc"

dll_header 9, 1, 0
dll_ctor   DIM_BossGutSpik_ctor
dll_dtor   DIM_BossGutSpik_dtor
dll_export DIM_BossGutSpik_setup  # 0
dll_export DIM_BossGutSpik_control  # 1
dll_export DIM_BossGutSpik_update  # 2
dll_export DIM_BossGutSpik_print  # 3
dll_export DIM_BossGutSpik_free  # 4
dll_export DIM_BossGutSpik_getModelFlags  # 5
dll_export DIM_BossGutSpik_getStateSize  # 6
dll_export DIM_BossGutSpik_returnZeroExport7  # 7
dll_export DIM_BossGutSpik_emptyExport8  # 8
dll_header_end

dll_got
got_import gDLL_baddiecontrol, 0x10
got_import mathRnd, 0x14
got_import hitTrackGetHeights, 0x18
got_import objSetAnim, 0x1C
got_import D_8008C958, 0x20
got_import objAdvanceAnim, 0x24
got_import trackFindBlock, 0x28
got_import objPopMessage, 0x2C
got_import hitAddExtraObject, 0x30
got_import objDrawModel, 0x34
got_import gDLL_partfx, 0x38
got_import objFreeObjectType, 0x3C
got_import objFreeObject, 0x40
got_import curveMoveAdvance, 0x44
got_import gDLL_curves, 0x48
got_import arctan2f, 0x4C
got_import objGetPlayer, 0x50
got_import D_8008C950, 0x54
got_import sins, 0x58
got_import mathSinF, 0x5C
got_import mathCosF, 0x60
dll_gp_relocs
    .word DIM_BossGutSpik_setup
    .word DIM_BossGutSpik_control
    .word DIM_BossGutSpik_print
    .word DIM_BossGutSpik_free
    .word DIM_BossGutSpik_moveOnCurve
    .word DIM_BossGutSpik_bob
    .word DIM_BossGutSpik_makeRipple
dll_data_relocs
dll_got_end

dll_text

glabel DIM_BossGutSpik_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel DIM_BossGutSpik_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel DIM_BossGutSpik_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x68
/* 0028 */ sw     $s0, 0x24($sp)
/* 002C */ or     $s0, $a0, $zero
/* 0030 */ sw     $ra, 0x2C($sp)
/* 0034 */ sw     $gp, 0x28($sp)
/* 0038 */ lw     $t6, 0xB8($s0)
/* 003C */ addiu  $v0, $zero, 0x16
/* 0040 */ beqz   $a2, .L4C
/* 0044 */ sw     $t6, 0x64($sp)
/* 0048 */ addiu  $v0, $zero, 0x17
.L4C:
/* 004C */ lw     $t8, GOT_gDLL_baddiecontrol($gp)
/* 0050 */ lui    $at, 0x41A0
/* 0054 */ mtc1   $at, $f4
/* 0058 */ lw     $t8, 0x0($t8)
/* 005C */ addiu  $t7, $zero, 0x102
/* 0060 */ sw     $t7, 0x14($sp)
/* 0064 */ sw     $zero, 0x10($sp)
/* 0068 */ sw     $v0, 0x18($sp)
/* 006C */ swc1   $f4, 0x1C($sp)
/* 0070 */ lw     $t9, 0x0($t8)
/* 0074 */ or     $a0, $s0, $zero
/* 0078 */ lw     $a2, 0x64($sp)
/* 007C */ lw     $t9, 0x58($t9)  # gDLL_baddiecontrol[21]
/* 0080 */ or     $a3, $zero, $zero
/* 0084 */ jalr   $t9
/* 0088 */ nop
/* 008C */ lw     $gp, 0x28($sp)
/* 0090 */ sw     $zero, 0xBC($s0)
/* 0094 */ lw     $t2, 0x64($sp)
/* 0098 */ mtc1   $zero, $f0
/* 009C */ addiu  $a0, $zero, -0x7FFF
/* 00A0 */ lw     $t0, 0x3F4($t2)
/* 00A4 */ addiu  $a1, $zero, 0x7FFF
/* 00A8 */ swc1   $f0, 0x0($t0)
/* 00AC */ swc1   $f0, 0x4($t0)
/* 00B0 */ lw     $t9, GOT_mathRnd($gp)
/* 00B4 */ sw     $t0, 0x60($sp)
/* 00B8 */ jalr   $t9
/* 00BC */ nop
/* 00C0 */ lw     $t0, 0x60($sp)
/* 00C4 */ lw     $gp, 0x28($sp)
/* 00C8 */ mtc1   $zero, $f6
/* 00CC */ mtc1   $zero, $f8
/* 00D0 */ sh     $v0, 0x14($t0)
/* 00D4 */ sh     $zero, 0x16($t0)
/* 00D8 */ swc1   $f6, 0x8($t0)
/* 00DC */ swc1   $f8, 0x10($t0)
/* 00E0 */ lw     $t9, GOT_hitTrackGetHeights($gp)
/* 00E4 */ lw     $a3, 0x14($s0)
/* 00E8 */ lw     $a2, 0x10($s0)
/* 00EC */ lw     $a1, 0xC($s0)
/* 00F0 */ addiu  $t3, $sp, 0x54
/* 00F4 */ sw     $t3, 0x10($sp)
/* 00F8 */ sw     $zero, 0x18($sp)
/* 00FC */ sw     $zero, 0x14($sp)
/* 0100 */ jalr   $t9
/* 0104 */ or     $a0, $s0, $zero
/* 0108 */ lw     $t0, 0x60($sp)
/* 010C */ mtc1   $zero, $f10
/* 0110 */ lw     $gp, 0x28($sp)
/* 0114 */ or     $t1, $v0, $zero
/* 0118 */ beqz   $v0, .L290
/* 011C */ swc1   $f10, 0xC($t0)
/* 0120 */ lw     $at, GOT_ro($gp)
/* 0124 */ or     $a0, $zero, $zero
/* 0128 */ andi   $v1, $v0, 0x3
/* 012C */ lwc1   $f16, %lo(ro_0)($at)
/* 0130 */ blez   $v0, .L290
/* 0134 */ swc1   $f16, 0xC($t0)
/* 0138 */ beqz   $v1, .L194
/* 013C */ or     $a3, $v1, $zero
/* 0140 */ sll    $a1, $zero, 2
/* 0144 */ addiu  $a2, $zero, 0xE
.L148:
/* 0148 */ lw     $t4, 0x54($sp)
/* 014C */ lwc1   $f4, 0x10($s0)
/* 0150 */ addiu  $a0, $a0, 0x1
/* 0154 */ addu   $t5, $t4, $a1
/* 0158 */ lw     $v1, 0x0($t5)
/* 015C */ lwc1   $f18, 0x0($v1)
/* 0160 */ lb     $t6, 0x14($v1)
/* 0164 */ sub.s  $f0, $f18, $f4
/* 0168 */ bne    $a2, $t6, .L188
/* 016C */ mov.s  $f2, $f0
/* 0170 */ lwc1   $f6, 0xC($t0)
/* 0174 */ c.lt.s $f6, $f0
/* 0178 */ nop
/* 017C */ bc1f   .L188
/* 0180 */ nop
/* 0184 */ swc1   $f2, 0xC($t0)
.L188:
/* 0188 */ bne    $a3, $a0, .L148
/* 018C */ addiu  $a1, $a1, 0x4
/* 0190 */ beq    $a0, $v0, .L290
.L194:
/* 0194 */ addiu  $a2, $zero, 0xE
/* 0198 */ sll    $a1, $a0, 2
/* 019C */ sll    $a3, $t1, 2
/* 01A0 */ lw     $t7, 0x54($sp)
.L1A4:
/* 01A4 */ lwc1   $f12, 0x10($s0)
/* 01A8 */ addu   $a0, $t7, $a1
/* 01AC */ lw     $v1, 0x0($a0)
/* 01B0 */ lwc1   $f8, 0x0($v1)
/* 01B4 */ lb     $t8, 0x14($v1)
/* 01B8 */ sub.s  $f0, $f8, $f12
/* 01BC */ bne    $a2, $t8, .L1E8
/* 01C0 */ mov.s  $f2, $f0
/* 01C4 */ lwc1   $f10, 0xC($t0)
/* 01C8 */ c.lt.s $f10, $f0
/* 01CC */ nop
/* 01D0 */ bc1fl  .L1EC
/* 01D4 */ lw     $v0, 0x4($a0)
/* 01D8 */ swc1   $f2, 0xC($t0)
/* 01DC */ lw     $t9, 0x54($sp)
/* 01E0 */ lwc1   $f12, 0x10($s0)
/* 01E4 */ addu   $a0, $t9, $a1
.L1E8:
/* 01E8 */ lw     $v0, 0x4($a0)
.L1EC:
/* 01EC */ lb     $t2, 0x14($v0)
/* 01F0 */ lwc1   $f16, 0x0($v0)
/* 01F4 */ bne    $a2, $t2, .L220
/* 01F8 */ sub.s  $f2, $f16, $f12
/* 01FC */ lwc1   $f18, 0xC($t0)
/* 0200 */ c.lt.s $f18, $f2
/* 0204 */ nop
/* 0208 */ bc1fl  .L224
/* 020C */ lw     $v0, 0x8($a0)
/* 0210 */ swc1   $f2, 0xC($t0)
/* 0214 */ lw     $t3, 0x54($sp)
/* 0218 */ lwc1   $f12, 0x10($s0)
/* 021C */ addu   $a0, $t3, $a1
.L220:
/* 0220 */ lw     $v0, 0x8($a0)
.L224:
/* 0224 */ lb     $t4, 0x14($v0)
/* 0228 */ lwc1   $f4, 0x0($v0)
/* 022C */ bne    $a2, $t4, .L258
/* 0230 */ sub.s  $f2, $f4, $f12
/* 0234 */ lwc1   $f6, 0xC($t0)
/* 0238 */ c.lt.s $f6, $f2
/* 023C */ nop
/* 0240 */ bc1fl  .L25C
/* 0244 */ lw     $v0, 0xC($a0)
/* 0248 */ swc1   $f2, 0xC($t0)
/* 024C */ lw     $t5, 0x54($sp)
/* 0250 */ lwc1   $f12, 0x10($s0)
/* 0254 */ addu   $a0, $t5, $a1
.L258:
/* 0258 */ lw     $v0, 0xC($a0)
.L25C:
/* 025C */ addiu  $a1, $a1, 0x10
/* 0260 */ lb     $t6, 0x14($v0)
/* 0264 */ lwc1   $f8, 0x0($v0)
/* 0268 */ bne    $a2, $t6, .L288
/* 026C */ sub.s  $f2, $f8, $f12
/* 0270 */ lwc1   $f10, 0xC($t0)
/* 0274 */ c.lt.s $f10, $f2
/* 0278 */ nop
/* 027C */ bc1f   .L288
/* 0280 */ nop
/* 0284 */ swc1   $f2, 0xC($t0)
.L288:
/* 0288 */ bnel   $a1, $a3, .L1A4
/* 028C */ lw     $t7, 0x54($sp)
.L290:
/* 0290 */ lwc1   $f16, 0xC($t0)
/* 0294 */ lwc1   $f18, 0x10($s0)
/* 0298 */ or     $a0, $zero, $zero
/* 029C */ addiu  $a1, $zero, 0x63
/* 02A0 */ add.s  $f4, $f16, $f18
/* 02A4 */ swc1   $f4, 0xC($t0)
/* 02A8 */ lw     $t9, GOT_mathRnd($gp)
/* 02AC */ jalr   $t9
/* 02B0 */ nop
/* 02B4 */ mtc1   $v0, $f6
/* 02B8 */ lui    $at, 0x42C8
/* 02BC */ mtc1   $at, $f10
/* 02C0 */ cvt.s.w $f8, $f6
/* 02C4 */ lw     $gp, 0x28($sp)
/* 02C8 */ or     $a0, $s0, $zero
/* 02CC */ or     $a1, $zero, $zero
/* 02D0 */ lw     $t9, GOT_objSetAnim($gp)
/* 02D4 */ or     $a3, $zero, $zero
/* 02D8 */ div.s  $f16, $f8, $f10
/* 02DC */ mfc1   $a2, $f16
/* 02E0 */ jalr   $t9
/* 02E4 */ nop
/* 02E8 */ lw     $gp, 0x28($sp)
/* 02EC */ lui    $a1, 0x3C75
/* 02F0 */ ori    $a1, $a1, 0xC28F
/* 02F4 */ lw     $t9, GOT_objAdvanceAnim($gp)
/* 02F8 */ lw     $a2, GOT_D_8008C958($gp)
/* 02FC */ or     $a0, $s0, $zero
/* 0300 */ or     $a3, $zero, $zero
/* 0304 */ jalr   $t9
/* 0308 */ lw     $a2, 0x0($a2)
/* 030C */ lw     $gp, 0x28($sp)
/* 0310 */ lw     $ra, 0x2C($sp)
/* 0314 */ lw     $s0, 0x24($sp)
/* 0318 */ addiu  $sp, $sp, 0x68
/* 031C */ jr     $ra
/* 0320 */ nop

# export 1
glabel DIM_BossGutSpik_control
/* 0324 */ lui    $gp, 0x0
/* 0328 */ ori    $gp, $gp, 0x0
/* 032C */ nop
/* 0330 */ addiu  $sp, $sp, -0x40
/* 0334 */ sw     $s3, 0x24($sp)
/* 0338 */ or     $s3, $a0, $zero
/* 033C */ sw     $ra, 0x2C($sp)
/* 0340 */ sw     $gp, 0x28($sp)
/* 0344 */ sw     $s2, 0x20($sp)
/* 0348 */ sw     $s1, 0x1C($sp)
/* 034C */ sw     $s0, 0x18($sp)
/* 0350 */ lw     $t6, 0xB8($s3)
/* 0354 */ sw     $t6, 0x3C($sp)
/* 0358 */ lw     $t7, 0xDC($s3)
/* 035C */ bnel   $t7, $zero, .L484
/* 0360 */ lw     $ra, 0x2C($sp)
/* 0364 */ lw     $t8, 0x30($s3)
/* 0368 */ bnez   $t8, .L38C
/* 036C */ nop
/* 0370 */ lw     $t9, GOT_trackFindBlock($gp)
/* 0374 */ lwc1   $f12, 0xC($s3)
/* 0378 */ lwc1   $f14, 0x10($s3)
/* 037C */ jalr   $t9
/* 0380 */ lw     $a2, 0x14($s3)
/* 0384 */ bltz   $v0, .L480
/* 0388 */ lw     $gp, 0x28($sp)
.L38C:
/* 038C */ lw     $t9, GOT_objPopMessage($gp)
/* 0390 */ addiu  $s0, $sp, 0x34
/* 0394 */ addiu  $s1, $sp, 0x38
/* 0398 */ addiu  $s2, $sp, 0x30
/* 039C */ sw     $zero, 0x30($sp)
/* 03A0 */ or     $a3, $s2, $zero
/* 03A4 */ or     $a2, $s1, $zero
/* 03A8 */ or     $a1, $s0, $zero
/* 03AC */ jalr   $t9
/* 03B0 */ or     $a0, $s3, $zero
/* 03B4 */ beqz   $v0, .L3DC
/* 03B8 */ lw     $gp, 0x28($sp)
.L3BC:
/* 03BC */ lw     $t9, GOT_objPopMessage($gp)
/* 03C0 */ or     $a0, $s3, $zero
/* 03C4 */ or     $a1, $s0, $zero
/* 03C8 */ or     $a2, $s1, $zero
/* 03CC */ jalr   $t9
/* 03D0 */ or     $a3, $s2, $zero
/* 03D4 */ bnez   $v0, .L3BC
/* 03D8 */ lw     $gp, 0x28($sp)
.L3DC:
/* 03DC */ lw     $t9, GOT_text($gp)
/* 03E0 */ or     $a0, $s3, $zero
/* 03E4 */ lw     $a1, 0x3C($sp)
/* 03E8 */ addiu  $t9, $t9, %lo(DIM_BossGutSpik_makeRipple)
/* 03EC */ jalr   $t9
/* 03F0 */ nop
/* 03F4 */ lw     $gp, 0x28($sp)
/* 03F8 */ or     $a0, $s3, $zero
/* 03FC */ lw     $a1, 0x3C($sp)
/* 0400 */ lw     $t9, GOT_text($gp)
/* 0404 */ addiu  $t9, $t9, %lo(DIM_BossGutSpik_bob)
/* 0408 */ jalr   $t9
/* 040C */ nop
/* 0410 */ lw     $gp, 0x28($sp)
/* 0414 */ or     $a0, $s3, $zero
/* 0418 */ lw     $a1, 0x3C($sp)
/* 041C */ lw     $t9, GOT_text($gp)
/* 0420 */ addiu  $t9, $t9, %lo(DIM_BossGutSpik_moveOnCurve)
/* 0424 */ jalr   $t9
/* 0428 */ nop
/* 042C */ lw     $gp, 0x28($sp)
/* 0430 */ lui    $a1, 0x3C75
/* 0434 */ ori    $a1, $a1, 0xC28F
/* 0438 */ lw     $t9, GOT_objAdvanceAnim($gp)
/* 043C */ lw     $a2, GOT_D_8008C958($gp)
/* 0440 */ or     $a0, $s3, $zero
/* 0444 */ or     $a3, $zero, $zero
/* 0448 */ jalr   $t9
/* 044C */ lw     $a2, 0x0($a2)
/* 0450 */ lw     $t0, 0x54($s3)
/* 0454 */ lw     $gp, 0x28($sp)
/* 0458 */ addiu  $t9, $zero, 0x9
/* 045C */ sb     $t9, 0x5F($t0)
/* 0460 */ lw     $t2, 0x54($s3)
/* 0464 */ addiu  $t1, $zero, 0x1
/* 0468 */ or     $a0, $s3, $zero
/* 046C */ sb     $t1, 0x60($t2)
/* 0470 */ lw     $t9, GOT_hitAddExtraObject($gp)
/* 0474 */ jalr   $t9
/* 0478 */ nop
/* 047C */ lw     $gp, 0x28($sp)
.L480:
/* 0480 */ lw     $ra, 0x2C($sp)
.L484:
/* 0484 */ lw     $s0, 0x18($sp)
/* 0488 */ lw     $s1, 0x1C($sp)
/* 048C */ lw     $s2, 0x20($sp)
/* 0490 */ lw     $s3, 0x24($sp)
/* 0494 */ jr     $ra
/* 0498 */ addiu  $sp, $sp, 0x40

# export 2
glabel DIM_BossGutSpik_update
/* 049C */ sw     $a0, 0x0($sp)
/* 04A0 */ jr     $ra
/* 04A4 */ nop

# export 3
glabel DIM_BossGutSpik_print
/* 04A8 */ lui    $gp, 0x0
/* 04AC */ ori    $gp, $gp, 0x0
/* 04B0 */ nop
/* 04B4 */ addiu  $sp, $sp, -0x28
/* 04B8 */ sw     $ra, 0x24($sp)
/* 04BC */ sw     $gp, 0x20($sp)
/* 04C0 */ sw     $a0, 0x28($sp)
/* 04C4 */ lb     $t6, 0x3F($sp)
/* 04C8 */ lw     $t7, 0x38($sp)
/* 04CC */ lui    $at, 0x3F80
/* 04D0 */ beql   $t6, $zero, .L530
/* 04D4 */ lw     $ra, 0x24($sp)
/* 04D8 */ lw     $t9, GOT_objDrawModel($gp)
/* 04DC */ mtc1   $at, $f4
/* 04E0 */ lw     $a0, 0x28($sp)
/* 04E4 */ sw     $t7, 0x10($sp)
/* 04E8 */ jalr   $t9
/* 04EC */ swc1   $f4, 0x14($sp)
/* 04F0 */ lw     $gp, 0x20($sp)
/* 04F4 */ addiu  $t8, $zero, -0x1
/* 04F8 */ sw     $t8, 0x10($sp)
/* 04FC */ lw     $t9, GOT_gDLL_partfx($gp)
/* 0500 */ sw     $zero, 0x14($sp)
/* 0504 */ lw     $a0, 0x28($sp)
/* 0508 */ lw     $t9, 0x0($t9)
/* 050C */ addiu  $a1, $zero, 0x4B9
/* 0510 */ or     $a2, $zero, $zero
/* 0514 */ lw     $t0, 0x0($t9)
/* 0518 */ addiu  $a3, $zero, 0x2
/* 051C */ lw     $t9, 0x8($t0)  # gDLL_partfx[1]
/* 0520 */ jalr   $t9
/* 0524 */ nop
/* 0528 */ lw     $gp, 0x20($sp)
/* 052C */ lw     $ra, 0x24($sp)
.L530:
/* 0530 */ addiu  $sp, $sp, 0x28
/* 0534 */ jr     $ra
/* 0538 */ nop

# export 4
glabel DIM_BossGutSpik_free
/* 053C */ lui    $gp, 0x0
/* 0540 */ ori    $gp, $gp, 0x0
/* 0544 */ nop
/* 0548 */ addiu  $sp, $sp, -0x28
/* 054C */ sw     $ra, 0x1C($sp)
/* 0550 */ sw     $gp, 0x18($sp)
/* 0554 */ sw     $a1, 0x2C($sp)
/* 0558 */ or     $a3, $a0, $zero
/* 055C */ lw     $t9, GOT_objFreeObjectType($gp)
/* 0560 */ lw     $t6, 0xB8($a3)
/* 0564 */ sw     $a3, 0x28($sp)
/* 0568 */ or     $a0, $a3, $zero
/* 056C */ addiu  $a1, $zero, 0x4
/* 0570 */ jalr   $t9
/* 0574 */ sw     $t6, 0x24($sp)
/* 0578 */ lw     $a3, 0x28($sp)
/* 057C */ lw     $gp, 0x18($sp)
/* 0580 */ lw     $a0, 0xC8($a3)
/* 0584 */ beqz   $a0, .L5A8
/* 0588 */ nop
/* 058C */ lw     $t9, GOT_objFreeObject($gp)
/* 0590 */ sw     $a3, 0x28($sp)
/* 0594 */ jalr   $t9
/* 0598 */ nop
/* 059C */ lw     $a3, 0x28($sp)
/* 05A0 */ lw     $gp, 0x18($sp)
/* 05A4 */ sw     $zero, 0xC8($a3)
.L5A8:
/* 05A8 */ lw     $t7, GOT_gDLL_baddiecontrol($gp)
/* 05AC */ or     $a0, $a3, $zero
/* 05B0 */ lw     $a1, 0x24($sp)
/* 05B4 */ lw     $t7, 0x0($t7)
/* 05B8 */ or     $a2, $zero, $zero
/* 05BC */ lw     $t8, 0x0($t7)
/* 05C0 */ lw     $t9, 0x40($t8)  # gDLL_baddiecontrol[15]
/* 05C4 */ jalr   $t9
/* 05C8 */ nop
/* 05CC */ lw     $gp, 0x18($sp)
/* 05D0 */ lw     $ra, 0x1C($sp)
/* 05D4 */ addiu  $sp, $sp, 0x28
/* 05D8 */ jr     $ra
/* 05DC */ nop

# export 5
glabel DIM_BossGutSpik_getModelFlags
/* 05E0 */ sw     $a0, 0x0($sp)
/* 05E4 */ addiu  $v0, $zero, 0x49
/* 05E8 */ jr     $ra
/* 05EC */ nop

# export 6
glabel DIM_BossGutSpik_getStateSize
/* 05F0 */ sw     $a0, 0x0($sp)
/* 05F4 */ sw     $a1, 0x4($sp)
/* 05F8 */ addiu  $v0, $zero, 0x414
/* 05FC */ jr     $ra
/* 0600 */ nop

# returns 0
# export 7
glabel DIM_BossGutSpik_returnZeroExport7
/* 0604 */ sw     $a0, 0x0($sp)
/* 0608 */ or     $v0, $zero, $zero
/* 060C */ jr     $ra
/* 0610 */ nop

# does nothing
# export 8
glabel DIM_BossGutSpik_emptyExport8
/* 0614 */ sw     $a0, 0x0($sp)
/* 0618 */ sw     $a1, 0x4($sp)
/* 061C */ jr     $ra
/* 0620 */ nop

# swims along its curve, slower in bends; without the curve it turns to the player
glabel DIM_BossGutSpik_moveOnCurve
/* 0624 */ lui    $gp, 0x0
/* 0628 */ ori    $gp, $gp, 0x0
/* 062C */ nop
/* 0630 */ addiu  $sp, $sp, -0x30
/* 0634 */ sw     $s1, 0x1C($sp)
/* 0638 */ or     $s1, $a0, $zero
/* 063C */ sw     $ra, 0x24($sp)
/* 0640 */ sw     $gp, 0x20($sp)
/* 0644 */ sw     $s0, 0x18($sp)
/* 0648 */ or     $a3, $a1, $zero
/* 064C */ lhu    $t6, 0x3B2($a3)
/* 0650 */ lw     $s0, 0x3F8($a3)
/* 0654 */ lw     $a2, 0x3F4($a3)
/* 0658 */ andi   $t7, $t6, 0x8
/* 065C */ beqz   $t7, .L83C
/* 0660 */ or     $a0, $s0, $zero
/* 0664 */ lw     $t9, GOT_curveMoveAdvance($gp)
/* 0668 */ lw     $a1, 0x10($a2)
/* 066C */ sw     $a3, 0x34($sp)
/* 0670 */ jalr   $t9
/* 0674 */ sw     $a2, 0x2C($sp)
/* 0678 */ lw     $gp, 0x20($sp)
/* 067C */ lw     $a2, 0x2C($sp)
/* 0680 */ bnez   $v0, .L694
/* 0684 */ lw     $a3, 0x34($sp)
/* 0688 */ lw     $t8, 0x10($s0)
/* 068C */ beqz   $t8, .L6D4
/* 0690 */ nop
.L694:
/* 0694 */ lw     $t9, GOT_gDLL_curves($gp)
/* 0698 */ sw     $a2, 0x2C($sp)
/* 069C */ sw     $a3, 0x34($sp)
/* 06A0 */ lw     $t9, 0x0($t9)
/* 06A4 */ or     $a0, $s0, $zero
/* 06A8 */ lw     $t0, 0x0($t9)
/* 06AC */ lw     $t9, 0x90($t0)  # gDLL_curves[35]
/* 06B0 */ jalr   $t9
/* 06B4 */ nop
/* 06B8 */ lw     $gp, 0x20($sp)
/* 06BC */ lw     $a2, 0x2C($sp)
/* 06C0 */ beqz   $v0, .L6D4
/* 06C4 */ lw     $a3, 0x34($sp)
/* 06C8 */ lhu    $t1, 0x3B2($a3)
/* 06CC */ andi   $t2, $t1, 0xFFF7
/* 06D0 */ sh     $t2, 0x3B2($a3)
.L6D4:
/* 06D4 */ lw     $t9, GOT_arctan2f($gp)
/* 06D8 */ lwc1   $f12, 0x74($s0)
/* 06DC */ lwc1   $f14, 0x7C($s0)
/* 06E0 */ jalr   $t9
/* 06E4 */ sw     $a2, 0x2C($sp)
/* 06E8 */ ori    $at, $zero, 0x8000
/* 06EC */ lh     $t6, 0x0($s1)
/* 06F0 */ addu   $a0, $v0, $at
/* 06F4 */ sll    $t3, $a0, 16
/* 06F8 */ sra    $a0, $t3, 16
/* 06FC */ subu   $v1, $a0, $t6
/* 0700 */ sll    $t7, $v1, 16
/* 0704 */ sra    $t8, $t7, 16
/* 0708 */ ori    $at, $zero, 0x8001
/* 070C */ slt    $at, $t8, $at
/* 0710 */ lw     $gp, 0x20($sp)
/* 0714 */ lw     $a2, 0x2C($sp)
/* 0718 */ bnez   $at, .L738
/* 071C */ or     $v1, $t8, $zero
/* 0720 */ lui    $at, 0xFFFF
/* 0724 */ ori    $at, $at, 0x1
/* 0728 */ addu   $v1, $t8, $at
/* 072C */ sll    $t0, $v1, 16
/* 0730 */ sra    $t9, $t0, 16
/* 0734 */ or     $v1, $t9, $zero
.L738:
/* 0738 */ slti   $at, $v1, -0x8000
/* 073C */ beqz   $at, .L750
/* 0740 */ ori    $at, $zero, 0xFFFF
/* 0744 */ addu   $v1, $v1, $at
/* 0748 */ sll    $t1, $v1, 16
/* 074C */ sra    $v1, $t1, 16
.L750:
/* 0750 */ sra    $t3, $v1, 4
/* 0754 */ mtc1   $t3, $f6
/* 0758 */ sh     $a0, 0x0($s1)
/* 075C */ lwc1   $f4, 0x4($a2)
/* 0760 */ cvt.s.w $f8, $f6
/* 0764 */ lw     $at, GOT_ro($gp)
/* 0768 */ lwc1   $f0, 0x10($a2)
/* 076C */ add.s  $f10, $f4, $f8
/* 0770 */ swc1   $f10, 0x4($a2)
/* 0774 */ lwc1   $f16, %lo(ro_4)($at)
/* 0778 */ c.lt.s $f0, $f16
/* 077C */ nop
/* 0780 */ bc1fl  .L79C
/* 0784 */ addiu  $at, $zero, 0xB6
/* 0788 */ lw     $at, GOT_ro($gp)
/* 078C */ lwc1   $f18, %lo(ro_8)($at)
/* 0790 */ add.s  $f6, $f0, $f18
/* 0794 */ swc1   $f6, 0x10($a2)
/* 0798 */ addiu  $at, $zero, 0xB6
.L79C:
/* 079C */ div    $zero, $v1, $at
/* 07A0 */ mflo   $v0
/* 07A4 */ or     $v1, $v0, $zero
/* 07A8 */ bgez   $v0, .L7B8
/* 07AC */ nop
/* 07B0 */ b      .L7B8
/* 07B4 */ negu   $v1, $v0
.L7B8:
/* 07B8 */ mtc1   $v1, $f4
/* 07BC */ lui    $at, 0x3E80
/* 07C0 */ mtc1   $at, $f10
/* 07C4 */ cvt.s.w $f8, $f4
/* 07C8 */ lui    $at, 0x3F80
/* 07CC */ mtc1   $at, $f16
/* 07D0 */ mul.s  $f0, $f8, $f10
/* 07D4 */ c.lt.s $f16, $f0
/* 07D8 */ mtc1   $zero, $f16
/* 07DC */ bc1fl  .L808
/* 07E0 */ lwc1   $f0, 0x8($a2)
/* 07E4 */ lwc1   $f18, 0x10($a2)
/* 07E8 */ lw     $at, GOT_ro($gp)
/* 07EC */ lwc1   $f4, 0x8($a2)
/* 07F0 */ div.s  $f6, $f18, $f0
/* 07F4 */ swc1   $f6, 0x10($a2)
/* 07F8 */ lwc1   $f8, %lo(ro_C)($at)
/* 07FC */ add.s  $f10, $f4, $f8
/* 0800 */ swc1   $f10, 0x8($a2)
/* 0804 */ lwc1   $f0, 0x8($a2)
.L808:
/* 0808 */ c.lt.s $f16, $f0
/* 080C */ nop
/* 0810 */ bc1fl  .L82C
/* 0814 */ lwc1   $f4, 0x68($s0)
/* 0818 */ lw     $at, GOT_ro($gp)
/* 081C */ lwc1   $f18, %lo(ro_10)($at)
/* 0820 */ div.s  $f6, $f0, $f18
/* 0824 */ swc1   $f6, 0x8($a2)
/* 0828 */ lwc1   $f4, 0x68($s0)
.L82C:
/* 082C */ swc1   $f4, 0xC($s1)
/* 0830 */ lwc1   $f8, 0x70($s0)
/* 0834 */ b      .L8D8
/* 0838 */ swc1   $f8, 0x14($s1)
.L83C:
/* 083C */ lw     $t9, GOT_objGetPlayer($gp)
/* 0840 */ jalr   $t9
/* 0844 */ nop
/* 0848 */ lw     $gp, 0x20($sp)
/* 084C */ lwc1   $f10, 0x18($v0)
/* 0850 */ lwc1   $f16, 0x18($s1)
/* 0854 */ lwc1   $f18, 0x20($v0)
/* 0858 */ lwc1   $f6, 0x20($s1)
/* 085C */ sub.s  $f0, $f10, $f16
/* 0860 */ lw     $t9, GOT_arctan2f($gp)
/* 0864 */ sub.s  $f2, $f18, $f6
/* 0868 */ neg.s  $f12, $f0
/* 086C */ jalr   $t9
/* 0870 */ neg.s  $f14, $f2
/* 0874 */ lh     $a0, 0x0($s1)
/* 0878 */ ori    $at, $zero, 0x8001
/* 087C */ lw     $gp, 0x20($sp)
/* 0880 */ andi   $t4, $a0, 0xFFFF
/* 0884 */ subu   $v1, $v0, $t4
/* 0888 */ slt    $at, $v1, $at
/* 088C */ bnez   $at, .L89C
/* 0890 */ lui    $at, 0xFFFF
/* 0894 */ ori    $at, $at, 0x1
/* 0898 */ addu   $v1, $v1, $at
.L89C:
/* 089C */ slti   $at, $v1, -0x8000
/* 08A0 */ beqz   $at, .L8AC
/* 08A4 */ ori    $at, $zero, 0xFFFF
/* 08A8 */ addu   $v1, $v1, $at
.L8AC:
/* 08AC */ lw     $t5, GOT_D_8008C950($gp)
/* 08B0 */ addiu  $at, $zero, 0x3
/* 08B4 */ lbu    $t5, 0x0($t5)
/* 08B8 */ multu  $v1, $t5
/* 08BC */ mflo   $t6
/* 08C0 */ nop
/* 08C4 */ nop
/* 08C8 */ div    $zero, $t6, $at
/* 08CC */ mflo   $t7
/* 08D0 */ addu   $t8, $a0, $t7
/* 08D4 */ sh     $t8, 0x0($s1)
.L8D8:
/* 08D8 */ lw     $ra, 0x24($sp)
/* 08DC */ lw     $s0, 0x18($sp)
/* 08E0 */ lw     $s1, 0x1C($sp)
/* 08E4 */ jr     $ra
/* 08E8 */ addiu  $sp, $sp, 0x30

# springs its height back to the rest height with a sine, and its roll to 0
glabel DIM_BossGutSpik_bob
/* 08EC */ lui    $gp, 0x0
/* 08F0 */ ori    $gp, $gp, 0x0
/* 08F4 */ nop
/* 08F8 */ addiu  $sp, $sp, -0x28
/* 08FC */ sw     $ra, 0x1C($sp)
/* 0900 */ sw     $gp, 0x18($sp)
/* 0904 */ or     $a2, $a0, $zero
/* 0908 */ lw     $v1, 0x3F4($a1)
/* 090C */ lwc1   $f6, 0x10($a2)
/* 0910 */ lh     $t6, 0x14($v1)
/* 0914 */ lwc1   $f4, 0xC($v1)
/* 0918 */ addiu  $t7, $t6, 0x400
/* 091C */ sh     $t7, 0x14($v1)
/* 0920 */ sub.s  $f0, $f4, $f6
/* 0924 */ lw     $t9, GOT_sins($gp)
/* 0928 */ lh     $a0, 0x14($v1)
/* 092C */ sw     $a2, 0x28($sp)
/* 0930 */ swc1   $f0, 0x20($sp)
/* 0934 */ jalr   $t9
/* 0938 */ sw     $v1, 0x24($sp)
/* 093C */ lw     $gp, 0x18($sp)
/* 0940 */ mtc1   $v0, $f8
/* 0944 */ lwc1   $f0, 0x20($sp)
/* 0948 */ lw     $at, GOT_ro($gp)
/* 094C */ cvt.s.w $f10, $f8
/* 0950 */ lw     $v1, 0x24($sp)
/* 0954 */ lwc1   $f16, %lo(ro_14)($at)
/* 0958 */ lui    $at, 0x4248
/* 095C */ mtc1   $at, $f4
/* 0960 */ lwc1   $f8, 0x8($v1)
/* 0964 */ div.s  $f18, $f10, $f16
/* 0968 */ lw     $at, GOT_D_8008C958($gp)
/* 096C */ lw     $a2, 0x28($sp)
/* 0970 */ lwc1   $f16, 0x0($at)
/* 0974 */ lui    $at, 0x4500
/* 0978 */ add.s  $f0, $f0, $f18
/* 097C */ div.s  $f6, $f0, $f4
/* 0980 */ lwc1   $f4, 0x0($v1)
/* 0984 */ sub.s  $f10, $f6, $f8
/* 0988 */ mul.s  $f18, $f10, $f16
/* 098C */ add.s  $f6, $f4, $f18
/* 0990 */ mtc1   $at, $f18
/* 0994 */ ori    $at, $zero, 0x8001
/* 0998 */ swc1   $f6, 0x0($v1)
/* 099C */ lwc1   $f10, 0x0($v1)
/* 09A0 */ lwc1   $f8, 0x10($a2)
/* 09A4 */ lh     $t0, 0x4($a2)
/* 09A8 */ add.s  $f16, $f8, $f10
/* 09AC */ negu   $a0, $t0
/* 09B0 */ sll    $t1, $a0, 16
/* 09B4 */ sra    $t2, $t1, 16
/* 09B8 */ swc1   $f16, 0x10($a2)
/* 09BC */ lwc1   $f4, 0x0($v1)
/* 09C0 */ slt    $at, $t2, $at
/* 09C4 */ or     $a0, $t2, $zero
/* 09C8 */ mul.s  $f6, $f4, $f18
/* 09CC */ trunc.w.s $f8, $f6
/* 09D0 */ mfc1   $t9, $f8
/* 09D4 */ bnez   $at, .L9F0
/* 09D8 */ sh     $t9, 0x2($a2)
/* 09DC */ lui    $at, 0xFFFF
/* 09E0 */ ori    $at, $at, 0x1
/* 09E4 */ addu   $a0, $t2, $at
/* 09E8 */ sll    $t3, $a0, 16
/* 09EC */ sra    $a0, $t3, 16
.L9F0:
/* 09F0 */ slti   $at, $a0, -0x8000
/* 09F4 */ beqz   $at, .LA08
/* 09F8 */ ori    $at, $zero, 0xFFFF
/* 09FC */ addu   $a0, $a0, $at
/* 0A00 */ sll    $t5, $a0, 16
/* 0A04 */ sra    $a0, $t5, 16
.LA08:
/* 0A08 */ lw     $t8, GOT_D_8008C950($gp)
/* 0A0C */ bgez   $a0, .LA1C
/* 0A10 */ sra    $t7, $a0, 4
/* 0A14 */ addiu  $at, $a0, 0xF
/* 0A18 */ sra    $t7, $at, 4
.LA1C:
/* 0A1C */ lbu    $t8, 0x0($t8)
/* 0A20 */ lwc1   $f4, 0x4($v1)
/* 0A24 */ lw     $at, GOT_ro($gp)
/* 0A28 */ multu  $t7, $t8
/* 0A2C */ mflo   $t9
/* 0A30 */ mtc1   $t9, $f10
/* 0A34 */ nop
/* 0A38 */ cvt.s.w $f16, $f10
/* 0A3C */ add.s  $f18, $f4, $f16
/* 0A40 */ swc1   $f18, 0x4($v1)
/* 0A44 */ lh     $t0, 0x4($a2)
/* 0A48 */ lwc1   $f10, 0x4($v1)
/* 0A4C */ mtc1   $t0, $f6
/* 0A50 */ nop
/* 0A54 */ cvt.s.w $f8, $f6
/* 0A58 */ add.s  $f4, $f8, $f10
/* 0A5C */ trunc.w.s $f16, $f4
/* 0A60 */ mfc1   $t2, $f16
/* 0A64 */ nop
/* 0A68 */ sh     $t2, 0x4($a2)
/* 0A6C */ lwc1   $f18, 0x0($v1)
/* 0A70 */ lwc1   $f6, %lo(ro_18)($at)
/* 0A74 */ lw     $at, GOT_ro($gp)
/* 0A78 */ lwc1   $f10, 0x4($v1)
/* 0A7C */ div.s  $f8, $f18, $f6
/* 0A80 */ swc1   $f8, 0x0($v1)
/* 0A84 */ lwc1   $f4, %lo(ro_1C)($at)
/* 0A88 */ div.s  $f16, $f10, $f4
/* 0A8C */ swc1   $f16, 0x4($v1)
/* 0A90 */ lw     $ra, 0x1C($sp)
/* 0A94 */ jr     $ra
/* 0A98 */ addiu  $sp, $sp, 0x28

# particle 0x32B behind it when it moves slowly near its rest height
glabel DIM_BossGutSpik_makeRipple
/* 0A9C */ lui    $gp, 0x0
/* 0AA0 */ ori    $gp, $gp, 0x0
/* 0AA4 */ nop
/* 0AA8 */ addiu  $sp, $sp, -0x60
/* 0AAC */ sw     $s1, 0x24($sp)
/* 0AB0 */ or     $s1, $a0, $zero
/* 0AB4 */ sw     $ra, 0x2C($sp)
/* 0AB8 */ sw     $gp, 0x28($sp)
/* 0ABC */ sw     $s0, 0x20($sp)
/* 0AC0 */ lw     $s0, 0x3F4($a1)
/* 0AC4 */ lw     $at, GOT_ro($gp)
/* 0AC8 */ lwc1   $f4, 0x0($s0)
/* 0ACC */ lwc1   $f6, %lo(ro_20)($at)
/* 0AD0 */ lui    $at, 0x3E80
/* 0AD4 */ c.lt.s $f4, $f6
/* 0AD8 */ nop
/* 0ADC */ bc1f   .LC30
/* 0AE0 */ nop
/* 0AE4 */ lwc1   $f8, 0x10($s0)
/* 0AE8 */ mtc1   $at, $f10
/* 0AEC */ lui    $at, 0x4160
/* 0AF0 */ c.lt.s $f8, $f10
/* 0AF4 */ nop
/* 0AF8 */ bc1f   .LC30
/* 0AFC */ nop
/* 0B00 */ lwc1   $f0, 0xC($s0)
/* 0B04 */ lwc1   $f2, 0x10($s1)
/* 0B08 */ mtc1   $at, $f16
/* 0B0C */ addiu  $a0, $zero, 0x1E
/* 0B10 */ c.lt.s $f0, $f2
/* 0B14 */ nop
/* 0B18 */ bc1fl  .LB30
/* 0B1C */ sub.s  $f12, $f0, $f2
/* 0B20 */ sub.s  $f12, $f0, $f2
/* 0B24 */ b      .LB30
/* 0B28 */ neg.s  $f12, $f12
/* 0B2C */ sub.s  $f12, $f0, $f2
.LB30:
/* 0B30 */ c.lt.s $f12, $f16
/* 0B34 */ nop
/* 0B38 */ bc1f   .LC30
/* 0B3C */ nop
/* 0B40 */ lw     $t9, GOT_mathRnd($gp)
/* 0B44 */ swc1   $f0, 0x54($sp)
/* 0B48 */ addiu  $a1, $zero, 0x3C
/* 0B4C */ jalr   $t9
/* 0B50 */ swc1   $f12, 0x3C($sp)
/* 0B54 */ lhu    $t6, 0x16($s0)
/* 0B58 */ lw     $gp, 0x28($sp)
/* 0B5C */ lwc1   $f12, 0x3C($sp)
/* 0B60 */ slt    $at, $v0, $t6
/* 0B64 */ beqz   $at, .LC30
/* 0B68 */ lui    $at, 0x41A0
/* 0B6C */ mtc1   $at, $f4
/* 0B70 */ lwc1   $f18, 0x10($s0)
/* 0B74 */ lw     $t9, GOT_mathSinF($gp)
/* 0B78 */ mul.s  $f6, $f18, $f4
/* 0B7C */ swc1   $f6, 0x40($sp)
/* 0B80 */ lh     $a0, 0x0($s1)
/* 0B84 */ jalr   $t9
/* 0B88 */ swc1   $f12, 0x3C($sp)
/* 0B8C */ lwc1   $f10, 0x40($sp)
/* 0B90 */ lwc1   $f8, 0xC($s1)
/* 0B94 */ lw     $gp, 0x28($sp)
/* 0B98 */ mul.s  $f16, $f0, $f10
/* 0B9C */ lw     $t9, GOT_mathCosF($gp)
/* 0BA0 */ sub.s  $f18, $f8, $f16
/* 0BA4 */ swc1   $f18, 0x50($sp)
/* 0BA8 */ jalr   $t9
/* 0BAC */ lh     $a0, 0x0($s1)
/* 0BB0 */ lui    $at, 0x3F80
/* 0BB4 */ mtc1   $at, $f16
/* 0BB8 */ lwc1   $f6, 0x40($sp)
/* 0BBC */ lui    $at, 0x4160
/* 0BC0 */ lwc1   $f12, 0x3C($sp)
/* 0BC4 */ mtc1   $at, $f18
/* 0BC8 */ mul.s  $f10, $f0, $f6
/* 0BCC */ lw     $gp, 0x28($sp)
/* 0BD0 */ lwc1   $f4, 0x14($s1)
/* 0BD4 */ addiu  $t7, $zero, -0x1
/* 0BD8 */ lw     $at, GOT_ro($gp)
/* 0BDC */ lw     $t8, GOT_gDLL_partfx($gp)
/* 0BE0 */ div.s  $f6, $f12, $f18
/* 0BE4 */ sw     $t7, 0x10($sp)
/* 0BE8 */ lw     $t8, 0x0($t8)
/* 0BEC */ sw     $zero, 0x14($sp)
/* 0BF0 */ sub.s  $f8, $f4, $f10
/* 0BF4 */ lwc1   $f10, %lo(ro_24)($at)
/* 0BF8 */ or     $a0, $s1, $zero
/* 0BFC */ addiu  $a1, $zero, 0x32B
/* 0C00 */ swc1   $f8, 0x58($sp)
/* 0C04 */ addiu  $a2, $sp, 0x44
/* 0C08 */ addiu  $a3, $zero, 0x1
/* 0C0C */ sub.s  $f4, $f16, $f6
/* 0C10 */ mul.s  $f8, $f4, $f10
/* 0C14 */ swc1   $f8, 0x4C($sp)
/* 0C18 */ lw     $t9, 0x0($t8)
/* 0C1C */ lw     $t9, 0x8($t9)  # gDLL_partfx[1]
/* 0C20 */ jalr   $t9
/* 0C24 */ nop
/* 0C28 */ lw     $gp, 0x28($sp)
/* 0C2C */ sh     $zero, 0x16($s0)
.LC30:
/* 0C30 */ lw     $t1, GOT_D_8008C950($gp)
/* 0C34 */ lhu    $t0, 0x16($s0)
/* 0C38 */ lbu    $t1, 0x0($t1)
/* 0C3C */ addu   $t2, $t0, $t1
/* 0C40 */ sh     $t2, 0x16($s0)
/* 0C44 */ lw     $ra, 0x2C($sp)
/* 0C48 */ lw     $s0, 0x20($sp)
/* 0C4C */ lw     $s1, 0x24($sp)
/* 0C50 */ jr     $ra
/* 0C54 */ addiu  $sp, $sp, 0x60
/* 0C58 */ nop
/* 0C5C */ nop

dll_rodata
ro_0:
    .word 0xC61C3C00  # -9999f
ro_4:
    .word 0x3E19999A  # 0.15f
ro_8:
    .word 0x3B03126F  # 0.002f
ro_C:
    .word 0x3C23D70A  # 0.01f
ro_10:
    .word 0x3F851EB8  # 1.04f
ro_14:
    .word 0x477FFF00  # 65535f
ro_18:
    .word 0x3F88F5C3  # 1.07f
ro_1C:
    .word 0x3F851EB8  # 1.04f
ro_20:
    .word 0xBCCCCCCD  # -0.025f
ro_24:
    .word 0x3F266666  # 0.65f
    .word 0x00000000
    .word 0x00000000
