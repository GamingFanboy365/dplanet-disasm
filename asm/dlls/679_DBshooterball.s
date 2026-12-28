# DLL 679 (id 0x81D6): DBshooterball (objects: DBshooterball)
# text 0xE60, rodata 0x40, data 0x10, bss 0x0
.include "dll.inc"

dll_header 9, 1, 1
dll_ctor   DBshooterball_ctor
dll_dtor   DBshooterball_dtor
dll_export DBshooterball_setup  # 0
dll_export DBshooterball_control  # 1
dll_export DBshooterball_update  # 2
dll_export DBshooterball_print  # 3
dll_export DBshooterball_free  # 4
dll_export DBshooterball_getModelFlags  # 5
dll_export DBshooterball_getStateSize  # 6
dll_export DBshooterball_activate  # 7
dll_export DBshooterball_isReady  # 8
dll_header_end

dll_got
got_import bitTableGet, 0x10
got_import objSetAnim, 0x14
got_import objAddObjectType, 0x18
got_import objGetPlayer, 0x1C
got_import mathRnd, 0x20
got_import gDLL_amsfx, 0x24
got_import gDLL_partfx, 0x28
got_import D_8008C950, 0x2C
got_import D_8008C958, 0x30
got_import objAdvanceAnim, 0x34
got_import objGetHit, 0x38
got_import joyGetPressed, 0x3C
got_import objHitsOff, 0x40
got_import dllLoad, 0x44
got_import dllFree, 0x48
got_import objFreeObject, 0x4C
got_import bitTableSet, 0x50
got_import objDrawModel, 0x54
got_import objFreeObjectType, 0x58
got_import mathCosF, 0x5C
got_import mathSinF, 0x60
got_import objNewPlacement, 0x64
got_import objSetupObject, 0x68
got_import objFindTexture, 0x6C
dll_gp_relocs
    .word DBshooterball_setup
    .word DBshooterball_control
    .word DBshooterball_update
    .word DBshooterball_print
    .word DBshooterball_free
    .word DBshooterball_shoot
    .word DBshooterball_createShield
    .word DBshooterball_playFrames
    .word DBshooterball_setFrame
    .word DBshooterball_playFramesTo
    .word DBshooterball_createLight
dll_data_relocs
dll_got_end

dll_text

glabel DBshooterball_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel DBshooterball_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel DBshooterball_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x30
/* 0028 */ sw     $s3, 0x20($sp)
/* 002C */ sw     $s1, 0x18($sp)
/* 0030 */ sw     $s0, 0x14($sp)
/* 0034 */ or     $s0, $a1, $zero
/* 0038 */ or     $s1, $a2, $zero
/* 003C */ or     $s3, $a0, $zero
/* 0040 */ sw     $ra, 0x2C($sp)
/* 0044 */ sw     $gp, 0x28($sp)
/* 0048 */ sw     $s4, 0x24($sp)
/* 004C */ sw     $s2, 0x1C($sp)
/* 0050 */ lw     $t9, GOT_bitTableGet($gp)
/* 0054 */ lw     $s4, 0xB8($s3)
/* 0058 */ lh     $a0, 0x1E($s0)
/* 005C */ jalr   $t9
/* 0060 */ nop
/* 0064 */ beqz   $v0, .L78
/* 0068 */ lw     $gp, 0x28($sp)
/* 006C */ addiu  $t6, $zero, 0x2
/* 0070 */ b      .L7C
/* 0074 */ sb     $t6, 0x24($s4)
.L78:
/* 0078 */ sb     $zero, 0x24($s4)
.L7C:
/* 007C */ lb     $t7, 0x19($s0)
/* 0080 */ addiu  $t9, $zero, 0x6
/* 0084 */ addiu  $s2, $zero, 0x4
/* 0088 */ andi   $t8, $t7, 0xFF
/* 008C */ slti   $at, $t8, 0x7
/* 0090 */ bnez   $at, .L9C
/* 0094 */ sb     $t7, 0x26($s4)
/* 0098 */ sb     $t9, 0x26($s4)
.L9C:
/* 009C */ lh     $t0, 0x1C($s0)
/* 00A0 */ lui    $at, 0x42C8
/* 00A4 */ mtc1   $at, $f8
/* 00A8 */ mtc1   $t0, $f4
/* 00AC */ or     $s0, $zero, $zero
/* 00B0 */ cvt.s.w $f6, $f4
/* 00B4 */ div.s  $f10, $f6, $f8
/* 00B8 */ bnez   $s1, .LEC
/* 00BC */ swc1   $f10, 0x14($s4)
/* 00C0 */ or     $s1, $s4, $zero
.LC4:
/* 00C4 */ lw     $t9, GOT_text($gp)
/* 00C8 */ or     $a0, $s3, $zero
/* 00CC */ addiu  $t9, $t9, %lo(DBshooterball_createShield)
/* 00D0 */ jalr   $t9
/* 00D4 */ nop
/* 00D8 */ addiu  $s0, $s0, 0x1
/* 00DC */ lw     $gp, 0x28($sp)
/* 00E0 */ addiu  $s1, $s1, 0x4
/* 00E4 */ bne    $s0, $s2, .LC4
/* 00E8 */ sw     $v0, -0x4($s1)
.LEC:
/* 00EC */ lw     $v0, 0x54($s3)
/* 00F0 */ or     $a0, $s3, $zero
/* 00F4 */ or     $a1, $zero, $zero
/* 00F8 */ lh     $t1, 0x58($v0)
/* 00FC */ addiu  $a2, $zero, 0x0
/* 0100 */ or     $a3, $zero, $zero
/* 0104 */ ori    $t2, $t1, 0x1
/* 0108 */ sh     $t2, 0x58($v0)
/* 010C */ lw     $t9, GOT_objSetAnim($gp)
/* 0110 */ jalr   $t9
/* 0114 */ nop
/* 0118 */ lw     $gp, 0x28($sp)
/* 011C */ or     $a0, $s3, $zero
/* 0120 */ addiu  $a1, $zero, 0x2B
/* 0124 */ lw     $t9, GOT_objAddObjectType($gp)
/* 0128 */ jalr   $t9
/* 012C */ nop
/* 0130 */ lw     $gp, 0x28($sp)
/* 0134 */ sb     $zero, 0x25($s4)
/* 0138 */ sw     $zero, 0x1C($s4)
/* 013C */ lw     $ra, 0x2C($sp)
/* 0140 */ lw     $s0, 0x14($sp)
/* 0144 */ lw     $s1, 0x18($sp)
/* 0148 */ lw     $s2, 0x1C($sp)
/* 014C */ lw     $s3, 0x20($sp)
/* 0150 */ lw     $s4, 0x24($sp)
/* 0154 */ jr     $ra
/* 0158 */ addiu  $sp, $sp, 0x30

# export 1
glabel DBshooterball_control
/* 015C */ lui    $gp, 0x0
/* 0160 */ ori    $gp, $gp, 0x0
/* 0164 */ nop
/* 0168 */ addiu  $sp, $sp, -0x60
/* 016C */ sw     $s3, 0x34($sp)
/* 0170 */ or     $s3, $a0, $zero
/* 0174 */ sw     $ra, 0x3C($sp)
/* 0178 */ sw     $gp, 0x38($sp)
/* 017C */ sw     $s2, 0x30($sp)
/* 0180 */ sw     $s1, 0x2C($sp)
/* 0184 */ sw     $s0, 0x28($sp)
/* 0188 */ lw     $t9, GOT_objGetPlayer($gp)
/* 018C */ jalr   $t9
/* 0190 */ nop
/* 0194 */ sw     $v0, 0x5C($sp)
/* 0198 */ lw     $t6, 0x4C($s3)
/* 019C */ lw     $gp, 0x38($sp)
/* 01A0 */ addiu  $at, $zero, 0x1
/* 01A4 */ sw     $t6, 0x58($sp)
/* 01A8 */ lw     $s2, 0xB8($s3)
/* 01AC */ lbu    $v1, 0x24($s2)
/* 01B0 */ beqz   $v1, .L1D0
/* 01B4 */ nop
/* 01B8 */ beq    $v1, $at, .L374
/* 01BC */ addiu  $at, $zero, 0x2
/* 01C0 */ beql   $v1, $at, .L3F8
/* 01C4 */ lbu    $v0, 0x26($s2)
/* 01C8 */ b      .L3F8
/* 01CC */ lbu    $v0, 0x26($s2)
.L1D0:
/* 01D0 */ lw     $t9, GOT_mathRnd($gp)
/* 01D4 */ or     $a0, $zero, $zero
/* 01D8 */ addiu  $a1, $zero, 0x40
/* 01DC */ jalr   $t9
/* 01E0 */ nop
/* 01E4 */ bnez   $v0, .L224
/* 01E8 */ lw     $gp, 0x38($sp)
/* 01EC */ lw     $t7, GOT_gDLL_amsfx($gp)
/* 01F0 */ sw     $zero, 0x10($sp)
/* 01F4 */ sw     $zero, 0x14($sp)
/* 01F8 */ lw     $t7, 0x0($t7)
/* 01FC */ sw     $zero, 0x18($sp)
/* 0200 */ or     $a0, $s3, $zero
/* 0204 */ lw     $t8, 0x0($t7)
/* 0208 */ addiu  $a1, $zero, 0xA33
/* 020C */ addiu  $a2, $zero, 0x7F
/* 0210 */ lw     $t9, 0xC($t8)  # gDLL_amsfx[2]
/* 0214 */ or     $a3, $zero, $zero
/* 0218 */ jalr   $t9
/* 021C */ nop
/* 0220 */ lw     $gp, 0x38($sp)
.L224:
/* 0224 */ lbu    $t0, 0x25($s2)
/* 0228 */ addiu  $t2, $zero, 0x1
/* 022C */ or     $s1, $zero, $zero
/* 0230 */ andi   $t1, $t0, 0x1
/* 0234 */ beqz   $t1, .L36C
/* 0238 */ nop
/* 023C */ lbu    $t4, 0x28($s2)
/* 0240 */ lbu    $t9, 0x26($s2)
/* 0244 */ sb     $t2, 0x27($s2)
/* 0248 */ ori    $t7, $t4, 0x40
/* 024C */ sb     $t7, 0x28($s2)
/* 0250 */ ori    $t8, $t7, 0x80
/* 0254 */ addiu  $t0, $t9, -0x1
/* 0258 */ blez   $t0, .L298
/* 025C */ sb     $t8, 0x28($s2)
.L260:
/* 0260 */ lw     $t9, GOT_text($gp)
/* 0264 */ addiu  $s0, $s1, 0x1
/* 0268 */ or     $a1, $s0, $zero
/* 026C */ addiu  $t9, $t9, %lo(DBshooterball_setFrame)
/* 0270 */ or     $a0, $s3, $zero
/* 0274 */ jalr   $t9
/* 0278 */ addiu  $a2, $zero, 0x6
/* 027C */ lbu    $t1, 0x26($s2)
/* 0280 */ or     $s1, $s0, $zero
/* 0284 */ lw     $gp, 0x38($sp)
/* 0288 */ addiu  $t2, $t1, -0x1
/* 028C */ slt    $at, $s0, $t2
/* 0290 */ bnez   $at, .L260
/* 0294 */ nop
.L298:
/* 0298 */ lw     $t9, GOT_text($gp)
/* 029C */ or     $a0, $s3, $zero
/* 02A0 */ lw     $a1, 0x5C($sp)
/* 02A4 */ addiu  $t9, $t9, %lo(DBshooterball_shoot)
/* 02A8 */ jalr   $t9
/* 02AC */ lw     $a2, 0x14($s2)
/* 02B0 */ beqz   $v0, .L34C
/* 02B4 */ lw     $gp, 0x38($sp)
/* 02B8 */ lw     $t4, GOT_gDLL_partfx($gp)
/* 02BC */ addiu  $t3, $zero, -0x1
/* 02C0 */ sw     $t3, 0x10($sp)
/* 02C4 */ lw     $t4, 0x0($t4)
/* 02C8 */ sw     $zero, 0x14($sp)
/* 02CC */ or     $a0, $s3, $zero
/* 02D0 */ lw     $t5, 0x0($t4)
/* 02D4 */ addiu  $a1, $zero, 0x3C7
/* 02D8 */ or     $a2, $zero, $zero
/* 02DC */ lw     $t9, 0x8($t5)  # gDLL_partfx[1]
/* 02E0 */ addiu  $a3, $zero, 0x2
/* 02E4 */ jalr   $t9
/* 02E8 */ nop
/* 02EC */ lw     $gp, 0x38($sp)
/* 02F0 */ lw     $t6, 0x58($sp)
/* 02F4 */ or     $a0, $s3, $zero
/* 02F8 */ lw     $t9, GOT_text($gp)
/* 02FC */ addiu  $a1, $zero, 0x25D
/* 0300 */ lh     $a2, 0x1A($t6)
/* 0304 */ addiu  $t9, $t9, %lo(DBshooterball_createLight)
/* 0308 */ jalr   $t9
/* 030C */ nop
/* 0310 */ lw     $gp, 0x38($sp)
/* 0314 */ sw     $zero, 0x10($sp)
/* 0318 */ sw     $zero, 0x14($sp)
/* 031C */ lw     $t7, GOT_gDLL_amsfx($gp)
/* 0320 */ sw     $zero, 0x18($sp)
/* 0324 */ or     $a0, $s3, $zero
/* 0328 */ lw     $t7, 0x0($t7)
/* 032C */ addiu  $a1, $zero, 0xA2F
/* 0330 */ addiu  $a2, $zero, 0x7F
/* 0334 */ lw     $t8, 0x0($t7)
/* 0338 */ or     $a3, $zero, $zero
/* 033C */ lw     $t9, 0xC($t8)  # gDLL_amsfx[2]
/* 0340 */ jalr   $t9
/* 0344 */ nop
/* 0348 */ lw     $gp, 0x38($sp)
.L34C:
/* 034C */ lbu    $t0, 0x25($s2)
/* 0350 */ addiu  $t2, $zero, 0x1
/* 0354 */ sb     $t2, 0x24($s2)
/* 0358 */ andi   $t1, $t0, 0xFFFE
/* 035C */ sb     $t1, 0x25($s2)
/* 0360 */ lw     $t3, 0x58($sp)
/* 0364 */ lh     $t4, 0x1A($t3)
/* 0368 */ sw     $t4, 0x18($s2)
.L36C:
/* 036C */ b      .L3F8
/* 0370 */ lbu    $v0, 0x26($s2)
.L374:
/* 0374 */ lw     $t6, GOT_D_8008C950($gp)
/* 0378 */ lw     $t5, 0x18($s2)
/* 037C */ or     $s1, $zero, $zero
/* 0380 */ lbu    $t6, 0x0($t6)
/* 0384 */ subu   $t7, $t5, $t6
/* 0388 */ bgez   $t7, .L3EC
/* 038C */ sw     $t7, 0x18($s2)
/* 0390 */ lbu    $t0, 0x28($s2)
/* 0394 */ lbu    $t4, 0x26($s2)
/* 0398 */ sb     $zero, 0x24($s2)
/* 039C */ ori    $t2, $t0, 0x40
/* 03A0 */ sb     $t2, 0x28($s2)
/* 03A4 */ andi   $t3, $t2, 0x7F
/* 03A8 */ addiu  $t5, $t4, -0x1
/* 03AC */ blez   $t5, .L3EC
/* 03B0 */ sb     $t3, 0x28($s2)
.L3B4:
/* 03B4 */ lw     $t9, GOT_text($gp)
/* 03B8 */ addiu  $s0, $s1, 0x1
/* 03BC */ or     $a1, $s0, $zero
/* 03C0 */ addiu  $t9, $t9, %lo(DBshooterball_setFrame)
/* 03C4 */ or     $a0, $s3, $zero
/* 03C8 */ jalr   $t9
/* 03CC */ addiu  $a2, $zero, 0x8
/* 03D0 */ lbu    $t6, 0x26($s2)
/* 03D4 */ or     $s1, $s0, $zero
/* 03D8 */ lw     $gp, 0x38($sp)
/* 03DC */ addiu  $t7, $t6, -0x1
/* 03E0 */ slt    $at, $s0, $t7
/* 03E4 */ bnez   $at, .L3B4
/* 03E8 */ nop
.L3EC:
/* 03EC */ b      .L3F8
/* 03F0 */ lbu    $v0, 0x26($s2)
/* 03F4 */ lbu    $v0, 0x26($s2)
.L3F8:
/* 03F8 */ beqz   $v0, .L4FC
/* 03FC */ or     $a0, $s3, $zero
/* 0400 */ lw     $t9, GOT_text($gp)
/* 0404 */ or     $a1, $zero, $zero
/* 0408 */ addiu  $a2, $zero, 0x3
/* 040C */ addiu  $t9, $t9, %lo(DBshooterball_playFrames)
/* 0410 */ jalr   $t9
/* 0414 */ or     $a3, $zero, $zero
/* 0418 */ lw     $v0, 0x28($s2)
/* 041C */ lw     $gp, 0x38($sp)
/* 0420 */ sll    $t9, $v0, 1
/* 0424 */ bgez   $t9, .L4A4
/* 0428 */ srl    $t6, $v0, 31
/* 042C */ lbu    $t0, 0x26($s2)
/* 0430 */ or     $s1, $zero, $zero
/* 0434 */ addiu  $v0, $s2, 0x27
/* 0438 */ addiu  $t1, $t0, -0x1
/* 043C */ blez   $t1, .L4FC
/* 0440 */ nop
/* 0444 */ sw     $v0, 0x44($sp)
.L448:
/* 0448 */ lw     $t9, GOT_text($gp)
/* 044C */ lw     $v0, 0x44($sp)
/* 0450 */ addiu  $s0, $s1, 0x1
/* 0454 */ addiu  $t9, $t9, %lo(DBshooterball_playFramesTo)
/* 0458 */ or     $a1, $s0, $zero
/* 045C */ or     $a0, $s3, $zero
/* 0460 */ addiu  $a2, $zero, 0x8
/* 0464 */ or     $a3, $zero, $zero
/* 0468 */ jalr   $t9
/* 046C */ sw     $v0, 0x10($sp)
/* 0470 */ beqz   $v0, .L484
/* 0474 */ lw     $gp, 0x38($sp)
/* 0478 */ lbu    $t2, 0x28($s2)
/* 047C */ andi   $t3, $t2, 0xFFBF
/* 0480 */ sb     $t3, 0x28($s2)
.L484:
/* 0484 */ lbu    $t4, 0x26($s2)
/* 0488 */ or     $s1, $s0, $zero
/* 048C */ addiu  $t5, $t4, -0x1
/* 0490 */ slt    $at, $s0, $t5
/* 0494 */ bnez   $at, .L448
/* 0498 */ nop
/* 049C */ b      .L4FC
/* 04A0 */ nop
.L4A4:
/* 04A4 */ bnez   $t6, .L4FC
/* 04A8 */ nop
/* 04AC */ lbu    $t7, 0x26($s2)
/* 04B0 */ or     $s1, $zero, $zero
/* 04B4 */ addiu  $t8, $t7, -0x1
/* 04B8 */ blez   $t8, .L4FC
/* 04BC */ nop
.L4C0:
/* 04C0 */ lw     $t9, GOT_text($gp)
/* 04C4 */ addiu  $s0, $s1, 0x1
/* 04C8 */ or     $a1, $s0, $zero
/* 04CC */ addiu  $t9, $t9, %lo(DBshooterball_playFrames)
/* 04D0 */ or     $a0, $s3, $zero
/* 04D4 */ addiu  $a2, $zero, 0x5
/* 04D8 */ jalr   $t9
/* 04DC */ addiu  $a3, $zero, 0x1
/* 04E0 */ lbu    $t9, 0x26($s2)
/* 04E4 */ or     $s1, $s0, $zero
/* 04E8 */ lw     $gp, 0x38($sp)
/* 04EC */ addiu  $t0, $t9, -0x1
/* 04F0 */ slt    $at, $s0, $t0
/* 04F4 */ bnez   $at, .L4C0
/* 04F8 */ nop
.L4FC:
/* 04FC */ lw     $t9, GOT_objAdvanceAnim($gp)
/* 0500 */ lw     $a2, GOT_D_8008C958($gp)
/* 0504 */ lui    $a1, 0x3C88
/* 0508 */ ori    $a1, $a1, 0x8889
/* 050C */ or     $a0, $s3, $zero
/* 0510 */ or     $a3, $zero, $zero
/* 0514 */ jalr   $t9
/* 0518 */ lw     $a2, 0x0($a2)
/* 051C */ lw     $gp, 0x38($sp)
/* 0520 */ lw     $ra, 0x3C($sp)
/* 0524 */ lw     $s0, 0x28($sp)
/* 0528 */ lw     $s1, 0x2C($sp)
/* 052C */ lw     $s2, 0x30($sp)
/* 0530 */ lw     $s3, 0x34($sp)
/* 0534 */ jr     $ra
/* 0538 */ addiu  $sp, $sp, 0x60

# export 2
glabel DBshooterball_update
/* 053C */ lui    $gp, 0x0
/* 0540 */ ori    $gp, $gp, 0x0
/* 0544 */ nop
/* 0548 */ addiu  $sp, $sp, -0x70
/* 054C */ sw     $s1, 0x2C($sp)
/* 0550 */ or     $s1, $a0, $zero
/* 0554 */ sw     $ra, 0x34($sp)
/* 0558 */ sw     $gp, 0x30($sp)
/* 055C */ sw     $s0, 0x28($sp)
/* 0560 */ lw     $t7, GOT_data($gp)
/* 0564 */ lw     $s0, 0xB8($s1)
/* 0568 */ addiu  $t6, $sp, 0x60
/* 056C */ addiu  $t7, $t7, %lo(data_0)
/* 0570 */ lw     $at, 0x0($t7)
/* 0574 */ or     $a0, $s1, $zero
/* 0578 */ or     $a1, $zero, $zero
/* 057C */ sw     $at, 0x0($t6)
/* 0580 */ lhu    $at, 0x4($t7)
/* 0584 */ or     $a2, $zero, $zero
/* 0588 */ or     $a3, $zero, $zero
/* 058C */ sh     $at, 0x4($t6)
/* 0590 */ lw     $t9, GOT_objGetHit($gp)
/* 0594 */ lw     $t1, 0x4C($s1)
/* 0598 */ jalr   $t9
/* 059C */ sw     $t1, 0x40($sp)
/* 05A0 */ lw     $gp, 0x30($sp)
/* 05A4 */ or     $a0, $zero, $zero
/* 05A8 */ sw     $v0, 0x68($sp)
/* 05AC */ lw     $t9, GOT_joyGetPressed($gp)
/* 05B0 */ jalr   $t9
/* 05B4 */ nop
/* 05B8 */ andi   $t2, $v0, 0x400
/* 05BC */ lw     $gp, 0x30($sp)
/* 05C0 */ beqz   $t2, .L5CC
/* 05C4 */ lw     $v1, 0x68($sp)
/* 05C8 */ addiu  $v1, $zero, 0xF
.L5CC:
/* 05CC */ addiu  $at, $zero, 0xF
/* 05D0 */ bnel   $v1, $at, .L7D8
/* 05D4 */ lw     $ra, 0x34($sp)
/* 05D8 */ lw     $t3, GOT_gDLL_amsfx($gp)
/* 05DC */ lw     $a0, 0x20($s0)
/* 05E0 */ lw     $t3, 0x0($t3)
/* 05E4 */ lw     $t4, 0x0($t3)
/* 05E8 */ lw     $t9, 0x24($t4)  # gDLL_amsfx[8]
/* 05EC */ jalr   $t9
/* 05F0 */ nop
/* 05F4 */ beqz   $v0, .L61C
/* 05F8 */ lw     $gp, 0x30($sp)
/* 05FC */ lw     $t5, GOT_gDLL_amsfx($gp)
/* 0600 */ lw     $a0, 0x20($s0)
/* 0604 */ lw     $t5, 0x0($t5)
/* 0608 */ lw     $t8, 0x0($t5)
/* 060C */ lw     $t9, 0x1C($t8)  # gDLL_amsfx[6]
/* 0610 */ jalr   $t9
/* 0614 */ nop
/* 0618 */ lw     $gp, 0x30($sp)
.L61C:
/* 061C */ lw     $t6, GOT_gDLL_amsfx($gp)
/* 0620 */ sw     $zero, 0x10($sp)
/* 0624 */ sw     $zero, 0x14($sp)
/* 0628 */ lw     $t6, 0x0($t6)
/* 062C */ sw     $zero, 0x18($sp)
/* 0630 */ or     $a0, $s1, $zero
/* 0634 */ lw     $t7, 0x0($t6)
/* 0638 */ addiu  $a1, $zero, 0xA30
/* 063C */ addiu  $a2, $zero, 0x7F
/* 0640 */ lw     $t9, 0xC($t7)  # gDLL_amsfx[2]
/* 0644 */ or     $a3, $zero, $zero
/* 0648 */ jalr   $t9
/* 064C */ nop
/* 0650 */ lw     $gp, 0x30($sp)
/* 0654 */ addiu  $t0, $zero, -0x1
/* 0658 */ sw     $t0, 0x10($sp)
/* 065C */ lw     $t1, GOT_gDLL_partfx($gp)
/* 0660 */ sw     $zero, 0x14($sp)
/* 0664 */ or     $a0, $s1, $zero
/* 0668 */ lw     $t1, 0x0($t1)
/* 066C */ addiu  $a1, $zero, 0x3C7
/* 0670 */ or     $a2, $zero, $zero
/* 0674 */ lw     $t2, 0x0($t1)
/* 0678 */ addiu  $a3, $zero, 0x2
/* 067C */ lw     $t9, 0x8($t2)  # gDLL_partfx[1]
/* 0680 */ jalr   $t9
/* 0684 */ nop
/* 0688 */ lw     $gp, 0x30($sp)
/* 068C */ lbu    $t3, 0x26($s0)
/* 0690 */ or     $a0, $s1, $zero
/* 0694 */ lw     $t9, GOT_text($gp)
/* 0698 */ addiu  $t4, $t3, -0x1
/* 069C */ sb     $t4, 0x26($s0)
/* 06A0 */ addiu  $t9, $t9, %lo(DBshooterball_setFrame)
/* 06A4 */ andi   $a1, $t4, 0xFF
/* 06A8 */ jalr   $t9
/* 06AC */ or     $a2, $zero, $zero
/* 06B0 */ lbu    $t5, 0x26($s0)
/* 06B4 */ lw     $gp, 0x30($sp)
/* 06B8 */ bnel   $t5, $zero, .L7D8
/* 06BC */ lw     $ra, 0x34($sp)
/* 06C0 */ lw     $t9, GOT_objHitsOff($gp)
/* 06C4 */ or     $a0, $s1, $zero
/* 06C8 */ jalr   $t9
/* 06CC */ nop
/* 06D0 */ lw     $gp, 0x30($sp)
/* 06D4 */ lui    $at, 0x4000
/* 06D8 */ mtc1   $at, $f4
/* 06DC */ lw     $t9, GOT_dllLoad($gp)
/* 06E0 */ addiu  $a0, $zero, 0x104C
/* 06E4 */ addiu  $a1, $zero, 0x1
/* 06E8 */ jalr   $t9
/* 06EC */ swc1   $f4, 0x4C($sp)
/* 06F0 */ addiu  $t8, $zero, -0x1
/* 06F4 */ addiu  $t6, $sp, 0x60
/* 06F8 */ sw     $v0, 0x5C($sp)
/* 06FC */ sw     $t6, 0x14($sp)
/* 0700 */ sw     $t8, 0x10($sp)
/* 0704 */ lw     $t7, 0x0($v0)
/* 0708 */ lw     $gp, 0x30($sp)
/* 070C */ or     $a0, $s1, $zero
/* 0710 */ lw     $t9, 0x4($t7)
/* 0714 */ or     $a1, $zero, $zero
/* 0718 */ addiu  $a2, $sp, 0x44
/* 071C */ jalr   $t9
/* 0720 */ addiu  $a3, $zero, 0x2
/* 0724 */ lw     $gp, 0x30($sp)
/* 0728 */ lw     $a0, 0x5C($sp)
/* 072C */ lw     $t9, GOT_dllFree($gp)
/* 0730 */ jalr   $t9
/* 0734 */ nop
/* 0738 */ lw     $gp, 0x30($sp)
/* 073C */ or     $a0, $s1, $zero
/* 0740 */ addiu  $a1, $zero, 0x25E
/* 0744 */ lw     $t9, GOT_text($gp)
/* 0748 */ addiu  $a2, $zero, 0xC8
/* 074C */ addiu  $t9, $t9, %lo(DBshooterball_createLight)
/* 0750 */ jalr   $t9
/* 0754 */ nop
/* 0758 */ lw     $a0, 0x10($s0)
/* 075C */ lw     $gp, 0x30($sp)
/* 0760 */ beqz   $a0, .L77C
/* 0764 */ nop
/* 0768 */ lw     $t9, GOT_objFreeObject($gp)
/* 076C */ jalr   $t9
/* 0770 */ nop
/* 0774 */ lw     $gp, 0x30($sp)
/* 0778 */ sw     $zero, 0x10($s0)
.L77C:
/* 077C */ lw     $t0, GOT_gDLL_amsfx($gp)
/* 0780 */ sw     $zero, 0x10($sp)
/* 0784 */ sw     $zero, 0x14($sp)
/* 0788 */ lw     $t0, 0x0($t0)
/* 078C */ sw     $zero, 0x18($sp)
/* 0790 */ or     $a0, $s1, $zero
/* 0794 */ lw     $t1, 0x0($t0)
/* 0798 */ addiu  $a1, $zero, 0xA32
/* 079C */ addiu  $a2, $zero, 0x7F
/* 07A0 */ lw     $t9, 0xC($t1)  # gDLL_amsfx[2]
/* 07A4 */ or     $a3, $zero, $zero
/* 07A8 */ jalr   $t9
/* 07AC */ nop
/* 07B0 */ lw     $gp, 0x30($sp)
/* 07B4 */ addiu  $t2, $zero, 0x2
/* 07B8 */ sb     $t2, 0x24($s0)
/* 07BC */ lw     $t9, GOT_bitTableSet($gp)
/* 07C0 */ lw     $t3, 0x40($sp)
/* 07C4 */ addiu  $a1, $zero, 0x1
/* 07C8 */ jalr   $t9
/* 07CC */ lh     $a0, 0x1E($t3)
/* 07D0 */ lw     $gp, 0x30($sp)
/* 07D4 */ lw     $ra, 0x34($sp)
.L7D8:
/* 07D8 */ lw     $s0, 0x28($sp)
/* 07DC */ lw     $s1, 0x2C($sp)
/* 07E0 */ jr     $ra
/* 07E4 */ addiu  $sp, $sp, 0x70

# export 3
glabel DBshooterball_print
/* 07E8 */ lui    $gp, 0x0
/* 07EC */ ori    $gp, $gp, 0x0
/* 07F0 */ nop
/* 07F4 */ addiu  $sp, $sp, -0x28
/* 07F8 */ sw     $ra, 0x24($sp)
/* 07FC */ sw     $gp, 0x20($sp)
/* 0800 */ lb     $t6, 0x3F($sp)
/* 0804 */ lw     $v0, 0xB8($a0)
/* 0808 */ beql   $t6, $zero, .L844
/* 080C */ lw     $ra, 0x24($sp)
/* 0810 */ lbu    $t7, 0x24($v0)
/* 0814 */ addiu  $at, $zero, 0x2
/* 0818 */ lw     $t8, 0x38($sp)
/* 081C */ beql   $t7, $at, .L844
/* 0820 */ lw     $ra, 0x24($sp)
/* 0824 */ lw     $t9, GOT_objDrawModel($gp)
/* 0828 */ lui    $at, 0x3F80
/* 082C */ mtc1   $at, $f18
/* 0830 */ sw     $t8, 0x10($sp)
/* 0834 */ jalr   $t9
/* 0838 */ swc1   $f18, 0x14($sp)
/* 083C */ lw     $gp, 0x20($sp)
/* 0840 */ lw     $ra, 0x24($sp)
.L844:
/* 0844 */ addiu  $sp, $sp, 0x28
/* 0848 */ jr     $ra
/* 084C */ nop

# export 4
glabel DBshooterball_free
/* 0850 */ lui    $gp, 0x0
/* 0854 */ ori    $gp, $gp, 0x0
/* 0858 */ nop
/* 085C */ addiu  $sp, $sp, -0x28
/* 0860 */ sw     $s0, 0x14($sp)
/* 0864 */ or     $s0, $a1, $zero
/* 0868 */ sw     $ra, 0x24($sp)
/* 086C */ sw     $gp, 0x20($sp)
/* 0870 */ sw     $s2, 0x1C($sp)
/* 0874 */ sw     $s1, 0x18($sp)
/* 0878 */ lw     $t9, GOT_objFreeObjectType($gp)
/* 087C */ lw     $s2, 0xB8($a0)
/* 0880 */ addiu  $a1, $zero, 0x2B
/* 0884 */ jalr   $t9
/* 0888 */ nop
/* 088C */ lw     $a0, 0x1C($s2)
/* 0890 */ lw     $gp, 0x20($sp)
/* 0894 */ beql   $a0, $zero, .L8BC
/* 0898 */ lw     $a0, 0x20($s2)
/* 089C */ lw     $t6, GOT_gDLL_amsfx($gp)
/* 08A0 */ lw     $t6, 0x0($t6)
/* 08A4 */ lw     $t7, 0x0($t6)
/* 08A8 */ lw     $t9, 0x1C($t7)  # gDLL_amsfx[6]
/* 08AC */ jalr   $t9
/* 08B0 */ nop
/* 08B4 */ lw     $gp, 0x20($sp)
/* 08B8 */ lw     $a0, 0x20($s2)
.L8BC:
/* 08BC */ beqz   $a0, .L8E0
/* 08C0 */ nop
/* 08C4 */ lw     $t8, GOT_gDLL_amsfx($gp)
/* 08C8 */ lw     $t8, 0x0($t8)
/* 08CC */ lw     $t0, 0x0($t8)
/* 08D0 */ lw     $t9, 0x1C($t0)  # gDLL_amsfx[6]
/* 08D4 */ jalr   $t9
/* 08D8 */ nop
/* 08DC */ lw     $gp, 0x20($sp)
.L8E0:
/* 08E0 */ bnez   $s0, .L908
/* 08E4 */ nop
/* 08E8 */ lw     $a0, 0x10($s2)
/* 08EC */ beqz   $a0, .L908
/* 08F0 */ nop
/* 08F4 */ lw     $t9, GOT_objFreeObject($gp)
/* 08F8 */ jalr   $t9
/* 08FC */ nop
/* 0900 */ lw     $gp, 0x20($sp)
/* 0904 */ sw     $zero, 0x10($s2)
.L908:
/* 0908 */ bnez   $s0, .L940
/* 090C */ or     $s1, $s2, $zero
/* 0910 */ or     $s0, $zero, $zero
/* 0914 */ addiu  $s2, $zero, 0x10
.L918:
/* 0918 */ lw     $a0, 0x0($s1)
/* 091C */ lw     $t1, 0x68($a0)
/* 0920 */ lw     $t2, 0x0($t1)
/* 0924 */ lw     $t9, 0x28($t2)
/* 0928 */ jalr   $t9
/* 092C */ nop
/* 0930 */ addiu  $s0, $s0, 0x4
/* 0934 */ addiu  $s1, $s1, 0x4
/* 0938 */ bne    $s0, $s2, .L918
/* 093C */ lw     $gp, 0x20($sp)
.L940:
/* 0940 */ lw     $ra, 0x24($sp)
/* 0944 */ lw     $s0, 0x14($sp)
/* 0948 */ lw     $s1, 0x18($sp)
/* 094C */ lw     $s2, 0x1C($sp)
/* 0950 */ jr     $ra
/* 0954 */ addiu  $sp, $sp, 0x28

# export 5
glabel DBshooterball_getModelFlags
/* 0958 */ sw     $a0, 0x0($sp)
/* 095C */ or     $v0, $zero, $zero
/* 0960 */ jr     $ra
/* 0964 */ nop

# export 6
glabel DBshooterball_getStateSize
/* 0968 */ sw     $a0, 0x0($sp)
/* 096C */ sw     $a1, 0x4($sp)
/* 0970 */ addiu  $v0, $zero, 0x2C
/* 0974 */ jr     $ra
/* 0978 */ nop

# export 7; sets flag 1, returns 1 if it is in state 2
# export 7
glabel DBshooterball_activate
/* 097C */ lw     $v0, 0xB8($a0)
/* 0980 */ addiu  $at, $zero, 0x2
/* 0984 */ lbu    $t6, 0x25($v0)
/* 0988 */ lbu    $t8, 0x24($v0)
/* 098C */ ori    $t7, $t6, 0x1
/* 0990 */ bne    $t8, $at, .L9A0
/* 0994 */ sb     $t7, 0x25($v0)
/* 0998 */ jr     $ra
/* 099C */ addiu  $v0, $zero, 0x1
.L9A0:
/* 09A0 */ or     $v0, $zero, $zero
/* 09A4 */ jr     $ra
/* 09A8 */ nop

# export 8; is it in state 2?
# export 8
glabel DBshooterball_isReady
/* 09AC */ lw     $v1, 0xB8($a0)
/* 09B0 */ lbu    $v0, 0x24($v1)
/* 09B4 */ xori   $t6, $v0, 0x2
/* 09B8 */ sltiu  $v0, $t6, 0x1
/* 09BC */ jr     $ra
/* 09C0 */ nop

# takes a free one of its four bullets and fires it at the target
glabel DBshooterball_shoot
/* 09C4 */ lui    $gp, 0x0
/* 09C8 */ ori    $gp, $gp, 0x0
/* 09CC */ nop
/* 09D0 */ addiu  $sp, $sp, -0x68
/* 09D4 */ sw     $s2, 0x1C($sp)
/* 09D8 */ or     $s2, $a0, $zero
/* 09DC */ sw     $ra, 0x24($sp)
/* 09E0 */ sw     $gp, 0x20($sp)
/* 09E4 */ sw     $s1, 0x18($sp)
/* 09E8 */ sw     $s0, 0x14($sp)
/* 09EC */ sw     $a1, 0x6C($sp)
/* 09F0 */ sw     $a2, 0x70($sp)
/* 09F4 */ lw     $s1, 0xB8($s2)
/* 09F8 */ or     $s0, $zero, $zero
/* 09FC */ lw     $a0, 0x0($s1)
/* 0A00 */ lw     $t6, 0x68($a0)
/* 0A04 */ lw     $t7, 0x0($t6)
/* 0A08 */ lw     $t9, 0x20($t7)
/* 0A0C */ jalr   $t9
/* 0A10 */ nop
/* 0A14 */ bnez   $v0, .LA50
/* 0A18 */ lw     $gp, 0x20($sp)
.LA1C:
/* 0A1C */ addiu  $s0, $s0, 0x1
/* 0A20 */ slti   $at, $s0, 0x4
/* 0A24 */ beqz   $at, .LA50
/* 0A28 */ sll    $t8, $s0, 2
/* 0A2C */ addu   $t0, $s1, $t8
/* 0A30 */ lw     $a0, 0x0($t0)
/* 0A34 */ lw     $t1, 0x68($a0)
/* 0A38 */ lw     $t2, 0x0($t1)
/* 0A3C */ lw     $t9, 0x20($t2)
/* 0A40 */ jalr   $t9
/* 0A44 */ nop
/* 0A48 */ beqz   $v0, .LA1C
/* 0A4C */ lw     $gp, 0x20($sp)
.LA50:
/* 0A50 */ addiu  $at, $zero, 0x4
/* 0A54 */ bne    $s0, $at, .LA64
/* 0A58 */ sll    $t3, $s0, 2
/* 0A5C */ b      .LB20
/* 0A60 */ or     $v0, $zero, $zero
.LA64:
/* 0A64 */ addu   $t4, $s1, $t3
/* 0A68 */ lw     $t5, 0x0($t4)
/* 0A6C */ lw     $t9, GOT_mathCosF($gp)
/* 0A70 */ sw     $t5, 0x60($sp)
/* 0A74 */ jalr   $t9
/* 0A78 */ lh     $a0, 0x0($s2)
/* 0A7C */ lui    $at, 0x4120
/* 0A80 */ mtc1   $at, $f4
/* 0A84 */ lwc1   $f8, 0xC($s2)
/* 0A88 */ lw     $gp, 0x20($sp)
/* 0A8C */ mul.s  $f6, $f0, $f4
/* 0A90 */ lw     $s0, 0x60($sp)
/* 0A94 */ lw     $t9, GOT_mathSinF($gp)
/* 0A98 */ add.s  $f10, $f6, $f8
/* 0A9C */ swc1   $f10, 0x54($sp)
/* 0AA0 */ lwc1   $f16, 0x10($s2)
/* 0AA4 */ swc1   $f16, 0x58($sp)
/* 0AA8 */ jalr   $t9
/* 0AAC */ lh     $a0, 0x0($s2)
/* 0AB0 */ lui    $at, 0x4120
/* 0AB4 */ mtc1   $at, $f18
/* 0AB8 */ lwc1   $f6, 0x14($s2)
/* 0ABC */ lw     $v0, 0x6C($sp)
/* 0AC0 */ mul.s  $f4, $f0, $f18
/* 0AC4 */ lui    $at, 0x41A0
/* 0AC8 */ mtc1   $at, $f18
/* 0ACC */ lw     $gp, 0x20($sp)
/* 0AD0 */ or     $a0, $s0, $zero
/* 0AD4 */ addiu  $a1, $sp, 0x48
/* 0AD8 */ addiu  $a2, $sp, 0x30
/* 0ADC */ add.s  $f8, $f4, $f6
/* 0AE0 */ lw     $a3, 0x70($sp)
/* 0AE4 */ swc1   $f8, 0x5C($sp)
/* 0AE8 */ lwc1   $f10, 0xC($v0)
/* 0AEC */ swc1   $f10, 0x3C($sp)
/* 0AF0 */ lwc1   $f16, 0x10($v0)
/* 0AF4 */ add.s  $f4, $f16, $f18
/* 0AF8 */ swc1   $f4, 0x40($sp)
/* 0AFC */ lwc1   $f6, 0x14($v0)
/* 0B00 */ swc1   $f6, 0x44($sp)
/* 0B04 */ lw     $t6, 0x68($s0)
/* 0B08 */ lw     $t7, 0x0($t6)
/* 0B0C */ lw     $t9, 0x24($t7)
/* 0B10 */ jalr   $t9
/* 0B14 */ nop
/* 0B18 */ lw     $gp, 0x20($sp)
/* 0B1C */ addiu  $v0, $zero, 0x1
.LB20:
/* 0B20 */ lw     $ra, 0x24($sp)
/* 0B24 */ lw     $s0, 0x14($sp)
/* 0B28 */ lw     $s1, 0x18($sp)
/* 0B2C */ lw     $s2, 0x1C($sp)
/* 0B30 */ jr     $ra
/* 0B34 */ addiu  $sp, $sp, 0x68

# creates an object 0x34D 80 above itself
glabel DBshooterball_createShield
/* 0B38 */ lui    $gp, 0x0
/* 0B3C */ ori    $gp, $gp, 0x0
/* 0B40 */ nop
/* 0B44 */ addiu  $sp, $sp, -0x28
/* 0B48 */ sw     $ra, 0x24($sp)
/* 0B4C */ sw     $gp, 0x20($sp)
/* 0B50 */ sw     $a0, 0x28($sp)
/* 0B54 */ lw     $t9, GOT_objNewPlacement($gp)
/* 0B58 */ addiu  $a0, $zero, 0x20
/* 0B5C */ addiu  $a1, $zero, 0x34D
/* 0B60 */ jalr   $t9
/* 0B64 */ nop
/* 0B68 */ lw     $v1, 0x28($sp)
/* 0B6C */ lw     $gp, 0x20($sp)
/* 0B70 */ addiu  $t0, $zero, 0xFF
/* 0B74 */ addiu  $t6, $zero, 0x2
/* 0B78 */ addiu  $t7, $zero, 0x1
/* 0B7C */ sb     $t6, 0x4($v0)
/* 0B80 */ sb     $t0, 0x6($v0)
/* 0B84 */ sb     $t7, 0x5($v0)
/* 0B88 */ sb     $t0, 0x7($v0)
/* 0B8C */ lwc1   $f4, 0xC($v1)
/* 0B90 */ lui    $at, 0x42A0
/* 0B94 */ mtc1   $at, $f8
/* 0B98 */ swc1   $f4, 0x8($v0)
/* 0B9C */ lwc1   $f6, 0x10($v1)
/* 0BA0 */ or     $a0, $v0, $zero
/* 0BA4 */ addiu  $a1, $zero, 0x5
/* 0BA8 */ add.s  $f10, $f6, $f8
/* 0BAC */ addiu  $a2, $zero, -0x1
/* 0BB0 */ addiu  $a3, $zero, -0x1
/* 0BB4 */ swc1   $f10, 0xC($v0)
/* 0BB8 */ lwc1   $f16, 0x14($v1)
/* 0BBC */ swc1   $f16, 0x10($v0)
/* 0BC0 */ lw     $t9, GOT_objSetupObject($gp)
/* 0BC4 */ sw     $zero, 0x10($sp)
/* 0BC8 */ jalr   $t9
/* 0BCC */ nop
/* 0BD0 */ lw     $gp, 0x20($sp)
/* 0BD4 */ lw     $ra, 0x24($sp)
/* 0BD8 */ addiu  $sp, $sp, 0x28
/* 0BDC */ jr     $ra
/* 0BE0 */ nop

# runs the texture frames from one number to another and repeats
glabel DBshooterball_playFrames
/* 0BE4 */ lui    $gp, 0x0
/* 0BE8 */ ori    $gp, $gp, 0x0
/* 0BEC */ nop
/* 0BF0 */ addiu  $sp, $sp, -0x20
/* 0BF4 */ sw     $ra, 0x1C($sp)
/* 0BF8 */ sw     $gp, 0x18($sp)
/* 0BFC */ sw     $a2, 0x28($sp)
/* 0C00 */ sw     $a3, 0x2C($sp)
/* 0C04 */ lw     $t9, GOT_objFindTexture($gp)
/* 0C08 */ or     $a2, $zero, $zero
/* 0C0C */ jalr   $t9
/* 0C10 */ nop
/* 0C14 */ beqz   $v0, .LC54
/* 0C18 */ lw     $gp, 0x18($sp)
/* 0C1C */ lw     $t7, GOT_D_8008C950($gp)
/* 0C20 */ lw     $t6, 0x0($v0)
/* 0C24 */ lw     $t9, 0x28($sp)
/* 0C28 */ lbu    $t7, 0x0($t7)
/* 0C2C */ sll    $t0, $t9, 8
/* 0C30 */ sll    $t8, $t7, 5
/* 0C34 */ addu   $v1, $t6, $t8
/* 0C38 */ slt    $at, $t0, $v1
/* 0C3C */ beql   $at, $zero, .LC54
/* 0C40 */ sw     $v1, 0x0($v0)
/* 0C44 */ lw     $v1, 0x2C($sp)
/* 0C48 */ sll    $t1, $v1, 8
/* 0C4C */ or     $v1, $t1, $zero
/* 0C50 */ sw     $v1, 0x0($v0)
.LC54:
/* 0C54 */ lw     $ra, 0x1C($sp)
/* 0C58 */ addiu  $sp, $sp, 0x20
/* 0C5C */ jr     $ra
/* 0C60 */ nop

# sets the texture frame
glabel DBshooterball_setFrame
/* 0C64 */ lui    $gp, 0x0
/* 0C68 */ ori    $gp, $gp, 0x0
/* 0C6C */ nop
/* 0C70 */ addiu  $sp, $sp, -0x20
/* 0C74 */ sw     $ra, 0x1C($sp)
/* 0C78 */ sw     $gp, 0x18($sp)
/* 0C7C */ sw     $a2, 0x28($sp)
/* 0C80 */ lw     $t9, GOT_objFindTexture($gp)
/* 0C84 */ or     $a2, $zero, $zero
/* 0C88 */ jalr   $t9
/* 0C8C */ nop
/* 0C90 */ beqz   $v0, .LCA4
/* 0C94 */ lw     $gp, 0x18($sp)
/* 0C98 */ lw     $t6, 0x28($sp)
/* 0C9C */ sll    $t7, $t6, 8
/* 0CA0 */ sw     $t7, 0x0($v0)
.LCA4:
/* 0CA4 */ lw     $ra, 0x1C($sp)
/* 0CA8 */ addiu  $sp, $sp, 0x20
/* 0CAC */ jr     $ra
/* 0CB0 */ nop

# runs the frames forward or back, turns at a given frame and reports it
glabel DBshooterball_playFramesTo
/* 0CB4 */ lui    $gp, 0x0
/* 0CB8 */ ori    $gp, $gp, 0x0
/* 0CBC */ nop
/* 0CC0 */ addiu  $sp, $sp, -0x30
/* 0CC4 */ sw     $ra, 0x1C($sp)
/* 0CC8 */ sw     $gp, 0x18($sp)
/* 0CCC */ sw     $a2, 0x38($sp)
/* 0CD0 */ lw     $t9, GOT_objFindTexture($gp)
/* 0CD4 */ or     $a2, $zero, $zero
/* 0CD8 */ sw     $a3, 0x3C($sp)
/* 0CDC */ jalr   $t9
/* 0CE0 */ sw     $zero, 0x24($sp)
/* 0CE4 */ lw     $gp, 0x18($sp)
/* 0CE8 */ lw     $a3, 0x3C($sp)
/* 0CEC */ lw     $t0, 0x24($sp)
/* 0CF0 */ beqz   $v0, .LD9C
/* 0CF4 */ lw     $t1, 0x38($sp)
/* 0CF8 */ lw     $a2, 0x40($sp)
/* 0CFC */ sll    $t6, $a3, 8
/* 0D00 */ or     $a3, $t6, $zero
/* 0D04 */ lb     $a1, 0x0($a2)
/* 0D08 */ sll    $t2, $t1, 8
/* 0D0C */ blez   $a1, .LD5C
/* 0D10 */ nop
/* 0D14 */ lw     $t7, GOT_D_8008C950($gp)
/* 0D18 */ lw     $v1, 0x0($v0)
/* 0D1C */ lbu    $t7, 0x0($t7)
/* 0D20 */ slt    $at, $t6, $v1
/* 0D24 */ sll    $t8, $t7, 3
/* 0D28 */ bnez   $at, .LD48
/* 0D2C */ addu   $a0, $v1, $t8
/* 0D30 */ slt    $at, $a0, $t6
/* 0D34 */ bnel   $at, $zero, .LD4C
/* 0D38 */ slt    $at, $t2, $a0
/* 0D3C */ negu   $t9, $a1
/* 0D40 */ sb     $t9, 0x0($a2)
/* 0D44 */ addiu  $t0, $zero, 0x1
.LD48:
/* 0D48 */ slt    $at, $t2, $a0
.LD4C:
/* 0D4C */ beql   $at, $zero, .LD9C
/* 0D50 */ sw     $a0, 0x0($v0)
/* 0D54 */ b      .LD98
/* 0D58 */ or     $a0, $zero, $zero
.LD5C:
/* 0D5C */ lw     $t3, GOT_D_8008C950($gp)
/* 0D60 */ lw     $v1, 0x0($v0)
/* 0D64 */ lbu    $t3, 0x0($t3)
/* 0D68 */ slt    $at, $v1, $a3
/* 0D6C */ sll    $t4, $t3, 3
/* 0D70 */ bnez   $at, .LD8C
/* 0D74 */ subu   $a0, $v1, $t4
/* 0D78 */ slt    $at, $a3, $a0
/* 0D7C */ bnez   $at, .LD8C
/* 0D80 */ negu   $t5, $a1
/* 0D84 */ sb     $t5, 0x0($a2)
/* 0D88 */ addiu  $t0, $zero, 0x1
.LD8C:
/* 0D8C */ bgezl  $a0, .LD9C
/* 0D90 */ sw     $a0, 0x0($v0)
/* 0D94 */ sll    $a0, $t1, 8
.LD98:
/* 0D98 */ sw     $a0, 0x0($v0)
.LD9C:
/* 0D9C */ or     $v0, $t0, $zero
/* 0DA0 */ lw     $ra, 0x1C($sp)
/* 0DA4 */ addiu  $sp, $sp, 0x30
/* 0DA8 */ jr     $ra
/* 0DAC */ nop

# creates an LFXEmitter (0x263) with a given number and field 0x20
glabel DBshooterball_createLight
/* 0DB0 */ lui    $gp, 0x0
/* 0DB4 */ ori    $gp, $gp, 0x0
/* 0DB8 */ nop
/* 0DBC */ addiu  $sp, $sp, -0x28
/* 0DC0 */ sw     $s0, 0x1C($sp)
/* 0DC4 */ or     $s0, $a0, $zero
/* 0DC8 */ sw     $ra, 0x24($sp)
/* 0DCC */ sw     $gp, 0x20($sp)
/* 0DD0 */ sw     $a1, 0x2C($sp)
/* 0DD4 */ sw     $a2, 0x30($sp)
/* 0DD8 */ lw     $t9, GOT_objNewPlacement($gp)
/* 0DDC */ addiu  $a0, $zero, 0x28
/* 0DE0 */ addiu  $a1, $zero, 0x263
/* 0DE4 */ jalr   $t9
/* 0DE8 */ nop
/* 0DEC */ lw     $gp, 0x20($sp)
/* 0DF0 */ addiu  $t6, $zero, 0x1
/* 0DF4 */ sb     $t6, 0x4($v0)
/* 0DF8 */ lwc1   $f4, 0xC($s0)
/* 0DFC */ addiu  $t8, $zero, -0x1
/* 0E00 */ or     $a0, $v0, $zero
/* 0E04 */ swc1   $f4, 0x8($v0)
/* 0E08 */ lwc1   $f6, 0x10($s0)
/* 0E0C */ addiu  $a1, $zero, 0x5
/* 0E10 */ addiu  $a3, $zero, -0x1
/* 0E14 */ swc1   $f6, 0xC($v0)
/* 0E18 */ lwc1   $f8, 0x14($s0)
/* 0E1C */ swc1   $f8, 0x10($v0)
/* 0E20 */ lw     $t7, 0x2C($sp)
/* 0E24 */ sh     $t8, 0x22($v0)
/* 0E28 */ sh     $t7, 0x1E($v0)
/* 0E2C */ lw     $t9, 0x30($sp)
/* 0E30 */ sh     $t9, 0x20($v0)
/* 0E34 */ lw     $t9, GOT_objSetupObject($gp)
/* 0E38 */ lw     $t0, 0x30($s0)
/* 0E3C */ lb     $a2, 0xAC($s0)
/* 0E40 */ jalr   $t9
/* 0E44 */ sw     $t0, 0x10($sp)
/* 0E48 */ lw     $gp, 0x20($sp)
/* 0E4C */ lw     $ra, 0x24($sp)
/* 0E50 */ lw     $s0, 0x1C($sp)
/* 0E54 */ addiu  $sp, $sp, 0x28
/* 0E58 */ jr     $ra
/* 0E5C */ nop

dll_rodata
ro_0:
    .asciz " Creating Bullets"
    .balign 4
    .asciz "WARNING: Bullet Buffer Full "
    .balign 4
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000

dll_data
data_0:
    .word 0x000A000F
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
