# DLL 375 (id 0x80A6): CFPrisonGuard (objects: CFPrisonGuard)
# text 0xA10, rodata 0x90, data 0x0, bss 0x0
.include "dll.inc"

dll_header 7, 1, 0
dll_ctor   CFPrisonGuard_ctor
dll_dtor   CFPrisonGuard_dtor
dll_export CFPrisonGuard_setup  # 0
dll_export CFPrisonGuard_control  # 1
dll_export CFPrisonGuard_update  # 2
dll_export CFPrisonGuard_print  # 3
dll_export CFPrisonGuard_free  # 4
dll_export CFPrisonGuard_getModelFlags  # 5
dll_export CFPrisonGuard_getStateSize  # 6
dll_header_end

dll_got
got_import objAllocMessages, 0x10
got_import bitTableGet, 0x14
got_import objGetPlayer, 0x18
got_import objListRemove, 0x1C
got_import vec3fDistance, 0x20
got_import gDLL_animseq, 0x24
got_import objGetHit, 0x28
got_import objDrawModel, 0x2C
got_import D_8008C950, 0x30
got_import gDLL_partpoints, 0x34
got_import gDLL_amsfx, 0x38
got_import func_80060B20, 0x3C
got_import objHitsOn, 0x40
got_import objPopMessage, 0x44
got_import envLightFxStart, 0x48
dll_gp_relocs
    .word CFPrisonGuard_setup
    .word CFPrisonGuard_control
    .word CFPrisonGuard_update
    .word CFPrisonGuard_print
    .word CFPrisonGuard_free
    .word CFPrisonGuard_seqCallback
dll_data_relocs
dll_got_end

dll_text

glabel CFPrisonGuard_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel CFPrisonGuard_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel CFPrisonGuard_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x28
/* 0028 */ sw     $a2, 0x30($sp)
/* 002C */ or     $a2, $a0, $zero
/* 0030 */ sw     $ra, 0x1C($sp)
/* 0034 */ sw     $gp, 0x18($sp)
/* 0038 */ sw     $a0, 0x28($sp)
/* 003C */ or     $a3, $a1, $zero
/* 0040 */ lw     $v1, 0xB8($a2)
/* 0044 */ addiu  $t6, $zero, 0x1
/* 0048 */ lw     $t9, GOT_text($gp)
/* 004C */ sb     $t6, 0xC($v1)
/* 0050 */ lb     $t7, 0x18($a3)
/* 0054 */ addiu  $t9, $t9, %lo(CFPrisonGuard_seqCallback)
/* 0058 */ sw     $t9, 0xBC($a2)
/* 005C */ sll    $t8, $t7, 8
/* 0060 */ sh     $t8, 0x0($a2)
/* 0064 */ lw     $t9, GOT_objAllocMessages($gp)
/* 0068 */ sw     $a2, 0x28($sp)
/* 006C */ or     $a0, $a2, $zero
/* 0070 */ addiu  $a1, $zero, 0x4
/* 0074 */ jalr   $t9
/* 0078 */ sw     $v1, 0x24($sp)
/* 007C */ lw     $v1, 0x24($sp)
/* 0080 */ lw     $gp, 0x18($sp)
/* 0084 */ addiu  $t0, $zero, 0x1
/* 0088 */ sb     $t0, 0xA($v1)
/* 008C */ lw     $t9, GOT_bitTableGet($gp)
/* 0090 */ addiu  $a0, $zero, 0x4D
/* 0094 */ jalr   $t9
/* 0098 */ nop
/* 009C */ lw     $gp, 0x18($sp)
/* 00A0 */ lw     $v1, 0x24($sp)
/* 00A4 */ beqz   $v0, .LB8
/* 00A8 */ lw     $a2, 0x28($sp)
/* 00AC */ lbu    $t1, 0xC($v1)
/* 00B0 */ ori    $t2, $t1, 0x4
/* 00B4 */ sb     $t2, 0xC($v1)
.LB8:
/* 00B8 */ lbu    $t3, 0xAF($a2)
/* 00BC */ andi   $t4, $t3, 0xFFEF
/* 00C0 */ sb     $t4, 0xAF($a2)
/* 00C4 */ lw     $ra, 0x1C($sp)
/* 00C8 */ jr     $ra
/* 00CC */ addiu  $sp, $sp, 0x28

# export 1
glabel CFPrisonGuard_control
/* 00D0 */ lui    $gp, 0x0
/* 00D4 */ ori    $gp, $gp, 0x0
/* 00D8 */ nop
/* 00DC */ addiu  $sp, $sp, -0x38
/* 00E0 */ sw     $s0, 0x14($sp)
/* 00E4 */ or     $s0, $a0, $zero
/* 00E8 */ sw     $ra, 0x1C($sp)
/* 00EC */ sw     $gp, 0x18($sp)
/* 00F0 */ lw     $t9, GOT_objGetPlayer($gp)
/* 00F4 */ lw     $t6, 0xB8($s0)
/* 00F8 */ jalr   $t9
/* 00FC */ sw     $t6, 0x34($sp)
/* 0100 */ lw     $gp, 0x18($sp)
/* 0104 */ sw     $v0, 0x30($sp)
/* 0108 */ lw     $t7, 0x4C($s0)
/* 010C */ lw     $t9, GOT_bitTableGet($gp)
/* 0110 */ addiu  $a0, $zero, 0x50
/* 0114 */ sw     $t7, 0x28($sp)
/* 0118 */ jalr   $t9
/* 011C */ nop
/* 0120 */ bnez   $v0, .L13C
/* 0124 */ lw     $gp, 0x18($sp)
/* 0128 */ lw     $t8, 0x34($sp)
/* 012C */ lbu    $t9, 0xC($t8)
/* 0130 */ andi   $t0, $t9, 0x4
/* 0134 */ beqz   $t0, .L168
/* 0138 */ nop
.L13C:
/* 013C */ lbu    $t1, 0xAF($s0)
/* 0140 */ lh     $t3, 0x6($s0)
/* 0144 */ or     $a0, $s0, $zero
/* 0148 */ ori    $t2, $t1, 0x8
/* 014C */ ori    $t4, $t3, 0x4000
/* 0150 */ sb     $t2, 0xAF($s0)
/* 0154 */ sh     $t4, 0x6($s0)
/* 0158 */ lw     $t9, GOT_objListRemove($gp)
/* 015C */ jalr   $t9
/* 0160 */ nop
/* 0164 */ lw     $gp, 0x18($sp)
.L168:
/* 0168 */ lw     $t9, GOT_bitTableGet($gp)
/* 016C */ addiu  $a0, $zero, 0x44
/* 0170 */ jalr   $t9
/* 0174 */ nop
/* 0178 */ lw     $gp, 0x18($sp)
/* 017C */ lw     $a1, 0x30($sp)
/* 0180 */ sw     $v0, 0x24($sp)
/* 0184 */ lw     $t9, GOT_vec3fDistance($gp)
/* 0188 */ addiu  $a0, $s0, 0x18
/* 018C */ addiu  $a1, $a1, 0x18
/* 0190 */ jalr   $t9
/* 0194 */ nop
/* 0198 */ lw     $t5, 0x24($sp)
/* 019C */ lw     $gp, 0x18($sp)
/* 01A0 */ lw     $t6, 0x28($sp)
/* 01A4 */ bnel   $t5, $zero, .L21C
/* 01A8 */ lw     $t3, 0x34($sp)
/* 01AC */ lh     $t7, 0x1A($t6)
/* 01B0 */ lw     $a0, 0x30($sp)
/* 01B4 */ mtc1   $t7, $f4
/* 01B8 */ nop
/* 01BC */ cvt.s.w $f6, $f4
/* 01C0 */ c.lt.s $f0, $f6
/* 01C4 */ nop
/* 01C8 */ bc1fl  .L21C
/* 01CC */ lw     $t3, 0x34($sp)
/* 01D0 */ lw     $t9, 0x68($a0)
/* 01D4 */ lw     $t0, 0x0($t9)
/* 01D8 */ lw     $t9, 0xCC($t0)
/* 01DC */ jalr   $t9
/* 01E0 */ nop
/* 01E4 */ addiu  $at, $zero, 0x40
/* 01E8 */ beq    $v0, $at, .L218
/* 01EC */ lw     $gp, 0x18($sp)
/* 01F0 */ lw     $t1, GOT_gDLL_animseq($gp)
/* 01F4 */ addiu  $a0, $zero, 0x1
/* 01F8 */ or     $a1, $s0, $zero
/* 01FC */ lw     $t1, 0x0($t1)
/* 0200 */ addiu  $a2, $zero, -0x1
/* 0204 */ lw     $t2, 0x0($t1)
/* 0208 */ lw     $t9, 0x48($t2)  # gDLL_animseq[17]
/* 020C */ jalr   $t9
/* 0210 */ nop
/* 0214 */ lw     $gp, 0x18($sp)
.L218:
/* 0218 */ lw     $t3, 0x34($sp)
.L21C:
/* 021C */ addiu  $at, $zero, 0x1
/* 0220 */ lbu    $t4, 0xC($t3)
/* 0224 */ bnel   $t4, $at, .L264
/* 0228 */ lw     $ra, 0x1C($sp)
/* 022C */ lw     $t5, GOT_gDLL_animseq($gp)
/* 0230 */ or     $a0, $zero, $zero
/* 0234 */ or     $a1, $s0, $zero
/* 0238 */ lw     $t5, 0x0($t5)
/* 023C */ addiu  $a2, $zero, -0x1
/* 0240 */ lw     $t6, 0x0($t5)
/* 0244 */ lw     $t9, 0x48($t6)  # gDLL_animseq[17]
/* 0248 */ jalr   $t9
/* 024C */ nop
/* 0250 */ lw     $t8, 0x34($sp)
/* 0254 */ lw     $gp, 0x18($sp)
/* 0258 */ addiu  $t7, $zero, 0x2
/* 025C */ sb     $t7, 0xC($t8)
/* 0260 */ lw     $ra, 0x1C($sp)
.L264:
/* 0264 */ lw     $s0, 0x14($sp)
/* 0268 */ addiu  $sp, $sp, 0x38
/* 026C */ jr     $ra
/* 0270 */ nop

# export 2
glabel CFPrisonGuard_update
/* 0274 */ lui    $gp, 0x0
/* 0278 */ ori    $gp, $gp, 0x0
/* 027C */ nop
/* 0280 */ addiu  $sp, $sp, -0x28
/* 0284 */ sw     $ra, 0x1C($sp)
/* 0288 */ sw     $gp, 0x18($sp)
/* 028C */ lw     $t9, GOT_objGetHit($gp)
/* 0290 */ lw     $t6, 0xB8($a0)
/* 0294 */ or     $a1, $zero, $zero
/* 0298 */ or     $a2, $zero, $zero
/* 029C */ or     $a3, $zero, $zero
/* 02A0 */ jalr   $t9
/* 02A4 */ sw     $t6, 0x24($sp)
/* 02A8 */ addiu  $at, $zero, 0x12
/* 02AC */ bne    $v0, $at, .L2C0
/* 02B0 */ lw     $gp, 0x18($sp)
/* 02B4 */ lw     $t8, 0x24($sp)
/* 02B8 */ addiu  $t7, $zero, 0x7
/* 02BC */ sb     $t7, 0xB($t8)
.L2C0:
/* 02C0 */ lw     $ra, 0x1C($sp)
/* 02C4 */ addiu  $sp, $sp, 0x28
/* 02C8 */ jr     $ra
/* 02CC */ nop

# export 3
glabel CFPrisonGuard_print
/* 02D0 */ lui    $gp, 0x0
/* 02D4 */ ori    $gp, $gp, 0x0
/* 02D8 */ nop
/* 02DC */ addiu  $sp, $sp, -0x30
/* 02E0 */ sw     $ra, 0x24($sp)
/* 02E4 */ sw     $gp, 0x20($sp)
/* 02E8 */ lb     $t6, 0x47($sp)
/* 02EC */ lw     $v0, 0xB8($a0)
/* 02F0 */ lw     $t7, 0x40($sp)
/* 02F4 */ beqz   $t6, .L324
/* 02F8 */ lui    $at, 0x3F80
/* 02FC */ lw     $t9, GOT_objDrawModel($gp)
/* 0300 */ mtc1   $at, $f4
/* 0304 */ sw     $t7, 0x10($sp)
/* 0308 */ sw     $v0, 0x2C($sp)
/* 030C */ sw     $a0, 0x30($sp)
/* 0310 */ jalr   $t9
/* 0314 */ swc1   $f4, 0x14($sp)
/* 0318 */ lw     $gp, 0x20($sp)
/* 031C */ lw     $v0, 0x2C($sp)
/* 0320 */ lw     $a0, 0x30($sp)
.L324:
/* 0324 */ lb     $t8, 0x47($sp)
/* 0328 */ beql   $t8, $zero, .L420
/* 032C */ lw     $ra, 0x24($sp)
/* 0330 */ lwc1   $f0, 0x4($v0)
/* 0334 */ mtc1   $zero, $f6
/* 0338 */ nop
/* 033C */ c.lt.s $f6, $f0
/* 0340 */ nop
/* 0344 */ bc1fl  .L420
/* 0348 */ lw     $ra, 0x24($sp)
/* 034C */ lw     $t9, GOT_D_8008C950($gp)
/* 0350 */ lw     $at, GOT_ro($gp)
/* 0354 */ lbu    $t9, 0x0($t9)
/* 0358 */ lwc1   $f8, %lo(ro_64)($at)
/* 035C */ lui    $at, 0x4F80
/* 0360 */ mtc1   $t9, $f10
/* 0364 */ bgez   $t9, .L378
/* 0368 */ cvt.s.w $f16, $f10
/* 036C */ mtc1   $at, $f18
/* 0370 */ nop
/* 0374 */ add.s  $f16, $f16, $f18
.L378:
/* 0378 */ mul.s  $f4, $f8, $f16
/* 037C */ lui    $at, 0x3FC0
/* 0380 */ mtc1   $at, $f18
/* 0384 */ add.s  $f6, $f0, $f4
/* 0388 */ swc1   $f6, 0x4($v0)
/* 038C */ lwc1   $f10, 0x4($v0)
/* 0390 */ c.lt.s $f10, $f18
/* 0394 */ nop
/* 0398 */ bc1f   .L3C8
/* 039C */ nop
/* 03A0 */ lw     $t0, GOT_gDLL_partpoints($gp)
/* 03A4 */ addiu  $a1, $zero, 0x32F
/* 03A8 */ addiu  $a2, $v0, 0x4
/* 03AC */ lw     $t0, 0x0($t0)
/* 03B0 */ lw     $t1, 0x0($t0)
/* 03B4 */ lw     $t9, 0xC($t1)  # gDLL_partpoints[2]
/* 03B8 */ jalr   $t9
/* 03BC */ nop
/* 03C0 */ b      .L41C
/* 03C4 */ lw     $gp, 0x20($sp)
.L3C8:
/* 03C8 */ lw     $t2, GOT_gDLL_partpoints($gp)
/* 03CC */ addiu  $a2, $v0, 0x4
/* 03D0 */ sw     $a2, 0x28($sp)
/* 03D4 */ lw     $t2, 0x0($t2)
/* 03D8 */ sw     $a0, 0x30($sp)
/* 03DC */ addiu  $a1, $zero, 0x330
/* 03E0 */ lw     $t3, 0x0($t2)
/* 03E4 */ lw     $t9, 0xC($t3)  # gDLL_partpoints[2]
/* 03E8 */ jalr   $t9
/* 03EC */ nop
/* 03F0 */ lw     $gp, 0x20($sp)
/* 03F4 */ lw     $a0, 0x30($sp)
/* 03F8 */ lw     $a2, 0x28($sp)
/* 03FC */ lw     $t4, GOT_gDLL_partpoints($gp)
/* 0400 */ addiu  $a1, $zero, 0x330
/* 0404 */ lw     $t4, 0x0($t4)
/* 0408 */ lw     $t5, 0x0($t4)
/* 040C */ lw     $t9, 0xC($t5)  # gDLL_partpoints[2]
/* 0410 */ jalr   $t9
/* 0414 */ nop
/* 0418 */ lw     $gp, 0x20($sp)
.L41C:
/* 041C */ lw     $ra, 0x24($sp)
.L420:
/* 0420 */ addiu  $sp, $sp, 0x30
/* 0424 */ jr     $ra
/* 0428 */ nop

# export 4
glabel CFPrisonGuard_free
/* 042C */ lui    $gp, 0x0
/* 0430 */ ori    $gp, $gp, 0x0
/* 0434 */ nop
/* 0438 */ addiu  $sp, $sp, -0x28
/* 043C */ sw     $ra, 0x1C($sp)
/* 0440 */ sw     $gp, 0x18($sp)
/* 0444 */ sw     $a1, 0x2C($sp)
/* 0448 */ lw     $v0, 0xB8($a0)
/* 044C */ lw     $a1, 0x0($v0)
/* 0450 */ beql   $a1, $zero, .L488
/* 0454 */ lw     $ra, 0x1C($sp)
/* 0458 */ lw     $t6, GOT_gDLL_amsfx($gp)
/* 045C */ sw     $v0, 0x24($sp)
/* 0460 */ or     $a0, $a1, $zero
/* 0464 */ lw     $t6, 0x0($t6)
/* 0468 */ lw     $t7, 0x0($t6)
/* 046C */ lw     $t9, 0x1C($t7)  # gDLL_amsfx[6]
/* 0470 */ jalr   $t9
/* 0474 */ nop
/* 0478 */ lw     $v0, 0x24($sp)
/* 047C */ lw     $gp, 0x18($sp)
/* 0480 */ sw     $zero, 0x0($v0)
/* 0484 */ lw     $ra, 0x1C($sp)
.L488:
/* 0488 */ addiu  $sp, $sp, 0x28
/* 048C */ jr     $ra
/* 0490 */ nop

# export 5
glabel CFPrisonGuard_getModelFlags
/* 0494 */ sw     $a0, 0x0($sp)
/* 0498 */ addiu  $v0, $zero, 0x49
/* 049C */ jr     $ra
/* 04A0 */ nop

# export 6
glabel CFPrisonGuard_getStateSize
/* 04A4 */ sw     $a0, 0x0($sp)
/* 04A8 */ sw     $a1, 0x4($sp)
/* 04AC */ addiu  $v0, $zero, 0x10
/* 04B0 */ jr     $ra
/* 04B4 */ nop

# sees the player in reach unless item 0x40 is on; waits, or starts the alarm sequence
glabel CFPrisonGuard_seqCallback
/* 04B8 */ lui    $gp, 0x0
/* 04BC */ ori    $gp, $gp, 0x0
/* 04C0 */ nop
/* 04C4 */ addiu  $sp, $sp, -0x68
/* 04C8 */ sw     $s1, 0x2C($sp)
/* 04CC */ or     $s1, $a0, $zero
/* 04D0 */ sw     $ra, 0x34($sp)
/* 04D4 */ sw     $gp, 0x30($sp)
/* 04D8 */ sw     $s0, 0x28($sp)
/* 04DC */ sw     $a1, 0x6C($sp)
/* 04E0 */ sw     $a2, 0x70($sp)
/* 04E4 */ lw     $s0, 0xB8($s1)
/* 04E8 */ sw     $zero, 0x54($sp)
/* 04EC */ lw     $t6, 0x4C($s1)
/* 04F0 */ lw     $t9, GOT_func_80060B20($gp)
/* 04F4 */ lw     $a0, GOT_ro($gp)
/* 04F8 */ sw     $t6, 0x48($sp)
/* 04FC */ lb     $a1, 0xB($s0)
/* 0500 */ jalr   $t9
/* 0504 */ addiu  $a0, $a0, %lo(ro_40)
/* 0508 */ lw     $t7, 0x70($sp)
/* 050C */ addiu  $at, $zero, 0x4
/* 0510 */ lw     $gp, 0x30($sp)
/* 0514 */ lbu    $v1, 0x8D($t7)
/* 0518 */ beq    $v1, $at, .L53C
/* 051C */ addiu  $at, $zero, 0x5
/* 0520 */ beq    $v1, $at, .L54C
/* 0524 */ addiu  $at, $zero, 0x29
/* 0528 */ bnel   $v1, $at, .L58C
/* 052C */ lh     $t0, 0xB4($s1)
/* 0530 */ mtc1   $zero, $f4
/* 0534 */ b      .L588
/* 0538 */ swc1   $f4, 0x4($s0)
.L53C:
/* 053C */ addiu  $t8, $zero, 0x6
/* 0540 */ sb     $t8, 0xB($s0)
/* 0544 */ b      .L9F0
/* 0548 */ or     $v0, $zero, $zero
.L54C:
/* 054C */ lw     $t9, GOT_D_8008C950($gp)
/* 0550 */ lw     $at, GOT_ro($gp)
/* 0554 */ lbu    $t9, 0x0($t9)
/* 0558 */ lwc1   $f6, %lo(ro_68)($at)
/* 055C */ lui    $at, 0x4F80
/* 0560 */ mtc1   $t9, $f8
/* 0564 */ bgez   $t9, .L578
/* 0568 */ cvt.s.w $f10, $f8
/* 056C */ mtc1   $at, $f16
/* 0570 */ nop
/* 0574 */ add.s  $f10, $f10, $f16
.L578:
/* 0578 */ mul.s  $f18, $f6, $f10
/* 057C */ lwc1   $f4, 0x4($s0)
/* 0580 */ add.s  $f8, $f4, $f18
/* 0584 */ swc1   $f8, 0x4($s0)
.L588:
/* 0588 */ lh     $t0, 0xB4($s1)
.L58C:
/* 058C */ bgez   $t0, .L59C
/* 0590 */ nop
/* 0594 */ b      .L9F0
/* 0598 */ or     $v0, $zero, $zero
.L59C:
/* 059C */ lw     $t9, GOT_objHitsOn($gp)
/* 05A0 */ or     $a0, $s1, $zero
/* 05A4 */ jalr   $t9
/* 05A8 */ nop
/* 05AC */ lw     $gp, 0x30($sp)
/* 05B0 */ addiu  $a0, $zero, 0x50
/* 05B4 */ lw     $t9, GOT_bitTableGet($gp)
/* 05B8 */ jalr   $t9
/* 05BC */ nop
/* 05C0 */ lw     $gp, 0x30($sp)
/* 05C4 */ sb     $v0, 0x53($sp)
/* 05C8 */ addiu  $a0, $zero, 0x48
/* 05CC */ lw     $t9, GOT_bitTableGet($gp)
/* 05D0 */ jalr   $t9
/* 05D4 */ nop
/* 05D8 */ sb     $v0, 0x52($sp)
/* 05DC */ lbu    $t1, 0xC($s0)
/* 05E0 */ lw     $gp, 0x30($sp)
/* 05E4 */ andi   $t2, $t1, 0x2
/* 05E8 */ beql   $t2, $zero, .L620
/* 05EC */ lb     $v0, 0x53($sp)
/* 05F0 */ lw     $t9, GOT_bitTableGet($gp)
/* 05F4 */ addiu  $a0, $zero, 0x4D
/* 05F8 */ jalr   $t9
/* 05FC */ nop
/* 0600 */ beqz   $v0, .L61C
/* 0604 */ lw     $gp, 0x30($sp)
/* 0608 */ lbu    $t3, 0xC($s0)
/* 060C */ addiu  $v0, $zero, 0x4
/* 0610 */ andi   $t4, $t3, 0xFFFD
/* 0614 */ b      .L9F0
/* 0618 */ sb     $t4, 0xC($s0)
.L61C:
/* 061C */ lb     $v0, 0x53($sp)
.L620:
/* 0620 */ beqz   $v0, .L630
/* 0624 */ nop
/* 0628 */ b      .L9F0
/* 062C */ addiu  $v0, $zero, 0x4
.L630:
/* 0630 */ bnel   $v0, $zero, .L648
/* 0634 */ addiu  $t6, $zero, 0x5
/* 0638 */ lb     $t5, 0xB($s0)
/* 063C */ addiu  $at, $zero, 0x5
/* 0640 */ bne    $t5, $at, .L654
/* 0644 */ addiu  $t6, $zero, 0x5
.L648:
/* 0648 */ sb     $t6, 0xB($s0)
/* 064C */ b      .L9F0
/* 0650 */ or     $v0, $zero, $zero
.L654:
/* 0654 */ lw     $t9, GOT_objGetPlayer($gp)
/* 0658 */ sb     $zero, 0x51($sp)
/* 065C */ jalr   $t9
/* 0660 */ nop
/* 0664 */ lbu    $t7, 0xB($s0)
/* 0668 */ lw     $gp, 0x30($sp)
/* 066C */ or     $a2, $v0, $zero
/* 0670 */ sltiu  $at, $t7, 0x8
/* 0674 */ beql   $at, $zero, .L868
/* 0678 */ lw     $a0, 0x0($s0)
/* 067C */ lw     $at, GOT_ro($gp)
/* 0680 */ sll    $t7, $t7, 2
/* 0684 */ addu   $at, $at, $t7
/* 0688 */ lw     $t7, %lo(jtbl_6C)($at)
/* 068C */ addu   $t7, $t7, $gp
/* 0690 */ jr     $t7
/* 0694 */ nop
.L698:
/* 0698 */ lw     $t9, GOT_vec3fDistance($gp)
/* 069C */ addiu  $a0, $s1, 0x18
/* 06A0 */ addiu  $a1, $a2, 0x18
/* 06A4 */ jalr   $t9
/* 06A8 */ sw     $a2, 0x60($sp)
/* 06AC */ lb     $t8, 0x52($sp)
/* 06B0 */ lw     $gp, 0x30($sp)
/* 06B4 */ lw     $a2, 0x60($sp)
/* 06B8 */ bnez   $t8, .L864
/* 06BC */ lw     $t9, 0x48($sp)
/* 06C0 */ lh     $t0, 0x1A($t9)
/* 06C4 */ mtc1   $t0, $f16
/* 06C8 */ nop
/* 06CC */ cvt.s.w $f6, $f16
/* 06D0 */ c.lt.s $f0, $f6
/* 06D4 */ nop
/* 06D8 */ bc1fl  .L868
/* 06DC */ lw     $a0, 0x0($s0)
/* 06E0 */ lw     $t1, 0x68($a2)
/* 06E4 */ or     $a0, $a2, $zero
/* 06E8 */ lw     $t2, 0x0($t1)
/* 06EC */ lw     $t9, 0xCC($t2)
/* 06F0 */ jalr   $t9
/* 06F4 */ nop
/* 06F8 */ addiu  $at, $zero, 0x40
/* 06FC */ beq    $v0, $at, .L718
/* 0700 */ lw     $gp, 0x30($sp)
/* 0704 */ addiu  $t3, $zero, 0x1
/* 0708 */ sb     $t3, 0x51($sp)
/* 070C */ addiu  $t4, $zero, 0x4
/* 0710 */ b      .L864
/* 0714 */ sb     $t4, 0xB($s0)
.L718:
/* 0718 */ lbu    $t5, 0xAF($s1)
/* 071C */ lw     $t0, GOT_gDLL_animseq($gp)
/* 0720 */ addiu  $t7, $zero, 0x4
/* 0724 */ ori    $t6, $t5, 0x8
/* 0728 */ sb     $t6, 0xAF($s1)
/* 072C */ addiu  $t8, $zero, 0x14
/* 0730 */ sb     $t7, 0xB($s0)
/* 0734 */ sh     $t8, 0x8($s0)
/* 0738 */ lw     $t0, 0x0($t0)
/* 073C */ addiu  $a0, $zero, 0x2
/* 0740 */ or     $a1, $s1, $zero
/* 0744 */ lw     $t1, 0x0($t0)
/* 0748 */ addiu  $a2, $zero, -0x1
/* 074C */ lw     $t9, 0x48($t1)  # gDLL_animseq[17]
/* 0750 */ jalr   $t9
/* 0754 */ nop
/* 0758 */ lw     $gp, 0x30($sp)
/* 075C */ b      .L9F0
/* 0760 */ addiu  $v0, $zero, 0x4
.L764:
/* 0764 */ lw     $t3, GOT_D_8008C950($gp)
/* 0768 */ lh     $t2, 0x8($s0)
/* 076C */ addiu  $t6, $zero, 0x1
/* 0770 */ lbu    $t3, 0x0($t3)
/* 0774 */ subu   $t4, $t2, $t3
/* 0778 */ sh     $t4, 0x8($s0)
/* 077C */ lh     $t5, 0x8($s0)
/* 0780 */ bgtzl  $t5, .L868
/* 0784 */ lw     $a0, 0x0($s0)
/* 0788 */ b      .L864
/* 078C */ sb     $t6, 0xB($s0)
.L790:
/* 0790 */ lw     $t9, GOT_vec3fDistance($gp)
/* 0794 */ addiu  $a0, $s1, 0x18
/* 0798 */ addiu  $a1, $a2, 0x18
/* 079C */ jalr   $t9
/* 07A0 */ sw     $a2, 0x60($sp)
/* 07A4 */ lb     $t7, 0x52($sp)
/* 07A8 */ lw     $gp, 0x30($sp)
/* 07AC */ lw     $a2, 0x60($sp)
/* 07B0 */ bnez   $t7, .L864
/* 07B4 */ lw     $t8, 0x48($sp)
/* 07B8 */ lh     $t0, 0x1A($t8)
/* 07BC */ mtc1   $t0, $f10
/* 07C0 */ nop
/* 07C4 */ cvt.s.w $f4, $f10
/* 07C8 */ c.lt.s $f0, $f4
/* 07CC */ nop
/* 07D0 */ bc1fl  .L868
/* 07D4 */ lw     $a0, 0x0($s0)
/* 07D8 */ lw     $t1, 0x68($a2)
/* 07DC */ or     $a0, $a2, $zero
/* 07E0 */ lw     $t9, 0x0($t1)
/* 07E4 */ lw     $t9, 0xCC($t9)
/* 07E8 */ jalr   $t9
/* 07EC */ nop
/* 07F0 */ addiu  $at, $zero, 0x40
/* 07F4 */ beq    $v0, $at, .L810
/* 07F8 */ lw     $gp, 0x30($sp)
/* 07FC */ addiu  $t2, $zero, 0x1
/* 0800 */ sb     $t2, 0x51($sp)
/* 0804 */ addiu  $t3, $zero, 0x4
/* 0808 */ b      .L864
/* 080C */ sb     $t3, 0xB($s0)
.L810:
/* 0810 */ addiu  $t4, $zero, 0x2
/* 0814 */ b      .L864
/* 0818 */ sb     $t4, 0xB($s0)
.L81C:
/* 081C */ lw     $t6, GOT_D_8008C950($gp)
/* 0820 */ lh     $t5, 0x8($s0)
/* 0824 */ lbu    $t6, 0x0($t6)
/* 0828 */ subu   $t7, $t5, $t6
/* 082C */ sh     $t7, 0x8($s0)
/* 0830 */ lh     $t8, 0x8($s0)
/* 0834 */ bgtzl  $t8, .L868
/* 0838 */ lw     $a0, 0x0($s0)
/* 083C */ b      .L864
/* 0840 */ sb     $zero, 0xB($s0)
.L844:
/* 0844 */ b      .L9F0
/* 0848 */ or     $v0, $zero, $zero
.L84C:
/* 084C */ b      .L9F0
/* 0850 */ or     $v0, $zero, $zero
.L854:
/* 0854 */ addiu  $t0, $zero, 0x1
/* 0858 */ sb     $t0, 0x51($sp)
/* 085C */ addiu  $t1, $zero, 0x4
/* 0860 */ sb     $t1, 0xB($s0)
.L864:
/* 0864 */ lw     $a0, 0x0($s0)
.L868:
/* 0868 */ bnel   $a0, $zero, .L8C8
/* 086C */ lh     $v0, 0xA0($s1)
/* 0870 */ lh     $v0, 0xA0($s1)
/* 0874 */ addiu  $at, $zero, 0x203
/* 0878 */ beq    $v0, $at, .L888
/* 087C */ addiu  $at, $zero, 0x205
/* 0880 */ bnel   $v0, $at, .L900
/* 0884 */ lb     $t5, 0x53($sp)
.L888:
/* 0888 */ lw     $t9, GOT_gDLL_amsfx($gp)
/* 088C */ sw     $zero, 0x10($sp)
/* 0890 */ sw     $zero, 0x14($sp)
/* 0894 */ lw     $t9, 0x0($t9)
/* 0898 */ sw     $zero, 0x18($sp)
/* 089C */ or     $a0, $s1, $zero
/* 08A0 */ lw     $t2, 0x0($t9)
/* 08A4 */ addiu  $a1, $zero, 0x1C9
/* 08A8 */ addiu  $a2, $zero, 0x7F
/* 08AC */ lw     $t9, 0xC($t2)  # gDLL_amsfx[2]
/* 08B0 */ or     $a3, $s0, $zero
/* 08B4 */ jalr   $t9
/* 08B8 */ nop
/* 08BC */ b      .L8FC
/* 08C0 */ lw     $gp, 0x30($sp)
/* 08C4 */ lh     $v0, 0xA0($s1)
.L8C8:
/* 08C8 */ addiu  $at, $zero, 0x203
/* 08CC */ beq    $v0, $at, .L8FC
/* 08D0 */ addiu  $at, $zero, 0x205
/* 08D4 */ beql   $v0, $at, .L900
/* 08D8 */ lb     $t5, 0x53($sp)
/* 08DC */ lw     $t3, GOT_gDLL_amsfx($gp)
/* 08E0 */ lw     $t3, 0x0($t3)
/* 08E4 */ lw     $t4, 0x0($t3)
/* 08E8 */ lw     $t9, 0x1C($t4)  # gDLL_amsfx[6]
/* 08EC */ jalr   $t9
/* 08F0 */ nop
/* 08F4 */ lw     $gp, 0x30($sp)
/* 08F8 */ sw     $zero, 0x0($s0)
.L8FC:
/* 08FC */ lb     $t5, 0x53($sp)
.L900:
/* 0900 */ beql   $t5, $zero, .L920
/* 0904 */ lb     $t8, 0x51($sp)
/* 0908 */ lb     $t6, 0xA($s0)
/* 090C */ addiu  $t7, $zero, 0x1
/* 0910 */ bnel   $t6, $zero, .L920
/* 0914 */ lb     $t8, 0x51($sp)
/* 0918 */ sb     $t7, 0x51($sp)
/* 091C */ lb     $t8, 0x51($sp)
.L920:
/* 0920 */ lb     $t2, 0x53($sp)
/* 0924 */ beql   $t8, $zero, .L960
/* 0928 */ sb     $t2, 0xA($s0)
/* 092C */ lw     $t0, GOT_gDLL_animseq($gp)
/* 0930 */ addiu  $a0, $zero, 0x1
/* 0934 */ or     $a1, $s1, $zero
/* 0938 */ lw     $t0, 0x0($t0)
/* 093C */ addiu  $a2, $zero, -0x1
/* 0940 */ lw     $t1, 0x0($t0)
/* 0944 */ lw     $t9, 0x48($t1)  # gDLL_animseq[17]
/* 0948 */ jalr   $t9
/* 094C */ nop
/* 0950 */ lw     $gp, 0x30($sp)
/* 0954 */ b      .L9F0
/* 0958 */ addiu  $v0, $zero, 0x4
/* 095C */ sb     $t2, 0xA($s0)
.L960:
/* 0960 */ lw     $t3, 0x70($sp)
/* 0964 */ or     $a0, $s1, $zero
/* 0968 */ addiu  $a1, $sp, 0x58
/* 096C */ sb     $zero, 0x62($t3)
/* 0970 */ lw     $t9, GOT_objPopMessage($gp)
/* 0974 */ addiu  $a2, $sp, 0x64
/* 0978 */ addiu  $a3, $sp, 0x54
/* 097C */ jalr   $t9
/* 0980 */ nop
/* 0984 */ beqz   $v0, .L9AC
/* 0988 */ lw     $gp, 0x30($sp)
.L98C:
/* 098C */ lw     $t9, GOT_objPopMessage($gp)
/* 0990 */ or     $a0, $s1, $zero
/* 0994 */ addiu  $a1, $sp, 0x58
/* 0998 */ addiu  $a2, $sp, 0x64
/* 099C */ jalr   $t9
/* 09A0 */ addiu  $a3, $sp, 0x54
/* 09A4 */ bnez   $v0, .L98C
/* 09A8 */ lw     $gp, 0x30($sp)
.L9AC:
/* 09AC */ lw     $t4, 0x70($sp)
/* 09B0 */ addiu  $at, $zero, 0x1
/* 09B4 */ or     $a0, $s1, $zero
/* 09B8 */ lbu    $t5, 0x8D($t4)
/* 09BC */ or     $a1, $s1, $zero
/* 09C0 */ addiu  $a2, $zero, 0x18
/* 09C4 */ bnel   $t5, $at, .L9F0
/* 09C8 */ or     $v0, $zero, $zero
/* 09CC */ lw     $t9, GOT_envLightFxStart($gp)
/* 09D0 */ or     $a3, $zero, $zero
/* 09D4 */ sw     $zero, 0x10($sp)
/* 09D8 */ jalr   $t9
/* 09DC */ sw     $zero, 0x14($sp)
/* 09E0 */ lw     $t6, 0x70($sp)
/* 09E4 */ lw     $gp, 0x30($sp)
/* 09E8 */ sb     $zero, 0x8D($t6)
/* 09EC */ or     $v0, $zero, $zero
.L9F0:
/* 09F0 */ lw     $ra, 0x34($sp)
/* 09F4 */ lw     $s0, 0x28($sp)
/* 09F8 */ lw     $s1, 0x2C($sp)
/* 09FC */ jr     $ra
/* 0A00 */ addiu  $sp, $sp, 0x68
/* 0A04 */ nop
/* 0A08 */ nop
/* 0A0C */ nop

dll_rodata
ro_0:
    .asciz " Removing Guard "
    .balign 4
    .asciz " Waiting G "
    .balign 4
    .asciz " Hit By Projectile My Friend"
    .balign 4
ro_40:
    .asciz " State %i "
    .balign 4
    .asciz " of "
    .balign 4
    .word 0x206F6700
    .asciz " Removed "
    .balign 4
ro_64:
    .word 0x3C23D70A  # 0.01f
ro_68:
    .word 0x3C23D70A  # 0.01f
jtbl_6C:
    .gpword .L698
    .gpword .L790
    .gpword .L764
    .gpword .L81C
    .gpword .L864
    .gpword .L844
    .gpword .L84C
    .gpword .L854
    .word 0x00000000
