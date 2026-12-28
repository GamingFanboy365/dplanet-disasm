# DLL 370 (id 0x80A1): CFWindLift (objects: CFWindLift, CFTreasWindLift)
# text 0xF80, rodata 0x60, data 0x0, bss 0x0
.include "dll.inc"

dll_header 7, 1, 0
dll_ctor   CFWindLift_ctor
dll_dtor   CFWindLift_dtor
dll_export CFWindLift_setup  # 0
dll_export CFWindLift_control  # 1
dll_export CFWindLift_update  # 2
dll_export CFWindLift_print  # 3
dll_export CFWindLift_free  # 4
dll_export CFWindLift_getModelFlags  # 5
dll_export CFWindLift_getStateSize  # 6
dll_header_end

dll_got
got_import bitTableGet, 0x10
got_import bitTableSet, 0x14
got_import D_8008C950, 0x18
got_import gDLL_amsfx, 0x1C
got_import objSetModelNo, 0x20
got_import objGetPlayer, 0x24
got_import gDLL_amseq2, 0x28
got_import objGetGroup, 0x2C
got_import objDrawModel, 0x30
got_import vec3fDistanceXZ, 0x34
got_import objSendMessage, 0x38
got_import D_8008C958, 0x3C
dll_gp_relocs
    .word CFWindLift_setup
    .word CFWindLift_control
    .word CFWindLift_print
    .word CFWindLift_free
    .word CFWindLift_liftObject
    .word CFWindLift_resetRider
dll_data_relocs
dll_got_end

dll_text

glabel CFWindLift_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel CFWindLift_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel CFWindLift_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x30
/* 0028 */ sw     $a2, 0x38($sp)
/* 002C */ or     $a2, $a0, $zero
/* 0030 */ sw     $ra, 0x2C($sp)
/* 0034 */ sw     $gp, 0x28($sp)
/* 0038 */ sw     $s3, 0x24($sp)
/* 003C */ sw     $s2, 0x20($sp)
/* 0040 */ sw     $s1, 0x1C($sp)
/* 0044 */ sw     $s0, 0x18($sp)
/* 0048 */ sw     $a0, 0x30($sp)
/* 004C */ lw     $s2, 0xB8($a2)
/* 0050 */ lh     $t6, 0x1E($a1)
/* 0054 */ lui    $at, 0x4000
/* 0058 */ mtc1   $at, $f4
/* 005C */ addiu  $t8, $t6, -0x58
/* 0060 */ sw     $t8, 0x0($s2)
/* 0064 */ sw     $t6, 0x4($s2)
/* 0068 */ lh     $t9, 0x1C($a1)
/* 006C */ sw     $zero, 0x18($s2)
/* 0070 */ swc1   $f4, 0x14($s2)
/* 0074 */ sw     $t9, 0x8($s2)
/* 0078 */ lw     $t9, GOT_bitTableGet($gp)
/* 007C */ addiu  $a0, $zero, 0x57
/* 0080 */ jalr   $t9
/* 0084 */ nop
/* 0088 */ bnez   $v0, .L9C
/* 008C */ lw     $gp, 0x28($sp)
/* 0090 */ lw     $t0, 0x0($s2)
/* 0094 */ slti   $at, $t0, 0x4
/* 0098 */ bnez   $at, .LA4
.L9C:
/* 009C */ addiu  $t1, $zero, 0x3C
/* 00A0 */ sw     $t1, 0x18($s2)
.LA4:
/* 00A4 */ sw     $zero, 0x10($s2)
/* 00A8 */ or     $s0, $zero, $zero
/* 00AC */ addiu  $s1, $s2, 0x1C
/* 00B0 */ addiu  $s3, $zero, 0x150
.LB4:
/* 00B4 */ lw     $t9, GOT_text($gp)
/* 00B8 */ or     $a0, $s1, $zero
/* 00BC */ lw     $a1, 0x0($s2)
/* 00C0 */ addiu  $t9, $t9, %lo(CFWindLift_resetRider)
/* 00C4 */ jalr   $t9
/* 00C8 */ nop
/* 00CC */ addiu  $s0, $s0, 0x18
/* 00D0 */ addiu  $s1, $s1, 0x18
/* 00D4 */ bne    $s0, $s3, .LB4
/* 00D8 */ lw     $gp, 0x28($sp)
/* 00DC */ lw     $ra, 0x2C($sp)
/* 00E0 */ lw     $s0, 0x18($sp)
/* 00E4 */ lw     $s1, 0x1C($sp)
/* 00E8 */ lw     $s2, 0x20($sp)
/* 00EC */ lw     $s3, 0x24($sp)
/* 00F0 */ jr     $ra
/* 00F4 */ addiu  $sp, $sp, 0x30

# export 1
glabel CFWindLift_control
/* 00F8 */ lui    $gp, 0x0
/* 00FC */ ori    $gp, $gp, 0x0
/* 0100 */ nop
/* 0104 */ addiu  $sp, $sp, -0x80
/* 0108 */ sw     $ra, 0x44($sp)
/* 010C */ sw     $gp, 0x40($sp)
/* 0110 */ sw     $s6, 0x3C($sp)
/* 0114 */ sw     $s5, 0x38($sp)
/* 0118 */ sw     $s4, 0x34($sp)
/* 011C */ sw     $s3, 0x30($sp)
/* 0120 */ sw     $s2, 0x2C($sp)
/* 0124 */ sw     $s1, 0x28($sp)
/* 0128 */ sw     $s0, 0x24($sp)
/* 012C */ or     $a1, $a0, $zero
/* 0130 */ lw     $t9, GOT_bitTableGet($gp)
/* 0134 */ lw     $s3, 0xB8($a1)
/* 0138 */ lw     $s1, 0x4C($a1)
/* 013C */ sw     $a1, 0x80($sp)
/* 0140 */ jalr   $t9
/* 0144 */ addiu  $a0, $zero, 0x57
/* 0148 */ bnez   $v0, .L160
/* 014C */ lw     $gp, 0x40($sp)
/* 0150 */ lw     $t6, 0x0($s3)
/* 0154 */ slti   $at, $t6, 0x5
/* 0158 */ bnel   $at, $zero, .L77C
/* 015C */ lw     $ra, 0x44($sp)
.L160:
/* 0160 */ lw     $t7, 0x0($s3)
/* 0164 */ addiu  $at, $zero, 0x2
/* 0168 */ bnel   $t7, $at, .L1C0
/* 016C */ lw     $v0, 0x18($s3)
/* 0170 */ lw     $t9, GOT_bitTableGet($gp)
/* 0174 */ addiu  $a0, $zero, 0x476
/* 0178 */ jalr   $t9
/* 017C */ nop
/* 0180 */ bnez   $v0, .L1BC
/* 0184 */ lw     $gp, 0x40($sp)
/* 0188 */ lw     $t9, GOT_bitTableGet($gp)
/* 018C */ addiu  $a0, $zero, 0x5D
/* 0190 */ jalr   $t9
/* 0194 */ nop
/* 0198 */ beqz   $v0, .L778
/* 019C */ lw     $gp, 0x40($sp)
/* 01A0 */ lw     $t9, GOT_bitTableSet($gp)
/* 01A4 */ addiu  $a0, $zero, 0x476
/* 01A8 */ addiu  $a1, $zero, 0x1
/* 01AC */ jalr   $t9
/* 01B0 */ nop
/* 01B4 */ b      .L778
/* 01B8 */ lw     $gp, 0x40($sp)
.L1BC:
/* 01BC */ lw     $v0, 0x18($s3)
.L1C0:
/* 01C0 */ slti   $v1, $v0, 0x3C
/* 01C4 */ addiu  $t8, $v0, 0x1
/* 01C8 */ beqz   $v1, .L2EC
/* 01CC */ sw     $t8, 0x18($s3)
/* 01D0 */ lw     $t9, GOT_bitTableGet($gp)
/* 01D4 */ lw     $a0, 0x4($s3)
/* 01D8 */ jalr   $t9
/* 01DC */ nop
/* 01E0 */ bnez   $v0, .L2EC
/* 01E4 */ lw     $gp, 0x40($sp)
/* 01E8 */ lw     $t0, GOT_D_8008C950($gp)
/* 01EC */ lw     $v0, 0x18($s3)
/* 01F0 */ addiu  $at, $zero, 0x3C
/* 01F4 */ lbu    $t0, 0x0($t0)
/* 01F8 */ lw     $s0, 0x80($sp)
/* 01FC */ sll    $t1, $t0, 2
/* 0200 */ subu   $t1, $t1, $t0
/* 0204 */ sll    $t1, $t1, 3
/* 0208 */ addu   $t1, $t1, $t0
/* 020C */ sll    $t1, $t1, 2
/* 0210 */ multu  $t1, $v0
/* 0214 */ lh     $t9, 0x0($s0)
/* 0218 */ mflo   $t2
/* 021C */ nop
/* 0220 */ nop
/* 0224 */ multu  $t2, $v0
/* 0228 */ mflo   $t3
/* 022C */ nop
/* 0230 */ nop
/* 0234 */ div    $zero, $t3, $at
/* 0238 */ mflo   $t4
/* 023C */ subu   $t5, $t9, $t4
/* 0240 */ sh     $t5, 0x0($s0)
/* 0244 */ lw     $a0, 0x10($s3)
/* 0248 */ bnel   $a0, $zero, .L290
/* 024C */ lw     $t8, 0x18($s3)
/* 0250 */ lw     $t6, GOT_gDLL_amsfx($gp)
/* 0254 */ sw     $zero, 0x10($sp)
/* 0258 */ sw     $zero, 0x14($sp)
/* 025C */ lw     $t6, 0x0($t6)
/* 0260 */ sw     $zero, 0x18($sp)
/* 0264 */ or     $a0, $s0, $zero
/* 0268 */ lw     $t7, 0x0($t6)
/* 026C */ addiu  $a1, $zero, 0x124
/* 0270 */ addiu  $a2, $zero, 0x7F
/* 0274 */ lw     $t9, 0xC($t7)  # gDLL_amsfx[2]
/* 0278 */ addiu  $a3, $s3, 0x10
/* 027C */ jalr   $t9
/* 0280 */ nop
/* 0284 */ b      .L2D0
/* 0288 */ lw     $gp, 0x40($sp)
/* 028C */ lw     $t8, 0x18($s3)
.L290:
/* 0290 */ lui    $at, 0x4270
/* 0294 */ mtc1   $at, $f8
/* 0298 */ mtc1   $t8, $f4
/* 029C */ lw     $t0, GOT_gDLL_amsfx($gp)
/* 02A0 */ lui    $at, 0x3F80
/* 02A4 */ cvt.s.w $f6, $f4
/* 02A8 */ lw     $t0, 0x0($t0)
/* 02AC */ mtc1   $at, $f16
/* 02B0 */ lw     $t1, 0x0($t0)
/* 02B4 */ div.s  $f10, $f6, $f8
/* 02B8 */ lw     $t9, 0x18($t1)  # gDLL_amsfx[5]
/* 02BC */ add.s  $f18, $f10, $f16
/* 02C0 */ mfc1   $a1, $f18
/* 02C4 */ jalr   $t9
/* 02C8 */ nop
/* 02CC */ lw     $gp, 0x40($sp)
.L2D0:
/* 02D0 */ lw     $t9, GOT_objSetModelNo($gp)
/* 02D4 */ lw     $a0, 0x80($sp)
/* 02D8 */ or     $a1, $zero, $zero
/* 02DC */ jalr   $t9
/* 02E0 */ nop
/* 02E4 */ b      .L778
/* 02E8 */ lw     $gp, 0x40($sp)
.L2EC:
/* 02EC */ lw     $t9, GOT_objSetModelNo($gp)
/* 02F0 */ lw     $a0, 0x80($sp)
/* 02F4 */ addiu  $a1, $zero, 0x1
/* 02F8 */ jalr   $t9
/* 02FC */ nop
/* 0300 */ lw     $gp, 0x40($sp)
/* 0304 */ lw     $a0, 0x8($s3)
/* 0308 */ lw     $t9, GOT_bitTableGet($gp)
/* 030C */ jalr   $t9
/* 0310 */ nop
/* 0314 */ lw     $gp, 0x40($sp)
/* 0318 */ beqz   $v0, .L358
/* 031C */ sw     $v0, 0x68($sp)
/* 0320 */ lw     $t3, GOT_D_8008C950($gp)
/* 0324 */ lw     $s0, 0x80($sp)
/* 0328 */ lbu    $t3, 0x0($t3)
/* 032C */ lh     $t2, 0x0($s0)
/* 0330 */ sll    $t4, $t3, 2
/* 0334 */ addu   $t4, $t4, $t3
/* 0338 */ sll    $t4, $t4, 5
/* 033C */ subu   $t4, $t4, $t3
/* 0340 */ sll    $t4, $t4, 2
/* 0344 */ addu   $t4, $t4, $t3
/* 0348 */ sll    $t4, $t4, 2
/* 034C */ subu   $t5, $t2, $t4
/* 0350 */ b      .L37C
/* 0354 */ sh     $t5, 0x0($s0)
.L358:
/* 0358 */ lw     $t8, GOT_D_8008C950($gp)
/* 035C */ addiu  $at, $zero, 0xCCC
/* 0360 */ lw     $s0, 0x80($sp)
/* 0364 */ lbu    $t8, 0x0($t8)
/* 0368 */ lh     $t7, 0x0($s0)
/* 036C */ multu  $t8, $at
/* 0370 */ mflo   $t0
/* 0374 */ subu   $t1, $t7, $t0
/* 0378 */ sh     $t1, 0x0($s0)
.L37C:
/* 037C */ lw     $t9, 0x10($s3)
/* 0380 */ bnez   $t9, .L3C4
/* 0384 */ nop
/* 0388 */ lw     $t3, GOT_gDLL_amsfx($gp)
/* 038C */ sw     $zero, 0x10($sp)
/* 0390 */ sw     $zero, 0x14($sp)
/* 0394 */ lw     $t3, 0x0($t3)
/* 0398 */ sw     $zero, 0x18($sp)
/* 039C */ or     $a0, $s0, $zero
/* 03A0 */ lw     $t2, 0x0($t3)
/* 03A4 */ addiu  $a1, $zero, 0x124
/* 03A8 */ addiu  $a2, $zero, 0x7F
/* 03AC */ lw     $t9, 0xC($t2)  # gDLL_amsfx[2]
/* 03B0 */ addiu  $a3, $s3, 0x10
/* 03B4 */ jalr   $t9
/* 03B8 */ nop
/* 03BC */ b      .L438
/* 03C0 */ lw     $gp, 0x40($sp)
.L3C4:
/* 03C4 */ beqz   $v0, .L3F4
/* 03C8 */ lui    $at, 0x4000
/* 03CC */ lui    $at, 0x3F80
/* 03D0 */ mtc1   $at, $f4
/* 03D4 */ lwc1   $f0, 0x14($s3)
/* 03D8 */ lui    $at, 0x3D00
/* 03DC */ mtc1   $at, $f8
/* 03E0 */ sub.s  $f6, $f4, $f0
/* 03E4 */ mul.s  $f10, $f6, $f8
/* 03E8 */ add.s  $f16, $f0, $f10
/* 03EC */ b      .L414
/* 03F0 */ swc1   $f16, 0x14($s3)
.L3F4:
/* 03F4 */ lwc1   $f0, 0x14($s3)
/* 03F8 */ mtc1   $at, $f18
/* 03FC */ lui    $at, 0x3D00
/* 0400 */ mtc1   $at, $f6
/* 0404 */ sub.s  $f4, $f18, $f0
/* 0408 */ mul.s  $f8, $f4, $f6
/* 040C */ add.s  $f10, $f0, $f8
/* 0410 */ swc1   $f10, 0x14($s3)
.L414:
/* 0414 */ lw     $t4, GOT_gDLL_amsfx($gp)
/* 0418 */ lw     $a0, 0x10($s3)
/* 041C */ lw     $a1, 0x14($s3)
/* 0420 */ lw     $t4, 0x0($t4)
/* 0424 */ lw     $t5, 0x0($t4)
/* 0428 */ lw     $t9, 0x18($t5)  # gDLL_amsfx[5]
/* 042C */ jalr   $t9
/* 0430 */ nop
/* 0434 */ lw     $gp, 0x40($sp)
.L438:
/* 0438 */ lh     $t8, 0x1A($s1)
/* 043C */ lw     $t9, GOT_objGetPlayer($gp)
/* 0440 */ mtc1   $t8, $f16
/* 0444 */ nop
/* 0448 */ cvt.s.w $f18, $f16
/* 044C */ jalr   $t9
/* 0450 */ swc1   $f18, 0x6C($sp)
/* 0454 */ lw     $gp, 0x40($sp)
/* 0458 */ or     $s0, $v0, $zero
/* 045C */ lw     $a0, 0x4($s3)
/* 0460 */ lw     $t9, GOT_bitTableGet($gp)
/* 0464 */ jalr   $t9
/* 0468 */ nop
/* 046C */ beqz   $v0, .L500
/* 0470 */ lw     $gp, 0x40($sp)
/* 0474 */ lw     $t7, 0x170($s3)
/* 0478 */ srl    $t0, $t7, 31
/* 047C */ bnez   $t0, .L4C0
/* 0480 */ nop
/* 0484 */ lbu    $t6, 0x170($s3)
/* 0488 */ lw     $t2, GOT_gDLL_amseq2($gp)
/* 048C */ or     $a0, $s0, $zero
/* 0490 */ ori    $t3, $t6, 0x80
/* 0494 */ sb     $t3, 0x170($s3)
/* 0498 */ lw     $t2, 0x0($t2)
/* 049C */ sw     $zero, 0x10($sp)
/* 04A0 */ addiu  $a1, $zero, 0x11F
/* 04A4 */ lw     $t4, 0x0($t2)
/* 04A8 */ or     $a2, $zero, $zero
/* 04AC */ or     $a3, $zero, $zero
/* 04B0 */ lw     $t9, 0x4($t4)  # gDLL_amseq2[0]
/* 04B4 */ jalr   $t9
/* 04B8 */ nop
/* 04BC */ lw     $gp, 0x40($sp)
.L4C0:
/* 04C0 */ beqz   $s0, .L5A8
/* 04C4 */ lw     $a0, 0x80($sp)
/* 04C8 */ lw     $t5, 0x68($sp)
/* 04CC */ lw     $t9, GOT_text($gp)
/* 04D0 */ addiu  $t8, $zero, 0x1
/* 04D4 */ sw     $t8, 0x14($sp)
/* 04D8 */ sw     $t5, 0x10($sp)
/* 04DC */ lw     $t7, 0x0($s3)
/* 04E0 */ addiu  $t9, $t9, %lo(CFWindLift_liftObject)
/* 04E4 */ or     $a1, $s0, $zero
/* 04E8 */ addiu  $a2, $s3, 0x1C
/* 04EC */ lw     $a3, 0x6C($sp)
/* 04F0 */ jalr   $t9
/* 04F4 */ sw     $t7, 0x18($sp)
/* 04F8 */ b      .L5A8
/* 04FC */ lw     $gp, 0x40($sp)
.L500:
/* 0500 */ lw     $t0, 0x170($s3)
/* 0504 */ srl    $t1, $t0, 31
/* 0508 */ beql   $t1, $zero, .L550
/* 050C */ lbu    $t5, 0x2C($s3)
/* 0510 */ lw     $t6, GOT_gDLL_amseq2($gp)
/* 0514 */ sw     $zero, 0x10($sp)
/* 0518 */ or     $a0, $s0, $zero
/* 051C */ lw     $t6, 0x0($t6)
/* 0520 */ addiu  $a1, $zero, 0x128
/* 0524 */ or     $a2, $zero, $zero
/* 0528 */ lw     $t3, 0x0($t6)
/* 052C */ or     $a3, $zero, $zero
/* 0530 */ lw     $t9, 0x4($t3)  # gDLL_amseq2[0]
/* 0534 */ jalr   $t9
/* 0538 */ nop
/* 053C */ lbu    $t2, 0x170($s3)
/* 0540 */ lw     $gp, 0x40($sp)
/* 0544 */ andi   $t4, $t2, 0xFF7F
/* 0548 */ sb     $t4, 0x170($s3)
/* 054C */ lbu    $t5, 0x2C($s3)
.L550:
/* 0550 */ andi   $t8, $t5, 0xE0
/* 0554 */ beqz   $t8, .L5A8
/* 0558 */ nop
/* 055C */ lw     $t7, 0x68($s0)
/* 0560 */ or     $a0, $s0, $zero
/* 0564 */ addiu  $a1, $zero, 0x0
/* 0568 */ lw     $t0, 0x0($t7)
/* 056C */ lw     $t9, 0xEC($t0)
/* 0570 */ jalr   $t9
/* 0574 */ nop
/* 0578 */ lbu    $v0, 0x2C($s3)
/* 057C */ mtc1   $zero, $f4
/* 0580 */ lw     $gp, 0x40($sp)
/* 0584 */ andi   $t1, $v0, 0xE
/* 0588 */ beqz   $t1, .L598
/* 058C */ ori    $t6, $v0, 0x2
/* 0590 */ sb     $t6, 0x2C($s3)
/* 0594 */ andi   $v0, $t6, 0xFF
.L598:
/* 0598 */ andi   $t3, $v0, 0xFF0E
/* 059C */ swc1   $f4, 0x28($s3)
/* 05A0 */ sb     $zero, 0x2D($s3)
/* 05A4 */ sb     $t3, 0x2C($s3)
.L5A8:
/* 05A8 */ lw     $t9, GOT_objGetGroup($gp)
/* 05AC */ addiu  $a0, $zero, 0x18
/* 05B0 */ addiu  $a1, $sp, 0x64
/* 05B4 */ jalr   $t9
/* 05B8 */ nop
/* 05BC */ lw     $t2, 0x64($sp)
/* 05C0 */ lw     $gp, 0x40($sp)
/* 05C4 */ or     $s6, $v0, $zero
/* 05C8 */ addiu  $t4, $t2, 0x2
/* 05CC */ slti   $at, $t4, 0xF
/* 05D0 */ bnez   $at, .L5E0
/* 05D4 */ sw     $t4, 0x64($sp)
/* 05D8 */ addiu  $t5, $zero, 0xE
/* 05DC */ sw     $t5, 0x64($sp)
.L5E0:
/* 05E0 */ addiu  $s4, $zero, 0x2
/* 05E4 */ addiu  $v0, $s3, 0x30
/* 05E8 */ addiu  $s5, $zero, -0x1
.L5EC:
/* 05EC */ addiu  $s4, $s4, 0x1
/* 05F0 */ slti   $at, $s4, 0xE
/* 05F4 */ addiu  $v0, $v0, 0x18
/* 05F8 */ bnez   $at, .L5EC
/* 05FC */ sw     $s5, 0x18($v0)
/* 0600 */ lw     $t8, 0x64($sp)
/* 0604 */ addiu  $s4, $zero, 0x2
/* 0608 */ addiu  $s2, $zero, 0x18
/* 060C */ slti   $at, $t8, 0x3
/* 0610 */ bnez   $at, .L720
/* 0614 */ or     $s1, $s5, $zero
.L618:
/* 0618 */ addiu  $s0, $zero, 0x2
/* 061C */ addiu  $v0, $s3, 0x30
/* 0620 */ lw     $a1, 0x0($s6)
.L624:
/* 0624 */ lw     $t7, 0x1C($v0)
/* 0628 */ bnel   $t7, $a1, .L638
/* 062C */ addiu  $s0, $s0, 0x1
/* 0630 */ or     $s1, $s0, $zero
/* 0634 */ addiu  $s0, $s0, 0x1
.L638:
/* 0638 */ slti   $at, $s0, 0xE
/* 063C */ bnez   $at, .L624
/* 0640 */ addiu  $v0, $v0, 0x18
/* 0644 */ bne    $s1, $s5, .L6B0
/* 0648 */ addiu  $s0, $zero, 0x2
.L64C:
/* 064C */ multu  $s0, $s2
/* 0650 */ mflo   $t0
/* 0654 */ addu   $v0, $s3, $t0
/* 0658 */ lw     $t9, 0x1C($v0)
/* 065C */ bnel   $t9, $zero, .L688
/* 0660 */ addiu  $s0, $s0, 0x1
/* 0664 */ lw     $t9, GOT_text($gp)
/* 0668 */ or     $s1, $s0, $zero
/* 066C */ addiu  $a0, $v0, 0x1C
/* 0670 */ addiu  $t9, $t9, %lo(CFWindLift_resetRider)
/* 0674 */ jalr   $t9
/* 0678 */ lw     $a1, 0x0($s3)
/* 067C */ lw     $gp, 0x40($sp)
/* 0680 */ addiu  $s0, $zero, 0x7D0
/* 0684 */ addiu  $s0, $s0, 0x1
.L688:
/* 0688 */ slti   $at, $s0, 0xE
/* 068C */ bnez   $at, .L64C
/* 0690 */ nop
/* 0694 */ beql   $s1, $s5, .L77C
/* 0698 */ lw     $ra, 0x44($sp)
/* 069C */ multu  $s1, $s2
/* 06A0 */ lw     $t1, 0x0($s6)
/* 06A4 */ mflo   $t6
/* 06A8 */ addu   $t3, $s3, $t6
/* 06AC */ sw     $t1, 0x1C($t3)
.L6B0:
/* 06B0 */ multu  $s1, $s2
/* 06B4 */ mflo   $t2
/* 06B8 */ addu   $v0, $s3, $t2
/* 06BC */ sw     $s1, 0x30($v0)
/* 06C0 */ lw     $a1, 0x0($s6)
/* 06C4 */ lhu    $t4, 0xB0($a1)
/* 06C8 */ andi   $t5, $t4, 0x1000
/* 06CC */ bnel   $t5, $zero, .L710
/* 06D0 */ lw     $t0, 0x64($sp)
/* 06D4 */ beqz   $a1, .L70C
/* 06D8 */ lw     $a0, 0x80($sp)
/* 06DC */ lw     $t8, 0x68($sp)
/* 06E0 */ lw     $t9, GOT_text($gp)
/* 06E4 */ sw     $zero, 0x14($sp)
/* 06E8 */ sw     $t8, 0x10($sp)
/* 06EC */ lw     $t7, 0x0($s3)
/* 06F0 */ addiu  $t9, $t9, %lo(CFWindLift_liftObject)
/* 06F4 */ addiu  $a2, $v0, 0x1C
/* 06F8 */ lw     $a3, 0x6C($sp)
/* 06FC */ addiu  $s6, $s6, 0x4
/* 0700 */ jalr   $t9
/* 0704 */ sw     $t7, 0x18($sp)
/* 0708 */ lw     $gp, 0x40($sp)
.L70C:
/* 070C */ lw     $t0, 0x64($sp)
.L710:
/* 0710 */ addiu  $s4, $s4, 0x1
/* 0714 */ slt    $at, $s4, $t0
/* 0718 */ bnel   $at, $zero, .L618
/* 071C */ or     $s1, $s5, $zero
.L720:
/* 0720 */ addiu  $v1, $zero, 0x30
/* 0724 */ addiu  $v0, $s3, 0x30
/* 0728 */ addiu  $a0, $zero, 0x150
.L72C:
/* 072C */ lw     $t9, 0x30($v0)
/* 0730 */ addiu  $v1, $v1, 0x60
/* 0734 */ bnel   $s5, $t9, .L744
/* 0738 */ lw     $t6, 0x48($v0)
/* 073C */ sw     $zero, 0x1C($v0)
/* 0740 */ lw     $t6, 0x48($v0)
.L744:
/* 0744 */ bnel   $s5, $t6, .L754
/* 0748 */ lw     $t1, 0x60($v0)
/* 074C */ sw     $zero, 0x34($v0)
/* 0750 */ lw     $t1, 0x60($v0)
.L754:
/* 0754 */ bnel   $s5, $t1, .L764
/* 0758 */ lw     $t3, 0x78($v0)
/* 075C */ sw     $zero, 0x4C($v0)
/* 0760 */ lw     $t3, 0x78($v0)
.L764:
/* 0764 */ bne    $s5, $t3, .L770
/* 0768 */ nop
/* 076C */ sw     $zero, 0x64($v0)
.L770:
/* 0770 */ bne    $v1, $a0, .L72C
/* 0774 */ addiu  $v0, $v0, 0x60
.L778:
/* 0778 */ lw     $ra, 0x44($sp)
.L77C:
/* 077C */ lw     $s0, 0x24($sp)
/* 0780 */ lw     $s1, 0x28($sp)
/* 0784 */ lw     $s2, 0x2C($sp)
/* 0788 */ lw     $s3, 0x30($sp)
/* 078C */ lw     $s4, 0x34($sp)
/* 0790 */ lw     $s5, 0x38($sp)
/* 0794 */ lw     $s6, 0x3C($sp)
/* 0798 */ jr     $ra
/* 079C */ addiu  $sp, $sp, 0x80

# export 2
glabel CFWindLift_update
/* 07A0 */ sw     $a0, 0x0($sp)
/* 07A4 */ jr     $ra
/* 07A8 */ nop

# export 3
glabel CFWindLift_print
/* 07AC */ lui    $gp, 0x0
/* 07B0 */ ori    $gp, $gp, 0x0
/* 07B4 */ nop
/* 07B8 */ addiu  $sp, $sp, -0x28
/* 07BC */ sw     $ra, 0x24($sp)
/* 07C0 */ sw     $gp, 0x20($sp)
/* 07C4 */ lb     $t6, 0x3F($sp)
/* 07C8 */ lw     $t7, 0x38($sp)
/* 07CC */ lui    $at, 0x3F80
/* 07D0 */ beql   $t6, $zero, .L7F4
/* 07D4 */ lw     $ra, 0x24($sp)
/* 07D8 */ lw     $t9, GOT_objDrawModel($gp)
/* 07DC */ mtc1   $at, $f18
/* 07E0 */ sw     $t7, 0x10($sp)
/* 07E4 */ jalr   $t9
/* 07E8 */ swc1   $f18, 0x14($sp)
/* 07EC */ lw     $gp, 0x20($sp)
/* 07F0 */ lw     $ra, 0x24($sp)
.L7F4:
/* 07F4 */ addiu  $sp, $sp, 0x28
/* 07F8 */ jr     $ra
/* 07FC */ nop

# export 4
glabel CFWindLift_free
/* 0800 */ lui    $gp, 0x0
/* 0804 */ ori    $gp, $gp, 0x0
/* 0808 */ nop
/* 080C */ addiu  $sp, $sp, -0x20
/* 0810 */ sw     $ra, 0x1C($sp)
/* 0814 */ sw     $gp, 0x18($sp)
/* 0818 */ sw     $a1, 0x24($sp)
/* 081C */ lw     $v0, 0xB8($a0)
/* 0820 */ lw     $a1, 0x10($v0)
/* 0824 */ beql   $a1, $zero, .L850
/* 0828 */ lw     $ra, 0x1C($sp)
/* 082C */ lw     $t6, GOT_gDLL_amsfx($gp)
/* 0830 */ or     $a0, $a1, $zero
/* 0834 */ lw     $t6, 0x0($t6)
/* 0838 */ lw     $t7, 0x0($t6)
/* 083C */ lw     $t9, 0x1C($t7)  # gDLL_amsfx[6]
/* 0840 */ jalr   $t9
/* 0844 */ nop
/* 0848 */ lw     $gp, 0x18($sp)
/* 084C */ lw     $ra, 0x1C($sp)
.L850:
/* 0850 */ addiu  $sp, $sp, 0x20
/* 0854 */ jr     $ra
/* 0858 */ nop

# export 5
glabel CFWindLift_getModelFlags
/* 085C */ sw     $a0, 0x0($sp)
/* 0860 */ or     $v0, $zero, $zero
/* 0864 */ jr     $ra
/* 0868 */ nop

# export 6
glabel CFWindLift_getStateSize
/* 086C */ sw     $a0, 0x0($sp)
/* 0870 */ sw     $a1, 0x4($sp)
/* 0874 */ addiu  $v0, $zero, 0x174
/* 0878 */ jr     $ra
/* 087C */ nop

# carries an object up in the air stream, or lets it down; tells it on entry and at the exit
glabel CFWindLift_liftObject
/* 0880 */ lui    $gp, 0x0
/* 0884 */ ori    $gp, $gp, 0x0
/* 0888 */ nop
/* 088C */ addiu  $sp, $sp, -0x38
/* 0890 */ sw     $s0, 0x14($sp)
/* 0894 */ mtc1   $a3, $f14
/* 0898 */ or     $s0, $a2, $zero
/* 089C */ sw     $ra, 0x1C($sp)
/* 08A0 */ sw     $gp, 0x18($sp)
/* 08A4 */ sw     $a0, 0x38($sp)
/* 08A8 */ sw     $a1, 0x3C($sp)
/* 08AC */ lw     $t9, GOT_objGetPlayer($gp)
/* 08B0 */ swc1   $f14, 0x44($sp)
/* 08B4 */ jalr   $t9
/* 08B8 */ nop
/* 08BC */ lw     $v1, 0x3C($sp)
/* 08C0 */ lw     $a2, 0x38($sp)
/* 08C4 */ sw     $v0, 0x34($sp)
/* 08C8 */ lwc1   $f4, 0x10($v1)
/* 08CC */ lwc1   $f6, 0x10($a2)
/* 08D0 */ mtc1   $zero, $f8
/* 08D4 */ lw     $gp, 0x18($sp)
/* 08D8 */ sub.s  $f16, $f4, $f6
/* 08DC */ lwc1   $f14, 0x44($sp)
/* 08E0 */ addiu  $a0, $v1, 0x18
/* 08E4 */ c.lt.s $f16, $f8
/* 08E8 */ nop
/* 08EC */ bc1tl  .LEFC
/* 08F0 */ lw     $ra, 0x1C($sp)
/* 08F4 */ lw     $t9, GOT_vec3fDistanceXZ($gp)
/* 08F8 */ addiu  $a1, $a2, 0x18
/* 08FC */ swc1   $f14, 0x44($sp)
/* 0900 */ jalr   $t9
/* 0904 */ swc1   $f16, 0x30($sp)
/* 0908 */ lui    $at, 0x42E2
/* 090C */ mtc1   $at, $f10
/* 0910 */ lw     $gp, 0x18($sp)
/* 0914 */ lwc1   $f14, 0x44($sp)
/* 0918 */ c.lt.s $f10, $f0
/* 091C */ lwc1   $f16, 0x30($sp)
/* 0920 */ mov.s  $f2, $f0
/* 0924 */ bc1fl  .L940
/* 0928 */ lbu    $a1, 0x10($s0)
/* 092C */ lbu    $t6, 0x10($s0)
/* 0930 */ andi   $t7, $t6, 0xE0
/* 0934 */ beql   $t7, $zero, .LEFC
/* 0938 */ lw     $ra, 0x1C($sp)
/* 093C */ lbu    $a1, 0x10($s0)
.L940:
/* 0940 */ lw     $t0, 0x48($sp)
/* 0944 */ lui    $at, 0x42DC
/* 0948 */ andi   $v0, $a1, 0x80
/* 094C */ beqz   $v0, .L95C
/* 0950 */ or     $v1, $a1, $zero
/* 0954 */ bnel   $t0, $zero, .LEFC
/* 0958 */ lw     $ra, 0x1C($sp)
.L95C:
/* 095C */ mtc1   $at, $f4
/* 0960 */ lw     $t0, 0x48($sp)
/* 0964 */ andi   $t8, $v1, 0xE0
/* 0968 */ c.lt.s $f0, $f4
/* 096C */ lw     $t6, 0x4C($sp)
/* 0970 */ bc1f   .LE50
/* 0974 */ nop
/* 0978 */ beqz   $t8, .L988
/* 097C */ sltiu  $a0, $a1, 0x1
/* 0980 */ beqz   $v0, .LA84
/* 0984 */ nop
.L988:
/* 0988 */ andi   $t9, $a0, 0x80
/* 098C */ beqz   $t9, .L9B4
/* 0990 */ lui    $at, 0x41A0
/* 0994 */ mtc1   $at, $f6
/* 0998 */ ori    $t1, $v1, 0x80
/* 099C */ c.lt.s $f16, $f6
/* 09A0 */ nop
/* 09A4 */ bc1fl  .L9B8
/* 09A8 */ andi   $t2, $v1, 0x2
/* 09AC */ b      .LEF8
/* 09B0 */ sb     $t1, 0x10($s0)
.L9B4:
/* 09B4 */ andi   $t2, $v1, 0x2
.L9B8:
/* 09B8 */ beqz   $t2, .LA10
/* 09BC */ addiu  $a1, $zero, 0xF
/* 09C0 */ div.s  $f10, $f16, $f14
/* 09C4 */ lw     $at, GOT_ro($gp)
/* 09C8 */ ori    $t4, $v1, 0x4
/* 09CC */ ori    $t7, $v1, 0x8
/* 09D0 */ lwc1   $f8, %lo(ro_24)($at)
/* 09D4 */ andi   $t5, $t4, 0xFFF7
/* 09D8 */ andi   $t8, $t7, 0xFFFB
/* 09DC */ c.lt.s $f8, $f10
/* 09E0 */ nop
/* 09E4 */ bc1fl  .L9FC
/* 09E8 */ sb     $t7, 0x10($s0)
/* 09EC */ sb     $t4, 0x10($s0)
/* 09F0 */ b      .LA00
/* 09F4 */ sb     $t5, 0x10($s0)
/* 09F8 */ sb     $t7, 0x10($s0)
.L9FC:
/* 09FC */ sb     $t8, 0x10($s0)
.LA00:
/* 0A00 */ lbu    $t9, 0x10($s0)
/* 0A04 */ andi   $t1, $t9, 0xFFFD
/* 0A08 */ sb     $t1, 0x10($s0)
/* 0A0C */ andi   $v1, $t1, 0xFF
.LA10:
/* 0A10 */ bnez   $t0, .LA74
/* 0A14 */ ori    $t4, $v1, 0x20
/* 0A18 */ ori    $t3, $v1, 0x40
/* 0A1C */ sb     $t3, 0x10($s0)
/* 0A20 */ andi   $t5, $t3, 0xFFDF
/* 0A24 */ sb     $t5, 0x10($s0)
/* 0A28 */ lw     $t9, 0x50($sp)
/* 0A2C */ andi   $t6, $t5, 0xE0
/* 0A30 */ sra    $t7, $t6, 4
/* 0A34 */ sll    $t8, $t7, 8
/* 0A38 */ or     $a3, $t8, $t9
/* 0A3C */ lw     $t9, GOT_objSendMessage($gp)
/* 0A40 */ swc1   $f16, 0x30($sp)
/* 0A44 */ swc1   $f14, 0x44($sp)
/* 0A48 */ lw     $a2, 0x38($sp)
/* 0A4C */ jalr   $t9
/* 0A50 */ lw     $a0, 0x3C($sp)
/* 0A54 */ lbu    $t1, 0x10($s0)
/* 0A58 */ lw     $gp, 0x18($sp)
/* 0A5C */ lw     $t0, 0x48($sp)
/* 0A60 */ lwc1   $f14, 0x44($sp)
/* 0A64 */ lwc1   $f16, 0x30($sp)
/* 0A68 */ andi   $t2, $t1, 0xFF7F
/* 0A6C */ b      .LA80
/* 0A70 */ sb     $t2, 0x10($s0)
.LA74:
/* 0A74 */ sb     $t4, 0x10($s0)
/* 0A78 */ andi   $t5, $t4, 0xFFBF
/* 0A7C */ sb     $t5, 0x10($s0)
.LA80:
/* 0A80 */ lbu    $v1, 0x10($s0)
.LA84:
/* 0A84 */ lw     $at, GOT_ro($gp)
/* 0A88 */ andi   $v0, $v1, 0xE
/* 0A8C */ andi   $t6, $v1, 0x8
/* 0A90 */ lwc1   $f12, %lo(ro_28)($at)
/* 0A94 */ beqz   $v0, .LABC
/* 0A98 */ mov.s  $f18, $f12
/* 0A9C */ beqz   $t6, .LABC
/* 0AA0 */ nop
/* 0AA4 */ bnez   $t0, .LABC
/* 0AA8 */ nop
/* 0AAC */ lw     $at, GOT_ro($gp)
/* 0AB0 */ lwc1   $f4, %lo(ro_2C)($at)
/* 0AB4 */ mul.s  $f14, $f14, $f4
/* 0AB8 */ nop
.LABC:
/* 0ABC */ lw     $at, GOT_ro($gp)
/* 0AC0 */ lwc1   $f6, %lo(ro_30)($at)
/* 0AC4 */ lui    $at, 0x4120
/* 0AC8 */ mtc1   $at, $f8
/* 0ACC */ mul.s  $f14, $f14, $f6
/* 0AD0 */ lui    $at, 0x4040
/* 0AD4 */ c.le.s $f14, $f8
/* 0AD8 */ nop
/* 0ADC */ bc1tl  .LEFC
/* 0AE0 */ lw     $ra, 0x1C($sp)
/* 0AE4 */ mtc1   $at, $f0
/* 0AE8 */ lui    $at, 0x4248
/* 0AEC */ c.lt.s $f16, $f0
/* 0AF0 */ nop
/* 0AF4 */ bc1f   .LB00
/* 0AF8 */ nop
/* 0AFC */ mov.s  $f16, $f0
.LB00:
/* 0B00 */ bnez   $t0, .LC38
/* 0B04 */ nop
/* 0B08 */ mtc1   $at, $f6
/* 0B0C */ lwc1   $f2, 0xC($s0)
/* 0B10 */ lui    $at, 0x41A0
/* 0B14 */ div.s  $f8, $f14, $f6
/* 0B18 */ mul.s  $f10, $f2, $f2
/* 0B1C */ nop
/* 0B20 */ mul.s  $f4, $f10, $f2
/* 0B24 */ nop
/* 0B28 */ mul.s  $f10, $f4, $f8
/* 0B2C */ sub.s  $f0, $f14, $f10
/* 0B30 */ c.lt.s $f0, $f16
/* 0B34 */ nop
/* 0B38 */ bc1f   .LB4C
/* 0B3C */ nop
/* 0B40 */ mtc1   $zero, $f12
/* 0B44 */ b      .LB7C
/* 0B48 */ nop
.LB4C:
/* 0B4C */ sub.s  $f12, $f0, $f16
/* 0B50 */ mtc1   $at, $f14
/* 0B54 */ lui    $at, 0x3F80
/* 0B58 */ c.lt.s $f14, $f12
/* 0B5C */ nop
/* 0B60 */ bc1fl  .LB78
/* 0B64 */ div.s  $f0, $f12, $f14
/* 0B68 */ mtc1   $at, $f0
/* 0B6C */ b      .LB7C
/* 0B70 */ mov.s  $f12, $f0
/* 0B74 */ div.s  $f0, $f12, $f14
.LB78:
/* 0B78 */ mov.s  $f12, $f0
.LB7C:
/* 0B7C */ lw     $at, GOT_ro($gp)
/* 0B80 */ ori    $t7, $v1, 0x1
/* 0B84 */ sb     $t7, 0x10($s0)
/* 0B88 */ lwc1   $f6, %lo(ro_34)($at)
/* 0B8C */ c.lt.s $f2, $f6
/* 0B90 */ nop
/* 0B94 */ bc1f   .LBC0
/* 0B98 */ nop
/* 0B9C */ lbu    $v0, 0x11($s0)
/* 0BA0 */ or     $v1, $v0, $zero
/* 0BA4 */ bgez   $v1, .LBB8
/* 0BA8 */ andi   $t8, $v1, 0x1
/* 0BAC */ beqz   $t8, .LBB8
/* 0BB0 */ nop
/* 0BB4 */ addiu  $t8, $t8, -0x2
.LBB8:
/* 0BB8 */ bnel   $t8, $zero, .LC00
/* 0BBC */ lbu    $t1, 0x10($s0)
.LBC0:
/* 0BC0 */ lw     $at, GOT_ro($gp)
/* 0BC4 */ lwc1   $f4, %lo(ro_38)($at)
/* 0BC8 */ c.lt.s $f4, $f2
/* 0BCC */ nop
/* 0BD0 */ bc1f   .LC30
/* 0BD4 */ nop
/* 0BD8 */ lbu    $v0, 0x11($s0)
/* 0BDC */ or     $v1, $v0, $zero
/* 0BE0 */ bgez   $v1, .LBF4
/* 0BE4 */ andi   $t9, $v1, 0x1
/* 0BE8 */ beqz   $t9, .LBF4
/* 0BEC */ nop
/* 0BF0 */ addiu  $t9, $t9, -0x2
.LBF4:
/* 0BF4 */ bnez   $t9, .LC30
/* 0BF8 */ nop
/* 0BFC */ lbu    $t1, 0x10($s0)
.LC00:
/* 0C00 */ slti   $a0, $v1, 0x3
/* 0C04 */ addiu  $t3, $v0, 0x1
/* 0C08 */ andi   $t2, $t1, 0x8
/* 0C0C */ beqz   $t2, .LC30
/* 0C10 */ nop
/* 0C14 */ bnez   $a0, .LC30
/* 0C18 */ sb     $t3, 0x11($s0)
/* 0C1C */ lbu    $t4, 0x10($s0)
/* 0C20 */ andi   $t6, $t4, 0xFFF7
/* 0C24 */ sb     $t6, 0x10($s0)
/* 0C28 */ ori    $t7, $t6, 0x4
/* 0C2C */ sb     $t7, 0x10($s0)
.LC30:
/* 0C30 */ b      .LD08
/* 0C34 */ lwc1   $f2, 0xC($s0)
.LC38:
/* 0C38 */ beqz   $v0, .LC4C
/* 0C3C */ lui    $at, 0x3F00
/* 0C40 */ lw     $at, GOT_ro($gp)
/* 0C44 */ b      .LC54
/* 0C48 */ lwc1   $f0, %lo(ro_3C)($at)
.LC4C:
/* 0C4C */ mtc1   $at, $f0
/* 0C50 */ nop
.LC54:
/* 0C54 */ lwc1   $f2, 0xC($s0)
/* 0C58 */ lui    $at, 0x3FC0
/* 0C5C */ mtc1   $at, $f8
/* 0C60 */ c.lt.s $f0, $f2
/* 0C64 */ addiu  $t8, $zero, 0x1
/* 0C68 */ bc1fl  .LC7C
/* 0C6C */ lbu    $t9, 0x11($s0)
/* 0C70 */ sb     $t8, 0x11($s0)
/* 0C74 */ lwc1   $f2, 0xC($s0)
/* 0C78 */ lbu    $t9, 0x11($s0)
.LC7C:
/* 0C7C */ mul.s  $f18, $f12, $f8
/* 0C80 */ bnez   $t9, .LD00
/* 0C84 */ nop
/* 0C88 */ lbu    $t1, 0x10($s0)
/* 0C8C */ lui    $at, 0x3F80
/* 0C90 */ andi   $t2, $t1, 0xE
/* 0C94 */ beql   $t2, $zero, .LCC0
/* 0C98 */ mtc1   $at, $f6
/* 0C9C */ lui    $at, 0x3F80
/* 0CA0 */ mtc1   $at, $f10
/* 0CA4 */ lw     $at, GOT_ro($gp)
/* 0CA8 */ lwc1   $f6, %lo(ro_40)($at)
/* 0CAC */ mul.s  $f4, $f14, $f6
/* 0CB0 */ div.s  $f8, $f16, $f4
/* 0CB4 */ b      .LCD4
/* 0CB8 */ sub.s  $f12, $f10, $f8
/* 0CBC */ mtc1   $at, $f6
.LCC0:
/* 0CC0 */ lw     $at, GOT_ro($gp)
/* 0CC4 */ lwc1   $f4, %lo(ro_44)($at)
/* 0CC8 */ mul.s  $f10, $f14, $f4
/* 0CCC */ div.s  $f8, $f16, $f10
/* 0CD0 */ sub.s  $f12, $f6, $f8
.LCD4:
/* 0CD4 */ mtc1   $zero, $f4
/* 0CD8 */ nop
/* 0CDC */ c.lt.s $f12, $f4
/* 0CE0 */ nop
/* 0CE4 */ bc1f   .LCF4
/* 0CE8 */ nop
/* 0CEC */ mtc1   $zero, $f12
/* 0CF0 */ nop
.LCF4:
/* 0CF4 */ mul.s  $f12, $f12, $f12
/* 0CF8 */ b      .LD0C
/* 0CFC */ lui    $at, 0x4100
.LD00:
/* 0D00 */ lw     $at, GOT_ro($gp)
/* 0D04 */ lwc1   $f12, %lo(ro_48)($at)
.LD08:
/* 0D08 */ lui    $at, 0x4100
.LD0C:
/* 0D0C */ mul.s  $f10, $f18, $f12
/* 0D10 */ mtc1   $at, $f14
/* 0D14 */ lw     $at, GOT_ro($gp)
/* 0D18 */ mtc1   $zero, $f4
/* 0D1C */ lwc1   $f6, %lo(ro_4C)($at)
/* 0D20 */ sub.s  $f0, $f10, $f6
/* 0D24 */ add.s  $f8, $f2, $f0
/* 0D28 */ swc1   $f0, 0x8($s0)
/* 0D2C */ swc1   $f8, 0xC($s0)
/* 0D30 */ lwc1   $f2, 0xC($s0)
/* 0D34 */ c.lt.s $f14, $f2
/* 0D38 */ nop
/* 0D3C */ bc1fl  .LD50
/* 0D40 */ c.eq.s $f4, $f2
/* 0D44 */ swc1   $f14, 0xC($s0)
/* 0D48 */ lwc1   $f2, 0xC($s0)
/* 0D4C */ c.eq.s $f4, $f2
.LD50:
/* 0D50 */ nop
/* 0D54 */ bc1fl  .LD6C
/* 0D58 */ lui    $at, 0x41A0
/* 0D5C */ lw     $at, GOT_ro($gp)
/* 0D60 */ lwc1   $f10, %lo(ro_50)($at)
/* 0D64 */ swc1   $f10, 0xC($s0)
/* 0D68 */ lui    $at, 0x41A0
.LD6C:
/* 0D6C */ mtc1   $at, $f6
/* 0D70 */ nop
/* 0D74 */ c.lt.s $f16, $f6
/* 0D78 */ nop
/* 0D7C */ bc1fl  .LDF0
/* 0D80 */ lw     $t3, 0x4C($sp)
/* 0D84 */ beqz   $t0, .LDEC
/* 0D88 */ addiu  $a1, $zero, 0x10
/* 0D8C */ mtc1   $zero, $f8
/* 0D90 */ lbu    $t3, 0x10($s0)
/* 0D94 */ sb     $zero, 0x11($s0)
/* 0D98 */ swc1   $f8, 0xC($s0)
/* 0D9C */ lw     $t9, GOT_objSendMessage($gp)
/* 0DA0 */ andi   $t4, $t3, 0xE0
/* 0DA4 */ lw     $t7, 0x50($sp)
/* 0DA8 */ sra    $t5, $t4, 4
/* 0DAC */ sll    $t6, $t5, 8
/* 0DB0 */ lw     $a2, 0x38($sp)
/* 0DB4 */ lw     $a0, 0x3C($sp)
/* 0DB8 */ jalr   $t9
/* 0DBC */ or     $a3, $t6, $t7
/* 0DC0 */ lbu    $t8, 0x10($s0)
/* 0DC4 */ lw     $gp, 0x18($sp)
/* 0DC8 */ ori    $t9, $t8, 0x80
/* 0DCC */ sb     $t9, 0x10($s0)
/* 0DD0 */ lw     $t1, 0x4C($sp)
/* 0DD4 */ lw     $t2, 0x34($sp)
/* 0DD8 */ beql   $t1, $zero, .LDF0
/* 0DDC */ lw     $t3, 0x4C($sp)
/* 0DE0 */ mtc1   $zero, $f4
/* 0DE4 */ nop
/* 0DE8 */ swc1   $f4, 0x28($t2)
.LDEC:
/* 0DEC */ lw     $t3, 0x4C($sp)
.LDF0:
/* 0DF0 */ lwc1   $f2, 0xC($s0)
/* 0DF4 */ lw     $a0, 0x3C($sp)
/* 0DF8 */ beqz   $t3, .LE20
/* 0DFC */ nop
/* 0E00 */ lw     $t4, 0x68($a0)
/* 0E04 */ mfc1   $a1, $f2
/* 0E08 */ lw     $t5, 0x0($t4)
/* 0E0C */ lw     $t9, 0xEC($t5)
/* 0E10 */ jalr   $t9
/* 0E14 */ nop
/* 0E18 */ b      .LEF8
/* 0E1C */ lw     $gp, 0x18($sp)
.LE20:
/* 0E20 */ lw     $v0, GOT_D_8008C958($gp)
/* 0E24 */ lw     $v1, 0x3C($sp)
/* 0E28 */ lwc1   $f6, 0x0($v0)
/* 0E2C */ lwc1   $f10, 0x10($v1)
/* 0E30 */ mul.s  $f8, $f2, $f6
/* 0E34 */ add.s  $f4, $f10, $f8
/* 0E38 */ swc1   $f4, 0x10($v1)
/* 0E3C */ lwc1   $f6, 0xC($s0)
/* 0E40 */ lwc1   $f10, 0x0($v0)
/* 0E44 */ mul.s  $f8, $f6, $f10
/* 0E48 */ b      .LEF8
/* 0E4C */ swc1   $f8, 0x28($v1)
.LE50:
/* 0E50 */ beqz   $t6, .LE7C
/* 0E54 */ lw     $a0, 0x3C($sp)
/* 0E58 */ swc1   $f2, 0x24($sp)
/* 0E5C */ lw     $t8, 0x68($a0)
/* 0E60 */ addiu  $a1, $zero, 0x0
/* 0E64 */ lw     $t1, 0x0($t8)
/* 0E68 */ lw     $t9, 0xEC($t1)
/* 0E6C */ jalr   $t9
/* 0E70 */ nop
/* 0E74 */ lw     $gp, 0x18($sp)
/* 0E78 */ lwc1   $f2, 0x24($sp)
.LE7C:
/* 0E7C */ lw     $t2, 0x4C($sp)
/* 0E80 */ lui    $at, 0x42E2
/* 0E84 */ bnel   $t2, $zero, .LEFC
/* 0E88 */ lw     $ra, 0x1C($sp)
/* 0E8C */ mtc1   $at, $f4
/* 0E90 */ lw     $t7, 0x50($sp)
/* 0E94 */ lw     $a0, 0x3C($sp)
/* 0E98 */ c.lt.s $f2, $f4
/* 0E9C */ addiu  $a1, $zero, 0x10
/* 0EA0 */ bc1fl  .LEFC
/* 0EA4 */ lw     $ra, 0x1C($sp)
/* 0EA8 */ lbu    $t3, 0x10($s0)
/* 0EAC */ lw     $t9, GOT_objSendMessage($gp)
/* 0EB0 */ lw     $a2, 0x38($sp)
/* 0EB4 */ andi   $t4, $t3, 0xE0
/* 0EB8 */ sra    $t5, $t4, 4
/* 0EBC */ sll    $t6, $t5, 8
/* 0EC0 */ jalr   $t9
/* 0EC4 */ or     $a3, $t6, $t7
/* 0EC8 */ lbu    $t8, 0x10($s0)
/* 0ECC */ lw     $gp, 0x18($sp)
/* 0ED0 */ mtc1   $zero, $f6
/* 0ED4 */ andi   $t1, $t8, 0xFF0E
/* 0ED8 */ andi   $v1, $t1, 0xFF
/* 0EDC */ andi   $t9, $v1, 0xE
/* 0EE0 */ beqz   $t9, .LEF0
/* 0EE4 */ sb     $t1, 0x10($s0)
/* 0EE8 */ ori    $t2, $v1, 0x2
/* 0EEC */ sb     $t2, 0x10($s0)
.LEF0:
/* 0EF0 */ swc1   $f6, 0xC($s0)
/* 0EF4 */ sb     $zero, 0x11($s0)
.LEF8:
/* 0EF8 */ lw     $ra, 0x1C($sp)
.LEFC:
/* 0EFC */ lw     $s0, 0x14($sp)
/* 0F00 */ addiu  $sp, $sp, 0x38
/* 0F04 */ jr     $ra
/* 0F08 */ nop

# clears the data kept for one carried object
glabel CFWindLift_resetRider
/* 0F0C */ lui    $gp, 0x0
/* 0F10 */ ori    $gp, $gp, 0x0
/* 0F14 */ nop
/* 0F18 */ sb     $zero, 0x10($a0)
/* 0F1C */ andi   $t7, $zero, 0xFF0E
/* 0F20 */ addiu  $at, $zero, 0x1
/* 0F24 */ beq    $a1, $at, .LF38
/* 0F28 */ sb     $t7, 0x10($a0)
/* 0F2C */ addiu  $at, $zero, 0x2
/* 0F30 */ bne    $a1, $at, .LF40
/* 0F34 */ or     $v0, $zero, $zero
.LF38:
/* 0F38 */ b      .LF40
/* 0F3C */ addiu  $v0, $zero, 0x2
.LF40:
/* 0F40 */ lbu    $t8, 0x10($a0)
/* 0F44 */ lw     $at, GOT_ro($gp)
/* 0F48 */ mtc1   $zero, $f0
/* 0F4C */ or     $t9, $t8, $v0
/* 0F50 */ sb     $t9, 0x10($a0)
/* 0F54 */ lwc1   $f4, %lo(ro_54)($at)
/* 0F58 */ sw     $zero, 0x0($a0)
/* 0F5C */ sb     $zero, 0x11($a0)
/* 0F60 */ swc1   $f0, 0xC($a0)
/* 0F64 */ swc1   $f0, 0x8($a0)
/* 0F68 */ swc1   $f4, 0x4($a0)
/* 0F6C */ jr     $ra
/* 0F70 */ nop
/* 0F74 */ nop
/* 0F78 */ nop
/* 0F7C */ nop

dll_rodata
ro_0:
    .asciz " Object List Full "
    .balign 4
    .asciz " Moving on Up "
    .balign 4
ro_24:
    .word 0x3F4CCCCD  # 0.8f
ro_28:
    .word 0x3EA5E354  # 0.324f
ro_2C:
    .word 0x3F19999A  # 0.6f
ro_30:
    .word 0x3F19999A  # 0.6f
ro_34:
    .word 0xBE4CCCCD  # -0.2f
ro_38:
    .word 0x3E4CCCCD  # 0.2f
ro_3C:
    .word 0x3DCCCCCD  # 0.1f
ro_40:
    .word 0x3FC66666  # 1.55f
ro_44:
    .word 0x3F8CCCCD  # 1.1f
ro_48:
    .word 0x3C23D70A  # 0.01f
ro_4C:
    .word 0x3E3851EC  # 0.18f
ro_50:
    .word 0xBA83126F  # -0.001f
ro_54:
    .word 0x3DCCCCCD  # 0.1f
    .word 0x00000000
    .word 0x00000000
