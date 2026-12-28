# DLL 631 (id 0x81A6): VFPDragBreath (objects: VFPDragBreath, VFPDragHead)
# text 0xB70, rodata 0x0, data 0x30, bss 0x0
.include "dll.inc"

dll_header 7, 1, 1
dll_ctor   VFPDragBreath_ctor
dll_dtor   VFPDragBreath_dtor
dll_export VFPDragBreath_setup  # 0
dll_export VFPDragBreath_control  # 1
dll_export VFPDragBreath_update  # 2
dll_export VFPDragBreath_print  # 3
dll_export VFPDragBreath_free  # 4
dll_export VFPDragBreath_getModelFlags  # 5
dll_export VFPDragBreath_getStateSize  # 6
dll_header_end

dll_got
got_import objSetAttack, 0x10
got_import dllLoad, 0x14
got_import gDLL_expgfx, 0x18
got_import gDLL_modgfx, 0x1C
got_import dllFree, 0x20
got_import D_8008C958, 0x24
got_import bitTableGet, 0x28
got_import mathRnd, 0x2C
got_import gDLL_partfx, 0x30
got_import objNewPlacement, 0x34
got_import gDLL_amsfx, 0x38
got_import objSetupObject, 0x3C
got_import vec3fRotate, 0x40
got_import objGetHit, 0x44
got_import bitTableSet, 0x48
got_import objFreeObject, 0x4C
dll_gp_relocs
    .word VFPDragBreath_setup
    .word VFPDragBreath_control
    .word VFPDragBreath_free
    .word VFPDragBreath_controlHead
    .word VFPDragBreath_controlHitSwitch
    .word VFPDragBreath_controlShot
    .word VFPDragBreath_controlHeadPattern
dll_data_relocs
dll_got_end

dll_text

glabel VFPDragBreath_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel VFPDragBreath_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel VFPDragBreath_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x30
/* 0028 */ sw     $s1, 0x1C($sp)
/* 002C */ sw     $s0, 0x18($sp)
/* 0030 */ or     $s0, $a0, $zero
/* 0034 */ or     $s1, $a1, $zero
/* 0038 */ sw     $ra, 0x24($sp)
/* 003C */ sw     $gp, 0x20($sp)
/* 0040 */ sw     $a2, 0x38($sp)
/* 0044 */ lh     $t6, 0x46($s0)
/* 0048 */ addiu  $at, $zero, 0x3C5
/* 004C */ lw     $v0, 0xB8($s0)
/* 0050 */ bne    $t6, $at, .LA0
/* 0054 */ addiu  $t7, $zero, 0x78
/* 0058 */ sh     $t7, 0x6($v0)
/* 005C */ lw     $t8, 0x50($s0)
/* 0060 */ lui    $at, 0x3F00
/* 0064 */ mtc1   $at, $f6
/* 0068 */ lwc1   $f4, 0x4($t8)
/* 006C */ or     $a0, $s0, $zero
/* 0070 */ addiu  $a1, $zero, 0xF
/* 0074 */ mul.s  $f8, $f4, $f6
/* 0078 */ addiu  $a2, $zero, 0x1
/* 007C */ or     $a3, $zero, $zero
/* 0080 */ swc1   $f8, 0x8($s0)
/* 0084 */ lw     $t9, GOT_objSetAttack($gp)
/* 0088 */ sw     $v0, 0x2C($sp)
/* 008C */ jalr   $t9
/* 0090 */ nop
/* 0094 */ lw     $gp, 0x20($sp)
/* 0098 */ b      .LAC
/* 009C */ lw     $v0, 0x2C($sp)
.LA0:
/* 00A0 */ lb     $t9, 0x18($s1)
/* 00A4 */ sll    $t0, $t9, 8
/* 00A8 */ sh     $t0, 0x0($s0)
.LAC:
/* 00AC */ lh     $t1, 0x1E($s1)
/* 00B0 */ addiu  $t3, $zero, 0x64
/* 00B4 */ addiu  $at, $zero, 0x1
/* 00B8 */ sh     $t1, 0x0($v0)
/* 00BC */ lh     $t2, 0x20($s1)
/* 00C0 */ sh     $t3, 0x4($v0)
/* 00C4 */ sh     $t2, 0x2($v0)
/* 00C8 */ lh     $t4, 0x1A($s1)
/* 00CC */ sb     $t4, 0xB($v0)
/* 00D0 */ lb     $t5, 0x19($s1)
/* 00D4 */ bnel   $t5, $at, .LF8
/* 00D8 */ lhu    $t7, 0xB0($s0)
/* 00DC */ lw     $t6, 0x50($s0)
/* 00E0 */ lui    $at, 0x3F00
/* 00E4 */ mtc1   $at, $f16
/* 00E8 */ lwc1   $f10, 0x4($t6)
/* 00EC */ mul.s  $f18, $f10, $f16
/* 00F0 */ swc1   $f18, 0x8($s0)
/* 00F4 */ lhu    $t7, 0xB0($s0)
.LF8:
/* 00F8 */ addiu  $a0, $zero, 0x104D
/* 00FC */ addiu  $a1, $zero, 0x1
/* 0100 */ ori    $t8, $t7, 0x6000
/* 0104 */ sh     $t8, 0xB0($s0)
/* 0108 */ lw     $t9, GOT_dllLoad($gp)
/* 010C */ jalr   $t9
/* 0110 */ nop
/* 0114 */ lw     $gp, 0x20($sp)
/* 0118 */ lw     $ra, 0x24($sp)
/* 011C */ lw     $at, GOT_data($gp)
/* 0120 */ sw     $v0, %lo(data_0)($at)
/* 0124 */ lw     $s0, 0x18($sp)
/* 0128 */ lw     $s1, 0x1C($sp)
/* 012C */ jr     $ra
/* 0130 */ addiu  $sp, $sp, 0x30

# export 1
glabel VFPDragBreath_control
/* 0134 */ lui    $gp, 0x0
/* 0138 */ ori    $gp, $gp, 0x0
/* 013C */ nop
/* 0140 */ addiu  $sp, $sp, -0x20
/* 0144 */ sw     $ra, 0x1C($sp)
/* 0148 */ sw     $gp, 0x18($sp)
/* 014C */ lw     $v0, 0x4C($a0)
/* 0150 */ addiu  $at, $zero, 0x2
/* 0154 */ lb     $v1, 0x19($v0)
/* 0158 */ bnel   $v1, $at, .L17C
/* 015C */ lh     $t6, 0x46($a0)
/* 0160 */ lw     $t9, GOT_text($gp)
/* 0164 */ addiu  $t9, $t9, %lo(VFPDragBreath_controlHeadPattern)
/* 0168 */ jalr   $t9
/* 016C */ nop
/* 0170 */ b      .L1DC
/* 0174 */ lw     $gp, 0x18($sp)
/* 0178 */ lh     $t6, 0x46($a0)
.L17C:
/* 017C */ addiu  $at, $zero, 0x3C5
/* 0180 */ bne    $t6, $at, .L1A0
/* 0184 */ nop
/* 0188 */ lw     $t9, GOT_text($gp)
/* 018C */ addiu  $t9, $t9, %lo(VFPDragBreath_controlShot)
/* 0190 */ jalr   $t9
/* 0194 */ nop
/* 0198 */ b      .L1DC
/* 019C */ lw     $gp, 0x18($sp)
.L1A0:
/* 01A0 */ bnez   $v1, .L1C0
/* 01A4 */ addiu  $at, $zero, 0x1
/* 01A8 */ lw     $t9, GOT_text($gp)
/* 01AC */ addiu  $t9, $t9, %lo(VFPDragBreath_controlHead)
/* 01B0 */ jalr   $t9
/* 01B4 */ nop
/* 01B8 */ b      .L1DC
/* 01BC */ lw     $gp, 0x18($sp)
.L1C0:
/* 01C0 */ bnel   $v1, $at, .L1E0
/* 01C4 */ lw     $ra, 0x1C($sp)
/* 01C8 */ lw     $t9, GOT_text($gp)
/* 01CC */ addiu  $t9, $t9, %lo(VFPDragBreath_controlHitSwitch)
/* 01D0 */ jalr   $t9
/* 01D4 */ nop
/* 01D8 */ lw     $gp, 0x18($sp)
.L1DC:
/* 01DC */ lw     $ra, 0x1C($sp)
.L1E0:
/* 01E0 */ addiu  $sp, $sp, 0x20
/* 01E4 */ jr     $ra
/* 01E8 */ nop

# export 2
glabel VFPDragBreath_update
/* 01EC */ sw     $a0, 0x0($sp)
/* 01F0 */ jr     $ra
/* 01F4 */ nop

# export 3
glabel VFPDragBreath_print
/* 01F8 */ sw     $a0, 0x0($sp)
/* 01FC */ sw     $a1, 0x4($sp)
/* 0200 */ sw     $a2, 0x8($sp)
/* 0204 */ sw     $a3, 0xC($sp)
/* 0208 */ jr     $ra
/* 020C */ nop

# export 4
glabel VFPDragBreath_free
/* 0210 */ lui    $gp, 0x0
/* 0214 */ ori    $gp, $gp, 0x0
/* 0218 */ nop
/* 021C */ addiu  $sp, $sp, -0x20
/* 0220 */ sw     $ra, 0x1C($sp)
/* 0224 */ sw     $gp, 0x18($sp)
/* 0228 */ sw     $a0, 0x20($sp)
/* 022C */ sw     $a1, 0x24($sp)
/* 0230 */ lw     $t6, GOT_gDLL_expgfx($gp)
/* 0234 */ lw     $a0, 0x20($sp)
/* 0238 */ lw     $t6, 0x0($t6)
/* 023C */ lw     $t7, 0x0($t6)
/* 0240 */ lw     $t9, 0x18($t7)  # gDLL_expgfx[5]
/* 0244 */ jalr   $t9
/* 0248 */ nop
/* 024C */ lw     $gp, 0x18($sp)
/* 0250 */ lw     $a0, 0x20($sp)
/* 0254 */ lw     $t8, GOT_gDLL_modgfx($gp)
/* 0258 */ lw     $t8, 0x0($t8)
/* 025C */ lw     $t0, 0x0($t8)
/* 0260 */ lw     $t9, 0x14($t0)  # gDLL_modgfx[4]
/* 0264 */ jalr   $t9
/* 0268 */ nop
/* 026C */ lw     $gp, 0x18($sp)
/* 0270 */ lw     $a0, GOT_data($gp)
/* 0274 */ lw     $a0, %lo(data_0)($a0)
/* 0278 */ beql   $a0, $zero, .L294
/* 027C */ lw     $ra, 0x1C($sp)
/* 0280 */ lw     $t9, GOT_dllFree($gp)
/* 0284 */ jalr   $t9
/* 0288 */ nop
/* 028C */ lw     $gp, 0x18($sp)
/* 0290 */ lw     $ra, 0x1C($sp)
.L294:
/* 0294 */ addiu  $sp, $sp, 0x20
/* 0298 */ jr     $ra
/* 029C */ nop

# export 5
glabel VFPDragBreath_getModelFlags
/* 02A0 */ sw     $a0, 0x0($sp)
/* 02A4 */ or     $v0, $zero, $zero
/* 02A8 */ jr     $ra
/* 02AC */ nop

# export 6
glabel VFPDragBreath_getStateSize
/* 02B0 */ sw     $a0, 0x0($sp)
/* 02B4 */ sw     $a1, 0x4($sp)
/* 02B8 */ addiu  $v0, $zero, 0xC
/* 02BC */ jr     $ra
/* 02C0 */ nop

# type 0: heads shoot in turn (six) every 400 frames until bit 0x522 is set
glabel VFPDragBreath_controlHead
/* 02C4 */ lui    $gp, 0x0
/* 02C8 */ ori    $gp, $gp, 0x0
/* 02CC */ nop
/* 02D0 */ lw     $v0, GOT_data($gp)
/* 02D4 */ addiu  $sp, $sp, -0x60
/* 02D8 */ sw     $s0, 0x24($sp)
/* 02DC */ or     $s0, $a0, $zero
/* 02E0 */ sw     $ra, 0x2C($sp)
/* 02E4 */ sw     $gp, 0x28($sp)
/* 02E8 */ addiu  $v0, $v0, %lo(data_4)
/* 02EC */ lw     $t6, 0xB8($s0)
/* 02F0 */ lw     $t8, GOT_data($gp)
/* 02F4 */ addiu  $t7, $sp, 0x48
/* 02F8 */ sw     $t6, 0x5C($sp)
/* 02FC */ addiu  $t8, $t8, %lo(data_C)
/* 0300 */ lw     $at, 0x0($t8)
/* 0304 */ lw     $t1, 0x4($t8)
/* 0308 */ addiu  $a0, $zero, 0x522
/* 030C */ sw     $at, 0x0($t7)
/* 0310 */ lw     $at, 0x8($t8)
/* 0314 */ sw     $t1, 0x4($t7)
/* 0318 */ sw     $at, 0x8($t7)
/* 031C */ lw     $at, GOT_D_8008C958($gp)
/* 0320 */ lh     $t2, 0x0($v0)
/* 0324 */ lwc1   $f4, 0x0($at)
/* 0328 */ trunc.w.s $f6, $f4
/* 032C */ mfc1   $t6, $f6
/* 0330 */ nop
/* 0334 */ subu   $t0, $t2, $t6
/* 0338 */ sh     $t0, 0x0($v0)
/* 033C */ lw     $t9, GOT_bitTableGet($gp)
/* 0340 */ jalr   $t9
/* 0344 */ nop
/* 0348 */ bnez   $v0, .L3D0
/* 034C */ lw     $gp, 0x28($sp)
/* 0350 */ lw     $t9, GOT_data($gp)
/* 0354 */ lw     $t8, 0x5C($sp)
/* 0358 */ lh     $t9, %lo(data_4)($t9)
/* 035C */ slti   $at, $t9, 0xC9
/* 0360 */ beqz   $at, .L3D0
/* 0364 */ nop
/* 0368 */ lw     $t7, GOT_data($gp)
/* 036C */ lbu    $t1, 0xB($t8)
/* 0370 */ lbu    $t7, %lo(data_8)($t7)
/* 0374 */ bne    $t7, $t1, .L3D0
/* 0378 */ nop
/* 037C */ lw     $t9, GOT_mathRnd($gp)
/* 0380 */ or     $a0, $zero, $zero
/* 0384 */ addiu  $a1, $zero, 0x2
/* 0388 */ jalr   $t9
/* 038C */ nop
/* 0390 */ bnez   $v0, .L3D0
/* 0394 */ lw     $gp, 0x28($sp)
/* 0398 */ lw     $t4, GOT_gDLL_partfx($gp)
/* 039C */ addiu  $t3, $zero, -0x1
/* 03A0 */ sw     $t3, 0x10($sp)
/* 03A4 */ lw     $t4, 0x0($t4)
/* 03A8 */ sw     $zero, 0x14($sp)
/* 03AC */ or     $a0, $s0, $zero
/* 03B0 */ lw     $t5, 0x0($t4)
/* 03B4 */ addiu  $a1, $zero, 0x391
/* 03B8 */ or     $a2, $zero, $zero
/* 03BC */ lw     $t9, 0x8($t5)  # gDLL_partfx[1]
/* 03C0 */ addiu  $a3, $zero, 0x4
/* 03C4 */ jalr   $t9
/* 03C8 */ nop
/* 03CC */ lw     $gp, 0x28($sp)
.L3D0:
/* 03D0 */ lw     $t9, GOT_bitTableGet($gp)
/* 03D4 */ addiu  $a0, $zero, 0x522
/* 03D8 */ jalr   $t9
/* 03DC */ nop
/* 03E0 */ bnez   $v0, .L5D0
/* 03E4 */ lw     $gp, 0x28($sp)
/* 03E8 */ lw     $t2, GOT_data($gp)
/* 03EC */ lw     $t0, 0x5C($sp)
/* 03F0 */ lh     $t2, %lo(data_4)($t2)
/* 03F4 */ bgtzl  $t2, .L5D4
/* 03F8 */ lw     $ra, 0x2C($sp)
/* 03FC */ lw     $t6, GOT_data($gp)
/* 0400 */ lbu    $t8, 0xB($t0)
/* 0404 */ lbu    $t6, %lo(data_8)($t6)
/* 0408 */ bnel   $t6, $t8, .L5D4
/* 040C */ lw     $ra, 0x2C($sp)
/* 0410 */ lw     $t9, GOT_objNewPlacement($gp)
/* 0414 */ addiu  $a0, $zero, 0x24
/* 0418 */ addiu  $a1, $zero, 0x3C5
/* 041C */ jalr   $t9
/* 0420 */ nop
/* 0424 */ lw     $gp, 0x28($sp)
/* 0428 */ addiu  $v1, $zero, 0xFF
/* 042C */ sw     $v0, 0x58($sp)
/* 0430 */ sb     $v1, 0x6($v0)
/* 0434 */ sb     $v1, 0x7($v0)
/* 0438 */ lwc1   $f8, 0xC($s0)
/* 043C */ lui    $at, 0x4170
/* 0440 */ mtc1   $at, $f16
/* 0444 */ swc1   $f8, 0x8($v0)
/* 0448 */ lwc1   $f10, 0x10($s0)
/* 044C */ lw     $t7, GOT_gDLL_amsfx($gp)
/* 0450 */ or     $a0, $s0, $zero
/* 0454 */ add.s  $f18, $f10, $f16
/* 0458 */ addiu  $a1, $zero, 0xA7E
/* 045C */ addiu  $a2, $zero, 0x7F
/* 0460 */ or     $a3, $zero, $zero
/* 0464 */ swc1   $f18, 0xC($v0)
/* 0468 */ lwc1   $f4, 0x14($s0)
/* 046C */ swc1   $f4, 0x10($v0)
/* 0470 */ lw     $t7, 0x0($t7)
/* 0474 */ sw     $zero, 0x18($sp)
/* 0478 */ sw     $zero, 0x14($sp)
/* 047C */ sw     $zero, 0x10($sp)
/* 0480 */ lw     $t1, 0x0($t7)
/* 0484 */ lw     $t9, 0xC($t1)  # gDLL_amsfx[2]
/* 0488 */ jalr   $t9
/* 048C */ nop
/* 0490 */ lw     $gp, 0x28($sp)
/* 0494 */ lw     $t3, 0x30($s0)
/* 0498 */ lb     $a2, 0xAC($s0)
/* 049C */ lw     $t9, GOT_objSetupObject($gp)
/* 04A0 */ lw     $a0, 0x58($sp)
/* 04A4 */ addiu  $a1, $zero, 0x5
/* 04A8 */ addiu  $a3, $zero, -0x1
/* 04AC */ jalr   $t9
/* 04B0 */ sw     $t3, 0x10($sp)
/* 04B4 */ beqz   $v0, .L564
/* 04B8 */ lw     $gp, 0x28($sp)
/* 04BC */ lh     $t4, 0x0($s0)
/* 04C0 */ mtc1   $zero, $f0
/* 04C4 */ lw     $t9, GOT_vec3fRotate($gp)
/* 04C8 */ sh     $zero, 0x34($sp)
/* 04CC */ sh     $zero, 0x32($sp)
/* 04D0 */ sw     $v0, 0x54($sp)
/* 04D4 */ addiu  $a0, $sp, 0x30
/* 04D8 */ addiu  $a1, $sp, 0x48
/* 04DC */ sh     $t4, 0x30($sp)
/* 04E0 */ swc1   $f0, 0x38($sp)
/* 04E4 */ swc1   $f0, 0x3C($sp)
/* 04E8 */ swc1   $f0, 0x40($sp)
/* 04EC */ jalr   $t9
/* 04F0 */ swc1   $f0, 0x44($sp)
/* 04F4 */ lw     $v1, 0x54($sp)
/* 04F8 */ lwc1   $f6, 0x48($sp)
/* 04FC */ lw     $gp, 0x28($sp)
/* 0500 */ lui    $at, 0x4120
/* 0504 */ swc1   $f6, 0x24($v1)
/* 0508 */ lwc1   $f8, 0x4C($sp)
/* 050C */ mtc1   $at, $f0
/* 0510 */ lwc1   $f16, 0xC($v1)
/* 0514 */ swc1   $f8, 0x28($v1)
/* 0518 */ lwc1   $f10, 0x50($sp)
/* 051C */ lwc1   $f8, 0x10($v1)
/* 0520 */ swc1   $f10, 0x2C($v1)
/* 0524 */ lwc1   $f18, 0x48($sp)
/* 0528 */ mul.s  $f4, $f18, $f0
/* 052C */ add.s  $f6, $f16, $f4
/* 0530 */ lwc1   $f4, 0x14($v1)
/* 0534 */ swc1   $f6, 0xC($v1)
/* 0538 */ lwc1   $f10, 0x4C($sp)
/* 053C */ mul.s  $f18, $f10, $f0
/* 0540 */ add.s  $f16, $f8, $f18
/* 0544 */ swc1   $f16, 0x10($v1)
/* 0548 */ lwc1   $f6, 0x50($sp)
/* 054C */ mul.s  $f10, $f6, $f0
/* 0550 */ add.s  $f8, $f4, $f10
/* 0554 */ swc1   $f8, 0x14($v1)
/* 0558 */ lh     $t5, 0x0($s0)
/* 055C */ addiu  $t2, $t5, -0x4000
/* 0560 */ sh     $t2, 0x0($v1)
.L564:
/* 0564 */ lw     $t6, GOT_data($gp)
/* 0568 */ addiu  $t0, $zero, -0x1
/* 056C */ sw     $t0, 0x10($sp)
/* 0570 */ lw     $t6, %lo(data_0)($t6)
/* 0574 */ sw     $zero, 0x14($sp)
/* 0578 */ or     $a0, $s0, $zero
/* 057C */ lw     $t8, 0x0($t6)
/* 0580 */ or     $a1, $zero, $zero
/* 0584 */ or     $a2, $zero, $zero
/* 0588 */ lw     $t9, 0x4($t8)
/* 058C */ addiu  $a3, $zero, 0x4
/* 0590 */ jalr   $t9
/* 0594 */ nop
/* 0598 */ lw     $gp, 0x28($sp)
/* 059C */ addiu  $t3, $zero, 0x190
/* 05A0 */ lw     $v1, GOT_data($gp)
/* 05A4 */ lw     $at, GOT_data($gp)
/* 05A8 */ addiu  $v1, $v1, %lo(data_8)
/* 05AC */ lbu    $t7, 0x0($v1)
/* 05B0 */ addiu  $t1, $t7, 0x1
/* 05B4 */ sb     $t1, 0x0($v1)
/* 05B8 */ sh     $t3, %lo(data_4)($at)
/* 05BC */ lbu    $t4, 0x0($v1)
/* 05C0 */ slti   $at, $t4, 0x6
/* 05C4 */ bnel   $at, $zero, .L5D4
/* 05C8 */ lw     $ra, 0x2C($sp)
/* 05CC */ sb     $zero, 0x0($v1)
.L5D0:
/* 05D0 */ lw     $ra, 0x2C($sp)
.L5D4:
/* 05D4 */ lw     $s0, 0x24($sp)
/* 05D8 */ addiu  $sp, $sp, 0x60
/* 05DC */ jr     $ra
/* 05E0 */ nop

# type 1: flames while its bit is set, a hit flips the bit
glabel VFPDragBreath_controlHitSwitch
/* 05E4 */ lui    $gp, 0x0
/* 05E8 */ ori    $gp, $gp, 0x0
/* 05EC */ nop
/* 05F0 */ addiu  $sp, $sp, -0x30
/* 05F4 */ sw     $s0, 0x1C($sp)
/* 05F8 */ or     $s0, $a0, $zero
/* 05FC */ sw     $ra, 0x24($sp)
/* 0600 */ sw     $gp, 0x20($sp)
/* 0604 */ lw     $v0, 0xB8($s0)
/* 0608 */ lw     $t9, GOT_bitTableGet($gp)
/* 060C */ lh     $a0, 0x0($v0)
/* 0610 */ jalr   $t9
/* 0614 */ sw     $v0, 0x28($sp)
/* 0618 */ beqz   $v0, .L6E4
/* 061C */ lw     $gp, 0x20($sp)
/* 0620 */ lw     $t7, GOT_gDLL_partfx($gp)
/* 0624 */ addiu  $t6, $zero, -0x1
/* 0628 */ sw     $t6, 0x10($sp)
/* 062C */ lw     $t7, 0x0($t7)
/* 0630 */ sw     $zero, 0x14($sp)
/* 0634 */ or     $a0, $s0, $zero
/* 0638 */ lw     $t8, 0x0($t7)
/* 063C */ addiu  $a1, $zero, 0x390
/* 0640 */ or     $a2, $zero, $zero
/* 0644 */ lw     $t9, 0x8($t8)  # gDLL_partfx[1]
/* 0648 */ addiu  $a3, $zero, 0x4
/* 064C */ jalr   $t9
/* 0650 */ nop
/* 0654 */ lw     $gp, 0x20($sp)
/* 0658 */ addiu  $t0, $zero, -0x1
/* 065C */ sw     $t0, 0x10($sp)
/* 0660 */ lw     $t1, GOT_gDLL_partfx($gp)
/* 0664 */ sw     $zero, 0x14($sp)
/* 0668 */ or     $a0, $s0, $zero
/* 066C */ lw     $t1, 0x0($t1)
/* 0670 */ addiu  $a1, $zero, 0x390
/* 0674 */ or     $a2, $zero, $zero
/* 0678 */ lw     $t2, 0x0($t1)
/* 067C */ addiu  $a3, $zero, 0x4
/* 0680 */ lw     $t9, 0x8($t2)  # gDLL_partfx[1]
/* 0684 */ jalr   $t9
/* 0688 */ nop
/* 068C */ lw     $gp, 0x20($sp)
/* 0690 */ or     $a0, $zero, $zero
/* 0694 */ addiu  $a1, $zero, 0x1
/* 0698 */ lw     $t9, GOT_mathRnd($gp)
/* 069C */ jalr   $t9
/* 06A0 */ nop
/* 06A4 */ beqz   $v0, .L6E4
/* 06A8 */ lw     $gp, 0x20($sp)
/* 06AC */ lw     $t4, GOT_gDLL_partfx($gp)
/* 06B0 */ addiu  $t3, $zero, -0x1
/* 06B4 */ sw     $t3, 0x10($sp)
/* 06B8 */ lw     $t4, 0x0($t4)
/* 06BC */ sw     $zero, 0x14($sp)
/* 06C0 */ or     $a0, $s0, $zero
/* 06C4 */ lw     $t5, 0x0($t4)
/* 06C8 */ addiu  $a1, $zero, 0x391
/* 06CC */ or     $a2, $zero, $zero
/* 06D0 */ lw     $t9, 0x8($t5)  # gDLL_partfx[1]
/* 06D4 */ addiu  $a3, $zero, 0x4
/* 06D8 */ jalr   $t9
/* 06DC */ nop
/* 06E0 */ lw     $gp, 0x20($sp)
.L6E4:
/* 06E4 */ lw     $t9, GOT_objGetHit($gp)
/* 06E8 */ or     $a0, $s0, $zero
/* 06EC */ or     $a1, $zero, $zero
/* 06F0 */ or     $a2, $zero, $zero
/* 06F4 */ jalr   $t9
/* 06F8 */ or     $a3, $zero, $zero
/* 06FC */ sll    $t6, $v0, 16
/* 0700 */ sra    $t7, $t6, 16
/* 0704 */ beqz   $t7, .L740
/* 0708 */ lw     $gp, 0x20($sp)
/* 070C */ lw     $t9, GOT_bitTableGet($gp)
/* 0710 */ lw     $t8, 0x28($sp)
/* 0714 */ jalr   $t9
/* 0718 */ lh     $a0, 0x0($t8)
/* 071C */ lw     $gp, 0x20($sp)
/* 0720 */ lw     $t0, 0x28($sp)
/* 0724 */ addiu  $t1, $zero, 0x1
/* 0728 */ lw     $t9, GOT_bitTableSet($gp)
/* 072C */ subu   $a1, $t1, $v0
/* 0730 */ lh     $a0, 0x0($t0)
/* 0734 */ jalr   $t9
/* 0738 */ nop
/* 073C */ lw     $gp, 0x20($sp)
.L740:
/* 0740 */ lw     $ra, 0x24($sp)
/* 0744 */ lw     $s0, 0x1C($sp)
/* 0748 */ addiu  $sp, $sp, 0x30
/* 074C */ jr     $ra
/* 0750 */ nop

# VFPDragBreath (0x3C5): the shot flies for 120 frames, then goes
glabel VFPDragBreath_controlShot
/* 0754 */ lui    $gp, 0x0
/* 0758 */ ori    $gp, $gp, 0x0
/* 075C */ nop
/* 0760 */ addiu  $sp, $sp, -0x20
/* 0764 */ sw     $ra, 0x1C($sp)
/* 0768 */ sw     $gp, 0x18($sp)
/* 076C */ lw     $v1, GOT_D_8008C958($gp)
/* 0770 */ lwc1   $f4, 0x0($v1)
/* 0774 */ lw     $v0, 0xB8($a0)
/* 0778 */ trunc.w.s $f6, $f4
/* 077C */ lh     $t6, 0x6($v0)
/* 0780 */ mfc1   $t8, $f6
/* 0784 */ nop
/* 0788 */ sll    $t9, $t8, 16
/* 078C */ sra    $t0, $t9, 16
/* 0790 */ subu   $t1, $t6, $t0
/* 0794 */ sh     $t1, 0x6($v0)
/* 0798 */ lwc1   $f10, 0x0($v1)
/* 079C */ lwc1   $f8, 0x24($a0)
/* 07A0 */ lwc1   $f18, 0xC($a0)
/* 07A4 */ lwc1   $f6, 0x28($a0)
/* 07A8 */ mul.s  $f16, $f8, $f10
/* 07AC */ add.s  $f4, $f18, $f16
/* 07B0 */ lwc1   $f18, 0x10($a0)
/* 07B4 */ swc1   $f4, 0xC($a0)
/* 07B8 */ lwc1   $f8, 0x0($v1)
/* 07BC */ lwc1   $f4, 0x2C($a0)
/* 07C0 */ mul.s  $f10, $f6, $f8
/* 07C4 */ add.s  $f16, $f18, $f10
/* 07C8 */ lwc1   $f18, 0x14($a0)
/* 07CC */ swc1   $f16, 0x10($a0)
/* 07D0 */ lwc1   $f6, 0x0($v1)
/* 07D4 */ mul.s  $f8, $f4, $f6
/* 07D8 */ add.s  $f10, $f18, $f8
/* 07DC */ swc1   $f10, 0x14($a0)
/* 07E0 */ lh     $t2, 0x6($v0)
/* 07E4 */ bgtzl  $t2, .L800
/* 07E8 */ lw     $ra, 0x1C($sp)
/* 07EC */ lw     $t9, GOT_objFreeObject($gp)
/* 07F0 */ jalr   $t9
/* 07F4 */ nop
/* 07F8 */ lw     $gp, 0x18($sp)
/* 07FC */ lw     $ra, 0x1C($sp)
.L800:
/* 0800 */ addiu  $sp, $sp, 0x20
/* 0804 */ jr     $ra
/* 0808 */ nop

# type 2: four heads shoot in a rhythm (0, 600, 0, 1900) until its bit is set
glabel VFPDragBreath_controlHeadPattern
/* 080C */ lui    $gp, 0x0
/* 0810 */ ori    $gp, $gp, 0x0
/* 0814 */ nop
/* 0818 */ lw     $v1, GOT_data($gp)
/* 081C */ addiu  $sp, $sp, -0x68
/* 0820 */ sw     $s0, 0x24($sp)
/* 0824 */ or     $s0, $a0, $zero
/* 0828 */ sw     $ra, 0x2C($sp)
/* 082C */ sw     $gp, 0x28($sp)
/* 0830 */ addiu  $v1, $v1, %lo(data_4)
/* 0834 */ lw     $t7, GOT_data($gp)
/* 0838 */ lw     $v0, 0xB8($s0)
/* 083C */ addiu  $t6, $sp, 0x50
/* 0840 */ addiu  $t7, $t7, %lo(data_18)
/* 0844 */ lw     $at, 0x0($t7)
/* 0848 */ lw     $t0, 0x4($t7)
/* 084C */ sw     $at, 0x0($t6)
/* 0850 */ lw     $at, 0x8($t7)
/* 0854 */ sw     $t0, 0x4($t6)
/* 0858 */ sw     $at, 0x8($t6)
/* 085C */ lw     $at, GOT_D_8008C958($gp)
/* 0860 */ lh     $t1, 0x0($v1)
/* 0864 */ lwc1   $f4, 0x0($at)
/* 0868 */ trunc.w.s $f6, $f4
/* 086C */ mfc1   $t5, $f6
/* 0870 */ nop
/* 0874 */ subu   $t9, $t1, $t5
/* 0878 */ sh     $t9, 0x0($v1)
/* 087C */ lw     $t9, GOT_bitTableGet($gp)
/* 0880 */ lh     $a0, 0x2($v0)
/* 0884 */ sw     $v0, 0x64($sp)
/* 0888 */ jalr   $t9
/* 088C */ nop
/* 0890 */ bnez   $v0, .L918
/* 0894 */ lw     $gp, 0x28($sp)
/* 0898 */ lw     $t8, GOT_data($gp)
/* 089C */ lw     $t7, 0x64($sp)
/* 08A0 */ lh     $t8, %lo(data_4)($t8)
/* 08A4 */ slti   $at, $t8, 0xC9
/* 08A8 */ beqz   $at, .L918
/* 08AC */ nop
/* 08B0 */ lw     $t6, GOT_data($gp)
/* 08B4 */ lbu    $t0, 0xB($t7)
/* 08B8 */ lbu    $t6, %lo(data_8)($t6)
/* 08BC */ bne    $t6, $t0, .L918
/* 08C0 */ nop
/* 08C4 */ lw     $t9, GOT_mathRnd($gp)
/* 08C8 */ or     $a0, $zero, $zero
/* 08CC */ addiu  $a1, $zero, 0x2
/* 08D0 */ jalr   $t9
/* 08D4 */ nop
/* 08D8 */ bnez   $v0, .L918
/* 08DC */ lw     $gp, 0x28($sp)
/* 08E0 */ lw     $t3, GOT_gDLL_partfx($gp)
/* 08E4 */ addiu  $t2, $zero, -0x1
/* 08E8 */ sw     $t2, 0x10($sp)
/* 08EC */ lw     $t3, 0x0($t3)
/* 08F0 */ sw     $zero, 0x14($sp)
/* 08F4 */ or     $a0, $s0, $zero
/* 08F8 */ lw     $t4, 0x0($t3)
/* 08FC */ addiu  $a1, $zero, 0x391
/* 0900 */ or     $a2, $zero, $zero
/* 0904 */ lw     $t9, 0x8($t4)  # gDLL_partfx[1]
/* 0908 */ addiu  $a3, $zero, 0x4
/* 090C */ jalr   $t9
/* 0910 */ nop
/* 0914 */ lw     $gp, 0x28($sp)
.L918:
/* 0918 */ lw     $t9, GOT_bitTableGet($gp)
/* 091C */ lw     $t1, 0x64($sp)
/* 0920 */ jalr   $t9
/* 0924 */ lh     $a0, 0x2($t1)
/* 0928 */ bnez   $v0, .LB54
/* 092C */ lw     $gp, 0x28($sp)
/* 0930 */ lw     $t5, GOT_data($gp)
/* 0934 */ lw     $t7, 0x64($sp)
/* 0938 */ lh     $t5, %lo(data_4)($t5)
/* 093C */ bgtzl  $t5, .LB58
/* 0940 */ lw     $ra, 0x2C($sp)
/* 0944 */ lw     $t8, GOT_data($gp)
/* 0948 */ lbu    $t6, 0xB($t7)
/* 094C */ lbu    $t8, %lo(data_8)($t8)
/* 0950 */ bnel   $t8, $t6, .LB58
/* 0954 */ lw     $ra, 0x2C($sp)
/* 0958 */ lw     $t9, GOT_objNewPlacement($gp)
/* 095C */ addiu  $a0, $zero, 0x24
/* 0960 */ addiu  $a1, $zero, 0x3C5
/* 0964 */ jalr   $t9
/* 0968 */ nop
/* 096C */ lw     $gp, 0x28($sp)
/* 0970 */ addiu  $v1, $zero, 0xFF
/* 0974 */ sw     $v0, 0x60($sp)
/* 0978 */ sb     $v1, 0x6($v0)
/* 097C */ sb     $v1, 0x7($v0)
/* 0980 */ lwc1   $f8, 0xC($s0)
/* 0984 */ lui    $at, 0x4170
/* 0988 */ mtc1   $at, $f16
/* 098C */ swc1   $f8, 0x8($v0)
/* 0990 */ lwc1   $f10, 0x10($s0)
/* 0994 */ lw     $t0, GOT_gDLL_amsfx($gp)
/* 0998 */ or     $a0, $s0, $zero
/* 099C */ add.s  $f18, $f10, $f16
/* 09A0 */ addiu  $a1, $zero, 0xA7E
/* 09A4 */ addiu  $a2, $zero, 0x7F
/* 09A8 */ or     $a3, $zero, $zero
/* 09AC */ swc1   $f18, 0xC($v0)
/* 09B0 */ lwc1   $f4, 0x14($s0)
/* 09B4 */ swc1   $f4, 0x10($v0)
/* 09B8 */ lw     $t0, 0x0($t0)
/* 09BC */ sw     $zero, 0x18($sp)
/* 09C0 */ sw     $zero, 0x14($sp)
/* 09C4 */ sw     $zero, 0x10($sp)
/* 09C8 */ lw     $t2, 0x0($t0)
/* 09CC */ lw     $t9, 0xC($t2)  # gDLL_amsfx[2]
/* 09D0 */ jalr   $t9
/* 09D4 */ nop
/* 09D8 */ lw     $gp, 0x28($sp)
/* 09DC */ lw     $t3, 0x30($s0)
/* 09E0 */ lb     $a2, 0xAC($s0)
/* 09E4 */ lw     $t9, GOT_objSetupObject($gp)
/* 09E8 */ lw     $a0, 0x60($sp)
/* 09EC */ addiu  $a1, $zero, 0x5
/* 09F0 */ addiu  $a3, $zero, -0x1
/* 09F4 */ jalr   $t9
/* 09F8 */ sw     $t3, 0x10($sp)
/* 09FC */ beqz   $v0, .LAAC
/* 0A00 */ lw     $gp, 0x28($sp)
/* 0A04 */ lh     $t4, 0x0($s0)
/* 0A08 */ mtc1   $zero, $f0
/* 0A0C */ lw     $t9, GOT_vec3fRotate($gp)
/* 0A10 */ sh     $zero, 0x3C($sp)
/* 0A14 */ sh     $zero, 0x3A($sp)
/* 0A18 */ sw     $v0, 0x5C($sp)
/* 0A1C */ addiu  $a0, $sp, 0x38
/* 0A20 */ addiu  $a1, $sp, 0x50
/* 0A24 */ sh     $t4, 0x38($sp)
/* 0A28 */ swc1   $f0, 0x40($sp)
/* 0A2C */ swc1   $f0, 0x44($sp)
/* 0A30 */ swc1   $f0, 0x48($sp)
/* 0A34 */ jalr   $t9
/* 0A38 */ swc1   $f0, 0x4C($sp)
/* 0A3C */ lw     $v1, 0x5C($sp)
/* 0A40 */ lwc1   $f6, 0x50($sp)
/* 0A44 */ lw     $gp, 0x28($sp)
/* 0A48 */ lui    $at, 0x4120
/* 0A4C */ swc1   $f6, 0x24($v1)
/* 0A50 */ lwc1   $f8, 0x54($sp)
/* 0A54 */ mtc1   $at, $f0
/* 0A58 */ lwc1   $f16, 0xC($v1)
/* 0A5C */ swc1   $f8, 0x28($v1)
/* 0A60 */ lwc1   $f10, 0x58($sp)
/* 0A64 */ lwc1   $f8, 0x10($v1)
/* 0A68 */ swc1   $f10, 0x2C($v1)
/* 0A6C */ lwc1   $f18, 0x50($sp)
/* 0A70 */ mul.s  $f4, $f18, $f0
/* 0A74 */ add.s  $f6, $f16, $f4
/* 0A78 */ lwc1   $f4, 0x14($v1)
/* 0A7C */ swc1   $f6, 0xC($v1)
/* 0A80 */ lwc1   $f10, 0x54($sp)
/* 0A84 */ mul.s  $f18, $f10, $f0
/* 0A88 */ add.s  $f16, $f8, $f18
/* 0A8C */ swc1   $f16, 0x10($v1)
/* 0A90 */ lwc1   $f6, 0x58($sp)
/* 0A94 */ mul.s  $f10, $f6, $f0
/* 0A98 */ add.s  $f8, $f4, $f10
/* 0A9C */ swc1   $f8, 0x14($v1)
/* 0AA0 */ lh     $t1, 0x0($s0)
/* 0AA4 */ addiu  $t5, $t1, -0x4000
/* 0AA8 */ sh     $t5, 0x0($v1)
.LAAC:
/* 0AAC */ lw     $t8, GOT_data($gp)
/* 0AB0 */ addiu  $t7, $zero, -0x1
/* 0AB4 */ sw     $t7, 0x10($sp)
/* 0AB8 */ lw     $t8, %lo(data_0)($t8)
/* 0ABC */ sw     $zero, 0x14($sp)
/* 0AC0 */ or     $a0, $s0, $zero
/* 0AC4 */ lw     $t6, 0x0($t8)
/* 0AC8 */ or     $a1, $zero, $zero
/* 0ACC */ or     $a2, $zero, $zero
/* 0AD0 */ lw     $t9, 0x4($t6)
/* 0AD4 */ addiu  $a3, $zero, 0x4
/* 0AD8 */ jalr   $t9
/* 0ADC */ nop
/* 0AE0 */ lw     $gp, 0x28($sp)
/* 0AE4 */ addiu  $at, $zero, 0x1
/* 0AE8 */ lw     $a0, GOT_data($gp)
/* 0AEC */ addiu  $a0, $a0, %lo(data_8)
/* 0AF0 */ lbu    $t0, 0x0($a0)
/* 0AF4 */ addiu  $t2, $t0, 0x1
/* 0AF8 */ andi   $v1, $t2, 0xFF
/* 0AFC */ beq    $v1, $at, .LB10
/* 0B00 */ sb     $t2, 0x0($a0)
/* 0B04 */ addiu  $at, $zero, 0x3
/* 0B08 */ bnel   $v1, $at, .LB20
/* 0B0C */ addiu  $at, $zero, 0x2
.LB10:
/* 0B10 */ lw     $at, GOT_data($gp)
/* 0B14 */ b      .LB44
/* 0B18 */ sh     $zero, %lo(data_4)($at)
/* 0B1C */ addiu  $at, $zero, 0x2
.LB20:
/* 0B20 */ bne    $v1, $at, .LB38
/* 0B24 */ nop
/* 0B28 */ lw     $at, GOT_data($gp)
/* 0B2C */ addiu  $t3, $zero, 0x258
/* 0B30 */ b      .LB44
/* 0B34 */ sh     $t3, %lo(data_4)($at)
.LB38:
/* 0B38 */ lw     $at, GOT_data($gp)
/* 0B3C */ addiu  $t4, $zero, 0x76C
/* 0B40 */ sh     $t4, %lo(data_4)($at)
.LB44:
/* 0B44 */ slti   $at, $v1, 0x4
/* 0B48 */ bnel   $at, $zero, .LB58
/* 0B4C */ lw     $ra, 0x2C($sp)
/* 0B50 */ sb     $zero, 0x0($a0)
.LB54:
/* 0B54 */ lw     $ra, 0x2C($sp)
.LB58:
/* 0B58 */ lw     $s0, 0x24($sp)
/* 0B5C */ addiu  $sp, $sp, 0x68
/* 0B60 */ jr     $ra
/* 0B64 */ nop
/* 0B68 */ nop
/* 0B6C */ nop

dll_data
data_0:
    .word 0x00000000
data_4:
    .word 0x00000000
data_8:
    .word 0x00000000
data_C:
    .word 0x00000000
    .word 0x00000000
    .word 0x40000000  # 2f
data_18:
    .word 0x00000000
    .word 0x00000000
    .word 0x40000000  # 2f
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
