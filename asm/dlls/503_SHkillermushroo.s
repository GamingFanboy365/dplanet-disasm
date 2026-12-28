# DLL 503 (id 0x8126): SHkillermushroo (objects: SHkillermushroo)
# text 0xF70, rodata 0x40, data 0x50, bss 0x0
.include "dll.inc"

dll_header 7, 1, 1
dll_ctor   SHkillermushroo_ctor
dll_dtor   SHkillermushroo_dtor
dll_export SHkillermushroo_setup  # 0
dll_export SHkillermushroo_control  # 1
dll_export SHkillermushroo_update  # 2
dll_export SHkillermushroo_print  # 3
dll_export SHkillermushroo_free  # 4
dll_export SHkillermushroo_getModelFlags  # 5
dll_export SHkillermushroo_getStateSize  # 6
dll_header_end

dll_got
got_import objGetPlayer, 0x10
got_import func_80026160, 0x14
got_import gDLL_amsfx, 0x18
got_import D_8008C958, 0x1C
got_import vec3fDistance, 0x20
got_import objAddHit, 0x24
got_import gDLL_partfx, 0x28
got_import D_8008C950, 0x2C
got_import objSetTargetArea, 0x30
got_import mathRnd, 0x34
got_import gDLL_expgfx, 0x38
got_import objResetTargetArea, 0x3C
got_import objSendMessage, 0x40
got_import func_800267A4, 0x44
got_import sqrtf, 0x48
got_import objGetHit, 0x4C
got_import bitTableSet, 0x50
got_import objSetAnim, 0x54
got_import objAdvanceAnim, 0x58
got_import objDrawModel, 0x5C
got_import objGetAttachPoint, 0x60
got_import objHitsOn, 0x64
got_import objInitHitState, 0x68
dll_gp_relocs
    .word SHkillermushroo_setup
    .word SHkillermushroo_control
    .word SHkillermushroo_print
    .word SHkillermushroo_free
    .word SHkillermushroo_reset
dll_data_relocs
dll_got_end

dll_text

glabel SHkillermushroo_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel SHkillermushroo_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel SHkillermushroo_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x20
/* 0028 */ mtc1   $zero, $f0
/* 002C */ sw     $ra, 0x1C($sp)
/* 0030 */ sw     $gp, 0x18($sp)
/* 0034 */ lw     $a3, 0xB8($a0)
/* 0038 */ addiu  $t8, $zero, 0x708
/* 003C */ swc1   $f0, 0x0($a3)
/* 0040 */ swc1   $f0, 0x2C($a3)
/* 0044 */ lwc1   $f4, 0x8($a0)
/* 0048 */ swc1   $f4, 0xC($a3)
/* 004C */ lhu    $t6, 0x1A($a1)
/* 0050 */ sh     $t6, 0x38($a3)
/* 0054 */ lh     $t7, 0x38($a3)
/* 0058 */ slti   $at, $t7, 0x708
/* 005C */ beql   $at, $zero, .L6C
/* 0060 */ lui    $at, 0x4000
/* 0064 */ sh     $t8, 0x38($a3)
/* 0068 */ lui    $at, 0x4000
.L6C:
/* 006C */ mtc1   $at, $f8
/* 0070 */ lwc1   $f6, 0xC($a1)
/* 0074 */ lw     $v0, 0x64($a0)
/* 0078 */ sub.s  $f10, $f6, $f8
/* 007C */ beqz   $v0, .L90
/* 0080 */ swc1   $f10, 0x10($a0)
/* 0084 */ lw     $t9, 0x30($v0)
/* 0088 */ ori    $t0, $t9, 0x810
/* 008C */ sw     $t0, 0x30($v0)
.L90:
/* 0090 */ bnel   $a2, $zero, .LB8
/* 0094 */ lw     $ra, 0x1C($sp)
/* 0098 */ lw     $t9, GOT_text($gp)
/* 009C */ or     $a1, $a3, $zero
/* 00A0 */ or     $a2, $zero, $zero
/* 00A4 */ addiu  $t9, $t9, %lo(SHkillermushroo_reset)
/* 00A8 */ jalr   $t9
/* 00AC */ nop
/* 00B0 */ lw     $gp, 0x18($sp)
/* 00B4 */ lw     $ra, 0x1C($sp)
.LB8:
/* 00B8 */ addiu  $sp, $sp, 0x20
/* 00BC */ jr     $ra
/* 00C0 */ nop

# export 1
glabel SHkillermushroo_control
/* 00C4 */ lui    $gp, 0x0
/* 00C8 */ ori    $gp, $gp, 0x0
/* 00CC */ nop
/* 00D0 */ addiu  $sp, $sp, -0x88
/* 00D4 */ sw     $s1, 0x2C($sp)
/* 00D8 */ or     $s1, $a0, $zero
/* 00DC */ sw     $ra, 0x34($sp)
/* 00E0 */ sw     $gp, 0x30($sp)
/* 00E4 */ sw     $s0, 0x28($sp)
/* 00E8 */ lw     $t9, GOT_objGetPlayer($gp)
/* 00EC */ lw     $s0, 0xB8($s1)
/* 00F0 */ jalr   $t9
/* 00F4 */ nop
/* 00F8 */ lw     $gp, 0x30($sp)
/* 00FC */ sw     $v0, 0x80($sp)
/* 0100 */ lw     $t6, 0x4C($s1)
/* 0104 */ lw     $t9, GOT_func_80026160($gp)
/* 0108 */ or     $a0, $s1, $zero
/* 010C */ sw     $t6, 0x58($sp)
/* 0110 */ jalr   $t9
/* 0114 */ nop
/* 0118 */ lbu    $t7, 0xAF($s1)
/* 011C */ lw     $gp, 0x30($sp)
/* 0120 */ ori    $t8, $t7, 0x8
/* 0124 */ sb     $t8, 0xAF($s1)
/* 0128 */ lbu    $t9, 0x3B($s0)
/* 012C */ lbu    $t1, 0x3A($s0)
/* 0130 */ ori    $t0, $t9, 0x4
/* 0134 */ sltiu  $at, $t1, 0xB
/* 0138 */ beqz   $at, .L9F0
/* 013C */ sb     $t0, 0x3B($s0)
/* 0140 */ lw     $at, GOT_ro($gp)
/* 0144 */ sll    $t1, $t1, 2
/* 0148 */ addu   $at, $at, $t1
/* 014C */ lw     $t1, %lo(jtbl_0)($at)
/* 0150 */ addu   $t1, $t1, $gp
/* 0154 */ jr     $t1
/* 0158 */ nop
.L15C:
/* 015C */ lw     $t2, 0x34($s0)
/* 0160 */ bnel   $t2, $zero, .L1A4
/* 0164 */ lui    $at, 0x4220
/* 0168 */ lw     $t3, GOT_gDLL_amsfx($gp)
/* 016C */ sw     $zero, 0x10($sp)
/* 0170 */ sw     $zero, 0x14($sp)
/* 0174 */ lw     $t3, 0x0($t3)
/* 0178 */ sw     $zero, 0x18($sp)
/* 017C */ or     $a0, $s1, $zero
/* 0180 */ lw     $t4, 0x0($t3)
/* 0184 */ addiu  $a1, $zero, 0x53B
/* 0188 */ addiu  $a2, $zero, 0x7F
/* 018C */ lw     $t9, 0xC($t4)  # gDLL_amsfx[2]
/* 0190 */ addiu  $a3, $s0, 0x34
/* 0194 */ jalr   $t9
/* 0198 */ nop
/* 019C */ lw     $gp, 0x30($sp)
/* 01A0 */ lui    $at, 0x4220
.L1A4:
/* 01A4 */ mtc1   $at, $f0
/* 01A8 */ lbu    $t5, 0x3B($s0)
/* 01AC */ lui    $at, 0x4020
/* 01B0 */ mtc1   $at, $f4
/* 01B4 */ lw     $at, GOT_D_8008C958($gp)
/* 01B8 */ andi   $t6, $t5, 0xFFFB
/* 01BC */ sb     $t6, 0x3B($s0)
/* 01C0 */ lwc1   $f6, 0x0($at)
/* 01C4 */ lwc1   $f10, 0x2C($s0)
/* 01C8 */ mul.s  $f8, $f4, $f6
/* 01CC */ add.s  $f16, $f10, $f8
/* 01D0 */ swc1   $f16, 0x2C($s0)
/* 01D4 */ lwc1   $f18, 0x2C($s0)
/* 01D8 */ c.lt.s $f0, $f18
/* 01DC */ nop
/* 01E0 */ bc1fl  .L1F0
/* 01E4 */ lbu    $t7, 0x3B($s0)
/* 01E8 */ swc1   $f0, 0x2C($s0)
/* 01EC */ lbu    $t7, 0x3B($s0)
.L1F0:
/* 01F0 */ andi   $t8, $t7, 0x1
/* 01F4 */ bnel   $t8, $zero, .L298
/* 01F8 */ lbu    $t6, 0x3B($s0)
/* 01FC */ lw     $t9, GOT_vec3fDistance($gp)
/* 0200 */ lw     $a1, 0x80($sp)
/* 0204 */ addiu  $a0, $s1, 0x18
/* 0208 */ jalr   $t9
/* 020C */ addiu  $a1, $a1, 0x18
/* 0210 */ lwc1   $f4, 0x2C($s0)
/* 0214 */ lw     $gp, 0x30($sp)
/* 0218 */ lw     $a0, 0x80($sp)
/* 021C */ c.le.s $f0, $f4
/* 0220 */ nop
/* 0224 */ bc1fl  .L298
/* 0228 */ lbu    $t6, 0x3B($s0)
/* 022C */ lw     $t0, 0x68($a0)
/* 0230 */ lw     $t1, 0x0($t0)
/* 0234 */ lw     $t9, 0xAC($t1)
/* 0238 */ jalr   $t9
/* 023C */ nop
/* 0240 */ bnez   $v0, .L294
/* 0244 */ lw     $gp, 0x30($sp)
/* 0248 */ lw     $a0, 0x80($sp)
/* 024C */ lw     $t2, 0x68($a0)
/* 0250 */ lw     $t3, 0x0($t2)
/* 0254 */ lw     $t9, 0xB0($t3)
/* 0258 */ jalr   $t9
/* 025C */ nop
/* 0260 */ bnez   $v0, .L294
/* 0264 */ lw     $gp, 0x30($sp)
/* 0268 */ lw     $t9, GOT_objAddHit($gp)
/* 026C */ lw     $a0, 0x80($sp)
/* 0270 */ or     $a1, $s1, $zero
/* 0274 */ addiu  $a2, $zero, 0x15
/* 0278 */ addiu  $a3, $zero, 0x1
/* 027C */ jalr   $t9
/* 0280 */ sw     $zero, 0x10($sp)
/* 0284 */ lbu    $t4, 0x3B($s0)
/* 0288 */ lw     $gp, 0x30($sp)
/* 028C */ ori    $t5, $t4, 0x1
/* 0290 */ sb     $t5, 0x3B($s0)
.L294:
/* 0294 */ lbu    $t6, 0x3B($s0)
.L298:
/* 0298 */ addiu  $t8, $zero, 0x2
/* 029C */ andi   $t7, $t6, 0x2
/* 02A0 */ beql   $t7, $zero, .L2E0
/* 02A4 */ lwc1   $f10, 0x20($s0)
/* 02A8 */ lw     $a0, 0x34($s0)
/* 02AC */ mtc1   $zero, $f6
/* 02B0 */ sb     $t8, 0x3A($s0)
/* 02B4 */ beqz   $a0, .L2DC
/* 02B8 */ swc1   $f6, 0x0($s0)
/* 02BC */ lw     $t0, GOT_gDLL_amsfx($gp)
/* 02C0 */ lw     $t0, 0x0($t0)
/* 02C4 */ lw     $t1, 0x0($t0)
/* 02C8 */ lw     $t9, 0x1C($t1)  # gDLL_amsfx[6]
/* 02CC */ jalr   $t9
/* 02D0 */ nop
/* 02D4 */ lw     $gp, 0x30($sp)
/* 02D8 */ sw     $zero, 0x34($s0)
.L2DC:
/* 02DC */ lwc1   $f10, 0x20($s0)
.L2E0:
/* 02E0 */ addiu  $v1, $zero, 0x5
/* 02E4 */ swc1   $f10, 0x4C($sp)
/* 02E8 */ lwc1   $f8, 0x24($s0)
/* 02EC */ swc1   $f8, 0x50($sp)
/* 02F0 */ lwc1   $f16, 0x28($s0)
/* 02F4 */ swc1   $f16, 0x54($sp)
.L2F8:
/* 02F8 */ lw     $t3, GOT_gDLL_partfx($gp)
/* 02FC */ addiu  $t2, $zero, -0x1
/* 0300 */ sw     $t2, 0x10($sp)
/* 0304 */ lw     $t3, 0x0($t3)
/* 0308 */ sw     $zero, 0x14($sp)
/* 030C */ sb     $v1, 0x5D($sp)
/* 0310 */ lw     $t4, 0x0($t3)
/* 0314 */ lui    $a3, 0x20
/* 0318 */ ori    $a3, $a3, 0x1
/* 031C */ lw     $t9, 0x8($t4)  # gDLL_partfx[1]
/* 0320 */ or     $a0, $s1, $zero
/* 0324 */ addiu  $a1, $zero, 0x3EB
/* 0328 */ jalr   $t9
/* 032C */ addiu  $a2, $sp, 0x40
/* 0330 */ lbu    $v1, 0x5D($sp)
/* 0334 */ lw     $gp, 0x30($sp)
/* 0338 */ addiu  $v1, $v1, -0x1
/* 033C */ andi   $t5, $v1, 0xFF
/* 0340 */ bnez   $t5, .L2F8
/* 0344 */ or     $v1, $t5, $zero
/* 0348 */ b      .LB64
/* 034C */ nop
.L350:
/* 0350 */ lbu    $t6, 0x3B($s0)
/* 0354 */ andi   $t8, $t6, 0xFFFB
/* 0358 */ andi   $t0, $t8, 0x2
/* 035C */ beqz   $t0, .LB64
/* 0360 */ sb     $t8, 0x3B($s0)
/* 0364 */ lw     $t2, GOT_D_8008C950($gp)
/* 0368 */ lbu    $t1, 0x36($s1)
/* 036C */ lbu    $t2, 0x0($t2)
/* 0370 */ sll    $t3, $t2, 2
/* 0374 */ subu   $v0, $t1, $t3
/* 0378 */ bgez   $v0, .L384
/* 037C */ nop
/* 0380 */ or     $v0, $zero, $zero
.L384:
/* 0384 */ lw     $at, GOT_D_8008C958($gp)
/* 0388 */ sb     $v0, 0x36($s1)
/* 038C */ lh     $t4, 0x38($s0)
/* 0390 */ lwc1   $f18, 0x0($s0)
/* 0394 */ lwc1   $f4, 0x0($at)
/* 0398 */ mtc1   $t4, $f10
/* 039C */ add.s  $f6, $f18, $f4
/* 03A0 */ cvt.s.w $f8, $f10
/* 03A4 */ swc1   $f6, 0x0($s0)
/* 03A8 */ lwc1   $f16, 0x0($s0)
/* 03AC */ c.lt.s $f8, $f16
/* 03B0 */ nop
/* 03B4 */ bc1f   .LB64
/* 03B8 */ nop
/* 03BC */ lw     $t9, GOT_text($gp)
/* 03C0 */ or     $a0, $s1, $zero
/* 03C4 */ or     $a1, $s0, $zero
/* 03C8 */ addiu  $t9, $t9, %lo(SHkillermushroo_reset)
/* 03CC */ jalr   $t9
/* 03D0 */ addiu  $a2, $zero, 0x1
/* 03D4 */ lw     $gp, 0x30($sp)
/* 03D8 */ addiu  $t9, $zero, 0x1
/* 03DC */ b      .LB64
/* 03E0 */ sb     $t9, 0x3A($s0)
.L3E4:
/* 03E4 */ lbu    $t5, 0xAF($s1)
/* 03E8 */ addiu  $t0, $zero, 0x4
/* 03EC */ andi   $t6, $t5, 0xFFF7
/* 03F0 */ sb     $t6, 0xAF($s1)
/* 03F4 */ lbu    $t7, 0x3B($s0)
/* 03F8 */ andi   $t8, $t7, 0x2
/* 03FC */ beqz   $t8, .LB64
/* 0400 */ nop
/* 0404 */ b      .LB64
/* 0408 */ sb     $t0, 0x3A($s0)
.L40C:
/* 040C */ lw     $t2, 0x34($s0)
/* 0410 */ bnel   $t2, $zero, .L454
/* 0414 */ lbu    $t4, 0xAF($s1)
/* 0418 */ lw     $t1, GOT_gDLL_amsfx($gp)
/* 041C */ sw     $zero, 0x10($sp)
/* 0420 */ sw     $zero, 0x14($sp)
/* 0424 */ lw     $t1, 0x0($t1)
/* 0428 */ sw     $zero, 0x18($sp)
/* 042C */ or     $a0, $s1, $zero
/* 0430 */ lw     $t3, 0x0($t1)
/* 0434 */ addiu  $a1, $zero, 0x53B
/* 0438 */ addiu  $a2, $zero, 0x7F
/* 043C */ lw     $t9, 0xC($t3)  # gDLL_amsfx[2]
/* 0440 */ addiu  $a3, $s0, 0x34
/* 0444 */ jalr   $t9
/* 0448 */ nop
/* 044C */ lw     $gp, 0x30($sp)
/* 0450 */ lbu    $t4, 0xAF($s1)
.L454:
/* 0454 */ lui    $at, 0x4020
/* 0458 */ mtc1   $at, $f18
/* 045C */ lw     $at, GOT_D_8008C958($gp)
/* 0460 */ andi   $t5, $t4, 0xFFF7
/* 0464 */ sb     $t5, 0xAF($s1)
/* 0468 */ lwc1   $f4, 0x0($at)
/* 046C */ lwc1   $f10, 0x2C($s0)
/* 0470 */ lbu    $t6, 0x3B($s0)
/* 0474 */ mul.s  $f6, $f18, $f4
/* 0478 */ andi   $t7, $t6, 0x1
/* 047C */ add.s  $f8, $f10, $f6
/* 0480 */ bnez   $t7, .L520
/* 0484 */ swc1   $f8, 0x2C($s0)
/* 0488 */ lw     $t9, GOT_vec3fDistance($gp)
/* 048C */ lw     $a1, 0x80($sp)
/* 0490 */ addiu  $a0, $s1, 0x18
/* 0494 */ jalr   $t9
/* 0498 */ addiu  $a1, $a1, 0x18
/* 049C */ lwc1   $f16, 0x2C($s0)
/* 04A0 */ lw     $gp, 0x30($sp)
/* 04A4 */ lw     $a0, 0x80($sp)
/* 04A8 */ c.le.s $f0, $f16
/* 04AC */ nop
/* 04B0 */ bc1fl  .L524
/* 04B4 */ lui    $at, 0x4220
/* 04B8 */ lw     $t0, 0x68($a0)
/* 04BC */ lw     $t2, 0x0($t0)
/* 04C0 */ lw     $t9, 0xAC($t2)
/* 04C4 */ jalr   $t9
/* 04C8 */ nop
/* 04CC */ bnez   $v0, .L520
/* 04D0 */ lw     $gp, 0x30($sp)
/* 04D4 */ lw     $a0, 0x80($sp)
/* 04D8 */ lw     $t3, 0x68($a0)
/* 04DC */ lw     $t4, 0x0($t3)
/* 04E0 */ lw     $t9, 0xB0($t4)
/* 04E4 */ jalr   $t9
/* 04E8 */ nop
/* 04EC */ bnez   $v0, .L520
/* 04F0 */ lw     $gp, 0x30($sp)
/* 04F4 */ lw     $t9, GOT_objAddHit($gp)
/* 04F8 */ lw     $a0, 0x80($sp)
/* 04FC */ or     $a1, $s1, $zero
/* 0500 */ addiu  $a2, $zero, 0x15
/* 0504 */ addiu  $a3, $zero, 0x1
/* 0508 */ jalr   $t9
/* 050C */ sw     $zero, 0x10($sp)
/* 0510 */ lbu    $t5, 0x3B($s0)
/* 0514 */ lw     $gp, 0x30($sp)
/* 0518 */ ori    $t6, $t5, 0x1
/* 051C */ sb     $t6, 0x3B($s0)
.L520:
/* 0520 */ lui    $at, 0x4220
.L524:
/* 0524 */ mtc1   $at, $f0
/* 0528 */ lwc1   $f18, 0x2C($s0)
/* 052C */ addiu  $t7, $zero, 0x5
/* 0530 */ c.lt.s $f0, $f18
/* 0534 */ nop
/* 0538 */ bc1f   .L544
/* 053C */ nop
/* 0540 */ swc1   $f0, 0x2C($s0)
.L544:
/* 0544 */ lw     $at, GOT_D_8008C958($gp)
/* 0548 */ lwc1   $f4, 0x0($s0)
/* 054C */ lwc1   $f10, 0x0($at)
/* 0550 */ lui    $at, 0x42F0
/* 0554 */ mtc1   $at, $f8
/* 0558 */ add.s  $f6, $f4, $f10
/* 055C */ swc1   $f6, 0x0($s0)
/* 0560 */ lwc1   $f16, 0x0($s0)
/* 0564 */ c.lt.s $f8, $f16
/* 0568 */ nop
/* 056C */ bc1fl  .L5AC
/* 0570 */ lwc1   $f4, 0x20($s0)
/* 0574 */ lw     $a0, 0x34($s0)
/* 0578 */ mtc1   $zero, $f18
/* 057C */ sb     $t7, 0x3A($s0)
/* 0580 */ beqz   $a0, .L5A8
/* 0584 */ swc1   $f18, 0x0($s0)
/* 0588 */ lw     $t8, GOT_gDLL_amsfx($gp)
/* 058C */ lw     $t8, 0x0($t8)
/* 0590 */ lw     $t0, 0x0($t8)
/* 0594 */ lw     $t9, 0x1C($t0)  # gDLL_amsfx[6]
/* 0598 */ jalr   $t9
/* 059C */ nop
/* 05A0 */ lw     $gp, 0x30($sp)
/* 05A4 */ sw     $zero, 0x34($s0)
.L5A8:
/* 05A8 */ lwc1   $f4, 0x20($s0)
.L5AC:
/* 05AC */ addiu  $v1, $zero, 0x5
/* 05B0 */ swc1   $f4, 0x4C($sp)
/* 05B4 */ lwc1   $f10, 0x24($s0)
/* 05B8 */ swc1   $f10, 0x50($sp)
/* 05BC */ lwc1   $f6, 0x28($s0)
/* 05C0 */ swc1   $f6, 0x54($sp)
.L5C4:
/* 05C4 */ lw     $t1, GOT_gDLL_partfx($gp)
/* 05C8 */ addiu  $t2, $zero, -0x1
/* 05CC */ sw     $t2, 0x10($sp)
/* 05D0 */ lw     $t1, 0x0($t1)
/* 05D4 */ sw     $zero, 0x14($sp)
/* 05D8 */ sb     $v1, 0x5D($sp)
/* 05DC */ lw     $t3, 0x0($t1)
/* 05E0 */ lui    $a3, 0x20
/* 05E4 */ ori    $a3, $a3, 0x1
/* 05E8 */ lw     $t9, 0x8($t3)  # gDLL_partfx[1]
/* 05EC */ or     $a0, $s1, $zero
/* 05F0 */ addiu  $a1, $zero, 0x3EB
/* 05F4 */ jalr   $t9
/* 05F8 */ addiu  $a2, $sp, 0x40
/* 05FC */ lbu    $v1, 0x5D($sp)
/* 0600 */ lw     $gp, 0x30($sp)
/* 0604 */ addiu  $v1, $v1, -0x1
/* 0608 */ andi   $t4, $v1, 0xFF
/* 060C */ bnez   $t4, .L5C4
/* 0610 */ or     $v1, $t4, $zero
/* 0614 */ b      .LB64
/* 0618 */ nop
.L61C:
/* 061C */ lbu    $t5, 0xAF($s1)
/* 0620 */ lw     $at, GOT_D_8008C958($gp)
/* 0624 */ andi   $t6, $t5, 0xFFF7
/* 0628 */ sb     $t6, 0xAF($s1)
/* 062C */ lwc1   $f8, 0x0($s0)
/* 0630 */ lwc1   $f16, 0x0($at)
/* 0634 */ lui    $at, 0x4F80
/* 0638 */ add.s  $f18, $f8, $f16
/* 063C */ swc1   $f18, 0x0($s0)
/* 0640 */ lw     $t7, 0x58($sp)
/* 0644 */ lhu    $t8, 0x18($t7)
/* 0648 */ mtc1   $t8, $f4
/* 064C */ bgez   $t8, .L660
/* 0650 */ cvt.s.w $f10, $f4
/* 0654 */ mtc1   $at, $f6
/* 0658 */ nop
/* 065C */ add.s  $f10, $f10, $f6
.L660:
/* 0660 */ lwc1   $f8, 0x0($s0)
/* 0664 */ c.lt.s $f10, $f8
/* 0668 */ nop
/* 066C */ bc1f   .LB64
/* 0670 */ nop
/* 0674 */ lbu    $v0, 0x3B($s0)
/* 0678 */ andi   $t0, $v0, 0x2
/* 067C */ beqz   $t0, .LB64
/* 0680 */ andi   $t2, $v0, 0xFFFE
/* 0684 */ mtc1   $zero, $f16
/* 0688 */ sb     $zero, 0x3A($s0)
/* 068C */ sb     $t2, 0x3B($s0)
/* 0690 */ b      .LB64
/* 0694 */ swc1   $f16, 0x2C($s0)
.L698:
/* 0698 */ lbu    $t1, 0x3B($s0)
/* 069C */ lwc1   $f18, 0x4($s0)
/* 06A0 */ andi   $t3, $t1, 0xFFFB
/* 06A4 */ sb     $t3, 0x3B($s0)
/* 06A8 */ lwc1   $f4, 0x8($s1)
/* 06AC */ c.lt.s $f18, $f4
/* 06B0 */ nop
/* 06B4 */ bc1f   .L6D0
/* 06B8 */ nop
/* 06BC */ lw     $at, GOT_ro($gp)
/* 06C0 */ lwc1   $f6, 0x10($s0)
/* 06C4 */ lwc1   $f10, %lo(ro_2C)($at)
/* 06C8 */ div.s  $f8, $f6, $f10
/* 06CC */ swc1   $f8, 0x10($s0)
.L6D0:
/* 06D0 */ lw     $at, GOT_ro($gp)
/* 06D4 */ lwc1   $f0, 0x10($s0)
/* 06D8 */ lwc1   $f16, %lo(ro_30)($at)
/* 06DC */ c.lt.s $f0, $f16
/* 06E0 */ nop
/* 06E4 */ bc1f   .L6FC
/* 06E8 */ nop
/* 06EC */ mtc1   $zero, $f18
/* 06F0 */ nop
/* 06F4 */ swc1   $f18, 0x10($s0)
/* 06F8 */ lwc1   $f0, 0x10($s0)
.L6FC:
/* 06FC */ lw     $at, GOT_D_8008C958($gp)
/* 0700 */ lwc1   $f4, 0x0($s0)
/* 0704 */ lwc1   $f6, 0x0($at)
/* 0708 */ lw     $at, GOT_D_8008C958($gp)
/* 070C */ add.s  $f10, $f4, $f6
/* 0710 */ swc1   $f10, 0x0($s0)
/* 0714 */ lwc1   $f16, 0x0($at)
/* 0718 */ lwc1   $f8, 0x8($s1)
/* 071C */ mul.s  $f18, $f0, $f16
/* 0720 */ add.s  $f4, $f8, $f18
/* 0724 */ swc1   $f4, 0x8($s1)
/* 0728 */ lwc1   $f10, 0x0($s0)
/* 072C */ lwc1   $f6, 0x8($s0)
/* 0730 */ c.lt.s $f6, $f10
/* 0734 */ nop
/* 0738 */ bc1f   .LB64
/* 073C */ nop
/* 0740 */ b      .LB64
/* 0744 */ sb     $zero, 0x3A($s0)
.L748:
/* 0748 */ lwc1   $f0, 0x0($s0)
/* 074C */ mtc1   $zero, $f16
/* 0750 */ or     $a0, $s1, $zero
/* 0754 */ addiu  $a1, $zero, 0x19
/* 0758 */ c.le.s $f0, $f16
/* 075C */ addiu  $t9, $zero, 0x6
/* 0760 */ bc1f   .L7E4
/* 0764 */ nop
/* 0768 */ sw     $t9, 0x14($sp)
/* 076C */ lw     $t9, GOT_objSetTargetArea($gp)
/* 0770 */ or     $a2, $zero, $zero
/* 0774 */ or     $a3, $zero, $zero
/* 0778 */ jalr   $t9
/* 077C */ sw     $zero, 0x10($sp)
/* 0780 */ lw     $gp, 0x30($sp)
/* 0784 */ sw     $zero, 0x10($sp)
/* 0788 */ sw     $zero, 0x14($sp)
/* 078C */ lw     $t4, GOT_gDLL_amsfx($gp)
/* 0790 */ sw     $zero, 0x18($sp)
/* 0794 */ or     $a0, $s1, $zero
/* 0798 */ lw     $t4, 0x0($t4)
/* 079C */ addiu  $a1, $zero, 0x745
/* 07A0 */ addiu  $a2, $zero, 0x7F
/* 07A4 */ lw     $t5, 0x0($t4)
/* 07A8 */ addiu  $a3, $s0, 0x34
/* 07AC */ lw     $t9, 0xC($t5)  # gDLL_amsfx[2]
/* 07B0 */ jalr   $t9
/* 07B4 */ nop
/* 07B8 */ lw     $gp, 0x30($sp)
/* 07BC */ addiu  $a0, $zero, 0xF0
/* 07C0 */ addiu  $a1, $zero, 0x12C
/* 07C4 */ lw     $t9, GOT_mathRnd($gp)
/* 07C8 */ jalr   $t9
/* 07CC */ nop
/* 07D0 */ mtc1   $v0, $f8
/* 07D4 */ lw     $gp, 0x30($sp)
/* 07D8 */ cvt.s.w $f18, $f8
/* 07DC */ swc1   $f18, 0x0($s0)
/* 07E0 */ lwc1   $f0, 0x0($s0)
.L7E4:
/* 07E4 */ lw     $at, GOT_D_8008C958($gp)
/* 07E8 */ mtc1   $zero, $f10
/* 07EC */ lwc1   $f4, 0x0($at)
/* 07F0 */ sub.s  $f6, $f0, $f4
/* 07F4 */ swc1   $f6, 0x0($s0)
/* 07F8 */ lwc1   $f16, 0x0($s0)
/* 07FC */ c.le.s $f16, $f10
/* 0800 */ nop
/* 0804 */ bc1f   .L874
/* 0808 */ nop
/* 080C */ lw     $t6, GOT_gDLL_expgfx($gp)
/* 0810 */ or     $a0, $s1, $zero
/* 0814 */ lw     $t6, 0x0($t6)
/* 0818 */ lw     $t7, 0x0($t6)
/* 081C */ lw     $t9, 0x14($t7)  # gDLL_expgfx[4]
/* 0820 */ jalr   $t9
/* 0824 */ nop
/* 0828 */ lw     $gp, 0x30($sp)
/* 082C */ sb     $zero, 0x3A($s0)
/* 0830 */ or     $a0, $s1, $zero
/* 0834 */ lw     $t9, GOT_objResetTargetArea($gp)
/* 0838 */ jalr   $t9
/* 083C */ nop
/* 0840 */ lw     $a0, 0x34($s0)
/* 0844 */ lw     $gp, 0x30($sp)
/* 0848 */ beqz   $a0, .LB64
/* 084C */ nop
/* 0850 */ lw     $t8, GOT_gDLL_amsfx($gp)
/* 0854 */ lw     $t8, 0x0($t8)
/* 0858 */ lw     $t0, 0x0($t8)
/* 085C */ lw     $t9, 0x1C($t0)  # gDLL_amsfx[6]
/* 0860 */ jalr   $t9
/* 0864 */ nop
/* 0868 */ lw     $gp, 0x30($sp)
/* 086C */ b      .LB64
/* 0870 */ sw     $zero, 0x34($s0)
.L874:
/* 0874 */ lw     $at, GOT_D_8008C958($gp)
/* 0878 */ lwc1   $f8, 0x30($s0)
/* 087C */ mtc1   $zero, $f6
/* 0880 */ lwc1   $f18, 0x0($at)
/* 0884 */ lui    $at, 0x4160
/* 0888 */ addiu  $t2, $zero, -0x1
/* 088C */ sub.s  $f4, $f8, $f18
/* 0890 */ swc1   $f4, 0x30($s0)
/* 0894 */ lwc1   $f10, 0x30($s0)
/* 0898 */ c.le.s $f10, $f6
/* 089C */ nop
/* 08A0 */ bc1fl  .L900
/* 08A4 */ lbu    $t4, 0xAF($s1)
/* 08A8 */ mtc1   $at, $f16
/* 08AC */ lw     $t1, GOT_gDLL_partfx($gp)
/* 08B0 */ lui    $at, 0x41C8
/* 08B4 */ mtc1   $at, $f8
/* 08B8 */ lw     $t1, 0x0($t1)
/* 08BC */ sw     $t2, 0x10($sp)
/* 08C0 */ sw     $zero, 0x14($sp)
/* 08C4 */ swc1   $f16, 0x4C($sp)
/* 08C8 */ swc1   $f8, 0x50($sp)
/* 08CC */ lw     $t3, 0x0($t1)
/* 08D0 */ or     $a0, $s1, $zero
/* 08D4 */ addiu  $a1, $zero, 0x51D
/* 08D8 */ lw     $t9, 0x8($t3)  # gDLL_partfx[1]
/* 08DC */ addiu  $a2, $sp, 0x40
/* 08E0 */ addiu  $a3, $zero, 0x2
/* 08E4 */ jalr   $t9
/* 08E8 */ nop
/* 08EC */ lui    $at, 0x41A0
/* 08F0 */ mtc1   $at, $f18
/* 08F4 */ lw     $gp, 0x30($sp)
/* 08F8 */ swc1   $f18, 0x30($s0)
/* 08FC */ lbu    $t4, 0xAF($s1)
.L900:
/* 0900 */ lw     $a0, 0x80($sp)
/* 0904 */ lui    $a1, 0x7
/* 0908 */ andi   $t5, $t4, 0x1
/* 090C */ beql   $t5, $zero, .L960
/* 0910 */ lbu    $t0, 0xAF($s1)
/* 0914 */ lw     $t9, GOT_objSendMessage($gp)
/* 0918 */ ori    $a1, $a1, 0xA
/* 091C */ or     $a2, $s1, $zero
/* 0920 */ jalr   $t9
/* 0924 */ addiu  $a3, $zero, 0x119
/* 0928 */ lw     $a0, 0x34($s0)
/* 092C */ lw     $gp, 0x30($sp)
/* 0930 */ addiu  $t6, $zero, 0xA
/* 0934 */ beqz   $a0, .L95C
/* 0938 */ sb     $t6, 0x3A($s0)
/* 093C */ lw     $t7, GOT_gDLL_amsfx($gp)
/* 0940 */ lw     $t7, 0x0($t7)
/* 0944 */ lw     $t8, 0x0($t7)
/* 0948 */ lw     $t9, 0x1C($t8)  # gDLL_amsfx[6]
/* 094C */ jalr   $t9
/* 0950 */ nop
/* 0954 */ lw     $gp, 0x30($sp)
/* 0958 */ sw     $zero, 0x34($s0)
.L95C:
/* 095C */ lbu    $t0, 0xAF($s1)
.L960:
/* 0960 */ andi   $t2, $t0, 0xFFF7
/* 0964 */ b      .LB64
/* 0968 */ sb     $t2, 0xAF($s1)
.L96C:
/* 096C */ lw     $t9, GOT_func_800267A4($gp)
/* 0970 */ or     $a0, $s1, $zero
/* 0974 */ jalr   $t9
/* 0978 */ nop
/* 097C */ lw     $gp, 0x30($sp)
/* 0980 */ lh     $t1, 0x38($s0)
/* 0984 */ lwc1   $f4, 0x0($s0)
/* 0988 */ lw     $at, GOT_D_8008C958($gp)
/* 098C */ mtc1   $t1, $f16
/* 0990 */ lwc1   $f6, 0x0($at)
/* 0994 */ cvt.s.w $f8, $f16
/* 0998 */ add.s  $f10, $f4, $f6
/* 099C */ swc1   $f10, 0x0($s0)
/* 09A0 */ lwc1   $f18, 0x0($s0)
/* 09A4 */ c.lt.s $f8, $f18
/* 09A8 */ nop
/* 09AC */ bc1f   .LB64
/* 09B0 */ nop
/* 09B4 */ lw     $t9, GOT_text($gp)
/* 09B8 */ or     $a0, $s1, $zero
/* 09BC */ or     $a1, $s0, $zero
/* 09C0 */ addiu  $t9, $t9, %lo(SHkillermushroo_reset)
/* 09C4 */ jalr   $t9
/* 09C8 */ addiu  $a2, $zero, 0x1
/* 09CC */ lw     $gp, 0x30($sp)
/* 09D0 */ addiu  $t3, $zero, 0x1
/* 09D4 */ sb     $t3, 0x3A($s0)
/* 09D8 */ lw     $t9, GOT_objResetTargetArea($gp)
/* 09DC */ or     $a0, $s1, $zero
/* 09E0 */ jalr   $t9
/* 09E4 */ nop
/* 09E8 */ b      .LB64
/* 09EC */ lw     $gp, 0x30($sp)
.L9F0:
/* 09F0 */ lbu    $t4, 0xAF($s1)
/* 09F4 */ lw     $v0, 0x80($sp)
/* 09F8 */ lwc1   $f6, 0xC($s1)
/* 09FC */ andi   $t5, $t4, 0xFFF7
/* 0A00 */ sb     $t5, 0xAF($s1)
/* 0A04 */ lwc1   $f4, 0xC($v0)
/* 0A08 */ lwc1   $f16, 0x10($s1)
/* 0A0C */ lwc1   $f10, 0x10($v0)
/* 0A10 */ sub.s  $f0, $f4, $f6
/* 0A14 */ lwc1   $f18, 0x14($s1)
/* 0A18 */ lwc1   $f8, 0x14($v0)
/* 0A1C */ sub.s  $f2, $f10, $f16
/* 0A20 */ mul.s  $f4, $f0, $f0
/* 0A24 */ lw     $t9, GOT_sqrtf($gp)
/* 0A28 */ sub.s  $f14, $f8, $f18
/* 0A2C */ mul.s  $f6, $f2, $f2
/* 0A30 */ add.s  $f10, $f4, $f6
/* 0A34 */ mul.s  $f16, $f14, $f14
/* 0A38 */ jalr   $t9
/* 0A3C */ add.s  $f12, $f10, $f16
/* 0A40 */ cfc1   $t6, $31
/* 0A44 */ addiu  $t7, $zero, 0x1
/* 0A48 */ ctc1   $t7, $31
/* 0A4C */ lw     $gp, 0x30($sp)
/* 0A50 */ lw     $t9, 0x58($sp)
/* 0A54 */ cvt.w.s $f8, $f0
/* 0A58 */ lui    $at, 0x4F00
/* 0A5C */ lw     $a0, 0x80($sp)
/* 0A60 */ cfc1   $t7, $31
/* 0A64 */ nop
/* 0A68 */ andi   $t7, $t7, 0x78
/* 0A6C */ beql   $t7, $zero, .LABC
/* 0A70 */ mfc1   $t7, $f8
/* 0A74 */ mtc1   $at, $f8
/* 0A78 */ addiu  $t7, $zero, 0x1
/* 0A7C */ sub.s  $f8, $f0, $f8
/* 0A80 */ ctc1   $t7, $31
/* 0A84 */ nop
/* 0A88 */ cvt.w.s $f8, $f8
/* 0A8C */ cfc1   $t7, $31
/* 0A90 */ nop
/* 0A94 */ andi   $t7, $t7, 0x78
/* 0A98 */ bnez   $t7, .LAB0
/* 0A9C */ nop
/* 0AA0 */ mfc1   $t7, $f8
/* 0AA4 */ lui    $at, 0x8000
/* 0AA8 */ b      .LAC8
/* 0AAC */ or     $t7, $t7, $at
.LAB0:
/* 0AB0 */ b      .LAC8
/* 0AB4 */ addiu  $t7, $zero, -0x1
/* 0AB8 */ mfc1   $t7, $f8
.LABC:
/* 0ABC */ nop
/* 0AC0 */ bltz   $t7, .LAB0
/* 0AC4 */ nop
.LAC8:
/* 0AC8 */ lbu    $t0, 0x1E($t9)
/* 0ACC */ andi   $t8, $t7, 0xFFFF
/* 0AD0 */ ctc1   $t6, $31
/* 0AD4 */ slt    $at, $t8, $t0
/* 0AD8 */ beqz   $at, .LB64
/* 0ADC */ nop
/* 0AE0 */ lw     $t2, 0x68($a0)
/* 0AE4 */ lw     $t1, 0x0($t2)
/* 0AE8 */ lw     $t9, 0xE4($t1)
/* 0AEC */ jalr   $t9
/* 0AF0 */ nop
/* 0AF4 */ lw     $gp, 0x30($sp)
/* 0AF8 */ addiu  $t5, $zero, 0x3
/* 0AFC */ lw     $at, GOT_ro($gp)
/* 0B00 */ lwc1   $f18, %lo(ro_34)($at)
/* 0B04 */ c.le.s $f18, $f0
/* 0B08 */ nop
/* 0B0C */ bc1f   .LB64
/* 0B10 */ nop
/* 0B14 */ lbu    $t3, 0x3B($s0)
/* 0B18 */ mtc1   $zero, $f4
/* 0B1C */ lw     $t6, GOT_gDLL_amsfx($gp)
/* 0B20 */ andi   $t4, $t3, 0xFFFE
/* 0B24 */ sb     $t4, 0x3B($s0)
/* 0B28 */ sb     $t5, 0x3A($s0)
/* 0B2C */ swc1   $f4, 0x0($s0)
/* 0B30 */ lw     $t6, 0x0($t6)
/* 0B34 */ sw     $zero, 0x18($sp)
/* 0B38 */ sw     $zero, 0x14($sp)
/* 0B3C */ sw     $zero, 0x10($sp)
/* 0B40 */ lw     $t7, 0x0($t6)
/* 0B44 */ or     $a0, $s1, $zero
/* 0B48 */ addiu  $a1, $zero, 0x53A
/* 0B4C */ lw     $t9, 0xC($t7)  # gDLL_amsfx[2]
/* 0B50 */ addiu  $a2, $zero, 0x7F
/* 0B54 */ or     $a3, $zero, $zero
/* 0B58 */ jalr   $t9
/* 0B5C */ nop
/* 0B60 */ lw     $gp, 0x30($sp)
.LB64:
/* 0B64 */ lw     $t9, GOT_objGetHit($gp)
/* 0B68 */ or     $a0, $s1, $zero
/* 0B6C */ addiu  $a1, $sp, 0x7C
/* 0B70 */ addiu  $a2, $sp, 0x78
/* 0B74 */ jalr   $t9
/* 0B78 */ addiu  $a3, $sp, 0x74
/* 0B7C */ beqz   $v0, .LC38
/* 0B80 */ lw     $gp, 0x30($sp)
/* 0B84 */ lbu    $t8, 0x3B($s0)
/* 0B88 */ andi   $t0, $t8, 0x4
/* 0B8C */ beql   $t0, $zero, .LC3C
/* 0B90 */ lbu    $v1, 0x3A($s0)
/* 0B94 */ lw     $t2, GOT_gDLL_amsfx($gp)
/* 0B98 */ sw     $zero, 0x10($sp)
/* 0B9C */ sw     $zero, 0x14($sp)
/* 0BA0 */ lw     $t2, 0x0($t2)
/* 0BA4 */ sw     $zero, 0x18($sp)
/* 0BA8 */ or     $a0, $s1, $zero
/* 0BAC */ lw     $t1, 0x0($t2)
/* 0BB0 */ addiu  $a1, $zero, 0x744
/* 0BB4 */ addiu  $a2, $zero, 0x7F
/* 0BB8 */ lw     $t9, 0xC($t1)  # gDLL_amsfx[2]
/* 0BBC */ or     $a3, $zero, $zero
/* 0BC0 */ jalr   $t9
/* 0BC4 */ nop
/* 0BC8 */ lbu    $t3, 0x3B($s0)
/* 0BCC */ lw     $gp, 0x30($sp)
/* 0BD0 */ addiu  $at, $zero, -0x1
/* 0BD4 */ andi   $t4, $t3, 0xFFFE
/* 0BD8 */ sb     $t4, 0x3B($s0)
/* 0BDC */ lw     $t5, 0x58($sp)
/* 0BE0 */ lh     $a0, 0x1C($t5)
/* 0BE4 */ beql   $a0, $at, .LC04
/* 0BE8 */ lw     $a0, 0x34($s0)
/* 0BEC */ lw     $t9, GOT_bitTableSet($gp)
/* 0BF0 */ addiu  $a1, $zero, 0x1
/* 0BF4 */ jalr   $t9
/* 0BF8 */ nop
/* 0BFC */ lw     $gp, 0x30($sp)
/* 0C00 */ lw     $a0, 0x34($s0)
.LC04:
/* 0C04 */ mtc1   $zero, $f6
/* 0C08 */ addiu  $t6, $zero, 0x9
/* 0C0C */ sb     $t6, 0x3A($s0)
/* 0C10 */ beqz   $a0, .LC38
/* 0C14 */ swc1   $f6, 0x0($s0)
/* 0C18 */ lw     $t7, GOT_gDLL_amsfx($gp)
/* 0C1C */ lw     $t7, 0x0($t7)
/* 0C20 */ lw     $t8, 0x0($t7)
/* 0C24 */ lw     $t9, 0x1C($t8)  # gDLL_amsfx[6]
/* 0C28 */ jalr   $t9
/* 0C2C */ nop
/* 0C30 */ lw     $gp, 0x30($sp)
/* 0C34 */ sw     $zero, 0x34($s0)
.LC38:
/* 0C38 */ lbu    $v1, 0x3A($s0)
.LC3C:
/* 0C3C */ lw     $t2, GOT_data($gp)
/* 0C40 */ lh     $t3, 0xA0($s1)
/* 0C44 */ sll    $t0, $v1, 1
/* 0C48 */ addiu  $t2, $t2, %lo(data_0)
/* 0C4C */ addu   $t1, $t0, $t2
/* 0C50 */ lh     $a1, 0x0($t1)
/* 0C54 */ beq    $t3, $a1, .LC78
/* 0C58 */ nop
/* 0C5C */ lw     $t9, GOT_objSetAnim($gp)
/* 0C60 */ or     $a0, $s1, $zero
/* 0C64 */ addiu  $a2, $zero, 0x0
/* 0C68 */ jalr   $t9
/* 0C6C */ or     $a3, $zero, $zero
/* 0C70 */ lw     $gp, 0x30($sp)
/* 0C74 */ lbu    $v1, 0x3A($s0)
.LC78:
/* 0C78 */ lw     $t5, GOT_data($gp)
/* 0C7C */ lw     $t9, GOT_objAdvanceAnim($gp)
/* 0C80 */ lw     $a2, GOT_D_8008C958($gp)
/* 0C84 */ sll    $t4, $v1, 2
/* 0C88 */ addiu  $t5, $t5, %lo(data_18)
/* 0C8C */ addu   $t6, $t4, $t5
/* 0C90 */ lw     $a1, 0x0($t6)
/* 0C94 */ or     $a0, $s1, $zero
/* 0C98 */ or     $a3, $zero, $zero
/* 0C9C */ jalr   $t9
/* 0CA0 */ lw     $a2, 0x0($a2)
/* 0CA4 */ beqz   $v0, .LCBC
/* 0CA8 */ lw     $gp, 0x30($sp)
/* 0CAC */ lbu    $t7, 0x3B($s0)
/* 0CB0 */ ori    $t8, $t7, 0x2
/* 0CB4 */ b      .LCC8
/* 0CB8 */ sb     $t8, 0x3B($s0)
.LCBC:
/* 0CBC */ lbu    $t9, 0x3B($s0)
/* 0CC0 */ andi   $t0, $t9, 0xFFFD
/* 0CC4 */ sb     $t0, 0x3B($s0)
.LCC8:
/* 0CC8 */ lw     $ra, 0x34($sp)
/* 0CCC */ lw     $s0, 0x28($sp)
/* 0CD0 */ lw     $s1, 0x2C($sp)
/* 0CD4 */ jr     $ra
/* 0CD8 */ addiu  $sp, $sp, 0x88

# export 2
glabel SHkillermushroo_update
/* 0CDC */ sw     $a0, 0x0($sp)
/* 0CE0 */ jr     $ra
/* 0CE4 */ nop

# export 3
glabel SHkillermushroo_print
/* 0CE8 */ lui    $gp, 0x0
/* 0CEC */ ori    $gp, $gp, 0x0
/* 0CF0 */ nop
/* 0CF4 */ addiu  $sp, $sp, -0x30
/* 0CF8 */ sw     $ra, 0x24($sp)
/* 0CFC */ sw     $gp, 0x20($sp)
/* 0D00 */ lb     $t6, 0x47($sp)
/* 0D04 */ lw     $v0, 0xB8($a0)
/* 0D08 */ lw     $t7, 0x40($sp)
/* 0D0C */ beqz   $t6, .LD60
/* 0D10 */ lui    $at, 0x3F80
/* 0D14 */ lw     $t9, GOT_objDrawModel($gp)
/* 0D18 */ mtc1   $at, $f4
/* 0D1C */ sw     $t7, 0x10($sp)
/* 0D20 */ sw     $v0, 0x2C($sp)
/* 0D24 */ sw     $a0, 0x30($sp)
/* 0D28 */ jalr   $t9
/* 0D2C */ swc1   $f4, 0x14($sp)
/* 0D30 */ lw     $gp, 0x20($sp)
/* 0D34 */ lw     $v0, 0x2C($sp)
/* 0D38 */ lw     $a0, 0x30($sp)
/* 0D3C */ lw     $t9, GOT_objGetAttachPoint($gp)
/* 0D40 */ addiu  $t8, $v0, 0x28
/* 0D44 */ sw     $t8, 0x10($sp)
/* 0D48 */ or     $a1, $zero, $zero
/* 0D4C */ sw     $zero, 0x14($sp)
/* 0D50 */ addiu  $a2, $v0, 0x20
/* 0D54 */ jalr   $t9
/* 0D58 */ addiu  $a3, $v0, 0x24
/* 0D5C */ lw     $gp, 0x20($sp)
.LD60:
/* 0D60 */ lw     $ra, 0x24($sp)
/* 0D64 */ addiu  $sp, $sp, 0x30
/* 0D68 */ jr     $ra
/* 0D6C */ nop

# export 4
glabel SHkillermushroo_free
/* 0D70 */ lui    $gp, 0x0
/* 0D74 */ ori    $gp, $gp, 0x0
/* 0D78 */ nop
/* 0D7C */ addiu  $sp, $sp, -0x20
/* 0D80 */ sw     $ra, 0x1C($sp)
/* 0D84 */ sw     $gp, 0x18($sp)
/* 0D88 */ sw     $a1, 0x24($sp)
/* 0D8C */ lw     $t6, GOT_gDLL_expgfx($gp)
/* 0D90 */ lw     $t6, 0x0($t6)
/* 0D94 */ lw     $t7, 0x0($t6)
/* 0D98 */ lw     $t9, 0x14($t7)  # gDLL_expgfx[4]
/* 0D9C */ jalr   $t9
/* 0DA0 */ nop
/* 0DA4 */ lw     $gp, 0x18($sp)
/* 0DA8 */ lw     $ra, 0x1C($sp)
/* 0DAC */ addiu  $sp, $sp, 0x20
/* 0DB0 */ jr     $ra
/* 0DB4 */ nop

# export 5
glabel SHkillermushroo_getModelFlags
/* 0DB8 */ lw     $v1, 0x4C($a0)
/* 0DBC */ lbu    $v0, 0x1F($v1)
/* 0DC0 */ sll    $t6, $v0, 11
/* 0DC4 */ ori    $v0, $t6, 0x400
/* 0DC8 */ jr     $ra
/* 0DCC */ nop

# export 6
glabel SHkillermushroo_getStateSize
/* 0DD0 */ sw     $a0, 0x0($sp)
/* 0DD4 */ sw     $a1, 0x4($sp)
/* 0DD8 */ addiu  $v0, $zero, 0x40
/* 0DDC */ jr     $ra
/* 0DE0 */ nop

# Back to the placement with a random tilt; small, for growing again.
glabel SHkillermushroo_reset
/* 0DE4 */ lui    $gp, 0x0
/* 0DE8 */ ori    $gp, $gp, 0x0
/* 0DEC */ nop
/* 0DF0 */ addiu  $sp, $sp, -0x30
/* 0DF4 */ sw     $s1, 0x1C($sp)
/* 0DF8 */ sw     $s0, 0x18($sp)
/* 0DFC */ or     $s0, $a0, $zero
/* 0E00 */ or     $s1, $a1, $zero
/* 0E04 */ sw     $ra, 0x24($sp)
/* 0E08 */ sw     $gp, 0x20($sp)
/* 0E0C */ sw     $a2, 0x38($sp)
/* 0E10 */ lw     $t9, GOT_mathRnd($gp)
/* 0E14 */ lw     $t6, 0x4C($s0)
/* 0E18 */ addiu  $a0, $zero, -0x5DC
/* 0E1C */ addiu  $a1, $zero, 0x5DC
/* 0E20 */ jalr   $t9
/* 0E24 */ sw     $t6, 0x2C($sp)
/* 0E28 */ lw     $gp, 0x20($sp)
/* 0E2C */ sh     $v0, 0x4($s0)
/* 0E30 */ addiu  $a0, $zero, -0x5DC
/* 0E34 */ lw     $t9, GOT_mathRnd($gp)
/* 0E38 */ addiu  $a1, $zero, 0x5DC
/* 0E3C */ jalr   $t9
/* 0E40 */ nop
/* 0E44 */ lw     $gp, 0x20($sp)
/* 0E48 */ sh     $v0, 0x2($s0)
/* 0E4C */ addiu  $a0, $zero, -0x5DC
/* 0E50 */ lw     $t9, GOT_mathRnd($gp)
/* 0E54 */ addiu  $a1, $zero, 0x5DC
/* 0E58 */ jalr   $t9
/* 0E5C */ nop
/* 0E60 */ lw     $v1, 0x2C($sp)
/* 0E64 */ lh     $t8, 0x6($s0)
/* 0E68 */ lw     $gp, 0x20($sp)
/* 0E6C */ addiu  $t7, $zero, 0xFF
/* 0E70 */ andi   $t9, $t8, 0xBFFF
/* 0E74 */ sh     $v0, 0x0($s0)
/* 0E78 */ sb     $t7, 0x36($s0)
/* 0E7C */ sh     $t9, 0x6($s0)
/* 0E80 */ lwc1   $f4, 0x8($v1)
/* 0E84 */ swc1   $f4, 0xC($s0)
/* 0E88 */ lwc1   $f6, 0xC($v1)
/* 0E8C */ swc1   $f6, 0x10($s0)
/* 0E90 */ lwc1   $f8, 0x10($v1)
/* 0E94 */ swc1   $f8, 0x14($s0)
/* 0E98 */ lw     $t0, 0x38($sp)
/* 0E9C */ beqz   $t0, .LF2C
/* 0EA0 */ nop
/* 0EA4 */ lw     $at, GOT_ro($gp)
/* 0EA8 */ mtc1   $zero, $f16
/* 0EAC */ or     $a0, $zero, $zero
/* 0EB0 */ lwc1   $f10, %lo(ro_38)($at)
/* 0EB4 */ addiu  $a1, $zero, 0x64
/* 0EB8 */ swc1   $f10, 0x8($s0)
/* 0EBC */ swc1   $f16, 0x0($s1)
/* 0EC0 */ lw     $t9, GOT_mathRnd($gp)
/* 0EC4 */ jalr   $t9
/* 0EC8 */ nop
/* 0ECC */ mtc1   $v0, $f18
/* 0ED0 */ lui    $at, 0x4348
/* 0ED4 */ mtc1   $at, $f6
/* 0ED8 */ cvt.s.w $f4, $f18
/* 0EDC */ lw     $gp, 0x20($sp)
/* 0EE0 */ addiu  $a0, $zero, -0x64
/* 0EE4 */ addiu  $a1, $zero, 0x64
/* 0EE8 */ add.s  $f8, $f4, $f6
/* 0EEC */ swc1   $f8, 0x8($s1)
/* 0EF0 */ lw     $t9, GOT_mathRnd($gp)
/* 0EF4 */ jalr   $t9
/* 0EF8 */ nop
/* 0EFC */ lw     $gp, 0x20($sp)
/* 0F00 */ mtc1   $v0, $f10
/* 0F04 */ lwc1   $f6, 0xC($s1)
/* 0F08 */ lw     $at, GOT_ro($gp)
/* 0F0C */ cvt.s.w $f16, $f10
/* 0F10 */ lwc1   $f8, 0x8($s1)
/* 0F14 */ lwc1   $f18, %lo(ro_3C)($at)
/* 0F18 */ mul.s  $f4, $f16, $f18
/* 0F1C */ add.s  $f0, $f4, $f6
/* 0F20 */ div.s  $f10, $f0, $f8
/* 0F24 */ swc1   $f0, 0x4($s1)
/* 0F28 */ swc1   $f10, 0x10($s1)
.LF2C:
/* 0F2C */ lw     $t9, GOT_objHitsOn($gp)
/* 0F30 */ or     $a0, $s0, $zero
/* 0F34 */ jalr   $t9
/* 0F38 */ nop
/* 0F3C */ lw     $gp, 0x20($sp)
/* 0F40 */ or     $a0, $s0, $zero
/* 0F44 */ lw     $t9, GOT_objInitHitState($gp)
/* 0F48 */ jalr   $t9
/* 0F4C */ nop
/* 0F50 */ lw     $gp, 0x20($sp)
/* 0F54 */ lw     $ra, 0x24($sp)
/* 0F58 */ lw     $s0, 0x18($sp)
/* 0F5C */ lw     $s1, 0x1C($sp)
/* 0F60 */ jr     $ra
/* 0F64 */ addiu  $sp, $sp, 0x30
/* 0F68 */ nop
/* 0F6C */ nop

dll_rodata
jtbl_0:
    .gpword .L9F0
    .gpword .L698
    .gpword .L350
    .gpword .L3E4
    .gpword .L40C
    .gpword .L61C
    .gpword .L15C
    .gpword .L9F0
    .gpword .L9F0
    .gpword .L748
    .gpword .L96C
ro_2C:
    .word 0x3F8CCCCD  # 1.1f
ro_30:
    .word 0x3727C5AC  # 1e-05f
ro_34:
    .word 0x3F0A3D71  # 0.54f
ro_38:
    .word 0x3727C5AC  # 1e-05f
ro_3C:
    .word 0x3A83126F  # 0.001f

dll_data
data_0:
    .word 0x00000000
    .word 0x00040001
    .word 0x00020003
    .word 0x00050006
    .word 0x00060009
    .word 0x00000000
data_18:
    .word 0x00000000
    .word 0x00000000
    .word 0x3C03126F  # 0.008f
    .word 0x3CCCCCCD  # 0.025f
    .word 0x3C9374BC  # 0.018f
    .word 0x3C75C28F  # 0.015f
    .word 0x3BC49BA6  # 0.006f
    .word 0x3C03126F  # 0.008f
    .word 0x3BA3D70A  # 0.005f
    .word 0x3C449BA6  # 0.012f
    .word 0x3BA3D70A  # 0.005f
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
