# DLL 405 (id 0x80C4): CF_Lamp (objects: CF_Lamp)
# text 0x660, rodata 0x0, data 0x0, bss 0x0
.include "dll.inc"

dll_header 7, 1, 0
dll_ctor   CF_Lamp_ctor
dll_dtor   CF_Lamp_dtor
dll_export CF_Lamp_setup  # 0
dll_export CF_Lamp_control  # 1
dll_export CF_Lamp_update  # 2
dll_export CF_Lamp_print  # 3
dll_export CF_Lamp_free  # 4
dll_export CF_Lamp_getModelFlags  # 5
dll_export CF_Lamp_getStateSize  # 6
dll_header_end

dll_got
got_import gDLL_animseq, 0x10
got_import camGetView, 0x14
got_import mathRnd, 0x18
got_import sqrtf, 0x1C
got_import objFindNearestInGroup, 0x20
got_import envLightFxStart, 0x24
got_import gDLL_partfx, 0x28
got_import D_80092A70, 0x2C
got_import D_80092A74, 0x30
got_import camProject, 0x34
got_import camToScreen, 0x38
got_import viReadDepth, 0x3C
got_import camGetDirectionFrom, 0x40
got_import viIsOnScreen, 0x44
got_import objDrawModel, 0x48
got_import gDLL_expgfx, 0x4C
got_import objDelete, 0x50
dll_gp_relocs
    .word CF_Lamp_setup
    .word CF_Lamp_control
    .word CF_Lamp_seqCallback
    .word CF_Lamp_print
    .word CF_Lamp_free
dll_data_relocs
dll_got_end

dll_text

glabel CF_Lamp_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel CF_Lamp_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel CF_Lamp_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ sw     $a1, 0x4($sp)
/* 0028 */ sw     $a2, 0x8($sp)
/* 002C */ lw     $v0, 0xB8($a0)
/* 0030 */ sh     $zero, 0x0($a0)
/* 0034 */ sh     $zero, 0x2($a0)
/* 0038 */ sh     $zero, 0x4($a0)
/* 003C */ sw     $zero, 0xDC($a0)
/* 0040 */ sw     $zero, 0xE0($a0)
/* 0044 */ lui    $at, 0x4416
/* 0048 */ mtc1   $at, $f4
/* 004C */ lui    $at, 0x3F00
/* 0050 */ mtc1   $at, $f6
/* 0054 */ lw     $t7, GOT_text($gp)
/* 0058 */ addiu  $t6, $zero, 0x1
/* 005C */ sh     $zero, 0x2E($v0)
/* 0060 */ sh     $zero, 0x30($v0)
/* 0064 */ sb     $t6, 0x33($v0)
/* 0068 */ sw     $zero, 0x4($v0)
/* 006C */ swc1   $f4, 0x24($v0)
/* 0070 */ swc1   $f6, 0x1C($v0)
/* 0074 */ addiu  $t7, $t7, %lo(CF_Lamp_seqCallback)
/* 0078 */ sw     $t7, 0xBC($a0)
/* 007C */ jr     $ra
/* 0080 */ nop

# export 1
glabel CF_Lamp_control
/* 0084 */ lui    $gp, 0x0
/* 0088 */ ori    $gp, $gp, 0x0
/* 008C */ nop
/* 0090 */ addiu  $sp, $sp, -0x20
/* 0094 */ sw     $ra, 0x1C($sp)
/* 0098 */ sw     $gp, 0x18($sp)
/* 009C */ or     $a1, $a0, $zero
/* 00A0 */ lw     $t6, 0xE0($a1)
/* 00A4 */ bnel   $t6, $zero, .LE4
/* 00A8 */ lw     $ra, 0x1C($sp)
/* 00AC */ lw     $t7, GOT_gDLL_animseq($gp)
/* 00B0 */ sw     $a1, 0x20($sp)
/* 00B4 */ or     $a0, $zero, $zero
/* 00B8 */ lw     $t7, 0x0($t7)
/* 00BC */ addiu  $a2, $zero, -0x1
/* 00C0 */ lw     $t8, 0x0($t7)
/* 00C4 */ lw     $t9, 0x48($t8)  # gDLL_animseq[17]
/* 00C8 */ jalr   $t9
/* 00CC */ nop
/* 00D0 */ lw     $a1, 0x20($sp)
/* 00D4 */ lw     $gp, 0x18($sp)
/* 00D8 */ addiu  $t0, $zero, 0x1
/* 00DC */ sw     $t0, 0xE0($a1)
/* 00E0 */ lw     $ra, 0x1C($sp)
.LE4:
/* 00E4 */ addiu  $sp, $sp, 0x20
/* 00E8 */ jr     $ra
/* 00EC */ nop

# export 2
glabel CF_Lamp_update
/* 00F0 */ sw     $a0, 0x0($sp)
/* 00F4 */ jr     $ra
/* 00F8 */ nop

# Flicker, light on and off by the distance of group 0x38 objects, particles if visible by the depth buffer.
glabel CF_Lamp_seqCallback
/* 00FC */ lui    $gp, 0x0
/* 0100 */ ori    $gp, $gp, 0x0
/* 0104 */ nop
/* 0108 */ addiu  $sp, $sp, -0x80
/* 010C */ sw     $s0, 0x1C($sp)
/* 0110 */ mtc1   $zero, $f0
/* 0114 */ or     $s0, $a0, $zero
/* 0118 */ sw     $ra, 0x24($sp)
/* 011C */ sw     $gp, 0x20($sp)
/* 0120 */ sw     $a1, 0x84($sp)
/* 0124 */ sw     $a2, 0x88($sp)
/* 0128 */ sw     $a3, 0x8C($sp)
/* 012C */ lw     $t9, GOT_camGetView($gp)
/* 0130 */ swc1   $f0, 0x7C($sp)
/* 0134 */ swc1   $f0, 0x78($sp)
/* 0138 */ swc1   $f0, 0x74($sp)
/* 013C */ swc1   $f0, 0x70($sp)
/* 0140 */ lw     $t6, 0xB8($s0)
/* 0144 */ jalr   $t9
/* 0148 */ sw     $t6, 0x5C($sp)
/* 014C */ lw     $gp, 0x20($sp)
/* 0150 */ lw     $t7, 0x4C($s0)
/* 0154 */ sw     $v0, 0x58($sp)
/* 0158 */ lw     $t9, GOT_mathRnd($gp)
/* 015C */ or     $a0, $zero, $zero
/* 0160 */ addiu  $a1, $zero, 0x1
/* 0164 */ jalr   $t9
/* 0168 */ sw     $t7, 0x54($sp)
/* 016C */ lw     $gp, 0x20($sp)
/* 0170 */ beqz   $v0, .L188
/* 0174 */ lw     $v1, 0x58($sp)
/* 0178 */ lw     $v0, 0x88($sp)
/* 017C */ addiu  $t8, $zero, 0x4
/* 0180 */ b      .L194
/* 0184 */ sb     $t8, 0x9D($v0)
.L188:
/* 0188 */ lw     $v0, 0x88($sp)
/* 018C */ addiu  $t9, $zero, 0x8
/* 0190 */ sb     $t9, 0x9D($v0)
.L194:
/* 0194 */ addiu  $t1, $zero, -0x1
/* 0198 */ sh     $t1, 0x7A($v0)
/* 019C */ lh     $t2, 0x7A($v0)
/* 01A0 */ sb     $zero, 0x62($v0)
/* 01A4 */ andi   $t3, $t2, 0xFFDF
/* 01A8 */ sh     $t3, 0x7A($v0)
/* 01AC */ lw     $t4, 0x54($sp)
/* 01B0 */ lh     $t5, 0x1A($t4)
/* 01B4 */ mtc1   $t5, $f4
/* 01B8 */ nop
/* 01BC */ cvt.s.w $f6, $f4
/* 01C0 */ swc1   $f6, 0x70($sp)
/* 01C4 */ lwc1   $f10, 0x18($s0)
/* 01C8 */ lwc1   $f8, 0xC($v1)
/* 01CC */ lwc1   $f18, 0x20($s0)
/* 01D0 */ lwc1   $f16, 0x14($v1)
/* 01D4 */ sub.s  $f0, $f8, $f10
/* 01D8 */ lwc1   $f6, 0x1C($s0)
/* 01DC */ lwc1   $f4, 0x10($v1)
/* 01E0 */ sub.s  $f2, $f16, $f18
/* 01E4 */ mul.s  $f8, $f0, $f0
/* 01E8 */ sub.s  $f12, $f4, $f6
/* 01EC */ mul.s  $f10, $f2, $f2
/* 01F0 */ mtc1   $zero, $f4
/* 01F4 */ mul.s  $f18, $f12, $f12
/* 01F8 */ add.s  $f16, $f8, $f10
/* 01FC */ add.s  $f14, $f16, $f18
/* 0200 */ c.eq.s $f4, $f14
/* 0204 */ swc1   $f14, 0x60($sp)
/* 0208 */ bc1t   .L228
/* 020C */ nop
/* 0210 */ lw     $t9, GOT_sqrtf($gp)
/* 0214 */ mov.s  $f12, $f14
/* 0218 */ jalr   $t9
/* 021C */ nop
/* 0220 */ lw     $gp, 0x20($sp)
/* 0224 */ swc1   $f0, 0x60($sp)
.L228:
/* 0228 */ lw     $t9, GOT_objFindNearestInGroup($gp)
/* 022C */ addiu  $a0, $zero, 0x38
/* 0230 */ or     $a1, $s0, $zero
/* 0234 */ jalr   $t9
/* 0238 */ addiu  $a2, $sp, 0x70
/* 023C */ lw     $t6, 0x54($sp)
/* 0240 */ lwc1   $f8, 0x70($sp)
/* 0244 */ lw     $gp, 0x20($sp)
/* 0248 */ lh     $t7, 0x1A($t6)
/* 024C */ mtc1   $t7, $f6
/* 0250 */ nop
/* 0254 */ cvt.s.w $f0, $f6
/* 0258 */ c.lt.s $f8, $f0
/* 025C */ nop
/* 0260 */ bc1fl  .L2AC
/* 0264 */ lwc1   $f10, 0x70($sp)
/* 0268 */ lw     $v0, 0x5C($sp)
/* 026C */ addiu  $at, $zero, 0x1
/* 0270 */ or     $a0, $s0, $zero
/* 0274 */ lbu    $t8, 0x33($v0)
/* 0278 */ or     $a1, $s0, $zero
/* 027C */ addiu  $a2, $zero, 0x5C
/* 0280 */ bnel   $t8, $at, .L2AC
/* 0284 */ lwc1   $f10, 0x70($sp)
/* 0288 */ sb     $zero, 0x33($v0)
/* 028C */ lw     $t9, GOT_envLightFxStart($gp)
/* 0290 */ sw     $zero, 0x14($sp)
/* 0294 */ sw     $zero, 0x10($sp)
/* 0298 */ jalr   $t9
/* 029C */ or     $a3, $zero, $zero
/* 02A0 */ b      .L2F4
/* 02A4 */ lw     $gp, 0x20($sp)
/* 02A8 */ lwc1   $f10, 0x70($sp)
.L2AC:
/* 02AC */ lw     $v0, 0x5C($sp)
/* 02B0 */ c.lt.s $f0, $f10
/* 02B4 */ nop
/* 02B8 */ bc1fl  .L2F8
/* 02BC */ lbu    $t1, 0x36($s0)
/* 02C0 */ lbu    $t9, 0x33($v0)
/* 02C4 */ addiu  $t0, $zero, 0x1
/* 02C8 */ or     $a0, $s0, $zero
/* 02CC */ bnez   $t9, .L2F4
/* 02D0 */ or     $a1, $s0, $zero
/* 02D4 */ sb     $t0, 0x33($v0)
/* 02D8 */ lw     $t9, GOT_envLightFxStart($gp)
/* 02DC */ sw     $zero, 0x14($sp)
/* 02E0 */ sw     $zero, 0x10($sp)
/* 02E4 */ addiu  $a2, $zero, 0x5D
/* 02E8 */ jalr   $t9
/* 02EC */ or     $a3, $zero, $zero
/* 02F0 */ lw     $gp, 0x20($sp)
.L2F4:
/* 02F4 */ lbu    $t1, 0x36($s0)
.L2F8:
/* 02F8 */ lwc1   $f16, 0x60($sp)
/* 02FC */ slti   $at, $t1, 0x81
/* 0300 */ bnez   $at, .L35C
/* 0304 */ lui    $at, 0x43C8
/* 0308 */ mtc1   $at, $f18
/* 030C */ nop
/* 0310 */ c.lt.s $f16, $f18
/* 0314 */ nop
/* 0318 */ bc1f   .L35C
/* 031C */ nop
/* 0320 */ lw     $t3, GOT_gDLL_partfx($gp)
/* 0324 */ addiu  $t2, $zero, -0x1
/* 0328 */ sw     $t2, 0x10($sp)
/* 032C */ lw     $t3, 0x0($t3)
/* 0330 */ sw     $zero, 0x14($sp)
/* 0334 */ lui    $a3, 0x1
/* 0338 */ lw     $t4, 0x0($t3)
/* 033C */ ori    $a3, $a3, 0x2
/* 0340 */ or     $a0, $s0, $zero
/* 0344 */ lw     $t9, 0x8($t4)  # gDLL_partfx[1]
/* 0348 */ addiu  $a1, $zero, 0x8C
/* 034C */ or     $a2, $zero, $zero
/* 0350 */ jalr   $t9
/* 0354 */ nop
/* 0358 */ lw     $gp, 0x20($sp)
.L35C:
/* 035C */ lw     $at, GOT_D_80092A70($gp)
/* 0360 */ lwc1   $f8, 0x20($s0)
/* 0364 */ lwc1   $f4, 0x18($s0)
/* 0368 */ lwc1   $f6, 0x0($at)
/* 036C */ lw     $at, GOT_D_80092A74($gp)
/* 0370 */ lwc1   $f14, 0x1C($s0)
/* 0374 */ sub.s  $f12, $f4, $f6
/* 0378 */ lwc1   $f10, 0x0($at)
/* 037C */ lw     $t9, GOT_camProject($gp)
/* 0380 */ addiu  $t5, $sp, 0x40
/* 0384 */ sub.s  $f0, $f8, $f10
/* 0388 */ addiu  $t6, $sp, 0x3C
/* 038C */ sw     $t6, 0x14($sp)
/* 0390 */ sw     $t5, 0x10($sp)
/* 0394 */ mfc1   $a2, $f0
/* 0398 */ swc1   $f0, 0x48($sp)
/* 039C */ swc1   $f12, 0x50($sp)
/* 03A0 */ addiu  $a3, $sp, 0x44
/* 03A4 */ jalr   $t9
/* 03A8 */ swc1   $f14, 0x4C($sp)
/* 03AC */ lw     $gp, 0x20($sp)
/* 03B0 */ addiu  $t7, $sp, 0x34
/* 03B4 */ sw     $t7, 0x10($sp)
/* 03B8 */ lw     $t9, GOT_camToScreen($gp)
/* 03BC */ lwc1   $f12, 0x44($sp)
/* 03C0 */ lwc1   $f14, 0x40($sp)
/* 03C4 */ lw     $a2, 0x3C($sp)
/* 03C8 */ addiu  $a3, $sp, 0x38
/* 03CC */ jalr   $t9
/* 03D0 */ sw     $zero, 0x14($sp)
/* 03D4 */ lw     $gp, 0x20($sp)
/* 03D8 */ lw     $a0, 0x38($sp)
/* 03DC */ lw     $a1, 0x34($sp)
/* 03E0 */ lw     $t9, GOT_viReadDepth($gp)
/* 03E4 */ or     $a2, $s0, $zero
/* 03E8 */ jalr   $t9
/* 03EC */ nop
/* 03F0 */ lw     $gp, 0x20($sp)
/* 03F4 */ sw     $v0, 0x2C($sp)
/* 03F8 */ lw     $a2, 0x14($s0)
/* 03FC */ lw     $t9, GOT_camGetDirectionFrom($gp)
/* 0400 */ lwc1   $f14, 0x10($s0)
/* 0404 */ lwc1   $f12, 0xC($s0)
/* 0408 */ addiu  $t8, $sp, 0x74
/* 040C */ addiu  $t0, $sp, 0x78
/* 0410 */ sw     $t0, 0x14($sp)
/* 0414 */ sw     $t8, 0x10($sp)
/* 0418 */ jalr   $t9
/* 041C */ addiu  $a3, $sp, 0x7C
/* 0420 */ lui    $at, 0x41A0
/* 0424 */ mtc1   $at, $f0
/* 0428 */ lwc1   $f16, 0x7C($sp)
/* 042C */ lwc1   $f4, 0x74($sp)
/* 0430 */ lwc1   $f8, 0x78($sp)
/* 0434 */ mul.s  $f18, $f16, $f0
/* 0438 */ lwc1   $f2, 0x48($sp)
/* 043C */ lw     $gp, 0x20($sp)
/* 0440 */ mul.s  $f6, $f4, $f0
/* 0444 */ lwc1   $f12, 0x50($sp)
/* 0448 */ lw     $t9, GOT_camProject($gp)
/* 044C */ mul.s  $f10, $f8, $f0
/* 0450 */ lwc1   $f14, 0x4C($sp)
/* 0454 */ addiu  $t1, $sp, 0x40
/* 0458 */ addiu  $t2, $sp, 0x3C
/* 045C */ sw     $t2, 0x14($sp)
/* 0460 */ sw     $t1, 0x10($sp)
/* 0464 */ addiu  $a3, $sp, 0x44
/* 0468 */ add.s  $f2, $f2, $f10
/* 046C */ add.s  $f12, $f12, $f18
/* 0470 */ mfc1   $a2, $f2
/* 0474 */ jalr   $t9
/* 0478 */ add.s  $f14, $f14, $f6
/* 047C */ lw     $gp, 0x20($sp)
/* 0480 */ addiu  $t3, $sp, 0x30
/* 0484 */ sw     $t3, 0x14($sp)
/* 0488 */ lw     $t9, GOT_camToScreen($gp)
/* 048C */ lwc1   $f12, 0x44($sp)
/* 0490 */ lwc1   $f14, 0x40($sp)
/* 0494 */ lw     $a2, 0x3C($sp)
/* 0498 */ or     $a3, $zero, $zero
/* 049C */ jalr   $t9
/* 04A0 */ sw     $zero, 0x10($sp)
/* 04A4 */ lw     $gp, 0x20($sp)
/* 04A8 */ lw     $a0, 0x38($sp)
/* 04AC */ lw     $a1, 0x34($sp)
/* 04B0 */ lw     $t9, GOT_viIsOnScreen($gp)
/* 04B4 */ jalr   $t9
/* 04B8 */ nop
/* 04BC */ beqz   $v0, .L518
/* 04C0 */ lw     $gp, 0x20($sp)
/* 04C4 */ lw     $v0, 0x30($sp)
/* 04C8 */ lw     $t4, 0x2C($sp)
/* 04CC */ blez   $v0, .L518
/* 04D0 */ slt    $at, $v0, $t4
/* 04D4 */ beql   $at, $zero, .L51C
/* 04D8 */ lw     $t7, 0x88($sp)
/* 04DC */ lw     $t5, GOT_gDLL_partfx($gp)
/* 04E0 */ addiu  $t9, $zero, -0x1
/* 04E4 */ sw     $t9, 0x10($sp)
/* 04E8 */ lw     $t5, 0x0($t5)
/* 04EC */ sw     $zero, 0x14($sp)
/* 04F0 */ lui    $a3, 0x1
/* 04F4 */ lw     $t6, 0x0($t5)
/* 04F8 */ ori    $a3, $a3, 0x2
/* 04FC */ or     $a0, $s0, $zero
/* 0500 */ lw     $t9, 0x8($t6)  # gDLL_partfx[1]
/* 0504 */ addiu  $a1, $zero, 0x8D
/* 0508 */ or     $a2, $zero, $zero
/* 050C */ jalr   $t9
/* 0510 */ nop
/* 0514 */ lw     $gp, 0x20($sp)
.L518:
/* 0518 */ lw     $t7, 0x88($sp)
.L51C:
/* 051C */ or     $v0, $zero, $zero
/* 0520 */ sb     $zero, 0x8D($t7)
/* 0524 */ lw     $ra, 0x24($sp)
/* 0528 */ lw     $s0, 0x1C($sp)
/* 052C */ jr     $ra
/* 0530 */ addiu  $sp, $sp, 0x80

# export 3
glabel CF_Lamp_print
/* 0534 */ lui    $gp, 0x0
/* 0538 */ ori    $gp, $gp, 0x0
/* 053C */ nop
/* 0540 */ addiu  $sp, $sp, -0x28
/* 0544 */ sw     $ra, 0x24($sp)
/* 0548 */ sw     $gp, 0x20($sp)
/* 054C */ lb     $t6, 0x3F($sp)
/* 0550 */ lw     $t7, 0x38($sp)
/* 0554 */ lui    $at, 0x3F80
/* 0558 */ beql   $t6, $zero, .L57C
/* 055C */ lw     $ra, 0x24($sp)
/* 0560 */ lw     $t9, GOT_objDrawModel($gp)
/* 0564 */ mtc1   $at, $f18
/* 0568 */ sw     $t7, 0x10($sp)
/* 056C */ jalr   $t9
/* 0570 */ swc1   $f18, 0x14($sp)
/* 0574 */ lw     $gp, 0x20($sp)
/* 0578 */ lw     $ra, 0x24($sp)
.L57C:
/* 057C */ addiu  $sp, $sp, 0x28
/* 0580 */ jr     $ra
/* 0584 */ nop

# export 4
glabel CF_Lamp_free
/* 0588 */ lui    $gp, 0x0
/* 058C */ ori    $gp, $gp, 0x0
/* 0590 */ nop
/* 0594 */ addiu  $sp, $sp, -0x30
/* 0598 */ sw     $ra, 0x24($sp)
/* 059C */ sw     $gp, 0x20($sp)
/* 05A0 */ sw     $a1, 0x34($sp)
/* 05A4 */ lw     $t6, GOT_gDLL_expgfx($gp)
/* 05A8 */ lw     $v0, 0xB8($a0)
/* 05AC */ sw     $a0, 0x30($sp)
/* 05B0 */ lw     $t6, 0x0($t6)
/* 05B4 */ sw     $v0, 0x2C($sp)
/* 05B8 */ lw     $t7, 0x0($t6)
/* 05BC */ lw     $t9, 0x18($t7)  # gDLL_expgfx[5]
/* 05C0 */ jalr   $t9
/* 05C4 */ nop
/* 05C8 */ lw     $v0, 0x2C($sp)
/* 05CC */ lw     $gp, 0x20($sp)
/* 05D0 */ lw     $a0, 0x4($v0)
/* 05D4 */ beql   $a0, $zero, .L5F8
/* 05D8 */ lbu    $t8, 0x33($v0)
/* 05DC */ lw     $t9, GOT_objDelete($gp)
/* 05E0 */ sw     $v0, 0x2C($sp)
/* 05E4 */ jalr   $t9
/* 05E8 */ nop
/* 05EC */ lw     $gp, 0x20($sp)
/* 05F0 */ lw     $v0, 0x2C($sp)
/* 05F4 */ lbu    $t8, 0x33($v0)
.L5F8:
/* 05F8 */ sw     $zero, 0x4($v0)
/* 05FC */ lw     $a0, 0x30($sp)
/* 0600 */ bnez   $t8, .L624
/* 0604 */ addiu  $a2, $zero, 0x5D
/* 0608 */ lw     $t9, GOT_envLightFxStart($gp)
/* 060C */ or     $a1, $a0, $zero
/* 0610 */ or     $a3, $zero, $zero
/* 0614 */ sw     $zero, 0x10($sp)
/* 0618 */ jalr   $t9
/* 061C */ sw     $zero, 0x14($sp)
/* 0620 */ lw     $gp, 0x20($sp)
.L624:
/* 0624 */ lw     $ra, 0x24($sp)
/* 0628 */ addiu  $sp, $sp, 0x30
/* 062C */ jr     $ra
/* 0630 */ nop

# export 5
glabel CF_Lamp_getModelFlags
/* 0634 */ sw     $a0, 0x0($sp)
/* 0638 */ or     $v0, $zero, $zero
/* 063C */ jr     $ra
/* 0640 */ nop

# export 6
glabel CF_Lamp_getStateSize
/* 0644 */ sw     $a0, 0x0($sp)
/* 0648 */ sw     $a1, 0x4($sp)
/* 064C */ addiu  $v0, $zero, 0x40
/* 0650 */ jr     $ra
/* 0654 */ nop
/* 0658 */ nop
/* 065C */ nop
