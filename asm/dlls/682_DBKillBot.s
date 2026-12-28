# DLL 682 (id 0x81D9): DBKillBot (objects: DBKillBot)
# text 0xCB0, rodata 0x60, data 0x10, bss 0x0
.include "dll.inc"

dll_header 7, 1, 1
dll_ctor   DBKillBot_ctor
dll_dtor   DBKillBot_dtor
dll_export DBKillBot_setup  # 0
dll_export DBKillBot_control  # 1
dll_export DBKillBot_update  # 2
dll_export DBKillBot_print  # 3
dll_export DBKillBot_free  # 4
dll_export DBKillBot_getModelFlags  # 5
dll_export DBKillBot_getStateSize  # 6
dll_header_end

dll_got
got_import bitTableGet, 0x10
got_import func_80060B20, 0x14
got_import objGetGroup, 0x18
got_import gDLL_curves, 0x1C
got_import sinCosF_A, 0x20
got_import sinCosF_B, 0x24
got_import mtxfFromTransform, 0x28
got_import mtxfTransformPoint, 0x2C
got_import gDLL_amsfx, 0x30
got_import D_8008C950, 0x34
got_import mathRnd, 0x38
got_import objListRemove, 0x3C
got_import bitTableSet, 0x40
got_import curveMoveAdvance, 0x44
got_import D_8008C958, 0x48
got_import objGetHit, 0x4C
got_import bcopy, 0x50
dll_gp_relocs
    .word DBKillBot_setup
    .word DBKillBot_control
    .word DBKillBot_update
    .word DBKillBot_free
    .word DBKillBot_placeShields
    .word DBKillBot_collectBoulders
    .word DBKillBot_throwFreeBoulder
dll_data_relocs
dll_got_end

dll_text

glabel DBKillBot_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel DBKillBot_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel DBKillBot_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x28
/* 0028 */ sw     $a2, 0x30($sp)
/* 002C */ or     $a2, $a0, $zero
/* 0030 */ sw     $ra, 0x1C($sp)
/* 0034 */ sw     $gp, 0x18($sp)
/* 0038 */ sw     $a0, 0x28($sp)
/* 003C */ lb     $t6, 0x19($a1)
/* 0040 */ lw     $v1, 0xB8($a2)
/* 0044 */ sll    $t7, $t6, 2
/* 0048 */ subu   $t7, $t7, $t6
/* 004C */ sw     $t7, 0x1C4($v1)
/* 0050 */ lw     $t9, GOT_bitTableGet($gp)
/* 0054 */ lh     $a0, 0x1E($a1)
/* 0058 */ sw     $v1, 0x24($sp)
/* 005C */ jalr   $t9
/* 0060 */ nop
/* 0064 */ lw     $gp, 0x18($sp)
/* 0068 */ beqz   $v0, .L7C
/* 006C */ lw     $v1, 0x24($sp)
/* 0070 */ addiu  $t8, $zero, 0x5
/* 0074 */ b      .L80
/* 0078 */ sb     $t8, 0x1D3($v1)
.L7C:
/* 007C */ sb     $zero, 0x1D3($v1)
.L80:
/* 0080 */ lw     $at, GOT_ro($gp)
/* 0084 */ addiu  $t9, $zero, 0xA
/* 0088 */ sw     $t9, 0x1C8($v1)
/* 008C */ sw     $zero, 0x1CC($v1)
/* 0090 */ sb     $zero, 0x1D4($v1)
/* 0094 */ lwc1   $f4, %lo(ro_2C)($at)
/* 0098 */ swc1   $f4, 0x1AC($v1)
/* 009C */ lw     $ra, 0x1C($sp)
/* 00A0 */ jr     $ra
/* 00A4 */ addiu  $sp, $sp, 0x28

# export 1
glabel DBKillBot_control
/* 00A8 */ lui    $gp, 0x0
/* 00AC */ ori    $gp, $gp, 0x0
/* 00B0 */ nop
/* 00B4 */ addiu  $sp, $sp, -0xD8
/* 00B8 */ sw     $s5, 0x44($sp)
/* 00BC */ sw     $s1, 0x34($sp)
/* 00C0 */ addiu  $s1, $sp, 0x6C
/* 00C4 */ or     $s5, $a0, $zero
/* 00C8 */ sw     $ra, 0x4C($sp)
/* 00CC */ sw     $gp, 0x48($sp)
/* 00D0 */ sw     $s4, 0x40($sp)
/* 00D4 */ sw     $s3, 0x3C($sp)
/* 00D8 */ sw     $s2, 0x38($sp)
/* 00DC */ sw     $s0, 0x30($sp)
/* 00E0 */ sdc1   $f20, 0x28($sp)
/* 00E4 */ lw     $t7, GOT_data($gp)
/* 00E8 */ lw     $s2, 0xB8($s5)
/* 00EC */ lw     $s0, 0x4C($s5)
/* 00F0 */ addiu  $t6, $zero, -0x1
/* 00F4 */ sw     $t6, 0x74($sp)
/* 00F8 */ addiu  $t7, $t7, %lo(data_0)
/* 00FC */ lw     $at, 0x0($t7)
/* 0100 */ lw     $t9, GOT_func_80060B20($gp)
/* 0104 */ lw     $a0, GOT_ro($gp)
/* 0108 */ sw     $at, 0x0($s1)
/* 010C */ lw     $t0, 0x4($t7)
/* 0110 */ lui    $at, 0x3F80
/* 0114 */ mtc1   $at, $f4
/* 0118 */ sw     $t0, 0x4($s1)
/* 011C */ addiu  $a0, $a0, %lo(ro_0)
/* 0120 */ swc1   $f4, 0x68($sp)
/* 0124 */ lw     $a2, 0x1B0($s2)
/* 0128 */ jalr   $t9
/* 012C */ lbu    $a1, 0x1D3($s2)
/* 0130 */ lbu    $t1, 0x1D3($s2)
/* 0134 */ lw     $gp, 0x48($sp)
/* 0138 */ sltiu  $at, $t1, 0x6
/* 013C */ beql   $at, $zero, .L794
/* 0140 */ lbu    $t7, 0x1D4($s2)
/* 0144 */ lw     $at, GOT_ro($gp)
/* 0148 */ sll    $t1, $t1, 2
/* 014C */ addu   $at, $at, $t1
/* 0150 */ lw     $t1, %lo(jtbl_30)($at)
/* 0154 */ addu   $t1, $t1, $gp
/* 0158 */ jr     $t1
/* 015C */ nop
.L160:
/* 0160 */ lw     $t9, GOT_objGetGroup($gp)
/* 0164 */ addiu  $a0, $zero, 0x2B
/* 0168 */ addiu  $a1, $sp, 0x80
/* 016C */ jalr   $t9
/* 0170 */ nop
/* 0174 */ lw     $t2, 0x80($sp)
/* 0178 */ lh     $t3, 0x1C($s0)
/* 017C */ lw     $gp, 0x48($sp)
/* 0180 */ bnel   $t2, $t3, .L794
/* 0184 */ lbu    $t7, 0x1D4($s2)
/* 0188 */ beql   $t2, $zero, .L794
/* 018C */ lbu    $t7, 0x1D4($s2)
/* 0190 */ lw     $t9, GOT_text($gp)
/* 0194 */ or     $a0, $s5, $zero
/* 0198 */ addiu  $t9, $t9, %lo(DBKillBot_placeShields)
/* 019C */ jalr   $t9
/* 01A0 */ nop
/* 01A4 */ lw     $gp, 0x48($sp)
/* 01A8 */ addiu  $t4, $zero, 0x1
/* 01AC */ sb     $t4, 0x1D3($s2)
/* 01B0 */ lh     $t5, 0x2($s5)
/* 01B4 */ lw     $t8, GOT_gDLL_curves($gp)
/* 01B8 */ addiu  $t9, $zero, 0x1
/* 01BC */ sra    $t6, $t5, 3
/* 01C0 */ sh     $t6, 0x1D0($s2)
/* 01C4 */ lw     $t8, 0x0($t8)
/* 01C8 */ sw     $t9, 0x10($sp)
/* 01CC */ addiu  $a0, $s2, 0xA4
/* 01D0 */ lw     $t7, 0x0($t8)
/* 01D4 */ or     $a1, $s5, $zero
/* 01D8 */ lui    $a2, 0x4396
/* 01DC */ lw     $t9, 0x8C($t7)  # gDLL_curves[34]
/* 01E0 */ or     $a3, $s1, $zero
/* 01E4 */ jalr   $t9
/* 01E8 */ nop
/* 01EC */ bnez   $v0, .L790
/* 01F0 */ lw     $gp, 0x48($sp)
/* 01F4 */ lbu    $t0, 0x1D4($s2)
/* 01F8 */ ori    $t1, $t0, 0x1
/* 01FC */ b      .L790
/* 0200 */ sb     $t1, 0x1D4($s2)
.L204:
/* 0204 */ lw     $t9, GOT_sinCosF_A($gp)
/* 0208 */ lh     $a0, 0x1BE($s2)
/* 020C */ jalr   $t9
/* 0210 */ nop
/* 0214 */ lw     $t3, 0x1B0($s2)
/* 0218 */ lui    $at, 0x4416
/* 021C */ mtc1   $at, $f6
/* 0220 */ addiu  $t2, $t3, 0x5
/* 0224 */ mtc1   $t2, $f10
/* 0228 */ mul.s  $f8, $f0, $f6
/* 022C */ lh     $t7, 0x0($s5)
/* 0230 */ lw     $gp, 0x48($sp)
/* 0234 */ cvt.s.w $f16, $f10
/* 0238 */ mtc1   $t7, $f10
/* 023C */ mul.s  $f18, $f8, $f16
/* 0240 */ cvt.s.w $f8, $f10
/* 0244 */ trunc.w.s $f4, $f18
/* 0248 */ mfc1   $t5, $f4
/* 024C */ mtc1   $zero, $f4
/* 0250 */ sll    $t6, $t5, 16
/* 0254 */ sra    $t8, $t6, 16
/* 0258 */ mtc1   $t8, $f6
/* 025C */ nop
/* 0260 */ cvt.s.w $f20, $f6
/* 0264 */ add.s  $f16, $f8, $f20
/* 0268 */ c.le.s $f4, $f20
/* 026C */ trunc.w.s $f18, $f16
/* 0270 */ mfc1   $t0, $f18
/* 0274 */ bc1f   .L284
/* 0278 */ sh     $t0, 0x0($s5)
/* 027C */ b      .L288
/* 0280 */ mov.s  $f0, $f20
.L284:
/* 0284 */ neg.s  $f0, $f20
.L288:
/* 0288 */ lw     $v0, 0x1B0($s2)
/* 028C */ lw     $at, GOT_ro($gp)
/* 0290 */ addiu  $t3, $zero, 0x3
/* 0294 */ addiu  $t1, $v0, 0x1
/* 0298 */ mtc1   $t1, $f10
/* 029C */ lwc1   $f2, %lo(ro_48)($at)
/* 02A0 */ lui    $at, 0x447A
/* 02A4 */ cvt.s.w $f8, $f10
/* 02A8 */ mtc1   $at, $f6
/* 02AC */ lw     $at, GOT_ro($gp)
/* 02B0 */ subu   $t2, $t3, $v0
/* 02B4 */ lw     $t9, GOT_sinCosF_B($gp)
/* 02B8 */ lwc1   $f4, %lo(ro_4C)($at)
/* 02BC */ mul.s  $f16, $f6, $f8
/* 02C0 */ mtc1   $t2, $f8
/* 02C4 */ div.s  $f18, $f0, $f16
/* 02C8 */ cvt.s.w $f16, $f8
/* 02CC */ mul.s  $f10, $f18, $f4
/* 02D0 */ add.s  $f6, $f10, $f2
/* 02D4 */ mul.s  $f18, $f2, $f16
/* 02D8 */ add.s  $f4, $f6, $f18
/* 02DC */ swc1   $f4, 0x68($sp)
/* 02E0 */ lw     $t4, 0x1BC($s2)
/* 02E4 */ sll    $t5, $t4, 19
/* 02E8 */ jalr   $t9
/* 02EC */ sra    $a0, $t5, 16
/* 02F0 */ mtc1   $zero, $f10
/* 02F4 */ lui    $at, 0x3F80
/* 02F8 */ mtc1   $at, $f8
/* 02FC */ c.le.s $f10, $f20
/* 0300 */ lui    $at, 0x447A
/* 0304 */ mtc1   $at, $f16
/* 0308 */ lw     $gp, 0x48($sp)
/* 030C */ bc1f   .L31C
/* 0310 */ mov.s  $f2, $f0
/* 0314 */ b      .L320
/* 0318 */ mov.s  $f0, $f20
.L31C:
/* 031C */ neg.s  $f0, $f20
.L320:
/* 0320 */ div.s  $f6, $f0, $f16
/* 0324 */ lw     $at, GOT_ro($gp)
/* 0328 */ addiu  $a0, $sp, 0x88
/* 032C */ or     $a1, $s5, $zero
/* 0330 */ lwc1   $f4, %lo(ro_50)($at)
/* 0334 */ mul.s  $f10, $f2, $f4
/* 0338 */ sub.s  $f18, $f8, $f6
/* 033C */ mul.s  $f16, $f18, $f10
/* 0340 */ trunc.w.s $f8, $f16
/* 0344 */ mfc1   $t7, $f8
/* 0348 */ nop
/* 034C */ sh     $t7, 0x2($s5)
/* 0350 */ lw     $t9, GOT_mtxfFromTransform($gp)
/* 0354 */ jalr   $t9
/* 0358 */ nop
/* 035C */ lw     $v0, 0x1B4($s2)
/* 0360 */ lw     $gp, 0x48($sp)
/* 0364 */ addiu  $s0, $s2, 0x2C
/* 0368 */ blez   $v0, .L588
/* 036C */ or     $s4, $zero, $zero
/* 0370 */ or     $s3, $s2, $zero
.L374:
/* 0374 */ lw     $a0, 0x0($s3)
/* 0378 */ beql   $a0, $zero, .L578
/* 037C */ addiu  $s4, $s4, 0x1
/* 0380 */ lhu    $t9, 0xB0($a0)
/* 0384 */ andi   $t0, $t9, 0x1000
/* 0388 */ bnel   $t0, $zero, .L578
/* 038C */ addiu  $s4, $s4, 0x1
/* 0390 */ lw     $t1, 0x68($a0)
/* 0394 */ lw     $t3, 0x0($t1)
/* 0398 */ lw     $t9, 0x24($t3)
/* 039C */ jalr   $t9
/* 03A0 */ nop
/* 03A4 */ beqz   $v0, .L3DC
/* 03A8 */ lw     $gp, 0x48($sp)
/* 03AC */ sw     $zero, 0x0($s3)
/* 03B0 */ lw     $t2, 0x1B0($s2)
/* 03B4 */ lw     $t5, 0x1C4($s2)
/* 03B8 */ addiu  $t7, $zero, 0x5
/* 03BC */ addiu  $t4, $t2, -0x1
/* 03C0 */ addiu  $t6, $t5, -0xA
/* 03C4 */ sw     $t4, 0x1B0($s2)
/* 03C8 */ bgtz   $t4, .L3D4
/* 03CC */ sw     $t6, 0x1C4($s2)
/* 03D0 */ sb     $t7, 0x1D3($s2)
.L3D4:
/* 03D4 */ b      .L574
/* 03D8 */ lw     $v0, 0x1B4($s2)
.L3DC:
/* 03DC */ lw     $s1, 0x0($s3)
/* 03E0 */ lw     $t9, GOT_mtxfTransformPoint($gp)
/* 03E4 */ lw     $a1, 0xC($s0)
/* 03E8 */ lw     $a2, 0x10($s0)
/* 03EC */ lw     $a3, 0x14($s0)
/* 03F0 */ addiu  $t0, $s1, 0xC
/* 03F4 */ addiu  $t1, $s1, 0x10
/* 03F8 */ addiu  $t3, $s1, 0x14
/* 03FC */ sw     $t3, 0x18($sp)
/* 0400 */ sw     $t1, 0x14($sp)
/* 0404 */ sw     $t0, 0x10($sp)
/* 0408 */ jalr   $t9
/* 040C */ addiu  $a0, $sp, 0x88
/* 0410 */ mtc1   $zero, $f6
/* 0414 */ lw     $gp, 0x48($sp)
/* 0418 */ c.le.s $f6, $f20
/* 041C */ nop
/* 0420 */ bc1fl  .L434
/* 0424 */ neg.s  $f0, $f20
/* 0428 */ b      .L434
/* 042C */ mov.s  $f0, $f20
/* 0430 */ neg.s  $f0, $f20
.L434:
/* 0434 */ lw     $t9, 0x1B0($s2)
/* 0438 */ sll    $t2, $t9, 2
/* 043C */ subu   $t2, $t2, $t9
/* 0440 */ sll    $t2, $t2, 8
/* 0444 */ mtc1   $t2, $f4
/* 0448 */ nop
/* 044C */ cvt.s.w $f18, $f4
/* 0450 */ c.lt.s $f18, $f0
/* 0454 */ nop
/* 0458 */ bc1fl  .L564
/* 045C */ lh     $t9, 0x0($s0)
/* 0460 */ lw     $t9, GOT_func_80060B20($gp)
/* 0464 */ lw     $a0, GOT_ro($gp)
/* 0468 */ jalr   $t9
/* 046C */ addiu  $a0, $a0, %lo(ro_1C)
/* 0470 */ lh     $a1, 0x0($s0)
/* 0474 */ lw     $v1, 0x1B0($s2)
/* 0478 */ lw     $gp, 0x48($sp)
/* 047C */ mtc1   $a1, $f10
/* 0480 */ sll    $t8, $v1, 2
/* 0484 */ addu   $t8, $t8, $v1
/* 0488 */ cvt.s.w $f16, $f10
/* 048C */ sll    $t8, $t8, 2
/* 0490 */ subu   $t8, $t8, $v1
/* 0494 */ sll    $t8, $t8, 3
/* 0498 */ subu   $t8, $t8, $v1
/* 049C */ sll    $t8, $t8, 2
/* 04A0 */ add.s  $f8, $f16, $f20
/* 04A4 */ subu   $t8, $t8, $v1
/* 04A8 */ sll    $t8, $t8, 5
/* 04AC */ or     $v1, $t8, $zero
/* 04B0 */ trunc.w.s $f6, $f8
/* 04B4 */ mfc1   $a0, $f6
/* 04B8 */ nop
/* 04BC */ sll    $t5, $a0, 16
/* 04C0 */ sra    $t6, $t5, 16
/* 04C4 */ div    $zero, $t6, $t8
/* 04C8 */ or     $a0, $t6, $zero
/* 04CC */ bnez   $v1, .L4D8
/* 04D0 */ nop
/* 04D4 */ break  7
.L4D8:
/* 04D8 */ addiu  $at, $zero, -0x1
/* 04DC */ bne    $v1, $at, .L4F0
/* 04E0 */ lui    $at, 0x8000
/* 04E4 */ bne    $a0, $at, .L4F0
/* 04E8 */ nop
/* 04EC */ break  6
.L4F0:
/* 04F0 */ mfhi   $a0
/* 04F4 */ sll    $t7, $a0, 16
/* 04F8 */ sra    $t0, $t7, 16
/* 04FC */ div    $zero, $a1, $v1
/* 0500 */ mfhi   $a2
/* 0504 */ or     $a0, $t0, $zero
/* 0508 */ bnez   $v1, .L514
/* 050C */ nop
/* 0510 */ break  7
.L514:
/* 0514 */ addiu  $at, $zero, -0x1
/* 0518 */ bne    $v1, $at, .L52C
/* 051C */ lui    $at, 0x8000
/* 0520 */ bne    $a1, $at, .L52C
/* 0524 */ nop
/* 0528 */ break  6
.L52C:
/* 052C */ sll    $t1, $a2, 16
/* 0530 */ sra    $t3, $t1, 16
/* 0534 */ slti   $at, $a0, 0x1555
/* 0538 */ bnez   $at, .L548
/* 053C */ or     $a2, $t3, $zero
/* 0540 */ slt    $at, $t3, $a1
/* 0544 */ beqz   $at, .L55C
.L548:
/* 0548 */ slti   $at, $a0, 0x1556
/* 054C */ beqz   $at, .L560
/* 0550 */ slt    $at, $a1, $a2
/* 0554 */ bnel   $at, $zero, .L564
/* 0558 */ lh     $t9, 0x0($s0)
.L55C:
/* 055C */ sw     $s4, 0x74($sp)
.L560:
/* 0560 */ lh     $t9, 0x0($s0)
.L564:
/* 0564 */ lh     $t2, 0x0($s5)
/* 0568 */ addu   $t4, $t9, $t2
/* 056C */ sh     $t4, 0x0($s1)
/* 0570 */ lw     $v0, 0x1B4($s2)
.L574:
/* 0574 */ addiu  $s4, $s4, 0x1
.L578:
/* 0578 */ slt    $at, $s4, $v0
/* 057C */ addiu  $s3, $s3, 0x4
/* 0580 */ bnez   $at, .L374
/* 0584 */ addiu  $s0, $s0, 0x18
.L588:
/* 0588 */ lw     $t5, 0x74($sp)
/* 058C */ addiu  $at, $zero, -0x1
/* 0590 */ beq    $t5, $at, .L5E4
/* 0594 */ sll    $t6, $t5, 2
/* 0598 */ addu   $s0, $s2, $t6
/* 059C */ lw     $a0, 0x0($s0)
/* 05A0 */ lw     $t8, 0x68($a0)
/* 05A4 */ lw     $t7, 0x0($t8)
/* 05A8 */ lw     $t9, 0x20($t7)
/* 05AC */ jalr   $t9
/* 05B0 */ nop
/* 05B4 */ beqz   $v0, .L5E4
/* 05B8 */ lw     $gp, 0x48($sp)
/* 05BC */ sw     $zero, 0x0($s0)
/* 05C0 */ lw     $t0, 0x1B0($s2)
/* 05C4 */ lw     $t3, 0x1C4($s2)
/* 05C8 */ addiu  $t5, $zero, 0x5
/* 05CC */ addiu  $t1, $t0, -0x1
/* 05D0 */ addiu  $t2, $t3, -0xA
/* 05D4 */ sw     $t1, 0x1B0($s2)
/* 05D8 */ bgtz   $t1, .L5E4
/* 05DC */ sw     $t2, 0x1C4($s2)
/* 05E0 */ sb     $t5, 0x1D3($s2)
.L5E4:
/* 05E4 */ lw     $a0, 0x1CC($s2)
/* 05E8 */ lui    $at, 0x447A
/* 05EC */ bnel   $a0, $zero, .L634
/* 05F0 */ mtc1   $at, $f4
/* 05F4 */ lw     $t6, GOT_gDLL_amsfx($gp)
/* 05F8 */ sw     $zero, 0x10($sp)
/* 05FC */ sw     $zero, 0x14($sp)
/* 0600 */ lw     $t6, 0x0($t6)
/* 0604 */ sw     $zero, 0x18($sp)
/* 0608 */ or     $a0, $s5, $zero
/* 060C */ lw     $t8, 0x0($t6)
/* 0610 */ addiu  $a1, $zero, 0xA2C
/* 0614 */ addiu  $a2, $zero, 0x7F
/* 0618 */ lw     $t9, 0xC($t8)  # gDLL_amsfx[2]
/* 061C */ addiu  $a3, $s2, 0x1CC
/* 0620 */ jalr   $t9
/* 0624 */ nop
/* 0628 */ b      .L790
/* 062C */ lw     $gp, 0x48($sp)
/* 0630 */ mtc1   $at, $f4
.L634:
/* 0634 */ lw     $t7, GOT_gDLL_amsfx($gp)
/* 0638 */ lui    $at, 0x3F80
/* 063C */ div.s  $f18, $f20, $f4
/* 0640 */ lw     $t7, 0x0($t7)
/* 0644 */ mtc1   $at, $f10
/* 0648 */ lw     $t0, 0x0($t7)
/* 064C */ lw     $t9, 0x18($t0)  # gDLL_amsfx[5]
/* 0650 */ add.s  $f16, $f18, $f10
/* 0654 */ mfc1   $a1, $f16
/* 0658 */ jalr   $t9
/* 065C */ nop
/* 0660 */ b      .L790
/* 0664 */ lw     $gp, 0x48($sp)
.L668:
/* 0668 */ lw     $t9, GOT_text($gp)
/* 066C */ lui    $at, 0x3F80
/* 0670 */ mtc1   $at, $f8
/* 0674 */ addiu  $t9, $t9, %lo(DBKillBot_collectBoulders)
/* 0678 */ or     $a0, $s5, $zero
/* 067C */ addiu  $a1, $s2, 0x14
/* 0680 */ addiu  $a2, $s2, 0x1B8
/* 0684 */ jalr   $t9
/* 0688 */ swc1   $f8, 0x1AC($s2)
/* 068C */ lw     $gp, 0x48($sp)
/* 0690 */ addiu  $t1, $zero, 0x258
/* 0694 */ addiu  $t3, $zero, 0x3
/* 0698 */ sw     $t1, 0x1C0($s2)
/* 069C */ b      .L790
/* 06A0 */ sb     $t3, 0x1D3($s2)
.L6A4:
/* 06A4 */ lw     $t4, GOT_D_8008C950($gp)
/* 06A8 */ lw     $t2, 0x1C0($s2)
/* 06AC */ addiu  $t7, $zero, 0x4
/* 06B0 */ lbu    $t4, 0x0($t4)
/* 06B4 */ subu   $t5, $t2, $t4
/* 06B8 */ bgez   $t5, .L790
/* 06BC */ sw     $t5, 0x1C0($s2)
/* 06C0 */ lw     $t8, 0x1B8($s2)
/* 06C4 */ sb     $t7, 0x1D3($s2)
/* 06C8 */ b      .L790
/* 06CC */ sb     $t8, 0x1D2($s2)
.L6D0:
/* 06D0 */ lw     $t9, GOT_mathRnd($gp)
/* 06D4 */ or     $a0, $zero, $zero
/* 06D8 */ addiu  $a1, $zero, 0x4
/* 06DC */ jalr   $t9
/* 06E0 */ nop
/* 06E4 */ bnez   $v0, .L790
/* 06E8 */ lw     $gp, 0x48($sp)
/* 06EC */ lw     $t9, GOT_text($gp)
/* 06F0 */ or     $a0, $s5, $zero
/* 06F4 */ addiu  $a1, $s2, 0x14
/* 06F8 */ addiu  $t9, $t9, %lo(DBKillBot_throwFreeBoulder)
/* 06FC */ jalr   $t9
/* 0700 */ lw     $a2, 0x1B8($s2)
/* 0704 */ lb     $t0, 0x1D2($s2)
/* 0708 */ lw     $gp, 0x48($sp)
/* 070C */ addiu  $t3, $zero, 0x3
/* 0710 */ addiu  $t9, $t0, -0x1
/* 0714 */ sb     $t9, 0x1D2($s2)
/* 0718 */ lb     $t1, 0x1D2($s2)
/* 071C */ addiu  $t2, $zero, 0x258
/* 0720 */ bnel   $t1, $zero, .L794
/* 0724 */ lbu    $t7, 0x1D4($s2)
/* 0728 */ sb     $t3, 0x1D3($s2)
/* 072C */ b      .L790
/* 0730 */ sw     $t2, 0x1C0($s2)
.L734:
/* 0734 */ lbu    $t4, 0x1D4($s2)
/* 0738 */ or     $a0, $s5, $zero
/* 073C */ andi   $t5, $t4, 0xFFFE
/* 0740 */ sb     $t5, 0x1D4($s2)
/* 0744 */ lw     $t9, GOT_objListRemove($gp)
/* 0748 */ jalr   $t9
/* 074C */ nop
/* 0750 */ lw     $gp, 0x48($sp)
/* 0754 */ lh     $a0, 0x1E($s0)
/* 0758 */ addiu  $a1, $zero, 0x1
/* 075C */ lw     $t9, GOT_bitTableSet($gp)
/* 0760 */ jalr   $t9
/* 0764 */ nop
/* 0768 */ lw     $gp, 0x48($sp)
/* 076C */ lw     $a0, 0x1CC($s2)
/* 0770 */ lw     $t6, GOT_gDLL_amsfx($gp)
/* 0774 */ lw     $t6, 0x0($t6)
/* 0778 */ lw     $t8, 0x0($t6)
/* 077C */ lw     $t9, 0x1C($t8)  # gDLL_amsfx[6]
/* 0780 */ jalr   $t9
/* 0784 */ nop
/* 0788 */ lw     $gp, 0x48($sp)
/* 078C */ sw     $zero, 0x1CC($s2)
.L790:
/* 0790 */ lbu    $t7, 0x1D4($s2)
.L794:
/* 0794 */ andi   $t0, $t7, 0x1
/* 0798 */ beql   $t0, $zero, .L814
/* 079C */ lw     $t6, 0x1C4($s2)
/* 07A0 */ lw     $t9, GOT_curveMoveAdvance($gp)
/* 07A4 */ addiu  $s0, $s2, 0xA4
/* 07A8 */ or     $a0, $s0, $zero
/* 07AC */ jalr   $t9
/* 07B0 */ lw     $a1, 0x1AC($s2)
/* 07B4 */ bnez   $v0, .L7C8
/* 07B8 */ lw     $gp, 0x48($sp)
/* 07BC */ lw     $t1, 0xB4($s2)
/* 07C0 */ beql   $t1, $zero, .L7FC
/* 07C4 */ lwc1   $f6, 0x10C($s2)
.L7C8:
/* 07C8 */ lw     $t3, GOT_gDLL_curves($gp)
/* 07CC */ or     $a0, $s0, $zero
/* 07D0 */ lw     $t3, 0x0($t3)
/* 07D4 */ lw     $t2, 0x0($t3)
/* 07D8 */ lw     $t9, 0x90($t2)  # gDLL_curves[35]
/* 07DC */ jalr   $t9
/* 07E0 */ nop
/* 07E4 */ beqz   $v0, .L7F8
/* 07E8 */ lw     $gp, 0x48($sp)
/* 07EC */ lbu    $t4, 0x1D4($s2)
/* 07F0 */ andi   $t5, $t4, 0xFFFE
/* 07F4 */ sb     $t5, 0x1D4($s2)
.L7F8:
/* 07F8 */ lwc1   $f6, 0x10C($s2)
.L7FC:
/* 07FC */ swc1   $f6, 0xC($s5)
/* 0800 */ lwc1   $f4, 0x110($s2)
/* 0804 */ swc1   $f4, 0x10($s5)
/* 0808 */ lwc1   $f18, 0x114($s2)
/* 080C */ swc1   $f18, 0x14($s5)
/* 0810 */ lw     $t6, 0x1C4($s2)
.L814:
/* 0814 */ lw     $at, GOT_D_8008C958($gp)
/* 0818 */ lwc1   $f4, 0x68($sp)
/* 081C */ mtc1   $t6, $f10
/* 0820 */ lwc1   $f8, 0x0($at)
/* 0824 */ lw     $t3, 0x1BC($s2)
/* 0828 */ cvt.s.w $f16, $f10
/* 082C */ mul.s  $f6, $f16, $f8
/* 0830 */ nop
/* 0834 */ mul.s  $f18, $f6, $f4
/* 0838 */ trunc.w.s $f10, $f18
/* 083C */ mfc1   $t7, $f10
/* 0840 */ nop
/* 0844 */ sll    $t0, $t7, 16
/* 0848 */ sra    $t1, $t0, 16
/* 084C */ addu   $t2, $t3, $t1
/* 0850 */ sw     $t2, 0x1BC($s2)
/* 0854 */ lw     $ra, 0x4C($sp)
/* 0858 */ ldc1   $f20, 0x28($sp)
/* 085C */ lw     $s0, 0x30($sp)
/* 0860 */ lw     $s1, 0x34($sp)
/* 0864 */ lw     $s2, 0x38($sp)
/* 0868 */ lw     $s3, 0x3C($sp)
/* 086C */ lw     $s4, 0x40($sp)
/* 0870 */ lw     $s5, 0x44($sp)
/* 0874 */ jr     $ra
/* 0878 */ addiu  $sp, $sp, 0xD8

# export 2
glabel DBKillBot_update
/* 087C */ lui    $gp, 0x0
/* 0880 */ ori    $gp, $gp, 0x0
/* 0884 */ nop
/* 0888 */ addiu  $sp, $sp, -0x28
/* 088C */ sw     $ra, 0x1C($sp)
/* 0890 */ sw     $gp, 0x18($sp)
/* 0894 */ lw     $v1, 0xB8($a0)
/* 0898 */ or     $a1, $zero, $zero
/* 089C */ or     $a2, $zero, $zero
/* 08A0 */ lbu    $t6, 0x1D3($v1)
/* 08A4 */ slti   $at, $t6, 0x2
/* 08A8 */ bnel   $at, $zero, .L914
/* 08AC */ lw     $ra, 0x1C($sp)
/* 08B0 */ lw     $t9, GOT_objGetHit($gp)
/* 08B4 */ or     $a3, $zero, $zero
/* 08B8 */ sw     $v1, 0x24($sp)
/* 08BC */ jalr   $t9
/* 08C0 */ sw     $a0, 0x28($sp)
/* 08C4 */ addiu  $at, $zero, 0xF
/* 08C8 */ lw     $gp, 0x18($sp)
/* 08CC */ bne    $v0, $at, .L910
/* 08D0 */ lw     $v1, 0x24($sp)
/* 08D4 */ lw     $t7, 0x1C8($v1)
/* 08D8 */ addiu  $t9, $t7, -0x1
/* 08DC */ bgtz   $t9, .L910
/* 08E0 */ sw     $t9, 0x1C8($v1)
/* 08E4 */ lw     $t0, 0x28($sp)
/* 08E8 */ lw     $t9, GOT_bitTableSet($gp)
/* 08EC */ addiu  $a1, $zero, 0x1
/* 08F0 */ lw     $v0, 0x4C($t0)
/* 08F4 */ lh     $a0, 0x1E($v0)
/* 08F8 */ jalr   $t9
/* 08FC */ sw     $v1, 0x24($sp)
/* 0900 */ lw     $v1, 0x24($sp)
/* 0904 */ lw     $gp, 0x18($sp)
/* 0908 */ addiu  $t1, $zero, 0x5
/* 090C */ sb     $t1, 0x1D3($v1)
.L910:
/* 0910 */ lw     $ra, 0x1C($sp)
.L914:
/* 0914 */ addiu  $sp, $sp, 0x28
/* 0918 */ jr     $ra
/* 091C */ nop

# export 3
glabel DBKillBot_print
/* 0920 */ sw     $a0, 0x0($sp)
/* 0924 */ sw     $a1, 0x4($sp)
/* 0928 */ sw     $a2, 0x8($sp)
/* 092C */ sw     $a3, 0xC($sp)
/* 0930 */ jr     $ra
/* 0934 */ nop

# export 4
glabel DBKillBot_free
/* 0938 */ lui    $gp, 0x0
/* 093C */ ori    $gp, $gp, 0x0
/* 0940 */ nop
/* 0944 */ addiu  $sp, $sp, -0x20
/* 0948 */ sw     $ra, 0x1C($sp)
/* 094C */ sw     $gp, 0x18($sp)
/* 0950 */ sw     $a1, 0x24($sp)
/* 0954 */ lw     $v0, 0xB8($a0)
/* 0958 */ lw     $a1, 0x1CC($v0)
/* 095C */ beql   $a1, $zero, .L988
/* 0960 */ lw     $ra, 0x1C($sp)
/* 0964 */ lw     $t6, GOT_gDLL_amsfx($gp)
/* 0968 */ or     $a0, $a1, $zero
/* 096C */ lw     $t6, 0x0($t6)
/* 0970 */ lw     $t7, 0x0($t6)
/* 0974 */ lw     $t9, 0x1C($t7)  # gDLL_amsfx[6]
/* 0978 */ jalr   $t9
/* 097C */ nop
/* 0980 */ lw     $gp, 0x18($sp)
/* 0984 */ lw     $ra, 0x1C($sp)
.L988:
/* 0988 */ addiu  $sp, $sp, 0x20
/* 098C */ jr     $ra
/* 0990 */ nop

# export 5
glabel DBKillBot_getModelFlags
/* 0994 */ sw     $a0, 0x0($sp)
/* 0998 */ or     $v0, $zero, $zero
/* 099C */ jr     $ra
/* 09A0 */ nop

# export 6
glabel DBKillBot_getStateSize
/* 09A4 */ sw     $a0, 0x0($sp)
/* 09A8 */ sw     $a1, 0x4($sp)
/* 09AC */ addiu  $v0, $zero, 0x1D8
/* 09B0 */ jr     $ra
/* 09B4 */ nop

# spreads the objects of group 0x2B (DBshooterball) evenly on a circle and stores their angles
glabel DBKillBot_placeShields
/* 09B8 */ lui    $gp, 0x0
/* 09BC */ ori    $gp, $gp, 0x0
/* 09C0 */ nop
/* 09C4 */ addiu  $sp, $sp, -0x50
/* 09C8 */ sw     $fp, 0x48($sp)
/* 09CC */ or     $fp, $a0, $zero
/* 09D0 */ sw     $ra, 0x4C($sp)
/* 09D4 */ sw     $gp, 0x44($sp)
/* 09D8 */ sw     $s7, 0x40($sp)
/* 09DC */ sw     $s6, 0x3C($sp)
/* 09E0 */ sw     $s5, 0x38($sp)
/* 09E4 */ sw     $s4, 0x34($sp)
/* 09E8 */ sw     $s3, 0x30($sp)
/* 09EC */ sw     $s2, 0x2C($sp)
/* 09F0 */ sw     $s1, 0x28($sp)
/* 09F4 */ sw     $s0, 0x24($sp)
/* 09F8 */ sdc1   $f22, 0x18($sp)
/* 09FC */ sdc1   $f20, 0x10($sp)
/* 0A00 */ lw     $t9, GOT_objGetGroup($gp)
/* 0A04 */ lw     $s7, 0xB8($fp)
/* 0A08 */ lw     $s1, 0x4C($fp)
/* 0A0C */ addiu  $a0, $zero, 0x2B
/* 0A10 */ jalr   $t9
/* 0A14 */ addiu  $a1, $s7, 0x1B4
/* 0A18 */ lw     $v1, 0x1B4($s7)
/* 0A1C */ ori    $t7, $zero, 0xFFFF
/* 0A20 */ lh     $t6, 0x1A($s1)
/* 0A24 */ div    $zero, $t7, $v1
/* 0A28 */ mflo   $s6
/* 0A2C */ mtc1   $t6, $f4
/* 0A30 */ sll    $t8, $s6, 16
/* 0A34 */ sra    $t9, $t8, 16
/* 0A38 */ lw     $gp, 0x44($sp)
/* 0A3C */ or     $a0, $v0, $zero
/* 0A40 */ or     $s6, $t9, $zero
/* 0A44 */ or     $s0, $zero, $zero
/* 0A48 */ or     $s4, $zero, $zero
/* 0A4C */ cvt.s.w $f20, $f4
/* 0A50 */ bnez   $v1, .LA5C
/* 0A54 */ nop
/* 0A58 */ break  7
.LA5C:
/* 0A5C */ addiu  $at, $zero, -0x1
/* 0A60 */ bne    $v1, $at, .LA74
/* 0A64 */ lui    $at, 0x8000
/* 0A68 */ bne    $t7, $at, .LA74
/* 0A6C */ nop
/* 0A70 */ break  6
.LA74:
/* 0A74 */ blezl  $v1, .LB24
/* 0A78 */ sw     $v1, 0x1B0($s7)
/* 0A7C */ mtc1   $zero, $f22
/* 0A80 */ or     $s1, $s7, $zero
/* 0A84 */ or     $s5, $a0, $zero
/* 0A88 */ addiu  $s2, $s7, 0x2C
.LA8C:
/* 0A8C */ lw     $t0, 0x0($s5)
/* 0A90 */ sll    $a0, $s0, 16
/* 0A94 */ sra    $t1, $a0, 16
/* 0A98 */ sw     $t0, 0x0($s1)
/* 0A9C */ lw     $t9, GOT_sinCosF_A($gp)
/* 0AA0 */ or     $s3, $s2, $zero
/* 0AA4 */ or     $a0, $t1, $zero
/* 0AA8 */ jalr   $t9
/* 0AAC */ nop
/* 0AB0 */ mul.s  $f6, $f0, $f20
/* 0AB4 */ lw     $gp, 0x44($sp)
/* 0AB8 */ sll    $a0, $s0, 16
/* 0ABC */ sra    $t2, $a0, 16
/* 0AC0 */ or     $a0, $t2, $zero
/* 0AC4 */ swc1   $f6, 0xC($s2)
/* 0AC8 */ lw     $t9, GOT_sinCosF_B($gp)
/* 0ACC */ jalr   $t9
/* 0AD0 */ nop
/* 0AD4 */ mul.s  $f8, $f0, $f20
/* 0AD8 */ lw     $gp, 0x44($sp)
/* 0ADC */ swc1   $f22, 0x10($s3)
/* 0AE0 */ sh     $s0, 0x0($s3)
/* 0AE4 */ addiu  $s4, $s4, 0x1
/* 0AE8 */ addiu  $s1, $s1, 0x4
/* 0AEC */ addiu  $s5, $s5, 0x4
/* 0AF0 */ swc1   $f8, 0x14($s3)
/* 0AF4 */ lh     $t3, 0x0($fp)
/* 0AF8 */ lw     $t5, -0x4($s1)
/* 0AFC */ addiu  $s2, $s2, 0x18
/* 0B00 */ addu   $t4, $s0, $t3
/* 0B04 */ sh     $t4, 0x0($t5)
/* 0B08 */ lw     $v1, 0x1B4($s7)
/* 0B0C */ addu   $s0, $s0, $s6
/* 0B10 */ sll    $t6, $s0, 16
/* 0B14 */ slt    $at, $s4, $v1
/* 0B18 */ bnez   $at, .LA8C
/* 0B1C */ sra    $s0, $t6, 16
/* 0B20 */ sw     $v1, 0x1B0($s7)
.LB24:
/* 0B24 */ lw     $ra, 0x4C($sp)
/* 0B28 */ ldc1   $f20, 0x10($sp)
/* 0B2C */ ldc1   $f22, 0x18($sp)
/* 0B30 */ lw     $s0, 0x24($sp)
/* 0B34 */ lw     $s1, 0x28($sp)
/* 0B38 */ lw     $s2, 0x2C($sp)
/* 0B3C */ lw     $s3, 0x30($sp)
/* 0B40 */ lw     $s4, 0x34($sp)
/* 0B44 */ lw     $s5, 0x38($sp)
/* 0B48 */ lw     $s6, 0x3C($sp)
/* 0B4C */ lw     $s7, 0x40($sp)
/* 0B50 */ lw     $fp, 0x48($sp)
/* 0B54 */ jr     $ra
/* 0B58 */ addiu  $sp, $sp, 0x50

# copies the list of group 0x2D (DBkillboulder) into its state
glabel DBKillBot_collectBoulders
/* 0B5C */ lui    $gp, 0x0
/* 0B60 */ ori    $gp, $gp, 0x0
/* 0B64 */ nop
/* 0B68 */ addiu  $sp, $sp, -0x28
/* 0B6C */ sw     $ra, 0x1C($sp)
/* 0B70 */ sw     $gp, 0x18($sp)
/* 0B74 */ sw     $a0, 0x28($sp)
/* 0B78 */ sw     $a1, 0x2C($sp)
/* 0B7C */ sw     $a2, 0x30($sp)
/* 0B80 */ lw     $t9, GOT_objGetGroup($gp)
/* 0B84 */ addiu  $a0, $zero, 0x2D
/* 0B88 */ addiu  $a1, $sp, 0x24
/* 0B8C */ jalr   $t9
/* 0B90 */ nop
/* 0B94 */ lw     $gp, 0x18($sp)
/* 0B98 */ lw     $a2, 0x24($sp)
/* 0B9C */ or     $a0, $v0, $zero
/* 0BA0 */ lw     $t9, GOT_bcopy($gp)
/* 0BA4 */ sll    $t6, $a2, 2
/* 0BA8 */ or     $a2, $t6, $zero
/* 0BAC */ jalr   $t9
/* 0BB0 */ lw     $a1, 0x2C($sp)
/* 0BB4 */ lw     $t7, 0x24($sp)
/* 0BB8 */ lw     $t8, 0x30($sp)
/* 0BBC */ lw     $gp, 0x18($sp)
/* 0BC0 */ sw     $t7, 0x0($t8)
/* 0BC4 */ lw     $ra, 0x1C($sp)
/* 0BC8 */ jr     $ra
/* 0BCC */ addiu  $sp, $sp, 0x28

# first boulder whose export 7 gives 0 is started with export 8; 0 when none is free
glabel DBKillBot_throwFreeBoulder
/* 0BD0 */ lui    $gp, 0x0
/* 0BD4 */ ori    $gp, $gp, 0x0
/* 0BD8 */ nop
/* 0BDC */ addiu  $sp, $sp, -0x28
/* 0BE0 */ sw     $s2, 0x1C($sp)
/* 0BE4 */ sw     $s1, 0x18($sp)
/* 0BE8 */ or     $s1, $a2, $zero
/* 0BEC */ or     $s2, $a1, $zero
/* 0BF0 */ sw     $ra, 0x24($sp)
/* 0BF4 */ sw     $gp, 0x20($sp)
/* 0BF8 */ sw     $s0, 0x14($sp)
/* 0BFC */ sw     $a0, 0x28($sp)
/* 0C00 */ blez   $s1, .LC5C
/* 0C04 */ or     $s0, $zero, $zero
/* 0C08 */ lw     $a0, 0x0($s2)
/* 0C0C */ lw     $t6, 0x68($a0)
/* 0C10 */ lw     $t7, 0x0($t6)
/* 0C14 */ lw     $t9, 0x20($t7)
/* 0C18 */ jalr   $t9
/* 0C1C */ nop
/* 0C20 */ beqz   $v0, .LC5C
/* 0C24 */ lw     $gp, 0x20($sp)
.LC28:
/* 0C28 */ addiu  $s0, $s0, 0x1
/* 0C2C */ slt    $at, $s0, $s1
/* 0C30 */ beqz   $at, .LC5C
/* 0C34 */ sll    $t8, $s0, 2
/* 0C38 */ addu   $t0, $s2, $t8
/* 0C3C */ lw     $a0, 0x0($t0)
/* 0C40 */ lw     $t1, 0x68($a0)
/* 0C44 */ lw     $t2, 0x0($t1)
/* 0C48 */ lw     $t9, 0x20($t2)
/* 0C4C */ jalr   $t9
/* 0C50 */ nop
/* 0C54 */ bnez   $v0, .LC28
/* 0C58 */ lw     $gp, 0x20($sp)
.LC5C:
/* 0C5C */ bne    $s0, $s1, .LC6C
/* 0C60 */ sll    $t3, $s0, 2
/* 0C64 */ b      .LC94
/* 0C68 */ or     $v0, $zero, $zero
.LC6C:
/* 0C6C */ addu   $t4, $s2, $t3
/* 0C70 */ lw     $a0, 0x0($t4)
/* 0C74 */ lw     $a1, 0x28($sp)
/* 0C78 */ lw     $t5, 0x68($a0)
/* 0C7C */ lw     $t6, 0x0($t5)
/* 0C80 */ lw     $t9, 0x24($t6)
/* 0C84 */ jalr   $t9
/* 0C88 */ nop
/* 0C8C */ lw     $gp, 0x20($sp)
/* 0C90 */ addiu  $v0, $zero, 0x1
.LC94:
/* 0C94 */ lw     $ra, 0x24($sp)
/* 0C98 */ lw     $s0, 0x14($sp)
/* 0C9C */ lw     $s1, 0x18($sp)
/* 0CA0 */ lw     $s2, 0x1C($sp)
/* 0CA4 */ jr     $ra
/* 0CA8 */ addiu  $sp, $sp, 0x28
/* 0CAC */ nop

dll_rodata
ro_0:
    .asciz " KILLBOT State %i Amt %i \n "
    .balign 4
ro_1C:
    .word 0x46000000  # 8192f
    .asciz " Fireing "
    .balign 4
ro_2C:
    .word 0x3E4CCCCD  # 0.2f
jtbl_30:
    .gpword .L160
    .gpword .L204
    .gpword .L668
    .gpword .L6A4
    .gpword .L6D0
    .gpword .L734
ro_48:
    .word 0x3DCCCCCD  # 0.1f
ro_4C:
    .word 0x3F333333  # 0.7f
ro_50:
    .word 0x459C4000  # 5000f
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000

dll_data
data_0:
    .word 0x00000001
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
