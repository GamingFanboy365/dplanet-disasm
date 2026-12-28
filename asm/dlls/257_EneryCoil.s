# DLL 257 (id 0x8030): EneryCoil (objects: EneryCoil, WMtesla)
# text 0x11E0, rodata 0x70, data 0x0, bss 0x0
.include "dll.inc"

dll_header 8, 1, 0
dll_ctor   EneryCoil_ctor
dll_dtor   EneryCoil_dtor
dll_export EneryCoil_setup  # 0
dll_export EneryCoil_control  # 1
dll_export EneryCoil_update  # 2
dll_export EneryCoil_print  # 3
dll_export EneryCoil_free  # 4
dll_export EneryCoil_getModelFlags  # 5
dll_export EneryCoil_getStateSize  # 6
dll_export EneryCoil_isRaised  # 7
dll_header_end

dll_got
got_import objAddToGroup, 0x10
got_import dllLoad, 0x14
got_import objGetPlayer, 0x18
got_import vec3fDistanceXZ, 0x1C
got_import D_8008C958, 0x20
got_import bitTableGet, 0x24
got_import gDLL_amsfx, 0x28
got_import objAddHit, 0x2C
got_import objFindNearestInGroup, 0x30
got_import objGetGroup, 0x34
got_import mathRnd, 0x38
got_import objDrawModel, 0x3C
got_import dllFree, 0x40
got_import objRemoveFromGroup, 0x44
dll_gp_relocs
    .word EneryCoil_setup
    .word EneryCoil_control
    .word EneryCoil_print
    .word EneryCoil_free
    .word EneryCoil_clampHeight
dll_data_relocs
dll_got_end

dll_text

glabel EneryCoil_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel EneryCoil_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel EneryCoil_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x20
/* 0028 */ sw     $a2, 0x28($sp)
/* 002C */ or     $a2, $a1, $zero
/* 0030 */ sw     $ra, 0x1C($sp)
/* 0034 */ sw     $gp, 0x18($sp)
/* 0038 */ sw     $a1, 0x24($sp)
/* 003C */ lw     $v0, 0xB8($a0)
/* 0040 */ mtc1   $zero, $f4
/* 0044 */ addiu  $t6, $zero, 0x2
/* 0048 */ sw     $zero, 0x0($v0)
/* 004C */ sw     $zero, 0x4($v0)
/* 0050 */ sb     $t6, 0x8($v0)
/* 0054 */ sb     $zero, 0x9($v0)
/* 0058 */ swc1   $f4, 0x10($v0)
/* 005C */ lbu    $t7, 0x20($a2)
/* 0060 */ lui    $at, 0x4F80
/* 0064 */ sll    $t8, $t7, 8
/* 0068 */ sh     $t8, 0x0($a0)
/* 006C */ lbu    $t9, 0x1E($a2)
/* 0070 */ lwc1   $f6, 0xC($a2)
/* 0074 */ mtc1   $t9, $f8
/* 0078 */ bgez   $t9, .L8C
/* 007C */ cvt.s.w $f10, $f8
/* 0080 */ mtc1   $at, $f16
/* 0084 */ nop
/* 0088 */ add.s  $f10, $f10, $f16
.L8C:
/* 008C */ sub.s  $f18, $f6, $f10
/* 0090 */ addiu  $a1, $zero, 0x3
/* 0094 */ swc1   $f18, 0x10($a0)
/* 0098 */ lw     $t9, GOT_objAddToGroup($gp)
/* 009C */ jalr   $t9
/* 00A0 */ nop
/* 00A4 */ lw     $gp, 0x18($sp)
/* 00A8 */ lw     $ra, 0x1C($sp)
/* 00AC */ addiu  $sp, $sp, 0x20
/* 00B0 */ jr     $ra
/* 00B4 */ nop

# export 1
glabel EneryCoil_control
/* 00B8 */ lui    $gp, 0x0
/* 00BC */ ori    $gp, $gp, 0x0
/* 00C0 */ nop
/* 00C4 */ addiu  $sp, $sp, -0x80
/* 00C8 */ sw     $s3, 0x34($sp)
/* 00CC */ or     $s3, $a0, $zero
/* 00D0 */ sw     $ra, 0x44($sp)
/* 00D4 */ sw     $gp, 0x40($sp)
/* 00D8 */ sw     $s5, 0x3C($sp)
/* 00DC */ sw     $s4, 0x38($sp)
/* 00E0 */ sw     $s2, 0x30($sp)
/* 00E4 */ sw     $s1, 0x2C($sp)
/* 00E8 */ sw     $s0, 0x28($sp)
/* 00EC */ lw     $s4, 0xB8($s3)
/* 00F0 */ lw     $s5, 0x4C($s3)
/* 00F4 */ or     $s0, $zero, $zero
/* 00F8 */ lw     $t6, 0x0($s4)
/* 00FC */ bnel   $t6, $zero, .L128
/* 0100 */ lw     $t7, 0x4($s4)
/* 0104 */ lw     $t9, GOT_dllLoad($gp)
/* 0108 */ addiu  $a0, $zero, 0x2013
/* 010C */ addiu  $a1, $zero, 0x1
/* 0110 */ jalr   $t9
/* 0114 */ nop
/* 0118 */ lw     $gp, 0x40($sp)
/* 011C */ beqz   $v0, .LFF4
/* 0120 */ sw     $v0, 0x0($s4)
/* 0124 */ lw     $t7, 0x4($s4)
.L128:
/* 0128 */ bnez   $t7, .L150
/* 012C */ nop
/* 0130 */ lw     $t9, GOT_dllLoad($gp)
/* 0134 */ addiu  $a0, $zero, 0x1035
/* 0138 */ addiu  $a1, $zero, 0x1
/* 013C */ jalr   $t9
/* 0140 */ nop
/* 0144 */ lw     $gp, 0x40($sp)
/* 0148 */ beqz   $v0, .LFF4
/* 014C */ sw     $v0, 0x4($s4)
.L150:
/* 0150 */ lw     $t9, GOT_objGetPlayer($gp)
/* 0154 */ jalr   $t9
/* 0158 */ nop
/* 015C */ lw     $gp, 0x40($sp)
/* 0160 */ or     $s1, $v0, $zero
/* 0164 */ addiu  $a0, $v0, 0x18
/* 0168 */ lw     $t9, GOT_vec3fDistanceXZ($gp)
/* 016C */ addiu  $a1, $s3, 0x18
/* 0170 */ jalr   $t9
/* 0174 */ nop
/* 0178 */ swc1   $f0, 0x68($sp)
/* 017C */ lbu    $t8, 0x8($s4)
/* 0180 */ lw     $gp, 0x40($sp)
/* 0184 */ sltiu  $at, $t8, 0x5
/* 0188 */ beql   $at, $zero, .LFF8
/* 018C */ lw     $ra, 0x44($sp)
/* 0190 */ lw     $at, GOT_ro($gp)
/* 0194 */ sll    $t8, $t8, 2
/* 0198 */ addu   $at, $at, $t8
/* 019C */ lw     $t8, %lo(jtbl_50)($at)
/* 01A0 */ addu   $t8, $t8, $gp
/* 01A4 */ jr     $t8
/* 01A8 */ nop
.L1AC:
/* 01AC */ lbu    $t9, 0x1F($s5)
/* 01B0 */ lw     $v0, GOT_D_8008C958($gp)
/* 01B4 */ lui    $at, 0x4F80
/* 01B8 */ mtc1   $t9, $f4
/* 01BC */ bgez   $t9, .L1D0
/* 01C0 */ cvt.s.w $f6, $f4
/* 01C4 */ mtc1   $at, $f8
/* 01C8 */ nop
/* 01CC */ add.s  $f6, $f6, $f8
.L1D0:
/* 01D0 */ lwc1   $f10, 0x0($v0)
/* 01D4 */ lw     $at, GOT_ro($gp)
/* 01D8 */ lwc1   $f8, 0x10($s4)
/* 01DC */ mul.s  $f16, $f6, $f10
/* 01E0 */ lwc1   $f18, %lo(ro_64)($at)
/* 01E4 */ lw     $t9, GOT_text($gp)
/* 01E8 */ or     $a0, $s3, $zero
/* 01EC */ or     $a1, $s5, $zero
/* 01F0 */ addiu  $t9, $t9, %lo(EneryCoil_clampHeight)
/* 01F4 */ mul.s  $f4, $f16, $f18
/* 01F8 */ add.s  $f6, $f8, $f4
/* 01FC */ swc1   $f6, 0x10($s4)
/* 0200 */ lwc1   $f16, 0x0($v0)
/* 0204 */ lwc1   $f10, 0x10($s4)
/* 0208 */ lwc1   $f8, 0x10($s3)
/* 020C */ mul.s  $f18, $f10, $f16
/* 0210 */ add.s  $f4, $f8, $f18
/* 0214 */ jalr   $t9
/* 0218 */ swc1   $f4, 0x10($s3)
/* 021C */ lbu    $t0, 0x18($s5)
/* 0220 */ lw     $gp, 0x40($sp)
/* 0224 */ lwc1   $f8, 0x68($sp)
/* 0228 */ mtc1   $t0, $f6
/* 022C */ lui    $at, 0x4F80
/* 0230 */ bgez   $t0, .L244
/* 0234 */ cvt.s.w $f10, $f6
/* 0238 */ mtc1   $at, $f16
/* 023C */ nop
/* 0240 */ add.s  $f10, $f10, $f16
.L244:
/* 0244 */ c.lt.s $f10, $f8
/* 0248 */ nop
/* 024C */ bc1t   .L278
/* 0250 */ nop
/* 0254 */ lh     $a0, 0x1C($s5)
/* 0258 */ addiu  $at, $zero, -0x1
/* 025C */ beql   $a0, $at, .L2E4
/* 0260 */ lwc1   $f18, 0xC($s5)
/* 0264 */ lw     $t9, GOT_bitTableGet($gp)
/* 0268 */ jalr   $t9
/* 026C */ nop
/* 0270 */ bnez   $v0, .L2E0
/* 0274 */ lw     $gp, 0x40($sp)
.L278:
/* 0278 */ lw     $t2, GOT_gDLL_amsfx($gp)
/* 027C */ addiu  $t1, $zero, 0x1
/* 0280 */ sb     $t1, 0x8($s4)
/* 0284 */ lw     $t2, 0x0($t2)
/* 0288 */ lw     $a0, 0x14($s4)
/* 028C */ lw     $t3, 0x0($t2)
/* 0290 */ lw     $t9, 0x1C($t3)  # gDLL_amsfx[6]
/* 0294 */ jalr   $t9
/* 0298 */ nop
/* 029C */ lw     $gp, 0x40($sp)
/* 02A0 */ sw     $zero, 0x10($sp)
/* 02A4 */ sw     $zero, 0x14($sp)
/* 02A8 */ lw     $t4, GOT_gDLL_amsfx($gp)
/* 02AC */ sw     $zero, 0x18($sp)
/* 02B0 */ or     $a0, $s3, $zero
/* 02B4 */ lw     $t4, 0x0($t4)
/* 02B8 */ addiu  $a1, $zero, 0x57E
/* 02BC */ addiu  $a2, $zero, 0x7F
/* 02C0 */ lw     $t5, 0x0($t4)
/* 02C4 */ or     $a3, $zero, $zero
/* 02C8 */ lw     $t9, 0xC($t5)  # gDLL_amsfx[2]
/* 02CC */ jalr   $t9
/* 02D0 */ nop
/* 02D4 */ lw     $gp, 0x40($sp)
/* 02D8 */ b      .LFF4
/* 02DC */ sw     $v0, 0x14($s4)
.L2E0:
/* 02E0 */ lwc1   $f18, 0xC($s5)
.L2E4:
/* 02E4 */ lwc1   $f4, 0x10($s3)
/* 02E8 */ addiu  $t6, $zero, 0x3
/* 02EC */ c.eq.s $f18, $f4
/* 02F0 */ nop
/* 02F4 */ bc1fl  .LFF8
/* 02F8 */ lw     $ra, 0x44($sp)
/* 02FC */ lw     $t7, GOT_gDLL_amsfx($gp)
/* 0300 */ sb     $t6, 0x8($s4)
/* 0304 */ sh     $zero, 0xC($s4)
/* 0308 */ lw     $t7, 0x0($t7)
/* 030C */ lw     $a0, 0x14($s4)
/* 0310 */ lw     $t8, 0x0($t7)
/* 0314 */ lw     $t9, 0x1C($t8)  # gDLL_amsfx[6]
/* 0318 */ jalr   $t9
/* 031C */ nop
/* 0320 */ lw     $gp, 0x40($sp)
/* 0324 */ sw     $zero, 0x10($sp)
/* 0328 */ sw     $zero, 0x14($sp)
/* 032C */ lw     $t0, GOT_gDLL_amsfx($gp)
/* 0330 */ sw     $zero, 0x18($sp)
/* 0334 */ or     $a0, $s3, $zero
/* 0338 */ lw     $t0, 0x0($t0)
/* 033C */ addiu  $a1, $zero, 0x57C
/* 0340 */ addiu  $a2, $zero, 0x7F
/* 0344 */ lw     $t1, 0x0($t0)
/* 0348 */ or     $a3, $zero, $zero
/* 034C */ lw     $t9, 0xC($t1)  # gDLL_amsfx[2]
/* 0350 */ jalr   $t9
/* 0354 */ nop
/* 0358 */ lw     $gp, 0x40($sp)
/* 035C */ b      .LFF4
/* 0360 */ sw     $v0, 0x14($s4)
.L364:
/* 0364 */ lbu    $t2, 0x1F($s5)
/* 0368 */ lw     $v0, GOT_D_8008C958($gp)
/* 036C */ lui    $at, 0x4F80
/* 0370 */ mtc1   $t2, $f6
/* 0374 */ bgez   $t2, .L388
/* 0378 */ cvt.s.w $f16, $f6
/* 037C */ mtc1   $at, $f10
/* 0380 */ nop
/* 0384 */ add.s  $f16, $f16, $f10
.L388:
/* 0388 */ lwc1   $f8, 0x0($v0)
/* 038C */ lw     $at, GOT_ro($gp)
/* 0390 */ lwc1   $f10, 0x10($s4)
/* 0394 */ mul.s  $f18, $f16, $f8
/* 0398 */ lwc1   $f4, %lo(ro_68)($at)
/* 039C */ lw     $t9, GOT_text($gp)
/* 03A0 */ or     $a0, $s3, $zero
/* 03A4 */ or     $a1, $s5, $zero
/* 03A8 */ addiu  $t9, $t9, %lo(EneryCoil_clampHeight)
/* 03AC */ mul.s  $f6, $f18, $f4
/* 03B0 */ sub.s  $f16, $f10, $f6
/* 03B4 */ swc1   $f16, 0x10($s4)
/* 03B8 */ lwc1   $f18, 0x0($v0)
/* 03BC */ lwc1   $f8, 0x10($s4)
/* 03C0 */ lwc1   $f10, 0x10($s3)
/* 03C4 */ mul.s  $f4, $f8, $f18
/* 03C8 */ add.s  $f6, $f10, $f4
/* 03CC */ jalr   $t9
/* 03D0 */ swc1   $f6, 0x10($s3)
/* 03D4 */ lbu    $t3, 0x18($s5)
/* 03D8 */ lw     $gp, 0x40($sp)
/* 03DC */ lwc1   $f16, 0x68($sp)
/* 03E0 */ mtc1   $t3, $f8
/* 03E4 */ lui    $at, 0x4F80
/* 03E8 */ bgez   $t3, .L3FC
/* 03EC */ cvt.s.w $f18, $f8
/* 03F0 */ mtc1   $at, $f10
/* 03F4 */ nop
/* 03F8 */ add.s  $f18, $f18, $f10
.L3FC:
/* 03FC */ c.lt.s $f16, $f18
/* 0400 */ nop
/* 0404 */ bc1fl  .L498
/* 0408 */ lbu    $t8, 0x1E($s5)
/* 040C */ lh     $a0, 0x1C($s5)
/* 0410 */ addiu  $at, $zero, -0x1
/* 0414 */ beq    $a0, $at, .L430
/* 0418 */ nop
/* 041C */ lw     $t9, GOT_bitTableGet($gp)
/* 0420 */ jalr   $t9
/* 0424 */ nop
/* 0428 */ beqz   $v0, .L494
/* 042C */ lw     $gp, 0x40($sp)
.L430:
/* 0430 */ lw     $t4, GOT_gDLL_amsfx($gp)
/* 0434 */ sb     $zero, 0x8($s4)
/* 0438 */ lw     $a0, 0x14($s4)
/* 043C */ lw     $t4, 0x0($t4)
/* 0440 */ lw     $t5, 0x0($t4)
/* 0444 */ lw     $t9, 0x1C($t5)  # gDLL_amsfx[6]
/* 0448 */ jalr   $t9
/* 044C */ nop
/* 0450 */ lw     $gp, 0x40($sp)
/* 0454 */ sw     $zero, 0x10($sp)
/* 0458 */ sw     $zero, 0x14($sp)
/* 045C */ lw     $t6, GOT_gDLL_amsfx($gp)
/* 0460 */ sw     $zero, 0x18($sp)
/* 0464 */ or     $a0, $s3, $zero
/* 0468 */ lw     $t6, 0x0($t6)
/* 046C */ addiu  $a1, $zero, 0x57A
/* 0470 */ addiu  $a2, $zero, 0x7F
/* 0474 */ lw     $t7, 0x0($t6)
/* 0478 */ or     $a3, $zero, $zero
/* 047C */ lw     $t9, 0xC($t7)  # gDLL_amsfx[2]
/* 0480 */ jalr   $t9
/* 0484 */ nop
/* 0488 */ lw     $gp, 0x40($sp)
/* 048C */ b      .LFF4
/* 0490 */ sw     $v0, 0x14($s4)
.L494:
/* 0494 */ lbu    $t8, 0x1E($s5)
.L498:
/* 0498 */ lwc1   $f4, 0xC($s5)
/* 049C */ lui    $at, 0x4F80
/* 04A0 */ mtc1   $t8, $f6
/* 04A4 */ bgez   $t8, .L4B8
/* 04A8 */ cvt.s.w $f8, $f6
/* 04AC */ mtc1   $at, $f10
/* 04B0 */ nop
/* 04B4 */ add.s  $f8, $f8, $f10
.L4B8:
/* 04B8 */ sub.s  $f16, $f4, $f8
/* 04BC */ lwc1   $f18, 0x10($s3)
/* 04C0 */ c.eq.s $f16, $f18
/* 04C4 */ nop
/* 04C8 */ bc1fl  .LFF8
/* 04CC */ lw     $ra, 0x44($sp)
/* 04D0 */ lw     $t1, GOT_gDLL_amsfx($gp)
/* 04D4 */ addiu  $t0, $zero, 0x2
/* 04D8 */ sb     $t0, 0x8($s4)
/* 04DC */ lw     $t1, 0x0($t1)
/* 04E0 */ lw     $a0, 0x14($s4)
/* 04E4 */ lw     $t2, 0x0($t1)
/* 04E8 */ lw     $t9, 0x1C($t2)  # gDLL_amsfx[6]
/* 04EC */ jalr   $t9
/* 04F0 */ nop
/* 04F4 */ b      .LFF4
/* 04F8 */ lw     $gp, 0x40($sp)
.L4FC:
/* 04FC */ lbu    $t3, 0x18($s5)
/* 0500 */ lui    $at, 0x4F80
/* 0504 */ mtc1   $t3, $f6
/* 0508 */ bgez   $t3, .L51C
/* 050C */ cvt.s.w $f10, $f6
/* 0510 */ mtc1   $at, $f4
/* 0514 */ nop
/* 0518 */ add.s  $f10, $f10, $f4
.L51C:
/* 051C */ c.lt.s $f0, $f10
/* 0520 */ nop
/* 0524 */ bc1fl  .LFF8
/* 0528 */ lw     $ra, 0x44($sp)
/* 052C */ lh     $a0, 0x1C($s5)
/* 0530 */ addiu  $at, $zero, -0x1
/* 0534 */ beq    $a0, $at, .L550
/* 0538 */ nop
/* 053C */ lw     $t9, GOT_bitTableGet($gp)
/* 0540 */ jalr   $t9
/* 0544 */ nop
/* 0548 */ beqz   $v0, .LFF4
/* 054C */ lw     $gp, 0x40($sp)
.L550:
/* 0550 */ lw     $t4, GOT_gDLL_amsfx($gp)
/* 0554 */ sb     $zero, 0x8($s4)
/* 0558 */ sw     $zero, 0x18($sp)
/* 055C */ lw     $t4, 0x0($t4)
/* 0560 */ sw     $zero, 0x14($sp)
/* 0564 */ sw     $zero, 0x10($sp)
/* 0568 */ lw     $t5, 0x0($t4)
/* 056C */ or     $a0, $s3, $zero
/* 0570 */ addiu  $a1, $zero, 0x57A
/* 0574 */ lw     $t9, 0xC($t5)  # gDLL_amsfx[2]
/* 0578 */ addiu  $a2, $zero, 0x7F
/* 057C */ or     $a3, $zero, $zero
/* 0580 */ jalr   $t9
/* 0584 */ nop
/* 0588 */ lw     $gp, 0x40($sp)
/* 058C */ b      .LFF4
/* 0590 */ sw     $v0, 0x14($s4)
.L594:
/* 0594 */ lhu    $t6, 0xC($s4)
/* 0598 */ lw     $v0, GOT_D_8008C958($gp)
/* 059C */ lui    $at, 0x4F80
/* 05A0 */ mtc1   $t6, $f8
/* 05A4 */ bgez   $t6, .L5B8
/* 05A8 */ cvt.s.w $f16, $f8
/* 05AC */ mtc1   $at, $f18
/* 05B0 */ nop
/* 05B4 */ add.s  $f16, $f16, $f18
.L5B8:
/* 05B8 */ lwc1   $f6, 0x0($v0)
/* 05BC */ addiu  $t8, $zero, 0x1
/* 05C0 */ lui    $at, 0x4F00
/* 05C4 */ add.s  $f4, $f16, $f6
/* 05C8 */ cfc1   $t7, $31
/* 05CC */ ctc1   $t8, $31
/* 05D0 */ nop
/* 05D4 */ cvt.w.s $f10, $f4
/* 05D8 */ cfc1   $t8, $31
/* 05DC */ nop
/* 05E0 */ andi   $t8, $t8, 0x78
/* 05E4 */ beql   $t8, $zero, .L634
/* 05E8 */ mfc1   $t8, $f10
/* 05EC */ mtc1   $at, $f10
/* 05F0 */ addiu  $t8, $zero, 0x1
/* 05F4 */ sub.s  $f10, $f4, $f10
/* 05F8 */ ctc1   $t8, $31
/* 05FC */ nop
/* 0600 */ cvt.w.s $f10, $f10
/* 0604 */ cfc1   $t8, $31
/* 0608 */ nop
/* 060C */ andi   $t8, $t8, 0x78
/* 0610 */ bnez   $t8, .L628
/* 0614 */ nop
/* 0618 */ mfc1   $t8, $f10
/* 061C */ lui    $at, 0x8000
/* 0620 */ b      .L640
/* 0624 */ or     $t8, $t8, $at
.L628:
/* 0628 */ b      .L640
/* 062C */ addiu  $t8, $zero, -0x1
/* 0630 */ mfc1   $t8, $f10
.L634:
/* 0634 */ nop
/* 0638 */ bltz   $t8, .L628
/* 063C */ nop
.L640:
/* 0640 */ sh     $t8, 0xC($s4)
/* 0644 */ lbu    $t0, 0x1B($s5)
/* 0648 */ ctc1   $t7, $31
/* 064C */ andi   $t2, $t8, 0xFFFF
/* 0650 */ sll    $t1, $t0, 1
/* 0654 */ mtc1   $t1, $f8
/* 0658 */ mtc1   $t2, $f18
/* 065C */ lui    $at, 0x4F80
/* 0660 */ cvt.s.w $f2, $f8
/* 0664 */ bgez   $t2, .L678
/* 0668 */ cvt.s.w $f0, $f18
/* 066C */ mtc1   $at, $f16
/* 0670 */ nop
/* 0674 */ add.s  $f0, $f0, $f16
.L678:
/* 0678 */ sub.s  $f12, $f2, $f0
/* 067C */ lui    $at, 0x42F0
/* 0680 */ mtc1   $at, $f6
/* 0684 */ nop
/* 0688 */ c.lt.s $f6, $f12
/* 068C */ nop
/* 0690 */ bc1fl  .L7D8
/* 0694 */ lbu    $t0, 0x1A($s5)
/* 0698 */ div.s  $f10, $f0, $f2
/* 069C */ lbu    $t3, 0x9($s4)
/* 06A0 */ lui    $at, 0x3F80
/* 06A4 */ mtc1   $at, $f4
/* 06A8 */ mtc1   $t3, $f8
/* 06AC */ lui    $at, 0x4F80
/* 06B0 */ addiu  $t6, $zero, -0x1
/* 06B4 */ cvt.s.w $f18, $f8
/* 06B8 */ bgez   $t3, .L6CC
/* 06BC */ sub.s  $f12, $f4, $f10
/* 06C0 */ mtc1   $at, $f16
/* 06C4 */ nop
/* 06C8 */ add.s  $f18, $f18, $f16
.L6CC:
/* 06CC */ lwc1   $f6, 0x0($v0)
/* 06D0 */ addiu  $t5, $zero, 0x1
/* 06D4 */ lui    $at, 0x4F00
/* 06D8 */ add.s  $f4, $f18, $f6
/* 06DC */ cfc1   $t4, $31
/* 06E0 */ ctc1   $t5, $31
/* 06E4 */ nop
/* 06E8 */ cvt.w.s $f10, $f4
/* 06EC */ cfc1   $t5, $31
/* 06F0 */ nop
/* 06F4 */ andi   $t5, $t5, 0x78
/* 06F8 */ beql   $t5, $zero, .L748
/* 06FC */ mfc1   $t5, $f10
/* 0700 */ mtc1   $at, $f10
/* 0704 */ addiu  $t5, $zero, 0x1
/* 0708 */ sub.s  $f10, $f4, $f10
/* 070C */ ctc1   $t5, $31
/* 0710 */ nop
/* 0714 */ cvt.w.s $f10, $f10
/* 0718 */ cfc1   $t5, $31
/* 071C */ nop
/* 0720 */ andi   $t5, $t5, 0x78
/* 0724 */ bnez   $t5, .L73C
/* 0728 */ nop
/* 072C */ mfc1   $t5, $f10
/* 0730 */ lui    $at, 0x8000
/* 0734 */ b      .L754
/* 0738 */ or     $t5, $t5, $at
.L73C:
/* 073C */ b      .L754
/* 0740 */ addiu  $t5, $zero, -0x1
/* 0744 */ mfc1   $t5, $f10
.L748:
/* 0748 */ nop
/* 074C */ bltz   $t5, .L73C
/* 0750 */ nop
.L754:
/* 0754 */ andi   $t9, $t5, 0xFF
/* 0758 */ ctc1   $t4, $31
/* 075C */ mtc1   $t9, $f8
/* 0760 */ sb     $t5, 0x9($s4)
/* 0764 */ bgez   $t9, .L77C
/* 0768 */ cvt.s.w $f16, $f8
/* 076C */ lui    $at, 0x4F80
/* 0770 */ mtc1   $at, $f18
/* 0774 */ nop
/* 0778 */ add.s  $f16, $f16, $f18
.L77C:
/* 077C */ lui    $at, 0x4270
/* 0780 */ mtc1   $at, $f6
/* 0784 */ nop
/* 0788 */ mul.s  $f4, $f6, $f12
/* 078C */ c.le.s $f4, $f16
/* 0790 */ nop
/* 0794 */ bc1fl  .L7D8
/* 0798 */ lbu    $t0, 0x1A($s5)
/* 079C */ sb     $zero, 0x9($s4)
/* 07A0 */ sw     $zero, 0x14($sp)
/* 07A4 */ sw     $t6, 0x10($sp)
/* 07A8 */ lw     $t7, 0x4($s4)
/* 07AC */ lui    $a3, 0x1
/* 07B0 */ ori    $a3, $a3, 0x1
/* 07B4 */ lw     $t8, 0x0($t7)
/* 07B8 */ or     $a0, $s3, $zero
/* 07BC */ or     $a1, $zero, $zero
/* 07C0 */ lw     $t9, 0x4($t8)
/* 07C4 */ or     $a2, $zero, $zero
/* 07C8 */ jalr   $t9
/* 07CC */ nop
/* 07D0 */ lw     $gp, 0x40($sp)
/* 07D4 */ lbu    $t0, 0x1A($s5)
.L7D8:
/* 07D8 */ lwc1   $f10, 0x68($sp)
/* 07DC */ lui    $at, 0x4F80
/* 07E0 */ mtc1   $t0, $f8
/* 07E4 */ or     $a0, $s1, $zero
/* 07E8 */ bgez   $t0, .L7FC
/* 07EC */ cvt.s.w $f18, $f8
/* 07F0 */ mtc1   $at, $f6
/* 07F4 */ nop
/* 07F8 */ add.s  $f18, $f18, $f6
.L7FC:
/* 07FC */ c.lt.s $f10, $f18
/* 0800 */ or     $a1, $s3, $zero
/* 0804 */ bc1fl  .L840
/* 0808 */ lbu    $t3, 0x1B($s5)
/* 080C */ sh     $zero, 0xC($s4)
/* 0810 */ lw     $t9, GOT_objAddHit($gp)
/* 0814 */ sw     $zero, 0x10($sp)
/* 0818 */ addiu  $a2, $zero, 0x1
/* 081C */ jalr   $t9
/* 0820 */ or     $a3, $zero, $zero
/* 0824 */ lw     $gp, 0x40($sp)
/* 0828 */ addiu  $t1, $zero, 0x1
/* 082C */ addiu  $t2, $zero, 0x4
/* 0830 */ sb     $t1, 0xA($s4)
/* 0834 */ b      .LFF4
/* 0838 */ sb     $t2, 0x8($s4)
/* 083C */ lbu    $t3, 0x1B($s5)
.L840:
/* 0840 */ lhu    $t5, 0xC($s4)
/* 0844 */ lui    $at, 0x4F80
/* 0848 */ sll    $t4, $t3, 1
/* 084C */ mtc1   $t4, $f16
/* 0850 */ mtc1   $t5, $f4
/* 0854 */ addiu  $t8, $zero, 0x2
/* 0858 */ cvt.s.w $f2, $f16
/* 085C */ bgez   $t5, .L870
/* 0860 */ cvt.s.w $f0, $f4
/* 0864 */ mtc1   $at, $f8
/* 0868 */ nop
/* 086C */ add.s  $f0, $f0, $f8
.L870:
/* 0870 */ c.lt.s $f2, $f0
/* 0874 */ nop
/* 0878 */ bc1fl  .LA48
/* 087C */ lbu    $v1, 0xA($s4)
/* 0880 */ sub.s  $f6, $f0, $f2
/* 0884 */ addiu  $t7, $zero, 0x1
/* 0888 */ lui    $at, 0x4F00
/* 088C */ cfc1   $t6, $31
/* 0890 */ ctc1   $t7, $31
/* 0894 */ nop
/* 0898 */ cvt.w.s $f10, $f6
/* 089C */ cfc1   $t7, $31
/* 08A0 */ nop
/* 08A4 */ andi   $t7, $t7, 0x78
/* 08A8 */ beql   $t7, $zero, .L8F8
/* 08AC */ mfc1   $t7, $f10
/* 08B0 */ mtc1   $at, $f10
/* 08B4 */ addiu  $t7, $zero, 0x1
/* 08B8 */ sub.s  $f10, $f6, $f10
/* 08BC */ ctc1   $t7, $31
/* 08C0 */ nop
/* 08C4 */ cvt.w.s $f10, $f10
/* 08C8 */ cfc1   $t7, $31
/* 08CC */ nop
/* 08D0 */ andi   $t7, $t7, 0x78
/* 08D4 */ bnez   $t7, .L8EC
/* 08D8 */ nop
/* 08DC */ mfc1   $t7, $f10
/* 08E0 */ lui    $at, 0x8000
/* 08E4 */ b      .L904
/* 08E8 */ or     $t7, $t7, $at
.L8EC:
/* 08EC */ b      .L904
/* 08F0 */ addiu  $t7, $zero, -0x1
/* 08F4 */ mfc1   $t7, $f10
.L8F8:
/* 08F8 */ nop
/* 08FC */ bltz   $t7, .L8EC
/* 0900 */ nop
.L904:
/* 0904 */ lw     $t9, GOT_gDLL_amsfx($gp)
/* 0908 */ sh     $t7, 0xC($s4)
/* 090C */ sb     $t8, 0xA($s4)
/* 0910 */ lw     $t9, 0x0($t9)
/* 0914 */ sw     $zero, 0x18($sp)
/* 0918 */ sw     $zero, 0x14($sp)
/* 091C */ sw     $zero, 0x10($sp)
/* 0920 */ lw     $t0, 0x0($t9)
/* 0924 */ ctc1   $t6, $31
/* 0928 */ or     $a0, $s3, $zero
/* 092C */ lw     $t9, 0xC($t0)  # gDLL_amsfx[2]
/* 0930 */ addiu  $a1, $zero, 0x57D
/* 0934 */ addiu  $a2, $zero, 0x7F
/* 0938 */ jalr   $t9
/* 093C */ or     $a3, $zero, $zero
/* 0940 */ lbu    $t1, 0x19($s5)
/* 0944 */ lw     $gp, 0x40($sp)
/* 0948 */ lui    $at, 0x4F80
/* 094C */ mtc1   $t1, $f18
/* 0950 */ addiu  $a0, $zero, 0x4
/* 0954 */ bgez   $t1, .L968
/* 0958 */ cvt.s.w $f16, $f18
/* 095C */ mtc1   $at, $f4
/* 0960 */ nop
/* 0964 */ add.s  $f16, $f16, $f4
.L968:
/* 0968 */ lw     $t9, GOT_objFindNearestInGroup($gp)
/* 096C */ swc1   $f16, 0x64($sp)
/* 0970 */ or     $a1, $s3, $zero
/* 0974 */ jalr   $t9
/* 0978 */ addiu  $a2, $sp, 0x64
/* 097C */ lw     $gp, 0x40($sp)
/* 0980 */ beqz   $v0, .L9A0
/* 0984 */ or     $s0, $v0, $zero
/* 0988 */ lwc1   $f8, 0x64($sp)
/* 098C */ lwc1   $f6, 0x68($sp)
/* 0990 */ c.le.s $f6, $f8
/* 0994 */ nop
/* 0998 */ bc1fl  .L9F8
/* 099C */ lbu    $t3, 0x19($s5)
.L9A0:
/* 09A0 */ lbu    $t2, 0x19($s5)
/* 09A4 */ lwc1   $f10, 0x68($sp)
/* 09A8 */ lui    $at, 0x4F80
/* 09AC */ mtc1   $t2, $f18
/* 09B0 */ or     $a0, $s1, $zero
/* 09B4 */ bgez   $t2, .L9C8
/* 09B8 */ cvt.s.w $f4, $f18
/* 09BC */ mtc1   $at, $f16
/* 09C0 */ nop
/* 09C4 */ add.s  $f4, $f4, $f16
.L9C8:
/* 09C8 */ c.lt.s $f10, $f4
/* 09CC */ or     $a1, $s3, $zero
/* 09D0 */ bc1fl  .LA48
/* 09D4 */ lbu    $v1, 0xA($s4)
/* 09D8 */ lw     $t9, GOT_objAddHit($gp)
/* 09DC */ lb     $a3, 0x21($s5)
/* 09E0 */ sw     $zero, 0x10($sp)
/* 09E4 */ jalr   $t9
/* 09E8 */ addiu  $a2, $zero, 0xB
/* 09EC */ b      .LA44
/* 09F0 */ lw     $gp, 0x40($sp)
/* 09F4 */ lbu    $t3, 0x19($s5)
.L9F8:
/* 09F8 */ lwc1   $f8, 0x64($sp)
/* 09FC */ lui    $at, 0x4F80
/* 0A00 */ mtc1   $t3, $f6
/* 0A04 */ or     $a0, $s0, $zero
/* 0A08 */ bgez   $t3, .LA1C
/* 0A0C */ cvt.s.w $f18, $f6
/* 0A10 */ mtc1   $at, $f16
/* 0A14 */ nop
/* 0A18 */ add.s  $f18, $f18, $f16
.LA1C:
/* 0A1C */ c.lt.s $f8, $f18
/* 0A20 */ or     $a1, $s3, $zero
/* 0A24 */ bc1fl  .LA48
/* 0A28 */ lbu    $v1, 0xA($s4)
/* 0A2C */ lw     $t9, GOT_objAddHit($gp)
/* 0A30 */ lb     $a3, 0x21($s5)
/* 0A34 */ sw     $zero, 0x10($sp)
/* 0A38 */ jalr   $t9
/* 0A3C */ addiu  $a2, $zero, 0xF
/* 0A40 */ lw     $gp, 0x40($sp)
.LA44:
/* 0A44 */ lbu    $v1, 0xA($s4)
.LA48:
/* 0A48 */ beql   $v1, $zero, .LCF0
/* 0A4C */ lbu    $t3, 0x18($s5)
/* 0A50 */ bnez   $s0, .LA98
/* 0A54 */ addiu  $a0, $zero, 0x4
/* 0A58 */ lbu    $t4, 0x19($s5)
/* 0A5C */ lui    $at, 0x4F80
/* 0A60 */ mtc1   $t4, $f10
/* 0A64 */ bgez   $t4, .LA78
/* 0A68 */ cvt.s.w $f4, $f10
/* 0A6C */ mtc1   $at, $f6
/* 0A70 */ nop
/* 0A74 */ add.s  $f4, $f4, $f6
.LA78:
/* 0A78 */ lw     $t9, GOT_objFindNearestInGroup($gp)
/* 0A7C */ swc1   $f4, 0x64($sp)
/* 0A80 */ or     $a1, $s3, $zero
/* 0A84 */ jalr   $t9
/* 0A88 */ addiu  $a2, $sp, 0x64
/* 0A8C */ lw     $gp, 0x40($sp)
/* 0A90 */ or     $s0, $v0, $zero
/* 0A94 */ lbu    $v1, 0xA($s4)
.LA98:
/* 0A98 */ addiu  $t5, $v1, -0x1
/* 0A9C */ beqz   $s0, .LABC
/* 0AA0 */ sb     $t5, 0xA($s4)
/* 0AA4 */ lwc1   $f16, 0x64($sp)
/* 0AA8 */ lwc1   $f8, 0x68($sp)
/* 0AAC */ c.le.s $f8, $f16
/* 0AB0 */ nop
/* 0AB4 */ bc1f   .LB68
/* 0AB8 */ nop
.LABC:
/* 0ABC */ lbu    $t6, 0x19($s5)
/* 0AC0 */ lwc1   $f18, 0x68($sp)
/* 0AC4 */ lui    $at, 0x4F80
/* 0AC8 */ mtc1   $t6, $f10
/* 0ACC */ addiu  $t7, $zero, -0x1
/* 0AD0 */ bgez   $t6, .LAE4
/* 0AD4 */ cvt.s.w $f6, $f10
/* 0AD8 */ mtc1   $at, $f4
/* 0ADC */ nop
/* 0AE0 */ add.s  $f6, $f6, $f4
.LAE4:
/* 0AE4 */ c.lt.s $f18, $f6
/* 0AE8 */ addiu  $t8, $zero, 0x13
/* 0AEC */ bc1f   .LB68
/* 0AF0 */ nop
/* 0AF4 */ sw     $t7, 0x10($sp)
/* 0AF8 */ sw     $t8, 0x14($sp)
/* 0AFC */ sw     $s1, 0x18($sp)
/* 0B00 */ lw     $t0, 0x0($s4)
/* 0B04 */ or     $a0, $s3, $zero
/* 0B08 */ or     $a1, $zero, $zero
/* 0B0C */ lw     $t9, 0x0($t0)
/* 0B10 */ or     $a2, $zero, $zero
/* 0B14 */ addiu  $a3, $zero, 0x1
/* 0B18 */ lw     $t9, 0x4($t9)
/* 0B1C */ jalr   $t9
/* 0B20 */ nop
/* 0B24 */ addiu  $t1, $zero, -0x1
/* 0B28 */ addiu  $t2, $zero, 0x13
/* 0B2C */ sw     $t2, 0x14($sp)
/* 0B30 */ sw     $t1, 0x10($sp)
/* 0B34 */ sw     $s1, 0x18($sp)
/* 0B38 */ lw     $t3, 0x0($s4)
/* 0B3C */ lw     $gp, 0x40($sp)
/* 0B40 */ or     $a0, $s3, $zero
/* 0B44 */ lw     $t4, 0x0($t3)
/* 0B48 */ or     $a1, $zero, $zero
/* 0B4C */ or     $a2, $zero, $zero
/* 0B50 */ lw     $t9, 0x4($t4)
/* 0B54 */ addiu  $a3, $zero, 0x1
/* 0B58 */ jalr   $t9
/* 0B5C */ nop
/* 0B60 */ b      .LCEC
/* 0B64 */ lw     $gp, 0x40($sp)
.LB68:
/* 0B68 */ beqz   $s0, .LC1C
/* 0B6C */ nop
/* 0B70 */ lbu    $t5, 0x19($s5)
/* 0B74 */ lwc1   $f16, 0x64($sp)
/* 0B78 */ lui    $at, 0x4F80
/* 0B7C */ mtc1   $t5, $f8
/* 0B80 */ addiu  $t6, $zero, -0x1
/* 0B84 */ bgez   $t5, .LB98
/* 0B88 */ cvt.s.w $f10, $f8
/* 0B8C */ mtc1   $at, $f4
/* 0B90 */ nop
/* 0B94 */ add.s  $f10, $f10, $f4
.LB98:
/* 0B98 */ c.lt.s $f16, $f10
/* 0B9C */ addiu  $t7, $zero, 0x13
/* 0BA0 */ bc1f   .LC1C
/* 0BA4 */ nop
/* 0BA8 */ sw     $t6, 0x10($sp)
/* 0BAC */ sw     $t7, 0x14($sp)
/* 0BB0 */ sw     $s0, 0x18($sp)
/* 0BB4 */ lw     $t8, 0x0($s4)
/* 0BB8 */ or     $a0, $s3, $zero
/* 0BBC */ or     $a1, $zero, $zero
/* 0BC0 */ lw     $t0, 0x0($t8)
/* 0BC4 */ or     $a2, $zero, $zero
/* 0BC8 */ addiu  $a3, $zero, 0x1
/* 0BCC */ lw     $t9, 0x4($t0)
/* 0BD0 */ jalr   $t9
/* 0BD4 */ nop
/* 0BD8 */ addiu  $t1, $zero, -0x1
/* 0BDC */ addiu  $t2, $zero, 0x13
/* 0BE0 */ sw     $t2, 0x14($sp)
/* 0BE4 */ sw     $t1, 0x10($sp)
/* 0BE8 */ sw     $s0, 0x18($sp)
/* 0BEC */ lw     $t3, 0x0($s4)
/* 0BF0 */ lw     $gp, 0x40($sp)
/* 0BF4 */ or     $a0, $s3, $zero
/* 0BF8 */ lw     $t4, 0x0($t3)
/* 0BFC */ or     $a1, $zero, $zero
/* 0C00 */ or     $a2, $zero, $zero
/* 0C04 */ lw     $t9, 0x4($t4)
/* 0C08 */ addiu  $a3, $zero, 0x1
/* 0C0C */ jalr   $t9
/* 0C10 */ nop
/* 0C14 */ b      .LCEC
/* 0C18 */ lw     $gp, 0x40($sp)
.LC1C:
/* 0C1C */ lw     $t9, GOT_objGetGroup($gp)
/* 0C20 */ addiu  $a0, $zero, 0x3
/* 0C24 */ addiu  $a1, $sp, 0x54
/* 0C28 */ jalr   $t9
/* 0C2C */ nop
/* 0C30 */ lw     $gp, 0x40($sp)
/* 0C34 */ or     $s1, $v0, $zero
/* 0C38 */ or     $s2, $zero, $zero
.LC3C:
/* 0C3C */ lw     $t9, GOT_mathRnd($gp)
/* 0C40 */ lw     $a1, 0x54($sp)
/* 0C44 */ or     $a0, $zero, $zero
/* 0C48 */ jalr   $t9
/* 0C4C */ addiu  $a1, $a1, -0x1
/* 0C50 */ sll    $t6, $v0, 2
/* 0C54 */ addu   $t7, $s1, $t6
/* 0C58 */ lw     $t8, 0x0($t7)
/* 0C5C */ lh     $t5, 0x48($s3)
/* 0C60 */ sll    $t1, $v0, 2
/* 0C64 */ lh     $t0, 0x48($t8)
/* 0C68 */ addu   $t2, $s1, $t1
/* 0C6C */ lw     $gp, 0x40($sp)
/* 0C70 */ beq    $t5, $t0, .LC98
/* 0C74 */ or     $s0, $v0, $zero
/* 0C78 */ lw     $a0, 0x0($t2)
/* 0C7C */ lw     $t3, 0x68($a0)
/* 0C80 */ lw     $t4, 0x0($t3)
/* 0C84 */ lw     $t9, 0x20($t4)
/* 0C88 */ jalr   $t9
/* 0C8C */ nop
/* 0C90 */ beqz   $v0, .LC3C
/* 0C94 */ lw     $gp, 0x40($sp)
.LC98:
/* 0C98 */ addiu  $t6, $zero, -0x1
/* 0C9C */ addiu  $t7, $zero, 0x13
/* 0CA0 */ sll    $t8, $s0, 2
/* 0CA4 */ addu   $t5, $s1, $t8
/* 0CA8 */ sw     $t7, 0x14($sp)
/* 0CAC */ sw     $t6, 0x10($sp)
/* 0CB0 */ lw     $t0, 0x0($t5)
/* 0CB4 */ or     $a0, $s3, $zero
/* 0CB8 */ or     $a1, $zero, $zero
/* 0CBC */ sw     $t0, 0x18($sp)
/* 0CC0 */ lw     $t1, 0x0($s4)
/* 0CC4 */ or     $a2, $zero, $zero
/* 0CC8 */ addiu  $a3, $zero, 0x1
/* 0CCC */ lw     $t2, 0x0($t1)
/* 0CD0 */ lw     $t9, 0x4($t2)
/* 0CD4 */ jalr   $t9
/* 0CD8 */ nop
/* 0CDC */ addiu  $s2, $s2, 0x1
/* 0CE0 */ addiu  $at, $zero, 0x2
/* 0CE4 */ bne    $s2, $at, .LC3C
/* 0CE8 */ lw     $gp, 0x40($sp)
.LCEC:
/* 0CEC */ lbu    $t3, 0x18($s5)
.LCF0:
/* 0CF0 */ lwc1   $f4, 0x68($sp)
/* 0CF4 */ lui    $at, 0x4F80
/* 0CF8 */ mtc1   $t3, $f18
/* 0CFC */ bgez   $t3, .LD10
/* 0D00 */ cvt.s.w $f6, $f18
/* 0D04 */ mtc1   $at, $f8
/* 0D08 */ nop
/* 0D0C */ add.s  $f6, $f6, $f8
.LD10:
/* 0D10 */ c.lt.s $f6, $f4
/* 0D14 */ nop
/* 0D18 */ bc1t   .LD44
/* 0D1C */ nop
/* 0D20 */ lh     $a0, 0x1C($s5)
/* 0D24 */ addiu  $at, $zero, -0x1
/* 0D28 */ beql   $a0, $at, .LFF8
/* 0D2C */ lw     $ra, 0x44($sp)
/* 0D30 */ lw     $t9, GOT_bitTableGet($gp)
/* 0D34 */ jalr   $t9
/* 0D38 */ nop
/* 0D3C */ bnez   $v0, .LFF4
/* 0D40 */ lw     $gp, 0x40($sp)
.LD44:
/* 0D44 */ lw     $t6, GOT_gDLL_amsfx($gp)
/* 0D48 */ addiu  $t4, $zero, 0x1
/* 0D4C */ sb     $t4, 0x8($s4)
/* 0D50 */ lw     $t6, 0x0($t6)
/* 0D54 */ lw     $a0, 0x14($s4)
/* 0D58 */ lw     $t7, 0x0($t6)
/* 0D5C */ lw     $t9, 0x1C($t7)  # gDLL_amsfx[6]
/* 0D60 */ jalr   $t9
/* 0D64 */ nop
/* 0D68 */ lw     $gp, 0x40($sp)
/* 0D6C */ sw     $zero, 0x10($sp)
/* 0D70 */ sw     $zero, 0x14($sp)
/* 0D74 */ lw     $t8, GOT_gDLL_amsfx($gp)
/* 0D78 */ sw     $zero, 0x18($sp)
/* 0D7C */ or     $a0, $s3, $zero
/* 0D80 */ lw     $t8, 0x0($t8)
/* 0D84 */ addiu  $a1, $zero, 0x57E
/* 0D88 */ addiu  $a2, $zero, 0x7F
/* 0D8C */ lw     $t5, 0x0($t8)
/* 0D90 */ or     $a3, $zero, $zero
/* 0D94 */ lw     $t9, 0xC($t5)  # gDLL_amsfx[2]
/* 0D98 */ jalr   $t9
/* 0D9C */ nop
/* 0DA0 */ lw     $gp, 0x40($sp)
/* 0DA4 */ b      .LFF4
/* 0DA8 */ sw     $v0, 0x14($s4)
.LDAC:
/* 0DAC */ lhu    $t0, 0xC($s4)
/* 0DB0 */ lui    $at, 0x4120
/* 0DB4 */ mtc1   $at, $f2
/* 0DB8 */ mtc1   $t0, $f16
/* 0DBC */ lw     $v0, GOT_D_8008C958($gp)
/* 0DC0 */ bgez   $t0, .LDD8
/* 0DC4 */ cvt.s.w $f10, $f16
/* 0DC8 */ lui    $at, 0x4F80
/* 0DCC */ mtc1   $at, $f18
/* 0DD0 */ nop
/* 0DD4 */ add.s  $f10, $f10, $f18
.LDD8:
/* 0DD8 */ lwc1   $f8, 0x0($v0)
/* 0DDC */ addiu  $t2, $zero, 0x1
/* 0DE0 */ lui    $at, 0x4F00
/* 0DE4 */ add.s  $f6, $f10, $f8
/* 0DE8 */ or     $a0, $s1, $zero
/* 0DEC */ or     $a1, $s3, $zero
/* 0DF0 */ addiu  $a2, $zero, 0x1
/* 0DF4 */ cfc1   $t1, $31
/* 0DF8 */ ctc1   $t2, $31
/* 0DFC */ nop
/* 0E00 */ cvt.w.s $f4, $f6
/* 0E04 */ cfc1   $t2, $31
/* 0E08 */ nop
/* 0E0C */ andi   $t2, $t2, 0x78
/* 0E10 */ beql   $t2, $zero, .LE60
/* 0E14 */ mfc1   $t2, $f4
/* 0E18 */ mtc1   $at, $f4
/* 0E1C */ addiu  $t2, $zero, 0x1
/* 0E20 */ sub.s  $f4, $f6, $f4
/* 0E24 */ ctc1   $t2, $31
/* 0E28 */ nop
/* 0E2C */ cvt.w.s $f4, $f4
/* 0E30 */ cfc1   $t2, $31
/* 0E34 */ nop
/* 0E38 */ andi   $t2, $t2, 0x78
/* 0E3C */ bnez   $t2, .LE54
/* 0E40 */ nop
/* 0E44 */ mfc1   $t2, $f4
/* 0E48 */ lui    $at, 0x8000
/* 0E4C */ b      .LE6C
/* 0E50 */ or     $t2, $t2, $at
.LE54:
/* 0E54 */ b      .LE6C
/* 0E58 */ addiu  $t2, $zero, -0x1
/* 0E5C */ mfc1   $t2, $f4
.LE60:
/* 0E60 */ nop
/* 0E64 */ bltz   $t2, .LE54
/* 0E68 */ nop
.LE6C:
/* 0E6C */ andi   $t3, $t2, 0xFFFF
/* 0E70 */ ctc1   $t1, $31
/* 0E74 */ mtc1   $t3, $f16
/* 0E78 */ sh     $t2, 0xC($s4)
/* 0E7C */ bgez   $t3, .LE94
/* 0E80 */ cvt.s.w $f0, $f16
/* 0E84 */ lui    $at, 0x4F80
/* 0E88 */ mtc1   $at, $f18
/* 0E8C */ nop
/* 0E90 */ add.s  $f0, $f0, $f18
.LE94:
/* 0E94 */ c.lt.s $f2, $f0
/* 0E98 */ nop
/* 0E9C */ bc1fl  .LFBC
/* 0EA0 */ lbu    $t2, 0x1A($s5)
/* 0EA4 */ sub.s  $f10, $f0, $f2
/* 0EA8 */ addiu  $t6, $zero, 0x1
/* 0EAC */ lui    $at, 0x4F00
/* 0EB0 */ cfc1   $t4, $31
/* 0EB4 */ ctc1   $t6, $31
/* 0EB8 */ nop
/* 0EBC */ cvt.w.s $f8, $f10
/* 0EC0 */ cfc1   $t6, $31
/* 0EC4 */ nop
/* 0EC8 */ andi   $t6, $t6, 0x78
/* 0ECC */ beql   $t6, $zero, .LF1C
/* 0ED0 */ mfc1   $t6, $f8
/* 0ED4 */ mtc1   $at, $f8
/* 0ED8 */ addiu  $t6, $zero, 0x1
/* 0EDC */ sub.s  $f8, $f10, $f8
/* 0EE0 */ ctc1   $t6, $31
/* 0EE4 */ nop
/* 0EE8 */ cvt.w.s $f8, $f8
/* 0EEC */ cfc1   $t6, $31
/* 0EF0 */ nop
/* 0EF4 */ andi   $t6, $t6, 0x78
/* 0EF8 */ bnez   $t6, .LF10
/* 0EFC */ nop
/* 0F00 */ mfc1   $t6, $f8
/* 0F04 */ lui    $at, 0x8000
/* 0F08 */ b      .LF28
/* 0F0C */ or     $t6, $t6, $at
.LF10:
/* 0F10 */ b      .LF28
/* 0F14 */ addiu  $t6, $zero, -0x1
/* 0F18 */ mfc1   $t6, $f8
.LF1C:
/* 0F1C */ nop
/* 0F20 */ bltz   $t6, .LF10
/* 0F24 */ nop
.LF28:
/* 0F28 */ sh     $t6, 0xC($s4)
/* 0F2C */ lw     $t9, GOT_objAddHit($gp)
/* 0F30 */ ctc1   $t4, $31
/* 0F34 */ sw     $zero, 0x10($sp)
/* 0F38 */ jalr   $t9
/* 0F3C */ or     $a3, $zero, $zero
/* 0F40 */ addiu  $t7, $zero, -0x1
/* 0F44 */ addiu  $t8, $zero, 0x13
/* 0F48 */ sw     $t8, 0x14($sp)
/* 0F4C */ sw     $t7, 0x10($sp)
/* 0F50 */ sw     $s1, 0x18($sp)
/* 0F54 */ lw     $t5, 0x0($s4)
/* 0F58 */ lw     $gp, 0x40($sp)
/* 0F5C */ or     $a0, $s3, $zero
/* 0F60 */ lw     $t9, 0x0($t5)
/* 0F64 */ or     $a1, $zero, $zero
/* 0F68 */ or     $a2, $zero, $zero
/* 0F6C */ lw     $t9, 0x4($t9)
/* 0F70 */ addiu  $a3, $zero, 0x1
/* 0F74 */ jalr   $t9
/* 0F78 */ nop
/* 0F7C */ lw     $gp, 0x40($sp)
/* 0F80 */ sw     $zero, 0x10($sp)
/* 0F84 */ sw     $zero, 0x14($sp)
/* 0F88 */ lw     $t0, GOT_gDLL_amsfx($gp)
/* 0F8C */ sw     $zero, 0x18($sp)
/* 0F90 */ or     $a0, $s3, $zero
/* 0F94 */ lw     $t0, 0x0($t0)
/* 0F98 */ addiu  $a1, $zero, 0x57D
/* 0F9C */ addiu  $a2, $zero, 0x7F
/* 0FA0 */ lw     $t1, 0x0($t0)
/* 0FA4 */ or     $a3, $zero, $zero
/* 0FA8 */ lw     $t9, 0xC($t1)  # gDLL_amsfx[2]
/* 0FAC */ jalr   $t9
/* 0FB0 */ nop
/* 0FB4 */ lw     $gp, 0x40($sp)
/* 0FB8 */ lbu    $t2, 0x1A($s5)
.LFBC:
/* 0FBC */ lwc1   $f18, 0x68($sp)
/* 0FC0 */ lui    $at, 0x4F80
/* 0FC4 */ mtc1   $t2, $f6
/* 0FC8 */ addiu  $t3, $zero, 0x3
/* 0FCC */ bgez   $t2, .LFE0
/* 0FD0 */ cvt.s.w $f4, $f6
/* 0FD4 */ mtc1   $at, $f16
/* 0FD8 */ nop
/* 0FDC */ add.s  $f4, $f4, $f16
.LFE0:
/* 0FE0 */ c.lt.s $f4, $f18
/* 0FE4 */ nop
/* 0FE8 */ bc1fl  .LFF8
/* 0FEC */ lw     $ra, 0x44($sp)
/* 0FF0 */ sb     $t3, 0x8($s4)
.LFF4:
/* 0FF4 */ lw     $ra, 0x44($sp)
.LFF8:
/* 0FF8 */ lw     $s0, 0x28($sp)
/* 0FFC */ lw     $s1, 0x2C($sp)
/* 1000 */ lw     $s2, 0x30($sp)
/* 1004 */ lw     $s3, 0x34($sp)
/* 1008 */ lw     $s4, 0x38($sp)
/* 100C */ lw     $s5, 0x3C($sp)
/* 1010 */ jr     $ra
/* 1014 */ addiu  $sp, $sp, 0x80

# export 2
glabel EneryCoil_update
/* 1018 */ sw     $a0, 0x0($sp)
/* 101C */ jr     $ra
/* 1020 */ nop

# export 3
glabel EneryCoil_print
/* 1024 */ lui    $gp, 0x0
/* 1028 */ ori    $gp, $gp, 0x0
/* 102C */ nop
/* 1030 */ addiu  $sp, $sp, -0x28
/* 1034 */ sw     $ra, 0x24($sp)
/* 1038 */ sw     $gp, 0x20($sp)
/* 103C */ lb     $t6, 0x3F($sp)
/* 1040 */ lw     $v0, 0xB8($a0)
/* 1044 */ beql   $t6, $zero, .L1080
/* 1048 */ lw     $ra, 0x24($sp)
/* 104C */ lbu    $t7, 0x8($v0)
/* 1050 */ addiu  $at, $zero, 0x2
/* 1054 */ lw     $t8, 0x38($sp)
/* 1058 */ beql   $t7, $at, .L1080
/* 105C */ lw     $ra, 0x24($sp)
/* 1060 */ lw     $t9, GOT_objDrawModel($gp)
/* 1064 */ lui    $at, 0x3F80
/* 1068 */ mtc1   $at, $f18
/* 106C */ sw     $t8, 0x10($sp)
/* 1070 */ jalr   $t9
/* 1074 */ swc1   $f18, 0x14($sp)
/* 1078 */ lw     $gp, 0x20($sp)
/* 107C */ lw     $ra, 0x24($sp)
.L1080:
/* 1080 */ addiu  $sp, $sp, 0x28
/* 1084 */ jr     $ra
/* 1088 */ nop

# export 4
glabel EneryCoil_free
/* 108C */ lui    $gp, 0x0
/* 1090 */ ori    $gp, $gp, 0x0
/* 1094 */ nop
/* 1098 */ addiu  $sp, $sp, -0x28
/* 109C */ sw     $ra, 0x1C($sp)
/* 10A0 */ sw     $gp, 0x18($sp)
/* 10A4 */ sw     $a0, 0x28($sp)
/* 10A8 */ sw     $a1, 0x2C($sp)
/* 10AC */ lw     $t6, 0x28($sp)
/* 10B0 */ lw     $v0, 0xB8($t6)
/* 10B4 */ lw     $a1, 0x0($v0)
/* 10B8 */ beql   $a1, $zero, .L10E0
/* 10BC */ lw     $a0, 0x4($v0)
/* 10C0 */ lw     $t9, GOT_dllFree($gp)
/* 10C4 */ or     $a0, $a1, $zero
/* 10C8 */ sw     $v0, 0x24($sp)
/* 10CC */ jalr   $t9
/* 10D0 */ nop
/* 10D4 */ lw     $gp, 0x18($sp)
/* 10D8 */ lw     $v0, 0x24($sp)
/* 10DC */ lw     $a0, 0x4($v0)
.L10E0:
/* 10E0 */ beqz   $a0, .L10F8
/* 10E4 */ nop
/* 10E8 */ lw     $t9, GOT_dllFree($gp)
/* 10EC */ jalr   $t9
/* 10F0 */ nop
/* 10F4 */ lw     $gp, 0x18($sp)
.L10F8:
/* 10F8 */ lw     $t9, GOT_objRemoveFromGroup($gp)
/* 10FC */ lw     $a0, 0x28($sp)
/* 1100 */ addiu  $a1, $zero, 0x3
/* 1104 */ jalr   $t9
/* 1108 */ nop
/* 110C */ lw     $gp, 0x18($sp)
/* 1110 */ lw     $ra, 0x1C($sp)
/* 1114 */ addiu  $sp, $sp, 0x28
/* 1118 */ jr     $ra
/* 111C */ nop

# export 5
glabel EneryCoil_getModelFlags
/* 1120 */ sw     $a0, 0x0($sp)
/* 1124 */ or     $v0, $zero, $zero
/* 1128 */ jr     $ra
/* 112C */ nop

# export 6
glabel EneryCoil_getStateSize
/* 1130 */ sw     $a0, 0x0($sp)
/* 1134 */ sw     $a1, 0x4($sp)
/* 1138 */ addiu  $v0, $zero, 0x18
/* 113C */ jr     $ra
/* 1140 */ nop

# keeps it between its lowest and highest place and stops its speed there
glabel EneryCoil_clampHeight
/* 1144 */ lui    $gp, 0x0
/* 1148 */ ori    $gp, $gp, 0x0
/* 114C */ nop
/* 1150 */ lbu    $t6, 0x1E($a1)
/* 1154 */ lw     $v0, 0xB8($a0)
/* 1158 */ lwc1   $f0, 0x10($a0)
/* 115C */ mtc1   $t6, $f4
/* 1160 */ lwc1   $f2, 0xC($a1)
/* 1164 */ bgez   $t6, .L117C
/* 1168 */ cvt.s.w $f6, $f4
/* 116C */ lui    $at, 0x4F80
/* 1170 */ mtc1   $at, $f8
/* 1174 */ nop
/* 1178 */ add.s  $f6, $f6, $f8
.L117C:
/* 117C */ sub.s  $f12, $f2, $f6
/* 1180 */ c.lt.s $f0, $f12
/* 1184 */ nop
/* 1188 */ bc1fl  .L11A8
/* 118C */ c.lt.s $f2, $f0
/* 1190 */ mtc1   $zero, $f10
/* 1194 */ swc1   $f12, 0x10($a0)
/* 1198 */ swc1   $f10, 0x10($v0)
/* 119C */ lwc1   $f2, 0xC($a1)
/* 11A0 */ lwc1   $f0, 0x10($a0)
/* 11A4 */ c.lt.s $f2, $f0
.L11A8:
/* 11A8 */ nop
/* 11AC */ bc1f   .L11C0
/* 11B0 */ nop
/* 11B4 */ mtc1   $zero, $f16
/* 11B8 */ swc1   $f2, 0x10($a0)
/* 11BC */ swc1   $f16, 0x10($v0)
.L11C0:
/* 11C0 */ jr     $ra
/* 11C4 */ nop

# is it fully up and active (state 3)?
# export 7
glabel EneryCoil_isRaised
/* 11C8 */ lw     $v1, 0xB8($a0)
/* 11CC */ lbu    $v0, 0x8($v1)
/* 11D0 */ xori   $t6, $v0, 0x3
/* 11D4 */ sltiu  $v0, $t6, 0x1
/* 11D8 */ jr     $ra
/* 11DC */ nop

dll_rodata
ro_0:
    .asciz "Trying to strike baddie, but it doesn't work! Would someone please fix this.\n"
    .balign 4
jtbl_50:
    .gpword .L1AC
    .gpword .L364
    .gpword .L4FC
    .gpword .L594
    .gpword .LDAC
ro_64:
    .word 0x3C23D70A  # 0.01f
ro_68:
    .word 0x3C23D70A  # 0.01f
    .word 0x00000000
