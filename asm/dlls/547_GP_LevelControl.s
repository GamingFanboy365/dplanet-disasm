# DLL 547 (id 0x8152): GP_LevelControl (objects: GP_LevelControl)
# text 0x630, rodata 0x20, data 0x0, bss 0x0
.include "dll.inc"

dll_header 7, 1, 0
dll_ctor   GP_LevelControl_ctor
dll_dtor   GP_LevelControl_dtor
dll_export GP_LevelControl_setup  # 0
dll_export GP_LevelControl_control  # 1
dll_export GP_LevelControl_update  # 2
dll_export GP_LevelControl_print  # 3
dll_export GP_LevelControl_free  # 4
dll_export GP_LevelControl_getModelFlags  # 5
dll_export GP_LevelControl_getStateSize  # 6
dll_header_end

dll_got
got_import gDLL_gameplay, 0x10
got_import bitTableSet, 0x14
got_import objGetPlayer, 0x18
got_import trackGetMapAt, 0x1C
got_import gDLL_newday, 0x20
got_import bitTableGet, 0x24
got_import D_8008C958, 0x28
got_import gDLL_animseq, 0x2C
got_import objFindByPlacementId, 0x30
got_import vec3fDistanceSquared, 0x34
got_import objDrawModel, 0x38
got_import gDLL_amseq2, 0x3C
got_import envFxActionStart, 0x40
dll_gp_relocs
    .word GP_LevelControl_setup
    .word GP_LevelControl_control
    .word GP_LevelControl_print
    .word GP_LevelControl_enterMap
    .word GP_LevelControl_initSky
dll_data_relocs
dll_got_end

dll_text

glabel GP_LevelControl_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel GP_LevelControl_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel GP_LevelControl_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x28
/* 0028 */ sw     $a1, 0x2C($sp)
/* 002C */ or     $a1, $a0, $zero
/* 0030 */ sw     $ra, 0x1C($sp)
/* 0034 */ sw     $gp, 0x18($sp)
/* 0038 */ sw     $a0, 0x28($sp)
/* 003C */ sw     $a2, 0x30($sp)
/* 0040 */ lw     $v0, 0xB8($a1)
/* 0044 */ lw     $t6, GOT_gDLL_gameplay($gp)
/* 0048 */ sb     $zero, 0x4($v0)
/* 004C */ lw     $t6, 0x0($t6)
/* 0050 */ lb     $a0, 0xAC($a1)
/* 0054 */ sw     $v0, 0x24($sp)
/* 0058 */ lw     $t7, 0x0($t6)
/* 005C */ lw     $t9, 0x40($t7)  # gDLL_gameplay[15]
/* 0060 */ jalr   $t9
/* 0064 */ nop
/* 0068 */ addiu  $at, $zero, 0x1
/* 006C */ beq    $v0, $at, .L88
/* 0070 */ lw     $gp, 0x18($sp)
/* 0074 */ addiu  $at, $zero, 0x3
/* 0078 */ beq    $v0, $at, .LA4
/* 007C */ nop
/* 0080 */ b      .LBC
/* 0084 */ nop
.L88:
/* 0088 */ lw     $t9, GOT_bitTableSet($gp)
/* 008C */ addiu  $a0, $zero, 0x479
/* 0090 */ addiu  $a1, $zero, 0x1
/* 0094 */ jalr   $t9
/* 0098 */ nop
/* 009C */ b      .LBC
/* 00A0 */ lw     $gp, 0x18($sp)
.LA4:
/* 00A4 */ lw     $t9, GOT_bitTableSet($gp)
/* 00A8 */ addiu  $a0, $zero, 0x479
/* 00AC */ addiu  $a1, $zero, 0x1
/* 00B0 */ jalr   $t9
/* 00B4 */ nop
/* 00B8 */ lw     $gp, 0x18($sp)
.LBC:
/* 00BC */ lw     $t9, GOT_bitTableSet($gp)
/* 00C0 */ addiu  $a0, $zero, 0x5F3
/* 00C4 */ addiu  $a1, $zero, 0x1
/* 00C8 */ jalr   $t9
/* 00CC */ nop
/* 00D0 */ lw     $t0, 0x24($sp)
/* 00D4 */ lw     $gp, 0x18($sp)
/* 00D8 */ addiu  $t8, $zero, 0xFF
/* 00DC */ sb     $t8, 0x5($t0)
/* 00E0 */ lw     $ra, 0x1C($sp)
/* 00E4 */ addiu  $sp, $sp, 0x28
/* 00E8 */ jr     $ra
/* 00EC */ nop

# export 1
glabel GP_LevelControl_control
/* 00F0 */ lui    $gp, 0x0
/* 00F4 */ ori    $gp, $gp, 0x0
/* 00F8 */ nop
/* 00FC */ addiu  $sp, $sp, -0x40
/* 0100 */ sw     $ra, 0x1C($sp)
/* 0104 */ sw     $gp, 0x18($sp)
/* 0108 */ sw     $s0, 0x14($sp)
/* 010C */ sw     $a0, 0x40($sp)
/* 0110 */ lw     $t6, 0x40($sp)
/* 0114 */ lw     $t9, GOT_objGetPlayer($gp)
/* 0118 */ lw     $t7, 0xB8($t6)
/* 011C */ jalr   $t9
/* 0120 */ sw     $t7, 0x3C($sp)
/* 0124 */ lw     $t8, 0x3C($sp)
/* 0128 */ addiu  $at, $zero, 0x9
/* 012C */ lw     $gp, 0x18($sp)
/* 0130 */ lbu    $t9, 0x5($t8)
/* 0134 */ or     $s0, $v0, $zero
/* 0138 */ beq    $t9, $at, .L178
/* 013C */ nop
/* 0140 */ lw     $t9, GOT_trackGetMapAt($gp)
/* 0144 */ lwc1   $f12, 0xC($v0)
/* 0148 */ lwc1   $f14, 0x14($v0)
/* 014C */ jalr   $t9
/* 0150 */ nop
/* 0154 */ addiu  $at, $zero, 0x9
/* 0158 */ bne    $v0, $at, .L420
/* 015C */ lw     $gp, 0x18($sp)
/* 0160 */ lw     $t9, GOT_text($gp)
/* 0164 */ lw     $a0, 0x40($sp)
/* 0168 */ addiu  $t9, $t9, %lo(GP_LevelControl_enterMap)
/* 016C */ jalr   $t9
/* 0170 */ nop
/* 0174 */ lw     $gp, 0x18($sp)
.L178:
/* 0178 */ lw     $t9, GOT_trackGetMapAt($gp)
/* 017C */ lwc1   $f12, 0xC($s0)
/* 0180 */ lwc1   $f14, 0x14($s0)
/* 0184 */ jalr   $t9
/* 0188 */ nop
/* 018C */ lw     $gp, 0x18($sp)
/* 0190 */ lw     $t0, 0x3C($sp)
/* 0194 */ addiu  $a0, $sp, 0x38
/* 0198 */ lw     $t1, GOT_gDLL_newday($gp)
/* 019C */ sb     $v0, 0x5($t0)
/* 01A0 */ lw     $t1, 0x0($t1)
/* 01A4 */ lw     $t2, 0x0($t1)
/* 01A8 */ lw     $t9, 0x24($t2)  # gDLL_newday[8]
/* 01AC */ jalr   $t9
/* 01B0 */ nop
/* 01B4 */ bnez   $v0, .L32C
/* 01B8 */ lw     $gp, 0x18($sp)
/* 01BC */ lw     $t9, GOT_bitTableGet($gp)
/* 01C0 */ addiu  $a0, $zero, 0x643
/* 01C4 */ jalr   $t9
/* 01C8 */ nop
/* 01CC */ bnez   $v0, .L32C
/* 01D0 */ lw     $gp, 0x18($sp)
/* 01D4 */ lw     $t3, 0x68($s0)
/* 01D8 */ or     $a0, $s0, $zero
/* 01DC */ lw     $t4, 0x0($t3)
/* 01E0 */ lw     $t9, 0xB0($t4)
/* 01E4 */ jalr   $t9
/* 01E8 */ nop
/* 01EC */ bnez   $v0, .L32C
/* 01F0 */ lw     $gp, 0x18($sp)
/* 01F4 */ lw     $t5, 0x68($s0)
/* 01F8 */ or     $a0, $s0, $zero
/* 01FC */ addiu  $a1, $zero, 0xA
/* 0200 */ lw     $t6, 0x0($t5)
/* 0204 */ lw     $t9, 0x10C($t6)
/* 0208 */ jalr   $t9
/* 020C */ nop
/* 0210 */ beqz   $v0, .L228
/* 0214 */ lw     $gp, 0x18($sp)
/* 0218 */ lui    $at, 0x4120
/* 021C */ mtc1   $at, $f0
/* 0220 */ b      .L298
/* 0224 */ lui    $at, 0x4416
.L228:
/* 0228 */ lw     $t7, 0x68($s0)
/* 022C */ or     $a0, $s0, $zero
/* 0230 */ addiu  $a1, $zero, 0x2
/* 0234 */ lw     $t8, 0x0($t7)
/* 0238 */ lw     $t9, 0x10C($t8)
/* 023C */ jalr   $t9
/* 0240 */ nop
/* 0244 */ sltiu  $at, $v0, 0x5
/* 0248 */ beqz   $at, .L26C
/* 024C */ lw     $gp, 0x18($sp)
/* 0250 */ lw     $at, GOT_ro($gp)
/* 0254 */ sll    $t0, $v0, 2
/* 0258 */ addu   $at, $at, $t0
/* 025C */ lw     $t0, %lo(jtbl_0)($at)
/* 0260 */ addu   $t0, $t0, $gp
/* 0264 */ jr     $t0
/* 0268 */ nop
.L26C:
/* 026C */ lui    $at, 0x3F80
/* 0270 */ mtc1   $at, $f0
/* 0274 */ b      .L298
/* 0278 */ lui    $at, 0x4416
.L27C:
/* 027C */ lui    $at, 0x4000
/* 0280 */ mtc1   $at, $f0
/* 0284 */ b      .L298
/* 0288 */ lui    $at, 0x4416
.L28C:
/* 028C */ lw     $at, GOT_ro($gp)
/* 0290 */ lwc1   $f0, %lo(ro_14)($at)
/* 0294 */ lui    $at, 0x4416
.L298:
/* 0298 */ mtc1   $at, $f12
/* 029C */ lw     $at, GOT_D_8008C958($gp)
/* 02A0 */ lw     $v0, 0x3C($sp)
/* 02A4 */ lwc1   $f6, 0x0($at)
/* 02A8 */ lwc1   $f4, 0x0($v0)
/* 02AC */ mul.s  $f8, $f0, $f6
/* 02B0 */ add.s  $f10, $f4, $f8
/* 02B4 */ swc1   $f10, 0x0($v0)
/* 02B8 */ lwc1   $f2, 0x0($v0)
/* 02BC */ c.lt.s $f12, $f2
/* 02C0 */ nop
/* 02C4 */ bc1f   .L32C
/* 02C8 */ nop
/* 02CC */ sub.s  $f16, $f2, $f12
/* 02D0 */ addiu  $a0, $zero, 0x11
/* 02D4 */ swc1   $f16, 0x0($v0)
/* 02D8 */ lw     $t9, GOT_bitTableGet($gp)
/* 02DC */ jalr   $t9
/* 02E0 */ nop
/* 02E4 */ bnez   $v0, .L32C
/* 02E8 */ lw     $gp, 0x18($sp)
/* 02EC */ lw     $t9, GOT_bitTableSet($gp)
/* 02F0 */ addiu  $a0, $zero, 0x11
/* 02F4 */ addiu  $a1, $zero, 0x1
/* 02F8 */ jalr   $t9
/* 02FC */ nop
/* 0300 */ lw     $gp, 0x18($sp)
/* 0304 */ addiu  $a0, $zero, 0x9
/* 0308 */ or     $a1, $s0, $zero
/* 030C */ lw     $t1, GOT_gDLL_animseq($gp)
/* 0310 */ addiu  $a2, $zero, -0x1
/* 0314 */ lw     $t1, 0x0($t1)
/* 0318 */ lw     $t2, 0x0($t1)
/* 031C */ lw     $t9, 0x48($t2)  # gDLL_animseq[17]
/* 0320 */ jalr   $t9
/* 0324 */ nop
/* 0328 */ lw     $gp, 0x18($sp)
.L32C:
/* 032C */ lw     $t3, GOT_gDLL_gameplay($gp)
/* 0330 */ addiu  $a0, $zero, 0x9
/* 0334 */ lw     $t3, 0x0($t3)
/* 0338 */ lw     $t4, 0x0($t3)
/* 033C */ lw     $t9, 0x40($t4)  # gDLL_gameplay[15]
/* 0340 */ jalr   $t9
/* 0344 */ nop
/* 0348 */ addiu  $at, $zero, 0x2
/* 034C */ bne    $v0, $at, .L420
/* 0350 */ lw     $gp, 0x18($sp)
/* 0354 */ lw     $t9, GOT_objFindByPlacementId($gp)
/* 0358 */ lui    $a0, 0x3
/* 035C */ ori    $a0, $a0, 0x5138
/* 0360 */ jalr   $t9
/* 0364 */ nop
/* 0368 */ lw     $gp, 0x18($sp)
/* 036C */ lui    $a0, 0x3
/* 0370 */ or     $s0, $v0, $zero
/* 0374 */ lw     $t9, GOT_objFindByPlacementId($gp)
/* 0378 */ ori    $a0, $a0, 0x43B
/* 037C */ jalr   $t9
/* 0380 */ nop
/* 0384 */ beqz   $s0, .L420
/* 0388 */ lw     $gp, 0x18($sp)
/* 038C */ beql   $v0, $zero, .L424
/* 0390 */ lw     $ra, 0x1C($sp)
/* 0394 */ lw     $t9, GOT_vec3fDistanceSquared($gp)
/* 0398 */ addiu  $a0, $s0, 0x18
/* 039C */ addiu  $a1, $v0, 0x18
/* 03A0 */ jalr   $t9
/* 03A4 */ nop
/* 03A8 */ lui    $at, 0x4396
/* 03AC */ mtc1   $at, $f18
/* 03B0 */ lw     $gp, 0x18($sp)
/* 03B4 */ c.lt.s $f0, $f18
/* 03B8 */ nop
/* 03BC */ bc1fl  .L424
/* 03C0 */ lw     $ra, 0x1C($sp)
/* 03C4 */ lw     $t6, GOT_gDLL_gameplay($gp)
/* 03C8 */ lw     $t5, 0x40($sp)
/* 03CC */ addiu  $a1, $zero, 0x3
/* 03D0 */ lw     $t6, 0x0($t6)
/* 03D4 */ addiu  $a2, $zero, 0x1
/* 03D8 */ lb     $a0, 0xAC($t5)
/* 03DC */ lw     $t7, 0x0($t6)
/* 03E0 */ lw     $t9, 0x50($t7)  # gDLL_gameplay[19]
/* 03E4 */ jalr   $t9
/* 03E8 */ nop
/* 03EC */ lw     $gp, 0x18($sp)
/* 03F0 */ addiu  $a0, $zero, 0x478
/* 03F4 */ addiu  $a1, $zero, 0x1
/* 03F8 */ lw     $t9, GOT_bitTableSet($gp)
/* 03FC */ jalr   $t9
/* 0400 */ nop
/* 0404 */ lw     $gp, 0x18($sp)
/* 0408 */ addiu  $a0, $zero, 0x479
/* 040C */ addiu  $a1, $zero, 0x1
/* 0410 */ lw     $t9, GOT_bitTableSet($gp)
/* 0414 */ jalr   $t9
/* 0418 */ nop
/* 041C */ lw     $gp, 0x18($sp)
.L420:
/* 0420 */ lw     $ra, 0x1C($sp)
.L424:
/* 0424 */ lw     $s0, 0x14($sp)
/* 0428 */ addiu  $sp, $sp, 0x40
/* 042C */ jr     $ra
/* 0430 */ nop

# export 2
glabel GP_LevelControl_update
/* 0434 */ sw     $a0, 0x0($sp)
/* 0438 */ jr     $ra
/* 043C */ nop

# export 3
glabel GP_LevelControl_print
/* 0440 */ lui    $gp, 0x0
/* 0444 */ ori    $gp, $gp, 0x0
/* 0448 */ nop
/* 044C */ addiu  $sp, $sp, -0x28
/* 0450 */ sw     $ra, 0x24($sp)
/* 0454 */ sw     $gp, 0x20($sp)
/* 0458 */ lb     $t6, 0x3F($sp)
/* 045C */ lw     $t7, 0x38($sp)
/* 0460 */ lui    $at, 0x3F80
/* 0464 */ beql   $t6, $zero, .L488
/* 0468 */ lw     $ra, 0x24($sp)
/* 046C */ lw     $t9, GOT_objDrawModel($gp)
/* 0470 */ mtc1   $at, $f18
/* 0474 */ sw     $t7, 0x10($sp)
/* 0478 */ jalr   $t9
/* 047C */ swc1   $f18, 0x14($sp)
/* 0480 */ lw     $gp, 0x20($sp)
/* 0484 */ lw     $ra, 0x24($sp)
.L488:
/* 0488 */ addiu  $sp, $sp, 0x28
/* 048C */ jr     $ra
/* 0490 */ nop

# export 4
glabel GP_LevelControl_free
/* 0494 */ sw     $a0, 0x0($sp)
/* 0498 */ sw     $a1, 0x4($sp)
/* 049C */ jr     $ra
/* 04A0 */ nop

# export 5
glabel GP_LevelControl_getModelFlags
/* 04A4 */ sw     $a0, 0x0($sp)
/* 04A8 */ or     $v0, $zero, $zero
/* 04AC */ jr     $ra
/* 04B0 */ nop

# export 6
glabel GP_LevelControl_getStateSize
/* 04B4 */ sw     $a0, 0x0($sp)
/* 04B8 */ sw     $a1, 0x4($sp)
/* 04BC */ addiu  $v0, $zero, 0x8
/* 04C0 */ jr     $ra
/* 04C4 */ nop

# Starts music 0xEE and the sky; bit 0x773 in act 3.
glabel GP_LevelControl_enterMap
/* 04C8 */ lui    $gp, 0x0
/* 04CC */ ori    $gp, $gp, 0x0
/* 04D0 */ nop
/* 04D4 */ addiu  $sp, $sp, -0x30
/* 04D8 */ sw     $ra, 0x24($sp)
/* 04DC */ sw     $gp, 0x20($sp)
/* 04E0 */ sw     $a0, 0x30($sp)
/* 04E4 */ lw     $t6, GOT_gDLL_gameplay($gp)
/* 04E8 */ addiu  $a0, $zero, 0x9
/* 04EC */ lw     $t6, 0x0($t6)
/* 04F0 */ lw     $t7, 0x0($t6)
/* 04F4 */ lw     $t9, 0x40($t7)  # gDLL_gameplay[15]
/* 04F8 */ jalr   $t9
/* 04FC */ nop
/* 0500 */ lw     $gp, 0x20($sp)
/* 0504 */ sw     $v0, 0x2C($sp)
/* 0508 */ sw     $zero, 0x10($sp)
/* 050C */ lw     $t8, GOT_gDLL_amseq2($gp)
/* 0510 */ lw     $a0, 0x30($sp)
/* 0514 */ addiu  $a1, $zero, 0xEE
/* 0518 */ lw     $t8, 0x0($t8)
/* 051C */ or     $a2, $zero, $zero
/* 0520 */ or     $a3, $zero, $zero
/* 0524 */ lw     $t0, 0x0($t8)
/* 0528 */ lw     $t9, 0x4($t0)  # gDLL_amseq2[0]
/* 052C */ jalr   $t9
/* 0530 */ nop
/* 0534 */ lw     $gp, 0x20($sp)
/* 0538 */ lw     $a0, 0x30($sp)
/* 053C */ addiu  $a1, $zero, 0x1
/* 0540 */ lw     $t9, GOT_text($gp)
/* 0544 */ addiu  $t9, $t9, %lo(GP_LevelControl_initSky)
/* 0548 */ jalr   $t9
/* 054C */ nop
/* 0550 */ lw     $t1, 0x2C($sp)
/* 0554 */ addiu  $at, $zero, 0x3
/* 0558 */ lw     $gp, 0x20($sp)
/* 055C */ bnel   $t1, $at, .L580
/* 0560 */ lw     $ra, 0x24($sp)
/* 0564 */ lw     $t9, GOT_bitTableSet($gp)
/* 0568 */ addiu  $a0, $zero, 0x773
/* 056C */ addiu  $a1, $zero, 0x1
/* 0570 */ jalr   $t9
/* 0574 */ nop
/* 0578 */ lw     $gp, 0x20($sp)
/* 057C */ lw     $ra, 0x24($sp)
.L580:
/* 0580 */ addiu  $sp, $sp, 0x30
/* 0584 */ jr     $ra
/* 0588 */ nop

# Starts three sky effects.
glabel GP_LevelControl_initSky
/* 058C */ lui    $gp, 0x0
/* 0590 */ ori    $gp, $gp, 0x0
/* 0594 */ nop
/* 0598 */ addiu  $sp, $sp, -0x28
/* 059C */ sw     $ra, 0x1C($sp)
/* 05A0 */ sw     $gp, 0x18($sp)
/* 05A4 */ sw     $a0, 0x28($sp)
/* 05A8 */ sw     $a1, 0x2C($sp)
/* 05AC */ lw     $t9, GOT_objGetPlayer($gp)
/* 05B0 */ jalr   $t9
/* 05B4 */ nop
/* 05B8 */ lw     $gp, 0x18($sp)
/* 05BC */ sw     $v0, 0x24($sp)
/* 05C0 */ lw     $a0, 0x28($sp)
/* 05C4 */ lw     $t9, GOT_envFxActionStart($gp)
/* 05C8 */ or     $a1, $v0, $zero
/* 05CC */ addiu  $a2, $zero, 0x155
/* 05D0 */ jalr   $t9
/* 05D4 */ or     $a3, $zero, $zero
/* 05D8 */ lw     $gp, 0x18($sp)
/* 05DC */ lw     $a0, 0x28($sp)
/* 05E0 */ lw     $a1, 0x24($sp)
/* 05E4 */ lw     $t9, GOT_envFxActionStart($gp)
/* 05E8 */ addiu  $a2, $zero, 0x1E5
/* 05EC */ or     $a3, $zero, $zero
/* 05F0 */ jalr   $t9
/* 05F4 */ nop
/* 05F8 */ lw     $gp, 0x18($sp)
/* 05FC */ lw     $a0, 0x28($sp)
/* 0600 */ lw     $a1, 0x24($sp)
/* 0604 */ lw     $t9, GOT_envFxActionStart($gp)
/* 0608 */ addiu  $a2, $zero, 0x1E4
/* 060C */ or     $a3, $zero, $zero
/* 0610 */ jalr   $t9
/* 0614 */ nop
/* 0618 */ lw     $gp, 0x18($sp)
/* 061C */ lw     $ra, 0x1C($sp)
/* 0620 */ addiu  $sp, $sp, 0x28
/* 0624 */ jr     $ra
/* 0628 */ nop
/* 062C */ nop

dll_rodata
jtbl_0:
    .gpword .L26C
    .gpword .L27C
    .gpword .L27C
    .gpword .L27C
    .gpword .L28C
ro_14:
    .word 0x405554CA  # 3.3333f
    .word 0x00000000
    .word 0x00000000
