# DLL 439 (id 0x80E6): EWTrobotpatrolB (objects: EWTrobotpatrolB)
# text 0xE00, rodata 0x40, data 0x10, bss 0x70
.include "dll.inc"

dll_header 7, 1, 1
dll_ctor   EWTrobotpatrolB_ctor
dll_dtor   EWTrobotpatrolB_dtor
dll_export EWTrobotpatrolB_setup  # 0
dll_export EWTrobotpatrolB_control  # 1
dll_export EWTrobotpatrolB_update  # 2
dll_export EWTrobotpatrolB_print  # 3
dll_export EWTrobotpatrolB_free  # 4
dll_export EWTrobotpatrolB_getModelFlags  # 5
dll_export EWTrobotpatrolB_getStateSize  # 6
dll_header_end

dll_got
got_import D_8008C958, 0x10
got_import objDrawModel, 0x14
got_import objFreeObject, 0x18
got_import objNewPlacement, 0x1C
got_import objSetupObject, 0x20
got_import mathRnd, 0x24
got_import objGetPlayer, 0x28
got_import gDLL_curves, 0x2C
got_import sqrtf, 0x30
dll_gp_relocs
    .word EWTrobotpatrolB_update
    .word EWTrobotpatrolB_print
    .word EWTrobotpatrolB_free
    .word EWTrobotpatrolB_spawnRobot
    .word EWTrobotpatrolB_robotCallback
    .word EWTrobotpatrolB_sendToRandom
    .word EWTrobotpatrolB_sendToPlayer
    .word EWTrobotpatrolB_findRouteCost
    .word EWTrobotpatrolB_loadNetwork
    .word EWTrobotpatrolB_addPoint
    .word EWTrobotpatrolB_findTwoNearest
    .word EWTrobotpatrolB_getDistance
dll_data_relocs
dll_got_end

dll_text

glabel EWTrobotpatrolB_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel EWTrobotpatrolB_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel EWTrobotpatrolB_setup
/* 0018 */ sw     $a0, 0x0($sp)
/* 001C */ sw     $a1, 0x4($sp)
/* 0020 */ sw     $a2, 0x8($sp)
/* 0024 */ jr     $ra
/* 0028 */ nop

# export 1
glabel EWTrobotpatrolB_control
/* 002C */ sw     $a0, 0x0($sp)
/* 0030 */ jr     $ra
/* 0034 */ nop

# export 2
glabel EWTrobotpatrolB_update
/* 0038 */ lui    $gp, 0x0
/* 003C */ ori    $gp, $gp, 0x0
/* 0040 */ nop
/* 0044 */ lw     $v0, 0xB8($a0)
/* 0048 */ lw     $v1, 0x4C($a0)
/* 004C */ addiu  $t7, $zero, 0x1
/* 0050 */ lh     $a1, 0x94($v0)
/* 0054 */ lh     $t6, 0x96($v0)
/* 0058 */ bnel   $t6, $a1, .L6C
/* 005C */ sb     $t7, 0x91($v0)
/* 0060 */ b      .L70
/* 0064 */ sb     $zero, 0x91($v0)
/* 0068 */ sb     $t7, 0x91($v0)
.L6C:
/* 006C */ sh     $a1, 0x96($v0)
.L70:
/* 0070 */ lbu    $a0, 0x91($v0)
/* 0074 */ bnel   $a0, $zero, .LD8
/* 0078 */ sb     $a0, 0x92($v0)
/* 007C */ lbu    $t8, 0x92($v0)
/* 0080 */ beql   $t8, $zero, .LD8
/* 0084 */ sb     $a0, 0x92($v0)
/* 0088 */ lw     $at, GOT_D_8008C958($gp)
/* 008C */ lwc1   $f4, 0x98($v0)
/* 0090 */ lwc1   $f6, 0x0($at)
/* 0094 */ add.s  $f8, $f4, $f6
/* 0098 */ swc1   $f8, 0x98($v0)
/* 009C */ lbu    $t9, 0x1B($v1)
/* 00A0 */ lwc1   $f18, 0x98($v0)
/* 00A4 */ sll    $t0, $t9, 6
/* 00A8 */ mtc1   $t0, $f10
/* 00AC */ nop
/* 00B0 */ cvt.s.w $f16, $f10
/* 00B4 */ c.lt.s $f16, $f18
/* 00B8 */ nop
/* 00BC */ bc1f   .LD8
/* 00C0 */ nop
/* 00C4 */ mtc1   $zero, $f4
/* 00C8 */ sb     $zero, 0x92($v0)
/* 00CC */ jr     $ra
/* 00D0 */ swc1   $f4, 0x98($v0)
/* 00D4 */ sb     $a0, 0x92($v0)
.LD8:
/* 00D8 */ jr     $ra
/* 00DC */ nop

# export 3
glabel EWTrobotpatrolB_print
/* 00E0 */ lui    $gp, 0x0
/* 00E4 */ ori    $gp, $gp, 0x0
/* 00E8 */ nop
/* 00EC */ addiu  $sp, $sp, -0x28
/* 00F0 */ sw     $ra, 0x24($sp)
/* 00F4 */ sw     $gp, 0x20($sp)
/* 00F8 */ lb     $t6, 0x3F($sp)
/* 00FC */ lw     $t7, 0x38($sp)
/* 0100 */ lui    $at, 0x3F80
/* 0104 */ beql   $t6, $zero, .L128
/* 0108 */ lw     $ra, 0x24($sp)
/* 010C */ lw     $t9, GOT_objDrawModel($gp)
/* 0110 */ mtc1   $at, $f18
/* 0114 */ sw     $t7, 0x10($sp)
/* 0118 */ jalr   $t9
/* 011C */ swc1   $f18, 0x14($sp)
/* 0120 */ lw     $gp, 0x20($sp)
/* 0124 */ lw     $ra, 0x24($sp)
.L128:
/* 0128 */ addiu  $sp, $sp, 0x28
/* 012C */ jr     $ra
/* 0130 */ nop

# export 4
glabel EWTrobotpatrolB_free
/* 0134 */ lui    $gp, 0x0
/* 0138 */ ori    $gp, $gp, 0x0
/* 013C */ nop
/* 0140 */ addiu  $sp, $sp, -0x28
/* 0144 */ sw     $ra, 0x24($sp)
/* 0148 */ sw     $gp, 0x20($sp)
/* 014C */ sw     $s2, 0x1C($sp)
/* 0150 */ sw     $s1, 0x18($sp)
/* 0154 */ sw     $s0, 0x14($sp)
/* 0158 */ bnez   $a1, .L194
/* 015C */ lw     $v0, 0xB8($a0)
/* 0160 */ or     $s0, $zero, $zero
/* 0164 */ or     $s1, $v0, $zero
/* 0168 */ addiu  $s2, $zero, 0x30
.L16C:
/* 016C */ lw     $a0, 0x0($s1)
/* 0170 */ beql   $a0, $zero, .L18C
/* 0174 */ addiu  $s0, $s0, 0x4
/* 0178 */ lw     $t9, GOT_objFreeObject($gp)
/* 017C */ jalr   $t9
/* 0180 */ nop
/* 0184 */ lw     $gp, 0x20($sp)
/* 0188 */ addiu  $s0, $s0, 0x4
.L18C:
/* 018C */ bne    $s0, $s2, .L16C
/* 0190 */ addiu  $s1, $s1, 0x4
.L194:
/* 0194 */ lw     $ra, 0x24($sp)
/* 0198 */ lw     $s0, 0x14($sp)
/* 019C */ lw     $s1, 0x18($sp)
/* 01A0 */ lw     $s2, 0x1C($sp)
/* 01A4 */ jr     $ra
/* 01A8 */ addiu  $sp, $sp, 0x28

# export 5
glabel EWTrobotpatrolB_getModelFlags
/* 01AC */ sw     $a0, 0x0($sp)
/* 01B0 */ or     $v0, $zero, $zero
/* 01B4 */ jr     $ra
/* 01B8 */ nop

# export 6
glabel EWTrobotpatrolB_getStateSize
/* 01BC */ sw     $a0, 0x0($sp)
/* 01C0 */ sw     $a1, 0x4($sp)
/* 01C4 */ addiu  $v0, $zero, 0x9C
/* 01C8 */ jr     $ra
/* 01CC */ nop

# Creates an EWTrobotpatrol at a curve point and registers for its reports. No caller.
glabel EWTrobotpatrolB_spawnRobot
/* 01D0 */ lui    $gp, 0x0
/* 01D4 */ ori    $gp, $gp, 0x0
/* 01D8 */ nop
/* 01DC */ addiu  $sp, $sp, -0x40
/* 01E0 */ sw     $s0, 0x1C($sp)
/* 01E4 */ or     $s0, $a0, $zero
/* 01E8 */ sw     $ra, 0x24($sp)
/* 01EC */ sw     $gp, 0x20($sp)
/* 01F0 */ sw     $a1, 0x44($sp)
/* 01F4 */ lw     $a2, 0xB8($s0)
/* 01F8 */ lw     $t1, 0x4C($s0)
/* 01FC */ or     $v0, $zero, $zero
/* 0200 */ lw     $t6, 0x0($a2)
/* 0204 */ addiu  $a0, $zero, 0x1C
/* 0208 */ addiu  $a1, $zero, 0x45
/* 020C */ beqz   $t6, .L228
/* 0210 */ or     $v1, $a2, $zero
/* 0214 */ lw     $t7, 0x4($v1)
.L218:
/* 0218 */ addiu  $v0, $v0, 0x1
/* 021C */ addiu  $v1, $v1, 0x4
/* 0220 */ bnel   $t7, $zero, .L218
/* 0224 */ lw     $t7, 0x4($v1)
.L228:
/* 0228 */ lw     $t9, GOT_objNewPlacement($gp)
/* 022C */ sll    $t8, $v0, 2
/* 0230 */ addu   $v1, $a2, $t8
/* 0234 */ sw     $v1, 0x28($sp)
/* 0238 */ jalr   $t9
/* 023C */ sw     $t1, 0x38($sp)
/* 0240 */ lw     $t1, 0x38($sp)
/* 0244 */ lw     $gp, 0x20($sp)
/* 0248 */ lw     $t0, 0x44($sp)
/* 024C */ lbu    $t9, 0x3($t1)
/* 0250 */ addiu  $t2, $zero, 0x2
/* 0254 */ sb     $t2, 0x4($v0)
/* 0258 */ sb     $t9, 0x3($v0)
/* 025C */ lbu    $t3, 0x1A($t1)
/* 0260 */ or     $a0, $v0, $zero
/* 0264 */ addiu  $a1, $zero, 0x5
/* 0268 */ sb     $t3, 0x7($v0)
/* 026C */ lwc1   $f4, 0x8($t0)
/* 0270 */ addiu  $a2, $zero, -0x1
/* 0274 */ addiu  $a3, $zero, -0x1
/* 0278 */ swc1   $f4, 0x8($v0)
/* 027C */ lwc1   $f6, 0xC($t0)
/* 0280 */ swc1   $f6, 0xC($v0)
/* 0284 */ lwc1   $f8, 0x10($t0)
/* 0288 */ swc1   $f8, 0x10($v0)
/* 028C */ lw     $t9, GOT_objSetupObject($gp)
/* 0290 */ lw     $t4, 0x30($s0)
/* 0294 */ jalr   $t9
/* 0298 */ sw     $t4, 0x10($sp)
/* 029C */ lw     $v1, 0x28($sp)
/* 02A0 */ lw     $gp, 0x20($sp)
/* 02A4 */ sw     $v0, 0x30($sp)
/* 02A8 */ sw     $v0, 0x0($v1)
/* 02AC */ lw     $t5, 0x68($v0)
/* 02B0 */ lw     $a2, GOT_text($gp)
/* 02B4 */ or     $a0, $v0, $zero
/* 02B8 */ lw     $t6, 0x0($t5)
/* 02BC */ or     $a1, $s0, $zero
/* 02C0 */ addiu  $a2, $a2, %lo(EWTrobotpatrolB_robotCallback)
/* 02C4 */ lw     $t9, 0x20($t6)
/* 02C8 */ jalr   $t9
/* 02CC */ nop
/* 02D0 */ lw     $gp, 0x20($sp)
/* 02D4 */ lw     $t7, 0x44($sp)
/* 02D8 */ or     $a0, $s0, $zero
/* 02DC */ lw     $t9, GOT_text($gp)
/* 02E0 */ lw     $a1, 0x30($sp)
/* 02E4 */ lw     $a2, 0x14($t7)
/* 02E8 */ addiu  $t9, $t9, %lo(EWTrobotpatrolB_sendToRandom)
/* 02EC */ jalr   $t9
/* 02F0 */ nop
/* 02F4 */ lw     $gp, 0x20($sp)
/* 02F8 */ lw     $ra, 0x24($sp)
/* 02FC */ lw     $s0, 0x1C($sp)
/* 0300 */ addiu  $sp, $sp, 0x40
/* 0304 */ jr     $ra
/* 0308 */ nop

# A robot arrived: next point at random, or towards the player during an alarm; 1 = alarm.
glabel EWTrobotpatrolB_robotCallback
/* 030C */ lui    $gp, 0x0
/* 0310 */ ori    $gp, $gp, 0x0
/* 0314 */ nop
/* 0318 */ addiu  $sp, $sp, -0x20
/* 031C */ sw     $ra, 0x1C($sp)
/* 0320 */ sw     $gp, 0x18($sp)
/* 0324 */ bnez   $a2, .L37C
/* 0328 */ lw     $v0, 0xB8($a0)
/* 032C */ lbu    $t6, 0x91($v0)
/* 0330 */ bnez   $t6, .L344
/* 0334 */ nop
/* 0338 */ lbu    $t7, 0x92($v0)
/* 033C */ beqz   $t7, .L360
/* 0340 */ nop
.L344:
/* 0344 */ lw     $t9, GOT_text($gp)
/* 0348 */ or     $a2, $a3, $zero
/* 034C */ addiu  $t9, $t9, %lo(EWTrobotpatrolB_sendToPlayer)
/* 0350 */ jalr   $t9
/* 0354 */ nop
/* 0358 */ b      .L394
/* 035C */ lw     $gp, 0x18($sp)
.L360:
/* 0360 */ lw     $t9, GOT_text($gp)
/* 0364 */ or     $a2, $a3, $zero
/* 0368 */ addiu  $t9, $t9, %lo(EWTrobotpatrolB_sendToRandom)
/* 036C */ jalr   $t9
/* 0370 */ nop
/* 0374 */ b      .L394
/* 0378 */ lw     $gp, 0x18($sp)
.L37C:
/* 037C */ addiu  $at, $zero, 0x1
/* 0380 */ bnel   $a2, $at, .L398
/* 0384 */ lw     $ra, 0x1C($sp)
/* 0388 */ lh     $t8, 0x94($v0)
/* 038C */ addiu  $t9, $t8, 0x1
/* 0390 */ sh     $t9, 0x94($v0)
.L394:
/* 0394 */ lw     $ra, 0x1C($sp)
.L398:
/* 0398 */ addiu  $sp, $sp, 0x20
/* 039C */ jr     $ra
/* 03A0 */ nop

# Sends a robot to one of the neighbours of its curve point.
glabel EWTrobotpatrolB_sendToRandom
/* 03A4 */ lui    $gp, 0x0
/* 03A8 */ ori    $gp, $gp, 0x0
/* 03AC */ nop
/* 03B0 */ addiu  $sp, $sp, -0x28
/* 03B4 */ sw     $ra, 0x1C($sp)
/* 03B8 */ sw     $gp, 0x18($sp)
/* 03BC */ sw     $a1, 0x2C($sp)
/* 03C0 */ lw     $t9, GOT_text($gp)
/* 03C4 */ or     $a1, $a2, $zero
/* 03C8 */ sb     $zero, 0x23($sp)
/* 03CC */ addiu  $t9, $t9, %lo(EWTrobotpatrolB_findPoint)
/* 03D0 */ jalr   $t9
/* 03D4 */ nop
/* 03D8 */ lw     $t6, 0x20($v0)
/* 03DC */ addiu  $a0, $zero, -0x1
/* 03E0 */ lw     $gp, 0x18($sp)
/* 03E4 */ lbu    $a3, 0x23($sp)
/* 03E8 */ beq    $a0, $t6, .L41C
/* 03EC */ or     $a2, $v0, $zero
/* 03F0 */ addiu  $a1, $zero, 0x3
/* 03F4 */ addiu  $a3, $a3, 0x1
.L3F8:
/* 03F8 */ andi   $t7, $a3, 0xFF
/* 03FC */ sll    $t8, $t7, 2
/* 0400 */ addu   $t9, $v0, $t8
/* 0404 */ lw     $t0, 0x20($t9)
/* 0408 */ or     $a3, $t7, $zero
/* 040C */ beq    $a0, $t0, .L41C
/* 0410 */ nop
/* 0414 */ bnel   $a1, $t7, .L3F8
/* 0418 */ addiu  $a3, $a3, 0x1
.L41C:
/* 041C */ lw     $t9, GOT_mathRnd($gp)
/* 0420 */ or     $a0, $zero, $zero
/* 0424 */ or     $a1, $a3, $zero
/* 0428 */ jalr   $t9
/* 042C */ sw     $a2, 0x24($sp)
/* 0430 */ lw     $a0, 0x2C($sp)
/* 0434 */ lw     $a2, 0x24($sp)
/* 0438 */ sll    $t1, $v0, 2
/* 043C */ lw     $t3, 0x68($a0)
/* 0440 */ addu   $t2, $a2, $t1
/* 0444 */ lw     $a1, 0x1C($t2)
/* 0448 */ lw     $t4, 0x0($t3)
/* 044C */ lw     $gp, 0x18($sp)
/* 0450 */ lw     $t9, 0x24($t4)
/* 0454 */ jalr   $t9
/* 0458 */ nop
/* 045C */ lw     $gp, 0x18($sp)
/* 0460 */ lw     $ra, 0x1C($sp)
/* 0464 */ addiu  $sp, $sp, 0x28
/* 0468 */ jr     $ra
/* 046C */ nop

# Compares the ways over the four neighbours and sends the robot the shortest one.
glabel EWTrobotpatrolB_sendToPlayer
/* 0470 */ lui    $gp, 0x0
/* 0474 */ ori    $gp, $gp, 0x0
/* 0478 */ nop
/* 047C */ addiu  $sp, $sp, -0x68
/* 0480 */ sw     $s0, 0x14($sp)
/* 0484 */ or     $s0, $a0, $zero
/* 0488 */ sw     $ra, 0x2C($sp)
/* 048C */ sw     $gp, 0x28($sp)
/* 0490 */ sw     $s4, 0x24($sp)
/* 0494 */ sw     $s3, 0x20($sp)
/* 0498 */ sw     $s2, 0x1C($sp)
/* 049C */ sw     $s1, 0x18($sp)
/* 04A0 */ sw     $a1, 0x6C($sp)
/* 04A4 */ lw     $t9, GOT_text($gp)
/* 04A8 */ lw     $s1, 0xB8($s0)
/* 04AC */ or     $a0, $s0, $zero
/* 04B0 */ addiu  $t9, $t9, %lo(EWTrobotpatrolB_findPoint)
/* 04B4 */ jalr   $t9
/* 04B8 */ or     $a1, $a2, $zero
/* 04BC */ lw     $gp, 0x28($sp)
/* 04C0 */ or     $s4, $v0, $zero
/* 04C4 */ lw     $t9, GOT_objGetPlayer($gp)
/* 04C8 */ jalr   $t9
/* 04CC */ nop
/* 04D0 */ lw     $gp, 0x28($sp)
/* 04D4 */ addiu  $a0, $sp, 0x58
/* 04D8 */ addiu  $a1, $s1, 0x30
/* 04DC */ lw     $t9, GOT_text($gp)
/* 04E0 */ or     $a2, $v0, $zero
/* 04E4 */ addiu  $t9, $t9, %lo(EWTrobotpatrolB_findTwoNearest)
/* 04E8 */ jalr   $t9
/* 04EC */ nop
/* 04F0 */ lw     $gp, 0x28($sp)
/* 04F4 */ lw     $v0, 0x58($sp)
/* 04F8 */ lw     $t6, 0x5C($sp)
/* 04FC */ lw     $at, GOT_bss($gp)
/* 0500 */ or     $s1, $s4, $zero
/* 0504 */ addiu  $s3, $sp, 0x58
/* 0508 */ sw     $s4, %lo(bss_0)($at)
/* 050C */ lw     $at, GOT_bss($gp)
/* 0510 */ addiu  $s2, $zero, -0x1
/* 0514 */ bne    $s4, $v0, .L528
/* 0518 */ sw     $s0, %lo(bss_64)($at)
/* 051C */ lw     $at, GOT_bss($gp)
/* 0520 */ b      .L530
/* 0524 */ sw     $t6, %lo(bss_60)($at)
.L528:
/* 0528 */ lw     $at, GOT_bss($gp)
/* 052C */ sw     $v0, %lo(bss_60)($at)
.L530:
/* 0530 */ addiu  $s0, $sp, 0x50
.L534:
/* 0534 */ lw     $a2, 0x1C($s1)
/* 0538 */ beql   $s2, $a2, .L568
/* 053C */ sh     $s2, 0x0($s0)
/* 0540 */ lw     $t9, GOT_text($gp)
/* 0544 */ addiu  $a0, $zero, 0x1
/* 0548 */ or     $a1, $s4, $zero
/* 054C */ addiu  $t9, $t9, %lo(EWTrobotpatrolB_findRouteCost)
/* 0550 */ jalr   $t9
/* 0554 */ addiu  $a3, $zero, 0x1
/* 0558 */ lw     $gp, 0x28($sp)
/* 055C */ b      .L568
/* 0560 */ sh     $v0, 0x0($s0)
/* 0564 */ sh     $s2, 0x0($s0)
.L568:
/* 0568 */ addiu  $s0, $s0, 0x2
/* 056C */ sltu   $at, $s0, $s3
/* 0570 */ bnez   $at, .L534
/* 0574 */ addiu  $s1, $s1, 0x4
/* 0578 */ lh     $a0, 0x50($sp)
/* 057C */ or     $a2, $zero, $zero
/* 0580 */ addiu  $v1, $zero, 0x1
/* 0584 */ addiu  $s0, $sp, 0x52
/* 0588 */ addiu  $a1, $zero, 0x4
.L58C:
/* 058C */ lh     $v0, 0x0($s0)
/* 0590 */ beql   $s2, $v0, .L5BC
/* 0594 */ addiu  $v1, $v1, 0x1
/* 0598 */ beq    $a0, $s2, .L5A8
/* 059C */ slt    $at, $v0, $a0
/* 05A0 */ beql   $at, $zero, .L5BC
/* 05A4 */ addiu  $v1, $v1, 0x1
.L5A8:
/* 05A8 */ sll    $a0, $v0, 16
/* 05AC */ sra    $t7, $a0, 16
/* 05B0 */ or     $a0, $t7, $zero
/* 05B4 */ or     $a2, $v1, $zero
/* 05B8 */ addiu  $v1, $v1, 0x1
.L5BC:
/* 05BC */ bne    $v1, $a1, .L58C
/* 05C0 */ addiu  $s0, $s0, 0x2
/* 05C4 */ lw     $a0, 0x6C($sp)
/* 05C8 */ sll    $t8, $a2, 2
/* 05CC */ addu   $t9, $s4, $t8
/* 05D0 */ lw     $t0, 0x68($a0)
/* 05D4 */ lw     $a1, 0x1C($t9)
/* 05D8 */ lw     $t1, 0x0($t0)
/* 05DC */ lw     $t9, 0x24($t1)
/* 05E0 */ jalr   $t9
/* 05E4 */ nop
/* 05E8 */ lw     $gp, 0x28($sp)
/* 05EC */ lw     $ra, 0x2C($sp)
/* 05F0 */ lw     $s0, 0x14($sp)
/* 05F4 */ lw     $s1, 0x18($sp)
/* 05F8 */ lw     $s2, 0x1C($sp)
/* 05FC */ lw     $s3, 0x20($sp)
/* 0600 */ lw     $s4, 0x24($sp)
/* 0604 */ jr     $ra
/* 0608 */ addiu  $sp, $sp, 0x68

# Recursive search over at most five more points for the point nearest to the player.
glabel EWTrobotpatrolB_findRouteCost
/* 060C */ lui    $gp, 0x0
/* 0610 */ ori    $gp, $gp, 0x0
/* 0614 */ nop
/* 0618 */ addiu  $sp, $sp, -0x58
/* 061C */ sw     $s7, 0x34($sp)
/* 0620 */ sw     $s6, 0x30($sp)
/* 0624 */ sw     $s4, 0x28($sp)
/* 0628 */ or     $s4, $a0, $zero
/* 062C */ or     $s6, $a3, $zero
/* 0630 */ or     $s7, $a1, $zero
/* 0634 */ sw     $ra, 0x3C($sp)
/* 0638 */ sw     $gp, 0x38($sp)
/* 063C */ sw     $s5, 0x2C($sp)
/* 0640 */ sw     $s3, 0x24($sp)
/* 0644 */ sw     $s2, 0x20($sp)
/* 0648 */ sw     $s1, 0x1C($sp)
/* 064C */ sw     $s0, 0x18($sp)
/* 0650 */ lw     $t9, GOT_text($gp)
/* 0654 */ lw     $a0, GOT_bss($gp)
/* 0658 */ or     $a1, $a2, $zero
/* 065C */ addiu  $t9, $t9, %lo(EWTrobotpatrolB_findPoint)
/* 0660 */ jalr   $t9
/* 0664 */ lw     $a0, %lo(bss_64)($a0)
/* 0668 */ lw     $gp, 0x38($sp)
/* 066C */ addiu  $s5, $sp, 0x4C
/* 0670 */ or     $s3, $v0, $zero
/* 0674 */ lw     $t6, GOT_data($gp)
/* 0678 */ lw     $t0, GOT_bss($gp)
/* 067C */ or     $s0, $zero, $zero
/* 0680 */ addiu  $t6, $t6, %lo(data_0)
/* 0684 */ lw     $at, 0x0($t6)
/* 0688 */ or     $s1, $zero, $zero
/* 068C */ sw     $at, 0x0($s5)
/* 0690 */ lhu    $at, 0x4($t6)
/* 0694 */ sh     $at, 0x4($s5)
/* 0698 */ lw     $t0, %lo(bss_60)($t0)
/* 069C */ addiu  $at, $zero, 0x6
/* 06A0 */ bne    $v0, $t0, .L6E8
/* 06A4 */ nop
/* 06A8 */ lw     $a0, 0x14($s7)
/* 06AC */ lw     $t1, 0x1C($v0)
/* 06B0 */ beql   $a0, $t1, .L6DC
/* 06B4 */ sll    $t8, $s0, 1
/* 06B8 */ addiu  $s0, $s0, 0x1
.L6BC:
/* 06BC */ andi   $t2, $s0, 0xFF
/* 06C0 */ sll    $t3, $t2, 2
/* 06C4 */ addu   $t4, $s3, $t3
/* 06C8 */ lw     $t5, 0x1C($t4)
/* 06CC */ or     $s0, $t2, $zero
/* 06D0 */ bnel   $a0, $t5, .L6BC
/* 06D4 */ addiu  $s0, $s0, 0x1
/* 06D8 */ sll    $t8, $s0, 1
.L6DC:
/* 06DC */ addu   $t7, $s3, $t8
/* 06E0 */ b      .L860
/* 06E4 */ lh     $v0, 0x34($t7)
.L6E8:
/* 06E8 */ bne    $s6, $at, .L6F8
/* 06EC */ sll    $t2, $s4, 2
/* 06F0 */ b      .L860
/* 06F4 */ addiu  $v0, $zero, -0x1
.L6F8:
/* 06F8 */ blez   $s4, .L738
/* 06FC */ nop
/* 0700 */ lw     $v1, GOT_bss($gp)
/* 0704 */ addiu  $v1, $v1, %lo(bss_0)
.L708:
/* 0708 */ sll    $t6, $s0, 2
/* 070C */ addu   $t9, $v1, $t6
/* 0710 */ lw     $t0, 0x0($t9)
/* 0714 */ addiu  $s0, $s0, 0x1
/* 0718 */ andi   $t1, $s0, 0xFF
/* 071C */ bne    $v0, $t0, .L72C
/* 0720 */ slt    $at, $t1, $s4
/* 0724 */ b      .L860
/* 0728 */ addiu  $v0, $zero, -0x1
.L72C:
/* 072C */ bnez   $at, .L708
/* 0730 */ or     $s0, $t1, $zero
/* 0734 */ or     $s0, $zero, $zero
.L738:
/* 0738 */ lw     $v1, GOT_bss($gp)
/* 073C */ addiu  $s4, $s4, 0x1
/* 0740 */ addiu  $s2, $zero, -0x1
/* 0744 */ addiu  $v1, $v1, %lo(bss_0)
/* 0748 */ addu   $t3, $v1, $t2
/* 074C */ sw     $v0, 0x0($t3)
.L750:
/* 0750 */ sll    $t4, $s0, 2
/* 0754 */ addu   $t5, $s3, $t4
/* 0758 */ lw     $a2, 0x1C($t5)
/* 075C */ lw     $t8, 0x14($s7)
/* 0760 */ beql   $t8, $a2, .L7A8
/* 0764 */ addiu  $s0, $s0, 0x1
/* 0768 */ beql   $s2, $a2, .L7A8
/* 076C */ addiu  $s0, $s0, 0x1
/* 0770 */ lw     $t9, GOT_text($gp)
/* 0774 */ or     $a0, $s4, $zero
/* 0778 */ or     $a1, $s3, $zero
/* 077C */ addiu  $t9, $t9, %lo(EWTrobotpatrolB_findRouteCost)
/* 0780 */ jalr   $t9
/* 0784 */ addiu  $a3, $s6, 0x1
/* 0788 */ sll    $t7, $s1, 1
/* 078C */ addiu  $s1, $s1, 0x1
/* 0790 */ addu   $t6, $s5, $t7
/* 0794 */ lw     $gp, 0x38($sp)
/* 0798 */ andi   $t9, $s1, 0xFF
/* 079C */ sh     $v0, 0x0($t6)
/* 07A0 */ or     $s1, $t9, $zero
/* 07A4 */ addiu  $s0, $s0, 0x1
.L7A8:
/* 07A8 */ andi   $t0, $s0, 0xFF
/* 07AC */ slti   $at, $t0, 0x4
/* 07B0 */ bnez   $at, .L750
/* 07B4 */ or     $s0, $t0, $zero
/* 07B8 */ lh     $v1, 0x4C($sp)
/* 07BC */ addiu  $s0, $zero, 0x1
.L7C0:
/* 07C0 */ sll    $t1, $s0, 1
/* 07C4 */ addu   $t2, $s5, $t1
/* 07C8 */ lh     $v0, 0x0($t2)
/* 07CC */ addiu  $s0, $s0, 0x1
/* 07D0 */ andi   $t4, $s0, 0xFF
/* 07D4 */ beql   $s2, $v0, .L7FC
/* 07D8 */ slti   $at, $t4, 0x3
/* 07DC */ beq    $v1, $s2, .L7EC
/* 07E0 */ slt    $at, $v0, $v1
/* 07E4 */ beql   $at, $zero, .L7FC
/* 07E8 */ slti   $at, $t4, 0x3
.L7EC:
/* 07EC */ sll    $v1, $v0, 16
/* 07F0 */ sra    $t3, $v1, 16
/* 07F4 */ or     $v1, $t3, $zero
/* 07F8 */ slti   $at, $t4, 0x3
.L7FC:
/* 07FC */ bnez   $at, .L7C0
/* 0800 */ or     $s0, $t4, $zero
/* 0804 */ bnel   $v1, $s2, .L818
/* 0808 */ lw     $a0, 0x14($s7)
/* 080C */ b      .L860
/* 0810 */ addiu  $v0, $zero, -0x1
/* 0814 */ lw     $a0, 0x14($s7)
.L818:
/* 0818 */ lw     $t5, 0x1C($s3)
/* 081C */ or     $s0, $zero, $zero
/* 0820 */ beql   $a0, $t5, .L84C
/* 0824 */ sll    $t0, $s0, 1
/* 0828 */ addiu  $s0, $s0, 0x1
.L82C:
/* 082C */ andi   $t8, $s0, 0xFF
/* 0830 */ sll    $t7, $t8, 2
/* 0834 */ addu   $t6, $s3, $t7
/* 0838 */ lw     $t9, 0x1C($t6)
/* 083C */ or     $s0, $t8, $zero
/* 0840 */ bnel   $a0, $t9, .L82C
/* 0844 */ addiu  $s0, $s0, 0x1
/* 0848 */ sll    $t0, $s0, 1
.L84C:
/* 084C */ addu   $t1, $s3, $t0
/* 0850 */ lh     $t2, 0x34($t1)
/* 0854 */ addu   $v0, $t2, $v1
/* 0858 */ sll    $t3, $v0, 16
/* 085C */ sra    $v0, $t3, 16
.L860:
/* 0860 */ lw     $ra, 0x3C($sp)
/* 0864 */ lw     $s0, 0x18($sp)
/* 0868 */ lw     $s1, 0x1C($sp)
/* 086C */ lw     $s2, 0x20($sp)
/* 0870 */ lw     $s3, 0x24($sp)
/* 0874 */ lw     $s4, 0x28($sp)
/* 0878 */ lw     $s5, 0x2C($sp)
/* 087C */ lw     $s6, 0x30($sp)
/* 0880 */ lw     $s7, 0x34($sp)
/* 0884 */ jr     $ra
/* 0888 */ addiu  $sp, $sp, 0x58

# Collects up to 24 connected curve points and sorts them by id. No caller.
glabel EWTrobotpatrolB_loadNetwork
/* 088C */ lui    $gp, 0x0
/* 0890 */ ori    $gp, $gp, 0x0
/* 0894 */ nop
/* 0898 */ addiu  $sp, $sp, -0x60
/* 089C */ sw     $ra, 0x34($sp)
/* 08A0 */ sw     $gp, 0x30($sp)
/* 08A4 */ sw     $s3, 0x2C($sp)
/* 08A8 */ sw     $s2, 0x28($sp)
/* 08AC */ sw     $s1, 0x24($sp)
/* 08B0 */ sw     $s0, 0x20($sp)
/* 08B4 */ addiu  $a3, $sp, 0x54
/* 08B8 */ lw     $t6, GOT_data($gp)
/* 08BC */ or     $s0, $zero, $zero
/* 08C0 */ addiu  $t4, $zero, 0x1
/* 08C4 */ addiu  $t6, $t6, %lo(data_8)
/* 08C8 */ lw     $at, 0x0($t6)
/* 08CC */ addiu  $t5, $zero, -0x1
/* 08D0 */ sw     $at, 0x0($a3)
/* 08D4 */ lw     $s1, 0xB8($a0)
.L8D8:
/* 08D8 */ sll    $t0, $s0, 2
/* 08DC */ addiu  $s0, $s0, 0x1
/* 08E0 */ sll    $t2, $s0, 24
/* 08E4 */ sra    $s0, $t2, 24
/* 08E8 */ slti   $at, $s0, 0x18
/* 08EC */ addu   $t1, $s1, $t0
/* 08F0 */ bnez   $at, .L8D8
/* 08F4 */ sw     $zero, 0x30($t1)
/* 08F8 */ lw     $s0, GOT_gDLL_curves($gp)
/* 08FC */ lwc1   $f12, 0xC($a0)
/* 0900 */ lwc1   $f14, 0x10($a0)
/* 0904 */ lw     $t8, 0x0($s0)
/* 0908 */ lw     $a2, 0x14($a0)
/* 090C */ sw     $t5, 0x14($sp)
/* 0910 */ sw     $t4, 0x10($sp)
/* 0914 */ lw     $t7, 0x0($t8)
/* 0918 */ lw     $t9, 0x14($t7)  # gDLL_curves[4]
/* 091C */ jalr   $t9
/* 0920 */ nop
/* 0924 */ lw     $t6, 0x0($s0)
/* 0928 */ lw     $gp, 0x30($sp)
/* 092C */ or     $s2, $v0, $zero
/* 0930 */ lw     $t0, 0x0($t6)
/* 0934 */ or     $a0, $v0, $zero
/* 0938 */ lw     $t9, 0x1C($t0)  # gDLL_curves[6]
/* 093C */ jalr   $t9
/* 0940 */ nop
/* 0944 */ lw     $gp, 0x30($sp)
/* 0948 */ addiu  $s3, $zero, -0x1
/* 094C */ beq    $s2, $s3, .LA44
/* 0950 */ sw     $v0, 0x30($s1)
/* 0954 */ beqz   $v0, .LA44
/* 0958 */ addiu  $t2, $zero, 0x1
/* 095C */ sb     $t2, 0x90($s1)
/* 0960 */ or     $s0, $zero, $zero
/* 0964 */ lw     $t3, 0x30($s1)
.L968:
/* 0968 */ sll    $t4, $s0, 2
/* 096C */ addiu  $a0, $s1, 0x30
/* 0970 */ addu   $t5, $t3, $t4
/* 0974 */ lw     $a3, 0x1C($t5)
/* 0978 */ addiu  $a1, $s1, 0x90
/* 097C */ beql   $s3, $a3, .L9A4
/* 0980 */ addiu  $s0, $s0, 0x1
/* 0984 */ lw     $t9, GOT_text($gp)
/* 0988 */ addiu  $t8, $zero, 0x1
/* 098C */ sw     $t8, 0x10($sp)
/* 0990 */ addiu  $t9, $t9, %lo(EWTrobotpatrolB_addPoint)
/* 0994 */ jalr   $t9
/* 0998 */ or     $a2, $s2, $zero
/* 099C */ lw     $gp, 0x30($sp)
/* 09A0 */ addiu  $s0, $s0, 0x1
.L9A4:
/* 09A4 */ sll    $t7, $s0, 24
/* 09A8 */ sra    $s0, $t7, 24
/* 09AC */ slti   $at, $s0, 0x4
/* 09B0 */ bnel   $at, $zero, .L968
/* 09B4 */ lw     $t3, 0x30($s1)
/* 09B8 */ lbu    $v0, 0x90($s1)
/* 09BC */ or     $s0, $zero, $zero
/* 09C0 */ addiu  $a0, $v0, -0x1
/* 09C4 */ blez   $a0, .LA44
/* 09C8 */ addiu  $v1, $v0, -0x2
.L9CC:
/* 09CC */ sll    $t0, $v1, 24
/* 09D0 */ sra    $t9, $t0, 24
/* 09D4 */ slt    $at, $t9, $s0
/* 09D8 */ bnez   $at, .LA2C
/* 09DC */ or     $v1, $t9, $zero
/* 09E0 */ sll    $t1, $v1, 2
.L9E4:
/* 09E4 */ addu   $v0, $s1, $t1
/* 09E8 */ lw     $a1, 0x34($v0)
/* 09EC */ lw     $a2, 0x30($v0)
/* 09F0 */ addiu  $v1, $v1, -0x1
/* 09F4 */ lw     $t2, 0x14($a1)
/* 09F8 */ lw     $t3, 0x14($a2)
/* 09FC */ sll    $t4, $v1, 24
/* 0A00 */ sra    $v1, $t4, 24
/* 0A04 */ sltu   $at, $t2, $t3
/* 0A08 */ beql   $at, $zero, .LA1C
/* 0A0C */ slt    $at, $v1, $s0
/* 0A10 */ sw     $a1, 0x30($v0)
/* 0A14 */ sw     $a2, 0x34($v0)
/* 0A18 */ slt    $at, $v1, $s0
.LA1C:
/* 0A1C */ beql   $at, $zero, .L9E4
/* 0A20 */ sll    $t1, $v1, 2
/* 0A24 */ lbu    $v0, 0x90($s1)
/* 0A28 */ addiu  $a0, $v0, -0x1
.LA2C:
/* 0A2C */ addiu  $s0, $s0, 0x1
/* 0A30 */ sll    $t8, $s0, 24
/* 0A34 */ sra    $s0, $t8, 24
/* 0A38 */ slt    $at, $s0, $a0
/* 0A3C */ bnel   $at, $zero, .L9CC
/* 0A40 */ addiu  $v1, $v0, -0x2
.LA44:
/* 0A44 */ lw     $ra, 0x34($sp)
/* 0A48 */ lw     $s0, 0x20($sp)
/* 0A4C */ lw     $s1, 0x24($sp)
/* 0A50 */ lw     $s2, 0x28($sp)
/* 0A54 */ lw     $s3, 0x2C($sp)
/* 0A58 */ jr     $ra
/* 0A5C */ addiu  $sp, $sp, 0x60

# Adds a curve point and its neighbours to the list, recursive.
glabel EWTrobotpatrolB_addPoint
/* 0A60 */ lui    $gp, 0x0
/* 0A64 */ ori    $gp, $gp, 0x0
/* 0A68 */ nop
/* 0A6C */ addiu  $sp, $sp, -0x48
/* 0A70 */ sw     $fp, 0x40($sp)
/* 0A74 */ sw     $s7, 0x38($sp)
/* 0A78 */ sw     $s6, 0x34($sp)
/* 0A7C */ sw     $s5, 0x30($sp)
/* 0A80 */ or     $s5, $a1, $zero
/* 0A84 */ or     $s6, $a0, $zero
/* 0A88 */ or     $s7, $a3, $zero
/* 0A8C */ or     $fp, $a2, $zero
/* 0A90 */ sw     $ra, 0x44($sp)
/* 0A94 */ sw     $gp, 0x3C($sp)
/* 0A98 */ sw     $s4, 0x2C($sp)
/* 0A9C */ sw     $s3, 0x28($sp)
/* 0AA0 */ sw     $s2, 0x24($sp)
/* 0AA4 */ sw     $s1, 0x20($sp)
/* 0AA8 */ sw     $s0, 0x1C($sp)
/* 0AAC */ lw     $t6, GOT_gDLL_curves($gp)
/* 0AB0 */ or     $a0, $s7, $zero
/* 0AB4 */ lw     $t6, 0x0($t6)
/* 0AB8 */ lw     $t7, 0x0($t6)
/* 0ABC */ lw     $t9, 0x1C($t7)  # gDLL_curves[6]
/* 0AC0 */ jalr   $t9
/* 0AC4 */ nop
/* 0AC8 */ lw     $gp, 0x3C($sp)
/* 0ACC */ or     $a1, $v0, $zero
/* 0AD0 */ or     $s0, $zero, $zero
/* 0AD4 */ or     $v1, $s6, $zero
.LAD8:
/* 0AD8 */ lw     $t8, 0x0($v1)
/* 0ADC */ addiu  $s0, $s0, 0x4
/* 0AE0 */ slti   $at, $s0, 0x60
/* 0AE4 */ beql   $v0, $t8, .LB74
/* 0AE8 */ lw     $ra, 0x44($sp)
/* 0AEC */ bnez   $at, .LAD8
/* 0AF0 */ addiu  $v1, $v1, 0x4
/* 0AF4 */ lbu    $t0, 0x0($s5)
/* 0AF8 */ addiu  $at, $zero, 0x18
/* 0AFC */ or     $s0, $zero, $zero
/* 0B00 */ sll    $t1, $t0, 2
/* 0B04 */ addu   $t2, $s6, $t1
/* 0B08 */ sw     $v0, 0x0($t2)
/* 0B0C */ lbu    $t3, 0x0($s5)
/* 0B10 */ or     $s1, $a1, $zero
/* 0B14 */ addiu  $s3, $zero, 0x10
/* 0B18 */ addiu  $t4, $t3, 0x1
/* 0B1C */ sb     $t4, 0x0($s5)
/* 0B20 */ lbu    $s4, 0x5B($sp)
/* 0B24 */ addiu  $s2, $zero, -0x1
/* 0B28 */ beql   $s4, $at, .LB74
/* 0B2C */ lw     $ra, 0x44($sp)
.LB30:
/* 0B30 */ lw     $a3, 0x1C($s1)
/* 0B34 */ beql   $fp, $a3, .LB68
/* 0B38 */ addiu  $s0, $s0, 0x4
/* 0B3C */ beq    $s2, $a3, .LB64
/* 0B40 */ or     $a0, $s6, $zero
/* 0B44 */ lw     $t9, GOT_text($gp)
/* 0B48 */ addiu  $t5, $s4, 0x1
/* 0B4C */ sw     $t5, 0x10($sp)
/* 0B50 */ addiu  $t9, $t9, %lo(EWTrobotpatrolB_addPoint)
/* 0B54 */ or     $a1, $s5, $zero
/* 0B58 */ jalr   $t9
/* 0B5C */ or     $a2, $s7, $zero
/* 0B60 */ lw     $gp, 0x3C($sp)
.LB64:
/* 0B64 */ addiu  $s0, $s0, 0x4
.LB68:
/* 0B68 */ bne    $s0, $s3, .LB30
/* 0B6C */ addiu  $s1, $s1, 0x4
/* 0B70 */ lw     $ra, 0x44($sp)
.LB74:
/* 0B74 */ lw     $s0, 0x1C($sp)
/* 0B78 */ lw     $s1, 0x20($sp)
/* 0B7C */ lw     $s2, 0x24($sp)
/* 0B80 */ lw     $s3, 0x28($sp)
/* 0B84 */ lw     $s4, 0x2C($sp)
/* 0B88 */ lw     $s5, 0x30($sp)
/* 0B8C */ lw     $s6, 0x34($sp)
/* 0B90 */ lw     $s7, 0x38($sp)
/* 0B94 */ lw     $fp, 0x40($sp)
/* 0B98 */ jr     $ra
/* 0B9C */ addiu  $sp, $sp, 0x48

# The two curve points nearest to an object.
glabel EWTrobotpatrolB_findTwoNearest
/* 0BA0 */ lui    $gp, 0x0
/* 0BA4 */ ori    $gp, $gp, 0x0
/* 0BA8 */ nop
/* 0BAC */ addiu  $sp, $sp, -0x48
/* 0BB0 */ sw     $s4, 0x24($sp)
/* 0BB4 */ sw     $s3, 0x20($sp)
/* 0BB8 */ or     $s3, $a2, $zero
/* 0BBC */ or     $s4, $a1, $zero
/* 0BC0 */ sw     $ra, 0x2C($sp)
/* 0BC4 */ sw     $gp, 0x28($sp)
/* 0BC8 */ sw     $s2, 0x1C($sp)
/* 0BCC */ sw     $s1, 0x18($sp)
/* 0BD0 */ sw     $s0, 0x14($sp)
/* 0BD4 */ sw     $a0, 0x48($sp)
/* 0BD8 */ lw     $t9, GOT_text($gp)
/* 0BDC */ lw     $a0, 0x0($s4)
/* 0BE0 */ or     $a1, $s3, $zero
/* 0BE4 */ addiu  $t9, $t9, %lo(EWTrobotpatrolB_getDistance)
/* 0BE8 */ jalr   $t9
/* 0BEC */ nop
/* 0BF0 */ lw     $gp, 0x28($sp)
/* 0BF4 */ swc1   $f0, 0x30($sp)
/* 0BF8 */ lw     $a0, 0x4($s4)
/* 0BFC */ lw     $t9, GOT_text($gp)
/* 0C00 */ or     $a1, $s3, $zero
/* 0C04 */ addiu  $t9, $t9, %lo(EWTrobotpatrolB_getDistance)
/* 0C08 */ jalr   $t9
/* 0C0C */ nop
/* 0C10 */ lwc1   $f2, 0x30($sp)
/* 0C14 */ addiu  $t6, $zero, 0x1
/* 0C18 */ lw     $gp, 0x28($sp)
/* 0C1C */ c.lt.s $f0, $f2
/* 0C20 */ sw     $zero, 0x3C($sp)
/* 0C24 */ sw     $t6, 0x40($sp)
/* 0C28 */ swc1   $f0, 0x34($sp)
/* 0C2C */ bc1f   .LC48
/* 0C30 */ addiu  $s0, $zero, 0x2
/* 0C34 */ addiu  $t7, $zero, 0x1
/* 0C38 */ sw     $t7, 0x3C($sp)
/* 0C3C */ sw     $zero, 0x40($sp)
/* 0C40 */ swc1   $f0, 0x30($sp)
/* 0C44 */ swc1   $f2, 0x34($sp)
.LC48:
/* 0C48 */ addiu  $s1, $s4, 0x8
/* 0C4C */ addiu  $s2, $zero, 0x18
.LC50:
/* 0C50 */ lw     $a0, 0x0($s1)
/* 0C54 */ beql   $a0, $zero, .LCBC
/* 0C58 */ addiu  $s0, $s0, 0x1
/* 0C5C */ lw     $t9, GOT_text($gp)
/* 0C60 */ or     $a1, $s3, $zero
/* 0C64 */ addiu  $t9, $t9, %lo(EWTrobotpatrolB_getDistance)
/* 0C68 */ jalr   $t9
/* 0C6C */ nop
/* 0C70 */ lwc1   $f2, 0x30($sp)
/* 0C74 */ lw     $gp, 0x28($sp)
/* 0C78 */ lw     $t8, 0x3C($sp)
/* 0C7C */ c.lt.s $f0, $f2
/* 0C80 */ lwc1   $f14, 0x34($sp)
/* 0C84 */ bc1fl  .LCA4
/* 0C88 */ c.lt.s $f0, $f14
/* 0C8C */ sw     $t8, 0x40($sp)
/* 0C90 */ sw     $s0, 0x3C($sp)
/* 0C94 */ swc1   $f0, 0x30($sp)
/* 0C98 */ b      .LCB8
/* 0C9C */ swc1   $f2, 0x34($sp)
/* 0CA0 */ c.lt.s $f0, $f14
.LCA4:
/* 0CA4 */ nop
/* 0CA8 */ bc1fl  .LCBC
/* 0CAC */ addiu  $s0, $s0, 0x1
/* 0CB0 */ sw     $s0, 0x40($sp)
/* 0CB4 */ swc1   $f0, 0x34($sp)
.LCB8:
/* 0CB8 */ addiu  $s0, $s0, 0x1
.LCBC:
/* 0CBC */ bne    $s0, $s2, .LC50
/* 0CC0 */ addiu  $s1, $s1, 0x4
/* 0CC4 */ lw     $t9, 0x3C($sp)
/* 0CC8 */ lw     $v0, 0x48($sp)
/* 0CCC */ sll    $t0, $t9, 2
/* 0CD0 */ addu   $t1, $s4, $t0
/* 0CD4 */ lw     $t2, 0x0($t1)
/* 0CD8 */ sw     $t2, 0x0($v0)
/* 0CDC */ lw     $t3, 0x40($sp)
/* 0CE0 */ sll    $t4, $t3, 2
/* 0CE4 */ addu   $t5, $s4, $t4
/* 0CE8 */ lw     $t6, 0x0($t5)
/* 0CEC */ sw     $t6, 0x4($v0)
/* 0CF0 */ lw     $ra, 0x2C($sp)
/* 0CF4 */ lw     $s0, 0x14($sp)
/* 0CF8 */ lw     $s1, 0x18($sp)
/* 0CFC */ lw     $s2, 0x1C($sp)
/* 0D00 */ lw     $s3, 0x20($sp)
/* 0D04 */ lw     $s4, 0x24($sp)
/* 0D08 */ jr     $ra
/* 0D0C */ addiu  $sp, $sp, 0x48

# Distance between a curve point and an object.
glabel EWTrobotpatrolB_getDistance
/* 0D10 */ lui    $gp, 0x0
/* 0D14 */ ori    $gp, $gp, 0x0
/* 0D18 */ nop
/* 0D1C */ addiu  $sp, $sp, -0x20
/* 0D20 */ sw     $ra, 0x1C($sp)
/* 0D24 */ sw     $gp, 0x18($sp)
/* 0D28 */ lwc1   $f4, 0x18($a1)
/* 0D2C */ lwc1   $f6, 0x8($a0)
/* 0D30 */ lwc1   $f8, 0x1C($a1)
/* 0D34 */ lwc1   $f10, 0xC($a0)
/* 0D38 */ sub.s  $f0, $f4, $f6
/* 0D3C */ lwc1   $f16, 0x20($a1)
/* 0D40 */ lwc1   $f18, 0x10($a0)
/* 0D44 */ sub.s  $f2, $f8, $f10
/* 0D48 */ mul.s  $f4, $f0, $f0
/* 0D4C */ lw     $t9, GOT_sqrtf($gp)
/* 0D50 */ sub.s  $f14, $f16, $f18
/* 0D54 */ mul.s  $f6, $f2, $f2
/* 0D58 */ add.s  $f8, $f4, $f6
/* 0D5C */ mul.s  $f10, $f14, $f14
/* 0D60 */ jalr   $t9
/* 0D64 */ add.s  $f12, $f8, $f10
/* 0D68 */ lw     $gp, 0x18($sp)
/* 0D6C */ lw     $ra, 0x1C($sp)
/* 0D70 */ addiu  $sp, $sp, 0x20
/* 0D74 */ jr     $ra
/* 0D78 */ nop

# Binary search for a curve point by its id.
glabel EWTrobotpatrolB_findPoint
/* 0D7C */ addiu  $sp, $sp, -0x8
/* 0D80 */ sw     $s0, 0x4($sp)
/* 0D84 */ or     $s0, $a1, $zero
/* 0D88 */ lw     $v0, 0xB8($a0)
/* 0D8C */ or     $t0, $zero, $zero
/* 0D90 */ lbu    $v1, 0x90($v0)
/* 0D94 */ addiu  $v1, $v1, -0x1
/* 0D98 */ andi   $a3, $v1, 0xFF
.LD9C:
/* 0D9C */ addu   $v1, $a3, $t0
/* 0DA0 */ sra    $t7, $v1, 1
/* 0DA4 */ andi   $t8, $t7, 0xFF
/* 0DA8 */ sll    $t9, $t8, 2
/* 0DAC */ addu   $t1, $v0, $t9
/* 0DB0 */ lw     $a1, 0x30($t1)
/* 0DB4 */ andi   $a0, $t7, 0xFF
/* 0DB8 */ addiu  $v1, $a0, -0x1
/* 0DBC */ lw     $a2, 0x14($a1)
/* 0DC0 */ sltu   $at, $a2, $s0
/* 0DC4 */ beql   $at, $zero, .LDDC
/* 0DC8 */ sltu   $at, $s0, $a2
/* 0DCC */ addiu  $a2, $a0, 0x1
/* 0DD0 */ b      .LD9C
/* 0DD4 */ andi   $t0, $a2, 0xFF
/* 0DD8 */ sltu   $at, $s0, $a2
.LDDC:
/* 0DDC */ beql   $at, $zero, .LDF0
/* 0DE0 */ lw     $s0, 0x4($sp)
/* 0DE4 */ b      .LD9C
/* 0DE8 */ andi   $a3, $v1, 0xFF
/* 0DEC */ lw     $s0, 0x4($sp)
.LDF0:
/* 0DF0 */ addiu  $sp, $sp, 0x8
/* 0DF4 */ jr     $ra
/* 0DF8 */ or     $v0, $a1, $zero
/* 0DFC */ nop

dll_rodata
ro_0:
    .asciz " Could Not find a nearest node "
    .balign 4
    .asciz " Could Not get Nearest node "
    .balign 4

dll_data
data_0:
    .word 0xFFFFFFFF
    .word 0xFFFF0000
data_8:
    .word 0x0000001E
    .word 0x00000000

dll_bss
bss_0: .space 0x60
bss_60: .space 0x4
bss_64: .space 0xC
