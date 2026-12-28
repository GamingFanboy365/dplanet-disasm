# DLL 523 (id 0x813A): SC_golden_nugge (objects: SC_golden_nugge)
# text 0xB50, rodata 0x10, data 0x0, bss 0x0
.include "dll.inc"

dll_header 9, 1, 0
dll_ctor   SC_golden_nugge_ctor
dll_dtor   SC_golden_nugge_dtor
dll_export SC_golden_nugge_setup  # 0
dll_export SC_golden_nugge_control  # 1
dll_export SC_golden_nugge_update  # 2
dll_export SC_golden_nugge_print  # 3
dll_export SC_golden_nugge_free  # 4
dll_export SC_golden_nugge_getModelFlags  # 5
dll_export SC_golden_nugge_getStateSize  # 6
dll_export SC_golden_nugge_startFall  # 7
dll_export SC_golden_nugge_setPosition  # 8
dll_header_end

dll_got
got_import objAddObjectType, 0x10
got_import objAllocMessages, 0x14
got_import bitTableGet, 0x18
got_import D_8008C950, 0x1C
got_import objPopMessage, 0x20
got_import objGetPlayer, 0x24
got_import vec3fDistance, 0x28
got_import objSendMessage, 0x2C
got_import objGetHit, 0x30
got_import gDLL_partfx, 0x34
got_import gDLL_amsfx, 0x38
got_import objDrawModel, 0x3C
got_import mathRnd, 0x40
got_import D_8008C958, 0x44
got_import objFreeObjectType, 0x48
got_import hitTrackGetHeights, 0x4C
got_import sqrtf, 0x50
got_import objMove, 0x54
got_import bitTableSet, 0x58
dll_gp_relocs
    .word SC_golden_nugge_setup
    .word SC_golden_nugge_control
    .word SC_golden_nugge_print
    .word SC_golden_nugge_free
    .word SC_golden_nugge_updateFall
    .word SC_golden_nugge_collect
dll_data_relocs
dll_got_end

dll_text

glabel SC_golden_nugge_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel SC_golden_nugge_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel SC_golden_nugge_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x28
/* 0028 */ sw     $s0, 0x18($sp)
/* 002C */ sw     $a2, 0x30($sp)
/* 0030 */ or     $a2, $a1, $zero
/* 0034 */ or     $s0, $a0, $zero
/* 0038 */ sw     $ra, 0x24($sp)
/* 003C */ sw     $gp, 0x20($sp)
/* 0040 */ sw     $s1, 0x1C($sp)
/* 0044 */ sw     $a1, 0x2C($sp)
/* 0048 */ lw     $t9, GOT_objAddObjectType($gp)
/* 004C */ lw     $s1, 0xB8($s0)
/* 0050 */ sw     $a2, 0x2C($sp)
/* 0054 */ or     $a0, $s0, $zero
/* 0058 */ jalr   $t9
/* 005C */ addiu  $a1, $zero, 0x5
/* 0060 */ lw     $gp, 0x20($sp)
/* 0064 */ or     $a0, $s0, $zero
/* 0068 */ addiu  $a1, $zero, 0x2
/* 006C */ lw     $t9, GOT_objAllocMessages($gp)
/* 0070 */ jalr   $t9
/* 0074 */ nop
/* 0078 */ lw     $a2, 0x2C($sp)
/* 007C */ lw     $gp, 0x20($sp)
/* 0080 */ lw     $t2, 0x50($s0)
/* 0084 */ lbu    $t6, 0x1B($a2)
/* 0088 */ lw     $v0, 0x54($s0)
/* 008C */ mtc1   $zero, $f6
/* 0090 */ sll    $t7, $t6, 8
/* 0094 */ sh     $t7, 0x0($s0)
/* 0098 */ lbu    $t8, 0x22($a2)
/* 009C */ sll    $t9, $t8, 8
/* 00A0 */ sh     $t9, 0x2($s0)
/* 00A4 */ lbu    $t0, 0x23($a2)
/* 00A8 */ sll    $t1, $t0, 8
/* 00AC */ sh     $t1, 0x4($s0)
/* 00B0 */ lwc1   $f4, 0x4($t2)
/* 00B4 */ swc1   $f4, 0x8($s0)
/* 00B8 */ lbu    $t3, 0x26($a2)
/* 00BC */ swc1   $f6, 0x28($s0)
/* 00C0 */ beqz   $v0, .LD0
/* 00C4 */ sb     $t3, 0xAD($s0)
/* 00C8 */ lbu    $t4, 0x1A($a2)
/* 00CC */ sh     $t4, 0x52($v0)
.LD0:
/* 00D0 */ lh     $t5, 0x2C($a2)
/* 00D4 */ addiu  $t6, $zero, 0x3C
/* 00D8 */ sb     $t6, 0xF($s1)
/* 00DC */ sh     $t5, 0xA($s1)
/* 00E0 */ lh     $t7, 0x24($a2)
/* 00E4 */ addiu  $at, $zero, -0x1
/* 00E8 */ sh     $t7, 0xC($s1)
/* 00EC */ lh     $a0, 0xC($s1)
/* 00F0 */ beq    $a0, $at, .L138
/* 00F4 */ nop
/* 00F8 */ lw     $t9, GOT_bitTableGet($gp)
/* 00FC */ sw     $a2, 0x2C($sp)
/* 0100 */ jalr   $t9
/* 0104 */ nop
/* 0108 */ lw     $gp, 0x20($sp)
/* 010C */ beqz   $v0, .L158
/* 0110 */ lw     $a2, 0x2C($sp)
/* 0114 */ lw     $t9, GOT_text($gp)
/* 0118 */ or     $a0, $s0, $zero
/* 011C */ addiu  $a1, $zero, 0x1
/* 0120 */ addiu  $t9, $t9, %lo(SC_golden_nugge_updateFall)
/* 0124 */ jalr   $t9
/* 0128 */ sw     $a2, 0x2C($sp)
/* 012C */ lw     $gp, 0x20($sp)
/* 0130 */ b      .L158
/* 0134 */ lw     $a2, 0x2C($sp)
.L138:
/* 0138 */ lw     $t9, GOT_text($gp)
/* 013C */ or     $a0, $s0, $zero
/* 0140 */ addiu  $a1, $zero, 0x1
/* 0144 */ addiu  $t9, $t9, %lo(SC_golden_nugge_updateFall)
/* 0148 */ jalr   $t9
/* 014C */ sw     $a2, 0x2C($sp)
/* 0150 */ lw     $gp, 0x20($sp)
/* 0154 */ lw     $a2, 0x2C($sp)
.L158:
/* 0158 */ lh     $t8, 0x1C($a2)
/* 015C */ addiu  $at, $zero, -0x1
/* 0160 */ sh     $t8, 0x8($s1)
/* 0164 */ lh     $a0, 0x8($s1)
/* 0168 */ beql   $a0, $at, .L18C
/* 016C */ sw     $zero, 0xDC($s0)
/* 0170 */ lw     $t9, GOT_bitTableGet($gp)
/* 0174 */ jalr   $t9
/* 0178 */ nop
/* 017C */ lw     $gp, 0x20($sp)
/* 0180 */ b      .L18C
/* 0184 */ sw     $v0, 0xDC($s0)
/* 0188 */ sw     $zero, 0xDC($s0)
.L18C:
/* 018C */ lw     $t9, 0xDC($s0)
/* 0190 */ bnel   $t9, $zero, .L214
/* 0194 */ lw     $ra, 0x24($sp)
/* 0198 */ lw     $t0, 0x50($s0)
/* 019C */ lui    $at, 0x4248
/* 01A0 */ lw     $v0, 0x18($t0)
/* 01A4 */ beql   $v0, $zero, .L1C8
/* 01A8 */ mtc1   $at, $f16
/* 01AC */ lb     $t1, 0x8($v0)
/* 01B0 */ mtc1   $t1, $f8
/* 01B4 */ nop
/* 01B8 */ cvt.s.w $f10, $f8
/* 01BC */ b      .L1D0
/* 01C0 */ swc1   $f10, 0x4($s1)
/* 01C4 */ mtc1   $at, $f16
.L1C8:
/* 01C8 */ nop
/* 01CC */ swc1   $f16, 0x4($s1)
.L1D0:
/* 01D0 */ lw     $t2, 0x50($s0)
/* 01D4 */ lw     $v0, 0x40($t2)
/* 01D8 */ beql   $v0, $zero, .L1FC
/* 01DC */ lw     $v0, 0x64($s0)
/* 01E0 */ lbu    $t3, 0xC($v0)
/* 01E4 */ sll    $t4, $t3, 2
/* 01E8 */ mtc1   $t4, $f18
/* 01EC */ nop
/* 01F0 */ cvt.s.w $f4, $f18
/* 01F4 */ swc1   $f4, 0x4($s1)
/* 01F8 */ lw     $v0, 0x64($s0)
.L1FC:
/* 01FC */ beql   $v0, $zero, .L214
/* 0200 */ lw     $ra, 0x24($sp)
/* 0204 */ lw     $t5, 0x30($v0)
/* 0208 */ ori    $t6, $t5, 0x810
/* 020C */ sw     $t6, 0x30($v0)
/* 0210 */ lw     $ra, 0x24($sp)
.L214:
/* 0214 */ lw     $s0, 0x18($sp)
/* 0218 */ lw     $s1, 0x1C($sp)
/* 021C */ jr     $ra
/* 0220 */ addiu  $sp, $sp, 0x28

# export 1
glabel SC_golden_nugge_control
/* 0224 */ lui    $gp, 0x0
/* 0228 */ ori    $gp, $gp, 0x0
/* 022C */ nop
/* 0230 */ addiu  $sp, $sp, -0x68
/* 0234 */ sw     $s0, 0x28($sp)
/* 0238 */ or     $s0, $a0, $zero
/* 023C */ sw     $ra, 0x34($sp)
/* 0240 */ sw     $gp, 0x30($sp)
/* 0244 */ sw     $s1, 0x2C($sp)
/* 0248 */ lbu    $t6, 0xAF($s0)
/* 024C */ lw     $s1, 0xB8($s0)
/* 0250 */ addiu  $at, $zero, -0x1
/* 0254 */ ori    $t7, $t6, 0x8
/* 0258 */ sb     $t7, 0xAF($s0)
/* 025C */ lh     $a1, 0xC($s1)
/* 0260 */ beq    $a1, $at, .L28C
/* 0264 */ nop
/* 0268 */ lw     $t9, GOT_bitTableGet($gp)
/* 026C */ or     $a0, $a1, $zero
/* 0270 */ jalr   $t9
/* 0274 */ nop
/* 0278 */ beqz   $v0, .L28C
/* 027C */ lw     $gp, 0x30($sp)
/* 0280 */ lbu    $t8, 0xE($s1)
/* 0284 */ ori    $t9, $t8, 0x1
/* 0288 */ sb     $t9, 0xE($s1)
.L28C:
/* 028C */ lw     $t1, GOT_D_8008C950($gp)
/* 0290 */ lb     $t0, 0xF($s1)
/* 0294 */ or     $a0, $s0, $zero
/* 0298 */ lbu    $t1, 0x0($t1)
/* 029C */ subu   $t2, $t0, $t1
/* 02A0 */ sb     $t2, 0xF($s1)
/* 02A4 */ lb     $t3, 0xF($s1)
/* 02A8 */ bgez   $t3, .L2B4
/* 02AC */ nop
/* 02B0 */ sb     $zero, 0xF($s1)
.L2B4:
/* 02B4 */ lw     $t9, GOT_objPopMessage($gp)
/* 02B8 */ addiu  $a1, $sp, 0x44
/* 02BC */ addiu  $a2, $sp, 0x58
/* 02C0 */ jalr   $t9
/* 02C4 */ or     $a3, $zero, $zero
/* 02C8 */ beqz   $v0, .L31C
/* 02CC */ lw     $gp, 0x30($sp)
.L2D0:
/* 02D0 */ lw     $t4, 0x44($sp)
/* 02D4 */ lui    $at, 0x7
/* 02D8 */ ori    $at, $at, 0xB
/* 02DC */ bne    $t4, $at, .L2FC
/* 02E0 */ nop
/* 02E4 */ lw     $t9, GOT_text($gp)
/* 02E8 */ or     $a0, $s0, $zero
/* 02EC */ addiu  $t9, $t9, %lo(SC_golden_nugge_collect)
/* 02F0 */ jalr   $t9
/* 02F4 */ nop
/* 02F8 */ lw     $gp, 0x30($sp)
.L2FC:
/* 02FC */ lw     $t9, GOT_objPopMessage($gp)
/* 0300 */ or     $a0, $s0, $zero
/* 0304 */ addiu  $a1, $sp, 0x44
/* 0308 */ addiu  $a2, $sp, 0x58
/* 030C */ jalr   $t9
/* 0310 */ or     $a3, $zero, $zero
/* 0314 */ bnez   $v0, .L2D0
/* 0318 */ lw     $gp, 0x30($sp)
.L31C:
/* 031C */ lh     $t5, 0x6($s0)
/* 0320 */ andi   $t6, $t5, 0x4000
/* 0324 */ bnel   $t6, $zero, .L538
/* 0328 */ lw     $ra, 0x34($sp)
/* 032C */ lw     $t7, 0xDC($s0)
/* 0330 */ beql   $t7, $zero, .L380
/* 0334 */ lbu    $t0, 0xE($s1)
/* 0338 */ lw     $v0, 0x54($s0)
/* 033C */ beql   $v0, $zero, .L354
/* 0340 */ lh     $a0, 0x8($s1)
/* 0344 */ lh     $t8, 0x58($v0)
/* 0348 */ ori    $t9, $t8, 0x100
/* 034C */ sh     $t9, 0x58($v0)
/* 0350 */ lh     $a0, 0x8($s1)
.L354:
/* 0354 */ addiu  $at, $zero, -0x1
/* 0358 */ beql   $a0, $at, .L538
/* 035C */ lw     $ra, 0x34($sp)
/* 0360 */ lw     $t9, GOT_bitTableGet($gp)
/* 0364 */ jalr   $t9
/* 0368 */ nop
/* 036C */ bnez   $v0, .L534
/* 0370 */ lw     $gp, 0x30($sp)
/* 0374 */ b      .L534
/* 0378 */ sw     $zero, 0xDC($s0)
/* 037C */ lbu    $t0, 0xE($s1)
.L380:
/* 0380 */ andi   $t1, $t0, 0x2
/* 0384 */ beql   $t1, $zero, .L3A0
/* 0388 */ lbu    $t4, 0xAF($s0)
/* 038C */ lbu    $t2, 0xAF($s0)
/* 0390 */ andi   $t3, $t2, 0xFFF7
/* 0394 */ b      .L3A8
/* 0398 */ sb     $t3, 0xAF($s0)
/* 039C */ lbu    $t4, 0xAF($s0)
.L3A0:
/* 03A0 */ ori    $t5, $t4, 0x8
/* 03A4 */ sb     $t5, 0xAF($s0)
.L3A8:
/* 03A8 */ lbu    $v0, 0xE($s1)
/* 03AC */ andi   $t6, $v0, 0x1
/* 03B0 */ beqz   $t6, .L3DC
/* 03B4 */ andi   $t7, $v0, 0x2
/* 03B8 */ bnez   $t7, .L3DC
/* 03BC */ nop
/* 03C0 */ lw     $t9, GOT_text($gp)
/* 03C4 */ or     $a0, $s0, $zero
/* 03C8 */ or     $a1, $zero, $zero
/* 03CC */ addiu  $t9, $t9, %lo(SC_golden_nugge_updateFall)
/* 03D0 */ jalr   $t9
/* 03D4 */ nop
/* 03D8 */ lw     $gp, 0x30($sp)
.L3DC:
/* 03DC */ lw     $t9, GOT_objGetPlayer($gp)
/* 03E0 */ jalr   $t9
/* 03E4 */ nop
/* 03E8 */ lw     $gp, 0x30($sp)
/* 03EC */ beqz   $v0, .L48C
/* 03F0 */ or     $v1, $v0, $zero
/* 03F4 */ lw     $t8, 0x50($s0)
/* 03F8 */ addiu  $a0, $s0, 0x18
/* 03FC */ lw     $v0, 0x18($t8)
/* 0400 */ beql   $v0, $zero, .L538
/* 0404 */ lw     $ra, 0x34($sp)
/* 0408 */ lw     $t9, GOT_vec3fDistance($gp)
/* 040C */ addiu  $a1, $v1, 0x18
/* 0410 */ sw     $v0, 0x4C($sp)
/* 0414 */ jalr   $t9
/* 0418 */ sw     $v1, 0x54($sp)
/* 041C */ lwc1   $f4, 0x4($s1)
/* 0420 */ lw     $gp, 0x30($sp)
/* 0424 */ lw     $v0, 0x4C($sp)
/* 0428 */ c.lt.s $f0, $f4
/* 042C */ mov.s  $f2, $f0
/* 0430 */ bc1fl  .L48C
/* 0434 */ swc1   $f2, 0x0($s1)
/* 0438 */ lb     $t9, 0xF($s1)
/* 043C */ bnel   $t9, $zero, .L48C
/* 0440 */ swc1   $f2, 0x0($s1)
/* 0444 */ lb     $t0, 0x9($v0)
/* 0448 */ lui    $a1, 0x7
/* 044C */ ori    $a1, $a1, 0xA
/* 0450 */ sll    $t1, $t0, 16
/* 0454 */ sw     $t1, 0x44($sp)
/* 0458 */ lbu    $t2, 0xAF($s0)
/* 045C */ lw     $a0, 0x54($sp)
/* 0460 */ andi   $t3, $t2, 0x1
/* 0464 */ beql   $t3, $zero, .L48C
/* 0468 */ swc1   $f2, 0x0($s1)
/* 046C */ lw     $t9, GOT_objSendMessage($gp)
/* 0470 */ or     $a2, $s0, $zero
/* 0474 */ or     $a3, $t1, $zero
/* 0478 */ jalr   $t9
/* 047C */ swc1   $f2, 0x48($sp)
/* 0480 */ lw     $gp, 0x30($sp)
/* 0484 */ lwc1   $f2, 0x48($sp)
/* 0488 */ swc1   $f2, 0x0($s1)
.L48C:
/* 048C */ lw     $t9, GOT_objGetHit($gp)
/* 0490 */ or     $a0, $s0, $zero
/* 0494 */ addiu  $a1, $sp, 0x50
/* 0498 */ addiu  $a2, $sp, 0x60
/* 049C */ jalr   $t9
/* 04A0 */ addiu  $a3, $sp, 0x5C
/* 04A4 */ beqz   $v0, .L534
/* 04A8 */ lw     $gp, 0x30($sp)
/* 04AC */ addiu  $v1, $zero, 0x14
.L4B0:
/* 04B0 */ lw     $t5, GOT_gDLL_partfx($gp)
/* 04B4 */ addiu  $t4, $zero, -0x1
/* 04B8 */ sw     $t4, 0x10($sp)
/* 04BC */ lw     $t5, 0x0($t5)
/* 04C0 */ sw     $zero, 0x14($sp)
/* 04C4 */ sw     $v1, 0x40($sp)
/* 04C8 */ lw     $t6, 0x0($t5)
/* 04CC */ or     $a0, $s0, $zero
/* 04D0 */ addiu  $a1, $zero, 0x424
/* 04D4 */ lw     $t9, 0x8($t6)  # gDLL_partfx[1]
/* 04D8 */ or     $a2, $zero, $zero
/* 04DC */ addiu  $a3, $zero, 0x2
/* 04E0 */ jalr   $t9
/* 04E4 */ nop
/* 04E8 */ lw     $v1, 0x40($sp)
/* 04EC */ lw     $gp, 0x30($sp)
/* 04F0 */ addiu  $v1, $v1, -0x1
/* 04F4 */ bnez   $v1, .L4B0
/* 04F8 */ nop
/* 04FC */ lw     $t7, GOT_gDLL_amsfx($gp)
/* 0500 */ sw     $zero, 0x10($sp)
/* 0504 */ sw     $zero, 0x14($sp)
/* 0508 */ lw     $t7, 0x0($t7)
/* 050C */ sw     $zero, 0x18($sp)
/* 0510 */ or     $a0, $s0, $zero
/* 0514 */ lw     $t8, 0x0($t7)
/* 0518 */ addiu  $a1, $zero, 0x613
/* 051C */ addiu  $a2, $zero, 0x7F
/* 0520 */ lw     $t9, 0xC($t8)  # gDLL_amsfx[2]
/* 0524 */ or     $a3, $zero, $zero
/* 0528 */ jalr   $t9
/* 052C */ nop
/* 0530 */ lw     $gp, 0x30($sp)
.L534:
/* 0534 */ lw     $ra, 0x34($sp)
.L538:
/* 0538 */ lw     $s0, 0x28($sp)
/* 053C */ lw     $s1, 0x2C($sp)
/* 0540 */ jr     $ra
/* 0544 */ addiu  $sp, $sp, 0x68

# export 2
glabel SC_golden_nugge_update
/* 0548 */ sw     $a0, 0x0($sp)
/* 054C */ jr     $ra
/* 0550 */ nop

# export 3
glabel SC_golden_nugge_print
/* 0554 */ lui    $gp, 0x0
/* 0558 */ ori    $gp, $gp, 0x0
/* 055C */ nop
/* 0560 */ addiu  $sp, $sp, -0x30
/* 0564 */ sw     $s0, 0x1C($sp)
/* 0568 */ or     $s0, $a0, $zero
/* 056C */ sw     $ra, 0x24($sp)
/* 0570 */ sw     $gp, 0x20($sp)
/* 0574 */ lb     $t6, 0x47($sp)
/* 0578 */ lw     $v0, 0xB8($s0)
/* 057C */ blezl  $t6, .L674
/* 0580 */ lw     $ra, 0x24($sp)
/* 0584 */ lw     $t7, 0xDC($s0)
/* 0588 */ or     $a0, $s0, $zero
/* 058C */ lw     $t8, 0x40($sp)
/* 0590 */ bnez   $t7, .L670
/* 0594 */ lui    $at, 0x3F80
/* 0598 */ lw     $t9, GOT_objDrawModel($gp)
/* 059C */ mtc1   $at, $f4
/* 05A0 */ sw     $t8, 0x10($sp)
/* 05A4 */ sw     $v0, 0x2C($sp)
/* 05A8 */ jalr   $t9
/* 05AC */ swc1   $f4, 0x14($sp)
/* 05B0 */ lw     $t9, 0x50($s0)
/* 05B4 */ lw     $gp, 0x20($sp)
/* 05B8 */ lw     $v0, 0x2C($sp)
/* 05BC */ lw     $t0, 0x18($t9)
/* 05C0 */ beql   $t0, $zero, .L674
/* 05C4 */ lw     $ra, 0x24($sp)
/* 05C8 */ lh     $t1, 0x46($s0)
/* 05CC */ addiu  $at, $zero, 0x27F
/* 05D0 */ bne    $t1, $at, .L670
/* 05D4 */ lui    $at, 0x437A
/* 05D8 */ mtc1   $at, $f8
/* 05DC */ lwc1   $f6, 0x0($v0)
/* 05E0 */ c.lt.s $f6, $f8
/* 05E4 */ nop
/* 05E8 */ bc1fl  .L674
/* 05EC */ lw     $ra, 0x24($sp)
/* 05F0 */ lw     $t9, GOT_mathRnd($gp)
/* 05F4 */ or     $a0, $zero, $zero
/* 05F8 */ addiu  $a1, $zero, 0xA
/* 05FC */ jalr   $t9
/* 0600 */ nop
/* 0604 */ bnez   $v0, .L644
/* 0608 */ lw     $gp, 0x20($sp)
/* 060C */ lw     $t3, GOT_gDLL_partfx($gp)
/* 0610 */ addiu  $t2, $zero, -0x1
/* 0614 */ sw     $t2, 0x10($sp)
/* 0618 */ lw     $t3, 0x0($t3)
/* 061C */ sw     $zero, 0x14($sp)
/* 0620 */ or     $a0, $s0, $zero
/* 0624 */ lw     $t4, 0x0($t3)
/* 0628 */ addiu  $a1, $zero, 0x423
/* 062C */ or     $a2, $zero, $zero
/* 0630 */ lw     $t9, 0x8($t4)  # gDLL_partfx[1]
/* 0634 */ addiu  $a3, $zero, 0x2
/* 0638 */ jalr   $t9
/* 063C */ nop
/* 0640 */ lw     $gp, 0x20($sp)
.L644:
/* 0644 */ lui    $at, 0x4336
/* 0648 */ mtc1   $at, $f10
/* 064C */ lw     $at, GOT_D_8008C958($gp)
/* 0650 */ lh     $t0, 0x0($s0)
/* 0654 */ lwc1   $f16, 0x0($at)
/* 0658 */ mul.s  $f18, $f10, $f16
/* 065C */ trunc.w.s $f4, $f18
/* 0660 */ mfc1   $t8, $f4
/* 0664 */ nop
/* 0668 */ addu   $t1, $t0, $t8
/* 066C */ sh     $t1, 0x0($s0)
.L670:
/* 0670 */ lw     $ra, 0x24($sp)
.L674:
/* 0674 */ lw     $s0, 0x1C($sp)
/* 0678 */ addiu  $sp, $sp, 0x30
/* 067C */ jr     $ra
/* 0680 */ nop

# export 4
glabel SC_golden_nugge_free
/* 0684 */ lui    $gp, 0x0
/* 0688 */ ori    $gp, $gp, 0x0
/* 068C */ nop
/* 0690 */ addiu  $sp, $sp, -0x20
/* 0694 */ sw     $ra, 0x1C($sp)
/* 0698 */ sw     $gp, 0x18($sp)
/* 069C */ sw     $a1, 0x24($sp)
/* 06A0 */ lw     $t9, GOT_objFreeObjectType($gp)
/* 06A4 */ addiu  $a1, $zero, 0x5
/* 06A8 */ jalr   $t9
/* 06AC */ nop
/* 06B0 */ lw     $gp, 0x18($sp)
/* 06B4 */ lw     $ra, 0x1C($sp)
/* 06B8 */ addiu  $sp, $sp, 0x20
/* 06BC */ jr     $ra
/* 06C0 */ nop

# export 5
glabel SC_golden_nugge_getModelFlags
/* 06C4 */ sw     $a0, 0x0($sp)
/* 06C8 */ addiu  $v0, $zero, 0x10
/* 06CC */ jr     $ra
/* 06D0 */ nop

# export 6
glabel SC_golden_nugge_getStateSize
/* 06D4 */ sw     $a0, 0x0($sp)
/* 06D8 */ sw     $a1, 0x4($sp)
/* 06DC */ addiu  $v0, $zero, 0x10
/* 06E0 */ jr     $ra
/* 06E4 */ nop

# Falls and bounces on the ground with a sound; can be put down at once.
glabel SC_golden_nugge_updateFall
/* 06E8 */ lui    $gp, 0x0
/* 06EC */ ori    $gp, $gp, 0x0
/* 06F0 */ nop
/* 06F4 */ addiu  $sp, $sp, -0x60
/* 06F8 */ sw     $s0, 0x24($sp)
/* 06FC */ or     $s0, $a0, $zero
/* 0700 */ sw     $ra, 0x2C($sp)
/* 0704 */ sw     $gp, 0x28($sp)
/* 0708 */ sw     $a1, 0x64($sp)
/* 070C */ lw     $t0, 0xB8($s0)
/* 0710 */ sw     $zero, 0x58($sp)
/* 0714 */ lw     $at, GOT_ro($gp)
/* 0718 */ lw     $a3, 0x14($s0)
/* 071C */ lw     $a2, 0x10($s0)
/* 0720 */ lw     $a1, 0xC($s0)
/* 0724 */ lw     $t9, GOT_hitTrackGetHeights($gp)
/* 0728 */ lwc1   $f2, %lo(ro_0)($at)
/* 072C */ addiu  $t6, $sp, 0x58
/* 0730 */ sw     $t6, 0x10($sp)
/* 0734 */ sw     $zero, 0x18($sp)
/* 0738 */ sw     $zero, 0x14($sp)
/* 073C */ or     $a0, $s0, $zero
/* 0740 */ sw     $t0, 0x5C($sp)
/* 0744 */ jalr   $t9
/* 0748 */ swc1   $f2, 0x54($sp)
/* 074C */ lw     $gp, 0x28($sp)
/* 0750 */ lw     $t0, 0x5C($sp)
/* 0754 */ lwc1   $f2, 0x54($sp)
/* 0758 */ or     $a0, $v0, $zero
/* 075C */ or     $v1, $zero, $zero
/* 0760 */ blez   $v0, .L7C8
/* 0764 */ or     $a1, $zero, $zero
/* 0768 */ lui    $at, 0xBF80
/* 076C */ mtc1   $at, $f12
/* 0770 */ mtc1   $zero, $f16
/* 0774 */ lwc1   $f14, 0x10($s0)
/* 0778 */ lw     $v0, 0x58($sp)
.L77C:
/* 077C */ lw     $t7, 0x0($v0)
/* 0780 */ lwc1   $f4, 0x0($t7)
/* 0784 */ sub.s  $f0, $f4, $f14
/* 0788 */ c.lt.s $f0, $f16
/* 078C */ nop
/* 0790 */ bc1fl  .L7A4
/* 0794 */ c.lt.s $f0, $f2
/* 0798 */ mul.s  $f0, $f0, $f12
/* 079C */ nop
/* 07A0 */ c.lt.s $f0, $f2
.L7A4:
/* 07A4 */ nop
/* 07A8 */ bc1fl  .L7BC
/* 07AC */ addiu  $v1, $v1, 0x1
/* 07B0 */ or     $a1, $v1, $zero
/* 07B4 */ mov.s  $f2, $f0
/* 07B8 */ addiu  $v1, $v1, 0x1
.L7BC:
/* 07BC */ slt    $at, $v1, $a0
/* 07C0 */ bnez   $at, .L77C
/* 07C4 */ addiu  $v0, $v0, 0x4
.L7C8:
/* 07C8 */ lw     $t8, 0x58($sp)
/* 07CC */ mtc1   $zero, $f16
/* 07D0 */ lbu    $t9, 0x67($sp)
/* 07D4 */ beqz   $t8, .L9E8
/* 07D8 */ nop
/* 07DC */ beqz   $t9, .L818
/* 07E0 */ sll    $v0, $a1, 2
/* 07E4 */ sll    $t1, $a1, 2
/* 07E8 */ addu   $t2, $t8, $t1
/* 07EC */ lw     $t3, 0x0($t2)
/* 07F0 */ lui    $at, 0x4110
/* 07F4 */ mtc1   $at, $f8
/* 07F8 */ lwc1   $f6, 0x0($t3)
/* 07FC */ add.s  $f10, $f6, $f8
/* 0800 */ swc1   $f10, 0x10($s0)
/* 0804 */ lbu    $t4, 0xE($t0)
/* 0808 */ ori    $t5, $t4, 0x2
/* 080C */ sb     $t5, 0xE($t0)
/* 0810 */ b      .L9E8
/* 0814 */ swc1   $f16, 0x28($s0)
.L818:
/* 0818 */ lui    $at, 0x4110
/* 081C */ mtc1   $at, $f4
/* 0820 */ lw     $t6, 0x58($sp)
/* 0824 */ lw     $at, GOT_D_8008C958($gp)
/* 0828 */ lwc1   $f0, 0x28($s0)
/* 082C */ addu   $t7, $t6, $v0
/* 0830 */ lw     $t9, 0x0($t7)
/* 0834 */ lwc1   $f8, 0x0($at)
/* 0838 */ lui    $at, 0xC080
/* 083C */ lwc1   $f18, 0x0($t9)
/* 0840 */ mul.s  $f10, $f0, $f8
/* 0844 */ add.s  $f6, $f18, $f4
/* 0848 */ lwc1   $f18, 0x10($s0)
/* 084C */ sub.s  $f2, $f6, $f10
/* 0850 */ c.lt.s $f2, $f18
/* 0854 */ nop
/* 0858 */ bc1f   .L88C
/* 085C */ nop
/* 0860 */ mtc1   $at, $f4
/* 0864 */ nop
/* 0868 */ c.lt.s $f4, $f0
/* 086C */ nop
/* 0870 */ bc1f   .L9E8
/* 0874 */ nop
/* 0878 */ lw     $at, GOT_ro($gp)
/* 087C */ lwc1   $f8, %lo(ro_4)($at)
/* 0880 */ sub.s  $f6, $f0, $f8
/* 0884 */ b      .L9E8
/* 0888 */ swc1   $f6, 0x28($s0)
.L88C:
/* 088C */ lw     $at, GOT_ro($gp)
/* 0890 */ swc1   $f2, 0x10($s0)
/* 0894 */ lwc1   $f10, %lo(ro_8)($at)
/* 0898 */ mul.s  $f18, $f0, $f10
/* 089C */ sub.s  $f4, $f16, $f18
/* 08A0 */ swc1   $f4, 0x28($s0)
/* 08A4 */ lwc1   $f0, 0x28($s0)
/* 08A8 */ lw     $t9, GOT_sqrtf($gp)
/* 08AC */ sw     $t0, 0x5C($sp)
/* 08B0 */ mul.s  $f12, $f0, $f0
/* 08B4 */ jalr   $t9
/* 08B8 */ sw     $v0, 0x3C($sp)
/* 08BC */ lui    $at, 0x3E80
/* 08C0 */ mtc1   $at, $f8
/* 08C4 */ lw     $v0, 0x3C($sp)
/* 08C8 */ lw     $t8, 0x58($sp)
/* 08CC */ c.lt.s $f0, $f8
/* 08D0 */ mtc1   $zero, $f16
/* 08D4 */ lw     $gp, 0x28($sp)
/* 08D8 */ lw     $t0, 0x5C($sp)
/* 08DC */ bc1f   .L90C
/* 08E0 */ addu   $t1, $t8, $v0
/* 08E4 */ lw     $t2, 0x0($t1)
/* 08E8 */ lui    $at, 0x4110
/* 08EC */ mtc1   $at, $f10
/* 08F0 */ lwc1   $f6, 0x0($t2)
/* 08F4 */ add.s  $f18, $f6, $f10
/* 08F8 */ swc1   $f18, 0x10($s0)
/* 08FC */ lbu    $t3, 0xE($t0)
/* 0900 */ ori    $t4, $t3, 0x2
/* 0904 */ sb     $t4, 0xE($t0)
/* 0908 */ swc1   $f16, 0x28($s0)
.L90C:
/* 090C */ lui    $at, 0x42FE
/* 0910 */ mtc1   $at, $f4
/* 0914 */ addiu  $v0, $zero, 0x1
/* 0918 */ lui    $at, 0x4F00
/* 091C */ mul.s  $f8, $f0, $f4
/* 0920 */ cfc1   $t5, $31
/* 0924 */ ctc1   $v0, $31
/* 0928 */ nop
/* 092C */ cvt.w.s $f6, $f8
/* 0930 */ cfc1   $v0, $31
/* 0934 */ nop
/* 0938 */ andi   $v0, $v0, 0x78
/* 093C */ beql   $v0, $zero, .L98C
/* 0940 */ mfc1   $v0, $f6
/* 0944 */ mtc1   $at, $f6
/* 0948 */ addiu  $v0, $zero, 0x1
/* 094C */ sub.s  $f6, $f8, $f6
/* 0950 */ ctc1   $v0, $31
/* 0954 */ nop
/* 0958 */ cvt.w.s $f6, $f6
/* 095C */ cfc1   $v0, $31
/* 0960 */ nop
/* 0964 */ andi   $v0, $v0, 0x78
/* 0968 */ bnez   $v0, .L980
/* 096C */ nop
/* 0970 */ mfc1   $v0, $f6
/* 0974 */ lui    $at, 0x8000
/* 0978 */ b      .L998
/* 097C */ or     $v0, $v0, $at
.L980:
/* 0980 */ b      .L998
/* 0984 */ addiu  $v0, $zero, -0x1
/* 0988 */ mfc1   $v0, $f6
.L98C:
/* 098C */ nop
/* 0990 */ bltz   $v0, .L980
/* 0994 */ nop
.L998:
/* 0998 */ ctc1   $t5, $31
/* 099C */ sltiu  $at, $v0, 0x80
/* 09A0 */ bnez   $at, .L9AC
/* 09A4 */ or     $v1, $v0, $zero
/* 09A8 */ addiu  $v1, $zero, 0x7F
.L9AC:
/* 09AC */ lw     $t6, GOT_gDLL_amsfx($gp)
/* 09B0 */ sw     $zero, 0x10($sp)
/* 09B4 */ sw     $zero, 0x14($sp)
/* 09B8 */ lw     $t6, 0x0($t6)
/* 09BC */ sw     $zero, 0x18($sp)
/* 09C0 */ or     $a0, $s0, $zero
/* 09C4 */ lw     $t7, 0x0($t6)
/* 09C8 */ addiu  $a1, $zero, 0x613
/* 09CC */ andi   $a2, $v1, 0xFF
/* 09D0 */ lw     $t9, 0xC($t7)  # gDLL_amsfx[2]
/* 09D4 */ or     $a3, $zero, $zero
/* 09D8 */ jalr   $t9
/* 09DC */ nop
/* 09E0 */ mtc1   $zero, $f16
/* 09E4 */ lw     $gp, 0x28($sp)
.L9E8:
/* 09E8 */ lw     $at, GOT_D_8008C958($gp)
/* 09EC */ lwc1   $f10, 0x28($s0)
/* 09F0 */ lw     $t9, GOT_objMove($gp)
/* 09F4 */ lwc1   $f18, 0x0($at)
/* 09F8 */ mfc1   $a1, $f16
/* 09FC */ mfc1   $a3, $f16
/* 0A00 */ mul.s  $f4, $f10, $f18
/* 0A04 */ or     $a0, $s0, $zero
/* 0A08 */ mfc1   $a2, $f4
/* 0A0C */ jalr   $t9
/* 0A10 */ nop
/* 0A14 */ lw     $gp, 0x28($sp)
/* 0A18 */ lw     $ra, 0x2C($sp)
/* 0A1C */ lw     $s0, 0x24($sp)
/* 0A20 */ addiu  $sp, $sp, 0x60
/* 0A24 */ jr     $ra
/* 0A28 */ nop

# Sets its bit, counts up a second one and hides.
glabel SC_golden_nugge_collect
/* 0A2C */ lui    $gp, 0x0
/* 0A30 */ ori    $gp, $gp, 0x0
/* 0A34 */ nop
/* 0A38 */ addiu  $sp, $sp, -0x28
/* 0A3C */ sw     $ra, 0x1C($sp)
/* 0A40 */ sw     $gp, 0x18($sp)
/* 0A44 */ or     $a2, $a0, $zero
/* 0A48 */ lw     $t6, 0x50($a2)
/* 0A4C */ lw     $v0, 0xB8($a2)
/* 0A50 */ lw     $v1, 0x4C($a2)
/* 0A54 */ lw     $t7, 0x18($t6)
/* 0A58 */ beql   $t7, $zero, .LAEC
/* 0A5C */ lw     $ra, 0x1C($sp)
/* 0A60 */ lh     $a0, 0x8($v0)
/* 0A64 */ addiu  $at, $zero, -0x1
/* 0A68 */ beql   $a0, $at, .LA94
/* 0A6C */ lh     $a0, 0x2C($v1)
/* 0A70 */ lw     $t9, GOT_bitTableSet($gp)
/* 0A74 */ addiu  $a1, $zero, 0x1
/* 0A78 */ sw     $v1, 0x20($sp)
/* 0A7C */ jalr   $t9
/* 0A80 */ sw     $a2, 0x28($sp)
/* 0A84 */ lw     $gp, 0x18($sp)
/* 0A88 */ lw     $v1, 0x20($sp)
/* 0A8C */ lw     $a2, 0x28($sp)
/* 0A90 */ lh     $a0, 0x2C($v1)
.LA94:
/* 0A94 */ blezl  $a0, .LAD8
/* 0A98 */ lw     $t8, 0x50($a2)
/* 0A9C */ lw     $t9, GOT_bitTableGet($gp)
/* 0AA0 */ sw     $v1, 0x20($sp)
/* 0AA4 */ sw     $a2, 0x28($sp)
/* 0AA8 */ jalr   $t9
/* 0AAC */ nop
/* 0AB0 */ lw     $gp, 0x18($sp)
/* 0AB4 */ lw     $v1, 0x20($sp)
/* 0AB8 */ addiu  $a1, $v0, 0x1
/* 0ABC */ lw     $t9, GOT_bitTableSet($gp)
/* 0AC0 */ lh     $a0, 0x2C($v1)
/* 0AC4 */ jalr   $t9
/* 0AC8 */ nop
/* 0ACC */ lw     $gp, 0x18($sp)
/* 0AD0 */ lw     $a2, 0x28($sp)
/* 0AD4 */ lw     $t8, 0x50($a2)
.LAD8:
/* 0AD8 */ addiu  $t9, $zero, 0x1
/* 0ADC */ lwc1   $f4, 0x4($t8)
/* 0AE0 */ sw     $t9, 0xDC($a2)
/* 0AE4 */ swc1   $f4, 0x8($a2)
/* 0AE8 */ lw     $ra, 0x1C($sp)
.LAEC:
/* 0AEC */ addiu  $sp, $sp, 0x28
/* 0AF0 */ jr     $ra
/* 0AF4 */ nop

# Sets the flag that lets it fall.
# export 7
glabel SC_golden_nugge_startFall
/* 0AF8 */ lw     $v0, 0xB8($a0)
/* 0AFC */ lbu    $t6, 0xE($v0)
/* 0B00 */ ori    $t7, $t6, 0x1
/* 0B04 */ sb     $t7, 0xE($v0)
/* 0B08 */ jr     $ra
/* 0B0C */ nop

# Copies the position of another object.
# export 8
glabel SC_golden_nugge_setPosition
/* 0B10 */ lwc1   $f4, 0xC($a1)
/* 0B14 */ swc1   $f4, 0xC($a0)
/* 0B18 */ lwc1   $f6, 0x10($a1)
/* 0B1C */ swc1   $f6, 0x10($a0)
/* 0B20 */ lwc1   $f8, 0x14($a1)
/* 0B24 */ swc1   $f8, 0x14($a0)
/* 0B28 */ lwc1   $f10, 0x18($a1)
/* 0B2C */ swc1   $f10, 0x18($a0)
/* 0B30 */ lwc1   $f16, 0x1C($a1)
/* 0B34 */ swc1   $f16, 0x1C($a0)
/* 0B38 */ lwc1   $f18, 0x20($a1)
/* 0B3C */ swc1   $f18, 0x20($a0)
/* 0B40 */ jr     $ra
/* 0B44 */ nop
/* 0B48 */ nop
/* 0B4C */ nop

dll_rodata
ro_0:
    .word 0x461C4000  # 10000f
ro_4:
    .word 0x3E2E147B  # 0.17f
ro_8:
    .word 0x3ECCCCCD  # 0.4f
    .word 0x00000000
