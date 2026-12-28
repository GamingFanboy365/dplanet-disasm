# DLL 314 (id 0x8069): foodbagGeneral (objects: foodbagGeneral)
# text 0xB00, rodata 0x20, data 0xE0, bss 0x0
.include "dll.inc"

dll_header 17, 1, 1
dll_ctor   foodbagGeneral_ctor
dll_dtor   foodbagGeneral_dtor
dll_export foodbagGeneral_setup  # 0
dll_export foodbagGeneral_control  # 1
dll_export foodbagGeneral_update  # 2
dll_export foodbagGeneral_print  # 3
dll_export foodbagGeneral_free  # 4
dll_export foodbagGeneral_getModelFlags  # 5
dll_export foodbagGeneral_getStateSize  # 6
dll_export foodbagGeneral_hasBag  # 7
dll_export foodbagGeneral_findNearest  # 8
dll_export foodbagGeneral_removeThrown  # 9
dll_export foodbagGeneral_updateSize  # 10
dll_export foodbagGeneral_addFood  # 11
dll_export foodbagGeneral_takeFood  # 12
dll_export foodbagGeneral_setEatAtOnce  # 13
dll_export foodbagGeneral_getSize  # 14
dll_export foodbagGeneral_countFood  # 15
dll_export foodbagGeneral_getMessageNo  # 16
dll_header_end

dll_got
got_import gDLL_gameplay, 0x10
got_import dllLoad, 0x14
got_import bitTableGet, 0x18
got_import bitTableSet, 0x1C
got_import gDLL_hud, 0x20
got_func   foodbagGeneral_updateSize, 0x24
got_func   foodbagGeneral_setEatAtOnce, 0x28
got_func   foodbagGeneral_takeFood, 0x2C
got_func   foodbagGeneral_addFood, 0x30
got_import dllFree, 0x34
got_import objGetPlayer, 0x38
got_import gDLL_amsfx, 0x3C
dll_gp_relocs
    .word foodbagGeneral_setup
    .word foodbagGeneral_control
    .word foodbagGeneral_free
    .word foodbagGeneral_findNearest
    .word foodbagGeneral_removeThrown
    .word foodbagGeneral_setEatAtOnce
    .word foodbagGeneral_addFood
    .word foodbagGeneral_takeFood
    .word foodbagGeneral_updateSize
    .word foodbagGeneral_eat
    .word foodbagGeneral_getMessageNo
dll_data_relocs
dll_got_end

dll_text

glabel foodbagGeneral_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel foodbagGeneral_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel foodbagGeneral_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x30
/* 0028 */ sw     $ra, 0x1C($sp)
/* 002C */ sw     $gp, 0x18($sp)
/* 0030 */ sw     $s0, 0x14($sp)
/* 0034 */ sw     $a1, 0x34($sp)
/* 0038 */ sw     $a2, 0x38($sp)
/* 003C */ lw     $t6, GOT_gDLL_gameplay($gp)
/* 0040 */ lw     $s0, 0xB8($a0)
/* 0044 */ lw     $t6, 0x0($t6)
/* 0048 */ lw     $t7, 0x0($t6)
/* 004C */ lw     $t9, 0x74($t7)  # gDLL_gameplay[28]
/* 0050 */ jalr   $t9
/* 0054 */ nop
/* 0058 */ lw     $gp, 0x18($sp)
/* 005C */ addiu  $a0, $zero, 0x38
/* 0060 */ addiu  $a1, $zero, 0xA
/* 0064 */ lw     $t9, GOT_dllLoad($gp)
/* 0068 */ sw     $v0, 0x24($sp)
/* 006C */ jalr   $t9
/* 0070 */ nop
/* 0074 */ lw     $gp, 0x18($sp)
/* 0078 */ lw     $a2, 0x24($sp)
/* 007C */ sw     $v0, 0x0($s0)
/* 0080 */ sb     $zero, 0x1C($s0)
/* 0084 */ addiu  $v0, $zero, 0x14
/* 0088 */ or     $a1, $zero, $zero
/* 008C */ or     $v1, $s0, $zero
/* 0090 */ or     $a0, $s0, $zero
.L94:
/* 0094 */ sw     $zero, 0x20($v1)
/* 0098 */ sh     $zero, 0x70($a0)
/* 009C */ sw     $zero, 0x24($v1)
/* 00A0 */ sh     $zero, 0x72($a0)
/* 00A4 */ sw     $zero, 0x28($v1)
/* 00A8 */ sh     $zero, 0x74($a0)
/* 00AC */ sw     $zero, 0x2C($v1)
/* 00B0 */ addiu  $a1, $a1, 0x4
/* 00B4 */ sh     $zero, 0x76($a0)
/* 00B8 */ addiu  $v1, $v1, 0x10
/* 00BC */ bne    $a1, $v0, .L94
/* 00C0 */ addiu  $a0, $a0, 0x8
/* 00C4 */ lui    $at, 0xBF80
/* 00C8 */ mtc1   $at, $f4
/* 00CC */ addiu  $at, $zero, 0x1
/* 00D0 */ bnez   $a2, .LF4
/* 00D4 */ swc1   $f4, 0x98($s0)
/* 00D8 */ addiu  $t8, $zero, 0x160
/* 00DC */ addiu  $t0, $zero, 0x161
/* 00E0 */ addiu  $t1, $zero, 0x162
/* 00E4 */ sh     $t8, 0x4($s0)
/* 00E8 */ sh     $t0, 0x6($s0)
/* 00EC */ b      .L110
/* 00F0 */ sh     $t1, 0x8($s0)
.LF4:
/* 00F4 */ bne    $a2, $at, .L110
/* 00F8 */ addiu  $t2, $zero, 0x163
/* 00FC */ addiu  $t3, $zero, 0x164
/* 0100 */ addiu  $t4, $zero, 0x165
/* 0104 */ sh     $t2, 0x4($s0)
/* 0108 */ sh     $t3, 0x6($s0)
/* 010C */ sh     $t4, 0x8($s0)
.L110:
/* 0110 */ lw     $t5, GOT_gDLL_gameplay($gp)
/* 0114 */ sh     $zero, 0xA($s0)
/* 0118 */ lw     $t5, 0x0($t5)
/* 011C */ lw     $t6, 0x0($t5)
/* 0120 */ lw     $t9, 0xA4($t6)  # gDLL_gameplay[40]
/* 0124 */ jalr   $t9
/* 0128 */ nop
/* 012C */ lw     $gp, 0x18($sp)
/* 0130 */ sw     $v0, 0xC($s0)
/* 0134 */ addiu  $a0, $zero, 0x383
/* 0138 */ lw     $t9, GOT_bitTableGet($gp)
/* 013C */ jalr   $t9
/* 0140 */ nop
/* 0144 */ beqz   $v0, .L158
/* 0148 */ lw     $gp, 0x18($sp)
/* 014C */ addiu  $t7, $zero, 0x1
/* 0150 */ b      .L15C
/* 0154 */ sb     $t7, 0x18($s0)
.L158:
/* 0158 */ sb     $zero, 0x18($s0)
.L15C:
/* 015C */ lw     $t8, GOT_gDLL_gameplay($gp)
/* 0160 */ lw     $t8, 0x0($t8)
/* 0164 */ lw     $t0, 0x0($t8)
/* 0168 */ lw     $t9, 0x8C($t0)  # gDLL_gameplay[34]
/* 016C */ jalr   $t9
/* 0170 */ nop
/* 0174 */ lw     $gp, 0x18($sp)
/* 0178 */ addiu  $t1, $v0, 0x1
/* 017C */ addiu  $t2, $v0, 0x2
/* 0180 */ sw     $t1, 0x10($s0)
/* 0184 */ sw     $t2, 0x14($s0)
/* 0188 */ lw     $t9, GOT_bitTableGet($gp)
/* 018C */ addiu  $a0, $zero, 0x384
/* 0190 */ jalr   $t9
/* 0194 */ nop
/* 0198 */ bnez   $v0, .L218
/* 019C */ lw     $gp, 0x18($sp)
/* 01A0 */ lw     $t9, GOT_bitTableGet($gp)
/* 01A4 */ addiu  $a0, $zero, 0x383
/* 01A8 */ jalr   $t9
/* 01AC */ nop
/* 01B0 */ bnez   $v0, .L218
/* 01B4 */ lw     $gp, 0x18($sp)
/* 01B8 */ lw     $t9, GOT_bitTableSet($gp)
/* 01BC */ addiu  $a0, $zero, 0x385
/* 01C0 */ addiu  $a1, $zero, 0x1
/* 01C4 */ jalr   $t9
/* 01C8 */ nop
/* 01CC */ lw     $gp, 0x18($sp)
/* 01D0 */ addiu  $a0, $zero, 0x386
/* 01D4 */ addiu  $a1, $zero, 0x1
/* 01D8 */ lw     $t9, GOT_bitTableSet($gp)
/* 01DC */ jalr   $t9
/* 01E0 */ nop
/* 01E4 */ lw     $gp, 0x18($sp)
/* 01E8 */ addiu  $a0, $zero, 0x387
/* 01EC */ addiu  $a1, $zero, 0x1
/* 01F0 */ lw     $t9, GOT_bitTableSet($gp)
/* 01F4 */ jalr   $t9
/* 01F8 */ nop
/* 01FC */ lw     $gp, 0x18($sp)
/* 0200 */ addiu  $a0, $zero, 0x384
/* 0204 */ addiu  $a1, $zero, 0x1
/* 0208 */ lw     $t9, GOT_bitTableSet($gp)
/* 020C */ jalr   $t9
/* 0210 */ nop
/* 0214 */ lw     $gp, 0x18($sp)
.L218:
/* 0218 */ lw     $ra, 0x1C($sp)
/* 021C */ lw     $s0, 0x14($sp)
/* 0220 */ addiu  $sp, $sp, 0x30
/* 0224 */ jr     $ra
/* 0228 */ nop

# export 1
glabel foodbagGeneral_control
/* 022C */ lui    $gp, 0x0
/* 0230 */ ori    $gp, $gp, 0x0
/* 0234 */ nop
/* 0238 */ addiu  $sp, $sp, -0x40
/* 023C */ sw     $s0, 0x18($sp)
/* 0240 */ lw     $s0, GOT_gDLL_hud($gp)
/* 0244 */ sw     $ra, 0x2C($sp)
/* 0248 */ sw     $gp, 0x28($sp)
/* 024C */ sw     $s3, 0x24($sp)
/* 0250 */ sw     $s2, 0x20($sp)
/* 0254 */ sw     $s1, 0x1C($sp)
/* 0258 */ sw     $a0, 0x40($sp)
/* 025C */ lw     $t7, 0x0($s0)
/* 0260 */ lw     $t6, 0x40($sp)
/* 0264 */ or     $a0, $zero, $zero
/* 0268 */ lw     $t8, 0x0($t7)
/* 026C */ lw     $s2, 0xB8($t6)
/* 0270 */ lw     $t9, 0x30($t8)  # gDLL_hud[11]
/* 0274 */ jalr   $t9
/* 0278 */ nop
/* 027C */ lw     $t0, 0x0($s0)
/* 0280 */ lw     $gp, 0x28($sp)
/* 0284 */ addiu  $a1, $zero, 0xD
/* 0288 */ lw     $t1, 0x0($t0)
/* 028C */ lw     $a0, GOT_data($gp)
/* 0290 */ lw     $t9, 0x24($t1)  # gDLL_hud[8]
/* 0294 */ addiu  $a0, $a0, %lo(data_A4)
/* 0298 */ jalr   $t9
/* 029C */ nop
/* 02A0 */ lw     $t2, 0x0($s0)
/* 02A4 */ lw     $gp, 0x28($sp)
/* 02A8 */ or     $s1, $v0, $zero
/* 02AC */ lw     $t3, 0x0($t2)
/* 02B0 */ lw     $t9, 0x2C($t3)  # gDLL_hud[10]
/* 02B4 */ jalr   $t9
/* 02B8 */ nop
/* 02BC */ lw     $t4, 0x0($s0)
/* 02C0 */ sw     $v0, 0x34($sp)
/* 02C4 */ lw     $gp, 0x28($sp)
/* 02C8 */ lw     $t5, 0x0($t4)
/* 02CC */ addiu  $a0, $zero, 0x1
/* 02D0 */ lw     $t9, 0x30($t5)  # gDLL_hud[11]
/* 02D4 */ jalr   $t9
/* 02D8 */ nop
/* 02DC */ lw     $gp, 0x28($sp)
/* 02E0 */ lw     $a0, 0x40($sp)
/* 02E4 */ lw     $t9, GOT_foodbagGeneral_updateSize($gp)
/* 02E8 */ jalr   $t9
/* 02EC */ nop
/* 02F0 */ addiu  $at, $zero, -0x1
/* 02F4 */ beq    $s1, $at, .L4A0
/* 02F8 */ lw     $gp, 0x28($sp)
/* 02FC */ addiu  $at, $zero, 0x383
/* 0300 */ bnel   $s1, $at, .L328
/* 0304 */ addiu  $at, $zero, 0x384
/* 0308 */ lw     $t9, GOT_foodbagGeneral_setEatAtOnce($gp)
/* 030C */ lw     $a0, 0x40($sp)
/* 0310 */ or     $a1, $zero, $zero
/* 0314 */ jalr   $t9
/* 0318 */ nop
/* 031C */ b      .L4A0
/* 0320 */ lw     $gp, 0x28($sp)
/* 0324 */ addiu  $at, $zero, 0x384
.L328:
/* 0328 */ bne    $s1, $at, .L34C
/* 032C */ nop
/* 0330 */ lw     $t9, GOT_foodbagGeneral_setEatAtOnce($gp)
/* 0334 */ lw     $a0, 0x40($sp)
/* 0338 */ addiu  $a1, $zero, 0x1
/* 033C */ jalr   $t9
/* 0340 */ nop
/* 0344 */ b      .L4A0
/* 0348 */ lw     $gp, 0x28($sp)
.L34C:
/* 034C */ lw     $s3, GOT_data($gp)
/* 0350 */ or     $v1, $zero, $zero
/* 0354 */ addiu  $s3, $s3, %lo(data_2C)
.L358:
/* 0358 */ lw     $t6, 0xC($s2)
/* 035C */ sll    $t7, $v1, 1
/* 0360 */ addu   $t8, $t6, $t7
/* 0364 */ lhu    $a2, 0x78($t8)
/* 0368 */ beql   $a2, $zero, .L4A4
/* 036C */ lw     $t4, 0x0($s2)
/* 0370 */ sh     $v1, 0x3E($sp)
/* 0374 */ lw     $t0, 0x0($s2)
/* 0378 */ or     $s0, $a2, $zero
/* 037C */ or     $a0, $a2, $zero
/* 0380 */ lw     $t1, 0x0($t0)
/* 0384 */ lw     $t9, 0x28($t1)
/* 0388 */ jalr   $t9
/* 038C */ nop
/* 0390 */ sll    $t2, $v0, 2
/* 0394 */ addu   $t2, $t2, $v0
/* 0398 */ sll    $t2, $t2, 1
/* 039C */ addu   $a0, $s3, $t2
/* 03A0 */ lh     $t3, 0x6($a0)
/* 03A4 */ lhu    $v1, 0x3E($sp)
/* 03A8 */ lw     $gp, 0x28($sp)
/* 03AC */ bne    $s1, $t3, .L490
/* 03B0 */ addiu  $v1, $v1, 0x1
/* 03B4 */ lw     $v1, 0x34($sp)
/* 03B8 */ addiu  $at, $zero, 0x385
/* 03BC */ beq    $v1, $at, .L3DC
/* 03C0 */ addiu  $at, $zero, 0x386
/* 03C4 */ beq    $v1, $at, .L444
/* 03C8 */ addiu  $at, $zero, 0x387
/* 03CC */ beql   $v1, $at, .L4A4
/* 03D0 */ lw     $t4, 0x0($s2)
/* 03D4 */ b      .L4A4
/* 03D8 */ lw     $t4, 0x0($s2)
.L3DC:
/* 03DC */ lw     $t4, 0x10($s2)
/* 03E0 */ lw     $t6, 0x14($s2)
/* 03E4 */ lb     $t5, 0x0($t4)
/* 03E8 */ lb     $t7, 0x0($t6)
/* 03EC */ slt    $at, $t5, $t7
/* 03F0 */ beql   $at, $zero, .L4A4
/* 03F4 */ lw     $t4, 0x0($s2)
/* 03F8 */ lbu    $t8, 0x2($a0)
/* 03FC */ beql   $t8, $zero, .L4A4
/* 0400 */ lw     $t4, 0x0($s2)
/* 0404 */ lw     $t9, GOT_text($gp)
/* 0408 */ or     $a0, $s2, $zero
/* 040C */ or     $a1, $s0, $zero
/* 0410 */ addiu  $t9, $t9, %lo(foodbagGeneral_eat)
/* 0414 */ jalr   $t9
/* 0418 */ nop
/* 041C */ beqz   $v0, .L4A0
/* 0420 */ lw     $gp, 0x28($sp)
/* 0424 */ lw     $t9, GOT_foodbagGeneral_takeFood($gp)
/* 0428 */ sll    $a1, $s1, 16
/* 042C */ sra    $t0, $a1, 16
/* 0430 */ or     $a1, $t0, $zero
/* 0434 */ jalr   $t9
/* 0438 */ lw     $a0, 0x40($sp)
/* 043C */ b      .L4A0
/* 0440 */ lw     $gp, 0x28($sp)
.L444:
/* 0444 */ lw     $t1, 0x0($s2)
/* 0448 */ lw     $a0, 0x40($sp)
/* 044C */ or     $a1, $s0, $zero
/* 0450 */ lw     $t9, 0x0($t1)
/* 0454 */ addiu  $a2, $s2, 0x1C
/* 0458 */ or     $a3, $s3, $zero
/* 045C */ lw     $t9, 0x4($t9)
/* 0460 */ jalr   $t9
/* 0464 */ nop
/* 0468 */ beqz   $v0, .L4A0
/* 046C */ lw     $gp, 0x28($sp)
/* 0470 */ lw     $t9, GOT_foodbagGeneral_takeFood($gp)
/* 0474 */ sll    $a1, $s1, 16
/* 0478 */ sra    $t2, $a1, 16
/* 047C */ or     $a1, $t2, $zero
/* 0480 */ jalr   $t9
/* 0484 */ lw     $a0, 0x40($sp)
/* 0488 */ b      .L4A0
/* 048C */ lw     $gp, 0x28($sp)
.L490:
/* 0490 */ andi   $t3, $v1, 0xFFFF
/* 0494 */ slti   $at, $t3, 0x1E
/* 0498 */ bnez   $at, .L358
/* 049C */ or     $v1, $t3, $zero
.L4A0:
/* 04A0 */ lw     $t4, 0x0($s2)
.L4A4:
/* 04A4 */ lw     $s3, GOT_data($gp)
/* 04A8 */ lw     $a0, 0xC($s2)
/* 04AC */ lw     $t6, 0x0($t4)
/* 04B0 */ addiu  $a1, $s3, %lo(data_2C)
/* 04B4 */ lw     $t9, 0x10($t6)
/* 04B8 */ jalr   $t9
/* 04BC */ nop
/* 04C0 */ lw     $gp, 0x28($sp)
/* 04C4 */ beqz   $v0, .L4E4
/* 04C8 */ andi   $a2, $v0, 0xFFFF
/* 04CC */ lw     $t9, GOT_foodbagGeneral_addFood($gp)
/* 04D0 */ lw     $a0, 0x40($sp)
/* 04D4 */ or     $a1, $a2, $zero
/* 04D8 */ jalr   $t9
/* 04DC */ nop
/* 04E0 */ lw     $gp, 0x28($sp)
.L4E4:
/* 04E4 */ lw     $ra, 0x2C($sp)
/* 04E8 */ lw     $s0, 0x18($sp)
/* 04EC */ lw     $s1, 0x1C($sp)
/* 04F0 */ lw     $s2, 0x20($sp)
/* 04F4 */ lw     $s3, 0x24($sp)
/* 04F8 */ jr     $ra
/* 04FC */ addiu  $sp, $sp, 0x40

# export 2
glabel foodbagGeneral_update
/* 0500 */ sw     $a0, 0x0($sp)
/* 0504 */ jr     $ra
/* 0508 */ nop

# export 3
glabel foodbagGeneral_print
/* 050C */ sw     $a0, 0x0($sp)
/* 0510 */ sw     $a1, 0x4($sp)
/* 0514 */ sw     $a2, 0x8($sp)
/* 0518 */ sw     $a3, 0xC($sp)
/* 051C */ jr     $ra
/* 0520 */ nop

# export 4
glabel foodbagGeneral_free
/* 0524 */ lui    $gp, 0x0
/* 0528 */ ori    $gp, $gp, 0x0
/* 052C */ nop
/* 0530 */ addiu  $sp, $sp, -0x20
/* 0534 */ sw     $a1, 0x24($sp)
/* 0538 */ or     $a1, $a0, $zero
/* 053C */ sw     $ra, 0x1C($sp)
/* 0540 */ sw     $gp, 0x18($sp)
/* 0544 */ sw     $a0, 0x20($sp)
/* 0548 */ lw     $t9, GOT_dllFree($gp)
/* 054C */ lw     $v0, 0xB8($a1)
/* 0550 */ jalr   $t9
/* 0554 */ lw     $a0, 0x0($v0)
/* 0558 */ lw     $gp, 0x18($sp)
/* 055C */ lw     $ra, 0x1C($sp)
/* 0560 */ addiu  $sp, $sp, 0x20
/* 0564 */ jr     $ra
/* 0568 */ nop

# export 5
glabel foodbagGeneral_getModelFlags
/* 056C */ sw     $a0, 0x0($sp)
/* 0570 */ or     $v0, $zero, $zero
/* 0574 */ jr     $ra
/* 0578 */ nop

# export 6
glabel foodbagGeneral_getStateSize
/* 057C */ sw     $a0, 0x0($sp)
/* 0580 */ sw     $a1, 0x4($sp)
/* 0584 */ addiu  $v0, $zero, 0x9C
/* 0588 */ jr     $ra
/* 058C */ nop

# has the player any food bag?
# export 7
glabel foodbagGeneral_hasBag
/* 0590 */ lw     $v0, 0xB8($a0)
/* 0594 */ lhu    $t6, 0xA($v0)
/* 0598 */ or     $v0, $zero, $zero
/* 059C */ beqz   $t6, .L5AC
/* 05A0 */ nop
/* 05A4 */ jr     $ra
/* 05A8 */ addiu  $v0, $zero, 0x1
.L5AC:
/* 05AC */ jr     $ra
/* 05B0 */ nop

# passes on to foodbagFindNearest with its list of thrown food
# export 8
glabel foodbagGeneral_findNearest
/* 05B4 */ lui    $gp, 0x0
/* 05B8 */ ori    $gp, $gp, 0x0
/* 05BC */ nop
/* 05C0 */ addiu  $sp, $sp, -0x20
/* 05C4 */ sw     $ra, 0x1C($sp)
/* 05C8 */ sw     $gp, 0x18($sp)
/* 05CC */ lw     $v0, 0xB8($a0)
/* 05D0 */ lw     $t6, 0x0($v0)
/* 05D4 */ addiu  $a3, $v0, 0x1C
/* 05D8 */ lw     $t7, 0x0($t6)
/* 05DC */ lw     $t9, 0x8($t7)
/* 05E0 */ jalr   $t9
/* 05E4 */ nop
/* 05E8 */ lw     $gp, 0x18($sp)
/* 05EC */ lw     $ra, 0x1C($sp)
/* 05F0 */ addiu  $sp, $sp, 0x20
/* 05F4 */ jr     $ra
/* 05F8 */ nop

# passes on to foodbagRemoveThrown
# export 9
glabel foodbagGeneral_removeThrown
/* 05FC */ lui    $gp, 0x0
/* 0600 */ ori    $gp, $gp, 0x0
/* 0604 */ nop
/* 0608 */ addiu  $sp, $sp, -0x20
/* 060C */ sw     $ra, 0x1C($sp)
/* 0610 */ sw     $gp, 0x18($sp)
/* 0614 */ or     $a2, $a0, $zero
/* 0618 */ or     $a3, $a1, $zero
/* 061C */ lw     $v0, 0xB8($a2)
/* 0620 */ or     $a0, $a3, $zero
/* 0624 */ lw     $t6, 0x0($v0)
/* 0628 */ addiu  $a1, $v0, 0x1C
/* 062C */ lw     $t7, 0x0($t6)
/* 0630 */ lw     $t9, 0xC($t7)
/* 0634 */ jalr   $t9
/* 0638 */ nop
/* 063C */ lw     $gp, 0x18($sp)
/* 0640 */ lw     $ra, 0x1C($sp)
/* 0644 */ addiu  $sp, $sp, 0x20
/* 0648 */ jr     $ra
/* 064C */ nop

# switches the bits 0x383/0x384 (eat food at once or store it); returns the old mode
# export 13
glabel foodbagGeneral_setEatAtOnce
/* 0650 */ lui    $gp, 0x0
/* 0654 */ ori    $gp, $gp, 0x0
/* 0658 */ nop
/* 065C */ addiu  $sp, $sp, -0x28
/* 0660 */ sw     $ra, 0x1C($sp)
/* 0664 */ sw     $gp, 0x18($sp)
/* 0668 */ lw     $t6, 0xB8($a0)
/* 066C */ sw     $t6, 0x24($sp)
/* 0670 */ lbu    $t8, 0x18($t6)
/* 0674 */ bnez   $a1, .L6B8
/* 0678 */ sw     $t8, 0x20($sp)
/* 067C */ lw     $t9, GOT_bitTableSet($gp)
/* 0680 */ addiu  $a0, $zero, 0x383
/* 0684 */ or     $a1, $zero, $zero
/* 0688 */ jalr   $t9
/* 068C */ nop
/* 0690 */ lw     $gp, 0x18($sp)
/* 0694 */ addiu  $a0, $zero, 0x384
/* 0698 */ addiu  $a1, $zero, 0x1
/* 069C */ lw     $t9, GOT_bitTableSet($gp)
/* 06A0 */ jalr   $t9
/* 06A4 */ nop
/* 06A8 */ lw     $t9, 0x24($sp)
/* 06AC */ lw     $gp, 0x18($sp)
/* 06B0 */ b      .L6F4
/* 06B4 */ sb     $zero, 0x18($t9)
.L6B8:
/* 06B8 */ lw     $t9, GOT_bitTableSet($gp)
/* 06BC */ addiu  $a0, $zero, 0x383
/* 06C0 */ addiu  $a1, $zero, 0x1
/* 06C4 */ jalr   $t9
/* 06C8 */ nop
/* 06CC */ lw     $gp, 0x18($sp)
/* 06D0 */ addiu  $a0, $zero, 0x384
/* 06D4 */ or     $a1, $zero, $zero
/* 06D8 */ lw     $t9, GOT_bitTableSet($gp)
/* 06DC */ jalr   $t9
/* 06E0 */ nop
/* 06E4 */ lw     $t1, 0x24($sp)
/* 06E8 */ lw     $gp, 0x18($sp)
/* 06EC */ addiu  $t0, $zero, 0x1
/* 06F0 */ sb     $t0, 0x18($t1)
.L6F4:
/* 06F4 */ lw     $v0, 0x20($sp)
/* 06F8 */ lw     $ra, 0x1C($sp)
/* 06FC */ addiu  $sp, $sp, 0x28
/* 0700 */ jr     $ra
/* 0704 */ nop

# eats it if wanted and hungry or if there is no bag or no room, else stores it
# export 11
glabel foodbagGeneral_addFood
/* 0708 */ lui    $gp, 0x0
/* 070C */ ori    $gp, $gp, 0x0
/* 0710 */ nop
/* 0714 */ addiu  $sp, $sp, -0x20
/* 0718 */ sw     $ra, 0x1C($sp)
/* 071C */ sw     $gp, 0x18($sp)
/* 0720 */ sw     $s0, 0x14($sp)
/* 0724 */ sw     $a1, 0x24($sp)
/* 0728 */ lw     $s0, 0xB8($a0)
/* 072C */ addiu  $at, $zero, 0x1
/* 0730 */ lbu    $t6, 0x18($s0)
/* 0734 */ bnel   $t6, $at, .L75C
/* 0738 */ lhu    $a1, 0xA($s0)
/* 073C */ lw     $t7, 0x10($s0)
/* 0740 */ lw     $t9, 0x14($s0)
/* 0744 */ lb     $t8, 0x0($t7)
/* 0748 */ lb     $t0, 0x0($t9)
/* 074C */ slt    $at, $t8, $t0
/* 0750 */ bnez   $at, .L764
/* 0754 */ nop
/* 0758 */ lhu    $a1, 0xA($s0)
.L75C:
/* 075C */ bnel   $a1, $zero, .L788
/* 0760 */ lw     $t1, 0x0($s0)
.L764:
/* 0764 */ lw     $t9, GOT_text($gp)
/* 0768 */ or     $a0, $s0, $zero
/* 076C */ lw     $a1, 0x24($sp)
/* 0770 */ addiu  $t9, $t9, %lo(foodbagGeneral_eat)
/* 0774 */ jalr   $t9
/* 0778 */ nop
/* 077C */ b      .L7CC
/* 0780 */ lw     $gp, 0x18($sp)
/* 0784 */ lw     $t1, 0x0($s0)
.L788:
/* 0788 */ lw     $a3, GOT_data($gp)
/* 078C */ lw     $a0, 0x24($sp)
/* 0790 */ lw     $t2, 0x0($t1)
/* 0794 */ lw     $a2, 0xC($s0)
/* 0798 */ addiu  $a3, $a3, %lo(data_2C)
/* 079C */ lw     $t9, 0x14($t2)
/* 07A0 */ jalr   $t9
/* 07A4 */ nop
/* 07A8 */ bnez   $v0, .L7CC
/* 07AC */ lw     $gp, 0x18($sp)
/* 07B0 */ lw     $t9, GOT_text($gp)
/* 07B4 */ or     $a0, $s0, $zero
/* 07B8 */ lw     $a1, 0x24($sp)
/* 07BC */ addiu  $t9, $t9, %lo(foodbagGeneral_eat)
/* 07C0 */ jalr   $t9
/* 07C4 */ nop
/* 07C8 */ lw     $gp, 0x18($sp)
.L7CC:
/* 07CC */ lw     $ra, 0x1C($sp)
/* 07D0 */ lw     $s0, 0x14($sp)
/* 07D4 */ addiu  $sp, $sp, 0x20
/* 07D8 */ jr     $ra
/* 07DC */ nop

# takes the food of a game bit out of the bag
# export 12
glabel foodbagGeneral_takeFood
/* 07E0 */ lui    $gp, 0x0
/* 07E4 */ ori    $gp, $gp, 0x0
/* 07E8 */ nop
/* 07EC */ addiu  $sp, $sp, -0x20
/* 07F0 */ sw     $ra, 0x1C($sp)
/* 07F4 */ sw     $gp, 0x18($sp)
/* 07F8 */ sw     $a1, 0x24($sp)
/* 07FC */ or     $a3, $a0, $zero
/* 0800 */ lw     $v0, 0xB8($a3)
/* 0804 */ lw     $a2, GOT_data($gp)
/* 0808 */ lh     $a0, 0x26($sp)
/* 080C */ lw     $t6, 0x0($v0)
/* 0810 */ lw     $a1, 0xC($v0)
/* 0814 */ addiu  $a2, $a2, %lo(data_2C)
/* 0818 */ lw     $t7, 0x0($t6)
/* 081C */ lw     $t9, 0x18($t7)
/* 0820 */ jalr   $t9
/* 0824 */ nop
/* 0828 */ lw     $gp, 0x18($sp)
/* 082C */ lw     $ra, 0x1C($sp)
/* 0830 */ addiu  $sp, $sp, 0x20
/* 0834 */ jr     $ra
/* 0838 */ nop

# asks for the size of the bags found
# export 10
glabel foodbagGeneral_updateSize
/* 083C */ lui    $gp, 0x0
/* 0840 */ ori    $gp, $gp, 0x0
/* 0844 */ nop
/* 0848 */ addiu  $sp, $sp, -0x28
/* 084C */ sw     $ra, 0x1C($sp)
/* 0850 */ sw     $gp, 0x18($sp)
/* 0854 */ or     $a1, $a0, $zero
/* 0858 */ lw     $v1, 0xB8($a1)
/* 085C */ sw     $v1, 0x24($sp)
/* 0860 */ lw     $t6, 0x0($v1)
/* 0864 */ addiu  $a0, $v1, 0x4
/* 0868 */ lw     $t7, 0x0($t6)
/* 086C */ lw     $t9, 0x20($t7)
/* 0870 */ jalr   $t9
/* 0874 */ nop
/* 0878 */ lw     $v1, 0x24($sp)
/* 087C */ lw     $gp, 0x18($sp)
/* 0880 */ sh     $v0, 0xA($v1)
/* 0884 */ lw     $ra, 0x1C($sp)
/* 0888 */ jr     $ra
/* 088C */ addiu  $sp, $sp, 0x28

# adds the life of a food to the player's, up to the maximum, with a sound
glabel foodbagGeneral_eat
/* 0890 */ lui    $gp, 0x0
/* 0894 */ ori    $gp, $gp, 0x0
/* 0898 */ nop
/* 089C */ addiu  $sp, $sp, -0x30
/* 08A0 */ sw     $s0, 0x24($sp)
/* 08A4 */ or     $s0, $a0, $zero
/* 08A8 */ sw     $ra, 0x2C($sp)
/* 08AC */ sw     $gp, 0x28($sp)
/* 08B0 */ lw     $t6, 0x0($s0)
/* 08B4 */ or     $a0, $a1, $zero
/* 08B8 */ lw     $t7, 0x0($t6)
/* 08BC */ lw     $t9, 0x28($t7)
/* 08C0 */ jalr   $t9
/* 08C4 */ nop
/* 08C8 */ lw     $gp, 0x28($sp)
/* 08CC */ sll    $t8, $v0, 2
/* 08D0 */ addu   $t8, $t8, $v0
/* 08D4 */ lw     $t0, GOT_data($gp)
/* 08D8 */ sll    $t8, $t8, 1
/* 08DC */ or     $v0, $zero, $zero
/* 08E0 */ addiu  $t0, $t0, %lo(data_2C)
/* 08E4 */ addu   $t1, $t8, $t0
/* 08E8 */ lbu    $a1, 0x2($t1)
/* 08EC */ beqz   $a1, .L9F8
/* 08F0 */ nop
/* 08F4 */ lw     $v1, 0x10($s0)
/* 08F8 */ lw     $t2, 0x14($s0)
/* 08FC */ lb     $a3, 0x0($v1)
/* 0900 */ lb     $a0, 0x0($t2)
/* 0904 */ addu   $a2, $a1, $a3
/* 0908 */ slt    $at, $a0, $a2
/* 090C */ beql   $at, $zero, .L980
/* 0910 */ sb     $a2, 0x0($v1)
/* 0914 */ beql   $a3, $a0, .L974
/* 0918 */ sb     $a0, 0x0($v1)
/* 091C */ lw     $t9, GOT_objGetPlayer($gp)
/* 0920 */ jalr   $t9
/* 0924 */ nop
/* 0928 */ lw     $gp, 0x28($sp)
/* 092C */ sw     $zero, 0x10($sp)
/* 0930 */ sw     $zero, 0x14($sp)
/* 0934 */ lw     $t3, GOT_gDLL_amsfx($gp)
/* 0938 */ sw     $zero, 0x18($sp)
/* 093C */ or     $a0, $v0, $zero
/* 0940 */ lw     $t3, 0x0($t3)
/* 0944 */ addiu  $a1, $zero, 0x5EE
/* 0948 */ addiu  $a2, $zero, 0x7F
/* 094C */ lw     $t4, 0x0($t3)
/* 0950 */ or     $a3, $zero, $zero
/* 0954 */ lw     $t9, 0xC($t4)  # gDLL_amsfx[2]
/* 0958 */ jalr   $t9
/* 095C */ nop
/* 0960 */ lw     $t5, 0x14($s0)
/* 0964 */ lw     $gp, 0x28($sp)
/* 0968 */ lw     $v1, 0x10($s0)
/* 096C */ lb     $a0, 0x0($t5)
/* 0970 */ sb     $a0, 0x0($v1)
.L974:
/* 0974 */ b      .L9F8
/* 0978 */ addiu  $v0, $zero, 0x1
/* 097C */ sb     $a2, 0x0($v1)
.L980:
/* 0980 */ lw     $t8, 0x14($s0)
/* 0984 */ lw     $t6, 0x10($s0)
/* 0988 */ lui    $at, 0x42F0
/* 098C */ lb     $t0, 0x0($t8)
/* 0990 */ lb     $t7, 0x0($t6)
/* 0994 */ bne    $t7, $t0, .L9A8
/* 0998 */ nop
/* 099C */ mtc1   $at, $f4
/* 09A0 */ nop
/* 09A4 */ swc1   $f4, 0x98($s0)
.L9A8:
/* 09A8 */ lw     $t9, GOT_objGetPlayer($gp)
/* 09AC */ jalr   $t9
/* 09B0 */ nop
/* 09B4 */ lw     $gp, 0x28($sp)
/* 09B8 */ sw     $zero, 0x10($sp)
/* 09BC */ sw     $zero, 0x14($sp)
/* 09C0 */ lw     $t1, GOT_gDLL_amsfx($gp)
/* 09C4 */ sw     $zero, 0x18($sp)
/* 09C8 */ or     $a0, $v0, $zero
/* 09CC */ lw     $t1, 0x0($t1)
/* 09D0 */ addiu  $a1, $zero, 0x5EE
/* 09D4 */ addiu  $a2, $zero, 0x7F
/* 09D8 */ lw     $t2, 0x0($t1)
/* 09DC */ or     $a3, $zero, $zero
/* 09E0 */ lw     $t9, 0xC($t2)  # gDLL_amsfx[2]
/* 09E4 */ jalr   $t9
/* 09E8 */ nop
/* 09EC */ lw     $gp, 0x28($sp)
/* 09F0 */ b      .L9F8
/* 09F4 */ addiu  $v0, $zero, 0x1
.L9F8:
/* 09F8 */ lw     $ra, 0x2C($sp)
/* 09FC */ lw     $s0, 0x24($sp)
/* 0A00 */ addiu  $sp, $sp, 0x30
/* 0A04 */ jr     $ra
/* 0A08 */ nop

# returns the number of places in the bag
# export 14
glabel foodbagGeneral_getSize
/* 0A0C */ lw     $v1, 0xB8($a0)
/* 0A10 */ lhu    $v0, 0xA($v1)
/* 0A14 */ jr     $ra
/* 0A18 */ nop

# number of places taken up to the first empty one
# export 15
glabel foodbagGeneral_countFood
/* 0A1C */ lw     $v0, 0xB8($a0)
/* 0A20 */ or     $v1, $zero, $zero
/* 0A24 */ lw     $a1, 0xC($v0)
/* 0A28 */ lhu    $t6, 0x78($a1)
/* 0A2C */ beql   $t6, $zero, .LA6C
/* 0A30 */ or     $v0, $v1, $zero
/* 0A34 */ lhu    $a0, 0xA($v0)
/* 0A38 */ addiu  $v1, $v1, 0x1
.LA3C:
/* 0A3C */ sll    $t7, $v1, 24
/* 0A40 */ sra    $v1, $t7, 24
/* 0A44 */ bnel   $v1, $a0, .LA58
/* 0A48 */ sll    $t9, $v1, 1
/* 0A4C */ jr     $ra
/* 0A50 */ or     $v0, $a0, $zero
/* 0A54 */ sll    $t9, $v1, 1
.LA58:
/* 0A58 */ addu   $t0, $a1, $t9
/* 0A5C */ lhu    $t1, 0x78($t0)
/* 0A60 */ bnel   $t1, $zero, .LA3C
/* 0A64 */ addiu  $v1, $v1, 0x1
/* 0A68 */ or     $v0, $v1, $zero
.LA6C:
/* 0A6C */ jr     $ra
/* 0A70 */ nop

# number 0x444 to 0x447 for the bit of a food, from a table; same kind as the first-pick-up number
# export 16
glabel foodbagGeneral_getMessageNo
/* 0A74 */ lui    $gp, 0x0
/* 0A78 */ ori    $gp, $gp, 0x0
/* 0A7C */ nop
/* 0A80 */ sw     $a0, 0x0($sp)
/* 0A84 */ sll    $t6, $a0, 16
/* 0A88 */ sra    $a0, $t6, 16
/* 0A8C */ lw     $t8, GOT_data($gp)
/* 0A90 */ or     $v1, $zero, $zero
/* 0A94 */ lh     $t8, %lo(data_0)($t8)
/* 0A98 */ beql   $a0, $t8, .LAD0
/* 0A9C */ addiu  $at, $zero, 0xA
/* 0AA0 */ lw     $v0, GOT_data($gp)
/* 0AA4 */ addiu  $v0, $v0, %lo(data_0)
/* 0AA8 */ addiu  $v1, $v1, 0x1
.LAAC:
/* 0AAC */ slti   $at, $v1, 0xA
/* 0AB0 */ beql   $at, $zero, .LAD0
/* 0AB4 */ addiu  $at, $zero, 0xA
/* 0AB8 */ sll    $t9, $v1, 1
/* 0ABC */ addu   $t0, $v0, $t9
/* 0AC0 */ lh     $t1, 0x0($t0)
/* 0AC4 */ bnel   $a0, $t1, .LAAC
/* 0AC8 */ addiu  $v1, $v1, 0x1
/* 0ACC */ addiu  $at, $zero, 0xA
.LAD0:
/* 0AD0 */ bne    $v1, $at, .LADC
/* 0AD4 */ nop
/* 0AD8 */ or     $v1, $zero, $zero
.LADC:
/* 0ADC */ lw     $t3, GOT_data($gp)
/* 0AE0 */ sll    $t2, $v1, 1
/* 0AE4 */ addiu  $t3, $t3, %lo(data_18)
/* 0AE8 */ addu   $t4, $t2, $t3
/* 0AEC */ lh     $v0, 0x0($t4)
/* 0AF0 */ jr     $ra
/* 0AF4 */ nop
/* 0AF8 */ nop
/* 0AFC */ nop

dll_rodata
ro_0:
    .asciz " Food Type Found %i : Obj %i "
    .balign 4

dll_data
data_0:
    .word 0x01660167
    .word 0x0256036E
    .word 0x037F0380
    .word 0x03810543
    .word 0x05440545
    .word 0x05460000
data_18:
    .word 0x04440444
    .word 0x04440447
    .word 0x04470446
    .word 0x04460445
    .word 0x04450445
data_2C:
    .word 0x00000000
    .word 0x0000FFFF
    .word 0xFFFF07D0
    .word 0x01010004
    .word 0x0166003B
    .word 0x17700401
    .word 0x00040167
    .word 0x003B1770
    .word 0x02010000
    .word 0x0256003B
    .word 0x17700402
    .word 0x0010036E
    .word 0x03141770
    .word 0x08020000
    .word 0x037F0314
    .word 0x75300801
    .word 0x00400380
    .word 0x03137530
    .word 0x04010000
    .word 0x03810313
    .word 0x75300101
    .word 0x02000543
    .word 0x02DB7530
    .word 0x04010200
    .word 0x054402DB
    .word 0x75300101
    .word 0x00000545
    .word 0x02DB7530
    .word 0x02010200
    .word 0x054602DB
data_A4:
    .word 0x00000383
    .word 0x00000384
    .word 0x00000166
    .word 0x00000167
    .word 0x00000256
    .word 0x0000036E
    .word 0x0000037F
    .word 0x00000380
    .word 0x00000381
    .word 0x00000543
    .word 0x00000544
    .word 0x00000545
    .word 0x00000546
    .word 0x00000000
    .word 0x00000000
