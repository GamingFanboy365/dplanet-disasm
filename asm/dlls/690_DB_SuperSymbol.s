# DLL 690 (id 0x81E1): DB_SuperSymbol (objects: DB_SuperSymbol)
# text 0x9D0, rodata 0x70, data 0x30, bss 0x0
.include "dll.inc"

dll_header 7, 1, 1
dll_ctor   DB_SuperSymbol_ctor
dll_dtor   DB_SuperSymbol_dtor
dll_export DB_SuperSymbol_setup  # 0
dll_export DB_SuperSymbol_control  # 1
dll_export DB_SuperSymbol_update  # 2
dll_export DB_SuperSymbol_print  # 3
dll_export DB_SuperSymbol_free  # 4
dll_export DB_SuperSymbol_getModelFlags  # 5
dll_export DB_SuperSymbol_getStateSize  # 6
dll_header_end

dll_got
got_import bitTableGet, 0x10
got_import objAddObjectType, 0x14
got_import gDLL_animseq, 0x18
got_import objUpdateDefPoints, 0x1C
got_import objDrawModel, 0x20
got_import mtxfFromTransform, 0x24
got_import mtxfTransformPoint, 0x28
got_import objFreeObject, 0x2C
got_import objFreeObjectType, 0x30
got_import gDLL_hud, 0x34
got_import joyMaskButtons, 0x38
got_import bitTableIncrement, 0x3C
got_import objFindJoint, 0x40
got_import objFindTexture, 0x44
got_import D_8008C950, 0x48
got_import objNewPlacement, 0x4C
got_import objSetupObject, 0x50
dll_gp_relocs
    .word DB_SuperSymbol_setup
    .word DB_SuperSymbol_control
    .word DB_SuperSymbol_update
    .word DB_SuperSymbol_print
    .word DB_SuperSymbol_free
    .word DB_SuperSymbol_seqCallback
    .word DB_SuperSymbol_scrollTexture
    .word DB_SuperSymbol_createDiamond
dll_data_relocs
dll_got_end

dll_text

glabel DB_SuperSymbol_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel DB_SuperSymbol_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel DB_SuperSymbol_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x30
/* 0028 */ sw     $s4, 0x24($sp)
/* 002C */ sw     $s2, 0x1C($sp)
/* 0030 */ sw     $s0, 0x14($sp)
/* 0034 */ or     $s0, $a2, $zero
/* 0038 */ or     $s2, $a0, $zero
/* 003C */ or     $s4, $a1, $zero
/* 0040 */ sw     $ra, 0x2C($sp)
/* 0044 */ sw     $gp, 0x28($sp)
/* 0048 */ sw     $s3, 0x20($sp)
/* 004C */ sw     $s1, 0x18($sp)
/* 0050 */ lbu    $t6, 0x18($s4)
/* 0054 */ lw     $t2, GOT_text($gp)
/* 0058 */ lw     $t5, 0x50($s2)
/* 005C */ sll    $t7, $t6, 8
/* 0060 */ sh     $t7, 0x0($s2)
/* 0064 */ lbu    $t8, 0x19($s4)
/* 0068 */ addiu  $t2, $t2, %lo(DB_SuperSymbol_seqCallback)
/* 006C */ sll    $t9, $t8, 8
/* 0070 */ sh     $t9, 0x2($s2)
/* 0074 */ lbu    $t0, 0x1A($s4)
/* 0078 */ sw     $t2, 0xBC($s2)
/* 007C */ sll    $t1, $t0, 8
/* 0080 */ sh     $t1, 0x4($s2)
/* 0084 */ lb     $t3, 0x21($s4)
/* 0088 */ sb     $t3, 0xAD($s2)
/* 008C */ lb     $t4, 0xAD($s2)
/* 0090 */ lb     $t6, 0x5D($t5)
/* 0094 */ slt    $at, $t4, $t6
/* 0098 */ bnez   $at, .LA4
/* 009C */ nop
/* 00A0 */ sb     $zero, 0xAD($s2)
.LA4:
/* 00A4 */ lw     $t9, GOT_bitTableGet($gp)
/* 00A8 */ lw     $s3, 0xB8($s2)
/* 00AC */ lh     $a0, 0x1C($s4)
/* 00B0 */ jalr   $t9
/* 00B4 */ nop
/* 00B8 */ lbu    $t0, 0xD($s3)
/* 00BC */ lw     $gp, 0x28($sp)
/* 00C0 */ sll    $t9, $v0, 7
/* 00C4 */ andi   $t1, $t0, 0xFF7F
/* 00C8 */ or     $t2, $t9, $t1
/* 00CC */ sb     $t2, 0xD($s3)
/* 00D0 */ lw     $t9, GOT_bitTableGet($gp)
/* 00D4 */ addiu  $a0, $zero, 0x83F
/* 00D8 */ jalr   $t9
/* 00DC */ nop
/* 00E0 */ lw     $gp, 0x28($sp)
/* 00E4 */ bnez   $s0, .L13C
/* 00E8 */ sb     $v0, 0xC($s3)
/* 00EC */ andi   $t3, $v0, 0xFF
/* 00F0 */ or     $s0, $s3, $zero
/* 00F4 */ blez   $t3, .L13C
/* 00F8 */ or     $s1, $zero, $zero
.LFC:
/* 00FC */ lw     $t9, GOT_text($gp)
/* 0100 */ or     $a0, $s2, $zero
/* 0104 */ addiu  $t9, $t9, %lo(DB_SuperSymbol_createDiamond)
/* 0108 */ jalr   $t9
/* 010C */ nop
/* 0110 */ lw     $gp, 0x28($sp)
/* 0114 */ sw     $v0, 0x0($s0)
/* 0118 */ lh     $t5, 0x6($v0)
/* 011C */ addiu  $s1, $s1, 0x1
/* 0120 */ addiu  $s0, $s0, 0x4
/* 0124 */ ori    $t4, $t5, 0x4000
/* 0128 */ sh     $t4, 0x6($v0)
/* 012C */ lbu    $t6, 0xC($s3)
/* 0130 */ slt    $at, $s1, $t6
/* 0134 */ bnez   $at, .LFC
/* 0138 */ nop
.L13C:
/* 013C */ sw     $zero, 0xDC($s2)
/* 0140 */ lw     $t9, GOT_objAddObjectType($gp)
/* 0144 */ or     $a0, $s2, $zero
/* 0148 */ addiu  $a1, $zero, 0x11
/* 014C */ jalr   $t9
/* 0150 */ nop
/* 0154 */ lbu    $t7, 0x1B($s4)
/* 0158 */ lw     $gp, 0x28($sp)
/* 015C */ andi   $t8, $t7, 0x1
/* 0160 */ beql   $t8, $zero, .L180
/* 0164 */ lw     $ra, 0x2C($sp)
/* 0168 */ lbu    $t0, 0xD($s3)
/* 016C */ srl    $t9, $t0, 7
/* 0170 */ beql   $t9, $zero, .L180
/* 0174 */ lw     $ra, 0x2C($sp)
/* 0178 */ sb     $zero, 0x36($s2)
/* 017C */ lw     $ra, 0x2C($sp)
.L180:
/* 0180 */ lw     $s0, 0x14($sp)
/* 0184 */ lw     $s1, 0x18($sp)
/* 0188 */ lw     $s2, 0x1C($sp)
/* 018C */ lw     $s3, 0x20($sp)
/* 0190 */ lw     $s4, 0x24($sp)
/* 0194 */ jr     $ra
/* 0198 */ addiu  $sp, $sp, 0x30

# export 1
glabel DB_SuperSymbol_control
/* 019C */ lui    $gp, 0x0
/* 01A0 */ ori    $gp, $gp, 0x0
/* 01A4 */ nop
/* 01A8 */ addiu  $sp, $sp, -0x30
/* 01AC */ sw     $s1, 0x1C($sp)
/* 01B0 */ or     $s1, $a0, $zero
/* 01B4 */ sw     $ra, 0x24($sp)
/* 01B8 */ sw     $gp, 0x20($sp)
/* 01BC */ sw     $s0, 0x18($sp)
/* 01C0 */ lw     $s0, 0x4C($s1)
/* 01C4 */ lw     $t9, GOT_bitTableGet($gp)
/* 01C8 */ lw     $v1, 0xB8($s1)
/* 01CC */ lh     $a0, 0x1C($s0)
/* 01D0 */ jalr   $t9
/* 01D4 */ sw     $v1, 0x2C($sp)
/* 01D8 */ lw     $v1, 0x2C($sp)
/* 01DC */ sll    $t8, $v0, 7
/* 01E0 */ lw     $gp, 0x20($sp)
/* 01E4 */ lbu    $t9, 0xD($v1)
/* 01E8 */ andi   $t0, $t9, 0xFF7F
/* 01EC */ or     $t1, $t8, $t0
/* 01F0 */ sb     $t1, 0xD($v1)
/* 01F4 */ lw     $t2, 0xDC($s1)
/* 01F8 */ bnez   $t2, .L2BC
/* 01FC */ nop
/* 0200 */ lh     $t3, 0x24($s0)
/* 0204 */ beql   $t3, $zero, .L2B8
/* 0208 */ addiu  $t5, $zero, 0x1
/* 020C */ lw     $t9, GOT_text($gp)
/* 0210 */ or     $a0, $s1, $zero
/* 0214 */ sw     $v1, 0x2C($sp)
/* 0218 */ addiu  $t9, $t9, %lo(DB_SuperSymbol_createDiamond)
/* 021C */ jalr   $t9
/* 0220 */ nop
/* 0224 */ lw     $v1, 0x2C($sp)
/* 0228 */ lw     $gp, 0x20($sp)
/* 022C */ sw     $v0, 0x8($v1)
/* 0230 */ lh     $t4, 0x6($v0)
/* 0234 */ ori    $t5, $t4, 0x4000
/* 0238 */ sh     $t5, 0x6($v0)
/* 023C */ lb     $t7, 0xD($v1)
/* 0240 */ bgezl  $t7, .L270
/* 0244 */ lbu    $v1, 0x1B($s0)
/* 0248 */ lw     $t9, GOT_gDLL_animseq($gp)
/* 024C */ or     $a0, $s1, $zero
/* 0250 */ lh     $a1, 0x24($s0)
/* 0254 */ lw     $t9, 0x0($t9)
/* 0258 */ lw     $t8, 0x0($t9)
/* 025C */ lw     $t9, 0x54($t8)  # gDLL_animseq[20]
/* 0260 */ jalr   $t9
/* 0264 */ nop
/* 0268 */ lw     $gp, 0x20($sp)
/* 026C */ lbu    $v1, 0x1B($s0)
.L270:
/* 0270 */ addiu  $v0, $zero, 0x1
/* 0274 */ andi   $t0, $v1, 0x20
/* 0278 */ beqz   $t0, .L284
/* 027C */ andi   $t1, $v1, 0x40
/* 0280 */ addiu  $v0, $zero, 0x3
.L284:
/* 0284 */ beqz   $t1, .L28C
/* 0288 */ nop
.L28C:
/* 028C */ lw     $t3, GOT_gDLL_animseq($gp)
/* 0290 */ or     $a0, $zero, $zero
/* 0294 */ or     $a1, $s1, $zero
/* 0298 */ lw     $t3, 0x0($t3)
/* 029C */ addiu  $a2, $zero, -0x1
/* 02A0 */ lw     $t4, 0x0($t3)
/* 02A4 */ lw     $t9, 0x48($t4)  # gDLL_animseq[17]
/* 02A8 */ jalr   $t9
/* 02AC */ nop
/* 02B0 */ lw     $gp, 0x20($sp)
/* 02B4 */ addiu  $t5, $zero, 0x1
.L2B8:
/* 02B8 */ sw     $t5, 0xDC($s1)
.L2BC:
/* 02BC */ lw     $t9, GOT_text($gp)
/* 02C0 */ or     $a0, $s1, $zero
/* 02C4 */ addiu  $t9, $t9, %lo(DB_SuperSymbol_scrollTexture)
/* 02C8 */ jalr   $t9
/* 02CC */ nop
/* 02D0 */ lw     $gp, 0x20($sp)
/* 02D4 */ lw     $ra, 0x24($sp)
/* 02D8 */ lw     $s0, 0x18($sp)
/* 02DC */ lw     $s1, 0x1C($sp)
/* 02E0 */ jr     $ra
/* 02E4 */ addiu  $sp, $sp, 0x30

# export 2
glabel DB_SuperSymbol_update
/* 02E8 */ lui    $gp, 0x0
/* 02EC */ ori    $gp, $gp, 0x0
/* 02F0 */ nop
/* 02F4 */ addiu  $sp, $sp, -0x20
/* 02F8 */ sw     $ra, 0x1C($sp)
/* 02FC */ sw     $gp, 0x18($sp)
/* 0300 */ lw     $t6, 0x50($a0)
/* 0304 */ lw     $t7, 0x44($t6)
/* 0308 */ andi   $t8, $t7, 0x1
/* 030C */ beql   $t8, $zero, .L334
/* 0310 */ lw     $ra, 0x1C($sp)
/* 0314 */ lw     $t9, 0x74($a0)
/* 0318 */ beql   $t9, $zero, .L334
/* 031C */ lw     $ra, 0x1C($sp)
/* 0320 */ lw     $t9, GOT_objUpdateDefPoints($gp)
/* 0324 */ jalr   $t9
/* 0328 */ nop
/* 032C */ lw     $gp, 0x18($sp)
/* 0330 */ lw     $ra, 0x1C($sp)
.L334:
/* 0334 */ addiu  $sp, $sp, 0x20
/* 0338 */ jr     $ra
/* 033C */ nop

# export 3
glabel DB_SuperSymbol_print
/* 0340 */ lui    $gp, 0x0
/* 0344 */ ori    $gp, $gp, 0x0
/* 0348 */ nop
/* 034C */ addiu  $sp, $sp, -0xA0
/* 0350 */ sw     $s5, 0x40($sp)
/* 0354 */ sw     $s4, 0x3C($sp)
/* 0358 */ sw     $s3, 0x38($sp)
/* 035C */ sw     $s1, 0x30($sp)
/* 0360 */ or     $s1, $a0, $zero
/* 0364 */ or     $s3, $a1, $zero
/* 0368 */ or     $s4, $a2, $zero
/* 036C */ or     $s5, $a3, $zero
/* 0370 */ sw     $ra, 0x4C($sp)
/* 0374 */ sw     $gp, 0x48($sp)
/* 0378 */ sw     $s6, 0x44($sp)
/* 037C */ sw     $s2, 0x34($sp)
/* 0380 */ sw     $s0, 0x2C($sp)
/* 0384 */ sdc1   $f20, 0x20($sp)
/* 0388 */ lb     $t6, 0xB7($sp)
/* 038C */ lw     $s2, 0xB8($s1)
/* 0390 */ lw     $s6, 0xB0($sp)
/* 0394 */ beqz   $t6, .L510
/* 0398 */ lui    $at, 0x3F80
/* 039C */ lw     $t9, GOT_objDrawModel($gp)
/* 03A0 */ mtc1   $at, $f20
/* 03A4 */ or     $a0, $s1, $zero
/* 03A8 */ or     $a1, $s3, $zero
/* 03AC */ or     $a2, $s4, $zero
/* 03B0 */ or     $a3, $s5, $zero
/* 03B4 */ sw     $s6, 0x10($sp)
/* 03B8 */ jalr   $t9
/* 03BC */ swc1   $f20, 0x14($sp)
/* 03C0 */ lw     $gp, 0x48($sp)
/* 03C4 */ addiu  $a0, $sp, 0x58
/* 03C8 */ or     $a1, $s1, $zero
/* 03CC */ lw     $t9, GOT_mtxfFromTransform($gp)
/* 03D0 */ jalr   $t9
/* 03D4 */ nop
/* 03D8 */ lw     $v0, 0xC($s2)
/* 03DC */ lw     $gp, 0x48($sp)
/* 03E0 */ sll    $t8, $v0, 10
/* 03E4 */ bgezl  $t8, .L48C
/* 03E8 */ sll    $t9, $v0, 9
/* 03EC */ lbu    $t9, 0xC($s2)
/* 03F0 */ slti   $at, $t9, 0x3
/* 03F4 */ beql   $at, $zero, .L48C
/* 03F8 */ sll    $t9, $v0, 9
/* 03FC */ lw     $v0, GOT_data($gp)
/* 0400 */ lw     $at, GOT_ro($gp)
/* 0404 */ lw     $s0, 0x8($s2)
/* 0408 */ addiu  $v0, $v0, %lo(data_0)
/* 040C */ lwc1   $f4, 0x18($v0)
/* 0410 */ lwc1   $f0, %lo(ro_68)($at)
/* 0414 */ lwc1   $f8, 0x1C($v0)
/* 0418 */ lwc1   $f16, 0x20($v0)
/* 041C */ mul.s  $f6, $f4, $f0
/* 0420 */ lw     $t9, GOT_mtxfTransformPoint($gp)
/* 0424 */ addiu  $t0, $s0, 0xC
/* 0428 */ mul.s  $f10, $f8, $f0
/* 042C */ addiu  $t1, $s0, 0x10
/* 0430 */ addiu  $t2, $s0, 0x14
/* 0434 */ mul.s  $f18, $f16, $f0
/* 0438 */ mfc1   $a1, $f6
/* 043C */ sw     $t2, 0x18($sp)
/* 0440 */ sw     $t1, 0x14($sp)
/* 0444 */ mfc1   $a2, $f10
/* 0448 */ sw     $t0, 0x10($sp)
/* 044C */ addiu  $a0, $sp, 0x58
/* 0450 */ mfc1   $a3, $f18
/* 0454 */ jalr   $t9
/* 0458 */ nop
/* 045C */ lw     $gp, 0x48($sp)
/* 0460 */ lh     $t4, 0x4($s1)
/* 0464 */ lw     $t6, 0x8($s2)
/* 0468 */ lw     $t3, GOT_data($gp)
/* 046C */ lh     $t3, %lo(data_28)($t3)
/* 0470 */ addu   $t5, $t3, $t4
/* 0474 */ sh     $t5, 0x4($t6)
/* 0478 */ lw     $t8, 0x8($s2)
/* 047C */ lh     $t7, 0x0($s1)
/* 0480 */ sh     $t7, 0x0($t8)
/* 0484 */ lw     $v0, 0xC($s2)
/* 0488 */ sll    $t9, $v0, 9
.L48C:
/* 048C */ bltzl  $t9, .L4C4
/* 0490 */ lbu    $v0, 0xC($s2)
/* 0494 */ lw     $s0, 0x8($s2)
/* 0498 */ or     $a1, $s3, $zero
/* 049C */ or     $a2, $s4, $zero
/* 04A0 */ beqz   $s0, .L4C0
/* 04A4 */ or     $a0, $s0, $zero
/* 04A8 */ lw     $t9, GOT_objDrawModel($gp)
/* 04AC */ or     $a3, $s5, $zero
/* 04B0 */ sw     $s6, 0x10($sp)
/* 04B4 */ jalr   $t9
/* 04B8 */ swc1   $f20, 0x14($sp)
/* 04BC */ lw     $gp, 0x48($sp)
.L4C0:
/* 04C0 */ lbu    $v0, 0xC($s2)
.L4C4:
/* 04C4 */ or     $s0, $s2, $zero
/* 04C8 */ or     $s1, $zero, $zero
/* 04CC */ blezl  $v0, .L514
/* 04D0 */ lw     $ra, 0x4C($sp)
.L4D4:
/* 04D4 */ beqz   $s0, .L500
/* 04D8 */ or     $a1, $s3, $zero
/* 04DC */ lw     $t9, GOT_objDrawModel($gp)
/* 04E0 */ lw     $a0, 0x0($s0)
/* 04E4 */ swc1   $f20, 0x14($sp)
/* 04E8 */ sw     $s6, 0x10($sp)
/* 04EC */ or     $a2, $s4, $zero
/* 04F0 */ jalr   $t9
/* 04F4 */ or     $a3, $s5, $zero
/* 04F8 */ lw     $gp, 0x48($sp)
/* 04FC */ lbu    $v0, 0xC($s2)
.L500:
/* 0500 */ addiu  $s1, $s1, 0x1
/* 0504 */ slt    $at, $s1, $v0
/* 0508 */ bnez   $at, .L4D4
/* 050C */ addiu  $s0, $s0, 0x4
.L510:
/* 0510 */ lw     $ra, 0x4C($sp)
.L514:
/* 0514 */ ldc1   $f20, 0x20($sp)
/* 0518 */ lw     $s0, 0x2C($sp)
/* 051C */ lw     $s1, 0x30($sp)
/* 0520 */ lw     $s2, 0x34($sp)
/* 0524 */ lw     $s3, 0x38($sp)
/* 0528 */ lw     $s4, 0x3C($sp)
/* 052C */ lw     $s5, 0x40($sp)
/* 0530 */ lw     $s6, 0x44($sp)
/* 0534 */ jr     $ra
/* 0538 */ addiu  $sp, $sp, 0xA0

# export 4
glabel DB_SuperSymbol_free
/* 053C */ lui    $gp, 0x0
/* 0540 */ ori    $gp, $gp, 0x0
/* 0544 */ nop
/* 0548 */ addiu  $sp, $sp, -0x28
/* 054C */ sw     $ra, 0x24($sp)
/* 0550 */ sw     $gp, 0x20($sp)
/* 0554 */ sw     $s2, 0x1C($sp)
/* 0558 */ sw     $s1, 0x18($sp)
/* 055C */ sw     $s0, 0x14($sp)
/* 0560 */ sw     $a0, 0x28($sp)
/* 0564 */ lw     $t6, 0x28($sp)
/* 0568 */ bnez   $a1, .L5D4
/* 056C */ lw     $s2, 0xB8($t6)
/* 0570 */ lbu    $v0, 0xC($s2)
/* 0574 */ or     $s1, $zero, $zero
/* 0578 */ or     $s0, $s2, $zero
/* 057C */ blezl  $v0, .L5BC
/* 0580 */ lw     $a0, 0x8($s2)
.L584:
/* 0584 */ lw     $a0, 0x0($s0)
/* 0588 */ beql   $a0, $zero, .L5AC
/* 058C */ addiu  $s1, $s1, 0x1
/* 0590 */ lw     $t9, GOT_objFreeObject($gp)
/* 0594 */ jalr   $t9
/* 0598 */ nop
/* 059C */ lw     $gp, 0x20($sp)
/* 05A0 */ sw     $zero, 0x0($s0)
/* 05A4 */ lbu    $v0, 0xC($s2)
/* 05A8 */ addiu  $s1, $s1, 0x1
.L5AC:
/* 05AC */ slt    $at, $s1, $v0
/* 05B0 */ bnez   $at, .L584
/* 05B4 */ addiu  $s0, $s0, 0x4
/* 05B8 */ lw     $a0, 0x8($s2)
.L5BC:
/* 05BC */ beqz   $a0, .L5D4
/* 05C0 */ nop
/* 05C4 */ lw     $t9, GOT_objFreeObject($gp)
/* 05C8 */ jalr   $t9
/* 05CC */ nop
/* 05D0 */ lw     $gp, 0x20($sp)
.L5D4:
/* 05D4 */ lw     $t9, GOT_objFreeObjectType($gp)
/* 05D8 */ lw     $a0, 0x28($sp)
/* 05DC */ addiu  $a1, $zero, 0x11
/* 05E0 */ jalr   $t9
/* 05E4 */ nop
/* 05E8 */ lw     $gp, 0x20($sp)
/* 05EC */ lw     $ra, 0x24($sp)
/* 05F0 */ lw     $s0, 0x14($sp)
/* 05F4 */ lw     $s1, 0x18($sp)
/* 05F8 */ lw     $s2, 0x1C($sp)
/* 05FC */ jr     $ra
/* 0600 */ addiu  $sp, $sp, 0x28

# export 5
glabel DB_SuperSymbol_getModelFlags
/* 0604 */ sw     $a0, 0x0($sp)
/* 0608 */ or     $v0, $zero, $zero
/* 060C */ jr     $ra
/* 0610 */ nop

# export 6
glabel DB_SuperSymbol_getStateSize
/* 0614 */ sw     $a0, 0x0($sp)
/* 0618 */ sw     $a1, 0x4($sp)
/* 061C */ addiu  $v0, $zero, 0x10
/* 0620 */ jr     $ra
/* 0624 */ nop

# set by setup; takes the item on A, commands 1 and 3 set flags, turns the placed diamonds along
glabel DB_SuperSymbol_seqCallback
/* 0628 */ lui    $gp, 0x0
/* 062C */ ori    $gp, $gp, 0x0
/* 0630 */ nop
/* 0634 */ addiu  $sp, $sp, -0xB0
/* 0638 */ sw     $s4, 0x3C($sp)
/* 063C */ sw     $s1, 0x30($sp)
/* 0640 */ or     $s1, $a2, $zero
/* 0644 */ or     $s4, $a0, $zero
/* 0648 */ sw     $ra, 0x4C($sp)
/* 064C */ sw     $gp, 0x48($sp)
/* 0650 */ sw     $s6, 0x44($sp)
/* 0654 */ sw     $s5, 0x40($sp)
/* 0658 */ sw     $s3, 0x38($sp)
/* 065C */ sw     $s2, 0x34($sp)
/* 0660 */ sw     $s0, 0x2C($sp)
/* 0664 */ sdc1   $f20, 0x20($sp)
/* 0668 */ sw     $a1, 0xB4($sp)
/* 066C */ sw     $a3, 0xBC($sp)
/* 0670 */ lw     $t9, GOT_text($gp)
/* 0674 */ lw     $s0, 0x4C($s4)
/* 0678 */ lw     $s6, 0xB8($s4)
/* 067C */ addiu  $t9, $t9, %lo(DB_SuperSymbol_scrollTexture)
/* 0680 */ jalr   $t9
/* 0684 */ or     $a0, $s4, $zero
/* 0688 */ lw     $t6, 0xC($s6)
/* 068C */ lw     $gp, 0x48($sp)
/* 0690 */ sll    $t8, $t6, 9
/* 0694 */ bgezl  $t8, .L718
/* 0698 */ lbu    $v1, 0x8D($s1)
/* 069C */ lbu    $t9, 0xAF($s4)
/* 06A0 */ andi   $t0, $t9, 0x1
/* 06A4 */ beql   $t0, $zero, .L718
/* 06A8 */ lbu    $v1, 0x8D($s1)
/* 06AC */ lh     $a0, 0x1E($s0)
/* 06B0 */ addiu  $at, $zero, -0x1
/* 06B4 */ beq    $a0, $at, .L6DC
/* 06B8 */ nop
/* 06BC */ lw     $t1, GOT_gDLL_hud($gp)
/* 06C0 */ lw     $t1, 0x0($t1)
/* 06C4 */ lw     $t2, 0x0($t1)
/* 06C8 */ lw     $t9, 0x20($t2)  # gDLL_hud[7]
/* 06CC */ jalr   $t9
/* 06D0 */ nop
/* 06D4 */ beqz   $v0, .L714
/* 06D8 */ lw     $gp, 0x48($sp)
.L6DC:
/* 06DC */ lw     $t9, GOT_joyMaskButtons($gp)
/* 06E0 */ or     $a0, $zero, $zero
/* 06E4 */ ori    $a1, $zero, 0x8000
/* 06E8 */ jalr   $t9
/* 06EC */ nop
/* 06F0 */ lbu    $t3, 0xD($s6)
/* 06F4 */ lw     $gp, 0x48($sp)
/* 06F8 */ addiu  $a0, $zero, 0x83F
/* 06FC */ andi   $t4, $t3, 0xFFBF
/* 0700 */ sb     $t4, 0xD($s6)
/* 0704 */ lw     $t9, GOT_bitTableIncrement($gp)
/* 0708 */ jalr   $t9
/* 070C */ nop
/* 0710 */ lw     $gp, 0x48($sp)
.L714:
/* 0714 */ lbu    $v1, 0x8D($s1)
.L718:
/* 0718 */ addiu  $at, $zero, 0x1
/* 071C */ beqz   $v1, .L758
/* 0720 */ nop
/* 0724 */ bne    $v1, $at, .L73C
/* 0728 */ or     $v0, $v1, $zero
/* 072C */ lbu    $t6, 0xD($s6)
/* 0730 */ ori    $t7, $t6, 0x40
/* 0734 */ sb     $t7, 0xD($s6)
/* 0738 */ lbu    $v0, 0x8D($s1)
.L73C:
/* 073C */ addiu  $at, $zero, 0x3
/* 0740 */ bnel   $v0, $at, .L758
/* 0744 */ sb     $zero, 0x8D($s1)
/* 0748 */ lbu    $t0, 0xD($s6)
/* 074C */ ori    $t1, $t0, 0x20
/* 0750 */ sb     $t1, 0xD($s6)
/* 0754 */ sb     $zero, 0x8D($s1)
.L758:
/* 0758 */ lw     $t9, GOT_mtxfFromTransform($gp)
/* 075C */ addiu  $s5, $sp, 0x68
/* 0760 */ or     $a0, $s5, $zero
/* 0764 */ jalr   $t9
/* 0768 */ or     $a1, $s4, $zero
/* 076C */ lbu    $t2, 0xC($s6)
/* 0770 */ lw     $gp, 0x48($sp)
/* 0774 */ or     $s2, $zero, $zero
/* 0778 */ blez   $t2, .L84C
/* 077C */ or     $s0, $s6, $zero
/* 0780 */ lw     $s1, GOT_data($gp)
/* 0784 */ lw     $s3, GOT_data($gp)
/* 0788 */ lw     $at, GOT_ro($gp)
/* 078C */ addiu  $s1, $s1, %lo(data_0)
/* 0790 */ addiu  $s3, $s3, %lo(data_24)
/* 0794 */ lwc1   $f20, %lo(ro_6C)($at)
.L798:
/* 0798 */ lwc1   $f4, 0x0($s1)
/* 079C */ lwc1   $f8, 0x4($s1)
/* 07A0 */ lwc1   $f16, 0x8($s1)
/* 07A4 */ mul.s  $f6, $f4, $f20
/* 07A8 */ lw     $v0, 0x0($s0)
/* 07AC */ or     $a0, $s5, $zero
/* 07B0 */ mul.s  $f10, $f8, $f20
/* 07B4 */ addiu  $t9, $v0, 0xC
/* 07B8 */ sw     $t9, 0x10($sp)
/* 07BC */ mul.s  $f18, $f16, $f20
/* 07C0 */ lw     $t9, GOT_mtxfTransformPoint($gp)
/* 07C4 */ mfc1   $a1, $f6
/* 07C8 */ addiu  $t3, $v0, 0x10
/* 07CC */ mfc1   $a2, $f10
/* 07D0 */ addiu  $t4, $v0, 0x14
/* 07D4 */ sw     $t4, 0x18($sp)
/* 07D8 */ mfc1   $a3, $f18
/* 07DC */ jalr   $t9
/* 07E0 */ sw     $t3, 0x14($sp)
/* 07E4 */ lh     $t5, 0x0($s3)
/* 07E8 */ lh     $t6, 0x4($s4)
/* 07EC */ lw     $t8, 0x0($s0)
/* 07F0 */ lw     $gp, 0x48($sp)
/* 07F4 */ addu   $t7, $t5, $t6
/* 07F8 */ sh     $t7, 0x4($t8)
/* 07FC */ lw     $t1, 0x0($s0)
/* 0800 */ lh     $t0, 0x0($s4)
/* 0804 */ or     $a1, $zero, $zero
/* 0808 */ sh     $t0, 0x0($t1)
/* 080C */ lw     $t9, GOT_objFindJoint($gp)
/* 0810 */ lw     $a0, 0x0($s0)
/* 0814 */ jalr   $t9
/* 0818 */ nop
/* 081C */ beqz   $v0, .L830
/* 0820 */ lw     $gp, 0x48($sp)
/* 0824 */ lh     $t2, 0x2($v0)
/* 0828 */ addiu  $t9, $t2, 0x650
/* 082C */ sh     $t9, 0x2($v0)
.L830:
/* 0830 */ lbu    $t3, 0xC($s6)
/* 0834 */ addiu  $s2, $s2, 0x1
/* 0838 */ addiu  $s1, $s1, 0xC
/* 083C */ slt    $at, $s2, $t3
/* 0840 */ addiu  $s0, $s0, 0x4
/* 0844 */ bnez   $at, .L798
/* 0848 */ addiu  $s3, $s3, 0x2
.L84C:
/* 084C */ lw     $v0, 0xC($s6)
/* 0850 */ ldc1   $f20, 0x20($sp)
/* 0854 */ lw     $s0, 0x2C($sp)
/* 0858 */ sll    $t4, $v0, 9
/* 085C */ srl    $v0, $t4, 31
/* 0860 */ lw     $ra, 0x4C($sp)
/* 0864 */ lw     $s1, 0x30($sp)
/* 0868 */ lw     $s2, 0x34($sp)
/* 086C */ lw     $s3, 0x38($sp)
/* 0870 */ lw     $s4, 0x3C($sp)
/* 0874 */ lw     $s5, 0x40($sp)
/* 0878 */ lw     $s6, 0x44($sp)
/* 087C */ jr     $ra
/* 0880 */ addiu  $sp, $sp, 0xB0

# moves the texture in both directions, modulo 2048
glabel DB_SuperSymbol_scrollTexture
/* 0884 */ lui    $gp, 0x0
/* 0888 */ ori    $gp, $gp, 0x0
/* 088C */ nop
/* 0890 */ addiu  $sp, $sp, -0x20
/* 0894 */ sw     $ra, 0x1C($sp)
/* 0898 */ sw     $gp, 0x18($sp)
/* 089C */ lw     $t9, GOT_objFindTexture($gp)
/* 08A0 */ or     $a1, $zero, $zero
/* 08A4 */ or     $a2, $zero, $zero
/* 08A8 */ jalr   $t9
/* 08AC */ nop
/* 08B0 */ beqz   $v0, .L924
/* 08B4 */ lw     $gp, 0x18($sp)
/* 08B8 */ lh     $t6, 0xA($v0)
/* 08BC */ lh     $t9, 0x8($v0)
/* 08C0 */ lw     $t3, GOT_D_8008C950($gp)
/* 08C4 */ addiu  $t7, $t6, 0x20
/* 08C8 */ addiu  $t0, $t9, 0x20
/* 08CC */ bgez   $t7, .L8E0
/* 08D0 */ andi   $t8, $t7, 0x7FF
/* 08D4 */ beqz   $t8, .L8E0
/* 08D8 */ nop
/* 08DC */ addiu  $t8, $t8, -0x800
.L8E0:
/* 08E0 */ sh     $t8, 0xA($v0)
/* 08E4 */ bgez   $t0, .L8F8
/* 08E8 */ andi   $t1, $t0, 0x7FF
/* 08EC */ beqz   $t1, .L8F8
/* 08F0 */ nop
/* 08F4 */ addiu  $t1, $t1, -0x800
.L8F8:
/* 08F8 */ sh     $t1, 0x8($v0)
/* 08FC */ lbu    $t3, 0x0($t3)
/* 0900 */ lw     $t2, 0x0($v0)
/* 0904 */ sll    $t4, $t3, 6
/* 0908 */ addu   $t5, $t2, $t4
/* 090C */ bgez   $t5, .L920
/* 0910 */ andi   $t6, $t5, 0x7FF
/* 0914 */ beqz   $t6, .L920
/* 0918 */ nop
/* 091C */ addiu  $t6, $t6, -0x800
.L920:
/* 0920 */ sw     $t6, 0x0($v0)
.L924:
/* 0924 */ lw     $ra, 0x1C($sp)
/* 0928 */ addiu  $sp, $sp, 0x20
/* 092C */ jr     $ra
/* 0930 */ nop

# creates a DBStaticDiamond (0x545) at its own place, one per count in bit 0x83F
glabel DB_SuperSymbol_createDiamond
/* 0934 */ lui    $gp, 0x0
/* 0938 */ ori    $gp, $gp, 0x0
/* 093C */ nop
/* 0940 */ addiu  $sp, $sp, -0x28
/* 0944 */ sw     $s0, 0x1C($sp)
/* 0948 */ or     $s0, $a0, $zero
/* 094C */ sw     $ra, 0x24($sp)
/* 0950 */ sw     $gp, 0x20($sp)
/* 0954 */ lw     $t9, GOT_objNewPlacement($gp)
/* 0958 */ addiu  $a0, $zero, 0x20
/* 095C */ addiu  $a1, $zero, 0x545
/* 0960 */ jalr   $t9
/* 0964 */ nop
/* 0968 */ lwc1   $f4, 0xC($s0)
/* 096C */ lw     $gp, 0x20($sp)
/* 0970 */ addiu  $t6, $zero, 0x2
/* 0974 */ swc1   $f4, 0x8($v0)
/* 0978 */ lwc1   $f6, 0x10($s0)
/* 097C */ addiu  $t7, $zero, 0x1
/* 0980 */ or     $a0, $v0, $zero
/* 0984 */ swc1   $f6, 0xC($v0)
/* 0988 */ lwc1   $f8, 0x14($s0)
/* 098C */ sb     $t6, 0x4($v0)
/* 0990 */ sb     $t7, 0x5($v0)
/* 0994 */ swc1   $f8, 0x10($v0)
/* 0998 */ lw     $t9, GOT_objSetupObject($gp)
/* 099C */ lw     $t8, 0x30($s0)
/* 09A0 */ lb     $a2, 0xAC($s0)
/* 09A4 */ addiu  $a1, $zero, 0x5
/* 09A8 */ addiu  $a3, $zero, -0x1
/* 09AC */ jalr   $t9
/* 09B0 */ sw     $t8, 0x10($sp)
/* 09B4 */ lw     $gp, 0x20($sp)
/* 09B8 */ lw     $ra, 0x24($sp)
/* 09BC */ lw     $s0, 0x1C($sp)
/* 09C0 */ addiu  $sp, $sp, 0x28
/* 09C4 */ jr     $ra
/* 09C8 */ nop
/* 09CC */ nop

dll_rodata
ro_0:
    .asciz "def bits %d %d %d\n"
    .balign 4
    .asciz "USEOBJ.c: modelno out of range romdefno=%d\n"
    .balign 4
    .asciz " paused is True "
    .balign 4
    .asciz " Creating Diamond "
    .balign 4
ro_68:
    .word 0x40CCCCCD  # 6.4f
ro_6C:
    .word 0x40CCCCCD  # 6.4f

dll_data
data_0:
    .word 0xC19547AE  # -18.66f
    .word 0x412C51EC  # 10.77f
    .word 0x40900000  # 4.5f
    .word 0x419547AE  # 18.66f
    .word 0x412C51EC  # 10.77f
    .word 0x40900000  # 4.5f
    .word 0x00000000
    .word 0xC1AC51EC  # -21.54f
    .word 0x40900000  # 4.5f
data_24:
    .word 0x2AAAD556
data_28:
    .word 0x7FFF0000
    .word 0x00000000
