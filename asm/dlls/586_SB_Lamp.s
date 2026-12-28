# DLL 586 (id 0x8179): SB_Lamp (objects: SB_Lamp)
# text 0x6F0, rodata 0x0, data 0x10, bss 0x0
.include "dll.inc"

dll_header 7, 1, 1
dll_ctor   SB_Lamp_ctor
dll_dtor   SB_Lamp_dtor
dll_export SB_Lamp_setup  # 0
dll_export SB_Lamp_control  # 1
dll_export SB_Lamp_update  # 2
dll_export SB_Lamp_print  # 3
dll_export SB_Lamp_free  # 4
dll_export SB_Lamp_getModelFlags  # 5
dll_export SB_Lamp_getStateSize  # 6
dll_header_end

dll_got
got_import dllLoadActual, 0x10
got_import gDLL_animseq, 0x14
got_import camGetView, 0x18
got_import mathRnd, 0x1C
got_import objGetPlayer, 0x20
got_import objGetHit, 0x24
got_import sqrtf, 0x28
got_import envLightFxStart, 0x2C
got_import gDLL_partfx, 0x30
got_import D_80092A70, 0x34
got_import D_80092A74, 0x38
got_import camProject, 0x3C
got_import camToScreen, 0x40
got_import viReadDepth, 0x44
got_import camGetDirectionFrom, 0x48
got_import viIsOnScreen, 0x4C
got_import objDrawModel, 0x50
got_import gDLL_expgfx, 0x54
got_import objFreeObject, 0x58
got_import dllFree, 0x5C
dll_gp_relocs
    .word SB_Lamp_setup
    .word SB_Lamp_control
    .word SB_Lamp_seqCallback
    .word SB_Lamp_print
    .word SB_Lamp_free
dll_data_relocs
dll_got_end

dll_text

glabel SB_Lamp_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel SB_Lamp_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel SB_Lamp_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x20
/* 0028 */ sw     $ra, 0x1C($sp)
/* 002C */ sw     $gp, 0x18($sp)
/* 0030 */ sw     $a1, 0x24($sp)
/* 0034 */ sw     $a2, 0x28($sp)
/* 0038 */ or     $a3, $a0, $zero
/* 003C */ lw     $v0, 0xB8($a3)
/* 0040 */ sh     $zero, 0x0($a3)
/* 0044 */ sh     $zero, 0x2($a3)
/* 0048 */ sh     $zero, 0x4($a3)
/* 004C */ sw     $zero, 0xDC($a3)
/* 0050 */ sw     $zero, 0xE0($a3)
/* 0054 */ lui    $at, 0x4416
/* 0058 */ mtc1   $at, $f4
/* 005C */ lui    $at, 0x3F00
/* 0060 */ mtc1   $at, $f6
/* 0064 */ lw     $t7, GOT_text($gp)
/* 0068 */ addiu  $t6, $zero, 0x1
/* 006C */ sh     $zero, 0x2E($v0)
/* 0070 */ sh     $zero, 0x30($v0)
/* 0074 */ sb     $t6, 0x33($v0)
/* 0078 */ sw     $zero, 0x4($v0)
/* 007C */ swc1   $f4, 0x24($v0)
/* 0080 */ swc1   $f6, 0x1C($v0)
/* 0084 */ addiu  $t7, $t7, %lo(SB_Lamp_seqCallback)
/* 0088 */ sw     $t7, 0xBC($a3)
/* 008C */ lw     $t9, GOT_dllLoadActual($gp)
/* 0090 */ addiu  $a0, $zero, 0x1003
/* 0094 */ addiu  $a1, $zero, 0x1
/* 0098 */ jalr   $t9
/* 009C */ or     $a2, $zero, $zero
/* 00A0 */ lw     $gp, 0x18($sp)
/* 00A4 */ lw     $ra, 0x1C($sp)
/* 00A8 */ lw     $at, GOT_data($gp)
/* 00AC */ sw     $v0, %lo(data_0)($at)
/* 00B0 */ jr     $ra
/* 00B4 */ addiu  $sp, $sp, 0x20

# export 1
glabel SB_Lamp_control
/* 00B8 */ lui    $gp, 0x0
/* 00BC */ ori    $gp, $gp, 0x0
/* 00C0 */ nop
/* 00C4 */ addiu  $sp, $sp, -0x20
/* 00C8 */ sw     $ra, 0x1C($sp)
/* 00CC */ sw     $gp, 0x18($sp)
/* 00D0 */ or     $a1, $a0, $zero
/* 00D4 */ lw     $t6, 0xE0($a1)
/* 00D8 */ bnel   $t6, $zero, .L118
/* 00DC */ lw     $ra, 0x1C($sp)
/* 00E0 */ lw     $t7, GOT_gDLL_animseq($gp)
/* 00E4 */ sw     $a1, 0x20($sp)
/* 00E8 */ or     $a0, $zero, $zero
/* 00EC */ lw     $t7, 0x0($t7)
/* 00F0 */ addiu  $a2, $zero, -0x1
/* 00F4 */ lw     $t8, 0x0($t7)
/* 00F8 */ lw     $t9, 0x48($t8)  # gDLL_animseq[17]
/* 00FC */ jalr   $t9
/* 0100 */ nop
/* 0104 */ lw     $a1, 0x20($sp)
/* 0108 */ lw     $gp, 0x18($sp)
/* 010C */ addiu  $t0, $zero, 0x1
/* 0110 */ sw     $t0, 0xE0($a1)
/* 0114 */ lw     $ra, 0x1C($sp)
.L118:
/* 0118 */ addiu  $sp, $sp, 0x20
/* 011C */ jr     $ra
/* 0120 */ nop

# export 2
glabel SB_Lamp_update
/* 0124 */ sw     $a0, 0x0($sp)
/* 0128 */ jr     $ra
/* 012C */ nop

# sequence callback; light by the player's distance, glow drawn if the depth buffer shows it is not hidden
glabel SB_Lamp_seqCallback
/* 0130 */ lui    $gp, 0x0
/* 0134 */ ori    $gp, $gp, 0x0
/* 0138 */ nop
/* 013C */ addiu  $sp, $sp, -0xD0
/* 0140 */ sw     $s0, 0x1C($sp)
/* 0144 */ mtc1   $zero, $f0
/* 0148 */ or     $s0, $a0, $zero
/* 014C */ sw     $ra, 0x24($sp)
/* 0150 */ sw     $gp, 0x20($sp)
/* 0154 */ sw     $a1, 0xD4($sp)
/* 0158 */ sw     $a3, 0xDC($sp)
/* 015C */ lw     $t9, GOT_camGetView($gp)
/* 0160 */ swc1   $f0, 0xC8($sp)
/* 0164 */ swc1   $f0, 0xC4($sp)
/* 0168 */ swc1   $f0, 0xC0($sp)
/* 016C */ lw     $t6, 0xB8($s0)
/* 0170 */ sw     $a2, 0xD8($sp)
/* 0174 */ jalr   $t9
/* 0178 */ sw     $t6, 0x94($sp)
/* 017C */ lw     $gp, 0x20($sp)
/* 0180 */ sw     $v0, 0x90($sp)
/* 0184 */ or     $a0, $zero, $zero
/* 0188 */ lw     $t9, GOT_mathRnd($gp)
/* 018C */ addiu  $a1, $zero, 0x1
/* 0190 */ jalr   $t9
/* 0194 */ nop
/* 0198 */ lw     $gp, 0x20($sp)
/* 019C */ beqz   $v0, .L1B0
/* 01A0 */ lw     $a2, 0xD8($sp)
/* 01A4 */ addiu  $t7, $zero, 0x4
/* 01A8 */ b      .L1B8
/* 01AC */ sb     $t7, 0x9D($a2)
.L1B0:
/* 01B0 */ addiu  $t8, $zero, 0x8
/* 01B4 */ sb     $t8, 0x9D($a2)
.L1B8:
/* 01B8 */ addiu  $t9, $zero, -0x1
/* 01BC */ sh     $t9, 0x7A($a2)
/* 01C0 */ lh     $t0, 0x7A($a2)
/* 01C4 */ sb     $zero, 0x62($a2)
/* 01C8 */ andi   $t1, $t0, 0xFFDF
/* 01CC */ sh     $t1, 0x7A($a2)
/* 01D0 */ lw     $t9, GOT_objGetPlayer($gp)
/* 01D4 */ jalr   $t9
/* 01D8 */ nop
/* 01DC */ lw     $gp, 0x20($sp)
/* 01E0 */ bnez   $v0, .L1F0
/* 01E4 */ or     $v1, $v0, $zero
/* 01E8 */ b      .L5D0
/* 01EC */ or     $v0, $zero, $zero
.L1F0:
/* 01F0 */ lw     $t9, GOT_objGetHit($gp)
/* 01F4 */ or     $a0, $s0, $zero
/* 01F8 */ or     $a1, $zero, $zero
/* 01FC */ or     $a2, $zero, $zero
/* 0200 */ or     $a3, $zero, $zero
/* 0204 */ jalr   $t9
/* 0208 */ sw     $v1, 0xCC($sp)
/* 020C */ lw     $v1, 0xCC($sp)
/* 0210 */ lwc1   $f6, 0x18($s0)
/* 0214 */ lw     $gp, 0x20($sp)
/* 0218 */ lwc1   $f4, 0x18($v1)
/* 021C */ sub.s  $f8, $f4, $f6
/* 0220 */ swc1   $f8, 0xC8($sp)
/* 0224 */ lwc1   $f18, 0x20($s0)
/* 0228 */ lwc1   $f10, 0x20($v1)
/* 022C */ sub.s  $f4, $f10, $f18
/* 0230 */ lwc1   $f18, 0xC8($sp)
/* 0234 */ swc1   $f4, 0xC4($sp)
/* 0238 */ lwc1   $f8, 0x1C($s0)
/* 023C */ lwc1   $f6, 0x1C($v1)
/* 0240 */ mul.s  $f4, $f18, $f18
/* 0244 */ sub.s  $f10, $f6, $f8
/* 0248 */ lwc1   $f6, 0xC4($sp)
/* 024C */ mul.s  $f8, $f6, $f6
/* 0250 */ swc1   $f10, 0xC0($sp)
/* 0254 */ lwc1   $f18, 0xC0($sp)
/* 0258 */ mul.s  $f6, $f18, $f18
/* 025C */ add.s  $f10, $f4, $f8
/* 0260 */ mtc1   $zero, $f4
/* 0264 */ add.s  $f0, $f10, $f6
/* 0268 */ c.eq.s $f4, $f0
/* 026C */ swc1   $f0, 0xBC($sp)
/* 0270 */ bc1tl  .L294
/* 0274 */ lw     $v0, 0x90($sp)
/* 0278 */ lw     $t9, GOT_sqrtf($gp)
/* 027C */ lwc1   $f12, 0xBC($sp)
/* 0280 */ jalr   $t9
/* 0284 */ nop
/* 0288 */ lw     $gp, 0x20($sp)
/* 028C */ swc1   $f0, 0xBC($sp)
/* 0290 */ lw     $v0, 0x90($sp)
.L294:
/* 0294 */ lwc1   $f18, 0x18($s0)
/* 0298 */ lwc1   $f6, 0x20($s0)
/* 029C */ lwc1   $f8, 0xC($v0)
/* 02A0 */ lwc1   $f10, 0x14($v0)
/* 02A4 */ lwc1   $f4, 0x10($v0)
/* 02A8 */ sub.s  $f0, $f8, $f18
/* 02AC */ lwc1   $f8, 0x1C($s0)
/* 02B0 */ sub.s  $f2, $f10, $f6
/* 02B4 */ mul.s  $f18, $f0, $f0
/* 02B8 */ sub.s  $f12, $f4, $f8
/* 02BC */ mul.s  $f10, $f2, $f2
/* 02C0 */ mtc1   $zero, $f8
/* 02C4 */ mul.s  $f4, $f12, $f12
/* 02C8 */ add.s  $f6, $f18, $f10
/* 02CC */ add.s  $f14, $f6, $f4
/* 02D0 */ c.eq.s $f8, $f14
/* 02D4 */ mov.s  $f16, $f14
/* 02D8 */ bc1tl  .L2FC
/* 02DC */ lui    $at, 0x4296
/* 02E0 */ lw     $t9, GOT_sqrtf($gp)
/* 02E4 */ mov.s  $f12, $f14
/* 02E8 */ jalr   $t9
/* 02EC */ nop
/* 02F0 */ lw     $gp, 0x20($sp)
/* 02F4 */ mov.s  $f16, $f0
/* 02F8 */ lui    $at, 0x4296
.L2FC:
/* 02FC */ mtc1   $at, $f0
/* 0300 */ lwc1   $f18, 0xBC($sp)
/* 0304 */ c.lt.s $f18, $f0
/* 0308 */ nop
/* 030C */ bc1fl  .L35C
/* 0310 */ lwc1   $f10, 0xBC($sp)
/* 0314 */ lw     $v0, 0x94($sp)
/* 0318 */ addiu  $at, $zero, 0x1
/* 031C */ or     $a0, $s0, $zero
/* 0320 */ lbu    $t2, 0x33($v0)
/* 0324 */ or     $a1, $s0, $zero
/* 0328 */ addiu  $a2, $zero, 0x5C
/* 032C */ bne    $t2, $at, .L358
/* 0330 */ or     $a3, $zero, $zero
/* 0334 */ sb     $zero, 0x33($v0)
/* 0338 */ lw     $t9, GOT_envLightFxStart($gp)
/* 033C */ swc1   $f16, 0x9C($sp)
/* 0340 */ sw     $zero, 0x14($sp)
/* 0344 */ jalr   $t9
/* 0348 */ sw     $zero, 0x10($sp)
/* 034C */ lw     $gp, 0x20($sp)
/* 0350 */ b      .L3AC
/* 0354 */ lwc1   $f16, 0x9C($sp)
.L358:
/* 0358 */ lwc1   $f10, 0xBC($sp)
.L35C:
/* 035C */ lw     $v0, 0x94($sp)
/* 0360 */ c.lt.s $f0, $f10
/* 0364 */ nop
/* 0368 */ bc1fl  .L3B0
/* 036C */ lbu    $t5, 0x36($s0)
/* 0370 */ lbu    $t3, 0x33($v0)
/* 0374 */ addiu  $t4, $zero, 0x1
/* 0378 */ or     $a0, $s0, $zero
/* 037C */ bnez   $t3, .L3AC
/* 0380 */ or     $a1, $s0, $zero
/* 0384 */ sb     $t4, 0x33($v0)
/* 0388 */ lw     $t9, GOT_envLightFxStart($gp)
/* 038C */ swc1   $f16, 0x9C($sp)
/* 0390 */ sw     $zero, 0x14($sp)
/* 0394 */ sw     $zero, 0x10($sp)
/* 0398 */ addiu  $a2, $zero, 0x5D
/* 039C */ jalr   $t9
/* 03A0 */ or     $a3, $zero, $zero
/* 03A4 */ lw     $gp, 0x20($sp)
/* 03A8 */ lwc1   $f16, 0x9C($sp)
.L3AC:
/* 03AC */ lbu    $t5, 0x36($s0)
.L3B0:
/* 03B0 */ slti   $at, $t5, 0x81
/* 03B4 */ bnez   $at, .L410
/* 03B8 */ lui    $at, 0x43C8
/* 03BC */ mtc1   $at, $f6
/* 03C0 */ nop
/* 03C4 */ c.lt.s $f16, $f6
/* 03C8 */ nop
/* 03CC */ bc1f   .L410
/* 03D0 */ nop
/* 03D4 */ lw     $t7, GOT_gDLL_partfx($gp)
/* 03D8 */ addiu  $t6, $zero, -0x1
/* 03DC */ sw     $t6, 0x10($sp)
/* 03E0 */ lw     $t7, 0x0($t7)
/* 03E4 */ sw     $zero, 0x14($sp)
/* 03E8 */ lui    $a3, 0x1
/* 03EC */ lw     $t8, 0x0($t7)
/* 03F0 */ ori    $a3, $a3, 0x2
/* 03F4 */ or     $a0, $s0, $zero
/* 03F8 */ lw     $t9, 0x8($t8)  # gDLL_partfx[1]
/* 03FC */ addiu  $a1, $zero, 0x8C
/* 0400 */ or     $a2, $zero, $zero
/* 0404 */ jalr   $t9
/* 0408 */ nop
/* 040C */ lw     $gp, 0x20($sp)
.L410:
/* 0410 */ lw     $at, GOT_D_80092A70($gp)
/* 0414 */ lwc1   $f18, 0x20($s0)
/* 0418 */ lwc1   $f4, 0x18($s0)
/* 041C */ lwc1   $f8, 0x0($at)
/* 0420 */ lw     $at, GOT_D_80092A74($gp)
/* 0424 */ lwc1   $f14, 0x1C($s0)
/* 0428 */ sub.s  $f12, $f4, $f8
/* 042C */ lwc1   $f10, 0x0($at)
/* 0430 */ lw     $t9, GOT_camProject($gp)
/* 0434 */ addiu  $t0, $sp, 0x44
/* 0438 */ sub.s  $f0, $f18, $f10
/* 043C */ addiu  $t1, $sp, 0x40
/* 0440 */ sw     $t1, 0x14($sp)
/* 0444 */ sw     $t0, 0x10($sp)
/* 0448 */ mfc1   $a2, $f0
/* 044C */ swc1   $f0, 0x4C($sp)
/* 0450 */ swc1   $f12, 0x54($sp)
/* 0454 */ addiu  $a3, $sp, 0x48
/* 0458 */ jalr   $t9
/* 045C */ swc1   $f14, 0x50($sp)
/* 0460 */ lw     $gp, 0x20($sp)
/* 0464 */ addiu  $t2, $sp, 0x38
/* 0468 */ sw     $t2, 0x10($sp)
/* 046C */ lw     $t9, GOT_camToScreen($gp)
/* 0470 */ lwc1   $f12, 0x48($sp)
/* 0474 */ lwc1   $f14, 0x44($sp)
/* 0478 */ lw     $a2, 0x40($sp)
/* 047C */ addiu  $a3, $sp, 0x3C
/* 0480 */ jalr   $t9
/* 0484 */ sw     $zero, 0x14($sp)
/* 0488 */ lw     $gp, 0x20($sp)
/* 048C */ lw     $a0, 0x3C($sp)
/* 0490 */ lw     $a1, 0x38($sp)
/* 0494 */ lw     $t9, GOT_viReadDepth($gp)
/* 0498 */ or     $a2, $s0, $zero
/* 049C */ jalr   $t9
/* 04A0 */ nop
/* 04A4 */ lw     $gp, 0x20($sp)
/* 04A8 */ sw     $v0, 0x30($sp)
/* 04AC */ lw     $a2, 0x14($s0)
/* 04B0 */ lw     $t9, GOT_camGetDirectionFrom($gp)
/* 04B4 */ lwc1   $f14, 0x10($s0)
/* 04B8 */ lwc1   $f12, 0xC($s0)
/* 04BC */ addiu  $t3, $sp, 0xC0
/* 04C0 */ addiu  $t4, $sp, 0xC4
/* 04C4 */ sw     $t4, 0x14($sp)
/* 04C8 */ sw     $t3, 0x10($sp)
/* 04CC */ jalr   $t9
/* 04D0 */ addiu  $a3, $sp, 0xC8
/* 04D4 */ lui    $at, 0x41A0
/* 04D8 */ mtc1   $at, $f0
/* 04DC */ lwc1   $f6, 0xC8($sp)
/* 04E0 */ lwc1   $f8, 0xC0($sp)
/* 04E4 */ lwc1   $f10, 0xC4($sp)
/* 04E8 */ mul.s  $f4, $f6, $f0
/* 04EC */ lwc1   $f2, 0x4C($sp)
/* 04F0 */ lw     $gp, 0x20($sp)
/* 04F4 */ mul.s  $f18, $f8, $f0
/* 04F8 */ lwc1   $f12, 0x54($sp)
/* 04FC */ lw     $t9, GOT_camProject($gp)
/* 0500 */ mul.s  $f6, $f10, $f0
/* 0504 */ lwc1   $f14, 0x50($sp)
/* 0508 */ addiu  $t5, $sp, 0x44
/* 050C */ addiu  $t6, $sp, 0x40
/* 0510 */ sw     $t6, 0x14($sp)
/* 0514 */ sw     $t5, 0x10($sp)
/* 0518 */ addiu  $a3, $sp, 0x48
/* 051C */ add.s  $f2, $f2, $f6
/* 0520 */ add.s  $f12, $f12, $f4
/* 0524 */ mfc1   $a2, $f2
/* 0528 */ jalr   $t9
/* 052C */ add.s  $f14, $f14, $f18
/* 0530 */ lw     $gp, 0x20($sp)
/* 0534 */ addiu  $t7, $sp, 0x34
/* 0538 */ sw     $t7, 0x14($sp)
/* 053C */ lw     $t9, GOT_camToScreen($gp)
/* 0540 */ lwc1   $f12, 0x48($sp)
/* 0544 */ lwc1   $f14, 0x44($sp)
/* 0548 */ lw     $a2, 0x40($sp)
/* 054C */ or     $a3, $zero, $zero
/* 0550 */ jalr   $t9
/* 0554 */ sw     $zero, 0x10($sp)
/* 0558 */ lw     $gp, 0x20($sp)
/* 055C */ lw     $a0, 0x3C($sp)
/* 0560 */ lw     $a1, 0x38($sp)
/* 0564 */ lw     $t9, GOT_viIsOnScreen($gp)
/* 0568 */ jalr   $t9
/* 056C */ nop
/* 0570 */ beqz   $v0, .L5CC
/* 0574 */ lw     $gp, 0x20($sp)
/* 0578 */ lw     $v0, 0x34($sp)
/* 057C */ lw     $t8, 0x30($sp)
/* 0580 */ blez   $v0, .L5CC
/* 0584 */ slt    $at, $v0, $t8
/* 0588 */ beql   $at, $zero, .L5D0
/* 058C */ or     $v0, $zero, $zero
/* 0590 */ lw     $t0, GOT_gDLL_partfx($gp)
/* 0594 */ addiu  $t9, $zero, -0x1
/* 0598 */ sw     $t9, 0x10($sp)
/* 059C */ lw     $t0, 0x0($t0)
/* 05A0 */ sw     $zero, 0x14($sp)
/* 05A4 */ lui    $a3, 0x1
/* 05A8 */ lw     $t1, 0x0($t0)
/* 05AC */ ori    $a3, $a3, 0x2
/* 05B0 */ or     $a0, $s0, $zero
/* 05B4 */ lw     $t9, 0x8($t1)  # gDLL_partfx[1]
/* 05B8 */ addiu  $a1, $zero, 0x8D
/* 05BC */ or     $a2, $zero, $zero
/* 05C0 */ jalr   $t9
/* 05C4 */ nop
/* 05C8 */ lw     $gp, 0x20($sp)
.L5CC:
/* 05CC */ or     $v0, $zero, $zero
.L5D0:
/* 05D0 */ lw     $ra, 0x24($sp)
/* 05D4 */ lw     $s0, 0x1C($sp)
/* 05D8 */ addiu  $sp, $sp, 0xD0
/* 05DC */ jr     $ra
/* 05E0 */ nop

# export 3
glabel SB_Lamp_print
/* 05E4 */ lui    $gp, 0x0
/* 05E8 */ ori    $gp, $gp, 0x0
/* 05EC */ nop
/* 05F0 */ addiu  $sp, $sp, -0x28
/* 05F4 */ sw     $ra, 0x24($sp)
/* 05F8 */ sw     $gp, 0x20($sp)
/* 05FC */ lb     $t6, 0x3F($sp)
/* 0600 */ lw     $t7, 0x38($sp)
/* 0604 */ lui    $at, 0x3F80
/* 0608 */ beql   $t6, $zero, .L62C
/* 060C */ lw     $ra, 0x24($sp)
/* 0610 */ lw     $t9, GOT_objDrawModel($gp)
/* 0614 */ mtc1   $at, $f18
/* 0618 */ sw     $t7, 0x10($sp)
/* 061C */ jalr   $t9
/* 0620 */ swc1   $f18, 0x14($sp)
/* 0624 */ lw     $gp, 0x20($sp)
/* 0628 */ lw     $ra, 0x24($sp)
.L62C:
/* 062C */ addiu  $sp, $sp, 0x28
/* 0630 */ jr     $ra
/* 0634 */ nop

# export 4
glabel SB_Lamp_free
/* 0638 */ lui    $gp, 0x0
/* 063C */ ori    $gp, $gp, 0x0
/* 0640 */ nop
/* 0644 */ addiu  $sp, $sp, -0x28
/* 0648 */ sw     $ra, 0x1C($sp)
/* 064C */ sw     $gp, 0x18($sp)
/* 0650 */ sw     $a1, 0x2C($sp)
/* 0654 */ lw     $t7, GOT_gDLL_expgfx($gp)
/* 0658 */ lw     $t6, 0xB8($a0)
/* 065C */ lw     $t7, 0x0($t7)
/* 0660 */ sw     $t6, 0x24($sp)
/* 0664 */ lw     $t8, 0x0($t7)
/* 0668 */ lw     $t9, 0x18($t8)  # gDLL_expgfx[5]
/* 066C */ jalr   $t9
/* 0670 */ nop
/* 0674 */ lw     $t0, 0x24($sp)
/* 0678 */ lw     $gp, 0x18($sp)
/* 067C */ lw     $a0, 0x4($t0)
/* 0680 */ beql   $a0, $zero, .L69C
/* 0684 */ lw     $t1, 0x24($sp)
/* 0688 */ lw     $t9, GOT_objFreeObject($gp)
/* 068C */ jalr   $t9
/* 0690 */ nop
/* 0694 */ lw     $gp, 0x18($sp)
/* 0698 */ lw     $t1, 0x24($sp)
.L69C:
/* 069C */ lw     $a0, GOT_data($gp)
/* 06A0 */ sw     $zero, 0x4($t1)
/* 06A4 */ lw     $t9, GOT_dllFree($gp)
/* 06A8 */ lw     $a0, %lo(data_0)($a0)
/* 06AC */ jalr   $t9
/* 06B0 */ nop
/* 06B4 */ lw     $gp, 0x18($sp)
/* 06B8 */ lw     $ra, 0x1C($sp)
/* 06BC */ addiu  $sp, $sp, 0x28
/* 06C0 */ jr     $ra
/* 06C4 */ nop

# export 5
glabel SB_Lamp_getModelFlags
/* 06C8 */ sw     $a0, 0x0($sp)
/* 06CC */ or     $v0, $zero, $zero
/* 06D0 */ jr     $ra
/* 06D4 */ nop

# export 6
glabel SB_Lamp_getStateSize
/* 06D8 */ sw     $a0, 0x0($sp)
/* 06DC */ sw     $a1, 0x4($sp)
/* 06E0 */ addiu  $v0, $zero, 0x40
/* 06E4 */ jr     $ra
/* 06E8 */ nop
/* 06EC */ nop

dll_data
data_0:
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
