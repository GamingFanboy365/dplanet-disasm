# DLL 746 (id 0x8219): DR_Vines (objects: DR_Vines)
# text 0x6F0, rodata 0x10, data 0x0, bss 0x0
.include "dll.inc"

dll_header 7, 1, 0
dll_ctor   DR_Vines_ctor
dll_dtor   DR_Vines_dtor
dll_export DR_Vines_setup  # 0
dll_export DR_Vines_control  # 1
dll_export DR_Vines_update  # 2
dll_export DR_Vines_print  # 3
dll_export DR_Vines_free  # 4
dll_export DR_Vines_getModelFlags  # 5
dll_export DR_Vines_getStateSize  # 6
dll_header_end

dll_got
got_import objAddObjectType, 0x10
got_import objHitsOn, 0x14
got_import bitTableGet, 0x18
got_import objListRemove, 0x1C
got_import objHitsOff, 0x20
got_import menuSet, 0x24
got_import objGetSidekick, 0x28
got_import objGetPlayer, 0x2C
got_import vec3fDistanceSquared, 0x30
got_import D_8008C950, 0x34
got_import gDLL_amsfx, 0x38
got_import objFreeObject, 0x3C
got_import objGetHit, 0x40
got_import bitTableSet, 0x44
got_import objSetAttack, 0x48
got_import objDrawModel, 0x4C
got_import D_8008CA24, 0x50
got_import gDLL_partfx, 0x54
got_import mathRnd, 0x58
got_import objFreeObjectType, 0x5C
got_import menuUnset, 0x60
got_import objNewPlacement, 0x64
got_import objSetupObject, 0x68
dll_gp_relocs
    .word DR_Vines_setup
    .word DR_Vines_control
    .word DR_Vines_update
    .word DR_Vines_print
    .word DR_Vines_free
    .word DR_Vines_createLight
dll_data_relocs
dll_got_end

dll_text

glabel DR_Vines_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel DR_Vines_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel DR_Vines_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x28
/* 0028 */ sw     $s0, 0x14($sp)
/* 002C */ or     $s0, $a0, $zero
/* 0030 */ sw     $ra, 0x1C($sp)
/* 0034 */ sw     $gp, 0x18($sp)
/* 0038 */ sw     $a1, 0x2C($sp)
/* 003C */ sw     $a2, 0x30($sp)
/* 0040 */ lw     $t9, GOT_objAddObjectType($gp)
/* 0044 */ lw     $t6, 0xB8($s0)
/* 0048 */ or     $a0, $s0, $zero
/* 004C */ addiu  $a1, $zero, 0x33
/* 0050 */ jalr   $t9
/* 0054 */ sw     $t6, 0x24($sp)
/* 0058 */ lw     $gp, 0x18($sp)
/* 005C */ or     $a0, $s0, $zero
/* 0060 */ lw     $t9, GOT_objHitsOn($gp)
/* 0064 */ jalr   $t9
/* 0068 */ nop
/* 006C */ lw     $gp, 0x18($sp)
/* 0070 */ lw     $t7, 0x2C($sp)
/* 0074 */ lw     $t9, GOT_bitTableGet($gp)
/* 0078 */ lh     $a0, 0x1E($t7)
/* 007C */ jalr   $t9
/* 0080 */ nop
/* 0084 */ beqz   $v0, .LC0
/* 0088 */ lw     $gp, 0x18($sp)
/* 008C */ lh     $t8, 0x6($s0)
/* 0090 */ or     $a0, $s0, $zero
/* 0094 */ ori    $t9, $t8, 0x4000
/* 0098 */ sh     $t9, 0x6($s0)
/* 009C */ lw     $t9, GOT_objListRemove($gp)
/* 00A0 */ jalr   $t9
/* 00A4 */ nop
/* 00A8 */ lw     $gp, 0x18($sp)
/* 00AC */ or     $a0, $s0, $zero
/* 00B0 */ lw     $t9, GOT_objHitsOff($gp)
/* 00B4 */ jalr   $t9
/* 00B8 */ nop
/* 00BC */ lw     $gp, 0x18($sp)
.LC0:
/* 00C0 */ lw     $t0, 0x2C($sp)
/* 00C4 */ addiu  $a0, $zero, 0x35
/* 00C8 */ lb     $t1, 0x18($t0)
/* 00CC */ sll    $t2, $t1, 8
/* 00D0 */ sh     $t2, 0x0($s0)
/* 00D4 */ lw     $t9, GOT_menuSet($gp)
/* 00D8 */ jalr   $t9
/* 00DC */ nop
/* 00E0 */ lb     $t4, 0xAD($s0)
/* 00E4 */ lw     $t3, 0x7C($s0)
/* 00E8 */ lw     $t8, 0x24($sp)
/* 00EC */ sll    $t5, $t4, 2
/* 00F0 */ addu   $t6, $t3, $t5
/* 00F4 */ lw     $v1, 0x0($t6)
/* 00F8 */ lw     $gp, 0x18($sp)
/* 00FC */ lw     $a0, 0x0($v1)
/* 0100 */ lh     $t7, 0x62($a0)
/* 0104 */ sw     $t7, 0x4($t8)
/* 0108 */ lw     $ra, 0x1C($sp)
/* 010C */ lw     $s0, 0x14($sp)
/* 0110 */ jr     $ra
/* 0114 */ addiu  $sp, $sp, 0x28

# export 1
glabel DR_Vines_control
/* 0118 */ lui    $gp, 0x0
/* 011C */ ori    $gp, $gp, 0x0
/* 0120 */ nop
/* 0124 */ addiu  $sp, $sp, -0x30
/* 0128 */ sw     $s0, 0x14($sp)
/* 012C */ or     $s0, $a0, $zero
/* 0130 */ sw     $ra, 0x1C($sp)
/* 0134 */ sw     $gp, 0x18($sp)
/* 0138 */ lw     $t6, 0x4C($s0)
/* 013C */ lw     $t9, GOT_objGetSidekick($gp)
/* 0140 */ sw     $t6, 0x2C($sp)
/* 0144 */ lw     $t7, 0xB8($s0)
/* 0148 */ jalr   $t9
/* 014C */ sw     $t7, 0x24($sp)
/* 0150 */ beqz   $v0, .L1D4
/* 0154 */ lw     $gp, 0x18($sp)
/* 0158 */ lw     $t9, GOT_objGetPlayer($gp)
/* 015C */ sw     $v0, 0x28($sp)
/* 0160 */ jalr   $t9
/* 0164 */ nop
/* 0168 */ lw     $gp, 0x18($sp)
/* 016C */ addiu  $a0, $s0, 0x18
/* 0170 */ addiu  $a1, $v0, 0x18
/* 0174 */ lw     $t9, GOT_vec3fDistanceSquared($gp)
/* 0178 */ jalr   $t9
/* 017C */ nop
/* 0180 */ lw     $t8, 0x2C($sp)
/* 0184 */ lw     $gp, 0x18($sp)
/* 0188 */ lw     $a2, 0x28($sp)
/* 018C */ lh     $v0, 0x1C($t8)
/* 0190 */ multu  $v0, $v0
/* 0194 */ mflo   $t9
/* 0198 */ mtc1   $t9, $f4
/* 019C */ nop
/* 01A0 */ cvt.s.w $f6, $f4
/* 01A4 */ c.le.s $f0, $f6
/* 01A8 */ nop
/* 01AC */ bc1fl  .L1D8
/* 01B0 */ lbu    $v0, 0x36($s0)
/* 01B4 */ lw     $t0, 0x68($a2)
/* 01B8 */ or     $a0, $a2, $zero
/* 01BC */ addiu  $a1, $zero, 0x4
/* 01C0 */ lw     $t1, 0x0($t0)
/* 01C4 */ lw     $t9, 0x3C($t1)
/* 01C8 */ jalr   $t9
/* 01CC */ nop
/* 01D0 */ lw     $gp, 0x18($sp)
.L1D4:
/* 01D4 */ lbu    $v0, 0x36($s0)
.L1D8:
/* 01D8 */ slti   $at, $v0, 0xFF
/* 01DC */ beql   $at, $zero, .L280
/* 01E0 */ lw     $ra, 0x1C($sp)
/* 01E4 */ lw     $v1, GOT_D_8008C950($gp)
/* 01E8 */ lbu    $v1, 0x0($v1)
/* 01EC */ slt    $at, $v0, $v1
/* 01F0 */ beqz   $at, .L278
/* 01F4 */ subu   $t8, $v0, $v1
/* 01F8 */ lw     $t3, GOT_gDLL_amsfx($gp)
/* 01FC */ lw     $t2, 0x24($sp)
/* 0200 */ lw     $t3, 0x0($t3)
/* 0204 */ lw     $a0, 0x8($t2)
/* 0208 */ lw     $t4, 0x0($t3)
/* 020C */ lw     $t9, 0x1C($t4)  # gDLL_amsfx[6]
/* 0210 */ jalr   $t9
/* 0214 */ nop
/* 0218 */ lw     $gp, 0x18($sp)
/* 021C */ or     $a0, $s0, $zero
/* 0220 */ lw     $t9, GOT_objListRemove($gp)
/* 0224 */ jalr   $t9
/* 0228 */ nop
/* 022C */ lw     $gp, 0x18($sp)
/* 0230 */ or     $a0, $s0, $zero
/* 0234 */ lw     $t9, GOT_objHitsOff($gp)
/* 0238 */ jalr   $t9
/* 023C */ nop
/* 0240 */ lh     $t5, 0x6($s0)
/* 0244 */ lw     $gp, 0x18($sp)
/* 0248 */ sb     $zero, 0x36($s0)
/* 024C */ ori    $t6, $t5, 0x4000
/* 0250 */ sh     $t6, 0x6($s0)
/* 0254 */ lw     $t7, 0x24($sp)
/* 0258 */ lw     $a0, 0x0($t7)
/* 025C */ beql   $a0, $zero, .L280
/* 0260 */ lw     $ra, 0x1C($sp)
/* 0264 */ lw     $t9, GOT_objFreeObject($gp)
/* 0268 */ jalr   $t9
/* 026C */ nop
/* 0270 */ b      .L27C
/* 0274 */ lw     $gp, 0x18($sp)
.L278:
/* 0278 */ sb     $t8, 0x36($s0)
.L27C:
/* 027C */ lw     $ra, 0x1C($sp)
.L280:
/* 0280 */ lw     $s0, 0x14($sp)
/* 0284 */ addiu  $sp, $sp, 0x30
/* 0288 */ jr     $ra
/* 028C */ nop

# export 2
glabel DR_Vines_update
/* 0290 */ lui    $gp, 0x0
/* 0294 */ ori    $gp, $gp, 0x0
/* 0298 */ nop
/* 029C */ addiu  $sp, $sp, -0x40
/* 02A0 */ sw     $s0, 0x24($sp)
/* 02A4 */ or     $s0, $a0, $zero
/* 02A8 */ sw     $ra, 0x2C($sp)
/* 02AC */ sw     $gp, 0x28($sp)
/* 02B0 */ lw     $t6, 0x4C($s0)
/* 02B4 */ lw     $t9, GOT_objGetHit($gp)
/* 02B8 */ or     $a0, $s0, $zero
/* 02BC */ sw     $t6, 0x34($sp)
/* 02C0 */ lw     $t7, 0xB8($s0)
/* 02C4 */ or     $a1, $zero, $zero
/* 02C8 */ or     $a2, $zero, $zero
/* 02CC */ addiu  $a3, $sp, 0x38
/* 02D0 */ jalr   $t9
/* 02D4 */ sw     $t7, 0x30($sp)
/* 02D8 */ addiu  $at, $zero, 0x1A
/* 02DC */ bne    $v0, $at, .L394
/* 02E0 */ lw     $gp, 0x28($sp)
/* 02E4 */ lbu    $t8, 0x36($s0)
/* 02E8 */ addiu  $at, $zero, 0xFF
/* 02EC */ bnel   $t8, $at, .L398
/* 02F0 */ lw     $ra, 0x2C($sp)
/* 02F4 */ lw     $t9, 0x34($sp)
/* 02F8 */ addiu  $a1, $zero, 0x1
/* 02FC */ lh     $a0, 0x1E($t9)
/* 0300 */ lw     $t9, GOT_bitTableSet($gp)
/* 0304 */ jalr   $t9
/* 0308 */ nop
/* 030C */ lw     $gp, 0x28($sp)
/* 0310 */ sw     $zero, 0x10($sp)
/* 0314 */ sw     $zero, 0x14($sp)
/* 0318 */ lw     $t0, GOT_gDLL_amsfx($gp)
/* 031C */ sw     $zero, 0x18($sp)
/* 0320 */ lw     $a3, 0x30($sp)
/* 0324 */ lw     $t0, 0x0($t0)
/* 0328 */ or     $a0, $s0, $zero
/* 032C */ addiu  $a1, $zero, 0x85A
/* 0330 */ lw     $t1, 0x0($t0)
/* 0334 */ addiu  $a2, $zero, 0x7F
/* 0338 */ addiu  $a3, $a3, 0x8
/* 033C */ lw     $t9, 0xC($t1)  # gDLL_amsfx[2]
/* 0340 */ jalr   $t9
/* 0344 */ nop
/* 0348 */ lw     $gp, 0x28($sp)
/* 034C */ addiu  $t2, $zero, 0xFD
/* 0350 */ sb     $t2, 0x36($s0)
/* 0354 */ lw     $t9, GOT_objSetAttack($gp)
/* 0358 */ or     $a0, $s0, $zero
/* 035C */ addiu  $a1, $zero, 0xB
/* 0360 */ addiu  $a2, $zero, 0x1
/* 0364 */ jalr   $t9
/* 0368 */ or     $a3, $zero, $zero
/* 036C */ lw     $gp, 0x28($sp)
/* 0370 */ or     $a0, $s0, $zero
/* 0374 */ addiu  $a1, $zero, 0x25C
/* 0378 */ lw     $t9, GOT_text($gp)
/* 037C */ addiu  $t9, $t9, %lo(DR_Vines_createLight)
/* 0380 */ jalr   $t9
/* 0384 */ nop
/* 0388 */ lw     $t3, 0x30($sp)
/* 038C */ lw     $gp, 0x28($sp)
/* 0390 */ sw     $v0, 0x0($t3)
.L394:
/* 0394 */ lw     $ra, 0x2C($sp)
.L398:
/* 0398 */ lw     $s0, 0x24($sp)
/* 039C */ addiu  $sp, $sp, 0x40
/* 03A0 */ jr     $ra
/* 03A4 */ nop

# export 3
glabel DR_Vines_print
/* 03A8 */ lui    $gp, 0x0
/* 03AC */ ori    $gp, $gp, 0x0
/* 03B0 */ nop
/* 03B4 */ addiu  $sp, $sp, -0x70
/* 03B8 */ sw     $s0, 0x1C($sp)
/* 03BC */ or     $s0, $a0, $zero
/* 03C0 */ sw     $ra, 0x44($sp)
/* 03C4 */ sw     $fp, 0x40($sp)
/* 03C8 */ sw     $gp, 0x3C($sp)
/* 03CC */ sw     $s7, 0x38($sp)
/* 03D0 */ sw     $s6, 0x34($sp)
/* 03D4 */ sw     $s5, 0x30($sp)
/* 03D8 */ sw     $s4, 0x2C($sp)
/* 03DC */ sw     $s3, 0x28($sp)
/* 03E0 */ sw     $s2, 0x24($sp)
/* 03E4 */ sw     $s1, 0x20($sp)
/* 03E8 */ lb     $t6, 0x87($sp)
/* 03EC */ lw     $fp, 0xB8($s0)
/* 03F0 */ lw     $t7, 0x80($sp)
/* 03F4 */ beqz   $t6, .L544
/* 03F8 */ lui    $at, 0x3F80
/* 03FC */ lw     $t9, GOT_objDrawModel($gp)
/* 0400 */ mtc1   $at, $f4
/* 0404 */ or     $a0, $s0, $zero
/* 0408 */ sw     $t7, 0x10($sp)
/* 040C */ jalr   $t9
/* 0410 */ swc1   $f4, 0x14($sp)
/* 0414 */ lbu    $t8, 0x36($s0)
/* 0418 */ lw     $gp, 0x3C($sp)
/* 041C */ slti   $at, $t8, 0xFF
/* 0420 */ beql   $at, $zero, .L548
/* 0424 */ lw     $ra, 0x44($sp)
/* 0428 */ lw     $at, GOT_ro($gp)
/* 042C */ lwc1   $f6, 0xA8($s0)
/* 0430 */ lw     $s5, GOT_D_8008C950($gp)
/* 0434 */ lwc1   $f8, %lo(ro_0)($at)
/* 0438 */ lui    $s3, 0x20
/* 043C */ lbu    $t9, 0x0($s5)
/* 0440 */ mul.s  $f10, $f6, $f8
/* 0444 */ ori    $s3, $s3, 0x1
/* 0448 */ or     $s1, $zero, $zero
/* 044C */ addiu  $s6, $sp, 0x60
/* 0450 */ addiu  $s2, $sp, 0x54
/* 0454 */ blez   $t9, .L544
/* 0458 */ swc1   $f10, 0x5C($sp)
/* 045C */ lw     $s7, GOT_D_8008CA24($gp)
/* 0460 */ lw     $s4, GOT_gDLL_partfx($gp)
.L464:
/* 0464 */ lw     $t9, GOT_mathRnd($gp)
/* 0468 */ lw     $a1, 0x4($fp)
/* 046C */ or     $a0, $zero, $zero
/* 0470 */ jalr   $t9
/* 0474 */ addiu  $a1, $a1, -0x1
/* 0478 */ lw     $t0, 0x4($s7)
/* 047C */ lw     $gp, 0x3C($sp)
/* 0480 */ or     $a0, $s0, $zero
/* 0484 */ lw     $t1, 0x0($t0)
/* 0488 */ or     $a1, $v0, $zero
/* 048C */ or     $a2, $s6, $zero
/* 0490 */ lw     $t9, 0x34($t1)
/* 0494 */ jalr   $t9
/* 0498 */ nop
/* 049C */ lw     $t3, 0x0($s4)
/* 04A0 */ addiu  $t2, $zero, -0x1
/* 04A4 */ sw     $t2, 0x10($sp)
/* 04A8 */ sw     $zero, 0x14($sp)
/* 04AC */ lw     $t4, 0x0($t3)
/* 04B0 */ lw     $gp, 0x3C($sp)
/* 04B4 */ or     $a0, $s0, $zero
/* 04B8 */ lw     $t9, 0x8($t4)  # gDLL_partfx[1]
/* 04BC */ addiu  $a1, $zero, 0x672
/* 04C0 */ or     $a2, $s2, $zero
/* 04C4 */ jalr   $t9
/* 04C8 */ or     $a3, $s3, $zero
/* 04CC */ lw     $t6, 0x0($s4)
/* 04D0 */ addiu  $t5, $zero, -0x1
/* 04D4 */ sw     $t5, 0x10($sp)
/* 04D8 */ sw     $zero, 0x14($sp)
/* 04DC */ lw     $t7, 0x0($t6)
/* 04E0 */ lw     $gp, 0x3C($sp)
/* 04E4 */ or     $a0, $s0, $zero
/* 04E8 */ lw     $t9, 0x8($t7)  # gDLL_partfx[1]
/* 04EC */ addiu  $a1, $zero, 0x673
/* 04F0 */ or     $a2, $s2, $zero
/* 04F4 */ jalr   $t9
/* 04F8 */ or     $a3, $s3, $zero
/* 04FC */ lw     $t0, 0x0($s4)
/* 0500 */ addiu  $t8, $zero, -0x1
/* 0504 */ sw     $t8, 0x10($sp)
/* 0508 */ sw     $zero, 0x14($sp)
/* 050C */ lw     $t1, 0x0($t0)
/* 0510 */ lw     $gp, 0x3C($sp)
/* 0514 */ or     $a0, $s0, $zero
/* 0518 */ lw     $t9, 0x8($t1)  # gDLL_partfx[1]
/* 051C */ addiu  $a1, $zero, 0x674
/* 0520 */ or     $a2, $s2, $zero
/* 0524 */ jalr   $t9
/* 0528 */ or     $a3, $s3, $zero
/* 052C */ lbu    $t2, 0x0($s5)
/* 0530 */ addiu  $s1, $s1, 0x1
/* 0534 */ lw     $gp, 0x3C($sp)
/* 0538 */ slt    $at, $s1, $t2
/* 053C */ bnez   $at, .L464
/* 0540 */ nop
.L544:
/* 0544 */ lw     $ra, 0x44($sp)
.L548:
/* 0548 */ lw     $s0, 0x1C($sp)
/* 054C */ lw     $s1, 0x20($sp)
/* 0550 */ lw     $s2, 0x24($sp)
/* 0554 */ lw     $s3, 0x28($sp)
/* 0558 */ lw     $s4, 0x2C($sp)
/* 055C */ lw     $s5, 0x30($sp)
/* 0560 */ lw     $s6, 0x34($sp)
/* 0564 */ lw     $s7, 0x38($sp)
/* 0568 */ lw     $fp, 0x40($sp)
/* 056C */ jr     $ra
/* 0570 */ addiu  $sp, $sp, 0x70

# export 4
glabel DR_Vines_free
/* 0574 */ lui    $gp, 0x0
/* 0578 */ ori    $gp, $gp, 0x0
/* 057C */ nop
/* 0580 */ addiu  $sp, $sp, -0x28
/* 0584 */ sw     $ra, 0x1C($sp)
/* 0588 */ sw     $gp, 0x18($sp)
/* 058C */ sw     $a0, 0x28($sp)
/* 0590 */ sw     $a1, 0x2C($sp)
/* 0594 */ lw     $t6, 0x28($sp)
/* 0598 */ lw     $t7, GOT_gDLL_amsfx($gp)
/* 059C */ lw     $v1, 0xB8($t6)
/* 05A0 */ lw     $t7, 0x0($t7)
/* 05A4 */ lw     $a0, 0x8($v1)
/* 05A8 */ sw     $v1, 0x24($sp)
/* 05AC */ lw     $t8, 0x0($t7)
/* 05B0 */ lw     $t9, 0x24($t8)  # gDLL_amsfx[8]
/* 05B4 */ jalr   $t9
/* 05B8 */ nop
/* 05BC */ lw     $gp, 0x18($sp)
/* 05C0 */ beqz   $v0, .L5E8
/* 05C4 */ lw     $v1, 0x24($sp)
/* 05C8 */ lw     $t0, GOT_gDLL_amsfx($gp)
/* 05CC */ lw     $a0, 0x8($v1)
/* 05D0 */ lw     $t0, 0x0($t0)
/* 05D4 */ lw     $t1, 0x0($t0)
/* 05D8 */ lw     $t9, 0x1C($t1)  # gDLL_amsfx[6]
/* 05DC */ jalr   $t9
/* 05E0 */ nop
/* 05E4 */ lw     $gp, 0x18($sp)
.L5E8:
/* 05E8 */ lw     $t9, GOT_objFreeObjectType($gp)
/* 05EC */ lw     $a0, 0x28($sp)
/* 05F0 */ addiu  $a1, $zero, 0x33
/* 05F4 */ jalr   $t9
/* 05F8 */ nop
/* 05FC */ lw     $gp, 0x18($sp)
/* 0600 */ addiu  $a0, $zero, 0x35
/* 0604 */ lw     $t9, GOT_menuUnset($gp)
/* 0608 */ jalr   $t9
/* 060C */ nop
/* 0610 */ lw     $gp, 0x18($sp)
/* 0614 */ lw     $ra, 0x1C($sp)
/* 0618 */ addiu  $sp, $sp, 0x28
/* 061C */ jr     $ra
/* 0620 */ nop

# export 5
glabel DR_Vines_getModelFlags
/* 0624 */ sw     $a0, 0x0($sp)
/* 0628 */ or     $v0, $zero, $zero
/* 062C */ jr     $ra
/* 0630 */ nop

# export 6
glabel DR_Vines_getStateSize
/* 0634 */ sw     $a0, 0x0($sp)
/* 0638 */ sw     $a1, 0x4($sp)
/* 063C */ addiu  $v0, $zero, 0xC
/* 0640 */ jr     $ra
/* 0644 */ nop

# same code as DBbullet_createLight: creates an LFXEmitter (0x263)
glabel DR_Vines_createLight
/* 0648 */ lui    $gp, 0x0
/* 064C */ ori    $gp, $gp, 0x0
/* 0650 */ nop
/* 0654 */ addiu  $sp, $sp, -0x28
/* 0658 */ sw     $s0, 0x1C($sp)
/* 065C */ or     $s0, $a0, $zero
/* 0660 */ sw     $ra, 0x24($sp)
/* 0664 */ sw     $gp, 0x20($sp)
/* 0668 */ sw     $a1, 0x2C($sp)
/* 066C */ lw     $t9, GOT_objNewPlacement($gp)
/* 0670 */ addiu  $a0, $zero, 0x28
/* 0674 */ addiu  $a1, $zero, 0x263
/* 0678 */ jalr   $t9
/* 067C */ nop
/* 0680 */ lw     $gp, 0x20($sp)
/* 0684 */ addiu  $t6, $zero, 0x2
/* 0688 */ sb     $t6, 0x4($v0)
/* 068C */ lwc1   $f4, 0xC($s0)
/* 0690 */ addiu  $t8, $zero, -0x1
/* 0694 */ or     $a0, $v0, $zero
/* 0698 */ swc1   $f4, 0x8($v0)
/* 069C */ lwc1   $f6, 0x10($s0)
/* 06A0 */ addiu  $a1, $zero, 0x5
/* 06A4 */ addiu  $a3, $zero, -0x1
/* 06A8 */ swc1   $f6, 0xC($v0)
/* 06AC */ lwc1   $f8, 0x14($s0)
/* 06B0 */ swc1   $f8, 0x10($v0)
/* 06B4 */ lw     $t7, 0x2C($sp)
/* 06B8 */ sh     $t8, 0x22($v0)
/* 06BC */ sh     $t7, 0x1E($v0)
/* 06C0 */ lw     $t9, 0x30($s0)
/* 06C4 */ lb     $a2, 0xAC($s0)
/* 06C8 */ sw     $t9, 0x10($sp)
/* 06CC */ lw     $t9, GOT_objSetupObject($gp)
/* 06D0 */ jalr   $t9
/* 06D4 */ nop
/* 06D8 */ lw     $gp, 0x20($sp)
/* 06DC */ lw     $ra, 0x24($sp)
/* 06E0 */ lw     $s0, 0x1C($sp)
/* 06E4 */ addiu  $sp, $sp, 0x28
/* 06E8 */ jr     $ra
/* 06EC */ nop

dll_rodata
ro_0:
    .word 0x3CF5C28F  # 0.03f
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
