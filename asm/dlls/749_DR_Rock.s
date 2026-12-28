# DLL 749 (id 0x821C): DR_Rock (objects: DR_Rock, DR_HighPlatform)
# text 0xA50, rodata 0x10, data 0x0, bss 0x0
.include "dll.inc"

dll_header 10, 1, 0
dll_ctor   DR_Rock_ctor
dll_dtor   DR_Rock_dtor
dll_export DR_Rock_setup  # 0
dll_export DR_Rock_control  # 1
dll_export DR_Rock_update  # 2
dll_export DR_Rock_print  # 3
dll_export DR_Rock_free  # 4
dll_export DR_Rock_getModelFlags  # 5
dll_export DR_Rock_getStateSize  # 6
dll_export DR_Rock_drawOnJoint  # 7
dll_export DR_Rock_getSlot  # 8
dll_export DR_Rock_detach  # 9
dll_header_end

dll_got
got_import bitTableGet, 0x10
got_import objAddObjectType, 0x14
got_import D_8008C958, 0x18
got_import hitTrackGetHeights, 0x1C
got_import gDLL_partfx, 0x20
got_import objAddRider, 0x24
got_import mapSaveObjectPosition, 0x28
got_import sqrtf, 0x2C
got_import mathRnd, 0x30
got_import gDLL_amsfx, 0x34
got_import objDrawModel, 0x38
got_import objFreeObjectType, 0x3C
got_import arctan2f, 0x40
got_import objGetAttachPoint, 0x44
dll_gp_relocs
    .word DR_Rock_setup
    .word DR_Rock_control
    .word DR_Rock_print
    .word DR_Rock_free
    .word DR_Rock_drawOnJoint
    .word DR_Rock_seqCallback
dll_data_relocs
dll_got_end

dll_text

glabel DR_Rock_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel DR_Rock_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel DR_Rock_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x28
/* 0028 */ sw     $ra, 0x1C($sp)
/* 002C */ sw     $gp, 0x18($sp)
/* 0030 */ sw     $a1, 0x2C($sp)
/* 0034 */ sw     $a2, 0x30($sp)
/* 0038 */ or     $a3, $a0, $zero
/* 003C */ lw     $t6, 0x2C($sp)
/* 0040 */ lw     $t9, GOT_bitTableGet($gp)
/* 0044 */ lw     $v1, 0xB8($a3)
/* 0048 */ lh     $a0, 0x1E($t6)
/* 004C */ sw     $a3, 0x28($sp)
/* 0050 */ jalr   $t9
/* 0054 */ sw     $v1, 0x24($sp)
/* 0058 */ lw     $v1, 0x24($sp)
/* 005C */ sll    $t8, $v0, 5
/* 0060 */ lw     $a2, 0x2C($sp)
/* 0064 */ lbu    $t0, 0x14($v1)
/* 0068 */ andi   $t9, $t8, 0x20
/* 006C */ lw     $gp, 0x18($sp)
/* 0070 */ andi   $t1, $t0, 0xFFDF
/* 0074 */ lw     $a0, 0x28($sp)
/* 0078 */ or     $t2, $t9, $t1
/* 007C */ sb     $t2, 0x14($v1)
/* 0080 */ lb     $t3, 0x18($a2)
/* 0084 */ lw     $t8, GOT_text($gp)
/* 0088 */ addiu  $a1, $zero, 0x3A
/* 008C */ sll    $t4, $t3, 8
/* 0090 */ sh     $t4, 0x10($v1)
/* 0094 */ lh     $t5, 0x1A($a2)
/* 0098 */ addiu  $t8, $t8, %lo(DR_Rock_seqCallback)
/* 009C */ sll    $t6, $t5, 8
/* 00A0 */ sh     $t6, 0x12($v1)
/* 00A4 */ lh     $t7, 0x1C($a2)
/* 00A8 */ mtc1   $t7, $f4
/* 00AC */ nop
/* 00B0 */ cvt.s.w $f6, $f4
/* 00B4 */ swc1   $f6, 0xC($v1)
/* 00B8 */ sw     $t8, 0xBC($a0)
/* 00BC */ lw     $t9, GOT_objAddObjectType($gp)
/* 00C0 */ jalr   $t9
/* 00C4 */ nop
/* 00C8 */ lw     $t0, 0x30($sp)
/* 00CC */ lw     $gp, 0x18($sp)
/* 00D0 */ lw     $v1, 0x24($sp)
/* 00D4 */ bnez   $t0, .LF0
/* 00D8 */ lw     $a3, 0x28($sp)
/* 00DC */ lui    $at, 0x41A0
/* 00E0 */ mtc1   $at, $f10
/* 00E4 */ lwc1   $f8, 0x10($a3)
/* 00E8 */ add.s  $f16, $f8, $f10
/* 00EC */ swc1   $f16, 0x10($a3)
.LF0:
/* 00F0 */ lbu    $t9, 0x14($v1)
/* 00F4 */ ori    $t2, $t9, 0x40
/* 00F8 */ sb     $t2, 0x14($v1)
/* 00FC */ lw     $ra, 0x1C($sp)
/* 0100 */ jr     $ra
/* 0104 */ addiu  $sp, $sp, 0x28

# export 1
glabel DR_Rock_control
/* 0108 */ lui    $gp, 0x0
/* 010C */ ori    $gp, $gp, 0x0
/* 0110 */ nop
/* 0114 */ addiu  $sp, $sp, -0x70
/* 0118 */ sw     $s0, 0x24($sp)
/* 011C */ or     $s0, $a0, $zero
/* 0120 */ sw     $ra, 0x2C($sp)
/* 0124 */ sw     $gp, 0x28($sp)
/* 0128 */ lw     $t1, 0xB8($s0)
/* 012C */ lw     $v1, 0x4C($s0)
/* 0130 */ lw     $t6, 0x14($t1)
/* 0134 */ sll    $t8, $t6, 2
/* 0138 */ bgezl  $t8, .L180
/* 013C */ lb     $v0, 0x19($v1)
/* 0140 */ lw     $t9, GOT_bitTableGet($gp)
/* 0144 */ lh     $a0, 0x1E($v1)
/* 0148 */ sw     $t1, 0x6C($sp)
/* 014C */ jalr   $t9
/* 0150 */ sw     $v1, 0x68($sp)
/* 0154 */ lw     $t1, 0x6C($sp)
/* 0158 */ andi   $t9, $v0, 0x1
/* 015C */ sll    $t2, $t9, 5
/* 0160 */ lbu    $t4, 0x14($t1)
/* 0164 */ andi   $t3, $t2, 0x20
/* 0168 */ lw     $gp, 0x28($sp)
/* 016C */ andi   $t5, $t4, 0xFFDF
/* 0170 */ or     $t6, $t3, $t5
/* 0174 */ lw     $v1, 0x68($sp)
/* 0178 */ sb     $t6, 0x14($t1)
/* 017C */ lb     $v0, 0x19($v1)
.L180:
/* 0180 */ addiu  $at, $zero, 0x1
/* 0184 */ beql   $v0, $zero, .L1A0
/* 0188 */ lw     $v0, 0x14($t1)
/* 018C */ beql   $v0, $at, .L390
/* 0190 */ lwc1   $f10, 0xC($s0)
/* 0194 */ b      .L4AC
/* 0198 */ lw     $ra, 0x2C($sp)
/* 019C */ lw     $v0, 0x14($t1)
.L1A0:
/* 01A0 */ sll    $t8, $v0, 1
/* 01A4 */ bgezl  $t8, .L4AC
/* 01A8 */ lw     $ra, 0x2C($sp)
/* 01AC */ sll    $t9, $v0, 2
/* 01B0 */ bgez   $t9, .L1C4
/* 01B4 */ nop
/* 01B8 */ mtc1   $zero, $f4
/* 01BC */ b      .L4A8
/* 01C0 */ swc1   $f4, 0x28($s0)
.L1C4:
/* 01C4 */ lw     $at, GOT_ro($gp)
/* 01C8 */ lwc1   $f6, 0x28($s0)
/* 01CC */ lw     $a1, 0xC($s0)
/* 01D0 */ lwc1   $f8, %lo(ro_0)($at)
/* 01D4 */ lw     $at, GOT_D_8008C958($gp)
/* 01D8 */ lw     $a3, 0x14($s0)
/* 01DC */ sub.s  $f10, $f6, $f8
/* 01E0 */ lwc1   $f8, 0x10($s0)
/* 01E4 */ addiu  $t4, $sp, 0x58
/* 01E8 */ addiu  $t3, $zero, 0x1
/* 01EC */ swc1   $f10, 0x28($s0)
/* 01F0 */ lwc1   $f18, 0x28($s0)
/* 01F4 */ lwc1   $f4, 0x0($at)
/* 01F8 */ or     $a0, $s0, $zero
/* 01FC */ mul.s  $f6, $f18, $f4
/* 0200 */ add.s  $f10, $f8, $f6
/* 0204 */ swc1   $f10, 0x10($s0)
/* 0208 */ lw     $t9, GOT_hitTrackGetHeights($gp)
/* 020C */ lw     $a2, 0x10($s0)
/* 0210 */ sw     $t1, 0x6C($sp)
/* 0214 */ sw     $t3, 0x18($sp)
/* 0218 */ sw     $zero, 0x14($sp)
/* 021C */ jalr   $t9
/* 0220 */ sw     $t4, 0x10($sp)
/* 0224 */ lw     $gp, 0x28($sp)
/* 0228 */ lw     $t1, 0x6C($sp)
/* 022C */ or     $a0, $v0, $zero
/* 0230 */ blez   $v0, .L364
/* 0234 */ or     $v1, $zero, $zero
/* 0238 */ lui    $at, 0x4248
/* 023C */ mtc1   $at, $f16
/* 0240 */ lui    $at, 0x4040
/* 0244 */ mtc1   $at, $f14
/* 0248 */ lwc1   $f12, 0x10($s0)
/* 024C */ or     $t0, $zero, $zero
/* 0250 */ lw     $v0, 0x58($sp)
.L254:
/* 0254 */ lw     $t5, 0x0($v0)
/* 0258 */ addiu  $v1, $v1, 0x1
/* 025C */ slt    $at, $v1, $a0
/* 0260 */ lwc1   $f0, 0x0($t5)
/* 0264 */ addiu  $v0, $v0, 0x4
/* 0268 */ add.s  $f18, $f0, $f14
/* 026C */ c.lt.s $f12, $f18
/* 0270 */ nop
/* 0274 */ bc1f   .L35C
/* 0278 */ nop
/* 027C */ c.le.s $f0, $f12
/* 0280 */ nop
/* 0284 */ bc1fl  .L298
/* 0288 */ sub.s  $f2, $f12, $f0
/* 028C */ b      .L29C
/* 0290 */ sub.s  $f2, $f12, $f0
/* 0294 */ sub.s  $f2, $f12, $f0
.L298:
/* 0298 */ neg.s  $f2, $f2
.L29C:
/* 029C */ c.lt.s $f2, $f16
/* 02A0 */ nop
/* 02A4 */ bc1f   .L35C
/* 02A8 */ nop
/* 02AC */ lw     $t6, 0x14($t1)
/* 02B0 */ addiu  $t8, $zero, -0x1
/* 02B4 */ srl    $t7, $t6, 31
/* 02B8 */ bnel   $t7, $zero, .L308
/* 02BC */ lbu    $t3, 0x14($t1)
/* 02C0 */ lw     $t9, GOT_gDLL_partfx($gp)
/* 02C4 */ sw     $t8, 0x10($sp)
/* 02C8 */ sw     $zero, 0x14($sp)
/* 02CC */ lw     $t9, 0x0($t9)
/* 02D0 */ sw     $t0, 0x38($sp)
/* 02D4 */ sw     $t1, 0x6C($sp)
/* 02D8 */ lw     $t2, 0x0($t9)
/* 02DC */ or     $a0, $s0, $zero
/* 02E0 */ addiu  $a1, $zero, 0x675
/* 02E4 */ lw     $t9, 0x8($t2)  # gDLL_partfx[1]
/* 02E8 */ or     $a2, $zero, $zero
/* 02EC */ or     $a3, $zero, $zero
/* 02F0 */ jalr   $t9
/* 02F4 */ nop
/* 02F8 */ lw     $gp, 0x28($sp)
/* 02FC */ lw     $t0, 0x38($sp)
/* 0300 */ lw     $t1, 0x6C($sp)
/* 0304 */ lbu    $t3, 0x14($t1)
.L308:
/* 0308 */ mtc1   $zero, $f8
/* 030C */ ori    $t5, $t3, 0x80
/* 0310 */ sb     $t5, 0x14($t1)
/* 0314 */ lw     $t6, 0x58($sp)
/* 0318 */ addu   $t7, $t6, $t0
/* 031C */ lw     $t8, 0x0($t7)
/* 0320 */ lwc1   $f4, 0x0($t8)
/* 0324 */ swc1   $f8, 0x28($s0)
/* 0328 */ swc1   $f4, 0x10($s0)
/* 032C */ lw     $t2, 0x58($sp)
/* 0330 */ addu   $t9, $t2, $t0
/* 0334 */ lw     $t4, 0x0($t9)
/* 0338 */ lw     $a0, 0x10($t4)
/* 033C */ beqz   $a0, .L364
/* 0340 */ nop
/* 0344 */ lw     $t9, GOT_objAddRider($gp)
/* 0348 */ or     $a1, $s0, $zero
/* 034C */ jalr   $t9
/* 0350 */ nop
/* 0354 */ b      .L364
/* 0358 */ lw     $gp, 0x28($sp)
.L35C:
/* 035C */ bnez   $at, .L254
/* 0360 */ addiu  $t0, $t0, 0x4
.L364:
/* 0364 */ lw     $t9, GOT_mapSaveObjectPosition($gp)
/* 0368 */ lwc1   $f6, 0x14($s0)
/* 036C */ lw     $a0, 0x4C($s0)
/* 0370 */ lb     $a1, 0xAC($s0)
/* 0374 */ lw     $a2, 0xC($s0)
/* 0378 */ lw     $a3, 0x10($s0)
/* 037C */ jalr   $t9
/* 0380 */ swc1   $f6, 0x10($sp)
/* 0384 */ b      .L4A8
/* 0388 */ lw     $gp, 0x28($sp)
/* 038C */ lwc1   $f10, 0xC($s0)
.L390:
/* 0390 */ lwc1   $f18, 0x0($t1)
/* 0394 */ lw     $t9, GOT_sqrtf($gp)
/* 0398 */ sub.s  $f4, $f10, $f18
/* 039C */ swc1   $f4, 0x4C($sp)
/* 03A0 */ lwc1   $f6, 0x4($t1)
/* 03A4 */ lwc1   $f8, 0x10($s0)
/* 03A8 */ sub.s  $f10, $f8, $f6
/* 03AC */ lwc1   $f6, 0x4C($sp)
/* 03B0 */ swc1   $f10, 0x50($sp)
/* 03B4 */ lwc1   $f4, 0x8($t1)
/* 03B8 */ lwc1   $f18, 0x14($s0)
/* 03BC */ mul.s  $f10, $f6, $f6
/* 03C0 */ sub.s  $f8, $f18, $f4
/* 03C4 */ lwc1   $f18, 0x50($sp)
/* 03C8 */ mul.s  $f4, $f18, $f18
/* 03CC */ swc1   $f8, 0x54($sp)
/* 03D0 */ lwc1   $f6, 0x54($sp)
/* 03D4 */ mul.s  $f18, $f6, $f6
/* 03D8 */ add.s  $f8, $f10, $f4
/* 03DC */ jalr   $t9
/* 03E0 */ add.s  $f12, $f18, $f8
/* 03E4 */ lw     $gp, 0x28($sp)
/* 03E8 */ addiu  $t6, $zero, 0x78
/* 03EC */ lw     $at, GOT_D_8008C958($gp)
/* 03F0 */ lwc1   $f10, 0x0($at)
/* 03F4 */ lui    $at, 0x41F0
/* 03F8 */ mtc1   $at, $f6
/* 03FC */ div.s  $f4, $f0, $f10
/* 0400 */ mul.s  $f18, $f4, $f6
/* 0404 */ trunc.w.s $f8, $f18
/* 0408 */ mfc1   $t5, $f8
/* 040C */ nop
/* 0410 */ subu   $a1, $t6, $t5
/* 0414 */ bgtz   $a1, .L424
/* 0418 */ slti   $at, $a1, 0x79
/* 041C */ b      .L438
/* 0420 */ addiu  $a1, $zero, 0x1
.L424:
/* 0424 */ bnez   $at, .L434
/* 0428 */ or     $v0, $a1, $zero
/* 042C */ b      .L434
/* 0430 */ addiu  $v0, $zero, 0x78
.L434:
/* 0434 */ or     $a1, $v0, $zero
.L438:
/* 0438 */ lw     $t9, GOT_mathRnd($gp)
/* 043C */ or     $a0, $zero, $zero
/* 0440 */ jalr   $t9
/* 0444 */ nop
/* 0448 */ bnez   $v0, .L4A8
/* 044C */ lw     $gp, 0x28($sp)
/* 0450 */ lw     $t9, GOT_mathRnd($gp)
/* 0454 */ or     $a0, $zero, $zero
/* 0458 */ addiu  $a1, $zero, 0x1
/* 045C */ jalr   $t9
/* 0460 */ nop
/* 0464 */ lw     $gp, 0x28($sp)
/* 0468 */ sw     $zero, 0x10($sp)
/* 046C */ sw     $zero, 0x14($sp)
/* 0470 */ lw     $t8, GOT_gDLL_amsfx($gp)
/* 0474 */ sw     $zero, 0x18($sp)
/* 0478 */ addiu  $a1, $v0, 0x8D8
/* 047C */ lw     $t8, 0x0($t8)
/* 0480 */ andi   $t7, $a1, 0xFFFF
/* 0484 */ or     $a1, $t7, $zero
/* 0488 */ lw     $t2, 0x0($t8)
/* 048C */ or     $a0, $s0, $zero
/* 0490 */ addiu  $a2, $zero, 0x7F
/* 0494 */ lw     $t9, 0xC($t2)  # gDLL_amsfx[2]
/* 0498 */ or     $a3, $zero, $zero
/* 049C */ jalr   $t9
/* 04A0 */ nop
/* 04A4 */ lw     $gp, 0x28($sp)
.L4A8:
/* 04A8 */ lw     $ra, 0x2C($sp)
.L4AC:
/* 04AC */ lw     $s0, 0x24($sp)
/* 04B0 */ addiu  $sp, $sp, 0x70
/* 04B4 */ jr     $ra
/* 04B8 */ nop

# export 2
glabel DR_Rock_update
/* 04BC */ sw     $a0, 0x0($sp)
/* 04C0 */ jr     $ra
/* 04C4 */ nop

# export 3
glabel DR_Rock_print
/* 04C8 */ lui    $gp, 0x0
/* 04CC */ ori    $gp, $gp, 0x0
/* 04D0 */ nop
/* 04D4 */ addiu  $sp, $sp, -0x28
/* 04D8 */ sw     $ra, 0x24($sp)
/* 04DC */ sw     $gp, 0x20($sp)
/* 04E0 */ lw     $v0, 0xB8($a0)
/* 04E4 */ lw     $t6, 0x14($v0)
/* 04E8 */ sll    $t8, $t6, 2
/* 04EC */ bltzl  $t8, .L524
/* 04F0 */ lw     $ra, 0x24($sp)
/* 04F4 */ lb     $t9, 0x3F($sp)
/* 04F8 */ lw     $t0, 0x38($sp)
/* 04FC */ lui    $at, 0x3F80
/* 0500 */ beql   $t9, $zero, .L524
/* 0504 */ lw     $ra, 0x24($sp)
/* 0508 */ lw     $t9, GOT_objDrawModel($gp)
/* 050C */ mtc1   $at, $f18
/* 0510 */ sw     $t0, 0x10($sp)
/* 0514 */ jalr   $t9
/* 0518 */ swc1   $f18, 0x14($sp)
/* 051C */ lw     $gp, 0x20($sp)
/* 0520 */ lw     $ra, 0x24($sp)
.L524:
/* 0524 */ addiu  $sp, $sp, 0x28
/* 0528 */ jr     $ra
/* 052C */ nop

# export 4
glabel DR_Rock_free
/* 0530 */ lui    $gp, 0x0
/* 0534 */ ori    $gp, $gp, 0x0
/* 0538 */ nop
/* 053C */ addiu  $sp, $sp, -0x20
/* 0540 */ sw     $ra, 0x1C($sp)
/* 0544 */ sw     $gp, 0x18($sp)
/* 0548 */ sw     $a1, 0x24($sp)
/* 054C */ lw     $t9, GOT_objFreeObjectType($gp)
/* 0550 */ addiu  $a1, $zero, 0x3A
/* 0554 */ jalr   $t9
/* 0558 */ nop
/* 055C */ lw     $gp, 0x18($sp)
/* 0560 */ lw     $ra, 0x1C($sp)
/* 0564 */ addiu  $sp, $sp, 0x20
/* 0568 */ jr     $ra
/* 056C */ nop

# export 5
glabel DR_Rock_getModelFlags
/* 0570 */ sw     $a0, 0x0($sp)
/* 0574 */ or     $v0, $zero, $zero
/* 0578 */ jr     $ra
/* 057C */ nop

# export 6
glabel DR_Rock_getStateSize
/* 0580 */ sw     $a0, 0x0($sp)
/* 0584 */ sw     $a1, 0x4($sp)
/* 0588 */ addiu  $v0, $zero, 0x18
/* 058C */ jr     $ra
/* 0590 */ nop

# while attached: takes place and angle of a joint of the given model and draws itself
# export 7
glabel DR_Rock_drawOnJoint
/* 0594 */ lui    $gp, 0x0
/* 0598 */ ori    $gp, $gp, 0x0
/* 059C */ nop
/* 05A0 */ addiu  $sp, $sp, -0x50
/* 05A4 */ sw     $s0, 0x1C($sp)
/* 05A8 */ or     $s0, $a0, $zero
/* 05AC */ sw     $ra, 0x24($sp)
/* 05B0 */ sw     $gp, 0x20($sp)
/* 05B4 */ sw     $a1, 0x54($sp)
/* 05B8 */ sw     $a2, 0x58($sp)
/* 05BC */ sw     $a3, 0x5C($sp)
/* 05C0 */ lw     $t0, 0xB8($s0)
/* 05C4 */ lw     $t1, 0x4C($s0)
/* 05C8 */ lw     $t6, 0x14($t0)
/* 05CC */ sll    $t8, $t6, 2
/* 05D0 */ bltzl  $t8, .L5E4
/* 05D4 */ lwc1   $f4, 0xC($s0)
/* 05D8 */ b      .L85C
/* 05DC */ addiu  $v0, $zero, 0x1
/* 05E0 */ lwc1   $f4, 0xC($s0)
.L5E4:
/* 05E4 */ swc1   $f4, 0x0($t0)
/* 05E8 */ lwc1   $f6, 0x10($s0)
/* 05EC */ swc1   $f6, 0x4($t0)
/* 05F0 */ lwc1   $f8, 0x14($s0)
/* 05F4 */ swc1   $f8, 0x8($t0)
/* 05F8 */ lw     $t9, 0x54($sp)
/* 05FC */ lw     $t4, 0x58($sp)
/* 0600 */ lb     $t7, 0xAD($s0)
/* 0604 */ lw     $t2, 0x50($t9)
/* 0608 */ sll    $t5, $t4, 2
/* 060C */ subu   $t5, $t5, $t4
/* 0610 */ lw     $t3, 0x2C($t2)
/* 0614 */ lb     $t4, 0xAD($t9)
/* 0618 */ lw     $t2, 0x7C($t9)
/* 061C */ sll    $t5, $t5, 3
/* 0620 */ addu   $t6, $t3, $t5
/* 0624 */ sll    $t3, $t4, 2
/* 0628 */ addu   $t5, $t2, $t3
/* 062C */ lw     $v1, 0x0($t5)
/* 0630 */ addu   $t8, $t6, $t7
/* 0634 */ lb     $a1, 0x12($t8)
/* 0638 */ lw     $a2, 0x0($v1)
/* 063C */ sh     $zero, 0x4($s0)
/* 0640 */ lh     $t6, 0x10($t0)
/* 0644 */ sh     $t6, 0x0($s0)
/* 0648 */ lh     $t7, 0x12($t0)
/* 064C */ sll    $t6, $a1, 6
/* 0650 */ sh     $t7, 0x2($s0)
/* 0654 */ lhu    $t8, 0x34($v1)
/* 0658 */ andi   $t9, $t8, 0x1
/* 065C */ sll    $t4, $t9, 2
/* 0660 */ addu   $t2, $v1, $t4
/* 0664 */ lw     $t3, 0xC($t2)
/* 0668 */ addu   $v0, $t3, $t6
/* 066C */ lwc1   $f10, 0x30($v0)
/* 0670 */ swc1   $f10, 0x30($sp)
/* 0674 */ lwc1   $f16, 0x34($v0)
/* 0678 */ lwc1   $f6, 0x30($sp)
/* 067C */ swc1   $f16, 0x34($sp)
/* 0680 */ lwc1   $f18, 0x38($v0)
/* 0684 */ swc1   $f18, 0x38($sp)
/* 0688 */ lb     $t7, 0x19($t1)
/* 068C */ bnel   $t7, $zero, .L6D4
/* 0690 */ lw     $t3, 0x20($a2)
/* 0694 */ lw     $a0, 0x20($a2)
/* 0698 */ sll    $t8, $a1, 4
/* 069C */ addu   $t9, $a0, $t8
/* 06A0 */ lb     $t4, 0x0($t9)
/* 06A4 */ lhu    $t8, 0x34($v1)
/* 06A8 */ sll    $t2, $t4, 4
/* 06AC */ addu   $t5, $a0, $t2
/* 06B0 */ andi   $t9, $t8, 0x1
/* 06B4 */ lb     $t6, 0x0($t5)
/* 06B8 */ sll    $t4, $t9, 2
/* 06BC */ addu   $t2, $v1, $t4
/* 06C0 */ lw     $t5, 0xC($t2)
/* 06C4 */ sll    $t7, $t6, 6
/* 06C8 */ b      .L6FC
/* 06CC */ addu   $v0, $t7, $t5
/* 06D0 */ lw     $t3, 0x20($a2)
.L6D4:
/* 06D4 */ lhu    $t7, 0x34($v1)
/* 06D8 */ sll    $t6, $a1, 4
/* 06DC */ addu   $t8, $t3, $t6
/* 06E0 */ andi   $t5, $t7, 0x1
/* 06E4 */ lb     $t4, 0x0($t8)
/* 06E8 */ sll    $t3, $t5, 2
/* 06EC */ addu   $t6, $v1, $t3
/* 06F0 */ lw     $t8, 0xC($t6)
/* 06F4 */ sll    $t2, $t4, 6
/* 06F8 */ addu   $v0, $t2, $t8
.L6FC:
/* 06FC */ lwc1   $f4, 0x30($v0)
/* 0700 */ lwc1   $f16, 0x34($sp)
/* 0704 */ lw     $t9, GOT_arctan2f($gp)
/* 0708 */ sub.s  $f8, $f4, $f6
/* 070C */ lwc1   $f6, 0x38($sp)
/* 0710 */ swc1   $f8, 0x30($sp)
/* 0714 */ lwc1   $f10, 0x34($v0)
/* 0718 */ lwc1   $f12, 0x30($sp)
/* 071C */ sub.s  $f18, $f10, $f16
/* 0720 */ swc1   $f18, 0x34($sp)
/* 0724 */ lwc1   $f4, 0x38($v0)
/* 0728 */ sw     $t1, 0x28($sp)
/* 072C */ sw     $t0, 0x2C($sp)
/* 0730 */ sub.s  $f8, $f4, $f6
/* 0734 */ swc1   $f8, 0x38($sp)
/* 0738 */ jalr   $t9
/* 073C */ lwc1   $f14, 0x38($sp)
/* 0740 */ lh     $t9, 0x0($s0)
/* 0744 */ lw     $gp, 0x20($sp)
/* 0748 */ addu   $t4, $t9, $v0
/* 074C */ sh     $t4, 0x0($s0)
/* 0750 */ lwc1   $f10, 0x30($sp)
/* 0754 */ lwc1   $f18, 0x38($sp)
/* 0758 */ lw     $t9, GOT_sqrtf($gp)
/* 075C */ mul.s  $f16, $f10, $f10
/* 0760 */ nop
/* 0764 */ mul.s  $f4, $f18, $f18
/* 0768 */ jalr   $t9
/* 076C */ add.s  $f12, $f16, $f4
/* 0770 */ lw     $gp, 0x20($sp)
/* 0774 */ mov.s  $f12, $f0
/* 0778 */ lwc1   $f14, 0x34($sp)
/* 077C */ lw     $t9, GOT_arctan2f($gp)
/* 0780 */ jalr   $t9
/* 0784 */ nop
/* 0788 */ lh     $t7, 0x2($s0)
/* 078C */ lw     $gp, 0x20($sp)
/* 0790 */ lw     $t0, 0x2C($sp)
/* 0794 */ addu   $t5, $t7, $v0
/* 0798 */ sh     $t5, 0x2($s0)
/* 079C */ lw     $t3, 0x28($sp)
/* 07A0 */ addiu  $at, $zero, 0x1
/* 07A4 */ addiu  $a2, $s0, 0xC
/* 07A8 */ lb     $t6, 0x19($t3)
/* 07AC */ addiu  $a3, $s0, 0x10
/* 07B0 */ addiu  $t8, $s0, 0x14
/* 07B4 */ bne    $t6, $at, .L7F0
/* 07B8 */ nop
/* 07BC */ lh     $v0, 0x2($s0)
/* 07C0 */ addiu  $t2, $zero, -0x32
/* 07C4 */ slti   $at, $v0, -0x32
/* 07C8 */ beql   $at, $zero, .L7DC
/* 07CC */ slti   $at, $v0, 0x33
/* 07D0 */ b      .L7F0
/* 07D4 */ sh     $t2, 0x2($s0)
/* 07D8 */ slti   $at, $v0, 0x33
.L7DC:
/* 07DC */ bnez   $at, .L7EC
/* 07E0 */ or     $v1, $v0, $zero
/* 07E4 */ b      .L7EC
/* 07E8 */ addiu  $v1, $zero, 0x32
.L7EC:
/* 07EC */ sh     $v1, 0x2($s0)
.L7F0:
/* 07F0 */ lw     $t9, GOT_objGetAttachPoint($gp)
/* 07F4 */ lw     $a0, 0x54($sp)
/* 07F8 */ lw     $a1, 0x58($sp)
/* 07FC */ sw     $t8, 0x10($sp)
/* 0800 */ sw     $zero, 0x14($sp)
/* 0804 */ jalr   $t9
/* 0808 */ sw     $t0, 0x2C($sp)
/* 080C */ lw     $t0, 0x2C($sp)
/* 0810 */ lwc1   $f6, 0x10($s0)
/* 0814 */ lw     $gp, 0x20($sp)
/* 0818 */ lwc1   $f8, 0xC($t0)
/* 081C */ lui    $at, 0x3F80
/* 0820 */ mtc1   $at, $f18
/* 0824 */ add.s  $f10, $f6, $f8
/* 0828 */ or     $a0, $s0, $zero
/* 082C */ swc1   $f10, 0x10($s0)
/* 0830 */ lw     $t9, 0x68($sp)
/* 0834 */ lw     $a3, 0x64($sp)
/* 0838 */ lw     $a2, 0x60($sp)
/* 083C */ sw     $t9, 0x10($sp)
/* 0840 */ lw     $t9, GOT_objDrawModel($gp)
/* 0844 */ lw     $a1, 0x5C($sp)
/* 0848 */ swc1   $f18, 0x14($sp)
/* 084C */ jalr   $t9
/* 0850 */ nop
/* 0854 */ lw     $gp, 0x20($sp)
/* 0858 */ or     $v0, $zero, $zero
.L85C:
/* 085C */ lw     $ra, 0x24($sp)
/* 0860 */ lw     $s0, 0x1C($sp)
/* 0864 */ addiu  $sp, $sp, 0x50
/* 0868 */ jr     $ra
/* 086C */ nop

# attach place from the placement, -1 when no longer attached
# export 8
glabel DR_Rock_getSlot
/* 0870 */ lw     $v0, 0xB8($a0)
/* 0874 */ lw     $v1, 0x4C($a0)
/* 0878 */ lw     $t6, 0x14($v0)
/* 087C */ sll    $t8, $t6, 2
/* 0880 */ bltzl  $t8, .L894
/* 0884 */ lb     $v0, 0x19($v1)
/* 0888 */ jr     $ra
/* 088C */ addiu  $v0, $zero, -0x1
/* 0890 */ lb     $v0, 0x19($v1)
.L894:
/* 0894 */ jr     $ra
/* 0898 */ nop

# clears the attached flag
# export 9
glabel DR_Rock_detach
/* 089C */ lw     $v1, 0xB8($a0)
/* 08A0 */ addiu  $v0, $zero, 0x1
/* 08A4 */ lbu    $t6, 0x14($v1)
/* 08A8 */ andi   $t7, $t6, 0xFFDF
/* 08AC */ sb     $t7, 0x14($v1)
/* 08B0 */ jr     $ra
/* 08B4 */ nop

# sequence callback; 1 attaches, 2 detaches; puts it on the ground
glabel DR_Rock_seqCallback
/* 08B8 */ lui    $gp, 0x0
/* 08BC */ ori    $gp, $gp, 0x0
/* 08C0 */ nop
/* 08C4 */ addiu  $sp, $sp, -0x58
/* 08C8 */ sw     $s0, 0x24($sp)
/* 08CC */ or     $s0, $a0, $zero
/* 08D0 */ sw     $ra, 0x2C($sp)
/* 08D4 */ sw     $gp, 0x28($sp)
/* 08D8 */ sw     $a1, 0x5C($sp)
/* 08DC */ lbu    $v1, 0x98($a2)
/* 08E0 */ lw     $t2, 0x4C($s0)
/* 08E4 */ lw     $t1, 0xB8($s0)
/* 08E8 */ blez   $v1, .L954
/* 08EC */ or     $a0, $a2, $zero
/* 08F0 */ addiu  $a3, $zero, 0x2
/* 08F4 */ addiu  $a1, $zero, 0x1
/* 08F8 */ lbu    $v0, 0x8E($a0)
.L8FC:
/* 08FC */ addiu  $a0, $a0, 0x1
/* 0900 */ beql   $v0, $a1, .L934
/* 0904 */ lbu    $t8, 0x14($t1)
/* 0908 */ beql   $v0, $a3, .L91C
/* 090C */ lbu    $t6, 0x14($t1)
/* 0910 */ b      .L948
/* 0914 */ addu   $v0, $v1, $a2
/* 0918 */ lbu    $t6, 0x14($t1)
.L91C:
/* 091C */ andi   $t7, $t6, 0xFFDF
/* 0920 */ sb     $t7, 0x14($t1)
/* 0924 */ lbu    $v1, 0x98($a2)
/* 0928 */ b      .L948
/* 092C */ addu   $v0, $v1, $a2
/* 0930 */ lbu    $t8, 0x14($t1)
.L934:
/* 0934 */ andi   $t9, $t8, 0xFFDF
/* 0938 */ ori    $t3, $t9, 0x20
/* 093C */ sb     $t3, 0x14($t1)
/* 0940 */ lbu    $v1, 0x98($a2)
/* 0944 */ addu   $v0, $v1, $a2
.L948:
/* 0948 */ sltu   $at, $a0, $v0
/* 094C */ bnel   $at, $zero, .L8FC
/* 0950 */ lbu    $v0, 0x8E($a0)
.L954:
/* 0954 */ lb     $t4, 0x19($t2)
/* 0958 */ or     $a0, $s0, $zero
/* 095C */ addiu  $t5, $sp, 0x44
/* 0960 */ bnez   $t4, .LA34
/* 0964 */ addiu  $t6, $zero, 0x11
/* 0968 */ lw     $a1, 0xC($s0)
/* 096C */ lw     $a2, 0x10($s0)
/* 0970 */ lw     $a3, 0x14($s0)
/* 0974 */ lw     $t9, GOT_hitTrackGetHeights($gp)
/* 0978 */ sw     $t1, 0x50($sp)
/* 097C */ sw     $zero, 0x48($sp)
/* 0980 */ sw     $t6, 0x18($sp)
/* 0984 */ sw     $zero, 0x14($sp)
/* 0988 */ sw     $t5, 0x10($sp)
/* 098C */ jalr   $t9
/* 0990 */ or     $t0, $zero, $zero
/* 0994 */ lw     $gp, 0x28($sp)
/* 0998 */ lw     $t0, 0x48($sp)
/* 099C */ lw     $t1, 0x50($sp)
/* 09A0 */ blez   $v0, .LA28
/* 09A4 */ or     $a0, $v0, $zero
/* 09A8 */ lui    $at, 0x40A0
/* 09AC */ mtc1   $at, $f12
/* 09B0 */ lwc1   $f2, 0x10($s0)
/* 09B4 */ or     $v1, $zero, $zero
/* 09B8 */ lw     $v0, 0x44($sp)
.L9BC:
/* 09BC */ lw     $t7, 0x0($v0)
/* 09C0 */ addiu  $t0, $t0, 0x1
/* 09C4 */ slt    $at, $t0, $a0
/* 09C8 */ lwc1   $f0, 0x0($t7)
/* 09CC */ addiu  $v0, $v0, 0x4
/* 09D0 */ add.s  $f4, $f0, $f12
/* 09D4 */ c.lt.s $f2, $f4
/* 09D8 */ nop
/* 09DC */ bc1f   .LA20
/* 09E0 */ nop
/* 09E4 */ swc1   $f0, 0x10($s0)
/* 09E8 */ lw     $t8, 0x44($sp)
/* 09EC */ addu   $t9, $t8, $v1
/* 09F0 */ lw     $t3, 0x0($t9)
/* 09F4 */ lw     $a0, 0x10($t3)
/* 09F8 */ beql   $a0, $zero, .LA2C
/* 09FC */ lbu    $t5, 0x14($t1)
/* 0A00 */ lw     $t9, GOT_objAddRider($gp)
/* 0A04 */ or     $a1, $s0, $zero
/* 0A08 */ sw     $t1, 0x50($sp)
/* 0A0C */ jalr   $t9
/* 0A10 */ nop
/* 0A14 */ lw     $gp, 0x28($sp)
/* 0A18 */ b      .LA28
/* 0A1C */ lw     $t1, 0x50($sp)
.LA20:
/* 0A20 */ bnez   $at, .L9BC
/* 0A24 */ addiu  $v1, $v1, 0x4
.LA28:
/* 0A28 */ lbu    $t5, 0x14($t1)
.LA2C:
/* 0A2C */ ori    $t6, $t5, 0x40
/* 0A30 */ sb     $t6, 0x14($t1)
.LA34:
/* 0A34 */ or     $v0, $zero, $zero
/* 0A38 */ lw     $ra, 0x2C($sp)
/* 0A3C */ lw     $s0, 0x24($sp)
/* 0A40 */ addiu  $sp, $sp, 0x58
/* 0A44 */ jr     $ra
/* 0A48 */ nop
/* 0A4C */ nop

dll_rodata
ro_0:
    .word 0x3E99999A  # 0.3f
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
