# DLL 531 (id 0x8142): DIMLogFire (objects: DIMLogFire, DIMLogFireRefle)
# text 0x8F0, rodata 0x10, data 0x0, bss 0x0
.include "dll.inc"

dll_header 8, 1, 0
dll_ctor   DIMLogFire_ctor
dll_dtor   DIMLogFire_dtor
dll_export DIMLogFire_setup  # 0
dll_export DIMLogFire_control  # 1
dll_export DIMLogFire_update  # 2
dll_export DIMLogFire_print  # 3
dll_export DIMLogFire_free  # 4
dll_export DIMLogFire_getModelFlags  # 5
dll_export DIMLogFire_getStateSize  # 6
dll_export DIMLogFire_melt  # 7
dll_header_end

dll_got
got_import objAddObjectType, 0x10
got_import bitTableGet, 0x14
got_import objHitsOff, 0x18
got_import bitTableSet, 0x1C
got_import objGetSidekick, 0x20
got_import objGetPlayer, 0x24
got_import vec3fDistanceSquared, 0x28
got_import gDLL_modgfx, 0x2C
got_import dllLoad, 0x30
got_import dllFree, 0x34
got_import objDrawModel, 0x38
got_import gDLL_expgfx, 0x3C
got_import gDLL_amsfx, 0x40
got_import objFreeObject, 0x44
got_import objFreeObjectType, 0x48
got_import gDLL_partfx, 0x4C
got_import vec3fDistance, 0x50
dll_gp_relocs
    .word DIMLogFire_setup
    .word DIMLogFire_control
    .word DIMLogFire_print
    .word DIMLogFire_free
    .word DIMLogFire_seqCallback
    .word DIMLogFire_updateSound
dll_data_relocs
dll_got_end

dll_text

glabel DIMLogFire_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel DIMLogFire_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel DIMLogFire_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x28
/* 0028 */ sw     $a2, 0x30($sp)
/* 002C */ or     $a2, $a0, $zero
/* 0030 */ sw     $ra, 0x1C($sp)
/* 0034 */ sw     $gp, 0x18($sp)
/* 0038 */ sw     $a0, 0x28($sp)
/* 003C */ or     $a3, $a1, $zero
/* 0040 */ lw     $t6, GOT_text($gp)
/* 0044 */ or     $a0, $a2, $zero
/* 0048 */ addiu  $a1, $zero, 0x33
/* 004C */ addiu  $t6, $t6, %lo(DIMLogFire_seqCallback)
/* 0050 */ sw     $t6, 0xBC($a2)
/* 0054 */ lw     $t9, GOT_objAddObjectType($gp)
/* 0058 */ sw     $a3, 0x2C($sp)
/* 005C */ sw     $a2, 0x28($sp)
/* 0060 */ jalr   $t9
/* 0064 */ nop
/* 0068 */ lw     $a2, 0x28($sp)
/* 006C */ lw     $a3, 0x2C($sp)
/* 0070 */ lw     $gp, 0x18($sp)
/* 0074 */ lw     $v1, 0xB8($a2)
/* 0078 */ sb     $zero, 0x1C($v1)
/* 007C */ lh     $t7, 0x1A($a3)
/* 0080 */ sb     $t7, 0x14($v1)
/* 0084 */ lh     $t8, 0x1C($a3)
/* 0088 */ sb     $t8, 0x18($v1)
/* 008C */ lb     $t9, 0x18($v1)
/* 0090 */ sb     $t9, 0x1A($v1)
/* 0094 */ lw     $t9, GOT_bitTableGet($gp)
/* 0098 */ lh     $a0, 0x1E($a3)
/* 009C */ sw     $v1, 0x24($sp)
/* 00A0 */ jalr   $t9
/* 00A4 */ nop
/* 00A8 */ lw     $gp, 0x18($sp)
/* 00AC */ lw     $v1, 0x24($sp)
/* 00B0 */ beqz   $v0, .LC8
/* 00B4 */ lw     $a2, 0x28($sp)
/* 00B8 */ addiu  $t0, $zero, 0x1
/* 00BC */ addiu  $t1, $zero, 0x1
/* 00C0 */ sb     $t0, 0x16($v1)
/* 00C4 */ sb     $t1, 0x19($v1)
.LC8:
/* 00C8 */ lhu    $t2, 0xB0($a2)
/* 00CC */ ori    $t3, $t2, 0x2000
/* 00D0 */ sh     $t3, 0xB0($a2)
/* 00D4 */ lw     $ra, 0x1C($sp)
/* 00D8 */ jr     $ra
/* 00DC */ addiu  $sp, $sp, 0x28

# export 1
glabel DIMLogFire_control
/* 00E0 */ lui    $gp, 0x0
/* 00E4 */ ori    $gp, $gp, 0x0
/* 00E8 */ nop
/* 00EC */ addiu  $sp, $sp, -0x38
/* 00F0 */ sw     $ra, 0x24($sp)
/* 00F4 */ sw     $gp, 0x20($sp)
/* 00F8 */ sw     $s0, 0x1C($sp)
/* 00FC */ sw     $a0, 0x38($sp)
/* 0100 */ addiu  $a2, $zero, 0x1
/* 0104 */ lw     $t6, 0x38($sp)
/* 0108 */ addiu  $at, $zero, 0x2
/* 010C */ lw     $s0, 0xB8($t6)
/* 0110 */ lw     $v1, 0x4C($t6)
/* 0114 */ lbu    $v0, 0x16($s0)
/* 0118 */ beq    $v0, $a2, .L138
/* 011C */ nop
/* 0120 */ beq    $v0, $at, .L158
/* 0124 */ addiu  $at, $zero, 0x4
/* 0128 */ beql   $v0, $at, .L250
/* 012C */ lb     $t4, 0x19($s0)
/* 0130 */ b      .L22C
/* 0134 */ addiu  $t3, $zero, 0x2
.L138:
/* 0138 */ lw     $t9, GOT_text($gp)
/* 013C */ lw     $a0, 0x38($sp)
/* 0140 */ or     $a1, $s0, $zero
/* 0144 */ addiu  $t9, $t9, %lo(DIMLogFire_updateSound)
/* 0148 */ jalr   $t9
/* 014C */ nop
/* 0150 */ b      .L24C
/* 0154 */ lw     $gp, 0x20($sp)
.L158:
/* 0158 */ lb     $t7, 0x18($s0)
/* 015C */ bgtz   $t7, .L1A8
/* 0160 */ nop
/* 0164 */ lw     $t9, GOT_objHitsOff($gp)
/* 0168 */ lw     $a0, 0x38($sp)
/* 016C */ sw     $v1, 0x28($sp)
/* 0170 */ jalr   $t9
/* 0174 */ nop
/* 0178 */ lw     $gp, 0x20($sp)
/* 017C */ lw     $v1, 0x28($sp)
/* 0180 */ addiu  $a2, $zero, 0x1
/* 0184 */ addiu  $t8, $zero, 0x1
/* 0188 */ sb     $t8, 0x16($s0)
/* 018C */ sb     $a2, 0x19($s0)
/* 0190 */ lw     $t9, GOT_bitTableSet($gp)
/* 0194 */ addiu  $a1, $zero, 0x1
/* 0198 */ lh     $a0, 0x1E($v1)
/* 019C */ jalr   $t9
/* 01A0 */ nop
/* 01A4 */ lw     $gp, 0x20($sp)
.L1A8:
/* 01A8 */ lw     $t9, GOT_objGetSidekick($gp)
/* 01AC */ jalr   $t9
/* 01B0 */ nop
/* 01B4 */ beqz   $v0, .L24C
/* 01B8 */ lw     $gp, 0x20($sp)
/* 01BC */ lw     $t9, GOT_objGetPlayer($gp)
/* 01C0 */ sw     $v0, 0x2C($sp)
/* 01C4 */ jalr   $t9
/* 01C8 */ nop
/* 01CC */ lw     $gp, 0x20($sp)
/* 01D0 */ lw     $a0, 0x38($sp)
/* 01D4 */ addiu  $a1, $v0, 0x18
/* 01D8 */ lw     $t9, GOT_vec3fDistanceSquared($gp)
/* 01DC */ addiu  $a0, $a0, 0x18
/* 01E0 */ jalr   $t9
/* 01E4 */ nop
/* 01E8 */ lw     $gp, 0x20($sp)
/* 01EC */ lw     $a2, 0x2C($sp)
/* 01F0 */ lw     $at, GOT_ro($gp)
/* 01F4 */ lwc1   $f4, %lo(ro_0)($at)
/* 01F8 */ c.le.s $f0, $f4
/* 01FC */ nop
/* 0200 */ bc1fl  .L250
/* 0204 */ lb     $t4, 0x19($s0)
/* 0208 */ lw     $t9, 0x68($a2)
/* 020C */ or     $a0, $a2, $zero
/* 0210 */ addiu  $a1, $zero, 0x4
/* 0214 */ lw     $t0, 0x0($t9)
/* 0218 */ lw     $t9, 0x3C($t0)
/* 021C */ jalr   $t9
/* 0220 */ nop
/* 0224 */ b      .L24C
/* 0228 */ lw     $gp, 0x20($sp)
.L22C:
/* 022C */ lbu    $t1, 0x14($s0)
/* 0230 */ addiu  $t2, $zero, 0x1
/* 0234 */ bnel   $t1, $zero, .L24C
/* 0238 */ sb     $t3, 0x16($s0)
/* 023C */ sb     $t2, 0x16($s0)
/* 0240 */ b      .L24C
/* 0244 */ sb     $a2, 0x19($s0)
/* 0248 */ sb     $t3, 0x16($s0)
.L24C:
/* 024C */ lb     $t4, 0x19($s0)
.L250:
/* 0250 */ beql   $t4, $zero, .L3A0
/* 0254 */ lw     $ra, 0x24($sp)
/* 0258 */ lw     $t5, GOT_gDLL_modgfx($gp)
/* 025C */ lw     $a0, 0x38($sp)
/* 0260 */ lw     $t5, 0x0($t5)
/* 0264 */ lw     $t6, 0x0($t5)
/* 0268 */ lw     $t9, 0x2C($t6)  # gDLL_modgfx[10]
/* 026C */ jalr   $t9
/* 0270 */ nop
/* 0274 */ lw     $gp, 0x20($sp)
/* 0278 */ addiu  $a0, $zero, 0x100C
/* 027C */ addiu  $a1, $zero, 0x1
/* 0280 */ lw     $t9, GOT_dllLoad($gp)
/* 0284 */ jalr   $t9
/* 0288 */ nop
/* 028C */ addiu  $t7, $zero, -0x1
/* 0290 */ sw     $v0, 0x34($sp)
/* 0294 */ sw     $t7, 0x10($sp)
/* 0298 */ sw     $zero, 0x14($sp)
/* 029C */ lw     $t8, 0x0($v0)
/* 02A0 */ lui    $a3, 0x1
/* 02A4 */ lw     $gp, 0x20($sp)
/* 02A8 */ lw     $t9, 0x4($t8)
/* 02AC */ ori    $a3, $a3, 0x4
/* 02B0 */ lw     $a0, 0x38($sp)
/* 02B4 */ or     $a1, $zero, $zero
/* 02B8 */ jalr   $t9
/* 02BC */ or     $a2, $zero, $zero
/* 02C0 */ lw     $gp, 0x20($sp)
/* 02C4 */ lw     $a0, 0x34($sp)
/* 02C8 */ lw     $t9, GOT_dllFree($gp)
/* 02CC */ jalr   $t9
/* 02D0 */ nop
/* 02D4 */ lw     $gp, 0x20($sp)
/* 02D8 */ addiu  $a0, $zero, 0x100B
/* 02DC */ addiu  $a1, $zero, 0x1
/* 02E0 */ lw     $t9, GOT_dllLoad($gp)
/* 02E4 */ jalr   $t9
/* 02E8 */ nop
/* 02EC */ addiu  $t0, $zero, -0x1
/* 02F0 */ sw     $v0, 0x34($sp)
/* 02F4 */ sw     $t0, 0x10($sp)
/* 02F8 */ sw     $zero, 0x14($sp)
/* 02FC */ lw     $t1, 0x0($v0)
/* 0300 */ lui    $a3, 0x1
/* 0304 */ lw     $gp, 0x20($sp)
/* 0308 */ lw     $t9, 0x4($t1)
/* 030C */ ori    $a3, $a3, 0x4
/* 0310 */ lw     $a0, 0x38($sp)
/* 0314 */ or     $a1, $zero, $zero
/* 0318 */ jalr   $t9
/* 031C */ or     $a2, $zero, $zero
/* 0320 */ lw     $gp, 0x20($sp)
/* 0324 */ lw     $a0, 0x34($sp)
/* 0328 */ lw     $t9, GOT_dllFree($gp)
/* 032C */ jalr   $t9
/* 0330 */ nop
/* 0334 */ lw     $gp, 0x20($sp)
/* 0338 */ addiu  $a0, $zero, 0x100A
/* 033C */ addiu  $a1, $zero, 0x1
/* 0340 */ lw     $t9, GOT_dllLoad($gp)
/* 0344 */ jalr   $t9
/* 0348 */ nop
/* 034C */ addiu  $t2, $zero, -0x1
/* 0350 */ sw     $v0, 0x34($sp)
/* 0354 */ sw     $t2, 0x10($sp)
/* 0358 */ sw     $zero, 0x14($sp)
/* 035C */ lw     $t3, 0x0($v0)
/* 0360 */ lui    $a3, 0x1
/* 0364 */ lw     $gp, 0x20($sp)
/* 0368 */ lw     $t9, 0x4($t3)
/* 036C */ ori    $a3, $a3, 0x4
/* 0370 */ lw     $a0, 0x38($sp)
/* 0374 */ or     $a1, $zero, $zero
/* 0378 */ jalr   $t9
/* 037C */ or     $a2, $zero, $zero
/* 0380 */ lw     $gp, 0x20($sp)
/* 0384 */ lw     $a0, 0x34($sp)
/* 0388 */ lw     $t9, GOT_dllFree($gp)
/* 038C */ jalr   $t9
/* 0390 */ nop
/* 0394 */ lw     $gp, 0x20($sp)
/* 0398 */ sb     $zero, 0x19($s0)
/* 039C */ lw     $ra, 0x24($sp)
.L3A0:
/* 03A0 */ lw     $s0, 0x1C($sp)
/* 03A4 */ addiu  $sp, $sp, 0x38
/* 03A8 */ jr     $ra
/* 03AC */ nop

# export 2
glabel DIMLogFire_update
/* 03B0 */ sw     $a0, 0x0($sp)
/* 03B4 */ jr     $ra
/* 03B8 */ nop

# export 3
glabel DIMLogFire_print
/* 03BC */ lui    $gp, 0x0
/* 03C0 */ ori    $gp, $gp, 0x0
/* 03C4 */ nop
/* 03C8 */ addiu  $sp, $sp, -0x28
/* 03CC */ sw     $ra, 0x24($sp)
/* 03D0 */ sw     $gp, 0x20($sp)
/* 03D4 */ sw     $a0, 0x28($sp)
/* 03D8 */ sw     $a1, 0x2C($sp)
/* 03DC */ sw     $a2, 0x30($sp)
/* 03E0 */ sw     $a3, 0x34($sp)
/* 03E4 */ lb     $t6, 0x3F($sp)
/* 03E8 */ lw     $t7, 0x28($sp)
/* 03EC */ beql   $t6, $zero, .L498
/* 03F0 */ lw     $ra, 0x24($sp)
/* 03F4 */ lw     $v1, 0xB8($t7)
/* 03F8 */ lw     $t0, 0x0($v1)
/* 03FC */ beqz   $t0, .L464
/* 0400 */ nop
/* 0404 */ lb     $t9, 0xAD($t0)
/* 0408 */ lw     $t8, 0x7C($t0)
/* 040C */ lui    $at, 0x3F80
/* 0410 */ sll    $t1, $t9, 2
/* 0414 */ addu   $t2, $t8, $t1
/* 0418 */ lw     $v0, 0x0($t2)
/* 041C */ mtc1   $at, $f4
/* 0420 */ lhu    $t3, 0x34($v0)
/* 0424 */ andi   $t4, $t3, 0xFFF7
/* 0428 */ sh     $t4, 0x34($v0)
/* 042C */ lw     $t5, 0x28($sp)
/* 0430 */ lw     $t7, 0x0($v1)
/* 0434 */ lbu    $t6, 0x37($t5)
/* 0438 */ sb     $t6, 0x37($t7)
/* 043C */ lw     $t9, 0x38($sp)
/* 0440 */ lw     $a0, 0x0($v1)
/* 0444 */ lw     $a3, 0x34($sp)
/* 0448 */ sw     $t9, 0x10($sp)
/* 044C */ lw     $t9, GOT_objDrawModel($gp)
/* 0450 */ lw     $a2, 0x30($sp)
/* 0454 */ lw     $a1, 0x2C($sp)
/* 0458 */ jalr   $t9
/* 045C */ swc1   $f4, 0x14($sp)
/* 0460 */ lw     $gp, 0x20($sp)
.L464:
/* 0464 */ lw     $t9, GOT_objDrawModel($gp)
/* 0468 */ lui    $at, 0x3F80
/* 046C */ mtc1   $at, $f6
/* 0470 */ lw     $t8, 0x38($sp)
/* 0474 */ lw     $a0, 0x28($sp)
/* 0478 */ lw     $a1, 0x2C($sp)
/* 047C */ lw     $a2, 0x30($sp)
/* 0480 */ lw     $a3, 0x34($sp)
/* 0484 */ sw     $t8, 0x10($sp)
/* 0488 */ jalr   $t9
/* 048C */ swc1   $f6, 0x14($sp)
/* 0490 */ lw     $gp, 0x20($sp)
/* 0494 */ lw     $ra, 0x24($sp)
.L498:
/* 0498 */ addiu  $sp, $sp, 0x28
/* 049C */ jr     $ra
/* 04A0 */ nop

# export 4
glabel DIMLogFire_free
/* 04A4 */ lui    $gp, 0x0
/* 04A8 */ ori    $gp, $gp, 0x0
/* 04AC */ nop
/* 04B0 */ addiu  $sp, $sp, -0x28
/* 04B4 */ sw     $ra, 0x1C($sp)
/* 04B8 */ sw     $gp, 0x18($sp)
/* 04BC */ sw     $a1, 0x2C($sp)
/* 04C0 */ lw     $t7, GOT_gDLL_modgfx($gp)
/* 04C4 */ lw     $t6, 0xB8($a0)
/* 04C8 */ sw     $a0, 0x28($sp)
/* 04CC */ lw     $t7, 0x0($t7)
/* 04D0 */ sw     $t6, 0x24($sp)
/* 04D4 */ lw     $t8, 0x0($t7)
/* 04D8 */ lw     $t9, 0x18($t8)  # gDLL_modgfx[5]
/* 04DC */ jalr   $t9
/* 04E0 */ nop
/* 04E4 */ lw     $gp, 0x18($sp)
/* 04E8 */ lw     $a0, 0x28($sp)
/* 04EC */ lw     $t0, GOT_gDLL_expgfx($gp)
/* 04F0 */ lw     $t0, 0x0($t0)
/* 04F4 */ lw     $t1, 0x0($t0)
/* 04F8 */ lw     $t9, 0x18($t1)  # gDLL_expgfx[5]
/* 04FC */ jalr   $t9
/* 0500 */ nop
/* 0504 */ lw     $t2, 0x24($sp)
/* 0508 */ lw     $gp, 0x18($sp)
/* 050C */ lw     $a0, 0xC($t2)
/* 0510 */ beql   $a0, $zero, .L538
/* 0514 */ lw     $t5, 0x24($sp)
/* 0518 */ lw     $t3, GOT_gDLL_amsfx($gp)
/* 051C */ lw     $t3, 0x0($t3)
/* 0520 */ lw     $t4, 0x0($t3)
/* 0524 */ lw     $t9, 0x1C($t4)  # gDLL_amsfx[6]
/* 0528 */ jalr   $t9
/* 052C */ nop
/* 0530 */ lw     $gp, 0x18($sp)
/* 0534 */ lw     $t5, 0x24($sp)
.L538:
/* 0538 */ lw     $a0, 0x10($t5)
/* 053C */ beql   $a0, $zero, .L564
/* 0540 */ lw     $t8, 0x24($sp)
/* 0544 */ lw     $t6, GOT_gDLL_amsfx($gp)
/* 0548 */ lw     $t6, 0x0($t6)
/* 054C */ lw     $t7, 0x0($t6)
/* 0550 */ lw     $t9, 0x1C($t7)  # gDLL_amsfx[6]
/* 0554 */ jalr   $t9
/* 0558 */ nop
/* 055C */ lw     $gp, 0x18($sp)
/* 0560 */ lw     $t8, 0x24($sp)
.L564:
/* 0564 */ lw     $t0, 0x2C($sp)
/* 0568 */ lw     $a0, 0x0($t8)
/* 056C */ beqz   $a0, .L58C
/* 0570 */ nop
/* 0574 */ bnez   $t0, .L58C
/* 0578 */ nop
/* 057C */ lw     $t9, GOT_objFreeObject($gp)
/* 0580 */ jalr   $t9
/* 0584 */ nop
/* 0588 */ lw     $gp, 0x18($sp)
.L58C:
/* 058C */ lw     $t9, GOT_objFreeObjectType($gp)
/* 0590 */ lw     $a0, 0x28($sp)
/* 0594 */ addiu  $a1, $zero, 0x33
/* 0598 */ jalr   $t9
/* 059C */ nop
/* 05A0 */ lw     $gp, 0x18($sp)
/* 05A4 */ lw     $ra, 0x1C($sp)
/* 05A8 */ addiu  $sp, $sp, 0x28
/* 05AC */ jr     $ra
/* 05B0 */ nop

# export 5
glabel DIMLogFire_getModelFlags
/* 05B4 */ sw     $a0, 0x0($sp)
/* 05B8 */ addiu  $v0, $zero, 0x1
/* 05BC */ jr     $ra
/* 05C0 */ nop

# export 6
glabel DIMLogFire_getStateSize
/* 05C4 */ sw     $a0, 0x0($sp)
/* 05C8 */ sw     $a1, 0x4($sp)
/* 05CC */ addiu  $v0, $zero, 0x20
/* 05D0 */ jr     $ra
/* 05D4 */ nop

# Takes the amount from its counter; true when it is used up.
# export 7
glabel DIMLogFire_melt
/* 05D8 */ lw     $v0, 0xB8($a0)
/* 05DC */ lb     $t6, 0x18($v0)
/* 05E0 */ subu   $t7, $t6, $a1
/* 05E4 */ sb     $t7, 0x18($v0)
/* 05E8 */ lb     $t8, 0x18($v0)
/* 05EC */ or     $v0, $zero, $zero
/* 05F0 */ bgtz   $t8, .L600
/* 05F4 */ nop
/* 05F8 */ jr     $ra
/* 05FC */ addiu  $v0, $zero, 0x1
.L600:
/* 0600 */ jr     $ra
/* 0604 */ nop

# Event 1 toggles the smoke and sound, 2 sets bit 0x2E, 3 ends the fire.
glabel DIMLogFire_seqCallback
/* 0608 */ lui    $gp, 0x0
/* 060C */ ori    $gp, $gp, 0x0
/* 0610 */ nop
/* 0614 */ addiu  $sp, $sp, -0x30
/* 0618 */ sw     $ra, 0x2C($sp)
/* 061C */ sw     $gp, 0x28($sp)
/* 0620 */ sw     $s0, 0x24($sp)
/* 0624 */ sw     $a0, 0x30($sp)
/* 0628 */ sw     $a1, 0x34($sp)
/* 062C */ sw     $a2, 0x38($sp)
/* 0630 */ sw     $a3, 0x3C($sp)
/* 0634 */ lw     $t6, 0x30($sp)
/* 0638 */ addiu  $at, $zero, 0x1
/* 063C */ lw     $s0, 0xB8($t6)
/* 0640 */ lbu    $t7, 0x16($s0)
/* 0644 */ bnel   $t7, $at, .L670
/* 0648 */ lw     $a0, 0xC($s0)
/* 064C */ lw     $t9, GOT_text($gp)
/* 0650 */ or     $a0, $t6, $zero
/* 0654 */ or     $a1, $s0, $zero
/* 0658 */ addiu  $t9, $t9, %lo(DIMLogFire_updateSound)
/* 065C */ jalr   $t9
/* 0660 */ nop
/* 0664 */ b      .L694
/* 0668 */ lw     $gp, 0x28($sp)
/* 066C */ lw     $a0, 0xC($s0)
.L670:
/* 0670 */ beql   $a0, $zero, .L698
/* 0674 */ lw     $t0, 0x38($sp)
/* 0678 */ lw     $t8, GOT_gDLL_amsfx($gp)
/* 067C */ lw     $t8, 0x0($t8)
/* 0680 */ lw     $t9, 0x0($t8)
/* 0684 */ lw     $t9, 0x1C($t9)  # gDLL_amsfx[6]
/* 0688 */ jalr   $t9
/* 068C */ nop
/* 0690 */ lw     $gp, 0x28($sp)
.L694:
/* 0694 */ lw     $t0, 0x38($sp)
.L698:
/* 0698 */ addiu  $at, $zero, 0x1
/* 069C */ lbu    $v0, 0x8D($t0)
/* 06A0 */ beq    $v0, $at, .L6C0
/* 06A4 */ addiu  $at, $zero, 0x2
/* 06A8 */ beq    $v0, $at, .L6D0
/* 06AC */ addiu  $at, $zero, 0x3
/* 06B0 */ beq    $v0, $at, .L6EC
/* 06B4 */ nop
/* 06B8 */ b      .L718
/* 06BC */ lbu    $t7, 0x17($s0)
.L6C0:
/* 06C0 */ lbu    $t1, 0x17($s0)
/* 06C4 */ xori   $t2, $t1, 0x1
/* 06C8 */ b      .L714
/* 06CC */ sb     $t2, 0x17($s0)
.L6D0:
/* 06D0 */ lw     $t9, GOT_bitTableSet($gp)
/* 06D4 */ addiu  $a0, $zero, 0x2E
/* 06D8 */ addiu  $a1, $zero, 0x1
/* 06DC */ jalr   $t9
/* 06E0 */ nop
/* 06E4 */ b      .L714
/* 06E8 */ lw     $gp, 0x28($sp)
.L6EC:
/* 06EC */ lw     $t4, GOT_gDLL_modgfx($gp)
/* 06F0 */ addiu  $t3, $zero, 0x4
/* 06F4 */ sb     $t3, 0x16($s0)
/* 06F8 */ lw     $t4, 0x0($t4)
/* 06FC */ lw     $a0, 0x30($sp)
/* 0700 */ lw     $t5, 0x0($t4)
/* 0704 */ lw     $t9, 0x2C($t5)  # gDLL_modgfx[10]
/* 0708 */ jalr   $t9
/* 070C */ nop
/* 0710 */ lw     $gp, 0x28($sp)
.L714:
/* 0714 */ lbu    $t7, 0x17($s0)
.L718:
/* 0718 */ beql   $t7, $zero, .L7A4
/* 071C */ lw     $a0, 0x10($s0)
/* 0720 */ lw     $t8, GOT_gDLL_partfx($gp)
/* 0724 */ addiu  $t6, $zero, -0x1
/* 0728 */ sw     $t6, 0x10($sp)
/* 072C */ lw     $t8, 0x0($t8)
/* 0730 */ sw     $zero, 0x14($sp)
/* 0734 */ lw     $a0, 0x30($sp)
/* 0738 */ lw     $t0, 0x0($t8)
/* 073C */ addiu  $a1, $zero, 0xD7
/* 0740 */ or     $a2, $zero, $zero
/* 0744 */ lw     $t9, 0x8($t0)  # gDLL_partfx[1]
/* 0748 */ or     $a3, $zero, $zero
/* 074C */ jalr   $t9
/* 0750 */ nop
/* 0754 */ lw     $t1, 0x10($s0)
/* 0758 */ lw     $gp, 0x28($sp)
/* 075C */ bnel   $t1, $zero, .L7CC
/* 0760 */ lw     $t7, 0x38($sp)
/* 0764 */ lw     $t2, GOT_gDLL_amsfx($gp)
/* 0768 */ sw     $zero, 0x10($sp)
/* 076C */ sw     $zero, 0x14($sp)
/* 0770 */ lw     $t2, 0x0($t2)
/* 0774 */ sw     $zero, 0x18($sp)
/* 0778 */ lw     $a0, 0x30($sp)
/* 077C */ lw     $t3, 0x0($t2)
/* 0780 */ addiu  $a1, $zero, 0x31B
/* 0784 */ addiu  $a2, $zero, 0x7F
/* 0788 */ lw     $t9, 0xC($t3)  # gDLL_amsfx[2]
/* 078C */ addiu  $a3, $s0, 0x10
/* 0790 */ jalr   $t9
/* 0794 */ nop
/* 0798 */ b      .L7C8
/* 079C */ lw     $gp, 0x28($sp)
/* 07A0 */ lw     $a0, 0x10($s0)
.L7A4:
/* 07A4 */ beql   $a0, $zero, .L7CC
/* 07A8 */ lw     $t7, 0x38($sp)
/* 07AC */ lw     $t4, GOT_gDLL_amsfx($gp)
/* 07B0 */ lw     $t4, 0x0($t4)
/* 07B4 */ lw     $t5, 0x0($t4)
/* 07B8 */ lw     $t9, 0x1C($t5)  # gDLL_amsfx[6]
/* 07BC */ jalr   $t9
/* 07C0 */ nop
/* 07C4 */ lw     $gp, 0x28($sp)
.L7C8:
/* 07C8 */ lw     $t7, 0x38($sp)
.L7CC:
/* 07CC */ or     $v0, $zero, $zero
/* 07D0 */ sb     $zero, 0x8D($t7)
/* 07D4 */ lw     $ra, 0x2C($sp)
/* 07D8 */ lw     $s0, 0x24($sp)
/* 07DC */ jr     $ra
/* 07E0 */ addiu  $sp, $sp, 0x30

# Fire sound 0x1D3 within 150 units of the player.
glabel DIMLogFire_updateSound
/* 07E4 */ lui    $gp, 0x0
/* 07E8 */ ori    $gp, $gp, 0x0
/* 07EC */ nop
/* 07F0 */ addiu  $sp, $sp, -0x30
/* 07F4 */ sw     $ra, 0x2C($sp)
/* 07F8 */ sw     $gp, 0x28($sp)
/* 07FC */ sw     $a0, 0x30($sp)
/* 0800 */ sw     $a1, 0x34($sp)
/* 0804 */ lw     $t9, GOT_objGetPlayer($gp)
/* 0808 */ jalr   $t9
/* 080C */ nop
/* 0810 */ lw     $gp, 0x28($sp)
/* 0814 */ lw     $a1, 0x30($sp)
/* 0818 */ addiu  $a0, $v0, 0x18
/* 081C */ lw     $t9, GOT_vec3fDistance($gp)
/* 0820 */ addiu  $a1, $a1, 0x18
/* 0824 */ jalr   $t9
/* 0828 */ nop
/* 082C */ lw     $v0, 0x34($sp)
/* 0830 */ lw     $gp, 0x28($sp)
/* 0834 */ lui    $at, 0x4320
/* 0838 */ lw     $a0, 0xC($v0)
/* 083C */ bnel   $a0, $zero, .L8A0
/* 0840 */ mtc1   $at, $f6
/* 0844 */ lui    $at, 0x4316
/* 0848 */ mtc1   $at, $f4
/* 084C */ nop
/* 0850 */ c.lt.s $f0, $f4
/* 0854 */ nop
/* 0858 */ bc1fl  .L8DC
/* 085C */ lw     $ra, 0x2C($sp)
/* 0860 */ lw     $t6, GOT_gDLL_amsfx($gp)
/* 0864 */ sw     $zero, 0x10($sp)
/* 0868 */ sw     $zero, 0x14($sp)
/* 086C */ lw     $t6, 0x0($t6)
/* 0870 */ sw     $zero, 0x18($sp)
/* 0874 */ lw     $a0, 0x30($sp)
/* 0878 */ lw     $t7, 0x0($t6)
/* 087C */ addiu  $a1, $zero, 0x1D3
/* 0880 */ addiu  $a2, $zero, 0x7F
/* 0884 */ lw     $t9, 0xC($t7)  # gDLL_amsfx[2]
/* 0888 */ addiu  $a3, $v0, 0xC
/* 088C */ jalr   $t9
/* 0890 */ nop
/* 0894 */ b      .L8D8
/* 0898 */ lw     $gp, 0x28($sp)
/* 089C */ mtc1   $at, $f6
.L8A0:
/* 08A0 */ nop
/* 08A4 */ c.le.s $f6, $f0
/* 08A8 */ nop
/* 08AC */ bc1fl  .L8DC
/* 08B0 */ lw     $ra, 0x2C($sp)
/* 08B4 */ lw     $t8, GOT_gDLL_amsfx($gp)
/* 08B8 */ lw     $t8, 0x0($t8)
/* 08BC */ lw     $t0, 0x0($t8)
/* 08C0 */ lw     $t9, 0x1C($t0)  # gDLL_amsfx[6]
/* 08C4 */ jalr   $t9
/* 08C8 */ nop
/* 08CC */ lw     $t1, 0x34($sp)
/* 08D0 */ lw     $gp, 0x28($sp)
/* 08D4 */ sw     $zero, 0xC($t1)
.L8D8:
/* 08D8 */ lw     $ra, 0x2C($sp)
.L8DC:
/* 08DC */ addiu  $sp, $sp, 0x30
/* 08E0 */ jr     $ra
/* 08E4 */ nop

# Empty; no callers.
glabel DIMLogFire_emptyUnused
/* 08E8 */ jr     $ra
/* 08EC */ nop

dll_rodata
ro_0:
    .word 0x461C4000  # 10000f
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
