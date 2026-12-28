# DLL 318 (id 0x806D): fish (objects: fish, colourfullfish)
# text 0x2260, rodata 0x50, data 0x0, bss 0x0
.include "dll.inc"

dll_header 7, 1, 0
dll_ctor   fish_ctor
dll_dtor   fish_dtor
dll_export fish_setup  # 0
dll_export fish_control  # 1
dll_export fish_update  # 2
dll_export fish_print  # 3
dll_export fish_free  # 4
dll_export fish_getModelFlags  # 5
dll_export fish_getStateSize  # 6
dll_header_end

dll_got
got_import hitTrackHeightAbove, 0x10
got_import sqrtf, 0x14
got_import objGetPlayer, 0x18
got_import bitTableGet, 0x1C
got_import objGetHit, 0x20
got_import D_8008C958, 0x24
got_import objSetAnim, 0x28
got_import objSetBlendTime, 0x2C
got_import vec3fDistanceSquared, 0x30
got_import gDLL_partfx, 0x34
got_import objAdvanceAnim, 0x38
got_import objDrawModel, 0x3C
got_import vec3fRotate, 0x40
got_import hitLinesMove, 0x44
got_import mathRnd, 0x48
got_import objSetAnimProgress, 0x4C
got_import gDLL_waterfx, 0x50
got_import bitTableSet, 0x54
got_import func_800267A4, 0x58
dll_gp_relocs
    .word fish_setup
    .word fish_startSwim
    .word fish_control
    .word fish_print
    .word fish_canJump
    .word fish_swimRandom
    .word fish_swim
    .word fish_avoidWall
    .word fish_updateJump
    .word fish_updateDive
    .word fish_caught
dll_data_relocs
dll_got_end

dll_text

glabel fish_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel fish_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel fish_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x20
/* 0028 */ sw     $ra, 0x1C($sp)
/* 002C */ sw     $gp, 0x18($sp)
/* 0030 */ sw     $a2, 0x28($sp)
/* 0034 */ lbu    $t6, 0x28($a1)
/* 0038 */ lw     $v0, 0xB8($a0)
/* 003C */ addiu  $t7, $zero, 0x1
/* 0040 */ bnez   $t6, .L4C
/* 0044 */ nop
/* 0048 */ sb     $t7, 0x28($a1)
.L4C:
/* 004C */ lw     $t9, GOT_text($gp)
/* 0050 */ sb     $zero, 0x7C($v0)
/* 0054 */ sw     $a0, 0x20($sp)
/* 0058 */ addiu  $t9, $t9, %lo(fish_startSwim)
/* 005C */ jalr   $t9
/* 0060 */ nop
/* 0064 */ lw     $a0, 0x20($sp)
/* 0068 */ lw     $gp, 0x18($sp)
/* 006C */ lhu    $t8, 0xB0($a0)
/* 0070 */ ori    $t9, $t8, 0x2000
/* 0074 */ sh     $t9, 0xB0($a0)
/* 0078 */ lw     $ra, 0x1C($sp)
/* 007C */ jr     $ra
/* 0080 */ addiu  $sp, $sp, 0x20

# finds the water surface; works out speeds and the arcs of the jump from the placement
glabel fish_startSwim
/* 0084 */ lui    $gp, 0x0
/* 0088 */ ori    $gp, $gp, 0x0
/* 008C */ nop
/* 0090 */ addiu  $sp, $sp, -0x48
/* 0094 */ mtc1   $zero, $f14
/* 0098 */ sw     $ra, 0x24($sp)
/* 009C */ sw     $gp, 0x20($sp)
/* 00A0 */ sw     $s0, 0x1C($sp)
/* 00A4 */ lw     $s0, 0xB8($a0)
/* 00A8 */ lw     $v1, 0x4C($a0)
/* 00AC */ lui    $at, 0x4F80
/* 00B0 */ swc1   $f14, 0x4($s0)
/* 00B4 */ swc1   $f14, 0x8($s0)
/* 00B8 */ lhu    $t6, 0x26($v1)
/* 00BC */ mtc1   $t6, $f4
/* 00C0 */ bgez   $t6, .LD4
/* 00C4 */ cvt.s.w $f0, $f4
/* 00C8 */ mtc1   $at, $f6
/* 00CC */ nop
/* 00D0 */ add.s  $f0, $f0, $f6
.LD4:
/* 00D4 */ mul.s  $f2, $f0, $f0
/* 00D8 */ lbu    $t7, 0x1B($v1)
/* 00DC */ lui    $at, 0x4F80
/* 00E0 */ mtc1   $t7, $f8
/* 00E4 */ mul.s  $f12, $f2, $f2
/* 00E8 */ cvt.s.w $f10, $f8
/* 00EC */ mul.s  $f6, $f12, $f12
/* 00F0 */ bgezl  $t7, .L108
/* 00F4 */ div.s  $f8, $f10, $f6
/* 00F8 */ mtc1   $at, $f4
/* 00FC */ nop
/* 0100 */ add.s  $f10, $f10, $f4
/* 0104 */ div.s  $f8, $f10, $f6
.L108:
/* 0108 */ addiu  $t8, $zero, 0x1
/* 010C */ sb     $t8, 0x18($s0)
/* 0110 */ sh     $zero, 0x1A($s0)
/* 0114 */ sb     $zero, 0x19($s0)
/* 0118 */ sh     $zero, 0x1C($s0)
/* 011C */ lui    $at, 0x4F80
/* 0120 */ swc1   $f8, 0x14($s0)
/* 0124 */ lbu    $t9, 0x20($v1)
/* 0128 */ mtc1   $t9, $f4
/* 012C */ bgez   $t9, .L140
/* 0130 */ cvt.s.w $f10, $f4
/* 0134 */ mtc1   $at, $f6
/* 0138 */ nop
/* 013C */ add.s  $f10, $f10, $f6
.L140:
/* 0140 */ lui    $at, 0x42C8
/* 0144 */ mtc1   $at, $f8
/* 0148 */ lui    $at, 0x4F80
/* 014C */ div.s  $f4, $f10, $f8
/* 0150 */ swc1   $f4, 0x20($s0)
/* 0154 */ lbu    $t0, 0x20($v1)
/* 0158 */ mtc1   $t0, $f6
/* 015C */ bgez   $t0, .L170
/* 0160 */ cvt.s.w $f10, $f6
/* 0164 */ mtc1   $at, $f8
/* 0168 */ nop
/* 016C */ add.s  $f10, $f10, $f8
.L170:
/* 0170 */ lui    $at, 0x447A
/* 0174 */ mtc1   $at, $f4
/* 0178 */ swc1   $f14, 0x28($s0)
/* 017C */ addiu  $t1, $s0, 0x2C
/* 0180 */ div.s  $f6, $f10, $f4
/* 0184 */ swc1   $f6, 0x24($s0)
/* 0188 */ lw     $t9, GOT_hitTrackHeightAbove($gp)
/* 018C */ lw     $a3, 0x14($a0)
/* 0190 */ lw     $a2, 0x10($a0)
/* 0194 */ lw     $a1, 0xC($a0)
/* 0198 */ sw     $a0, 0x48($sp)
/* 019C */ sw     $v1, 0x40($sp)
/* 01A0 */ sw     $zero, 0x14($sp)
/* 01A4 */ jalr   $t9
/* 01A8 */ sw     $t1, 0x10($sp)
/* 01AC */ lw     $gp, 0x20($sp)
/* 01B0 */ lw     $v1, 0x40($sp)
/* 01B4 */ beqz   $v0, .L61C
/* 01B8 */ lw     $a0, 0x48($sp)
/* 01BC */ lbu    $t2, 0x28($v1)
/* 01C0 */ lwc1   $f8, 0xC($v1)
/* 01C4 */ lwc1   $f10, 0x2C($s0)
/* 01C8 */ mtc1   $t2, $f6
/* 01CC */ lui    $at, 0x4F80
/* 01D0 */ add.s  $f4, $f8, $f10
/* 01D4 */ bgez   $t2, .L1E8
/* 01D8 */ cvt.s.w $f8, $f6
/* 01DC */ mtc1   $at, $f10
/* 01E0 */ nop
/* 01E4 */ add.s  $f8, $f8, $f10
.L1E8:
/* 01E8 */ sub.s  $f6, $f4, $f8
/* 01EC */ lui    $at, 0x4F80
/* 01F0 */ swc1   $f6, 0x2C($s0)
/* 01F4 */ lbu    $t3, 0x28($v1)
/* 01F8 */ mtc1   $t3, $f10
/* 01FC */ bgez   $t3, .L210
/* 0200 */ cvt.s.w $f4, $f10
/* 0204 */ mtc1   $at, $f8
/* 0208 */ nop
/* 020C */ add.s  $f4, $f4, $f8
.L210:
/* 0210 */ lw     $at, GOT_ro($gp)
/* 0214 */ lwc1   $f6, %lo(ro_0)($at)
/* 0218 */ lui    $at, 0x4F80
/* 021C */ div.s  $f10, $f4, $f6
/* 0220 */ swc1   $f10, 0xC($s0)
/* 0224 */ lbu    $t4, 0x19($v1)
/* 0228 */ mtc1   $t4, $f8
/* 022C */ bgez   $t4, .L240
/* 0230 */ cvt.s.w $f4, $f8
/* 0234 */ mtc1   $at, $f6
/* 0238 */ nop
/* 023C */ add.s  $f4, $f4, $f6
.L240:
/* 0240 */ lui    $at, 0x42C8
/* 0244 */ mtc1   $at, $f10
/* 0248 */ lui    $at, 0x41A0
/* 024C */ mtc1   $at, $f6
/* 0250 */ div.s  $f8, $f4, $f10
/* 0254 */ lui    $at, 0x4F80
/* 0258 */ mul.s  $f4, $f8, $f6
/* 025C */ swc1   $f4, 0x10($s0)
/* 0260 */ lbu    $t5, 0x21($v1)
/* 0264 */ mtc1   $t5, $f10
/* 0268 */ bgez   $t5, .L27C
/* 026C */ cvt.s.w $f8, $f10
/* 0270 */ mtc1   $at, $f6
/* 0274 */ nop
/* 0278 */ add.s  $f8, $f8, $f6
.L27C:
/* 027C */ swc1   $f8, 0x44($s0)
/* 0280 */ lbu    $t6, 0x22($v1)
/* 0284 */ lui    $at, 0x4F80
/* 0288 */ mtc1   $t6, $f4
/* 028C */ bgez   $t6, .L2A0
/* 0290 */ cvt.s.w $f10, $f4
/* 0294 */ mtc1   $at, $f6
/* 0298 */ nop
/* 029C */ add.s  $f10, $f10, $f6
.L2A0:
/* 02A0 */ swc1   $f10, 0x48($s0)
/* 02A4 */ lwc1   $f0, 0x48($s0)
/* 02A8 */ lwc1   $f8, 0x44($s0)
/* 02AC */ lw     $at, GOT_ro($gp)
/* 02B0 */ div.s  $f4, $f8, $f0
/* 02B4 */ neg.s  $f8, $f0
/* 02B8 */ swc1   $f4, 0x50($s0)
/* 02BC */ lwc1   $f6, %lo(ro_4)($at)
/* 02C0 */ lui    $at, 0x3E80
/* 02C4 */ mul.s  $f12, $f0, $f6
/* 02C8 */ nop
/* 02CC */ mul.s  $f10, $f12, $f0
/* 02D0 */ div.s  $f2, $f10, $f8
/* 02D4 */ mtc1   $at, $f8
/* 02D8 */ lui    $at, 0x3F00
/* 02DC */ add.s  $f4, $f2, $f2
/* 02E0 */ swc1   $f2, 0x4C($s0)
/* 02E4 */ add.s  $f6, $f4, $f12
/* 02E8 */ mtc1   $at, $f4
/* 02EC */ lui    $at, 0x4680
/* 02F0 */ mul.s  $f10, $f0, $f6
/* 02F4 */ nop
/* 02F8 */ mul.s  $f14, $f10, $f8
/* 02FC */ nop
/* 0300 */ mul.s  $f0, $f14, $f4
/* 0304 */ swc1   $f14, 0x30($sp)
/* 0308 */ mul.s  $f6, $f0, $f0
/* 030C */ swc1   $f0, 0x2C($sp)
/* 0310 */ mul.s  $f10, $f14, $f14
/* 0314 */ swc1   $f6, 0x34($sp)
/* 0318 */ lwc1   $f8, 0x34($sp)
/* 031C */ swc1   $f10, 0x38($sp)
/* 0320 */ add.s  $f4, $f8, $f8
/* 0324 */ lwc1   $f6, 0x38($sp)
/* 0328 */ mtc1   $at, $f8
/* 032C */ lui    $at, 0x4600
/* 0330 */ sub.s  $f10, $f4, $f6
/* 0334 */ lwc1   $f2, 0x4C($s0)
/* 0338 */ div.s  $f4, $f8, $f10
/* 033C */ swc1   $f4, 0x70($s0)
/* 0340 */ lwc1   $f8, 0x34($sp)
/* 0344 */ lwc1   $f6, 0x70($s0)
/* 0348 */ mtc1   $at, $f4
/* 034C */ lui    $at, 0x4F80
/* 0350 */ mul.s  $f10, $f6, $f8
/* 0354 */ lwc1   $f8, 0x2C($sp)
/* 0358 */ mul.s  $f16, $f2, $f2
/* 035C */ sub.s  $f6, $f4, $f10
/* 0360 */ div.s  $f4, $f6, $f8
/* 0364 */ swc1   $f4, 0x78($s0)
/* 0368 */ lbu    $t7, 0x28($v1)
/* 036C */ mtc1   $t7, $f10
/* 0370 */ bgez   $t7, .L384
/* 0374 */ cvt.s.w $f6, $f10
/* 0378 */ mtc1   $at, $f8
/* 037C */ nop
/* 0380 */ add.s  $f6, $f6, $f8
.L384:
/* 0384 */ lw     $at, GOT_ro($gp)
/* 0388 */ neg.s  $f4, $f6
/* 038C */ lwc1   $f10, %lo(ro_8)($at)
/* 0390 */ mul.s  $f18, $f4, $f10
/* 0394 */ c.lt.s $f16, $f18
/* 0398 */ nop
/* 039C */ bc1tl  .L620
/* 03A0 */ lw     $ra, 0x24($sp)
/* 03A4 */ lw     $t9, GOT_sqrtf($gp)
/* 03A8 */ sub.s  $f12, $f16, $f18
/* 03AC */ sw     $v1, 0x40($sp)
/* 03B0 */ jalr   $t9
/* 03B4 */ sw     $a0, 0x48($sp)
/* 03B8 */ lw     $gp, 0x20($sp)
/* 03BC */ lwc1   $f2, 0x4C($s0)
/* 03C0 */ lwc1   $f16, 0x50($s0)
/* 03C4 */ lw     $at, GOT_ro($gp)
/* 03C8 */ neg.s  $f14, $f2
/* 03CC */ add.s  $f8, $f14, $f0
/* 03D0 */ lwc1   $f18, %lo(ro_C)($at)
/* 03D4 */ sub.s  $f4, $f14, $f0
/* 03D8 */ div.s  $f6, $f8, $f18
/* 03DC */ mul.s  $f8, $f16, $f16
/* 03E0 */ div.s  $f10, $f4, $f18
/* 03E4 */ swc1   $f6, 0x64($s0)
/* 03E8 */ mul.s  $f6, $f2, $f2
/* 03EC */ add.s  $f12, $f8, $f6
/* 03F0 */ swc1   $f10, 0x68($s0)
/* 03F4 */ lw     $t9, GOT_sqrtf($gp)
/* 03F8 */ jalr   $t9
/* 03FC */ nop
/* 0400 */ lw     $v1, 0x40($sp)
/* 0404 */ lwc1   $f14, 0x20($s0)
/* 0408 */ lui    $at, 0x3F00
/* 040C */ lbu    $t8, 0x23($v1)
/* 0410 */ mtc1   $at, $f18
/* 0414 */ lw     $gp, 0x20($sp)
/* 0418 */ mtc1   $t8, $f10
/* 041C */ lw     $a0, 0x48($sp)
/* 0420 */ sub.s  $f4, $f0, $f14
/* 0424 */ bgez   $t8, .L43C
/* 0428 */ cvt.s.w $f8, $f10
/* 042C */ lui    $at, 0x4F80
/* 0430 */ mtc1   $at, $f6
/* 0434 */ nop
/* 0438 */ add.s  $f8, $f8, $f6
.L43C:
/* 043C */ div.s  $f10, $f4, $f8
/* 0440 */ lui    $at, 0x4F80
/* 0444 */ swc1   $f10, 0x34($s0)
/* 0448 */ lbu    $t9, 0x23($v1)
/* 044C */ mtc1   $t9, $f6
/* 0450 */ bgez   $t9, .L464
/* 0454 */ cvt.s.w $f2, $f6
/* 0458 */ mtc1   $at, $f4
/* 045C */ nop
/* 0460 */ add.s  $f2, $f2, $f4
.L464:
/* 0464 */ lwc1   $f8, 0x34($s0)
/* 0468 */ lui    $at, 0x4F80
/* 046C */ mul.s  $f10, $f8, $f2
/* 0470 */ nop
/* 0474 */ mul.s  $f6, $f10, $f2
/* 0478 */ nop
/* 047C */ mul.s  $f4, $f14, $f2
/* 0480 */ add.s  $f8, $f6, $f4
/* 0484 */ swc1   $f8, 0x38($s0)
/* 0488 */ lbu    $t0, 0x28($v1)
/* 048C */ mtc1   $t0, $f10
/* 0490 */ bgez   $t0, .L4A4
/* 0494 */ cvt.s.w $f6, $f10
/* 0498 */ mtc1   $at, $f4
/* 049C */ nop
/* 04A0 */ add.s  $f6, $f6, $f4
.L4A4:
/* 04A4 */ lui    $at, 0x4080
/* 04A8 */ mtc1   $at, $f8
/* 04AC */ lwc1   $f12, 0x38($s0)
/* 04B0 */ lui    $at, 0x4F80
/* 04B4 */ mul.s  $f10, $f6, $f8
/* 04B8 */ neg.s  $f4, $f10
/* 04BC */ mul.s  $f8, $f12, $f12
/* 04C0 */ swc1   $f4, 0x40($s0)
/* 04C4 */ lwc1   $f6, 0x40($s0)
/* 04C8 */ div.s  $f10, $f6, $f8
/* 04CC */ swc1   $f10, 0x40($s0)
/* 04D0 */ lwc1   $f4, 0x40($s0)
/* 04D4 */ neg.s  $f6, $f4
/* 04D8 */ mul.s  $f8, $f6, $f12
/* 04DC */ swc1   $f8, 0x3C($s0)
/* 04E0 */ lbu    $t1, 0x28($v1)
/* 04E4 */ mtc1   $t1, $f10
/* 04E8 */ bgez   $t1, .L4FC
/* 04EC */ cvt.s.w $f4, $f10
/* 04F0 */ mtc1   $at, $f6
/* 04F4 */ nop
/* 04F8 */ add.s  $f4, $f4, $f6
.L4FC:
/* 04FC */ mul.s  $f16, $f4, $f18
/* 0500 */ lui    $at, 0x4F80
/* 0504 */ mul.s  $f8, $f16, $f16
/* 0508 */ swc1   $f8, 0x34($sp)
/* 050C */ lbu    $t2, 0x28($v1)
/* 0510 */ mtc1   $t2, $f10
/* 0514 */ bgez   $t2, .L528
/* 0518 */ cvt.s.w $f6, $f10
/* 051C */ mtc1   $at, $f4
/* 0520 */ nop
/* 0524 */ add.s  $f6, $f6, $f4
.L528:
/* 0528 */ mul.s  $f8, $f6, $f18
/* 052C */ lui    $at, 0x4F80
/* 0530 */ swc1   $f8, 0x2C($sp)
/* 0534 */ lbu    $t3, 0x28($v1)
/* 0538 */ mtc1   $t3, $f10
/* 053C */ bgez   $t3, .L550
/* 0540 */ cvt.s.w $f0, $f10
/* 0544 */ mtc1   $at, $f4
/* 0548 */ nop
/* 054C */ add.s  $f0, $f0, $f4
.L550:
/* 0550 */ mul.s  $f6, $f0, $f0
/* 0554 */ lui    $at, 0x4F80
/* 0558 */ swc1   $f6, 0x38($sp)
/* 055C */ lbu    $t4, 0x28($v1)
/* 0560 */ mtc1   $t4, $f8
/* 0564 */ bgez   $t4, .L578
/* 0568 */ cvt.s.w $f10, $f8
/* 056C */ mtc1   $at, $f4
/* 0570 */ nop
/* 0574 */ add.s  $f10, $f10, $f4
.L578:
/* 0578 */ lwc1   $f6, 0x34($sp)
/* 057C */ lwc1   $f4, 0x38($sp)
/* 0580 */ swc1   $f10, 0x30($sp)
/* 0584 */ add.s  $f8, $f6, $f6
/* 0588 */ lui    $at, 0x4600
/* 058C */ mtc1   $at, $f6
/* 0590 */ lui    $at, 0x4580
/* 0594 */ sub.s  $f10, $f8, $f4
/* 0598 */ div.s  $f8, $f6, $f10
/* 059C */ swc1   $f8, 0x6C($s0)
/* 05A0 */ lwc1   $f6, 0x34($sp)
/* 05A4 */ lwc1   $f4, 0x6C($s0)
/* 05A8 */ mtc1   $at, $f8
/* 05AC */ lui    $at, 0x4F80
/* 05B0 */ mul.s  $f10, $f4, $f6
/* 05B4 */ lwc1   $f6, 0x2C($sp)
/* 05B8 */ sub.s  $f4, $f8, $f10
/* 05BC */ div.s  $f8, $f4, $f6
/* 05C0 */ swc1   $f8, 0x74($s0)
/* 05C4 */ lbu    $t5, 0x18($v1)
/* 05C8 */ sll    $t6, $t5, 8
/* 05CC */ sh     $t6, 0x0($a0)
/* 05D0 */ lbu    $t7, 0x19($v1)
/* 05D4 */ mtc1   $t7, $f10
/* 05D8 */ bgez   $t7, .L5EC
/* 05DC */ cvt.s.w $f4, $f10
/* 05E0 */ mtc1   $at, $f6
/* 05E4 */ nop
/* 05E8 */ add.s  $f4, $f4, $f6
.L5EC:
/* 05EC */ lui    $at, 0x42C8
/* 05F0 */ mtc1   $at, $f8
/* 05F4 */ lw     $t8, 0x50($a0)
/* 05F8 */ lw     $t9, 0x54($a0)
/* 05FC */ div.s  $f10, $f4, $f8
/* 0600 */ lwc1   $f6, 0x4($t8)
/* 0604 */ addiu  $t1, $zero, 0x1
/* 0608 */ mul.s  $f4, $f6, $f10
/* 060C */ swc1   $f4, 0x8($a0)
/* 0610 */ lh     $t0, 0x58($t9)
/* 0614 */ sb     $t1, 0x7C($s0)
/* 0618 */ sh     $t0, 0x30($s0)
.L61C:
/* 061C */ lw     $ra, 0x24($sp)
.L620:
/* 0620 */ lw     $s0, 0x1C($sp)
/* 0624 */ addiu  $sp, $sp, 0x48
/* 0628 */ jr     $ra
/* 062C */ nop

# export 1
glabel fish_control
/* 0630 */ lui    $gp, 0x0
/* 0634 */ ori    $gp, $gp, 0x0
/* 0638 */ nop
/* 063C */ addiu  $sp, $sp, -0x48
/* 0640 */ sw     $s0, 0x20($sp)
/* 0644 */ or     $s0, $a0, $zero
/* 0648 */ sw     $ra, 0x2C($sp)
/* 064C */ sw     $gp, 0x28($sp)
/* 0650 */ sw     $s1, 0x24($sp)
/* 0654 */ lw     $t9, GOT_objGetPlayer($gp)
/* 0658 */ lw     $v1, 0x4C($s0)
/* 065C */ lw     $s1, 0xB8($s0)
/* 0660 */ jalr   $t9
/* 0664 */ sw     $v1, 0x40($sp)
/* 0668 */ sw     $v0, 0x34($sp)
/* 066C */ lbu    $t6, 0x7C($s1)
/* 0670 */ lw     $gp, 0x28($sp)
/* 0674 */ lw     $v1, 0x40($sp)
/* 0678 */ bnel   $t6, $zero, .L6A4
/* 067C */ lw     $t7, 0x34($sp)
/* 0680 */ lw     $t9, GOT_text($gp)
/* 0684 */ or     $a0, $s0, $zero
/* 0688 */ sw     $v1, 0x40($sp)
/* 068C */ addiu  $t9, $t9, %lo(fish_startSwim)
/* 0690 */ jalr   $t9
/* 0694 */ nop
/* 0698 */ lw     $gp, 0x28($sp)
/* 069C */ lw     $v1, 0x40($sp)
/* 06A0 */ lw     $t7, 0x34($sp)
.L6A4:
/* 06A4 */ addiu  $at, $zero, 0x1F
/* 06A8 */ lh     $t8, 0x46($t7)
/* 06AC */ bne    $t8, $at, .L6F4
/* 06B0 */ nop
/* 06B4 */ lw     $t9, GOT_bitTableGet($gp)
/* 06B8 */ addiu  $a0, $zero, 0x2EA
/* 06BC */ sw     $v1, 0x40($sp)
/* 06C0 */ jalr   $t9
/* 06C4 */ nop
/* 06C8 */ lw     $gp, 0x28($sp)
/* 06CC */ bnez   $v0, .L6E4
/* 06D0 */ lw     $v1, 0x40($sp)
/* 06D4 */ lbu    $t9, 0xAF($s0)
/* 06D8 */ ori    $t0, $t9, 0x8
/* 06DC */ b      .L730
/* 06E0 */ sb     $t0, 0xAF($s0)
.L6E4:
/* 06E4 */ lbu    $t1, 0xAF($s0)
/* 06E8 */ andi   $t2, $t1, 0xFFF7
/* 06EC */ b      .L730
/* 06F0 */ sb     $t2, 0xAF($s0)
.L6F4:
/* 06F4 */ lw     $t9, GOT_bitTableGet($gp)
/* 06F8 */ addiu  $a0, $zero, 0x3E1
/* 06FC */ sw     $v1, 0x40($sp)
/* 0700 */ jalr   $t9
/* 0704 */ nop
/* 0708 */ lw     $gp, 0x28($sp)
/* 070C */ bnez   $v0, .L724
/* 0710 */ lw     $v1, 0x40($sp)
/* 0714 */ lbu    $t3, 0xAF($s0)
/* 0718 */ ori    $t4, $t3, 0x8
/* 071C */ b      .L730
/* 0720 */ sb     $t4, 0xAF($s0)
.L724:
/* 0724 */ lbu    $t5, 0xAF($s0)
/* 0728 */ andi   $t6, $t5, 0xFFF7
/* 072C */ sb     $t6, 0xAF($s0)
.L730:
/* 0730 */ lw     $t9, GOT_objGetHit($gp)
/* 0734 */ or     $a0, $s0, $zero
/* 0738 */ or     $a1, $zero, $zero
/* 073C */ or     $a2, $zero, $zero
/* 0740 */ or     $a3, $zero, $zero
/* 0744 */ jalr   $t9
/* 0748 */ sw     $v1, 0x40($sp)
/* 074C */ lw     $gp, 0x28($sp)
/* 0750 */ beqz   $v0, .L780
/* 0754 */ lw     $v1, 0x40($sp)
/* 0758 */ addiu  $at, $zero, 0x11
/* 075C */ bne    $v0, $at, .L780
/* 0760 */ nop
/* 0764 */ lw     $t9, GOT_text($gp)
/* 0768 */ or     $a0, $s0, $zero
/* 076C */ addiu  $t9, $t9, %lo(fish_caught)
/* 0770 */ jalr   $t9
/* 0774 */ nop
/* 0778 */ b      .LE94
/* 077C */ lw     $gp, 0x28($sp)
.L780:
/* 0780 */ lw     $at, GOT_D_8008C958($gp)
/* 0784 */ lwc1   $f4, 0x4($s1)
/* 0788 */ lbu    $t7, 0x18($s1)
/* 078C */ lwc1   $f6, 0x0($at)
/* 0790 */ sltiu  $at, $t7, 0x8
/* 0794 */ add.s  $f8, $f4, $f6
/* 0798 */ beqz   $at, .LE74
/* 079C */ swc1   $f8, 0x4($s1)
/* 07A0 */ lw     $at, GOT_ro($gp)
/* 07A4 */ sll    $t7, $t7, 2
/* 07A8 */ addu   $at, $at, $t7
/* 07AC */ lw     $t7, %lo(jtbl_10)($at)
/* 07B0 */ addu   $t7, $t7, $gp
/* 07B4 */ jr     $t7
/* 07B8 */ nop
.L7BC:
/* 07BC */ lbu    $t8, 0xAF($s0)
/* 07C0 */ lui    $at, 0x4F80
/* 07C4 */ addiu  $t1, $zero, 0x1
/* 07C8 */ ori    $t9, $t8, 0x8
/* 07CC */ sb     $t9, 0xAF($s0)
/* 07D0 */ lhu    $t0, 0x1E($v1)
/* 07D4 */ lwc1   $f0, 0x4($s1)
/* 07D8 */ mtc1   $t0, $f10
/* 07DC */ bgez   $t0, .L7F0
/* 07E0 */ cvt.s.w $f18, $f10
/* 07E4 */ mtc1   $at, $f4
/* 07E8 */ nop
/* 07EC */ add.s  $f18, $f18, $f4
.L7F0:
/* 07F0 */ c.le.s $f18, $f0
/* 07F4 */ nop
/* 07F8 */ bc1f   .LE74
/* 07FC */ nop
/* 0800 */ sb     $t1, 0x18($s1)
/* 0804 */ lhu    $t2, 0x1E($v1)
/* 0808 */ lui    $at, 0x4F80
/* 080C */ mtc1   $t2, $f6
/* 0810 */ bgez   $t2, .L824
/* 0814 */ cvt.s.w $f8, $f6
/* 0818 */ mtc1   $at, $f10
/* 081C */ nop
/* 0820 */ add.s  $f8, $f8, $f10
.L824:
/* 0824 */ sub.s  $f4, $f0, $f8
/* 0828 */ b      .LE74
/* 082C */ swc1   $f4, 0x4($s1)
.L830:
/* 0830 */ lui    $at, 0x4270
/* 0834 */ mtc1   $at, $f12
/* 0838 */ lwc1   $f18, 0x4($s1)
/* 083C */ addiu  $t7, $zero, 0xFF
/* 0840 */ addiu  $t0, $zero, 0x2
/* 0844 */ c.le.s $f18, $f12
/* 0848 */ nop
/* 084C */ bc1fl  .L8A4
/* 0850 */ sb     $t7, 0x36($s0)
/* 0854 */ lbu    $t3, 0xAF($s0)
/* 0858 */ lui    $at, 0x437F
/* 085C */ mtc1   $at, $f8
/* 0860 */ ori    $t4, $t3, 0x8
/* 0864 */ sb     $t4, 0xAF($s0)
/* 0868 */ lwc1   $f6, 0x4($s1)
/* 086C */ lw     $t9, GOT_text($gp)
/* 0870 */ or     $a0, $s0, $zero
/* 0874 */ div.s  $f10, $f6, $f12
/* 0878 */ addiu  $t9, $t9, %lo(fish_swim)
/* 087C */ or     $a1, $zero, $zero
/* 0880 */ or     $a2, $zero, $zero
/* 0884 */ mul.s  $f4, $f10, $f8
/* 0888 */ trunc.w.s $f18, $f4
/* 088C */ mfc1   $t6, $f18
/* 0890 */ jalr   $t9
/* 0894 */ sb     $t6, 0x36($s0)
/* 0898 */ b      .LE74
/* 089C */ lw     $gp, 0x28($sp)
/* 08A0 */ sb     $t7, 0x36($s0)
.L8A4:
/* 08A4 */ lh     $t8, 0x30($s1)
/* 08A8 */ lw     $t9, 0x54($s0)
/* 08AC */ or     $a0, $s0, $zero
/* 08B0 */ or     $a1, $zero, $zero
/* 08B4 */ sh     $t8, 0x58($t9)
/* 08B8 */ lwc1   $f6, 0x4($s1)
/* 08BC */ lw     $t9, GOT_text($gp)
/* 08C0 */ sb     $t0, 0x18($s1)
/* 08C4 */ sub.s  $f10, $f6, $f12
/* 08C8 */ addiu  $t9, $t9, %lo(fish_swim)
/* 08CC */ or     $a2, $zero, $zero
/* 08D0 */ jalr   $t9
/* 08D4 */ swc1   $f10, 0x4($s1)
/* 08D8 */ b      .LE74
/* 08DC */ lw     $gp, 0x28($sp)
.L8E0:
/* 08E0 */ lhu    $t1, 0x1C($v1)
/* 08E4 */ lui    $at, 0x4F80
/* 08E8 */ or     $a0, $s0, $zero
/* 08EC */ mtc1   $t1, $f8
/* 08F0 */ or     $a1, $zero, $zero
/* 08F4 */ bgez   $t1, .L908
/* 08F8 */ cvt.s.w $f4, $f8
/* 08FC */ mtc1   $at, $f18
/* 0900 */ nop
/* 0904 */ add.s  $f4, $f4, $f18
.L908:
/* 0908 */ lwc1   $f6, 0x4($s1)
/* 090C */ c.le.s $f6, $f4
/* 0910 */ nop
/* 0914 */ bc1fl  .L93C
/* 0918 */ lwc1   $f10, 0xC($v1)
/* 091C */ lw     $t9, GOT_text($gp)
/* 0920 */ or     $a0, $s0, $zero
/* 0924 */ addiu  $t9, $t9, %lo(fish_swimRandom)
/* 0928 */ jalr   $t9
/* 092C */ nop
/* 0930 */ b      .LE74
/* 0934 */ lw     $gp, 0x28($sp)
/* 0938 */ lwc1   $f10, 0xC($v1)
.L93C:
/* 093C */ addiu  $t2, $zero, 0x3
/* 0940 */ lui    $at, 0x4F80
/* 0944 */ swc1   $f10, 0x10($s0)
/* 0948 */ sb     $t2, 0x18($s1)
/* 094C */ lhu    $t3, 0x1C($v1)
/* 0950 */ lwc1   $f8, 0x4($s1)
/* 0954 */ mtc1   $t3, $f18
/* 0958 */ bgez   $t3, .L96C
/* 095C */ cvt.s.w $f4, $f18
/* 0960 */ mtc1   $at, $f6
/* 0964 */ nop
/* 0968 */ add.s  $f4, $f4, $f6
.L96C:
/* 096C */ lw     $t9, GOT_text($gp)
/* 0970 */ sub.s  $f10, $f8, $f4
/* 0974 */ or     $a2, $zero, $zero
/* 0978 */ addiu  $t9, $t9, %lo(fish_swim)
/* 097C */ jalr   $t9
/* 0980 */ swc1   $f10, 0x4($s1)
/* 0984 */ lw     $gp, 0x28($sp)
/* 0988 */ mtc1   $zero, $f0
/* 098C */ or     $a0, $s0, $zero
/* 0990 */ lw     $t9, GOT_objSetAnim($gp)
/* 0994 */ mfc1   $a2, $f0
/* 0998 */ addiu  $a1, $zero, 0x2
/* 099C */ jalr   $t9
/* 09A0 */ or     $a3, $zero, $zero
/* 09A4 */ lw     $gp, 0x28($sp)
/* 09A8 */ or     $a0, $s0, $zero
/* 09AC */ addiu  $a1, $zero, 0x1E
/* 09B0 */ lw     $t9, GOT_objSetBlendTime($gp)
/* 09B4 */ jalr   $t9
/* 09B8 */ nop
/* 09BC */ b      .LE74
/* 09C0 */ lw     $gp, 0x28($sp)
.L9C4:
/* 09C4 */ lbu    $t4, 0x1A($v1)
/* 09C8 */ lui    $at, 0x4F80
/* 09CC */ or     $a0, $s0, $zero
/* 09D0 */ mtc1   $t4, $f18
/* 09D4 */ or     $a1, $zero, $zero
/* 09D8 */ bgez   $t4, .L9EC
/* 09DC */ cvt.s.w $f12, $f18
/* 09E0 */ mtc1   $at, $f6
/* 09E4 */ nop
/* 09E8 */ add.s  $f12, $f12, $f6
.L9EC:
/* 09EC */ lwc1   $f0, 0x4($s1)
/* 09F0 */ c.le.s $f0, $f12
/* 09F4 */ nop
/* 09F8 */ bc1fl  .LA38
/* 09FC */ lwc1   $f8, 0x2C($s1)
/* 0A00 */ lwc1   $f2, 0xC($v1)
/* 0A04 */ lwc1   $f8, 0x2C($s1)
/* 0A08 */ lw     $t9, GOT_text($gp)
/* 0A0C */ or     $a0, $s0, $zero
/* 0A10 */ sub.s  $f4, $f8, $f2
/* 0A14 */ addiu  $t9, $t9, %lo(fish_swimRandom)
/* 0A18 */ mul.s  $f10, $f4, $f0
/* 0A1C */ div.s  $f18, $f10, $f12
/* 0A20 */ add.s  $f6, $f2, $f18
/* 0A24 */ jalr   $t9
/* 0A28 */ swc1   $f6, 0x10($s0)
/* 0A2C */ b      .LE74
/* 0A30 */ lw     $gp, 0x28($sp)
/* 0A34 */ lwc1   $f8, 0x2C($s1)
.LA38:
/* 0A38 */ addiu  $t5, $zero, 0x4
/* 0A3C */ lui    $at, 0x4F80
/* 0A40 */ swc1   $f8, 0x10($s0)
/* 0A44 */ sb     $t5, 0x18($s1)
/* 0A48 */ lbu    $t6, 0x1A($v1)
/* 0A4C */ lwc1   $f4, 0x4($s1)
/* 0A50 */ mtc1   $t6, $f10
/* 0A54 */ bgez   $t6, .LA68
/* 0A58 */ cvt.s.w $f18, $f10
/* 0A5C */ mtc1   $at, $f6
/* 0A60 */ nop
/* 0A64 */ add.s  $f18, $f18, $f6
.LA68:
/* 0A68 */ lw     $t9, GOT_text($gp)
/* 0A6C */ sub.s  $f8, $f4, $f18
/* 0A70 */ or     $a2, $zero, $zero
/* 0A74 */ addiu  $t9, $t9, %lo(fish_swim)
/* 0A78 */ jalr   $t9
/* 0A7C */ swc1   $f8, 0x4($s1)
/* 0A80 */ lw     $gp, 0x28($sp)
/* 0A84 */ mtc1   $zero, $f0
/* 0A88 */ or     $a0, $s0, $zero
/* 0A8C */ lw     $t9, GOT_objSetAnim($gp)
/* 0A90 */ mfc1   $a2, $f0
/* 0A94 */ or     $a1, $zero, $zero
/* 0A98 */ jalr   $t9
/* 0A9C */ or     $a3, $zero, $zero
/* 0AA0 */ lw     $gp, 0x28($sp)
/* 0AA4 */ or     $a0, $s0, $zero
/* 0AA8 */ addiu  $a1, $zero, 0x1E
/* 0AAC */ lw     $t9, GOT_objSetBlendTime($gp)
/* 0AB0 */ jalr   $t9
/* 0AB4 */ nop
/* 0AB8 */ b      .LE74
/* 0ABC */ lw     $gp, 0x28($sp)
.LAC0:
/* 0AC0 */ lhu    $t7, 0x26($v1)
/* 0AC4 */ lwc1   $f10, 0x4($s1)
/* 0AC8 */ lui    $at, 0x4F80
/* 0ACC */ mtc1   $t7, $f6
/* 0AD0 */ bgez   $t7, .LAE4
/* 0AD4 */ cvt.s.w $f4, $f6
/* 0AD8 */ mtc1   $at, $f18
/* 0ADC */ nop
/* 0AE0 */ add.s  $f4, $f4, $f18
.LAE4:
/* 0AE4 */ c.le.s $f4, $f10
/* 0AE8 */ nop
/* 0AEC */ bc1f   .LBD0
/* 0AF0 */ nop
/* 0AF4 */ lw     $t9, GOT_text($gp)
/* 0AF8 */ or     $a0, $s0, $zero
/* 0AFC */ sw     $v1, 0x40($sp)
/* 0B00 */ addiu  $t9, $t9, %lo(fish_canJump)
/* 0B04 */ jalr   $t9
/* 0B08 */ nop
/* 0B0C */ lw     $gp, 0x28($sp)
/* 0B10 */ beqz   $v0, .LBA8
/* 0B14 */ lw     $v1, 0x40($sp)
/* 0B18 */ lw     $at, GOT_D_8008C958($gp)
/* 0B1C */ addiu  $t8, $zero, 0x5
/* 0B20 */ mtc1   $zero, $f0
/* 0B24 */ lwc1   $f8, 0x0($at)
/* 0B28 */ sb     $t8, 0x18($s1)
/* 0B2C */ mfc1   $a2, $f0
/* 0B30 */ swc1   $f8, 0x4($s1)
/* 0B34 */ lwc1   $f6, 0xC($s0)
/* 0B38 */ or     $a0, $s0, $zero
/* 0B3C */ addiu  $a1, $zero, 0x1
/* 0B40 */ swc1   $f6, 0x58($s1)
/* 0B44 */ lwc1   $f18, 0x10($s0)
/* 0B48 */ or     $a3, $zero, $zero
/* 0B4C */ swc1   $f18, 0x5C($s1)
/* 0B50 */ lwc1   $f10, 0x14($s0)
/* 0B54 */ swc1   $f0, 0x54($s1)
/* 0B58 */ swc1   $f10, 0x60($s1)
/* 0B5C */ lw     $t9, GOT_objSetAnim($gp)
/* 0B60 */ sw     $v1, 0x40($sp)
/* 0B64 */ jalr   $t9
/* 0B68 */ nop
/* 0B6C */ lw     $gp, 0x28($sp)
/* 0B70 */ or     $a0, $s0, $zero
/* 0B74 */ addiu  $a1, $zero, 0x1E
/* 0B78 */ lw     $t9, GOT_objSetBlendTime($gp)
/* 0B7C */ jalr   $t9
/* 0B80 */ nop
/* 0B84 */ lw     $gp, 0x28($sp)
/* 0B88 */ or     $a0, $s0, $zero
/* 0B8C */ lw     $t9, GOT_text($gp)
/* 0B90 */ addiu  $t9, $t9, %lo(fish_updateDive)
/* 0B94 */ jalr   $t9
/* 0B98 */ nop
/* 0B9C */ lw     $gp, 0x28($sp)
/* 0BA0 */ b      .LBF0
/* 0BA4 */ lw     $v1, 0x40($sp)
.LBA8:
/* 0BA8 */ lw     $t9, GOT_text($gp)
/* 0BAC */ or     $a0, $s0, $zero
/* 0BB0 */ or     $a1, $zero, $zero
/* 0BB4 */ addiu  $t9, $t9, %lo(fish_swim)
/* 0BB8 */ or     $a2, $zero, $zero
/* 0BBC */ jalr   $t9
/* 0BC0 */ sw     $v1, 0x40($sp)
/* 0BC4 */ lw     $gp, 0x28($sp)
/* 0BC8 */ b      .LBF0
/* 0BCC */ lw     $v1, 0x40($sp)
.LBD0:
/* 0BD0 */ lw     $t9, GOT_text($gp)
/* 0BD4 */ or     $a0, $s0, $zero
/* 0BD8 */ sw     $v1, 0x40($sp)
/* 0BDC */ addiu  $t9, $t9, %lo(fish_swimRandom)
/* 0BE0 */ jalr   $t9
/* 0BE4 */ nop
/* 0BE8 */ lw     $gp, 0x28($sp)
/* 0BEC */ lw     $v1, 0x40($sp)
.LBF0:
/* 0BF0 */ lwc1   $f0, 0x4($s1)
/* 0BF4 */ lw     $at, GOT_D_8008C958($gp)
/* 0BF8 */ lwc1   $f4, 0x8($s1)
/* 0BFC */ mul.s  $f2, $f0, $f0
/* 0C00 */ lwc1   $f8, 0x0($at)
/* 0C04 */ lwc1   $f10, 0x14($s1)
/* 0C08 */ lui    $at, 0x4F80
/* 0C0C */ add.s  $f6, $f4, $f8
/* 0C10 */ mul.s  $f12, $f2, $f2
/* 0C14 */ swc1   $f6, 0x8($s1)
/* 0C18 */ lbu    $t9, 0x1B($v1)
/* 0C1C */ mtc1   $t9, $f4
/* 0C20 */ mul.s  $f18, $f12, $f12
/* 0C24 */ cvt.s.w $f16, $f4
/* 0C28 */ mul.s  $f14, $f18, $f10
/* 0C2C */ bgezl  $t9, .LC44
/* 0C30 */ c.lt.s $f16, $f14
/* 0C34 */ mtc1   $at, $f8
/* 0C38 */ nop
/* 0C3C */ add.s  $f16, $f16, $f8
/* 0C40 */ c.lt.s $f16, $f14
.LC44:
/* 0C44 */ lui    $at, 0x4270
/* 0C48 */ mtc1   $at, $f12
/* 0C4C */ bc1fl  .LC5C
/* 0C50 */ div.s  $f2, $f12, $f14
/* 0C54 */ mov.s  $f14, $f16
/* 0C58 */ div.s  $f2, $f12, $f14
.LC5C:
/* 0C5C */ lwc1   $f0, 0x8($s1)
/* 0C60 */ c.le.s $f2, $f0
/* 0C64 */ nop
/* 0C68 */ bc1f   .LE74
/* 0C6C */ nop
/* 0C70 */ sub.s  $f6, $f0, $f2
/* 0C74 */ swc1   $f6, 0x8($s1)
/* 0C78 */ lw     $t0, 0x34($sp)
/* 0C7C */ beqz   $t0, .LE74
/* 0C80 */ nop
/* 0C84 */ lw     $t9, GOT_vec3fDistanceSquared($gp)
/* 0C88 */ addiu  $a0, $s0, 0x18
/* 0C8C */ addiu  $a1, $t0, 0x18
/* 0C90 */ jalr   $t9
/* 0C94 */ nop
/* 0C98 */ lw     $gp, 0x28($sp)
/* 0C9C */ lw     $at, GOT_ro($gp)
/* 0CA0 */ lwc1   $f18, %lo(ro_30)($at)
/* 0CA4 */ c.lt.s $f0, $f18
/* 0CA8 */ nop
/* 0CAC */ bc1f   .LE74
/* 0CB0 */ nop
/* 0CB4 */ lw     $t3, GOT_gDLL_partfx($gp)
/* 0CB8 */ addiu  $t1, $zero, -0x1
/* 0CBC */ addiu  $t2, $s1, 0xC
/* 0CC0 */ lw     $t3, 0x0($t3)
/* 0CC4 */ sw     $t2, 0x14($sp)
/* 0CC8 */ sw     $t1, 0x10($sp)
/* 0CCC */ lw     $t4, 0x0($t3)
/* 0CD0 */ or     $a0, $s0, $zero
/* 0CD4 */ addiu  $a1, $zero, 0x26
/* 0CD8 */ lw     $t9, 0x8($t4)  # gDLL_partfx[1]
/* 0CDC */ or     $a2, $zero, $zero
/* 0CE0 */ or     $a3, $zero, $zero
/* 0CE4 */ jalr   $t9
/* 0CE8 */ nop
/* 0CEC */ b      .LE74
/* 0CF0 */ lw     $gp, 0x28($sp)
.LCF4:
/* 0CF4 */ lw     $t9, GOT_text($gp)
/* 0CF8 */ or     $a0, $s0, $zero
/* 0CFC */ addiu  $t9, $t9, %lo(fish_updateDive)
/* 0D00 */ jalr   $t9
/* 0D04 */ nop
/* 0D08 */ bnez   $v0, .LE74
/* 0D0C */ lw     $gp, 0x28($sp)
/* 0D10 */ lwc1   $f10, 0xC($s0)
/* 0D14 */ lw     $t9, GOT_text($gp)
/* 0D18 */ or     $a0, $s0, $zero
/* 0D1C */ swc1   $f10, 0x58($s1)
/* 0D20 */ lwc1   $f4, 0x10($s0)
/* 0D24 */ addiu  $t9, $t9, %lo(fish_updateJump)
/* 0D28 */ swc1   $f4, 0x5C($s1)
/* 0D2C */ lwc1   $f8, 0x14($s0)
/* 0D30 */ jalr   $t9
/* 0D34 */ swc1   $f8, 0x60($s1)
/* 0D38 */ b      .LE74
/* 0D3C */ lw     $gp, 0x28($sp)
.LD40:
/* 0D40 */ lw     $t9, GOT_text($gp)
/* 0D44 */ or     $a0, $s0, $zero
/* 0D48 */ addiu  $t9, $t9, %lo(fish_updateJump)
/* 0D4C */ jalr   $t9
/* 0D50 */ nop
/* 0D54 */ bnez   $v0, .LE74
/* 0D58 */ lw     $gp, 0x28($sp)
/* 0D5C */ lw     $t9, GOT_text($gp)
/* 0D60 */ or     $a0, $s0, $zero
/* 0D64 */ or     $a1, $zero, $zero
/* 0D68 */ addiu  $t9, $t9, %lo(fish_swim)
/* 0D6C */ jalr   $t9
/* 0D70 */ or     $a2, $zero, $zero
/* 0D74 */ b      .LE74
/* 0D78 */ lw     $gp, 0x28($sp)
.LD7C:
/* 0D7C */ lbu    $t5, 0x24($v1)
/* 0D80 */ lui    $at, 0x4F80
/* 0D84 */ or     $a0, $s0, $zero
/* 0D88 */ mtc1   $t5, $f6
/* 0D8C */ or     $a1, $zero, $zero
/* 0D90 */ bgez   $t5, .LDA4
/* 0D94 */ cvt.s.w $f12, $f6
/* 0D98 */ mtc1   $at, $f18
/* 0D9C */ nop
/* 0DA0 */ add.s  $f12, $f12, $f18
.LDA4:
/* 0DA4 */ lwc1   $f0, 0x4($s1)
/* 0DA8 */ c.le.s $f0, $f12
/* 0DAC */ nop
/* 0DB0 */ bc1fl  .LDF0
/* 0DB4 */ lwc1   $f10, 0xC($v1)
/* 0DB8 */ lwc1   $f2, 0x2C($s1)
/* 0DBC */ lwc1   $f10, 0xC($v1)
/* 0DC0 */ lw     $t9, GOT_text($gp)
/* 0DC4 */ or     $a0, $s0, $zero
/* 0DC8 */ sub.s  $f4, $f2, $f10
/* 0DCC */ addiu  $t9, $t9, %lo(fish_swimRandom)
/* 0DD0 */ mul.s  $f8, $f4, $f0
/* 0DD4 */ div.s  $f6, $f8, $f12
/* 0DD8 */ sub.s  $f18, $f2, $f6
/* 0DDC */ jalr   $t9
/* 0DE0 */ swc1   $f18, 0x10($s0)
/* 0DE4 */ b      .LE74
/* 0DE8 */ lw     $gp, 0x28($sp)
/* 0DEC */ lwc1   $f10, 0xC($v1)
.LDF0:
/* 0DF0 */ addiu  $t6, $zero, 0x2
/* 0DF4 */ lui    $at, 0x4F80
/* 0DF8 */ swc1   $f10, 0x10($s0)
/* 0DFC */ sb     $t6, 0x18($s1)
/* 0E00 */ lbu    $t7, 0x24($v1)
/* 0E04 */ lwc1   $f4, 0x4($s1)
/* 0E08 */ mtc1   $t7, $f8
/* 0E0C */ bgez   $t7, .LE20
/* 0E10 */ cvt.s.w $f6, $f8
/* 0E14 */ mtc1   $at, $f18
/* 0E18 */ nop
/* 0E1C */ add.s  $f6, $f6, $f18
.LE20:
/* 0E20 */ lw     $t9, GOT_text($gp)
/* 0E24 */ sub.s  $f10, $f4, $f6
/* 0E28 */ or     $a2, $zero, $zero
/* 0E2C */ addiu  $t9, $t9, %lo(fish_swim)
/* 0E30 */ jalr   $t9
/* 0E34 */ swc1   $f10, 0x4($s1)
/* 0E38 */ lw     $gp, 0x28($sp)
/* 0E3C */ mtc1   $zero, $f0
/* 0E40 */ or     $a0, $s0, $zero
/* 0E44 */ lw     $t9, GOT_objSetAnim($gp)
/* 0E48 */ mfc1   $a2, $f0
/* 0E4C */ or     $a1, $zero, $zero
/* 0E50 */ jalr   $t9
/* 0E54 */ or     $a3, $zero, $zero
/* 0E58 */ lw     $gp, 0x28($sp)
/* 0E5C */ or     $a0, $s0, $zero
/* 0E60 */ addiu  $a1, $zero, 0x1E
/* 0E64 */ lw     $t9, GOT_objSetBlendTime($gp)
/* 0E68 */ jalr   $t9
/* 0E6C */ nop
/* 0E70 */ lw     $gp, 0x28($sp)
.LE74:
/* 0E74 */ lw     $t9, GOT_objAdvanceAnim($gp)
/* 0E78 */ lw     $a2, GOT_D_8008C958($gp)
/* 0E7C */ or     $a0, $s0, $zero
/* 0E80 */ lw     $a1, 0x0($s1)
/* 0E84 */ or     $a3, $zero, $zero
/* 0E88 */ jalr   $t9
/* 0E8C */ lw     $a2, 0x0($a2)
/* 0E90 */ lw     $gp, 0x28($sp)
.LE94:
/* 0E94 */ lw     $ra, 0x2C($sp)
/* 0E98 */ lw     $s0, 0x20($sp)
/* 0E9C */ lw     $s1, 0x24($sp)
/* 0EA0 */ jr     $ra
/* 0EA4 */ addiu  $sp, $sp, 0x48

# export 2
glabel fish_update
/* 0EA8 */ sw     $a0, 0x0($sp)
/* 0EAC */ jr     $ra
/* 0EB0 */ nop

# export 3
glabel fish_print
/* 0EB4 */ lui    $gp, 0x0
/* 0EB8 */ ori    $gp, $gp, 0x0
/* 0EBC */ nop
/* 0EC0 */ addiu  $sp, $sp, -0x28
/* 0EC4 */ sw     $ra, 0x24($sp)
/* 0EC8 */ sw     $gp, 0x20($sp)
/* 0ECC */ lw     $v0, 0xB8($a0)
/* 0ED0 */ lb     $t7, 0x3F($sp)
/* 0ED4 */ lbu    $t6, 0x18($v0)
/* 0ED8 */ beql   $t6, $zero, .LF34
/* 0EDC */ lw     $ra, 0x24($sp)
/* 0EE0 */ beql   $t7, $zero, .LF34
/* 0EE4 */ lw     $ra, 0x24($sp)
/* 0EE8 */ lh     $t8, 0x0($a0)
/* 0EEC */ addiu  $at, $zero, -0x8000
/* 0EF0 */ addu   $t9, $t8, $at
/* 0EF4 */ sh     $t9, 0x0($a0)
/* 0EF8 */ lw     $t9, GOT_objDrawModel($gp)
/* 0EFC */ lui    $at, 0x3F80
/* 0F00 */ mtc1   $at, $f4
/* 0F04 */ lw     $t0, 0x38($sp)
/* 0F08 */ sw     $a0, 0x28($sp)
/* 0F0C */ swc1   $f4, 0x14($sp)
/* 0F10 */ jalr   $t9
/* 0F14 */ sw     $t0, 0x10($sp)
/* 0F18 */ lw     $a0, 0x28($sp)
/* 0F1C */ addiu  $at, $zero, -0x8000
/* 0F20 */ lw     $gp, 0x20($sp)
/* 0F24 */ lh     $t1, 0x0($a0)
/* 0F28 */ addu   $t2, $t1, $at
/* 0F2C */ sh     $t2, 0x0($a0)
/* 0F30 */ lw     $ra, 0x24($sp)
.LF34:
/* 0F34 */ addiu  $sp, $sp, 0x28
/* 0F38 */ jr     $ra
/* 0F3C */ nop

# export 4
glabel fish_free
/* 0F40 */ sw     $a0, 0x0($sp)
/* 0F44 */ sw     $a1, 0x4($sp)
/* 0F48 */ jr     $ra
/* 0F4C */ nop

# export 5
glabel fish_getModelFlags
/* 0F50 */ sw     $a0, 0x0($sp)
/* 0F54 */ or     $v0, $zero, $zero
/* 0F58 */ jr     $ra
/* 0F5C */ nop

# export 6
glabel fish_getStateSize
/* 0F60 */ sw     $a0, 0x0($sp)
/* 0F64 */ sw     $a1, 0x4($sp)
/* 0F68 */ addiu  $v0, $zero, 0x80
/* 0F6C */ jr     $ra
/* 0F70 */ nop

# is it at full speed with no wall in the way of its jump?
glabel fish_canJump
/* 0F74 */ lui    $gp, 0x0
/* 0F78 */ ori    $gp, $gp, 0x0
/* 0F7C */ nop
/* 0F80 */ addiu  $sp, $sp, -0x70
/* 0F84 */ sw     $s0, 0x2C($sp)
/* 0F88 */ or     $s0, $a0, $zero
/* 0F8C */ sw     $ra, 0x34($sp)
/* 0F90 */ sw     $gp, 0x30($sp)
/* 0F94 */ lw     $v0, 0xB8($s0)
/* 0F98 */ lwc1   $f4, 0x20($v0)
/* 0F9C */ lwc1   $f6, 0x28($v0)
/* 0FA0 */ c.eq.s $f4, $f6
/* 0FA4 */ nop
/* 0FA8 */ bc1tl  .LFBC
/* 0FAC */ lh     $t6, 0x0($s0)
/* 0FB0 */ b      .L10A8
/* 0FB4 */ or     $v0, $zero, $zero
/* 0FB8 */ lh     $t6, 0x0($s0)
.LFBC:
/* 0FBC */ sh     $zero, 0x66($sp)
/* 0FC0 */ sh     $zero, 0x68($sp)
/* 0FC4 */ sh     $t6, 0x64($sp)
/* 0FC8 */ lwc1   $f8, 0x38($v0)
/* 0FCC */ lui    $at, 0x4120
/* 0FD0 */ mtc1   $at, $f4
/* 0FD4 */ swc1   $f8, 0x4C($sp)
/* 0FD8 */ lwc1   $f16, 0x44($v0)
/* 0FDC */ lwc1   $f10, 0x38($v0)
/* 0FE0 */ mtc1   $zero, $f0
/* 0FE4 */ lw     $t9, GOT_vec3fRotate($gp)
/* 0FE8 */ add.s  $f18, $f10, $f16
/* 0FEC */ addiu  $a0, $sp, 0x64
/* 0FF0 */ addiu  $a1, $sp, 0x4C
/* 0FF4 */ swc1   $f0, 0x50($sp)
/* 0FF8 */ add.s  $f6, $f18, $f4
/* 0FFC */ swc1   $f0, 0x54($sp)
/* 1000 */ jalr   $t9
/* 1004 */ swc1   $f6, 0x4C($sp)
/* 1008 */ lwc1   $f8, 0x4C($sp)
/* 100C */ lwc1   $f10, 0xC($s0)
/* 1010 */ lwc1   $f18, 0x50($sp)
/* 1014 */ lw     $gp, 0x30($sp)
/* 1018 */ add.s  $f16, $f8, $f10
/* 101C */ lwc1   $f8, 0x54($sp)
/* 1020 */ addiu  $t9, $zero, 0xFF
/* 1024 */ lui    $a2, 0x3DCC
/* 1028 */ swc1   $f16, 0x4C($sp)
/* 102C */ lwc1   $f4, 0x10($s0)
/* 1030 */ addiu  $t7, $zero, 0x4
/* 1034 */ addiu  $t8, $zero, -0x1
/* 1038 */ add.s  $f6, $f18, $f4
/* 103C */ ori    $a2, $a2, 0xCCCD
/* 1040 */ addiu  $a0, $sp, 0x40
/* 1044 */ addiu  $a1, $sp, 0x4C
/* 1048 */ swc1   $f6, 0x50($sp)
/* 104C */ lwc1   $f10, 0x14($s0)
/* 1050 */ addiu  $a3, $zero, 0x1
/* 1054 */ add.s  $f16, $f8, $f10
/* 1058 */ swc1   $f16, 0x54($sp)
/* 105C */ lwc1   $f18, 0xC($s0)
/* 1060 */ swc1   $f18, 0x40($sp)
/* 1064 */ lwc1   $f4, 0x10($s0)
/* 1068 */ swc1   $f4, 0x44($sp)
/* 106C */ lwc1   $f6, 0x14($s0)
/* 1070 */ sw     $t9, 0x20($sp)
/* 1074 */ lw     $t9, GOT_hitLinesMove($gp)
/* 1078 */ sw     $zero, 0x24($sp)
/* 107C */ sw     $t8, 0x1C($sp)
/* 1080 */ sw     $t7, 0x18($sp)
/* 1084 */ sw     $s0, 0x14($sp)
/* 1088 */ sw     $zero, 0x10($sp)
/* 108C */ jalr   $t9
/* 1090 */ swc1   $f6, 0x48($sp)
/* 1094 */ beqz   $v0, .L10A4
/* 1098 */ lw     $gp, 0x30($sp)
/* 109C */ b      .L10A8
/* 10A0 */ or     $v0, $zero, $zero
.L10A4:
/* 10A4 */ addiu  $v0, $zero, 0x1
.L10A8:
/* 10A8 */ lw     $ra, 0x34($sp)
/* 10AC */ lw     $s0, 0x2C($sp)
/* 10B0 */ addiu  $sp, $sp, 0x70
/* 10B4 */ jr     $ra
/* 10B8 */ nop

# now and then a random turn or loss of speed
glabel fish_swimRandom
/* 10BC */ lui    $gp, 0x0
/* 10C0 */ ori    $gp, $gp, 0x0
/* 10C4 */ nop
/* 10C8 */ addiu  $sp, $sp, -0x30
/* 10CC */ sw     $ra, 0x1C($sp)
/* 10D0 */ sw     $gp, 0x18($sp)
/* 10D4 */ or     $a3, $a0, $zero
/* 10D8 */ lw     $v0, 0xB8($a3)
/* 10DC */ lbu    $t6, 0x19($v0)
/* 10E0 */ bnez   $t6, .L119C
/* 10E4 */ nop
/* 10E8 */ lw     $t9, GOT_mathRnd($gp)
/* 10EC */ or     $a0, $zero, $zero
/* 10F0 */ addiu  $a1, $zero, 0x63
/* 10F4 */ jalr   $t9
/* 10F8 */ sw     $a3, 0x30($sp)
/* 10FC */ bnez   $v0, .L115C
/* 1100 */ lw     $gp, 0x18($sp)
/* 1104 */ lw     $t9, GOT_mathRnd($gp)
/* 1108 */ addiu  $a0, $zero, -0x100
/* 110C */ addiu  $a1, $zero, 0x100
/* 1110 */ jalr   $t9
/* 1114 */ nop
/* 1118 */ lw     $gp, 0x18($sp)
/* 111C */ sw     $v0, 0x24($sp)
/* 1120 */ addiu  $a0, $zero, 0x1
/* 1124 */ lw     $t9, GOT_mathRnd($gp)
/* 1128 */ addiu  $a1, $zero, 0x64
/* 112C */ jalr   $t9
/* 1130 */ nop
/* 1134 */ lw     $gp, 0x18($sp)
/* 1138 */ lw     $a0, 0x30($sp)
/* 113C */ lh     $a1, 0x26($sp)
/* 1140 */ lw     $t9, GOT_text($gp)
/* 1144 */ andi   $a2, $v0, 0xFF
/* 1148 */ addiu  $t9, $t9, %lo(fish_swim)
/* 114C */ jalr   $t9
/* 1150 */ nop
/* 1154 */ b      .L11B8
/* 1158 */ lw     $gp, 0x18($sp)
.L115C:
/* 115C */ lw     $t9, GOT_mathRnd($gp)
/* 1160 */ addiu  $a0, $zero, -0x100
/* 1164 */ addiu  $a1, $zero, 0x100
/* 1168 */ jalr   $t9
/* 116C */ nop
/* 1170 */ lw     $gp, 0x18($sp)
/* 1174 */ sll    $a1, $v0, 16
/* 1178 */ sra    $t7, $a1, 16
/* 117C */ lw     $t9, GOT_text($gp)
/* 1180 */ or     $a1, $t7, $zero
/* 1184 */ lw     $a0, 0x30($sp)
/* 1188 */ addiu  $t9, $t9, %lo(fish_swim)
/* 118C */ jalr   $t9
/* 1190 */ or     $a2, $zero, $zero
/* 1194 */ b      .L11B8
/* 1198 */ lw     $gp, 0x18($sp)
.L119C:
/* 119C */ lw     $t9, GOT_text($gp)
/* 11A0 */ or     $a0, $a3, $zero
/* 11A4 */ or     $a1, $zero, $zero
/* 11A8 */ addiu  $t9, $t9, %lo(fish_swim)
/* 11AC */ jalr   $t9
/* 11B0 */ or     $a2, $zero, $zero
/* 11B4 */ lw     $gp, 0x18($sp)
.L11B8:
/* 11B8 */ lw     $ra, 0x1C($sp)
/* 11BC */ addiu  $sp, $sp, 0x30
/* 11C0 */ jr     $ra
/* 11C4 */ nop

# turns, brakes or speeds up, moves on and turns away at walls
glabel fish_swim
/* 11C8 */ lui    $gp, 0x0
/* 11CC */ ori    $gp, $gp, 0x0
/* 11D0 */ nop
/* 11D4 */ addiu  $sp, $sp, -0x68
/* 11D8 */ sw     $s0, 0x2C($sp)
/* 11DC */ sw     $a1, 0x6C($sp)
/* 11E0 */ sw     $a2, 0x70($sp)
/* 11E4 */ sll    $t6, $a1, 16
/* 11E8 */ andi   $t8, $a2, 0xFF
/* 11EC */ or     $a2, $t8, $zero
/* 11F0 */ sra    $a1, $t6, 16
/* 11F4 */ or     $s0, $a0, $zero
/* 11F8 */ sw     $ra, 0x34($sp)
/* 11FC */ sw     $gp, 0x30($sp)
/* 1200 */ lw     $t0, GOT_D_8008C958($gp)
/* 1204 */ mtc1   $a1, $f4
/* 1208 */ lw     $v1, 0xB8($s0)
/* 120C */ lwc1   $f8, 0x0($t0)
/* 1210 */ cvt.s.w $f6, $f4
/* 1214 */ lh     $t9, 0x1A($v1)
/* 1218 */ addiu  $a1, $sp, 0x50
/* 121C */ addiu  $a0, $sp, 0x5C
/* 1220 */ mtc1   $t9, $f16
/* 1224 */ mul.s  $f10, $f6, $f8
/* 1228 */ cvt.s.w $f18, $f16
/* 122C */ add.s  $f4, $f18, $f10
/* 1230 */ trunc.w.s $f6, $f4
/* 1234 */ mfc1   $t2, $f6
/* 1238 */ beqz   $a2, .L1298
/* 123C */ sh     $t2, 0x1A($v1)
/* 1240 */ mtc1   $a2, $f16
/* 1244 */ mtc1   $zero, $f12
/* 1248 */ lwc1   $f8, 0x20($v1)
/* 124C */ bgez   $a2, .L1264
/* 1250 */ cvt.s.w $f18, $f16
/* 1254 */ lui    $at, 0x4F80
/* 1258 */ mtc1   $at, $f10
/* 125C */ nop
/* 1260 */ add.s  $f18, $f18, $f10
.L1264:
/* 1264 */ mul.s  $f4, $f8, $f18
/* 1268 */ lui    $at, 0x42C8
/* 126C */ mtc1   $at, $f6
/* 1270 */ lwc1   $f10, 0x28($v1)
/* 1274 */ div.s  $f16, $f4, $f6
/* 1278 */ sub.s  $f8, $f10, $f16
/* 127C */ swc1   $f8, 0x28($v1)
/* 1280 */ lwc1   $f18, 0x28($v1)
/* 1284 */ c.lt.s $f18, $f12
/* 1288 */ nop
/* 128C */ bc1fl  .L129C
/* 1290 */ lh     $v0, 0x1A($v1)
/* 1294 */ swc1   $f12, 0x28($v1)
.L1298:
/* 1298 */ lh     $v0, 0x1A($v1)
.L129C:
/* 129C */ mtc1   $zero, $f12
/* 12A0 */ blez   $v0, .L13B0
/* 12A4 */ nop
/* 12A8 */ lwc1   $f4, 0x28($v1)
/* 12AC */ lui    $at, 0x40A0
/* 12B0 */ addiu  $t9, $zero, 0x100
/* 12B4 */ c.eq.s $f12, $f4
/* 12B8 */ nop
/* 12BC */ bc1fl  .L12F0
/* 12C0 */ lh     $t6, 0x1C($v1)
/* 12C4 */ lh     $t3, 0x1C($v1)
/* 12C8 */ lwc1   $f16, 0x0($t0)
/* 12CC */ mtc1   $t3, $f6
/* 12D0 */ nop
/* 12D4 */ cvt.s.w $f10, $f6
/* 12D8 */ add.s  $f8, $f10, $f16
/* 12DC */ trunc.w.s $f18, $f8
/* 12E0 */ mfc1   $t5, $f18
/* 12E4 */ b      .L1318
/* 12E8 */ sh     $t5, 0x1C($v1)
/* 12EC */ lh     $t6, 0x1C($v1)
.L12F0:
/* 12F0 */ mtc1   $at, $f4
/* 12F4 */ lwc1   $f6, 0x0($t0)
/* 12F8 */ mtc1   $t6, $f16
/* 12FC */ mul.s  $f10, $f4, $f6
/* 1300 */ cvt.s.w $f8, $f16
/* 1304 */ add.s  $f18, $f8, $f10
/* 1308 */ trunc.w.s $f4, $f18
/* 130C */ mfc1   $t8, $f4
/* 1310 */ nop
/* 1314 */ sh     $t8, 0x1C($v1)
.L1318:
/* 1318 */ lh     $v0, 0x1C($v1)
/* 131C */ slti   $at, $v0, 0x101
/* 1320 */ bnel   $at, $zero, .L1334
/* 1324 */ mtc1   $v0, $f6
/* 1328 */ sh     $t9, 0x1C($v1)
/* 132C */ lh     $v0, 0x1C($v1)
/* 1330 */ mtc1   $v0, $f6
.L1334:
/* 1334 */ lh     $t1, 0x0($s0)
/* 1338 */ lwc1   $f8, 0x0($t0)
/* 133C */ cvt.s.w $f16, $f6
/* 1340 */ mtc1   $t1, $f18
/* 1344 */ nop
/* 1348 */ cvt.s.w $f4, $f18
/* 134C */ mul.s  $f10, $f16, $f8
/* 1350 */ add.s  $f6, $f4, $f10
/* 1354 */ trunc.w.s $f16, $f6
/* 1358 */ mfc1   $t3, $f16
/* 135C */ nop
/* 1360 */ sh     $t3, 0x0($s0)
/* 1364 */ lh     $t4, 0x1C($v1)
/* 1368 */ lh     $t5, 0x1A($v1)
/* 136C */ lwc1   $f4, 0x0($t0)
/* 1370 */ mtc1   $t4, $f8
/* 1374 */ mtc1   $t5, $f6
/* 1378 */ cvt.s.w $f18, $f8
/* 137C */ cvt.s.w $f16, $f6
/* 1380 */ mul.s  $f10, $f18, $f4
/* 1384 */ sub.s  $f8, $f16, $f10
/* 1388 */ trunc.w.s $f18, $f8
/* 138C */ mfc1   $t7, $f18
/* 1390 */ nop
/* 1394 */ sh     $t7, 0x1A($v1)
/* 1398 */ lh     $t8, 0x1A($v1)
/* 139C */ bgtzl  $t8, .L14C0
/* 13A0 */ lui    $at, 0x4120
/* 13A4 */ sh     $zero, 0x1A($v1)
/* 13A8 */ b      .L14BC
/* 13AC */ sh     $zero, 0x1C($v1)
.L13B0:
/* 13B0 */ bgezl  $v0, .L14C0
/* 13B4 */ lui    $at, 0x4120
/* 13B8 */ lwc1   $f4, 0x28($v1)
/* 13BC */ lui    $at, 0x40A0
/* 13C0 */ addiu  $t6, $zero, -0x100
/* 13C4 */ c.eq.s $f12, $f4
/* 13C8 */ nop
/* 13CC */ bc1fl  .L1400
/* 13D0 */ lh     $t3, 0x1C($v1)
/* 13D4 */ lh     $t9, 0x1C($v1)
/* 13D8 */ lwc1   $f10, 0x0($t0)
/* 13DC */ mtc1   $t9, $f6
/* 13E0 */ nop
/* 13E4 */ cvt.s.w $f16, $f6
/* 13E8 */ sub.s  $f8, $f16, $f10
/* 13EC */ trunc.w.s $f18, $f8
/* 13F0 */ mfc1   $t2, $f18
/* 13F4 */ b      .L1428
/* 13F8 */ sh     $t2, 0x1C($v1)
/* 13FC */ lh     $t3, 0x1C($v1)
.L1400:
/* 1400 */ mtc1   $at, $f4
/* 1404 */ lwc1   $f6, 0x0($t0)
/* 1408 */ mtc1   $t3, $f10
/* 140C */ mul.s  $f16, $f4, $f6
/* 1410 */ cvt.s.w $f8, $f10
/* 1414 */ sub.s  $f18, $f8, $f16
/* 1418 */ trunc.w.s $f4, $f18
/* 141C */ mfc1   $t5, $f4
/* 1420 */ nop
/* 1424 */ sh     $t5, 0x1C($v1)
.L1428:
/* 1428 */ lh     $v0, 0x1C($v1)
/* 142C */ slti   $at, $v0, -0x100
/* 1430 */ beql   $at, $zero, .L1444
/* 1434 */ mtc1   $v0, $f6
/* 1438 */ sh     $t6, 0x1C($v1)
/* 143C */ lh     $v0, 0x1C($v1)
/* 1440 */ mtc1   $v0, $f6
.L1444:
/* 1444 */ lh     $t7, 0x0($s0)
/* 1448 */ lwc1   $f8, 0x0($t0)
/* 144C */ cvt.s.w $f10, $f6
/* 1450 */ mtc1   $t7, $f18
/* 1454 */ nop
/* 1458 */ cvt.s.w $f4, $f18
/* 145C */ mul.s  $f16, $f10, $f8
/* 1460 */ add.s  $f6, $f4, $f16
/* 1464 */ trunc.w.s $f10, $f6
/* 1468 */ mfc1   $t9, $f10
/* 146C */ nop
/* 1470 */ sh     $t9, 0x0($s0)
/* 1474 */ lh     $t1, 0x1C($v1)
/* 1478 */ lh     $t2, 0x1A($v1)
/* 147C */ lwc1   $f4, 0x0($t0)
/* 1480 */ mtc1   $t1, $f8
/* 1484 */ mtc1   $t2, $f6
/* 1488 */ cvt.s.w $f18, $f8
/* 148C */ cvt.s.w $f10, $f6
/* 1490 */ mul.s  $f16, $f18, $f4
/* 1494 */ sub.s  $f8, $f10, $f16
/* 1498 */ trunc.w.s $f18, $f8
/* 149C */ mfc1   $t4, $f18
/* 14A0 */ nop
/* 14A4 */ sh     $t4, 0x1A($v1)
/* 14A8 */ lh     $t5, 0x1A($v1)
/* 14AC */ bltzl  $t5, .L14C0
/* 14B0 */ lui    $at, 0x4120
/* 14B4 */ sh     $zero, 0x1A($v1)
/* 14B8 */ sh     $zero, 0x1C($v1)
.L14BC:
/* 14BC */ lui    $at, 0x4120
.L14C0:
/* 14C0 */ mtc1   $at, $f6
/* 14C4 */ lwc1   $f4, 0x0($t0)
/* 14C8 */ lh     $t6, 0x0($s0)
/* 14CC */ lw     $t9, GOT_vec3fRotate($gp)
/* 14D0 */ mul.s  $f10, $f4, $f6
/* 14D4 */ sh     $zero, 0x5E($sp)
/* 14D8 */ sh     $zero, 0x60($sp)
/* 14DC */ swc1   $f12, 0x54($sp)
/* 14E0 */ swc1   $f12, 0x58($sp)
/* 14E4 */ sw     $v1, 0x64($sp)
/* 14E8 */ sh     $t6, 0x5C($sp)
/* 14EC */ jalr   $t9
/* 14F0 */ swc1   $f10, 0x50($sp)
/* 14F4 */ lwc1   $f16, 0x50($sp)
/* 14F8 */ lwc1   $f8, 0xC($s0)
/* 14FC */ lwc1   $f4, 0x54($sp)
/* 1500 */ lw     $gp, 0x30($sp)
/* 1504 */ add.s  $f18, $f16, $f8
/* 1508 */ lwc1   $f16, 0x58($sp)
/* 150C */ addiu  $t9, $zero, 0xFF
/* 1510 */ addiu  $a0, $s0, 0xC
/* 1514 */ swc1   $f18, 0x50($sp)
/* 1518 */ lwc1   $f6, 0x10($s0)
/* 151C */ addiu  $t7, $zero, 0x4
/* 1520 */ addiu  $t8, $zero, -0x1
/* 1524 */ add.s  $f10, $f4, $f6
/* 1528 */ addiu  $a1, $sp, 0x50
/* 152C */ lui    $a2, 0x3F80
/* 1530 */ or     $a3, $zero, $zero
/* 1534 */ swc1   $f10, 0x54($sp)
/* 1538 */ lwc1   $f8, 0x14($s0)
/* 153C */ sw     $t9, 0x20($sp)
/* 1540 */ lw     $t9, GOT_hitLinesMove($gp)
/* 1544 */ add.s  $f18, $f16, $f8
/* 1548 */ sw     $a0, 0x38($sp)
/* 154C */ sw     $zero, 0x24($sp)
/* 1550 */ sw     $t8, 0x1C($sp)
/* 1554 */ swc1   $f18, 0x58($sp)
/* 1558 */ sw     $t7, 0x18($sp)
/* 155C */ sw     $s0, 0x14($sp)
/* 1560 */ jalr   $t9
/* 1564 */ sw     $zero, 0x10($sp)
/* 1568 */ lw     $gp, 0x30($sp)
/* 156C */ mtc1   $zero, $f12
/* 1570 */ lw     $v1, 0x64($sp)
/* 1574 */ beqz   $v0, .L160C
/* 1578 */ lw     $t0, GOT_D_8008C958($gp)
/* 157C */ lw     $at, GOT_ro($gp)
/* 1580 */ lh     $t1, 0x1C($v1)
/* 1584 */ lwc1   $f4, %lo(ro_34)($at)
/* 1588 */ lui    $at, 0x4400
/* 158C */ blez   $t1, .L15D0
/* 1590 */ swc1   $f4, 0x0($v1)
/* 1594 */ lh     $t2, 0x0($s0)
/* 1598 */ lui    $at, 0x4400
/* 159C */ mtc1   $at, $f10
/* 15A0 */ lwc1   $f6, 0x0($t0)
/* 15A4 */ mtc1   $t2, $f8
/* 15A8 */ addiu  $t5, $zero, 0x500
/* 15AC */ mul.s  $f16, $f6, $f10
/* 15B0 */ cvt.s.w $f18, $f8
/* 15B4 */ add.s  $f4, $f18, $f16
/* 15B8 */ trunc.w.s $f6, $f4
/* 15BC */ mfc1   $t4, $f6
/* 15C0 */ nop
/* 15C4 */ sh     $t4, 0x0($s0)
/* 15C8 */ b      .L1604
/* 15CC */ sh     $t5, 0x1A($v1)
.L15D0:
/* 15D0 */ lh     $t6, 0x0($s0)
/* 15D4 */ lwc1   $f10, 0x0($t0)
/* 15D8 */ mtc1   $at, $f8
/* 15DC */ mtc1   $t6, $f16
/* 15E0 */ addiu  $t9, $zero, -0x500
/* 15E4 */ mul.s  $f18, $f10, $f8
/* 15E8 */ cvt.s.w $f4, $f16
/* 15EC */ sub.s  $f6, $f4, $f18
/* 15F0 */ trunc.w.s $f10, $f6
/* 15F4 */ mfc1   $t8, $f10
/* 15F8 */ nop
/* 15FC */ sh     $t8, 0x0($s0)
/* 1600 */ sh     $t9, 0x1A($v1)
.L1604:
/* 1604 */ b      .L186C
/* 1608 */ swc1   $f12, 0x28($v1)
.L160C:
/* 160C */ lwc1   $f2, 0x20($v1)
/* 1610 */ lwc1   $f0, 0x28($v1)
/* 1614 */ c.eq.s $f2, $f0
/* 1618 */ nop
/* 161C */ bc1fl  .L1654
/* 1620 */ div.s  $f8, $f0, $f2
/* 1624 */ lw     $t9, GOT_objSetAnimProgress($gp)
/* 1628 */ mfc1   $a1, $f12
/* 162C */ or     $a0, $s0, $zero
/* 1630 */ jalr   $t9
/* 1634 */ sw     $v1, 0x64($sp)
/* 1638 */ lw     $gp, 0x30($sp)
/* 163C */ lw     $v1, 0x64($sp)
/* 1640 */ mtc1   $zero, $f12
/* 1644 */ lw     $t0, GOT_D_8008C958($gp)
/* 1648 */ b      .L1664
/* 164C */ swc1   $f12, 0x0($v1)
/* 1650 */ div.s  $f8, $f0, $f2
.L1654:
/* 1654 */ lw     $at, GOT_ro($gp)
/* 1658 */ lwc1   $f16, %lo(ro_38)($at)
/* 165C */ mul.s  $f4, $f8, $f16
/* 1660 */ swc1   $f4, 0x0($v1)
.L1664:
/* 1664 */ lui    $at, 0x41F0
/* 1668 */ mtc1   $at, $f6
/* 166C */ lwc1   $f18, 0x0($t0)
/* 1670 */ lui    $at, 0x40A0
/* 1674 */ mtc1   $at, $f8
/* 1678 */ mul.s  $f10, $f18, $f6
/* 167C */ lw     $t9, GOT_vec3fRotate($gp)
/* 1680 */ swc1   $f12, 0x48($sp)
/* 1684 */ swc1   $f12, 0x4C($sp)
/* 1688 */ addiu  $a0, $sp, 0x5C
/* 168C */ addiu  $a1, $sp, 0x44
/* 1690 */ sw     $v1, 0x64($sp)
/* 1694 */ mul.s  $f16, $f10, $f8
/* 1698 */ jalr   $t9
/* 169C */ swc1   $f16, 0x44($sp)
/* 16A0 */ lwc1   $f4, 0x44($sp)
/* 16A4 */ lwc1   $f18, 0xC($s0)
/* 16A8 */ lwc1   $f10, 0x48($sp)
/* 16AC */ lw     $gp, 0x30($sp)
/* 16B0 */ add.s  $f6, $f4, $f18
/* 16B4 */ lwc1   $f4, 0x4C($sp)
/* 16B8 */ lw     $v1, 0x64($sp)
/* 16BC */ lw     $t0, GOT_D_8008C958($gp)
/* 16C0 */ swc1   $f6, 0x44($sp)
/* 16C4 */ lwc1   $f8, 0x10($s0)
/* 16C8 */ mtc1   $zero, $f12
/* 16CC */ lw     $t9, GOT_vec3fRotate($gp)
/* 16D0 */ add.s  $f16, $f10, $f8
/* 16D4 */ lwc1   $f8, 0x0($t0)
/* 16D8 */ addiu  $a0, $sp, 0x5C
/* 16DC */ addiu  $a1, $sp, 0x50
/* 16E0 */ swc1   $f16, 0x48($sp)
/* 16E4 */ lwc1   $f18, 0x14($s0)
/* 16E8 */ add.s  $f6, $f4, $f18
/* 16EC */ swc1   $f6, 0x4C($sp)
/* 16F0 */ lwc1   $f10, 0x28($v1)
/* 16F4 */ swc1   $f12, 0x54($sp)
/* 16F8 */ swc1   $f12, 0x58($sp)
/* 16FC */ mul.s  $f16, $f10, $f8
/* 1700 */ jalr   $t9
/* 1704 */ swc1   $f16, 0x50($sp)
/* 1708 */ lwc1   $f4, 0xC($s0)
/* 170C */ lwc1   $f18, 0x50($sp)
/* 1710 */ lw     $gp, 0x30($sp)
/* 1714 */ lwc1   $f10, 0x10($s0)
/* 1718 */ add.s  $f6, $f4, $f18
/* 171C */ lwc1   $f4, 0x14($s0)
/* 1720 */ addiu  $t1, $zero, 0x4
/* 1724 */ addiu  $t2, $zero, -0x1
/* 1728 */ swc1   $f6, 0xC($s0)
/* 172C */ lwc1   $f8, 0x54($sp)
/* 1730 */ addiu  $t3, $zero, 0xFF
/* 1734 */ addiu  $a1, $sp, 0x44
/* 1738 */ add.s  $f16, $f10, $f8
/* 173C */ lui    $a2, 0x3F80
/* 1740 */ or     $a3, $zero, $zero
/* 1744 */ swc1   $f16, 0x10($s0)
/* 1748 */ lwc1   $f18, 0x58($sp)
/* 174C */ add.s  $f6, $f4, $f18
/* 1750 */ swc1   $f6, 0x14($s0)
/* 1754 */ lw     $t9, GOT_hitLinesMove($gp)
/* 1758 */ sw     $zero, 0x24($sp)
/* 175C */ sw     $t3, 0x20($sp)
/* 1760 */ sw     $t2, 0x1C($sp)
/* 1764 */ sw     $t1, 0x18($sp)
/* 1768 */ sw     $s0, 0x14($sp)
/* 176C */ sw     $zero, 0x10($sp)
/* 1770 */ jalr   $t9
/* 1774 */ lw     $a0, 0x38($sp)
/* 1778 */ lw     $gp, 0x30($sp)
/* 177C */ lw     $v1, 0x64($sp)
/* 1780 */ beqz   $v0, .L182C
/* 1784 */ lw     $t0, GOT_D_8008C958($gp)
/* 1788 */ lw     $t9, GOT_text($gp)
/* 178C */ or     $a0, $s0, $zero
/* 1790 */ addiu  $a1, $sp, 0x44
/* 1794 */ addiu  $t9, $t9, %lo(fish_avoidWall)
/* 1798 */ addiu  $a2, $sp, 0x5C
/* 179C */ jalr   $t9
/* 17A0 */ sw     $v1, 0x64($sp)
/* 17A4 */ lw     $v1, 0x64($sp)
/* 17A8 */ lw     $gp, 0x30($sp)
/* 17AC */ mtc1   $zero, $f12
/* 17B0 */ lwc1   $f0, 0x28($v1)
/* 17B4 */ lwc1   $f10, 0x24($v1)
/* 17B8 */ lui    $at, 0x4248
/* 17BC */ lw     $t0, GOT_D_8008C958($gp)
/* 17C0 */ c.lt.s $f0, $f10
/* 17C4 */ nop
/* 17C8 */ bc1fl  .L17F8
/* 17CC */ lwc1   $f8, 0x20($v1)
/* 17D0 */ lui    $at, 0x42C8
/* 17D4 */ mtc1   $at, $f16
/* 17D8 */ lwc1   $f8, 0x20($v1)
/* 17DC */ lwc1   $f18, 0x0($t0)
/* 17E0 */ div.s  $f4, $f8, $f16
/* 17E4 */ mul.s  $f6, $f4, $f18
/* 17E8 */ add.s  $f10, $f0, $f6
/* 17EC */ b      .L186C
/* 17F0 */ swc1   $f10, 0x28($v1)
/* 17F4 */ lwc1   $f8, 0x20($v1)
.L17F8:
/* 17F8 */ mtc1   $at, $f16
/* 17FC */ lwc1   $f18, 0x0($t0)
/* 1800 */ div.s  $f4, $f8, $f16
/* 1804 */ mul.s  $f6, $f4, $f18
/* 1808 */ sub.s  $f10, $f0, $f6
/* 180C */ swc1   $f10, 0x28($v1)
/* 1810 */ lwc1   $f8, 0x28($v1)
/* 1814 */ c.lt.s $f8, $f12
/* 1818 */ nop
/* 181C */ bc1fl  .L1870
/* 1820 */ lw     $ra, 0x34($sp)
/* 1824 */ b      .L186C
/* 1828 */ swc1   $f12, 0x28($v1)
.L182C:
/* 182C */ lui    $at, 0x42C8
/* 1830 */ mtc1   $at, $f16
/* 1834 */ lwc1   $f2, 0x20($v1)
/* 1838 */ sb     $zero, 0x19($v1)
/* 183C */ lwc1   $f18, 0x0($t0)
/* 1840 */ div.s  $f4, $f2, $f16
/* 1844 */ lwc1   $f10, 0x28($v1)
/* 1848 */ mul.s  $f6, $f4, $f18
/* 184C */ add.s  $f8, $f10, $f6
/* 1850 */ swc1   $f8, 0x28($v1)
/* 1854 */ lwc1   $f16, 0x28($v1)
/* 1858 */ c.lt.s $f2, $f16
/* 185C */ nop
/* 1860 */ bc1fl  .L1870
/* 1864 */ lw     $ra, 0x34($sp)
/* 1868 */ swc1   $f2, 0x28($v1)
.L186C:
/* 186C */ lw     $ra, 0x34($sp)
.L1870:
/* 1870 */ lw     $s0, 0x2C($sp)
/* 1874 */ addiu  $sp, $sp, 0x68
/* 1878 */ jr     $ra
/* 187C */ nop

# side to turn to, taken from the place of the wall ahead
glabel fish_avoidWall
/* 1880 */ lui    $gp, 0x0
/* 1884 */ ori    $gp, $gp, 0x0
/* 1888 */ nop
/* 188C */ addiu  $sp, $sp, -0x28
/* 1890 */ sw     $ra, 0x1C($sp)
/* 1894 */ sw     $gp, 0x18($sp)
/* 1898 */ or     $a3, $a0, $zero
/* 189C */ lw     $v0, 0xB8($a3)
/* 18A0 */ lbu    $t6, 0x19($v0)
/* 18A4 */ bnel   $t6, $zero, .L1948
/* 18A8 */ lh     $t2, 0x1A($v0)
/* 18AC */ lwc1   $f4, 0x0($a1)
/* 18B0 */ lwc1   $f6, 0xC($a3)
/* 18B4 */ lwc1   $f10, 0x4($a1)
/* 18B8 */ or     $a0, $a2, $zero
/* 18BC */ sub.s  $f8, $f4, $f6
/* 18C0 */ lwc1   $f4, 0x8($a1)
/* 18C4 */ swc1   $f8, 0x0($a1)
/* 18C8 */ lwc1   $f16, 0x10($a3)
/* 18CC */ sub.s  $f18, $f10, $f16
/* 18D0 */ swc1   $f18, 0x4($a1)
/* 18D4 */ lwc1   $f6, 0x14($a3)
/* 18D8 */ sub.s  $f8, $f4, $f6
/* 18DC */ swc1   $f8, 0x8($a1)
/* 18E0 */ lh     $t7, 0x0($a3)
/* 18E4 */ negu   $t8, $t7
/* 18E8 */ sh     $t8, 0x0($a2)
/* 18EC */ lw     $t9, GOT_vec3fRotate($gp)
/* 18F0 */ sw     $a1, 0x2C($sp)
/* 18F4 */ sw     $v0, 0x24($sp)
/* 18F8 */ jalr   $t9
/* 18FC */ nop
/* 1900 */ lw     $v0, 0x24($sp)
/* 1904 */ lw     $a1, 0x2C($sp)
/* 1908 */ lw     $gp, 0x18($sp)
/* 190C */ addiu  $t9, $zero, 0x1
/* 1910 */ sb     $t9, 0x19($v0)
/* 1914 */ mtc1   $zero, $f10
/* 1918 */ lwc1   $f16, 0x8($a1)
/* 191C */ addiu  $t0, $zero, -0x100
/* 1920 */ addiu  $t1, $zero, 0x100
/* 1924 */ c.lt.s $f10, $f16
/* 1928 */ nop
/* 192C */ bc1f   .L193C
/* 1930 */ nop
/* 1934 */ b      .L1964
/* 1938 */ sh     $t0, 0x1A($v0)
.L193C:
/* 193C */ b      .L1964
/* 1940 */ sh     $t1, 0x1A($v0)
/* 1944 */ lh     $t2, 0x1A($v0)
.L1948:
/* 1948 */ addiu  $t3, $zero, 0x100
/* 194C */ addiu  $t4, $zero, -0x100
/* 1950 */ blezl  $t2, .L1964
/* 1954 */ sh     $t4, 0x1A($v0)
/* 1958 */ b      .L1964
/* 195C */ sh     $t3, 0x1A($v0)
/* 1960 */ sh     $t4, 0x1A($v0)
.L1964:
/* 1964 */ addiu  $v0, $zero, 0x1
/* 1968 */ lw     $ra, 0x1C($sp)
/* 196C */ addiu  $sp, $sp, 0x28
/* 1970 */ jr     $ra
/* 1974 */ nop

# state 6: arc through the air, splash and rings where it leaves and enters the water
glabel fish_updateJump
/* 1978 */ lui    $gp, 0x0
/* 197C */ ori    $gp, $gp, 0x0
/* 1980 */ nop
/* 1984 */ addiu  $sp, $sp, -0x80
/* 1988 */ sw     $s1, 0x30($sp)
/* 198C */ or     $s1, $a0, $zero
/* 1990 */ sw     $ra, 0x3C($sp)
/* 1994 */ sw     $gp, 0x38($sp)
/* 1998 */ sw     $s2, 0x34($sp)
/* 199C */ sw     $s0, 0x2C($sp)
/* 19A0 */ sdc1   $f22, 0x20($sp)
/* 19A4 */ sdc1   $f20, 0x18($sp)
/* 19A8 */ lw     $s0, 0xB8($s1)
/* 19AC */ lw     $v0, 0x4C($s1)
/* 19B0 */ addiu  $t6, $zero, 0x1
/* 19B4 */ sw     $t6, 0x60($sp)
/* 19B8 */ lh     $t7, 0x0($s1)
/* 19BC */ sh     $zero, 0x66($sp)
/* 19C0 */ sh     $zero, 0x68($sp)
/* 19C4 */ sh     $t7, 0x64($sp)
/* 19C8 */ lwc1   $f0, 0x64($s0)
/* 19CC */ lwc1   $f2, 0x54($s0)
/* 19D0 */ c.lt.s $f2, $f0
/* 19D4 */ nop
/* 19D8 */ bc1fl  .L1B88
/* 19DC */ lwc1   $f0, 0x68($s0)
/* 19E0 */ lwc1   $f4, 0x4($s0)
/* 19E4 */ c.lt.s $f0, $f4
/* 19E8 */ nop
/* 19EC */ bc1f   .L1B7C
/* 19F0 */ nop
/* 19F4 */ mtc1   $zero, $f22
/* 19F8 */ nop
/* 19FC */ lwc1   $f6, 0x50($s0)
/* 1A00 */ lw     $t9, GOT_vec3fRotate($gp)
/* 1A04 */ swc1   $f22, 0x58($sp)
/* 1A08 */ mul.s  $f8, $f0, $f6
/* 1A0C */ swc1   $f22, 0x5C($sp)
/* 1A10 */ sw     $v0, 0x78($sp)
/* 1A14 */ addiu  $a0, $sp, 0x64
/* 1A18 */ addiu  $a1, $sp, 0x54
/* 1A1C */ jalr   $t9
/* 1A20 */ swc1   $f8, 0x54($sp)
/* 1A24 */ lwc1   $f10, 0x54($sp)
/* 1A28 */ lwc1   $f16, 0x58($s0)
/* 1A2C */ lw     $v0, 0x78($sp)
/* 1A30 */ lw     $gp, 0x38($sp)
/* 1A34 */ add.s  $f18, $f10, $f16
/* 1A38 */ lui    $at, 0x4F80
/* 1A3C */ lw     $s2, GOT_gDLL_waterfx($gp)
/* 1A40 */ swc1   $f18, 0x54($sp)
/* 1A44 */ lbu    $t8, 0x28($v0)
/* 1A48 */ mtc1   $t8, $f4
/* 1A4C */ bgez   $t8, .L1A60
/* 1A50 */ cvt.s.w $f6, $f4
/* 1A54 */ mtc1   $at, $f8
/* 1A58 */ nop
/* 1A5C */ add.s  $f6, $f6, $f8
.L1A60:
/* 1A60 */ lwc1   $f10, 0x2C($s0)
/* 1A64 */ lwc1   $f4, 0x5C($sp)
/* 1A68 */ lw     $t9, 0x0($s2)
/* 1A6C */ add.s  $f14, $f6, $f10
/* 1A70 */ mfc1   $a3, $f22
/* 1A74 */ mov.s  $f12, $f18
/* 1A78 */ swc1   $f14, 0x58($sp)
/* 1A7C */ lwc1   $f8, 0x60($s0)
/* 1A80 */ add.s  $f6, $f4, $f8
/* 1A84 */ swc1   $f6, 0x5C($sp)
/* 1A88 */ lw     $t0, 0x0($t9)
/* 1A8C */ mfc1   $a2, $f6
/* 1A90 */ lw     $t9, 0x10($t0)  # gDLL_waterfx[3]
/* 1A94 */ jalr   $t9
/* 1A98 */ nop
/* 1A9C */ lw     $t1, 0x0($s2)
/* 1AA0 */ lui    $at, 0x40A0
/* 1AA4 */ mtc1   $at, $f20
/* 1AA8 */ lw     $t2, 0x0($t1)
/* 1AAC */ lwc1   $f10, 0x54($sp)
/* 1AB0 */ mfc1   $a3, $f22
/* 1AB4 */ lw     $t9, 0x10($t2)  # gDLL_waterfx[3]
/* 1AB8 */ lw     $gp, 0x38($sp)
/* 1ABC */ lwc1   $f14, 0x58($sp)
/* 1AC0 */ lw     $a2, 0x5C($sp)
/* 1AC4 */ jalr   $t9
/* 1AC8 */ add.s  $f12, $f10, $f20
/* 1ACC */ lw     $t4, 0x0($s2)
/* 1AD0 */ lh     $a3, 0x0($s1)
/* 1AD4 */ lwc1   $f8, 0x5C($sp)
/* 1AD8 */ addiu  $t3, $zero, 0x4
/* 1ADC */ sw     $t3, 0x14($sp)
/* 1AE0 */ swc1   $f22, 0x10($sp)
/* 1AE4 */ lw     $t5, 0x0($t4)
/* 1AE8 */ sub.s  $f18, $f8, $f20
/* 1AEC */ lwc1   $f4, 0x54($sp)
/* 1AF0 */ lw     $t9, 0x14($t5)  # gDLL_waterfx[4]
/* 1AF4 */ lw     $gp, 0x38($sp)
/* 1AF8 */ mfc1   $a2, $f18
/* 1AFC */ lwc1   $f14, 0x58($sp)
/* 1B00 */ jalr   $t9
/* 1B04 */ sub.s  $f12, $f4, $f20
/* 1B08 */ lw     $t7, 0x0($s2)
/* 1B0C */ lh     $a3, 0x0($s1)
/* 1B10 */ addiu  $t6, $zero, 0x3
/* 1B14 */ sw     $t6, 0x14($sp)
/* 1B18 */ swc1   $f22, 0x10($sp)
/* 1B1C */ lw     $t8, 0x0($t7)
/* 1B20 */ lwc1   $f16, 0x54($sp)
/* 1B24 */ lw     $gp, 0x38($sp)
/* 1B28 */ lw     $t9, 0x14($t8)  # gDLL_waterfx[4]
/* 1B2C */ lwc1   $f14, 0x58($sp)
/* 1B30 */ lw     $a2, 0x5C($sp)
/* 1B34 */ jalr   $t9
/* 1B38 */ sub.s  $f12, $f16, $f20
/* 1B3C */ lw     $t1, 0x0($s2)
/* 1B40 */ lh     $a3, 0x0($s1)
/* 1B44 */ lwc1   $f10, 0x5C($sp)
/* 1B48 */ addiu  $t0, $zero, 0x4
/* 1B4C */ sw     $t0, 0x14($sp)
/* 1B50 */ swc1   $f22, 0x10($sp)
/* 1B54 */ lw     $t2, 0x0($t1)
/* 1B58 */ add.s  $f4, $f10, $f20
/* 1B5C */ lwc1   $f6, 0x54($sp)
/* 1B60 */ lw     $t9, 0x14($t2)  # gDLL_waterfx[4]
/* 1B64 */ lw     $gp, 0x38($sp)
/* 1B68 */ mfc1   $a2, $f4
/* 1B6C */ lwc1   $f14, 0x58($sp)
/* 1B70 */ jalr   $t9
/* 1B74 */ sub.s  $f12, $f6, $f20
/* 1B78 */ lw     $gp, 0x38($sp)
.L1B7C:
/* 1B7C */ b      .L1D38
/* 1B80 */ lwc1   $f0, 0x4($s0)
/* 1B84 */ lwc1   $f0, 0x68($s0)
.L1B88:
/* 1B88 */ c.lt.s $f2, $f0
/* 1B8C */ nop
/* 1B90 */ bc1fl  .L1D38
/* 1B94 */ lwc1   $f0, 0x4($s0)
/* 1B98 */ lwc1   $f8, 0x4($s0)
/* 1B9C */ c.lt.s $f0, $f8
/* 1BA0 */ nop
/* 1BA4 */ bc1fl  .L1D38
/* 1BA8 */ lwc1   $f0, 0x4($s0)
/* 1BAC */ mtc1   $zero, $f22
/* 1BB0 */ nop
/* 1BB4 */ lwc1   $f18, 0x50($s0)
/* 1BB8 */ lw     $t9, GOT_vec3fRotate($gp)
/* 1BBC */ swc1   $f22, 0x4C($sp)
/* 1BC0 */ mul.s  $f16, $f0, $f18
/* 1BC4 */ swc1   $f22, 0x50($sp)
/* 1BC8 */ sw     $v0, 0x78($sp)
/* 1BCC */ addiu  $a0, $sp, 0x64
/* 1BD0 */ addiu  $a1, $sp, 0x48
/* 1BD4 */ jalr   $t9
/* 1BD8 */ swc1   $f16, 0x48($sp)
/* 1BDC */ lwc1   $f6, 0x48($sp)
/* 1BE0 */ lwc1   $f10, 0x58($s0)
/* 1BE4 */ lw     $v0, 0x78($sp)
/* 1BE8 */ lw     $gp, 0x38($sp)
/* 1BEC */ add.s  $f4, $f6, $f10
/* 1BF0 */ lui    $at, 0x4F80
/* 1BF4 */ lw     $s2, GOT_gDLL_waterfx($gp)
/* 1BF8 */ swc1   $f4, 0x48($sp)
/* 1BFC */ lbu    $t3, 0x28($v0)
/* 1C00 */ mtc1   $t3, $f8
/* 1C04 */ bgez   $t3, .L1C18
/* 1C08 */ cvt.s.w $f18, $f8
/* 1C0C */ mtc1   $at, $f16
/* 1C10 */ nop
/* 1C14 */ add.s  $f18, $f18, $f16
.L1C18:
/* 1C18 */ lwc1   $f6, 0x2C($s0)
/* 1C1C */ lwc1   $f8, 0x50($sp)
/* 1C20 */ lw     $t4, 0x0($s2)
/* 1C24 */ add.s  $f14, $f18, $f6
/* 1C28 */ mfc1   $a3, $f22
/* 1C2C */ mov.s  $f12, $f4
/* 1C30 */ swc1   $f14, 0x4C($sp)
/* 1C34 */ lwc1   $f16, 0x60($s0)
/* 1C38 */ add.s  $f18, $f8, $f16
/* 1C3C */ swc1   $f18, 0x50($sp)
/* 1C40 */ lw     $t5, 0x0($t4)
/* 1C44 */ mfc1   $a2, $f18
/* 1C48 */ lw     $t9, 0x10($t5)  # gDLL_waterfx[3]
/* 1C4C */ jalr   $t9
/* 1C50 */ nop
/* 1C54 */ lw     $t6, 0x0($s2)
/* 1C58 */ lui    $at, 0x40A0
/* 1C5C */ mtc1   $at, $f20
/* 1C60 */ lw     $t7, 0x0($t6)
/* 1C64 */ lwc1   $f6, 0x48($sp)
/* 1C68 */ mfc1   $a3, $f22
/* 1C6C */ lw     $t9, 0x10($t7)  # gDLL_waterfx[3]
/* 1C70 */ lw     $gp, 0x38($sp)
/* 1C74 */ lwc1   $f14, 0x4C($sp)
/* 1C78 */ lw     $a2, 0x50($sp)
/* 1C7C */ jalr   $t9
/* 1C80 */ sub.s  $f12, $f6, $f20
/* 1C84 */ lw     $t0, 0x0($s2)
/* 1C88 */ lh     $a3, 0x0($s1)
/* 1C8C */ lwc1   $f16, 0x50($sp)
/* 1C90 */ addiu  $t8, $zero, 0x4
/* 1C94 */ sw     $t8, 0x14($sp)
/* 1C98 */ swc1   $f22, 0x10($sp)
/* 1C9C */ lw     $t1, 0x0($t0)
/* 1CA0 */ sub.s  $f4, $f16, $f20
/* 1CA4 */ lwc1   $f8, 0x48($sp)
/* 1CA8 */ lw     $t9, 0x14($t1)  # gDLL_waterfx[4]
/* 1CAC */ lw     $gp, 0x38($sp)
/* 1CB0 */ mfc1   $a2, $f4
/* 1CB4 */ lwc1   $f14, 0x4C($sp)
/* 1CB8 */ jalr   $t9
/* 1CBC */ add.s  $f12, $f8, $f20
/* 1CC0 */ lw     $t3, 0x0($s2)
/* 1CC4 */ lh     $a3, 0x0($s1)
/* 1CC8 */ addiu  $t2, $zero, 0x3
/* 1CCC */ sw     $t2, 0x14($sp)
/* 1CD0 */ swc1   $f22, 0x10($sp)
/* 1CD4 */ lw     $t4, 0x0($t3)
/* 1CD8 */ lwc1   $f10, 0x48($sp)
/* 1CDC */ lw     $gp, 0x38($sp)
/* 1CE0 */ lw     $t9, 0x14($t4)  # gDLL_waterfx[4]
/* 1CE4 */ lwc1   $f14, 0x4C($sp)
/* 1CE8 */ lw     $a2, 0x50($sp)
/* 1CEC */ jalr   $t9
/* 1CF0 */ add.s  $f12, $f10, $f20
/* 1CF4 */ lw     $t6, 0x0($s2)
/* 1CF8 */ lh     $a3, 0x0($s1)
/* 1CFC */ lwc1   $f6, 0x50($sp)
/* 1D00 */ addiu  $t5, $zero, 0x4
/* 1D04 */ sw     $t5, 0x14($sp)
/* 1D08 */ swc1   $f22, 0x10($sp)
/* 1D0C */ lw     $t7, 0x0($t6)
/* 1D10 */ add.s  $f8, $f6, $f20
/* 1D14 */ lwc1   $f18, 0x48($sp)
/* 1D18 */ lw     $t9, 0x14($t7)  # gDLL_waterfx[4]
/* 1D1C */ lw     $gp, 0x38($sp)
/* 1D20 */ mfc1   $a2, $f8
/* 1D24 */ lwc1   $f14, 0x4C($sp)
/* 1D28 */ jalr   $t9
/* 1D2C */ add.s  $f12, $f18, $f20
/* 1D30 */ lw     $gp, 0x38($sp)
/* 1D34 */ lwc1   $f0, 0x4($s0)
.L1D38:
/* 1D38 */ lwc1   $f16, 0x48($s0)
/* 1D3C */ mtc1   $zero, $f22
/* 1D40 */ c.lt.s $f16, $f0
/* 1D44 */ nop
/* 1D48 */ bc1fl  .L1DC0
/* 1D4C */ lwc1   $f8, 0x50($s0)
/* 1D50 */ lwc1   $f4, 0x44($s0)
/* 1D54 */ swc1   $f22, 0x70($sp)
/* 1D58 */ swc1   $f22, 0x74($sp)
/* 1D5C */ swc1   $f4, 0x6C($sp)
/* 1D60 */ sh     $zero, 0x4($s1)
/* 1D64 */ lwc1   $f10, 0x4($s0)
/* 1D68 */ lwc1   $f18, 0x48($s0)
/* 1D6C */ addiu  $t8, $zero, 0x7
/* 1D70 */ sb     $t8, 0x18($s0)
/* 1D74 */ sub.s  $f6, $f10, $f18
/* 1D78 */ mfc1   $a2, $f22
/* 1D7C */ or     $a0, $s1, $zero
/* 1D80 */ addiu  $a1, $zero, 0x3
/* 1D84 */ swc1   $f6, 0x4($s0)
/* 1D88 */ lw     $t9, GOT_objSetAnim($gp)
/* 1D8C */ or     $a3, $zero, $zero
/* 1D90 */ jalr   $t9
/* 1D94 */ nop
/* 1D98 */ lw     $gp, 0x38($sp)
/* 1D9C */ or     $a0, $s1, $zero
/* 1DA0 */ addiu  $a1, $zero, 0x1E
/* 1DA4 */ lw     $t9, GOT_objSetBlendTime($gp)
/* 1DA8 */ jalr   $t9
/* 1DAC */ nop
/* 1DB0 */ lw     $gp, 0x38($sp)
/* 1DB4 */ b      .L1E88
/* 1DB8 */ sw     $zero, 0x60($sp)
/* 1DBC */ lwc1   $f8, 0x50($s0)
.L1DC0:
/* 1DC0 */ lw     $at, GOT_ro($gp)
/* 1DC4 */ mul.s  $f16, $f0, $f8
/* 1DC8 */ lwc1   $f18, %lo(ro_3C)($at)
/* 1DCC */ lui    $at, 0x3F00
/* 1DD0 */ swc1   $f16, 0x6C($sp)
/* 1DD4 */ lwc1   $f0, 0x4($s0)
/* 1DD8 */ lwc1   $f4, 0x4C($s0)
/* 1DDC */ swc1   $f22, 0x74($sp)
/* 1DE0 */ mul.s  $f10, $f4, $f0
/* 1DE4 */ nop
/* 1DE8 */ mul.s  $f6, $f18, $f0
/* 1DEC */ nop
/* 1DF0 */ mul.s  $f8, $f6, $f0
/* 1DF4 */ mtc1   $at, $f6
/* 1DF8 */ add.s  $f16, $f10, $f8
/* 1DFC */ swc1   $f16, 0x70($sp)
/* 1E00 */ lwc1   $f18, 0x48($s0)
/* 1E04 */ lwc1   $f4, 0x4($s0)
/* 1E08 */ mul.s  $f10, $f18, $f6
/* 1E0C */ c.lt.s $f4, $f10
/* 1E10 */ lwc1   $f4, 0x70($sp)
/* 1E14 */ bc1f   .L1E50
/* 1E18 */ nop
/* 1E1C */ lwc1   $f8, 0x70($s0)
/* 1E20 */ lwc1   $f4, 0x78($s0)
/* 1E24 */ mul.s  $f18, $f8, $f16
/* 1E28 */ nop
/* 1E2C */ mul.s  $f6, $f18, $f16
/* 1E30 */ nop
/* 1E34 */ mul.s  $f10, $f16, $f4
/* 1E38 */ add.s  $f8, $f10, $f6
/* 1E3C */ neg.s  $f18, $f8
/* 1E40 */ trunc.w.s $f16, $f18
/* 1E44 */ mfc1   $t1, $f16
/* 1E48 */ b      .L1E80
/* 1E4C */ sh     $t1, 0x4($s1)
.L1E50:
/* 1E50 */ lwc1   $f10, 0x78($s0)
/* 1E54 */ lwc1   $f8, 0x70($s0)
/* 1E58 */ mul.s  $f6, $f4, $f10
/* 1E5C */ nop
/* 1E60 */ mul.s  $f18, $f8, $f4
/* 1E64 */ nop
/* 1E68 */ mul.s  $f16, $f18, $f4
/* 1E6C */ add.s  $f10, $f6, $f16
/* 1E70 */ trunc.w.s $f8, $f10
/* 1E74 */ mfc1   $t3, $f8
/* 1E78 */ nop
/* 1E7C */ sh     $t3, 0x4($s1)
.L1E80:
/* 1E80 */ lwc1   $f18, 0x4($s0)
/* 1E84 */ swc1   $f18, 0x54($s0)
.L1E88:
/* 1E88 */ lw     $t9, GOT_vec3fRotate($gp)
/* 1E8C */ addiu  $a0, $sp, 0x64
/* 1E90 */ addiu  $a1, $sp, 0x6C
/* 1E94 */ jalr   $t9
/* 1E98 */ nop
/* 1E9C */ lwc1   $f4, 0x6C($sp)
/* 1EA0 */ lwc1   $f6, 0x58($s0)
/* 1EA4 */ lw     $gp, 0x38($sp)
/* 1EA8 */ add.s  $f16, $f4, $f6
/* 1EAC */ swc1   $f16, 0xC($s1)
/* 1EB0 */ lwc1   $f8, 0x5C($s0)
/* 1EB4 */ lwc1   $f10, 0x70($sp)
/* 1EB8 */ add.s  $f18, $f10, $f8
/* 1EBC */ swc1   $f18, 0x10($s1)
/* 1EC0 */ lwc1   $f6, 0x60($s0)
/* 1EC4 */ lwc1   $f4, 0x74($sp)
/* 1EC8 */ add.s  $f16, $f4, $f6
/* 1ECC */ swc1   $f16, 0x14($s1)
/* 1ED0 */ lw     $v0, 0x60($sp)
/* 1ED4 */ lw     $ra, 0x3C($sp)
/* 1ED8 */ ldc1   $f20, 0x18($sp)
/* 1EDC */ ldc1   $f22, 0x20($sp)
/* 1EE0 */ lw     $s0, 0x2C($sp)
/* 1EE4 */ lw     $s1, 0x30($sp)
/* 1EE8 */ lw     $s2, 0x34($sp)
/* 1EEC */ jr     $ra
/* 1EF0 */ addiu  $sp, $sp, 0x80

# state 5: dips down and comes up as run-up for the jump
glabel fish_updateDive
/* 1EF4 */ lui    $gp, 0x0
/* 1EF8 */ ori    $gp, $gp, 0x0
/* 1EFC */ nop
/* 1F00 */ addiu  $sp, $sp, -0x48
/* 1F04 */ sw     $s0, 0x14($sp)
/* 1F08 */ or     $s0, $a0, $zero
/* 1F0C */ sw     $ra, 0x1C($sp)
/* 1F10 */ sw     $gp, 0x18($sp)
/* 1F14 */ lw     $v0, 0x4C($s0)
/* 1F18 */ lw     $v1, 0xB8($s0)
/* 1F1C */ lh     $t6, 0x0($s0)
/* 1F20 */ sh     $zero, 0x2E($sp)
/* 1F24 */ sh     $zero, 0x30($sp)
/* 1F28 */ sh     $t6, 0x2C($sp)
/* 1F2C */ lbu    $t7, 0x23($v0)
/* 1F30 */ addiu  $a2, $zero, 0x1
/* 1F34 */ lui    $at, 0x4F80
/* 1F38 */ mtc1   $t7, $f4
/* 1F3C */ lwc1   $f0, 0x4($v1)
/* 1F40 */ bgez   $t7, .L1F54
/* 1F44 */ cvt.s.w $f6, $f4
/* 1F48 */ mtc1   $at, $f8
/* 1F4C */ nop
/* 1F50 */ add.s  $f6, $f6, $f8
.L1F54:
/* 1F54 */ c.lt.s $f6, $f0
/* 1F58 */ or     $a0, $s0, $zero
/* 1F5C */ or     $a1, $zero, $zero
/* 1F60 */ bc1fl  .L2008
/* 1F64 */ lwc1   $f10, 0x34($v1)
/* 1F68 */ mtc1   $zero, $f2
/* 1F6C */ lwc1   $f10, 0x38($v1)
/* 1F70 */ or     $a3, $zero, $zero
/* 1F74 */ swc1   $f2, 0x38($sp)
/* 1F78 */ swc1   $f10, 0x34($sp)
/* 1F7C */ swc1   $f2, 0x3C($sp)
/* 1F80 */ sh     $zero, 0x4($s0)
/* 1F84 */ lw     $t9, GOT_objSetAnim($gp)
/* 1F88 */ mfc1   $a2, $f2
/* 1F8C */ sw     $v1, 0x44($sp)
/* 1F90 */ jalr   $t9
/* 1F94 */ sw     $v0, 0x40($sp)
/* 1F98 */ lw     $gp, 0x18($sp)
/* 1F9C */ or     $a0, $s0, $zero
/* 1FA0 */ addiu  $a1, $zero, 0x1E
/* 1FA4 */ lw     $t9, GOT_objSetBlendTime($gp)
/* 1FA8 */ jalr   $t9
/* 1FAC */ nop
/* 1FB0 */ lw     $v1, 0x44($sp)
/* 1FB4 */ mtc1   $zero, $f2
/* 1FB8 */ lw     $v0, 0x40($sp)
/* 1FBC */ lw     $gp, 0x18($sp)
/* 1FC0 */ swc1   $f2, 0x0($v1)
/* 1FC4 */ lbu    $t8, 0x23($v0)
/* 1FC8 */ addiu  $t9, $zero, 0x6
/* 1FCC */ or     $a2, $zero, $zero
/* 1FD0 */ mtc1   $t8, $f18
/* 1FD4 */ lwc1   $f16, 0x4($v1)
/* 1FD8 */ bgez   $t8, .L1FF0
/* 1FDC */ cvt.s.w $f4, $f18
/* 1FE0 */ lui    $at, 0x4F80
/* 1FE4 */ mtc1   $at, $f8
/* 1FE8 */ nop
/* 1FEC */ add.s  $f4, $f4, $f8
.L1FF0:
/* 1FF0 */ sub.s  $f6, $f16, $f4
/* 1FF4 */ sb     $t9, 0x18($v1)
/* 1FF8 */ swc1   $f2, 0x54($v1)
/* 1FFC */ b      .L20EC
/* 2000 */ swc1   $f6, 0x4($v1)
/* 2004 */ lwc1   $f10, 0x34($v1)
.L2008:
/* 2008 */ lwc1   $f16, 0x20($v1)
/* 200C */ mtc1   $zero, $f2
/* 2010 */ mul.s  $f18, $f10, $f0
/* 2014 */ lui    $at, 0x3F00
/* 2018 */ mul.s  $f8, $f18, $f0
/* 201C */ nop
/* 2020 */ mul.s  $f4, $f16, $f0
/* 2024 */ add.s  $f6, $f8, $f4
/* 2028 */ swc1   $f6, 0x34($sp)
/* 202C */ lwc1   $f10, 0x40($v1)
/* 2030 */ lwc1   $f8, 0x3C($v1)
/* 2034 */ swc1   $f2, 0x3C($sp)
/* 2038 */ mul.s  $f18, $f10, $f6
/* 203C */ nop
/* 2040 */ mul.s  $f16, $f6, $f18
/* 2044 */ nop
/* 2048 */ mul.s  $f4, $f8, $f6
/* 204C */ mtc1   $at, $f8
/* 2050 */ add.s  $f10, $f16, $f4
/* 2054 */ swc1   $f10, 0x38($sp)
/* 2058 */ lwc1   $f18, 0x38($v1)
/* 205C */ mul.s  $f16, $f18, $f8
/* 2060 */ c.lt.s $f6, $f16
/* 2064 */ nop
/* 2068 */ bc1f   .L20A0
/* 206C */ nop
/* 2070 */ lwc1   $f4, 0x6C($v1)
/* 2074 */ lwc1   $f6, 0x74($v1)
/* 2078 */ mul.s  $f18, $f4, $f10
/* 207C */ nop
/* 2080 */ mul.s  $f8, $f18, $f10
/* 2084 */ nop
/* 2088 */ mul.s  $f16, $f10, $f6
/* 208C */ add.s  $f4, $f16, $f8
/* 2090 */ trunc.w.s $f18, $f4
/* 2094 */ mfc1   $t1, $f18
/* 2098 */ b      .L20D8
/* 209C */ sh     $t1, 0x4($s0)
.L20A0:
/* 20A0 */ lwc1   $f10, 0x38($sp)
/* 20A4 */ lwc1   $f6, 0x74($v1)
/* 20A8 */ lwc1   $f8, 0x6C($v1)
/* 20AC */ mul.s  $f16, $f10, $f6
/* 20B0 */ nop
/* 20B4 */ mul.s  $f4, $f8, $f10
/* 20B8 */ nop
/* 20BC */ mul.s  $f18, $f4, $f10
/* 20C0 */ add.s  $f6, $f16, $f18
/* 20C4 */ neg.s  $f8, $f6
/* 20C8 */ trunc.w.s $f4, $f8
/* 20CC */ mfc1   $t3, $f4
/* 20D0 */ nop
/* 20D4 */ sh     $t3, 0x4($s0)
.L20D8:
/* 20D8 */ lwc1   $f10, 0x4($v1)
/* 20DC */ lw     $at, GOT_ro($gp)
/* 20E0 */ swc1   $f10, 0x54($v1)
/* 20E4 */ lwc1   $f16, %lo(ro_40)($at)
/* 20E8 */ swc1   $f16, 0x0($v1)
.L20EC:
/* 20EC */ lw     $t9, GOT_vec3fRotate($gp)
/* 20F0 */ addiu  $a0, $sp, 0x2C
/* 20F4 */ addiu  $a1, $sp, 0x34
/* 20F8 */ sw     $v1, 0x44($sp)
/* 20FC */ jalr   $t9
/* 2100 */ sw     $a2, 0x28($sp)
/* 2104 */ lw     $v1, 0x44($sp)
/* 2108 */ lwc1   $f18, 0x34($sp)
/* 210C */ lw     $gp, 0x18($sp)
/* 2110 */ lwc1   $f6, 0x58($v1)
/* 2114 */ lw     $v0, 0x28($sp)
/* 2118 */ add.s  $f8, $f18, $f6
/* 211C */ swc1   $f8, 0xC($s0)
/* 2120 */ lwc1   $f10, 0x38($sp)
/* 2124 */ lwc1   $f4, 0x5C($v1)
/* 2128 */ sub.s  $f16, $f4, $f10
/* 212C */ swc1   $f16, 0x10($s0)
/* 2130 */ lwc1   $f18, 0x3C($sp)
/* 2134 */ lwc1   $f6, 0x60($v1)
/* 2138 */ add.s  $f8, $f18, $f6
/* 213C */ swc1   $f8, 0x14($s0)
/* 2140 */ lw     $ra, 0x1C($sp)
/* 2144 */ lw     $s0, 0x14($sp)
/* 2148 */ jr     $ra
/* 214C */ addiu  $sp, $sp, 0x48

# hit by the net: gives a fish (or sets bit 0x2B7 for object 0x280) and starts anew
glabel fish_caught
/* 2150 */ lui    $gp, 0x0
/* 2154 */ ori    $gp, $gp, 0x0
/* 2158 */ nop
/* 215C */ addiu  $sp, $sp, -0x30
/* 2160 */ sw     $ra, 0x1C($sp)
/* 2164 */ sw     $gp, 0x18($sp)
/* 2168 */ or     $a2, $a0, $zero
/* 216C */ lw     $t6, 0xB8($a2)
/* 2170 */ addiu  $at, $zero, 0x280
/* 2174 */ sw     $t6, 0x2C($sp)
/* 2178 */ lw     $t7, 0x4C($a2)
/* 217C */ sw     $t7, 0x20($sp)
/* 2180 */ lh     $t8, 0x46($a2)
/* 2184 */ bne    $t8, $at, .L21AC
/* 2188 */ nop
/* 218C */ lw     $t9, GOT_bitTableSet($gp)
/* 2190 */ addiu  $a0, $zero, 0x2B7
/* 2194 */ addiu  $a1, $zero, 0x1
/* 2198 */ jalr   $t9
/* 219C */ sw     $a2, 0x30($sp)
/* 21A0 */ lw     $gp, 0x18($sp)
/* 21A4 */ b      .L2204
/* 21A8 */ lw     $a2, 0x30($sp)
.L21AC:
/* 21AC */ lw     $t9, GOT_objGetPlayer($gp)
/* 21B0 */ sw     $a2, 0x30($sp)
/* 21B4 */ jalr   $t9
/* 21B8 */ nop
/* 21BC */ lw     $t9, 0x68($v0)
/* 21C0 */ lw     $gp, 0x18($sp)
/* 21C4 */ or     $a0, $v0, $zero
/* 21C8 */ lw     $t0, 0x0($t9)
/* 21CC */ addiu  $a1, $zero, 0xF
/* 21D0 */ lw     $t9, 0x10C($t0)
/* 21D4 */ jalr   $t9
/* 21D8 */ nop
/* 21DC */ lw     $t1, 0x68($v0)
/* 21E0 */ lw     $gp, 0x18($sp)
/* 21E4 */ or     $a0, $v0, $zero
/* 21E8 */ lw     $t2, 0x0($t1)
/* 21EC */ addiu  $a1, $zero, 0x8
/* 21F0 */ lw     $t9, 0x30($t2)
/* 21F4 */ jalr   $t9
/* 21F8 */ nop
/* 21FC */ lw     $gp, 0x18($sp)
/* 2200 */ lw     $a2, 0x30($sp)
.L2204:
/* 2204 */ lw     $t3, 0x2C($sp)
/* 2208 */ lw     $v0, 0x20($sp)
/* 220C */ mtc1   $zero, $f4
/* 2210 */ sb     $zero, 0x18($t3)
/* 2214 */ or     $a0, $a2, $zero
/* 2218 */ swc1   $f4, 0x4($t3)
/* 221C */ lwc1   $f6, 0x8($v0)
/* 2220 */ swc1   $f6, 0xC($a2)
/* 2224 */ lwc1   $f8, 0xC($v0)
/* 2228 */ swc1   $f8, 0x10($a2)
/* 222C */ lwc1   $f10, 0x10($v0)
/* 2230 */ sh     $zero, 0x4($a2)
/* 2234 */ sh     $zero, 0x0($a2)
/* 2238 */ swc1   $f10, 0x14($a2)
/* 223C */ lw     $t9, GOT_func_800267A4($gp)
/* 2240 */ jalr   $t9
/* 2244 */ nop
/* 2248 */ lw     $gp, 0x18($sp)
/* 224C */ lw     $ra, 0x1C($sp)
/* 2250 */ addiu  $sp, $sp, 0x30
/* 2254 */ jr     $ra
/* 2258 */ nop
/* 225C */ nop

dll_rodata
ro_0:
    .word 0x3D4CCCCD  # 0.05f
ro_4:
    .word 0xBD23D70A  # -0.04f
ro_8:
    .word 0xBE23D70A  # -0.16f
ro_C:
    .word 0xBDA3D70A  # -0.08f
jtbl_10:
    .gpword .L7BC
    .gpword .L830
    .gpword .L8E0
    .gpword .L9C4
    .gpword .LAC0
    .gpword .LCF4
    .gpword .LD40
    .gpword .LD7C
ro_30:
    .word 0x461C4000  # 10000f
ro_34:
    .word 0x3D75C28F  # 0.06f
ro_38:
    .word 0x3D75C28F  # 0.06f
ro_3C:
    .word 0xBD23D70A  # -0.04f
ro_40:
    .word 0x3DF5C28F  # 0.12f
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
