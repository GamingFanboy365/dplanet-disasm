# DLL 768 (id 0x822F): SPShop (objects: SPShop)
# text 0x960, rodata 0xC0, data 0x3C0, bss 0x0
.include "dll.inc"

dll_header 21, 1, 1
dll_ctor   SPShop_ctor
dll_dtor   SPShop_dtor
dll_export SPShop_setup  # 0
dll_export SPShop_control  # 1
dll_export SPShop_update  # 2
dll_export SPShop_print  # 3
dll_export SPShop_free  # 4
dll_export SPShop_getModelFlags  # 5
dll_export SPShop_getStateSize  # 6
dll_export SPShop_getState  # 7
dll_export SPShop_startSequence  # 8
dll_export SPShop_isInStock  # 9
dll_export SPShop_isSold  # 10
dll_export SPShop_getLowestPrice  # 11
dll_export SPShop_getUnusedPrice  # 12
dll_export SPShop_getAskingPrice  # 13
dll_export SPShop_getItemTextId  # 14
dll_export SPShop_setCurrentItem  # 15
dll_export SPShop_getCurrentItem  # 16
dll_export SPShop_sellCurrentItem  # 17
dll_export SPShop_startScarabGame  # 18
dll_export SPShop_addScarabs  # 19
dll_export SPShop_getScarabCounts  # 20
dll_header_end

dll_got
got_import objAddObjectType, 0x10
got_import bitTableSet, 0x14
got_import objGetPlayer, 0x18
got_import gDLL_gameplay, 0x1C
got_import envFxActionStart, 0x20
got_import envLightFxStart, 0x24
got_import gDLL_amseq2, 0x28
got_import lightSetOverhead, 0x2C
got_import bitTableGet, 0x30
got_import mapWarp, 0x34
got_import objDrawModel, 0x38
got_import objFreeObjectType, 0x3C
got_import gDLL_animseq, 0x40
got_import mathRnd, 0x44
dll_gp_relocs
    .word SPShop_setup
    .word SPShop_control
    .word SPShop_print
    .word SPShop_free
    .word SPShop_startSequence
    .word SPShop_isInStock
    .word SPShop_isSold
    .word SPShop_getLowestPrice
    .word SPShop_getUnusedPrice
    .word SPShop_getAskingPrice
    .word SPShop_getItemTextId
    .word SPShop_sellCurrentItem
    .word SPShop_drawPrices
dll_data_relocs
dll_got_end

dll_text

glabel SPShop_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel SPShop_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel SPShop_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x20
/* 0028 */ sw     $ra, 0x1C($sp)
/* 002C */ sw     $gp, 0x18($sp)
/* 0030 */ sw     $a1, 0x24($sp)
/* 0034 */ sw     $a2, 0x28($sp)
/* 0038 */ lw     $t9, GOT_objAddObjectType($gp)
/* 003C */ addiu  $a1, $zero, 0xA
/* 0040 */ jalr   $t9
/* 0044 */ nop
/* 0048 */ lw     $gp, 0x18($sp)
/* 004C */ addiu  $a0, $zero, 0x29
/* 0050 */ or     $a1, $zero, $zero
/* 0054 */ lw     $t9, GOT_bitTableSet($gp)
/* 0058 */ jalr   $t9
/* 005C */ nop
/* 0060 */ lw     $gp, 0x18($sp)
/* 0064 */ lw     $t9, GOT_text($gp)
/* 0068 */ addiu  $t9, $t9, %lo(SPShop_drawPrices)
/* 006C */ jalr   $t9
/* 0070 */ nop
/* 0074 */ lw     $gp, 0x18($sp)
/* 0078 */ lw     $ra, 0x1C($sp)
/* 007C */ addiu  $sp, $sp, 0x20
/* 0080 */ jr     $ra
/* 0084 */ nop

# export 1
glabel SPShop_control
/* 0088 */ lui    $gp, 0x0
/* 008C */ ori    $gp, $gp, 0x0
/* 0090 */ nop
/* 0094 */ addiu  $sp, $sp, -0x30
/* 0098 */ sw     $s0, 0x1C($sp)
/* 009C */ or     $s0, $a0, $zero
/* 00A0 */ sw     $ra, 0x24($sp)
/* 00A4 */ sw     $gp, 0x20($sp)
/* 00A8 */ lw     $t9, GOT_objGetPlayer($gp)
/* 00AC */ jalr   $t9
/* 00B0 */ nop
/* 00B4 */ sw     $v0, 0x2C($sp)
/* 00B8 */ lw     $t6, 0xDC($s0)
/* 00BC */ lw     $gp, 0x20($sp)
/* 00C0 */ bnez   $t6, .L264
/* 00C4 */ nop
/* 00C8 */ lw     $t7, GOT_gDLL_gameplay($gp)
/* 00CC */ lb     $a0, 0xAC($s0)
/* 00D0 */ or     $a1, $zero, $zero
/* 00D4 */ lw     $t7, 0x0($t7)
/* 00D8 */ addiu  $a2, $zero, 0x1
/* 00DC */ lw     $t8, 0x0($t7)
/* 00E0 */ lw     $t9, 0x50($t8)  # gDLL_gameplay[19]
/* 00E4 */ jalr   $t9
/* 00E8 */ nop
/* 00EC */ lw     $gp, 0x20($sp)
/* 00F0 */ lb     $a0, 0xAC($s0)
/* 00F4 */ addiu  $a1, $zero, 0x5
/* 00F8 */ lw     $t0, GOT_gDLL_gameplay($gp)
/* 00FC */ addiu  $a2, $zero, 0x1
/* 0100 */ lw     $t0, 0x0($t0)
/* 0104 */ lw     $t1, 0x0($t0)
/* 0108 */ lw     $t9, 0x50($t1)  # gDLL_gameplay[19]
/* 010C */ jalr   $t9
/* 0110 */ nop
/* 0114 */ lw     $t2, 0x2C($sp)
/* 0118 */ lw     $gp, 0x20($sp)
/* 011C */ addiu  $at, $zero, 0x1F
/* 0120 */ lh     $t3, 0x46($t2)
/* 0124 */ lw     $v0, GOT_gDLL_gameplay($gp)
/* 0128 */ bnel   $t3, $at, .L15C
/* 012C */ lw     $t6, 0x0($v0)
/* 0130 */ lw     $t4, 0x0($v0)
/* 0134 */ lb     $a0, 0xAC($s0)
/* 0138 */ addiu  $a1, $zero, 0x6
/* 013C */ lw     $t5, 0x0($t4)
/* 0140 */ addiu  $a2, $zero, 0x1
/* 0144 */ lw     $t9, 0x50($t5)  # gDLL_gameplay[19]
/* 0148 */ jalr   $t9
/* 014C */ nop
/* 0150 */ b      .L17C
/* 0154 */ lw     $gp, 0x20($sp)
/* 0158 */ lw     $t6, 0x0($v0)
.L15C:
/* 015C */ lb     $a0, 0xAC($s0)
/* 0160 */ addiu  $a1, $zero, 0x7
/* 0164 */ lw     $t7, 0x0($t6)
/* 0168 */ addiu  $a2, $zero, 0x1
/* 016C */ lw     $t9, 0x50($t7)  # gDLL_gameplay[19]
/* 0170 */ jalr   $t9
/* 0174 */ nop
/* 0178 */ lw     $gp, 0x20($sp)
.L17C:
/* 017C */ lw     $t9, GOT_envFxActionStart($gp)
/* 0180 */ or     $a0, $s0, $zero
/* 0184 */ or     $a1, $s0, $zero
/* 0188 */ addiu  $a2, $zero, 0x1C8
/* 018C */ jalr   $t9
/* 0190 */ or     $a3, $zero, $zero
/* 0194 */ lw     $gp, 0x20($sp)
/* 0198 */ or     $a0, $s0, $zero
/* 019C */ or     $a1, $s0, $zero
/* 01A0 */ lw     $t9, GOT_envFxActionStart($gp)
/* 01A4 */ addiu  $a2, $zero, 0x1CB
/* 01A8 */ or     $a3, $zero, $zero
/* 01AC */ jalr   $t9
/* 01B0 */ nop
/* 01B4 */ lw     $gp, 0x20($sp)
/* 01B8 */ or     $a0, $s0, $zero
/* 01BC */ or     $a1, $s0, $zero
/* 01C0 */ lw     $t9, GOT_envLightFxStart($gp)
/* 01C4 */ addiu  $a2, $zero, 0x22F
/* 01C8 */ or     $a3, $zero, $zero
/* 01CC */ sw     $zero, 0x10($sp)
/* 01D0 */ jalr   $t9
/* 01D4 */ sw     $zero, 0x14($sp)
/* 01D8 */ lw     $gp, 0x20($sp)
/* 01DC */ or     $a0, $s0, $zero
/* 01E0 */ or     $a1, $s0, $zero
/* 01E4 */ lw     $t9, GOT_envLightFxStart($gp)
/* 01E8 */ addiu  $a2, $zero, 0x231
/* 01EC */ or     $a3, $zero, $zero
/* 01F0 */ sw     $zero, 0x10($sp)
/* 01F4 */ jalr   $t9
/* 01F8 */ sw     $zero, 0x14($sp)
/* 01FC */ lw     $gp, 0x20($sp)
/* 0200 */ addiu  $a0, $zero, 0x617
/* 0204 */ addiu  $a1, $zero, 0x1
/* 0208 */ lw     $t9, GOT_bitTableSet($gp)
/* 020C */ jalr   $t9
/* 0210 */ nop
/* 0214 */ lw     $gp, 0x20($sp)
/* 0218 */ sw     $zero, 0x10($sp)
/* 021C */ or     $a0, $zero, $zero
/* 0220 */ lw     $t8, GOT_gDLL_amseq2($gp)
/* 0224 */ addiu  $a1, $zero, 0xF3
/* 0228 */ or     $a2, $zero, $zero
/* 022C */ lw     $t8, 0x0($t8)
/* 0230 */ or     $a3, $zero, $zero
/* 0234 */ lw     $t0, 0x0($t8)
/* 0238 */ lw     $t9, 0x4($t0)  # gDLL_amseq2[0]
/* 023C */ jalr   $t9
/* 0240 */ nop
/* 0244 */ lw     $gp, 0x20($sp)
/* 0248 */ addiu  $a0, $zero, 0x1
/* 024C */ lw     $t9, GOT_lightSetOverhead($gp)
/* 0250 */ jalr   $t9
/* 0254 */ nop
/* 0258 */ lw     $gp, 0x20($sp)
/* 025C */ addiu  $t1, $zero, 0x1
/* 0260 */ sw     $t1, 0xDC($s0)
.L264:
/* 0264 */ lw     $t9, GOT_bitTableGet($gp)
/* 0268 */ addiu  $a0, $zero, 0x29
/* 026C */ jalr   $t9
/* 0270 */ nop
/* 0274 */ beqz   $v0, .L2C0
/* 0278 */ lw     $gp, 0x20($sp)
/* 027C */ lw     $t2, 0x2C($sp)
/* 0280 */ lh     $t3, 0x46($t2)
/* 0284 */ bnez   $t3, .L2A8
/* 0288 */ nop
/* 028C */ lw     $t9, GOT_mapWarp($gp)
/* 0290 */ addiu  $a0, $zero, 0xF
/* 0294 */ or     $a1, $zero, $zero
/* 0298 */ jalr   $t9
/* 029C */ nop
/* 02A0 */ b      .L2C0
/* 02A4 */ lw     $gp, 0x20($sp)
.L2A8:
/* 02A8 */ lw     $t9, GOT_mapWarp($gp)
/* 02AC */ addiu  $a0, $zero, 0xE
/* 02B0 */ or     $a1, $zero, $zero
/* 02B4 */ jalr   $t9
/* 02B8 */ nop
/* 02BC */ lw     $gp, 0x20($sp)
.L2C0:
/* 02C0 */ lw     $ra, 0x24($sp)
/* 02C4 */ lw     $s0, 0x1C($sp)
/* 02C8 */ addiu  $sp, $sp, 0x30
/* 02CC */ jr     $ra
/* 02D0 */ nop

# export 2
glabel SPShop_update
/* 02D4 */ sw     $a0, 0x0($sp)
/* 02D8 */ jr     $ra
/* 02DC */ nop

# export 3
glabel SPShop_print
/* 02E0 */ lui    $gp, 0x0
/* 02E4 */ ori    $gp, $gp, 0x0
/* 02E8 */ nop
/* 02EC */ addiu  $sp, $sp, -0x28
/* 02F0 */ sw     $ra, 0x24($sp)
/* 02F4 */ sw     $gp, 0x20($sp)
/* 02F8 */ lb     $t6, 0x3F($sp)
/* 02FC */ lw     $t7, 0x38($sp)
/* 0300 */ lui    $at, 0x3F80
/* 0304 */ beql   $t6, $zero, .L328
/* 0308 */ lw     $ra, 0x24($sp)
/* 030C */ lw     $t9, GOT_objDrawModel($gp)
/* 0310 */ mtc1   $at, $f18
/* 0314 */ sw     $t7, 0x10($sp)
/* 0318 */ jalr   $t9
/* 031C */ swc1   $f18, 0x14($sp)
/* 0320 */ lw     $gp, 0x20($sp)
/* 0324 */ lw     $ra, 0x24($sp)
.L328:
/* 0328 */ addiu  $sp, $sp, 0x28
/* 032C */ jr     $ra
/* 0330 */ nop

# export 4
glabel SPShop_free
/* 0334 */ lui    $gp, 0x0
/* 0338 */ ori    $gp, $gp, 0x0
/* 033C */ nop
/* 0340 */ addiu  $sp, $sp, -0x20
/* 0344 */ sw     $ra, 0x1C($sp)
/* 0348 */ sw     $gp, 0x18($sp)
/* 034C */ sw     $a1, 0x24($sp)
/* 0350 */ lw     $t9, GOT_objFreeObjectType($gp)
/* 0354 */ addiu  $a1, $zero, 0xA
/* 0358 */ jalr   $t9
/* 035C */ nop
/* 0360 */ lw     $gp, 0x18($sp)
/* 0364 */ lw     $ra, 0x1C($sp)
/* 0368 */ addiu  $sp, $sp, 0x20
/* 036C */ jr     $ra
/* 0370 */ nop

# export 5
glabel SPShop_getModelFlags
/* 0374 */ sw     $a0, 0x0($sp)
/* 0378 */ or     $v0, $zero, $zero
/* 037C */ jr     $ra
/* 0380 */ nop

# export 6
glabel SPShop_getStateSize
/* 0384 */ sw     $a0, 0x0($sp)
/* 0388 */ sw     $a1, 0x4($sp)
/* 038C */ addiu  $v0, $zero, 0x5
/* 0390 */ jr     $ra
/* 0394 */ nop

# first byte, set by startSequence
# export 7
glabel SPShop_getState
/* 0398 */ lw     $v1, 0xB8($a0)
/* 039C */ lbu    $v0, 0x0($v1)
/* 03A0 */ jr     $ra
/* 03A4 */ nop

# stores the state; if not 0 plays the given sequence
# export 8
glabel SPShop_startSequence
/* 03A8 */ lui    $gp, 0x0
/* 03AC */ ori    $gp, $gp, 0x0
/* 03B0 */ nop
/* 03B4 */ addiu  $sp, $sp, -0x20
/* 03B8 */ sw     $ra, 0x1C($sp)
/* 03BC */ sw     $gp, 0x18($sp)
/* 03C0 */ sw     $a2, 0x28($sp)
/* 03C4 */ or     $a3, $a0, $zero
/* 03C8 */ lw     $v0, 0xB8($a3)
/* 03CC */ beqz   $a1, .L3FC
/* 03D0 */ sb     $a1, 0x0($v0)
/* 03D4 */ lw     $t6, GOT_gDLL_animseq($gp)
/* 03D8 */ lw     $a0, 0x28($sp)
/* 03DC */ or     $a1, $a3, $zero
/* 03E0 */ lw     $t6, 0x0($t6)
/* 03E4 */ addiu  $a2, $zero, -0x1
/* 03E8 */ lw     $t7, 0x0($t6)
/* 03EC */ lw     $t9, 0x48($t7)  # gDLL_animseq[17]
/* 03F0 */ jalr   $t9
/* 03F4 */ nop
/* 03F8 */ lw     $gp, 0x18($sp)
.L3FC:
/* 03FC */ lw     $ra, 0x1C($sp)
/* 0400 */ addiu  $sp, $sp, 0x20
/* 0404 */ jr     $ra
/* 0408 */ nop

# item's stock bit (one per hero), or true if it has none
# export 9
glabel SPShop_isInStock
/* 040C */ lui    $gp, 0x0
/* 0410 */ ori    $gp, $gp, 0x0
/* 0414 */ nop
/* 0418 */ addiu  $sp, $sp, -0x20
/* 041C */ sw     $ra, 0x1C($sp)
/* 0420 */ sw     $gp, 0x18($sp)
/* 0424 */ sw     $a0, 0x20($sp)
/* 0428 */ sw     $a1, 0x24($sp)
/* 042C */ lw     $t9, GOT_objGetPlayer($gp)
/* 0430 */ jalr   $t9
/* 0434 */ nop
/* 0438 */ lh     $t6, 0x46($v0)
/* 043C */ lw     $gp, 0x18($sp)
/* 0440 */ lw     $v1, 0x24($sp)
/* 0444 */ bnez   $t6, .L48C
/* 0448 */ nop
/* 044C */ lw     $t8, GOT_data($gp)
/* 0450 */ sll    $t7, $v1, 4
/* 0454 */ addiu  $t8, $t8, %lo(data_0)
/* 0458 */ addu   $t9, $t7, $t8
/* 045C */ lh     $a0, 0x6($t9)
/* 0460 */ addiu  $v0, $a0, 0x1
/* 0464 */ sltiu  $v0, $v0, 0x1
/* 0468 */ bnel   $v0, $zero, .L4CC
/* 046C */ lw     $ra, 0x1C($sp)
/* 0470 */ lw     $t9, GOT_bitTableGet($gp)
/* 0474 */ jalr   $t9
/* 0478 */ nop
/* 047C */ sltu   $t0, $zero, $v0
/* 0480 */ or     $v0, $t0, $zero
/* 0484 */ b      .L4C8
/* 0488 */ lw     $gp, 0x18($sp)
.L48C:
/* 048C */ lw     $t2, GOT_data($gp)
/* 0490 */ sll    $t1, $v1, 4
/* 0494 */ addiu  $t2, $t2, %lo(data_0)
/* 0498 */ addu   $t3, $t1, $t2
/* 049C */ lh     $a0, 0xA($t3)
/* 04A0 */ addiu  $v0, $a0, 0x1
/* 04A4 */ sltiu  $v0, $v0, 0x1
/* 04A8 */ bnel   $v0, $zero, .L4CC
/* 04AC */ lw     $ra, 0x1C($sp)
/* 04B0 */ lw     $t9, GOT_bitTableGet($gp)
/* 04B4 */ jalr   $t9
/* 04B8 */ nop
/* 04BC */ sltu   $t4, $zero, $v0
/* 04C0 */ or     $v0, $t4, $zero
/* 04C4 */ lw     $gp, 0x18($sp)
.L4C8:
/* 04C8 */ lw     $ra, 0x1C($sp)
.L4CC:
/* 04CC */ addiu  $sp, $sp, 0x20
/* 04D0 */ jr     $ra
/* 04D4 */ nop

# item's sold bit (one per hero), false if it has none
# export 10
glabel SPShop_isSold
/* 04D8 */ lui    $gp, 0x0
/* 04DC */ ori    $gp, $gp, 0x0
/* 04E0 */ nop
/* 04E4 */ addiu  $sp, $sp, -0x20
/* 04E8 */ sw     $ra, 0x1C($sp)
/* 04EC */ sw     $gp, 0x18($sp)
/* 04F0 */ sw     $a0, 0x20($sp)
/* 04F4 */ sw     $a1, 0x24($sp)
/* 04F8 */ lw     $t9, GOT_objGetPlayer($gp)
/* 04FC */ jalr   $t9
/* 0500 */ nop
/* 0504 */ lh     $t6, 0x46($v0)
/* 0508 */ lw     $gp, 0x18($sp)
/* 050C */ lw     $v1, 0x24($sp)
/* 0510 */ bnez   $t6, .L558
/* 0514 */ nop
/* 0518 */ lw     $t8, GOT_data($gp)
/* 051C */ sll    $t7, $v1, 4
/* 0520 */ addiu  $t8, $t8, %lo(data_0)
/* 0524 */ addu   $t9, $t7, $t8
/* 0528 */ lh     $a0, 0x8($t9)
/* 052C */ addiu  $v0, $a0, 0x1
/* 0530 */ sltu   $v0, $zero, $v0
/* 0534 */ beql   $v0, $zero, .L598
/* 0538 */ lw     $ra, 0x1C($sp)
/* 053C */ lw     $t9, GOT_bitTableGet($gp)
/* 0540 */ jalr   $t9
/* 0544 */ nop
/* 0548 */ sltu   $t0, $zero, $v0
/* 054C */ or     $v0, $t0, $zero
/* 0550 */ b      .L594
/* 0554 */ lw     $gp, 0x18($sp)
.L558:
/* 0558 */ lw     $t2, GOT_data($gp)
/* 055C */ sll    $t1, $v1, 4
/* 0560 */ addiu  $t2, $t2, %lo(data_0)
/* 0564 */ addu   $t3, $t1, $t2
/* 0568 */ lh     $a0, 0xC($t3)
/* 056C */ addiu  $v0, $a0, 0x1
/* 0570 */ sltu   $v0, $zero, $v0
/* 0574 */ beql   $v0, $zero, .L598
/* 0578 */ lw     $ra, 0x1C($sp)
/* 057C */ lw     $t9, GOT_bitTableGet($gp)
/* 0580 */ jalr   $t9
/* 0584 */ nop
/* 0588 */ sltu   $t4, $zero, $v0
/* 058C */ or     $v0, $t4, $zero
/* 0590 */ lw     $gp, 0x18($sp)
.L594:
/* 0594 */ lw     $ra, 0x1C($sp)
.L598:
/* 0598 */ addiu  $sp, $sp, 0x20
/* 059C */ jr     $ra
/* 05A0 */ nop

# byte 0: least offer the shopkeeper accepts
# export 11
glabel SPShop_getLowestPrice
/* 05A4 */ lui    $gp, 0x0
/* 05A8 */ ori    $gp, $gp, 0x0
/* 05AC */ nop
/* 05B0 */ sw     $a0, 0x0($sp)
/* 05B4 */ bltz   $a1, .L5DC
/* 05B8 */ slti   $at, $a1, 0x3C
/* 05BC */ beql   $at, $zero, .L5E0
/* 05C0 */ or     $v0, $zero, $zero
/* 05C4 */ lw     $t7, GOT_data($gp)
/* 05C8 */ sll    $t6, $a1, 4
/* 05CC */ addiu  $t7, $t7, %lo(data_0)
/* 05D0 */ addu   $t8, $t6, $t7
/* 05D4 */ jr     $ra
/* 05D8 */ lbu    $v0, 0x0($t8)
.L5DC:
/* 05DC */ or     $v0, $zero, $zero
.L5E0:
/* 05E0 */ jr     $ra
/* 05E4 */ nop

# byte 4, a price below the lowest one or 0; no caller found
# export 12
glabel SPShop_getUnusedPrice
/* 05E8 */ lui    $gp, 0x0
/* 05EC */ ori    $gp, $gp, 0x0
/* 05F0 */ nop
/* 05F4 */ sw     $a0, 0x0($sp)
/* 05F8 */ bltz   $a1, .L620
/* 05FC */ slti   $at, $a1, 0x3C
/* 0600 */ beql   $at, $zero, .L624
/* 0604 */ or     $v0, $zero, $zero
/* 0608 */ lw     $t7, GOT_data($gp)
/* 060C */ sll    $t6, $a1, 4
/* 0610 */ addiu  $t7, $t7, %lo(data_0)
/* 0614 */ addu   $t8, $t6, $t7
/* 0618 */ jr     $ra
/* 061C */ lbu    $v0, 0x4($t8)
.L620:
/* 0620 */ or     $v0, $zero, $zero
.L624:
/* 0624 */ jr     $ra
/* 0628 */ nop

# byte 5: asking price, drawn from three at setup
# export 13
glabel SPShop_getAskingPrice
/* 062C */ lui    $gp, 0x0
/* 0630 */ ori    $gp, $gp, 0x0
/* 0634 */ nop
/* 0638 */ sw     $a0, 0x0($sp)
/* 063C */ bltz   $a1, .L664
/* 0640 */ slti   $at, $a1, 0x3C
/* 0644 */ beql   $at, $zero, .L668
/* 0648 */ or     $v0, $zero, $zero
/* 064C */ lw     $t7, GOT_data($gp)
/* 0650 */ sll    $t6, $a1, 4
/* 0654 */ addiu  $t7, $t7, %lo(data_0)
/* 0658 */ addu   $t8, $t6, $t7
/* 065C */ jr     $ra
/* 0660 */ lbu    $v0, 0x5($t8)
.L664:
/* 0664 */ or     $v0, $zero, $zero
.L668:
/* 0668 */ jr     $ra
/* 066C */ nop

# field 0xE; the item shows this text
# export 14
glabel SPShop_getItemTextId
/* 0670 */ lui    $gp, 0x0
/* 0674 */ ori    $gp, $gp, 0x0
/* 0678 */ nop
/* 067C */ sw     $a0, 0x0($sp)
/* 0680 */ bltz   $a1, .L6A8
/* 0684 */ slti   $at, $a1, 0x3C
/* 0688 */ beql   $at, $zero, .L6AC
/* 068C */ or     $v0, $zero, $zero
/* 0690 */ lw     $t7, GOT_data($gp)
/* 0694 */ sll    $t6, $a1, 4
/* 0698 */ addiu  $t7, $t7, %lo(data_0)
/* 069C */ addu   $t8, $t6, $t7
/* 06A0 */ jr     $ra
/* 06A4 */ lh     $v0, 0xE($t8)
.L6A8:
/* 06A8 */ or     $v0, $zero, $zero
.L6AC:
/* 06AC */ jr     $ra
/* 06B0 */ nop

# item the player is looking at, -1 for none
# export 15
glabel SPShop_setCurrentItem
/* 06B4 */ lw     $v0, 0xB8($a0)
/* 06B8 */ sb     $a1, 0x1($v0)
/* 06BC */ jr     $ra
/* 06C0 */ nop

# item the player is looking at
# export 16
glabel SPShop_getCurrentItem
/* 06C4 */ lw     $v1, 0xB8($a0)
/* 06C8 */ lbu    $v0, 0x1($v1)
/* 06CC */ jr     $ra
/* 06D0 */ nop

# takes the money, gives health or magic or sets the item's sold bit
# export 17
glabel SPShop_sellCurrentItem
/* 06D4 */ lui    $gp, 0x0
/* 06D8 */ ori    $gp, $gp, 0x0
/* 06DC */ nop
/* 06E0 */ addiu  $sp, $sp, -0x28
/* 06E4 */ sw     $ra, 0x1C($sp)
/* 06E8 */ sw     $gp, 0x18($sp)
/* 06EC */ sw     $s0, 0x14($sp)
/* 06F0 */ sw     $a0, 0x28($sp)
/* 06F4 */ sw     $a1, 0x2C($sp)
/* 06F8 */ lw     $t9, GOT_objGetPlayer($gp)
/* 06FC */ jalr   $t9
/* 0700 */ nop
/* 0704 */ lw     $t6, 0x28($sp)
/* 0708 */ lw     $a1, 0x2C($sp)
/* 070C */ lw     $gp, 0x18($sp)
/* 0710 */ lw     $t7, 0xB8($t6)
/* 0714 */ or     $s0, $v0, $zero
/* 0718 */ or     $a0, $v0, $zero
/* 071C */ sw     $t7, 0x20($sp)
/* 0720 */ lw     $t8, 0x68($v0)
/* 0724 */ negu   $a1, $a1
/* 0728 */ lw     $t9, 0x0($t8)
/* 072C */ lw     $t9, 0x50($t9)
/* 0730 */ jalr   $t9
/* 0734 */ nop
/* 0738 */ lw     $t0, 0x20($sp)
/* 073C */ lw     $gp, 0x18($sp)
/* 0740 */ lbu    $v0, 0x1($t0)
/* 0744 */ sltiu  $at, $v0, 0x2E
/* 0748 */ beql   $at, $zero, .L81C
/* 074C */ lh     $t5, 0x46($s0)
/* 0750 */ lw     $at, GOT_ro($gp)
/* 0754 */ sll    $t1, $v0, 2
/* 0758 */ addu   $at, $at, $t1
/* 075C */ lw     $t1, %lo(jtbl_0)($at)
/* 0760 */ addu   $t1, $t1, $gp
/* 0764 */ jr     $t1
/* 0768 */ nop
.L76C:
/* 076C */ lw     $t2, 0x68($s0)
/* 0770 */ or     $a0, $s0, $zero
/* 0774 */ addiu  $a1, $zero, 0x1
/* 0778 */ lw     $t3, 0x0($t2)
/* 077C */ lw     $t9, 0x64($t3)
/* 0780 */ jalr   $t9
/* 0784 */ nop
/* 0788 */ lw     $t4, 0x20($sp)
/* 078C */ lw     $gp, 0x18($sp)
/* 0790 */ b      .L818
/* 0794 */ lbu    $v0, 0x1($t4)
.L798:
/* 0798 */ lw     $t5, 0x68($s0)
/* 079C */ or     $a0, $s0, $zero
/* 07A0 */ addiu  $a1, $zero, 0x2
/* 07A4 */ lw     $t6, 0x0($t5)
/* 07A8 */ lw     $t9, 0x64($t6)
/* 07AC */ jalr   $t9
/* 07B0 */ nop
/* 07B4 */ lw     $t7, 0x20($sp)
/* 07B8 */ lw     $gp, 0x18($sp)
/* 07BC */ b      .L818
/* 07C0 */ lbu    $v0, 0x1($t7)
.L7C4:
/* 07C4 */ lw     $t8, 0x68($s0)
/* 07C8 */ or     $a0, $s0, $zero
/* 07CC */ addiu  $a1, $zero, 0x5
/* 07D0 */ lw     $t0, 0x0($t8)
/* 07D4 */ lw     $t9, 0x3C($t0)
/* 07D8 */ jalr   $t9
/* 07DC */ nop
/* 07E0 */ lw     $t1, 0x20($sp)
/* 07E4 */ lw     $gp, 0x18($sp)
/* 07E8 */ b      .L818
/* 07EC */ lbu    $v0, 0x1($t1)
.L7F0:
/* 07F0 */ lw     $t2, 0x68($s0)
/* 07F4 */ or     $a0, $s0, $zero
/* 07F8 */ addiu  $a1, $zero, 0xA
/* 07FC */ lw     $t3, 0x0($t2)
/* 0800 */ lw     $t9, 0x3C($t3)
/* 0804 */ jalr   $t9
/* 0808 */ nop
/* 080C */ lw     $t4, 0x20($sp)
/* 0810 */ lw     $gp, 0x18($sp)
/* 0814 */ lbu    $v0, 0x1($t4)
.L818:
/* 0818 */ lh     $t5, 0x46($s0)
.L81C:
/* 081C */ addiu  $at, $zero, -0x1
/* 0820 */ bnez   $t5, .L840
/* 0824 */ nop
/* 0828 */ lw     $t7, GOT_data($gp)
/* 082C */ sll    $t6, $v0, 4
/* 0830 */ addiu  $t7, $t7, %lo(data_0)
/* 0834 */ addu   $t8, $t6, $t7
/* 0838 */ b      .L854
/* 083C */ lh     $a0, 0x8($t8)
.L840:
/* 0840 */ lw     $t1, GOT_data($gp)
/* 0844 */ sll    $t0, $v0, 4
/* 0848 */ addiu  $t1, $t1, %lo(data_0)
/* 084C */ addu   $t2, $t0, $t1
/* 0850 */ lh     $a0, 0xC($t2)
.L854:
/* 0854 */ beql   $a0, $at, .L874
/* 0858 */ lw     $ra, 0x1C($sp)
/* 085C */ lw     $t9, GOT_bitTableSet($gp)
/* 0860 */ addiu  $a1, $zero, 0x1
/* 0864 */ jalr   $t9
/* 0868 */ nop
/* 086C */ lw     $gp, 0x18($sp)
/* 0870 */ lw     $ra, 0x1C($sp)
.L874:
/* 0874 */ lw     $s0, 0x14($sp)
/* 0878 */ addiu  $sp, $sp, 0x28
/* 087C */ jr     $ra
/* 0880 */ nop

# clears both counters and stores the number to reach
# export 18
glabel SPShop_startScarabGame
/* 0884 */ lw     $v0, 0xB8($a0)
/* 0888 */ sb     $zero, 0x2($v0)
/* 088C */ sb     $zero, 0x3($v0)
/* 0890 */ sb     $a1, 0x4($v0)
/* 0894 */ jr     $ra
/* 0898 */ nop

# adds to the two counters of the scarab game
# export 19
glabel SPShop_addScarabs
/* 089C */ lw     $v0, 0xB8($a0)
/* 08A0 */ lb     $t6, 0x2($v0)
/* 08A4 */ lb     $t8, 0x3($v0)
/* 08A8 */ addu   $t7, $t6, $a2
/* 08AC */ addu   $t9, $t8, $a1
/* 08B0 */ sb     $t7, 0x2($v0)
/* 08B4 */ sb     $t9, 0x3($v0)
/* 08B8 */ jr     $ra
/* 08BC */ nop

# returns both counters and the number to reach
# export 20
glabel SPShop_getScarabCounts
/* 08C0 */ lw     $v0, 0xB8($a0)
/* 08C4 */ lb     $t6, 0x2($v0)
/* 08C8 */ sw     $t6, 0x0($a2)
/* 08CC */ lb     $t7, 0x3($v0)
/* 08D0 */ sw     $t7, 0x0($a1)
/* 08D4 */ lb     $t8, 0x4($v0)
/* 08D8 */ sw     $t8, 0x0($a3)
/* 08DC */ jr     $ra
/* 08E0 */ nop

# for all 60 items picks one of three asking prices at random
glabel SPShop_drawPrices
/* 08E4 */ lui    $gp, 0x0
/* 08E8 */ ori    $gp, $gp, 0x0
/* 08EC */ nop
/* 08F0 */ addiu  $sp, $sp, -0x28
/* 08F4 */ sw     $ra, 0x24($sp)
/* 08F8 */ sw     $gp, 0x20($sp)
/* 08FC */ sw     $s1, 0x1C($sp)
/* 0900 */ sw     $s0, 0x18($sp)
/* 0904 */ lw     $s0, GOT_data($gp)
/* 0908 */ lw     $s1, GOT_data($gp)
/* 090C */ addiu  $s0, $s0, %lo(data_0)
/* 0910 */ addiu  $s1, $s1, 0x3C0
.L914:
/* 0914 */ lw     $t9, GOT_mathRnd($gp)
/* 0918 */ or     $a0, $zero, $zero
/* 091C */ addiu  $a1, $zero, 0x2
/* 0920 */ jalr   $t9
/* 0924 */ nop
/* 0928 */ addu   $t6, $s0, $v0
/* 092C */ lbu    $t7, 0x1($t6)
/* 0930 */ addiu  $s0, $s0, 0x10
/* 0934 */ lw     $gp, 0x20($sp)
/* 0938 */ bne    $s0, $s1, .L914
/* 093C */ sb     $t7, -0xB($s0)
/* 0940 */ lw     $ra, 0x24($sp)
/* 0944 */ lw     $s0, 0x18($sp)
/* 0948 */ lw     $s1, 0x1C($sp)
/* 094C */ jr     $ra
/* 0950 */ addiu  $sp, $sp, 0x28
/* 0954 */ nop
/* 0958 */ nop
/* 095C */ nop

dll_rodata
jtbl_0:
    .gpword .L76C
    .gpword .L798
    .gpword .L818
    .gpword .L818
    .gpword .L7C4
    .gpword .L7F0
    .gpword .L818
    .gpword .L818
    .gpword .L818
    .gpword .L818
    .gpword .L818
    .gpword .L818
    .gpword .L818
    .gpword .L818
    .gpword .L818
    .gpword .L818
    .gpword .L818
    .gpword .L818
    .gpword .L818
    .gpword .L818
    .gpword .L818
    .gpword .L818
    .gpword .L818
    .gpword .L818
    .gpword .L818
    .gpword .L818
    .gpword .L818
    .gpword .L818
    .gpword .L818
    .gpword .L818
    .gpword .L818
    .gpword .L818
    .gpword .L818
    .gpword .L818
    .gpword .L818
    .gpword .L818
    .gpword .L818
    .gpword .L818
    .gpword .L818
    .gpword .L818
    .gpword .L818
    .gpword .L818
    .gpword .L818
    .gpword .L818
    .gpword .L818
    .gpword .L818
    .word 0x00000000
    .word 0x00000000

dll_data
data_0:
    .word 0x03030405
    .word 0x01000095
    .word 0xFFFF0095
    .word 0xFFFF003F
    .word 0x0505070A
    .word 0x03000095
    .word 0xFFFF0095
    .word 0xFFFF0040
    .word 0x0A0D0F12
    .word 0x00000095
    .word 0xFFFF0096
    .word 0xFFFF0041
    .word 0x0A0D0F12
    .word 0x00000096
    .word 0xFFFF0095
    .word 0xFFFF0042
    .word 0x08080A0C
    .word 0x0600011B
    .word 0xFFFF011B
    .word 0xFFFF0043
    .word 0x0F121419
    .word 0x00000447
    .word 0xFFFF0447
    .word 0xFFFF0044
    .word 0x00000000
    .word 0x0000FFFF
    .word 0xFFFFFFFF
    .word 0xFFFFFFFF
    .word 0x00000000
    .word 0x0000FFFF
    .word 0xFFFFFFFF
    .word 0xFFFFFFFF
    .word 0x00000000
    .word 0x0000FFFF
    .word 0xFFFFFFFF
    .word 0xFFFFFFFF
    .word 0x00000000
    .word 0x0000FFFF
    .word 0xFFFFFFFF
    .word 0xFFFFFFFF
    .word 0x00000000
    .word 0x0000FFFF
    .word 0xFFFFFFFF
    .word 0xFFFFFFFF
    .word 0x00000000
    .word 0x0000FFFF
    .word 0xFFFFFFFF
    .word 0xFFFFFFFF
    .word 0x00000000
    .word 0x0000FFFF
    .word 0xFFFFFFFF
    .word 0xFFFFFFFF
    .word 0x00000000
    .word 0x0000FFFF
    .word 0xFFFFFFFF
    .word 0xFFFFFFFF
    .word 0x00000000
    .word 0x0000FFFF
    .word 0xFFFFFFFF
    .word 0xFFFFFFFF
    .word 0x00000000
    .word 0x0000FFFF
    .word 0xFFFFFFFF
    .word 0xFFFFFFFF
    .word 0x00000000
    .word 0x0000FFFF
    .word 0xFFFFFFFF
    .word 0xFFFFFFFF
    .word 0x00000000
    .word 0x0000FFFF
    .word 0xFFFFFFFF
    .word 0xFFFFFFFF
    .word 0x00000000
    .word 0x0000FFFF
    .word 0xFFFFFFFF
    .word 0xFFFFFFFF
    .word 0x00000000
    .word 0x0000FFFF
    .word 0xFFFFFFFF
    .word 0xFFFFFFFF
    .word 0x191C1E23
    .word 0x00000095
    .word 0xFFFF0095
    .word 0xFFFF0045
    .word 0x2326282D
    .word 0x1E000095
    .word 0x05D50095
    .word 0x05D50046
    .word 0x64646464
    .word 0x00000098
    .word 0xFFFF0098
    .word 0xFFFF0047
    .word 0x12121417
    .word 0x0F000095
    .word 0x00090095
    .word 0x00AA0048
    .word 0x2326282D
    .word 0x000000A9
    .word 0x002400A9
    .word 0x00F10049
    .word 0x16191C1E
    .word 0x1400012C
    .word 0xFFFF012C
    .word 0xFFFF004A
    .word 0x3232373C
    .word 0x00000616
    .word 0xFFFF0616
    .word 0xFFFF004B
    .word 0x12141719
    .word 0x0000048A
    .word 0x0160048A
    .word 0x0163004C
    .word 0x2326282D
    .word 0x000000AD
    .word 0x016100AD
    .word 0x0164004D
    .word 0x393C4146
    .word 0x370000AC
    .word 0x016200AC
    .word 0x0165004E
    .word 0x00000000
    .word 0x0000FFFF
    .word 0xFFFFFFFF
    .word 0xFFFFFFFF
    .word 0x00000000
    .word 0x0000FFFF
    .word 0xFFFFFFFF
    .word 0xFFFFFFFF
    .word 0x00000000
    .word 0x0000FFFF
    .word 0xFFFFFFFF
    .word 0xFFFFFFFF
    .word 0x00000000
    .word 0x0000FFFF
    .word 0xFFFFFFFF
    .word 0xFFFFFFFF
    .word 0x00000000
    .word 0x0000FFFF
    .word 0xFFFFFFFF
    .word 0xFFFFFFFF
    .word 0x00000000
    .word 0x0000FFFF
    .word 0xFFFFFFFF
    .word 0xFFFFFFFF
    .word 0x00000000
    .word 0x0000FFFF
    .word 0xFFFFFFFF
    .word 0xFFFFFFFF
    .word 0x00000000
    .word 0x0000FFFF
    .word 0xFFFFFFFF
    .word 0xFFFFFFFF
    .word 0x00000000
    .word 0x0000FFFF
    .word 0xFFFFFFFF
    .word 0xFFFFFFFF
    .word 0x00000000
    .word 0x0000FFFF
    .word 0xFFFFFFFF
    .word 0xFFFFFFFF
    .word 0x080A0C0F
    .word 0x05000095
    .word 0x059E0096
    .word 0x059E004F
    .word 0x1E232628
    .word 0x00000142
    .word 0xFFFF0096
    .word 0xFFFF0050
    .word 0x1E232628
    .word 0x00000096
    .word 0xFFFF0095
    .word 0xFFFF0051
    .word 0x14141619
    .word 0x00000096
    .word 0xFFFF012A
    .word 0xFFFF0052
    .word 0x2D32373C
    .word 0x28000096
    .word 0xFFFF015E
    .word 0xFFFF0053
    .word 0x2326282B
    .word 0x00000173
    .word 0xFFFF0096
    .word 0xFFFF0054
    .word 0x2326282B
    .word 0x00000095
    .word 0xFFFF0096
    .word 0xFFFF0055
    .word 0x00000000
    .word 0x0000FFFF
    .word 0xFFFFFFFF
    .word 0xFFFFFFFF
    .word 0x00000000
    .word 0x0000FFFF
    .word 0xFFFFFFFF
    .word 0xFFFFFFFF
    .word 0x00000000
    .word 0x0000FFFF
    .word 0xFFFFFFFF
    .word 0xFFFFFFFF
    .word 0x00000000
    .word 0x0000FFFF
    .word 0xFFFFFFFF
    .word 0xFFFFFFFF
    .word 0x00000000
    .word 0x0000FFFF
    .word 0xFFFFFFFF
    .word 0xFFFFFFFF
    .word 0x00000000
    .word 0x0000FFFF
    .word 0xFFFFFFFF
    .word 0xFFFFFFFF
    .word 0x00000000
    .word 0x0000FFFF
    .word 0xFFFFFFFF
    .word 0xFFFFFFFF
    .word 0x00000000
    .word 0x0000FFFF
    .word 0xFFFFFFFF
    .word 0xFFFFFFFF
    .word 0x00000000
    .word 0x0000FFFF
    .word 0xFFFFFFFF
    .word 0xFFFFFFFF
    .word 0x00000000
    .word 0x0000FFFF
    .word 0xFFFFFFFF
    .word 0xFFFFFFFF
    .word 0x00000000
    .word 0x0000FFFF
    .word 0xFFFFFFFF
    .word 0xFFFFFFFF
    .word 0x00000000
    .word 0x0000FFFF
    .word 0xFFFFFFFF
    .word 0xFFFFFFFF
    .word 0x00000000
    .word 0x0000FFFF
    .word 0xFFFFFFFF
    .word 0xFFFFFFFF
