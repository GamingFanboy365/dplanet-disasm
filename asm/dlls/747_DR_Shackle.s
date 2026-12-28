# DLL 747 (id 0x821A): DR_Shackle (objects: DR_Shackle, DR_BigShackle)
# text 0x890, rodata 0x10, data 0x0, bss 0x0
.include "dll.inc"

dll_header 9, 1, 0
dll_ctor   DR_Shackle_ctor
dll_dtor   DR_Shackle_dtor
dll_export DR_Shackle_setup  # 0
dll_export DR_Shackle_control  # 1
dll_export DR_Shackle_update  # 2
dll_export DR_Shackle_print  # 3
dll_export DR_Shackle_free  # 4
dll_export DR_Shackle_getModelFlags  # 5
dll_export DR_Shackle_getStateSize  # 6
dll_export DR_Shackle_drawOnJoint  # 7
dll_export DR_Shackle_getSlot  # 8
dll_header_end

dll_got
got_import objAddObjectType, 0x10
got_import bitTableGet, 0x14
got_import objGetGroup, 0x18
got_import gDLL_animseq, 0x1C
got_import gDLL_amsfx, 0x20
got_import sqrtf, 0x24
got_import mathRnd, 0x28
got_import objDrawModel, 0x2C
got_import objGetAttachPoint, 0x30
got_import objFreeObjectType, 0x34
got_import arctan2f, 0x38
dll_gp_relocs
    .word DR_Shackle_setup
    .word DR_Shackle_control
    .word DR_Shackle_update
    .word DR_Shackle_print
    .word DR_Shackle_free
    .word DR_Shackle_drawOnJoint
dll_data_relocs
dll_got_end

dll_text

glabel DR_Shackle_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel DR_Shackle_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel DR_Shackle_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x28
/* 0028 */ sw     $ra, 0x1C($sp)
/* 002C */ sw     $gp, 0x18($sp)
/* 0030 */ sw     $a1, 0x2C($sp)
/* 0034 */ sw     $a2, 0x30($sp)
/* 0038 */ lw     $t9, GOT_objAddObjectType($gp)
/* 003C */ lw     $v1, 0xB8($a0)
/* 0040 */ sw     $a0, 0x28($sp)
/* 0044 */ addiu  $a1, $zero, 0x39
/* 0048 */ jalr   $t9
/* 004C */ sw     $v1, 0x24($sp)
/* 0050 */ lw     $gp, 0x18($sp)
/* 0054 */ lw     $t6, 0x2C($sp)
/* 0058 */ lw     $t9, GOT_bitTableGet($gp)
/* 005C */ lh     $a0, 0x1E($t6)
/* 0060 */ jalr   $t9
/* 0064 */ nop
/* 0068 */ lw     $v1, 0x24($sp)
/* 006C */ sltiu  $t7, $v0, 0x1
/* 0070 */ andi   $t8, $t7, 0x1
/* 0074 */ lbu    $t1, 0x1E($v1)
/* 0078 */ sll    $t9, $t8, 7
/* 007C */ lw     $a1, 0x2C($sp)
/* 0080 */ or     $t0, $t9, $zero
/* 0084 */ andi   $t2, $t1, 0xFF7F
/* 0088 */ lw     $gp, 0x18($sp)
/* 008C */ or     $t3, $t0, $t2
/* 0090 */ sb     $t3, 0x1E($v1)
/* 0094 */ lb     $t4, 0x18($a1)
/* 0098 */ lw     $t6, GOT_text($gp)
/* 009C */ addiu  $a0, $zero, 0x1
/* 00A0 */ bgez   $t4, .LB4
/* 00A4 */ andi   $t5, $t4, 0x1
/* 00A8 */ beqz   $t5, .LB4
/* 00AC */ nop
/* 00B0 */ addiu  $t5, $t5, -0x2
.LB4:
/* 00B4 */ sb     $t5, 0x1F($v1)
/* 00B8 */ lw     $t7, 0x28($sp)
/* 00BC */ addiu  $t6, $t6, %lo(DR_Shackle_seqCallback)
/* 00C0 */ sw     $t6, 0xBC($t7)
/* 00C4 */ lh     $t8, 0x1C($a1)
/* 00C8 */ bnel   $a0, $t8, .LEC
/* 00CC */ sw     $a0, 0x18($v1)
/* 00D0 */ lbu    $t1, 0x1F($v1)
/* 00D4 */ addiu  $t9, $zero, 0x2
/* 00D8 */ sw     $t9, 0x18($v1)
/* 00DC */ subu   $t0, $a0, $t1
/* 00E0 */ b      .LEC
/* 00E4 */ sb     $t0, 0x20($v1)
/* 00E8 */ sw     $a0, 0x18($v1)
.LEC:
/* 00EC */ lw     $ra, 0x1C($sp)
/* 00F0 */ addiu  $sp, $sp, 0x28
/* 00F4 */ jr     $ra
/* 00F8 */ nop

# export 1
glabel DR_Shackle_control
/* 00FC */ lui    $gp, 0x0
/* 0100 */ ori    $gp, $gp, 0x0
/* 0104 */ nop
/* 0108 */ addiu  $sp, $sp, -0x68
/* 010C */ sw     $ra, 0x3C($sp)
/* 0110 */ sw     $gp, 0x38($sp)
/* 0114 */ sw     $s7, 0x34($sp)
/* 0118 */ sw     $s6, 0x30($sp)
/* 011C */ sw     $s5, 0x2C($sp)
/* 0120 */ sw     $s4, 0x28($sp)
/* 0124 */ sw     $s3, 0x24($sp)
/* 0128 */ sw     $s2, 0x20($sp)
/* 012C */ sw     $s1, 0x1C($sp)
/* 0130 */ sw     $s0, 0x18($sp)
/* 0134 */ lw     $s7, 0x4C($a0)
/* 0138 */ lw     $s4, 0xB8($a0)
/* 013C */ lh     $t6, 0x1A($s7)
/* 0140 */ beql   $t6, $zero, .L228
/* 0144 */ lh     $t3, 0x1E($s4)
/* 0148 */ lw     $t7, 0x0($s4)
/* 014C */ bnel   $t7, $zero, .L228
/* 0150 */ lh     $t3, 0x1E($s4)
/* 0154 */ lw     $t9, GOT_objGetGroup($gp)
/* 0158 */ addiu  $a0, $zero, 0x19
/* 015C */ addiu  $a1, $sp, 0x58
/* 0160 */ jalr   $t9
/* 0164 */ nop
/* 0168 */ lw     $t8, 0x58($sp)
/* 016C */ lw     $gp, 0x38($sp)
/* 0170 */ or     $s6, $v0, $zero
/* 0174 */ addiu  $t9, $t8, -0x1
/* 0178 */ beqz   $t8, .L224
/* 017C */ sw     $t9, 0x58($sp)
/* 0180 */ lw     $s5, GOT_gDLL_animseq($gp)
.L184:
/* 0184 */ lw     $v1, 0x18($s4)
/* 0188 */ lw     $t0, 0x0($s6)
/* 018C */ or     $s2, $zero, $zero
/* 0190 */ blez   $v1, .L210
/* 0194 */ lw     $s3, 0x4C($t0)
/* 0198 */ or     $s1, $zero, $zero
.L19C:
/* 019C */ lh     $t2, 0x1A($s7)
/* 01A0 */ lbu    $t1, 0x18($s3)
/* 01A4 */ addu   $t3, $t2, $s1
/* 01A8 */ bnel   $t1, $t3, .L204
/* 01AC */ addiu  $s2, $s2, 0x1
/* 01B0 */ lw     $a0, 0x0($s6)
/* 01B4 */ addu   $s0, $s4, $s1
/* 01B8 */ or     $a1, $zero, $zero
/* 01BC */ sw     $a0, 0x0($s0)
/* 01C0 */ lw     $t5, 0x68($a0)
/* 01C4 */ lw     $t6, 0x0($t5)
/* 01C8 */ lw     $t9, 0x38($t6)
/* 01CC */ jalr   $t9
/* 01D0 */ nop
/* 01D4 */ lw     $t7, 0x0($s5)
/* 01D8 */ lw     $gp, 0x38($sp)
/* 01DC */ or     $a0, $zero, $zero
/* 01E0 */ lw     $t8, 0x0($t7)
/* 01E4 */ lw     $a1, 0x0($s0)
/* 01E8 */ addiu  $a2, $zero, -0x1
/* 01EC */ lw     $t9, 0x48($t8)  # gDLL_animseq[17]
/* 01F0 */ jalr   $t9
/* 01F4 */ nop
/* 01F8 */ lw     $gp, 0x38($sp)
/* 01FC */ lw     $v1, 0x18($s4)
/* 0200 */ addiu  $s2, $s2, 0x1
.L204:
/* 0204 */ slt    $at, $s2, $v1
/* 0208 */ bnez   $at, .L19C
/* 020C */ addiu  $s1, $s1, 0x4
.L210:
/* 0210 */ lw     $t0, 0x58($sp)
/* 0214 */ addiu  $s6, $s6, 0x4
/* 0218 */ addiu  $t2, $t0, -0x1
/* 021C */ bnez   $t0, .L184
/* 0220 */ sw     $t2, 0x58($sp)
.L224:
/* 0224 */ lh     $t3, 0x1E($s4)
.L228:
/* 0228 */ bgezl  $t3, .L260
/* 022C */ lw     $ra, 0x3C($sp)
/* 0230 */ lw     $t9, GOT_bitTableGet($gp)
/* 0234 */ lh     $a0, 0x1E($s7)
/* 0238 */ jalr   $t9
/* 023C */ nop
/* 0240 */ lbu    $t8, 0x1E($s4)
/* 0244 */ sltiu  $t5, $v0, 0x1
/* 0248 */ sll    $t7, $t5, 7
/* 024C */ andi   $t9, $t8, 0xFF7F
/* 0250 */ or     $t0, $t7, $t9
/* 0254 */ lw     $gp, 0x38($sp)
/* 0258 */ sb     $t0, 0x1E($s4)
/* 025C */ lw     $ra, 0x3C($sp)
.L260:
/* 0260 */ lw     $s0, 0x18($sp)
/* 0264 */ lw     $s1, 0x1C($sp)
/* 0268 */ lw     $s2, 0x20($sp)
/* 026C */ lw     $s3, 0x24($sp)
/* 0270 */ lw     $s4, 0x28($sp)
/* 0274 */ lw     $s5, 0x2C($sp)
/* 0278 */ lw     $s6, 0x30($sp)
/* 027C */ lw     $s7, 0x34($sp)
/* 0280 */ jr     $ra
/* 0284 */ addiu  $sp, $sp, 0x68

# export 2
glabel DR_Shackle_update
/* 0288 */ lui    $gp, 0x0
/* 028C */ ori    $gp, $gp, 0x0
/* 0290 */ nop
/* 0294 */ addiu  $sp, $sp, -0x40
/* 0298 */ sw     $ra, 0x2C($sp)
/* 029C */ sw     $gp, 0x28($sp)
/* 02A0 */ sw     $s0, 0x24($sp)
/* 02A4 */ sw     $a0, 0x40($sp)
/* 02A8 */ lw     $t6, 0x40($sp)
/* 02AC */ lw     $s0, 0xB8($t6)
/* 02B0 */ lw     $a1, 0x14($s0)
/* 02B4 */ beql   $a1, $zero, .L2E4
/* 02B8 */ lw     $a1, 0x14($s0)
/* 02BC */ lw     $t7, GOT_gDLL_amsfx($gp)
/* 02C0 */ or     $a0, $a1, $zero
/* 02C4 */ lw     $t7, 0x0($t7)
/* 02C8 */ lw     $t8, 0x0($t7)
/* 02CC */ lw     $t9, 0x24($t8)  # gDLL_amsfx[8]
/* 02D0 */ jalr   $t9
/* 02D4 */ nop
/* 02D8 */ bnez   $v0, .L424
/* 02DC */ lw     $gp, 0x28($sp)
/* 02E0 */ lw     $a1, 0x14($s0)
.L2E4:
/* 02E4 */ beql   $a1, $zero, .L310
/* 02E8 */ lh     $t3, 0x1E($s0)
/* 02EC */ lw     $t0, GOT_gDLL_amsfx($gp)
/* 02F0 */ or     $a0, $a1, $zero
/* 02F4 */ lw     $t0, 0x0($t0)
/* 02F8 */ lw     $t1, 0x0($t0)
/* 02FC */ lw     $t9, 0x1C($t1)  # gDLL_amsfx[6]
/* 0300 */ jalr   $t9
/* 0304 */ nop
/* 0308 */ lw     $gp, 0x28($sp)
/* 030C */ lh     $t3, 0x1E($s0)
.L310:
/* 0310 */ bgezl  $t3, .L428
/* 0314 */ lw     $ra, 0x2C($sp)
/* 0318 */ sw     $zero, 0x14($s0)
/* 031C */ lw     $t4, 0x40($sp)
/* 0320 */ lwc1   $f6, 0x8($s0)
/* 0324 */ lw     $t9, GOT_sqrtf($gp)
/* 0328 */ lwc1   $f4, 0xC($t4)
/* 032C */ sub.s  $f8, $f4, $f6
/* 0330 */ swc1   $f8, 0x30($sp)
/* 0334 */ lwc1   $f16, 0xC($s0)
/* 0338 */ lwc1   $f10, 0x10($t4)
/* 033C */ sub.s  $f18, $f10, $f16
/* 0340 */ mul.s  $f16, $f8, $f8
/* 0344 */ swc1   $f18, 0x34($sp)
/* 0348 */ lwc1   $f6, 0x10($s0)
/* 034C */ lwc1   $f4, 0x14($t4)
/* 0350 */ sub.s  $f10, $f4, $f6
/* 0354 */ mul.s  $f4, $f18, $f18
/* 0358 */ swc1   $f10, 0x38($sp)
/* 035C */ mul.s  $f8, $f10, $f10
/* 0360 */ add.s  $f6, $f16, $f4
/* 0364 */ jalr   $t9
/* 0368 */ add.s  $f12, $f8, $f6
/* 036C */ lui    $at, 0x41F0
/* 0370 */ mtc1   $at, $f18
/* 0374 */ addiu  $t7, $zero, 0xC8
/* 0378 */ lw     $gp, 0x28($sp)
/* 037C */ mul.s  $f16, $f0, $f18
/* 0380 */ trunc.w.s $f4, $f16
/* 0384 */ mfc1   $t6, $f4
/* 0388 */ nop
/* 038C */ subu   $v0, $t7, $t6
/* 0390 */ bgtz   $v0, .L3A0
/* 0394 */ slti   $at, $v0, 0xC9
/* 0398 */ b      .L3B4
/* 039C */ addiu  $a1, $zero, 0x1
.L3A0:
/* 03A0 */ bnez   $at, .L3B0
/* 03A4 */ or     $v1, $v0, $zero
/* 03A8 */ b      .L3B0
/* 03AC */ addiu  $v1, $zero, 0xC8
.L3B0:
/* 03B0 */ or     $a1, $v1, $zero
.L3B4:
/* 03B4 */ lw     $t9, GOT_mathRnd($gp)
/* 03B8 */ or     $a0, $zero, $zero
/* 03BC */ jalr   $t9
/* 03C0 */ nop
/* 03C4 */ bnez   $v0, .L424
/* 03C8 */ lw     $gp, 0x28($sp)
/* 03CC */ lw     $t9, GOT_mathRnd($gp)
/* 03D0 */ or     $a0, $zero, $zero
/* 03D4 */ addiu  $a1, $zero, 0x1
/* 03D8 */ jalr   $t9
/* 03DC */ nop
/* 03E0 */ lw     $gp, 0x28($sp)
/* 03E4 */ sw     $zero, 0x10($sp)
/* 03E8 */ sw     $zero, 0x14($sp)
/* 03EC */ lw     $t0, GOT_gDLL_amsfx($gp)
/* 03F0 */ sw     $zero, 0x18($sp)
/* 03F4 */ addiu  $a1, $v0, 0x8D4
/* 03F8 */ lw     $t0, 0x0($t0)
/* 03FC */ andi   $t8, $a1, 0xFFFF
/* 0400 */ or     $a1, $t8, $zero
/* 0404 */ lw     $t1, 0x0($t0)
/* 0408 */ lw     $a0, 0x40($sp)
/* 040C */ addiu  $a2, $zero, 0x50
/* 0410 */ lw     $t9, 0xC($t1)  # gDLL_amsfx[2]
/* 0414 */ addiu  $a3, $s0, 0x14
/* 0418 */ jalr   $t9
/* 041C */ nop
/* 0420 */ lw     $gp, 0x28($sp)
.L424:
/* 0424 */ lw     $ra, 0x2C($sp)
.L428:
/* 0428 */ lw     $s0, 0x24($sp)
/* 042C */ addiu  $sp, $sp, 0x40
/* 0430 */ jr     $ra
/* 0434 */ nop

# export 3
glabel DR_Shackle_print
/* 0438 */ lui    $gp, 0x0
/* 043C */ ori    $gp, $gp, 0x0
/* 0440 */ nop
/* 0444 */ addiu  $sp, $sp, -0x38
/* 0448 */ sw     $s3, 0x2C($sp)
/* 044C */ or     $s3, $a0, $zero
/* 0450 */ sw     $ra, 0x34($sp)
/* 0454 */ sw     $gp, 0x30($sp)
/* 0458 */ sw     $s2, 0x28($sp)
/* 045C */ sw     $s1, 0x24($sp)
/* 0460 */ sw     $s0, 0x20($sp)
/* 0464 */ lw     $s2, 0xB8($s3)
/* 0468 */ lb     $t8, 0x4F($sp)
/* 046C */ lh     $t7, 0x1E($s2)
/* 0470 */ bltzl  $t7, .L504
/* 0474 */ lw     $ra, 0x34($sp)
/* 0478 */ beql   $t8, $zero, .L504
/* 047C */ lw     $ra, 0x34($sp)
/* 0480 */ lw     $t9, 0x48($sp)
/* 0484 */ lui    $at, 0x3F80
/* 0488 */ mtc1   $at, $f4
/* 048C */ sw     $t9, 0x10($sp)
/* 0490 */ lw     $t9, GOT_objDrawModel($gp)
/* 0494 */ or     $a0, $s3, $zero
/* 0498 */ swc1   $f4, 0x14($sp)
/* 049C */ jalr   $t9
/* 04A0 */ nop
/* 04A4 */ lw     $v1, 0x18($s2)
/* 04A8 */ lw     $gp, 0x30($sp)
/* 04AC */ or     $s1, $zero, $zero
/* 04B0 */ blez   $v1, .L500
/* 04B4 */ or     $s0, $s2, $zero
.L4B8:
/* 04B8 */ lw     $v0, 0x0($s0)
/* 04BC */ or     $a0, $s3, $zero
/* 04C0 */ addu   $t0, $s2, $s1
/* 04C4 */ beqz   $v0, .L4F0
/* 04C8 */ addiu  $a2, $v0, 0xC
/* 04CC */ lw     $t9, GOT_objGetAttachPoint($gp)
/* 04D0 */ lbu    $a1, 0x1F($t0)
/* 04D4 */ addiu  $t1, $v0, 0x14
/* 04D8 */ sw     $t1, 0x10($sp)
/* 04DC */ sw     $zero, 0x14($sp)
/* 04E0 */ jalr   $t9
/* 04E4 */ addiu  $a3, $v0, 0x10
/* 04E8 */ lw     $gp, 0x30($sp)
/* 04EC */ lw     $v1, 0x18($s2)
.L4F0:
/* 04F0 */ addiu  $s1, $s1, 0x1
/* 04F4 */ slt    $at, $s1, $v1
/* 04F8 */ bnez   $at, .L4B8
/* 04FC */ addiu  $s0, $s0, 0x4
.L500:
/* 0500 */ lw     $ra, 0x34($sp)
.L504:
/* 0504 */ lw     $s0, 0x20($sp)
/* 0508 */ lw     $s1, 0x24($sp)
/* 050C */ lw     $s2, 0x28($sp)
/* 0510 */ lw     $s3, 0x2C($sp)
/* 0514 */ jr     $ra
/* 0518 */ addiu  $sp, $sp, 0x38

# export 4
glabel DR_Shackle_free
/* 051C */ lui    $gp, 0x0
/* 0520 */ ori    $gp, $gp, 0x0
/* 0524 */ nop
/* 0528 */ addiu  $sp, $sp, -0x20
/* 052C */ sw     $ra, 0x1C($sp)
/* 0530 */ sw     $gp, 0x18($sp)
/* 0534 */ sw     $a1, 0x24($sp)
/* 0538 */ lw     $t9, GOT_objFreeObjectType($gp)
/* 053C */ addiu  $a1, $zero, 0x39
/* 0540 */ jalr   $t9
/* 0544 */ nop
/* 0548 */ lw     $gp, 0x18($sp)
/* 054C */ lw     $ra, 0x1C($sp)
/* 0550 */ addiu  $sp, $sp, 0x20
/* 0554 */ jr     $ra
/* 0558 */ nop

# export 5
glabel DR_Shackle_getModelFlags
/* 055C */ sw     $a0, 0x0($sp)
/* 0560 */ or     $v0, $zero, $zero
/* 0564 */ jr     $ra
/* 0568 */ nop

# export 6
glabel DR_Shackle_getStateSize
/* 056C */ sw     $a0, 0x0($sp)
/* 0570 */ sw     $a1, 0x4($sp)
/* 0574 */ addiu  $v0, $zero, 0x24
/* 0578 */ jr     $ra
/* 057C */ nop

# hangs itself between two joints of the given model, draws itself and moves its chain
# export 7
glabel DR_Shackle_drawOnJoint
/* 0580 */ lui    $gp, 0x0
/* 0584 */ ori    $gp, $gp, 0x0
/* 0588 */ nop
/* 058C */ addiu  $sp, $sp, -0x58
/* 0590 */ sw     $s3, 0x2C($sp)
/* 0594 */ sw     $s0, 0x20($sp)
/* 0598 */ or     $s0, $a1, $zero
/* 059C */ or     $s3, $a0, $zero
/* 05A0 */ sw     $ra, 0x34($sp)
/* 05A4 */ sw     $gp, 0x30($sp)
/* 05A8 */ sw     $s2, 0x28($sp)
/* 05AC */ sw     $s1, 0x24($sp)
/* 05B0 */ sw     $a2, 0x60($sp)
/* 05B4 */ sw     $a3, 0x64($sp)
/* 05B8 */ lw     $s2, 0xB8($s3)
/* 05BC */ lw     $s1, 0x4C($s3)
/* 05C0 */ lh     $t7, 0x1E($s2)
/* 05C4 */ bltzl  $t7, .L5D8
/* 05C8 */ lwc1   $f4, 0xC($s3)
/* 05CC */ b      .L7B8
/* 05D0 */ addiu  $v0, $zero, 0x1
/* 05D4 */ lwc1   $f4, 0xC($s3)
.L5D8:
/* 05D8 */ swc1   $f4, 0x8($s2)
/* 05DC */ lwc1   $f6, 0x10($s3)
/* 05E0 */ swc1   $f6, 0xC($s2)
/* 05E4 */ lwc1   $f8, 0x14($s3)
/* 05E8 */ swc1   $f8, 0x10($s2)
/* 05EC */ lw     $t8, 0x50($s0)
/* 05F0 */ lw     $t0, 0x60($sp)
/* 05F4 */ lb     $t6, 0xAD($s0)
/* 05F8 */ lw     $t5, 0x7C($s0)
/* 05FC */ lw     $t9, 0x2C($t8)
/* 0600 */ sll    $t1, $t0, 2
/* 0604 */ sll    $t7, $t6, 2
/* 0608 */ lb     $t3, 0xAD($s3)
/* 060C */ subu   $t1, $t1, $t0
/* 0610 */ addu   $t8, $t5, $t7
/* 0614 */ lw     $v1, 0x0($t8)
/* 0618 */ sll    $t1, $t1, 3
/* 061C */ addu   $t2, $t9, $t1
/* 0620 */ addu   $t4, $t2, $t3
/* 0624 */ lb     $a0, 0x12($t4)
/* 0628 */ lw     $a1, 0x0($v1)
/* 062C */ sh     $zero, 0x4($s3)
/* 0630 */ sh     $zero, 0x2($s3)
/* 0634 */ lhu    $t0, 0x34($v1)
/* 0638 */ sll    $t6, $a0, 6
/* 063C */ sll    $t7, $a0, 4
/* 0640 */ andi   $t9, $t0, 0x1
/* 0644 */ sll    $t1, $t9, 2
/* 0648 */ addu   $t2, $v1, $t1
/* 064C */ lw     $t3, 0xC($t2)
/* 0650 */ addu   $v0, $t3, $t6
/* 0654 */ lwc1   $f10, 0x30($v0)
/* 0658 */ swc1   $f10, 0x38($sp)
/* 065C */ lwc1   $f16, 0x34($v0)
/* 0660 */ lwc1   $f6, 0x38($sp)
/* 0664 */ swc1   $f16, 0x3C($sp)
/* 0668 */ lwc1   $f18, 0x38($v0)
/* 066C */ lwc1   $f16, 0x3C($sp)
/* 0670 */ swc1   $f18, 0x40($sp)
/* 0674 */ lhu    $t2, 0x34($v1)
/* 0678 */ lw     $t5, 0x20($a1)
/* 067C */ andi   $t4, $t2, 0x1
/* 0680 */ sll    $t3, $t4, 2
/* 0684 */ addu   $t8, $t5, $t7
/* 0688 */ lb     $t9, 0x0($t8)
/* 068C */ addu   $t6, $v1, $t3
/* 0690 */ lw     $t5, 0xC($t6)
/* 0694 */ sll    $t1, $t9, 6
/* 0698 */ lw     $t9, GOT_arctan2f($gp)
/* 069C */ addu   $v0, $t1, $t5
/* 06A0 */ lwc1   $f4, 0x30($v0)
/* 06A4 */ sub.s  $f8, $f4, $f6
/* 06A8 */ lwc1   $f6, 0x40($sp)
/* 06AC */ swc1   $f8, 0x38($sp)
/* 06B0 */ lwc1   $f10, 0x34($v0)
/* 06B4 */ lwc1   $f14, 0x38($sp)
/* 06B8 */ sub.s  $f18, $f10, $f16
/* 06BC */ swc1   $f18, 0x3C($sp)
/* 06C0 */ lwc1   $f4, 0x38($v0)
/* 06C4 */ sub.s  $f8, $f4, $f6
/* 06C8 */ swc1   $f8, 0x40($sp)
/* 06CC */ jalr   $t9
/* 06D0 */ lwc1   $f12, 0x40($sp)
/* 06D4 */ lh     $t7, 0x1C($s1)
/* 06D8 */ lw     $gp, 0x30($sp)
/* 06DC */ sll    $t8, $t7, 14
/* 06E0 */ addu   $t0, $t8, $v0
/* 06E4 */ sh     $t0, 0x4($s3)
/* 06E8 */ lw     $t9, GOT_arctan2f($gp)
/* 06EC */ lwc1   $f14, 0x3C($sp)
/* 06F0 */ lwc1   $f12, 0x40($sp)
/* 06F4 */ jalr   $t9
/* 06F8 */ nop
/* 06FC */ lw     $gp, 0x30($sp)
/* 0700 */ sh     $v0, 0x2($s3)
/* 0704 */ addiu  $t9, $s3, 0x14
/* 0708 */ sw     $t9, 0x10($sp)
/* 070C */ lw     $t9, GOT_objGetAttachPoint($gp)
/* 0710 */ sw     $zero, 0x14($sp)
/* 0714 */ lw     $a1, 0x60($sp)
/* 0718 */ or     $a0, $s0, $zero
/* 071C */ addiu  $a2, $s3, 0xC
/* 0720 */ jalr   $t9
/* 0724 */ addiu  $a3, $s3, 0x10
/* 0728 */ lw     $gp, 0x30($sp)
/* 072C */ lui    $at, 0x3F80
/* 0730 */ mtc1   $at, $f10
/* 0734 */ lw     $t9, GOT_objDrawModel($gp)
/* 0738 */ lw     $t2, 0x70($sp)
/* 073C */ or     $a0, $s3, $zero
/* 0740 */ lw     $a1, 0x64($sp)
/* 0744 */ lw     $a2, 0x68($sp)
/* 0748 */ lw     $a3, 0x6C($sp)
/* 074C */ swc1   $f10, 0x14($sp)
/* 0750 */ jalr   $t9
/* 0754 */ sw     $t2, 0x10($sp)
/* 0758 */ lw     $v1, 0x18($s2)
/* 075C */ lw     $gp, 0x30($sp)
/* 0760 */ or     $s1, $zero, $zero
/* 0764 */ blez   $v1, .L7B4
/* 0768 */ or     $s0, $s2, $zero
.L76C:
/* 076C */ lw     $v0, 0x0($s0)
/* 0770 */ or     $a0, $s3, $zero
/* 0774 */ addu   $t4, $s2, $s1
/* 0778 */ beqz   $v0, .L7A4
/* 077C */ addiu  $a2, $v0, 0xC
/* 0780 */ lw     $t9, GOT_objGetAttachPoint($gp)
/* 0784 */ lbu    $a1, 0x1F($t4)
/* 0788 */ addiu  $t3, $v0, 0x14
/* 078C */ sw     $t3, 0x10($sp)
/* 0790 */ sw     $zero, 0x14($sp)
/* 0794 */ jalr   $t9
/* 0798 */ addiu  $a3, $v0, 0x10
/* 079C */ lw     $gp, 0x30($sp)
/* 07A0 */ lw     $v1, 0x18($s2)
.L7A4:
/* 07A4 */ addiu  $s1, $s1, 0x1
/* 07A8 */ slt    $at, $s1, $v1
/* 07AC */ bnez   $at, .L76C
/* 07B0 */ addiu  $s0, $s0, 0x4
.L7B4:
/* 07B4 */ or     $v0, $zero, $zero
.L7B8:
/* 07B8 */ lw     $ra, 0x34($sp)
/* 07BC */ lw     $s0, 0x20($sp)
/* 07C0 */ lw     $s1, 0x24($sp)
/* 07C4 */ lw     $s2, 0x28($sp)
/* 07C8 */ lw     $s3, 0x2C($sp)
/* 07CC */ jr     $ra
/* 07D0 */ addiu  $sp, $sp, 0x58

# number of the attach place from the placement
# export 8
glabel DR_Shackle_getSlot
/* 07D4 */ lw     $v1, 0x4C($a0)
/* 07D8 */ lb     $v0, 0x19($v1)
/* 07DC */ jr     $ra
/* 07E0 */ nop

# sequence callback; command 2 detaches it, 1 attaches it again
glabel DR_Shackle_seqCallback
/* 07E4 */ sw     $a1, 0x4($sp)
/* 07E8 */ lw     $v0, 0xB8($a0)
/* 07EC */ or     $a1, $a2, $zero
/* 07F0 */ addiu  $t0, $zero, 0x2
/* 07F4 */ lw     $v1, 0x0($v0)
/* 07F8 */ addiu  $a3, $zero, 0x1
/* 07FC */ beql   $v1, $zero, .L820
/* 0800 */ lbu    $a0, 0x98($a2)
/* 0804 */ lwc1   $f4, 0xC($a0)
/* 0808 */ swc1   $f4, 0xC($v1)
/* 080C */ lwc1   $f6, 0x10($a0)
/* 0810 */ swc1   $f6, 0x10($v1)
/* 0814 */ lwc1   $f8, 0x14($a0)
/* 0818 */ swc1   $f8, 0x14($v1)
/* 081C */ lbu    $a0, 0x98($a2)
.L820:
/* 0820 */ blezl  $a0, .L888
/* 0824 */ or     $v0, $zero, $zero
/* 0828 */ lbu    $v1, 0x8E($a1)
.L82C:
/* 082C */ addiu  $a1, $a1, 0x1
/* 0830 */ beql   $v1, $a3, .L84C
/* 0834 */ lbu    $t6, 0x1E($v0)
/* 0838 */ beql   $v1, $t0, .L864
/* 083C */ lbu    $t8, 0x1E($v0)
/* 0840 */ b      .L878
/* 0844 */ addu   $v1, $a0, $a2
/* 0848 */ lbu    $t6, 0x1E($v0)
.L84C:
/* 084C */ andi   $t7, $t6, 0xFF7F
/* 0850 */ sb     $t7, 0x1E($v0)
/* 0854 */ lbu    $a0, 0x98($a2)
/* 0858 */ b      .L878
/* 085C */ addu   $v1, $a0, $a2
/* 0860 */ lbu    $t8, 0x1E($v0)
.L864:
/* 0864 */ andi   $t9, $t8, 0xFF7F
/* 0868 */ ori    $t1, $t9, 0x80
/* 086C */ sb     $t1, 0x1E($v0)
/* 0870 */ lbu    $a0, 0x98($a2)
/* 0874 */ addu   $v1, $a0, $a2
.L878:
/* 0878 */ sltu   $at, $a1, $v1
/* 087C */ bnel   $at, $zero, .L82C
/* 0880 */ lbu    $v1, 0x8E($a1)
/* 0884 */ or     $v0, $zero, $zero
.L888:
/* 0888 */ jr     $ra
/* 088C */ nop

dll_rodata
ro_0:
    .asciz " Rope id %i "
    .balign 4
