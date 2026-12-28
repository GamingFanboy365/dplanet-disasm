# DLL 298 (id 0x8059): ZBomb (objects: ZBomb)
# text 0x1080, rodata 0x10, data 0x20, bss 0x0
.include "dll.inc"

dll_header 7, 1, 1
dll_ctor   ZBomb_ctor
dll_dtor   ZBomb_dtor
dll_export ZBomb_setup  # 0
dll_export ZBomb_control  # 1
dll_export ZBomb_update  # 2
dll_export ZBomb_print  # 3
dll_export ZBomb_free  # 4
dll_export ZBomb_getModelFlags  # 5
dll_export ZBomb_getStateSize  # 6
dll_header_end

dll_got
got_import func_800267A4, 0x10
got_import objAddToGroup, 0x14
got_import dllLoad, 0x18
got_import gDLL_newday, 0x1C
got_import objGetPlayer, 0x20
got_import vec3fDistance, 0x24
got_import gDLL_amsfx, 0x28
got_import D_8008C950, 0x2C
got_import mathRnd, 0x30
got_import gDLL_partfx, 0x34
got_import func_80026160, 0x38
got_import objSendMessage, 0x3C
got_import objSetHitCylinder, 0x40
got_import objSetAttack, 0x44
got_import objHitsOn, 0x48
got_import D_8008C958, 0x4C
got_import joyGetPressed, 0x50
got_import vec3fRotate, 0x54
got_import objGetHit, 0x58
got_import vec3fDistanceSquaredXZ, 0x5C
got_import objSetNextColour, 0x60
got_import objDrawModel, 0x64
got_import gDLL_modgfx, 0x68
got_import dllFree, 0x6C
got_import gDLL_camcontrol, 0x70
got_import joyMaskButtons, 0x74
got_import objGetAngleTo, 0x78
dll_gp_relocs
    .word ZBomb_setup
    .word ZBomb_control
    .word ZBomb_print
    .word ZBomb_free
    .word ZBomb_checkPickUp
dll_data_relocs
dll_got_end

dll_text

glabel ZBomb_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel ZBomb_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel ZBomb_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x28
/* 0028 */ sw     $s1, 0x1C($sp)
/* 002C */ sw     $a2, 0x30($sp)
/* 0030 */ or     $a2, $a1, $zero
/* 0034 */ or     $s1, $a0, $zero
/* 0038 */ sw     $ra, 0x24($sp)
/* 003C */ sw     $gp, 0x20($sp)
/* 0040 */ sw     $s0, 0x18($sp)
/* 0044 */ sw     $a1, 0x2C($sp)
/* 0048 */ addiu  $v0, $zero, 0x10
/* 004C */ lw     $t6, 0x54($s1)
/* 0050 */ lw     $s0, 0xB8($s1)
/* 0054 */ sh     $zero, 0x0($s1)
/* 0058 */ sw     $v0, 0x44($t6)
/* 005C */ lw     $t7, 0x54($s1)
/* 0060 */ or     $a0, $s1, $zero
/* 0064 */ sw     $v0, 0x40($t7)
/* 0068 */ lw     $t9, GOT_func_800267A4($gp)
/* 006C */ sw     $a2, 0x2C($sp)
/* 0070 */ jalr   $t9
/* 0074 */ nop
/* 0078 */ lw     $gp, 0x20($sp)
/* 007C */ or     $a0, $s1, $zero
/* 0080 */ addiu  $a1, $zero, 0x12
/* 0084 */ lw     $t9, GOT_objAddToGroup($gp)
/* 0088 */ jalr   $t9
/* 008C */ nop
/* 0090 */ lw     $a2, 0x2C($sp)
/* 0094 */ lw     $gp, 0x20($sp)
/* 0098 */ sh     $zero, 0x14($s0)
/* 009C */ sb     $zero, 0x27($s0)
/* 00A0 */ lh     $v0, 0x1C($a2)
/* 00A4 */ lui    $at, 0x3
/* 00A8 */ ori    $at, $at, 0x4BC0
/* 00AC */ bnez   $v0, .LBC
/* 00B0 */ nop
/* 00B4 */ b      .LCC
/* 00B8 */ sw     $zero, 0x4($s0)
.LBC:
/* 00BC */ multu  $v0, $at
/* 00C0 */ mflo   $t8
/* 00C4 */ sw     $t8, 0x4($s0)
/* 00C8 */ nop
.LCC:
/* 00CC */ sw     $zero, 0x0($s0)
/* 00D0 */ sb     $zero, 0x29($s0)
/* 00D4 */ lw     $t9, GOT_dllLoad($gp)
/* 00D8 */ sw     $a2, 0x2C($sp)
/* 00DC */ addiu  $a0, $zero, 0x1003
/* 00E0 */ jalr   $t9
/* 00E4 */ addiu  $a1, $zero, 0x1
/* 00E8 */ lw     $gp, 0x20($sp)
/* 00EC */ lw     $a2, 0x2C($sp)
/* 00F0 */ addiu  $t9, $zero, 0x64
/* 00F4 */ lw     $at, GOT_data($gp)
/* 00F8 */ addiu  $t0, $zero, 0x190
/* 00FC */ addiu  $t6, $zero, 0x1E
/* 0100 */ sw     $v0, %lo(data_0)($at)
/* 0104 */ sw     $zero, 0x8($s0)
/* 0108 */ sh     $t9, 0x1A($s0)
/* 010C */ sh     $t0, 0x1C($s0)
/* 0110 */ lb     $t1, 0x18($a2)
/* 0114 */ addiu  $t7, $zero, 0x320
/* 0118 */ addiu  $t8, $zero, 0xFF
/* 011C */ sll    $t2, $t1, 8
/* 0120 */ sh     $t2, 0x0($s1)
/* 0124 */ lh     $t3, 0x1E($a2)
/* 0128 */ lui    $at, 0x4248
/* 012C */ sh     $t3, 0x18($s0)
/* 0130 */ lh     $t4, 0x20($a2)
/* 0134 */ sh     $t4, 0x16($s0)
/* 0138 */ lh     $t5, 0x16($s0)
/* 013C */ bnel   $t5, $zero, .L14C
/* 0140 */ sh     $t7, 0x1E($s0)
/* 0144 */ sh     $t6, 0x16($s0)
/* 0148 */ sh     $t7, 0x1E($s0)
.L14C:
/* 014C */ sh     $zero, 0x22($s0)
/* 0150 */ sb     $t8, 0x2A($s0)
/* 0154 */ sb     $zero, 0x2B($s0)
/* 0158 */ lb     $v0, 0x19($a2)
/* 015C */ beql   $v0, $zero, .L184
/* 0160 */ mtc1   $at, $f16
/* 0164 */ mtc1   $v0, $f4
/* 0168 */ lui    $at, 0x4120
/* 016C */ mtc1   $at, $f8
/* 0170 */ cvt.s.w $f6, $f4
/* 0174 */ mul.s  $f10, $f6, $f8
/* 0178 */ b      .L18C
/* 017C */ swc1   $f10, 0xC($s0)
/* 0180 */ mtc1   $at, $f16
.L184:
/* 0184 */ nop
/* 0188 */ swc1   $f16, 0xC($s0)
.L18C:
/* 018C */ lw     $v0, 0x64($s1)
/* 0190 */ sw     $zero, 0xDC($s1)
/* 0194 */ beql   $v0, $zero, .L1BC
/* 0198 */ lw     $ra, 0x24($sp)
/* 019C */ lw     $t9, 0x30($v0)
/* 01A0 */ ori    $t0, $t9, 0x8000
/* 01A4 */ sw     $t0, 0x30($v0)
/* 01A8 */ lw     $v0, 0x64($s1)
/* 01AC */ lwc1   $f0, 0x0($v0)
/* 01B0 */ add.s  $f18, $f0, $f0
/* 01B4 */ swc1   $f18, 0x2C($v0)
/* 01B8 */ lw     $ra, 0x24($sp)
.L1BC:
/* 01BC */ lw     $s0, 0x18($sp)
/* 01C0 */ lw     $s1, 0x1C($sp)
/* 01C4 */ jr     $ra
/* 01C8 */ addiu  $sp, $sp, 0x28

# export 1
glabel ZBomb_control
/* 01CC */ lui    $gp, 0x0
/* 01D0 */ ori    $gp, $gp, 0x0
/* 01D4 */ nop
/* 01D8 */ addiu  $sp, $sp, -0x80
/* 01DC */ sw     $s0, 0x28($sp)
/* 01E0 */ or     $s0, $a0, $zero
/* 01E4 */ sw     $ra, 0x34($sp)
/* 01E8 */ sw     $gp, 0x30($sp)
/* 01EC */ sw     $s1, 0x2C($sp)
/* 01F0 */ lw     $t7, GOT_gDLL_newday($gp)
/* 01F4 */ lui    $at, 0x3F80
/* 01F8 */ lw     $t6, 0x4C($s0)
/* 01FC */ mtc1   $at, $f4
/* 0200 */ lw     $t7, 0x0($t7)
/* 0204 */ sw     $t6, 0x78($sp)
/* 0208 */ swc1   $f4, 0x48($sp)
/* 020C */ lw     $t8, 0x0($t7)
/* 0210 */ addiu  $a0, $sp, 0x48
/* 0214 */ lw     $t9, 0x18($t8)  # gDLL_newday[5]
/* 0218 */ jalr   $t9
/* 021C */ nop
/* 0220 */ lw     $gp, 0x30($sp)
/* 0224 */ lw     $s1, 0xB8($s0)
/* 0228 */ lw     $t9, GOT_objGetPlayer($gp)
/* 022C */ jalr   $t9
/* 0230 */ nop
/* 0234 */ lw     $gp, 0x30($sp)
/* 0238 */ sw     $v0, 0x7C($sp)
/* 023C */ lw     $t0, 0xB8($v0)
/* 0240 */ lw     $t9, GOT_vec3fDistance($gp)
/* 0244 */ addiu  $a1, $s0, 0x18
/* 0248 */ sw     $a1, 0x44($sp)
/* 024C */ addiu  $a0, $v0, 0x18
/* 0250 */ jalr   $t9
/* 0254 */ sw     $t0, 0x4C($sp)
/* 0258 */ swc1   $f0, 0x50($sp)
/* 025C */ lh     $t1, 0x1E($s1)
/* 0260 */ lw     $gp, 0x30($sp)
/* 0264 */ addiu  $t2, $zero, 0x1
/* 0268 */ bgtz   $t1, .L2AC
/* 026C */ or     $a0, $s0, $zero
/* 0270 */ sh     $t2, 0x14($s1)
/* 0274 */ sb     $zero, 0x27($s1)
/* 0278 */ lbu    $t3, 0xAF($s0)
/* 027C */ lw     $t9, GOT_text($gp)
/* 0280 */ or     $a2, $s1, $zero
/* 0284 */ ori    $t4, $t3, 0x8
/* 0288 */ sb     $t4, 0xAF($s0)
/* 028C */ addiu  $t9, $t9, %lo(ZBomb_returnOne)
/* 0290 */ jalr   $t9
/* 0294 */ lw     $a1, 0x7C($sp)
/* 0298 */ mtc1   $zero, $f6
/* 029C */ mtc1   $zero, $f8
/* 02A0 */ lw     $gp, 0x30($sp)
/* 02A4 */ swc1   $f6, 0x24($s0)
/* 02A8 */ swc1   $f8, 0x2C($s0)
.L2AC:
/* 02AC */ lh     $v1, 0x22($s1)
/* 02B0 */ beql   $v1, $zero, .L4CC
/* 02B4 */ lw     $v0, 0x0($s1)
/* 02B8 */ lw     $t5, 0x8($s1)
/* 02BC */ bnez   $t5, .L300
/* 02C0 */ nop
/* 02C4 */ lw     $t6, GOT_gDLL_amsfx($gp)
/* 02C8 */ sw     $zero, 0x10($sp)
/* 02CC */ sw     $zero, 0x14($sp)
/* 02D0 */ lw     $t6, 0x0($t6)
/* 02D4 */ sw     $zero, 0x18($sp)
/* 02D8 */ or     $a0, $s0, $zero
/* 02DC */ lw     $t7, 0x0($t6)
/* 02E0 */ addiu  $a1, $zero, 0x6C5
/* 02E4 */ addiu  $a2, $zero, 0x39
/* 02E8 */ lw     $t9, 0xC($t7)  # gDLL_amsfx[2]
/* 02EC */ addiu  $a3, $s1, 0x8
/* 02F0 */ jalr   $t9
/* 02F4 */ nop
/* 02F8 */ lw     $gp, 0x30($sp)
/* 02FC */ lh     $v1, 0x22($s1)
.L300:
/* 0300 */ lw     $t8, GOT_D_8008C950($gp)
/* 0304 */ or     $a0, $zero, $zero
/* 0308 */ addiu  $a1, $zero, 0x2
/* 030C */ lbu    $t8, 0x0($t8)
/* 0310 */ subu   $t0, $v1, $t8
/* 0314 */ sh     $t0, 0x22($s1)
/* 0318 */ lw     $t9, GOT_mathRnd($gp)
/* 031C */ jalr   $t9
/* 0320 */ nop
/* 0324 */ addiu  $at, $zero, 0x2
/* 0328 */ bne    $v0, $at, .L368
/* 032C */ lw     $gp, 0x30($sp)
/* 0330 */ lw     $t2, GOT_gDLL_partfx($gp)
/* 0334 */ addiu  $t1, $zero, -0x1
/* 0338 */ sw     $t1, 0x10($sp)
/* 033C */ lw     $t2, 0x0($t2)
/* 0340 */ sw     $zero, 0x14($sp)
/* 0344 */ or     $a0, $s0, $zero
/* 0348 */ lw     $t3, 0x0($t2)
/* 034C */ addiu  $a1, $zero, 0x51C
/* 0350 */ or     $a2, $zero, $zero
/* 0354 */ lw     $t9, 0x8($t3)  # gDLL_partfx[1]
/* 0358 */ addiu  $a3, $zero, 0x1
/* 035C */ jalr   $t9
/* 0360 */ nop
/* 0364 */ lw     $gp, 0x30($sp)
.L368:
/* 0368 */ lh     $t4, 0x22($s1)
/* 036C */ bgtzl  $t4, .L4CC
/* 0370 */ lw     $v0, 0x0($s1)
/* 0374 */ lw     $t6, GOT_data($gp)
/* 0378 */ addiu  $t5, $zero, -0x1
/* 037C */ sw     $t5, 0x10($sp)
/* 0380 */ lw     $t6, %lo(data_0)($t6)
/* 0384 */ sw     $zero, 0x14($sp)
/* 0388 */ or     $a0, $s0, $zero
/* 038C */ lw     $t7, 0x0($t6)
/* 0390 */ addiu  $a1, $zero, 0xF
/* 0394 */ or     $a2, $zero, $zero
/* 0398 */ lw     $t9, 0x4($t7)
/* 039C */ addiu  $a3, $zero, 0x2
/* 03A0 */ jalr   $t9
/* 03A4 */ nop
/* 03A8 */ lw     $gp, 0x30($sp)
/* 03AC */ sw     $zero, 0x10($sp)
/* 03B0 */ sw     $zero, 0x14($sp)
/* 03B4 */ lw     $t8, GOT_gDLL_amsfx($gp)
/* 03B8 */ sw     $zero, 0x18($sp)
/* 03BC */ or     $a0, $s0, $zero
/* 03C0 */ lw     $t8, 0x0($t8)
/* 03C4 */ addiu  $a1, $zero, 0x6C6
/* 03C8 */ addiu  $a2, $zero, 0x7F
/* 03CC */ lw     $t0, 0x0($t8)
/* 03D0 */ or     $a3, $zero, $zero
/* 03D4 */ lw     $t9, 0xC($t0)  # gDLL_amsfx[2]
/* 03D8 */ jalr   $t9
/* 03DC */ nop
/* 03E0 */ mtc1   $zero, $f0
/* 03E4 */ lw     $gp, 0x30($sp)
/* 03E8 */ addiu  $t1, $zero, 0x32
/* 03EC */ swc1   $f0, 0x24($s0)
/* 03F0 */ swc1   $f0, 0x2C($s0)
/* 03F4 */ addiu  $t2, $zero, 0x320
/* 03F8 */ sh     $t1, 0x14($s1)
/* 03FC */ sh     $t2, 0x1E($s1)
/* 0400 */ sb     $zero, 0x27($s1)
/* 0404 */ sb     $zero, 0x25($s1)
/* 0408 */ addiu  $t3, $zero, 0x2
/* 040C */ sw     $zero, 0xE0($s0)
/* 0410 */ sw     $t3, 0xDC($s0)
/* 0414 */ lw     $t9, GOT_func_80026160($gp)
/* 0418 */ or     $a0, $s0, $zero
/* 041C */ jalr   $t9
/* 0420 */ nop
/* 0424 */ lw     $gp, 0x30($sp)
/* 0428 */ sh     $zero, 0x22($s1)
/* 042C */ lwc1   $f10, 0x50($sp)
/* 0430 */ lwc1   $f0, 0xC($s1)
/* 0434 */ lw     $a0, 0x7C($sp)
/* 0438 */ lui    $a1, 0x6
/* 043C */ c.lt.s $f10, $f0
/* 0440 */ nop
/* 0444 */ bc1fl  .L46C
/* 0448 */ trunc.w.s $f16, $f0
/* 044C */ lw     $t9, GOT_objSendMessage($gp)
/* 0450 */ ori    $a1, $a1, 0x4
/* 0454 */ or     $a2, $s0, $zero
/* 0458 */ jalr   $t9
/* 045C */ or     $a3, $zero, $zero
/* 0460 */ lw     $gp, 0x30($sp)
/* 0464 */ lwc1   $f0, 0xC($s1)
/* 0468 */ trunc.w.s $f16, $f0
.L46C:
/* 046C */ lw     $t9, GOT_objSetHitCylinder($gp)
/* 0470 */ or     $a0, $s0, $zero
/* 0474 */ addiu  $a2, $zero, -0x5
/* 0478 */ mfc1   $a1, $f16
/* 047C */ addiu  $a3, $zero, 0xA
/* 0480 */ sll    $t5, $a1, 16
/* 0484 */ jalr   $t9
/* 0488 */ sra    $a1, $t5, 16
/* 048C */ lw     $gp, 0x30($sp)
/* 0490 */ or     $a0, $s0, $zero
/* 0494 */ addiu  $a1, $zero, 0xF
/* 0498 */ lw     $t9, GOT_objSetAttack($gp)
/* 049C */ addiu  $a2, $zero, 0x1
/* 04A0 */ or     $a3, $zero, $zero
/* 04A4 */ jalr   $t9
/* 04A8 */ nop
/* 04AC */ lw     $gp, 0x30($sp)
/* 04B0 */ or     $a0, $s0, $zero
/* 04B4 */ lw     $t9, GOT_objHitsOn($gp)
/* 04B8 */ jalr   $t9
/* 04BC */ nop
/* 04C0 */ b      .LD44
/* 04C4 */ lw     $gp, 0x30($sp)
/* 04C8 */ lw     $v0, 0x0($s1)
.L4CC:
/* 04CC */ beql   $v0, $zero, .L538
/* 04D0 */ lh     $v0, 0x14($s1)
/* 04D4 */ lw     $at, GOT_D_8008C958($gp)
/* 04D8 */ lwc1   $f4, 0x48($sp)
/* 04DC */ lwc1   $f18, 0x0($at)
/* 04E0 */ mul.s  $f6, $f18, $f4
/* 04E4 */ trunc.w.s $f8, $f6
/* 04E8 */ mfc1   $t8, $f8
/* 04EC */ nop
/* 04F0 */ sll    $t0, $t8, 16
/* 04F4 */ sra    $t9, $t0, 16
/* 04F8 */ subu   $t1, $v0, $t9
/* 04FC */ bgtz   $t1, .LD44
/* 0500 */ sw     $t1, 0x0($s1)
/* 0504 */ sw     $zero, 0x0($s1)
/* 0508 */ sh     $zero, 0x14($s1)
/* 050C */ lw     $t9, GOT_objHitsOn($gp)
/* 0510 */ or     $a0, $s0, $zero
/* 0514 */ jalr   $t9
/* 0518 */ nop
/* 051C */ lbu    $t3, 0xAF($s0)
/* 0520 */ lw     $gp, 0x30($sp)
/* 0524 */ sw     $zero, 0xDC($s0)
/* 0528 */ andi   $t4, $t3, 0xFFF7
/* 052C */ b      .LD44
/* 0530 */ sb     $t4, 0xAF($s0)
/* 0534 */ lh     $v0, 0x14($s1)
.L538:
/* 0538 */ beql   $v0, $zero, .L648
/* 053C */ lb     $v0, 0x27($s1)
/* 0540 */ lw     $a0, 0x8($s1)
/* 0544 */ beqz   $a0, .L570
/* 0548 */ nop
/* 054C */ lw     $t5, GOT_gDLL_amsfx($gp)
/* 0550 */ lw     $t5, 0x0($t5)
/* 0554 */ lw     $t6, 0x0($t5)
/* 0558 */ lw     $t9, 0x1C($t6)  # gDLL_amsfx[6]
/* 055C */ jalr   $t9
/* 0560 */ nop
/* 0564 */ lw     $gp, 0x30($sp)
/* 0568 */ sw     $zero, 0x8($s1)
/* 056C */ lh     $v0, 0x14($s1)
.L570:
/* 0570 */ lw     $t7, GOT_D_8008C950($gp)
/* 0574 */ lbu    $t7, 0x0($t7)
/* 0578 */ subu   $t8, $v0, $t7
/* 057C */ sh     $t8, 0x14($s1)
/* 0580 */ lh     $v0, 0x14($s1)
/* 0584 */ bgtzl  $v0, .L63C
/* 0588 */ slti   $at, $v0, 0x33
/* 058C */ lw     $v0, 0x4($s1)
/* 0590 */ addiu  $t0, $zero, 0x1
/* 0594 */ beql   $v0, $zero, .L5A8
/* 0598 */ sw     $t0, 0x0($s1)
/* 059C */ b      .L5A8
/* 05A0 */ sw     $v0, 0x0($s1)
/* 05A4 */ sw     $t0, 0x0($s1)
.L5A8:
/* 05A8 */ lw     $v0, 0x78($sp)
/* 05AC */ or     $a0, $s0, $zero
/* 05B0 */ lwc1   $f10, 0x8($v0)
/* 05B4 */ swc1   $f10, 0xC($s0)
/* 05B8 */ lwc1   $f16, 0xC($v0)
/* 05BC */ mtc1   $zero, $f10
/* 05C0 */ swc1   $f16, 0x10($s0)
/* 05C4 */ lwc1   $f18, 0x10($v0)
/* 05C8 */ mtc1   $zero, $f16
/* 05CC */ swc1   $f18, 0x14($s0)
/* 05D0 */ lwc1   $f4, 0x8($v0)
/* 05D4 */ mtc1   $zero, $f18
/* 05D8 */ swc1   $f4, 0x80($s0)
/* 05DC */ lwc1   $f6, 0xC($v0)
/* 05E0 */ swc1   $f6, 0x84($s0)
/* 05E4 */ lwc1   $f8, 0x10($v0)
/* 05E8 */ swc1   $f10, 0x24($s0)
/* 05EC */ swc1   $f16, 0x28($s0)
/* 05F0 */ swc1   $f18, 0x2C($s0)
/* 05F4 */ swc1   $f8, 0x88($s0)
/* 05F8 */ lw     $t9, GOT_func_800267A4($gp)
/* 05FC */ jalr   $t9
/* 0600 */ nop
/* 0604 */ lw     $gp, 0x30($sp)
/* 0608 */ addiu  $t1, $zero, 0x320
/* 060C */ sb     $zero, 0x2B($s1)
/* 0610 */ sh     $zero, 0x14($s1)
/* 0614 */ sh     $t1, 0x1E($s1)
/* 0618 */ lw     $t9, GOT_objSetHitCylinder($gp)
/* 061C */ or     $a0, $s0, $zero
/* 0620 */ addiu  $a1, $zero, 0x5
/* 0624 */ addiu  $a2, $zero, -0x5
/* 0628 */ jalr   $t9
/* 062C */ addiu  $a3, $zero, 0xA
/* 0630 */ lw     $gp, 0x30($sp)
/* 0634 */ lh     $v0, 0x14($s1)
/* 0638 */ slti   $at, $v0, 0x33
.L63C:
/* 063C */ bnel   $at, $zero, .LD48
/* 0640 */ lw     $ra, 0x34($sp)
/* 0644 */ lb     $v0, 0x27($s1)
.L648:
/* 0648 */ bnez   $v0, .L95C
/* 064C */ nop
/* 0650 */ lb     $t2, 0x25($s1)
/* 0654 */ bnez   $t2, .L6DC
/* 0658 */ nop
/* 065C */ lw     $t9, GOT_text($gp)
/* 0660 */ or     $a0, $s0, $zero
/* 0664 */ lw     $a1, 0x7C($sp)
/* 0668 */ addiu  $t9, $t9, %lo(ZBomb_checkPickUp)
/* 066C */ jalr   $t9
/* 0670 */ or     $a2, $s1, $zero
/* 0674 */ lw     $gp, 0x30($sp)
/* 0678 */ sb     $v0, 0x25($s1)
/* 067C */ lb     $t3, 0x25($s1)
/* 0680 */ addiu  $t4, $zero, 0x1
/* 0684 */ addiu  $t5, $zero, 0x258
/* 0688 */ beql   $t3, $zero, .L69C
/* 068C */ lw     $t6, 0xE0($s0)
/* 0690 */ sb     $t4, 0x26($s1)
/* 0694 */ sh     $t5, 0x22($s1)
/* 0698 */ lw     $t6, 0xE0($s0)
.L69C:
/* 069C */ bnel   $t6, $zero, .L6C8
/* 06A0 */ lwc1   $f0, 0x14($s0)
/* 06A4 */ lw     $t9, GOT_objHitsOn($gp)
/* 06A8 */ or     $a0, $s0, $zero
/* 06AC */ jalr   $t9
/* 06B0 */ nop
/* 06B4 */ lbu    $t9, 0xAF($s0)
/* 06B8 */ lw     $gp, 0x30($sp)
/* 06BC */ andi   $t7, $t9, 0xFFF7
/* 06C0 */ sb     $t7, 0xAF($s0)
/* 06C4 */ lwc1   $f0, 0x14($s0)
.L6C8:
/* 06C8 */ lwc1   $f4, 0xC($s0)
/* 06CC */ swc1   $f0, 0x84($s0)
/* 06D0 */ swc1   $f0, 0x88($s0)
/* 06D4 */ b      .L958
/* 06D8 */ swc1   $f4, 0x80($s0)
.L6DC:
/* 06DC */ lw     $t9, GOT_func_800267A4($gp)
/* 06E0 */ or     $a0, $s0, $zero
/* 06E4 */ jalr   $t9
/* 06E8 */ nop
/* 06EC */ lwc1   $f6, 0xC($s0)
/* 06F0 */ lw     $t8, 0x54($s0)
/* 06F4 */ lw     $gp, 0x30($sp)
/* 06F8 */ or     $a0, $zero, $zero
/* 06FC */ swc1   $f6, 0x10($t8)
/* 0700 */ lw     $t0, 0x54($s0)
/* 0704 */ lwc1   $f8, 0x10($s0)
/* 0708 */ swc1   $f8, 0x14($t0)
/* 070C */ lw     $t1, 0x54($s0)
/* 0710 */ lwc1   $f10, 0x14($s0)
/* 0714 */ swc1   $f10, 0x18($t1)
/* 0718 */ lbu    $t2, 0xAF($s0)
/* 071C */ ori    $t3, $t2, 0x8
/* 0720 */ sb     $t3, 0xAF($s0)
/* 0724 */ lw     $t9, GOT_joyGetPressed($gp)
/* 0728 */ jalr   $t9
/* 072C */ nop
/* 0730 */ andi   $t4, $v0, 0x8000
/* 0734 */ beqz   $t4, .L740
/* 0738 */ lw     $gp, 0x30($sp)
/* 073C */ sb     $zero, 0x26($s1)
.L740:
/* 0740 */ lb     $t5, 0x26($s1)
/* 0744 */ lui    $a1, 0x10
/* 0748 */ beql   $t5, $zero, .L788
/* 074C */ lw     $t0, 0xE0($s0)
/* 0750 */ lh     $t6, 0x12($s1)
/* 0754 */ lh     $t7, 0x10($s1)
/* 0758 */ sh     $zero, 0x14($s1)
/* 075C */ sll    $t9, $t6, 16
/* 0760 */ andi   $t8, $t7, 0xFFFF
/* 0764 */ sw     $zero, 0x0($s1)
/* 0768 */ or     $a3, $t9, $t8
/* 076C */ lw     $t9, GOT_objSendMessage($gp)
/* 0770 */ lw     $a0, 0x7C($sp)
/* 0774 */ ori    $a1, $a1, 0x10
/* 0778 */ jalr   $t9
/* 077C */ or     $a2, $s0, $zero
/* 0780 */ lw     $gp, 0x30($sp)
/* 0784 */ lw     $t0, 0xE0($s0)
.L788:
/* 0788 */ addiu  $at, $zero, 0x1
/* 078C */ addiu  $t1, $zero, 0x2
/* 0790 */ bnel   $t0, $at, .L7A0
/* 0794 */ lb     $v0, 0x25($s1)
/* 0798 */ sb     $t1, 0x25($s1)
/* 079C */ lb     $v0, 0x25($s1)
.L7A0:
/* 07A0 */ addiu  $at, $zero, 0x2
/* 07A4 */ bnel   $v0, $at, .L8E8
/* 07A8 */ addiu  $at, $zero, 0x2
/* 07AC */ lw     $t2, 0xE0($s0)
/* 07B0 */ lw     $t3, 0x7C($sp)
/* 07B4 */ bnel   $t2, $zero, .L8E8
/* 07B8 */ addiu  $at, $zero, 0x2
/* 07BC */ lh     $t4, 0xA0($t3)
/* 07C0 */ addiu  $at, $zero, 0x447
/* 07C4 */ addiu  $t5, $zero, 0x1
/* 07C8 */ beql   $t4, $at, .L8E8
/* 07CC */ addiu  $at, $zero, 0x2
/* 07D0 */ lw     $v0, 0x4C($sp)
/* 07D4 */ mtc1   $zero, $f16
/* 07D8 */ sb     $zero, 0x25($s1)
/* 07DC */ sb     $t5, 0x27($s1)
/* 07E0 */ lui    $at, 0x3F40
/* 07E4 */ swc1   $f16, 0x24($s0)
/* 07E8 */ mtc1   $at, $f4
/* 07EC */ lwc1   $f18, 0x290($v0)
/* 07F0 */ lw     $at, GOT_ro($gp)
/* 07F4 */ addiu  $a0, $sp, 0x54
/* 07F8 */ mul.s  $f6, $f18, $f4
/* 07FC */ lwc1   $f8, %lo(ro_0)($at)
/* 0800 */ lui    $at, 0xBF40
/* 0804 */ mtc1   $at, $f18
/* 0808 */ lw     $at, GOT_ro($gp)
/* 080C */ addiu  $a1, $s0, 0x24
/* 0810 */ add.s  $f10, $f6, $f8
/* 0814 */ swc1   $f10, 0x28($s0)
/* 0818 */ lwc1   $f16, 0x290($v0)
/* 081C */ lwc1   $f6, %lo(ro_4)($at)
/* 0820 */ lui    $at, 0x3F80
/* 0824 */ mul.s  $f4, $f16, $f18
/* 0828 */ mtc1   $zero, $f10
/* 082C */ mtc1   $zero, $f16
/* 0830 */ mtc1   $zero, $f18
/* 0834 */ add.s  $f8, $f4, $f6
/* 0838 */ mtc1   $at, $f4
/* 083C */ swc1   $f8, 0x2C($s0)
/* 0840 */ lw     $t6, 0x7C($sp)
/* 0844 */ lw     $t9, GOT_vec3fRotate($gp)
/* 0848 */ sh     $zero, 0x58($sp)
/* 084C */ sh     $zero, 0x56($sp)
/* 0850 */ swc1   $f10, 0x60($sp)
/* 0854 */ swc1   $f16, 0x64($sp)
/* 0858 */ swc1   $f18, 0x68($sp)
/* 085C */ swc1   $f4, 0x5C($sp)
/* 0860 */ lh     $t7, 0x0($t6)
/* 0864 */ jalr   $t9
/* 0868 */ sh     $t7, 0x54($sp)
/* 086C */ lw     $gp, 0x30($sp)
/* 0870 */ sw     $zero, 0x10($sp)
/* 0874 */ sw     $zero, 0x14($sp)
/* 0878 */ lw     $t9, GOT_gDLL_amsfx($gp)
/* 087C */ sw     $zero, 0x18($sp)
/* 0880 */ or     $a0, $s0, $zero
/* 0884 */ lw     $t9, 0x0($t9)
/* 0888 */ addiu  $a1, $zero, 0x637
/* 088C */ addiu  $a2, $zero, 0x43
/* 0890 */ lw     $t8, 0x0($t9)
/* 0894 */ or     $a3, $zero, $zero
/* 0898 */ lw     $t9, 0xC($t8)  # gDLL_amsfx[2]
/* 089C */ jalr   $t9
/* 08A0 */ nop
/* 08A4 */ lw     $gp, 0x30($sp)
/* 08A8 */ sw     $zero, 0x10($sp)
/* 08AC */ sw     $zero, 0x14($sp)
/* 08B0 */ lw     $t0, GOT_gDLL_amsfx($gp)
/* 08B4 */ sw     $zero, 0x18($sp)
/* 08B8 */ or     $a0, $s0, $zero
/* 08BC */ lw     $t0, 0x0($t0)
/* 08C0 */ addiu  $a1, $zero, 0x634
/* 08C4 */ addiu  $a2, $zero, 0x61
/* 08C8 */ lw     $t1, 0x0($t0)
/* 08CC */ or     $a3, $zero, $zero
/* 08D0 */ lw     $t9, 0xC($t1)  # gDLL_amsfx[2]
/* 08D4 */ jalr   $t9
/* 08D8 */ nop
/* 08DC */ b      .L958
/* 08E0 */ lw     $gp, 0x30($sp)
/* 08E4 */ addiu  $at, $zero, 0x2
.L8E8:
/* 08E8 */ bnel   $v0, $at, .L95C
/* 08EC */ lb     $v0, 0x27($s1)
/* 08F0 */ lw     $t2, 0xE0($s0)
/* 08F4 */ addiu  $t3, $zero, 0x2
/* 08F8 */ bnel   $t2, $zero, .L95C
/* 08FC */ lb     $v0, 0x27($s1)
/* 0900 */ mtc1   $zero, $f6
/* 0904 */ mtc1   $zero, $f8
/* 0908 */ mtc1   $zero, $f10
/* 090C */ sb     $zero, 0x25($s1)
/* 0910 */ sb     $t3, 0x27($s1)
/* 0914 */ lw     $t4, GOT_gDLL_amsfx($gp)
/* 0918 */ swc1   $f6, 0x24($s0)
/* 091C */ swc1   $f8, 0x28($s0)
/* 0920 */ swc1   $f10, 0x2C($s0)
/* 0924 */ lw     $t4, 0x0($t4)
/* 0928 */ sw     $zero, 0x18($sp)
/* 092C */ sw     $zero, 0x14($sp)
/* 0930 */ sw     $zero, 0x10($sp)
/* 0934 */ lw     $t5, 0x0($t4)
/* 0938 */ or     $a0, $s0, $zero
/* 093C */ addiu  $a1, $zero, 0x637
/* 0940 */ lw     $t9, 0xC($t5)  # gDLL_amsfx[2]
/* 0944 */ addiu  $a2, $zero, 0x43
/* 0948 */ or     $a3, $zero, $zero
/* 094C */ jalr   $t9
/* 0950 */ nop
/* 0954 */ lw     $gp, 0x30($sp)
.L958:
/* 0958 */ lb     $v0, 0x27($s1)
.L95C:
/* 095C */ bnez   $v0, .LA4C
/* 0960 */ nop
/* 0964 */ lb     $t6, 0x25($s1)
/* 0968 */ or     $a0, $s0, $zero
/* 096C */ bnez   $t6, .LA4C
/* 0970 */ nop
/* 0974 */ lw     $t9, GOT_objGetHit($gp)
/* 0978 */ or     $a1, $zero, $zero
/* 097C */ or     $a2, $zero, $zero
/* 0980 */ jalr   $t9
/* 0984 */ or     $a3, $zero, $zero
/* 0988 */ beqz   $v0, .LC7C
/* 098C */ lw     $gp, 0x30($sp)
/* 0990 */ mtc1   $zero, $f0
/* 0994 */ lw     $t8, GOT_data($gp)
/* 0998 */ addiu  $t7, $zero, -0x1
/* 099C */ swc1   $f0, 0x24($s0)
/* 09A0 */ swc1   $f0, 0x2C($s0)
/* 09A4 */ lw     $t8, %lo(data_0)($t8)
/* 09A8 */ sw     $zero, 0x14($sp)
/* 09AC */ sw     $t7, 0x10($sp)
/* 09B0 */ lw     $t0, 0x0($t8)
/* 09B4 */ or     $a0, $s0, $zero
/* 09B8 */ addiu  $a1, $zero, 0xF
/* 09BC */ lw     $t9, 0x4($t0)
/* 09C0 */ or     $a2, $zero, $zero
/* 09C4 */ addiu  $a3, $zero, 0x2
/* 09C8 */ jalr   $t9
/* 09CC */ nop
/* 09D0 */ lw     $gp, 0x30($sp)
/* 09D4 */ sw     $zero, 0x10($sp)
/* 09D8 */ sw     $zero, 0x14($sp)
/* 09DC */ lw     $t1, GOT_gDLL_amsfx($gp)
/* 09E0 */ sw     $zero, 0x18($sp)
/* 09E4 */ or     $a0, $s0, $zero
/* 09E8 */ lw     $t1, 0x0($t1)
/* 09EC */ addiu  $a1, $zero, 0x6C6
/* 09F0 */ addiu  $a2, $zero, 0x7F
/* 09F4 */ lw     $t2, 0x0($t1)
/* 09F8 */ or     $a3, $zero, $zero
/* 09FC */ lw     $t9, 0xC($t2)  # gDLL_amsfx[2]
/* 0A00 */ jalr   $t9
/* 0A04 */ nop
/* 0A08 */ lw     $gp, 0x30($sp)
/* 0A0C */ addiu  $t3, $zero, 0x32
/* 0A10 */ sh     $t3, 0x14($s1)
/* 0A14 */ sb     $zero, 0x27($s1)
/* 0A18 */ lbu    $t4, 0xAF($s0)
/* 0A1C */ lw     $t9, GOT_text($gp)
/* 0A20 */ or     $a0, $s0, $zero
/* 0A24 */ ori    $t5, $t4, 0x8
/* 0A28 */ sb     $t5, 0xAF($s0)
/* 0A2C */ addiu  $t9, $t9, %lo(ZBomb_returnOne)
/* 0A30 */ lw     $a1, 0x7C($sp)
/* 0A34 */ jalr   $t9
/* 0A38 */ or     $a2, $s1, $zero
/* 0A3C */ lw     $gp, 0x30($sp)
/* 0A40 */ addiu  $t6, $zero, 0x1
/* 0A44 */ b      .LD44
/* 0A48 */ sh     $t6, 0x22($s1)
.LA4C:
/* 0A4C */ beql   $v0, $zero, .LC80
/* 0A50 */ lwc1   $f10, 0xC($s0)
/* 0A54 */ lw     $t8, GOT_D_8008C950($gp)
/* 0A58 */ lh     $t7, 0x1E($s1)
/* 0A5C */ addiu  $at, $zero, 0x1
/* 0A60 */ lbu    $t8, 0x0($t8)
/* 0A64 */ or     $a0, $s0, $zero
/* 0A68 */ subu   $t0, $t7, $t8
/* 0A6C */ bne    $v0, $at, .LAD8
/* 0A70 */ sh     $t0, 0x1E($s1)
/* 0A74 */ lw     $t9, GOT_objSetAttack($gp)
/* 0A78 */ addiu  $a1, $zero, 0xF
/* 0A7C */ addiu  $a2, $zero, 0x3
/* 0A80 */ jalr   $t9
/* 0A84 */ or     $a3, $zero, $zero
/* 0A88 */ lui    $at, 0xC120
/* 0A8C */ mtc1   $at, $f16
/* 0A90 */ lwc1   $f0, 0x28($s0)
/* 0A94 */ lw     $gp, 0x30($sp)
/* 0A98 */ c.lt.s $f16, $f0
/* 0A9C */ nop
/* 0AA0 */ bc1f   .LAC4
/* 0AA4 */ nop
/* 0AA8 */ lw     $at, GOT_ro($gp)
/* 0AAC */ lwc1   $f18, %lo(ro_8)($at)
/* 0AB0 */ lw     $at, GOT_D_8008C958($gp)
/* 0AB4 */ lwc1   $f4, 0x0($at)
/* 0AB8 */ mul.s  $f6, $f18, $f4
/* 0ABC */ add.s  $f8, $f0, $f6
/* 0AC0 */ swc1   $f8, 0x28($s0)
.LAC4:
/* 0AC4 */ lw     $t9, GOT_objHitsOn($gp)
/* 0AC8 */ or     $a0, $s0, $zero
/* 0ACC */ jalr   $t9
/* 0AD0 */ nop
/* 0AD4 */ lw     $gp, 0x30($sp)
.LAD8:
/* 0AD8 */ lw     $v1, GOT_D_8008C958($gp)
/* 0ADC */ lwc1   $f10, 0x24($s0)
/* 0AE0 */ lwc1   $f4, 0xC($s0)
/* 0AE4 */ lwc1   $f16, 0x0($v1)
/* 0AE8 */ lwc1   $f8, 0x28($s0)
/* 0AEC */ lw     $t1, 0x54($s0)
/* 0AF0 */ mul.s  $f18, $f10, $f16
/* 0AF4 */ add.s  $f6, $f4, $f18
/* 0AF8 */ lwc1   $f4, 0x10($s0)
/* 0AFC */ swc1   $f6, 0xC($s0)
/* 0B00 */ lwc1   $f10, 0x0($v1)
/* 0B04 */ lwc1   $f6, 0x2C($s0)
/* 0B08 */ mul.s  $f16, $f8, $f10
/* 0B0C */ add.s  $f18, $f4, $f16
/* 0B10 */ lwc1   $f4, 0x14($s0)
/* 0B14 */ swc1   $f18, 0x10($s0)
/* 0B18 */ lwc1   $f8, 0x0($v1)
/* 0B1C */ mul.s  $f10, $f6, $f8
/* 0B20 */ add.s  $f16, $f4, $f10
/* 0B24 */ swc1   $f16, 0x14($s0)
/* 0B28 */ lb     $v0, 0x9D($t1)
/* 0B2C */ beqz   $v0, .LC18
/* 0B30 */ nop
/* 0B34 */ lb     $t2, 0x27($s1)
/* 0B38 */ addiu  $at, $zero, 0x1
/* 0B3C */ bne    $t2, $at, .LC18
/* 0B40 */ nop
/* 0B44 */ lw     $t3, GOT_data($gp)
/* 0B48 */ addiu  $t9, $zero, -0x1
/* 0B4C */ sw     $t9, 0x10($sp)
/* 0B50 */ lw     $t3, %lo(data_0)($t3)
/* 0B54 */ sw     $zero, 0x14($sp)
/* 0B58 */ or     $a0, $s0, $zero
/* 0B5C */ lw     $t4, 0x0($t3)
/* 0B60 */ addiu  $a1, $zero, 0xF
/* 0B64 */ or     $a2, $zero, $zero
/* 0B68 */ lw     $t9, 0x4($t4)
/* 0B6C */ addiu  $a3, $zero, 0x2
/* 0B70 */ jalr   $t9
/* 0B74 */ nop
/* 0B78 */ lw     $gp, 0x30($sp)
/* 0B7C */ sw     $zero, 0x10($sp)
/* 0B80 */ sw     $zero, 0x14($sp)
/* 0B84 */ lw     $t5, GOT_gDLL_amsfx($gp)
/* 0B88 */ sw     $zero, 0x18($sp)
/* 0B8C */ or     $a0, $s0, $zero
/* 0B90 */ lw     $t5, 0x0($t5)
/* 0B94 */ addiu  $a1, $zero, 0x6C6
/* 0B98 */ addiu  $a2, $zero, 0x7F
/* 0B9C */ lw     $t6, 0x0($t5)
/* 0BA0 */ or     $a3, $zero, $zero
/* 0BA4 */ lw     $t9, 0xC($t6)  # gDLL_amsfx[2]
/* 0BA8 */ jalr   $t9
/* 0BAC */ nop
/* 0BB0 */ lw     $gp, 0x30($sp)
/* 0BB4 */ addiu  $t7, $zero, 0x32
/* 0BB8 */ sh     $t7, 0x14($s1)
/* 0BBC */ sb     $zero, 0x27($s1)
/* 0BC0 */ lbu    $t8, 0xAF($s0)
/* 0BC4 */ lw     $t9, GOT_text($gp)
/* 0BC8 */ or     $a0, $s0, $zero
/* 0BCC */ ori    $t0, $t8, 0x8
/* 0BD0 */ sb     $t0, 0xAF($s0)
/* 0BD4 */ addiu  $t9, $t9, %lo(ZBomb_returnOne)
/* 0BD8 */ lw     $a1, 0x7C($sp)
/* 0BDC */ jalr   $t9
/* 0BE0 */ or     $a2, $s1, $zero
/* 0BE4 */ lw     $gp, 0x30($sp)
/* 0BE8 */ mtc1   $zero, $f18
/* 0BEC */ mtc1   $zero, $f6
/* 0BF0 */ or     $a0, $s0, $zero
/* 0BF4 */ swc1   $f18, 0x24($s0)
/* 0BF8 */ swc1   $f6, 0x2C($s0)
/* 0BFC */ lw     $t9, GOT_func_80026160($gp)
/* 0C00 */ jalr   $t9
/* 0C04 */ nop
/* 0C08 */ lw     $gp, 0x30($sp)
/* 0C0C */ addiu  $t1, $zero, 0x1
/* 0C10 */ b      .LC7C
/* 0C14 */ sh     $t1, 0x22($s1)
.LC18:
/* 0C18 */ beql   $v0, $zero, .LC80
/* 0C1C */ lwc1   $f10, 0xC($s0)
/* 0C20 */ lb     $t2, 0x27($s1)
/* 0C24 */ addiu  $at, $zero, 0x2
/* 0C28 */ bnel   $t2, $at, .LC80
/* 0C2C */ lwc1   $f10, 0xC($s0)
/* 0C30 */ mtc1   $zero, $f8
/* 0C34 */ mtc1   $zero, $f4
/* 0C38 */ or     $a0, $s0, $zero
/* 0C3C */ swc1   $f8, 0x24($s0)
/* 0C40 */ swc1   $f4, 0x2C($s0)
/* 0C44 */ sb     $zero, 0x27($s1)
/* 0C48 */ sw     $zero, 0xE0($s0)
/* 0C4C */ lw     $t9, GOT_objHitsOn($gp)
/* 0C50 */ jalr   $t9
/* 0C54 */ nop
/* 0C58 */ lbu    $t3, 0xAF($s0)
/* 0C5C */ lw     $gp, 0x30($sp)
/* 0C60 */ or     $a0, $s0, $zero
/* 0C64 */ andi   $t4, $t3, 0xFFF7
/* 0C68 */ sb     $t4, 0xAF($s0)
/* 0C6C */ lw     $t9, GOT_func_80026160($gp)
/* 0C70 */ jalr   $t9
/* 0C74 */ nop
/* 0C78 */ lw     $gp, 0x30($sp)
.LC7C:
/* 0C7C */ lwc1   $f10, 0xC($s0)
.LC80:
/* 0C80 */ lwc1   $f16, 0x10($s0)
/* 0C84 */ lwc1   $f18, 0x14($s0)
/* 0C88 */ lw     $t6, GOT_D_8008C950($gp)
/* 0C8C */ swc1   $f10, 0x18($s0)
/* 0C90 */ swc1   $f16, 0x1C($s0)
/* 0C94 */ swc1   $f18, 0x20($s0)
/* 0C98 */ lh     $t5, 0x1A($s1)
/* 0C9C */ lbu    $t6, 0x0($t6)
/* 0CA0 */ lb     $t7, 0x25($s1)
/* 0CA4 */ subu   $t9, $t5, $t6
/* 0CA8 */ beqz   $t7, .LD44
/* 0CAC */ sh     $t9, 0x1A($s1)
/* 0CB0 */ lw     $t9, GOT_vec3fDistanceSquaredXZ($gp)
/* 0CB4 */ lw     $a1, 0x78($sp)
/* 0CB8 */ lw     $a0, 0x44($sp)
/* 0CBC */ jalr   $t9
/* 0CC0 */ addiu  $a1, $a1, 0x8
/* 0CC4 */ lh     $v0, 0x16($s1)
/* 0CC8 */ lw     $gp, 0x30($sp)
/* 0CCC */ multu  $v0, $v0
/* 0CD0 */ mflo   $t8
/* 0CD4 */ mtc1   $t8, $f6
/* 0CD8 */ nop
/* 0CDC */ cvt.s.w $f8, $f6
/* 0CE0 */ c.le.s $f8, $f0
/* 0CE4 */ nop
/* 0CE8 */ bc1fl  .LD48
/* 0CEC */ lw     $ra, 0x34($sp)
/* 0CF0 */ mtc1   $zero, $f4
/* 0CF4 */ mtc1   $zero, $f10
/* 0CF8 */ addiu  $t0, $zero, 0x1F4
/* 0CFC */ swc1   $f4, 0x24($s0)
/* 0D00 */ swc1   $f10, 0x2C($s0)
/* 0D04 */ sh     $t0, 0x14($s1)
/* 0D08 */ sb     $zero, 0x27($s1)
/* 0D0C */ sw     $zero, 0xE0($s0)
/* 0D10 */ lw     $t9, GOT_objHitsOn($gp)
/* 0D14 */ or     $a0, $s0, $zero
/* 0D18 */ jalr   $t9
/* 0D1C */ nop
/* 0D20 */ lbu    $t1, 0xAF($s0)
/* 0D24 */ lw     $gp, 0x30($sp)
/* 0D28 */ or     $a0, $s0, $zero
/* 0D2C */ andi   $t2, $t1, 0xFFF7
/* 0D30 */ sb     $t2, 0xAF($s0)
/* 0D34 */ lw     $t9, GOT_func_80026160($gp)
/* 0D38 */ jalr   $t9
/* 0D3C */ nop
/* 0D40 */ lw     $gp, 0x30($sp)
.LD44:
/* 0D44 */ lw     $ra, 0x34($sp)
.LD48:
/* 0D48 */ lw     $s0, 0x28($sp)
/* 0D4C */ lw     $s1, 0x2C($sp)
/* 0D50 */ jr     $ra
/* 0D54 */ addiu  $sp, $sp, 0x80

# export 2
glabel ZBomb_update
/* 0D58 */ sw     $a0, 0x0($sp)
/* 0D5C */ jr     $ra
/* 0D60 */ nop

# export 3
glabel ZBomb_print
/* 0D64 */ lui    $gp, 0x0
/* 0D68 */ ori    $gp, $gp, 0x0
/* 0D6C */ nop
/* 0D70 */ addiu  $sp, $sp, -0x28
/* 0D74 */ sw     $ra, 0x24($sp)
/* 0D78 */ sw     $gp, 0x20($sp)
/* 0D7C */ sw     $a0, 0x28($sp)
/* 0D80 */ sw     $a1, 0x2C($sp)
/* 0D84 */ sw     $a2, 0x30($sp)
/* 0D88 */ sw     $a3, 0x34($sp)
/* 0D8C */ lw     $t6, 0x28($sp)
/* 0D90 */ lw     $v0, 0xB8($t6)
/* 0D94 */ lh     $v1, 0x14($v0)
/* 0D98 */ beqz   $v1, .LDA8
/* 0D9C */ slti   $at, $v1, 0x33
/* 0DA0 */ bnel   $at, $zero, .LED0
/* 0DA4 */ lw     $ra, 0x24($sp)
.LDA8:
/* 0DA8 */ lw     $t7, 0x0($v0)
/* 0DAC */ lw     $t8, 0x28($sp)
/* 0DB0 */ bnel   $t7, $zero, .LED0
/* 0DB4 */ lw     $ra, 0x24($sp)
/* 0DB8 */ lw     $t9, 0xE0($t8)
/* 0DBC */ lb     $t0, 0x3F($sp)
/* 0DC0 */ addiu  $at, $zero, -0x1
/* 0DC4 */ beqz   $t9, .LDDC
/* 0DC8 */ lb     $t1, 0x3F($sp)
/* 0DCC */ beql   $t0, $at, .LDE8
/* 0DD0 */ lh     $v1, 0x22($v0)
/* 0DD4 */ b      .LED0
/* 0DD8 */ lw     $ra, 0x24($sp)
.LDDC:
/* 0DDC */ beql   $t1, $zero, .LED0
/* 0DE0 */ lw     $ra, 0x24($sp)
/* 0DE4 */ lh     $v1, 0x22($v0)
.LDE8:
/* 0DE8 */ beqz   $v1, .LE9C
/* 0DEC */ slti   $at, $v1, 0x3C
/* 0DF0 */ beql   $at, $zero, .LE4C
/* 0DF4 */ slti   $at, $v1, 0xF0
/* 0DF8 */ lw     $t5, GOT_D_8008C950($gp)
/* 0DFC */ lbu    $t4, 0x2A($v0)
/* 0E00 */ lbu    $t5, 0x0($t5)
/* 0E04 */ sll    $t6, $t5, 2
/* 0E08 */ addu   $t6, $t6, $t5
/* 0E0C */ sll    $t6, $t6, 1
/* 0E10 */ addu   $t7, $t4, $t6
/* 0E14 */ andi   $a3, $t7, 0xFF
/* 0E18 */ slti   $at, $a3, 0x81
/* 0E1C */ bnez   $at, .LE2C
/* 0E20 */ sb     $t7, 0x2A($v0)
/* 0E24 */ sb     $zero, 0x2A($v0)
/* 0E28 */ andi   $a3, $zero, 0xFF
.LE2C:
/* 0E2C */ lw     $t9, GOT_objSetNextColour($gp)
/* 0E30 */ addiu  $a0, $zero, 0xC8
/* 0E34 */ addiu  $a1, $zero, 0x1E
/* 0E38 */ jalr   $t9
/* 0E3C */ addiu  $a2, $zero, 0x1E
/* 0E40 */ b      .LE9C
/* 0E44 */ lw     $gp, 0x20($sp)
/* 0E48 */ slti   $at, $v1, 0xF0
.LE4C:
/* 0E4C */ beqz   $at, .LE9C
/* 0E50 */ nop
/* 0E54 */ lw     $t9, GOT_D_8008C950($gp)
/* 0E58 */ lbu    $t8, 0x2A($v0)
/* 0E5C */ lbu    $t9, 0x0($t9)
/* 0E60 */ sll    $t0, $t9, 2
/* 0E64 */ addu   $t0, $t0, $t9
/* 0E68 */ addu   $t1, $t8, $t0
/* 0E6C */ andi   $a3, $t1, 0xFF
/* 0E70 */ slti   $at, $a3, 0x81
/* 0E74 */ bnez   $at, .LE84
/* 0E78 */ sb     $t1, 0x2A($v0)
/* 0E7C */ sb     $zero, 0x2A($v0)
/* 0E80 */ andi   $a3, $zero, 0xFF
.LE84:
/* 0E84 */ lw     $t9, GOT_objSetNextColour($gp)
/* 0E88 */ addiu  $a0, $zero, 0xC8
/* 0E8C */ addiu  $a1, $zero, 0x1E
/* 0E90 */ jalr   $t9
/* 0E94 */ addiu  $a2, $zero, 0x1E
/* 0E98 */ lw     $gp, 0x20($sp)
.LE9C:
/* 0E9C */ lw     $t9, GOT_objDrawModel($gp)
/* 0EA0 */ lui    $at, 0x3F80
/* 0EA4 */ mtc1   $at, $f4
/* 0EA8 */ lw     $t2, 0x38($sp)
/* 0EAC */ lw     $a0, 0x28($sp)
/* 0EB0 */ lw     $a1, 0x2C($sp)
/* 0EB4 */ lw     $a2, 0x30($sp)
/* 0EB8 */ lw     $a3, 0x34($sp)
/* 0EBC */ sw     $t2, 0x10($sp)
/* 0EC0 */ jalr   $t9
/* 0EC4 */ swc1   $f4, 0x14($sp)
/* 0EC8 */ lw     $gp, 0x20($sp)
/* 0ECC */ lw     $ra, 0x24($sp)
.LED0:
/* 0ED0 */ addiu  $sp, $sp, 0x28
/* 0ED4 */ jr     $ra
/* 0ED8 */ nop

# export 4
glabel ZBomb_free
/* 0EDC */ lui    $gp, 0x0
/* 0EE0 */ ori    $gp, $gp, 0x0
/* 0EE4 */ nop
/* 0EE8 */ addiu  $sp, $sp, -0x28
/* 0EEC */ sw     $ra, 0x1C($sp)
/* 0EF0 */ sw     $gp, 0x18($sp)
/* 0EF4 */ sw     $a1, 0x2C($sp)
/* 0EF8 */ lw     $t7, GOT_gDLL_modgfx($gp)
/* 0EFC */ lw     $t6, 0xB8($a0)
/* 0F00 */ lw     $t7, 0x0($t7)
/* 0F04 */ sw     $t6, 0x24($sp)
/* 0F08 */ lw     $t8, 0x0($t7)
/* 0F0C */ lw     $t9, 0x18($t8)  # gDLL_modgfx[5]
/* 0F10 */ jalr   $t9
/* 0F14 */ nop
/* 0F18 */ lw     $gp, 0x18($sp)
/* 0F1C */ lw     $t9, GOT_dllFree($gp)
/* 0F20 */ lw     $a0, GOT_data($gp)
/* 0F24 */ jalr   $t9
/* 0F28 */ lw     $a0, %lo(data_0)($a0)
/* 0F2C */ lw     $t0, 0x24($sp)
/* 0F30 */ lw     $gp, 0x18($sp)
/* 0F34 */ lw     $a0, 0x8($t0)
/* 0F38 */ beql   $a0, $zero, .LF68
/* 0F3C */ lw     $ra, 0x1C($sp)
/* 0F40 */ lw     $t1, GOT_gDLL_amsfx($gp)
/* 0F44 */ lw     $t1, 0x0($t1)
/* 0F48 */ lw     $t2, 0x0($t1)
/* 0F4C */ lw     $t9, 0x1C($t2)  # gDLL_amsfx[6]
/* 0F50 */ jalr   $t9
/* 0F54 */ nop
/* 0F58 */ lw     $t3, 0x24($sp)
/* 0F5C */ lw     $gp, 0x18($sp)
/* 0F60 */ sw     $zero, 0x8($t3)
/* 0F64 */ lw     $ra, 0x1C($sp)
.LF68:
/* 0F68 */ addiu  $sp, $sp, 0x28
/* 0F6C */ jr     $ra
/* 0F70 */ nop

# export 5
glabel ZBomb_getModelFlags
/* 0F74 */ sw     $a0, 0x0($sp)
/* 0F78 */ or     $v0, $zero, $zero
/* 0F7C */ jr     $ra
/* 0F80 */ nop

# export 6
glabel ZBomb_getStateSize
/* 0F84 */ sw     $a0, 0x0($sp)
/* 0F88 */ sw     $a1, 0x4($sp)
/* 0F8C */ addiu  $v0, $zero, 0x30
/* 0F90 */ jr     $ra
/* 0F94 */ nop

# A pressed at it: hides the button from others, returns 1
glabel ZBomb_checkPickUp
/* 0F98 */ lui    $gp, 0x0
/* 0F9C */ ori    $gp, $gp, 0x0
/* 0FA0 */ nop
/* 0FA4 */ addiu  $sp, $sp, -0x30
/* 0FA8 */ sw     $ra, 0x1C($sp)
/* 0FAC */ sw     $gp, 0x18($sp)
/* 0FB0 */ sw     $a1, 0x34($sp)
/* 0FB4 */ sw     $a2, 0x38($sp)
/* 0FB8 */ or     $a3, $a0, $zero
/* 0FBC */ lw     $t6, GOT_gDLL_camcontrol($gp)
/* 0FC0 */ sw     $a3, 0x30($sp)
/* 0FC4 */ lw     $t6, 0x0($t6)
/* 0FC8 */ lw     $t7, 0x0($t6)
/* 0FCC */ lw     $t9, 0x3C($t7)  # gDLL_camcontrol[14]
/* 0FD0 */ jalr   $t9
/* 0FD4 */ nop
/* 0FD8 */ lw     $a3, 0x30($sp)
/* 0FDC */ lw     $gp, 0x18($sp)
/* 0FE0 */ or     $v1, $zero, $zero
/* 0FE4 */ beql   $v0, $a3, .L1054
/* 0FE8 */ or     $v0, $v1, $zero
/* 0FEC */ lbu    $t8, 0xAF($a3)
/* 0FF0 */ andi   $t0, $t8, 0x1
/* 0FF4 */ beql   $t0, $zero, .L1054
/* 0FF8 */ or     $v0, $v1, $zero
/* 0FFC */ lw     $t1, 0xE0($a3)
/* 1000 */ bnel   $t1, $zero, .L1054
/* 1004 */ or     $v0, $v1, $zero
/* 1008 */ lw     $t9, GOT_joyMaskButtons($gp)
/* 100C */ or     $a0, $zero, $zero
/* 1010 */ ori    $a1, $zero, 0x8000
/* 1014 */ jalr   $t9
/* 1018 */ sw     $a3, 0x30($sp)
/* 101C */ lw     $gp, 0x18($sp)
/* 1020 */ lw     $a0, 0x30($sp)
/* 1024 */ lw     $a1, 0x34($sp)
/* 1028 */ lw     $t9, GOT_objGetAngleTo($gp)
/* 102C */ addiu  $a2, $sp, 0x28
/* 1030 */ jalr   $t9
/* 1034 */ nop
/* 1038 */ lw     $a0, 0x38($sp)
/* 103C */ lw     $gp, 0x18($sp)
/* 1040 */ addiu  $t2, $zero, -0x8000
/* 1044 */ addiu  $v1, $zero, 0x1
/* 1048 */ sh     $t2, 0x10($a0)
/* 104C */ sh     $zero, 0x12($a0)
/* 1050 */ or     $v0, $v1, $zero
.L1054:
/* 1054 */ lw     $ra, 0x1C($sp)
/* 1058 */ addiu  $sp, $sp, 0x30
/* 105C */ jr     $ra
/* 1060 */ nop

# always 1; called at each explosion, result not used
glabel ZBomb_returnOne
/* 1064 */ sw     $a0, 0x0($sp)
/* 1068 */ sw     $a1, 0x4($sp)
/* 106C */ sw     $a2, 0x8($sp)
/* 1070 */ addiu  $v0, $zero, 0x1
/* 1074 */ jr     $ra
/* 1078 */ nop
/* 107C */ nop

dll_rodata
ro_0:
    .word 0x400CCCCD  # 2.2f
ro_4:
    .word 0xC00CCCCD  # -2.2f
ro_8:
    .word 0xBDF5C28F  # -0.12f
    .word 0x00000000

dll_data
data_0:
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
