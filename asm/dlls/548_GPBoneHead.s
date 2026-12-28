# DLL 548 (id 0x8153): GPBoneHead (objects: GPBoneHead)
# text 0x1670, rodata 0x140, data 0x100, bss 0x0
.include "dll.inc"

dll_header 7, 1, 1
dll_ctor   GPBoneHead_ctor
dll_dtor   GPBoneHead_dtor
dll_export GPBoneHead_setup  # 0
dll_export GPBoneHead_control  # 1
dll_export GPBoneHead_update  # 2
dll_export GPBoneHead_print  # 3
dll_export GPBoneHead_free  # 4
dll_export GPBoneHead_getModelFlags  # 5
dll_export GPBoneHead_getStateSize  # 6
dll_header_end

dll_got
got_import menuSet, 0x10
got_import D_8008CA24, 0x14
got_import objDrawModel, 0x18
got_import objGetAttachPoint, 0x1C
got_import gDLL_waterfx, 0x20
got_import gDLL_partfx, 0x24
got_import gDLL_amsfx, 0x28
got_import objFreeObject, 0x2C
got_import menuUnset, 0x30
got_import objGetPlayer, 0x34
got_import gDLL_newday, 0x38
got_import mathRnd, 0x3C
got_import envLightFxStart, 0x40
got_import objSetAnim, 0x44
got_import objSetBlendTime, 0x48
got_import D_8008C950, 0x4C
got_import joyMaskButtons, 0x50
got_import bitTableGet, 0x54
got_import objGetAngleTo, 0x58
got_import gDLL_animseq, 0x5C
got_import bitTableSet, 0x60
got_import objAdvanceAnim, 0x64
got_import objStartJawSoundFrom, 0x68
got_import objUpdateJawSound, 0x6C
got_import objBlinkEyes, 0x70
got_import objNewPlacement, 0x74
got_import objSetupObject, 0x78
got_import vec3fRotate, 0x7C
dll_gp_relocs
    .word GPBoneHead_setup
    .word GPBoneHead_control
    .word GPBoneHead_print
    .word GPBoneHead_free
    .word GPBoneHead_seqCallback
    .word GPBoneHead_updateAwake
    .word GPBoneHead_spawnBoneDust
    .word GPBoneHead_updateBoneDust
    .word GPBoneHead_playAnimEvents
dll_data_relocs
dll_got_end

dll_text

glabel GPBoneHead_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel GPBoneHead_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel GPBoneHead_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x38
/* 0028 */ sw     $a2, 0x40($sp)
/* 002C */ or     $a2, $a0, $zero
/* 0030 */ sw     $ra, 0x24($sp)
/* 0034 */ sw     $gp, 0x20($sp)
/* 0038 */ sw     $s0, 0x1C($sp)
/* 003C */ sw     $a0, 0x38($sp)
/* 0040 */ lw     $t7, GOT_data($gp)
/* 0044 */ addiu  $t6, $sp, 0x28
/* 0048 */ addiu  $t7, $t7, %lo(data_74)
/* 004C */ lw     $at, 0x0($t7)
/* 0050 */ lw     $t0, 0x4($t7)
/* 0054 */ sw     $at, 0x0($t6)
/* 0058 */ lhu    $at, 0x8($t7)
/* 005C */ sw     $t0, 0x4($t6)
/* 0060 */ sh     $at, 0x8($t6)
/* 0064 */ lw     $s0, 0xB8($a2)
/* 0068 */ beql   $s0, $zero, .L160
/* 006C */ lw     $ra, 0x24($sp)
/* 0070 */ lw     $t1, GOT_text($gp)
/* 0074 */ sb     $zero, 0x8FC($s0)
/* 0078 */ lw     $at, GOT_ro($gp)
/* 007C */ addiu  $t1, $t1, %lo(GPBoneHead_seqCallback)
/* 0080 */ sw     $t1, 0xBC($a2)
/* 0084 */ lb     $t2, 0x18($a1)
/* 0088 */ addiu  $t4, $zero, 0x6
/* 008C */ addiu  $t5, $zero, 0x1
/* 0090 */ sll    $t3, $t2, 8
/* 0094 */ sh     $t3, 0x0($a2)
/* 0098 */ sw     $zero, 0x910($s0)
/* 009C */ lwc1   $f4, %lo(ro_BC)($at)
/* 00A0 */ sw     $t4, 0x90C($s0)
/* 00A4 */ sb     $zero, 0x916($s0)
/* 00A8 */ sb     $t5, 0x914($s0)
/* 00AC */ sb     $zero, 0x915($s0)
/* 00B0 */ swc1   $f4, 0x67C($s0)
/* 00B4 */ lw     $t9, GOT_menuSet($gp)
/* 00B8 */ sw     $a2, 0x38($sp)
/* 00BC */ addiu  $a0, $zero, 0x35
/* 00C0 */ jalr   $t9
/* 00C4 */ nop
/* 00C8 */ lw     $gp, 0x20($sp)
/* 00CC */ addiu  $t9, $zero, 0x5
/* 00D0 */ sw     $t9, 0x10($sp)
/* 00D4 */ lw     $t8, GOT_D_8008CA24($gp)
/* 00D8 */ lw     $a0, 0x38($sp)
/* 00DC */ or     $a1, $s0, $zero
/* 00E0 */ lw     $t8, 0x4($t8)
/* 00E4 */ addiu  $a2, $zero, -0x1FFF
/* 00E8 */ addiu  $a3, $zero, 0x71C6
/* 00EC */ lw     $t6, 0x0($t8)
/* 00F0 */ lw     $t9, 0xC($t6)
/* 00F4 */ jalr   $t9
/* 00F8 */ nop
/* 00FC */ lw     $gp, 0x20($sp)
/* 0100 */ or     $a0, $s0, $zero
/* 0104 */ addiu  $a1, $zero, 0x12C
/* 0108 */ lw     $t7, GOT_D_8008CA24($gp)
/* 010C */ addiu  $a2, $zero, 0x78
/* 0110 */ lw     $t7, 0x4($t7)
/* 0114 */ lw     $t0, 0x0($t7)
/* 0118 */ lw     $t9, 0x18($t0)
/* 011C */ jalr   $t9
/* 0120 */ nop
/* 0124 */ lw     $gp, 0x20($sp)
/* 0128 */ or     $a0, $s0, $zero
/* 012C */ or     $a1, $zero, $zero
/* 0130 */ lw     $t1, GOT_D_8008CA24($gp)
/* 0134 */ addiu  $a2, $sp, 0x28
/* 0138 */ addiu  $a3, $zero, 0x5
/* 013C */ lw     $t1, 0x4($t1)
/* 0140 */ lw     $t2, 0x0($t1)
/* 0144 */ lw     $t9, 0x1C($t2)
/* 0148 */ jalr   $t9
/* 014C */ nop
/* 0150 */ lw     $gp, 0x20($sp)
/* 0154 */ addiu  $t3, $zero, 0x1
/* 0158 */ sb     $t3, 0x914($s0)
/* 015C */ lw     $ra, 0x24($sp)
.L160:
/* 0160 */ lw     $s0, 0x1C($sp)
/* 0164 */ addiu  $sp, $sp, 0x38
/* 0168 */ jr     $ra
/* 016C */ nop

# export 1
glabel GPBoneHead_control
/* 0170 */ lui    $gp, 0x0
/* 0174 */ ori    $gp, $gp, 0x0
/* 0178 */ nop
/* 017C */ addiu  $sp, $sp, -0x20
/* 0180 */ sw     $ra, 0x1C($sp)
/* 0184 */ sw     $gp, 0x18($sp)
/* 0188 */ lw     $t9, GOT_text($gp)
/* 018C */ addiu  $t9, $t9, %lo(GPBoneHead_updateAwake)
/* 0190 */ jalr   $t9
/* 0194 */ nop
/* 0198 */ lw     $gp, 0x18($sp)
/* 019C */ lw     $ra, 0x1C($sp)
/* 01A0 */ addiu  $sp, $sp, 0x20
/* 01A4 */ jr     $ra
/* 01A8 */ nop

# export 2
glabel GPBoneHead_update
/* 01AC */ sw     $a0, 0x0($sp)
/* 01B0 */ jr     $ra
/* 01B4 */ nop

# export 3
glabel GPBoneHead_print
/* 01B8 */ lui    $gp, 0x0
/* 01BC */ ori    $gp, $gp, 0x0
/* 01C0 */ nop
/* 01C4 */ addiu  $sp, $sp, -0x50
/* 01C8 */ sw     $s0, 0x20($sp)
/* 01CC */ or     $s0, $a0, $zero
/* 01D0 */ sw     $ra, 0x2C($sp)
/* 01D4 */ sw     $gp, 0x28($sp)
/* 01D8 */ sw     $s1, 0x24($sp)
/* 01DC */ lb     $t6, 0x67($sp)
/* 01E0 */ lw     $s1, 0xB8($s0)
/* 01E4 */ lw     $t7, 0x60($sp)
/* 01E8 */ beqz   $t6, .L324
/* 01EC */ lui    $at, 0x3F80
/* 01F0 */ lw     $t9, GOT_objDrawModel($gp)
/* 01F4 */ mtc1   $at, $f4
/* 01F8 */ or     $a0, $s0, $zero
/* 01FC */ sw     $t7, 0x10($sp)
/* 0200 */ jalr   $t9
/* 0204 */ swc1   $f4, 0x14($sp)
/* 0208 */ lw     $gp, 0x28($sp)
/* 020C */ or     $a0, $s0, $zero
/* 0210 */ or     $a1, $s1, $zero
/* 0214 */ lw     $t8, GOT_D_8008CA24($gp)
/* 0218 */ or     $a2, $zero, $zero
/* 021C */ lw     $t8, 0x4($t8)
/* 0220 */ lw     $t9, 0x0($t8)
/* 0224 */ lw     $t9, 0x10($t9)
/* 0228 */ jalr   $t9
/* 022C */ nop
/* 0230 */ lbu    $v0, 0x918($s1)
/* 0234 */ lw     $gp, 0x28($sp)
/* 0238 */ or     $a0, $s0, $zero
/* 023C */ beqz   $v0, .L324
/* 0240 */ addiu  $a1, $v0, 0x1
/* 0244 */ lw     $t9, GOT_objGetAttachPoint($gp)
/* 0248 */ addiu  $t0, $sp, 0x48
/* 024C */ sw     $t0, 0x10($sp)
/* 0250 */ addiu  $a2, $sp, 0x40
/* 0254 */ addiu  $a3, $sp, 0x44
/* 0258 */ jalr   $t9
/* 025C */ sw     $zero, 0x14($sp)
/* 0260 */ lbu    $t1, 0x918($s1)
/* 0264 */ addiu  $at, $zero, 0x5
/* 0268 */ lw     $gp, 0x28($sp)
/* 026C */ bne    $t1, $at, .L2E0
/* 0270 */ addiu  $t7, $zero, -0x1
/* 0274 */ lw     $s0, GOT_gDLL_waterfx($gp)
/* 0278 */ lwc1   $f12, 0x40($sp)
/* 027C */ lwc1   $f14, 0x44($sp)
/* 0280 */ lw     $t2, 0x0($s0)
/* 0284 */ lw     $a2, 0x48($sp)
/* 0288 */ lui    $a3, 0x4100
/* 028C */ lw     $t3, 0x0($t2)
/* 0290 */ lw     $t9, 0x10($t3)  # gDLL_waterfx[3]
/* 0294 */ jalr   $t9
/* 0298 */ nop
/* 029C */ lw     $gp, 0x28($sp)
/* 02A0 */ lw     $t5, 0x0($s0)
/* 02A4 */ addiu  $t4, $zero, 0x3
/* 02A8 */ lw     $at, GOT_ro($gp)
/* 02AC */ sw     $t4, 0x14($sp)
/* 02B0 */ lwc1   $f12, 0x40($sp)
/* 02B4 */ lwc1   $f6, %lo(ro_C0)($at)
/* 02B8 */ lwc1   $f14, 0x44($sp)
/* 02BC */ lw     $a2, 0x48($sp)
/* 02C0 */ swc1   $f6, 0x10($sp)
/* 02C4 */ lw     $t6, 0x0($t5)
/* 02C8 */ or     $a3, $zero, $zero
/* 02CC */ lw     $t9, 0x14($t6)  # gDLL_waterfx[4]
/* 02D0 */ jalr   $t9
/* 02D4 */ nop
/* 02D8 */ b      .L320
/* 02DC */ lw     $gp, 0x28($sp)
.L2E0:
/* 02E0 */ lw     $at, GOT_ro($gp)
/* 02E4 */ lw     $t8, GOT_gDLL_partfx($gp)
/* 02E8 */ sw     $t7, 0x10($sp)
/* 02EC */ lwc1   $f8, %lo(ro_C4)($at)
/* 02F0 */ lw     $t8, 0x0($t8)
/* 02F4 */ sw     $zero, 0x14($sp)
/* 02F8 */ swc1   $f8, 0x3C($sp)
/* 02FC */ lw     $t0, 0x0($t8)
/* 0300 */ lui    $a3, 0x20
/* 0304 */ ori    $a3, $a3, 0x1
/* 0308 */ lw     $t9, 0x8($t0)  # gDLL_partfx[1]
/* 030C */ or     $a0, $s0, $zero
/* 0310 */ addiu  $a1, $zero, 0x676
/* 0314 */ jalr   $t9
/* 0318 */ addiu  $a2, $sp, 0x34
/* 031C */ lw     $gp, 0x28($sp)
.L320:
/* 0320 */ sb     $zero, 0x918($s1)
.L324:
/* 0324 */ lw     $ra, 0x2C($sp)
/* 0328 */ lw     $s0, 0x20($sp)
/* 032C */ lw     $s1, 0x24($sp)
/* 0330 */ jr     $ra
/* 0334 */ addiu  $sp, $sp, 0x50

# export 4
glabel GPBoneHead_free
/* 0338 */ lui    $gp, 0x0
/* 033C */ ori    $gp, $gp, 0x0
/* 0340 */ nop
/* 0344 */ addiu  $sp, $sp, -0x28
/* 0348 */ sw     $s0, 0x14($sp)
/* 034C */ or     $s0, $a1, $zero
/* 0350 */ sw     $ra, 0x24($sp)
/* 0354 */ sw     $gp, 0x20($sp)
/* 0358 */ sw     $s2, 0x1C($sp)
/* 035C */ sw     $s1, 0x18($sp)
/* 0360 */ lw     $s2, 0xB8($a0)
/* 0364 */ lw     $a2, 0x500($s2)
/* 0368 */ beqz   $a2, .L394
/* 036C */ nop
/* 0370 */ lw     $t6, GOT_gDLL_amsfx($gp)
/* 0374 */ or     $a0, $a2, $zero
/* 0378 */ lw     $t6, 0x0($t6)
/* 037C */ lw     $t7, 0x0($t6)
/* 0380 */ lw     $t9, 0x1C($t7)  # gDLL_amsfx[6]
/* 0384 */ jalr   $t9
/* 0388 */ nop
/* 038C */ lw     $gp, 0x20($sp)
/* 0390 */ sw     $zero, 0x500($s2)
.L394:
/* 0394 */ bnez   $s0, .L3CC
/* 0398 */ or     $s1, $s2, $zero
/* 039C */ or     $s0, $zero, $zero
/* 03A0 */ addiu  $s2, $zero, 0x18
.L3A4:
/* 03A4 */ lw     $a0, 0x50C($s1)
/* 03A8 */ beql   $a0, $zero, .L3C4
/* 03AC */ addiu  $s0, $s0, 0x4
/* 03B0 */ lw     $t9, GOT_objFreeObject($gp)
/* 03B4 */ jalr   $t9
/* 03B8 */ nop
/* 03BC */ lw     $gp, 0x20($sp)
/* 03C0 */ addiu  $s0, $s0, 0x4
.L3C4:
/* 03C4 */ bne    $s0, $s2, .L3A4
/* 03C8 */ addiu  $s1, $s1, 0x4
.L3CC:
/* 03CC */ lw     $t9, GOT_menuUnset($gp)
/* 03D0 */ addiu  $a0, $zero, 0x35
/* 03D4 */ jalr   $t9
/* 03D8 */ nop
/* 03DC */ lw     $gp, 0x20($sp)
/* 03E0 */ lw     $ra, 0x24($sp)
/* 03E4 */ lw     $s0, 0x14($sp)
/* 03E8 */ lw     $s1, 0x18($sp)
/* 03EC */ lw     $s2, 0x1C($sp)
/* 03F0 */ jr     $ra
/* 03F4 */ addiu  $sp, $sp, 0x28

# export 5
glabel GPBoneHead_getModelFlags
/* 03F8 */ sw     $a0, 0x0($sp)
/* 03FC */ addiu  $v0, $zero, 0x41
/* 0400 */ jr     $ra
/* 0404 */ nop

# export 6
glabel GPBoneHead_getStateSize
/* 0408 */ sw     $a0, 0x0($sp)
/* 040C */ sw     $a1, 0x4($sp)
/* 0410 */ addiu  $v0, $zero, 0x91C
/* 0414 */ jr     $ra
/* 0418 */ nop

# Events: 2 create bone dust, 3 end when it is all taken, 4 give what was drawn.
glabel GPBoneHead_seqCallback
/* 041C */ lui    $gp, 0x0
/* 0420 */ ori    $gp, $gp, 0x0
/* 0424 */ nop
/* 0428 */ addiu  $sp, $sp, -0x78
/* 042C */ sw     $s5, 0x30($sp)
/* 0430 */ sw     $s0, 0x1C($sp)
/* 0434 */ or     $s0, $a2, $zero
/* 0438 */ or     $s5, $a0, $zero
/* 043C */ sw     $ra, 0x44($sp)
/* 0440 */ sw     $fp, 0x40($sp)
/* 0444 */ sw     $gp, 0x3C($sp)
/* 0448 */ sw     $s7, 0x38($sp)
/* 044C */ sw     $s6, 0x34($sp)
/* 0450 */ sw     $s4, 0x2C($sp)
/* 0454 */ sw     $s3, 0x28($sp)
/* 0458 */ sw     $s2, 0x24($sp)
/* 045C */ sw     $s1, 0x20($sp)
/* 0460 */ sw     $a1, 0x7C($sp)
/* 0464 */ lw     $t9, GOT_objGetPlayer($gp)
/* 0468 */ lw     $s2, 0xB8($s5)
/* 046C */ jalr   $t9
/* 0470 */ nop
/* 0474 */ lw     $gp, 0x3C($sp)
/* 0478 */ addiu  $t6, $sp, 0x64
/* 047C */ or     $s4, $v0, $zero
/* 0480 */ lw     $t7, GOT_data($gp)
/* 0484 */ addiu  $t7, $t7, %lo(data_80)
/* 0488 */ lw     $at, 0x0($t7)
/* 048C */ lw     $t0, 0x4($t7)
/* 0490 */ sw     $at, 0x0($t6)
/* 0494 */ sw     $t0, 0x4($t6)
/* 0498 */ lh     $t1, 0xB4($s5)
/* 049C */ bgez   $t1, .L4AC
/* 04A0 */ nop
/* 04A4 */ b      .L6B8
/* 04A8 */ or     $v0, $zero, $zero
.L4AC:
/* 04AC */ lw     $t3, GOT_D_8008CA24($gp)
/* 04B0 */ lw     $t2, 0x68($sp)
/* 04B4 */ or     $a0, $s5, $zero
/* 04B8 */ lw     $t3, 0x4($t3)
/* 04BC */ sw     $t2, 0x10($sp)
/* 04C0 */ or     $a1, $s0, $zero
/* 04C4 */ lw     $t4, 0x0($t3)
/* 04C8 */ or     $a2, $s2, $zero
/* 04CC */ lh     $a3, 0x66($sp)
/* 04D0 */ lw     $t9, 0x14($t4)
/* 04D4 */ jalr   $t9
/* 04D8 */ nop
/* 04DC */ beqz   $v0, .L4EC
/* 04E0 */ lw     $gp, 0x3C($sp)
/* 04E4 */ b      .L6B8
/* 04E8 */ addiu  $v0, $zero, 0x1
.L4EC:
/* 04EC */ lbu    $v1, 0x98($s0)
/* 04F0 */ or     $s3, $s0, $zero
/* 04F4 */ addiu  $s7, $zero, 0x3
/* 04F8 */ blez   $v1, .L688
/* 04FC */ addiu  $s6, $zero, 0x2
/* 0500 */ addiu  $fp, $zero, 0x4
/* 0504 */ lbu    $v0, 0x8E($s3)
.L508:
/* 0508 */ beq    $v0, $s6, .L528
/* 050C */ nop
/* 0510 */ beq    $v0, $s7, .L55C
/* 0514 */ nop
/* 0518 */ beql   $v0, $fp, .L598
/* 051C */ lbu    $t0, 0x917($s2)
/* 0520 */ b      .L678
/* 0524 */ addu   $v0, $v1, $s0
.L528:
/* 0528 */ lw     $t9, GOT_text($gp)
/* 052C */ or     $a0, $s5, $zero
/* 0530 */ addiu  $a1, $s2, 0x50C
/* 0534 */ addiu  $t9, $t9, %lo(GPBoneHead_spawnBoneDust)
/* 0538 */ jalr   $t9
/* 053C */ addiu  $a2, $s2, 0x524
/* 0540 */ lbu    $t5, 0x9D($s0)
/* 0544 */ lbu    $v1, 0x98($s0)
/* 0548 */ lw     $gp, 0x3C($sp)
/* 054C */ ori    $t8, $t5, 0x8
/* 0550 */ sb     $t8, 0x9D($s0)
/* 0554 */ b      .L678
/* 0558 */ addu   $v0, $v1, $s0
.L55C:
/* 055C */ lw     $t9, GOT_text($gp)
/* 0560 */ addiu  $a0, $s2, 0x50C
/* 0564 */ lw     $a1, 0x90C($s2)
/* 0568 */ addiu  $t9, $t9, %lo(GPBoneHead_isAllTaken)
/* 056C */ jalr   $t9
/* 0570 */ nop
/* 0574 */ beqz   $v0, .L588
/* 0578 */ lw     $gp, 0x3C($sp)
/* 057C */ lbu    $t6, 0x9D($s0)
/* 0580 */ ori    $t7, $t6, 0x4
/* 0584 */ sb     $t7, 0x9D($s0)
.L588:
/* 0588 */ lbu    $v1, 0x98($s0)
/* 058C */ b      .L678
/* 0590 */ addu   $v0, $v1, $s0
/* 0594 */ lbu    $t0, 0x917($s2)
.L598:
/* 0598 */ lw     $t3, GOT_data($gp)
/* 059C */ addiu  $s1, $zero, -0x1
/* 05A0 */ srl    $t1, $t0, 4
/* 05A4 */ sll    $t2, $t1, 2
/* 05A8 */ addiu  $t3, $t3, %lo(data_54)
/* 05AC */ addu   $t4, $t2, $t3
/* 05B0 */ lw     $t9, 0x0($t4)
/* 05B4 */ or     $a1, $zero, $zero
/* 05B8 */ addiu  $t5, $t9, -0x444
/* 05BC */ sltiu  $at, $t5, 0x10
/* 05C0 */ beqz   $at, .L600
/* 05C4 */ nop
/* 05C8 */ lw     $at, GOT_ro($gp)
/* 05CC */ sll    $t5, $t5, 2
/* 05D0 */ addu   $at, $at, $t5
/* 05D4 */ lw     $t5, %lo(jtbl_C8)($at)
/* 05D8 */ addu   $t5, $t5, $gp
/* 05DC */ jr     $t5
/* 05E0 */ nop
.L5E4:
/* 05E4 */ b      .L600
/* 05E8 */ addiu  $s1, $zero, 0x1
.L5EC:
/* 05EC */ b      .L600
/* 05F0 */ addiu  $s1, $zero, 0x20
.L5F4:
/* 05F4 */ b      .L600
/* 05F8 */ addiu  $a1, $zero, 0x1
.L5FC:
/* 05FC */ addiu  $a1, $zero, 0x5
.L600:
/* 0600 */ beql   $a1, $zero, .L628
/* 0604 */ addiu  $at, $zero, -0x1
/* 0608 */ lw     $t8, 0x68($s4)
/* 060C */ or     $a0, $s4, $zero
/* 0610 */ lw     $t6, 0x0($t8)
/* 0614 */ lw     $t9, 0x50($t6)
/* 0618 */ jalr   $t9
/* 061C */ nop
/* 0620 */ lw     $gp, 0x3C($sp)
/* 0624 */ addiu  $at, $zero, -0x1
.L628:
/* 0628 */ beql   $s1, $at, .L674
/* 062C */ lbu    $v1, 0x98($s0)
/* 0630 */ lw     $t7, 0x68($s4)
/* 0634 */ or     $a0, $s4, $zero
/* 0638 */ addiu  $a1, $zero, 0xF
/* 063C */ lw     $t0, 0x0($t7)
/* 0640 */ lw     $t9, 0x10C($t0)
/* 0644 */ jalr   $t9
/* 0648 */ nop
/* 064C */ lw     $t1, 0x68($v0)
/* 0650 */ lw     $gp, 0x3C($sp)
/* 0654 */ or     $a0, $v0, $zero
/* 0658 */ lw     $t2, 0x0($t1)
/* 065C */ or     $a1, $s1, $zero
/* 0660 */ lw     $t9, 0x30($t2)
/* 0664 */ jalr   $t9
/* 0668 */ nop
/* 066C */ lw     $gp, 0x3C($sp)
/* 0670 */ lbu    $v1, 0x98($s0)
.L674:
/* 0674 */ addu   $v0, $v1, $s0
.L678:
/* 0678 */ addiu  $s3, $s3, 0x1
/* 067C */ sltu   $at, $s3, $v0
/* 0680 */ bnel   $at, $zero, .L508
/* 0684 */ lbu    $v0, 0x8E($s3)
.L688:
/* 0688 */ lw     $t9, GOT_text($gp)
/* 068C */ addiu  $t3, $zero, 0x6
/* 0690 */ sw     $t3, 0x14($sp)
/* 0694 */ addiu  $t9, $t9, %lo(GPBoneHead_updateBoneDust)
/* 0698 */ or     $a0, $s5, $zero
/* 069C */ addiu  $a1, $s2, 0x50C
/* 06A0 */ addiu  $a2, $zero, 0x500
/* 06A4 */ or     $a3, $zero, $zero
/* 06A8 */ jalr   $t9
/* 06AC */ sw     $zero, 0x10($sp)
/* 06B0 */ lw     $gp, 0x3C($sp)
/* 06B4 */ or     $v0, $zero, $zero
.L6B8:
/* 06B8 */ lw     $ra, 0x44($sp)
/* 06BC */ lw     $s0, 0x1C($sp)
/* 06C0 */ lw     $s1, 0x20($sp)
/* 06C4 */ lw     $s2, 0x24($sp)
/* 06C8 */ lw     $s3, 0x28($sp)
/* 06CC */ lw     $s4, 0x2C($sp)
/* 06D0 */ lw     $s5, 0x30($sp)
/* 06D4 */ lw     $s6, 0x34($sp)
/* 06D8 */ lw     $s7, 0x38($sp)
/* 06DC */ lw     $fp, 0x40($sp)
/* 06E0 */ jr     $ra
/* 06E4 */ addiu  $sp, $sp, 0x78

# Eyes glow and it wakes or sleeps by day and time; draws a random gift when activated.
glabel GPBoneHead_updateAwake
/* 06E8 */ lui    $gp, 0x0
/* 06EC */ ori    $gp, $gp, 0x0
/* 06F0 */ nop
/* 06F4 */ addiu  $sp, $sp, -0x80
/* 06F8 */ sw     $s1, 0x24($sp)
/* 06FC */ or     $s1, $a0, $zero
/* 0700 */ sw     $ra, 0x2C($sp)
/* 0704 */ sw     $gp, 0x28($sp)
/* 0708 */ sw     $s0, 0x20($sp)
/* 070C */ lw     $t6, 0x4C($s1)
/* 0710 */ addiu  $t7, $zero, 0x3
/* 0714 */ sb     $t7, 0x63($sp)
/* 0718 */ sw     $t6, 0x68($sp)
/* 071C */ lw     $s0, 0xB8($s1)
/* 0720 */ bnel   $s0, $zero, .L734
/* 0724 */ lbu    $v0, 0x8FC($s0)
/* 0728 */ b      .LF04
/* 072C */ or     $v0, $zero, $zero
/* 0730 */ lbu    $v0, 0x8FC($s0)
.L734:
/* 0734 */ beqz   $v0, .L74C
/* 0738 */ addiu  $at, $zero, 0x1
/* 073C */ beql   $v0, $at, .L8EC
/* 0740 */ lbu    $v1, 0x916($s0)
/* 0744 */ b      .LA8C
/* 0748 */ nop
.L74C:
/* 074C */ lw     $t8, GOT_gDLL_newday($gp)
/* 0750 */ addiu  $a0, $sp, 0x64
/* 0754 */ lw     $t8, 0x0($t8)
/* 0758 */ lw     $t9, 0x0($t8)
/* 075C */ lw     $t9, 0x24($t9)  # gDLL_newday[8]
/* 0760 */ jalr   $t9
/* 0764 */ nop
/* 0768 */ bnez   $v0, .L808
/* 076C */ lw     $gp, 0x28($sp)
/* 0770 */ lbu    $t0, 0x916($s0)
/* 0774 */ andi   $t1, $t0, 0x4
/* 0778 */ bnel   $t1, $zero, .L80C
/* 077C */ lbu    $t2, 0x916($s0)
/* 0780 */ lw     $t9, GOT_mathRnd($gp)
/* 0784 */ or     $a0, $zero, $zero
/* 0788 */ addiu  $a1, $zero, 0x14
/* 078C */ jalr   $t9
/* 0790 */ nop
/* 0794 */ bnez   $v0, .L808
/* 0798 */ lw     $gp, 0x28($sp)
/* 079C */ lw     $t7, GOT_D_8008CA24($gp)
/* 07A0 */ lw     $t2, 0x68($sp)
/* 07A4 */ lw     $t5, GOT_data($gp)
/* 07A8 */ lw     $t7, 0x4($t7)
/* 07AC */ lb     $t3, 0x19($t2)
/* 07B0 */ addiu  $t5, $t5, %lo(data_24)
/* 07B4 */ lw     $t8, 0x0($t7)
/* 07B8 */ sll    $t4, $t3, 3
/* 07BC */ addu   $t6, $t4, $t5
/* 07C0 */ lw     $t9, 0x20($t8)
/* 07C4 */ lw     $a0, 0x4($t6)
/* 07C8 */ addiu  $a1, $s0, 0x8E0
/* 07CC */ jalr   $t9
/* 07D0 */ nop
/* 07D4 */ lbu    $t0, 0x916($s0)
/* 07D8 */ lw     $gp, 0x28($sp)
/* 07DC */ or     $a0, $s1, $zero
/* 07E0 */ ori    $t1, $t0, 0x5
/* 07E4 */ sb     $t1, 0x916($s0)
/* 07E8 */ lw     $t9, GOT_envLightFxStart($gp)
/* 07EC */ sw     $zero, 0x14($sp)
/* 07F0 */ sw     $zero, 0x10($sp)
/* 07F4 */ or     $a1, $s1, $zero
/* 07F8 */ addiu  $a2, $zero, 0x23A
/* 07FC */ jalr   $t9
/* 0800 */ or     $a3, $zero, $zero
/* 0804 */ lw     $gp, 0x28($sp)
.L808:
/* 0808 */ lbu    $t2, 0x916($s0)
.L80C:
/* 080C */ andi   $t3, $t2, 0x4
/* 0810 */ beql   $t3, $zero, .L8D0
/* 0814 */ lbu    $t6, 0x914($s0)
/* 0818 */ lw     $t6, GOT_D_8008CA24($gp)
/* 081C */ addiu  $t4, $s0, 0x67C
/* 0820 */ addiu  $t5, $sp, 0x63
/* 0824 */ lw     $t6, 0x4($t6)
/* 0828 */ sw     $t5, 0x14($sp)
/* 082C */ sw     $t4, 0x10($sp)
/* 0830 */ lw     $t7, 0x0($t6)
/* 0834 */ lui    $a2, 0x3ECC
/* 0838 */ ori    $a2, $a2, 0xCCCD
/* 083C */ lw     $t9, 0x2C($t7)
/* 0840 */ or     $a0, $s1, $zero
/* 0844 */ addiu  $a1, $s0, 0x8E0
/* 0848 */ jalr   $t9
/* 084C */ addiu  $a3, $zero, 0x2
/* 0850 */ beqz   $v0, .L8CC
/* 0854 */ lw     $gp, 0x28($sp)
/* 0858 */ lbu    $t8, 0x916($s0)
/* 085C */ lw     $at, GOT_ro($gp)
/* 0860 */ addiu  $t1, $zero, 0x1
/* 0864 */ andi   $t0, $t8, 0xFFFA
/* 0868 */ sb     $t0, 0x916($s0)
/* 086C */ sb     $t1, 0x8FC($s0)
/* 0870 */ lwc1   $f4, %lo(ro_108)($at)
/* 0874 */ or     $a0, $s1, $zero
/* 0878 */ addiu  $a1, $zero, 0x14
/* 087C */ swc1   $f4, 0x67C($s0)
/* 0880 */ lbu    $t2, 0xAF($s1)
/* 0884 */ addiu  $a2, $zero, 0x0
/* 0888 */ or     $a3, $zero, $zero
/* 088C */ ori    $t3, $t2, 0x10
/* 0890 */ sb     $t3, 0xAF($s1)
/* 0894 */ lw     $t9, GOT_objSetAnim($gp)
/* 0898 */ jalr   $t9
/* 089C */ nop
/* 08A0 */ lbu    $t4, 0x4A9($s0)
/* 08A4 */ lw     $gp, 0x28($sp)
/* 08A8 */ addiu  $a0, $zero, 0x64
/* 08AC */ ori    $t5, $t4, 0x1
/* 08B0 */ sb     $t5, 0x4A9($s0)
/* 08B4 */ lw     $t9, GOT_mathRnd($gp)
/* 08B8 */ addiu  $a1, $zero, 0x258
/* 08BC */ jalr   $t9
/* 08C0 */ nop
/* 08C4 */ lw     $gp, 0x28($sp)
/* 08C8 */ sw     $v0, 0x8F8($s0)
.L8CC:
/* 08CC */ lbu    $t6, 0x914($s0)
.L8D0:
/* 08D0 */ addiu  $at, $zero, 0x2
/* 08D4 */ addiu  $t7, $zero, 0x1
/* 08D8 */ bne    $t6, $at, .LA8C
/* 08DC */ nop
/* 08E0 */ b      .LA8C
/* 08E4 */ sb     $t7, 0x914($s0)
/* 08E8 */ lbu    $v1, 0x916($s0)
.L8EC:
/* 08EC */ andi   $a0, $v1, 0x4
/* 08F0 */ bnez   $a0, .L998
/* 08F4 */ nop
/* 08F8 */ lw     $t9, 0x8F8($s0)
/* 08FC */ bgez   $t9, .L998
/* 0900 */ nop
/* 0904 */ lbu    $t8, 0x4A9($s0)
/* 0908 */ andi   $t0, $t8, 0xFFFE
/* 090C */ sb     $t0, 0x4A9($s0)
/* 0910 */ lh     $t1, 0xA0($s1)
/* 0914 */ beql   $t1, $zero, .L94C
/* 0918 */ lbu    $t2, 0x916($s0)
/* 091C */ lw     $at, GOT_ro($gp)
/* 0920 */ or     $a0, $s1, $zero
/* 0924 */ addiu  $a1, $zero, 0x16
/* 0928 */ lwc1   $f6, %lo(ro_10C)($at)
/* 092C */ addiu  $a2, $zero, 0x0
/* 0930 */ or     $a3, $zero, $zero
/* 0934 */ swc1   $f6, 0x67C($s0)
/* 0938 */ lw     $t9, GOT_objSetAnim($gp)
/* 093C */ jalr   $t9
/* 0940 */ nop
/* 0944 */ lw     $gp, 0x28($sp)
/* 0948 */ lbu    $t2, 0x916($s0)
.L94C:
/* 094C */ lw     $t8, GOT_D_8008CA24($gp)
/* 0950 */ lw     $t7, GOT_data($gp)
/* 0954 */ ori    $t3, $t2, 0x5
/* 0958 */ sb     $t3, 0x916($s0)
/* 095C */ lw     $t4, 0x68($sp)
/* 0960 */ lw     $t8, 0x4($t8)
/* 0964 */ addiu  $t7, $t7, %lo(data_24)
/* 0968 */ lb     $t5, 0x19($t4)
/* 096C */ lw     $t0, 0x0($t8)
/* 0970 */ addiu  $a1, $s0, 0x8E0
/* 0974 */ sll    $t6, $t5, 3
/* 0978 */ addu   $t9, $t6, $t7
/* 097C */ lw     $a0, 0x0($t9)
/* 0980 */ lw     $t9, 0x20($t0)
/* 0984 */ jalr   $t9
/* 0988 */ nop
/* 098C */ lbu    $v1, 0x916($s0)
/* 0990 */ lw     $gp, 0x28($sp)
/* 0994 */ andi   $a0, $v1, 0x4
.L998:
/* 0998 */ beqz   $a0, .LA60
/* 099C */ andi   $t1, $v1, 0x1
/* 09A0 */ bnel   $t1, $zero, .LA64
/* 09A4 */ lbu    $t8, 0x914($s0)
/* 09A8 */ lw     $t4, GOT_D_8008CA24($gp)
/* 09AC */ addiu  $t2, $s0, 0x67C
/* 09B0 */ addiu  $t3, $sp, 0x63
/* 09B4 */ lw     $t4, 0x4($t4)
/* 09B8 */ sw     $t3, 0x14($sp)
/* 09BC */ sw     $t2, 0x10($sp)
/* 09C0 */ lw     $t5, 0x0($t4)
/* 09C4 */ lui    $a2, 0x3ECC
/* 09C8 */ ori    $a2, $a2, 0xCCCD
/* 09CC */ lw     $t9, 0x2C($t5)
/* 09D0 */ or     $a0, $s1, $zero
/* 09D4 */ addiu  $a1, $s0, 0x8E0
/* 09D8 */ jalr   $t9
/* 09DC */ addiu  $a3, $zero, 0x2
/* 09E0 */ beqz   $v0, .LA60
/* 09E4 */ lw     $gp, 0x28($sp)
/* 09E8 */ lbu    $t6, 0x916($s0)
/* 09EC */ lw     $at, GOT_ro($gp)
/* 09F0 */ sb     $zero, 0x8FC($s0)
/* 09F4 */ andi   $t7, $t6, 0xFFFA
/* 09F8 */ sb     $t7, 0x916($s0)
/* 09FC */ lwc1   $f8, %lo(ro_110)($at)
/* 0A00 */ or     $a0, $s1, $zero
/* 0A04 */ addiu  $a1, $zero, 0x14
/* 0A08 */ swc1   $f8, 0x67C($s0)
/* 0A0C */ lw     $t9, GOT_objSetBlendTime($gp)
/* 0A10 */ jalr   $t9
/* 0A14 */ nop
/* 0A18 */ lw     $gp, 0x28($sp)
/* 0A1C */ or     $a0, $s1, $zero
/* 0A20 */ or     $a1, $zero, $zero
/* 0A24 */ lw     $t9, GOT_objSetAnim($gp)
/* 0A28 */ addiu  $a2, $zero, 0x0
/* 0A2C */ or     $a3, $zero, $zero
/* 0A30 */ jalr   $t9
/* 0A34 */ nop
/* 0A38 */ lw     $gp, 0x28($sp)
/* 0A3C */ or     $a0, $s1, $zero
/* 0A40 */ or     $a1, $s1, $zero
/* 0A44 */ lw     $t9, GOT_envLightFxStart($gp)
/* 0A48 */ addiu  $a2, $zero, 0x239
/* 0A4C */ or     $a3, $zero, $zero
/* 0A50 */ sw     $zero, 0x10($sp)
/* 0A54 */ jalr   $t9
/* 0A58 */ sw     $zero, 0x14($sp)
/* 0A5C */ lw     $gp, 0x28($sp)
.LA60:
/* 0A60 */ lbu    $t8, 0x914($s0)
.LA64:
/* 0A64 */ addiu  $at, $zero, 0x2
/* 0A68 */ addiu  $t0, $zero, 0x1
/* 0A6C */ bne    $t8, $at, .LA78
/* 0A70 */ nop
/* 0A74 */ sb     $t0, 0x914($s0)
.LA78:
/* 0A78 */ lw     $t2, GOT_D_8008C950($gp)
/* 0A7C */ lw     $t1, 0x8F8($s0)
/* 0A80 */ lbu    $t2, 0x0($t2)
/* 0A84 */ subu   $t3, $t1, $t2
/* 0A88 */ sw     $t3, 0x8F8($s0)
.LA8C:
/* 0A8C */ lw     $t4, GOT_D_8008CA24($gp)
/* 0A90 */ or     $a0, $s1, $zero
/* 0A94 */ or     $a1, $s0, $zero
/* 0A98 */ lw     $t4, 0x4($t4)
/* 0A9C */ lw     $t5, 0x0($t4)
/* 0AA0 */ lw     $t9, 0x4($t5)
/* 0AA4 */ jalr   $t9
/* 0AA8 */ nop
/* 0AAC */ lbu    $t6, 0xAF($s1)
/* 0AB0 */ lw     $gp, 0x28($sp)
/* 0AB4 */ andi   $t7, $t6, 0x1
/* 0AB8 */ beqz   $t7, .LCE8
/* 0ABC */ nop
/* 0AC0 */ lw     $t9, GOT_joyMaskButtons($gp)
/* 0AC4 */ or     $a0, $zero, $zero
/* 0AC8 */ ori    $a1, $zero, 0x8000
/* 0ACC */ jalr   $t9
/* 0AD0 */ nop
/* 0AD4 */ lbu    $t8, 0x914($s0)
/* 0AD8 */ addiu  $at, $zero, 0x1
/* 0ADC */ lw     $gp, 0x28($sp)
/* 0AE0 */ bne    $t8, $at, .LCE8
/* 0AE4 */ lw     $t0, 0x68($sp)
/* 0AE8 */ lb     $v0, 0x19($t0)
/* 0AEC */ addiu  $at, $zero, 0x1
/* 0AF0 */ beqz   $v0, .LB08
/* 0AF4 */ nop
/* 0AF8 */ beq    $v0, $at, .LB48
/* 0AFC */ nop
/* 0B00 */ b      .LB48
/* 0B04 */ nop
.LB08:
/* 0B08 */ lw     $t9, GOT_bitTableGet($gp)
/* 0B0C */ addiu  $a0, $zero, 0x7A6
/* 0B10 */ jalr   $t9
/* 0B14 */ nop
/* 0B18 */ beqz   $v0, .LB28
/* 0B1C */ lw     $gp, 0x28($sp)
/* 0B20 */ b      .LB88
/* 0B24 */ addiu  $a3, $zero, 0x2
.LB28:
/* 0B28 */ lw     $t1, 0x68($sp)
/* 0B2C */ lw     $t4, GOT_data($gp)
/* 0B30 */ lb     $t2, 0x19($t1)
/* 0B34 */ addiu  $t4, $t4, %lo(data_1C)
/* 0B38 */ sll    $t3, $t2, 2
/* 0B3C */ addu   $t5, $t3, $t4
/* 0B40 */ b      .LB88
/* 0B44 */ lw     $a3, 0x0($t5)
.LB48:
/* 0B48 */ lw     $t9, GOT_mathRnd($gp)
/* 0B4C */ or     $a0, $zero, $zero
/* 0B50 */ addiu  $a1, $zero, 0x1
/* 0B54 */ jalr   $t9
/* 0B58 */ nop
/* 0B5C */ beqz   $v0, .LB84
/* 0B60 */ lw     $gp, 0x28($sp)
/* 0B64 */ lw     $t9, 0x68($sp)
/* 0B68 */ lw     $t8, GOT_data($gp)
/* 0B6C */ lb     $t6, 0x19($t9)
/* 0B70 */ addiu  $t8, $t8, %lo(data_1C)
/* 0B74 */ sll    $t7, $t6, 2
/* 0B78 */ addu   $t0, $t7, $t8
/* 0B7C */ b      .LB88
/* 0B80 */ lw     $a3, 0x0($t0)
.LB84:
/* 0B84 */ addiu  $a3, $zero, 0x2
.LB88:
/* 0B88 */ addiu  $at, $zero, -0x1
/* 0B8C */ beq    $a3, $at, .LCE8
/* 0B90 */ addiu  $t1, $zero, 0x2
/* 0B94 */ addiu  $at, $zero, 0x1
/* 0B98 */ bne    $a3, $at, .LC9C
/* 0B9C */ sb     $t1, 0x914($s0)
/* 0BA0 */ lw     $t9, GOT_mathRnd($gp)
/* 0BA4 */ or     $a0, $zero, $zero
/* 0BA8 */ addiu  $a1, $zero, 0x64
/* 0BAC */ jalr   $t9
/* 0BB0 */ sw     $a3, 0x78($sp)
/* 0BB4 */ lw     $gp, 0x28($sp)
/* 0BB8 */ lw     $a3, 0x78($sp)
/* 0BBC */ or     $a0, $v0, $zero
/* 0BC0 */ lw     $t2, GOT_data($gp)
/* 0BC4 */ or     $v1, $zero, $zero
/* 0BC8 */ lh     $t2, %lo(data_68)($t2)
/* 0BCC */ slt    $at, $t2, $v0
/* 0BD0 */ beql   $at, $zero, .LC08
/* 0BD4 */ lbu    $t8, 0x917($s0)
/* 0BD8 */ lw     $v0, GOT_data($gp)
/* 0BDC */ addiu  $v0, $v0, %lo(data_68)
/* 0BE0 */ addiu  $v1, $v1, 0x1
.LBE4:
/* 0BE4 */ sltiu  $at, $v1, 0x5
/* 0BE8 */ beqz   $at, .LC04
/* 0BEC */ sll    $t3, $v1, 1
/* 0BF0 */ addu   $t4, $v0, $t3
/* 0BF4 */ lh     $t5, 0x0($t4)
/* 0BF8 */ slt    $at, $t5, $a0
/* 0BFC */ bnel   $at, $zero, .LBE4
/* 0C00 */ addiu  $v1, $v1, 0x1
.LC04:
/* 0C04 */ lbu    $t8, 0x917($s0)
.LC08:
/* 0C08 */ or     $t9, $v1, $zero
/* 0C0C */ sll    $t7, $t9, 4
/* 0C10 */ andi   $t0, $t8, 0xFF0F
/* 0C14 */ or     $t1, $t7, $t0
/* 0C18 */ sb     $t1, 0x917($s0)
/* 0C1C */ lw     $t9, GOT_objGetPlayer($gp)
/* 0C20 */ sw     $a3, 0x78($sp)
/* 0C24 */ sw     $v1, 0x70($sp)
/* 0C28 */ jalr   $t9
/* 0C2C */ nop
/* 0C30 */ lw     $gp, 0x28($sp)
/* 0C34 */ or     $a0, $s1, $zero
/* 0C38 */ or     $a1, $v0, $zero
/* 0C3C */ lw     $t9, GOT_objGetAngleTo($gp)
/* 0C40 */ or     $a2, $zero, $zero
/* 0C44 */ jalr   $t9
/* 0C48 */ nop
/* 0C4C */ lw     $gp, 0x28($sp)
/* 0C50 */ lh     $t2, 0x0($s1)
/* 0C54 */ lw     $v1, 0x70($sp)
/* 0C58 */ lw     $t6, GOT_gDLL_animseq($gp)
/* 0C5C */ addu   $t3, $t2, $v0
/* 0C60 */ sh     $t3, 0x0($s1)
/* 0C64 */ lw     $t5, GOT_data($gp)
/* 0C68 */ lw     $t6, 0x0($t6)
/* 0C6C */ sll    $t4, $v1, 2
/* 0C70 */ addiu  $t5, $t5, %lo(data_54)
/* 0C74 */ lw     $t8, 0x0($t6)
/* 0C78 */ addu   $t9, $t4, $t5
/* 0C7C */ lw     $a0, 0x0($t9)
/* 0C80 */ lw     $t9, 0x7C($t8)  # gDLL_animseq[30]
/* 0C84 */ or     $a1, $zero, $zero
/* 0C88 */ or     $a2, $zero, $zero
/* 0C8C */ jalr   $t9
/* 0C90 */ nop
/* 0C94 */ lw     $gp, 0x28($sp)
/* 0C98 */ lw     $a3, 0x78($sp)
.LC9C:
/* 0C9C */ bnez   $a3, .LCC0
/* 0CA0 */ nop
/* 0CA4 */ lw     $t9, GOT_bitTableSet($gp)
/* 0CA8 */ addiu  $a0, $zero, 0x7A5
/* 0CAC */ addiu  $a1, $zero, 0x1
/* 0CB0 */ jalr   $t9
/* 0CB4 */ nop
/* 0CB8 */ b      .LCE8
/* 0CBC */ lw     $gp, 0x28($sp)
.LCC0:
/* 0CC0 */ lw     $t7, GOT_gDLL_animseq($gp)
/* 0CC4 */ or     $a0, $a3, $zero
/* 0CC8 */ or     $a1, $s1, $zero
/* 0CCC */ lw     $t7, 0x0($t7)
/* 0CD0 */ addiu  $a2, $zero, -0x1
/* 0CD4 */ lw     $t0, 0x0($t7)
/* 0CD8 */ lw     $t9, 0x48($t0)  # gDLL_animseq[17]
/* 0CDC */ jalr   $t9
/* 0CE0 */ nop
/* 0CE4 */ lw     $gp, 0x28($sp)
.LCE8:
/* 0CE8 */ lw     $t1, GOT_D_8008C950($gp)
/* 0CEC */ or     $a0, $s1, $zero
/* 0CF0 */ lw     $a1, 0x67C($s0)
/* 0CF4 */ lbu    $t1, 0x0($t1)
/* 0CF8 */ lui    $at, 0x4F80
/* 0CFC */ mtc1   $t1, $f10
/* 0D00 */ bgez   $t1, .LD14
/* 0D04 */ cvt.s.w $f10, $f10
/* 0D08 */ mtc1   $at, $f16
/* 0D0C */ nop
/* 0D10 */ add.s  $f10, $f10, $f16
.LD14:
/* 0D14 */ lw     $t9, GOT_objAdvanceAnim($gp)
/* 0D18 */ mfc1   $a2, $f10
/* 0D1C */ addiu  $a3, $sp, 0x44
/* 0D20 */ jalr   $t9
/* 0D24 */ nop
/* 0D28 */ beqz   $v0, .LE50
/* 0D2C */ lw     $gp, 0x28($sp)
/* 0D30 */ lh     $v0, 0xA0($s1)
/* 0D34 */ addiu  $at, $zero, 0x2
/* 0D38 */ or     $a0, $s1, $zero
/* 0D3C */ beql   $v0, $at, .LD58
/* 0D40 */ addiu  $at, $zero, 0x14
/* 0D44 */ lbu    $t2, 0x916($s0)
/* 0D48 */ andi   $t3, $t2, 0xFFFE
/* 0D4C */ sb     $t3, 0x916($s0)
/* 0D50 */ lh     $v0, 0xA0($s1)
/* 0D54 */ addiu  $at, $zero, 0x14
.LD58:
/* 0D58 */ bnel   $v0, $at, .LD8C
/* 0D5C */ lbu    $t4, 0xAF($s1)
/* 0D60 */ lw     $t9, GOT_objSetAnim($gp)
/* 0D64 */ addiu  $a1, $zero, 0x15
/* 0D68 */ addiu  $a2, $zero, 0x0
/* 0D6C */ jalr   $t9
/* 0D70 */ or     $a3, $zero, $zero
/* 0D74 */ lw     $gp, 0x28($sp)
/* 0D78 */ lw     $at, GOT_ro($gp)
/* 0D7C */ lwc1   $f18, %lo(ro_114)($at)
/* 0D80 */ b      .LD94
/* 0D84 */ swc1   $f18, 0x67C($s0)
/* 0D88 */ lbu    $t4, 0xAF($s1)
.LD8C:
/* 0D8C */ andi   $t5, $t4, 0xFFEF
/* 0D90 */ sb     $t5, 0xAF($s1)
.LD94:
/* 0D94 */ lh     $t6, 0xA0($s1)
/* 0D98 */ bnez   $t6, .LE50
/* 0D9C */ nop
/* 0DA0 */ lw     $t9, GOT_mathRnd($gp)
/* 0DA4 */ or     $a0, $zero, $zero
/* 0DA8 */ addiu  $a1, $zero, 0x6
/* 0DAC */ jalr   $t9
/* 0DB0 */ nop
/* 0DB4 */ bnez   $v0, .LE50
/* 0DB8 */ lw     $gp, 0x28($sp)
/* 0DBC */ lbu    $v0, 0x8FC($s0)
/* 0DC0 */ lw     $t7, GOT_data($gp)
/* 0DC4 */ addiu  $at, $zero, -0x1
/* 0DC8 */ sll    $t8, $v0, 2
/* 0DCC */ addiu  $t7, $t7, %lo(data_34)
/* 0DD0 */ addu   $t0, $t8, $t7
/* 0DD4 */ lw     $v1, 0x0($t0)
/* 0DD8 */ or     $v0, $t8, $zero
/* 0DDC */ or     $a0, $s1, $zero
/* 0DE0 */ beq    $v1, $at, .LE30
/* 0DE4 */ addiu  $a2, $zero, 0x0
/* 0DE8 */ lw     $t9, GOT_objSetBlendTime($gp)
/* 0DEC */ or     $a0, $s1, $zero
/* 0DF0 */ addiu  $a1, $zero, 0xA
/* 0DF4 */ jalr   $t9
/* 0DF8 */ sw     $v1, 0x74($sp)
/* 0DFC */ lw     $gp, 0x28($sp)
/* 0E00 */ or     $a0, $s1, $zero
/* 0E04 */ lw     $a1, 0x74($sp)
/* 0E08 */ lw     $t9, GOT_objSetAnim($gp)
/* 0E0C */ addiu  $a2, $zero, 0x0
/* 0E10 */ or     $a3, $zero, $zero
/* 0E14 */ jalr   $t9
/* 0E18 */ nop
/* 0E1C */ lbu    $t9, 0x916($s0)
/* 0E20 */ lw     $gp, 0x28($sp)
/* 0E24 */ ori    $t1, $t9, 0x1
/* 0E28 */ b      .LE50
/* 0E2C */ sb     $t1, 0x916($s0)
.LE30:
/* 0E30 */ lw     $t2, GOT_data($gp)
/* 0E34 */ lw     $t9, GOT_objSetAnim($gp)
/* 0E38 */ or     $a3, $zero, $zero
/* 0E3C */ addiu  $t2, $t2, %lo(data_3C)
/* 0E40 */ addu   $t3, $v0, $t2
/* 0E44 */ jalr   $t9
/* 0E48 */ lw     $a1, 0x0($t3)
/* 0E4C */ lw     $gp, 0x28($sp)
.LE50:
/* 0E50 */ lw     $t9, GOT_text($gp)
/* 0E54 */ lw     $a2, GOT_data($gp)
/* 0E58 */ or     $a0, $s1, $zero
/* 0E5C */ addiu  $t9, $t9, %lo(GPBoneHead_playAnimEvents)
/* 0E60 */ addiu  $a1, $sp, 0x44
/* 0E64 */ jalr   $t9
/* 0E68 */ addiu  $a2, $a2, %lo(data_0)
/* 0E6C */ lw     $gp, 0x28($sp)
/* 0E70 */ sb     $v0, 0x918($s0)
/* 0E74 */ or     $a0, $zero, $zero
/* 0E78 */ lw     $t9, GOT_mathRnd($gp)
/* 0E7C */ addiu  $a1, $zero, 0x3C
/* 0E80 */ jalr   $t9
/* 0E84 */ nop
/* 0E88 */ bnez   $v0, .LED0
/* 0E8C */ lw     $gp, 0x28($sp)
/* 0E90 */ lw     $t9, GOT_mathRnd($gp)
/* 0E94 */ or     $a0, $zero, $zero
/* 0E98 */ addiu  $a1, $zero, 0x5
/* 0E9C */ jalr   $t9
/* 0EA0 */ nop
/* 0EA4 */ lw     $gp, 0x28($sp)
/* 0EA8 */ sll    $t4, $v0, 2
/* 0EAC */ or     $a0, $s1, $zero
/* 0EB0 */ lw     $t5, GOT_data($gp)
/* 0EB4 */ lw     $t9, GOT_objStartJawSoundFrom($gp)
/* 0EB8 */ addiu  $a1, $s0, 0x4DC
/* 0EBC */ addiu  $t5, $t5, %lo(data_8)
/* 0EC0 */ addu   $a2, $t4, $t5
/* 0EC4 */ jalr   $t9
/* 0EC8 */ or     $a3, $zero, $zero
/* 0ECC */ lw     $gp, 0x28($sp)
.LED0:
/* 0ED0 */ lw     $t9, GOT_objUpdateJawSound($gp)
/* 0ED4 */ or     $a0, $s1, $zero
/* 0ED8 */ addiu  $a1, $s0, 0x4DC
/* 0EDC */ jalr   $t9
/* 0EE0 */ nop
/* 0EE4 */ lw     $gp, 0x28($sp)
/* 0EE8 */ or     $a0, $s1, $zero
/* 0EEC */ addiu  $a1, $s0, 0x4B8
/* 0EF0 */ lw     $t9, GOT_objBlinkEyes($gp)
/* 0EF4 */ jalr   $t9
/* 0EF8 */ nop
/* 0EFC */ lw     $gp, 0x28($sp)
/* 0F00 */ or     $v0, $zero, $zero
.LF04:
/* 0F04 */ lw     $ra, 0x2C($sp)
/* 0F08 */ lw     $s0, 0x20($sp)
/* 0F0C */ lw     $s1, 0x24($sp)
/* 0F10 */ jr     $ra
/* 0F14 */ addiu  $sp, $sp, 0x80

# Creates six BoneDust objects around it.
glabel GPBoneHead_spawnBoneDust
/* 0F18 */ lui    $gp, 0x0
/* 0F1C */ ori    $gp, $gp, 0x0
/* 0F20 */ nop
/* 0F24 */ addiu  $sp, $sp, -0xB8
/* 0F28 */ sw     $s4, 0x2C($sp)
/* 0F2C */ or     $s4, $a0, $zero
/* 0F30 */ sw     $ra, 0x44($sp)
/* 0F34 */ sw     $fp, 0x40($sp)
/* 0F38 */ sw     $gp, 0x3C($sp)
/* 0F3C */ sw     $s7, 0x38($sp)
/* 0F40 */ sw     $s6, 0x34($sp)
/* 0F44 */ sw     $s5, 0x30($sp)
/* 0F48 */ sw     $s3, 0x28($sp)
/* 0F4C */ sw     $s2, 0x24($sp)
/* 0F50 */ sw     $s1, 0x20($sp)
/* 0F54 */ sw     $s0, 0x1C($sp)
/* 0F58 */ lw     $t7, GOT_data($gp)
/* 0F5C */ addiu  $t6, $sp, 0x70
/* 0F60 */ addiu  $t1, $sp, 0x5C
/* 0F64 */ addiu  $t7, $t7, %lo(data_88)
/* 0F68 */ addiu  $t0, $t7, 0x48
.LF6C:
/* 0F6C */ lw     $at, 0x0($t7)
/* 0F70 */ addiu  $t7, $t7, 0xC
/* 0F74 */ addiu  $t6, $t6, 0xC
/* 0F78 */ sw     $at, -0xC($t6)
/* 0F7C */ lw     $at, -0x8($t7)
/* 0F80 */ sw     $at, -0x8($t6)
/* 0F84 */ lw     $at, -0x4($t7)
/* 0F88 */ bne    $t7, $t0, .LF6C
/* 0F8C */ sw     $at, -0x4($t6)
/* 0F90 */ lw     $t2, GOT_data($gp)
/* 0F94 */ or     $s0, $a2, $zero
/* 0F98 */ addiu  $s2, $sp, 0x70
/* 0F9C */ addiu  $t2, $t2, %lo(data_D0)
/* 0FA0 */ lw     $at, 0x0($t2)
/* 0FA4 */ lw     $t5, 0x4($t2)
/* 0FA8 */ addiu  $s1, $sp, 0x5C
/* 0FAC */ sw     $at, 0x0($t1)
/* 0FB0 */ lw     $at, 0x8($t2)
/* 0FB4 */ sw     $t5, 0x4($t1)
/* 0FB8 */ lw     $t5, 0xC($t2)
/* 0FBC */ sw     $at, 0x8($t1)
/* 0FC0 */ lhu    $at, 0x10($t2)
/* 0FC4 */ or     $s5, $a1, $zero
/* 0FC8 */ addiu  $fp, $zero, 0x4
/* 0FCC */ addiu  $s7, $zero, 0xFF
/* 0FD0 */ addiu  $s6, $zero, 0x2
/* 0FD4 */ addiu  $s3, $zero, -0x1
/* 0FD8 */ sw     $t5, 0xC($t1)
/* 0FDC */ sh     $at, 0x10($t1)
.LFE0:
/* 0FE0 */ lw     $t9, GOT_objNewPlacement($gp)
/* 0FE4 */ addiu  $a0, $zero, 0x30
/* 0FE8 */ addiu  $a1, $zero, 0x49
/* 0FEC */ jalr   $t9
/* 0FF0 */ nop
/* 0FF4 */ lw     $gp, 0x3C($sp)
/* 0FF8 */ sw     $v0, 0x0($s0)
/* 0FFC */ sb     $s6, 0x1A($v0)
/* 1000 */ lw     $t9, 0x0($s0)
/* 1004 */ addiu  $a1, $zero, 0x5
/* 1008 */ or     $a3, $s3, $zero
/* 100C */ sh     $s3, 0x2C($t9)
/* 1010 */ lw     $t8, 0x0($s0)
/* 1014 */ addiu  $t9, $zero, 0x1
/* 1018 */ sh     $s3, 0x1C($t8)
/* 101C */ lwc1   $f6, 0xC($s4)
/* 1020 */ lwc1   $f4, 0x0($s2)
/* 1024 */ lw     $t0, 0x0($s0)
/* 1028 */ add.s  $f8, $f4, $f6
/* 102C */ swc1   $f8, 0x8($t0)
/* 1030 */ lwc1   $f16, 0x10($s4)
/* 1034 */ lwc1   $f10, 0x4($s2)
/* 1038 */ lw     $t7, 0x0($s0)
/* 103C */ add.s  $f18, $f10, $f16
/* 1040 */ swc1   $f18, 0xC($t7)
/* 1044 */ lwc1   $f6, 0x14($s4)
/* 1048 */ lwc1   $f4, 0x8($s2)
/* 104C */ lw     $t6, 0x0($s0)
/* 1050 */ add.s  $f8, $f4, $f6
/* 1054 */ swc1   $f8, 0x10($t6)
/* 1058 */ lw     $t4, 0x0($s0)
/* 105C */ sh     $s3, 0x24($t4)
/* 1060 */ lw     $t3, 0x0($s0)
/* 1064 */ sb     $s6, 0x4($t3)
/* 1068 */ lw     $t1, 0x0($s0)
/* 106C */ sb     $fp, 0x5($t1)
/* 1070 */ lw     $t2, 0x0($s0)
/* 1074 */ sb     $s7, 0x6($t2)
/* 1078 */ lw     $t5, 0x0($s0)
/* 107C */ sb     $s7, 0x7($t5)
/* 1080 */ lw     $t8, 0x0($s0)
/* 1084 */ sb     $t9, 0x27($t8)
/* 1088 */ lw     $t7, 0x0($s0)
/* 108C */ lbu    $t0, 0x0($s1)
/* 1090 */ sb     $t0, 0x28($t7)
/* 1094 */ lw     $t4, 0x0($s0)
/* 1098 */ lbu    $t6, 0x1($s1)
/* 109C */ sb     $t6, 0x29($t4)
/* 10A0 */ lw     $t1, 0x0($s0)
/* 10A4 */ lbu    $t3, 0x2($s1)
/* 10A8 */ sb     $t3, 0x2A($t1)
/* 10AC */ lw     $t9, GOT_objSetupObject($gp)
/* 10B0 */ lb     $a2, 0xAC($s4)
/* 10B4 */ lw     $a0, 0x0($s0)
/* 10B8 */ jalr   $t9
/* 10BC */ sw     $zero, 0x10($sp)
/* 10C0 */ addiu  $s1, $s1, 0x3
/* 10C4 */ addiu  $t2, $sp, 0x6E
/* 10C8 */ lw     $gp, 0x3C($sp)
/* 10CC */ addiu  $s0, $s0, 0x4
/* 10D0 */ addiu  $s2, $s2, 0xC
/* 10D4 */ addiu  $s5, $s5, 0x4
/* 10D8 */ bne    $s1, $t2, .LFE0
/* 10DC */ sw     $v0, -0x4($s5)
/* 10E0 */ lw     $ra, 0x44($sp)
/* 10E4 */ lw     $s0, 0x1C($sp)
/* 10E8 */ lw     $s1, 0x20($sp)
/* 10EC */ lw     $s2, 0x24($sp)
/* 10F0 */ lw     $s3, 0x28($sp)
/* 10F4 */ lw     $s4, 0x2C($sp)
/* 10F8 */ lw     $s5, 0x30($sp)
/* 10FC */ lw     $s6, 0x34($sp)
/* 1100 */ lw     $s7, 0x38($sp)
/* 1104 */ lw     $fp, 0x40($sp)
/* 1108 */ jr     $ra
/* 110C */ addiu  $sp, $sp, 0xB8

# Turns the bone dust around it; particles on the player when one is taken.
glabel GPBoneHead_updateBoneDust
/* 1110 */ lui    $gp, 0x0
/* 1114 */ ori    $gp, $gp, 0x0
/* 1118 */ nop
/* 111C */ addiu  $sp, $sp, -0xB8
/* 1120 */ sw     $s7, 0x40($sp)
/* 1124 */ sw     $s0, 0x24($sp)
/* 1128 */ or     $s0, $a1, $zero
/* 112C */ or     $s7, $a0, $zero
/* 1130 */ sw     $ra, 0x4C($sp)
/* 1134 */ sw     $fp, 0x48($sp)
/* 1138 */ sw     $gp, 0x44($sp)
/* 113C */ sw     $s6, 0x3C($sp)
/* 1140 */ sw     $s5, 0x38($sp)
/* 1144 */ sw     $s4, 0x34($sp)
/* 1148 */ sw     $s3, 0x30($sp)
/* 114C */ sw     $s2, 0x2C($sp)
/* 1150 */ sw     $s1, 0x28($sp)
/* 1154 */ sdc1   $f20, 0x18($sp)
/* 1158 */ sw     $a2, 0xC0($sp)
/* 115C */ sw     $a3, 0xC4($sp)
/* 1160 */ lw     $t7, GOT_data($gp)
/* 1164 */ sw     $zero, 0x9C($sp)
/* 1168 */ addiu  $t6, $sp, 0x68
/* 116C */ addiu  $t7, $t7, %lo(data_E4)
/* 1170 */ lw     $at, 0x0($t7)
/* 1174 */ lw     $t0, 0x4($t7)
/* 1178 */ sw     $at, 0x0($t6)
/* 117C */ lw     $at, 0x8($t7)
/* 1180 */ sw     $t0, 0x4($t6)
/* 1184 */ lw     $t0, 0xC($t7)
/* 1188 */ sw     $at, 0x8($t6)
/* 118C */ lhu    $at, 0x10($t7)
/* 1190 */ sw     $t0, 0xC($t6)
/* 1194 */ sh     $at, 0x10($t6)
/* 1198 */ lw     $t9, GOT_objGetPlayer($gp)
/* 119C */ jalr   $t9
/* 11A0 */ nop
/* 11A4 */ lw     $t1, 0xCC($sp)
/* 11A8 */ lui    $at, 0x4040
/* 11AC */ mtc1   $at, $f6
/* 11B0 */ lwc1   $f4, 0x10($s7)
/* 11B4 */ lw     $gp, 0x44($sp)
/* 11B8 */ or     $s5, $v0, $zero
/* 11BC */ or     $fp, $zero, $zero
/* 11C0 */ blez   $t1, .L1374
/* 11C4 */ add.s  $f20, $f4, $f6
/* 11C8 */ or     $s4, $s0, $zero
/* 11CC */ addiu  $s3, $zero, 0x1E
/* 11D0 */ lw     $s2, GOT_gDLL_partfx($gp)
/* 11D4 */ addiu  $s1, $sp, 0x7C
/* 11D8 */ lw     $s0, 0x0($s4)
.L11DC:
/* 11DC */ beql   $s0, $zero, .L1364
/* 11E0 */ lw     $t3, 0xCC($sp)
/* 11E4 */ lw     $t2, 0xDC($s0)
/* 11E8 */ beql   $t2, $zero, .L123C
/* 11EC */ lwc1   $f8, 0xC($s0)
/* 11F0 */ or     $s0, $zero, $zero
.L11F4:
/* 11F4 */ lw     $t4, 0x0($s2)
/* 11F8 */ addiu  $t3, $zero, -0x1
/* 11FC */ sw     $t3, 0x10($sp)
/* 1200 */ sw     $zero, 0x14($sp)
/* 1204 */ lw     $t5, 0x0($t4)
/* 1208 */ or     $a0, $s5, $zero
/* 120C */ addiu  $a1, $zero, 0x353
/* 1210 */ lw     $t9, 0x8($t5)  # gDLL_partfx[1]
/* 1214 */ or     $a2, $s1, $zero
/* 1218 */ or     $a3, $zero, $zero
/* 121C */ jalr   $t9
/* 1220 */ nop
/* 1224 */ addiu  $s0, $s0, 0x1
/* 1228 */ bne    $s0, $s3, .L11F4
/* 122C */ lw     $gp, 0x44($sp)
/* 1230 */ b      .L1360
/* 1234 */ sw     $zero, 0x0($s4)
/* 1238 */ lwc1   $f8, 0xC($s0)
.L123C:
/* 123C */ lwc1   $f10, 0xC($s7)
/* 1240 */ lw     $t9, GOT_vec3fRotate($gp)
/* 1244 */ lh     $t7, 0xC2($sp)
/* 1248 */ sub.s  $f16, $f8, $f10
/* 124C */ lh     $t0, 0xC6($sp)
/* 1250 */ lh     $t1, 0xCA($sp)
/* 1254 */ sll    $t2, $fp, 2
/* 1258 */ swc1   $f16, 0xA4($sp)
/* 125C */ lw     $t8, 0x0($s4)
/* 1260 */ lwc1   $f4, 0x10($s7)
/* 1264 */ subu   $t2, $t2, $fp
/* 1268 */ lwc1   $f18, 0x10($t8)
/* 126C */ addiu  $t3, $sp, 0x68
/* 1270 */ addiu  $t4, $zero, 0x1
/* 1274 */ sub.s  $f6, $f18, $f4
/* 1278 */ addu   $s6, $t2, $t3
/* 127C */ addiu  $a0, $sp, 0xB0
/* 1280 */ addiu  $a1, $sp, 0xA4
/* 1284 */ swc1   $f6, 0xA8($sp)
/* 1288 */ lw     $t6, 0x0($s4)
/* 128C */ lwc1   $f10, 0x14($s7)
/* 1290 */ lwc1   $f8, 0x14($t6)
/* 1294 */ sw     $t4, 0x9C($sp)
/* 1298 */ sh     $t7, 0xB0($sp)
/* 129C */ sub.s  $f16, $f8, $f10
/* 12A0 */ sh     $t0, 0xB2($sp)
/* 12A4 */ sh     $t1, 0xB4($sp)
/* 12A8 */ jalr   $t9
/* 12AC */ swc1   $f16, 0xAC($sp)
/* 12B0 */ lwc1   $f18, 0xA4($sp)
/* 12B4 */ lwc1   $f4, 0xC($s7)
/* 12B8 */ lw     $t5, 0x0($s4)
/* 12BC */ lw     $gp, 0x44($sp)
/* 12C0 */ add.s  $f6, $f18, $f4
/* 12C4 */ swc1   $f6, 0xC($t5)
/* 12C8 */ lwc1   $f10, 0x10($s7)
/* 12CC */ lwc1   $f8, 0xA8($sp)
/* 12D0 */ lw     $t9, 0x0($s4)
/* 12D4 */ add.s  $f16, $f8, $f10
/* 12D8 */ swc1   $f16, 0x10($t9)
/* 12DC */ lw     $s0, 0x0($s4)
/* 12E0 */ lwc1   $f0, 0x10($s0)
/* 12E4 */ c.lt.s $f0, $f20
/* 12E8 */ nop
/* 12EC */ bc1fl  .L1308
/* 12F0 */ lwc1   $f6, 0xAC($sp)
/* 12F4 */ sub.s  $f18, $f20, $f0
/* 12F8 */ add.s  $f4, $f18, $f20
/* 12FC */ swc1   $f4, 0x10($s0)
/* 1300 */ lw     $s0, 0x0($s4)
/* 1304 */ lwc1   $f6, 0xAC($sp)
.L1308:
/* 1308 */ lwc1   $f8, 0x14($s7)
/* 130C */ addiu  $t0, $zero, -0x1
/* 1310 */ addiu  $a1, $zero, 0x357
/* 1314 */ add.s  $f10, $f6, $f8
/* 1318 */ or     $a2, $s1, $zero
/* 131C */ or     $a3, $zero, $zero
/* 1320 */ swc1   $f10, 0x14($s0)
/* 1324 */ lbu    $t8, 0x0($s6)
/* 1328 */ lw     $t1, 0x0($s2)
/* 132C */ sh     $t8, 0x80($sp)
/* 1330 */ lbu    $t6, 0x1($s6)
/* 1334 */ sh     $t6, 0x7E($sp)
/* 1338 */ lbu    $t7, 0x2($s6)
/* 133C */ sh     $t7, 0x7C($sp)
/* 1340 */ lw     $a0, 0x0($s4)
/* 1344 */ sw     $zero, 0x14($sp)
/* 1348 */ sw     $t0, 0x10($sp)
/* 134C */ lw     $t2, 0x0($t1)
/* 1350 */ lw     $t9, 0x8($t2)  # gDLL_partfx[1]
/* 1354 */ jalr   $t9
/* 1358 */ nop
/* 135C */ lw     $gp, 0x44($sp)
.L1360:
/* 1360 */ lw     $t3, 0xCC($sp)
.L1364:
/* 1364 */ addiu  $fp, $fp, 0x1
/* 1368 */ addiu  $s4, $s4, 0x4
/* 136C */ bnel   $fp, $t3, .L11DC
/* 1370 */ lw     $s0, 0x0($s4)
.L1374:
/* 1374 */ lw     $v0, 0x9C($sp)
/* 1378 */ lw     $ra, 0x4C($sp)
/* 137C */ ldc1   $f20, 0x18($sp)
/* 1380 */ lw     $s0, 0x24($sp)
/* 1384 */ lw     $s1, 0x28($sp)
/* 1388 */ lw     $s2, 0x2C($sp)
/* 138C */ lw     $s3, 0x30($sp)
/* 1390 */ lw     $s4, 0x34($sp)
/* 1394 */ lw     $s5, 0x38($sp)
/* 1398 */ lw     $s6, 0x3C($sp)
/* 139C */ lw     $s7, 0x40($sp)
/* 13A0 */ lw     $fp, 0x48($sp)
/* 13A4 */ jr     $ra
/* 13A8 */ addiu  $sp, $sp, 0xB8

# True when no object of the list is left.
glabel GPBoneHead_isAllTaken
/* 13AC */ addiu  $a1, $a1, -0x1
/* 13B0 */ beqz   $a1, .L1454
/* 13B4 */ andi   $a2, $a1, 0x3
/* 13B8 */ negu   $a2, $a2
/* 13BC */ beqz   $a2, .L13F0
/* 13C0 */ addu   $v0, $a2, $a1
/* 13C4 */ sll    $t6, $a1, 2
/* 13C8 */ addu   $v1, $a0, $t6
.L13CC:
/* 13CC */ lw     $t7, 0x0($v1)
/* 13D0 */ addiu  $a1, $a1, -0x1
/* 13D4 */ beqz   $t7, .L13E4
/* 13D8 */ nop
/* 13DC */ jr     $ra
/* 13E0 */ or     $v0, $zero, $zero
.L13E4:
/* 13E4 */ bne    $v0, $a1, .L13CC
/* 13E8 */ addiu  $v1, $v1, -0x4
/* 13EC */ beqz   $a1, .L1454
.L13F0:
/* 13F0 */ sll    $v0, $a1, 2
/* 13F4 */ addu   $v1, $a0, $v0
.L13F8:
/* 13F8 */ lw     $t8, 0x0($v1)
/* 13FC */ addiu  $v0, $v0, -0x10
/* 1400 */ beql   $t8, $zero, .L1414
/* 1404 */ lw     $t9, -0x4($v1)
/* 1408 */ jr     $ra
/* 140C */ or     $v0, $zero, $zero
/* 1410 */ lw     $t9, -0x4($v1)
.L1414:
/* 1414 */ beql   $t9, $zero, .L1428
/* 1418 */ lw     $t0, -0x8($v1)
/* 141C */ jr     $ra
/* 1420 */ or     $v0, $zero, $zero
/* 1424 */ lw     $t0, -0x8($v1)
.L1428:
/* 1428 */ beql   $t0, $zero, .L143C
/* 142C */ lw     $t1, -0xC($v1)
/* 1430 */ jr     $ra
/* 1434 */ or     $v0, $zero, $zero
/* 1438 */ lw     $t1, -0xC($v1)
.L143C:
/* 143C */ beqz   $t1, .L144C
/* 1440 */ nop
/* 1444 */ jr     $ra
/* 1448 */ or     $v0, $zero, $zero
.L144C:
/* 144C */ bnez   $v0, .L13F8
/* 1450 */ addiu  $v1, $v1, -0x10
.L1454:
/* 1454 */ addiu  $v0, $zero, 0x1
/* 1458 */ jr     $ra
/* 145C */ nop

# Plays the sounds of the animation events; returns the last step event.
glabel GPBoneHead_playAnimEvents
/* 1460 */ lui    $gp, 0x0
/* 1464 */ ori    $gp, $gp, 0x0
/* 1468 */ nop
/* 146C */ addiu  $sp, $sp, -0x48
/* 1470 */ sw     $s4, 0x38($sp)
/* 1474 */ sw     $s3, 0x34($sp)
/* 1478 */ sw     $s0, 0x28($sp)
/* 147C */ or     $s0, $a1, $zero
/* 1480 */ or     $s3, $a2, $zero
/* 1484 */ or     $s4, $a0, $zero
/* 1488 */ sw     $ra, 0x44($sp)
/* 148C */ sw     $gp, 0x40($sp)
/* 1490 */ sw     $s5, 0x3C($sp)
/* 1494 */ sw     $s2, 0x30($sp)
/* 1498 */ sw     $s1, 0x2C($sp)
/* 149C */ lb     $v1, 0x1B($s0)
/* 14A0 */ or     $s2, $zero, $zero
/* 14A4 */ or     $s1, $s0, $zero
/* 14A8 */ blez   $v1, .L15F4
/* 14AC */ nop
/* 14B0 */ lw     $s5, GOT_gDLL_amsfx($gp)
/* 14B4 */ lbu    $t6, 0x13($s1)
.L14B8:
/* 14B8 */ sltiu  $at, $t6, 0xA
/* 14BC */ beql   $at, $zero, .L15E4
/* 14C0 */ addu   $v0, $v1, $s0
/* 14C4 */ lw     $at, GOT_ro($gp)
/* 14C8 */ sll    $t6, $t6, 2
/* 14CC */ addu   $at, $at, $t6
/* 14D0 */ lw     $t6, %lo(jtbl_118)($at)
/* 14D4 */ addu   $t6, $t6, $gp
/* 14D8 */ jr     $t6
/* 14DC */ nop
.L14E0:
/* 14E0 */ beqz   $s3, .L1520
/* 14E4 */ nop
/* 14E8 */ lhu    $a1, 0x0($s3)
/* 14EC */ lw     $t7, 0x0($s5)
/* 14F0 */ sw     $zero, 0x18($sp)
/* 14F4 */ sw     $zero, 0x14($sp)
/* 14F8 */ sw     $zero, 0x10($sp)
/* 14FC */ lw     $t8, 0x0($t7)
/* 1500 */ or     $a0, $s4, $zero
/* 1504 */ addiu  $a2, $zero, 0x7F
/* 1508 */ lw     $t9, 0xC($t8)  # gDLL_amsfx[2]
/* 150C */ or     $a3, $zero, $zero
/* 1510 */ jalr   $t9
/* 1514 */ nop
/* 1518 */ lw     $gp, 0x40($sp)
/* 151C */ lb     $v1, 0x1B($s0)
.L1520:
/* 1520 */ b      .L15E4
/* 1524 */ addu   $v0, $v1, $s0
.L1528:
/* 1528 */ beqz   $s3, .L1568
/* 152C */ nop
/* 1530 */ lhu    $a1, 0x2($s3)
/* 1534 */ lw     $t0, 0x0($s5)
/* 1538 */ sw     $zero, 0x18($sp)
/* 153C */ sw     $zero, 0x14($sp)
/* 1540 */ sw     $zero, 0x10($sp)
/* 1544 */ lw     $t1, 0x0($t0)
/* 1548 */ or     $a0, $s4, $zero
/* 154C */ addiu  $a2, $zero, 0x7F
/* 1550 */ lw     $t9, 0xC($t1)  # gDLL_amsfx[2]
/* 1554 */ or     $a3, $zero, $zero
/* 1558 */ jalr   $t9
/* 155C */ nop
/* 1560 */ lw     $gp, 0x40($sp)
/* 1564 */ lb     $v1, 0x1B($s0)
.L1568:
/* 1568 */ b      .L15E4
/* 156C */ addu   $v0, $v1, $s0
.L1570:
/* 1570 */ addiu  $s2, $zero, 0x1
/* 1574 */ b      .L15E4
/* 1578 */ addu   $v0, $v1, $s0
.L157C:
/* 157C */ addiu  $s2, $zero, 0x2
/* 1580 */ b      .L15E4
/* 1584 */ addu   $v0, $v1, $s0
.L1588:
/* 1588 */ addiu  $s2, $zero, 0x3
/* 158C */ b      .L15E4
/* 1590 */ addu   $v0, $v1, $s0
.L1594:
/* 1594 */ addiu  $s2, $zero, 0x4
/* 1598 */ b      .L15E4
/* 159C */ addu   $v0, $v1, $s0
.L15A0:
/* 15A0 */ lw     $t2, 0x0($s5)
/* 15A4 */ sw     $zero, 0x10($sp)
/* 15A8 */ sw     $zero, 0x14($sp)
/* 15AC */ sw     $zero, 0x18($sp)
/* 15B0 */ lw     $t3, 0x0($t2)
/* 15B4 */ or     $a0, $s4, $zero
/* 15B8 */ addiu  $a1, $zero, 0x8EB
/* 15BC */ lw     $t9, 0xC($t3)  # gDLL_amsfx[2]
/* 15C0 */ addiu  $a2, $zero, 0x7F
/* 15C4 */ or     $a3, $zero, $zero
/* 15C8 */ jalr   $t9
/* 15CC */ addiu  $s2, $zero, 0x5
/* 15D0 */ lb     $v1, 0x1B($s0)
/* 15D4 */ lw     $gp, 0x40($sp)
/* 15D8 */ b      .L15E4
/* 15DC */ addu   $v0, $v1, $s0
.L15E0:
/* 15E0 */ addu   $v0, $v1, $s0
.L15E4:
/* 15E4 */ addiu  $s1, $s1, 0x1
/* 15E8 */ sltu   $at, $s1, $v0
/* 15EC */ bnel   $at, $zero, .L14B8
/* 15F0 */ lbu    $t6, 0x13($s1)
.L15F4:
/* 15F4 */ beqz   $s2, .L1644
/* 15F8 */ lw     $s5, GOT_gDLL_amsfx($gp)
/* 15FC */ slti   $at, $s2, 0x5
/* 1600 */ beql   $at, $zero, .L1648
/* 1604 */ or     $v0, $s2, $zero
/* 1608 */ beql   $s3, $zero, .L1648
/* 160C */ or     $v0, $s2, $zero
/* 1610 */ lhu    $a1, 0x4($s3)
/* 1614 */ lw     $t4, 0x0($s5)
/* 1618 */ sw     $zero, 0x18($sp)
/* 161C */ sw     $zero, 0x14($sp)
/* 1620 */ sw     $zero, 0x10($sp)
/* 1624 */ lw     $t5, 0x0($t4)
/* 1628 */ or     $a0, $s4, $zero
/* 162C */ addiu  $a2, $zero, 0x7F
/* 1630 */ lw     $t9, 0xC($t5)  # gDLL_amsfx[2]
/* 1634 */ or     $a3, $zero, $zero
/* 1638 */ jalr   $t9
/* 163C */ nop
/* 1640 */ lw     $gp, 0x40($sp)
.L1644:
/* 1644 */ or     $v0, $s2, $zero
.L1648:
/* 1648 */ lw     $ra, 0x44($sp)
/* 164C */ lw     $s0, 0x28($sp)
/* 1650 */ lw     $s1, 0x2C($sp)
/* 1654 */ lw     $s2, 0x30($sp)
/* 1658 */ lw     $s3, 0x34($sp)
/* 165C */ lw     $s4, 0x38($sp)
/* 1660 */ lw     $s5, 0x3C($sp)
/* 1664 */ jr     $ra
/* 1668 */ addiu  $sp, $sp, 0x48
/* 166C */ nop

dll_rodata
ro_0:
    .asciz " Initalise Guardian State %i "
    .balign 4
    .asciz " GUARDIAN POS : %f %f %f \n"
    .balign 4
    .asciz " GUARDIAN FEET %i %f %f %f \n"
    .balign 4
    .asciz " part "
    .balign 4
    .asciz " Set Flag "
    .balign 4
    .asciz "Unknown give item type\n"
    .balign 4
    .asciz " HERE "
    .balign 4
    .asciz "\n Object Given %i Prob %i \n"
    .balign 4
    .asciz " animnum %i "
    .balign 4
ro_BC:
    .word 0x3BA3D70A  # 0.005f
ro_C0:
    .word 0x3DCCCCCD  # 0.1f
ro_C4:
    .word 0x3A83126F  # 0.001f
jtbl_C8:
    .gpword .L5E4
    .gpword .L600
    .gpword .L5EC
    .gpword .L600
    .gpword .L600
    .gpword .L600
    .gpword .L600
    .gpword .L600
    .gpword .L600
    .gpword .L600
    .gpword .L600
    .gpword .L600
    .gpword .L600
    .gpword .L5F4
    .gpword .L5FC
    .gpword .L600
ro_108:
    .word 0x3C23D70A  # 0.01f
ro_10C:
    .word 0x3C23D70A  # 0.01f
ro_110:
    .word 0x3A83126F  # 0.001f
ro_114:
    .word 0x3BA3D70A  # 0.005f
jtbl_118:
    .gpword .L14E0
    .gpword .L1570
    .gpword .L157C
    .gpword .L1588
    .gpword .L1594
    .gpword .L15E0
    .gpword .L15E0
    .gpword .L1528
    .gpword .L15E0
    .gpword .L15A0

dll_data
data_0:
    .word 0x08DD08DD
    .word 0x08EA0000
data_8:
    .word 0x08DD1000
    .word 0x08DE1000
    .word 0x08DF1000
    .word 0x08E01000
    .word 0x08E11000
data_1C:
    .word 0x00000000
    .word 0x00000001
data_24:
    .word 0x00000010
    .word 0x00000011
    .word 0x00000012
    .word 0x00000013
data_34:
    .word 0x00000012
    .word 0x00000000
data_3C:
    .word 0x00000000
    .word 0x00000015
    .word 0x00000014
    .word 0x00000014
    .word 0x3C23D70A  # 0.01f
    .word 0xBC23D70A  # -0.01f
data_54:
    .word 0x00000444
    .word 0x00000446
    .word 0x00000451
    .word 0x00000452
    .word 0x00000453
data_68:
    .word 0x001E003C
    .word 0x0050005A
    .word 0x00640000
data_74:
    .word 0x0005000F
    .word 0x000F0000
    .word 0x00000000
data_80:
    .word 0x00000007
    .word 0x00000008
data_88:
    .word 0x42340000  # 45f
    .word 0x42480000  # 50f
    .word 0x00000000
    .word 0x00000000
    .word 0x42480000  # 50f
    .word 0x41A00000  # 20f
    .word 0xC1A00000  # -20f
    .word 0x42480000  # 50f
    .word 0x00000000
    .word 0x00000000
    .word 0x42480000  # 50f
    .word 0xC1A00000  # -20f
    .word 0x41900000  # 18f
    .word 0x42480000  # 50f
    .word 0x41900000  # 18f
    .word 0xC1900000  # -18f
    .word 0x42480000  # 50f
    .word 0xC1900000  # -18f
data_D0:
    .word 0xFF000000
    .word 0xFF000000
    .word 0xFFFFFF00
    .word 0x00FFFFFF
    .word 0xFFFF0000
data_E4:
    .word 0xFF000000
    .word 0xFF000000
    .word 0xFFFFFF00
    .word 0x00FFFFFF
    .word 0xFFFF0000
    .word 0x00000000
    .word 0x00000000
