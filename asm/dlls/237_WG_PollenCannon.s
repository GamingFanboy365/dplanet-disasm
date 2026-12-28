# DLL 237 (id 0x801C): WG_PollenCannon (objects: WG_PollenCannon)
# text 0x1890, rodata 0x20, data 0x30, bss 0x20
.include "dll.inc"

dll_header 7, 1, 1
dll_ctor   WG_PollenCannon_ctor
dll_dtor   WG_PollenCannon_dtor
dll_export WG_PollenCannon_setup  # 0
dll_export WG_PollenCannon_control  # 1
dll_export WG_PollenCannon_update  # 2
dll_export WG_PollenCannon_print  # 3
dll_export WG_PollenCannon_free  # 4
dll_export WG_PollenCannon_getModelFlags  # 5
dll_export WG_PollenCannon_getStateSize  # 6
dll_header_end

dll_got
got_import gDLL_baddiecontrol, 0x10
got_import bzero, 0x14
got_import objSetAnim, 0x18
got_import objHitsOff, 0x1C
got_import sqrtf, 0x20
got_import arctan2f, 0x24
got_import objGetPlayer, 0x28
got_import gDLL_animseq, 0x2C
got_import D_8008C958, 0x30
got_import objAdvanceAnim, 0x34
got_import objFindJoint, 0x38
got_import vec3fDistance, 0x3C
got_import cosTable, 0x40
got_import sinTable, 0x44
got_import gDLL_amsfx, 0x48
got_import gDLL_partfx, 0x4C
got_import gDLL_objfsa, 0x50
got_import objDrawModel, 0x54
got_import objFreeObjectType, 0x58
got_import objFreeObject, 0x5C
got_import objNewPlacement, 0x60
got_import objSetupObject, 0x64
got_import objHitsOn, 0x68
got_import objSetAttack, 0x6C
got_import hitAddExtraObject, 0x70
got_import D_8008C950, 0x74
got_import objSendMessageToAll, 0x78
got_import bitTableSet, 0x7C
dll_gp_relocs
    .word WG_PollenCannon_initStates
    .word WG_PollenCannon_ctor
    .word WG_PollenCannon_setup
    .word WG_PollenCannon_calcLaunchAngle
    .word WG_PollenCannon_control
    .word WG_PollenCannon_print
    .word WG_PollenCannon_free
    .word WG_PollenCannon_firePollen
    .word WG_PollenCannon_stateWaitTarget
    .word WG_PollenCannon_stateFire
    .word WG_PollenCannon_stateReload
    .word WG_PollenCannon_stateDying
    .word WG_PollenCannon_stateDead
dll_data_relocs
dll_got_end

dll_text

# fills the table of the five state functions and the default logic state
glabel WG_PollenCannon_initStates
/* 0000 */ lui    $gp, 0x0
/* 0004 */ ori    $gp, $gp, 0x0
/* 0008 */ nop
/* 000C */ lw     $v0, GOT_bss($gp)
/* 0010 */ addiu  $v0, $v0, %lo(bss_0)
/* 0014 */ lw     $t6, GOT_text($gp)
/* 0018 */ lw     $t7, GOT_text($gp)
/* 001C */ lw     $t8, GOT_text($gp)
/* 0020 */ lw     $t9, GOT_text($gp)
/* 0024 */ lw     $t0, GOT_text($gp)
/* 0028 */ lw     $t1, GOT_text($gp)
/* 002C */ lw     $at, GOT_bss($gp)
/* 0030 */ addiu  $t6, $t6, %lo(WG_PollenCannon_stateWaitTarget)
/* 0034 */ addiu  $t7, $t7, %lo(WG_PollenCannon_stateFire)
/* 0038 */ addiu  $t8, $t8, %lo(WG_PollenCannon_stateReload)
/* 003C */ addiu  $t9, $t9, %lo(WG_PollenCannon_stateDying)
/* 0040 */ addiu  $t0, $t0, %lo(WG_PollenCannon_stateDead)
/* 0044 */ sw     $t6, 0x0($v0)
/* 0048 */ sw     $t7, 0x4($v0)
/* 004C */ sw     $t8, 0x8($v0)
/* 0050 */ sw     $t9, 0xC($v0)
/* 0054 */ sw     $t0, 0x10($v0)
/* 0058 */ addiu  $t1, $t1, %lo(WG_PollenCannon_stateEmpty)
/* 005C */ sw     $t1, %lo(bss_14)($at)
/* 0060 */ jr     $ra
/* 0064 */ nop

glabel WG_PollenCannon_ctor
/* 0068 */ lui    $gp, 0x0
/* 006C */ ori    $gp, $gp, 0x0
/* 0070 */ nop
/* 0074 */ addiu  $sp, $sp, -0x20
/* 0078 */ sw     $ra, 0x1C($sp)
/* 007C */ sw     $gp, 0x18($sp)
/* 0080 */ sw     $a0, 0x20($sp)
/* 0084 */ lw     $t9, GOT_text($gp)
/* 0088 */ addiu  $t9, $t9, %lo(WG_PollenCannon_initStates)
/* 008C */ jalr   $t9
/* 0090 */ nop
/* 0094 */ lw     $gp, 0x18($sp)
/* 0098 */ lw     $ra, 0x1C($sp)
/* 009C */ addiu  $sp, $sp, 0x20
/* 00A0 */ jr     $ra
/* 00A4 */ nop

glabel WG_PollenCannon_dtor
/* 00A8 */ sw     $a0, 0x0($sp)
/* 00AC */ jr     $ra
/* 00B0 */ nop

# export 0
glabel WG_PollenCannon_setup
/* 00B4 */ lui    $gp, 0x0
/* 00B8 */ ori    $gp, $gp, 0x0
/* 00BC */ nop
/* 00C0 */ addiu  $sp, $sp, -0x38
/* 00C4 */ sw     $s2, 0x2C($sp)
/* 00C8 */ or     $s2, $a0, $zero
/* 00CC */ sw     $ra, 0x34($sp)
/* 00D0 */ sw     $gp, 0x30($sp)
/* 00D4 */ sw     $s1, 0x28($sp)
/* 00D8 */ sw     $s0, 0x24($sp)
/* 00DC */ lw     $s0, 0xB8($s2)
/* 00E0 */ beqz   $a2, .LEC
/* 00E4 */ addiu  $v0, $zero, 0x6
/* 00E8 */ addiu  $v0, $zero, 0x7
.LEC:
/* 00EC */ lbu    $t6, 0x2B($a1)
/* 00F0 */ addiu  $t0, $zero, 0x1
/* 00F4 */ addiu  $t1, $zero, 0x108
/* 00F8 */ andi   $t7, $t6, 0x20
/* 00FC */ bnez   $t7, .L10C
/* 0100 */ lui    $at, 0x41A0
/* 0104 */ ori    $t8, $v0, 0x8
/* 0108 */ andi   $v0, $t8, 0xFF
.L10C:
/* 010C */ lw     $t2, GOT_gDLL_baddiecontrol($gp)
/* 0110 */ mtc1   $at, $f4
/* 0114 */ sw     $t0, 0x10($sp)
/* 0118 */ lw     $t2, 0x0($t2)
/* 011C */ sw     $t1, 0x14($sp)
/* 0120 */ sw     $v0, 0x18($sp)
/* 0124 */ swc1   $f4, 0x1C($sp)
/* 0128 */ lw     $t3, 0x0($t2)
/* 012C */ or     $a0, $s2, $zero
/* 0130 */ or     $a2, $s0, $zero
/* 0134 */ lw     $t9, 0x58($t3)  # gDLL_baddiecontrol[21]
/* 0138 */ addiu  $a3, $zero, 0x5
/* 013C */ jalr   $t9
/* 0140 */ nop
/* 0144 */ lw     $gp, 0x30($sp)
/* 0148 */ sw     $zero, 0xBC($s2)
/* 014C */ lw     $s1, 0x3F4($s0)
/* 0150 */ lw     $t9, GOT_bzero($gp)
/* 0154 */ addiu  $a1, $zero, 0x28
/* 0158 */ or     $a0, $s1, $zero
/* 015C */ jalr   $t9
/* 0160 */ nop
/* 0164 */ lw     $gp, 0x30($sp)
/* 0168 */ lbu    $t5, 0x6($s1)
/* 016C */ mtc1   $zero, $f0
/* 0170 */ sh     $zero, 0x1C($s1)
/* 0174 */ ori    $t6, $t5, 0x10
/* 0178 */ sb     $t6, 0x6($s1)
/* 017C */ sh     $zero, 0x1E($s1)
/* 0180 */ swc1   $f0, 0x0($s1)
/* 0184 */ lw     $t9, GOT_objSetAnim($gp)
/* 0188 */ mfc1   $a2, $f0
/* 018C */ or     $a0, $s2, $zero
/* 0190 */ or     $a1, $zero, $zero
/* 0194 */ jalr   $t9
/* 0198 */ or     $a3, $zero, $zero
/* 019C */ lw     $gp, 0x30($sp)
/* 01A0 */ lw     $t7, 0x0($s0)
/* 01A4 */ lui    $at, 0x100
/* 01A8 */ addiu  $t0, $zero, 0x6
/* 01AC */ or     $t8, $t7, $at
/* 01B0 */ sh     $zero, 0x26C($s0)
/* 01B4 */ sh     $zero, 0x268($s0)
/* 01B8 */ sw     $t8, 0x0($s0)
/* 01BC */ sb     $t0, 0x348($s0)
/* 01C0 */ sh     $zero, 0x3B6($s0)
/* 01C4 */ sb     $zero, 0x3B4($s0)
/* 01C8 */ sb     $zero, 0x25B($s0)
/* 01CC */ lw     $t9, GOT_objHitsOff($gp)
/* 01D0 */ or     $a0, $s2, $zero
/* 01D4 */ jalr   $t9
/* 01D8 */ nop
/* 01DC */ lw     $gp, 0x30($sp)
/* 01E0 */ lw     $ra, 0x34($sp)
/* 01E4 */ lw     $s0, 0x24($sp)
/* 01E8 */ lw     $s1, 0x28($sp)
/* 01EC */ lw     $s2, 0x2C($sp)
/* 01F0 */ jr     $ra
/* 01F4 */ addiu  $sp, $sp, 0x38

# same code as Caictua_calcLaunchAngle: angle for a throw to a point from distance, height, speed and gravity; lower or higher solution
glabel WG_PollenCannon_calcLaunchAngle
/* 01F8 */ lui    $gp, 0x0
/* 01FC */ ori    $gp, $gp, 0x0
/* 0200 */ nop
/* 0204 */ addiu  $sp, $sp, -0xA8
/* 0208 */ sdc1   $f24, 0x20($sp)
/* 020C */ sdc1   $f22, 0x18($sp)
/* 0210 */ sdc1   $f26, 0x28($sp)
/* 0214 */ sdc1   $f20, 0x10($sp)
/* 0218 */ mtc1   $a3, $f22
/* 021C */ mtc1   $a2, $f24
/* 0220 */ mov.s  $f20, $f12
/* 0224 */ mov.s  $f26, $f14
/* 0228 */ sw     $ra, 0x54($sp)
/* 022C */ sw     $gp, 0x50($sp)
/* 0230 */ sw     $s2, 0x4C($sp)
/* 0234 */ sw     $s1, 0x48($sp)
/* 0238 */ sw     $s0, 0x44($sp)
/* 023C */ sdc1   $f30, 0x38($sp)
/* 0240 */ sdc1   $f28, 0x30($sp)
/* 0244 */ sub.s  $f0, $f20, $f22
/* 0248 */ lwc1   $f4, 0xBC($sp)
/* 024C */ lw     $t9, GOT_sqrtf($gp)
/* 0250 */ or     $s2, $zero, $zero
/* 0254 */ sub.s  $f2, $f24, $f4
/* 0258 */ mul.s  $f6, $f0, $f0
/* 025C */ nop
/* 0260 */ mul.s  $f8, $f2, $f2
/* 0264 */ jalr   $t9
/* 0268 */ add.s  $f12, $f6, $f8
/* 026C */ lwc1   $f10, 0xB8($sp)
/* 0270 */ lwc1   $f14, 0xC4($sp)
/* 0274 */ lwc1   $f16, 0xC0($sp)
/* 0278 */ sub.s  $f30, $f10, $f26
/* 027C */ lw     $gp, 0x50($sp)
/* 0280 */ mov.s  $f24, $f0
/* 0284 */ mul.s  $f4, $f30, $f14
/* 0288 */ nop
/* 028C */ mul.s  $f6, $f16, $f16
/* 0290 */ add.s  $f18, $f4, $f6
/* 0294 */ mul.s  $f2, $f18, $f18
/* 0298 */ nop
/* 029C */ mul.s  $f20, $f30, $f30
/* 02A0 */ nop
/* 02A4 */ mul.s  $f8, $f14, $f14
/* 02A8 */ nop
/* 02AC */ mul.s  $f10, $f0, $f0
/* 02B0 */ add.s  $f4, $f10, $f20
/* 02B4 */ mul.s  $f12, $f8, $f4
/* 02B8 */ c.le.s $f12, $f2
/* 02BC */ sub.s  $f22, $f2, $f12
/* 02C0 */ bc1f   .L3A8
/* 02C4 */ nop
/* 02C8 */ lw     $t9, GOT_sqrtf($gp)
/* 02CC */ mov.s  $f12, $f22
/* 02D0 */ swc1   $f18, 0x6C($sp)
/* 02D4 */ jalr   $t9
/* 02D8 */ nop
/* 02DC */ addiu  $v1, $zero, 0x2
/* 02E0 */ lw     $gp, 0x50($sp)
/* 02E4 */ mov.s  $f26, $f0
/* 02E8 */ beqz   $v1, .L3A8
/* 02EC */ addiu  $s1, $zero, 0x1
/* 02F0 */ mul.s  $f6, $f24, $f24
/* 02F4 */ lui    $at, 0x3F80
/* 02F8 */ mtc1   $at, $f8
/* 02FC */ mtc1   $zero, $f28
/* 0300 */ div.s  $f10, $f20, $f6
/* 0304 */ add.s  $f0, $f10, $f8
/* 0308 */ add.s  $f4, $f0, $f0
/* 030C */ swc1   $f4, 0x5C($sp)
.L310:
/* 0310 */ beqz   $s1, .L320
/* 0314 */ lwc1   $f6, 0x6C($sp)
/* 0318 */ b      .L324
/* 031C */ mov.s  $f0, $f26
.L320:
/* 0320 */ neg.s  $f0, $f26
.L324:
/* 0324 */ add.s  $f10, $f0, $f6
/* 0328 */ lwc1   $f8, 0x5C($sp)
/* 032C */ sll    $t6, $s2, 1
/* 0330 */ div.s  $f12, $f10, $f8
/* 0334 */ c.le.s $f28, $f12
/* 0338 */ nop
/* 033C */ bc1fl  .L3A0
/* 0340 */ or     $v1, $s1, $zero
/* 0344 */ div.s  $f22, $f30, $f24
/* 0348 */ lwc1   $f18, 0xC4($sp)
/* 034C */ lw     $t9, GOT_sqrtf($gp)
/* 0350 */ addiu  $t7, $sp, 0x7C
/* 0354 */ mul.s  $f20, $f18, $f24
/* 0358 */ jalr   $t9
/* 035C */ addu   $s0, $t6, $t7
/* 0360 */ c.lt.s $f24, $f28
/* 0364 */ lw     $gp, 0x50($sp)
/* 0368 */ mov.s  $f14, $f0
/* 036C */ bc1fl  .L37C
/* 0370 */ add.s  $f10, $f14, $f14
/* 0374 */ neg.s  $f14, $f0
/* 0378 */ add.s  $f10, $f14, $f14
.L37C:
/* 037C */ mul.s  $f6, $f22, $f14
/* 0380 */ lw     $t9, GOT_arctan2f($gp)
/* 0384 */ div.s  $f8, $f20, $f10
/* 0388 */ jalr   $t9
/* 038C */ sub.s  $f12, $f6, $f8
/* 0390 */ lw     $gp, 0x50($sp)
/* 0394 */ sh     $v0, 0x0($s0)
/* 0398 */ addiu  $s2, $s2, 0x1
/* 039C */ or     $v1, $s1, $zero
.L3A0:
/* 03A0 */ bnez   $s1, .L310
/* 03A4 */ addiu  $s1, $s1, -0x1
.L3A8:
/* 03A8 */ addiu  $at, $zero, 0x1
/* 03AC */ beq    $s2, $at, .L42C
/* 03B0 */ ldc1   $f20, 0x10($sp)
/* 03B4 */ addiu  $at, $zero, 0x2
/* 03B8 */ bne    $s2, $at, .L434
/* 03BC */ addiu  $v0, $zero, 0x2000
/* 03C0 */ lh     $v0, 0x7E($sp)
/* 03C4 */ lh     $a0, 0x7C($sp)
/* 03C8 */ lw     $t8, 0xC8($sp)
/* 03CC */ lw     $t0, 0xC8($sp)
/* 03D0 */ slt    $at, $a0, $v0
/* 03D4 */ beqz   $at, .L404
/* 03D8 */ nop
/* 03DC */ beqz   $t8, .L3F4
/* 03E0 */ or     $v1, $a0, $zero
/* 03E4 */ sll    $v0, $v0, 16
/* 03E8 */ sra    $t9, $v0, 16
/* 03EC */ b      .L434
/* 03F0 */ or     $v0, $t9, $zero
.L3F4:
/* 03F4 */ sll    $v0, $v1, 16
/* 03F8 */ sra    $t9, $v0, 16
/* 03FC */ b      .L434
/* 0400 */ or     $v0, $t9, $zero
.L404:
/* 0404 */ beqz   $t0, .L41C
/* 0408 */ or     $v1, $v0, $zero
/* 040C */ sll    $v0, $a0, 16
/* 0410 */ sra    $t1, $v0, 16
/* 0414 */ b      .L434
/* 0418 */ or     $v0, $t1, $zero
.L41C:
/* 041C */ sll    $v0, $v1, 16
/* 0420 */ sra    $t1, $v0, 16
/* 0424 */ b      .L434
/* 0428 */ or     $v0, $t1, $zero
.L42C:
/* 042C */ b      .L434
/* 0430 */ lh     $v0, 0x7C($sp)
.L434:
/* 0434 */ lw     $ra, 0x54($sp)
/* 0438 */ ldc1   $f22, 0x18($sp)
/* 043C */ ldc1   $f24, 0x20($sp)
/* 0440 */ ldc1   $f26, 0x28($sp)
/* 0444 */ ldc1   $f28, 0x30($sp)
/* 0448 */ ldc1   $f30, 0x38($sp)
/* 044C */ lw     $s0, 0x44($sp)
/* 0450 */ lw     $s1, 0x48($sp)
/* 0454 */ lw     $s2, 0x4C($sp)
/* 0458 */ jr     $ra
/* 045C */ addiu  $sp, $sp, 0xA8

# export 1
glabel WG_PollenCannon_control
/* 0460 */ lui    $gp, 0x0
/* 0464 */ ori    $gp, $gp, 0x0
/* 0468 */ nop
/* 046C */ addiu  $sp, $sp, -0xC8
/* 0470 */ sw     $s0, 0x30($sp)
/* 0474 */ or     $s0, $a0, $zero
/* 0478 */ sw     $ra, 0x3C($sp)
/* 047C */ sw     $gp, 0x38($sp)
/* 0480 */ sw     $s1, 0x34($sp)
/* 0484 */ lw     $t7, GOT_data($gp)
/* 0488 */ addiu  $t6, $sp, 0xC0
/* 048C */ addiu  $t7, $t7, %lo(data_1C)
/* 0490 */ lw     $at, 0x0($t7)
/* 0494 */ lw     $t1, 0x4($t7)
/* 0498 */ sw     $at, 0x0($t6)
/* 049C */ sw     $t1, 0x4($t6)
/* 04A0 */ lw     $s1, 0xB8($s0)
/* 04A4 */ lw     $t9, GOT_objGetPlayer($gp)
/* 04A8 */ lw     $v1, 0x4C($s0)
/* 04AC */ lw     $t2, 0x3F4($s1)
/* 04B0 */ sw     $v1, 0xBC($sp)
/* 04B4 */ jalr   $t9
/* 04B8 */ sw     $t2, 0xB0($sp)
/* 04BC */ sw     $v0, 0xAC($sp)
/* 04C0 */ lw     $t3, 0xDC($s0)
/* 04C4 */ lw     $gp, 0x38($sp)
/* 04C8 */ lw     $v1, 0xBC($sp)
/* 04CC */ bnel   $t3, $zero, .LCE4
/* 04D0 */ lw     $ra, 0x3C($sp)
/* 04D4 */ lw     $t4, 0xE0($s0)
/* 04D8 */ bnez   $t4, .L52C
/* 04DC */ nop
/* 04E0 */ lwc1   $f4, 0x8($v1)
/* 04E4 */ lw     $t5, GOT_gDLL_animseq($gp)
/* 04E8 */ or     $a1, $s0, $zero
/* 04EC */ swc1   $f4, 0xC($s0)
/* 04F0 */ lwc1   $f6, 0xC($v1)
/* 04F4 */ addiu  $a2, $zero, -0x1
/* 04F8 */ swc1   $f6, 0x10($s0)
/* 04FC */ lwc1   $f8, 0x10($v1)
/* 0500 */ swc1   $f8, 0x14($s0)
/* 0504 */ lw     $t5, 0x0($t5)
/* 0508 */ lb     $a0, 0x2E($v1)
/* 050C */ lw     $t9, 0x0($t5)
/* 0510 */ lw     $t9, 0x48($t9)  # gDLL_animseq[17]
/* 0514 */ jalr   $t9
/* 0518 */ nop
/* 051C */ lw     $gp, 0x38($sp)
/* 0520 */ addiu  $t8, $zero, 0x1
/* 0524 */ b      .LCE0
/* 0528 */ sw     $t8, 0xE0($s0)
.L52C:
/* 052C */ lw     $t6, GOT_gDLL_baddiecontrol($gp)
/* 0530 */ or     $a0, $s0, $zero
/* 0534 */ or     $a1, $s1, $zero
/* 0538 */ lw     $t6, 0x0($t6)
/* 053C */ or     $a2, $zero, $zero
/* 0540 */ lw     $t7, 0x0($t6)
/* 0544 */ lw     $t9, 0x30($t7)  # gDLL_baddiecontrol[11]
/* 0548 */ jalr   $t9
/* 054C */ nop
/* 0550 */ beqz   $v0, .LCE0
/* 0554 */ lw     $gp, 0x38($sp)
/* 0558 */ lw     $t9, GOT_objAdvanceAnim($gp)
/* 055C */ lw     $t1, 0xB0($sp)
/* 0560 */ lw     $a2, GOT_D_8008C958($gp)
/* 0564 */ or     $a0, $s0, $zero
/* 0568 */ or     $a3, $zero, $zero
/* 056C */ lw     $a1, 0x0($t1)
/* 0570 */ jalr   $t9
/* 0574 */ lw     $a2, 0x0($a2)
/* 0578 */ lw     $gp, 0x38($sp)
/* 057C */ or     $a0, $s0, $zero
/* 0580 */ or     $a1, $zero, $zero
/* 0584 */ lw     $t9, GOT_objFindJoint($gp)
/* 0588 */ jalr   $t9
/* 058C */ nop
/* 0590 */ lw     $gp, 0x38($sp)
/* 0594 */ beqz   $v0, .L924
/* 0598 */ sw     $v0, 0x78($sp)
/* 059C */ lw     $t9, GOT_objGetPlayer($gp)
/* 05A0 */ jalr   $t9
/* 05A4 */ nop
/* 05A8 */ lw     $gp, 0x38($sp)
/* 05AC */ addiu  $a0, $s0, 0x18
/* 05B0 */ addiu  $a1, $v0, 0x18
/* 05B4 */ lw     $t9, GOT_vec3fDistance($gp)
/* 05B8 */ jalr   $t9
/* 05BC */ nop
/* 05C0 */ lui    $at, 0x4248
/* 05C4 */ mtc1   $at, $f10
/* 05C8 */ lw     $gp, 0x38($sp)
/* 05CC */ lw     $v0, 0xB0($sp)
/* 05D0 */ c.lt.s $f10, $f0
/* 05D4 */ nop
/* 05D8 */ bc1fl  .L928
/* 05DC */ lw     $v1, 0xAC($sp)
/* 05E0 */ lh     $t2, 0x1C($v0)
/* 05E4 */ addiu  $at, $zero, -0x8000
/* 05E8 */ lw     $t9, GOT_cosTable($gp)
/* 05EC */ addu   $t3, $t2, $at
/* 05F0 */ sh     $t3, 0x76($sp)
/* 05F4 */ lh     $a0, 0x1E($v0)
/* 05F8 */ jalr   $t9
/* 05FC */ sh     $a0, 0x74($sp)
/* 0600 */ lw     $gp, 0x38($sp)
/* 0604 */ swc1   $f0, 0x48($sp)
/* 0608 */ lh     $a0, 0x76($sp)
/* 060C */ lw     $t9, GOT_sinTable($gp)
/* 0610 */ jalr   $t9
/* 0614 */ nop
/* 0618 */ lwc1   $f4, 0x48($sp)
/* 061C */ lui    $at, 0x41E0
/* 0620 */ mtc1   $at, $f8
/* 0624 */ mul.s  $f6, $f0, $f4
/* 0628 */ lwc1   $f4, 0xC($s0)
/* 062C */ lw     $gp, 0x38($sp)
/* 0630 */ lh     $a0, 0x74($sp)
/* 0634 */ lw     $t9, GOT_sinTable($gp)
/* 0638 */ mul.s  $f10, $f6, $f8
/* 063C */ add.s  $f6, $f10, $f4
/* 0640 */ jalr   $t9
/* 0644 */ swc1   $f6, 0x70($sp)
/* 0648 */ lui    $at, 0x41E0
/* 064C */ mtc1   $at, $f8
/* 0650 */ lw     $gp, 0x38($sp)
/* 0654 */ lwc1   $f4, 0x10($s0)
/* 0658 */ mul.s  $f10, $f0, $f8
/* 065C */ lw     $t9, GOT_cosTable($gp)
/* 0660 */ lh     $a0, 0x74($sp)
/* 0664 */ add.s  $f6, $f10, $f4
/* 0668 */ jalr   $t9
/* 066C */ swc1   $f6, 0x6C($sp)
/* 0670 */ lw     $gp, 0x38($sp)
/* 0674 */ swc1   $f0, 0x48($sp)
/* 0678 */ lh     $a0, 0x76($sp)
/* 067C */ lw     $t9, GOT_cosTable($gp)
/* 0680 */ jalr   $t9
/* 0684 */ nop
/* 0688 */ lwc1   $f8, 0x48($sp)
/* 068C */ lui    $at, 0x41E0
/* 0690 */ mtc1   $at, $f4
/* 0694 */ mul.s  $f10, $f0, $f8
/* 0698 */ lwc1   $f8, 0x14($s0)
/* 069C */ lw     $v0, 0xAC($sp)
/* 06A0 */ lui    $at, 0x41C8
/* 06A4 */ lw     $gp, 0x38($sp)
/* 06A8 */ mul.s  $f6, $f10, $f4
/* 06AC */ lwc1   $f10, 0x70($sp)
/* 06B0 */ lwc1   $f4, 0xC($v0)
/* 06B4 */ lw     $t9, GOT_sqrtf($gp)
/* 06B8 */ sub.s  $f14, $f10, $f4
/* 06BC */ lwc1   $f4, 0x6C($sp)
/* 06C0 */ add.s  $f18, $f6, $f8
/* 06C4 */ mtc1   $at, $f8
/* 06C8 */ lwc1   $f6, 0x10($v0)
/* 06CC */ add.s  $f10, $f6, $f8
/* 06D0 */ mul.s  $f8, $f14, $f14
/* 06D4 */ lwc1   $f6, 0x14($v0)
/* 06D8 */ swc1   $f18, 0x68($sp)
/* 06DC */ swc1   $f14, 0x64($sp)
/* 06E0 */ sub.s  $f2, $f4, $f10
/* 06E4 */ sub.s  $f16, $f18, $f6
/* 06E8 */ mul.s  $f4, $f2, $f2
/* 06EC */ swc1   $f16, 0x5C($sp)
/* 06F0 */ mul.s  $f6, $f16, $f16
/* 06F4 */ add.s  $f10, $f8, $f4
/* 06F8 */ jalr   $t9
/* 06FC */ add.s  $f12, $f10, $f6
/* 0700 */ lui    $at, 0x3F80
/* 0704 */ mtc1   $at, $f12
/* 0708 */ lui    $at, 0x4220
/* 070C */ mtc1   $at, $f8
/* 0710 */ lw     $t4, 0xB0($sp)
/* 0714 */ lui    $at, 0x40A0
/* 0718 */ div.s  $f16, $f0, $f8
/* 071C */ mtc1   $at, $f0
/* 0720 */ lw     $gp, 0x38($sp)
/* 0724 */ lwc1   $f14, 0x5C($sp)
/* 0728 */ lh     $a0, 0x1C($t4)
/* 072C */ c.lt.s $f16, $f12
/* 0730 */ nop
/* 0734 */ bc1fl  .L744
/* 0738 */ c.lt.s $f0, $f16
/* 073C */ mov.s  $f16, $f12
/* 0740 */ c.lt.s $f0, $f16
.L744:
/* 0744 */ nop
/* 0748 */ bc1f   .L754
/* 074C */ nop
/* 0750 */ mov.s  $f16, $f0
.L754:
/* 0754 */ lw     $t9, GOT_arctan2f($gp)
/* 0758 */ lwc1   $f12, 0x64($sp)
/* 075C */ sh     $a0, 0x52($sp)
/* 0760 */ jalr   $t9
/* 0764 */ swc1   $f16, 0x54($sp)
/* 0768 */ lw     $t0, 0xB0($sp)
/* 076C */ lh     $a0, 0x52($sp)
/* 0770 */ lw     $gp, 0x38($sp)
/* 0774 */ lwc1   $f16, 0x54($sp)
/* 0778 */ sh     $v0, 0x1C($t0)
/* 077C */ lh     $t5, 0x1C($t0)
/* 0780 */ subu   $v1, $a0, $t5
/* 0784 */ bltz   $v1, .L794
/* 0788 */ negu   $a0, $v1
/* 078C */ b      .L794
/* 0790 */ or     $a0, $v1, $zero
.L794:
/* 0794 */ slti   $at, $a0, 0x51
/* 0798 */ bnel   $at, $zero, .L81C
/* 079C */ lw     $v0, 0xAC($sp)
/* 07A0 */ lw     $a0, 0x24($t0)
/* 07A4 */ beqz   $a0, .L7D8
/* 07A8 */ nop
/* 07AC */ lw     $t8, GOT_gDLL_amsfx($gp)
/* 07B0 */ swc1   $f16, 0x54($sp)
/* 07B4 */ lw     $t8, 0x0($t8)
/* 07B8 */ lw     $t6, 0x0($t8)
/* 07BC */ lw     $t9, 0x24($t6)  # gDLL_amsfx[8]
/* 07C0 */ jalr   $t9
/* 07C4 */ nop
/* 07C8 */ lw     $gp, 0x38($sp)
/* 07CC */ bnez   $v0, .L818
/* 07D0 */ lwc1   $f16, 0x54($sp)
/* 07D4 */ lw     $t0, 0xB0($sp)
.L7D8:
/* 07D8 */ lw     $t7, GOT_gDLL_amsfx($gp)
/* 07DC */ sw     $zero, 0x10($sp)
/* 07E0 */ sw     $zero, 0x14($sp)
/* 07E4 */ lw     $t7, 0x0($t7)
/* 07E8 */ sw     $zero, 0x18($sp)
/* 07EC */ swc1   $f16, 0x54($sp)
/* 07F0 */ lw     $t1, 0x0($t7)
/* 07F4 */ or     $a0, $s0, $zero
/* 07F8 */ addiu  $a1, $zero, 0xAFE
/* 07FC */ lw     $t9, 0xC($t1)  # gDLL_amsfx[2]
/* 0800 */ addiu  $a2, $zero, 0x7F
/* 0804 */ addiu  $a3, $t0, 0x24
/* 0808 */ jalr   $t9
/* 080C */ nop
/* 0810 */ lw     $gp, 0x38($sp)
/* 0814 */ lwc1   $f16, 0x54($sp)
.L818:
/* 0818 */ lw     $v0, 0xAC($sp)
.L81C:
/* 081C */ lui    $at, 0x41C8
/* 0820 */ mtc1   $at, $f10
/* 0824 */ lwc1   $f4, 0x10($v0)
/* 0828 */ lw     $a3, 0xC($v0)
/* 082C */ lw     $at, GOT_ro($gp)
/* 0830 */ add.s  $f6, $f4, $f10
/* 0834 */ lw     $t9, GOT_text($gp)
/* 0838 */ lwc1   $f4, %lo(ro_0)($at)
/* 083C */ lwc1   $f12, 0x70($sp)
/* 0840 */ swc1   $f6, 0x10($sp)
/* 0844 */ lwc1   $f8, 0x14($v0)
/* 0848 */ addiu  $t9, $t9, %lo(WG_PollenCannon_calcLaunchAngle)
/* 084C */ swc1   $f16, 0x54($sp)
/* 0850 */ sw     $zero, 0x20($sp)
/* 0854 */ swc1   $f16, 0x18($sp)
/* 0858 */ lwc1   $f14, 0x6C($sp)
/* 085C */ lw     $a2, 0x68($sp)
/* 0860 */ swc1   $f4, 0x1C($sp)
/* 0864 */ jalr   $t9
/* 0868 */ swc1   $f8, 0x14($sp)
/* 086C */ lw     $t2, 0xB0($sp)
/* 0870 */ lwc1   $f16, 0x54($sp)
/* 0874 */ sh     $v0, 0x50($sp)
/* 0878 */ lw     $gp, 0x38($sp)
/* 087C */ lh     $a0, 0x1C($t2)
/* 0880 */ swc1   $f16, 0x20($t2)
/* 0884 */ lw     $t9, GOT_sinTable($gp)
/* 0888 */ addiu  $a0, $a0, -0x4000
/* 088C */ sll    $t3, $a0, 16
/* 0890 */ addiu  $t5, $zero, 0x4000
/* 0894 */ sra    $a0, $t3, 16
/* 0898 */ subu   $t8, $t5, $v0
/* 089C */ sh     $t8, 0x74($sp)
/* 08A0 */ jalr   $t9
/* 08A4 */ sh     $a0, 0x76($sp)
/* 08A8 */ lh     $t6, 0x74($sp)
/* 08AC */ lw     $t9, 0x78($sp)
/* 08B0 */ lw     $gp, 0x38($sp)
/* 08B4 */ mtc1   $t6, $f10
/* 08B8 */ nop
/* 08BC */ cvt.s.w $f2, $f10
/* 08C0 */ mul.s  $f6, $f0, $f2
/* 08C4 */ trunc.w.s $f8, $f6
/* 08C8 */ mfc1   $t1, $f8
/* 08CC */ nop
/* 08D0 */ sh     $t1, 0x0($t9)
/* 08D4 */ lw     $t9, GOT_cosTable($gp)
/* 08D8 */ swc1   $f2, 0x44($sp)
/* 08DC */ lh     $a0, 0x76($sp)
/* 08E0 */ jalr   $t9
/* 08E4 */ nop
/* 08E8 */ lwc1   $f2, 0x44($sp)
/* 08EC */ lw     $t4, 0x78($sp)
/* 08F0 */ lw     $gp, 0x38($sp)
/* 08F4 */ mul.s  $f4, $f0, $f2
/* 08F8 */ trunc.w.s $f10, $f4
/* 08FC */ mfc1   $t3, $f10
/* 0900 */ nop
/* 0904 */ sh     $t3, 0x4($t4)
/* 0908 */ lw     $t5, 0xB0($sp)
/* 090C */ lh     $t8, 0x50($sp)
/* 0910 */ lh     $v0, 0x1E($t5)
/* 0914 */ subu   $t6, $t8, $v0
/* 0918 */ sra    $t7, $t6, 2
/* 091C */ addu   $t1, $v0, $t7
/* 0920 */ sh     $t1, 0x1E($t5)
.L924:
/* 0924 */ lw     $v1, 0xAC($sp)
.L928:
/* 0928 */ mtc1   $zero, $f6
/* 092C */ sw     $zero, 0x2C8($s1)
/* 0930 */ beqz   $v1, .L9E8
/* 0934 */ swc1   $f6, 0x2B8($s1)
/* 0938 */ lh     $v0, 0x26C($s1)
/* 093C */ addiu  $at, $zero, 0x3
/* 0940 */ beq    $v0, $at, .L9E8
/* 0944 */ addiu  $at, $zero, 0x4
/* 0948 */ beql   $v0, $at, .L9EC
/* 094C */ lbu    $t3, 0x3B0($s1)
/* 0950 */ lwc1   $f8, 0x18($v1)
/* 0954 */ lwc1   $f4, 0x18($s0)
/* 0958 */ lw     $t9, GOT_sqrtf($gp)
/* 095C */ sub.s  $f10, $f8, $f4
/* 0960 */ swc1   $f10, 0xA0($sp)
/* 0964 */ lwc1   $f8, 0x1C($s0)
/* 0968 */ lwc1   $f6, 0x1C($v1)
/* 096C */ sub.s  $f4, $f6, $f8
/* 0970 */ swc1   $f4, 0xA4($sp)
/* 0974 */ lwc1   $f6, 0x20($s0)
/* 0978 */ lwc1   $f10, 0x20($v1)
/* 097C */ lwc1   $f4, 0xA0($sp)
/* 0980 */ sub.s  $f8, $f10, $f6
/* 0984 */ mul.s  $f10, $f4, $f4
/* 0988 */ lwc1   $f6, 0xA4($sp)
/* 098C */ swc1   $f8, 0xA8($sp)
/* 0990 */ mul.s  $f8, $f6, $f6
/* 0994 */ lwc1   $f6, 0xA8($sp)
/* 0998 */ add.s  $f4, $f10, $f8
/* 099C */ mul.s  $f10, $f6, $f6
/* 09A0 */ jalr   $t9
/* 09A4 */ add.s  $f12, $f10, $f4
/* 09A8 */ lhu    $t9, 0x3E2($s1)
/* 09AC */ lw     $gp, 0x38($sp)
/* 09B0 */ lui    $at, 0x4F80
/* 09B4 */ mtc1   $t9, $f8
/* 09B8 */ lw     $t2, 0xAC($sp)
/* 09BC */ bgez   $t9, .L9D0
/* 09C0 */ cvt.s.w $f6, $f8
/* 09C4 */ mtc1   $at, $f10
/* 09C8 */ nop
/* 09CC */ add.s  $f6, $f6, $f10
.L9D0:
/* 09D0 */ c.lt.s $f0, $f6
/* 09D4 */ nop
/* 09D8 */ bc1fl  .L9EC
/* 09DC */ lbu    $t3, 0x3B0($s1)
/* 09E0 */ sw     $t2, 0x2C8($s1)
/* 09E4 */ swc1   $f0, 0x2B8($s1)
.L9E8:
/* 09E8 */ lbu    $t3, 0x3B0($s1)
.L9EC:
/* 09EC */ addiu  $t8, $zero, -0x1
/* 09F0 */ andi   $t4, $t3, 0x20
/* 09F4 */ bnez   $t4, .LA3C
/* 09F8 */ nop
/* 09FC */ sw     $t8, 0x10($sp)
/* 0A00 */ lh     $t6, 0x3A6($s1)
/* 0A04 */ lw     $t1, GOT_gDLL_baddiecontrol($gp)
/* 0A08 */ or     $a0, $s0, $zero
/* 0A0C */ sw     $t6, 0x14($sp)
/* 0A10 */ lh     $t7, 0x3A4($s1)
/* 0A14 */ lw     $t1, 0x0($t1)
/* 0A18 */ or     $a1, $s1, $zero
/* 0A1C */ sw     $t7, 0x18($sp)
/* 0A20 */ lw     $t5, 0x0($t1)
/* 0A24 */ addiu  $a2, $s1, 0x3B2
/* 0A28 */ addiu  $a3, $zero, -0x1
/* 0A2C */ lw     $t9, 0x3C($t5)  # gDLL_baddiecontrol[14]
/* 0A30 */ jalr   $t9
/* 0A34 */ nop
/* 0A38 */ lw     $gp, 0x38($sp)
.LA3C:
/* 0A3C */ lw     $t2, GOT_gDLL_baddiecontrol($gp)
/* 0A40 */ lh     $a3, 0x39E($s1)
/* 0A44 */ addiu  $a2, $s1, 0x34C
/* 0A48 */ lw     $t2, 0x0($t2)
/* 0A4C */ sw     $a2, 0x44($sp)
/* 0A50 */ sw     $zero, 0x1C($sp)
/* 0A54 */ sw     $zero, 0x18($sp)
/* 0A58 */ sw     $zero, 0x14($sp)
/* 0A5C */ sw     $zero, 0x10($sp)
/* 0A60 */ lw     $t3, 0x0($t2)
/* 0A64 */ or     $a0, $s0, $zero
/* 0A68 */ or     $a1, $s1, $zero
/* 0A6C */ lw     $t9, 0x54($t3)  # gDLL_baddiecontrol[20]
/* 0A70 */ jalr   $t9
/* 0A74 */ nop
/* 0A78 */ lb     $t4, 0x348($s1)
/* 0A7C */ lw     $gp, 0x38($sp)
/* 0A80 */ lw     $a2, 0x44($sp)
/* 0A84 */ blez   $t4, .LC04
/* 0A88 */ addiu  $t6, $s1, 0x3A8
/* 0A8C */ lw     $t1, GOT_gDLL_baddiecontrol($gp)
/* 0A90 */ lh     $a3, 0x39E($s1)
/* 0A94 */ lw     $t8, GOT_data($gp)
/* 0A98 */ lw     $t1, 0x0($t1)
/* 0A9C */ addiu  $t7, $sp, 0x88
/* 0AA0 */ addiu  $t8, $t8, %lo(data_0)
/* 0AA4 */ sw     $t8, 0x14($sp)
/* 0AA8 */ sw     $t7, 0x20($sp)
/* 0AAC */ sw     $t6, 0x1C($sp)
/* 0AB0 */ sw     $zero, 0x18($sp)
/* 0AB4 */ sw     $zero, 0x10($sp)
/* 0AB8 */ lw     $t5, 0x0($t1)
/* 0ABC */ or     $a0, $s0, $zero
/* 0AC0 */ or     $a1, $s1, $zero
/* 0AC4 */ lw     $t9, 0x50($t5)  # gDLL_baddiecontrol[19]
/* 0AC8 */ jalr   $t9
/* 0ACC */ nop
/* 0AD0 */ beqz   $v0, .LC54
/* 0AD4 */ lw     $gp, 0x38($sp)
/* 0AD8 */ lw     $t2, 0xAC($sp)
/* 0ADC */ lw     $a0, 0xC8($t2)
/* 0AE0 */ lw     $t3, 0x68($a0)
/* 0AE4 */ lw     $t4, 0x0($t3)
/* 0AE8 */ lw     $t9, 0x50($t4)
/* 0AEC */ jalr   $t9
/* 0AF0 */ nop
/* 0AF4 */ slti   $at, $v0, 0x4
/* 0AF8 */ lw     $gp, 0x38($sp)
/* 0AFC */ bnez   $at, .LB08
/* 0B00 */ or     $v1, $v0, $zero
/* 0B04 */ addiu  $v1, $zero, 0x3
.LB08:
/* 0B08 */ sll    $t8, $v1, 1
/* 0B0C */ addiu  $t6, $sp, 0xC0
/* 0B10 */ addu   $t0, $t8, $t6
/* 0B14 */ lh     $t7, 0x0($t0)
/* 0B18 */ lw     $t5, GOT_gDLL_partfx($gp)
/* 0B1C */ addiu  $t1, $zero, -0x1
/* 0B20 */ mtc1   $t7, $f4
/* 0B24 */ lw     $t5, 0x0($t5)
/* 0B28 */ sw     $t1, 0x10($sp)
/* 0B2C */ cvt.s.w $f8, $f4
/* 0B30 */ sw     $t0, 0x44($sp)
/* 0B34 */ sw     $zero, 0x14($sp)
/* 0B38 */ lui    $a3, 0x20
/* 0B3C */ ori    $a3, $a3, 0x1
/* 0B40 */ or     $a0, $s0, $zero
/* 0B44 */ swc1   $f8, 0x90($sp)
/* 0B48 */ lw     $t2, 0x0($t5)
/* 0B4C */ addiu  $a1, $zero, 0x323
/* 0B50 */ addiu  $a2, $sp, 0x88
/* 0B54 */ lw     $t9, 0x8($t2)  # gDLL_partfx[1]
/* 0B58 */ jalr   $t9
/* 0B5C */ nop
/* 0B60 */ lwc1   $f10, 0x94($sp)
/* 0B64 */ lwc1   $f6, 0xC($s0)
/* 0B68 */ lwc1   $f8, 0x98($sp)
/* 0B6C */ lw     $t0, 0x44($sp)
/* 0B70 */ sub.s  $f4, $f10, $f6
/* 0B74 */ lw     $gp, 0x38($sp)
/* 0B78 */ addiu  $v1, $zero, 0x3
/* 0B7C */ swc1   $f4, 0x94($sp)
/* 0B80 */ lwc1   $f10, 0x10($s0)
/* 0B84 */ lwc1   $f4, 0x9C($sp)
/* 0B88 */ sub.s  $f6, $f8, $f10
/* 0B8C */ swc1   $f6, 0x98($sp)
/* 0B90 */ lwc1   $f8, 0x14($s0)
/* 0B94 */ sub.s  $f10, $f4, $f8
/* 0B98 */ swc1   $f10, 0x9C($sp)
/* 0B9C */ lh     $t3, 0x0($t0)
/* 0BA0 */ mtc1   $t3, $f6
/* 0BA4 */ nop
/* 0BA8 */ cvt.s.w $f4, $f6
/* 0BAC */ swc1   $f4, 0x90($sp)
.LBB0:
/* 0BB0 */ lw     $t8, GOT_gDLL_partfx($gp)
/* 0BB4 */ addiu  $t4, $zero, -0x1
/* 0BB8 */ sw     $t4, 0x10($sp)
/* 0BBC */ lw     $t8, 0x0($t8)
/* 0BC0 */ sw     $zero, 0x14($sp)
/* 0BC4 */ sw     $v1, 0x84($sp)
/* 0BC8 */ lw     $t6, 0x0($t8)
/* 0BCC */ or     $a0, $s0, $zero
/* 0BD0 */ addiu  $a1, $zero, 0x324
/* 0BD4 */ lw     $t9, 0x8($t6)  # gDLL_partfx[1]
/* 0BD8 */ addiu  $a2, $sp, 0x88
/* 0BDC */ addiu  $a3, $zero, 0x2
/* 0BE0 */ jalr   $t9
/* 0BE4 */ nop
/* 0BE8 */ lw     $v1, 0x84($sp)
/* 0BEC */ lw     $gp, 0x38($sp)
/* 0BF0 */ or     $a0, $v1, $zero
/* 0BF4 */ bnez   $v1, .LBB0
/* 0BF8 */ addiu  $v1, $v1, -0x1
/* 0BFC */ b      .LC54
/* 0C00 */ nop
.LC04:
/* 0C04 */ lh     $v0, 0x26C($s1)
/* 0C08 */ addiu  $at, $zero, 0x4
/* 0C0C */ beq    $v0, $at, .LC54
/* 0C10 */ addiu  $at, $zero, 0x3
/* 0C14 */ beq    $v0, $at, .LC54
/* 0C18 */ nop
/* 0C1C */ lw     $t7, GOT_gDLL_objfsa($gp)
/* 0C20 */ or     $a0, $s0, $zero
/* 0C24 */ or     $a1, $s1, $zero
/* 0C28 */ lw     $t7, 0x0($t7)
/* 0C2C */ addiu  $a2, $zero, 0x3
/* 0C30 */ lw     $t1, 0x0($t7)
/* 0C34 */ lw     $t9, 0x14($t1)  # gDLL_objfsa[4]
/* 0C38 */ jalr   $t9
/* 0C3C */ nop
/* 0C40 */ lw     $t5, 0xB0($sp)
/* 0C44 */ lw     $gp, 0x38($sp)
/* 0C48 */ lbu    $t3, 0x6($t5)
/* 0C4C */ ori    $t4, $t3, 0x10
/* 0C50 */ sb     $t4, 0x6($t5)
.LC54:
/* 0C54 */ lw     $t8, GOT_gDLL_baddiecontrol($gp)
/* 0C58 */ or     $a0, $s0, $zero
/* 0C5C */ or     $a1, $s1, $zero
/* 0C60 */ lw     $t8, 0x0($t8)
/* 0C64 */ addiu  $a2, $zero, 0x0
/* 0C68 */ addiu  $a3, $zero, -0x1
/* 0C6C */ lw     $t6, 0x0($t8)
/* 0C70 */ lw     $t9, 0x2C($t6)  # gDLL_baddiecontrol[10]
/* 0C74 */ jalr   $t9
/* 0C78 */ nop
/* 0C7C */ lw     $gp, 0x38($sp)
/* 0C80 */ lw     $t7, 0xC0($s0)
/* 0C84 */ or     $a0, $s0, $zero
/* 0C88 */ lw     $t3, GOT_gDLL_objfsa($gp)
/* 0C8C */ lw     $t1, GOT_bss($gp)
/* 0C90 */ lw     $t2, GOT_bss($gp)
/* 0C94 */ sw     $t7, 0x3AC($s1)
/* 0C98 */ sw     $zero, 0xC0($s0)
/* 0C9C */ lw     $t3, 0x0($t3)
/* 0CA0 */ lw     $at, GOT_D_8008C958($gp)
/* 0CA4 */ addiu  $t1, $t1, %lo(bss_0)
/* 0CA8 */ addiu  $t2, $t2, %lo(bss_14)
/* 0CAC */ sw     $t2, 0x14($sp)
/* 0CB0 */ sw     $t1, 0x10($sp)
/* 0CB4 */ lw     $t4, 0x0($t3)
/* 0CB8 */ lwc1   $f0, 0x0($at)
/* 0CBC */ or     $a1, $s1, $zero
/* 0CC0 */ lw     $t9, 0x8($t4)  # gDLL_objfsa[1]
/* 0CC4 */ mfc1   $a2, $f0
/* 0CC8 */ mfc1   $a3, $f0
/* 0CCC */ jalr   $t9
/* 0CD0 */ nop
/* 0CD4 */ lw     $t5, 0x3AC($s1)
/* 0CD8 */ lw     $gp, 0x38($sp)
/* 0CDC */ sw     $t5, 0xC0($s0)
.LCE0:
/* 0CE0 */ lw     $ra, 0x3C($sp)
.LCE4:
/* 0CE4 */ lw     $s0, 0x30($sp)
/* 0CE8 */ lw     $s1, 0x34($sp)
/* 0CEC */ jr     $ra
/* 0CF0 */ addiu  $sp, $sp, 0xC8

# export 2
glabel WG_PollenCannon_update
/* 0CF4 */ sw     $a0, 0x0($sp)
/* 0CF8 */ jr     $ra
/* 0CFC */ nop

# export 3
glabel WG_PollenCannon_print
/* 0D00 */ lui    $gp, 0x0
/* 0D04 */ ori    $gp, $gp, 0x0
/* 0D08 */ nop
/* 0D0C */ addiu  $sp, $sp, -0x28
/* 0D10 */ sw     $ra, 0x24($sp)
/* 0D14 */ sw     $gp, 0x20($sp)
/* 0D18 */ lb     $t6, 0x3F($sp)
/* 0D1C */ beql   $t6, $zero, .LD54
/* 0D20 */ lw     $ra, 0x24($sp)
/* 0D24 */ lw     $t7, 0xDC($a0)
/* 0D28 */ lw     $t8, 0x38($sp)
/* 0D2C */ lui    $at, 0x3F80
/* 0D30 */ bnel   $t7, $zero, .LD54
/* 0D34 */ lw     $ra, 0x24($sp)
/* 0D38 */ lw     $t9, GOT_objDrawModel($gp)
/* 0D3C */ mtc1   $at, $f18
/* 0D40 */ sw     $t8, 0x10($sp)
/* 0D44 */ jalr   $t9
/* 0D48 */ swc1   $f18, 0x14($sp)
/* 0D4C */ lw     $gp, 0x20($sp)
/* 0D50 */ lw     $ra, 0x24($sp)
.LD54:
/* 0D54 */ addiu  $sp, $sp, 0x28
/* 0D58 */ jr     $ra
/* 0D5C */ nop

# export 4
glabel WG_PollenCannon_free
/* 0D60 */ lui    $gp, 0x0
/* 0D64 */ ori    $gp, $gp, 0x0
/* 0D68 */ nop
/* 0D6C */ addiu  $sp, $sp, -0x28
/* 0D70 */ sw     $ra, 0x1C($sp)
/* 0D74 */ sw     $gp, 0x18($sp)
/* 0D78 */ sw     $a1, 0x2C($sp)
/* 0D7C */ or     $a3, $a0, $zero
/* 0D80 */ lw     $t9, GOT_objFreeObjectType($gp)
/* 0D84 */ lw     $t6, 0xB8($a3)
/* 0D88 */ sw     $a3, 0x28($sp)
/* 0D8C */ or     $a0, $a3, $zero
/* 0D90 */ addiu  $a1, $zero, 0x4
/* 0D94 */ jalr   $t9
/* 0D98 */ sw     $t6, 0x24($sp)
/* 0D9C */ lw     $a3, 0x28($sp)
/* 0DA0 */ lw     $gp, 0x18($sp)
/* 0DA4 */ lw     $a0, 0xC8($a3)
/* 0DA8 */ beqz   $a0, .LDCC
/* 0DAC */ nop
/* 0DB0 */ lw     $t9, GOT_objFreeObject($gp)
/* 0DB4 */ sw     $a3, 0x28($sp)
/* 0DB8 */ jalr   $t9
/* 0DBC */ nop
/* 0DC0 */ lw     $a3, 0x28($sp)
/* 0DC4 */ lw     $gp, 0x18($sp)
/* 0DC8 */ sw     $zero, 0xC8($a3)
.LDCC:
/* 0DCC */ lw     $t7, GOT_gDLL_baddiecontrol($gp)
/* 0DD0 */ or     $a0, $a3, $zero
/* 0DD4 */ lw     $a1, 0x24($sp)
/* 0DD8 */ lw     $t7, 0x0($t7)
/* 0DDC */ addiu  $a2, $zero, 0x20
/* 0DE0 */ lw     $t8, 0x0($t7)
/* 0DE4 */ lw     $t9, 0x40($t8)  # gDLL_baddiecontrol[15]
/* 0DE8 */ jalr   $t9
/* 0DEC */ nop
/* 0DF0 */ lw     $gp, 0x18($sp)
/* 0DF4 */ lw     $ra, 0x1C($sp)
/* 0DF8 */ addiu  $sp, $sp, 0x28
/* 0DFC */ jr     $ra
/* 0E00 */ nop

# export 5
glabel WG_PollenCannon_getModelFlags
/* 0E04 */ sw     $a0, 0x0($sp)
/* 0E08 */ addiu  $v0, $zero, 0x9
/* 0E0C */ jr     $ra
/* 0E10 */ nop

# export 6
glabel WG_PollenCannon_getStateSize
/* 0E14 */ sw     $a0, 0x0($sp)
/* 0E18 */ sw     $a1, 0x4($sp)
/* 0E1C */ addiu  $v0, $zero, 0x424
/* 0E20 */ jr     $ra
/* 0E24 */ nop

# creates object 0x47B at the muzzle with the aimed speed and keeps its pointer
glabel WG_PollenCannon_firePollen
/* 0E28 */ lui    $gp, 0x0
/* 0E2C */ ori    $gp, $gp, 0x0
/* 0E30 */ nop
/* 0E34 */ addiu  $sp, $sp, -0x58
/* 0E38 */ sw     $s4, 0x40($sp)
/* 0E3C */ or     $s4, $a0, $zero
/* 0E40 */ sw     $ra, 0x54($sp)
/* 0E44 */ sw     $gp, 0x50($sp)
/* 0E48 */ sw     $s7, 0x4C($sp)
/* 0E4C */ sw     $s6, 0x48($sp)
/* 0E50 */ sw     $s5, 0x44($sp)
/* 0E54 */ sw     $s3, 0x3C($sp)
/* 0E58 */ sw     $s2, 0x38($sp)
/* 0E5C */ sw     $s1, 0x34($sp)
/* 0E60 */ sw     $s0, 0x30($sp)
/* 0E64 */ sdc1   $f22, 0x28($sp)
/* 0E68 */ sdc1   $f20, 0x20($sp)
/* 0E6C */ lw     $s1, 0x3F4($a1)
/* 0E70 */ addiu  $at, $zero, -0x8000
/* 0E74 */ or     $s5, $zero, $zero
/* 0E78 */ lh     $s3, 0x1C($s1)
/* 0E7C */ lbu    $t8, 0x6($s1)
/* 0E80 */ addiu  $s7, $zero, 0xFF
/* 0E84 */ addu   $s3, $s3, $at
/* 0E88 */ lui    $at, 0x41E0
/* 0E8C */ sll    $t6, $s3, 16
/* 0E90 */ andi   $t9, $t8, 0xFF1F
/* 0E94 */ mtc1   $at, $f22
/* 0E98 */ sra    $s3, $t6, 16
/* 0E9C */ addiu  $s6, $zero, 0x1
/* 0EA0 */ lh     $s2, 0x1E($s1)
/* 0EA4 */ sb     $t9, 0x6($s1)
.LEA8:
/* 0EA8 */ lw     $t9, GOT_objNewPlacement($gp)
/* 0EAC */ addiu  $a0, $zero, 0x24
/* 0EB0 */ addiu  $a1, $zero, 0x47B
/* 0EB4 */ jalr   $t9
/* 0EB8 */ nop
/* 0EBC */ lw     $gp, 0x50($sp)
/* 0EC0 */ or     $s0, $v0, $zero
/* 0EC4 */ or     $a0, $s2, $zero
/* 0EC8 */ lw     $t9, GOT_cosTable($gp)
/* 0ECC */ jalr   $t9
/* 0ED0 */ nop
/* 0ED4 */ lw     $gp, 0x50($sp)
/* 0ED8 */ mov.s  $f20, $f0
/* 0EDC */ or     $a0, $s3, $zero
/* 0EE0 */ lw     $t9, GOT_sinTable($gp)
/* 0EE4 */ jalr   $t9
/* 0EE8 */ nop
/* 0EEC */ mul.s  $f4, $f0, $f20
/* 0EF0 */ lwc1   $f8, 0xC($s4)
/* 0EF4 */ lw     $gp, 0x50($sp)
/* 0EF8 */ or     $a0, $s2, $zero
/* 0EFC */ mul.s  $f6, $f4, $f22
/* 0F00 */ add.s  $f10, $f6, $f8
/* 0F04 */ swc1   $f10, 0x8($s0)
/* 0F08 */ lw     $t9, GOT_sinTable($gp)
/* 0F0C */ jalr   $t9
/* 0F10 */ nop
/* 0F14 */ mul.s  $f16, $f0, $f22
/* 0F18 */ lwc1   $f18, 0x10($s4)
/* 0F1C */ lw     $gp, 0x50($sp)
/* 0F20 */ or     $a0, $s2, $zero
/* 0F24 */ add.s  $f4, $f16, $f18
/* 0F28 */ swc1   $f4, 0xC($s0)
/* 0F2C */ lw     $t9, GOT_cosTable($gp)
/* 0F30 */ jalr   $t9
/* 0F34 */ nop
/* 0F38 */ lw     $gp, 0x50($sp)
/* 0F3C */ mov.s  $f20, $f0
/* 0F40 */ or     $a0, $s3, $zero
/* 0F44 */ lw     $t9, GOT_cosTable($gp)
/* 0F48 */ jalr   $t9
/* 0F4C */ nop
/* 0F50 */ mul.s  $f6, $f0, $f20
/* 0F54 */ lwc1   $f10, 0x14($s4)
/* 0F58 */ lw     $gp, 0x50($sp)
/* 0F5C */ sb     $s6, 0x4($s0)
/* 0F60 */ sb     $s6, 0x5($s0)
/* 0F64 */ sb     $s7, 0x6($s0)
/* 0F68 */ sb     $s7, 0x7($s0)
/* 0F6C */ mul.s  $f8, $f6, $f22
/* 0F70 */ or     $a0, $s0, $zero
/* 0F74 */ addiu  $a1, $zero, 0x5
/* 0F78 */ addiu  $a2, $zero, -0x1
/* 0F7C */ addiu  $a3, $zero, -0x1
/* 0F80 */ add.s  $f16, $f8, $f10
/* 0F84 */ swc1   $f16, 0x10($s0)
/* 0F88 */ lw     $t9, GOT_objSetupObject($gp)
/* 0F8C */ sw     $zero, 0x10($sp)
/* 0F90 */ jalr   $t9
/* 0F94 */ nop
/* 0F98 */ lw     $gp, 0x50($sp)
/* 0F9C */ beqz   $v0, .L1074
/* 0FA0 */ or     $s0, $v0, $zero
/* 0FA4 */ lw     $t9, GOT_cosTable($gp)
/* 0FA8 */ or     $a0, $s2, $zero
/* 0FAC */ jalr   $t9
/* 0FB0 */ nop
/* 0FB4 */ lw     $gp, 0x50($sp)
/* 0FB8 */ mov.s  $f20, $f0
/* 0FBC */ or     $a0, $s3, $zero
/* 0FC0 */ lw     $t9, GOT_sinTable($gp)
/* 0FC4 */ jalr   $t9
/* 0FC8 */ nop
/* 0FCC */ mul.s  $f18, $f0, $f20
/* 0FD0 */ lwc1   $f4, 0x20($s1)
/* 0FD4 */ lw     $gp, 0x50($sp)
/* 0FD8 */ or     $a0, $s2, $zero
/* 0FDC */ mul.s  $f6, $f18, $f4
/* 0FE0 */ swc1   $f6, 0x24($s0)
/* 0FE4 */ lw     $t9, GOT_sinTable($gp)
/* 0FE8 */ jalr   $t9
/* 0FEC */ nop
/* 0FF0 */ lwc1   $f8, 0x20($s1)
/* 0FF4 */ lw     $gp, 0x50($sp)
/* 0FF8 */ or     $a0, $s2, $zero
/* 0FFC */ mul.s  $f10, $f0, $f8
/* 1000 */ swc1   $f10, 0x28($s0)
/* 1004 */ lw     $t9, GOT_cosTable($gp)
/* 1008 */ jalr   $t9
/* 100C */ nop
/* 1010 */ lw     $gp, 0x50($sp)
/* 1014 */ mov.s  $f20, $f0
/* 1018 */ or     $a0, $s3, $zero
/* 101C */ lw     $t9, GOT_cosTable($gp)
/* 1020 */ jalr   $t9
/* 1024 */ nop
/* 1028 */ mul.s  $f16, $f0, $f20
/* 102C */ lwc1   $f18, 0x20($s1)
/* 1030 */ lw     $gp, 0x50($sp)
/* 1034 */ sw     $s4, 0xC4($s0)
/* 1038 */ mul.s  $f4, $f16, $f18
/* 103C */ swc1   $f4, 0x2C($s0)
/* 1040 */ lhu    $t0, 0x6($s1)
/* 1044 */ srl    $t1, $t0, 13
/* 1048 */ sll    $t2, $t1, 2
/* 104C */ addu   $t3, $s1, $t2
/* 1050 */ sw     $s0, 0x8($t3)
/* 1054 */ lhu    $t4, 0x6($s1)
/* 1058 */ lbu    $t9, 0x6($s1)
/* 105C */ srl    $t5, $t4, 13
/* 1060 */ addiu  $t6, $t5, 0x1
/* 1064 */ sll    $t8, $t6, 5
/* 1068 */ andi   $t0, $t9, 0xFF1F
/* 106C */ or     $t1, $t8, $t0
/* 1070 */ sb     $t1, 0x6($s1)
.L1074:
/* 1074 */ or     $v0, $s5, $zero
/* 1078 */ bnez   $s5, .LEA8
/* 107C */ addiu  $s5, $s5, -0x1
/* 1080 */ lw     $ra, 0x54($sp)
/* 1084 */ ldc1   $f20, 0x20($sp)
/* 1088 */ ldc1   $f22, 0x28($sp)
/* 108C */ lw     $s0, 0x30($sp)
/* 1090 */ lw     $s1, 0x34($sp)
/* 1094 */ lw     $s2, 0x38($sp)
/* 1098 */ lw     $s3, 0x3C($sp)
/* 109C */ lw     $s4, 0x40($sp)
/* 10A0 */ lw     $s5, 0x44($sp)
/* 10A4 */ lw     $s6, 0x48($sp)
/* 10A8 */ lw     $s7, 0x4C($sp)
/* 10AC */ jr     $ra
/* 10B0 */ addiu  $sp, $sp, 0x58

# state 0: idle until a target is near and no earlier shot is counted
glabel WG_PollenCannon_stateWaitTarget
/* 10B4 */ lui    $gp, 0x0
/* 10B8 */ ori    $gp, $gp, 0x0
/* 10BC */ nop
/* 10C0 */ addiu  $sp, $sp, -0x28
/* 10C4 */ sw     $s0, 0x18($sp)
/* 10C8 */ or     $s0, $a0, $zero
/* 10CC */ sw     $ra, 0x24($sp)
/* 10D0 */ sw     $gp, 0x20($sp)
/* 10D4 */ sw     $s1, 0x1C($sp)
/* 10D8 */ sw     $a1, 0x2C($sp)
/* 10DC */ sw     $a2, 0x30($sp)
/* 10E0 */ lw     $v0, 0xB8($s0)
/* 10E4 */ lw     $t6, 0x2C($sp)
/* 10E8 */ lw     $s1, 0x3F4($v0)
/* 10EC */ sb     $zero, 0x341($t6)
/* 10F0 */ lw     $t7, 0x4($s1)
/* 10F4 */ sll    $t9, $t7, 19
/* 10F8 */ bgez   $t9, .L1144
/* 10FC */ nop
/* 1100 */ lbu    $t0, 0x6($s1)
/* 1104 */ mtc1   $zero, $f0
/* 1108 */ or     $a0, $s0, $zero
/* 110C */ andi   $t1, $t0, 0xFFEF
/* 1110 */ sb     $t1, 0x6($s1)
/* 1114 */ swc1   $f0, 0x0($s1)
/* 1118 */ lw     $t9, GOT_objSetAnim($gp)
/* 111C */ mfc1   $a2, $f0
/* 1120 */ or     $a1, $zero, $zero
/* 1124 */ jalr   $t9
/* 1128 */ or     $a3, $zero, $zero
/* 112C */ lw     $gp, 0x20($sp)
/* 1130 */ or     $a0, $s0, $zero
/* 1134 */ lw     $t9, GOT_objHitsOn($gp)
/* 1138 */ jalr   $t9
/* 113C */ nop
/* 1140 */ lw     $gp, 0x20($sp)
.L1144:
/* 1144 */ lw     $t9, GOT_objSetAttack($gp)
/* 1148 */ or     $a0, $s0, $zero
/* 114C */ addiu  $a1, $zero, 0xA
/* 1150 */ addiu  $a2, $zero, 0x1
/* 1154 */ jalr   $t9
/* 1158 */ addiu  $a3, $zero, -0x1
/* 115C */ lw     $t3, 0x54($s0)
/* 1160 */ lw     $gp, 0x20($sp)
/* 1164 */ addiu  $t2, $zero, 0xA
/* 1168 */ sb     $t2, 0x5D($t3)
/* 116C */ lw     $t5, 0x54($s0)
/* 1170 */ addiu  $t4, $zero, 0x1
/* 1174 */ or     $a0, $s0, $zero
/* 1178 */ sb     $t4, 0x5E($t5)
/* 117C */ lw     $t9, GOT_hitAddExtraObject($gp)
/* 1180 */ jalr   $t9
/* 1184 */ nop
/* 1188 */ lw     $t6, 0x2C($sp)
/* 118C */ lw     $gp, 0x20($sp)
/* 1190 */ lw     $t7, 0x2C8($t6)
/* 1194 */ beql   $t7, $zero, .L11E4
/* 1198 */ or     $v0, $zero, $zero
/* 119C */ lhu    $t8, 0x6($s1)
/* 11A0 */ srl    $t9, $t8, 13
/* 11A4 */ bnel   $t9, $zero, .L11E4
/* 11A8 */ or     $v0, $zero, $zero
/* 11AC */ lw     $t0, GOT_gDLL_objfsa($gp)
/* 11B0 */ or     $a0, $s0, $zero
/* 11B4 */ or     $a1, $t6, $zero
/* 11B8 */ lw     $t0, 0x0($t0)
/* 11BC */ addiu  $a2, $zero, 0x1
/* 11C0 */ lw     $t1, 0x0($t0)
/* 11C4 */ lw     $t9, 0x14($t1)  # gDLL_objfsa[4]
/* 11C8 */ jalr   $t9
/* 11CC */ nop
/* 11D0 */ lbu    $t3, 0x6($s1)
/* 11D4 */ lw     $gp, 0x20($sp)
/* 11D8 */ ori    $t4, $t3, 0x10
/* 11DC */ sb     $t4, 0x6($s1)
/* 11E0 */ or     $v0, $zero, $zero
.L11E4:
/* 11E4 */ lw     $ra, 0x24($sp)
/* 11E8 */ lw     $s0, 0x18($sp)
/* 11EC */ lw     $s1, 0x1C($sp)
/* 11F0 */ jr     $ra
/* 11F4 */ addiu  $sp, $sp, 0x28

# state 1: speeds up the animation, fires past 45 percent of it, then goes to state 2
glabel WG_PollenCannon_stateFire
/* 11F8 */ lui    $gp, 0x0
/* 11FC */ ori    $gp, $gp, 0x0
/* 1200 */ nop
/* 1204 */ addiu  $sp, $sp, -0x40
/* 1208 */ sw     $s0, 0x28($sp)
/* 120C */ or     $s0, $a0, $zero
/* 1210 */ sw     $ra, 0x34($sp)
/* 1214 */ sw     $gp, 0x30($sp)
/* 1218 */ sw     $s1, 0x2C($sp)
/* 121C */ sw     $a1, 0x44($sp)
/* 1220 */ sw     $a2, 0x48($sp)
/* 1224 */ lw     $t6, 0xB8($s0)
/* 1228 */ lw     $t9, 0x44($sp)
/* 122C */ addiu  $t8, $zero, 0x1
/* 1230 */ sw     $t6, 0x3C($sp)
/* 1234 */ lw     $s1, 0x3F4($t6)
/* 1238 */ sb     $t8, 0x341($t9)
/* 123C */ lw     $t0, 0x4($s1)
/* 1240 */ sll    $t2, $t0, 19
/* 1244 */ bgez   $t2, .L12D8
/* 1248 */ nop
/* 124C */ lbu    $t3, 0x6($s1)
/* 1250 */ lw     $at, GOT_ro($gp)
/* 1254 */ or     $a0, $s0, $zero
/* 1258 */ andi   $t5, $t3, 0xFFEF
/* 125C */ sb     $t5, 0x6($s1)
/* 1260 */ andi   $t6, $t5, 0xF7
/* 1264 */ sb     $t6, 0x6($s1)
/* 1268 */ lwc1   $f4, %lo(ro_4)($at)
/* 126C */ or     $a1, $zero, $zero
/* 1270 */ addiu  $a2, $zero, 0x0
/* 1274 */ swc1   $f4, 0x0($s1)
/* 1278 */ lw     $t9, GOT_objSetAnim($gp)
/* 127C */ or     $a3, $zero, $zero
/* 1280 */ jalr   $t9
/* 1284 */ nop
/* 1288 */ lw     $gp, 0x30($sp)
/* 128C */ or     $a0, $s0, $zero
/* 1290 */ lw     $t9, GOT_objHitsOn($gp)
/* 1294 */ jalr   $t9
/* 1298 */ nop
/* 129C */ lw     $gp, 0x30($sp)
/* 12A0 */ sw     $zero, 0x10($sp)
/* 12A4 */ sw     $zero, 0x14($sp)
/* 12A8 */ lw     $t7, GOT_gDLL_amsfx($gp)
/* 12AC */ sw     $zero, 0x18($sp)
/* 12B0 */ or     $a0, $s0, $zero
/* 12B4 */ lw     $t7, 0x0($t7)
/* 12B8 */ addiu  $a1, $zero, 0xAFD
/* 12BC */ addiu  $a2, $zero, 0x7F
/* 12C0 */ lw     $t8, 0x0($t7)
/* 12C4 */ or     $a3, $zero, $zero
/* 12C8 */ lw     $t9, 0xC($t8)  # gDLL_amsfx[2]
/* 12CC */ jalr   $t9
/* 12D0 */ nop
/* 12D4 */ lw     $gp, 0x30($sp)
.L12D8:
/* 12D8 */ lw     $at, GOT_ro($gp)
/* 12DC */ lwc1   $f6, 0x0($s1)
/* 12E0 */ or     $a0, $s0, $zero
/* 12E4 */ lwc1   $f8, %lo(ro_8)($at)
/* 12E8 */ addiu  $a1, $zero, 0xA
/* 12EC */ addiu  $a2, $zero, 0x1
/* 12F0 */ mul.s  $f10, $f6, $f8
/* 12F4 */ addiu  $a3, $zero, -0x1
/* 12F8 */ swc1   $f10, 0x0($s1)
/* 12FC */ lw     $t9, GOT_objSetAttack($gp)
/* 1300 */ jalr   $t9
/* 1304 */ nop
/* 1308 */ lw     $t1, 0x54($s0)
/* 130C */ lw     $gp, 0x30($sp)
/* 1310 */ addiu  $t0, $zero, 0xA
/* 1314 */ sb     $t0, 0x5D($t1)
/* 1318 */ lw     $t3, 0x54($s0)
/* 131C */ addiu  $t2, $zero, 0x1
/* 1320 */ or     $a0, $s0, $zero
/* 1324 */ sb     $t2, 0x5E($t3)
/* 1328 */ lw     $t9, GOT_hitAddExtraObject($gp)
/* 132C */ jalr   $t9
/* 1330 */ nop
/* 1334 */ lw     $gp, 0x30($sp)
/* 1338 */ lwc1   $f18, 0x98($s0)
/* 133C */ lw     $at, GOT_ro($gp)
/* 1340 */ lwc1   $f16, %lo(ro_C)($at)
/* 1344 */ c.lt.s $f16, $f18
/* 1348 */ nop
/* 134C */ bc1fl  .L13C8
/* 1350 */ lh     $t2, 0xA0($s0)
/* 1354 */ lw     $t4, 0x4($s1)
/* 1358 */ sll    $t6, $t4, 20
/* 135C */ bltzl  $t6, .L13C8
/* 1360 */ lh     $t2, 0xA0($s0)
/* 1364 */ lbu    $t8, 0x6($s1)
/* 1368 */ lw     $t0, GOT_gDLL_amsfx($gp)
/* 136C */ or     $a0, $s0, $zero
/* 1370 */ ori    $t9, $t8, 0x8
/* 1374 */ sb     $t9, 0x6($s1)
/* 1378 */ lw     $t0, 0x0($t0)
/* 137C */ sw     $zero, 0x18($sp)
/* 1380 */ sw     $zero, 0x14($sp)
/* 1384 */ sw     $zero, 0x10($sp)
/* 1388 */ lw     $t1, 0x0($t0)
/* 138C */ addiu  $a1, $zero, 0xAFC
/* 1390 */ addiu  $a2, $zero, 0x7F
/* 1394 */ lw     $t9, 0xC($t1)  # gDLL_amsfx[2]
/* 1398 */ or     $a3, $zero, $zero
/* 139C */ jalr   $t9
/* 13A0 */ nop
/* 13A4 */ lw     $gp, 0x30($sp)
/* 13A8 */ or     $a0, $s0, $zero
/* 13AC */ lw     $a1, 0x3C($sp)
/* 13B0 */ lw     $t9, GOT_text($gp)
/* 13B4 */ addiu  $t9, $t9, %lo(WG_PollenCannon_firePollen)
/* 13B8 */ jalr   $t9
/* 13BC */ nop
/* 13C0 */ lw     $gp, 0x30($sp)
/* 13C4 */ lh     $t2, 0xA0($s0)
.L13C8:
/* 13C8 */ lui    $at, 0x3F80
/* 13CC */ bnel   $t2, $zero, .L1424
/* 13D0 */ or     $v0, $zero, $zero
/* 13D4 */ mtc1   $at, $f4
/* 13D8 */ lwc1   $f6, 0x98($s0)
/* 13DC */ c.eq.s $f4, $f6
/* 13E0 */ nop
/* 13E4 */ bc1fl  .L1424
/* 13E8 */ or     $v0, $zero, $zero
/* 13EC */ lw     $t3, GOT_gDLL_objfsa($gp)
/* 13F0 */ or     $a0, $s0, $zero
/* 13F4 */ lw     $a1, 0x44($sp)
/* 13F8 */ lw     $t3, 0x0($t3)
/* 13FC */ addiu  $a2, $zero, 0x2
/* 1400 */ lw     $t4, 0x0($t3)
/* 1404 */ lw     $t9, 0x14($t4)  # gDLL_objfsa[4]
/* 1408 */ jalr   $t9
/* 140C */ nop
/* 1410 */ lbu    $t6, 0x6($s1)
/* 1414 */ lw     $gp, 0x30($sp)
/* 1418 */ ori    $t7, $t6, 0x10
/* 141C */ sb     $t7, 0x6($s1)
/* 1420 */ or     $v0, $zero, $zero
.L1424:
/* 1424 */ lw     $ra, 0x34($sp)
/* 1428 */ lw     $s0, 0x28($sp)
/* 142C */ lw     $s1, 0x2C($sp)
/* 1430 */ jr     $ra
/* 1434 */ addiu  $sp, $sp, 0x40

# state 2: waits 600 ticks, then back to state 0
glabel WG_PollenCannon_stateReload
/* 1438 */ lui    $gp, 0x0
/* 143C */ ori    $gp, $gp, 0x0
/* 1440 */ nop
/* 1444 */ addiu  $sp, $sp, -0x28
/* 1448 */ sw     $s0, 0x18($sp)
/* 144C */ or     $s0, $a0, $zero
/* 1450 */ sw     $ra, 0x24($sp)
/* 1454 */ sw     $gp, 0x20($sp)
/* 1458 */ sw     $s1, 0x1C($sp)
/* 145C */ sw     $a1, 0x2C($sp)
/* 1460 */ sw     $a2, 0x30($sp)
/* 1464 */ lw     $v0, 0xB8($s0)
/* 1468 */ lw     $t6, 0x2C($sp)
/* 146C */ addiu  $t2, $zero, 0x258
/* 1470 */ lw     $s1, 0x3F4($v0)
/* 1474 */ sb     $zero, 0x341($t6)
/* 1478 */ or     $a0, $s0, $zero
/* 147C */ lw     $t7, 0x4($s1)
/* 1480 */ sll    $t9, $t7, 19
/* 1484 */ bgez   $t9, .L14D0
/* 1488 */ nop
/* 148C */ lbu    $t0, 0x6($s1)
/* 1490 */ mtc1   $zero, $f0
/* 1494 */ sh     $t2, 0x4($s1)
/* 1498 */ andi   $t1, $t0, 0xFFEF
/* 149C */ sb     $t1, 0x6($s1)
/* 14A0 */ swc1   $f0, 0x0($s1)
/* 14A4 */ lw     $t9, GOT_objSetAnim($gp)
/* 14A8 */ mfc1   $a2, $f0
/* 14AC */ or     $a1, $zero, $zero
/* 14B0 */ jalr   $t9
/* 14B4 */ or     $a3, $zero, $zero
/* 14B8 */ lw     $gp, 0x20($sp)
/* 14BC */ or     $a0, $s0, $zero
/* 14C0 */ lw     $t9, GOT_objHitsOn($gp)
/* 14C4 */ jalr   $t9
/* 14C8 */ nop
/* 14CC */ lw     $gp, 0x20($sp)
.L14D0:
/* 14D0 */ lw     $t9, GOT_objSetAttack($gp)
/* 14D4 */ or     $a0, $s0, $zero
/* 14D8 */ addiu  $a1, $zero, 0xA
/* 14DC */ addiu  $a2, $zero, 0x1
/* 14E0 */ jalr   $t9
/* 14E4 */ addiu  $a3, $zero, -0x1
/* 14E8 */ lw     $t4, 0x54($s0)
/* 14EC */ lw     $gp, 0x20($sp)
/* 14F0 */ addiu  $t3, $zero, 0xA
/* 14F4 */ sb     $t3, 0x5D($t4)
/* 14F8 */ lw     $t6, 0x54($s0)
/* 14FC */ addiu  $t5, $zero, 0x1
/* 1500 */ or     $a0, $s0, $zero
/* 1504 */ sb     $t5, 0x5E($t6)
/* 1508 */ lw     $t9, GOT_hitAddExtraObject($gp)
/* 150C */ jalr   $t9
/* 1510 */ nop
/* 1514 */ lw     $gp, 0x20($sp)
/* 1518 */ lhu    $v1, 0x4($s1)
/* 151C */ lw     $v0, GOT_D_8008C950($gp)
/* 1520 */ lbu    $v0, 0x0($v0)
/* 1524 */ slt    $at, $v0, $v1
/* 1528 */ bnez   $at, .L1568
/* 152C */ subu   $t3, $v1, $v0
/* 1530 */ lw     $t7, GOT_gDLL_objfsa($gp)
/* 1534 */ or     $a0, $s0, $zero
/* 1538 */ lw     $a1, 0x2C($sp)
/* 153C */ lw     $t7, 0x0($t7)
/* 1540 */ or     $a2, $zero, $zero
/* 1544 */ lw     $t8, 0x0($t7)
/* 1548 */ lw     $t9, 0x14($t8)  # gDLL_objfsa[4]
/* 154C */ jalr   $t9
/* 1550 */ nop
/* 1554 */ lbu    $t1, 0x6($s1)
/* 1558 */ lw     $gp, 0x20($sp)
/* 155C */ ori    $t2, $t1, 0x10
/* 1560 */ b      .L156C
/* 1564 */ sb     $t2, 0x6($s1)
.L1568:
/* 1568 */ sh     $t3, 0x4($s1)
.L156C:
/* 156C */ or     $v0, $zero, $zero
/* 1570 */ lw     $ra, 0x24($sp)
/* 1574 */ lw     $s0, 0x18($sp)
/* 1578 */ lw     $s1, 0x1C($sp)
/* 157C */ jr     $ra
/* 1580 */ addiu  $sp, $sp, 0x28

# state 3: death animation with two sounds, hits off, then state 4
glabel WG_PollenCannon_stateDying
/* 1584 */ lui    $gp, 0x0
/* 1588 */ ori    $gp, $gp, 0x0
/* 158C */ nop
/* 1590 */ addiu  $sp, $sp, -0x38
/* 1594 */ sw     $s0, 0x28($sp)
/* 1598 */ or     $s0, $a0, $zero
/* 159C */ sw     $ra, 0x34($sp)
/* 15A0 */ sw     $gp, 0x30($sp)
/* 15A4 */ sw     $s1, 0x2C($sp)
/* 15A8 */ sw     $a1, 0x3C($sp)
/* 15AC */ sw     $a2, 0x40($sp)
/* 15B0 */ lw     $v0, 0xB8($s0)
/* 15B4 */ lw     $t6, 0x3C($sp)
/* 15B8 */ lw     $s1, 0x3F4($v0)
/* 15BC */ sb     $zero, 0x341($t6)
/* 15C0 */ lw     $t7, 0x4($s1)
/* 15C4 */ sll    $t8, $t7, 19
/* 15C8 */ srl    $t9, $t8, 31
/* 15CC */ beql   $t9, $zero, .L1694
/* 15D0 */ lw     $t6, 0x54($s0)
/* 15D4 */ lbu    $t0, 0x6($s1)
/* 15D8 */ lw     $at, GOT_ro($gp)
/* 15DC */ or     $a0, $s0, $zero
/* 15E0 */ andi   $t1, $t0, 0xFFEF
/* 15E4 */ sb     $t1, 0x6($s1)
/* 15E8 */ lwc1   $f4, %lo(ro_10)($at)
/* 15EC */ or     $a1, $zero, $zero
/* 15F0 */ addiu  $a2, $zero, 0x0
/* 15F4 */ swc1   $f4, 0x0($s1)
/* 15F8 */ lw     $t9, GOT_objSetAnim($gp)
/* 15FC */ or     $a3, $zero, $zero
/* 1600 */ jalr   $t9
/* 1604 */ nop
/* 1608 */ lw     $gp, 0x30($sp)
/* 160C */ sw     $zero, 0x10($sp)
/* 1610 */ sw     $zero, 0x14($sp)
/* 1614 */ lw     $t2, GOT_gDLL_amsfx($gp)
/* 1618 */ sw     $zero, 0x18($sp)
/* 161C */ or     $a0, $s0, $zero
/* 1620 */ lw     $t2, 0x0($t2)
/* 1624 */ addiu  $a1, $zero, 0xB00
/* 1628 */ addiu  $a2, $zero, 0x7F
/* 162C */ lw     $t3, 0x0($t2)
/* 1630 */ or     $a3, $zero, $zero
/* 1634 */ lw     $t9, 0xC($t3)  # gDLL_amsfx[2]
/* 1638 */ jalr   $t9
/* 163C */ nop
/* 1640 */ lw     $gp, 0x30($sp)
/* 1644 */ sw     $zero, 0x10($sp)
/* 1648 */ sw     $zero, 0x14($sp)
/* 164C */ lw     $t4, GOT_gDLL_amsfx($gp)
/* 1650 */ sw     $zero, 0x18($sp)
/* 1654 */ or     $a0, $s0, $zero
/* 1658 */ lw     $t4, 0x0($t4)
/* 165C */ addiu  $a1, $zero, 0xAFD
/* 1660 */ addiu  $a2, $zero, 0x7F
/* 1664 */ lw     $t5, 0x0($t4)
/* 1668 */ or     $a3, $zero, $zero
/* 166C */ lw     $t9, 0xC($t5)  # gDLL_amsfx[2]
/* 1670 */ jalr   $t9
/* 1674 */ nop
/* 1678 */ lw     $gp, 0x30($sp)
/* 167C */ or     $a0, $s0, $zero
/* 1680 */ lw     $t9, GOT_objHitsOff($gp)
/* 1684 */ jalr   $t9
/* 1688 */ nop
/* 168C */ lw     $gp, 0x30($sp)
/* 1690 */ lw     $t6, 0x54($s0)
.L1694:
/* 1694 */ lui    $at, 0x3F80
/* 1698 */ sb     $zero, 0x5E($t6)
/* 169C */ lh     $t7, 0xA0($s0)
/* 16A0 */ bnel   $t7, $zero, .L16F8
/* 16A4 */ or     $v0, $zero, $zero
/* 16A8 */ mtc1   $at, $f6
/* 16AC */ lwc1   $f8, 0x98($s0)
/* 16B0 */ c.eq.s $f6, $f8
/* 16B4 */ nop
/* 16B8 */ bc1fl  .L16F8
/* 16BC */ or     $v0, $zero, $zero
/* 16C0 */ lw     $t8, GOT_gDLL_objfsa($gp)
/* 16C4 */ or     $a0, $s0, $zero
/* 16C8 */ lw     $a1, 0x3C($sp)
/* 16CC */ lw     $t8, 0x0($t8)
/* 16D0 */ addiu  $a2, $zero, 0x4
/* 16D4 */ lw     $t0, 0x0($t8)
/* 16D8 */ lw     $t9, 0x14($t0)  # gDLL_objfsa[4]
/* 16DC */ jalr   $t9
/* 16E0 */ nop
/* 16E4 */ lbu    $t2, 0x6($s1)
/* 16E8 */ lw     $gp, 0x30($sp)
/* 16EC */ ori    $t3, $t2, 0x10
/* 16F0 */ sb     $t3, 0x6($s1)
/* 16F4 */ or     $v0, $zero, $zero
.L16F8:
/* 16F8 */ lw     $ra, 0x34($sp)
/* 16FC */ lw     $s0, 0x28($sp)
/* 1700 */ lw     $s1, 0x2C($sp)
/* 1704 */ jr     $ra
/* 1708 */ addiu  $sp, $sp, 0x38

# state 4: drops its item, fades out, sets its bit and deletes itself
glabel WG_PollenCannon_stateDead
/* 170C */ lui    $gp, 0x0
/* 1710 */ ori    $gp, $gp, 0x0
/* 1714 */ nop
/* 1718 */ addiu  $sp, $sp, -0x38
/* 171C */ sw     $s0, 0x1C($sp)
/* 1720 */ or     $s0, $a0, $zero
/* 1724 */ sw     $ra, 0x24($sp)
/* 1728 */ sw     $gp, 0x20($sp)
/* 172C */ sw     $a1, 0x3C($sp)
/* 1730 */ sw     $a2, 0x40($sp)
/* 1734 */ lw     $v1, 0xB8($s0)
/* 1738 */ lw     $t6, 0x4C($s0)
/* 173C */ lw     $t7, 0x3C($sp)
/* 1740 */ lw     $v0, 0x3F4($v1)
/* 1744 */ sw     $t6, 0x2C($sp)
/* 1748 */ sb     $zero, 0x341($t7)
/* 174C */ lw     $t8, 0x4($v0)
/* 1750 */ or     $a0, $zero, $zero
/* 1754 */ sll    $t9, $t8, 19
/* 1758 */ bgezl  $t9, .L17F8
/* 175C */ lw     $t0, 0x54($s0)
/* 1760 */ lbu    $t1, 0x6($v0)
/* 1764 */ addiu  $a1, $zero, 0x3
/* 1768 */ or     $a2, $s0, $zero
/* 176C */ andi   $t2, $t1, 0xFFEF
/* 1770 */ sb     $t2, 0x6($v0)
/* 1774 */ lw     $t9, GOT_objSendMessageToAll($gp)
/* 1778 */ sw     $v1, 0x34($sp)
/* 177C */ sw     $s0, 0x10($sp)
/* 1780 */ jalr   $t9
/* 1784 */ lui    $a3, 0xE
/* 1788 */ lw     $gp, 0x20($sp)
/* 178C */ lw     $t3, 0x34($sp)
/* 1790 */ or     $a0, $s0, $zero
/* 1794 */ lw     $t4, GOT_gDLL_baddiecontrol($gp)
/* 1798 */ addiu  $a2, $zero, -0x1
/* 179C */ or     $a3, $zero, $zero
/* 17A0 */ lw     $t4, 0x0($t4)
/* 17A4 */ lh     $a1, 0x3E0($t3)
/* 17A8 */ lw     $t5, 0x0($t4)
/* 17AC */ lw     $t9, 0x4C($t5)  # gDLL_baddiecontrol[18]
/* 17B0 */ jalr   $t9
/* 17B4 */ nop
/* 17B8 */ lw     $gp, 0x20($sp)
/* 17BC */ sw     $zero, 0x10($sp)
/* 17C0 */ or     $a0, $s0, $zero
/* 17C4 */ lw     $t6, GOT_gDLL_objfsa($gp)
/* 17C8 */ lw     $a1, 0x3C($sp)
/* 17CC */ addiu  $a2, $zero, 0x3C
/* 17D0 */ lw     $t6, 0x0($t6)
/* 17D4 */ addiu  $a3, $zero, 0xA
/* 17D8 */ lw     $t7, 0x0($t6)
/* 17DC */ lw     $t9, 0x58($t7)  # gDLL_objfsa[21]
/* 17E0 */ jalr   $t9
/* 17E4 */ nop
/* 17E8 */ lw     $t8, 0x34($sp)
/* 17EC */ lw     $gp, 0x20($sp)
/* 17F0 */ sb     $zero, 0x3B4($t8)
/* 17F4 */ lw     $t0, 0x54($s0)
.L17F8:
/* 17F8 */ lw     $v1, GOT_D_8008C950($gp)
/* 17FC */ sb     $zero, 0x5E($t0)
/* 1800 */ lbu    $v1, 0x0($v1)
/* 1804 */ lbu    $v0, 0x36($s0)
/* 1808 */ sll    $t1, $v1, 1
/* 180C */ slt    $at, $v0, $t1
/* 1810 */ bnez   $at, .L1820
/* 1814 */ subu   $t2, $v0, $t1
/* 1818 */ b      .L183C
/* 181C */ sb     $t2, 0x36($s0)
.L1820:
/* 1820 */ sb     $zero, 0x36($s0)
/* 1824 */ lw     $t9, GOT_bitTableSet($gp)
/* 1828 */ lw     $t3, 0x2C($sp)
/* 182C */ addiu  $a1, $zero, 0x1
/* 1830 */ jalr   $t9
/* 1834 */ lh     $a0, 0x18($t3)
/* 1838 */ lw     $gp, 0x20($sp)
.L183C:
/* 183C */ lbu    $t4, 0x36($s0)
/* 1840 */ bnel   $t4, $zero, .L1860
/* 1844 */ or     $v0, $zero, $zero
/* 1848 */ lw     $t9, GOT_objFreeObject($gp)
/* 184C */ or     $a0, $s0, $zero
/* 1850 */ jalr   $t9
/* 1854 */ nop
/* 1858 */ lw     $gp, 0x20($sp)
/* 185C */ or     $v0, $zero, $zero
.L1860:
/* 1860 */ lw     $ra, 0x24($sp)
/* 1864 */ lw     $s0, 0x1C($sp)
/* 1868 */ addiu  $sp, $sp, 0x38
/* 186C */ jr     $ra
/* 1870 */ nop

# same code as SandGrabber_emptyState
glabel WG_PollenCannon_stateEmpty
/* 1874 */ sw     $a0, 0x0($sp)
/* 1878 */ sw     $a1, 0x4($sp)
/* 187C */ sw     $a2, 0x8($sp)
/* 1880 */ or     $v0, $zero, $zero
/* 1884 */ jr     $ra
/* 1888 */ nop
/* 188C */ nop

dll_rodata
ro_0:
    .word 0xBD3851EC  # -0.045f
ro_4:
    .word 0x3A83126F  # 0.001f
ro_8:
    .word 0x3F8CCCCD  # 1.1f
ro_C:
    .word 0x3EE66666  # 0.45f
ro_10:
    .word 0x3B89A027  # 0.0042f
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000

dll_data
data_0:
    .word 0xFFFFFFFF
    .word 0xFFFFFFFF
    .word 0xFFFFFFFF
    .word 0xFFFFFFFF
    .word 0xFFFFFFFF
    .word 0xFFFFFFFF
    .word 0xFFFF0000
data_1C:
    .word 0x02060167
    .word 0x01650206
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000

dll_bss
bss_0: .space 0x14
bss_14: .space 0xC
