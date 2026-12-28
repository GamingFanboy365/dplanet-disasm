# DLL 316 (id 0x806B): fruit (objects: fruit, treebean)
# text 0x1B20, rodata 0xC0, data 0x0, bss 0x0
.include "dll.inc"

dll_header 10, 1, 0
dll_ctor   fruit_ctor
dll_dtor   fruit_dtor
dll_export fruit_setup  # 0
dll_export fruit_control  # 1
dll_export fruit_update  # 2
dll_export fruit_print  # 3
dll_export fruit_free  # 4
dll_export fruit_getModelFlags  # 5
dll_export fruit_getStateSize  # 6
dll_export fruit_clearTree  # 7
dll_export fruit_setPosition  # 8
dll_export fruit_getState  # 9
dll_header_end

dll_got
got_import mathRnd, 0x10
got_import objSetModelNo, 0x14
got_import bitTableGet, 0x18
got_import hitTrackHeightBelow, 0x1C
got_import objAllocMessages, 0x20
got_import objPopMessage, 0x24
got_import objGetPlayer, 0x28
got_import D_8008C958, 0x2C
got_import objGetHit, 0x30
got_import gDLL_newday, 0x34
got_import objAdvanceAnim, 0x38
got_import objFindTexture, 0x3C
got_import gDLL_waterfx, 0x40
got_import sqrtf, 0x44
got_import objDrawModel, 0x48
got_import gDLL_expgfx, 0x4C
got_import vec3fDistanceXZ, 0x50
got_import vec3fDistance, 0x54
got_import gDLL_animseq, 0x58
got_import objSendMessage, 0x5C
got_import bitTableSet, 0x60
got_import func_800267A4, 0x64
got_import gDLL_amsfx, 0x68
got_import D_8008C950, 0x6C
got_import objDelete, 0x70
got_import gDLL_partfx, 0x74
dll_gp_relocs
    .word fruit_setup
    .word fruit_control
    .word fruit_fallToWater
    .word fruit_fallToGround
    .word fruit_landFirst
    .word fruit_landAgain
    .word fruit_solveFallTime
    .word fruit_print
    .word fruit_free
    .word fruit_checkPickUp
    .word fruit_collect
    .word fruit_startFall
    .word fruit_growBud
    .word fruit_grow
    .word fruit_setRipe
    .word fruit_updateShadow
    .word fruit_remove
    .word fruit_knockOffBud
    .word fruit_dropPetals
dll_data_relocs
dll_got_end

dll_text

glabel fruit_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel fruit_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel fruit_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x40
/* 0028 */ lui    $at, 0x42C8
/* 002C */ sw     $s1, 0x24($sp)
/* 0030 */ sw     $a2, 0x48($sp)
/* 0034 */ mtc1   $at, $f16
/* 0038 */ or     $a2, $a1, $zero
/* 003C */ or     $s1, $a0, $zero
/* 0040 */ sw     $ra, 0x2C($sp)
/* 0044 */ sw     $gp, 0x28($sp)
/* 0048 */ sw     $s0, 0x20($sp)
/* 004C */ sw     $a1, 0x44($sp)
/* 0050 */ lhu    $t6, 0xB0($s1)
/* 0054 */ lw     $s0, 0xB8($s1)
/* 0058 */ ori    $t7, $t6, 0x2000
/* 005C */ sh     $t7, 0xB0($s1)
/* 0060 */ lw     $t8, 0x18($a2)
/* 0064 */ sw     $t8, 0x0($s0)
/* 0068 */ lhu    $t9, 0x1C($a2)
/* 006C */ mtc1   $t9, $f4
/* 0070 */ bgez   $t9, .L88
/* 0074 */ cvt.s.w $f6, $f4
/* 0078 */ lui    $at, 0x4F80
/* 007C */ mtc1   $at, $f8
/* 0080 */ nop
/* 0084 */ add.s  $f6, $f6, $f8
.L88:
/* 0088 */ swc1   $f6, 0x4($s0)
/* 008C */ lhu    $t0, 0x1E($a2)
/* 0090 */ mtc1   $t0, $f10
/* 0094 */ bgez   $t0, .LAC
/* 0098 */ cvt.s.w $f4, $f10
/* 009C */ lui    $at, 0x4F80
/* 00A0 */ mtc1   $at, $f8
/* 00A4 */ nop
/* 00A8 */ add.s  $f4, $f4, $f8
.LAC:
/* 00AC */ swc1   $f4, 0x8($s0)
/* 00B0 */ lbu    $t1, 0x20($a2)
/* 00B4 */ mtc1   $t1, $f6
/* 00B8 */ bgez   $t1, .LD0
/* 00BC */ cvt.s.w $f10, $f6
/* 00C0 */ lui    $at, 0x4F80
/* 00C4 */ mtc1   $at, $f8
/* 00C8 */ nop
/* 00CC */ add.s  $f10, $f10, $f8
.LD0:
/* 00D0 */ div.s  $f4, $f10, $f16
/* 00D4 */ lui    $at, 0x4F80
/* 00D8 */ swc1   $f4, 0x10($s0)
/* 00DC */ lbu    $t2, 0x21($a2)
/* 00E0 */ mtc1   $t2, $f6
/* 00E4 */ bgez   $t2, .LF8
/* 00E8 */ cvt.s.w $f8, $f6
/* 00EC */ mtc1   $at, $f10
/* 00F0 */ nop
/* 00F4 */ add.s  $f8, $f8, $f10
.LF8:
/* 00F8 */ div.s  $f4, $f8, $f16
/* 00FC */ lwc1   $f6, 0x10($s0)
/* 0100 */ lui    $at, 0x4F80
/* 0104 */ add.s  $f10, $f4, $f6
/* 0108 */ swc1   $f10, 0x14($s0)
/* 010C */ lbu    $t3, 0x22($a2)
/* 0110 */ mtc1   $t3, $f8
/* 0114 */ bgez   $t3, .L128
/* 0118 */ cvt.s.w $f4, $f8
/* 011C */ mtc1   $at, $f6
/* 0120 */ nop
/* 0124 */ add.s  $f4, $f4, $f6
.L128:
/* 0128 */ div.s  $f10, $f4, $f16
/* 012C */ lwc1   $f8, 0x14($s0)
/* 0130 */ lui    $at, 0x4F80
/* 0134 */ add.s  $f6, $f10, $f8
/* 0138 */ swc1   $f6, 0x18($s0)
/* 013C */ lbu    $t4, 0x23($a2)
/* 0140 */ lwc1   $f18, 0x18($s0)
/* 0144 */ mtc1   $t4, $f4
/* 0148 */ bgez   $t4, .L15C
/* 014C */ cvt.s.w $f10, $f4
/* 0150 */ mtc1   $at, $f8
/* 0154 */ nop
/* 0158 */ add.s  $f10, $f10, $f8
.L15C:
/* 015C */ div.s  $f6, $f10, $f16
/* 0160 */ lui    $at, 0x4F80
/* 0164 */ add.s  $f4, $f6, $f18
/* 0168 */ swc1   $f4, 0x1C($s0)
/* 016C */ lbu    $t5, 0x24($a2)
/* 0170 */ mtc1   $t5, $f8
/* 0174 */ bgez   $t5, .L188
/* 0178 */ cvt.s.w $f10, $f8
/* 017C */ mtc1   $at, $f6
/* 0180 */ nop
/* 0184 */ add.s  $f10, $f10, $f6
.L188:
/* 0188 */ div.s  $f4, $f10, $f16
/* 018C */ lui    $at, 0x3F80
/* 0190 */ addiu  $a0, $zero, -0x8000
/* 0194 */ addiu  $a1, $zero, 0x7FFF
/* 0198 */ swc1   $f4, 0x20($s0)
/* 019C */ lb     $t6, 0x25($a2)
/* 01A0 */ sh     $zero, 0x38($s0)
/* 01A4 */ mtc1   $t6, $f8
/* 01A8 */ nop
/* 01AC */ cvt.s.w $f6, $f8
/* 01B0 */ mtc1   $at, $f8
/* 01B4 */ lw     $at, GOT_ro($gp)
/* 01B8 */ swc1   $f8, 0x24($s0)
/* 01BC */ lwc1   $f8, 0x4($s0)
/* 01C0 */ div.s  $f10, $f6, $f16
/* 01C4 */ mtc1   $zero, $f6
/* 01C8 */ mul.s  $f2, $f8, $f18
/* 01CC */ swc1   $f6, 0x3C($s0)
/* 01D0 */ mul.s  $f12, $f2, $f2
/* 01D4 */ swc1   $f10, 0x28($s0)
/* 01D8 */ lwc1   $f0, 0x28($s0)
/* 01DC */ add.s  $f4, $f0, $f0
/* 01E0 */ mul.s  $f14, $f12, $f12
/* 01E4 */ swc1   $f4, 0x28($s0)
/* 01E8 */ lwc1   $f10, %lo(ro_84)($at)
/* 01EC */ mtc1   $zero, $f4
/* 01F0 */ lui    $at, 0x3B80
/* 01F4 */ swc1   $f10, 0x40($s0)
/* 01F8 */ mul.s  $f6, $f14, $f14
/* 01FC */ mtc1   $at, $f10
/* 0200 */ swc1   $f4, 0x44($s0)
/* 0204 */ mul.s  $f4, $f6, $f10
/* 0208 */ swc1   $f4, 0x50($s0)
/* 020C */ lw     $t9, GOT_mathRnd($gp)
/* 0210 */ sw     $a2, 0x44($sp)
/* 0214 */ jalr   $t9
/* 0218 */ nop
/* 021C */ lw     $gp, 0x28($sp)
/* 0220 */ sh     $v0, 0x0($s1)
/* 0224 */ or     $a0, $s1, $zero
/* 0228 */ lw     $at, GOT_ro($gp)
/* 022C */ or     $a1, $zero, $zero
/* 0230 */ lwc1   $f8, %lo(ro_88)($at)
/* 0234 */ swc1   $f8, 0x8($s1)
/* 0238 */ lw     $t9, GOT_objSetModelNo($gp)
/* 023C */ jalr   $t9
/* 0240 */ nop
/* 0244 */ lw     $a2, 0x44($sp)
/* 0248 */ addiu  $at, $zero, -0x1
/* 024C */ lw     $gp, 0x28($sp)
/* 0250 */ lh     $a0, 0x26($a2)
/* 0254 */ beql   $a0, $at, .L294
/* 0258 */ lwc1   $f10, 0x8($s0)
/* 025C */ lw     $t9, GOT_bitTableGet($gp)
/* 0260 */ sw     $a2, 0x44($sp)
/* 0264 */ jalr   $t9
/* 0268 */ nop
/* 026C */ lw     $gp, 0x28($sp)
/* 0270 */ beqz   $v0, .L290
/* 0274 */ lw     $a2, 0x44($sp)
/* 0278 */ lui    $at, 0x4274
/* 027C */ mtc1   $at, $f6
/* 0280 */ addiu  $t7, $zero, 0x6
/* 0284 */ sb     $t7, 0x3A($s0)
/* 0288 */ b      .L340
/* 028C */ swc1   $f6, 0x8($s0)
.L290:
/* 0290 */ lwc1   $f10, 0x8($s0)
.L294:
/* 0294 */ lwc1   $f4, 0x4($s0)
/* 0298 */ lwc1   $f8, 0x10($s0)
/* 029C */ div.s  $f0, $f10, $f4
/* 02A0 */ c.lt.s $f0, $f8
/* 02A4 */ nop
/* 02A8 */ bc1fl  .L2BC
/* 02AC */ lwc1   $f6, 0x14($s0)
/* 02B0 */ b      .L340
/* 02B4 */ sb     $zero, 0x3A($s0)
/* 02B8 */ lwc1   $f6, 0x14($s0)
.L2BC:
/* 02BC */ c.lt.s $f0, $f6
/* 02C0 */ nop
/* 02C4 */ bc1fl  .L2FC
/* 02C8 */ lwc1   $f10, 0x18($s0)
/* 02CC */ lw     $t9, GOT_text($gp)
/* 02D0 */ or     $a0, $s1, $zero
/* 02D4 */ sw     $a2, 0x44($sp)
/* 02D8 */ addiu  $t9, $t9, %lo(fruit_setFullSize)
/* 02DC */ jalr   $t9
/* 02E0 */ nop
/* 02E4 */ lw     $gp, 0x28($sp)
/* 02E8 */ lw     $a2, 0x44($sp)
/* 02EC */ addiu  $t8, $zero, 0x1
/* 02F0 */ b      .L340
/* 02F4 */ sb     $t8, 0x3A($s0)
/* 02F8 */ lwc1   $f10, 0x18($s0)
.L2FC:
/* 02FC */ addiu  $t9, $zero, 0x2
/* 0300 */ c.lt.s $f0, $f10
/* 0304 */ nop
/* 0308 */ bc1f   .L318
/* 030C */ nop
/* 0310 */ b      .L340
/* 0314 */ sb     $t9, 0x3A($s0)
.L318:
/* 0318 */ lw     $t9, GOT_text($gp)
/* 031C */ or     $a0, $s1, $zero
/* 0320 */ sw     $a2, 0x44($sp)
/* 0324 */ addiu  $t9, $t9, %lo(fruit_setRipe)
/* 0328 */ jalr   $t9
/* 032C */ nop
/* 0330 */ lw     $gp, 0x28($sp)
/* 0334 */ lw     $a2, 0x44($sp)
/* 0338 */ addiu  $t0, $zero, 0x3
/* 033C */ sb     $t0, 0x3A($s0)
.L340:
/* 0340 */ lw     $v1, 0x64($s1)
/* 0344 */ beqz   $v1, .L3DC
/* 0348 */ nop
/* 034C */ lbu    $t1, 0x28($a2)
/* 0350 */ addiu  $t3, $zero, 0x1000
/* 0354 */ or     $a0, $s1, $zero
/* 0358 */ andi   $t2, $t1, 0x1
/* 035C */ beqz   $t2, .L36C
/* 0360 */ addiu  $t4, $s0, 0x30
/* 0364 */ b      .L3DC
/* 0368 */ sw     $t3, 0x30($v1)
.L36C:
/* 036C */ lw     $t9, GOT_hitTrackHeightBelow($gp)
/* 0370 */ lw     $a1, 0xC($s1)
/* 0374 */ lw     $a2, 0x10($s1)
/* 0378 */ lw     $a3, 0x14($s1)
/* 037C */ sw     $v1, 0x34($sp)
/* 0380 */ sw     $zero, 0x14($sp)
/* 0384 */ jalr   $t9
/* 0388 */ sw     $t4, 0x10($sp)
/* 038C */ lw     $gp, 0x28($sp)
/* 0390 */ bnez   $v0, .L3A4
/* 0394 */ lw     $v1, 0x34($sp)
/* 0398 */ lbu    $t5, 0x56($s0)
/* 039C */ ori    $t6, $t5, 0x1
/* 03A0 */ sb     $t6, 0x56($s0)
.L3A4:
/* 03A4 */ lw     $t7, 0x30($v1)
/* 03A8 */ ori    $t8, $t7, 0x30
/* 03AC */ sw     $t8, 0x30($v1)
/* 03B0 */ ori    $t0, $t8, 0xC00
/* 03B4 */ sw     $t0, 0x30($v1)
/* 03B8 */ lwc1   $f4, 0xC($s1)
/* 03BC */ swc1   $f4, 0x20($v1)
/* 03C0 */ lwc1   $f6, 0x30($s0)
/* 03C4 */ lwc1   $f8, 0x10($s1)
/* 03C8 */ sub.s  $f10, $f8, $f6
/* 03CC */ swc1   $f10, 0x24($v1)
/* 03D0 */ lwc1   $f4, 0x14($s1)
/* 03D4 */ sb     $zero, 0x40($v1)
/* 03D8 */ swc1   $f4, 0x28($v1)
.L3DC:
/* 03DC */ lw     $t9, GOT_objAllocMessages($gp)
/* 03E0 */ or     $a0, $s1, $zero
/* 03E4 */ addiu  $a1, $zero, 0x2
/* 03E8 */ jalr   $t9
/* 03EC */ nop
/* 03F0 */ lw     $gp, 0x28($sp)
/* 03F4 */ lw     $ra, 0x2C($sp)
/* 03F8 */ lw     $s0, 0x20($sp)
/* 03FC */ lw     $s1, 0x24($sp)
/* 0400 */ jr     $ra
/* 0404 */ addiu  $sp, $sp, 0x40

# export 1
glabel fruit_control
/* 0408 */ lui    $gp, 0x0
/* 040C */ ori    $gp, $gp, 0x0
/* 0410 */ nop
/* 0414 */ addiu  $sp, $sp, -0x58
/* 0418 */ sw     $s1, 0x1C($sp)
/* 041C */ or     $s1, $a0, $zero
/* 0420 */ sw     $ra, 0x24($sp)
/* 0424 */ sw     $gp, 0x20($sp)
/* 0428 */ sw     $s0, 0x18($sp)
/* 042C */ lw     $s0, 0xB8($s1)
/* 0430 */ lw     $t6, 0x4C($s1)
/* 0434 */ sw     $zero, 0x40($sp)
/* 0438 */ or     $a0, $s1, $zero
/* 043C */ sw     $t6, 0x50($sp)
/* 0440 */ lbu    $v0, 0x56($s0)
/* 0444 */ andi   $t7, $v0, 0x4
/* 0448 */ beql   $t7, $zero, .L4EC
/* 044C */ andi   $t2, $v0, 0x2
/* 0450 */ lw     $t9, GOT_objPopMessage($gp)
/* 0454 */ addiu  $a1, $sp, 0x40
/* 0458 */ or     $a2, $zero, $zero
/* 045C */ jalr   $t9
/* 0460 */ or     $a3, $zero, $zero
/* 0464 */ beqz   $v0, .L4DC
/* 0468 */ lw     $gp, 0x20($sp)
.L46C:
/* 046C */ lw     $t8, 0x40($sp)
/* 0470 */ lui    $at, 0x7
/* 0474 */ ori    $at, $at, 0xB
/* 0478 */ bne    $t8, $at, .L4BC
/* 047C */ nop
/* 0480 */ lw     $t9, GOT_objGetPlayer($gp)
/* 0484 */ jalr   $t9
/* 0488 */ nop
/* 048C */ lw     $gp, 0x20($sp)
/* 0490 */ or     $a0, $s1, $zero
/* 0494 */ or     $a1, $v0, $zero
/* 0498 */ lw     $t9, GOT_text($gp)
/* 049C */ or     $a2, $s0, $zero
/* 04A0 */ addiu  $t9, $t9, %lo(fruit_collect)
/* 04A4 */ jalr   $t9
/* 04A8 */ nop
/* 04AC */ lbu    $t9, 0x56($s0)
/* 04B0 */ lw     $gp, 0x20($sp)
/* 04B4 */ andi   $t0, $t9, 0xFFFB
/* 04B8 */ sb     $t0, 0x56($s0)
.L4BC:
/* 04BC */ lw     $t9, GOT_objPopMessage($gp)
/* 04C0 */ or     $a0, $s1, $zero
/* 04C4 */ addiu  $a1, $sp, 0x40
/* 04C8 */ or     $a2, $zero, $zero
/* 04CC */ jalr   $t9
/* 04D0 */ or     $a3, $zero, $zero
/* 04D4 */ bnez   $v0, .L46C
/* 04D8 */ lw     $gp, 0x20($sp)
.L4DC:
/* 04DC */ lbu    $v0, 0x56($s0)
/* 04E0 */ andi   $t1, $v0, 0x4
/* 04E4 */ bnez   $t1, .LB38
/* 04E8 */ andi   $t2, $v0, 0x2
.L4EC:
/* 04EC */ bnez   $t2, .LB38
/* 04F0 */ andi   $t3, $v0, 0x1
/* 04F4 */ beqz   $t3, .L518
/* 04F8 */ lw     $t4, 0x50($sp)
/* 04FC */ lw     $t9, GOT_text($gp)
/* 0500 */ or     $a0, $s1, $zero
/* 0504 */ addiu  $t9, $t9, %lo(fruit_remove)
/* 0508 */ jalr   $t9
/* 050C */ nop
/* 0510 */ b      .LB38
/* 0514 */ lw     $gp, 0x20($sp)
.L518:
/* 0518 */ lbu    $t5, 0x28($t4)
/* 051C */ andi   $t6, $t5, 0x1
/* 0520 */ bnez   $t6, .L544
/* 0524 */ nop
/* 0528 */ lw     $t9, GOT_text($gp)
/* 052C */ or     $a0, $s1, $zero
/* 0530 */ lw     $a1, 0x64($s1)
/* 0534 */ addiu  $t9, $t9, %lo(fruit_updateShadow)
/* 0538 */ jalr   $t9
/* 053C */ or     $a2, $s0, $zero
/* 0540 */ lw     $gp, 0x20($sp)
.L544:
/* 0544 */ lw     $v1, GOT_D_8008C958($gp)
/* 0548 */ lwc1   $f4, 0x8($s0)
/* 054C */ lwc1   $f10, 0xC($s0)
/* 0550 */ lwc1   $f6, 0x0($v1)
/* 0554 */ add.s  $f8, $f4, $f6
/* 0558 */ lwc1   $f4, 0x4($s0)
/* 055C */ swc1   $f8, 0x8($s0)
/* 0560 */ lwc1   $f0, 0x8($s0)
/* 0564 */ lwc1   $f16, 0x0($v1)
/* 0568 */ div.s  $f6, $f0, $f4
/* 056C */ add.s  $f18, $f10, $f16
/* 0570 */ swc1   $f18, 0xC($s0)
/* 0574 */ swc1   $f6, 0x4C($sp)
/* 0578 */ lbu    $t7, 0x3A($s0)
/* 057C */ sltiu  $at, $t7, 0x7
/* 0580 */ beql   $at, $zero, .LB3C
/* 0584 */ lw     $ra, 0x24($sp)
/* 0588 */ lw     $at, GOT_ro($gp)
/* 058C */ sll    $t7, $t7, 2
/* 0590 */ addu   $at, $at, $t7
/* 0594 */ lw     $t7, %lo(jtbl_8C)($at)
/* 0598 */ addu   $t7, $t7, $gp
/* 059C */ jr     $t7
/* 05A0 */ nop
.L5A4:
/* 05A4 */ lw     $t9, GOT_objGetHit($gp)
/* 05A8 */ or     $a0, $s1, $zero
/* 05AC */ or     $a1, $zero, $zero
/* 05B0 */ or     $a2, $zero, $zero
/* 05B4 */ jalr   $t9
/* 05B8 */ or     $a3, $zero, $zero
/* 05BC */ bnez   $v0, .L5EC
/* 05C0 */ lw     $gp, 0x20($sp)
/* 05C4 */ lw     $t8, 0x50($sp)
/* 05C8 */ addiu  $at, $zero, -0x1
/* 05CC */ lh     $a0, 0x26($t8)
/* 05D0 */ beql   $a0, $at, .L60C
/* 05D4 */ lwc1   $f8, 0x10($s0)
/* 05D8 */ lw     $t9, GOT_bitTableGet($gp)
/* 05DC */ jalr   $t9
/* 05E0 */ nop
/* 05E4 */ beqz   $v0, .L608
/* 05E8 */ lw     $gp, 0x20($sp)
.L5EC:
/* 05EC */ lw     $t9, GOT_text($gp)
/* 05F0 */ or     $a0, $s1, $zero
/* 05F4 */ addiu  $t9, $t9, %lo(fruit_knockOffBud)
/* 05F8 */ jalr   $t9
/* 05FC */ nop
/* 0600 */ b      .LB38
/* 0604 */ lw     $gp, 0x20($sp)
.L608:
/* 0608 */ lwc1   $f8, 0x10($s0)
.L60C:
/* 060C */ lwc1   $f10, 0x4C($sp)
/* 0610 */ c.lt.s $f8, $f10
/* 0614 */ nop
/* 0618 */ bc1f   .L644
/* 061C */ nop
/* 0620 */ lw     $t9, GOT_text($gp)
/* 0624 */ or     $a0, $s1, $zero
/* 0628 */ addiu  $t9, $t9, %lo(fruit_setFullSize)
/* 062C */ jalr   $t9
/* 0630 */ nop
/* 0634 */ lw     $gp, 0x20($sp)
/* 0638 */ addiu  $t9, $zero, 0x1
/* 063C */ b      .LB38
/* 0640 */ sb     $t9, 0x3A($s0)
.L644:
/* 0644 */ lw     $t9, GOT_text($gp)
/* 0648 */ or     $a0, $s1, $zero
/* 064C */ addiu  $t9, $t9, %lo(fruit_growBud)
/* 0650 */ jalr   $t9
/* 0654 */ nop
/* 0658 */ b      .LB38
/* 065C */ lw     $gp, 0x20($sp)
.L660:
/* 0660 */ lw     $t9, GOT_objGetHit($gp)
/* 0664 */ or     $a0, $s1, $zero
/* 0668 */ or     $a1, $zero, $zero
/* 066C */ or     $a2, $zero, $zero
/* 0670 */ jalr   $t9
/* 0674 */ or     $a3, $zero, $zero
/* 0678 */ bnez   $v0, .L6A8
/* 067C */ lw     $gp, 0x20($sp)
/* 0680 */ lw     $t0, 0x50($sp)
/* 0684 */ addiu  $at, $zero, -0x1
/* 0688 */ lh     $a0, 0x26($t0)
/* 068C */ beql   $a0, $at, .L6C8
/* 0690 */ lwc1   $f16, 0x14($s0)
/* 0694 */ lw     $t9, GOT_bitTableGet($gp)
/* 0698 */ jalr   $t9
/* 069C */ nop
/* 06A0 */ beqz   $v0, .L6C4
/* 06A4 */ lw     $gp, 0x20($sp)
.L6A8:
/* 06A8 */ lw     $t9, GOT_text($gp)
/* 06AC */ or     $a0, $s1, $zero
/* 06B0 */ addiu  $t9, $t9, %lo(fruit_knockOffBud)
/* 06B4 */ jalr   $t9
/* 06B8 */ nop
/* 06BC */ b      .LB38
/* 06C0 */ lw     $gp, 0x20($sp)
.L6C4:
/* 06C4 */ lwc1   $f16, 0x14($s0)
.L6C8:
/* 06C8 */ lwc1   $f18, 0x4C($sp)
/* 06CC */ c.lt.s $f16, $f18
/* 06D0 */ nop
/* 06D4 */ bc1f   .L700
/* 06D8 */ nop
/* 06DC */ lw     $t9, GOT_text($gp)
/* 06E0 */ or     $a0, $s1, $zero
/* 06E4 */ addiu  $t9, $t9, %lo(fruit_dropPetals)
/* 06E8 */ jalr   $t9
/* 06EC */ nop
/* 06F0 */ lw     $gp, 0x20($sp)
/* 06F4 */ addiu  $t1, $zero, 0x2
/* 06F8 */ b      .LB38
/* 06FC */ sb     $t1, 0x3A($s0)
.L700:
/* 0700 */ lw     $t2, GOT_gDLL_newday($gp)
/* 0704 */ addiu  $a0, $sp, 0x48
/* 0708 */ lw     $t2, 0x0($t2)
/* 070C */ lw     $t3, 0x0($t2)
/* 0710 */ lw     $t9, 0x24($t3)  # gDLL_newday[8]
/* 0714 */ jalr   $t9
/* 0718 */ nop
/* 071C */ lw     $gp, 0x20($sp)
/* 0720 */ or     $a0, $s1, $zero
/* 0724 */ beqz   $v0, .L750
/* 0728 */ lw     $v1, GOT_D_8008C958($gp)
/* 072C */ lw     $t9, GOT_objAdvanceAnim($gp)
/* 0730 */ lui    $a1, 0xBBC4
/* 0734 */ ori    $a1, $a1, 0x9BA6
/* 0738 */ or     $a0, $s1, $zero
/* 073C */ lw     $a2, 0x0($v1)
/* 0740 */ jalr   $t9
/* 0744 */ or     $a3, $zero, $zero
/* 0748 */ b      .LB38
/* 074C */ lw     $gp, 0x20($sp)
.L750:
/* 0750 */ lw     $t9, GOT_objAdvanceAnim($gp)
/* 0754 */ lui    $a1, 0x3BC4
/* 0758 */ ori    $a1, $a1, 0x9BA6
/* 075C */ lw     $a2, 0x0($v1)
/* 0760 */ jalr   $t9
/* 0764 */ or     $a3, $zero, $zero
/* 0768 */ b      .LB38
/* 076C */ lw     $gp, 0x20($sp)
.L770:
/* 0770 */ lwc1   $f4, 0x18($s0)
/* 0774 */ lwc1   $f6, 0x4C($sp)
/* 0778 */ c.lt.s $f4, $f6
/* 077C */ nop
/* 0780 */ bc1f   .L7AC
/* 0784 */ nop
/* 0788 */ lw     $t9, GOT_text($gp)
/* 078C */ or     $a0, $s1, $zero
/* 0790 */ addiu  $t9, $t9, %lo(fruit_setRipe)
/* 0794 */ jalr   $t9
/* 0798 */ nop
/* 079C */ lw     $gp, 0x20($sp)
/* 07A0 */ addiu  $t4, $zero, 0x3
/* 07A4 */ b      .L7C4
/* 07A8 */ sb     $t4, 0x3A($s0)
.L7AC:
/* 07AC */ lw     $t9, GOT_text($gp)
/* 07B0 */ or     $a0, $s1, $zero
/* 07B4 */ addiu  $t9, $t9, %lo(fruit_grow)
/* 07B8 */ jalr   $t9
/* 07BC */ nop
/* 07C0 */ lw     $gp, 0x20($sp)
.L7C4:
/* 07C4 */ lw     $t9, GOT_objGetHit($gp)
/* 07C8 */ or     $a0, $s1, $zero
/* 07CC */ or     $a1, $zero, $zero
/* 07D0 */ or     $a2, $zero, $zero
/* 07D4 */ jalr   $t9
/* 07D8 */ or     $a3, $zero, $zero
/* 07DC */ bnez   $v0, .L80C
/* 07E0 */ lw     $gp, 0x20($sp)
/* 07E4 */ lw     $t5, 0x50($sp)
/* 07E8 */ addiu  $at, $zero, -0x1
/* 07EC */ lh     $a0, 0x26($t5)
/* 07F0 */ beql   $a0, $at, .LB3C
/* 07F4 */ lw     $ra, 0x24($sp)
/* 07F8 */ lw     $t9, GOT_bitTableGet($gp)
/* 07FC */ jalr   $t9
/* 0800 */ nop
/* 0804 */ beqz   $v0, .LB38
/* 0808 */ lw     $gp, 0x20($sp)
.L80C:
/* 080C */ lw     $t9, GOT_text($gp)
/* 0810 */ or     $a0, $s1, $zero
/* 0814 */ addiu  $a1, $zero, 0x1
/* 0818 */ addiu  $t9, $t9, %lo(fruit_startFall)
/* 081C */ jalr   $t9
/* 0820 */ nop
/* 0824 */ b      .LB38
/* 0828 */ lw     $gp, 0x20($sp)
.L82C:
/* 082C */ lwc1   $f8, 0x1C($s0)
/* 0830 */ lwc1   $f10, 0x4C($sp)
/* 0834 */ or     $a0, $s1, $zero
/* 0838 */ c.lt.s $f8, $f10
/* 083C */ nop
/* 0840 */ bc1f   .L868
/* 0844 */ nop
/* 0848 */ lw     $t9, GOT_text($gp)
/* 084C */ or     $a0, $s1, $zero
/* 0850 */ or     $a1, $zero, $zero
/* 0854 */ addiu  $t9, $t9, %lo(fruit_startFall)
/* 0858 */ jalr   $t9
/* 085C */ nop
/* 0860 */ b      .LB38
/* 0864 */ lw     $gp, 0x20($sp)
.L868:
/* 0868 */ lw     $t9, GOT_objGetHit($gp)
/* 086C */ or     $a1, $zero, $zero
/* 0870 */ or     $a2, $zero, $zero
/* 0874 */ jalr   $t9
/* 0878 */ or     $a3, $zero, $zero
/* 087C */ bnez   $v0, .L8AC
/* 0880 */ lw     $gp, 0x20($sp)
/* 0884 */ lw     $t6, 0x50($sp)
/* 0888 */ addiu  $at, $zero, -0x1
/* 088C */ lh     $a0, 0x26($t6)
/* 0890 */ beql   $a0, $at, .LB3C
/* 0894 */ lw     $ra, 0x24($sp)
/* 0898 */ lw     $t9, GOT_bitTableGet($gp)
/* 089C */ jalr   $t9
/* 08A0 */ nop
/* 08A4 */ beqz   $v0, .LB38
/* 08A8 */ lw     $gp, 0x20($sp)
.L8AC:
/* 08AC */ lw     $t9, GOT_text($gp)
/* 08B0 */ or     $a0, $s1, $zero
/* 08B4 */ addiu  $a1, $zero, 0x2
/* 08B8 */ addiu  $t9, $t9, %lo(fruit_startFall)
/* 08BC */ jalr   $t9
/* 08C0 */ nop
/* 08C4 */ b      .LB38
/* 08C8 */ lw     $gp, 0x20($sp)
.L8CC:
/* 08CC */ lwc1   $f16, 0x20($s0)
/* 08D0 */ lwc1   $f18, 0x4C($sp)
/* 08D4 */ addiu  $t7, $zero, 0x6
/* 08D8 */ c.lt.s $f16, $f18
/* 08DC */ nop
/* 08E0 */ bc1fl  .L8FC
/* 08E4 */ or     $v1, $zero, $zero
/* 08E8 */ sb     $t7, 0x3A($s0)
/* 08EC */ lwc1   $f4, 0x0($v1)
/* 08F0 */ b      .LB38
/* 08F4 */ swc1   $f4, 0x8($s0)
/* 08F8 */ or     $v1, $zero, $zero
.L8FC:
/* 08FC */ lwc1   $f0, 0xC($s0)
.L900:
/* 0900 */ lwc1   $f8, 0x44($s0)
/* 0904 */ lwc1   $f18, 0x40($s0)
/* 0908 */ lwc1   $f4, 0x3C($s0)
/* 090C */ mul.s  $f10, $f8, $f0
/* 0910 */ lwc1   $f6, 0x2C($s0)
/* 0914 */ add.s  $f8, $f18, $f4
/* 0918 */ lwc1   $f4, 0x28($s0)
/* 091C */ mtc1   $zero, $f18
/* 0920 */ or     $a1, $s0, $zero
/* 0924 */ or     $a0, $s1, $zero
/* 0928 */ add.s  $f16, $f6, $f10
/* 092C */ mul.s  $f6, $f8, $f0
/* 0930 */ c.lt.s $f18, $f4
/* 0934 */ mul.s  $f10, $f6, $f0
/* 0938 */ bc1f   .L968
/* 093C */ add.s  $f2, $f16, $f10
/* 0940 */ lw     $t9, GOT_text($gp)
/* 0944 */ mfc1   $a2, $f2
/* 0948 */ or     $a0, $s1, $zero
/* 094C */ addiu  $t9, $t9, %lo(fruit_fallToWater)
/* 0950 */ jalr   $t9
/* 0954 */ sw     $v1, 0x38($sp)
/* 0958 */ lw     $gp, 0x20($sp)
/* 095C */ lw     $v1, 0x38($sp)
/* 0960 */ b      .L98C
/* 0964 */ or     $a0, $v0, $zero
.L968:
/* 0968 */ lw     $t9, GOT_text($gp)
/* 096C */ mfc1   $a2, $f2
/* 0970 */ or     $a1, $s0, $zero
/* 0974 */ addiu  $t9, $t9, %lo(fruit_fallToGround)
/* 0978 */ jalr   $t9
/* 097C */ sw     $v1, 0x38($sp)
/* 0980 */ lw     $gp, 0x20($sp)
/* 0984 */ lw     $v1, 0x38($sp)
/* 0988 */ or     $a0, $v0, $zero
.L98C:
/* 098C */ addiu  $v1, $v1, 0x1
/* 0990 */ addiu  $at, $zero, 0x64
/* 0994 */ beq    $v1, $at, .L9A4
/* 0998 */ addiu  $at, $zero, 0x66
/* 099C */ beql   $v1, $at, .L9B0
/* 09A0 */ lwc1   $f2, 0x30($s0)
.L9A4:
/* 09A4 */ beql   $a0, $zero, .L900
/* 09A8 */ lwc1   $f0, 0xC($s0)
/* 09AC */ lwc1   $f2, 0x30($s0)
.L9B0:
/* 09B0 */ mtc1   $zero, $f8
/* 09B4 */ nop
/* 09B8 */ c.eq.s $f8, $f2
/* 09BC */ nop
/* 09C0 */ bc1t   .LA40
/* 09C4 */ nop
/* 09C8 */ lwc1   $f6, 0x2C($s0)
/* 09CC */ lwc1   $f16, 0x10($s1)
/* 09D0 */ lh     $t8, 0x48($s0)
/* 09D4 */ sub.s  $f10, $f6, $f16
/* 09D8 */ mtc1   $t8, $f18
/* 09DC */ div.s  $f0, $f10, $f2
/* 09E0 */ cvt.s.w $f4, $f18
/* 09E4 */ mul.s  $f8, $f4, $f0
/* 09E8 */ trunc.w.s $f6, $f8
/* 09EC */ mfc1   $t1, $f6
/* 09F0 */ nop
/* 09F4 */ sh     $t1, 0x0($s1)
/* 09F8 */ lh     $t2, 0x4A($s0)
/* 09FC */ mtc1   $t2, $f16
/* 0A00 */ nop
/* 0A04 */ cvt.s.w $f10, $f16
/* 0A08 */ mul.s  $f18, $f10, $f0
/* 0A0C */ trunc.w.s $f4, $f18
/* 0A10 */ mfc1   $t9, $f4
/* 0A14 */ nop
/* 0A18 */ sh     $t9, 0x2($s1)
/* 0A1C */ lh     $t4, 0x4C($s0)
/* 0A20 */ mtc1   $t4, $f8
/* 0A24 */ nop
/* 0A28 */ cvt.s.w $f6, $f8
/* 0A2C */ mul.s  $f16, $f6, $f0
/* 0A30 */ trunc.w.s $f10, $f16
/* 0A34 */ mfc1   $t6, $f10
/* 0A38 */ nop
/* 0A3C */ sh     $t6, 0x4($s1)
.LA40:
/* 0A40 */ lw     $t9, GOT_objFindTexture($gp)
/* 0A44 */ or     $a0, $s1, $zero
/* 0A48 */ or     $a1, $zero, $zero
/* 0A4C */ jalr   $t9
/* 0A50 */ or     $a2, $zero, $zero
/* 0A54 */ lui    $at, 0x4280
/* 0A58 */ mtc1   $at, $f18
/* 0A5C */ lwc1   $f4, 0x4C($sp)
/* 0A60 */ lw     $gp, 0x20($sp)
/* 0A64 */ or     $a0, $s1, $zero
/* 0A68 */ mul.s  $f8, $f18, $f4
/* 0A6C */ lw     $t9, GOT_text($gp)
/* 0A70 */ addiu  $t9, $t9, %lo(fruit_checkPickUp)
/* 0A74 */ trunc.w.s $f6, $f8
/* 0A78 */ mfc1   $t8, $f6
/* 0A7C */ jalr   $t9
/* 0A80 */ sw     $t8, 0x0($v0)
/* 0A84 */ lw     $gp, 0x20($sp)
/* 0A88 */ b      .LB3C
/* 0A8C */ lw     $ra, 0x24($sp)
.LA90:
/* 0A90 */ lui    $at, 0x4334
/* 0A94 */ mtc1   $at, $f16
/* 0A98 */ nop
/* 0A9C */ c.lt.s $f16, $f0
/* 0AA0 */ nop
/* 0AA4 */ bc1fl  .LB3C
/* 0AA8 */ lw     $ra, 0x24($sp)
/* 0AAC */ lw     $t9, GOT_text($gp)
/* 0AB0 */ or     $a0, $s1, $zero
/* 0AB4 */ addiu  $t9, $t9, %lo(fruit_remove)
/* 0AB8 */ jalr   $t9
/* 0ABC */ nop
/* 0AC0 */ b      .LB38
/* 0AC4 */ lw     $gp, 0x20($sp)
.LAC8:
/* 0AC8 */ lui    $at, 0x4270
/* 0ACC */ mtc1   $at, $f2
/* 0AD0 */ lui    $at, 0x437F
/* 0AD4 */ c.lt.s $f2, $f0
/* 0AD8 */ nop
/* 0ADC */ bc1fl  .LB04
/* 0AE0 */ mtc1   $at, $f10
/* 0AE4 */ lw     $t9, GOT_text($gp)
/* 0AE8 */ or     $a0, $s1, $zero
/* 0AEC */ addiu  $t9, $t9, %lo(fruit_remove)
/* 0AF0 */ jalr   $t9
/* 0AF4 */ nop
/* 0AF8 */ b      .LB38
/* 0AFC */ lw     $gp, 0x20($sp)
/* 0B00 */ mtc1   $at, $f10
.LB04:
/* 0B04 */ lw     $t9, GOT_text($gp)
/* 0B08 */ addiu  $t2, $zero, 0xFF
/* 0B0C */ mul.s  $f18, $f0, $f10
/* 0B10 */ addiu  $t9, $t9, %lo(fruit_checkPickUp)
/* 0B14 */ or     $a0, $s1, $zero
/* 0B18 */ div.s  $f4, $f18, $f2
/* 0B1C */ trunc.w.s $f8, $f4
/* 0B20 */ mfc1   $t1, $f8
/* 0B24 */ nop
/* 0B28 */ subu   $t3, $t2, $t1
/* 0B2C */ jalr   $t9
/* 0B30 */ sb     $t3, 0x36($s1)
/* 0B34 */ lw     $gp, 0x20($sp)
.LB38:
/* 0B38 */ lw     $ra, 0x24($sp)
.LB3C:
/* 0B3C */ lw     $s0, 0x18($sp)
/* 0B40 */ lw     $s1, 0x1C($sp)
/* 0B44 */ jr     $ra
/* 0B48 */ addiu  $sp, $sp, 0x58

# falls until the water, splashes, then bobs up and down
glabel fruit_fallToWater
/* 0B4C */ lui    $gp, 0x0
/* 0B50 */ ori    $gp, $gp, 0x0
/* 0B54 */ nop
/* 0B58 */ addiu  $sp, $sp, -0x20
/* 0B5C */ mtc1   $a2, $f12
/* 0B60 */ mtc1   $zero, $f18
/* 0B64 */ sw     $ra, 0x1C($sp)
/* 0B68 */ sw     $gp, 0x18($sp)
/* 0B6C */ lwc1   $f4, 0x3C($a1)
/* 0B70 */ c.eq.s $f18, $f4
/* 0B74 */ nop
/* 0B78 */ bc1fl  .LC2C
/* 0B7C */ lwc1   $f8, 0x2C($a1)
/* 0B80 */ lwc1   $f8, 0x2C($a1)
/* 0B84 */ lwc1   $f6, 0x30($a1)
/* 0B88 */ addiu  $v0, $zero, 0x1
/* 0B8C */ sub.s  $f10, $f8, $f12
/* 0B90 */ sub.s  $f0, $f6, $f10
/* 0B94 */ c.le.s $f0, $f18
/* 0B98 */ nop
/* 0B9C */ bc1f   .LC20
/* 0BA0 */ nop
/* 0BA4 */ lw     $t9, GOT_text($gp)
/* 0BA8 */ sw     $a0, 0x20($sp)
/* 0BAC */ sw     $a1, 0x24($sp)
/* 0BB0 */ addiu  $t9, $t9, %lo(fruit_landFirst)
/* 0BB4 */ jalr   $t9
/* 0BB8 */ nop
/* 0BBC */ lw     $a1, 0x24($sp)
/* 0BC0 */ lw     $gp, 0x18($sp)
/* 0BC4 */ lw     $a0, 0x20($sp)
/* 0BC8 */ lwc1   $f2, 0x40($a1)
/* 0BCC */ lwc1   $f4, 0x44($a1)
/* 0BD0 */ lwc1   $f10, 0x28($a1)
/* 0BD4 */ add.s  $f8, $f2, $f2
/* 0BD8 */ lw     $t6, GOT_gDLL_waterfx($gp)
/* 0BDC */ swc1   $f10, 0x3C($a1)
/* 0BE0 */ mtc1   $zero, $f18
/* 0BE4 */ mul.s  $f6, $f8, $f0
/* 0BE8 */ lwc1   $f14, 0x34($a1)
/* 0BEC */ mfc1   $a3, $f18
/* 0BF0 */ add.s  $f16, $f4, $f6
/* 0BF4 */ swc1   $f16, 0x44($a1)
/* 0BF8 */ lw     $t6, 0x0($t6)
/* 0BFC */ lw     $a2, 0x14($a0)
/* 0C00 */ lwc1   $f12, 0xC($a0)
/* 0C04 */ lw     $t7, 0x0($t6)
/* 0C08 */ lw     $t9, 0x10($t7)  # gDLL_waterfx[3]
/* 0C0C */ jalr   $t9
/* 0C10 */ nop
/* 0C14 */ lw     $gp, 0x18($sp)
/* 0C18 */ b      .LC84
/* 0C1C */ or     $v0, $zero, $zero
.LC20:
/* 0C20 */ b      .LC84
/* 0C24 */ swc1   $f12, 0x10($a0)
/* 0C28 */ lwc1   $f8, 0x2C($a1)
.LC2C:
/* 0C2C */ addiu  $v0, $zero, 0x1
/* 0C30 */ sub.s  $f0, $f12, $f8
/* 0C34 */ c.le.s $f18, $f0
/* 0C38 */ nop
/* 0C3C */ bc1fl  .LC84
/* 0C40 */ swc1   $f12, 0x10($a0)
/* 0C44 */ lw     $t9, GOT_text($gp)
/* 0C48 */ sw     $a1, 0x24($sp)
/* 0C4C */ addiu  $t9, $t9, %lo(fruit_landAgain)
/* 0C50 */ jalr   $t9
/* 0C54 */ nop
/* 0C58 */ lw     $gp, 0x18($sp)
/* 0C5C */ lw     $a1, 0x24($sp)
/* 0C60 */ or     $v0, $zero, $zero
/* 0C64 */ lw     $at, GOT_ro($gp)
/* 0C68 */ lwc1   $f4, %lo(ro_A8)($at)
/* 0C6C */ lw     $at, GOT_ro($gp)
/* 0C70 */ swc1   $f4, 0x3C($a1)
/* 0C74 */ lwc1   $f6, %lo(ro_AC)($at)
/* 0C78 */ b      .LC84
/* 0C7C */ swc1   $f6, 0x44($a1)
/* 0C80 */ swc1   $f12, 0x10($a0)
.LC84:
/* 0C84 */ lw     $ra, 0x1C($sp)
/* 0C88 */ addiu  $sp, $sp, 0x20
/* 0C8C */ jr     $ra
/* 0C90 */ nop

# falls to the ground, bounces with two thirds of the speed, comes to rest
glabel fruit_fallToGround
/* 0C94 */ lui    $gp, 0x0
/* 0C98 */ ori    $gp, $gp, 0x0
/* 0C9C */ nop
/* 0CA0 */ addiu  $sp, $sp, -0x20
/* 0CA4 */ mtc1   $a2, $f14
/* 0CA8 */ mtc1   $zero, $f2
/* 0CAC */ sw     $ra, 0x1C($sp)
/* 0CB0 */ sw     $gp, 0x18($sp)
/* 0CB4 */ lwc1   $f4, 0x40($a1)
/* 0CB8 */ addiu  $v0, $zero, 0x1
/* 0CBC */ c.eq.s $f2, $f4
/* 0CC0 */ nop
/* 0CC4 */ bc1t   .LDA0
/* 0CC8 */ nop
/* 0CCC */ lwc1   $f12, 0x2C($a1)
/* 0CD0 */ lwc1   $f6, 0x30($a1)
/* 0CD4 */ addiu  $v0, $zero, 0x1
/* 0CD8 */ sub.s  $f8, $f12, $f14
/* 0CDC */ sub.s  $f0, $f6, $f8
/* 0CE0 */ c.lt.s $f0, $f2
/* 0CE4 */ nop
/* 0CE8 */ bc1f   .LD98
/* 0CEC */ nop
/* 0CF0 */ lwc1   $f0, 0x44($a1)
/* 0CF4 */ c.eq.s $f2, $f0
/* 0CF8 */ nop
/* 0CFC */ bc1f   .LD34
/* 0D00 */ nop
/* 0D04 */ lw     $t9, GOT_text($gp)
/* 0D08 */ sw     $a1, 0x24($sp)
/* 0D0C */ addiu  $t9, $t9, %lo(fruit_landFirst)
/* 0D10 */ jalr   $t9
/* 0D14 */ nop
/* 0D18 */ lw     $a1, 0x24($sp)
/* 0D1C */ lw     $gp, 0x18($sp)
/* 0D20 */ addiu  $v0, $zero, 0x1
/* 0D24 */ lwc1   $f10, 0x28($a1)
/* 0D28 */ neg.s  $f16, $f10
/* 0D2C */ b      .LDA0
/* 0D30 */ swc1   $f16, 0x44($a1)
.LD34:
/* 0D34 */ lw     $at, GOT_ro($gp)
/* 0D38 */ addiu  $v0, $zero, 0x1
/* 0D3C */ lwc1   $f18, %lo(ro_B0)($at)
/* 0D40 */ c.lt.s $f0, $f18
/* 0D44 */ nop
/* 0D48 */ bc1f   .LD60
/* 0D4C */ nop
/* 0D50 */ swc1   $f12, 0x10($a0)
/* 0D54 */ swc1   $f2, 0x40($a1)
/* 0D58 */ b      .LDA0
/* 0D5C */ swc1   $f2, 0x44($a1)
.LD60:
/* 0D60 */ lw     $t9, GOT_text($gp)
/* 0D64 */ sw     $a1, 0x24($sp)
/* 0D68 */ addiu  $t9, $t9, %lo(fruit_landAgain)
/* 0D6C */ jalr   $t9
/* 0D70 */ nop
/* 0D74 */ lw     $gp, 0x18($sp)
/* 0D78 */ lw     $a1, 0x24($sp)
/* 0D7C */ or     $v0, $zero, $zero
/* 0D80 */ lw     $at, GOT_ro($gp)
/* 0D84 */ lwc1   $f4, 0x44($a1)
/* 0D88 */ lwc1   $f6, %lo(ro_B4)($at)
/* 0D8C */ mul.s  $f8, $f4, $f6
/* 0D90 */ b      .LDA0
/* 0D94 */ swc1   $f8, 0x44($a1)
.LD98:
/* 0D98 */ b      .LDA0
/* 0D9C */ swc1   $f14, 0x10($a0)
.LDA0:
/* 0DA0 */ lw     $ra, 0x1C($sp)
/* 0DA4 */ addiu  $sp, $sp, 0x20
/* 0DA8 */ jr     $ra
/* 0DAC */ nop

# first contact: new start height and angles for the next arc
glabel fruit_landFirst
/* 0DB0 */ lui    $gp, 0x0
/* 0DB4 */ ori    $gp, $gp, 0x0
/* 0DB8 */ nop
/* 0DBC */ addiu  $sp, $sp, -0x20
/* 0DC0 */ sw     $ra, 0x1C($sp)
/* 0DC4 */ sw     $gp, 0x18($sp)
/* 0DC8 */ lw     $t9, GOT_text($gp)
/* 0DCC */ lwc1   $f12, 0x30($a1)
/* 0DD0 */ lwc1   $f14, 0x44($a1)
/* 0DD4 */ lw     $a2, 0x40($a1)
/* 0DD8 */ addiu  $t9, $t9, %lo(fruit_solveFallTime)
/* 0DDC */ sw     $a1, 0x24($sp)
/* 0DE0 */ jalr   $t9
/* 0DE4 */ sw     $a0, 0x20($sp)
/* 0DE8 */ lw     $a1, 0x24($sp)
/* 0DEC */ lw     $a0, 0x20($sp)
/* 0DF0 */ lw     $gp, 0x18($sp)
/* 0DF4 */ lwc1   $f8, 0x2C($a1)
/* 0DF8 */ lwc1   $f10, 0x30($a1)
/* 0DFC */ lwc1   $f4, 0xC($a1)
/* 0E00 */ mtc1   $zero, $f18
/* 0E04 */ sub.s  $f16, $f8, $f10
/* 0E08 */ swc1   $f18, 0x30($a1)
/* 0E0C */ sub.s  $f6, $f4, $f0
/* 0E10 */ swc1   $f16, 0x2C($a1)
/* 0E14 */ lwc1   $f4, 0x2C($a1)
/* 0E18 */ swc1   $f6, 0xC($a1)
/* 0E1C */ swc1   $f4, 0x10($a0)
/* 0E20 */ lh     $t6, 0x48($a1)
/* 0E24 */ sh     $t6, 0x0($a0)
/* 0E28 */ lh     $t7, 0x4A($a1)
/* 0E2C */ sh     $t7, 0x2($a0)
/* 0E30 */ lh     $t8, 0x4C($a1)
/* 0E34 */ sh     $t8, 0x4($a0)
/* 0E38 */ lw     $ra, 0x1C($sp)
/* 0E3C */ jr     $ra
/* 0E40 */ addiu  $sp, $sp, 0x20

# later contact: new start of the arc
glabel fruit_landAgain
/* 0E44 */ lui    $gp, 0x0
/* 0E48 */ ori    $gp, $gp, 0x0
/* 0E4C */ nop
/* 0E50 */ addiu  $sp, $sp, -0x20
/* 0E54 */ sw     $ra, 0x1C($sp)
/* 0E58 */ sw     $gp, 0x18($sp)
/* 0E5C */ sw     $a0, 0x20($sp)
/* 0E60 */ lwc1   $f4, 0x40($a1)
/* 0E64 */ lwc1   $f6, 0x3C($a1)
/* 0E68 */ lw     $t9, GOT_text($gp)
/* 0E6C */ lwc1   $f12, 0x30($a1)
/* 0E70 */ add.s  $f8, $f4, $f6
/* 0E74 */ lwc1   $f14, 0x44($a1)
/* 0E78 */ addiu  $t9, $t9, %lo(fruit_solveFallTime)
/* 0E7C */ sw     $a1, 0x24($sp)
/* 0E80 */ mfc1   $a2, $f8
/* 0E84 */ jalr   $t9
/* 0E88 */ nop
/* 0E8C */ lw     $a1, 0x24($sp)
/* 0E90 */ lw     $gp, 0x18($sp)
/* 0E94 */ lwc1   $f10, 0xC($a1)
/* 0E98 */ lwc1   $f18, 0x2C($a1)
/* 0E9C */ sub.s  $f16, $f10, $f0
/* 0EA0 */ swc1   $f16, 0xC($a1)
/* 0EA4 */ lw     $t6, 0x20($sp)
/* 0EA8 */ swc1   $f18, 0x10($t6)
/* 0EAC */ lw     $ra, 0x1C($sp)
/* 0EB0 */ jr     $ra
/* 0EB4 */ addiu  $sp, $sp, 0x20

# root of the quadratic: time at which a drop is reached
glabel fruit_solveFallTime
/* 0EB8 */ lui    $gp, 0x0
/* 0EBC */ ori    $gp, $gp, 0x0
/* 0EC0 */ nop
/* 0EC4 */ addiu  $sp, $sp, -0x20
/* 0EC8 */ sw     $ra, 0x1C($sp)
/* 0ECC */ sw     $gp, 0x18($sp)
/* 0ED0 */ swc1   $f12, 0x20($sp)
/* 0ED4 */ sw     $a2, 0x28($sp)
/* 0ED8 */ lui    $at, 0x4080
/* 0EDC */ mtc1   $at, $f4
/* 0EE0 */ lwc1   $f6, 0x28($sp)
/* 0EE4 */ lwc1   $f10, 0x20($sp)
/* 0EE8 */ lw     $t9, GOT_sqrtf($gp)
/* 0EEC */ mul.s  $f8, $f4, $f6
/* 0EF0 */ swc1   $f14, 0x24($sp)
/* 0EF4 */ mul.s  $f4, $f8, $f10
/* 0EF8 */ nop
/* 0EFC */ mul.s  $f6, $f14, $f14
/* 0F00 */ jalr   $t9
/* 0F04 */ sub.s  $f12, $f6, $f4
/* 0F08 */ lw     $gp, 0x18($sp)
/* 0F0C */ lwc1   $f2, 0x28($sp)
/* 0F10 */ lwc1   $f14, 0x24($sp)
/* 0F14 */ lw     $at, GOT_ro($gp)
/* 0F18 */ add.s  $f12, $f2, $f2
/* 0F1C */ lw     $ra, 0x1C($sp)
/* 0F20 */ lwc1   $f8, %lo(ro_B8)($at)
/* 0F24 */ lui    $at, 0x3F80
/* 0F28 */ c.le.s $f12, $f8
/* 0F2C */ nop
/* 0F30 */ bc1fl  .LF48
/* 0F34 */ neg.s  $f2, $f14
/* 0F38 */ mtc1   $at, $f0
/* 0F3C */ b      .LF78
/* 0F40 */ nop
/* 0F44 */ neg.s  $f2, $f14
.LF48:
/* 0F48 */ mtc1   $zero, $f4
/* 0F4C */ sub.s  $f10, $f2, $f0
/* 0F50 */ add.s  $f6, $f2, $f0
/* 0F54 */ div.s  $f16, $f10, $f12
/* 0F58 */ div.s  $f18, $f6, $f12
/* 0F5C */ c.lt.s $f4, $f16
/* 0F60 */ nop
/* 0F64 */ bc1fl  .LF78
/* 0F68 */ mov.s  $f0, $f18
/* 0F6C */ b      .LF78
/* 0F70 */ mov.s  $f0, $f16
/* 0F74 */ mov.s  $f0, $f18
.LF78:
/* 0F78 */ jr     $ra
/* 0F7C */ addiu  $sp, $sp, 0x20

# export 2
glabel fruit_update
/* 0F80 */ sw     $a0, 0x0($sp)
/* 0F84 */ jr     $ra
/* 0F88 */ nop

# export 3
glabel fruit_print
/* 0F8C */ lui    $gp, 0x0
/* 0F90 */ ori    $gp, $gp, 0x0
/* 0F94 */ nop
/* 0F98 */ addiu  $sp, $sp, -0x28
/* 0F9C */ sw     $ra, 0x24($sp)
/* 0FA0 */ sw     $gp, 0x20($sp)
/* 0FA4 */ lw     $v0, 0xB8($a0)
/* 0FA8 */ lw     $v1, 0x4C($a0)
/* 0FAC */ lb     $t8, 0x3F($sp)
/* 0FB0 */ lbu    $t6, 0x56($v0)
/* 0FB4 */ andi   $t7, $t6, 0x2
/* 0FB8 */ bnel   $t7, $zero, .L1018
/* 0FBC */ lw     $ra, 0x24($sp)
/* 0FC0 */ bnel   $t8, $zero, .LFEC
/* 0FC4 */ lh     $t3, 0x6($a0)
/* 0FC8 */ lbu    $t9, 0x28($v1)
/* 0FCC */ andi   $t0, $t9, 0x1
/* 0FD0 */ bnel   $t0, $zero, .LFEC
/* 0FD4 */ lh     $t3, 0x6($a0)
/* 0FD8 */ lh     $t1, 0x6($a0)
/* 0FDC */ ori    $t2, $t1, 0x1000
/* 0FE0 */ b      .LFF4
/* 0FE4 */ sh     $t2, 0x6($a0)
/* 0FE8 */ lh     $t3, 0x6($a0)
.LFEC:
/* 0FEC */ andi   $t4, $t3, 0xEFFF
/* 0FF0 */ sh     $t4, 0x6($a0)
.LFF4:
/* 0FF4 */ lw     $t9, GOT_objDrawModel($gp)
/* 0FF8 */ lw     $t5, 0x38($sp)
/* 0FFC */ lui    $at, 0x3F80
/* 1000 */ mtc1   $at, $f18
/* 1004 */ sw     $t5, 0x10($sp)
/* 1008 */ jalr   $t9
/* 100C */ swc1   $f18, 0x14($sp)
/* 1010 */ lw     $gp, 0x20($sp)
/* 1014 */ lw     $ra, 0x24($sp)
.L1018:
/* 1018 */ addiu  $sp, $sp, 0x28
/* 101C */ jr     $ra
/* 1020 */ nop

# export 4
glabel fruit_free
/* 1024 */ lui    $gp, 0x0
/* 1028 */ ori    $gp, $gp, 0x0
/* 102C */ nop
/* 1030 */ addiu  $sp, $sp, -0x20
/* 1034 */ sw     $a1, 0x24($sp)
/* 1038 */ or     $a1, $a0, $zero
/* 103C */ sw     $ra, 0x1C($sp)
/* 1040 */ sw     $gp, 0x18($sp)
/* 1044 */ sw     $a0, 0x20($sp)
/* 1048 */ lw     $v0, 0xB8($a1)
/* 104C */ lw     $a2, 0x0($v0)
/* 1050 */ beqz   $a2, .L107C
/* 1054 */ nop
/* 1058 */ sw     $a1, 0x20($sp)
/* 105C */ lw     $t6, 0x68($a2)
/* 1060 */ or     $a0, $a2, $zero
/* 1064 */ lw     $t7, 0x0($t6)
/* 1068 */ lw     $t9, 0x20($t7)
/* 106C */ jalr   $t9
/* 1070 */ nop
/* 1074 */ lw     $gp, 0x18($sp)
/* 1078 */ lw     $a1, 0x20($sp)
.L107C:
/* 107C */ lw     $t8, GOT_gDLL_expgfx($gp)
/* 1080 */ or     $a0, $a1, $zero
/* 1084 */ lw     $t8, 0x0($t8)
/* 1088 */ lw     $t0, 0x0($t8)
/* 108C */ lw     $t9, 0x14($t0)  # gDLL_expgfx[4]
/* 1090 */ jalr   $t9
/* 1094 */ nop
/* 1098 */ lw     $gp, 0x18($sp)
/* 109C */ lw     $ra, 0x1C($sp)
/* 10A0 */ addiu  $sp, $sp, 0x20
/* 10A4 */ jr     $ra
/* 10A8 */ nop

# export 5
glabel fruit_getModelFlags
/* 10AC */ sw     $a0, 0x0($sp)
/* 10B0 */ addiu  $v0, $zero, 0x2
/* 10B4 */ jr     $ra
/* 10B8 */ nop

# export 6
glabel fruit_getStateSize
/* 10BC */ sw     $a0, 0x0($sp)
/* 10C0 */ sw     $a1, 0x4($sp)
/* 10C4 */ addiu  $v0, $zero, 0x58
/* 10C8 */ jr     $ra
/* 10CC */ nop

# forgets the tree it hangs on
# export 7
glabel fruit_clearTree
/* 10D0 */ lw     $v0, 0xB8($a0)
/* 10D4 */ sw     $zero, 0x0($v0)
/* 10D8 */ jr     $ra
/* 10DC */ nop

# returns the state 0 to 6
# export 9
glabel fruit_getState
/* 10E0 */ lw     $v1, 0xB8($a0)
/* 10E4 */ lbu    $v0, 0x3A($v1)
/* 10E8 */ jr     $ra
/* 10EC */ nop

# player within 15 (30 with height): collects it, the first time with a message
glabel fruit_checkPickUp
/* 10F0 */ lui    $gp, 0x0
/* 10F4 */ ori    $gp, $gp, 0x0
/* 10F8 */ nop
/* 10FC */ addiu  $sp, $sp, -0x30
/* 1100 */ sw     $ra, 0x1C($sp)
/* 1104 */ sw     $gp, 0x18($sp)
/* 1108 */ sw     $a0, 0x30($sp)
/* 110C */ lw     $t6, 0x30($sp)
/* 1110 */ lw     $t9, GOT_objGetPlayer($gp)
/* 1114 */ lw     $t7, 0xB8($t6)
/* 1118 */ jalr   $t9
/* 111C */ sw     $t7, 0x2C($sp)
/* 1120 */ lw     $gp, 0x18($sp)
/* 1124 */ lw     $a1, 0x30($sp)
/* 1128 */ sw     $v0, 0x28($sp)
/* 112C */ lw     $t9, GOT_vec3fDistanceXZ($gp)
/* 1130 */ addiu  $a1, $a1, 0x18
/* 1134 */ sw     $a1, 0x20($sp)
/* 1138 */ jalr   $t9
/* 113C */ addiu  $a0, $v0, 0x18
/* 1140 */ lui    $at, 0x4170
/* 1144 */ mtc1   $at, $f4
/* 1148 */ lw     $gp, 0x18($sp)
/* 114C */ lw     $a1, 0x20($sp)
/* 1150 */ c.lt.s $f0, $f4
/* 1154 */ nop
/* 1158 */ bc1fl  .L1238
/* 115C */ lw     $ra, 0x1C($sp)
/* 1160 */ lw     $t9, GOT_vec3fDistance($gp)
/* 1164 */ lw     $a0, 0x28($sp)
/* 1168 */ jalr   $t9
/* 116C */ addiu  $a0, $a0, 0x18
/* 1170 */ lui    $at, 0x41F0
/* 1174 */ mtc1   $at, $f6
/* 1178 */ lw     $gp, 0x18($sp)
/* 117C */ c.lt.s $f0, $f6
/* 1180 */ nop
/* 1184 */ bc1fl  .L1238
/* 1188 */ lw     $ra, 0x1C($sp)
/* 118C */ lw     $t9, GOT_bitTableGet($gp)
/* 1190 */ addiu  $a0, $zero, 0x90F
/* 1194 */ jalr   $t9
/* 1198 */ nop
/* 119C */ bnez   $v0, .L1218
/* 11A0 */ lw     $gp, 0x18($sp)
/* 11A4 */ lw     $t8, GOT_gDLL_animseq($gp)
/* 11A8 */ addiu  $a0, $zero, 0x444
/* 11AC */ or     $a1, $zero, $zero
/* 11B0 */ lw     $t8, 0x0($t8)
/* 11B4 */ or     $a2, $zero, $zero
/* 11B8 */ lw     $t9, 0x0($t8)
/* 11BC */ lw     $t9, 0x7C($t9)  # gDLL_animseq[30]
/* 11C0 */ jalr   $t9
/* 11C4 */ nop
/* 11C8 */ lw     $gp, 0x18($sp)
/* 11CC */ lui    $a1, 0x7
/* 11D0 */ ori    $a1, $a1, 0xA
/* 11D4 */ lw     $t9, GOT_objSendMessage($gp)
/* 11D8 */ lw     $a0, 0x28($sp)
/* 11DC */ lw     $a2, 0x30($sp)
/* 11E0 */ jalr   $t9
/* 11E4 */ or     $a3, $zero, $zero
/* 11E8 */ lw     $gp, 0x18($sp)
/* 11EC */ addiu  $a0, $zero, 0x90F
/* 11F0 */ addiu  $a1, $zero, 0x1
/* 11F4 */ lw     $t9, GOT_bitTableSet($gp)
/* 11F8 */ jalr   $t9
/* 11FC */ nop
/* 1200 */ lw     $v0, 0x2C($sp)
/* 1204 */ lw     $gp, 0x18($sp)
/* 1208 */ lbu    $t0, 0x56($v0)
/* 120C */ ori    $t1, $t0, 0x4
/* 1210 */ b      .L1234
/* 1214 */ sb     $t1, 0x56($v0)
.L1218:
/* 1218 */ lw     $t9, GOT_text($gp)
/* 121C */ lw     $a0, 0x30($sp)
/* 1220 */ lw     $a1, 0x28($sp)
/* 1224 */ addiu  $t9, $t9, %lo(fruit_collect)
/* 1228 */ jalr   $t9
/* 122C */ lw     $a2, 0x2C($sp)
/* 1230 */ lw     $gp, 0x18($sp)
.L1234:
/* 1234 */ lw     $ra, 0x1C($sp)
.L1238:
/* 1238 */ addiu  $sp, $sp, 0x30
/* 123C */ jr     $ra
/* 1240 */ nop

# gives the food kind to the player's food bag and removes the fruit
glabel fruit_collect
/* 1244 */ lui    $gp, 0x0
/* 1248 */ ori    $gp, $gp, 0x0
/* 124C */ nop
/* 1250 */ addiu  $sp, $sp, -0x20
/* 1254 */ sw     $ra, 0x1C($sp)
/* 1258 */ sw     $gp, 0x18($sp)
/* 125C */ sw     $a0, 0x20($sp)
/* 1260 */ sw     $a2, 0x28($sp)
/* 1264 */ or     $a3, $a1, $zero
/* 1268 */ lw     $t6, 0x68($a3)
/* 126C */ or     $a0, $a3, $zero
/* 1270 */ addiu  $a1, $zero, 0xF
/* 1274 */ lw     $t7, 0x0($t6)
/* 1278 */ lw     $t9, 0x10C($t7)
/* 127C */ jalr   $t9
/* 1280 */ nop
/* 1284 */ lw     $t0, 0x68($v0)
/* 1288 */ lw     $t8, 0x28($sp)
/* 128C */ lw     $gp, 0x18($sp)
/* 1290 */ lw     $t1, 0x0($t0)
/* 1294 */ or     $a0, $v0, $zero
/* 1298 */ lhu    $a1, 0x38($t8)
/* 129C */ lw     $t9, 0x30($t1)
/* 12A0 */ jalr   $t9
/* 12A4 */ nop
/* 12A8 */ lw     $gp, 0x18($sp)
/* 12AC */ lw     $a0, 0x20($sp)
/* 12B0 */ lw     $t9, GOT_text($gp)
/* 12B4 */ addiu  $t9, $t9, %lo(fruit_remove)
/* 12B8 */ jalr   $t9
/* 12BC */ nop
/* 12C0 */ lw     $gp, 0x18($sp)
/* 12C4 */ lw     $ra, 0x1C($sp)
/* 12C8 */ addiu  $sp, $sp, 0x20
/* 12CC */ jr     $ra
/* 12D0 */ nop

# state 4: food kind by ripeness, leaves the tree, finds the ground, rustling sound
glabel fruit_startFall
/* 12D4 */ lui    $gp, 0x0
/* 12D8 */ ori    $gp, $gp, 0x0
/* 12DC */ nop
/* 12E0 */ addiu  $sp, $sp, -0x40
/* 12E4 */ sw     $s1, 0x2C($sp)
/* 12E8 */ or     $s1, $a0, $zero
/* 12EC */ sw     $ra, 0x34($sp)
/* 12F0 */ sw     $gp, 0x30($sp)
/* 12F4 */ sw     $s0, 0x28($sp)
/* 12F8 */ lw     $t9, GOT_text($gp)
/* 12FC */ lw     $t6, 0x4C($s1)
/* 1300 */ lw     $s0, 0xB8($s1)
/* 1304 */ addiu  $t9, $t9, %lo(fruit_getFoodKind)
/* 1308 */ or     $a0, $s1, $zero
/* 130C */ jalr   $t9
/* 1310 */ sw     $t6, 0x38($sp)
/* 1314 */ lw     $gp, 0x30($sp)
/* 1318 */ addiu  $t7, $zero, 0x4
/* 131C */ sh     $v0, 0x38($s0)
/* 1320 */ lw     $v1, GOT_D_8008C958($gp)
/* 1324 */ sb     $t7, 0x3A($s0)
/* 1328 */ lw     $a0, 0x0($s0)
/* 132C */ lwc1   $f4, 0x0($v1)
/* 1330 */ swc1   $f4, 0x8($s0)
/* 1334 */ lwc1   $f6, 0x0($v1)
/* 1338 */ beqz   $a0, .L135C
/* 133C */ swc1   $f6, 0xC($s0)
/* 1340 */ lw     $t8, 0x68($a0)
/* 1344 */ or     $a1, $s1, $zero
/* 1348 */ lw     $t9, 0x0($t8)
/* 134C */ lw     $t9, 0x20($t9)
/* 1350 */ jalr   $t9
/* 1354 */ nop
/* 1358 */ lw     $gp, 0x30($sp)
.L135C:
/* 135C */ sw     $zero, 0x0($s0)
/* 1360 */ lw     $t9, GOT_mathRnd($gp)
/* 1364 */ addiu  $a0, $zero, -0x8000
/* 1368 */ addiu  $a1, $zero, 0x7FFF
/* 136C */ jalr   $t9
/* 1370 */ nop
/* 1374 */ lw     $gp, 0x30($sp)
/* 1378 */ sh     $v0, 0x48($s0)
/* 137C */ addiu  $a0, $zero, -0x8000
/* 1380 */ lw     $t9, GOT_mathRnd($gp)
/* 1384 */ addiu  $a1, $zero, 0x7FFF
/* 1388 */ jalr   $t9
/* 138C */ nop
/* 1390 */ lw     $gp, 0x30($sp)
/* 1394 */ addiu  $t0, $zero, 0x2000
/* 1398 */ sh     $v0, 0x4A($s0)
/* 139C */ sh     $t0, 0x4C($s0)
/* 13A0 */ lw     $t1, 0x38($sp)
/* 13A4 */ or     $a0, $s1, $zero
/* 13A8 */ addiu  $t4, $s0, 0x30
/* 13AC */ lbu    $t2, 0x28($t1)
/* 13B0 */ lui    $at, 0x40C0
/* 13B4 */ andi   $t3, $t2, 0x1
/* 13B8 */ beql   $t3, $zero, .L140C
/* 13BC */ lwc1   $f0, 0x24($s0)
/* 13C0 */ lw     $t9, GOT_hitTrackHeightBelow($gp)
/* 13C4 */ lw     $a1, 0xC($s1)
/* 13C8 */ lw     $a2, 0x10($s1)
/* 13CC */ lw     $a3, 0x14($s1)
/* 13D0 */ sw     $zero, 0x14($sp)
/* 13D4 */ jalr   $t9
/* 13D8 */ sw     $t4, 0x10($sp)
/* 13DC */ bnez   $v0, .L1400
/* 13E0 */ lw     $gp, 0x30($sp)
/* 13E4 */ lw     $t9, GOT_text($gp)
/* 13E8 */ or     $a0, $s1, $zero
/* 13EC */ addiu  $t9, $t9, %lo(fruit_remove)
/* 13F0 */ jalr   $t9
/* 13F4 */ nop
/* 13F8 */ b      .L1508
/* 13FC */ lw     $gp, 0x30($sp)
.L1400:
/* 1400 */ b      .L1420
/* 1404 */ lwc1   $f0, 0x24($s0)
/* 1408 */ lwc1   $f0, 0x24($s0)
.L140C:
/* 140C */ mtc1   $at, $f10
/* 1410 */ lwc1   $f8, 0x30($s0)
/* 1414 */ mul.s  $f16, $f10, $f0
/* 1418 */ sub.s  $f18, $f8, $f16
/* 141C */ swc1   $f18, 0x30($s0)
.L1420:
/* 1420 */ mtc1   $zero, $f2
/* 1424 */ lwc1   $f4, 0x28($s0)
/* 1428 */ lui    $at, 0x4040
/* 142C */ c.lt.s $f4, $f2
/* 1430 */ nop
/* 1434 */ bc1fl  .L145C
/* 1438 */ mtc1   $at, $f18
/* 143C */ lui    $at, 0x4040
/* 1440 */ mtc1   $at, $f10
/* 1444 */ lwc1   $f6, 0x30($s0)
/* 1448 */ mul.s  $f8, $f10, $f0
/* 144C */ sub.s  $f16, $f6, $f8
/* 1450 */ b      .L1478
/* 1454 */ swc1   $f16, 0x30($s0)
/* 1458 */ mtc1   $at, $f18
.L145C:
/* 145C */ lui    $at, 0x3F00
/* 1460 */ mtc1   $at, $f10
/* 1464 */ mul.s  $f4, $f18, $f0
/* 1468 */ lwc1   $f8, 0x30($s0)
/* 146C */ mul.s  $f6, $f4, $f10
/* 1470 */ add.s  $f16, $f8, $f6
/* 1474 */ swc1   $f16, 0x30($s0)
.L1478:
/* 1478 */ lwc1   $f0, 0x30($s0)
/* 147C */ c.le.s $f0, $f2
/* 1480 */ nop
/* 1484 */ bc1fl  .L14AC
/* 1488 */ lwc1   $f18, 0x10($s1)
/* 148C */ lw     $t9, GOT_text($gp)
/* 1490 */ or     $a0, $s1, $zero
/* 1494 */ addiu  $t9, $t9, %lo(fruit_remove)
/* 1498 */ jalr   $t9
/* 149C */ nop
/* 14A0 */ b      .L1508
/* 14A4 */ lw     $gp, 0x30($sp)
/* 14A8 */ lwc1   $f18, 0x10($s1)
.L14AC:
/* 14AC */ or     $a0, $s1, $zero
/* 14B0 */ swc1   $f18, 0x2C($s0)
/* 14B4 */ lwc1   $f4, 0x10($s1)
/* 14B8 */ sub.s  $f10, $f4, $f0
/* 14BC */ swc1   $f10, 0x34($s0)
/* 14C0 */ lw     $t9, GOT_func_800267A4($gp)
/* 14C4 */ jalr   $t9
/* 14C8 */ nop
/* 14CC */ lw     $gp, 0x30($sp)
/* 14D0 */ sw     $zero, 0x10($sp)
/* 14D4 */ sw     $zero, 0x14($sp)
/* 14D8 */ lw     $t5, GOT_gDLL_amsfx($gp)
/* 14DC */ sw     $zero, 0x18($sp)
/* 14E0 */ or     $a0, $s1, $zero
/* 14E4 */ lw     $t5, 0x0($t5)
/* 14E8 */ addiu  $a1, $zero, 0x6B2
/* 14EC */ addiu  $a2, $zero, 0x7F
/* 14F0 */ lw     $t6, 0x0($t5)
/* 14F4 */ or     $a3, $zero, $zero
/* 14F8 */ lw     $t9, 0xC($t6)  # gDLL_amsfx[2]
/* 14FC */ jalr   $t9
/* 1500 */ nop
/* 1504 */ lw     $gp, 0x30($sp)
.L1508:
/* 1508 */ lw     $ra, 0x34($sp)
/* 150C */ lw     $s0, 0x28($sp)
/* 1510 */ lw     $s1, 0x2C($sp)
/* 1514 */ jr     $ra
/* 1518 */ addiu  $sp, $sp, 0x40

# scale by its age while it is a bud
glabel fruit_growBud
/* 151C */ lui    $gp, 0x0
/* 1520 */ ori    $gp, $gp, 0x0
/* 1524 */ nop
/* 1528 */ lw     $v0, 0xB8($a0)
/* 152C */ lui    $at, 0x3F80
/* 1530 */ mtc1   $at, $f8
/* 1534 */ lwc1   $f4, 0x8($v0)
/* 1538 */ lwc1   $f6, 0x4($v0)
/* 153C */ lwc1   $f10, 0x10($v0)
/* 1540 */ lw     $t6, 0x50($a0)
/* 1544 */ div.s  $f0, $f4, $f6
/* 1548 */ lwc1   $f18, 0x4($t6)
/* 154C */ div.s  $f16, $f8, $f10
/* 1550 */ mul.s  $f0, $f16, $f0
/* 1554 */ nop
/* 1558 */ mul.s  $f4, $f18, $f0
/* 155C */ swc1   $f4, 0x8($a0)
/* 1560 */ jr     $ra
/* 1564 */ nop

# scale of the definition
glabel fruit_setFullSize
/* 1568 */ lw     $t6, 0x50($a0)
/* 156C */ lwc1   $f4, 0x4($t6)
/* 1570 */ swc1   $f4, 0x8($a0)
/* 1574 */ jr     $ra
/* 1578 */ nop

# size and colour of the growing fruit by its age
glabel fruit_grow
/* 157C */ lui    $gp, 0x0
/* 1580 */ ori    $gp, $gp, 0x0
/* 1584 */ nop
/* 1588 */ addiu  $sp, $sp, -0x40
/* 158C */ sw     $ra, 0x1C($sp)
/* 1590 */ sw     $gp, 0x18($sp)
/* 1594 */ lw     $v1, 0xB8($a0)
/* 1598 */ lw     $t6, 0x4C($a0)
/* 159C */ addiu  $t9, $zero, 0x100
/* 15A0 */ or     $a1, $zero, $zero
/* 15A4 */ sw     $t6, 0x38($sp)
/* 15A8 */ lwc1   $f4, 0x18($v1)
/* 15AC */ lwc1   $f12, 0x14($v1)
/* 15B0 */ lwc1   $f2, 0x4($v1)
/* 15B4 */ or     $a2, $zero, $zero
/* 15B8 */ sub.s  $f6, $f4, $f12
/* 15BC */ mul.s  $f8, $f2, $f6
/* 15C0 */ swc1   $f8, 0x30($sp)
/* 15C4 */ mul.s  $f10, $f2, $f12
/* 15C8 */ lwc1   $f0, 0x8($v1)
/* 15CC */ mul.s  $f14, $f0, $f0
/* 15D0 */ sub.s  $f18, $f0, $f10
/* 15D4 */ mul.s  $f16, $f14, $f14
/* 15D8 */ swc1   $f18, 0x2C($sp)
/* 15DC */ lwc1   $f6, 0x50($v1)
/* 15E0 */ sw     $a0, 0x40($sp)
/* 15E4 */ sw     $v1, 0x3C($sp)
/* 15E8 */ mul.s  $f4, $f16, $f16
/* 15EC */ div.s  $f8, $f4, $f6
/* 15F0 */ trunc.w.s $f10, $f8
/* 15F4 */ mfc1   $t8, $f10
/* 15F8 */ nop
/* 15FC */ subu   $t0, $t9, $t8
/* 1600 */ lw     $t9, GOT_objFindTexture($gp)
/* 1604 */ sw     $t0, 0x24($sp)
/* 1608 */ jalr   $t9
/* 160C */ nop
/* 1610 */ lw     $t1, 0x24($sp)
/* 1614 */ lw     $gp, 0x18($sp)
/* 1618 */ lw     $v1, 0x3C($sp)
/* 161C */ lw     $a0, 0x40($sp)
/* 1620 */ sw     $t1, 0x0($v0)
/* 1624 */ lwc1   $f4, 0x30($sp)
/* 1628 */ lwc1   $f18, 0x2C($sp)
/* 162C */ lui    $at, 0x3F40
/* 1630 */ mtc1   $at, $f8
/* 1634 */ div.s  $f6, $f18, $f4
/* 1638 */ lui    $at, 0x3E80
/* 163C */ mtc1   $at, $f18
/* 1640 */ lui    $at, 0x40C0
/* 1644 */ addiu  $a1, $zero, 0x1
/* 1648 */ mul.s  $f10, $f8, $f6
/* 164C */ mtc1   $at, $f6
/* 1650 */ add.s  $f0, $f10, $f18
/* 1654 */ swc1   $f0, 0x24($v1)
/* 1658 */ lw     $t2, 0x50($a0)
/* 165C */ lwc1   $f4, 0x4($t2)
/* 1660 */ mul.s  $f8, $f4, $f0
/* 1664 */ swc1   $f8, 0x8($a0)
/* 1668 */ lwc1   $f10, 0x24($v1)
/* 166C */ lw     $t3, 0x38($sp)
/* 1670 */ mul.s  $f18, $f6, $f10
/* 1674 */ lwc1   $f4, 0xC($t3)
/* 1678 */ sub.s  $f8, $f4, $f18
/* 167C */ swc1   $f8, 0x10($a0)
/* 1680 */ lw     $t9, GOT_objSetModelNo($gp)
/* 1684 */ jalr   $t9
/* 1688 */ nop
/* 168C */ lw     $gp, 0x18($sp)
/* 1690 */ lw     $ra, 0x1C($sp)
/* 1694 */ addiu  $sp, $sp, 0x40
/* 1698 */ jr     $ra
/* 169C */ nop

# full size and ripe texture
glabel fruit_setRipe
/* 16A0 */ lui    $gp, 0x0
/* 16A4 */ ori    $gp, $gp, 0x0
/* 16A8 */ nop
/* 16AC */ addiu  $sp, $sp, -0x28
/* 16B0 */ sw     $ra, 0x1C($sp)
/* 16B4 */ sw     $gp, 0x18($sp)
/* 16B8 */ lw     $t6, 0xB8($a0)
/* 16BC */ lw     $t9, GOT_objFindTexture($gp)
/* 16C0 */ or     $a1, $zero, $zero
/* 16C4 */ sw     $t6, 0x24($sp)
/* 16C8 */ lw     $t7, 0x4C($a0)
/* 16CC */ sw     $a0, 0x28($sp)
/* 16D0 */ or     $a2, $zero, $zero
/* 16D4 */ jalr   $t9
/* 16D8 */ sw     $t7, 0x20($sp)
/* 16DC */ lw     $gp, 0x18($sp)
/* 16E0 */ lw     $a0, 0x28($sp)
/* 16E4 */ sw     $zero, 0x0($v0)
/* 16E8 */ lui    $at, 0x3F80
/* 16EC */ mtc1   $at, $f4
/* 16F0 */ lw     $t8, 0x24($sp)
/* 16F4 */ lui    $at, 0x40C0
/* 16F8 */ mtc1   $at, $f10
/* 16FC */ swc1   $f4, 0x24($t8)
/* 1700 */ lw     $t9, 0x50($a0)
/* 1704 */ addiu  $a1, $zero, 0x1
/* 1708 */ lwc1   $f6, 0x4($t9)
/* 170C */ swc1   $f6, 0x8($a0)
/* 1710 */ lw     $t0, 0x20($sp)
/* 1714 */ lwc1   $f8, 0xC($t0)
/* 1718 */ sub.s  $f16, $f8, $f10
/* 171C */ swc1   $f16, 0x10($a0)
/* 1720 */ lw     $t9, GOT_objSetModelNo($gp)
/* 1724 */ jalr   $t9
/* 1728 */ nop
/* 172C */ lw     $gp, 0x18($sp)
/* 1730 */ lw     $ra, 0x1C($sp)
/* 1734 */ addiu  $sp, $sp, 0x28
/* 1738 */ jr     $ra
/* 173C */ nop

# strength of the shadow by height above ground and state
glabel fruit_updateShadow
/* 1740 */ lui    $gp, 0x0
/* 1744 */ ori    $gp, $gp, 0x0
/* 1748 */ nop
/* 174C */ beqz   $a1, .L18C0
/* 1750 */ lw     $v0, 0x4C($a0)
/* 1754 */ mtc1   $zero, $f14
/* 1758 */ lwc1   $f0, 0x30($a2)
/* 175C */ lui    $at, 0x3F80
/* 1760 */ addiu  $t8, $zero, 0x96
/* 1764 */ c.eq.s $f14, $f0
/* 1768 */ addiu  $t0, $zero, 0x32
/* 176C */ bc1tl  .L17F4
/* 1770 */ sh     $t8, 0x54($a2)
/* 1774 */ lwc1   $f4, 0xC($v0)
/* 1778 */ mtc1   $at, $f16
/* 177C */ lui    $at, 0x4040
/* 1780 */ sub.s  $f6, $f4, $f0
/* 1784 */ mtc1   $at, $f8
/* 1788 */ lwc1   $f10, 0x10($a0)
/* 178C */ lui    $at, 0x42C8
/* 1790 */ add.s  $f2, $f6, $f8
/* 1794 */ mtc1   $at, $f4
/* 1798 */ lui    $at, 0x4316
/* 179C */ sub.s  $f18, $f10, $f2
/* 17A0 */ div.s  $f12, $f18, $f4
/* 17A4 */ c.lt.s $f16, $f12
/* 17A8 */ nop
/* 17AC */ bc1fl  .L17C0
/* 17B0 */ c.lt.s $f12, $f14
/* 17B4 */ b      .L17D0
/* 17B8 */ mov.s  $f12, $f16
/* 17BC */ c.lt.s $f12, $f14
.L17C0:
/* 17C0 */ nop
/* 17C4 */ bc1fl  .L17D4
/* 17C8 */ sub.s  $f12, $f16, $f12
/* 17CC */ mov.s  $f12, $f14
.L17D0:
/* 17D0 */ sub.s  $f12, $f16, $f12
.L17D4:
/* 17D4 */ mtc1   $at, $f6
/* 17D8 */ nop
/* 17DC */ mul.s  $f8, $f6, $f12
/* 17E0 */ trunc.w.s $f10, $f8
/* 17E4 */ mfc1   $t7, $f10
/* 17E8 */ b      .L17F4
/* 17EC */ sh     $t7, 0x54($a2)
/* 17F0 */ sh     $t8, 0x54($a2)
.L17F4:
/* 17F4 */ lh     $t9, 0x54($a2)
/* 17F8 */ slti   $at, $t9, 0x32
/* 17FC */ beql   $at, $zero, .L180C
/* 1800 */ lbu    $v0, 0x3A($a2)
/* 1804 */ sh     $t0, 0x54($a2)
/* 1808 */ lbu    $v0, 0x3A($a2)
.L180C:
/* 180C */ addiu  $at, $zero, 0x2
/* 1810 */ beq    $v0, $at, .L1840
/* 1814 */ addiu  $at, $zero, 0x3
/* 1818 */ beq    $v0, $at, .L1840
/* 181C */ addiu  $at, $zero, 0x4
/* 1820 */ beq    $v0, $at, .L1840
/* 1824 */ addiu  $at, $zero, 0x6
/* 1828 */ beql   $v0, $at, .L1878
/* 182C */ lui    $at, 0x4316
/* 1830 */ sh     $zero, 0x54($a2)
/* 1834 */ lbu    $v1, 0x40($a1)
/* 1838 */ b      .L18B0
/* 183C */ lh     $v0, 0x54($a2)
.L1840:
/* 1840 */ lbu    $v1, 0x40($a1)
/* 1844 */ lh     $v0, 0x54($a2)
/* 1848 */ slt    $at, $v1, $v0
/* 184C */ beql   $at, $zero, .L18B4
/* 1850 */ slt    $at, $v0, $v1
/* 1854 */ lw     $t1, GOT_D_8008C950($gp)
/* 1858 */ lbu    $t1, 0x0($t1)
/* 185C */ sll    $t2, $t1, 2
/* 1860 */ addu   $t3, $v1, $t2
/* 1864 */ sb     $t3, 0x40($a1)
/* 1868 */ lh     $v0, 0x54($a2)
/* 186C */ b      .L18B0
/* 1870 */ andi   $v1, $t3, 0xFF
/* 1874 */ lui    $at, 0x4316
.L1878:
/* 1878 */ mtc1   $at, $f4
/* 187C */ lwc1   $f18, 0x8($a2)
/* 1880 */ lui    $at, 0x4270
/* 1884 */ mtc1   $at, $f8
/* 1888 */ mul.s  $f6, $f18, $f4
/* 188C */ addiu  $t6, $zero, 0x96
/* 1890 */ div.s  $f10, $f6, $f8
/* 1894 */ trunc.w.s $f18, $f10
/* 1898 */ mfc1   $t5, $f18
/* 189C */ nop
/* 18A0 */ subu   $t7, $t6, $t5
/* 18A4 */ sb     $t7, 0x36($a0)
/* 18A8 */ lbu    $v1, 0x40($a1)
/* 18AC */ lh     $v0, 0x54($a2)
.L18B0:
/* 18B0 */ slt    $at, $v0, $v1
.L18B4:
/* 18B4 */ beqz   $at, .L18C0
/* 18B8 */ nop
/* 18BC */ sb     $v0, 0x40($a1)
.L18C0:
/* 18C0 */ jr     $ra
/* 18C4 */ nop

# deletes it if created by code, else hides it without hits
glabel fruit_remove
/* 18C8 */ lui    $gp, 0x0
/* 18CC */ ori    $gp, $gp, 0x0
/* 18D0 */ nop
/* 18D4 */ addiu  $sp, $sp, -0x28
/* 18D8 */ sw     $ra, 0x1C($sp)
/* 18DC */ sw     $gp, 0x18($sp)
/* 18E0 */ lh     $t6, 0x6($a0)
/* 18E4 */ lw     $v0, 0xB8($a0)
/* 18E8 */ andi   $t7, $t6, 0x2000
/* 18EC */ beqz   $t7, .L1908
/* 18F0 */ nop
/* 18F4 */ lw     $t9, GOT_objDelete($gp)
/* 18F8 */ jalr   $t9
/* 18FC */ nop
/* 1900 */ b      .L192C
/* 1904 */ lw     $gp, 0x18($sp)
.L1908:
/* 1908 */ lw     $t9, GOT_func_800267A4($gp)
/* 190C */ sw     $v0, 0x24($sp)
/* 1910 */ jalr   $t9
/* 1914 */ nop
/* 1918 */ lw     $v0, 0x24($sp)
/* 191C */ lw     $gp, 0x18($sp)
/* 1920 */ lbu    $t8, 0x56($v0)
/* 1924 */ ori    $t9, $t8, 0x2
/* 1928 */ sb     $t9, 0x56($v0)
.L192C:
/* 192C */ lw     $ra, 0x1C($sp)
/* 1930 */ addiu  $sp, $sp, 0x28
/* 1934 */ jr     $ra
/* 1938 */ nop

# moves it as long as it hangs on the tree
# export 8
glabel fruit_setPosition
/* 193C */ lw     $v0, 0xB8($a0)
/* 1940 */ addiu  $at, $zero, 0x4
/* 1944 */ lbu    $v1, 0x3A($v0)
/* 1948 */ beq    $v1, $at, .L1978
/* 194C */ addiu  $at, $zero, 0x5
/* 1950 */ beq    $v1, $at, .L1978
/* 1954 */ addiu  $at, $zero, 0x6
/* 1958 */ beq    $v1, $at, .L1978
/* 195C */ nop
/* 1960 */ lwc1   $f4, 0x0($a1)
/* 1964 */ swc1   $f4, 0xC($a0)
/* 1968 */ lwc1   $f6, 0x4($a1)
/* 196C */ swc1   $f6, 0x10($a0)
/* 1970 */ lwc1   $f8, 0x8($a1)
/* 1974 */ swc1   $f8, 0x14($a0)
.L1978:
/* 1978 */ jr     $ra
/* 197C */ nop

# food bit for unripe, ripe or old; other bits for object 0x210
glabel fruit_getFoodKind
/* 1980 */ lh     $t6, 0x46($a0)
/* 1984 */ addiu  $at, $zero, 0x210
/* 1988 */ bne    $t6, $at, .L19C8
/* 198C */ nop
/* 1990 */ beqz   $a1, .L19B0
/* 1994 */ addiu  $at, $zero, 0x1
/* 1998 */ beq    $a1, $at, .L19B8
/* 199C */ addiu  $at, $zero, 0x2
/* 19A0 */ beq    $a1, $at, .L19C0
/* 19A4 */ nop
/* 19A8 */ b      .L1A04
/* 19AC */ or     $v0, $zero, $zero
.L19B0:
/* 19B0 */ jr     $ra
/* 19B4 */ addiu  $v0, $zero, 0x4
.L19B8:
/* 19B8 */ jr     $ra
/* 19BC */ addiu  $v0, $zero, 0x1
.L19C0:
/* 19C0 */ jr     $ra
/* 19C4 */ addiu  $v0, $zero, 0x2
.L19C8:
/* 19C8 */ beqz   $a1, .L19E8
/* 19CC */ addiu  $at, $zero, 0x1
/* 19D0 */ beq    $a1, $at, .L19F0
/* 19D4 */ addiu  $at, $zero, 0x2
/* 19D8 */ beq    $a1, $at, .L19F8
/* 19DC */ nop
/* 19E0 */ b      .L1A04
/* 19E4 */ or     $v0, $zero, $zero
.L19E8:
/* 19E8 */ jr     $ra
/* 19EC */ addiu  $v0, $zero, 0x200
.L19F0:
/* 19F0 */ jr     $ra
/* 19F4 */ addiu  $v0, $zero, 0x80
.L19F8:
/* 19F8 */ jr     $ra
/* 19FC */ addiu  $v0, $zero, 0x100
/* 1A00 */ or     $v0, $zero, $zero
.L1A04:
/* 1A04 */ jr     $ra
/* 1A08 */ nop

# state 5: hit as bud or blossom; bursts and is gone
glabel fruit_knockOffBud
/* 1A0C */ lui    $gp, 0x0
/* 1A10 */ ori    $gp, $gp, 0x0
/* 1A14 */ nop
/* 1A18 */ addiu  $sp, $sp, -0x28
/* 1A1C */ sw     $ra, 0x1C($sp)
/* 1A20 */ sw     $gp, 0x18($sp)
/* 1A24 */ lw     $t9, GOT_text($gp)
/* 1A28 */ lw     $v0, 0xB8($a0)
/* 1A2C */ sw     $a0, 0x28($sp)
/* 1A30 */ addiu  $t9, $t9, %lo(fruit_dropPetals)
/* 1A34 */ jalr   $t9
/* 1A38 */ sw     $v0, 0x24($sp)
/* 1A3C */ lw     $gp, 0x18($sp)
/* 1A40 */ lw     $a0, 0x28($sp)
/* 1A44 */ lw     $t9, GOT_func_800267A4($gp)
/* 1A48 */ jalr   $t9
/* 1A4C */ nop
/* 1A50 */ lw     $v0, 0x24($sp)
/* 1A54 */ lw     $gp, 0x18($sp)
/* 1A58 */ addiu  $t8, $zero, 0x5
/* 1A5C */ lbu    $t6, 0x56($v0)
/* 1A60 */ lw     $at, GOT_D_8008C958($gp)
/* 1A64 */ ori    $t7, $t6, 0x2
/* 1A68 */ sb     $t7, 0x56($v0)
/* 1A6C */ lwc1   $f4, 0x0($at)
/* 1A70 */ sb     $t8, 0x3A($v0)
/* 1A74 */ swc1   $f4, 0x8($v0)
/* 1A78 */ lw     $ra, 0x1C($sp)
/* 1A7C */ jr     $ra
/* 1A80 */ addiu  $sp, $sp, 0x28

# eight particles 0x55A
glabel fruit_dropPetals
/* 1A84 */ lui    $gp, 0x0
/* 1A88 */ ori    $gp, $gp, 0x0
/* 1A8C */ nop
/* 1A90 */ addiu  $sp, $sp, -0x38
/* 1A94 */ sw     $s1, 0x24($sp)
/* 1A98 */ or     $s1, $a0, $zero
/* 1A9C */ sw     $ra, 0x34($sp)
/* 1AA0 */ sw     $gp, 0x30($sp)
/* 1AA4 */ sw     $s3, 0x2C($sp)
/* 1AA8 */ sw     $s2, 0x28($sp)
/* 1AAC */ sw     $s0, 0x20($sp)
/* 1AB0 */ or     $s0, $zero, $zero
/* 1AB4 */ addiu  $s3, $zero, 0x8
/* 1AB8 */ lw     $s2, GOT_gDLL_partfx($gp)
.L1ABC:
/* 1ABC */ lw     $t7, 0x0($s2)
/* 1AC0 */ addiu  $t6, $zero, -0x1
/* 1AC4 */ sw     $t6, 0x10($sp)
/* 1AC8 */ sw     $zero, 0x14($sp)
/* 1ACC */ lw     $t8, 0x0($t7)
/* 1AD0 */ or     $a0, $s1, $zero
/* 1AD4 */ addiu  $a1, $zero, 0x55A
/* 1AD8 */ lw     $t9, 0x8($t8)  # gDLL_partfx[1]
/* 1ADC */ or     $a2, $zero, $zero
/* 1AE0 */ addiu  $a3, $zero, 0x2
/* 1AE4 */ jalr   $t9
/* 1AE8 */ nop
/* 1AEC */ addiu  $s0, $s0, 0x1
/* 1AF0 */ bne    $s0, $s3, .L1ABC
/* 1AF4 */ lw     $gp, 0x30($sp)
/* 1AF8 */ lw     $ra, 0x34($sp)
/* 1AFC */ lw     $s0, 0x20($sp)
/* 1B00 */ lw     $s1, 0x24($sp)
/* 1B04 */ lw     $s2, 0x28($sp)
/* 1B08 */ lw     $s3, 0x2C($sp)
/* 1B0C */ jr     $ra
/* 1B10 */ addiu  $sp, $sp, 0x38
/* 1B14 */ nop
/* 1B18 */ nop
/* 1B1C */ nop

dll_rodata
ro_0:
    .asciz "Fruit info: nextY %f, acc %f, water acc %f, startHeight %f, yStart %f, obj->fy %f\n"
    .balign 4
    .asciz "Fruit upwardsBounceVelocity %f movementFdt %f\n"
    .balign 4
ro_84:
    .word 0xBD23D70A  # -0.04f
ro_88:
    .word 0x3A83126F  # 0.001f
jtbl_8C:
    .gpword .L5A4
    .gpword .L660
    .gpword .L770
    .gpword .L82C
    .gpword .L8CC
    .gpword .LA90
    .gpword .LAC8
ro_A8:
    .word 0x3D243FE6  # 0.0401f
ro_AC:
    .word 0xBCA3D70A  # -0.02f
ro_B0:
    .word 0x3DCCCCCD  # 0.1f
ro_B4:
    .word 0x3F2AAAE3  # 0.66667f
ro_B8:
    .word 0x3A83126F  # 0.001f
    .word 0x00000000
