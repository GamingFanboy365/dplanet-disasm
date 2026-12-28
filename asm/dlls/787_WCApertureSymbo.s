# DLL 787 (id 0x8242): WCApertureSymbo (objects: WCApertureSymbo)
# text 0x7A0, rodata 0x10, data 0x0, bss 0x0
.include "dll.inc"

dll_header 7, 1, 0
dll_ctor   WCApertureSymbo_ctor
dll_dtor   WCApertureSymbo_dtor
dll_export WCApertureSymbo_setup  # 0
dll_export WCApertureSymbo_control  # 1
dll_export WCApertureSymbo_update  # 2
dll_export WCApertureSymbo_print  # 3
dll_export WCApertureSymbo_free  # 4
dll_export WCApertureSymbo_getModelFlags  # 5
dll_export WCApertureSymbo_getStateSize  # 6
dll_header_end

dll_got
got_import bitTableGet, 0x10
got_import objGetPlayer, 0x14
got_import gDLL_camcontrol, 0x18
got_import vec3fDistance, 0x1C
got_import gDLL_newday, 0x20
got_import bitTableSet, 0x24
got_import D_8008C950, 0x28
got_import objDrawModel, 0x2C
got_import D_80092A70, 0x30
got_import D_80092A74, 0x34
got_import camProject, 0x38
got_import camToScreen, 0x3C
got_import viIsOnScreen, 0x40
got_import viGetSize, 0x44
got_import func_80060B20, 0x48
dll_gp_relocs
    .word WCApertureSymbo_setup
    .word WCApertureSymbo_control
    .word WCApertureSymbo_print
    .word WCApertureSymbo_getGlow
dll_data_relocs
dll_got_end

dll_text

glabel WCApertureSymbo_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel WCApertureSymbo_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel WCApertureSymbo_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x28
/* 0028 */ sw     $a2, 0x30($sp)
/* 002C */ or     $a2, $a0, $zero
/* 0030 */ sw     $ra, 0x1C($sp)
/* 0034 */ sw     $gp, 0x18($sp)
/* 0038 */ sw     $a0, 0x28($sp)
/* 003C */ lb     $t6, 0x18($a1)
/* 0040 */ lw     $t8, GOT_text($gp)
/* 0044 */ lw     $t1, 0x50($a2)
/* 0048 */ sll    $t7, $t6, 8
/* 004C */ addiu  $t8, $t8, %lo(WCApertureSymbo_seqCallback)
/* 0050 */ sh     $t7, 0x0($a2)
/* 0054 */ sw     $t8, 0xBC($a2)
/* 0058 */ lb     $t9, 0x19($a1)
/* 005C */ lw     $v1, 0xB8($a2)
/* 0060 */ sb     $t9, 0xAD($a2)
/* 0064 */ lb     $t0, 0xAD($a2)
/* 0068 */ lb     $t2, 0x5D($t1)
/* 006C */ slt    $at, $t0, $t2
/* 0070 */ bnez   $at, .L7C
/* 0074 */ nop
/* 0078 */ sb     $zero, 0xAD($a2)
.L7C:
/* 007C */ lw     $t9, GOT_bitTableGet($gp)
/* 0080 */ lh     $a0, 0x20($a1)
/* 0084 */ sw     $a2, 0x28($sp)
/* 0088 */ sw     $a1, 0x2C($sp)
/* 008C */ jalr   $t9
/* 0090 */ sw     $v1, 0x24($sp)
/* 0094 */ lw     $gp, 0x18($sp)
/* 0098 */ lw     $v1, 0x24($sp)
/* 009C */ lw     $a1, 0x2C($sp)
/* 00A0 */ beqz   $v0, .LE0
/* 00A4 */ lw     $a2, 0x28($sp)
/* 00A8 */ lw     $t9, GOT_bitTableGet($gp)
/* 00AC */ lh     $a0, 0x1E($a1)
/* 00B0 */ sw     $a2, 0x28($sp)
/* 00B4 */ jalr   $t9
/* 00B8 */ sw     $v1, 0x24($sp)
/* 00BC */ lw     $gp, 0x18($sp)
/* 00C0 */ lw     $v1, 0x24($sp)
/* 00C4 */ beqz   $v0, .LD8
/* 00C8 */ lw     $a2, 0x28($sp)
/* 00CC */ addiu  $t3, $zero, 0x2
/* 00D0 */ b      .LE0
/* 00D4 */ sb     $t3, 0x2($v1)
.LD8:
/* 00D8 */ addiu  $t4, $zero, 0x1
/* 00DC */ sb     $t4, 0x2($v1)
.LE0:
/* 00E0 */ addiu  $t5, $zero, 0x1
/* 00E4 */ sb     $t5, 0x36($a2)
/* 00E8 */ sh     $zero, 0x0($v1)
/* 00EC */ lw     $ra, 0x1C($sp)
/* 00F0 */ addiu  $sp, $sp, 0x28
/* 00F4 */ jr     $ra
/* 00F8 */ nop

# export 1
glabel WCApertureSymbo_control
/* 00FC */ lui    $gp, 0x0
/* 0100 */ ori    $gp, $gp, 0x0
/* 0104 */ nop
/* 0108 */ addiu  $sp, $sp, -0x50
/* 010C */ sw     $s1, 0x24($sp)
/* 0110 */ or     $s1, $a0, $zero
/* 0114 */ sw     $ra, 0x2C($sp)
/* 0118 */ sw     $gp, 0x28($sp)
/* 011C */ sw     $s0, 0x20($sp)
/* 0120 */ lw     $t6, 0x4C($s1)
/* 0124 */ lw     $t9, GOT_objGetPlayer($gp)
/* 0128 */ sw     $t6, 0x4C($sp)
/* 012C */ jalr   $t9
/* 0130 */ lw     $s0, 0xB8($s1)
/* 0134 */ lbu    $v1, 0x2($s0)
/* 0138 */ lw     $gp, 0x28($sp)
/* 013C */ or     $a2, $v0, $zero
/* 0140 */ beqz   $v1, .L170
/* 0144 */ sh     $zero, 0x0($s0)
/* 0148 */ addiu  $at, $zero, 0x1
/* 014C */ beq    $v1, $at, .L178
/* 0150 */ addiu  $at, $zero, 0x2
/* 0154 */ beq    $v1, $at, .L164
/* 0158 */ addiu  $t7, $zero, 0xFF
/* 015C */ b      .L2DC
/* 0160 */ lbu    $v0, 0x36($s1)
.L164:
/* 0164 */ sh     $t7, 0x0($s0)
/* 0168 */ b      .L2DC
/* 016C */ lbu    $v0, 0x36($s1)
.L170:
/* 0170 */ b      .L2DC
/* 0174 */ lbu    $v0, 0x36($s1)
.L178:
/* 0178 */ lw     $t8, GOT_gDLL_camcontrol($gp)
/* 017C */ sw     $a2, 0x3C($sp)
/* 0180 */ lw     $t8, 0x0($t8)
/* 0184 */ lw     $t9, 0x0($t8)
/* 0188 */ lw     $t9, 0x10($t9)  # gDLL_camcontrol[3]
/* 018C */ jalr   $t9
/* 0190 */ nop
/* 0194 */ addiu  $at, $zero, 0x56
/* 0198 */ lw     $gp, 0x28($sp)
/* 019C */ bne    $v0, $at, .L2D8
/* 01A0 */ lw     $a2, 0x3C($sp)
/* 01A4 */ sw     $a2, 0x3C($sp)
/* 01A8 */ lw     $t0, 0x68($a2)
/* 01AC */ or     $a0, $a2, $zero
/* 01B0 */ lw     $t1, 0x0($t0)
/* 01B4 */ lw     $t9, 0x11C($t1)
/* 01B8 */ jalr   $t9
/* 01BC */ nop
/* 01C0 */ addiu  $at, $zero, 0x21
/* 01C4 */ lw     $gp, 0x28($sp)
/* 01C8 */ bne    $v0, $at, .L2D8
/* 01CC */ lw     $a2, 0x3C($sp)
/* 01D0 */ lw     $t9, GOT_vec3fDistance($gp)
/* 01D4 */ addiu  $a0, $a2, 0x18
/* 01D8 */ addiu  $a1, $s1, 0x18
/* 01DC */ jalr   $t9
/* 01E0 */ nop
/* 01E4 */ lui    $at, 0x4348
/* 01E8 */ mtc1   $at, $f4
/* 01EC */ lw     $gp, 0x28($sp)
/* 01F0 */ c.lt.s $f0, $f4
/* 01F4 */ nop
/* 01F8 */ bc1fl  .L2DC
/* 01FC */ lbu    $v0, 0x36($s1)
/* 0200 */ lw     $t2, GOT_gDLL_newday($gp)
/* 0204 */ addiu  $a0, $sp, 0x48
/* 0208 */ lw     $t2, 0x0($t2)
/* 020C */ lw     $t3, 0x0($t2)
/* 0210 */ lw     $t9, 0x14($t3)  # gDLL_newday[4]
/* 0214 */ jalr   $t9
/* 0218 */ nop
/* 021C */ lw     $t4, 0x4C($sp)
/* 0220 */ lui    $a2, 0x4796
/* 0224 */ lw     $gp, 0x28($sp)
/* 0228 */ lb     $t5, 0x19($t4)
/* 022C */ ori    $a2, $a2, 0x6400
/* 0230 */ or     $a0, $s1, $zero
/* 0234 */ bnez   $t5, .L274
/* 0238 */ or     $a1, $s0, $zero
/* 023C */ lw     $t9, GOT_text($gp)
/* 0240 */ lwc1   $f6, 0x48($sp)
/* 0244 */ lui    $a2, 0x4780
/* 0248 */ lui    $a3, 0x4790
/* 024C */ addiu  $t9, $t9, %lo(WCApertureSymbo_getGlow)
/* 0250 */ ori    $a3, $a3, 0x8800
/* 0254 */ ori    $a2, $a2, 0xE800
/* 0258 */ or     $a0, $s1, $zero
/* 025C */ or     $a1, $s0, $zero
/* 0260 */ jalr   $t9
/* 0264 */ swc1   $f6, 0x10($sp)
/* 0268 */ lw     $gp, 0x28($sp)
/* 026C */ b      .L298
/* 0270 */ sh     $v0, 0x0($s0)
.L274:
/* 0274 */ lw     $t9, GOT_text($gp)
/* 0278 */ lwc1   $f8, 0x48($sp)
/* 027C */ lui    $a3, 0x479F
/* 0280 */ addiu  $t9, $t9, %lo(WCApertureSymbo_getGlow)
/* 0284 */ ori    $a3, $a3, 0x2E00
/* 0288 */ jalr   $t9
/* 028C */ swc1   $f8, 0x10($sp)
/* 0290 */ lw     $gp, 0x28($sp)
/* 0294 */ sh     $v0, 0x0($s0)
.L298:
/* 0298 */ lw     $t6, 0x4C($sp)
/* 029C */ lbu    $t8, 0x36($s1)
/* 02A0 */ lh     $t7, 0x1A($t6)
/* 02A4 */ slt    $at, $t7, $t8
/* 02A8 */ beql   $at, $zero, .L2DC
/* 02AC */ lbu    $v0, 0x36($s1)
/* 02B0 */ lw     $t9, GOT_bitTableSet($gp)
/* 02B4 */ lh     $a0, 0x1E($t6)
/* 02B8 */ addiu  $a1, $zero, 0x1
/* 02BC */ jalr   $t9
/* 02C0 */ nop
/* 02C4 */ lw     $gp, 0x28($sp)
/* 02C8 */ addiu  $t0, $zero, 0x2
/* 02CC */ addiu  $t1, $zero, 0xFF
/* 02D0 */ sb     $t0, 0x2($s0)
/* 02D4 */ sh     $t1, 0x0($s0)
.L2D8:
/* 02D8 */ lbu    $v0, 0x36($s1)
.L2DC:
/* 02DC */ lh     $a0, 0x0($s0)
/* 02E0 */ slt    $at, $v0, $a0
/* 02E4 */ beql   $at, $zero, .L318
/* 02E8 */ slt    $at, $a0, $v0
/* 02EC */ lw     $t2, GOT_D_8008C950($gp)
/* 02F0 */ lbu    $t2, 0x0($t2)
/* 02F4 */ sll    $t3, $t2, 2
/* 02F8 */ addu   $v1, $v0, $t3
/* 02FC */ slt    $at, $a0, $v1
/* 0300 */ beqz   $at, .L30C
/* 0304 */ nop
/* 0308 */ or     $v1, $a0, $zero
.L30C:
/* 030C */ b      .L344
/* 0310 */ sb     $v1, 0x36($s1)
/* 0314 */ slt    $at, $a0, $v0
.L318:
/* 0318 */ beql   $at, $zero, .L348
/* 031C */ lw     $ra, 0x2C($sp)
/* 0320 */ lw     $t9, GOT_D_8008C950($gp)
/* 0324 */ lbu    $t9, 0x0($t9)
/* 0328 */ sll    $t4, $t9, 2
/* 032C */ subu   $v1, $v0, $t4
/* 0330 */ slt    $at, $v1, $a0
/* 0334 */ beql   $at, $zero, .L344
/* 0338 */ sb     $v1, 0x36($s1)
/* 033C */ or     $v1, $a0, $zero
/* 0340 */ sb     $v1, 0x36($s1)
.L344:
/* 0344 */ lw     $ra, 0x2C($sp)
.L348:
/* 0348 */ lw     $s0, 0x20($sp)
/* 034C */ lw     $s1, 0x24($sp)
/* 0350 */ jr     $ra
/* 0354 */ addiu  $sp, $sp, 0x50

# export 2
glabel WCApertureSymbo_update
/* 0358 */ sw     $a0, 0x0($sp)
/* 035C */ jr     $ra
/* 0360 */ nop

# export 3
glabel WCApertureSymbo_print
/* 0364 */ lui    $gp, 0x0
/* 0368 */ ori    $gp, $gp, 0x0
/* 036C */ nop
/* 0370 */ addiu  $sp, $sp, -0x28
/* 0374 */ sw     $ra, 0x24($sp)
/* 0378 */ sw     $gp, 0x20($sp)
/* 037C */ lb     $t6, 0x3F($sp)
/* 0380 */ lw     $v0, 0xB8($a0)
/* 0384 */ beql   $t6, $zero, .L3A0
/* 0388 */ lbu    $t9, 0x3($v0)
/* 038C */ lbu    $t7, 0x3($v0)
/* 0390 */ ori    $t8, $t7, 0x1
/* 0394 */ b      .L3A8
/* 0398 */ sb     $t8, 0x3($v0)
/* 039C */ lbu    $t9, 0x3($v0)
.L3A0:
/* 03A0 */ andi   $t0, $t9, 0xFFFE
/* 03A4 */ sb     $t0, 0x3($v0)
.L3A8:
/* 03A8 */ lb     $t1, 0x3F($sp)
/* 03AC */ lw     $t2, 0x38($sp)
/* 03B0 */ lui    $at, 0x3F80
/* 03B4 */ beql   $t1, $zero, .L3D8
/* 03B8 */ lw     $ra, 0x24($sp)
/* 03BC */ lw     $t9, GOT_objDrawModel($gp)
/* 03C0 */ mtc1   $at, $f18
/* 03C4 */ sw     $t2, 0x10($sp)
/* 03C8 */ jalr   $t9
/* 03CC */ swc1   $f18, 0x14($sp)
/* 03D0 */ lw     $gp, 0x20($sp)
/* 03D4 */ lw     $ra, 0x24($sp)
.L3D8:
/* 03D8 */ addiu  $sp, $sp, 0x28
/* 03DC */ jr     $ra
/* 03E0 */ nop

# export 4
glabel WCApertureSymbo_free
/* 03E4 */ sw     $a0, 0x0($sp)
/* 03E8 */ sw     $a1, 0x4($sp)
/* 03EC */ jr     $ra
/* 03F0 */ nop

# export 5
glabel WCApertureSymbo_getModelFlags
/* 03F4 */ lw     $v0, 0x4C($a0)
/* 03F8 */ lw     $t6, 0x50($a0)
/* 03FC */ lb     $v1, 0x19($v0)
/* 0400 */ lb     $t7, 0x5D($t6)
/* 0404 */ slt    $at, $v1, $t7
/* 0408 */ bnel   $at, $zero, .L418
/* 040C */ sll    $v0, $v1, 11
/* 0410 */ or     $v1, $zero, $zero
/* 0414 */ sll    $v0, $v1, 11
.L418:
/* 0418 */ ori    $t8, $v0, 0x400
/* 041C */ or     $v0, $t8, $zero
/* 0420 */ jr     $ra
/* 0424 */ nop

# export 6
glabel WCApertureSymbo_getStateSize
/* 0428 */ sw     $a0, 0x0($sp)
/* 042C */ sw     $a1, 0x4($sp)
/* 0430 */ addiu  $v0, $zero, 0x4
/* 0434 */ jr     $ra
/* 0438 */ nop

# command 1 sets its flag 2
glabel WCApertureSymbo_seqCallback
/* 043C */ sw     $a1, 0x4($sp)
/* 0440 */ sw     $a3, 0xC($sp)
/* 0444 */ lbu    $a1, 0x98($a2)
/* 0448 */ lw     $v0, 0xB8($a0)
/* 044C */ or     $a0, $a2, $zero
/* 0450 */ blez   $a1, .L484
/* 0454 */ or     $v1, $zero, $zero
/* 0458 */ addiu  $t0, $zero, 0x1
/* 045C */ addiu  $a3, $zero, 0x1
.L460:
/* 0460 */ lbu    $t6, 0x8E($a0)
/* 0464 */ addiu  $v1, $v1, 0x1
/* 0468 */ bnel   $a3, $t6, .L47C
/* 046C */ slt    $at, $v1, $a1
/* 0470 */ sb     $t0, 0x2($v0)
/* 0474 */ lbu    $a1, 0x98($a2)
/* 0478 */ slt    $at, $v1, $a1
.L47C:
/* 047C */ bnez   $at, .L460
/* 0480 */ addiu  $a0, $a0, 0x1
.L484:
/* 0484 */ or     $v0, $zero, $zero
/* 0488 */ jr     $ra
/* 048C */ nop

# 0-255: strongest in the middle of the screen and of its time range ("dpos=%f dt=%f")
glabel WCApertureSymbo_getGlow
/* 0490 */ lui    $gp, 0x0
/* 0494 */ ori    $gp, $gp, 0x0
/* 0498 */ nop
/* 049C */ addiu  $sp, $sp, -0x78
/* 04A0 */ sw     $ra, 0x24($sp)
/* 04A4 */ sw     $gp, 0x20($sp)
/* 04A8 */ sw     $a1, 0x7C($sp)
/* 04AC */ sw     $a2, 0x80($sp)
/* 04B0 */ sw     $a3, 0x84($sp)
/* 04B4 */ lw     $at, GOT_D_80092A70($gp)
/* 04B8 */ lwc1   $f8, 0x14($a0)
/* 04BC */ lw     $t9, GOT_camProject($gp)
/* 04C0 */ lwc1   $f6, 0x0($at)
/* 04C4 */ lw     $at, GOT_D_80092A74($gp)
/* 04C8 */ lwc1   $f4, 0xC($a0)
/* 04CC */ lwc1   $f14, 0x10($a0)
/* 04D0 */ lwc1   $f10, 0x0($at)
/* 04D4 */ addiu  $t6, $sp, 0x68
/* 04D8 */ addiu  $t7, $sp, 0x64
/* 04DC */ sub.s  $f0, $f8, $f10
/* 04E0 */ sw     $t7, 0x14($sp)
/* 04E4 */ sw     $t6, 0x10($sp)
/* 04E8 */ addiu  $a3, $sp, 0x6C
/* 04EC */ mfc1   $a2, $f0
/* 04F0 */ jalr   $t9
/* 04F4 */ sub.s  $f12, $f4, $f6
/* 04F8 */ lw     $gp, 0x20($sp)
/* 04FC */ addiu  $t8, $sp, 0x70
/* 0500 */ sw     $t8, 0x10($sp)
/* 0504 */ lw     $t9, GOT_camToScreen($gp)
/* 0508 */ lwc1   $f12, 0x6C($sp)
/* 050C */ lwc1   $f14, 0x68($sp)
/* 0510 */ lw     $a2, 0x64($sp)
/* 0514 */ addiu  $a3, $sp, 0x74
/* 0518 */ jalr   $t9
/* 051C */ sw     $zero, 0x14($sp)
/* 0520 */ lw     $gp, 0x20($sp)
/* 0524 */ lw     $a1, 0x70($sp)
/* 0528 */ lw     $a0, 0x74($sp)
/* 052C */ lw     $t9, GOT_viIsOnScreen($gp)
/* 0530 */ jalr   $t9
/* 0534 */ nop
/* 0538 */ bnez   $v0, .L548
/* 053C */ lw     $gp, 0x20($sp)
/* 0540 */ b      .L788
/* 0544 */ or     $v0, $zero, $zero
.L548:
/* 0548 */ lwc1   $f0, 0x88($sp)
/* 054C */ lwc1   $f4, 0x80($sp)
/* 0550 */ lwc1   $f6, 0x84($sp)
/* 0554 */ c.lt.s $f0, $f4
/* 0558 */ nop
/* 055C */ bc1t   .L574
/* 0560 */ nop
/* 0564 */ c.lt.s $f6, $f0
/* 0568 */ nop
/* 056C */ bc1f   .L57C
/* 0570 */ nop
.L574:
/* 0574 */ b      .L788
/* 0578 */ or     $v0, $zero, $zero
.L57C:
/* 057C */ lw     $t9, GOT_viGetSize($gp)
/* 0580 */ jalr   $t9
/* 0584 */ nop
/* 0588 */ lw     $a2, 0x74($sp)
/* 058C */ andi   $a0, $v0, 0xFFFF
/* 0590 */ lw     $gp, 0x20($sp)
/* 0594 */ sltu   $at, $a0, $a2
/* 0598 */ bnez   $at, .L5A8
/* 059C */ nop
/* 05A0 */ bgez   $a2, .L5B0
/* 05A4 */ lw     $a1, 0x70($sp)
.L5A8:
/* 05A8 */ b      .L788
/* 05AC */ or     $v0, $zero, $zero
.L5B0:
/* 05B0 */ srl    $v1, $v0, 16
/* 05B4 */ sltu   $at, $v1, $a1
/* 05B8 */ bnez   $at, .L5C8
/* 05BC */ nop
/* 05C0 */ bgez   $a1, .L5D0
/* 05C4 */ srl    $t0, $v1, 1
.L5C8:
/* 05C8 */ b      .L788
/* 05CC */ or     $v0, $zero, $zero
.L5D0:
/* 05D0 */ srl    $t9, $a0, 1
/* 05D4 */ mtc1   $t9, $f8
/* 05D8 */ mtc1   $t0, $f4
/* 05DC */ bgez   $t9, .L5F4
/* 05E0 */ cvt.s.w $f16, $f8
/* 05E4 */ lui    $at, 0x4F80
/* 05E8 */ mtc1   $at, $f10
/* 05EC */ nop
/* 05F0 */ add.s  $f16, $f16, $f10
.L5F4:
/* 05F4 */ bgez   $t0, .L60C
/* 05F8 */ cvt.s.w $f12, $f4
/* 05FC */ lui    $at, 0x4F80
/* 0600 */ mtc1   $at, $f6
/* 0604 */ nop
/* 0608 */ add.s  $f12, $f12, $f6
.L60C:
/* 060C */ mtc1   $a2, $f8
/* 0610 */ mtc1   $zero, $f4
/* 0614 */ mtc1   $a1, $f6
/* 0618 */ cvt.s.w $f10, $f8
/* 061C */ addiu  $a1, $sp, 0x54
/* 0620 */ cvt.s.w $f14, $f6
/* 0624 */ sub.s  $f0, $f10, $f16
/* 0628 */ c.lt.s $f0, $f4
/* 062C */ nop
/* 0630 */ bc1fl  .L640
/* 0634 */ c.lt.s $f14, $f12
/* 0638 */ neg.s  $f0, $f0
/* 063C */ c.lt.s $f14, $f12
.L640:
/* 0640 */ sub.s  $f18, $f14, $f12
/* 0644 */ mul.s  $f14, $f16, $f16
/* 0648 */ sub.s  $f0, $f16, $f0
/* 064C */ bc1f   .L658
/* 0650 */ mov.s  $f2, $f18
/* 0654 */ neg.s  $f2, $f18
.L658:
/* 0658 */ sub.s  $f2, $f12, $f2
/* 065C */ mul.s  $f0, $f0, $f0
/* 0660 */ lui    $at, 0x3F00
/* 0664 */ mtc1   $at, $f8
/* 0668 */ mul.s  $f2, $f2, $f2
/* 066C */ lui    $at, 0x3F80
/* 0670 */ mtc1   $at, $f10
/* 0674 */ mul.s  $f18, $f12, $f12
/* 0678 */ lui    $at, 0x3F80
/* 067C */ div.s  $f0, $f0, $f14
/* 0680 */ div.s  $f2, $f2, $f18
/* 0684 */ add.s  $f0, $f0, $f2
/* 0688 */ mul.s  $f0, $f0, $f8
/* 068C */ c.lt.s $f10, $f0
/* 0690 */ nop
/* 0694 */ bc1fl  .L6B0
/* 0698 */ mtc1   $zero, $f14
/* 069C */ mtc1   $at, $f0
/* 06A0 */ mtc1   $zero, $f14
/* 06A4 */ b      .L6C8
/* 06A8 */ swc1   $f0, 0x54($sp)
/* 06AC */ mtc1   $zero, $f14
.L6B0:
/* 06B0 */ swc1   $f0, 0x54($sp)
/* 06B4 */ c.lt.s $f0, $f14
/* 06B8 */ nop
/* 06BC */ bc1fl  .L6CC
/* 06C0 */ lwc1   $f4, 0x84($sp)
/* 06C4 */ swc1   $f14, 0x54($sp)
.L6C8:
/* 06C8 */ lwc1   $f4, 0x84($sp)
.L6CC:
/* 06CC */ lwc1   $f6, 0x80($sp)
/* 06D0 */ lui    $at, 0x3F80
/* 06D4 */ mtc1   $at, $f16
/* 06D8 */ add.s  $f8, $f4, $f6
/* 06DC */ lui    $at, 0x3F00
/* 06E0 */ mtc1   $at, $f10
/* 06E4 */ lwc1   $f4, 0x88($sp)
/* 06E8 */ mtc1   $zero, $f6
/* 06EC */ mul.s  $f12, $f8, $f10
/* 06F0 */ lwc1   $f8, 0x80($sp)
/* 06F4 */ sub.s  $f2, $f4, $f12
/* 06F8 */ sub.s  $f0, $f12, $f8
/* 06FC */ c.lt.s $f2, $f6
/* 0700 */ nop
/* 0704 */ bc1fl  .L714
/* 0708 */ sub.s  $f2, $f0, $f2
/* 070C */ neg.s  $f2, $f2
/* 0710 */ sub.s  $f2, $f0, $f2
.L714:
/* 0714 */ div.s  $f2, $f2, $f0
/* 0718 */ c.lt.s $f16, $f2
/* 071C */ nop
/* 0720 */ bc1fl  .L734
/* 0724 */ c.lt.s $f2, $f14
/* 0728 */ b      .L744
/* 072C */ swc1   $f16, 0x44($sp)
/* 0730 */ c.lt.s $f2, $f14
.L734:
/* 0734 */ swc1   $f2, 0x44($sp)
/* 0738 */ bc1f   .L744
/* 073C */ nop
/* 0740 */ swc1   $f14, 0x44($sp)
.L744:
/* 0744 */ lw     $t9, GOT_func_80060B20($gp)
/* 0748 */ lw     $a0, GOT_ro($gp)
/* 074C */ addiu  $a2, $sp, 0x44
/* 0750 */ jalr   $t9
/* 0754 */ addiu  $a0, $a0, %lo(ro_0)
/* 0758 */ lwc1   $f0, 0x54($sp)
/* 075C */ lwc1   $f2, 0x44($sp)
/* 0760 */ lui    $at, 0x437F
/* 0764 */ mtc1   $at, $f4
/* 0768 */ mul.s  $f10, $f0, $f2
/* 076C */ lw     $gp, 0x20($sp)
/* 0770 */ mul.s  $f6, $f10, $f4
/* 0774 */ trunc.w.s $f8, $f6
/* 0778 */ mfc1   $v0, $f8
/* 077C */ nop
/* 0780 */ sll    $t2, $v0, 16
/* 0784 */ sra    $v0, $t2, 16
.L788:
/* 0788 */ lw     $ra, 0x24($sp)
/* 078C */ addiu  $sp, $sp, 0x78
/* 0790 */ jr     $ra
/* 0794 */ nop
/* 0798 */ nop
/* 079C */ nop

dll_rodata
ro_0:
    .asciz "dpos=%f dt=%f\n"
    .balign 4
